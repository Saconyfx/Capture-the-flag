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
│   └── (challenges/
│   └── (challenges )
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
