
kernel.elf:     file format elf32-littlearm


Disassembly of section .start_sec:

00010000 <_start>:
   10000:	e59f1030 	ldr	r1, [pc, #48]	@ 10038 <jump_stack+0x10>
   10004:	e59f2030 	ldr	r2, [pc, #48]	@ 1003c <jump_stack+0x14>
   10008:	e3a03000 	mov	r3, #0
   1000c:	e1510002 	cmp	r1, r2
   10010:	b8a10008 	stmialt	r1!, {r3}
   10014:	bafffffc 	blt	1000c <_start+0xc>
   10018:	e32ff0d3 	msr	CPSR_fsxc, #211	@ 0xd3
   1001c:	e59fd01c 	ldr	sp, [pc, #28]	@ 10040 <jump_stack+0x18>
   10020:	eb0000f9 	bl	1040c <start>
   10024:	eafffffe 	b	10024 <_start+0x24>

00010028 <jump_stack>:
   10028:	e1a0000d 	mov	r0, sp
   1002c:	e2800102 	add	r0, r0, #-2147483648	@ 0x80000000
   10030:	e1a0d000 	mov	sp, r0
   10034:	e1a0f00e 	mov	pc, lr
   10038:	00010570 	.word	0x00010570
   1003c:	00019000 	.word	0x00019000
   10040:	00012000 	.word	0x00012000

00010044 <_uart_putc>:
   10044:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
   10048:	e28db000 	add	fp, sp, #0
   1004c:	e24dd014 	sub	sp, sp, #20
   10050:	e50b0010 	str	r0, [fp, #-16]
   10054:	e59f3020 	ldr	r3, [pc, #32]	@ 1007c <_uart_putc+0x38>
   10058:	e50b3008 	str	r3, [fp, #-8]
   1005c:	e51b3010 	ldr	r3, [fp, #-16]
   10060:	e6ef2073 	uxtb	r2, r3
   10064:	e51b3008 	ldr	r3, [fp, #-8]
   10068:	e5c32000 	strb	r2, [r3]
   1006c:	e1a00000 	nop			@ (mov r0, r0)
   10070:	e28bd000 	add	sp, fp, #0
   10074:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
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
   100c0:	e1a00000 	nop			@ (mov r0, r0)
   100c4:	e1a00000 	nop			@ (mov r0, r0)
   100c8:	e24bd004 	sub	sp, fp, #4
   100cc:	e8bd8800 	pop	{fp, pc}

000100d0 <_putint>:
   100d0:	e92d4800 	push	{fp, lr}
   100d4:	e28db004 	add	fp, sp, #4
   100d8:	e24dd018 	sub	sp, sp, #24
   100dc:	e50b0010 	str	r0, [fp, #-16]
   100e0:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
   100e4:	e50b2018 	str	r2, [fp, #-24]	@ 0xffffffe8
   100e8:	e59f307c 	ldr	r3, [pc, #124]	@ 1016c <_putint+0x9c>
   100ec:	e50b300c 	str	r3, [fp, #-12]
   100f0:	e51b3010 	ldr	r3, [fp, #-16]
   100f4:	e3530000 	cmp	r3, #0
   100f8:	0a000001 	beq	10104 <_putint+0x34>
   100fc:	e51b0010 	ldr	r0, [fp, #-16]
   10100:	ebffffde 	bl	10080 <_puts>
   10104:	e3a0301c 	mov	r3, #28
   10108:	e50b3008 	str	r3, [fp, #-8]
   1010c:	ea00000b 	b	10140 <_putint+0x70>
   10110:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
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
   1014c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
   10150:	e3530000 	cmp	r3, #0
   10154:	0a000001 	beq	10160 <_putint+0x90>
   10158:	e51b0018 	ldr	r0, [fp, #-24]	@ 0xffffffe8
   1015c:	ebffffc7 	bl	10080 <_puts>
   10160:	e1a00000 	nop			@ (mov r0, r0)
   10164:	e24bd004 	sub	sp, fp, #4
   10168:	e8bd8800 	pop	{fp, pc}
   1016c:	000104f8 	.word	0x000104f8

00010170 <get_pde>:
   10170:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
   10174:	e28db000 	add	fp, sp, #0
   10178:	e24dd00c 	sub	sp, sp, #12
   1017c:	e50b0008 	str	r0, [fp, #-8]
   10180:	e51b3008 	ldr	r3, [fp, #-8]
   10184:	e1a03a23 	lsr	r3, r3, #20
   10188:	e50b3008 	str	r3, [fp, #-8]
   1018c:	e59f3020 	ldr	r3, [pc, #32]	@ 101b4 <get_pde+0x44>
   10190:	e5932000 	ldr	r2, [r3]
   10194:	e51b3008 	ldr	r3, [fp, #-8]
   10198:	e1a03103 	lsl	r3, r3, #2
   1019c:	e0823003 	add	r3, r2, r3
   101a0:	e5933000 	ldr	r3, [r3]
   101a4:	e1a00003 	mov	r0, r3
   101a8:	e28bd000 	add	sp, fp, #0
   101ac:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
   101b0:	e12fff1e 	bx	lr
   101b4:	00010568 	.word	0x00010568

000101b8 <set_bootpgtbl>:
   101b8:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
   101bc:	e28db000 	add	fp, sp, #0
   101c0:	e24dd01c 	sub	sp, sp, #28
   101c4:	e50b0010 	str	r0, [fp, #-16]
   101c8:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
   101cc:	e50b2018 	str	r2, [fp, #-24]	@ 0xffffffe8
   101d0:	e50b301c 	str	r3, [fp, #-28]	@ 0xffffffe4
   101d4:	e51b3010 	ldr	r3, [fp, #-16]
   101d8:	e1a03a23 	lsr	r3, r3, #20
   101dc:	e50b3010 	str	r3, [fp, #-16]
   101e0:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
   101e4:	e1a03a23 	lsr	r3, r3, #20
   101e8:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
   101ec:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
   101f0:	e1a03a23 	lsr	r3, r3, #20
   101f4:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
   101f8:	e3a03000 	mov	r3, #0
   101fc:	e50b300c 	str	r3, [fp, #-12]
   10200:	ea000029 	b	102ac <set_bootpgtbl+0xf4>
   10204:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
   10208:	e1a03a03 	lsl	r3, r3, #20
   1020c:	e50b3008 	str	r3, [fp, #-8]
   10210:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
   10214:	e3530000 	cmp	r3, #0
   10218:	1a000004 	bne	10230 <set_bootpgtbl+0x78>
   1021c:	e51b3008 	ldr	r3, [fp, #-8]
   10220:	e3833b01 	orr	r3, r3, #1024	@ 0x400
   10224:	e383300e 	orr	r3, r3, #14
   10228:	e50b3008 	str	r3, [fp, #-8]
   1022c:	ea000003 	b	10240 <set_bootpgtbl+0x88>
   10230:	e51b3008 	ldr	r3, [fp, #-8]
   10234:	e3833b01 	orr	r3, r3, #1024	@ 0x400
   10238:	e3833002 	orr	r3, r3, #2
   1023c:	e50b3008 	str	r3, [fp, #-8]
   10240:	e51b3010 	ldr	r3, [fp, #-16]
   10244:	e35300ff 	cmp	r3, #255	@ 0xff
   10248:	8a000007 	bhi	1026c <set_bootpgtbl+0xb4>
   1024c:	e59f307c 	ldr	r3, [pc, #124]	@ 102d0 <set_bootpgtbl+0x118>
   10250:	e5932000 	ldr	r2, [r3]
   10254:	e51b3010 	ldr	r3, [fp, #-16]
   10258:	e1a03103 	lsl	r3, r3, #2
   1025c:	e0823003 	add	r3, r2, r3
   10260:	e51b2008 	ldr	r2, [fp, #-8]
   10264:	e5832000 	str	r2, [r3]
   10268:	ea000006 	b	10288 <set_bootpgtbl+0xd0>
   1026c:	e59f3060 	ldr	r3, [pc, #96]	@ 102d4 <set_bootpgtbl+0x11c>
   10270:	e5932000 	ldr	r2, [r3]
   10274:	e51b3010 	ldr	r3, [fp, #-16]
   10278:	e1a03103 	lsl	r3, r3, #2
   1027c:	e0823003 	add	r3, r2, r3
   10280:	e51b2008 	ldr	r2, [fp, #-8]
   10284:	e5832000 	str	r2, [r3]
   10288:	e51b3010 	ldr	r3, [fp, #-16]
   1028c:	e2833001 	add	r3, r3, #1
   10290:	e50b3010 	str	r3, [fp, #-16]
   10294:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
   10298:	e2833001 	add	r3, r3, #1
   1029c:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
   102a0:	e51b300c 	ldr	r3, [fp, #-12]
   102a4:	e2833001 	add	r3, r3, #1
   102a8:	e50b300c 	str	r3, [fp, #-12]
   102ac:	e51b300c 	ldr	r3, [fp, #-12]
   102b0:	e51b2018 	ldr	r2, [fp, #-24]	@ 0xffffffe8
   102b4:	e1520003 	cmp	r2, r3
   102b8:	8affffd1 	bhi	10204 <set_bootpgtbl+0x4c>
   102bc:	e1a00000 	nop			@ (mov r0, r0)
   102c0:	e1a00000 	nop			@ (mov r0, r0)
   102c4:	e28bd000 	add	sp, fp, #0
   102c8:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
   102cc:	e12fff1e 	bx	lr
   102d0:	0001056c 	.word	0x0001056c
   102d4:	00010568 	.word	0x00010568

000102d8 <_flush_all>:
   102d8:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
   102dc:	e28db000 	add	fp, sp, #0
   102e0:	e24dd00c 	sub	sp, sp, #12
   102e4:	e3a03000 	mov	r3, #0
   102e8:	e50b3008 	str	r3, [fp, #-8]
   102ec:	e51b3008 	ldr	r3, [fp, #-8]
   102f0:	ee083f17 	mcr	15, 0, r3, cr8, cr7, {0}
   102f4:	e1a00000 	nop			@ (mov r0, r0)
   102f8:	e28bd000 	add	sp, fp, #0
   102fc:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
   10300:	e12fff1e 	bx	lr

00010304 <load_pgtlb>:
   10304:	e92d4800 	push	{fp, lr}
   10308:	e28db004 	add	fp, sp, #4
   1030c:	e24dd018 	sub	sp, sp, #24
   10310:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
   10314:	e50b101c 	str	r1, [fp, #-28]	@ 0xffffffe4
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
   1034c:	e59f0074 	ldr	r0, [pc, #116]	@ 103c8 <load_pgtlb+0xc4>
   10350:	ebffff4a 	bl	10080 <_puts>
   10354:	e59f3070 	ldr	r3, [pc, #112]	@ 103cc <load_pgtlb+0xc8>
   10358:	e50b3010 	str	r3, [fp, #-16]
   1035c:	e51b3010 	ldr	r3, [fp, #-16]
   10360:	ee033f10 	mcr	15, 0, r3, cr3, cr0, {0}
   10364:	e3a03004 	mov	r3, #4
   10368:	e50b3010 	str	r3, [fp, #-16]
   1036c:	e51b3010 	ldr	r3, [fp, #-16]
   10370:	ee023f50 	mcr	15, 0, r3, cr2, cr0, {2}
   10374:	e59f3054 	ldr	r3, [pc, #84]	@ 103d0 <load_pgtlb+0xcc>
   10378:	e5933000 	ldr	r3, [r3]
   1037c:	e50b3010 	str	r3, [fp, #-16]
   10380:	e51b3010 	ldr	r3, [fp, #-16]
   10384:	ee023f30 	mcr	15, 0, r3, cr2, cr0, {1}
   10388:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
   1038c:	e50b3010 	str	r3, [fp, #-16]
   10390:	e51b3010 	ldr	r3, [fp, #-16]
   10394:	ee023f10 	mcr	15, 0, r3, cr2, cr0, {0}
   10398:	ee113f10 	mrc	15, 0, r3, cr1, cr0, {0}
   1039c:	e50b3010 	str	r3, [fp, #-16]
   103a0:	e51b2010 	ldr	r2, [fp, #-16]
   103a4:	e59f3028 	ldr	r3, [pc, #40]	@ 103d4 <load_pgtlb+0xd0>
   103a8:	e1823003 	orr	r3, r2, r3
   103ac:	e50b3010 	str	r3, [fp, #-16]
   103b0:	e51b3010 	ldr	r3, [fp, #-16]
   103b4:	ee013f10 	mcr	15, 0, r3, cr1, cr0, {0}
   103b8:	ebffffc6 	bl	102d8 <_flush_all>
   103bc:	e1a00000 	nop			@ (mov r0, r0)
   103c0:	e24bd004 	sub	sp, fp, #4
   103c4:	e8bd8800 	pop	{fp, pc}
   103c8:	0001050c 	.word	0x0001050c
   103cc:	55555555 	.word	0x55555555
   103d0:	00010568 	.word	0x00010568
   103d4:	0080300d 	.word	0x0080300d

000103d8 <clear_bss>:
   103d8:	e92d4800 	push	{fp, lr}
   103dc:	e28db004 	add	fp, sp, #4
   103e0:	e59f201c 	ldr	r2, [pc, #28]	@ 10404 <clear_bss+0x2c>
   103e4:	e59f301c 	ldr	r3, [pc, #28]	@ 10408 <clear_bss+0x30>
   103e8:	e0423003 	sub	r3, r2, r3
   103ec:	e1a02003 	mov	r2, r3
   103f0:	e3a01000 	mov	r1, #0
   103f4:	e59f000c 	ldr	r0, [pc, #12]	@ 10408 <clear_bss+0x30>
   103f8:	eb000038 	bl	104e0 <__memset_veneer>
   103fc:	e1a00000 	nop			@ (mov r0, r0)
   10400:	e8bd8800 	pop	{fp, pc}
   10404:	800b0000 	.word	0x800b0000
   10408:	800aa0dc 	.word	0x800aa0dc

0001040c <start>:
   1040c:	e92d4800 	push	{fp, lr}
   10410:	e28db004 	add	fp, sp, #4
   10414:	e24dd008 	sub	sp, sp, #8
   10418:	e59f00a4 	ldr	r0, [pc, #164]	@ 104c4 <start+0xb8>
   1041c:	ebffff17 	bl	10080 <_puts>
   10420:	e3a03000 	mov	r3, #0
   10424:	e3a02601 	mov	r2, #1048576	@ 0x100000
   10428:	e3a01000 	mov	r1, #0
   1042c:	e3a00000 	mov	r0, #0
   10430:	ebffff60 	bl	101b8 <set_bootpgtbl>
   10434:	e3a03000 	mov	r3, #0
   10438:	e3a02601 	mov	r2, #1048576	@ 0x100000
   1043c:	e3a01000 	mov	r1, #0
   10440:	e3a00102 	mov	r0, #-2147483648	@ 0x80000000
   10444:	ebffff5b 	bl	101b8 <set_bootpgtbl>
   10448:	e59f3078 	ldr	r3, [pc, #120]	@ 104c8 <start+0xbc>
   1044c:	e50b3008 	str	r3, [fp, #-8]
   10450:	e59f2074 	ldr	r2, [pc, #116]	@ 104cc <start+0xc0>
   10454:	e51b3008 	ldr	r3, [fp, #-8]
   10458:	e1530002 	cmp	r3, r2
   1045c:	8a000001 	bhi	10468 <start+0x5c>
   10460:	e59f0068 	ldr	r0, [pc, #104]	@ 104d0 <start+0xc4>
   10464:	eb00001f 	bl	104e8 <__cprintf_veneer>
   10468:	e3a03000 	mov	r3, #0
   1046c:	e3a02601 	mov	r2, #1048576	@ 0x100000
   10470:	e3a01000 	mov	r1, #0
   10474:	e59f0058 	ldr	r0, [pc, #88]	@ 104d4 <start+0xc8>
   10478:	ebffff4e 	bl	101b8 <set_bootpgtbl>
   1047c:	e3a03001 	mov	r3, #1
   10480:	e3a02302 	mov	r2, #134217728	@ 0x8000000
   10484:	e3a01201 	mov	r1, #268435456	@ 0x10000000
   10488:	e3a00209 	mov	r0, #-1879048192	@ 0x90000000
   1048c:	ebffff49 	bl	101b8 <set_bootpgtbl>
   10490:	e59f3040 	ldr	r3, [pc, #64]	@ 104d8 <start+0xcc>
   10494:	e5933000 	ldr	r3, [r3]
   10498:	e59f203c 	ldr	r2, [pc, #60]	@ 104dc <start+0xd0>
   1049c:	e5922000 	ldr	r2, [r2]
   104a0:	e1a01002 	mov	r1, r2
   104a4:	e1a00003 	mov	r0, r3
   104a8:	ebffff95 	bl	10304 <load_pgtlb>
   104ac:	ebfffedd 	bl	10028 <jump_stack>
   104b0:	ebffffc8 	bl	103d8 <clear_bss>
   104b4:	eb00000d 	bl	104f0 <__kmain_veneer>
   104b8:	e1a00000 	nop			@ (mov r0, r0)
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
   104e0:	e51ff004 	ldr	pc, [pc, #-4]	@ 104e4 <__memset_veneer+0x4>
   104e4:	80020000 	.word	0x80020000

000104e8 <__cprintf_veneer>:
   104e8:	e51ff004 	ldr	pc, [pc, #-4]	@ 104ec <__cprintf_veneer+0x4>
   104ec:	80021898 	.word	0x80021898

000104f0 <__kmain_veneer>:
   104f0:	e51ff004 	ldr	pc, [pc, #-4]	@ 104f4 <__kmain_veneer+0x4>
   104f4:	80024728 	.word	0x80024728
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
80020000:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
80020004:	e28db000 	add	fp, sp, #0
80020008:	e24dd024 	sub	sp, sp, #36	@ 0x24
8002000c:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
80020010:	e50b101c 	str	r1, [fp, #-28]	@ 0xffffffe4
80020014:	e50b2020 	str	r2, [fp, #-32]	@ 0xffffffe0
80020018:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
8002001c:	e50b3008 	str	r3, [fp, #-8]
80020020:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
80020024:	e54b300d 	strb	r3, [fp, #-13]
80020028:	e55b200d 	ldrb	r2, [fp, #-13]
8002002c:	e1a03002 	mov	r3, r2
80020030:	e1a03403 	lsl	r3, r3, #8
80020034:	e0833002 	add	r3, r3, r2
80020038:	e1a03803 	lsl	r3, r3, #16
8002003c:	e1a02003 	mov	r2, r3
80020040:	e55b300d 	ldrb	r3, [fp, #-13]
80020044:	e1a03403 	lsl	r3, r3, #8
80020048:	e1822003 	orr	r2, r2, r3
8002004c:	e55b300d 	ldrb	r3, [fp, #-13]
80020050:	e1823003 	orr	r3, r2, r3
80020054:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
80020058:	ea000008 	b	80020080 <memset+0x80>
8002005c:	e51b3008 	ldr	r3, [fp, #-8]
80020060:	e55b200d 	ldrb	r2, [fp, #-13]
80020064:	e5c32000 	strb	r2, [r3]
80020068:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
8002006c:	e2433001 	sub	r3, r3, #1
80020070:	e50b3020 	str	r3, [fp, #-32]	@ 0xffffffe0
80020074:	e51b3008 	ldr	r3, [fp, #-8]
80020078:	e2833001 	add	r3, r3, #1
8002007c:	e50b3008 	str	r3, [fp, #-8]
80020080:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
80020084:	e3530000 	cmp	r3, #0
80020088:	da000003 	ble	8002009c <memset+0x9c>
8002008c:	e51b3008 	ldr	r3, [fp, #-8]
80020090:	e2033003 	and	r3, r3, #3
80020094:	e3530000 	cmp	r3, #0
80020098:	1affffef 	bne	8002005c <memset+0x5c>
8002009c:	e51b3008 	ldr	r3, [fp, #-8]
800200a0:	e50b300c 	str	r3, [fp, #-12]
800200a4:	ea000008 	b	800200cc <memset+0xcc>
800200a8:	e51b300c 	ldr	r3, [fp, #-12]
800200ac:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
800200b0:	e5832000 	str	r2, [r3]
800200b4:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
800200b8:	e2433004 	sub	r3, r3, #4
800200bc:	e50b3020 	str	r3, [fp, #-32]	@ 0xffffffe0
800200c0:	e51b300c 	ldr	r3, [fp, #-12]
800200c4:	e2833004 	add	r3, r3, #4
800200c8:	e50b300c 	str	r3, [fp, #-12]
800200cc:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
800200d0:	e3530003 	cmp	r3, #3
800200d4:	cafffff3 	bgt	800200a8 <memset+0xa8>
800200d8:	e51b300c 	ldr	r3, [fp, #-12]
800200dc:	e50b3008 	str	r3, [fp, #-8]
800200e0:	ea000008 	b	80020108 <memset+0x108>
800200e4:	e51b3008 	ldr	r3, [fp, #-8]
800200e8:	e55b200d 	ldrb	r2, [fp, #-13]
800200ec:	e5c32000 	strb	r2, [r3]
800200f0:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
800200f4:	e2433001 	sub	r3, r3, #1
800200f8:	e50b3020 	str	r3, [fp, #-32]	@ 0xffffffe0
800200fc:	e51b3008 	ldr	r3, [fp, #-8]
80020100:	e2833001 	add	r3, r3, #1
80020104:	e50b3008 	str	r3, [fp, #-8]
80020108:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
8002010c:	e3530000 	cmp	r3, #0
80020110:	cafffff3 	bgt	800200e4 <memset+0xe4>
80020114:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80020118:	e1a00003 	mov	r0, r3
8002011c:	e28bd000 	add	sp, fp, #0
80020120:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
80020124:	e12fff1e 	bx	lr

80020128 <memcmp>:
80020128:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
8002012c:	e28db000 	add	fp, sp, #0
80020130:	e24dd01c 	sub	sp, sp, #28
80020134:	e50b0010 	str	r0, [fp, #-16]
80020138:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
8002013c:	e50b2018 	str	r2, [fp, #-24]	@ 0xffffffe8
80020140:	e51b3010 	ldr	r3, [fp, #-16]
80020144:	e50b3008 	str	r3, [fp, #-8]
80020148:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
8002014c:	e50b300c 	str	r3, [fp, #-12]
80020150:	ea000012 	b	800201a0 <memcmp+0x78>
80020154:	e51b3008 	ldr	r3, [fp, #-8]
80020158:	e5d32000 	ldrb	r2, [r3]
8002015c:	e51b300c 	ldr	r3, [fp, #-12]
80020160:	e5d33000 	ldrb	r3, [r3]
80020164:	e1520003 	cmp	r2, r3
80020168:	0a000006 	beq	80020188 <memcmp+0x60>
8002016c:	e51b3008 	ldr	r3, [fp, #-8]
80020170:	e5d33000 	ldrb	r3, [r3]
80020174:	e1a02003 	mov	r2, r3
80020178:	e51b300c 	ldr	r3, [fp, #-12]
8002017c:	e5d33000 	ldrb	r3, [r3]
80020180:	e0423003 	sub	r3, r2, r3
80020184:	ea00000b 	b	800201b8 <memcmp+0x90>
80020188:	e51b3008 	ldr	r3, [fp, #-8]
8002018c:	e2833001 	add	r3, r3, #1
80020190:	e50b3008 	str	r3, [fp, #-8]
80020194:	e51b300c 	ldr	r3, [fp, #-12]
80020198:	e2833001 	add	r3, r3, #1
8002019c:	e50b300c 	str	r3, [fp, #-12]
800201a0:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
800201a4:	e2432001 	sub	r2, r3, #1
800201a8:	e50b2018 	str	r2, [fp, #-24]	@ 0xffffffe8
800201ac:	e3530000 	cmp	r3, #0
800201b0:	1affffe7 	bne	80020154 <memcmp+0x2c>
800201b4:	e3a03000 	mov	r3, #0
800201b8:	e1a00003 	mov	r0, r3
800201bc:	e28bd000 	add	sp, fp, #0
800201c0:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
800201c4:	e12fff1e 	bx	lr

800201c8 <memmove>:
800201c8:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
800201cc:	e28db000 	add	fp, sp, #0
800201d0:	e24dd01c 	sub	sp, sp, #28
800201d4:	e50b0010 	str	r0, [fp, #-16]
800201d8:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
800201dc:	e50b2018 	str	r2, [fp, #-24]	@ 0xffffffe8
800201e0:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
800201e4:	e50b3008 	str	r3, [fp, #-8]
800201e8:	e51b3010 	ldr	r3, [fp, #-16]
800201ec:	e50b300c 	str	r3, [fp, #-12]
800201f0:	e51b2008 	ldr	r2, [fp, #-8]
800201f4:	e51b300c 	ldr	r3, [fp, #-12]
800201f8:	e1520003 	cmp	r2, r3
800201fc:	2a000026 	bcs	8002029c <memmove+0xd4>
80020200:	e51b2008 	ldr	r2, [fp, #-8]
80020204:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80020208:	e0823003 	add	r3, r2, r3
8002020c:	e51b200c 	ldr	r2, [fp, #-12]
80020210:	e1520003 	cmp	r2, r3
80020214:	2a000020 	bcs	8002029c <memmove+0xd4>
80020218:	e51b2008 	ldr	r2, [fp, #-8]
8002021c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80020220:	e0823003 	add	r3, r2, r3
80020224:	e50b3008 	str	r3, [fp, #-8]
80020228:	e51b200c 	ldr	r2, [fp, #-12]
8002022c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80020230:	e0823003 	add	r3, r2, r3
80020234:	e50b300c 	str	r3, [fp, #-12]
80020238:	ea000009 	b	80020264 <memmove+0x9c>
8002023c:	e51b3008 	ldr	r3, [fp, #-8]
80020240:	e2433001 	sub	r3, r3, #1
80020244:	e50b3008 	str	r3, [fp, #-8]
80020248:	e51b300c 	ldr	r3, [fp, #-12]
8002024c:	e2433001 	sub	r3, r3, #1
80020250:	e50b300c 	str	r3, [fp, #-12]
80020254:	e51b3008 	ldr	r3, [fp, #-8]
80020258:	e5d32000 	ldrb	r2, [r3]
8002025c:	e51b300c 	ldr	r3, [fp, #-12]
80020260:	e5c32000 	strb	r2, [r3]
80020264:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80020268:	e2432001 	sub	r2, r3, #1
8002026c:	e50b2018 	str	r2, [fp, #-24]	@ 0xffffffe8
80020270:	e3530000 	cmp	r3, #0
80020274:	1afffff0 	bne	8002023c <memmove+0x74>
80020278:	ea00000c 	b	800202b0 <memmove+0xe8>
8002027c:	e51b2008 	ldr	r2, [fp, #-8]
80020280:	e2823001 	add	r3, r2, #1
80020284:	e50b3008 	str	r3, [fp, #-8]
80020288:	e51b300c 	ldr	r3, [fp, #-12]
8002028c:	e2831001 	add	r1, r3, #1
80020290:	e50b100c 	str	r1, [fp, #-12]
80020294:	e5d22000 	ldrb	r2, [r2]
80020298:	e5c32000 	strb	r2, [r3]
8002029c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
800202a0:	e2432001 	sub	r2, r3, #1
800202a4:	e50b2018 	str	r2, [fp, #-24]	@ 0xffffffe8
800202a8:	e3530000 	cmp	r3, #0
800202ac:	1afffff2 	bne	8002027c <memmove+0xb4>
800202b0:	e51b3010 	ldr	r3, [fp, #-16]
800202b4:	e1a00003 	mov	r0, r3
800202b8:	e28bd000 	add	sp, fp, #0
800202bc:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
800202c0:	e12fff1e 	bx	lr

800202c4 <memcpy>:
800202c4:	e92d4800 	push	{fp, lr}
800202c8:	e28db004 	add	fp, sp, #4
800202cc:	e24dd010 	sub	sp, sp, #16
800202d0:	e50b0008 	str	r0, [fp, #-8]
800202d4:	e50b100c 	str	r1, [fp, #-12]
800202d8:	e50b2010 	str	r2, [fp, #-16]
800202dc:	e51b2010 	ldr	r2, [fp, #-16]
800202e0:	e51b100c 	ldr	r1, [fp, #-12]
800202e4:	e51b0008 	ldr	r0, [fp, #-8]
800202e8:	ebffffb6 	bl	800201c8 <memmove>
800202ec:	e1a03000 	mov	r3, r0
800202f0:	e1a00003 	mov	r0, r3
800202f4:	e24bd004 	sub	sp, fp, #4
800202f8:	e8bd8800 	pop	{fp, pc}

800202fc <strncmp>:
800202fc:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
80020300:	e28db000 	add	fp, sp, #0
80020304:	e24dd014 	sub	sp, sp, #20
80020308:	e50b0008 	str	r0, [fp, #-8]
8002030c:	e50b100c 	str	r1, [fp, #-12]
80020310:	e50b2010 	str	r2, [fp, #-16]
80020314:	ea000008 	b	8002033c <strncmp+0x40>
80020318:	e51b3010 	ldr	r3, [fp, #-16]
8002031c:	e2433001 	sub	r3, r3, #1
80020320:	e50b3010 	str	r3, [fp, #-16]
80020324:	e51b3008 	ldr	r3, [fp, #-8]
80020328:	e2833001 	add	r3, r3, #1
8002032c:	e50b3008 	str	r3, [fp, #-8]
80020330:	e51b300c 	ldr	r3, [fp, #-12]
80020334:	e2833001 	add	r3, r3, #1
80020338:	e50b300c 	str	r3, [fp, #-12]
8002033c:	e51b3010 	ldr	r3, [fp, #-16]
80020340:	e3530000 	cmp	r3, #0
80020344:	0a000009 	beq	80020370 <strncmp+0x74>
80020348:	e51b3008 	ldr	r3, [fp, #-8]
8002034c:	e5d33000 	ldrb	r3, [r3]
80020350:	e3530000 	cmp	r3, #0
80020354:	0a000005 	beq	80020370 <strncmp+0x74>
80020358:	e51b3008 	ldr	r3, [fp, #-8]
8002035c:	e5d32000 	ldrb	r2, [r3]
80020360:	e51b300c 	ldr	r3, [fp, #-12]
80020364:	e5d33000 	ldrb	r3, [r3]
80020368:	e1520003 	cmp	r2, r3
8002036c:	0affffe9 	beq	80020318 <strncmp+0x1c>
80020370:	e51b3010 	ldr	r3, [fp, #-16]
80020374:	e3530000 	cmp	r3, #0
80020378:	1a000001 	bne	80020384 <strncmp+0x88>
8002037c:	e3a03000 	mov	r3, #0
80020380:	ea000005 	b	8002039c <strncmp+0xa0>
80020384:	e51b3008 	ldr	r3, [fp, #-8]
80020388:	e5d33000 	ldrb	r3, [r3]
8002038c:	e1a02003 	mov	r2, r3
80020390:	e51b300c 	ldr	r3, [fp, #-12]
80020394:	e5d33000 	ldrb	r3, [r3]
80020398:	e0423003 	sub	r3, r2, r3
8002039c:	e1a00003 	mov	r0, r3
800203a0:	e28bd000 	add	sp, fp, #0
800203a4:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
800203a8:	e12fff1e 	bx	lr

800203ac <strncpy>:
800203ac:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
800203b0:	e28db000 	add	fp, sp, #0
800203b4:	e24dd01c 	sub	sp, sp, #28
800203b8:	e50b0010 	str	r0, [fp, #-16]
800203bc:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
800203c0:	e50b2018 	str	r2, [fp, #-24]	@ 0xffffffe8
800203c4:	e51b3010 	ldr	r3, [fp, #-16]
800203c8:	e50b3008 	str	r3, [fp, #-8]
800203cc:	e1a00000 	nop			@ (mov r0, r0)
800203d0:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
800203d4:	e2432001 	sub	r2, r3, #1
800203d8:	e50b2018 	str	r2, [fp, #-24]	@ 0xffffffe8
800203dc:	e3530000 	cmp	r3, #0
800203e0:	da000010 	ble	80020428 <strncpy+0x7c>
800203e4:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
800203e8:	e2823001 	add	r3, r2, #1
800203ec:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
800203f0:	e51b3010 	ldr	r3, [fp, #-16]
800203f4:	e2831001 	add	r1, r3, #1
800203f8:	e50b1010 	str	r1, [fp, #-16]
800203fc:	e5d22000 	ldrb	r2, [r2]
80020400:	e5c32000 	strb	r2, [r3]
80020404:	e5d33000 	ldrb	r3, [r3]
80020408:	e3530000 	cmp	r3, #0
8002040c:	1affffef 	bne	800203d0 <strncpy+0x24>
80020410:	ea000004 	b	80020428 <strncpy+0x7c>
80020414:	e51b3010 	ldr	r3, [fp, #-16]
80020418:	e2832001 	add	r2, r3, #1
8002041c:	e50b2010 	str	r2, [fp, #-16]
80020420:	e3a02000 	mov	r2, #0
80020424:	e5c32000 	strb	r2, [r3]
80020428:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
8002042c:	e2432001 	sub	r2, r3, #1
80020430:	e50b2018 	str	r2, [fp, #-24]	@ 0xffffffe8
80020434:	e3530000 	cmp	r3, #0
80020438:	cafffff5 	bgt	80020414 <strncpy+0x68>
8002043c:	e51b3008 	ldr	r3, [fp, #-8]
80020440:	e1a00003 	mov	r0, r3
80020444:	e28bd000 	add	sp, fp, #0
80020448:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
8002044c:	e12fff1e 	bx	lr

80020450 <safestrcpy>:
80020450:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
80020454:	e28db000 	add	fp, sp, #0
80020458:	e24dd01c 	sub	sp, sp, #28
8002045c:	e50b0010 	str	r0, [fp, #-16]
80020460:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
80020464:	e50b2018 	str	r2, [fp, #-24]	@ 0xffffffe8
80020468:	e51b3010 	ldr	r3, [fp, #-16]
8002046c:	e50b3008 	str	r3, [fp, #-8]
80020470:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80020474:	e3530000 	cmp	r3, #0
80020478:	ca000001 	bgt	80020484 <safestrcpy+0x34>
8002047c:	e51b3008 	ldr	r3, [fp, #-8]
80020480:	ea000015 	b	800204dc <safestrcpy+0x8c>
80020484:	e1a00000 	nop			@ (mov r0, r0)
80020488:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
8002048c:	e2433001 	sub	r3, r3, #1
80020490:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
80020494:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80020498:	e3530000 	cmp	r3, #0
8002049c:	da00000a 	ble	800204cc <safestrcpy+0x7c>
800204a0:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
800204a4:	e2823001 	add	r3, r2, #1
800204a8:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
800204ac:	e51b3010 	ldr	r3, [fp, #-16]
800204b0:	e2831001 	add	r1, r3, #1
800204b4:	e50b1010 	str	r1, [fp, #-16]
800204b8:	e5d22000 	ldrb	r2, [r2]
800204bc:	e5c32000 	strb	r2, [r3]
800204c0:	e5d33000 	ldrb	r3, [r3]
800204c4:	e3530000 	cmp	r3, #0
800204c8:	1affffee 	bne	80020488 <safestrcpy+0x38>
800204cc:	e51b3010 	ldr	r3, [fp, #-16]
800204d0:	e3a02000 	mov	r2, #0
800204d4:	e5c32000 	strb	r2, [r3]
800204d8:	e51b3008 	ldr	r3, [fp, #-8]
800204dc:	e1a00003 	mov	r0, r3
800204e0:	e28bd000 	add	sp, fp, #0
800204e4:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
800204e8:	e12fff1e 	bx	lr

800204ec <strlen>:
800204ec:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
800204f0:	e28db000 	add	fp, sp, #0
800204f4:	e24dd014 	sub	sp, sp, #20
800204f8:	e50b0010 	str	r0, [fp, #-16]
800204fc:	e3a03000 	mov	r3, #0
80020500:	e50b3008 	str	r3, [fp, #-8]
80020504:	ea000002 	b	80020514 <strlen+0x28>
80020508:	e51b3008 	ldr	r3, [fp, #-8]
8002050c:	e2833001 	add	r3, r3, #1
80020510:	e50b3008 	str	r3, [fp, #-8]
80020514:	e51b3008 	ldr	r3, [fp, #-8]
80020518:	e51b2010 	ldr	r2, [fp, #-16]
8002051c:	e0823003 	add	r3, r2, r3
80020520:	e5d33000 	ldrb	r3, [r3]
80020524:	e3530000 	cmp	r3, #0
80020528:	1afffff6 	bne	80020508 <strlen+0x1c>
8002052c:	e51b3008 	ldr	r3, [fp, #-8]
80020530:	e1a00003 	mov	r0, r3
80020534:	e28bd000 	add	sp, fp, #0
80020538:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
8002053c:	e12fff1e 	bx	lr

80020540 <cli>:
80020540:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
80020544:	e28db000 	add	fp, sp, #0
80020548:	e24dd00c 	sub	sp, sp, #12
8002054c:	e10f3000 	mrs	r3, CPSR
80020550:	e50b3008 	str	r3, [fp, #-8]
80020554:	e51b3008 	ldr	r3, [fp, #-8]
80020558:	e3833080 	orr	r3, r3, #128	@ 0x80
8002055c:	e50b3008 	str	r3, [fp, #-8]
80020560:	e51b3008 	ldr	r3, [fp, #-8]
80020564:	e12ff003 	msr	CPSR_fsxc, r3
80020568:	e1a00000 	nop			@ (mov r0, r0)
8002056c:	e28bd000 	add	sp, fp, #0
80020570:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
80020574:	e12fff1e 	bx	lr

80020578 <sti>:
80020578:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
8002057c:	e28db000 	add	fp, sp, #0
80020580:	e24dd00c 	sub	sp, sp, #12
80020584:	e10f3000 	mrs	r3, CPSR
80020588:	e50b3008 	str	r3, [fp, #-8]
8002058c:	e51b3008 	ldr	r3, [fp, #-8]
80020590:	e3c33080 	bic	r3, r3, #128	@ 0x80
80020594:	e50b3008 	str	r3, [fp, #-8]
80020598:	e51b3008 	ldr	r3, [fp, #-8]
8002059c:	e12ff003 	msr	CPSR_fsxc, r3
800205a0:	e1a00000 	nop			@ (mov r0, r0)
800205a4:	e28bd000 	add	sp, fp, #0
800205a8:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
800205ac:	e12fff1e 	bx	lr

800205b0 <spsr_usr>:
800205b0:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
800205b4:	e28db000 	add	fp, sp, #0
800205b8:	e24dd00c 	sub	sp, sp, #12
800205bc:	e10f3000 	mrs	r3, CPSR
800205c0:	e50b3008 	str	r3, [fp, #-8]
800205c4:	e51b3008 	ldr	r3, [fp, #-8]
800205c8:	e3c3301f 	bic	r3, r3, #31
800205cc:	e50b3008 	str	r3, [fp, #-8]
800205d0:	e51b3008 	ldr	r3, [fp, #-8]
800205d4:	e3833010 	orr	r3, r3, #16
800205d8:	e50b3008 	str	r3, [fp, #-8]
800205dc:	e51b3008 	ldr	r3, [fp, #-8]
800205e0:	e1a00003 	mov	r0, r3
800205e4:	e28bd000 	add	sp, fp, #0
800205e8:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
800205ec:	e12fff1e 	bx	lr

800205f0 <int_enabled>:
800205f0:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
800205f4:	e28db000 	add	fp, sp, #0
800205f8:	e24dd00c 	sub	sp, sp, #12
800205fc:	e10f3000 	mrs	r3, CPSR
80020600:	e50b3008 	str	r3, [fp, #-8]
80020604:	e51b3008 	ldr	r3, [fp, #-8]
80020608:	e2033080 	and	r3, r3, #128	@ 0x80
8002060c:	e3530000 	cmp	r3, #0
80020610:	03a03001 	moveq	r3, #1
80020614:	13a03000 	movne	r3, #0
80020618:	e6ef3073 	uxtb	r3, r3
8002061c:	e1a00003 	mov	r0, r3
80020620:	e28bd000 	add	sp, fp, #0
80020624:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
80020628:	e12fff1e 	bx	lr

8002062c <pushcli>:
8002062c:	e92d4800 	push	{fp, lr}
80020630:	e28db004 	add	fp, sp, #4
80020634:	e24dd008 	sub	sp, sp, #8
80020638:	ebffffec 	bl	800205f0 <int_enabled>
8002063c:	e50b0008 	str	r0, [fp, #-8]
80020640:	ebffffbe 	bl	80020540 <cli>
80020644:	e59f3030 	ldr	r3, [pc, #48]	@ 8002067c <pushcli+0x50>
80020648:	e5932000 	ldr	r2, [r3]
8002064c:	e592300c 	ldr	r3, [r2, #12]
80020650:	e2831001 	add	r1, r3, #1
80020654:	e582100c 	str	r1, [r2, #12]
80020658:	e3530000 	cmp	r3, #0
8002065c:	1a000003 	bne	80020670 <pushcli+0x44>
80020660:	e59f3014 	ldr	r3, [pc, #20]	@ 8002067c <pushcli+0x50>
80020664:	e5933000 	ldr	r3, [r3]
80020668:	e51b2008 	ldr	r2, [fp, #-8]
8002066c:	e5832010 	str	r2, [r3, #16]
80020670:	e1a00000 	nop			@ (mov r0, r0)
80020674:	e24bd004 	sub	sp, fp, #4
80020678:	e8bd8800 	pop	{fp, pc}
8002067c:	800ad818 	.word	0x800ad818

80020680 <popcli>:
80020680:	e92d4800 	push	{fp, lr}
80020684:	e28db004 	add	fp, sp, #4
80020688:	ebffffd8 	bl	800205f0 <int_enabled>
8002068c:	e1a03000 	mov	r3, r0
80020690:	e3530000 	cmp	r3, #0
80020694:	0a000001 	beq	800206a0 <popcli+0x20>
80020698:	e59f007c 	ldr	r0, [pc, #124]	@ 8002071c <popcli+0x9c>
8002069c:	eb00051a 	bl	80021b0c <panic>
800206a0:	e59f3078 	ldr	r3, [pc, #120]	@ 80020720 <popcli+0xa0>
800206a4:	e5933000 	ldr	r3, [r3]
800206a8:	e593200c 	ldr	r2, [r3, #12]
800206ac:	e2422001 	sub	r2, r2, #1
800206b0:	e583200c 	str	r2, [r3, #12]
800206b4:	e593300c 	ldr	r3, [r3, #12]
800206b8:	e3530000 	cmp	r3, #0
800206bc:	aa000009 	bge	800206e8 <popcli+0x68>
800206c0:	e59f3058 	ldr	r3, [pc, #88]	@ 80020720 <popcli+0xa0>
800206c4:	e5931000 	ldr	r1, [r3]
800206c8:	e59f3050 	ldr	r3, [pc, #80]	@ 80020720 <popcli+0xa0>
800206cc:	e5933000 	ldr	r3, [r3]
800206d0:	e593300c 	ldr	r3, [r3, #12]
800206d4:	e1a02003 	mov	r2, r3
800206d8:	e59f0044 	ldr	r0, [pc, #68]	@ 80020724 <popcli+0xa4>
800206dc:	eb00046d 	bl	80021898 <cprintf>
800206e0:	e59f0040 	ldr	r0, [pc, #64]	@ 80020728 <popcli+0xa8>
800206e4:	eb000508 	bl	80021b0c <panic>
800206e8:	e59f3030 	ldr	r3, [pc, #48]	@ 80020720 <popcli+0xa0>
800206ec:	e5933000 	ldr	r3, [r3]
800206f0:	e593300c 	ldr	r3, [r3, #12]
800206f4:	e3530000 	cmp	r3, #0
800206f8:	1a000005 	bne	80020714 <popcli+0x94>
800206fc:	e59f301c 	ldr	r3, [pc, #28]	@ 80020720 <popcli+0xa0>
80020700:	e5933000 	ldr	r3, [r3]
80020704:	e5933010 	ldr	r3, [r3, #16]
80020708:	e3530000 	cmp	r3, #0
8002070c:	0a000000 	beq	80020714 <popcli+0x94>
80020710:	ebffff98 	bl	80020578 <sti>
80020714:	e1a00000 	nop			@ (mov r0, r0)
80020718:	e8bd8800 	pop	{fp, pc}
8002071c:	80029180 	.word	0x80029180
80020720:	800ad818 	.word	0x800ad818
80020724:	80029198 	.word	0x80029198
80020728:	800291ac 	.word	0x800291ac

8002072c <getcallerpcs>:
8002072c:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
80020730:	e28db000 	add	fp, sp, #0
80020734:	e24dd014 	sub	sp, sp, #20
80020738:	e50b0010 	str	r0, [fp, #-16]
8002073c:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
80020740:	e51b3010 	ldr	r3, [fp, #-16]
80020744:	e50b3008 	str	r3, [fp, #-8]
80020748:	e3a03000 	mov	r3, #0
8002074c:	e50b300c 	str	r3, [fp, #-12]
80020750:	ea000018 	b	800207b8 <getcallerpcs+0x8c>
80020754:	e51b3008 	ldr	r3, [fp, #-8]
80020758:	e3530000 	cmp	r3, #0
8002075c:	0a000022 	beq	800207ec <getcallerpcs+0xc0>
80020760:	e51b3008 	ldr	r3, [fp, #-8]
80020764:	e3730106 	cmn	r3, #-2147483647	@ 0x80000001
80020768:	9a00001f 	bls	800207ec <getcallerpcs+0xc0>
8002076c:	e51b3008 	ldr	r3, [fp, #-8]
80020770:	e3730001 	cmn	r3, #1
80020774:	0a00001c 	beq	800207ec <getcallerpcs+0xc0>
80020778:	e51b3008 	ldr	r3, [fp, #-8]
8002077c:	e2433004 	sub	r3, r3, #4
80020780:	e50b3008 	str	r3, [fp, #-8]
80020784:	e51b300c 	ldr	r3, [fp, #-12]
80020788:	e1a03103 	lsl	r3, r3, #2
8002078c:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
80020790:	e0823003 	add	r3, r2, r3
80020794:	e51b2008 	ldr	r2, [fp, #-8]
80020798:	e5922004 	ldr	r2, [r2, #4]
8002079c:	e5832000 	str	r2, [r3]
800207a0:	e51b3008 	ldr	r3, [fp, #-8]
800207a4:	e5933000 	ldr	r3, [r3]
800207a8:	e50b3008 	str	r3, [fp, #-8]
800207ac:	e51b300c 	ldr	r3, [fp, #-12]
800207b0:	e2833001 	add	r3, r3, #1
800207b4:	e50b300c 	str	r3, [fp, #-12]
800207b8:	e51b300c 	ldr	r3, [fp, #-12]
800207bc:	e353000e 	cmp	r3, #14
800207c0:	daffffe3 	ble	80020754 <getcallerpcs+0x28>
800207c4:	ea000008 	b	800207ec <getcallerpcs+0xc0>
800207c8:	e51b300c 	ldr	r3, [fp, #-12]
800207cc:	e1a03103 	lsl	r3, r3, #2
800207d0:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
800207d4:	e0823003 	add	r3, r2, r3
800207d8:	e3a02000 	mov	r2, #0
800207dc:	e5832000 	str	r2, [r3]
800207e0:	e51b300c 	ldr	r3, [fp, #-12]
800207e4:	e2833001 	add	r3, r3, #1
800207e8:	e50b300c 	str	r3, [fp, #-12]
800207ec:	e51b300c 	ldr	r3, [fp, #-12]
800207f0:	e353000e 	cmp	r3, #14
800207f4:	dafffff3 	ble	800207c8 <getcallerpcs+0x9c>
800207f8:	e1a00000 	nop			@ (mov r0, r0)
800207fc:	e1a00000 	nop			@ (mov r0, r0)
80020800:	e28bd000 	add	sp, fp, #0
80020804:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
80020808:	e12fff1e 	bx	lr

8002080c <show_callstk>:
8002080c:	e92d4800 	push	{fp, lr}
80020810:	e28db004 	add	fp, sp, #4
80020814:	e24dd048 	sub	sp, sp, #72	@ 0x48
80020818:	e50b0048 	str	r0, [fp, #-72]	@ 0xffffffb8
8002081c:	e51b1048 	ldr	r1, [fp, #-72]	@ 0xffffffb8
80020820:	e59f0074 	ldr	r0, [pc, #116]	@ 8002089c <show_callstk+0x90>
80020824:	eb00041b 	bl	80021898 <cprintf>
80020828:	eb000026 	bl	800208c8 <get_fp>
8002082c:	e1a02000 	mov	r2, r0
80020830:	e24b3044 	sub	r3, fp, #68	@ 0x44
80020834:	e1a01003 	mov	r1, r3
80020838:	e1a00002 	mov	r0, r2
8002083c:	ebffffba 	bl	8002072c <getcallerpcs>
80020840:	e3a0300e 	mov	r3, #14
80020844:	e50b3008 	str	r3, [fp, #-8]
80020848:	ea00000c 	b	80020880 <show_callstk+0x74>
8002084c:	e51b3008 	ldr	r3, [fp, #-8]
80020850:	e2831001 	add	r1, r3, #1
80020854:	e51b3008 	ldr	r3, [fp, #-8]
80020858:	e1a03103 	lsl	r3, r3, #2
8002085c:	e2433004 	sub	r3, r3, #4
80020860:	e083300b 	add	r3, r3, fp
80020864:	e5133040 	ldr	r3, [r3, #-64]	@ 0xffffffc0
80020868:	e1a02003 	mov	r2, r3
8002086c:	e59f002c 	ldr	r0, [pc, #44]	@ 800208a0 <show_callstk+0x94>
80020870:	eb000408 	bl	80021898 <cprintf>
80020874:	e51b3008 	ldr	r3, [fp, #-8]
80020878:	e2433001 	sub	r3, r3, #1
8002087c:	e50b3008 	str	r3, [fp, #-8]
80020880:	e51b3008 	ldr	r3, [fp, #-8]
80020884:	e3530000 	cmp	r3, #0
80020888:	aaffffef 	bge	8002084c <show_callstk+0x40>
8002088c:	e1a00000 	nop			@ (mov r0, r0)
80020890:	e1a00000 	nop			@ (mov r0, r0)
80020894:	e24bd004 	sub	sp, fp, #4
80020898:	e8bd8800 	pop	{fp, pc}
8002089c:	800291c0 	.word	0x800291c0
800208a0:	800291c4 	.word	0x800291c4

800208a4 <set_stk>:
800208a4:	e10f2000 	mrs	r2, CPSR
800208a8:	e3c2201f 	bic	r2, r2, #31
800208ac:	e1822000 	orr	r2, r2, r0
800208b0:	e12ff002 	msr	CPSR_fsxc, r2
800208b4:	e1a0d001 	mov	sp, r1
800208b8:	e3c2201f 	bic	r2, r2, #31
800208bc:	e3822013 	orr	r2, r2, #19
800208c0:	e12ff002 	msr	CPSR_fsxc, r2
800208c4:	e12fff1e 	bx	lr

800208c8 <get_fp>:
800208c8:	e1a0000b 	mov	r0, fp
800208cc:	e12fff1e 	bx	lr

800208d0 <binit>:
800208d0:	e92d4800 	push	{fp, lr}
800208d4:	e28db004 	add	fp, sp, #4
800208d8:	e24dd008 	sub	sp, sp, #8
800208dc:	e59f10b8 	ldr	r1, [pc, #184]	@ 8002099c <binit+0xcc>
800208e0:	e59f00b8 	ldr	r0, [pc, #184]	@ 800209a0 <binit+0xd0>
800208e4:	eb00157d 	bl	80025ee0 <initlock>
800208e8:	e59f30b0 	ldr	r3, [pc, #176]	@ 800209a0 <binit+0xd0>
800208ec:	e2833a01 	add	r3, r3, #4096	@ 0x1000
800208f0:	e1a02003 	mov	r2, r3
800208f4:	e59f30a8 	ldr	r3, [pc, #168]	@ 800209a4 <binit+0xd4>
800208f8:	e5823530 	str	r3, [r2, #1328]	@ 0x530
800208fc:	e59f309c 	ldr	r3, [pc, #156]	@ 800209a0 <binit+0xd0>
80020900:	e2833a01 	add	r3, r3, #4096	@ 0x1000
80020904:	e1a02003 	mov	r2, r3
80020908:	e59f3094 	ldr	r3, [pc, #148]	@ 800209a4 <binit+0xd4>
8002090c:	e5823534 	str	r3, [r2, #1332]	@ 0x534
80020910:	e59f3090 	ldr	r3, [pc, #144]	@ 800209a8 <binit+0xd8>
80020914:	e50b3008 	str	r3, [fp, #-8]
80020918:	ea000017 	b	8002097c <binit+0xac>
8002091c:	e59f307c 	ldr	r3, [pc, #124]	@ 800209a0 <binit+0xd0>
80020920:	e2833a01 	add	r3, r3, #4096	@ 0x1000
80020924:	e5932534 	ldr	r2, [r3, #1332]	@ 0x534
80020928:	e51b3008 	ldr	r3, [fp, #-8]
8002092c:	e5832010 	str	r2, [r3, #16]
80020930:	e51b3008 	ldr	r3, [fp, #-8]
80020934:	e59f2068 	ldr	r2, [pc, #104]	@ 800209a4 <binit+0xd4>
80020938:	e583200c 	str	r2, [r3, #12]
8002093c:	e51b3008 	ldr	r3, [fp, #-8]
80020940:	e3e02000 	mvn	r2, #0
80020944:	e5832004 	str	r2, [r3, #4]
80020948:	e59f3050 	ldr	r3, [pc, #80]	@ 800209a0 <binit+0xd0>
8002094c:	e2833a01 	add	r3, r3, #4096	@ 0x1000
80020950:	e5933534 	ldr	r3, [r3, #1332]	@ 0x534
80020954:	e51b2008 	ldr	r2, [fp, #-8]
80020958:	e583200c 	str	r2, [r3, #12]
8002095c:	e59f303c 	ldr	r3, [pc, #60]	@ 800209a0 <binit+0xd0>
80020960:	e2833a01 	add	r3, r3, #4096	@ 0x1000
80020964:	e1a02003 	mov	r2, r3
80020968:	e51b3008 	ldr	r3, [fp, #-8]
8002096c:	e5823534 	str	r3, [r2, #1332]	@ 0x534
80020970:	e51b3008 	ldr	r3, [fp, #-8]
80020974:	e2833f86 	add	r3, r3, #536	@ 0x218
80020978:	e50b3008 	str	r3, [fp, #-8]
8002097c:	e59f2020 	ldr	r2, [pc, #32]	@ 800209a4 <binit+0xd4>
80020980:	e51b3008 	ldr	r3, [fp, #-8]
80020984:	e1530002 	cmp	r3, r2
80020988:	3affffe3 	bcc	8002091c <binit+0x4c>
8002098c:	e1a00000 	nop			@ (mov r0, r0)
80020990:	e1a00000 	nop			@ (mov r0, r0)
80020994:	e24bd004 	sub	sp, fp, #4
80020998:	e8bd8800 	pop	{fp, pc}
8002099c:	800291d0 	.word	0x800291d0
800209a0:	800aa0dc 	.word	0x800aa0dc
800209a4:	800ab600 	.word	0x800ab600
800209a8:	800aa110 	.word	0x800aa110

800209ac <bget>:
800209ac:	e92d4800 	push	{fp, lr}
800209b0:	e28db004 	add	fp, sp, #4
800209b4:	e24dd010 	sub	sp, sp, #16
800209b8:	e50b0010 	str	r0, [fp, #-16]
800209bc:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
800209c0:	e59f0140 	ldr	r0, [pc, #320]	@ 80020b08 <bget+0x15c>
800209c4:	eb001557 	bl	80025f28 <acquire>
800209c8:	e59f3138 	ldr	r3, [pc, #312]	@ 80020b08 <bget+0x15c>
800209cc:	e2833a01 	add	r3, r3, #4096	@ 0x1000
800209d0:	e5933534 	ldr	r3, [r3, #1332]	@ 0x534
800209d4:	e50b3008 	str	r3, [fp, #-8]
800209d8:	ea00001e 	b	80020a58 <bget+0xac>
800209dc:	e51b3008 	ldr	r3, [fp, #-8]
800209e0:	e5933004 	ldr	r3, [r3, #4]
800209e4:	e51b2010 	ldr	r2, [fp, #-16]
800209e8:	e1520003 	cmp	r2, r3
800209ec:	1a000016 	bne	80020a4c <bget+0xa0>
800209f0:	e51b3008 	ldr	r3, [fp, #-8]
800209f4:	e5933008 	ldr	r3, [r3, #8]
800209f8:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
800209fc:	e1520003 	cmp	r2, r3
80020a00:	1a000011 	bne	80020a4c <bget+0xa0>
80020a04:	e51b3008 	ldr	r3, [fp, #-8]
80020a08:	e5933000 	ldr	r3, [r3]
80020a0c:	e2033001 	and	r3, r3, #1
80020a10:	e3530000 	cmp	r3, #0
80020a14:	1a000008 	bne	80020a3c <bget+0x90>
80020a18:	e51b3008 	ldr	r3, [fp, #-8]
80020a1c:	e5933000 	ldr	r3, [r3]
80020a20:	e3832001 	orr	r2, r3, #1
80020a24:	e51b3008 	ldr	r3, [fp, #-8]
80020a28:	e5832000 	str	r2, [r3]
80020a2c:	e59f00d4 	ldr	r0, [pc, #212]	@ 80020b08 <bget+0x15c>
80020a30:	eb001547 	bl	80025f54 <release>
80020a34:	e51b3008 	ldr	r3, [fp, #-8]
80020a38:	ea00002f 	b	80020afc <bget+0x150>
80020a3c:	e59f10c4 	ldr	r1, [pc, #196]	@ 80020b08 <bget+0x15c>
80020a40:	e51b0008 	ldr	r0, [fp, #-8]
80020a44:	eb0013ca 	bl	80025974 <sleep>
80020a48:	eaffffde 	b	800209c8 <bget+0x1c>
80020a4c:	e51b3008 	ldr	r3, [fp, #-8]
80020a50:	e5933010 	ldr	r3, [r3, #16]
80020a54:	e50b3008 	str	r3, [fp, #-8]
80020a58:	e51b3008 	ldr	r3, [fp, #-8]
80020a5c:	e59f20a8 	ldr	r2, [pc, #168]	@ 80020b0c <bget+0x160>
80020a60:	e1530002 	cmp	r3, r2
80020a64:	1affffdc 	bne	800209dc <bget+0x30>
80020a68:	e59f3098 	ldr	r3, [pc, #152]	@ 80020b08 <bget+0x15c>
80020a6c:	e2833a01 	add	r3, r3, #4096	@ 0x1000
80020a70:	e5933530 	ldr	r3, [r3, #1328]	@ 0x530
80020a74:	e50b3008 	str	r3, [fp, #-8]
80020a78:	ea000019 	b	80020ae4 <bget+0x138>
80020a7c:	e51b3008 	ldr	r3, [fp, #-8]
80020a80:	e5933000 	ldr	r3, [r3]
80020a84:	e2033001 	and	r3, r3, #1
80020a88:	e3530000 	cmp	r3, #0
80020a8c:	1a000011 	bne	80020ad8 <bget+0x12c>
80020a90:	e51b3008 	ldr	r3, [fp, #-8]
80020a94:	e5933000 	ldr	r3, [r3]
80020a98:	e2033004 	and	r3, r3, #4
80020a9c:	e3530000 	cmp	r3, #0
80020aa0:	1a00000c 	bne	80020ad8 <bget+0x12c>
80020aa4:	e51b3008 	ldr	r3, [fp, #-8]
80020aa8:	e51b2010 	ldr	r2, [fp, #-16]
80020aac:	e5832004 	str	r2, [r3, #4]
80020ab0:	e51b3008 	ldr	r3, [fp, #-8]
80020ab4:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
80020ab8:	e5832008 	str	r2, [r3, #8]
80020abc:	e51b3008 	ldr	r3, [fp, #-8]
80020ac0:	e3a02001 	mov	r2, #1
80020ac4:	e5832000 	str	r2, [r3]
80020ac8:	e59f0038 	ldr	r0, [pc, #56]	@ 80020b08 <bget+0x15c>
80020acc:	eb001520 	bl	80025f54 <release>
80020ad0:	e51b3008 	ldr	r3, [fp, #-8]
80020ad4:	ea000008 	b	80020afc <bget+0x150>
80020ad8:	e51b3008 	ldr	r3, [fp, #-8]
80020adc:	e593300c 	ldr	r3, [r3, #12]
80020ae0:	e50b3008 	str	r3, [fp, #-8]
80020ae4:	e51b3008 	ldr	r3, [fp, #-8]
80020ae8:	e59f201c 	ldr	r2, [pc, #28]	@ 80020b0c <bget+0x160>
80020aec:	e1530002 	cmp	r3, r2
80020af0:	1affffe1 	bne	80020a7c <bget+0xd0>
80020af4:	e59f0014 	ldr	r0, [pc, #20]	@ 80020b10 <bget+0x164>
80020af8:	eb000403 	bl	80021b0c <panic>
80020afc:	e1a00003 	mov	r0, r3
80020b00:	e24bd004 	sub	sp, fp, #4
80020b04:	e8bd8800 	pop	{fp, pc}
80020b08:	800aa0dc 	.word	0x800aa0dc
80020b0c:	800ab600 	.word	0x800ab600
80020b10:	800291d8 	.word	0x800291d8

80020b14 <bread>:
80020b14:	e92d4800 	push	{fp, lr}
80020b18:	e28db004 	add	fp, sp, #4
80020b1c:	e24dd010 	sub	sp, sp, #16
80020b20:	e50b0010 	str	r0, [fp, #-16]
80020b24:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
80020b28:	e51b1014 	ldr	r1, [fp, #-20]	@ 0xffffffec
80020b2c:	e51b0010 	ldr	r0, [fp, #-16]
80020b30:	ebffff9d 	bl	800209ac <bget>
80020b34:	e50b0008 	str	r0, [fp, #-8]
80020b38:	e51b3008 	ldr	r3, [fp, #-8]
80020b3c:	e5933000 	ldr	r3, [r3]
80020b40:	e2033002 	and	r3, r3, #2
80020b44:	e3530000 	cmp	r3, #0
80020b48:	1a000001 	bne	80020b54 <bread+0x40>
80020b4c:	e51b0008 	ldr	r0, [fp, #-8]
80020b50:	eb000f41 	bl	8002485c <iderw>
80020b54:	e51b3008 	ldr	r3, [fp, #-8]
80020b58:	e1a00003 	mov	r0, r3
80020b5c:	e24bd004 	sub	sp, fp, #4
80020b60:	e8bd8800 	pop	{fp, pc}

80020b64 <bwrite>:
80020b64:	e92d4800 	push	{fp, lr}
80020b68:	e28db004 	add	fp, sp, #4
80020b6c:	e24dd008 	sub	sp, sp, #8
80020b70:	e50b0008 	str	r0, [fp, #-8]
80020b74:	e51b3008 	ldr	r3, [fp, #-8]
80020b78:	e5933000 	ldr	r3, [r3]
80020b7c:	e2033001 	and	r3, r3, #1
80020b80:	e3530000 	cmp	r3, #0
80020b84:	1a000001 	bne	80020b90 <bwrite+0x2c>
80020b88:	e59f0028 	ldr	r0, [pc, #40]	@ 80020bb8 <bwrite+0x54>
80020b8c:	eb0003de 	bl	80021b0c <panic>
80020b90:	e51b3008 	ldr	r3, [fp, #-8]
80020b94:	e5933000 	ldr	r3, [r3]
80020b98:	e3832004 	orr	r2, r3, #4
80020b9c:	e51b3008 	ldr	r3, [fp, #-8]
80020ba0:	e5832000 	str	r2, [r3]
80020ba4:	e51b0008 	ldr	r0, [fp, #-8]
80020ba8:	eb000f2b 	bl	8002485c <iderw>
80020bac:	e1a00000 	nop			@ (mov r0, r0)
80020bb0:	e24bd004 	sub	sp, fp, #4
80020bb4:	e8bd8800 	pop	{fp, pc}
80020bb8:	800291ec 	.word	0x800291ec

80020bbc <brelse>:
80020bbc:	e92d4800 	push	{fp, lr}
80020bc0:	e28db004 	add	fp, sp, #4
80020bc4:	e24dd008 	sub	sp, sp, #8
80020bc8:	e50b0008 	str	r0, [fp, #-8]
80020bcc:	e51b3008 	ldr	r3, [fp, #-8]
80020bd0:	e5933000 	ldr	r3, [r3]
80020bd4:	e2033001 	and	r3, r3, #1
80020bd8:	e3530000 	cmp	r3, #0
80020bdc:	1a000001 	bne	80020be8 <brelse+0x2c>
80020be0:	e59f00a8 	ldr	r0, [pc, #168]	@ 80020c90 <brelse+0xd4>
80020be4:	eb0003c8 	bl	80021b0c <panic>
80020be8:	e59f00a4 	ldr	r0, [pc, #164]	@ 80020c94 <brelse+0xd8>
80020bec:	eb0014cd 	bl	80025f28 <acquire>
80020bf0:	e51b3008 	ldr	r3, [fp, #-8]
80020bf4:	e5933010 	ldr	r3, [r3, #16]
80020bf8:	e51b2008 	ldr	r2, [fp, #-8]
80020bfc:	e592200c 	ldr	r2, [r2, #12]
80020c00:	e583200c 	str	r2, [r3, #12]
80020c04:	e51b3008 	ldr	r3, [fp, #-8]
80020c08:	e593300c 	ldr	r3, [r3, #12]
80020c0c:	e51b2008 	ldr	r2, [fp, #-8]
80020c10:	e5922010 	ldr	r2, [r2, #16]
80020c14:	e5832010 	str	r2, [r3, #16]
80020c18:	e59f3074 	ldr	r3, [pc, #116]	@ 80020c94 <brelse+0xd8>
80020c1c:	e2833a01 	add	r3, r3, #4096	@ 0x1000
80020c20:	e5932534 	ldr	r2, [r3, #1332]	@ 0x534
80020c24:	e51b3008 	ldr	r3, [fp, #-8]
80020c28:	e5832010 	str	r2, [r3, #16]
80020c2c:	e51b3008 	ldr	r3, [fp, #-8]
80020c30:	e59f2060 	ldr	r2, [pc, #96]	@ 80020c98 <brelse+0xdc>
80020c34:	e583200c 	str	r2, [r3, #12]
80020c38:	e59f3054 	ldr	r3, [pc, #84]	@ 80020c94 <brelse+0xd8>
80020c3c:	e2833a01 	add	r3, r3, #4096	@ 0x1000
80020c40:	e5933534 	ldr	r3, [r3, #1332]	@ 0x534
80020c44:	e51b2008 	ldr	r2, [fp, #-8]
80020c48:	e583200c 	str	r2, [r3, #12]
80020c4c:	e59f3040 	ldr	r3, [pc, #64]	@ 80020c94 <brelse+0xd8>
80020c50:	e2833a01 	add	r3, r3, #4096	@ 0x1000
80020c54:	e1a02003 	mov	r2, r3
80020c58:	e51b3008 	ldr	r3, [fp, #-8]
80020c5c:	e5823534 	str	r3, [r2, #1332]	@ 0x534
80020c60:	e51b3008 	ldr	r3, [fp, #-8]
80020c64:	e5933000 	ldr	r3, [r3]
80020c68:	e3c32001 	bic	r2, r3, #1
80020c6c:	e51b3008 	ldr	r3, [fp, #-8]
80020c70:	e5832000 	str	r2, [r3]
80020c74:	e51b0008 	ldr	r0, [fp, #-8]
80020c78:	eb0013d3 	bl	80025bcc <wakeup>
80020c7c:	e59f0010 	ldr	r0, [pc, #16]	@ 80020c94 <brelse+0xd8>
80020c80:	eb0014b3 	bl	80025f54 <release>
80020c84:	e1a00000 	nop			@ (mov r0, r0)
80020c88:	e24bd004 	sub	sp, fp, #4
80020c8c:	e8bd8800 	pop	{fp, pc}
80020c90:	800291f4 	.word	0x800291f4
80020c94:	800aa0dc 	.word	0x800aa0dc
80020c98:	800ab600 	.word	0x800ab600

80020c9c <get_mark>:
80020c9c:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
80020ca0:	e28db000 	add	fp, sp, #0
80020ca4:	e24dd00c 	sub	sp, sp, #12
80020ca8:	e50b0008 	str	r0, [fp, #-8]
80020cac:	e50b100c 	str	r1, [fp, #-12]
80020cb0:	e51b3008 	ldr	r3, [fp, #-8]
80020cb4:	e2433006 	sub	r3, r3, #6
80020cb8:	e59f2034 	ldr	r2, [pc, #52]	@ 80020cf4 <get_mark+0x58>
80020cbc:	e2833008 	add	r3, r3, #8
80020cc0:	e1a03183 	lsl	r3, r3, #3
80020cc4:	e0823003 	add	r3, r2, r3
80020cc8:	e5932004 	ldr	r2, [r3, #4]
80020ccc:	e51b300c 	ldr	r3, [fp, #-12]
80020cd0:	e0823003 	add	r3, r2, r3
80020cd4:	e1a02183 	lsl	r2, r3, #3
80020cd8:	e59f3014 	ldr	r3, [pc, #20]	@ 80020cf4 <get_mark+0x58>
80020cdc:	e5933034 	ldr	r3, [r3, #52]	@ 0x34
80020ce0:	e0823003 	add	r3, r2, r3
80020ce4:	e1a00003 	mov	r0, r3
80020ce8:	e28bd000 	add	sp, fp, #0
80020cec:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
80020cf0:	e12fff1e 	bx	lr
80020cf4:	800ab818 	.word	0x800ab818

80020cf8 <blkid2mem>:
80020cf8:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
80020cfc:	e28db000 	add	fp, sp, #0
80020d00:	e24dd00c 	sub	sp, sp, #12
80020d04:	e50b0008 	str	r0, [fp, #-8]
80020d08:	e50b100c 	str	r1, [fp, #-12]
80020d0c:	e59f3020 	ldr	r3, [pc, #32]	@ 80020d34 <blkid2mem+0x3c>
80020d10:	e5933038 	ldr	r3, [r3, #56]	@ 0x38
80020d14:	e51b100c 	ldr	r1, [fp, #-12]
80020d18:	e51b2008 	ldr	r2, [fp, #-8]
80020d1c:	e1a02211 	lsl	r2, r1, r2
80020d20:	e0833002 	add	r3, r3, r2
80020d24:	e1a00003 	mov	r0, r3
80020d28:	e28bd000 	add	sp, fp, #0
80020d2c:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
80020d30:	e12fff1e 	bx	lr
80020d34:	800ab818 	.word	0x800ab818

80020d38 <mem2blkid>:
80020d38:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
80020d3c:	e28db000 	add	fp, sp, #0
80020d40:	e24dd00c 	sub	sp, sp, #12
80020d44:	e50b0008 	str	r0, [fp, #-8]
80020d48:	e50b100c 	str	r1, [fp, #-12]
80020d4c:	e51b200c 	ldr	r2, [fp, #-12]
80020d50:	e59f301c 	ldr	r3, [pc, #28]	@ 80020d74 <mem2blkid+0x3c>
80020d54:	e5933038 	ldr	r3, [r3, #56]	@ 0x38
80020d58:	e0422003 	sub	r2, r2, r3
80020d5c:	e51b3008 	ldr	r3, [fp, #-8]
80020d60:	e1a03332 	lsr	r3, r2, r3
80020d64:	e1a00003 	mov	r0, r3
80020d68:	e28bd000 	add	sp, fp, #0
80020d6c:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
80020d70:	e12fff1e 	bx	lr
80020d74:	800ab818 	.word	0x800ab818

80020d78 <available>:
80020d78:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
80020d7c:	e28db000 	add	fp, sp, #0
80020d80:	e24dd00c 	sub	sp, sp, #12
80020d84:	e50b0008 	str	r0, [fp, #-8]
80020d88:	e50b100c 	str	r1, [fp, #-12]
80020d8c:	e51b300c 	ldr	r3, [fp, #-12]
80020d90:	e203301f 	and	r3, r3, #31
80020d94:	e3a02001 	mov	r2, #1
80020d98:	e1a03312 	lsl	r3, r2, r3
80020d9c:	e1a02003 	mov	r2, r3
80020da0:	e51b3008 	ldr	r3, [fp, #-8]
80020da4:	e0033002 	and	r3, r3, r2
80020da8:	e1a00003 	mov	r0, r3
80020dac:	e28bd000 	add	sp, fp, #0
80020db0:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
80020db4:	e12fff1e 	bx	lr

80020db8 <kmem_init>:
80020db8:	e92d4800 	push	{fp, lr}
80020dbc:	e28db004 	add	fp, sp, #4
80020dc0:	e59f100c 	ldr	r1, [pc, #12]	@ 80020dd4 <kmem_init+0x1c>
80020dc4:	e59f000c 	ldr	r0, [pc, #12]	@ 80020dd8 <kmem_init+0x20>
80020dc8:	eb001444 	bl	80025ee0 <initlock>
80020dcc:	e1a00000 	nop			@ (mov r0, r0)
80020dd0:	e8bd8800 	pop	{fp, pc}
80020dd4:	800291fc 	.word	0x800291fc
80020dd8:	800ab818 	.word	0x800ab818

80020ddc <kmem_init2>:
80020ddc:	e92d4800 	push	{fp, lr}
80020de0:	e28db004 	add	fp, sp, #4
80020de4:	e24dd028 	sub	sp, sp, #40	@ 0x28
80020de8:	e50b0028 	str	r0, [fp, #-40]	@ 0xffffffd8
80020dec:	e50b102c 	str	r1, [fp, #-44]	@ 0xffffffd4
80020df0:	e51b3028 	ldr	r3, [fp, #-40]	@ 0xffffffd8
80020df4:	e59f217c 	ldr	r2, [pc, #380]	@ 80020f78 <kmem_init2+0x19c>
80020df8:	e5823034 	str	r3, [r2, #52]	@ 0x34
80020dfc:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
80020e00:	e59f2170 	ldr	r2, [pc, #368]	@ 80020f78 <kmem_init2+0x19c>
80020e04:	e582303c 	str	r3, [r2, #60]	@ 0x3c
80020e08:	e59f3168 	ldr	r3, [pc, #360]	@ 80020f78 <kmem_init2+0x19c>
80020e0c:	e593203c 	ldr	r2, [r3, #60]	@ 0x3c
80020e10:	e59f3160 	ldr	r3, [pc, #352]	@ 80020f78 <kmem_init2+0x19c>
80020e14:	e5933034 	ldr	r3, [r3, #52]	@ 0x34
80020e18:	e0423003 	sub	r3, r2, r3
80020e1c:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
80020e20:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80020e24:	e1a038a3 	lsr	r3, r3, #17
80020e28:	e2833001 	add	r3, r3, #1
80020e2c:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
80020e30:	e3a03000 	mov	r3, #0
80020e34:	e50b3010 	str	r3, [fp, #-16]
80020e38:	e3a03006 	mov	r3, #6
80020e3c:	e50b3008 	str	r3, [fp, #-8]
80020e40:	ea00002a 	b	80020ef0 <kmem_init2+0x114>
80020e44:	e51b3008 	ldr	r3, [fp, #-8]
80020e48:	e1a03183 	lsl	r3, r3, #3
80020e4c:	e59f2128 	ldr	r2, [pc, #296]	@ 80020f7c <kmem_init2+0x1a0>
80020e50:	e0833002 	add	r3, r3, r2
80020e54:	e50b301c 	str	r3, [fp, #-28]	@ 0xffffffe4
80020e58:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
80020e5c:	e51b2010 	ldr	r2, [fp, #-16]
80020e60:	e5832004 	str	r2, [r3, #4]
80020e64:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
80020e68:	e59f2110 	ldr	r2, [pc, #272]	@ 80020f80 <kmem_init2+0x1a4>
80020e6c:	e5832000 	str	r2, [r3]
80020e70:	e3a03000 	mov	r3, #0
80020e74:	e50b300c 	str	r3, [fp, #-12]
80020e78:	ea00000e 	b	80020eb8 <kmem_init2+0xdc>
80020e7c:	e51b3008 	ldr	r3, [fp, #-8]
80020e80:	e2833006 	add	r3, r3, #6
80020e84:	e51b100c 	ldr	r1, [fp, #-12]
80020e88:	e1a00003 	mov	r0, r3
80020e8c:	ebffff82 	bl	80020c9c <get_mark>
80020e90:	e50b0020 	str	r0, [fp, #-32]	@ 0xffffffe0
80020e94:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
80020e98:	e3e02000 	mvn	r2, #0
80020e9c:	e5832000 	str	r2, [r3]
80020ea0:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
80020ea4:	e3a02000 	mov	r2, #0
80020ea8:	e5832004 	str	r2, [r3, #4]
80020eac:	e51b300c 	ldr	r3, [fp, #-12]
80020eb0:	e2833001 	add	r3, r3, #1
80020eb4:	e50b300c 	str	r3, [fp, #-12]
80020eb8:	e51b300c 	ldr	r3, [fp, #-12]
80020ebc:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
80020ec0:	e1520003 	cmp	r2, r3
80020ec4:	8affffec 	bhi	80020e7c <kmem_init2+0xa0>
80020ec8:	e51b2010 	ldr	r2, [fp, #-16]
80020ecc:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
80020ed0:	e0823003 	add	r3, r2, r3
80020ed4:	e50b3010 	str	r3, [fp, #-16]
80020ed8:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
80020edc:	e1a03083 	lsl	r3, r3, #1
80020ee0:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
80020ee4:	e51b3008 	ldr	r3, [fp, #-8]
80020ee8:	e2433001 	sub	r3, r3, #1
80020eec:	e50b3008 	str	r3, [fp, #-8]
80020ef0:	e51b3008 	ldr	r3, [fp, #-8]
80020ef4:	e3530000 	cmp	r3, #0
80020ef8:	aaffffd1 	bge	80020e44 <kmem_init2+0x68>
80020efc:	e59f3074 	ldr	r3, [pc, #116]	@ 80020f78 <kmem_init2+0x19c>
80020f00:	e5932034 	ldr	r2, [r3, #52]	@ 0x34
80020f04:	e51b3010 	ldr	r3, [fp, #-16]
80020f08:	e1a03183 	lsl	r3, r3, #3
80020f0c:	e0823003 	add	r3, r2, r3
80020f10:	e2833eff 	add	r3, r3, #4080	@ 0xff0
80020f14:	e283300f 	add	r3, r3, #15
80020f18:	e3c33eff 	bic	r3, r3, #4080	@ 0xff0
80020f1c:	e3c3300f 	bic	r3, r3, #15
80020f20:	e59f2050 	ldr	r2, [pc, #80]	@ 80020f78 <kmem_init2+0x19c>
80020f24:	e5823038 	str	r3, [r2, #56]	@ 0x38
80020f28:	e59f3048 	ldr	r3, [pc, #72]	@ 80020f78 <kmem_init2+0x19c>
80020f2c:	e5933038 	ldr	r3, [r3, #56]	@ 0x38
80020f30:	e50b3008 	str	r3, [fp, #-8]
80020f34:	ea000006 	b	80020f54 <kmem_init2+0x178>
80020f38:	e51b3008 	ldr	r3, [fp, #-8]
80020f3c:	e3a0100c 	mov	r1, #12
80020f40:	e1a00003 	mov	r0, r3
80020f44:	eb00018d 	bl	80021580 <kfree>
80020f48:	e51b3008 	ldr	r3, [fp, #-8]
80020f4c:	e2833a01 	add	r3, r3, #4096	@ 0x1000
80020f50:	e50b3008 	str	r3, [fp, #-8]
80020f54:	e59f301c 	ldr	r3, [pc, #28]	@ 80020f78 <kmem_init2+0x19c>
80020f58:	e593203c 	ldr	r2, [r3, #60]	@ 0x3c
80020f5c:	e51b3008 	ldr	r3, [fp, #-8]
80020f60:	e1520003 	cmp	r2, r3
80020f64:	8afffff3 	bhi	80020f38 <kmem_init2+0x15c>
80020f68:	e1a00000 	nop			@ (mov r0, r0)
80020f6c:	e1a00000 	nop			@ (mov r0, r0)
80020f70:	e24bd004 	sub	sp, fp, #4
80020f74:	e8bd8800 	pop	{fp, pc}
80020f78:	800ab818 	.word	0x800ab818
80020f7c:	800ab858 	.word	0x800ab858
80020f80:	0000ffff 	.word	0x0000ffff

80020f84 <unmark_blk>:
80020f84:	e92d4800 	push	{fp, lr}
80020f88:	e28db004 	add	fp, sp, #4
80020f8c:	e24dd020 	sub	sp, sp, #32
80020f90:	e50b0020 	str	r0, [fp, #-32]	@ 0xffffffe0
80020f94:	e50b1024 	str	r1, [fp, #-36]	@ 0xffffffdc
80020f98:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
80020f9c:	e2433006 	sub	r3, r3, #6
80020fa0:	e2833008 	add	r3, r3, #8
80020fa4:	e1a03183 	lsl	r3, r3, #3
80020fa8:	e59f2168 	ldr	r2, [pc, #360]	@ 80021118 <unmark_blk+0x194>
80020fac:	e0833002 	add	r3, r3, r2
80020fb0:	e50b3008 	str	r3, [fp, #-8]
80020fb4:	e51b3024 	ldr	r3, [fp, #-36]	@ 0xffffffdc
80020fb8:	e1a032c3 	asr	r3, r3, #5
80020fbc:	e1a01003 	mov	r1, r3
80020fc0:	e51b0020 	ldr	r0, [fp, #-32]	@ 0xffffffe0
80020fc4:	ebffff34 	bl	80020c9c <get_mark>
80020fc8:	e50b000c 	str	r0, [fp, #-12]
80020fcc:	e51b300c 	ldr	r3, [fp, #-12]
80020fd0:	e5933004 	ldr	r3, [r3, #4]
80020fd4:	e51b1024 	ldr	r1, [fp, #-36]	@ 0xffffffdc
80020fd8:	e1a00003 	mov	r0, r3
80020fdc:	ebffff65 	bl	80020d78 <available>
80020fe0:	e1a03000 	mov	r3, r0
80020fe4:	e3530000 	cmp	r3, #0
80020fe8:	1a000001 	bne	80020ff4 <unmark_blk+0x70>
80020fec:	e59f0128 	ldr	r0, [pc, #296]	@ 8002111c <unmark_blk+0x198>
80020ff0:	eb0002c5 	bl	80021b0c <panic>
80020ff4:	e51b300c 	ldr	r3, [fp, #-12]
80020ff8:	e5933004 	ldr	r3, [r3, #4]
80020ffc:	e51b2024 	ldr	r2, [fp, #-36]	@ 0xffffffdc
80021000:	e202201f 	and	r2, r2, #31
80021004:	e3a01001 	mov	r1, #1
80021008:	e1a02211 	lsl	r2, r1, r2
8002100c:	e1e02002 	mvn	r2, r2
80021010:	e0022003 	and	r2, r2, r3
80021014:	e51b300c 	ldr	r3, [fp, #-12]
80021018:	e5832004 	str	r2, [r3, #4]
8002101c:	e51b300c 	ldr	r3, [fp, #-12]
80021020:	e5933004 	ldr	r3, [r3, #4]
80021024:	e3530000 	cmp	r3, #0
80021028:	1a000037 	bne	8002110c <unmark_blk+0x188>
8002102c:	e51b3024 	ldr	r3, [fp, #-36]	@ 0xffffffdc
80021030:	e1a032c3 	asr	r3, r3, #5
80021034:	e50b3024 	str	r3, [fp, #-36]	@ 0xffffffdc
80021038:	e51b300c 	ldr	r3, [fp, #-12]
8002103c:	e5933000 	ldr	r3, [r3]
80021040:	e1a03823 	lsr	r3, r3, #16
80021044:	e50b3010 	str	r3, [fp, #-16]
80021048:	e51b300c 	ldr	r3, [fp, #-12]
8002104c:	e5933000 	ldr	r3, [r3]
80021050:	e6ff3073 	uxth	r3, r3
80021054:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
80021058:	e51b3010 	ldr	r3, [fp, #-16]
8002105c:	e59f20bc 	ldr	r2, [pc, #188]	@ 80021120 <unmark_blk+0x19c>
80021060:	e1530002 	cmp	r3, r2
80021064:	0a00000d 	beq	800210a0 <unmark_blk+0x11c>
80021068:	e51b1010 	ldr	r1, [fp, #-16]
8002106c:	e51b0020 	ldr	r0, [fp, #-32]	@ 0xffffffe0
80021070:	ebffff09 	bl	80020c9c <get_mark>
80021074:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
80021078:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
8002107c:	e5933000 	ldr	r3, [r3]
80021080:	e1a03823 	lsr	r3, r3, #16
80021084:	e1a03803 	lsl	r3, r3, #16
80021088:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
8002108c:	e6ff2072 	uxth	r2, r2
80021090:	e1832002 	orr	r2, r3, r2
80021094:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80021098:	e5832000 	str	r2, [r3]
8002109c:	ea000007 	b	800210c0 <unmark_blk+0x13c>
800210a0:	e51b3008 	ldr	r3, [fp, #-8]
800210a4:	e5932000 	ldr	r2, [r3]
800210a8:	e51b3024 	ldr	r3, [fp, #-36]	@ 0xffffffdc
800210ac:	e1520003 	cmp	r2, r3
800210b0:	1a000002 	bne	800210c0 <unmark_blk+0x13c>
800210b4:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
800210b8:	e51b3008 	ldr	r3, [fp, #-8]
800210bc:	e5832000 	str	r2, [r3]
800210c0:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
800210c4:	e59f2054 	ldr	r2, [pc, #84]	@ 80021120 <unmark_blk+0x19c>
800210c8:	e1530002 	cmp	r3, r2
800210cc:	0a00000b 	beq	80021100 <unmark_blk+0x17c>
800210d0:	e51b1014 	ldr	r1, [fp, #-20]	@ 0xffffffec
800210d4:	e51b0020 	ldr	r0, [fp, #-32]	@ 0xffffffe0
800210d8:	ebfffeef 	bl	80020c9c <get_mark>
800210dc:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
800210e0:	e51b3010 	ldr	r3, [fp, #-16]
800210e4:	e1a02803 	lsl	r2, r3, #16
800210e8:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
800210ec:	e5933000 	ldr	r3, [r3]
800210f0:	e6ff3073 	uxth	r3, r3
800210f4:	e1822003 	orr	r2, r2, r3
800210f8:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
800210fc:	e5832000 	str	r2, [r3]
80021100:	e51b300c 	ldr	r3, [fp, #-12]
80021104:	e3e02000 	mvn	r2, #0
80021108:	e5832000 	str	r2, [r3]
8002110c:	e1a00000 	nop			@ (mov r0, r0)
80021110:	e24bd004 	sub	sp, fp, #4
80021114:	e8bd8800 	pop	{fp, pc}
80021118:	800ab818 	.word	0x800ab818
8002111c:	80029204 	.word	0x80029204
80021120:	0000ffff 	.word	0x0000ffff

80021124 <mark_blk>:
80021124:	e92d4800 	push	{fp, lr}
80021128:	e28db004 	add	fp, sp, #4
8002112c:	e24dd018 	sub	sp, sp, #24
80021130:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
80021134:	e50b101c 	str	r1, [fp, #-28]	@ 0xffffffe4
80021138:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
8002113c:	e2433006 	sub	r3, r3, #6
80021140:	e2833008 	add	r3, r3, #8
80021144:	e1a03183 	lsl	r3, r3, #3
80021148:	e59f2118 	ldr	r2, [pc, #280]	@ 80021268 <mark_blk+0x144>
8002114c:	e0833002 	add	r3, r3, r2
80021150:	e50b3008 	str	r3, [fp, #-8]
80021154:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
80021158:	e1a032c3 	asr	r3, r3, #5
8002115c:	e1a01003 	mov	r1, r3
80021160:	e51b0018 	ldr	r0, [fp, #-24]	@ 0xffffffe8
80021164:	ebfffecc 	bl	80020c9c <get_mark>
80021168:	e50b000c 	str	r0, [fp, #-12]
8002116c:	e51b300c 	ldr	r3, [fp, #-12]
80021170:	e5933004 	ldr	r3, [r3, #4]
80021174:	e3530000 	cmp	r3, #0
80021178:	03a03001 	moveq	r3, #1
8002117c:	13a03000 	movne	r3, #0
80021180:	e6ef3073 	uxtb	r3, r3
80021184:	e50b3010 	str	r3, [fp, #-16]
80021188:	e51b300c 	ldr	r3, [fp, #-12]
8002118c:	e5933004 	ldr	r3, [r3, #4]
80021190:	e51b101c 	ldr	r1, [fp, #-28]	@ 0xffffffe4
80021194:	e1a00003 	mov	r0, r3
80021198:	ebfffef6 	bl	80020d78 <available>
8002119c:	e1a03000 	mov	r3, r0
800211a0:	e3530000 	cmp	r3, #0
800211a4:	0a000001 	beq	800211b0 <mark_blk+0x8c>
800211a8:	e59f00bc 	ldr	r0, [pc, #188]	@ 8002126c <mark_blk+0x148>
800211ac:	eb000256 	bl	80021b0c <panic>
800211b0:	e51b300c 	ldr	r3, [fp, #-12]
800211b4:	e5933004 	ldr	r3, [r3, #4]
800211b8:	e51b201c 	ldr	r2, [fp, #-28]	@ 0xffffffe4
800211bc:	e202201f 	and	r2, r2, #31
800211c0:	e3a01001 	mov	r1, #1
800211c4:	e1a02211 	lsl	r2, r1, r2
800211c8:	e1832002 	orr	r2, r3, r2
800211cc:	e51b300c 	ldr	r3, [fp, #-12]
800211d0:	e5832004 	str	r2, [r3, #4]
800211d4:	e51b3010 	ldr	r3, [fp, #-16]
800211d8:	e3530000 	cmp	r3, #0
800211dc:	0a00001e 	beq	8002125c <mark_blk+0x138>
800211e0:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
800211e4:	e1a032c3 	asr	r3, r3, #5
800211e8:	e50b301c 	str	r3, [fp, #-28]	@ 0xffffffe4
800211ec:	e51b3008 	ldr	r3, [fp, #-8]
800211f0:	e5933000 	ldr	r3, [r3]
800211f4:	e1e03803 	mvn	r3, r3, lsl #16
800211f8:	e1e03823 	mvn	r3, r3, lsr #16
800211fc:	e51b200c 	ldr	r2, [fp, #-12]
80021200:	e5823000 	str	r3, [r2]
80021204:	e51b3008 	ldr	r3, [fp, #-8]
80021208:	e5933000 	ldr	r3, [r3]
8002120c:	e59f205c 	ldr	r2, [pc, #92]	@ 80021270 <mark_blk+0x14c>
80021210:	e1530002 	cmp	r3, r2
80021214:	0a00000d 	beq	80021250 <mark_blk+0x12c>
80021218:	e51b3008 	ldr	r3, [fp, #-8]
8002121c:	e5933000 	ldr	r3, [r3]
80021220:	e1a01003 	mov	r1, r3
80021224:	e51b0018 	ldr	r0, [fp, #-24]	@ 0xffffffe8
80021228:	ebfffe9b 	bl	80020c9c <get_mark>
8002122c:	e50b0014 	str	r0, [fp, #-20]	@ 0xffffffec
80021230:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
80021234:	e1a02803 	lsl	r2, r3, #16
80021238:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
8002123c:	e5933000 	ldr	r3, [r3]
80021240:	e6ff3073 	uxth	r3, r3
80021244:	e1822003 	orr	r2, r2, r3
80021248:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
8002124c:	e5832000 	str	r2, [r3]
80021250:	e51b201c 	ldr	r2, [fp, #-28]	@ 0xffffffe4
80021254:	e51b3008 	ldr	r3, [fp, #-8]
80021258:	e5832000 	str	r2, [r3]
8002125c:	e1a00000 	nop			@ (mov r0, r0)
80021260:	e24bd004 	sub	sp, fp, #4
80021264:	e8bd8800 	pop	{fp, pc}
80021268:	800ab818 	.word	0x800ab818
8002126c:	80029214 	.word	0x80029214
80021270:	0000ffff 	.word	0x0000ffff

80021274 <get_blk>:
80021274:	e92d4800 	push	{fp, lr}
80021278:	e28db004 	add	fp, sp, #4
8002127c:	e24dd018 	sub	sp, sp, #24
80021280:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
80021284:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80021288:	e2433006 	sub	r3, r3, #6
8002128c:	e2833008 	add	r3, r3, #8
80021290:	e1a03183 	lsl	r3, r3, #3
80021294:	e59f20c0 	ldr	r2, [pc, #192]	@ 8002135c <get_blk+0xe8>
80021298:	e0833002 	add	r3, r3, r2
8002129c:	e50b300c 	str	r3, [fp, #-12]
800212a0:	e51b300c 	ldr	r3, [fp, #-12]
800212a4:	e5933000 	ldr	r3, [r3]
800212a8:	e1a01003 	mov	r1, r3
800212ac:	e51b0018 	ldr	r0, [fp, #-24]	@ 0xffffffe8
800212b0:	ebfffe79 	bl	80020c9c <get_mark>
800212b4:	e50b0010 	str	r0, [fp, #-16]
800212b8:	e51b3010 	ldr	r3, [fp, #-16]
800212bc:	e5933004 	ldr	r3, [r3, #4]
800212c0:	e3530000 	cmp	r3, #0
800212c4:	1a000001 	bne	800212d0 <get_blk+0x5c>
800212c8:	e59f0090 	ldr	r0, [pc, #144]	@ 80021360 <get_blk+0xec>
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
80021310:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
80021314:	e51b1014 	ldr	r1, [fp, #-20]	@ 0xffffffec
80021318:	e51b0018 	ldr	r0, [fp, #-24]	@ 0xffffffe8
8002131c:	ebffff18 	bl	80020f84 <unmark_blk>
80021320:	e51b1014 	ldr	r1, [fp, #-20]	@ 0xffffffec
80021324:	e51b0018 	ldr	r0, [fp, #-24]	@ 0xffffffe8
80021328:	ebfffe72 	bl	80020cf8 <blkid2mem>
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
80021360:	80029224 	.word	0x80029224

80021364 <_kmalloc>:
80021364:	e92d4800 	push	{fp, lr}
80021368:	e28db004 	add	fp, sp, #4
8002136c:	e24dd010 	sub	sp, sp, #16
80021370:	e50b0010 	str	r0, [fp, #-16]
80021374:	e51b3010 	ldr	r3, [fp, #-16]
80021378:	e2433006 	sub	r3, r3, #6
8002137c:	e2833008 	add	r3, r3, #8
80021380:	e1a03183 	lsl	r3, r3, #3
80021384:	e59f2090 	ldr	r2, [pc, #144]	@ 8002141c <_kmalloc+0xb8>
80021388:	e0833002 	add	r3, r3, r2
8002138c:	e50b300c 	str	r3, [fp, #-12]
80021390:	e3a03000 	mov	r3, #0
80021394:	e50b3008 	str	r3, [fp, #-8]
80021398:	e51b300c 	ldr	r3, [fp, #-12]
8002139c:	e5933000 	ldr	r3, [r3]
800213a0:	e59f2078 	ldr	r2, [pc, #120]	@ 80021420 <_kmalloc+0xbc>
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
8002144c:	e59f002c 	ldr	r0, [pc, #44]	@ 80021480 <kmalloc+0x5c>
80021450:	eb0001ad 	bl	80021b0c <panic>
80021454:	e59f0028 	ldr	r0, [pc, #40]	@ 80021484 <kmalloc+0x60>
80021458:	eb0012b2 	bl	80025f28 <acquire>
8002145c:	e51b0010 	ldr	r0, [fp, #-16]
80021460:	ebffffbf 	bl	80021364 <_kmalloc>
80021464:	e50b0008 	str	r0, [fp, #-8]
80021468:	e59f0014 	ldr	r0, [pc, #20]	@ 80021484 <kmalloc+0x60>
8002146c:	eb0012b8 	bl	80025f54 <release>
80021470:	e51b3008 	ldr	r3, [fp, #-8]
80021474:	e1a00003 	mov	r0, r3
80021478:	e24bd004 	sub	sp, fp, #4
8002147c:	e8bd8800 	pop	{fp, pc}
80021480:	8002923c 	.word	0x8002923c
80021484:	800ab818 	.word	0x800ab818

80021488 <_kfree>:
80021488:	e92d4800 	push	{fp, lr}
8002148c:	e28db004 	add	fp, sp, #4
80021490:	e24dd018 	sub	sp, sp, #24
80021494:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
80021498:	e50b101c 	str	r1, [fp, #-28]	@ 0xffffffe4
8002149c:	e51b1018 	ldr	r1, [fp, #-24]	@ 0xffffffe8
800214a0:	e51b001c 	ldr	r0, [fp, #-28]	@ 0xffffffe4
800214a4:	ebfffe23 	bl	80020d38 <mem2blkid>
800214a8:	e50b0008 	str	r0, [fp, #-8]
800214ac:	e51b3008 	ldr	r3, [fp, #-8]
800214b0:	e1a032c3 	asr	r3, r3, #5
800214b4:	e1a01003 	mov	r1, r3
800214b8:	e51b001c 	ldr	r0, [fp, #-28]	@ 0xffffffe4
800214bc:	ebfffdf6 	bl	80020c9c <get_mark>
800214c0:	e50b000c 	str	r0, [fp, #-12]
800214c4:	e51b300c 	ldr	r3, [fp, #-12]
800214c8:	e5933004 	ldr	r3, [r3, #4]
800214cc:	e51b1008 	ldr	r1, [fp, #-8]
800214d0:	e1a00003 	mov	r0, r3
800214d4:	ebfffe27 	bl	80020d78 <available>
800214d8:	e1a03000 	mov	r3, r0
800214dc:	e3530000 	cmp	r3, #0
800214e0:	0a000001 	beq	800214ec <_kfree+0x64>
800214e4:	e59f0090 	ldr	r0, [pc, #144]	@ 8002157c <_kfree+0xf4>
800214e8:	eb000187 	bl	80021b0c <panic>
800214ec:	e51b3008 	ldr	r3, [fp, #-8]
800214f0:	e2233001 	eor	r3, r3, #1
800214f4:	e50b3010 	str	r3, [fp, #-16]
800214f8:	e51b300c 	ldr	r3, [fp, #-12]
800214fc:	e5933004 	ldr	r3, [r3, #4]
80021500:	e51b1010 	ldr	r1, [fp, #-16]
80021504:	e1a00003 	mov	r0, r3
80021508:	ebfffe1a 	bl	80020d78 <available>
8002150c:	e1a03000 	mov	r3, r0
80021510:	e3530000 	cmp	r3, #0
80021514:	0a000002 	beq	80021524 <_kfree+0x9c>
80021518:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
8002151c:	e353000c 	cmp	r3, #12
80021520:	1a000003 	bne	80021534 <_kfree+0xac>
80021524:	e51b1008 	ldr	r1, [fp, #-8]
80021528:	e51b001c 	ldr	r0, [fp, #-28]	@ 0xffffffe4
8002152c:	ebfffefc 	bl	80021124 <mark_blk>
80021530:	ea00000e 	b	80021570 <_kfree+0xe8>
80021534:	e51b1010 	ldr	r1, [fp, #-16]
80021538:	e51b001c 	ldr	r0, [fp, #-28]	@ 0xffffffe4
8002153c:	ebfffe90 	bl	80020f84 <unmark_blk>
80021540:	e51b3008 	ldr	r3, [fp, #-8]
80021544:	e3c33001 	bic	r3, r3, #1
80021548:	e1a01003 	mov	r1, r3
8002154c:	e51b001c 	ldr	r0, [fp, #-28]	@ 0xffffffe4
80021550:	ebfffde8 	bl	80020cf8 <blkid2mem>
80021554:	e1a02000 	mov	r2, r0
80021558:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
8002155c:	e2833001 	add	r3, r3, #1
80021560:	e1a01003 	mov	r1, r3
80021564:	e1a00002 	mov	r0, r2
80021568:	ebffffc6 	bl	80021488 <_kfree>
8002156c:	e1a00000 	nop			@ (mov r0, r0)
80021570:	e1a00000 	nop			@ (mov r0, r0)
80021574:	e24bd004 	sub	sp, fp, #4
80021578:	e8bd8800 	pop	{fp, pc}
8002157c:	8002925c 	.word	0x8002925c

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
800215d0:	e59f0028 	ldr	r0, [pc, #40]	@ 80021600 <kfree+0x80>
800215d4:	eb00014c 	bl	80021b0c <panic>
800215d8:	e59f0024 	ldr	r0, [pc, #36]	@ 80021604 <kfree+0x84>
800215dc:	eb001251 	bl	80025f28 <acquire>
800215e0:	e51b100c 	ldr	r1, [fp, #-12]
800215e4:	e51b0008 	ldr	r0, [fp, #-8]
800215e8:	ebffffa6 	bl	80021488 <_kfree>
800215ec:	e59f0010 	ldr	r0, [pc, #16]	@ 80021604 <kfree+0x84>
800215f0:	eb001257 	bl	80025f54 <release>
800215f4:	e1a00000 	nop			@ (mov r0, r0)
800215f8:	e24bd004 	sub	sp, fp, #4
800215fc:	e8bd8800 	pop	{fp, pc}
80021600:	80029270 	.word	0x80029270
80021604:	800ab818 	.word	0x800ab818

80021608 <free_page>:
80021608:	e92d4800 	push	{fp, lr}
8002160c:	e28db004 	add	fp, sp, #4
80021610:	e24dd008 	sub	sp, sp, #8
80021614:	e50b0008 	str	r0, [fp, #-8]
80021618:	e3a0100c 	mov	r1, #12
8002161c:	e51b0008 	ldr	r0, [fp, #-8]
80021620:	ebffffd6 	bl	80021580 <kfree>
80021624:	e1a00000 	nop			@ (mov r0, r0)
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
80021720:	e1a00000 	nop			@ (mov r0, r0)
80021724:	e51b3008 	ldr	r3, [fp, #-8]
80021728:	e3530005 	cmp	r3, #5
8002172c:	8a000002 	bhi	8002173c <get_order+0xf0>
80021730:	e3a03006 	mov	r3, #6
80021734:	e50b3008 	str	r3, [fp, #-8]
80021738:	ea000004 	b	80021750 <get_order+0x104>
8002173c:	e51b3008 	ldr	r3, [fp, #-8]
80021740:	e353000c 	cmp	r3, #12
80021744:	9a000001 	bls	80021750 <get_order+0x104>
80021748:	e59f0010 	ldr	r0, [pc, #16]	@ 80021760 <get_order+0x114>
8002174c:	eb0000ee 	bl	80021b0c <panic>
80021750:	e51b3008 	ldr	r3, [fp, #-8]
80021754:	e1a00003 	mov	r0, r3
80021758:	e24bd004 	sub	sp, fp, #4
8002175c:	e8bd8800 	pop	{fp, pc}
80021760:	800292a0 	.word	0x800292a0

80021764 <printint>:
80021764:	e92d4800 	push	{fp, lr}
80021768:	e28db004 	add	fp, sp, #4
8002176c:	e24dd028 	sub	sp, sp, #40	@ 0x28
80021770:	e50b0020 	str	r0, [fp, #-32]	@ 0xffffffe0
80021774:	e50b1024 	str	r1, [fp, #-36]	@ 0xffffffdc
80021778:	e50b2028 	str	r2, [fp, #-40]	@ 0xffffffd8
8002177c:	e51b3028 	ldr	r3, [fp, #-40]	@ 0xffffffd8
80021780:	e3530000 	cmp	r3, #0
80021784:	0a00000a 	beq	800217b4 <printint+0x50>
80021788:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
8002178c:	e1a03fa3 	lsr	r3, r3, #31
80021790:	e6ef3073 	uxtb	r3, r3
80021794:	e50b3028 	str	r3, [fp, #-40]	@ 0xffffffd8
80021798:	e51b3028 	ldr	r3, [fp, #-40]	@ 0xffffffd8
8002179c:	e3530000 	cmp	r3, #0
800217a0:	0a000003 	beq	800217b4 <printint+0x50>
800217a4:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
800217a8:	e2633000 	rsb	r3, r3, #0
800217ac:	e50b300c 	str	r3, [fp, #-12]
800217b0:	ea000001 	b	800217bc <printint+0x58>
800217b4:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
800217b8:	e50b300c 	str	r3, [fp, #-12]
800217bc:	e3a03000 	mov	r3, #0
800217c0:	e50b3008 	str	r3, [fp, #-8]
800217c4:	e51b2024 	ldr	r2, [fp, #-36]	@ 0xffffffdc
800217c8:	e51b300c 	ldr	r3, [fp, #-12]
800217cc:	e1a01002 	mov	r1, r2
800217d0:	e1a00003 	mov	r0, r3
800217d4:	eb001e0e 	bl	80029014 <__aeabi_uidivmod>
800217d8:	e1a03001 	mov	r3, r1
800217dc:	e1a01003 	mov	r1, r3
800217e0:	e51b3008 	ldr	r3, [fp, #-8]
800217e4:	e2832001 	add	r2, r3, #1
800217e8:	e50b2008 	str	r2, [fp, #-8]
800217ec:	e59f20a0 	ldr	r2, [pc, #160]	@ 80021894 <printint+0x130>
800217f0:	e7d22001 	ldrb	r2, [r2, r1]
800217f4:	e2433004 	sub	r3, r3, #4
800217f8:	e083300b 	add	r3, r3, fp
800217fc:	e5432018 	strb	r2, [r3, #-24]	@ 0xffffffe8
80021800:	e51b3024 	ldr	r3, [fp, #-36]	@ 0xffffffdc
80021804:	e1a01003 	mov	r1, r3
80021808:	e51b000c 	ldr	r0, [fp, #-12]
8002180c:	eb001dc3 	bl	80028f20 <__udivsi3>
80021810:	e1a03000 	mov	r3, r0
80021814:	e50b300c 	str	r3, [fp, #-12]
80021818:	e51b300c 	ldr	r3, [fp, #-12]
8002181c:	e3530000 	cmp	r3, #0
80021820:	1affffe7 	bne	800217c4 <printint+0x60>
80021824:	e51b3028 	ldr	r3, [fp, #-40]	@ 0xffffffd8
80021828:	e3530000 	cmp	r3, #0
8002182c:	0a00000e 	beq	8002186c <printint+0x108>
80021830:	e51b3008 	ldr	r3, [fp, #-8]
80021834:	e2832001 	add	r2, r3, #1
80021838:	e50b2008 	str	r2, [fp, #-8]
8002183c:	e2433004 	sub	r3, r3, #4
80021840:	e083300b 	add	r3, r3, fp
80021844:	e3a0202d 	mov	r2, #45	@ 0x2d
80021848:	e5432018 	strb	r2, [r3, #-24]	@ 0xffffffe8
8002184c:	ea000006 	b	8002186c <printint+0x108>
80021850:	e24b201c 	sub	r2, fp, #28
80021854:	e51b3008 	ldr	r3, [fp, #-8]
80021858:	e0823003 	add	r3, r2, r3
8002185c:	e5d33000 	ldrb	r3, [r3]
80021860:	e3a01000 	mov	r1, #0
80021864:	e1a00003 	mov	r0, r3
80021868:	eb0000c0 	bl	80021b70 <consputc>
8002186c:	e51b3008 	ldr	r3, [fp, #-8]
80021870:	e2433001 	sub	r3, r3, #1
80021874:	e50b3008 	str	r3, [fp, #-8]
80021878:	e51b3008 	ldr	r3, [fp, #-8]
8002187c:	e3530000 	cmp	r3, #0
80021880:	aafffff2 	bge	80021850 <printint+0xec>
80021884:	e1a00000 	nop			@ (mov r0, r0)
80021888:	e1a00000 	nop			@ (mov r0, r0)
8002188c:	e24bd004 	sub	sp, fp, #4
80021890:	e8bd8800 	pop	{fp, pc}
80021894:	8002a000 	.word	0x8002a000

80021898 <cprintf>:
80021898:	e92d000f 	push	{r0, r1, r2, r3}
8002189c:	e92d4800 	push	{fp, lr}
800218a0:	e28db004 	add	fp, sp, #4
800218a4:	e24dd018 	sub	sp, sp, #24
800218a8:	e59f3250 	ldr	r3, [pc, #592]	@ 80021b00 <cprintf+0x268>
800218ac:	e5933034 	ldr	r3, [r3, #52]	@ 0x34
800218b0:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
800218b4:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
800218b8:	e3530000 	cmp	r3, #0
800218bc:	0a000001 	beq	800218c8 <cprintf+0x30>
800218c0:	e59f0238 	ldr	r0, [pc, #568]	@ 80021b00 <cprintf+0x268>
800218c4:	eb001197 	bl	80025f28 <acquire>
800218c8:	e59b3004 	ldr	r3, [fp, #4]
800218cc:	e3530000 	cmp	r3, #0
800218d0:	1a000001 	bne	800218dc <cprintf+0x44>
800218d4:	e59f0228 	ldr	r0, [pc, #552]	@ 80021b04 <cprintf+0x26c>
800218d8:	eb00008b 	bl	80021b0c <panic>
800218dc:	e28b3008 	add	r3, fp, #8
800218e0:	e50b300c 	str	r3, [fp, #-12]
800218e4:	e3a03000 	mov	r3, #0
800218e8:	e50b3008 	str	r3, [fp, #-8]
800218ec:	ea00006f 	b	80021ab0 <cprintf+0x218>
800218f0:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
800218f4:	e3530025 	cmp	r3, #37	@ 0x25
800218f8:	0a000003 	beq	8002190c <cprintf+0x74>
800218fc:	e3a01000 	mov	r1, #0
80021900:	e51b0018 	ldr	r0, [fp, #-24]	@ 0xffffffe8
80021904:	eb000099 	bl	80021b70 <consputc>
80021908:	ea000065 	b	80021aa4 <cprintf+0x20c>
8002190c:	e59b2004 	ldr	r2, [fp, #4]
80021910:	e51b3008 	ldr	r3, [fp, #-8]
80021914:	e2833001 	add	r3, r3, #1
80021918:	e50b3008 	str	r3, [fp, #-8]
8002191c:	e51b3008 	ldr	r3, [fp, #-8]
80021920:	e0823003 	add	r3, r2, r3
80021924:	e5d33000 	ldrb	r3, [r3]
80021928:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
8002192c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80021930:	e3530000 	cmp	r3, #0
80021934:	0a000066 	beq	80021ad4 <cprintf+0x23c>
80021938:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
8002193c:	e3530025 	cmp	r3, #37	@ 0x25
80021940:	0a00004c 	beq	80021a78 <cprintf+0x1e0>
80021944:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80021948:	e3530025 	cmp	r3, #37	@ 0x25
8002194c:	ba00004d 	blt	80021a88 <cprintf+0x1f0>
80021950:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80021954:	e3530078 	cmp	r3, #120	@ 0x78
80021958:	ca00004a 	bgt	80021a88 <cprintf+0x1f0>
8002195c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80021960:	e3530064 	cmp	r3, #100	@ 0x64
80021964:	ba000047 	blt	80021a88 <cprintf+0x1f0>
80021968:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
8002196c:	e2433064 	sub	r3, r3, #100	@ 0x64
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
80021a38:	e59f30c8 	ldr	r3, [pc, #200]	@ 80021b08 <cprintf+0x270>
80021a3c:	e50b3010 	str	r3, [fp, #-16]
80021a40:	ea000007 	b	80021a64 <cprintf+0x1cc>
80021a44:	e51b3010 	ldr	r3, [fp, #-16]
80021a48:	e5d33000 	ldrb	r3, [r3]
80021a4c:	e3a01000 	mov	r1, #0
80021a50:	e1a00003 	mov	r0, r3
80021a54:	eb000045 	bl	80021b70 <consputc>
80021a58:	e51b3010 	ldr	r3, [fp, #-16]
80021a5c:	e2833001 	add	r3, r3, #1
80021a60:	e50b3010 	str	r3, [fp, #-16]
80021a64:	e51b3010 	ldr	r3, [fp, #-16]
80021a68:	e5d33000 	ldrb	r3, [r3]
80021a6c:	e3530000 	cmp	r3, #0
80021a70:	1afffff3 	bne	80021a44 <cprintf+0x1ac>
80021a74:	ea00000a 	b	80021aa4 <cprintf+0x20c>
80021a78:	e3a01000 	mov	r1, #0
80021a7c:	e3a00025 	mov	r0, #37	@ 0x25
80021a80:	eb00003a 	bl	80021b70 <consputc>
80021a84:	ea000006 	b	80021aa4 <cprintf+0x20c>
80021a88:	e3a01000 	mov	r1, #0
80021a8c:	e3a00025 	mov	r0, #37	@ 0x25
80021a90:	eb000036 	bl	80021b70 <consputc>
80021a94:	e3a01000 	mov	r1, #0
80021a98:	e51b0018 	ldr	r0, [fp, #-24]	@ 0xffffffe8
80021a9c:	eb000033 	bl	80021b70 <consputc>
80021aa0:	e1a00000 	nop			@ (mov r0, r0)
80021aa4:	e51b3008 	ldr	r3, [fp, #-8]
80021aa8:	e2833001 	add	r3, r3, #1
80021aac:	e50b3008 	str	r3, [fp, #-8]
80021ab0:	e59b2004 	ldr	r2, [fp, #4]
80021ab4:	e51b3008 	ldr	r3, [fp, #-8]
80021ab8:	e0823003 	add	r3, r2, r3
80021abc:	e5d33000 	ldrb	r3, [r3]
80021ac0:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
80021ac4:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80021ac8:	e3530000 	cmp	r3, #0
80021acc:	1affff87 	bne	800218f0 <cprintf+0x58>
80021ad0:	ea000000 	b	80021ad8 <cprintf+0x240>
80021ad4:	e1a00000 	nop			@ (mov r0, r0)
80021ad8:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
80021adc:	e3530000 	cmp	r3, #0
80021ae0:	0a000001 	beq	80021aec <cprintf+0x254>
80021ae4:	e59f0014 	ldr	r0, [pc, #20]	@ 80021b00 <cprintf+0x268>
80021ae8:	eb001119 	bl	80025f54 <release>
80021aec:	e1a00000 	nop			@ (mov r0, r0)
80021af0:	e24bd004 	sub	sp, fp, #4
80021af4:	e8bd4800 	pop	{fp, lr}
80021af8:	e28dd010 	add	sp, sp, #16
80021afc:	e12fff1e 	bx	lr
80021b00:	800ab894 	.word	0x800ab894
80021b04:	800292b0 	.word	0x800292b0
80021b08:	800292bc 	.word	0x800292bc

80021b0c <panic>:
80021b0c:	e92d4800 	push	{fp, lr}
80021b10:	e28db004 	add	fp, sp, #4
80021b14:	e24dd008 	sub	sp, sp, #8
80021b18:	e50b0008 	str	r0, [fp, #-8]
80021b1c:	ebfffa87 	bl	80020540 <cli>
80021b20:	e59f3038 	ldr	r3, [pc, #56]	@ 80021b60 <panic+0x54>
80021b24:	e3a02000 	mov	r2, #0
80021b28:	e5832034 	str	r2, [r3, #52]	@ 0x34
80021b2c:	e59f3030 	ldr	r3, [pc, #48]	@ 80021b64 <panic+0x58>
80021b30:	e5933000 	ldr	r3, [r3]
80021b34:	e5d33000 	ldrb	r3, [r3]
80021b38:	e1a01003 	mov	r1, r3
80021b3c:	e59f0024 	ldr	r0, [pc, #36]	@ 80021b68 <panic+0x5c>
80021b40:	ebffff54 	bl	80021898 <cprintf>
80021b44:	e51b0008 	ldr	r0, [fp, #-8]
80021b48:	ebfffb2f 	bl	8002080c <show_callstk>
80021b4c:	e59f3018 	ldr	r3, [pc, #24]	@ 80021b6c <panic+0x60>
80021b50:	e3a02001 	mov	r2, #1
80021b54:	e5832000 	str	r2, [r3]
80021b58:	e1a00000 	nop			@ (mov r0, r0)
80021b5c:	eafffffd 	b	80021b58 <panic+0x4c>
80021b60:	800ab894 	.word	0x800ab894
80021b64:	800ad818 	.word	0x800ad818
80021b68:	800292c4 	.word	0x800292c4
80021b6c:	800ab890 	.word	0x800ab890

80021b70 <consputc>:
80021b70:	e92d4800 	push	{fp, lr}
80021b74:	e28db004 	add	fp, sp, #4
80021b78:	e24dd010 	sub	sp, sp, #16
80021b7c:	e50b0010 	str	r0, [fp, #-16]
80021b80:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
80021b84:	e59f3160 	ldr	r3, [pc, #352]	@ 80021cec <consputc+0x17c>
80021b88:	e5933000 	ldr	r3, [r3]
80021b8c:	e3530000 	cmp	r3, #0
80021b90:	0a000002 	beq	80021ba0 <consputc+0x30>
80021b94:	ebfffa69 	bl	80020540 <cli>
80021b98:	e1a00000 	nop			@ (mov r0, r0)
80021b9c:	eafffffd 	b	80021b98 <consputc+0x28>
80021ba0:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
80021ba4:	e3530001 	cmp	r3, #1
80021ba8:	1a000040 	bne	80021cb0 <consputc+0x140>
80021bac:	e59f313c 	ldr	r3, [pc, #316]	@ 80021cf0 <consputc+0x180>
80021bb0:	e5933234 	ldr	r3, [r3, #564]	@ 0x234
80021bb4:	e50b3008 	str	r3, [fp, #-8]
80021bb8:	e3a03000 	mov	r3, #0
80021bbc:	e50b300c 	str	r3, [fp, #-12]
80021bc0:	ea000011 	b	80021c0c <consputc+0x9c>
80021bc4:	e51b100c 	ldr	r1, [fp, #-12]
80021bc8:	e2813001 	add	r3, r1, #1
80021bcc:	e50b300c 	str	r3, [fp, #-12]
80021bd0:	e51b3008 	ldr	r3, [fp, #-8]
80021bd4:	e2832001 	add	r2, r3, #1
80021bd8:	e50b2008 	str	r2, [fp, #-8]
80021bdc:	e2732000 	rsbs	r2, r3, #0
80021be0:	e1a03b83 	lsl	r3, r3, #23
80021be4:	e1a03ba3 	lsr	r3, r3, #23
80021be8:	e1a02b82 	lsl	r2, r2, #23
80021bec:	e1a02ba2 	lsr	r2, r2, #23
80021bf0:	52623000 	rsbpl	r3, r2, #0
80021bf4:	e59f20f8 	ldr	r2, [pc, #248]	@ 80021cf4 <consputc+0x184>
80021bf8:	e7d21001 	ldrb	r1, [r2, r1]
80021bfc:	e59f20ec 	ldr	r2, [pc, #236]	@ 80021cf0 <consputc+0x180>
80021c00:	e0823003 	add	r3, r2, r3
80021c04:	e1a02001 	mov	r2, r1
80021c08:	e5c32034 	strb	r2, [r3, #52]	@ 0x34
80021c0c:	e59f30e4 	ldr	r3, [pc, #228]	@ 80021cf8 <consputc+0x188>
80021c10:	e5933000 	ldr	r3, [r3]
80021c14:	e51b200c 	ldr	r2, [fp, #-12]
80021c18:	e1520003 	cmp	r2, r3
80021c1c:	aa000002 	bge	80021c2c <consputc+0xbc>
80021c20:	e51b300c 	ldr	r3, [fp, #-12]
80021c24:	e3530c02 	cmp	r3, #512	@ 0x200
80021c28:	baffffe5 	blt	80021bc4 <consputc+0x54>
80021c2c:	e51b3008 	ldr	r3, [fp, #-8]
80021c30:	e2832001 	add	r2, r3, #1
80021c34:	e50b2008 	str	r2, [fp, #-8]
80021c38:	e2732000 	rsbs	r2, r3, #0
80021c3c:	e1a03b83 	lsl	r3, r3, #23
80021c40:	e1a03ba3 	lsr	r3, r3, #23
80021c44:	e1a02b82 	lsl	r2, r2, #23
80021c48:	e1a02ba2 	lsr	r2, r2, #23
80021c4c:	52623000 	rsbpl	r3, r2, #0
80021c50:	e51b2010 	ldr	r2, [fp, #-16]
80021c54:	e6ef1072 	uxtb	r1, r2
80021c58:	e59f2090 	ldr	r2, [pc, #144]	@ 80021cf0 <consputc+0x180>
80021c5c:	e0823003 	add	r3, r2, r3
80021c60:	e1a02001 	mov	r2, r1
80021c64:	e5c32034 	strb	r2, [r3, #52]	@ 0x34
80021c68:	e51b3008 	ldr	r3, [fp, #-8]
80021c6c:	e59f207c 	ldr	r2, [pc, #124]	@ 80021cf0 <consputc+0x180>
80021c70:	e5823238 	str	r3, [r2, #568]	@ 0x238
80021c74:	e51b3008 	ldr	r3, [fp, #-8]
80021c78:	e59f2070 	ldr	r2, [pc, #112]	@ 80021cf0 <consputc+0x180>
80021c7c:	e582323c 	str	r3, [r2, #572]	@ 0x23c
80021c80:	e51b300c 	ldr	r3, [fp, #-12]
80021c84:	e2832001 	add	r2, r3, #1
80021c88:	e50b200c 	str	r2, [fp, #-12]
80021c8c:	e51b2010 	ldr	r2, [fp, #-16]
80021c90:	e6ef1072 	uxtb	r1, r2
80021c94:	e59f2058 	ldr	r2, [pc, #88]	@ 80021cf4 <consputc+0x184>
80021c98:	e7c21003 	strb	r1, [r2, r3]
80021c9c:	e59f3054 	ldr	r3, [pc, #84]	@ 80021cf8 <consputc+0x188>
80021ca0:	e5933000 	ldr	r3, [r3]
80021ca4:	e2833001 	add	r3, r3, #1
80021ca8:	e59f2048 	ldr	r2, [pc, #72]	@ 80021cf8 <consputc+0x188>
80021cac:	e5823000 	str	r3, [r2]
80021cb0:	e51b3010 	ldr	r3, [fp, #-16]
80021cb4:	e3530c01 	cmp	r3, #256	@ 0x100
80021cb8:	1a000006 	bne	80021cd8 <consputc+0x168>
80021cbc:	e3a00008 	mov	r0, #8
80021cc0:	eb001c55 	bl	80028e1c <uartputc>
80021cc4:	e3a00020 	mov	r0, #32
80021cc8:	eb001c53 	bl	80028e1c <uartputc>
80021ccc:	e3a00008 	mov	r0, #8
80021cd0:	eb001c51 	bl	80028e1c <uartputc>
80021cd4:	ea000001 	b	80021ce0 <consputc+0x170>
80021cd8:	e51b0010 	ldr	r0, [fp, #-16]
80021cdc:	eb001c4e 	bl	80028e1c <uartputc>
80021ce0:	e1a00000 	nop			@ (mov r0, r0)
80021ce4:	e24bd004 	sub	sp, fp, #4
80021ce8:	e8bd8800 	pop	{fp, pc}
80021cec:	800ab890 	.word	0x800ab890
80021cf0:	800ab8cc 	.word	0x800ab8cc
80021cf4:	800abb0c 	.word	0x800abb0c
80021cf8:	800abd0c 	.word	0x800abd0c

80021cfc <consoleintr>:
80021cfc:	e92d4800 	push	{fp, lr}
80021d00:	e28db004 	add	fp, sp, #4
80021d04:	e24dd010 	sub	sp, sp, #16
80021d08:	e50b0010 	str	r0, [fp, #-16]
80021d0c:	e59f01bc 	ldr	r0, [pc, #444]	@ 80021ed0 <consoleintr+0x1d4>
80021d10:	eb001084 	bl	80025f28 <acquire>
80021d14:	ea000062 	b	80021ea4 <consoleintr+0x1a8>
80021d18:	e51b3008 	ldr	r3, [fp, #-8]
80021d1c:	e3530010 	cmp	r3, #16
80021d20:	0a000003 	beq	80021d34 <consoleintr+0x38>
80021d24:	e51b3008 	ldr	r3, [fp, #-8]
80021d28:	e3530015 	cmp	r3, #21
80021d2c:	0a00000a 	beq	80021d5c <consoleintr+0x60>
80021d30:	ea00001a 	b	80021da0 <consoleintr+0xa4>
80021d34:	eb000fe6 	bl	80025cd4 <procdump>
80021d38:	ea000059 	b	80021ea4 <consoleintr+0x1a8>
80021d3c:	e59f318c 	ldr	r3, [pc, #396]	@ 80021ed0 <consoleintr+0x1d4>
80021d40:	e593323c 	ldr	r3, [r3, #572]	@ 0x23c
80021d44:	e2433001 	sub	r3, r3, #1
80021d48:	e59f2180 	ldr	r2, [pc, #384]	@ 80021ed0 <consoleintr+0x1d4>
80021d4c:	e582323c 	str	r3, [r2, #572]	@ 0x23c
80021d50:	e3a01000 	mov	r1, #0
80021d54:	e3a00c01 	mov	r0, #256	@ 0x100
80021d58:	ebffff84 	bl	80021b70 <consputc>
80021d5c:	e59f316c 	ldr	r3, [pc, #364]	@ 80021ed0 <consoleintr+0x1d4>
80021d60:	e593223c 	ldr	r2, [r3, #572]	@ 0x23c
80021d64:	e59f3164 	ldr	r3, [pc, #356]	@ 80021ed0 <consoleintr+0x1d4>
80021d68:	e5933238 	ldr	r3, [r3, #568]	@ 0x238
80021d6c:	e1520003 	cmp	r2, r3
80021d70:	0a000048 	beq	80021e98 <consoleintr+0x19c>
80021d74:	e59f3154 	ldr	r3, [pc, #340]	@ 80021ed0 <consoleintr+0x1d4>
80021d78:	e593323c 	ldr	r3, [r3, #572]	@ 0x23c
80021d7c:	e2433001 	sub	r3, r3, #1
80021d80:	e1a03b83 	lsl	r3, r3, #23
80021d84:	e1a03ba3 	lsr	r3, r3, #23
80021d88:	e59f2140 	ldr	r2, [pc, #320]	@ 80021ed0 <consoleintr+0x1d4>
80021d8c:	e0823003 	add	r3, r2, r3
80021d90:	e5d33034 	ldrb	r3, [r3, #52]	@ 0x34
80021d94:	e353000a 	cmp	r3, #10
80021d98:	1affffe7 	bne	80021d3c <consoleintr+0x40>
80021d9c:	ea00003d 	b	80021e98 <consoleintr+0x19c>
80021da0:	e51b3008 	ldr	r3, [fp, #-8]
80021da4:	e3530000 	cmp	r3, #0
80021da8:	0a00003c 	beq	80021ea0 <consoleintr+0x1a4>
80021dac:	e59f311c 	ldr	r3, [pc, #284]	@ 80021ed0 <consoleintr+0x1d4>
80021db0:	e593223c 	ldr	r2, [r3, #572]	@ 0x23c
80021db4:	e59f3114 	ldr	r3, [pc, #276]	@ 80021ed0 <consoleintr+0x1d4>
80021db8:	e5933234 	ldr	r3, [r3, #564]	@ 0x234
80021dbc:	e0423003 	sub	r3, r2, r3
80021dc0:	e3530c02 	cmp	r3, #512	@ 0x200
80021dc4:	2a000035 	bcs	80021ea0 <consoleintr+0x1a4>
80021dc8:	e51b3008 	ldr	r3, [fp, #-8]
80021dcc:	e353000d 	cmp	r3, #13
80021dd0:	0a000001 	beq	80021ddc <consoleintr+0xe0>
80021dd4:	e51b3008 	ldr	r3, [fp, #-8]
80021dd8:	ea000000 	b	80021de0 <consoleintr+0xe4>
80021ddc:	e3a0300a 	mov	r3, #10
80021de0:	e50b3008 	str	r3, [fp, #-8]
80021de4:	e59f30e4 	ldr	r3, [pc, #228]	@ 80021ed0 <consoleintr+0x1d4>
80021de8:	e593323c 	ldr	r3, [r3, #572]	@ 0x23c
80021dec:	e2832001 	add	r2, r3, #1
80021df0:	e59f10d8 	ldr	r1, [pc, #216]	@ 80021ed0 <consoleintr+0x1d4>
80021df4:	e581223c 	str	r2, [r1, #572]	@ 0x23c
80021df8:	e1a03b83 	lsl	r3, r3, #23
80021dfc:	e1a03ba3 	lsr	r3, r3, #23
80021e00:	e51b2008 	ldr	r2, [fp, #-8]
80021e04:	e6ef1072 	uxtb	r1, r2
80021e08:	e59f20c0 	ldr	r2, [pc, #192]	@ 80021ed0 <consoleintr+0x1d4>
80021e0c:	e0823003 	add	r3, r2, r3
80021e10:	e1a02001 	mov	r2, r1
80021e14:	e5c32034 	strb	r2, [r3, #52]	@ 0x34
80021e18:	e51b3008 	ldr	r3, [fp, #-8]
80021e1c:	e3530009 	cmp	r3, #9
80021e20:	0a000002 	beq	80021e30 <consoleintr+0x134>
80021e24:	e3a01000 	mov	r1, #0
80021e28:	e51b0008 	ldr	r0, [fp, #-8]
80021e2c:	ebffff4f 	bl	80021b70 <consputc>
80021e30:	e51b3008 	ldr	r3, [fp, #-8]
80021e34:	e353000a 	cmp	r3, #10
80021e38:	0a00000f 	beq	80021e7c <consoleintr+0x180>
80021e3c:	e51b3008 	ldr	r3, [fp, #-8]
80021e40:	e3530009 	cmp	r3, #9
80021e44:	0a00000c 	beq	80021e7c <consoleintr+0x180>
80021e48:	e51b3008 	ldr	r3, [fp, #-8]
80021e4c:	e353007f 	cmp	r3, #127	@ 0x7f
80021e50:	0a000009 	beq	80021e7c <consoleintr+0x180>
80021e54:	e51b3008 	ldr	r3, [fp, #-8]
80021e58:	e3530004 	cmp	r3, #4
80021e5c:	0a000006 	beq	80021e7c <consoleintr+0x180>
80021e60:	e59f3068 	ldr	r3, [pc, #104]	@ 80021ed0 <consoleintr+0x1d4>
80021e64:	e593223c 	ldr	r2, [r3, #572]	@ 0x23c
80021e68:	e59f3060 	ldr	r3, [pc, #96]	@ 80021ed0 <consoleintr+0x1d4>
80021e6c:	e5933234 	ldr	r3, [r3, #564]	@ 0x234
80021e70:	e2833c02 	add	r3, r3, #512	@ 0x200
80021e74:	e1520003 	cmp	r2, r3
80021e78:	1a000008 	bne	80021ea0 <consoleintr+0x1a4>
80021e7c:	e59f304c 	ldr	r3, [pc, #76]	@ 80021ed0 <consoleintr+0x1d4>
80021e80:	e593323c 	ldr	r3, [r3, #572]	@ 0x23c
80021e84:	e59f2044 	ldr	r2, [pc, #68]	@ 80021ed0 <consoleintr+0x1d4>
80021e88:	e5823238 	str	r3, [r2, #568]	@ 0x238
80021e8c:	e59f0040 	ldr	r0, [pc, #64]	@ 80021ed4 <consoleintr+0x1d8>
80021e90:	eb000f4d 	bl	80025bcc <wakeup>
80021e94:	ea000001 	b	80021ea0 <consoleintr+0x1a4>
80021e98:	e1a00000 	nop			@ (mov r0, r0)
80021e9c:	ea000000 	b	80021ea4 <consoleintr+0x1a8>
80021ea0:	e1a00000 	nop			@ (mov r0, r0)
80021ea4:	e51b3010 	ldr	r3, [fp, #-16]
80021ea8:	e12fff33 	blx	r3
80021eac:	e50b0008 	str	r0, [fp, #-8]
80021eb0:	e51b3008 	ldr	r3, [fp, #-8]
80021eb4:	e3530000 	cmp	r3, #0
80021eb8:	aaffff96 	bge	80021d18 <consoleintr+0x1c>
80021ebc:	e59f000c 	ldr	r0, [pc, #12]	@ 80021ed0 <consoleintr+0x1d4>
80021ec0:	eb001023 	bl	80025f54 <release>
80021ec4:	e1a00000 	nop			@ (mov r0, r0)
80021ec8:	e24bd004 	sub	sp, fp, #4
80021ecc:	e8bd8800 	pop	{fp, pc}
80021ed0:	800ab8cc 	.word	0x800ab8cc
80021ed4:	800abb00 	.word	0x800abb00

80021ed8 <consoleread>:
80021ed8:	e92d4800 	push	{fp, lr}
80021edc:	e28db004 	add	fp, sp, #4
80021ee0:	e24dd018 	sub	sp, sp, #24
80021ee4:	e50b0010 	str	r0, [fp, #-16]
80021ee8:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
80021eec:	e50b2018 	str	r2, [fp, #-24]	@ 0xffffffe8
80021ef0:	e51b0010 	ldr	r0, [fp, #-16]
80021ef4:	eb000535 	bl	800233d0 <iunlock>
80021ef8:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80021efc:	e50b3008 	str	r3, [fp, #-8]
80021f00:	e59f0128 	ldr	r0, [pc, #296]	@ 80022030 <consoleread+0x158>
80021f04:	eb001007 	bl	80025f28 <acquire>
80021f08:	ea000037 	b	80021fec <consoleread+0x114>
80021f0c:	e59f3120 	ldr	r3, [pc, #288]	@ 80022034 <consoleread+0x15c>
80021f10:	e5933000 	ldr	r3, [r3]
80021f14:	e5933024 	ldr	r3, [r3, #36]	@ 0x24
80021f18:	e3530000 	cmp	r3, #0
80021f1c:	0a000005 	beq	80021f38 <consoleread+0x60>
80021f20:	e59f0108 	ldr	r0, [pc, #264]	@ 80022030 <consoleread+0x158>
80021f24:	eb00100a 	bl	80025f54 <release>
80021f28:	e51b0010 	ldr	r0, [fp, #-16]
80021f2c:	eb0004c3 	bl	80023240 <ilock>
80021f30:	e3e03000 	mvn	r3, #0
80021f34:	ea00003a 	b	80022024 <consoleread+0x14c>
80021f38:	e59f10f0 	ldr	r1, [pc, #240]	@ 80022030 <consoleread+0x158>
80021f3c:	e59f00f4 	ldr	r0, [pc, #244]	@ 80022038 <consoleread+0x160>
80021f40:	eb000e8b 	bl	80025974 <sleep>
80021f44:	e59f30e4 	ldr	r3, [pc, #228]	@ 80022030 <consoleread+0x158>
80021f48:	e5932234 	ldr	r2, [r3, #564]	@ 0x234
80021f4c:	e59f30dc 	ldr	r3, [pc, #220]	@ 80022030 <consoleread+0x158>
80021f50:	e5933238 	ldr	r3, [r3, #568]	@ 0x238
80021f54:	e1520003 	cmp	r2, r3
80021f58:	0affffeb 	beq	80021f0c <consoleread+0x34>
80021f5c:	e59f30cc 	ldr	r3, [pc, #204]	@ 80022030 <consoleread+0x158>
80021f60:	e5933234 	ldr	r3, [r3, #564]	@ 0x234
80021f64:	e2832001 	add	r2, r3, #1
80021f68:	e59f10c0 	ldr	r1, [pc, #192]	@ 80022030 <consoleread+0x158>
80021f6c:	e5812234 	str	r2, [r1, #564]	@ 0x234
80021f70:	e1a03b83 	lsl	r3, r3, #23
80021f74:	e1a03ba3 	lsr	r3, r3, #23
80021f78:	e59f20b0 	ldr	r2, [pc, #176]	@ 80022030 <consoleread+0x158>
80021f7c:	e0823003 	add	r3, r2, r3
80021f80:	e5d33034 	ldrb	r3, [r3, #52]	@ 0x34
80021f84:	e50b300c 	str	r3, [fp, #-12]
80021f88:	e51b300c 	ldr	r3, [fp, #-12]
80021f8c:	e3530004 	cmp	r3, #4
80021f90:	1a000009 	bne	80021fbc <consoleread+0xe4>
80021f94:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80021f98:	e51b2008 	ldr	r2, [fp, #-8]
80021f9c:	e1520003 	cmp	r2, r3
80021fa0:	9a000015 	bls	80021ffc <consoleread+0x124>
80021fa4:	e59f3084 	ldr	r3, [pc, #132]	@ 80022030 <consoleread+0x158>
80021fa8:	e5933234 	ldr	r3, [r3, #564]	@ 0x234
80021fac:	e2433001 	sub	r3, r3, #1
80021fb0:	e59f2078 	ldr	r2, [pc, #120]	@ 80022030 <consoleread+0x158>
80021fb4:	e5823234 	str	r3, [r2, #564]	@ 0x234
80021fb8:	ea00000f 	b	80021ffc <consoleread+0x124>
80021fbc:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
80021fc0:	e2832001 	add	r2, r3, #1
80021fc4:	e50b2014 	str	r2, [fp, #-20]	@ 0xffffffec
80021fc8:	e51b200c 	ldr	r2, [fp, #-12]
80021fcc:	e6ef2072 	uxtb	r2, r2
80021fd0:	e5c32000 	strb	r2, [r3]
80021fd4:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80021fd8:	e2433001 	sub	r3, r3, #1
80021fdc:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
80021fe0:	e51b300c 	ldr	r3, [fp, #-12]
80021fe4:	e353000a 	cmp	r3, #10
80021fe8:	0a000005 	beq	80022004 <consoleread+0x12c>
80021fec:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80021ff0:	e3530000 	cmp	r3, #0
80021ff4:	caffffd2 	bgt	80021f44 <consoleread+0x6c>
80021ff8:	ea000002 	b	80022008 <consoleread+0x130>
80021ffc:	e1a00000 	nop			@ (mov r0, r0)
80022000:	ea000000 	b	80022008 <consoleread+0x130>
80022004:	e1a00000 	nop			@ (mov r0, r0)
80022008:	e59f0020 	ldr	r0, [pc, #32]	@ 80022030 <consoleread+0x158>
8002200c:	eb000fd0 	bl	80025f54 <release>
80022010:	e51b0010 	ldr	r0, [fp, #-16]
80022014:	eb000489 	bl	80023240 <ilock>
80022018:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
8002201c:	e51b2008 	ldr	r2, [fp, #-8]
80022020:	e0423003 	sub	r3, r2, r3
80022024:	e1a00003 	mov	r0, r3
80022028:	e24bd004 	sub	sp, fp, #4
8002202c:	e8bd8800 	pop	{fp, pc}
80022030:	800ab8cc 	.word	0x800ab8cc
80022034:	800af95c 	.word	0x800af95c
80022038:	800abb00 	.word	0x800abb00

8002203c <consolewrite>:
8002203c:	e92d4800 	push	{fp, lr}
80022040:	e28db004 	add	fp, sp, #4
80022044:	e24dd018 	sub	sp, sp, #24
80022048:	e50b0010 	str	r0, [fp, #-16]
8002204c:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
80022050:	e50b2018 	str	r2, [fp, #-24]	@ 0xffffffe8
80022054:	e51b0010 	ldr	r0, [fp, #-16]
80022058:	eb0004dc 	bl	800233d0 <iunlock>
8002205c:	e59f0064 	ldr	r0, [pc, #100]	@ 800220c8 <consolewrite+0x8c>
80022060:	eb000fb0 	bl	80025f28 <acquire>
80022064:	e3a03000 	mov	r3, #0
80022068:	e50b3008 	str	r3, [fp, #-8]
8002206c:	ea000009 	b	80022098 <consolewrite+0x5c>
80022070:	e51b3008 	ldr	r3, [fp, #-8]
80022074:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
80022078:	e0823003 	add	r3, r2, r3
8002207c:	e5d33000 	ldrb	r3, [r3]
80022080:	e3a01000 	mov	r1, #0
80022084:	e1a00003 	mov	r0, r3
80022088:	ebfffeb8 	bl	80021b70 <consputc>
8002208c:	e51b3008 	ldr	r3, [fp, #-8]
80022090:	e2833001 	add	r3, r3, #1
80022094:	e50b3008 	str	r3, [fp, #-8]
80022098:	e51b2008 	ldr	r2, [fp, #-8]
8002209c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
800220a0:	e1520003 	cmp	r2, r3
800220a4:	bafffff1 	blt	80022070 <consolewrite+0x34>
800220a8:	e59f0018 	ldr	r0, [pc, #24]	@ 800220c8 <consolewrite+0x8c>
800220ac:	eb000fa8 	bl	80025f54 <release>
800220b0:	e51b0010 	ldr	r0, [fp, #-16]
800220b4:	eb000461 	bl	80023240 <ilock>
800220b8:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
800220bc:	e1a00003 	mov	r0, r3
800220c0:	e24bd004 	sub	sp, fp, #4
800220c4:	e8bd8800 	pop	{fp, pc}
800220c8:	800ab894 	.word	0x800ab894

800220cc <consoleinit>:
800220cc:	e92d4800 	push	{fp, lr}
800220d0:	e28db004 	add	fp, sp, #4
800220d4:	e59f103c 	ldr	r1, [pc, #60]	@ 80022118 <consoleinit+0x4c>
800220d8:	e59f003c 	ldr	r0, [pc, #60]	@ 8002211c <consoleinit+0x50>
800220dc:	eb000f7f 	bl	80025ee0 <initlock>
800220e0:	e59f1038 	ldr	r1, [pc, #56]	@ 80022120 <consoleinit+0x54>
800220e4:	e59f0038 	ldr	r0, [pc, #56]	@ 80022124 <consoleinit+0x58>
800220e8:	eb000f7c 	bl	80025ee0 <initlock>
800220ec:	e59f3034 	ldr	r3, [pc, #52]	@ 80022128 <consoleinit+0x5c>
800220f0:	e59f2034 	ldr	r2, [pc, #52]	@ 8002212c <consoleinit+0x60>
800220f4:	e583200c 	str	r2, [r3, #12]
800220f8:	e59f3028 	ldr	r3, [pc, #40]	@ 80022128 <consoleinit+0x5c>
800220fc:	e59f202c 	ldr	r2, [pc, #44]	@ 80022130 <consoleinit+0x64>
80022100:	e5832008 	str	r2, [r3, #8]
80022104:	e59f3010 	ldr	r3, [pc, #16]	@ 8002211c <consoleinit+0x50>
80022108:	e3a02001 	mov	r2, #1
8002210c:	e5832034 	str	r2, [r3, #52]	@ 0x34
80022110:	e1a00000 	nop			@ (mov r0, r0)
80022114:	e8bd8800 	pop	{fp, pc}
80022118:	800292d4 	.word	0x800292d4
8002211c:	800ab894 	.word	0x800ab894
80022120:	800292dc 	.word	0x800292dc
80022124:	800ab8cc 	.word	0x800ab8cc
80022128:	800abd10 	.word	0x800abd10
8002212c:	8002203c 	.word	0x8002203c
80022130:	80021ed8 	.word	0x80021ed8

80022134 <exec>:
80022134:	e92d4810 	push	{r4, fp, lr}
80022138:	e28db008 	add	fp, sp, #8
8002213c:	e24ddf49 	sub	sp, sp, #292	@ 0x124
80022140:	e50b0120 	str	r0, [fp, #-288]	@ 0xfffffee0
80022144:	e50b1124 	str	r1, [fp, #-292]	@ 0xfffffedc
80022148:	e51b0120 	ldr	r0, [fp, #-288]	@ 0xfffffee0
8002214c:	eb00080e 	bl	8002418c <namei>
80022150:	e50b0010 	str	r0, [fp, #-16]
80022154:	e51b3010 	ldr	r3, [fp, #-16]
80022158:	e3530000 	cmp	r3, #0
8002215c:	1a000001 	bne	80022168 <exec+0x34>
80022160:	e3e03000 	mvn	r3, #0
80022164:	ea000120 	b	800225ec <exec+0x4b8>
80022168:	e51b0010 	ldr	r0, [fp, #-16]
8002216c:	eb000433 	bl	80023240 <ilock>
80022170:	e24b1068 	sub	r1, fp, #104	@ 0x68
80022174:	e3a03034 	mov	r3, #52	@ 0x34
80022178:	e3a02000 	mov	r2, #0
8002217c:	e51b0010 	ldr	r0, [fp, #-16]
80022180:	eb0005da 	bl	800238f0 <readi>
80022184:	e1a03000 	mov	r3, r0
80022188:	e3530033 	cmp	r3, #51	@ 0x33
8002218c:	9a0000f6 	bls	8002256c <exec+0x438>
80022190:	e51b3068 	ldr	r3, [fp, #-104]	@ 0xffffff98
80022194:	e59f245c 	ldr	r2, [pc, #1116]	@ 800225f8 <exec+0x4c4>
80022198:	e1530002 	cmp	r3, r2
8002219c:	1a0000f4 	bne	80022574 <exec+0x440>
800221a0:	e3a03000 	mov	r3, #0
800221a4:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
800221a8:	eb001723 	bl	80027e3c <kpt_alloc>
800221ac:	e50b0014 	str	r0, [fp, #-20]	@ 0xffffffec
800221b0:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
800221b4:	e3530000 	cmp	r3, #0
800221b8:	0a0000ef 	beq	8002257c <exec+0x448>
800221bc:	e3a03000 	mov	r3, #0
800221c0:	e50b302c 	str	r3, [fp, #-44]	@ 0xffffffd4
800221c4:	e3a03000 	mov	r3, #0
800221c8:	e50b3020 	str	r3, [fp, #-32]	@ 0xffffffe0
800221cc:	e51b304c 	ldr	r3, [fp, #-76]	@ 0xffffffb4
800221d0:	e50b3024 	str	r3, [fp, #-36]	@ 0xffffffdc
800221d4:	ea00002e 	b	80022294 <exec+0x160>
800221d8:	e51b2024 	ldr	r2, [fp, #-36]	@ 0xffffffdc
800221dc:	e24b1088 	sub	r1, fp, #136	@ 0x88
800221e0:	e3a03020 	mov	r3, #32
800221e4:	e51b0010 	ldr	r0, [fp, #-16]
800221e8:	eb0005c0 	bl	800238f0 <readi>
800221ec:	e1a03000 	mov	r3, r0
800221f0:	e3530020 	cmp	r3, #32
800221f4:	1a0000e2 	bne	80022584 <exec+0x450>
800221f8:	e51b3088 	ldr	r3, [fp, #-136]	@ 0xffffff78
800221fc:	e3530001 	cmp	r3, #1
80022200:	1a00001c 	bne	80022278 <exec+0x144>
80022204:	e51b2074 	ldr	r2, [fp, #-116]	@ 0xffffff8c
80022208:	e51b3078 	ldr	r3, [fp, #-120]	@ 0xffffff88
8002220c:	e1520003 	cmp	r2, r3
80022210:	3a0000dd 	bcc	8002258c <exec+0x458>
80022214:	e51b2080 	ldr	r2, [fp, #-128]	@ 0xffffff80
80022218:	e51b3074 	ldr	r3, [fp, #-116]	@ 0xffffff8c
8002221c:	e0823003 	add	r3, r2, r3
80022220:	e1a02003 	mov	r2, r3
80022224:	e51b102c 	ldr	r1, [fp, #-44]	@ 0xffffffd4
80022228:	e51b0014 	ldr	r0, [fp, #-20]	@ 0xffffffec
8002222c:	eb00182e 	bl	800282ec <allocuvm>
80022230:	e1a03000 	mov	r3, r0
80022234:	e50b302c 	str	r3, [fp, #-44]	@ 0xffffffd4
80022238:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
8002223c:	e3530000 	cmp	r3, #0
80022240:	0a0000d3 	beq	80022594 <exec+0x460>
80022244:	e51b3080 	ldr	r3, [fp, #-128]	@ 0xffffff80
80022248:	e1a01003 	mov	r1, r3
8002224c:	e51b2084 	ldr	r2, [fp, #-132]	@ 0xffffff7c
80022250:	e51b3078 	ldr	r3, [fp, #-120]	@ 0xffffff88
80022254:	e58d3000 	str	r3, [sp]
80022258:	e1a03002 	mov	r3, r2
8002225c:	e51b2010 	ldr	r2, [fp, #-16]
80022260:	e51b0014 	ldr	r0, [fp, #-20]	@ 0xffffffec
80022264:	eb0017d4 	bl	800281bc <loaduvm>
80022268:	e1a03000 	mov	r3, r0
8002226c:	e3530000 	cmp	r3, #0
80022270:	ba0000c9 	blt	8002259c <exec+0x468>
80022274:	ea000000 	b	8002227c <exec+0x148>
80022278:	e1a00000 	nop			@ (mov r0, r0)
8002227c:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
80022280:	e2833001 	add	r3, r3, #1
80022284:	e50b3020 	str	r3, [fp, #-32]	@ 0xffffffe0
80022288:	e51b3024 	ldr	r3, [fp, #-36]	@ 0xffffffdc
8002228c:	e2833020 	add	r3, r3, #32
80022290:	e50b3024 	str	r3, [fp, #-36]	@ 0xffffffdc
80022294:	e15b33bc 	ldrh	r3, [fp, #-60]	@ 0xffffffc4
80022298:	e1a02003 	mov	r2, r3
8002229c:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
800222a0:	e1530002 	cmp	r3, r2
800222a4:	baffffcb 	blt	800221d8 <exec+0xa4>
800222a8:	e51b0010 	ldr	r0, [fp, #-16]
800222ac:	eb0004a4 	bl	80023544 <iunlockput>
800222b0:	e3a03000 	mov	r3, #0
800222b4:	e50b3010 	str	r3, [fp, #-16]
800222b8:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
800222bc:	e2833eff 	add	r3, r3, #4080	@ 0xff0
800222c0:	e283300f 	add	r3, r3, #15
800222c4:	e3c33eff 	bic	r3, r3, #4080	@ 0xff0
800222c8:	e3c3300f 	bic	r3, r3, #15
800222cc:	e50b302c 	str	r3, [fp, #-44]	@ 0xffffffd4
800222d0:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
800222d4:	e2833a02 	add	r3, r3, #8192	@ 0x2000
800222d8:	e1a02003 	mov	r2, r3
800222dc:	e51b102c 	ldr	r1, [fp, #-44]	@ 0xffffffd4
800222e0:	e51b0014 	ldr	r0, [fp, #-20]	@ 0xffffffec
800222e4:	eb001800 	bl	800282ec <allocuvm>
800222e8:	e1a03000 	mov	r3, r0
800222ec:	e50b302c 	str	r3, [fp, #-44]	@ 0xffffffd4
800222f0:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
800222f4:	e3530000 	cmp	r3, #0
800222f8:	0a0000a9 	beq	800225a4 <exec+0x470>
800222fc:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
80022300:	e2433a02 	sub	r3, r3, #8192	@ 0x2000
80022304:	e1a01003 	mov	r1, r3
80022308:	e51b0014 	ldr	r0, [fp, #-20]	@ 0xffffffec
8002230c:	eb0018ab 	bl	800285c0 <clearpteu>
80022310:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
80022314:	e50b3030 	str	r3, [fp, #-48]	@ 0xffffffd0
80022318:	e3a03000 	mov	r3, #0
8002231c:	e50b3028 	str	r3, [fp, #-40]	@ 0xffffffd8
80022320:	ea00002e 	b	800223e0 <exec+0x2ac>
80022324:	e51b3028 	ldr	r3, [fp, #-40]	@ 0xffffffd8
80022328:	e353001f 	cmp	r3, #31
8002232c:	8a00009e 	bhi	800225ac <exec+0x478>
80022330:	e51b3028 	ldr	r3, [fp, #-40]	@ 0xffffffd8
80022334:	e1a03103 	lsl	r3, r3, #2
80022338:	e51b2124 	ldr	r2, [fp, #-292]	@ 0xfffffedc
8002233c:	e0823003 	add	r3, r2, r3
80022340:	e5933000 	ldr	r3, [r3]
80022344:	e1a00003 	mov	r0, r3
80022348:	ebfff867 	bl	800204ec <strlen>
8002234c:	e1a03000 	mov	r3, r0
80022350:	e1a02003 	mov	r2, r3
80022354:	e51b3030 	ldr	r3, [fp, #-48]	@ 0xffffffd0
80022358:	e0433002 	sub	r3, r3, r2
8002235c:	e2433001 	sub	r3, r3, #1
80022360:	e3c33003 	bic	r3, r3, #3
80022364:	e50b3030 	str	r3, [fp, #-48]	@ 0xffffffd0
80022368:	e51b3028 	ldr	r3, [fp, #-40]	@ 0xffffffd8
8002236c:	e1a03103 	lsl	r3, r3, #2
80022370:	e51b2124 	ldr	r2, [fp, #-292]	@ 0xfffffedc
80022374:	e0823003 	add	r3, r2, r3
80022378:	e5934000 	ldr	r4, [r3]
8002237c:	e51b3028 	ldr	r3, [fp, #-40]	@ 0xffffffd8
80022380:	e1a03103 	lsl	r3, r3, #2
80022384:	e51b2124 	ldr	r2, [fp, #-292]	@ 0xfffffedc
80022388:	e0823003 	add	r3, r2, r3
8002238c:	e5933000 	ldr	r3, [r3]
80022390:	e1a00003 	mov	r0, r3
80022394:	ebfff854 	bl	800204ec <strlen>
80022398:	e1a03000 	mov	r3, r0
8002239c:	e2833001 	add	r3, r3, #1
800223a0:	e1a02004 	mov	r2, r4
800223a4:	e51b1030 	ldr	r1, [fp, #-48]	@ 0xffffffd0
800223a8:	e51b0014 	ldr	r0, [fp, #-20]	@ 0xffffffec
800223ac:	eb001918 	bl	80028814 <copyout>
800223b0:	e1a03000 	mov	r3, r0
800223b4:	e3530000 	cmp	r3, #0
800223b8:	ba00007d 	blt	800225b4 <exec+0x480>
800223bc:	e51b3028 	ldr	r3, [fp, #-40]	@ 0xffffffd8
800223c0:	e1a03103 	lsl	r3, r3, #2
800223c4:	e243300c 	sub	r3, r3, #12
800223c8:	e083300b 	add	r3, r3, fp
800223cc:	e51b2030 	ldr	r2, [fp, #-48]	@ 0xffffffd0
800223d0:	e503210c 	str	r2, [r3, #-268]	@ 0xfffffef4
800223d4:	e51b3028 	ldr	r3, [fp, #-40]	@ 0xffffffd8
800223d8:	e2833001 	add	r3, r3, #1
800223dc:	e50b3028 	str	r3, [fp, #-40]	@ 0xffffffd8
800223e0:	e51b3028 	ldr	r3, [fp, #-40]	@ 0xffffffd8
800223e4:	e1a03103 	lsl	r3, r3, #2
800223e8:	e51b2124 	ldr	r2, [fp, #-292]	@ 0xfffffedc
800223ec:	e0823003 	add	r3, r2, r3
800223f0:	e5933000 	ldr	r3, [r3]
800223f4:	e3530000 	cmp	r3, #0
800223f8:	1affffc9 	bne	80022324 <exec+0x1f0>
800223fc:	e51b3028 	ldr	r3, [fp, #-40]	@ 0xffffffd8
80022400:	e1a03103 	lsl	r3, r3, #2
80022404:	e243300c 	sub	r3, r3, #12
80022408:	e083300b 	add	r3, r3, fp
8002240c:	e3a02000 	mov	r2, #0
80022410:	e503210c 	str	r2, [r3, #-268]	@ 0xfffffef4
80022414:	e59f31e0 	ldr	r3, [pc, #480]	@ 800225fc <exec+0x4c8>
80022418:	e5933000 	ldr	r3, [r3]
8002241c:	e5933018 	ldr	r3, [r3, #24]
80022420:	e51b2028 	ldr	r2, [fp, #-40]	@ 0xffffffd8
80022424:	e5832010 	str	r2, [r3, #16]
80022428:	e51b3028 	ldr	r3, [fp, #-40]	@ 0xffffffd8
8002242c:	e2833001 	add	r3, r3, #1
80022430:	e1a02103 	lsl	r2, r3, #2
80022434:	e59f31c0 	ldr	r3, [pc, #448]	@ 800225fc <exec+0x4c8>
80022438:	e5933000 	ldr	r3, [r3]
8002243c:	e5933018 	ldr	r3, [r3, #24]
80022440:	e51b1030 	ldr	r1, [fp, #-48]	@ 0xffffffd0
80022444:	e0412002 	sub	r2, r1, r2
80022448:	e5832014 	str	r2, [r3, #20]
8002244c:	e51b3028 	ldr	r3, [fp, #-40]	@ 0xffffffd8
80022450:	e2833001 	add	r3, r3, #1
80022454:	e1a03103 	lsl	r3, r3, #2
80022458:	e51b2030 	ldr	r2, [fp, #-48]	@ 0xffffffd0
8002245c:	e0423003 	sub	r3, r2, r3
80022460:	e50b3030 	str	r3, [fp, #-48]	@ 0xffffffd0
80022464:	e51b3028 	ldr	r3, [fp, #-40]	@ 0xffffffd8
80022468:	e2833001 	add	r3, r3, #1
8002246c:	e1a03103 	lsl	r3, r3, #2
80022470:	e24b2f46 	sub	r2, fp, #280	@ 0x118
80022474:	e51b1030 	ldr	r1, [fp, #-48]	@ 0xffffffd0
80022478:	e51b0014 	ldr	r0, [fp, #-20]	@ 0xffffffec
8002247c:	eb0018e4 	bl	80028814 <copyout>
80022480:	e1a03000 	mov	r3, r0
80022484:	e3530000 	cmp	r3, #0
80022488:	ba00004b 	blt	800225bc <exec+0x488>
8002248c:	e51b3120 	ldr	r3, [fp, #-288]	@ 0xfffffee0
80022490:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
80022494:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80022498:	e50b301c 	str	r3, [fp, #-28]	@ 0xffffffe4
8002249c:	ea000009 	b	800224c8 <exec+0x394>
800224a0:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
800224a4:	e5d33000 	ldrb	r3, [r3]
800224a8:	e353002f 	cmp	r3, #47	@ 0x2f
800224ac:	1a000002 	bne	800224bc <exec+0x388>
800224b0:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
800224b4:	e2833001 	add	r3, r3, #1
800224b8:	e50b301c 	str	r3, [fp, #-28]	@ 0xffffffe4
800224bc:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
800224c0:	e2833001 	add	r3, r3, #1
800224c4:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
800224c8:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
800224cc:	e5d33000 	ldrb	r3, [r3]
800224d0:	e3530000 	cmp	r3, #0
800224d4:	1afffff1 	bne	800224a0 <exec+0x36c>
800224d8:	e59f311c 	ldr	r3, [pc, #284]	@ 800225fc <exec+0x4c8>
800224dc:	e5933000 	ldr	r3, [r3]
800224e0:	e283306c 	add	r3, r3, #108	@ 0x6c
800224e4:	e3a02010 	mov	r2, #16
800224e8:	e51b101c 	ldr	r1, [fp, #-28]	@ 0xffffffe4
800224ec:	e1a00003 	mov	r0, r3
800224f0:	ebfff7d6 	bl	80020450 <safestrcpy>
800224f4:	e59f3100 	ldr	r3, [pc, #256]	@ 800225fc <exec+0x4c8>
800224f8:	e5933000 	ldr	r3, [r3]
800224fc:	e5933004 	ldr	r3, [r3, #4]
80022500:	e50b3034 	str	r3, [fp, #-52]	@ 0xffffffcc
80022504:	e59f30f0 	ldr	r3, [pc, #240]	@ 800225fc <exec+0x4c8>
80022508:	e5933000 	ldr	r3, [r3]
8002250c:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
80022510:	e5832004 	str	r2, [r3, #4]
80022514:	e59f30e0 	ldr	r3, [pc, #224]	@ 800225fc <exec+0x4c8>
80022518:	e5933000 	ldr	r3, [r3]
8002251c:	e51b202c 	ldr	r2, [fp, #-44]	@ 0xffffffd4
80022520:	e5832000 	str	r2, [r3]
80022524:	e59f30d0 	ldr	r3, [pc, #208]	@ 800225fc <exec+0x4c8>
80022528:	e5933000 	ldr	r3, [r3]
8002252c:	e5933018 	ldr	r3, [r3, #24]
80022530:	e51b2050 	ldr	r2, [fp, #-80]	@ 0xffffffb0
80022534:	e5832044 	str	r2, [r3, #68]	@ 0x44
80022538:	e59f30bc 	ldr	r3, [pc, #188]	@ 800225fc <exec+0x4c8>
8002253c:	e5933000 	ldr	r3, [r3]
80022540:	e5933018 	ldr	r3, [r3, #24]
80022544:	e51b2030 	ldr	r2, [fp, #-48]	@ 0xffffffd0
80022548:	e5832000 	str	r2, [r3]
8002254c:	e59f30a8 	ldr	r3, [pc, #168]	@ 800225fc <exec+0x4c8>
80022550:	e5933000 	ldr	r3, [r3]
80022554:	e1a00003 	mov	r0, r3
80022558:	eb0016de 	bl	800280d8 <switchuvm>
8002255c:	e51b0034 	ldr	r0, [fp, #-52]	@ 0xffffffcc
80022560:	eb0017e6 	bl	80028500 <freevm>
80022564:	e3a03000 	mov	r3, #0
80022568:	ea00001f 	b	800225ec <exec+0x4b8>
8002256c:	e1a00000 	nop			@ (mov r0, r0)
80022570:	ea000012 	b	800225c0 <exec+0x48c>
80022574:	e1a00000 	nop			@ (mov r0, r0)
80022578:	ea000010 	b	800225c0 <exec+0x48c>
8002257c:	e1a00000 	nop			@ (mov r0, r0)
80022580:	ea00000e 	b	800225c0 <exec+0x48c>
80022584:	e1a00000 	nop			@ (mov r0, r0)
80022588:	ea00000c 	b	800225c0 <exec+0x48c>
8002258c:	e1a00000 	nop			@ (mov r0, r0)
80022590:	ea00000a 	b	800225c0 <exec+0x48c>
80022594:	e1a00000 	nop			@ (mov r0, r0)
80022598:	ea000008 	b	800225c0 <exec+0x48c>
8002259c:	e1a00000 	nop			@ (mov r0, r0)
800225a0:	ea000006 	b	800225c0 <exec+0x48c>
800225a4:	e1a00000 	nop			@ (mov r0, r0)
800225a8:	ea000004 	b	800225c0 <exec+0x48c>
800225ac:	e1a00000 	nop			@ (mov r0, r0)
800225b0:	ea000002 	b	800225c0 <exec+0x48c>
800225b4:	e1a00000 	nop			@ (mov r0, r0)
800225b8:	ea000000 	b	800225c0 <exec+0x48c>
800225bc:	e1a00000 	nop			@ (mov r0, r0)
800225c0:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
800225c4:	e3530000 	cmp	r3, #0
800225c8:	0a000001 	beq	800225d4 <exec+0x4a0>
800225cc:	e51b0014 	ldr	r0, [fp, #-20]	@ 0xffffffec
800225d0:	eb0017ca 	bl	80028500 <freevm>
800225d4:	e51b3010 	ldr	r3, [fp, #-16]
800225d8:	e3530000 	cmp	r3, #0
800225dc:	0a000001 	beq	800225e8 <exec+0x4b4>
800225e0:	e51b0010 	ldr	r0, [fp, #-16]
800225e4:	eb0003d6 	bl	80023544 <iunlockput>
800225e8:	e3e03000 	mvn	r3, #0
800225ec:	e1a00003 	mov	r0, r3
800225f0:	e24bd008 	sub	sp, fp, #8
800225f4:	e8bd8810 	pop	{r4, fp, pc}
800225f8:	464c457f 	.word	0x464c457f
800225fc:	800af95c 	.word	0x800af95c

80022600 <fileinit>:
80022600:	e92d4800 	push	{fp, lr}
80022604:	e28db004 	add	fp, sp, #4
80022608:	e59f100c 	ldr	r1, [pc, #12]	@ 8002261c <fileinit+0x1c>
8002260c:	e59f000c 	ldr	r0, [pc, #12]	@ 80022620 <fileinit+0x20>
80022610:	eb000e32 	bl	80025ee0 <initlock>
80022614:	e1a00000 	nop			@ (mov r0, r0)
80022618:	e8bd8800 	pop	{fp, pc}
8002261c:	800292e4 	.word	0x800292e4
80022620:	800abd60 	.word	0x800abd60

80022624 <filealloc>:
80022624:	e92d4800 	push	{fp, lr}
80022628:	e28db004 	add	fp, sp, #4
8002262c:	e24dd008 	sub	sp, sp, #8
80022630:	e59f006c 	ldr	r0, [pc, #108]	@ 800226a4 <filealloc+0x80>
80022634:	eb000e3b 	bl	80025f28 <acquire>
80022638:	e59f3068 	ldr	r3, [pc, #104]	@ 800226a8 <filealloc+0x84>
8002263c:	e50b3008 	str	r3, [fp, #-8]
80022640:	ea00000d 	b	8002267c <filealloc+0x58>
80022644:	e51b3008 	ldr	r3, [fp, #-8]
80022648:	e5933004 	ldr	r3, [r3, #4]
8002264c:	e3530000 	cmp	r3, #0
80022650:	1a000006 	bne	80022670 <filealloc+0x4c>
80022654:	e51b3008 	ldr	r3, [fp, #-8]
80022658:	e3a02001 	mov	r2, #1
8002265c:	e5832004 	str	r2, [r3, #4]
80022660:	e59f003c 	ldr	r0, [pc, #60]	@ 800226a4 <filealloc+0x80>
80022664:	eb000e3a 	bl	80025f54 <release>
80022668:	e51b3008 	ldr	r3, [fp, #-8]
8002266c:	ea000009 	b	80022698 <filealloc+0x74>
80022670:	e51b3008 	ldr	r3, [fp, #-8]
80022674:	e2833018 	add	r3, r3, #24
80022678:	e50b3008 	str	r3, [fp, #-8]
8002267c:	e59f2028 	ldr	r2, [pc, #40]	@ 800226ac <filealloc+0x88>
80022680:	e51b3008 	ldr	r3, [fp, #-8]
80022684:	e1530002 	cmp	r3, r2
80022688:	3affffed 	bcc	80022644 <filealloc+0x20>
8002268c:	e59f0010 	ldr	r0, [pc, #16]	@ 800226a4 <filealloc+0x80>
80022690:	eb000e2f 	bl	80025f54 <release>
80022694:	e3a03000 	mov	r3, #0
80022698:	e1a00003 	mov	r0, r3
8002269c:	e24bd004 	sub	sp, fp, #4
800226a0:	e8bd8800 	pop	{fp, pc}
800226a4:	800abd60 	.word	0x800abd60
800226a8:	800abd94 	.word	0x800abd94
800226ac:	800ac6f4 	.word	0x800ac6f4

800226b0 <filedup>:
800226b0:	e92d4800 	push	{fp, lr}
800226b4:	e28db004 	add	fp, sp, #4
800226b8:	e24dd008 	sub	sp, sp, #8
800226bc:	e50b0008 	str	r0, [fp, #-8]
800226c0:	e59f0044 	ldr	r0, [pc, #68]	@ 8002270c <filedup+0x5c>
800226c4:	eb000e17 	bl	80025f28 <acquire>
800226c8:	e51b3008 	ldr	r3, [fp, #-8]
800226cc:	e5933004 	ldr	r3, [r3, #4]
800226d0:	e3530000 	cmp	r3, #0
800226d4:	ca000001 	bgt	800226e0 <filedup+0x30>
800226d8:	e59f0030 	ldr	r0, [pc, #48]	@ 80022710 <filedup+0x60>
800226dc:	ebfffd0a 	bl	80021b0c <panic>
800226e0:	e51b3008 	ldr	r3, [fp, #-8]
800226e4:	e5933004 	ldr	r3, [r3, #4]
800226e8:	e2832001 	add	r2, r3, #1
800226ec:	e51b3008 	ldr	r3, [fp, #-8]
800226f0:	e5832004 	str	r2, [r3, #4]
800226f4:	e59f0010 	ldr	r0, [pc, #16]	@ 8002270c <filedup+0x5c>
800226f8:	eb000e15 	bl	80025f54 <release>
800226fc:	e51b3008 	ldr	r3, [fp, #-8]
80022700:	e1a00003 	mov	r0, r3
80022704:	e24bd004 	sub	sp, fp, #4
80022708:	e8bd8800 	pop	{fp, pc}
8002270c:	800abd60 	.word	0x800abd60
80022710:	800292ec 	.word	0x800292ec

80022714 <fileclose>:
80022714:	e92d4800 	push	{fp, lr}
80022718:	e28db004 	add	fp, sp, #4
8002271c:	e24dd020 	sub	sp, sp, #32
80022720:	e50b0020 	str	r0, [fp, #-32]	@ 0xffffffe0
80022724:	e59f00d0 	ldr	r0, [pc, #208]	@ 800227fc <fileclose+0xe8>
80022728:	eb000dfe 	bl	80025f28 <acquire>
8002272c:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
80022730:	e5933004 	ldr	r3, [r3, #4]
80022734:	e3530000 	cmp	r3, #0
80022738:	ca000001 	bgt	80022744 <fileclose+0x30>
8002273c:	e59f00bc 	ldr	r0, [pc, #188]	@ 80022800 <fileclose+0xec>
80022740:	ebfffcf1 	bl	80021b0c <panic>
80022744:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
80022748:	e5933004 	ldr	r3, [r3, #4]
8002274c:	e2432001 	sub	r2, r3, #1
80022750:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
80022754:	e5832004 	str	r2, [r3, #4]
80022758:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
8002275c:	e5933004 	ldr	r3, [r3, #4]
80022760:	e3530000 	cmp	r3, #0
80022764:	da000002 	ble	80022774 <fileclose+0x60>
80022768:	e59f008c 	ldr	r0, [pc, #140]	@ 800227fc <fileclose+0xe8>
8002276c:	eb000df8 	bl	80025f54 <release>
80022770:	ea00001f 	b	800227f4 <fileclose+0xe0>
80022774:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
80022778:	e24bc01c 	sub	ip, fp, #28
8002277c:	e1a0e003 	mov	lr, r3
80022780:	e8be000f 	ldm	lr!, {r0, r1, r2, r3}
80022784:	e8ac000f 	stmia	ip!, {r0, r1, r2, r3}
80022788:	e89e0003 	ldm	lr, {r0, r1}
8002278c:	e88c0003 	stm	ip, {r0, r1}
80022790:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
80022794:	e3a02000 	mov	r2, #0
80022798:	e5832004 	str	r2, [r3, #4]
8002279c:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
800227a0:	e3a02000 	mov	r2, #0
800227a4:	e5c32000 	strb	r2, [r3]
800227a8:	e59f004c 	ldr	r0, [pc, #76]	@ 800227fc <fileclose+0xe8>
800227ac:	eb000de8 	bl	80025f54 <release>
800227b0:	e55b301c 	ldrb	r3, [fp, #-28]	@ 0xffffffe4
800227b4:	e3530001 	cmp	r3, #1
800227b8:	1a000005 	bne	800227d4 <fileclose+0xc0>
800227bc:	e51b3010 	ldr	r3, [fp, #-16]
800227c0:	e55b2013 	ldrb	r2, [fp, #-19]	@ 0xffffffed
800227c4:	e1a01002 	mov	r1, r2
800227c8:	e1a00003 	mov	r0, r3
800227cc:	eb0008e8 	bl	80024b74 <pipeclose>
800227d0:	ea000007 	b	800227f4 <fileclose+0xe0>
800227d4:	e55b301c 	ldrb	r3, [fp, #-28]	@ 0xffffffe4
800227d8:	e3530002 	cmp	r3, #2
800227dc:	1a000004 	bne	800227f4 <fileclose+0xe0>
800227e0:	eb000742 	bl	800244f0 <begin_trans>
800227e4:	e51b300c 	ldr	r3, [fp, #-12]
800227e8:	e1a00003 	mov	r0, r3
800227ec:	eb000319 	bl	80023458 <iput>
800227f0:	eb000752 	bl	80024540 <commit_trans>
800227f4:	e24bd004 	sub	sp, fp, #4
800227f8:	e8bd8800 	pop	{fp, pc}
800227fc:	800abd60 	.word	0x800abd60
80022800:	800292f4 	.word	0x800292f4

80022804 <filestat>:
80022804:	e92d4800 	push	{fp, lr}
80022808:	e28db004 	add	fp, sp, #4
8002280c:	e24dd008 	sub	sp, sp, #8
80022810:	e50b0008 	str	r0, [fp, #-8]
80022814:	e50b100c 	str	r1, [fp, #-12]
80022818:	e51b3008 	ldr	r3, [fp, #-8]
8002281c:	e5d33000 	ldrb	r3, [r3]
80022820:	e3530002 	cmp	r3, #2
80022824:	1a00000e 	bne	80022864 <filestat+0x60>
80022828:	e51b3008 	ldr	r3, [fp, #-8]
8002282c:	e5933010 	ldr	r3, [r3, #16]
80022830:	e1a00003 	mov	r0, r3
80022834:	eb000281 	bl	80023240 <ilock>
80022838:	e51b3008 	ldr	r3, [fp, #-8]
8002283c:	e5933010 	ldr	r3, [r3, #16]
80022840:	e51b100c 	ldr	r1, [fp, #-12]
80022844:	e1a00003 	mov	r0, r3
80022848:	eb00040a 	bl	80023878 <stati>
8002284c:	e51b3008 	ldr	r3, [fp, #-8]
80022850:	e5933010 	ldr	r3, [r3, #16]
80022854:	e1a00003 	mov	r0, r3
80022858:	eb0002dc 	bl	800233d0 <iunlock>
8002285c:	e3a03000 	mov	r3, #0
80022860:	ea000000 	b	80022868 <filestat+0x64>
80022864:	e3e03000 	mvn	r3, #0
80022868:	e1a00003 	mov	r0, r3
8002286c:	e24bd004 	sub	sp, fp, #4
80022870:	e8bd8800 	pop	{fp, pc}

80022874 <fileread>:
80022874:	e92d4800 	push	{fp, lr}
80022878:	e28db004 	add	fp, sp, #4
8002287c:	e24dd018 	sub	sp, sp, #24
80022880:	e50b0010 	str	r0, [fp, #-16]
80022884:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
80022888:	e50b2018 	str	r2, [fp, #-24]	@ 0xffffffe8
8002288c:	e51b3010 	ldr	r3, [fp, #-16]
80022890:	e5d33008 	ldrb	r3, [r3, #8]
80022894:	e3530000 	cmp	r3, #0
80022898:	1a000001 	bne	800228a4 <fileread+0x30>
8002289c:	e3e03000 	mvn	r3, #0
800228a0:	ea00002c 	b	80022958 <fileread+0xe4>
800228a4:	e51b3010 	ldr	r3, [fp, #-16]
800228a8:	e5d33000 	ldrb	r3, [r3]
800228ac:	e3530001 	cmp	r3, #1
800228b0:	1a000007 	bne	800228d4 <fileread+0x60>
800228b4:	e51b3010 	ldr	r3, [fp, #-16]
800228b8:	e593300c 	ldr	r3, [r3, #12]
800228bc:	e51b2018 	ldr	r2, [fp, #-24]	@ 0xffffffe8
800228c0:	e51b1014 	ldr	r1, [fp, #-20]	@ 0xffffffec
800228c4:	e1a00003 	mov	r0, r3
800228c8:	eb000923 	bl	80024d5c <piperead>
800228cc:	e1a03000 	mov	r3, r0
800228d0:	ea000020 	b	80022958 <fileread+0xe4>
800228d4:	e51b3010 	ldr	r3, [fp, #-16]
800228d8:	e5d33000 	ldrb	r3, [r3]
800228dc:	e3530002 	cmp	r3, #2
800228e0:	1a00001a 	bne	80022950 <fileread+0xdc>
800228e4:	e51b3010 	ldr	r3, [fp, #-16]
800228e8:	e5933010 	ldr	r3, [r3, #16]
800228ec:	e1a00003 	mov	r0, r3
800228f0:	eb000252 	bl	80023240 <ilock>
800228f4:	e51b3010 	ldr	r3, [fp, #-16]
800228f8:	e5930010 	ldr	r0, [r3, #16]
800228fc:	e51b3010 	ldr	r3, [fp, #-16]
80022900:	e5932014 	ldr	r2, [r3, #20]
80022904:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80022908:	e51b1014 	ldr	r1, [fp, #-20]	@ 0xffffffec
8002290c:	eb0003f7 	bl	800238f0 <readi>
80022910:	e50b0008 	str	r0, [fp, #-8]
80022914:	e51b3008 	ldr	r3, [fp, #-8]
80022918:	e3530000 	cmp	r3, #0
8002291c:	da000005 	ble	80022938 <fileread+0xc4>
80022920:	e51b3010 	ldr	r3, [fp, #-16]
80022924:	e5932014 	ldr	r2, [r3, #20]
80022928:	e51b3008 	ldr	r3, [fp, #-8]
8002292c:	e0822003 	add	r2, r2, r3
80022930:	e51b3010 	ldr	r3, [fp, #-16]
80022934:	e5832014 	str	r2, [r3, #20]
80022938:	e51b3010 	ldr	r3, [fp, #-16]
8002293c:	e5933010 	ldr	r3, [r3, #16]
80022940:	e1a00003 	mov	r0, r3
80022944:	eb0002a1 	bl	800233d0 <iunlock>
80022948:	e51b3008 	ldr	r3, [fp, #-8]
8002294c:	ea000001 	b	80022958 <fileread+0xe4>
80022950:	e59f000c 	ldr	r0, [pc, #12]	@ 80022964 <fileread+0xf0>
80022954:	ebfffc6c 	bl	80021b0c <panic>
80022958:	e1a00003 	mov	r0, r3
8002295c:	e24bd004 	sub	sp, fp, #4
80022960:	e8bd8800 	pop	{fp, pc}
80022964:	80029300 	.word	0x80029300

80022968 <filewrite>:
80022968:	e92d4800 	push	{fp, lr}
8002296c:	e28db004 	add	fp, sp, #4
80022970:	e24dd020 	sub	sp, sp, #32
80022974:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
80022978:	e50b101c 	str	r1, [fp, #-28]	@ 0xffffffe4
8002297c:	e50b2020 	str	r2, [fp, #-32]	@ 0xffffffe0
80022980:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80022984:	e5d33009 	ldrb	r3, [r3, #9]
80022988:	e3530000 	cmp	r3, #0
8002298c:	1a000001 	bne	80022998 <filewrite+0x30>
80022990:	e3e03000 	mvn	r3, #0
80022994:	ea000058 	b	80022afc <filewrite+0x194>
80022998:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
8002299c:	e5d33000 	ldrb	r3, [r3]
800229a0:	e3530001 	cmp	r3, #1
800229a4:	1a000007 	bne	800229c8 <filewrite+0x60>
800229a8:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
800229ac:	e593300c 	ldr	r3, [r3, #12]
800229b0:	e51b2020 	ldr	r2, [fp, #-32]	@ 0xffffffe0
800229b4:	e51b101c 	ldr	r1, [fp, #-28]	@ 0xffffffe4
800229b8:	e1a00003 	mov	r0, r3
800229bc:	eb00089f 	bl	80024c40 <pipewrite>
800229c0:	e1a03000 	mov	r3, r0
800229c4:	ea00004c 	b	80022afc <filewrite+0x194>
800229c8:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
800229cc:	e5d33000 	ldrb	r3, [r3]
800229d0:	e3530002 	cmp	r3, #2
800229d4:	1a000046 	bne	80022af4 <filewrite+0x18c>
800229d8:	e3a03c06 	mov	r3, #1536	@ 0x600
800229dc:	e50b3010 	str	r3, [fp, #-16]
800229e0:	e3a03000 	mov	r3, #0
800229e4:	e50b3008 	str	r3, [fp, #-8]
800229e8:	ea000033 	b	80022abc <filewrite+0x154>
800229ec:	e51b2020 	ldr	r2, [fp, #-32]	@ 0xffffffe0
800229f0:	e51b3008 	ldr	r3, [fp, #-8]
800229f4:	e0423003 	sub	r3, r2, r3
800229f8:	e50b300c 	str	r3, [fp, #-12]
800229fc:	e51b200c 	ldr	r2, [fp, #-12]
80022a00:	e51b3010 	ldr	r3, [fp, #-16]
80022a04:	e1520003 	cmp	r2, r3
80022a08:	da000001 	ble	80022a14 <filewrite+0xac>
80022a0c:	e51b3010 	ldr	r3, [fp, #-16]
80022a10:	e50b300c 	str	r3, [fp, #-12]
80022a14:	eb0006b5 	bl	800244f0 <begin_trans>
80022a18:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80022a1c:	e5933010 	ldr	r3, [r3, #16]
80022a20:	e1a00003 	mov	r0, r3
80022a24:	eb000205 	bl	80023240 <ilock>
80022a28:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80022a2c:	e5930010 	ldr	r0, [r3, #16]
80022a30:	e51b3008 	ldr	r3, [fp, #-8]
80022a34:	e51b201c 	ldr	r2, [fp, #-28]	@ 0xffffffe4
80022a38:	e0821003 	add	r1, r2, r3
80022a3c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80022a40:	e5932014 	ldr	r2, [r3, #20]
80022a44:	e51b300c 	ldr	r3, [fp, #-12]
80022a48:	eb000423 	bl	80023adc <writei>
80022a4c:	e50b0014 	str	r0, [fp, #-20]	@ 0xffffffec
80022a50:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
80022a54:	e3530000 	cmp	r3, #0
80022a58:	da000005 	ble	80022a74 <filewrite+0x10c>
80022a5c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80022a60:	e5932014 	ldr	r2, [r3, #20]
80022a64:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
80022a68:	e0822003 	add	r2, r2, r3
80022a6c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80022a70:	e5832014 	str	r2, [r3, #20]
80022a74:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80022a78:	e5933010 	ldr	r3, [r3, #16]
80022a7c:	e1a00003 	mov	r0, r3
80022a80:	eb000252 	bl	800233d0 <iunlock>
80022a84:	eb0006ad 	bl	80024540 <commit_trans>
80022a88:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
80022a8c:	e3530000 	cmp	r3, #0
80022a90:	ba00000e 	blt	80022ad0 <filewrite+0x168>
80022a94:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
80022a98:	e51b300c 	ldr	r3, [fp, #-12]
80022a9c:	e1520003 	cmp	r2, r3
80022aa0:	0a000001 	beq	80022aac <filewrite+0x144>
80022aa4:	e59f005c 	ldr	r0, [pc, #92]	@ 80022b08 <filewrite+0x1a0>
80022aa8:	ebfffc17 	bl	80021b0c <panic>
80022aac:	e51b2008 	ldr	r2, [fp, #-8]
80022ab0:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
80022ab4:	e0823003 	add	r3, r2, r3
80022ab8:	e50b3008 	str	r3, [fp, #-8]
80022abc:	e51b2008 	ldr	r2, [fp, #-8]
80022ac0:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
80022ac4:	e1520003 	cmp	r2, r3
80022ac8:	baffffc7 	blt	800229ec <filewrite+0x84>
80022acc:	ea000000 	b	80022ad4 <filewrite+0x16c>
80022ad0:	e1a00000 	nop			@ (mov r0, r0)
80022ad4:	e51b2008 	ldr	r2, [fp, #-8]
80022ad8:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
80022adc:	e1520003 	cmp	r2, r3
80022ae0:	1a000001 	bne	80022aec <filewrite+0x184>
80022ae4:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
80022ae8:	ea000003 	b	80022afc <filewrite+0x194>
80022aec:	e3e03000 	mvn	r3, #0
80022af0:	ea000001 	b	80022afc <filewrite+0x194>
80022af4:	e59f0010 	ldr	r0, [pc, #16]	@ 80022b0c <filewrite+0x1a4>
80022af8:	ebfffc03 	bl	80021b0c <panic>
80022afc:	e1a00003 	mov	r0, r3
80022b00:	e24bd004 	sub	sp, fp, #4
80022b04:	e8bd8800 	pop	{fp, pc}
80022b08:	8002930c 	.word	0x8002930c
80022b0c:	8002931c 	.word	0x8002931c

80022b10 <readsb>:
80022b10:	e92d4800 	push	{fp, lr}
80022b14:	e28db004 	add	fp, sp, #4
80022b18:	e24dd010 	sub	sp, sp, #16
80022b1c:	e50b0010 	str	r0, [fp, #-16]
80022b20:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
80022b24:	e51b3010 	ldr	r3, [fp, #-16]
80022b28:	e3a01001 	mov	r1, #1
80022b2c:	e1a00003 	mov	r0, r3
80022b30:	ebfff7f7 	bl	80020b14 <bread>
80022b34:	e50b0008 	str	r0, [fp, #-8]
80022b38:	e51b3008 	ldr	r3, [fp, #-8]
80022b3c:	e2833018 	add	r3, r3, #24
80022b40:	e3a02010 	mov	r2, #16
80022b44:	e1a01003 	mov	r1, r3
80022b48:	e51b0014 	ldr	r0, [fp, #-20]	@ 0xffffffec
80022b4c:	ebfff59d 	bl	800201c8 <memmove>
80022b50:	e51b0008 	ldr	r0, [fp, #-8]
80022b54:	ebfff818 	bl	80020bbc <brelse>
80022b58:	e1a00000 	nop			@ (mov r0, r0)
80022b5c:	e24bd004 	sub	sp, fp, #4
80022b60:	e8bd8800 	pop	{fp, pc}

80022b64 <bzero>:
80022b64:	e92d4800 	push	{fp, lr}
80022b68:	e28db004 	add	fp, sp, #4
80022b6c:	e24dd010 	sub	sp, sp, #16
80022b70:	e50b0010 	str	r0, [fp, #-16]
80022b74:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
80022b78:	e51b3010 	ldr	r3, [fp, #-16]
80022b7c:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
80022b80:	e1a01002 	mov	r1, r2
80022b84:	e1a00003 	mov	r0, r3
80022b88:	ebfff7e1 	bl	80020b14 <bread>
80022b8c:	e50b0008 	str	r0, [fp, #-8]
80022b90:	e51b3008 	ldr	r3, [fp, #-8]
80022b94:	e2833018 	add	r3, r3, #24
80022b98:	e3a02c02 	mov	r2, #512	@ 0x200
80022b9c:	e3a01000 	mov	r1, #0
80022ba0:	e1a00003 	mov	r0, r3
80022ba4:	ebfff515 	bl	80020000 <memset>
80022ba8:	e51b0008 	ldr	r0, [fp, #-8]
80022bac:	eb00067b 	bl	800245a0 <log_write>
80022bb0:	e51b0008 	ldr	r0, [fp, #-8]
80022bb4:	ebfff800 	bl	80020bbc <brelse>
80022bb8:	e1a00000 	nop			@ (mov r0, r0)
80022bbc:	e24bd004 	sub	sp, fp, #4
80022bc0:	e8bd8800 	pop	{fp, pc}

80022bc4 <balloc>:
80022bc4:	e92d4800 	push	{fp, lr}
80022bc8:	e28db004 	add	fp, sp, #4
80022bcc:	e24dd028 	sub	sp, sp, #40	@ 0x28
80022bd0:	e50b0028 	str	r0, [fp, #-40]	@ 0xffffffd8
80022bd4:	e3a03000 	mov	r3, #0
80022bd8:	e50b3010 	str	r3, [fp, #-16]
80022bdc:	e51b3028 	ldr	r3, [fp, #-40]	@ 0xffffffd8
80022be0:	e24b2024 	sub	r2, fp, #36	@ 0x24
80022be4:	e1a01002 	mov	r1, r2
80022be8:	e1a00003 	mov	r0, r3
80022bec:	ebffffc7 	bl	80022b10 <readsb>
80022bf0:	e3a03000 	mov	r3, #0
80022bf4:	e50b3008 	str	r3, [fp, #-8]
80022bf8:	ea000059 	b	80022d64 <balloc+0x1a0>
80022bfc:	e51b3008 	ldr	r3, [fp, #-8]
80022c00:	e2832eff 	add	r2, r3, #4080	@ 0xff0
80022c04:	e282200f 	add	r2, r2, #15
80022c08:	e3530000 	cmp	r3, #0
80022c0c:	b1a03002 	movlt	r3, r2
80022c10:	a1a03003 	movge	r3, r3
80022c14:	e1a03643 	asr	r3, r3, #12
80022c18:	e1a02003 	mov	r2, r3
80022c1c:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
80022c20:	e1a031a3 	lsr	r3, r3, #3
80022c24:	e0823003 	add	r3, r2, r3
80022c28:	e2833003 	add	r3, r3, #3
80022c2c:	e1a01003 	mov	r1, r3
80022c30:	e51b0028 	ldr	r0, [fp, #-40]	@ 0xffffffd8
80022c34:	ebfff7b6 	bl	80020b14 <bread>
80022c38:	e50b0010 	str	r0, [fp, #-16]
80022c3c:	e3a03000 	mov	r3, #0
80022c40:	e50b300c 	str	r3, [fp, #-12]
80022c44:	ea000037 	b	80022d28 <balloc+0x164>
80022c48:	e51b300c 	ldr	r3, [fp, #-12]
80022c4c:	e2033007 	and	r3, r3, #7
80022c50:	e3a02001 	mov	r2, #1
80022c54:	e1a03312 	lsl	r3, r2, r3
80022c58:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
80022c5c:	e51b300c 	ldr	r3, [fp, #-12]
80022c60:	e2832007 	add	r2, r3, #7
80022c64:	e3530000 	cmp	r3, #0
80022c68:	b1a03002 	movlt	r3, r2
80022c6c:	a1a03003 	movge	r3, r3
80022c70:	e1a031c3 	asr	r3, r3, #3
80022c74:	e1a02003 	mov	r2, r3
80022c78:	e51b3010 	ldr	r3, [fp, #-16]
80022c7c:	e0833002 	add	r3, r3, r2
80022c80:	e5d33018 	ldrb	r3, [r3, #24]
80022c84:	e1a02003 	mov	r2, r3
80022c88:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
80022c8c:	e0033002 	and	r3, r3, r2
80022c90:	e3530000 	cmp	r3, #0
80022c94:	1a000020 	bne	80022d1c <balloc+0x158>
80022c98:	e51b300c 	ldr	r3, [fp, #-12]
80022c9c:	e2832007 	add	r2, r3, #7
80022ca0:	e3530000 	cmp	r3, #0
80022ca4:	b1a03002 	movlt	r3, r2
80022ca8:	a1a03003 	movge	r3, r3
80022cac:	e1a031c3 	asr	r3, r3, #3
80022cb0:	e51b2010 	ldr	r2, [fp, #-16]
80022cb4:	e0822003 	add	r2, r2, r3
80022cb8:	e5d22018 	ldrb	r2, [r2, #24]
80022cbc:	e6af1072 	sxtb	r1, r2
80022cc0:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
80022cc4:	e6af2072 	sxtb	r2, r2
80022cc8:	e1812002 	orr	r2, r1, r2
80022ccc:	e6af2072 	sxtb	r2, r2
80022cd0:	e6ef1072 	uxtb	r1, r2
80022cd4:	e51b2010 	ldr	r2, [fp, #-16]
80022cd8:	e0823003 	add	r3, r2, r3
80022cdc:	e1a02001 	mov	r2, r1
80022ce0:	e5c32018 	strb	r2, [r3, #24]
80022ce4:	e51b0010 	ldr	r0, [fp, #-16]
80022ce8:	eb00062c 	bl	800245a0 <log_write>
80022cec:	e51b0010 	ldr	r0, [fp, #-16]
80022cf0:	ebfff7b1 	bl	80020bbc <brelse>
80022cf4:	e51b0028 	ldr	r0, [fp, #-40]	@ 0xffffffd8
80022cf8:	e51b2008 	ldr	r2, [fp, #-8]
80022cfc:	e51b300c 	ldr	r3, [fp, #-12]
80022d00:	e0823003 	add	r3, r2, r3
80022d04:	e1a01003 	mov	r1, r3
80022d08:	ebffff95 	bl	80022b64 <bzero>
80022d0c:	e51b2008 	ldr	r2, [fp, #-8]
80022d10:	e51b300c 	ldr	r3, [fp, #-12]
80022d14:	e0823003 	add	r3, r2, r3
80022d18:	ea000017 	b	80022d7c <balloc+0x1b8>
80022d1c:	e51b300c 	ldr	r3, [fp, #-12]
80022d20:	e2833001 	add	r3, r3, #1
80022d24:	e50b300c 	str	r3, [fp, #-12]
80022d28:	e51b300c 	ldr	r3, [fp, #-12]
80022d2c:	e3530a01 	cmp	r3, #4096	@ 0x1000
80022d30:	aa000006 	bge	80022d50 <balloc+0x18c>
80022d34:	e51b2008 	ldr	r2, [fp, #-8]
80022d38:	e51b300c 	ldr	r3, [fp, #-12]
80022d3c:	e0823003 	add	r3, r2, r3
80022d40:	e1a02003 	mov	r2, r3
80022d44:	e51b3024 	ldr	r3, [fp, #-36]	@ 0xffffffdc
80022d48:	e1520003 	cmp	r2, r3
80022d4c:	3affffbd 	bcc	80022c48 <balloc+0x84>
80022d50:	e51b0010 	ldr	r0, [fp, #-16]
80022d54:	ebfff798 	bl	80020bbc <brelse>
80022d58:	e51b3008 	ldr	r3, [fp, #-8]
80022d5c:	e2833a01 	add	r3, r3, #4096	@ 0x1000
80022d60:	e50b3008 	str	r3, [fp, #-8]
80022d64:	e51b2024 	ldr	r2, [fp, #-36]	@ 0xffffffdc
80022d68:	e51b3008 	ldr	r3, [fp, #-8]
80022d6c:	e1520003 	cmp	r2, r3
80022d70:	8affffa1 	bhi	80022bfc <balloc+0x38>
80022d74:	e59f000c 	ldr	r0, [pc, #12]	@ 80022d88 <balloc+0x1c4>
80022d78:	ebfffb63 	bl	80021b0c <panic>
80022d7c:	e1a00003 	mov	r0, r3
80022d80:	e24bd004 	sub	sp, fp, #4
80022d84:	e8bd8800 	pop	{fp, pc}
80022d88:	80029328 	.word	0x80029328

80022d8c <bfree>:
80022d8c:	e92d4800 	push	{fp, lr}
80022d90:	e28db004 	add	fp, sp, #4
80022d94:	e24dd028 	sub	sp, sp, #40	@ 0x28
80022d98:	e50b0028 	str	r0, [fp, #-40]	@ 0xffffffd8
80022d9c:	e50b102c 	str	r1, [fp, #-44]	@ 0xffffffd4
80022da0:	e24b3020 	sub	r3, fp, #32
80022da4:	e1a01003 	mov	r1, r3
80022da8:	e51b0028 	ldr	r0, [fp, #-40]	@ 0xffffffd8
80022dac:	ebffff57 	bl	80022b10 <readsb>
80022db0:	e51b0028 	ldr	r0, [fp, #-40]	@ 0xffffffd8
80022db4:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
80022db8:	e1a02623 	lsr	r2, r3, #12
80022dbc:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80022dc0:	e1a031a3 	lsr	r3, r3, #3
80022dc4:	e0823003 	add	r3, r2, r3
80022dc8:	e2833003 	add	r3, r3, #3
80022dcc:	e1a01003 	mov	r1, r3
80022dd0:	ebfff74f 	bl	80020b14 <bread>
80022dd4:	e50b0008 	str	r0, [fp, #-8]
80022dd8:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
80022ddc:	e1a03a03 	lsl	r3, r3, #20
80022de0:	e1a03a23 	lsr	r3, r3, #20
80022de4:	e50b300c 	str	r3, [fp, #-12]
80022de8:	e51b300c 	ldr	r3, [fp, #-12]
80022dec:	e2033007 	and	r3, r3, #7
80022df0:	e3a02001 	mov	r2, #1
80022df4:	e1a03312 	lsl	r3, r2, r3
80022df8:	e50b3010 	str	r3, [fp, #-16]
80022dfc:	e51b300c 	ldr	r3, [fp, #-12]
80022e00:	e2832007 	add	r2, r3, #7
80022e04:	e3530000 	cmp	r3, #0
80022e08:	b1a03002 	movlt	r3, r2
80022e0c:	a1a03003 	movge	r3, r3
80022e10:	e1a031c3 	asr	r3, r3, #3
80022e14:	e1a02003 	mov	r2, r3
80022e18:	e51b3008 	ldr	r3, [fp, #-8]
80022e1c:	e0833002 	add	r3, r3, r2
80022e20:	e5d33018 	ldrb	r3, [r3, #24]
80022e24:	e1a02003 	mov	r2, r3
80022e28:	e51b3010 	ldr	r3, [fp, #-16]
80022e2c:	e0033002 	and	r3, r3, r2
80022e30:	e3530000 	cmp	r3, #0
80022e34:	1a000001 	bne	80022e40 <bfree+0xb4>
80022e38:	e59f0070 	ldr	r0, [pc, #112]	@ 80022eb0 <bfree+0x124>
80022e3c:	ebfffb32 	bl	80021b0c <panic>
80022e40:	e51b300c 	ldr	r3, [fp, #-12]
80022e44:	e2832007 	add	r2, r3, #7
80022e48:	e3530000 	cmp	r3, #0
80022e4c:	b1a03002 	movlt	r3, r2
80022e50:	a1a03003 	movge	r3, r3
80022e54:	e1a031c3 	asr	r3, r3, #3
80022e58:	e51b2008 	ldr	r2, [fp, #-8]
80022e5c:	e0822003 	add	r2, r2, r3
80022e60:	e5d22018 	ldrb	r2, [r2, #24]
80022e64:	e6af1072 	sxtb	r1, r2
80022e68:	e51b2010 	ldr	r2, [fp, #-16]
80022e6c:	e6af2072 	sxtb	r2, r2
80022e70:	e1e02002 	mvn	r2, r2
80022e74:	e6af2072 	sxtb	r2, r2
80022e78:	e0022001 	and	r2, r2, r1
80022e7c:	e6af2072 	sxtb	r2, r2
80022e80:	e6ef1072 	uxtb	r1, r2
80022e84:	e51b2008 	ldr	r2, [fp, #-8]
80022e88:	e0823003 	add	r3, r2, r3
80022e8c:	e1a02001 	mov	r2, r1
80022e90:	e5c32018 	strb	r2, [r3, #24]
80022e94:	e51b0008 	ldr	r0, [fp, #-8]
80022e98:	eb0005c0 	bl	800245a0 <log_write>
80022e9c:	e51b0008 	ldr	r0, [fp, #-8]
80022ea0:	ebfff745 	bl	80020bbc <brelse>
80022ea4:	e1a00000 	nop			@ (mov r0, r0)
80022ea8:	e24bd004 	sub	sp, fp, #4
80022eac:	e8bd8800 	pop	{fp, pc}
80022eb0:	80029340 	.word	0x80029340

80022eb4 <iinit>:
80022eb4:	e92d4800 	push	{fp, lr}
80022eb8:	e28db004 	add	fp, sp, #4
80022ebc:	e59f100c 	ldr	r1, [pc, #12]	@ 80022ed0 <iinit+0x1c>
80022ec0:	e59f000c 	ldr	r0, [pc, #12]	@ 80022ed4 <iinit+0x20>
80022ec4:	eb000c05 	bl	80025ee0 <initlock>
80022ec8:	e1a00000 	nop			@ (mov r0, r0)
80022ecc:	e8bd8800 	pop	{fp, pc}
80022ed0:	80029354 	.word	0x80029354
80022ed4:	800ac6f4 	.word	0x800ac6f4

80022ed8 <ialloc>:
80022ed8:	e92d4800 	push	{fp, lr}
80022edc:	e28db004 	add	fp, sp, #4
80022ee0:	e24dd028 	sub	sp, sp, #40	@ 0x28
80022ee4:	e50b0028 	str	r0, [fp, #-40]	@ 0xffffffd8
80022ee8:	e1a03001 	mov	r3, r1
80022eec:	e14b32ba 	strh	r3, [fp, #-42]	@ 0xffffffd6
80022ef0:	e51b3028 	ldr	r3, [fp, #-40]	@ 0xffffffd8
80022ef4:	e24b2020 	sub	r2, fp, #32
80022ef8:	e1a01002 	mov	r1, r2
80022efc:	e1a00003 	mov	r0, r3
80022f00:	ebffff02 	bl	80022b10 <readsb>
80022f04:	e3a03001 	mov	r3, #1
80022f08:	e50b3008 	str	r3, [fp, #-8]
80022f0c:	ea000027 	b	80022fb0 <ialloc+0xd8>
80022f10:	e51b3008 	ldr	r3, [fp, #-8]
80022f14:	e1a031a3 	lsr	r3, r3, #3
80022f18:	e2833002 	add	r3, r3, #2
80022f1c:	e1a01003 	mov	r1, r3
80022f20:	e51b0028 	ldr	r0, [fp, #-40]	@ 0xffffffd8
80022f24:	ebfff6fa 	bl	80020b14 <bread>
80022f28:	e50b000c 	str	r0, [fp, #-12]
80022f2c:	e51b300c 	ldr	r3, [fp, #-12]
80022f30:	e2832018 	add	r2, r3, #24
80022f34:	e51b3008 	ldr	r3, [fp, #-8]
80022f38:	e2033007 	and	r3, r3, #7
80022f3c:	e1a03303 	lsl	r3, r3, #6
80022f40:	e0823003 	add	r3, r2, r3
80022f44:	e50b3010 	str	r3, [fp, #-16]
80022f48:	e51b3010 	ldr	r3, [fp, #-16]
80022f4c:	e1d330f0 	ldrsh	r3, [r3]
80022f50:	e3530000 	cmp	r3, #0
80022f54:	1a000010 	bne	80022f9c <ialloc+0xc4>
80022f58:	e3a02040 	mov	r2, #64	@ 0x40
80022f5c:	e3a01000 	mov	r1, #0
80022f60:	e51b0010 	ldr	r0, [fp, #-16]
80022f64:	ebfff425 	bl	80020000 <memset>
80022f68:	e51b3010 	ldr	r3, [fp, #-16]
80022f6c:	e15b22ba 	ldrh	r2, [fp, #-42]	@ 0xffffffd6
80022f70:	e1c320b0 	strh	r2, [r3]
80022f74:	e51b000c 	ldr	r0, [fp, #-12]
80022f78:	eb000588 	bl	800245a0 <log_write>
80022f7c:	e51b000c 	ldr	r0, [fp, #-12]
80022f80:	ebfff70d 	bl	80020bbc <brelse>
80022f84:	e51b3008 	ldr	r3, [fp, #-8]
80022f88:	e1a01003 	mov	r1, r3
80022f8c:	e51b0028 	ldr	r0, [fp, #-40]	@ 0xffffffd8
80022f90:	eb000048 	bl	800230b8 <iget>
80022f94:	e1a03000 	mov	r3, r0
80022f98:	ea00000a 	b	80022fc8 <ialloc+0xf0>
80022f9c:	e51b000c 	ldr	r0, [fp, #-12]
80022fa0:	ebfff705 	bl	80020bbc <brelse>
80022fa4:	e51b3008 	ldr	r3, [fp, #-8]
80022fa8:	e2833001 	add	r3, r3, #1
80022fac:	e50b3008 	str	r3, [fp, #-8]
80022fb0:	e51b2018 	ldr	r2, [fp, #-24]	@ 0xffffffe8
80022fb4:	e51b3008 	ldr	r3, [fp, #-8]
80022fb8:	e1520003 	cmp	r2, r3
80022fbc:	8affffd3 	bhi	80022f10 <ialloc+0x38>
80022fc0:	e59f000c 	ldr	r0, [pc, #12]	@ 80022fd4 <ialloc+0xfc>
80022fc4:	ebfffad0 	bl	80021b0c <panic>
80022fc8:	e1a00003 	mov	r0, r3
80022fcc:	e24bd004 	sub	sp, fp, #4
80022fd0:	e8bd8800 	pop	{fp, pc}
80022fd4:	8002935c 	.word	0x8002935c

80022fd8 <iupdate>:
80022fd8:	e92d4800 	push	{fp, lr}
80022fdc:	e28db004 	add	fp, sp, #4
80022fe0:	e24dd010 	sub	sp, sp, #16
80022fe4:	e50b0010 	str	r0, [fp, #-16]
80022fe8:	e51b3010 	ldr	r3, [fp, #-16]
80022fec:	e5932000 	ldr	r2, [r3]
80022ff0:	e51b3010 	ldr	r3, [fp, #-16]
80022ff4:	e5933004 	ldr	r3, [r3, #4]
80022ff8:	e1a031a3 	lsr	r3, r3, #3
80022ffc:	e2833002 	add	r3, r3, #2
80023000:	e1a01003 	mov	r1, r3
80023004:	e1a00002 	mov	r0, r2
80023008:	ebfff6c1 	bl	80020b14 <bread>
8002300c:	e50b0008 	str	r0, [fp, #-8]
80023010:	e51b3008 	ldr	r3, [fp, #-8]
80023014:	e2832018 	add	r2, r3, #24
80023018:	e51b3010 	ldr	r3, [fp, #-16]
8002301c:	e5933004 	ldr	r3, [r3, #4]
80023020:	e2033007 	and	r3, r3, #7
80023024:	e1a03303 	lsl	r3, r3, #6
80023028:	e0823003 	add	r3, r2, r3
8002302c:	e50b300c 	str	r3, [fp, #-12]
80023030:	e51b3010 	ldr	r3, [fp, #-16]
80023034:	e1d321f0 	ldrsh	r2, [r3, #16]
80023038:	e51b300c 	ldr	r3, [fp, #-12]
8002303c:	e1c320b0 	strh	r2, [r3]
80023040:	e51b3010 	ldr	r3, [fp, #-16]
80023044:	e1d321f2 	ldrsh	r2, [r3, #18]
80023048:	e51b300c 	ldr	r3, [fp, #-12]
8002304c:	e1c320b2 	strh	r2, [r3, #2]
80023050:	e51b3010 	ldr	r3, [fp, #-16]
80023054:	e1d321f4 	ldrsh	r2, [r3, #20]
80023058:	e51b300c 	ldr	r3, [fp, #-12]
8002305c:	e1c320b4 	strh	r2, [r3, #4]
80023060:	e51b3010 	ldr	r3, [fp, #-16]
80023064:	e1d321f6 	ldrsh	r2, [r3, #22]
80023068:	e51b300c 	ldr	r3, [fp, #-12]
8002306c:	e1c320b6 	strh	r2, [r3, #6]
80023070:	e51b3010 	ldr	r3, [fp, #-16]
80023074:	e5932018 	ldr	r2, [r3, #24]
80023078:	e51b300c 	ldr	r3, [fp, #-12]
8002307c:	e5832008 	str	r2, [r3, #8]
80023080:	e51b300c 	ldr	r3, [fp, #-12]
80023084:	e283000c 	add	r0, r3, #12
80023088:	e51b3010 	ldr	r3, [fp, #-16]
8002308c:	e283301c 	add	r3, r3, #28
80023090:	e3a02034 	mov	r2, #52	@ 0x34
80023094:	e1a01003 	mov	r1, r3
80023098:	ebfff44a 	bl	800201c8 <memmove>
8002309c:	e51b0008 	ldr	r0, [fp, #-8]
800230a0:	eb00053e 	bl	800245a0 <log_write>
800230a4:	e51b0008 	ldr	r0, [fp, #-8]
800230a8:	ebfff6c3 	bl	80020bbc <brelse>
800230ac:	e1a00000 	nop			@ (mov r0, r0)
800230b0:	e24bd004 	sub	sp, fp, #4
800230b4:	e8bd8800 	pop	{fp, pc}

800230b8 <iget>:
800230b8:	e92d4800 	push	{fp, lr}
800230bc:	e28db004 	add	fp, sp, #4
800230c0:	e24dd010 	sub	sp, sp, #16
800230c4:	e50b0010 	str	r0, [fp, #-16]
800230c8:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
800230cc:	e59f0114 	ldr	r0, [pc, #276]	@ 800231e8 <iget+0x130>
800230d0:	eb000b94 	bl	80025f28 <acquire>
800230d4:	e3a03000 	mov	r3, #0
800230d8:	e50b300c 	str	r3, [fp, #-12]
800230dc:	e59f3108 	ldr	r3, [pc, #264]	@ 800231ec <iget+0x134>
800230e0:	e50b3008 	str	r3, [fp, #-8]
800230e4:	ea000022 	b	80023174 <iget+0xbc>
800230e8:	e51b3008 	ldr	r3, [fp, #-8]
800230ec:	e5933008 	ldr	r3, [r3, #8]
800230f0:	e3530000 	cmp	r3, #0
800230f4:	da000012 	ble	80023144 <iget+0x8c>
800230f8:	e51b3008 	ldr	r3, [fp, #-8]
800230fc:	e5933000 	ldr	r3, [r3]
80023100:	e51b2010 	ldr	r2, [fp, #-16]
80023104:	e1520003 	cmp	r2, r3
80023108:	1a00000d 	bne	80023144 <iget+0x8c>
8002310c:	e51b3008 	ldr	r3, [fp, #-8]
80023110:	e5933004 	ldr	r3, [r3, #4]
80023114:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
80023118:	e1520003 	cmp	r2, r3
8002311c:	1a000008 	bne	80023144 <iget+0x8c>
80023120:	e51b3008 	ldr	r3, [fp, #-8]
80023124:	e5933008 	ldr	r3, [r3, #8]
80023128:	e2832001 	add	r2, r3, #1
8002312c:	e51b3008 	ldr	r3, [fp, #-8]
80023130:	e5832008 	str	r2, [r3, #8]
80023134:	e59f00ac 	ldr	r0, [pc, #172]	@ 800231e8 <iget+0x130>
80023138:	eb000b85 	bl	80025f54 <release>
8002313c:	e51b3008 	ldr	r3, [fp, #-8]
80023140:	ea000025 	b	800231dc <iget+0x124>
80023144:	e51b300c 	ldr	r3, [fp, #-12]
80023148:	e3530000 	cmp	r3, #0
8002314c:	1a000005 	bne	80023168 <iget+0xb0>
80023150:	e51b3008 	ldr	r3, [fp, #-8]
80023154:	e5933008 	ldr	r3, [r3, #8]
80023158:	e3530000 	cmp	r3, #0
8002315c:	1a000001 	bne	80023168 <iget+0xb0>
80023160:	e51b3008 	ldr	r3, [fp, #-8]
80023164:	e50b300c 	str	r3, [fp, #-12]
80023168:	e51b3008 	ldr	r3, [fp, #-8]
8002316c:	e2833050 	add	r3, r3, #80	@ 0x50
80023170:	e50b3008 	str	r3, [fp, #-8]
80023174:	e51b3008 	ldr	r3, [fp, #-8]
80023178:	e59f2070 	ldr	r2, [pc, #112]	@ 800231f0 <iget+0x138>
8002317c:	e1530002 	cmp	r3, r2
80023180:	3affffd8 	bcc	800230e8 <iget+0x30>
80023184:	e51b300c 	ldr	r3, [fp, #-12]
80023188:	e3530000 	cmp	r3, #0
8002318c:	1a000001 	bne	80023198 <iget+0xe0>
80023190:	e59f005c 	ldr	r0, [pc, #92]	@ 800231f4 <iget+0x13c>
80023194:	ebfffa5c 	bl	80021b0c <panic>
80023198:	e51b300c 	ldr	r3, [fp, #-12]
8002319c:	e50b3008 	str	r3, [fp, #-8]
800231a0:	e51b3008 	ldr	r3, [fp, #-8]
800231a4:	e51b2010 	ldr	r2, [fp, #-16]
800231a8:	e5832000 	str	r2, [r3]
800231ac:	e51b3008 	ldr	r3, [fp, #-8]
800231b0:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
800231b4:	e5832004 	str	r2, [r3, #4]
800231b8:	e51b3008 	ldr	r3, [fp, #-8]
800231bc:	e3a02001 	mov	r2, #1
800231c0:	e5832008 	str	r2, [r3, #8]
800231c4:	e51b3008 	ldr	r3, [fp, #-8]
800231c8:	e3a02000 	mov	r2, #0
800231cc:	e583200c 	str	r2, [r3, #12]
800231d0:	e59f0010 	ldr	r0, [pc, #16]	@ 800231e8 <iget+0x130>
800231d4:	eb000b5e 	bl	80025f54 <release>
800231d8:	e51b3008 	ldr	r3, [fp, #-8]
800231dc:	e1a00003 	mov	r0, r3
800231e0:	e24bd004 	sub	sp, fp, #4
800231e4:	e8bd8800 	pop	{fp, pc}
800231e8:	800ac6f4 	.word	0x800ac6f4
800231ec:	800ac728 	.word	0x800ac728
800231f0:	800ad6c8 	.word	0x800ad6c8
800231f4:	80029370 	.word	0x80029370

800231f8 <idup>:
800231f8:	e92d4800 	push	{fp, lr}
800231fc:	e28db004 	add	fp, sp, #4
80023200:	e24dd008 	sub	sp, sp, #8
80023204:	e50b0008 	str	r0, [fp, #-8]
80023208:	e59f002c 	ldr	r0, [pc, #44]	@ 8002323c <idup+0x44>
8002320c:	eb000b45 	bl	80025f28 <acquire>
80023210:	e51b3008 	ldr	r3, [fp, #-8]
80023214:	e5933008 	ldr	r3, [r3, #8]
80023218:	e2832001 	add	r2, r3, #1
8002321c:	e51b3008 	ldr	r3, [fp, #-8]
80023220:	e5832008 	str	r2, [r3, #8]
80023224:	e59f0010 	ldr	r0, [pc, #16]	@ 8002323c <idup+0x44>
80023228:	eb000b49 	bl	80025f54 <release>
8002322c:	e51b3008 	ldr	r3, [fp, #-8]
80023230:	e1a00003 	mov	r0, r3
80023234:	e24bd004 	sub	sp, fp, #4
80023238:	e8bd8800 	pop	{fp, pc}
8002323c:	800ac6f4 	.word	0x800ac6f4

80023240 <ilock>:
80023240:	e92d4800 	push	{fp, lr}
80023244:	e28db004 	add	fp, sp, #4
80023248:	e24dd010 	sub	sp, sp, #16
8002324c:	e50b0010 	str	r0, [fp, #-16]
80023250:	e51b3010 	ldr	r3, [fp, #-16]
80023254:	e3530000 	cmp	r3, #0
80023258:	0a000003 	beq	8002326c <ilock+0x2c>
8002325c:	e51b3010 	ldr	r3, [fp, #-16]
80023260:	e5933008 	ldr	r3, [r3, #8]
80023264:	e3530000 	cmp	r3, #0
80023268:	ca000001 	bgt	80023274 <ilock+0x34>
8002326c:	e59f0150 	ldr	r0, [pc, #336]	@ 800233c4 <ilock+0x184>
80023270:	ebfffa25 	bl	80021b0c <panic>
80023274:	e59f014c 	ldr	r0, [pc, #332]	@ 800233c8 <ilock+0x188>
80023278:	eb000b2a 	bl	80025f28 <acquire>
8002327c:	ea000002 	b	8002328c <ilock+0x4c>
80023280:	e59f1140 	ldr	r1, [pc, #320]	@ 800233c8 <ilock+0x188>
80023284:	e51b0010 	ldr	r0, [fp, #-16]
80023288:	eb0009b9 	bl	80025974 <sleep>
8002328c:	e51b3010 	ldr	r3, [fp, #-16]
80023290:	e593300c 	ldr	r3, [r3, #12]
80023294:	e2033001 	and	r3, r3, #1
80023298:	e3530000 	cmp	r3, #0
8002329c:	1afffff7 	bne	80023280 <ilock+0x40>
800232a0:	e51b3010 	ldr	r3, [fp, #-16]
800232a4:	e593300c 	ldr	r3, [r3, #12]
800232a8:	e3832001 	orr	r2, r3, #1
800232ac:	e51b3010 	ldr	r3, [fp, #-16]
800232b0:	e583200c 	str	r2, [r3, #12]
800232b4:	e59f010c 	ldr	r0, [pc, #268]	@ 800233c8 <ilock+0x188>
800232b8:	eb000b25 	bl	80025f54 <release>
800232bc:	e51b3010 	ldr	r3, [fp, #-16]
800232c0:	e593300c 	ldr	r3, [r3, #12]
800232c4:	e2033002 	and	r3, r3, #2
800232c8:	e3530000 	cmp	r3, #0
800232cc:	1a000039 	bne	800233b8 <ilock+0x178>
800232d0:	e51b3010 	ldr	r3, [fp, #-16]
800232d4:	e5932000 	ldr	r2, [r3]
800232d8:	e51b3010 	ldr	r3, [fp, #-16]
800232dc:	e5933004 	ldr	r3, [r3, #4]
800232e0:	e1a031a3 	lsr	r3, r3, #3
800232e4:	e2833002 	add	r3, r3, #2
800232e8:	e1a01003 	mov	r1, r3
800232ec:	e1a00002 	mov	r0, r2
800232f0:	ebfff607 	bl	80020b14 <bread>
800232f4:	e50b0008 	str	r0, [fp, #-8]
800232f8:	e51b3008 	ldr	r3, [fp, #-8]
800232fc:	e2832018 	add	r2, r3, #24
80023300:	e51b3010 	ldr	r3, [fp, #-16]
80023304:	e5933004 	ldr	r3, [r3, #4]
80023308:	e2033007 	and	r3, r3, #7
8002330c:	e1a03303 	lsl	r3, r3, #6
80023310:	e0823003 	add	r3, r2, r3
80023314:	e50b300c 	str	r3, [fp, #-12]
80023318:	e51b300c 	ldr	r3, [fp, #-12]
8002331c:	e1d320f0 	ldrsh	r2, [r3]
80023320:	e51b3010 	ldr	r3, [fp, #-16]
80023324:	e1c321b0 	strh	r2, [r3, #16]
80023328:	e51b300c 	ldr	r3, [fp, #-12]
8002332c:	e1d320f2 	ldrsh	r2, [r3, #2]
80023330:	e51b3010 	ldr	r3, [fp, #-16]
80023334:	e1c321b2 	strh	r2, [r3, #18]
80023338:	e51b300c 	ldr	r3, [fp, #-12]
8002333c:	e1d320f4 	ldrsh	r2, [r3, #4]
80023340:	e51b3010 	ldr	r3, [fp, #-16]
80023344:	e1c321b4 	strh	r2, [r3, #20]
80023348:	e51b300c 	ldr	r3, [fp, #-12]
8002334c:	e1d320f6 	ldrsh	r2, [r3, #6]
80023350:	e51b3010 	ldr	r3, [fp, #-16]
80023354:	e1c321b6 	strh	r2, [r3, #22]
80023358:	e51b300c 	ldr	r3, [fp, #-12]
8002335c:	e5932008 	ldr	r2, [r3, #8]
80023360:	e51b3010 	ldr	r3, [fp, #-16]
80023364:	e5832018 	str	r2, [r3, #24]
80023368:	e51b3010 	ldr	r3, [fp, #-16]
8002336c:	e283001c 	add	r0, r3, #28
80023370:	e51b300c 	ldr	r3, [fp, #-12]
80023374:	e283300c 	add	r3, r3, #12
80023378:	e3a02034 	mov	r2, #52	@ 0x34
8002337c:	e1a01003 	mov	r1, r3
80023380:	ebfff390 	bl	800201c8 <memmove>
80023384:	e51b0008 	ldr	r0, [fp, #-8]
80023388:	ebfff60b 	bl	80020bbc <brelse>
8002338c:	e51b3010 	ldr	r3, [fp, #-16]
80023390:	e593300c 	ldr	r3, [r3, #12]
80023394:	e3832002 	orr	r2, r3, #2
80023398:	e51b3010 	ldr	r3, [fp, #-16]
8002339c:	e583200c 	str	r2, [r3, #12]
800233a0:	e51b3010 	ldr	r3, [fp, #-16]
800233a4:	e1d331f0 	ldrsh	r3, [r3, #16]
800233a8:	e3530000 	cmp	r3, #0
800233ac:	1a000001 	bne	800233b8 <ilock+0x178>
800233b0:	e59f0014 	ldr	r0, [pc, #20]	@ 800233cc <ilock+0x18c>
800233b4:	ebfff9d4 	bl	80021b0c <panic>
800233b8:	e1a00000 	nop			@ (mov r0, r0)
800233bc:	e24bd004 	sub	sp, fp, #4
800233c0:	e8bd8800 	pop	{fp, pc}
800233c4:	80029380 	.word	0x80029380
800233c8:	800ac6f4 	.word	0x800ac6f4
800233cc:	80029388 	.word	0x80029388

800233d0 <iunlock>:
800233d0:	e92d4800 	push	{fp, lr}
800233d4:	e28db004 	add	fp, sp, #4
800233d8:	e24dd008 	sub	sp, sp, #8
800233dc:	e50b0008 	str	r0, [fp, #-8]
800233e0:	e51b3008 	ldr	r3, [fp, #-8]
800233e4:	e3530000 	cmp	r3, #0
800233e8:	0a000008 	beq	80023410 <iunlock+0x40>
800233ec:	e51b3008 	ldr	r3, [fp, #-8]
800233f0:	e593300c 	ldr	r3, [r3, #12]
800233f4:	e2033001 	and	r3, r3, #1
800233f8:	e3530000 	cmp	r3, #0
800233fc:	0a000003 	beq	80023410 <iunlock+0x40>
80023400:	e51b3008 	ldr	r3, [fp, #-8]
80023404:	e5933008 	ldr	r3, [r3, #8]
80023408:	e3530000 	cmp	r3, #0
8002340c:	ca000001 	bgt	80023418 <iunlock+0x48>
80023410:	e59f0038 	ldr	r0, [pc, #56]	@ 80023450 <iunlock+0x80>
80023414:	ebfff9bc 	bl	80021b0c <panic>
80023418:	e59f0034 	ldr	r0, [pc, #52]	@ 80023454 <iunlock+0x84>
8002341c:	eb000ac1 	bl	80025f28 <acquire>
80023420:	e51b3008 	ldr	r3, [fp, #-8]
80023424:	e593300c 	ldr	r3, [r3, #12]
80023428:	e3c32001 	bic	r2, r3, #1
8002342c:	e51b3008 	ldr	r3, [fp, #-8]
80023430:	e583200c 	str	r2, [r3, #12]
80023434:	e51b0008 	ldr	r0, [fp, #-8]
80023438:	eb0009e3 	bl	80025bcc <wakeup>
8002343c:	e59f0010 	ldr	r0, [pc, #16]	@ 80023454 <iunlock+0x84>
80023440:	eb000ac3 	bl	80025f54 <release>
80023444:	e1a00000 	nop			@ (mov r0, r0)
80023448:	e24bd004 	sub	sp, fp, #4
8002344c:	e8bd8800 	pop	{fp, pc}
80023450:	80029398 	.word	0x80029398
80023454:	800ac6f4 	.word	0x800ac6f4

80023458 <iput>:
80023458:	e92d4800 	push	{fp, lr}
8002345c:	e28db004 	add	fp, sp, #4
80023460:	e24dd008 	sub	sp, sp, #8
80023464:	e50b0008 	str	r0, [fp, #-8]
80023468:	e59f00cc 	ldr	r0, [pc, #204]	@ 8002353c <iput+0xe4>
8002346c:	eb000aad 	bl	80025f28 <acquire>
80023470:	e51b3008 	ldr	r3, [fp, #-8]
80023474:	e5933008 	ldr	r3, [r3, #8]
80023478:	e3530001 	cmp	r3, #1
8002347c:	1a000024 	bne	80023514 <iput+0xbc>
80023480:	e51b3008 	ldr	r3, [fp, #-8]
80023484:	e593300c 	ldr	r3, [r3, #12]
80023488:	e2033002 	and	r3, r3, #2
8002348c:	e3530000 	cmp	r3, #0
80023490:	0a00001f 	beq	80023514 <iput+0xbc>
80023494:	e51b3008 	ldr	r3, [fp, #-8]
80023498:	e1d331f6 	ldrsh	r3, [r3, #22]
8002349c:	e3530000 	cmp	r3, #0
800234a0:	1a00001b 	bne	80023514 <iput+0xbc>
800234a4:	e51b3008 	ldr	r3, [fp, #-8]
800234a8:	e593300c 	ldr	r3, [r3, #12]
800234ac:	e2033001 	and	r3, r3, #1
800234b0:	e3530000 	cmp	r3, #0
800234b4:	0a000001 	beq	800234c0 <iput+0x68>
800234b8:	e59f0080 	ldr	r0, [pc, #128]	@ 80023540 <iput+0xe8>
800234bc:	ebfff992 	bl	80021b0c <panic>
800234c0:	e51b3008 	ldr	r3, [fp, #-8]
800234c4:	e593300c 	ldr	r3, [r3, #12]
800234c8:	e3832001 	orr	r2, r3, #1
800234cc:	e51b3008 	ldr	r3, [fp, #-8]
800234d0:	e583200c 	str	r2, [r3, #12]
800234d4:	e59f0060 	ldr	r0, [pc, #96]	@ 8002353c <iput+0xe4>
800234d8:	eb000a9d 	bl	80025f54 <release>
800234dc:	e51b0008 	ldr	r0, [fp, #-8]
800234e0:	eb00007f 	bl	800236e4 <itrunc>
800234e4:	e51b3008 	ldr	r3, [fp, #-8]
800234e8:	e3a02000 	mov	r2, #0
800234ec:	e1c321b0 	strh	r2, [r3, #16]
800234f0:	e51b0008 	ldr	r0, [fp, #-8]
800234f4:	ebfffeb7 	bl	80022fd8 <iupdate>
800234f8:	e59f003c 	ldr	r0, [pc, #60]	@ 8002353c <iput+0xe4>
800234fc:	eb000a89 	bl	80025f28 <acquire>
80023500:	e51b3008 	ldr	r3, [fp, #-8]
80023504:	e3a02000 	mov	r2, #0
80023508:	e583200c 	str	r2, [r3, #12]
8002350c:	e51b0008 	ldr	r0, [fp, #-8]
80023510:	eb0009ad 	bl	80025bcc <wakeup>
80023514:	e51b3008 	ldr	r3, [fp, #-8]
80023518:	e5933008 	ldr	r3, [r3, #8]
8002351c:	e2432001 	sub	r2, r3, #1
80023520:	e51b3008 	ldr	r3, [fp, #-8]
80023524:	e5832008 	str	r2, [r3, #8]
80023528:	e59f000c 	ldr	r0, [pc, #12]	@ 8002353c <iput+0xe4>
8002352c:	eb000a88 	bl	80025f54 <release>
80023530:	e1a00000 	nop			@ (mov r0, r0)
80023534:	e24bd004 	sub	sp, fp, #4
80023538:	e8bd8800 	pop	{fp, pc}
8002353c:	800ac6f4 	.word	0x800ac6f4
80023540:	800293a0 	.word	0x800293a0

80023544 <iunlockput>:
80023544:	e92d4800 	push	{fp, lr}
80023548:	e28db004 	add	fp, sp, #4
8002354c:	e24dd008 	sub	sp, sp, #8
80023550:	e50b0008 	str	r0, [fp, #-8]
80023554:	e51b0008 	ldr	r0, [fp, #-8]
80023558:	ebffff9c 	bl	800233d0 <iunlock>
8002355c:	e51b0008 	ldr	r0, [fp, #-8]
80023560:	ebffffbc 	bl	80023458 <iput>
80023564:	e1a00000 	nop			@ (mov r0, r0)
80023568:	e24bd004 	sub	sp, fp, #4
8002356c:	e8bd8800 	pop	{fp, pc}

80023570 <bmap>:
80023570:	e92d4800 	push	{fp, lr}
80023574:	e28db004 	add	fp, sp, #4
80023578:	e24dd018 	sub	sp, sp, #24
8002357c:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
80023580:	e50b101c 	str	r1, [fp, #-28]	@ 0xffffffe4
80023584:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
80023588:	e353000b 	cmp	r3, #11
8002358c:	8a000017 	bhi	800235f0 <bmap+0x80>
80023590:	e51b2018 	ldr	r2, [fp, #-24]	@ 0xffffffe8
80023594:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
80023598:	e2833006 	add	r3, r3, #6
8002359c:	e1a03103 	lsl	r3, r3, #2
800235a0:	e0823003 	add	r3, r2, r3
800235a4:	e5933004 	ldr	r3, [r3, #4]
800235a8:	e50b3008 	str	r3, [fp, #-8]
800235ac:	e51b3008 	ldr	r3, [fp, #-8]
800235b0:	e3530000 	cmp	r3, #0
800235b4:	1a00000b 	bne	800235e8 <bmap+0x78>
800235b8:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
800235bc:	e5933000 	ldr	r3, [r3]
800235c0:	e1a00003 	mov	r0, r3
800235c4:	ebfffd7e 	bl	80022bc4 <balloc>
800235c8:	e50b0008 	str	r0, [fp, #-8]
800235cc:	e51b2018 	ldr	r2, [fp, #-24]	@ 0xffffffe8
800235d0:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
800235d4:	e2833006 	add	r3, r3, #6
800235d8:	e1a03103 	lsl	r3, r3, #2
800235dc:	e0823003 	add	r3, r2, r3
800235e0:	e51b2008 	ldr	r2, [fp, #-8]
800235e4:	e5832004 	str	r2, [r3, #4]
800235e8:	e51b3008 	ldr	r3, [fp, #-8]
800235ec:	ea000038 	b	800236d4 <bmap+0x164>
800235f0:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
800235f4:	e243300c 	sub	r3, r3, #12
800235f8:	e50b301c 	str	r3, [fp, #-28]	@ 0xffffffe4
800235fc:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
80023600:	e353007f 	cmp	r3, #127	@ 0x7f
80023604:	8a000030 	bhi	800236cc <bmap+0x15c>
80023608:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
8002360c:	e593304c 	ldr	r3, [r3, #76]	@ 0x4c
80023610:	e50b3008 	str	r3, [fp, #-8]
80023614:	e51b3008 	ldr	r3, [fp, #-8]
80023618:	e3530000 	cmp	r3, #0
8002361c:	1a000007 	bne	80023640 <bmap+0xd0>
80023620:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80023624:	e5933000 	ldr	r3, [r3]
80023628:	e1a00003 	mov	r0, r3
8002362c:	ebfffd64 	bl	80022bc4 <balloc>
80023630:	e50b0008 	str	r0, [fp, #-8]
80023634:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80023638:	e51b2008 	ldr	r2, [fp, #-8]
8002363c:	e583204c 	str	r2, [r3, #76]	@ 0x4c
80023640:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80023644:	e5933000 	ldr	r3, [r3]
80023648:	e51b1008 	ldr	r1, [fp, #-8]
8002364c:	e1a00003 	mov	r0, r3
80023650:	ebfff52f 	bl	80020b14 <bread>
80023654:	e50b000c 	str	r0, [fp, #-12]
80023658:	e51b300c 	ldr	r3, [fp, #-12]
8002365c:	e2833018 	add	r3, r3, #24
80023660:	e50b3010 	str	r3, [fp, #-16]
80023664:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
80023668:	e1a03103 	lsl	r3, r3, #2
8002366c:	e51b2010 	ldr	r2, [fp, #-16]
80023670:	e0823003 	add	r3, r2, r3
80023674:	e5933000 	ldr	r3, [r3]
80023678:	e50b3008 	str	r3, [fp, #-8]
8002367c:	e51b3008 	ldr	r3, [fp, #-8]
80023680:	e3530000 	cmp	r3, #0
80023684:	1a00000c 	bne	800236bc <bmap+0x14c>
80023688:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
8002368c:	e5933000 	ldr	r3, [r3]
80023690:	e1a00003 	mov	r0, r3
80023694:	ebfffd4a 	bl	80022bc4 <balloc>
80023698:	e50b0008 	str	r0, [fp, #-8]
8002369c:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
800236a0:	e1a03103 	lsl	r3, r3, #2
800236a4:	e51b2010 	ldr	r2, [fp, #-16]
800236a8:	e0823003 	add	r3, r2, r3
800236ac:	e51b2008 	ldr	r2, [fp, #-8]
800236b0:	e5832000 	str	r2, [r3]
800236b4:	e51b000c 	ldr	r0, [fp, #-12]
800236b8:	eb0003b8 	bl	800245a0 <log_write>
800236bc:	e51b000c 	ldr	r0, [fp, #-12]
800236c0:	ebfff53d 	bl	80020bbc <brelse>
800236c4:	e51b3008 	ldr	r3, [fp, #-8]
800236c8:	ea000001 	b	800236d4 <bmap+0x164>
800236cc:	e59f000c 	ldr	r0, [pc, #12]	@ 800236e0 <bmap+0x170>
800236d0:	ebfff90d 	bl	80021b0c <panic>
800236d4:	e1a00003 	mov	r0, r3
800236d8:	e24bd004 	sub	sp, fp, #4
800236dc:	e8bd8800 	pop	{fp, pc}
800236e0:	800293ac 	.word	0x800293ac

800236e4 <itrunc>:
800236e4:	e92d4800 	push	{fp, lr}
800236e8:	e28db004 	add	fp, sp, #4
800236ec:	e24dd018 	sub	sp, sp, #24
800236f0:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
800236f4:	e3a03000 	mov	r3, #0
800236f8:	e50b3008 	str	r3, [fp, #-8]
800236fc:	ea00001c 	b	80023774 <itrunc+0x90>
80023700:	e51b2018 	ldr	r2, [fp, #-24]	@ 0xffffffe8
80023704:	e51b3008 	ldr	r3, [fp, #-8]
80023708:	e2833006 	add	r3, r3, #6
8002370c:	e1a03103 	lsl	r3, r3, #2
80023710:	e0823003 	add	r3, r2, r3
80023714:	e5933004 	ldr	r3, [r3, #4]
80023718:	e3530000 	cmp	r3, #0
8002371c:	0a000011 	beq	80023768 <itrunc+0x84>
80023720:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80023724:	e5933000 	ldr	r3, [r3]
80023728:	e1a00003 	mov	r0, r3
8002372c:	e51b2018 	ldr	r2, [fp, #-24]	@ 0xffffffe8
80023730:	e51b3008 	ldr	r3, [fp, #-8]
80023734:	e2833006 	add	r3, r3, #6
80023738:	e1a03103 	lsl	r3, r3, #2
8002373c:	e0823003 	add	r3, r2, r3
80023740:	e5933004 	ldr	r3, [r3, #4]
80023744:	e1a01003 	mov	r1, r3
80023748:	ebfffd8f 	bl	80022d8c <bfree>
8002374c:	e51b2018 	ldr	r2, [fp, #-24]	@ 0xffffffe8
80023750:	e51b3008 	ldr	r3, [fp, #-8]
80023754:	e2833006 	add	r3, r3, #6
80023758:	e1a03103 	lsl	r3, r3, #2
8002375c:	e0823003 	add	r3, r2, r3
80023760:	e3a02000 	mov	r2, #0
80023764:	e5832004 	str	r2, [r3, #4]
80023768:	e51b3008 	ldr	r3, [fp, #-8]
8002376c:	e2833001 	add	r3, r3, #1
80023770:	e50b3008 	str	r3, [fp, #-8]
80023774:	e51b3008 	ldr	r3, [fp, #-8]
80023778:	e353000b 	cmp	r3, #11
8002377c:	daffffdf 	ble	80023700 <itrunc+0x1c>
80023780:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80023784:	e593304c 	ldr	r3, [r3, #76]	@ 0x4c
80023788:	e3530000 	cmp	r3, #0
8002378c:	0a000031 	beq	80023858 <itrunc+0x174>
80023790:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80023794:	e5932000 	ldr	r2, [r3]
80023798:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
8002379c:	e593304c 	ldr	r3, [r3, #76]	@ 0x4c
800237a0:	e1a01003 	mov	r1, r3
800237a4:	e1a00002 	mov	r0, r2
800237a8:	ebfff4d9 	bl	80020b14 <bread>
800237ac:	e50b0010 	str	r0, [fp, #-16]
800237b0:	e51b3010 	ldr	r3, [fp, #-16]
800237b4:	e2833018 	add	r3, r3, #24
800237b8:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
800237bc:	e3a03000 	mov	r3, #0
800237c0:	e50b300c 	str	r3, [fp, #-12]
800237c4:	ea000013 	b	80023818 <itrunc+0x134>
800237c8:	e51b300c 	ldr	r3, [fp, #-12]
800237cc:	e1a03103 	lsl	r3, r3, #2
800237d0:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
800237d4:	e0823003 	add	r3, r2, r3
800237d8:	e5933000 	ldr	r3, [r3]
800237dc:	e3530000 	cmp	r3, #0
800237e0:	0a000009 	beq	8002380c <itrunc+0x128>
800237e4:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
800237e8:	e5933000 	ldr	r3, [r3]
800237ec:	e1a00003 	mov	r0, r3
800237f0:	e51b300c 	ldr	r3, [fp, #-12]
800237f4:	e1a03103 	lsl	r3, r3, #2
800237f8:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
800237fc:	e0823003 	add	r3, r2, r3
80023800:	e5933000 	ldr	r3, [r3]
80023804:	e1a01003 	mov	r1, r3
80023808:	ebfffd5f 	bl	80022d8c <bfree>
8002380c:	e51b300c 	ldr	r3, [fp, #-12]
80023810:	e2833001 	add	r3, r3, #1
80023814:	e50b300c 	str	r3, [fp, #-12]
80023818:	e51b300c 	ldr	r3, [fp, #-12]
8002381c:	e353007f 	cmp	r3, #127	@ 0x7f
80023820:	9affffe8 	bls	800237c8 <itrunc+0xe4>
80023824:	e51b0010 	ldr	r0, [fp, #-16]
80023828:	ebfff4e3 	bl	80020bbc <brelse>
8002382c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80023830:	e5933000 	ldr	r3, [r3]
80023834:	e1a02003 	mov	r2, r3
80023838:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
8002383c:	e593304c 	ldr	r3, [r3, #76]	@ 0x4c
80023840:	e1a01003 	mov	r1, r3
80023844:	e1a00002 	mov	r0, r2
80023848:	ebfffd4f 	bl	80022d8c <bfree>
8002384c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80023850:	e3a02000 	mov	r2, #0
80023854:	e583204c 	str	r2, [r3, #76]	@ 0x4c
80023858:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
8002385c:	e3a02000 	mov	r2, #0
80023860:	e5832018 	str	r2, [r3, #24]
80023864:	e51b0018 	ldr	r0, [fp, #-24]	@ 0xffffffe8
80023868:	ebfffdda 	bl	80022fd8 <iupdate>
8002386c:	e1a00000 	nop			@ (mov r0, r0)
80023870:	e24bd004 	sub	sp, fp, #4
80023874:	e8bd8800 	pop	{fp, pc}

80023878 <stati>:
80023878:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
8002387c:	e28db000 	add	fp, sp, #0
80023880:	e24dd00c 	sub	sp, sp, #12
80023884:	e50b0008 	str	r0, [fp, #-8]
80023888:	e50b100c 	str	r1, [fp, #-12]
8002388c:	e51b3008 	ldr	r3, [fp, #-8]
80023890:	e5933000 	ldr	r3, [r3]
80023894:	e1a02003 	mov	r2, r3
80023898:	e51b300c 	ldr	r3, [fp, #-12]
8002389c:	e5832004 	str	r2, [r3, #4]
800238a0:	e51b3008 	ldr	r3, [fp, #-8]
800238a4:	e5932004 	ldr	r2, [r3, #4]
800238a8:	e51b300c 	ldr	r3, [fp, #-12]
800238ac:	e5832008 	str	r2, [r3, #8]
800238b0:	e51b3008 	ldr	r3, [fp, #-8]
800238b4:	e1d321f0 	ldrsh	r2, [r3, #16]
800238b8:	e51b300c 	ldr	r3, [fp, #-12]
800238bc:	e1c320b0 	strh	r2, [r3]
800238c0:	e51b3008 	ldr	r3, [fp, #-8]
800238c4:	e1d321f6 	ldrsh	r2, [r3, #22]
800238c8:	e51b300c 	ldr	r3, [fp, #-12]
800238cc:	e1c320bc 	strh	r2, [r3, #12]
800238d0:	e51b3008 	ldr	r3, [fp, #-8]
800238d4:	e5932018 	ldr	r2, [r3, #24]
800238d8:	e51b300c 	ldr	r3, [fp, #-12]
800238dc:	e5832010 	str	r2, [r3, #16]
800238e0:	e1a00000 	nop			@ (mov r0, r0)
800238e4:	e28bd000 	add	sp, fp, #0
800238e8:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
800238ec:	e12fff1e 	bx	lr

800238f0 <readi>:
800238f0:	e92d4810 	push	{r4, fp, lr}
800238f4:	e28db008 	add	fp, sp, #8
800238f8:	e24dd024 	sub	sp, sp, #36	@ 0x24
800238fc:	e50b0020 	str	r0, [fp, #-32]	@ 0xffffffe0
80023900:	e50b1024 	str	r1, [fp, #-36]	@ 0xffffffdc
80023904:	e50b2028 	str	r2, [fp, #-40]	@ 0xffffffd8
80023908:	e50b302c 	str	r3, [fp, #-44]	@ 0xffffffd4
8002390c:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
80023910:	e1d331f0 	ldrsh	r3, [r3, #16]
80023914:	e3530003 	cmp	r3, #3
80023918:	1a00001b 	bne	8002398c <readi+0x9c>
8002391c:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
80023920:	e1d331f2 	ldrsh	r3, [r3, #18]
80023924:	e3530000 	cmp	r3, #0
80023928:	ba00000a 	blt	80023958 <readi+0x68>
8002392c:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
80023930:	e1d331f2 	ldrsh	r3, [r3, #18]
80023934:	e3530009 	cmp	r3, #9
80023938:	ca000006 	bgt	80023958 <readi+0x68>
8002393c:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
80023940:	e1d331f2 	ldrsh	r3, [r3, #18]
80023944:	e1a02003 	mov	r2, r3
80023948:	e59f3188 	ldr	r3, [pc, #392]	@ 80023ad8 <readi+0x1e8>
8002394c:	e7933182 	ldr	r3, [r3, r2, lsl #3]
80023950:	e3530000 	cmp	r3, #0
80023954:	1a000001 	bne	80023960 <readi+0x70>
80023958:	e3e03000 	mvn	r3, #0
8002395c:	ea00005a 	b	80023acc <readi+0x1dc>
80023960:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
80023964:	e1d331f2 	ldrsh	r3, [r3, #18]
80023968:	e1a02003 	mov	r2, r3
8002396c:	e59f3164 	ldr	r3, [pc, #356]	@ 80023ad8 <readi+0x1e8>
80023970:	e7933182 	ldr	r3, [r3, r2, lsl #3]
80023974:	e51b202c 	ldr	r2, [fp, #-44]	@ 0xffffffd4
80023978:	e51b1024 	ldr	r1, [fp, #-36]	@ 0xffffffdc
8002397c:	e51b0020 	ldr	r0, [fp, #-32]	@ 0xffffffe0
80023980:	e12fff33 	blx	r3
80023984:	e1a03000 	mov	r3, r0
80023988:	ea00004f 	b	80023acc <readi+0x1dc>
8002398c:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
80023990:	e5933018 	ldr	r3, [r3, #24]
80023994:	e51b2028 	ldr	r2, [fp, #-40]	@ 0xffffffd8
80023998:	e1520003 	cmp	r2, r3
8002399c:	8a000005 	bhi	800239b8 <readi+0xc8>
800239a0:	e51b2028 	ldr	r2, [fp, #-40]	@ 0xffffffd8
800239a4:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
800239a8:	e0823003 	add	r3, r2, r3
800239ac:	e51b2028 	ldr	r2, [fp, #-40]	@ 0xffffffd8
800239b0:	e1520003 	cmp	r2, r3
800239b4:	9a000001 	bls	800239c0 <readi+0xd0>
800239b8:	e3e03000 	mvn	r3, #0
800239bc:	ea000042 	b	80023acc <readi+0x1dc>
800239c0:	e51b2028 	ldr	r2, [fp, #-40]	@ 0xffffffd8
800239c4:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
800239c8:	e0822003 	add	r2, r2, r3
800239cc:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
800239d0:	e5933018 	ldr	r3, [r3, #24]
800239d4:	e1520003 	cmp	r2, r3
800239d8:	9a000004 	bls	800239f0 <readi+0x100>
800239dc:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
800239e0:	e5932018 	ldr	r2, [r3, #24]
800239e4:	e51b3028 	ldr	r3, [fp, #-40]	@ 0xffffffd8
800239e8:	e0423003 	sub	r3, r2, r3
800239ec:	e50b302c 	str	r3, [fp, #-44]	@ 0xffffffd4
800239f0:	e3a03000 	mov	r3, #0
800239f4:	e50b3010 	str	r3, [fp, #-16]
800239f8:	ea00002e 	b	80023ab8 <readi+0x1c8>
800239fc:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
80023a00:	e5934000 	ldr	r4, [r3]
80023a04:	e51b3028 	ldr	r3, [fp, #-40]	@ 0xffffffd8
80023a08:	e1a034a3 	lsr	r3, r3, #9
80023a0c:	e1a01003 	mov	r1, r3
80023a10:	e51b0020 	ldr	r0, [fp, #-32]	@ 0xffffffe0
80023a14:	ebfffed5 	bl	80023570 <bmap>
80023a18:	e1a03000 	mov	r3, r0
80023a1c:	e1a01003 	mov	r1, r3
80023a20:	e1a00004 	mov	r0, r4
80023a24:	ebfff43a 	bl	80020b14 <bread>
80023a28:	e50b0014 	str	r0, [fp, #-20]	@ 0xffffffec
80023a2c:	e51b3028 	ldr	r3, [fp, #-40]	@ 0xffffffd8
80023a30:	e1a03b83 	lsl	r3, r3, #23
80023a34:	e1a03ba3 	lsr	r3, r3, #23
80023a38:	e2632c02 	rsb	r2, r3, #512	@ 0x200
80023a3c:	e51b102c 	ldr	r1, [fp, #-44]	@ 0xffffffd4
80023a40:	e51b3010 	ldr	r3, [fp, #-16]
80023a44:	e0413003 	sub	r3, r1, r3
80023a48:	e1520003 	cmp	r2, r3
80023a4c:	31a03002 	movcc	r3, r2
80023a50:	21a03003 	movcs	r3, r3
80023a54:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
80023a58:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
80023a5c:	e2832018 	add	r2, r3, #24
80023a60:	e51b3028 	ldr	r3, [fp, #-40]	@ 0xffffffd8
80023a64:	e1a03b83 	lsl	r3, r3, #23
80023a68:	e1a03ba3 	lsr	r3, r3, #23
80023a6c:	e0823003 	add	r3, r2, r3
80023a70:	e51b2018 	ldr	r2, [fp, #-24]	@ 0xffffffe8
80023a74:	e1a01003 	mov	r1, r3
80023a78:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
80023a7c:	ebfff1d1 	bl	800201c8 <memmove>
80023a80:	e51b0014 	ldr	r0, [fp, #-20]	@ 0xffffffec
80023a84:	ebfff44c 	bl	80020bbc <brelse>
80023a88:	e51b2010 	ldr	r2, [fp, #-16]
80023a8c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80023a90:	e0823003 	add	r3, r2, r3
80023a94:	e50b3010 	str	r3, [fp, #-16]
80023a98:	e51b2028 	ldr	r2, [fp, #-40]	@ 0xffffffd8
80023a9c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80023aa0:	e0823003 	add	r3, r2, r3
80023aa4:	e50b3028 	str	r3, [fp, #-40]	@ 0xffffffd8
80023aa8:	e51b2024 	ldr	r2, [fp, #-36]	@ 0xffffffdc
80023aac:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80023ab0:	e0823003 	add	r3, r2, r3
80023ab4:	e50b3024 	str	r3, [fp, #-36]	@ 0xffffffdc
80023ab8:	e51b2010 	ldr	r2, [fp, #-16]
80023abc:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
80023ac0:	e1520003 	cmp	r2, r3
80023ac4:	3affffcc 	bcc	800239fc <readi+0x10c>
80023ac8:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
80023acc:	e1a00003 	mov	r0, r3
80023ad0:	e24bd008 	sub	sp, fp, #8
80023ad4:	e8bd8810 	pop	{r4, fp, pc}
80023ad8:	800abd10 	.word	0x800abd10

80023adc <writei>:
80023adc:	e92d4810 	push	{r4, fp, lr}
80023ae0:	e28db008 	add	fp, sp, #8
80023ae4:	e24dd024 	sub	sp, sp, #36	@ 0x24
80023ae8:	e50b0020 	str	r0, [fp, #-32]	@ 0xffffffe0
80023aec:	e50b1024 	str	r1, [fp, #-36]	@ 0xffffffdc
80023af0:	e50b2028 	str	r2, [fp, #-40]	@ 0xffffffd8
80023af4:	e50b302c 	str	r3, [fp, #-44]	@ 0xffffffd4
80023af8:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
80023afc:	e1d331f0 	ldrsh	r3, [r3, #16]
80023b00:	e3530003 	cmp	r3, #3
80023b04:	1a00001d 	bne	80023b80 <writei+0xa4>
80023b08:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
80023b0c:	e1d331f2 	ldrsh	r3, [r3, #18]
80023b10:	e3530000 	cmp	r3, #0
80023b14:	ba00000b 	blt	80023b48 <writei+0x6c>
80023b18:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
80023b1c:	e1d331f2 	ldrsh	r3, [r3, #18]
80023b20:	e3530009 	cmp	r3, #9
80023b24:	ca000007 	bgt	80023b48 <writei+0x6c>
80023b28:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
80023b2c:	e1d331f2 	ldrsh	r3, [r3, #18]
80023b30:	e59f21bc 	ldr	r2, [pc, #444]	@ 80023cf4 <writei+0x218>
80023b34:	e1a03183 	lsl	r3, r3, #3
80023b38:	e0823003 	add	r3, r2, r3
80023b3c:	e5933004 	ldr	r3, [r3, #4]
80023b40:	e3530000 	cmp	r3, #0
80023b44:	1a000001 	bne	80023b50 <writei+0x74>
80023b48:	e3e03000 	mvn	r3, #0
80023b4c:	ea000065 	b	80023ce8 <writei+0x20c>
80023b50:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
80023b54:	e1d331f2 	ldrsh	r3, [r3, #18]
80023b58:	e59f2194 	ldr	r2, [pc, #404]	@ 80023cf4 <writei+0x218>
80023b5c:	e1a03183 	lsl	r3, r3, #3
80023b60:	e0823003 	add	r3, r2, r3
80023b64:	e5933004 	ldr	r3, [r3, #4]
80023b68:	e51b202c 	ldr	r2, [fp, #-44]	@ 0xffffffd4
80023b6c:	e51b1024 	ldr	r1, [fp, #-36]	@ 0xffffffdc
80023b70:	e51b0020 	ldr	r0, [fp, #-32]	@ 0xffffffe0
80023b74:	e12fff33 	blx	r3
80023b78:	e1a03000 	mov	r3, r0
80023b7c:	ea000059 	b	80023ce8 <writei+0x20c>
80023b80:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
80023b84:	e5933018 	ldr	r3, [r3, #24]
80023b88:	e51b2028 	ldr	r2, [fp, #-40]	@ 0xffffffd8
80023b8c:	e1520003 	cmp	r2, r3
80023b90:	8a000005 	bhi	80023bac <writei+0xd0>
80023b94:	e51b2028 	ldr	r2, [fp, #-40]	@ 0xffffffd8
80023b98:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
80023b9c:	e0823003 	add	r3, r2, r3
80023ba0:	e51b2028 	ldr	r2, [fp, #-40]	@ 0xffffffd8
80023ba4:	e1520003 	cmp	r2, r3
80023ba8:	9a000001 	bls	80023bb4 <writei+0xd8>
80023bac:	e3e03000 	mvn	r3, #0
80023bb0:	ea00004c 	b	80023ce8 <writei+0x20c>
80023bb4:	e51b2028 	ldr	r2, [fp, #-40]	@ 0xffffffd8
80023bb8:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
80023bbc:	e0823003 	add	r3, r2, r3
80023bc0:	e3530b46 	cmp	r3, #71680	@ 0x11800
80023bc4:	9a000001 	bls	80023bd0 <writei+0xf4>
80023bc8:	e3e03000 	mvn	r3, #0
80023bcc:	ea000045 	b	80023ce8 <writei+0x20c>
80023bd0:	e3a03000 	mov	r3, #0
80023bd4:	e50b3010 	str	r3, [fp, #-16]
80023bd8:	ea000030 	b	80023ca0 <writei+0x1c4>
80023bdc:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
80023be0:	e5934000 	ldr	r4, [r3]
80023be4:	e51b3028 	ldr	r3, [fp, #-40]	@ 0xffffffd8
80023be8:	e1a034a3 	lsr	r3, r3, #9
80023bec:	e1a01003 	mov	r1, r3
80023bf0:	e51b0020 	ldr	r0, [fp, #-32]	@ 0xffffffe0
80023bf4:	ebfffe5d 	bl	80023570 <bmap>
80023bf8:	e1a03000 	mov	r3, r0
80023bfc:	e1a01003 	mov	r1, r3
80023c00:	e1a00004 	mov	r0, r4
80023c04:	ebfff3c2 	bl	80020b14 <bread>
80023c08:	e50b0014 	str	r0, [fp, #-20]	@ 0xffffffec
80023c0c:	e51b3028 	ldr	r3, [fp, #-40]	@ 0xffffffd8
80023c10:	e1a03b83 	lsl	r3, r3, #23
80023c14:	e1a03ba3 	lsr	r3, r3, #23
80023c18:	e2632c02 	rsb	r2, r3, #512	@ 0x200
80023c1c:	e51b102c 	ldr	r1, [fp, #-44]	@ 0xffffffd4
80023c20:	e51b3010 	ldr	r3, [fp, #-16]
80023c24:	e0413003 	sub	r3, r1, r3
80023c28:	e1520003 	cmp	r2, r3
80023c2c:	31a03002 	movcc	r3, r2
80023c30:	21a03003 	movcs	r3, r3
80023c34:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
80023c38:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
80023c3c:	e2832018 	add	r2, r3, #24
80023c40:	e51b3028 	ldr	r3, [fp, #-40]	@ 0xffffffd8
80023c44:	e1a03b83 	lsl	r3, r3, #23
80023c48:	e1a03ba3 	lsr	r3, r3, #23
80023c4c:	e0823003 	add	r3, r2, r3
80023c50:	e51b2018 	ldr	r2, [fp, #-24]	@ 0xffffffe8
80023c54:	e51b1024 	ldr	r1, [fp, #-36]	@ 0xffffffdc
80023c58:	e1a00003 	mov	r0, r3
80023c5c:	ebfff159 	bl	800201c8 <memmove>
80023c60:	e51b0014 	ldr	r0, [fp, #-20]	@ 0xffffffec
80023c64:	eb00024d 	bl	800245a0 <log_write>
80023c68:	e51b0014 	ldr	r0, [fp, #-20]	@ 0xffffffec
80023c6c:	ebfff3d2 	bl	80020bbc <brelse>
80023c70:	e51b2010 	ldr	r2, [fp, #-16]
80023c74:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80023c78:	e0823003 	add	r3, r2, r3
80023c7c:	e50b3010 	str	r3, [fp, #-16]
80023c80:	e51b2028 	ldr	r2, [fp, #-40]	@ 0xffffffd8
80023c84:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80023c88:	e0823003 	add	r3, r2, r3
80023c8c:	e50b3028 	str	r3, [fp, #-40]	@ 0xffffffd8
80023c90:	e51b2024 	ldr	r2, [fp, #-36]	@ 0xffffffdc
80023c94:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80023c98:	e0823003 	add	r3, r2, r3
80023c9c:	e50b3024 	str	r3, [fp, #-36]	@ 0xffffffdc
80023ca0:	e51b2010 	ldr	r2, [fp, #-16]
80023ca4:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
80023ca8:	e1520003 	cmp	r2, r3
80023cac:	3affffca 	bcc	80023bdc <writei+0x100>
80023cb0:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
80023cb4:	e3530000 	cmp	r3, #0
80023cb8:	0a000009 	beq	80023ce4 <writei+0x208>
80023cbc:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
80023cc0:	e5933018 	ldr	r3, [r3, #24]
80023cc4:	e51b2028 	ldr	r2, [fp, #-40]	@ 0xffffffd8
80023cc8:	e1520003 	cmp	r2, r3
80023ccc:	9a000004 	bls	80023ce4 <writei+0x208>
80023cd0:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
80023cd4:	e51b2028 	ldr	r2, [fp, #-40]	@ 0xffffffd8
80023cd8:	e5832018 	str	r2, [r3, #24]
80023cdc:	e51b0020 	ldr	r0, [fp, #-32]	@ 0xffffffe0
80023ce0:	ebfffcbc 	bl	80022fd8 <iupdate>
80023ce4:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
80023ce8:	e1a00003 	mov	r0, r3
80023cec:	e24bd008 	sub	sp, fp, #8
80023cf0:	e8bd8810 	pop	{r4, fp, pc}
80023cf4:	800abd10 	.word	0x800abd10

80023cf8 <namecmp>:
80023cf8:	e92d4800 	push	{fp, lr}
80023cfc:	e28db004 	add	fp, sp, #4
80023d00:	e24dd008 	sub	sp, sp, #8
80023d04:	e50b0008 	str	r0, [fp, #-8]
80023d08:	e50b100c 	str	r1, [fp, #-12]
80023d0c:	e3a0200e 	mov	r2, #14
80023d10:	e51b100c 	ldr	r1, [fp, #-12]
80023d14:	e51b0008 	ldr	r0, [fp, #-8]
80023d18:	ebfff177 	bl	800202fc <strncmp>
80023d1c:	e1a03000 	mov	r3, r0
80023d20:	e1a00003 	mov	r0, r3
80023d24:	e24bd004 	sub	sp, fp, #4
80023d28:	e8bd8800 	pop	{fp, pc}

80023d2c <dirlookup>:
80023d2c:	e92d4800 	push	{fp, lr}
80023d30:	e28db004 	add	fp, sp, #4
80023d34:	e24dd028 	sub	sp, sp, #40	@ 0x28
80023d38:	e50b0020 	str	r0, [fp, #-32]	@ 0xffffffe0
80023d3c:	e50b1024 	str	r1, [fp, #-36]	@ 0xffffffdc
80023d40:	e50b2028 	str	r2, [fp, #-40]	@ 0xffffffd8
80023d44:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
80023d48:	e1d331f0 	ldrsh	r3, [r3, #16]
80023d4c:	e3530001 	cmp	r3, #1
80023d50:	0a000001 	beq	80023d5c <dirlookup+0x30>
80023d54:	e59f00d0 	ldr	r0, [pc, #208]	@ 80023e2c <dirlookup+0x100>
80023d58:	ebfff76b 	bl	80021b0c <panic>
80023d5c:	e3a03000 	mov	r3, #0
80023d60:	e50b3008 	str	r3, [fp, #-8]
80023d64:	ea000027 	b	80023e08 <dirlookup+0xdc>
80023d68:	e24b101c 	sub	r1, fp, #28
80023d6c:	e3a03010 	mov	r3, #16
80023d70:	e51b2008 	ldr	r2, [fp, #-8]
80023d74:	e51b0020 	ldr	r0, [fp, #-32]	@ 0xffffffe0
80023d78:	ebfffedc 	bl	800238f0 <readi>
80023d7c:	e1a03000 	mov	r3, r0
80023d80:	e3530010 	cmp	r3, #16
80023d84:	0a000001 	beq	80023d90 <dirlookup+0x64>
80023d88:	e59f00a0 	ldr	r0, [pc, #160]	@ 80023e30 <dirlookup+0x104>
80023d8c:	ebfff75e 	bl	80021b0c <panic>
80023d90:	e15b31bc 	ldrh	r3, [fp, #-28]	@ 0xffffffe4
80023d94:	e3530000 	cmp	r3, #0
80023d98:	0a000016 	beq	80023df8 <dirlookup+0xcc>
80023d9c:	e24b301c 	sub	r3, fp, #28
80023da0:	e2833002 	add	r3, r3, #2
80023da4:	e1a01003 	mov	r1, r3
80023da8:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
80023dac:	ebffffd1 	bl	80023cf8 <namecmp>
80023db0:	e1a03000 	mov	r3, r0
80023db4:	e3530000 	cmp	r3, #0
80023db8:	1a00000f 	bne	80023dfc <dirlookup+0xd0>
80023dbc:	e51b3028 	ldr	r3, [fp, #-40]	@ 0xffffffd8
80023dc0:	e3530000 	cmp	r3, #0
80023dc4:	0a000002 	beq	80023dd4 <dirlookup+0xa8>
80023dc8:	e51b3028 	ldr	r3, [fp, #-40]	@ 0xffffffd8
80023dcc:	e51b2008 	ldr	r2, [fp, #-8]
80023dd0:	e5832000 	str	r2, [r3]
80023dd4:	e15b31bc 	ldrh	r3, [fp, #-28]	@ 0xffffffe4
80023dd8:	e50b300c 	str	r3, [fp, #-12]
80023ddc:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
80023de0:	e5933000 	ldr	r3, [r3]
80023de4:	e51b100c 	ldr	r1, [fp, #-12]
80023de8:	e1a00003 	mov	r0, r3
80023dec:	ebfffcb1 	bl	800230b8 <iget>
80023df0:	e1a03000 	mov	r3, r0
80023df4:	ea000009 	b	80023e20 <dirlookup+0xf4>
80023df8:	e1a00000 	nop			@ (mov r0, r0)
80023dfc:	e51b3008 	ldr	r3, [fp, #-8]
80023e00:	e2833010 	add	r3, r3, #16
80023e04:	e50b3008 	str	r3, [fp, #-8]
80023e08:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
80023e0c:	e5933018 	ldr	r3, [r3, #24]
80023e10:	e51b2008 	ldr	r2, [fp, #-8]
80023e14:	e1520003 	cmp	r2, r3
80023e18:	3affffd2 	bcc	80023d68 <dirlookup+0x3c>
80023e1c:	e3a03000 	mov	r3, #0
80023e20:	e1a00003 	mov	r0, r3
80023e24:	e24bd004 	sub	sp, fp, #4
80023e28:	e8bd8800 	pop	{fp, pc}
80023e2c:	800293c0 	.word	0x800293c0
80023e30:	800293d4 	.word	0x800293d4

80023e34 <dirlink>:
80023e34:	e92d4800 	push	{fp, lr}
80023e38:	e28db004 	add	fp, sp, #4
80023e3c:	e24dd028 	sub	sp, sp, #40	@ 0x28
80023e40:	e50b0020 	str	r0, [fp, #-32]	@ 0xffffffe0
80023e44:	e50b1024 	str	r1, [fp, #-36]	@ 0xffffffdc
80023e48:	e50b2028 	str	r2, [fp, #-40]	@ 0xffffffd8
80023e4c:	e3a02000 	mov	r2, #0
80023e50:	e51b1024 	ldr	r1, [fp, #-36]	@ 0xffffffdc
80023e54:	e51b0020 	ldr	r0, [fp, #-32]	@ 0xffffffe0
80023e58:	ebffffb3 	bl	80023d2c <dirlookup>
80023e5c:	e50b000c 	str	r0, [fp, #-12]
80023e60:	e51b300c 	ldr	r3, [fp, #-12]
80023e64:	e3530000 	cmp	r3, #0
80023e68:	0a000003 	beq	80023e7c <dirlink+0x48>
80023e6c:	e51b000c 	ldr	r0, [fp, #-12]
80023e70:	ebfffd78 	bl	80023458 <iput>
80023e74:	e3e03000 	mvn	r3, #0
80023e78:	ea00002d 	b	80023f34 <dirlink+0x100>
80023e7c:	e3a03000 	mov	r3, #0
80023e80:	e50b3008 	str	r3, [fp, #-8]
80023e84:	ea00000f 	b	80023ec8 <dirlink+0x94>
80023e88:	e51b2008 	ldr	r2, [fp, #-8]
80023e8c:	e24b101c 	sub	r1, fp, #28
80023e90:	e3a03010 	mov	r3, #16
80023e94:	e51b0020 	ldr	r0, [fp, #-32]	@ 0xffffffe0
80023e98:	ebfffe94 	bl	800238f0 <readi>
80023e9c:	e1a03000 	mov	r3, r0
80023ea0:	e3530010 	cmp	r3, #16
80023ea4:	0a000001 	beq	80023eb0 <dirlink+0x7c>
80023ea8:	e59f0090 	ldr	r0, [pc, #144]	@ 80023f40 <dirlink+0x10c>
80023eac:	ebfff716 	bl	80021b0c <panic>
80023eb0:	e15b31bc 	ldrh	r3, [fp, #-28]	@ 0xffffffe4
80023eb4:	e3530000 	cmp	r3, #0
80023eb8:	0a000008 	beq	80023ee0 <dirlink+0xac>
80023ebc:	e51b3008 	ldr	r3, [fp, #-8]
80023ec0:	e2833010 	add	r3, r3, #16
80023ec4:	e50b3008 	str	r3, [fp, #-8]
80023ec8:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
80023ecc:	e5932018 	ldr	r2, [r3, #24]
80023ed0:	e51b3008 	ldr	r3, [fp, #-8]
80023ed4:	e1520003 	cmp	r2, r3
80023ed8:	8affffea 	bhi	80023e88 <dirlink+0x54>
80023edc:	ea000000 	b	80023ee4 <dirlink+0xb0>
80023ee0:	e1a00000 	nop			@ (mov r0, r0)
80023ee4:	e24b301c 	sub	r3, fp, #28
80023ee8:	e2833002 	add	r3, r3, #2
80023eec:	e3a0200e 	mov	r2, #14
80023ef0:	e51b1024 	ldr	r1, [fp, #-36]	@ 0xffffffdc
80023ef4:	e1a00003 	mov	r0, r3
80023ef8:	ebfff12b 	bl	800203ac <strncpy>
80023efc:	e51b3028 	ldr	r3, [fp, #-40]	@ 0xffffffd8
80023f00:	e6ff3073 	uxth	r3, r3
80023f04:	e14b31bc 	strh	r3, [fp, #-28]	@ 0xffffffe4
80023f08:	e51b2008 	ldr	r2, [fp, #-8]
80023f0c:	e24b101c 	sub	r1, fp, #28
80023f10:	e3a03010 	mov	r3, #16
80023f14:	e51b0020 	ldr	r0, [fp, #-32]	@ 0xffffffe0
80023f18:	ebfffeef 	bl	80023adc <writei>
80023f1c:	e1a03000 	mov	r3, r0
80023f20:	e3530010 	cmp	r3, #16
80023f24:	0a000001 	beq	80023f30 <dirlink+0xfc>
80023f28:	e59f0014 	ldr	r0, [pc, #20]	@ 80023f44 <dirlink+0x110>
80023f2c:	ebfff6f6 	bl	80021b0c <panic>
80023f30:	e3a03000 	mov	r3, #0
80023f34:	e1a00003 	mov	r0, r3
80023f38:	e24bd004 	sub	sp, fp, #4
80023f3c:	e8bd8800 	pop	{fp, pc}
80023f40:	800293d4 	.word	0x800293d4
80023f44:	800293e4 	.word	0x800293e4

80023f48 <skipelem>:
80023f48:	e92d4800 	push	{fp, lr}
80023f4c:	e28db004 	add	fp, sp, #4
80023f50:	e24dd010 	sub	sp, sp, #16
80023f54:	e50b0010 	str	r0, [fp, #-16]
80023f58:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
80023f5c:	ea000002 	b	80023f6c <skipelem+0x24>
80023f60:	e51b3010 	ldr	r3, [fp, #-16]
80023f64:	e2833001 	add	r3, r3, #1
80023f68:	e50b3010 	str	r3, [fp, #-16]
80023f6c:	e51b3010 	ldr	r3, [fp, #-16]
80023f70:	e5d33000 	ldrb	r3, [r3]
80023f74:	e353002f 	cmp	r3, #47	@ 0x2f
80023f78:	0afffff8 	beq	80023f60 <skipelem+0x18>
80023f7c:	e51b3010 	ldr	r3, [fp, #-16]
80023f80:	e5d33000 	ldrb	r3, [r3]
80023f84:	e3530000 	cmp	r3, #0
80023f88:	1a000001 	bne	80023f94 <skipelem+0x4c>
80023f8c:	e3a03000 	mov	r3, #0
80023f90:	ea00002c 	b	80024048 <skipelem+0x100>
80023f94:	e51b3010 	ldr	r3, [fp, #-16]
80023f98:	e50b3008 	str	r3, [fp, #-8]
80023f9c:	ea000002 	b	80023fac <skipelem+0x64>
80023fa0:	e51b3010 	ldr	r3, [fp, #-16]
80023fa4:	e2833001 	add	r3, r3, #1
80023fa8:	e50b3010 	str	r3, [fp, #-16]
80023fac:	e51b3010 	ldr	r3, [fp, #-16]
80023fb0:	e5d33000 	ldrb	r3, [r3]
80023fb4:	e353002f 	cmp	r3, #47	@ 0x2f
80023fb8:	0a000003 	beq	80023fcc <skipelem+0x84>
80023fbc:	e51b3010 	ldr	r3, [fp, #-16]
80023fc0:	e5d33000 	ldrb	r3, [r3]
80023fc4:	e3530000 	cmp	r3, #0
80023fc8:	1afffff4 	bne	80023fa0 <skipelem+0x58>
80023fcc:	e51b2010 	ldr	r2, [fp, #-16]
80023fd0:	e51b3008 	ldr	r3, [fp, #-8]
80023fd4:	e0423003 	sub	r3, r2, r3
80023fd8:	e50b300c 	str	r3, [fp, #-12]
80023fdc:	e51b300c 	ldr	r3, [fp, #-12]
80023fe0:	e353000d 	cmp	r3, #13
80023fe4:	da000004 	ble	80023ffc <skipelem+0xb4>
80023fe8:	e3a0200e 	mov	r2, #14
80023fec:	e51b1008 	ldr	r1, [fp, #-8]
80023ff0:	e51b0014 	ldr	r0, [fp, #-20]	@ 0xffffffec
80023ff4:	ebfff073 	bl	800201c8 <memmove>
80023ff8:	ea00000d 	b	80024034 <skipelem+0xec>
80023ffc:	e51b300c 	ldr	r3, [fp, #-12]
80024000:	e1a02003 	mov	r2, r3
80024004:	e51b1008 	ldr	r1, [fp, #-8]
80024008:	e51b0014 	ldr	r0, [fp, #-20]	@ 0xffffffec
8002400c:	ebfff06d 	bl	800201c8 <memmove>
80024010:	e51b300c 	ldr	r3, [fp, #-12]
80024014:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
80024018:	e0823003 	add	r3, r2, r3
8002401c:	e3a02000 	mov	r2, #0
80024020:	e5c32000 	strb	r2, [r3]
80024024:	ea000002 	b	80024034 <skipelem+0xec>
80024028:	e51b3010 	ldr	r3, [fp, #-16]
8002402c:	e2833001 	add	r3, r3, #1
80024030:	e50b3010 	str	r3, [fp, #-16]
80024034:	e51b3010 	ldr	r3, [fp, #-16]
80024038:	e5d33000 	ldrb	r3, [r3]
8002403c:	e353002f 	cmp	r3, #47	@ 0x2f
80024040:	0afffff8 	beq	80024028 <skipelem+0xe0>
80024044:	e51b3010 	ldr	r3, [fp, #-16]
80024048:	e1a00003 	mov	r0, r3
8002404c:	e24bd004 	sub	sp, fp, #4
80024050:	e8bd8800 	pop	{fp, pc}

80024054 <namex>:
80024054:	e92d4800 	push	{fp, lr}
80024058:	e28db004 	add	fp, sp, #4
8002405c:	e24dd018 	sub	sp, sp, #24
80024060:	e50b0010 	str	r0, [fp, #-16]
80024064:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
80024068:	e50b2018 	str	r2, [fp, #-24]	@ 0xffffffe8
8002406c:	e51b3010 	ldr	r3, [fp, #-16]
80024070:	e5d33000 	ldrb	r3, [r3]
80024074:	e353002f 	cmp	r3, #47	@ 0x2f
80024078:	1a000004 	bne	80024090 <namex+0x3c>
8002407c:	e3a01001 	mov	r1, #1
80024080:	e3a00001 	mov	r0, #1
80024084:	ebfffc0b 	bl	800230b8 <iget>
80024088:	e50b0008 	str	r0, [fp, #-8]
8002408c:	ea00002b 	b	80024140 <namex+0xec>
80024090:	e59f30f0 	ldr	r3, [pc, #240]	@ 80024188 <namex+0x134>
80024094:	e5933000 	ldr	r3, [r3]
80024098:	e5933068 	ldr	r3, [r3, #104]	@ 0x68
8002409c:	e1a00003 	mov	r0, r3
800240a0:	ebfffc54 	bl	800231f8 <idup>
800240a4:	e50b0008 	str	r0, [fp, #-8]
800240a8:	ea000024 	b	80024140 <namex+0xec>
800240ac:	e51b0008 	ldr	r0, [fp, #-8]
800240b0:	ebfffc62 	bl	80023240 <ilock>
800240b4:	e51b3008 	ldr	r3, [fp, #-8]
800240b8:	e1d331f0 	ldrsh	r3, [r3, #16]
800240bc:	e3530001 	cmp	r3, #1
800240c0:	0a000003 	beq	800240d4 <namex+0x80>
800240c4:	e51b0008 	ldr	r0, [fp, #-8]
800240c8:	ebfffd1d 	bl	80023544 <iunlockput>
800240cc:	e3a03000 	mov	r3, #0
800240d0:	ea000029 	b	8002417c <namex+0x128>
800240d4:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
800240d8:	e3530000 	cmp	r3, #0
800240dc:	0a000007 	beq	80024100 <namex+0xac>
800240e0:	e51b3010 	ldr	r3, [fp, #-16]
800240e4:	e5d33000 	ldrb	r3, [r3]
800240e8:	e3530000 	cmp	r3, #0
800240ec:	1a000003 	bne	80024100 <namex+0xac>
800240f0:	e51b0008 	ldr	r0, [fp, #-8]
800240f4:	ebfffcb5 	bl	800233d0 <iunlock>
800240f8:	e51b3008 	ldr	r3, [fp, #-8]
800240fc:	ea00001e 	b	8002417c <namex+0x128>
80024100:	e3a02000 	mov	r2, #0
80024104:	e51b1018 	ldr	r1, [fp, #-24]	@ 0xffffffe8
80024108:	e51b0008 	ldr	r0, [fp, #-8]
8002410c:	ebffff06 	bl	80023d2c <dirlookup>
80024110:	e50b000c 	str	r0, [fp, #-12]
80024114:	e51b300c 	ldr	r3, [fp, #-12]
80024118:	e3530000 	cmp	r3, #0
8002411c:	1a000003 	bne	80024130 <namex+0xdc>
80024120:	e51b0008 	ldr	r0, [fp, #-8]
80024124:	ebfffd06 	bl	80023544 <iunlockput>
80024128:	e3a03000 	mov	r3, #0
8002412c:	ea000012 	b	8002417c <namex+0x128>
80024130:	e51b0008 	ldr	r0, [fp, #-8]
80024134:	ebfffd02 	bl	80023544 <iunlockput>
80024138:	e51b300c 	ldr	r3, [fp, #-12]
8002413c:	e50b3008 	str	r3, [fp, #-8]
80024140:	e51b1018 	ldr	r1, [fp, #-24]	@ 0xffffffe8
80024144:	e51b0010 	ldr	r0, [fp, #-16]
80024148:	ebffff7e 	bl	80023f48 <skipelem>
8002414c:	e50b0010 	str	r0, [fp, #-16]
80024150:	e51b3010 	ldr	r3, [fp, #-16]
80024154:	e3530000 	cmp	r3, #0
80024158:	1affffd3 	bne	800240ac <namex+0x58>
8002415c:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
80024160:	e3530000 	cmp	r3, #0
80024164:	0a000003 	beq	80024178 <namex+0x124>
80024168:	e51b0008 	ldr	r0, [fp, #-8]
8002416c:	ebfffcb9 	bl	80023458 <iput>
80024170:	e3a03000 	mov	r3, #0
80024174:	ea000000 	b	8002417c <namex+0x128>
80024178:	e51b3008 	ldr	r3, [fp, #-8]
8002417c:	e1a00003 	mov	r0, r3
80024180:	e24bd004 	sub	sp, fp, #4
80024184:	e8bd8800 	pop	{fp, pc}
80024188:	800af95c 	.word	0x800af95c

8002418c <namei>:
8002418c:	e92d4800 	push	{fp, lr}
80024190:	e28db004 	add	fp, sp, #4
80024194:	e24dd018 	sub	sp, sp, #24
80024198:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
8002419c:	e24b3014 	sub	r3, fp, #20
800241a0:	e1a02003 	mov	r2, r3
800241a4:	e3a01000 	mov	r1, #0
800241a8:	e51b0018 	ldr	r0, [fp, #-24]	@ 0xffffffe8
800241ac:	ebffffa8 	bl	80024054 <namex>
800241b0:	e1a03000 	mov	r3, r0
800241b4:	e1a00003 	mov	r0, r3
800241b8:	e24bd004 	sub	sp, fp, #4
800241bc:	e8bd8800 	pop	{fp, pc}

800241c0 <nameiparent>:
800241c0:	e92d4800 	push	{fp, lr}
800241c4:	e28db004 	add	fp, sp, #4
800241c8:	e24dd008 	sub	sp, sp, #8
800241cc:	e50b0008 	str	r0, [fp, #-8]
800241d0:	e50b100c 	str	r1, [fp, #-12]
800241d4:	e51b200c 	ldr	r2, [fp, #-12]
800241d8:	e3a01001 	mov	r1, #1
800241dc:	e51b0008 	ldr	r0, [fp, #-8]
800241e0:	ebffff9b 	bl	80024054 <namex>
800241e4:	e1a03000 	mov	r3, r0
800241e8:	e1a00003 	mov	r0, r3
800241ec:	e24bd004 	sub	sp, fp, #4
800241f0:	e8bd8800 	pop	{fp, pc}

800241f4 <initlog>:
800241f4:	e92d4800 	push	{fp, lr}
800241f8:	e28db004 	add	fp, sp, #4
800241fc:	e24dd010 	sub	sp, sp, #16
80024200:	e59f1058 	ldr	r1, [pc, #88]	@ 80024260 <initlog+0x6c>
80024204:	e59f0058 	ldr	r0, [pc, #88]	@ 80024264 <initlog+0x70>
80024208:	eb000734 	bl	80025ee0 <initlock>
8002420c:	e24b3014 	sub	r3, fp, #20
80024210:	e1a01003 	mov	r1, r3
80024214:	e3a00001 	mov	r0, #1
80024218:	ebfffa3c 	bl	80022b10 <readsb>
8002421c:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
80024220:	e51b3008 	ldr	r3, [fp, #-8]
80024224:	e0423003 	sub	r3, r2, r3
80024228:	e1a02003 	mov	r2, r3
8002422c:	e59f3030 	ldr	r3, [pc, #48]	@ 80024264 <initlog+0x70>
80024230:	e5832034 	str	r2, [r3, #52]	@ 0x34
80024234:	e51b3008 	ldr	r3, [fp, #-8]
80024238:	e1a02003 	mov	r2, r3
8002423c:	e59f3020 	ldr	r3, [pc, #32]	@ 80024264 <initlog+0x70>
80024240:	e5832038 	str	r2, [r3, #56]	@ 0x38
80024244:	e59f3018 	ldr	r3, [pc, #24]	@ 80024264 <initlog+0x70>
80024248:	e3a02001 	mov	r2, #1
8002424c:	e5832040 	str	r2, [r3, #64]	@ 0x40
80024250:	eb00009b 	bl	800244c4 <recover_from_log>
80024254:	e1a00000 	nop			@ (mov r0, r0)
80024258:	e24bd004 	sub	sp, fp, #4
8002425c:	e8bd8800 	pop	{fp, pc}
80024260:	800293ec 	.word	0x800293ec
80024264:	800ad6c8 	.word	0x800ad6c8

80024268 <install_trans>:
80024268:	e92d4800 	push	{fp, lr}
8002426c:	e28db004 	add	fp, sp, #4
80024270:	e24dd010 	sub	sp, sp, #16
80024274:	e3a03000 	mov	r3, #0
80024278:	e50b3008 	str	r3, [fp, #-8]
8002427c:	ea000026 	b	8002431c <install_trans+0xb4>
80024280:	e59f30b8 	ldr	r3, [pc, #184]	@ 80024340 <install_trans+0xd8>
80024284:	e5933040 	ldr	r3, [r3, #64]	@ 0x40
80024288:	e1a00003 	mov	r0, r3
8002428c:	e59f30ac 	ldr	r3, [pc, #172]	@ 80024340 <install_trans+0xd8>
80024290:	e5932034 	ldr	r2, [r3, #52]	@ 0x34
80024294:	e51b3008 	ldr	r3, [fp, #-8]
80024298:	e0823003 	add	r3, r2, r3
8002429c:	e2833001 	add	r3, r3, #1
800242a0:	e1a01003 	mov	r1, r3
800242a4:	ebfff21a 	bl	80020b14 <bread>
800242a8:	e50b000c 	str	r0, [fp, #-12]
800242ac:	e59f308c 	ldr	r3, [pc, #140]	@ 80024340 <install_trans+0xd8>
800242b0:	e5933040 	ldr	r3, [r3, #64]	@ 0x40
800242b4:	e1a00003 	mov	r0, r3
800242b8:	e59f2080 	ldr	r2, [pc, #128]	@ 80024340 <install_trans+0xd8>
800242bc:	e51b3008 	ldr	r3, [fp, #-8]
800242c0:	e2833010 	add	r3, r3, #16
800242c4:	e1a03103 	lsl	r3, r3, #2
800242c8:	e0823003 	add	r3, r2, r3
800242cc:	e5933008 	ldr	r3, [r3, #8]
800242d0:	e1a01003 	mov	r1, r3
800242d4:	ebfff20e 	bl	80020b14 <bread>
800242d8:	e50b0010 	str	r0, [fp, #-16]
800242dc:	e51b3010 	ldr	r3, [fp, #-16]
800242e0:	e2830018 	add	r0, r3, #24
800242e4:	e51b300c 	ldr	r3, [fp, #-12]
800242e8:	e2833018 	add	r3, r3, #24
800242ec:	e3a02c02 	mov	r2, #512	@ 0x200
800242f0:	e1a01003 	mov	r1, r3
800242f4:	ebffefb3 	bl	800201c8 <memmove>
800242f8:	e51b0010 	ldr	r0, [fp, #-16]
800242fc:	ebfff218 	bl	80020b64 <bwrite>
80024300:	e51b000c 	ldr	r0, [fp, #-12]
80024304:	ebfff22c 	bl	80020bbc <brelse>
80024308:	e51b0010 	ldr	r0, [fp, #-16]
8002430c:	ebfff22a 	bl	80020bbc <brelse>
80024310:	e51b3008 	ldr	r3, [fp, #-8]
80024314:	e2833001 	add	r3, r3, #1
80024318:	e50b3008 	str	r3, [fp, #-8]
8002431c:	e59f301c 	ldr	r3, [pc, #28]	@ 80024340 <install_trans+0xd8>
80024320:	e5933044 	ldr	r3, [r3, #68]	@ 0x44
80024324:	e51b2008 	ldr	r2, [fp, #-8]
80024328:	e1520003 	cmp	r2, r3
8002432c:	baffffd3 	blt	80024280 <install_trans+0x18>
80024330:	e1a00000 	nop			@ (mov r0, r0)
80024334:	e1a00000 	nop			@ (mov r0, r0)
80024338:	e24bd004 	sub	sp, fp, #4
8002433c:	e8bd8800 	pop	{fp, pc}
80024340:	800ad6c8 	.word	0x800ad6c8

80024344 <read_head>:
80024344:	e92d4800 	push	{fp, lr}
80024348:	e28db004 	add	fp, sp, #4
8002434c:	e24dd010 	sub	sp, sp, #16
80024350:	e59f30a4 	ldr	r3, [pc, #164]	@ 800243fc <read_head+0xb8>
80024354:	e5933040 	ldr	r3, [r3, #64]	@ 0x40
80024358:	e1a02003 	mov	r2, r3
8002435c:	e59f3098 	ldr	r3, [pc, #152]	@ 800243fc <read_head+0xb8>
80024360:	e5933034 	ldr	r3, [r3, #52]	@ 0x34
80024364:	e1a01003 	mov	r1, r3
80024368:	e1a00002 	mov	r0, r2
8002436c:	ebfff1e8 	bl	80020b14 <bread>
80024370:	e50b000c 	str	r0, [fp, #-12]
80024374:	e51b300c 	ldr	r3, [fp, #-12]
80024378:	e2833018 	add	r3, r3, #24
8002437c:	e50b3010 	str	r3, [fp, #-16]
80024380:	e51b3010 	ldr	r3, [fp, #-16]
80024384:	e5933000 	ldr	r3, [r3]
80024388:	e59f206c 	ldr	r2, [pc, #108]	@ 800243fc <read_head+0xb8>
8002438c:	e5823044 	str	r3, [r2, #68]	@ 0x44
80024390:	e3a03000 	mov	r3, #0
80024394:	e50b3008 	str	r3, [fp, #-8]
80024398:	ea00000d 	b	800243d4 <read_head+0x90>
8002439c:	e51b2010 	ldr	r2, [fp, #-16]
800243a0:	e51b3008 	ldr	r3, [fp, #-8]
800243a4:	e1a03103 	lsl	r3, r3, #2
800243a8:	e0823003 	add	r3, r2, r3
800243ac:	e5932004 	ldr	r2, [r3, #4]
800243b0:	e59f1044 	ldr	r1, [pc, #68]	@ 800243fc <read_head+0xb8>
800243b4:	e51b3008 	ldr	r3, [fp, #-8]
800243b8:	e2833010 	add	r3, r3, #16
800243bc:	e1a03103 	lsl	r3, r3, #2
800243c0:	e0813003 	add	r3, r1, r3
800243c4:	e5832008 	str	r2, [r3, #8]
800243c8:	e51b3008 	ldr	r3, [fp, #-8]
800243cc:	e2833001 	add	r3, r3, #1
800243d0:	e50b3008 	str	r3, [fp, #-8]
800243d4:	e59f3020 	ldr	r3, [pc, #32]	@ 800243fc <read_head+0xb8>
800243d8:	e5933044 	ldr	r3, [r3, #68]	@ 0x44
800243dc:	e51b2008 	ldr	r2, [fp, #-8]
800243e0:	e1520003 	cmp	r2, r3
800243e4:	baffffec 	blt	8002439c <read_head+0x58>
800243e8:	e51b000c 	ldr	r0, [fp, #-12]
800243ec:	ebfff1f2 	bl	80020bbc <brelse>
800243f0:	e1a00000 	nop			@ (mov r0, r0)
800243f4:	e24bd004 	sub	sp, fp, #4
800243f8:	e8bd8800 	pop	{fp, pc}
800243fc:	800ad6c8 	.word	0x800ad6c8

80024400 <write_head>:
80024400:	e92d4800 	push	{fp, lr}
80024404:	e28db004 	add	fp, sp, #4
80024408:	e24dd010 	sub	sp, sp, #16
8002440c:	e59f30ac 	ldr	r3, [pc, #172]	@ 800244c0 <write_head+0xc0>
80024410:	e5933040 	ldr	r3, [r3, #64]	@ 0x40
80024414:	e1a02003 	mov	r2, r3
80024418:	e59f30a0 	ldr	r3, [pc, #160]	@ 800244c0 <write_head+0xc0>
8002441c:	e5933034 	ldr	r3, [r3, #52]	@ 0x34
80024420:	e1a01003 	mov	r1, r3
80024424:	e1a00002 	mov	r0, r2
80024428:	ebfff1b9 	bl	80020b14 <bread>
8002442c:	e50b000c 	str	r0, [fp, #-12]
80024430:	e51b300c 	ldr	r3, [fp, #-12]
80024434:	e2833018 	add	r3, r3, #24
80024438:	e50b3010 	str	r3, [fp, #-16]
8002443c:	e59f307c 	ldr	r3, [pc, #124]	@ 800244c0 <write_head+0xc0>
80024440:	e5932044 	ldr	r2, [r3, #68]	@ 0x44
80024444:	e51b3010 	ldr	r3, [fp, #-16]
80024448:	e5832000 	str	r2, [r3]
8002444c:	e3a03000 	mov	r3, #0
80024450:	e50b3008 	str	r3, [fp, #-8]
80024454:	ea00000d 	b	80024490 <write_head+0x90>
80024458:	e59f2060 	ldr	r2, [pc, #96]	@ 800244c0 <write_head+0xc0>
8002445c:	e51b3008 	ldr	r3, [fp, #-8]
80024460:	e2833010 	add	r3, r3, #16
80024464:	e1a03103 	lsl	r3, r3, #2
80024468:	e0823003 	add	r3, r2, r3
8002446c:	e5932008 	ldr	r2, [r3, #8]
80024470:	e51b1010 	ldr	r1, [fp, #-16]
80024474:	e51b3008 	ldr	r3, [fp, #-8]
80024478:	e1a03103 	lsl	r3, r3, #2
8002447c:	e0813003 	add	r3, r1, r3
80024480:	e5832004 	str	r2, [r3, #4]
80024484:	e51b3008 	ldr	r3, [fp, #-8]
80024488:	e2833001 	add	r3, r3, #1
8002448c:	e50b3008 	str	r3, [fp, #-8]
80024490:	e59f3028 	ldr	r3, [pc, #40]	@ 800244c0 <write_head+0xc0>
80024494:	e5933044 	ldr	r3, [r3, #68]	@ 0x44
80024498:	e51b2008 	ldr	r2, [fp, #-8]
8002449c:	e1520003 	cmp	r2, r3
800244a0:	baffffec 	blt	80024458 <write_head+0x58>
800244a4:	e51b000c 	ldr	r0, [fp, #-12]
800244a8:	ebfff1ad 	bl	80020b64 <bwrite>
800244ac:	e51b000c 	ldr	r0, [fp, #-12]
800244b0:	ebfff1c1 	bl	80020bbc <brelse>
800244b4:	e1a00000 	nop			@ (mov r0, r0)
800244b8:	e24bd004 	sub	sp, fp, #4
800244bc:	e8bd8800 	pop	{fp, pc}
800244c0:	800ad6c8 	.word	0x800ad6c8

800244c4 <recover_from_log>:
800244c4:	e92d4800 	push	{fp, lr}
800244c8:	e28db004 	add	fp, sp, #4
800244cc:	ebffff9c 	bl	80024344 <read_head>
800244d0:	ebffff64 	bl	80024268 <install_trans>
800244d4:	e59f3010 	ldr	r3, [pc, #16]	@ 800244ec <recover_from_log+0x28>
800244d8:	e3a02000 	mov	r2, #0
800244dc:	e5832044 	str	r2, [r3, #68]	@ 0x44
800244e0:	ebffffc6 	bl	80024400 <write_head>
800244e4:	e1a00000 	nop			@ (mov r0, r0)
800244e8:	e8bd8800 	pop	{fp, pc}
800244ec:	800ad6c8 	.word	0x800ad6c8

800244f0 <begin_trans>:
800244f0:	e92d4800 	push	{fp, lr}
800244f4:	e28db004 	add	fp, sp, #4
800244f8:	e59f003c 	ldr	r0, [pc, #60]	@ 8002453c <begin_trans+0x4c>
800244fc:	eb000689 	bl	80025f28 <acquire>
80024500:	ea000002 	b	80024510 <begin_trans+0x20>
80024504:	e59f1030 	ldr	r1, [pc, #48]	@ 8002453c <begin_trans+0x4c>
80024508:	e59f002c 	ldr	r0, [pc, #44]	@ 8002453c <begin_trans+0x4c>
8002450c:	eb000518 	bl	80025974 <sleep>
80024510:	e59f3024 	ldr	r3, [pc, #36]	@ 8002453c <begin_trans+0x4c>
80024514:	e593303c 	ldr	r3, [r3, #60]	@ 0x3c
80024518:	e3530000 	cmp	r3, #0
8002451c:	1afffff8 	bne	80024504 <begin_trans+0x14>
80024520:	e59f3014 	ldr	r3, [pc, #20]	@ 8002453c <begin_trans+0x4c>
80024524:	e3a02001 	mov	r2, #1
80024528:	e583203c 	str	r2, [r3, #60]	@ 0x3c
8002452c:	e59f0008 	ldr	r0, [pc, #8]	@ 8002453c <begin_trans+0x4c>
80024530:	eb000687 	bl	80025f54 <release>
80024534:	e1a00000 	nop			@ (mov r0, r0)
80024538:	e8bd8800 	pop	{fp, pc}
8002453c:	800ad6c8 	.word	0x800ad6c8

80024540 <commit_trans>:
80024540:	e92d4800 	push	{fp, lr}
80024544:	e28db004 	add	fp, sp, #4
80024548:	e59f304c 	ldr	r3, [pc, #76]	@ 8002459c <commit_trans+0x5c>
8002454c:	e5933044 	ldr	r3, [r3, #68]	@ 0x44
80024550:	e3530000 	cmp	r3, #0
80024554:	da000005 	ble	80024570 <commit_trans+0x30>
80024558:	ebffffa8 	bl	80024400 <write_head>
8002455c:	ebffff41 	bl	80024268 <install_trans>
80024560:	e59f3034 	ldr	r3, [pc, #52]	@ 8002459c <commit_trans+0x5c>
80024564:	e3a02000 	mov	r2, #0
80024568:	e5832044 	str	r2, [r3, #68]	@ 0x44
8002456c:	ebffffa3 	bl	80024400 <write_head>
80024570:	e59f0024 	ldr	r0, [pc, #36]	@ 8002459c <commit_trans+0x5c>
80024574:	eb00066b 	bl	80025f28 <acquire>
80024578:	e59f301c 	ldr	r3, [pc, #28]	@ 8002459c <commit_trans+0x5c>
8002457c:	e3a02000 	mov	r2, #0
80024580:	e583203c 	str	r2, [r3, #60]	@ 0x3c
80024584:	e59f0010 	ldr	r0, [pc, #16]	@ 8002459c <commit_trans+0x5c>
80024588:	eb00058f 	bl	80025bcc <wakeup>
8002458c:	e59f0008 	ldr	r0, [pc, #8]	@ 8002459c <commit_trans+0x5c>
80024590:	eb00066f 	bl	80025f54 <release>
80024594:	e1a00000 	nop			@ (mov r0, r0)
80024598:	e8bd8800 	pop	{fp, pc}
8002459c:	800ad6c8 	.word	0x800ad6c8

800245a0 <log_write>:
800245a0:	e92d4800 	push	{fp, lr}
800245a4:	e28db004 	add	fp, sp, #4
800245a8:	e24dd010 	sub	sp, sp, #16
800245ac:	e50b0010 	str	r0, [fp, #-16]
800245b0:	e59f3164 	ldr	r3, [pc, #356]	@ 8002471c <log_write+0x17c>
800245b4:	e5933044 	ldr	r3, [r3, #68]	@ 0x44
800245b8:	e3530009 	cmp	r3, #9
800245bc:	ca000006 	bgt	800245dc <log_write+0x3c>
800245c0:	e59f3154 	ldr	r3, [pc, #340]	@ 8002471c <log_write+0x17c>
800245c4:	e5932044 	ldr	r2, [r3, #68]	@ 0x44
800245c8:	e59f314c 	ldr	r3, [pc, #332]	@ 8002471c <log_write+0x17c>
800245cc:	e5933038 	ldr	r3, [r3, #56]	@ 0x38
800245d0:	e2433001 	sub	r3, r3, #1
800245d4:	e1520003 	cmp	r2, r3
800245d8:	ba000001 	blt	800245e4 <log_write+0x44>
800245dc:	e59f013c 	ldr	r0, [pc, #316]	@ 80024720 <log_write+0x180>
800245e0:	ebfff549 	bl	80021b0c <panic>
800245e4:	e59f3130 	ldr	r3, [pc, #304]	@ 8002471c <log_write+0x17c>
800245e8:	e593303c 	ldr	r3, [r3, #60]	@ 0x3c
800245ec:	e3530000 	cmp	r3, #0
800245f0:	1a000001 	bne	800245fc <log_write+0x5c>
800245f4:	e59f0128 	ldr	r0, [pc, #296]	@ 80024724 <log_write+0x184>
800245f8:	ebfff543 	bl	80021b0c <panic>
800245fc:	e3a03000 	mov	r3, #0
80024600:	e50b3008 	str	r3, [fp, #-8]
80024604:	ea00000d 	b	80024640 <log_write+0xa0>
80024608:	e59f210c 	ldr	r2, [pc, #268]	@ 8002471c <log_write+0x17c>
8002460c:	e51b3008 	ldr	r3, [fp, #-8]
80024610:	e2833010 	add	r3, r3, #16
80024614:	e1a03103 	lsl	r3, r3, #2
80024618:	e0823003 	add	r3, r2, r3
8002461c:	e5933008 	ldr	r3, [r3, #8]
80024620:	e1a02003 	mov	r2, r3
80024624:	e51b3010 	ldr	r3, [fp, #-16]
80024628:	e5933008 	ldr	r3, [r3, #8]
8002462c:	e1520003 	cmp	r2, r3
80024630:	0a000008 	beq	80024658 <log_write+0xb8>
80024634:	e51b3008 	ldr	r3, [fp, #-8]
80024638:	e2833001 	add	r3, r3, #1
8002463c:	e50b3008 	str	r3, [fp, #-8]
80024640:	e59f30d4 	ldr	r3, [pc, #212]	@ 8002471c <log_write+0x17c>
80024644:	e5933044 	ldr	r3, [r3, #68]	@ 0x44
80024648:	e51b2008 	ldr	r2, [fp, #-8]
8002464c:	e1520003 	cmp	r2, r3
80024650:	baffffec 	blt	80024608 <log_write+0x68>
80024654:	ea000000 	b	8002465c <log_write+0xbc>
80024658:	e1a00000 	nop			@ (mov r0, r0)
8002465c:	e51b3010 	ldr	r3, [fp, #-16]
80024660:	e5933008 	ldr	r3, [r3, #8]
80024664:	e1a01003 	mov	r1, r3
80024668:	e59f20ac 	ldr	r2, [pc, #172]	@ 8002471c <log_write+0x17c>
8002466c:	e51b3008 	ldr	r3, [fp, #-8]
80024670:	e2833010 	add	r3, r3, #16
80024674:	e1a03103 	lsl	r3, r3, #2
80024678:	e0823003 	add	r3, r2, r3
8002467c:	e5831008 	str	r1, [r3, #8]
80024680:	e51b3010 	ldr	r3, [fp, #-16]
80024684:	e5930004 	ldr	r0, [r3, #4]
80024688:	e59f308c 	ldr	r3, [pc, #140]	@ 8002471c <log_write+0x17c>
8002468c:	e5932034 	ldr	r2, [r3, #52]	@ 0x34
80024690:	e51b3008 	ldr	r3, [fp, #-8]
80024694:	e0823003 	add	r3, r2, r3
80024698:	e2833001 	add	r3, r3, #1
8002469c:	e1a01003 	mov	r1, r3
800246a0:	ebfff11b 	bl	80020b14 <bread>
800246a4:	e50b000c 	str	r0, [fp, #-12]
800246a8:	e51b300c 	ldr	r3, [fp, #-12]
800246ac:	e2830018 	add	r0, r3, #24
800246b0:	e51b3010 	ldr	r3, [fp, #-16]
800246b4:	e2833018 	add	r3, r3, #24
800246b8:	e3a02c02 	mov	r2, #512	@ 0x200
800246bc:	e1a01003 	mov	r1, r3
800246c0:	ebffeec0 	bl	800201c8 <memmove>
800246c4:	e51b000c 	ldr	r0, [fp, #-12]
800246c8:	ebfff125 	bl	80020b64 <bwrite>
800246cc:	e51b000c 	ldr	r0, [fp, #-12]
800246d0:	ebfff139 	bl	80020bbc <brelse>
800246d4:	e59f3040 	ldr	r3, [pc, #64]	@ 8002471c <log_write+0x17c>
800246d8:	e5933044 	ldr	r3, [r3, #68]	@ 0x44
800246dc:	e51b2008 	ldr	r2, [fp, #-8]
800246e0:	e1520003 	cmp	r2, r3
800246e4:	1a000004 	bne	800246fc <log_write+0x15c>
800246e8:	e59f302c 	ldr	r3, [pc, #44]	@ 8002471c <log_write+0x17c>
800246ec:	e5933044 	ldr	r3, [r3, #68]	@ 0x44
800246f0:	e2833001 	add	r3, r3, #1
800246f4:	e59f2020 	ldr	r2, [pc, #32]	@ 8002471c <log_write+0x17c>
800246f8:	e5823044 	str	r3, [r2, #68]	@ 0x44
800246fc:	e51b3010 	ldr	r3, [fp, #-16]
80024700:	e5933000 	ldr	r3, [r3]
80024704:	e3832004 	orr	r2, r3, #4
80024708:	e51b3010 	ldr	r3, [fp, #-16]
8002470c:	e5832000 	str	r2, [r3]
80024710:	e1a00000 	nop			@ (mov r0, r0)
80024714:	e24bd004 	sub	sp, fp, #4
80024718:	e8bd8800 	pop	{fp, pc}
8002471c:	800ad6c8 	.word	0x800ad6c8
80024720:	800293f0 	.word	0x800293f0
80024724:	80029408 	.word	0x80029408

80024728 <kmain>:
80024728:	e92d4800 	push	{fp, lr}
8002472c:	e28db004 	add	fp, sp, #4
80024730:	e24dd008 	sub	sp, sp, #8
80024734:	e59f30a4 	ldr	r3, [pc, #164]	@ 800247e0 <kmain+0xb8>
80024738:	e59f20a4 	ldr	r2, [pc, #164]	@ 800247e4 <kmain+0xbc>
8002473c:	e5832000 	str	r2, [r3]
80024740:	e59f00a0 	ldr	r0, [pc, #160]	@ 800247e8 <kmain+0xc0>
80024744:	eb001175 	bl	80028d20 <uart_init>
80024748:	e59f309c 	ldr	r3, [pc, #156]	@ 800247ec <kmain+0xc4>
8002474c:	e50b3008 	str	r3, [fp, #-8]
80024750:	eb000d71 	bl	80027d1c <init_vmm>
80024754:	e59f3094 	ldr	r3, [pc, #148]	@ 800247f0 <kmain+0xc8>
80024758:	e2833fff 	add	r3, r3, #1020	@ 0x3fc
8002475c:	e2833003 	add	r3, r3, #3
80024760:	e3c33fff 	bic	r3, r3, #1020	@ 0x3fc
80024764:	e3c33003 	bic	r3, r3, #3
80024768:	e51b1008 	ldr	r1, [fp, #-8]
8002476c:	e1a00003 	mov	r0, r3
80024770:	eb000d9d 	bl	80027dec <kpt_freerange>
80024774:	e51b3008 	ldr	r3, [fp, #-8]
80024778:	e2833b01 	add	r3, r3, #1024	@ 0x400
8002477c:	e59f1070 	ldr	r1, [pc, #112]	@ 800247f4 <kmain+0xcc>
80024780:	e1a00003 	mov	r0, r3
80024784:	eb000d98 	bl	80027dec <kpt_freerange>
80024788:	e3a01302 	mov	r1, #134217728	@ 0x8000000
8002478c:	e3a00601 	mov	r0, #1048576	@ 0x100000
80024790:	eb00105d 	bl	8002890c <paging_init>
80024794:	ebfff187 	bl	80020db8 <kmem_init>
80024798:	e3a01322 	mov	r1, #-2013265920	@ 0x88000000
8002479c:	e59f0050 	ldr	r0, [pc, #80]	@ 800247f4 <kmain+0xcc>
800247a0:	ebfff18d 	bl	80020ddc <kmem_init2>
800247a4:	eb000c60 	bl	8002792c <trap_init>
800247a8:	e59f0048 	ldr	r0, [pc, #72]	@ 800247f8 <kmain+0xd0>
800247ac:	eb001077 	bl	80028990 <pic_init>
800247b0:	eb00118b 	bl	80028de4 <uart_enable_rx>
800247b4:	ebfff644 	bl	800220cc <consoleinit>
800247b8:	eb0001b7 	bl	80024e9c <pinit>
800247bc:	ebfff043 	bl	800208d0 <binit>
800247c0:	ebfff78e 	bl	80022600 <fileinit>
800247c4:	ebfff9ba 	bl	80022eb4 <iinit>
800247c8:	eb00000b 	bl	800247fc <ideinit>
800247cc:	e3a0000a 	mov	r0, #10
800247d0:	eb001101 	bl	80028bdc <timer_init>
800247d4:	ebffef67 	bl	80020578 <sti>
800247d8:	eb000224 	bl	80025070 <userinit>
800247dc:	eb0003da 	bl	8002574c <scheduler>
800247e0:	800ad818 	.word	0x800ad818
800247e4:	800ad738 	.word	0x800ad738
800247e8:	901f1000 	.word	0x901f1000
800247ec:	800f0000 	.word	0x800f0000
800247f0:	800b0000 	.word	0x800b0000
800247f4:	80100000 	.word	0x80100000
800247f8:	90140000 	.word	0x90140000

800247fc <ideinit>:
800247fc:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
80024800:	e28db000 	add	fp, sp, #0
80024804:	e59f3028 	ldr	r3, [pc, #40]	@ 80024834 <ideinit+0x38>
80024808:	e59f2028 	ldr	r2, [pc, #40]	@ 80024838 <ideinit+0x3c>
8002480c:	e5832000 	str	r2, [r3]
80024810:	e59f3024 	ldr	r3, [pc, #36]	@ 8002483c <ideinit+0x40>
80024814:	e1a034a3 	lsr	r3, r3, #9
80024818:	e1a02003 	mov	r2, r3
8002481c:	e59f301c 	ldr	r3, [pc, #28]	@ 80024840 <ideinit+0x44>
80024820:	e5832000 	str	r2, [r3]
80024824:	e1a00000 	nop			@ (mov r0, r0)
80024828:	e28bd000 	add	sp, fp, #0
8002482c:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
80024830:	e12fff1e 	bx	lr
80024834:	800ad820 	.word	0x800ad820
80024838:	8002a0dc 	.word	0x8002a0dc
8002483c:	00080000 	.word	0x00080000
80024840:	800ad81c 	.word	0x800ad81c

80024844 <ideintr>:
80024844:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
80024848:	e28db000 	add	fp, sp, #0
8002484c:	e1a00000 	nop			@ (mov r0, r0)
80024850:	e28bd000 	add	sp, fp, #0
80024854:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
80024858:	e12fff1e 	bx	lr

8002485c <iderw>:
8002485c:	e92d4800 	push	{fp, lr}
80024860:	e28db004 	add	fp, sp, #4
80024864:	e24dd010 	sub	sp, sp, #16
80024868:	e50b0010 	str	r0, [fp, #-16]
8002486c:	e51b3010 	ldr	r3, [fp, #-16]
80024870:	e5933000 	ldr	r3, [r3]
80024874:	e2033001 	and	r3, r3, #1
80024878:	e3530000 	cmp	r3, #0
8002487c:	1a000001 	bne	80024888 <iderw+0x2c>
80024880:	e59f00ec 	ldr	r0, [pc, #236]	@ 80024974 <iderw+0x118>
80024884:	ebfff4a0 	bl	80021b0c <panic>
80024888:	e51b3010 	ldr	r3, [fp, #-16]
8002488c:	e5933000 	ldr	r3, [r3]
80024890:	e2033006 	and	r3, r3, #6
80024894:	e3530002 	cmp	r3, #2
80024898:	1a000001 	bne	800248a4 <iderw+0x48>
8002489c:	e59f00d4 	ldr	r0, [pc, #212]	@ 80024978 <iderw+0x11c>
800248a0:	ebfff499 	bl	80021b0c <panic>
800248a4:	e51b3010 	ldr	r3, [fp, #-16]
800248a8:	e5933004 	ldr	r3, [r3, #4]
800248ac:	e3530001 	cmp	r3, #1
800248b0:	0a000001 	beq	800248bc <iderw+0x60>
800248b4:	e59f00c0 	ldr	r0, [pc, #192]	@ 8002497c <iderw+0x120>
800248b8:	ebfff493 	bl	80021b0c <panic>
800248bc:	e51b3010 	ldr	r3, [fp, #-16]
800248c0:	e5933008 	ldr	r3, [r3, #8]
800248c4:	e59f20b4 	ldr	r2, [pc, #180]	@ 80024980 <iderw+0x124>
800248c8:	e5922000 	ldr	r2, [r2]
800248cc:	e1530002 	cmp	r3, r2
800248d0:	3a000001 	bcc	800248dc <iderw+0x80>
800248d4:	e59f00a8 	ldr	r0, [pc, #168]	@ 80024984 <iderw+0x128>
800248d8:	ebfff48b 	bl	80021b0c <panic>
800248dc:	e59f30a4 	ldr	r3, [pc, #164]	@ 80024988 <iderw+0x12c>
800248e0:	e5932000 	ldr	r2, [r3]
800248e4:	e51b3010 	ldr	r3, [fp, #-16]
800248e8:	e5933008 	ldr	r3, [r3, #8]
800248ec:	e1a03483 	lsl	r3, r3, #9
800248f0:	e0823003 	add	r3, r2, r3
800248f4:	e50b3008 	str	r3, [fp, #-8]
800248f8:	e51b3010 	ldr	r3, [fp, #-16]
800248fc:	e5933000 	ldr	r3, [r3]
80024900:	e2033004 	and	r3, r3, #4
80024904:	e3530000 	cmp	r3, #0
80024908:	0a00000b 	beq	8002493c <iderw+0xe0>
8002490c:	e51b3010 	ldr	r3, [fp, #-16]
80024910:	e5933000 	ldr	r3, [r3]
80024914:	e3c32004 	bic	r2, r3, #4
80024918:	e51b3010 	ldr	r3, [fp, #-16]
8002491c:	e5832000 	str	r2, [r3]
80024920:	e51b3010 	ldr	r3, [fp, #-16]
80024924:	e2833018 	add	r3, r3, #24
80024928:	e3a02c02 	mov	r2, #512	@ 0x200
8002492c:	e1a01003 	mov	r1, r3
80024930:	e51b0008 	ldr	r0, [fp, #-8]
80024934:	ebffee23 	bl	800201c8 <memmove>
80024938:	ea000005 	b	80024954 <iderw+0xf8>
8002493c:	e51b3010 	ldr	r3, [fp, #-16]
80024940:	e2833018 	add	r3, r3, #24
80024944:	e3a02c02 	mov	r2, #512	@ 0x200
80024948:	e51b1008 	ldr	r1, [fp, #-8]
8002494c:	e1a00003 	mov	r0, r3
80024950:	ebffee1c 	bl	800201c8 <memmove>
80024954:	e51b3010 	ldr	r3, [fp, #-16]
80024958:	e5933000 	ldr	r3, [r3]
8002495c:	e3832002 	orr	r2, r3, #2
80024960:	e51b3010 	ldr	r3, [fp, #-16]
80024964:	e5832000 	str	r2, [r3]
80024968:	e1a00000 	nop			@ (mov r0, r0)
8002496c:	e24bd004 	sub	sp, fp, #4
80024970:	e8bd8800 	pop	{fp, pc}
80024974:	80029420 	.word	0x80029420
80024978:	80029434 	.word	0x80029434
8002497c:	8002944c 	.word	0x8002944c
80024980:	800ad81c 	.word	0x800ad81c
80024984:	8002946c 	.word	0x8002946c
80024988:	800ad820 	.word	0x800ad820

8002498c <pipealloc>:
8002498c:	e92d4800 	push	{fp, lr}
80024990:	e28db004 	add	fp, sp, #4
80024994:	e24dd010 	sub	sp, sp, #16
80024998:	e50b0010 	str	r0, [fp, #-16]
8002499c:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
800249a0:	e3a03000 	mov	r3, #0
800249a4:	e50b3008 	str	r3, [fp, #-8]
800249a8:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
800249ac:	e3a02000 	mov	r2, #0
800249b0:	e5832000 	str	r2, [r3]
800249b4:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
800249b8:	e5932000 	ldr	r2, [r3]
800249bc:	e51b3010 	ldr	r3, [fp, #-16]
800249c0:	e5832000 	str	r2, [r3]
800249c4:	ebfff716 	bl	80022624 <filealloc>
800249c8:	e1a02000 	mov	r2, r0
800249cc:	e51b3010 	ldr	r3, [fp, #-16]
800249d0:	e5832000 	str	r2, [r3]
800249d4:	e51b3010 	ldr	r3, [fp, #-16]
800249d8:	e5933000 	ldr	r3, [r3]
800249dc:	e3530000 	cmp	r3, #0
800249e0:	0a000042 	beq	80024af0 <pipealloc+0x164>
800249e4:	ebfff70e 	bl	80022624 <filealloc>
800249e8:	e1a02000 	mov	r2, r0
800249ec:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
800249f0:	e5832000 	str	r2, [r3]
800249f4:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
800249f8:	e5933000 	ldr	r3, [r3]
800249fc:	e3530000 	cmp	r3, #0
80024a00:	0a00003a 	beq	80024af0 <pipealloc+0x164>
80024a04:	e3a00f91 	mov	r0, #580	@ 0x244
80024a08:	ebfff30f 	bl	8002164c <get_order>
80024a0c:	e1a03000 	mov	r3, r0
80024a10:	e1a00003 	mov	r0, r3
80024a14:	ebfff282 	bl	80021424 <kmalloc>
80024a18:	e50b0008 	str	r0, [fp, #-8]
80024a1c:	e51b3008 	ldr	r3, [fp, #-8]
80024a20:	e3530000 	cmp	r3, #0
80024a24:	0a000033 	beq	80024af8 <pipealloc+0x16c>
80024a28:	e51b3008 	ldr	r3, [fp, #-8]
80024a2c:	e3a02001 	mov	r2, #1
80024a30:	e583223c 	str	r2, [r3, #572]	@ 0x23c
80024a34:	e51b3008 	ldr	r3, [fp, #-8]
80024a38:	e3a02001 	mov	r2, #1
80024a3c:	e5832240 	str	r2, [r3, #576]	@ 0x240
80024a40:	e51b3008 	ldr	r3, [fp, #-8]
80024a44:	e3a02000 	mov	r2, #0
80024a48:	e5832238 	str	r2, [r3, #568]	@ 0x238
80024a4c:	e51b3008 	ldr	r3, [fp, #-8]
80024a50:	e3a02000 	mov	r2, #0
80024a54:	e5832234 	str	r2, [r3, #564]	@ 0x234
80024a58:	e51b3008 	ldr	r3, [fp, #-8]
80024a5c:	e59f110c 	ldr	r1, [pc, #268]	@ 80024b70 <pipealloc+0x1e4>
80024a60:	e1a00003 	mov	r0, r3
80024a64:	eb00051d 	bl	80025ee0 <initlock>
80024a68:	e51b3010 	ldr	r3, [fp, #-16]
80024a6c:	e5933000 	ldr	r3, [r3]
80024a70:	e3a02001 	mov	r2, #1
80024a74:	e5c32000 	strb	r2, [r3]
80024a78:	e51b3010 	ldr	r3, [fp, #-16]
80024a7c:	e5933000 	ldr	r3, [r3]
80024a80:	e3a02001 	mov	r2, #1
80024a84:	e5c32008 	strb	r2, [r3, #8]
80024a88:	e51b3010 	ldr	r3, [fp, #-16]
80024a8c:	e5933000 	ldr	r3, [r3]
80024a90:	e3a02000 	mov	r2, #0
80024a94:	e5c32009 	strb	r2, [r3, #9]
80024a98:	e51b3010 	ldr	r3, [fp, #-16]
80024a9c:	e5933000 	ldr	r3, [r3]
80024aa0:	e51b2008 	ldr	r2, [fp, #-8]
80024aa4:	e583200c 	str	r2, [r3, #12]
80024aa8:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
80024aac:	e5933000 	ldr	r3, [r3]
80024ab0:	e3a02001 	mov	r2, #1
80024ab4:	e5c32000 	strb	r2, [r3]
80024ab8:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
80024abc:	e5933000 	ldr	r3, [r3]
80024ac0:	e3a02000 	mov	r2, #0
80024ac4:	e5c32008 	strb	r2, [r3, #8]
80024ac8:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
80024acc:	e5933000 	ldr	r3, [r3]
80024ad0:	e3a02001 	mov	r2, #1
80024ad4:	e5c32009 	strb	r2, [r3, #9]
80024ad8:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
80024adc:	e5933000 	ldr	r3, [r3]
80024ae0:	e51b2008 	ldr	r2, [fp, #-8]
80024ae4:	e583200c 	str	r2, [r3, #12]
80024ae8:	e3a03000 	mov	r3, #0
80024aec:	ea00001c 	b	80024b64 <pipealloc+0x1d8>
80024af0:	e1a00000 	nop			@ (mov r0, r0)
80024af4:	ea000000 	b	80024afc <pipealloc+0x170>
80024af8:	e1a00000 	nop			@ (mov r0, r0)
80024afc:	e51b3008 	ldr	r3, [fp, #-8]
80024b00:	e3530000 	cmp	r3, #0
80024b04:	0a000005 	beq	80024b20 <pipealloc+0x194>
80024b08:	e3a00f91 	mov	r0, #580	@ 0x244
80024b0c:	ebfff2ce 	bl	8002164c <get_order>
80024b10:	e1a03000 	mov	r3, r0
80024b14:	e1a01003 	mov	r1, r3
80024b18:	e51b0008 	ldr	r0, [fp, #-8]
80024b1c:	ebfff297 	bl	80021580 <kfree>
80024b20:	e51b3010 	ldr	r3, [fp, #-16]
80024b24:	e5933000 	ldr	r3, [r3]
80024b28:	e3530000 	cmp	r3, #0
80024b2c:	0a000003 	beq	80024b40 <pipealloc+0x1b4>
80024b30:	e51b3010 	ldr	r3, [fp, #-16]
80024b34:	e5933000 	ldr	r3, [r3]
80024b38:	e1a00003 	mov	r0, r3
80024b3c:	ebfff6f4 	bl	80022714 <fileclose>
80024b40:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
80024b44:	e5933000 	ldr	r3, [r3]
80024b48:	e3530000 	cmp	r3, #0
80024b4c:	0a000003 	beq	80024b60 <pipealloc+0x1d4>
80024b50:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
80024b54:	e5933000 	ldr	r3, [r3]
80024b58:	e1a00003 	mov	r0, r3
80024b5c:	ebfff6ec 	bl	80022714 <fileclose>
80024b60:	e3e03000 	mvn	r3, #0
80024b64:	e1a00003 	mov	r0, r3
80024b68:	e24bd004 	sub	sp, fp, #4
80024b6c:	e8bd8800 	pop	{fp, pc}
80024b70:	80029488 	.word	0x80029488

80024b74 <pipeclose>:
80024b74:	e92d4800 	push	{fp, lr}
80024b78:	e28db004 	add	fp, sp, #4
80024b7c:	e24dd008 	sub	sp, sp, #8
80024b80:	e50b0008 	str	r0, [fp, #-8]
80024b84:	e50b100c 	str	r1, [fp, #-12]
80024b88:	e51b3008 	ldr	r3, [fp, #-8]
80024b8c:	e1a00003 	mov	r0, r3
80024b90:	eb0004e4 	bl	80025f28 <acquire>
80024b94:	e51b300c 	ldr	r3, [fp, #-12]
80024b98:	e3530000 	cmp	r3, #0
80024b9c:	0a000007 	beq	80024bc0 <pipeclose+0x4c>
80024ba0:	e51b3008 	ldr	r3, [fp, #-8]
80024ba4:	e3a02000 	mov	r2, #0
80024ba8:	e5832240 	str	r2, [r3, #576]	@ 0x240
80024bac:	e51b3008 	ldr	r3, [fp, #-8]
80024bb0:	e2833f8d 	add	r3, r3, #564	@ 0x234
80024bb4:	e1a00003 	mov	r0, r3
80024bb8:	eb000403 	bl	80025bcc <wakeup>
80024bbc:	ea000006 	b	80024bdc <pipeclose+0x68>
80024bc0:	e51b3008 	ldr	r3, [fp, #-8]
80024bc4:	e3a02000 	mov	r2, #0
80024bc8:	e583223c 	str	r2, [r3, #572]	@ 0x23c
80024bcc:	e51b3008 	ldr	r3, [fp, #-8]
80024bd0:	e2833f8e 	add	r3, r3, #568	@ 0x238
80024bd4:	e1a00003 	mov	r0, r3
80024bd8:	eb0003fb 	bl	80025bcc <wakeup>
80024bdc:	e51b3008 	ldr	r3, [fp, #-8]
80024be0:	e593323c 	ldr	r3, [r3, #572]	@ 0x23c
80024be4:	e3530000 	cmp	r3, #0
80024be8:	1a00000d 	bne	80024c24 <pipeclose+0xb0>
80024bec:	e51b3008 	ldr	r3, [fp, #-8]
80024bf0:	e5933240 	ldr	r3, [r3, #576]	@ 0x240
80024bf4:	e3530000 	cmp	r3, #0
80024bf8:	1a000009 	bne	80024c24 <pipeclose+0xb0>
80024bfc:	e51b3008 	ldr	r3, [fp, #-8]
80024c00:	e1a00003 	mov	r0, r3
80024c04:	eb0004d2 	bl	80025f54 <release>
80024c08:	e3a00f91 	mov	r0, #580	@ 0x244
80024c0c:	ebfff28e 	bl	8002164c <get_order>
80024c10:	e1a03000 	mov	r3, r0
80024c14:	e1a01003 	mov	r1, r3
80024c18:	e51b0008 	ldr	r0, [fp, #-8]
80024c1c:	ebfff257 	bl	80021580 <kfree>
80024c20:	ea000003 	b	80024c34 <pipeclose+0xc0>
80024c24:	e51b3008 	ldr	r3, [fp, #-8]
80024c28:	e1a00003 	mov	r0, r3
80024c2c:	eb0004c8 	bl	80025f54 <release>
80024c30:	e1a00000 	nop			@ (mov r0, r0)
80024c34:	e1a00000 	nop			@ (mov r0, r0)
80024c38:	e24bd004 	sub	sp, fp, #4
80024c3c:	e8bd8800 	pop	{fp, pc}

80024c40 <pipewrite>:
80024c40:	e92d4800 	push	{fp, lr}
80024c44:	e28db004 	add	fp, sp, #4
80024c48:	e24dd018 	sub	sp, sp, #24
80024c4c:	e50b0010 	str	r0, [fp, #-16]
80024c50:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
80024c54:	e50b2018 	str	r2, [fp, #-24]	@ 0xffffffe8
80024c58:	e51b3010 	ldr	r3, [fp, #-16]
80024c5c:	e1a00003 	mov	r0, r3
80024c60:	eb0004b0 	bl	80025f28 <acquire>
80024c64:	e3a03000 	mov	r3, #0
80024c68:	e50b3008 	str	r3, [fp, #-8]
80024c6c:	ea00002b 	b	80024d20 <pipewrite+0xe0>
80024c70:	e51b3010 	ldr	r3, [fp, #-16]
80024c74:	e593323c 	ldr	r3, [r3, #572]	@ 0x23c
80024c78:	e3530000 	cmp	r3, #0
80024c7c:	1a000004 	bne	80024c94 <pipewrite+0x54>
80024c80:	e51b3010 	ldr	r3, [fp, #-16]
80024c84:	e1a00003 	mov	r0, r3
80024c88:	eb0004b1 	bl	80025f54 <release>
80024c8c:	e3e03000 	mvn	r3, #0
80024c90:	ea00002e 	b	80024d50 <pipewrite+0x110>
80024c94:	e51b3010 	ldr	r3, [fp, #-16]
80024c98:	e2833f8d 	add	r3, r3, #564	@ 0x234
80024c9c:	e1a00003 	mov	r0, r3
80024ca0:	eb0003c9 	bl	80025bcc <wakeup>
80024ca4:	e51b3010 	ldr	r3, [fp, #-16]
80024ca8:	e2833f8e 	add	r3, r3, #568	@ 0x238
80024cac:	e51b2010 	ldr	r2, [fp, #-16]
80024cb0:	e1a01002 	mov	r1, r2
80024cb4:	e1a00003 	mov	r0, r3
80024cb8:	eb00032d 	bl	80025974 <sleep>
80024cbc:	e51b3010 	ldr	r3, [fp, #-16]
80024cc0:	e5932238 	ldr	r2, [r3, #568]	@ 0x238
80024cc4:	e51b3010 	ldr	r3, [fp, #-16]
80024cc8:	e5933234 	ldr	r3, [r3, #564]	@ 0x234
80024ccc:	e2833c02 	add	r3, r3, #512	@ 0x200
80024cd0:	e1520003 	cmp	r2, r3
80024cd4:	0affffe5 	beq	80024c70 <pipewrite+0x30>
80024cd8:	e51b3008 	ldr	r3, [fp, #-8]
80024cdc:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
80024ce0:	e0822003 	add	r2, r2, r3
80024ce4:	e51b3010 	ldr	r3, [fp, #-16]
80024ce8:	e5933238 	ldr	r3, [r3, #568]	@ 0x238
80024cec:	e2830001 	add	r0, r3, #1
80024cf0:	e51b1010 	ldr	r1, [fp, #-16]
80024cf4:	e5810238 	str	r0, [r1, #568]	@ 0x238
80024cf8:	e1a03b83 	lsl	r3, r3, #23
80024cfc:	e1a03ba3 	lsr	r3, r3, #23
80024d00:	e5d21000 	ldrb	r1, [r2]
80024d04:	e51b2010 	ldr	r2, [fp, #-16]
80024d08:	e0823003 	add	r3, r2, r3
80024d0c:	e1a02001 	mov	r2, r1
80024d10:	e5c32034 	strb	r2, [r3, #52]	@ 0x34
80024d14:	e51b3008 	ldr	r3, [fp, #-8]
80024d18:	e2833001 	add	r3, r3, #1
80024d1c:	e50b3008 	str	r3, [fp, #-8]
80024d20:	e51b2008 	ldr	r2, [fp, #-8]
80024d24:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80024d28:	e1520003 	cmp	r2, r3
80024d2c:	baffffe2 	blt	80024cbc <pipewrite+0x7c>
80024d30:	e51b3010 	ldr	r3, [fp, #-16]
80024d34:	e2833f8d 	add	r3, r3, #564	@ 0x234
80024d38:	e1a00003 	mov	r0, r3
80024d3c:	eb0003a2 	bl	80025bcc <wakeup>
80024d40:	e51b3010 	ldr	r3, [fp, #-16]
80024d44:	e1a00003 	mov	r0, r3
80024d48:	eb000481 	bl	80025f54 <release>
80024d4c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80024d50:	e1a00003 	mov	r0, r3
80024d54:	e24bd004 	sub	sp, fp, #4
80024d58:	e8bd8800 	pop	{fp, pc}

80024d5c <piperead>:
80024d5c:	e92d4800 	push	{fp, lr}
80024d60:	e28db004 	add	fp, sp, #4
80024d64:	e24dd018 	sub	sp, sp, #24
80024d68:	e50b0010 	str	r0, [fp, #-16]
80024d6c:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
80024d70:	e50b2018 	str	r2, [fp, #-24]	@ 0xffffffe8
80024d74:	e51b3010 	ldr	r3, [fp, #-16]
80024d78:	e1a00003 	mov	r0, r3
80024d7c:	eb000469 	bl	80025f28 <acquire>
80024d80:	ea00000f 	b	80024dc4 <piperead+0x68>
80024d84:	e59f310c 	ldr	r3, [pc, #268]	@ 80024e98 <piperead+0x13c>
80024d88:	e5933000 	ldr	r3, [r3]
80024d8c:	e5933024 	ldr	r3, [r3, #36]	@ 0x24
80024d90:	e3530000 	cmp	r3, #0
80024d94:	0a000004 	beq	80024dac <piperead+0x50>
80024d98:	e51b3010 	ldr	r3, [fp, #-16]
80024d9c:	e1a00003 	mov	r0, r3
80024da0:	eb00046b 	bl	80025f54 <release>
80024da4:	e3e03000 	mvn	r3, #0
80024da8:	ea000037 	b	80024e8c <piperead+0x130>
80024dac:	e51b3010 	ldr	r3, [fp, #-16]
80024db0:	e2833f8d 	add	r3, r3, #564	@ 0x234
80024db4:	e51b2010 	ldr	r2, [fp, #-16]
80024db8:	e1a01002 	mov	r1, r2
80024dbc:	e1a00003 	mov	r0, r3
80024dc0:	eb0002eb 	bl	80025974 <sleep>
80024dc4:	e51b3010 	ldr	r3, [fp, #-16]
80024dc8:	e5932234 	ldr	r2, [r3, #564]	@ 0x234
80024dcc:	e51b3010 	ldr	r3, [fp, #-16]
80024dd0:	e5933238 	ldr	r3, [r3, #568]	@ 0x238
80024dd4:	e1520003 	cmp	r2, r3
80024dd8:	1a000003 	bne	80024dec <piperead+0x90>
80024ddc:	e51b3010 	ldr	r3, [fp, #-16]
80024de0:	e5933240 	ldr	r3, [r3, #576]	@ 0x240
80024de4:	e3530000 	cmp	r3, #0
80024de8:	1affffe5 	bne	80024d84 <piperead+0x28>
80024dec:	e3a03000 	mov	r3, #0
80024df0:	e50b3008 	str	r3, [fp, #-8]
80024df4:	ea000016 	b	80024e54 <piperead+0xf8>
80024df8:	e51b3010 	ldr	r3, [fp, #-16]
80024dfc:	e5932234 	ldr	r2, [r3, #564]	@ 0x234
80024e00:	e51b3010 	ldr	r3, [fp, #-16]
80024e04:	e5933238 	ldr	r3, [r3, #568]	@ 0x238
80024e08:	e1520003 	cmp	r2, r3
80024e0c:	0a000015 	beq	80024e68 <piperead+0x10c>
80024e10:	e51b3010 	ldr	r3, [fp, #-16]
80024e14:	e5933234 	ldr	r3, [r3, #564]	@ 0x234
80024e18:	e2831001 	add	r1, r3, #1
80024e1c:	e51b2010 	ldr	r2, [fp, #-16]
80024e20:	e5821234 	str	r1, [r2, #564]	@ 0x234
80024e24:	e1a03b83 	lsl	r3, r3, #23
80024e28:	e1a03ba3 	lsr	r3, r3, #23
80024e2c:	e51b2008 	ldr	r2, [fp, #-8]
80024e30:	e51b1014 	ldr	r1, [fp, #-20]	@ 0xffffffec
80024e34:	e0812002 	add	r2, r1, r2
80024e38:	e51b1010 	ldr	r1, [fp, #-16]
80024e3c:	e0813003 	add	r3, r1, r3
80024e40:	e5d33034 	ldrb	r3, [r3, #52]	@ 0x34
80024e44:	e5c23000 	strb	r3, [r2]
80024e48:	e51b3008 	ldr	r3, [fp, #-8]
80024e4c:	e2833001 	add	r3, r3, #1
80024e50:	e50b3008 	str	r3, [fp, #-8]
80024e54:	e51b2008 	ldr	r2, [fp, #-8]
80024e58:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80024e5c:	e1520003 	cmp	r2, r3
80024e60:	baffffe4 	blt	80024df8 <piperead+0x9c>
80024e64:	ea000000 	b	80024e6c <piperead+0x110>
80024e68:	e1a00000 	nop			@ (mov r0, r0)
80024e6c:	e51b3010 	ldr	r3, [fp, #-16]
80024e70:	e2833f8e 	add	r3, r3, #568	@ 0x238
80024e74:	e1a00003 	mov	r0, r3
80024e78:	eb000353 	bl	80025bcc <wakeup>
80024e7c:	e51b3010 	ldr	r3, [fp, #-16]
80024e80:	e1a00003 	mov	r0, r3
80024e84:	eb000432 	bl	80025f54 <release>
80024e88:	e51b3008 	ldr	r3, [fp, #-8]
80024e8c:	e1a00003 	mov	r0, r3
80024e90:	e24bd004 	sub	sp, fp, #4
80024e94:	e8bd8800 	pop	{fp, pc}
80024e98:	800af95c 	.word	0x800af95c

80024e9c <pinit>:
80024e9c:	e92d4800 	push	{fp, lr}
80024ea0:	e28db004 	add	fp, sp, #4
80024ea4:	e59f100c 	ldr	r1, [pc, #12]	@ 80024eb8 <pinit+0x1c>
80024ea8:	e59f000c 	ldr	r0, [pc, #12]	@ 80024ebc <pinit+0x20>
80024eac:	eb00040b 	bl	80025ee0 <initlock>
80024eb0:	e1a00000 	nop			@ (mov r0, r0)
80024eb4:	e8bd8800 	pop	{fp, pc}
80024eb8:	80029490 	.word	0x80029490
80024ebc:	800ad824 	.word	0x800ad824

80024ec0 <allocproc>:
80024ec0:	e92d4800 	push	{fp, lr}
80024ec4:	e28db004 	add	fp, sp, #4
80024ec8:	e24dd008 	sub	sp, sp, #8
80024ecc:	e59f0170 	ldr	r0, [pc, #368]	@ 80025044 <allocproc+0x184>
80024ed0:	eb000414 	bl	80025f28 <acquire>
80024ed4:	e59f316c 	ldr	r3, [pc, #364]	@ 80025048 <allocproc+0x188>
80024ed8:	e50b3008 	str	r3, [fp, #-8]
80024edc:	ea000006 	b	80024efc <allocproc+0x3c>
80024ee0:	e51b3008 	ldr	r3, [fp, #-8]
80024ee4:	e5d3300c 	ldrb	r3, [r3, #12]
80024ee8:	e3530000 	cmp	r3, #0
80024eec:	0a00000a 	beq	80024f1c <allocproc+0x5c>
80024ef0:	e51b3008 	ldr	r3, [fp, #-8]
80024ef4:	e2833084 	add	r3, r3, #132	@ 0x84
80024ef8:	e50b3008 	str	r3, [fp, #-8]
80024efc:	e51b3008 	ldr	r3, [fp, #-8]
80024f00:	e59f2144 	ldr	r2, [pc, #324]	@ 8002504c <allocproc+0x18c>
80024f04:	e1530002 	cmp	r3, r2
80024f08:	3afffff4 	bcc	80024ee0 <allocproc+0x20>
80024f0c:	e59f0130 	ldr	r0, [pc, #304]	@ 80025044 <allocproc+0x184>
80024f10:	eb00040f 	bl	80025f54 <release>
80024f14:	e3a03000 	mov	r3, #0
80024f18:	ea000046 	b	80025038 <allocproc+0x178>
80024f1c:	e1a00000 	nop			@ (mov r0, r0)
80024f20:	e51b3008 	ldr	r3, [fp, #-8]
80024f24:	e3a02001 	mov	r2, #1
80024f28:	e5c3200c 	strb	r2, [r3, #12]
80024f2c:	e59f311c 	ldr	r3, [pc, #284]	@ 80025050 <allocproc+0x190>
80024f30:	e5933000 	ldr	r3, [r3]
80024f34:	e2832001 	add	r2, r3, #1
80024f38:	e59f1110 	ldr	r1, [pc, #272]	@ 80025050 <allocproc+0x190>
80024f3c:	e5812000 	str	r2, [r1]
80024f40:	e51b2008 	ldr	r2, [fp, #-8]
80024f44:	e5823010 	str	r3, [r2, #16]
80024f48:	e51b3008 	ldr	r3, [fp, #-8]
80024f4c:	e3a02000 	mov	r2, #0
80024f50:	e583207c 	str	r2, [r3, #124]	@ 0x7c
80024f54:	e59f00e8 	ldr	r0, [pc, #232]	@ 80025044 <allocproc+0x184>
80024f58:	eb0003fd 	bl	80025f54 <release>
80024f5c:	ebfff1b3 	bl	80021630 <alloc_page>
80024f60:	e1a02000 	mov	r2, r0
80024f64:	e51b3008 	ldr	r3, [fp, #-8]
80024f68:	e5832008 	str	r2, [r3, #8]
80024f6c:	e51b3008 	ldr	r3, [fp, #-8]
80024f70:	e5933008 	ldr	r3, [r3, #8]
80024f74:	e3530000 	cmp	r3, #0
80024f78:	1a000004 	bne	80024f90 <allocproc+0xd0>
80024f7c:	e51b3008 	ldr	r3, [fp, #-8]
80024f80:	e3a02000 	mov	r2, #0
80024f84:	e5c3200c 	strb	r2, [r3, #12]
80024f88:	e3a03000 	mov	r3, #0
80024f8c:	ea000029 	b	80025038 <allocproc+0x178>
80024f90:	e51b3008 	ldr	r3, [fp, #-8]
80024f94:	e5933008 	ldr	r3, [r3, #8]
80024f98:	e2833a01 	add	r3, r3, #4096	@ 0x1000
80024f9c:	e50b300c 	str	r3, [fp, #-12]
80024fa0:	e51b300c 	ldr	r3, [fp, #-12]
80024fa4:	e2433048 	sub	r3, r3, #72	@ 0x48
80024fa8:	e50b300c 	str	r3, [fp, #-12]
80024fac:	e51b3008 	ldr	r3, [fp, #-8]
80024fb0:	e51b200c 	ldr	r2, [fp, #-12]
80024fb4:	e5832018 	str	r2, [r3, #24]
80024fb8:	e51b300c 	ldr	r3, [fp, #-12]
80024fbc:	e2433004 	sub	r3, r3, #4
80024fc0:	e50b300c 	str	r3, [fp, #-12]
80024fc4:	e59f2088 	ldr	r2, [pc, #136]	@ 80025054 <allocproc+0x194>
80024fc8:	e51b300c 	ldr	r3, [fp, #-12]
80024fcc:	e5832000 	str	r2, [r3]
80024fd0:	e51b300c 	ldr	r3, [fp, #-12]
80024fd4:	e2433004 	sub	r3, r3, #4
80024fd8:	e50b300c 	str	r3, [fp, #-12]
80024fdc:	e51b3008 	ldr	r3, [fp, #-8]
80024fe0:	e5933008 	ldr	r3, [r3, #8]
80024fe4:	e2832a01 	add	r2, r3, #4096	@ 0x1000
80024fe8:	e51b300c 	ldr	r3, [fp, #-12]
80024fec:	e5832000 	str	r2, [r3]
80024ff0:	e51b300c 	ldr	r3, [fp, #-12]
80024ff4:	e2433028 	sub	r3, r3, #40	@ 0x28
80024ff8:	e50b300c 	str	r3, [fp, #-12]
80024ffc:	e51b3008 	ldr	r3, [fp, #-8]
80025000:	e51b200c 	ldr	r2, [fp, #-12]
80025004:	e583201c 	str	r2, [r3, #28]
80025008:	e51b3008 	ldr	r3, [fp, #-8]
8002500c:	e593301c 	ldr	r3, [r3, #28]
80025010:	e3a02028 	mov	r2, #40	@ 0x28
80025014:	e3a01000 	mov	r1, #0
80025018:	e1a00003 	mov	r0, r3
8002501c:	ebffebf7 	bl	80020000 <memset>
80025020:	e59f2030 	ldr	r2, [pc, #48]	@ 80025058 <allocproc+0x198>
80025024:	e51b3008 	ldr	r3, [fp, #-8]
80025028:	e593301c 	ldr	r3, [r3, #28]
8002502c:	e2822004 	add	r2, r2, #4
80025030:	e5832024 	str	r2, [r3, #36]	@ 0x24
80025034:	e51b3008 	ldr	r3, [fp, #-8]
80025038:	e1a00003 	mov	r0, r3
8002503c:	e24bd004 	sub	sp, fp, #4
80025040:	e8bd8800 	pop	{fp, pc}
80025044:	800ad824 	.word	0x800ad824
80025048:	800ad858 	.word	0x800ad858
8002504c:	800af958 	.word	0x800af958
80025050:	8002a014 	.word	0x8002a014
80025054:	800275dc 	.word	0x800275dc
80025058:	80025934 	.word	0x80025934

8002505c <error_init>:
8002505c:	e92d4800 	push	{fp, lr}
80025060:	e28db004 	add	fp, sp, #4
80025064:	e59f0000 	ldr	r0, [pc]	@ 8002506c <error_init+0x10>
80025068:	ebfff2a7 	bl	80021b0c <panic>
8002506c:	80029498 	.word	0x80029498

80025070 <userinit>:
80025070:	e92d4810 	push	{r4, fp, lr}
80025074:	e28db008 	add	fp, sp, #8
80025078:	e24dd00c 	sub	sp, sp, #12
8002507c:	ebffff8f 	bl	80024ec0 <allocproc>
80025080:	e50b0010 	str	r0, [fp, #-16]
80025084:	e59f2100 	ldr	r2, [pc, #256]	@ 8002518c <userinit+0x11c>
80025088:	e51b3010 	ldr	r3, [fp, #-16]
8002508c:	e5823000 	str	r3, [r2]
80025090:	eb000b69 	bl	80027e3c <kpt_alloc>
80025094:	e1a02000 	mov	r2, r0
80025098:	e51b3010 	ldr	r3, [fp, #-16]
8002509c:	e5832004 	str	r2, [r3, #4]
800250a0:	e51b3010 	ldr	r3, [fp, #-16]
800250a4:	e5933004 	ldr	r3, [r3, #4]
800250a8:	e3530000 	cmp	r3, #0
800250ac:	1a000001 	bne	800250b8 <userinit+0x48>
800250b0:	e59f00d8 	ldr	r0, [pc, #216]	@ 80025190 <userinit+0x120>
800250b4:	ebfff294 	bl	80021b0c <panic>
800250b8:	e51b3010 	ldr	r3, [fp, #-16]
800250bc:	e5933004 	ldr	r3, [r3, #4]
800250c0:	e59f20cc 	ldr	r2, [pc, #204]	@ 80025194 <userinit+0x124>
800250c4:	e59f10cc 	ldr	r1, [pc, #204]	@ 80025198 <userinit+0x128>
800250c8:	e1a00003 	mov	r0, r3
800250cc:	eb000c18 	bl	80028134 <inituvm>
800250d0:	e51b3010 	ldr	r3, [fp, #-16]
800250d4:	e3a02a01 	mov	r2, #4096	@ 0x1000
800250d8:	e5832000 	str	r2, [r3]
800250dc:	e51b3010 	ldr	r3, [fp, #-16]
800250e0:	e5933018 	ldr	r3, [r3, #24]
800250e4:	e3a02048 	mov	r2, #72	@ 0x48
800250e8:	e3a01000 	mov	r1, #0
800250ec:	e1a00003 	mov	r0, r3
800250f0:	ebffebc2 	bl	80020000 <memset>
800250f4:	e51b3010 	ldr	r3, [fp, #-16]
800250f8:	e5933018 	ldr	r3, [r3, #24]
800250fc:	e59f2098 	ldr	r2, [pc, #152]	@ 8002519c <userinit+0x12c>
80025100:	e5832008 	str	r2, [r3, #8]
80025104:	e51b3010 	ldr	r3, [fp, #-16]
80025108:	e5934018 	ldr	r4, [r3, #24]
8002510c:	ebffed27 	bl	800205b0 <spsr_usr>
80025110:	e1a03000 	mov	r3, r0
80025114:	e584300c 	str	r3, [r4, #12]
80025118:	e51b3010 	ldr	r3, [fp, #-16]
8002511c:	e5933018 	ldr	r3, [r3, #24]
80025120:	e3a02a01 	mov	r2, #4096	@ 0x1000
80025124:	e5832000 	str	r2, [r3]
80025128:	e51b3010 	ldr	r3, [fp, #-16]
8002512c:	e5933018 	ldr	r3, [r3, #24]
80025130:	e3a02000 	mov	r2, #0
80025134:	e5832004 	str	r2, [r3, #4]
80025138:	e51b3010 	ldr	r3, [fp, #-16]
8002513c:	e5933018 	ldr	r3, [r3, #24]
80025140:	e3a02000 	mov	r2, #0
80025144:	e5832044 	str	r2, [r3, #68]	@ 0x44
80025148:	e51b3010 	ldr	r3, [fp, #-16]
8002514c:	e283306c 	add	r3, r3, #108	@ 0x6c
80025150:	e3a02010 	mov	r2, #16
80025154:	e59f1044 	ldr	r1, [pc, #68]	@ 800251a0 <userinit+0x130>
80025158:	e1a00003 	mov	r0, r3
8002515c:	ebffecbb 	bl	80020450 <safestrcpy>
80025160:	e59f003c 	ldr	r0, [pc, #60]	@ 800251a4 <userinit+0x134>
80025164:	ebfffc08 	bl	8002418c <namei>
80025168:	e1a02000 	mov	r2, r0
8002516c:	e51b3010 	ldr	r3, [fp, #-16]
80025170:	e5832068 	str	r2, [r3, #104]	@ 0x68
80025174:	e51b3010 	ldr	r3, [fp, #-16]
80025178:	e3a02003 	mov	r2, #3
8002517c:	e5c3200c 	strb	r2, [r3, #12]
80025180:	e1a00000 	nop			@ (mov r0, r0)
80025184:	e24bd008 	sub	sp, fp, #8
80025188:	e8bd8810 	pop	{r4, fp, pc}
8002518c:	800af958 	.word	0x800af958
80025190:	800294b8 	.word	0x800294b8
80025194:	00000034 	.word	0x00000034
80025198:	8002a0a8 	.word	0x8002a0a8
8002519c:	8002505c 	.word	0x8002505c
800251a0:	800294d4 	.word	0x800294d4
800251a4:	800294e0 	.word	0x800294e0

800251a8 <growproc>:
800251a8:	e92d4800 	push	{fp, lr}
800251ac:	e28db004 	add	fp, sp, #4
800251b0:	e24dd010 	sub	sp, sp, #16
800251b4:	e50b0010 	str	r0, [fp, #-16]
800251b8:	e59f30d0 	ldr	r3, [pc, #208]	@ 80025290 <growproc+0xe8>
800251bc:	e5933000 	ldr	r3, [r3]
800251c0:	e5933000 	ldr	r3, [r3]
800251c4:	e50b3008 	str	r3, [fp, #-8]
800251c8:	e51b3010 	ldr	r3, [fp, #-16]
800251cc:	e3530000 	cmp	r3, #0
800251d0:	da00000f 	ble	80025214 <growproc+0x6c>
800251d4:	e59f30b4 	ldr	r3, [pc, #180]	@ 80025290 <growproc+0xe8>
800251d8:	e5933000 	ldr	r3, [r3]
800251dc:	e5930004 	ldr	r0, [r3, #4]
800251e0:	e51b2010 	ldr	r2, [fp, #-16]
800251e4:	e51b3008 	ldr	r3, [fp, #-8]
800251e8:	e0823003 	add	r3, r2, r3
800251ec:	e1a02003 	mov	r2, r3
800251f0:	e51b1008 	ldr	r1, [fp, #-8]
800251f4:	eb000c3c 	bl	800282ec <allocuvm>
800251f8:	e1a03000 	mov	r3, r0
800251fc:	e50b3008 	str	r3, [fp, #-8]
80025200:	e51b3008 	ldr	r3, [fp, #-8]
80025204:	e3530000 	cmp	r3, #0
80025208:	1a000014 	bne	80025260 <growproc+0xb8>
8002520c:	e3e03000 	mvn	r3, #0
80025210:	ea00001b 	b	80025284 <growproc+0xdc>
80025214:	e51b3010 	ldr	r3, [fp, #-16]
80025218:	e3530000 	cmp	r3, #0
8002521c:	aa00000f 	bge	80025260 <growproc+0xb8>
80025220:	e59f3068 	ldr	r3, [pc, #104]	@ 80025290 <growproc+0xe8>
80025224:	e5933000 	ldr	r3, [r3]
80025228:	e5930004 	ldr	r0, [r3, #4]
8002522c:	e51b2010 	ldr	r2, [fp, #-16]
80025230:	e51b3008 	ldr	r3, [fp, #-8]
80025234:	e0823003 	add	r3, r2, r3
80025238:	e1a02003 	mov	r2, r3
8002523c:	e51b1008 	ldr	r1, [fp, #-8]
80025240:	eb000c68 	bl	800283e8 <deallocuvm>
80025244:	e1a03000 	mov	r3, r0
80025248:	e50b3008 	str	r3, [fp, #-8]
8002524c:	e51b3008 	ldr	r3, [fp, #-8]
80025250:	e3530000 	cmp	r3, #0
80025254:	1a000001 	bne	80025260 <growproc+0xb8>
80025258:	e3e03000 	mvn	r3, #0
8002525c:	ea000008 	b	80025284 <growproc+0xdc>
80025260:	e59f3028 	ldr	r3, [pc, #40]	@ 80025290 <growproc+0xe8>
80025264:	e5933000 	ldr	r3, [r3]
80025268:	e51b2008 	ldr	r2, [fp, #-8]
8002526c:	e5832000 	str	r2, [r3]
80025270:	e59f3018 	ldr	r3, [pc, #24]	@ 80025290 <growproc+0xe8>
80025274:	e5933000 	ldr	r3, [r3]
80025278:	e1a00003 	mov	r0, r3
8002527c:	eb000b95 	bl	800280d8 <switchuvm>
80025280:	e3a03000 	mov	r3, #0
80025284:	e1a00003 	mov	r0, r3
80025288:	e24bd004 	sub	sp, fp, #4
8002528c:	e8bd8800 	pop	{fp, pc}
80025290:	800af95c 	.word	0x800af95c

80025294 <fork>:
80025294:	e92d4800 	push	{fp, lr}
80025298:	e28db004 	add	fp, sp, #4
8002529c:	e24dd010 	sub	sp, sp, #16
800252a0:	ebffff06 	bl	80024ec0 <allocproc>
800252a4:	e50b000c 	str	r0, [fp, #-12]
800252a8:	e51b300c 	ldr	r3, [fp, #-12]
800252ac:	e3530000 	cmp	r3, #0
800252b0:	1a000001 	bne	800252bc <fork+0x28>
800252b4:	e3e03000 	mvn	r3, #0
800252b8:	ea000065 	b	80025454 <fork+0x1c0>
800252bc:	e59f319c 	ldr	r3, [pc, #412]	@ 80025460 <fork+0x1cc>
800252c0:	e5933000 	ldr	r3, [r3]
800252c4:	e5932004 	ldr	r2, [r3, #4]
800252c8:	e59f3190 	ldr	r3, [pc, #400]	@ 80025460 <fork+0x1cc>
800252cc:	e5933000 	ldr	r3, [r3]
800252d0:	e5933000 	ldr	r3, [r3]
800252d4:	e1a01003 	mov	r1, r3
800252d8:	e1a00002 	mov	r0, r2
800252dc:	eb000cd0 	bl	80028624 <copyuvm>
800252e0:	e1a02000 	mov	r2, r0
800252e4:	e51b300c 	ldr	r3, [fp, #-12]
800252e8:	e5832004 	str	r2, [r3, #4]
800252ec:	e51b300c 	ldr	r3, [fp, #-12]
800252f0:	e5933004 	ldr	r3, [r3, #4]
800252f4:	e3530000 	cmp	r3, #0
800252f8:	1a00000b 	bne	8002532c <fork+0x98>
800252fc:	e51b300c 	ldr	r3, [fp, #-12]
80025300:	e5933008 	ldr	r3, [r3, #8]
80025304:	e1a00003 	mov	r0, r3
80025308:	ebfff0be 	bl	80021608 <free_page>
8002530c:	e51b300c 	ldr	r3, [fp, #-12]
80025310:	e3a02000 	mov	r2, #0
80025314:	e5832008 	str	r2, [r3, #8]
80025318:	e51b300c 	ldr	r3, [fp, #-12]
8002531c:	e3a02000 	mov	r2, #0
80025320:	e5c3200c 	strb	r2, [r3, #12]
80025324:	e3e03000 	mvn	r3, #0
80025328:	ea000049 	b	80025454 <fork+0x1c0>
8002532c:	e59f312c 	ldr	r3, [pc, #300]	@ 80025460 <fork+0x1cc>
80025330:	e5933000 	ldr	r3, [r3]
80025334:	e5932000 	ldr	r2, [r3]
80025338:	e51b300c 	ldr	r3, [fp, #-12]
8002533c:	e5832000 	str	r2, [r3]
80025340:	e59f3118 	ldr	r3, [pc, #280]	@ 80025460 <fork+0x1cc>
80025344:	e5932000 	ldr	r2, [r3]
80025348:	e51b300c 	ldr	r3, [fp, #-12]
8002534c:	e5832014 	str	r2, [r3, #20]
80025350:	e59f3108 	ldr	r3, [pc, #264]	@ 80025460 <fork+0x1cc>
80025354:	e5933000 	ldr	r3, [r3]
80025358:	e5932018 	ldr	r2, [r3, #24]
8002535c:	e51b300c 	ldr	r3, [fp, #-12]
80025360:	e5933018 	ldr	r3, [r3, #24]
80025364:	e1a00003 	mov	r0, r3
80025368:	e1a01002 	mov	r1, r2
8002536c:	e3a03048 	mov	r3, #72	@ 0x48
80025370:	e1a02003 	mov	r2, r3
80025374:	ebffebd2 	bl	800202c4 <memcpy>
80025378:	e51b300c 	ldr	r3, [fp, #-12]
8002537c:	e5933018 	ldr	r3, [r3, #24]
80025380:	e3a02000 	mov	r2, #0
80025384:	e5832010 	str	r2, [r3, #16]
80025388:	e3a03000 	mov	r3, #0
8002538c:	e50b3008 	str	r3, [fp, #-8]
80025390:	ea000015 	b	800253ec <fork+0x158>
80025394:	e59f30c4 	ldr	r3, [pc, #196]	@ 80025460 <fork+0x1cc>
80025398:	e5933000 	ldr	r3, [r3]
8002539c:	e51b2008 	ldr	r2, [fp, #-8]
800253a0:	e282200a 	add	r2, r2, #10
800253a4:	e7933102 	ldr	r3, [r3, r2, lsl #2]
800253a8:	e3530000 	cmp	r3, #0
800253ac:	0a00000b 	beq	800253e0 <fork+0x14c>
800253b0:	e59f30a8 	ldr	r3, [pc, #168]	@ 80025460 <fork+0x1cc>
800253b4:	e5933000 	ldr	r3, [r3]
800253b8:	e51b2008 	ldr	r2, [fp, #-8]
800253bc:	e282200a 	add	r2, r2, #10
800253c0:	e7933102 	ldr	r3, [r3, r2, lsl #2]
800253c4:	e1a00003 	mov	r0, r3
800253c8:	ebfff4b8 	bl	800226b0 <filedup>
800253cc:	e1a01000 	mov	r1, r0
800253d0:	e51b300c 	ldr	r3, [fp, #-12]
800253d4:	e51b2008 	ldr	r2, [fp, #-8]
800253d8:	e282200a 	add	r2, r2, #10
800253dc:	e7831102 	str	r1, [r3, r2, lsl #2]
800253e0:	e51b3008 	ldr	r3, [fp, #-8]
800253e4:	e2833001 	add	r3, r3, #1
800253e8:	e50b3008 	str	r3, [fp, #-8]
800253ec:	e51b3008 	ldr	r3, [fp, #-8]
800253f0:	e353000f 	cmp	r3, #15
800253f4:	daffffe6 	ble	80025394 <fork+0x100>
800253f8:	e59f3060 	ldr	r3, [pc, #96]	@ 80025460 <fork+0x1cc>
800253fc:	e5933000 	ldr	r3, [r3]
80025400:	e5933068 	ldr	r3, [r3, #104]	@ 0x68
80025404:	e1a00003 	mov	r0, r3
80025408:	ebfff77a 	bl	800231f8 <idup>
8002540c:	e1a02000 	mov	r2, r0
80025410:	e51b300c 	ldr	r3, [fp, #-12]
80025414:	e5832068 	str	r2, [r3, #104]	@ 0x68
80025418:	e51b300c 	ldr	r3, [fp, #-12]
8002541c:	e5933010 	ldr	r3, [r3, #16]
80025420:	e50b3010 	str	r3, [fp, #-16]
80025424:	e51b300c 	ldr	r3, [fp, #-12]
80025428:	e3a02003 	mov	r2, #3
8002542c:	e5c3200c 	strb	r2, [r3, #12]
80025430:	e51b300c 	ldr	r3, [fp, #-12]
80025434:	e283006c 	add	r0, r3, #108	@ 0x6c
80025438:	e59f3020 	ldr	r3, [pc, #32]	@ 80025460 <fork+0x1cc>
8002543c:	e5933000 	ldr	r3, [r3]
80025440:	e283306c 	add	r3, r3, #108	@ 0x6c
80025444:	e3a02010 	mov	r2, #16
80025448:	e1a01003 	mov	r1, r3
8002544c:	ebffebff 	bl	80020450 <safestrcpy>
80025450:	e51b3010 	ldr	r3, [fp, #-16]
80025454:	e1a00003 	mov	r0, r3
80025458:	e24bd004 	sub	sp, fp, #4
8002545c:	e8bd8800 	pop	{fp, pc}
80025460:	800af95c 	.word	0x800af95c

80025464 <exit>:
80025464:	e92d4800 	push	{fp, lr}
80025468:	e28db004 	add	fp, sp, #4
8002546c:	e24dd008 	sub	sp, sp, #8
80025470:	e59f3158 	ldr	r3, [pc, #344]	@ 800255d0 <exit+0x16c>
80025474:	e5932000 	ldr	r2, [r3]
80025478:	e59f3154 	ldr	r3, [pc, #340]	@ 800255d4 <exit+0x170>
8002547c:	e5933000 	ldr	r3, [r3]
80025480:	e1520003 	cmp	r2, r3
80025484:	1a000001 	bne	80025490 <exit+0x2c>
80025488:	e59f0148 	ldr	r0, [pc, #328]	@ 800255d8 <exit+0x174>
8002548c:	ebfff19e 	bl	80021b0c <panic>
80025490:	e3a03000 	mov	r3, #0
80025494:	e50b300c 	str	r3, [fp, #-12]
80025498:	ea000016 	b	800254f8 <exit+0x94>
8002549c:	e59f312c 	ldr	r3, [pc, #300]	@ 800255d0 <exit+0x16c>
800254a0:	e5933000 	ldr	r3, [r3]
800254a4:	e51b200c 	ldr	r2, [fp, #-12]
800254a8:	e282200a 	add	r2, r2, #10
800254ac:	e7933102 	ldr	r3, [r3, r2, lsl #2]
800254b0:	e3530000 	cmp	r3, #0
800254b4:	0a00000c 	beq	800254ec <exit+0x88>
800254b8:	e59f3110 	ldr	r3, [pc, #272]	@ 800255d0 <exit+0x16c>
800254bc:	e5933000 	ldr	r3, [r3]
800254c0:	e51b200c 	ldr	r2, [fp, #-12]
800254c4:	e282200a 	add	r2, r2, #10
800254c8:	e7933102 	ldr	r3, [r3, r2, lsl #2]
800254cc:	e1a00003 	mov	r0, r3
800254d0:	ebfff48f 	bl	80022714 <fileclose>
800254d4:	e59f30f4 	ldr	r3, [pc, #244]	@ 800255d0 <exit+0x16c>
800254d8:	e5933000 	ldr	r3, [r3]
800254dc:	e51b200c 	ldr	r2, [fp, #-12]
800254e0:	e282200a 	add	r2, r2, #10
800254e4:	e3a01000 	mov	r1, #0
800254e8:	e7831102 	str	r1, [r3, r2, lsl #2]
800254ec:	e51b300c 	ldr	r3, [fp, #-12]
800254f0:	e2833001 	add	r3, r3, #1
800254f4:	e50b300c 	str	r3, [fp, #-12]
800254f8:	e51b300c 	ldr	r3, [fp, #-12]
800254fc:	e353000f 	cmp	r3, #15
80025500:	daffffe5 	ble	8002549c <exit+0x38>
80025504:	e59f30c4 	ldr	r3, [pc, #196]	@ 800255d0 <exit+0x16c>
80025508:	e5933000 	ldr	r3, [r3]
8002550c:	e5933068 	ldr	r3, [r3, #104]	@ 0x68
80025510:	e1a00003 	mov	r0, r3
80025514:	ebfff7cf 	bl	80023458 <iput>
80025518:	e59f30b0 	ldr	r3, [pc, #176]	@ 800255d0 <exit+0x16c>
8002551c:	e5933000 	ldr	r3, [r3]
80025520:	e3a02000 	mov	r2, #0
80025524:	e5832068 	str	r2, [r3, #104]	@ 0x68
80025528:	e59f00ac 	ldr	r0, [pc, #172]	@ 800255dc <exit+0x178>
8002552c:	eb00027d 	bl	80025f28 <acquire>
80025530:	e59f3098 	ldr	r3, [pc, #152]	@ 800255d0 <exit+0x16c>
80025534:	e5933000 	ldr	r3, [r3]
80025538:	e5933014 	ldr	r3, [r3, #20]
8002553c:	e1a00003 	mov	r0, r3
80025540:	eb00013f 	bl	80025a44 <wakeup1>
80025544:	e59f3094 	ldr	r3, [pc, #148]	@ 800255e0 <exit+0x17c>
80025548:	e50b3008 	str	r3, [fp, #-8]
8002554c:	ea000014 	b	800255a4 <exit+0x140>
80025550:	e51b3008 	ldr	r3, [fp, #-8]
80025554:	e5932014 	ldr	r2, [r3, #20]
80025558:	e59f3070 	ldr	r3, [pc, #112]	@ 800255d0 <exit+0x16c>
8002555c:	e5933000 	ldr	r3, [r3]
80025560:	e1520003 	cmp	r2, r3
80025564:	1a00000b 	bne	80025598 <exit+0x134>
80025568:	e59f3064 	ldr	r3, [pc, #100]	@ 800255d4 <exit+0x170>
8002556c:	e5932000 	ldr	r2, [r3]
80025570:	e51b3008 	ldr	r3, [fp, #-8]
80025574:	e5832014 	str	r2, [r3, #20]
80025578:	e51b3008 	ldr	r3, [fp, #-8]
8002557c:	e5d3300c 	ldrb	r3, [r3, #12]
80025580:	e3530005 	cmp	r3, #5
80025584:	1a000003 	bne	80025598 <exit+0x134>
80025588:	e59f3044 	ldr	r3, [pc, #68]	@ 800255d4 <exit+0x170>
8002558c:	e5933000 	ldr	r3, [r3]
80025590:	e1a00003 	mov	r0, r3
80025594:	eb00012a 	bl	80025a44 <wakeup1>
80025598:	e51b3008 	ldr	r3, [fp, #-8]
8002559c:	e2833084 	add	r3, r3, #132	@ 0x84
800255a0:	e50b3008 	str	r3, [fp, #-8]
800255a4:	e51b3008 	ldr	r3, [fp, #-8]
800255a8:	e59f2034 	ldr	r2, [pc, #52]	@ 800255e4 <exit+0x180>
800255ac:	e1530002 	cmp	r3, r2
800255b0:	3affffe6 	bcc	80025550 <exit+0xec>
800255b4:	e59f3014 	ldr	r3, [pc, #20]	@ 800255d0 <exit+0x16c>
800255b8:	e5933000 	ldr	r3, [r3]
800255bc:	e3a02005 	mov	r2, #5
800255c0:	e5c3200c 	strb	r2, [r3, #12]
800255c4:	eb000092 	bl	80025814 <sched>
800255c8:	e59f0018 	ldr	r0, [pc, #24]	@ 800255e8 <exit+0x184>
800255cc:	ebfff14e 	bl	80021b0c <panic>
800255d0:	800af95c 	.word	0x800af95c
800255d4:	800af958 	.word	0x800af958
800255d8:	800294e4 	.word	0x800294e4
800255dc:	800ad824 	.word	0x800ad824
800255e0:	800ad858 	.word	0x800ad858
800255e4:	800af958 	.word	0x800af958
800255e8:	800294f4 	.word	0x800294f4

800255ec <wait>:
800255ec:	e92d4800 	push	{fp, lr}
800255f0:	e28db004 	add	fp, sp, #4
800255f4:	e24dd010 	sub	sp, sp, #16
800255f8:	e59f013c 	ldr	r0, [pc, #316]	@ 8002573c <wait+0x150>
800255fc:	eb000249 	bl	80025f28 <acquire>
80025600:	e3a03000 	mov	r3, #0
80025604:	e50b300c 	str	r3, [fp, #-12]
80025608:	e59f3130 	ldr	r3, [pc, #304]	@ 80025740 <wait+0x154>
8002560c:	e50b3008 	str	r3, [fp, #-8]
80025610:	ea000030 	b	800256d8 <wait+0xec>
80025614:	e51b3008 	ldr	r3, [fp, #-8]
80025618:	e5932014 	ldr	r2, [r3, #20]
8002561c:	e59f3120 	ldr	r3, [pc, #288]	@ 80025744 <wait+0x158>
80025620:	e5933000 	ldr	r3, [r3]
80025624:	e1520003 	cmp	r2, r3
80025628:	1a000026 	bne	800256c8 <wait+0xdc>
8002562c:	e3a03001 	mov	r3, #1
80025630:	e50b300c 	str	r3, [fp, #-12]
80025634:	e51b3008 	ldr	r3, [fp, #-8]
80025638:	e5d3300c 	ldrb	r3, [r3, #12]
8002563c:	e3530005 	cmp	r3, #5
80025640:	1a000021 	bne	800256cc <wait+0xe0>
80025644:	e51b3008 	ldr	r3, [fp, #-8]
80025648:	e5933010 	ldr	r3, [r3, #16]
8002564c:	e50b3010 	str	r3, [fp, #-16]
80025650:	e51b3008 	ldr	r3, [fp, #-8]
80025654:	e5933008 	ldr	r3, [r3, #8]
80025658:	e1a00003 	mov	r0, r3
8002565c:	ebffefe9 	bl	80021608 <free_page>
80025660:	e51b3008 	ldr	r3, [fp, #-8]
80025664:	e3a02000 	mov	r2, #0
80025668:	e5832008 	str	r2, [r3, #8]
8002566c:	e51b3008 	ldr	r3, [fp, #-8]
80025670:	e5933004 	ldr	r3, [r3, #4]
80025674:	e1a00003 	mov	r0, r3
80025678:	eb000ba0 	bl	80028500 <freevm>
8002567c:	e51b3008 	ldr	r3, [fp, #-8]
80025680:	e3a02000 	mov	r2, #0
80025684:	e5c3200c 	strb	r2, [r3, #12]
80025688:	e51b3008 	ldr	r3, [fp, #-8]
8002568c:	e3a02000 	mov	r2, #0
80025690:	e5832010 	str	r2, [r3, #16]
80025694:	e51b3008 	ldr	r3, [fp, #-8]
80025698:	e3a02000 	mov	r2, #0
8002569c:	e5832014 	str	r2, [r3, #20]
800256a0:	e51b3008 	ldr	r3, [fp, #-8]
800256a4:	e3a02000 	mov	r2, #0
800256a8:	e5c3206c 	strb	r2, [r3, #108]	@ 0x6c
800256ac:	e51b3008 	ldr	r3, [fp, #-8]
800256b0:	e3a02000 	mov	r2, #0
800256b4:	e5832024 	str	r2, [r3, #36]	@ 0x24
800256b8:	e59f007c 	ldr	r0, [pc, #124]	@ 8002573c <wait+0x150>
800256bc:	eb000224 	bl	80025f54 <release>
800256c0:	e51b3010 	ldr	r3, [fp, #-16]
800256c4:	ea000019 	b	80025730 <wait+0x144>
800256c8:	e1a00000 	nop			@ (mov r0, r0)
800256cc:	e51b3008 	ldr	r3, [fp, #-8]
800256d0:	e2833084 	add	r3, r3, #132	@ 0x84
800256d4:	e50b3008 	str	r3, [fp, #-8]
800256d8:	e51b3008 	ldr	r3, [fp, #-8]
800256dc:	e59f2064 	ldr	r2, [pc, #100]	@ 80025748 <wait+0x15c>
800256e0:	e1530002 	cmp	r3, r2
800256e4:	3affffca 	bcc	80025614 <wait+0x28>
800256e8:	e51b300c 	ldr	r3, [fp, #-12]
800256ec:	e3530000 	cmp	r3, #0
800256f0:	0a000004 	beq	80025708 <wait+0x11c>
800256f4:	e59f3048 	ldr	r3, [pc, #72]	@ 80025744 <wait+0x158>
800256f8:	e5933000 	ldr	r3, [r3]
800256fc:	e5933024 	ldr	r3, [r3, #36]	@ 0x24
80025700:	e3530000 	cmp	r3, #0
80025704:	0a000003 	beq	80025718 <wait+0x12c>
80025708:	e59f002c 	ldr	r0, [pc, #44]	@ 8002573c <wait+0x150>
8002570c:	eb000210 	bl	80025f54 <release>
80025710:	e3e03000 	mvn	r3, #0
80025714:	ea000005 	b	80025730 <wait+0x144>
80025718:	e59f3024 	ldr	r3, [pc, #36]	@ 80025744 <wait+0x158>
8002571c:	e5933000 	ldr	r3, [r3]
80025720:	e59f1014 	ldr	r1, [pc, #20]	@ 8002573c <wait+0x150>
80025724:	e1a00003 	mov	r0, r3
80025728:	eb000091 	bl	80025974 <sleep>
8002572c:	eaffffb3 	b	80025600 <wait+0x14>
80025730:	e1a00003 	mov	r0, r3
80025734:	e24bd004 	sub	sp, fp, #4
80025738:	e8bd8800 	pop	{fp, pc}
8002573c:	800ad824 	.word	0x800ad824
80025740:	800ad858 	.word	0x800ad858
80025744:	800af95c 	.word	0x800af95c
80025748:	800af958 	.word	0x800af958

8002574c <scheduler>:
8002574c:	e92d4800 	push	{fp, lr}
80025750:	e28db004 	add	fp, sp, #4
80025754:	e24dd008 	sub	sp, sp, #8
80025758:	ebffeb86 	bl	80020578 <sti>
8002575c:	e59f009c 	ldr	r0, [pc, #156]	@ 80025800 <scheduler+0xb4>
80025760:	eb0001f0 	bl	80025f28 <acquire>
80025764:	e59f3098 	ldr	r3, [pc, #152]	@ 80025804 <scheduler+0xb8>
80025768:	e50b3008 	str	r3, [fp, #-8]
8002576c:	ea00001c 	b	800257e4 <scheduler+0x98>
80025770:	e51b3008 	ldr	r3, [fp, #-8]
80025774:	e5d3300c 	ldrb	r3, [r3, #12]
80025778:	e3530003 	cmp	r3, #3
8002577c:	1a000014 	bne	800257d4 <scheduler+0x88>
80025780:	e59f2080 	ldr	r2, [pc, #128]	@ 80025808 <scheduler+0xbc>
80025784:	e51b3008 	ldr	r3, [fp, #-8]
80025788:	e5823000 	str	r3, [r2]
8002578c:	e51b0008 	ldr	r0, [fp, #-8]
80025790:	eb000a50 	bl	800280d8 <switchuvm>
80025794:	e51b3008 	ldr	r3, [fp, #-8]
80025798:	e3a02004 	mov	r2, #4
8002579c:	e5c3200c 	strb	r2, [r3, #12]
800257a0:	e59f3064 	ldr	r3, [pc, #100]	@ 8002580c <scheduler+0xc0>
800257a4:	e5933000 	ldr	r3, [r3]
800257a8:	e2832004 	add	r2, r3, #4
800257ac:	e59f3054 	ldr	r3, [pc, #84]	@ 80025808 <scheduler+0xbc>
800257b0:	e5933000 	ldr	r3, [r3]
800257b4:	e593301c 	ldr	r3, [r3, #28]
800257b8:	e1a01003 	mov	r1, r3
800257bc:	e1a00002 	mov	r0, r2
800257c0:	eb0001f8 	bl	80025fa8 <swtch>
800257c4:	e59f303c 	ldr	r3, [pc, #60]	@ 80025808 <scheduler+0xbc>
800257c8:	e3a02000 	mov	r2, #0
800257cc:	e5832000 	str	r2, [r3]
800257d0:	ea000000 	b	800257d8 <scheduler+0x8c>
800257d4:	e1a00000 	nop			@ (mov r0, r0)
800257d8:	e51b3008 	ldr	r3, [fp, #-8]
800257dc:	e2833084 	add	r3, r3, #132	@ 0x84
800257e0:	e50b3008 	str	r3, [fp, #-8]
800257e4:	e51b3008 	ldr	r3, [fp, #-8]
800257e8:	e59f2020 	ldr	r2, [pc, #32]	@ 80025810 <scheduler+0xc4>
800257ec:	e1530002 	cmp	r3, r2
800257f0:	3affffde 	bcc	80025770 <scheduler+0x24>
800257f4:	e59f0004 	ldr	r0, [pc, #4]	@ 80025800 <scheduler+0xb4>
800257f8:	eb0001d5 	bl	80025f54 <release>
800257fc:	eaffffd5 	b	80025758 <scheduler+0xc>
80025800:	800ad824 	.word	0x800ad824
80025804:	800ad858 	.word	0x800ad858
80025808:	800af95c 	.word	0x800af95c
8002580c:	800ad818 	.word	0x800ad818
80025810:	800af958 	.word	0x800af958

80025814 <sched>:
80025814:	e92d4800 	push	{fp, lr}
80025818:	e28db004 	add	fp, sp, #4
8002581c:	e24dd008 	sub	sp, sp, #8
80025820:	e59f00b4 	ldr	r0, [pc, #180]	@ 800258dc <sched+0xc8>
80025824:	eb0001d5 	bl	80025f80 <holding>
80025828:	e1a03000 	mov	r3, r0
8002582c:	e3530000 	cmp	r3, #0
80025830:	1a000001 	bne	8002583c <sched+0x28>
80025834:	e59f00a4 	ldr	r0, [pc, #164]	@ 800258e0 <sched+0xcc>
80025838:	ebfff0b3 	bl	80021b0c <panic>
8002583c:	e59f30a0 	ldr	r3, [pc, #160]	@ 800258e4 <sched+0xd0>
80025840:	e5933000 	ldr	r3, [r3]
80025844:	e593300c 	ldr	r3, [r3, #12]
80025848:	e3530001 	cmp	r3, #1
8002584c:	0a000001 	beq	80025858 <sched+0x44>
80025850:	e59f0090 	ldr	r0, [pc, #144]	@ 800258e8 <sched+0xd4>
80025854:	ebfff0ac 	bl	80021b0c <panic>
80025858:	e59f308c 	ldr	r3, [pc, #140]	@ 800258ec <sched+0xd8>
8002585c:	e5933000 	ldr	r3, [r3]
80025860:	e5d3300c 	ldrb	r3, [r3, #12]
80025864:	e3530004 	cmp	r3, #4
80025868:	1a000001 	bne	80025874 <sched+0x60>
8002586c:	e59f007c 	ldr	r0, [pc, #124]	@ 800258f0 <sched+0xdc>
80025870:	ebfff0a5 	bl	80021b0c <panic>
80025874:	ebffeb5d 	bl	800205f0 <int_enabled>
80025878:	e1a03000 	mov	r3, r0
8002587c:	e3530000 	cmp	r3, #0
80025880:	0a000001 	beq	8002588c <sched+0x78>
80025884:	e59f0068 	ldr	r0, [pc, #104]	@ 800258f4 <sched+0xe0>
80025888:	ebfff09f 	bl	80021b0c <panic>
8002588c:	e59f3050 	ldr	r3, [pc, #80]	@ 800258e4 <sched+0xd0>
80025890:	e5933000 	ldr	r3, [r3]
80025894:	e5933010 	ldr	r3, [r3, #16]
80025898:	e50b3008 	str	r3, [fp, #-8]
8002589c:	e59f3048 	ldr	r3, [pc, #72]	@ 800258ec <sched+0xd8>
800258a0:	e5933000 	ldr	r3, [r3]
800258a4:	e283201c 	add	r2, r3, #28
800258a8:	e59f3034 	ldr	r3, [pc, #52]	@ 800258e4 <sched+0xd0>
800258ac:	e5933000 	ldr	r3, [r3]
800258b0:	e5933004 	ldr	r3, [r3, #4]
800258b4:	e1a01003 	mov	r1, r3
800258b8:	e1a00002 	mov	r0, r2
800258bc:	eb0001b9 	bl	80025fa8 <swtch>
800258c0:	e59f301c 	ldr	r3, [pc, #28]	@ 800258e4 <sched+0xd0>
800258c4:	e5933000 	ldr	r3, [r3]
800258c8:	e51b2008 	ldr	r2, [fp, #-8]
800258cc:	e5832010 	str	r2, [r3, #16]
800258d0:	e1a00000 	nop			@ (mov r0, r0)
800258d4:	e24bd004 	sub	sp, fp, #4
800258d8:	e8bd8800 	pop	{fp, pc}
800258dc:	800ad824 	.word	0x800ad824
800258e0:	80029500 	.word	0x80029500
800258e4:	800ad818 	.word	0x800ad818
800258e8:	80029514 	.word	0x80029514
800258ec:	800af95c 	.word	0x800af95c
800258f0:	80029520 	.word	0x80029520
800258f4:	80029530 	.word	0x80029530

800258f8 <yield>:
800258f8:	e92d4800 	push	{fp, lr}
800258fc:	e28db004 	add	fp, sp, #4
80025900:	e59f0024 	ldr	r0, [pc, #36]	@ 8002592c <yield+0x34>
80025904:	eb000187 	bl	80025f28 <acquire>
80025908:	e59f3020 	ldr	r3, [pc, #32]	@ 80025930 <yield+0x38>
8002590c:	e5933000 	ldr	r3, [r3]
80025910:	e3a02003 	mov	r2, #3
80025914:	e5c3200c 	strb	r2, [r3, #12]
80025918:	ebffffbd 	bl	80025814 <sched>
8002591c:	e59f0008 	ldr	r0, [pc, #8]	@ 8002592c <yield+0x34>
80025920:	eb00018b 	bl	80025f54 <release>
80025924:	e1a00000 	nop			@ (mov r0, r0)
80025928:	e8bd8800 	pop	{fp, pc}
8002592c:	800ad824 	.word	0x800ad824
80025930:	800af95c 	.word	0x800af95c

80025934 <forkret>:
80025934:	e92d4800 	push	{fp, lr}
80025938:	e28db004 	add	fp, sp, #4
8002593c:	e59f0028 	ldr	r0, [pc, #40]	@ 8002596c <forkret+0x38>
80025940:	eb000183 	bl	80025f54 <release>
80025944:	e59f3024 	ldr	r3, [pc, #36]	@ 80025970 <forkret+0x3c>
80025948:	e5933000 	ldr	r3, [r3]
8002594c:	e3530000 	cmp	r3, #0
80025950:	0a000003 	beq	80025964 <forkret+0x30>
80025954:	e59f3014 	ldr	r3, [pc, #20]	@ 80025970 <forkret+0x3c>
80025958:	e3a02000 	mov	r2, #0
8002595c:	e5832000 	str	r2, [r3]
80025960:	ebfffa23 	bl	800241f4 <initlog>
80025964:	e1a00000 	nop			@ (mov r0, r0)
80025968:	e8bd8800 	pop	{fp, pc}
8002596c:	800ad824 	.word	0x800ad824
80025970:	8002a018 	.word	0x8002a018

80025974 <sleep>:
80025974:	e92d4800 	push	{fp, lr}
80025978:	e28db004 	add	fp, sp, #4
8002597c:	e24dd008 	sub	sp, sp, #8
80025980:	e50b0008 	str	r0, [fp, #-8]
80025984:	e50b100c 	str	r1, [fp, #-12]
80025988:	e59f30a4 	ldr	r3, [pc, #164]	@ 80025a34 <sleep+0xc0>
8002598c:	e5933000 	ldr	r3, [r3]
80025990:	e3530000 	cmp	r3, #0
80025994:	1a000001 	bne	800259a0 <sleep+0x2c>
80025998:	e59f0098 	ldr	r0, [pc, #152]	@ 80025a38 <sleep+0xc4>
8002599c:	ebfff05a 	bl	80021b0c <panic>
800259a0:	e51b300c 	ldr	r3, [fp, #-12]
800259a4:	e3530000 	cmp	r3, #0
800259a8:	1a000001 	bne	800259b4 <sleep+0x40>
800259ac:	e59f0088 	ldr	r0, [pc, #136]	@ 80025a3c <sleep+0xc8>
800259b0:	ebfff055 	bl	80021b0c <panic>
800259b4:	e51b300c 	ldr	r3, [fp, #-12]
800259b8:	e59f2080 	ldr	r2, [pc, #128]	@ 80025a40 <sleep+0xcc>
800259bc:	e1530002 	cmp	r3, r2
800259c0:	0a000003 	beq	800259d4 <sleep+0x60>
800259c4:	e59f0074 	ldr	r0, [pc, #116]	@ 80025a40 <sleep+0xcc>
800259c8:	eb000156 	bl	80025f28 <acquire>
800259cc:	e51b000c 	ldr	r0, [fp, #-12]
800259d0:	eb00015f 	bl	80025f54 <release>
800259d4:	e59f3058 	ldr	r3, [pc, #88]	@ 80025a34 <sleep+0xc0>
800259d8:	e5933000 	ldr	r3, [r3]
800259dc:	e51b2008 	ldr	r2, [fp, #-8]
800259e0:	e5832020 	str	r2, [r3, #32]
800259e4:	e59f3048 	ldr	r3, [pc, #72]	@ 80025a34 <sleep+0xc0>
800259e8:	e5933000 	ldr	r3, [r3]
800259ec:	e3a02002 	mov	r2, #2
800259f0:	e5c3200c 	strb	r2, [r3, #12]
800259f4:	ebffff86 	bl	80025814 <sched>
800259f8:	e59f3034 	ldr	r3, [pc, #52]	@ 80025a34 <sleep+0xc0>
800259fc:	e5933000 	ldr	r3, [r3]
80025a00:	e3a02000 	mov	r2, #0
80025a04:	e5832020 	str	r2, [r3, #32]
80025a08:	e51b300c 	ldr	r3, [fp, #-12]
80025a0c:	e59f202c 	ldr	r2, [pc, #44]	@ 80025a40 <sleep+0xcc>
80025a10:	e1530002 	cmp	r3, r2
80025a14:	0a000003 	beq	80025a28 <sleep+0xb4>
80025a18:	e59f0020 	ldr	r0, [pc, #32]	@ 80025a40 <sleep+0xcc>
80025a1c:	eb00014c 	bl	80025f54 <release>
80025a20:	e51b000c 	ldr	r0, [fp, #-12]
80025a24:	eb00013f 	bl	80025f28 <acquire>
80025a28:	e1a00000 	nop			@ (mov r0, r0)
80025a2c:	e24bd004 	sub	sp, fp, #4
80025a30:	e8bd8800 	pop	{fp, pc}
80025a34:	800af95c 	.word	0x800af95c
80025a38:	80029544 	.word	0x80029544
80025a3c:	8002954c 	.word	0x8002954c
80025a40:	800ad824 	.word	0x800ad824

80025a44 <wakeup1>:
80025a44:	e92d4800 	push	{fp, lr}
80025a48:	e28db004 	add	fp, sp, #4
80025a4c:	e24dd010 	sub	sp, sp, #16
80025a50:	e50b0010 	str	r0, [fp, #-16]
80025a54:	e59f307c 	ldr	r3, [pc, #124]	@ 80025ad8 <wakeup1+0x94>
80025a58:	e50b3008 	str	r3, [fp, #-8]
80025a5c:	ea000015 	b	80025ab8 <wakeup1+0x74>
80025a60:	e51b3008 	ldr	r3, [fp, #-8]
80025a64:	e5d3300c 	ldrb	r3, [r3, #12]
80025a68:	e3530002 	cmp	r3, #2
80025a6c:	1a00000e 	bne	80025aac <wakeup1+0x68>
80025a70:	e51b3008 	ldr	r3, [fp, #-8]
80025a74:	e5933020 	ldr	r3, [r3, #32]
80025a78:	e51b2010 	ldr	r2, [fp, #-16]
80025a7c:	e1520003 	cmp	r2, r3
80025a80:	1a000009 	bne	80025aac <wakeup1+0x68>
80025a84:	e51b3008 	ldr	r3, [fp, #-8]
80025a88:	e3a02003 	mov	r2, #3
80025a8c:	e5c3200c 	strb	r2, [r3, #12]
80025a90:	e51b3008 	ldr	r3, [fp, #-8]
80025a94:	e5931010 	ldr	r1, [r3, #16]
80025a98:	e51b3008 	ldr	r3, [fp, #-8]
80025a9c:	e283306c 	add	r3, r3, #108	@ 0x6c
80025aa0:	e1a02003 	mov	r2, r3
80025aa4:	e59f0030 	ldr	r0, [pc, #48]	@ 80025adc <wakeup1+0x98>
80025aa8:	ebffef7a 	bl	80021898 <cprintf>
80025aac:	e51b3008 	ldr	r3, [fp, #-8]
80025ab0:	e2833084 	add	r3, r3, #132	@ 0x84
80025ab4:	e50b3008 	str	r3, [fp, #-8]
80025ab8:	e51b3008 	ldr	r3, [fp, #-8]
80025abc:	e59f201c 	ldr	r2, [pc, #28]	@ 80025ae0 <wakeup1+0x9c>
80025ac0:	e1530002 	cmp	r3, r2
80025ac4:	3affffe5 	bcc	80025a60 <wakeup1+0x1c>
80025ac8:	e1a00000 	nop			@ (mov r0, r0)
80025acc:	e1a00000 	nop			@ (mov r0, r0)
80025ad0:	e24bd004 	sub	sp, fp, #4
80025ad4:	e8bd8800 	pop	{fp, pc}
80025ad8:	800ad858 	.word	0x800ad858
80025adc:	80029560 	.word	0x80029560
80025ae0:	800af958 	.word	0x800af958

80025ae4 <wakeup2>:
80025ae4:	e92d4800 	push	{fp, lr}
80025ae8:	e28db004 	add	fp, sp, #4
80025aec:	e24dd010 	sub	sp, sp, #16
80025af0:	e50b0010 	str	r0, [fp, #-16]
80025af4:	e59f30c0 	ldr	r3, [pc, #192]	@ 80025bbc <wakeup2+0xd8>
80025af8:	e50b3008 	str	r3, [fp, #-8]
80025afc:	ea000026 	b	80025b9c <wakeup2+0xb8>
80025b00:	e51b3008 	ldr	r3, [fp, #-8]
80025b04:	e5d3300c 	ldrb	r3, [r3, #12]
80025b08:	e3530002 	cmp	r3, #2
80025b0c:	1a00001f 	bne	80025b90 <wakeup2+0xac>
80025b10:	e51b3008 	ldr	r3, [fp, #-8]
80025b14:	e5933020 	ldr	r3, [r3, #32]
80025b18:	e51b2010 	ldr	r2, [fp, #-16]
80025b1c:	e1520003 	cmp	r2, r3
80025b20:	1a00001a 	bne	80025b90 <wakeup2+0xac>
80025b24:	e51b3008 	ldr	r3, [fp, #-8]
80025b28:	e5933080 	ldr	r3, [r3, #128]	@ 0x80
80025b2c:	e3530000 	cmp	r3, #0
80025b30:	da00000c 	ble	80025b68 <wakeup2+0x84>
80025b34:	e51b3008 	ldr	r3, [fp, #-8]
80025b38:	e5933080 	ldr	r3, [r3, #128]	@ 0x80
80025b3c:	e2432001 	sub	r2, r3, #1
80025b40:	e51b3008 	ldr	r3, [fp, #-8]
80025b44:	e5832080 	str	r2, [r3, #128]	@ 0x80
80025b48:	e51b3008 	ldr	r3, [fp, #-8]
80025b4c:	e5931010 	ldr	r1, [r3, #16]
80025b50:	e51b3008 	ldr	r3, [fp, #-8]
80025b54:	e5933080 	ldr	r3, [r3, #128]	@ 0x80
80025b58:	e1a02003 	mov	r2, r3
80025b5c:	e59f005c 	ldr	r0, [pc, #92]	@ 80025bc0 <wakeup2+0xdc>
80025b60:	ebffef4c 	bl	80021898 <cprintf>
80025b64:	ea000009 	b	80025b90 <wakeup2+0xac>
80025b68:	e51b3008 	ldr	r3, [fp, #-8]
80025b6c:	e3a02003 	mov	r2, #3
80025b70:	e5c3200c 	strb	r2, [r3, #12]
80025b74:	e51b3008 	ldr	r3, [fp, #-8]
80025b78:	e5931010 	ldr	r1, [r3, #16]
80025b7c:	e51b3008 	ldr	r3, [fp, #-8]
80025b80:	e283306c 	add	r3, r3, #108	@ 0x6c
80025b84:	e1a02003 	mov	r2, r3
80025b88:	e59f0034 	ldr	r0, [pc, #52]	@ 80025bc4 <wakeup2+0xe0>
80025b8c:	ebffef41 	bl	80021898 <cprintf>
80025b90:	e51b3008 	ldr	r3, [fp, #-8]
80025b94:	e2833084 	add	r3, r3, #132	@ 0x84
80025b98:	e50b3008 	str	r3, [fp, #-8]
80025b9c:	e51b3008 	ldr	r3, [fp, #-8]
80025ba0:	e59f2020 	ldr	r2, [pc, #32]	@ 80025bc8 <wakeup2+0xe4>
80025ba4:	e1530002 	cmp	r3, r2
80025ba8:	3affffd4 	bcc	80025b00 <wakeup2+0x1c>
80025bac:	e1a00000 	nop			@ (mov r0, r0)
80025bb0:	e1a00000 	nop			@ (mov r0, r0)
80025bb4:	e24bd004 	sub	sp, fp, #4
80025bb8:	e8bd8800 	pop	{fp, pc}
80025bbc:	800ad858 	.word	0x800ad858
80025bc0:	80029584 	.word	0x80029584
80025bc4:	800295a4 	.word	0x800295a4
80025bc8:	800af958 	.word	0x800af958

80025bcc <wakeup>:
80025bcc:	e92d4800 	push	{fp, lr}
80025bd0:	e28db004 	add	fp, sp, #4
80025bd4:	e24dd008 	sub	sp, sp, #8
80025bd8:	e50b0008 	str	r0, [fp, #-8]
80025bdc:	e59f0038 	ldr	r0, [pc, #56]	@ 80025c1c <wakeup+0x50>
80025be0:	eb0000d0 	bl	80025f28 <acquire>
80025be4:	e51b3008 	ldr	r3, [fp, #-8]
80025be8:	e59f2030 	ldr	r2, [pc, #48]	@ 80025c20 <wakeup+0x54>
80025bec:	e1530002 	cmp	r3, r2
80025bf0:	1a000002 	bne	80025c00 <wakeup+0x34>
80025bf4:	e51b0008 	ldr	r0, [fp, #-8]
80025bf8:	ebffffb9 	bl	80025ae4 <wakeup2>
80025bfc:	ea000001 	b	80025c08 <wakeup+0x3c>
80025c00:	e51b0008 	ldr	r0, [fp, #-8]
80025c04:	ebffff8e 	bl	80025a44 <wakeup1>
80025c08:	e59f000c 	ldr	r0, [pc, #12]	@ 80025c1c <wakeup+0x50>
80025c0c:	eb0000d0 	bl	80025f54 <release>
80025c10:	e1a00000 	nop			@ (mov r0, r0)
80025c14:	e24bd004 	sub	sp, fp, #4
80025c18:	e8bd8800 	pop	{fp, pc}
80025c1c:	800ad824 	.word	0x800ad824
80025c20:	800afa54 	.word	0x800afa54

80025c24 <kill>:
80025c24:	e92d4800 	push	{fp, lr}
80025c28:	e28db004 	add	fp, sp, #4
80025c2c:	e24dd010 	sub	sp, sp, #16
80025c30:	e50b0010 	str	r0, [fp, #-16]
80025c34:	e59f008c 	ldr	r0, [pc, #140]	@ 80025cc8 <kill+0xa4>
80025c38:	eb0000ba 	bl	80025f28 <acquire>
80025c3c:	e59f3088 	ldr	r3, [pc, #136]	@ 80025ccc <kill+0xa8>
80025c40:	e50b3008 	str	r3, [fp, #-8]
80025c44:	ea000015 	b	80025ca0 <kill+0x7c>
80025c48:	e51b3008 	ldr	r3, [fp, #-8]
80025c4c:	e5933010 	ldr	r3, [r3, #16]
80025c50:	e51b2010 	ldr	r2, [fp, #-16]
80025c54:	e1520003 	cmp	r2, r3
80025c58:	1a00000d 	bne	80025c94 <kill+0x70>
80025c5c:	e51b3008 	ldr	r3, [fp, #-8]
80025c60:	e3a02001 	mov	r2, #1
80025c64:	e5832024 	str	r2, [r3, #36]	@ 0x24
80025c68:	e51b3008 	ldr	r3, [fp, #-8]
80025c6c:	e5d3300c 	ldrb	r3, [r3, #12]
80025c70:	e3530002 	cmp	r3, #2
80025c74:	1a000002 	bne	80025c84 <kill+0x60>
80025c78:	e51b3008 	ldr	r3, [fp, #-8]
80025c7c:	e3a02003 	mov	r2, #3
80025c80:	e5c3200c 	strb	r2, [r3, #12]
80025c84:	e59f003c 	ldr	r0, [pc, #60]	@ 80025cc8 <kill+0xa4>
80025c88:	eb0000b1 	bl	80025f54 <release>
80025c8c:	e3a03000 	mov	r3, #0
80025c90:	ea000009 	b	80025cbc <kill+0x98>
80025c94:	e51b3008 	ldr	r3, [fp, #-8]
80025c98:	e2833084 	add	r3, r3, #132	@ 0x84
80025c9c:	e50b3008 	str	r3, [fp, #-8]
80025ca0:	e51b3008 	ldr	r3, [fp, #-8]
80025ca4:	e59f2024 	ldr	r2, [pc, #36]	@ 80025cd0 <kill+0xac>
80025ca8:	e1530002 	cmp	r3, r2
80025cac:	3affffe5 	bcc	80025c48 <kill+0x24>
80025cb0:	e59f0010 	ldr	r0, [pc, #16]	@ 80025cc8 <kill+0xa4>
80025cb4:	eb0000a6 	bl	80025f54 <release>
80025cb8:	e3e03000 	mvn	r3, #0
80025cbc:	e1a00003 	mov	r0, r3
80025cc0:	e24bd004 	sub	sp, fp, #4
80025cc4:	e8bd8800 	pop	{fp, pc}
80025cc8:	800ad824 	.word	0x800ad824
80025ccc:	800ad858 	.word	0x800ad858
80025cd0:	800af958 	.word	0x800af958

80025cd4 <procdump>:
80025cd4:	e92d4800 	push	{fp, lr}
80025cd8:	e28db004 	add	fp, sp, #4
80025cdc:	e24dd008 	sub	sp, sp, #8
80025ce0:	e59f30b8 	ldr	r3, [pc, #184]	@ 80025da0 <procdump+0xcc>
80025ce4:	e50b3008 	str	r3, [fp, #-8]
80025ce8:	ea000023 	b	80025d7c <procdump+0xa8>
80025cec:	e51b3008 	ldr	r3, [fp, #-8]
80025cf0:	e5d3300c 	ldrb	r3, [r3, #12]
80025cf4:	e3530000 	cmp	r3, #0
80025cf8:	0a00001b 	beq	80025d6c <procdump+0x98>
80025cfc:	e51b3008 	ldr	r3, [fp, #-8]
80025d00:	e5d3300c 	ldrb	r3, [r3, #12]
80025d04:	e3530005 	cmp	r3, #5
80025d08:	8a00000d 	bhi	80025d44 <procdump+0x70>
80025d0c:	e51b3008 	ldr	r3, [fp, #-8]
80025d10:	e5d3300c 	ldrb	r3, [r3, #12]
80025d14:	e1a02003 	mov	r2, r3
80025d18:	e59f3084 	ldr	r3, [pc, #132]	@ 80025da4 <procdump+0xd0>
80025d1c:	e7933102 	ldr	r3, [r3, r2, lsl #2]
80025d20:	e3530000 	cmp	r3, #0
80025d24:	0a000006 	beq	80025d44 <procdump+0x70>
80025d28:	e51b3008 	ldr	r3, [fp, #-8]
80025d2c:	e5d3300c 	ldrb	r3, [r3, #12]
80025d30:	e1a02003 	mov	r2, r3
80025d34:	e59f3068 	ldr	r3, [pc, #104]	@ 80025da4 <procdump+0xd0>
80025d38:	e7933102 	ldr	r3, [r3, r2, lsl #2]
80025d3c:	e50b300c 	str	r3, [fp, #-12]
80025d40:	ea000001 	b	80025d4c <procdump+0x78>
80025d44:	e59f305c 	ldr	r3, [pc, #92]	@ 80025da8 <procdump+0xd4>
80025d48:	e50b300c 	str	r3, [fp, #-12]
80025d4c:	e51b3008 	ldr	r3, [fp, #-8]
80025d50:	e5931010 	ldr	r1, [r3, #16]
80025d54:	e51b3008 	ldr	r3, [fp, #-8]
80025d58:	e283306c 	add	r3, r3, #108	@ 0x6c
80025d5c:	e51b200c 	ldr	r2, [fp, #-12]
80025d60:	e59f0044 	ldr	r0, [pc, #68]	@ 80025dac <procdump+0xd8>
80025d64:	ebffeecb 	bl	80021898 <cprintf>
80025d68:	ea000000 	b	80025d70 <procdump+0x9c>
80025d6c:	e1a00000 	nop			@ (mov r0, r0)
80025d70:	e51b3008 	ldr	r3, [fp, #-8]
80025d74:	e2833084 	add	r3, r3, #132	@ 0x84
80025d78:	e50b3008 	str	r3, [fp, #-8]
80025d7c:	e51b3008 	ldr	r3, [fp, #-8]
80025d80:	e59f2028 	ldr	r2, [pc, #40]	@ 80025db0 <procdump+0xdc>
80025d84:	e1530002 	cmp	r3, r2
80025d88:	3affffd7 	bcc	80025cec <procdump+0x18>
80025d8c:	e59f0020 	ldr	r0, [pc, #32]	@ 80025db4 <procdump+0xe0>
80025d90:	ebffea9d 	bl	8002080c <show_callstk>
80025d94:	e1a00000 	nop			@ (mov r0, r0)
80025d98:	e24bd004 	sub	sp, fp, #4
80025d9c:	e8bd8800 	pop	{fp, pc}
80025da0:	800ad858 	.word	0x800ad858
80025da4:	8002a01c 	.word	0x8002a01c
80025da8:	800295c0 	.word	0x800295c0
80025dac:	800295c4 	.word	0x800295c4
80025db0:	800af958 	.word	0x800af958
80025db4:	800295d0 	.word	0x800295d0

80025db8 <disproc>:
80025db8:	e92d4800 	push	{fp, lr}
80025dbc:	e28db004 	add	fp, sp, #4
80025dc0:	e24dd018 	sub	sp, sp, #24
80025dc4:	e59f00fc 	ldr	r0, [pc, #252]	@ 80025ec8 <disproc+0x110>
80025dc8:	ebffeeb2 	bl	80021898 <cprintf>
80025dcc:	e59f30f8 	ldr	r3, [pc, #248]	@ 80025ecc <disproc+0x114>
80025dd0:	e50b3008 	str	r3, [fp, #-8]
80025dd4:	ea000033 	b	80025ea8 <disproc+0xf0>
80025dd8:	e51b3008 	ldr	r3, [fp, #-8]
80025ddc:	e5d3300c 	ldrb	r3, [r3, #12]
80025de0:	e3530000 	cmp	r3, #0
80025de4:	0a00002b 	beq	80025e98 <disproc+0xe0>
80025de8:	e51b3008 	ldr	r3, [fp, #-8]
80025dec:	e5d3300c 	ldrb	r3, [r3, #12]
80025df0:	e3530005 	cmp	r3, #5
80025df4:	8a00000d 	bhi	80025e30 <disproc+0x78>
80025df8:	e51b3008 	ldr	r3, [fp, #-8]
80025dfc:	e5d3300c 	ldrb	r3, [r3, #12]
80025e00:	e1a02003 	mov	r2, r3
80025e04:	e59f30c4 	ldr	r3, [pc, #196]	@ 80025ed0 <disproc+0x118>
80025e08:	e7933102 	ldr	r3, [r3, r2, lsl #2]
80025e0c:	e3530000 	cmp	r3, #0
80025e10:	0a000006 	beq	80025e30 <disproc+0x78>
80025e14:	e51b3008 	ldr	r3, [fp, #-8]
80025e18:	e5d3300c 	ldrb	r3, [r3, #12]
80025e1c:	e1a02003 	mov	r2, r3
80025e20:	e59f30a8 	ldr	r3, [pc, #168]	@ 80025ed0 <disproc+0x118>
80025e24:	e7933102 	ldr	r3, [r3, r2, lsl #2]
80025e28:	e50b300c 	str	r3, [fp, #-12]
80025e2c:	ea000001 	b	80025e38 <disproc+0x80>
80025e30:	e59f309c 	ldr	r3, [pc, #156]	@ 80025ed4 <disproc+0x11c>
80025e34:	e50b300c 	str	r3, [fp, #-12]
80025e38:	e51b3008 	ldr	r3, [fp, #-8]
80025e3c:	e5933010 	ldr	r3, [r3, #16]
80025e40:	e3530001 	cmp	r3, #1
80025e44:	0a000003 	beq	80025e58 <disproc+0xa0>
80025e48:	e51b3008 	ldr	r3, [fp, #-8]
80025e4c:	e5933014 	ldr	r3, [r3, #20]
80025e50:	e5933010 	ldr	r3, [r3, #16]
80025e54:	ea000000 	b	80025e5c <disproc+0xa4>
80025e58:	e3a03000 	mov	r3, #0
80025e5c:	e50b3010 	str	r3, [fp, #-16]
80025e60:	e51b3008 	ldr	r3, [fp, #-8]
80025e64:	e5931010 	ldr	r1, [r3, #16]
80025e68:	e51b3008 	ldr	r3, [fp, #-8]
80025e6c:	e283206c 	add	r2, r3, #108	@ 0x6c
80025e70:	e51b3008 	ldr	r3, [fp, #-8]
80025e74:	e593307c 	ldr	r3, [r3, #124]	@ 0x7c
80025e78:	e58d3004 	str	r3, [sp, #4]
80025e7c:	e51b300c 	ldr	r3, [fp, #-12]
80025e80:	e58d3000 	str	r3, [sp]
80025e84:	e1a03002 	mov	r3, r2
80025e88:	e51b2010 	ldr	r2, [fp, #-16]
80025e8c:	e59f0044 	ldr	r0, [pc, #68]	@ 80025ed8 <disproc+0x120>
80025e90:	ebffee80 	bl	80021898 <cprintf>
80025e94:	ea000000 	b	80025e9c <disproc+0xe4>
80025e98:	e1a00000 	nop			@ (mov r0, r0)
80025e9c:	e51b3008 	ldr	r3, [fp, #-8]
80025ea0:	e2833084 	add	r3, r3, #132	@ 0x84
80025ea4:	e50b3008 	str	r3, [fp, #-8]
80025ea8:	e51b3008 	ldr	r3, [fp, #-8]
80025eac:	e59f2028 	ldr	r2, [pc, #40]	@ 80025edc <disproc+0x124>
80025eb0:	e1530002 	cmp	r3, r2
80025eb4:	3affffc7 	bcc	80025dd8 <disproc+0x20>
80025eb8:	e1a00000 	nop			@ (mov r0, r0)
80025ebc:	e1a00000 	nop			@ (mov r0, r0)
80025ec0:	e24bd004 	sub	sp, fp, #4
80025ec4:	e8bd8800 	pop	{fp, pc}
80025ec8:	800295dc 	.word	0x800295dc
80025ecc:	800ad858 	.word	0x800ad858
80025ed0:	8002a034 	.word	0x8002a034
80025ed4:	800295c0 	.word	0x800295c0
80025ed8:	80029600 	.word	0x80029600
80025edc:	800af958 	.word	0x800af958

80025ee0 <initlock>:
80025ee0:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
80025ee4:	e28db000 	add	fp, sp, #0
80025ee8:	e24dd00c 	sub	sp, sp, #12
80025eec:	e50b0008 	str	r0, [fp, #-8]
80025ef0:	e50b100c 	str	r1, [fp, #-12]
80025ef4:	e51b3008 	ldr	r3, [fp, #-8]
80025ef8:	e51b200c 	ldr	r2, [fp, #-12]
80025efc:	e5832004 	str	r2, [r3, #4]
80025f00:	e51b3008 	ldr	r3, [fp, #-8]
80025f04:	e3a02000 	mov	r2, #0
80025f08:	e5832000 	str	r2, [r3]
80025f0c:	e51b3008 	ldr	r3, [fp, #-8]
80025f10:	e3a02000 	mov	r2, #0
80025f14:	e5832008 	str	r2, [r3, #8]
80025f18:	e1a00000 	nop			@ (mov r0, r0)
80025f1c:	e28bd000 	add	sp, fp, #0
80025f20:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
80025f24:	e12fff1e 	bx	lr

80025f28 <acquire>:
80025f28:	e92d4800 	push	{fp, lr}
80025f2c:	e28db004 	add	fp, sp, #4
80025f30:	e24dd008 	sub	sp, sp, #8
80025f34:	e50b0008 	str	r0, [fp, #-8]
80025f38:	ebffe9bb 	bl	8002062c <pushcli>
80025f3c:	e51b3008 	ldr	r3, [fp, #-8]
80025f40:	e3a02001 	mov	r2, #1
80025f44:	e5832000 	str	r2, [r3]
80025f48:	e1a00000 	nop			@ (mov r0, r0)
80025f4c:	e24bd004 	sub	sp, fp, #4
80025f50:	e8bd8800 	pop	{fp, pc}

80025f54 <release>:
80025f54:	e92d4800 	push	{fp, lr}
80025f58:	e28db004 	add	fp, sp, #4
80025f5c:	e24dd008 	sub	sp, sp, #8
80025f60:	e50b0008 	str	r0, [fp, #-8]
80025f64:	e51b3008 	ldr	r3, [fp, #-8]
80025f68:	e3a02000 	mov	r2, #0
80025f6c:	e5832000 	str	r2, [r3]
80025f70:	ebffe9c2 	bl	80020680 <popcli>
80025f74:	e1a00000 	nop			@ (mov r0, r0)
80025f78:	e24bd004 	sub	sp, fp, #4
80025f7c:	e8bd8800 	pop	{fp, pc}

80025f80 <holding>:
80025f80:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
80025f84:	e28db000 	add	fp, sp, #0
80025f88:	e24dd00c 	sub	sp, sp, #12
80025f8c:	e50b0008 	str	r0, [fp, #-8]
80025f90:	e51b3008 	ldr	r3, [fp, #-8]
80025f94:	e5933000 	ldr	r3, [r3]
80025f98:	e1a00003 	mov	r0, r3
80025f9c:	e28bd000 	add	sp, fp, #0
80025fa0:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
80025fa4:	e12fff1e 	bx	lr

80025fa8 <swtch>:
80025fa8:	e92d5ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, ip, lr}
80025fac:	e580d000 	str	sp, [r0]
80025fb0:	e1a0d001 	mov	sp, r1
80025fb4:	e8bd5ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, ip, lr}
80025fb8:	e12fff1e 	bx	lr

80025fbc <fetchint>:
80025fbc:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
80025fc0:	e28db000 	add	fp, sp, #0
80025fc4:	e24dd00c 	sub	sp, sp, #12
80025fc8:	e50b0008 	str	r0, [fp, #-8]
80025fcc:	e50b100c 	str	r1, [fp, #-12]
80025fd0:	e59f3058 	ldr	r3, [pc, #88]	@ 80026030 <fetchint+0x74>
80025fd4:	e5933000 	ldr	r3, [r3]
80025fd8:	e5933000 	ldr	r3, [r3]
80025fdc:	e51b2008 	ldr	r2, [fp, #-8]
80025fe0:	e1520003 	cmp	r2, r3
80025fe4:	2a000006 	bcs	80026004 <fetchint+0x48>
80025fe8:	e51b3008 	ldr	r3, [fp, #-8]
80025fec:	e2832004 	add	r2, r3, #4
80025ff0:	e59f3038 	ldr	r3, [pc, #56]	@ 80026030 <fetchint+0x74>
80025ff4:	e5933000 	ldr	r3, [r3]
80025ff8:	e5933000 	ldr	r3, [r3]
80025ffc:	e1520003 	cmp	r2, r3
80026000:	9a000001 	bls	8002600c <fetchint+0x50>
80026004:	e3e03000 	mvn	r3, #0
80026008:	ea000004 	b	80026020 <fetchint+0x64>
8002600c:	e51b3008 	ldr	r3, [fp, #-8]
80026010:	e5932000 	ldr	r2, [r3]
80026014:	e51b300c 	ldr	r3, [fp, #-12]
80026018:	e5832000 	str	r2, [r3]
8002601c:	e3a03000 	mov	r3, #0
80026020:	e1a00003 	mov	r0, r3
80026024:	e28bd000 	add	sp, fp, #0
80026028:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
8002602c:	e12fff1e 	bx	lr
80026030:	800af95c 	.word	0x800af95c

80026034 <fetchstr>:
80026034:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
80026038:	e28db000 	add	fp, sp, #0
8002603c:	e24dd014 	sub	sp, sp, #20
80026040:	e50b0010 	str	r0, [fp, #-16]
80026044:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
80026048:	e59f3098 	ldr	r3, [pc, #152]	@ 800260e8 <fetchstr+0xb4>
8002604c:	e5933000 	ldr	r3, [r3]
80026050:	e5933000 	ldr	r3, [r3]
80026054:	e51b2010 	ldr	r2, [fp, #-16]
80026058:	e1520003 	cmp	r2, r3
8002605c:	3a000001 	bcc	80026068 <fetchstr+0x34>
80026060:	e3e03000 	mvn	r3, #0
80026064:	ea00001b 	b	800260d8 <fetchstr+0xa4>
80026068:	e51b2010 	ldr	r2, [fp, #-16]
8002606c:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
80026070:	e5832000 	str	r2, [r3]
80026074:	e59f306c 	ldr	r3, [pc, #108]	@ 800260e8 <fetchstr+0xb4>
80026078:	e5933000 	ldr	r3, [r3]
8002607c:	e5933000 	ldr	r3, [r3]
80026080:	e50b300c 	str	r3, [fp, #-12]
80026084:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
80026088:	e5933000 	ldr	r3, [r3]
8002608c:	e50b3008 	str	r3, [fp, #-8]
80026090:	ea00000b 	b	800260c4 <fetchstr+0x90>
80026094:	e51b3008 	ldr	r3, [fp, #-8]
80026098:	e5d33000 	ldrb	r3, [r3]
8002609c:	e3530000 	cmp	r3, #0
800260a0:	1a000004 	bne	800260b8 <fetchstr+0x84>
800260a4:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
800260a8:	e5933000 	ldr	r3, [r3]
800260ac:	e51b2008 	ldr	r2, [fp, #-8]
800260b0:	e0423003 	sub	r3, r2, r3
800260b4:	ea000007 	b	800260d8 <fetchstr+0xa4>
800260b8:	e51b3008 	ldr	r3, [fp, #-8]
800260bc:	e2833001 	add	r3, r3, #1
800260c0:	e50b3008 	str	r3, [fp, #-8]
800260c4:	e51b2008 	ldr	r2, [fp, #-8]
800260c8:	e51b300c 	ldr	r3, [fp, #-12]
800260cc:	e1520003 	cmp	r2, r3
800260d0:	3affffef 	bcc	80026094 <fetchstr+0x60>
800260d4:	e3e03000 	mvn	r3, #0
800260d8:	e1a00003 	mov	r0, r3
800260dc:	e28bd000 	add	sp, fp, #0
800260e0:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
800260e4:	e12fff1e 	bx	lr
800260e8:	800af95c 	.word	0x800af95c

800260ec <argint>:
800260ec:	e92d4800 	push	{fp, lr}
800260f0:	e28db004 	add	fp, sp, #4
800260f4:	e24dd008 	sub	sp, sp, #8
800260f8:	e50b0008 	str	r0, [fp, #-8]
800260fc:	e50b100c 	str	r1, [fp, #-12]
80026100:	e51b3008 	ldr	r3, [fp, #-8]
80026104:	e3530003 	cmp	r3, #3
80026108:	da000001 	ble	80026114 <argint+0x28>
8002610c:	e59f003c 	ldr	r0, [pc, #60]	@ 80026150 <argint+0x64>
80026110:	ebffee7d 	bl	80021b0c <panic>
80026114:	e59f3038 	ldr	r3, [pc, #56]	@ 80026154 <argint+0x68>
80026118:	e5933000 	ldr	r3, [r3]
8002611c:	e5933018 	ldr	r3, [r3, #24]
80026120:	e2832014 	add	r2, r3, #20
80026124:	e51b3008 	ldr	r3, [fp, #-8]
80026128:	e1a03103 	lsl	r3, r3, #2
8002612c:	e0823003 	add	r3, r2, r3
80026130:	e5933000 	ldr	r3, [r3]
80026134:	e1a02003 	mov	r2, r3
80026138:	e51b300c 	ldr	r3, [fp, #-12]
8002613c:	e5832000 	str	r2, [r3]
80026140:	e3a03000 	mov	r3, #0
80026144:	e1a00003 	mov	r0, r3
80026148:	e24bd004 	sub	sp, fp, #4
8002614c:	e8bd8800 	pop	{fp, pc}
80026150:	80029644 	.word	0x80029644
80026154:	800af95c 	.word	0x800af95c

80026158 <argptr>:
80026158:	e92d4800 	push	{fp, lr}
8002615c:	e28db004 	add	fp, sp, #4
80026160:	e24dd018 	sub	sp, sp, #24
80026164:	e50b0010 	str	r0, [fp, #-16]
80026168:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
8002616c:	e50b2018 	str	r2, [fp, #-24]	@ 0xffffffe8
80026170:	e24b3008 	sub	r3, fp, #8
80026174:	e1a01003 	mov	r1, r3
80026178:	e51b0010 	ldr	r0, [fp, #-16]
8002617c:	ebffffda 	bl	800260ec <argint>
80026180:	e1a03000 	mov	r3, r0
80026184:	e3530000 	cmp	r3, #0
80026188:	aa000001 	bge	80026194 <argptr+0x3c>
8002618c:	e3e03000 	mvn	r3, #0
80026190:	ea000015 	b	800261ec <argptr+0x94>
80026194:	e59f305c 	ldr	r3, [pc, #92]	@ 800261f8 <argptr+0xa0>
80026198:	e5933000 	ldr	r3, [r3]
8002619c:	e5933000 	ldr	r3, [r3]
800261a0:	e51b2008 	ldr	r2, [fp, #-8]
800261a4:	e1530002 	cmp	r3, r2
800261a8:	9a000008 	bls	800261d0 <argptr+0x78>
800261ac:	e51b3008 	ldr	r3, [fp, #-8]
800261b0:	e1a02003 	mov	r2, r3
800261b4:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
800261b8:	e0822003 	add	r2, r2, r3
800261bc:	e59f3034 	ldr	r3, [pc, #52]	@ 800261f8 <argptr+0xa0>
800261c0:	e5933000 	ldr	r3, [r3]
800261c4:	e5933000 	ldr	r3, [r3]
800261c8:	e1520003 	cmp	r2, r3
800261cc:	9a000001 	bls	800261d8 <argptr+0x80>
800261d0:	e3e03000 	mvn	r3, #0
800261d4:	ea000004 	b	800261ec <argptr+0x94>
800261d8:	e51b3008 	ldr	r3, [fp, #-8]
800261dc:	e1a02003 	mov	r2, r3
800261e0:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
800261e4:	e5832000 	str	r2, [r3]
800261e8:	e3a03000 	mov	r3, #0
800261ec:	e1a00003 	mov	r0, r3
800261f0:	e24bd004 	sub	sp, fp, #4
800261f4:	e8bd8800 	pop	{fp, pc}
800261f8:	800af95c 	.word	0x800af95c

800261fc <argstr>:
800261fc:	e92d4800 	push	{fp, lr}
80026200:	e28db004 	add	fp, sp, #4
80026204:	e24dd010 	sub	sp, sp, #16
80026208:	e50b0010 	str	r0, [fp, #-16]
8002620c:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
80026210:	e24b3008 	sub	r3, fp, #8
80026214:	e1a01003 	mov	r1, r3
80026218:	e51b0010 	ldr	r0, [fp, #-16]
8002621c:	ebffffb2 	bl	800260ec <argint>
80026220:	e1a03000 	mov	r3, r0
80026224:	e3530000 	cmp	r3, #0
80026228:	aa000001 	bge	80026234 <argstr+0x38>
8002622c:	e3e03000 	mvn	r3, #0
80026230:	ea000004 	b	80026248 <argstr+0x4c>
80026234:	e51b3008 	ldr	r3, [fp, #-8]
80026238:	e51b1014 	ldr	r1, [fp, #-20]	@ 0xffffffec
8002623c:	e1a00003 	mov	r0, r3
80026240:	ebffff7b 	bl	80026034 <fetchstr>
80026244:	e1a03000 	mov	r3, r0
80026248:	e1a00003 	mov	r0, r3
8002624c:	e24bd004 	sub	sp, fp, #4
80026250:	e8bd8800 	pop	{fp, pc}

80026254 <syscall>:
80026254:	e92d4800 	push	{fp, lr}
80026258:	e28db004 	add	fp, sp, #4
8002625c:	e24dd008 	sub	sp, sp, #8
80026260:	e59f30d4 	ldr	r3, [pc, #212]	@ 8002633c <syscall+0xe8>
80026264:	e5933000 	ldr	r3, [r3]
80026268:	e5933018 	ldr	r3, [r3, #24]
8002626c:	e5933010 	ldr	r3, [r3, #16]
80026270:	e50b3008 	str	r3, [fp, #-8]
80026274:	e51b3008 	ldr	r3, [fp, #-8]
80026278:	e3530000 	cmp	r3, #0
8002627c:	da00001c 	ble	800262f4 <syscall+0xa0>
80026280:	e51b3008 	ldr	r3, [fp, #-8]
80026284:	e3530017 	cmp	r3, #23
80026288:	8a000019 	bhi	800262f4 <syscall+0xa0>
8002628c:	e59f20ac 	ldr	r2, [pc, #172]	@ 80026340 <syscall+0xec>
80026290:	e51b3008 	ldr	r3, [fp, #-8]
80026294:	e7923103 	ldr	r3, [r2, r3, lsl #2]
80026298:	e3530000 	cmp	r3, #0
8002629c:	0a000014 	beq	800262f4 <syscall+0xa0>
800262a0:	e59f3094 	ldr	r3, [pc, #148]	@ 8002633c <syscall+0xe8>
800262a4:	e5933000 	ldr	r3, [r3]
800262a8:	e593207c 	ldr	r2, [r3, #124]	@ 0x7c
800262ac:	e59f3088 	ldr	r3, [pc, #136]	@ 8002633c <syscall+0xe8>
800262b0:	e5933000 	ldr	r3, [r3]
800262b4:	e2822001 	add	r2, r2, #1
800262b8:	e583207c 	str	r2, [r3, #124]	@ 0x7c
800262bc:	e59f207c 	ldr	r2, [pc, #124]	@ 80026340 <syscall+0xec>
800262c0:	e51b3008 	ldr	r3, [fp, #-8]
800262c4:	e7923103 	ldr	r3, [r2, r3, lsl #2]
800262c8:	e12fff33 	blx	r3
800262cc:	e50b000c 	str	r0, [fp, #-12]
800262d0:	e51b3008 	ldr	r3, [fp, #-8]
800262d4:	e3530007 	cmp	r3, #7
800262d8:	0a000014 	beq	80026330 <syscall+0xdc>
800262dc:	e59f3058 	ldr	r3, [pc, #88]	@ 8002633c <syscall+0xe8>
800262e0:	e5933000 	ldr	r3, [r3]
800262e4:	e5933018 	ldr	r3, [r3, #24]
800262e8:	e51b200c 	ldr	r2, [fp, #-12]
800262ec:	e5832010 	str	r2, [r3, #16]
800262f0:	ea00000e 	b	80026330 <syscall+0xdc>
800262f4:	e59f3040 	ldr	r3, [pc, #64]	@ 8002633c <syscall+0xe8>
800262f8:	e5933000 	ldr	r3, [r3]
800262fc:	e5931010 	ldr	r1, [r3, #16]
80026300:	e59f3034 	ldr	r3, [pc, #52]	@ 8002633c <syscall+0xe8>
80026304:	e5933000 	ldr	r3, [r3]
80026308:	e283206c 	add	r2, r3, #108	@ 0x6c
8002630c:	e51b3008 	ldr	r3, [fp, #-8]
80026310:	e59f002c 	ldr	r0, [pc, #44]	@ 80026344 <syscall+0xf0>
80026314:	ebffed5f 	bl	80021898 <cprintf>
80026318:	e59f301c 	ldr	r3, [pc, #28]	@ 8002633c <syscall+0xe8>
8002631c:	e5933000 	ldr	r3, [r3]
80026320:	e5933018 	ldr	r3, [r3, #24]
80026324:	e3e02000 	mvn	r2, #0
80026328:	e5832010 	str	r2, [r3, #16]
8002632c:	e1a00000 	nop			@ (mov r0, r0)
80026330:	e1a00000 	nop			@ (mov r0, r0)
80026334:	e24bd004 	sub	sp, fp, #4
80026338:	e8bd8800 	pop	{fp, pc}
8002633c:	800af95c 	.word	0x800af95c
80026340:	8002a04c 	.word	0x8002a04c
80026344:	80029668 	.word	0x80029668

80026348 <argfd>:
80026348:	e92d4800 	push	{fp, lr}
8002634c:	e28db004 	add	fp, sp, #4
80026350:	e24dd018 	sub	sp, sp, #24
80026354:	e50b0010 	str	r0, [fp, #-16]
80026358:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
8002635c:	e50b2018 	str	r2, [fp, #-24]	@ 0xffffffe8
80026360:	e24b300c 	sub	r3, fp, #12
80026364:	e1a01003 	mov	r1, r3
80026368:	e51b0010 	ldr	r0, [fp, #-16]
8002636c:	ebffff5e 	bl	800260ec <argint>
80026370:	e1a03000 	mov	r3, r0
80026374:	e3530000 	cmp	r3, #0
80026378:	aa000001 	bge	80026384 <argfd+0x3c>
8002637c:	e3e03000 	mvn	r3, #0
80026380:	ea00001d 	b	800263fc <argfd+0xb4>
80026384:	e51b300c 	ldr	r3, [fp, #-12]
80026388:	e3530000 	cmp	r3, #0
8002638c:	ba00000b 	blt	800263c0 <argfd+0x78>
80026390:	e51b300c 	ldr	r3, [fp, #-12]
80026394:	e353000f 	cmp	r3, #15
80026398:	ca000008 	bgt	800263c0 <argfd+0x78>
8002639c:	e59f3064 	ldr	r3, [pc, #100]	@ 80026408 <argfd+0xc0>
800263a0:	e5933000 	ldr	r3, [r3]
800263a4:	e51b200c 	ldr	r2, [fp, #-12]
800263a8:	e282200a 	add	r2, r2, #10
800263ac:	e7933102 	ldr	r3, [r3, r2, lsl #2]
800263b0:	e50b3008 	str	r3, [fp, #-8]
800263b4:	e51b3008 	ldr	r3, [fp, #-8]
800263b8:	e3530000 	cmp	r3, #0
800263bc:	1a000001 	bne	800263c8 <argfd+0x80>
800263c0:	e3e03000 	mvn	r3, #0
800263c4:	ea00000c 	b	800263fc <argfd+0xb4>
800263c8:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
800263cc:	e3530000 	cmp	r3, #0
800263d0:	0a000002 	beq	800263e0 <argfd+0x98>
800263d4:	e51b200c 	ldr	r2, [fp, #-12]
800263d8:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
800263dc:	e5832000 	str	r2, [r3]
800263e0:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
800263e4:	e3530000 	cmp	r3, #0
800263e8:	0a000002 	beq	800263f8 <argfd+0xb0>
800263ec:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
800263f0:	e51b2008 	ldr	r2, [fp, #-8]
800263f4:	e5832000 	str	r2, [r3]
800263f8:	e3a03000 	mov	r3, #0
800263fc:	e1a00003 	mov	r0, r3
80026400:	e24bd004 	sub	sp, fp, #4
80026404:	e8bd8800 	pop	{fp, pc}
80026408:	800af95c 	.word	0x800af95c

8002640c <fdalloc>:
8002640c:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
80026410:	e28db000 	add	fp, sp, #0
80026414:	e24dd014 	sub	sp, sp, #20
80026418:	e50b0010 	str	r0, [fp, #-16]
8002641c:	e3a03000 	mov	r3, #0
80026420:	e50b3008 	str	r3, [fp, #-8]
80026424:	ea000011 	b	80026470 <fdalloc+0x64>
80026428:	e59f3060 	ldr	r3, [pc, #96]	@ 80026490 <fdalloc+0x84>
8002642c:	e5933000 	ldr	r3, [r3]
80026430:	e51b2008 	ldr	r2, [fp, #-8]
80026434:	e282200a 	add	r2, r2, #10
80026438:	e7933102 	ldr	r3, [r3, r2, lsl #2]
8002643c:	e3530000 	cmp	r3, #0
80026440:	1a000007 	bne	80026464 <fdalloc+0x58>
80026444:	e59f3044 	ldr	r3, [pc, #68]	@ 80026490 <fdalloc+0x84>
80026448:	e5933000 	ldr	r3, [r3]
8002644c:	e51b2008 	ldr	r2, [fp, #-8]
80026450:	e282200a 	add	r2, r2, #10
80026454:	e51b1010 	ldr	r1, [fp, #-16]
80026458:	e7831102 	str	r1, [r3, r2, lsl #2]
8002645c:	e51b3008 	ldr	r3, [fp, #-8]
80026460:	ea000006 	b	80026480 <fdalloc+0x74>
80026464:	e51b3008 	ldr	r3, [fp, #-8]
80026468:	e2833001 	add	r3, r3, #1
8002646c:	e50b3008 	str	r3, [fp, #-8]
80026470:	e51b3008 	ldr	r3, [fp, #-8]
80026474:	e353000f 	cmp	r3, #15
80026478:	daffffea 	ble	80026428 <fdalloc+0x1c>
8002647c:	e3e03000 	mvn	r3, #0
80026480:	e1a00003 	mov	r0, r3
80026484:	e28bd000 	add	sp, fp, #0
80026488:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
8002648c:	e12fff1e 	bx	lr
80026490:	800af95c 	.word	0x800af95c

80026494 <sys_dup>:
80026494:	e92d4800 	push	{fp, lr}
80026498:	e28db004 	add	fp, sp, #4
8002649c:	e24dd008 	sub	sp, sp, #8
800264a0:	e24b300c 	sub	r3, fp, #12
800264a4:	e1a02003 	mov	r2, r3
800264a8:	e3a01000 	mov	r1, #0
800264ac:	e3a00000 	mov	r0, #0
800264b0:	ebffffa4 	bl	80026348 <argfd>
800264b4:	e1a03000 	mov	r3, r0
800264b8:	e3530000 	cmp	r3, #0
800264bc:	aa000001 	bge	800264c8 <sys_dup+0x34>
800264c0:	e3e03000 	mvn	r3, #0
800264c4:	ea00000c 	b	800264fc <sys_dup+0x68>
800264c8:	e51b300c 	ldr	r3, [fp, #-12]
800264cc:	e1a00003 	mov	r0, r3
800264d0:	ebffffcd 	bl	8002640c <fdalloc>
800264d4:	e50b0008 	str	r0, [fp, #-8]
800264d8:	e51b3008 	ldr	r3, [fp, #-8]
800264dc:	e3530000 	cmp	r3, #0
800264e0:	aa000001 	bge	800264ec <sys_dup+0x58>
800264e4:	e3e03000 	mvn	r3, #0
800264e8:	ea000003 	b	800264fc <sys_dup+0x68>
800264ec:	e51b300c 	ldr	r3, [fp, #-12]
800264f0:	e1a00003 	mov	r0, r3
800264f4:	ebfff06d 	bl	800226b0 <filedup>
800264f8:	e51b3008 	ldr	r3, [fp, #-8]
800264fc:	e1a00003 	mov	r0, r3
80026500:	e24bd004 	sub	sp, fp, #4
80026504:	e8bd8800 	pop	{fp, pc}

80026508 <sys_read>:
80026508:	e92d4800 	push	{fp, lr}
8002650c:	e28db004 	add	fp, sp, #4
80026510:	e24dd010 	sub	sp, sp, #16
80026514:	e24b3008 	sub	r3, fp, #8
80026518:	e1a02003 	mov	r2, r3
8002651c:	e3a01000 	mov	r1, #0
80026520:	e3a00000 	mov	r0, #0
80026524:	ebffff87 	bl	80026348 <argfd>
80026528:	e1a03000 	mov	r3, r0
8002652c:	e3530000 	cmp	r3, #0
80026530:	ba00000e 	blt	80026570 <sys_read+0x68>
80026534:	e24b300c 	sub	r3, fp, #12
80026538:	e1a01003 	mov	r1, r3
8002653c:	e3a00002 	mov	r0, #2
80026540:	ebfffee9 	bl	800260ec <argint>
80026544:	e1a03000 	mov	r3, r0
80026548:	e3530000 	cmp	r3, #0
8002654c:	ba000007 	blt	80026570 <sys_read+0x68>
80026550:	e51b200c 	ldr	r2, [fp, #-12]
80026554:	e24b3010 	sub	r3, fp, #16
80026558:	e1a01003 	mov	r1, r3
8002655c:	e3a00001 	mov	r0, #1
80026560:	ebfffefc 	bl	80026158 <argptr>
80026564:	e1a03000 	mov	r3, r0
80026568:	e3530000 	cmp	r3, #0
8002656c:	aa000001 	bge	80026578 <sys_read+0x70>
80026570:	e3e03000 	mvn	r3, #0
80026574:	ea000005 	b	80026590 <sys_read+0x88>
80026578:	e51b3008 	ldr	r3, [fp, #-8]
8002657c:	e51b1010 	ldr	r1, [fp, #-16]
80026580:	e51b200c 	ldr	r2, [fp, #-12]
80026584:	e1a00003 	mov	r0, r3
80026588:	ebfff0b9 	bl	80022874 <fileread>
8002658c:	e1a03000 	mov	r3, r0
80026590:	e1a00003 	mov	r0, r3
80026594:	e24bd004 	sub	sp, fp, #4
80026598:	e8bd8800 	pop	{fp, pc}

8002659c <sys_write>:
8002659c:	e92d4800 	push	{fp, lr}
800265a0:	e28db004 	add	fp, sp, #4
800265a4:	e24dd010 	sub	sp, sp, #16
800265a8:	e24b3008 	sub	r3, fp, #8
800265ac:	e1a02003 	mov	r2, r3
800265b0:	e3a01000 	mov	r1, #0
800265b4:	e3a00000 	mov	r0, #0
800265b8:	ebffff62 	bl	80026348 <argfd>
800265bc:	e1a03000 	mov	r3, r0
800265c0:	e3530000 	cmp	r3, #0
800265c4:	ba00000e 	blt	80026604 <sys_write+0x68>
800265c8:	e24b300c 	sub	r3, fp, #12
800265cc:	e1a01003 	mov	r1, r3
800265d0:	e3a00002 	mov	r0, #2
800265d4:	ebfffec4 	bl	800260ec <argint>
800265d8:	e1a03000 	mov	r3, r0
800265dc:	e3530000 	cmp	r3, #0
800265e0:	ba000007 	blt	80026604 <sys_write+0x68>
800265e4:	e51b200c 	ldr	r2, [fp, #-12]
800265e8:	e24b3010 	sub	r3, fp, #16
800265ec:	e1a01003 	mov	r1, r3
800265f0:	e3a00001 	mov	r0, #1
800265f4:	ebfffed7 	bl	80026158 <argptr>
800265f8:	e1a03000 	mov	r3, r0
800265fc:	e3530000 	cmp	r3, #0
80026600:	aa000001 	bge	8002660c <sys_write+0x70>
80026604:	e3e03000 	mvn	r3, #0
80026608:	ea000005 	b	80026624 <sys_write+0x88>
8002660c:	e51b3008 	ldr	r3, [fp, #-8]
80026610:	e51b1010 	ldr	r1, [fp, #-16]
80026614:	e51b200c 	ldr	r2, [fp, #-12]
80026618:	e1a00003 	mov	r0, r3
8002661c:	ebfff0d1 	bl	80022968 <filewrite>
80026620:	e1a03000 	mov	r3, r0
80026624:	e1a00003 	mov	r0, r3
80026628:	e24bd004 	sub	sp, fp, #4
8002662c:	e8bd8800 	pop	{fp, pc}

80026630 <sys_close>:
80026630:	e92d4800 	push	{fp, lr}
80026634:	e28db004 	add	fp, sp, #4
80026638:	e24dd008 	sub	sp, sp, #8
8002663c:	e24b200c 	sub	r2, fp, #12
80026640:	e24b3008 	sub	r3, fp, #8
80026644:	e1a01003 	mov	r1, r3
80026648:	e3a00000 	mov	r0, #0
8002664c:	ebffff3d 	bl	80026348 <argfd>
80026650:	e1a03000 	mov	r3, r0
80026654:	e3530000 	cmp	r3, #0
80026658:	aa000001 	bge	80026664 <sys_close+0x34>
8002665c:	e3e03000 	mvn	r3, #0
80026660:	ea000009 	b	8002668c <sys_close+0x5c>
80026664:	e59f302c 	ldr	r3, [pc, #44]	@ 80026698 <sys_close+0x68>
80026668:	e5933000 	ldr	r3, [r3]
8002666c:	e51b2008 	ldr	r2, [fp, #-8]
80026670:	e282200a 	add	r2, r2, #10
80026674:	e3a01000 	mov	r1, #0
80026678:	e7831102 	str	r1, [r3, r2, lsl #2]
8002667c:	e51b300c 	ldr	r3, [fp, #-12]
80026680:	e1a00003 	mov	r0, r3
80026684:	ebfff022 	bl	80022714 <fileclose>
80026688:	e3a03000 	mov	r3, #0
8002668c:	e1a00003 	mov	r0, r3
80026690:	e24bd004 	sub	sp, fp, #4
80026694:	e8bd8800 	pop	{fp, pc}
80026698:	800af95c 	.word	0x800af95c

8002669c <sys_fstat>:
8002669c:	e92d4800 	push	{fp, lr}
800266a0:	e28db004 	add	fp, sp, #4
800266a4:	e24dd008 	sub	sp, sp, #8
800266a8:	e24b3008 	sub	r3, fp, #8
800266ac:	e1a02003 	mov	r2, r3
800266b0:	e3a01000 	mov	r1, #0
800266b4:	e3a00000 	mov	r0, #0
800266b8:	ebffff22 	bl	80026348 <argfd>
800266bc:	e1a03000 	mov	r3, r0
800266c0:	e3530000 	cmp	r3, #0
800266c4:	ba000007 	blt	800266e8 <sys_fstat+0x4c>
800266c8:	e24b300c 	sub	r3, fp, #12
800266cc:	e3a02014 	mov	r2, #20
800266d0:	e1a01003 	mov	r1, r3
800266d4:	e3a00001 	mov	r0, #1
800266d8:	ebfffe9e 	bl	80026158 <argptr>
800266dc:	e1a03000 	mov	r3, r0
800266e0:	e3530000 	cmp	r3, #0
800266e4:	aa000001 	bge	800266f0 <sys_fstat+0x54>
800266e8:	e3e03000 	mvn	r3, #0
800266ec:	ea000005 	b	80026708 <sys_fstat+0x6c>
800266f0:	e51b3008 	ldr	r3, [fp, #-8]
800266f4:	e51b200c 	ldr	r2, [fp, #-12]
800266f8:	e1a01002 	mov	r1, r2
800266fc:	e1a00003 	mov	r0, r3
80026700:	ebfff03f 	bl	80022804 <filestat>
80026704:	e1a03000 	mov	r3, r0
80026708:	e1a00003 	mov	r0, r3
8002670c:	e24bd004 	sub	sp, fp, #4
80026710:	e8bd8800 	pop	{fp, pc}

80026714 <sys_link>:
80026714:	e92d4800 	push	{fp, lr}
80026718:	e28db004 	add	fp, sp, #4
8002671c:	e24dd020 	sub	sp, sp, #32
80026720:	e24b3024 	sub	r3, fp, #36	@ 0x24
80026724:	e1a01003 	mov	r1, r3
80026728:	e3a00000 	mov	r0, #0
8002672c:	ebfffeb2 	bl	800261fc <argstr>
80026730:	e1a03000 	mov	r3, r0
80026734:	e3530000 	cmp	r3, #0
80026738:	ba000006 	blt	80026758 <sys_link+0x44>
8002673c:	e24b3020 	sub	r3, fp, #32
80026740:	e1a01003 	mov	r1, r3
80026744:	e3a00001 	mov	r0, #1
80026748:	ebfffeab 	bl	800261fc <argstr>
8002674c:	e1a03000 	mov	r3, r0
80026750:	e3530000 	cmp	r3, #0
80026754:	aa000001 	bge	80026760 <sys_link+0x4c>
80026758:	e3e03000 	mvn	r3, #0
8002675c:	ea000055 	b	800268b8 <sys_link+0x1a4>
80026760:	e51b3024 	ldr	r3, [fp, #-36]	@ 0xffffffdc
80026764:	e1a00003 	mov	r0, r3
80026768:	ebfff687 	bl	8002418c <namei>
8002676c:	e50b0008 	str	r0, [fp, #-8]
80026770:	e51b3008 	ldr	r3, [fp, #-8]
80026774:	e3530000 	cmp	r3, #0
80026778:	1a000001 	bne	80026784 <sys_link+0x70>
8002677c:	e3e03000 	mvn	r3, #0
80026780:	ea00004c 	b	800268b8 <sys_link+0x1a4>
80026784:	ebfff759 	bl	800244f0 <begin_trans>
80026788:	e51b0008 	ldr	r0, [fp, #-8]
8002678c:	ebfff2ab 	bl	80023240 <ilock>
80026790:	e51b3008 	ldr	r3, [fp, #-8]
80026794:	e1d331f0 	ldrsh	r3, [r3, #16]
80026798:	e3530001 	cmp	r3, #1
8002679c:	1a000004 	bne	800267b4 <sys_link+0xa0>
800267a0:	e51b0008 	ldr	r0, [fp, #-8]
800267a4:	ebfff366 	bl	80023544 <iunlockput>
800267a8:	ebfff764 	bl	80024540 <commit_trans>
800267ac:	e3e03000 	mvn	r3, #0
800267b0:	ea000040 	b	800268b8 <sys_link+0x1a4>
800267b4:	e51b3008 	ldr	r3, [fp, #-8]
800267b8:	e1d331f6 	ldrsh	r3, [r3, #22]
800267bc:	e6ff3073 	uxth	r3, r3
800267c0:	e2833001 	add	r3, r3, #1
800267c4:	e6ff3073 	uxth	r3, r3
800267c8:	e6bf2073 	sxth	r2, r3
800267cc:	e51b3008 	ldr	r3, [fp, #-8]
800267d0:	e1c321b6 	strh	r2, [r3, #22]
800267d4:	e51b0008 	ldr	r0, [fp, #-8]
800267d8:	ebfff1fe 	bl	80022fd8 <iupdate>
800267dc:	e51b0008 	ldr	r0, [fp, #-8]
800267e0:	ebfff2fa 	bl	800233d0 <iunlock>
800267e4:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
800267e8:	e24b201c 	sub	r2, fp, #28
800267ec:	e1a01002 	mov	r1, r2
800267f0:	e1a00003 	mov	r0, r3
800267f4:	ebfff671 	bl	800241c0 <nameiparent>
800267f8:	e50b000c 	str	r0, [fp, #-12]
800267fc:	e51b300c 	ldr	r3, [fp, #-12]
80026800:	e3530000 	cmp	r3, #0
80026804:	0a00001a 	beq	80026874 <sys_link+0x160>
80026808:	e51b000c 	ldr	r0, [fp, #-12]
8002680c:	ebfff28b 	bl	80023240 <ilock>
80026810:	e51b300c 	ldr	r3, [fp, #-12]
80026814:	e5932000 	ldr	r2, [r3]
80026818:	e51b3008 	ldr	r3, [fp, #-8]
8002681c:	e5933000 	ldr	r3, [r3]
80026820:	e1520003 	cmp	r2, r3
80026824:	1a000008 	bne	8002684c <sys_link+0x138>
80026828:	e51b3008 	ldr	r3, [fp, #-8]
8002682c:	e5932004 	ldr	r2, [r3, #4]
80026830:	e24b301c 	sub	r3, fp, #28
80026834:	e1a01003 	mov	r1, r3
80026838:	e51b000c 	ldr	r0, [fp, #-12]
8002683c:	ebfff57c 	bl	80023e34 <dirlink>
80026840:	e1a03000 	mov	r3, r0
80026844:	e3530000 	cmp	r3, #0
80026848:	aa000002 	bge	80026858 <sys_link+0x144>
8002684c:	e51b000c 	ldr	r0, [fp, #-12]
80026850:	ebfff33b 	bl	80023544 <iunlockput>
80026854:	ea000007 	b	80026878 <sys_link+0x164>
80026858:	e51b000c 	ldr	r0, [fp, #-12]
8002685c:	ebfff338 	bl	80023544 <iunlockput>
80026860:	e51b0008 	ldr	r0, [fp, #-8]
80026864:	ebfff2fb 	bl	80023458 <iput>
80026868:	ebfff734 	bl	80024540 <commit_trans>
8002686c:	e3a03000 	mov	r3, #0
80026870:	ea000010 	b	800268b8 <sys_link+0x1a4>
80026874:	e1a00000 	nop			@ (mov r0, r0)
80026878:	e51b0008 	ldr	r0, [fp, #-8]
8002687c:	ebfff26f 	bl	80023240 <ilock>
80026880:	e51b3008 	ldr	r3, [fp, #-8]
80026884:	e1d331f6 	ldrsh	r3, [r3, #22]
80026888:	e6ff3073 	uxth	r3, r3
8002688c:	e2433001 	sub	r3, r3, #1
80026890:	e6ff3073 	uxth	r3, r3
80026894:	e6bf2073 	sxth	r2, r3
80026898:	e51b3008 	ldr	r3, [fp, #-8]
8002689c:	e1c321b6 	strh	r2, [r3, #22]
800268a0:	e51b0008 	ldr	r0, [fp, #-8]
800268a4:	ebfff1cb 	bl	80022fd8 <iupdate>
800268a8:	e51b0008 	ldr	r0, [fp, #-8]
800268ac:	ebfff324 	bl	80023544 <iunlockput>
800268b0:	ebfff722 	bl	80024540 <commit_trans>
800268b4:	e3e03000 	mvn	r3, #0
800268b8:	e1a00003 	mov	r0, r3
800268bc:	e24bd004 	sub	sp, fp, #4
800268c0:	e8bd8800 	pop	{fp, pc}

800268c4 <isdirempty>:
800268c4:	e92d4800 	push	{fp, lr}
800268c8:	e28db004 	add	fp, sp, #4
800268cc:	e24dd020 	sub	sp, sp, #32
800268d0:	e50b0020 	str	r0, [fp, #-32]	@ 0xffffffe0
800268d4:	e3a03020 	mov	r3, #32
800268d8:	e50b3008 	str	r3, [fp, #-8]
800268dc:	ea000011 	b	80026928 <isdirempty+0x64>
800268e0:	e51b2008 	ldr	r2, [fp, #-8]
800268e4:	e24b1018 	sub	r1, fp, #24
800268e8:	e3a03010 	mov	r3, #16
800268ec:	e51b0020 	ldr	r0, [fp, #-32]	@ 0xffffffe0
800268f0:	ebfff3fe 	bl	800238f0 <readi>
800268f4:	e1a03000 	mov	r3, r0
800268f8:	e3530010 	cmp	r3, #16
800268fc:	0a000001 	beq	80026908 <isdirempty+0x44>
80026900:	e59f0044 	ldr	r0, [pc, #68]	@ 8002694c <isdirempty+0x88>
80026904:	ebffec80 	bl	80021b0c <panic>
80026908:	e15b31b8 	ldrh	r3, [fp, #-24]	@ 0xffffffe8
8002690c:	e3530000 	cmp	r3, #0
80026910:	0a000001 	beq	8002691c <isdirempty+0x58>
80026914:	e3a03000 	mov	r3, #0
80026918:	ea000008 	b	80026940 <isdirempty+0x7c>
8002691c:	e51b3008 	ldr	r3, [fp, #-8]
80026920:	e2833010 	add	r3, r3, #16
80026924:	e50b3008 	str	r3, [fp, #-8]
80026928:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
8002692c:	e5932018 	ldr	r2, [r3, #24]
80026930:	e51b3008 	ldr	r3, [fp, #-8]
80026934:	e1520003 	cmp	r2, r3
80026938:	8affffe8 	bhi	800268e0 <isdirempty+0x1c>
8002693c:	e3a03001 	mov	r3, #1
80026940:	e1a00003 	mov	r0, r3
80026944:	e24bd004 	sub	sp, fp, #4
80026948:	e8bd8800 	pop	{fp, pc}
8002694c:	80029684 	.word	0x80029684

80026950 <sys_unlink>:
80026950:	e92d4800 	push	{fp, lr}
80026954:	e28db004 	add	fp, sp, #4
80026958:	e24dd030 	sub	sp, sp, #48	@ 0x30
8002695c:	e24b3030 	sub	r3, fp, #48	@ 0x30
80026960:	e1a01003 	mov	r1, r3
80026964:	e3a00000 	mov	r0, #0
80026968:	ebfffe23 	bl	800261fc <argstr>
8002696c:	e1a03000 	mov	r3, r0
80026970:	e3530000 	cmp	r3, #0
80026974:	aa000001 	bge	80026980 <sys_unlink+0x30>
80026978:	e3e03000 	mvn	r3, #0
8002697c:	ea00006d 	b	80026b38 <sys_unlink+0x1e8>
80026980:	e51b3030 	ldr	r3, [fp, #-48]	@ 0xffffffd0
80026984:	e24b202c 	sub	r2, fp, #44	@ 0x2c
80026988:	e1a01002 	mov	r1, r2
8002698c:	e1a00003 	mov	r0, r3
80026990:	ebfff60a 	bl	800241c0 <nameiparent>
80026994:	e50b0008 	str	r0, [fp, #-8]
80026998:	e51b3008 	ldr	r3, [fp, #-8]
8002699c:	e3530000 	cmp	r3, #0
800269a0:	1a000001 	bne	800269ac <sys_unlink+0x5c>
800269a4:	e3e03000 	mvn	r3, #0
800269a8:	ea000062 	b	80026b38 <sys_unlink+0x1e8>
800269ac:	ebfff6cf 	bl	800244f0 <begin_trans>
800269b0:	e51b0008 	ldr	r0, [fp, #-8]
800269b4:	ebfff221 	bl	80023240 <ilock>
800269b8:	e24b302c 	sub	r3, fp, #44	@ 0x2c
800269bc:	e59f1180 	ldr	r1, [pc, #384]	@ 80026b44 <sys_unlink+0x1f4>
800269c0:	e1a00003 	mov	r0, r3
800269c4:	ebfff4cb 	bl	80023cf8 <namecmp>
800269c8:	e1a03000 	mov	r3, r0
800269cc:	e3530000 	cmp	r3, #0
800269d0:	0a000051 	beq	80026b1c <sys_unlink+0x1cc>
800269d4:	e24b302c 	sub	r3, fp, #44	@ 0x2c
800269d8:	e59f1168 	ldr	r1, [pc, #360]	@ 80026b48 <sys_unlink+0x1f8>
800269dc:	e1a00003 	mov	r0, r3
800269e0:	ebfff4c4 	bl	80023cf8 <namecmp>
800269e4:	e1a03000 	mov	r3, r0
800269e8:	e3530000 	cmp	r3, #0
800269ec:	0a00004a 	beq	80026b1c <sys_unlink+0x1cc>
800269f0:	e24b2034 	sub	r2, fp, #52	@ 0x34
800269f4:	e24b302c 	sub	r3, fp, #44	@ 0x2c
800269f8:	e1a01003 	mov	r1, r3
800269fc:	e51b0008 	ldr	r0, [fp, #-8]
80026a00:	ebfff4c9 	bl	80023d2c <dirlookup>
80026a04:	e50b000c 	str	r0, [fp, #-12]
80026a08:	e51b300c 	ldr	r3, [fp, #-12]
80026a0c:	e3530000 	cmp	r3, #0
80026a10:	0a000043 	beq	80026b24 <sys_unlink+0x1d4>
80026a14:	e51b000c 	ldr	r0, [fp, #-12]
80026a18:	ebfff208 	bl	80023240 <ilock>
80026a1c:	e51b300c 	ldr	r3, [fp, #-12]
80026a20:	e1d331f6 	ldrsh	r3, [r3, #22]
80026a24:	e3530000 	cmp	r3, #0
80026a28:	ca000001 	bgt	80026a34 <sys_unlink+0xe4>
80026a2c:	e59f0118 	ldr	r0, [pc, #280]	@ 80026b4c <sys_unlink+0x1fc>
80026a30:	ebffec35 	bl	80021b0c <panic>
80026a34:	e51b300c 	ldr	r3, [fp, #-12]
80026a38:	e1d331f0 	ldrsh	r3, [r3, #16]
80026a3c:	e3530001 	cmp	r3, #1
80026a40:	1a000007 	bne	80026a64 <sys_unlink+0x114>
80026a44:	e51b000c 	ldr	r0, [fp, #-12]
80026a48:	ebffff9d 	bl	800268c4 <isdirempty>
80026a4c:	e1a03000 	mov	r3, r0
80026a50:	e3530000 	cmp	r3, #0
80026a54:	1a000002 	bne	80026a64 <sys_unlink+0x114>
80026a58:	e51b000c 	ldr	r0, [fp, #-12]
80026a5c:	ebfff2b8 	bl	80023544 <iunlockput>
80026a60:	ea000030 	b	80026b28 <sys_unlink+0x1d8>
80026a64:	e24b301c 	sub	r3, fp, #28
80026a68:	e3a02010 	mov	r2, #16
80026a6c:	e3a01000 	mov	r1, #0
80026a70:	e1a00003 	mov	r0, r3
80026a74:	ebffe561 	bl	80020000 <memset>
80026a78:	e51b2034 	ldr	r2, [fp, #-52]	@ 0xffffffcc
80026a7c:	e24b101c 	sub	r1, fp, #28
80026a80:	e3a03010 	mov	r3, #16
80026a84:	e51b0008 	ldr	r0, [fp, #-8]
80026a88:	ebfff413 	bl	80023adc <writei>
80026a8c:	e1a03000 	mov	r3, r0
80026a90:	e3530010 	cmp	r3, #16
80026a94:	0a000001 	beq	80026aa0 <sys_unlink+0x150>
80026a98:	e59f00b0 	ldr	r0, [pc, #176]	@ 80026b50 <sys_unlink+0x200>
80026a9c:	ebffec1a 	bl	80021b0c <panic>
80026aa0:	e51b300c 	ldr	r3, [fp, #-12]
80026aa4:	e1d331f0 	ldrsh	r3, [r3, #16]
80026aa8:	e3530001 	cmp	r3, #1
80026aac:	1a000009 	bne	80026ad8 <sys_unlink+0x188>
80026ab0:	e51b3008 	ldr	r3, [fp, #-8]
80026ab4:	e1d331f6 	ldrsh	r3, [r3, #22]
80026ab8:	e6ff3073 	uxth	r3, r3
80026abc:	e2433001 	sub	r3, r3, #1
80026ac0:	e6ff3073 	uxth	r3, r3
80026ac4:	e6bf2073 	sxth	r2, r3
80026ac8:	e51b3008 	ldr	r3, [fp, #-8]
80026acc:	e1c321b6 	strh	r2, [r3, #22]
80026ad0:	e51b0008 	ldr	r0, [fp, #-8]
80026ad4:	ebfff13f 	bl	80022fd8 <iupdate>
80026ad8:	e51b0008 	ldr	r0, [fp, #-8]
80026adc:	ebfff298 	bl	80023544 <iunlockput>
80026ae0:	e51b300c 	ldr	r3, [fp, #-12]
80026ae4:	e1d331f6 	ldrsh	r3, [r3, #22]
80026ae8:	e6ff3073 	uxth	r3, r3
80026aec:	e2433001 	sub	r3, r3, #1
80026af0:	e6ff3073 	uxth	r3, r3
80026af4:	e6bf2073 	sxth	r2, r3
80026af8:	e51b300c 	ldr	r3, [fp, #-12]
80026afc:	e1c321b6 	strh	r2, [r3, #22]
80026b00:	e51b000c 	ldr	r0, [fp, #-12]
80026b04:	ebfff133 	bl	80022fd8 <iupdate>
80026b08:	e51b000c 	ldr	r0, [fp, #-12]
80026b0c:	ebfff28c 	bl	80023544 <iunlockput>
80026b10:	ebfff68a 	bl	80024540 <commit_trans>
80026b14:	e3a03000 	mov	r3, #0
80026b18:	ea000006 	b	80026b38 <sys_unlink+0x1e8>
80026b1c:	e1a00000 	nop			@ (mov r0, r0)
80026b20:	ea000000 	b	80026b28 <sys_unlink+0x1d8>
80026b24:	e1a00000 	nop			@ (mov r0, r0)
80026b28:	e51b0008 	ldr	r0, [fp, #-8]
80026b2c:	ebfff284 	bl	80023544 <iunlockput>
80026b30:	ebfff682 	bl	80024540 <commit_trans>
80026b34:	e3e03000 	mvn	r3, #0
80026b38:	e1a00003 	mov	r0, r3
80026b3c:	e24bd004 	sub	sp, fp, #4
80026b40:	e8bd8800 	pop	{fp, pc}
80026b44:	80029698 	.word	0x80029698
80026b48:	8002969c 	.word	0x8002969c
80026b4c:	800296a0 	.word	0x800296a0
80026b50:	800296b4 	.word	0x800296b4

80026b54 <create>:
80026b54:	e92d4800 	push	{fp, lr}
80026b58:	e28db004 	add	fp, sp, #4
80026b5c:	e24dd030 	sub	sp, sp, #48	@ 0x30
80026b60:	e50b0028 	str	r0, [fp, #-40]	@ 0xffffffd8
80026b64:	e1a00001 	mov	r0, r1
80026b68:	e1a01002 	mov	r1, r2
80026b6c:	e1a02003 	mov	r2, r3
80026b70:	e1a03000 	mov	r3, r0
80026b74:	e14b32ba 	strh	r3, [fp, #-42]	@ 0xffffffd6
80026b78:	e1a03001 	mov	r3, r1
80026b7c:	e14b32bc 	strh	r3, [fp, #-44]	@ 0xffffffd4
80026b80:	e1a03002 	mov	r3, r2
80026b84:	e14b32be 	strh	r3, [fp, #-46]	@ 0xffffffd2
80026b88:	e24b3020 	sub	r3, fp, #32
80026b8c:	e1a01003 	mov	r1, r3
80026b90:	e51b0028 	ldr	r0, [fp, #-40]	@ 0xffffffd8
80026b94:	ebfff589 	bl	800241c0 <nameiparent>
80026b98:	e50b0008 	str	r0, [fp, #-8]
80026b9c:	e51b3008 	ldr	r3, [fp, #-8]
80026ba0:	e3530000 	cmp	r3, #0
80026ba4:	1a000001 	bne	80026bb0 <create+0x5c>
80026ba8:	e3a03000 	mov	r3, #0
80026bac:	ea000063 	b	80026d40 <create+0x1ec>
80026bb0:	e51b0008 	ldr	r0, [fp, #-8]
80026bb4:	ebfff1a1 	bl	80023240 <ilock>
80026bb8:	e24b2010 	sub	r2, fp, #16
80026bbc:	e24b3020 	sub	r3, fp, #32
80026bc0:	e1a01003 	mov	r1, r3
80026bc4:	e51b0008 	ldr	r0, [fp, #-8]
80026bc8:	ebfff457 	bl	80023d2c <dirlookup>
80026bcc:	e50b000c 	str	r0, [fp, #-12]
80026bd0:	e51b300c 	ldr	r3, [fp, #-12]
80026bd4:	e3530000 	cmp	r3, #0
80026bd8:	0a000010 	beq	80026c20 <create+0xcc>
80026bdc:	e51b0008 	ldr	r0, [fp, #-8]
80026be0:	ebfff257 	bl	80023544 <iunlockput>
80026be4:	e51b000c 	ldr	r0, [fp, #-12]
80026be8:	ebfff194 	bl	80023240 <ilock>
80026bec:	e15b32fa 	ldrsh	r3, [fp, #-42]	@ 0xffffffd6
80026bf0:	e3530002 	cmp	r3, #2
80026bf4:	1a000005 	bne	80026c10 <create+0xbc>
80026bf8:	e51b300c 	ldr	r3, [fp, #-12]
80026bfc:	e1d331f0 	ldrsh	r3, [r3, #16]
80026c00:	e3530002 	cmp	r3, #2
80026c04:	1a000001 	bne	80026c10 <create+0xbc>
80026c08:	e51b300c 	ldr	r3, [fp, #-12]
80026c0c:	ea00004b 	b	80026d40 <create+0x1ec>
80026c10:	e51b000c 	ldr	r0, [fp, #-12]
80026c14:	ebfff24a 	bl	80023544 <iunlockput>
80026c18:	e3a03000 	mov	r3, #0
80026c1c:	ea000047 	b	80026d40 <create+0x1ec>
80026c20:	e51b3008 	ldr	r3, [fp, #-8]
80026c24:	e5933000 	ldr	r3, [r3]
80026c28:	e15b22fa 	ldrsh	r2, [fp, #-42]	@ 0xffffffd6
80026c2c:	e1a01002 	mov	r1, r2
80026c30:	e1a00003 	mov	r0, r3
80026c34:	ebfff0a7 	bl	80022ed8 <ialloc>
80026c38:	e50b000c 	str	r0, [fp, #-12]
80026c3c:	e51b300c 	ldr	r3, [fp, #-12]
80026c40:	e3530000 	cmp	r3, #0
80026c44:	1a000001 	bne	80026c50 <create+0xfc>
80026c48:	e59f00fc 	ldr	r0, [pc, #252]	@ 80026d4c <create+0x1f8>
80026c4c:	ebffebae 	bl	80021b0c <panic>
80026c50:	e51b000c 	ldr	r0, [fp, #-12]
80026c54:	ebfff179 	bl	80023240 <ilock>
80026c58:	e51b300c 	ldr	r3, [fp, #-12]
80026c5c:	e15b22bc 	ldrh	r2, [fp, #-44]	@ 0xffffffd4
80026c60:	e1c321b2 	strh	r2, [r3, #18]
80026c64:	e51b300c 	ldr	r3, [fp, #-12]
80026c68:	e15b22be 	ldrh	r2, [fp, #-46]	@ 0xffffffd2
80026c6c:	e1c321b4 	strh	r2, [r3, #20]
80026c70:	e51b300c 	ldr	r3, [fp, #-12]
80026c74:	e3a02001 	mov	r2, #1
80026c78:	e1c321b6 	strh	r2, [r3, #22]
80026c7c:	e51b000c 	ldr	r0, [fp, #-12]
80026c80:	ebfff0d4 	bl	80022fd8 <iupdate>
80026c84:	e15b32fa 	ldrsh	r3, [fp, #-42]	@ 0xffffffd6
80026c88:	e3530001 	cmp	r3, #1
80026c8c:	1a00001d 	bne	80026d08 <create+0x1b4>
80026c90:	e51b3008 	ldr	r3, [fp, #-8]
80026c94:	e1d331f6 	ldrsh	r3, [r3, #22]
80026c98:	e6ff3073 	uxth	r3, r3
80026c9c:	e2833001 	add	r3, r3, #1
80026ca0:	e6ff3073 	uxth	r3, r3
80026ca4:	e6bf2073 	sxth	r2, r3
80026ca8:	e51b3008 	ldr	r3, [fp, #-8]
80026cac:	e1c321b6 	strh	r2, [r3, #22]
80026cb0:	e51b0008 	ldr	r0, [fp, #-8]
80026cb4:	ebfff0c7 	bl	80022fd8 <iupdate>
80026cb8:	e51b300c 	ldr	r3, [fp, #-12]
80026cbc:	e5933004 	ldr	r3, [r3, #4]
80026cc0:	e1a02003 	mov	r2, r3
80026cc4:	e59f1084 	ldr	r1, [pc, #132]	@ 80026d50 <create+0x1fc>
80026cc8:	e51b000c 	ldr	r0, [fp, #-12]
80026ccc:	ebfff458 	bl	80023e34 <dirlink>
80026cd0:	e1a03000 	mov	r3, r0
80026cd4:	e3530000 	cmp	r3, #0
80026cd8:	ba000008 	blt	80026d00 <create+0x1ac>
80026cdc:	e51b3008 	ldr	r3, [fp, #-8]
80026ce0:	e5933004 	ldr	r3, [r3, #4]
80026ce4:	e1a02003 	mov	r2, r3
80026ce8:	e59f1064 	ldr	r1, [pc, #100]	@ 80026d54 <create+0x200>
80026cec:	e51b000c 	ldr	r0, [fp, #-12]
80026cf0:	ebfff44f 	bl	80023e34 <dirlink>
80026cf4:	e1a03000 	mov	r3, r0
80026cf8:	e3530000 	cmp	r3, #0
80026cfc:	aa000001 	bge	80026d08 <create+0x1b4>
80026d00:	e59f0050 	ldr	r0, [pc, #80]	@ 80026d58 <create+0x204>
80026d04:	ebffeb80 	bl	80021b0c <panic>
80026d08:	e51b300c 	ldr	r3, [fp, #-12]
80026d0c:	e5932004 	ldr	r2, [r3, #4]
80026d10:	e24b3020 	sub	r3, fp, #32
80026d14:	e1a01003 	mov	r1, r3
80026d18:	e51b0008 	ldr	r0, [fp, #-8]
80026d1c:	ebfff444 	bl	80023e34 <dirlink>
80026d20:	e1a03000 	mov	r3, r0
80026d24:	e3530000 	cmp	r3, #0
80026d28:	aa000001 	bge	80026d34 <create+0x1e0>
80026d2c:	e59f0028 	ldr	r0, [pc, #40]	@ 80026d5c <create+0x208>
80026d30:	ebffeb75 	bl	80021b0c <panic>
80026d34:	e51b0008 	ldr	r0, [fp, #-8]
80026d38:	ebfff201 	bl	80023544 <iunlockput>
80026d3c:	e51b300c 	ldr	r3, [fp, #-12]
80026d40:	e1a00003 	mov	r0, r3
80026d44:	e24bd004 	sub	sp, fp, #4
80026d48:	e8bd8800 	pop	{fp, pc}
80026d4c:	800296c4 	.word	0x800296c4
80026d50:	80029698 	.word	0x80029698
80026d54:	8002969c 	.word	0x8002969c
80026d58:	800296d4 	.word	0x800296d4
80026d5c:	800296e0 	.word	0x800296e0

80026d60 <sys_open>:
80026d60:	e92d4800 	push	{fp, lr}
80026d64:	e28db004 	add	fp, sp, #4
80026d68:	e24dd018 	sub	sp, sp, #24
80026d6c:	e24b3014 	sub	r3, fp, #20
80026d70:	e1a01003 	mov	r1, r3
80026d74:	e3a00000 	mov	r0, #0
80026d78:	ebfffd1f 	bl	800261fc <argstr>
80026d7c:	e1a03000 	mov	r3, r0
80026d80:	e3530000 	cmp	r3, #0
80026d84:	ba000006 	blt	80026da4 <sys_open+0x44>
80026d88:	e24b3018 	sub	r3, fp, #24
80026d8c:	e1a01003 	mov	r1, r3
80026d90:	e3a00001 	mov	r0, #1
80026d94:	ebfffcd4 	bl	800260ec <argint>
80026d98:	e1a03000 	mov	r3, r0
80026d9c:	e3530000 	cmp	r3, #0
80026da0:	aa000001 	bge	80026dac <sys_open+0x4c>
80026da4:	e3e03000 	mvn	r3, #0
80026da8:	ea00005d 	b	80026f24 <sys_open+0x1c4>
80026dac:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80026db0:	e2033c02 	and	r3, r3, #512	@ 0x200
80026db4:	e3530000 	cmp	r3, #0
80026db8:	0a00000c 	beq	80026df0 <sys_open+0x90>
80026dbc:	ebfff5cb 	bl	800244f0 <begin_trans>
80026dc0:	e51b0014 	ldr	r0, [fp, #-20]	@ 0xffffffec
80026dc4:	e3a03000 	mov	r3, #0
80026dc8:	e3a02000 	mov	r2, #0
80026dcc:	e3a01002 	mov	r1, #2
80026dd0:	ebffff5f 	bl	80026b54 <create>
80026dd4:	e50b0008 	str	r0, [fp, #-8]
80026dd8:	ebfff5d8 	bl	80024540 <commit_trans>
80026ddc:	e51b3008 	ldr	r3, [fp, #-8]
80026de0:	e3530000 	cmp	r3, #0
80026de4:	1a000017 	bne	80026e48 <sys_open+0xe8>
80026de8:	e3e03000 	mvn	r3, #0
80026dec:	ea00004c 	b	80026f24 <sys_open+0x1c4>
80026df0:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
80026df4:	e1a00003 	mov	r0, r3
80026df8:	ebfff4e3 	bl	8002418c <namei>
80026dfc:	e50b0008 	str	r0, [fp, #-8]
80026e00:	e51b3008 	ldr	r3, [fp, #-8]
80026e04:	e3530000 	cmp	r3, #0
80026e08:	1a000001 	bne	80026e14 <sys_open+0xb4>
80026e0c:	e3e03000 	mvn	r3, #0
80026e10:	ea000043 	b	80026f24 <sys_open+0x1c4>
80026e14:	e51b0008 	ldr	r0, [fp, #-8]
80026e18:	ebfff108 	bl	80023240 <ilock>
80026e1c:	e51b3008 	ldr	r3, [fp, #-8]
80026e20:	e1d331f0 	ldrsh	r3, [r3, #16]
80026e24:	e3530001 	cmp	r3, #1
80026e28:	1a000006 	bne	80026e48 <sys_open+0xe8>
80026e2c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80026e30:	e3530000 	cmp	r3, #0
80026e34:	0a000003 	beq	80026e48 <sys_open+0xe8>
80026e38:	e51b0008 	ldr	r0, [fp, #-8]
80026e3c:	ebfff1c0 	bl	80023544 <iunlockput>
80026e40:	e3e03000 	mvn	r3, #0
80026e44:	ea000036 	b	80026f24 <sys_open+0x1c4>
80026e48:	ebffedf5 	bl	80022624 <filealloc>
80026e4c:	e50b000c 	str	r0, [fp, #-12]
80026e50:	e51b300c 	ldr	r3, [fp, #-12]
80026e54:	e3530000 	cmp	r3, #0
80026e58:	0a000005 	beq	80026e74 <sys_open+0x114>
80026e5c:	e51b000c 	ldr	r0, [fp, #-12]
80026e60:	ebfffd69 	bl	8002640c <fdalloc>
80026e64:	e50b0010 	str	r0, [fp, #-16]
80026e68:	e51b3010 	ldr	r3, [fp, #-16]
80026e6c:	e3530000 	cmp	r3, #0
80026e70:	aa000008 	bge	80026e98 <sys_open+0x138>
80026e74:	e51b300c 	ldr	r3, [fp, #-12]
80026e78:	e3530000 	cmp	r3, #0
80026e7c:	0a000001 	beq	80026e88 <sys_open+0x128>
80026e80:	e51b000c 	ldr	r0, [fp, #-12]
80026e84:	ebffee22 	bl	80022714 <fileclose>
80026e88:	e51b0008 	ldr	r0, [fp, #-8]
80026e8c:	ebfff1ac 	bl	80023544 <iunlockput>
80026e90:	e3e03000 	mvn	r3, #0
80026e94:	ea000022 	b	80026f24 <sys_open+0x1c4>
80026e98:	e51b0008 	ldr	r0, [fp, #-8]
80026e9c:	ebfff14b 	bl	800233d0 <iunlock>
80026ea0:	e51b300c 	ldr	r3, [fp, #-12]
80026ea4:	e3a02002 	mov	r2, #2
80026ea8:	e5c32000 	strb	r2, [r3]
80026eac:	e51b300c 	ldr	r3, [fp, #-12]
80026eb0:	e51b2008 	ldr	r2, [fp, #-8]
80026eb4:	e5832010 	str	r2, [r3, #16]
80026eb8:	e51b300c 	ldr	r3, [fp, #-12]
80026ebc:	e3a02000 	mov	r2, #0
80026ec0:	e5832014 	str	r2, [r3, #20]
80026ec4:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80026ec8:	e2033001 	and	r3, r3, #1
80026ecc:	e3530000 	cmp	r3, #0
80026ed0:	03a03001 	moveq	r3, #1
80026ed4:	13a03000 	movne	r3, #0
80026ed8:	e6ef3073 	uxtb	r3, r3
80026edc:	e1a02003 	mov	r2, r3
80026ee0:	e51b300c 	ldr	r3, [fp, #-12]
80026ee4:	e5c32008 	strb	r2, [r3, #8]
80026ee8:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80026eec:	e2033001 	and	r3, r3, #1
80026ef0:	e3530000 	cmp	r3, #0
80026ef4:	1a000003 	bne	80026f08 <sys_open+0x1a8>
80026ef8:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80026efc:	e2033002 	and	r3, r3, #2
80026f00:	e3530000 	cmp	r3, #0
80026f04:	0a000001 	beq	80026f10 <sys_open+0x1b0>
80026f08:	e3a03001 	mov	r3, #1
80026f0c:	ea000000 	b	80026f14 <sys_open+0x1b4>
80026f10:	e3a03000 	mov	r3, #0
80026f14:	e6ef2073 	uxtb	r2, r3
80026f18:	e51b300c 	ldr	r3, [fp, #-12]
80026f1c:	e5c32009 	strb	r2, [r3, #9]
80026f20:	e51b3010 	ldr	r3, [fp, #-16]
80026f24:	e1a00003 	mov	r0, r3
80026f28:	e24bd004 	sub	sp, fp, #4
80026f2c:	e8bd8800 	pop	{fp, pc}

80026f30 <sys_mkdir>:
80026f30:	e92d4800 	push	{fp, lr}
80026f34:	e28db004 	add	fp, sp, #4
80026f38:	e24dd008 	sub	sp, sp, #8
80026f3c:	ebfff56b 	bl	800244f0 <begin_trans>
80026f40:	e24b300c 	sub	r3, fp, #12
80026f44:	e1a01003 	mov	r1, r3
80026f48:	e3a00000 	mov	r0, #0
80026f4c:	ebfffcaa 	bl	800261fc <argstr>
80026f50:	e1a03000 	mov	r3, r0
80026f54:	e3530000 	cmp	r3, #0
80026f58:	ba000008 	blt	80026f80 <sys_mkdir+0x50>
80026f5c:	e51b000c 	ldr	r0, [fp, #-12]
80026f60:	e3a03000 	mov	r3, #0
80026f64:	e3a02000 	mov	r2, #0
80026f68:	e3a01001 	mov	r1, #1
80026f6c:	ebfffef8 	bl	80026b54 <create>
80026f70:	e50b0008 	str	r0, [fp, #-8]
80026f74:	e51b3008 	ldr	r3, [fp, #-8]
80026f78:	e3530000 	cmp	r3, #0
80026f7c:	1a000002 	bne	80026f8c <sys_mkdir+0x5c>
80026f80:	ebfff56e 	bl	80024540 <commit_trans>
80026f84:	e3e03000 	mvn	r3, #0
80026f88:	ea000003 	b	80026f9c <sys_mkdir+0x6c>
80026f8c:	e51b0008 	ldr	r0, [fp, #-8]
80026f90:	ebfff16b 	bl	80023544 <iunlockput>
80026f94:	ebfff569 	bl	80024540 <commit_trans>
80026f98:	e3a03000 	mov	r3, #0
80026f9c:	e1a00003 	mov	r0, r3
80026fa0:	e24bd004 	sub	sp, fp, #4
80026fa4:	e8bd8800 	pop	{fp, pc}

80026fa8 <sys_mknod>:
80026fa8:	e92d4800 	push	{fp, lr}
80026fac:	e28db004 	add	fp, sp, #4
80026fb0:	e24dd018 	sub	sp, sp, #24
80026fb4:	ebfff54d 	bl	800244f0 <begin_trans>
80026fb8:	e24b3010 	sub	r3, fp, #16
80026fbc:	e1a01003 	mov	r1, r3
80026fc0:	e3a00000 	mov	r0, #0
80026fc4:	ebfffc8c 	bl	800261fc <argstr>
80026fc8:	e50b0008 	str	r0, [fp, #-8]
80026fcc:	e51b3008 	ldr	r3, [fp, #-8]
80026fd0:	e3530000 	cmp	r3, #0
80026fd4:	ba000018 	blt	8002703c <sys_mknod+0x94>
80026fd8:	e24b3014 	sub	r3, fp, #20
80026fdc:	e1a01003 	mov	r1, r3
80026fe0:	e3a00001 	mov	r0, #1
80026fe4:	ebfffc40 	bl	800260ec <argint>
80026fe8:	e1a03000 	mov	r3, r0
80026fec:	e3530000 	cmp	r3, #0
80026ff0:	ba000011 	blt	8002703c <sys_mknod+0x94>
80026ff4:	e24b3018 	sub	r3, fp, #24
80026ff8:	e1a01003 	mov	r1, r3
80026ffc:	e3a00002 	mov	r0, #2
80027000:	ebfffc39 	bl	800260ec <argint>
80027004:	e1a03000 	mov	r3, r0
80027008:	e3530000 	cmp	r3, #0
8002700c:	ba00000a 	blt	8002703c <sys_mknod+0x94>
80027010:	e51b0010 	ldr	r0, [fp, #-16]
80027014:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
80027018:	e6bf2073 	sxth	r2, r3
8002701c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80027020:	e6bf3073 	sxth	r3, r3
80027024:	e3a01003 	mov	r1, #3
80027028:	ebfffec9 	bl	80026b54 <create>
8002702c:	e50b000c 	str	r0, [fp, #-12]
80027030:	e51b300c 	ldr	r3, [fp, #-12]
80027034:	e3530000 	cmp	r3, #0
80027038:	1a000002 	bne	80027048 <sys_mknod+0xa0>
8002703c:	ebfff53f 	bl	80024540 <commit_trans>
80027040:	e3e03000 	mvn	r3, #0
80027044:	ea000003 	b	80027058 <sys_mknod+0xb0>
80027048:	e51b000c 	ldr	r0, [fp, #-12]
8002704c:	ebfff13c 	bl	80023544 <iunlockput>
80027050:	ebfff53a 	bl	80024540 <commit_trans>
80027054:	e3a03000 	mov	r3, #0
80027058:	e1a00003 	mov	r0, r3
8002705c:	e24bd004 	sub	sp, fp, #4
80027060:	e8bd8800 	pop	{fp, pc}

80027064 <sys_chdir>:
80027064:	e92d4800 	push	{fp, lr}
80027068:	e28db004 	add	fp, sp, #4
8002706c:	e24dd008 	sub	sp, sp, #8
80027070:	e24b300c 	sub	r3, fp, #12
80027074:	e1a01003 	mov	r1, r3
80027078:	e3a00000 	mov	r0, #0
8002707c:	ebfffc5e 	bl	800261fc <argstr>
80027080:	e1a03000 	mov	r3, r0
80027084:	e3530000 	cmp	r3, #0
80027088:	ba000006 	blt	800270a8 <sys_chdir+0x44>
8002708c:	e51b300c 	ldr	r3, [fp, #-12]
80027090:	e1a00003 	mov	r0, r3
80027094:	ebfff43c 	bl	8002418c <namei>
80027098:	e50b0008 	str	r0, [fp, #-8]
8002709c:	e51b3008 	ldr	r3, [fp, #-8]
800270a0:	e3530000 	cmp	r3, #0
800270a4:	1a000001 	bne	800270b0 <sys_chdir+0x4c>
800270a8:	e3e03000 	mvn	r3, #0
800270ac:	ea000015 	b	80027108 <sys_chdir+0xa4>
800270b0:	e51b0008 	ldr	r0, [fp, #-8]
800270b4:	ebfff061 	bl	80023240 <ilock>
800270b8:	e51b3008 	ldr	r3, [fp, #-8]
800270bc:	e1d331f0 	ldrsh	r3, [r3, #16]
800270c0:	e3530001 	cmp	r3, #1
800270c4:	0a000003 	beq	800270d8 <sys_chdir+0x74>
800270c8:	e51b0008 	ldr	r0, [fp, #-8]
800270cc:	ebfff11c 	bl	80023544 <iunlockput>
800270d0:	e3e03000 	mvn	r3, #0
800270d4:	ea00000b 	b	80027108 <sys_chdir+0xa4>
800270d8:	e51b0008 	ldr	r0, [fp, #-8]
800270dc:	ebfff0bb 	bl	800233d0 <iunlock>
800270e0:	e59f302c 	ldr	r3, [pc, #44]	@ 80027114 <sys_chdir+0xb0>
800270e4:	e5933000 	ldr	r3, [r3]
800270e8:	e5933068 	ldr	r3, [r3, #104]	@ 0x68
800270ec:	e1a00003 	mov	r0, r3
800270f0:	ebfff0d8 	bl	80023458 <iput>
800270f4:	e59f3018 	ldr	r3, [pc, #24]	@ 80027114 <sys_chdir+0xb0>
800270f8:	e5933000 	ldr	r3, [r3]
800270fc:	e51b2008 	ldr	r2, [fp, #-8]
80027100:	e5832068 	str	r2, [r3, #104]	@ 0x68
80027104:	e3a03000 	mov	r3, #0
80027108:	e1a00003 	mov	r0, r3
8002710c:	e24bd004 	sub	sp, fp, #4
80027110:	e8bd8800 	pop	{fp, pc}
80027114:	800af95c 	.word	0x800af95c

80027118 <sys_exec>:
80027118:	e92d4800 	push	{fp, lr}
8002711c:	e28db004 	add	fp, sp, #4
80027120:	e24dd090 	sub	sp, sp, #144	@ 0x90
80027124:	e24b300c 	sub	r3, fp, #12
80027128:	e1a01003 	mov	r1, r3
8002712c:	e3a00000 	mov	r0, #0
80027130:	ebfffc31 	bl	800261fc <argstr>
80027134:	e1a03000 	mov	r3, r0
80027138:	e3530000 	cmp	r3, #0
8002713c:	ba000006 	blt	8002715c <sys_exec+0x44>
80027140:	e24b3090 	sub	r3, fp, #144	@ 0x90
80027144:	e1a01003 	mov	r1, r3
80027148:	e3a00001 	mov	r0, #1
8002714c:	ebfffbe6 	bl	800260ec <argint>
80027150:	e1a03000 	mov	r3, r0
80027154:	e3530000 	cmp	r3, #0
80027158:	aa000001 	bge	80027164 <sys_exec+0x4c>
8002715c:	e3e03000 	mvn	r3, #0
80027160:	ea00003a 	b	80027250 <sys_exec+0x138>
80027164:	e24b308c 	sub	r3, fp, #140	@ 0x8c
80027168:	e3a02080 	mov	r2, #128	@ 0x80
8002716c:	e3a01000 	mov	r1, #0
80027170:	e1a00003 	mov	r0, r3
80027174:	ebffe3a1 	bl	80020000 <memset>
80027178:	e3a03000 	mov	r3, #0
8002717c:	e50b3008 	str	r3, [fp, #-8]
80027180:	e51b3008 	ldr	r3, [fp, #-8]
80027184:	e353001f 	cmp	r3, #31
80027188:	9a000001 	bls	80027194 <sys_exec+0x7c>
8002718c:	e3e03000 	mvn	r3, #0
80027190:	ea00002e 	b	80027250 <sys_exec+0x138>
80027194:	e51b3008 	ldr	r3, [fp, #-8]
80027198:	e1a03103 	lsl	r3, r3, #2
8002719c:	e1a02003 	mov	r2, r3
800271a0:	e51b3090 	ldr	r3, [fp, #-144]	@ 0xffffff70
800271a4:	e0823003 	add	r3, r2, r3
800271a8:	e24b2094 	sub	r2, fp, #148	@ 0x94
800271ac:	e1a01002 	mov	r1, r2
800271b0:	e1a00003 	mov	r0, r3
800271b4:	ebfffb80 	bl	80025fbc <fetchint>
800271b8:	e1a03000 	mov	r3, r0
800271bc:	e3530000 	cmp	r3, #0
800271c0:	aa000001 	bge	800271cc <sys_exec+0xb4>
800271c4:	e3e03000 	mvn	r3, #0
800271c8:	ea000020 	b	80027250 <sys_exec+0x138>
800271cc:	e51b3094 	ldr	r3, [fp, #-148]	@ 0xffffff6c
800271d0:	e3530000 	cmp	r3, #0
800271d4:	1a00000d 	bne	80027210 <sys_exec+0xf8>
800271d8:	e51b3008 	ldr	r3, [fp, #-8]
800271dc:	e1a03103 	lsl	r3, r3, #2
800271e0:	e2433004 	sub	r3, r3, #4
800271e4:	e083300b 	add	r3, r3, fp
800271e8:	e3a02000 	mov	r2, #0
800271ec:	e5032088 	str	r2, [r3, #-136]	@ 0xffffff78
800271f0:	e1a00000 	nop			@ (mov r0, r0)
800271f4:	e51b300c 	ldr	r3, [fp, #-12]
800271f8:	e24b208c 	sub	r2, fp, #140	@ 0x8c
800271fc:	e1a01002 	mov	r1, r2
80027200:	e1a00003 	mov	r0, r3
80027204:	ebffebca 	bl	80022134 <exec>
80027208:	e1a03000 	mov	r3, r0
8002720c:	ea00000f 	b	80027250 <sys_exec+0x138>
80027210:	e51b0094 	ldr	r0, [fp, #-148]	@ 0xffffff6c
80027214:	e24b208c 	sub	r2, fp, #140	@ 0x8c
80027218:	e51b3008 	ldr	r3, [fp, #-8]
8002721c:	e1a03103 	lsl	r3, r3, #2
80027220:	e0823003 	add	r3, r2, r3
80027224:	e1a01003 	mov	r1, r3
80027228:	ebfffb81 	bl	80026034 <fetchstr>
8002722c:	e1a03000 	mov	r3, r0
80027230:	e3530000 	cmp	r3, #0
80027234:	aa000001 	bge	80027240 <sys_exec+0x128>
80027238:	e3e03000 	mvn	r3, #0
8002723c:	ea000003 	b	80027250 <sys_exec+0x138>
80027240:	e51b3008 	ldr	r3, [fp, #-8]
80027244:	e2833001 	add	r3, r3, #1
80027248:	e50b3008 	str	r3, [fp, #-8]
8002724c:	eaffffcb 	b	80027180 <sys_exec+0x68>
80027250:	e1a00003 	mov	r0, r3
80027254:	e24bd004 	sub	sp, fp, #4
80027258:	e8bd8800 	pop	{fp, pc}

8002725c <sys_pipe>:
8002725c:	e92d4800 	push	{fp, lr}
80027260:	e28db004 	add	fp, sp, #4
80027264:	e24dd018 	sub	sp, sp, #24
80027268:	e24b3010 	sub	r3, fp, #16
8002726c:	e3a02008 	mov	r2, #8
80027270:	e1a01003 	mov	r1, r3
80027274:	e3a00000 	mov	r0, #0
80027278:	ebfffbb6 	bl	80026158 <argptr>
8002727c:	e1a03000 	mov	r3, r0
80027280:	e3530000 	cmp	r3, #0
80027284:	aa000001 	bge	80027290 <sys_pipe+0x34>
80027288:	e3e03000 	mvn	r3, #0
8002728c:	ea000032 	b	8002735c <sys_pipe+0x100>
80027290:	e24b2018 	sub	r2, fp, #24
80027294:	e24b3014 	sub	r3, fp, #20
80027298:	e1a01002 	mov	r1, r2
8002729c:	e1a00003 	mov	r0, r3
800272a0:	ebfff5b9 	bl	8002498c <pipealloc>
800272a4:	e1a03000 	mov	r3, r0
800272a8:	e3530000 	cmp	r3, #0
800272ac:	aa000001 	bge	800272b8 <sys_pipe+0x5c>
800272b0:	e3e03000 	mvn	r3, #0
800272b4:	ea000028 	b	8002735c <sys_pipe+0x100>
800272b8:	e3e03000 	mvn	r3, #0
800272bc:	e50b3008 	str	r3, [fp, #-8]
800272c0:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
800272c4:	e1a00003 	mov	r0, r3
800272c8:	ebfffc4f 	bl	8002640c <fdalloc>
800272cc:	e50b0008 	str	r0, [fp, #-8]
800272d0:	e51b3008 	ldr	r3, [fp, #-8]
800272d4:	e3530000 	cmp	r3, #0
800272d8:	ba000006 	blt	800272f8 <sys_pipe+0x9c>
800272dc:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
800272e0:	e1a00003 	mov	r0, r3
800272e4:	ebfffc48 	bl	8002640c <fdalloc>
800272e8:	e50b000c 	str	r0, [fp, #-12]
800272ec:	e51b300c 	ldr	r3, [fp, #-12]
800272f0:	e3530000 	cmp	r3, #0
800272f4:	aa000010 	bge	8002733c <sys_pipe+0xe0>
800272f8:	e51b3008 	ldr	r3, [fp, #-8]
800272fc:	e3530000 	cmp	r3, #0
80027300:	ba000005 	blt	8002731c <sys_pipe+0xc0>
80027304:	e59f305c 	ldr	r3, [pc, #92]	@ 80027368 <sys_pipe+0x10c>
80027308:	e5933000 	ldr	r3, [r3]
8002730c:	e51b2008 	ldr	r2, [fp, #-8]
80027310:	e282200a 	add	r2, r2, #10
80027314:	e3a01000 	mov	r1, #0
80027318:	e7831102 	str	r1, [r3, r2, lsl #2]
8002731c:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
80027320:	e1a00003 	mov	r0, r3
80027324:	ebffecfa 	bl	80022714 <fileclose>
80027328:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
8002732c:	e1a00003 	mov	r0, r3
80027330:	ebffecf7 	bl	80022714 <fileclose>
80027334:	e3e03000 	mvn	r3, #0
80027338:	ea000007 	b	8002735c <sys_pipe+0x100>
8002733c:	e51b3010 	ldr	r3, [fp, #-16]
80027340:	e51b2008 	ldr	r2, [fp, #-8]
80027344:	e5832000 	str	r2, [r3]
80027348:	e51b3010 	ldr	r3, [fp, #-16]
8002734c:	e2833004 	add	r3, r3, #4
80027350:	e51b200c 	ldr	r2, [fp, #-12]
80027354:	e5832000 	str	r2, [r3]
80027358:	e3a03000 	mov	r3, #0
8002735c:	e1a00003 	mov	r0, r3
80027360:	e24bd004 	sub	sp, fp, #4
80027364:	e8bd8800 	pop	{fp, pc}
80027368:	800af95c 	.word	0x800af95c

8002736c <sys_fork>:
8002736c:	e92d4800 	push	{fp, lr}
80027370:	e28db004 	add	fp, sp, #4
80027374:	ebfff7c6 	bl	80025294 <fork>
80027378:	e1a03000 	mov	r3, r0
8002737c:	e1a00003 	mov	r0, r3
80027380:	e8bd8800 	pop	{fp, pc}

80027384 <sys_exit>:
80027384:	e92d4800 	push	{fp, lr}
80027388:	e28db004 	add	fp, sp, #4
8002738c:	ebfff834 	bl	80025464 <exit>
80027390:	e3a03000 	mov	r3, #0
80027394:	e1a00003 	mov	r0, r3
80027398:	e8bd8800 	pop	{fp, pc}

8002739c <sys_wait>:
8002739c:	e92d4800 	push	{fp, lr}
800273a0:	e28db004 	add	fp, sp, #4
800273a4:	ebfff890 	bl	800255ec <wait>
800273a8:	e1a03000 	mov	r3, r0
800273ac:	e1a00003 	mov	r0, r3
800273b0:	e8bd8800 	pop	{fp, pc}

800273b4 <sys_kill>:
800273b4:	e92d4800 	push	{fp, lr}
800273b8:	e28db004 	add	fp, sp, #4
800273bc:	e24dd008 	sub	sp, sp, #8
800273c0:	e24b3008 	sub	r3, fp, #8
800273c4:	e1a01003 	mov	r1, r3
800273c8:	e3a00000 	mov	r0, #0
800273cc:	ebfffb46 	bl	800260ec <argint>
800273d0:	e1a03000 	mov	r3, r0
800273d4:	e3530000 	cmp	r3, #0
800273d8:	aa000001 	bge	800273e4 <sys_kill+0x30>
800273dc:	e3e03000 	mvn	r3, #0
800273e0:	ea000003 	b	800273f4 <sys_kill+0x40>
800273e4:	e51b3008 	ldr	r3, [fp, #-8]
800273e8:	e1a00003 	mov	r0, r3
800273ec:	ebfffa0c 	bl	80025c24 <kill>
800273f0:	e1a03000 	mov	r3, r0
800273f4:	e1a00003 	mov	r0, r3
800273f8:	e24bd004 	sub	sp, fp, #4
800273fc:	e8bd8800 	pop	{fp, pc}

80027400 <sys_getpid>:
80027400:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
80027404:	e28db000 	add	fp, sp, #0
80027408:	e59f3014 	ldr	r3, [pc, #20]	@ 80027424 <sys_getpid+0x24>
8002740c:	e5933000 	ldr	r3, [r3]
80027410:	e5933010 	ldr	r3, [r3, #16]
80027414:	e1a00003 	mov	r0, r3
80027418:	e28bd000 	add	sp, fp, #0
8002741c:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
80027420:	e12fff1e 	bx	lr
80027424:	800af95c 	.word	0x800af95c

80027428 <sys_sbrk>:
80027428:	e92d4800 	push	{fp, lr}
8002742c:	e28db004 	add	fp, sp, #4
80027430:	e24dd008 	sub	sp, sp, #8
80027434:	e24b300c 	sub	r3, fp, #12
80027438:	e1a01003 	mov	r1, r3
8002743c:	e3a00000 	mov	r0, #0
80027440:	ebfffb29 	bl	800260ec <argint>
80027444:	e1a03000 	mov	r3, r0
80027448:	e3530000 	cmp	r3, #0
8002744c:	aa000001 	bge	80027458 <sys_sbrk+0x30>
80027450:	e3e03000 	mvn	r3, #0
80027454:	ea00000c 	b	8002748c <sys_sbrk+0x64>
80027458:	e59f3038 	ldr	r3, [pc, #56]	@ 80027498 <sys_sbrk+0x70>
8002745c:	e5933000 	ldr	r3, [r3]
80027460:	e5933000 	ldr	r3, [r3]
80027464:	e50b3008 	str	r3, [fp, #-8]
80027468:	e51b300c 	ldr	r3, [fp, #-12]
8002746c:	e1a00003 	mov	r0, r3
80027470:	ebfff74c 	bl	800251a8 <growproc>
80027474:	e1a03000 	mov	r3, r0
80027478:	e3530000 	cmp	r3, #0
8002747c:	aa000001 	bge	80027488 <sys_sbrk+0x60>
80027480:	e3e03000 	mvn	r3, #0
80027484:	ea000000 	b	8002748c <sys_sbrk+0x64>
80027488:	e51b3008 	ldr	r3, [fp, #-8]
8002748c:	e1a00003 	mov	r0, r3
80027490:	e24bd004 	sub	sp, fp, #4
80027494:	e8bd8800 	pop	{fp, pc}
80027498:	800af95c 	.word	0x800af95c

8002749c <sys_sleep>:
8002749c:	e92d4800 	push	{fp, lr}
800274a0:	e28db004 	add	fp, sp, #4
800274a4:	e24dd008 	sub	sp, sp, #8
800274a8:	e24b300c 	sub	r3, fp, #12
800274ac:	e1a01003 	mov	r1, r3
800274b0:	e3a00000 	mov	r0, #0
800274b4:	ebfffb0c 	bl	800260ec <argint>
800274b8:	e1a03000 	mov	r3, r0
800274bc:	e3530000 	cmp	r3, #0
800274c0:	aa000001 	bge	800274cc <sys_sleep+0x30>
800274c4:	e3e03000 	mvn	r3, #0
800274c8:	ea00001f 	b	8002754c <sys_sleep+0xb0>
800274cc:	e59f0084 	ldr	r0, [pc, #132]	@ 80027558 <sys_sleep+0xbc>
800274d0:	ebfffa94 	bl	80025f28 <acquire>
800274d4:	e59f3080 	ldr	r3, [pc, #128]	@ 8002755c <sys_sleep+0xc0>
800274d8:	e5933000 	ldr	r3, [r3]
800274dc:	e50b3008 	str	r3, [fp, #-8]
800274e0:	e59f3078 	ldr	r3, [pc, #120]	@ 80027560 <sys_sleep+0xc4>
800274e4:	e5933000 	ldr	r3, [r3]
800274e8:	e51b200c 	ldr	r2, [fp, #-12]
800274ec:	e5832080 	str	r2, [r3, #128]	@ 0x80
800274f0:	e59f1060 	ldr	r1, [pc, #96]	@ 80027558 <sys_sleep+0xbc>
800274f4:	e59f0060 	ldr	r0, [pc, #96]	@ 8002755c <sys_sleep+0xc0>
800274f8:	ebfff91d 	bl	80025974 <sleep>
800274fc:	ea000008 	b	80027524 <sys_sleep+0x88>
80027500:	e59f3058 	ldr	r3, [pc, #88]	@ 80027560 <sys_sleep+0xc4>
80027504:	e5933000 	ldr	r3, [r3]
80027508:	e5933024 	ldr	r3, [r3, #36]	@ 0x24
8002750c:	e3530000 	cmp	r3, #0
80027510:	0a000003 	beq	80027524 <sys_sleep+0x88>
80027514:	e59f003c 	ldr	r0, [pc, #60]	@ 80027558 <sys_sleep+0xbc>
80027518:	ebfffa8d 	bl	80025f54 <release>
8002751c:	e3e03000 	mvn	r3, #0
80027520:	ea000009 	b	8002754c <sys_sleep+0xb0>
80027524:	e59f3030 	ldr	r3, [pc, #48]	@ 8002755c <sys_sleep+0xc0>
80027528:	e5932000 	ldr	r2, [r3]
8002752c:	e51b3008 	ldr	r3, [fp, #-8]
80027530:	e0423003 	sub	r3, r2, r3
80027534:	e51b200c 	ldr	r2, [fp, #-12]
80027538:	e1530002 	cmp	r3, r2
8002753c:	3affffef 	bcc	80027500 <sys_sleep+0x64>
80027540:	e59f0010 	ldr	r0, [pc, #16]	@ 80027558 <sys_sleep+0xbc>
80027544:	ebfffa82 	bl	80025f54 <release>
80027548:	e3a03000 	mov	r3, #0
8002754c:	e1a00003 	mov	r0, r3
80027550:	e24bd004 	sub	sp, fp, #4
80027554:	e8bd8800 	pop	{fp, pc}
80027558:	800afa20 	.word	0x800afa20
8002755c:	800afa54 	.word	0x800afa54
80027560:	800af95c 	.word	0x800af95c

80027564 <sys_uptime>:
80027564:	e92d4800 	push	{fp, lr}
80027568:	e28db004 	add	fp, sp, #4
8002756c:	e24dd008 	sub	sp, sp, #8
80027570:	e59f0024 	ldr	r0, [pc, #36]	@ 8002759c <sys_uptime+0x38>
80027574:	ebfffa6b 	bl	80025f28 <acquire>
80027578:	e59f3020 	ldr	r3, [pc, #32]	@ 800275a0 <sys_uptime+0x3c>
8002757c:	e5933000 	ldr	r3, [r3]
80027580:	e50b3008 	str	r3, [fp, #-8]
80027584:	e59f0010 	ldr	r0, [pc, #16]	@ 8002759c <sys_uptime+0x38>
80027588:	ebfffa71 	bl	80025f54 <release>
8002758c:	e51b3008 	ldr	r3, [fp, #-8]
80027590:	e1a00003 	mov	r0, r3
80027594:	e24bd004 	sub	sp, fp, #4
80027598:	e8bd8800 	pop	{fp, pc}
8002759c:	800afa20 	.word	0x800afa20
800275a0:	800afa54 	.word	0x800afa54

800275a4 <sys_disproc>:
800275a4:	e92d4800 	push	{fp, lr}
800275a8:	e28db004 	add	fp, sp, #4
800275ac:	ebfffa01 	bl	80025db8 <disproc>
800275b0:	e3a03000 	mov	r3, #0
800275b4:	e1a00003 	mov	r0, r3
800275b8:	e8bd8800 	pop	{fp, pc}

800275bc <trap_swi>:
800275bc:	e92d5fff 	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, sl, fp, ip, lr}
800275c0:	e14f2000 	mrs	r2, SPSR
800275c4:	e92d0004 	stmfd	sp!, {r2}
800275c8:	e92d4000 	stmfd	sp!, {lr}
800275cc:	e94d6000 	stmdb	sp, {sp, lr}^
800275d0:	e24dd008 	sub	sp, sp, #8
800275d4:	e1a0000d 	mov	r0, sp
800275d8:	eb000054 	bl	80027730 <swi_handler>

800275dc <trapret>:
800275dc:	e8dd6000 	ldm	sp, {sp, lr}^
800275e0:	e28dd008 	add	sp, sp, #8
800275e4:	e8bd4000 	ldmfd	sp!, {lr}
800275e8:	e8bd0004 	ldmfd	sp!, {r2}
800275ec:	e16ff002 	msr	SPSR_fsxc, r2
800275f0:	e8fd9fff 	ldm	sp!, {r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, sl, fp, ip, pc}^

800275f4 <trap_irq>:
800275f4:	e24ee004 	sub	lr, lr, #4
800275f8:	e92d4007 	push	{r0, r1, r2, lr}
800275fc:	e14f1000 	mrs	r1, SPSR
80027600:	e1a0000d 	mov	r0, sp
80027604:	e28dd010 	add	sp, sp, #16
80027608:	e10f2000 	mrs	r2, CPSR
8002760c:	e3c2201f 	bic	r2, r2, #31
80027610:	e3822013 	orr	r2, r2, #19
80027614:	e12ff002 	msr	CPSR_fsxc, r2
80027618:	e590200c 	ldr	r2, [r0, #12]
8002761c:	e92d0004 	stmfd	sp!, {r2}
80027620:	e92d1ff8 	push	{r3, r4, r5, r6, r7, r8, r9, sl, fp, ip}
80027624:	e8900038 	ldm	r0, {r3, r4, r5}
80027628:	e92d0038 	push	{r3, r4, r5}
8002762c:	e92d0002 	stmfd	sp!, {r1}
80027630:	e92d4000 	stmfd	sp!, {lr}
80027634:	e94d6000 	stmdb	sp, {sp, lr}^
80027638:	e24dd008 	sub	sp, sp, #8
8002763c:	e1a0000d 	mov	r0, sp
80027640:	eb000047 	bl	80027764 <irq_handler>
80027644:	eaffffe4 	b	800275dc <trapret>

80027648 <trap_reset>:
80027648:	e3a0e000 	mov	lr, #0
8002764c:	e92d5fff 	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, sl, fp, ip, lr}
80027650:	e14f2000 	mrs	r2, SPSR
80027654:	e92d0004 	stmfd	sp!, {r2}
80027658:	e92d4000 	stmfd	sp!, {lr}
8002765c:	e94d6000 	stmdb	sp, {sp, lr}^
80027660:	e24dd008 	sub	sp, sp, #8
80027664:	e1a0000d 	mov	r0, sp
80027668:	eb00004f 	bl	800277ac <reset_handler>
8002766c:	eafffffe 	b	8002766c <trap_reset+0x24>

80027670 <trap_und>:
80027670:	e92d5fff 	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, sl, fp, ip, lr}
80027674:	e14f2000 	mrs	r2, SPSR
80027678:	e92d0004 	stmfd	sp!, {r2}
8002767c:	e92d4000 	stmfd	sp!, {lr}
80027680:	e94d6000 	stmdb	sp, {sp, lr}^
80027684:	e24dd008 	sub	sp, sp, #8
80027688:	e1a0000d 	mov	r0, sp
8002768c:	eb000054 	bl	800277e4 <und_handler>
80027690:	eafffffe 	b	80027690 <trap_und+0x20>

80027694 <trap_iabort>:
80027694:	e24ee004 	sub	lr, lr, #4
80027698:	e92d5fff 	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, sl, fp, ip, lr}
8002769c:	e14f2000 	mrs	r2, SPSR
800276a0:	e92d0004 	stmfd	sp!, {r2}
800276a4:	e92d4000 	stmfd	sp!, {lr}
800276a8:	e94d6000 	stmdb	sp, {sp, lr}^
800276ac:	e24dd008 	sub	sp, sp, #8
800276b0:	e1a0000d 	mov	r0, sp
800276b4:	eb00006d 	bl	80027870 <iabort_handler>
800276b8:	eafffffe 	b	800276b8 <trap_iabort+0x24>

800276bc <trap_dabort>:
800276bc:	e24ee008 	sub	lr, lr, #8
800276c0:	e92d5fff 	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, sl, fp, ip, lr}
800276c4:	e14f2000 	mrs	r2, SPSR
800276c8:	e92d0004 	stmfd	sp!, {r2}
800276cc:	e92d4000 	stmfd	sp!, {lr}
800276d0:	e94d6000 	stmdb	sp, {sp, lr}^
800276d4:	e24dd008 	sub	sp, sp, #8
800276d8:	e1a0000d 	mov	r0, sp
800276dc:	eb00004e 	bl	8002781c <dabort_handler>
800276e0:	eafffffe 	b	800276e0 <trap_dabort+0x24>

800276e4 <trap_na>:
800276e4:	e92d5fff 	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, sl, fp, ip, lr}
800276e8:	e14f2000 	mrs	r2, SPSR
800276ec:	e92d0004 	stmfd	sp!, {r2}
800276f0:	e92d4000 	stmfd	sp!, {lr}
800276f4:	e94d6000 	stmdb	sp, {sp, lr}^
800276f8:	e24dd008 	sub	sp, sp, #8
800276fc:	e1a0000d 	mov	r0, sp
80027700:	eb00006d 	bl	800278bc <na_handler>
80027704:	eafffffe 	b	80027704 <trap_na+0x20>

80027708 <trap_fiq>:
80027708:	e24ee004 	sub	lr, lr, #4
8002770c:	e92d5fff 	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, sl, fp, ip, lr}
80027710:	e14f2000 	mrs	r2, SPSR
80027714:	e92d0004 	stmfd	sp!, {r2}
80027718:	e92d4000 	stmfd	sp!, {lr}
8002771c:	e94d6000 	stmdb	sp, {sp, lr}^
80027720:	e24dd008 	sub	sp, sp, #8
80027724:	e1a0000d 	mov	r0, sp
80027728:	eb000071 	bl	800278f4 <fiq_handler>
8002772c:	eafffffe 	b	8002772c <trap_fiq+0x24>

80027730 <swi_handler>:
80027730:	e92d4800 	push	{fp, lr}
80027734:	e28db004 	add	fp, sp, #4
80027738:	e24dd008 	sub	sp, sp, #8
8002773c:	e50b0008 	str	r0, [fp, #-8]
80027740:	e59f3018 	ldr	r3, [pc, #24]	@ 80027760 <swi_handler+0x30>
80027744:	e5933000 	ldr	r3, [r3]
80027748:	e51b2008 	ldr	r2, [fp, #-8]
8002774c:	e5832018 	str	r2, [r3, #24]
80027750:	ebfffabf 	bl	80026254 <syscall>
80027754:	e1a00000 	nop			@ (mov r0, r0)
80027758:	e24bd004 	sub	sp, fp, #4
8002775c:	e8bd8800 	pop	{fp, pc}
80027760:	800af95c 	.word	0x800af95c

80027764 <irq_handler>:
80027764:	e92d4800 	push	{fp, lr}
80027768:	e28db004 	add	fp, sp, #4
8002776c:	e24dd008 	sub	sp, sp, #8
80027770:	e50b0008 	str	r0, [fp, #-8]
80027774:	e59f302c 	ldr	r3, [pc, #44]	@ 800277a8 <irq_handler+0x44>
80027778:	e5933000 	ldr	r3, [r3]
8002777c:	e3530000 	cmp	r3, #0
80027780:	0a000003 	beq	80027794 <irq_handler+0x30>
80027784:	e59f301c 	ldr	r3, [pc, #28]	@ 800277a8 <irq_handler+0x44>
80027788:	e5933000 	ldr	r3, [r3]
8002778c:	e51b2008 	ldr	r2, [fp, #-8]
80027790:	e5832018 	str	r2, [r3, #24]
80027794:	e51b0008 	ldr	r0, [fp, #-8]
80027798:	eb0004d9 	bl	80028b04 <pic_dispatch>
8002779c:	e1a00000 	nop			@ (mov r0, r0)
800277a0:	e24bd004 	sub	sp, fp, #4
800277a4:	e8bd8800 	pop	{fp, pc}
800277a8:	800af95c 	.word	0x800af95c

800277ac <reset_handler>:
800277ac:	e92d4800 	push	{fp, lr}
800277b0:	e28db004 	add	fp, sp, #4
800277b4:	e24dd008 	sub	sp, sp, #8
800277b8:	e50b0008 	str	r0, [fp, #-8]
800277bc:	ebffe35f 	bl	80020540 <cli>
800277c0:	e51b3008 	ldr	r3, [fp, #-8]
800277c4:	e5933044 	ldr	r3, [r3, #68]	@ 0x44
800277c8:	e1a01003 	mov	r1, r3
800277cc:	e59f000c 	ldr	r0, [pc, #12]	@ 800277e0 <reset_handler+0x34>
800277d0:	ebffe830 	bl	80021898 <cprintf>
800277d4:	e1a00000 	nop			@ (mov r0, r0)
800277d8:	e24bd004 	sub	sp, fp, #4
800277dc:	e8bd8800 	pop	{fp, pc}
800277e0:	800296f0 	.word	0x800296f0

800277e4 <und_handler>:
800277e4:	e92d4800 	push	{fp, lr}
800277e8:	e28db004 	add	fp, sp, #4
800277ec:	e24dd008 	sub	sp, sp, #8
800277f0:	e50b0008 	str	r0, [fp, #-8]
800277f4:	ebffe351 	bl	80020540 <cli>
800277f8:	e51b3008 	ldr	r3, [fp, #-8]
800277fc:	e5933044 	ldr	r3, [r3, #68]	@ 0x44
80027800:	e1a01003 	mov	r1, r3
80027804:	e59f000c 	ldr	r0, [pc, #12]	@ 80027818 <und_handler+0x34>
80027808:	ebffe822 	bl	80021898 <cprintf>
8002780c:	e1a00000 	nop			@ (mov r0, r0)
80027810:	e24bd004 	sub	sp, fp, #4
80027814:	e8bd8800 	pop	{fp, pc}
80027818:	80029704 	.word	0x80029704

8002781c <dabort_handler>:
8002781c:	e92d4800 	push	{fp, lr}
80027820:	e28db004 	add	fp, sp, #4
80027824:	e24dd010 	sub	sp, sp, #16
80027828:	e50b0010 	str	r0, [fp, #-16]
8002782c:	ebffe343 	bl	80020540 <cli>
80027830:	ee153f10 	mrc	15, 0, r3, cr5, cr0, {0}
80027834:	e50b3008 	str	r3, [fp, #-8]
80027838:	ee163f10 	mrc	15, 0, r3, cr6, cr0, {0}
8002783c:	e50b300c 	str	r3, [fp, #-12]
80027840:	e51b3010 	ldr	r3, [fp, #-16]
80027844:	e5931044 	ldr	r1, [r3, #68]	@ 0x44
80027848:	e51b3008 	ldr	r3, [fp, #-8]
8002784c:	e51b200c 	ldr	r2, [fp, #-12]
80027850:	e59f0014 	ldr	r0, [pc, #20]	@ 8002786c <dabort_handler+0x50>
80027854:	ebffe80f 	bl	80021898 <cprintf>
80027858:	e51b0010 	ldr	r0, [fp, #-16]
8002785c:	eb0000b3 	bl	80027b30 <dump_trapframe>
80027860:	e1a00000 	nop			@ (mov r0, r0)
80027864:	e24bd004 	sub	sp, fp, #4
80027868:	e8bd8800 	pop	{fp, pc}
8002786c:	80029714 	.word	0x80029714

80027870 <iabort_handler>:
80027870:	e92d4800 	push	{fp, lr}
80027874:	e28db004 	add	fp, sp, #4
80027878:	e24dd010 	sub	sp, sp, #16
8002787c:	e50b0010 	str	r0, [fp, #-16]
80027880:	ee153f10 	mrc	15, 0, r3, cr5, cr0, {0}
80027884:	e50b3008 	str	r3, [fp, #-8]
80027888:	ebffe32c 	bl	80020540 <cli>
8002788c:	e51b3010 	ldr	r3, [fp, #-16]
80027890:	e5933044 	ldr	r3, [r3, #68]	@ 0x44
80027894:	e51b2008 	ldr	r2, [fp, #-8]
80027898:	e1a01003 	mov	r1, r3
8002789c:	e59f0014 	ldr	r0, [pc, #20]	@ 800278b8 <iabort_handler+0x48>
800278a0:	ebffe7fc 	bl	80021898 <cprintf>
800278a4:	e51b0010 	ldr	r0, [fp, #-16]
800278a8:	eb0000a0 	bl	80027b30 <dump_trapframe>
800278ac:	e1a00000 	nop			@ (mov r0, r0)
800278b0:	e24bd004 	sub	sp, fp, #4
800278b4:	e8bd8800 	pop	{fp, pc}
800278b8:	80029754 	.word	0x80029754

800278bc <na_handler>:
800278bc:	e92d4800 	push	{fp, lr}
800278c0:	e28db004 	add	fp, sp, #4
800278c4:	e24dd008 	sub	sp, sp, #8
800278c8:	e50b0008 	str	r0, [fp, #-8]
800278cc:	ebffe31b 	bl	80020540 <cli>
800278d0:	e51b3008 	ldr	r3, [fp, #-8]
800278d4:	e5933044 	ldr	r3, [r3, #68]	@ 0x44
800278d8:	e1a01003 	mov	r1, r3
800278dc:	e59f000c 	ldr	r0, [pc, #12]	@ 800278f0 <na_handler+0x34>
800278e0:	ebffe7ec 	bl	80021898 <cprintf>
800278e4:	e1a00000 	nop			@ (mov r0, r0)
800278e8:	e24bd004 	sub	sp, fp, #4
800278ec:	e8bd8800 	pop	{fp, pc}
800278f0:	8002977c 	.word	0x8002977c

800278f4 <fiq_handler>:
800278f4:	e92d4800 	push	{fp, lr}
800278f8:	e28db004 	add	fp, sp, #4
800278fc:	e24dd008 	sub	sp, sp, #8
80027900:	e50b0008 	str	r0, [fp, #-8]
80027904:	ebffe30d 	bl	80020540 <cli>
80027908:	e51b3008 	ldr	r3, [fp, #-8]
8002790c:	e5933044 	ldr	r3, [r3, #68]	@ 0x44
80027910:	e1a01003 	mov	r1, r3
80027914:	e59f000c 	ldr	r0, [pc, #12]	@ 80027928 <fiq_handler+0x34>
80027918:	ebffe7de 	bl	80021898 <cprintf>
8002791c:	e1a00000 	nop			@ (mov r0, r0)
80027920:	e24bd004 	sub	sp, fp, #4
80027924:	e8bd8800 	pop	{fp, pc}
80027928:	8002978c 	.word	0x8002978c

8002792c <trap_init>:
8002792c:	e92d4800 	push	{fp, lr}
80027930:	e28db004 	add	fp, sp, #4
80027934:	e24dd020 	sub	sp, sp, #32
80027938:	e59f31c0 	ldr	r3, [pc, #448]	@ 80027b00 <trap_init+0x1d4>
8002793c:	e24bc020 	sub	ip, fp, #32
80027940:	e893000f 	ldm	r3, {r0, r1, r2, r3}
80027944:	e88c000f 	stm	ip, {r0, r1, r2, r3}
80027948:	e59f31b4 	ldr	r3, [pc, #436]	@ 80027b04 <trap_init+0x1d8>
8002794c:	e50b300c 	str	r3, [fp, #-12]
80027950:	e59f31b0 	ldr	r3, [pc, #432]	@ 80027b08 <trap_init+0x1dc>
80027954:	e5933000 	ldr	r3, [r3]
80027958:	e3832018 	orr	r2, r3, #24
8002795c:	e51b300c 	ldr	r3, [fp, #-12]
80027960:	e5832000 	str	r2, [r3]
80027964:	e59f319c 	ldr	r3, [pc, #412]	@ 80027b08 <trap_init+0x1dc>
80027968:	e5932000 	ldr	r2, [r3]
8002796c:	e51b300c 	ldr	r3, [fp, #-12]
80027970:	e2833004 	add	r3, r3, #4
80027974:	e3822018 	orr	r2, r2, #24
80027978:	e5832000 	str	r2, [r3]
8002797c:	e59f3184 	ldr	r3, [pc, #388]	@ 80027b08 <trap_init+0x1dc>
80027980:	e5932000 	ldr	r2, [r3]
80027984:	e51b300c 	ldr	r3, [fp, #-12]
80027988:	e2833008 	add	r3, r3, #8
8002798c:	e3822018 	orr	r2, r2, #24
80027990:	e5832000 	str	r2, [r3]
80027994:	e59f316c 	ldr	r3, [pc, #364]	@ 80027b08 <trap_init+0x1dc>
80027998:	e5932000 	ldr	r2, [r3]
8002799c:	e51b300c 	ldr	r3, [fp, #-12]
800279a0:	e283300c 	add	r3, r3, #12
800279a4:	e3822018 	orr	r2, r2, #24
800279a8:	e5832000 	str	r2, [r3]
800279ac:	e59f3154 	ldr	r3, [pc, #340]	@ 80027b08 <trap_init+0x1dc>
800279b0:	e5932000 	ldr	r2, [r3]
800279b4:	e51b300c 	ldr	r3, [fp, #-12]
800279b8:	e2833010 	add	r3, r3, #16
800279bc:	e3822018 	orr	r2, r2, #24
800279c0:	e5832000 	str	r2, [r3]
800279c4:	e59f313c 	ldr	r3, [pc, #316]	@ 80027b08 <trap_init+0x1dc>
800279c8:	e5932000 	ldr	r2, [r3]
800279cc:	e51b300c 	ldr	r3, [fp, #-12]
800279d0:	e2833014 	add	r3, r3, #20
800279d4:	e3822018 	orr	r2, r2, #24
800279d8:	e5832000 	str	r2, [r3]
800279dc:	e59f3124 	ldr	r3, [pc, #292]	@ 80027b08 <trap_init+0x1dc>
800279e0:	e5932000 	ldr	r2, [r3]
800279e4:	e51b300c 	ldr	r3, [fp, #-12]
800279e8:	e2833018 	add	r3, r3, #24
800279ec:	e3822018 	orr	r2, r2, #24
800279f0:	e5832000 	str	r2, [r3]
800279f4:	e59f310c 	ldr	r3, [pc, #268]	@ 80027b08 <trap_init+0x1dc>
800279f8:	e5932000 	ldr	r2, [r3]
800279fc:	e51b300c 	ldr	r3, [fp, #-12]
80027a00:	e283301c 	add	r3, r3, #28
80027a04:	e3822018 	orr	r2, r2, #24
80027a08:	e5832000 	str	r2, [r3]
80027a0c:	e51b300c 	ldr	r3, [fp, #-12]
80027a10:	e2833020 	add	r3, r3, #32
80027a14:	e59f20f0 	ldr	r2, [pc, #240]	@ 80027b0c <trap_init+0x1e0>
80027a18:	e5832000 	str	r2, [r3]
80027a1c:	e51b300c 	ldr	r3, [fp, #-12]
80027a20:	e2833024 	add	r3, r3, #36	@ 0x24
80027a24:	e59f20e4 	ldr	r2, [pc, #228]	@ 80027b10 <trap_init+0x1e4>
80027a28:	e5832000 	str	r2, [r3]
80027a2c:	e51b300c 	ldr	r3, [fp, #-12]
80027a30:	e2833028 	add	r3, r3, #40	@ 0x28
80027a34:	e59f20d8 	ldr	r2, [pc, #216]	@ 80027b14 <trap_init+0x1e8>
80027a38:	e5832000 	str	r2, [r3]
80027a3c:	e51b300c 	ldr	r3, [fp, #-12]
80027a40:	e283302c 	add	r3, r3, #44	@ 0x2c
80027a44:	e59f20cc 	ldr	r2, [pc, #204]	@ 80027b18 <trap_init+0x1ec>
80027a48:	e5832000 	str	r2, [r3]
80027a4c:	e51b300c 	ldr	r3, [fp, #-12]
80027a50:	e2833030 	add	r3, r3, #48	@ 0x30
80027a54:	e59f20c0 	ldr	r2, [pc, #192]	@ 80027b1c <trap_init+0x1f0>
80027a58:	e5832000 	str	r2, [r3]
80027a5c:	e51b300c 	ldr	r3, [fp, #-12]
80027a60:	e2833034 	add	r3, r3, #52	@ 0x34
80027a64:	e59f20b4 	ldr	r2, [pc, #180]	@ 80027b20 <trap_init+0x1f4>
80027a68:	e5832000 	str	r2, [r3]
80027a6c:	e51b300c 	ldr	r3, [fp, #-12]
80027a70:	e2833038 	add	r3, r3, #56	@ 0x38
80027a74:	e59f20a8 	ldr	r2, [pc, #168]	@ 80027b24 <trap_init+0x1f8>
80027a78:	e5832000 	str	r2, [r3]
80027a7c:	e51b300c 	ldr	r3, [fp, #-12]
80027a80:	e283303c 	add	r3, r3, #60	@ 0x3c
80027a84:	e59f209c 	ldr	r2, [pc, #156]	@ 80027b28 <trap_init+0x1fc>
80027a88:	e5832000 	str	r2, [r3]
80027a8c:	e3a03000 	mov	r3, #0
80027a90:	e50b3008 	str	r3, [fp, #-8]
80027a94:	ea000012 	b	80027ae4 <trap_init+0x1b8>
80027a98:	ebffe6e4 	bl	80021630 <alloc_page>
80027a9c:	e50b0010 	str	r0, [fp, #-16]
80027aa0:	e51b3010 	ldr	r3, [fp, #-16]
80027aa4:	e3530000 	cmp	r3, #0
80027aa8:	1a000001 	bne	80027ab4 <trap_init+0x188>
80027aac:	e59f0078 	ldr	r0, [pc, #120]	@ 80027b2c <trap_init+0x200>
80027ab0:	ebffe815 	bl	80021b0c <panic>
80027ab4:	e51b3008 	ldr	r3, [fp, #-8]
80027ab8:	e1a03103 	lsl	r3, r3, #2
80027abc:	e2433004 	sub	r3, r3, #4
80027ac0:	e083300b 	add	r3, r3, fp
80027ac4:	e513301c 	ldr	r3, [r3, #-28]	@ 0xffffffe4
80027ac8:	e51b2010 	ldr	r2, [fp, #-16]
80027acc:	e1a01002 	mov	r1, r2
80027ad0:	e1a00003 	mov	r0, r3
80027ad4:	ebffe372 	bl	800208a4 <set_stk>
80027ad8:	e51b3008 	ldr	r3, [fp, #-8]
80027adc:	e2833001 	add	r3, r3, #1
80027ae0:	e50b3008 	str	r3, [fp, #-8]
80027ae4:	e51b3008 	ldr	r3, [fp, #-8]
80027ae8:	e3530003 	cmp	r3, #3
80027aec:	9affffe9 	bls	80027a98 <trap_init+0x16c>
80027af0:	e1a00000 	nop			@ (mov r0, r0)
80027af4:	e1a00000 	nop			@ (mov r0, r0)
80027af8:	e24bd004 	sub	sp, fp, #4
80027afc:	e8bd8800 	pop	{fp, pc}
80027b00:	800297c4 	.word	0x800297c4
80027b04:	ffff0000 	.word	0xffff0000
80027b08:	800298d4 	.word	0x800298d4
80027b0c:	80027648 	.word	0x80027648
80027b10:	80027670 	.word	0x80027670
80027b14:	800275bc 	.word	0x800275bc
80027b18:	80027694 	.word	0x80027694
80027b1c:	800276bc 	.word	0x800276bc
80027b20:	800276e4 	.word	0x800276e4
80027b24:	800275f4 	.word	0x800275f4
80027b28:	80027708 	.word	0x80027708
80027b2c:	8002979c 	.word	0x8002979c

80027b30 <dump_trapframe>:
80027b30:	e92d4800 	push	{fp, lr}
80027b34:	e28db004 	add	fp, sp, #4
80027b38:	e24dd008 	sub	sp, sp, #8
80027b3c:	e50b0008 	str	r0, [fp, #-8]
80027b40:	e51b3008 	ldr	r3, [fp, #-8]
80027b44:	e5933008 	ldr	r3, [r3, #8]
80027b48:	e1a01003 	mov	r1, r3
80027b4c:	e59f0138 	ldr	r0, [pc, #312]	@ 80027c8c <dump_trapframe+0x15c>
80027b50:	ebffe750 	bl	80021898 <cprintf>
80027b54:	e51b3008 	ldr	r3, [fp, #-8]
80027b58:	e593300c 	ldr	r3, [r3, #12]
80027b5c:	e1a01003 	mov	r1, r3
80027b60:	e59f0128 	ldr	r0, [pc, #296]	@ 80027c90 <dump_trapframe+0x160>
80027b64:	ebffe74b 	bl	80021898 <cprintf>
80027b68:	e51b3008 	ldr	r3, [fp, #-8]
80027b6c:	e5933010 	ldr	r3, [r3, #16]
80027b70:	e1a01003 	mov	r1, r3
80027b74:	e59f0118 	ldr	r0, [pc, #280]	@ 80027c94 <dump_trapframe+0x164>
80027b78:	ebffe746 	bl	80021898 <cprintf>
80027b7c:	e51b3008 	ldr	r3, [fp, #-8]
80027b80:	e5933014 	ldr	r3, [r3, #20]
80027b84:	e1a01003 	mov	r1, r3
80027b88:	e59f0108 	ldr	r0, [pc, #264]	@ 80027c98 <dump_trapframe+0x168>
80027b8c:	ebffe741 	bl	80021898 <cprintf>
80027b90:	e51b3008 	ldr	r3, [fp, #-8]
80027b94:	e5933018 	ldr	r3, [r3, #24]
80027b98:	e1a01003 	mov	r1, r3
80027b9c:	e59f00f8 	ldr	r0, [pc, #248]	@ 80027c9c <dump_trapframe+0x16c>
80027ba0:	ebffe73c 	bl	80021898 <cprintf>
80027ba4:	e51b3008 	ldr	r3, [fp, #-8]
80027ba8:	e593301c 	ldr	r3, [r3, #28]
80027bac:	e1a01003 	mov	r1, r3
80027bb0:	e59f00e8 	ldr	r0, [pc, #232]	@ 80027ca0 <dump_trapframe+0x170>
80027bb4:	ebffe737 	bl	80021898 <cprintf>
80027bb8:	e51b3008 	ldr	r3, [fp, #-8]
80027bbc:	e5933020 	ldr	r3, [r3, #32]
80027bc0:	e1a01003 	mov	r1, r3
80027bc4:	e59f00d8 	ldr	r0, [pc, #216]	@ 80027ca4 <dump_trapframe+0x174>
80027bc8:	ebffe732 	bl	80021898 <cprintf>
80027bcc:	e51b3008 	ldr	r3, [fp, #-8]
80027bd0:	e5933024 	ldr	r3, [r3, #36]	@ 0x24
80027bd4:	e1a01003 	mov	r1, r3
80027bd8:	e59f00c8 	ldr	r0, [pc, #200]	@ 80027ca8 <dump_trapframe+0x178>
80027bdc:	ebffe72d 	bl	80021898 <cprintf>
80027be0:	e51b3008 	ldr	r3, [fp, #-8]
80027be4:	e5933028 	ldr	r3, [r3, #40]	@ 0x28
80027be8:	e1a01003 	mov	r1, r3
80027bec:	e59f00b8 	ldr	r0, [pc, #184]	@ 80027cac <dump_trapframe+0x17c>
80027bf0:	ebffe728 	bl	80021898 <cprintf>
80027bf4:	e51b3008 	ldr	r3, [fp, #-8]
80027bf8:	e593302c 	ldr	r3, [r3, #44]	@ 0x2c
80027bfc:	e1a01003 	mov	r1, r3
80027c00:	e59f00a8 	ldr	r0, [pc, #168]	@ 80027cb0 <dump_trapframe+0x180>
80027c04:	ebffe723 	bl	80021898 <cprintf>
80027c08:	e51b3008 	ldr	r3, [fp, #-8]
80027c0c:	e5933030 	ldr	r3, [r3, #48]	@ 0x30
80027c10:	e1a01003 	mov	r1, r3
80027c14:	e59f0098 	ldr	r0, [pc, #152]	@ 80027cb4 <dump_trapframe+0x184>
80027c18:	ebffe71e 	bl	80021898 <cprintf>
80027c1c:	e51b3008 	ldr	r3, [fp, #-8]
80027c20:	e5933034 	ldr	r3, [r3, #52]	@ 0x34
80027c24:	e1a01003 	mov	r1, r3
80027c28:	e59f0088 	ldr	r0, [pc, #136]	@ 80027cb8 <dump_trapframe+0x188>
80027c2c:	ebffe719 	bl	80021898 <cprintf>
80027c30:	e51b3008 	ldr	r3, [fp, #-8]
80027c34:	e5933038 	ldr	r3, [r3, #56]	@ 0x38
80027c38:	e1a01003 	mov	r1, r3
80027c3c:	e59f0078 	ldr	r0, [pc, #120]	@ 80027cbc <dump_trapframe+0x18c>
80027c40:	ebffe714 	bl	80021898 <cprintf>
80027c44:	e51b3008 	ldr	r3, [fp, #-8]
80027c48:	e593303c 	ldr	r3, [r3, #60]	@ 0x3c
80027c4c:	e1a01003 	mov	r1, r3
80027c50:	e59f0068 	ldr	r0, [pc, #104]	@ 80027cc0 <dump_trapframe+0x190>
80027c54:	ebffe70f 	bl	80021898 <cprintf>
80027c58:	e51b3008 	ldr	r3, [fp, #-8]
80027c5c:	e5933040 	ldr	r3, [r3, #64]	@ 0x40
80027c60:	e1a01003 	mov	r1, r3
80027c64:	e59f0058 	ldr	r0, [pc, #88]	@ 80027cc4 <dump_trapframe+0x194>
80027c68:	ebffe70a 	bl	80021898 <cprintf>
80027c6c:	e51b3008 	ldr	r3, [fp, #-8]
80027c70:	e5933044 	ldr	r3, [r3, #68]	@ 0x44
80027c74:	e1a01003 	mov	r1, r3
80027c78:	e59f0048 	ldr	r0, [pc, #72]	@ 80027cc8 <dump_trapframe+0x198>
80027c7c:	ebffe705 	bl	80021898 <cprintf>
80027c80:	e1a00000 	nop			@ (mov r0, r0)
80027c84:	e24bd004 	sub	sp, fp, #4
80027c88:	e8bd8800 	pop	{fp, pc}
80027c8c:	800297d4 	.word	0x800297d4
80027c90:	800297e4 	.word	0x800297e4
80027c94:	800297f4 	.word	0x800297f4
80027c98:	80029804 	.word	0x80029804
80027c9c:	80029814 	.word	0x80029814
80027ca0:	80029824 	.word	0x80029824
80027ca4:	80029834 	.word	0x80029834
80027ca8:	80029844 	.word	0x80029844
80027cac:	80029854 	.word	0x80029854
80027cb0:	80029864 	.word	0x80029864
80027cb4:	80029874 	.word	0x80029874
80027cb8:	80029884 	.word	0x80029884
80027cbc:	80029894 	.word	0x80029894
80027cc0:	800298a4 	.word	0x800298a4
80027cc4:	800298b4 	.word	0x800298b4
80027cc8:	800298c4 	.word	0x800298c4

80027ccc <v2p>:
80027ccc:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
80027cd0:	e28db000 	add	fp, sp, #0
80027cd4:	e24dd00c 	sub	sp, sp, #12
80027cd8:	e50b0008 	str	r0, [fp, #-8]
80027cdc:	e51b3008 	ldr	r3, [fp, #-8]
80027ce0:	e2833102 	add	r3, r3, #-2147483648	@ 0x80000000
80027ce4:	e1a00003 	mov	r0, r3
80027ce8:	e28bd000 	add	sp, fp, #0
80027cec:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
80027cf0:	e12fff1e 	bx	lr

80027cf4 <p2v>:
80027cf4:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
80027cf8:	e28db000 	add	fp, sp, #0
80027cfc:	e24dd00c 	sub	sp, sp, #12
80027d00:	e50b0008 	str	r0, [fp, #-8]
80027d04:	e51b3008 	ldr	r3, [fp, #-8]
80027d08:	e2833102 	add	r3, r3, #-2147483648	@ 0x80000000
80027d0c:	e1a00003 	mov	r0, r3
80027d10:	e28bd000 	add	sp, fp, #0
80027d14:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
80027d18:	e12fff1e 	bx	lr

80027d1c <init_vmm>:
80027d1c:	e92d4800 	push	{fp, lr}
80027d20:	e28db004 	add	fp, sp, #4
80027d24:	e59f1018 	ldr	r1, [pc, #24]	@ 80027d44 <init_vmm+0x28>
80027d28:	e59f0018 	ldr	r0, [pc, #24]	@ 80027d48 <init_vmm+0x2c>
80027d2c:	ebfff86b 	bl	80025ee0 <initlock>
80027d30:	e59f3010 	ldr	r3, [pc, #16]	@ 80027d48 <init_vmm+0x2c>
80027d34:	e3a02000 	mov	r2, #0
80027d38:	e5832034 	str	r2, [r3, #52]	@ 0x34
80027d3c:	e1a00000 	nop			@ (mov r0, r0)
80027d40:	e8bd8800 	pop	{fp, pc}
80027d44:	800298d8 	.word	0x800298d8
80027d48:	800af964 	.word	0x800af964

80027d4c <_kpt_free>:
80027d4c:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
80027d50:	e28db000 	add	fp, sp, #0
80027d54:	e24dd014 	sub	sp, sp, #20
80027d58:	e50b0010 	str	r0, [fp, #-16]
80027d5c:	e51b3010 	ldr	r3, [fp, #-16]
80027d60:	e50b3008 	str	r3, [fp, #-8]
80027d64:	e59f3024 	ldr	r3, [pc, #36]	@ 80027d90 <_kpt_free+0x44>
80027d68:	e5932034 	ldr	r2, [r3, #52]	@ 0x34
80027d6c:	e51b3008 	ldr	r3, [fp, #-8]
80027d70:	e5832000 	str	r2, [r3]
80027d74:	e59f2014 	ldr	r2, [pc, #20]	@ 80027d90 <_kpt_free+0x44>
80027d78:	e51b3008 	ldr	r3, [fp, #-8]
80027d7c:	e5823034 	str	r3, [r2, #52]	@ 0x34
80027d80:	e1a00000 	nop			@ (mov r0, r0)
80027d84:	e28bd000 	add	sp, fp, #0
80027d88:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
80027d8c:	e12fff1e 	bx	lr
80027d90:	800af964 	.word	0x800af964

80027d94 <kpt_free>:
80027d94:	e92d4800 	push	{fp, lr}
80027d98:	e28db004 	add	fp, sp, #4
80027d9c:	e24dd008 	sub	sp, sp, #8
80027da0:	e50b0008 	str	r0, [fp, #-8]
80027da4:	e51b3008 	ldr	r3, [fp, #-8]
80027da8:	e59f2034 	ldr	r2, [pc, #52]	@ 80027de4 <kpt_free+0x50>
80027dac:	e1530002 	cmp	r3, r2
80027db0:	9a000003 	bls	80027dc4 <kpt_free+0x30>
80027db4:	e3a0100a 	mov	r1, #10
80027db8:	e51b0008 	ldr	r0, [fp, #-8]
80027dbc:	ebffe5ef 	bl	80021580 <kfree>
80027dc0:	ea000005 	b	80027ddc <kpt_free+0x48>
80027dc4:	e59f001c 	ldr	r0, [pc, #28]	@ 80027de8 <kpt_free+0x54>
80027dc8:	ebfff856 	bl	80025f28 <acquire>
80027dcc:	e51b0008 	ldr	r0, [fp, #-8]
80027dd0:	ebffffdd 	bl	80027d4c <_kpt_free>
80027dd4:	e59f000c 	ldr	r0, [pc, #12]	@ 80027de8 <kpt_free+0x54>
80027dd8:	ebfff85d 	bl	80025f54 <release>
80027ddc:	e24bd004 	sub	sp, fp, #4
80027de0:	e8bd8800 	pop	{fp, pc}
80027de4:	800fffff 	.word	0x800fffff
80027de8:	800af964 	.word	0x800af964

80027dec <kpt_freerange>:
80027dec:	e92d4800 	push	{fp, lr}
80027df0:	e28db004 	add	fp, sp, #4
80027df4:	e24dd008 	sub	sp, sp, #8
80027df8:	e50b0008 	str	r0, [fp, #-8]
80027dfc:	e50b100c 	str	r1, [fp, #-12]
80027e00:	ea000005 	b	80027e1c <kpt_freerange+0x30>
80027e04:	e51b3008 	ldr	r3, [fp, #-8]
80027e08:	e1a00003 	mov	r0, r3
80027e0c:	ebffffce 	bl	80027d4c <_kpt_free>
80027e10:	e51b3008 	ldr	r3, [fp, #-8]
80027e14:	e2833b01 	add	r3, r3, #1024	@ 0x400
80027e18:	e50b3008 	str	r3, [fp, #-8]
80027e1c:	e51b2008 	ldr	r2, [fp, #-8]
80027e20:	e51b300c 	ldr	r3, [fp, #-12]
80027e24:	e1520003 	cmp	r2, r3
80027e28:	3afffff5 	bcc	80027e04 <kpt_freerange+0x18>
80027e2c:	e1a00000 	nop			@ (mov r0, r0)
80027e30:	e1a00000 	nop			@ (mov r0, r0)
80027e34:	e24bd004 	sub	sp, fp, #4
80027e38:	e8bd8800 	pop	{fp, pc}

80027e3c <kpt_alloc>:
80027e3c:	e92d4800 	push	{fp, lr}
80027e40:	e28db004 	add	fp, sp, #4
80027e44:	e24dd008 	sub	sp, sp, #8
80027e48:	e59f007c 	ldr	r0, [pc, #124]	@ 80027ecc <kpt_alloc+0x90>
80027e4c:	ebfff835 	bl	80025f28 <acquire>
80027e50:	e59f3074 	ldr	r3, [pc, #116]	@ 80027ecc <kpt_alloc+0x90>
80027e54:	e5933034 	ldr	r3, [r3, #52]	@ 0x34
80027e58:	e50b3008 	str	r3, [fp, #-8]
80027e5c:	e51b3008 	ldr	r3, [fp, #-8]
80027e60:	e3530000 	cmp	r3, #0
80027e64:	0a000003 	beq	80027e78 <kpt_alloc+0x3c>
80027e68:	e51b3008 	ldr	r3, [fp, #-8]
80027e6c:	e5933000 	ldr	r3, [r3]
80027e70:	e59f2054 	ldr	r2, [pc, #84]	@ 80027ecc <kpt_alloc+0x90>
80027e74:	e5823034 	str	r3, [r2, #52]	@ 0x34
80027e78:	e59f004c 	ldr	r0, [pc, #76]	@ 80027ecc <kpt_alloc+0x90>
80027e7c:	ebfff834 	bl	80025f54 <release>
80027e80:	e51b3008 	ldr	r3, [fp, #-8]
80027e84:	e3530000 	cmp	r3, #0
80027e88:	1a000007 	bne	80027eac <kpt_alloc+0x70>
80027e8c:	e3a0000a 	mov	r0, #10
80027e90:	ebffe563 	bl	80021424 <kmalloc>
80027e94:	e50b0008 	str	r0, [fp, #-8]
80027e98:	e51b3008 	ldr	r3, [fp, #-8]
80027e9c:	e3530000 	cmp	r3, #0
80027ea0:	1a000001 	bne	80027eac <kpt_alloc+0x70>
80027ea4:	e59f0024 	ldr	r0, [pc, #36]	@ 80027ed0 <kpt_alloc+0x94>
80027ea8:	ebffe717 	bl	80021b0c <panic>
80027eac:	e3a02b01 	mov	r2, #1024	@ 0x400
80027eb0:	e3a01000 	mov	r1, #0
80027eb4:	e51b0008 	ldr	r0, [fp, #-8]
80027eb8:	ebffe050 	bl	80020000 <memset>
80027ebc:	e51b3008 	ldr	r3, [fp, #-8]
80027ec0:	e1a00003 	mov	r0, r3
80027ec4:	e24bd004 	sub	sp, fp, #4
80027ec8:	e8bd8800 	pop	{fp, pc}
80027ecc:	800af964 	.word	0x800af964
80027ed0:	800298dc 	.word	0x800298dc

80027ed4 <walkpgdir>:
80027ed4:	e92d4800 	push	{fp, lr}
80027ed8:	e28db004 	add	fp, sp, #4
80027edc:	e24dd018 	sub	sp, sp, #24
80027ee0:	e50b0010 	str	r0, [fp, #-16]
80027ee4:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
80027ee8:	e50b2018 	str	r2, [fp, #-24]	@ 0xffffffe8
80027eec:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
80027ef0:	e1a03a23 	lsr	r3, r3, #20
80027ef4:	e1a03103 	lsl	r3, r3, #2
80027ef8:	e51b2010 	ldr	r2, [fp, #-16]
80027efc:	e0823003 	add	r3, r2, r3
80027f00:	e50b300c 	str	r3, [fp, #-12]
80027f04:	e51b300c 	ldr	r3, [fp, #-12]
80027f08:	e5933000 	ldr	r3, [r3]
80027f0c:	e2033003 	and	r3, r3, #3
80027f10:	e3530000 	cmp	r3, #0
80027f14:	0a000007 	beq	80027f38 <walkpgdir+0x64>
80027f18:	e51b300c 	ldr	r3, [fp, #-12]
80027f1c:	e5933000 	ldr	r3, [r3]
80027f20:	e3c33fff 	bic	r3, r3, #1020	@ 0x3fc
80027f24:	e3c33003 	bic	r3, r3, #3
80027f28:	e1a00003 	mov	r0, r3
80027f2c:	ebffff70 	bl	80027cf4 <p2v>
80027f30:	e50b0008 	str	r0, [fp, #-8]
80027f34:	ea000013 	b	80027f88 <walkpgdir+0xb4>
80027f38:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80027f3c:	e3530000 	cmp	r3, #0
80027f40:	0a000004 	beq	80027f58 <walkpgdir+0x84>
80027f44:	ebffffbc 	bl	80027e3c <kpt_alloc>
80027f48:	e50b0008 	str	r0, [fp, #-8]
80027f4c:	e51b3008 	ldr	r3, [fp, #-8]
80027f50:	e3530000 	cmp	r3, #0
80027f54:	1a000001 	bne	80027f60 <walkpgdir+0x8c>
80027f58:	e3a03000 	mov	r3, #0
80027f5c:	ea00000f 	b	80027fa0 <walkpgdir+0xcc>
80027f60:	e3a02b01 	mov	r2, #1024	@ 0x400
80027f64:	e3a01000 	mov	r1, #0
80027f68:	e51b0008 	ldr	r0, [fp, #-8]
80027f6c:	ebffe023 	bl	80020000 <memset>
80027f70:	e51b0008 	ldr	r0, [fp, #-8]
80027f74:	ebffff54 	bl	80027ccc <v2p>
80027f78:	e1a03000 	mov	r3, r0
80027f7c:	e3832001 	orr	r2, r3, #1
80027f80:	e51b300c 	ldr	r3, [fp, #-12]
80027f84:	e5832000 	str	r2, [r3]
80027f88:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
80027f8c:	e1a03623 	lsr	r3, r3, #12
80027f90:	e6ef3073 	uxtb	r3, r3
80027f94:	e1a03103 	lsl	r3, r3, #2
80027f98:	e51b2008 	ldr	r2, [fp, #-8]
80027f9c:	e0823003 	add	r3, r2, r3
80027fa0:	e1a00003 	mov	r0, r3
80027fa4:	e24bd004 	sub	sp, fp, #4
80027fa8:	e8bd8800 	pop	{fp, pc}

80027fac <mappages>:
80027fac:	e92d4800 	push	{fp, lr}
80027fb0:	e28db004 	add	fp, sp, #4
80027fb4:	e24dd020 	sub	sp, sp, #32
80027fb8:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
80027fbc:	e50b101c 	str	r1, [fp, #-28]	@ 0xffffffe4
80027fc0:	e50b2020 	str	r2, [fp, #-32]	@ 0xffffffe0
80027fc4:	e50b3024 	str	r3, [fp, #-36]	@ 0xffffffdc
80027fc8:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
80027fcc:	e3c33eff 	bic	r3, r3, #4080	@ 0xff0
80027fd0:	e3c3300f 	bic	r3, r3, #15
80027fd4:	e50b3008 	str	r3, [fp, #-8]
80027fd8:	e51b201c 	ldr	r2, [fp, #-28]	@ 0xffffffe4
80027fdc:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
80027fe0:	e0823003 	add	r3, r2, r3
80027fe4:	e2433001 	sub	r3, r3, #1
80027fe8:	e3c33eff 	bic	r3, r3, #4080	@ 0xff0
80027fec:	e3c3300f 	bic	r3, r3, #15
80027ff0:	e50b300c 	str	r3, [fp, #-12]
80027ff4:	e3a02001 	mov	r2, #1
80027ff8:	e51b1008 	ldr	r1, [fp, #-8]
80027ffc:	e51b0018 	ldr	r0, [fp, #-24]	@ 0xffffffe8
80028000:	ebffffb3 	bl	80027ed4 <walkpgdir>
80028004:	e50b0010 	str	r0, [fp, #-16]
80028008:	e51b3010 	ldr	r3, [fp, #-16]
8002800c:	e3530000 	cmp	r3, #0
80028010:	1a000001 	bne	8002801c <mappages+0x70>
80028014:	e3e03000 	mvn	r3, #0
80028018:	ea00001b 	b	8002808c <mappages+0xe0>
8002801c:	e51b3010 	ldr	r3, [fp, #-16]
80028020:	e5933000 	ldr	r3, [r3]
80028024:	e2033003 	and	r3, r3, #3
80028028:	e3530000 	cmp	r3, #0
8002802c:	0a000001 	beq	80028038 <mappages+0x8c>
80028030:	e59f0060 	ldr	r0, [pc, #96]	@ 80028098 <mappages+0xec>
80028034:	ebffe6b4 	bl	80021b0c <panic>
80028038:	e59b3004 	ldr	r3, [fp, #4]
8002803c:	e1a03203 	lsl	r3, r3, #4
80028040:	e2032030 	and	r2, r3, #48	@ 0x30
80028044:	e51b3024 	ldr	r3, [fp, #-36]	@ 0xffffffdc
80028048:	e1823003 	orr	r3, r2, r3
8002804c:	e383200e 	orr	r2, r3, #14
80028050:	e51b3010 	ldr	r3, [fp, #-16]
80028054:	e5832000 	str	r2, [r3]
80028058:	e51b2008 	ldr	r2, [fp, #-8]
8002805c:	e51b300c 	ldr	r3, [fp, #-12]
80028060:	e1520003 	cmp	r2, r3
80028064:	0a000006 	beq	80028084 <mappages+0xd8>
80028068:	e51b3008 	ldr	r3, [fp, #-8]
8002806c:	e2833a01 	add	r3, r3, #4096	@ 0x1000
80028070:	e50b3008 	str	r3, [fp, #-8]
80028074:	e51b3024 	ldr	r3, [fp, #-36]	@ 0xffffffdc
80028078:	e2833a01 	add	r3, r3, #4096	@ 0x1000
8002807c:	e50b3024 	str	r3, [fp, #-36]	@ 0xffffffdc
80028080:	eaffffdb 	b	80027ff4 <mappages+0x48>
80028084:	e1a00000 	nop			@ (mov r0, r0)
80028088:	e3a03000 	mov	r3, #0
8002808c:	e1a00003 	mov	r0, r3
80028090:	e24bd004 	sub	sp, fp, #4
80028094:	e8bd8800 	pop	{fp, pc}
80028098:	800298ec 	.word	0x800298ec

8002809c <flush_tlb>:
8002809c:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
800280a0:	e28db000 	add	fp, sp, #0
800280a4:	e24dd00c 	sub	sp, sp, #12
800280a8:	e3a03000 	mov	r3, #0
800280ac:	e50b3008 	str	r3, [fp, #-8]
800280b0:	e51b3008 	ldr	r3, [fp, #-8]
800280b4:	ee083f17 	mcr	15, 0, r3, cr8, cr7, {0}
800280b8:	e51b3008 	ldr	r3, [fp, #-8]
800280bc:	ee073f1a 	mcr	15, 0, r3, cr7, cr10, {0}
800280c0:	e51b3008 	ldr	r3, [fp, #-8]
800280c4:	ee073f1b 	mcr	15, 0, r3, cr7, cr11, {0}
800280c8:	e1a00000 	nop			@ (mov r0, r0)
800280cc:	e28bd000 	add	sp, fp, #0
800280d0:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
800280d4:	e12fff1e 	bx	lr

800280d8 <switchuvm>:
800280d8:	e92d4800 	push	{fp, lr}
800280dc:	e28db004 	add	fp, sp, #4
800280e0:	e24dd010 	sub	sp, sp, #16
800280e4:	e50b0010 	str	r0, [fp, #-16]
800280e8:	ebffe14f 	bl	8002062c <pushcli>
800280ec:	e51b3010 	ldr	r3, [fp, #-16]
800280f0:	e5933004 	ldr	r3, [r3, #4]
800280f4:	e3530000 	cmp	r3, #0
800280f8:	1a000001 	bne	80028104 <switchuvm+0x2c>
800280fc:	e59f002c 	ldr	r0, [pc, #44]	@ 80028130 <switchuvm+0x58>
80028100:	ebffe681 	bl	80021b0c <panic>
80028104:	e51b3010 	ldr	r3, [fp, #-16]
80028108:	e5933004 	ldr	r3, [r3, #4]
8002810c:	e2833102 	add	r3, r3, #-2147483648	@ 0x80000000
80028110:	e50b3008 	str	r3, [fp, #-8]
80028114:	e51b3008 	ldr	r3, [fp, #-8]
80028118:	ee023f10 	mcr	15, 0, r3, cr2, cr0, {0}
8002811c:	ebffffde 	bl	8002809c <flush_tlb>
80028120:	ebffe156 	bl	80020680 <popcli>
80028124:	e1a00000 	nop			@ (mov r0, r0)
80028128:	e24bd004 	sub	sp, fp, #4
8002812c:	e8bd8800 	pop	{fp, pc}
80028130:	800298f4 	.word	0x800298f4

80028134 <inituvm>:
80028134:	e92d4800 	push	{fp, lr}
80028138:	e28db004 	add	fp, sp, #4
8002813c:	e24dd020 	sub	sp, sp, #32
80028140:	e50b0010 	str	r0, [fp, #-16]
80028144:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
80028148:	e50b2018 	str	r2, [fp, #-24]	@ 0xffffffe8
8002814c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80028150:	e3530a01 	cmp	r3, #4096	@ 0x1000
80028154:	3a000001 	bcc	80028160 <inituvm+0x2c>
80028158:	e59f0058 	ldr	r0, [pc, #88]	@ 800281b8 <inituvm+0x84>
8002815c:	ebffe66a 	bl	80021b0c <panic>
80028160:	ebffe532 	bl	80021630 <alloc_page>
80028164:	e50b0008 	str	r0, [fp, #-8]
80028168:	e3a02a01 	mov	r2, #4096	@ 0x1000
8002816c:	e3a01000 	mov	r1, #0
80028170:	e51b0008 	ldr	r0, [fp, #-8]
80028174:	ebffdfa1 	bl	80020000 <memset>
80028178:	e51b0008 	ldr	r0, [fp, #-8]
8002817c:	ebfffed2 	bl	80027ccc <v2p>
80028180:	e1a03000 	mov	r3, r0
80028184:	e3a02003 	mov	r2, #3
80028188:	e58d2000 	str	r2, [sp]
8002818c:	e3a02a01 	mov	r2, #4096	@ 0x1000
80028190:	e3a01000 	mov	r1, #0
80028194:	e51b0010 	ldr	r0, [fp, #-16]
80028198:	ebffff83 	bl	80027fac <mappages>
8002819c:	e51b2018 	ldr	r2, [fp, #-24]	@ 0xffffffe8
800281a0:	e51b1014 	ldr	r1, [fp, #-20]	@ 0xffffffec
800281a4:	e51b0008 	ldr	r0, [fp, #-8]
800281a8:	ebffe006 	bl	800201c8 <memmove>
800281ac:	e1a00000 	nop			@ (mov r0, r0)
800281b0:	e24bd004 	sub	sp, fp, #4
800281b4:	e8bd8800 	pop	{fp, pc}
800281b8:	80029908 	.word	0x80029908

800281bc <loaduvm>:
800281bc:	e92d4800 	push	{fp, lr}
800281c0:	e28db004 	add	fp, sp, #4
800281c4:	e24dd020 	sub	sp, sp, #32
800281c8:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
800281cc:	e50b101c 	str	r1, [fp, #-28]	@ 0xffffffe4
800281d0:	e50b2020 	str	r2, [fp, #-32]	@ 0xffffffe0
800281d4:	e50b3024 	str	r3, [fp, #-36]	@ 0xffffffdc
800281d8:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
800281dc:	e1a03a03 	lsl	r3, r3, #20
800281e0:	e1a03a23 	lsr	r3, r3, #20
800281e4:	e3530000 	cmp	r3, #0
800281e8:	0a000001 	beq	800281f4 <loaduvm+0x38>
800281ec:	e59f00f0 	ldr	r0, [pc, #240]	@ 800282e4 <loaduvm+0x128>
800281f0:	ebffe645 	bl	80021b0c <panic>
800281f4:	e3a03000 	mov	r3, #0
800281f8:	e50b3008 	str	r3, [fp, #-8]
800281fc:	ea000030 	b	800282c4 <loaduvm+0x108>
80028200:	e51b201c 	ldr	r2, [fp, #-28]	@ 0xffffffe4
80028204:	e51b3008 	ldr	r3, [fp, #-8]
80028208:	e0823003 	add	r3, r2, r3
8002820c:	e3a02000 	mov	r2, #0
80028210:	e1a01003 	mov	r1, r3
80028214:	e51b0018 	ldr	r0, [fp, #-24]	@ 0xffffffe8
80028218:	ebffff2d 	bl	80027ed4 <walkpgdir>
8002821c:	e50b0010 	str	r0, [fp, #-16]
80028220:	e51b3010 	ldr	r3, [fp, #-16]
80028224:	e3530000 	cmp	r3, #0
80028228:	1a000001 	bne	80028234 <loaduvm+0x78>
8002822c:	e59f00b4 	ldr	r0, [pc, #180]	@ 800282e8 <loaduvm+0x12c>
80028230:	ebffe635 	bl	80021b0c <panic>
80028234:	e51b3010 	ldr	r3, [fp, #-16]
80028238:	e5933000 	ldr	r3, [r3]
8002823c:	e3c33eff 	bic	r3, r3, #4080	@ 0xff0
80028240:	e3c3300f 	bic	r3, r3, #15
80028244:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
80028248:	e59b2004 	ldr	r2, [fp, #4]
8002824c:	e51b3008 	ldr	r3, [fp, #-8]
80028250:	e0423003 	sub	r3, r2, r3
80028254:	e3530a01 	cmp	r3, #4096	@ 0x1000
80028258:	2a000004 	bcs	80028270 <loaduvm+0xb4>
8002825c:	e59b2004 	ldr	r2, [fp, #4]
80028260:	e51b3008 	ldr	r3, [fp, #-8]
80028264:	e0423003 	sub	r3, r2, r3
80028268:	e50b300c 	str	r3, [fp, #-12]
8002826c:	ea000001 	b	80028278 <loaduvm+0xbc>
80028270:	e3a03a01 	mov	r3, #4096	@ 0x1000
80028274:	e50b300c 	str	r3, [fp, #-12]
80028278:	e51b0014 	ldr	r0, [fp, #-20]	@ 0xffffffec
8002827c:	ebfffe9c 	bl	80027cf4 <p2v>
80028280:	e1a01000 	mov	r1, r0
80028284:	e51b2024 	ldr	r2, [fp, #-36]	@ 0xffffffdc
80028288:	e51b3008 	ldr	r3, [fp, #-8]
8002828c:	e0822003 	add	r2, r2, r3
80028290:	e51b300c 	ldr	r3, [fp, #-12]
80028294:	e51b0020 	ldr	r0, [fp, #-32]	@ 0xffffffe0
80028298:	ebffed94 	bl	800238f0 <readi>
8002829c:	e1a03000 	mov	r3, r0
800282a0:	e1a02003 	mov	r2, r3
800282a4:	e51b300c 	ldr	r3, [fp, #-12]
800282a8:	e1530002 	cmp	r3, r2
800282ac:	0a000001 	beq	800282b8 <loaduvm+0xfc>
800282b0:	e3e03000 	mvn	r3, #0
800282b4:	ea000007 	b	800282d8 <loaduvm+0x11c>
800282b8:	e51b3008 	ldr	r3, [fp, #-8]
800282bc:	e2833a01 	add	r3, r3, #4096	@ 0x1000
800282c0:	e50b3008 	str	r3, [fp, #-8]
800282c4:	e51b2008 	ldr	r2, [fp, #-8]
800282c8:	e59b3004 	ldr	r3, [fp, #4]
800282cc:	e1520003 	cmp	r2, r3
800282d0:	3affffca 	bcc	80028200 <loaduvm+0x44>
800282d4:	e3a03000 	mov	r3, #0
800282d8:	e1a00003 	mov	r0, r3
800282dc:	e24bd004 	sub	sp, fp, #4
800282e0:	e8bd8800 	pop	{fp, pc}
800282e4:	80029924 	.word	0x80029924
800282e8:	80029948 	.word	0x80029948

800282ec <allocuvm>:
800282ec:	e92d4810 	push	{r4, fp, lr}
800282f0:	e28db008 	add	fp, sp, #8
800282f4:	e24dd024 	sub	sp, sp, #36	@ 0x24
800282f8:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
800282fc:	e50b101c 	str	r1, [fp, #-28]	@ 0xffffffe4
80028300:	e50b2020 	str	r2, [fp, #-32]	@ 0xffffffe0
80028304:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
80028308:	e373021f 	cmn	r3, #-268435455	@ 0xf0000001
8002830c:	9a000001 	bls	80028318 <allocuvm+0x2c>
80028310:	e3a03000 	mov	r3, #0
80028314:	ea00002f 	b	800283d8 <allocuvm+0xec>
80028318:	e51b2020 	ldr	r2, [fp, #-32]	@ 0xffffffe0
8002831c:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
80028320:	e1520003 	cmp	r2, r3
80028324:	2a000001 	bcs	80028330 <allocuvm+0x44>
80028328:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
8002832c:	ea000029 	b	800283d8 <allocuvm+0xec>
80028330:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
80028334:	e2833eff 	add	r3, r3, #4080	@ 0xff0
80028338:	e283300f 	add	r3, r3, #15
8002833c:	e3c33eff 	bic	r3, r3, #4080	@ 0xff0
80028340:	e3c3300f 	bic	r3, r3, #15
80028344:	e50b3010 	str	r3, [fp, #-16]
80028348:	ea00001d 	b	800283c4 <allocuvm+0xd8>
8002834c:	ebffe4b7 	bl	80021630 <alloc_page>
80028350:	e50b0014 	str	r0, [fp, #-20]	@ 0xffffffec
80028354:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
80028358:	e3530000 	cmp	r3, #0
8002835c:	1a000007 	bne	80028380 <allocuvm+0x94>
80028360:	e59f007c 	ldr	r0, [pc, #124]	@ 800283e4 <allocuvm+0xf8>
80028364:	ebffe54b 	bl	80021898 <cprintf>
80028368:	e51b201c 	ldr	r2, [fp, #-28]	@ 0xffffffe4
8002836c:	e51b1020 	ldr	r1, [fp, #-32]	@ 0xffffffe0
80028370:	e51b0018 	ldr	r0, [fp, #-24]	@ 0xffffffe8
80028374:	eb00001b 	bl	800283e8 <deallocuvm>
80028378:	e3a03000 	mov	r3, #0
8002837c:	ea000015 	b	800283d8 <allocuvm+0xec>
80028380:	e3a02a01 	mov	r2, #4096	@ 0x1000
80028384:	e3a01000 	mov	r1, #0
80028388:	e51b0014 	ldr	r0, [fp, #-20]	@ 0xffffffec
8002838c:	ebffdf1b 	bl	80020000 <memset>
80028390:	e51b4010 	ldr	r4, [fp, #-16]
80028394:	e51b0014 	ldr	r0, [fp, #-20]	@ 0xffffffec
80028398:	ebfffe4b 	bl	80027ccc <v2p>
8002839c:	e1a03000 	mov	r3, r0
800283a0:	e3a02003 	mov	r2, #3
800283a4:	e58d2000 	str	r2, [sp]
800283a8:	e3a02a01 	mov	r2, #4096	@ 0x1000
800283ac:	e1a01004 	mov	r1, r4
800283b0:	e51b0018 	ldr	r0, [fp, #-24]	@ 0xffffffe8
800283b4:	ebfffefc 	bl	80027fac <mappages>
800283b8:	e51b3010 	ldr	r3, [fp, #-16]
800283bc:	e2833a01 	add	r3, r3, #4096	@ 0x1000
800283c0:	e50b3010 	str	r3, [fp, #-16]
800283c4:	e51b2010 	ldr	r2, [fp, #-16]
800283c8:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
800283cc:	e1520003 	cmp	r2, r3
800283d0:	3affffdd 	bcc	8002834c <allocuvm+0x60>
800283d4:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
800283d8:	e1a00003 	mov	r0, r3
800283dc:	e24bd008 	sub	sp, fp, #8
800283e0:	e8bd8810 	pop	{r4, fp, pc}
800283e4:	80029968 	.word	0x80029968

800283e8 <deallocuvm>:
800283e8:	e92d4800 	push	{fp, lr}
800283ec:	e28db004 	add	fp, sp, #4
800283f0:	e24dd020 	sub	sp, sp, #32
800283f4:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
800283f8:	e50b101c 	str	r1, [fp, #-28]	@ 0xffffffe4
800283fc:	e50b2020 	str	r2, [fp, #-32]	@ 0xffffffe0
80028400:	e51b2020 	ldr	r2, [fp, #-32]	@ 0xffffffe0
80028404:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
80028408:	e1520003 	cmp	r2, r3
8002840c:	3a000001 	bcc	80028418 <deallocuvm+0x30>
80028410:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
80028414:	ea000035 	b	800284f0 <deallocuvm+0x108>
80028418:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
8002841c:	e2833eff 	add	r3, r3, #4080	@ 0xff0
80028420:	e283300f 	add	r3, r3, #15
80028424:	e3c33eff 	bic	r3, r3, #4080	@ 0xff0
80028428:	e3c3300f 	bic	r3, r3, #15
8002842c:	e50b3008 	str	r3, [fp, #-8]
80028430:	ea000029 	b	800284dc <deallocuvm+0xf4>
80028434:	e51b3008 	ldr	r3, [fp, #-8]
80028438:	e3a02000 	mov	r2, #0
8002843c:	e1a01003 	mov	r1, r3
80028440:	e51b0018 	ldr	r0, [fp, #-24]	@ 0xffffffe8
80028444:	ebfffea2 	bl	80027ed4 <walkpgdir>
80028448:	e50b000c 	str	r0, [fp, #-12]
8002844c:	e51b300c 	ldr	r3, [fp, #-12]
80028450:	e3530000 	cmp	r3, #0
80028454:	1a000006 	bne	80028474 <deallocuvm+0x8c>
80028458:	e51b3008 	ldr	r3, [fp, #-8]
8002845c:	e243337f 	sub	r3, r3, #-67108863	@ 0xfc000001
80028460:	e243363f 	sub	r3, r3, #66060288	@ 0x3f00000
80028464:	e1a03a23 	lsr	r3, r3, #20
80028468:	e1a03a03 	lsl	r3, r3, #20
8002846c:	e50b3008 	str	r3, [fp, #-8]
80028470:	ea000016 	b	800284d0 <deallocuvm+0xe8>
80028474:	e51b300c 	ldr	r3, [fp, #-12]
80028478:	e5933000 	ldr	r3, [r3]
8002847c:	e2033003 	and	r3, r3, #3
80028480:	e3530000 	cmp	r3, #0
80028484:	0a000011 	beq	800284d0 <deallocuvm+0xe8>
80028488:	e51b300c 	ldr	r3, [fp, #-12]
8002848c:	e5933000 	ldr	r3, [r3]
80028490:	e3c33eff 	bic	r3, r3, #4080	@ 0xff0
80028494:	e3c3300f 	bic	r3, r3, #15
80028498:	e50b3010 	str	r3, [fp, #-16]
8002849c:	e51b3010 	ldr	r3, [fp, #-16]
800284a0:	e3530000 	cmp	r3, #0
800284a4:	1a000001 	bne	800284b0 <deallocuvm+0xc8>
800284a8:	e59f004c 	ldr	r0, [pc, #76]	@ 800284fc <deallocuvm+0x114>
800284ac:	ebffe596 	bl	80021b0c <panic>
800284b0:	e51b0010 	ldr	r0, [fp, #-16]
800284b4:	ebfffe0e 	bl	80027cf4 <p2v>
800284b8:	e1a03000 	mov	r3, r0
800284bc:	e1a00003 	mov	r0, r3
800284c0:	ebffe450 	bl	80021608 <free_page>
800284c4:	e51b300c 	ldr	r3, [fp, #-12]
800284c8:	e3a02000 	mov	r2, #0
800284cc:	e5832000 	str	r2, [r3]
800284d0:	e51b3008 	ldr	r3, [fp, #-8]
800284d4:	e2833a01 	add	r3, r3, #4096	@ 0x1000
800284d8:	e50b3008 	str	r3, [fp, #-8]
800284dc:	e51b2008 	ldr	r2, [fp, #-8]
800284e0:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
800284e4:	e1520003 	cmp	r2, r3
800284e8:	3affffd1 	bcc	80028434 <deallocuvm+0x4c>
800284ec:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
800284f0:	e1a00003 	mov	r0, r3
800284f4:	e24bd004 	sub	sp, fp, #4
800284f8:	e8bd8800 	pop	{fp, pc}
800284fc:	80029980 	.word	0x80029980

80028500 <freevm>:
80028500:	e92d4800 	push	{fp, lr}
80028504:	e28db004 	add	fp, sp, #4
80028508:	e24dd010 	sub	sp, sp, #16
8002850c:	e50b0010 	str	r0, [fp, #-16]
80028510:	e51b3010 	ldr	r3, [fp, #-16]
80028514:	e3530000 	cmp	r3, #0
80028518:	1a000001 	bne	80028524 <freevm+0x24>
8002851c:	e59f0098 	ldr	r0, [pc, #152]	@ 800285bc <freevm+0xbc>
80028520:	ebffe579 	bl	80021b0c <panic>
80028524:	e3a02000 	mov	r2, #0
80028528:	e3a01201 	mov	r1, #268435456	@ 0x10000000
8002852c:	e51b0010 	ldr	r0, [fp, #-16]
80028530:	ebffffac 	bl	800283e8 <deallocuvm>
80028534:	e3a03000 	mov	r3, #0
80028538:	e50b3008 	str	r3, [fp, #-8]
8002853c:	ea000016 	b	8002859c <freevm+0x9c>
80028540:	e51b3008 	ldr	r3, [fp, #-8]
80028544:	e1a03103 	lsl	r3, r3, #2
80028548:	e51b2010 	ldr	r2, [fp, #-16]
8002854c:	e0823003 	add	r3, r2, r3
80028550:	e5933000 	ldr	r3, [r3]
80028554:	e2033003 	and	r3, r3, #3
80028558:	e3530000 	cmp	r3, #0
8002855c:	0a00000b 	beq	80028590 <freevm+0x90>
80028560:	e51b3008 	ldr	r3, [fp, #-8]
80028564:	e1a03103 	lsl	r3, r3, #2
80028568:	e51b2010 	ldr	r2, [fp, #-16]
8002856c:	e0823003 	add	r3, r2, r3
80028570:	e5933000 	ldr	r3, [r3]
80028574:	e3c33fff 	bic	r3, r3, #1020	@ 0x3fc
80028578:	e3c33003 	bic	r3, r3, #3
8002857c:	e1a00003 	mov	r0, r3
80028580:	ebfffddb 	bl	80027cf4 <p2v>
80028584:	e50b000c 	str	r0, [fp, #-12]
80028588:	e51b000c 	ldr	r0, [fp, #-12]
8002858c:	ebfffe00 	bl	80027d94 <kpt_free>
80028590:	e51b3008 	ldr	r3, [fp, #-8]
80028594:	e2833001 	add	r3, r3, #1
80028598:	e50b3008 	str	r3, [fp, #-8]
8002859c:	e51b3008 	ldr	r3, [fp, #-8]
800285a0:	e35300ff 	cmp	r3, #255	@ 0xff
800285a4:	9affffe5 	bls	80028540 <freevm+0x40>
800285a8:	e51b0010 	ldr	r0, [fp, #-16]
800285ac:	ebfffdf8 	bl	80027d94 <kpt_free>
800285b0:	e1a00000 	nop			@ (mov r0, r0)
800285b4:	e24bd004 	sub	sp, fp, #4
800285b8:	e8bd8800 	pop	{fp, pc}
800285bc:	8002998c 	.word	0x8002998c

800285c0 <clearpteu>:
800285c0:	e92d4800 	push	{fp, lr}
800285c4:	e28db004 	add	fp, sp, #4
800285c8:	e24dd010 	sub	sp, sp, #16
800285cc:	e50b0010 	str	r0, [fp, #-16]
800285d0:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
800285d4:	e3a02000 	mov	r2, #0
800285d8:	e51b1014 	ldr	r1, [fp, #-20]	@ 0xffffffec
800285dc:	e51b0010 	ldr	r0, [fp, #-16]
800285e0:	ebfffe3b 	bl	80027ed4 <walkpgdir>
800285e4:	e50b0008 	str	r0, [fp, #-8]
800285e8:	e51b3008 	ldr	r3, [fp, #-8]
800285ec:	e3530000 	cmp	r3, #0
800285f0:	1a000001 	bne	800285fc <clearpteu+0x3c>
800285f4:	e59f0024 	ldr	r0, [pc, #36]	@ 80028620 <clearpteu+0x60>
800285f8:	ebffe543 	bl	80021b0c <panic>
800285fc:	e51b3008 	ldr	r3, [fp, #-8]
80028600:	e5933000 	ldr	r3, [r3]
80028604:	e3c33030 	bic	r3, r3, #48	@ 0x30
80028608:	e3832010 	orr	r2, r3, #16
8002860c:	e51b3008 	ldr	r3, [fp, #-8]
80028610:	e5832000 	str	r2, [r3]
80028614:	e1a00000 	nop			@ (mov r0, r0)
80028618:	e24bd004 	sub	sp, fp, #4
8002861c:	e8bd8800 	pop	{fp, pc}
80028620:	800299a0 	.word	0x800299a0

80028624 <copyuvm>:
80028624:	e92d4810 	push	{r4, fp, lr}
80028628:	e28db008 	add	fp, sp, #8
8002862c:	e24dd02c 	sub	sp, sp, #44	@ 0x2c
80028630:	e50b0028 	str	r0, [fp, #-40]	@ 0xffffffd8
80028634:	e50b102c 	str	r1, [fp, #-44]	@ 0xffffffd4
80028638:	ebfffdff 	bl	80027e3c <kpt_alloc>
8002863c:	e50b0014 	str	r0, [fp, #-20]	@ 0xffffffec
80028640:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
80028644:	e3530000 	cmp	r3, #0
80028648:	1a000001 	bne	80028654 <copyuvm+0x30>
8002864c:	e3a03000 	mov	r3, #0
80028650:	ea000047 	b	80028774 <copyuvm+0x150>
80028654:	e3a03000 	mov	r3, #0
80028658:	e50b3010 	str	r3, [fp, #-16]
8002865c:	ea000038 	b	80028744 <copyuvm+0x120>
80028660:	e51b3010 	ldr	r3, [fp, #-16]
80028664:	e3a02000 	mov	r2, #0
80028668:	e1a01003 	mov	r1, r3
8002866c:	e51b0028 	ldr	r0, [fp, #-40]	@ 0xffffffd8
80028670:	ebfffe17 	bl	80027ed4 <walkpgdir>
80028674:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
80028678:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
8002867c:	e3530000 	cmp	r3, #0
80028680:	1a000001 	bne	8002868c <copyuvm+0x68>
80028684:	e59f00f4 	ldr	r0, [pc, #244]	@ 80028780 <copyuvm+0x15c>
80028688:	ebffe51f 	bl	80021b0c <panic>
8002868c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80028690:	e5933000 	ldr	r3, [r3]
80028694:	e2033003 	and	r3, r3, #3
80028698:	e3530000 	cmp	r3, #0
8002869c:	1a000001 	bne	800286a8 <copyuvm+0x84>
800286a0:	e59f00dc 	ldr	r0, [pc, #220]	@ 80028784 <copyuvm+0x160>
800286a4:	ebffe518 	bl	80021b0c <panic>
800286a8:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
800286ac:	e5933000 	ldr	r3, [r3]
800286b0:	e3c33eff 	bic	r3, r3, #4080	@ 0xff0
800286b4:	e3c3300f 	bic	r3, r3, #15
800286b8:	e50b301c 	str	r3, [fp, #-28]	@ 0xffffffe4
800286bc:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
800286c0:	e5933000 	ldr	r3, [r3]
800286c4:	e1a03223 	lsr	r3, r3, #4
800286c8:	e2033003 	and	r3, r3, #3
800286cc:	e50b3020 	str	r3, [fp, #-32]	@ 0xffffffe0
800286d0:	ebffe3d6 	bl	80021630 <alloc_page>
800286d4:	e50b0024 	str	r0, [fp, #-36]	@ 0xffffffdc
800286d8:	e51b3024 	ldr	r3, [fp, #-36]	@ 0xffffffdc
800286dc:	e3530000 	cmp	r3, #0
800286e0:	0a00001d 	beq	8002875c <copyuvm+0x138>
800286e4:	e51b001c 	ldr	r0, [fp, #-28]	@ 0xffffffe4
800286e8:	ebfffd81 	bl	80027cf4 <p2v>
800286ec:	e1a03000 	mov	r3, r0
800286f0:	e3a02a01 	mov	r2, #4096	@ 0x1000
800286f4:	e1a01003 	mov	r1, r3
800286f8:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
800286fc:	ebffdeb1 	bl	800201c8 <memmove>
80028700:	e51b4010 	ldr	r4, [fp, #-16]
80028704:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
80028708:	ebfffd6f 	bl	80027ccc <v2p>
8002870c:	e1a02000 	mov	r2, r0
80028710:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
80028714:	e58d3000 	str	r3, [sp]
80028718:	e1a03002 	mov	r3, r2
8002871c:	e3a02a01 	mov	r2, #4096	@ 0x1000
80028720:	e1a01004 	mov	r1, r4
80028724:	e51b0014 	ldr	r0, [fp, #-20]	@ 0xffffffec
80028728:	ebfffe1f 	bl	80027fac <mappages>
8002872c:	e1a03000 	mov	r3, r0
80028730:	e3530000 	cmp	r3, #0
80028734:	ba00000a 	blt	80028764 <copyuvm+0x140>
80028738:	e51b3010 	ldr	r3, [fp, #-16]
8002873c:	e2833a01 	add	r3, r3, #4096	@ 0x1000
80028740:	e50b3010 	str	r3, [fp, #-16]
80028744:	e51b2010 	ldr	r2, [fp, #-16]
80028748:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
8002874c:	e1520003 	cmp	r2, r3
80028750:	3affffc2 	bcc	80028660 <copyuvm+0x3c>
80028754:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
80028758:	ea000005 	b	80028774 <copyuvm+0x150>
8002875c:	e1a00000 	nop			@ (mov r0, r0)
80028760:	ea000000 	b	80028768 <copyuvm+0x144>
80028764:	e1a00000 	nop			@ (mov r0, r0)
80028768:	e51b0014 	ldr	r0, [fp, #-20]	@ 0xffffffec
8002876c:	ebffff63 	bl	80028500 <freevm>
80028770:	e3a03000 	mov	r3, #0
80028774:	e1a00003 	mov	r0, r3
80028778:	e24bd008 	sub	sp, fp, #8
8002877c:	e8bd8810 	pop	{r4, fp, pc}
80028780:	800299ac 	.word	0x800299ac
80028784:	800299c8 	.word	0x800299c8

80028788 <uva2ka>:
80028788:	e92d4800 	push	{fp, lr}
8002878c:	e28db004 	add	fp, sp, #4
80028790:	e24dd010 	sub	sp, sp, #16
80028794:	e50b0010 	str	r0, [fp, #-16]
80028798:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
8002879c:	e3a02000 	mov	r2, #0
800287a0:	e51b1014 	ldr	r1, [fp, #-20]	@ 0xffffffec
800287a4:	e51b0010 	ldr	r0, [fp, #-16]
800287a8:	ebfffdc9 	bl	80027ed4 <walkpgdir>
800287ac:	e50b0008 	str	r0, [fp, #-8]
800287b0:	e51b3008 	ldr	r3, [fp, #-8]
800287b4:	e5933000 	ldr	r3, [r3]
800287b8:	e2033003 	and	r3, r3, #3
800287bc:	e3530000 	cmp	r3, #0
800287c0:	1a000001 	bne	800287cc <uva2ka+0x44>
800287c4:	e3a03000 	mov	r3, #0
800287c8:	ea00000e 	b	80028808 <uva2ka+0x80>
800287cc:	e51b3008 	ldr	r3, [fp, #-8]
800287d0:	e5933000 	ldr	r3, [r3]
800287d4:	e2033030 	and	r3, r3, #48	@ 0x30
800287d8:	e3530030 	cmp	r3, #48	@ 0x30
800287dc:	0a000001 	beq	800287e8 <uva2ka+0x60>
800287e0:	e3a03000 	mov	r3, #0
800287e4:	ea000007 	b	80028808 <uva2ka+0x80>
800287e8:	e51b3008 	ldr	r3, [fp, #-8]
800287ec:	e5933000 	ldr	r3, [r3]
800287f0:	e3c33eff 	bic	r3, r3, #4080	@ 0xff0
800287f4:	e3c3300f 	bic	r3, r3, #15
800287f8:	e1a00003 	mov	r0, r3
800287fc:	ebfffd3c 	bl	80027cf4 <p2v>
80028800:	e1a03000 	mov	r3, r0
80028804:	e1a00000 	nop			@ (mov r0, r0)
80028808:	e1a00003 	mov	r0, r3
8002880c:	e24bd004 	sub	sp, fp, #4
80028810:	e8bd8800 	pop	{fp, pc}

80028814 <copyout>:
80028814:	e92d4800 	push	{fp, lr}
80028818:	e28db004 	add	fp, sp, #4
8002881c:	e24dd020 	sub	sp, sp, #32
80028820:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
80028824:	e50b101c 	str	r1, [fp, #-28]	@ 0xffffffe4
80028828:	e50b2020 	str	r2, [fp, #-32]	@ 0xffffffe0
8002882c:	e50b3024 	str	r3, [fp, #-36]	@ 0xffffffdc
80028830:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
80028834:	e50b3008 	str	r3, [fp, #-8]
80028838:	ea00002c 	b	800288f0 <copyout+0xdc>
8002883c:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
80028840:	e3c33eff 	bic	r3, r3, #4080	@ 0xff0
80028844:	e3c3300f 	bic	r3, r3, #15
80028848:	e50b3010 	str	r3, [fp, #-16]
8002884c:	e51b3010 	ldr	r3, [fp, #-16]
80028850:	e1a01003 	mov	r1, r3
80028854:	e51b0018 	ldr	r0, [fp, #-24]	@ 0xffffffe8
80028858:	ebffffca 	bl	80028788 <uva2ka>
8002885c:	e50b0014 	str	r0, [fp, #-20]	@ 0xffffffec
80028860:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
80028864:	e3530000 	cmp	r3, #0
80028868:	1a000001 	bne	80028874 <copyout+0x60>
8002886c:	e3e03000 	mvn	r3, #0
80028870:	ea000022 	b	80028900 <copyout+0xec>
80028874:	e51b2010 	ldr	r2, [fp, #-16]
80028878:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
8002887c:	e0423003 	sub	r3, r2, r3
80028880:	e2833a01 	add	r3, r3, #4096	@ 0x1000
80028884:	e50b300c 	str	r3, [fp, #-12]
80028888:	e51b200c 	ldr	r2, [fp, #-12]
8002888c:	e51b3024 	ldr	r3, [fp, #-36]	@ 0xffffffdc
80028890:	e1520003 	cmp	r2, r3
80028894:	9a000001 	bls	800288a0 <copyout+0x8c>
80028898:	e51b3024 	ldr	r3, [fp, #-36]	@ 0xffffffdc
8002889c:	e50b300c 	str	r3, [fp, #-12]
800288a0:	e51b201c 	ldr	r2, [fp, #-28]	@ 0xffffffe4
800288a4:	e51b3010 	ldr	r3, [fp, #-16]
800288a8:	e0423003 	sub	r3, r2, r3
800288ac:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
800288b0:	e0823003 	add	r3, r2, r3
800288b4:	e51b200c 	ldr	r2, [fp, #-12]
800288b8:	e51b1008 	ldr	r1, [fp, #-8]
800288bc:	e1a00003 	mov	r0, r3
800288c0:	ebffde40 	bl	800201c8 <memmove>
800288c4:	e51b2024 	ldr	r2, [fp, #-36]	@ 0xffffffdc
800288c8:	e51b300c 	ldr	r3, [fp, #-12]
800288cc:	e0423003 	sub	r3, r2, r3
800288d0:	e50b3024 	str	r3, [fp, #-36]	@ 0xffffffdc
800288d4:	e51b2008 	ldr	r2, [fp, #-8]
800288d8:	e51b300c 	ldr	r3, [fp, #-12]
800288dc:	e0823003 	add	r3, r2, r3
800288e0:	e50b3008 	str	r3, [fp, #-8]
800288e4:	e51b3010 	ldr	r3, [fp, #-16]
800288e8:	e2833a01 	add	r3, r3, #4096	@ 0x1000
800288ec:	e50b301c 	str	r3, [fp, #-28]	@ 0xffffffe4
800288f0:	e51b3024 	ldr	r3, [fp, #-36]	@ 0xffffffdc
800288f4:	e3530000 	cmp	r3, #0
800288f8:	1affffcf 	bne	8002883c <copyout+0x28>
800288fc:	e3a03000 	mov	r3, #0
80028900:	e1a00003 	mov	r0, r3
80028904:	e24bd004 	sub	sp, fp, #4
80028908:	e8bd8800 	pop	{fp, pc}

8002890c <paging_init>:
8002890c:	e92d4800 	push	{fp, lr}
80028910:	e28db004 	add	fp, sp, #4
80028914:	e24dd010 	sub	sp, sp, #16
80028918:	e50b0008 	str	r0, [fp, #-8]
8002891c:	e50b100c 	str	r1, [fp, #-12]
80028920:	e59f0034 	ldr	r0, [pc, #52]	@ 8002895c <paging_init+0x50>
80028924:	e51b3008 	ldr	r3, [fp, #-8]
80028928:	e2833102 	add	r3, r3, #-2147483648	@ 0x80000000
8002892c:	e1a01003 	mov	r1, r3
80028930:	e51b200c 	ldr	r2, [fp, #-12]
80028934:	e51b3008 	ldr	r3, [fp, #-8]
80028938:	e0422003 	sub	r2, r2, r3
8002893c:	e3a03003 	mov	r3, #3
80028940:	e58d3000 	str	r3, [sp]
80028944:	e51b3008 	ldr	r3, [fp, #-8]
80028948:	ebfffd97 	bl	80027fac <mappages>
8002894c:	ebfffdd2 	bl	8002809c <flush_tlb>
80028950:	e1a00000 	nop			@ (mov r0, r0)
80028954:	e24bd004 	sub	sp, fp, #4
80028958:	e8bd8800 	pop	{fp, pc}
8002895c:	80014000 	.word	0x80014000

80028960 <default_isr>:
80028960:	e92d4800 	push	{fp, lr}
80028964:	e28db004 	add	fp, sp, #4
80028968:	e24dd008 	sub	sp, sp, #8
8002896c:	e50b0008 	str	r0, [fp, #-8]
80028970:	e50b100c 	str	r1, [fp, #-12]
80028974:	e51b100c 	ldr	r1, [fp, #-12]
80028978:	e59f000c 	ldr	r0, [pc, #12]	@ 8002898c <default_isr+0x2c>
8002897c:	ebffe3c5 	bl	80021898 <cprintf>
80028980:	e1a00000 	nop			@ (mov r0, r0)
80028984:	e24bd004 	sub	sp, fp, #4
80028988:	e8bd8800 	pop	{fp, pc}
8002898c:	800299e4 	.word	0x800299e4

80028990 <pic_init>:
80028990:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
80028994:	e28db000 	add	fp, sp, #0
80028998:	e24dd014 	sub	sp, sp, #20
8002899c:	e50b0010 	str	r0, [fp, #-16]
800289a0:	e59f2060 	ldr	r2, [pc, #96]	@ 80028a08 <pic_init+0x78>
800289a4:	e51b3010 	ldr	r3, [fp, #-16]
800289a8:	e5823000 	str	r3, [r2]
800289ac:	e59f3054 	ldr	r3, [pc, #84]	@ 80028a08 <pic_init+0x78>
800289b0:	e5933000 	ldr	r3, [r3]
800289b4:	e2833014 	add	r3, r3, #20
800289b8:	e3e02000 	mvn	r2, #0
800289bc:	e5832000 	str	r2, [r3]
800289c0:	e3a03000 	mov	r3, #0
800289c4:	e50b3008 	str	r3, [fp, #-8]
800289c8:	ea000006 	b	800289e8 <pic_init+0x58>
800289cc:	e59f2038 	ldr	r2, [pc, #56]	@ 80028a0c <pic_init+0x7c>
800289d0:	e51b3008 	ldr	r3, [fp, #-8]
800289d4:	e59f1034 	ldr	r1, [pc, #52]	@ 80028a10 <pic_init+0x80>
800289d8:	e7821103 	str	r1, [r2, r3, lsl #2]
800289dc:	e51b3008 	ldr	r3, [fp, #-8]
800289e0:	e2833001 	add	r3, r3, #1
800289e4:	e50b3008 	str	r3, [fp, #-8]
800289e8:	e51b3008 	ldr	r3, [fp, #-8]
800289ec:	e353001f 	cmp	r3, #31
800289f0:	dafffff5 	ble	800289cc <pic_init+0x3c>
800289f4:	e1a00000 	nop			@ (mov r0, r0)
800289f8:	e1a00000 	nop			@ (mov r0, r0)
800289fc:	e28bd000 	add	sp, fp, #0
80028a00:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
80028a04:	e12fff1e 	bx	lr
80028a08:	800af99c 	.word	0x800af99c
80028a0c:	800af9a0 	.word	0x800af9a0
80028a10:	80028960 	.word	0x80028960

80028a14 <pic_enable>:
80028a14:	e92d4800 	push	{fp, lr}
80028a18:	e28db004 	add	fp, sp, #4
80028a1c:	e24dd008 	sub	sp, sp, #8
80028a20:	e50b0008 	str	r0, [fp, #-8]
80028a24:	e50b100c 	str	r1, [fp, #-12]
80028a28:	e51b3008 	ldr	r3, [fp, #-8]
80028a2c:	e3530000 	cmp	r3, #0
80028a30:	ba000002 	blt	80028a40 <pic_enable+0x2c>
80028a34:	e51b3008 	ldr	r3, [fp, #-8]
80028a38:	e353001f 	cmp	r3, #31
80028a3c:	da000001 	ble	80028a48 <pic_enable+0x34>
80028a40:	e59f0038 	ldr	r0, [pc, #56]	@ 80028a80 <pic_enable+0x6c>
80028a44:	ebffe430 	bl	80021b0c <panic>
80028a48:	e59f1034 	ldr	r1, [pc, #52]	@ 80028a84 <pic_enable+0x70>
80028a4c:	e51b3008 	ldr	r3, [fp, #-8]
80028a50:	e51b200c 	ldr	r2, [fp, #-12]
80028a54:	e7812103 	str	r2, [r1, r3, lsl #2]
80028a58:	e3a02001 	mov	r2, #1
80028a5c:	e51b3008 	ldr	r3, [fp, #-8]
80028a60:	e1a02312 	lsl	r2, r2, r3
80028a64:	e59f301c 	ldr	r3, [pc, #28]	@ 80028a88 <pic_enable+0x74>
80028a68:	e5933000 	ldr	r3, [r3]
80028a6c:	e2833010 	add	r3, r3, #16
80028a70:	e5832000 	str	r2, [r3]
80028a74:	e1a00000 	nop			@ (mov r0, r0)
80028a78:	e24bd004 	sub	sp, fp, #4
80028a7c:	e8bd8800 	pop	{fp, pc}
80028a80:	80029a00 	.word	0x80029a00
80028a84:	800af9a0 	.word	0x800af9a0
80028a88:	800af99c 	.word	0x800af99c

80028a8c <pic_disable>:
80028a8c:	e92d4800 	push	{fp, lr}
80028a90:	e28db004 	add	fp, sp, #4
80028a94:	e24dd008 	sub	sp, sp, #8
80028a98:	e50b0008 	str	r0, [fp, #-8]
80028a9c:	e51b3008 	ldr	r3, [fp, #-8]
80028aa0:	e3530000 	cmp	r3, #0
80028aa4:	ba000002 	blt	80028ab4 <pic_disable+0x28>
80028aa8:	e51b3008 	ldr	r3, [fp, #-8]
80028aac:	e353001f 	cmp	r3, #31
80028ab0:	da000001 	ble	80028abc <pic_disable+0x30>
80028ab4:	e59f0038 	ldr	r0, [pc, #56]	@ 80028af4 <pic_disable+0x68>
80028ab8:	ebffe413 	bl	80021b0c <panic>
80028abc:	e3a02001 	mov	r2, #1
80028ac0:	e51b3008 	ldr	r3, [fp, #-8]
80028ac4:	e1a02312 	lsl	r2, r2, r3
80028ac8:	e59f3028 	ldr	r3, [pc, #40]	@ 80028af8 <pic_disable+0x6c>
80028acc:	e5933000 	ldr	r3, [r3]
80028ad0:	e2833014 	add	r3, r3, #20
80028ad4:	e5832000 	str	r2, [r3]
80028ad8:	e59f201c 	ldr	r2, [pc, #28]	@ 80028afc <pic_disable+0x70>
80028adc:	e51b3008 	ldr	r3, [fp, #-8]
80028ae0:	e59f1018 	ldr	r1, [pc, #24]	@ 80028b00 <pic_disable+0x74>
80028ae4:	e7821103 	str	r1, [r2, r3, lsl #2]
80028ae8:	e1a00000 	nop			@ (mov r0, r0)
80028aec:	e24bd004 	sub	sp, fp, #4
80028af0:	e8bd8800 	pop	{fp, pc}
80028af4:	80029a00 	.word	0x80029a00
80028af8:	800af99c 	.word	0x800af99c
80028afc:	800af9a0 	.word	0x800af9a0
80028b00:	80028960 	.word	0x80028960

80028b04 <pic_dispatch>:
80028b04:	e92d4800 	push	{fp, lr}
80028b08:	e28db004 	add	fp, sp, #4
80028b0c:	e24dd010 	sub	sp, sp, #16
80028b10:	e50b0010 	str	r0, [fp, #-16]
80028b14:	e59f3080 	ldr	r3, [pc, #128]	@ 80028b9c <pic_dispatch+0x98>
80028b18:	e5933000 	ldr	r3, [r3]
80028b1c:	e5933000 	ldr	r3, [r3]
80028b20:	e50b300c 	str	r3, [fp, #-12]
80028b24:	e3a03000 	mov	r3, #0
80028b28:	e50b3008 	str	r3, [fp, #-8]
80028b2c:	ea000010 	b	80028b74 <pic_dispatch+0x70>
80028b30:	e3a02001 	mov	r2, #1
80028b34:	e51b3008 	ldr	r3, [fp, #-8]
80028b38:	e1a03312 	lsl	r3, r2, r3
80028b3c:	e1a02003 	mov	r2, r3
80028b40:	e51b300c 	ldr	r3, [fp, #-12]
80028b44:	e0033002 	and	r3, r3, r2
80028b48:	e3530000 	cmp	r3, #0
80028b4c:	0a000005 	beq	80028b68 <pic_dispatch+0x64>
80028b50:	e59f2048 	ldr	r2, [pc, #72]	@ 80028ba0 <pic_dispatch+0x9c>
80028b54:	e51b3008 	ldr	r3, [fp, #-8]
80028b58:	e7923103 	ldr	r3, [r2, r3, lsl #2]
80028b5c:	e51b1008 	ldr	r1, [fp, #-8]
80028b60:	e51b0010 	ldr	r0, [fp, #-16]
80028b64:	e12fff33 	blx	r3
80028b68:	e51b3008 	ldr	r3, [fp, #-8]
80028b6c:	e2833001 	add	r3, r3, #1
80028b70:	e50b3008 	str	r3, [fp, #-8]
80028b74:	e51b3008 	ldr	r3, [fp, #-8]
80028b78:	e353001f 	cmp	r3, #31
80028b7c:	daffffeb 	ble	80028b30 <pic_dispatch+0x2c>
80028b80:	e59f3014 	ldr	r3, [pc, #20]	@ 80028b9c <pic_dispatch+0x98>
80028b84:	e5933000 	ldr	r3, [r3]
80028b88:	e5933000 	ldr	r3, [r3]
80028b8c:	e50b300c 	str	r3, [fp, #-12]
80028b90:	e1a00000 	nop			@ (mov r0, r0)
80028b94:	e24bd004 	sub	sp, fp, #4
80028b98:	e8bd8800 	pop	{fp, pc}
80028b9c:	800af99c 	.word	0x800af99c
80028ba0:	800af9a0 	.word	0x800af9a0

80028ba4 <ack_timer>:
80028ba4:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
80028ba8:	e28db000 	add	fp, sp, #0
80028bac:	e24dd00c 	sub	sp, sp, #12
80028bb0:	e59f3020 	ldr	r3, [pc, #32]	@ 80028bd8 <ack_timer+0x34>
80028bb4:	e50b3008 	str	r3, [fp, #-8]
80028bb8:	e51b3008 	ldr	r3, [fp, #-8]
80028bbc:	e283300c 	add	r3, r3, #12
80028bc0:	e3a02001 	mov	r2, #1
80028bc4:	e5832000 	str	r2, [r3]
80028bc8:	e1a00000 	nop			@ (mov r0, r0)
80028bcc:	e28bd000 	add	sp, fp, #0
80028bd0:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
80028bd4:	e12fff1e 	bx	lr
80028bd8:	901e2000 	.word	0x901e2000

80028bdc <timer_init>:
80028bdc:	e92d4800 	push	{fp, lr}
80028be0:	e28db004 	add	fp, sp, #4
80028be4:	e24dd010 	sub	sp, sp, #16
80028be8:	e50b0010 	str	r0, [fp, #-16]
80028bec:	e59f3050 	ldr	r3, [pc, #80]	@ 80028c44 <timer_init+0x68>
80028bf0:	e50b3008 	str	r3, [fp, #-8]
80028bf4:	e59f104c 	ldr	r1, [pc, #76]	@ 80028c48 <timer_init+0x6c>
80028bf8:	e59f004c 	ldr	r0, [pc, #76]	@ 80028c4c <timer_init+0x70>
80028bfc:	ebfff4b7 	bl	80025ee0 <initlock>
80028c00:	e51b1010 	ldr	r1, [fp, #-16]
80028c04:	e59f0044 	ldr	r0, [pc, #68]	@ 80028c50 <timer_init+0x74>
80028c08:	eb000109 	bl	80029034 <__divsi3>
80028c0c:	e1a03000 	mov	r3, r0
80028c10:	e1a02003 	mov	r2, r3
80028c14:	e51b3008 	ldr	r3, [fp, #-8]
80028c18:	e5832000 	str	r2, [r3]
80028c1c:	e51b3008 	ldr	r3, [fp, #-8]
80028c20:	e2833008 	add	r3, r3, #8
80028c24:	e3a020e2 	mov	r2, #226	@ 0xe2
80028c28:	e5832000 	str	r2, [r3]
80028c2c:	e59f1020 	ldr	r1, [pc, #32]	@ 80028c54 <timer_init+0x78>
80028c30:	e3a00004 	mov	r0, #4
80028c34:	ebffff76 	bl	80028a14 <pic_enable>
80028c38:	e1a00000 	nop			@ (mov r0, r0)
80028c3c:	e24bd004 	sub	sp, fp, #4
80028c40:	e8bd8800 	pop	{fp, pc}
80028c44:	901e2000 	.word	0x901e2000
80028c48:	80029a1c 	.word	0x80029a1c
80028c4c:	800afa20 	.word	0x800afa20
80028c50:	000f4240 	.word	0x000f4240
80028c54:	80028c58 	.word	0x80028c58

80028c58 <isr_timer>:
80028c58:	e92d4800 	push	{fp, lr}
80028c5c:	e28db004 	add	fp, sp, #4
80028c60:	e24dd008 	sub	sp, sp, #8
80028c64:	e50b0008 	str	r0, [fp, #-8]
80028c68:	e50b100c 	str	r1, [fp, #-12]
80028c6c:	e59f0034 	ldr	r0, [pc, #52]	@ 80028ca8 <isr_timer+0x50>
80028c70:	ebfff4ac 	bl	80025f28 <acquire>
80028c74:	e59f3030 	ldr	r3, [pc, #48]	@ 80028cac <isr_timer+0x54>
80028c78:	e5933000 	ldr	r3, [r3]
80028c7c:	e2833001 	add	r3, r3, #1
80028c80:	e59f2024 	ldr	r2, [pc, #36]	@ 80028cac <isr_timer+0x54>
80028c84:	e5823000 	str	r3, [r2]
80028c88:	e59f001c 	ldr	r0, [pc, #28]	@ 80028cac <isr_timer+0x54>
80028c8c:	ebfff3ce 	bl	80025bcc <wakeup>
80028c90:	e59f0010 	ldr	r0, [pc, #16]	@ 80028ca8 <isr_timer+0x50>
80028c94:	ebfff4ae 	bl	80025f54 <release>
80028c98:	ebffffc1 	bl	80028ba4 <ack_timer>
80028c9c:	e1a00000 	nop			@ (mov r0, r0)
80028ca0:	e24bd004 	sub	sp, fp, #4
80028ca4:	e8bd8800 	pop	{fp, pc}
80028ca8:	800afa20 	.word	0x800afa20
80028cac:	800afa54 	.word	0x800afa54

80028cb0 <micro_delay>:
80028cb0:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
80028cb4:	e28db000 	add	fp, sp, #0
80028cb8:	e24dd014 	sub	sp, sp, #20
80028cbc:	e50b0010 	str	r0, [fp, #-16]
80028cc0:	e59f3054 	ldr	r3, [pc, #84]	@ 80028d1c <micro_delay+0x6c>
80028cc4:	e50b3008 	str	r3, [fp, #-8]
80028cc8:	e51b3008 	ldr	r3, [fp, #-8]
80028ccc:	e2833008 	add	r3, r3, #8
80028cd0:	e3a02082 	mov	r2, #130	@ 0x82
80028cd4:	e5832000 	str	r2, [r3]
80028cd8:	e51b2010 	ldr	r2, [fp, #-16]
80028cdc:	e51b3008 	ldr	r3, [fp, #-8]
80028ce0:	e5832000 	str	r2, [r3]
80028ce4:	e1a00000 	nop			@ (mov r0, r0)
80028ce8:	e51b3008 	ldr	r3, [fp, #-8]
80028cec:	e2833004 	add	r3, r3, #4
80028cf0:	e5933000 	ldr	r3, [r3]
80028cf4:	e3530000 	cmp	r3, #0
80028cf8:	cafffffa 	bgt	80028ce8 <micro_delay+0x38>
80028cfc:	e51b3008 	ldr	r3, [fp, #-8]
80028d00:	e2833008 	add	r3, r3, #8
80028d04:	e3a02000 	mov	r2, #0
80028d08:	e5832000 	str	r2, [r3]
80028d0c:	e1a00000 	nop			@ (mov r0, r0)
80028d10:	e28bd000 	add	sp, fp, #0
80028d14:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
80028d18:	e12fff1e 	bx	lr
80028d1c:	901e2020 	.word	0x901e2020

80028d20 <uart_init>:
80028d20:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
80028d24:	e28db000 	add	fp, sp, #0
80028d28:	e24dd014 	sub	sp, sp, #20
80028d2c:	e50b0010 	str	r0, [fp, #-16]
80028d30:	e59f20a4 	ldr	r2, [pc, #164]	@ 80028ddc <uart_init+0xbc>
80028d34:	e51b3010 	ldr	r3, [fp, #-16]
80028d38:	e5823000 	str	r3, [r2]
80028d3c:	e59f3098 	ldr	r3, [pc, #152]	@ 80028ddc <uart_init+0xbc>
80028d40:	e5933000 	ldr	r3, [r3]
80028d44:	e2833024 	add	r3, r3, #36	@ 0x24
80028d48:	e3a0204e 	mov	r2, #78	@ 0x4e
80028d4c:	e5832000 	str	r2, [r3]
80028d50:	e3a03c96 	mov	r3, #38400	@ 0x9600
80028d54:	e50b3008 	str	r3, [fp, #-8]
80028d58:	e51b3008 	ldr	r3, [fp, #-8]
80028d5c:	e2833e96 	add	r3, r3, #2400	@ 0x960
80028d60:	e1a02103 	lsl	r2, r3, #2
80028d64:	e59f3070 	ldr	r3, [pc, #112]	@ 80028ddc <uart_init+0xbc>
80028d68:	e5933000 	ldr	r3, [r3]
80028d6c:	e2833028 	add	r3, r3, #40	@ 0x28
80028d70:	e59f1068 	ldr	r1, [pc, #104]	@ 80028de0 <uart_init+0xc0>
80028d74:	e0821291 	umull	r1, r2, r1, r2
80028d78:	e1a025a2 	lsr	r2, r2, #11
80028d7c:	e5832000 	str	r2, [r3]
80028d80:	e59f3054 	ldr	r3, [pc, #84]	@ 80028ddc <uart_init+0xbc>
80028d84:	e5933000 	ldr	r3, [r3]
80028d88:	e2833030 	add	r3, r3, #48	@ 0x30
80028d8c:	e5933000 	ldr	r3, [r3]
80028d90:	e59f2044 	ldr	r2, [pc, #68]	@ 80028ddc <uart_init+0xbc>
80028d94:	e5922000 	ldr	r2, [r2]
80028d98:	e2822030 	add	r2, r2, #48	@ 0x30
80028d9c:	e3833c03 	orr	r3, r3, #768	@ 0x300
80028da0:	e3833001 	orr	r3, r3, #1
80028da4:	e5823000 	str	r3, [r2]
80028da8:	e59f302c 	ldr	r3, [pc, #44]	@ 80028ddc <uart_init+0xbc>
80028dac:	e5933000 	ldr	r3, [r3]
80028db0:	e283302c 	add	r3, r3, #44	@ 0x2c
80028db4:	e5932000 	ldr	r2, [r3]
80028db8:	e59f301c 	ldr	r3, [pc, #28]	@ 80028ddc <uart_init+0xbc>
80028dbc:	e5933000 	ldr	r3, [r3]
80028dc0:	e283302c 	add	r3, r3, #44	@ 0x2c
80028dc4:	e3822010 	orr	r2, r2, #16
80028dc8:	e5832000 	str	r2, [r3]
80028dcc:	e1a00000 	nop			@ (mov r0, r0)
80028dd0:	e28bd000 	add	sp, fp, #0
80028dd4:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
80028dd8:	e12fff1e 	bx	lr
80028ddc:	800afa58 	.word	0x800afa58
80028de0:	1b4e81b5 	.word	0x1b4e81b5

80028de4 <uart_enable_rx>:
80028de4:	e92d4800 	push	{fp, lr}
80028de8:	e28db004 	add	fp, sp, #4
80028dec:	e59f3020 	ldr	r3, [pc, #32]	@ 80028e14 <uart_enable_rx+0x30>
80028df0:	e5933000 	ldr	r3, [r3]
80028df4:	e2833038 	add	r3, r3, #56	@ 0x38
80028df8:	e3a02010 	mov	r2, #16
80028dfc:	e5832000 	str	r2, [r3]
80028e00:	e59f1010 	ldr	r1, [pc, #16]	@ 80028e18 <uart_enable_rx+0x34>
80028e04:	e3a0000c 	mov	r0, #12
80028e08:	ebffff01 	bl	80028a14 <pic_enable>
80028e0c:	e1a00000 	nop			@ (mov r0, r0)
80028e10:	e8bd8800 	pop	{fp, pc}
80028e14:	800afa58 	.word	0x800afa58
80028e18:	80028ec0 	.word	0x80028ec0

80028e1c <uartputc>:
80028e1c:	e92d4800 	push	{fp, lr}
80028e20:	e28db004 	add	fp, sp, #4
80028e24:	e24dd008 	sub	sp, sp, #8
80028e28:	e50b0008 	str	r0, [fp, #-8]
80028e2c:	ea000001 	b	80028e38 <uartputc+0x1c>
80028e30:	e3a0000a 	mov	r0, #10
80028e34:	ebffff9d 	bl	80028cb0 <micro_delay>
80028e38:	e59f3030 	ldr	r3, [pc, #48]	@ 80028e70 <uartputc+0x54>
80028e3c:	e5933000 	ldr	r3, [r3]
80028e40:	e2833018 	add	r3, r3, #24
80028e44:	e5933000 	ldr	r3, [r3]
80028e48:	e2033020 	and	r3, r3, #32
80028e4c:	e3530000 	cmp	r3, #0
80028e50:	1afffff6 	bne	80028e30 <uartputc+0x14>
80028e54:	e59f3014 	ldr	r3, [pc, #20]	@ 80028e70 <uartputc+0x54>
80028e58:	e5933000 	ldr	r3, [r3]
80028e5c:	e51b2008 	ldr	r2, [fp, #-8]
80028e60:	e5832000 	str	r2, [r3]
80028e64:	e1a00000 	nop			@ (mov r0, r0)
80028e68:	e24bd004 	sub	sp, fp, #4
80028e6c:	e8bd8800 	pop	{fp, pc}
80028e70:	800afa58 	.word	0x800afa58

80028e74 <uartgetc>:
80028e74:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
80028e78:	e28db000 	add	fp, sp, #0
80028e7c:	e59f3038 	ldr	r3, [pc, #56]	@ 80028ebc <uartgetc+0x48>
80028e80:	e5933000 	ldr	r3, [r3]
80028e84:	e2833018 	add	r3, r3, #24
80028e88:	e5933000 	ldr	r3, [r3]
80028e8c:	e2033010 	and	r3, r3, #16
80028e90:	e3530000 	cmp	r3, #0
80028e94:	0a000001 	beq	80028ea0 <uartgetc+0x2c>
80028e98:	e3e03000 	mvn	r3, #0
80028e9c:	ea000002 	b	80028eac <uartgetc+0x38>
80028ea0:	e59f3014 	ldr	r3, [pc, #20]	@ 80028ebc <uartgetc+0x48>
80028ea4:	e5933000 	ldr	r3, [r3]
80028ea8:	e5933000 	ldr	r3, [r3]
80028eac:	e1a00003 	mov	r0, r3
80028eb0:	e28bd000 	add	sp, fp, #0
80028eb4:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
80028eb8:	e12fff1e 	bx	lr
80028ebc:	800afa58 	.word	0x800afa58

80028ec0 <isr_uart>:
80028ec0:	e92d4800 	push	{fp, lr}
80028ec4:	e28db004 	add	fp, sp, #4
80028ec8:	e24dd008 	sub	sp, sp, #8
80028ecc:	e50b0008 	str	r0, [fp, #-8]
80028ed0:	e50b100c 	str	r1, [fp, #-12]
80028ed4:	e59f303c 	ldr	r3, [pc, #60]	@ 80028f18 <isr_uart+0x58>
80028ed8:	e5933000 	ldr	r3, [r3]
80028edc:	e2833040 	add	r3, r3, #64	@ 0x40
80028ee0:	e5933000 	ldr	r3, [r3]
80028ee4:	e2033010 	and	r3, r3, #16
80028ee8:	e3530000 	cmp	r3, #0
80028eec:	0a000001 	beq	80028ef8 <isr_uart+0x38>
80028ef0:	e59f0024 	ldr	r0, [pc, #36]	@ 80028f1c <isr_uart+0x5c>
80028ef4:	ebffe380 	bl	80021cfc <consoleintr>
80028ef8:	e59f3018 	ldr	r3, [pc, #24]	@ 80028f18 <isr_uart+0x58>
80028efc:	e5933000 	ldr	r3, [r3]
80028f00:	e2833044 	add	r3, r3, #68	@ 0x44
80028f04:	e3a02030 	mov	r2, #48	@ 0x30
80028f08:	e5832000 	str	r2, [r3]
80028f0c:	e1a00000 	nop			@ (mov r0, r0)
80028f10:	e24bd004 	sub	sp, fp, #4
80028f14:	e8bd8800 	pop	{fp, pc}
80028f18:	800afa58 	.word	0x800afa58
80028f1c:	80028e74 	.word	0x80028e74

80028f20 <__udivsi3>:
80028f20:	e2512001 	subs	r2, r1, #1
80028f24:	012fff1e 	bxeq	lr
80028f28:	3a000036 	bcc	80029008 <__udivsi3+0xe8>
80028f2c:	e1500001 	cmp	r0, r1
80028f30:	9a000022 	bls	80028fc0 <__udivsi3+0xa0>
80028f34:	e1110002 	tst	r1, r2
80028f38:	0a000023 	beq	80028fcc <__udivsi3+0xac>
80028f3c:	e311020e 	tst	r1, #-536870912	@ 0xe0000000
80028f40:	01a01181 	lsleq	r1, r1, #3
80028f44:	03a03008 	moveq	r3, #8
80028f48:	13a03001 	movne	r3, #1
80028f4c:	e3510201 	cmp	r1, #268435456	@ 0x10000000
80028f50:	31510000 	cmpcc	r1, r0
80028f54:	31a01201 	lslcc	r1, r1, #4
80028f58:	31a03203 	lslcc	r3, r3, #4
80028f5c:	3afffffa 	bcc	80028f4c <__udivsi3+0x2c>
80028f60:	e3510102 	cmp	r1, #-2147483648	@ 0x80000000
80028f64:	31510000 	cmpcc	r1, r0
80028f68:	31a01081 	lslcc	r1, r1, #1
80028f6c:	31a03083 	lslcc	r3, r3, #1
80028f70:	3afffffa 	bcc	80028f60 <__udivsi3+0x40>
80028f74:	e3a02000 	mov	r2, #0
80028f78:	e1500001 	cmp	r0, r1
80028f7c:	20400001 	subcs	r0, r0, r1
80028f80:	21822003 	orrcs	r2, r2, r3
80028f84:	e15000a1 	cmp	r0, r1, lsr #1
80028f88:	204000a1 	subcs	r0, r0, r1, lsr #1
80028f8c:	218220a3 	orrcs	r2, r2, r3, lsr #1
80028f90:	e1500121 	cmp	r0, r1, lsr #2
80028f94:	20400121 	subcs	r0, r0, r1, lsr #2
80028f98:	21822123 	orrcs	r2, r2, r3, lsr #2
80028f9c:	e15001a1 	cmp	r0, r1, lsr #3
80028fa0:	204001a1 	subcs	r0, r0, r1, lsr #3
80028fa4:	218221a3 	orrcs	r2, r2, r3, lsr #3
80028fa8:	e3500000 	cmp	r0, #0
80028fac:	11b03223 	lsrsne	r3, r3, #4
80028fb0:	11a01221 	lsrne	r1, r1, #4
80028fb4:	1affffef 	bne	80028f78 <__udivsi3+0x58>
80028fb8:	e1a00002 	mov	r0, r2
80028fbc:	e12fff1e 	bx	lr
80028fc0:	03a00001 	moveq	r0, #1
80028fc4:	13a00000 	movne	r0, #0
80028fc8:	e12fff1e 	bx	lr
80028fcc:	e3510801 	cmp	r1, #65536	@ 0x10000
80028fd0:	21a01821 	lsrcs	r1, r1, #16
80028fd4:	23a02010 	movcs	r2, #16
80028fd8:	33a02000 	movcc	r2, #0
80028fdc:	e3510c01 	cmp	r1, #256	@ 0x100
80028fe0:	21a01421 	lsrcs	r1, r1, #8
80028fe4:	22822008 	addcs	r2, r2, #8
80028fe8:	e3510010 	cmp	r1, #16
80028fec:	21a01221 	lsrcs	r1, r1, #4
80028ff0:	22822004 	addcs	r2, r2, #4
80028ff4:	e3510004 	cmp	r1, #4
80028ff8:	82822003 	addhi	r2, r2, #3
80028ffc:	908220a1 	addls	r2, r2, r1, lsr #1
80029000:	e1a00230 	lsr	r0, r0, r2
80029004:	e12fff1e 	bx	lr
80029008:	e3500000 	cmp	r0, #0
8002900c:	13e00000 	mvnne	r0, #0
80029010:	ea000059 	b	8002917c <__aeabi_idiv0>

80029014 <__aeabi_uidivmod>:
80029014:	e3510000 	cmp	r1, #0
80029018:	0afffffa 	beq	80029008 <__udivsi3+0xe8>
8002901c:	e92d4003 	push	{r0, r1, lr}
80029020:	ebffffbe 	bl	80028f20 <__udivsi3>
80029024:	e8bd4006 	pop	{r1, r2, lr}
80029028:	e0030092 	mul	r3, r2, r0
8002902c:	e0411003 	sub	r1, r1, r3
80029030:	e12fff1e 	bx	lr

80029034 <__divsi3>:
80029034:	e3510000 	cmp	r1, #0
80029038:	0a000043 	beq	8002914c <.divsi3_skip_div0_test+0x110>

8002903c <.divsi3_skip_div0_test>:
8002903c:	e020c001 	eor	ip, r0, r1
80029040:	42611000 	rsbmi	r1, r1, #0
80029044:	e2512001 	subs	r2, r1, #1
80029048:	0a000027 	beq	800290ec <.divsi3_skip_div0_test+0xb0>
8002904c:	e1b03000 	movs	r3, r0
80029050:	42603000 	rsbmi	r3, r0, #0
80029054:	e1530001 	cmp	r3, r1
80029058:	9a000026 	bls	800290f8 <.divsi3_skip_div0_test+0xbc>
8002905c:	e1110002 	tst	r1, r2
80029060:	0a000028 	beq	80029108 <.divsi3_skip_div0_test+0xcc>
80029064:	e311020e 	tst	r1, #-536870912	@ 0xe0000000
80029068:	01a01181 	lsleq	r1, r1, #3
8002906c:	03a02008 	moveq	r2, #8
80029070:	13a02001 	movne	r2, #1
80029074:	e3510201 	cmp	r1, #268435456	@ 0x10000000
80029078:	31510003 	cmpcc	r1, r3
8002907c:	31a01201 	lslcc	r1, r1, #4
80029080:	31a02202 	lslcc	r2, r2, #4
80029084:	3afffffa 	bcc	80029074 <.divsi3_skip_div0_test+0x38>
80029088:	e3510102 	cmp	r1, #-2147483648	@ 0x80000000
8002908c:	31510003 	cmpcc	r1, r3
80029090:	31a01081 	lslcc	r1, r1, #1
80029094:	31a02082 	lslcc	r2, r2, #1
80029098:	3afffffa 	bcc	80029088 <.divsi3_skip_div0_test+0x4c>
8002909c:	e3a00000 	mov	r0, #0
800290a0:	e1530001 	cmp	r3, r1
800290a4:	20433001 	subcs	r3, r3, r1
800290a8:	21800002 	orrcs	r0, r0, r2
800290ac:	e15300a1 	cmp	r3, r1, lsr #1
800290b0:	204330a1 	subcs	r3, r3, r1, lsr #1
800290b4:	218000a2 	orrcs	r0, r0, r2, lsr #1
800290b8:	e1530121 	cmp	r3, r1, lsr #2
800290bc:	20433121 	subcs	r3, r3, r1, lsr #2
800290c0:	21800122 	orrcs	r0, r0, r2, lsr #2
800290c4:	e15301a1 	cmp	r3, r1, lsr #3
800290c8:	204331a1 	subcs	r3, r3, r1, lsr #3
800290cc:	218001a2 	orrcs	r0, r0, r2, lsr #3
800290d0:	e3530000 	cmp	r3, #0
800290d4:	11b02222 	lsrsne	r2, r2, #4
800290d8:	11a01221 	lsrne	r1, r1, #4
800290dc:	1affffef 	bne	800290a0 <.divsi3_skip_div0_test+0x64>
800290e0:	e35c0000 	cmp	ip, #0
800290e4:	42600000 	rsbmi	r0, r0, #0
800290e8:	e12fff1e 	bx	lr
800290ec:	e13c0000 	teq	ip, r0
800290f0:	42600000 	rsbmi	r0, r0, #0
800290f4:	e12fff1e 	bx	lr
800290f8:	33a00000 	movcc	r0, #0
800290fc:	01a00fcc 	asreq	r0, ip, #31
80029100:	03800001 	orreq	r0, r0, #1
80029104:	e12fff1e 	bx	lr
80029108:	e3510801 	cmp	r1, #65536	@ 0x10000
8002910c:	21a01821 	lsrcs	r1, r1, #16
80029110:	23a02010 	movcs	r2, #16
80029114:	33a02000 	movcc	r2, #0
80029118:	e3510c01 	cmp	r1, #256	@ 0x100
8002911c:	21a01421 	lsrcs	r1, r1, #8
80029120:	22822008 	addcs	r2, r2, #8
80029124:	e3510010 	cmp	r1, #16
80029128:	21a01221 	lsrcs	r1, r1, #4
8002912c:	22822004 	addcs	r2, r2, #4
80029130:	e3510004 	cmp	r1, #4
80029134:	82822003 	addhi	r2, r2, #3
80029138:	908220a1 	addls	r2, r2, r1, lsr #1
8002913c:	e35c0000 	cmp	ip, #0
80029140:	e1a00233 	lsr	r0, r3, r2
80029144:	42600000 	rsbmi	r0, r0, #0
80029148:	e12fff1e 	bx	lr
8002914c:	e3500000 	cmp	r0, #0
80029150:	c3e00102 	mvngt	r0, #-2147483648	@ 0x80000000
80029154:	b3a00102 	movlt	r0, #-2147483648	@ 0x80000000
80029158:	ea000007 	b	8002917c <__aeabi_idiv0>

8002915c <__aeabi_idivmod>:
8002915c:	e3510000 	cmp	r1, #0
80029160:	0afffff9 	beq	8002914c <.divsi3_skip_div0_test+0x110>
80029164:	e92d4003 	push	{r0, r1, lr}
80029168:	ebffffb3 	bl	8002903c <.divsi3_skip_div0_test>
8002916c:	e8bd4006 	pop	{r1, r2, lr}
80029170:	e0030092 	mul	r3, r2, r0
80029174:	e0411003 	sub	r1, r1, r3
80029178:	e12fff1e 	bx	lr

8002917c <__aeabi_idiv0>:
8002917c:	e12fff1e 	bx	lr
