.section .text
.global header
.type   header %function

header:
        push {r4-r12, lr}
        mov     r4, r0
        mov     r5, r1
        mov     r6, r2
        ldr     r7, =week
        mov     r8, #0
loop:
        cmp     r8, #21
        beq     loop_end
        ldrb    r0, [r7, r8]
        strb    r0, [r6, r8]
        add     r8, r8, #1
        b       loop
loop_end:
        add     r6, r6, #21
        mov     r0, r6
        pop {r4-r12, lr}
        bx      lr
.section .data
week:
        .ascii "Su Mo Tu We Th Fr Sa "