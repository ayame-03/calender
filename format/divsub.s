	.section .text
	.global divsub
	.type divsub, %function
divsub:
	push {r4, lr}
	mov  r4, r0
	mov  r0, #0
	mov  r1, r1
loop:
	cmp  r4, r1
	blt  loopout
	add  r0, r0, #1
	sub  r4, r4, r1
	b    loop
loopout:
	pop  {r4, pc}
