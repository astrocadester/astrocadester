# DNA Design Reference

Original software techniques from Dave Nutting Associates and related Bally Professional Arcade software, organized for reuse in TERSE development, native libraries, ROM tools and technical writing.

## Design Patterns by Topic

### Interpreters and native interfaces

- **GF-D01 — Direct-threaded execution** · [Gorf](https://github.com/astrocadester/Gorf/blob/main/docs/TERSE_ARCHITECTURE.md)
- **GF-D02 — Inline operand widths** · [Gorf](https://github.com/astrocadester/Gorf/blob/main/docs/TERSE_ARCHITECTURE.md#inline-operands)
- **SW2-D03 — Direct-threaded TERSE** · [Sea Wolf II](https://github.com/astrocadester/SeaWolfII/blob/main/README.md#terse-execution-architecture)
- **WW-D01 — Native return-chain dispatch** · [Wizard of Wor](https://github.com/astrocadester/WizardOfWor/blob/main/docs/ARCHITECTURE.md#dispatch)
- **WW-D02 — Nested command streams** · [Wizard of Wor](https://github.com/astrocadester/WizardOfWor/blob/main/docs/ARCHITECTURE.md#nested-commands)
- **SZ-D01 — Byte-token dispatch** · [Space Zap](https://github.com/astrocadester/SpaceZap/blob/main/Space_Zap_Disassembly.asm)
- **GF75-D01 — Indexed command interpreter** · [Gun Fight](https://github.com/astrocadester/gunfight/blob/main/README.md#indexed-game-command-interpreter)
- **DG-D01 — Indexed native dispatch and frame handoff** · [Desert Gun](https://github.com/astrocadester/desert-gun/blob/main/docs/DESERT-GUN-TECHNICAL-REFERENCE.md#fetch-dispatch-and-return)
- **DG-D02 — Native continuation trampoline** · [Desert Gun](https://github.com/astrocadester/desert-gun/blob/main/docs/DESERT-GUN-TECHNICAL-REFERENCE.md#fetch-dispatch-and-return)
- **EB-D01 — Byte-token TERSE** · [Extra Bases](https://github.com/astrocadester/ExtraBases/blob/main/README.md#terse-execution-architecture)
- **SW-D01 — Compact script and interrupt engine** · [Sea Wolf](https://github.com/astrocadester/seawolf/blob/main/README.md#interpreter)
- **AM-D01 — Range-checked indexed dispatch** · [Amazing Maze](https://github.com/astrocadester/amazing-maze/blob/main/README.md#game-command-interpreter)
- **BH-D01 — Indexed game scripting** · [Boot Hill](https://github.com/astrocadester/boothill/blob/main/README.md#game-interpreter)

### Scheduling and object state

- **SM-D01 — Shared vector pool** · [Sea Wolf / Missile](https://github.com/astrocadester/SeaWolf-Missile/blob/main/README.md#vector-object-pool)
- **SM-D02 — Bounded interrupt work** · [Sea Wolf / Missile](https://github.com/astrocadester/SeaWolf-Missile/blob/main/README.md#im-2-interrupt-path)
- **SW2-D01 — Fixed-point object state** · [Sea Wolf II](https://github.com/astrocadester/SeaWolfII/blob/main/README.md#object-record-ownership)
- **SW2-D02 — Data-driven raster schedule** · [Sea Wolf II](https://github.com/astrocadester/SeaWolfII/blob/main/README.md#raster-interrupt-scheduler)
- **WW-D03 — Repeat-service command** · [Wizard of Wor](https://github.com/astrocadester/WizardOfWor/blob/main/docs/ARCHITECTURE.md#real-time-gameplay)
- **RR-D01 — Actor-specific tasks** · [Robby Roto](https://github.com/astrocadester/RobbyRoto/blob/main/docs/Robby_Roto_TERSE_source_index.md)
- **GF75-D02 — Inline object initialization** · [Gun Fight](https://github.com/astrocadester/gunfight/blob/main/README.md#indexed-game-command-interpreter)
- **EB-D02 — Playaction records** · [Extra Bases](https://github.com/astrocadester/ExtraBases/blob/main/README.md#vector-animation-and-playactions)
- **TC-D02 — Rotating object update tables** · [Treasure Cove](https://github.com/astrocadester/treasure/blob/main/docs/software-architecture.md#bringing-the-game-to-life)
- **SC-D01 — Native object processing** · [Solar Conqueror](https://github.com/astrocadester/solarcnq/blob/main/README.md#native-object-processing)
- **BH-D02 — Explicit scheduler yield** · [Boot Hill](https://github.com/astrocadester/boothill/blob/main/docs/INTERPRETER.md)

### Graphics and presentation

- **GF-D03 — Hardware-assisted pixel transfer** · [Gorf](https://github.com/astrocadester/Gorf/blob/main/README.md#function-generator-and-video-hardware)
- **SZ-D02 — Packed bitmap records** · [Space Zap](https://github.com/astrocadester/SpaceZap/blob/main/Space_Zap_Disassembly.asm)
- **EB-D03 — Common image records** · [Extra Bases](https://github.com/astrocadester/ExtraBases/blob/main/README.md#graphics-and-text)
- **TC-D01 — BIOS command-based presentation** · [Treasure Cove](https://github.com/astrocadester/treasure/blob/main/docs/software-architecture.md#drawing-the-underwater-world)
- **ZZ-D02 — Locale pointer dispatch** · [280-ZZZAP](https://github.com/astrocadester/280-zzzap/blob/main/README.md#architecture)
- **CM-D01 — Caller-selected locale tables** · [Checkmate](https://github.com/astrocadester/checkmate/blob/main/README.md#language-selector-and-interpreter)

### Movement and spatial algorithms

- **RR-D02 — Graph routing and path state** · [Robby Roto](https://github.com/astrocadester/RobbyRoto/blob/main/docs/Robby_Roto_TERSE_source_index.md)
- **RR-D03 — Vector mathematics** · [Robby Roto](https://github.com/astrocadester/RobbyRoto/blob/main/docs/Robby_Roto_TERSE_source_index.md)
- **AM-D02 — Packed cell data** · [Amazing Maze](https://github.com/astrocadester/amazing-maze/blob/main/README.md#maze-engine-and-game-state)

### Native services and memory

- **ZZ-D01 — Native restart services** · [280-ZZZAP](https://github.com/astrocadester/280-zzzap/blob/main/README.md#architecture)
- **BR-D01 — Relocatable program storage** · [Blue RAM BASIC 1.1](https://github.com/astrocadester/Blue-RAM-1.1/blob/main/README.md#program-storage-and-long-program-setup)

### Sound engine architecture

- **TC-D03 — Sound effects with continuation** · [Treasure Cove](https://github.com/astrocadester/treasure/blob/main/docs/software-architecture.md#music-and-sound-effects)
- **SC-D02 — Versioned sound vocabulary** · [Solar Conqueror](https://github.com/astrocadester/solarcnq/blob/main/README.md#sound-interpreter)

## Repository References

Each disassembly maintains its own technical detail. The standard reusable-findings page is `docs/dna-design-reference.md`. Each row has a stable pattern ID, original source location, reuse implication and reference link. The index links to the original technical references as the repository pages are established.

| Project | Pattern IDs | Technical reference |
| --- | --- | --- |
| 280-ZZZAP | ZZ-D01, ZZ-D02 | [Repository](https://github.com/astrocadester/280-zzzap) |
| Amazing Maze | AM-D01, AM-D02 | [Repository](https://github.com/astrocadester/amazing-maze) |
| Blue RAM BASIC 1.1 | BR-D01 | [Repository](https://github.com/astrocadester/Blue-RAM-1.1) |
| Boot Hill | BH-D01, BH-D02 | [Repository](https://github.com/astrocadester/boothill) |
| Checkmate | CM-D01 | [Repository](https://github.com/astrocadester/checkmate) |
| Desert Gun | DG-D01, DG-D02 | [Repository](https://github.com/astrocadester/desert-gun) |
| Extra Bases | EB-D01, EB-D02, EB-D03 | [Repository](https://github.com/astrocadester/ExtraBases) |
| Gorf | GF-D01, GF-D02, GF-D03 | [Repository](https://github.com/astrocadester/Gorf) |
| Gun Fight | GF75-D01, GF75-D02 | [Repository](https://github.com/astrocadester/gunfight) |
| Robby Roto | RR-D01, RR-D02, RR-D03 | [Repository](https://github.com/astrocadester/RobbyRoto) |
| Sea Wolf | SW-D01 | [Repository](https://github.com/astrocadester/seawolf) |
| Sea Wolf / Missile | SM-D01, SM-D02 | [Repository](https://github.com/astrocadester/SeaWolf-Missile) |
| Sea Wolf II | SW2-D01, SW2-D02, SW2-D03 | [Repository](https://github.com/astrocadester/SeaWolfII) |
| Solar Conqueror | SC-D01, SC-D02 | [Repository](https://github.com/astrocadester/solarcnq) |
| Space Zap | SZ-D01, SZ-D02 | [Repository](https://github.com/astrocadester/SpaceZap) |
| Treasure Cove | TC-D01, TC-D02, TC-D03 | [Repository](https://github.com/astrocadester/treasure) |
| Wizard of Wor | WW-D01, WW-D02, WW-D03 | [Repository](https://github.com/astrocadester/WizardOfWor) |

## Maintaining the Reference

- Capture established techniques when reviewing original source or ROMs. Record the addresses or symbols, original mechanism, reuse implication and important hardware or runtime preconditions.
- Keep detailed technical explanations in their project guides; keep the design page concise and link to those guides.
- Index new IDs here by topic during release review. Preserve IDs when reorganizing documents or transferring repositories.
- Treat related implementations as comparisons and identify the operating-system, interpreter or hardware interface each uses.
