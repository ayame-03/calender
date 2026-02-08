.section .text
.global mk1cal
.type   mk1cal %function

mk1cal:
        push {r4-r12, lr}
        mov     r4, r0 @y
        mov     r5, r1 @m
        mov     r6, r2 @canvas

        mov     r0, r4
        mov     r1, r5
        bl      mlen
        mov     r7, r0 @dlen=r7

        mov     r0, r4
        mov     r1, r5
        mov     r2, #1
        bl      moffset
        mov     r8, r0 @woff=r8
@
        sub     r8, r8, #1

        mov     r9, #1 @r=0

        mov     r10, #1 @d=1

loop:
        cmp     r10, r7
        bgt     loop_end
        mov     r0, r8
        add     r0, r0, r10
        sub     r0, r0, #1
        add     r0, r0, #7
        mov     r1, #7
        bl      modsub
        mov     r11, r0 @r11=c

        mov     r12, #0 @r12=b
        mov     r2, #21
        mul     r0, r9, r2
        mov     r2, #3
        mul     r1, r11, r2
        add     r0, r0, r1
        mov     r12, r0

        cmp     r10, #10
        blt     if

        mov     r0, r10
        mov     r1, #10
        bl      divsub
        add     r0, r0, #48

        strb    r0, [r6, r12]
if:
        add     r12, r12, #1
        mov     r0, r10
        mov     r1, #10
        bl      modsub
        add     r0, r0, #48
        strb    r0, [r6, r12]

        cmp     r11, #6
        addge   r9, r9, #1


        add     r10, r10, #1
        b loop
loop_end:
        pop     {r4-r12, lr}
        bx      lr