
kernel.elf:     file format elf32-littlearm


Disassembly of section .start_sec:

00010000 <_start>:
   10000:	e59f1030 	ldr	r1, [pc, #48]	; 10038 <jump_stack+0x10>
   10004:	e59f2030 	ldr	r2, [pc, #48]	; 1003c <jump_stack+0x14>
   10008:	e3a03000 	mov	r3, #0
   1000c:	e1510002 	cmp	r1, r2
   10010:	b8a10008 	stmialt	r1!, {r3}
   10014:	bafffffc 	blt	1000c <_start+0xc>
   10018:	e32ff0d3 	msr	CPSR_fsxc, #211	; 0xd3
   1001c:	e59fd01c 	ldr	sp, [pc, #28]	; 10040 <jump_stack+0x18>
   10020:	eb0000f9 	bl	1040c <start>
   10024:	eafffffe 	b	10024 <_start+0x24>

00010028 <jump_stack>:
   10028:	e1a0000d 	mov	r0, sp
   1002c:	e2800102 	add	r0, r0, #-2147483648	; 0x80000000
   10030:	e1a0d000 	mov	sp, r0
   10034:	e1a0f00e 	mov	pc, lr
   10038:	00010570 	.word	0x00010570
   1003c:	00019000 	.word	0x00019000
   10040:	00012000 	.word	0x00012000

00010044 <_uart_putc>:
   10044:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
   10048:	e28db000 	add	fp, sp, #0
   1004c:	e24dd014 	sub	sp, sp, #20
   10050:	e50b0010 	str	r0, [fp, #-16]
   10054:	e59f3020 	ldr	r3, [pc, #32]	; 1007c <_uart_putc+0x38>
   10058:	e50b3008 	str	r3, [fp, #-8]
   1005c:	e51b3010 	ldr	r3, [fp, #-16]
   10060:	e6ef2073 	uxtb	r2, r3
   10064:	e51b3008 	ldr	r3, [fp, #-8]
   10068:	e5c32000 	strb	r2, [r3]
   1006c:	e1a00000 	nop			; (mov r0, r0)
   10070:	e28bd000 	add	sp, fp, #0
   10074:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
   10078:	e12fff1e 	bx	lr
   1007c:	101f1000 	.word	0x101f1000

00010080 <_puts>:
   10080:	e92d4800 	push	{fp, lr}
   10084:	e28db004 	add	fp, sp, #4
   10088:	e24dd008 	sub	sp, sp, #8
   1008c:	e50b0008 	str	r0, [fp, #-8]
   10090:	ea000006 	b	100b0 <_puts+0x30>
   10094:	e51b3008 	ldr	r3, [fp, #-8]
   10098:	e5d33000 	ldrb	r3, [r3]
   1009c:	e1a00003 	mov	r0, r3
   100a0:	ebffffe7 	bl	10044 <_uart_putc>
   100a4:	e51b3008 	ldr	r3, [fp, #-8]
   100a8:	e2833001 	add	r3, r3, #1
   100ac:	e50b3008 	str	r3, [fp, #-8]
   100b0:	e51b3008 	ldr	r3, [fp, #-8]
   100b4:	e5d33000 	ldrb	r3, [r3]
   100b8:	e3530000 	cmp	r3, #0
   100bc:	1afffff4 	bne	10094 <_puts+0x14>
   100c0:	e1a00000 	nop			; (mov r0, r0)
   100c4:	e1a00000 	nop			; (mov r0, r0)
   100c8:	e24bd004 	sub	sp, fp, #4
   100cc:	e8bd8800 	pop	{fp, pc}

000100d0 <_putint>:
   100d0:	e92d4800 	push	{fp, lr}
   100d4:	e28db004 	add	fp, sp, #4
   100d8:	e24dd018 	sub	sp, sp, #24
   100dc:	e50b0010 	str	r0, [fp, #-16]
   100e0:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
   100e4:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
   100e8:	e59f307c 	ldr	r3, [pc, #124]	; 1016c <_putint+0x9c>
   100ec:	e50b300c 	str	r3, [fp, #-12]
   100f0:	e51b3010 	ldr	r3, [fp, #-16]
   100f4:	e3530000 	cmp	r3, #0
   100f8:	0a000001 	beq	10104 <_putint+0x34>
   100fc:	e51b0010 	ldr	r0, [fp, #-16]
   10100:	ebffffde 	bl	10080 <_puts>
   10104:	e3a0301c 	mov	r3, #28
   10108:	e50b3008 	str	r3, [fp, #-8]
   1010c:	ea00000b 	b	10140 <_putint+0x70>
   10110:	e51b2014 	ldr	r2, [fp, #-20]	; 0xffffffec
   10114:	e51b3008 	ldr	r3, [fp, #-8]
   10118:	e1a03332 	lsr	r3, r2, r3
   1011c:	e203300f 	and	r3, r3, #15
   10120:	e51b200c 	ldr	r2, [fp, #-12]
   10124:	e0823003 	add	r3, r2, r3
   10128:	e5d33000 	ldrb	r3, [r3]
   1012c:	e1a00003 	mov	r0, r3
   10130:	ebffffc3 	bl	10044 <_uart_putc>
   10134:	e51b3008 	ldr	r3, [fp, #-8]
   10138:	e2433004 	sub	r3, r3, #4
   1013c:	e50b3008 	str	r3, [fp, #-8]
   10140:	e51b3008 	ldr	r3, [fp, #-8]
   10144:	e3530000 	cmp	r3, #0
   10148:	aafffff0 	bge	10110 <_putint+0x40>
   1014c:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
   10150:	e3530000 	cmp	r3, #0
   10154:	0a000001 	beq	10160 <_putint+0x90>
   10158:	e51b0018 	ldr	r0, [fp, #-24]	; 0xffffffe8
   1015c:	ebffffc7 	bl	10080 <_puts>
   10160:	e1a00000 	nop			; (mov r0, r0)
   10164:	e24bd004 	sub	sp, fp, #4
   10168:	e8bd8800 	pop	{fp, pc}
   1016c:	000104f8 	.word	0x000104f8

00010170 <get_pde>:
   10170:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
   10174:	e28db000 	add	fp, sp, #0
   10178:	e24dd00c 	sub	sp, sp, #12
   1017c:	e50b0008 	str	r0, [fp, #-8]
   10180:	e51b3008 	ldr	r3, [fp, #-8]
   10184:	e1a03a23 	lsr	r3, r3, #20
   10188:	e50b3008 	str	r3, [fp, #-8]
   1018c:	e59f3020 	ldr	r3, [pc, #32]	; 101b4 <get_pde+0x44>
   10190:	e5932000 	ldr	r2, [r3]
   10194:	e51b3008 	ldr	r3, [fp, #-8]
   10198:	e1a03103 	lsl	r3, r3, #2
   1019c:	e0823003 	add	r3, r2, r3
   101a0:	e5933000 	ldr	r3, [r3]
   101a4:	e1a00003 	mov	r0, r3
   101a8:	e28bd000 	add	sp, fp, #0
   101ac:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
   101b0:	e12fff1e 	bx	lr
   101b4:	00010568 	.word	0x00010568

000101b8 <set_bootpgtbl>:
   101b8:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
   101bc:	e28db000 	add	fp, sp, #0
   101c0:	e24dd01c 	sub	sp, sp, #28
   101c4:	e50b0010 	str	r0, [fp, #-16]
   101c8:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
   101cc:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
   101d0:	e50b301c 	str	r3, [fp, #-28]	; 0xffffffe4
   101d4:	e51b3010 	ldr	r3, [fp, #-16]
   101d8:	e1a03a23 	lsr	r3, r3, #20
   101dc:	e50b3010 	str	r3, [fp, #-16]
   101e0:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
   101e4:	e1a03a23 	lsr	r3, r3, #20
   101e8:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
   101ec:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
   101f0:	e1a03a23 	lsr	r3, r3, #20
   101f4:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
   101f8:	e3a03000 	mov	r3, #0
   101fc:	e50b300c 	str	r3, [fp, #-12]
   10200:	ea000029 	b	102ac <set_bootpgtbl+0xf4>
   10204:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
   10208:	e1a03a03 	lsl	r3, r3, #20
   1020c:	e50b3008 	str	r3, [fp, #-8]
   10210:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
   10214:	e3530000 	cmp	r3, #0
   10218:	1a000004 	bne	10230 <set_bootpgtbl+0x78>
   1021c:	e51b3008 	ldr	r3, [fp, #-8]
   10220:	e3833b01 	orr	r3, r3, #1024	; 0x400
   10224:	e383300e 	orr	r3, r3, #14
   10228:	e50b3008 	str	r3, [fp, #-8]
   1022c:	ea000003 	b	10240 <set_bootpgtbl+0x88>
   10230:	e51b3008 	ldr	r3, [fp, #-8]
   10234:	e3833b01 	orr	r3, r3, #1024	; 0x400
   10238:	e3833002 	orr	r3, r3, #2
   1023c:	e50b3008 	str	r3, [fp, #-8]
   10240:	e51b3010 	ldr	r3, [fp, #-16]
   10244:	e35300ff 	cmp	r3, #255	; 0xff
   10248:	8a000007 	bhi	1026c <set_bootpgtbl+0xb4>
   1024c:	e59f307c 	ldr	r3, [pc, #124]	; 102d0 <set_bootpgtbl+0x118>
   10250:	e5932000 	ldr	r2, [r3]
   10254:	e51b3010 	ldr	r3, [fp, #-16]
   10258:	e1a03103 	lsl	r3, r3, #2
   1025c:	e0823003 	add	r3, r2, r3
   10260:	e51b2008 	ldr	r2, [fp, #-8]
   10264:	e5832000 	str	r2, [r3]
   10268:	ea000006 	b	10288 <set_bootpgtbl+0xd0>
   1026c:	e59f3060 	ldr	r3, [pc, #96]	; 102d4 <set_bootpgtbl+0x11c>
   10270:	e5932000 	ldr	r2, [r3]
   10274:	e51b3010 	ldr	r3, [fp, #-16]
   10278:	e1a03103 	lsl	r3, r3, #2
   1027c:	e0823003 	add	r3, r2, r3
   10280:	e51b2008 	ldr	r2, [fp, #-8]
   10284:	e5832000 	str	r2, [r3]
   10288:	e51b3010 	ldr	r3, [fp, #-16]
   1028c:	e2833001 	add	r3, r3, #1
   10290:	e50b3010 	str	r3, [fp, #-16]
   10294:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
   10298:	e2833001 	add	r3, r3, #1
   1029c:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
   102a0:	e51b300c 	ldr	r3, [fp, #-12]
   102a4:	e2833001 	add	r3, r3, #1
   102a8:	e50b300c 	str	r3, [fp, #-12]
   102ac:	e51b300c 	ldr	r3, [fp, #-12]
   102b0:	e51b2018 	ldr	r2, [fp, #-24]	; 0xffffffe8
   102b4:	e1520003 	cmp	r2, r3
   102b8:	8affffd1 	bhi	10204 <set_bootpgtbl+0x4c>
   102bc:	e1a00000 	nop			; (mov r0, r0)
   102c0:	e1a00000 	nop			; (mov r0, r0)
   102c4:	e28bd000 	add	sp, fp, #0
   102c8:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
   102cc:	e12fff1e 	bx	lr
   102d0:	0001056c 	.word	0x0001056c
   102d4:	00010568 	.word	0x00010568

000102d8 <_flush_all>:
   102d8:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
   102dc:	e28db000 	add	fp, sp, #0
   102e0:	e24dd00c 	sub	sp, sp, #12
   102e4:	e3a03000 	mov	r3, #0
   102e8:	e50b3008 	str	r3, [fp, #-8]
   102ec:	e51b3008 	ldr	r3, [fp, #-8]
   102f0:	ee083f17 	mcr	15, 0, r3, cr8, cr7, {0}
   102f4:	e1a00000 	nop			; (mov r0, r0)
   102f8:	e28bd000 	add	sp, fp, #0
   102fc:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
   10300:	e12fff1e 	bx	lr

00010304 <load_pgtlb>:
   10304:	e92d4800 	push	{fp, lr}
   10308:	e28db004 	add	fp, sp, #4
   1030c:	e24dd018 	sub	sp, sp, #24
   10310:	e50b0018 	str	r0, [fp, #-24]	; 0xffffffe8
   10314:	e50b101c 	str	r1, [fp, #-28]	; 0xffffffe4
   10318:	ee103f10 	mrc	15, 0, r3, cr0, cr0, {0}
   1031c:	e50b3008 	str	r3, [fp, #-8]
   10320:	e51b3008 	ldr	r3, [fp, #-8]
   10324:	e1a03823 	lsr	r3, r3, #16
   10328:	e6ef3073 	uxtb	r3, r3
   1032c:	e203300f 	and	r3, r3, #15
   10330:	e54b3009 	strb	r3, [fp, #-9]
   10334:	e55b3009 	ldrb	r3, [fp, #-9]
   10338:	e3530007 	cmp	r3, #7
   1033c:	0a000004 	beq	10354 <load_pgtlb+0x50>
   10340:	e55b3009 	ldrb	r3, [fp, #-9]
   10344:	e353000f 	cmp	r3, #15
   10348:	0a000001 	beq	10354 <load_pgtlb+0x50>
   1034c:	e59f0074 	ldr	r0, [pc, #116]	; 103c8 <load_pgtlb+0xc4>
   10350:	ebffff4a 	bl	10080 <_puts>
   10354:	e59f3070 	ldr	r3, [pc, #112]	; 103cc <load_pgtlb+0xc8>
   10358:	e50b3010 	str	r3, [fp, #-16]
   1035c:	e51b3010 	ldr	r3, [fp, #-16]
   10360:	ee033f10 	mcr	15, 0, r3, cr3, cr0, {0}
   10364:	e3a03004 	mov	r3, #4
   10368:	e50b3010 	str	r3, [fp, #-16]
   1036c:	e51b3010 	ldr	r3, [fp, #-16]
   10370:	ee023f50 	mcr	15, 0, r3, cr2, cr0, {2}
   10374:	e59f3054 	ldr	r3, [pc, #84]	; 103d0 <load_pgtlb+0xcc>
   10378:	e5933000 	ldr	r3, [r3]
   1037c:	e50b3010 	str	r3, [fp, #-16]
   10380:	e51b3010 	ldr	r3, [fp, #-16]
   10384:	ee023f30 	mcr	15, 0, r3, cr2, cr0, {1}
   10388:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
   1038c:	e50b3010 	str	r3, [fp, #-16]
   10390:	e51b3010 	ldr	r3, [fp, #-16]
   10394:	ee023f10 	mcr	15, 0, r3, cr2, cr0, {0}
   10398:	ee113f10 	mrc	15, 0, r3, cr1, cr0, {0}
   1039c:	e50b3010 	str	r3, [fp, #-16]
   103a0:	e51b2010 	ldr	r2, [fp, #-16]
   103a4:	e59f3028 	ldr	r3, [pc, #40]	; 103d4 <load_pgtlb+0xd0>
   103a8:	e1823003 	orr	r3, r2, r3
   103ac:	e50b3010 	str	r3, [fp, #-16]
   103b0:	e51b3010 	ldr	r3, [fp, #-16]
   103b4:	ee013f10 	mcr	15, 0, r3, cr1, cr0, {0}
   103b8:	ebffffc6 	bl	102d8 <_flush_all>
   103bc:	e1a00000 	nop			; (mov r0, r0)
   103c0:	e24bd004 	sub	sp, fp, #4
   103c4:	e8bd8800 	pop	{fp, pc}
   103c8:	0001050c 	.word	0x0001050c
   103cc:	55555555 	.word	0x55555555
   103d0:	00010568 	.word	0x00010568
   103d4:	0080300d 	.word	0x0080300d

000103d8 <clear_bss>:
   103d8:	e92d4800 	push	{fp, lr}
   103dc:	e28db004 	add	fp, sp, #4
   103e0:	e59f201c 	ldr	r2, [pc, #28]	; 10404 <clear_bss+0x2c>
   103e4:	e59f301c 	ldr	r3, [pc, #28]	; 10408 <clear_bss+0x30>
   103e8:	e0423003 	sub	r3, r2, r3
   103ec:	e1a02003 	mov	r2, r3
   103f0:	e3a01000 	mov	r1, #0
   103f4:	e59f000c 	ldr	r0, [pc, #12]	; 10408 <clear_bss+0x30>
   103f8:	eb000038 	bl	104e0 <__memset_veneer>
   103fc:	e1a00000 	nop			; (mov r0, r0)
   10400:	e8bd8800 	pop	{fp, pc}
   10404:	800b0000 	.word	0x800b0000
   10408:	800aa0dc 	.word	0x800aa0dc

0001040c <start>:
   1040c:	e92d4800 	push	{fp, lr}
   10410:	e28db004 	add	fp, sp, #4
   10414:	e24dd008 	sub	sp, sp, #8
   10418:	e59f00a4 	ldr	r0, [pc, #164]	; 104c4 <start+0xb8>
   1041c:	ebffff17 	bl	10080 <_puts>
   10420:	e3a03000 	mov	r3, #0
   10424:	e3a02601 	mov	r2, #1048576	; 0x100000
   10428:	e3a01000 	mov	r1, #0
   1042c:	e3a00000 	mov	r0, #0
   10430:	ebffff60 	bl	101b8 <set_bootpgtbl>
   10434:	e3a03000 	mov	r3, #0
   10438:	e3a02601 	mov	r2, #1048576	; 0x100000
   1043c:	e3a01000 	mov	r1, #0
   10440:	e3a00102 	mov	r0, #-2147483648	; 0x80000000
   10444:	ebffff5b 	bl	101b8 <set_bootpgtbl>
   10448:	e59f3078 	ldr	r3, [pc, #120]	; 104c8 <start+0xbc>
   1044c:	e50b3008 	str	r3, [fp, #-8]
   10450:	e59f2074 	ldr	r2, [pc, #116]	; 104cc <start+0xc0>
   10454:	e51b3008 	ldr	r3, [fp, #-8]
   10458:	e1530002 	cmp	r3, r2
   1045c:	8a000001 	bhi	10468 <start+0x5c>
   10460:	e59f0068 	ldr	r0, [pc, #104]	; 104d0 <start+0xc4>
   10464:	eb00001f 	bl	104e8 <__cprintf_veneer>
   10468:	e3a03000 	mov	r3, #0
   1046c:	e3a02601 	mov	r2, #1048576	; 0x100000
   10470:	e3a01000 	mov	r1, #0
   10474:	e59f0058 	ldr	r0, [pc, #88]	; 104d4 <start+0xc8>
   10478:	ebffff4e 	bl	101b8 <set_bootpgtbl>
   1047c:	e3a03001 	mov	r3, #1
   10480:	e3a02302 	mov	r2, #134217728	; 0x8000000
   10484:	e3a01201 	mov	r1, #268435456	; 0x10000000
   10488:	e3a00209 	mov	r0, #-1879048192	; 0x90000000
   1048c:	ebffff49 	bl	101b8 <set_bootpgtbl>
   10490:	e59f3040 	ldr	r3, [pc, #64]	; 104d8 <start+0xcc>
   10494:	e5933000 	ldr	r3, [r3]
   10498:	e59f203c 	ldr	r2, [pc, #60]	; 104dc <start+0xd0>
   1049c:	e5922000 	ldr	r2, [r2]
   104a0:	e1a01002 	mov	r1, r2
   104a4:	e1a00003 	mov	r0, r3
   104a8:	ebffff95 	bl	10304 <load_pgtlb>
   104ac:	ebfffedd 	bl	10028 <jump_stack>
   104b0:	ebffffc8 	bl	103d8 <clear_bss>
   104b4:	eb00000d 	bl	104f0 <__kmain_veneer>
   104b8:	e1a00000 	nop			; (mov r0, r0)
   104bc:	e24bd004 	sub	sp, fp, #4
   104c0:	e8bd8800 	pop	{fp, pc}
   104c4:	00010524 	.word	0x00010524
   104c8:	800f0000 	.word	0x800f0000
   104cc:	800b0000 	.word	0x800b0000
   104d0:	00010540 	.word	0x00010540
   104d4:	ffff0000 	.word	0xffff0000
   104d8:	00010568 	.word	0x00010568
   104dc:	0001056c 	.word	0x0001056c

000104e0 <__memset_veneer>:
   104e0:	e51ff004 	ldr	pc, [pc, #-4]	; 104e4 <__memset_veneer+0x4>
   104e4:	80020000 	.word	0x80020000

000104e8 <__cprintf_veneer>:
   104e8:	e51ff004 	ldr	pc, [pc, #-4]	; 104ec <__cprintf_veneer+0x4>
   104ec:	80021898 	.word	0x80021898

000104f0 <__kmain_veneer>:
   104f0:	e51ff004 	ldr	pc, [pc, #-4]	; 104f4 <__kmain_veneer+0x4>
   104f4:	8002472c 	.word	0x8002472c
   104f8:	33323130 	.word	0x33323130
   104fc:	37363534 	.word	0x37363534
   10500:	42413938 	.word	0x42413938
   10504:	46454443 	.word	0x46454443
   10508:	00000000 	.word	0x00000000
   1050c:	6465656e 	.word	0x6465656e
   10510:	52414120 	.word	0x52414120
   10514:	3676204d 	.word	0x3676204d
   10518:	20726f20 	.word	0x20726f20
   1051c:	68676968 	.word	0x68676968
   10520:	000a7265 	.word	0x000a7265
   10524:	72617473 	.word	0x72617473
   10528:	676e6974 	.word	0x676e6974
   1052c:	36767820 	.word	0x36767820
   10530:	726f6620 	.word	0x726f6620
   10534:	4d524120 	.word	0x4d524120
   10538:	0a2e2e2e 	.word	0x0a2e2e2e
   1053c:	00000000 	.word	0x00000000
   10540:	6f727265 	.word	0x6f727265
   10544:	76203a72 	.word	0x76203a72
   10548:	6f746365 	.word	0x6f746365
   1054c:	61742072 	.word	0x61742072
   10550:	20656c62 	.word	0x20656c62
   10554:	7265766f 	.word	0x7265766f
   10558:	7370616c 	.word	0x7370616c
   1055c:	72656b20 	.word	0x72656b20
   10560:	0a6c656e 	.word	0x0a6c656e
   10564:	00000000 	.word	0x00000000

00010568 <kernel_pgtbl>:
   10568:	00014000                                .@..

0001056c <user_pgtbl>:
   1056c:	00018000                                ....

00010570 <edata_entry>:
	...

00012000 <svc_stktop>:
	...

00014000 <_kernel_pgtbl>:
	...

00018000 <_user_pgtbl>:
	...

Disassembly of section .text:

80020000 <memset>:
80020000:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
80020004:	e28db000 	add	fp, sp, #0
80020008:	e24dd024 	sub	sp, sp, #36	; 0x24
8002000c:	e50b0018 	str	r0, [fp, #-24]	; 0xffffffe8
80020010:	e50b101c 	str	r1, [fp, #-28]	; 0xffffffe4
80020014:	e50b2020 	str	r2, [fp, #-32]	; 0xffffffe0
80020018:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
8002001c:	e50b3008 	str	r3, [fp, #-8]
80020020:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
80020024:	e54b300d 	strb	r3, [fp, #-13]
80020028:	e55b300d 	ldrb	r3, [fp, #-13]
8002002c:	e1a02c03 	lsl	r2, r3, #24
80020030:	e55b300d 	ldrb	r3, [fp, #-13]
80020034:	e1a03803 	lsl	r3, r3, #16
80020038:	e1822003 	orr	r2, r2, r3
8002003c:	e55b300d 	ldrb	r3, [fp, #-13]
80020040:	e1a03403 	lsl	r3, r3, #8
80020044:	e1822003 	orr	r2, r2, r3
80020048:	e55b300d 	ldrb	r3, [fp, #-13]
8002004c:	e1823003 	orr	r3, r2, r3
80020050:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
80020054:	ea000008 	b	8002007c <memset+0x7c>
80020058:	e51b3008 	ldr	r3, [fp, #-8]
8002005c:	e55b200d 	ldrb	r2, [fp, #-13]
80020060:	e5c32000 	strb	r2, [r3]
80020064:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
80020068:	e2433001 	sub	r3, r3, #1
8002006c:	e50b3020 	str	r3, [fp, #-32]	; 0xffffffe0
80020070:	e51b3008 	ldr	r3, [fp, #-8]
80020074:	e2833001 	add	r3, r3, #1
80020078:	e50b3008 	str	r3, [fp, #-8]
8002007c:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
80020080:	e3530000 	cmp	r3, #0
80020084:	da000003 	ble	80020098 <memset+0x98>
80020088:	e51b3008 	ldr	r3, [fp, #-8]
8002008c:	e2033003 	and	r3, r3, #3
80020090:	e3530000 	cmp	r3, #0
80020094:	1affffef 	bne	80020058 <memset+0x58>
80020098:	e51b3008 	ldr	r3, [fp, #-8]
8002009c:	e50b300c 	str	r3, [fp, #-12]
800200a0:	ea000008 	b	800200c8 <memset+0xc8>
800200a4:	e51b300c 	ldr	r3, [fp, #-12]
800200a8:	e51b2014 	ldr	r2, [fp, #-20]	; 0xffffffec
800200ac:	e5832000 	str	r2, [r3]
800200b0:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
800200b4:	e2433004 	sub	r3, r3, #4
800200b8:	e50b3020 	str	r3, [fp, #-32]	; 0xffffffe0
800200bc:	e51b300c 	ldr	r3, [fp, #-12]
800200c0:	e2833004 	add	r3, r3, #4
800200c4:	e50b300c 	str	r3, [fp, #-12]
800200c8:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
800200cc:	e3530003 	cmp	r3, #3
800200d0:	cafffff3 	bgt	800200a4 <memset+0xa4>
800200d4:	e51b300c 	ldr	r3, [fp, #-12]
800200d8:	e50b3008 	str	r3, [fp, #-8]
800200dc:	ea000008 	b	80020104 <memset+0x104>
800200e0:	e51b3008 	ldr	r3, [fp, #-8]
800200e4:	e55b200d 	ldrb	r2, [fp, #-13]
800200e8:	e5c32000 	strb	r2, [r3]
800200ec:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
800200f0:	e2433001 	sub	r3, r3, #1
800200f4:	e50b3020 	str	r3, [fp, #-32]	; 0xffffffe0
800200f8:	e51b3008 	ldr	r3, [fp, #-8]
800200fc:	e2833001 	add	r3, r3, #1
80020100:	e50b3008 	str	r3, [fp, #-8]
80020104:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
80020108:	e3530000 	cmp	r3, #0
8002010c:	cafffff3 	bgt	800200e0 <memset+0xe0>
80020110:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
80020114:	e1a00003 	mov	r0, r3
80020118:	e28bd000 	add	sp, fp, #0
8002011c:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
80020120:	e12fff1e 	bx	lr

80020124 <memcmp>:
80020124:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
80020128:	e28db000 	add	fp, sp, #0
8002012c:	e24dd01c 	sub	sp, sp, #28
80020130:	e50b0010 	str	r0, [fp, #-16]
80020134:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
80020138:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
8002013c:	e51b3010 	ldr	r3, [fp, #-16]
80020140:	e50b3008 	str	r3, [fp, #-8]
80020144:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
80020148:	e50b300c 	str	r3, [fp, #-12]
8002014c:	ea000012 	b	8002019c <memcmp+0x78>
80020150:	e51b3008 	ldr	r3, [fp, #-8]
80020154:	e5d32000 	ldrb	r2, [r3]
80020158:	e51b300c 	ldr	r3, [fp, #-12]
8002015c:	e5d33000 	ldrb	r3, [r3]
80020160:	e1520003 	cmp	r2, r3
80020164:	0a000006 	beq	80020184 <memcmp+0x60>
80020168:	e51b3008 	ldr	r3, [fp, #-8]
8002016c:	e5d33000 	ldrb	r3, [r3]
80020170:	e1a02003 	mov	r2, r3
80020174:	e51b300c 	ldr	r3, [fp, #-12]
80020178:	e5d33000 	ldrb	r3, [r3]
8002017c:	e0423003 	sub	r3, r2, r3
80020180:	ea00000b 	b	800201b4 <memcmp+0x90>
80020184:	e51b3008 	ldr	r3, [fp, #-8]
80020188:	e2833001 	add	r3, r3, #1
8002018c:	e50b3008 	str	r3, [fp, #-8]
80020190:	e51b300c 	ldr	r3, [fp, #-12]
80020194:	e2833001 	add	r3, r3, #1
80020198:	e50b300c 	str	r3, [fp, #-12]
8002019c:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
800201a0:	e2432001 	sub	r2, r3, #1
800201a4:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
800201a8:	e3530000 	cmp	r3, #0
800201ac:	1affffe7 	bne	80020150 <memcmp+0x2c>
800201b0:	e3a03000 	mov	r3, #0
800201b4:	e1a00003 	mov	r0, r3
800201b8:	e28bd000 	add	sp, fp, #0
800201bc:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
800201c0:	e12fff1e 	bx	lr

800201c4 <memmove>:
800201c4:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
800201c8:	e28db000 	add	fp, sp, #0
800201cc:	e24dd01c 	sub	sp, sp, #28
800201d0:	e50b0010 	str	r0, [fp, #-16]
800201d4:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
800201d8:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
800201dc:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
800201e0:	e50b3008 	str	r3, [fp, #-8]
800201e4:	e51b3010 	ldr	r3, [fp, #-16]
800201e8:	e50b300c 	str	r3, [fp, #-12]
800201ec:	e51b2008 	ldr	r2, [fp, #-8]
800201f0:	e51b300c 	ldr	r3, [fp, #-12]
800201f4:	e1520003 	cmp	r2, r3
800201f8:	2a000026 	bcs	80020298 <memmove+0xd4>
800201fc:	e51b2008 	ldr	r2, [fp, #-8]
80020200:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
80020204:	e0823003 	add	r3, r2, r3
80020208:	e51b200c 	ldr	r2, [fp, #-12]
8002020c:	e1520003 	cmp	r2, r3
80020210:	2a000020 	bcs	80020298 <memmove+0xd4>
80020214:	e51b2008 	ldr	r2, [fp, #-8]
80020218:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
8002021c:	e0823003 	add	r3, r2, r3
80020220:	e50b3008 	str	r3, [fp, #-8]
80020224:	e51b200c 	ldr	r2, [fp, #-12]
80020228:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
8002022c:	e0823003 	add	r3, r2, r3
80020230:	e50b300c 	str	r3, [fp, #-12]
80020234:	ea000009 	b	80020260 <memmove+0x9c>
80020238:	e51b3008 	ldr	r3, [fp, #-8]
8002023c:	e2433001 	sub	r3, r3, #1
80020240:	e50b3008 	str	r3, [fp, #-8]
80020244:	e51b300c 	ldr	r3, [fp, #-12]
80020248:	e2433001 	sub	r3, r3, #1
8002024c:	e50b300c 	str	r3, [fp, #-12]
80020250:	e51b3008 	ldr	r3, [fp, #-8]
80020254:	e5d32000 	ldrb	r2, [r3]
80020258:	e51b300c 	ldr	r3, [fp, #-12]
8002025c:	e5c32000 	strb	r2, [r3]
80020260:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
80020264:	e2432001 	sub	r2, r3, #1
80020268:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
8002026c:	e3530000 	cmp	r3, #0
80020270:	1afffff0 	bne	80020238 <memmove+0x74>
80020274:	ea00000c 	b	800202ac <memmove+0xe8>
80020278:	e51b2008 	ldr	r2, [fp, #-8]
8002027c:	e2823001 	add	r3, r2, #1
80020280:	e50b3008 	str	r3, [fp, #-8]
80020284:	e51b300c 	ldr	r3, [fp, #-12]
80020288:	e2831001 	add	r1, r3, #1
8002028c:	e50b100c 	str	r1, [fp, #-12]
80020290:	e5d22000 	ldrb	r2, [r2]
80020294:	e5c32000 	strb	r2, [r3]
80020298:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
8002029c:	e2432001 	sub	r2, r3, #1
800202a0:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
800202a4:	e3530000 	cmp	r3, #0
800202a8:	1afffff2 	bne	80020278 <memmove+0xb4>
800202ac:	e51b3010 	ldr	r3, [fp, #-16]
800202b0:	e1a00003 	mov	r0, r3
800202b4:	e28bd000 	add	sp, fp, #0
800202b8:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
800202bc:	e12fff1e 	bx	lr

800202c0 <memcpy>:
800202c0:	e92d4800 	push	{fp, lr}
800202c4:	e28db004 	add	fp, sp, #4
800202c8:	e24dd010 	sub	sp, sp, #16
800202cc:	e50b0008 	str	r0, [fp, #-8]
800202d0:	e50b100c 	str	r1, [fp, #-12]
800202d4:	e50b2010 	str	r2, [fp, #-16]
800202d8:	e51b2010 	ldr	r2, [fp, #-16]
800202dc:	e51b100c 	ldr	r1, [fp, #-12]
800202e0:	e51b0008 	ldr	r0, [fp, #-8]
800202e4:	ebffffb6 	bl	800201c4 <memmove>
800202e8:	e1a03000 	mov	r3, r0
800202ec:	e1a00003 	mov	r0, r3
800202f0:	e24bd004 	sub	sp, fp, #4
800202f4:	e8bd8800 	pop	{fp, pc}

800202f8 <strncmp>:
800202f8:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
800202fc:	e28db000 	add	fp, sp, #0
80020300:	e24dd014 	sub	sp, sp, #20
80020304:	e50b0008 	str	r0, [fp, #-8]
80020308:	e50b100c 	str	r1, [fp, #-12]
8002030c:	e50b2010 	str	r2, [fp, #-16]
80020310:	ea000008 	b	80020338 <strncmp+0x40>
80020314:	e51b3010 	ldr	r3, [fp, #-16]
80020318:	e2433001 	sub	r3, r3, #1
8002031c:	e50b3010 	str	r3, [fp, #-16]
80020320:	e51b3008 	ldr	r3, [fp, #-8]
80020324:	e2833001 	add	r3, r3, #1
80020328:	e50b3008 	str	r3, [fp, #-8]
8002032c:	e51b300c 	ldr	r3, [fp, #-12]
80020330:	e2833001 	add	r3, r3, #1
80020334:	e50b300c 	str	r3, [fp, #-12]
80020338:	e51b3010 	ldr	r3, [fp, #-16]
8002033c:	e3530000 	cmp	r3, #0
80020340:	0a000009 	beq	8002036c <strncmp+0x74>
80020344:	e51b3008 	ldr	r3, [fp, #-8]
80020348:	e5d33000 	ldrb	r3, [r3]
8002034c:	e3530000 	cmp	r3, #0
80020350:	0a000005 	beq	8002036c <strncmp+0x74>
80020354:	e51b3008 	ldr	r3, [fp, #-8]
80020358:	e5d32000 	ldrb	r2, [r3]
8002035c:	e51b300c 	ldr	r3, [fp, #-12]
80020360:	e5d33000 	ldrb	r3, [r3]
80020364:	e1520003 	cmp	r2, r3
80020368:	0affffe9 	beq	80020314 <strncmp+0x1c>
8002036c:	e51b3010 	ldr	r3, [fp, #-16]
80020370:	e3530000 	cmp	r3, #0
80020374:	1a000001 	bne	80020380 <strncmp+0x88>
80020378:	e3a03000 	mov	r3, #0
8002037c:	ea000005 	b	80020398 <strncmp+0xa0>
80020380:	e51b3008 	ldr	r3, [fp, #-8]
80020384:	e5d33000 	ldrb	r3, [r3]
80020388:	e1a02003 	mov	r2, r3
8002038c:	e51b300c 	ldr	r3, [fp, #-12]
80020390:	e5d33000 	ldrb	r3, [r3]
80020394:	e0423003 	sub	r3, r2, r3
80020398:	e1a00003 	mov	r0, r3
8002039c:	e28bd000 	add	sp, fp, #0
800203a0:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
800203a4:	e12fff1e 	bx	lr

800203a8 <strncpy>:
800203a8:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
800203ac:	e28db000 	add	fp, sp, #0
800203b0:	e24dd01c 	sub	sp, sp, #28
800203b4:	e50b0010 	str	r0, [fp, #-16]
800203b8:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
800203bc:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
800203c0:	e51b3010 	ldr	r3, [fp, #-16]
800203c4:	e50b3008 	str	r3, [fp, #-8]
800203c8:	e1a00000 	nop			; (mov r0, r0)
800203cc:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
800203d0:	e2432001 	sub	r2, r3, #1
800203d4:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
800203d8:	e3530000 	cmp	r3, #0
800203dc:	da000010 	ble	80020424 <strncpy+0x7c>
800203e0:	e51b2014 	ldr	r2, [fp, #-20]	; 0xffffffec
800203e4:	e2823001 	add	r3, r2, #1
800203e8:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
800203ec:	e51b3010 	ldr	r3, [fp, #-16]
800203f0:	e2831001 	add	r1, r3, #1
800203f4:	e50b1010 	str	r1, [fp, #-16]
800203f8:	e5d22000 	ldrb	r2, [r2]
800203fc:	e5c32000 	strb	r2, [r3]
80020400:	e5d33000 	ldrb	r3, [r3]
80020404:	e3530000 	cmp	r3, #0
80020408:	1affffef 	bne	800203cc <strncpy+0x24>
8002040c:	ea000004 	b	80020424 <strncpy+0x7c>
80020410:	e51b3010 	ldr	r3, [fp, #-16]
80020414:	e2832001 	add	r2, r3, #1
80020418:	e50b2010 	str	r2, [fp, #-16]
8002041c:	e3a02000 	mov	r2, #0
80020420:	e5c32000 	strb	r2, [r3]
80020424:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
80020428:	e2432001 	sub	r2, r3, #1
8002042c:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
80020430:	e3530000 	cmp	r3, #0
80020434:	cafffff5 	bgt	80020410 <strncpy+0x68>
80020438:	e51b3008 	ldr	r3, [fp, #-8]
8002043c:	e1a00003 	mov	r0, r3
80020440:	e28bd000 	add	sp, fp, #0
80020444:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
80020448:	e12fff1e 	bx	lr

8002044c <safestrcpy>:
8002044c:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
80020450:	e28db000 	add	fp, sp, #0
80020454:	e24dd01c 	sub	sp, sp, #28
80020458:	e50b0010 	str	r0, [fp, #-16]
8002045c:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
80020460:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
80020464:	e51b3010 	ldr	r3, [fp, #-16]
80020468:	e50b3008 	str	r3, [fp, #-8]
8002046c:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
80020470:	e3530000 	cmp	r3, #0
80020474:	ca000001 	bgt	80020480 <safestrcpy+0x34>
80020478:	e51b3008 	ldr	r3, [fp, #-8]
8002047c:	ea000014 	b	800204d4 <safestrcpy+0x88>
80020480:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
80020484:	e2433001 	sub	r3, r3, #1
80020488:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
8002048c:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
80020490:	e3530000 	cmp	r3, #0
80020494:	da00000a 	ble	800204c4 <safestrcpy+0x78>
80020498:	e51b2014 	ldr	r2, [fp, #-20]	; 0xffffffec
8002049c:	e2823001 	add	r3, r2, #1
800204a0:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
800204a4:	e51b3010 	ldr	r3, [fp, #-16]
800204a8:	e2831001 	add	r1, r3, #1
800204ac:	e50b1010 	str	r1, [fp, #-16]
800204b0:	e5d22000 	ldrb	r2, [r2]
800204b4:	e5c32000 	strb	r2, [r3]
800204b8:	e5d33000 	ldrb	r3, [r3]
800204bc:	e3530000 	cmp	r3, #0
800204c0:	1affffee 	bne	80020480 <safestrcpy+0x34>
800204c4:	e51b3010 	ldr	r3, [fp, #-16]
800204c8:	e3a02000 	mov	r2, #0
800204cc:	e5c32000 	strb	r2, [r3]
800204d0:	e51b3008 	ldr	r3, [fp, #-8]
800204d4:	e1a00003 	mov	r0, r3
800204d8:	e28bd000 	add	sp, fp, #0
800204dc:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
800204e0:	e12fff1e 	bx	lr

800204e4 <strlen>:
800204e4:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
800204e8:	e28db000 	add	fp, sp, #0
800204ec:	e24dd014 	sub	sp, sp, #20
800204f0:	e50b0010 	str	r0, [fp, #-16]
800204f4:	e3a03000 	mov	r3, #0
800204f8:	e50b3008 	str	r3, [fp, #-8]
800204fc:	ea000002 	b	8002050c <strlen+0x28>
80020500:	e51b3008 	ldr	r3, [fp, #-8]
80020504:	e2833001 	add	r3, r3, #1
80020508:	e50b3008 	str	r3, [fp, #-8]
8002050c:	e51b3008 	ldr	r3, [fp, #-8]
80020510:	e51b2010 	ldr	r2, [fp, #-16]
80020514:	e0823003 	add	r3, r2, r3
80020518:	e5d33000 	ldrb	r3, [r3]
8002051c:	e3530000 	cmp	r3, #0
80020520:	1afffff6 	bne	80020500 <strlen+0x1c>
80020524:	e51b3008 	ldr	r3, [fp, #-8]
80020528:	e1a00003 	mov	r0, r3
8002052c:	e28bd000 	add	sp, fp, #0
80020530:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
80020534:	e12fff1e 	bx	lr

80020538 <cli>:
80020538:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
8002053c:	e28db000 	add	fp, sp, #0
80020540:	e24dd00c 	sub	sp, sp, #12
80020544:	e10f3000 	mrs	r3, CPSR
80020548:	e50b3008 	str	r3, [fp, #-8]
8002054c:	e51b3008 	ldr	r3, [fp, #-8]
80020550:	e3833080 	orr	r3, r3, #128	; 0x80
80020554:	e50b3008 	str	r3, [fp, #-8]
80020558:	e51b3008 	ldr	r3, [fp, #-8]
8002055c:	e12ff003 	msr	CPSR_fsxc, r3
80020560:	e1a00000 	nop			; (mov r0, r0)
80020564:	e28bd000 	add	sp, fp, #0
80020568:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
8002056c:	e12fff1e 	bx	lr

80020570 <sti>:
80020570:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
80020574:	e28db000 	add	fp, sp, #0
80020578:	e24dd00c 	sub	sp, sp, #12
8002057c:	e10f3000 	mrs	r3, CPSR
80020580:	e50b3008 	str	r3, [fp, #-8]
80020584:	e51b3008 	ldr	r3, [fp, #-8]
80020588:	e3c33080 	bic	r3, r3, #128	; 0x80
8002058c:	e50b3008 	str	r3, [fp, #-8]
80020590:	e51b3008 	ldr	r3, [fp, #-8]
80020594:	e12ff003 	msr	CPSR_fsxc, r3
80020598:	e1a00000 	nop			; (mov r0, r0)
8002059c:	e28bd000 	add	sp, fp, #0
800205a0:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
800205a4:	e12fff1e 	bx	lr

800205a8 <spsr_usr>:
800205a8:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
800205ac:	e28db000 	add	fp, sp, #0
800205b0:	e24dd00c 	sub	sp, sp, #12
800205b4:	e10f3000 	mrs	r3, CPSR
800205b8:	e50b3008 	str	r3, [fp, #-8]
800205bc:	e51b3008 	ldr	r3, [fp, #-8]
800205c0:	e3c3301f 	bic	r3, r3, #31
800205c4:	e50b3008 	str	r3, [fp, #-8]
800205c8:	e51b3008 	ldr	r3, [fp, #-8]
800205cc:	e3833010 	orr	r3, r3, #16
800205d0:	e50b3008 	str	r3, [fp, #-8]
800205d4:	e51b3008 	ldr	r3, [fp, #-8]
800205d8:	e1a00003 	mov	r0, r3
800205dc:	e28bd000 	add	sp, fp, #0
800205e0:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
800205e4:	e12fff1e 	bx	lr

800205e8 <int_enabled>:
800205e8:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
800205ec:	e28db000 	add	fp, sp, #0
800205f0:	e24dd00c 	sub	sp, sp, #12
800205f4:	e10f3000 	mrs	r3, CPSR
800205f8:	e50b3008 	str	r3, [fp, #-8]
800205fc:	e51b3008 	ldr	r3, [fp, #-8]
80020600:	e2033080 	and	r3, r3, #128	; 0x80
80020604:	e3530000 	cmp	r3, #0
80020608:	03a03001 	moveq	r3, #1
8002060c:	13a03000 	movne	r3, #0
80020610:	e6ef3073 	uxtb	r3, r3
80020614:	e1a00003 	mov	r0, r3
80020618:	e28bd000 	add	sp, fp, #0
8002061c:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
80020620:	e12fff1e 	bx	lr

80020624 <pushcli>:
80020624:	e92d4800 	push	{fp, lr}
80020628:	e28db004 	add	fp, sp, #4
8002062c:	e24dd008 	sub	sp, sp, #8
80020630:	ebffffec 	bl	800205e8 <int_enabled>
80020634:	e50b0008 	str	r0, [fp, #-8]
80020638:	ebffffbe 	bl	80020538 <cli>
8002063c:	e59f3030 	ldr	r3, [pc, #48]	; 80020674 <pushcli+0x50>
80020640:	e5932000 	ldr	r2, [r3]
80020644:	e592300c 	ldr	r3, [r2, #12]
80020648:	e2831001 	add	r1, r3, #1
8002064c:	e582100c 	str	r1, [r2, #12]
80020650:	e3530000 	cmp	r3, #0
80020654:	1a000003 	bne	80020668 <pushcli+0x44>
80020658:	e59f3014 	ldr	r3, [pc, #20]	; 80020674 <pushcli+0x50>
8002065c:	e5933000 	ldr	r3, [r3]
80020660:	e51b2008 	ldr	r2, [fp, #-8]
80020664:	e5832010 	str	r2, [r3, #16]
80020668:	e1a00000 	nop			; (mov r0, r0)
8002066c:	e24bd004 	sub	sp, fp, #4
80020670:	e8bd8800 	pop	{fp, pc}
80020674:	800ad818 	.word	0x800ad818

80020678 <popcli>:
80020678:	e92d4800 	push	{fp, lr}
8002067c:	e28db004 	add	fp, sp, #4
80020680:	ebffffd8 	bl	800205e8 <int_enabled>
80020684:	e1a03000 	mov	r3, r0
80020688:	e3530000 	cmp	r3, #0
8002068c:	0a000001 	beq	80020698 <popcli+0x20>
80020690:	e59f007c 	ldr	r0, [pc, #124]	; 80020714 <popcli+0x9c>
80020694:	eb00051c 	bl	80021b0c <panic>
80020698:	e59f3078 	ldr	r3, [pc, #120]	; 80020718 <popcli+0xa0>
8002069c:	e5933000 	ldr	r3, [r3]
800206a0:	e593200c 	ldr	r2, [r3, #12]
800206a4:	e2422001 	sub	r2, r2, #1
800206a8:	e583200c 	str	r2, [r3, #12]
800206ac:	e593300c 	ldr	r3, [r3, #12]
800206b0:	e3530000 	cmp	r3, #0
800206b4:	aa000009 	bge	800206e0 <popcli+0x68>
800206b8:	e59f3058 	ldr	r3, [pc, #88]	; 80020718 <popcli+0xa0>
800206bc:	e5931000 	ldr	r1, [r3]
800206c0:	e59f3050 	ldr	r3, [pc, #80]	; 80020718 <popcli+0xa0>
800206c4:	e5933000 	ldr	r3, [r3]
800206c8:	e593300c 	ldr	r3, [r3, #12]
800206cc:	e1a02003 	mov	r2, r3
800206d0:	e59f0044 	ldr	r0, [pc, #68]	; 8002071c <popcli+0xa4>
800206d4:	eb00046f 	bl	80021898 <cprintf>
800206d8:	e59f0040 	ldr	r0, [pc, #64]	; 80020720 <popcli+0xa8>
800206dc:	eb00050a 	bl	80021b0c <panic>
800206e0:	e59f3030 	ldr	r3, [pc, #48]	; 80020718 <popcli+0xa0>
800206e4:	e5933000 	ldr	r3, [r3]
800206e8:	e593300c 	ldr	r3, [r3, #12]
800206ec:	e3530000 	cmp	r3, #0
800206f0:	1a000005 	bne	8002070c <popcli+0x94>
800206f4:	e59f301c 	ldr	r3, [pc, #28]	; 80020718 <popcli+0xa0>
800206f8:	e5933000 	ldr	r3, [r3]
800206fc:	e5933010 	ldr	r3, [r3, #16]
80020700:	e3530000 	cmp	r3, #0
80020704:	0a000000 	beq	8002070c <popcli+0x94>
80020708:	ebffff98 	bl	80020570 <sti>
8002070c:	e1a00000 	nop			; (mov r0, r0)
80020710:	e8bd8800 	pop	{fp, pc}
80020714:	80029054 	.word	0x80029054
80020718:	800ad818 	.word	0x800ad818
8002071c:	8002906c 	.word	0x8002906c
80020720:	80029080 	.word	0x80029080

80020724 <getcallerpcs>:
80020724:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
80020728:	e28db000 	add	fp, sp, #0
8002072c:	e24dd014 	sub	sp, sp, #20
80020730:	e50b0010 	str	r0, [fp, #-16]
80020734:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
80020738:	e51b3010 	ldr	r3, [fp, #-16]
8002073c:	e50b3008 	str	r3, [fp, #-8]
80020740:	e3a03000 	mov	r3, #0
80020744:	e50b300c 	str	r3, [fp, #-12]
80020748:	ea000018 	b	800207b0 <getcallerpcs+0x8c>
8002074c:	e51b3008 	ldr	r3, [fp, #-8]
80020750:	e3530000 	cmp	r3, #0
80020754:	0a000022 	beq	800207e4 <getcallerpcs+0xc0>
80020758:	e51b3008 	ldr	r3, [fp, #-8]
8002075c:	e3730106 	cmn	r3, #-2147483647	; 0x80000001
80020760:	9a00001f 	bls	800207e4 <getcallerpcs+0xc0>
80020764:	e51b3008 	ldr	r3, [fp, #-8]
80020768:	e3730001 	cmn	r3, #1
8002076c:	0a00001c 	beq	800207e4 <getcallerpcs+0xc0>
80020770:	e51b3008 	ldr	r3, [fp, #-8]
80020774:	e2433004 	sub	r3, r3, #4
80020778:	e50b3008 	str	r3, [fp, #-8]
8002077c:	e51b300c 	ldr	r3, [fp, #-12]
80020780:	e1a03103 	lsl	r3, r3, #2
80020784:	e51b2014 	ldr	r2, [fp, #-20]	; 0xffffffec
80020788:	e0823003 	add	r3, r2, r3
8002078c:	e51b2008 	ldr	r2, [fp, #-8]
80020790:	e5922004 	ldr	r2, [r2, #4]
80020794:	e5832000 	str	r2, [r3]
80020798:	e51b3008 	ldr	r3, [fp, #-8]
8002079c:	e5933000 	ldr	r3, [r3]
800207a0:	e50b3008 	str	r3, [fp, #-8]
800207a4:	e51b300c 	ldr	r3, [fp, #-12]
800207a8:	e2833001 	add	r3, r3, #1
800207ac:	e50b300c 	str	r3, [fp, #-12]
800207b0:	e51b300c 	ldr	r3, [fp, #-12]
800207b4:	e353000e 	cmp	r3, #14
800207b8:	daffffe3 	ble	8002074c <getcallerpcs+0x28>
800207bc:	ea000008 	b	800207e4 <getcallerpcs+0xc0>
800207c0:	e51b300c 	ldr	r3, [fp, #-12]
800207c4:	e1a03103 	lsl	r3, r3, #2
800207c8:	e51b2014 	ldr	r2, [fp, #-20]	; 0xffffffec
800207cc:	e0823003 	add	r3, r2, r3
800207d0:	e3a02000 	mov	r2, #0
800207d4:	e5832000 	str	r2, [r3]
800207d8:	e51b300c 	ldr	r3, [fp, #-12]
800207dc:	e2833001 	add	r3, r3, #1
800207e0:	e50b300c 	str	r3, [fp, #-12]
800207e4:	e51b300c 	ldr	r3, [fp, #-12]
800207e8:	e353000e 	cmp	r3, #14
800207ec:	dafffff3 	ble	800207c0 <getcallerpcs+0x9c>
800207f0:	e1a00000 	nop			; (mov r0, r0)
800207f4:	e1a00000 	nop			; (mov r0, r0)
800207f8:	e28bd000 	add	sp, fp, #0
800207fc:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
80020800:	e12fff1e 	bx	lr

80020804 <show_callstk>:
80020804:	e92d4800 	push	{fp, lr}
80020808:	e28db004 	add	fp, sp, #4
8002080c:	e24dd048 	sub	sp, sp, #72	; 0x48
80020810:	e50b0048 	str	r0, [fp, #-72]	; 0xffffffb8
80020814:	e51b1048 	ldr	r1, [fp, #-72]	; 0xffffffb8
80020818:	e59f0074 	ldr	r0, [pc, #116]	; 80020894 <show_callstk+0x90>
8002081c:	eb00041d 	bl	80021898 <cprintf>
80020820:	eb000026 	bl	800208c0 <get_fp>
80020824:	e1a02000 	mov	r2, r0
80020828:	e24b3044 	sub	r3, fp, #68	; 0x44
8002082c:	e1a01003 	mov	r1, r3
80020830:	e1a00002 	mov	r0, r2
80020834:	ebffffba 	bl	80020724 <getcallerpcs>
80020838:	e3a0300e 	mov	r3, #14
8002083c:	e50b3008 	str	r3, [fp, #-8]
80020840:	ea00000c 	b	80020878 <show_callstk+0x74>
80020844:	e51b3008 	ldr	r3, [fp, #-8]
80020848:	e2831001 	add	r1, r3, #1
8002084c:	e51b3008 	ldr	r3, [fp, #-8]
80020850:	e1a03103 	lsl	r3, r3, #2
80020854:	e2433004 	sub	r3, r3, #4
80020858:	e083300b 	add	r3, r3, fp
8002085c:	e5133040 	ldr	r3, [r3, #-64]	; 0xffffffc0
80020860:	e1a02003 	mov	r2, r3
80020864:	e59f002c 	ldr	r0, [pc, #44]	; 80020898 <show_callstk+0x94>
80020868:	eb00040a 	bl	80021898 <cprintf>
8002086c:	e51b3008 	ldr	r3, [fp, #-8]
80020870:	e2433001 	sub	r3, r3, #1
80020874:	e50b3008 	str	r3, [fp, #-8]
80020878:	e51b3008 	ldr	r3, [fp, #-8]
8002087c:	e3530000 	cmp	r3, #0
80020880:	aaffffef 	bge	80020844 <show_callstk+0x40>
80020884:	e1a00000 	nop			; (mov r0, r0)
80020888:	e1a00000 	nop			; (mov r0, r0)
8002088c:	e24bd004 	sub	sp, fp, #4
80020890:	e8bd8800 	pop	{fp, pc}
80020894:	80029094 	.word	0x80029094
80020898:	80029098 	.word	0x80029098

8002089c <set_stk>:
8002089c:	e10f2000 	mrs	r2, CPSR
800208a0:	e3c2201f 	bic	r2, r2, #31
800208a4:	e1822000 	orr	r2, r2, r0
800208a8:	e12ff002 	msr	CPSR_fsxc, r2
800208ac:	e1a0d001 	mov	sp, r1
800208b0:	e3c2201f 	bic	r2, r2, #31
800208b4:	e3822013 	orr	r2, r2, #19
800208b8:	e12ff002 	msr	CPSR_fsxc, r2
800208bc:	e12fff1e 	bx	lr

800208c0 <get_fp>:
800208c0:	e1a0000b 	mov	r0, fp
800208c4:	e12fff1e 	bx	lr

800208c8 <binit>:
800208c8:	e92d4800 	push	{fp, lr}
800208cc:	e28db004 	add	fp, sp, #4
800208d0:	e24dd008 	sub	sp, sp, #8
800208d4:	e59f10b8 	ldr	r1, [pc, #184]	; 80020994 <binit+0xcc>
800208d8:	e59f00b8 	ldr	r0, [pc, #184]	; 80020998 <binit+0xd0>
800208dc:	eb001537 	bl	80025dc0 <initlock>
800208e0:	e59f30b0 	ldr	r3, [pc, #176]	; 80020998 <binit+0xd0>
800208e4:	e2833a01 	add	r3, r3, #4096	; 0x1000
800208e8:	e1a02003 	mov	r2, r3
800208ec:	e59f30a8 	ldr	r3, [pc, #168]	; 8002099c <binit+0xd4>
800208f0:	e5823530 	str	r3, [r2, #1328]	; 0x530
800208f4:	e59f309c 	ldr	r3, [pc, #156]	; 80020998 <binit+0xd0>
800208f8:	e2833a01 	add	r3, r3, #4096	; 0x1000
800208fc:	e1a02003 	mov	r2, r3
80020900:	e59f3094 	ldr	r3, [pc, #148]	; 8002099c <binit+0xd4>
80020904:	e5823534 	str	r3, [r2, #1332]	; 0x534
80020908:	e59f3090 	ldr	r3, [pc, #144]	; 800209a0 <binit+0xd8>
8002090c:	e50b3008 	str	r3, [fp, #-8]
80020910:	ea000017 	b	80020974 <binit+0xac>
80020914:	e59f307c 	ldr	r3, [pc, #124]	; 80020998 <binit+0xd0>
80020918:	e2833a01 	add	r3, r3, #4096	; 0x1000
8002091c:	e5932534 	ldr	r2, [r3, #1332]	; 0x534
80020920:	e51b3008 	ldr	r3, [fp, #-8]
80020924:	e5832010 	str	r2, [r3, #16]
80020928:	e51b3008 	ldr	r3, [fp, #-8]
8002092c:	e59f2068 	ldr	r2, [pc, #104]	; 8002099c <binit+0xd4>
80020930:	e583200c 	str	r2, [r3, #12]
80020934:	e51b3008 	ldr	r3, [fp, #-8]
80020938:	e3e02000 	mvn	r2, #0
8002093c:	e5832004 	str	r2, [r3, #4]
80020940:	e59f3050 	ldr	r3, [pc, #80]	; 80020998 <binit+0xd0>
80020944:	e2833a01 	add	r3, r3, #4096	; 0x1000
80020948:	e5933534 	ldr	r3, [r3, #1332]	; 0x534
8002094c:	e51b2008 	ldr	r2, [fp, #-8]
80020950:	e583200c 	str	r2, [r3, #12]
80020954:	e59f303c 	ldr	r3, [pc, #60]	; 80020998 <binit+0xd0>
80020958:	e2833a01 	add	r3, r3, #4096	; 0x1000
8002095c:	e1a02003 	mov	r2, r3
80020960:	e51b3008 	ldr	r3, [fp, #-8]
80020964:	e5823534 	str	r3, [r2, #1332]	; 0x534
80020968:	e51b3008 	ldr	r3, [fp, #-8]
8002096c:	e2833f86 	add	r3, r3, #536	; 0x218
80020970:	e50b3008 	str	r3, [fp, #-8]
80020974:	e59f2020 	ldr	r2, [pc, #32]	; 8002099c <binit+0xd4>
80020978:	e51b3008 	ldr	r3, [fp, #-8]
8002097c:	e1530002 	cmp	r3, r2
80020980:	3affffe3 	bcc	80020914 <binit+0x4c>
80020984:	e1a00000 	nop			; (mov r0, r0)
80020988:	e1a00000 	nop			; (mov r0, r0)
8002098c:	e24bd004 	sub	sp, fp, #4
80020990:	e8bd8800 	pop	{fp, pc}
80020994:	800290a4 	.word	0x800290a4
80020998:	800aa0dc 	.word	0x800aa0dc
8002099c:	800ab600 	.word	0x800ab600
800209a0:	800aa110 	.word	0x800aa110

800209a4 <bget>:
800209a4:	e92d4800 	push	{fp, lr}
800209a8:	e28db004 	add	fp, sp, #4
800209ac:	e24dd010 	sub	sp, sp, #16
800209b0:	e50b0010 	str	r0, [fp, #-16]
800209b4:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
800209b8:	e59f0140 	ldr	r0, [pc, #320]	; 80020b00 <bget+0x15c>
800209bc:	eb001511 	bl	80025e08 <acquire>
800209c0:	e59f3138 	ldr	r3, [pc, #312]	; 80020b00 <bget+0x15c>
800209c4:	e2833a01 	add	r3, r3, #4096	; 0x1000
800209c8:	e5933534 	ldr	r3, [r3, #1332]	; 0x534
800209cc:	e50b3008 	str	r3, [fp, #-8]
800209d0:	ea00001e 	b	80020a50 <bget+0xac>
800209d4:	e51b3008 	ldr	r3, [fp, #-8]
800209d8:	e5933004 	ldr	r3, [r3, #4]
800209dc:	e51b2010 	ldr	r2, [fp, #-16]
800209e0:	e1520003 	cmp	r2, r3
800209e4:	1a000016 	bne	80020a44 <bget+0xa0>
800209e8:	e51b3008 	ldr	r3, [fp, #-8]
800209ec:	e5933008 	ldr	r3, [r3, #8]
800209f0:	e51b2014 	ldr	r2, [fp, #-20]	; 0xffffffec
800209f4:	e1520003 	cmp	r2, r3
800209f8:	1a000011 	bne	80020a44 <bget+0xa0>
800209fc:	e51b3008 	ldr	r3, [fp, #-8]
80020a00:	e5933000 	ldr	r3, [r3]
80020a04:	e2033001 	and	r3, r3, #1
80020a08:	e3530000 	cmp	r3, #0
80020a0c:	1a000008 	bne	80020a34 <bget+0x90>
80020a10:	e51b3008 	ldr	r3, [fp, #-8]
80020a14:	e5933000 	ldr	r3, [r3]
80020a18:	e3832001 	orr	r2, r3, #1
80020a1c:	e51b3008 	ldr	r3, [fp, #-8]
80020a20:	e5832000 	str	r2, [r3]
80020a24:	e59f00d4 	ldr	r0, [pc, #212]	; 80020b00 <bget+0x15c>
80020a28:	eb001501 	bl	80025e34 <release>
80020a2c:	e51b3008 	ldr	r3, [fp, #-8]
80020a30:	ea00002f 	b	80020af4 <bget+0x150>
80020a34:	e59f10c4 	ldr	r1, [pc, #196]	; 80020b00 <bget+0x15c>
80020a38:	e51b0008 	ldr	r0, [fp, #-8]
80020a3c:	eb0013cd 	bl	80025978 <sleep>
80020a40:	eaffffde 	b	800209c0 <bget+0x1c>
80020a44:	e51b3008 	ldr	r3, [fp, #-8]
80020a48:	e5933010 	ldr	r3, [r3, #16]
80020a4c:	e50b3008 	str	r3, [fp, #-8]
80020a50:	e51b3008 	ldr	r3, [fp, #-8]
80020a54:	e59f20a8 	ldr	r2, [pc, #168]	; 80020b04 <bget+0x160>
80020a58:	e1530002 	cmp	r3, r2
80020a5c:	1affffdc 	bne	800209d4 <bget+0x30>
80020a60:	e59f3098 	ldr	r3, [pc, #152]	; 80020b00 <bget+0x15c>
80020a64:	e2833a01 	add	r3, r3, #4096	; 0x1000
80020a68:	e5933530 	ldr	r3, [r3, #1328]	; 0x530
80020a6c:	e50b3008 	str	r3, [fp, #-8]
80020a70:	ea000019 	b	80020adc <bget+0x138>
80020a74:	e51b3008 	ldr	r3, [fp, #-8]
80020a78:	e5933000 	ldr	r3, [r3]
80020a7c:	e2033001 	and	r3, r3, #1
80020a80:	e3530000 	cmp	r3, #0
80020a84:	1a000011 	bne	80020ad0 <bget+0x12c>
80020a88:	e51b3008 	ldr	r3, [fp, #-8]
80020a8c:	e5933000 	ldr	r3, [r3]
80020a90:	e2033004 	and	r3, r3, #4
80020a94:	e3530000 	cmp	r3, #0
80020a98:	1a00000c 	bne	80020ad0 <bget+0x12c>
80020a9c:	e51b3008 	ldr	r3, [fp, #-8]
80020aa0:	e51b2010 	ldr	r2, [fp, #-16]
80020aa4:	e5832004 	str	r2, [r3, #4]
80020aa8:	e51b3008 	ldr	r3, [fp, #-8]
80020aac:	e51b2014 	ldr	r2, [fp, #-20]	; 0xffffffec
80020ab0:	e5832008 	str	r2, [r3, #8]
80020ab4:	e51b3008 	ldr	r3, [fp, #-8]
80020ab8:	e3a02001 	mov	r2, #1
80020abc:	e5832000 	str	r2, [r3]
80020ac0:	e59f0038 	ldr	r0, [pc, #56]	; 80020b00 <bget+0x15c>
80020ac4:	eb0014da 	bl	80025e34 <release>
80020ac8:	e51b3008 	ldr	r3, [fp, #-8]
80020acc:	ea000008 	b	80020af4 <bget+0x150>
80020ad0:	e51b3008 	ldr	r3, [fp, #-8]
80020ad4:	e593300c 	ldr	r3, [r3, #12]
80020ad8:	e50b3008 	str	r3, [fp, #-8]
80020adc:	e51b3008 	ldr	r3, [fp, #-8]
80020ae0:	e59f201c 	ldr	r2, [pc, #28]	; 80020b04 <bget+0x160>
80020ae4:	e1530002 	cmp	r3, r2
80020ae8:	1affffe1 	bne	80020a74 <bget+0xd0>
80020aec:	e59f0014 	ldr	r0, [pc, #20]	; 80020b08 <bget+0x164>
80020af0:	eb000405 	bl	80021b0c <panic>
80020af4:	e1a00003 	mov	r0, r3
80020af8:	e24bd004 	sub	sp, fp, #4
80020afc:	e8bd8800 	pop	{fp, pc}
80020b00:	800aa0dc 	.word	0x800aa0dc
80020b04:	800ab600 	.word	0x800ab600
80020b08:	800290ac 	.word	0x800290ac

80020b0c <bread>:
80020b0c:	e92d4800 	push	{fp, lr}
80020b10:	e28db004 	add	fp, sp, #4
80020b14:	e24dd010 	sub	sp, sp, #16
80020b18:	e50b0010 	str	r0, [fp, #-16]
80020b1c:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
80020b20:	e51b1014 	ldr	r1, [fp, #-20]	; 0xffffffec
80020b24:	e51b0010 	ldr	r0, [fp, #-16]
80020b28:	ebffff9d 	bl	800209a4 <bget>
80020b2c:	e50b0008 	str	r0, [fp, #-8]
80020b30:	e51b3008 	ldr	r3, [fp, #-8]
80020b34:	e5933000 	ldr	r3, [r3]
80020b38:	e2033002 	and	r3, r3, #2
80020b3c:	e3530000 	cmp	r3, #0
80020b40:	1a000001 	bne	80020b4c <bread+0x40>
80020b44:	e51b0008 	ldr	r0, [fp, #-8]
80020b48:	eb000f44 	bl	80024860 <iderw>
80020b4c:	e51b3008 	ldr	r3, [fp, #-8]
80020b50:	e1a00003 	mov	r0, r3
80020b54:	e24bd004 	sub	sp, fp, #4
80020b58:	e8bd8800 	pop	{fp, pc}

80020b5c <bwrite>:
80020b5c:	e92d4800 	push	{fp, lr}
80020b60:	e28db004 	add	fp, sp, #4
80020b64:	e24dd008 	sub	sp, sp, #8
80020b68:	e50b0008 	str	r0, [fp, #-8]
80020b6c:	e51b3008 	ldr	r3, [fp, #-8]
80020b70:	e5933000 	ldr	r3, [r3]
80020b74:	e2033001 	and	r3, r3, #1
80020b78:	e3530000 	cmp	r3, #0
80020b7c:	1a000001 	bne	80020b88 <bwrite+0x2c>
80020b80:	e59f0028 	ldr	r0, [pc, #40]	; 80020bb0 <bwrite+0x54>
80020b84:	eb0003e0 	bl	80021b0c <panic>
80020b88:	e51b3008 	ldr	r3, [fp, #-8]
80020b8c:	e5933000 	ldr	r3, [r3]
80020b90:	e3832004 	orr	r2, r3, #4
80020b94:	e51b3008 	ldr	r3, [fp, #-8]
80020b98:	e5832000 	str	r2, [r3]
80020b9c:	e51b0008 	ldr	r0, [fp, #-8]
80020ba0:	eb000f2e 	bl	80024860 <iderw>
80020ba4:	e1a00000 	nop			; (mov r0, r0)
80020ba8:	e24bd004 	sub	sp, fp, #4
80020bac:	e8bd8800 	pop	{fp, pc}
80020bb0:	800290c0 	.word	0x800290c0

80020bb4 <brelse>:
80020bb4:	e92d4800 	push	{fp, lr}
80020bb8:	e28db004 	add	fp, sp, #4
80020bbc:	e24dd008 	sub	sp, sp, #8
80020bc0:	e50b0008 	str	r0, [fp, #-8]
80020bc4:	e51b3008 	ldr	r3, [fp, #-8]
80020bc8:	e5933000 	ldr	r3, [r3]
80020bcc:	e2033001 	and	r3, r3, #1
80020bd0:	e3530000 	cmp	r3, #0
80020bd4:	1a000001 	bne	80020be0 <brelse+0x2c>
80020bd8:	e59f00a8 	ldr	r0, [pc, #168]	; 80020c88 <brelse+0xd4>
80020bdc:	eb0003ca 	bl	80021b0c <panic>
80020be0:	e59f00a4 	ldr	r0, [pc, #164]	; 80020c8c <brelse+0xd8>
80020be4:	eb001487 	bl	80025e08 <acquire>
80020be8:	e51b3008 	ldr	r3, [fp, #-8]
80020bec:	e5933010 	ldr	r3, [r3, #16]
80020bf0:	e51b2008 	ldr	r2, [fp, #-8]
80020bf4:	e592200c 	ldr	r2, [r2, #12]
80020bf8:	e583200c 	str	r2, [r3, #12]
80020bfc:	e51b3008 	ldr	r3, [fp, #-8]
80020c00:	e593300c 	ldr	r3, [r3, #12]
80020c04:	e51b2008 	ldr	r2, [fp, #-8]
80020c08:	e5922010 	ldr	r2, [r2, #16]
80020c0c:	e5832010 	str	r2, [r3, #16]
80020c10:	e59f3074 	ldr	r3, [pc, #116]	; 80020c8c <brelse+0xd8>
80020c14:	e2833a01 	add	r3, r3, #4096	; 0x1000
80020c18:	e5932534 	ldr	r2, [r3, #1332]	; 0x534
80020c1c:	e51b3008 	ldr	r3, [fp, #-8]
80020c20:	e5832010 	str	r2, [r3, #16]
80020c24:	e51b3008 	ldr	r3, [fp, #-8]
80020c28:	e59f2060 	ldr	r2, [pc, #96]	; 80020c90 <brelse+0xdc>
80020c2c:	e583200c 	str	r2, [r3, #12]
80020c30:	e59f3054 	ldr	r3, [pc, #84]	; 80020c8c <brelse+0xd8>
80020c34:	e2833a01 	add	r3, r3, #4096	; 0x1000
80020c38:	e5933534 	ldr	r3, [r3, #1332]	; 0x534
80020c3c:	e51b2008 	ldr	r2, [fp, #-8]
80020c40:	e583200c 	str	r2, [r3, #12]
80020c44:	e59f3040 	ldr	r3, [pc, #64]	; 80020c8c <brelse+0xd8>
80020c48:	e2833a01 	add	r3, r3, #4096	; 0x1000
80020c4c:	e1a02003 	mov	r2, r3
80020c50:	e51b3008 	ldr	r3, [fp, #-8]
80020c54:	e5823534 	str	r3, [r2, #1332]	; 0x534
80020c58:	e51b3008 	ldr	r3, [fp, #-8]
80020c5c:	e5933000 	ldr	r3, [r3]
80020c60:	e3c32001 	bic	r2, r3, #1
80020c64:	e51b3008 	ldr	r3, [fp, #-8]
80020c68:	e5832000 	str	r2, [r3]
80020c6c:	e51b0008 	ldr	r0, [fp, #-8]
80020c70:	eb001395 	bl	80025acc <wakeup>
80020c74:	e59f0010 	ldr	r0, [pc, #16]	; 80020c8c <brelse+0xd8>
80020c78:	eb00146d 	bl	80025e34 <release>
80020c7c:	e1a00000 	nop			; (mov r0, r0)
80020c80:	e24bd004 	sub	sp, fp, #4
80020c84:	e8bd8800 	pop	{fp, pc}
80020c88:	800290c8 	.word	0x800290c8
80020c8c:	800aa0dc 	.word	0x800aa0dc
80020c90:	800ab600 	.word	0x800ab600

80020c94 <get_mark>:
80020c94:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
80020c98:	e28db000 	add	fp, sp, #0
80020c9c:	e24dd00c 	sub	sp, sp, #12
80020ca0:	e50b0008 	str	r0, [fp, #-8]
80020ca4:	e50b100c 	str	r1, [fp, #-12]
80020ca8:	e51b3008 	ldr	r3, [fp, #-8]
80020cac:	e2433006 	sub	r3, r3, #6
80020cb0:	e59f2034 	ldr	r2, [pc, #52]	; 80020cec <get_mark+0x58>
80020cb4:	e2833008 	add	r3, r3, #8
80020cb8:	e1a03183 	lsl	r3, r3, #3
80020cbc:	e0823003 	add	r3, r2, r3
80020cc0:	e5932004 	ldr	r2, [r3, #4]
80020cc4:	e51b300c 	ldr	r3, [fp, #-12]
80020cc8:	e0823003 	add	r3, r2, r3
80020ccc:	e1a02183 	lsl	r2, r3, #3
80020cd0:	e59f3014 	ldr	r3, [pc, #20]	; 80020cec <get_mark+0x58>
80020cd4:	e5933034 	ldr	r3, [r3, #52]	; 0x34
80020cd8:	e0823003 	add	r3, r2, r3
80020cdc:	e1a00003 	mov	r0, r3
80020ce0:	e28bd000 	add	sp, fp, #0
80020ce4:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
80020ce8:	e12fff1e 	bx	lr
80020cec:	800ab818 	.word	0x800ab818

80020cf0 <blkid2mem>:
80020cf0:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
80020cf4:	e28db000 	add	fp, sp, #0
80020cf8:	e24dd00c 	sub	sp, sp, #12
80020cfc:	e50b0008 	str	r0, [fp, #-8]
80020d00:	e50b100c 	str	r1, [fp, #-12]
80020d04:	e59f3020 	ldr	r3, [pc, #32]	; 80020d2c <blkid2mem+0x3c>
80020d08:	e5933038 	ldr	r3, [r3, #56]	; 0x38
80020d0c:	e51b100c 	ldr	r1, [fp, #-12]
80020d10:	e51b2008 	ldr	r2, [fp, #-8]
80020d14:	e1a02211 	lsl	r2, r1, r2
80020d18:	e0833002 	add	r3, r3, r2
80020d1c:	e1a00003 	mov	r0, r3
80020d20:	e28bd000 	add	sp, fp, #0
80020d24:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
80020d28:	e12fff1e 	bx	lr
80020d2c:	800ab818 	.word	0x800ab818

80020d30 <mem2blkid>:
80020d30:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
80020d34:	e28db000 	add	fp, sp, #0
80020d38:	e24dd00c 	sub	sp, sp, #12
80020d3c:	e50b0008 	str	r0, [fp, #-8]
80020d40:	e50b100c 	str	r1, [fp, #-12]
80020d44:	e51b200c 	ldr	r2, [fp, #-12]
80020d48:	e59f301c 	ldr	r3, [pc, #28]	; 80020d6c <mem2blkid+0x3c>
80020d4c:	e5933038 	ldr	r3, [r3, #56]	; 0x38
80020d50:	e0422003 	sub	r2, r2, r3
80020d54:	e51b3008 	ldr	r3, [fp, #-8]
80020d58:	e1a03332 	lsr	r3, r2, r3
80020d5c:	e1a00003 	mov	r0, r3
80020d60:	e28bd000 	add	sp, fp, #0
80020d64:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
80020d68:	e12fff1e 	bx	lr
80020d6c:	800ab818 	.word	0x800ab818

80020d70 <available>:
80020d70:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
80020d74:	e28db000 	add	fp, sp, #0
80020d78:	e24dd00c 	sub	sp, sp, #12
80020d7c:	e50b0008 	str	r0, [fp, #-8]
80020d80:	e50b100c 	str	r1, [fp, #-12]
80020d84:	e51b300c 	ldr	r3, [fp, #-12]
80020d88:	e203301f 	and	r3, r3, #31
80020d8c:	e3a02001 	mov	r2, #1
80020d90:	e1a03312 	lsl	r3, r2, r3
80020d94:	e1a02003 	mov	r2, r3
80020d98:	e51b3008 	ldr	r3, [fp, #-8]
80020d9c:	e0033002 	and	r3, r3, r2
80020da0:	e1a00003 	mov	r0, r3
80020da4:	e28bd000 	add	sp, fp, #0
80020da8:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
80020dac:	e12fff1e 	bx	lr

80020db0 <kmem_init>:
80020db0:	e92d4800 	push	{fp, lr}
80020db4:	e28db004 	add	fp, sp, #4
80020db8:	e59f100c 	ldr	r1, [pc, #12]	; 80020dcc <kmem_init+0x1c>
80020dbc:	e59f000c 	ldr	r0, [pc, #12]	; 80020dd0 <kmem_init+0x20>
80020dc0:	eb0013fe 	bl	80025dc0 <initlock>
80020dc4:	e1a00000 	nop			; (mov r0, r0)
80020dc8:	e8bd8800 	pop	{fp, pc}
80020dcc:	800290d0 	.word	0x800290d0
80020dd0:	800ab818 	.word	0x800ab818

80020dd4 <kmem_init2>:
80020dd4:	e92d4800 	push	{fp, lr}
80020dd8:	e28db004 	add	fp, sp, #4
80020ddc:	e24dd028 	sub	sp, sp, #40	; 0x28
80020de0:	e50b0028 	str	r0, [fp, #-40]	; 0xffffffd8
80020de4:	e50b102c 	str	r1, [fp, #-44]	; 0xffffffd4
80020de8:	e51b3028 	ldr	r3, [fp, #-40]	; 0xffffffd8
80020dec:	e59f217c 	ldr	r2, [pc, #380]	; 80020f70 <kmem_init2+0x19c>
80020df0:	e5823034 	str	r3, [r2, #52]	; 0x34
80020df4:	e51b302c 	ldr	r3, [fp, #-44]	; 0xffffffd4
80020df8:	e59f2170 	ldr	r2, [pc, #368]	; 80020f70 <kmem_init2+0x19c>
80020dfc:	e582303c 	str	r3, [r2, #60]	; 0x3c
80020e00:	e59f3168 	ldr	r3, [pc, #360]	; 80020f70 <kmem_init2+0x19c>
80020e04:	e593203c 	ldr	r2, [r3, #60]	; 0x3c
80020e08:	e59f3160 	ldr	r3, [pc, #352]	; 80020f70 <kmem_init2+0x19c>
80020e0c:	e5933034 	ldr	r3, [r3, #52]	; 0x34
80020e10:	e0423003 	sub	r3, r2, r3
80020e14:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
80020e18:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
80020e1c:	e1a038a3 	lsr	r3, r3, #17
80020e20:	e2833001 	add	r3, r3, #1
80020e24:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
80020e28:	e3a03000 	mov	r3, #0
80020e2c:	e50b3010 	str	r3, [fp, #-16]
80020e30:	e3a03006 	mov	r3, #6
80020e34:	e50b3008 	str	r3, [fp, #-8]
80020e38:	ea00002a 	b	80020ee8 <kmem_init2+0x114>
80020e3c:	e51b3008 	ldr	r3, [fp, #-8]
80020e40:	e1a03183 	lsl	r3, r3, #3
80020e44:	e59f2128 	ldr	r2, [pc, #296]	; 80020f74 <kmem_init2+0x1a0>
80020e48:	e0833002 	add	r3, r3, r2
80020e4c:	e50b301c 	str	r3, [fp, #-28]	; 0xffffffe4
80020e50:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
80020e54:	e51b2010 	ldr	r2, [fp, #-16]
80020e58:	e5832004 	str	r2, [r3, #4]
80020e5c:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
80020e60:	e59f2110 	ldr	r2, [pc, #272]	; 80020f78 <kmem_init2+0x1a4>
80020e64:	e5832000 	str	r2, [r3]
80020e68:	e3a03000 	mov	r3, #0
80020e6c:	e50b300c 	str	r3, [fp, #-12]
80020e70:	ea00000e 	b	80020eb0 <kmem_init2+0xdc>
80020e74:	e51b3008 	ldr	r3, [fp, #-8]
80020e78:	e2833006 	add	r3, r3, #6
80020e7c:	e51b100c 	ldr	r1, [fp, #-12]
80020e80:	e1a00003 	mov	r0, r3
80020e84:	ebffff82 	bl	80020c94 <get_mark>
80020e88:	e50b0020 	str	r0, [fp, #-32]	; 0xffffffe0
80020e8c:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
80020e90:	e3e02000 	mvn	r2, #0
80020e94:	e5832000 	str	r2, [r3]
80020e98:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
80020e9c:	e3a02000 	mov	r2, #0
80020ea0:	e5832004 	str	r2, [r3, #4]
80020ea4:	e51b300c 	ldr	r3, [fp, #-12]
80020ea8:	e2833001 	add	r3, r3, #1
80020eac:	e50b300c 	str	r3, [fp, #-12]
80020eb0:	e51b300c 	ldr	r3, [fp, #-12]
80020eb4:	e51b2014 	ldr	r2, [fp, #-20]	; 0xffffffec
80020eb8:	e1520003 	cmp	r2, r3
80020ebc:	8affffec 	bhi	80020e74 <kmem_init2+0xa0>
80020ec0:	e51b2010 	ldr	r2, [fp, #-16]
80020ec4:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
80020ec8:	e0823003 	add	r3, r2, r3
80020ecc:	e50b3010 	str	r3, [fp, #-16]
80020ed0:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
80020ed4:	e1a03083 	lsl	r3, r3, #1
80020ed8:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
80020edc:	e51b3008 	ldr	r3, [fp, #-8]
80020ee0:	e2433001 	sub	r3, r3, #1
80020ee4:	e50b3008 	str	r3, [fp, #-8]
80020ee8:	e51b3008 	ldr	r3, [fp, #-8]
80020eec:	e3530000 	cmp	r3, #0
80020ef0:	aaffffd1 	bge	80020e3c <kmem_init2+0x68>
80020ef4:	e59f3074 	ldr	r3, [pc, #116]	; 80020f70 <kmem_init2+0x19c>
80020ef8:	e5932034 	ldr	r2, [r3, #52]	; 0x34
80020efc:	e51b3010 	ldr	r3, [fp, #-16]
80020f00:	e1a03183 	lsl	r3, r3, #3
80020f04:	e0823003 	add	r3, r2, r3
80020f08:	e2833eff 	add	r3, r3, #4080	; 0xff0
80020f0c:	e283300f 	add	r3, r3, #15
80020f10:	e3c33eff 	bic	r3, r3, #4080	; 0xff0
80020f14:	e3c3300f 	bic	r3, r3, #15
80020f18:	e59f2050 	ldr	r2, [pc, #80]	; 80020f70 <kmem_init2+0x19c>
80020f1c:	e5823038 	str	r3, [r2, #56]	; 0x38
80020f20:	e59f3048 	ldr	r3, [pc, #72]	; 80020f70 <kmem_init2+0x19c>
80020f24:	e5933038 	ldr	r3, [r3, #56]	; 0x38
80020f28:	e50b3008 	str	r3, [fp, #-8]
80020f2c:	ea000006 	b	80020f4c <kmem_init2+0x178>
80020f30:	e51b3008 	ldr	r3, [fp, #-8]
80020f34:	e3a0100c 	mov	r1, #12
80020f38:	e1a00003 	mov	r0, r3
80020f3c:	eb00018f 	bl	80021580 <kfree>
80020f40:	e51b3008 	ldr	r3, [fp, #-8]
80020f44:	e2833a01 	add	r3, r3, #4096	; 0x1000
80020f48:	e50b3008 	str	r3, [fp, #-8]
80020f4c:	e59f301c 	ldr	r3, [pc, #28]	; 80020f70 <kmem_init2+0x19c>
80020f50:	e593203c 	ldr	r2, [r3, #60]	; 0x3c
80020f54:	e51b3008 	ldr	r3, [fp, #-8]
80020f58:	e1520003 	cmp	r2, r3
80020f5c:	8afffff3 	bhi	80020f30 <kmem_init2+0x15c>
80020f60:	e1a00000 	nop			; (mov r0, r0)
80020f64:	e1a00000 	nop			; (mov r0, r0)
80020f68:	e24bd004 	sub	sp, fp, #4
80020f6c:	e8bd8800 	pop	{fp, pc}
80020f70:	800ab818 	.word	0x800ab818
80020f74:	800ab858 	.word	0x800ab858
80020f78:	0000ffff 	.word	0x0000ffff

80020f7c <unmark_blk>:
80020f7c:	e92d4800 	push	{fp, lr}
80020f80:	e28db004 	add	fp, sp, #4
80020f84:	e24dd020 	sub	sp, sp, #32
80020f88:	e50b0020 	str	r0, [fp, #-32]	; 0xffffffe0
80020f8c:	e50b1024 	str	r1, [fp, #-36]	; 0xffffffdc
80020f90:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
80020f94:	e2433006 	sub	r3, r3, #6
80020f98:	e2833008 	add	r3, r3, #8
80020f9c:	e1a03183 	lsl	r3, r3, #3
80020fa0:	e59f216c 	ldr	r2, [pc, #364]	; 80021114 <unmark_blk+0x198>
80020fa4:	e0833002 	add	r3, r3, r2
80020fa8:	e50b3008 	str	r3, [fp, #-8]
80020fac:	e51b3024 	ldr	r3, [fp, #-36]	; 0xffffffdc
80020fb0:	e1a032c3 	asr	r3, r3, #5
80020fb4:	e1a01003 	mov	r1, r3
80020fb8:	e51b0020 	ldr	r0, [fp, #-32]	; 0xffffffe0
80020fbc:	ebffff34 	bl	80020c94 <get_mark>
80020fc0:	e50b000c 	str	r0, [fp, #-12]
80020fc4:	e51b300c 	ldr	r3, [fp, #-12]
80020fc8:	e5933004 	ldr	r3, [r3, #4]
80020fcc:	e51b1024 	ldr	r1, [fp, #-36]	; 0xffffffdc
80020fd0:	e1a00003 	mov	r0, r3
80020fd4:	ebffff65 	bl	80020d70 <available>
80020fd8:	e1a03000 	mov	r3, r0
80020fdc:	e3530000 	cmp	r3, #0
80020fe0:	1a000001 	bne	80020fec <unmark_blk+0x70>
80020fe4:	e59f012c 	ldr	r0, [pc, #300]	; 80021118 <unmark_blk+0x19c>
80020fe8:	eb0002c7 	bl	80021b0c <panic>
80020fec:	e51b300c 	ldr	r3, [fp, #-12]
80020ff0:	e5933004 	ldr	r3, [r3, #4]
80020ff4:	e51b2024 	ldr	r2, [fp, #-36]	; 0xffffffdc
80020ff8:	e202201f 	and	r2, r2, #31
80020ffc:	e3a01001 	mov	r1, #1
80021000:	e1a02211 	lsl	r2, r1, r2
80021004:	e1e02002 	mvn	r2, r2
80021008:	e0022003 	and	r2, r2, r3
8002100c:	e51b300c 	ldr	r3, [fp, #-12]
80021010:	e5832004 	str	r2, [r3, #4]
80021014:	e51b300c 	ldr	r3, [fp, #-12]
80021018:	e5933004 	ldr	r3, [r3, #4]
8002101c:	e3530000 	cmp	r3, #0
80021020:	1a000038 	bne	80021108 <unmark_blk+0x18c>
80021024:	e51b3024 	ldr	r3, [fp, #-36]	; 0xffffffdc
80021028:	e1a032c3 	asr	r3, r3, #5
8002102c:	e50b3024 	str	r3, [fp, #-36]	; 0xffffffdc
80021030:	e51b300c 	ldr	r3, [fp, #-12]
80021034:	e5933000 	ldr	r3, [r3]
80021038:	e1a03823 	lsr	r3, r3, #16
8002103c:	e50b3010 	str	r3, [fp, #-16]
80021040:	e51b300c 	ldr	r3, [fp, #-12]
80021044:	e5933000 	ldr	r3, [r3]
80021048:	e6ff3073 	uxth	r3, r3
8002104c:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
80021050:	e51b3010 	ldr	r3, [fp, #-16]
80021054:	e59f20c0 	ldr	r2, [pc, #192]	; 8002111c <unmark_blk+0x1a0>
80021058:	e1530002 	cmp	r3, r2
8002105c:	0a00000d 	beq	80021098 <unmark_blk+0x11c>
80021060:	e51b1010 	ldr	r1, [fp, #-16]
80021064:	e51b0020 	ldr	r0, [fp, #-32]	; 0xffffffe0
80021068:	ebffff09 	bl	80020c94 <get_mark>
8002106c:	e50b0018 	str	r0, [fp, #-24]	; 0xffffffe8
80021070:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
80021074:	e5933000 	ldr	r3, [r3]
80021078:	e1a03823 	lsr	r3, r3, #16
8002107c:	e1a03803 	lsl	r3, r3, #16
80021080:	e51b2014 	ldr	r2, [fp, #-20]	; 0xffffffec
80021084:	e6ff2072 	uxth	r2, r2
80021088:	e1832002 	orr	r2, r3, r2
8002108c:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
80021090:	e5832000 	str	r2, [r3]
80021094:	ea000007 	b	800210b8 <unmark_blk+0x13c>
80021098:	e51b3008 	ldr	r3, [fp, #-8]
8002109c:	e5932000 	ldr	r2, [r3]
800210a0:	e51b3024 	ldr	r3, [fp, #-36]	; 0xffffffdc
800210a4:	e1520003 	cmp	r2, r3
800210a8:	1a000002 	bne	800210b8 <unmark_blk+0x13c>
800210ac:	e51b2014 	ldr	r2, [fp, #-20]	; 0xffffffec
800210b0:	e51b3008 	ldr	r3, [fp, #-8]
800210b4:	e5832000 	str	r2, [r3]
800210b8:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
800210bc:	e59f2058 	ldr	r2, [pc, #88]	; 8002111c <unmark_blk+0x1a0>
800210c0:	e1530002 	cmp	r3, r2
800210c4:	0a00000c 	beq	800210fc <unmark_blk+0x180>
800210c8:	e51b1014 	ldr	r1, [fp, #-20]	; 0xffffffec
800210cc:	e51b0020 	ldr	r0, [fp, #-32]	; 0xffffffe0
800210d0:	ebfffeef 	bl	80020c94 <get_mark>
800210d4:	e50b0018 	str	r0, [fp, #-24]	; 0xffffffe8
800210d8:	e51b3010 	ldr	r3, [fp, #-16]
800210dc:	e1a03803 	lsl	r3, r3, #16
800210e0:	e1a02003 	mov	r2, r3
800210e4:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
800210e8:	e5933000 	ldr	r3, [r3]
800210ec:	e6ff3073 	uxth	r3, r3
800210f0:	e1822003 	orr	r2, r2, r3
800210f4:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
800210f8:	e5832000 	str	r2, [r3]
800210fc:	e51b300c 	ldr	r3, [fp, #-12]
80021100:	e3e02000 	mvn	r2, #0
80021104:	e5832000 	str	r2, [r3]
80021108:	e1a00000 	nop			; (mov r0, r0)
8002110c:	e24bd004 	sub	sp, fp, #4
80021110:	e8bd8800 	pop	{fp, pc}
80021114:	800ab818 	.word	0x800ab818
80021118:	800290d8 	.word	0x800290d8
8002111c:	0000ffff 	.word	0x0000ffff

80021120 <mark_blk>:
80021120:	e92d4800 	push	{fp, lr}
80021124:	e28db004 	add	fp, sp, #4
80021128:	e24dd018 	sub	sp, sp, #24
8002112c:	e50b0018 	str	r0, [fp, #-24]	; 0xffffffe8
80021130:	e50b101c 	str	r1, [fp, #-28]	; 0xffffffe4
80021134:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
80021138:	e2433006 	sub	r3, r3, #6
8002113c:	e2833008 	add	r3, r3, #8
80021140:	e1a03183 	lsl	r3, r3, #3
80021144:	e59f211c 	ldr	r2, [pc, #284]	; 80021268 <mark_blk+0x148>
80021148:	e0833002 	add	r3, r3, r2
8002114c:	e50b3008 	str	r3, [fp, #-8]
80021150:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
80021154:	e1a032c3 	asr	r3, r3, #5
80021158:	e1a01003 	mov	r1, r3
8002115c:	e51b0018 	ldr	r0, [fp, #-24]	; 0xffffffe8
80021160:	ebfffecb 	bl	80020c94 <get_mark>
80021164:	e50b000c 	str	r0, [fp, #-12]
80021168:	e51b300c 	ldr	r3, [fp, #-12]
8002116c:	e5933004 	ldr	r3, [r3, #4]
80021170:	e3530000 	cmp	r3, #0
80021174:	03a03001 	moveq	r3, #1
80021178:	13a03000 	movne	r3, #0
8002117c:	e6ef3073 	uxtb	r3, r3
80021180:	e50b3010 	str	r3, [fp, #-16]
80021184:	e51b300c 	ldr	r3, [fp, #-12]
80021188:	e5933004 	ldr	r3, [r3, #4]
8002118c:	e51b101c 	ldr	r1, [fp, #-28]	; 0xffffffe4
80021190:	e1a00003 	mov	r0, r3
80021194:	ebfffef5 	bl	80020d70 <available>
80021198:	e1a03000 	mov	r3, r0
8002119c:	e3530000 	cmp	r3, #0
800211a0:	0a000001 	beq	800211ac <mark_blk+0x8c>
800211a4:	e59f00c0 	ldr	r0, [pc, #192]	; 8002126c <mark_blk+0x14c>
800211a8:	eb000257 	bl	80021b0c <panic>
800211ac:	e51b300c 	ldr	r3, [fp, #-12]
800211b0:	e5933004 	ldr	r3, [r3, #4]
800211b4:	e51b201c 	ldr	r2, [fp, #-28]	; 0xffffffe4
800211b8:	e202201f 	and	r2, r2, #31
800211bc:	e3a01001 	mov	r1, #1
800211c0:	e1a02211 	lsl	r2, r1, r2
800211c4:	e1832002 	orr	r2, r3, r2
800211c8:	e51b300c 	ldr	r3, [fp, #-12]
800211cc:	e5832004 	str	r2, [r3, #4]
800211d0:	e51b3010 	ldr	r3, [fp, #-16]
800211d4:	e3530000 	cmp	r3, #0
800211d8:	0a00001f 	beq	8002125c <mark_blk+0x13c>
800211dc:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
800211e0:	e1a032c3 	asr	r3, r3, #5
800211e4:	e50b301c 	str	r3, [fp, #-28]	; 0xffffffe4
800211e8:	e51b3008 	ldr	r3, [fp, #-8]
800211ec:	e5933000 	ldr	r3, [r3]
800211f0:	e1e03803 	mvn	r3, r3, lsl #16
800211f4:	e1e03823 	mvn	r3, r3, lsr #16
800211f8:	e51b200c 	ldr	r2, [fp, #-12]
800211fc:	e5823000 	str	r3, [r2]
80021200:	e51b3008 	ldr	r3, [fp, #-8]
80021204:	e5933000 	ldr	r3, [r3]
80021208:	e59f2060 	ldr	r2, [pc, #96]	; 80021270 <mark_blk+0x150>
8002120c:	e1530002 	cmp	r3, r2
80021210:	0a00000e 	beq	80021250 <mark_blk+0x130>
80021214:	e51b3008 	ldr	r3, [fp, #-8]
80021218:	e5933000 	ldr	r3, [r3]
8002121c:	e1a01003 	mov	r1, r3
80021220:	e51b0018 	ldr	r0, [fp, #-24]	; 0xffffffe8
80021224:	ebfffe9a 	bl	80020c94 <get_mark>
80021228:	e50b0014 	str	r0, [fp, #-20]	; 0xffffffec
8002122c:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
80021230:	e1a03803 	lsl	r3, r3, #16
80021234:	e1a02003 	mov	r2, r3
80021238:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
8002123c:	e5933000 	ldr	r3, [r3]
80021240:	e6ff3073 	uxth	r3, r3
80021244:	e1822003 	orr	r2, r2, r3
80021248:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
8002124c:	e5832000 	str	r2, [r3]
80021250:	e51b201c 	ldr	r2, [fp, #-28]	; 0xffffffe4
80021254:	e51b3008 	ldr	r3, [fp, #-8]
80021258:	e5832000 	str	r2, [r3]
8002125c:	e1a00000 	nop			; (mov r0, r0)
80021260:	e24bd004 	sub	sp, fp, #4
80021264:	e8bd8800 	pop	{fp, pc}
80021268:	800ab818 	.word	0x800ab818
8002126c:	800290e8 	.word	0x800290e8
80021270:	0000ffff 	.word	0x0000ffff

80021274 <get_blk>:
80021274:	e92d4800 	push	{fp, lr}
80021278:	e28db004 	add	fp, sp, #4
8002127c:	e24dd018 	sub	sp, sp, #24
80021280:	e50b0018 	str	r0, [fp, #-24]	; 0xffffffe8
80021284:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
80021288:	e2433006 	sub	r3, r3, #6
8002128c:	e2833008 	add	r3, r3, #8
80021290:	e1a03183 	lsl	r3, r3, #3
80021294:	e59f20c0 	ldr	r2, [pc, #192]	; 8002135c <get_blk+0xe8>
80021298:	e0833002 	add	r3, r3, r2
8002129c:	e50b300c 	str	r3, [fp, #-12]
800212a0:	e51b300c 	ldr	r3, [fp, #-12]
800212a4:	e5933000 	ldr	r3, [r3]
800212a8:	e1a01003 	mov	r1, r3
800212ac:	e51b0018 	ldr	r0, [fp, #-24]	; 0xffffffe8
800212b0:	ebfffe77 	bl	80020c94 <get_mark>
800212b4:	e50b0010 	str	r0, [fp, #-16]
800212b8:	e51b3010 	ldr	r3, [fp, #-16]
800212bc:	e5933004 	ldr	r3, [r3, #4]
800212c0:	e3530000 	cmp	r3, #0
800212c4:	1a000001 	bne	800212d0 <get_blk+0x5c>
800212c8:	e59f0090 	ldr	r0, [pc, #144]	; 80021360 <get_blk+0xec>
800212cc:	eb00020e 	bl	80021b0c <panic>
800212d0:	e3a03000 	mov	r3, #0
800212d4:	e50b3008 	str	r3, [fp, #-8]
800212d8:	ea000018 	b	80021340 <get_blk+0xcc>
800212dc:	e51b3010 	ldr	r3, [fp, #-16]
800212e0:	e5933004 	ldr	r3, [r3, #4]
800212e4:	e3a01001 	mov	r1, #1
800212e8:	e51b2008 	ldr	r2, [fp, #-8]
800212ec:	e1a02211 	lsl	r2, r1, r2
800212f0:	e0033002 	and	r3, r3, r2
800212f4:	e3530000 	cmp	r3, #0
800212f8:	0a00000d 	beq	80021334 <get_blk+0xc0>
800212fc:	e51b300c 	ldr	r3, [fp, #-12]
80021300:	e5933000 	ldr	r3, [r3]
80021304:	e1a02283 	lsl	r2, r3, #5
80021308:	e51b3008 	ldr	r3, [fp, #-8]
8002130c:	e0823003 	add	r3, r2, r3
80021310:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
80021314:	e51b1014 	ldr	r1, [fp, #-20]	; 0xffffffec
80021318:	e51b0018 	ldr	r0, [fp, #-24]	; 0xffffffe8
8002131c:	ebffff16 	bl	80020f7c <unmark_blk>
80021320:	e51b1014 	ldr	r1, [fp, #-20]	; 0xffffffec
80021324:	e51b0018 	ldr	r0, [fp, #-24]	; 0xffffffe8
80021328:	ebfffe70 	bl	80020cf0 <blkid2mem>
8002132c:	e1a03000 	mov	r3, r0
80021330:	ea000006 	b	80021350 <get_blk+0xdc>
80021334:	e51b3008 	ldr	r3, [fp, #-8]
80021338:	e2833001 	add	r3, r3, #1
8002133c:	e50b3008 	str	r3, [fp, #-8]
80021340:	e51b3008 	ldr	r3, [fp, #-8]
80021344:	e353001f 	cmp	r3, #31
80021348:	daffffe3 	ble	800212dc <get_blk+0x68>
8002134c:	e3a03000 	mov	r3, #0
80021350:	e1a00003 	mov	r0, r3
80021354:	e24bd004 	sub	sp, fp, #4
80021358:	e8bd8800 	pop	{fp, pc}
8002135c:	800ab818 	.word	0x800ab818
80021360:	800290f8 	.word	0x800290f8

80021364 <_kmalloc>:
80021364:	e92d4800 	push	{fp, lr}
80021368:	e28db004 	add	fp, sp, #4
8002136c:	e24dd010 	sub	sp, sp, #16
80021370:	e50b0010 	str	r0, [fp, #-16]
80021374:	e51b3010 	ldr	r3, [fp, #-16]
80021378:	e2433006 	sub	r3, r3, #6
8002137c:	e2833008 	add	r3, r3, #8
80021380:	e1a03183 	lsl	r3, r3, #3
80021384:	e59f2090 	ldr	r2, [pc, #144]	; 8002141c <_kmalloc+0xb8>
80021388:	e0833002 	add	r3, r3, r2
8002138c:	e50b300c 	str	r3, [fp, #-12]
80021390:	e3a03000 	mov	r3, #0
80021394:	e50b3008 	str	r3, [fp, #-8]
80021398:	e51b300c 	ldr	r3, [fp, #-12]
8002139c:	e5933000 	ldr	r3, [r3]
800213a0:	e59f2078 	ldr	r2, [pc, #120]	; 80021420 <_kmalloc+0xbc>
800213a4:	e1530002 	cmp	r3, r2
800213a8:	0a000003 	beq	800213bc <_kmalloc+0x58>
800213ac:	e51b0010 	ldr	r0, [fp, #-16]
800213b0:	ebffffaf 	bl	80021274 <get_blk>
800213b4:	e50b0008 	str	r0, [fp, #-8]
800213b8:	ea000013 	b	8002140c <_kmalloc+0xa8>
800213bc:	e51b3010 	ldr	r3, [fp, #-16]
800213c0:	e353000b 	cmp	r3, #11
800213c4:	ca000010 	bgt	8002140c <_kmalloc+0xa8>
800213c8:	e51b3010 	ldr	r3, [fp, #-16]
800213cc:	e2833001 	add	r3, r3, #1
800213d0:	e1a00003 	mov	r0, r3
800213d4:	ebffffe2 	bl	80021364 <_kmalloc>
800213d8:	e50b0008 	str	r0, [fp, #-8]
800213dc:	e51b3008 	ldr	r3, [fp, #-8]
800213e0:	e3530000 	cmp	r3, #0
800213e4:	0a000008 	beq	8002140c <_kmalloc+0xa8>
800213e8:	e3a02001 	mov	r2, #1
800213ec:	e51b3010 	ldr	r3, [fp, #-16]
800213f0:	e1a03312 	lsl	r3, r2, r3
800213f4:	e1a02003 	mov	r2, r3
800213f8:	e51b3008 	ldr	r3, [fp, #-8]
800213fc:	e0833002 	add	r3, r3, r2
80021400:	e51b1010 	ldr	r1, [fp, #-16]
80021404:	e1a00003 	mov	r0, r3
80021408:	eb00001e 	bl	80021488 <_kfree>
8002140c:	e51b3008 	ldr	r3, [fp, #-8]
80021410:	e1a00003 	mov	r0, r3
80021414:	e24bd004 	sub	sp, fp, #4
80021418:	e8bd8800 	pop	{fp, pc}
8002141c:	800ab818 	.word	0x800ab818
80021420:	0000ffff 	.word	0x0000ffff

80021424 <kmalloc>:
80021424:	e92d4800 	push	{fp, lr}
80021428:	e28db004 	add	fp, sp, #4
8002142c:	e24dd010 	sub	sp, sp, #16
80021430:	e50b0010 	str	r0, [fp, #-16]
80021434:	e51b3010 	ldr	r3, [fp, #-16]
80021438:	e353000c 	cmp	r3, #12
8002143c:	ca000002 	bgt	8002144c <kmalloc+0x28>
80021440:	e51b3010 	ldr	r3, [fp, #-16]
80021444:	e3530005 	cmp	r3, #5
80021448:	ca000001 	bgt	80021454 <kmalloc+0x30>
8002144c:	e59f002c 	ldr	r0, [pc, #44]	; 80021480 <kmalloc+0x5c>
80021450:	eb0001ad 	bl	80021b0c <panic>
80021454:	e59f0028 	ldr	r0, [pc, #40]	; 80021484 <kmalloc+0x60>
80021458:	eb00126a 	bl	80025e08 <acquire>
8002145c:	e51b0010 	ldr	r0, [fp, #-16]
80021460:	ebffffbf 	bl	80021364 <_kmalloc>
80021464:	e50b0008 	str	r0, [fp, #-8]
80021468:	e59f0014 	ldr	r0, [pc, #20]	; 80021484 <kmalloc+0x60>
8002146c:	eb001270 	bl	80025e34 <release>
80021470:	e51b3008 	ldr	r3, [fp, #-8]
80021474:	e1a00003 	mov	r0, r3
80021478:	e24bd004 	sub	sp, fp, #4
8002147c:	e8bd8800 	pop	{fp, pc}
80021480:	80029110 	.word	0x80029110
80021484:	800ab818 	.word	0x800ab818

80021488 <_kfree>:
80021488:	e92d4800 	push	{fp, lr}
8002148c:	e28db004 	add	fp, sp, #4
80021490:	e24dd018 	sub	sp, sp, #24
80021494:	e50b0018 	str	r0, [fp, #-24]	; 0xffffffe8
80021498:	e50b101c 	str	r1, [fp, #-28]	; 0xffffffe4
8002149c:	e51b1018 	ldr	r1, [fp, #-24]	; 0xffffffe8
800214a0:	e51b001c 	ldr	r0, [fp, #-28]	; 0xffffffe4
800214a4:	ebfffe21 	bl	80020d30 <mem2blkid>
800214a8:	e50b0008 	str	r0, [fp, #-8]
800214ac:	e51b3008 	ldr	r3, [fp, #-8]
800214b0:	e1a032c3 	asr	r3, r3, #5
800214b4:	e1a01003 	mov	r1, r3
800214b8:	e51b001c 	ldr	r0, [fp, #-28]	; 0xffffffe4
800214bc:	ebfffdf4 	bl	80020c94 <get_mark>
800214c0:	e50b000c 	str	r0, [fp, #-12]
800214c4:	e51b300c 	ldr	r3, [fp, #-12]
800214c8:	e5933004 	ldr	r3, [r3, #4]
800214cc:	e51b1008 	ldr	r1, [fp, #-8]
800214d0:	e1a00003 	mov	r0, r3
800214d4:	ebfffe25 	bl	80020d70 <available>
800214d8:	e1a03000 	mov	r3, r0
800214dc:	e3530000 	cmp	r3, #0
800214e0:	0a000001 	beq	800214ec <_kfree+0x64>
800214e4:	e59f0090 	ldr	r0, [pc, #144]	; 8002157c <_kfree+0xf4>
800214e8:	eb000187 	bl	80021b0c <panic>
800214ec:	e51b3008 	ldr	r3, [fp, #-8]
800214f0:	e2233001 	eor	r3, r3, #1
800214f4:	e50b3010 	str	r3, [fp, #-16]
800214f8:	e51b300c 	ldr	r3, [fp, #-12]
800214fc:	e5933004 	ldr	r3, [r3, #4]
80021500:	e51b1010 	ldr	r1, [fp, #-16]
80021504:	e1a00003 	mov	r0, r3
80021508:	ebfffe18 	bl	80020d70 <available>
8002150c:	e1a03000 	mov	r3, r0
80021510:	e3530000 	cmp	r3, #0
80021514:	0a000002 	beq	80021524 <_kfree+0x9c>
80021518:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
8002151c:	e353000c 	cmp	r3, #12
80021520:	1a000003 	bne	80021534 <_kfree+0xac>
80021524:	e51b1008 	ldr	r1, [fp, #-8]
80021528:	e51b001c 	ldr	r0, [fp, #-28]	; 0xffffffe4
8002152c:	ebfffefb 	bl	80021120 <mark_blk>
80021530:	ea00000e 	b	80021570 <_kfree+0xe8>
80021534:	e51b1010 	ldr	r1, [fp, #-16]
80021538:	e51b001c 	ldr	r0, [fp, #-28]	; 0xffffffe4
8002153c:	ebfffe8e 	bl	80020f7c <unmark_blk>
80021540:	e51b3008 	ldr	r3, [fp, #-8]
80021544:	e3c33001 	bic	r3, r3, #1
80021548:	e1a01003 	mov	r1, r3
8002154c:	e51b001c 	ldr	r0, [fp, #-28]	; 0xffffffe4
80021550:	ebfffde6 	bl	80020cf0 <blkid2mem>
80021554:	e1a02000 	mov	r2, r0
80021558:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
8002155c:	e2833001 	add	r3, r3, #1
80021560:	e1a01003 	mov	r1, r3
80021564:	e1a00002 	mov	r0, r2
80021568:	ebffffc6 	bl	80021488 <_kfree>
8002156c:	e1a00000 	nop			; (mov r0, r0)
80021570:	e1a00000 	nop			; (mov r0, r0)
80021574:	e24bd004 	sub	sp, fp, #4
80021578:	e8bd8800 	pop	{fp, pc}
8002157c:	80029130 	.word	0x80029130

80021580 <kfree>:
80021580:	e92d4800 	push	{fp, lr}
80021584:	e28db004 	add	fp, sp, #4
80021588:	e24dd008 	sub	sp, sp, #8
8002158c:	e50b0008 	str	r0, [fp, #-8]
80021590:	e50b100c 	str	r1, [fp, #-12]
80021594:	e51b300c 	ldr	r3, [fp, #-12]
80021598:	e353000c 	cmp	r3, #12
8002159c:	ca00000b 	bgt	800215d0 <kfree+0x50>
800215a0:	e51b300c 	ldr	r3, [fp, #-12]
800215a4:	e3530005 	cmp	r3, #5
800215a8:	da000008 	ble	800215d0 <kfree+0x50>
800215ac:	e3a02001 	mov	r2, #1
800215b0:	e51b300c 	ldr	r3, [fp, #-12]
800215b4:	e1a03312 	lsl	r3, r2, r3
800215b8:	e2433001 	sub	r3, r3, #1
800215bc:	e1a02003 	mov	r2, r3
800215c0:	e51b3008 	ldr	r3, [fp, #-8]
800215c4:	e0033002 	and	r3, r3, r2
800215c8:	e3530000 	cmp	r3, #0
800215cc:	0a000001 	beq	800215d8 <kfree+0x58>
800215d0:	e59f0028 	ldr	r0, [pc, #40]	; 80021600 <kfree+0x80>
800215d4:	eb00014c 	bl	80021b0c <panic>
800215d8:	e59f0024 	ldr	r0, [pc, #36]	; 80021604 <kfree+0x84>
800215dc:	eb001209 	bl	80025e08 <acquire>
800215e0:	e51b100c 	ldr	r1, [fp, #-12]
800215e4:	e51b0008 	ldr	r0, [fp, #-8]
800215e8:	ebffffa6 	bl	80021488 <_kfree>
800215ec:	e59f0010 	ldr	r0, [pc, #16]	; 80021604 <kfree+0x84>
800215f0:	eb00120f 	bl	80025e34 <release>
800215f4:	e1a00000 	nop			; (mov r0, r0)
800215f8:	e24bd004 	sub	sp, fp, #4
800215fc:	e8bd8800 	pop	{fp, pc}
80021600:	80029144 	.word	0x80029144
80021604:	800ab818 	.word	0x800ab818

80021608 <free_page>:
80021608:	e92d4800 	push	{fp, lr}
8002160c:	e28db004 	add	fp, sp, #4
80021610:	e24dd008 	sub	sp, sp, #8
80021614:	e50b0008 	str	r0, [fp, #-8]
80021618:	e3a0100c 	mov	r1, #12
8002161c:	e51b0008 	ldr	r0, [fp, #-8]
80021620:	ebffffd6 	bl	80021580 <kfree>
80021624:	e1a00000 	nop			; (mov r0, r0)
80021628:	e24bd004 	sub	sp, fp, #4
8002162c:	e8bd8800 	pop	{fp, pc}

80021630 <alloc_page>:
80021630:	e92d4800 	push	{fp, lr}
80021634:	e28db004 	add	fp, sp, #4
80021638:	e3a0000c 	mov	r0, #12
8002163c:	ebffff78 	bl	80021424 <kmalloc>
80021640:	e1a03000 	mov	r3, r0
80021644:	e1a00003 	mov	r0, r3
80021648:	e8bd8800 	pop	{fp, pc}

8002164c <get_order>:
8002164c:	e92d4800 	push	{fp, lr}
80021650:	e28db004 	add	fp, sp, #4
80021654:	e24dd010 	sub	sp, sp, #16
80021658:	e50b0010 	str	r0, [fp, #-16]
8002165c:	e51b3010 	ldr	r3, [fp, #-16]
80021660:	e2433001 	sub	r3, r3, #1
80021664:	e50b3010 	str	r3, [fp, #-16]
80021668:	e51b3010 	ldr	r3, [fp, #-16]
8002166c:	e1a030a3 	lsr	r3, r3, #1
80021670:	e51b2010 	ldr	r2, [fp, #-16]
80021674:	e1823003 	orr	r3, r2, r3
80021678:	e50b3010 	str	r3, [fp, #-16]
8002167c:	e51b3010 	ldr	r3, [fp, #-16]
80021680:	e1a03123 	lsr	r3, r3, #2
80021684:	e51b2010 	ldr	r2, [fp, #-16]
80021688:	e1823003 	orr	r3, r2, r3
8002168c:	e50b3010 	str	r3, [fp, #-16]
80021690:	e51b3010 	ldr	r3, [fp, #-16]
80021694:	e1a03223 	lsr	r3, r3, #4
80021698:	e51b2010 	ldr	r2, [fp, #-16]
8002169c:	e1823003 	orr	r3, r2, r3
800216a0:	e50b3010 	str	r3, [fp, #-16]
800216a4:	e51b3010 	ldr	r3, [fp, #-16]
800216a8:	e1a03423 	lsr	r3, r3, #8
800216ac:	e51b2010 	ldr	r2, [fp, #-16]
800216b0:	e1823003 	orr	r3, r2, r3
800216b4:	e50b3010 	str	r3, [fp, #-16]
800216b8:	e51b3010 	ldr	r3, [fp, #-16]
800216bc:	e1a03823 	lsr	r3, r3, #16
800216c0:	e51b2010 	ldr	r2, [fp, #-16]
800216c4:	e1823003 	orr	r3, r2, r3
800216c8:	e50b3010 	str	r3, [fp, #-16]
800216cc:	e51b3010 	ldr	r3, [fp, #-16]
800216d0:	e2833001 	add	r3, r3, #1
800216d4:	e50b3010 	str	r3, [fp, #-16]
800216d8:	e3a03000 	mov	r3, #0
800216dc:	e50b3008 	str	r3, [fp, #-8]
800216e0:	ea00000a 	b	80021710 <get_order+0xc4>
800216e4:	e3a02001 	mov	r2, #1
800216e8:	e51b3008 	ldr	r3, [fp, #-8]
800216ec:	e1a03312 	lsl	r3, r2, r3
800216f0:	e1a02003 	mov	r2, r3
800216f4:	e51b3010 	ldr	r3, [fp, #-16]
800216f8:	e0033002 	and	r3, r3, r2
800216fc:	e3530000 	cmp	r3, #0
80021700:	1a000006 	bne	80021720 <get_order+0xd4>
80021704:	e51b3008 	ldr	r3, [fp, #-8]
80021708:	e2833001 	add	r3, r3, #1
8002170c:	e50b3008 	str	r3, [fp, #-8]
80021710:	e51b3008 	ldr	r3, [fp, #-8]
80021714:	e353001f 	cmp	r3, #31
80021718:	9afffff1 	bls	800216e4 <get_order+0x98>
8002171c:	ea000000 	b	80021724 <get_order+0xd8>
80021720:	e1a00000 	nop			; (mov r0, r0)
80021724:	e51b3008 	ldr	r3, [fp, #-8]
80021728:	e3530005 	cmp	r3, #5
8002172c:	8a000002 	bhi	8002173c <get_order+0xf0>
80021730:	e3a03006 	mov	r3, #6
80021734:	e50b3008 	str	r3, [fp, #-8]
80021738:	ea000004 	b	80021750 <get_order+0x104>
8002173c:	e51b3008 	ldr	r3, [fp, #-8]
80021740:	e353000c 	cmp	r3, #12
80021744:	9a000001 	bls	80021750 <get_order+0x104>
80021748:	e59f0010 	ldr	r0, [pc, #16]	; 80021760 <get_order+0x114>
8002174c:	eb0000ee 	bl	80021b0c <panic>
80021750:	e51b3008 	ldr	r3, [fp, #-8]
80021754:	e1a00003 	mov	r0, r3
80021758:	e24bd004 	sub	sp, fp, #4
8002175c:	e8bd8800 	pop	{fp, pc}
80021760:	80029174 	.word	0x80029174

80021764 <printint>:
80021764:	e92d4800 	push	{fp, lr}
80021768:	e28db004 	add	fp, sp, #4
8002176c:	e24dd028 	sub	sp, sp, #40	; 0x28
80021770:	e50b0020 	str	r0, [fp, #-32]	; 0xffffffe0
80021774:	e50b1024 	str	r1, [fp, #-36]	; 0xffffffdc
80021778:	e50b2028 	str	r2, [fp, #-40]	; 0xffffffd8
8002177c:	e51b3028 	ldr	r3, [fp, #-40]	; 0xffffffd8
80021780:	e3530000 	cmp	r3, #0
80021784:	0a00000a 	beq	800217b4 <printint+0x50>
80021788:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
8002178c:	e1a03fa3 	lsr	r3, r3, #31
80021790:	e6ef3073 	uxtb	r3, r3
80021794:	e50b3028 	str	r3, [fp, #-40]	; 0xffffffd8
80021798:	e51b3028 	ldr	r3, [fp, #-40]	; 0xffffffd8
8002179c:	e3530000 	cmp	r3, #0
800217a0:	0a000003 	beq	800217b4 <printint+0x50>
800217a4:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
800217a8:	e2633000 	rsb	r3, r3, #0
800217ac:	e50b300c 	str	r3, [fp, #-12]
800217b0:	ea000001 	b	800217bc <printint+0x58>
800217b4:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
800217b8:	e50b300c 	str	r3, [fp, #-12]
800217bc:	e3a03000 	mov	r3, #0
800217c0:	e50b3008 	str	r3, [fp, #-8]
800217c4:	e51b2024 	ldr	r2, [fp, #-36]	; 0xffffffdc
800217c8:	e51b300c 	ldr	r3, [fp, #-12]
800217cc:	e1a01002 	mov	r1, r2
800217d0:	e1a00003 	mov	r0, r3
800217d4:	eb001dc3 	bl	80028ee8 <__aeabi_uidivmod>
800217d8:	e1a03001 	mov	r3, r1
800217dc:	e1a01003 	mov	r1, r3
800217e0:	e51b3008 	ldr	r3, [fp, #-8]
800217e4:	e2832001 	add	r2, r3, #1
800217e8:	e50b2008 	str	r2, [fp, #-8]
800217ec:	e59f20a0 	ldr	r2, [pc, #160]	; 80021894 <printint+0x130>
800217f0:	e7d22001 	ldrb	r2, [r2, r1]
800217f4:	e2433004 	sub	r3, r3, #4
800217f8:	e083300b 	add	r3, r3, fp
800217fc:	e5432018 	strb	r2, [r3, #-24]	; 0xffffffe8
80021800:	e51b3024 	ldr	r3, [fp, #-36]	; 0xffffffdc
80021804:	e1a01003 	mov	r1, r3
80021808:	e51b000c 	ldr	r0, [fp, #-12]
8002180c:	eb001d78 	bl	80028df4 <__udivsi3>
80021810:	e1a03000 	mov	r3, r0
80021814:	e50b300c 	str	r3, [fp, #-12]
80021818:	e51b300c 	ldr	r3, [fp, #-12]
8002181c:	e3530000 	cmp	r3, #0
80021820:	1affffe7 	bne	800217c4 <printint+0x60>
80021824:	e51b3028 	ldr	r3, [fp, #-40]	; 0xffffffd8
80021828:	e3530000 	cmp	r3, #0
8002182c:	0a00000e 	beq	8002186c <printint+0x108>
80021830:	e51b3008 	ldr	r3, [fp, #-8]
80021834:	e2832001 	add	r2, r3, #1
80021838:	e50b2008 	str	r2, [fp, #-8]
8002183c:	e2433004 	sub	r3, r3, #4
80021840:	e083300b 	add	r3, r3, fp
80021844:	e3a0202d 	mov	r2, #45	; 0x2d
80021848:	e5432018 	strb	r2, [r3, #-24]	; 0xffffffe8
8002184c:	ea000006 	b	8002186c <printint+0x108>
80021850:	e24b201c 	sub	r2, fp, #28
80021854:	e51b3008 	ldr	r3, [fp, #-8]
80021858:	e0823003 	add	r3, r2, r3
8002185c:	e5d33000 	ldrb	r3, [r3]
80021860:	e3a01000 	mov	r1, #0
80021864:	e1a00003 	mov	r0, r3
80021868:	eb0000bf 	bl	80021b6c <consputc>
8002186c:	e51b3008 	ldr	r3, [fp, #-8]
80021870:	e2433001 	sub	r3, r3, #1
80021874:	e50b3008 	str	r3, [fp, #-8]
80021878:	e51b3008 	ldr	r3, [fp, #-8]
8002187c:	e3530000 	cmp	r3, #0
80021880:	aafffff2 	bge	80021850 <printint+0xec>
80021884:	e1a00000 	nop			; (mov r0, r0)
80021888:	e1a00000 	nop			; (mov r0, r0)
8002188c:	e24bd004 	sub	sp, fp, #4
80021890:	e8bd8800 	pop	{fp, pc}
80021894:	8002a000 	.word	0x8002a000

80021898 <cprintf>:
80021898:	e92d000f 	push	{r0, r1, r2, r3}
8002189c:	e92d4800 	push	{fp, lr}
800218a0:	e28db004 	add	fp, sp, #4
800218a4:	e24dd018 	sub	sp, sp, #24
800218a8:	e59f3250 	ldr	r3, [pc, #592]	; 80021b00 <cprintf+0x268>
800218ac:	e5933034 	ldr	r3, [r3, #52]	; 0x34
800218b0:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
800218b4:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
800218b8:	e3530000 	cmp	r3, #0
800218bc:	0a000001 	beq	800218c8 <cprintf+0x30>
800218c0:	e59f0238 	ldr	r0, [pc, #568]	; 80021b00 <cprintf+0x268>
800218c4:	eb00114f 	bl	80025e08 <acquire>
800218c8:	e59b3004 	ldr	r3, [fp, #4]
800218cc:	e3530000 	cmp	r3, #0
800218d0:	1a000001 	bne	800218dc <cprintf+0x44>
800218d4:	e59f0228 	ldr	r0, [pc, #552]	; 80021b04 <cprintf+0x26c>
800218d8:	eb00008b 	bl	80021b0c <panic>
800218dc:	e28b3008 	add	r3, fp, #8
800218e0:	e50b300c 	str	r3, [fp, #-12]
800218e4:	e3a03000 	mov	r3, #0
800218e8:	e50b3008 	str	r3, [fp, #-8]
800218ec:	ea00006f 	b	80021ab0 <cprintf+0x218>
800218f0:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
800218f4:	e3530025 	cmp	r3, #37	; 0x25
800218f8:	0a000003 	beq	8002190c <cprintf+0x74>
800218fc:	e3a01000 	mov	r1, #0
80021900:	e51b0018 	ldr	r0, [fp, #-24]	; 0xffffffe8
80021904:	eb000098 	bl	80021b6c <consputc>
80021908:	ea000065 	b	80021aa4 <cprintf+0x20c>
8002190c:	e59b2004 	ldr	r2, [fp, #4]
80021910:	e51b3008 	ldr	r3, [fp, #-8]
80021914:	e2833001 	add	r3, r3, #1
80021918:	e50b3008 	str	r3, [fp, #-8]
8002191c:	e51b3008 	ldr	r3, [fp, #-8]
80021920:	e0823003 	add	r3, r2, r3
80021924:	e5d33000 	ldrb	r3, [r3]
80021928:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
8002192c:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
80021930:	e3530000 	cmp	r3, #0
80021934:	0a000066 	beq	80021ad4 <cprintf+0x23c>
80021938:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
8002193c:	e3530025 	cmp	r3, #37	; 0x25
80021940:	0a00004c 	beq	80021a78 <cprintf+0x1e0>
80021944:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
80021948:	e3530025 	cmp	r3, #37	; 0x25
8002194c:	ba00004d 	blt	80021a88 <cprintf+0x1f0>
80021950:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
80021954:	e3530078 	cmp	r3, #120	; 0x78
80021958:	ca00004a 	bgt	80021a88 <cprintf+0x1f0>
8002195c:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
80021960:	e3530064 	cmp	r3, #100	; 0x64
80021964:	ba000047 	blt	80021a88 <cprintf+0x1f0>
80021968:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
8002196c:	e2433064 	sub	r3, r3, #100	; 0x64
80021970:	e3530014 	cmp	r3, #20
80021974:	979ff103 	ldrls	pc, [pc, r3, lsl #2]
80021978:	ea000042 	b	80021a88 <cprintf+0x1f0>
8002197c:	800219d0 	.word	0x800219d0
80021980:	80021a88 	.word	0x80021a88
80021984:	80021a88 	.word	0x80021a88
80021988:	80021a88 	.word	0x80021a88
8002198c:	80021a88 	.word	0x80021a88
80021990:	80021a88 	.word	0x80021a88
80021994:	80021a88 	.word	0x80021a88
80021998:	80021a88 	.word	0x80021a88
8002199c:	80021a88 	.word	0x80021a88
800219a0:	80021a88 	.word	0x80021a88
800219a4:	80021a88 	.word	0x80021a88
800219a8:	80021a88 	.word	0x80021a88
800219ac:	800219f4 	.word	0x800219f4
800219b0:	80021a88 	.word	0x80021a88
800219b4:	80021a88 	.word	0x80021a88
800219b8:	80021a18 	.word	0x80021a18
800219bc:	80021a88 	.word	0x80021a88
800219c0:	80021a88 	.word	0x80021a88
800219c4:	80021a88 	.word	0x80021a88
800219c8:	80021a88 	.word	0x80021a88
800219cc:	800219f4 	.word	0x800219f4
800219d0:	e51b300c 	ldr	r3, [fp, #-12]
800219d4:	e2832004 	add	r2, r3, #4
800219d8:	e50b200c 	str	r2, [fp, #-12]
800219dc:	e5933000 	ldr	r3, [r3]
800219e0:	e3a02001 	mov	r2, #1
800219e4:	e3a0100a 	mov	r1, #10
800219e8:	e1a00003 	mov	r0, r3
800219ec:	ebffff5c 	bl	80021764 <printint>
800219f0:	ea00002b 	b	80021aa4 <cprintf+0x20c>
800219f4:	e51b300c 	ldr	r3, [fp, #-12]
800219f8:	e2832004 	add	r2, r3, #4
800219fc:	e50b200c 	str	r2, [fp, #-12]
80021a00:	e5933000 	ldr	r3, [r3]
80021a04:	e3a02000 	mov	r2, #0
80021a08:	e3a01010 	mov	r1, #16
80021a0c:	e1a00003 	mov	r0, r3
80021a10:	ebffff53 	bl	80021764 <printint>
80021a14:	ea000022 	b	80021aa4 <cprintf+0x20c>
80021a18:	e51b300c 	ldr	r3, [fp, #-12]
80021a1c:	e2832004 	add	r2, r3, #4
80021a20:	e50b200c 	str	r2, [fp, #-12]
80021a24:	e5933000 	ldr	r3, [r3]
80021a28:	e50b3010 	str	r3, [fp, #-16]
80021a2c:	e51b3010 	ldr	r3, [fp, #-16]
80021a30:	e3530000 	cmp	r3, #0
80021a34:	1a00000a 	bne	80021a64 <cprintf+0x1cc>
80021a38:	e59f30c8 	ldr	r3, [pc, #200]	; 80021b08 <cprintf+0x270>
80021a3c:	e50b3010 	str	r3, [fp, #-16]
80021a40:	ea000007 	b	80021a64 <cprintf+0x1cc>
80021a44:	e51b3010 	ldr	r3, [fp, #-16]
80021a48:	e5d33000 	ldrb	r3, [r3]
80021a4c:	e3a01000 	mov	r1, #0
80021a50:	e1a00003 	mov	r0, r3
80021a54:	eb000044 	bl	80021b6c <consputc>
80021a58:	e51b3010 	ldr	r3, [fp, #-16]
80021a5c:	e2833001 	add	r3, r3, #1
80021a60:	e50b3010 	str	r3, [fp, #-16]
80021a64:	e51b3010 	ldr	r3, [fp, #-16]
80021a68:	e5d33000 	ldrb	r3, [r3]
80021a6c:	e3530000 	cmp	r3, #0
80021a70:	1afffff3 	bne	80021a44 <cprintf+0x1ac>
80021a74:	ea00000a 	b	80021aa4 <cprintf+0x20c>
80021a78:	e3a01000 	mov	r1, #0
80021a7c:	e3a00025 	mov	r0, #37	; 0x25
80021a80:	eb000039 	bl	80021b6c <consputc>
80021a84:	ea000006 	b	80021aa4 <cprintf+0x20c>
80021a88:	e3a01000 	mov	r1, #0
80021a8c:	e3a00025 	mov	r0, #37	; 0x25
80021a90:	eb000035 	bl	80021b6c <consputc>
80021a94:	e3a01000 	mov	r1, #0
80021a98:	e51b0018 	ldr	r0, [fp, #-24]	; 0xffffffe8
80021a9c:	eb000032 	bl	80021b6c <consputc>
80021aa0:	e1a00000 	nop			; (mov r0, r0)
80021aa4:	e51b3008 	ldr	r3, [fp, #-8]
80021aa8:	e2833001 	add	r3, r3, #1
80021aac:	e50b3008 	str	r3, [fp, #-8]
80021ab0:	e59b2004 	ldr	r2, [fp, #4]
80021ab4:	e51b3008 	ldr	r3, [fp, #-8]
80021ab8:	e0823003 	add	r3, r2, r3
80021abc:	e5d33000 	ldrb	r3, [r3]
80021ac0:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
80021ac4:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
80021ac8:	e3530000 	cmp	r3, #0
80021acc:	1affff87 	bne	800218f0 <cprintf+0x58>
80021ad0:	ea000000 	b	80021ad8 <cprintf+0x240>
80021ad4:	e1a00000 	nop			; (mov r0, r0)
80021ad8:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
80021adc:	e3530000 	cmp	r3, #0
80021ae0:	0a000001 	beq	80021aec <cprintf+0x254>
80021ae4:	e59f0014 	ldr	r0, [pc, #20]	; 80021b00 <cprintf+0x268>
80021ae8:	eb0010d1 	bl	80025e34 <release>
80021aec:	e1a00000 	nop			; (mov r0, r0)
80021af0:	e24bd004 	sub	sp, fp, #4
80021af4:	e8bd4800 	pop	{fp, lr}
80021af8:	e28dd010 	add	sp, sp, #16
80021afc:	e12fff1e 	bx	lr
80021b00:	800ab894 	.word	0x800ab894
80021b04:	80029184 	.word	0x80029184
80021b08:	80029190 	.word	0x80029190

80021b0c <panic>:
80021b0c:	e92d4800 	push	{fp, lr}
80021b10:	e28db004 	add	fp, sp, #4
80021b14:	e24dd008 	sub	sp, sp, #8
80021b18:	e50b0008 	str	r0, [fp, #-8]
80021b1c:	ebfffa85 	bl	80020538 <cli>
80021b20:	e59f3034 	ldr	r3, [pc, #52]	; 80021b5c <panic+0x50>
80021b24:	e3a02000 	mov	r2, #0
80021b28:	e5832034 	str	r2, [r3, #52]	; 0x34
80021b2c:	e59f302c 	ldr	r3, [pc, #44]	; 80021b60 <panic+0x54>
80021b30:	e5933000 	ldr	r3, [r3]
80021b34:	e5d33000 	ldrb	r3, [r3]
80021b38:	e1a01003 	mov	r1, r3
80021b3c:	e59f0020 	ldr	r0, [pc, #32]	; 80021b64 <panic+0x58>
80021b40:	ebffff54 	bl	80021898 <cprintf>
80021b44:	e51b0008 	ldr	r0, [fp, #-8]
80021b48:	ebfffb2d 	bl	80020804 <show_callstk>
80021b4c:	e59f3014 	ldr	r3, [pc, #20]	; 80021b68 <panic+0x5c>
80021b50:	e3a02001 	mov	r2, #1
80021b54:	e5832000 	str	r2, [r3]
80021b58:	eafffffe 	b	80021b58 <panic+0x4c>
80021b5c:	800ab894 	.word	0x800ab894
80021b60:	800ad818 	.word	0x800ad818
80021b64:	80029198 	.word	0x80029198
80021b68:	800ab890 	.word	0x800ab890

80021b6c <consputc>:
80021b6c:	e92d4800 	push	{fp, lr}
80021b70:	e28db004 	add	fp, sp, #4
80021b74:	e24dd010 	sub	sp, sp, #16
80021b78:	e50b0010 	str	r0, [fp, #-16]
80021b7c:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
80021b80:	e59f315c 	ldr	r3, [pc, #348]	; 80021ce4 <consputc+0x178>
80021b84:	e5933000 	ldr	r3, [r3]
80021b88:	e3530000 	cmp	r3, #0
80021b8c:	0a000001 	beq	80021b98 <consputc+0x2c>
80021b90:	ebfffa68 	bl	80020538 <cli>
80021b94:	eafffffe 	b	80021b94 <consputc+0x28>
80021b98:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
80021b9c:	e3530001 	cmp	r3, #1
80021ba0:	1a000040 	bne	80021ca8 <consputc+0x13c>
80021ba4:	e59f313c 	ldr	r3, [pc, #316]	; 80021ce8 <consputc+0x17c>
80021ba8:	e5933234 	ldr	r3, [r3, #564]	; 0x234
80021bac:	e50b3008 	str	r3, [fp, #-8]
80021bb0:	e3a03000 	mov	r3, #0
80021bb4:	e50b300c 	str	r3, [fp, #-12]
80021bb8:	ea000011 	b	80021c04 <consputc+0x98>
80021bbc:	e51b100c 	ldr	r1, [fp, #-12]
80021bc0:	e2813001 	add	r3, r1, #1
80021bc4:	e50b300c 	str	r3, [fp, #-12]
80021bc8:	e51b3008 	ldr	r3, [fp, #-8]
80021bcc:	e2832001 	add	r2, r3, #1
80021bd0:	e50b2008 	str	r2, [fp, #-8]
80021bd4:	e2732000 	rsbs	r2, r3, #0
80021bd8:	e1a03b83 	lsl	r3, r3, #23
80021bdc:	e1a03ba3 	lsr	r3, r3, #23
80021be0:	e1a02b82 	lsl	r2, r2, #23
80021be4:	e1a02ba2 	lsr	r2, r2, #23
80021be8:	52623000 	rsbpl	r3, r2, #0
80021bec:	e59f20f8 	ldr	r2, [pc, #248]	; 80021cec <consputc+0x180>
80021bf0:	e7d21001 	ldrb	r1, [r2, r1]
80021bf4:	e59f20ec 	ldr	r2, [pc, #236]	; 80021ce8 <consputc+0x17c>
80021bf8:	e0823003 	add	r3, r2, r3
80021bfc:	e1a02001 	mov	r2, r1
80021c00:	e5c32034 	strb	r2, [r3, #52]	; 0x34
80021c04:	e59f30e4 	ldr	r3, [pc, #228]	; 80021cf0 <consputc+0x184>
80021c08:	e5933000 	ldr	r3, [r3]
80021c0c:	e51b200c 	ldr	r2, [fp, #-12]
80021c10:	e1520003 	cmp	r2, r3
80021c14:	aa000002 	bge	80021c24 <consputc+0xb8>
80021c18:	e51b300c 	ldr	r3, [fp, #-12]
80021c1c:	e3530c02 	cmp	r3, #512	; 0x200
80021c20:	baffffe5 	blt	80021bbc <consputc+0x50>
80021c24:	e51b3008 	ldr	r3, [fp, #-8]
80021c28:	e2832001 	add	r2, r3, #1
80021c2c:	e50b2008 	str	r2, [fp, #-8]
80021c30:	e2732000 	rsbs	r2, r3, #0
80021c34:	e1a03b83 	lsl	r3, r3, #23
80021c38:	e1a03ba3 	lsr	r3, r3, #23
80021c3c:	e1a02b82 	lsl	r2, r2, #23
80021c40:	e1a02ba2 	lsr	r2, r2, #23
80021c44:	52623000 	rsbpl	r3, r2, #0
80021c48:	e51b2010 	ldr	r2, [fp, #-16]
80021c4c:	e6ef1072 	uxtb	r1, r2
80021c50:	e59f2090 	ldr	r2, [pc, #144]	; 80021ce8 <consputc+0x17c>
80021c54:	e0823003 	add	r3, r2, r3
80021c58:	e1a02001 	mov	r2, r1
80021c5c:	e5c32034 	strb	r2, [r3, #52]	; 0x34
80021c60:	e51b3008 	ldr	r3, [fp, #-8]
80021c64:	e59f207c 	ldr	r2, [pc, #124]	; 80021ce8 <consputc+0x17c>
80021c68:	e5823238 	str	r3, [r2, #568]	; 0x238
80021c6c:	e51b3008 	ldr	r3, [fp, #-8]
80021c70:	e59f2070 	ldr	r2, [pc, #112]	; 80021ce8 <consputc+0x17c>
80021c74:	e582323c 	str	r3, [r2, #572]	; 0x23c
80021c78:	e51b300c 	ldr	r3, [fp, #-12]
80021c7c:	e2832001 	add	r2, r3, #1
80021c80:	e50b200c 	str	r2, [fp, #-12]
80021c84:	e51b2010 	ldr	r2, [fp, #-16]
80021c88:	e6ef1072 	uxtb	r1, r2
80021c8c:	e59f2058 	ldr	r2, [pc, #88]	; 80021cec <consputc+0x180>
80021c90:	e7c21003 	strb	r1, [r2, r3]
80021c94:	e59f3054 	ldr	r3, [pc, #84]	; 80021cf0 <consputc+0x184>
80021c98:	e5933000 	ldr	r3, [r3]
80021c9c:	e2833001 	add	r3, r3, #1
80021ca0:	e59f2048 	ldr	r2, [pc, #72]	; 80021cf0 <consputc+0x184>
80021ca4:	e5823000 	str	r3, [r2]
80021ca8:	e51b3010 	ldr	r3, [fp, #-16]
80021cac:	e3530c01 	cmp	r3, #256	; 0x100
80021cb0:	1a000006 	bne	80021cd0 <consputc+0x164>
80021cb4:	e3a00008 	mov	r0, #8
80021cb8:	eb001c0c 	bl	80028cf0 <uartputc>
80021cbc:	e3a00020 	mov	r0, #32
80021cc0:	eb001c0a 	bl	80028cf0 <uartputc>
80021cc4:	e3a00008 	mov	r0, #8
80021cc8:	eb001c08 	bl	80028cf0 <uartputc>
80021ccc:	ea000001 	b	80021cd8 <consputc+0x16c>
80021cd0:	e51b0010 	ldr	r0, [fp, #-16]
80021cd4:	eb001c05 	bl	80028cf0 <uartputc>
80021cd8:	e1a00000 	nop			; (mov r0, r0)
80021cdc:	e24bd004 	sub	sp, fp, #4
80021ce0:	e8bd8800 	pop	{fp, pc}
80021ce4:	800ab890 	.word	0x800ab890
80021ce8:	800ab8cc 	.word	0x800ab8cc
80021cec:	800abb0c 	.word	0x800abb0c
80021cf0:	800abd0c 	.word	0x800abd0c

80021cf4 <consoleintr>:
80021cf4:	e92d4800 	push	{fp, lr}
80021cf8:	e28db004 	add	fp, sp, #4
80021cfc:	e24dd010 	sub	sp, sp, #16
80021d00:	e50b0010 	str	r0, [fp, #-16]
80021d04:	e59f01b0 	ldr	r0, [pc, #432]	; 80021ebc <consoleintr+0x1c8>
80021d08:	eb00103e 	bl	80025e08 <acquire>
80021d0c:	ea00005f 	b	80021e90 <consoleintr+0x19c>
80021d10:	e51b3008 	ldr	r3, [fp, #-8]
80021d14:	e3530010 	cmp	r3, #16
80021d18:	0a000003 	beq	80021d2c <consoleintr+0x38>
80021d1c:	e51b3008 	ldr	r3, [fp, #-8]
80021d20:	e3530015 	cmp	r3, #21
80021d24:	0a00000a 	beq	80021d54 <consoleintr+0x60>
80021d28:	ea00001a 	b	80021d98 <consoleintr+0xa4>
80021d2c:	eb000fa0 	bl	80025bb4 <procdump>
80021d30:	ea000056 	b	80021e90 <consoleintr+0x19c>
80021d34:	e59f3180 	ldr	r3, [pc, #384]	; 80021ebc <consoleintr+0x1c8>
80021d38:	e593323c 	ldr	r3, [r3, #572]	; 0x23c
80021d3c:	e2433001 	sub	r3, r3, #1
80021d40:	e59f2174 	ldr	r2, [pc, #372]	; 80021ebc <consoleintr+0x1c8>
80021d44:	e582323c 	str	r3, [r2, #572]	; 0x23c
80021d48:	e3a01000 	mov	r1, #0
80021d4c:	e3a00c01 	mov	r0, #256	; 0x100
80021d50:	ebffff85 	bl	80021b6c <consputc>
80021d54:	e59f3160 	ldr	r3, [pc, #352]	; 80021ebc <consoleintr+0x1c8>
80021d58:	e593223c 	ldr	r2, [r3, #572]	; 0x23c
80021d5c:	e59f3158 	ldr	r3, [pc, #344]	; 80021ebc <consoleintr+0x1c8>
80021d60:	e5933238 	ldr	r3, [r3, #568]	; 0x238
80021d64:	e1520003 	cmp	r2, r3
80021d68:	0a000048 	beq	80021e90 <consoleintr+0x19c>
80021d6c:	e59f3148 	ldr	r3, [pc, #328]	; 80021ebc <consoleintr+0x1c8>
80021d70:	e593323c 	ldr	r3, [r3, #572]	; 0x23c
80021d74:	e2433001 	sub	r3, r3, #1
80021d78:	e1a03b83 	lsl	r3, r3, #23
80021d7c:	e1a03ba3 	lsr	r3, r3, #23
80021d80:	e59f2134 	ldr	r2, [pc, #308]	; 80021ebc <consoleintr+0x1c8>
80021d84:	e0823003 	add	r3, r2, r3
80021d88:	e5d33034 	ldrb	r3, [r3, #52]	; 0x34
80021d8c:	e353000a 	cmp	r3, #10
80021d90:	1affffe7 	bne	80021d34 <consoleintr+0x40>
80021d94:	ea00003d 	b	80021e90 <consoleintr+0x19c>
80021d98:	e51b3008 	ldr	r3, [fp, #-8]
80021d9c:	e3530000 	cmp	r3, #0
80021da0:	0a000039 	beq	80021e8c <consoleintr+0x198>
80021da4:	e59f3110 	ldr	r3, [pc, #272]	; 80021ebc <consoleintr+0x1c8>
80021da8:	e593223c 	ldr	r2, [r3, #572]	; 0x23c
80021dac:	e59f3108 	ldr	r3, [pc, #264]	; 80021ebc <consoleintr+0x1c8>
80021db0:	e5933234 	ldr	r3, [r3, #564]	; 0x234
80021db4:	e0423003 	sub	r3, r2, r3
80021db8:	e3530c02 	cmp	r3, #512	; 0x200
80021dbc:	2a000032 	bcs	80021e8c <consoleintr+0x198>
80021dc0:	e51b3008 	ldr	r3, [fp, #-8]
80021dc4:	e353000d 	cmp	r3, #13
80021dc8:	0a000001 	beq	80021dd4 <consoleintr+0xe0>
80021dcc:	e51b3008 	ldr	r3, [fp, #-8]
80021dd0:	ea000000 	b	80021dd8 <consoleintr+0xe4>
80021dd4:	e3a0300a 	mov	r3, #10
80021dd8:	e50b3008 	str	r3, [fp, #-8]
80021ddc:	e59f30d8 	ldr	r3, [pc, #216]	; 80021ebc <consoleintr+0x1c8>
80021de0:	e593323c 	ldr	r3, [r3, #572]	; 0x23c
80021de4:	e2832001 	add	r2, r3, #1
80021de8:	e59f10cc 	ldr	r1, [pc, #204]	; 80021ebc <consoleintr+0x1c8>
80021dec:	e581223c 	str	r2, [r1, #572]	; 0x23c
80021df0:	e1a03b83 	lsl	r3, r3, #23
80021df4:	e1a03ba3 	lsr	r3, r3, #23
80021df8:	e51b2008 	ldr	r2, [fp, #-8]
80021dfc:	e6ef1072 	uxtb	r1, r2
80021e00:	e59f20b4 	ldr	r2, [pc, #180]	; 80021ebc <consoleintr+0x1c8>
80021e04:	e0823003 	add	r3, r2, r3
80021e08:	e1a02001 	mov	r2, r1
80021e0c:	e5c32034 	strb	r2, [r3, #52]	; 0x34
80021e10:	e51b3008 	ldr	r3, [fp, #-8]
80021e14:	e3530009 	cmp	r3, #9
80021e18:	0a000002 	beq	80021e28 <consoleintr+0x134>
80021e1c:	e3a01000 	mov	r1, #0
80021e20:	e51b0008 	ldr	r0, [fp, #-8]
80021e24:	ebffff50 	bl	80021b6c <consputc>
80021e28:	e51b3008 	ldr	r3, [fp, #-8]
80021e2c:	e353000a 	cmp	r3, #10
80021e30:	0a00000f 	beq	80021e74 <consoleintr+0x180>
80021e34:	e51b3008 	ldr	r3, [fp, #-8]
80021e38:	e3530009 	cmp	r3, #9
80021e3c:	0a00000c 	beq	80021e74 <consoleintr+0x180>
80021e40:	e51b3008 	ldr	r3, [fp, #-8]
80021e44:	e353007f 	cmp	r3, #127	; 0x7f
80021e48:	0a000009 	beq	80021e74 <consoleintr+0x180>
80021e4c:	e51b3008 	ldr	r3, [fp, #-8]
80021e50:	e3530004 	cmp	r3, #4
80021e54:	0a000006 	beq	80021e74 <consoleintr+0x180>
80021e58:	e59f305c 	ldr	r3, [pc, #92]	; 80021ebc <consoleintr+0x1c8>
80021e5c:	e593223c 	ldr	r2, [r3, #572]	; 0x23c
80021e60:	e59f3054 	ldr	r3, [pc, #84]	; 80021ebc <consoleintr+0x1c8>
80021e64:	e5933234 	ldr	r3, [r3, #564]	; 0x234
80021e68:	e2833c02 	add	r3, r3, #512	; 0x200
80021e6c:	e1520003 	cmp	r2, r3
80021e70:	1a000005 	bne	80021e8c <consoleintr+0x198>
80021e74:	e59f3040 	ldr	r3, [pc, #64]	; 80021ebc <consoleintr+0x1c8>
80021e78:	e593323c 	ldr	r3, [r3, #572]	; 0x23c
80021e7c:	e59f2038 	ldr	r2, [pc, #56]	; 80021ebc <consoleintr+0x1c8>
80021e80:	e5823238 	str	r3, [r2, #568]	; 0x238
80021e84:	e59f0034 	ldr	r0, [pc, #52]	; 80021ec0 <consoleintr+0x1cc>
80021e88:	eb000f0f 	bl	80025acc <wakeup>
80021e8c:	e1a00000 	nop			; (mov r0, r0)
80021e90:	e51b3010 	ldr	r3, [fp, #-16]
80021e94:	e12fff33 	blx	r3
80021e98:	e50b0008 	str	r0, [fp, #-8]
80021e9c:	e51b3008 	ldr	r3, [fp, #-8]
80021ea0:	e3530000 	cmp	r3, #0
80021ea4:	aaffff99 	bge	80021d10 <consoleintr+0x1c>
80021ea8:	e59f000c 	ldr	r0, [pc, #12]	; 80021ebc <consoleintr+0x1c8>
80021eac:	eb000fe0 	bl	80025e34 <release>
80021eb0:	e1a00000 	nop			; (mov r0, r0)
80021eb4:	e24bd004 	sub	sp, fp, #4
80021eb8:	e8bd8800 	pop	{fp, pc}
80021ebc:	800ab8cc 	.word	0x800ab8cc
80021ec0:	800abb00 	.word	0x800abb00

80021ec4 <consoleread>:
80021ec4:	e92d4800 	push	{fp, lr}
80021ec8:	e28db004 	add	fp, sp, #4
80021ecc:	e24dd018 	sub	sp, sp, #24
80021ed0:	e50b0010 	str	r0, [fp, #-16]
80021ed4:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
80021ed8:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
80021edc:	e51b0010 	ldr	r0, [fp, #-16]
80021ee0:	eb00053b 	bl	800233d4 <iunlock>
80021ee4:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
80021ee8:	e50b3008 	str	r3, [fp, #-8]
80021eec:	e59f0128 	ldr	r0, [pc, #296]	; 8002201c <consoleread+0x158>
80021ef0:	eb000fc4 	bl	80025e08 <acquire>
80021ef4:	ea000037 	b	80021fd8 <consoleread+0x114>
80021ef8:	e59f3120 	ldr	r3, [pc, #288]	; 80022020 <consoleread+0x15c>
80021efc:	e5933000 	ldr	r3, [r3]
80021f00:	e5933024 	ldr	r3, [r3, #36]	; 0x24
80021f04:	e3530000 	cmp	r3, #0
80021f08:	0a000005 	beq	80021f24 <consoleread+0x60>
80021f0c:	e59f0108 	ldr	r0, [pc, #264]	; 8002201c <consoleread+0x158>
80021f10:	eb000fc7 	bl	80025e34 <release>
80021f14:	e51b0010 	ldr	r0, [fp, #-16]
80021f18:	eb0004c9 	bl	80023244 <ilock>
80021f1c:	e3e03000 	mvn	r3, #0
80021f20:	ea00003a 	b	80022010 <consoleread+0x14c>
80021f24:	e59f10f0 	ldr	r1, [pc, #240]	; 8002201c <consoleread+0x158>
80021f28:	e59f00f4 	ldr	r0, [pc, #244]	; 80022024 <consoleread+0x160>
80021f2c:	eb000e91 	bl	80025978 <sleep>
80021f30:	e59f30e4 	ldr	r3, [pc, #228]	; 8002201c <consoleread+0x158>
80021f34:	e5932234 	ldr	r2, [r3, #564]	; 0x234
80021f38:	e59f30dc 	ldr	r3, [pc, #220]	; 8002201c <consoleread+0x158>
80021f3c:	e5933238 	ldr	r3, [r3, #568]	; 0x238
80021f40:	e1520003 	cmp	r2, r3
80021f44:	0affffeb 	beq	80021ef8 <consoleread+0x34>
80021f48:	e59f30cc 	ldr	r3, [pc, #204]	; 8002201c <consoleread+0x158>
80021f4c:	e5933234 	ldr	r3, [r3, #564]	; 0x234
80021f50:	e2832001 	add	r2, r3, #1
80021f54:	e59f10c0 	ldr	r1, [pc, #192]	; 8002201c <consoleread+0x158>
80021f58:	e5812234 	str	r2, [r1, #564]	; 0x234
80021f5c:	e1a03b83 	lsl	r3, r3, #23
80021f60:	e1a03ba3 	lsr	r3, r3, #23
80021f64:	e59f20b0 	ldr	r2, [pc, #176]	; 8002201c <consoleread+0x158>
80021f68:	e0823003 	add	r3, r2, r3
80021f6c:	e5d33034 	ldrb	r3, [r3, #52]	; 0x34
80021f70:	e50b300c 	str	r3, [fp, #-12]
80021f74:	e51b300c 	ldr	r3, [fp, #-12]
80021f78:	e3530004 	cmp	r3, #4
80021f7c:	1a000009 	bne	80021fa8 <consoleread+0xe4>
80021f80:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
80021f84:	e51b2008 	ldr	r2, [fp, #-8]
80021f88:	e1520003 	cmp	r2, r3
80021f8c:	9a000015 	bls	80021fe8 <consoleread+0x124>
80021f90:	e59f3084 	ldr	r3, [pc, #132]	; 8002201c <consoleread+0x158>
80021f94:	e5933234 	ldr	r3, [r3, #564]	; 0x234
80021f98:	e2433001 	sub	r3, r3, #1
80021f9c:	e59f2078 	ldr	r2, [pc, #120]	; 8002201c <consoleread+0x158>
80021fa0:	e5823234 	str	r3, [r2, #564]	; 0x234
80021fa4:	ea00000f 	b	80021fe8 <consoleread+0x124>
80021fa8:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
80021fac:	e2832001 	add	r2, r3, #1
80021fb0:	e50b2014 	str	r2, [fp, #-20]	; 0xffffffec
80021fb4:	e51b200c 	ldr	r2, [fp, #-12]
80021fb8:	e6ef2072 	uxtb	r2, r2
80021fbc:	e5c32000 	strb	r2, [r3]
80021fc0:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
80021fc4:	e2433001 	sub	r3, r3, #1
80021fc8:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
80021fcc:	e51b300c 	ldr	r3, [fp, #-12]
80021fd0:	e353000a 	cmp	r3, #10
80021fd4:	0a000005 	beq	80021ff0 <consoleread+0x12c>
80021fd8:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
80021fdc:	e3530000 	cmp	r3, #0
80021fe0:	caffffd2 	bgt	80021f30 <consoleread+0x6c>
80021fe4:	ea000002 	b	80021ff4 <consoleread+0x130>
80021fe8:	e1a00000 	nop			; (mov r0, r0)
80021fec:	ea000000 	b	80021ff4 <consoleread+0x130>
80021ff0:	e1a00000 	nop			; (mov r0, r0)
80021ff4:	e59f0020 	ldr	r0, [pc, #32]	; 8002201c <consoleread+0x158>
80021ff8:	eb000f8d 	bl	80025e34 <release>
80021ffc:	e51b0010 	ldr	r0, [fp, #-16]
80022000:	eb00048f 	bl	80023244 <ilock>
80022004:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
80022008:	e51b2008 	ldr	r2, [fp, #-8]
8002200c:	e0423003 	sub	r3, r2, r3
80022010:	e1a00003 	mov	r0, r3
80022014:	e24bd004 	sub	sp, fp, #4
80022018:	e8bd8800 	pop	{fp, pc}
8002201c:	800ab8cc 	.word	0x800ab8cc
80022020:	800af85c 	.word	0x800af85c
80022024:	800abb00 	.word	0x800abb00

80022028 <consolewrite>:
80022028:	e92d4800 	push	{fp, lr}
8002202c:	e28db004 	add	fp, sp, #4
80022030:	e24dd018 	sub	sp, sp, #24
80022034:	e50b0010 	str	r0, [fp, #-16]
80022038:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
8002203c:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
80022040:	e51b0010 	ldr	r0, [fp, #-16]
80022044:	eb0004e2 	bl	800233d4 <iunlock>
80022048:	e59f0064 	ldr	r0, [pc, #100]	; 800220b4 <consolewrite+0x8c>
8002204c:	eb000f6d 	bl	80025e08 <acquire>
80022050:	e3a03000 	mov	r3, #0
80022054:	e50b3008 	str	r3, [fp, #-8]
80022058:	ea000009 	b	80022084 <consolewrite+0x5c>
8002205c:	e51b3008 	ldr	r3, [fp, #-8]
80022060:	e51b2014 	ldr	r2, [fp, #-20]	; 0xffffffec
80022064:	e0823003 	add	r3, r2, r3
80022068:	e5d33000 	ldrb	r3, [r3]
8002206c:	e3a01000 	mov	r1, #0
80022070:	e1a00003 	mov	r0, r3
80022074:	ebfffebc 	bl	80021b6c <consputc>
80022078:	e51b3008 	ldr	r3, [fp, #-8]
8002207c:	e2833001 	add	r3, r3, #1
80022080:	e50b3008 	str	r3, [fp, #-8]
80022084:	e51b2008 	ldr	r2, [fp, #-8]
80022088:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
8002208c:	e1520003 	cmp	r2, r3
80022090:	bafffff1 	blt	8002205c <consolewrite+0x34>
80022094:	e59f0018 	ldr	r0, [pc, #24]	; 800220b4 <consolewrite+0x8c>
80022098:	eb000f65 	bl	80025e34 <release>
8002209c:	e51b0010 	ldr	r0, [fp, #-16]
800220a0:	eb000467 	bl	80023244 <ilock>
800220a4:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
800220a8:	e1a00003 	mov	r0, r3
800220ac:	e24bd004 	sub	sp, fp, #4
800220b0:	e8bd8800 	pop	{fp, pc}
800220b4:	800ab894 	.word	0x800ab894

800220b8 <consoleinit>:
800220b8:	e92d4800 	push	{fp, lr}
800220bc:	e28db004 	add	fp, sp, #4
800220c0:	e59f103c 	ldr	r1, [pc, #60]	; 80022104 <consoleinit+0x4c>
800220c4:	e59f003c 	ldr	r0, [pc, #60]	; 80022108 <consoleinit+0x50>
800220c8:	eb000f3c 	bl	80025dc0 <initlock>
800220cc:	e59f1038 	ldr	r1, [pc, #56]	; 8002210c <consoleinit+0x54>
800220d0:	e59f0038 	ldr	r0, [pc, #56]	; 80022110 <consoleinit+0x58>
800220d4:	eb000f39 	bl	80025dc0 <initlock>
800220d8:	e59f3034 	ldr	r3, [pc, #52]	; 80022114 <consoleinit+0x5c>
800220dc:	e59f2034 	ldr	r2, [pc, #52]	; 80022118 <consoleinit+0x60>
800220e0:	e583200c 	str	r2, [r3, #12]
800220e4:	e59f3028 	ldr	r3, [pc, #40]	; 80022114 <consoleinit+0x5c>
800220e8:	e59f202c 	ldr	r2, [pc, #44]	; 8002211c <consoleinit+0x64>
800220ec:	e5832008 	str	r2, [r3, #8]
800220f0:	e59f3010 	ldr	r3, [pc, #16]	; 80022108 <consoleinit+0x50>
800220f4:	e3a02001 	mov	r2, #1
800220f8:	e5832034 	str	r2, [r3, #52]	; 0x34
800220fc:	e1a00000 	nop			; (mov r0, r0)
80022100:	e8bd8800 	pop	{fp, pc}
80022104:	800291a8 	.word	0x800291a8
80022108:	800ab894 	.word	0x800ab894
8002210c:	800291b0 	.word	0x800291b0
80022110:	800ab8cc 	.word	0x800ab8cc
80022114:	800abd10 	.word	0x800abd10
80022118:	80022028 	.word	0x80022028
8002211c:	80021ec4 	.word	0x80021ec4

80022120 <exec>:
80022120:	e92d4810 	push	{r4, fp, lr}
80022124:	e28db008 	add	fp, sp, #8
80022128:	e24ddf49 	sub	sp, sp, #292	; 0x124
8002212c:	e50b0120 	str	r0, [fp, #-288]	; 0xfffffee0
80022130:	e50b1124 	str	r1, [fp, #-292]	; 0xfffffedc
80022134:	e51b0120 	ldr	r0, [fp, #-288]	; 0xfffffee0
80022138:	eb000814 	bl	80024190 <namei>
8002213c:	e50b0010 	str	r0, [fp, #-16]
80022140:	e51b3010 	ldr	r3, [fp, #-16]
80022144:	e3530000 	cmp	r3, #0
80022148:	1a000001 	bne	80022154 <exec+0x34>
8002214c:	e3e03000 	mvn	r3, #0
80022150:	ea000120 	b	800225d8 <exec+0x4b8>
80022154:	e51b0010 	ldr	r0, [fp, #-16]
80022158:	eb000439 	bl	80023244 <ilock>
8002215c:	e24b1068 	sub	r1, fp, #104	; 0x68
80022160:	e3a03034 	mov	r3, #52	; 0x34
80022164:	e3a02000 	mov	r2, #0
80022168:	e51b0010 	ldr	r0, [fp, #-16]
8002216c:	eb0005e0 	bl	800238f4 <readi>
80022170:	e1a03000 	mov	r3, r0
80022174:	e3530033 	cmp	r3, #51	; 0x33
80022178:	9a0000f6 	bls	80022558 <exec+0x438>
8002217c:	e51b3068 	ldr	r3, [fp, #-104]	; 0xffffff98
80022180:	e59f245c 	ldr	r2, [pc, #1116]	; 800225e4 <exec+0x4c4>
80022184:	e1530002 	cmp	r3, r2
80022188:	1a0000f4 	bne	80022560 <exec+0x440>
8002218c:	e3a03000 	mov	r3, #0
80022190:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
80022194:	eb0016dc 	bl	80027d0c <kpt_alloc>
80022198:	e50b0014 	str	r0, [fp, #-20]	; 0xffffffec
8002219c:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
800221a0:	e3530000 	cmp	r3, #0
800221a4:	0a0000ef 	beq	80022568 <exec+0x448>
800221a8:	e3a03000 	mov	r3, #0
800221ac:	e50b302c 	str	r3, [fp, #-44]	; 0xffffffd4
800221b0:	e3a03000 	mov	r3, #0
800221b4:	e50b3020 	str	r3, [fp, #-32]	; 0xffffffe0
800221b8:	e51b304c 	ldr	r3, [fp, #-76]	; 0xffffffb4
800221bc:	e50b3024 	str	r3, [fp, #-36]	; 0xffffffdc
800221c0:	ea00002e 	b	80022280 <exec+0x160>
800221c4:	e51b2024 	ldr	r2, [fp, #-36]	; 0xffffffdc
800221c8:	e24b1088 	sub	r1, fp, #136	; 0x88
800221cc:	e3a03020 	mov	r3, #32
800221d0:	e51b0010 	ldr	r0, [fp, #-16]
800221d4:	eb0005c6 	bl	800238f4 <readi>
800221d8:	e1a03000 	mov	r3, r0
800221dc:	e3530020 	cmp	r3, #32
800221e0:	1a0000e2 	bne	80022570 <exec+0x450>
800221e4:	e51b3088 	ldr	r3, [fp, #-136]	; 0xffffff78
800221e8:	e3530001 	cmp	r3, #1
800221ec:	1a00001c 	bne	80022264 <exec+0x144>
800221f0:	e51b2074 	ldr	r2, [fp, #-116]	; 0xffffff8c
800221f4:	e51b3078 	ldr	r3, [fp, #-120]	; 0xffffff88
800221f8:	e1520003 	cmp	r2, r3
800221fc:	3a0000dd 	bcc	80022578 <exec+0x458>
80022200:	e51b2080 	ldr	r2, [fp, #-128]	; 0xffffff80
80022204:	e51b3074 	ldr	r3, [fp, #-116]	; 0xffffff8c
80022208:	e0823003 	add	r3, r2, r3
8002220c:	e1a02003 	mov	r2, r3
80022210:	e51b102c 	ldr	r1, [fp, #-44]	; 0xffffffd4
80022214:	e51b0014 	ldr	r0, [fp, #-20]	; 0xffffffec
80022218:	eb0017e7 	bl	800281bc <allocuvm>
8002221c:	e1a03000 	mov	r3, r0
80022220:	e50b302c 	str	r3, [fp, #-44]	; 0xffffffd4
80022224:	e51b302c 	ldr	r3, [fp, #-44]	; 0xffffffd4
80022228:	e3530000 	cmp	r3, #0
8002222c:	0a0000d3 	beq	80022580 <exec+0x460>
80022230:	e51b3080 	ldr	r3, [fp, #-128]	; 0xffffff80
80022234:	e1a01003 	mov	r1, r3
80022238:	e51b2084 	ldr	r2, [fp, #-132]	; 0xffffff7c
8002223c:	e51b3078 	ldr	r3, [fp, #-120]	; 0xffffff88
80022240:	e58d3000 	str	r3, [sp]
80022244:	e1a03002 	mov	r3, r2
80022248:	e51b2010 	ldr	r2, [fp, #-16]
8002224c:	e51b0014 	ldr	r0, [fp, #-20]	; 0xffffffec
80022250:	eb00178d 	bl	8002808c <loaduvm>
80022254:	e1a03000 	mov	r3, r0
80022258:	e3530000 	cmp	r3, #0
8002225c:	ba0000c9 	blt	80022588 <exec+0x468>
80022260:	ea000000 	b	80022268 <exec+0x148>
80022264:	e1a00000 	nop			; (mov r0, r0)
80022268:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
8002226c:	e2833001 	add	r3, r3, #1
80022270:	e50b3020 	str	r3, [fp, #-32]	; 0xffffffe0
80022274:	e51b3024 	ldr	r3, [fp, #-36]	; 0xffffffdc
80022278:	e2833020 	add	r3, r3, #32
8002227c:	e50b3024 	str	r3, [fp, #-36]	; 0xffffffdc
80022280:	e15b33bc 	ldrh	r3, [fp, #-60]	; 0xffffffc4
80022284:	e1a02003 	mov	r2, r3
80022288:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
8002228c:	e1530002 	cmp	r3, r2
80022290:	baffffcb 	blt	800221c4 <exec+0xa4>
80022294:	e51b0010 	ldr	r0, [fp, #-16]
80022298:	eb0004aa 	bl	80023548 <iunlockput>
8002229c:	e3a03000 	mov	r3, #0
800222a0:	e50b3010 	str	r3, [fp, #-16]
800222a4:	e51b302c 	ldr	r3, [fp, #-44]	; 0xffffffd4
800222a8:	e2833eff 	add	r3, r3, #4080	; 0xff0
800222ac:	e283300f 	add	r3, r3, #15
800222b0:	e3c33eff 	bic	r3, r3, #4080	; 0xff0
800222b4:	e3c3300f 	bic	r3, r3, #15
800222b8:	e50b302c 	str	r3, [fp, #-44]	; 0xffffffd4
800222bc:	e51b302c 	ldr	r3, [fp, #-44]	; 0xffffffd4
800222c0:	e2833a02 	add	r3, r3, #8192	; 0x2000
800222c4:	e1a02003 	mov	r2, r3
800222c8:	e51b102c 	ldr	r1, [fp, #-44]	; 0xffffffd4
800222cc:	e51b0014 	ldr	r0, [fp, #-20]	; 0xffffffec
800222d0:	eb0017b9 	bl	800281bc <allocuvm>
800222d4:	e1a03000 	mov	r3, r0
800222d8:	e50b302c 	str	r3, [fp, #-44]	; 0xffffffd4
800222dc:	e51b302c 	ldr	r3, [fp, #-44]	; 0xffffffd4
800222e0:	e3530000 	cmp	r3, #0
800222e4:	0a0000a9 	beq	80022590 <exec+0x470>
800222e8:	e51b302c 	ldr	r3, [fp, #-44]	; 0xffffffd4
800222ec:	e2433a02 	sub	r3, r3, #8192	; 0x2000
800222f0:	e1a01003 	mov	r1, r3
800222f4:	e51b0014 	ldr	r0, [fp, #-20]	; 0xffffffec
800222f8:	eb001864 	bl	80028490 <clearpteu>
800222fc:	e51b302c 	ldr	r3, [fp, #-44]	; 0xffffffd4
80022300:	e50b3030 	str	r3, [fp, #-48]	; 0xffffffd0
80022304:	e3a03000 	mov	r3, #0
80022308:	e50b3028 	str	r3, [fp, #-40]	; 0xffffffd8
8002230c:	ea00002e 	b	800223cc <exec+0x2ac>
80022310:	e51b3028 	ldr	r3, [fp, #-40]	; 0xffffffd8
80022314:	e353001f 	cmp	r3, #31
80022318:	8a00009e 	bhi	80022598 <exec+0x478>
8002231c:	e51b3028 	ldr	r3, [fp, #-40]	; 0xffffffd8
80022320:	e1a03103 	lsl	r3, r3, #2
80022324:	e51b2124 	ldr	r2, [fp, #-292]	; 0xfffffedc
80022328:	e0823003 	add	r3, r2, r3
8002232c:	e5933000 	ldr	r3, [r3]
80022330:	e1a00003 	mov	r0, r3
80022334:	ebfff86a 	bl	800204e4 <strlen>
80022338:	e1a03000 	mov	r3, r0
8002233c:	e1a02003 	mov	r2, r3
80022340:	e51b3030 	ldr	r3, [fp, #-48]	; 0xffffffd0
80022344:	e0433002 	sub	r3, r3, r2
80022348:	e2433001 	sub	r3, r3, #1
8002234c:	e3c33003 	bic	r3, r3, #3
80022350:	e50b3030 	str	r3, [fp, #-48]	; 0xffffffd0
80022354:	e51b3028 	ldr	r3, [fp, #-40]	; 0xffffffd8
80022358:	e1a03103 	lsl	r3, r3, #2
8002235c:	e51b2124 	ldr	r2, [fp, #-292]	; 0xfffffedc
80022360:	e0823003 	add	r3, r2, r3
80022364:	e5934000 	ldr	r4, [r3]
80022368:	e51b3028 	ldr	r3, [fp, #-40]	; 0xffffffd8
8002236c:	e1a03103 	lsl	r3, r3, #2
80022370:	e51b2124 	ldr	r2, [fp, #-292]	; 0xfffffedc
80022374:	e0823003 	add	r3, r2, r3
80022378:	e5933000 	ldr	r3, [r3]
8002237c:	e1a00003 	mov	r0, r3
80022380:	ebfff857 	bl	800204e4 <strlen>
80022384:	e1a03000 	mov	r3, r0
80022388:	e2833001 	add	r3, r3, #1
8002238c:	e1a02004 	mov	r2, r4
80022390:	e51b1030 	ldr	r1, [fp, #-48]	; 0xffffffd0
80022394:	e51b0014 	ldr	r0, [fp, #-20]	; 0xffffffec
80022398:	eb0018d2 	bl	800286e8 <copyout>
8002239c:	e1a03000 	mov	r3, r0
800223a0:	e3530000 	cmp	r3, #0
800223a4:	ba00007d 	blt	800225a0 <exec+0x480>
800223a8:	e51b3028 	ldr	r3, [fp, #-40]	; 0xffffffd8
800223ac:	e1a03103 	lsl	r3, r3, #2
800223b0:	e243300c 	sub	r3, r3, #12
800223b4:	e083300b 	add	r3, r3, fp
800223b8:	e51b2030 	ldr	r2, [fp, #-48]	; 0xffffffd0
800223bc:	e503210c 	str	r2, [r3, #-268]	; 0xfffffef4
800223c0:	e51b3028 	ldr	r3, [fp, #-40]	; 0xffffffd8
800223c4:	e2833001 	add	r3, r3, #1
800223c8:	e50b3028 	str	r3, [fp, #-40]	; 0xffffffd8
800223cc:	e51b3028 	ldr	r3, [fp, #-40]	; 0xffffffd8
800223d0:	e1a03103 	lsl	r3, r3, #2
800223d4:	e51b2124 	ldr	r2, [fp, #-292]	; 0xfffffedc
800223d8:	e0823003 	add	r3, r2, r3
800223dc:	e5933000 	ldr	r3, [r3]
800223e0:	e3530000 	cmp	r3, #0
800223e4:	1affffc9 	bne	80022310 <exec+0x1f0>
800223e8:	e51b3028 	ldr	r3, [fp, #-40]	; 0xffffffd8
800223ec:	e1a03103 	lsl	r3, r3, #2
800223f0:	e243300c 	sub	r3, r3, #12
800223f4:	e083300b 	add	r3, r3, fp
800223f8:	e3a02000 	mov	r2, #0
800223fc:	e503210c 	str	r2, [r3, #-268]	; 0xfffffef4
80022400:	e59f31e0 	ldr	r3, [pc, #480]	; 800225e8 <exec+0x4c8>
80022404:	e5933000 	ldr	r3, [r3]
80022408:	e5933018 	ldr	r3, [r3, #24]
8002240c:	e51b2028 	ldr	r2, [fp, #-40]	; 0xffffffd8
80022410:	e5832010 	str	r2, [r3, #16]
80022414:	e51b3028 	ldr	r3, [fp, #-40]	; 0xffffffd8
80022418:	e2833001 	add	r3, r3, #1
8002241c:	e1a02103 	lsl	r2, r3, #2
80022420:	e59f31c0 	ldr	r3, [pc, #448]	; 800225e8 <exec+0x4c8>
80022424:	e5933000 	ldr	r3, [r3]
80022428:	e5933018 	ldr	r3, [r3, #24]
8002242c:	e51b1030 	ldr	r1, [fp, #-48]	; 0xffffffd0
80022430:	e0412002 	sub	r2, r1, r2
80022434:	e5832014 	str	r2, [r3, #20]
80022438:	e51b3028 	ldr	r3, [fp, #-40]	; 0xffffffd8
8002243c:	e2833001 	add	r3, r3, #1
80022440:	e1a03103 	lsl	r3, r3, #2
80022444:	e51b2030 	ldr	r2, [fp, #-48]	; 0xffffffd0
80022448:	e0423003 	sub	r3, r2, r3
8002244c:	e50b3030 	str	r3, [fp, #-48]	; 0xffffffd0
80022450:	e51b3028 	ldr	r3, [fp, #-40]	; 0xffffffd8
80022454:	e2833001 	add	r3, r3, #1
80022458:	e1a03103 	lsl	r3, r3, #2
8002245c:	e24b2f46 	sub	r2, fp, #280	; 0x118
80022460:	e51b1030 	ldr	r1, [fp, #-48]	; 0xffffffd0
80022464:	e51b0014 	ldr	r0, [fp, #-20]	; 0xffffffec
80022468:	eb00189e 	bl	800286e8 <copyout>
8002246c:	e1a03000 	mov	r3, r0
80022470:	e3530000 	cmp	r3, #0
80022474:	ba00004b 	blt	800225a8 <exec+0x488>
80022478:	e51b3120 	ldr	r3, [fp, #-288]	; 0xfffffee0
8002247c:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
80022480:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
80022484:	e50b301c 	str	r3, [fp, #-28]	; 0xffffffe4
80022488:	ea000009 	b	800224b4 <exec+0x394>
8002248c:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
80022490:	e5d33000 	ldrb	r3, [r3]
80022494:	e353002f 	cmp	r3, #47	; 0x2f
80022498:	1a000002 	bne	800224a8 <exec+0x388>
8002249c:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
800224a0:	e2833001 	add	r3, r3, #1
800224a4:	e50b301c 	str	r3, [fp, #-28]	; 0xffffffe4
800224a8:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
800224ac:	e2833001 	add	r3, r3, #1
800224b0:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
800224b4:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
800224b8:	e5d33000 	ldrb	r3, [r3]
800224bc:	e3530000 	cmp	r3, #0
800224c0:	1afffff1 	bne	8002248c <exec+0x36c>
800224c4:	e59f311c 	ldr	r3, [pc, #284]	; 800225e8 <exec+0x4c8>
800224c8:	e5933000 	ldr	r3, [r3]
800224cc:	e283306c 	add	r3, r3, #108	; 0x6c
800224d0:	e3a02010 	mov	r2, #16
800224d4:	e51b101c 	ldr	r1, [fp, #-28]	; 0xffffffe4
800224d8:	e1a00003 	mov	r0, r3
800224dc:	ebfff7da 	bl	8002044c <safestrcpy>
800224e0:	e59f3100 	ldr	r3, [pc, #256]	; 800225e8 <exec+0x4c8>
800224e4:	e5933000 	ldr	r3, [r3]
800224e8:	e5933004 	ldr	r3, [r3, #4]
800224ec:	e50b3034 	str	r3, [fp, #-52]	; 0xffffffcc
800224f0:	e59f30f0 	ldr	r3, [pc, #240]	; 800225e8 <exec+0x4c8>
800224f4:	e5933000 	ldr	r3, [r3]
800224f8:	e51b2014 	ldr	r2, [fp, #-20]	; 0xffffffec
800224fc:	e5832004 	str	r2, [r3, #4]
80022500:	e59f30e0 	ldr	r3, [pc, #224]	; 800225e8 <exec+0x4c8>
80022504:	e5933000 	ldr	r3, [r3]
80022508:	e51b202c 	ldr	r2, [fp, #-44]	; 0xffffffd4
8002250c:	e5832000 	str	r2, [r3]
80022510:	e59f30d0 	ldr	r3, [pc, #208]	; 800225e8 <exec+0x4c8>
80022514:	e5933000 	ldr	r3, [r3]
80022518:	e5933018 	ldr	r3, [r3, #24]
8002251c:	e51b2050 	ldr	r2, [fp, #-80]	; 0xffffffb0
80022520:	e5832044 	str	r2, [r3, #68]	; 0x44
80022524:	e59f30bc 	ldr	r3, [pc, #188]	; 800225e8 <exec+0x4c8>
80022528:	e5933000 	ldr	r3, [r3]
8002252c:	e5933018 	ldr	r3, [r3, #24]
80022530:	e51b2030 	ldr	r2, [fp, #-48]	; 0xffffffd0
80022534:	e5832000 	str	r2, [r3]
80022538:	e59f30a8 	ldr	r3, [pc, #168]	; 800225e8 <exec+0x4c8>
8002253c:	e5933000 	ldr	r3, [r3]
80022540:	e1a00003 	mov	r0, r3
80022544:	eb001697 	bl	80027fa8 <switchuvm>
80022548:	e51b0034 	ldr	r0, [fp, #-52]	; 0xffffffcc
8002254c:	eb00179f 	bl	800283d0 <freevm>
80022550:	e3a03000 	mov	r3, #0
80022554:	ea00001f 	b	800225d8 <exec+0x4b8>
80022558:	e1a00000 	nop			; (mov r0, r0)
8002255c:	ea000012 	b	800225ac <exec+0x48c>
80022560:	e1a00000 	nop			; (mov r0, r0)
80022564:	ea000010 	b	800225ac <exec+0x48c>
80022568:	e1a00000 	nop			; (mov r0, r0)
8002256c:	ea00000e 	b	800225ac <exec+0x48c>
80022570:	e1a00000 	nop			; (mov r0, r0)
80022574:	ea00000c 	b	800225ac <exec+0x48c>
80022578:	e1a00000 	nop			; (mov r0, r0)
8002257c:	ea00000a 	b	800225ac <exec+0x48c>
80022580:	e1a00000 	nop			; (mov r0, r0)
80022584:	ea000008 	b	800225ac <exec+0x48c>
80022588:	e1a00000 	nop			; (mov r0, r0)
8002258c:	ea000006 	b	800225ac <exec+0x48c>
80022590:	e1a00000 	nop			; (mov r0, r0)
80022594:	ea000004 	b	800225ac <exec+0x48c>
80022598:	e1a00000 	nop			; (mov r0, r0)
8002259c:	ea000002 	b	800225ac <exec+0x48c>
800225a0:	e1a00000 	nop			; (mov r0, r0)
800225a4:	ea000000 	b	800225ac <exec+0x48c>
800225a8:	e1a00000 	nop			; (mov r0, r0)
800225ac:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
800225b0:	e3530000 	cmp	r3, #0
800225b4:	0a000001 	beq	800225c0 <exec+0x4a0>
800225b8:	e51b0014 	ldr	r0, [fp, #-20]	; 0xffffffec
800225bc:	eb001783 	bl	800283d0 <freevm>
800225c0:	e51b3010 	ldr	r3, [fp, #-16]
800225c4:	e3530000 	cmp	r3, #0
800225c8:	0a000001 	beq	800225d4 <exec+0x4b4>
800225cc:	e51b0010 	ldr	r0, [fp, #-16]
800225d0:	eb0003dc 	bl	80023548 <iunlockput>
800225d4:	e3e03000 	mvn	r3, #0
800225d8:	e1a00003 	mov	r0, r3
800225dc:	e24bd008 	sub	sp, fp, #8
800225e0:	e8bd8810 	pop	{r4, fp, pc}
800225e4:	464c457f 	.word	0x464c457f
800225e8:	800af85c 	.word	0x800af85c

800225ec <fileinit>:
800225ec:	e92d4800 	push	{fp, lr}
800225f0:	e28db004 	add	fp, sp, #4
800225f4:	e59f100c 	ldr	r1, [pc, #12]	; 80022608 <fileinit+0x1c>
800225f8:	e59f000c 	ldr	r0, [pc, #12]	; 8002260c <fileinit+0x20>
800225fc:	eb000def 	bl	80025dc0 <initlock>
80022600:	e1a00000 	nop			; (mov r0, r0)
80022604:	e8bd8800 	pop	{fp, pc}
80022608:	800291b8 	.word	0x800291b8
8002260c:	800abd60 	.word	0x800abd60

80022610 <filealloc>:
80022610:	e92d4800 	push	{fp, lr}
80022614:	e28db004 	add	fp, sp, #4
80022618:	e24dd008 	sub	sp, sp, #8
8002261c:	e59f006c 	ldr	r0, [pc, #108]	; 80022690 <filealloc+0x80>
80022620:	eb000df8 	bl	80025e08 <acquire>
80022624:	e59f3068 	ldr	r3, [pc, #104]	; 80022694 <filealloc+0x84>
80022628:	e50b3008 	str	r3, [fp, #-8]
8002262c:	ea00000d 	b	80022668 <filealloc+0x58>
80022630:	e51b3008 	ldr	r3, [fp, #-8]
80022634:	e5933004 	ldr	r3, [r3, #4]
80022638:	e3530000 	cmp	r3, #0
8002263c:	1a000006 	bne	8002265c <filealloc+0x4c>
80022640:	e51b3008 	ldr	r3, [fp, #-8]
80022644:	e3a02001 	mov	r2, #1
80022648:	e5832004 	str	r2, [r3, #4]
8002264c:	e59f003c 	ldr	r0, [pc, #60]	; 80022690 <filealloc+0x80>
80022650:	eb000df7 	bl	80025e34 <release>
80022654:	e51b3008 	ldr	r3, [fp, #-8]
80022658:	ea000009 	b	80022684 <filealloc+0x74>
8002265c:	e51b3008 	ldr	r3, [fp, #-8]
80022660:	e2833018 	add	r3, r3, #24
80022664:	e50b3008 	str	r3, [fp, #-8]
80022668:	e59f2028 	ldr	r2, [pc, #40]	; 80022698 <filealloc+0x88>
8002266c:	e51b3008 	ldr	r3, [fp, #-8]
80022670:	e1530002 	cmp	r3, r2
80022674:	3affffed 	bcc	80022630 <filealloc+0x20>
80022678:	e59f0010 	ldr	r0, [pc, #16]	; 80022690 <filealloc+0x80>
8002267c:	eb000dec 	bl	80025e34 <release>
80022680:	e3a03000 	mov	r3, #0
80022684:	e1a00003 	mov	r0, r3
80022688:	e24bd004 	sub	sp, fp, #4
8002268c:	e8bd8800 	pop	{fp, pc}
80022690:	800abd60 	.word	0x800abd60
80022694:	800abd94 	.word	0x800abd94
80022698:	800ac6f4 	.word	0x800ac6f4

8002269c <filedup>:
8002269c:	e92d4800 	push	{fp, lr}
800226a0:	e28db004 	add	fp, sp, #4
800226a4:	e24dd008 	sub	sp, sp, #8
800226a8:	e50b0008 	str	r0, [fp, #-8]
800226ac:	e59f0044 	ldr	r0, [pc, #68]	; 800226f8 <filedup+0x5c>
800226b0:	eb000dd4 	bl	80025e08 <acquire>
800226b4:	e51b3008 	ldr	r3, [fp, #-8]
800226b8:	e5933004 	ldr	r3, [r3, #4]
800226bc:	e3530000 	cmp	r3, #0
800226c0:	ca000001 	bgt	800226cc <filedup+0x30>
800226c4:	e59f0030 	ldr	r0, [pc, #48]	; 800226fc <filedup+0x60>
800226c8:	ebfffd0f 	bl	80021b0c <panic>
800226cc:	e51b3008 	ldr	r3, [fp, #-8]
800226d0:	e5933004 	ldr	r3, [r3, #4]
800226d4:	e2832001 	add	r2, r3, #1
800226d8:	e51b3008 	ldr	r3, [fp, #-8]
800226dc:	e5832004 	str	r2, [r3, #4]
800226e0:	e59f0010 	ldr	r0, [pc, #16]	; 800226f8 <filedup+0x5c>
800226e4:	eb000dd2 	bl	80025e34 <release>
800226e8:	e51b3008 	ldr	r3, [fp, #-8]
800226ec:	e1a00003 	mov	r0, r3
800226f0:	e24bd004 	sub	sp, fp, #4
800226f4:	e8bd8800 	pop	{fp, pc}
800226f8:	800abd60 	.word	0x800abd60
800226fc:	800291c0 	.word	0x800291c0

80022700 <fileclose>:
80022700:	e92d4800 	push	{fp, lr}
80022704:	e28db004 	add	fp, sp, #4
80022708:	e24dd020 	sub	sp, sp, #32
8002270c:	e50b0020 	str	r0, [fp, #-32]	; 0xffffffe0
80022710:	e59f00d0 	ldr	r0, [pc, #208]	; 800227e8 <fileclose+0xe8>
80022714:	eb000dbb 	bl	80025e08 <acquire>
80022718:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
8002271c:	e5933004 	ldr	r3, [r3, #4]
80022720:	e3530000 	cmp	r3, #0
80022724:	ca000001 	bgt	80022730 <fileclose+0x30>
80022728:	e59f00bc 	ldr	r0, [pc, #188]	; 800227ec <fileclose+0xec>
8002272c:	ebfffcf6 	bl	80021b0c <panic>
80022730:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
80022734:	e5933004 	ldr	r3, [r3, #4]
80022738:	e2432001 	sub	r2, r3, #1
8002273c:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
80022740:	e5832004 	str	r2, [r3, #4]
80022744:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
80022748:	e5933004 	ldr	r3, [r3, #4]
8002274c:	e3530000 	cmp	r3, #0
80022750:	da000002 	ble	80022760 <fileclose+0x60>
80022754:	e59f008c 	ldr	r0, [pc, #140]	; 800227e8 <fileclose+0xe8>
80022758:	eb000db5 	bl	80025e34 <release>
8002275c:	ea00001f 	b	800227e0 <fileclose+0xe0>
80022760:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
80022764:	e24bc01c 	sub	ip, fp, #28
80022768:	e1a0e003 	mov	lr, r3
8002276c:	e8be000f 	ldm	lr!, {r0, r1, r2, r3}
80022770:	e8ac000f 	stmia	ip!, {r0, r1, r2, r3}
80022774:	e89e0003 	ldm	lr, {r0, r1}
80022778:	e88c0003 	stm	ip, {r0, r1}
8002277c:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
80022780:	e3a02000 	mov	r2, #0
80022784:	e5832004 	str	r2, [r3, #4]
80022788:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
8002278c:	e3a02000 	mov	r2, #0
80022790:	e5c32000 	strb	r2, [r3]
80022794:	e59f004c 	ldr	r0, [pc, #76]	; 800227e8 <fileclose+0xe8>
80022798:	eb000da5 	bl	80025e34 <release>
8002279c:	e55b301c 	ldrb	r3, [fp, #-28]	; 0xffffffe4
800227a0:	e3530001 	cmp	r3, #1
800227a4:	1a000005 	bne	800227c0 <fileclose+0xc0>
800227a8:	e51b3010 	ldr	r3, [fp, #-16]
800227ac:	e55b2013 	ldrb	r2, [fp, #-19]	; 0xffffffed
800227b0:	e1a01002 	mov	r1, r2
800227b4:	e1a00003 	mov	r0, r3
800227b8:	eb0008ee 	bl	80024b78 <pipeclose>
800227bc:	ea000007 	b	800227e0 <fileclose+0xe0>
800227c0:	e55b301c 	ldrb	r3, [fp, #-28]	; 0xffffffe4
800227c4:	e3530002 	cmp	r3, #2
800227c8:	1a000004 	bne	800227e0 <fileclose+0xe0>
800227cc:	eb000748 	bl	800244f4 <begin_trans>
800227d0:	e51b300c 	ldr	r3, [fp, #-12]
800227d4:	e1a00003 	mov	r0, r3
800227d8:	eb00031f 	bl	8002345c <iput>
800227dc:	eb000758 	bl	80024544 <commit_trans>
800227e0:	e24bd004 	sub	sp, fp, #4
800227e4:	e8bd8800 	pop	{fp, pc}
800227e8:	800abd60 	.word	0x800abd60
800227ec:	800291c8 	.word	0x800291c8

800227f0 <filestat>:
800227f0:	e92d4800 	push	{fp, lr}
800227f4:	e28db004 	add	fp, sp, #4
800227f8:	e24dd008 	sub	sp, sp, #8
800227fc:	e50b0008 	str	r0, [fp, #-8]
80022800:	e50b100c 	str	r1, [fp, #-12]
80022804:	e51b3008 	ldr	r3, [fp, #-8]
80022808:	e5d33000 	ldrb	r3, [r3]
8002280c:	e3530002 	cmp	r3, #2
80022810:	1a00000e 	bne	80022850 <filestat+0x60>
80022814:	e51b3008 	ldr	r3, [fp, #-8]
80022818:	e5933010 	ldr	r3, [r3, #16]
8002281c:	e1a00003 	mov	r0, r3
80022820:	eb000287 	bl	80023244 <ilock>
80022824:	e51b3008 	ldr	r3, [fp, #-8]
80022828:	e5933010 	ldr	r3, [r3, #16]
8002282c:	e51b100c 	ldr	r1, [fp, #-12]
80022830:	e1a00003 	mov	r0, r3
80022834:	eb000410 	bl	8002387c <stati>
80022838:	e51b3008 	ldr	r3, [fp, #-8]
8002283c:	e5933010 	ldr	r3, [r3, #16]
80022840:	e1a00003 	mov	r0, r3
80022844:	eb0002e2 	bl	800233d4 <iunlock>
80022848:	e3a03000 	mov	r3, #0
8002284c:	ea000000 	b	80022854 <filestat+0x64>
80022850:	e3e03000 	mvn	r3, #0
80022854:	e1a00003 	mov	r0, r3
80022858:	e24bd004 	sub	sp, fp, #4
8002285c:	e8bd8800 	pop	{fp, pc}

80022860 <fileread>:
80022860:	e92d4800 	push	{fp, lr}
80022864:	e28db004 	add	fp, sp, #4
80022868:	e24dd018 	sub	sp, sp, #24
8002286c:	e50b0010 	str	r0, [fp, #-16]
80022870:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
80022874:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
80022878:	e51b3010 	ldr	r3, [fp, #-16]
8002287c:	e5d33008 	ldrb	r3, [r3, #8]
80022880:	e3530000 	cmp	r3, #0
80022884:	1a000001 	bne	80022890 <fileread+0x30>
80022888:	e3e03000 	mvn	r3, #0
8002288c:	ea00002c 	b	80022944 <fileread+0xe4>
80022890:	e51b3010 	ldr	r3, [fp, #-16]
80022894:	e5d33000 	ldrb	r3, [r3]
80022898:	e3530001 	cmp	r3, #1
8002289c:	1a000007 	bne	800228c0 <fileread+0x60>
800228a0:	e51b3010 	ldr	r3, [fp, #-16]
800228a4:	e593300c 	ldr	r3, [r3, #12]
800228a8:	e51b2018 	ldr	r2, [fp, #-24]	; 0xffffffe8
800228ac:	e51b1014 	ldr	r1, [fp, #-20]	; 0xffffffec
800228b0:	e1a00003 	mov	r0, r3
800228b4:	eb000929 	bl	80024d60 <piperead>
800228b8:	e1a03000 	mov	r3, r0
800228bc:	ea000020 	b	80022944 <fileread+0xe4>
800228c0:	e51b3010 	ldr	r3, [fp, #-16]
800228c4:	e5d33000 	ldrb	r3, [r3]
800228c8:	e3530002 	cmp	r3, #2
800228cc:	1a00001a 	bne	8002293c <fileread+0xdc>
800228d0:	e51b3010 	ldr	r3, [fp, #-16]
800228d4:	e5933010 	ldr	r3, [r3, #16]
800228d8:	e1a00003 	mov	r0, r3
800228dc:	eb000258 	bl	80023244 <ilock>
800228e0:	e51b3010 	ldr	r3, [fp, #-16]
800228e4:	e5930010 	ldr	r0, [r3, #16]
800228e8:	e51b3010 	ldr	r3, [fp, #-16]
800228ec:	e5932014 	ldr	r2, [r3, #20]
800228f0:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
800228f4:	e51b1014 	ldr	r1, [fp, #-20]	; 0xffffffec
800228f8:	eb0003fd 	bl	800238f4 <readi>
800228fc:	e50b0008 	str	r0, [fp, #-8]
80022900:	e51b3008 	ldr	r3, [fp, #-8]
80022904:	e3530000 	cmp	r3, #0
80022908:	da000005 	ble	80022924 <fileread+0xc4>
8002290c:	e51b3010 	ldr	r3, [fp, #-16]
80022910:	e5932014 	ldr	r2, [r3, #20]
80022914:	e51b3008 	ldr	r3, [fp, #-8]
80022918:	e0822003 	add	r2, r2, r3
8002291c:	e51b3010 	ldr	r3, [fp, #-16]
80022920:	e5832014 	str	r2, [r3, #20]
80022924:	e51b3010 	ldr	r3, [fp, #-16]
80022928:	e5933010 	ldr	r3, [r3, #16]
8002292c:	e1a00003 	mov	r0, r3
80022930:	eb0002a7 	bl	800233d4 <iunlock>
80022934:	e51b3008 	ldr	r3, [fp, #-8]
80022938:	ea000001 	b	80022944 <fileread+0xe4>
8002293c:	e59f000c 	ldr	r0, [pc, #12]	; 80022950 <fileread+0xf0>
80022940:	ebfffc71 	bl	80021b0c <panic>
80022944:	e1a00003 	mov	r0, r3
80022948:	e24bd004 	sub	sp, fp, #4
8002294c:	e8bd8800 	pop	{fp, pc}
80022950:	800291d4 	.word	0x800291d4

80022954 <filewrite>:
80022954:	e92d4800 	push	{fp, lr}
80022958:	e28db004 	add	fp, sp, #4
8002295c:	e24dd020 	sub	sp, sp, #32
80022960:	e50b0018 	str	r0, [fp, #-24]	; 0xffffffe8
80022964:	e50b101c 	str	r1, [fp, #-28]	; 0xffffffe4
80022968:	e50b2020 	str	r2, [fp, #-32]	; 0xffffffe0
8002296c:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
80022970:	e5d33009 	ldrb	r3, [r3, #9]
80022974:	e3530000 	cmp	r3, #0
80022978:	1a000001 	bne	80022984 <filewrite+0x30>
8002297c:	e3e03000 	mvn	r3, #0
80022980:	ea000058 	b	80022ae8 <filewrite+0x194>
80022984:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
80022988:	e5d33000 	ldrb	r3, [r3]
8002298c:	e3530001 	cmp	r3, #1
80022990:	1a000007 	bne	800229b4 <filewrite+0x60>
80022994:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
80022998:	e593300c 	ldr	r3, [r3, #12]
8002299c:	e51b2020 	ldr	r2, [fp, #-32]	; 0xffffffe0
800229a0:	e51b101c 	ldr	r1, [fp, #-28]	; 0xffffffe4
800229a4:	e1a00003 	mov	r0, r3
800229a8:	eb0008a5 	bl	80024c44 <pipewrite>
800229ac:	e1a03000 	mov	r3, r0
800229b0:	ea00004c 	b	80022ae8 <filewrite+0x194>
800229b4:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
800229b8:	e5d33000 	ldrb	r3, [r3]
800229bc:	e3530002 	cmp	r3, #2
800229c0:	1a000046 	bne	80022ae0 <filewrite+0x18c>
800229c4:	e3a03c06 	mov	r3, #1536	; 0x600
800229c8:	e50b3010 	str	r3, [fp, #-16]
800229cc:	e3a03000 	mov	r3, #0
800229d0:	e50b3008 	str	r3, [fp, #-8]
800229d4:	ea000033 	b	80022aa8 <filewrite+0x154>
800229d8:	e51b2020 	ldr	r2, [fp, #-32]	; 0xffffffe0
800229dc:	e51b3008 	ldr	r3, [fp, #-8]
800229e0:	e0423003 	sub	r3, r2, r3
800229e4:	e50b300c 	str	r3, [fp, #-12]
800229e8:	e51b200c 	ldr	r2, [fp, #-12]
800229ec:	e51b3010 	ldr	r3, [fp, #-16]
800229f0:	e1520003 	cmp	r2, r3
800229f4:	da000001 	ble	80022a00 <filewrite+0xac>
800229f8:	e51b3010 	ldr	r3, [fp, #-16]
800229fc:	e50b300c 	str	r3, [fp, #-12]
80022a00:	eb0006bb 	bl	800244f4 <begin_trans>
80022a04:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
80022a08:	e5933010 	ldr	r3, [r3, #16]
80022a0c:	e1a00003 	mov	r0, r3
80022a10:	eb00020b 	bl	80023244 <ilock>
80022a14:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
80022a18:	e5930010 	ldr	r0, [r3, #16]
80022a1c:	e51b3008 	ldr	r3, [fp, #-8]
80022a20:	e51b201c 	ldr	r2, [fp, #-28]	; 0xffffffe4
80022a24:	e0821003 	add	r1, r2, r3
80022a28:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
80022a2c:	e5932014 	ldr	r2, [r3, #20]
80022a30:	e51b300c 	ldr	r3, [fp, #-12]
80022a34:	eb000429 	bl	80023ae0 <writei>
80022a38:	e50b0014 	str	r0, [fp, #-20]	; 0xffffffec
80022a3c:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
80022a40:	e3530000 	cmp	r3, #0
80022a44:	da000005 	ble	80022a60 <filewrite+0x10c>
80022a48:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
80022a4c:	e5932014 	ldr	r2, [r3, #20]
80022a50:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
80022a54:	e0822003 	add	r2, r2, r3
80022a58:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
80022a5c:	e5832014 	str	r2, [r3, #20]
80022a60:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
80022a64:	e5933010 	ldr	r3, [r3, #16]
80022a68:	e1a00003 	mov	r0, r3
80022a6c:	eb000258 	bl	800233d4 <iunlock>
80022a70:	eb0006b3 	bl	80024544 <commit_trans>
80022a74:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
80022a78:	e3530000 	cmp	r3, #0
80022a7c:	ba00000e 	blt	80022abc <filewrite+0x168>
80022a80:	e51b2014 	ldr	r2, [fp, #-20]	; 0xffffffec
80022a84:	e51b300c 	ldr	r3, [fp, #-12]
80022a88:	e1520003 	cmp	r2, r3
80022a8c:	0a000001 	beq	80022a98 <filewrite+0x144>
80022a90:	e59f005c 	ldr	r0, [pc, #92]	; 80022af4 <filewrite+0x1a0>
80022a94:	ebfffc1c 	bl	80021b0c <panic>
80022a98:	e51b2008 	ldr	r2, [fp, #-8]
80022a9c:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
80022aa0:	e0823003 	add	r3, r2, r3
80022aa4:	e50b3008 	str	r3, [fp, #-8]
80022aa8:	e51b2008 	ldr	r2, [fp, #-8]
80022aac:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
80022ab0:	e1520003 	cmp	r2, r3
80022ab4:	baffffc7 	blt	800229d8 <filewrite+0x84>
80022ab8:	ea000000 	b	80022ac0 <filewrite+0x16c>
80022abc:	e1a00000 	nop			; (mov r0, r0)
80022ac0:	e51b2008 	ldr	r2, [fp, #-8]
80022ac4:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
80022ac8:	e1520003 	cmp	r2, r3
80022acc:	1a000001 	bne	80022ad8 <filewrite+0x184>
80022ad0:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
80022ad4:	ea000003 	b	80022ae8 <filewrite+0x194>
80022ad8:	e3e03000 	mvn	r3, #0
80022adc:	ea000001 	b	80022ae8 <filewrite+0x194>
80022ae0:	e59f0010 	ldr	r0, [pc, #16]	; 80022af8 <filewrite+0x1a4>
80022ae4:	ebfffc08 	bl	80021b0c <panic>
80022ae8:	e1a00003 	mov	r0, r3
80022aec:	e24bd004 	sub	sp, fp, #4
80022af0:	e8bd8800 	pop	{fp, pc}
80022af4:	800291e0 	.word	0x800291e0
80022af8:	800291f0 	.word	0x800291f0

80022afc <readsb>:
80022afc:	e92d4800 	push	{fp, lr}
80022b00:	e28db004 	add	fp, sp, #4
80022b04:	e24dd010 	sub	sp, sp, #16
80022b08:	e50b0010 	str	r0, [fp, #-16]
80022b0c:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
80022b10:	e51b3010 	ldr	r3, [fp, #-16]
80022b14:	e3a01001 	mov	r1, #1
80022b18:	e1a00003 	mov	r0, r3
80022b1c:	ebfff7fa 	bl	80020b0c <bread>
80022b20:	e50b0008 	str	r0, [fp, #-8]
80022b24:	e51b3008 	ldr	r3, [fp, #-8]
80022b28:	e2833018 	add	r3, r3, #24
80022b2c:	e3a02010 	mov	r2, #16
80022b30:	e1a01003 	mov	r1, r3
80022b34:	e51b0014 	ldr	r0, [fp, #-20]	; 0xffffffec
80022b38:	ebfff5a1 	bl	800201c4 <memmove>
80022b3c:	e51b0008 	ldr	r0, [fp, #-8]
80022b40:	ebfff81b 	bl	80020bb4 <brelse>
80022b44:	e1a00000 	nop			; (mov r0, r0)
80022b48:	e24bd004 	sub	sp, fp, #4
80022b4c:	e8bd8800 	pop	{fp, pc}

80022b50 <bzero>:
80022b50:	e92d4800 	push	{fp, lr}
80022b54:	e28db004 	add	fp, sp, #4
80022b58:	e24dd010 	sub	sp, sp, #16
80022b5c:	e50b0010 	str	r0, [fp, #-16]
80022b60:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
80022b64:	e51b3010 	ldr	r3, [fp, #-16]
80022b68:	e51b2014 	ldr	r2, [fp, #-20]	; 0xffffffec
80022b6c:	e1a01002 	mov	r1, r2
80022b70:	e1a00003 	mov	r0, r3
80022b74:	ebfff7e4 	bl	80020b0c <bread>
80022b78:	e50b0008 	str	r0, [fp, #-8]
80022b7c:	e51b3008 	ldr	r3, [fp, #-8]
80022b80:	e2833018 	add	r3, r3, #24
80022b84:	e3a02c02 	mov	r2, #512	; 0x200
80022b88:	e3a01000 	mov	r1, #0
80022b8c:	e1a00003 	mov	r0, r3
80022b90:	ebfff51a 	bl	80020000 <memset>
80022b94:	e51b0008 	ldr	r0, [fp, #-8]
80022b98:	eb000681 	bl	800245a4 <log_write>
80022b9c:	e51b0008 	ldr	r0, [fp, #-8]
80022ba0:	ebfff803 	bl	80020bb4 <brelse>
80022ba4:	e1a00000 	nop			; (mov r0, r0)
80022ba8:	e24bd004 	sub	sp, fp, #4
80022bac:	e8bd8800 	pop	{fp, pc}

80022bb0 <balloc>:
80022bb0:	e92d4800 	push	{fp, lr}
80022bb4:	e28db004 	add	fp, sp, #4
80022bb8:	e24dd028 	sub	sp, sp, #40	; 0x28
80022bbc:	e50b0028 	str	r0, [fp, #-40]	; 0xffffffd8
80022bc0:	e3a03000 	mov	r3, #0
80022bc4:	e50b3010 	str	r3, [fp, #-16]
80022bc8:	e51b3028 	ldr	r3, [fp, #-40]	; 0xffffffd8
80022bcc:	e24b2024 	sub	r2, fp, #36	; 0x24
80022bd0:	e1a01002 	mov	r1, r2
80022bd4:	e1a00003 	mov	r0, r3
80022bd8:	ebffffc7 	bl	80022afc <readsb>
80022bdc:	e3a03000 	mov	r3, #0
80022be0:	e50b3008 	str	r3, [fp, #-8]
80022be4:	ea00005c 	b	80022d5c <balloc+0x1ac>
80022be8:	e51b3008 	ldr	r3, [fp, #-8]
80022bec:	e2832eff 	add	r2, r3, #4080	; 0xff0
80022bf0:	e282200f 	add	r2, r2, #15
80022bf4:	e3530000 	cmp	r3, #0
80022bf8:	b1a03002 	movlt	r3, r2
80022bfc:	a1a03003 	movge	r3, r3
80022c00:	e1a03643 	asr	r3, r3, #12
80022c04:	e1a02003 	mov	r2, r3
80022c08:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
80022c0c:	e1a031a3 	lsr	r3, r3, #3
80022c10:	e0823003 	add	r3, r2, r3
80022c14:	e2833003 	add	r3, r3, #3
80022c18:	e1a01003 	mov	r1, r3
80022c1c:	e51b0028 	ldr	r0, [fp, #-40]	; 0xffffffd8
80022c20:	ebfff7b9 	bl	80020b0c <bread>
80022c24:	e50b0010 	str	r0, [fp, #-16]
80022c28:	e3a03000 	mov	r3, #0
80022c2c:	e50b300c 	str	r3, [fp, #-12]
80022c30:	ea00003a 	b	80022d20 <balloc+0x170>
80022c34:	e51b300c 	ldr	r3, [fp, #-12]
80022c38:	e2732000 	rsbs	r2, r3, #0
80022c3c:	e2033007 	and	r3, r3, #7
80022c40:	e2022007 	and	r2, r2, #7
80022c44:	52623000 	rsbpl	r3, r2, #0
80022c48:	e3a02001 	mov	r2, #1
80022c4c:	e1a03312 	lsl	r3, r2, r3
80022c50:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
80022c54:	e51b300c 	ldr	r3, [fp, #-12]
80022c58:	e2832007 	add	r2, r3, #7
80022c5c:	e3530000 	cmp	r3, #0
80022c60:	b1a03002 	movlt	r3, r2
80022c64:	a1a03003 	movge	r3, r3
80022c68:	e1a031c3 	asr	r3, r3, #3
80022c6c:	e1a02003 	mov	r2, r3
80022c70:	e51b3010 	ldr	r3, [fp, #-16]
80022c74:	e0833002 	add	r3, r3, r2
80022c78:	e5d33018 	ldrb	r3, [r3, #24]
80022c7c:	e1a02003 	mov	r2, r3
80022c80:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
80022c84:	e0033002 	and	r3, r3, r2
80022c88:	e3530000 	cmp	r3, #0
80022c8c:	1a000020 	bne	80022d14 <balloc+0x164>
80022c90:	e51b300c 	ldr	r3, [fp, #-12]
80022c94:	e2832007 	add	r2, r3, #7
80022c98:	e3530000 	cmp	r3, #0
80022c9c:	b1a03002 	movlt	r3, r2
80022ca0:	a1a03003 	movge	r3, r3
80022ca4:	e1a031c3 	asr	r3, r3, #3
80022ca8:	e51b2010 	ldr	r2, [fp, #-16]
80022cac:	e0822003 	add	r2, r2, r3
80022cb0:	e5d22018 	ldrb	r2, [r2, #24]
80022cb4:	e6af1072 	sxtb	r1, r2
80022cb8:	e51b2014 	ldr	r2, [fp, #-20]	; 0xffffffec
80022cbc:	e6af2072 	sxtb	r2, r2
80022cc0:	e1812002 	orr	r2, r1, r2
80022cc4:	e6af2072 	sxtb	r2, r2
80022cc8:	e6ef1072 	uxtb	r1, r2
80022ccc:	e51b2010 	ldr	r2, [fp, #-16]
80022cd0:	e0823003 	add	r3, r2, r3
80022cd4:	e1a02001 	mov	r2, r1
80022cd8:	e5c32018 	strb	r2, [r3, #24]
80022cdc:	e51b0010 	ldr	r0, [fp, #-16]
80022ce0:	eb00062f 	bl	800245a4 <log_write>
80022ce4:	e51b0010 	ldr	r0, [fp, #-16]
80022ce8:	ebfff7b1 	bl	80020bb4 <brelse>
80022cec:	e51b0028 	ldr	r0, [fp, #-40]	; 0xffffffd8
80022cf0:	e51b2008 	ldr	r2, [fp, #-8]
80022cf4:	e51b300c 	ldr	r3, [fp, #-12]
80022cf8:	e0823003 	add	r3, r2, r3
80022cfc:	e1a01003 	mov	r1, r3
80022d00:	ebffff92 	bl	80022b50 <bzero>
80022d04:	e51b2008 	ldr	r2, [fp, #-8]
80022d08:	e51b300c 	ldr	r3, [fp, #-12]
80022d0c:	e0823003 	add	r3, r2, r3
80022d10:	ea000017 	b	80022d74 <balloc+0x1c4>
80022d14:	e51b300c 	ldr	r3, [fp, #-12]
80022d18:	e2833001 	add	r3, r3, #1
80022d1c:	e50b300c 	str	r3, [fp, #-12]
80022d20:	e51b300c 	ldr	r3, [fp, #-12]
80022d24:	e3530a01 	cmp	r3, #4096	; 0x1000
80022d28:	aa000006 	bge	80022d48 <balloc+0x198>
80022d2c:	e51b2008 	ldr	r2, [fp, #-8]
80022d30:	e51b300c 	ldr	r3, [fp, #-12]
80022d34:	e0823003 	add	r3, r2, r3
80022d38:	e1a02003 	mov	r2, r3
80022d3c:	e51b3024 	ldr	r3, [fp, #-36]	; 0xffffffdc
80022d40:	e1520003 	cmp	r2, r3
80022d44:	3affffba 	bcc	80022c34 <balloc+0x84>
80022d48:	e51b0010 	ldr	r0, [fp, #-16]
80022d4c:	ebfff798 	bl	80020bb4 <brelse>
80022d50:	e51b3008 	ldr	r3, [fp, #-8]
80022d54:	e2833a01 	add	r3, r3, #4096	; 0x1000
80022d58:	e50b3008 	str	r3, [fp, #-8]
80022d5c:	e51b2024 	ldr	r2, [fp, #-36]	; 0xffffffdc
80022d60:	e51b3008 	ldr	r3, [fp, #-8]
80022d64:	e1520003 	cmp	r2, r3
80022d68:	8affff9e 	bhi	80022be8 <balloc+0x38>
80022d6c:	e59f000c 	ldr	r0, [pc, #12]	; 80022d80 <balloc+0x1d0>
80022d70:	ebfffb65 	bl	80021b0c <panic>
80022d74:	e1a00003 	mov	r0, r3
80022d78:	e24bd004 	sub	sp, fp, #4
80022d7c:	e8bd8800 	pop	{fp, pc}
80022d80:	800291fc 	.word	0x800291fc

80022d84 <bfree>:
80022d84:	e92d4800 	push	{fp, lr}
80022d88:	e28db004 	add	fp, sp, #4
80022d8c:	e24dd028 	sub	sp, sp, #40	; 0x28
80022d90:	e50b0028 	str	r0, [fp, #-40]	; 0xffffffd8
80022d94:	e50b102c 	str	r1, [fp, #-44]	; 0xffffffd4
80022d98:	e24b3020 	sub	r3, fp, #32
80022d9c:	e1a01003 	mov	r1, r3
80022da0:	e51b0028 	ldr	r0, [fp, #-40]	; 0xffffffd8
80022da4:	ebffff54 	bl	80022afc <readsb>
80022da8:	e51b0028 	ldr	r0, [fp, #-40]	; 0xffffffd8
80022dac:	e51b302c 	ldr	r3, [fp, #-44]	; 0xffffffd4
80022db0:	e1a02623 	lsr	r2, r3, #12
80022db4:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
80022db8:	e1a031a3 	lsr	r3, r3, #3
80022dbc:	e0823003 	add	r3, r2, r3
80022dc0:	e2833003 	add	r3, r3, #3
80022dc4:	e1a01003 	mov	r1, r3
80022dc8:	ebfff74f 	bl	80020b0c <bread>
80022dcc:	e50b0008 	str	r0, [fp, #-8]
80022dd0:	e51b302c 	ldr	r3, [fp, #-44]	; 0xffffffd4
80022dd4:	e1a03a03 	lsl	r3, r3, #20
80022dd8:	e1a03a23 	lsr	r3, r3, #20
80022ddc:	e50b300c 	str	r3, [fp, #-12]
80022de0:	e51b300c 	ldr	r3, [fp, #-12]
80022de4:	e2732000 	rsbs	r2, r3, #0
80022de8:	e2033007 	and	r3, r3, #7
80022dec:	e2022007 	and	r2, r2, #7
80022df0:	52623000 	rsbpl	r3, r2, #0
80022df4:	e3a02001 	mov	r2, #1
80022df8:	e1a03312 	lsl	r3, r2, r3
80022dfc:	e50b3010 	str	r3, [fp, #-16]
80022e00:	e51b300c 	ldr	r3, [fp, #-12]
80022e04:	e2832007 	add	r2, r3, #7
80022e08:	e3530000 	cmp	r3, #0
80022e0c:	b1a03002 	movlt	r3, r2
80022e10:	a1a03003 	movge	r3, r3
80022e14:	e1a031c3 	asr	r3, r3, #3
80022e18:	e1a02003 	mov	r2, r3
80022e1c:	e51b3008 	ldr	r3, [fp, #-8]
80022e20:	e0833002 	add	r3, r3, r2
80022e24:	e5d33018 	ldrb	r3, [r3, #24]
80022e28:	e1a02003 	mov	r2, r3
80022e2c:	e51b3010 	ldr	r3, [fp, #-16]
80022e30:	e0033002 	and	r3, r3, r2
80022e34:	e3530000 	cmp	r3, #0
80022e38:	1a000001 	bne	80022e44 <bfree+0xc0>
80022e3c:	e59f0070 	ldr	r0, [pc, #112]	; 80022eb4 <bfree+0x130>
80022e40:	ebfffb31 	bl	80021b0c <panic>
80022e44:	e51b300c 	ldr	r3, [fp, #-12]
80022e48:	e2832007 	add	r2, r3, #7
80022e4c:	e3530000 	cmp	r3, #0
80022e50:	b1a03002 	movlt	r3, r2
80022e54:	a1a03003 	movge	r3, r3
80022e58:	e1a031c3 	asr	r3, r3, #3
80022e5c:	e51b2008 	ldr	r2, [fp, #-8]
80022e60:	e0822003 	add	r2, r2, r3
80022e64:	e5d22018 	ldrb	r2, [r2, #24]
80022e68:	e6af1072 	sxtb	r1, r2
80022e6c:	e51b2010 	ldr	r2, [fp, #-16]
80022e70:	e6af2072 	sxtb	r2, r2
80022e74:	e1e02002 	mvn	r2, r2
80022e78:	e6af2072 	sxtb	r2, r2
80022e7c:	e0022001 	and	r2, r2, r1
80022e80:	e6af2072 	sxtb	r2, r2
80022e84:	e6ef1072 	uxtb	r1, r2
80022e88:	e51b2008 	ldr	r2, [fp, #-8]
80022e8c:	e0823003 	add	r3, r2, r3
80022e90:	e1a02001 	mov	r2, r1
80022e94:	e5c32018 	strb	r2, [r3, #24]
80022e98:	e51b0008 	ldr	r0, [fp, #-8]
80022e9c:	eb0005c0 	bl	800245a4 <log_write>
80022ea0:	e51b0008 	ldr	r0, [fp, #-8]
80022ea4:	ebfff742 	bl	80020bb4 <brelse>
80022ea8:	e1a00000 	nop			; (mov r0, r0)
80022eac:	e24bd004 	sub	sp, fp, #4
80022eb0:	e8bd8800 	pop	{fp, pc}
80022eb4:	80029214 	.word	0x80029214

80022eb8 <iinit>:
80022eb8:	e92d4800 	push	{fp, lr}
80022ebc:	e28db004 	add	fp, sp, #4
80022ec0:	e59f100c 	ldr	r1, [pc, #12]	; 80022ed4 <iinit+0x1c>
80022ec4:	e59f000c 	ldr	r0, [pc, #12]	; 80022ed8 <iinit+0x20>
80022ec8:	eb000bbc 	bl	80025dc0 <initlock>
80022ecc:	e1a00000 	nop			; (mov r0, r0)
80022ed0:	e8bd8800 	pop	{fp, pc}
80022ed4:	80029228 	.word	0x80029228
80022ed8:	800ac6f4 	.word	0x800ac6f4

80022edc <ialloc>:
80022edc:	e92d4800 	push	{fp, lr}
80022ee0:	e28db004 	add	fp, sp, #4
80022ee4:	e24dd028 	sub	sp, sp, #40	; 0x28
80022ee8:	e50b0028 	str	r0, [fp, #-40]	; 0xffffffd8
80022eec:	e1a03001 	mov	r3, r1
80022ef0:	e14b32ba 	strh	r3, [fp, #-42]	; 0xffffffd6
80022ef4:	e51b3028 	ldr	r3, [fp, #-40]	; 0xffffffd8
80022ef8:	e24b2020 	sub	r2, fp, #32
80022efc:	e1a01002 	mov	r1, r2
80022f00:	e1a00003 	mov	r0, r3
80022f04:	ebfffefc 	bl	80022afc <readsb>
80022f08:	e3a03001 	mov	r3, #1
80022f0c:	e50b3008 	str	r3, [fp, #-8]
80022f10:	ea000027 	b	80022fb4 <ialloc+0xd8>
80022f14:	e51b3008 	ldr	r3, [fp, #-8]
80022f18:	e1a031a3 	lsr	r3, r3, #3
80022f1c:	e2833002 	add	r3, r3, #2
80022f20:	e1a01003 	mov	r1, r3
80022f24:	e51b0028 	ldr	r0, [fp, #-40]	; 0xffffffd8
80022f28:	ebfff6f7 	bl	80020b0c <bread>
80022f2c:	e50b000c 	str	r0, [fp, #-12]
80022f30:	e51b300c 	ldr	r3, [fp, #-12]
80022f34:	e2832018 	add	r2, r3, #24
80022f38:	e51b3008 	ldr	r3, [fp, #-8]
80022f3c:	e2033007 	and	r3, r3, #7
80022f40:	e1a03303 	lsl	r3, r3, #6
80022f44:	e0823003 	add	r3, r2, r3
80022f48:	e50b3010 	str	r3, [fp, #-16]
80022f4c:	e51b3010 	ldr	r3, [fp, #-16]
80022f50:	e1d330f0 	ldrsh	r3, [r3]
80022f54:	e3530000 	cmp	r3, #0
80022f58:	1a000010 	bne	80022fa0 <ialloc+0xc4>
80022f5c:	e3a02040 	mov	r2, #64	; 0x40
80022f60:	e3a01000 	mov	r1, #0
80022f64:	e51b0010 	ldr	r0, [fp, #-16]
80022f68:	ebfff424 	bl	80020000 <memset>
80022f6c:	e51b3010 	ldr	r3, [fp, #-16]
80022f70:	e15b22ba 	ldrh	r2, [fp, #-42]	; 0xffffffd6
80022f74:	e1c320b0 	strh	r2, [r3]
80022f78:	e51b000c 	ldr	r0, [fp, #-12]
80022f7c:	eb000588 	bl	800245a4 <log_write>
80022f80:	e51b000c 	ldr	r0, [fp, #-12]
80022f84:	ebfff70a 	bl	80020bb4 <brelse>
80022f88:	e51b3008 	ldr	r3, [fp, #-8]
80022f8c:	e1a01003 	mov	r1, r3
80022f90:	e51b0028 	ldr	r0, [fp, #-40]	; 0xffffffd8
80022f94:	eb000048 	bl	800230bc <iget>
80022f98:	e1a03000 	mov	r3, r0
80022f9c:	ea00000a 	b	80022fcc <ialloc+0xf0>
80022fa0:	e51b000c 	ldr	r0, [fp, #-12]
80022fa4:	ebfff702 	bl	80020bb4 <brelse>
80022fa8:	e51b3008 	ldr	r3, [fp, #-8]
80022fac:	e2833001 	add	r3, r3, #1
80022fb0:	e50b3008 	str	r3, [fp, #-8]
80022fb4:	e51b2018 	ldr	r2, [fp, #-24]	; 0xffffffe8
80022fb8:	e51b3008 	ldr	r3, [fp, #-8]
80022fbc:	e1520003 	cmp	r2, r3
80022fc0:	8affffd3 	bhi	80022f14 <ialloc+0x38>
80022fc4:	e59f000c 	ldr	r0, [pc, #12]	; 80022fd8 <ialloc+0xfc>
80022fc8:	ebfffacf 	bl	80021b0c <panic>
80022fcc:	e1a00003 	mov	r0, r3
80022fd0:	e24bd004 	sub	sp, fp, #4
80022fd4:	e8bd8800 	pop	{fp, pc}
80022fd8:	80029230 	.word	0x80029230

80022fdc <iupdate>:
80022fdc:	e92d4800 	push	{fp, lr}
80022fe0:	e28db004 	add	fp, sp, #4
80022fe4:	e24dd010 	sub	sp, sp, #16
80022fe8:	e50b0010 	str	r0, [fp, #-16]
80022fec:	e51b3010 	ldr	r3, [fp, #-16]
80022ff0:	e5932000 	ldr	r2, [r3]
80022ff4:	e51b3010 	ldr	r3, [fp, #-16]
80022ff8:	e5933004 	ldr	r3, [r3, #4]
80022ffc:	e1a031a3 	lsr	r3, r3, #3
80023000:	e2833002 	add	r3, r3, #2
80023004:	e1a01003 	mov	r1, r3
80023008:	e1a00002 	mov	r0, r2
8002300c:	ebfff6be 	bl	80020b0c <bread>
80023010:	e50b0008 	str	r0, [fp, #-8]
80023014:	e51b3008 	ldr	r3, [fp, #-8]
80023018:	e2832018 	add	r2, r3, #24
8002301c:	e51b3010 	ldr	r3, [fp, #-16]
80023020:	e5933004 	ldr	r3, [r3, #4]
80023024:	e2033007 	and	r3, r3, #7
80023028:	e1a03303 	lsl	r3, r3, #6
8002302c:	e0823003 	add	r3, r2, r3
80023030:	e50b300c 	str	r3, [fp, #-12]
80023034:	e51b3010 	ldr	r3, [fp, #-16]
80023038:	e1d321f0 	ldrsh	r2, [r3, #16]
8002303c:	e51b300c 	ldr	r3, [fp, #-12]
80023040:	e1c320b0 	strh	r2, [r3]
80023044:	e51b3010 	ldr	r3, [fp, #-16]
80023048:	e1d321f2 	ldrsh	r2, [r3, #18]
8002304c:	e51b300c 	ldr	r3, [fp, #-12]
80023050:	e1c320b2 	strh	r2, [r3, #2]
80023054:	e51b3010 	ldr	r3, [fp, #-16]
80023058:	e1d321f4 	ldrsh	r2, [r3, #20]
8002305c:	e51b300c 	ldr	r3, [fp, #-12]
80023060:	e1c320b4 	strh	r2, [r3, #4]
80023064:	e51b3010 	ldr	r3, [fp, #-16]
80023068:	e1d321f6 	ldrsh	r2, [r3, #22]
8002306c:	e51b300c 	ldr	r3, [fp, #-12]
80023070:	e1c320b6 	strh	r2, [r3, #6]
80023074:	e51b3010 	ldr	r3, [fp, #-16]
80023078:	e5932018 	ldr	r2, [r3, #24]
8002307c:	e51b300c 	ldr	r3, [fp, #-12]
80023080:	e5832008 	str	r2, [r3, #8]
80023084:	e51b300c 	ldr	r3, [fp, #-12]
80023088:	e283000c 	add	r0, r3, #12
8002308c:	e51b3010 	ldr	r3, [fp, #-16]
80023090:	e283301c 	add	r3, r3, #28
80023094:	e3a02034 	mov	r2, #52	; 0x34
80023098:	e1a01003 	mov	r1, r3
8002309c:	ebfff448 	bl	800201c4 <memmove>
800230a0:	e51b0008 	ldr	r0, [fp, #-8]
800230a4:	eb00053e 	bl	800245a4 <log_write>
800230a8:	e51b0008 	ldr	r0, [fp, #-8]
800230ac:	ebfff6c0 	bl	80020bb4 <brelse>
800230b0:	e1a00000 	nop			; (mov r0, r0)
800230b4:	e24bd004 	sub	sp, fp, #4
800230b8:	e8bd8800 	pop	{fp, pc}

800230bc <iget>:
800230bc:	e92d4800 	push	{fp, lr}
800230c0:	e28db004 	add	fp, sp, #4
800230c4:	e24dd010 	sub	sp, sp, #16
800230c8:	e50b0010 	str	r0, [fp, #-16]
800230cc:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
800230d0:	e59f0114 	ldr	r0, [pc, #276]	; 800231ec <iget+0x130>
800230d4:	eb000b4b 	bl	80025e08 <acquire>
800230d8:	e3a03000 	mov	r3, #0
800230dc:	e50b300c 	str	r3, [fp, #-12]
800230e0:	e59f3108 	ldr	r3, [pc, #264]	; 800231f0 <iget+0x134>
800230e4:	e50b3008 	str	r3, [fp, #-8]
800230e8:	ea000022 	b	80023178 <iget+0xbc>
800230ec:	e51b3008 	ldr	r3, [fp, #-8]
800230f0:	e5933008 	ldr	r3, [r3, #8]
800230f4:	e3530000 	cmp	r3, #0
800230f8:	da000012 	ble	80023148 <iget+0x8c>
800230fc:	e51b3008 	ldr	r3, [fp, #-8]
80023100:	e5933000 	ldr	r3, [r3]
80023104:	e51b2010 	ldr	r2, [fp, #-16]
80023108:	e1520003 	cmp	r2, r3
8002310c:	1a00000d 	bne	80023148 <iget+0x8c>
80023110:	e51b3008 	ldr	r3, [fp, #-8]
80023114:	e5933004 	ldr	r3, [r3, #4]
80023118:	e51b2014 	ldr	r2, [fp, #-20]	; 0xffffffec
8002311c:	e1520003 	cmp	r2, r3
80023120:	1a000008 	bne	80023148 <iget+0x8c>
80023124:	e51b3008 	ldr	r3, [fp, #-8]
80023128:	e5933008 	ldr	r3, [r3, #8]
8002312c:	e2832001 	add	r2, r3, #1
80023130:	e51b3008 	ldr	r3, [fp, #-8]
80023134:	e5832008 	str	r2, [r3, #8]
80023138:	e59f00ac 	ldr	r0, [pc, #172]	; 800231ec <iget+0x130>
8002313c:	eb000b3c 	bl	80025e34 <release>
80023140:	e51b3008 	ldr	r3, [fp, #-8]
80023144:	ea000025 	b	800231e0 <iget+0x124>
80023148:	e51b300c 	ldr	r3, [fp, #-12]
8002314c:	e3530000 	cmp	r3, #0
80023150:	1a000005 	bne	8002316c <iget+0xb0>
80023154:	e51b3008 	ldr	r3, [fp, #-8]
80023158:	e5933008 	ldr	r3, [r3, #8]
8002315c:	e3530000 	cmp	r3, #0
80023160:	1a000001 	bne	8002316c <iget+0xb0>
80023164:	e51b3008 	ldr	r3, [fp, #-8]
80023168:	e50b300c 	str	r3, [fp, #-12]
8002316c:	e51b3008 	ldr	r3, [fp, #-8]
80023170:	e2833050 	add	r3, r3, #80	; 0x50
80023174:	e50b3008 	str	r3, [fp, #-8]
80023178:	e51b3008 	ldr	r3, [fp, #-8]
8002317c:	e59f2070 	ldr	r2, [pc, #112]	; 800231f4 <iget+0x138>
80023180:	e1530002 	cmp	r3, r2
80023184:	3affffd8 	bcc	800230ec <iget+0x30>
80023188:	e51b300c 	ldr	r3, [fp, #-12]
8002318c:	e3530000 	cmp	r3, #0
80023190:	1a000001 	bne	8002319c <iget+0xe0>
80023194:	e59f005c 	ldr	r0, [pc, #92]	; 800231f8 <iget+0x13c>
80023198:	ebfffa5b 	bl	80021b0c <panic>
8002319c:	e51b300c 	ldr	r3, [fp, #-12]
800231a0:	e50b3008 	str	r3, [fp, #-8]
800231a4:	e51b3008 	ldr	r3, [fp, #-8]
800231a8:	e51b2010 	ldr	r2, [fp, #-16]
800231ac:	e5832000 	str	r2, [r3]
800231b0:	e51b3008 	ldr	r3, [fp, #-8]
800231b4:	e51b2014 	ldr	r2, [fp, #-20]	; 0xffffffec
800231b8:	e5832004 	str	r2, [r3, #4]
800231bc:	e51b3008 	ldr	r3, [fp, #-8]
800231c0:	e3a02001 	mov	r2, #1
800231c4:	e5832008 	str	r2, [r3, #8]
800231c8:	e51b3008 	ldr	r3, [fp, #-8]
800231cc:	e3a02000 	mov	r2, #0
800231d0:	e583200c 	str	r2, [r3, #12]
800231d4:	e59f0010 	ldr	r0, [pc, #16]	; 800231ec <iget+0x130>
800231d8:	eb000b15 	bl	80025e34 <release>
800231dc:	e51b3008 	ldr	r3, [fp, #-8]
800231e0:	e1a00003 	mov	r0, r3
800231e4:	e24bd004 	sub	sp, fp, #4
800231e8:	e8bd8800 	pop	{fp, pc}
800231ec:	800ac6f4 	.word	0x800ac6f4
800231f0:	800ac728 	.word	0x800ac728
800231f4:	800ad6c8 	.word	0x800ad6c8
800231f8:	80029244 	.word	0x80029244

800231fc <idup>:
800231fc:	e92d4800 	push	{fp, lr}
80023200:	e28db004 	add	fp, sp, #4
80023204:	e24dd008 	sub	sp, sp, #8
80023208:	e50b0008 	str	r0, [fp, #-8]
8002320c:	e59f002c 	ldr	r0, [pc, #44]	; 80023240 <idup+0x44>
80023210:	eb000afc 	bl	80025e08 <acquire>
80023214:	e51b3008 	ldr	r3, [fp, #-8]
80023218:	e5933008 	ldr	r3, [r3, #8]
8002321c:	e2832001 	add	r2, r3, #1
80023220:	e51b3008 	ldr	r3, [fp, #-8]
80023224:	e5832008 	str	r2, [r3, #8]
80023228:	e59f0010 	ldr	r0, [pc, #16]	; 80023240 <idup+0x44>
8002322c:	eb000b00 	bl	80025e34 <release>
80023230:	e51b3008 	ldr	r3, [fp, #-8]
80023234:	e1a00003 	mov	r0, r3
80023238:	e24bd004 	sub	sp, fp, #4
8002323c:	e8bd8800 	pop	{fp, pc}
80023240:	800ac6f4 	.word	0x800ac6f4

80023244 <ilock>:
80023244:	e92d4800 	push	{fp, lr}
80023248:	e28db004 	add	fp, sp, #4
8002324c:	e24dd010 	sub	sp, sp, #16
80023250:	e50b0010 	str	r0, [fp, #-16]
80023254:	e51b3010 	ldr	r3, [fp, #-16]
80023258:	e3530000 	cmp	r3, #0
8002325c:	0a000003 	beq	80023270 <ilock+0x2c>
80023260:	e51b3010 	ldr	r3, [fp, #-16]
80023264:	e5933008 	ldr	r3, [r3, #8]
80023268:	e3530000 	cmp	r3, #0
8002326c:	ca000001 	bgt	80023278 <ilock+0x34>
80023270:	e59f0150 	ldr	r0, [pc, #336]	; 800233c8 <ilock+0x184>
80023274:	ebfffa24 	bl	80021b0c <panic>
80023278:	e59f014c 	ldr	r0, [pc, #332]	; 800233cc <ilock+0x188>
8002327c:	eb000ae1 	bl	80025e08 <acquire>
80023280:	ea000002 	b	80023290 <ilock+0x4c>
80023284:	e59f1140 	ldr	r1, [pc, #320]	; 800233cc <ilock+0x188>
80023288:	e51b0010 	ldr	r0, [fp, #-16]
8002328c:	eb0009b9 	bl	80025978 <sleep>
80023290:	e51b3010 	ldr	r3, [fp, #-16]
80023294:	e593300c 	ldr	r3, [r3, #12]
80023298:	e2033001 	and	r3, r3, #1
8002329c:	e3530000 	cmp	r3, #0
800232a0:	1afffff7 	bne	80023284 <ilock+0x40>
800232a4:	e51b3010 	ldr	r3, [fp, #-16]
800232a8:	e593300c 	ldr	r3, [r3, #12]
800232ac:	e3832001 	orr	r2, r3, #1
800232b0:	e51b3010 	ldr	r3, [fp, #-16]
800232b4:	e583200c 	str	r2, [r3, #12]
800232b8:	e59f010c 	ldr	r0, [pc, #268]	; 800233cc <ilock+0x188>
800232bc:	eb000adc 	bl	80025e34 <release>
800232c0:	e51b3010 	ldr	r3, [fp, #-16]
800232c4:	e593300c 	ldr	r3, [r3, #12]
800232c8:	e2033002 	and	r3, r3, #2
800232cc:	e3530000 	cmp	r3, #0
800232d0:	1a000039 	bne	800233bc <ilock+0x178>
800232d4:	e51b3010 	ldr	r3, [fp, #-16]
800232d8:	e5932000 	ldr	r2, [r3]
800232dc:	e51b3010 	ldr	r3, [fp, #-16]
800232e0:	e5933004 	ldr	r3, [r3, #4]
800232e4:	e1a031a3 	lsr	r3, r3, #3
800232e8:	e2833002 	add	r3, r3, #2
800232ec:	e1a01003 	mov	r1, r3
800232f0:	e1a00002 	mov	r0, r2
800232f4:	ebfff604 	bl	80020b0c <bread>
800232f8:	e50b0008 	str	r0, [fp, #-8]
800232fc:	e51b3008 	ldr	r3, [fp, #-8]
80023300:	e2832018 	add	r2, r3, #24
80023304:	e51b3010 	ldr	r3, [fp, #-16]
80023308:	e5933004 	ldr	r3, [r3, #4]
8002330c:	e2033007 	and	r3, r3, #7
80023310:	e1a03303 	lsl	r3, r3, #6
80023314:	e0823003 	add	r3, r2, r3
80023318:	e50b300c 	str	r3, [fp, #-12]
8002331c:	e51b300c 	ldr	r3, [fp, #-12]
80023320:	e1d320f0 	ldrsh	r2, [r3]
80023324:	e51b3010 	ldr	r3, [fp, #-16]
80023328:	e1c321b0 	strh	r2, [r3, #16]
8002332c:	e51b300c 	ldr	r3, [fp, #-12]
80023330:	e1d320f2 	ldrsh	r2, [r3, #2]
80023334:	e51b3010 	ldr	r3, [fp, #-16]
80023338:	e1c321b2 	strh	r2, [r3, #18]
8002333c:	e51b300c 	ldr	r3, [fp, #-12]
80023340:	e1d320f4 	ldrsh	r2, [r3, #4]
80023344:	e51b3010 	ldr	r3, [fp, #-16]
80023348:	e1c321b4 	strh	r2, [r3, #20]
8002334c:	e51b300c 	ldr	r3, [fp, #-12]
80023350:	e1d320f6 	ldrsh	r2, [r3, #6]
80023354:	e51b3010 	ldr	r3, [fp, #-16]
80023358:	e1c321b6 	strh	r2, [r3, #22]
8002335c:	e51b300c 	ldr	r3, [fp, #-12]
80023360:	e5932008 	ldr	r2, [r3, #8]
80023364:	e51b3010 	ldr	r3, [fp, #-16]
80023368:	e5832018 	str	r2, [r3, #24]
8002336c:	e51b3010 	ldr	r3, [fp, #-16]
80023370:	e283001c 	add	r0, r3, #28
80023374:	e51b300c 	ldr	r3, [fp, #-12]
80023378:	e283300c 	add	r3, r3, #12
8002337c:	e3a02034 	mov	r2, #52	; 0x34
80023380:	e1a01003 	mov	r1, r3
80023384:	ebfff38e 	bl	800201c4 <memmove>
80023388:	e51b0008 	ldr	r0, [fp, #-8]
8002338c:	ebfff608 	bl	80020bb4 <brelse>
80023390:	e51b3010 	ldr	r3, [fp, #-16]
80023394:	e593300c 	ldr	r3, [r3, #12]
80023398:	e3832002 	orr	r2, r3, #2
8002339c:	e51b3010 	ldr	r3, [fp, #-16]
800233a0:	e583200c 	str	r2, [r3, #12]
800233a4:	e51b3010 	ldr	r3, [fp, #-16]
800233a8:	e1d331f0 	ldrsh	r3, [r3, #16]
800233ac:	e3530000 	cmp	r3, #0
800233b0:	1a000001 	bne	800233bc <ilock+0x178>
800233b4:	e59f0014 	ldr	r0, [pc, #20]	; 800233d0 <ilock+0x18c>
800233b8:	ebfff9d3 	bl	80021b0c <panic>
800233bc:	e1a00000 	nop			; (mov r0, r0)
800233c0:	e24bd004 	sub	sp, fp, #4
800233c4:	e8bd8800 	pop	{fp, pc}
800233c8:	80029254 	.word	0x80029254
800233cc:	800ac6f4 	.word	0x800ac6f4
800233d0:	8002925c 	.word	0x8002925c

800233d4 <iunlock>:
800233d4:	e92d4800 	push	{fp, lr}
800233d8:	e28db004 	add	fp, sp, #4
800233dc:	e24dd008 	sub	sp, sp, #8
800233e0:	e50b0008 	str	r0, [fp, #-8]
800233e4:	e51b3008 	ldr	r3, [fp, #-8]
800233e8:	e3530000 	cmp	r3, #0
800233ec:	0a000008 	beq	80023414 <iunlock+0x40>
800233f0:	e51b3008 	ldr	r3, [fp, #-8]
800233f4:	e593300c 	ldr	r3, [r3, #12]
800233f8:	e2033001 	and	r3, r3, #1
800233fc:	e3530000 	cmp	r3, #0
80023400:	0a000003 	beq	80023414 <iunlock+0x40>
80023404:	e51b3008 	ldr	r3, [fp, #-8]
80023408:	e5933008 	ldr	r3, [r3, #8]
8002340c:	e3530000 	cmp	r3, #0
80023410:	ca000001 	bgt	8002341c <iunlock+0x48>
80023414:	e59f0038 	ldr	r0, [pc, #56]	; 80023454 <iunlock+0x80>
80023418:	ebfff9bb 	bl	80021b0c <panic>
8002341c:	e59f0034 	ldr	r0, [pc, #52]	; 80023458 <iunlock+0x84>
80023420:	eb000a78 	bl	80025e08 <acquire>
80023424:	e51b3008 	ldr	r3, [fp, #-8]
80023428:	e593300c 	ldr	r3, [r3, #12]
8002342c:	e3c32001 	bic	r2, r3, #1
80023430:	e51b3008 	ldr	r3, [fp, #-8]
80023434:	e583200c 	str	r2, [r3, #12]
80023438:	e51b0008 	ldr	r0, [fp, #-8]
8002343c:	eb0009a2 	bl	80025acc <wakeup>
80023440:	e59f0010 	ldr	r0, [pc, #16]	; 80023458 <iunlock+0x84>
80023444:	eb000a7a 	bl	80025e34 <release>
80023448:	e1a00000 	nop			; (mov r0, r0)
8002344c:	e24bd004 	sub	sp, fp, #4
80023450:	e8bd8800 	pop	{fp, pc}
80023454:	8002926c 	.word	0x8002926c
80023458:	800ac6f4 	.word	0x800ac6f4

8002345c <iput>:
8002345c:	e92d4800 	push	{fp, lr}
80023460:	e28db004 	add	fp, sp, #4
80023464:	e24dd008 	sub	sp, sp, #8
80023468:	e50b0008 	str	r0, [fp, #-8]
8002346c:	e59f00cc 	ldr	r0, [pc, #204]	; 80023540 <iput+0xe4>
80023470:	eb000a64 	bl	80025e08 <acquire>
80023474:	e51b3008 	ldr	r3, [fp, #-8]
80023478:	e5933008 	ldr	r3, [r3, #8]
8002347c:	e3530001 	cmp	r3, #1
80023480:	1a000024 	bne	80023518 <iput+0xbc>
80023484:	e51b3008 	ldr	r3, [fp, #-8]
80023488:	e593300c 	ldr	r3, [r3, #12]
8002348c:	e2033002 	and	r3, r3, #2
80023490:	e3530000 	cmp	r3, #0
80023494:	0a00001f 	beq	80023518 <iput+0xbc>
80023498:	e51b3008 	ldr	r3, [fp, #-8]
8002349c:	e1d331f6 	ldrsh	r3, [r3, #22]
800234a0:	e3530000 	cmp	r3, #0
800234a4:	1a00001b 	bne	80023518 <iput+0xbc>
800234a8:	e51b3008 	ldr	r3, [fp, #-8]
800234ac:	e593300c 	ldr	r3, [r3, #12]
800234b0:	e2033001 	and	r3, r3, #1
800234b4:	e3530000 	cmp	r3, #0
800234b8:	0a000001 	beq	800234c4 <iput+0x68>
800234bc:	e59f0080 	ldr	r0, [pc, #128]	; 80023544 <iput+0xe8>
800234c0:	ebfff991 	bl	80021b0c <panic>
800234c4:	e51b3008 	ldr	r3, [fp, #-8]
800234c8:	e593300c 	ldr	r3, [r3, #12]
800234cc:	e3832001 	orr	r2, r3, #1
800234d0:	e51b3008 	ldr	r3, [fp, #-8]
800234d4:	e583200c 	str	r2, [r3, #12]
800234d8:	e59f0060 	ldr	r0, [pc, #96]	; 80023540 <iput+0xe4>
800234dc:	eb000a54 	bl	80025e34 <release>
800234e0:	e51b0008 	ldr	r0, [fp, #-8]
800234e4:	eb00007f 	bl	800236e8 <itrunc>
800234e8:	e51b3008 	ldr	r3, [fp, #-8]
800234ec:	e3a02000 	mov	r2, #0
800234f0:	e1c321b0 	strh	r2, [r3, #16]
800234f4:	e51b0008 	ldr	r0, [fp, #-8]
800234f8:	ebfffeb7 	bl	80022fdc <iupdate>
800234fc:	e59f003c 	ldr	r0, [pc, #60]	; 80023540 <iput+0xe4>
80023500:	eb000a40 	bl	80025e08 <acquire>
80023504:	e51b3008 	ldr	r3, [fp, #-8]
80023508:	e3a02000 	mov	r2, #0
8002350c:	e583200c 	str	r2, [r3, #12]
80023510:	e51b0008 	ldr	r0, [fp, #-8]
80023514:	eb00096c 	bl	80025acc <wakeup>
80023518:	e51b3008 	ldr	r3, [fp, #-8]
8002351c:	e5933008 	ldr	r3, [r3, #8]
80023520:	e2432001 	sub	r2, r3, #1
80023524:	e51b3008 	ldr	r3, [fp, #-8]
80023528:	e5832008 	str	r2, [r3, #8]
8002352c:	e59f000c 	ldr	r0, [pc, #12]	; 80023540 <iput+0xe4>
80023530:	eb000a3f 	bl	80025e34 <release>
80023534:	e1a00000 	nop			; (mov r0, r0)
80023538:	e24bd004 	sub	sp, fp, #4
8002353c:	e8bd8800 	pop	{fp, pc}
80023540:	800ac6f4 	.word	0x800ac6f4
80023544:	80029274 	.word	0x80029274

80023548 <iunlockput>:
80023548:	e92d4800 	push	{fp, lr}
8002354c:	e28db004 	add	fp, sp, #4
80023550:	e24dd008 	sub	sp, sp, #8
80023554:	e50b0008 	str	r0, [fp, #-8]
80023558:	e51b0008 	ldr	r0, [fp, #-8]
8002355c:	ebffff9c 	bl	800233d4 <iunlock>
80023560:	e51b0008 	ldr	r0, [fp, #-8]
80023564:	ebffffbc 	bl	8002345c <iput>
80023568:	e1a00000 	nop			; (mov r0, r0)
8002356c:	e24bd004 	sub	sp, fp, #4
80023570:	e8bd8800 	pop	{fp, pc}

80023574 <bmap>:
80023574:	e92d4800 	push	{fp, lr}
80023578:	e28db004 	add	fp, sp, #4
8002357c:	e24dd018 	sub	sp, sp, #24
80023580:	e50b0018 	str	r0, [fp, #-24]	; 0xffffffe8
80023584:	e50b101c 	str	r1, [fp, #-28]	; 0xffffffe4
80023588:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
8002358c:	e353000b 	cmp	r3, #11
80023590:	8a000017 	bhi	800235f4 <bmap+0x80>
80023594:	e51b2018 	ldr	r2, [fp, #-24]	; 0xffffffe8
80023598:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
8002359c:	e2833006 	add	r3, r3, #6
800235a0:	e1a03103 	lsl	r3, r3, #2
800235a4:	e0823003 	add	r3, r2, r3
800235a8:	e5933004 	ldr	r3, [r3, #4]
800235ac:	e50b3008 	str	r3, [fp, #-8]
800235b0:	e51b3008 	ldr	r3, [fp, #-8]
800235b4:	e3530000 	cmp	r3, #0
800235b8:	1a00000b 	bne	800235ec <bmap+0x78>
800235bc:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
800235c0:	e5933000 	ldr	r3, [r3]
800235c4:	e1a00003 	mov	r0, r3
800235c8:	ebfffd78 	bl	80022bb0 <balloc>
800235cc:	e50b0008 	str	r0, [fp, #-8]
800235d0:	e51b2018 	ldr	r2, [fp, #-24]	; 0xffffffe8
800235d4:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
800235d8:	e2833006 	add	r3, r3, #6
800235dc:	e1a03103 	lsl	r3, r3, #2
800235e0:	e0823003 	add	r3, r2, r3
800235e4:	e51b2008 	ldr	r2, [fp, #-8]
800235e8:	e5832004 	str	r2, [r3, #4]
800235ec:	e51b3008 	ldr	r3, [fp, #-8]
800235f0:	ea000038 	b	800236d8 <bmap+0x164>
800235f4:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
800235f8:	e243300c 	sub	r3, r3, #12
800235fc:	e50b301c 	str	r3, [fp, #-28]	; 0xffffffe4
80023600:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
80023604:	e353007f 	cmp	r3, #127	; 0x7f
80023608:	8a000030 	bhi	800236d0 <bmap+0x15c>
8002360c:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
80023610:	e593304c 	ldr	r3, [r3, #76]	; 0x4c
80023614:	e50b3008 	str	r3, [fp, #-8]
80023618:	e51b3008 	ldr	r3, [fp, #-8]
8002361c:	e3530000 	cmp	r3, #0
80023620:	1a000007 	bne	80023644 <bmap+0xd0>
80023624:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
80023628:	e5933000 	ldr	r3, [r3]
8002362c:	e1a00003 	mov	r0, r3
80023630:	ebfffd5e 	bl	80022bb0 <balloc>
80023634:	e50b0008 	str	r0, [fp, #-8]
80023638:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
8002363c:	e51b2008 	ldr	r2, [fp, #-8]
80023640:	e583204c 	str	r2, [r3, #76]	; 0x4c
80023644:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
80023648:	e5933000 	ldr	r3, [r3]
8002364c:	e51b1008 	ldr	r1, [fp, #-8]
80023650:	e1a00003 	mov	r0, r3
80023654:	ebfff52c 	bl	80020b0c <bread>
80023658:	e50b000c 	str	r0, [fp, #-12]
8002365c:	e51b300c 	ldr	r3, [fp, #-12]
80023660:	e2833018 	add	r3, r3, #24
80023664:	e50b3010 	str	r3, [fp, #-16]
80023668:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
8002366c:	e1a03103 	lsl	r3, r3, #2
80023670:	e51b2010 	ldr	r2, [fp, #-16]
80023674:	e0823003 	add	r3, r2, r3
80023678:	e5933000 	ldr	r3, [r3]
8002367c:	e50b3008 	str	r3, [fp, #-8]
80023680:	e51b3008 	ldr	r3, [fp, #-8]
80023684:	e3530000 	cmp	r3, #0
80023688:	1a00000c 	bne	800236c0 <bmap+0x14c>
8002368c:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
80023690:	e5933000 	ldr	r3, [r3]
80023694:	e1a00003 	mov	r0, r3
80023698:	ebfffd44 	bl	80022bb0 <balloc>
8002369c:	e50b0008 	str	r0, [fp, #-8]
800236a0:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
800236a4:	e1a03103 	lsl	r3, r3, #2
800236a8:	e51b2010 	ldr	r2, [fp, #-16]
800236ac:	e0823003 	add	r3, r2, r3
800236b0:	e51b2008 	ldr	r2, [fp, #-8]
800236b4:	e5832000 	str	r2, [r3]
800236b8:	e51b000c 	ldr	r0, [fp, #-12]
800236bc:	eb0003b8 	bl	800245a4 <log_write>
800236c0:	e51b000c 	ldr	r0, [fp, #-12]
800236c4:	ebfff53a 	bl	80020bb4 <brelse>
800236c8:	e51b3008 	ldr	r3, [fp, #-8]
800236cc:	ea000001 	b	800236d8 <bmap+0x164>
800236d0:	e59f000c 	ldr	r0, [pc, #12]	; 800236e4 <bmap+0x170>
800236d4:	ebfff90c 	bl	80021b0c <panic>
800236d8:	e1a00003 	mov	r0, r3
800236dc:	e24bd004 	sub	sp, fp, #4
800236e0:	e8bd8800 	pop	{fp, pc}
800236e4:	80029280 	.word	0x80029280

800236e8 <itrunc>:
800236e8:	e92d4800 	push	{fp, lr}
800236ec:	e28db004 	add	fp, sp, #4
800236f0:	e24dd018 	sub	sp, sp, #24
800236f4:	e50b0018 	str	r0, [fp, #-24]	; 0xffffffe8
800236f8:	e3a03000 	mov	r3, #0
800236fc:	e50b3008 	str	r3, [fp, #-8]
80023700:	ea00001c 	b	80023778 <itrunc+0x90>
80023704:	e51b2018 	ldr	r2, [fp, #-24]	; 0xffffffe8
80023708:	e51b3008 	ldr	r3, [fp, #-8]
8002370c:	e2833006 	add	r3, r3, #6
80023710:	e1a03103 	lsl	r3, r3, #2
80023714:	e0823003 	add	r3, r2, r3
80023718:	e5933004 	ldr	r3, [r3, #4]
8002371c:	e3530000 	cmp	r3, #0
80023720:	0a000011 	beq	8002376c <itrunc+0x84>
80023724:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
80023728:	e5933000 	ldr	r3, [r3]
8002372c:	e1a00003 	mov	r0, r3
80023730:	e51b2018 	ldr	r2, [fp, #-24]	; 0xffffffe8
80023734:	e51b3008 	ldr	r3, [fp, #-8]
80023738:	e2833006 	add	r3, r3, #6
8002373c:	e1a03103 	lsl	r3, r3, #2
80023740:	e0823003 	add	r3, r2, r3
80023744:	e5933004 	ldr	r3, [r3, #4]
80023748:	e1a01003 	mov	r1, r3
8002374c:	ebfffd8c 	bl	80022d84 <bfree>
80023750:	e51b2018 	ldr	r2, [fp, #-24]	; 0xffffffe8
80023754:	e51b3008 	ldr	r3, [fp, #-8]
80023758:	e2833006 	add	r3, r3, #6
8002375c:	e1a03103 	lsl	r3, r3, #2
80023760:	e0823003 	add	r3, r2, r3
80023764:	e3a02000 	mov	r2, #0
80023768:	e5832004 	str	r2, [r3, #4]
8002376c:	e51b3008 	ldr	r3, [fp, #-8]
80023770:	e2833001 	add	r3, r3, #1
80023774:	e50b3008 	str	r3, [fp, #-8]
80023778:	e51b3008 	ldr	r3, [fp, #-8]
8002377c:	e353000b 	cmp	r3, #11
80023780:	daffffdf 	ble	80023704 <itrunc+0x1c>
80023784:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
80023788:	e593304c 	ldr	r3, [r3, #76]	; 0x4c
8002378c:	e3530000 	cmp	r3, #0
80023790:	0a000031 	beq	8002385c <itrunc+0x174>
80023794:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
80023798:	e5932000 	ldr	r2, [r3]
8002379c:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
800237a0:	e593304c 	ldr	r3, [r3, #76]	; 0x4c
800237a4:	e1a01003 	mov	r1, r3
800237a8:	e1a00002 	mov	r0, r2
800237ac:	ebfff4d6 	bl	80020b0c <bread>
800237b0:	e50b0010 	str	r0, [fp, #-16]
800237b4:	e51b3010 	ldr	r3, [fp, #-16]
800237b8:	e2833018 	add	r3, r3, #24
800237bc:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
800237c0:	e3a03000 	mov	r3, #0
800237c4:	e50b300c 	str	r3, [fp, #-12]
800237c8:	ea000013 	b	8002381c <itrunc+0x134>
800237cc:	e51b300c 	ldr	r3, [fp, #-12]
800237d0:	e1a03103 	lsl	r3, r3, #2
800237d4:	e51b2014 	ldr	r2, [fp, #-20]	; 0xffffffec
800237d8:	e0823003 	add	r3, r2, r3
800237dc:	e5933000 	ldr	r3, [r3]
800237e0:	e3530000 	cmp	r3, #0
800237e4:	0a000009 	beq	80023810 <itrunc+0x128>
800237e8:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
800237ec:	e5933000 	ldr	r3, [r3]
800237f0:	e1a00003 	mov	r0, r3
800237f4:	e51b300c 	ldr	r3, [fp, #-12]
800237f8:	e1a03103 	lsl	r3, r3, #2
800237fc:	e51b2014 	ldr	r2, [fp, #-20]	; 0xffffffec
80023800:	e0823003 	add	r3, r2, r3
80023804:	e5933000 	ldr	r3, [r3]
80023808:	e1a01003 	mov	r1, r3
8002380c:	ebfffd5c 	bl	80022d84 <bfree>
80023810:	e51b300c 	ldr	r3, [fp, #-12]
80023814:	e2833001 	add	r3, r3, #1
80023818:	e50b300c 	str	r3, [fp, #-12]
8002381c:	e51b300c 	ldr	r3, [fp, #-12]
80023820:	e353007f 	cmp	r3, #127	; 0x7f
80023824:	9affffe8 	bls	800237cc <itrunc+0xe4>
80023828:	e51b0010 	ldr	r0, [fp, #-16]
8002382c:	ebfff4e0 	bl	80020bb4 <brelse>
80023830:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
80023834:	e5933000 	ldr	r3, [r3]
80023838:	e1a02003 	mov	r2, r3
8002383c:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
80023840:	e593304c 	ldr	r3, [r3, #76]	; 0x4c
80023844:	e1a01003 	mov	r1, r3
80023848:	e1a00002 	mov	r0, r2
8002384c:	ebfffd4c 	bl	80022d84 <bfree>
80023850:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
80023854:	e3a02000 	mov	r2, #0
80023858:	e583204c 	str	r2, [r3, #76]	; 0x4c
8002385c:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
80023860:	e3a02000 	mov	r2, #0
80023864:	e5832018 	str	r2, [r3, #24]
80023868:	e51b0018 	ldr	r0, [fp, #-24]	; 0xffffffe8
8002386c:	ebfffdda 	bl	80022fdc <iupdate>
80023870:	e1a00000 	nop			; (mov r0, r0)
80023874:	e24bd004 	sub	sp, fp, #4
80023878:	e8bd8800 	pop	{fp, pc}

8002387c <stati>:
8002387c:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
80023880:	e28db000 	add	fp, sp, #0
80023884:	e24dd00c 	sub	sp, sp, #12
80023888:	e50b0008 	str	r0, [fp, #-8]
8002388c:	e50b100c 	str	r1, [fp, #-12]
80023890:	e51b3008 	ldr	r3, [fp, #-8]
80023894:	e5933000 	ldr	r3, [r3]
80023898:	e1a02003 	mov	r2, r3
8002389c:	e51b300c 	ldr	r3, [fp, #-12]
800238a0:	e5832004 	str	r2, [r3, #4]
800238a4:	e51b3008 	ldr	r3, [fp, #-8]
800238a8:	e5932004 	ldr	r2, [r3, #4]
800238ac:	e51b300c 	ldr	r3, [fp, #-12]
800238b0:	e5832008 	str	r2, [r3, #8]
800238b4:	e51b3008 	ldr	r3, [fp, #-8]
800238b8:	e1d321f0 	ldrsh	r2, [r3, #16]
800238bc:	e51b300c 	ldr	r3, [fp, #-12]
800238c0:	e1c320b0 	strh	r2, [r3]
800238c4:	e51b3008 	ldr	r3, [fp, #-8]
800238c8:	e1d321f6 	ldrsh	r2, [r3, #22]
800238cc:	e51b300c 	ldr	r3, [fp, #-12]
800238d0:	e1c320bc 	strh	r2, [r3, #12]
800238d4:	e51b3008 	ldr	r3, [fp, #-8]
800238d8:	e5932018 	ldr	r2, [r3, #24]
800238dc:	e51b300c 	ldr	r3, [fp, #-12]
800238e0:	e5832010 	str	r2, [r3, #16]
800238e4:	e1a00000 	nop			; (mov r0, r0)
800238e8:	e28bd000 	add	sp, fp, #0
800238ec:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
800238f0:	e12fff1e 	bx	lr

800238f4 <readi>:
800238f4:	e92d4810 	push	{r4, fp, lr}
800238f8:	e28db008 	add	fp, sp, #8
800238fc:	e24dd024 	sub	sp, sp, #36	; 0x24
80023900:	e50b0020 	str	r0, [fp, #-32]	; 0xffffffe0
80023904:	e50b1024 	str	r1, [fp, #-36]	; 0xffffffdc
80023908:	e50b2028 	str	r2, [fp, #-40]	; 0xffffffd8
8002390c:	e50b302c 	str	r3, [fp, #-44]	; 0xffffffd4
80023910:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
80023914:	e1d331f0 	ldrsh	r3, [r3, #16]
80023918:	e3530003 	cmp	r3, #3
8002391c:	1a00001b 	bne	80023990 <readi+0x9c>
80023920:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
80023924:	e1d331f2 	ldrsh	r3, [r3, #18]
80023928:	e3530000 	cmp	r3, #0
8002392c:	ba00000a 	blt	8002395c <readi+0x68>
80023930:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
80023934:	e1d331f2 	ldrsh	r3, [r3, #18]
80023938:	e3530009 	cmp	r3, #9
8002393c:	ca000006 	bgt	8002395c <readi+0x68>
80023940:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
80023944:	e1d331f2 	ldrsh	r3, [r3, #18]
80023948:	e1a02003 	mov	r2, r3
8002394c:	e59f3188 	ldr	r3, [pc, #392]	; 80023adc <readi+0x1e8>
80023950:	e7933182 	ldr	r3, [r3, r2, lsl #3]
80023954:	e3530000 	cmp	r3, #0
80023958:	1a000001 	bne	80023964 <readi+0x70>
8002395c:	e3e03000 	mvn	r3, #0
80023960:	ea00005a 	b	80023ad0 <readi+0x1dc>
80023964:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
80023968:	e1d331f2 	ldrsh	r3, [r3, #18]
8002396c:	e1a02003 	mov	r2, r3
80023970:	e59f3164 	ldr	r3, [pc, #356]	; 80023adc <readi+0x1e8>
80023974:	e7933182 	ldr	r3, [r3, r2, lsl #3]
80023978:	e51b202c 	ldr	r2, [fp, #-44]	; 0xffffffd4
8002397c:	e51b1024 	ldr	r1, [fp, #-36]	; 0xffffffdc
80023980:	e51b0020 	ldr	r0, [fp, #-32]	; 0xffffffe0
80023984:	e12fff33 	blx	r3
80023988:	e1a03000 	mov	r3, r0
8002398c:	ea00004f 	b	80023ad0 <readi+0x1dc>
80023990:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
80023994:	e5933018 	ldr	r3, [r3, #24]
80023998:	e51b2028 	ldr	r2, [fp, #-40]	; 0xffffffd8
8002399c:	e1520003 	cmp	r2, r3
800239a0:	8a000005 	bhi	800239bc <readi+0xc8>
800239a4:	e51b2028 	ldr	r2, [fp, #-40]	; 0xffffffd8
800239a8:	e51b302c 	ldr	r3, [fp, #-44]	; 0xffffffd4
800239ac:	e0823003 	add	r3, r2, r3
800239b0:	e51b2028 	ldr	r2, [fp, #-40]	; 0xffffffd8
800239b4:	e1520003 	cmp	r2, r3
800239b8:	9a000001 	bls	800239c4 <readi+0xd0>
800239bc:	e3e03000 	mvn	r3, #0
800239c0:	ea000042 	b	80023ad0 <readi+0x1dc>
800239c4:	e51b2028 	ldr	r2, [fp, #-40]	; 0xffffffd8
800239c8:	e51b302c 	ldr	r3, [fp, #-44]	; 0xffffffd4
800239cc:	e0822003 	add	r2, r2, r3
800239d0:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
800239d4:	e5933018 	ldr	r3, [r3, #24]
800239d8:	e1520003 	cmp	r2, r3
800239dc:	9a000004 	bls	800239f4 <readi+0x100>
800239e0:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
800239e4:	e5932018 	ldr	r2, [r3, #24]
800239e8:	e51b3028 	ldr	r3, [fp, #-40]	; 0xffffffd8
800239ec:	e0423003 	sub	r3, r2, r3
800239f0:	e50b302c 	str	r3, [fp, #-44]	; 0xffffffd4
800239f4:	e3a03000 	mov	r3, #0
800239f8:	e50b3010 	str	r3, [fp, #-16]
800239fc:	ea00002e 	b	80023abc <readi+0x1c8>
80023a00:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
80023a04:	e5934000 	ldr	r4, [r3]
80023a08:	e51b3028 	ldr	r3, [fp, #-40]	; 0xffffffd8
80023a0c:	e1a034a3 	lsr	r3, r3, #9
80023a10:	e1a01003 	mov	r1, r3
80023a14:	e51b0020 	ldr	r0, [fp, #-32]	; 0xffffffe0
80023a18:	ebfffed5 	bl	80023574 <bmap>
80023a1c:	e1a03000 	mov	r3, r0
80023a20:	e1a01003 	mov	r1, r3
80023a24:	e1a00004 	mov	r0, r4
80023a28:	ebfff437 	bl	80020b0c <bread>
80023a2c:	e50b0014 	str	r0, [fp, #-20]	; 0xffffffec
80023a30:	e51b3028 	ldr	r3, [fp, #-40]	; 0xffffffd8
80023a34:	e1a03b83 	lsl	r3, r3, #23
80023a38:	e1a03ba3 	lsr	r3, r3, #23
80023a3c:	e2632c02 	rsb	r2, r3, #512	; 0x200
80023a40:	e51b102c 	ldr	r1, [fp, #-44]	; 0xffffffd4
80023a44:	e51b3010 	ldr	r3, [fp, #-16]
80023a48:	e0413003 	sub	r3, r1, r3
80023a4c:	e1520003 	cmp	r2, r3
80023a50:	31a03002 	movcc	r3, r2
80023a54:	21a03003 	movcs	r3, r3
80023a58:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
80023a5c:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
80023a60:	e2832018 	add	r2, r3, #24
80023a64:	e51b3028 	ldr	r3, [fp, #-40]	; 0xffffffd8
80023a68:	e1a03b83 	lsl	r3, r3, #23
80023a6c:	e1a03ba3 	lsr	r3, r3, #23
80023a70:	e0823003 	add	r3, r2, r3
80023a74:	e51b2018 	ldr	r2, [fp, #-24]	; 0xffffffe8
80023a78:	e1a01003 	mov	r1, r3
80023a7c:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
80023a80:	ebfff1cf 	bl	800201c4 <memmove>
80023a84:	e51b0014 	ldr	r0, [fp, #-20]	; 0xffffffec
80023a88:	ebfff449 	bl	80020bb4 <brelse>
80023a8c:	e51b2010 	ldr	r2, [fp, #-16]
80023a90:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
80023a94:	e0823003 	add	r3, r2, r3
80023a98:	e50b3010 	str	r3, [fp, #-16]
80023a9c:	e51b2028 	ldr	r2, [fp, #-40]	; 0xffffffd8
80023aa0:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
80023aa4:	e0823003 	add	r3, r2, r3
80023aa8:	e50b3028 	str	r3, [fp, #-40]	; 0xffffffd8
80023aac:	e51b2024 	ldr	r2, [fp, #-36]	; 0xffffffdc
80023ab0:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
80023ab4:	e0823003 	add	r3, r2, r3
80023ab8:	e50b3024 	str	r3, [fp, #-36]	; 0xffffffdc
80023abc:	e51b2010 	ldr	r2, [fp, #-16]
80023ac0:	e51b302c 	ldr	r3, [fp, #-44]	; 0xffffffd4
80023ac4:	e1520003 	cmp	r2, r3
80023ac8:	3affffcc 	bcc	80023a00 <readi+0x10c>
80023acc:	e51b302c 	ldr	r3, [fp, #-44]	; 0xffffffd4
80023ad0:	e1a00003 	mov	r0, r3
80023ad4:	e24bd008 	sub	sp, fp, #8
80023ad8:	e8bd8810 	pop	{r4, fp, pc}
80023adc:	800abd10 	.word	0x800abd10

80023ae0 <writei>:
80023ae0:	e92d4810 	push	{r4, fp, lr}
80023ae4:	e28db008 	add	fp, sp, #8
80023ae8:	e24dd024 	sub	sp, sp, #36	; 0x24
80023aec:	e50b0020 	str	r0, [fp, #-32]	; 0xffffffe0
80023af0:	e50b1024 	str	r1, [fp, #-36]	; 0xffffffdc
80023af4:	e50b2028 	str	r2, [fp, #-40]	; 0xffffffd8
80023af8:	e50b302c 	str	r3, [fp, #-44]	; 0xffffffd4
80023afc:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
80023b00:	e1d331f0 	ldrsh	r3, [r3, #16]
80023b04:	e3530003 	cmp	r3, #3
80023b08:	1a00001d 	bne	80023b84 <writei+0xa4>
80023b0c:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
80023b10:	e1d331f2 	ldrsh	r3, [r3, #18]
80023b14:	e3530000 	cmp	r3, #0
80023b18:	ba00000b 	blt	80023b4c <writei+0x6c>
80023b1c:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
80023b20:	e1d331f2 	ldrsh	r3, [r3, #18]
80023b24:	e3530009 	cmp	r3, #9
80023b28:	ca000007 	bgt	80023b4c <writei+0x6c>
80023b2c:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
80023b30:	e1d331f2 	ldrsh	r3, [r3, #18]
80023b34:	e59f21bc 	ldr	r2, [pc, #444]	; 80023cf8 <writei+0x218>
80023b38:	e1a03183 	lsl	r3, r3, #3
80023b3c:	e0823003 	add	r3, r2, r3
80023b40:	e5933004 	ldr	r3, [r3, #4]
80023b44:	e3530000 	cmp	r3, #0
80023b48:	1a000001 	bne	80023b54 <writei+0x74>
80023b4c:	e3e03000 	mvn	r3, #0
80023b50:	ea000065 	b	80023cec <writei+0x20c>
80023b54:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
80023b58:	e1d331f2 	ldrsh	r3, [r3, #18]
80023b5c:	e59f2194 	ldr	r2, [pc, #404]	; 80023cf8 <writei+0x218>
80023b60:	e1a03183 	lsl	r3, r3, #3
80023b64:	e0823003 	add	r3, r2, r3
80023b68:	e5933004 	ldr	r3, [r3, #4]
80023b6c:	e51b202c 	ldr	r2, [fp, #-44]	; 0xffffffd4
80023b70:	e51b1024 	ldr	r1, [fp, #-36]	; 0xffffffdc
80023b74:	e51b0020 	ldr	r0, [fp, #-32]	; 0xffffffe0
80023b78:	e12fff33 	blx	r3
80023b7c:	e1a03000 	mov	r3, r0
80023b80:	ea000059 	b	80023cec <writei+0x20c>
80023b84:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
80023b88:	e5933018 	ldr	r3, [r3, #24]
80023b8c:	e51b2028 	ldr	r2, [fp, #-40]	; 0xffffffd8
80023b90:	e1520003 	cmp	r2, r3
80023b94:	8a000005 	bhi	80023bb0 <writei+0xd0>
80023b98:	e51b2028 	ldr	r2, [fp, #-40]	; 0xffffffd8
80023b9c:	e51b302c 	ldr	r3, [fp, #-44]	; 0xffffffd4
80023ba0:	e0823003 	add	r3, r2, r3
80023ba4:	e51b2028 	ldr	r2, [fp, #-40]	; 0xffffffd8
80023ba8:	e1520003 	cmp	r2, r3
80023bac:	9a000001 	bls	80023bb8 <writei+0xd8>
80023bb0:	e3e03000 	mvn	r3, #0
80023bb4:	ea00004c 	b	80023cec <writei+0x20c>
80023bb8:	e51b2028 	ldr	r2, [fp, #-40]	; 0xffffffd8
80023bbc:	e51b302c 	ldr	r3, [fp, #-44]	; 0xffffffd4
80023bc0:	e0823003 	add	r3, r2, r3
80023bc4:	e3530b46 	cmp	r3, #71680	; 0x11800
80023bc8:	9a000001 	bls	80023bd4 <writei+0xf4>
80023bcc:	e3e03000 	mvn	r3, #0
80023bd0:	ea000045 	b	80023cec <writei+0x20c>
80023bd4:	e3a03000 	mov	r3, #0
80023bd8:	e50b3010 	str	r3, [fp, #-16]
80023bdc:	ea000030 	b	80023ca4 <writei+0x1c4>
80023be0:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
80023be4:	e5934000 	ldr	r4, [r3]
80023be8:	e51b3028 	ldr	r3, [fp, #-40]	; 0xffffffd8
80023bec:	e1a034a3 	lsr	r3, r3, #9
80023bf0:	e1a01003 	mov	r1, r3
80023bf4:	e51b0020 	ldr	r0, [fp, #-32]	; 0xffffffe0
80023bf8:	ebfffe5d 	bl	80023574 <bmap>
80023bfc:	e1a03000 	mov	r3, r0
80023c00:	e1a01003 	mov	r1, r3
80023c04:	e1a00004 	mov	r0, r4
80023c08:	ebfff3bf 	bl	80020b0c <bread>
80023c0c:	e50b0014 	str	r0, [fp, #-20]	; 0xffffffec
80023c10:	e51b3028 	ldr	r3, [fp, #-40]	; 0xffffffd8
80023c14:	e1a03b83 	lsl	r3, r3, #23
80023c18:	e1a03ba3 	lsr	r3, r3, #23
80023c1c:	e2632c02 	rsb	r2, r3, #512	; 0x200
80023c20:	e51b102c 	ldr	r1, [fp, #-44]	; 0xffffffd4
80023c24:	e51b3010 	ldr	r3, [fp, #-16]
80023c28:	e0413003 	sub	r3, r1, r3
80023c2c:	e1520003 	cmp	r2, r3
80023c30:	31a03002 	movcc	r3, r2
80023c34:	21a03003 	movcs	r3, r3
80023c38:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
80023c3c:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
80023c40:	e2832018 	add	r2, r3, #24
80023c44:	e51b3028 	ldr	r3, [fp, #-40]	; 0xffffffd8
80023c48:	e1a03b83 	lsl	r3, r3, #23
80023c4c:	e1a03ba3 	lsr	r3, r3, #23
80023c50:	e0823003 	add	r3, r2, r3
80023c54:	e51b2018 	ldr	r2, [fp, #-24]	; 0xffffffe8
80023c58:	e51b1024 	ldr	r1, [fp, #-36]	; 0xffffffdc
80023c5c:	e1a00003 	mov	r0, r3
80023c60:	ebfff157 	bl	800201c4 <memmove>
80023c64:	e51b0014 	ldr	r0, [fp, #-20]	; 0xffffffec
80023c68:	eb00024d 	bl	800245a4 <log_write>
80023c6c:	e51b0014 	ldr	r0, [fp, #-20]	; 0xffffffec
80023c70:	ebfff3cf 	bl	80020bb4 <brelse>
80023c74:	e51b2010 	ldr	r2, [fp, #-16]
80023c78:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
80023c7c:	e0823003 	add	r3, r2, r3
80023c80:	e50b3010 	str	r3, [fp, #-16]
80023c84:	e51b2028 	ldr	r2, [fp, #-40]	; 0xffffffd8
80023c88:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
80023c8c:	e0823003 	add	r3, r2, r3
80023c90:	e50b3028 	str	r3, [fp, #-40]	; 0xffffffd8
80023c94:	e51b2024 	ldr	r2, [fp, #-36]	; 0xffffffdc
80023c98:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
80023c9c:	e0823003 	add	r3, r2, r3
80023ca0:	e50b3024 	str	r3, [fp, #-36]	; 0xffffffdc
80023ca4:	e51b2010 	ldr	r2, [fp, #-16]
80023ca8:	e51b302c 	ldr	r3, [fp, #-44]	; 0xffffffd4
80023cac:	e1520003 	cmp	r2, r3
80023cb0:	3affffca 	bcc	80023be0 <writei+0x100>
80023cb4:	e51b302c 	ldr	r3, [fp, #-44]	; 0xffffffd4
80023cb8:	e3530000 	cmp	r3, #0
80023cbc:	0a000009 	beq	80023ce8 <writei+0x208>
80023cc0:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
80023cc4:	e5933018 	ldr	r3, [r3, #24]
80023cc8:	e51b2028 	ldr	r2, [fp, #-40]	; 0xffffffd8
80023ccc:	e1520003 	cmp	r2, r3
80023cd0:	9a000004 	bls	80023ce8 <writei+0x208>
80023cd4:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
80023cd8:	e51b2028 	ldr	r2, [fp, #-40]	; 0xffffffd8
80023cdc:	e5832018 	str	r2, [r3, #24]
80023ce0:	e51b0020 	ldr	r0, [fp, #-32]	; 0xffffffe0
80023ce4:	ebfffcbc 	bl	80022fdc <iupdate>
80023ce8:	e51b302c 	ldr	r3, [fp, #-44]	; 0xffffffd4
80023cec:	e1a00003 	mov	r0, r3
80023cf0:	e24bd008 	sub	sp, fp, #8
80023cf4:	e8bd8810 	pop	{r4, fp, pc}
80023cf8:	800abd10 	.word	0x800abd10

80023cfc <namecmp>:
80023cfc:	e92d4800 	push	{fp, lr}
80023d00:	e28db004 	add	fp, sp, #4
80023d04:	e24dd008 	sub	sp, sp, #8
80023d08:	e50b0008 	str	r0, [fp, #-8]
80023d0c:	e50b100c 	str	r1, [fp, #-12]
80023d10:	e3a0200e 	mov	r2, #14
80023d14:	e51b100c 	ldr	r1, [fp, #-12]
80023d18:	e51b0008 	ldr	r0, [fp, #-8]
80023d1c:	ebfff175 	bl	800202f8 <strncmp>
80023d20:	e1a03000 	mov	r3, r0
80023d24:	e1a00003 	mov	r0, r3
80023d28:	e24bd004 	sub	sp, fp, #4
80023d2c:	e8bd8800 	pop	{fp, pc}

80023d30 <dirlookup>:
80023d30:	e92d4800 	push	{fp, lr}
80023d34:	e28db004 	add	fp, sp, #4
80023d38:	e24dd028 	sub	sp, sp, #40	; 0x28
80023d3c:	e50b0020 	str	r0, [fp, #-32]	; 0xffffffe0
80023d40:	e50b1024 	str	r1, [fp, #-36]	; 0xffffffdc
80023d44:	e50b2028 	str	r2, [fp, #-40]	; 0xffffffd8
80023d48:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
80023d4c:	e1d331f0 	ldrsh	r3, [r3, #16]
80023d50:	e3530001 	cmp	r3, #1
80023d54:	0a000001 	beq	80023d60 <dirlookup+0x30>
80023d58:	e59f00d0 	ldr	r0, [pc, #208]	; 80023e30 <dirlookup+0x100>
80023d5c:	ebfff76a 	bl	80021b0c <panic>
80023d60:	e3a03000 	mov	r3, #0
80023d64:	e50b3008 	str	r3, [fp, #-8]
80023d68:	ea000027 	b	80023e0c <dirlookup+0xdc>
80023d6c:	e24b101c 	sub	r1, fp, #28
80023d70:	e3a03010 	mov	r3, #16
80023d74:	e51b2008 	ldr	r2, [fp, #-8]
80023d78:	e51b0020 	ldr	r0, [fp, #-32]	; 0xffffffe0
80023d7c:	ebfffedc 	bl	800238f4 <readi>
80023d80:	e1a03000 	mov	r3, r0
80023d84:	e3530010 	cmp	r3, #16
80023d88:	0a000001 	beq	80023d94 <dirlookup+0x64>
80023d8c:	e59f00a0 	ldr	r0, [pc, #160]	; 80023e34 <dirlookup+0x104>
80023d90:	ebfff75d 	bl	80021b0c <panic>
80023d94:	e15b31bc 	ldrh	r3, [fp, #-28]	; 0xffffffe4
80023d98:	e3530000 	cmp	r3, #0
80023d9c:	0a000016 	beq	80023dfc <dirlookup+0xcc>
80023da0:	e24b301c 	sub	r3, fp, #28
80023da4:	e2833002 	add	r3, r3, #2
80023da8:	e1a01003 	mov	r1, r3
80023dac:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
80023db0:	ebffffd1 	bl	80023cfc <namecmp>
80023db4:	e1a03000 	mov	r3, r0
80023db8:	e3530000 	cmp	r3, #0
80023dbc:	1a00000f 	bne	80023e00 <dirlookup+0xd0>
80023dc0:	e51b3028 	ldr	r3, [fp, #-40]	; 0xffffffd8
80023dc4:	e3530000 	cmp	r3, #0
80023dc8:	0a000002 	beq	80023dd8 <dirlookup+0xa8>
80023dcc:	e51b3028 	ldr	r3, [fp, #-40]	; 0xffffffd8
80023dd0:	e51b2008 	ldr	r2, [fp, #-8]
80023dd4:	e5832000 	str	r2, [r3]
80023dd8:	e15b31bc 	ldrh	r3, [fp, #-28]	; 0xffffffe4
80023ddc:	e50b300c 	str	r3, [fp, #-12]
80023de0:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
80023de4:	e5933000 	ldr	r3, [r3]
80023de8:	e51b100c 	ldr	r1, [fp, #-12]
80023dec:	e1a00003 	mov	r0, r3
80023df0:	ebfffcb1 	bl	800230bc <iget>
80023df4:	e1a03000 	mov	r3, r0
80023df8:	ea000009 	b	80023e24 <dirlookup+0xf4>
80023dfc:	e1a00000 	nop			; (mov r0, r0)
80023e00:	e51b3008 	ldr	r3, [fp, #-8]
80023e04:	e2833010 	add	r3, r3, #16
80023e08:	e50b3008 	str	r3, [fp, #-8]
80023e0c:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
80023e10:	e5933018 	ldr	r3, [r3, #24]
80023e14:	e51b2008 	ldr	r2, [fp, #-8]
80023e18:	e1520003 	cmp	r2, r3
80023e1c:	3affffd2 	bcc	80023d6c <dirlookup+0x3c>
80023e20:	e3a03000 	mov	r3, #0
80023e24:	e1a00003 	mov	r0, r3
80023e28:	e24bd004 	sub	sp, fp, #4
80023e2c:	e8bd8800 	pop	{fp, pc}
80023e30:	80029294 	.word	0x80029294
80023e34:	800292a8 	.word	0x800292a8

80023e38 <dirlink>:
80023e38:	e92d4800 	push	{fp, lr}
80023e3c:	e28db004 	add	fp, sp, #4
80023e40:	e24dd028 	sub	sp, sp, #40	; 0x28
80023e44:	e50b0020 	str	r0, [fp, #-32]	; 0xffffffe0
80023e48:	e50b1024 	str	r1, [fp, #-36]	; 0xffffffdc
80023e4c:	e50b2028 	str	r2, [fp, #-40]	; 0xffffffd8
80023e50:	e3a02000 	mov	r2, #0
80023e54:	e51b1024 	ldr	r1, [fp, #-36]	; 0xffffffdc
80023e58:	e51b0020 	ldr	r0, [fp, #-32]	; 0xffffffe0
80023e5c:	ebffffb3 	bl	80023d30 <dirlookup>
80023e60:	e50b000c 	str	r0, [fp, #-12]
80023e64:	e51b300c 	ldr	r3, [fp, #-12]
80023e68:	e3530000 	cmp	r3, #0
80023e6c:	0a000003 	beq	80023e80 <dirlink+0x48>
80023e70:	e51b000c 	ldr	r0, [fp, #-12]
80023e74:	ebfffd78 	bl	8002345c <iput>
80023e78:	e3e03000 	mvn	r3, #0
80023e7c:	ea00002d 	b	80023f38 <dirlink+0x100>
80023e80:	e3a03000 	mov	r3, #0
80023e84:	e50b3008 	str	r3, [fp, #-8]
80023e88:	ea00000f 	b	80023ecc <dirlink+0x94>
80023e8c:	e51b2008 	ldr	r2, [fp, #-8]
80023e90:	e24b101c 	sub	r1, fp, #28
80023e94:	e3a03010 	mov	r3, #16
80023e98:	e51b0020 	ldr	r0, [fp, #-32]	; 0xffffffe0
80023e9c:	ebfffe94 	bl	800238f4 <readi>
80023ea0:	e1a03000 	mov	r3, r0
80023ea4:	e3530010 	cmp	r3, #16
80023ea8:	0a000001 	beq	80023eb4 <dirlink+0x7c>
80023eac:	e59f0090 	ldr	r0, [pc, #144]	; 80023f44 <dirlink+0x10c>
80023eb0:	ebfff715 	bl	80021b0c <panic>
80023eb4:	e15b31bc 	ldrh	r3, [fp, #-28]	; 0xffffffe4
80023eb8:	e3530000 	cmp	r3, #0
80023ebc:	0a000008 	beq	80023ee4 <dirlink+0xac>
80023ec0:	e51b3008 	ldr	r3, [fp, #-8]
80023ec4:	e2833010 	add	r3, r3, #16
80023ec8:	e50b3008 	str	r3, [fp, #-8]
80023ecc:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
80023ed0:	e5932018 	ldr	r2, [r3, #24]
80023ed4:	e51b3008 	ldr	r3, [fp, #-8]
80023ed8:	e1520003 	cmp	r2, r3
80023edc:	8affffea 	bhi	80023e8c <dirlink+0x54>
80023ee0:	ea000000 	b	80023ee8 <dirlink+0xb0>
80023ee4:	e1a00000 	nop			; (mov r0, r0)
80023ee8:	e24b301c 	sub	r3, fp, #28
80023eec:	e2833002 	add	r3, r3, #2
80023ef0:	e3a0200e 	mov	r2, #14
80023ef4:	e51b1024 	ldr	r1, [fp, #-36]	; 0xffffffdc
80023ef8:	e1a00003 	mov	r0, r3
80023efc:	ebfff129 	bl	800203a8 <strncpy>
80023f00:	e51b3028 	ldr	r3, [fp, #-40]	; 0xffffffd8
80023f04:	e6ff3073 	uxth	r3, r3
80023f08:	e14b31bc 	strh	r3, [fp, #-28]	; 0xffffffe4
80023f0c:	e51b2008 	ldr	r2, [fp, #-8]
80023f10:	e24b101c 	sub	r1, fp, #28
80023f14:	e3a03010 	mov	r3, #16
80023f18:	e51b0020 	ldr	r0, [fp, #-32]	; 0xffffffe0
80023f1c:	ebfffeef 	bl	80023ae0 <writei>
80023f20:	e1a03000 	mov	r3, r0
80023f24:	e3530010 	cmp	r3, #16
80023f28:	0a000001 	beq	80023f34 <dirlink+0xfc>
80023f2c:	e59f0014 	ldr	r0, [pc, #20]	; 80023f48 <dirlink+0x110>
80023f30:	ebfff6f5 	bl	80021b0c <panic>
80023f34:	e3a03000 	mov	r3, #0
80023f38:	e1a00003 	mov	r0, r3
80023f3c:	e24bd004 	sub	sp, fp, #4
80023f40:	e8bd8800 	pop	{fp, pc}
80023f44:	800292a8 	.word	0x800292a8
80023f48:	800292b8 	.word	0x800292b8

80023f4c <skipelem>:
80023f4c:	e92d4800 	push	{fp, lr}
80023f50:	e28db004 	add	fp, sp, #4
80023f54:	e24dd010 	sub	sp, sp, #16
80023f58:	e50b0010 	str	r0, [fp, #-16]
80023f5c:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
80023f60:	ea000002 	b	80023f70 <skipelem+0x24>
80023f64:	e51b3010 	ldr	r3, [fp, #-16]
80023f68:	e2833001 	add	r3, r3, #1
80023f6c:	e50b3010 	str	r3, [fp, #-16]
80023f70:	e51b3010 	ldr	r3, [fp, #-16]
80023f74:	e5d33000 	ldrb	r3, [r3]
80023f78:	e353002f 	cmp	r3, #47	; 0x2f
80023f7c:	0afffff8 	beq	80023f64 <skipelem+0x18>
80023f80:	e51b3010 	ldr	r3, [fp, #-16]
80023f84:	e5d33000 	ldrb	r3, [r3]
80023f88:	e3530000 	cmp	r3, #0
80023f8c:	1a000001 	bne	80023f98 <skipelem+0x4c>
80023f90:	e3a03000 	mov	r3, #0
80023f94:	ea00002c 	b	8002404c <skipelem+0x100>
80023f98:	e51b3010 	ldr	r3, [fp, #-16]
80023f9c:	e50b3008 	str	r3, [fp, #-8]
80023fa0:	ea000002 	b	80023fb0 <skipelem+0x64>
80023fa4:	e51b3010 	ldr	r3, [fp, #-16]
80023fa8:	e2833001 	add	r3, r3, #1
80023fac:	e50b3010 	str	r3, [fp, #-16]
80023fb0:	e51b3010 	ldr	r3, [fp, #-16]
80023fb4:	e5d33000 	ldrb	r3, [r3]
80023fb8:	e353002f 	cmp	r3, #47	; 0x2f
80023fbc:	0a000003 	beq	80023fd0 <skipelem+0x84>
80023fc0:	e51b3010 	ldr	r3, [fp, #-16]
80023fc4:	e5d33000 	ldrb	r3, [r3]
80023fc8:	e3530000 	cmp	r3, #0
80023fcc:	1afffff4 	bne	80023fa4 <skipelem+0x58>
80023fd0:	e51b2010 	ldr	r2, [fp, #-16]
80023fd4:	e51b3008 	ldr	r3, [fp, #-8]
80023fd8:	e0423003 	sub	r3, r2, r3
80023fdc:	e50b300c 	str	r3, [fp, #-12]
80023fe0:	e51b300c 	ldr	r3, [fp, #-12]
80023fe4:	e353000d 	cmp	r3, #13
80023fe8:	da000004 	ble	80024000 <skipelem+0xb4>
80023fec:	e3a0200e 	mov	r2, #14
80023ff0:	e51b1008 	ldr	r1, [fp, #-8]
80023ff4:	e51b0014 	ldr	r0, [fp, #-20]	; 0xffffffec
80023ff8:	ebfff071 	bl	800201c4 <memmove>
80023ffc:	ea00000d 	b	80024038 <skipelem+0xec>
80024000:	e51b300c 	ldr	r3, [fp, #-12]
80024004:	e1a02003 	mov	r2, r3
80024008:	e51b1008 	ldr	r1, [fp, #-8]
8002400c:	e51b0014 	ldr	r0, [fp, #-20]	; 0xffffffec
80024010:	ebfff06b 	bl	800201c4 <memmove>
80024014:	e51b300c 	ldr	r3, [fp, #-12]
80024018:	e51b2014 	ldr	r2, [fp, #-20]	; 0xffffffec
8002401c:	e0823003 	add	r3, r2, r3
80024020:	e3a02000 	mov	r2, #0
80024024:	e5c32000 	strb	r2, [r3]
80024028:	ea000002 	b	80024038 <skipelem+0xec>
8002402c:	e51b3010 	ldr	r3, [fp, #-16]
80024030:	e2833001 	add	r3, r3, #1
80024034:	e50b3010 	str	r3, [fp, #-16]
80024038:	e51b3010 	ldr	r3, [fp, #-16]
8002403c:	e5d33000 	ldrb	r3, [r3]
80024040:	e353002f 	cmp	r3, #47	; 0x2f
80024044:	0afffff8 	beq	8002402c <skipelem+0xe0>
80024048:	e51b3010 	ldr	r3, [fp, #-16]
8002404c:	e1a00003 	mov	r0, r3
80024050:	e24bd004 	sub	sp, fp, #4
80024054:	e8bd8800 	pop	{fp, pc}

80024058 <namex>:
80024058:	e92d4800 	push	{fp, lr}
8002405c:	e28db004 	add	fp, sp, #4
80024060:	e24dd018 	sub	sp, sp, #24
80024064:	e50b0010 	str	r0, [fp, #-16]
80024068:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
8002406c:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
80024070:	e51b3010 	ldr	r3, [fp, #-16]
80024074:	e5d33000 	ldrb	r3, [r3]
80024078:	e353002f 	cmp	r3, #47	; 0x2f
8002407c:	1a000004 	bne	80024094 <namex+0x3c>
80024080:	e3a01001 	mov	r1, #1
80024084:	e3a00001 	mov	r0, #1
80024088:	ebfffc0b 	bl	800230bc <iget>
8002408c:	e50b0008 	str	r0, [fp, #-8]
80024090:	ea00002b 	b	80024144 <namex+0xec>
80024094:	e59f30f0 	ldr	r3, [pc, #240]	; 8002418c <namex+0x134>
80024098:	e5933000 	ldr	r3, [r3]
8002409c:	e5933068 	ldr	r3, [r3, #104]	; 0x68
800240a0:	e1a00003 	mov	r0, r3
800240a4:	ebfffc54 	bl	800231fc <idup>
800240a8:	e50b0008 	str	r0, [fp, #-8]
800240ac:	ea000024 	b	80024144 <namex+0xec>
800240b0:	e51b0008 	ldr	r0, [fp, #-8]
800240b4:	ebfffc62 	bl	80023244 <ilock>
800240b8:	e51b3008 	ldr	r3, [fp, #-8]
800240bc:	e1d331f0 	ldrsh	r3, [r3, #16]
800240c0:	e3530001 	cmp	r3, #1
800240c4:	0a000003 	beq	800240d8 <namex+0x80>
800240c8:	e51b0008 	ldr	r0, [fp, #-8]
800240cc:	ebfffd1d 	bl	80023548 <iunlockput>
800240d0:	e3a03000 	mov	r3, #0
800240d4:	ea000029 	b	80024180 <namex+0x128>
800240d8:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
800240dc:	e3530000 	cmp	r3, #0
800240e0:	0a000007 	beq	80024104 <namex+0xac>
800240e4:	e51b3010 	ldr	r3, [fp, #-16]
800240e8:	e5d33000 	ldrb	r3, [r3]
800240ec:	e3530000 	cmp	r3, #0
800240f0:	1a000003 	bne	80024104 <namex+0xac>
800240f4:	e51b0008 	ldr	r0, [fp, #-8]
800240f8:	ebfffcb5 	bl	800233d4 <iunlock>
800240fc:	e51b3008 	ldr	r3, [fp, #-8]
80024100:	ea00001e 	b	80024180 <namex+0x128>
80024104:	e3a02000 	mov	r2, #0
80024108:	e51b1018 	ldr	r1, [fp, #-24]	; 0xffffffe8
8002410c:	e51b0008 	ldr	r0, [fp, #-8]
80024110:	ebffff06 	bl	80023d30 <dirlookup>
80024114:	e50b000c 	str	r0, [fp, #-12]
80024118:	e51b300c 	ldr	r3, [fp, #-12]
8002411c:	e3530000 	cmp	r3, #0
80024120:	1a000003 	bne	80024134 <namex+0xdc>
80024124:	e51b0008 	ldr	r0, [fp, #-8]
80024128:	ebfffd06 	bl	80023548 <iunlockput>
8002412c:	e3a03000 	mov	r3, #0
80024130:	ea000012 	b	80024180 <namex+0x128>
80024134:	e51b0008 	ldr	r0, [fp, #-8]
80024138:	ebfffd02 	bl	80023548 <iunlockput>
8002413c:	e51b300c 	ldr	r3, [fp, #-12]
80024140:	e50b3008 	str	r3, [fp, #-8]
80024144:	e51b1018 	ldr	r1, [fp, #-24]	; 0xffffffe8
80024148:	e51b0010 	ldr	r0, [fp, #-16]
8002414c:	ebffff7e 	bl	80023f4c <skipelem>
80024150:	e50b0010 	str	r0, [fp, #-16]
80024154:	e51b3010 	ldr	r3, [fp, #-16]
80024158:	e3530000 	cmp	r3, #0
8002415c:	1affffd3 	bne	800240b0 <namex+0x58>
80024160:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
80024164:	e3530000 	cmp	r3, #0
80024168:	0a000003 	beq	8002417c <namex+0x124>
8002416c:	e51b0008 	ldr	r0, [fp, #-8]
80024170:	ebfffcb9 	bl	8002345c <iput>
80024174:	e3a03000 	mov	r3, #0
80024178:	ea000000 	b	80024180 <namex+0x128>
8002417c:	e51b3008 	ldr	r3, [fp, #-8]
80024180:	e1a00003 	mov	r0, r3
80024184:	e24bd004 	sub	sp, fp, #4
80024188:	e8bd8800 	pop	{fp, pc}
8002418c:	800af85c 	.word	0x800af85c

80024190 <namei>:
80024190:	e92d4800 	push	{fp, lr}
80024194:	e28db004 	add	fp, sp, #4
80024198:	e24dd018 	sub	sp, sp, #24
8002419c:	e50b0018 	str	r0, [fp, #-24]	; 0xffffffe8
800241a0:	e24b3014 	sub	r3, fp, #20
800241a4:	e1a02003 	mov	r2, r3
800241a8:	e3a01000 	mov	r1, #0
800241ac:	e51b0018 	ldr	r0, [fp, #-24]	; 0xffffffe8
800241b0:	ebffffa8 	bl	80024058 <namex>
800241b4:	e1a03000 	mov	r3, r0
800241b8:	e1a00003 	mov	r0, r3
800241bc:	e24bd004 	sub	sp, fp, #4
800241c0:	e8bd8800 	pop	{fp, pc}

800241c4 <nameiparent>:
800241c4:	e92d4800 	push	{fp, lr}
800241c8:	e28db004 	add	fp, sp, #4
800241cc:	e24dd008 	sub	sp, sp, #8
800241d0:	e50b0008 	str	r0, [fp, #-8]
800241d4:	e50b100c 	str	r1, [fp, #-12]
800241d8:	e51b200c 	ldr	r2, [fp, #-12]
800241dc:	e3a01001 	mov	r1, #1
800241e0:	e51b0008 	ldr	r0, [fp, #-8]
800241e4:	ebffff9b 	bl	80024058 <namex>
800241e8:	e1a03000 	mov	r3, r0
800241ec:	e1a00003 	mov	r0, r3
800241f0:	e24bd004 	sub	sp, fp, #4
800241f4:	e8bd8800 	pop	{fp, pc}

800241f8 <initlog>:
800241f8:	e92d4800 	push	{fp, lr}
800241fc:	e28db004 	add	fp, sp, #4
80024200:	e24dd010 	sub	sp, sp, #16
80024204:	e59f1058 	ldr	r1, [pc, #88]	; 80024264 <initlog+0x6c>
80024208:	e59f0058 	ldr	r0, [pc, #88]	; 80024268 <initlog+0x70>
8002420c:	eb0006eb 	bl	80025dc0 <initlock>
80024210:	e24b3014 	sub	r3, fp, #20
80024214:	e1a01003 	mov	r1, r3
80024218:	e3a00001 	mov	r0, #1
8002421c:	ebfffa36 	bl	80022afc <readsb>
80024220:	e51b2014 	ldr	r2, [fp, #-20]	; 0xffffffec
80024224:	e51b3008 	ldr	r3, [fp, #-8]
80024228:	e0423003 	sub	r3, r2, r3
8002422c:	e1a02003 	mov	r2, r3
80024230:	e59f3030 	ldr	r3, [pc, #48]	; 80024268 <initlog+0x70>
80024234:	e5832034 	str	r2, [r3, #52]	; 0x34
80024238:	e51b3008 	ldr	r3, [fp, #-8]
8002423c:	e1a02003 	mov	r2, r3
80024240:	e59f3020 	ldr	r3, [pc, #32]	; 80024268 <initlog+0x70>
80024244:	e5832038 	str	r2, [r3, #56]	; 0x38
80024248:	e59f3018 	ldr	r3, [pc, #24]	; 80024268 <initlog+0x70>
8002424c:	e3a02001 	mov	r2, #1
80024250:	e5832040 	str	r2, [r3, #64]	; 0x40
80024254:	eb00009b 	bl	800244c8 <recover_from_log>
80024258:	e1a00000 	nop			; (mov r0, r0)
8002425c:	e24bd004 	sub	sp, fp, #4
80024260:	e8bd8800 	pop	{fp, pc}
80024264:	800292c0 	.word	0x800292c0
80024268:	800ad6c8 	.word	0x800ad6c8

8002426c <install_trans>:
8002426c:	e92d4800 	push	{fp, lr}
80024270:	e28db004 	add	fp, sp, #4
80024274:	e24dd010 	sub	sp, sp, #16
80024278:	e3a03000 	mov	r3, #0
8002427c:	e50b3008 	str	r3, [fp, #-8]
80024280:	ea000026 	b	80024320 <install_trans+0xb4>
80024284:	e59f30b8 	ldr	r3, [pc, #184]	; 80024344 <install_trans+0xd8>
80024288:	e5933040 	ldr	r3, [r3, #64]	; 0x40
8002428c:	e1a00003 	mov	r0, r3
80024290:	e59f30ac 	ldr	r3, [pc, #172]	; 80024344 <install_trans+0xd8>
80024294:	e5932034 	ldr	r2, [r3, #52]	; 0x34
80024298:	e51b3008 	ldr	r3, [fp, #-8]
8002429c:	e0823003 	add	r3, r2, r3
800242a0:	e2833001 	add	r3, r3, #1
800242a4:	e1a01003 	mov	r1, r3
800242a8:	ebfff217 	bl	80020b0c <bread>
800242ac:	e50b000c 	str	r0, [fp, #-12]
800242b0:	e59f308c 	ldr	r3, [pc, #140]	; 80024344 <install_trans+0xd8>
800242b4:	e5933040 	ldr	r3, [r3, #64]	; 0x40
800242b8:	e1a00003 	mov	r0, r3
800242bc:	e59f2080 	ldr	r2, [pc, #128]	; 80024344 <install_trans+0xd8>
800242c0:	e51b3008 	ldr	r3, [fp, #-8]
800242c4:	e2833010 	add	r3, r3, #16
800242c8:	e1a03103 	lsl	r3, r3, #2
800242cc:	e0823003 	add	r3, r2, r3
800242d0:	e5933008 	ldr	r3, [r3, #8]
800242d4:	e1a01003 	mov	r1, r3
800242d8:	ebfff20b 	bl	80020b0c <bread>
800242dc:	e50b0010 	str	r0, [fp, #-16]
800242e0:	e51b3010 	ldr	r3, [fp, #-16]
800242e4:	e2830018 	add	r0, r3, #24
800242e8:	e51b300c 	ldr	r3, [fp, #-12]
800242ec:	e2833018 	add	r3, r3, #24
800242f0:	e3a02c02 	mov	r2, #512	; 0x200
800242f4:	e1a01003 	mov	r1, r3
800242f8:	ebffefb1 	bl	800201c4 <memmove>
800242fc:	e51b0010 	ldr	r0, [fp, #-16]
80024300:	ebfff215 	bl	80020b5c <bwrite>
80024304:	e51b000c 	ldr	r0, [fp, #-12]
80024308:	ebfff229 	bl	80020bb4 <brelse>
8002430c:	e51b0010 	ldr	r0, [fp, #-16]
80024310:	ebfff227 	bl	80020bb4 <brelse>
80024314:	e51b3008 	ldr	r3, [fp, #-8]
80024318:	e2833001 	add	r3, r3, #1
8002431c:	e50b3008 	str	r3, [fp, #-8]
80024320:	e59f301c 	ldr	r3, [pc, #28]	; 80024344 <install_trans+0xd8>
80024324:	e5933044 	ldr	r3, [r3, #68]	; 0x44
80024328:	e51b2008 	ldr	r2, [fp, #-8]
8002432c:	e1520003 	cmp	r2, r3
80024330:	baffffd3 	blt	80024284 <install_trans+0x18>
80024334:	e1a00000 	nop			; (mov r0, r0)
80024338:	e1a00000 	nop			; (mov r0, r0)
8002433c:	e24bd004 	sub	sp, fp, #4
80024340:	e8bd8800 	pop	{fp, pc}
80024344:	800ad6c8 	.word	0x800ad6c8

80024348 <read_head>:
80024348:	e92d4800 	push	{fp, lr}
8002434c:	e28db004 	add	fp, sp, #4
80024350:	e24dd010 	sub	sp, sp, #16
80024354:	e59f30a4 	ldr	r3, [pc, #164]	; 80024400 <read_head+0xb8>
80024358:	e5933040 	ldr	r3, [r3, #64]	; 0x40
8002435c:	e1a02003 	mov	r2, r3
80024360:	e59f3098 	ldr	r3, [pc, #152]	; 80024400 <read_head+0xb8>
80024364:	e5933034 	ldr	r3, [r3, #52]	; 0x34
80024368:	e1a01003 	mov	r1, r3
8002436c:	e1a00002 	mov	r0, r2
80024370:	ebfff1e5 	bl	80020b0c <bread>
80024374:	e50b000c 	str	r0, [fp, #-12]
80024378:	e51b300c 	ldr	r3, [fp, #-12]
8002437c:	e2833018 	add	r3, r3, #24
80024380:	e50b3010 	str	r3, [fp, #-16]
80024384:	e51b3010 	ldr	r3, [fp, #-16]
80024388:	e5933000 	ldr	r3, [r3]
8002438c:	e59f206c 	ldr	r2, [pc, #108]	; 80024400 <read_head+0xb8>
80024390:	e5823044 	str	r3, [r2, #68]	; 0x44
80024394:	e3a03000 	mov	r3, #0
80024398:	e50b3008 	str	r3, [fp, #-8]
8002439c:	ea00000d 	b	800243d8 <read_head+0x90>
800243a0:	e51b2010 	ldr	r2, [fp, #-16]
800243a4:	e51b3008 	ldr	r3, [fp, #-8]
800243a8:	e1a03103 	lsl	r3, r3, #2
800243ac:	e0823003 	add	r3, r2, r3
800243b0:	e5932004 	ldr	r2, [r3, #4]
800243b4:	e59f1044 	ldr	r1, [pc, #68]	; 80024400 <read_head+0xb8>
800243b8:	e51b3008 	ldr	r3, [fp, #-8]
800243bc:	e2833010 	add	r3, r3, #16
800243c0:	e1a03103 	lsl	r3, r3, #2
800243c4:	e0813003 	add	r3, r1, r3
800243c8:	e5832008 	str	r2, [r3, #8]
800243cc:	e51b3008 	ldr	r3, [fp, #-8]
800243d0:	e2833001 	add	r3, r3, #1
800243d4:	e50b3008 	str	r3, [fp, #-8]
800243d8:	e59f3020 	ldr	r3, [pc, #32]	; 80024400 <read_head+0xb8>
800243dc:	e5933044 	ldr	r3, [r3, #68]	; 0x44
800243e0:	e51b2008 	ldr	r2, [fp, #-8]
800243e4:	e1520003 	cmp	r2, r3
800243e8:	baffffec 	blt	800243a0 <read_head+0x58>
800243ec:	e51b000c 	ldr	r0, [fp, #-12]
800243f0:	ebfff1ef 	bl	80020bb4 <brelse>
800243f4:	e1a00000 	nop			; (mov r0, r0)
800243f8:	e24bd004 	sub	sp, fp, #4
800243fc:	e8bd8800 	pop	{fp, pc}
80024400:	800ad6c8 	.word	0x800ad6c8

80024404 <write_head>:
80024404:	e92d4800 	push	{fp, lr}
80024408:	e28db004 	add	fp, sp, #4
8002440c:	e24dd010 	sub	sp, sp, #16
80024410:	e59f30ac 	ldr	r3, [pc, #172]	; 800244c4 <write_head+0xc0>
80024414:	e5933040 	ldr	r3, [r3, #64]	; 0x40
80024418:	e1a02003 	mov	r2, r3
8002441c:	e59f30a0 	ldr	r3, [pc, #160]	; 800244c4 <write_head+0xc0>
80024420:	e5933034 	ldr	r3, [r3, #52]	; 0x34
80024424:	e1a01003 	mov	r1, r3
80024428:	e1a00002 	mov	r0, r2
8002442c:	ebfff1b6 	bl	80020b0c <bread>
80024430:	e50b000c 	str	r0, [fp, #-12]
80024434:	e51b300c 	ldr	r3, [fp, #-12]
80024438:	e2833018 	add	r3, r3, #24
8002443c:	e50b3010 	str	r3, [fp, #-16]
80024440:	e59f307c 	ldr	r3, [pc, #124]	; 800244c4 <write_head+0xc0>
80024444:	e5932044 	ldr	r2, [r3, #68]	; 0x44
80024448:	e51b3010 	ldr	r3, [fp, #-16]
8002444c:	e5832000 	str	r2, [r3]
80024450:	e3a03000 	mov	r3, #0
80024454:	e50b3008 	str	r3, [fp, #-8]
80024458:	ea00000d 	b	80024494 <write_head+0x90>
8002445c:	e59f2060 	ldr	r2, [pc, #96]	; 800244c4 <write_head+0xc0>
80024460:	e51b3008 	ldr	r3, [fp, #-8]
80024464:	e2833010 	add	r3, r3, #16
80024468:	e1a03103 	lsl	r3, r3, #2
8002446c:	e0823003 	add	r3, r2, r3
80024470:	e5932008 	ldr	r2, [r3, #8]
80024474:	e51b1010 	ldr	r1, [fp, #-16]
80024478:	e51b3008 	ldr	r3, [fp, #-8]
8002447c:	e1a03103 	lsl	r3, r3, #2
80024480:	e0813003 	add	r3, r1, r3
80024484:	e5832004 	str	r2, [r3, #4]
80024488:	e51b3008 	ldr	r3, [fp, #-8]
8002448c:	e2833001 	add	r3, r3, #1
80024490:	e50b3008 	str	r3, [fp, #-8]
80024494:	e59f3028 	ldr	r3, [pc, #40]	; 800244c4 <write_head+0xc0>
80024498:	e5933044 	ldr	r3, [r3, #68]	; 0x44
8002449c:	e51b2008 	ldr	r2, [fp, #-8]
800244a0:	e1520003 	cmp	r2, r3
800244a4:	baffffec 	blt	8002445c <write_head+0x58>
800244a8:	e51b000c 	ldr	r0, [fp, #-12]
800244ac:	ebfff1aa 	bl	80020b5c <bwrite>
800244b0:	e51b000c 	ldr	r0, [fp, #-12]
800244b4:	ebfff1be 	bl	80020bb4 <brelse>
800244b8:	e1a00000 	nop			; (mov r0, r0)
800244bc:	e24bd004 	sub	sp, fp, #4
800244c0:	e8bd8800 	pop	{fp, pc}
800244c4:	800ad6c8 	.word	0x800ad6c8

800244c8 <recover_from_log>:
800244c8:	e92d4800 	push	{fp, lr}
800244cc:	e28db004 	add	fp, sp, #4
800244d0:	ebffff9c 	bl	80024348 <read_head>
800244d4:	ebffff64 	bl	8002426c <install_trans>
800244d8:	e59f3010 	ldr	r3, [pc, #16]	; 800244f0 <recover_from_log+0x28>
800244dc:	e3a02000 	mov	r2, #0
800244e0:	e5832044 	str	r2, [r3, #68]	; 0x44
800244e4:	ebffffc6 	bl	80024404 <write_head>
800244e8:	e1a00000 	nop			; (mov r0, r0)
800244ec:	e8bd8800 	pop	{fp, pc}
800244f0:	800ad6c8 	.word	0x800ad6c8

800244f4 <begin_trans>:
800244f4:	e92d4800 	push	{fp, lr}
800244f8:	e28db004 	add	fp, sp, #4
800244fc:	e59f003c 	ldr	r0, [pc, #60]	; 80024540 <begin_trans+0x4c>
80024500:	eb000640 	bl	80025e08 <acquire>
80024504:	ea000002 	b	80024514 <begin_trans+0x20>
80024508:	e59f1030 	ldr	r1, [pc, #48]	; 80024540 <begin_trans+0x4c>
8002450c:	e59f002c 	ldr	r0, [pc, #44]	; 80024540 <begin_trans+0x4c>
80024510:	eb000518 	bl	80025978 <sleep>
80024514:	e59f3024 	ldr	r3, [pc, #36]	; 80024540 <begin_trans+0x4c>
80024518:	e593303c 	ldr	r3, [r3, #60]	; 0x3c
8002451c:	e3530000 	cmp	r3, #0
80024520:	1afffff8 	bne	80024508 <begin_trans+0x14>
80024524:	e59f3014 	ldr	r3, [pc, #20]	; 80024540 <begin_trans+0x4c>
80024528:	e3a02001 	mov	r2, #1
8002452c:	e583203c 	str	r2, [r3, #60]	; 0x3c
80024530:	e59f0008 	ldr	r0, [pc, #8]	; 80024540 <begin_trans+0x4c>
80024534:	eb00063e 	bl	80025e34 <release>
80024538:	e1a00000 	nop			; (mov r0, r0)
8002453c:	e8bd8800 	pop	{fp, pc}
80024540:	800ad6c8 	.word	0x800ad6c8

80024544 <commit_trans>:
80024544:	e92d4800 	push	{fp, lr}
80024548:	e28db004 	add	fp, sp, #4
8002454c:	e59f304c 	ldr	r3, [pc, #76]	; 800245a0 <commit_trans+0x5c>
80024550:	e5933044 	ldr	r3, [r3, #68]	; 0x44
80024554:	e3530000 	cmp	r3, #0
80024558:	da000005 	ble	80024574 <commit_trans+0x30>
8002455c:	ebffffa8 	bl	80024404 <write_head>
80024560:	ebffff41 	bl	8002426c <install_trans>
80024564:	e59f3034 	ldr	r3, [pc, #52]	; 800245a0 <commit_trans+0x5c>
80024568:	e3a02000 	mov	r2, #0
8002456c:	e5832044 	str	r2, [r3, #68]	; 0x44
80024570:	ebffffa3 	bl	80024404 <write_head>
80024574:	e59f0024 	ldr	r0, [pc, #36]	; 800245a0 <commit_trans+0x5c>
80024578:	eb000622 	bl	80025e08 <acquire>
8002457c:	e59f301c 	ldr	r3, [pc, #28]	; 800245a0 <commit_trans+0x5c>
80024580:	e3a02000 	mov	r2, #0
80024584:	e583203c 	str	r2, [r3, #60]	; 0x3c
80024588:	e59f0010 	ldr	r0, [pc, #16]	; 800245a0 <commit_trans+0x5c>
8002458c:	eb00054e 	bl	80025acc <wakeup>
80024590:	e59f0008 	ldr	r0, [pc, #8]	; 800245a0 <commit_trans+0x5c>
80024594:	eb000626 	bl	80025e34 <release>
80024598:	e1a00000 	nop			; (mov r0, r0)
8002459c:	e8bd8800 	pop	{fp, pc}
800245a0:	800ad6c8 	.word	0x800ad6c8

800245a4 <log_write>:
800245a4:	e92d4800 	push	{fp, lr}
800245a8:	e28db004 	add	fp, sp, #4
800245ac:	e24dd010 	sub	sp, sp, #16
800245b0:	e50b0010 	str	r0, [fp, #-16]
800245b4:	e59f3164 	ldr	r3, [pc, #356]	; 80024720 <log_write+0x17c>
800245b8:	e5933044 	ldr	r3, [r3, #68]	; 0x44
800245bc:	e3530009 	cmp	r3, #9
800245c0:	ca000006 	bgt	800245e0 <log_write+0x3c>
800245c4:	e59f3154 	ldr	r3, [pc, #340]	; 80024720 <log_write+0x17c>
800245c8:	e5932044 	ldr	r2, [r3, #68]	; 0x44
800245cc:	e59f314c 	ldr	r3, [pc, #332]	; 80024720 <log_write+0x17c>
800245d0:	e5933038 	ldr	r3, [r3, #56]	; 0x38
800245d4:	e2433001 	sub	r3, r3, #1
800245d8:	e1520003 	cmp	r2, r3
800245dc:	ba000001 	blt	800245e8 <log_write+0x44>
800245e0:	e59f013c 	ldr	r0, [pc, #316]	; 80024724 <log_write+0x180>
800245e4:	ebfff548 	bl	80021b0c <panic>
800245e8:	e59f3130 	ldr	r3, [pc, #304]	; 80024720 <log_write+0x17c>
800245ec:	e593303c 	ldr	r3, [r3, #60]	; 0x3c
800245f0:	e3530000 	cmp	r3, #0
800245f4:	1a000001 	bne	80024600 <log_write+0x5c>
800245f8:	e59f0128 	ldr	r0, [pc, #296]	; 80024728 <log_write+0x184>
800245fc:	ebfff542 	bl	80021b0c <panic>
80024600:	e3a03000 	mov	r3, #0
80024604:	e50b3008 	str	r3, [fp, #-8]
80024608:	ea00000d 	b	80024644 <log_write+0xa0>
8002460c:	e59f210c 	ldr	r2, [pc, #268]	; 80024720 <log_write+0x17c>
80024610:	e51b3008 	ldr	r3, [fp, #-8]
80024614:	e2833010 	add	r3, r3, #16
80024618:	e1a03103 	lsl	r3, r3, #2
8002461c:	e0823003 	add	r3, r2, r3
80024620:	e5933008 	ldr	r3, [r3, #8]
80024624:	e1a02003 	mov	r2, r3
80024628:	e51b3010 	ldr	r3, [fp, #-16]
8002462c:	e5933008 	ldr	r3, [r3, #8]
80024630:	e1520003 	cmp	r2, r3
80024634:	0a000008 	beq	8002465c <log_write+0xb8>
80024638:	e51b3008 	ldr	r3, [fp, #-8]
8002463c:	e2833001 	add	r3, r3, #1
80024640:	e50b3008 	str	r3, [fp, #-8]
80024644:	e59f30d4 	ldr	r3, [pc, #212]	; 80024720 <log_write+0x17c>
80024648:	e5933044 	ldr	r3, [r3, #68]	; 0x44
8002464c:	e51b2008 	ldr	r2, [fp, #-8]
80024650:	e1520003 	cmp	r2, r3
80024654:	baffffec 	blt	8002460c <log_write+0x68>
80024658:	ea000000 	b	80024660 <log_write+0xbc>
8002465c:	e1a00000 	nop			; (mov r0, r0)
80024660:	e51b3010 	ldr	r3, [fp, #-16]
80024664:	e5933008 	ldr	r3, [r3, #8]
80024668:	e1a01003 	mov	r1, r3
8002466c:	e59f20ac 	ldr	r2, [pc, #172]	; 80024720 <log_write+0x17c>
80024670:	e51b3008 	ldr	r3, [fp, #-8]
80024674:	e2833010 	add	r3, r3, #16
80024678:	e1a03103 	lsl	r3, r3, #2
8002467c:	e0823003 	add	r3, r2, r3
80024680:	e5831008 	str	r1, [r3, #8]
80024684:	e51b3010 	ldr	r3, [fp, #-16]
80024688:	e5930004 	ldr	r0, [r3, #4]
8002468c:	e59f308c 	ldr	r3, [pc, #140]	; 80024720 <log_write+0x17c>
80024690:	e5932034 	ldr	r2, [r3, #52]	; 0x34
80024694:	e51b3008 	ldr	r3, [fp, #-8]
80024698:	e0823003 	add	r3, r2, r3
8002469c:	e2833001 	add	r3, r3, #1
800246a0:	e1a01003 	mov	r1, r3
800246a4:	ebfff118 	bl	80020b0c <bread>
800246a8:	e50b000c 	str	r0, [fp, #-12]
800246ac:	e51b300c 	ldr	r3, [fp, #-12]
800246b0:	e2830018 	add	r0, r3, #24
800246b4:	e51b3010 	ldr	r3, [fp, #-16]
800246b8:	e2833018 	add	r3, r3, #24
800246bc:	e3a02c02 	mov	r2, #512	; 0x200
800246c0:	e1a01003 	mov	r1, r3
800246c4:	ebffeebe 	bl	800201c4 <memmove>
800246c8:	e51b000c 	ldr	r0, [fp, #-12]
800246cc:	ebfff122 	bl	80020b5c <bwrite>
800246d0:	e51b000c 	ldr	r0, [fp, #-12]
800246d4:	ebfff136 	bl	80020bb4 <brelse>
800246d8:	e59f3040 	ldr	r3, [pc, #64]	; 80024720 <log_write+0x17c>
800246dc:	e5933044 	ldr	r3, [r3, #68]	; 0x44
800246e0:	e51b2008 	ldr	r2, [fp, #-8]
800246e4:	e1520003 	cmp	r2, r3
800246e8:	1a000004 	bne	80024700 <log_write+0x15c>
800246ec:	e59f302c 	ldr	r3, [pc, #44]	; 80024720 <log_write+0x17c>
800246f0:	e5933044 	ldr	r3, [r3, #68]	; 0x44
800246f4:	e2833001 	add	r3, r3, #1
800246f8:	e59f2020 	ldr	r2, [pc, #32]	; 80024720 <log_write+0x17c>
800246fc:	e5823044 	str	r3, [r2, #68]	; 0x44
80024700:	e51b3010 	ldr	r3, [fp, #-16]
80024704:	e5933000 	ldr	r3, [r3]
80024708:	e3832004 	orr	r2, r3, #4
8002470c:	e51b3010 	ldr	r3, [fp, #-16]
80024710:	e5832000 	str	r2, [r3]
80024714:	e1a00000 	nop			; (mov r0, r0)
80024718:	e24bd004 	sub	sp, fp, #4
8002471c:	e8bd8800 	pop	{fp, pc}
80024720:	800ad6c8 	.word	0x800ad6c8
80024724:	800292c4 	.word	0x800292c4
80024728:	800292dc 	.word	0x800292dc

8002472c <kmain>:
8002472c:	e92d4800 	push	{fp, lr}
80024730:	e28db004 	add	fp, sp, #4
80024734:	e24dd008 	sub	sp, sp, #8
80024738:	e59f30a4 	ldr	r3, [pc, #164]	; 800247e4 <kmain+0xb8>
8002473c:	e59f20a4 	ldr	r2, [pc, #164]	; 800247e8 <kmain+0xbc>
80024740:	e5832000 	str	r2, [r3]
80024744:	e59f00a0 	ldr	r0, [pc, #160]	; 800247ec <kmain+0xc0>
80024748:	eb001129 	bl	80028bf4 <uart_init>
8002474c:	e59f309c 	ldr	r3, [pc, #156]	; 800247f0 <kmain+0xc4>
80024750:	e50b3008 	str	r3, [fp, #-8]
80024754:	eb000d24 	bl	80027bec <init_vmm>
80024758:	e59f3094 	ldr	r3, [pc, #148]	; 800247f4 <kmain+0xc8>
8002475c:	e2833fff 	add	r3, r3, #1020	; 0x3fc
80024760:	e2833003 	add	r3, r3, #3
80024764:	e3c33fff 	bic	r3, r3, #1020	; 0x3fc
80024768:	e3c33003 	bic	r3, r3, #3
8002476c:	e51b1008 	ldr	r1, [fp, #-8]
80024770:	e1a00003 	mov	r0, r3
80024774:	eb000d50 	bl	80027cbc <kpt_freerange>
80024778:	e51b3008 	ldr	r3, [fp, #-8]
8002477c:	e2833b01 	add	r3, r3, #1024	; 0x400
80024780:	e59f1070 	ldr	r1, [pc, #112]	; 800247f8 <kmain+0xcc>
80024784:	e1a00003 	mov	r0, r3
80024788:	eb000d4b 	bl	80027cbc <kpt_freerange>
8002478c:	e3a01302 	mov	r1, #134217728	; 0x8000000
80024790:	e3a00601 	mov	r0, #1048576	; 0x100000
80024794:	eb001011 	bl	800287e0 <paging_init>
80024798:	ebfff184 	bl	80020db0 <kmem_init>
8002479c:	e3a01322 	mov	r1, #-2013265920	; 0x88000000
800247a0:	e59f0050 	ldr	r0, [pc, #80]	; 800247f8 <kmain+0xcc>
800247a4:	ebfff18a 	bl	80020dd4 <kmem_init2>
800247a8:	eb000c13 	bl	800277fc <trap_init>
800247ac:	e59f0048 	ldr	r0, [pc, #72]	; 800247fc <kmain+0xd0>
800247b0:	eb00102b 	bl	80028864 <pic_init>
800247b4:	eb00113f 	bl	80028cb8 <uart_enable_rx>
800247b8:	ebfff63e 	bl	800220b8 <consoleinit>
800247bc:	eb0001b7 	bl	80024ea0 <pinit>
800247c0:	ebfff040 	bl	800208c8 <binit>
800247c4:	ebfff788 	bl	800225ec <fileinit>
800247c8:	ebfff9ba 	bl	80022eb8 <iinit>
800247cc:	eb00000b 	bl	80024800 <ideinit>
800247d0:	e3a0000a 	mov	r0, #10
800247d4:	eb0010b5 	bl	80028ab0 <timer_init>
800247d8:	ebffef64 	bl	80020570 <sti>
800247dc:	eb000224 	bl	80025074 <userinit>
800247e0:	eb0003da 	bl	80025750 <scheduler>
800247e4:	800ad818 	.word	0x800ad818
800247e8:	800ad738 	.word	0x800ad738
800247ec:	901f1000 	.word	0x901f1000
800247f0:	800f0000 	.word	0x800f0000
800247f4:	800b0000 	.word	0x800b0000
800247f8:	80100000 	.word	0x80100000
800247fc:	90140000 	.word	0x90140000

80024800 <ideinit>:
80024800:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
80024804:	e28db000 	add	fp, sp, #0
80024808:	e59f3028 	ldr	r3, [pc, #40]	; 80024838 <ideinit+0x38>
8002480c:	e59f2028 	ldr	r2, [pc, #40]	; 8002483c <ideinit+0x3c>
80024810:	e5832000 	str	r2, [r3]
80024814:	e59f3024 	ldr	r3, [pc, #36]	; 80024840 <ideinit+0x40>
80024818:	e1a034a3 	lsr	r3, r3, #9
8002481c:	e1a02003 	mov	r2, r3
80024820:	e59f301c 	ldr	r3, [pc, #28]	; 80024844 <ideinit+0x44>
80024824:	e5832000 	str	r2, [r3]
80024828:	e1a00000 	nop			; (mov r0, r0)
8002482c:	e28bd000 	add	sp, fp, #0
80024830:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
80024834:	e12fff1e 	bx	lr
80024838:	800ad820 	.word	0x800ad820
8002483c:	8002a0dc 	.word	0x8002a0dc
80024840:	00080000 	.word	0x00080000
80024844:	800ad81c 	.word	0x800ad81c

80024848 <ideintr>:
80024848:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
8002484c:	e28db000 	add	fp, sp, #0
80024850:	e1a00000 	nop			; (mov r0, r0)
80024854:	e28bd000 	add	sp, fp, #0
80024858:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
8002485c:	e12fff1e 	bx	lr

80024860 <iderw>:
80024860:	e92d4800 	push	{fp, lr}
80024864:	e28db004 	add	fp, sp, #4
80024868:	e24dd010 	sub	sp, sp, #16
8002486c:	e50b0010 	str	r0, [fp, #-16]
80024870:	e51b3010 	ldr	r3, [fp, #-16]
80024874:	e5933000 	ldr	r3, [r3]
80024878:	e2033001 	and	r3, r3, #1
8002487c:	e3530000 	cmp	r3, #0
80024880:	1a000001 	bne	8002488c <iderw+0x2c>
80024884:	e59f00ec 	ldr	r0, [pc, #236]	; 80024978 <iderw+0x118>
80024888:	ebfff49f 	bl	80021b0c <panic>
8002488c:	e51b3010 	ldr	r3, [fp, #-16]
80024890:	e5933000 	ldr	r3, [r3]
80024894:	e2033006 	and	r3, r3, #6
80024898:	e3530002 	cmp	r3, #2
8002489c:	1a000001 	bne	800248a8 <iderw+0x48>
800248a0:	e59f00d4 	ldr	r0, [pc, #212]	; 8002497c <iderw+0x11c>
800248a4:	ebfff498 	bl	80021b0c <panic>
800248a8:	e51b3010 	ldr	r3, [fp, #-16]
800248ac:	e5933004 	ldr	r3, [r3, #4]
800248b0:	e3530001 	cmp	r3, #1
800248b4:	0a000001 	beq	800248c0 <iderw+0x60>
800248b8:	e59f00c0 	ldr	r0, [pc, #192]	; 80024980 <iderw+0x120>
800248bc:	ebfff492 	bl	80021b0c <panic>
800248c0:	e51b3010 	ldr	r3, [fp, #-16]
800248c4:	e5933008 	ldr	r3, [r3, #8]
800248c8:	e59f20b4 	ldr	r2, [pc, #180]	; 80024984 <iderw+0x124>
800248cc:	e5922000 	ldr	r2, [r2]
800248d0:	e1530002 	cmp	r3, r2
800248d4:	3a000001 	bcc	800248e0 <iderw+0x80>
800248d8:	e59f00a8 	ldr	r0, [pc, #168]	; 80024988 <iderw+0x128>
800248dc:	ebfff48a 	bl	80021b0c <panic>
800248e0:	e59f30a4 	ldr	r3, [pc, #164]	; 8002498c <iderw+0x12c>
800248e4:	e5932000 	ldr	r2, [r3]
800248e8:	e51b3010 	ldr	r3, [fp, #-16]
800248ec:	e5933008 	ldr	r3, [r3, #8]
800248f0:	e1a03483 	lsl	r3, r3, #9
800248f4:	e0823003 	add	r3, r2, r3
800248f8:	e50b3008 	str	r3, [fp, #-8]
800248fc:	e51b3010 	ldr	r3, [fp, #-16]
80024900:	e5933000 	ldr	r3, [r3]
80024904:	e2033004 	and	r3, r3, #4
80024908:	e3530000 	cmp	r3, #0
8002490c:	0a00000b 	beq	80024940 <iderw+0xe0>
80024910:	e51b3010 	ldr	r3, [fp, #-16]
80024914:	e5933000 	ldr	r3, [r3]
80024918:	e3c32004 	bic	r2, r3, #4
8002491c:	e51b3010 	ldr	r3, [fp, #-16]
80024920:	e5832000 	str	r2, [r3]
80024924:	e51b3010 	ldr	r3, [fp, #-16]
80024928:	e2833018 	add	r3, r3, #24
8002492c:	e3a02c02 	mov	r2, #512	; 0x200
80024930:	e1a01003 	mov	r1, r3
80024934:	e51b0008 	ldr	r0, [fp, #-8]
80024938:	ebffee21 	bl	800201c4 <memmove>
8002493c:	ea000005 	b	80024958 <iderw+0xf8>
80024940:	e51b3010 	ldr	r3, [fp, #-16]
80024944:	e2833018 	add	r3, r3, #24
80024948:	e3a02c02 	mov	r2, #512	; 0x200
8002494c:	e51b1008 	ldr	r1, [fp, #-8]
80024950:	e1a00003 	mov	r0, r3
80024954:	ebffee1a 	bl	800201c4 <memmove>
80024958:	e51b3010 	ldr	r3, [fp, #-16]
8002495c:	e5933000 	ldr	r3, [r3]
80024960:	e3832002 	orr	r2, r3, #2
80024964:	e51b3010 	ldr	r3, [fp, #-16]
80024968:	e5832000 	str	r2, [r3]
8002496c:	e1a00000 	nop			; (mov r0, r0)
80024970:	e24bd004 	sub	sp, fp, #4
80024974:	e8bd8800 	pop	{fp, pc}
80024978:	800292f4 	.word	0x800292f4
8002497c:	80029308 	.word	0x80029308
80024980:	80029320 	.word	0x80029320
80024984:	800ad81c 	.word	0x800ad81c
80024988:	80029340 	.word	0x80029340
8002498c:	800ad820 	.word	0x800ad820

80024990 <pipealloc>:
80024990:	e92d4800 	push	{fp, lr}
80024994:	e28db004 	add	fp, sp, #4
80024998:	e24dd010 	sub	sp, sp, #16
8002499c:	e50b0010 	str	r0, [fp, #-16]
800249a0:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
800249a4:	e3a03000 	mov	r3, #0
800249a8:	e50b3008 	str	r3, [fp, #-8]
800249ac:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
800249b0:	e3a02000 	mov	r2, #0
800249b4:	e5832000 	str	r2, [r3]
800249b8:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
800249bc:	e5932000 	ldr	r2, [r3]
800249c0:	e51b3010 	ldr	r3, [fp, #-16]
800249c4:	e5832000 	str	r2, [r3]
800249c8:	ebfff710 	bl	80022610 <filealloc>
800249cc:	e1a02000 	mov	r2, r0
800249d0:	e51b3010 	ldr	r3, [fp, #-16]
800249d4:	e5832000 	str	r2, [r3]
800249d8:	e51b3010 	ldr	r3, [fp, #-16]
800249dc:	e5933000 	ldr	r3, [r3]
800249e0:	e3530000 	cmp	r3, #0
800249e4:	0a000042 	beq	80024af4 <pipealloc+0x164>
800249e8:	ebfff708 	bl	80022610 <filealloc>
800249ec:	e1a02000 	mov	r2, r0
800249f0:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
800249f4:	e5832000 	str	r2, [r3]
800249f8:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
800249fc:	e5933000 	ldr	r3, [r3]
80024a00:	e3530000 	cmp	r3, #0
80024a04:	0a00003a 	beq	80024af4 <pipealloc+0x164>
80024a08:	e3a00f91 	mov	r0, #580	; 0x244
80024a0c:	ebfff30e 	bl	8002164c <get_order>
80024a10:	e1a03000 	mov	r3, r0
80024a14:	e1a00003 	mov	r0, r3
80024a18:	ebfff281 	bl	80021424 <kmalloc>
80024a1c:	e50b0008 	str	r0, [fp, #-8]
80024a20:	e51b3008 	ldr	r3, [fp, #-8]
80024a24:	e3530000 	cmp	r3, #0
80024a28:	0a000033 	beq	80024afc <pipealloc+0x16c>
80024a2c:	e51b3008 	ldr	r3, [fp, #-8]
80024a30:	e3a02001 	mov	r2, #1
80024a34:	e583223c 	str	r2, [r3, #572]	; 0x23c
80024a38:	e51b3008 	ldr	r3, [fp, #-8]
80024a3c:	e3a02001 	mov	r2, #1
80024a40:	e5832240 	str	r2, [r3, #576]	; 0x240
80024a44:	e51b3008 	ldr	r3, [fp, #-8]
80024a48:	e3a02000 	mov	r2, #0
80024a4c:	e5832238 	str	r2, [r3, #568]	; 0x238
80024a50:	e51b3008 	ldr	r3, [fp, #-8]
80024a54:	e3a02000 	mov	r2, #0
80024a58:	e5832234 	str	r2, [r3, #564]	; 0x234
80024a5c:	e51b3008 	ldr	r3, [fp, #-8]
80024a60:	e59f110c 	ldr	r1, [pc, #268]	; 80024b74 <pipealloc+0x1e4>
80024a64:	e1a00003 	mov	r0, r3
80024a68:	eb0004d4 	bl	80025dc0 <initlock>
80024a6c:	e51b3010 	ldr	r3, [fp, #-16]
80024a70:	e5933000 	ldr	r3, [r3]
80024a74:	e3a02001 	mov	r2, #1
80024a78:	e5c32000 	strb	r2, [r3]
80024a7c:	e51b3010 	ldr	r3, [fp, #-16]
80024a80:	e5933000 	ldr	r3, [r3]
80024a84:	e3a02001 	mov	r2, #1
80024a88:	e5c32008 	strb	r2, [r3, #8]
80024a8c:	e51b3010 	ldr	r3, [fp, #-16]
80024a90:	e5933000 	ldr	r3, [r3]
80024a94:	e3a02000 	mov	r2, #0
80024a98:	e5c32009 	strb	r2, [r3, #9]
80024a9c:	e51b3010 	ldr	r3, [fp, #-16]
80024aa0:	e5933000 	ldr	r3, [r3]
80024aa4:	e51b2008 	ldr	r2, [fp, #-8]
80024aa8:	e583200c 	str	r2, [r3, #12]
80024aac:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
80024ab0:	e5933000 	ldr	r3, [r3]
80024ab4:	e3a02001 	mov	r2, #1
80024ab8:	e5c32000 	strb	r2, [r3]
80024abc:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
80024ac0:	e5933000 	ldr	r3, [r3]
80024ac4:	e3a02000 	mov	r2, #0
80024ac8:	e5c32008 	strb	r2, [r3, #8]
80024acc:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
80024ad0:	e5933000 	ldr	r3, [r3]
80024ad4:	e3a02001 	mov	r2, #1
80024ad8:	e5c32009 	strb	r2, [r3, #9]
80024adc:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
80024ae0:	e5933000 	ldr	r3, [r3]
80024ae4:	e51b2008 	ldr	r2, [fp, #-8]
80024ae8:	e583200c 	str	r2, [r3, #12]
80024aec:	e3a03000 	mov	r3, #0
80024af0:	ea00001c 	b	80024b68 <pipealloc+0x1d8>
80024af4:	e1a00000 	nop			; (mov r0, r0)
80024af8:	ea000000 	b	80024b00 <pipealloc+0x170>
80024afc:	e1a00000 	nop			; (mov r0, r0)
80024b00:	e51b3008 	ldr	r3, [fp, #-8]
80024b04:	e3530000 	cmp	r3, #0
80024b08:	0a000005 	beq	80024b24 <pipealloc+0x194>
80024b0c:	e3a00f91 	mov	r0, #580	; 0x244
80024b10:	ebfff2cd 	bl	8002164c <get_order>
80024b14:	e1a03000 	mov	r3, r0
80024b18:	e1a01003 	mov	r1, r3
80024b1c:	e51b0008 	ldr	r0, [fp, #-8]
80024b20:	ebfff296 	bl	80021580 <kfree>
80024b24:	e51b3010 	ldr	r3, [fp, #-16]
80024b28:	e5933000 	ldr	r3, [r3]
80024b2c:	e3530000 	cmp	r3, #0
80024b30:	0a000003 	beq	80024b44 <pipealloc+0x1b4>
80024b34:	e51b3010 	ldr	r3, [fp, #-16]
80024b38:	e5933000 	ldr	r3, [r3]
80024b3c:	e1a00003 	mov	r0, r3
80024b40:	ebfff6ee 	bl	80022700 <fileclose>
80024b44:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
80024b48:	e5933000 	ldr	r3, [r3]
80024b4c:	e3530000 	cmp	r3, #0
80024b50:	0a000003 	beq	80024b64 <pipealloc+0x1d4>
80024b54:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
80024b58:	e5933000 	ldr	r3, [r3]
80024b5c:	e1a00003 	mov	r0, r3
80024b60:	ebfff6e6 	bl	80022700 <fileclose>
80024b64:	e3e03000 	mvn	r3, #0
80024b68:	e1a00003 	mov	r0, r3
80024b6c:	e24bd004 	sub	sp, fp, #4
80024b70:	e8bd8800 	pop	{fp, pc}
80024b74:	8002935c 	.word	0x8002935c

80024b78 <pipeclose>:
80024b78:	e92d4800 	push	{fp, lr}
80024b7c:	e28db004 	add	fp, sp, #4
80024b80:	e24dd008 	sub	sp, sp, #8
80024b84:	e50b0008 	str	r0, [fp, #-8]
80024b88:	e50b100c 	str	r1, [fp, #-12]
80024b8c:	e51b3008 	ldr	r3, [fp, #-8]
80024b90:	e1a00003 	mov	r0, r3
80024b94:	eb00049b 	bl	80025e08 <acquire>
80024b98:	e51b300c 	ldr	r3, [fp, #-12]
80024b9c:	e3530000 	cmp	r3, #0
80024ba0:	0a000007 	beq	80024bc4 <pipeclose+0x4c>
80024ba4:	e51b3008 	ldr	r3, [fp, #-8]
80024ba8:	e3a02000 	mov	r2, #0
80024bac:	e5832240 	str	r2, [r3, #576]	; 0x240
80024bb0:	e51b3008 	ldr	r3, [fp, #-8]
80024bb4:	e2833f8d 	add	r3, r3, #564	; 0x234
80024bb8:	e1a00003 	mov	r0, r3
80024bbc:	eb0003c2 	bl	80025acc <wakeup>
80024bc0:	ea000006 	b	80024be0 <pipeclose+0x68>
80024bc4:	e51b3008 	ldr	r3, [fp, #-8]
80024bc8:	e3a02000 	mov	r2, #0
80024bcc:	e583223c 	str	r2, [r3, #572]	; 0x23c
80024bd0:	e51b3008 	ldr	r3, [fp, #-8]
80024bd4:	e2833f8e 	add	r3, r3, #568	; 0x238
80024bd8:	e1a00003 	mov	r0, r3
80024bdc:	eb0003ba 	bl	80025acc <wakeup>
80024be0:	e51b3008 	ldr	r3, [fp, #-8]
80024be4:	e593323c 	ldr	r3, [r3, #572]	; 0x23c
80024be8:	e3530000 	cmp	r3, #0
80024bec:	1a00000d 	bne	80024c28 <pipeclose+0xb0>
80024bf0:	e51b3008 	ldr	r3, [fp, #-8]
80024bf4:	e5933240 	ldr	r3, [r3, #576]	; 0x240
80024bf8:	e3530000 	cmp	r3, #0
80024bfc:	1a000009 	bne	80024c28 <pipeclose+0xb0>
80024c00:	e51b3008 	ldr	r3, [fp, #-8]
80024c04:	e1a00003 	mov	r0, r3
80024c08:	eb000489 	bl	80025e34 <release>
80024c0c:	e3a00f91 	mov	r0, #580	; 0x244
80024c10:	ebfff28d 	bl	8002164c <get_order>
80024c14:	e1a03000 	mov	r3, r0
80024c18:	e1a01003 	mov	r1, r3
80024c1c:	e51b0008 	ldr	r0, [fp, #-8]
80024c20:	ebfff256 	bl	80021580 <kfree>
80024c24:	ea000003 	b	80024c38 <pipeclose+0xc0>
80024c28:	e51b3008 	ldr	r3, [fp, #-8]
80024c2c:	e1a00003 	mov	r0, r3
80024c30:	eb00047f 	bl	80025e34 <release>
80024c34:	e1a00000 	nop			; (mov r0, r0)
80024c38:	e1a00000 	nop			; (mov r0, r0)
80024c3c:	e24bd004 	sub	sp, fp, #4
80024c40:	e8bd8800 	pop	{fp, pc}

80024c44 <pipewrite>:
80024c44:	e92d4800 	push	{fp, lr}
80024c48:	e28db004 	add	fp, sp, #4
80024c4c:	e24dd018 	sub	sp, sp, #24
80024c50:	e50b0010 	str	r0, [fp, #-16]
80024c54:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
80024c58:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
80024c5c:	e51b3010 	ldr	r3, [fp, #-16]
80024c60:	e1a00003 	mov	r0, r3
80024c64:	eb000467 	bl	80025e08 <acquire>
80024c68:	e3a03000 	mov	r3, #0
80024c6c:	e50b3008 	str	r3, [fp, #-8]
80024c70:	ea00002b 	b	80024d24 <pipewrite+0xe0>
80024c74:	e51b3010 	ldr	r3, [fp, #-16]
80024c78:	e593323c 	ldr	r3, [r3, #572]	; 0x23c
80024c7c:	e3530000 	cmp	r3, #0
80024c80:	1a000004 	bne	80024c98 <pipewrite+0x54>
80024c84:	e51b3010 	ldr	r3, [fp, #-16]
80024c88:	e1a00003 	mov	r0, r3
80024c8c:	eb000468 	bl	80025e34 <release>
80024c90:	e3e03000 	mvn	r3, #0
80024c94:	ea00002e 	b	80024d54 <pipewrite+0x110>
80024c98:	e51b3010 	ldr	r3, [fp, #-16]
80024c9c:	e2833f8d 	add	r3, r3, #564	; 0x234
80024ca0:	e1a00003 	mov	r0, r3
80024ca4:	eb000388 	bl	80025acc <wakeup>
80024ca8:	e51b3010 	ldr	r3, [fp, #-16]
80024cac:	e2833f8e 	add	r3, r3, #568	; 0x238
80024cb0:	e51b2010 	ldr	r2, [fp, #-16]
80024cb4:	e1a01002 	mov	r1, r2
80024cb8:	e1a00003 	mov	r0, r3
80024cbc:	eb00032d 	bl	80025978 <sleep>
80024cc0:	e51b3010 	ldr	r3, [fp, #-16]
80024cc4:	e5932238 	ldr	r2, [r3, #568]	; 0x238
80024cc8:	e51b3010 	ldr	r3, [fp, #-16]
80024ccc:	e5933234 	ldr	r3, [r3, #564]	; 0x234
80024cd0:	e2833c02 	add	r3, r3, #512	; 0x200
80024cd4:	e1520003 	cmp	r2, r3
80024cd8:	0affffe5 	beq	80024c74 <pipewrite+0x30>
80024cdc:	e51b3008 	ldr	r3, [fp, #-8]
80024ce0:	e51b2014 	ldr	r2, [fp, #-20]	; 0xffffffec
80024ce4:	e0822003 	add	r2, r2, r3
80024ce8:	e51b3010 	ldr	r3, [fp, #-16]
80024cec:	e5933238 	ldr	r3, [r3, #568]	; 0x238
80024cf0:	e2830001 	add	r0, r3, #1
80024cf4:	e51b1010 	ldr	r1, [fp, #-16]
80024cf8:	e5810238 	str	r0, [r1, #568]	; 0x238
80024cfc:	e1a03b83 	lsl	r3, r3, #23
80024d00:	e1a03ba3 	lsr	r3, r3, #23
80024d04:	e5d21000 	ldrb	r1, [r2]
80024d08:	e51b2010 	ldr	r2, [fp, #-16]
80024d0c:	e0823003 	add	r3, r2, r3
80024d10:	e1a02001 	mov	r2, r1
80024d14:	e5c32034 	strb	r2, [r3, #52]	; 0x34
80024d18:	e51b3008 	ldr	r3, [fp, #-8]
80024d1c:	e2833001 	add	r3, r3, #1
80024d20:	e50b3008 	str	r3, [fp, #-8]
80024d24:	e51b2008 	ldr	r2, [fp, #-8]
80024d28:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
80024d2c:	e1520003 	cmp	r2, r3
80024d30:	baffffe2 	blt	80024cc0 <pipewrite+0x7c>
80024d34:	e51b3010 	ldr	r3, [fp, #-16]
80024d38:	e2833f8d 	add	r3, r3, #564	; 0x234
80024d3c:	e1a00003 	mov	r0, r3
80024d40:	eb000361 	bl	80025acc <wakeup>
80024d44:	e51b3010 	ldr	r3, [fp, #-16]
80024d48:	e1a00003 	mov	r0, r3
80024d4c:	eb000438 	bl	80025e34 <release>
80024d50:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
80024d54:	e1a00003 	mov	r0, r3
80024d58:	e24bd004 	sub	sp, fp, #4
80024d5c:	e8bd8800 	pop	{fp, pc}

80024d60 <piperead>:
80024d60:	e92d4800 	push	{fp, lr}
80024d64:	e28db004 	add	fp, sp, #4
80024d68:	e24dd018 	sub	sp, sp, #24
80024d6c:	e50b0010 	str	r0, [fp, #-16]
80024d70:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
80024d74:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
80024d78:	e51b3010 	ldr	r3, [fp, #-16]
80024d7c:	e1a00003 	mov	r0, r3
80024d80:	eb000420 	bl	80025e08 <acquire>
80024d84:	ea00000f 	b	80024dc8 <piperead+0x68>
80024d88:	e59f310c 	ldr	r3, [pc, #268]	; 80024e9c <piperead+0x13c>
80024d8c:	e5933000 	ldr	r3, [r3]
80024d90:	e5933024 	ldr	r3, [r3, #36]	; 0x24
80024d94:	e3530000 	cmp	r3, #0
80024d98:	0a000004 	beq	80024db0 <piperead+0x50>
80024d9c:	e51b3010 	ldr	r3, [fp, #-16]
80024da0:	e1a00003 	mov	r0, r3
80024da4:	eb000422 	bl	80025e34 <release>
80024da8:	e3e03000 	mvn	r3, #0
80024dac:	ea000037 	b	80024e90 <piperead+0x130>
80024db0:	e51b3010 	ldr	r3, [fp, #-16]
80024db4:	e2833f8d 	add	r3, r3, #564	; 0x234
80024db8:	e51b2010 	ldr	r2, [fp, #-16]
80024dbc:	e1a01002 	mov	r1, r2
80024dc0:	e1a00003 	mov	r0, r3
80024dc4:	eb0002eb 	bl	80025978 <sleep>
80024dc8:	e51b3010 	ldr	r3, [fp, #-16]
80024dcc:	e5932234 	ldr	r2, [r3, #564]	; 0x234
80024dd0:	e51b3010 	ldr	r3, [fp, #-16]
80024dd4:	e5933238 	ldr	r3, [r3, #568]	; 0x238
80024dd8:	e1520003 	cmp	r2, r3
80024ddc:	1a000003 	bne	80024df0 <piperead+0x90>
80024de0:	e51b3010 	ldr	r3, [fp, #-16]
80024de4:	e5933240 	ldr	r3, [r3, #576]	; 0x240
80024de8:	e3530000 	cmp	r3, #0
80024dec:	1affffe5 	bne	80024d88 <piperead+0x28>
80024df0:	e3a03000 	mov	r3, #0
80024df4:	e50b3008 	str	r3, [fp, #-8]
80024df8:	ea000016 	b	80024e58 <piperead+0xf8>
80024dfc:	e51b3010 	ldr	r3, [fp, #-16]
80024e00:	e5932234 	ldr	r2, [r3, #564]	; 0x234
80024e04:	e51b3010 	ldr	r3, [fp, #-16]
80024e08:	e5933238 	ldr	r3, [r3, #568]	; 0x238
80024e0c:	e1520003 	cmp	r2, r3
80024e10:	0a000015 	beq	80024e6c <piperead+0x10c>
80024e14:	e51b3010 	ldr	r3, [fp, #-16]
80024e18:	e5933234 	ldr	r3, [r3, #564]	; 0x234
80024e1c:	e2831001 	add	r1, r3, #1
80024e20:	e51b2010 	ldr	r2, [fp, #-16]
80024e24:	e5821234 	str	r1, [r2, #564]	; 0x234
80024e28:	e1a03b83 	lsl	r3, r3, #23
80024e2c:	e1a03ba3 	lsr	r3, r3, #23
80024e30:	e51b2008 	ldr	r2, [fp, #-8]
80024e34:	e51b1014 	ldr	r1, [fp, #-20]	; 0xffffffec
80024e38:	e0812002 	add	r2, r1, r2
80024e3c:	e51b1010 	ldr	r1, [fp, #-16]
80024e40:	e0813003 	add	r3, r1, r3
80024e44:	e5d33034 	ldrb	r3, [r3, #52]	; 0x34
80024e48:	e5c23000 	strb	r3, [r2]
80024e4c:	e51b3008 	ldr	r3, [fp, #-8]
80024e50:	e2833001 	add	r3, r3, #1
80024e54:	e50b3008 	str	r3, [fp, #-8]
80024e58:	e51b2008 	ldr	r2, [fp, #-8]
80024e5c:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
80024e60:	e1520003 	cmp	r2, r3
80024e64:	baffffe4 	blt	80024dfc <piperead+0x9c>
80024e68:	ea000000 	b	80024e70 <piperead+0x110>
80024e6c:	e1a00000 	nop			; (mov r0, r0)
80024e70:	e51b3010 	ldr	r3, [fp, #-16]
80024e74:	e2833f8e 	add	r3, r3, #568	; 0x238
80024e78:	e1a00003 	mov	r0, r3
80024e7c:	eb000312 	bl	80025acc <wakeup>
80024e80:	e51b3010 	ldr	r3, [fp, #-16]
80024e84:	e1a00003 	mov	r0, r3
80024e88:	eb0003e9 	bl	80025e34 <release>
80024e8c:	e51b3008 	ldr	r3, [fp, #-8]
80024e90:	e1a00003 	mov	r0, r3
80024e94:	e24bd004 	sub	sp, fp, #4
80024e98:	e8bd8800 	pop	{fp, pc}
80024e9c:	800af85c 	.word	0x800af85c

80024ea0 <pinit>:
80024ea0:	e92d4800 	push	{fp, lr}
80024ea4:	e28db004 	add	fp, sp, #4
80024ea8:	e59f100c 	ldr	r1, [pc, #12]	; 80024ebc <pinit+0x1c>
80024eac:	e59f000c 	ldr	r0, [pc, #12]	; 80024ec0 <pinit+0x20>
80024eb0:	eb0003c2 	bl	80025dc0 <initlock>
80024eb4:	e1a00000 	nop			; (mov r0, r0)
80024eb8:	e8bd8800 	pop	{fp, pc}
80024ebc:	80029364 	.word	0x80029364
80024ec0:	800ad824 	.word	0x800ad824

80024ec4 <allocproc>:
80024ec4:	e92d4800 	push	{fp, lr}
80024ec8:	e28db004 	add	fp, sp, #4
80024ecc:	e24dd008 	sub	sp, sp, #8
80024ed0:	e59f0170 	ldr	r0, [pc, #368]	; 80025048 <allocproc+0x184>
80024ed4:	eb0003cb 	bl	80025e08 <acquire>
80024ed8:	e59f316c 	ldr	r3, [pc, #364]	; 8002504c <allocproc+0x188>
80024edc:	e50b3008 	str	r3, [fp, #-8]
80024ee0:	ea000006 	b	80024f00 <allocproc+0x3c>
80024ee4:	e51b3008 	ldr	r3, [fp, #-8]
80024ee8:	e5d3300c 	ldrb	r3, [r3, #12]
80024eec:	e3530000 	cmp	r3, #0
80024ef0:	0a00000a 	beq	80024f20 <allocproc+0x5c>
80024ef4:	e51b3008 	ldr	r3, [fp, #-8]
80024ef8:	e2833080 	add	r3, r3, #128	; 0x80
80024efc:	e50b3008 	str	r3, [fp, #-8]
80024f00:	e51b3008 	ldr	r3, [fp, #-8]
80024f04:	e59f2144 	ldr	r2, [pc, #324]	; 80025050 <allocproc+0x18c>
80024f08:	e1530002 	cmp	r3, r2
80024f0c:	3afffff4 	bcc	80024ee4 <allocproc+0x20>
80024f10:	e59f0130 	ldr	r0, [pc, #304]	; 80025048 <allocproc+0x184>
80024f14:	eb0003c6 	bl	80025e34 <release>
80024f18:	e3a03000 	mov	r3, #0
80024f1c:	ea000046 	b	8002503c <allocproc+0x178>
80024f20:	e1a00000 	nop			; (mov r0, r0)
80024f24:	e51b3008 	ldr	r3, [fp, #-8]
80024f28:	e3a02001 	mov	r2, #1
80024f2c:	e5c3200c 	strb	r2, [r3, #12]
80024f30:	e59f311c 	ldr	r3, [pc, #284]	; 80025054 <allocproc+0x190>
80024f34:	e5933000 	ldr	r3, [r3]
80024f38:	e2832001 	add	r2, r3, #1
80024f3c:	e59f1110 	ldr	r1, [pc, #272]	; 80025054 <allocproc+0x190>
80024f40:	e5812000 	str	r2, [r1]
80024f44:	e51b2008 	ldr	r2, [fp, #-8]
80024f48:	e5823010 	str	r3, [r2, #16]
80024f4c:	e51b3008 	ldr	r3, [fp, #-8]
80024f50:	e3a02000 	mov	r2, #0
80024f54:	e583207c 	str	r2, [r3, #124]	; 0x7c
80024f58:	e59f00e8 	ldr	r0, [pc, #232]	; 80025048 <allocproc+0x184>
80024f5c:	eb0003b4 	bl	80025e34 <release>
80024f60:	ebfff1b2 	bl	80021630 <alloc_page>
80024f64:	e1a02000 	mov	r2, r0
80024f68:	e51b3008 	ldr	r3, [fp, #-8]
80024f6c:	e5832008 	str	r2, [r3, #8]
80024f70:	e51b3008 	ldr	r3, [fp, #-8]
80024f74:	e5933008 	ldr	r3, [r3, #8]
80024f78:	e3530000 	cmp	r3, #0
80024f7c:	1a000004 	bne	80024f94 <allocproc+0xd0>
80024f80:	e51b3008 	ldr	r3, [fp, #-8]
80024f84:	e3a02000 	mov	r2, #0
80024f88:	e5c3200c 	strb	r2, [r3, #12]
80024f8c:	e3a03000 	mov	r3, #0
80024f90:	ea000029 	b	8002503c <allocproc+0x178>
80024f94:	e51b3008 	ldr	r3, [fp, #-8]
80024f98:	e5933008 	ldr	r3, [r3, #8]
80024f9c:	e2833a01 	add	r3, r3, #4096	; 0x1000
80024fa0:	e50b300c 	str	r3, [fp, #-12]
80024fa4:	e51b300c 	ldr	r3, [fp, #-12]
80024fa8:	e2433048 	sub	r3, r3, #72	; 0x48
80024fac:	e50b300c 	str	r3, [fp, #-12]
80024fb0:	e51b3008 	ldr	r3, [fp, #-8]
80024fb4:	e51b200c 	ldr	r2, [fp, #-12]
80024fb8:	e5832018 	str	r2, [r3, #24]
80024fbc:	e51b300c 	ldr	r3, [fp, #-12]
80024fc0:	e2433004 	sub	r3, r3, #4
80024fc4:	e50b300c 	str	r3, [fp, #-12]
80024fc8:	e59f2088 	ldr	r2, [pc, #136]	; 80025058 <allocproc+0x194>
80024fcc:	e51b300c 	ldr	r3, [fp, #-12]
80024fd0:	e5832000 	str	r2, [r3]
80024fd4:	e51b300c 	ldr	r3, [fp, #-12]
80024fd8:	e2433004 	sub	r3, r3, #4
80024fdc:	e50b300c 	str	r3, [fp, #-12]
80024fe0:	e51b3008 	ldr	r3, [fp, #-8]
80024fe4:	e5933008 	ldr	r3, [r3, #8]
80024fe8:	e2832a01 	add	r2, r3, #4096	; 0x1000
80024fec:	e51b300c 	ldr	r3, [fp, #-12]
80024ff0:	e5832000 	str	r2, [r3]
80024ff4:	e51b300c 	ldr	r3, [fp, #-12]
80024ff8:	e2433028 	sub	r3, r3, #40	; 0x28
80024ffc:	e50b300c 	str	r3, [fp, #-12]
80025000:	e51b3008 	ldr	r3, [fp, #-8]
80025004:	e51b200c 	ldr	r2, [fp, #-12]
80025008:	e583201c 	str	r2, [r3, #28]
8002500c:	e51b3008 	ldr	r3, [fp, #-8]
80025010:	e593301c 	ldr	r3, [r3, #28]
80025014:	e3a02028 	mov	r2, #40	; 0x28
80025018:	e3a01000 	mov	r1, #0
8002501c:	e1a00003 	mov	r0, r3
80025020:	ebffebf6 	bl	80020000 <memset>
80025024:	e59f2030 	ldr	r2, [pc, #48]	; 8002505c <allocproc+0x198>
80025028:	e51b3008 	ldr	r3, [fp, #-8]
8002502c:	e593301c 	ldr	r3, [r3, #28]
80025030:	e2822004 	add	r2, r2, #4
80025034:	e5832024 	str	r2, [r3, #36]	; 0x24
80025038:	e51b3008 	ldr	r3, [fp, #-8]
8002503c:	e1a00003 	mov	r0, r3
80025040:	e24bd004 	sub	sp, fp, #4
80025044:	e8bd8800 	pop	{fp, pc}
80025048:	800ad824 	.word	0x800ad824
8002504c:	800ad858 	.word	0x800ad858
80025050:	800af858 	.word	0x800af858
80025054:	8002a014 	.word	0x8002a014
80025058:	800274ac 	.word	0x800274ac
8002505c:	80025938 	.word	0x80025938

80025060 <error_init>:
80025060:	e92d4800 	push	{fp, lr}
80025064:	e28db004 	add	fp, sp, #4
80025068:	e59f0000 	ldr	r0, [pc]	; 80025070 <error_init+0x10>
8002506c:	ebfff2a6 	bl	80021b0c <panic>
80025070:	8002936c 	.word	0x8002936c

80025074 <userinit>:
80025074:	e92d4810 	push	{r4, fp, lr}
80025078:	e28db008 	add	fp, sp, #8
8002507c:	e24dd00c 	sub	sp, sp, #12
80025080:	ebffff8f 	bl	80024ec4 <allocproc>
80025084:	e50b0010 	str	r0, [fp, #-16]
80025088:	e59f2100 	ldr	r2, [pc, #256]	; 80025190 <userinit+0x11c>
8002508c:	e51b3010 	ldr	r3, [fp, #-16]
80025090:	e5823000 	str	r3, [r2]
80025094:	eb000b1c 	bl	80027d0c <kpt_alloc>
80025098:	e1a02000 	mov	r2, r0
8002509c:	e51b3010 	ldr	r3, [fp, #-16]
800250a0:	e5832004 	str	r2, [r3, #4]
800250a4:	e51b3010 	ldr	r3, [fp, #-16]
800250a8:	e5933004 	ldr	r3, [r3, #4]
800250ac:	e3530000 	cmp	r3, #0
800250b0:	1a000001 	bne	800250bc <userinit+0x48>
800250b4:	e59f00d8 	ldr	r0, [pc, #216]	; 80025194 <userinit+0x120>
800250b8:	ebfff293 	bl	80021b0c <panic>
800250bc:	e51b3010 	ldr	r3, [fp, #-16]
800250c0:	e5933004 	ldr	r3, [r3, #4]
800250c4:	e59f20cc 	ldr	r2, [pc, #204]	; 80025198 <userinit+0x124>
800250c8:	e59f10cc 	ldr	r1, [pc, #204]	; 8002519c <userinit+0x128>
800250cc:	e1a00003 	mov	r0, r3
800250d0:	eb000bcb 	bl	80028004 <inituvm>
800250d4:	e51b3010 	ldr	r3, [fp, #-16]
800250d8:	e3a02a01 	mov	r2, #4096	; 0x1000
800250dc:	e5832000 	str	r2, [r3]
800250e0:	e51b3010 	ldr	r3, [fp, #-16]
800250e4:	e5933018 	ldr	r3, [r3, #24]
800250e8:	e3a02048 	mov	r2, #72	; 0x48
800250ec:	e3a01000 	mov	r1, #0
800250f0:	e1a00003 	mov	r0, r3
800250f4:	ebffebc1 	bl	80020000 <memset>
800250f8:	e51b3010 	ldr	r3, [fp, #-16]
800250fc:	e5933018 	ldr	r3, [r3, #24]
80025100:	e59f2098 	ldr	r2, [pc, #152]	; 800251a0 <userinit+0x12c>
80025104:	e5832008 	str	r2, [r3, #8]
80025108:	e51b3010 	ldr	r3, [fp, #-16]
8002510c:	e5934018 	ldr	r4, [r3, #24]
80025110:	ebffed24 	bl	800205a8 <spsr_usr>
80025114:	e1a03000 	mov	r3, r0
80025118:	e584300c 	str	r3, [r4, #12]
8002511c:	e51b3010 	ldr	r3, [fp, #-16]
80025120:	e5933018 	ldr	r3, [r3, #24]
80025124:	e3a02a01 	mov	r2, #4096	; 0x1000
80025128:	e5832000 	str	r2, [r3]
8002512c:	e51b3010 	ldr	r3, [fp, #-16]
80025130:	e5933018 	ldr	r3, [r3, #24]
80025134:	e3a02000 	mov	r2, #0
80025138:	e5832004 	str	r2, [r3, #4]
8002513c:	e51b3010 	ldr	r3, [fp, #-16]
80025140:	e5933018 	ldr	r3, [r3, #24]
80025144:	e3a02000 	mov	r2, #0
80025148:	e5832044 	str	r2, [r3, #68]	; 0x44
8002514c:	e51b3010 	ldr	r3, [fp, #-16]
80025150:	e283306c 	add	r3, r3, #108	; 0x6c
80025154:	e3a02010 	mov	r2, #16
80025158:	e59f1044 	ldr	r1, [pc, #68]	; 800251a4 <userinit+0x130>
8002515c:	e1a00003 	mov	r0, r3
80025160:	ebffecb9 	bl	8002044c <safestrcpy>
80025164:	e59f003c 	ldr	r0, [pc, #60]	; 800251a8 <userinit+0x134>
80025168:	ebfffc08 	bl	80024190 <namei>
8002516c:	e1a02000 	mov	r2, r0
80025170:	e51b3010 	ldr	r3, [fp, #-16]
80025174:	e5832068 	str	r2, [r3, #104]	; 0x68
80025178:	e51b3010 	ldr	r3, [fp, #-16]
8002517c:	e3a02003 	mov	r2, #3
80025180:	e5c3200c 	strb	r2, [r3, #12]
80025184:	e1a00000 	nop			; (mov r0, r0)
80025188:	e24bd008 	sub	sp, fp, #8
8002518c:	e8bd8810 	pop	{r4, fp, pc}
80025190:	800af858 	.word	0x800af858
80025194:	8002938c 	.word	0x8002938c
80025198:	00000034 	.word	0x00000034
8002519c:	8002a0a8 	.word	0x8002a0a8
800251a0:	80025060 	.word	0x80025060
800251a4:	800293a8 	.word	0x800293a8
800251a8:	800293b4 	.word	0x800293b4

800251ac <growproc>:
800251ac:	e92d4800 	push	{fp, lr}
800251b0:	e28db004 	add	fp, sp, #4
800251b4:	e24dd010 	sub	sp, sp, #16
800251b8:	e50b0010 	str	r0, [fp, #-16]
800251bc:	e59f30d0 	ldr	r3, [pc, #208]	; 80025294 <growproc+0xe8>
800251c0:	e5933000 	ldr	r3, [r3]
800251c4:	e5933000 	ldr	r3, [r3]
800251c8:	e50b3008 	str	r3, [fp, #-8]
800251cc:	e51b3010 	ldr	r3, [fp, #-16]
800251d0:	e3530000 	cmp	r3, #0
800251d4:	da00000f 	ble	80025218 <growproc+0x6c>
800251d8:	e59f30b4 	ldr	r3, [pc, #180]	; 80025294 <growproc+0xe8>
800251dc:	e5933000 	ldr	r3, [r3]
800251e0:	e5930004 	ldr	r0, [r3, #4]
800251e4:	e51b2010 	ldr	r2, [fp, #-16]
800251e8:	e51b3008 	ldr	r3, [fp, #-8]
800251ec:	e0823003 	add	r3, r2, r3
800251f0:	e1a02003 	mov	r2, r3
800251f4:	e51b1008 	ldr	r1, [fp, #-8]
800251f8:	eb000bef 	bl	800281bc <allocuvm>
800251fc:	e1a03000 	mov	r3, r0
80025200:	e50b3008 	str	r3, [fp, #-8]
80025204:	e51b3008 	ldr	r3, [fp, #-8]
80025208:	e3530000 	cmp	r3, #0
8002520c:	1a000014 	bne	80025264 <growproc+0xb8>
80025210:	e3e03000 	mvn	r3, #0
80025214:	ea00001b 	b	80025288 <growproc+0xdc>
80025218:	e51b3010 	ldr	r3, [fp, #-16]
8002521c:	e3530000 	cmp	r3, #0
80025220:	aa00000f 	bge	80025264 <growproc+0xb8>
80025224:	e59f3068 	ldr	r3, [pc, #104]	; 80025294 <growproc+0xe8>
80025228:	e5933000 	ldr	r3, [r3]
8002522c:	e5930004 	ldr	r0, [r3, #4]
80025230:	e51b2010 	ldr	r2, [fp, #-16]
80025234:	e51b3008 	ldr	r3, [fp, #-8]
80025238:	e0823003 	add	r3, r2, r3
8002523c:	e1a02003 	mov	r2, r3
80025240:	e51b1008 	ldr	r1, [fp, #-8]
80025244:	eb000c1b 	bl	800282b8 <deallocuvm>
80025248:	e1a03000 	mov	r3, r0
8002524c:	e50b3008 	str	r3, [fp, #-8]
80025250:	e51b3008 	ldr	r3, [fp, #-8]
80025254:	e3530000 	cmp	r3, #0
80025258:	1a000001 	bne	80025264 <growproc+0xb8>
8002525c:	e3e03000 	mvn	r3, #0
80025260:	ea000008 	b	80025288 <growproc+0xdc>
80025264:	e59f3028 	ldr	r3, [pc, #40]	; 80025294 <growproc+0xe8>
80025268:	e5933000 	ldr	r3, [r3]
8002526c:	e51b2008 	ldr	r2, [fp, #-8]
80025270:	e5832000 	str	r2, [r3]
80025274:	e59f3018 	ldr	r3, [pc, #24]	; 80025294 <growproc+0xe8>
80025278:	e5933000 	ldr	r3, [r3]
8002527c:	e1a00003 	mov	r0, r3
80025280:	eb000b48 	bl	80027fa8 <switchuvm>
80025284:	e3a03000 	mov	r3, #0
80025288:	e1a00003 	mov	r0, r3
8002528c:	e24bd004 	sub	sp, fp, #4
80025290:	e8bd8800 	pop	{fp, pc}
80025294:	800af85c 	.word	0x800af85c

80025298 <fork>:
80025298:	e92d4800 	push	{fp, lr}
8002529c:	e28db004 	add	fp, sp, #4
800252a0:	e24dd010 	sub	sp, sp, #16
800252a4:	ebffff06 	bl	80024ec4 <allocproc>
800252a8:	e50b000c 	str	r0, [fp, #-12]
800252ac:	e51b300c 	ldr	r3, [fp, #-12]
800252b0:	e3530000 	cmp	r3, #0
800252b4:	1a000001 	bne	800252c0 <fork+0x28>
800252b8:	e3e03000 	mvn	r3, #0
800252bc:	ea000065 	b	80025458 <fork+0x1c0>
800252c0:	e59f319c 	ldr	r3, [pc, #412]	; 80025464 <fork+0x1cc>
800252c4:	e5933000 	ldr	r3, [r3]
800252c8:	e5932004 	ldr	r2, [r3, #4]
800252cc:	e59f3190 	ldr	r3, [pc, #400]	; 80025464 <fork+0x1cc>
800252d0:	e5933000 	ldr	r3, [r3]
800252d4:	e5933000 	ldr	r3, [r3]
800252d8:	e1a01003 	mov	r1, r3
800252dc:	e1a00002 	mov	r0, r2
800252e0:	eb000c83 	bl	800284f4 <copyuvm>
800252e4:	e1a02000 	mov	r2, r0
800252e8:	e51b300c 	ldr	r3, [fp, #-12]
800252ec:	e5832004 	str	r2, [r3, #4]
800252f0:	e51b300c 	ldr	r3, [fp, #-12]
800252f4:	e5933004 	ldr	r3, [r3, #4]
800252f8:	e3530000 	cmp	r3, #0
800252fc:	1a00000b 	bne	80025330 <fork+0x98>
80025300:	e51b300c 	ldr	r3, [fp, #-12]
80025304:	e5933008 	ldr	r3, [r3, #8]
80025308:	e1a00003 	mov	r0, r3
8002530c:	ebfff0bd 	bl	80021608 <free_page>
80025310:	e51b300c 	ldr	r3, [fp, #-12]
80025314:	e3a02000 	mov	r2, #0
80025318:	e5832008 	str	r2, [r3, #8]
8002531c:	e51b300c 	ldr	r3, [fp, #-12]
80025320:	e3a02000 	mov	r2, #0
80025324:	e5c3200c 	strb	r2, [r3, #12]
80025328:	e3e03000 	mvn	r3, #0
8002532c:	ea000049 	b	80025458 <fork+0x1c0>
80025330:	e59f312c 	ldr	r3, [pc, #300]	; 80025464 <fork+0x1cc>
80025334:	e5933000 	ldr	r3, [r3]
80025338:	e5932000 	ldr	r2, [r3]
8002533c:	e51b300c 	ldr	r3, [fp, #-12]
80025340:	e5832000 	str	r2, [r3]
80025344:	e59f3118 	ldr	r3, [pc, #280]	; 80025464 <fork+0x1cc>
80025348:	e5932000 	ldr	r2, [r3]
8002534c:	e51b300c 	ldr	r3, [fp, #-12]
80025350:	e5832014 	str	r2, [r3, #20]
80025354:	e59f3108 	ldr	r3, [pc, #264]	; 80025464 <fork+0x1cc>
80025358:	e5933000 	ldr	r3, [r3]
8002535c:	e5932018 	ldr	r2, [r3, #24]
80025360:	e51b300c 	ldr	r3, [fp, #-12]
80025364:	e5933018 	ldr	r3, [r3, #24]
80025368:	e1a00003 	mov	r0, r3
8002536c:	e1a01002 	mov	r1, r2
80025370:	e3a03048 	mov	r3, #72	; 0x48
80025374:	e1a02003 	mov	r2, r3
80025378:	ebffebd0 	bl	800202c0 <memcpy>
8002537c:	e51b300c 	ldr	r3, [fp, #-12]
80025380:	e5933018 	ldr	r3, [r3, #24]
80025384:	e3a02000 	mov	r2, #0
80025388:	e5832010 	str	r2, [r3, #16]
8002538c:	e3a03000 	mov	r3, #0
80025390:	e50b3008 	str	r3, [fp, #-8]
80025394:	ea000015 	b	800253f0 <fork+0x158>
80025398:	e59f30c4 	ldr	r3, [pc, #196]	; 80025464 <fork+0x1cc>
8002539c:	e5933000 	ldr	r3, [r3]
800253a0:	e51b2008 	ldr	r2, [fp, #-8]
800253a4:	e282200a 	add	r2, r2, #10
800253a8:	e7933102 	ldr	r3, [r3, r2, lsl #2]
800253ac:	e3530000 	cmp	r3, #0
800253b0:	0a00000b 	beq	800253e4 <fork+0x14c>
800253b4:	e59f30a8 	ldr	r3, [pc, #168]	; 80025464 <fork+0x1cc>
800253b8:	e5933000 	ldr	r3, [r3]
800253bc:	e51b2008 	ldr	r2, [fp, #-8]
800253c0:	e282200a 	add	r2, r2, #10
800253c4:	e7933102 	ldr	r3, [r3, r2, lsl #2]
800253c8:	e1a00003 	mov	r0, r3
800253cc:	ebfff4b2 	bl	8002269c <filedup>
800253d0:	e1a01000 	mov	r1, r0
800253d4:	e51b300c 	ldr	r3, [fp, #-12]
800253d8:	e51b2008 	ldr	r2, [fp, #-8]
800253dc:	e282200a 	add	r2, r2, #10
800253e0:	e7831102 	str	r1, [r3, r2, lsl #2]
800253e4:	e51b3008 	ldr	r3, [fp, #-8]
800253e8:	e2833001 	add	r3, r3, #1
800253ec:	e50b3008 	str	r3, [fp, #-8]
800253f0:	e51b3008 	ldr	r3, [fp, #-8]
800253f4:	e353000f 	cmp	r3, #15
800253f8:	daffffe6 	ble	80025398 <fork+0x100>
800253fc:	e59f3060 	ldr	r3, [pc, #96]	; 80025464 <fork+0x1cc>
80025400:	e5933000 	ldr	r3, [r3]
80025404:	e5933068 	ldr	r3, [r3, #104]	; 0x68
80025408:	e1a00003 	mov	r0, r3
8002540c:	ebfff77a 	bl	800231fc <idup>
80025410:	e1a02000 	mov	r2, r0
80025414:	e51b300c 	ldr	r3, [fp, #-12]
80025418:	e5832068 	str	r2, [r3, #104]	; 0x68
8002541c:	e51b300c 	ldr	r3, [fp, #-12]
80025420:	e5933010 	ldr	r3, [r3, #16]
80025424:	e50b3010 	str	r3, [fp, #-16]
80025428:	e51b300c 	ldr	r3, [fp, #-12]
8002542c:	e3a02003 	mov	r2, #3
80025430:	e5c3200c 	strb	r2, [r3, #12]
80025434:	e51b300c 	ldr	r3, [fp, #-12]
80025438:	e283006c 	add	r0, r3, #108	; 0x6c
8002543c:	e59f3020 	ldr	r3, [pc, #32]	; 80025464 <fork+0x1cc>
80025440:	e5933000 	ldr	r3, [r3]
80025444:	e283306c 	add	r3, r3, #108	; 0x6c
80025448:	e3a02010 	mov	r2, #16
8002544c:	e1a01003 	mov	r1, r3
80025450:	ebffebfd 	bl	8002044c <safestrcpy>
80025454:	e51b3010 	ldr	r3, [fp, #-16]
80025458:	e1a00003 	mov	r0, r3
8002545c:	e24bd004 	sub	sp, fp, #4
80025460:	e8bd8800 	pop	{fp, pc}
80025464:	800af85c 	.word	0x800af85c

80025468 <exit>:
80025468:	e92d4800 	push	{fp, lr}
8002546c:	e28db004 	add	fp, sp, #4
80025470:	e24dd008 	sub	sp, sp, #8
80025474:	e59f3158 	ldr	r3, [pc, #344]	; 800255d4 <exit+0x16c>
80025478:	e5932000 	ldr	r2, [r3]
8002547c:	e59f3154 	ldr	r3, [pc, #340]	; 800255d8 <exit+0x170>
80025480:	e5933000 	ldr	r3, [r3]
80025484:	e1520003 	cmp	r2, r3
80025488:	1a000001 	bne	80025494 <exit+0x2c>
8002548c:	e59f0148 	ldr	r0, [pc, #328]	; 800255dc <exit+0x174>
80025490:	ebfff19d 	bl	80021b0c <panic>
80025494:	e3a03000 	mov	r3, #0
80025498:	e50b300c 	str	r3, [fp, #-12]
8002549c:	ea000016 	b	800254fc <exit+0x94>
800254a0:	e59f312c 	ldr	r3, [pc, #300]	; 800255d4 <exit+0x16c>
800254a4:	e5933000 	ldr	r3, [r3]
800254a8:	e51b200c 	ldr	r2, [fp, #-12]
800254ac:	e282200a 	add	r2, r2, #10
800254b0:	e7933102 	ldr	r3, [r3, r2, lsl #2]
800254b4:	e3530000 	cmp	r3, #0
800254b8:	0a00000c 	beq	800254f0 <exit+0x88>
800254bc:	e59f3110 	ldr	r3, [pc, #272]	; 800255d4 <exit+0x16c>
800254c0:	e5933000 	ldr	r3, [r3]
800254c4:	e51b200c 	ldr	r2, [fp, #-12]
800254c8:	e282200a 	add	r2, r2, #10
800254cc:	e7933102 	ldr	r3, [r3, r2, lsl #2]
800254d0:	e1a00003 	mov	r0, r3
800254d4:	ebfff489 	bl	80022700 <fileclose>
800254d8:	e59f30f4 	ldr	r3, [pc, #244]	; 800255d4 <exit+0x16c>
800254dc:	e5933000 	ldr	r3, [r3]
800254e0:	e51b200c 	ldr	r2, [fp, #-12]
800254e4:	e282200a 	add	r2, r2, #10
800254e8:	e3a01000 	mov	r1, #0
800254ec:	e7831102 	str	r1, [r3, r2, lsl #2]
800254f0:	e51b300c 	ldr	r3, [fp, #-12]
800254f4:	e2833001 	add	r3, r3, #1
800254f8:	e50b300c 	str	r3, [fp, #-12]
800254fc:	e51b300c 	ldr	r3, [fp, #-12]
80025500:	e353000f 	cmp	r3, #15
80025504:	daffffe5 	ble	800254a0 <exit+0x38>
80025508:	e59f30c4 	ldr	r3, [pc, #196]	; 800255d4 <exit+0x16c>
8002550c:	e5933000 	ldr	r3, [r3]
80025510:	e5933068 	ldr	r3, [r3, #104]	; 0x68
80025514:	e1a00003 	mov	r0, r3
80025518:	ebfff7cf 	bl	8002345c <iput>
8002551c:	e59f30b0 	ldr	r3, [pc, #176]	; 800255d4 <exit+0x16c>
80025520:	e5933000 	ldr	r3, [r3]
80025524:	e3a02000 	mov	r2, #0
80025528:	e5832068 	str	r2, [r3, #104]	; 0x68
8002552c:	e59f00ac 	ldr	r0, [pc, #172]	; 800255e0 <exit+0x178>
80025530:	eb000234 	bl	80025e08 <acquire>
80025534:	e59f3098 	ldr	r3, [pc, #152]	; 800255d4 <exit+0x16c>
80025538:	e5933000 	ldr	r3, [r3]
8002553c:	e5933014 	ldr	r3, [r3, #20]
80025540:	e1a00003 	mov	r0, r3
80025544:	eb00013f 	bl	80025a48 <wakeup1>
80025548:	e59f3094 	ldr	r3, [pc, #148]	; 800255e4 <exit+0x17c>
8002554c:	e50b3008 	str	r3, [fp, #-8]
80025550:	ea000014 	b	800255a8 <exit+0x140>
80025554:	e51b3008 	ldr	r3, [fp, #-8]
80025558:	e5932014 	ldr	r2, [r3, #20]
8002555c:	e59f3070 	ldr	r3, [pc, #112]	; 800255d4 <exit+0x16c>
80025560:	e5933000 	ldr	r3, [r3]
80025564:	e1520003 	cmp	r2, r3
80025568:	1a00000b 	bne	8002559c <exit+0x134>
8002556c:	e59f3064 	ldr	r3, [pc, #100]	; 800255d8 <exit+0x170>
80025570:	e5932000 	ldr	r2, [r3]
80025574:	e51b3008 	ldr	r3, [fp, #-8]
80025578:	e5832014 	str	r2, [r3, #20]
8002557c:	e51b3008 	ldr	r3, [fp, #-8]
80025580:	e5d3300c 	ldrb	r3, [r3, #12]
80025584:	e3530005 	cmp	r3, #5
80025588:	1a000003 	bne	8002559c <exit+0x134>
8002558c:	e59f3044 	ldr	r3, [pc, #68]	; 800255d8 <exit+0x170>
80025590:	e5933000 	ldr	r3, [r3]
80025594:	e1a00003 	mov	r0, r3
80025598:	eb00012a 	bl	80025a48 <wakeup1>
8002559c:	e51b3008 	ldr	r3, [fp, #-8]
800255a0:	e2833080 	add	r3, r3, #128	; 0x80
800255a4:	e50b3008 	str	r3, [fp, #-8]
800255a8:	e51b3008 	ldr	r3, [fp, #-8]
800255ac:	e59f2034 	ldr	r2, [pc, #52]	; 800255e8 <exit+0x180>
800255b0:	e1530002 	cmp	r3, r2
800255b4:	3affffe6 	bcc	80025554 <exit+0xec>
800255b8:	e59f3014 	ldr	r3, [pc, #20]	; 800255d4 <exit+0x16c>
800255bc:	e5933000 	ldr	r3, [r3]
800255c0:	e3a02005 	mov	r2, #5
800255c4:	e5c3200c 	strb	r2, [r3, #12]
800255c8:	eb000092 	bl	80025818 <sched>
800255cc:	e59f0018 	ldr	r0, [pc, #24]	; 800255ec <exit+0x184>
800255d0:	ebfff14d 	bl	80021b0c <panic>
800255d4:	800af85c 	.word	0x800af85c
800255d8:	800af858 	.word	0x800af858
800255dc:	800293b8 	.word	0x800293b8
800255e0:	800ad824 	.word	0x800ad824
800255e4:	800ad858 	.word	0x800ad858
800255e8:	800af858 	.word	0x800af858
800255ec:	800293c8 	.word	0x800293c8

800255f0 <wait>:
800255f0:	e92d4800 	push	{fp, lr}
800255f4:	e28db004 	add	fp, sp, #4
800255f8:	e24dd010 	sub	sp, sp, #16
800255fc:	e59f013c 	ldr	r0, [pc, #316]	; 80025740 <wait+0x150>
80025600:	eb000200 	bl	80025e08 <acquire>
80025604:	e3a03000 	mov	r3, #0
80025608:	e50b300c 	str	r3, [fp, #-12]
8002560c:	e59f3130 	ldr	r3, [pc, #304]	; 80025744 <wait+0x154>
80025610:	e50b3008 	str	r3, [fp, #-8]
80025614:	ea000030 	b	800256dc <wait+0xec>
80025618:	e51b3008 	ldr	r3, [fp, #-8]
8002561c:	e5932014 	ldr	r2, [r3, #20]
80025620:	e59f3120 	ldr	r3, [pc, #288]	; 80025748 <wait+0x158>
80025624:	e5933000 	ldr	r3, [r3]
80025628:	e1520003 	cmp	r2, r3
8002562c:	1a000026 	bne	800256cc <wait+0xdc>
80025630:	e3a03001 	mov	r3, #1
80025634:	e50b300c 	str	r3, [fp, #-12]
80025638:	e51b3008 	ldr	r3, [fp, #-8]
8002563c:	e5d3300c 	ldrb	r3, [r3, #12]
80025640:	e3530005 	cmp	r3, #5
80025644:	1a000021 	bne	800256d0 <wait+0xe0>
80025648:	e51b3008 	ldr	r3, [fp, #-8]
8002564c:	e5933010 	ldr	r3, [r3, #16]
80025650:	e50b3010 	str	r3, [fp, #-16]
80025654:	e51b3008 	ldr	r3, [fp, #-8]
80025658:	e5933008 	ldr	r3, [r3, #8]
8002565c:	e1a00003 	mov	r0, r3
80025660:	ebffefe8 	bl	80021608 <free_page>
80025664:	e51b3008 	ldr	r3, [fp, #-8]
80025668:	e3a02000 	mov	r2, #0
8002566c:	e5832008 	str	r2, [r3, #8]
80025670:	e51b3008 	ldr	r3, [fp, #-8]
80025674:	e5933004 	ldr	r3, [r3, #4]
80025678:	e1a00003 	mov	r0, r3
8002567c:	eb000b53 	bl	800283d0 <freevm>
80025680:	e51b3008 	ldr	r3, [fp, #-8]
80025684:	e3a02000 	mov	r2, #0
80025688:	e5c3200c 	strb	r2, [r3, #12]
8002568c:	e51b3008 	ldr	r3, [fp, #-8]
80025690:	e3a02000 	mov	r2, #0
80025694:	e5832010 	str	r2, [r3, #16]
80025698:	e51b3008 	ldr	r3, [fp, #-8]
8002569c:	e3a02000 	mov	r2, #0
800256a0:	e5832014 	str	r2, [r3, #20]
800256a4:	e51b3008 	ldr	r3, [fp, #-8]
800256a8:	e3a02000 	mov	r2, #0
800256ac:	e5c3206c 	strb	r2, [r3, #108]	; 0x6c
800256b0:	e51b3008 	ldr	r3, [fp, #-8]
800256b4:	e3a02000 	mov	r2, #0
800256b8:	e5832024 	str	r2, [r3, #36]	; 0x24
800256bc:	e59f007c 	ldr	r0, [pc, #124]	; 80025740 <wait+0x150>
800256c0:	eb0001db 	bl	80025e34 <release>
800256c4:	e51b3010 	ldr	r3, [fp, #-16]
800256c8:	ea000019 	b	80025734 <wait+0x144>
800256cc:	e1a00000 	nop			; (mov r0, r0)
800256d0:	e51b3008 	ldr	r3, [fp, #-8]
800256d4:	e2833080 	add	r3, r3, #128	; 0x80
800256d8:	e50b3008 	str	r3, [fp, #-8]
800256dc:	e51b3008 	ldr	r3, [fp, #-8]
800256e0:	e59f2064 	ldr	r2, [pc, #100]	; 8002574c <wait+0x15c>
800256e4:	e1530002 	cmp	r3, r2
800256e8:	3affffca 	bcc	80025618 <wait+0x28>
800256ec:	e51b300c 	ldr	r3, [fp, #-12]
800256f0:	e3530000 	cmp	r3, #0
800256f4:	0a000004 	beq	8002570c <wait+0x11c>
800256f8:	e59f3048 	ldr	r3, [pc, #72]	; 80025748 <wait+0x158>
800256fc:	e5933000 	ldr	r3, [r3]
80025700:	e5933024 	ldr	r3, [r3, #36]	; 0x24
80025704:	e3530000 	cmp	r3, #0
80025708:	0a000003 	beq	8002571c <wait+0x12c>
8002570c:	e59f002c 	ldr	r0, [pc, #44]	; 80025740 <wait+0x150>
80025710:	eb0001c7 	bl	80025e34 <release>
80025714:	e3e03000 	mvn	r3, #0
80025718:	ea000005 	b	80025734 <wait+0x144>
8002571c:	e59f3024 	ldr	r3, [pc, #36]	; 80025748 <wait+0x158>
80025720:	e5933000 	ldr	r3, [r3]
80025724:	e59f1014 	ldr	r1, [pc, #20]	; 80025740 <wait+0x150>
80025728:	e1a00003 	mov	r0, r3
8002572c:	eb000091 	bl	80025978 <sleep>
80025730:	eaffffb3 	b	80025604 <wait+0x14>
80025734:	e1a00003 	mov	r0, r3
80025738:	e24bd004 	sub	sp, fp, #4
8002573c:	e8bd8800 	pop	{fp, pc}
80025740:	800ad824 	.word	0x800ad824
80025744:	800ad858 	.word	0x800ad858
80025748:	800af85c 	.word	0x800af85c
8002574c:	800af858 	.word	0x800af858

80025750 <scheduler>:
80025750:	e92d4800 	push	{fp, lr}
80025754:	e28db004 	add	fp, sp, #4
80025758:	e24dd008 	sub	sp, sp, #8
8002575c:	ebffeb83 	bl	80020570 <sti>
80025760:	e59f009c 	ldr	r0, [pc, #156]	; 80025804 <scheduler+0xb4>
80025764:	eb0001a7 	bl	80025e08 <acquire>
80025768:	e59f3098 	ldr	r3, [pc, #152]	; 80025808 <scheduler+0xb8>
8002576c:	e50b3008 	str	r3, [fp, #-8]
80025770:	ea00001c 	b	800257e8 <scheduler+0x98>
80025774:	e51b3008 	ldr	r3, [fp, #-8]
80025778:	e5d3300c 	ldrb	r3, [r3, #12]
8002577c:	e3530003 	cmp	r3, #3
80025780:	1a000014 	bne	800257d8 <scheduler+0x88>
80025784:	e59f2080 	ldr	r2, [pc, #128]	; 8002580c <scheduler+0xbc>
80025788:	e51b3008 	ldr	r3, [fp, #-8]
8002578c:	e5823000 	str	r3, [r2]
80025790:	e51b0008 	ldr	r0, [fp, #-8]
80025794:	eb000a03 	bl	80027fa8 <switchuvm>
80025798:	e51b3008 	ldr	r3, [fp, #-8]
8002579c:	e3a02004 	mov	r2, #4
800257a0:	e5c3200c 	strb	r2, [r3, #12]
800257a4:	e59f3064 	ldr	r3, [pc, #100]	; 80025810 <scheduler+0xc0>
800257a8:	e5933000 	ldr	r3, [r3]
800257ac:	e2832004 	add	r2, r3, #4
800257b0:	e59f3054 	ldr	r3, [pc, #84]	; 8002580c <scheduler+0xbc>
800257b4:	e5933000 	ldr	r3, [r3]
800257b8:	e593301c 	ldr	r3, [r3, #28]
800257bc:	e1a01003 	mov	r1, r3
800257c0:	e1a00002 	mov	r0, r2
800257c4:	eb0001af 	bl	80025e88 <swtch>
800257c8:	e59f303c 	ldr	r3, [pc, #60]	; 8002580c <scheduler+0xbc>
800257cc:	e3a02000 	mov	r2, #0
800257d0:	e5832000 	str	r2, [r3]
800257d4:	ea000000 	b	800257dc <scheduler+0x8c>
800257d8:	e1a00000 	nop			; (mov r0, r0)
800257dc:	e51b3008 	ldr	r3, [fp, #-8]
800257e0:	e2833080 	add	r3, r3, #128	; 0x80
800257e4:	e50b3008 	str	r3, [fp, #-8]
800257e8:	e51b3008 	ldr	r3, [fp, #-8]
800257ec:	e59f2020 	ldr	r2, [pc, #32]	; 80025814 <scheduler+0xc4>
800257f0:	e1530002 	cmp	r3, r2
800257f4:	3affffde 	bcc	80025774 <scheduler+0x24>
800257f8:	e59f0004 	ldr	r0, [pc, #4]	; 80025804 <scheduler+0xb4>
800257fc:	eb00018c 	bl	80025e34 <release>
80025800:	eaffffd5 	b	8002575c <scheduler+0xc>
80025804:	800ad824 	.word	0x800ad824
80025808:	800ad858 	.word	0x800ad858
8002580c:	800af85c 	.word	0x800af85c
80025810:	800ad818 	.word	0x800ad818
80025814:	800af858 	.word	0x800af858

80025818 <sched>:
80025818:	e92d4800 	push	{fp, lr}
8002581c:	e28db004 	add	fp, sp, #4
80025820:	e24dd008 	sub	sp, sp, #8
80025824:	e59f00b4 	ldr	r0, [pc, #180]	; 800258e0 <sched+0xc8>
80025828:	eb00018c 	bl	80025e60 <holding>
8002582c:	e1a03000 	mov	r3, r0
80025830:	e3530000 	cmp	r3, #0
80025834:	1a000001 	bne	80025840 <sched+0x28>
80025838:	e59f00a4 	ldr	r0, [pc, #164]	; 800258e4 <sched+0xcc>
8002583c:	ebfff0b2 	bl	80021b0c <panic>
80025840:	e59f30a0 	ldr	r3, [pc, #160]	; 800258e8 <sched+0xd0>
80025844:	e5933000 	ldr	r3, [r3]
80025848:	e593300c 	ldr	r3, [r3, #12]
8002584c:	e3530001 	cmp	r3, #1
80025850:	0a000001 	beq	8002585c <sched+0x44>
80025854:	e59f0090 	ldr	r0, [pc, #144]	; 800258ec <sched+0xd4>
80025858:	ebfff0ab 	bl	80021b0c <panic>
8002585c:	e59f308c 	ldr	r3, [pc, #140]	; 800258f0 <sched+0xd8>
80025860:	e5933000 	ldr	r3, [r3]
80025864:	e5d3300c 	ldrb	r3, [r3, #12]
80025868:	e3530004 	cmp	r3, #4
8002586c:	1a000001 	bne	80025878 <sched+0x60>
80025870:	e59f007c 	ldr	r0, [pc, #124]	; 800258f4 <sched+0xdc>
80025874:	ebfff0a4 	bl	80021b0c <panic>
80025878:	ebffeb5a 	bl	800205e8 <int_enabled>
8002587c:	e1a03000 	mov	r3, r0
80025880:	e3530000 	cmp	r3, #0
80025884:	0a000001 	beq	80025890 <sched+0x78>
80025888:	e59f0068 	ldr	r0, [pc, #104]	; 800258f8 <sched+0xe0>
8002588c:	ebfff09e 	bl	80021b0c <panic>
80025890:	e59f3050 	ldr	r3, [pc, #80]	; 800258e8 <sched+0xd0>
80025894:	e5933000 	ldr	r3, [r3]
80025898:	e5933010 	ldr	r3, [r3, #16]
8002589c:	e50b3008 	str	r3, [fp, #-8]
800258a0:	e59f3048 	ldr	r3, [pc, #72]	; 800258f0 <sched+0xd8>
800258a4:	e5933000 	ldr	r3, [r3]
800258a8:	e283201c 	add	r2, r3, #28
800258ac:	e59f3034 	ldr	r3, [pc, #52]	; 800258e8 <sched+0xd0>
800258b0:	e5933000 	ldr	r3, [r3]
800258b4:	e5933004 	ldr	r3, [r3, #4]
800258b8:	e1a01003 	mov	r1, r3
800258bc:	e1a00002 	mov	r0, r2
800258c0:	eb000170 	bl	80025e88 <swtch>
800258c4:	e59f301c 	ldr	r3, [pc, #28]	; 800258e8 <sched+0xd0>
800258c8:	e5933000 	ldr	r3, [r3]
800258cc:	e51b2008 	ldr	r2, [fp, #-8]
800258d0:	e5832010 	str	r2, [r3, #16]
800258d4:	e1a00000 	nop			; (mov r0, r0)
800258d8:	e24bd004 	sub	sp, fp, #4
800258dc:	e8bd8800 	pop	{fp, pc}
800258e0:	800ad824 	.word	0x800ad824
800258e4:	800293d4 	.word	0x800293d4
800258e8:	800ad818 	.word	0x800ad818
800258ec:	800293e8 	.word	0x800293e8
800258f0:	800af85c 	.word	0x800af85c
800258f4:	800293f4 	.word	0x800293f4
800258f8:	80029404 	.word	0x80029404

800258fc <yield>:
800258fc:	e92d4800 	push	{fp, lr}
80025900:	e28db004 	add	fp, sp, #4
80025904:	e59f0024 	ldr	r0, [pc, #36]	; 80025930 <yield+0x34>
80025908:	eb00013e 	bl	80025e08 <acquire>
8002590c:	e59f3020 	ldr	r3, [pc, #32]	; 80025934 <yield+0x38>
80025910:	e5933000 	ldr	r3, [r3]
80025914:	e3a02003 	mov	r2, #3
80025918:	e5c3200c 	strb	r2, [r3, #12]
8002591c:	ebffffbd 	bl	80025818 <sched>
80025920:	e59f0008 	ldr	r0, [pc, #8]	; 80025930 <yield+0x34>
80025924:	eb000142 	bl	80025e34 <release>
80025928:	e1a00000 	nop			; (mov r0, r0)
8002592c:	e8bd8800 	pop	{fp, pc}
80025930:	800ad824 	.word	0x800ad824
80025934:	800af85c 	.word	0x800af85c

80025938 <forkret>:
80025938:	e92d4800 	push	{fp, lr}
8002593c:	e28db004 	add	fp, sp, #4
80025940:	e59f0028 	ldr	r0, [pc, #40]	; 80025970 <forkret+0x38>
80025944:	eb00013a 	bl	80025e34 <release>
80025948:	e59f3024 	ldr	r3, [pc, #36]	; 80025974 <forkret+0x3c>
8002594c:	e5933000 	ldr	r3, [r3]
80025950:	e3530000 	cmp	r3, #0
80025954:	0a000003 	beq	80025968 <forkret+0x30>
80025958:	e59f3014 	ldr	r3, [pc, #20]	; 80025974 <forkret+0x3c>
8002595c:	e3a02000 	mov	r2, #0
80025960:	e5832000 	str	r2, [r3]
80025964:	ebfffa23 	bl	800241f8 <initlog>
80025968:	e1a00000 	nop			; (mov r0, r0)
8002596c:	e8bd8800 	pop	{fp, pc}
80025970:	800ad824 	.word	0x800ad824
80025974:	8002a018 	.word	0x8002a018

80025978 <sleep>:
80025978:	e92d4800 	push	{fp, lr}
8002597c:	e28db004 	add	fp, sp, #4
80025980:	e24dd008 	sub	sp, sp, #8
80025984:	e50b0008 	str	r0, [fp, #-8]
80025988:	e50b100c 	str	r1, [fp, #-12]
8002598c:	e59f30a4 	ldr	r3, [pc, #164]	; 80025a38 <sleep+0xc0>
80025990:	e5933000 	ldr	r3, [r3]
80025994:	e3530000 	cmp	r3, #0
80025998:	1a000001 	bne	800259a4 <sleep+0x2c>
8002599c:	e59f0098 	ldr	r0, [pc, #152]	; 80025a3c <sleep+0xc4>
800259a0:	ebfff059 	bl	80021b0c <panic>
800259a4:	e51b300c 	ldr	r3, [fp, #-12]
800259a8:	e3530000 	cmp	r3, #0
800259ac:	1a000001 	bne	800259b8 <sleep+0x40>
800259b0:	e59f0088 	ldr	r0, [pc, #136]	; 80025a40 <sleep+0xc8>
800259b4:	ebfff054 	bl	80021b0c <panic>
800259b8:	e51b300c 	ldr	r3, [fp, #-12]
800259bc:	e59f2080 	ldr	r2, [pc, #128]	; 80025a44 <sleep+0xcc>
800259c0:	e1530002 	cmp	r3, r2
800259c4:	0a000003 	beq	800259d8 <sleep+0x60>
800259c8:	e59f0074 	ldr	r0, [pc, #116]	; 80025a44 <sleep+0xcc>
800259cc:	eb00010d 	bl	80025e08 <acquire>
800259d0:	e51b000c 	ldr	r0, [fp, #-12]
800259d4:	eb000116 	bl	80025e34 <release>
800259d8:	e59f3058 	ldr	r3, [pc, #88]	; 80025a38 <sleep+0xc0>
800259dc:	e5933000 	ldr	r3, [r3]
800259e0:	e51b2008 	ldr	r2, [fp, #-8]
800259e4:	e5832020 	str	r2, [r3, #32]
800259e8:	e59f3048 	ldr	r3, [pc, #72]	; 80025a38 <sleep+0xc0>
800259ec:	e5933000 	ldr	r3, [r3]
800259f0:	e3a02002 	mov	r2, #2
800259f4:	e5c3200c 	strb	r2, [r3, #12]
800259f8:	ebffff86 	bl	80025818 <sched>
800259fc:	e59f3034 	ldr	r3, [pc, #52]	; 80025a38 <sleep+0xc0>
80025a00:	e5933000 	ldr	r3, [r3]
80025a04:	e3a02000 	mov	r2, #0
80025a08:	e5832020 	str	r2, [r3, #32]
80025a0c:	e51b300c 	ldr	r3, [fp, #-12]
80025a10:	e59f202c 	ldr	r2, [pc, #44]	; 80025a44 <sleep+0xcc>
80025a14:	e1530002 	cmp	r3, r2
80025a18:	0a000003 	beq	80025a2c <sleep+0xb4>
80025a1c:	e59f0020 	ldr	r0, [pc, #32]	; 80025a44 <sleep+0xcc>
80025a20:	eb000103 	bl	80025e34 <release>
80025a24:	e51b000c 	ldr	r0, [fp, #-12]
80025a28:	eb0000f6 	bl	80025e08 <acquire>
80025a2c:	e1a00000 	nop			; (mov r0, r0)
80025a30:	e24bd004 	sub	sp, fp, #4
80025a34:	e8bd8800 	pop	{fp, pc}
80025a38:	800af85c 	.word	0x800af85c
80025a3c:	80029418 	.word	0x80029418
80025a40:	80029420 	.word	0x80029420
80025a44:	800ad824 	.word	0x800ad824

80025a48 <wakeup1>:
80025a48:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
80025a4c:	e28db000 	add	fp, sp, #0
80025a50:	e24dd014 	sub	sp, sp, #20
80025a54:	e50b0010 	str	r0, [fp, #-16]
80025a58:	e59f3064 	ldr	r3, [pc, #100]	; 80025ac4 <wakeup1+0x7c>
80025a5c:	e50b3008 	str	r3, [fp, #-8]
80025a60:	ea00000e 	b	80025aa0 <wakeup1+0x58>
80025a64:	e51b3008 	ldr	r3, [fp, #-8]
80025a68:	e5d3300c 	ldrb	r3, [r3, #12]
80025a6c:	e3530002 	cmp	r3, #2
80025a70:	1a000007 	bne	80025a94 <wakeup1+0x4c>
80025a74:	e51b3008 	ldr	r3, [fp, #-8]
80025a78:	e5933020 	ldr	r3, [r3, #32]
80025a7c:	e51b2010 	ldr	r2, [fp, #-16]
80025a80:	e1520003 	cmp	r2, r3
80025a84:	1a000002 	bne	80025a94 <wakeup1+0x4c>
80025a88:	e51b3008 	ldr	r3, [fp, #-8]
80025a8c:	e3a02003 	mov	r2, #3
80025a90:	e5c3200c 	strb	r2, [r3, #12]
80025a94:	e51b3008 	ldr	r3, [fp, #-8]
80025a98:	e2833080 	add	r3, r3, #128	; 0x80
80025a9c:	e50b3008 	str	r3, [fp, #-8]
80025aa0:	e51b3008 	ldr	r3, [fp, #-8]
80025aa4:	e59f201c 	ldr	r2, [pc, #28]	; 80025ac8 <wakeup1+0x80>
80025aa8:	e1530002 	cmp	r3, r2
80025aac:	3affffec 	bcc	80025a64 <wakeup1+0x1c>
80025ab0:	e1a00000 	nop			; (mov r0, r0)
80025ab4:	e1a00000 	nop			; (mov r0, r0)
80025ab8:	e28bd000 	add	sp, fp, #0
80025abc:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
80025ac0:	e12fff1e 	bx	lr
80025ac4:	800ad858 	.word	0x800ad858
80025ac8:	800af858 	.word	0x800af858

80025acc <wakeup>:
80025acc:	e92d4800 	push	{fp, lr}
80025ad0:	e28db004 	add	fp, sp, #4
80025ad4:	e24dd008 	sub	sp, sp, #8
80025ad8:	e50b0008 	str	r0, [fp, #-8]
80025adc:	e59f001c 	ldr	r0, [pc, #28]	; 80025b00 <wakeup+0x34>
80025ae0:	eb0000c8 	bl	80025e08 <acquire>
80025ae4:	e51b0008 	ldr	r0, [fp, #-8]
80025ae8:	ebffffd6 	bl	80025a48 <wakeup1>
80025aec:	e59f000c 	ldr	r0, [pc, #12]	; 80025b00 <wakeup+0x34>
80025af0:	eb0000cf 	bl	80025e34 <release>
80025af4:	e1a00000 	nop			; (mov r0, r0)
80025af8:	e24bd004 	sub	sp, fp, #4
80025afc:	e8bd8800 	pop	{fp, pc}
80025b00:	800ad824 	.word	0x800ad824

80025b04 <kill>:
80025b04:	e92d4800 	push	{fp, lr}
80025b08:	e28db004 	add	fp, sp, #4
80025b0c:	e24dd010 	sub	sp, sp, #16
80025b10:	e50b0010 	str	r0, [fp, #-16]
80025b14:	e59f008c 	ldr	r0, [pc, #140]	; 80025ba8 <kill+0xa4>
80025b18:	eb0000ba 	bl	80025e08 <acquire>
80025b1c:	e59f3088 	ldr	r3, [pc, #136]	; 80025bac <kill+0xa8>
80025b20:	e50b3008 	str	r3, [fp, #-8]
80025b24:	ea000015 	b	80025b80 <kill+0x7c>
80025b28:	e51b3008 	ldr	r3, [fp, #-8]
80025b2c:	e5933010 	ldr	r3, [r3, #16]
80025b30:	e51b2010 	ldr	r2, [fp, #-16]
80025b34:	e1520003 	cmp	r2, r3
80025b38:	1a00000d 	bne	80025b74 <kill+0x70>
80025b3c:	e51b3008 	ldr	r3, [fp, #-8]
80025b40:	e3a02001 	mov	r2, #1
80025b44:	e5832024 	str	r2, [r3, #36]	; 0x24
80025b48:	e51b3008 	ldr	r3, [fp, #-8]
80025b4c:	e5d3300c 	ldrb	r3, [r3, #12]
80025b50:	e3530002 	cmp	r3, #2
80025b54:	1a000002 	bne	80025b64 <kill+0x60>
80025b58:	e51b3008 	ldr	r3, [fp, #-8]
80025b5c:	e3a02003 	mov	r2, #3
80025b60:	e5c3200c 	strb	r2, [r3, #12]
80025b64:	e59f003c 	ldr	r0, [pc, #60]	; 80025ba8 <kill+0xa4>
80025b68:	eb0000b1 	bl	80025e34 <release>
80025b6c:	e3a03000 	mov	r3, #0
80025b70:	ea000009 	b	80025b9c <kill+0x98>
80025b74:	e51b3008 	ldr	r3, [fp, #-8]
80025b78:	e2833080 	add	r3, r3, #128	; 0x80
80025b7c:	e50b3008 	str	r3, [fp, #-8]
80025b80:	e51b3008 	ldr	r3, [fp, #-8]
80025b84:	e59f2024 	ldr	r2, [pc, #36]	; 80025bb0 <kill+0xac>
80025b88:	e1530002 	cmp	r3, r2
80025b8c:	3affffe5 	bcc	80025b28 <kill+0x24>
80025b90:	e59f0010 	ldr	r0, [pc, #16]	; 80025ba8 <kill+0xa4>
80025b94:	eb0000a6 	bl	80025e34 <release>
80025b98:	e3e03000 	mvn	r3, #0
80025b9c:	e1a00003 	mov	r0, r3
80025ba0:	e24bd004 	sub	sp, fp, #4
80025ba4:	e8bd8800 	pop	{fp, pc}
80025ba8:	800ad824 	.word	0x800ad824
80025bac:	800ad858 	.word	0x800ad858
80025bb0:	800af858 	.word	0x800af858

80025bb4 <procdump>:
80025bb4:	e92d4800 	push	{fp, lr}
80025bb8:	e28db004 	add	fp, sp, #4
80025bbc:	e24dd008 	sub	sp, sp, #8
80025bc0:	e59f30b8 	ldr	r3, [pc, #184]	; 80025c80 <procdump+0xcc>
80025bc4:	e50b3008 	str	r3, [fp, #-8]
80025bc8:	ea000023 	b	80025c5c <procdump+0xa8>
80025bcc:	e51b3008 	ldr	r3, [fp, #-8]
80025bd0:	e5d3300c 	ldrb	r3, [r3, #12]
80025bd4:	e3530000 	cmp	r3, #0
80025bd8:	0a00001b 	beq	80025c4c <procdump+0x98>
80025bdc:	e51b3008 	ldr	r3, [fp, #-8]
80025be0:	e5d3300c 	ldrb	r3, [r3, #12]
80025be4:	e3530005 	cmp	r3, #5
80025be8:	8a00000d 	bhi	80025c24 <procdump+0x70>
80025bec:	e51b3008 	ldr	r3, [fp, #-8]
80025bf0:	e5d3300c 	ldrb	r3, [r3, #12]
80025bf4:	e1a02003 	mov	r2, r3
80025bf8:	e59f3084 	ldr	r3, [pc, #132]	; 80025c84 <procdump+0xd0>
80025bfc:	e7933102 	ldr	r3, [r3, r2, lsl #2]
80025c00:	e3530000 	cmp	r3, #0
80025c04:	0a000006 	beq	80025c24 <procdump+0x70>
80025c08:	e51b3008 	ldr	r3, [fp, #-8]
80025c0c:	e5d3300c 	ldrb	r3, [r3, #12]
80025c10:	e1a02003 	mov	r2, r3
80025c14:	e59f3068 	ldr	r3, [pc, #104]	; 80025c84 <procdump+0xd0>
80025c18:	e7933102 	ldr	r3, [r3, r2, lsl #2]
80025c1c:	e50b300c 	str	r3, [fp, #-12]
80025c20:	ea000001 	b	80025c2c <procdump+0x78>
80025c24:	e59f305c 	ldr	r3, [pc, #92]	; 80025c88 <procdump+0xd4>
80025c28:	e50b300c 	str	r3, [fp, #-12]
80025c2c:	e51b3008 	ldr	r3, [fp, #-8]
80025c30:	e5931010 	ldr	r1, [r3, #16]
80025c34:	e51b3008 	ldr	r3, [fp, #-8]
80025c38:	e283306c 	add	r3, r3, #108	; 0x6c
80025c3c:	e51b200c 	ldr	r2, [fp, #-12]
80025c40:	e59f0044 	ldr	r0, [pc, #68]	; 80025c8c <procdump+0xd8>
80025c44:	ebffef13 	bl	80021898 <cprintf>
80025c48:	ea000000 	b	80025c50 <procdump+0x9c>
80025c4c:	e1a00000 	nop			; (mov r0, r0)
80025c50:	e51b3008 	ldr	r3, [fp, #-8]
80025c54:	e2833080 	add	r3, r3, #128	; 0x80
80025c58:	e50b3008 	str	r3, [fp, #-8]
80025c5c:	e51b3008 	ldr	r3, [fp, #-8]
80025c60:	e59f2028 	ldr	r2, [pc, #40]	; 80025c90 <procdump+0xdc>
80025c64:	e1530002 	cmp	r3, r2
80025c68:	3affffd7 	bcc	80025bcc <procdump+0x18>
80025c6c:	e59f0020 	ldr	r0, [pc, #32]	; 80025c94 <procdump+0xe0>
80025c70:	ebffeae3 	bl	80020804 <show_callstk>
80025c74:	e1a00000 	nop			; (mov r0, r0)
80025c78:	e24bd004 	sub	sp, fp, #4
80025c7c:	e8bd8800 	pop	{fp, pc}
80025c80:	800ad858 	.word	0x800ad858
80025c84:	8002a01c 	.word	0x8002a01c
80025c88:	80029434 	.word	0x80029434
80025c8c:	80029438 	.word	0x80029438
80025c90:	800af858 	.word	0x800af858
80025c94:	80029444 	.word	0x80029444

80025c98 <disproc>:
80025c98:	e92d4800 	push	{fp, lr}
80025c9c:	e28db004 	add	fp, sp, #4
80025ca0:	e24dd018 	sub	sp, sp, #24
80025ca4:	e59f00fc 	ldr	r0, [pc, #252]	; 80025da8 <disproc+0x110>
80025ca8:	ebffeefa 	bl	80021898 <cprintf>
80025cac:	e59f30f8 	ldr	r3, [pc, #248]	; 80025dac <disproc+0x114>
80025cb0:	e50b3008 	str	r3, [fp, #-8]
80025cb4:	ea000033 	b	80025d88 <disproc+0xf0>
80025cb8:	e51b3008 	ldr	r3, [fp, #-8]
80025cbc:	e5d3300c 	ldrb	r3, [r3, #12]
80025cc0:	e3530000 	cmp	r3, #0
80025cc4:	0a00002b 	beq	80025d78 <disproc+0xe0>
80025cc8:	e51b3008 	ldr	r3, [fp, #-8]
80025ccc:	e5d3300c 	ldrb	r3, [r3, #12]
80025cd0:	e3530005 	cmp	r3, #5
80025cd4:	8a00000d 	bhi	80025d10 <disproc+0x78>
80025cd8:	e51b3008 	ldr	r3, [fp, #-8]
80025cdc:	e5d3300c 	ldrb	r3, [r3, #12]
80025ce0:	e1a02003 	mov	r2, r3
80025ce4:	e59f30c4 	ldr	r3, [pc, #196]	; 80025db0 <disproc+0x118>
80025ce8:	e7933102 	ldr	r3, [r3, r2, lsl #2]
80025cec:	e3530000 	cmp	r3, #0
80025cf0:	0a000006 	beq	80025d10 <disproc+0x78>
80025cf4:	e51b3008 	ldr	r3, [fp, #-8]
80025cf8:	e5d3300c 	ldrb	r3, [r3, #12]
80025cfc:	e1a02003 	mov	r2, r3
80025d00:	e59f30a8 	ldr	r3, [pc, #168]	; 80025db0 <disproc+0x118>
80025d04:	e7933102 	ldr	r3, [r3, r2, lsl #2]
80025d08:	e50b300c 	str	r3, [fp, #-12]
80025d0c:	ea000001 	b	80025d18 <disproc+0x80>
80025d10:	e59f309c 	ldr	r3, [pc, #156]	; 80025db4 <disproc+0x11c>
80025d14:	e50b300c 	str	r3, [fp, #-12]
80025d18:	e51b3008 	ldr	r3, [fp, #-8]
80025d1c:	e5933010 	ldr	r3, [r3, #16]
80025d20:	e3530001 	cmp	r3, #1
80025d24:	0a000003 	beq	80025d38 <disproc+0xa0>
80025d28:	e51b3008 	ldr	r3, [fp, #-8]
80025d2c:	e5933014 	ldr	r3, [r3, #20]
80025d30:	e5933010 	ldr	r3, [r3, #16]
80025d34:	ea000000 	b	80025d3c <disproc+0xa4>
80025d38:	e3a03000 	mov	r3, #0
80025d3c:	e50b3010 	str	r3, [fp, #-16]
80025d40:	e51b3008 	ldr	r3, [fp, #-8]
80025d44:	e5931010 	ldr	r1, [r3, #16]
80025d48:	e51b3008 	ldr	r3, [fp, #-8]
80025d4c:	e283206c 	add	r2, r3, #108	; 0x6c
80025d50:	e51b3008 	ldr	r3, [fp, #-8]
80025d54:	e593307c 	ldr	r3, [r3, #124]	; 0x7c
80025d58:	e58d3004 	str	r3, [sp, #4]
80025d5c:	e51b300c 	ldr	r3, [fp, #-12]
80025d60:	e58d3000 	str	r3, [sp]
80025d64:	e1a03002 	mov	r3, r2
80025d68:	e51b2010 	ldr	r2, [fp, #-16]
80025d6c:	e59f0044 	ldr	r0, [pc, #68]	; 80025db8 <disproc+0x120>
80025d70:	ebffeec8 	bl	80021898 <cprintf>
80025d74:	ea000000 	b	80025d7c <disproc+0xe4>
80025d78:	e1a00000 	nop			; (mov r0, r0)
80025d7c:	e51b3008 	ldr	r3, [fp, #-8]
80025d80:	e2833080 	add	r3, r3, #128	; 0x80
80025d84:	e50b3008 	str	r3, [fp, #-8]
80025d88:	e51b3008 	ldr	r3, [fp, #-8]
80025d8c:	e59f2028 	ldr	r2, [pc, #40]	; 80025dbc <disproc+0x124>
80025d90:	e1530002 	cmp	r3, r2
80025d94:	3affffc7 	bcc	80025cb8 <disproc+0x20>
80025d98:	e1a00000 	nop			; (mov r0, r0)
80025d9c:	e1a00000 	nop			; (mov r0, r0)
80025da0:	e24bd004 	sub	sp, fp, #4
80025da4:	e8bd8800 	pop	{fp, pc}
80025da8:	80029450 	.word	0x80029450
80025dac:	800ad858 	.word	0x800ad858
80025db0:	8002a034 	.word	0x8002a034
80025db4:	80029434 	.word	0x80029434
80025db8:	80029474 	.word	0x80029474
80025dbc:	800af858 	.word	0x800af858

80025dc0 <initlock>:
80025dc0:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
80025dc4:	e28db000 	add	fp, sp, #0
80025dc8:	e24dd00c 	sub	sp, sp, #12
80025dcc:	e50b0008 	str	r0, [fp, #-8]
80025dd0:	e50b100c 	str	r1, [fp, #-12]
80025dd4:	e51b3008 	ldr	r3, [fp, #-8]
80025dd8:	e51b200c 	ldr	r2, [fp, #-12]
80025ddc:	e5832004 	str	r2, [r3, #4]
80025de0:	e51b3008 	ldr	r3, [fp, #-8]
80025de4:	e3a02000 	mov	r2, #0
80025de8:	e5832000 	str	r2, [r3]
80025dec:	e51b3008 	ldr	r3, [fp, #-8]
80025df0:	e3a02000 	mov	r2, #0
80025df4:	e5832008 	str	r2, [r3, #8]
80025df8:	e1a00000 	nop			; (mov r0, r0)
80025dfc:	e28bd000 	add	sp, fp, #0
80025e00:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
80025e04:	e12fff1e 	bx	lr

80025e08 <acquire>:
80025e08:	e92d4800 	push	{fp, lr}
80025e0c:	e28db004 	add	fp, sp, #4
80025e10:	e24dd008 	sub	sp, sp, #8
80025e14:	e50b0008 	str	r0, [fp, #-8]
80025e18:	ebffea01 	bl	80020624 <pushcli>
80025e1c:	e51b3008 	ldr	r3, [fp, #-8]
80025e20:	e3a02001 	mov	r2, #1
80025e24:	e5832000 	str	r2, [r3]
80025e28:	e1a00000 	nop			; (mov r0, r0)
80025e2c:	e24bd004 	sub	sp, fp, #4
80025e30:	e8bd8800 	pop	{fp, pc}

80025e34 <release>:
80025e34:	e92d4800 	push	{fp, lr}
80025e38:	e28db004 	add	fp, sp, #4
80025e3c:	e24dd008 	sub	sp, sp, #8
80025e40:	e50b0008 	str	r0, [fp, #-8]
80025e44:	e51b3008 	ldr	r3, [fp, #-8]
80025e48:	e3a02000 	mov	r2, #0
80025e4c:	e5832000 	str	r2, [r3]
80025e50:	ebffea08 	bl	80020678 <popcli>
80025e54:	e1a00000 	nop			; (mov r0, r0)
80025e58:	e24bd004 	sub	sp, fp, #4
80025e5c:	e8bd8800 	pop	{fp, pc}

80025e60 <holding>:
80025e60:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
80025e64:	e28db000 	add	fp, sp, #0
80025e68:	e24dd00c 	sub	sp, sp, #12
80025e6c:	e50b0008 	str	r0, [fp, #-8]
80025e70:	e51b3008 	ldr	r3, [fp, #-8]
80025e74:	e5933000 	ldr	r3, [r3]
80025e78:	e1a00003 	mov	r0, r3
80025e7c:	e28bd000 	add	sp, fp, #0
80025e80:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
80025e84:	e12fff1e 	bx	lr

80025e88 <swtch>:
80025e88:	e92d5ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, ip, lr}
80025e8c:	e580d000 	str	sp, [r0]
80025e90:	e1a0d001 	mov	sp, r1
80025e94:	e8bd5ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, ip, lr}
80025e98:	e12fff1e 	bx	lr

80025e9c <fetchint>:
80025e9c:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
80025ea0:	e28db000 	add	fp, sp, #0
80025ea4:	e24dd00c 	sub	sp, sp, #12
80025ea8:	e50b0008 	str	r0, [fp, #-8]
80025eac:	e50b100c 	str	r1, [fp, #-12]
80025eb0:	e59f3058 	ldr	r3, [pc, #88]	; 80025f10 <fetchint+0x74>
80025eb4:	e5933000 	ldr	r3, [r3]
80025eb8:	e5933000 	ldr	r3, [r3]
80025ebc:	e51b2008 	ldr	r2, [fp, #-8]
80025ec0:	e1520003 	cmp	r2, r3
80025ec4:	2a000006 	bcs	80025ee4 <fetchint+0x48>
80025ec8:	e51b3008 	ldr	r3, [fp, #-8]
80025ecc:	e2832004 	add	r2, r3, #4
80025ed0:	e59f3038 	ldr	r3, [pc, #56]	; 80025f10 <fetchint+0x74>
80025ed4:	e5933000 	ldr	r3, [r3]
80025ed8:	e5933000 	ldr	r3, [r3]
80025edc:	e1520003 	cmp	r2, r3
80025ee0:	9a000001 	bls	80025eec <fetchint+0x50>
80025ee4:	e3e03000 	mvn	r3, #0
80025ee8:	ea000004 	b	80025f00 <fetchint+0x64>
80025eec:	e51b3008 	ldr	r3, [fp, #-8]
80025ef0:	e5932000 	ldr	r2, [r3]
80025ef4:	e51b300c 	ldr	r3, [fp, #-12]
80025ef8:	e5832000 	str	r2, [r3]
80025efc:	e3a03000 	mov	r3, #0
80025f00:	e1a00003 	mov	r0, r3
80025f04:	e28bd000 	add	sp, fp, #0
80025f08:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
80025f0c:	e12fff1e 	bx	lr
80025f10:	800af85c 	.word	0x800af85c

80025f14 <fetchstr>:
80025f14:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
80025f18:	e28db000 	add	fp, sp, #0
80025f1c:	e24dd014 	sub	sp, sp, #20
80025f20:	e50b0010 	str	r0, [fp, #-16]
80025f24:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
80025f28:	e59f3098 	ldr	r3, [pc, #152]	; 80025fc8 <fetchstr+0xb4>
80025f2c:	e5933000 	ldr	r3, [r3]
80025f30:	e5933000 	ldr	r3, [r3]
80025f34:	e51b2010 	ldr	r2, [fp, #-16]
80025f38:	e1520003 	cmp	r2, r3
80025f3c:	3a000001 	bcc	80025f48 <fetchstr+0x34>
80025f40:	e3e03000 	mvn	r3, #0
80025f44:	ea00001b 	b	80025fb8 <fetchstr+0xa4>
80025f48:	e51b2010 	ldr	r2, [fp, #-16]
80025f4c:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
80025f50:	e5832000 	str	r2, [r3]
80025f54:	e59f306c 	ldr	r3, [pc, #108]	; 80025fc8 <fetchstr+0xb4>
80025f58:	e5933000 	ldr	r3, [r3]
80025f5c:	e5933000 	ldr	r3, [r3]
80025f60:	e50b300c 	str	r3, [fp, #-12]
80025f64:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
80025f68:	e5933000 	ldr	r3, [r3]
80025f6c:	e50b3008 	str	r3, [fp, #-8]
80025f70:	ea00000b 	b	80025fa4 <fetchstr+0x90>
80025f74:	e51b3008 	ldr	r3, [fp, #-8]
80025f78:	e5d33000 	ldrb	r3, [r3]
80025f7c:	e3530000 	cmp	r3, #0
80025f80:	1a000004 	bne	80025f98 <fetchstr+0x84>
80025f84:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
80025f88:	e5933000 	ldr	r3, [r3]
80025f8c:	e51b2008 	ldr	r2, [fp, #-8]
80025f90:	e0423003 	sub	r3, r2, r3
80025f94:	ea000007 	b	80025fb8 <fetchstr+0xa4>
80025f98:	e51b3008 	ldr	r3, [fp, #-8]
80025f9c:	e2833001 	add	r3, r3, #1
80025fa0:	e50b3008 	str	r3, [fp, #-8]
80025fa4:	e51b2008 	ldr	r2, [fp, #-8]
80025fa8:	e51b300c 	ldr	r3, [fp, #-12]
80025fac:	e1520003 	cmp	r2, r3
80025fb0:	3affffef 	bcc	80025f74 <fetchstr+0x60>
80025fb4:	e3e03000 	mvn	r3, #0
80025fb8:	e1a00003 	mov	r0, r3
80025fbc:	e28bd000 	add	sp, fp, #0
80025fc0:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
80025fc4:	e12fff1e 	bx	lr
80025fc8:	800af85c 	.word	0x800af85c

80025fcc <argint>:
80025fcc:	e92d4800 	push	{fp, lr}
80025fd0:	e28db004 	add	fp, sp, #4
80025fd4:	e24dd008 	sub	sp, sp, #8
80025fd8:	e50b0008 	str	r0, [fp, #-8]
80025fdc:	e50b100c 	str	r1, [fp, #-12]
80025fe0:	e51b3008 	ldr	r3, [fp, #-8]
80025fe4:	e3530003 	cmp	r3, #3
80025fe8:	da000001 	ble	80025ff4 <argint+0x28>
80025fec:	e59f003c 	ldr	r0, [pc, #60]	; 80026030 <argint+0x64>
80025ff0:	ebffeec5 	bl	80021b0c <panic>
80025ff4:	e59f3038 	ldr	r3, [pc, #56]	; 80026034 <argint+0x68>
80025ff8:	e5933000 	ldr	r3, [r3]
80025ffc:	e5933018 	ldr	r3, [r3, #24]
80026000:	e2832014 	add	r2, r3, #20
80026004:	e51b3008 	ldr	r3, [fp, #-8]
80026008:	e1a03103 	lsl	r3, r3, #2
8002600c:	e0823003 	add	r3, r2, r3
80026010:	e5933000 	ldr	r3, [r3]
80026014:	e1a02003 	mov	r2, r3
80026018:	e51b300c 	ldr	r3, [fp, #-12]
8002601c:	e5832000 	str	r2, [r3]
80026020:	e3a03000 	mov	r3, #0
80026024:	e1a00003 	mov	r0, r3
80026028:	e24bd004 	sub	sp, fp, #4
8002602c:	e8bd8800 	pop	{fp, pc}
80026030:	800294b8 	.word	0x800294b8
80026034:	800af85c 	.word	0x800af85c

80026038 <argptr>:
80026038:	e92d4800 	push	{fp, lr}
8002603c:	e28db004 	add	fp, sp, #4
80026040:	e24dd018 	sub	sp, sp, #24
80026044:	e50b0010 	str	r0, [fp, #-16]
80026048:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
8002604c:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
80026050:	e24b3008 	sub	r3, fp, #8
80026054:	e1a01003 	mov	r1, r3
80026058:	e51b0010 	ldr	r0, [fp, #-16]
8002605c:	ebffffda 	bl	80025fcc <argint>
80026060:	e1a03000 	mov	r3, r0
80026064:	e3530000 	cmp	r3, #0
80026068:	aa000001 	bge	80026074 <argptr+0x3c>
8002606c:	e3e03000 	mvn	r3, #0
80026070:	ea000015 	b	800260cc <argptr+0x94>
80026074:	e59f305c 	ldr	r3, [pc, #92]	; 800260d8 <argptr+0xa0>
80026078:	e5933000 	ldr	r3, [r3]
8002607c:	e5933000 	ldr	r3, [r3]
80026080:	e51b2008 	ldr	r2, [fp, #-8]
80026084:	e1530002 	cmp	r3, r2
80026088:	9a000008 	bls	800260b0 <argptr+0x78>
8002608c:	e51b3008 	ldr	r3, [fp, #-8]
80026090:	e1a02003 	mov	r2, r3
80026094:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
80026098:	e0822003 	add	r2, r2, r3
8002609c:	e59f3034 	ldr	r3, [pc, #52]	; 800260d8 <argptr+0xa0>
800260a0:	e5933000 	ldr	r3, [r3]
800260a4:	e5933000 	ldr	r3, [r3]
800260a8:	e1520003 	cmp	r2, r3
800260ac:	9a000001 	bls	800260b8 <argptr+0x80>
800260b0:	e3e03000 	mvn	r3, #0
800260b4:	ea000004 	b	800260cc <argptr+0x94>
800260b8:	e51b3008 	ldr	r3, [fp, #-8]
800260bc:	e1a02003 	mov	r2, r3
800260c0:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
800260c4:	e5832000 	str	r2, [r3]
800260c8:	e3a03000 	mov	r3, #0
800260cc:	e1a00003 	mov	r0, r3
800260d0:	e24bd004 	sub	sp, fp, #4
800260d4:	e8bd8800 	pop	{fp, pc}
800260d8:	800af85c 	.word	0x800af85c

800260dc <argstr>:
800260dc:	e92d4800 	push	{fp, lr}
800260e0:	e28db004 	add	fp, sp, #4
800260e4:	e24dd010 	sub	sp, sp, #16
800260e8:	e50b0010 	str	r0, [fp, #-16]
800260ec:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
800260f0:	e24b3008 	sub	r3, fp, #8
800260f4:	e1a01003 	mov	r1, r3
800260f8:	e51b0010 	ldr	r0, [fp, #-16]
800260fc:	ebffffb2 	bl	80025fcc <argint>
80026100:	e1a03000 	mov	r3, r0
80026104:	e3530000 	cmp	r3, #0
80026108:	aa000001 	bge	80026114 <argstr+0x38>
8002610c:	e3e03000 	mvn	r3, #0
80026110:	ea000004 	b	80026128 <argstr+0x4c>
80026114:	e51b3008 	ldr	r3, [fp, #-8]
80026118:	e51b1014 	ldr	r1, [fp, #-20]	; 0xffffffec
8002611c:	e1a00003 	mov	r0, r3
80026120:	ebffff7b 	bl	80025f14 <fetchstr>
80026124:	e1a03000 	mov	r3, r0
80026128:	e1a00003 	mov	r0, r3
8002612c:	e24bd004 	sub	sp, fp, #4
80026130:	e8bd8800 	pop	{fp, pc}

80026134 <syscall>:
80026134:	e92d4800 	push	{fp, lr}
80026138:	e28db004 	add	fp, sp, #4
8002613c:	e24dd008 	sub	sp, sp, #8
80026140:	e59f30d4 	ldr	r3, [pc, #212]	; 8002621c <syscall+0xe8>
80026144:	e5933000 	ldr	r3, [r3]
80026148:	e5933018 	ldr	r3, [r3, #24]
8002614c:	e5933010 	ldr	r3, [r3, #16]
80026150:	e50b3008 	str	r3, [fp, #-8]
80026154:	e51b3008 	ldr	r3, [fp, #-8]
80026158:	e3530000 	cmp	r3, #0
8002615c:	da00001c 	ble	800261d4 <syscall+0xa0>
80026160:	e51b3008 	ldr	r3, [fp, #-8]
80026164:	e3530017 	cmp	r3, #23
80026168:	8a000019 	bhi	800261d4 <syscall+0xa0>
8002616c:	e59f20ac 	ldr	r2, [pc, #172]	; 80026220 <syscall+0xec>
80026170:	e51b3008 	ldr	r3, [fp, #-8]
80026174:	e7923103 	ldr	r3, [r2, r3, lsl #2]
80026178:	e3530000 	cmp	r3, #0
8002617c:	0a000014 	beq	800261d4 <syscall+0xa0>
80026180:	e59f3094 	ldr	r3, [pc, #148]	; 8002621c <syscall+0xe8>
80026184:	e5933000 	ldr	r3, [r3]
80026188:	e593207c 	ldr	r2, [r3, #124]	; 0x7c
8002618c:	e59f3088 	ldr	r3, [pc, #136]	; 8002621c <syscall+0xe8>
80026190:	e5933000 	ldr	r3, [r3]
80026194:	e2822001 	add	r2, r2, #1
80026198:	e583207c 	str	r2, [r3, #124]	; 0x7c
8002619c:	e59f207c 	ldr	r2, [pc, #124]	; 80026220 <syscall+0xec>
800261a0:	e51b3008 	ldr	r3, [fp, #-8]
800261a4:	e7923103 	ldr	r3, [r2, r3, lsl #2]
800261a8:	e12fff33 	blx	r3
800261ac:	e50b000c 	str	r0, [fp, #-12]
800261b0:	e51b3008 	ldr	r3, [fp, #-8]
800261b4:	e3530007 	cmp	r3, #7
800261b8:	0a000014 	beq	80026210 <syscall+0xdc>
800261bc:	e59f3058 	ldr	r3, [pc, #88]	; 8002621c <syscall+0xe8>
800261c0:	e5933000 	ldr	r3, [r3]
800261c4:	e5933018 	ldr	r3, [r3, #24]
800261c8:	e51b200c 	ldr	r2, [fp, #-12]
800261cc:	e5832010 	str	r2, [r3, #16]
800261d0:	ea00000e 	b	80026210 <syscall+0xdc>
800261d4:	e59f3040 	ldr	r3, [pc, #64]	; 8002621c <syscall+0xe8>
800261d8:	e5933000 	ldr	r3, [r3]
800261dc:	e5931010 	ldr	r1, [r3, #16]
800261e0:	e59f3034 	ldr	r3, [pc, #52]	; 8002621c <syscall+0xe8>
800261e4:	e5933000 	ldr	r3, [r3]
800261e8:	e283206c 	add	r2, r3, #108	; 0x6c
800261ec:	e51b3008 	ldr	r3, [fp, #-8]
800261f0:	e59f002c 	ldr	r0, [pc, #44]	; 80026224 <syscall+0xf0>
800261f4:	ebffeda7 	bl	80021898 <cprintf>
800261f8:	e59f301c 	ldr	r3, [pc, #28]	; 8002621c <syscall+0xe8>
800261fc:	e5933000 	ldr	r3, [r3]
80026200:	e5933018 	ldr	r3, [r3, #24]
80026204:	e3e02000 	mvn	r2, #0
80026208:	e5832010 	str	r2, [r3, #16]
8002620c:	e1a00000 	nop			; (mov r0, r0)
80026210:	e1a00000 	nop			; (mov r0, r0)
80026214:	e24bd004 	sub	sp, fp, #4
80026218:	e8bd8800 	pop	{fp, pc}
8002621c:	800af85c 	.word	0x800af85c
80026220:	8002a04c 	.word	0x8002a04c
80026224:	800294dc 	.word	0x800294dc

80026228 <argfd>:
80026228:	e92d4800 	push	{fp, lr}
8002622c:	e28db004 	add	fp, sp, #4
80026230:	e24dd018 	sub	sp, sp, #24
80026234:	e50b0010 	str	r0, [fp, #-16]
80026238:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
8002623c:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
80026240:	e24b300c 	sub	r3, fp, #12
80026244:	e1a01003 	mov	r1, r3
80026248:	e51b0010 	ldr	r0, [fp, #-16]
8002624c:	ebffff5e 	bl	80025fcc <argint>
80026250:	e1a03000 	mov	r3, r0
80026254:	e3530000 	cmp	r3, #0
80026258:	aa000001 	bge	80026264 <argfd+0x3c>
8002625c:	e3e03000 	mvn	r3, #0
80026260:	ea00001d 	b	800262dc <argfd+0xb4>
80026264:	e51b300c 	ldr	r3, [fp, #-12]
80026268:	e3530000 	cmp	r3, #0
8002626c:	ba00000b 	blt	800262a0 <argfd+0x78>
80026270:	e51b300c 	ldr	r3, [fp, #-12]
80026274:	e353000f 	cmp	r3, #15
80026278:	ca000008 	bgt	800262a0 <argfd+0x78>
8002627c:	e59f3064 	ldr	r3, [pc, #100]	; 800262e8 <argfd+0xc0>
80026280:	e5933000 	ldr	r3, [r3]
80026284:	e51b200c 	ldr	r2, [fp, #-12]
80026288:	e282200a 	add	r2, r2, #10
8002628c:	e7933102 	ldr	r3, [r3, r2, lsl #2]
80026290:	e50b3008 	str	r3, [fp, #-8]
80026294:	e51b3008 	ldr	r3, [fp, #-8]
80026298:	e3530000 	cmp	r3, #0
8002629c:	1a000001 	bne	800262a8 <argfd+0x80>
800262a0:	e3e03000 	mvn	r3, #0
800262a4:	ea00000c 	b	800262dc <argfd+0xb4>
800262a8:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
800262ac:	e3530000 	cmp	r3, #0
800262b0:	0a000002 	beq	800262c0 <argfd+0x98>
800262b4:	e51b200c 	ldr	r2, [fp, #-12]
800262b8:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
800262bc:	e5832000 	str	r2, [r3]
800262c0:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
800262c4:	e3530000 	cmp	r3, #0
800262c8:	0a000002 	beq	800262d8 <argfd+0xb0>
800262cc:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
800262d0:	e51b2008 	ldr	r2, [fp, #-8]
800262d4:	e5832000 	str	r2, [r3]
800262d8:	e3a03000 	mov	r3, #0
800262dc:	e1a00003 	mov	r0, r3
800262e0:	e24bd004 	sub	sp, fp, #4
800262e4:	e8bd8800 	pop	{fp, pc}
800262e8:	800af85c 	.word	0x800af85c

800262ec <fdalloc>:
800262ec:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
800262f0:	e28db000 	add	fp, sp, #0
800262f4:	e24dd014 	sub	sp, sp, #20
800262f8:	e50b0010 	str	r0, [fp, #-16]
800262fc:	e3a03000 	mov	r3, #0
80026300:	e50b3008 	str	r3, [fp, #-8]
80026304:	ea000011 	b	80026350 <fdalloc+0x64>
80026308:	e59f3060 	ldr	r3, [pc, #96]	; 80026370 <fdalloc+0x84>
8002630c:	e5933000 	ldr	r3, [r3]
80026310:	e51b2008 	ldr	r2, [fp, #-8]
80026314:	e282200a 	add	r2, r2, #10
80026318:	e7933102 	ldr	r3, [r3, r2, lsl #2]
8002631c:	e3530000 	cmp	r3, #0
80026320:	1a000007 	bne	80026344 <fdalloc+0x58>
80026324:	e59f3044 	ldr	r3, [pc, #68]	; 80026370 <fdalloc+0x84>
80026328:	e5933000 	ldr	r3, [r3]
8002632c:	e51b2008 	ldr	r2, [fp, #-8]
80026330:	e282200a 	add	r2, r2, #10
80026334:	e51b1010 	ldr	r1, [fp, #-16]
80026338:	e7831102 	str	r1, [r3, r2, lsl #2]
8002633c:	e51b3008 	ldr	r3, [fp, #-8]
80026340:	ea000006 	b	80026360 <fdalloc+0x74>
80026344:	e51b3008 	ldr	r3, [fp, #-8]
80026348:	e2833001 	add	r3, r3, #1
8002634c:	e50b3008 	str	r3, [fp, #-8]
80026350:	e51b3008 	ldr	r3, [fp, #-8]
80026354:	e353000f 	cmp	r3, #15
80026358:	daffffea 	ble	80026308 <fdalloc+0x1c>
8002635c:	e3e03000 	mvn	r3, #0
80026360:	e1a00003 	mov	r0, r3
80026364:	e28bd000 	add	sp, fp, #0
80026368:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
8002636c:	e12fff1e 	bx	lr
80026370:	800af85c 	.word	0x800af85c

80026374 <sys_dup>:
80026374:	e92d4800 	push	{fp, lr}
80026378:	e28db004 	add	fp, sp, #4
8002637c:	e24dd008 	sub	sp, sp, #8
80026380:	e24b300c 	sub	r3, fp, #12
80026384:	e1a02003 	mov	r2, r3
80026388:	e3a01000 	mov	r1, #0
8002638c:	e3a00000 	mov	r0, #0
80026390:	ebffffa4 	bl	80026228 <argfd>
80026394:	e1a03000 	mov	r3, r0
80026398:	e3530000 	cmp	r3, #0
8002639c:	aa000001 	bge	800263a8 <sys_dup+0x34>
800263a0:	e3e03000 	mvn	r3, #0
800263a4:	ea00000c 	b	800263dc <sys_dup+0x68>
800263a8:	e51b300c 	ldr	r3, [fp, #-12]
800263ac:	e1a00003 	mov	r0, r3
800263b0:	ebffffcd 	bl	800262ec <fdalloc>
800263b4:	e50b0008 	str	r0, [fp, #-8]
800263b8:	e51b3008 	ldr	r3, [fp, #-8]
800263bc:	e3530000 	cmp	r3, #0
800263c0:	aa000001 	bge	800263cc <sys_dup+0x58>
800263c4:	e3e03000 	mvn	r3, #0
800263c8:	ea000003 	b	800263dc <sys_dup+0x68>
800263cc:	e51b300c 	ldr	r3, [fp, #-12]
800263d0:	e1a00003 	mov	r0, r3
800263d4:	ebfff0b0 	bl	8002269c <filedup>
800263d8:	e51b3008 	ldr	r3, [fp, #-8]
800263dc:	e1a00003 	mov	r0, r3
800263e0:	e24bd004 	sub	sp, fp, #4
800263e4:	e8bd8800 	pop	{fp, pc}

800263e8 <sys_read>:
800263e8:	e92d4800 	push	{fp, lr}
800263ec:	e28db004 	add	fp, sp, #4
800263f0:	e24dd010 	sub	sp, sp, #16
800263f4:	e24b3008 	sub	r3, fp, #8
800263f8:	e1a02003 	mov	r2, r3
800263fc:	e3a01000 	mov	r1, #0
80026400:	e3a00000 	mov	r0, #0
80026404:	ebffff87 	bl	80026228 <argfd>
80026408:	e1a03000 	mov	r3, r0
8002640c:	e3530000 	cmp	r3, #0
80026410:	ba00000e 	blt	80026450 <sys_read+0x68>
80026414:	e24b300c 	sub	r3, fp, #12
80026418:	e1a01003 	mov	r1, r3
8002641c:	e3a00002 	mov	r0, #2
80026420:	ebfffee9 	bl	80025fcc <argint>
80026424:	e1a03000 	mov	r3, r0
80026428:	e3530000 	cmp	r3, #0
8002642c:	ba000007 	blt	80026450 <sys_read+0x68>
80026430:	e51b200c 	ldr	r2, [fp, #-12]
80026434:	e24b3010 	sub	r3, fp, #16
80026438:	e1a01003 	mov	r1, r3
8002643c:	e3a00001 	mov	r0, #1
80026440:	ebfffefc 	bl	80026038 <argptr>
80026444:	e1a03000 	mov	r3, r0
80026448:	e3530000 	cmp	r3, #0
8002644c:	aa000001 	bge	80026458 <sys_read+0x70>
80026450:	e3e03000 	mvn	r3, #0
80026454:	ea000005 	b	80026470 <sys_read+0x88>
80026458:	e51b3008 	ldr	r3, [fp, #-8]
8002645c:	e51b1010 	ldr	r1, [fp, #-16]
80026460:	e51b200c 	ldr	r2, [fp, #-12]
80026464:	e1a00003 	mov	r0, r3
80026468:	ebfff0fc 	bl	80022860 <fileread>
8002646c:	e1a03000 	mov	r3, r0
80026470:	e1a00003 	mov	r0, r3
80026474:	e24bd004 	sub	sp, fp, #4
80026478:	e8bd8800 	pop	{fp, pc}

8002647c <sys_write>:
8002647c:	e92d4800 	push	{fp, lr}
80026480:	e28db004 	add	fp, sp, #4
80026484:	e24dd010 	sub	sp, sp, #16
80026488:	e24b3008 	sub	r3, fp, #8
8002648c:	e1a02003 	mov	r2, r3
80026490:	e3a01000 	mov	r1, #0
80026494:	e3a00000 	mov	r0, #0
80026498:	ebffff62 	bl	80026228 <argfd>
8002649c:	e1a03000 	mov	r3, r0
800264a0:	e3530000 	cmp	r3, #0
800264a4:	ba00000e 	blt	800264e4 <sys_write+0x68>
800264a8:	e24b300c 	sub	r3, fp, #12
800264ac:	e1a01003 	mov	r1, r3
800264b0:	e3a00002 	mov	r0, #2
800264b4:	ebfffec4 	bl	80025fcc <argint>
800264b8:	e1a03000 	mov	r3, r0
800264bc:	e3530000 	cmp	r3, #0
800264c0:	ba000007 	blt	800264e4 <sys_write+0x68>
800264c4:	e51b200c 	ldr	r2, [fp, #-12]
800264c8:	e24b3010 	sub	r3, fp, #16
800264cc:	e1a01003 	mov	r1, r3
800264d0:	e3a00001 	mov	r0, #1
800264d4:	ebfffed7 	bl	80026038 <argptr>
800264d8:	e1a03000 	mov	r3, r0
800264dc:	e3530000 	cmp	r3, #0
800264e0:	aa000001 	bge	800264ec <sys_write+0x70>
800264e4:	e3e03000 	mvn	r3, #0
800264e8:	ea000005 	b	80026504 <sys_write+0x88>
800264ec:	e51b3008 	ldr	r3, [fp, #-8]
800264f0:	e51b1010 	ldr	r1, [fp, #-16]
800264f4:	e51b200c 	ldr	r2, [fp, #-12]
800264f8:	e1a00003 	mov	r0, r3
800264fc:	ebfff114 	bl	80022954 <filewrite>
80026500:	e1a03000 	mov	r3, r0
80026504:	e1a00003 	mov	r0, r3
80026508:	e24bd004 	sub	sp, fp, #4
8002650c:	e8bd8800 	pop	{fp, pc}

80026510 <sys_close>:
80026510:	e92d4800 	push	{fp, lr}
80026514:	e28db004 	add	fp, sp, #4
80026518:	e24dd008 	sub	sp, sp, #8
8002651c:	e24b200c 	sub	r2, fp, #12
80026520:	e24b3008 	sub	r3, fp, #8
80026524:	e1a01003 	mov	r1, r3
80026528:	e3a00000 	mov	r0, #0
8002652c:	ebffff3d 	bl	80026228 <argfd>
80026530:	e1a03000 	mov	r3, r0
80026534:	e3530000 	cmp	r3, #0
80026538:	aa000001 	bge	80026544 <sys_close+0x34>
8002653c:	e3e03000 	mvn	r3, #0
80026540:	ea000009 	b	8002656c <sys_close+0x5c>
80026544:	e59f302c 	ldr	r3, [pc, #44]	; 80026578 <sys_close+0x68>
80026548:	e5933000 	ldr	r3, [r3]
8002654c:	e51b2008 	ldr	r2, [fp, #-8]
80026550:	e282200a 	add	r2, r2, #10
80026554:	e3a01000 	mov	r1, #0
80026558:	e7831102 	str	r1, [r3, r2, lsl #2]
8002655c:	e51b300c 	ldr	r3, [fp, #-12]
80026560:	e1a00003 	mov	r0, r3
80026564:	ebfff065 	bl	80022700 <fileclose>
80026568:	e3a03000 	mov	r3, #0
8002656c:	e1a00003 	mov	r0, r3
80026570:	e24bd004 	sub	sp, fp, #4
80026574:	e8bd8800 	pop	{fp, pc}
80026578:	800af85c 	.word	0x800af85c

8002657c <sys_fstat>:
8002657c:	e92d4800 	push	{fp, lr}
80026580:	e28db004 	add	fp, sp, #4
80026584:	e24dd008 	sub	sp, sp, #8
80026588:	e24b3008 	sub	r3, fp, #8
8002658c:	e1a02003 	mov	r2, r3
80026590:	e3a01000 	mov	r1, #0
80026594:	e3a00000 	mov	r0, #0
80026598:	ebffff22 	bl	80026228 <argfd>
8002659c:	e1a03000 	mov	r3, r0
800265a0:	e3530000 	cmp	r3, #0
800265a4:	ba000007 	blt	800265c8 <sys_fstat+0x4c>
800265a8:	e24b300c 	sub	r3, fp, #12
800265ac:	e3a02014 	mov	r2, #20
800265b0:	e1a01003 	mov	r1, r3
800265b4:	e3a00001 	mov	r0, #1
800265b8:	ebfffe9e 	bl	80026038 <argptr>
800265bc:	e1a03000 	mov	r3, r0
800265c0:	e3530000 	cmp	r3, #0
800265c4:	aa000001 	bge	800265d0 <sys_fstat+0x54>
800265c8:	e3e03000 	mvn	r3, #0
800265cc:	ea000005 	b	800265e8 <sys_fstat+0x6c>
800265d0:	e51b3008 	ldr	r3, [fp, #-8]
800265d4:	e51b200c 	ldr	r2, [fp, #-12]
800265d8:	e1a01002 	mov	r1, r2
800265dc:	e1a00003 	mov	r0, r3
800265e0:	ebfff082 	bl	800227f0 <filestat>
800265e4:	e1a03000 	mov	r3, r0
800265e8:	e1a00003 	mov	r0, r3
800265ec:	e24bd004 	sub	sp, fp, #4
800265f0:	e8bd8800 	pop	{fp, pc}

800265f4 <sys_link>:
800265f4:	e92d4800 	push	{fp, lr}
800265f8:	e28db004 	add	fp, sp, #4
800265fc:	e24dd020 	sub	sp, sp, #32
80026600:	e24b3024 	sub	r3, fp, #36	; 0x24
80026604:	e1a01003 	mov	r1, r3
80026608:	e3a00000 	mov	r0, #0
8002660c:	ebfffeb2 	bl	800260dc <argstr>
80026610:	e1a03000 	mov	r3, r0
80026614:	e3530000 	cmp	r3, #0
80026618:	ba000006 	blt	80026638 <sys_link+0x44>
8002661c:	e24b3020 	sub	r3, fp, #32
80026620:	e1a01003 	mov	r1, r3
80026624:	e3a00001 	mov	r0, #1
80026628:	ebfffeab 	bl	800260dc <argstr>
8002662c:	e1a03000 	mov	r3, r0
80026630:	e3530000 	cmp	r3, #0
80026634:	aa000001 	bge	80026640 <sys_link+0x4c>
80026638:	e3e03000 	mvn	r3, #0
8002663c:	ea000055 	b	80026798 <sys_link+0x1a4>
80026640:	e51b3024 	ldr	r3, [fp, #-36]	; 0xffffffdc
80026644:	e1a00003 	mov	r0, r3
80026648:	ebfff6d0 	bl	80024190 <namei>
8002664c:	e50b0008 	str	r0, [fp, #-8]
80026650:	e51b3008 	ldr	r3, [fp, #-8]
80026654:	e3530000 	cmp	r3, #0
80026658:	1a000001 	bne	80026664 <sys_link+0x70>
8002665c:	e3e03000 	mvn	r3, #0
80026660:	ea00004c 	b	80026798 <sys_link+0x1a4>
80026664:	ebfff7a2 	bl	800244f4 <begin_trans>
80026668:	e51b0008 	ldr	r0, [fp, #-8]
8002666c:	ebfff2f4 	bl	80023244 <ilock>
80026670:	e51b3008 	ldr	r3, [fp, #-8]
80026674:	e1d331f0 	ldrsh	r3, [r3, #16]
80026678:	e3530001 	cmp	r3, #1
8002667c:	1a000004 	bne	80026694 <sys_link+0xa0>
80026680:	e51b0008 	ldr	r0, [fp, #-8]
80026684:	ebfff3af 	bl	80023548 <iunlockput>
80026688:	ebfff7ad 	bl	80024544 <commit_trans>
8002668c:	e3e03000 	mvn	r3, #0
80026690:	ea000040 	b	80026798 <sys_link+0x1a4>
80026694:	e51b3008 	ldr	r3, [fp, #-8]
80026698:	e1d331f6 	ldrsh	r3, [r3, #22]
8002669c:	e6ff3073 	uxth	r3, r3
800266a0:	e2833001 	add	r3, r3, #1
800266a4:	e6ff3073 	uxth	r3, r3
800266a8:	e6bf2073 	sxth	r2, r3
800266ac:	e51b3008 	ldr	r3, [fp, #-8]
800266b0:	e1c321b6 	strh	r2, [r3, #22]
800266b4:	e51b0008 	ldr	r0, [fp, #-8]
800266b8:	ebfff247 	bl	80022fdc <iupdate>
800266bc:	e51b0008 	ldr	r0, [fp, #-8]
800266c0:	ebfff343 	bl	800233d4 <iunlock>
800266c4:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
800266c8:	e24b201c 	sub	r2, fp, #28
800266cc:	e1a01002 	mov	r1, r2
800266d0:	e1a00003 	mov	r0, r3
800266d4:	ebfff6ba 	bl	800241c4 <nameiparent>
800266d8:	e50b000c 	str	r0, [fp, #-12]
800266dc:	e51b300c 	ldr	r3, [fp, #-12]
800266e0:	e3530000 	cmp	r3, #0
800266e4:	0a00001a 	beq	80026754 <sys_link+0x160>
800266e8:	e51b000c 	ldr	r0, [fp, #-12]
800266ec:	ebfff2d4 	bl	80023244 <ilock>
800266f0:	e51b300c 	ldr	r3, [fp, #-12]
800266f4:	e5932000 	ldr	r2, [r3]
800266f8:	e51b3008 	ldr	r3, [fp, #-8]
800266fc:	e5933000 	ldr	r3, [r3]
80026700:	e1520003 	cmp	r2, r3
80026704:	1a000008 	bne	8002672c <sys_link+0x138>
80026708:	e51b3008 	ldr	r3, [fp, #-8]
8002670c:	e5932004 	ldr	r2, [r3, #4]
80026710:	e24b301c 	sub	r3, fp, #28
80026714:	e1a01003 	mov	r1, r3
80026718:	e51b000c 	ldr	r0, [fp, #-12]
8002671c:	ebfff5c5 	bl	80023e38 <dirlink>
80026720:	e1a03000 	mov	r3, r0
80026724:	e3530000 	cmp	r3, #0
80026728:	aa000002 	bge	80026738 <sys_link+0x144>
8002672c:	e51b000c 	ldr	r0, [fp, #-12]
80026730:	ebfff384 	bl	80023548 <iunlockput>
80026734:	ea000007 	b	80026758 <sys_link+0x164>
80026738:	e51b000c 	ldr	r0, [fp, #-12]
8002673c:	ebfff381 	bl	80023548 <iunlockput>
80026740:	e51b0008 	ldr	r0, [fp, #-8]
80026744:	ebfff344 	bl	8002345c <iput>
80026748:	ebfff77d 	bl	80024544 <commit_trans>
8002674c:	e3a03000 	mov	r3, #0
80026750:	ea000010 	b	80026798 <sys_link+0x1a4>
80026754:	e1a00000 	nop			; (mov r0, r0)
80026758:	e51b0008 	ldr	r0, [fp, #-8]
8002675c:	ebfff2b8 	bl	80023244 <ilock>
80026760:	e51b3008 	ldr	r3, [fp, #-8]
80026764:	e1d331f6 	ldrsh	r3, [r3, #22]
80026768:	e6ff3073 	uxth	r3, r3
8002676c:	e2433001 	sub	r3, r3, #1
80026770:	e6ff3073 	uxth	r3, r3
80026774:	e6bf2073 	sxth	r2, r3
80026778:	e51b3008 	ldr	r3, [fp, #-8]
8002677c:	e1c321b6 	strh	r2, [r3, #22]
80026780:	e51b0008 	ldr	r0, [fp, #-8]
80026784:	ebfff214 	bl	80022fdc <iupdate>
80026788:	e51b0008 	ldr	r0, [fp, #-8]
8002678c:	ebfff36d 	bl	80023548 <iunlockput>
80026790:	ebfff76b 	bl	80024544 <commit_trans>
80026794:	e3e03000 	mvn	r3, #0
80026798:	e1a00003 	mov	r0, r3
8002679c:	e24bd004 	sub	sp, fp, #4
800267a0:	e8bd8800 	pop	{fp, pc}

800267a4 <isdirempty>:
800267a4:	e92d4800 	push	{fp, lr}
800267a8:	e28db004 	add	fp, sp, #4
800267ac:	e24dd020 	sub	sp, sp, #32
800267b0:	e50b0020 	str	r0, [fp, #-32]	; 0xffffffe0
800267b4:	e3a03020 	mov	r3, #32
800267b8:	e50b3008 	str	r3, [fp, #-8]
800267bc:	ea000011 	b	80026808 <isdirempty+0x64>
800267c0:	e51b2008 	ldr	r2, [fp, #-8]
800267c4:	e24b1018 	sub	r1, fp, #24
800267c8:	e3a03010 	mov	r3, #16
800267cc:	e51b0020 	ldr	r0, [fp, #-32]	; 0xffffffe0
800267d0:	ebfff447 	bl	800238f4 <readi>
800267d4:	e1a03000 	mov	r3, r0
800267d8:	e3530010 	cmp	r3, #16
800267dc:	0a000001 	beq	800267e8 <isdirempty+0x44>
800267e0:	e59f0044 	ldr	r0, [pc, #68]	; 8002682c <isdirempty+0x88>
800267e4:	ebffecc8 	bl	80021b0c <panic>
800267e8:	e15b31b8 	ldrh	r3, [fp, #-24]	; 0xffffffe8
800267ec:	e3530000 	cmp	r3, #0
800267f0:	0a000001 	beq	800267fc <isdirempty+0x58>
800267f4:	e3a03000 	mov	r3, #0
800267f8:	ea000008 	b	80026820 <isdirempty+0x7c>
800267fc:	e51b3008 	ldr	r3, [fp, #-8]
80026800:	e2833010 	add	r3, r3, #16
80026804:	e50b3008 	str	r3, [fp, #-8]
80026808:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
8002680c:	e5932018 	ldr	r2, [r3, #24]
80026810:	e51b3008 	ldr	r3, [fp, #-8]
80026814:	e1520003 	cmp	r2, r3
80026818:	8affffe8 	bhi	800267c0 <isdirempty+0x1c>
8002681c:	e3a03001 	mov	r3, #1
80026820:	e1a00003 	mov	r0, r3
80026824:	e24bd004 	sub	sp, fp, #4
80026828:	e8bd8800 	pop	{fp, pc}
8002682c:	800294f8 	.word	0x800294f8

80026830 <sys_unlink>:
80026830:	e92d4800 	push	{fp, lr}
80026834:	e28db004 	add	fp, sp, #4
80026838:	e24dd030 	sub	sp, sp, #48	; 0x30
8002683c:	e24b3030 	sub	r3, fp, #48	; 0x30
80026840:	e1a01003 	mov	r1, r3
80026844:	e3a00000 	mov	r0, #0
80026848:	ebfffe23 	bl	800260dc <argstr>
8002684c:	e1a03000 	mov	r3, r0
80026850:	e3530000 	cmp	r3, #0
80026854:	aa000001 	bge	80026860 <sys_unlink+0x30>
80026858:	e3e03000 	mvn	r3, #0
8002685c:	ea00006d 	b	80026a18 <sys_unlink+0x1e8>
80026860:	e51b3030 	ldr	r3, [fp, #-48]	; 0xffffffd0
80026864:	e24b202c 	sub	r2, fp, #44	; 0x2c
80026868:	e1a01002 	mov	r1, r2
8002686c:	e1a00003 	mov	r0, r3
80026870:	ebfff653 	bl	800241c4 <nameiparent>
80026874:	e50b0008 	str	r0, [fp, #-8]
80026878:	e51b3008 	ldr	r3, [fp, #-8]
8002687c:	e3530000 	cmp	r3, #0
80026880:	1a000001 	bne	8002688c <sys_unlink+0x5c>
80026884:	e3e03000 	mvn	r3, #0
80026888:	ea000062 	b	80026a18 <sys_unlink+0x1e8>
8002688c:	ebfff718 	bl	800244f4 <begin_trans>
80026890:	e51b0008 	ldr	r0, [fp, #-8]
80026894:	ebfff26a 	bl	80023244 <ilock>
80026898:	e24b302c 	sub	r3, fp, #44	; 0x2c
8002689c:	e59f1180 	ldr	r1, [pc, #384]	; 80026a24 <sys_unlink+0x1f4>
800268a0:	e1a00003 	mov	r0, r3
800268a4:	ebfff514 	bl	80023cfc <namecmp>
800268a8:	e1a03000 	mov	r3, r0
800268ac:	e3530000 	cmp	r3, #0
800268b0:	0a000051 	beq	800269fc <sys_unlink+0x1cc>
800268b4:	e24b302c 	sub	r3, fp, #44	; 0x2c
800268b8:	e59f1168 	ldr	r1, [pc, #360]	; 80026a28 <sys_unlink+0x1f8>
800268bc:	e1a00003 	mov	r0, r3
800268c0:	ebfff50d 	bl	80023cfc <namecmp>
800268c4:	e1a03000 	mov	r3, r0
800268c8:	e3530000 	cmp	r3, #0
800268cc:	0a00004a 	beq	800269fc <sys_unlink+0x1cc>
800268d0:	e24b2034 	sub	r2, fp, #52	; 0x34
800268d4:	e24b302c 	sub	r3, fp, #44	; 0x2c
800268d8:	e1a01003 	mov	r1, r3
800268dc:	e51b0008 	ldr	r0, [fp, #-8]
800268e0:	ebfff512 	bl	80023d30 <dirlookup>
800268e4:	e50b000c 	str	r0, [fp, #-12]
800268e8:	e51b300c 	ldr	r3, [fp, #-12]
800268ec:	e3530000 	cmp	r3, #0
800268f0:	0a000043 	beq	80026a04 <sys_unlink+0x1d4>
800268f4:	e51b000c 	ldr	r0, [fp, #-12]
800268f8:	ebfff251 	bl	80023244 <ilock>
800268fc:	e51b300c 	ldr	r3, [fp, #-12]
80026900:	e1d331f6 	ldrsh	r3, [r3, #22]
80026904:	e3530000 	cmp	r3, #0
80026908:	ca000001 	bgt	80026914 <sys_unlink+0xe4>
8002690c:	e59f0118 	ldr	r0, [pc, #280]	; 80026a2c <sys_unlink+0x1fc>
80026910:	ebffec7d 	bl	80021b0c <panic>
80026914:	e51b300c 	ldr	r3, [fp, #-12]
80026918:	e1d331f0 	ldrsh	r3, [r3, #16]
8002691c:	e3530001 	cmp	r3, #1
80026920:	1a000007 	bne	80026944 <sys_unlink+0x114>
80026924:	e51b000c 	ldr	r0, [fp, #-12]
80026928:	ebffff9d 	bl	800267a4 <isdirempty>
8002692c:	e1a03000 	mov	r3, r0
80026930:	e3530000 	cmp	r3, #0
80026934:	1a000002 	bne	80026944 <sys_unlink+0x114>
80026938:	e51b000c 	ldr	r0, [fp, #-12]
8002693c:	ebfff301 	bl	80023548 <iunlockput>
80026940:	ea000030 	b	80026a08 <sys_unlink+0x1d8>
80026944:	e24b301c 	sub	r3, fp, #28
80026948:	e3a02010 	mov	r2, #16
8002694c:	e3a01000 	mov	r1, #0
80026950:	e1a00003 	mov	r0, r3
80026954:	ebffe5a9 	bl	80020000 <memset>
80026958:	e51b2034 	ldr	r2, [fp, #-52]	; 0xffffffcc
8002695c:	e24b101c 	sub	r1, fp, #28
80026960:	e3a03010 	mov	r3, #16
80026964:	e51b0008 	ldr	r0, [fp, #-8]
80026968:	ebfff45c 	bl	80023ae0 <writei>
8002696c:	e1a03000 	mov	r3, r0
80026970:	e3530010 	cmp	r3, #16
80026974:	0a000001 	beq	80026980 <sys_unlink+0x150>
80026978:	e59f00b0 	ldr	r0, [pc, #176]	; 80026a30 <sys_unlink+0x200>
8002697c:	ebffec62 	bl	80021b0c <panic>
80026980:	e51b300c 	ldr	r3, [fp, #-12]
80026984:	e1d331f0 	ldrsh	r3, [r3, #16]
80026988:	e3530001 	cmp	r3, #1
8002698c:	1a000009 	bne	800269b8 <sys_unlink+0x188>
80026990:	e51b3008 	ldr	r3, [fp, #-8]
80026994:	e1d331f6 	ldrsh	r3, [r3, #22]
80026998:	e6ff3073 	uxth	r3, r3
8002699c:	e2433001 	sub	r3, r3, #1
800269a0:	e6ff3073 	uxth	r3, r3
800269a4:	e6bf2073 	sxth	r2, r3
800269a8:	e51b3008 	ldr	r3, [fp, #-8]
800269ac:	e1c321b6 	strh	r2, [r3, #22]
800269b0:	e51b0008 	ldr	r0, [fp, #-8]
800269b4:	ebfff188 	bl	80022fdc <iupdate>
800269b8:	e51b0008 	ldr	r0, [fp, #-8]
800269bc:	ebfff2e1 	bl	80023548 <iunlockput>
800269c0:	e51b300c 	ldr	r3, [fp, #-12]
800269c4:	e1d331f6 	ldrsh	r3, [r3, #22]
800269c8:	e6ff3073 	uxth	r3, r3
800269cc:	e2433001 	sub	r3, r3, #1
800269d0:	e6ff3073 	uxth	r3, r3
800269d4:	e6bf2073 	sxth	r2, r3
800269d8:	e51b300c 	ldr	r3, [fp, #-12]
800269dc:	e1c321b6 	strh	r2, [r3, #22]
800269e0:	e51b000c 	ldr	r0, [fp, #-12]
800269e4:	ebfff17c 	bl	80022fdc <iupdate>
800269e8:	e51b000c 	ldr	r0, [fp, #-12]
800269ec:	ebfff2d5 	bl	80023548 <iunlockput>
800269f0:	ebfff6d3 	bl	80024544 <commit_trans>
800269f4:	e3a03000 	mov	r3, #0
800269f8:	ea000006 	b	80026a18 <sys_unlink+0x1e8>
800269fc:	e1a00000 	nop			; (mov r0, r0)
80026a00:	ea000000 	b	80026a08 <sys_unlink+0x1d8>
80026a04:	e1a00000 	nop			; (mov r0, r0)
80026a08:	e51b0008 	ldr	r0, [fp, #-8]
80026a0c:	ebfff2cd 	bl	80023548 <iunlockput>
80026a10:	ebfff6cb 	bl	80024544 <commit_trans>
80026a14:	e3e03000 	mvn	r3, #0
80026a18:	e1a00003 	mov	r0, r3
80026a1c:	e24bd004 	sub	sp, fp, #4
80026a20:	e8bd8800 	pop	{fp, pc}
80026a24:	8002950c 	.word	0x8002950c
80026a28:	80029510 	.word	0x80029510
80026a2c:	80029514 	.word	0x80029514
80026a30:	80029528 	.word	0x80029528

80026a34 <create>:
80026a34:	e92d4800 	push	{fp, lr}
80026a38:	e28db004 	add	fp, sp, #4
80026a3c:	e24dd030 	sub	sp, sp, #48	; 0x30
80026a40:	e50b0028 	str	r0, [fp, #-40]	; 0xffffffd8
80026a44:	e1a00001 	mov	r0, r1
80026a48:	e1a01002 	mov	r1, r2
80026a4c:	e1a02003 	mov	r2, r3
80026a50:	e1a03000 	mov	r3, r0
80026a54:	e14b32ba 	strh	r3, [fp, #-42]	; 0xffffffd6
80026a58:	e1a03001 	mov	r3, r1
80026a5c:	e14b32bc 	strh	r3, [fp, #-44]	; 0xffffffd4
80026a60:	e1a03002 	mov	r3, r2
80026a64:	e14b32be 	strh	r3, [fp, #-46]	; 0xffffffd2
80026a68:	e24b3020 	sub	r3, fp, #32
80026a6c:	e1a01003 	mov	r1, r3
80026a70:	e51b0028 	ldr	r0, [fp, #-40]	; 0xffffffd8
80026a74:	ebfff5d2 	bl	800241c4 <nameiparent>
80026a78:	e50b0008 	str	r0, [fp, #-8]
80026a7c:	e51b3008 	ldr	r3, [fp, #-8]
80026a80:	e3530000 	cmp	r3, #0
80026a84:	1a000001 	bne	80026a90 <create+0x5c>
80026a88:	e3a03000 	mov	r3, #0
80026a8c:	ea000063 	b	80026c20 <create+0x1ec>
80026a90:	e51b0008 	ldr	r0, [fp, #-8]
80026a94:	ebfff1ea 	bl	80023244 <ilock>
80026a98:	e24b2010 	sub	r2, fp, #16
80026a9c:	e24b3020 	sub	r3, fp, #32
80026aa0:	e1a01003 	mov	r1, r3
80026aa4:	e51b0008 	ldr	r0, [fp, #-8]
80026aa8:	ebfff4a0 	bl	80023d30 <dirlookup>
80026aac:	e50b000c 	str	r0, [fp, #-12]
80026ab0:	e51b300c 	ldr	r3, [fp, #-12]
80026ab4:	e3530000 	cmp	r3, #0
80026ab8:	0a000010 	beq	80026b00 <create+0xcc>
80026abc:	e51b0008 	ldr	r0, [fp, #-8]
80026ac0:	ebfff2a0 	bl	80023548 <iunlockput>
80026ac4:	e51b000c 	ldr	r0, [fp, #-12]
80026ac8:	ebfff1dd 	bl	80023244 <ilock>
80026acc:	e15b32fa 	ldrsh	r3, [fp, #-42]	; 0xffffffd6
80026ad0:	e3530002 	cmp	r3, #2
80026ad4:	1a000005 	bne	80026af0 <create+0xbc>
80026ad8:	e51b300c 	ldr	r3, [fp, #-12]
80026adc:	e1d331f0 	ldrsh	r3, [r3, #16]
80026ae0:	e3530002 	cmp	r3, #2
80026ae4:	1a000001 	bne	80026af0 <create+0xbc>
80026ae8:	e51b300c 	ldr	r3, [fp, #-12]
80026aec:	ea00004b 	b	80026c20 <create+0x1ec>
80026af0:	e51b000c 	ldr	r0, [fp, #-12]
80026af4:	ebfff293 	bl	80023548 <iunlockput>
80026af8:	e3a03000 	mov	r3, #0
80026afc:	ea000047 	b	80026c20 <create+0x1ec>
80026b00:	e51b3008 	ldr	r3, [fp, #-8]
80026b04:	e5933000 	ldr	r3, [r3]
80026b08:	e15b22fa 	ldrsh	r2, [fp, #-42]	; 0xffffffd6
80026b0c:	e1a01002 	mov	r1, r2
80026b10:	e1a00003 	mov	r0, r3
80026b14:	ebfff0f0 	bl	80022edc <ialloc>
80026b18:	e50b000c 	str	r0, [fp, #-12]
80026b1c:	e51b300c 	ldr	r3, [fp, #-12]
80026b20:	e3530000 	cmp	r3, #0
80026b24:	1a000001 	bne	80026b30 <create+0xfc>
80026b28:	e59f00fc 	ldr	r0, [pc, #252]	; 80026c2c <create+0x1f8>
80026b2c:	ebffebf6 	bl	80021b0c <panic>
80026b30:	e51b000c 	ldr	r0, [fp, #-12]
80026b34:	ebfff1c2 	bl	80023244 <ilock>
80026b38:	e51b300c 	ldr	r3, [fp, #-12]
80026b3c:	e15b22bc 	ldrh	r2, [fp, #-44]	; 0xffffffd4
80026b40:	e1c321b2 	strh	r2, [r3, #18]
80026b44:	e51b300c 	ldr	r3, [fp, #-12]
80026b48:	e15b22be 	ldrh	r2, [fp, #-46]	; 0xffffffd2
80026b4c:	e1c321b4 	strh	r2, [r3, #20]
80026b50:	e51b300c 	ldr	r3, [fp, #-12]
80026b54:	e3a02001 	mov	r2, #1
80026b58:	e1c321b6 	strh	r2, [r3, #22]
80026b5c:	e51b000c 	ldr	r0, [fp, #-12]
80026b60:	ebfff11d 	bl	80022fdc <iupdate>
80026b64:	e15b32fa 	ldrsh	r3, [fp, #-42]	; 0xffffffd6
80026b68:	e3530001 	cmp	r3, #1
80026b6c:	1a00001d 	bne	80026be8 <create+0x1b4>
80026b70:	e51b3008 	ldr	r3, [fp, #-8]
80026b74:	e1d331f6 	ldrsh	r3, [r3, #22]
80026b78:	e6ff3073 	uxth	r3, r3
80026b7c:	e2833001 	add	r3, r3, #1
80026b80:	e6ff3073 	uxth	r3, r3
80026b84:	e6bf2073 	sxth	r2, r3
80026b88:	e51b3008 	ldr	r3, [fp, #-8]
80026b8c:	e1c321b6 	strh	r2, [r3, #22]
80026b90:	e51b0008 	ldr	r0, [fp, #-8]
80026b94:	ebfff110 	bl	80022fdc <iupdate>
80026b98:	e51b300c 	ldr	r3, [fp, #-12]
80026b9c:	e5933004 	ldr	r3, [r3, #4]
80026ba0:	e1a02003 	mov	r2, r3
80026ba4:	e59f1084 	ldr	r1, [pc, #132]	; 80026c30 <create+0x1fc>
80026ba8:	e51b000c 	ldr	r0, [fp, #-12]
80026bac:	ebfff4a1 	bl	80023e38 <dirlink>
80026bb0:	e1a03000 	mov	r3, r0
80026bb4:	e3530000 	cmp	r3, #0
80026bb8:	ba000008 	blt	80026be0 <create+0x1ac>
80026bbc:	e51b3008 	ldr	r3, [fp, #-8]
80026bc0:	e5933004 	ldr	r3, [r3, #4]
80026bc4:	e1a02003 	mov	r2, r3
80026bc8:	e59f1064 	ldr	r1, [pc, #100]	; 80026c34 <create+0x200>
80026bcc:	e51b000c 	ldr	r0, [fp, #-12]
80026bd0:	ebfff498 	bl	80023e38 <dirlink>
80026bd4:	e1a03000 	mov	r3, r0
80026bd8:	e3530000 	cmp	r3, #0
80026bdc:	aa000001 	bge	80026be8 <create+0x1b4>
80026be0:	e59f0050 	ldr	r0, [pc, #80]	; 80026c38 <create+0x204>
80026be4:	ebffebc8 	bl	80021b0c <panic>
80026be8:	e51b300c 	ldr	r3, [fp, #-12]
80026bec:	e5932004 	ldr	r2, [r3, #4]
80026bf0:	e24b3020 	sub	r3, fp, #32
80026bf4:	e1a01003 	mov	r1, r3
80026bf8:	e51b0008 	ldr	r0, [fp, #-8]
80026bfc:	ebfff48d 	bl	80023e38 <dirlink>
80026c00:	e1a03000 	mov	r3, r0
80026c04:	e3530000 	cmp	r3, #0
80026c08:	aa000001 	bge	80026c14 <create+0x1e0>
80026c0c:	e59f0028 	ldr	r0, [pc, #40]	; 80026c3c <create+0x208>
80026c10:	ebffebbd 	bl	80021b0c <panic>
80026c14:	e51b0008 	ldr	r0, [fp, #-8]
80026c18:	ebfff24a 	bl	80023548 <iunlockput>
80026c1c:	e51b300c 	ldr	r3, [fp, #-12]
80026c20:	e1a00003 	mov	r0, r3
80026c24:	e24bd004 	sub	sp, fp, #4
80026c28:	e8bd8800 	pop	{fp, pc}
80026c2c:	80029538 	.word	0x80029538
80026c30:	8002950c 	.word	0x8002950c
80026c34:	80029510 	.word	0x80029510
80026c38:	80029548 	.word	0x80029548
80026c3c:	80029554 	.word	0x80029554

80026c40 <sys_open>:
80026c40:	e92d4800 	push	{fp, lr}
80026c44:	e28db004 	add	fp, sp, #4
80026c48:	e24dd018 	sub	sp, sp, #24
80026c4c:	e24b3014 	sub	r3, fp, #20
80026c50:	e1a01003 	mov	r1, r3
80026c54:	e3a00000 	mov	r0, #0
80026c58:	ebfffd1f 	bl	800260dc <argstr>
80026c5c:	e1a03000 	mov	r3, r0
80026c60:	e3530000 	cmp	r3, #0
80026c64:	ba000006 	blt	80026c84 <sys_open+0x44>
80026c68:	e24b3018 	sub	r3, fp, #24
80026c6c:	e1a01003 	mov	r1, r3
80026c70:	e3a00001 	mov	r0, #1
80026c74:	ebfffcd4 	bl	80025fcc <argint>
80026c78:	e1a03000 	mov	r3, r0
80026c7c:	e3530000 	cmp	r3, #0
80026c80:	aa000001 	bge	80026c8c <sys_open+0x4c>
80026c84:	e3e03000 	mvn	r3, #0
80026c88:	ea00005d 	b	80026e04 <sys_open+0x1c4>
80026c8c:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
80026c90:	e2033c02 	and	r3, r3, #512	; 0x200
80026c94:	e3530000 	cmp	r3, #0
80026c98:	0a00000c 	beq	80026cd0 <sys_open+0x90>
80026c9c:	ebfff614 	bl	800244f4 <begin_trans>
80026ca0:	e51b0014 	ldr	r0, [fp, #-20]	; 0xffffffec
80026ca4:	e3a03000 	mov	r3, #0
80026ca8:	e3a02000 	mov	r2, #0
80026cac:	e3a01002 	mov	r1, #2
80026cb0:	ebffff5f 	bl	80026a34 <create>
80026cb4:	e50b0008 	str	r0, [fp, #-8]
80026cb8:	ebfff621 	bl	80024544 <commit_trans>
80026cbc:	e51b3008 	ldr	r3, [fp, #-8]
80026cc0:	e3530000 	cmp	r3, #0
80026cc4:	1a000017 	bne	80026d28 <sys_open+0xe8>
80026cc8:	e3e03000 	mvn	r3, #0
80026ccc:	ea00004c 	b	80026e04 <sys_open+0x1c4>
80026cd0:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
80026cd4:	e1a00003 	mov	r0, r3
80026cd8:	ebfff52c 	bl	80024190 <namei>
80026cdc:	e50b0008 	str	r0, [fp, #-8]
80026ce0:	e51b3008 	ldr	r3, [fp, #-8]
80026ce4:	e3530000 	cmp	r3, #0
80026ce8:	1a000001 	bne	80026cf4 <sys_open+0xb4>
80026cec:	e3e03000 	mvn	r3, #0
80026cf0:	ea000043 	b	80026e04 <sys_open+0x1c4>
80026cf4:	e51b0008 	ldr	r0, [fp, #-8]
80026cf8:	ebfff151 	bl	80023244 <ilock>
80026cfc:	e51b3008 	ldr	r3, [fp, #-8]
80026d00:	e1d331f0 	ldrsh	r3, [r3, #16]
80026d04:	e3530001 	cmp	r3, #1
80026d08:	1a000006 	bne	80026d28 <sys_open+0xe8>
80026d0c:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
80026d10:	e3530000 	cmp	r3, #0
80026d14:	0a000003 	beq	80026d28 <sys_open+0xe8>
80026d18:	e51b0008 	ldr	r0, [fp, #-8]
80026d1c:	ebfff209 	bl	80023548 <iunlockput>
80026d20:	e3e03000 	mvn	r3, #0
80026d24:	ea000036 	b	80026e04 <sys_open+0x1c4>
80026d28:	ebffee38 	bl	80022610 <filealloc>
80026d2c:	e50b000c 	str	r0, [fp, #-12]
80026d30:	e51b300c 	ldr	r3, [fp, #-12]
80026d34:	e3530000 	cmp	r3, #0
80026d38:	0a000005 	beq	80026d54 <sys_open+0x114>
80026d3c:	e51b000c 	ldr	r0, [fp, #-12]
80026d40:	ebfffd69 	bl	800262ec <fdalloc>
80026d44:	e50b0010 	str	r0, [fp, #-16]
80026d48:	e51b3010 	ldr	r3, [fp, #-16]
80026d4c:	e3530000 	cmp	r3, #0
80026d50:	aa000008 	bge	80026d78 <sys_open+0x138>
80026d54:	e51b300c 	ldr	r3, [fp, #-12]
80026d58:	e3530000 	cmp	r3, #0
80026d5c:	0a000001 	beq	80026d68 <sys_open+0x128>
80026d60:	e51b000c 	ldr	r0, [fp, #-12]
80026d64:	ebffee65 	bl	80022700 <fileclose>
80026d68:	e51b0008 	ldr	r0, [fp, #-8]
80026d6c:	ebfff1f5 	bl	80023548 <iunlockput>
80026d70:	e3e03000 	mvn	r3, #0
80026d74:	ea000022 	b	80026e04 <sys_open+0x1c4>
80026d78:	e51b0008 	ldr	r0, [fp, #-8]
80026d7c:	ebfff194 	bl	800233d4 <iunlock>
80026d80:	e51b300c 	ldr	r3, [fp, #-12]
80026d84:	e3a02002 	mov	r2, #2
80026d88:	e5c32000 	strb	r2, [r3]
80026d8c:	e51b300c 	ldr	r3, [fp, #-12]
80026d90:	e51b2008 	ldr	r2, [fp, #-8]
80026d94:	e5832010 	str	r2, [r3, #16]
80026d98:	e51b300c 	ldr	r3, [fp, #-12]
80026d9c:	e3a02000 	mov	r2, #0
80026da0:	e5832014 	str	r2, [r3, #20]
80026da4:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
80026da8:	e2033001 	and	r3, r3, #1
80026dac:	e3530000 	cmp	r3, #0
80026db0:	03a03001 	moveq	r3, #1
80026db4:	13a03000 	movne	r3, #0
80026db8:	e6ef3073 	uxtb	r3, r3
80026dbc:	e1a02003 	mov	r2, r3
80026dc0:	e51b300c 	ldr	r3, [fp, #-12]
80026dc4:	e5c32008 	strb	r2, [r3, #8]
80026dc8:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
80026dcc:	e2033001 	and	r3, r3, #1
80026dd0:	e3530000 	cmp	r3, #0
80026dd4:	1a000003 	bne	80026de8 <sys_open+0x1a8>
80026dd8:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
80026ddc:	e2033002 	and	r3, r3, #2
80026de0:	e3530000 	cmp	r3, #0
80026de4:	0a000001 	beq	80026df0 <sys_open+0x1b0>
80026de8:	e3a03001 	mov	r3, #1
80026dec:	ea000000 	b	80026df4 <sys_open+0x1b4>
80026df0:	e3a03000 	mov	r3, #0
80026df4:	e6ef2073 	uxtb	r2, r3
80026df8:	e51b300c 	ldr	r3, [fp, #-12]
80026dfc:	e5c32009 	strb	r2, [r3, #9]
80026e00:	e51b3010 	ldr	r3, [fp, #-16]
80026e04:	e1a00003 	mov	r0, r3
80026e08:	e24bd004 	sub	sp, fp, #4
80026e0c:	e8bd8800 	pop	{fp, pc}

80026e10 <sys_mkdir>:
80026e10:	e92d4800 	push	{fp, lr}
80026e14:	e28db004 	add	fp, sp, #4
80026e18:	e24dd008 	sub	sp, sp, #8
80026e1c:	ebfff5b4 	bl	800244f4 <begin_trans>
80026e20:	e24b300c 	sub	r3, fp, #12
80026e24:	e1a01003 	mov	r1, r3
80026e28:	e3a00000 	mov	r0, #0
80026e2c:	ebfffcaa 	bl	800260dc <argstr>
80026e30:	e1a03000 	mov	r3, r0
80026e34:	e3530000 	cmp	r3, #0
80026e38:	ba000008 	blt	80026e60 <sys_mkdir+0x50>
80026e3c:	e51b000c 	ldr	r0, [fp, #-12]
80026e40:	e3a03000 	mov	r3, #0
80026e44:	e3a02000 	mov	r2, #0
80026e48:	e3a01001 	mov	r1, #1
80026e4c:	ebfffef8 	bl	80026a34 <create>
80026e50:	e50b0008 	str	r0, [fp, #-8]
80026e54:	e51b3008 	ldr	r3, [fp, #-8]
80026e58:	e3530000 	cmp	r3, #0
80026e5c:	1a000002 	bne	80026e6c <sys_mkdir+0x5c>
80026e60:	ebfff5b7 	bl	80024544 <commit_trans>
80026e64:	e3e03000 	mvn	r3, #0
80026e68:	ea000003 	b	80026e7c <sys_mkdir+0x6c>
80026e6c:	e51b0008 	ldr	r0, [fp, #-8]
80026e70:	ebfff1b4 	bl	80023548 <iunlockput>
80026e74:	ebfff5b2 	bl	80024544 <commit_trans>
80026e78:	e3a03000 	mov	r3, #0
80026e7c:	e1a00003 	mov	r0, r3
80026e80:	e24bd004 	sub	sp, fp, #4
80026e84:	e8bd8800 	pop	{fp, pc}

80026e88 <sys_mknod>:
80026e88:	e92d4800 	push	{fp, lr}
80026e8c:	e28db004 	add	fp, sp, #4
80026e90:	e24dd018 	sub	sp, sp, #24
80026e94:	ebfff596 	bl	800244f4 <begin_trans>
80026e98:	e24b3010 	sub	r3, fp, #16
80026e9c:	e1a01003 	mov	r1, r3
80026ea0:	e3a00000 	mov	r0, #0
80026ea4:	ebfffc8c 	bl	800260dc <argstr>
80026ea8:	e50b0008 	str	r0, [fp, #-8]
80026eac:	e51b3008 	ldr	r3, [fp, #-8]
80026eb0:	e3530000 	cmp	r3, #0
80026eb4:	ba000018 	blt	80026f1c <sys_mknod+0x94>
80026eb8:	e24b3014 	sub	r3, fp, #20
80026ebc:	e1a01003 	mov	r1, r3
80026ec0:	e3a00001 	mov	r0, #1
80026ec4:	ebfffc40 	bl	80025fcc <argint>
80026ec8:	e1a03000 	mov	r3, r0
80026ecc:	e3530000 	cmp	r3, #0
80026ed0:	ba000011 	blt	80026f1c <sys_mknod+0x94>
80026ed4:	e24b3018 	sub	r3, fp, #24
80026ed8:	e1a01003 	mov	r1, r3
80026edc:	e3a00002 	mov	r0, #2
80026ee0:	ebfffc39 	bl	80025fcc <argint>
80026ee4:	e1a03000 	mov	r3, r0
80026ee8:	e3530000 	cmp	r3, #0
80026eec:	ba00000a 	blt	80026f1c <sys_mknod+0x94>
80026ef0:	e51b0010 	ldr	r0, [fp, #-16]
80026ef4:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
80026ef8:	e6bf2073 	sxth	r2, r3
80026efc:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
80026f00:	e6bf3073 	sxth	r3, r3
80026f04:	e3a01003 	mov	r1, #3
80026f08:	ebfffec9 	bl	80026a34 <create>
80026f0c:	e50b000c 	str	r0, [fp, #-12]
80026f10:	e51b300c 	ldr	r3, [fp, #-12]
80026f14:	e3530000 	cmp	r3, #0
80026f18:	1a000002 	bne	80026f28 <sys_mknod+0xa0>
80026f1c:	ebfff588 	bl	80024544 <commit_trans>
80026f20:	e3e03000 	mvn	r3, #0
80026f24:	ea000003 	b	80026f38 <sys_mknod+0xb0>
80026f28:	e51b000c 	ldr	r0, [fp, #-12]
80026f2c:	ebfff185 	bl	80023548 <iunlockput>
80026f30:	ebfff583 	bl	80024544 <commit_trans>
80026f34:	e3a03000 	mov	r3, #0
80026f38:	e1a00003 	mov	r0, r3
80026f3c:	e24bd004 	sub	sp, fp, #4
80026f40:	e8bd8800 	pop	{fp, pc}

80026f44 <sys_chdir>:
80026f44:	e92d4800 	push	{fp, lr}
80026f48:	e28db004 	add	fp, sp, #4
80026f4c:	e24dd008 	sub	sp, sp, #8
80026f50:	e24b300c 	sub	r3, fp, #12
80026f54:	e1a01003 	mov	r1, r3
80026f58:	e3a00000 	mov	r0, #0
80026f5c:	ebfffc5e 	bl	800260dc <argstr>
80026f60:	e1a03000 	mov	r3, r0
80026f64:	e3530000 	cmp	r3, #0
80026f68:	ba000006 	blt	80026f88 <sys_chdir+0x44>
80026f6c:	e51b300c 	ldr	r3, [fp, #-12]
80026f70:	e1a00003 	mov	r0, r3
80026f74:	ebfff485 	bl	80024190 <namei>
80026f78:	e50b0008 	str	r0, [fp, #-8]
80026f7c:	e51b3008 	ldr	r3, [fp, #-8]
80026f80:	e3530000 	cmp	r3, #0
80026f84:	1a000001 	bne	80026f90 <sys_chdir+0x4c>
80026f88:	e3e03000 	mvn	r3, #0
80026f8c:	ea000015 	b	80026fe8 <sys_chdir+0xa4>
80026f90:	e51b0008 	ldr	r0, [fp, #-8]
80026f94:	ebfff0aa 	bl	80023244 <ilock>
80026f98:	e51b3008 	ldr	r3, [fp, #-8]
80026f9c:	e1d331f0 	ldrsh	r3, [r3, #16]
80026fa0:	e3530001 	cmp	r3, #1
80026fa4:	0a000003 	beq	80026fb8 <sys_chdir+0x74>
80026fa8:	e51b0008 	ldr	r0, [fp, #-8]
80026fac:	ebfff165 	bl	80023548 <iunlockput>
80026fb0:	e3e03000 	mvn	r3, #0
80026fb4:	ea00000b 	b	80026fe8 <sys_chdir+0xa4>
80026fb8:	e51b0008 	ldr	r0, [fp, #-8]
80026fbc:	ebfff104 	bl	800233d4 <iunlock>
80026fc0:	e59f302c 	ldr	r3, [pc, #44]	; 80026ff4 <sys_chdir+0xb0>
80026fc4:	e5933000 	ldr	r3, [r3]
80026fc8:	e5933068 	ldr	r3, [r3, #104]	; 0x68
80026fcc:	e1a00003 	mov	r0, r3
80026fd0:	ebfff121 	bl	8002345c <iput>
80026fd4:	e59f3018 	ldr	r3, [pc, #24]	; 80026ff4 <sys_chdir+0xb0>
80026fd8:	e5933000 	ldr	r3, [r3]
80026fdc:	e51b2008 	ldr	r2, [fp, #-8]
80026fe0:	e5832068 	str	r2, [r3, #104]	; 0x68
80026fe4:	e3a03000 	mov	r3, #0
80026fe8:	e1a00003 	mov	r0, r3
80026fec:	e24bd004 	sub	sp, fp, #4
80026ff0:	e8bd8800 	pop	{fp, pc}
80026ff4:	800af85c 	.word	0x800af85c

80026ff8 <sys_exec>:
80026ff8:	e92d4800 	push	{fp, lr}
80026ffc:	e28db004 	add	fp, sp, #4
80027000:	e24dd090 	sub	sp, sp, #144	; 0x90
80027004:	e24b300c 	sub	r3, fp, #12
80027008:	e1a01003 	mov	r1, r3
8002700c:	e3a00000 	mov	r0, #0
80027010:	ebfffc31 	bl	800260dc <argstr>
80027014:	e1a03000 	mov	r3, r0
80027018:	e3530000 	cmp	r3, #0
8002701c:	ba000006 	blt	8002703c <sys_exec+0x44>
80027020:	e24b3090 	sub	r3, fp, #144	; 0x90
80027024:	e1a01003 	mov	r1, r3
80027028:	e3a00001 	mov	r0, #1
8002702c:	ebfffbe6 	bl	80025fcc <argint>
80027030:	e1a03000 	mov	r3, r0
80027034:	e3530000 	cmp	r3, #0
80027038:	aa000001 	bge	80027044 <sys_exec+0x4c>
8002703c:	e3e03000 	mvn	r3, #0
80027040:	ea00003a 	b	80027130 <sys_exec+0x138>
80027044:	e24b308c 	sub	r3, fp, #140	; 0x8c
80027048:	e3a02080 	mov	r2, #128	; 0x80
8002704c:	e3a01000 	mov	r1, #0
80027050:	e1a00003 	mov	r0, r3
80027054:	ebffe3e9 	bl	80020000 <memset>
80027058:	e3a03000 	mov	r3, #0
8002705c:	e50b3008 	str	r3, [fp, #-8]
80027060:	e51b3008 	ldr	r3, [fp, #-8]
80027064:	e353001f 	cmp	r3, #31
80027068:	9a000001 	bls	80027074 <sys_exec+0x7c>
8002706c:	e3e03000 	mvn	r3, #0
80027070:	ea00002e 	b	80027130 <sys_exec+0x138>
80027074:	e51b3008 	ldr	r3, [fp, #-8]
80027078:	e1a03103 	lsl	r3, r3, #2
8002707c:	e1a02003 	mov	r2, r3
80027080:	e51b3090 	ldr	r3, [fp, #-144]	; 0xffffff70
80027084:	e0823003 	add	r3, r2, r3
80027088:	e24b2094 	sub	r2, fp, #148	; 0x94
8002708c:	e1a01002 	mov	r1, r2
80027090:	e1a00003 	mov	r0, r3
80027094:	ebfffb80 	bl	80025e9c <fetchint>
80027098:	e1a03000 	mov	r3, r0
8002709c:	e3530000 	cmp	r3, #0
800270a0:	aa000001 	bge	800270ac <sys_exec+0xb4>
800270a4:	e3e03000 	mvn	r3, #0
800270a8:	ea000020 	b	80027130 <sys_exec+0x138>
800270ac:	e51b3094 	ldr	r3, [fp, #-148]	; 0xffffff6c
800270b0:	e3530000 	cmp	r3, #0
800270b4:	1a00000d 	bne	800270f0 <sys_exec+0xf8>
800270b8:	e51b3008 	ldr	r3, [fp, #-8]
800270bc:	e1a03103 	lsl	r3, r3, #2
800270c0:	e2433004 	sub	r3, r3, #4
800270c4:	e083300b 	add	r3, r3, fp
800270c8:	e3a02000 	mov	r2, #0
800270cc:	e5032088 	str	r2, [r3, #-136]	; 0xffffff78
800270d0:	e1a00000 	nop			; (mov r0, r0)
800270d4:	e51b300c 	ldr	r3, [fp, #-12]
800270d8:	e24b208c 	sub	r2, fp, #140	; 0x8c
800270dc:	e1a01002 	mov	r1, r2
800270e0:	e1a00003 	mov	r0, r3
800270e4:	ebffec0d 	bl	80022120 <exec>
800270e8:	e1a03000 	mov	r3, r0
800270ec:	ea00000f 	b	80027130 <sys_exec+0x138>
800270f0:	e51b0094 	ldr	r0, [fp, #-148]	; 0xffffff6c
800270f4:	e24b208c 	sub	r2, fp, #140	; 0x8c
800270f8:	e51b3008 	ldr	r3, [fp, #-8]
800270fc:	e1a03103 	lsl	r3, r3, #2
80027100:	e0823003 	add	r3, r2, r3
80027104:	e1a01003 	mov	r1, r3
80027108:	ebfffb81 	bl	80025f14 <fetchstr>
8002710c:	e1a03000 	mov	r3, r0
80027110:	e3530000 	cmp	r3, #0
80027114:	aa000001 	bge	80027120 <sys_exec+0x128>
80027118:	e3e03000 	mvn	r3, #0
8002711c:	ea000003 	b	80027130 <sys_exec+0x138>
80027120:	e51b3008 	ldr	r3, [fp, #-8]
80027124:	e2833001 	add	r3, r3, #1
80027128:	e50b3008 	str	r3, [fp, #-8]
8002712c:	eaffffcb 	b	80027060 <sys_exec+0x68>
80027130:	e1a00003 	mov	r0, r3
80027134:	e24bd004 	sub	sp, fp, #4
80027138:	e8bd8800 	pop	{fp, pc}

8002713c <sys_pipe>:
8002713c:	e92d4800 	push	{fp, lr}
80027140:	e28db004 	add	fp, sp, #4
80027144:	e24dd018 	sub	sp, sp, #24
80027148:	e24b3010 	sub	r3, fp, #16
8002714c:	e3a02008 	mov	r2, #8
80027150:	e1a01003 	mov	r1, r3
80027154:	e3a00000 	mov	r0, #0
80027158:	ebfffbb6 	bl	80026038 <argptr>
8002715c:	e1a03000 	mov	r3, r0
80027160:	e3530000 	cmp	r3, #0
80027164:	aa000001 	bge	80027170 <sys_pipe+0x34>
80027168:	e3e03000 	mvn	r3, #0
8002716c:	ea000032 	b	8002723c <sys_pipe+0x100>
80027170:	e24b2018 	sub	r2, fp, #24
80027174:	e24b3014 	sub	r3, fp, #20
80027178:	e1a01002 	mov	r1, r2
8002717c:	e1a00003 	mov	r0, r3
80027180:	ebfff602 	bl	80024990 <pipealloc>
80027184:	e1a03000 	mov	r3, r0
80027188:	e3530000 	cmp	r3, #0
8002718c:	aa000001 	bge	80027198 <sys_pipe+0x5c>
80027190:	e3e03000 	mvn	r3, #0
80027194:	ea000028 	b	8002723c <sys_pipe+0x100>
80027198:	e3e03000 	mvn	r3, #0
8002719c:	e50b3008 	str	r3, [fp, #-8]
800271a0:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
800271a4:	e1a00003 	mov	r0, r3
800271a8:	ebfffc4f 	bl	800262ec <fdalloc>
800271ac:	e50b0008 	str	r0, [fp, #-8]
800271b0:	e51b3008 	ldr	r3, [fp, #-8]
800271b4:	e3530000 	cmp	r3, #0
800271b8:	ba000006 	blt	800271d8 <sys_pipe+0x9c>
800271bc:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
800271c0:	e1a00003 	mov	r0, r3
800271c4:	ebfffc48 	bl	800262ec <fdalloc>
800271c8:	e50b000c 	str	r0, [fp, #-12]
800271cc:	e51b300c 	ldr	r3, [fp, #-12]
800271d0:	e3530000 	cmp	r3, #0
800271d4:	aa000010 	bge	8002721c <sys_pipe+0xe0>
800271d8:	e51b3008 	ldr	r3, [fp, #-8]
800271dc:	e3530000 	cmp	r3, #0
800271e0:	ba000005 	blt	800271fc <sys_pipe+0xc0>
800271e4:	e59f305c 	ldr	r3, [pc, #92]	; 80027248 <sys_pipe+0x10c>
800271e8:	e5933000 	ldr	r3, [r3]
800271ec:	e51b2008 	ldr	r2, [fp, #-8]
800271f0:	e282200a 	add	r2, r2, #10
800271f4:	e3a01000 	mov	r1, #0
800271f8:	e7831102 	str	r1, [r3, r2, lsl #2]
800271fc:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
80027200:	e1a00003 	mov	r0, r3
80027204:	ebffed3d 	bl	80022700 <fileclose>
80027208:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
8002720c:	e1a00003 	mov	r0, r3
80027210:	ebffed3a 	bl	80022700 <fileclose>
80027214:	e3e03000 	mvn	r3, #0
80027218:	ea000007 	b	8002723c <sys_pipe+0x100>
8002721c:	e51b3010 	ldr	r3, [fp, #-16]
80027220:	e51b2008 	ldr	r2, [fp, #-8]
80027224:	e5832000 	str	r2, [r3]
80027228:	e51b3010 	ldr	r3, [fp, #-16]
8002722c:	e2833004 	add	r3, r3, #4
80027230:	e51b200c 	ldr	r2, [fp, #-12]
80027234:	e5832000 	str	r2, [r3]
80027238:	e3a03000 	mov	r3, #0
8002723c:	e1a00003 	mov	r0, r3
80027240:	e24bd004 	sub	sp, fp, #4
80027244:	e8bd8800 	pop	{fp, pc}
80027248:	800af85c 	.word	0x800af85c

8002724c <sys_fork>:
8002724c:	e92d4800 	push	{fp, lr}
80027250:	e28db004 	add	fp, sp, #4
80027254:	ebfff80f 	bl	80025298 <fork>
80027258:	e1a03000 	mov	r3, r0
8002725c:	e1a00003 	mov	r0, r3
80027260:	e8bd8800 	pop	{fp, pc}

80027264 <sys_exit>:
80027264:	e92d4800 	push	{fp, lr}
80027268:	e28db004 	add	fp, sp, #4
8002726c:	ebfff87d 	bl	80025468 <exit>
80027270:	e3a03000 	mov	r3, #0
80027274:	e1a00003 	mov	r0, r3
80027278:	e8bd8800 	pop	{fp, pc}

8002727c <sys_wait>:
8002727c:	e92d4800 	push	{fp, lr}
80027280:	e28db004 	add	fp, sp, #4
80027284:	ebfff8d9 	bl	800255f0 <wait>
80027288:	e1a03000 	mov	r3, r0
8002728c:	e1a00003 	mov	r0, r3
80027290:	e8bd8800 	pop	{fp, pc}

80027294 <sys_kill>:
80027294:	e92d4800 	push	{fp, lr}
80027298:	e28db004 	add	fp, sp, #4
8002729c:	e24dd008 	sub	sp, sp, #8
800272a0:	e24b3008 	sub	r3, fp, #8
800272a4:	e1a01003 	mov	r1, r3
800272a8:	e3a00000 	mov	r0, #0
800272ac:	ebfffb46 	bl	80025fcc <argint>
800272b0:	e1a03000 	mov	r3, r0
800272b4:	e3530000 	cmp	r3, #0
800272b8:	aa000001 	bge	800272c4 <sys_kill+0x30>
800272bc:	e3e03000 	mvn	r3, #0
800272c0:	ea000003 	b	800272d4 <sys_kill+0x40>
800272c4:	e51b3008 	ldr	r3, [fp, #-8]
800272c8:	e1a00003 	mov	r0, r3
800272cc:	ebfffa0c 	bl	80025b04 <kill>
800272d0:	e1a03000 	mov	r3, r0
800272d4:	e1a00003 	mov	r0, r3
800272d8:	e24bd004 	sub	sp, fp, #4
800272dc:	e8bd8800 	pop	{fp, pc}

800272e0 <sys_getpid>:
800272e0:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
800272e4:	e28db000 	add	fp, sp, #0
800272e8:	e59f3014 	ldr	r3, [pc, #20]	; 80027304 <sys_getpid+0x24>
800272ec:	e5933000 	ldr	r3, [r3]
800272f0:	e5933010 	ldr	r3, [r3, #16]
800272f4:	e1a00003 	mov	r0, r3
800272f8:	e28bd000 	add	sp, fp, #0
800272fc:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
80027300:	e12fff1e 	bx	lr
80027304:	800af85c 	.word	0x800af85c

80027308 <sys_sbrk>:
80027308:	e92d4800 	push	{fp, lr}
8002730c:	e28db004 	add	fp, sp, #4
80027310:	e24dd008 	sub	sp, sp, #8
80027314:	e24b300c 	sub	r3, fp, #12
80027318:	e1a01003 	mov	r1, r3
8002731c:	e3a00000 	mov	r0, #0
80027320:	ebfffb29 	bl	80025fcc <argint>
80027324:	e1a03000 	mov	r3, r0
80027328:	e3530000 	cmp	r3, #0
8002732c:	aa000001 	bge	80027338 <sys_sbrk+0x30>
80027330:	e3e03000 	mvn	r3, #0
80027334:	ea00000c 	b	8002736c <sys_sbrk+0x64>
80027338:	e59f3038 	ldr	r3, [pc, #56]	; 80027378 <sys_sbrk+0x70>
8002733c:	e5933000 	ldr	r3, [r3]
80027340:	e5933000 	ldr	r3, [r3]
80027344:	e50b3008 	str	r3, [fp, #-8]
80027348:	e51b300c 	ldr	r3, [fp, #-12]
8002734c:	e1a00003 	mov	r0, r3
80027350:	ebfff795 	bl	800251ac <growproc>
80027354:	e1a03000 	mov	r3, r0
80027358:	e3530000 	cmp	r3, #0
8002735c:	aa000001 	bge	80027368 <sys_sbrk+0x60>
80027360:	e3e03000 	mvn	r3, #0
80027364:	ea000000 	b	8002736c <sys_sbrk+0x64>
80027368:	e51b3008 	ldr	r3, [fp, #-8]
8002736c:	e1a00003 	mov	r0, r3
80027370:	e24bd004 	sub	sp, fp, #4
80027374:	e8bd8800 	pop	{fp, pc}
80027378:	800af85c 	.word	0x800af85c

8002737c <sys_sleep>:
8002737c:	e92d4800 	push	{fp, lr}
80027380:	e28db004 	add	fp, sp, #4
80027384:	e24dd008 	sub	sp, sp, #8
80027388:	e24b300c 	sub	r3, fp, #12
8002738c:	e1a01003 	mov	r1, r3
80027390:	e3a00000 	mov	r0, #0
80027394:	ebfffb0c 	bl	80025fcc <argint>
80027398:	e1a03000 	mov	r3, r0
8002739c:	e3530000 	cmp	r3, #0
800273a0:	aa000001 	bge	800273ac <sys_sleep+0x30>
800273a4:	e3e03000 	mvn	r3, #0
800273a8:	ea00001b 	b	8002741c <sys_sleep+0xa0>
800273ac:	e59f0074 	ldr	r0, [pc, #116]	; 80027428 <sys_sleep+0xac>
800273b0:	ebfffa94 	bl	80025e08 <acquire>
800273b4:	e59f3070 	ldr	r3, [pc, #112]	; 8002742c <sys_sleep+0xb0>
800273b8:	e5933000 	ldr	r3, [r3]
800273bc:	e50b3008 	str	r3, [fp, #-8]
800273c0:	ea00000b 	b	800273f4 <sys_sleep+0x78>
800273c4:	e59f3064 	ldr	r3, [pc, #100]	; 80027430 <sys_sleep+0xb4>
800273c8:	e5933000 	ldr	r3, [r3]
800273cc:	e5933024 	ldr	r3, [r3, #36]	; 0x24
800273d0:	e3530000 	cmp	r3, #0
800273d4:	0a000003 	beq	800273e8 <sys_sleep+0x6c>
800273d8:	e59f0048 	ldr	r0, [pc, #72]	; 80027428 <sys_sleep+0xac>
800273dc:	ebfffa94 	bl	80025e34 <release>
800273e0:	e3e03000 	mvn	r3, #0
800273e4:	ea00000c 	b	8002741c <sys_sleep+0xa0>
800273e8:	e59f1038 	ldr	r1, [pc, #56]	; 80027428 <sys_sleep+0xac>
800273ec:	e59f0038 	ldr	r0, [pc, #56]	; 8002742c <sys_sleep+0xb0>
800273f0:	ebfff960 	bl	80025978 <sleep>
800273f4:	e59f3030 	ldr	r3, [pc, #48]	; 8002742c <sys_sleep+0xb0>
800273f8:	e5932000 	ldr	r2, [r3]
800273fc:	e51b3008 	ldr	r3, [fp, #-8]
80027400:	e0423003 	sub	r3, r2, r3
80027404:	e51b200c 	ldr	r2, [fp, #-12]
80027408:	e1530002 	cmp	r3, r2
8002740c:	3affffec 	bcc	800273c4 <sys_sleep+0x48>
80027410:	e59f0010 	ldr	r0, [pc, #16]	; 80027428 <sys_sleep+0xac>
80027414:	ebfffa86 	bl	80025e34 <release>
80027418:	e3a03000 	mov	r3, #0
8002741c:	e1a00003 	mov	r0, r3
80027420:	e24bd004 	sub	sp, fp, #4
80027424:	e8bd8800 	pop	{fp, pc}
80027428:	800af920 	.word	0x800af920
8002742c:	800af954 	.word	0x800af954
80027430:	800af85c 	.word	0x800af85c

80027434 <sys_uptime>:
80027434:	e92d4800 	push	{fp, lr}
80027438:	e28db004 	add	fp, sp, #4
8002743c:	e24dd008 	sub	sp, sp, #8
80027440:	e59f0024 	ldr	r0, [pc, #36]	; 8002746c <sys_uptime+0x38>
80027444:	ebfffa6f 	bl	80025e08 <acquire>
80027448:	e59f3020 	ldr	r3, [pc, #32]	; 80027470 <sys_uptime+0x3c>
8002744c:	e5933000 	ldr	r3, [r3]
80027450:	e50b3008 	str	r3, [fp, #-8]
80027454:	e59f0010 	ldr	r0, [pc, #16]	; 8002746c <sys_uptime+0x38>
80027458:	ebfffa75 	bl	80025e34 <release>
8002745c:	e51b3008 	ldr	r3, [fp, #-8]
80027460:	e1a00003 	mov	r0, r3
80027464:	e24bd004 	sub	sp, fp, #4
80027468:	e8bd8800 	pop	{fp, pc}
8002746c:	800af920 	.word	0x800af920
80027470:	800af954 	.word	0x800af954

80027474 <sys_disproc>:
80027474:	e92d4800 	push	{fp, lr}
80027478:	e28db004 	add	fp, sp, #4
8002747c:	ebfffa05 	bl	80025c98 <disproc>
80027480:	e3a03000 	mov	r3, #0
80027484:	e1a00003 	mov	r0, r3
80027488:	e8bd8800 	pop	{fp, pc}

8002748c <trap_swi>:
8002748c:	e92d5fff 	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, sl, fp, ip, lr}
80027490:	e14f2000 	mrs	r2, SPSR
80027494:	e92d0004 	stmfd	sp!, {r2}
80027498:	e92d4000 	stmfd	sp!, {lr}
8002749c:	e94d6000 	stmdb	sp, {sp, lr}^
800274a0:	e24dd008 	sub	sp, sp, #8
800274a4:	e1a0000d 	mov	r0, sp
800274a8:	eb000054 	bl	80027600 <swi_handler>

800274ac <trapret>:
800274ac:	e8dd6000 	ldm	sp, {sp, lr}^
800274b0:	e28dd008 	add	sp, sp, #8
800274b4:	e8bd4000 	ldmfd	sp!, {lr}
800274b8:	e8bd0004 	ldmfd	sp!, {r2}
800274bc:	e16ff002 	msr	SPSR_fsxc, r2
800274c0:	e8fd9fff 	ldm	sp!, {r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, sl, fp, ip, pc}^

800274c4 <trap_irq>:
800274c4:	e24ee004 	sub	lr, lr, #4
800274c8:	e92d4007 	push	{r0, r1, r2, lr}
800274cc:	e14f1000 	mrs	r1, SPSR
800274d0:	e1a0000d 	mov	r0, sp
800274d4:	e28dd010 	add	sp, sp, #16
800274d8:	e10f2000 	mrs	r2, CPSR
800274dc:	e3c2201f 	bic	r2, r2, #31
800274e0:	e3822013 	orr	r2, r2, #19
800274e4:	e12ff002 	msr	CPSR_fsxc, r2
800274e8:	e590200c 	ldr	r2, [r0, #12]
800274ec:	e92d0004 	stmfd	sp!, {r2}
800274f0:	e92d1ff8 	push	{r3, r4, r5, r6, r7, r8, r9, sl, fp, ip}
800274f4:	e8900038 	ldm	r0, {r3, r4, r5}
800274f8:	e92d0038 	push	{r3, r4, r5}
800274fc:	e92d0002 	stmfd	sp!, {r1}
80027500:	e92d4000 	stmfd	sp!, {lr}
80027504:	e94d6000 	stmdb	sp, {sp, lr}^
80027508:	e24dd008 	sub	sp, sp, #8
8002750c:	e1a0000d 	mov	r0, sp
80027510:	eb000047 	bl	80027634 <irq_handler>
80027514:	eaffffe4 	b	800274ac <trapret>

80027518 <trap_reset>:
80027518:	e3a0e000 	mov	lr, #0
8002751c:	e92d5fff 	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, sl, fp, ip, lr}
80027520:	e14f2000 	mrs	r2, SPSR
80027524:	e92d0004 	stmfd	sp!, {r2}
80027528:	e92d4000 	stmfd	sp!, {lr}
8002752c:	e94d6000 	stmdb	sp, {sp, lr}^
80027530:	e24dd008 	sub	sp, sp, #8
80027534:	e1a0000d 	mov	r0, sp
80027538:	eb00004f 	bl	8002767c <reset_handler>
8002753c:	eafffffe 	b	8002753c <trap_reset+0x24>

80027540 <trap_und>:
80027540:	e92d5fff 	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, sl, fp, ip, lr}
80027544:	e14f2000 	mrs	r2, SPSR
80027548:	e92d0004 	stmfd	sp!, {r2}
8002754c:	e92d4000 	stmfd	sp!, {lr}
80027550:	e94d6000 	stmdb	sp, {sp, lr}^
80027554:	e24dd008 	sub	sp, sp, #8
80027558:	e1a0000d 	mov	r0, sp
8002755c:	eb000054 	bl	800276b4 <und_handler>
80027560:	eafffffe 	b	80027560 <trap_und+0x20>

80027564 <trap_iabort>:
80027564:	e24ee004 	sub	lr, lr, #4
80027568:	e92d5fff 	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, sl, fp, ip, lr}
8002756c:	e14f2000 	mrs	r2, SPSR
80027570:	e92d0004 	stmfd	sp!, {r2}
80027574:	e92d4000 	stmfd	sp!, {lr}
80027578:	e94d6000 	stmdb	sp, {sp, lr}^
8002757c:	e24dd008 	sub	sp, sp, #8
80027580:	e1a0000d 	mov	r0, sp
80027584:	eb00006d 	bl	80027740 <iabort_handler>
80027588:	eafffffe 	b	80027588 <trap_iabort+0x24>

8002758c <trap_dabort>:
8002758c:	e24ee008 	sub	lr, lr, #8
80027590:	e92d5fff 	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, sl, fp, ip, lr}
80027594:	e14f2000 	mrs	r2, SPSR
80027598:	e92d0004 	stmfd	sp!, {r2}
8002759c:	e92d4000 	stmfd	sp!, {lr}
800275a0:	e94d6000 	stmdb	sp, {sp, lr}^
800275a4:	e24dd008 	sub	sp, sp, #8
800275a8:	e1a0000d 	mov	r0, sp
800275ac:	eb00004e 	bl	800276ec <dabort_handler>
800275b0:	eafffffe 	b	800275b0 <trap_dabort+0x24>

800275b4 <trap_na>:
800275b4:	e92d5fff 	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, sl, fp, ip, lr}
800275b8:	e14f2000 	mrs	r2, SPSR
800275bc:	e92d0004 	stmfd	sp!, {r2}
800275c0:	e92d4000 	stmfd	sp!, {lr}
800275c4:	e94d6000 	stmdb	sp, {sp, lr}^
800275c8:	e24dd008 	sub	sp, sp, #8
800275cc:	e1a0000d 	mov	r0, sp
800275d0:	eb00006d 	bl	8002778c <na_handler>
800275d4:	eafffffe 	b	800275d4 <trap_na+0x20>

800275d8 <trap_fiq>:
800275d8:	e24ee004 	sub	lr, lr, #4
800275dc:	e92d5fff 	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, sl, fp, ip, lr}
800275e0:	e14f2000 	mrs	r2, SPSR
800275e4:	e92d0004 	stmfd	sp!, {r2}
800275e8:	e92d4000 	stmfd	sp!, {lr}
800275ec:	e94d6000 	stmdb	sp, {sp, lr}^
800275f0:	e24dd008 	sub	sp, sp, #8
800275f4:	e1a0000d 	mov	r0, sp
800275f8:	eb000071 	bl	800277c4 <fiq_handler>
800275fc:	eafffffe 	b	800275fc <trap_fiq+0x24>

80027600 <swi_handler>:
80027600:	e92d4800 	push	{fp, lr}
80027604:	e28db004 	add	fp, sp, #4
80027608:	e24dd008 	sub	sp, sp, #8
8002760c:	e50b0008 	str	r0, [fp, #-8]
80027610:	e59f3018 	ldr	r3, [pc, #24]	; 80027630 <swi_handler+0x30>
80027614:	e5933000 	ldr	r3, [r3]
80027618:	e51b2008 	ldr	r2, [fp, #-8]
8002761c:	e5832018 	str	r2, [r3, #24]
80027620:	ebfffac3 	bl	80026134 <syscall>
80027624:	e1a00000 	nop			; (mov r0, r0)
80027628:	e24bd004 	sub	sp, fp, #4
8002762c:	e8bd8800 	pop	{fp, pc}
80027630:	800af85c 	.word	0x800af85c

80027634 <irq_handler>:
80027634:	e92d4800 	push	{fp, lr}
80027638:	e28db004 	add	fp, sp, #4
8002763c:	e24dd008 	sub	sp, sp, #8
80027640:	e50b0008 	str	r0, [fp, #-8]
80027644:	e59f302c 	ldr	r3, [pc, #44]	; 80027678 <irq_handler+0x44>
80027648:	e5933000 	ldr	r3, [r3]
8002764c:	e3530000 	cmp	r3, #0
80027650:	0a000003 	beq	80027664 <irq_handler+0x30>
80027654:	e59f301c 	ldr	r3, [pc, #28]	; 80027678 <irq_handler+0x44>
80027658:	e5933000 	ldr	r3, [r3]
8002765c:	e51b2008 	ldr	r2, [fp, #-8]
80027660:	e5832018 	str	r2, [r3, #24]
80027664:	e51b0008 	ldr	r0, [fp, #-8]
80027668:	eb0004da 	bl	800289d8 <pic_dispatch>
8002766c:	e1a00000 	nop			; (mov r0, r0)
80027670:	e24bd004 	sub	sp, fp, #4
80027674:	e8bd8800 	pop	{fp, pc}
80027678:	800af85c 	.word	0x800af85c

8002767c <reset_handler>:
8002767c:	e92d4800 	push	{fp, lr}
80027680:	e28db004 	add	fp, sp, #4
80027684:	e24dd008 	sub	sp, sp, #8
80027688:	e50b0008 	str	r0, [fp, #-8]
8002768c:	ebffe3a9 	bl	80020538 <cli>
80027690:	e51b3008 	ldr	r3, [fp, #-8]
80027694:	e5933044 	ldr	r3, [r3, #68]	; 0x44
80027698:	e1a01003 	mov	r1, r3
8002769c:	e59f000c 	ldr	r0, [pc, #12]	; 800276b0 <reset_handler+0x34>
800276a0:	ebffe87c 	bl	80021898 <cprintf>
800276a4:	e1a00000 	nop			; (mov r0, r0)
800276a8:	e24bd004 	sub	sp, fp, #4
800276ac:	e8bd8800 	pop	{fp, pc}
800276b0:	80029564 	.word	0x80029564

800276b4 <und_handler>:
800276b4:	e92d4800 	push	{fp, lr}
800276b8:	e28db004 	add	fp, sp, #4
800276bc:	e24dd008 	sub	sp, sp, #8
800276c0:	e50b0008 	str	r0, [fp, #-8]
800276c4:	ebffe39b 	bl	80020538 <cli>
800276c8:	e51b3008 	ldr	r3, [fp, #-8]
800276cc:	e5933044 	ldr	r3, [r3, #68]	; 0x44
800276d0:	e1a01003 	mov	r1, r3
800276d4:	e59f000c 	ldr	r0, [pc, #12]	; 800276e8 <und_handler+0x34>
800276d8:	ebffe86e 	bl	80021898 <cprintf>
800276dc:	e1a00000 	nop			; (mov r0, r0)
800276e0:	e24bd004 	sub	sp, fp, #4
800276e4:	e8bd8800 	pop	{fp, pc}
800276e8:	80029578 	.word	0x80029578

800276ec <dabort_handler>:
800276ec:	e92d4800 	push	{fp, lr}
800276f0:	e28db004 	add	fp, sp, #4
800276f4:	e24dd010 	sub	sp, sp, #16
800276f8:	e50b0010 	str	r0, [fp, #-16]
800276fc:	ebffe38d 	bl	80020538 <cli>
80027700:	ee153f10 	mrc	15, 0, r3, cr5, cr0, {0}
80027704:	e50b3008 	str	r3, [fp, #-8]
80027708:	ee163f10 	mrc	15, 0, r3, cr6, cr0, {0}
8002770c:	e50b300c 	str	r3, [fp, #-12]
80027710:	e51b3010 	ldr	r3, [fp, #-16]
80027714:	e5931044 	ldr	r1, [r3, #68]	; 0x44
80027718:	e51b3008 	ldr	r3, [fp, #-8]
8002771c:	e51b200c 	ldr	r2, [fp, #-12]
80027720:	e59f0014 	ldr	r0, [pc, #20]	; 8002773c <dabort_handler+0x50>
80027724:	ebffe85b 	bl	80021898 <cprintf>
80027728:	e51b0010 	ldr	r0, [fp, #-16]
8002772c:	eb0000b3 	bl	80027a00 <dump_trapframe>
80027730:	e1a00000 	nop			; (mov r0, r0)
80027734:	e24bd004 	sub	sp, fp, #4
80027738:	e8bd8800 	pop	{fp, pc}
8002773c:	80029588 	.word	0x80029588

80027740 <iabort_handler>:
80027740:	e92d4800 	push	{fp, lr}
80027744:	e28db004 	add	fp, sp, #4
80027748:	e24dd010 	sub	sp, sp, #16
8002774c:	e50b0010 	str	r0, [fp, #-16]
80027750:	ee153f10 	mrc	15, 0, r3, cr5, cr0, {0}
80027754:	e50b3008 	str	r3, [fp, #-8]
80027758:	ebffe376 	bl	80020538 <cli>
8002775c:	e51b3010 	ldr	r3, [fp, #-16]
80027760:	e5933044 	ldr	r3, [r3, #68]	; 0x44
80027764:	e51b2008 	ldr	r2, [fp, #-8]
80027768:	e1a01003 	mov	r1, r3
8002776c:	e59f0014 	ldr	r0, [pc, #20]	; 80027788 <iabort_handler+0x48>
80027770:	ebffe848 	bl	80021898 <cprintf>
80027774:	e51b0010 	ldr	r0, [fp, #-16]
80027778:	eb0000a0 	bl	80027a00 <dump_trapframe>
8002777c:	e1a00000 	nop			; (mov r0, r0)
80027780:	e24bd004 	sub	sp, fp, #4
80027784:	e8bd8800 	pop	{fp, pc}
80027788:	800295c8 	.word	0x800295c8

8002778c <na_handler>:
8002778c:	e92d4800 	push	{fp, lr}
80027790:	e28db004 	add	fp, sp, #4
80027794:	e24dd008 	sub	sp, sp, #8
80027798:	e50b0008 	str	r0, [fp, #-8]
8002779c:	ebffe365 	bl	80020538 <cli>
800277a0:	e51b3008 	ldr	r3, [fp, #-8]
800277a4:	e5933044 	ldr	r3, [r3, #68]	; 0x44
800277a8:	e1a01003 	mov	r1, r3
800277ac:	e59f000c 	ldr	r0, [pc, #12]	; 800277c0 <na_handler+0x34>
800277b0:	ebffe838 	bl	80021898 <cprintf>
800277b4:	e1a00000 	nop			; (mov r0, r0)
800277b8:	e24bd004 	sub	sp, fp, #4
800277bc:	e8bd8800 	pop	{fp, pc}
800277c0:	800295f0 	.word	0x800295f0

800277c4 <fiq_handler>:
800277c4:	e92d4800 	push	{fp, lr}
800277c8:	e28db004 	add	fp, sp, #4
800277cc:	e24dd008 	sub	sp, sp, #8
800277d0:	e50b0008 	str	r0, [fp, #-8]
800277d4:	ebffe357 	bl	80020538 <cli>
800277d8:	e51b3008 	ldr	r3, [fp, #-8]
800277dc:	e5933044 	ldr	r3, [r3, #68]	; 0x44
800277e0:	e1a01003 	mov	r1, r3
800277e4:	e59f000c 	ldr	r0, [pc, #12]	; 800277f8 <fiq_handler+0x34>
800277e8:	ebffe82a 	bl	80021898 <cprintf>
800277ec:	e1a00000 	nop			; (mov r0, r0)
800277f0:	e24bd004 	sub	sp, fp, #4
800277f4:	e8bd8800 	pop	{fp, pc}
800277f8:	80029600 	.word	0x80029600

800277fc <trap_init>:
800277fc:	e92d4800 	push	{fp, lr}
80027800:	e28db004 	add	fp, sp, #4
80027804:	e24dd020 	sub	sp, sp, #32
80027808:	e59f31c0 	ldr	r3, [pc, #448]	; 800279d0 <trap_init+0x1d4>
8002780c:	e24bc020 	sub	ip, fp, #32
80027810:	e893000f 	ldm	r3, {r0, r1, r2, r3}
80027814:	e88c000f 	stm	ip, {r0, r1, r2, r3}
80027818:	e59f31b4 	ldr	r3, [pc, #436]	; 800279d4 <trap_init+0x1d8>
8002781c:	e50b300c 	str	r3, [fp, #-12]
80027820:	e59f31b0 	ldr	r3, [pc, #432]	; 800279d8 <trap_init+0x1dc>
80027824:	e5933000 	ldr	r3, [r3]
80027828:	e3832018 	orr	r2, r3, #24
8002782c:	e51b300c 	ldr	r3, [fp, #-12]
80027830:	e5832000 	str	r2, [r3]
80027834:	e59f319c 	ldr	r3, [pc, #412]	; 800279d8 <trap_init+0x1dc>
80027838:	e5932000 	ldr	r2, [r3]
8002783c:	e51b300c 	ldr	r3, [fp, #-12]
80027840:	e2833004 	add	r3, r3, #4
80027844:	e3822018 	orr	r2, r2, #24
80027848:	e5832000 	str	r2, [r3]
8002784c:	e59f3184 	ldr	r3, [pc, #388]	; 800279d8 <trap_init+0x1dc>
80027850:	e5932000 	ldr	r2, [r3]
80027854:	e51b300c 	ldr	r3, [fp, #-12]
80027858:	e2833008 	add	r3, r3, #8
8002785c:	e3822018 	orr	r2, r2, #24
80027860:	e5832000 	str	r2, [r3]
80027864:	e59f316c 	ldr	r3, [pc, #364]	; 800279d8 <trap_init+0x1dc>
80027868:	e5932000 	ldr	r2, [r3]
8002786c:	e51b300c 	ldr	r3, [fp, #-12]
80027870:	e283300c 	add	r3, r3, #12
80027874:	e3822018 	orr	r2, r2, #24
80027878:	e5832000 	str	r2, [r3]
8002787c:	e59f3154 	ldr	r3, [pc, #340]	; 800279d8 <trap_init+0x1dc>
80027880:	e5932000 	ldr	r2, [r3]
80027884:	e51b300c 	ldr	r3, [fp, #-12]
80027888:	e2833010 	add	r3, r3, #16
8002788c:	e3822018 	orr	r2, r2, #24
80027890:	e5832000 	str	r2, [r3]
80027894:	e59f313c 	ldr	r3, [pc, #316]	; 800279d8 <trap_init+0x1dc>
80027898:	e5932000 	ldr	r2, [r3]
8002789c:	e51b300c 	ldr	r3, [fp, #-12]
800278a0:	e2833014 	add	r3, r3, #20
800278a4:	e3822018 	orr	r2, r2, #24
800278a8:	e5832000 	str	r2, [r3]
800278ac:	e59f3124 	ldr	r3, [pc, #292]	; 800279d8 <trap_init+0x1dc>
800278b0:	e5932000 	ldr	r2, [r3]
800278b4:	e51b300c 	ldr	r3, [fp, #-12]
800278b8:	e2833018 	add	r3, r3, #24
800278bc:	e3822018 	orr	r2, r2, #24
800278c0:	e5832000 	str	r2, [r3]
800278c4:	e59f310c 	ldr	r3, [pc, #268]	; 800279d8 <trap_init+0x1dc>
800278c8:	e5932000 	ldr	r2, [r3]
800278cc:	e51b300c 	ldr	r3, [fp, #-12]
800278d0:	e283301c 	add	r3, r3, #28
800278d4:	e3822018 	orr	r2, r2, #24
800278d8:	e5832000 	str	r2, [r3]
800278dc:	e51b300c 	ldr	r3, [fp, #-12]
800278e0:	e2833020 	add	r3, r3, #32
800278e4:	e59f20f0 	ldr	r2, [pc, #240]	; 800279dc <trap_init+0x1e0>
800278e8:	e5832000 	str	r2, [r3]
800278ec:	e51b300c 	ldr	r3, [fp, #-12]
800278f0:	e2833024 	add	r3, r3, #36	; 0x24
800278f4:	e59f20e4 	ldr	r2, [pc, #228]	; 800279e0 <trap_init+0x1e4>
800278f8:	e5832000 	str	r2, [r3]
800278fc:	e51b300c 	ldr	r3, [fp, #-12]
80027900:	e2833028 	add	r3, r3, #40	; 0x28
80027904:	e59f20d8 	ldr	r2, [pc, #216]	; 800279e4 <trap_init+0x1e8>
80027908:	e5832000 	str	r2, [r3]
8002790c:	e51b300c 	ldr	r3, [fp, #-12]
80027910:	e283302c 	add	r3, r3, #44	; 0x2c
80027914:	e59f20cc 	ldr	r2, [pc, #204]	; 800279e8 <trap_init+0x1ec>
80027918:	e5832000 	str	r2, [r3]
8002791c:	e51b300c 	ldr	r3, [fp, #-12]
80027920:	e2833030 	add	r3, r3, #48	; 0x30
80027924:	e59f20c0 	ldr	r2, [pc, #192]	; 800279ec <trap_init+0x1f0>
80027928:	e5832000 	str	r2, [r3]
8002792c:	e51b300c 	ldr	r3, [fp, #-12]
80027930:	e2833034 	add	r3, r3, #52	; 0x34
80027934:	e59f20b4 	ldr	r2, [pc, #180]	; 800279f0 <trap_init+0x1f4>
80027938:	e5832000 	str	r2, [r3]
8002793c:	e51b300c 	ldr	r3, [fp, #-12]
80027940:	e2833038 	add	r3, r3, #56	; 0x38
80027944:	e59f20a8 	ldr	r2, [pc, #168]	; 800279f4 <trap_init+0x1f8>
80027948:	e5832000 	str	r2, [r3]
8002794c:	e51b300c 	ldr	r3, [fp, #-12]
80027950:	e283303c 	add	r3, r3, #60	; 0x3c
80027954:	e59f209c 	ldr	r2, [pc, #156]	; 800279f8 <trap_init+0x1fc>
80027958:	e5832000 	str	r2, [r3]
8002795c:	e3a03000 	mov	r3, #0
80027960:	e50b3008 	str	r3, [fp, #-8]
80027964:	ea000012 	b	800279b4 <trap_init+0x1b8>
80027968:	ebffe730 	bl	80021630 <alloc_page>
8002796c:	e50b0010 	str	r0, [fp, #-16]
80027970:	e51b3010 	ldr	r3, [fp, #-16]
80027974:	e3530000 	cmp	r3, #0
80027978:	1a000001 	bne	80027984 <trap_init+0x188>
8002797c:	e59f0078 	ldr	r0, [pc, #120]	; 800279fc <trap_init+0x200>
80027980:	ebffe861 	bl	80021b0c <panic>
80027984:	e51b3008 	ldr	r3, [fp, #-8]
80027988:	e1a03103 	lsl	r3, r3, #2
8002798c:	e2433004 	sub	r3, r3, #4
80027990:	e083300b 	add	r3, r3, fp
80027994:	e513301c 	ldr	r3, [r3, #-28]	; 0xffffffe4
80027998:	e51b2010 	ldr	r2, [fp, #-16]
8002799c:	e1a01002 	mov	r1, r2
800279a0:	e1a00003 	mov	r0, r3
800279a4:	ebffe3bc 	bl	8002089c <set_stk>
800279a8:	e51b3008 	ldr	r3, [fp, #-8]
800279ac:	e2833001 	add	r3, r3, #1
800279b0:	e50b3008 	str	r3, [fp, #-8]
800279b4:	e51b3008 	ldr	r3, [fp, #-8]
800279b8:	e3530003 	cmp	r3, #3
800279bc:	9affffe9 	bls	80027968 <trap_init+0x16c>
800279c0:	e1a00000 	nop			; (mov r0, r0)
800279c4:	e1a00000 	nop			; (mov r0, r0)
800279c8:	e24bd004 	sub	sp, fp, #4
800279cc:	e8bd8800 	pop	{fp, pc}
800279d0:	80029638 	.word	0x80029638
800279d4:	ffff0000 	.word	0xffff0000
800279d8:	80029748 	.word	0x80029748
800279dc:	80027518 	.word	0x80027518
800279e0:	80027540 	.word	0x80027540
800279e4:	8002748c 	.word	0x8002748c
800279e8:	80027564 	.word	0x80027564
800279ec:	8002758c 	.word	0x8002758c
800279f0:	800275b4 	.word	0x800275b4
800279f4:	800274c4 	.word	0x800274c4
800279f8:	800275d8 	.word	0x800275d8
800279fc:	80029610 	.word	0x80029610

80027a00 <dump_trapframe>:
80027a00:	e92d4800 	push	{fp, lr}
80027a04:	e28db004 	add	fp, sp, #4
80027a08:	e24dd008 	sub	sp, sp, #8
80027a0c:	e50b0008 	str	r0, [fp, #-8]
80027a10:	e51b3008 	ldr	r3, [fp, #-8]
80027a14:	e5933008 	ldr	r3, [r3, #8]
80027a18:	e1a01003 	mov	r1, r3
80027a1c:	e59f0138 	ldr	r0, [pc, #312]	; 80027b5c <dump_trapframe+0x15c>
80027a20:	ebffe79c 	bl	80021898 <cprintf>
80027a24:	e51b3008 	ldr	r3, [fp, #-8]
80027a28:	e593300c 	ldr	r3, [r3, #12]
80027a2c:	e1a01003 	mov	r1, r3
80027a30:	e59f0128 	ldr	r0, [pc, #296]	; 80027b60 <dump_trapframe+0x160>
80027a34:	ebffe797 	bl	80021898 <cprintf>
80027a38:	e51b3008 	ldr	r3, [fp, #-8]
80027a3c:	e5933010 	ldr	r3, [r3, #16]
80027a40:	e1a01003 	mov	r1, r3
80027a44:	e59f0118 	ldr	r0, [pc, #280]	; 80027b64 <dump_trapframe+0x164>
80027a48:	ebffe792 	bl	80021898 <cprintf>
80027a4c:	e51b3008 	ldr	r3, [fp, #-8]
80027a50:	e5933014 	ldr	r3, [r3, #20]
80027a54:	e1a01003 	mov	r1, r3
80027a58:	e59f0108 	ldr	r0, [pc, #264]	; 80027b68 <dump_trapframe+0x168>
80027a5c:	ebffe78d 	bl	80021898 <cprintf>
80027a60:	e51b3008 	ldr	r3, [fp, #-8]
80027a64:	e5933018 	ldr	r3, [r3, #24]
80027a68:	e1a01003 	mov	r1, r3
80027a6c:	e59f00f8 	ldr	r0, [pc, #248]	; 80027b6c <dump_trapframe+0x16c>
80027a70:	ebffe788 	bl	80021898 <cprintf>
80027a74:	e51b3008 	ldr	r3, [fp, #-8]
80027a78:	e593301c 	ldr	r3, [r3, #28]
80027a7c:	e1a01003 	mov	r1, r3
80027a80:	e59f00e8 	ldr	r0, [pc, #232]	; 80027b70 <dump_trapframe+0x170>
80027a84:	ebffe783 	bl	80021898 <cprintf>
80027a88:	e51b3008 	ldr	r3, [fp, #-8]
80027a8c:	e5933020 	ldr	r3, [r3, #32]
80027a90:	e1a01003 	mov	r1, r3
80027a94:	e59f00d8 	ldr	r0, [pc, #216]	; 80027b74 <dump_trapframe+0x174>
80027a98:	ebffe77e 	bl	80021898 <cprintf>
80027a9c:	e51b3008 	ldr	r3, [fp, #-8]
80027aa0:	e5933024 	ldr	r3, [r3, #36]	; 0x24
80027aa4:	e1a01003 	mov	r1, r3
80027aa8:	e59f00c8 	ldr	r0, [pc, #200]	; 80027b78 <dump_trapframe+0x178>
80027aac:	ebffe779 	bl	80021898 <cprintf>
80027ab0:	e51b3008 	ldr	r3, [fp, #-8]
80027ab4:	e5933028 	ldr	r3, [r3, #40]	; 0x28
80027ab8:	e1a01003 	mov	r1, r3
80027abc:	e59f00b8 	ldr	r0, [pc, #184]	; 80027b7c <dump_trapframe+0x17c>
80027ac0:	ebffe774 	bl	80021898 <cprintf>
80027ac4:	e51b3008 	ldr	r3, [fp, #-8]
80027ac8:	e593302c 	ldr	r3, [r3, #44]	; 0x2c
80027acc:	e1a01003 	mov	r1, r3
80027ad0:	e59f00a8 	ldr	r0, [pc, #168]	; 80027b80 <dump_trapframe+0x180>
80027ad4:	ebffe76f 	bl	80021898 <cprintf>
80027ad8:	e51b3008 	ldr	r3, [fp, #-8]
80027adc:	e5933030 	ldr	r3, [r3, #48]	; 0x30
80027ae0:	e1a01003 	mov	r1, r3
80027ae4:	e59f0098 	ldr	r0, [pc, #152]	; 80027b84 <dump_trapframe+0x184>
80027ae8:	ebffe76a 	bl	80021898 <cprintf>
80027aec:	e51b3008 	ldr	r3, [fp, #-8]
80027af0:	e5933034 	ldr	r3, [r3, #52]	; 0x34
80027af4:	e1a01003 	mov	r1, r3
80027af8:	e59f0088 	ldr	r0, [pc, #136]	; 80027b88 <dump_trapframe+0x188>
80027afc:	ebffe765 	bl	80021898 <cprintf>
80027b00:	e51b3008 	ldr	r3, [fp, #-8]
80027b04:	e5933038 	ldr	r3, [r3, #56]	; 0x38
80027b08:	e1a01003 	mov	r1, r3
80027b0c:	e59f0078 	ldr	r0, [pc, #120]	; 80027b8c <dump_trapframe+0x18c>
80027b10:	ebffe760 	bl	80021898 <cprintf>
80027b14:	e51b3008 	ldr	r3, [fp, #-8]
80027b18:	e593303c 	ldr	r3, [r3, #60]	; 0x3c
80027b1c:	e1a01003 	mov	r1, r3
80027b20:	e59f0068 	ldr	r0, [pc, #104]	; 80027b90 <dump_trapframe+0x190>
80027b24:	ebffe75b 	bl	80021898 <cprintf>
80027b28:	e51b3008 	ldr	r3, [fp, #-8]
80027b2c:	e5933040 	ldr	r3, [r3, #64]	; 0x40
80027b30:	e1a01003 	mov	r1, r3
80027b34:	e59f0058 	ldr	r0, [pc, #88]	; 80027b94 <dump_trapframe+0x194>
80027b38:	ebffe756 	bl	80021898 <cprintf>
80027b3c:	e51b3008 	ldr	r3, [fp, #-8]
80027b40:	e5933044 	ldr	r3, [r3, #68]	; 0x44
80027b44:	e1a01003 	mov	r1, r3
80027b48:	e59f0048 	ldr	r0, [pc, #72]	; 80027b98 <dump_trapframe+0x198>
80027b4c:	ebffe751 	bl	80021898 <cprintf>
80027b50:	e1a00000 	nop			; (mov r0, r0)
80027b54:	e24bd004 	sub	sp, fp, #4
80027b58:	e8bd8800 	pop	{fp, pc}
80027b5c:	80029648 	.word	0x80029648
80027b60:	80029658 	.word	0x80029658
80027b64:	80029668 	.word	0x80029668
80027b68:	80029678 	.word	0x80029678
80027b6c:	80029688 	.word	0x80029688
80027b70:	80029698 	.word	0x80029698
80027b74:	800296a8 	.word	0x800296a8
80027b78:	800296b8 	.word	0x800296b8
80027b7c:	800296c8 	.word	0x800296c8
80027b80:	800296d8 	.word	0x800296d8
80027b84:	800296e8 	.word	0x800296e8
80027b88:	800296f8 	.word	0x800296f8
80027b8c:	80029708 	.word	0x80029708
80027b90:	80029718 	.word	0x80029718
80027b94:	80029728 	.word	0x80029728
80027b98:	80029738 	.word	0x80029738

80027b9c <v2p>:
80027b9c:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
80027ba0:	e28db000 	add	fp, sp, #0
80027ba4:	e24dd00c 	sub	sp, sp, #12
80027ba8:	e50b0008 	str	r0, [fp, #-8]
80027bac:	e51b3008 	ldr	r3, [fp, #-8]
80027bb0:	e2833102 	add	r3, r3, #-2147483648	; 0x80000000
80027bb4:	e1a00003 	mov	r0, r3
80027bb8:	e28bd000 	add	sp, fp, #0
80027bbc:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
80027bc0:	e12fff1e 	bx	lr

80027bc4 <p2v>:
80027bc4:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
80027bc8:	e28db000 	add	fp, sp, #0
80027bcc:	e24dd00c 	sub	sp, sp, #12
80027bd0:	e50b0008 	str	r0, [fp, #-8]
80027bd4:	e51b3008 	ldr	r3, [fp, #-8]
80027bd8:	e2833102 	add	r3, r3, #-2147483648	; 0x80000000
80027bdc:	e1a00003 	mov	r0, r3
80027be0:	e28bd000 	add	sp, fp, #0
80027be4:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
80027be8:	e12fff1e 	bx	lr

80027bec <init_vmm>:
80027bec:	e92d4800 	push	{fp, lr}
80027bf0:	e28db004 	add	fp, sp, #4
80027bf4:	e59f1018 	ldr	r1, [pc, #24]	; 80027c14 <init_vmm+0x28>
80027bf8:	e59f0018 	ldr	r0, [pc, #24]	; 80027c18 <init_vmm+0x2c>
80027bfc:	ebfff86f 	bl	80025dc0 <initlock>
80027c00:	e59f3010 	ldr	r3, [pc, #16]	; 80027c18 <init_vmm+0x2c>
80027c04:	e3a02000 	mov	r2, #0
80027c08:	e5832034 	str	r2, [r3, #52]	; 0x34
80027c0c:	e1a00000 	nop			; (mov r0, r0)
80027c10:	e8bd8800 	pop	{fp, pc}
80027c14:	8002974c 	.word	0x8002974c
80027c18:	800af864 	.word	0x800af864

80027c1c <_kpt_free>:
80027c1c:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
80027c20:	e28db000 	add	fp, sp, #0
80027c24:	e24dd014 	sub	sp, sp, #20
80027c28:	e50b0010 	str	r0, [fp, #-16]
80027c2c:	e51b3010 	ldr	r3, [fp, #-16]
80027c30:	e50b3008 	str	r3, [fp, #-8]
80027c34:	e59f3024 	ldr	r3, [pc, #36]	; 80027c60 <_kpt_free+0x44>
80027c38:	e5932034 	ldr	r2, [r3, #52]	; 0x34
80027c3c:	e51b3008 	ldr	r3, [fp, #-8]
80027c40:	e5832000 	str	r2, [r3]
80027c44:	e59f2014 	ldr	r2, [pc, #20]	; 80027c60 <_kpt_free+0x44>
80027c48:	e51b3008 	ldr	r3, [fp, #-8]
80027c4c:	e5823034 	str	r3, [r2, #52]	; 0x34
80027c50:	e1a00000 	nop			; (mov r0, r0)
80027c54:	e28bd000 	add	sp, fp, #0
80027c58:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
80027c5c:	e12fff1e 	bx	lr
80027c60:	800af864 	.word	0x800af864

80027c64 <kpt_free>:
80027c64:	e92d4800 	push	{fp, lr}
80027c68:	e28db004 	add	fp, sp, #4
80027c6c:	e24dd008 	sub	sp, sp, #8
80027c70:	e50b0008 	str	r0, [fp, #-8]
80027c74:	e51b3008 	ldr	r3, [fp, #-8]
80027c78:	e59f2034 	ldr	r2, [pc, #52]	; 80027cb4 <kpt_free+0x50>
80027c7c:	e1530002 	cmp	r3, r2
80027c80:	9a000003 	bls	80027c94 <kpt_free+0x30>
80027c84:	e3a0100a 	mov	r1, #10
80027c88:	e51b0008 	ldr	r0, [fp, #-8]
80027c8c:	ebffe63b 	bl	80021580 <kfree>
80027c90:	ea000005 	b	80027cac <kpt_free+0x48>
80027c94:	e59f001c 	ldr	r0, [pc, #28]	; 80027cb8 <kpt_free+0x54>
80027c98:	ebfff85a 	bl	80025e08 <acquire>
80027c9c:	e51b0008 	ldr	r0, [fp, #-8]
80027ca0:	ebffffdd 	bl	80027c1c <_kpt_free>
80027ca4:	e59f000c 	ldr	r0, [pc, #12]	; 80027cb8 <kpt_free+0x54>
80027ca8:	ebfff861 	bl	80025e34 <release>
80027cac:	e24bd004 	sub	sp, fp, #4
80027cb0:	e8bd8800 	pop	{fp, pc}
80027cb4:	800fffff 	.word	0x800fffff
80027cb8:	800af864 	.word	0x800af864

80027cbc <kpt_freerange>:
80027cbc:	e92d4800 	push	{fp, lr}
80027cc0:	e28db004 	add	fp, sp, #4
80027cc4:	e24dd008 	sub	sp, sp, #8
80027cc8:	e50b0008 	str	r0, [fp, #-8]
80027ccc:	e50b100c 	str	r1, [fp, #-12]
80027cd0:	ea000005 	b	80027cec <kpt_freerange+0x30>
80027cd4:	e51b3008 	ldr	r3, [fp, #-8]
80027cd8:	e1a00003 	mov	r0, r3
80027cdc:	ebffffce 	bl	80027c1c <_kpt_free>
80027ce0:	e51b3008 	ldr	r3, [fp, #-8]
80027ce4:	e2833b01 	add	r3, r3, #1024	; 0x400
80027ce8:	e50b3008 	str	r3, [fp, #-8]
80027cec:	e51b2008 	ldr	r2, [fp, #-8]
80027cf0:	e51b300c 	ldr	r3, [fp, #-12]
80027cf4:	e1520003 	cmp	r2, r3
80027cf8:	3afffff5 	bcc	80027cd4 <kpt_freerange+0x18>
80027cfc:	e1a00000 	nop			; (mov r0, r0)
80027d00:	e1a00000 	nop			; (mov r0, r0)
80027d04:	e24bd004 	sub	sp, fp, #4
80027d08:	e8bd8800 	pop	{fp, pc}

80027d0c <kpt_alloc>:
80027d0c:	e92d4800 	push	{fp, lr}
80027d10:	e28db004 	add	fp, sp, #4
80027d14:	e24dd008 	sub	sp, sp, #8
80027d18:	e59f007c 	ldr	r0, [pc, #124]	; 80027d9c <kpt_alloc+0x90>
80027d1c:	ebfff839 	bl	80025e08 <acquire>
80027d20:	e59f3074 	ldr	r3, [pc, #116]	; 80027d9c <kpt_alloc+0x90>
80027d24:	e5933034 	ldr	r3, [r3, #52]	; 0x34
80027d28:	e50b3008 	str	r3, [fp, #-8]
80027d2c:	e51b3008 	ldr	r3, [fp, #-8]
80027d30:	e3530000 	cmp	r3, #0
80027d34:	0a000003 	beq	80027d48 <kpt_alloc+0x3c>
80027d38:	e51b3008 	ldr	r3, [fp, #-8]
80027d3c:	e5933000 	ldr	r3, [r3]
80027d40:	e59f2054 	ldr	r2, [pc, #84]	; 80027d9c <kpt_alloc+0x90>
80027d44:	e5823034 	str	r3, [r2, #52]	; 0x34
80027d48:	e59f004c 	ldr	r0, [pc, #76]	; 80027d9c <kpt_alloc+0x90>
80027d4c:	ebfff838 	bl	80025e34 <release>
80027d50:	e51b3008 	ldr	r3, [fp, #-8]
80027d54:	e3530000 	cmp	r3, #0
80027d58:	1a000007 	bne	80027d7c <kpt_alloc+0x70>
80027d5c:	e3a0000a 	mov	r0, #10
80027d60:	ebffe5af 	bl	80021424 <kmalloc>
80027d64:	e50b0008 	str	r0, [fp, #-8]
80027d68:	e51b3008 	ldr	r3, [fp, #-8]
80027d6c:	e3530000 	cmp	r3, #0
80027d70:	1a000001 	bne	80027d7c <kpt_alloc+0x70>
80027d74:	e59f0024 	ldr	r0, [pc, #36]	; 80027da0 <kpt_alloc+0x94>
80027d78:	ebffe763 	bl	80021b0c <panic>
80027d7c:	e3a02b01 	mov	r2, #1024	; 0x400
80027d80:	e3a01000 	mov	r1, #0
80027d84:	e51b0008 	ldr	r0, [fp, #-8]
80027d88:	ebffe09c 	bl	80020000 <memset>
80027d8c:	e51b3008 	ldr	r3, [fp, #-8]
80027d90:	e1a00003 	mov	r0, r3
80027d94:	e24bd004 	sub	sp, fp, #4
80027d98:	e8bd8800 	pop	{fp, pc}
80027d9c:	800af864 	.word	0x800af864
80027da0:	80029750 	.word	0x80029750

80027da4 <walkpgdir>:
80027da4:	e92d4800 	push	{fp, lr}
80027da8:	e28db004 	add	fp, sp, #4
80027dac:	e24dd018 	sub	sp, sp, #24
80027db0:	e50b0010 	str	r0, [fp, #-16]
80027db4:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
80027db8:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
80027dbc:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
80027dc0:	e1a03a23 	lsr	r3, r3, #20
80027dc4:	e1a03103 	lsl	r3, r3, #2
80027dc8:	e51b2010 	ldr	r2, [fp, #-16]
80027dcc:	e0823003 	add	r3, r2, r3
80027dd0:	e50b300c 	str	r3, [fp, #-12]
80027dd4:	e51b300c 	ldr	r3, [fp, #-12]
80027dd8:	e5933000 	ldr	r3, [r3]
80027ddc:	e2033003 	and	r3, r3, #3
80027de0:	e3530000 	cmp	r3, #0
80027de4:	0a000007 	beq	80027e08 <walkpgdir+0x64>
80027de8:	e51b300c 	ldr	r3, [fp, #-12]
80027dec:	e5933000 	ldr	r3, [r3]
80027df0:	e3c33fff 	bic	r3, r3, #1020	; 0x3fc
80027df4:	e3c33003 	bic	r3, r3, #3
80027df8:	e1a00003 	mov	r0, r3
80027dfc:	ebffff70 	bl	80027bc4 <p2v>
80027e00:	e50b0008 	str	r0, [fp, #-8]
80027e04:	ea000013 	b	80027e58 <walkpgdir+0xb4>
80027e08:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
80027e0c:	e3530000 	cmp	r3, #0
80027e10:	0a000004 	beq	80027e28 <walkpgdir+0x84>
80027e14:	ebffffbc 	bl	80027d0c <kpt_alloc>
80027e18:	e50b0008 	str	r0, [fp, #-8]
80027e1c:	e51b3008 	ldr	r3, [fp, #-8]
80027e20:	e3530000 	cmp	r3, #0
80027e24:	1a000001 	bne	80027e30 <walkpgdir+0x8c>
80027e28:	e3a03000 	mov	r3, #0
80027e2c:	ea00000f 	b	80027e70 <walkpgdir+0xcc>
80027e30:	e3a02b01 	mov	r2, #1024	; 0x400
80027e34:	e3a01000 	mov	r1, #0
80027e38:	e51b0008 	ldr	r0, [fp, #-8]
80027e3c:	ebffe06f 	bl	80020000 <memset>
80027e40:	e51b0008 	ldr	r0, [fp, #-8]
80027e44:	ebffff54 	bl	80027b9c <v2p>
80027e48:	e1a03000 	mov	r3, r0
80027e4c:	e3832001 	orr	r2, r3, #1
80027e50:	e51b300c 	ldr	r3, [fp, #-12]
80027e54:	e5832000 	str	r2, [r3]
80027e58:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
80027e5c:	e1a03623 	lsr	r3, r3, #12
80027e60:	e6ef3073 	uxtb	r3, r3
80027e64:	e1a03103 	lsl	r3, r3, #2
80027e68:	e51b2008 	ldr	r2, [fp, #-8]
80027e6c:	e0823003 	add	r3, r2, r3
80027e70:	e1a00003 	mov	r0, r3
80027e74:	e24bd004 	sub	sp, fp, #4
80027e78:	e8bd8800 	pop	{fp, pc}

80027e7c <mappages>:
80027e7c:	e92d4800 	push	{fp, lr}
80027e80:	e28db004 	add	fp, sp, #4
80027e84:	e24dd020 	sub	sp, sp, #32
80027e88:	e50b0018 	str	r0, [fp, #-24]	; 0xffffffe8
80027e8c:	e50b101c 	str	r1, [fp, #-28]	; 0xffffffe4
80027e90:	e50b2020 	str	r2, [fp, #-32]	; 0xffffffe0
80027e94:	e50b3024 	str	r3, [fp, #-36]	; 0xffffffdc
80027e98:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
80027e9c:	e3c33eff 	bic	r3, r3, #4080	; 0xff0
80027ea0:	e3c3300f 	bic	r3, r3, #15
80027ea4:	e50b3008 	str	r3, [fp, #-8]
80027ea8:	e51b201c 	ldr	r2, [fp, #-28]	; 0xffffffe4
80027eac:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
80027eb0:	e0823003 	add	r3, r2, r3
80027eb4:	e2433001 	sub	r3, r3, #1
80027eb8:	e3c33eff 	bic	r3, r3, #4080	; 0xff0
80027ebc:	e3c3300f 	bic	r3, r3, #15
80027ec0:	e50b300c 	str	r3, [fp, #-12]
80027ec4:	e3a02001 	mov	r2, #1
80027ec8:	e51b1008 	ldr	r1, [fp, #-8]
80027ecc:	e51b0018 	ldr	r0, [fp, #-24]	; 0xffffffe8
80027ed0:	ebffffb3 	bl	80027da4 <walkpgdir>
80027ed4:	e50b0010 	str	r0, [fp, #-16]
80027ed8:	e51b3010 	ldr	r3, [fp, #-16]
80027edc:	e3530000 	cmp	r3, #0
80027ee0:	1a000001 	bne	80027eec <mappages+0x70>
80027ee4:	e3e03000 	mvn	r3, #0
80027ee8:	ea00001b 	b	80027f5c <mappages+0xe0>
80027eec:	e51b3010 	ldr	r3, [fp, #-16]
80027ef0:	e5933000 	ldr	r3, [r3]
80027ef4:	e2033003 	and	r3, r3, #3
80027ef8:	e3530000 	cmp	r3, #0
80027efc:	0a000001 	beq	80027f08 <mappages+0x8c>
80027f00:	e59f0060 	ldr	r0, [pc, #96]	; 80027f68 <mappages+0xec>
80027f04:	ebffe700 	bl	80021b0c <panic>
80027f08:	e59b3004 	ldr	r3, [fp, #4]
80027f0c:	e1a03203 	lsl	r3, r3, #4
80027f10:	e2032030 	and	r2, r3, #48	; 0x30
80027f14:	e51b3024 	ldr	r3, [fp, #-36]	; 0xffffffdc
80027f18:	e1823003 	orr	r3, r2, r3
80027f1c:	e383200e 	orr	r2, r3, #14
80027f20:	e51b3010 	ldr	r3, [fp, #-16]
80027f24:	e5832000 	str	r2, [r3]
80027f28:	e51b2008 	ldr	r2, [fp, #-8]
80027f2c:	e51b300c 	ldr	r3, [fp, #-12]
80027f30:	e1520003 	cmp	r2, r3
80027f34:	0a000006 	beq	80027f54 <mappages+0xd8>
80027f38:	e51b3008 	ldr	r3, [fp, #-8]
80027f3c:	e2833a01 	add	r3, r3, #4096	; 0x1000
80027f40:	e50b3008 	str	r3, [fp, #-8]
80027f44:	e51b3024 	ldr	r3, [fp, #-36]	; 0xffffffdc
80027f48:	e2833a01 	add	r3, r3, #4096	; 0x1000
80027f4c:	e50b3024 	str	r3, [fp, #-36]	; 0xffffffdc
80027f50:	eaffffdb 	b	80027ec4 <mappages+0x48>
80027f54:	e1a00000 	nop			; (mov r0, r0)
80027f58:	e3a03000 	mov	r3, #0
80027f5c:	e1a00003 	mov	r0, r3
80027f60:	e24bd004 	sub	sp, fp, #4
80027f64:	e8bd8800 	pop	{fp, pc}
80027f68:	80029760 	.word	0x80029760

80027f6c <flush_tlb>:
80027f6c:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
80027f70:	e28db000 	add	fp, sp, #0
80027f74:	e24dd00c 	sub	sp, sp, #12
80027f78:	e3a03000 	mov	r3, #0
80027f7c:	e50b3008 	str	r3, [fp, #-8]
80027f80:	e51b3008 	ldr	r3, [fp, #-8]
80027f84:	ee083f17 	mcr	15, 0, r3, cr8, cr7, {0}
80027f88:	e51b3008 	ldr	r3, [fp, #-8]
80027f8c:	ee073f1a 	mcr	15, 0, r3, cr7, cr10, {0}
80027f90:	e51b3008 	ldr	r3, [fp, #-8]
80027f94:	ee073f1b 	mcr	15, 0, r3, cr7, cr11, {0}
80027f98:	e1a00000 	nop			; (mov r0, r0)
80027f9c:	e28bd000 	add	sp, fp, #0
80027fa0:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
80027fa4:	e12fff1e 	bx	lr

80027fa8 <switchuvm>:
80027fa8:	e92d4800 	push	{fp, lr}
80027fac:	e28db004 	add	fp, sp, #4
80027fb0:	e24dd010 	sub	sp, sp, #16
80027fb4:	e50b0010 	str	r0, [fp, #-16]
80027fb8:	ebffe199 	bl	80020624 <pushcli>
80027fbc:	e51b3010 	ldr	r3, [fp, #-16]
80027fc0:	e5933004 	ldr	r3, [r3, #4]
80027fc4:	e3530000 	cmp	r3, #0
80027fc8:	1a000001 	bne	80027fd4 <switchuvm+0x2c>
80027fcc:	e59f002c 	ldr	r0, [pc, #44]	; 80028000 <switchuvm+0x58>
80027fd0:	ebffe6cd 	bl	80021b0c <panic>
80027fd4:	e51b3010 	ldr	r3, [fp, #-16]
80027fd8:	e5933004 	ldr	r3, [r3, #4]
80027fdc:	e2833102 	add	r3, r3, #-2147483648	; 0x80000000
80027fe0:	e50b3008 	str	r3, [fp, #-8]
80027fe4:	e51b3008 	ldr	r3, [fp, #-8]
80027fe8:	ee023f10 	mcr	15, 0, r3, cr2, cr0, {0}
80027fec:	ebffffde 	bl	80027f6c <flush_tlb>
80027ff0:	ebffe1a0 	bl	80020678 <popcli>
80027ff4:	e1a00000 	nop			; (mov r0, r0)
80027ff8:	e24bd004 	sub	sp, fp, #4
80027ffc:	e8bd8800 	pop	{fp, pc}
80028000:	80029768 	.word	0x80029768

80028004 <inituvm>:
80028004:	e92d4800 	push	{fp, lr}
80028008:	e28db004 	add	fp, sp, #4
8002800c:	e24dd020 	sub	sp, sp, #32
80028010:	e50b0010 	str	r0, [fp, #-16]
80028014:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
80028018:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
8002801c:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
80028020:	e3530a01 	cmp	r3, #4096	; 0x1000
80028024:	3a000001 	bcc	80028030 <inituvm+0x2c>
80028028:	e59f0058 	ldr	r0, [pc, #88]	; 80028088 <inituvm+0x84>
8002802c:	ebffe6b6 	bl	80021b0c <panic>
80028030:	ebffe57e 	bl	80021630 <alloc_page>
80028034:	e50b0008 	str	r0, [fp, #-8]
80028038:	e3a02a01 	mov	r2, #4096	; 0x1000
8002803c:	e3a01000 	mov	r1, #0
80028040:	e51b0008 	ldr	r0, [fp, #-8]
80028044:	ebffdfed 	bl	80020000 <memset>
80028048:	e51b0008 	ldr	r0, [fp, #-8]
8002804c:	ebfffed2 	bl	80027b9c <v2p>
80028050:	e1a03000 	mov	r3, r0
80028054:	e3a02003 	mov	r2, #3
80028058:	e58d2000 	str	r2, [sp]
8002805c:	e3a02a01 	mov	r2, #4096	; 0x1000
80028060:	e3a01000 	mov	r1, #0
80028064:	e51b0010 	ldr	r0, [fp, #-16]
80028068:	ebffff83 	bl	80027e7c <mappages>
8002806c:	e51b2018 	ldr	r2, [fp, #-24]	; 0xffffffe8
80028070:	e51b1014 	ldr	r1, [fp, #-20]	; 0xffffffec
80028074:	e51b0008 	ldr	r0, [fp, #-8]
80028078:	ebffe051 	bl	800201c4 <memmove>
8002807c:	e1a00000 	nop			; (mov r0, r0)
80028080:	e24bd004 	sub	sp, fp, #4
80028084:	e8bd8800 	pop	{fp, pc}
80028088:	8002977c 	.word	0x8002977c

8002808c <loaduvm>:
8002808c:	e92d4800 	push	{fp, lr}
80028090:	e28db004 	add	fp, sp, #4
80028094:	e24dd020 	sub	sp, sp, #32
80028098:	e50b0018 	str	r0, [fp, #-24]	; 0xffffffe8
8002809c:	e50b101c 	str	r1, [fp, #-28]	; 0xffffffe4
800280a0:	e50b2020 	str	r2, [fp, #-32]	; 0xffffffe0
800280a4:	e50b3024 	str	r3, [fp, #-36]	; 0xffffffdc
800280a8:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
800280ac:	e1a03a03 	lsl	r3, r3, #20
800280b0:	e1a03a23 	lsr	r3, r3, #20
800280b4:	e3530000 	cmp	r3, #0
800280b8:	0a000001 	beq	800280c4 <loaduvm+0x38>
800280bc:	e59f00f0 	ldr	r0, [pc, #240]	; 800281b4 <loaduvm+0x128>
800280c0:	ebffe691 	bl	80021b0c <panic>
800280c4:	e3a03000 	mov	r3, #0
800280c8:	e50b3008 	str	r3, [fp, #-8]
800280cc:	ea000030 	b	80028194 <loaduvm+0x108>
800280d0:	e51b201c 	ldr	r2, [fp, #-28]	; 0xffffffe4
800280d4:	e51b3008 	ldr	r3, [fp, #-8]
800280d8:	e0823003 	add	r3, r2, r3
800280dc:	e3a02000 	mov	r2, #0
800280e0:	e1a01003 	mov	r1, r3
800280e4:	e51b0018 	ldr	r0, [fp, #-24]	; 0xffffffe8
800280e8:	ebffff2d 	bl	80027da4 <walkpgdir>
800280ec:	e50b0010 	str	r0, [fp, #-16]
800280f0:	e51b3010 	ldr	r3, [fp, #-16]
800280f4:	e3530000 	cmp	r3, #0
800280f8:	1a000001 	bne	80028104 <loaduvm+0x78>
800280fc:	e59f00b4 	ldr	r0, [pc, #180]	; 800281b8 <loaduvm+0x12c>
80028100:	ebffe681 	bl	80021b0c <panic>
80028104:	e51b3010 	ldr	r3, [fp, #-16]
80028108:	e5933000 	ldr	r3, [r3]
8002810c:	e3c33eff 	bic	r3, r3, #4080	; 0xff0
80028110:	e3c3300f 	bic	r3, r3, #15
80028114:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
80028118:	e59b2004 	ldr	r2, [fp, #4]
8002811c:	e51b3008 	ldr	r3, [fp, #-8]
80028120:	e0423003 	sub	r3, r2, r3
80028124:	e3530a01 	cmp	r3, #4096	; 0x1000
80028128:	2a000004 	bcs	80028140 <loaduvm+0xb4>
8002812c:	e59b2004 	ldr	r2, [fp, #4]
80028130:	e51b3008 	ldr	r3, [fp, #-8]
80028134:	e0423003 	sub	r3, r2, r3
80028138:	e50b300c 	str	r3, [fp, #-12]
8002813c:	ea000001 	b	80028148 <loaduvm+0xbc>
80028140:	e3a03a01 	mov	r3, #4096	; 0x1000
80028144:	e50b300c 	str	r3, [fp, #-12]
80028148:	e51b0014 	ldr	r0, [fp, #-20]	; 0xffffffec
8002814c:	ebfffe9c 	bl	80027bc4 <p2v>
80028150:	e1a01000 	mov	r1, r0
80028154:	e51b2024 	ldr	r2, [fp, #-36]	; 0xffffffdc
80028158:	e51b3008 	ldr	r3, [fp, #-8]
8002815c:	e0822003 	add	r2, r2, r3
80028160:	e51b300c 	ldr	r3, [fp, #-12]
80028164:	e51b0020 	ldr	r0, [fp, #-32]	; 0xffffffe0
80028168:	ebffede1 	bl	800238f4 <readi>
8002816c:	e1a03000 	mov	r3, r0
80028170:	e1a02003 	mov	r2, r3
80028174:	e51b300c 	ldr	r3, [fp, #-12]
80028178:	e1530002 	cmp	r3, r2
8002817c:	0a000001 	beq	80028188 <loaduvm+0xfc>
80028180:	e3e03000 	mvn	r3, #0
80028184:	ea000007 	b	800281a8 <loaduvm+0x11c>
80028188:	e51b3008 	ldr	r3, [fp, #-8]
8002818c:	e2833a01 	add	r3, r3, #4096	; 0x1000
80028190:	e50b3008 	str	r3, [fp, #-8]
80028194:	e51b2008 	ldr	r2, [fp, #-8]
80028198:	e59b3004 	ldr	r3, [fp, #4]
8002819c:	e1520003 	cmp	r2, r3
800281a0:	3affffca 	bcc	800280d0 <loaduvm+0x44>
800281a4:	e3a03000 	mov	r3, #0
800281a8:	e1a00003 	mov	r0, r3
800281ac:	e24bd004 	sub	sp, fp, #4
800281b0:	e8bd8800 	pop	{fp, pc}
800281b4:	80029798 	.word	0x80029798
800281b8:	800297bc 	.word	0x800297bc

800281bc <allocuvm>:
800281bc:	e92d4810 	push	{r4, fp, lr}
800281c0:	e28db008 	add	fp, sp, #8
800281c4:	e24dd024 	sub	sp, sp, #36	; 0x24
800281c8:	e50b0018 	str	r0, [fp, #-24]	; 0xffffffe8
800281cc:	e50b101c 	str	r1, [fp, #-28]	; 0xffffffe4
800281d0:	e50b2020 	str	r2, [fp, #-32]	; 0xffffffe0
800281d4:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
800281d8:	e373021f 	cmn	r3, #-268435455	; 0xf0000001
800281dc:	9a000001 	bls	800281e8 <allocuvm+0x2c>
800281e0:	e3a03000 	mov	r3, #0
800281e4:	ea00002f 	b	800282a8 <allocuvm+0xec>
800281e8:	e51b2020 	ldr	r2, [fp, #-32]	; 0xffffffe0
800281ec:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
800281f0:	e1520003 	cmp	r2, r3
800281f4:	2a000001 	bcs	80028200 <allocuvm+0x44>
800281f8:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
800281fc:	ea000029 	b	800282a8 <allocuvm+0xec>
80028200:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
80028204:	e2833eff 	add	r3, r3, #4080	; 0xff0
80028208:	e283300f 	add	r3, r3, #15
8002820c:	e3c33eff 	bic	r3, r3, #4080	; 0xff0
80028210:	e3c3300f 	bic	r3, r3, #15
80028214:	e50b3010 	str	r3, [fp, #-16]
80028218:	ea00001d 	b	80028294 <allocuvm+0xd8>
8002821c:	ebffe503 	bl	80021630 <alloc_page>
80028220:	e50b0014 	str	r0, [fp, #-20]	; 0xffffffec
80028224:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
80028228:	e3530000 	cmp	r3, #0
8002822c:	1a000007 	bne	80028250 <allocuvm+0x94>
80028230:	e59f007c 	ldr	r0, [pc, #124]	; 800282b4 <allocuvm+0xf8>
80028234:	ebffe597 	bl	80021898 <cprintf>
80028238:	e51b201c 	ldr	r2, [fp, #-28]	; 0xffffffe4
8002823c:	e51b1020 	ldr	r1, [fp, #-32]	; 0xffffffe0
80028240:	e51b0018 	ldr	r0, [fp, #-24]	; 0xffffffe8
80028244:	eb00001b 	bl	800282b8 <deallocuvm>
80028248:	e3a03000 	mov	r3, #0
8002824c:	ea000015 	b	800282a8 <allocuvm+0xec>
80028250:	e3a02a01 	mov	r2, #4096	; 0x1000
80028254:	e3a01000 	mov	r1, #0
80028258:	e51b0014 	ldr	r0, [fp, #-20]	; 0xffffffec
8002825c:	ebffdf67 	bl	80020000 <memset>
80028260:	e51b4010 	ldr	r4, [fp, #-16]
80028264:	e51b0014 	ldr	r0, [fp, #-20]	; 0xffffffec
80028268:	ebfffe4b 	bl	80027b9c <v2p>
8002826c:	e1a03000 	mov	r3, r0
80028270:	e3a02003 	mov	r2, #3
80028274:	e58d2000 	str	r2, [sp]
80028278:	e3a02a01 	mov	r2, #4096	; 0x1000
8002827c:	e1a01004 	mov	r1, r4
80028280:	e51b0018 	ldr	r0, [fp, #-24]	; 0xffffffe8
80028284:	ebfffefc 	bl	80027e7c <mappages>
80028288:	e51b3010 	ldr	r3, [fp, #-16]
8002828c:	e2833a01 	add	r3, r3, #4096	; 0x1000
80028290:	e50b3010 	str	r3, [fp, #-16]
80028294:	e51b2010 	ldr	r2, [fp, #-16]
80028298:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
8002829c:	e1520003 	cmp	r2, r3
800282a0:	3affffdd 	bcc	8002821c <allocuvm+0x60>
800282a4:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
800282a8:	e1a00003 	mov	r0, r3
800282ac:	e24bd008 	sub	sp, fp, #8
800282b0:	e8bd8810 	pop	{r4, fp, pc}
800282b4:	800297dc 	.word	0x800297dc

800282b8 <deallocuvm>:
800282b8:	e92d4800 	push	{fp, lr}
800282bc:	e28db004 	add	fp, sp, #4
800282c0:	e24dd020 	sub	sp, sp, #32
800282c4:	e50b0018 	str	r0, [fp, #-24]	; 0xffffffe8
800282c8:	e50b101c 	str	r1, [fp, #-28]	; 0xffffffe4
800282cc:	e50b2020 	str	r2, [fp, #-32]	; 0xffffffe0
800282d0:	e51b2020 	ldr	r2, [fp, #-32]	; 0xffffffe0
800282d4:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
800282d8:	e1520003 	cmp	r2, r3
800282dc:	3a000001 	bcc	800282e8 <deallocuvm+0x30>
800282e0:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
800282e4:	ea000035 	b	800283c0 <deallocuvm+0x108>
800282e8:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
800282ec:	e2833eff 	add	r3, r3, #4080	; 0xff0
800282f0:	e283300f 	add	r3, r3, #15
800282f4:	e3c33eff 	bic	r3, r3, #4080	; 0xff0
800282f8:	e3c3300f 	bic	r3, r3, #15
800282fc:	e50b3008 	str	r3, [fp, #-8]
80028300:	ea000029 	b	800283ac <deallocuvm+0xf4>
80028304:	e51b3008 	ldr	r3, [fp, #-8]
80028308:	e3a02000 	mov	r2, #0
8002830c:	e1a01003 	mov	r1, r3
80028310:	e51b0018 	ldr	r0, [fp, #-24]	; 0xffffffe8
80028314:	ebfffea2 	bl	80027da4 <walkpgdir>
80028318:	e50b000c 	str	r0, [fp, #-12]
8002831c:	e51b300c 	ldr	r3, [fp, #-12]
80028320:	e3530000 	cmp	r3, #0
80028324:	1a000006 	bne	80028344 <deallocuvm+0x8c>
80028328:	e51b3008 	ldr	r3, [fp, #-8]
8002832c:	e243337f 	sub	r3, r3, #-67108863	; 0xfc000001
80028330:	e243363f 	sub	r3, r3, #66060288	; 0x3f00000
80028334:	e1a03a23 	lsr	r3, r3, #20
80028338:	e1a03a03 	lsl	r3, r3, #20
8002833c:	e50b3008 	str	r3, [fp, #-8]
80028340:	ea000016 	b	800283a0 <deallocuvm+0xe8>
80028344:	e51b300c 	ldr	r3, [fp, #-12]
80028348:	e5933000 	ldr	r3, [r3]
8002834c:	e2033003 	and	r3, r3, #3
80028350:	e3530000 	cmp	r3, #0
80028354:	0a000011 	beq	800283a0 <deallocuvm+0xe8>
80028358:	e51b300c 	ldr	r3, [fp, #-12]
8002835c:	e5933000 	ldr	r3, [r3]
80028360:	e3c33eff 	bic	r3, r3, #4080	; 0xff0
80028364:	e3c3300f 	bic	r3, r3, #15
80028368:	e50b3010 	str	r3, [fp, #-16]
8002836c:	e51b3010 	ldr	r3, [fp, #-16]
80028370:	e3530000 	cmp	r3, #0
80028374:	1a000001 	bne	80028380 <deallocuvm+0xc8>
80028378:	e59f004c 	ldr	r0, [pc, #76]	; 800283cc <deallocuvm+0x114>
8002837c:	ebffe5e2 	bl	80021b0c <panic>
80028380:	e51b0010 	ldr	r0, [fp, #-16]
80028384:	ebfffe0e 	bl	80027bc4 <p2v>
80028388:	e1a03000 	mov	r3, r0
8002838c:	e1a00003 	mov	r0, r3
80028390:	ebffe49c 	bl	80021608 <free_page>
80028394:	e51b300c 	ldr	r3, [fp, #-12]
80028398:	e3a02000 	mov	r2, #0
8002839c:	e5832000 	str	r2, [r3]
800283a0:	e51b3008 	ldr	r3, [fp, #-8]
800283a4:	e2833a01 	add	r3, r3, #4096	; 0x1000
800283a8:	e50b3008 	str	r3, [fp, #-8]
800283ac:	e51b2008 	ldr	r2, [fp, #-8]
800283b0:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
800283b4:	e1520003 	cmp	r2, r3
800283b8:	3affffd1 	bcc	80028304 <deallocuvm+0x4c>
800283bc:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
800283c0:	e1a00003 	mov	r0, r3
800283c4:	e24bd004 	sub	sp, fp, #4
800283c8:	e8bd8800 	pop	{fp, pc}
800283cc:	800297f4 	.word	0x800297f4

800283d0 <freevm>:
800283d0:	e92d4800 	push	{fp, lr}
800283d4:	e28db004 	add	fp, sp, #4
800283d8:	e24dd010 	sub	sp, sp, #16
800283dc:	e50b0010 	str	r0, [fp, #-16]
800283e0:	e51b3010 	ldr	r3, [fp, #-16]
800283e4:	e3530000 	cmp	r3, #0
800283e8:	1a000001 	bne	800283f4 <freevm+0x24>
800283ec:	e59f0098 	ldr	r0, [pc, #152]	; 8002848c <freevm+0xbc>
800283f0:	ebffe5c5 	bl	80021b0c <panic>
800283f4:	e3a02000 	mov	r2, #0
800283f8:	e3a01201 	mov	r1, #268435456	; 0x10000000
800283fc:	e51b0010 	ldr	r0, [fp, #-16]
80028400:	ebffffac 	bl	800282b8 <deallocuvm>
80028404:	e3a03000 	mov	r3, #0
80028408:	e50b3008 	str	r3, [fp, #-8]
8002840c:	ea000016 	b	8002846c <freevm+0x9c>
80028410:	e51b3008 	ldr	r3, [fp, #-8]
80028414:	e1a03103 	lsl	r3, r3, #2
80028418:	e51b2010 	ldr	r2, [fp, #-16]
8002841c:	e0823003 	add	r3, r2, r3
80028420:	e5933000 	ldr	r3, [r3]
80028424:	e2033003 	and	r3, r3, #3
80028428:	e3530000 	cmp	r3, #0
8002842c:	0a00000b 	beq	80028460 <freevm+0x90>
80028430:	e51b3008 	ldr	r3, [fp, #-8]
80028434:	e1a03103 	lsl	r3, r3, #2
80028438:	e51b2010 	ldr	r2, [fp, #-16]
8002843c:	e0823003 	add	r3, r2, r3
80028440:	e5933000 	ldr	r3, [r3]
80028444:	e3c33fff 	bic	r3, r3, #1020	; 0x3fc
80028448:	e3c33003 	bic	r3, r3, #3
8002844c:	e1a00003 	mov	r0, r3
80028450:	ebfffddb 	bl	80027bc4 <p2v>
80028454:	e50b000c 	str	r0, [fp, #-12]
80028458:	e51b000c 	ldr	r0, [fp, #-12]
8002845c:	ebfffe00 	bl	80027c64 <kpt_free>
80028460:	e51b3008 	ldr	r3, [fp, #-8]
80028464:	e2833001 	add	r3, r3, #1
80028468:	e50b3008 	str	r3, [fp, #-8]
8002846c:	e51b3008 	ldr	r3, [fp, #-8]
80028470:	e35300ff 	cmp	r3, #255	; 0xff
80028474:	9affffe5 	bls	80028410 <freevm+0x40>
80028478:	e51b0010 	ldr	r0, [fp, #-16]
8002847c:	ebfffdf8 	bl	80027c64 <kpt_free>
80028480:	e1a00000 	nop			; (mov r0, r0)
80028484:	e24bd004 	sub	sp, fp, #4
80028488:	e8bd8800 	pop	{fp, pc}
8002848c:	80029800 	.word	0x80029800

80028490 <clearpteu>:
80028490:	e92d4800 	push	{fp, lr}
80028494:	e28db004 	add	fp, sp, #4
80028498:	e24dd010 	sub	sp, sp, #16
8002849c:	e50b0010 	str	r0, [fp, #-16]
800284a0:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
800284a4:	e3a02000 	mov	r2, #0
800284a8:	e51b1014 	ldr	r1, [fp, #-20]	; 0xffffffec
800284ac:	e51b0010 	ldr	r0, [fp, #-16]
800284b0:	ebfffe3b 	bl	80027da4 <walkpgdir>
800284b4:	e50b0008 	str	r0, [fp, #-8]
800284b8:	e51b3008 	ldr	r3, [fp, #-8]
800284bc:	e3530000 	cmp	r3, #0
800284c0:	1a000001 	bne	800284cc <clearpteu+0x3c>
800284c4:	e59f0024 	ldr	r0, [pc, #36]	; 800284f0 <clearpteu+0x60>
800284c8:	ebffe58f 	bl	80021b0c <panic>
800284cc:	e51b3008 	ldr	r3, [fp, #-8]
800284d0:	e5933000 	ldr	r3, [r3]
800284d4:	e3c33030 	bic	r3, r3, #48	; 0x30
800284d8:	e3832010 	orr	r2, r3, #16
800284dc:	e51b3008 	ldr	r3, [fp, #-8]
800284e0:	e5832000 	str	r2, [r3]
800284e4:	e1a00000 	nop			; (mov r0, r0)
800284e8:	e24bd004 	sub	sp, fp, #4
800284ec:	e8bd8800 	pop	{fp, pc}
800284f0:	80029814 	.word	0x80029814

800284f4 <copyuvm>:
800284f4:	e92d4810 	push	{r4, fp, lr}
800284f8:	e28db008 	add	fp, sp, #8
800284fc:	e24dd02c 	sub	sp, sp, #44	; 0x2c
80028500:	e50b0028 	str	r0, [fp, #-40]	; 0xffffffd8
80028504:	e50b102c 	str	r1, [fp, #-44]	; 0xffffffd4
80028508:	ebfffdff 	bl	80027d0c <kpt_alloc>
8002850c:	e50b0014 	str	r0, [fp, #-20]	; 0xffffffec
80028510:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
80028514:	e3530000 	cmp	r3, #0
80028518:	1a000001 	bne	80028524 <copyuvm+0x30>
8002851c:	e3a03000 	mov	r3, #0
80028520:	ea000047 	b	80028644 <copyuvm+0x150>
80028524:	e3a03000 	mov	r3, #0
80028528:	e50b3010 	str	r3, [fp, #-16]
8002852c:	ea000038 	b	80028614 <copyuvm+0x120>
80028530:	e51b3010 	ldr	r3, [fp, #-16]
80028534:	e3a02000 	mov	r2, #0
80028538:	e1a01003 	mov	r1, r3
8002853c:	e51b0028 	ldr	r0, [fp, #-40]	; 0xffffffd8
80028540:	ebfffe17 	bl	80027da4 <walkpgdir>
80028544:	e50b0018 	str	r0, [fp, #-24]	; 0xffffffe8
80028548:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
8002854c:	e3530000 	cmp	r3, #0
80028550:	1a000001 	bne	8002855c <copyuvm+0x68>
80028554:	e59f00f4 	ldr	r0, [pc, #244]	; 80028650 <copyuvm+0x15c>
80028558:	ebffe56b 	bl	80021b0c <panic>
8002855c:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
80028560:	e5933000 	ldr	r3, [r3]
80028564:	e2033003 	and	r3, r3, #3
80028568:	e3530000 	cmp	r3, #0
8002856c:	1a000001 	bne	80028578 <copyuvm+0x84>
80028570:	e59f00dc 	ldr	r0, [pc, #220]	; 80028654 <copyuvm+0x160>
80028574:	ebffe564 	bl	80021b0c <panic>
80028578:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
8002857c:	e5933000 	ldr	r3, [r3]
80028580:	e3c33eff 	bic	r3, r3, #4080	; 0xff0
80028584:	e3c3300f 	bic	r3, r3, #15
80028588:	e50b301c 	str	r3, [fp, #-28]	; 0xffffffe4
8002858c:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
80028590:	e5933000 	ldr	r3, [r3]
80028594:	e1a03223 	lsr	r3, r3, #4
80028598:	e2033003 	and	r3, r3, #3
8002859c:	e50b3020 	str	r3, [fp, #-32]	; 0xffffffe0
800285a0:	ebffe422 	bl	80021630 <alloc_page>
800285a4:	e50b0024 	str	r0, [fp, #-36]	; 0xffffffdc
800285a8:	e51b3024 	ldr	r3, [fp, #-36]	; 0xffffffdc
800285ac:	e3530000 	cmp	r3, #0
800285b0:	0a00001d 	beq	8002862c <copyuvm+0x138>
800285b4:	e51b001c 	ldr	r0, [fp, #-28]	; 0xffffffe4
800285b8:	ebfffd81 	bl	80027bc4 <p2v>
800285bc:	e1a03000 	mov	r3, r0
800285c0:	e3a02a01 	mov	r2, #4096	; 0x1000
800285c4:	e1a01003 	mov	r1, r3
800285c8:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
800285cc:	ebffdefc 	bl	800201c4 <memmove>
800285d0:	e51b4010 	ldr	r4, [fp, #-16]
800285d4:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
800285d8:	ebfffd6f 	bl	80027b9c <v2p>
800285dc:	e1a02000 	mov	r2, r0
800285e0:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
800285e4:	e58d3000 	str	r3, [sp]
800285e8:	e1a03002 	mov	r3, r2
800285ec:	e3a02a01 	mov	r2, #4096	; 0x1000
800285f0:	e1a01004 	mov	r1, r4
800285f4:	e51b0014 	ldr	r0, [fp, #-20]	; 0xffffffec
800285f8:	ebfffe1f 	bl	80027e7c <mappages>
800285fc:	e1a03000 	mov	r3, r0
80028600:	e3530000 	cmp	r3, #0
80028604:	ba00000a 	blt	80028634 <copyuvm+0x140>
80028608:	e51b3010 	ldr	r3, [fp, #-16]
8002860c:	e2833a01 	add	r3, r3, #4096	; 0x1000
80028610:	e50b3010 	str	r3, [fp, #-16]
80028614:	e51b2010 	ldr	r2, [fp, #-16]
80028618:	e51b302c 	ldr	r3, [fp, #-44]	; 0xffffffd4
8002861c:	e1520003 	cmp	r2, r3
80028620:	3affffc2 	bcc	80028530 <copyuvm+0x3c>
80028624:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
80028628:	ea000005 	b	80028644 <copyuvm+0x150>
8002862c:	e1a00000 	nop			; (mov r0, r0)
80028630:	ea000000 	b	80028638 <copyuvm+0x144>
80028634:	e1a00000 	nop			; (mov r0, r0)
80028638:	e51b0014 	ldr	r0, [fp, #-20]	; 0xffffffec
8002863c:	ebffff63 	bl	800283d0 <freevm>
80028640:	e3a03000 	mov	r3, #0
80028644:	e1a00003 	mov	r0, r3
80028648:	e24bd008 	sub	sp, fp, #8
8002864c:	e8bd8810 	pop	{r4, fp, pc}
80028650:	80029820 	.word	0x80029820
80028654:	8002983c 	.word	0x8002983c

80028658 <uva2ka>:
80028658:	e92d4800 	push	{fp, lr}
8002865c:	e28db004 	add	fp, sp, #4
80028660:	e24dd010 	sub	sp, sp, #16
80028664:	e50b0010 	str	r0, [fp, #-16]
80028668:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
8002866c:	e3a02000 	mov	r2, #0
80028670:	e51b1014 	ldr	r1, [fp, #-20]	; 0xffffffec
80028674:	e51b0010 	ldr	r0, [fp, #-16]
80028678:	ebfffdc9 	bl	80027da4 <walkpgdir>
8002867c:	e50b0008 	str	r0, [fp, #-8]
80028680:	e51b3008 	ldr	r3, [fp, #-8]
80028684:	e5933000 	ldr	r3, [r3]
80028688:	e2033003 	and	r3, r3, #3
8002868c:	e3530000 	cmp	r3, #0
80028690:	1a000001 	bne	8002869c <uva2ka+0x44>
80028694:	e3a03000 	mov	r3, #0
80028698:	ea00000f 	b	800286dc <uva2ka+0x84>
8002869c:	e51b3008 	ldr	r3, [fp, #-8]
800286a0:	e5933000 	ldr	r3, [r3]
800286a4:	e1a03223 	lsr	r3, r3, #4
800286a8:	e2033003 	and	r3, r3, #3
800286ac:	e3530003 	cmp	r3, #3
800286b0:	0a000001 	beq	800286bc <uva2ka+0x64>
800286b4:	e3a03000 	mov	r3, #0
800286b8:	ea000007 	b	800286dc <uva2ka+0x84>
800286bc:	e51b3008 	ldr	r3, [fp, #-8]
800286c0:	e5933000 	ldr	r3, [r3]
800286c4:	e3c33eff 	bic	r3, r3, #4080	; 0xff0
800286c8:	e3c3300f 	bic	r3, r3, #15
800286cc:	e1a00003 	mov	r0, r3
800286d0:	ebfffd3b 	bl	80027bc4 <p2v>
800286d4:	e1a03000 	mov	r3, r0
800286d8:	e1a00000 	nop			; (mov r0, r0)
800286dc:	e1a00003 	mov	r0, r3
800286e0:	e24bd004 	sub	sp, fp, #4
800286e4:	e8bd8800 	pop	{fp, pc}

800286e8 <copyout>:
800286e8:	e92d4800 	push	{fp, lr}
800286ec:	e28db004 	add	fp, sp, #4
800286f0:	e24dd020 	sub	sp, sp, #32
800286f4:	e50b0018 	str	r0, [fp, #-24]	; 0xffffffe8
800286f8:	e50b101c 	str	r1, [fp, #-28]	; 0xffffffe4
800286fc:	e50b2020 	str	r2, [fp, #-32]	; 0xffffffe0
80028700:	e50b3024 	str	r3, [fp, #-36]	; 0xffffffdc
80028704:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
80028708:	e50b3008 	str	r3, [fp, #-8]
8002870c:	ea00002c 	b	800287c4 <copyout+0xdc>
80028710:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
80028714:	e3c33eff 	bic	r3, r3, #4080	; 0xff0
80028718:	e3c3300f 	bic	r3, r3, #15
8002871c:	e50b3010 	str	r3, [fp, #-16]
80028720:	e51b3010 	ldr	r3, [fp, #-16]
80028724:	e1a01003 	mov	r1, r3
80028728:	e51b0018 	ldr	r0, [fp, #-24]	; 0xffffffe8
8002872c:	ebffffc9 	bl	80028658 <uva2ka>
80028730:	e50b0014 	str	r0, [fp, #-20]	; 0xffffffec
80028734:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
80028738:	e3530000 	cmp	r3, #0
8002873c:	1a000001 	bne	80028748 <copyout+0x60>
80028740:	e3e03000 	mvn	r3, #0
80028744:	ea000022 	b	800287d4 <copyout+0xec>
80028748:	e51b2010 	ldr	r2, [fp, #-16]
8002874c:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
80028750:	e0423003 	sub	r3, r2, r3
80028754:	e2833a01 	add	r3, r3, #4096	; 0x1000
80028758:	e50b300c 	str	r3, [fp, #-12]
8002875c:	e51b200c 	ldr	r2, [fp, #-12]
80028760:	e51b3024 	ldr	r3, [fp, #-36]	; 0xffffffdc
80028764:	e1520003 	cmp	r2, r3
80028768:	9a000001 	bls	80028774 <copyout+0x8c>
8002876c:	e51b3024 	ldr	r3, [fp, #-36]	; 0xffffffdc
80028770:	e50b300c 	str	r3, [fp, #-12]
80028774:	e51b201c 	ldr	r2, [fp, #-28]	; 0xffffffe4
80028778:	e51b3010 	ldr	r3, [fp, #-16]
8002877c:	e0423003 	sub	r3, r2, r3
80028780:	e51b2014 	ldr	r2, [fp, #-20]	; 0xffffffec
80028784:	e0823003 	add	r3, r2, r3
80028788:	e51b200c 	ldr	r2, [fp, #-12]
8002878c:	e51b1008 	ldr	r1, [fp, #-8]
80028790:	e1a00003 	mov	r0, r3
80028794:	ebffde8a 	bl	800201c4 <memmove>
80028798:	e51b2024 	ldr	r2, [fp, #-36]	; 0xffffffdc
8002879c:	e51b300c 	ldr	r3, [fp, #-12]
800287a0:	e0423003 	sub	r3, r2, r3
800287a4:	e50b3024 	str	r3, [fp, #-36]	; 0xffffffdc
800287a8:	e51b2008 	ldr	r2, [fp, #-8]
800287ac:	e51b300c 	ldr	r3, [fp, #-12]
800287b0:	e0823003 	add	r3, r2, r3
800287b4:	e50b3008 	str	r3, [fp, #-8]
800287b8:	e51b3010 	ldr	r3, [fp, #-16]
800287bc:	e2833a01 	add	r3, r3, #4096	; 0x1000
800287c0:	e50b301c 	str	r3, [fp, #-28]	; 0xffffffe4
800287c4:	e51b3024 	ldr	r3, [fp, #-36]	; 0xffffffdc
800287c8:	e3530000 	cmp	r3, #0
800287cc:	1affffcf 	bne	80028710 <copyout+0x28>
800287d0:	e3a03000 	mov	r3, #0
800287d4:	e1a00003 	mov	r0, r3
800287d8:	e24bd004 	sub	sp, fp, #4
800287dc:	e8bd8800 	pop	{fp, pc}

800287e0 <paging_init>:
800287e0:	e92d4800 	push	{fp, lr}
800287e4:	e28db004 	add	fp, sp, #4
800287e8:	e24dd010 	sub	sp, sp, #16
800287ec:	e50b0008 	str	r0, [fp, #-8]
800287f0:	e50b100c 	str	r1, [fp, #-12]
800287f4:	e59f0034 	ldr	r0, [pc, #52]	; 80028830 <paging_init+0x50>
800287f8:	e51b3008 	ldr	r3, [fp, #-8]
800287fc:	e2833102 	add	r3, r3, #-2147483648	; 0x80000000
80028800:	e1a01003 	mov	r1, r3
80028804:	e51b200c 	ldr	r2, [fp, #-12]
80028808:	e51b3008 	ldr	r3, [fp, #-8]
8002880c:	e0422003 	sub	r2, r2, r3
80028810:	e3a03003 	mov	r3, #3
80028814:	e58d3000 	str	r3, [sp]
80028818:	e51b3008 	ldr	r3, [fp, #-8]
8002881c:	ebfffd96 	bl	80027e7c <mappages>
80028820:	ebfffdd1 	bl	80027f6c <flush_tlb>
80028824:	e1a00000 	nop			; (mov r0, r0)
80028828:	e24bd004 	sub	sp, fp, #4
8002882c:	e8bd8800 	pop	{fp, pc}
80028830:	80014000 	.word	0x80014000

80028834 <default_isr>:
80028834:	e92d4800 	push	{fp, lr}
80028838:	e28db004 	add	fp, sp, #4
8002883c:	e24dd008 	sub	sp, sp, #8
80028840:	e50b0008 	str	r0, [fp, #-8]
80028844:	e50b100c 	str	r1, [fp, #-12]
80028848:	e51b100c 	ldr	r1, [fp, #-12]
8002884c:	e59f000c 	ldr	r0, [pc, #12]	; 80028860 <default_isr+0x2c>
80028850:	ebffe410 	bl	80021898 <cprintf>
80028854:	e1a00000 	nop			; (mov r0, r0)
80028858:	e24bd004 	sub	sp, fp, #4
8002885c:	e8bd8800 	pop	{fp, pc}
80028860:	80029858 	.word	0x80029858

80028864 <pic_init>:
80028864:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
80028868:	e28db000 	add	fp, sp, #0
8002886c:	e24dd014 	sub	sp, sp, #20
80028870:	e50b0010 	str	r0, [fp, #-16]
80028874:	e59f2060 	ldr	r2, [pc, #96]	; 800288dc <pic_init+0x78>
80028878:	e51b3010 	ldr	r3, [fp, #-16]
8002887c:	e5823000 	str	r3, [r2]
80028880:	e59f3054 	ldr	r3, [pc, #84]	; 800288dc <pic_init+0x78>
80028884:	e5933000 	ldr	r3, [r3]
80028888:	e2833014 	add	r3, r3, #20
8002888c:	e3e02000 	mvn	r2, #0
80028890:	e5832000 	str	r2, [r3]
80028894:	e3a03000 	mov	r3, #0
80028898:	e50b3008 	str	r3, [fp, #-8]
8002889c:	ea000006 	b	800288bc <pic_init+0x58>
800288a0:	e59f2038 	ldr	r2, [pc, #56]	; 800288e0 <pic_init+0x7c>
800288a4:	e51b3008 	ldr	r3, [fp, #-8]
800288a8:	e59f1034 	ldr	r1, [pc, #52]	; 800288e4 <pic_init+0x80>
800288ac:	e7821103 	str	r1, [r2, r3, lsl #2]
800288b0:	e51b3008 	ldr	r3, [fp, #-8]
800288b4:	e2833001 	add	r3, r3, #1
800288b8:	e50b3008 	str	r3, [fp, #-8]
800288bc:	e51b3008 	ldr	r3, [fp, #-8]
800288c0:	e353001f 	cmp	r3, #31
800288c4:	dafffff5 	ble	800288a0 <pic_init+0x3c>
800288c8:	e1a00000 	nop			; (mov r0, r0)
800288cc:	e1a00000 	nop			; (mov r0, r0)
800288d0:	e28bd000 	add	sp, fp, #0
800288d4:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
800288d8:	e12fff1e 	bx	lr
800288dc:	800af89c 	.word	0x800af89c
800288e0:	800af8a0 	.word	0x800af8a0
800288e4:	80028834 	.word	0x80028834

800288e8 <pic_enable>:
800288e8:	e92d4800 	push	{fp, lr}
800288ec:	e28db004 	add	fp, sp, #4
800288f0:	e24dd008 	sub	sp, sp, #8
800288f4:	e50b0008 	str	r0, [fp, #-8]
800288f8:	e50b100c 	str	r1, [fp, #-12]
800288fc:	e51b3008 	ldr	r3, [fp, #-8]
80028900:	e3530000 	cmp	r3, #0
80028904:	ba000002 	blt	80028914 <pic_enable+0x2c>
80028908:	e51b3008 	ldr	r3, [fp, #-8]
8002890c:	e353001f 	cmp	r3, #31
80028910:	da000001 	ble	8002891c <pic_enable+0x34>
80028914:	e59f0038 	ldr	r0, [pc, #56]	; 80028954 <pic_enable+0x6c>
80028918:	ebffe47b 	bl	80021b0c <panic>
8002891c:	e59f1034 	ldr	r1, [pc, #52]	; 80028958 <pic_enable+0x70>
80028920:	e51b3008 	ldr	r3, [fp, #-8]
80028924:	e51b200c 	ldr	r2, [fp, #-12]
80028928:	e7812103 	str	r2, [r1, r3, lsl #2]
8002892c:	e3a02001 	mov	r2, #1
80028930:	e51b3008 	ldr	r3, [fp, #-8]
80028934:	e1a02312 	lsl	r2, r2, r3
80028938:	e59f301c 	ldr	r3, [pc, #28]	; 8002895c <pic_enable+0x74>
8002893c:	e5933000 	ldr	r3, [r3]
80028940:	e2833010 	add	r3, r3, #16
80028944:	e5832000 	str	r2, [r3]
80028948:	e1a00000 	nop			; (mov r0, r0)
8002894c:	e24bd004 	sub	sp, fp, #4
80028950:	e8bd8800 	pop	{fp, pc}
80028954:	80029874 	.word	0x80029874
80028958:	800af8a0 	.word	0x800af8a0
8002895c:	800af89c 	.word	0x800af89c

80028960 <pic_disable>:
80028960:	e92d4800 	push	{fp, lr}
80028964:	e28db004 	add	fp, sp, #4
80028968:	e24dd008 	sub	sp, sp, #8
8002896c:	e50b0008 	str	r0, [fp, #-8]
80028970:	e51b3008 	ldr	r3, [fp, #-8]
80028974:	e3530000 	cmp	r3, #0
80028978:	ba000002 	blt	80028988 <pic_disable+0x28>
8002897c:	e51b3008 	ldr	r3, [fp, #-8]
80028980:	e353001f 	cmp	r3, #31
80028984:	da000001 	ble	80028990 <pic_disable+0x30>
80028988:	e59f0038 	ldr	r0, [pc, #56]	; 800289c8 <pic_disable+0x68>
8002898c:	ebffe45e 	bl	80021b0c <panic>
80028990:	e3a02001 	mov	r2, #1
80028994:	e51b3008 	ldr	r3, [fp, #-8]
80028998:	e1a02312 	lsl	r2, r2, r3
8002899c:	e59f3028 	ldr	r3, [pc, #40]	; 800289cc <pic_disable+0x6c>
800289a0:	e5933000 	ldr	r3, [r3]
800289a4:	e2833014 	add	r3, r3, #20
800289a8:	e5832000 	str	r2, [r3]
800289ac:	e59f201c 	ldr	r2, [pc, #28]	; 800289d0 <pic_disable+0x70>
800289b0:	e51b3008 	ldr	r3, [fp, #-8]
800289b4:	e59f1018 	ldr	r1, [pc, #24]	; 800289d4 <pic_disable+0x74>
800289b8:	e7821103 	str	r1, [r2, r3, lsl #2]
800289bc:	e1a00000 	nop			; (mov r0, r0)
800289c0:	e24bd004 	sub	sp, fp, #4
800289c4:	e8bd8800 	pop	{fp, pc}
800289c8:	80029874 	.word	0x80029874
800289cc:	800af89c 	.word	0x800af89c
800289d0:	800af8a0 	.word	0x800af8a0
800289d4:	80028834 	.word	0x80028834

800289d8 <pic_dispatch>:
800289d8:	e92d4800 	push	{fp, lr}
800289dc:	e28db004 	add	fp, sp, #4
800289e0:	e24dd010 	sub	sp, sp, #16
800289e4:	e50b0010 	str	r0, [fp, #-16]
800289e8:	e59f3080 	ldr	r3, [pc, #128]	; 80028a70 <pic_dispatch+0x98>
800289ec:	e5933000 	ldr	r3, [r3]
800289f0:	e5933000 	ldr	r3, [r3]
800289f4:	e50b300c 	str	r3, [fp, #-12]
800289f8:	e3a03000 	mov	r3, #0
800289fc:	e50b3008 	str	r3, [fp, #-8]
80028a00:	ea000010 	b	80028a48 <pic_dispatch+0x70>
80028a04:	e3a02001 	mov	r2, #1
80028a08:	e51b3008 	ldr	r3, [fp, #-8]
80028a0c:	e1a03312 	lsl	r3, r2, r3
80028a10:	e1a02003 	mov	r2, r3
80028a14:	e51b300c 	ldr	r3, [fp, #-12]
80028a18:	e0033002 	and	r3, r3, r2
80028a1c:	e3530000 	cmp	r3, #0
80028a20:	0a000005 	beq	80028a3c <pic_dispatch+0x64>
80028a24:	e59f2048 	ldr	r2, [pc, #72]	; 80028a74 <pic_dispatch+0x9c>
80028a28:	e51b3008 	ldr	r3, [fp, #-8]
80028a2c:	e7923103 	ldr	r3, [r2, r3, lsl #2]
80028a30:	e51b1008 	ldr	r1, [fp, #-8]
80028a34:	e51b0010 	ldr	r0, [fp, #-16]
80028a38:	e12fff33 	blx	r3
80028a3c:	e51b3008 	ldr	r3, [fp, #-8]
80028a40:	e2833001 	add	r3, r3, #1
80028a44:	e50b3008 	str	r3, [fp, #-8]
80028a48:	e51b3008 	ldr	r3, [fp, #-8]
80028a4c:	e353001f 	cmp	r3, #31
80028a50:	daffffeb 	ble	80028a04 <pic_dispatch+0x2c>
80028a54:	e59f3014 	ldr	r3, [pc, #20]	; 80028a70 <pic_dispatch+0x98>
80028a58:	e5933000 	ldr	r3, [r3]
80028a5c:	e5933000 	ldr	r3, [r3]
80028a60:	e50b300c 	str	r3, [fp, #-12]
80028a64:	e1a00000 	nop			; (mov r0, r0)
80028a68:	e24bd004 	sub	sp, fp, #4
80028a6c:	e8bd8800 	pop	{fp, pc}
80028a70:	800af89c 	.word	0x800af89c
80028a74:	800af8a0 	.word	0x800af8a0

80028a78 <ack_timer>:
80028a78:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
80028a7c:	e28db000 	add	fp, sp, #0
80028a80:	e24dd00c 	sub	sp, sp, #12
80028a84:	e59f3020 	ldr	r3, [pc, #32]	; 80028aac <ack_timer+0x34>
80028a88:	e50b3008 	str	r3, [fp, #-8]
80028a8c:	e51b3008 	ldr	r3, [fp, #-8]
80028a90:	e283300c 	add	r3, r3, #12
80028a94:	e3a02001 	mov	r2, #1
80028a98:	e5832000 	str	r2, [r3]
80028a9c:	e1a00000 	nop			; (mov r0, r0)
80028aa0:	e28bd000 	add	sp, fp, #0
80028aa4:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
80028aa8:	e12fff1e 	bx	lr
80028aac:	901e2000 	.word	0x901e2000

80028ab0 <timer_init>:
80028ab0:	e92d4800 	push	{fp, lr}
80028ab4:	e28db004 	add	fp, sp, #4
80028ab8:	e24dd010 	sub	sp, sp, #16
80028abc:	e50b0010 	str	r0, [fp, #-16]
80028ac0:	e59f3050 	ldr	r3, [pc, #80]	; 80028b18 <timer_init+0x68>
80028ac4:	e50b3008 	str	r3, [fp, #-8]
80028ac8:	e59f104c 	ldr	r1, [pc, #76]	; 80028b1c <timer_init+0x6c>
80028acc:	e59f004c 	ldr	r0, [pc, #76]	; 80028b20 <timer_init+0x70>
80028ad0:	ebfff4ba 	bl	80025dc0 <initlock>
80028ad4:	e51b1010 	ldr	r1, [fp, #-16]
80028ad8:	e59f0044 	ldr	r0, [pc, #68]	; 80028b24 <timer_init+0x74>
80028adc:	eb000109 	bl	80028f08 <__divsi3>
80028ae0:	e1a03000 	mov	r3, r0
80028ae4:	e1a02003 	mov	r2, r3
80028ae8:	e51b3008 	ldr	r3, [fp, #-8]
80028aec:	e5832000 	str	r2, [r3]
80028af0:	e51b3008 	ldr	r3, [fp, #-8]
80028af4:	e2833008 	add	r3, r3, #8
80028af8:	e3a020e2 	mov	r2, #226	; 0xe2
80028afc:	e5832000 	str	r2, [r3]
80028b00:	e59f1020 	ldr	r1, [pc, #32]	; 80028b28 <timer_init+0x78>
80028b04:	e3a00004 	mov	r0, #4
80028b08:	ebffff76 	bl	800288e8 <pic_enable>
80028b0c:	e1a00000 	nop			; (mov r0, r0)
80028b10:	e24bd004 	sub	sp, fp, #4
80028b14:	e8bd8800 	pop	{fp, pc}
80028b18:	901e2000 	.word	0x901e2000
80028b1c:	80029890 	.word	0x80029890
80028b20:	800af920 	.word	0x800af920
80028b24:	000f4240 	.word	0x000f4240
80028b28:	80028b2c 	.word	0x80028b2c

80028b2c <isr_timer>:
80028b2c:	e92d4800 	push	{fp, lr}
80028b30:	e28db004 	add	fp, sp, #4
80028b34:	e24dd008 	sub	sp, sp, #8
80028b38:	e50b0008 	str	r0, [fp, #-8]
80028b3c:	e50b100c 	str	r1, [fp, #-12]
80028b40:	e59f0034 	ldr	r0, [pc, #52]	; 80028b7c <isr_timer+0x50>
80028b44:	ebfff4af 	bl	80025e08 <acquire>
80028b48:	e59f3030 	ldr	r3, [pc, #48]	; 80028b80 <isr_timer+0x54>
80028b4c:	e5933000 	ldr	r3, [r3]
80028b50:	e2833001 	add	r3, r3, #1
80028b54:	e59f2024 	ldr	r2, [pc, #36]	; 80028b80 <isr_timer+0x54>
80028b58:	e5823000 	str	r3, [r2]
80028b5c:	e59f001c 	ldr	r0, [pc, #28]	; 80028b80 <isr_timer+0x54>
80028b60:	ebfff3d9 	bl	80025acc <wakeup>
80028b64:	e59f0010 	ldr	r0, [pc, #16]	; 80028b7c <isr_timer+0x50>
80028b68:	ebfff4b1 	bl	80025e34 <release>
80028b6c:	ebffffc1 	bl	80028a78 <ack_timer>
80028b70:	e1a00000 	nop			; (mov r0, r0)
80028b74:	e24bd004 	sub	sp, fp, #4
80028b78:	e8bd8800 	pop	{fp, pc}
80028b7c:	800af920 	.word	0x800af920
80028b80:	800af954 	.word	0x800af954

80028b84 <micro_delay>:
80028b84:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
80028b88:	e28db000 	add	fp, sp, #0
80028b8c:	e24dd014 	sub	sp, sp, #20
80028b90:	e50b0010 	str	r0, [fp, #-16]
80028b94:	e59f3054 	ldr	r3, [pc, #84]	; 80028bf0 <micro_delay+0x6c>
80028b98:	e50b3008 	str	r3, [fp, #-8]
80028b9c:	e51b3008 	ldr	r3, [fp, #-8]
80028ba0:	e2833008 	add	r3, r3, #8
80028ba4:	e3a02082 	mov	r2, #130	; 0x82
80028ba8:	e5832000 	str	r2, [r3]
80028bac:	e51b2010 	ldr	r2, [fp, #-16]
80028bb0:	e51b3008 	ldr	r3, [fp, #-8]
80028bb4:	e5832000 	str	r2, [r3]
80028bb8:	e1a00000 	nop			; (mov r0, r0)
80028bbc:	e51b3008 	ldr	r3, [fp, #-8]
80028bc0:	e2833004 	add	r3, r3, #4
80028bc4:	e5933000 	ldr	r3, [r3]
80028bc8:	e3530000 	cmp	r3, #0
80028bcc:	cafffffa 	bgt	80028bbc <micro_delay+0x38>
80028bd0:	e51b3008 	ldr	r3, [fp, #-8]
80028bd4:	e2833008 	add	r3, r3, #8
80028bd8:	e3a02000 	mov	r2, #0
80028bdc:	e5832000 	str	r2, [r3]
80028be0:	e1a00000 	nop			; (mov r0, r0)
80028be4:	e28bd000 	add	sp, fp, #0
80028be8:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
80028bec:	e12fff1e 	bx	lr
80028bf0:	901e2020 	.word	0x901e2020

80028bf4 <uart_init>:
80028bf4:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
80028bf8:	e28db000 	add	fp, sp, #0
80028bfc:	e24dd014 	sub	sp, sp, #20
80028c00:	e50b0010 	str	r0, [fp, #-16]
80028c04:	e59f20a4 	ldr	r2, [pc, #164]	; 80028cb0 <uart_init+0xbc>
80028c08:	e51b3010 	ldr	r3, [fp, #-16]
80028c0c:	e5823000 	str	r3, [r2]
80028c10:	e59f3098 	ldr	r3, [pc, #152]	; 80028cb0 <uart_init+0xbc>
80028c14:	e5933000 	ldr	r3, [r3]
80028c18:	e2833024 	add	r3, r3, #36	; 0x24
80028c1c:	e3a0204e 	mov	r2, #78	; 0x4e
80028c20:	e5832000 	str	r2, [r3]
80028c24:	e3a03c96 	mov	r3, #38400	; 0x9600
80028c28:	e50b3008 	str	r3, [fp, #-8]
80028c2c:	e51b3008 	ldr	r3, [fp, #-8]
80028c30:	e2833e96 	add	r3, r3, #2400	; 0x960
80028c34:	e1a02103 	lsl	r2, r3, #2
80028c38:	e59f3070 	ldr	r3, [pc, #112]	; 80028cb0 <uart_init+0xbc>
80028c3c:	e5933000 	ldr	r3, [r3]
80028c40:	e2833028 	add	r3, r3, #40	; 0x28
80028c44:	e59f1068 	ldr	r1, [pc, #104]	; 80028cb4 <uart_init+0xc0>
80028c48:	e0821291 	umull	r1, r2, r1, r2
80028c4c:	e1a025a2 	lsr	r2, r2, #11
80028c50:	e5832000 	str	r2, [r3]
80028c54:	e59f3054 	ldr	r3, [pc, #84]	; 80028cb0 <uart_init+0xbc>
80028c58:	e5933000 	ldr	r3, [r3]
80028c5c:	e2833030 	add	r3, r3, #48	; 0x30
80028c60:	e5933000 	ldr	r3, [r3]
80028c64:	e59f2044 	ldr	r2, [pc, #68]	; 80028cb0 <uart_init+0xbc>
80028c68:	e5922000 	ldr	r2, [r2]
80028c6c:	e2822030 	add	r2, r2, #48	; 0x30
80028c70:	e3833c03 	orr	r3, r3, #768	; 0x300
80028c74:	e3833001 	orr	r3, r3, #1
80028c78:	e5823000 	str	r3, [r2]
80028c7c:	e59f302c 	ldr	r3, [pc, #44]	; 80028cb0 <uart_init+0xbc>
80028c80:	e5933000 	ldr	r3, [r3]
80028c84:	e283302c 	add	r3, r3, #44	; 0x2c
80028c88:	e5932000 	ldr	r2, [r3]
80028c8c:	e59f301c 	ldr	r3, [pc, #28]	; 80028cb0 <uart_init+0xbc>
80028c90:	e5933000 	ldr	r3, [r3]
80028c94:	e283302c 	add	r3, r3, #44	; 0x2c
80028c98:	e3822010 	orr	r2, r2, #16
80028c9c:	e5832000 	str	r2, [r3]
80028ca0:	e1a00000 	nop			; (mov r0, r0)
80028ca4:	e28bd000 	add	sp, fp, #0
80028ca8:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
80028cac:	e12fff1e 	bx	lr
80028cb0:	800af958 	.word	0x800af958
80028cb4:	1b4e81b5 	.word	0x1b4e81b5

80028cb8 <uart_enable_rx>:
80028cb8:	e92d4800 	push	{fp, lr}
80028cbc:	e28db004 	add	fp, sp, #4
80028cc0:	e59f3020 	ldr	r3, [pc, #32]	; 80028ce8 <uart_enable_rx+0x30>
80028cc4:	e5933000 	ldr	r3, [r3]
80028cc8:	e2833038 	add	r3, r3, #56	; 0x38
80028ccc:	e3a02010 	mov	r2, #16
80028cd0:	e5832000 	str	r2, [r3]
80028cd4:	e59f1010 	ldr	r1, [pc, #16]	; 80028cec <uart_enable_rx+0x34>
80028cd8:	e3a0000c 	mov	r0, #12
80028cdc:	ebffff01 	bl	800288e8 <pic_enable>
80028ce0:	e1a00000 	nop			; (mov r0, r0)
80028ce4:	e8bd8800 	pop	{fp, pc}
80028ce8:	800af958 	.word	0x800af958
80028cec:	80028d94 	.word	0x80028d94

80028cf0 <uartputc>:
80028cf0:	e92d4800 	push	{fp, lr}
80028cf4:	e28db004 	add	fp, sp, #4
80028cf8:	e24dd008 	sub	sp, sp, #8
80028cfc:	e50b0008 	str	r0, [fp, #-8]
80028d00:	ea000001 	b	80028d0c <uartputc+0x1c>
80028d04:	e3a0000a 	mov	r0, #10
80028d08:	ebffff9d 	bl	80028b84 <micro_delay>
80028d0c:	e59f3030 	ldr	r3, [pc, #48]	; 80028d44 <uartputc+0x54>
80028d10:	e5933000 	ldr	r3, [r3]
80028d14:	e2833018 	add	r3, r3, #24
80028d18:	e5933000 	ldr	r3, [r3]
80028d1c:	e2033020 	and	r3, r3, #32
80028d20:	e3530000 	cmp	r3, #0
80028d24:	1afffff6 	bne	80028d04 <uartputc+0x14>
80028d28:	e59f3014 	ldr	r3, [pc, #20]	; 80028d44 <uartputc+0x54>
80028d2c:	e5933000 	ldr	r3, [r3]
80028d30:	e51b2008 	ldr	r2, [fp, #-8]
80028d34:	e5832000 	str	r2, [r3]
80028d38:	e1a00000 	nop			; (mov r0, r0)
80028d3c:	e24bd004 	sub	sp, fp, #4
80028d40:	e8bd8800 	pop	{fp, pc}
80028d44:	800af958 	.word	0x800af958

80028d48 <uartgetc>:
80028d48:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
80028d4c:	e28db000 	add	fp, sp, #0
80028d50:	e59f3038 	ldr	r3, [pc, #56]	; 80028d90 <uartgetc+0x48>
80028d54:	e5933000 	ldr	r3, [r3]
80028d58:	e2833018 	add	r3, r3, #24
80028d5c:	e5933000 	ldr	r3, [r3]
80028d60:	e2033010 	and	r3, r3, #16
80028d64:	e3530000 	cmp	r3, #0
80028d68:	0a000001 	beq	80028d74 <uartgetc+0x2c>
80028d6c:	e3e03000 	mvn	r3, #0
80028d70:	ea000002 	b	80028d80 <uartgetc+0x38>
80028d74:	e59f3014 	ldr	r3, [pc, #20]	; 80028d90 <uartgetc+0x48>
80028d78:	e5933000 	ldr	r3, [r3]
80028d7c:	e5933000 	ldr	r3, [r3]
80028d80:	e1a00003 	mov	r0, r3
80028d84:	e28bd000 	add	sp, fp, #0
80028d88:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
80028d8c:	e12fff1e 	bx	lr
80028d90:	800af958 	.word	0x800af958

80028d94 <isr_uart>:
80028d94:	e92d4800 	push	{fp, lr}
80028d98:	e28db004 	add	fp, sp, #4
80028d9c:	e24dd008 	sub	sp, sp, #8
80028da0:	e50b0008 	str	r0, [fp, #-8]
80028da4:	e50b100c 	str	r1, [fp, #-12]
80028da8:	e59f303c 	ldr	r3, [pc, #60]	; 80028dec <isr_uart+0x58>
80028dac:	e5933000 	ldr	r3, [r3]
80028db0:	e2833040 	add	r3, r3, #64	; 0x40
80028db4:	e5933000 	ldr	r3, [r3]
80028db8:	e2033010 	and	r3, r3, #16
80028dbc:	e3530000 	cmp	r3, #0
80028dc0:	0a000001 	beq	80028dcc <isr_uart+0x38>
80028dc4:	e59f0024 	ldr	r0, [pc, #36]	; 80028df0 <isr_uart+0x5c>
80028dc8:	ebffe3c9 	bl	80021cf4 <consoleintr>
80028dcc:	e59f3018 	ldr	r3, [pc, #24]	; 80028dec <isr_uart+0x58>
80028dd0:	e5933000 	ldr	r3, [r3]
80028dd4:	e2833044 	add	r3, r3, #68	; 0x44
80028dd8:	e3a02030 	mov	r2, #48	; 0x30
80028ddc:	e5832000 	str	r2, [r3]
80028de0:	e1a00000 	nop			; (mov r0, r0)
80028de4:	e24bd004 	sub	sp, fp, #4
80028de8:	e8bd8800 	pop	{fp, pc}
80028dec:	800af958 	.word	0x800af958
80028df0:	80028d48 	.word	0x80028d48

80028df4 <__udivsi3>:
80028df4:	e2512001 	subs	r2, r1, #1
80028df8:	012fff1e 	bxeq	lr
80028dfc:	3a000036 	bcc	80028edc <__udivsi3+0xe8>
80028e00:	e1500001 	cmp	r0, r1
80028e04:	9a000022 	bls	80028e94 <__udivsi3+0xa0>
80028e08:	e1110002 	tst	r1, r2
80028e0c:	0a000023 	beq	80028ea0 <__udivsi3+0xac>
80028e10:	e311020e 	tst	r1, #-536870912	; 0xe0000000
80028e14:	01a01181 	lsleq	r1, r1, #3
80028e18:	03a03008 	moveq	r3, #8
80028e1c:	13a03001 	movne	r3, #1
80028e20:	e3510201 	cmp	r1, #268435456	; 0x10000000
80028e24:	31510000 	cmpcc	r1, r0
80028e28:	31a01201 	lslcc	r1, r1, #4
80028e2c:	31a03203 	lslcc	r3, r3, #4
80028e30:	3afffffa 	bcc	80028e20 <__udivsi3+0x2c>
80028e34:	e3510102 	cmp	r1, #-2147483648	; 0x80000000
80028e38:	31510000 	cmpcc	r1, r0
80028e3c:	31a01081 	lslcc	r1, r1, #1
80028e40:	31a03083 	lslcc	r3, r3, #1
80028e44:	3afffffa 	bcc	80028e34 <__udivsi3+0x40>
80028e48:	e3a02000 	mov	r2, #0
80028e4c:	e1500001 	cmp	r0, r1
80028e50:	20400001 	subcs	r0, r0, r1
80028e54:	21822003 	orrcs	r2, r2, r3
80028e58:	e15000a1 	cmp	r0, r1, lsr #1
80028e5c:	204000a1 	subcs	r0, r0, r1, lsr #1
80028e60:	218220a3 	orrcs	r2, r2, r3, lsr #1
80028e64:	e1500121 	cmp	r0, r1, lsr #2
80028e68:	20400121 	subcs	r0, r0, r1, lsr #2
80028e6c:	21822123 	orrcs	r2, r2, r3, lsr #2
80028e70:	e15001a1 	cmp	r0, r1, lsr #3
80028e74:	204001a1 	subcs	r0, r0, r1, lsr #3
80028e78:	218221a3 	orrcs	r2, r2, r3, lsr #3
80028e7c:	e3500000 	cmp	r0, #0
80028e80:	11b03223 	lsrsne	r3, r3, #4
80028e84:	11a01221 	lsrne	r1, r1, #4
80028e88:	1affffef 	bne	80028e4c <__udivsi3+0x58>
80028e8c:	e1a00002 	mov	r0, r2
80028e90:	e12fff1e 	bx	lr
80028e94:	03a00001 	moveq	r0, #1
80028e98:	13a00000 	movne	r0, #0
80028e9c:	e12fff1e 	bx	lr
80028ea0:	e3510801 	cmp	r1, #65536	; 0x10000
80028ea4:	21a01821 	lsrcs	r1, r1, #16
80028ea8:	23a02010 	movcs	r2, #16
80028eac:	33a02000 	movcc	r2, #0
80028eb0:	e3510c01 	cmp	r1, #256	; 0x100
80028eb4:	21a01421 	lsrcs	r1, r1, #8
80028eb8:	22822008 	addcs	r2, r2, #8
80028ebc:	e3510010 	cmp	r1, #16
80028ec0:	21a01221 	lsrcs	r1, r1, #4
80028ec4:	22822004 	addcs	r2, r2, #4
80028ec8:	e3510004 	cmp	r1, #4
80028ecc:	82822003 	addhi	r2, r2, #3
80028ed0:	908220a1 	addls	r2, r2, r1, lsr #1
80028ed4:	e1a00230 	lsr	r0, r0, r2
80028ed8:	e12fff1e 	bx	lr
80028edc:	e3500000 	cmp	r0, #0
80028ee0:	13e00000 	mvnne	r0, #0
80028ee4:	ea000059 	b	80029050 <__aeabi_idiv0>

80028ee8 <__aeabi_uidivmod>:
80028ee8:	e3510000 	cmp	r1, #0
80028eec:	0afffffa 	beq	80028edc <__udivsi3+0xe8>
80028ef0:	e92d4003 	push	{r0, r1, lr}
80028ef4:	ebffffbe 	bl	80028df4 <__udivsi3>
80028ef8:	e8bd4006 	pop	{r1, r2, lr}
80028efc:	e0030092 	mul	r3, r2, r0
80028f00:	e0411003 	sub	r1, r1, r3
80028f04:	e12fff1e 	bx	lr

80028f08 <__divsi3>:
80028f08:	e3510000 	cmp	r1, #0
80028f0c:	0a000043 	beq	80029020 <.divsi3_skip_div0_test+0x110>

80028f10 <.divsi3_skip_div0_test>:
80028f10:	e020c001 	eor	ip, r0, r1
80028f14:	42611000 	rsbmi	r1, r1, #0
80028f18:	e2512001 	subs	r2, r1, #1
80028f1c:	0a000027 	beq	80028fc0 <.divsi3_skip_div0_test+0xb0>
80028f20:	e1b03000 	movs	r3, r0
80028f24:	42603000 	rsbmi	r3, r0, #0
80028f28:	e1530001 	cmp	r3, r1
80028f2c:	9a000026 	bls	80028fcc <.divsi3_skip_div0_test+0xbc>
80028f30:	e1110002 	tst	r1, r2
80028f34:	0a000028 	beq	80028fdc <.divsi3_skip_div0_test+0xcc>
80028f38:	e311020e 	tst	r1, #-536870912	; 0xe0000000
80028f3c:	01a01181 	lsleq	r1, r1, #3
80028f40:	03a02008 	moveq	r2, #8
80028f44:	13a02001 	movne	r2, #1
80028f48:	e3510201 	cmp	r1, #268435456	; 0x10000000
80028f4c:	31510003 	cmpcc	r1, r3
80028f50:	31a01201 	lslcc	r1, r1, #4
80028f54:	31a02202 	lslcc	r2, r2, #4
80028f58:	3afffffa 	bcc	80028f48 <.divsi3_skip_div0_test+0x38>
80028f5c:	e3510102 	cmp	r1, #-2147483648	; 0x80000000
80028f60:	31510003 	cmpcc	r1, r3
80028f64:	31a01081 	lslcc	r1, r1, #1
80028f68:	31a02082 	lslcc	r2, r2, #1
80028f6c:	3afffffa 	bcc	80028f5c <.divsi3_skip_div0_test+0x4c>
80028f70:	e3a00000 	mov	r0, #0
80028f74:	e1530001 	cmp	r3, r1
80028f78:	20433001 	subcs	r3, r3, r1
80028f7c:	21800002 	orrcs	r0, r0, r2
80028f80:	e15300a1 	cmp	r3, r1, lsr #1
80028f84:	204330a1 	subcs	r3, r3, r1, lsr #1
80028f88:	218000a2 	orrcs	r0, r0, r2, lsr #1
80028f8c:	e1530121 	cmp	r3, r1, lsr #2
80028f90:	20433121 	subcs	r3, r3, r1, lsr #2
80028f94:	21800122 	orrcs	r0, r0, r2, lsr #2
80028f98:	e15301a1 	cmp	r3, r1, lsr #3
80028f9c:	204331a1 	subcs	r3, r3, r1, lsr #3
80028fa0:	218001a2 	orrcs	r0, r0, r2, lsr #3
80028fa4:	e3530000 	cmp	r3, #0
80028fa8:	11b02222 	lsrsne	r2, r2, #4
80028fac:	11a01221 	lsrne	r1, r1, #4
80028fb0:	1affffef 	bne	80028f74 <.divsi3_skip_div0_test+0x64>
80028fb4:	e35c0000 	cmp	ip, #0
80028fb8:	42600000 	rsbmi	r0, r0, #0
80028fbc:	e12fff1e 	bx	lr
80028fc0:	e13c0000 	teq	ip, r0
80028fc4:	42600000 	rsbmi	r0, r0, #0
80028fc8:	e12fff1e 	bx	lr
80028fcc:	33a00000 	movcc	r0, #0
80028fd0:	01a00fcc 	asreq	r0, ip, #31
80028fd4:	03800001 	orreq	r0, r0, #1
80028fd8:	e12fff1e 	bx	lr
80028fdc:	e3510801 	cmp	r1, #65536	; 0x10000
80028fe0:	21a01821 	lsrcs	r1, r1, #16
80028fe4:	23a02010 	movcs	r2, #16
80028fe8:	33a02000 	movcc	r2, #0
80028fec:	e3510c01 	cmp	r1, #256	; 0x100
80028ff0:	21a01421 	lsrcs	r1, r1, #8
80028ff4:	22822008 	addcs	r2, r2, #8
80028ff8:	e3510010 	cmp	r1, #16
80028ffc:	21a01221 	lsrcs	r1, r1, #4
80029000:	22822004 	addcs	r2, r2, #4
80029004:	e3510004 	cmp	r1, #4
80029008:	82822003 	addhi	r2, r2, #3
8002900c:	908220a1 	addls	r2, r2, r1, lsr #1
80029010:	e35c0000 	cmp	ip, #0
80029014:	e1a00233 	lsr	r0, r3, r2
80029018:	42600000 	rsbmi	r0, r0, #0
8002901c:	e12fff1e 	bx	lr
80029020:	e3500000 	cmp	r0, #0
80029024:	c3e00102 	mvngt	r0, #-2147483648	; 0x80000000
80029028:	b3a00102 	movlt	r0, #-2147483648	; 0x80000000
8002902c:	ea000007 	b	80029050 <__aeabi_idiv0>

80029030 <__aeabi_idivmod>:
80029030:	e3510000 	cmp	r1, #0
80029034:	0afffff9 	beq	80029020 <.divsi3_skip_div0_test+0x110>
80029038:	e92d4003 	push	{r0, r1, lr}
8002903c:	ebffffb3 	bl	80028f10 <.divsi3_skip_div0_test>
80029040:	e8bd4006 	pop	{r1, r2, lr}
80029044:	e0030092 	mul	r3, r2, r0
80029048:	e0411003 	sub	r1, r1, r3
8002904c:	e12fff1e 	bx	lr

80029050 <__aeabi_idiv0>:
80029050:	e12fff1e 	bx	lr
