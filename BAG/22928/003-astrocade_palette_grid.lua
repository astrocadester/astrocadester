-- license:BSD-3-Clause
--
-- Bally Astrocade native palette comparison grid for MAME.
--
-- The grid contains all 256 home-console color bytes:
--
--     row    = hue $00-$1f
--     column = luminance $0-$7
--     color  = (row << 3) | column
--
-- Video RAM supplies only the 2-bit pixel selectors.  The script changes the
-- eight UV1 color registers at row boundaries, and the Astrocade driver renders
-- the resulting colors through its normal screen-update and palette paths.
--
-- Run without a cartridge:
--
--     mame astrocde -window -autoboot_script astrocade_palette_grid.lua
--
-- Use MAME's normal snapshot key (F12 by default) to capture matching before
-- and after images.

local VERSION = "1.0.0-20260908-212058"

local CPU_TAG = ":maincpu"
local SCREEN_TAG = ":screen"

local VIDEO_RAM = 0x4000
local BYTES_PER_ROW = 40
local GRID_ROWS = 32
local LOGICAL_LINES_PER_ROW = 3
local RASTER_LINES_PER_LOGICAL_LINE = 2
local RASTER_LINES_PER_ROW = LOGICAL_LINES_PER_ROW * RASTER_LINES_PER_LOGICAL_LINE
local GRID_RASTER_TOP = 22
local GRID_RASTER_BOTTOM = GRID_RASTER_TOP + (GRID_ROWS * RASTER_LINES_PER_ROW)

local CPU_PARK = 0x4ff0

local VIDEO_REGISTER = {
	MODE = 0x08,
	SPLIT = 0x09,
	VBLANK = 0x0a,
	INTERRUPT_ENABLE = 0x0e
}

local supported_system = {
	astrocde = true,
	astrocdl = true,
	astrocdw = true
}

local function require_object(value, description)
	if value == nil then
		error("Astrocade palette grid: missing " .. description)
	end
	return value
end

local machine = manager.machine
local system_name = machine.system.name

if not supported_system[system_name] then
	error(string.format(
		"Astrocade palette grid supports astrocde, astrocdl, and astrocdw; current system is %s",
		system_name))
end

local cpu = require_object(machine.devices[CPU_TAG], CPU_TAG)
local program = require_object(cpu.spaces["program"], CPU_TAG .. " program space")
local io = require_object(cpu.spaces["io"], CPU_TAG .. " I/O space")
local screen = require_object(machine.screens[SCREEN_TAG], SCREEN_TAG)
local pc = require_object(cpu.state["PC"] or cpu.state["GENPC"], CPU_TAG .. " program counter")

if not pc.writeable then
	error("Astrocade palette grid: CPU program counter is read-only")
end

local solid_pixel = {
	0x00, -- pixel selector 0: 00 00 00 00
	0x55, -- pixel selector 1: 01 01 01 01
	0xaa, -- pixel selector 2: 10 10 10 10
	0xff  -- pixel selector 3: 11 11 11 11
}

local function park_cpu()
	-- DI; JR $-2.  This stops the system ROM from modifying video RAM or the
	-- color registers while leaving the video hardware and Lua scheduler active.
	program:write_u8(CPU_PARK + 0, 0xf3)
	program:write_u8(CPU_PARK + 1, 0x18)
	program:write_u8(CPU_PARK + 2, 0xfe)
	pc.value = CPU_PARK
	emu.wait(0.05)
end

local function draw_pixel_selectors()
	-- Each logical line is eight 20-pixel swatches.  Registers 4-7 feed the
	-- left half and registers 0-3 feed the right half of the display.
	for logical_y = 0, (GRID_ROWS * LOGICAL_LINES_PER_ROW) - 1 do
		local address = VIDEO_RAM + (logical_y * BYTES_PER_ROW)

		for half = 0, 1 do
			for selector = 0, 3 do
				for byte = 1, 5 do
					program:write_u8(address, solid_pixel[selector + 1])
					address = address + 1
				end
			end
		end
	end
end

local function set_blank_color_registers()
	for color_register = 0, 7 do
		io:write_u8(color_register, 0x00)
	end
end

local function set_hue_row(hue)
	local color_base = hue * 8

	for selector = 0, 3 do
		-- The left half displays luminance $0-$3.
		io:write_u8(4 + selector, color_base + selector)

		-- The right half displays luminance $4-$7.
		io:write_u8(selector, color_base + 4 + selector)
	end
end

local function configure_video()
	set_blank_color_registers()

	-- Low-resolution home mode: 160 pixels by 96 logical lines.
	io:write_u8(VIDEO_REGISTER.MODE, 0x00)

	-- Split after 20 bytes/80 logical pixels; background selector is zero.
	io:write_u8(VIDEO_REGISTER.SPLIT, 0x14)

	-- 96 logical lines are doubled to 192 raster lines.
	io:write_u8(VIDEO_REGISTER.VBLANK, GRID_ROWS * LOGICAL_LINES_PER_ROW * 2)

	-- The parked CPU does not need raster or light-pen interrupts.
	io:write_u8(VIDEO_REGISTER.INTERRUPT_ENABLE, 0x00)
end

local function wait_for_raster_position(vertical, horizontal)
	local delay = screen:time_until_pos(vertical, horizontal)
	if not emu.wait(delay) then
		return false
	end
	return not machine.exit_pending
end

park_cpu()
draw_pixel_selectors()
configure_video()

emu.print_info(string.format(
	"[ASTROCADE PALETTE GRID] %s: native 32 hue x 8 luminance grid active",
	VERSION))

while not machine.exit_pending do
	for hue = 0, GRID_ROWS - 1 do
		local raster_line = GRID_RASTER_TOP + (hue * RASTER_LINES_PER_ROW)
		if not wait_for_raster_position(raster_line, 1) then
			return
		end
		set_hue_row(hue)
	end

	-- The line-$214 callback has already rendered the last grid line.  Clear
	-- the registers here so the lower and upper borders remain black.
	if not wait_for_raster_position(GRID_RASTER_BOTTOM, 1) then
		return
	end
	set_blank_color_registers()
end
