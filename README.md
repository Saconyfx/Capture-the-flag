# CTF Projects

A collection of Capture The Flag (CTF) challenges designed and developed by me.
This repository contains CTF challenges I have built across different areas
of sec, with each challenge designed around a specific vulnerability, attack technique, or security concept

## Categories

### 🌐 Web Exploitation (`web/`)
Bugs in an HTTP application — SSRF, SQLi, auth bypass, misconfigured
storage/APIs. Solved with a browser, curl, or Burp; no binary tooling
required.

### 💥 Pwn / Binary Exploitation (`pwn/`)
Memory-corruption bugs in a compiled binary — buffer overflows, ROP,
heap bugs. Solved with a debugger, disassembler, and an exploit script;
usually connects to a service over `nc`.

### 🔍 Reverse Engineering (`reversing/`)
Understanding a compiled binary without necessarily exploiting memory
corruption — obfuscated checks, custom VMs/bytecode, keygens. Solved with
a disassembler/decompiler; the goal is comprehension, not crash primitives.

## Repository Structure

```
ctf-projects/
├── web/
│   └── challenges/
├── pwn/
│   └── challenges/      
├── reversing/
│   └── challenges/       
└── README.md
```

Inside each challenge directory you'll typically find:
 
```
<category>/challenge-xx-name/
├── README.md             # setup steps, hints, and the concept being taught
├── docker-compose.yml    # (web) OR Dockerfile + binary (pwn/reversing)
├── src/ (or app/, web/, etc. depending on the challenge)
└── solver/                # reference solve, proves the intended path works
```
 

## Challenge Index
 
| Category | # | Name | Difficulty | Folder |
|----------|---|------|------------|--------|
| Web | 01 | Link Preview | Medium–Hard | `web/challenge-01-link-preview/` |
 
More challenges get added to this table as they're built.



## Running a Challenge
 
### Web (`web/`)
 
Self-contained via Docker; spins up the full app (and any internal
services) and exposes only the player-facing port:
 
```
cd web/challenge-xx-name
docker compose build
docker compose up
```
 
Then open the printed URL (e.g. `http://localhost:8000`) in a browser, or
drive it with `curl`/Burp as the challenge's README describes.


### Pwn / Binary Exploitation (`pwn/`)
 
Each challenge ships the exact binary that's running inside the container,
so local analysis matches the remote target byte-for-byte:
 
```
cd pwn/challenge-xx-name
docker compose build
docker compose up -d          # starts the vulnerable service
nc localhost <port>           # connect, same as a player would remotely
```

To work on the exploit locally without touching the network service:
 
```
cd pwn/challenge-xx-name
chmod +x ./chall               # the provided binary
./chall                        # run it directly to test input/behavior
gdb ./chall                    # or pwndbg/gef for step-through debugging
python3 solver/solve.py localhost <port>   # run the reference exploit
```
 
The challenge's own README gives the exact binary name, protections
enabled (NX/ASLR/canary/PIE), and libc version if one is provided.


### Reverse Engineering (`reversing/`)
 
No remote service to connect to — the binary itself is the challenge.
Analyze it locally with your tool of choice, then extract the flag:
 
```
cd reversing/challenge-xx-name
chmod +x ./chall
./chall                         # run it to see expected behavior/prompts
ghidra ./chall                  # or IDA / Binary Ninja / radare2 for static analysis
objdump -d ./chall | less       # quick disassembly without a full GUI tool
strings ./chall                 # often a fast first pass
python3 solver/solve.py         # run the reference solve (e.g. a keygen or input generator)
```
 
The challenge's own README will note whether a specific tool/version is
expected (e.g. a custom VM needs a specific emulator) and whether the
binary should be run on a specific architecture.


## Conventions Used Across Challenges
 
- Every challenge has a single flag in the format `CTF{...}`
- Every challenge's README includes **tiered hints** so a player can nudge
  themselves forward without the full solve being spoiled
- Every challenge ships a `solver/` (or equivalent exploit script) that
  proves the intended solve path actually works, so nothing is handed out
  broken
- Nothing in any challenge reaches outside its own container(s)/sandbox —
  these are built to be solved in isolation, not against any real or
  third-party system
 

 ## Disclaimer
 
The challenges and vulnerabilities in this repository are intentionally
created for educational and authorized security testing purposes.
Do not use the techniques demonstrated in these challenges against systems
without explicit authorization.
