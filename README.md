# Nintendo Haiku

Randomly selects one of 27 Nintendo-themed haikus (A–Z + Ñ) from `haikus/`.

## How to run

| Language | Command |
|---|---|
| Python | `uv run src/random_haiku.py` |
| TypeScript | `bun src/random_haiku.ts` |
| Elixir | `elixir src/random_haiku.exs` |
| Racket | `racket src/random_haiku.rkt` |
| C | `cc -o bin/random_haiku src/random_haiku.c && bin/random_haiku` |
| Go | `go build -o bin/random_haiku_go src/random_haiku.go && bin/random_haiku_go` |
| Zig | `zig build-exe src/random_haiku.zig -femit-bin=bin/random_haiku_zig && bin/random_haiku_zig` |
| ARM64 asm | `as -o bin/random_haiku.o src/random_haiku.s && ld -o bin/random_haiku_asm bin/random_haiku.o -lSystem -syslibroot $(xcrun --show-sdk-path) -e _main && bin/random_haiku_asm` |

## Stats

### By lines of code (fewest first)

| Rank | Language | File | Lines |
|---|---|---|---|
| 1 | Elixir | `random_haiku.exs` | 7 |
| 2 | TypeScript | `random_haiku.ts` | 11 |
| 3 | Python | `random_haiku.py` | 15 |
| 4 | Racket | `random_haiku.rkt` | 22 |
| 5 | Go | `random_haiku.go` | 26 |
| 6 | C | `random_haiku.c` | 38 |
| 7 | Zig | `random_haiku.zig` | 43 |
| 8 | ARM64 asm | `random_haiku.s` | 193 |

### By performance — 100 runs wall time (fastest first)

| Rank | Language | 100 runs | Avg per run | Notes |
|---|---|---|---|---|
| 1 | Elixir | 0.226s | 2.3ms | 100 iterations on a single BEAM instance |
| 2 | ARM64 asm | 0.363s | 3.6ms | |
| 3 | Zig | 0.447s | 4.5ms | |
| 4 | C | 0.486s | 4.9ms | |
| 5 | Go | 0.514s | 5.1ms | |
| 6 | TypeScript (Bun) | 1.348s | 13.5ms | |
| 7 | Python (uv) | 5.597s | 56.0ms | |
| 8 | Racket | 6.005s | 60.1ms | |

> Benchmarks run on Apple Silicon (ARM64 macOS). Compiled binaries (C, Go, Zig, asm) reflect
> process startup only. Interpreted/JIT runtimes (Python, Bun, Racket) include VM initialization
> per invocation. Elixir is measured as 100 iterations on one BEAM instance, amortizing startup.
