.section .text
.global mk1cal
.type   mk1cal %function

mk1cal:
        push {r4-r12, lr}
        mov     r4, r0 @y
        mov     r5, r1 @m
        mov     r6, r2 @canvas
        mov     r3, #0 @r3=ow_offset
side:
        cmp     r5, #12
        addgt   r4, r4, #1
        subgt   r5, r5, #12
        mov     r0, r4
        mov     r1, r5
        bl      mlen
        mov     r7, r0 @dlen=r7

        mov     r0, r4
        mov     r1, r5
        mov     r2, #1
        bl      moffset
        mov     r8, r0 @woff=r8

        mov     r9, #0 @r=0

        mov     r10, #1 @d=1
loop:
        cmp     r3, #2
        bgt     loopend

        cmp     r10, r7
        addgt   r3, r3,#1
        addgt   r5, r5, #1



        bgt     side
        mov     r0, r8
        add     r0, r0, r10
        sub     r0, r0, #1
        add     r0, r0, #7
        mov     r1, #7
        bl      modsub
        mov     r11, r0 @r11=c

        mov     r12, #0 @r12=b
        mov     r2, #66
        mul     r0, r9, r2
        mov     r2, #3
        mul     r1, r11, r2
        add     r0, r0, r1

        mov     r2, #22
        mul     r1, r3, r2 @r1=ow_offset * 22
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
loopend:
        pop     {r4-r12, lr}
        bx      lr