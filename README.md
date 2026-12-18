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

