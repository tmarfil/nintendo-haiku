// random_haiku.s — ARM64 macOS (Apple Silicon)
// Picks a random haiku from haikus/{A..Z,Ñ}.txt and prints it.
//
// Build & run:
//   as -o random_haiku.o random_haiku.s
//   ld -o random_haiku_asm random_haiku.o -lSystem -syslibroot $(xcrun --show-sdk-path) -e _main
//   ./random_haiku_asm

.global _main
.align 4

// ---- Constants ----
.equ BUF_SIZE, 4096
.equ PATH_SIZE, 1024
.equ NUM_LETTERS, 27

// ---- Data ----
.section __DATA,__data
prefix:     .asciz "--- "
suffix:     .asciz " ---\n"
path_tail:  .asciz "/../haikus/"
txt_ext:    .asciz ".txt"
newline:    .asciz "\n"

// Letter strings (each null-terminated, Ñ is 2 bytes in UTF-8)
letter_A:  .asciz "A"
letter_B:  .asciz "B"
letter_C:  .asciz "C"
letter_D:  .asciz "D"
letter_E:  .asciz "E"
letter_F:  .asciz "F"
letter_G:  .asciz "G"
letter_H:  .asciz "H"
letter_I:  .asciz "I"
letter_J:  .asciz "J"
letter_K:  .asciz "K"
letter_L:  .asciz "L"
letter_M:  .asciz "M"
letter_N:  .asciz "N"
letter_NY: .asciz "Ñ"
letter_O:  .asciz "O"
letter_P:  .asciz "P"
letter_Q:  .asciz "Q"
letter_R:  .asciz "R"
letter_S:  .asciz "S"
letter_T:  .asciz "T"
letter_U:  .asciz "U"
letter_V:  .asciz "V"
letter_W:  .asciz "W"
letter_X:  .asciz "X"
letter_Y:  .asciz "Y"
letter_Z:  .asciz "Z"

.align 3
letter_table:
    .quad letter_A, letter_B, letter_C, letter_D
    .quad letter_E, letter_F, letter_G, letter_H
    .quad letter_I, letter_J, letter_K, letter_L
    .quad letter_M, letter_N, letter_NY, letter_O
    .quad letter_P, letter_Q, letter_R, letter_S
    .quad letter_T, letter_U, letter_V, letter_W
    .quad letter_X, letter_Y, letter_Z

.section __BSS,__bss
.align 4
path_buf:   .space PATH_SIZE
read_buf:   .space BUF_SIZE

// ---- Text ----
.section __TEXT,__text

_main:
    // Save frame and callee-saved registers
    stp     x29, x30, [sp, #-16]!
    mov     x29, sp

    // --- Get path to executable via _NSGetExecutablePath ---
    sub     sp, sp, #1040
    mov     x0, sp
    add     x1, sp, #1024
    mov     w2, #1024
    str     w2, [x1]
    bl      __NSGetExecutablePath

    // --- realpath(exe_path, NULL) ---
    mov     x0, sp
    mov     x1, #0
    bl      _realpath
    mov     x19, x0                 // x19 = resolved path

    // --- Find last '/' to get directory ---
    mov     x0, x19
    mov     x1, #'/'
    bl      _strrchr
    strb    wzr, [x0]

    // --- Build path: dir + /../haikus/ ---
    adrp    x20, path_buf@PAGE
    add     x20, x20, path_buf@PAGEOFF

    mov     x0, x20
    mov     x1, x19
    bl      _strcpy

    mov     x0, x20
    adrp    x1, path_tail@PAGE
    add     x1, x1, path_tail@PAGEOFF
    bl      _strcat

    // --- Pick random index 0..26 ---
    mov     x0, #0
    bl      _time
    bl      _srand

    bl      _rand
    mov     w1, #NUM_LETTERS
    udiv    w2, w0, w1
    msub    w0, w2, w1, w0          // w0 = rand() % 27
    mov     w21, w0                 // w21 = index

    // --- Load letter string pointer from table ---
    adrp    x24, letter_table@PAGE
    add     x24, x24, letter_table@PAGEOFF
    ldr     x22, [x24, x21, lsl #3] // x22 = pointer to letter string

    // --- Append letter to path ---
    mov     x0, x20
    mov     x1, x22
    bl      _strcat

    // --- Append ".txt" ---
    mov     x0, x20
    adrp    x1, txt_ext@PAGE
    add     x1, x1, txt_ext@PAGEOFF
    bl      _strcat

    // --- Print "--- <letter> ---\n" ---
    // write prefix "--- "
    mov     x0, #1
    adrp    x1, prefix@PAGE
    add     x1, x1, prefix@PAGEOFF
    mov     x2, #4
    bl      _write

    // write letter string
    mov     x0, x22
    bl      _strlen
    mov     x2, x0                  // length of letter (1 or 2 for Ñ)
    mov     x0, #1
    mov     x1, x22
    bl      _write

    // write suffix " ---\n"
    mov     x0, #1
    adrp    x1, suffix@PAGE
    add     x1, x1, suffix@PAGEOFF
    mov     x2, #5
    bl      _write

    // --- Open and read the file ---
    mov     x0, x20
    mov     x1, #0                  // O_RDONLY
    bl      _open
    mov     x23, x0                 // x23 = fd

    mov     x0, x23
    adrp    x1, read_buf@PAGE
    add     x1, x1, read_buf@PAGEOFF
    mov     x2, #BUF_SIZE
    bl      _read
    mov     x24, x0                 // x24 = bytes read

    mov     x0, x23
    bl      _close

    // write file contents
    mov     x0, #1
    adrp    x1, read_buf@PAGE
    add     x1, x1, read_buf@PAGEOFF
    mov     x2, x24
    bl      _write

    // write trailing newline
    mov     x0, #1
    adrp    x1, newline@PAGE
    add     x1, x1, newline@PAGEOFF
    mov     x2, #1
    bl      _write

    // --- Exit 0 ---
    mov     x0, #0
    ldp     x29, x30, [sp], #16
    bl      _exit
