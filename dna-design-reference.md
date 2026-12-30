# DNA Design Reference

Original software techniques from Dave Nutting Associates and related Bally Professional Arcade software, organized for reuse in TERSE development, native libraries, ROM tools and technical writing.

The index uses the public Astrocadester repository layout. Each project maintains a concise design reference with stable pattern IDs, original source locations, application ideas and links to detailed technical documentation. Links for projects in release preparation designate their intended public repository and become available at publication.

## Design Patterns by Topic

### Interpreters and Native Interfaces

- **GF-D01 — Direct-threaded execution** · [Gorf](https://github.com/astrocadester/Gorf/blob/main/docs/dna-design-reference.md) — TERSE runtime with distinct parameter/control stacks and native primitive continuation.
- **GF-D02 — Inline operand widths** · [Gorf](https://github.com/astrocadester/Gorf/blob/main/docs/dna-design-reference.md) — Compact literal encoding and operand-aware ROM tooling.
- **SW2-D03 — Direct-threaded TERSE** · [Sea Wolf II](https://github.com/astrocadester/SeaWolfII/blob/main/docs/dna-design-reference.md) — Keep high-level control in threaded words and graphics/timing helpers native.
- **WW-D01 — Native return-chain dispatch** · [Wizard of Wor](https://github.com/astrocadester/WizardOfWor/blob/main/docs/dna-design-reference.md) — Address-based command sequences and native handlers with a shared continuation.
- **WW-D02 — Nested command streams** · [Wizard of Wor](https://github.com/astrocadester/WizardOfWor/blob/main/docs/dna-design-reference.md) — Shared initialization and presentation substreams with explicit parent cursor preservation.
- **SZ-D01 — Byte-token dispatch** · [Space Zap](https://github.com/astrocadester/SpaceZap/blob/main/docs/dna-design-reference.md) — Compact one-byte execution tokens and a stable native continuation.
- **GF75-D01 — Indexed command interpreter** · [Gun Fight](https://github.com/astrocadester/gunfight/blob/main/docs/dna-design-reference.md) — Compact game command vocabulary with inline operands and native handlers.
- **DG-D01 — Indexed native dispatch and frame handoff** · [Desert Gun](https://github.com/astrocadester/desert-gun/blob/main/docs/dna-design-reference.md) — An explicit frame handoff in a compact game command language.
- **DG-D02 — Native continuation trampoline** · [Desert Gun](https://github.com/astrocadester/desert-gun/blob/main/docs/dna-design-reference.md) — Reusable dispatcher return path across native handlers.
- **EB-D01 — Byte-token TERSE** · [Extra Bases](https://github.com/astrocadester/ExtraBases/blob/main/docs/dna-design-reference.md) — Token-table architecture with explicit cell, byte and counted-string operands.
- **SW-D01 — Compact script and interrupt engine** · [Sea Wolf](https://github.com/astrocadester/seawolf/blob/main/docs/dna-design-reference.md) — High-level game scripts coexist with native movement and timing services.
- **AM-D01 — Range-checked indexed dispatch** · [Amazing Maze](https://github.com/astrocadester/amazing-maze/blob/main/docs/dna-design-reference.md) — Check command range before selecting a native handler; explicitly yield to frame services.
- **BH-D01 — Indexed game scripting** · [Boot Hill](https://github.com/astrocadester/boothill/blob/main/docs/dna-design-reference.md) — Coordinate native drawing, memory, branches and event callbacks via compact script commands.
- **TP-D01 — Dual TERSE processor runtimes** · [Ten Pin Deluxe](https://github.com/astrocadester/tenpindx/blob/main/docs/dna-design-reference.md) — A common threaded ABI across separately mapped video/control and audio processors.
- **CR-D01 — Resident direct-threaded cartridge kernel** · [Cosmic Raiders](https://github.com/astrocadester/cosmicrdb/blob/main/docs/dna-design-reference.md) — Use original common cartridge runtime with game-specific native and threaded services.
- **CR-D03 — Separate orchestration from native services** · [Cosmic Raiders](https://github.com/astrocadester/cosmicrdb/blob/main/docs/dna-design-reference.md) — Native timer lookup, vector mathematics and drawing code can survive changes to high-level orchestration.
- **CB-D01 — Common direct-threaded cartridge kernel** · [Coloring Book](https://github.com/astrocadester/colbook/blob/main/docs/dna-design-reference.md) — Reuse native runtime and maintain operand-aware dictionary mapping.
- **CB-D02 — Explicit BIOS context bridge** · [Coloring Book](https://github.com/astrocadester/colbook/blob/main/docs/dna-design-reference.md) — Preserve interpreter registers, firmware frame and stack context across resident service calls.
- **DP-D01 — Extensible byte-command dictionary** · [Double Play](https://github.com/astrocadester/double-play/blob/main/docs/dna-design-reference.md) — Grow a compact game vocabulary while retaining stable native dispatch and frame handoff.
- **TB-D01 — Indexed command execution and native frame handoff** · [Tornado Baseball](https://github.com/astrocadester/tornado-baseball/blob/main/docs/dna-design-reference.md) — Compact high-level logic with explicit native real-time scheduling boundary.
- **EI-D01 — Script subroutine and frame contract** · [Extra Inning](https://github.com/astrocadester/extra-inning/blob/main/docs/dna-design-reference.md) — Preserve script continuations while separating interpreter and native frame work.
- **AB-D01 — Dual token and textual command paths** · [Bally BASIC and AstroBASIC](https://github.com/astrocadester/astrocade-basic/blob/main/docs/dna-design-reference.md) — Support compact native-token dispatch alongside textual command matching; keep representation and execution explicit.
- **AB-D02 — Token-aware editing and rendering** · [Bally BASIC and AstroBASIC](https://github.com/astrocadester/astrocade-basic/blob/main/docs/dna-design-reference.md) — Use a shared keyword vocabulary for parser, editing and presentation.
- **BI-D01 — Resident UPI dispatch** · [Bally Astrocade System ROM](https://github.com/astrocadester/astrocade-bios/blob/main/docs/dna-design-reference.md) — Reuse original native BIOS service contracts and explicit inline parameter formats.
- **GM-D01 — Packed command and operand flags** · [Guided Missile](https://github.com/astrocadester/gmissile/blob/main/docs/dna-design-reference.md) — Compact command encoding with explicit operand width and opcode extraction.
- **PT-D02 — Bounded native sound service dispatch** · [Pitstop](https://github.com/astrocadester/pitstop/blob/main/docs/dna-design-reference.md) — Range-check native callback index and preserve registers across service entry.

### Scheduling and Object State

- **SM-D01 — Shared vector pool** · [Sea Wolf / Missile](https://github.com/astrocadester/SeaWolf-Missile/blob/main/docs/dna-design-reference.md) — Reusable BIOS vector records, allocated by actor class and owner.
- **SM-D02 — Bounded interrupt work** · [Sea Wolf / Missile](https://github.com/astrocadester/SeaWolf-Missile/blob/main/docs/dna-design-reference.md) — Alternate object cursors and service independent reload/spawn timers while foreground handles UPI events.
- **SW2-D01 — Fixed-point object state** · [Sea Wolf II](https://github.com/astrocadester/SeaWolfII/blob/main/docs/dna-design-reference.md) — Reusable object ABI with stored bitmap, graphics mode, timer and prior write address.
- **SW2-D02 — Data-driven raster schedule** · [Sea Wolf II](https://github.com/astrocadester/SeaWolfII/blob/main/docs/dna-design-reference.md) — Schedule palette changes, IM 2 vectors and motion state; separate full frame service from lightweight raster work.
- **WW-D03 — Repeat-service command** · [Wizard of Wor](https://github.com/astrocadester/WizardOfWor/blob/main/docs/dna-design-reference.md) — Cooperative high-level sequences that repeat a service step while the native engine processes events.
- **RR-D01 — Actor-specific tasks** · [Robby Roto](https://github.com/astrocadester/RobbyRoto/blob/main/docs/dna-design-reference.md) — Separate actor vocabulary and task responsibilities from interrupt-level input monitoring.
- **GF75-D02 — Inline object initialization** · [Gun Fight](https://github.com/astrocadester/gunfight/blob/main/docs/dna-design-reference.md) — Data-driven initialization of fixed-size object records.
- **EB-D02 — Playaction records** · [Extra Bases](https://github.com/astrocadester/ExtraBases/blob/main/docs/dna-design-reference.md) — Combine fixed-point movement, animation and update count in compact action data.
- **TC-D02 — Rotating object update tables** · [Treasure Cove](https://github.com/astrocadester/treasure/blob/main/docs/dna-design-reference.md) — Bounded per-interrupt actor updates using address tables.
- **SC-D01 — Native object processing** · [Solar Conqueror](https://github.com/astrocadester/solarcnq/blob/main/docs/dna-design-reference.md) — Reusable object slots and native overlap/bounds services.
- **BH-D02 — Explicit scheduler yield** · [Boot Hill](https://github.com/astrocadester/boothill/blob/main/docs/dna-design-reference.md) — Share a native frame handoff contract across game scripts.
- **DP-D02 — Native installation of interpreted programs** · [Double Play](https://github.com/astrocadester/double-play/blob/main/docs/dna-design-reference.md) — Select state-specific programs by changing a cursor instead of duplicating native control loops.
- **TB-D02 — Debounced native input-to-event vectors** · [Tornado Baseball](https://github.com/astrocadester/tornado-baseball/blob/main/docs/dna-design-reference.md) — Require matching samples and route changed input bits through reusable handler tables.
- **EI-D02 — Native event-driven script selection** · [Extra Inning](https://github.com/astrocadester/extra-inning/blob/main/docs/dna-design-reference.md) — Use native events to schedule high-level game sequences.
- **FB-D01 — Extending standard vector records** · [Football](https://github.com/astrocadester/football/blob/main/docs/dna-design-reference.md) — Extend a shared BIOS ABI with application movement pointer, countdown and animation phase.
- **FB-D02 — Object update with XOR erase and collision read** · [Football](https://github.com/astrocadester/football/blob/main/docs/dna-design-reference.md) — Coordinated erase, move, boundary update, redraw and intercept handling.
- **LF-D03 — Resident event dispatch** · [Life](https://github.com/astrocadester/life/blob/main/docs/dna-design-reference.md) — Use BIOS event descriptor and handler tables from compact native programs.
- **BI-D02 — Standard hardware vector contract** · [Bally Astrocade System ROM](https://github.com/astrocadester/astrocade-bios/blob/main/docs/dna-design-reference.md) — Share vector-record layout, fixed-point motion and drawing services across cartridges.
- **BI-D03 — Event-driven calculator states** · [Bally Astrocade System ROM](https://github.com/astrocadester/astrocade-bios/blob/main/docs/dna-design-reference.md) — Separate input translation, handler dispatch and application state.
- **GM-D02 — Repeat across fixed-size records** · [Guided Missile](https://github.com/astrocadester/gmissile/blob/main/docs/dna-design-reference.md) — Apply a bounded operation to indexed records without repeating full command payload.
- **BP-D01 — Pending-bit event scheduler** · [Baby Pac-Man](https://github.com/astrocadester/babypac/blob/main/docs/dna-design-reference.md) — Select and atomically clear pending events, then execute native callbacks outside the critical section.
- **PP-D05 — Counted action lists and child tasks** · [Professor Pac-Man](https://github.com/astrocadester/ProfessorPacMan/blob/main/docs/dna-design-reference.md) — Composable TERSE scheduling and high-level state machines.
- **PP-D08 — Timed, data-driven animation lists** · [Professor Pac-Man](https://github.com/astrocadester/ProfessorPacMan/blob/main/docs/dna-design-reference.md) — Reusable animation vocabulary with native frame advancement.

### Graphics and Presentation

- **GF-D03 — Hardware-assisted pixel transfer** · [Gorf](https://github.com/astrocadester/Gorf/blob/main/docs/dna-design-reference.md) — Native drawing words that encapsulate hardware transfer setup.
- **SZ-D02 — Packed bitmap records** · [Space Zap](https://github.com/astrocadester/SpaceZap/blob/main/docs/dna-design-reference.md) — Shared hotspot and geometry interface feeding native hardware bitmap transfers.
- **EB-D03 — Common image records** · [Extra Bases](https://github.com/astrocadester/ExtraBases/blob/main/docs/dna-design-reference.md) — Native image-drawing vocabulary with geometry shared across patterns.
- **TC-D01 — BIOS command-based presentation** · [Treasure Cove](https://github.com/astrocadester/treasure/blob/main/docs/dna-design-reference.md) — Parameter-driven screen construction and reusable pattern placement.
- **ZZ-D02 — Locale pointer dispatch** · [280-ZZZAP](https://github.com/astrocadester/280-zzzap/blob/main/docs/dna-design-reference.md) — Select localized message tables without changing common display code.
- **CM-D01 — Caller-selected locale tables** · [Checkmate](https://github.com/astrocadester/checkmate/blob/main/docs/dna-design-reference.md) — Share locale selection across code and data pointer tables.
- **CB-D03 — Native graphical algorithms behind TERSE words** · [Coloring Book](https://github.com/astrocadester/colbook/blob/main/docs/dna-design-reference.md) — Factor graphics algorithms into reusable native services and readable high-level words.
- **LF-D02 — Interleaved framebuffer working planes** · [Life](https://github.com/astrocadester/life/blob/main/docs/dna-design-reference.md) — Reuse packed pixel bits as working planes to reduce RAM requirements.
- **BP-D02 — Domain-specific record engines** · [Baby Pac-Man](https://github.com/astrocadester/babypac/blob/main/docs/dna-design-reference.md) — Factor compact record formats by processor and function with explicit interprocessor interfaces.
- **PP-D01 — Indexed glyph library** · [Professor Pac-Man](https://github.com/astrocadester/ProfessorPacMan/blob/main/docs/dna-design-reference.md) — Shared glyph table and proportional-text renderer.
- **PP-D02 — Common native image ABI** · [Professor Pac-Man](https://github.com/astrocadester/ProfessorPacMan/blob/main/docs/dna-design-reference.md) — Reusable object image records and native graphics callbacks.

### Movement and Spatial Algorithms

- **RR-D02 — Graph routing and path state** · [Robby Roto](https://github.com/astrocadester/RobbyRoto/blob/main/docs/dna-design-reference.md) — Factor pathfinding into queue/tree exploration and target-directed path selection.
- **RR-D03 — Vector mathematics** · [Robby Roto](https://github.com/astrocadester/RobbyRoto/blob/main/docs/dna-design-reference.md) — Reusable distance, delta, division and bearing vocabulary for actor movement.
- **AM-D02 — Packed cell data** · [Amazing Maze](https://github.com/astrocadester/amazing-maze/blob/main/docs/dna-design-reference.md) — Separate logical cell data from the bitmap and use compact directional boundary tests.
- **NK-D01 — Factored procedural scenery** · [Nuke the Bastards](https://github.com/astrocadester/nuke/blob/main/docs/dna-design-reference.md) — Factor procedural scene construction into shared subroutines and retain reproducibility state.
- **PP-D09 — Quarter-wave vector projection** · [Professor Pac-Man](https://github.com/astrocadester/ProfessorPacMan/blob/main/docs/dna-design-reference.md) — Compact directional motion lookup and native projection word.

### Bank Switching, Memory and Native Services

- **ZZ-D01 — Native restart services** · [280-ZZZAP](https://github.com/astrocadester/280-zzzap/blob/main/docs/dna-design-reference.md) — Compact common native helpers and explicit inline-operand contracts.
- **BR-D01 — Relocatable program storage** · [Blue RAM BASIC 1.1](https://github.com/astrocadester/Blue-RAM-1.1/blob/main/docs/dna-design-reference.md) — Separate fixed workspace from program extent when expanding memory.
- **TP-D02 — Bank-qualified execution** · [Ten Pin Deluxe](https://github.com/astrocadester/tenpindx/blob/main/docs/dna-design-reference.md) — Record CPU window, logical bank and physical ROM independently in cartridge tooling.
- **DD-D01 — Bank-local exported definitions** · [Demons & Dragons](https://github.com/astrocadester/demndrgn/blob/main/docs/dna-design-reference.md) — Resident bank manager with stable exported entry vectors and separately linked modules.
- **DD-D02 — Bank-local executable and asset modules** · [Demons & Dragons](https://github.com/astrocadester/demndrgn/blob/main/docs/dna-design-reference.md) — Package bank-specific runtime entrypoints and data with explicit lifetime requirements.
- **LF-D01 — BASIC bootstrap to relocatable native code** · [Life](https://github.com/astrocadester/life/blob/main/docs/dna-design-reference.md) — Mix high-level loaders with compact resident native kernels, documenting load and execution addresses.
- **PT-D01 — RAM-vector interrupt indirection** · [Pitstop](https://github.com/astrocadester/pitstop/blob/main/docs/dna-design-reference.md) — Switch native interrupt handlers through a stable RAM vector while preserving the caller context.
- **PP-D03 — Bank-resident data can span devices** · [Professor Pac-Man](https://github.com/astrocadester/ProfessorPacMan/blob/main/docs/dna-design-reference.md) — Separate logical object extent from physical ROM segments.
- **PP-D04 — Fixed runtime and bank-local modules** · [Professor Pac-Man](https://github.com/astrocadester/ProfessorPacMan/blob/main/docs/dna-design-reference.md) — Resident bank manager, stable module entry contract and returns.
- **PP-D06 — Parallel score/initials records** · [Professor Pac-Man](https://github.com/astrocadester/ProfessorPacMan/blob/main/docs/dna-design-reference.md) — Compact persistent data layouts with synchronized record updates.

### Sound Engine Architecture

- **TC-D03 — Sound effects with continuation** · [Treasure Cove](https://github.com/astrocadester/treasure/blob/main/docs/dna-design-reference.md) — Save interpreter continuation, restore audio state and resume background audio.
- **SC-D02 — Versioned sound vocabulary** · [Solar Conqueror](https://github.com/astrocadester/solarcnq/blob/main/docs/dna-design-reference.md) — Version-aware event command tables and bounded periodic modulation.
- **TP-D03 — Interprocessor sound-command mailbox** · [Ten Pin Deluxe](https://github.com/astrocadester/tenpindx/blob/main/docs/dna-design-reference.md) — Separate event production from sound-command execution.
- **DD-D03 — Separate sound command interface** · [Demons & Dragons](https://github.com/astrocadester/demndrgn/blob/main/docs/dna-design-reference.md) — Keep sound event emission distinct from sound subsystem execution and qualification.
- **CR-D02 — Parameterized native sound modulation** · [Cosmic Raiders](https://github.com/astrocadester/cosmicrdb/blob/main/docs/dna-design-reference.md) — Small data-driven audio engine with current, step, target, countdown and reload fields; specify modular stepping and shared mute behavior.
- **DP-D03 — Separated audio event and register data** · [Double Play](https://github.com/astrocadester/double-play/blob/main/docs/dna-design-reference.md) — Separate register parameters from timing/event control and invoke effects from game callbacks.
- **BI-D04 — Resident audio interpreter contract** · [Bally Astrocade System ROM](https://github.com/astrocadester/astrocade-bios/blob/main/docs/dna-design-reference.md) — Keep sound command stream, interpreter state and timing distinct from application scheduling.
- **BZ-D01 — Tick-driven sound-effect command engine** · [Berzerk](https://github.com/astrocadester/berzerk/blob/main/docs/dna-design-reference.md) — Compact time-sliced sound programs with explicit yield, loops and state parameters.

### Development Tools and Diagnostics

- **TP-D04 — Preserved original XC vocabulary** · [Ten Pin Deluxe](https://github.com/astrocadester/tenpindx/blob/main/docs/dna-design-reference.md) — Compare compiler environments using exact artifacts and word signatures; preserve source whitespace and boundaries.
- **DD-D04 — Block-oriented development artifacts** · [Demons & Dragons](https://github.com/astrocadester/demndrgn/blob/main/docs/dna-design-reference.md) — Preserve block-file boundaries and distinguish development remnants from executable data.
- **MG-D01 — Original pattern-production workflow** · [Ms. Gorf](https://github.com/astrocadester/msgorf/blob/main/docs/dna-design-reference.md) — Keep editable artwork, native pattern vocabulary, compiler state and generated target objects distinct.
- **MUT-D01 — Descriptor-driven tester interfaces** · [Midway Universal Tester](https://github.com/astrocadester/MidwayUniversalTester/blob/main/docs/dna-design-reference.md) — Use reusable encoder, lamp, GPIO and RAM-to-output descriptor handlers across module-specific diagnostics.
- **PP-D07 — Per-bank diagnostic signatures** · [Professor Pac-Man](https://github.com/astrocadester/ProfessorPacMan/blob/main/docs/dna-design-reference.md) — Bank qualification and deployment identity.

## Repository References

| Project | Pattern IDs | Design reference |
| --- | --- | --- |
| 280-ZZZAP | ZZ-D01, ZZ-D02 | [Design Reference](https://github.com/astrocadester/280-zzzap/blob/main/docs/dna-design-reference.md) |
| Amazing Maze | AM-D01, AM-D02 | [Design Reference](https://github.com/astrocadester/amazing-maze/blob/main/docs/dna-design-reference.md) |
| Baby Pac-Man | BP-D01, BP-D02 | [Design Reference](https://github.com/astrocadester/babypac/blob/main/docs/dna-design-reference.md) |
| Bally Astrocade System ROM | BI-D01, BI-D02, BI-D03, BI-D04 | [Design Reference](https://github.com/astrocadester/astrocade-bios/blob/main/docs/dna-design-reference.md) |
| Bally BASIC and AstroBASIC | AB-D01, AB-D02 | [Design Reference](https://github.com/astrocadester/astrocade-basic/blob/main/docs/dna-design-reference.md) |
| Berzerk | BZ-D01 | [Design Reference](https://github.com/astrocadester/berzerk/blob/main/docs/dna-design-reference.md) |
| Blue RAM BASIC 1.1 | BR-D01 | [Design Reference](https://github.com/astrocadester/Blue-RAM-1.1/blob/main/docs/dna-design-reference.md) |
| Boot Hill | BH-D01, BH-D02 | [Design Reference](https://github.com/astrocadester/boothill/blob/main/docs/dna-design-reference.md) |
| Checkmate | CM-D01 | [Design Reference](https://github.com/astrocadester/checkmate/blob/main/docs/dna-design-reference.md) |
| Coloring Book | CB-D01, CB-D02, CB-D03 | [Design Reference](https://github.com/astrocadester/colbook/blob/main/docs/dna-design-reference.md) |
| Cosmic Raiders | CR-D01, CR-D02, CR-D03 | [Design Reference](https://github.com/astrocadester/cosmicrdb/blob/main/docs/dna-design-reference.md) |
| Demons & Dragons | DD-D01, DD-D02, DD-D03, DD-D04 | [Design Reference](https://github.com/astrocadester/demndrgn/blob/main/docs/dna-design-reference.md) |
| Desert Gun | DG-D01, DG-D02 | [Design Reference](https://github.com/astrocadester/desert-gun/blob/main/docs/dna-design-reference.md) |
| Double Play | DP-D01, DP-D02, DP-D03 | [Design Reference](https://github.com/astrocadester/double-play/blob/main/docs/dna-design-reference.md) |
| Extra Bases | EB-D01, EB-D02, EB-D03 | [Design Reference](https://github.com/astrocadester/ExtraBases/blob/main/docs/dna-design-reference.md) |
| Extra Inning | EI-D01, EI-D02 | [Design Reference](https://github.com/astrocadester/extra-inning/blob/main/docs/dna-design-reference.md) |
| Football | FB-D01, FB-D02 | [Design Reference](https://github.com/astrocadester/football/blob/main/docs/dna-design-reference.md) |
| Gorf | GF-D01, GF-D02, GF-D03 | [Design Reference](https://github.com/astrocadester/Gorf/blob/main/docs/dna-design-reference.md) |
| Guided Missile | GM-D01, GM-D02 | [Design Reference](https://github.com/astrocadester/gmissile/blob/main/docs/dna-design-reference.md) |
| Gun Fight | GF75-D01, GF75-D02 | [Design Reference](https://github.com/astrocadester/gunfight/blob/main/docs/dna-design-reference.md) |
| Life | LF-D01, LF-D02, LF-D03 | [Design Reference](https://github.com/astrocadester/life/blob/main/docs/dna-design-reference.md) |
| Midway Universal Tester | MUT-D01 | [Design Reference](https://github.com/astrocadester/MidwayUniversalTester/blob/main/docs/dna-design-reference.md) |
| Ms. Gorf | MG-D01 | [Design Reference](https://github.com/astrocadester/msgorf/blob/main/docs/dna-design-reference.md) |
| Nuke the Bastards | NK-D01 | [Design Reference](https://github.com/astrocadester/nuke/blob/main/docs/dna-design-reference.md) |
| Pitstop | PT-D01, PT-D02 | [Design Reference](https://github.com/astrocadester/pitstop/blob/main/docs/dna-design-reference.md) |
| Professor Pac-Man | PP-D01, PP-D02, PP-D03, PP-D04, PP-D05, PP-D06, PP-D07, PP-D08, PP-D09 | [Design Reference](https://github.com/astrocadester/ProfessorPacMan/blob/main/docs/dna-design-reference.md) |
| Robby Roto | RR-D01, RR-D02, RR-D03 | [Design Reference](https://github.com/astrocadester/RobbyRoto/blob/main/docs/dna-design-reference.md) |
| Sea Wolf | SW-D01 | [Design Reference](https://github.com/astrocadester/seawolf/blob/main/docs/dna-design-reference.md) |
| Sea Wolf / Missile | SM-D01, SM-D02 | [Design Reference](https://github.com/astrocadester/SeaWolf-Missile/blob/main/docs/dna-design-reference.md) |
| Sea Wolf II | SW2-D01, SW2-D02, SW2-D03 | [Design Reference](https://github.com/astrocadester/SeaWolfII/blob/main/docs/dna-design-reference.md) |
| Solar Conqueror | SC-D01, SC-D02 | [Design Reference](https://github.com/astrocadester/solarcnq/blob/main/docs/dna-design-reference.md) |
| Space Zap | SZ-D01, SZ-D02 | [Design Reference](https://github.com/astrocadester/SpaceZap/blob/main/docs/dna-design-reference.md) |
| Ten Pin Deluxe | TP-D01, TP-D02, TP-D03, TP-D04 | [Design Reference](https://github.com/astrocadester/tenpindx/blob/main/docs/dna-design-reference.md) |
| Tornado Baseball | TB-D01, TB-D02 | [Design Reference](https://github.com/astrocadester/tornado-baseball/blob/main/docs/dna-design-reference.md) |
| Treasure Cove | TC-D01, TC-D02, TC-D03 | [Design Reference](https://github.com/astrocadester/treasure/blob/main/docs/dna-design-reference.md) |
| Wizard of Wor | WW-D01, WW-D02, WW-D03 | [Design Reference](https://github.com/astrocadester/WizardOfWor/blob/main/docs/dna-design-reference.md) |

## Maintaining the Reference

- Each project maintains `docs/dna-design-reference.md`. Capture established techniques with a stable ID, original addresses or symbols, mechanism, reuse application and important hardware or runtime preconditions.
- Keep detailed technical explanations in their project guides and link to them from the concise design page.
- Index new IDs here by topic during release review. Preserve IDs across ownership transfers and repository reorganizations.
- Treat related software as architectural comparisons and identify the operating system, interpreter or hardware interface each uses.
