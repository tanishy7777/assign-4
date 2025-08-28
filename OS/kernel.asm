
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
   10404:	800b1000 	.word	0x800b1000
   10408:	800ab0e4 	.word	0x800ab0e4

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
   104cc:	800b1000 	.word	0x800b1000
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
8002067c:	800ae820 	.word	0x800ae820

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
8002071c:	80029ab0 	.word	0x80029ab0
80020720:	800ae820 	.word	0x800ae820
80020724:	80029ac8 	.word	0x80029ac8
80020728:	80029adc 	.word	0x80029adc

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
8002089c:	80029af0 	.word	0x80029af0
800208a0:	80029af4 	.word	0x80029af4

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
800208e4:	eb001798 	bl	8002674c <initlock>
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
8002099c:	80029b00 	.word	0x80029b00
800209a0:	800ab0e4 	.word	0x800ab0e4
800209a4:	800ac608 	.word	0x800ac608
800209a8:	800ab118 	.word	0x800ab118

800209ac <bget>:
800209ac:	e92d4800 	push	{fp, lr}
800209b0:	e28db004 	add	fp, sp, #4
800209b4:	e24dd010 	sub	sp, sp, #16
800209b8:	e50b0010 	str	r0, [fp, #-16]
800209bc:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
800209c0:	e59f0140 	ldr	r0, [pc, #320]	@ 80020b08 <bget+0x15c>
800209c4:	eb001772 	bl	80026794 <acquire>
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
80020a30:	eb001762 	bl	800267c0 <release>
80020a34:	e51b3008 	ldr	r3, [fp, #-8]
80020a38:	ea00002f 	b	80020afc <bget+0x150>
80020a3c:	e59f10c4 	ldr	r1, [pc, #196]	@ 80020b08 <bget+0x15c>
80020a40:	e51b0008 	ldr	r0, [fp, #-8]
80020a44:	eb0015c0 	bl	8002614c <sleep>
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
80020acc:	eb00173b 	bl	800267c0 <release>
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
80020b08:	800ab0e4 	.word	0x800ab0e4
80020b0c:	800ac608 	.word	0x800ac608
80020b10:	80029b08 	.word	0x80029b08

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
80020b50:	eb000f42 	bl	80024860 <iderw>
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
80020ba8:	eb000f2c 	bl	80024860 <iderw>
80020bac:	e1a00000 	nop			@ (mov r0, r0)
80020bb0:	e24bd004 	sub	sp, fp, #4
80020bb4:	e8bd8800 	pop	{fp, pc}
80020bb8:	80029b1c 	.word	0x80029b1c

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
80020bec:	eb0016e8 	bl	80026794 <acquire>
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
80020c78:	eb0015b3 	bl	8002634c <wakeup>
80020c7c:	e59f0010 	ldr	r0, [pc, #16]	@ 80020c94 <brelse+0xd8>
80020c80:	eb0016ce 	bl	800267c0 <release>
80020c84:	e1a00000 	nop			@ (mov r0, r0)
80020c88:	e24bd004 	sub	sp, fp, #4
80020c8c:	e8bd8800 	pop	{fp, pc}
80020c90:	80029b24 	.word	0x80029b24
80020c94:	800ab0e4 	.word	0x800ab0e4
80020c98:	800ac608 	.word	0x800ac608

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
80020cf4:	800ac820 	.word	0x800ac820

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
80020d34:	800ac820 	.word	0x800ac820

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
80020d74:	800ac820 	.word	0x800ac820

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
80020dc8:	eb00165f 	bl	8002674c <initlock>
80020dcc:	e1a00000 	nop			@ (mov r0, r0)
80020dd0:	e8bd8800 	pop	{fp, pc}
80020dd4:	80029b2c 	.word	0x80029b2c
80020dd8:	800ac820 	.word	0x800ac820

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
80020f78:	800ac820 	.word	0x800ac820
80020f7c:	800ac860 	.word	0x800ac860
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
80021118:	800ac820 	.word	0x800ac820
8002111c:	80029b34 	.word	0x80029b34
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
80021268:	800ac820 	.word	0x800ac820
8002126c:	80029b44 	.word	0x80029b44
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
8002135c:	800ac820 	.word	0x800ac820
80021360:	80029b54 	.word	0x80029b54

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
8002141c:	800ac820 	.word	0x800ac820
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
80021458:	eb0014cd 	bl	80026794 <acquire>
8002145c:	e51b0010 	ldr	r0, [fp, #-16]
80021460:	ebffffbf 	bl	80021364 <_kmalloc>
80021464:	e50b0008 	str	r0, [fp, #-8]
80021468:	e59f0014 	ldr	r0, [pc, #20]	@ 80021484 <kmalloc+0x60>
8002146c:	eb0014d3 	bl	800267c0 <release>
80021470:	e51b3008 	ldr	r3, [fp, #-8]
80021474:	e1a00003 	mov	r0, r3
80021478:	e24bd004 	sub	sp, fp, #4
8002147c:	e8bd8800 	pop	{fp, pc}
80021480:	80029b6c 	.word	0x80029b6c
80021484:	800ac820 	.word	0x800ac820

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
8002157c:	80029b8c 	.word	0x80029b8c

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
800215dc:	eb00146c 	bl	80026794 <acquire>
800215e0:	e51b100c 	ldr	r1, [fp, #-12]
800215e4:	e51b0008 	ldr	r0, [fp, #-8]
800215e8:	ebffffa6 	bl	80021488 <_kfree>
800215ec:	e59f0010 	ldr	r0, [pc, #16]	@ 80021604 <kfree+0x84>
800215f0:	eb001472 	bl	800267c0 <release>
800215f4:	e1a00000 	nop			@ (mov r0, r0)
800215f8:	e24bd004 	sub	sp, fp, #4
800215fc:	e8bd8800 	pop	{fp, pc}
80021600:	80029ba0 	.word	0x80029ba0
80021604:	800ac820 	.word	0x800ac820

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
80021760:	80029bd0 	.word	0x80029bd0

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
800217d4:	eb00205a 	bl	80029944 <__aeabi_uidivmod>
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
8002180c:	eb00200f 	bl	80029850 <__udivsi3>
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
80021894:	8002b000 	.word	0x8002b000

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
800218c4:	eb0013b2 	bl	80026794 <acquire>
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
80021ae8:	eb001334 	bl	800267c0 <release>
80021aec:	e1a00000 	nop			@ (mov r0, r0)
80021af0:	e24bd004 	sub	sp, fp, #4
80021af4:	e8bd4800 	pop	{fp, lr}
80021af8:	e28dd010 	add	sp, sp, #16
80021afc:	e12fff1e 	bx	lr
80021b00:	800ac89c 	.word	0x800ac89c
80021b04:	80029be0 	.word	0x80029be0
80021b08:	80029bec 	.word	0x80029bec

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
80021b60:	800ac89c 	.word	0x800ac89c
80021b64:	800ae820 	.word	0x800ae820
80021b68:	80029bf4 	.word	0x80029bf4
80021b6c:	800ac898 	.word	0x800ac898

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
80021cc0:	eb001ea1 	bl	8002974c <uartputc>
80021cc4:	e3a00020 	mov	r0, #32
80021cc8:	eb001e9f 	bl	8002974c <uartputc>
80021ccc:	e3a00008 	mov	r0, #8
80021cd0:	eb001e9d 	bl	8002974c <uartputc>
80021cd4:	ea000001 	b	80021ce0 <consputc+0x170>
80021cd8:	e51b0010 	ldr	r0, [fp, #-16]
80021cdc:	eb001e9a 	bl	8002974c <uartputc>
80021ce0:	e1a00000 	nop			@ (mov r0, r0)
80021ce4:	e24bd004 	sub	sp, fp, #4
80021ce8:	e8bd8800 	pop	{fp, pc}
80021cec:	800ac898 	.word	0x800ac898
80021cf0:	800ac8d4 	.word	0x800ac8d4
80021cf4:	800acb14 	.word	0x800acb14
80021cf8:	800acd14 	.word	0x800acd14

80021cfc <consoleintr>:
80021cfc:	e92d4800 	push	{fp, lr}
80021d00:	e28db004 	add	fp, sp, #4
80021d04:	e24dd010 	sub	sp, sp, #16
80021d08:	e50b0010 	str	r0, [fp, #-16]
80021d0c:	e59f01bc 	ldr	r0, [pc, #444]	@ 80021ed0 <consoleintr+0x1d4>
80021d10:	eb00129f 	bl	80026794 <acquire>
80021d14:	ea000062 	b	80021ea4 <consoleintr+0x1a8>
80021d18:	e51b3008 	ldr	r3, [fp, #-8]
80021d1c:	e3530010 	cmp	r3, #16
80021d20:	0a000003 	beq	80021d34 <consoleintr+0x38>
80021d24:	e51b3008 	ldr	r3, [fp, #-8]
80021d28:	e3530015 	cmp	r3, #21
80021d2c:	0a00000a 	beq	80021d5c <consoleintr+0x60>
80021d30:	ea00001a 	b	80021da0 <consoleintr+0xa4>
80021d34:	eb0011c6 	bl	80026454 <procdump>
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
80021e90:	eb00112d 	bl	8002634c <wakeup>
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
80021ec0:	eb00123e 	bl	800267c0 <release>
80021ec4:	e1a00000 	nop			@ (mov r0, r0)
80021ec8:	e24bd004 	sub	sp, fp, #4
80021ecc:	e8bd8800 	pop	{fp, pc}
80021ed0:	800ac8d4 	.word	0x800ac8d4
80021ed4:	800acb08 	.word	0x800acb08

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
80021f04:	eb001222 	bl	80026794 <acquire>
80021f08:	ea000037 	b	80021fec <consoleread+0x114>
80021f0c:	e59f3120 	ldr	r3, [pc, #288]	@ 80022034 <consoleread+0x15c>
80021f10:	e5933000 	ldr	r3, [r3]
80021f14:	e5933024 	ldr	r3, [r3, #36]	@ 0x24
80021f18:	e3530000 	cmp	r3, #0
80021f1c:	0a000005 	beq	80021f38 <consoleread+0x60>
80021f20:	e59f0108 	ldr	r0, [pc, #264]	@ 80022030 <consoleread+0x158>
80021f24:	eb001225 	bl	800267c0 <release>
80021f28:	e51b0010 	ldr	r0, [fp, #-16]
80021f2c:	eb0004c3 	bl	80023240 <ilock>
80021f30:	e3e03000 	mvn	r3, #0
80021f34:	ea00003a 	b	80022024 <consoleread+0x14c>
80021f38:	e59f10f0 	ldr	r1, [pc, #240]	@ 80022030 <consoleread+0x158>
80021f3c:	e59f00f4 	ldr	r0, [pc, #244]	@ 80022038 <consoleread+0x160>
80021f40:	eb001081 	bl	8002614c <sleep>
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
8002200c:	eb0011eb 	bl	800267c0 <release>
80022010:	e51b0010 	ldr	r0, [fp, #-16]
80022014:	eb000489 	bl	80023240 <ilock>
80022018:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
8002201c:	e51b2008 	ldr	r2, [fp, #-8]
80022020:	e0423003 	sub	r3, r2, r3
80022024:	e1a00003 	mov	r0, r3
80022028:	e24bd004 	sub	sp, fp, #4
8002202c:	e8bd8800 	pop	{fp, pc}
80022030:	800ac8d4 	.word	0x800ac8d4
80022034:	800b0e98 	.word	0x800b0e98
80022038:	800acb08 	.word	0x800acb08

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
80022060:	eb0011cb 	bl	80026794 <acquire>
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
800220ac:	eb0011c3 	bl	800267c0 <release>
800220b0:	e51b0010 	ldr	r0, [fp, #-16]
800220b4:	eb000461 	bl	80023240 <ilock>
800220b8:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
800220bc:	e1a00003 	mov	r0, r3
800220c0:	e24bd004 	sub	sp, fp, #4
800220c4:	e8bd8800 	pop	{fp, pc}
800220c8:	800ac89c 	.word	0x800ac89c

800220cc <consoleinit>:
800220cc:	e92d4800 	push	{fp, lr}
800220d0:	e28db004 	add	fp, sp, #4
800220d4:	e59f103c 	ldr	r1, [pc, #60]	@ 80022118 <consoleinit+0x4c>
800220d8:	e59f003c 	ldr	r0, [pc, #60]	@ 8002211c <consoleinit+0x50>
800220dc:	eb00119a 	bl	8002674c <initlock>
800220e0:	e59f1038 	ldr	r1, [pc, #56]	@ 80022120 <consoleinit+0x54>
800220e4:	e59f0038 	ldr	r0, [pc, #56]	@ 80022124 <consoleinit+0x58>
800220e8:	eb001197 	bl	8002674c <initlock>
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
80022118:	80029c04 	.word	0x80029c04
8002211c:	800ac89c 	.word	0x800ac89c
80022120:	80029c0c 	.word	0x80029c0c
80022124:	800ac8d4 	.word	0x800ac8d4
80022128:	800acd18 	.word	0x800acd18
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
800221a8:	eb00196f 	bl	8002876c <kpt_alloc>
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
8002222c:	eb001a7a 	bl	80028c1c <allocuvm>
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
80022264:	eb001a20 	bl	80028aec <loaduvm>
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
800222e4:	eb001a4c 	bl	80028c1c <allocuvm>
800222e8:	e1a03000 	mov	r3, r0
800222ec:	e50b302c 	str	r3, [fp, #-44]	@ 0xffffffd4
800222f0:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
800222f4:	e3530000 	cmp	r3, #0
800222f8:	0a0000a9 	beq	800225a4 <exec+0x470>
800222fc:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
80022300:	e2433a02 	sub	r3, r3, #8192	@ 0x2000
80022304:	e1a01003 	mov	r1, r3
80022308:	e51b0014 	ldr	r0, [fp, #-20]	@ 0xffffffec
8002230c:	eb001af7 	bl	80028ef0 <clearpteu>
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
800223ac:	eb001b64 	bl	80029144 <copyout>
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
8002247c:	eb001b30 	bl	80029144 <copyout>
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
80022558:	eb00192a 	bl	80028a08 <switchuvm>
8002255c:	e51b0034 	ldr	r0, [fp, #-52]	@ 0xffffffcc
80022560:	eb001a32 	bl	80028e30 <freevm>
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
800225d0:	eb001a16 	bl	80028e30 <freevm>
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
800225fc:	800b0e98 	.word	0x800b0e98

80022600 <fileinit>:
80022600:	e92d4800 	push	{fp, lr}
80022604:	e28db004 	add	fp, sp, #4
80022608:	e59f100c 	ldr	r1, [pc, #12]	@ 8002261c <fileinit+0x1c>
8002260c:	e59f000c 	ldr	r0, [pc, #12]	@ 80022620 <fileinit+0x20>
80022610:	eb00104d 	bl	8002674c <initlock>
80022614:	e1a00000 	nop			@ (mov r0, r0)
80022618:	e8bd8800 	pop	{fp, pc}
8002261c:	80029c14 	.word	0x80029c14
80022620:	800acd68 	.word	0x800acd68

80022624 <filealloc>:
80022624:	e92d4800 	push	{fp, lr}
80022628:	e28db004 	add	fp, sp, #4
8002262c:	e24dd008 	sub	sp, sp, #8
80022630:	e59f006c 	ldr	r0, [pc, #108]	@ 800226a4 <filealloc+0x80>
80022634:	eb001056 	bl	80026794 <acquire>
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
80022664:	eb001055 	bl	800267c0 <release>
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
80022690:	eb00104a 	bl	800267c0 <release>
80022694:	e3a03000 	mov	r3, #0
80022698:	e1a00003 	mov	r0, r3
8002269c:	e24bd004 	sub	sp, fp, #4
800226a0:	e8bd8800 	pop	{fp, pc}
800226a4:	800acd68 	.word	0x800acd68
800226a8:	800acd9c 	.word	0x800acd9c
800226ac:	800ad6fc 	.word	0x800ad6fc

800226b0 <filedup>:
800226b0:	e92d4800 	push	{fp, lr}
800226b4:	e28db004 	add	fp, sp, #4
800226b8:	e24dd008 	sub	sp, sp, #8
800226bc:	e50b0008 	str	r0, [fp, #-8]
800226c0:	e59f0044 	ldr	r0, [pc, #68]	@ 8002270c <filedup+0x5c>
800226c4:	eb001032 	bl	80026794 <acquire>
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
800226f8:	eb001030 	bl	800267c0 <release>
800226fc:	e51b3008 	ldr	r3, [fp, #-8]
80022700:	e1a00003 	mov	r0, r3
80022704:	e24bd004 	sub	sp, fp, #4
80022708:	e8bd8800 	pop	{fp, pc}
8002270c:	800acd68 	.word	0x800acd68
80022710:	80029c1c 	.word	0x80029c1c

80022714 <fileclose>:
80022714:	e92d4800 	push	{fp, lr}
80022718:	e28db004 	add	fp, sp, #4
8002271c:	e24dd020 	sub	sp, sp, #32
80022720:	e50b0020 	str	r0, [fp, #-32]	@ 0xffffffe0
80022724:	e59f00d0 	ldr	r0, [pc, #208]	@ 800227fc <fileclose+0xe8>
80022728:	eb001019 	bl	80026794 <acquire>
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
8002276c:	eb001013 	bl	800267c0 <release>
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
800227ac:	eb001003 	bl	800267c0 <release>
800227b0:	e55b301c 	ldrb	r3, [fp, #-28]	@ 0xffffffe4
800227b4:	e3530001 	cmp	r3, #1
800227b8:	1a000005 	bne	800227d4 <fileclose+0xc0>
800227bc:	e51b3010 	ldr	r3, [fp, #-16]
800227c0:	e55b2013 	ldrb	r2, [fp, #-19]	@ 0xffffffed
800227c4:	e1a01002 	mov	r1, r2
800227c8:	e1a00003 	mov	r0, r3
800227cc:	eb0008e9 	bl	80024b78 <pipeclose>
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
800227fc:	800acd68 	.word	0x800acd68
80022800:	80029c24 	.word	0x80029c24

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
800228c8:	eb000924 	bl	80024d60 <piperead>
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
80022964:	80029c30 	.word	0x80029c30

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
800229bc:	eb0008a0 	bl	80024c44 <pipewrite>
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
80022b08:	80029c3c 	.word	0x80029c3c
80022b0c:	80029c4c 	.word	0x80029c4c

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
80022d88:	80029c58 	.word	0x80029c58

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
80022eb0:	80029c70 	.word	0x80029c70

80022eb4 <iinit>:
80022eb4:	e92d4800 	push	{fp, lr}
80022eb8:	e28db004 	add	fp, sp, #4
80022ebc:	e59f100c 	ldr	r1, [pc, #12]	@ 80022ed0 <iinit+0x1c>
80022ec0:	e59f000c 	ldr	r0, [pc, #12]	@ 80022ed4 <iinit+0x20>
80022ec4:	eb000e20 	bl	8002674c <initlock>
80022ec8:	e1a00000 	nop			@ (mov r0, r0)
80022ecc:	e8bd8800 	pop	{fp, pc}
80022ed0:	80029c84 	.word	0x80029c84
80022ed4:	800ad6fc 	.word	0x800ad6fc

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
80022fd4:	80029c8c 	.word	0x80029c8c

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
800230d0:	eb000daf 	bl	80026794 <acquire>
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
80023138:	eb000da0 	bl	800267c0 <release>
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
800231d4:	eb000d79 	bl	800267c0 <release>
800231d8:	e51b3008 	ldr	r3, [fp, #-8]
800231dc:	e1a00003 	mov	r0, r3
800231e0:	e24bd004 	sub	sp, fp, #4
800231e4:	e8bd8800 	pop	{fp, pc}
800231e8:	800ad6fc 	.word	0x800ad6fc
800231ec:	800ad730 	.word	0x800ad730
800231f0:	800ae6d0 	.word	0x800ae6d0
800231f4:	80029ca0 	.word	0x80029ca0

800231f8 <idup>:
800231f8:	e92d4800 	push	{fp, lr}
800231fc:	e28db004 	add	fp, sp, #4
80023200:	e24dd008 	sub	sp, sp, #8
80023204:	e50b0008 	str	r0, [fp, #-8]
80023208:	e59f002c 	ldr	r0, [pc, #44]	@ 8002323c <idup+0x44>
8002320c:	eb000d60 	bl	80026794 <acquire>
80023210:	e51b3008 	ldr	r3, [fp, #-8]
80023214:	e5933008 	ldr	r3, [r3, #8]
80023218:	e2832001 	add	r2, r3, #1
8002321c:	e51b3008 	ldr	r3, [fp, #-8]
80023220:	e5832008 	str	r2, [r3, #8]
80023224:	e59f0010 	ldr	r0, [pc, #16]	@ 8002323c <idup+0x44>
80023228:	eb000d64 	bl	800267c0 <release>
8002322c:	e51b3008 	ldr	r3, [fp, #-8]
80023230:	e1a00003 	mov	r0, r3
80023234:	e24bd004 	sub	sp, fp, #4
80023238:	e8bd8800 	pop	{fp, pc}
8002323c:	800ad6fc 	.word	0x800ad6fc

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
80023278:	eb000d45 	bl	80026794 <acquire>
8002327c:	ea000002 	b	8002328c <ilock+0x4c>
80023280:	e59f1140 	ldr	r1, [pc, #320]	@ 800233c8 <ilock+0x188>
80023284:	e51b0010 	ldr	r0, [fp, #-16]
80023288:	eb000baf 	bl	8002614c <sleep>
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
800232b8:	eb000d40 	bl	800267c0 <release>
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
800233c4:	80029cb0 	.word	0x80029cb0
800233c8:	800ad6fc 	.word	0x800ad6fc
800233cc:	80029cb8 	.word	0x80029cb8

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
8002341c:	eb000cdc 	bl	80026794 <acquire>
80023420:	e51b3008 	ldr	r3, [fp, #-8]
80023424:	e593300c 	ldr	r3, [r3, #12]
80023428:	e3c32001 	bic	r2, r3, #1
8002342c:	e51b3008 	ldr	r3, [fp, #-8]
80023430:	e583200c 	str	r2, [r3, #12]
80023434:	e51b0008 	ldr	r0, [fp, #-8]
80023438:	eb000bc3 	bl	8002634c <wakeup>
8002343c:	e59f0010 	ldr	r0, [pc, #16]	@ 80023454 <iunlock+0x84>
80023440:	eb000cde 	bl	800267c0 <release>
80023444:	e1a00000 	nop			@ (mov r0, r0)
80023448:	e24bd004 	sub	sp, fp, #4
8002344c:	e8bd8800 	pop	{fp, pc}
80023450:	80029cc8 	.word	0x80029cc8
80023454:	800ad6fc 	.word	0x800ad6fc

80023458 <iput>:
80023458:	e92d4800 	push	{fp, lr}
8002345c:	e28db004 	add	fp, sp, #4
80023460:	e24dd008 	sub	sp, sp, #8
80023464:	e50b0008 	str	r0, [fp, #-8]
80023468:	e59f00cc 	ldr	r0, [pc, #204]	@ 8002353c <iput+0xe4>
8002346c:	eb000cc8 	bl	80026794 <acquire>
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
800234d8:	eb000cb8 	bl	800267c0 <release>
800234dc:	e51b0008 	ldr	r0, [fp, #-8]
800234e0:	eb00007f 	bl	800236e4 <itrunc>
800234e4:	e51b3008 	ldr	r3, [fp, #-8]
800234e8:	e3a02000 	mov	r2, #0
800234ec:	e1c321b0 	strh	r2, [r3, #16]
800234f0:	e51b0008 	ldr	r0, [fp, #-8]
800234f4:	ebfffeb7 	bl	80022fd8 <iupdate>
800234f8:	e59f003c 	ldr	r0, [pc, #60]	@ 8002353c <iput+0xe4>
800234fc:	eb000ca4 	bl	80026794 <acquire>
80023500:	e51b3008 	ldr	r3, [fp, #-8]
80023504:	e3a02000 	mov	r2, #0
80023508:	e583200c 	str	r2, [r3, #12]
8002350c:	e51b0008 	ldr	r0, [fp, #-8]
80023510:	eb000b8d 	bl	8002634c <wakeup>
80023514:	e51b3008 	ldr	r3, [fp, #-8]
80023518:	e5933008 	ldr	r3, [r3, #8]
8002351c:	e2432001 	sub	r2, r3, #1
80023520:	e51b3008 	ldr	r3, [fp, #-8]
80023524:	e5832008 	str	r2, [r3, #8]
80023528:	e59f000c 	ldr	r0, [pc, #12]	@ 8002353c <iput+0xe4>
8002352c:	eb000ca3 	bl	800267c0 <release>
80023530:	e1a00000 	nop			@ (mov r0, r0)
80023534:	e24bd004 	sub	sp, fp, #4
80023538:	e8bd8800 	pop	{fp, pc}
8002353c:	800ad6fc 	.word	0x800ad6fc
80023540:	80029cd0 	.word	0x80029cd0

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
800236e0:	80029cdc 	.word	0x80029cdc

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
80023ad8:	800acd18 	.word	0x800acd18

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
80023cf4:	800acd18 	.word	0x800acd18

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
80023e2c:	80029cf0 	.word	0x80029cf0
80023e30:	80029d04 	.word	0x80029d04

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
80023f40:	80029d04 	.word	0x80029d04
80023f44:	80029d14 	.word	0x80029d14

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
80024188:	800b0e98 	.word	0x800b0e98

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
80024208:	eb00094f 	bl	8002674c <initlock>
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
80024260:	80029d1c 	.word	0x80029d1c
80024264:	800ae6d0 	.word	0x800ae6d0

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
80024340:	800ae6d0 	.word	0x800ae6d0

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
800243fc:	800ae6d0 	.word	0x800ae6d0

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
800244c0:	800ae6d0 	.word	0x800ae6d0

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
800244ec:	800ae6d0 	.word	0x800ae6d0

800244f0 <begin_trans>:
800244f0:	e92d4800 	push	{fp, lr}
800244f4:	e28db004 	add	fp, sp, #4
800244f8:	e59f003c 	ldr	r0, [pc, #60]	@ 8002453c <begin_trans+0x4c>
800244fc:	eb0008a4 	bl	80026794 <acquire>
80024500:	ea000002 	b	80024510 <begin_trans+0x20>
80024504:	e59f1030 	ldr	r1, [pc, #48]	@ 8002453c <begin_trans+0x4c>
80024508:	e59f002c 	ldr	r0, [pc, #44]	@ 8002453c <begin_trans+0x4c>
8002450c:	eb00070e 	bl	8002614c <sleep>
80024510:	e59f3024 	ldr	r3, [pc, #36]	@ 8002453c <begin_trans+0x4c>
80024514:	e593303c 	ldr	r3, [r3, #60]	@ 0x3c
80024518:	e3530000 	cmp	r3, #0
8002451c:	1afffff8 	bne	80024504 <begin_trans+0x14>
80024520:	e59f3014 	ldr	r3, [pc, #20]	@ 8002453c <begin_trans+0x4c>
80024524:	e3a02001 	mov	r2, #1
80024528:	e583203c 	str	r2, [r3, #60]	@ 0x3c
8002452c:	e59f0008 	ldr	r0, [pc, #8]	@ 8002453c <begin_trans+0x4c>
80024530:	eb0008a2 	bl	800267c0 <release>
80024534:	e1a00000 	nop			@ (mov r0, r0)
80024538:	e8bd8800 	pop	{fp, pc}
8002453c:	800ae6d0 	.word	0x800ae6d0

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
80024574:	eb000886 	bl	80026794 <acquire>
80024578:	e59f301c 	ldr	r3, [pc, #28]	@ 8002459c <commit_trans+0x5c>
8002457c:	e3a02000 	mov	r2, #0
80024580:	e583203c 	str	r2, [r3, #60]	@ 0x3c
80024584:	e59f0010 	ldr	r0, [pc, #16]	@ 8002459c <commit_trans+0x5c>
80024588:	eb00076f 	bl	8002634c <wakeup>
8002458c:	e59f0008 	ldr	r0, [pc, #8]	@ 8002459c <commit_trans+0x5c>
80024590:	eb00088a 	bl	800267c0 <release>
80024594:	e1a00000 	nop			@ (mov r0, r0)
80024598:	e8bd8800 	pop	{fp, pc}
8002459c:	800ae6d0 	.word	0x800ae6d0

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
8002471c:	800ae6d0 	.word	0x800ae6d0
80024720:	80029d20 	.word	0x80029d20
80024724:	80029d38 	.word	0x80029d38

80024728 <kmain>:
80024728:	e92d4800 	push	{fp, lr}
8002472c:	e28db004 	add	fp, sp, #4
80024730:	e24dd008 	sub	sp, sp, #8
80024734:	e59f30a8 	ldr	r3, [pc, #168]	@ 800247e4 <kmain+0xbc>
80024738:	e59f20a8 	ldr	r2, [pc, #168]	@ 800247e8 <kmain+0xc0>
8002473c:	e5832000 	str	r2, [r3]
80024740:	e59f00a4 	ldr	r0, [pc, #164]	@ 800247ec <kmain+0xc4>
80024744:	eb0013c1 	bl	80029650 <uart_init>
80024748:	e59f30a0 	ldr	r3, [pc, #160]	@ 800247f0 <kmain+0xc8>
8002474c:	e50b3008 	str	r3, [fp, #-8]
80024750:	eb000fbd 	bl	8002864c <init_vmm>
80024754:	e59f3098 	ldr	r3, [pc, #152]	@ 800247f4 <kmain+0xcc>
80024758:	e2833fff 	add	r3, r3, #1020	@ 0x3fc
8002475c:	e2833003 	add	r3, r3, #3
80024760:	e3c33fff 	bic	r3, r3, #1020	@ 0x3fc
80024764:	e3c33003 	bic	r3, r3, #3
80024768:	e51b1008 	ldr	r1, [fp, #-8]
8002476c:	e1a00003 	mov	r0, r3
80024770:	eb000fe9 	bl	8002871c <kpt_freerange>
80024774:	e51b3008 	ldr	r3, [fp, #-8]
80024778:	e2833b01 	add	r3, r3, #1024	@ 0x400
8002477c:	e59f1074 	ldr	r1, [pc, #116]	@ 800247f8 <kmain+0xd0>
80024780:	e1a00003 	mov	r0, r3
80024784:	eb000fe4 	bl	8002871c <kpt_freerange>
80024788:	e3a01302 	mov	r1, #134217728	@ 0x8000000
8002478c:	e3a00601 	mov	r0, #1048576	@ 0x100000
80024790:	eb0012a9 	bl	8002923c <paging_init>
80024794:	ebfff187 	bl	80020db8 <kmem_init>
80024798:	e3a01322 	mov	r1, #-2013265920	@ 0x88000000
8002479c:	e59f0054 	ldr	r0, [pc, #84]	@ 800247f8 <kmain+0xd0>
800247a0:	ebfff18d 	bl	80020ddc <kmem_init2>
800247a4:	eb000eac 	bl	8002825c <trap_init>
800247a8:	e59f004c 	ldr	r0, [pc, #76]	@ 800247fc <kmain+0xd4>
800247ac:	eb0012c3 	bl	800292c0 <pic_init>
800247b0:	eb0013d7 	bl	80029714 <uart_enable_rx>
800247b4:	ebfff644 	bl	800220cc <consoleinit>
800247b8:	eb0001b8 	bl	80024ea0 <pinit>
800247bc:	eb0001c0 	bl	80024ec4 <sinit>
800247c0:	ebfff042 	bl	800208d0 <binit>
800247c4:	ebfff78d 	bl	80022600 <fileinit>
800247c8:	ebfff9b9 	bl	80022eb4 <iinit>
800247cc:	eb00000b 	bl	80024800 <ideinit>
800247d0:	e3a0000a 	mov	r0, #10
800247d4:	eb00134c 	bl	8002950c <timer_init>
800247d8:	ebffef66 	bl	80020578 <sti>
800247dc:	eb0003e9 	bl	80025788 <userinit>
800247e0:	eb0005dc 	bl	80025f58 <lottery_scheduler>
800247e4:	800ae820 	.word	0x800ae820
800247e8:	800ae740 	.word	0x800ae740
800247ec:	901f1000 	.word	0x901f1000
800247f0:	800f0000 	.word	0x800f0000
800247f4:	800b1000 	.word	0x800b1000
800247f8:	80100000 	.word	0x80100000
800247fc:	90140000 	.word	0x90140000

80024800 <ideinit>:
80024800:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
80024804:	e28db000 	add	fp, sp, #0
80024808:	e59f3028 	ldr	r3, [pc, #40]	@ 80024838 <ideinit+0x38>
8002480c:	e59f2028 	ldr	r2, [pc, #40]	@ 8002483c <ideinit+0x3c>
80024810:	e5832000 	str	r2, [r3]
80024814:	e59f3024 	ldr	r3, [pc, #36]	@ 80024840 <ideinit+0x40>
80024818:	e1a034a3 	lsr	r3, r3, #9
8002481c:	e1a02003 	mov	r2, r3
80024820:	e59f301c 	ldr	r3, [pc, #28]	@ 80024844 <ideinit+0x44>
80024824:	e5832000 	str	r2, [r3]
80024828:	e1a00000 	nop			@ (mov r0, r0)
8002482c:	e28bd000 	add	sp, fp, #0
80024830:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
80024834:	e12fff1e 	bx	lr
80024838:	800ae828 	.word	0x800ae828
8002483c:	8002b0e4 	.word	0x8002b0e4
80024840:	00080000 	.word	0x00080000
80024844:	800ae824 	.word	0x800ae824

80024848 <ideintr>:
80024848:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
8002484c:	e28db000 	add	fp, sp, #0
80024850:	e1a00000 	nop			@ (mov r0, r0)
80024854:	e28bd000 	add	sp, fp, #0
80024858:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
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
80024884:	e59f00ec 	ldr	r0, [pc, #236]	@ 80024978 <iderw+0x118>
80024888:	ebfff49f 	bl	80021b0c <panic>
8002488c:	e51b3010 	ldr	r3, [fp, #-16]
80024890:	e5933000 	ldr	r3, [r3]
80024894:	e2033006 	and	r3, r3, #6
80024898:	e3530002 	cmp	r3, #2
8002489c:	1a000001 	bne	800248a8 <iderw+0x48>
800248a0:	e59f00d4 	ldr	r0, [pc, #212]	@ 8002497c <iderw+0x11c>
800248a4:	ebfff498 	bl	80021b0c <panic>
800248a8:	e51b3010 	ldr	r3, [fp, #-16]
800248ac:	e5933004 	ldr	r3, [r3, #4]
800248b0:	e3530001 	cmp	r3, #1
800248b4:	0a000001 	beq	800248c0 <iderw+0x60>
800248b8:	e59f00c0 	ldr	r0, [pc, #192]	@ 80024980 <iderw+0x120>
800248bc:	ebfff492 	bl	80021b0c <panic>
800248c0:	e51b3010 	ldr	r3, [fp, #-16]
800248c4:	e5933008 	ldr	r3, [r3, #8]
800248c8:	e59f20b4 	ldr	r2, [pc, #180]	@ 80024984 <iderw+0x124>
800248cc:	e5922000 	ldr	r2, [r2]
800248d0:	e1530002 	cmp	r3, r2
800248d4:	3a000001 	bcc	800248e0 <iderw+0x80>
800248d8:	e59f00a8 	ldr	r0, [pc, #168]	@ 80024988 <iderw+0x128>
800248dc:	ebfff48a 	bl	80021b0c <panic>
800248e0:	e59f30a4 	ldr	r3, [pc, #164]	@ 8002498c <iderw+0x12c>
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
8002492c:	e3a02c02 	mov	r2, #512	@ 0x200
80024930:	e1a01003 	mov	r1, r3
80024934:	e51b0008 	ldr	r0, [fp, #-8]
80024938:	ebffee22 	bl	800201c8 <memmove>
8002493c:	ea000005 	b	80024958 <iderw+0xf8>
80024940:	e51b3010 	ldr	r3, [fp, #-16]
80024944:	e2833018 	add	r3, r3, #24
80024948:	e3a02c02 	mov	r2, #512	@ 0x200
8002494c:	e51b1008 	ldr	r1, [fp, #-8]
80024950:	e1a00003 	mov	r0, r3
80024954:	ebffee1b 	bl	800201c8 <memmove>
80024958:	e51b3010 	ldr	r3, [fp, #-16]
8002495c:	e5933000 	ldr	r3, [r3]
80024960:	e3832002 	orr	r2, r3, #2
80024964:	e51b3010 	ldr	r3, [fp, #-16]
80024968:	e5832000 	str	r2, [r3]
8002496c:	e1a00000 	nop			@ (mov r0, r0)
80024970:	e24bd004 	sub	sp, fp, #4
80024974:	e8bd8800 	pop	{fp, pc}
80024978:	80029d50 	.word	0x80029d50
8002497c:	80029d64 	.word	0x80029d64
80024980:	80029d7c 	.word	0x80029d7c
80024984:	800ae824 	.word	0x800ae824
80024988:	80029d9c 	.word	0x80029d9c
8002498c:	800ae828 	.word	0x800ae828

80024990 <pipealloc>:
80024990:	e92d4800 	push	{fp, lr}
80024994:	e28db004 	add	fp, sp, #4
80024998:	e24dd010 	sub	sp, sp, #16
8002499c:	e50b0010 	str	r0, [fp, #-16]
800249a0:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
800249a4:	e3a03000 	mov	r3, #0
800249a8:	e50b3008 	str	r3, [fp, #-8]
800249ac:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
800249b0:	e3a02000 	mov	r2, #0
800249b4:	e5832000 	str	r2, [r3]
800249b8:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
800249bc:	e5932000 	ldr	r2, [r3]
800249c0:	e51b3010 	ldr	r3, [fp, #-16]
800249c4:	e5832000 	str	r2, [r3]
800249c8:	ebfff715 	bl	80022624 <filealloc>
800249cc:	e1a02000 	mov	r2, r0
800249d0:	e51b3010 	ldr	r3, [fp, #-16]
800249d4:	e5832000 	str	r2, [r3]
800249d8:	e51b3010 	ldr	r3, [fp, #-16]
800249dc:	e5933000 	ldr	r3, [r3]
800249e0:	e3530000 	cmp	r3, #0
800249e4:	0a000042 	beq	80024af4 <pipealloc+0x164>
800249e8:	ebfff70d 	bl	80022624 <filealloc>
800249ec:	e1a02000 	mov	r2, r0
800249f0:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
800249f4:	e5832000 	str	r2, [r3]
800249f8:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
800249fc:	e5933000 	ldr	r3, [r3]
80024a00:	e3530000 	cmp	r3, #0
80024a04:	0a00003a 	beq	80024af4 <pipealloc+0x164>
80024a08:	e3a00f91 	mov	r0, #580	@ 0x244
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
80024a34:	e583223c 	str	r2, [r3, #572]	@ 0x23c
80024a38:	e51b3008 	ldr	r3, [fp, #-8]
80024a3c:	e3a02001 	mov	r2, #1
80024a40:	e5832240 	str	r2, [r3, #576]	@ 0x240
80024a44:	e51b3008 	ldr	r3, [fp, #-8]
80024a48:	e3a02000 	mov	r2, #0
80024a4c:	e5832238 	str	r2, [r3, #568]	@ 0x238
80024a50:	e51b3008 	ldr	r3, [fp, #-8]
80024a54:	e3a02000 	mov	r2, #0
80024a58:	e5832234 	str	r2, [r3, #564]	@ 0x234
80024a5c:	e51b3008 	ldr	r3, [fp, #-8]
80024a60:	e59f110c 	ldr	r1, [pc, #268]	@ 80024b74 <pipealloc+0x1e4>
80024a64:	e1a00003 	mov	r0, r3
80024a68:	eb000737 	bl	8002674c <initlock>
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
80024aac:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
80024ab0:	e5933000 	ldr	r3, [r3]
80024ab4:	e3a02001 	mov	r2, #1
80024ab8:	e5c32000 	strb	r2, [r3]
80024abc:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
80024ac0:	e5933000 	ldr	r3, [r3]
80024ac4:	e3a02000 	mov	r2, #0
80024ac8:	e5c32008 	strb	r2, [r3, #8]
80024acc:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
80024ad0:	e5933000 	ldr	r3, [r3]
80024ad4:	e3a02001 	mov	r2, #1
80024ad8:	e5c32009 	strb	r2, [r3, #9]
80024adc:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
80024ae0:	e5933000 	ldr	r3, [r3]
80024ae4:	e51b2008 	ldr	r2, [fp, #-8]
80024ae8:	e583200c 	str	r2, [r3, #12]
80024aec:	e3a03000 	mov	r3, #0
80024af0:	ea00001c 	b	80024b68 <pipealloc+0x1d8>
80024af4:	e1a00000 	nop			@ (mov r0, r0)
80024af8:	ea000000 	b	80024b00 <pipealloc+0x170>
80024afc:	e1a00000 	nop			@ (mov r0, r0)
80024b00:	e51b3008 	ldr	r3, [fp, #-8]
80024b04:	e3530000 	cmp	r3, #0
80024b08:	0a000005 	beq	80024b24 <pipealloc+0x194>
80024b0c:	e3a00f91 	mov	r0, #580	@ 0x244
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
80024b40:	ebfff6f3 	bl	80022714 <fileclose>
80024b44:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
80024b48:	e5933000 	ldr	r3, [r3]
80024b4c:	e3530000 	cmp	r3, #0
80024b50:	0a000003 	beq	80024b64 <pipealloc+0x1d4>
80024b54:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
80024b58:	e5933000 	ldr	r3, [r3]
80024b5c:	e1a00003 	mov	r0, r3
80024b60:	ebfff6eb 	bl	80022714 <fileclose>
80024b64:	e3e03000 	mvn	r3, #0
80024b68:	e1a00003 	mov	r0, r3
80024b6c:	e24bd004 	sub	sp, fp, #4
80024b70:	e8bd8800 	pop	{fp, pc}
80024b74:	80029db8 	.word	0x80029db8

80024b78 <pipeclose>:
80024b78:	e92d4800 	push	{fp, lr}
80024b7c:	e28db004 	add	fp, sp, #4
80024b80:	e24dd008 	sub	sp, sp, #8
80024b84:	e50b0008 	str	r0, [fp, #-8]
80024b88:	e50b100c 	str	r1, [fp, #-12]
80024b8c:	e51b3008 	ldr	r3, [fp, #-8]
80024b90:	e1a00003 	mov	r0, r3
80024b94:	eb0006fe 	bl	80026794 <acquire>
80024b98:	e51b300c 	ldr	r3, [fp, #-12]
80024b9c:	e3530000 	cmp	r3, #0
80024ba0:	0a000007 	beq	80024bc4 <pipeclose+0x4c>
80024ba4:	e51b3008 	ldr	r3, [fp, #-8]
80024ba8:	e3a02000 	mov	r2, #0
80024bac:	e5832240 	str	r2, [r3, #576]	@ 0x240
80024bb0:	e51b3008 	ldr	r3, [fp, #-8]
80024bb4:	e2833f8d 	add	r3, r3, #564	@ 0x234
80024bb8:	e1a00003 	mov	r0, r3
80024bbc:	eb0005e2 	bl	8002634c <wakeup>
80024bc0:	ea000006 	b	80024be0 <pipeclose+0x68>
80024bc4:	e51b3008 	ldr	r3, [fp, #-8]
80024bc8:	e3a02000 	mov	r2, #0
80024bcc:	e583223c 	str	r2, [r3, #572]	@ 0x23c
80024bd0:	e51b3008 	ldr	r3, [fp, #-8]
80024bd4:	e2833f8e 	add	r3, r3, #568	@ 0x238
80024bd8:	e1a00003 	mov	r0, r3
80024bdc:	eb0005da 	bl	8002634c <wakeup>
80024be0:	e51b3008 	ldr	r3, [fp, #-8]
80024be4:	e593323c 	ldr	r3, [r3, #572]	@ 0x23c
80024be8:	e3530000 	cmp	r3, #0
80024bec:	1a00000d 	bne	80024c28 <pipeclose+0xb0>
80024bf0:	e51b3008 	ldr	r3, [fp, #-8]
80024bf4:	e5933240 	ldr	r3, [r3, #576]	@ 0x240
80024bf8:	e3530000 	cmp	r3, #0
80024bfc:	1a000009 	bne	80024c28 <pipeclose+0xb0>
80024c00:	e51b3008 	ldr	r3, [fp, #-8]
80024c04:	e1a00003 	mov	r0, r3
80024c08:	eb0006ec 	bl	800267c0 <release>
80024c0c:	e3a00f91 	mov	r0, #580	@ 0x244
80024c10:	ebfff28d 	bl	8002164c <get_order>
80024c14:	e1a03000 	mov	r3, r0
80024c18:	e1a01003 	mov	r1, r3
80024c1c:	e51b0008 	ldr	r0, [fp, #-8]
80024c20:	ebfff256 	bl	80021580 <kfree>
80024c24:	ea000003 	b	80024c38 <pipeclose+0xc0>
80024c28:	e51b3008 	ldr	r3, [fp, #-8]
80024c2c:	e1a00003 	mov	r0, r3
80024c30:	eb0006e2 	bl	800267c0 <release>
80024c34:	e1a00000 	nop			@ (mov r0, r0)
80024c38:	e1a00000 	nop			@ (mov r0, r0)
80024c3c:	e24bd004 	sub	sp, fp, #4
80024c40:	e8bd8800 	pop	{fp, pc}

80024c44 <pipewrite>:
80024c44:	e92d4800 	push	{fp, lr}
80024c48:	e28db004 	add	fp, sp, #4
80024c4c:	e24dd018 	sub	sp, sp, #24
80024c50:	e50b0010 	str	r0, [fp, #-16]
80024c54:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
80024c58:	e50b2018 	str	r2, [fp, #-24]	@ 0xffffffe8
80024c5c:	e51b3010 	ldr	r3, [fp, #-16]
80024c60:	e1a00003 	mov	r0, r3
80024c64:	eb0006ca 	bl	80026794 <acquire>
80024c68:	e3a03000 	mov	r3, #0
80024c6c:	e50b3008 	str	r3, [fp, #-8]
80024c70:	ea00002b 	b	80024d24 <pipewrite+0xe0>
80024c74:	e51b3010 	ldr	r3, [fp, #-16]
80024c78:	e593323c 	ldr	r3, [r3, #572]	@ 0x23c
80024c7c:	e3530000 	cmp	r3, #0
80024c80:	1a000004 	bne	80024c98 <pipewrite+0x54>
80024c84:	e51b3010 	ldr	r3, [fp, #-16]
80024c88:	e1a00003 	mov	r0, r3
80024c8c:	eb0006cb 	bl	800267c0 <release>
80024c90:	e3e03000 	mvn	r3, #0
80024c94:	ea00002e 	b	80024d54 <pipewrite+0x110>
80024c98:	e51b3010 	ldr	r3, [fp, #-16]
80024c9c:	e2833f8d 	add	r3, r3, #564	@ 0x234
80024ca0:	e1a00003 	mov	r0, r3
80024ca4:	eb0005a8 	bl	8002634c <wakeup>
80024ca8:	e51b3010 	ldr	r3, [fp, #-16]
80024cac:	e2833f8e 	add	r3, r3, #568	@ 0x238
80024cb0:	e51b2010 	ldr	r2, [fp, #-16]
80024cb4:	e1a01002 	mov	r1, r2
80024cb8:	e1a00003 	mov	r0, r3
80024cbc:	eb000522 	bl	8002614c <sleep>
80024cc0:	e51b3010 	ldr	r3, [fp, #-16]
80024cc4:	e5932238 	ldr	r2, [r3, #568]	@ 0x238
80024cc8:	e51b3010 	ldr	r3, [fp, #-16]
80024ccc:	e5933234 	ldr	r3, [r3, #564]	@ 0x234
80024cd0:	e2833c02 	add	r3, r3, #512	@ 0x200
80024cd4:	e1520003 	cmp	r2, r3
80024cd8:	0affffe5 	beq	80024c74 <pipewrite+0x30>
80024cdc:	e51b3008 	ldr	r3, [fp, #-8]
80024ce0:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
80024ce4:	e0822003 	add	r2, r2, r3
80024ce8:	e51b3010 	ldr	r3, [fp, #-16]
80024cec:	e5933238 	ldr	r3, [r3, #568]	@ 0x238
80024cf0:	e2830001 	add	r0, r3, #1
80024cf4:	e51b1010 	ldr	r1, [fp, #-16]
80024cf8:	e5810238 	str	r0, [r1, #568]	@ 0x238
80024cfc:	e1a03b83 	lsl	r3, r3, #23
80024d00:	e1a03ba3 	lsr	r3, r3, #23
80024d04:	e5d21000 	ldrb	r1, [r2]
80024d08:	e51b2010 	ldr	r2, [fp, #-16]
80024d0c:	e0823003 	add	r3, r2, r3
80024d10:	e1a02001 	mov	r2, r1
80024d14:	e5c32034 	strb	r2, [r3, #52]	@ 0x34
80024d18:	e51b3008 	ldr	r3, [fp, #-8]
80024d1c:	e2833001 	add	r3, r3, #1
80024d20:	e50b3008 	str	r3, [fp, #-8]
80024d24:	e51b2008 	ldr	r2, [fp, #-8]
80024d28:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80024d2c:	e1520003 	cmp	r2, r3
80024d30:	baffffe2 	blt	80024cc0 <pipewrite+0x7c>
80024d34:	e51b3010 	ldr	r3, [fp, #-16]
80024d38:	e2833f8d 	add	r3, r3, #564	@ 0x234
80024d3c:	e1a00003 	mov	r0, r3
80024d40:	eb000581 	bl	8002634c <wakeup>
80024d44:	e51b3010 	ldr	r3, [fp, #-16]
80024d48:	e1a00003 	mov	r0, r3
80024d4c:	eb00069b 	bl	800267c0 <release>
80024d50:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80024d54:	e1a00003 	mov	r0, r3
80024d58:	e24bd004 	sub	sp, fp, #4
80024d5c:	e8bd8800 	pop	{fp, pc}

80024d60 <piperead>:
80024d60:	e92d4800 	push	{fp, lr}
80024d64:	e28db004 	add	fp, sp, #4
80024d68:	e24dd018 	sub	sp, sp, #24
80024d6c:	e50b0010 	str	r0, [fp, #-16]
80024d70:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
80024d74:	e50b2018 	str	r2, [fp, #-24]	@ 0xffffffe8
80024d78:	e51b3010 	ldr	r3, [fp, #-16]
80024d7c:	e1a00003 	mov	r0, r3
80024d80:	eb000683 	bl	80026794 <acquire>
80024d84:	ea00000f 	b	80024dc8 <piperead+0x68>
80024d88:	e59f310c 	ldr	r3, [pc, #268]	@ 80024e9c <piperead+0x13c>
80024d8c:	e5933000 	ldr	r3, [r3]
80024d90:	e5933024 	ldr	r3, [r3, #36]	@ 0x24
80024d94:	e3530000 	cmp	r3, #0
80024d98:	0a000004 	beq	80024db0 <piperead+0x50>
80024d9c:	e51b3010 	ldr	r3, [fp, #-16]
80024da0:	e1a00003 	mov	r0, r3
80024da4:	eb000685 	bl	800267c0 <release>
80024da8:	e3e03000 	mvn	r3, #0
80024dac:	ea000037 	b	80024e90 <piperead+0x130>
80024db0:	e51b3010 	ldr	r3, [fp, #-16]
80024db4:	e2833f8d 	add	r3, r3, #564	@ 0x234
80024db8:	e51b2010 	ldr	r2, [fp, #-16]
80024dbc:	e1a01002 	mov	r1, r2
80024dc0:	e1a00003 	mov	r0, r3
80024dc4:	eb0004e0 	bl	8002614c <sleep>
80024dc8:	e51b3010 	ldr	r3, [fp, #-16]
80024dcc:	e5932234 	ldr	r2, [r3, #564]	@ 0x234
80024dd0:	e51b3010 	ldr	r3, [fp, #-16]
80024dd4:	e5933238 	ldr	r3, [r3, #568]	@ 0x238
80024dd8:	e1520003 	cmp	r2, r3
80024ddc:	1a000003 	bne	80024df0 <piperead+0x90>
80024de0:	e51b3010 	ldr	r3, [fp, #-16]
80024de4:	e5933240 	ldr	r3, [r3, #576]	@ 0x240
80024de8:	e3530000 	cmp	r3, #0
80024dec:	1affffe5 	bne	80024d88 <piperead+0x28>
80024df0:	e3a03000 	mov	r3, #0
80024df4:	e50b3008 	str	r3, [fp, #-8]
80024df8:	ea000016 	b	80024e58 <piperead+0xf8>
80024dfc:	e51b3010 	ldr	r3, [fp, #-16]
80024e00:	e5932234 	ldr	r2, [r3, #564]	@ 0x234
80024e04:	e51b3010 	ldr	r3, [fp, #-16]
80024e08:	e5933238 	ldr	r3, [r3, #568]	@ 0x238
80024e0c:	e1520003 	cmp	r2, r3
80024e10:	0a000015 	beq	80024e6c <piperead+0x10c>
80024e14:	e51b3010 	ldr	r3, [fp, #-16]
80024e18:	e5933234 	ldr	r3, [r3, #564]	@ 0x234
80024e1c:	e2831001 	add	r1, r3, #1
80024e20:	e51b2010 	ldr	r2, [fp, #-16]
80024e24:	e5821234 	str	r1, [r2, #564]	@ 0x234
80024e28:	e1a03b83 	lsl	r3, r3, #23
80024e2c:	e1a03ba3 	lsr	r3, r3, #23
80024e30:	e51b2008 	ldr	r2, [fp, #-8]
80024e34:	e51b1014 	ldr	r1, [fp, #-20]	@ 0xffffffec
80024e38:	e0812002 	add	r2, r1, r2
80024e3c:	e51b1010 	ldr	r1, [fp, #-16]
80024e40:	e0813003 	add	r3, r1, r3
80024e44:	e5d33034 	ldrb	r3, [r3, #52]	@ 0x34
80024e48:	e5c23000 	strb	r3, [r2]
80024e4c:	e51b3008 	ldr	r3, [fp, #-8]
80024e50:	e2833001 	add	r3, r3, #1
80024e54:	e50b3008 	str	r3, [fp, #-8]
80024e58:	e51b2008 	ldr	r2, [fp, #-8]
80024e5c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80024e60:	e1520003 	cmp	r2, r3
80024e64:	baffffe4 	blt	80024dfc <piperead+0x9c>
80024e68:	ea000000 	b	80024e70 <piperead+0x110>
80024e6c:	e1a00000 	nop			@ (mov r0, r0)
80024e70:	e51b3010 	ldr	r3, [fp, #-16]
80024e74:	e2833f8e 	add	r3, r3, #568	@ 0x238
80024e78:	e1a00003 	mov	r0, r3
80024e7c:	eb000532 	bl	8002634c <wakeup>
80024e80:	e51b3010 	ldr	r3, [fp, #-16]
80024e84:	e1a00003 	mov	r0, r3
80024e88:	eb00064c 	bl	800267c0 <release>
80024e8c:	e51b3008 	ldr	r3, [fp, #-8]
80024e90:	e1a00003 	mov	r0, r3
80024e94:	e24bd004 	sub	sp, fp, #4
80024e98:	e8bd8800 	pop	{fp, pc}
80024e9c:	800b0e98 	.word	0x800b0e98

80024ea0 <pinit>:
80024ea0:	e92d4800 	push	{fp, lr}
80024ea4:	e28db004 	add	fp, sp, #4
80024ea8:	e59f100c 	ldr	r1, [pc, #12]	@ 80024ebc <pinit+0x1c>
80024eac:	e59f000c 	ldr	r0, [pc, #12]	@ 80024ec0 <pinit+0x20>
80024eb0:	eb000625 	bl	8002674c <initlock>
80024eb4:	e1a00000 	nop			@ (mov r0, r0)
80024eb8:	e8bd8800 	pop	{fp, pc}
80024ebc:	80029dc0 	.word	0x80029dc0
80024ec0:	800aed60 	.word	0x800aed60

80024ec4 <sinit>:
80024ec4:	e92d4800 	push	{fp, lr}
80024ec8:	e28db004 	add	fp, sp, #4
80024ecc:	e59f100c 	ldr	r1, [pc, #12]	@ 80024ee0 <sinit+0x1c>
80024ed0:	e59f000c 	ldr	r0, [pc, #12]	@ 80024ee4 <sinit+0x20>
80024ed4:	eb00061c 	bl	8002674c <initlock>
80024ed8:	e1a00000 	nop			@ (mov r0, r0)
80024edc:	e8bd8800 	pop	{fp, pc}
80024ee0:	80029dc8 	.word	0x80029dc8
80024ee4:	800ae82c 	.word	0x800ae82c

80024ee8 <rand>:
80024ee8:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
80024eec:	e28db000 	add	fp, sp, #0
80024ef0:	e59f3034 	ldr	r3, [pc, #52]	@ 80024f2c <rand+0x44>
80024ef4:	e5933000 	ldr	r3, [r3]
80024ef8:	e59f2030 	ldr	r2, [pc, #48]	@ 80024f30 <rand+0x48>
80024efc:	e0030392 	mul	r3, r2, r3
80024f00:	e2833a03 	add	r3, r3, #12288	@ 0x3000
80024f04:	e2833039 	add	r3, r3, #57	@ 0x39
80024f08:	e3c33102 	bic	r3, r3, #-2147483648	@ 0x80000000
80024f0c:	e59f2018 	ldr	r2, [pc, #24]	@ 80024f2c <rand+0x44>
80024f10:	e5823000 	str	r3, [r2]
80024f14:	e59f3010 	ldr	r3, [pc, #16]	@ 80024f2c <rand+0x44>
80024f18:	e5933000 	ldr	r3, [r3]
80024f1c:	e1a00003 	mov	r0, r3
80024f20:	e28bd000 	add	sp, fp, #0
80024f24:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
80024f28:	e12fff1e 	bx	lr
80024f2c:	800b0e9c 	.word	0x800b0e9c
80024f30:	41c64e6d 	.word	0x41c64e6d

80024f34 <getIndexStat>:
80024f34:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
80024f38:	e28db000 	add	fp, sp, #0
80024f3c:	e24dd014 	sub	sp, sp, #20
80024f40:	e50b0010 	str	r0, [fp, #-16]
80024f44:	e3a03000 	mov	r3, #0
80024f48:	e50b3008 	str	r3, [fp, #-8]
80024f4c:	ea000015 	b	80024fa8 <getIndexStat+0x74>
80024f50:	e59f2070 	ldr	r2, [pc, #112]	@ 80024fc8 <getIndexStat+0x94>
80024f54:	e51b3008 	ldr	r3, [fp, #-8]
80024f58:	e283300c 	add	r3, r3, #12
80024f5c:	e1a03103 	lsl	r3, r3, #2
80024f60:	e0823003 	add	r3, r2, r3
80024f64:	e5933004 	ldr	r3, [r3, #4]
80024f68:	e3530001 	cmp	r3, #1
80024f6c:	1a00000a 	bne	80024f9c <getIndexStat+0x68>
80024f70:	e59f2050 	ldr	r2, [pc, #80]	@ 80024fc8 <getIndexStat+0x94>
80024f74:	e51b3008 	ldr	r3, [fp, #-8]
80024f78:	e283304c 	add	r3, r3, #76	@ 0x4c
80024f7c:	e1a03103 	lsl	r3, r3, #2
80024f80:	e0823003 	add	r3, r2, r3
80024f84:	e5933004 	ldr	r3, [r3, #4]
80024f88:	e51b2010 	ldr	r2, [fp, #-16]
80024f8c:	e1520003 	cmp	r2, r3
80024f90:	1a000001 	bne	80024f9c <getIndexStat+0x68>
80024f94:	e51b3008 	ldr	r3, [fp, #-8]
80024f98:	ea000006 	b	80024fb8 <getIndexStat+0x84>
80024f9c:	e51b3008 	ldr	r3, [fp, #-8]
80024fa0:	e2833001 	add	r3, r3, #1
80024fa4:	e50b3008 	str	r3, [fp, #-8]
80024fa8:	e51b3008 	ldr	r3, [fp, #-8]
80024fac:	e353003f 	cmp	r3, #63	@ 0x3f
80024fb0:	daffffe6 	ble	80024f50 <getIndexStat+0x1c>
80024fb4:	e3e03000 	mvn	r3, #0
80024fb8:	e1a00003 	mov	r0, r3
80024fbc:	e28bd000 	add	sp, fp, #0
80024fc0:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
80024fc4:	e12fff1e 	bx	lr
80024fc8:	800ae82c 	.word	0x800ae82c

80024fcc <procStatRemover>:
80024fcc:	e92d4800 	push	{fp, lr}
80024fd0:	e28db004 	add	fp, sp, #4
80024fd4:	e24dd010 	sub	sp, sp, #16
80024fd8:	e50b0010 	str	r0, [fp, #-16]
80024fdc:	e59f0050 	ldr	r0, [pc, #80]	@ 80025034 <procStatRemover+0x68>
80024fe0:	eb0005eb 	bl	80026794 <acquire>
80024fe4:	e51b0010 	ldr	r0, [fp, #-16]
80024fe8:	ebffffd1 	bl	80024f34 <getIndexStat>
80024fec:	e50b0008 	str	r0, [fp, #-8]
80024ff0:	e51b3008 	ldr	r3, [fp, #-8]
80024ff4:	e3730001 	cmn	r3, #1
80024ff8:	1a000001 	bne	80025004 <procStatRemover+0x38>
80024ffc:	e59f0034 	ldr	r0, [pc, #52]	@ 80025038 <procStatRemover+0x6c>
80025000:	ebfff2c1 	bl	80021b0c <panic>
80025004:	e59f2028 	ldr	r2, [pc, #40]	@ 80025034 <procStatRemover+0x68>
80025008:	e51b3008 	ldr	r3, [fp, #-8]
8002500c:	e283300c 	add	r3, r3, #12
80025010:	e1a03103 	lsl	r3, r3, #2
80025014:	e0823003 	add	r3, r2, r3
80025018:	e3a02000 	mov	r2, #0
8002501c:	e5832004 	str	r2, [r3, #4]
80025020:	e59f000c 	ldr	r0, [pc, #12]	@ 80025034 <procStatRemover+0x68>
80025024:	eb0005e5 	bl	800267c0 <release>
80025028:	e1a00000 	nop			@ (mov r0, r0)
8002502c:	e24bd004 	sub	sp, fp, #4
80025030:	e8bd8800 	pop	{fp, pc}
80025034:	800ae82c 	.word	0x800ae82c
80025038:	80029dd0 	.word	0x80029dd0

8002503c <hold_lottery>:
8002503c:	e92d4800 	push	{fp, lr}
80025040:	e28db004 	add	fp, sp, #4
80025044:	e24dd020 	sub	sp, sp, #32
80025048:	e50b0020 	str	r0, [fp, #-32]	@ 0xffffffe0
8002504c:	ebffffa5 	bl	80024ee8 <rand>
80025050:	e50b0010 	str	r0, [fp, #-16]
80025054:	e51b2020 	ldr	r2, [fp, #-32]	@ 0xffffffe0
80025058:	e51b3010 	ldr	r3, [fp, #-16]
8002505c:	e1a01002 	mov	r1, r2
80025060:	e1a00003 	mov	r0, r3
80025064:	eb001236 	bl	80029944 <__aeabi_uidivmod>
80025068:	e1a03001 	mov	r3, r1
8002506c:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
80025070:	e3a03000 	mov	r3, #0
80025074:	e50b3008 	str	r3, [fp, #-8]
80025078:	e59f3164 	ldr	r3, [pc, #356]	@ 800251e4 <hold_lottery+0x1a8>
8002507c:	e50b300c 	str	r3, [fp, #-12]
80025080:	ea00004f 	b	800251c4 <hold_lottery+0x188>
80025084:	e51b300c 	ldr	r3, [fp, #-12]
80025088:	e5d3300c 	ldrb	r3, [r3, #12]
8002508c:	e3530003 	cmp	r3, #3
80025090:	1a000047 	bne	800251b4 <hold_lottery+0x178>
80025094:	e51b300c 	ldr	r3, [fp, #-12]
80025098:	e59f2144 	ldr	r2, [pc, #324]	@ 800251e4 <hold_lottery+0x1a8>
8002509c:	e0433002 	sub	r3, r3, r2
800250a0:	e1a01143 	asr	r1, r3, #2
800250a4:	e1a03001 	mov	r3, r1
800250a8:	e1a03283 	lsl	r3, r3, #5
800250ac:	e0433001 	sub	r3, r3, r1
800250b0:	e1a03283 	lsl	r3, r3, #5
800250b4:	e0833001 	add	r3, r3, r1
800250b8:	e1a02783 	lsl	r2, r3, #15
800250bc:	e0422003 	sub	r2, r2, r3
800250c0:	e1a02282 	lsl	r2, r2, #5
800250c4:	e0822001 	add	r2, r2, r1
800250c8:	e50b2018 	str	r2, [fp, #-24]	@ 0xffffffe8
800250cc:	e59f2114 	ldr	r2, [pc, #276]	@ 800251e8 <hold_lottery+0x1ac>
800250d0:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
800250d4:	e283308c 	add	r3, r3, #140	@ 0x8c
800250d8:	e1a03103 	lsl	r3, r3, #2
800250dc:	e0823003 	add	r3, r2, r3
800250e0:	e5933004 	ldr	r3, [r3, #4]
800250e4:	e51b2008 	ldr	r2, [fp, #-8]
800250e8:	e0823003 	add	r3, r2, r3
800250ec:	e50b3008 	str	r3, [fp, #-8]
800250f0:	e59f20f0 	ldr	r2, [pc, #240]	@ 800251e8 <hold_lottery+0x1ac>
800250f4:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
800250f8:	e2833f43 	add	r3, r3, #268	@ 0x10c
800250fc:	e1a03103 	lsl	r3, r3, #2
80025100:	e0823003 	add	r3, r2, r3
80025104:	e5933004 	ldr	r3, [r3, #4]
80025108:	e3530000 	cmp	r3, #0
8002510c:	da000015 	ble	80025168 <hold_lottery+0x12c>
80025110:	e59f20d0 	ldr	r2, [pc, #208]	@ 800251e8 <hold_lottery+0x1ac>
80025114:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80025118:	e283308c 	add	r3, r3, #140	@ 0x8c
8002511c:	e1a03103 	lsl	r3, r3, #2
80025120:	e0823003 	add	r3, r2, r3
80025124:	e5933004 	ldr	r3, [r3, #4]
80025128:	e51b2008 	ldr	r2, [fp, #-8]
8002512c:	e0823003 	add	r3, r2, r3
80025130:	e50b3008 	str	r3, [fp, #-8]
80025134:	e59f20ac 	ldr	r2, [pc, #172]	@ 800251e8 <hold_lottery+0x1ac>
80025138:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
8002513c:	e2833f43 	add	r3, r3, #268	@ 0x10c
80025140:	e1a03103 	lsl	r3, r3, #2
80025144:	e0823003 	add	r3, r2, r3
80025148:	e5933004 	ldr	r3, [r3, #4]
8002514c:	e2432001 	sub	r2, r3, #1
80025150:	e59f1090 	ldr	r1, [pc, #144]	@ 800251e8 <hold_lottery+0x1ac>
80025154:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80025158:	e2833f43 	add	r3, r3, #268	@ 0x10c
8002515c:	e1a03103 	lsl	r3, r3, #2
80025160:	e0813003 	add	r3, r1, r3
80025164:	e5832004 	str	r2, [r3, #4]
80025168:	e51b3008 	ldr	r3, [fp, #-8]
8002516c:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
80025170:	e1520003 	cmp	r2, r3
80025174:	2a00000f 	bcs	800251b8 <hold_lottery+0x17c>
80025178:	e59f2068 	ldr	r2, [pc, #104]	@ 800251e8 <hold_lottery+0x1ac>
8002517c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80025180:	e28330cc 	add	r3, r3, #204	@ 0xcc
80025184:	e1a03103 	lsl	r3, r3, #2
80025188:	e0823003 	add	r3, r2, r3
8002518c:	e5933004 	ldr	r3, [r3, #4]
80025190:	e2832001 	add	r2, r3, #1
80025194:	e59f104c 	ldr	r1, [pc, #76]	@ 800251e8 <hold_lottery+0x1ac>
80025198:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
8002519c:	e28330cc 	add	r3, r3, #204	@ 0xcc
800251a0:	e1a03103 	lsl	r3, r3, #2
800251a4:	e0813003 	add	r3, r1, r3
800251a8:	e5832004 	str	r2, [r3, #4]
800251ac:	e51b300c 	ldr	r3, [fp, #-12]
800251b0:	ea000008 	b	800251d8 <hold_lottery+0x19c>
800251b4:	e1a00000 	nop			@ (mov r0, r0)
800251b8:	e51b300c 	ldr	r3, [fp, #-12]
800251bc:	e2833084 	add	r3, r3, #132	@ 0x84
800251c0:	e50b300c 	str	r3, [fp, #-12]
800251c4:	e51b300c 	ldr	r3, [fp, #-12]
800251c8:	e59f201c 	ldr	r2, [pc, #28]	@ 800251ec <hold_lottery+0x1b0>
800251cc:	e1530002 	cmp	r3, r2
800251d0:	3affffab 	bcc	80025084 <hold_lottery+0x48>
800251d4:	e3a03000 	mov	r3, #0
800251d8:	e1a00003 	mov	r0, r3
800251dc:	e24bd004 	sub	sp, fp, #4
800251e0:	e8bd8800 	pop	{fp, pc}
800251e4:	800aed94 	.word	0x800aed94
800251e8:	800ae82c 	.word	0x800ae82c
800251ec:	800b0e94 	.word	0x800b0e94

800251f0 <lottery>:
800251f0:	e92d4800 	push	{fp, lr}
800251f4:	e28db004 	add	fp, sp, #4
800251f8:	e24dd010 	sub	sp, sp, #16
800251fc:	e3a03000 	mov	r3, #0
80025200:	e50b300c 	str	r3, [fp, #-12]
80025204:	e59f0264 	ldr	r0, [pc, #612]	@ 80025470 <lottery+0x280>
80025208:	eb000561 	bl	80026794 <acquire>
8002520c:	e59f3260 	ldr	r3, [pc, #608]	@ 80025474 <lottery+0x284>
80025210:	e50b3008 	str	r3, [fp, #-8]
80025214:	ea00007c 	b	8002540c <lottery+0x21c>
80025218:	e51b3008 	ldr	r3, [fp, #-8]
8002521c:	e5d3300c 	ldrb	r3, [r3, #12]
80025220:	e3530003 	cmp	r3, #3
80025224:	1a000059 	bne	80025390 <lottery+0x1a0>
80025228:	e51b3008 	ldr	r3, [fp, #-8]
8002522c:	e5930010 	ldr	r0, [r3, #16]
80025230:	e51b3008 	ldr	r3, [fp, #-8]
80025234:	e59f2238 	ldr	r2, [pc, #568]	@ 80025474 <lottery+0x284>
80025238:	e0433002 	sub	r3, r3, r2
8002523c:	e1a01143 	asr	r1, r3, #2
80025240:	e1a03001 	mov	r3, r1
80025244:	e1a03283 	lsl	r3, r3, #5
80025248:	e0433001 	sub	r3, r3, r1
8002524c:	e1a03283 	lsl	r3, r3, #5
80025250:	e0833001 	add	r3, r3, r1
80025254:	e1a02783 	lsl	r2, r3, #15
80025258:	e0422003 	sub	r2, r2, r3
8002525c:	e1a02282 	lsl	r2, r2, #5
80025260:	e0822001 	add	r2, r2, r1
80025264:	e1a03002 	mov	r3, r2
80025268:	e59f2200 	ldr	r2, [pc, #512]	@ 80025470 <lottery+0x280>
8002526c:	e283308c 	add	r3, r3, #140	@ 0x8c
80025270:	e1a03103 	lsl	r3, r3, #2
80025274:	e0823003 	add	r3, r2, r3
80025278:	e5933004 	ldr	r3, [r3, #4]
8002527c:	e1a02003 	mov	r2, r3
80025280:	e1a01000 	mov	r1, r0
80025284:	e59f01ec 	ldr	r0, [pc, #492]	@ 80025478 <lottery+0x288>
80025288:	ebfff182 	bl	80021898 <cprintf>
8002528c:	e51b3008 	ldr	r3, [fp, #-8]
80025290:	e59f21dc 	ldr	r2, [pc, #476]	@ 80025474 <lottery+0x284>
80025294:	e0433002 	sub	r3, r3, r2
80025298:	e1a01143 	asr	r1, r3, #2
8002529c:	e1a03001 	mov	r3, r1
800252a0:	e1a03283 	lsl	r3, r3, #5
800252a4:	e0433001 	sub	r3, r3, r1
800252a8:	e1a03283 	lsl	r3, r3, #5
800252ac:	e0833001 	add	r3, r3, r1
800252b0:	e1a02783 	lsl	r2, r3, #15
800252b4:	e0422003 	sub	r2, r2, r3
800252b8:	e1a02282 	lsl	r2, r2, #5
800252bc:	e0822001 	add	r2, r2, r1
800252c0:	e1a03002 	mov	r3, r2
800252c4:	e59f21a4 	ldr	r2, [pc, #420]	@ 80025470 <lottery+0x280>
800252c8:	e283308c 	add	r3, r3, #140	@ 0x8c
800252cc:	e1a03103 	lsl	r3, r3, #2
800252d0:	e0823003 	add	r3, r2, r3
800252d4:	e5933004 	ldr	r3, [r3, #4]
800252d8:	e51b200c 	ldr	r2, [fp, #-12]
800252dc:	e0823003 	add	r3, r2, r3
800252e0:	e50b300c 	str	r3, [fp, #-12]
800252e4:	e51b3008 	ldr	r3, [fp, #-8]
800252e8:	e59f2184 	ldr	r2, [pc, #388]	@ 80025474 <lottery+0x284>
800252ec:	e0433002 	sub	r3, r3, r2
800252f0:	e1a01143 	asr	r1, r3, #2
800252f4:	e1a03001 	mov	r3, r1
800252f8:	e1a03283 	lsl	r3, r3, #5
800252fc:	e0433001 	sub	r3, r3, r1
80025300:	e1a03283 	lsl	r3, r3, #5
80025304:	e0833001 	add	r3, r3, r1
80025308:	e1a02783 	lsl	r2, r3, #15
8002530c:	e0422003 	sub	r2, r2, r3
80025310:	e1a02282 	lsl	r2, r2, #5
80025314:	e0822001 	add	r2, r2, r1
80025318:	e1a03002 	mov	r3, r2
8002531c:	e59f214c 	ldr	r2, [pc, #332]	@ 80025470 <lottery+0x280>
80025320:	e2833f43 	add	r3, r3, #268	@ 0x10c
80025324:	e1a03103 	lsl	r3, r3, #2
80025328:	e0823003 	add	r3, r2, r3
8002532c:	e5933004 	ldr	r3, [r3, #4]
80025330:	e3530000 	cmp	r3, #0
80025334:	da000015 	ble	80025390 <lottery+0x1a0>
80025338:	e51b3008 	ldr	r3, [fp, #-8]
8002533c:	e59f2130 	ldr	r2, [pc, #304]	@ 80025474 <lottery+0x284>
80025340:	e0433002 	sub	r3, r3, r2
80025344:	e1a01143 	asr	r1, r3, #2
80025348:	e1a03001 	mov	r3, r1
8002534c:	e1a03283 	lsl	r3, r3, #5
80025350:	e0433001 	sub	r3, r3, r1
80025354:	e1a03283 	lsl	r3, r3, #5
80025358:	e0833001 	add	r3, r3, r1
8002535c:	e1a02783 	lsl	r2, r3, #15
80025360:	e0422003 	sub	r2, r2, r3
80025364:	e1a02282 	lsl	r2, r2, #5
80025368:	e0822001 	add	r2, r2, r1
8002536c:	e1a03002 	mov	r3, r2
80025370:	e59f20f8 	ldr	r2, [pc, #248]	@ 80025470 <lottery+0x280>
80025374:	e283308c 	add	r3, r3, #140	@ 0x8c
80025378:	e1a03103 	lsl	r3, r3, #2
8002537c:	e0823003 	add	r3, r2, r3
80025380:	e5933004 	ldr	r3, [r3, #4]
80025384:	e51b200c 	ldr	r2, [fp, #-12]
80025388:	e0823003 	add	r3, r2, r3
8002538c:	e50b300c 	str	r3, [fp, #-12]
80025390:	e51b3008 	ldr	r3, [fp, #-8]
80025394:	e5d3300c 	ldrb	r3, [r3, #12]
80025398:	e3530002 	cmp	r3, #2
8002539c:	1a000017 	bne	80025400 <lottery+0x210>
800253a0:	e51b3008 	ldr	r3, [fp, #-8]
800253a4:	e59f20c8 	ldr	r2, [pc, #200]	@ 80025474 <lottery+0x284>
800253a8:	e0433002 	sub	r3, r3, r2
800253ac:	e1a01143 	asr	r1, r3, #2
800253b0:	e1a03001 	mov	r3, r1
800253b4:	e1a03283 	lsl	r3, r3, #5
800253b8:	e0433001 	sub	r3, r3, r1
800253bc:	e1a03283 	lsl	r3, r3, #5
800253c0:	e0833001 	add	r3, r3, r1
800253c4:	e1a02783 	lsl	r2, r3, #15
800253c8:	e0422003 	sub	r2, r2, r3
800253cc:	e1a02282 	lsl	r2, r2, #5
800253d0:	e0822001 	add	r2, r2, r1
800253d4:	e59f1094 	ldr	r1, [pc, #148]	@ 80025470 <lottery+0x280>
800253d8:	e2823f43 	add	r3, r2, #268	@ 0x10c
800253dc:	e1a03103 	lsl	r3, r3, #2
800253e0:	e0813003 	add	r3, r1, r3
800253e4:	e5933004 	ldr	r3, [r3, #4]
800253e8:	e2831001 	add	r1, r3, #1
800253ec:	e59f007c 	ldr	r0, [pc, #124]	@ 80025470 <lottery+0x280>
800253f0:	e2823f43 	add	r3, r2, #268	@ 0x10c
800253f4:	e1a03103 	lsl	r3, r3, #2
800253f8:	e0803003 	add	r3, r0, r3
800253fc:	e5831004 	str	r1, [r3, #4]
80025400:	e51b3008 	ldr	r3, [fp, #-8]
80025404:	e2833084 	add	r3, r3, #132	@ 0x84
80025408:	e50b3008 	str	r3, [fp, #-8]
8002540c:	e51b3008 	ldr	r3, [fp, #-8]
80025410:	e59f2064 	ldr	r2, [pc, #100]	@ 8002547c <lottery+0x28c>
80025414:	e1530002 	cmp	r3, r2
80025418:	3affff7e 	bcc	80025218 <lottery+0x28>
8002541c:	e51b300c 	ldr	r3, [fp, #-12]
80025420:	e3530000 	cmp	r3, #0
80025424:	ca000003 	bgt	80025438 <lottery+0x248>
80025428:	e59f0040 	ldr	r0, [pc, #64]	@ 80025470 <lottery+0x280>
8002542c:	eb0004e3 	bl	800267c0 <release>
80025430:	e3a03000 	mov	r3, #0
80025434:	ea00000a 	b	80025464 <lottery+0x274>
80025438:	e51b000c 	ldr	r0, [fp, #-12]
8002543c:	ebfffefe 	bl	8002503c <hold_lottery>
80025440:	e50b0010 	str	r0, [fp, #-16]
80025444:	e51b3010 	ldr	r3, [fp, #-16]
80025448:	e5933010 	ldr	r3, [r3, #16]
8002544c:	e1a01003 	mov	r1, r3
80025450:	e59f0028 	ldr	r0, [pc, #40]	@ 80025480 <lottery+0x290>
80025454:	ebfff10f 	bl	80021898 <cprintf>
80025458:	e59f0010 	ldr	r0, [pc, #16]	@ 80025470 <lottery+0x280>
8002545c:	eb0004d7 	bl	800267c0 <release>
80025460:	e51b3010 	ldr	r3, [fp, #-16]
80025464:	e1a00003 	mov	r0, r3
80025468:	e24bd004 	sub	sp, fp, #4
8002546c:	e8bd8800 	pop	{fp, pc}
80025470:	800ae82c 	.word	0x800ae82c
80025474:	800aed94 	.word	0x800aed94
80025478:	80029dec 	.word	0x80029dec
8002547c:	800b0e94 	.word	0x800b0e94
80025480:	80029e08 	.word	0x80029e08

80025484 <allocproc>:
80025484:	e92d4800 	push	{fp, lr}
80025488:	e28db004 	add	fp, sp, #4
8002548c:	e24dd018 	sub	sp, sp, #24
80025490:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
80025494:	e59f02b8 	ldr	r0, [pc, #696]	@ 80025754 <allocproc+0x2d0>
80025498:	eb0004bd 	bl	80026794 <acquire>
8002549c:	e59f32b4 	ldr	r3, [pc, #692]	@ 80025758 <allocproc+0x2d4>
800254a0:	e50b3008 	str	r3, [fp, #-8]
800254a4:	ea000006 	b	800254c4 <allocproc+0x40>
800254a8:	e51b3008 	ldr	r3, [fp, #-8]
800254ac:	e5d3300c 	ldrb	r3, [r3, #12]
800254b0:	e3530000 	cmp	r3, #0
800254b4:	0a00000a 	beq	800254e4 <allocproc+0x60>
800254b8:	e51b3008 	ldr	r3, [fp, #-8]
800254bc:	e2833084 	add	r3, r3, #132	@ 0x84
800254c0:	e50b3008 	str	r3, [fp, #-8]
800254c4:	e51b3008 	ldr	r3, [fp, #-8]
800254c8:	e59f228c 	ldr	r2, [pc, #652]	@ 8002575c <allocproc+0x2d8>
800254cc:	e1530002 	cmp	r3, r2
800254d0:	3afffff4 	bcc	800254a8 <allocproc+0x24>
800254d4:	e59f0278 	ldr	r0, [pc, #632]	@ 80025754 <allocproc+0x2d0>
800254d8:	eb0004b8 	bl	800267c0 <release>
800254dc:	e3a03000 	mov	r3, #0
800254e0:	ea000098 	b	80025748 <allocproc+0x2c4>
800254e4:	e1a00000 	nop			@ (mov r0, r0)
800254e8:	e51b3008 	ldr	r3, [fp, #-8]
800254ec:	e3a02001 	mov	r2, #1
800254f0:	e5c3200c 	strb	r2, [r3, #12]
800254f4:	e59f3264 	ldr	r3, [pc, #612]	@ 80025760 <allocproc+0x2dc>
800254f8:	e5933000 	ldr	r3, [r3]
800254fc:	e2832001 	add	r2, r3, #1
80025500:	e59f1258 	ldr	r1, [pc, #600]	@ 80025760 <allocproc+0x2dc>
80025504:	e5812000 	str	r2, [r1]
80025508:	e51b2008 	ldr	r2, [fp, #-8]
8002550c:	e5823010 	str	r3, [r2, #16]
80025510:	e51b3008 	ldr	r3, [fp, #-8]
80025514:	e3a02000 	mov	r2, #0
80025518:	e583207c 	str	r2, [r3, #124]	@ 0x7c
8002551c:	e59f0230 	ldr	r0, [pc, #560]	@ 80025754 <allocproc+0x2d0>
80025520:	eb0004a6 	bl	800267c0 <release>
80025524:	e59f0238 	ldr	r0, [pc, #568]	@ 80025764 <allocproc+0x2e0>
80025528:	eb000499 	bl	80026794 <acquire>
8002552c:	e51b3008 	ldr	r3, [fp, #-8]
80025530:	e59f2220 	ldr	r2, [pc, #544]	@ 80025758 <allocproc+0x2d4>
80025534:	e0433002 	sub	r3, r3, r2
80025538:	e1a01143 	asr	r1, r3, #2
8002553c:	e1a03001 	mov	r3, r1
80025540:	e1a03283 	lsl	r3, r3, #5
80025544:	e0433001 	sub	r3, r3, r1
80025548:	e1a03283 	lsl	r3, r3, #5
8002554c:	e0833001 	add	r3, r3, r1
80025550:	e1a02783 	lsl	r2, r3, #15
80025554:	e0422003 	sub	r2, r2, r3
80025558:	e1a02282 	lsl	r2, r2, #5
8002555c:	e0822001 	add	r2, r2, r1
80025560:	e50b200c 	str	r2, [fp, #-12]
80025564:	e59f21f8 	ldr	r2, [pc, #504]	@ 80025764 <allocproc+0x2e0>
80025568:	e51b300c 	ldr	r3, [fp, #-12]
8002556c:	e283300c 	add	r3, r3, #12
80025570:	e1a03103 	lsl	r3, r3, #2
80025574:	e0823003 	add	r3, r2, r3
80025578:	e3a02001 	mov	r2, #1
8002557c:	e5832004 	str	r2, [r3, #4]
80025580:	e51b3008 	ldr	r3, [fp, #-8]
80025584:	e5932010 	ldr	r2, [r3, #16]
80025588:	e59f11d4 	ldr	r1, [pc, #468]	@ 80025764 <allocproc+0x2e0>
8002558c:	e51b300c 	ldr	r3, [fp, #-12]
80025590:	e283304c 	add	r3, r3, #76	@ 0x4c
80025594:	e1a03103 	lsl	r3, r3, #2
80025598:	e0813003 	add	r3, r1, r3
8002559c:	e5832004 	str	r2, [r3, #4]
800255a0:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
800255a4:	e3530000 	cmp	r3, #0
800255a8:	1a000007 	bne	800255cc <allocproc+0x148>
800255ac:	e59f21b0 	ldr	r2, [pc, #432]	@ 80025764 <allocproc+0x2e0>
800255b0:	e51b300c 	ldr	r3, [fp, #-12]
800255b4:	e283308c 	add	r3, r3, #140	@ 0x8c
800255b8:	e1a03103 	lsl	r3, r3, #2
800255bc:	e0823003 	add	r3, r2, r3
800255c0:	e3a02001 	mov	r2, #1
800255c4:	e5832004 	str	r2, [r3, #4]
800255c8:	ea000013 	b	8002561c <allocproc+0x198>
800255cc:	e51b0018 	ldr	r0, [fp, #-24]	@ 0xffffffe8
800255d0:	ebfffe57 	bl	80024f34 <getIndexStat>
800255d4:	e50b0010 	str	r0, [fp, #-16]
800255d8:	e51b3010 	ldr	r3, [fp, #-16]
800255dc:	e3730001 	cmn	r3, #1
800255e0:	1a000001 	bne	800255ec <allocproc+0x168>
800255e4:	e59f017c 	ldr	r0, [pc, #380]	@ 80025768 <allocproc+0x2e4>
800255e8:	ebfff147 	bl	80021b0c <panic>
800255ec:	e59f2170 	ldr	r2, [pc, #368]	@ 80025764 <allocproc+0x2e0>
800255f0:	e51b3010 	ldr	r3, [fp, #-16]
800255f4:	e283308c 	add	r3, r3, #140	@ 0x8c
800255f8:	e1a03103 	lsl	r3, r3, #2
800255fc:	e0823003 	add	r3, r2, r3
80025600:	e5932004 	ldr	r2, [r3, #4]
80025604:	e59f1158 	ldr	r1, [pc, #344]	@ 80025764 <allocproc+0x2e0>
80025608:	e51b300c 	ldr	r3, [fp, #-12]
8002560c:	e283308c 	add	r3, r3, #140	@ 0x8c
80025610:	e1a03103 	lsl	r3, r3, #2
80025614:	e0813003 	add	r3, r1, r3
80025618:	e5832004 	str	r2, [r3, #4]
8002561c:	e59f2140 	ldr	r2, [pc, #320]	@ 80025764 <allocproc+0x2e0>
80025620:	e51b300c 	ldr	r3, [fp, #-12]
80025624:	e28330cc 	add	r3, r3, #204	@ 0xcc
80025628:	e1a03103 	lsl	r3, r3, #2
8002562c:	e0823003 	add	r3, r2, r3
80025630:	e3a02000 	mov	r2, #0
80025634:	e5832004 	str	r2, [r3, #4]
80025638:	e59f2124 	ldr	r2, [pc, #292]	@ 80025764 <allocproc+0x2e0>
8002563c:	e51b300c 	ldr	r3, [fp, #-12]
80025640:	e2833f43 	add	r3, r3, #268	@ 0x10c
80025644:	e1a03103 	lsl	r3, r3, #2
80025648:	e0823003 	add	r3, r2, r3
8002564c:	e3a02000 	mov	r2, #0
80025650:	e5832004 	str	r2, [r3, #4]
80025654:	e59f0108 	ldr	r0, [pc, #264]	@ 80025764 <allocproc+0x2e0>
80025658:	eb000458 	bl	800267c0 <release>
8002565c:	ebffeff3 	bl	80021630 <alloc_page>
80025660:	e1a02000 	mov	r2, r0
80025664:	e51b3008 	ldr	r3, [fp, #-8]
80025668:	e5832008 	str	r2, [r3, #8]
8002566c:	e51b3008 	ldr	r3, [fp, #-8]
80025670:	e5933008 	ldr	r3, [r3, #8]
80025674:	e3530000 	cmp	r3, #0
80025678:	1a000008 	bne	800256a0 <allocproc+0x21c>
8002567c:	e51b3008 	ldr	r3, [fp, #-8]
80025680:	e3a02000 	mov	r2, #0
80025684:	e5c3200c 	strb	r2, [r3, #12]
80025688:	e51b3008 	ldr	r3, [fp, #-8]
8002568c:	e5933010 	ldr	r3, [r3, #16]
80025690:	e1a00003 	mov	r0, r3
80025694:	ebfffe4c 	bl	80024fcc <procStatRemover>
80025698:	e3a03000 	mov	r3, #0
8002569c:	ea000029 	b	80025748 <allocproc+0x2c4>
800256a0:	e51b3008 	ldr	r3, [fp, #-8]
800256a4:	e5933008 	ldr	r3, [r3, #8]
800256a8:	e2833a01 	add	r3, r3, #4096	@ 0x1000
800256ac:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
800256b0:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
800256b4:	e2433048 	sub	r3, r3, #72	@ 0x48
800256b8:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
800256bc:	e51b3008 	ldr	r3, [fp, #-8]
800256c0:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
800256c4:	e5832018 	str	r2, [r3, #24]
800256c8:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
800256cc:	e2433004 	sub	r3, r3, #4
800256d0:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
800256d4:	e59f2090 	ldr	r2, [pc, #144]	@ 8002576c <allocproc+0x2e8>
800256d8:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
800256dc:	e5832000 	str	r2, [r3]
800256e0:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
800256e4:	e2433004 	sub	r3, r3, #4
800256e8:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
800256ec:	e51b3008 	ldr	r3, [fp, #-8]
800256f0:	e5933008 	ldr	r3, [r3, #8]
800256f4:	e2832a01 	add	r2, r3, #4096	@ 0x1000
800256f8:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
800256fc:	e5832000 	str	r2, [r3]
80025700:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
80025704:	e2433028 	sub	r3, r3, #40	@ 0x28
80025708:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
8002570c:	e51b3008 	ldr	r3, [fp, #-8]
80025710:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
80025714:	e583201c 	str	r2, [r3, #28]
80025718:	e51b3008 	ldr	r3, [fp, #-8]
8002571c:	e593301c 	ldr	r3, [r3, #28]
80025720:	e3a02028 	mov	r2, #40	@ 0x28
80025724:	e3a01000 	mov	r1, #0
80025728:	e1a00003 	mov	r0, r3
8002572c:	ebffea33 	bl	80020000 <memset>
80025730:	e59f2038 	ldr	r2, [pc, #56]	@ 80025770 <allocproc+0x2ec>
80025734:	e51b3008 	ldr	r3, [fp, #-8]
80025738:	e593301c 	ldr	r3, [r3, #28]
8002573c:	e2822004 	add	r2, r2, #4
80025740:	e5832024 	str	r2, [r3, #36]	@ 0x24
80025744:	e51b3008 	ldr	r3, [fp, #-8]
80025748:	e1a00003 	mov	r0, r3
8002574c:	e24bd004 	sub	sp, fp, #4
80025750:	e8bd8800 	pop	{fp, pc}
80025754:	800aed60 	.word	0x800aed60
80025758:	800aed94 	.word	0x800aed94
8002575c:	800b0e94 	.word	0x800b0e94
80025760:	8002b014 	.word	0x8002b014
80025764:	800ae82c 	.word	0x800ae82c
80025768:	80029e1c 	.word	0x80029e1c
8002576c:	80027f0c 	.word	0x80027f0c
80025770:	8002610c 	.word	0x8002610c

80025774 <error_init>:
80025774:	e92d4800 	push	{fp, lr}
80025778:	e28db004 	add	fp, sp, #4
8002577c:	e59f0000 	ldr	r0, [pc]	@ 80025784 <error_init+0x10>
80025780:	ebfff0e1 	bl	80021b0c <panic>
80025784:	80029e40 	.word	0x80029e40

80025788 <userinit>:
80025788:	e92d4810 	push	{r4, fp, lr}
8002578c:	e28db008 	add	fp, sp, #8
80025790:	e24dd00c 	sub	sp, sp, #12
80025794:	e3a00000 	mov	r0, #0
80025798:	ebffff39 	bl	80025484 <allocproc>
8002579c:	e50b0010 	str	r0, [fp, #-16]
800257a0:	e59f2100 	ldr	r2, [pc, #256]	@ 800258a8 <userinit+0x120>
800257a4:	e51b3010 	ldr	r3, [fp, #-16]
800257a8:	e5823000 	str	r3, [r2]
800257ac:	eb000bee 	bl	8002876c <kpt_alloc>
800257b0:	e1a02000 	mov	r2, r0
800257b4:	e51b3010 	ldr	r3, [fp, #-16]
800257b8:	e5832004 	str	r2, [r3, #4]
800257bc:	e51b3010 	ldr	r3, [fp, #-16]
800257c0:	e5933004 	ldr	r3, [r3, #4]
800257c4:	e3530000 	cmp	r3, #0
800257c8:	1a000001 	bne	800257d4 <userinit+0x4c>
800257cc:	e59f00d8 	ldr	r0, [pc, #216]	@ 800258ac <userinit+0x124>
800257d0:	ebfff0cd 	bl	80021b0c <panic>
800257d4:	e51b3010 	ldr	r3, [fp, #-16]
800257d8:	e5933004 	ldr	r3, [r3, #4]
800257dc:	e59f20cc 	ldr	r2, [pc, #204]	@ 800258b0 <userinit+0x128>
800257e0:	e59f10cc 	ldr	r1, [pc, #204]	@ 800258b4 <userinit+0x12c>
800257e4:	e1a00003 	mov	r0, r3
800257e8:	eb000c9d 	bl	80028a64 <inituvm>
800257ec:	e51b3010 	ldr	r3, [fp, #-16]
800257f0:	e3a02a01 	mov	r2, #4096	@ 0x1000
800257f4:	e5832000 	str	r2, [r3]
800257f8:	e51b3010 	ldr	r3, [fp, #-16]
800257fc:	e5933018 	ldr	r3, [r3, #24]
80025800:	e3a02048 	mov	r2, #72	@ 0x48
80025804:	e3a01000 	mov	r1, #0
80025808:	e1a00003 	mov	r0, r3
8002580c:	ebffe9fb 	bl	80020000 <memset>
80025810:	e51b3010 	ldr	r3, [fp, #-16]
80025814:	e5933018 	ldr	r3, [r3, #24]
80025818:	e59f2098 	ldr	r2, [pc, #152]	@ 800258b8 <userinit+0x130>
8002581c:	e5832008 	str	r2, [r3, #8]
80025820:	e51b3010 	ldr	r3, [fp, #-16]
80025824:	e5934018 	ldr	r4, [r3, #24]
80025828:	ebffeb60 	bl	800205b0 <spsr_usr>
8002582c:	e1a03000 	mov	r3, r0
80025830:	e584300c 	str	r3, [r4, #12]
80025834:	e51b3010 	ldr	r3, [fp, #-16]
80025838:	e5933018 	ldr	r3, [r3, #24]
8002583c:	e3a02a01 	mov	r2, #4096	@ 0x1000
80025840:	e5832000 	str	r2, [r3]
80025844:	e51b3010 	ldr	r3, [fp, #-16]
80025848:	e5933018 	ldr	r3, [r3, #24]
8002584c:	e3a02000 	mov	r2, #0
80025850:	e5832004 	str	r2, [r3, #4]
80025854:	e51b3010 	ldr	r3, [fp, #-16]
80025858:	e5933018 	ldr	r3, [r3, #24]
8002585c:	e3a02000 	mov	r2, #0
80025860:	e5832044 	str	r2, [r3, #68]	@ 0x44
80025864:	e51b3010 	ldr	r3, [fp, #-16]
80025868:	e283306c 	add	r3, r3, #108	@ 0x6c
8002586c:	e3a02010 	mov	r2, #16
80025870:	e59f1044 	ldr	r1, [pc, #68]	@ 800258bc <userinit+0x134>
80025874:	e1a00003 	mov	r0, r3
80025878:	ebffeaf4 	bl	80020450 <safestrcpy>
8002587c:	e59f003c 	ldr	r0, [pc, #60]	@ 800258c0 <userinit+0x138>
80025880:	ebfffa41 	bl	8002418c <namei>
80025884:	e1a02000 	mov	r2, r0
80025888:	e51b3010 	ldr	r3, [fp, #-16]
8002588c:	e5832068 	str	r2, [r3, #104]	@ 0x68
80025890:	e51b3010 	ldr	r3, [fp, #-16]
80025894:	e3a02003 	mov	r2, #3
80025898:	e5c3200c 	strb	r2, [r3, #12]
8002589c:	e1a00000 	nop			@ (mov r0, r0)
800258a0:	e24bd008 	sub	sp, fp, #8
800258a4:	e8bd8810 	pop	{r4, fp, pc}
800258a8:	800b0e94 	.word	0x800b0e94
800258ac:	80029e60 	.word	0x80029e60
800258b0:	00000034 	.word	0x00000034
800258b4:	8002b0b0 	.word	0x8002b0b0
800258b8:	80025774 	.word	0x80025774
800258bc:	80029e7c 	.word	0x80029e7c
800258c0:	80029e88 	.word	0x80029e88

800258c4 <growproc>:
800258c4:	e92d4800 	push	{fp, lr}
800258c8:	e28db004 	add	fp, sp, #4
800258cc:	e24dd010 	sub	sp, sp, #16
800258d0:	e50b0010 	str	r0, [fp, #-16]
800258d4:	e59f30d0 	ldr	r3, [pc, #208]	@ 800259ac <growproc+0xe8>
800258d8:	e5933000 	ldr	r3, [r3]
800258dc:	e5933000 	ldr	r3, [r3]
800258e0:	e50b3008 	str	r3, [fp, #-8]
800258e4:	e51b3010 	ldr	r3, [fp, #-16]
800258e8:	e3530000 	cmp	r3, #0
800258ec:	da00000f 	ble	80025930 <growproc+0x6c>
800258f0:	e59f30b4 	ldr	r3, [pc, #180]	@ 800259ac <growproc+0xe8>
800258f4:	e5933000 	ldr	r3, [r3]
800258f8:	e5930004 	ldr	r0, [r3, #4]
800258fc:	e51b2010 	ldr	r2, [fp, #-16]
80025900:	e51b3008 	ldr	r3, [fp, #-8]
80025904:	e0823003 	add	r3, r2, r3
80025908:	e1a02003 	mov	r2, r3
8002590c:	e51b1008 	ldr	r1, [fp, #-8]
80025910:	eb000cc1 	bl	80028c1c <allocuvm>
80025914:	e1a03000 	mov	r3, r0
80025918:	e50b3008 	str	r3, [fp, #-8]
8002591c:	e51b3008 	ldr	r3, [fp, #-8]
80025920:	e3530000 	cmp	r3, #0
80025924:	1a000014 	bne	8002597c <growproc+0xb8>
80025928:	e3e03000 	mvn	r3, #0
8002592c:	ea00001b 	b	800259a0 <growproc+0xdc>
80025930:	e51b3010 	ldr	r3, [fp, #-16]
80025934:	e3530000 	cmp	r3, #0
80025938:	aa00000f 	bge	8002597c <growproc+0xb8>
8002593c:	e59f3068 	ldr	r3, [pc, #104]	@ 800259ac <growproc+0xe8>
80025940:	e5933000 	ldr	r3, [r3]
80025944:	e5930004 	ldr	r0, [r3, #4]
80025948:	e51b2010 	ldr	r2, [fp, #-16]
8002594c:	e51b3008 	ldr	r3, [fp, #-8]
80025950:	e0823003 	add	r3, r2, r3
80025954:	e1a02003 	mov	r2, r3
80025958:	e51b1008 	ldr	r1, [fp, #-8]
8002595c:	eb000ced 	bl	80028d18 <deallocuvm>
80025960:	e1a03000 	mov	r3, r0
80025964:	e50b3008 	str	r3, [fp, #-8]
80025968:	e51b3008 	ldr	r3, [fp, #-8]
8002596c:	e3530000 	cmp	r3, #0
80025970:	1a000001 	bne	8002597c <growproc+0xb8>
80025974:	e3e03000 	mvn	r3, #0
80025978:	ea000008 	b	800259a0 <growproc+0xdc>
8002597c:	e59f3028 	ldr	r3, [pc, #40]	@ 800259ac <growproc+0xe8>
80025980:	e5933000 	ldr	r3, [r3]
80025984:	e51b2008 	ldr	r2, [fp, #-8]
80025988:	e5832000 	str	r2, [r3]
8002598c:	e59f3018 	ldr	r3, [pc, #24]	@ 800259ac <growproc+0xe8>
80025990:	e5933000 	ldr	r3, [r3]
80025994:	e1a00003 	mov	r0, r3
80025998:	eb000c1a 	bl	80028a08 <switchuvm>
8002599c:	e3a03000 	mov	r3, #0
800259a0:	e1a00003 	mov	r0, r3
800259a4:	e24bd004 	sub	sp, fp, #4
800259a8:	e8bd8800 	pop	{fp, pc}
800259ac:	800b0e98 	.word	0x800b0e98

800259b0 <fork>:
800259b0:	e92d4800 	push	{fp, lr}
800259b4:	e28db004 	add	fp, sp, #4
800259b8:	e24dd010 	sub	sp, sp, #16
800259bc:	e59f31d8 	ldr	r3, [pc, #472]	@ 80025b9c <fork+0x1ec>
800259c0:	e5933000 	ldr	r3, [r3]
800259c4:	e5933010 	ldr	r3, [r3, #16]
800259c8:	e1a00003 	mov	r0, r3
800259cc:	ebfffeac 	bl	80025484 <allocproc>
800259d0:	e50b000c 	str	r0, [fp, #-12]
800259d4:	e51b300c 	ldr	r3, [fp, #-12]
800259d8:	e3530000 	cmp	r3, #0
800259dc:	1a000001 	bne	800259e8 <fork+0x38>
800259e0:	e3e03000 	mvn	r3, #0
800259e4:	ea000069 	b	80025b90 <fork+0x1e0>
800259e8:	e59f31ac 	ldr	r3, [pc, #428]	@ 80025b9c <fork+0x1ec>
800259ec:	e5933000 	ldr	r3, [r3]
800259f0:	e5932004 	ldr	r2, [r3, #4]
800259f4:	e59f31a0 	ldr	r3, [pc, #416]	@ 80025b9c <fork+0x1ec>
800259f8:	e5933000 	ldr	r3, [r3]
800259fc:	e5933000 	ldr	r3, [r3]
80025a00:	e1a01003 	mov	r1, r3
80025a04:	e1a00002 	mov	r0, r2
80025a08:	eb000d51 	bl	80028f54 <copyuvm>
80025a0c:	e1a02000 	mov	r2, r0
80025a10:	e51b300c 	ldr	r3, [fp, #-12]
80025a14:	e5832004 	str	r2, [r3, #4]
80025a18:	e51b300c 	ldr	r3, [fp, #-12]
80025a1c:	e5933004 	ldr	r3, [r3, #4]
80025a20:	e3530000 	cmp	r3, #0
80025a24:	1a00000f 	bne	80025a68 <fork+0xb8>
80025a28:	e51b300c 	ldr	r3, [fp, #-12]
80025a2c:	e5933008 	ldr	r3, [r3, #8]
80025a30:	e1a00003 	mov	r0, r3
80025a34:	ebffeef3 	bl	80021608 <free_page>
80025a38:	e51b300c 	ldr	r3, [fp, #-12]
80025a3c:	e3a02000 	mov	r2, #0
80025a40:	e5832008 	str	r2, [r3, #8]
80025a44:	e51b300c 	ldr	r3, [fp, #-12]
80025a48:	e3a02000 	mov	r2, #0
80025a4c:	e5c3200c 	strb	r2, [r3, #12]
80025a50:	e51b300c 	ldr	r3, [fp, #-12]
80025a54:	e5933010 	ldr	r3, [r3, #16]
80025a58:	e1a00003 	mov	r0, r3
80025a5c:	ebfffd5a 	bl	80024fcc <procStatRemover>
80025a60:	e3e03000 	mvn	r3, #0
80025a64:	ea000049 	b	80025b90 <fork+0x1e0>
80025a68:	e59f312c 	ldr	r3, [pc, #300]	@ 80025b9c <fork+0x1ec>
80025a6c:	e5933000 	ldr	r3, [r3]
80025a70:	e5932000 	ldr	r2, [r3]
80025a74:	e51b300c 	ldr	r3, [fp, #-12]
80025a78:	e5832000 	str	r2, [r3]
80025a7c:	e59f3118 	ldr	r3, [pc, #280]	@ 80025b9c <fork+0x1ec>
80025a80:	e5932000 	ldr	r2, [r3]
80025a84:	e51b300c 	ldr	r3, [fp, #-12]
80025a88:	e5832014 	str	r2, [r3, #20]
80025a8c:	e59f3108 	ldr	r3, [pc, #264]	@ 80025b9c <fork+0x1ec>
80025a90:	e5933000 	ldr	r3, [r3]
80025a94:	e5932018 	ldr	r2, [r3, #24]
80025a98:	e51b300c 	ldr	r3, [fp, #-12]
80025a9c:	e5933018 	ldr	r3, [r3, #24]
80025aa0:	e1a00003 	mov	r0, r3
80025aa4:	e1a01002 	mov	r1, r2
80025aa8:	e3a03048 	mov	r3, #72	@ 0x48
80025aac:	e1a02003 	mov	r2, r3
80025ab0:	ebffea03 	bl	800202c4 <memcpy>
80025ab4:	e51b300c 	ldr	r3, [fp, #-12]
80025ab8:	e5933018 	ldr	r3, [r3, #24]
80025abc:	e3a02000 	mov	r2, #0
80025ac0:	e5832010 	str	r2, [r3, #16]
80025ac4:	e3a03000 	mov	r3, #0
80025ac8:	e50b3008 	str	r3, [fp, #-8]
80025acc:	ea000015 	b	80025b28 <fork+0x178>
80025ad0:	e59f30c4 	ldr	r3, [pc, #196]	@ 80025b9c <fork+0x1ec>
80025ad4:	e5933000 	ldr	r3, [r3]
80025ad8:	e51b2008 	ldr	r2, [fp, #-8]
80025adc:	e282200a 	add	r2, r2, #10
80025ae0:	e7933102 	ldr	r3, [r3, r2, lsl #2]
80025ae4:	e3530000 	cmp	r3, #0
80025ae8:	0a00000b 	beq	80025b1c <fork+0x16c>
80025aec:	e59f30a8 	ldr	r3, [pc, #168]	@ 80025b9c <fork+0x1ec>
80025af0:	e5933000 	ldr	r3, [r3]
80025af4:	e51b2008 	ldr	r2, [fp, #-8]
80025af8:	e282200a 	add	r2, r2, #10
80025afc:	e7933102 	ldr	r3, [r3, r2, lsl #2]
80025b00:	e1a00003 	mov	r0, r3
80025b04:	ebfff2e9 	bl	800226b0 <filedup>
80025b08:	e1a01000 	mov	r1, r0
80025b0c:	e51b300c 	ldr	r3, [fp, #-12]
80025b10:	e51b2008 	ldr	r2, [fp, #-8]
80025b14:	e282200a 	add	r2, r2, #10
80025b18:	e7831102 	str	r1, [r3, r2, lsl #2]
80025b1c:	e51b3008 	ldr	r3, [fp, #-8]
80025b20:	e2833001 	add	r3, r3, #1
80025b24:	e50b3008 	str	r3, [fp, #-8]
80025b28:	e51b3008 	ldr	r3, [fp, #-8]
80025b2c:	e353000f 	cmp	r3, #15
80025b30:	daffffe6 	ble	80025ad0 <fork+0x120>
80025b34:	e59f3060 	ldr	r3, [pc, #96]	@ 80025b9c <fork+0x1ec>
80025b38:	e5933000 	ldr	r3, [r3]
80025b3c:	e5933068 	ldr	r3, [r3, #104]	@ 0x68
80025b40:	e1a00003 	mov	r0, r3
80025b44:	ebfff5ab 	bl	800231f8 <idup>
80025b48:	e1a02000 	mov	r2, r0
80025b4c:	e51b300c 	ldr	r3, [fp, #-12]
80025b50:	e5832068 	str	r2, [r3, #104]	@ 0x68
80025b54:	e51b300c 	ldr	r3, [fp, #-12]
80025b58:	e5933010 	ldr	r3, [r3, #16]
80025b5c:	e50b3010 	str	r3, [fp, #-16]
80025b60:	e51b300c 	ldr	r3, [fp, #-12]
80025b64:	e3a02003 	mov	r2, #3
80025b68:	e5c3200c 	strb	r2, [r3, #12]
80025b6c:	e51b300c 	ldr	r3, [fp, #-12]
80025b70:	e283006c 	add	r0, r3, #108	@ 0x6c
80025b74:	e59f3020 	ldr	r3, [pc, #32]	@ 80025b9c <fork+0x1ec>
80025b78:	e5933000 	ldr	r3, [r3]
80025b7c:	e283306c 	add	r3, r3, #108	@ 0x6c
80025b80:	e3a02010 	mov	r2, #16
80025b84:	e1a01003 	mov	r1, r3
80025b88:	ebffea30 	bl	80020450 <safestrcpy>
80025b8c:	e51b3010 	ldr	r3, [fp, #-16]
80025b90:	e1a00003 	mov	r0, r3
80025b94:	e24bd004 	sub	sp, fp, #4
80025b98:	e8bd8800 	pop	{fp, pc}
80025b9c:	800b0e98 	.word	0x800b0e98

80025ba0 <exit>:
80025ba0:	e92d4800 	push	{fp, lr}
80025ba4:	e28db004 	add	fp, sp, #4
80025ba8:	e24dd008 	sub	sp, sp, #8
80025bac:	e59f3158 	ldr	r3, [pc, #344]	@ 80025d0c <exit+0x16c>
80025bb0:	e5932000 	ldr	r2, [r3]
80025bb4:	e59f3154 	ldr	r3, [pc, #340]	@ 80025d10 <exit+0x170>
80025bb8:	e5933000 	ldr	r3, [r3]
80025bbc:	e1520003 	cmp	r2, r3
80025bc0:	1a000001 	bne	80025bcc <exit+0x2c>
80025bc4:	e59f0148 	ldr	r0, [pc, #328]	@ 80025d14 <exit+0x174>
80025bc8:	ebffefcf 	bl	80021b0c <panic>
80025bcc:	e3a03000 	mov	r3, #0
80025bd0:	e50b300c 	str	r3, [fp, #-12]
80025bd4:	ea000016 	b	80025c34 <exit+0x94>
80025bd8:	e59f312c 	ldr	r3, [pc, #300]	@ 80025d0c <exit+0x16c>
80025bdc:	e5933000 	ldr	r3, [r3]
80025be0:	e51b200c 	ldr	r2, [fp, #-12]
80025be4:	e282200a 	add	r2, r2, #10
80025be8:	e7933102 	ldr	r3, [r3, r2, lsl #2]
80025bec:	e3530000 	cmp	r3, #0
80025bf0:	0a00000c 	beq	80025c28 <exit+0x88>
80025bf4:	e59f3110 	ldr	r3, [pc, #272]	@ 80025d0c <exit+0x16c>
80025bf8:	e5933000 	ldr	r3, [r3]
80025bfc:	e51b200c 	ldr	r2, [fp, #-12]
80025c00:	e282200a 	add	r2, r2, #10
80025c04:	e7933102 	ldr	r3, [r3, r2, lsl #2]
80025c08:	e1a00003 	mov	r0, r3
80025c0c:	ebfff2c0 	bl	80022714 <fileclose>
80025c10:	e59f30f4 	ldr	r3, [pc, #244]	@ 80025d0c <exit+0x16c>
80025c14:	e5933000 	ldr	r3, [r3]
80025c18:	e51b200c 	ldr	r2, [fp, #-12]
80025c1c:	e282200a 	add	r2, r2, #10
80025c20:	e3a01000 	mov	r1, #0
80025c24:	e7831102 	str	r1, [r3, r2, lsl #2]
80025c28:	e51b300c 	ldr	r3, [fp, #-12]
80025c2c:	e2833001 	add	r3, r3, #1
80025c30:	e50b300c 	str	r3, [fp, #-12]
80025c34:	e51b300c 	ldr	r3, [fp, #-12]
80025c38:	e353000f 	cmp	r3, #15
80025c3c:	daffffe5 	ble	80025bd8 <exit+0x38>
80025c40:	e59f30c4 	ldr	r3, [pc, #196]	@ 80025d0c <exit+0x16c>
80025c44:	e5933000 	ldr	r3, [r3]
80025c48:	e5933068 	ldr	r3, [r3, #104]	@ 0x68
80025c4c:	e1a00003 	mov	r0, r3
80025c50:	ebfff600 	bl	80023458 <iput>
80025c54:	e59f30b0 	ldr	r3, [pc, #176]	@ 80025d0c <exit+0x16c>
80025c58:	e5933000 	ldr	r3, [r3]
80025c5c:	e3a02000 	mov	r2, #0
80025c60:	e5832068 	str	r2, [r3, #104]	@ 0x68
80025c64:	e59f00ac 	ldr	r0, [pc, #172]	@ 80025d18 <exit+0x178>
80025c68:	eb0002c9 	bl	80026794 <acquire>
80025c6c:	e59f3098 	ldr	r3, [pc, #152]	@ 80025d0c <exit+0x16c>
80025c70:	e5933000 	ldr	r3, [r3]
80025c74:	e5933014 	ldr	r3, [r3, #20]
80025c78:	e1a00003 	mov	r0, r3
80025c7c:	eb000166 	bl	8002621c <wakeup1>
80025c80:	e59f3094 	ldr	r3, [pc, #148]	@ 80025d1c <exit+0x17c>
80025c84:	e50b3008 	str	r3, [fp, #-8]
80025c88:	ea000014 	b	80025ce0 <exit+0x140>
80025c8c:	e51b3008 	ldr	r3, [fp, #-8]
80025c90:	e5932014 	ldr	r2, [r3, #20]
80025c94:	e59f3070 	ldr	r3, [pc, #112]	@ 80025d0c <exit+0x16c>
80025c98:	e5933000 	ldr	r3, [r3]
80025c9c:	e1520003 	cmp	r2, r3
80025ca0:	1a00000b 	bne	80025cd4 <exit+0x134>
80025ca4:	e59f3064 	ldr	r3, [pc, #100]	@ 80025d10 <exit+0x170>
80025ca8:	e5932000 	ldr	r2, [r3]
80025cac:	e51b3008 	ldr	r3, [fp, #-8]
80025cb0:	e5832014 	str	r2, [r3, #20]
80025cb4:	e51b3008 	ldr	r3, [fp, #-8]
80025cb8:	e5d3300c 	ldrb	r3, [r3, #12]
80025cbc:	e3530005 	cmp	r3, #5
80025cc0:	1a000003 	bne	80025cd4 <exit+0x134>
80025cc4:	e59f3044 	ldr	r3, [pc, #68]	@ 80025d10 <exit+0x170>
80025cc8:	e5933000 	ldr	r3, [r3]
80025ccc:	e1a00003 	mov	r0, r3
80025cd0:	eb000151 	bl	8002621c <wakeup1>
80025cd4:	e51b3008 	ldr	r3, [fp, #-8]
80025cd8:	e2833084 	add	r3, r3, #132	@ 0x84
80025cdc:	e50b3008 	str	r3, [fp, #-8]
80025ce0:	e51b3008 	ldr	r3, [fp, #-8]
80025ce4:	e59f2034 	ldr	r2, [pc, #52]	@ 80025d20 <exit+0x180>
80025ce8:	e1530002 	cmp	r3, r2
80025cec:	3affffe6 	bcc	80025c8c <exit+0xec>
80025cf0:	e59f3014 	ldr	r3, [pc, #20]	@ 80025d0c <exit+0x16c>
80025cf4:	e5933000 	ldr	r3, [r3]
80025cf8:	e3a02005 	mov	r2, #5
80025cfc:	e5c3200c 	strb	r2, [r3, #12]
80025d00:	eb0000b9 	bl	80025fec <sched>
80025d04:	e59f0018 	ldr	r0, [pc, #24]	@ 80025d24 <exit+0x184>
80025d08:	ebffef7f 	bl	80021b0c <panic>
80025d0c:	800b0e98 	.word	0x800b0e98
80025d10:	800b0e94 	.word	0x800b0e94
80025d14:	80029e8c 	.word	0x80029e8c
80025d18:	800aed60 	.word	0x800aed60
80025d1c:	800aed94 	.word	0x800aed94
80025d20:	800b0e94 	.word	0x800b0e94
80025d24:	80029e9c 	.word	0x80029e9c

80025d28 <wait>:
80025d28:	e92d4800 	push	{fp, lr}
80025d2c:	e28db004 	add	fp, sp, #4
80025d30:	e24dd010 	sub	sp, sp, #16
80025d34:	e59f0144 	ldr	r0, [pc, #324]	@ 80025e80 <wait+0x158>
80025d38:	eb000295 	bl	80026794 <acquire>
80025d3c:	e3a03000 	mov	r3, #0
80025d40:	e50b300c 	str	r3, [fp, #-12]
80025d44:	e59f3138 	ldr	r3, [pc, #312]	@ 80025e84 <wait+0x15c>
80025d48:	e50b3008 	str	r3, [fp, #-8]
80025d4c:	ea000032 	b	80025e1c <wait+0xf4>
80025d50:	e51b3008 	ldr	r3, [fp, #-8]
80025d54:	e5932014 	ldr	r2, [r3, #20]
80025d58:	e59f3128 	ldr	r3, [pc, #296]	@ 80025e88 <wait+0x160>
80025d5c:	e5933000 	ldr	r3, [r3]
80025d60:	e1520003 	cmp	r2, r3
80025d64:	1a000028 	bne	80025e0c <wait+0xe4>
80025d68:	e3a03001 	mov	r3, #1
80025d6c:	e50b300c 	str	r3, [fp, #-12]
80025d70:	e51b3008 	ldr	r3, [fp, #-8]
80025d74:	e5d3300c 	ldrb	r3, [r3, #12]
80025d78:	e3530005 	cmp	r3, #5
80025d7c:	1a000023 	bne	80025e10 <wait+0xe8>
80025d80:	e51b3008 	ldr	r3, [fp, #-8]
80025d84:	e5933010 	ldr	r3, [r3, #16]
80025d88:	e50b3010 	str	r3, [fp, #-16]
80025d8c:	e51b3008 	ldr	r3, [fp, #-8]
80025d90:	e5933008 	ldr	r3, [r3, #8]
80025d94:	e1a00003 	mov	r0, r3
80025d98:	ebffee1a 	bl	80021608 <free_page>
80025d9c:	e51b3008 	ldr	r3, [fp, #-8]
80025da0:	e3a02000 	mov	r2, #0
80025da4:	e5832008 	str	r2, [r3, #8]
80025da8:	e51b3008 	ldr	r3, [fp, #-8]
80025dac:	e5933004 	ldr	r3, [r3, #4]
80025db0:	e1a00003 	mov	r0, r3
80025db4:	eb000c1d 	bl	80028e30 <freevm>
80025db8:	e51b3008 	ldr	r3, [fp, #-8]
80025dbc:	e3a02000 	mov	r2, #0
80025dc0:	e5c3200c 	strb	r2, [r3, #12]
80025dc4:	e51b3008 	ldr	r3, [fp, #-8]
80025dc8:	e3a02000 	mov	r2, #0
80025dcc:	e5832010 	str	r2, [r3, #16]
80025dd0:	e51b3008 	ldr	r3, [fp, #-8]
80025dd4:	e3a02000 	mov	r2, #0
80025dd8:	e5832014 	str	r2, [r3, #20]
80025ddc:	e51b3008 	ldr	r3, [fp, #-8]
80025de0:	e3a02000 	mov	r2, #0
80025de4:	e5c3206c 	strb	r2, [r3, #108]	@ 0x6c
80025de8:	e51b3008 	ldr	r3, [fp, #-8]
80025dec:	e3a02000 	mov	r2, #0
80025df0:	e5832024 	str	r2, [r3, #36]	@ 0x24
80025df4:	e59f0084 	ldr	r0, [pc, #132]	@ 80025e80 <wait+0x158>
80025df8:	eb000270 	bl	800267c0 <release>
80025dfc:	e51b0010 	ldr	r0, [fp, #-16]
80025e00:	ebfffc71 	bl	80024fcc <procStatRemover>
80025e04:	e51b3010 	ldr	r3, [fp, #-16]
80025e08:	ea000019 	b	80025e74 <wait+0x14c>
80025e0c:	e1a00000 	nop			@ (mov r0, r0)
80025e10:	e51b3008 	ldr	r3, [fp, #-8]
80025e14:	e2833084 	add	r3, r3, #132	@ 0x84
80025e18:	e50b3008 	str	r3, [fp, #-8]
80025e1c:	e51b3008 	ldr	r3, [fp, #-8]
80025e20:	e59f2064 	ldr	r2, [pc, #100]	@ 80025e8c <wait+0x164>
80025e24:	e1530002 	cmp	r3, r2
80025e28:	3affffc8 	bcc	80025d50 <wait+0x28>
80025e2c:	e51b300c 	ldr	r3, [fp, #-12]
80025e30:	e3530000 	cmp	r3, #0
80025e34:	0a000004 	beq	80025e4c <wait+0x124>
80025e38:	e59f3048 	ldr	r3, [pc, #72]	@ 80025e88 <wait+0x160>
80025e3c:	e5933000 	ldr	r3, [r3]
80025e40:	e5933024 	ldr	r3, [r3, #36]	@ 0x24
80025e44:	e3530000 	cmp	r3, #0
80025e48:	0a000003 	beq	80025e5c <wait+0x134>
80025e4c:	e59f002c 	ldr	r0, [pc, #44]	@ 80025e80 <wait+0x158>
80025e50:	eb00025a 	bl	800267c0 <release>
80025e54:	e3e03000 	mvn	r3, #0
80025e58:	ea000005 	b	80025e74 <wait+0x14c>
80025e5c:	e59f3024 	ldr	r3, [pc, #36]	@ 80025e88 <wait+0x160>
80025e60:	e5933000 	ldr	r3, [r3]
80025e64:	e59f1014 	ldr	r1, [pc, #20]	@ 80025e80 <wait+0x158>
80025e68:	e1a00003 	mov	r0, r3
80025e6c:	eb0000b6 	bl	8002614c <sleep>
80025e70:	eaffffb1 	b	80025d3c <wait+0x14>
80025e74:	e1a00003 	mov	r0, r3
80025e78:	e24bd004 	sub	sp, fp, #4
80025e7c:	e8bd8800 	pop	{fp, pc}
80025e80:	800aed60 	.word	0x800aed60
80025e84:	800aed94 	.word	0x800aed94
80025e88:	800b0e98 	.word	0x800b0e98
80025e8c:	800b0e94 	.word	0x800b0e94

80025e90 <scheduler>:
80025e90:	e92d4800 	push	{fp, lr}
80025e94:	e28db004 	add	fp, sp, #4
80025e98:	e24dd008 	sub	sp, sp, #8
80025e9c:	ebffe9b5 	bl	80020578 <sti>
80025ea0:	e59f009c 	ldr	r0, [pc, #156]	@ 80025f44 <scheduler+0xb4>
80025ea4:	eb00023a 	bl	80026794 <acquire>
80025ea8:	e59f3098 	ldr	r3, [pc, #152]	@ 80025f48 <scheduler+0xb8>
80025eac:	e50b3008 	str	r3, [fp, #-8]
80025eb0:	ea00001c 	b	80025f28 <scheduler+0x98>
80025eb4:	e51b3008 	ldr	r3, [fp, #-8]
80025eb8:	e5d3300c 	ldrb	r3, [r3, #12]
80025ebc:	e3530003 	cmp	r3, #3
80025ec0:	1a000014 	bne	80025f18 <scheduler+0x88>
80025ec4:	e59f2080 	ldr	r2, [pc, #128]	@ 80025f4c <scheduler+0xbc>
80025ec8:	e51b3008 	ldr	r3, [fp, #-8]
80025ecc:	e5823000 	str	r3, [r2]
80025ed0:	e51b0008 	ldr	r0, [fp, #-8]
80025ed4:	eb000acb 	bl	80028a08 <switchuvm>
80025ed8:	e51b3008 	ldr	r3, [fp, #-8]
80025edc:	e3a02004 	mov	r2, #4
80025ee0:	e5c3200c 	strb	r2, [r3, #12]
80025ee4:	e59f3064 	ldr	r3, [pc, #100]	@ 80025f50 <scheduler+0xc0>
80025ee8:	e5933000 	ldr	r3, [r3]
80025eec:	e2832004 	add	r2, r3, #4
80025ef0:	e59f3054 	ldr	r3, [pc, #84]	@ 80025f4c <scheduler+0xbc>
80025ef4:	e5933000 	ldr	r3, [r3]
80025ef8:	e593301c 	ldr	r3, [r3, #28]
80025efc:	e1a01003 	mov	r1, r3
80025f00:	e1a00002 	mov	r0, r2
80025f04:	eb000242 	bl	80026814 <swtch>
80025f08:	e59f303c 	ldr	r3, [pc, #60]	@ 80025f4c <scheduler+0xbc>
80025f0c:	e3a02000 	mov	r2, #0
80025f10:	e5832000 	str	r2, [r3]
80025f14:	ea000000 	b	80025f1c <scheduler+0x8c>
80025f18:	e1a00000 	nop			@ (mov r0, r0)
80025f1c:	e51b3008 	ldr	r3, [fp, #-8]
80025f20:	e2833084 	add	r3, r3, #132	@ 0x84
80025f24:	e50b3008 	str	r3, [fp, #-8]
80025f28:	e51b3008 	ldr	r3, [fp, #-8]
80025f2c:	e59f2020 	ldr	r2, [pc, #32]	@ 80025f54 <scheduler+0xc4>
80025f30:	e1530002 	cmp	r3, r2
80025f34:	3affffde 	bcc	80025eb4 <scheduler+0x24>
80025f38:	e59f0004 	ldr	r0, [pc, #4]	@ 80025f44 <scheduler+0xb4>
80025f3c:	eb00021f 	bl	800267c0 <release>
80025f40:	eaffffd5 	b	80025e9c <scheduler+0xc>
80025f44:	800aed60 	.word	0x800aed60
80025f48:	800aed94 	.word	0x800aed94
80025f4c:	800b0e98 	.word	0x800b0e98
80025f50:	800ae820 	.word	0x800ae820
80025f54:	800b0e94 	.word	0x800b0e94

80025f58 <lottery_scheduler>:
80025f58:	e92d4800 	push	{fp, lr}
80025f5c:	e28db004 	add	fp, sp, #4
80025f60:	e24dd008 	sub	sp, sp, #8
80025f64:	ebffe983 	bl	80020578 <sti>
80025f68:	e59f0070 	ldr	r0, [pc, #112]	@ 80025fe0 <lottery_scheduler+0x88>
80025f6c:	eb000208 	bl	80026794 <acquire>
80025f70:	ebfffc9e 	bl	800251f0 <lottery>
80025f74:	e50b0008 	str	r0, [fp, #-8]
80025f78:	e51b3008 	ldr	r3, [fp, #-8]
80025f7c:	e3530000 	cmp	r3, #0
80025f80:	0a000013 	beq	80025fd4 <lottery_scheduler+0x7c>
80025f84:	e59f2058 	ldr	r2, [pc, #88]	@ 80025fe4 <lottery_scheduler+0x8c>
80025f88:	e51b3008 	ldr	r3, [fp, #-8]
80025f8c:	e5823000 	str	r3, [r2]
80025f90:	e51b0008 	ldr	r0, [fp, #-8]
80025f94:	eb000a9b 	bl	80028a08 <switchuvm>
80025f98:	e51b3008 	ldr	r3, [fp, #-8]
80025f9c:	e3a02004 	mov	r2, #4
80025fa0:	e5c3200c 	strb	r2, [r3, #12]
80025fa4:	e59f303c 	ldr	r3, [pc, #60]	@ 80025fe8 <lottery_scheduler+0x90>
80025fa8:	e5933000 	ldr	r3, [r3]
80025fac:	e2832004 	add	r2, r3, #4
80025fb0:	e59f302c 	ldr	r3, [pc, #44]	@ 80025fe4 <lottery_scheduler+0x8c>
80025fb4:	e5933000 	ldr	r3, [r3]
80025fb8:	e593301c 	ldr	r3, [r3, #28]
80025fbc:	e1a01003 	mov	r1, r3
80025fc0:	e1a00002 	mov	r0, r2
80025fc4:	eb000212 	bl	80026814 <swtch>
80025fc8:	e59f3014 	ldr	r3, [pc, #20]	@ 80025fe4 <lottery_scheduler+0x8c>
80025fcc:	e3a02000 	mov	r2, #0
80025fd0:	e5832000 	str	r2, [r3]
80025fd4:	e59f0004 	ldr	r0, [pc, #4]	@ 80025fe0 <lottery_scheduler+0x88>
80025fd8:	eb0001f8 	bl	800267c0 <release>
80025fdc:	eaffffe0 	b	80025f64 <lottery_scheduler+0xc>
80025fe0:	800aed60 	.word	0x800aed60
80025fe4:	800b0e98 	.word	0x800b0e98
80025fe8:	800ae820 	.word	0x800ae820

80025fec <sched>:
80025fec:	e92d4800 	push	{fp, lr}
80025ff0:	e28db004 	add	fp, sp, #4
80025ff4:	e24dd008 	sub	sp, sp, #8
80025ff8:	e59f00b4 	ldr	r0, [pc, #180]	@ 800260b4 <sched+0xc8>
80025ffc:	eb0001fa 	bl	800267ec <holding>
80026000:	e1a03000 	mov	r3, r0
80026004:	e3530000 	cmp	r3, #0
80026008:	1a000001 	bne	80026014 <sched+0x28>
8002600c:	e59f00a4 	ldr	r0, [pc, #164]	@ 800260b8 <sched+0xcc>
80026010:	ebffeebd 	bl	80021b0c <panic>
80026014:	e59f30a0 	ldr	r3, [pc, #160]	@ 800260bc <sched+0xd0>
80026018:	e5933000 	ldr	r3, [r3]
8002601c:	e593300c 	ldr	r3, [r3, #12]
80026020:	e3530001 	cmp	r3, #1
80026024:	0a000001 	beq	80026030 <sched+0x44>
80026028:	e59f0090 	ldr	r0, [pc, #144]	@ 800260c0 <sched+0xd4>
8002602c:	ebffeeb6 	bl	80021b0c <panic>
80026030:	e59f308c 	ldr	r3, [pc, #140]	@ 800260c4 <sched+0xd8>
80026034:	e5933000 	ldr	r3, [r3]
80026038:	e5d3300c 	ldrb	r3, [r3, #12]
8002603c:	e3530004 	cmp	r3, #4
80026040:	1a000001 	bne	8002604c <sched+0x60>
80026044:	e59f007c 	ldr	r0, [pc, #124]	@ 800260c8 <sched+0xdc>
80026048:	ebffeeaf 	bl	80021b0c <panic>
8002604c:	ebffe967 	bl	800205f0 <int_enabled>
80026050:	e1a03000 	mov	r3, r0
80026054:	e3530000 	cmp	r3, #0
80026058:	0a000001 	beq	80026064 <sched+0x78>
8002605c:	e59f0068 	ldr	r0, [pc, #104]	@ 800260cc <sched+0xe0>
80026060:	ebffeea9 	bl	80021b0c <panic>
80026064:	e59f3050 	ldr	r3, [pc, #80]	@ 800260bc <sched+0xd0>
80026068:	e5933000 	ldr	r3, [r3]
8002606c:	e5933010 	ldr	r3, [r3, #16]
80026070:	e50b3008 	str	r3, [fp, #-8]
80026074:	e59f3048 	ldr	r3, [pc, #72]	@ 800260c4 <sched+0xd8>
80026078:	e5933000 	ldr	r3, [r3]
8002607c:	e283201c 	add	r2, r3, #28
80026080:	e59f3034 	ldr	r3, [pc, #52]	@ 800260bc <sched+0xd0>
80026084:	e5933000 	ldr	r3, [r3]
80026088:	e5933004 	ldr	r3, [r3, #4]
8002608c:	e1a01003 	mov	r1, r3
80026090:	e1a00002 	mov	r0, r2
80026094:	eb0001de 	bl	80026814 <swtch>
80026098:	e59f301c 	ldr	r3, [pc, #28]	@ 800260bc <sched+0xd0>
8002609c:	e5933000 	ldr	r3, [r3]
800260a0:	e51b2008 	ldr	r2, [fp, #-8]
800260a4:	e5832010 	str	r2, [r3, #16]
800260a8:	e1a00000 	nop			@ (mov r0, r0)
800260ac:	e24bd004 	sub	sp, fp, #4
800260b0:	e8bd8800 	pop	{fp, pc}
800260b4:	800aed60 	.word	0x800aed60
800260b8:	80029ea8 	.word	0x80029ea8
800260bc:	800ae820 	.word	0x800ae820
800260c0:	80029ebc 	.word	0x80029ebc
800260c4:	800b0e98 	.word	0x800b0e98
800260c8:	80029ec8 	.word	0x80029ec8
800260cc:	80029ed8 	.word	0x80029ed8

800260d0 <yield>:
800260d0:	e92d4800 	push	{fp, lr}
800260d4:	e28db004 	add	fp, sp, #4
800260d8:	e59f0024 	ldr	r0, [pc, #36]	@ 80026104 <yield+0x34>
800260dc:	eb0001ac 	bl	80026794 <acquire>
800260e0:	e59f3020 	ldr	r3, [pc, #32]	@ 80026108 <yield+0x38>
800260e4:	e5933000 	ldr	r3, [r3]
800260e8:	e3a02003 	mov	r2, #3
800260ec:	e5c3200c 	strb	r2, [r3, #12]
800260f0:	ebffffbd 	bl	80025fec <sched>
800260f4:	e59f0008 	ldr	r0, [pc, #8]	@ 80026104 <yield+0x34>
800260f8:	eb0001b0 	bl	800267c0 <release>
800260fc:	e1a00000 	nop			@ (mov r0, r0)
80026100:	e8bd8800 	pop	{fp, pc}
80026104:	800aed60 	.word	0x800aed60
80026108:	800b0e98 	.word	0x800b0e98

8002610c <forkret>:
8002610c:	e92d4800 	push	{fp, lr}
80026110:	e28db004 	add	fp, sp, #4
80026114:	e59f0028 	ldr	r0, [pc, #40]	@ 80026144 <forkret+0x38>
80026118:	eb0001a8 	bl	800267c0 <release>
8002611c:	e59f3024 	ldr	r3, [pc, #36]	@ 80026148 <forkret+0x3c>
80026120:	e5933000 	ldr	r3, [r3]
80026124:	e3530000 	cmp	r3, #0
80026128:	0a000003 	beq	8002613c <forkret+0x30>
8002612c:	e59f3014 	ldr	r3, [pc, #20]	@ 80026148 <forkret+0x3c>
80026130:	e3a02000 	mov	r2, #0
80026134:	e5832000 	str	r2, [r3]
80026138:	ebfff82d 	bl	800241f4 <initlog>
8002613c:	e1a00000 	nop			@ (mov r0, r0)
80026140:	e8bd8800 	pop	{fp, pc}
80026144:	800aed60 	.word	0x800aed60
80026148:	8002b018 	.word	0x8002b018

8002614c <sleep>:
8002614c:	e92d4800 	push	{fp, lr}
80026150:	e28db004 	add	fp, sp, #4
80026154:	e24dd008 	sub	sp, sp, #8
80026158:	e50b0008 	str	r0, [fp, #-8]
8002615c:	e50b100c 	str	r1, [fp, #-12]
80026160:	e59f30a4 	ldr	r3, [pc, #164]	@ 8002620c <sleep+0xc0>
80026164:	e5933000 	ldr	r3, [r3]
80026168:	e3530000 	cmp	r3, #0
8002616c:	1a000001 	bne	80026178 <sleep+0x2c>
80026170:	e59f0098 	ldr	r0, [pc, #152]	@ 80026210 <sleep+0xc4>
80026174:	ebffee64 	bl	80021b0c <panic>
80026178:	e51b300c 	ldr	r3, [fp, #-12]
8002617c:	e3530000 	cmp	r3, #0
80026180:	1a000001 	bne	8002618c <sleep+0x40>
80026184:	e59f0088 	ldr	r0, [pc, #136]	@ 80026214 <sleep+0xc8>
80026188:	ebffee5f 	bl	80021b0c <panic>
8002618c:	e51b300c 	ldr	r3, [fp, #-12]
80026190:	e59f2080 	ldr	r2, [pc, #128]	@ 80026218 <sleep+0xcc>
80026194:	e1530002 	cmp	r3, r2
80026198:	0a000003 	beq	800261ac <sleep+0x60>
8002619c:	e59f0074 	ldr	r0, [pc, #116]	@ 80026218 <sleep+0xcc>
800261a0:	eb00017b 	bl	80026794 <acquire>
800261a4:	e51b000c 	ldr	r0, [fp, #-12]
800261a8:	eb000184 	bl	800267c0 <release>
800261ac:	e59f3058 	ldr	r3, [pc, #88]	@ 8002620c <sleep+0xc0>
800261b0:	e5933000 	ldr	r3, [r3]
800261b4:	e51b2008 	ldr	r2, [fp, #-8]
800261b8:	e5832020 	str	r2, [r3, #32]
800261bc:	e59f3048 	ldr	r3, [pc, #72]	@ 8002620c <sleep+0xc0>
800261c0:	e5933000 	ldr	r3, [r3]
800261c4:	e3a02002 	mov	r2, #2
800261c8:	e5c3200c 	strb	r2, [r3, #12]
800261cc:	ebffff86 	bl	80025fec <sched>
800261d0:	e59f3034 	ldr	r3, [pc, #52]	@ 8002620c <sleep+0xc0>
800261d4:	e5933000 	ldr	r3, [r3]
800261d8:	e3a02000 	mov	r2, #0
800261dc:	e5832020 	str	r2, [r3, #32]
800261e0:	e51b300c 	ldr	r3, [fp, #-12]
800261e4:	e59f202c 	ldr	r2, [pc, #44]	@ 80026218 <sleep+0xcc>
800261e8:	e1530002 	cmp	r3, r2
800261ec:	0a000003 	beq	80026200 <sleep+0xb4>
800261f0:	e59f0020 	ldr	r0, [pc, #32]	@ 80026218 <sleep+0xcc>
800261f4:	eb000171 	bl	800267c0 <release>
800261f8:	e51b000c 	ldr	r0, [fp, #-12]
800261fc:	eb000164 	bl	80026794 <acquire>
80026200:	e1a00000 	nop			@ (mov r0, r0)
80026204:	e24bd004 	sub	sp, fp, #4
80026208:	e8bd8800 	pop	{fp, pc}
8002620c:	800b0e98 	.word	0x800b0e98
80026210:	80029eec 	.word	0x80029eec
80026214:	80029ef4 	.word	0x80029ef4
80026218:	800aed60 	.word	0x800aed60

8002621c <wakeup1>:
8002621c:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
80026220:	e28db000 	add	fp, sp, #0
80026224:	e24dd014 	sub	sp, sp, #20
80026228:	e50b0010 	str	r0, [fp, #-16]
8002622c:	e59f3064 	ldr	r3, [pc, #100]	@ 80026298 <wakeup1+0x7c>
80026230:	e50b3008 	str	r3, [fp, #-8]
80026234:	ea00000e 	b	80026274 <wakeup1+0x58>
80026238:	e51b3008 	ldr	r3, [fp, #-8]
8002623c:	e5d3300c 	ldrb	r3, [r3, #12]
80026240:	e3530002 	cmp	r3, #2
80026244:	1a000007 	bne	80026268 <wakeup1+0x4c>
80026248:	e51b3008 	ldr	r3, [fp, #-8]
8002624c:	e5933020 	ldr	r3, [r3, #32]
80026250:	e51b2010 	ldr	r2, [fp, #-16]
80026254:	e1520003 	cmp	r2, r3
80026258:	1a000002 	bne	80026268 <wakeup1+0x4c>
8002625c:	e51b3008 	ldr	r3, [fp, #-8]
80026260:	e3a02003 	mov	r2, #3
80026264:	e5c3200c 	strb	r2, [r3, #12]
80026268:	e51b3008 	ldr	r3, [fp, #-8]
8002626c:	e2833084 	add	r3, r3, #132	@ 0x84
80026270:	e50b3008 	str	r3, [fp, #-8]
80026274:	e51b3008 	ldr	r3, [fp, #-8]
80026278:	e59f201c 	ldr	r2, [pc, #28]	@ 8002629c <wakeup1+0x80>
8002627c:	e1530002 	cmp	r3, r2
80026280:	3affffec 	bcc	80026238 <wakeup1+0x1c>
80026284:	e1a00000 	nop			@ (mov r0, r0)
80026288:	e1a00000 	nop			@ (mov r0, r0)
8002628c:	e28bd000 	add	sp, fp, #0
80026290:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
80026294:	e12fff1e 	bx	lr
80026298:	800aed94 	.word	0x800aed94
8002629c:	800b0e94 	.word	0x800b0e94

800262a0 <wakeup2>:
800262a0:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
800262a4:	e28db000 	add	fp, sp, #0
800262a8:	e24dd014 	sub	sp, sp, #20
800262ac:	e50b0010 	str	r0, [fp, #-16]
800262b0:	e59f308c 	ldr	r3, [pc, #140]	@ 80026344 <wakeup2+0xa4>
800262b4:	e50b3008 	str	r3, [fp, #-8]
800262b8:	ea000018 	b	80026320 <wakeup2+0x80>
800262bc:	e51b3008 	ldr	r3, [fp, #-8]
800262c0:	e5d3300c 	ldrb	r3, [r3, #12]
800262c4:	e3530002 	cmp	r3, #2
800262c8:	1a000011 	bne	80026314 <wakeup2+0x74>
800262cc:	e51b3008 	ldr	r3, [fp, #-8]
800262d0:	e5933020 	ldr	r3, [r3, #32]
800262d4:	e51b2010 	ldr	r2, [fp, #-16]
800262d8:	e1520003 	cmp	r2, r3
800262dc:	1a00000c 	bne	80026314 <wakeup2+0x74>
800262e0:	e51b3008 	ldr	r3, [fp, #-8]
800262e4:	e5933080 	ldr	r3, [r3, #128]	@ 0x80
800262e8:	e3530000 	cmp	r3, #0
800262ec:	da000005 	ble	80026308 <wakeup2+0x68>
800262f0:	e51b3008 	ldr	r3, [fp, #-8]
800262f4:	e5933080 	ldr	r3, [r3, #128]	@ 0x80
800262f8:	e2432001 	sub	r2, r3, #1
800262fc:	e51b3008 	ldr	r3, [fp, #-8]
80026300:	e5832080 	str	r2, [r3, #128]	@ 0x80
80026304:	ea000002 	b	80026314 <wakeup2+0x74>
80026308:	e51b3008 	ldr	r3, [fp, #-8]
8002630c:	e3a02003 	mov	r2, #3
80026310:	e5c3200c 	strb	r2, [r3, #12]
80026314:	e51b3008 	ldr	r3, [fp, #-8]
80026318:	e2833084 	add	r3, r3, #132	@ 0x84
8002631c:	e50b3008 	str	r3, [fp, #-8]
80026320:	e51b3008 	ldr	r3, [fp, #-8]
80026324:	e59f201c 	ldr	r2, [pc, #28]	@ 80026348 <wakeup2+0xa8>
80026328:	e1530002 	cmp	r3, r2
8002632c:	3affffe2 	bcc	800262bc <wakeup2+0x1c>
80026330:	e1a00000 	nop			@ (mov r0, r0)
80026334:	e1a00000 	nop			@ (mov r0, r0)
80026338:	e28bd000 	add	sp, fp, #0
8002633c:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
80026340:	e12fff1e 	bx	lr
80026344:	800aed94 	.word	0x800aed94
80026348:	800b0e94 	.word	0x800b0e94

8002634c <wakeup>:
8002634c:	e92d4800 	push	{fp, lr}
80026350:	e28db004 	add	fp, sp, #4
80026354:	e24dd008 	sub	sp, sp, #8
80026358:	e50b0008 	str	r0, [fp, #-8]
8002635c:	e59f0038 	ldr	r0, [pc, #56]	@ 8002639c <wakeup+0x50>
80026360:	eb00010b 	bl	80026794 <acquire>
80026364:	e51b3008 	ldr	r3, [fp, #-8]
80026368:	e59f2030 	ldr	r2, [pc, #48]	@ 800263a0 <wakeup+0x54>
8002636c:	e1530002 	cmp	r3, r2
80026370:	1a000002 	bne	80026380 <wakeup+0x34>
80026374:	e51b0008 	ldr	r0, [fp, #-8]
80026378:	ebffffc8 	bl	800262a0 <wakeup2>
8002637c:	ea000001 	b	80026388 <wakeup+0x3c>
80026380:	e51b0008 	ldr	r0, [fp, #-8]
80026384:	ebffffa4 	bl	8002621c <wakeup1>
80026388:	e59f000c 	ldr	r0, [pc, #12]	@ 8002639c <wakeup+0x50>
8002638c:	eb00010b 	bl	800267c0 <release>
80026390:	e1a00000 	nop			@ (mov r0, r0)
80026394:	e24bd004 	sub	sp, fp, #4
80026398:	e8bd8800 	pop	{fp, pc}
8002639c:	800aed60 	.word	0x800aed60
800263a0:	800b0f94 	.word	0x800b0f94

800263a4 <kill>:
800263a4:	e92d4800 	push	{fp, lr}
800263a8:	e28db004 	add	fp, sp, #4
800263ac:	e24dd010 	sub	sp, sp, #16
800263b0:	e50b0010 	str	r0, [fp, #-16]
800263b4:	e59f008c 	ldr	r0, [pc, #140]	@ 80026448 <kill+0xa4>
800263b8:	eb0000f5 	bl	80026794 <acquire>
800263bc:	e59f3088 	ldr	r3, [pc, #136]	@ 8002644c <kill+0xa8>
800263c0:	e50b3008 	str	r3, [fp, #-8]
800263c4:	ea000015 	b	80026420 <kill+0x7c>
800263c8:	e51b3008 	ldr	r3, [fp, #-8]
800263cc:	e5933010 	ldr	r3, [r3, #16]
800263d0:	e51b2010 	ldr	r2, [fp, #-16]
800263d4:	e1520003 	cmp	r2, r3
800263d8:	1a00000d 	bne	80026414 <kill+0x70>
800263dc:	e51b3008 	ldr	r3, [fp, #-8]
800263e0:	e3a02001 	mov	r2, #1
800263e4:	e5832024 	str	r2, [r3, #36]	@ 0x24
800263e8:	e51b3008 	ldr	r3, [fp, #-8]
800263ec:	e5d3300c 	ldrb	r3, [r3, #12]
800263f0:	e3530002 	cmp	r3, #2
800263f4:	1a000002 	bne	80026404 <kill+0x60>
800263f8:	e51b3008 	ldr	r3, [fp, #-8]
800263fc:	e3a02003 	mov	r2, #3
80026400:	e5c3200c 	strb	r2, [r3, #12]
80026404:	e59f003c 	ldr	r0, [pc, #60]	@ 80026448 <kill+0xa4>
80026408:	eb0000ec 	bl	800267c0 <release>
8002640c:	e3a03000 	mov	r3, #0
80026410:	ea000009 	b	8002643c <kill+0x98>
80026414:	e51b3008 	ldr	r3, [fp, #-8]
80026418:	e2833084 	add	r3, r3, #132	@ 0x84
8002641c:	e50b3008 	str	r3, [fp, #-8]
80026420:	e51b3008 	ldr	r3, [fp, #-8]
80026424:	e59f2024 	ldr	r2, [pc, #36]	@ 80026450 <kill+0xac>
80026428:	e1530002 	cmp	r3, r2
8002642c:	3affffe5 	bcc	800263c8 <kill+0x24>
80026430:	e59f0010 	ldr	r0, [pc, #16]	@ 80026448 <kill+0xa4>
80026434:	eb0000e1 	bl	800267c0 <release>
80026438:	e3e03000 	mvn	r3, #0
8002643c:	e1a00003 	mov	r0, r3
80026440:	e24bd004 	sub	sp, fp, #4
80026444:	e8bd8800 	pop	{fp, pc}
80026448:	800aed60 	.word	0x800aed60
8002644c:	800aed94 	.word	0x800aed94
80026450:	800b0e94 	.word	0x800b0e94

80026454 <procdump>:
80026454:	e92d4800 	push	{fp, lr}
80026458:	e28db004 	add	fp, sp, #4
8002645c:	e24dd008 	sub	sp, sp, #8
80026460:	e59f30b8 	ldr	r3, [pc, #184]	@ 80026520 <procdump+0xcc>
80026464:	e50b3008 	str	r3, [fp, #-8]
80026468:	ea000023 	b	800264fc <procdump+0xa8>
8002646c:	e51b3008 	ldr	r3, [fp, #-8]
80026470:	e5d3300c 	ldrb	r3, [r3, #12]
80026474:	e3530000 	cmp	r3, #0
80026478:	0a00001b 	beq	800264ec <procdump+0x98>
8002647c:	e51b3008 	ldr	r3, [fp, #-8]
80026480:	e5d3300c 	ldrb	r3, [r3, #12]
80026484:	e3530005 	cmp	r3, #5
80026488:	8a00000d 	bhi	800264c4 <procdump+0x70>
8002648c:	e51b3008 	ldr	r3, [fp, #-8]
80026490:	e5d3300c 	ldrb	r3, [r3, #12]
80026494:	e1a02003 	mov	r2, r3
80026498:	e59f3084 	ldr	r3, [pc, #132]	@ 80026524 <procdump+0xd0>
8002649c:	e7933102 	ldr	r3, [r3, r2, lsl #2]
800264a0:	e3530000 	cmp	r3, #0
800264a4:	0a000006 	beq	800264c4 <procdump+0x70>
800264a8:	e51b3008 	ldr	r3, [fp, #-8]
800264ac:	e5d3300c 	ldrb	r3, [r3, #12]
800264b0:	e1a02003 	mov	r2, r3
800264b4:	e59f3068 	ldr	r3, [pc, #104]	@ 80026524 <procdump+0xd0>
800264b8:	e7933102 	ldr	r3, [r3, r2, lsl #2]
800264bc:	e50b300c 	str	r3, [fp, #-12]
800264c0:	ea000001 	b	800264cc <procdump+0x78>
800264c4:	e59f305c 	ldr	r3, [pc, #92]	@ 80026528 <procdump+0xd4>
800264c8:	e50b300c 	str	r3, [fp, #-12]
800264cc:	e51b3008 	ldr	r3, [fp, #-8]
800264d0:	e5931010 	ldr	r1, [r3, #16]
800264d4:	e51b3008 	ldr	r3, [fp, #-8]
800264d8:	e283306c 	add	r3, r3, #108	@ 0x6c
800264dc:	e51b200c 	ldr	r2, [fp, #-12]
800264e0:	e59f0044 	ldr	r0, [pc, #68]	@ 8002652c <procdump+0xd8>
800264e4:	ebffeceb 	bl	80021898 <cprintf>
800264e8:	ea000000 	b	800264f0 <procdump+0x9c>
800264ec:	e1a00000 	nop			@ (mov r0, r0)
800264f0:	e51b3008 	ldr	r3, [fp, #-8]
800264f4:	e2833084 	add	r3, r3, #132	@ 0x84
800264f8:	e50b3008 	str	r3, [fp, #-8]
800264fc:	e51b3008 	ldr	r3, [fp, #-8]
80026500:	e59f2028 	ldr	r2, [pc, #40]	@ 80026530 <procdump+0xdc>
80026504:	e1530002 	cmp	r3, r2
80026508:	3affffd7 	bcc	8002646c <procdump+0x18>
8002650c:	e59f0020 	ldr	r0, [pc, #32]	@ 80026534 <procdump+0xe0>
80026510:	ebffe8bd 	bl	8002080c <show_callstk>
80026514:	e1a00000 	nop			@ (mov r0, r0)
80026518:	e24bd004 	sub	sp, fp, #4
8002651c:	e8bd8800 	pop	{fp, pc}
80026520:	800aed94 	.word	0x800aed94
80026524:	8002b01c 	.word	0x8002b01c
80026528:	80029f08 	.word	0x80029f08
8002652c:	80029f0c 	.word	0x80029f0c
80026530:	800b0e94 	.word	0x800b0e94
80026534:	80029f18 	.word	0x80029f18

80026538 <disproc>:
80026538:	e92d4800 	push	{fp, lr}
8002653c:	e28db004 	add	fp, sp, #4
80026540:	e24dd018 	sub	sp, sp, #24
80026544:	e59f00fc 	ldr	r0, [pc, #252]	@ 80026648 <disproc+0x110>
80026548:	ebffecd2 	bl	80021898 <cprintf>
8002654c:	e59f30f8 	ldr	r3, [pc, #248]	@ 8002664c <disproc+0x114>
80026550:	e50b3008 	str	r3, [fp, #-8]
80026554:	ea000033 	b	80026628 <disproc+0xf0>
80026558:	e51b3008 	ldr	r3, [fp, #-8]
8002655c:	e5d3300c 	ldrb	r3, [r3, #12]
80026560:	e3530000 	cmp	r3, #0
80026564:	0a00002b 	beq	80026618 <disproc+0xe0>
80026568:	e51b3008 	ldr	r3, [fp, #-8]
8002656c:	e5d3300c 	ldrb	r3, [r3, #12]
80026570:	e3530005 	cmp	r3, #5
80026574:	8a00000d 	bhi	800265b0 <disproc+0x78>
80026578:	e51b3008 	ldr	r3, [fp, #-8]
8002657c:	e5d3300c 	ldrb	r3, [r3, #12]
80026580:	e1a02003 	mov	r2, r3
80026584:	e59f30c4 	ldr	r3, [pc, #196]	@ 80026650 <disproc+0x118>
80026588:	e7933102 	ldr	r3, [r3, r2, lsl #2]
8002658c:	e3530000 	cmp	r3, #0
80026590:	0a000006 	beq	800265b0 <disproc+0x78>
80026594:	e51b3008 	ldr	r3, [fp, #-8]
80026598:	e5d3300c 	ldrb	r3, [r3, #12]
8002659c:	e1a02003 	mov	r2, r3
800265a0:	e59f30a8 	ldr	r3, [pc, #168]	@ 80026650 <disproc+0x118>
800265a4:	e7933102 	ldr	r3, [r3, r2, lsl #2]
800265a8:	e50b300c 	str	r3, [fp, #-12]
800265ac:	ea000001 	b	800265b8 <disproc+0x80>
800265b0:	e59f309c 	ldr	r3, [pc, #156]	@ 80026654 <disproc+0x11c>
800265b4:	e50b300c 	str	r3, [fp, #-12]
800265b8:	e51b3008 	ldr	r3, [fp, #-8]
800265bc:	e5933010 	ldr	r3, [r3, #16]
800265c0:	e3530001 	cmp	r3, #1
800265c4:	0a000003 	beq	800265d8 <disproc+0xa0>
800265c8:	e51b3008 	ldr	r3, [fp, #-8]
800265cc:	e5933014 	ldr	r3, [r3, #20]
800265d0:	e5933010 	ldr	r3, [r3, #16]
800265d4:	ea000000 	b	800265dc <disproc+0xa4>
800265d8:	e3a03000 	mov	r3, #0
800265dc:	e50b3010 	str	r3, [fp, #-16]
800265e0:	e51b3008 	ldr	r3, [fp, #-8]
800265e4:	e5931010 	ldr	r1, [r3, #16]
800265e8:	e51b3008 	ldr	r3, [fp, #-8]
800265ec:	e283206c 	add	r2, r3, #108	@ 0x6c
800265f0:	e51b3008 	ldr	r3, [fp, #-8]
800265f4:	e593307c 	ldr	r3, [r3, #124]	@ 0x7c
800265f8:	e58d3004 	str	r3, [sp, #4]
800265fc:	e51b300c 	ldr	r3, [fp, #-12]
80026600:	e58d3000 	str	r3, [sp]
80026604:	e1a03002 	mov	r3, r2
80026608:	e51b2010 	ldr	r2, [fp, #-16]
8002660c:	e59f0044 	ldr	r0, [pc, #68]	@ 80026658 <disproc+0x120>
80026610:	ebffeca0 	bl	80021898 <cprintf>
80026614:	ea000000 	b	8002661c <disproc+0xe4>
80026618:	e1a00000 	nop			@ (mov r0, r0)
8002661c:	e51b3008 	ldr	r3, [fp, #-8]
80026620:	e2833084 	add	r3, r3, #132	@ 0x84
80026624:	e50b3008 	str	r3, [fp, #-8]
80026628:	e51b3008 	ldr	r3, [fp, #-8]
8002662c:	e59f2028 	ldr	r2, [pc, #40]	@ 8002665c <disproc+0x124>
80026630:	e1530002 	cmp	r3, r2
80026634:	3affffc7 	bcc	80026558 <disproc+0x20>
80026638:	e1a00000 	nop			@ (mov r0, r0)
8002663c:	e1a00000 	nop			@ (mov r0, r0)
80026640:	e24bd004 	sub	sp, fp, #4
80026644:	e8bd8800 	pop	{fp, pc}
80026648:	80029f24 	.word	0x80029f24
8002664c:	800aed94 	.word	0x800aed94
80026650:	8002b034 	.word	0x8002b034
80026654:	80029f08 	.word	0x80029f08
80026658:	80029f48 	.word	0x80029f48
8002665c:	800b0e94 	.word	0x800b0e94

80026660 <srand>:
80026660:	e92d4800 	push	{fp, lr}
80026664:	e28db004 	add	fp, sp, #4
80026668:	e24dd008 	sub	sp, sp, #8
8002666c:	e50b0008 	str	r0, [fp, #-8]
80026670:	e59f2024 	ldr	r2, [pc, #36]	@ 8002669c <srand+0x3c>
80026674:	e51b3008 	ldr	r3, [fp, #-8]
80026678:	e5823000 	str	r3, [r2]
8002667c:	e59f3018 	ldr	r3, [pc, #24]	@ 8002669c <srand+0x3c>
80026680:	e5933000 	ldr	r3, [r3]
80026684:	e1a01003 	mov	r1, r3
80026688:	e59f0010 	ldr	r0, [pc, #16]	@ 800266a0 <srand+0x40>
8002668c:	ebffec81 	bl	80021898 <cprintf>
80026690:	e1a00000 	nop			@ (mov r0, r0)
80026694:	e24bd004 	sub	sp, fp, #4
80026698:	e8bd8800 	pop	{fp, pc}
8002669c:	800b0e9c 	.word	0x800b0e9c
800266a0:	80029f5c 	.word	0x80029f5c

800266a4 <setticket>:
800266a4:	e92d4800 	push	{fp, lr}
800266a8:	e28db004 	add	fp, sp, #4
800266ac:	e24dd010 	sub	sp, sp, #16
800266b0:	e50b0010 	str	r0, [fp, #-16]
800266b4:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
800266b8:	e51b3010 	ldr	r3, [fp, #-16]
800266bc:	e3530000 	cmp	r3, #0
800266c0:	ca000002 	bgt	800266d0 <setticket+0x2c>
800266c4:	e59f0070 	ldr	r0, [pc, #112]	@ 8002673c <setticket+0x98>
800266c8:	ebffec72 	bl	80021898 <cprintf>
800266cc:	ea000018 	b	80026734 <setticket+0x90>
800266d0:	e59f0068 	ldr	r0, [pc, #104]	@ 80026740 <setticket+0x9c>
800266d4:	eb00002e 	bl	80026794 <acquire>
800266d8:	e51b0014 	ldr	r0, [fp, #-20]	@ 0xffffffec
800266dc:	ebfffa14 	bl	80024f34 <getIndexStat>
800266e0:	e50b0008 	str	r0, [fp, #-8]
800266e4:	e51b3008 	ldr	r3, [fp, #-8]
800266e8:	e3730001 	cmn	r3, #1
800266ec:	1a000003 	bne	80026700 <setticket+0x5c>
800266f0:	e59f0048 	ldr	r0, [pc, #72]	@ 80026740 <setticket+0x9c>
800266f4:	eb000031 	bl	800267c0 <release>
800266f8:	e59f0044 	ldr	r0, [pc, #68]	@ 80026744 <setticket+0xa0>
800266fc:	ebffed02 	bl	80021b0c <panic>
80026700:	e59f2038 	ldr	r2, [pc, #56]	@ 80026740 <setticket+0x9c>
80026704:	e51b3008 	ldr	r3, [fp, #-8]
80026708:	e283308c 	add	r3, r3, #140	@ 0x8c
8002670c:	e1a03103 	lsl	r3, r3, #2
80026710:	e0823003 	add	r3, r2, r3
80026714:	e51b2010 	ldr	r2, [fp, #-16]
80026718:	e5832004 	str	r2, [r3, #4]
8002671c:	e59f001c 	ldr	r0, [pc, #28]	@ 80026740 <setticket+0x9c>
80026720:	eb000026 	bl	800267c0 <release>
80026724:	e51b2010 	ldr	r2, [fp, #-16]
80026728:	e51b1014 	ldr	r1, [fp, #-20]	@ 0xffffffec
8002672c:	e59f0014 	ldr	r0, [pc, #20]	@ 80026748 <setticket+0xa4>
80026730:	ebffec58 	bl	80021898 <cprintf>
80026734:	e24bd004 	sub	sp, fp, #4
80026738:	e8bd8800 	pop	{fp, pc}
8002673c:	80029f74 	.word	0x80029f74
80026740:	800ae82c 	.word	0x800ae82c
80026744:	80029dd0 	.word	0x80029dd0
80026748:	80029fa0 	.word	0x80029fa0

8002674c <initlock>:
8002674c:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
80026750:	e28db000 	add	fp, sp, #0
80026754:	e24dd00c 	sub	sp, sp, #12
80026758:	e50b0008 	str	r0, [fp, #-8]
8002675c:	e50b100c 	str	r1, [fp, #-12]
80026760:	e51b3008 	ldr	r3, [fp, #-8]
80026764:	e51b200c 	ldr	r2, [fp, #-12]
80026768:	e5832004 	str	r2, [r3, #4]
8002676c:	e51b3008 	ldr	r3, [fp, #-8]
80026770:	e3a02000 	mov	r2, #0
80026774:	e5832000 	str	r2, [r3]
80026778:	e51b3008 	ldr	r3, [fp, #-8]
8002677c:	e3a02000 	mov	r2, #0
80026780:	e5832008 	str	r2, [r3, #8]
80026784:	e1a00000 	nop			@ (mov r0, r0)
80026788:	e28bd000 	add	sp, fp, #0
8002678c:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
80026790:	e12fff1e 	bx	lr

80026794 <acquire>:
80026794:	e92d4800 	push	{fp, lr}
80026798:	e28db004 	add	fp, sp, #4
8002679c:	e24dd008 	sub	sp, sp, #8
800267a0:	e50b0008 	str	r0, [fp, #-8]
800267a4:	ebffe7a0 	bl	8002062c <pushcli>
800267a8:	e51b3008 	ldr	r3, [fp, #-8]
800267ac:	e3a02001 	mov	r2, #1
800267b0:	e5832000 	str	r2, [r3]
800267b4:	e1a00000 	nop			@ (mov r0, r0)
800267b8:	e24bd004 	sub	sp, fp, #4
800267bc:	e8bd8800 	pop	{fp, pc}

800267c0 <release>:
800267c0:	e92d4800 	push	{fp, lr}
800267c4:	e28db004 	add	fp, sp, #4
800267c8:	e24dd008 	sub	sp, sp, #8
800267cc:	e50b0008 	str	r0, [fp, #-8]
800267d0:	e51b3008 	ldr	r3, [fp, #-8]
800267d4:	e3a02000 	mov	r2, #0
800267d8:	e5832000 	str	r2, [r3]
800267dc:	ebffe7a7 	bl	80020680 <popcli>
800267e0:	e1a00000 	nop			@ (mov r0, r0)
800267e4:	e24bd004 	sub	sp, fp, #4
800267e8:	e8bd8800 	pop	{fp, pc}

800267ec <holding>:
800267ec:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
800267f0:	e28db000 	add	fp, sp, #0
800267f4:	e24dd00c 	sub	sp, sp, #12
800267f8:	e50b0008 	str	r0, [fp, #-8]
800267fc:	e51b3008 	ldr	r3, [fp, #-8]
80026800:	e5933000 	ldr	r3, [r3]
80026804:	e1a00003 	mov	r0, r3
80026808:	e28bd000 	add	sp, fp, #0
8002680c:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
80026810:	e12fff1e 	bx	lr

80026814 <swtch>:
80026814:	e92d5ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, ip, lr}
80026818:	e580d000 	str	sp, [r0]
8002681c:	e1a0d001 	mov	sp, r1
80026820:	e8bd5ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, ip, lr}
80026824:	e12fff1e 	bx	lr

80026828 <fetchint>:
80026828:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
8002682c:	e28db000 	add	fp, sp, #0
80026830:	e24dd00c 	sub	sp, sp, #12
80026834:	e50b0008 	str	r0, [fp, #-8]
80026838:	e50b100c 	str	r1, [fp, #-12]
8002683c:	e59f3058 	ldr	r3, [pc, #88]	@ 8002689c <fetchint+0x74>
80026840:	e5933000 	ldr	r3, [r3]
80026844:	e5933000 	ldr	r3, [r3]
80026848:	e51b2008 	ldr	r2, [fp, #-8]
8002684c:	e1520003 	cmp	r2, r3
80026850:	2a000006 	bcs	80026870 <fetchint+0x48>
80026854:	e51b3008 	ldr	r3, [fp, #-8]
80026858:	e2832004 	add	r2, r3, #4
8002685c:	e59f3038 	ldr	r3, [pc, #56]	@ 8002689c <fetchint+0x74>
80026860:	e5933000 	ldr	r3, [r3]
80026864:	e5933000 	ldr	r3, [r3]
80026868:	e1520003 	cmp	r2, r3
8002686c:	9a000001 	bls	80026878 <fetchint+0x50>
80026870:	e3e03000 	mvn	r3, #0
80026874:	ea000004 	b	8002688c <fetchint+0x64>
80026878:	e51b3008 	ldr	r3, [fp, #-8]
8002687c:	e5932000 	ldr	r2, [r3]
80026880:	e51b300c 	ldr	r3, [fp, #-12]
80026884:	e5832000 	str	r2, [r3]
80026888:	e3a03000 	mov	r3, #0
8002688c:	e1a00003 	mov	r0, r3
80026890:	e28bd000 	add	sp, fp, #0
80026894:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
80026898:	e12fff1e 	bx	lr
8002689c:	800b0e98 	.word	0x800b0e98

800268a0 <fetchstr>:
800268a0:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
800268a4:	e28db000 	add	fp, sp, #0
800268a8:	e24dd014 	sub	sp, sp, #20
800268ac:	e50b0010 	str	r0, [fp, #-16]
800268b0:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
800268b4:	e59f3098 	ldr	r3, [pc, #152]	@ 80026954 <fetchstr+0xb4>
800268b8:	e5933000 	ldr	r3, [r3]
800268bc:	e5933000 	ldr	r3, [r3]
800268c0:	e51b2010 	ldr	r2, [fp, #-16]
800268c4:	e1520003 	cmp	r2, r3
800268c8:	3a000001 	bcc	800268d4 <fetchstr+0x34>
800268cc:	e3e03000 	mvn	r3, #0
800268d0:	ea00001b 	b	80026944 <fetchstr+0xa4>
800268d4:	e51b2010 	ldr	r2, [fp, #-16]
800268d8:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
800268dc:	e5832000 	str	r2, [r3]
800268e0:	e59f306c 	ldr	r3, [pc, #108]	@ 80026954 <fetchstr+0xb4>
800268e4:	e5933000 	ldr	r3, [r3]
800268e8:	e5933000 	ldr	r3, [r3]
800268ec:	e50b300c 	str	r3, [fp, #-12]
800268f0:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
800268f4:	e5933000 	ldr	r3, [r3]
800268f8:	e50b3008 	str	r3, [fp, #-8]
800268fc:	ea00000b 	b	80026930 <fetchstr+0x90>
80026900:	e51b3008 	ldr	r3, [fp, #-8]
80026904:	e5d33000 	ldrb	r3, [r3]
80026908:	e3530000 	cmp	r3, #0
8002690c:	1a000004 	bne	80026924 <fetchstr+0x84>
80026910:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
80026914:	e5933000 	ldr	r3, [r3]
80026918:	e51b2008 	ldr	r2, [fp, #-8]
8002691c:	e0423003 	sub	r3, r2, r3
80026920:	ea000007 	b	80026944 <fetchstr+0xa4>
80026924:	e51b3008 	ldr	r3, [fp, #-8]
80026928:	e2833001 	add	r3, r3, #1
8002692c:	e50b3008 	str	r3, [fp, #-8]
80026930:	e51b2008 	ldr	r2, [fp, #-8]
80026934:	e51b300c 	ldr	r3, [fp, #-12]
80026938:	e1520003 	cmp	r2, r3
8002693c:	3affffef 	bcc	80026900 <fetchstr+0x60>
80026940:	e3e03000 	mvn	r3, #0
80026944:	e1a00003 	mov	r0, r3
80026948:	e28bd000 	add	sp, fp, #0
8002694c:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
80026950:	e12fff1e 	bx	lr
80026954:	800b0e98 	.word	0x800b0e98

80026958 <argint>:
80026958:	e92d4800 	push	{fp, lr}
8002695c:	e28db004 	add	fp, sp, #4
80026960:	e24dd008 	sub	sp, sp, #8
80026964:	e50b0008 	str	r0, [fp, #-8]
80026968:	e50b100c 	str	r1, [fp, #-12]
8002696c:	e51b3008 	ldr	r3, [fp, #-8]
80026970:	e3530003 	cmp	r3, #3
80026974:	da000001 	ble	80026980 <argint+0x28>
80026978:	e59f003c 	ldr	r0, [pc, #60]	@ 800269bc <argint+0x64>
8002697c:	ebffec62 	bl	80021b0c <panic>
80026980:	e59f3038 	ldr	r3, [pc, #56]	@ 800269c0 <argint+0x68>
80026984:	e5933000 	ldr	r3, [r3]
80026988:	e5933018 	ldr	r3, [r3, #24]
8002698c:	e2832014 	add	r2, r3, #20
80026990:	e51b3008 	ldr	r3, [fp, #-8]
80026994:	e1a03103 	lsl	r3, r3, #2
80026998:	e0823003 	add	r3, r2, r3
8002699c:	e5933000 	ldr	r3, [r3]
800269a0:	e1a02003 	mov	r2, r3
800269a4:	e51b300c 	ldr	r3, [fp, #-12]
800269a8:	e5832000 	str	r2, [r3]
800269ac:	e3a03000 	mov	r3, #0
800269b0:	e1a00003 	mov	r0, r3
800269b4:	e24bd004 	sub	sp, fp, #4
800269b8:	e8bd8800 	pop	{fp, pc}
800269bc:	80029ffc 	.word	0x80029ffc
800269c0:	800b0e98 	.word	0x800b0e98

800269c4 <argptr>:
800269c4:	e92d4800 	push	{fp, lr}
800269c8:	e28db004 	add	fp, sp, #4
800269cc:	e24dd018 	sub	sp, sp, #24
800269d0:	e50b0010 	str	r0, [fp, #-16]
800269d4:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
800269d8:	e50b2018 	str	r2, [fp, #-24]	@ 0xffffffe8
800269dc:	e24b3008 	sub	r3, fp, #8
800269e0:	e1a01003 	mov	r1, r3
800269e4:	e51b0010 	ldr	r0, [fp, #-16]
800269e8:	ebffffda 	bl	80026958 <argint>
800269ec:	e1a03000 	mov	r3, r0
800269f0:	e3530000 	cmp	r3, #0
800269f4:	aa000001 	bge	80026a00 <argptr+0x3c>
800269f8:	e3e03000 	mvn	r3, #0
800269fc:	ea000015 	b	80026a58 <argptr+0x94>
80026a00:	e59f305c 	ldr	r3, [pc, #92]	@ 80026a64 <argptr+0xa0>
80026a04:	e5933000 	ldr	r3, [r3]
80026a08:	e5933000 	ldr	r3, [r3]
80026a0c:	e51b2008 	ldr	r2, [fp, #-8]
80026a10:	e1530002 	cmp	r3, r2
80026a14:	9a000008 	bls	80026a3c <argptr+0x78>
80026a18:	e51b3008 	ldr	r3, [fp, #-8]
80026a1c:	e1a02003 	mov	r2, r3
80026a20:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80026a24:	e0822003 	add	r2, r2, r3
80026a28:	e59f3034 	ldr	r3, [pc, #52]	@ 80026a64 <argptr+0xa0>
80026a2c:	e5933000 	ldr	r3, [r3]
80026a30:	e5933000 	ldr	r3, [r3]
80026a34:	e1520003 	cmp	r2, r3
80026a38:	9a000001 	bls	80026a44 <argptr+0x80>
80026a3c:	e3e03000 	mvn	r3, #0
80026a40:	ea000004 	b	80026a58 <argptr+0x94>
80026a44:	e51b3008 	ldr	r3, [fp, #-8]
80026a48:	e1a02003 	mov	r2, r3
80026a4c:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
80026a50:	e5832000 	str	r2, [r3]
80026a54:	e3a03000 	mov	r3, #0
80026a58:	e1a00003 	mov	r0, r3
80026a5c:	e24bd004 	sub	sp, fp, #4
80026a60:	e8bd8800 	pop	{fp, pc}
80026a64:	800b0e98 	.word	0x800b0e98

80026a68 <argstr>:
80026a68:	e92d4800 	push	{fp, lr}
80026a6c:	e28db004 	add	fp, sp, #4
80026a70:	e24dd010 	sub	sp, sp, #16
80026a74:	e50b0010 	str	r0, [fp, #-16]
80026a78:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
80026a7c:	e24b3008 	sub	r3, fp, #8
80026a80:	e1a01003 	mov	r1, r3
80026a84:	e51b0010 	ldr	r0, [fp, #-16]
80026a88:	ebffffb2 	bl	80026958 <argint>
80026a8c:	e1a03000 	mov	r3, r0
80026a90:	e3530000 	cmp	r3, #0
80026a94:	aa000001 	bge	80026aa0 <argstr+0x38>
80026a98:	e3e03000 	mvn	r3, #0
80026a9c:	ea000004 	b	80026ab4 <argstr+0x4c>
80026aa0:	e51b3008 	ldr	r3, [fp, #-8]
80026aa4:	e51b1014 	ldr	r1, [fp, #-20]	@ 0xffffffec
80026aa8:	e1a00003 	mov	r0, r3
80026aac:	ebffff7b 	bl	800268a0 <fetchstr>
80026ab0:	e1a03000 	mov	r3, r0
80026ab4:	e1a00003 	mov	r0, r3
80026ab8:	e24bd004 	sub	sp, fp, #4
80026abc:	e8bd8800 	pop	{fp, pc}

80026ac0 <syscall>:
80026ac0:	e92d4800 	push	{fp, lr}
80026ac4:	e28db004 	add	fp, sp, #4
80026ac8:	e24dd008 	sub	sp, sp, #8
80026acc:	e59f30d4 	ldr	r3, [pc, #212]	@ 80026ba8 <syscall+0xe8>
80026ad0:	e5933000 	ldr	r3, [r3]
80026ad4:	e5933018 	ldr	r3, [r3, #24]
80026ad8:	e5933010 	ldr	r3, [r3, #16]
80026adc:	e50b3008 	str	r3, [fp, #-8]
80026ae0:	e51b3008 	ldr	r3, [fp, #-8]
80026ae4:	e3530000 	cmp	r3, #0
80026ae8:	da00001c 	ble	80026b60 <syscall+0xa0>
80026aec:	e51b3008 	ldr	r3, [fp, #-8]
80026af0:	e3530019 	cmp	r3, #25
80026af4:	8a000019 	bhi	80026b60 <syscall+0xa0>
80026af8:	e59f20ac 	ldr	r2, [pc, #172]	@ 80026bac <syscall+0xec>
80026afc:	e51b3008 	ldr	r3, [fp, #-8]
80026b00:	e7923103 	ldr	r3, [r2, r3, lsl #2]
80026b04:	e3530000 	cmp	r3, #0
80026b08:	0a000014 	beq	80026b60 <syscall+0xa0>
80026b0c:	e59f3094 	ldr	r3, [pc, #148]	@ 80026ba8 <syscall+0xe8>
80026b10:	e5933000 	ldr	r3, [r3]
80026b14:	e593207c 	ldr	r2, [r3, #124]	@ 0x7c
80026b18:	e59f3088 	ldr	r3, [pc, #136]	@ 80026ba8 <syscall+0xe8>
80026b1c:	e5933000 	ldr	r3, [r3]
80026b20:	e2822001 	add	r2, r2, #1
80026b24:	e583207c 	str	r2, [r3, #124]	@ 0x7c
80026b28:	e59f207c 	ldr	r2, [pc, #124]	@ 80026bac <syscall+0xec>
80026b2c:	e51b3008 	ldr	r3, [fp, #-8]
80026b30:	e7923103 	ldr	r3, [r2, r3, lsl #2]
80026b34:	e12fff33 	blx	r3
80026b38:	e50b000c 	str	r0, [fp, #-12]
80026b3c:	e51b3008 	ldr	r3, [fp, #-8]
80026b40:	e3530007 	cmp	r3, #7
80026b44:	0a000014 	beq	80026b9c <syscall+0xdc>
80026b48:	e59f3058 	ldr	r3, [pc, #88]	@ 80026ba8 <syscall+0xe8>
80026b4c:	e5933000 	ldr	r3, [r3]
80026b50:	e5933018 	ldr	r3, [r3, #24]
80026b54:	e51b200c 	ldr	r2, [fp, #-12]
80026b58:	e5832010 	str	r2, [r3, #16]
80026b5c:	ea00000e 	b	80026b9c <syscall+0xdc>
80026b60:	e59f3040 	ldr	r3, [pc, #64]	@ 80026ba8 <syscall+0xe8>
80026b64:	e5933000 	ldr	r3, [r3]
80026b68:	e5931010 	ldr	r1, [r3, #16]
80026b6c:	e59f3034 	ldr	r3, [pc, #52]	@ 80026ba8 <syscall+0xe8>
80026b70:	e5933000 	ldr	r3, [r3]
80026b74:	e283206c 	add	r2, r3, #108	@ 0x6c
80026b78:	e51b3008 	ldr	r3, [fp, #-8]
80026b7c:	e59f002c 	ldr	r0, [pc, #44]	@ 80026bb0 <syscall+0xf0>
80026b80:	ebffeb44 	bl	80021898 <cprintf>
80026b84:	e59f301c 	ldr	r3, [pc, #28]	@ 80026ba8 <syscall+0xe8>
80026b88:	e5933000 	ldr	r3, [r3]
80026b8c:	e5933018 	ldr	r3, [r3, #24]
80026b90:	e3e02000 	mvn	r2, #0
80026b94:	e5832010 	str	r2, [r3, #16]
80026b98:	e1a00000 	nop			@ (mov r0, r0)
80026b9c:	e1a00000 	nop			@ (mov r0, r0)
80026ba0:	e24bd004 	sub	sp, fp, #4
80026ba4:	e8bd8800 	pop	{fp, pc}
80026ba8:	800b0e98 	.word	0x800b0e98
80026bac:	8002b04c 	.word	0x8002b04c
80026bb0:	8002a020 	.word	0x8002a020

80026bb4 <argfd>:
80026bb4:	e92d4800 	push	{fp, lr}
80026bb8:	e28db004 	add	fp, sp, #4
80026bbc:	e24dd018 	sub	sp, sp, #24
80026bc0:	e50b0010 	str	r0, [fp, #-16]
80026bc4:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
80026bc8:	e50b2018 	str	r2, [fp, #-24]	@ 0xffffffe8
80026bcc:	e24b300c 	sub	r3, fp, #12
80026bd0:	e1a01003 	mov	r1, r3
80026bd4:	e51b0010 	ldr	r0, [fp, #-16]
80026bd8:	ebffff5e 	bl	80026958 <argint>
80026bdc:	e1a03000 	mov	r3, r0
80026be0:	e3530000 	cmp	r3, #0
80026be4:	aa000001 	bge	80026bf0 <argfd+0x3c>
80026be8:	e3e03000 	mvn	r3, #0
80026bec:	ea00001d 	b	80026c68 <argfd+0xb4>
80026bf0:	e51b300c 	ldr	r3, [fp, #-12]
80026bf4:	e3530000 	cmp	r3, #0
80026bf8:	ba00000b 	blt	80026c2c <argfd+0x78>
80026bfc:	e51b300c 	ldr	r3, [fp, #-12]
80026c00:	e353000f 	cmp	r3, #15
80026c04:	ca000008 	bgt	80026c2c <argfd+0x78>
80026c08:	e59f3064 	ldr	r3, [pc, #100]	@ 80026c74 <argfd+0xc0>
80026c0c:	e5933000 	ldr	r3, [r3]
80026c10:	e51b200c 	ldr	r2, [fp, #-12]
80026c14:	e282200a 	add	r2, r2, #10
80026c18:	e7933102 	ldr	r3, [r3, r2, lsl #2]
80026c1c:	e50b3008 	str	r3, [fp, #-8]
80026c20:	e51b3008 	ldr	r3, [fp, #-8]
80026c24:	e3530000 	cmp	r3, #0
80026c28:	1a000001 	bne	80026c34 <argfd+0x80>
80026c2c:	e3e03000 	mvn	r3, #0
80026c30:	ea00000c 	b	80026c68 <argfd+0xb4>
80026c34:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
80026c38:	e3530000 	cmp	r3, #0
80026c3c:	0a000002 	beq	80026c4c <argfd+0x98>
80026c40:	e51b200c 	ldr	r2, [fp, #-12]
80026c44:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
80026c48:	e5832000 	str	r2, [r3]
80026c4c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80026c50:	e3530000 	cmp	r3, #0
80026c54:	0a000002 	beq	80026c64 <argfd+0xb0>
80026c58:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80026c5c:	e51b2008 	ldr	r2, [fp, #-8]
80026c60:	e5832000 	str	r2, [r3]
80026c64:	e3a03000 	mov	r3, #0
80026c68:	e1a00003 	mov	r0, r3
80026c6c:	e24bd004 	sub	sp, fp, #4
80026c70:	e8bd8800 	pop	{fp, pc}
80026c74:	800b0e98 	.word	0x800b0e98

80026c78 <fdalloc>:
80026c78:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
80026c7c:	e28db000 	add	fp, sp, #0
80026c80:	e24dd014 	sub	sp, sp, #20
80026c84:	e50b0010 	str	r0, [fp, #-16]
80026c88:	e3a03000 	mov	r3, #0
80026c8c:	e50b3008 	str	r3, [fp, #-8]
80026c90:	ea000011 	b	80026cdc <fdalloc+0x64>
80026c94:	e59f3060 	ldr	r3, [pc, #96]	@ 80026cfc <fdalloc+0x84>
80026c98:	e5933000 	ldr	r3, [r3]
80026c9c:	e51b2008 	ldr	r2, [fp, #-8]
80026ca0:	e282200a 	add	r2, r2, #10
80026ca4:	e7933102 	ldr	r3, [r3, r2, lsl #2]
80026ca8:	e3530000 	cmp	r3, #0
80026cac:	1a000007 	bne	80026cd0 <fdalloc+0x58>
80026cb0:	e59f3044 	ldr	r3, [pc, #68]	@ 80026cfc <fdalloc+0x84>
80026cb4:	e5933000 	ldr	r3, [r3]
80026cb8:	e51b2008 	ldr	r2, [fp, #-8]
80026cbc:	e282200a 	add	r2, r2, #10
80026cc0:	e51b1010 	ldr	r1, [fp, #-16]
80026cc4:	e7831102 	str	r1, [r3, r2, lsl #2]
80026cc8:	e51b3008 	ldr	r3, [fp, #-8]
80026ccc:	ea000006 	b	80026cec <fdalloc+0x74>
80026cd0:	e51b3008 	ldr	r3, [fp, #-8]
80026cd4:	e2833001 	add	r3, r3, #1
80026cd8:	e50b3008 	str	r3, [fp, #-8]
80026cdc:	e51b3008 	ldr	r3, [fp, #-8]
80026ce0:	e353000f 	cmp	r3, #15
80026ce4:	daffffea 	ble	80026c94 <fdalloc+0x1c>
80026ce8:	e3e03000 	mvn	r3, #0
80026cec:	e1a00003 	mov	r0, r3
80026cf0:	e28bd000 	add	sp, fp, #0
80026cf4:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
80026cf8:	e12fff1e 	bx	lr
80026cfc:	800b0e98 	.word	0x800b0e98

80026d00 <sys_dup>:
80026d00:	e92d4800 	push	{fp, lr}
80026d04:	e28db004 	add	fp, sp, #4
80026d08:	e24dd008 	sub	sp, sp, #8
80026d0c:	e24b300c 	sub	r3, fp, #12
80026d10:	e1a02003 	mov	r2, r3
80026d14:	e3a01000 	mov	r1, #0
80026d18:	e3a00000 	mov	r0, #0
80026d1c:	ebffffa4 	bl	80026bb4 <argfd>
80026d20:	e1a03000 	mov	r3, r0
80026d24:	e3530000 	cmp	r3, #0
80026d28:	aa000001 	bge	80026d34 <sys_dup+0x34>
80026d2c:	e3e03000 	mvn	r3, #0
80026d30:	ea00000c 	b	80026d68 <sys_dup+0x68>
80026d34:	e51b300c 	ldr	r3, [fp, #-12]
80026d38:	e1a00003 	mov	r0, r3
80026d3c:	ebffffcd 	bl	80026c78 <fdalloc>
80026d40:	e50b0008 	str	r0, [fp, #-8]
80026d44:	e51b3008 	ldr	r3, [fp, #-8]
80026d48:	e3530000 	cmp	r3, #0
80026d4c:	aa000001 	bge	80026d58 <sys_dup+0x58>
80026d50:	e3e03000 	mvn	r3, #0
80026d54:	ea000003 	b	80026d68 <sys_dup+0x68>
80026d58:	e51b300c 	ldr	r3, [fp, #-12]
80026d5c:	e1a00003 	mov	r0, r3
80026d60:	ebffee52 	bl	800226b0 <filedup>
80026d64:	e51b3008 	ldr	r3, [fp, #-8]
80026d68:	e1a00003 	mov	r0, r3
80026d6c:	e24bd004 	sub	sp, fp, #4
80026d70:	e8bd8800 	pop	{fp, pc}

80026d74 <sys_read>:
80026d74:	e92d4800 	push	{fp, lr}
80026d78:	e28db004 	add	fp, sp, #4
80026d7c:	e24dd010 	sub	sp, sp, #16
80026d80:	e24b3008 	sub	r3, fp, #8
80026d84:	e1a02003 	mov	r2, r3
80026d88:	e3a01000 	mov	r1, #0
80026d8c:	e3a00000 	mov	r0, #0
80026d90:	ebffff87 	bl	80026bb4 <argfd>
80026d94:	e1a03000 	mov	r3, r0
80026d98:	e3530000 	cmp	r3, #0
80026d9c:	ba00000e 	blt	80026ddc <sys_read+0x68>
80026da0:	e24b300c 	sub	r3, fp, #12
80026da4:	e1a01003 	mov	r1, r3
80026da8:	e3a00002 	mov	r0, #2
80026dac:	ebfffee9 	bl	80026958 <argint>
80026db0:	e1a03000 	mov	r3, r0
80026db4:	e3530000 	cmp	r3, #0
80026db8:	ba000007 	blt	80026ddc <sys_read+0x68>
80026dbc:	e51b200c 	ldr	r2, [fp, #-12]
80026dc0:	e24b3010 	sub	r3, fp, #16
80026dc4:	e1a01003 	mov	r1, r3
80026dc8:	e3a00001 	mov	r0, #1
80026dcc:	ebfffefc 	bl	800269c4 <argptr>
80026dd0:	e1a03000 	mov	r3, r0
80026dd4:	e3530000 	cmp	r3, #0
80026dd8:	aa000001 	bge	80026de4 <sys_read+0x70>
80026ddc:	e3e03000 	mvn	r3, #0
80026de0:	ea000005 	b	80026dfc <sys_read+0x88>
80026de4:	e51b3008 	ldr	r3, [fp, #-8]
80026de8:	e51b1010 	ldr	r1, [fp, #-16]
80026dec:	e51b200c 	ldr	r2, [fp, #-12]
80026df0:	e1a00003 	mov	r0, r3
80026df4:	ebffee9e 	bl	80022874 <fileread>
80026df8:	e1a03000 	mov	r3, r0
80026dfc:	e1a00003 	mov	r0, r3
80026e00:	e24bd004 	sub	sp, fp, #4
80026e04:	e8bd8800 	pop	{fp, pc}

80026e08 <sys_write>:
80026e08:	e92d4800 	push	{fp, lr}
80026e0c:	e28db004 	add	fp, sp, #4
80026e10:	e24dd010 	sub	sp, sp, #16
80026e14:	e24b3008 	sub	r3, fp, #8
80026e18:	e1a02003 	mov	r2, r3
80026e1c:	e3a01000 	mov	r1, #0
80026e20:	e3a00000 	mov	r0, #0
80026e24:	ebffff62 	bl	80026bb4 <argfd>
80026e28:	e1a03000 	mov	r3, r0
80026e2c:	e3530000 	cmp	r3, #0
80026e30:	ba00000e 	blt	80026e70 <sys_write+0x68>
80026e34:	e24b300c 	sub	r3, fp, #12
80026e38:	e1a01003 	mov	r1, r3
80026e3c:	e3a00002 	mov	r0, #2
80026e40:	ebfffec4 	bl	80026958 <argint>
80026e44:	e1a03000 	mov	r3, r0
80026e48:	e3530000 	cmp	r3, #0
80026e4c:	ba000007 	blt	80026e70 <sys_write+0x68>
80026e50:	e51b200c 	ldr	r2, [fp, #-12]
80026e54:	e24b3010 	sub	r3, fp, #16
80026e58:	e1a01003 	mov	r1, r3
80026e5c:	e3a00001 	mov	r0, #1
80026e60:	ebfffed7 	bl	800269c4 <argptr>
80026e64:	e1a03000 	mov	r3, r0
80026e68:	e3530000 	cmp	r3, #0
80026e6c:	aa000001 	bge	80026e78 <sys_write+0x70>
80026e70:	e3e03000 	mvn	r3, #0
80026e74:	ea000005 	b	80026e90 <sys_write+0x88>
80026e78:	e51b3008 	ldr	r3, [fp, #-8]
80026e7c:	e51b1010 	ldr	r1, [fp, #-16]
80026e80:	e51b200c 	ldr	r2, [fp, #-12]
80026e84:	e1a00003 	mov	r0, r3
80026e88:	ebffeeb6 	bl	80022968 <filewrite>
80026e8c:	e1a03000 	mov	r3, r0
80026e90:	e1a00003 	mov	r0, r3
80026e94:	e24bd004 	sub	sp, fp, #4
80026e98:	e8bd8800 	pop	{fp, pc}

80026e9c <sys_close>:
80026e9c:	e92d4800 	push	{fp, lr}
80026ea0:	e28db004 	add	fp, sp, #4
80026ea4:	e24dd008 	sub	sp, sp, #8
80026ea8:	e24b200c 	sub	r2, fp, #12
80026eac:	e24b3008 	sub	r3, fp, #8
80026eb0:	e1a01003 	mov	r1, r3
80026eb4:	e3a00000 	mov	r0, #0
80026eb8:	ebffff3d 	bl	80026bb4 <argfd>
80026ebc:	e1a03000 	mov	r3, r0
80026ec0:	e3530000 	cmp	r3, #0
80026ec4:	aa000001 	bge	80026ed0 <sys_close+0x34>
80026ec8:	e3e03000 	mvn	r3, #0
80026ecc:	ea000009 	b	80026ef8 <sys_close+0x5c>
80026ed0:	e59f302c 	ldr	r3, [pc, #44]	@ 80026f04 <sys_close+0x68>
80026ed4:	e5933000 	ldr	r3, [r3]
80026ed8:	e51b2008 	ldr	r2, [fp, #-8]
80026edc:	e282200a 	add	r2, r2, #10
80026ee0:	e3a01000 	mov	r1, #0
80026ee4:	e7831102 	str	r1, [r3, r2, lsl #2]
80026ee8:	e51b300c 	ldr	r3, [fp, #-12]
80026eec:	e1a00003 	mov	r0, r3
80026ef0:	ebffee07 	bl	80022714 <fileclose>
80026ef4:	e3a03000 	mov	r3, #0
80026ef8:	e1a00003 	mov	r0, r3
80026efc:	e24bd004 	sub	sp, fp, #4
80026f00:	e8bd8800 	pop	{fp, pc}
80026f04:	800b0e98 	.word	0x800b0e98

80026f08 <sys_fstat>:
80026f08:	e92d4800 	push	{fp, lr}
80026f0c:	e28db004 	add	fp, sp, #4
80026f10:	e24dd008 	sub	sp, sp, #8
80026f14:	e24b3008 	sub	r3, fp, #8
80026f18:	e1a02003 	mov	r2, r3
80026f1c:	e3a01000 	mov	r1, #0
80026f20:	e3a00000 	mov	r0, #0
80026f24:	ebffff22 	bl	80026bb4 <argfd>
80026f28:	e1a03000 	mov	r3, r0
80026f2c:	e3530000 	cmp	r3, #0
80026f30:	ba000007 	blt	80026f54 <sys_fstat+0x4c>
80026f34:	e24b300c 	sub	r3, fp, #12
80026f38:	e3a02014 	mov	r2, #20
80026f3c:	e1a01003 	mov	r1, r3
80026f40:	e3a00001 	mov	r0, #1
80026f44:	ebfffe9e 	bl	800269c4 <argptr>
80026f48:	e1a03000 	mov	r3, r0
80026f4c:	e3530000 	cmp	r3, #0
80026f50:	aa000001 	bge	80026f5c <sys_fstat+0x54>
80026f54:	e3e03000 	mvn	r3, #0
80026f58:	ea000005 	b	80026f74 <sys_fstat+0x6c>
80026f5c:	e51b3008 	ldr	r3, [fp, #-8]
80026f60:	e51b200c 	ldr	r2, [fp, #-12]
80026f64:	e1a01002 	mov	r1, r2
80026f68:	e1a00003 	mov	r0, r3
80026f6c:	ebffee24 	bl	80022804 <filestat>
80026f70:	e1a03000 	mov	r3, r0
80026f74:	e1a00003 	mov	r0, r3
80026f78:	e24bd004 	sub	sp, fp, #4
80026f7c:	e8bd8800 	pop	{fp, pc}

80026f80 <sys_link>:
80026f80:	e92d4800 	push	{fp, lr}
80026f84:	e28db004 	add	fp, sp, #4
80026f88:	e24dd020 	sub	sp, sp, #32
80026f8c:	e24b3024 	sub	r3, fp, #36	@ 0x24
80026f90:	e1a01003 	mov	r1, r3
80026f94:	e3a00000 	mov	r0, #0
80026f98:	ebfffeb2 	bl	80026a68 <argstr>
80026f9c:	e1a03000 	mov	r3, r0
80026fa0:	e3530000 	cmp	r3, #0
80026fa4:	ba000006 	blt	80026fc4 <sys_link+0x44>
80026fa8:	e24b3020 	sub	r3, fp, #32
80026fac:	e1a01003 	mov	r1, r3
80026fb0:	e3a00001 	mov	r0, #1
80026fb4:	ebfffeab 	bl	80026a68 <argstr>
80026fb8:	e1a03000 	mov	r3, r0
80026fbc:	e3530000 	cmp	r3, #0
80026fc0:	aa000001 	bge	80026fcc <sys_link+0x4c>
80026fc4:	e3e03000 	mvn	r3, #0
80026fc8:	ea000055 	b	80027124 <sys_link+0x1a4>
80026fcc:	e51b3024 	ldr	r3, [fp, #-36]	@ 0xffffffdc
80026fd0:	e1a00003 	mov	r0, r3
80026fd4:	ebfff46c 	bl	8002418c <namei>
80026fd8:	e50b0008 	str	r0, [fp, #-8]
80026fdc:	e51b3008 	ldr	r3, [fp, #-8]
80026fe0:	e3530000 	cmp	r3, #0
80026fe4:	1a000001 	bne	80026ff0 <sys_link+0x70>
80026fe8:	e3e03000 	mvn	r3, #0
80026fec:	ea00004c 	b	80027124 <sys_link+0x1a4>
80026ff0:	ebfff53e 	bl	800244f0 <begin_trans>
80026ff4:	e51b0008 	ldr	r0, [fp, #-8]
80026ff8:	ebfff090 	bl	80023240 <ilock>
80026ffc:	e51b3008 	ldr	r3, [fp, #-8]
80027000:	e1d331f0 	ldrsh	r3, [r3, #16]
80027004:	e3530001 	cmp	r3, #1
80027008:	1a000004 	bne	80027020 <sys_link+0xa0>
8002700c:	e51b0008 	ldr	r0, [fp, #-8]
80027010:	ebfff14b 	bl	80023544 <iunlockput>
80027014:	ebfff549 	bl	80024540 <commit_trans>
80027018:	e3e03000 	mvn	r3, #0
8002701c:	ea000040 	b	80027124 <sys_link+0x1a4>
80027020:	e51b3008 	ldr	r3, [fp, #-8]
80027024:	e1d331f6 	ldrsh	r3, [r3, #22]
80027028:	e6ff3073 	uxth	r3, r3
8002702c:	e2833001 	add	r3, r3, #1
80027030:	e6ff3073 	uxth	r3, r3
80027034:	e6bf2073 	sxth	r2, r3
80027038:	e51b3008 	ldr	r3, [fp, #-8]
8002703c:	e1c321b6 	strh	r2, [r3, #22]
80027040:	e51b0008 	ldr	r0, [fp, #-8]
80027044:	ebffefe3 	bl	80022fd8 <iupdate>
80027048:	e51b0008 	ldr	r0, [fp, #-8]
8002704c:	ebfff0df 	bl	800233d0 <iunlock>
80027050:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
80027054:	e24b201c 	sub	r2, fp, #28
80027058:	e1a01002 	mov	r1, r2
8002705c:	e1a00003 	mov	r0, r3
80027060:	ebfff456 	bl	800241c0 <nameiparent>
80027064:	e50b000c 	str	r0, [fp, #-12]
80027068:	e51b300c 	ldr	r3, [fp, #-12]
8002706c:	e3530000 	cmp	r3, #0
80027070:	0a00001a 	beq	800270e0 <sys_link+0x160>
80027074:	e51b000c 	ldr	r0, [fp, #-12]
80027078:	ebfff070 	bl	80023240 <ilock>
8002707c:	e51b300c 	ldr	r3, [fp, #-12]
80027080:	e5932000 	ldr	r2, [r3]
80027084:	e51b3008 	ldr	r3, [fp, #-8]
80027088:	e5933000 	ldr	r3, [r3]
8002708c:	e1520003 	cmp	r2, r3
80027090:	1a000008 	bne	800270b8 <sys_link+0x138>
80027094:	e51b3008 	ldr	r3, [fp, #-8]
80027098:	e5932004 	ldr	r2, [r3, #4]
8002709c:	e24b301c 	sub	r3, fp, #28
800270a0:	e1a01003 	mov	r1, r3
800270a4:	e51b000c 	ldr	r0, [fp, #-12]
800270a8:	ebfff361 	bl	80023e34 <dirlink>
800270ac:	e1a03000 	mov	r3, r0
800270b0:	e3530000 	cmp	r3, #0
800270b4:	aa000002 	bge	800270c4 <sys_link+0x144>
800270b8:	e51b000c 	ldr	r0, [fp, #-12]
800270bc:	ebfff120 	bl	80023544 <iunlockput>
800270c0:	ea000007 	b	800270e4 <sys_link+0x164>
800270c4:	e51b000c 	ldr	r0, [fp, #-12]
800270c8:	ebfff11d 	bl	80023544 <iunlockput>
800270cc:	e51b0008 	ldr	r0, [fp, #-8]
800270d0:	ebfff0e0 	bl	80023458 <iput>
800270d4:	ebfff519 	bl	80024540 <commit_trans>
800270d8:	e3a03000 	mov	r3, #0
800270dc:	ea000010 	b	80027124 <sys_link+0x1a4>
800270e0:	e1a00000 	nop			@ (mov r0, r0)
800270e4:	e51b0008 	ldr	r0, [fp, #-8]
800270e8:	ebfff054 	bl	80023240 <ilock>
800270ec:	e51b3008 	ldr	r3, [fp, #-8]
800270f0:	e1d331f6 	ldrsh	r3, [r3, #22]
800270f4:	e6ff3073 	uxth	r3, r3
800270f8:	e2433001 	sub	r3, r3, #1
800270fc:	e6ff3073 	uxth	r3, r3
80027100:	e6bf2073 	sxth	r2, r3
80027104:	e51b3008 	ldr	r3, [fp, #-8]
80027108:	e1c321b6 	strh	r2, [r3, #22]
8002710c:	e51b0008 	ldr	r0, [fp, #-8]
80027110:	ebffefb0 	bl	80022fd8 <iupdate>
80027114:	e51b0008 	ldr	r0, [fp, #-8]
80027118:	ebfff109 	bl	80023544 <iunlockput>
8002711c:	ebfff507 	bl	80024540 <commit_trans>
80027120:	e3e03000 	mvn	r3, #0
80027124:	e1a00003 	mov	r0, r3
80027128:	e24bd004 	sub	sp, fp, #4
8002712c:	e8bd8800 	pop	{fp, pc}

80027130 <isdirempty>:
80027130:	e92d4800 	push	{fp, lr}
80027134:	e28db004 	add	fp, sp, #4
80027138:	e24dd020 	sub	sp, sp, #32
8002713c:	e50b0020 	str	r0, [fp, #-32]	@ 0xffffffe0
80027140:	e3a03020 	mov	r3, #32
80027144:	e50b3008 	str	r3, [fp, #-8]
80027148:	ea000011 	b	80027194 <isdirempty+0x64>
8002714c:	e51b2008 	ldr	r2, [fp, #-8]
80027150:	e24b1018 	sub	r1, fp, #24
80027154:	e3a03010 	mov	r3, #16
80027158:	e51b0020 	ldr	r0, [fp, #-32]	@ 0xffffffe0
8002715c:	ebfff1e3 	bl	800238f0 <readi>
80027160:	e1a03000 	mov	r3, r0
80027164:	e3530010 	cmp	r3, #16
80027168:	0a000001 	beq	80027174 <isdirempty+0x44>
8002716c:	e59f0044 	ldr	r0, [pc, #68]	@ 800271b8 <isdirempty+0x88>
80027170:	ebffea65 	bl	80021b0c <panic>
80027174:	e15b31b8 	ldrh	r3, [fp, #-24]	@ 0xffffffe8
80027178:	e3530000 	cmp	r3, #0
8002717c:	0a000001 	beq	80027188 <isdirempty+0x58>
80027180:	e3a03000 	mov	r3, #0
80027184:	ea000008 	b	800271ac <isdirempty+0x7c>
80027188:	e51b3008 	ldr	r3, [fp, #-8]
8002718c:	e2833010 	add	r3, r3, #16
80027190:	e50b3008 	str	r3, [fp, #-8]
80027194:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
80027198:	e5932018 	ldr	r2, [r3, #24]
8002719c:	e51b3008 	ldr	r3, [fp, #-8]
800271a0:	e1520003 	cmp	r2, r3
800271a4:	8affffe8 	bhi	8002714c <isdirempty+0x1c>
800271a8:	e3a03001 	mov	r3, #1
800271ac:	e1a00003 	mov	r0, r3
800271b0:	e24bd004 	sub	sp, fp, #4
800271b4:	e8bd8800 	pop	{fp, pc}
800271b8:	8002a03c 	.word	0x8002a03c

800271bc <sys_unlink>:
800271bc:	e92d4800 	push	{fp, lr}
800271c0:	e28db004 	add	fp, sp, #4
800271c4:	e24dd030 	sub	sp, sp, #48	@ 0x30
800271c8:	e24b3030 	sub	r3, fp, #48	@ 0x30
800271cc:	e1a01003 	mov	r1, r3
800271d0:	e3a00000 	mov	r0, #0
800271d4:	ebfffe23 	bl	80026a68 <argstr>
800271d8:	e1a03000 	mov	r3, r0
800271dc:	e3530000 	cmp	r3, #0
800271e0:	aa000001 	bge	800271ec <sys_unlink+0x30>
800271e4:	e3e03000 	mvn	r3, #0
800271e8:	ea00006d 	b	800273a4 <sys_unlink+0x1e8>
800271ec:	e51b3030 	ldr	r3, [fp, #-48]	@ 0xffffffd0
800271f0:	e24b202c 	sub	r2, fp, #44	@ 0x2c
800271f4:	e1a01002 	mov	r1, r2
800271f8:	e1a00003 	mov	r0, r3
800271fc:	ebfff3ef 	bl	800241c0 <nameiparent>
80027200:	e50b0008 	str	r0, [fp, #-8]
80027204:	e51b3008 	ldr	r3, [fp, #-8]
80027208:	e3530000 	cmp	r3, #0
8002720c:	1a000001 	bne	80027218 <sys_unlink+0x5c>
80027210:	e3e03000 	mvn	r3, #0
80027214:	ea000062 	b	800273a4 <sys_unlink+0x1e8>
80027218:	ebfff4b4 	bl	800244f0 <begin_trans>
8002721c:	e51b0008 	ldr	r0, [fp, #-8]
80027220:	ebfff006 	bl	80023240 <ilock>
80027224:	e24b302c 	sub	r3, fp, #44	@ 0x2c
80027228:	e59f1180 	ldr	r1, [pc, #384]	@ 800273b0 <sys_unlink+0x1f4>
8002722c:	e1a00003 	mov	r0, r3
80027230:	ebfff2b0 	bl	80023cf8 <namecmp>
80027234:	e1a03000 	mov	r3, r0
80027238:	e3530000 	cmp	r3, #0
8002723c:	0a000051 	beq	80027388 <sys_unlink+0x1cc>
80027240:	e24b302c 	sub	r3, fp, #44	@ 0x2c
80027244:	e59f1168 	ldr	r1, [pc, #360]	@ 800273b4 <sys_unlink+0x1f8>
80027248:	e1a00003 	mov	r0, r3
8002724c:	ebfff2a9 	bl	80023cf8 <namecmp>
80027250:	e1a03000 	mov	r3, r0
80027254:	e3530000 	cmp	r3, #0
80027258:	0a00004a 	beq	80027388 <sys_unlink+0x1cc>
8002725c:	e24b2034 	sub	r2, fp, #52	@ 0x34
80027260:	e24b302c 	sub	r3, fp, #44	@ 0x2c
80027264:	e1a01003 	mov	r1, r3
80027268:	e51b0008 	ldr	r0, [fp, #-8]
8002726c:	ebfff2ae 	bl	80023d2c <dirlookup>
80027270:	e50b000c 	str	r0, [fp, #-12]
80027274:	e51b300c 	ldr	r3, [fp, #-12]
80027278:	e3530000 	cmp	r3, #0
8002727c:	0a000043 	beq	80027390 <sys_unlink+0x1d4>
80027280:	e51b000c 	ldr	r0, [fp, #-12]
80027284:	ebffefed 	bl	80023240 <ilock>
80027288:	e51b300c 	ldr	r3, [fp, #-12]
8002728c:	e1d331f6 	ldrsh	r3, [r3, #22]
80027290:	e3530000 	cmp	r3, #0
80027294:	ca000001 	bgt	800272a0 <sys_unlink+0xe4>
80027298:	e59f0118 	ldr	r0, [pc, #280]	@ 800273b8 <sys_unlink+0x1fc>
8002729c:	ebffea1a 	bl	80021b0c <panic>
800272a0:	e51b300c 	ldr	r3, [fp, #-12]
800272a4:	e1d331f0 	ldrsh	r3, [r3, #16]
800272a8:	e3530001 	cmp	r3, #1
800272ac:	1a000007 	bne	800272d0 <sys_unlink+0x114>
800272b0:	e51b000c 	ldr	r0, [fp, #-12]
800272b4:	ebffff9d 	bl	80027130 <isdirempty>
800272b8:	e1a03000 	mov	r3, r0
800272bc:	e3530000 	cmp	r3, #0
800272c0:	1a000002 	bne	800272d0 <sys_unlink+0x114>
800272c4:	e51b000c 	ldr	r0, [fp, #-12]
800272c8:	ebfff09d 	bl	80023544 <iunlockput>
800272cc:	ea000030 	b	80027394 <sys_unlink+0x1d8>
800272d0:	e24b301c 	sub	r3, fp, #28
800272d4:	e3a02010 	mov	r2, #16
800272d8:	e3a01000 	mov	r1, #0
800272dc:	e1a00003 	mov	r0, r3
800272e0:	ebffe346 	bl	80020000 <memset>
800272e4:	e51b2034 	ldr	r2, [fp, #-52]	@ 0xffffffcc
800272e8:	e24b101c 	sub	r1, fp, #28
800272ec:	e3a03010 	mov	r3, #16
800272f0:	e51b0008 	ldr	r0, [fp, #-8]
800272f4:	ebfff1f8 	bl	80023adc <writei>
800272f8:	e1a03000 	mov	r3, r0
800272fc:	e3530010 	cmp	r3, #16
80027300:	0a000001 	beq	8002730c <sys_unlink+0x150>
80027304:	e59f00b0 	ldr	r0, [pc, #176]	@ 800273bc <sys_unlink+0x200>
80027308:	ebffe9ff 	bl	80021b0c <panic>
8002730c:	e51b300c 	ldr	r3, [fp, #-12]
80027310:	e1d331f0 	ldrsh	r3, [r3, #16]
80027314:	e3530001 	cmp	r3, #1
80027318:	1a000009 	bne	80027344 <sys_unlink+0x188>
8002731c:	e51b3008 	ldr	r3, [fp, #-8]
80027320:	e1d331f6 	ldrsh	r3, [r3, #22]
80027324:	e6ff3073 	uxth	r3, r3
80027328:	e2433001 	sub	r3, r3, #1
8002732c:	e6ff3073 	uxth	r3, r3
80027330:	e6bf2073 	sxth	r2, r3
80027334:	e51b3008 	ldr	r3, [fp, #-8]
80027338:	e1c321b6 	strh	r2, [r3, #22]
8002733c:	e51b0008 	ldr	r0, [fp, #-8]
80027340:	ebffef24 	bl	80022fd8 <iupdate>
80027344:	e51b0008 	ldr	r0, [fp, #-8]
80027348:	ebfff07d 	bl	80023544 <iunlockput>
8002734c:	e51b300c 	ldr	r3, [fp, #-12]
80027350:	e1d331f6 	ldrsh	r3, [r3, #22]
80027354:	e6ff3073 	uxth	r3, r3
80027358:	e2433001 	sub	r3, r3, #1
8002735c:	e6ff3073 	uxth	r3, r3
80027360:	e6bf2073 	sxth	r2, r3
80027364:	e51b300c 	ldr	r3, [fp, #-12]
80027368:	e1c321b6 	strh	r2, [r3, #22]
8002736c:	e51b000c 	ldr	r0, [fp, #-12]
80027370:	ebffef18 	bl	80022fd8 <iupdate>
80027374:	e51b000c 	ldr	r0, [fp, #-12]
80027378:	ebfff071 	bl	80023544 <iunlockput>
8002737c:	ebfff46f 	bl	80024540 <commit_trans>
80027380:	e3a03000 	mov	r3, #0
80027384:	ea000006 	b	800273a4 <sys_unlink+0x1e8>
80027388:	e1a00000 	nop			@ (mov r0, r0)
8002738c:	ea000000 	b	80027394 <sys_unlink+0x1d8>
80027390:	e1a00000 	nop			@ (mov r0, r0)
80027394:	e51b0008 	ldr	r0, [fp, #-8]
80027398:	ebfff069 	bl	80023544 <iunlockput>
8002739c:	ebfff467 	bl	80024540 <commit_trans>
800273a0:	e3e03000 	mvn	r3, #0
800273a4:	e1a00003 	mov	r0, r3
800273a8:	e24bd004 	sub	sp, fp, #4
800273ac:	e8bd8800 	pop	{fp, pc}
800273b0:	8002a050 	.word	0x8002a050
800273b4:	8002a054 	.word	0x8002a054
800273b8:	8002a058 	.word	0x8002a058
800273bc:	8002a06c 	.word	0x8002a06c

800273c0 <create>:
800273c0:	e92d4800 	push	{fp, lr}
800273c4:	e28db004 	add	fp, sp, #4
800273c8:	e24dd030 	sub	sp, sp, #48	@ 0x30
800273cc:	e50b0028 	str	r0, [fp, #-40]	@ 0xffffffd8
800273d0:	e1a00001 	mov	r0, r1
800273d4:	e1a01002 	mov	r1, r2
800273d8:	e1a02003 	mov	r2, r3
800273dc:	e1a03000 	mov	r3, r0
800273e0:	e14b32ba 	strh	r3, [fp, #-42]	@ 0xffffffd6
800273e4:	e1a03001 	mov	r3, r1
800273e8:	e14b32bc 	strh	r3, [fp, #-44]	@ 0xffffffd4
800273ec:	e1a03002 	mov	r3, r2
800273f0:	e14b32be 	strh	r3, [fp, #-46]	@ 0xffffffd2
800273f4:	e24b3020 	sub	r3, fp, #32
800273f8:	e1a01003 	mov	r1, r3
800273fc:	e51b0028 	ldr	r0, [fp, #-40]	@ 0xffffffd8
80027400:	ebfff36e 	bl	800241c0 <nameiparent>
80027404:	e50b0008 	str	r0, [fp, #-8]
80027408:	e51b3008 	ldr	r3, [fp, #-8]
8002740c:	e3530000 	cmp	r3, #0
80027410:	1a000001 	bne	8002741c <create+0x5c>
80027414:	e3a03000 	mov	r3, #0
80027418:	ea000063 	b	800275ac <create+0x1ec>
8002741c:	e51b0008 	ldr	r0, [fp, #-8]
80027420:	ebffef86 	bl	80023240 <ilock>
80027424:	e24b2010 	sub	r2, fp, #16
80027428:	e24b3020 	sub	r3, fp, #32
8002742c:	e1a01003 	mov	r1, r3
80027430:	e51b0008 	ldr	r0, [fp, #-8]
80027434:	ebfff23c 	bl	80023d2c <dirlookup>
80027438:	e50b000c 	str	r0, [fp, #-12]
8002743c:	e51b300c 	ldr	r3, [fp, #-12]
80027440:	e3530000 	cmp	r3, #0
80027444:	0a000010 	beq	8002748c <create+0xcc>
80027448:	e51b0008 	ldr	r0, [fp, #-8]
8002744c:	ebfff03c 	bl	80023544 <iunlockput>
80027450:	e51b000c 	ldr	r0, [fp, #-12]
80027454:	ebffef79 	bl	80023240 <ilock>
80027458:	e15b32fa 	ldrsh	r3, [fp, #-42]	@ 0xffffffd6
8002745c:	e3530002 	cmp	r3, #2
80027460:	1a000005 	bne	8002747c <create+0xbc>
80027464:	e51b300c 	ldr	r3, [fp, #-12]
80027468:	e1d331f0 	ldrsh	r3, [r3, #16]
8002746c:	e3530002 	cmp	r3, #2
80027470:	1a000001 	bne	8002747c <create+0xbc>
80027474:	e51b300c 	ldr	r3, [fp, #-12]
80027478:	ea00004b 	b	800275ac <create+0x1ec>
8002747c:	e51b000c 	ldr	r0, [fp, #-12]
80027480:	ebfff02f 	bl	80023544 <iunlockput>
80027484:	e3a03000 	mov	r3, #0
80027488:	ea000047 	b	800275ac <create+0x1ec>
8002748c:	e51b3008 	ldr	r3, [fp, #-8]
80027490:	e5933000 	ldr	r3, [r3]
80027494:	e15b22fa 	ldrsh	r2, [fp, #-42]	@ 0xffffffd6
80027498:	e1a01002 	mov	r1, r2
8002749c:	e1a00003 	mov	r0, r3
800274a0:	ebffee8c 	bl	80022ed8 <ialloc>
800274a4:	e50b000c 	str	r0, [fp, #-12]
800274a8:	e51b300c 	ldr	r3, [fp, #-12]
800274ac:	e3530000 	cmp	r3, #0
800274b0:	1a000001 	bne	800274bc <create+0xfc>
800274b4:	e59f00fc 	ldr	r0, [pc, #252]	@ 800275b8 <create+0x1f8>
800274b8:	ebffe993 	bl	80021b0c <panic>
800274bc:	e51b000c 	ldr	r0, [fp, #-12]
800274c0:	ebffef5e 	bl	80023240 <ilock>
800274c4:	e51b300c 	ldr	r3, [fp, #-12]
800274c8:	e15b22bc 	ldrh	r2, [fp, #-44]	@ 0xffffffd4
800274cc:	e1c321b2 	strh	r2, [r3, #18]
800274d0:	e51b300c 	ldr	r3, [fp, #-12]
800274d4:	e15b22be 	ldrh	r2, [fp, #-46]	@ 0xffffffd2
800274d8:	e1c321b4 	strh	r2, [r3, #20]
800274dc:	e51b300c 	ldr	r3, [fp, #-12]
800274e0:	e3a02001 	mov	r2, #1
800274e4:	e1c321b6 	strh	r2, [r3, #22]
800274e8:	e51b000c 	ldr	r0, [fp, #-12]
800274ec:	ebffeeb9 	bl	80022fd8 <iupdate>
800274f0:	e15b32fa 	ldrsh	r3, [fp, #-42]	@ 0xffffffd6
800274f4:	e3530001 	cmp	r3, #1
800274f8:	1a00001d 	bne	80027574 <create+0x1b4>
800274fc:	e51b3008 	ldr	r3, [fp, #-8]
80027500:	e1d331f6 	ldrsh	r3, [r3, #22]
80027504:	e6ff3073 	uxth	r3, r3
80027508:	e2833001 	add	r3, r3, #1
8002750c:	e6ff3073 	uxth	r3, r3
80027510:	e6bf2073 	sxth	r2, r3
80027514:	e51b3008 	ldr	r3, [fp, #-8]
80027518:	e1c321b6 	strh	r2, [r3, #22]
8002751c:	e51b0008 	ldr	r0, [fp, #-8]
80027520:	ebffeeac 	bl	80022fd8 <iupdate>
80027524:	e51b300c 	ldr	r3, [fp, #-12]
80027528:	e5933004 	ldr	r3, [r3, #4]
8002752c:	e1a02003 	mov	r2, r3
80027530:	e59f1084 	ldr	r1, [pc, #132]	@ 800275bc <create+0x1fc>
80027534:	e51b000c 	ldr	r0, [fp, #-12]
80027538:	ebfff23d 	bl	80023e34 <dirlink>
8002753c:	e1a03000 	mov	r3, r0
80027540:	e3530000 	cmp	r3, #0
80027544:	ba000008 	blt	8002756c <create+0x1ac>
80027548:	e51b3008 	ldr	r3, [fp, #-8]
8002754c:	e5933004 	ldr	r3, [r3, #4]
80027550:	e1a02003 	mov	r2, r3
80027554:	e59f1064 	ldr	r1, [pc, #100]	@ 800275c0 <create+0x200>
80027558:	e51b000c 	ldr	r0, [fp, #-12]
8002755c:	ebfff234 	bl	80023e34 <dirlink>
80027560:	e1a03000 	mov	r3, r0
80027564:	e3530000 	cmp	r3, #0
80027568:	aa000001 	bge	80027574 <create+0x1b4>
8002756c:	e59f0050 	ldr	r0, [pc, #80]	@ 800275c4 <create+0x204>
80027570:	ebffe965 	bl	80021b0c <panic>
80027574:	e51b300c 	ldr	r3, [fp, #-12]
80027578:	e5932004 	ldr	r2, [r3, #4]
8002757c:	e24b3020 	sub	r3, fp, #32
80027580:	e1a01003 	mov	r1, r3
80027584:	e51b0008 	ldr	r0, [fp, #-8]
80027588:	ebfff229 	bl	80023e34 <dirlink>
8002758c:	e1a03000 	mov	r3, r0
80027590:	e3530000 	cmp	r3, #0
80027594:	aa000001 	bge	800275a0 <create+0x1e0>
80027598:	e59f0028 	ldr	r0, [pc, #40]	@ 800275c8 <create+0x208>
8002759c:	ebffe95a 	bl	80021b0c <panic>
800275a0:	e51b0008 	ldr	r0, [fp, #-8]
800275a4:	ebffefe6 	bl	80023544 <iunlockput>
800275a8:	e51b300c 	ldr	r3, [fp, #-12]
800275ac:	e1a00003 	mov	r0, r3
800275b0:	e24bd004 	sub	sp, fp, #4
800275b4:	e8bd8800 	pop	{fp, pc}
800275b8:	8002a07c 	.word	0x8002a07c
800275bc:	8002a050 	.word	0x8002a050
800275c0:	8002a054 	.word	0x8002a054
800275c4:	8002a08c 	.word	0x8002a08c
800275c8:	8002a098 	.word	0x8002a098

800275cc <sys_open>:
800275cc:	e92d4800 	push	{fp, lr}
800275d0:	e28db004 	add	fp, sp, #4
800275d4:	e24dd018 	sub	sp, sp, #24
800275d8:	e24b3014 	sub	r3, fp, #20
800275dc:	e1a01003 	mov	r1, r3
800275e0:	e3a00000 	mov	r0, #0
800275e4:	ebfffd1f 	bl	80026a68 <argstr>
800275e8:	e1a03000 	mov	r3, r0
800275ec:	e3530000 	cmp	r3, #0
800275f0:	ba000006 	blt	80027610 <sys_open+0x44>
800275f4:	e24b3018 	sub	r3, fp, #24
800275f8:	e1a01003 	mov	r1, r3
800275fc:	e3a00001 	mov	r0, #1
80027600:	ebfffcd4 	bl	80026958 <argint>
80027604:	e1a03000 	mov	r3, r0
80027608:	e3530000 	cmp	r3, #0
8002760c:	aa000001 	bge	80027618 <sys_open+0x4c>
80027610:	e3e03000 	mvn	r3, #0
80027614:	ea00005d 	b	80027790 <sys_open+0x1c4>
80027618:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
8002761c:	e2033c02 	and	r3, r3, #512	@ 0x200
80027620:	e3530000 	cmp	r3, #0
80027624:	0a00000c 	beq	8002765c <sys_open+0x90>
80027628:	ebfff3b0 	bl	800244f0 <begin_trans>
8002762c:	e51b0014 	ldr	r0, [fp, #-20]	@ 0xffffffec
80027630:	e3a03000 	mov	r3, #0
80027634:	e3a02000 	mov	r2, #0
80027638:	e3a01002 	mov	r1, #2
8002763c:	ebffff5f 	bl	800273c0 <create>
80027640:	e50b0008 	str	r0, [fp, #-8]
80027644:	ebfff3bd 	bl	80024540 <commit_trans>
80027648:	e51b3008 	ldr	r3, [fp, #-8]
8002764c:	e3530000 	cmp	r3, #0
80027650:	1a000017 	bne	800276b4 <sys_open+0xe8>
80027654:	e3e03000 	mvn	r3, #0
80027658:	ea00004c 	b	80027790 <sys_open+0x1c4>
8002765c:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
80027660:	e1a00003 	mov	r0, r3
80027664:	ebfff2c8 	bl	8002418c <namei>
80027668:	e50b0008 	str	r0, [fp, #-8]
8002766c:	e51b3008 	ldr	r3, [fp, #-8]
80027670:	e3530000 	cmp	r3, #0
80027674:	1a000001 	bne	80027680 <sys_open+0xb4>
80027678:	e3e03000 	mvn	r3, #0
8002767c:	ea000043 	b	80027790 <sys_open+0x1c4>
80027680:	e51b0008 	ldr	r0, [fp, #-8]
80027684:	ebffeeed 	bl	80023240 <ilock>
80027688:	e51b3008 	ldr	r3, [fp, #-8]
8002768c:	e1d331f0 	ldrsh	r3, [r3, #16]
80027690:	e3530001 	cmp	r3, #1
80027694:	1a000006 	bne	800276b4 <sys_open+0xe8>
80027698:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
8002769c:	e3530000 	cmp	r3, #0
800276a0:	0a000003 	beq	800276b4 <sys_open+0xe8>
800276a4:	e51b0008 	ldr	r0, [fp, #-8]
800276a8:	ebffefa5 	bl	80023544 <iunlockput>
800276ac:	e3e03000 	mvn	r3, #0
800276b0:	ea000036 	b	80027790 <sys_open+0x1c4>
800276b4:	ebffebda 	bl	80022624 <filealloc>
800276b8:	e50b000c 	str	r0, [fp, #-12]
800276bc:	e51b300c 	ldr	r3, [fp, #-12]
800276c0:	e3530000 	cmp	r3, #0
800276c4:	0a000005 	beq	800276e0 <sys_open+0x114>
800276c8:	e51b000c 	ldr	r0, [fp, #-12]
800276cc:	ebfffd69 	bl	80026c78 <fdalloc>
800276d0:	e50b0010 	str	r0, [fp, #-16]
800276d4:	e51b3010 	ldr	r3, [fp, #-16]
800276d8:	e3530000 	cmp	r3, #0
800276dc:	aa000008 	bge	80027704 <sys_open+0x138>
800276e0:	e51b300c 	ldr	r3, [fp, #-12]
800276e4:	e3530000 	cmp	r3, #0
800276e8:	0a000001 	beq	800276f4 <sys_open+0x128>
800276ec:	e51b000c 	ldr	r0, [fp, #-12]
800276f0:	ebffec07 	bl	80022714 <fileclose>
800276f4:	e51b0008 	ldr	r0, [fp, #-8]
800276f8:	ebffef91 	bl	80023544 <iunlockput>
800276fc:	e3e03000 	mvn	r3, #0
80027700:	ea000022 	b	80027790 <sys_open+0x1c4>
80027704:	e51b0008 	ldr	r0, [fp, #-8]
80027708:	ebffef30 	bl	800233d0 <iunlock>
8002770c:	e51b300c 	ldr	r3, [fp, #-12]
80027710:	e3a02002 	mov	r2, #2
80027714:	e5c32000 	strb	r2, [r3]
80027718:	e51b300c 	ldr	r3, [fp, #-12]
8002771c:	e51b2008 	ldr	r2, [fp, #-8]
80027720:	e5832010 	str	r2, [r3, #16]
80027724:	e51b300c 	ldr	r3, [fp, #-12]
80027728:	e3a02000 	mov	r2, #0
8002772c:	e5832014 	str	r2, [r3, #20]
80027730:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80027734:	e2033001 	and	r3, r3, #1
80027738:	e3530000 	cmp	r3, #0
8002773c:	03a03001 	moveq	r3, #1
80027740:	13a03000 	movne	r3, #0
80027744:	e6ef3073 	uxtb	r3, r3
80027748:	e1a02003 	mov	r2, r3
8002774c:	e51b300c 	ldr	r3, [fp, #-12]
80027750:	e5c32008 	strb	r2, [r3, #8]
80027754:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80027758:	e2033001 	and	r3, r3, #1
8002775c:	e3530000 	cmp	r3, #0
80027760:	1a000003 	bne	80027774 <sys_open+0x1a8>
80027764:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80027768:	e2033002 	and	r3, r3, #2
8002776c:	e3530000 	cmp	r3, #0
80027770:	0a000001 	beq	8002777c <sys_open+0x1b0>
80027774:	e3a03001 	mov	r3, #1
80027778:	ea000000 	b	80027780 <sys_open+0x1b4>
8002777c:	e3a03000 	mov	r3, #0
80027780:	e6ef2073 	uxtb	r2, r3
80027784:	e51b300c 	ldr	r3, [fp, #-12]
80027788:	e5c32009 	strb	r2, [r3, #9]
8002778c:	e51b3010 	ldr	r3, [fp, #-16]
80027790:	e1a00003 	mov	r0, r3
80027794:	e24bd004 	sub	sp, fp, #4
80027798:	e8bd8800 	pop	{fp, pc}

8002779c <sys_mkdir>:
8002779c:	e92d4800 	push	{fp, lr}
800277a0:	e28db004 	add	fp, sp, #4
800277a4:	e24dd008 	sub	sp, sp, #8
800277a8:	ebfff350 	bl	800244f0 <begin_trans>
800277ac:	e24b300c 	sub	r3, fp, #12
800277b0:	e1a01003 	mov	r1, r3
800277b4:	e3a00000 	mov	r0, #0
800277b8:	ebfffcaa 	bl	80026a68 <argstr>
800277bc:	e1a03000 	mov	r3, r0
800277c0:	e3530000 	cmp	r3, #0
800277c4:	ba000008 	blt	800277ec <sys_mkdir+0x50>
800277c8:	e51b000c 	ldr	r0, [fp, #-12]
800277cc:	e3a03000 	mov	r3, #0
800277d0:	e3a02000 	mov	r2, #0
800277d4:	e3a01001 	mov	r1, #1
800277d8:	ebfffef8 	bl	800273c0 <create>
800277dc:	e50b0008 	str	r0, [fp, #-8]
800277e0:	e51b3008 	ldr	r3, [fp, #-8]
800277e4:	e3530000 	cmp	r3, #0
800277e8:	1a000002 	bne	800277f8 <sys_mkdir+0x5c>
800277ec:	ebfff353 	bl	80024540 <commit_trans>
800277f0:	e3e03000 	mvn	r3, #0
800277f4:	ea000003 	b	80027808 <sys_mkdir+0x6c>
800277f8:	e51b0008 	ldr	r0, [fp, #-8]
800277fc:	ebffef50 	bl	80023544 <iunlockput>
80027800:	ebfff34e 	bl	80024540 <commit_trans>
80027804:	e3a03000 	mov	r3, #0
80027808:	e1a00003 	mov	r0, r3
8002780c:	e24bd004 	sub	sp, fp, #4
80027810:	e8bd8800 	pop	{fp, pc}

80027814 <sys_mknod>:
80027814:	e92d4800 	push	{fp, lr}
80027818:	e28db004 	add	fp, sp, #4
8002781c:	e24dd018 	sub	sp, sp, #24
80027820:	ebfff332 	bl	800244f0 <begin_trans>
80027824:	e24b3010 	sub	r3, fp, #16
80027828:	e1a01003 	mov	r1, r3
8002782c:	e3a00000 	mov	r0, #0
80027830:	ebfffc8c 	bl	80026a68 <argstr>
80027834:	e50b0008 	str	r0, [fp, #-8]
80027838:	e51b3008 	ldr	r3, [fp, #-8]
8002783c:	e3530000 	cmp	r3, #0
80027840:	ba000018 	blt	800278a8 <sys_mknod+0x94>
80027844:	e24b3014 	sub	r3, fp, #20
80027848:	e1a01003 	mov	r1, r3
8002784c:	e3a00001 	mov	r0, #1
80027850:	ebfffc40 	bl	80026958 <argint>
80027854:	e1a03000 	mov	r3, r0
80027858:	e3530000 	cmp	r3, #0
8002785c:	ba000011 	blt	800278a8 <sys_mknod+0x94>
80027860:	e24b3018 	sub	r3, fp, #24
80027864:	e1a01003 	mov	r1, r3
80027868:	e3a00002 	mov	r0, #2
8002786c:	ebfffc39 	bl	80026958 <argint>
80027870:	e1a03000 	mov	r3, r0
80027874:	e3530000 	cmp	r3, #0
80027878:	ba00000a 	blt	800278a8 <sys_mknod+0x94>
8002787c:	e51b0010 	ldr	r0, [fp, #-16]
80027880:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
80027884:	e6bf2073 	sxth	r2, r3
80027888:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
8002788c:	e6bf3073 	sxth	r3, r3
80027890:	e3a01003 	mov	r1, #3
80027894:	ebfffec9 	bl	800273c0 <create>
80027898:	e50b000c 	str	r0, [fp, #-12]
8002789c:	e51b300c 	ldr	r3, [fp, #-12]
800278a0:	e3530000 	cmp	r3, #0
800278a4:	1a000002 	bne	800278b4 <sys_mknod+0xa0>
800278a8:	ebfff324 	bl	80024540 <commit_trans>
800278ac:	e3e03000 	mvn	r3, #0
800278b0:	ea000003 	b	800278c4 <sys_mknod+0xb0>
800278b4:	e51b000c 	ldr	r0, [fp, #-12]
800278b8:	ebffef21 	bl	80023544 <iunlockput>
800278bc:	ebfff31f 	bl	80024540 <commit_trans>
800278c0:	e3a03000 	mov	r3, #0
800278c4:	e1a00003 	mov	r0, r3
800278c8:	e24bd004 	sub	sp, fp, #4
800278cc:	e8bd8800 	pop	{fp, pc}

800278d0 <sys_chdir>:
800278d0:	e92d4800 	push	{fp, lr}
800278d4:	e28db004 	add	fp, sp, #4
800278d8:	e24dd008 	sub	sp, sp, #8
800278dc:	e24b300c 	sub	r3, fp, #12
800278e0:	e1a01003 	mov	r1, r3
800278e4:	e3a00000 	mov	r0, #0
800278e8:	ebfffc5e 	bl	80026a68 <argstr>
800278ec:	e1a03000 	mov	r3, r0
800278f0:	e3530000 	cmp	r3, #0
800278f4:	ba000006 	blt	80027914 <sys_chdir+0x44>
800278f8:	e51b300c 	ldr	r3, [fp, #-12]
800278fc:	e1a00003 	mov	r0, r3
80027900:	ebfff221 	bl	8002418c <namei>
80027904:	e50b0008 	str	r0, [fp, #-8]
80027908:	e51b3008 	ldr	r3, [fp, #-8]
8002790c:	e3530000 	cmp	r3, #0
80027910:	1a000001 	bne	8002791c <sys_chdir+0x4c>
80027914:	e3e03000 	mvn	r3, #0
80027918:	ea000015 	b	80027974 <sys_chdir+0xa4>
8002791c:	e51b0008 	ldr	r0, [fp, #-8]
80027920:	ebffee46 	bl	80023240 <ilock>
80027924:	e51b3008 	ldr	r3, [fp, #-8]
80027928:	e1d331f0 	ldrsh	r3, [r3, #16]
8002792c:	e3530001 	cmp	r3, #1
80027930:	0a000003 	beq	80027944 <sys_chdir+0x74>
80027934:	e51b0008 	ldr	r0, [fp, #-8]
80027938:	ebffef01 	bl	80023544 <iunlockput>
8002793c:	e3e03000 	mvn	r3, #0
80027940:	ea00000b 	b	80027974 <sys_chdir+0xa4>
80027944:	e51b0008 	ldr	r0, [fp, #-8]
80027948:	ebffeea0 	bl	800233d0 <iunlock>
8002794c:	e59f302c 	ldr	r3, [pc, #44]	@ 80027980 <sys_chdir+0xb0>
80027950:	e5933000 	ldr	r3, [r3]
80027954:	e5933068 	ldr	r3, [r3, #104]	@ 0x68
80027958:	e1a00003 	mov	r0, r3
8002795c:	ebffeebd 	bl	80023458 <iput>
80027960:	e59f3018 	ldr	r3, [pc, #24]	@ 80027980 <sys_chdir+0xb0>
80027964:	e5933000 	ldr	r3, [r3]
80027968:	e51b2008 	ldr	r2, [fp, #-8]
8002796c:	e5832068 	str	r2, [r3, #104]	@ 0x68
80027970:	e3a03000 	mov	r3, #0
80027974:	e1a00003 	mov	r0, r3
80027978:	e24bd004 	sub	sp, fp, #4
8002797c:	e8bd8800 	pop	{fp, pc}
80027980:	800b0e98 	.word	0x800b0e98

80027984 <sys_exec>:
80027984:	e92d4800 	push	{fp, lr}
80027988:	e28db004 	add	fp, sp, #4
8002798c:	e24dd090 	sub	sp, sp, #144	@ 0x90
80027990:	e24b300c 	sub	r3, fp, #12
80027994:	e1a01003 	mov	r1, r3
80027998:	e3a00000 	mov	r0, #0
8002799c:	ebfffc31 	bl	80026a68 <argstr>
800279a0:	e1a03000 	mov	r3, r0
800279a4:	e3530000 	cmp	r3, #0
800279a8:	ba000006 	blt	800279c8 <sys_exec+0x44>
800279ac:	e24b3090 	sub	r3, fp, #144	@ 0x90
800279b0:	e1a01003 	mov	r1, r3
800279b4:	e3a00001 	mov	r0, #1
800279b8:	ebfffbe6 	bl	80026958 <argint>
800279bc:	e1a03000 	mov	r3, r0
800279c0:	e3530000 	cmp	r3, #0
800279c4:	aa000001 	bge	800279d0 <sys_exec+0x4c>
800279c8:	e3e03000 	mvn	r3, #0
800279cc:	ea00003a 	b	80027abc <sys_exec+0x138>
800279d0:	e24b308c 	sub	r3, fp, #140	@ 0x8c
800279d4:	e3a02080 	mov	r2, #128	@ 0x80
800279d8:	e3a01000 	mov	r1, #0
800279dc:	e1a00003 	mov	r0, r3
800279e0:	ebffe186 	bl	80020000 <memset>
800279e4:	e3a03000 	mov	r3, #0
800279e8:	e50b3008 	str	r3, [fp, #-8]
800279ec:	e51b3008 	ldr	r3, [fp, #-8]
800279f0:	e353001f 	cmp	r3, #31
800279f4:	9a000001 	bls	80027a00 <sys_exec+0x7c>
800279f8:	e3e03000 	mvn	r3, #0
800279fc:	ea00002e 	b	80027abc <sys_exec+0x138>
80027a00:	e51b3008 	ldr	r3, [fp, #-8]
80027a04:	e1a03103 	lsl	r3, r3, #2
80027a08:	e1a02003 	mov	r2, r3
80027a0c:	e51b3090 	ldr	r3, [fp, #-144]	@ 0xffffff70
80027a10:	e0823003 	add	r3, r2, r3
80027a14:	e24b2094 	sub	r2, fp, #148	@ 0x94
80027a18:	e1a01002 	mov	r1, r2
80027a1c:	e1a00003 	mov	r0, r3
80027a20:	ebfffb80 	bl	80026828 <fetchint>
80027a24:	e1a03000 	mov	r3, r0
80027a28:	e3530000 	cmp	r3, #0
80027a2c:	aa000001 	bge	80027a38 <sys_exec+0xb4>
80027a30:	e3e03000 	mvn	r3, #0
80027a34:	ea000020 	b	80027abc <sys_exec+0x138>
80027a38:	e51b3094 	ldr	r3, [fp, #-148]	@ 0xffffff6c
80027a3c:	e3530000 	cmp	r3, #0
80027a40:	1a00000d 	bne	80027a7c <sys_exec+0xf8>
80027a44:	e51b3008 	ldr	r3, [fp, #-8]
80027a48:	e1a03103 	lsl	r3, r3, #2
80027a4c:	e2433004 	sub	r3, r3, #4
80027a50:	e083300b 	add	r3, r3, fp
80027a54:	e3a02000 	mov	r2, #0
80027a58:	e5032088 	str	r2, [r3, #-136]	@ 0xffffff78
80027a5c:	e1a00000 	nop			@ (mov r0, r0)
80027a60:	e51b300c 	ldr	r3, [fp, #-12]
80027a64:	e24b208c 	sub	r2, fp, #140	@ 0x8c
80027a68:	e1a01002 	mov	r1, r2
80027a6c:	e1a00003 	mov	r0, r3
80027a70:	ebffe9af 	bl	80022134 <exec>
80027a74:	e1a03000 	mov	r3, r0
80027a78:	ea00000f 	b	80027abc <sys_exec+0x138>
80027a7c:	e51b0094 	ldr	r0, [fp, #-148]	@ 0xffffff6c
80027a80:	e24b208c 	sub	r2, fp, #140	@ 0x8c
80027a84:	e51b3008 	ldr	r3, [fp, #-8]
80027a88:	e1a03103 	lsl	r3, r3, #2
80027a8c:	e0823003 	add	r3, r2, r3
80027a90:	e1a01003 	mov	r1, r3
80027a94:	ebfffb81 	bl	800268a0 <fetchstr>
80027a98:	e1a03000 	mov	r3, r0
80027a9c:	e3530000 	cmp	r3, #0
80027aa0:	aa000001 	bge	80027aac <sys_exec+0x128>
80027aa4:	e3e03000 	mvn	r3, #0
80027aa8:	ea000003 	b	80027abc <sys_exec+0x138>
80027aac:	e51b3008 	ldr	r3, [fp, #-8]
80027ab0:	e2833001 	add	r3, r3, #1
80027ab4:	e50b3008 	str	r3, [fp, #-8]
80027ab8:	eaffffcb 	b	800279ec <sys_exec+0x68>
80027abc:	e1a00003 	mov	r0, r3
80027ac0:	e24bd004 	sub	sp, fp, #4
80027ac4:	e8bd8800 	pop	{fp, pc}

80027ac8 <sys_pipe>:
80027ac8:	e92d4800 	push	{fp, lr}
80027acc:	e28db004 	add	fp, sp, #4
80027ad0:	e24dd018 	sub	sp, sp, #24
80027ad4:	e24b3010 	sub	r3, fp, #16
80027ad8:	e3a02008 	mov	r2, #8
80027adc:	e1a01003 	mov	r1, r3
80027ae0:	e3a00000 	mov	r0, #0
80027ae4:	ebfffbb6 	bl	800269c4 <argptr>
80027ae8:	e1a03000 	mov	r3, r0
80027aec:	e3530000 	cmp	r3, #0
80027af0:	aa000001 	bge	80027afc <sys_pipe+0x34>
80027af4:	e3e03000 	mvn	r3, #0
80027af8:	ea000032 	b	80027bc8 <sys_pipe+0x100>
80027afc:	e24b2018 	sub	r2, fp, #24
80027b00:	e24b3014 	sub	r3, fp, #20
80027b04:	e1a01002 	mov	r1, r2
80027b08:	e1a00003 	mov	r0, r3
80027b0c:	ebfff39f 	bl	80024990 <pipealloc>
80027b10:	e1a03000 	mov	r3, r0
80027b14:	e3530000 	cmp	r3, #0
80027b18:	aa000001 	bge	80027b24 <sys_pipe+0x5c>
80027b1c:	e3e03000 	mvn	r3, #0
80027b20:	ea000028 	b	80027bc8 <sys_pipe+0x100>
80027b24:	e3e03000 	mvn	r3, #0
80027b28:	e50b3008 	str	r3, [fp, #-8]
80027b2c:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
80027b30:	e1a00003 	mov	r0, r3
80027b34:	ebfffc4f 	bl	80026c78 <fdalloc>
80027b38:	e50b0008 	str	r0, [fp, #-8]
80027b3c:	e51b3008 	ldr	r3, [fp, #-8]
80027b40:	e3530000 	cmp	r3, #0
80027b44:	ba000006 	blt	80027b64 <sys_pipe+0x9c>
80027b48:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80027b4c:	e1a00003 	mov	r0, r3
80027b50:	ebfffc48 	bl	80026c78 <fdalloc>
80027b54:	e50b000c 	str	r0, [fp, #-12]
80027b58:	e51b300c 	ldr	r3, [fp, #-12]
80027b5c:	e3530000 	cmp	r3, #0
80027b60:	aa000010 	bge	80027ba8 <sys_pipe+0xe0>
80027b64:	e51b3008 	ldr	r3, [fp, #-8]
80027b68:	e3530000 	cmp	r3, #0
80027b6c:	ba000005 	blt	80027b88 <sys_pipe+0xc0>
80027b70:	e59f305c 	ldr	r3, [pc, #92]	@ 80027bd4 <sys_pipe+0x10c>
80027b74:	e5933000 	ldr	r3, [r3]
80027b78:	e51b2008 	ldr	r2, [fp, #-8]
80027b7c:	e282200a 	add	r2, r2, #10
80027b80:	e3a01000 	mov	r1, #0
80027b84:	e7831102 	str	r1, [r3, r2, lsl #2]
80027b88:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
80027b8c:	e1a00003 	mov	r0, r3
80027b90:	ebffeadf 	bl	80022714 <fileclose>
80027b94:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80027b98:	e1a00003 	mov	r0, r3
80027b9c:	ebffeadc 	bl	80022714 <fileclose>
80027ba0:	e3e03000 	mvn	r3, #0
80027ba4:	ea000007 	b	80027bc8 <sys_pipe+0x100>
80027ba8:	e51b3010 	ldr	r3, [fp, #-16]
80027bac:	e51b2008 	ldr	r2, [fp, #-8]
80027bb0:	e5832000 	str	r2, [r3]
80027bb4:	e51b3010 	ldr	r3, [fp, #-16]
80027bb8:	e2833004 	add	r3, r3, #4
80027bbc:	e51b200c 	ldr	r2, [fp, #-12]
80027bc0:	e5832000 	str	r2, [r3]
80027bc4:	e3a03000 	mov	r3, #0
80027bc8:	e1a00003 	mov	r0, r3
80027bcc:	e24bd004 	sub	sp, fp, #4
80027bd0:	e8bd8800 	pop	{fp, pc}
80027bd4:	800b0e98 	.word	0x800b0e98

80027bd8 <sys_fork>:
80027bd8:	e92d4800 	push	{fp, lr}
80027bdc:	e28db004 	add	fp, sp, #4
80027be0:	ebfff772 	bl	800259b0 <fork>
80027be4:	e1a03000 	mov	r3, r0
80027be8:	e1a00003 	mov	r0, r3
80027bec:	e8bd8800 	pop	{fp, pc}

80027bf0 <sys_exit>:
80027bf0:	e92d4800 	push	{fp, lr}
80027bf4:	e28db004 	add	fp, sp, #4
80027bf8:	ebfff7e8 	bl	80025ba0 <exit>
80027bfc:	e3a03000 	mov	r3, #0
80027c00:	e1a00003 	mov	r0, r3
80027c04:	e8bd8800 	pop	{fp, pc}

80027c08 <sys_wait>:
80027c08:	e92d4800 	push	{fp, lr}
80027c0c:	e28db004 	add	fp, sp, #4
80027c10:	ebfff844 	bl	80025d28 <wait>
80027c14:	e1a03000 	mov	r3, r0
80027c18:	e1a00003 	mov	r0, r3
80027c1c:	e8bd8800 	pop	{fp, pc}

80027c20 <sys_kill>:
80027c20:	e92d4800 	push	{fp, lr}
80027c24:	e28db004 	add	fp, sp, #4
80027c28:	e24dd008 	sub	sp, sp, #8
80027c2c:	e24b3008 	sub	r3, fp, #8
80027c30:	e1a01003 	mov	r1, r3
80027c34:	e3a00000 	mov	r0, #0
80027c38:	ebfffb46 	bl	80026958 <argint>
80027c3c:	e1a03000 	mov	r3, r0
80027c40:	e3530000 	cmp	r3, #0
80027c44:	aa000001 	bge	80027c50 <sys_kill+0x30>
80027c48:	e3e03000 	mvn	r3, #0
80027c4c:	ea000003 	b	80027c60 <sys_kill+0x40>
80027c50:	e51b3008 	ldr	r3, [fp, #-8]
80027c54:	e1a00003 	mov	r0, r3
80027c58:	ebfff9d1 	bl	800263a4 <kill>
80027c5c:	e1a03000 	mov	r3, r0
80027c60:	e1a00003 	mov	r0, r3
80027c64:	e24bd004 	sub	sp, fp, #4
80027c68:	e8bd8800 	pop	{fp, pc}

80027c6c <sys_getpid>:
80027c6c:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
80027c70:	e28db000 	add	fp, sp, #0
80027c74:	e59f3014 	ldr	r3, [pc, #20]	@ 80027c90 <sys_getpid+0x24>
80027c78:	e5933000 	ldr	r3, [r3]
80027c7c:	e5933010 	ldr	r3, [r3, #16]
80027c80:	e1a00003 	mov	r0, r3
80027c84:	e28bd000 	add	sp, fp, #0
80027c88:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
80027c8c:	e12fff1e 	bx	lr
80027c90:	800b0e98 	.word	0x800b0e98

80027c94 <sys_sbrk>:
80027c94:	e92d4800 	push	{fp, lr}
80027c98:	e28db004 	add	fp, sp, #4
80027c9c:	e24dd008 	sub	sp, sp, #8
80027ca0:	e24b300c 	sub	r3, fp, #12
80027ca4:	e1a01003 	mov	r1, r3
80027ca8:	e3a00000 	mov	r0, #0
80027cac:	ebfffb29 	bl	80026958 <argint>
80027cb0:	e1a03000 	mov	r3, r0
80027cb4:	e3530000 	cmp	r3, #0
80027cb8:	aa000001 	bge	80027cc4 <sys_sbrk+0x30>
80027cbc:	e3e03000 	mvn	r3, #0
80027cc0:	ea00000c 	b	80027cf8 <sys_sbrk+0x64>
80027cc4:	e59f3038 	ldr	r3, [pc, #56]	@ 80027d04 <sys_sbrk+0x70>
80027cc8:	e5933000 	ldr	r3, [r3]
80027ccc:	e5933000 	ldr	r3, [r3]
80027cd0:	e50b3008 	str	r3, [fp, #-8]
80027cd4:	e51b300c 	ldr	r3, [fp, #-12]
80027cd8:	e1a00003 	mov	r0, r3
80027cdc:	ebfff6f8 	bl	800258c4 <growproc>
80027ce0:	e1a03000 	mov	r3, r0
80027ce4:	e3530000 	cmp	r3, #0
80027ce8:	aa000001 	bge	80027cf4 <sys_sbrk+0x60>
80027cec:	e3e03000 	mvn	r3, #0
80027cf0:	ea000000 	b	80027cf8 <sys_sbrk+0x64>
80027cf4:	e51b3008 	ldr	r3, [fp, #-8]
80027cf8:	e1a00003 	mov	r0, r3
80027cfc:	e24bd004 	sub	sp, fp, #4
80027d00:	e8bd8800 	pop	{fp, pc}
80027d04:	800b0e98 	.word	0x800b0e98

80027d08 <sys_sleep>:
80027d08:	e92d4800 	push	{fp, lr}
80027d0c:	e28db004 	add	fp, sp, #4
80027d10:	e24dd008 	sub	sp, sp, #8
80027d14:	e24b300c 	sub	r3, fp, #12
80027d18:	e1a01003 	mov	r1, r3
80027d1c:	e3a00000 	mov	r0, #0
80027d20:	ebfffb0c 	bl	80026958 <argint>
80027d24:	e1a03000 	mov	r3, r0
80027d28:	e3530000 	cmp	r3, #0
80027d2c:	aa000001 	bge	80027d38 <sys_sleep+0x30>
80027d30:	e3e03000 	mvn	r3, #0
80027d34:	ea00001f 	b	80027db8 <sys_sleep+0xb0>
80027d38:	e59f0084 	ldr	r0, [pc, #132]	@ 80027dc4 <sys_sleep+0xbc>
80027d3c:	ebfffa94 	bl	80026794 <acquire>
80027d40:	e59f3080 	ldr	r3, [pc, #128]	@ 80027dc8 <sys_sleep+0xc0>
80027d44:	e5933000 	ldr	r3, [r3]
80027d48:	e50b3008 	str	r3, [fp, #-8]
80027d4c:	e59f3078 	ldr	r3, [pc, #120]	@ 80027dcc <sys_sleep+0xc4>
80027d50:	e5933000 	ldr	r3, [r3]
80027d54:	e51b200c 	ldr	r2, [fp, #-12]
80027d58:	e5832080 	str	r2, [r3, #128]	@ 0x80
80027d5c:	e59f1060 	ldr	r1, [pc, #96]	@ 80027dc4 <sys_sleep+0xbc>
80027d60:	e59f0060 	ldr	r0, [pc, #96]	@ 80027dc8 <sys_sleep+0xc0>
80027d64:	ebfff8f8 	bl	8002614c <sleep>
80027d68:	ea000008 	b	80027d90 <sys_sleep+0x88>
80027d6c:	e59f3058 	ldr	r3, [pc, #88]	@ 80027dcc <sys_sleep+0xc4>
80027d70:	e5933000 	ldr	r3, [r3]
80027d74:	e5933024 	ldr	r3, [r3, #36]	@ 0x24
80027d78:	e3530000 	cmp	r3, #0
80027d7c:	0a000003 	beq	80027d90 <sys_sleep+0x88>
80027d80:	e59f003c 	ldr	r0, [pc, #60]	@ 80027dc4 <sys_sleep+0xbc>
80027d84:	ebfffa8d 	bl	800267c0 <release>
80027d88:	e3e03000 	mvn	r3, #0
80027d8c:	ea000009 	b	80027db8 <sys_sleep+0xb0>
80027d90:	e59f3030 	ldr	r3, [pc, #48]	@ 80027dc8 <sys_sleep+0xc0>
80027d94:	e5932000 	ldr	r2, [r3]
80027d98:	e51b3008 	ldr	r3, [fp, #-8]
80027d9c:	e0423003 	sub	r3, r2, r3
80027da0:	e51b200c 	ldr	r2, [fp, #-12]
80027da4:	e1530002 	cmp	r3, r2
80027da8:	3affffef 	bcc	80027d6c <sys_sleep+0x64>
80027dac:	e59f0010 	ldr	r0, [pc, #16]	@ 80027dc4 <sys_sleep+0xbc>
80027db0:	ebfffa82 	bl	800267c0 <release>
80027db4:	e3a03000 	mov	r3, #0
80027db8:	e1a00003 	mov	r0, r3
80027dbc:	e24bd004 	sub	sp, fp, #4
80027dc0:	e8bd8800 	pop	{fp, pc}
80027dc4:	800b0f60 	.word	0x800b0f60
80027dc8:	800b0f94 	.word	0x800b0f94
80027dcc:	800b0e98 	.word	0x800b0e98

80027dd0 <sys_uptime>:
80027dd0:	e92d4800 	push	{fp, lr}
80027dd4:	e28db004 	add	fp, sp, #4
80027dd8:	e24dd008 	sub	sp, sp, #8
80027ddc:	e59f0024 	ldr	r0, [pc, #36]	@ 80027e08 <sys_uptime+0x38>
80027de0:	ebfffa6b 	bl	80026794 <acquire>
80027de4:	e59f3020 	ldr	r3, [pc, #32]	@ 80027e0c <sys_uptime+0x3c>
80027de8:	e5933000 	ldr	r3, [r3]
80027dec:	e50b3008 	str	r3, [fp, #-8]
80027df0:	e59f0010 	ldr	r0, [pc, #16]	@ 80027e08 <sys_uptime+0x38>
80027df4:	ebfffa71 	bl	800267c0 <release>
80027df8:	e51b3008 	ldr	r3, [fp, #-8]
80027dfc:	e1a00003 	mov	r0, r3
80027e00:	e24bd004 	sub	sp, fp, #4
80027e04:	e8bd8800 	pop	{fp, pc}
80027e08:	800b0f60 	.word	0x800b0f60
80027e0c:	800b0f94 	.word	0x800b0f94

80027e10 <sys_disproc>:
80027e10:	e92d4800 	push	{fp, lr}
80027e14:	e28db004 	add	fp, sp, #4
80027e18:	ebfff9c6 	bl	80026538 <disproc>
80027e1c:	e3a03000 	mov	r3, #0
80027e20:	e1a00003 	mov	r0, r3
80027e24:	e8bd8800 	pop	{fp, pc}

80027e28 <sys_srand>:
80027e28:	e92d4800 	push	{fp, lr}
80027e2c:	e28db004 	add	fp, sp, #4
80027e30:	e24dd008 	sub	sp, sp, #8
80027e34:	e24b3008 	sub	r3, fp, #8
80027e38:	e1a01003 	mov	r1, r3
80027e3c:	e3a00000 	mov	r0, #0
80027e40:	ebfffac4 	bl	80026958 <argint>
80027e44:	e1a03000 	mov	r3, r0
80027e48:	e3530000 	cmp	r3, #0
80027e4c:	aa000001 	bge	80027e58 <sys_srand+0x30>
80027e50:	e3e03000 	mvn	r3, #0
80027e54:	ea000003 	b	80027e68 <sys_srand+0x40>
80027e58:	e51b3008 	ldr	r3, [fp, #-8]
80027e5c:	e1a00003 	mov	r0, r3
80027e60:	ebfff9fe 	bl	80026660 <srand>
80027e64:	e3a03000 	mov	r3, #0
80027e68:	e1a00003 	mov	r0, r3
80027e6c:	e24bd004 	sub	sp, fp, #4
80027e70:	e8bd8800 	pop	{fp, pc}

80027e74 <sys_setticket>:
80027e74:	e92d4800 	push	{fp, lr}
80027e78:	e28db004 	add	fp, sp, #4
80027e7c:	e24dd008 	sub	sp, sp, #8
80027e80:	e24b3008 	sub	r3, fp, #8
80027e84:	e1a01003 	mov	r1, r3
80027e88:	e3a00000 	mov	r0, #0
80027e8c:	ebfffab1 	bl	80026958 <argint>
80027e90:	e1a03000 	mov	r3, r0
80027e94:	e3530000 	cmp	r3, #0
80027e98:	aa000001 	bge	80027ea4 <sys_setticket+0x30>
80027e9c:	e3e03000 	mvn	r3, #0
80027ea0:	ea00000e 	b	80027ee0 <sys_setticket+0x6c>
80027ea4:	e24b300c 	sub	r3, fp, #12
80027ea8:	e1a01003 	mov	r1, r3
80027eac:	e3a00001 	mov	r0, #1
80027eb0:	ebfffaa8 	bl	80026958 <argint>
80027eb4:	e1a03000 	mov	r3, r0
80027eb8:	e3530000 	cmp	r3, #0
80027ebc:	aa000001 	bge	80027ec8 <sys_setticket+0x54>
80027ec0:	e3e03000 	mvn	r3, #0
80027ec4:	ea000005 	b	80027ee0 <sys_setticket+0x6c>
80027ec8:	e51b3008 	ldr	r3, [fp, #-8]
80027ecc:	e51b200c 	ldr	r2, [fp, #-12]
80027ed0:	e1a01002 	mov	r1, r2
80027ed4:	e1a00003 	mov	r0, r3
80027ed8:	ebfff9f1 	bl	800266a4 <setticket>
80027edc:	e3a03000 	mov	r3, #0
80027ee0:	e1a00003 	mov	r0, r3
80027ee4:	e24bd004 	sub	sp, fp, #4
80027ee8:	e8bd8800 	pop	{fp, pc}

80027eec <trap_swi>:
80027eec:	e92d5fff 	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, sl, fp, ip, lr}
80027ef0:	e14f2000 	mrs	r2, SPSR
80027ef4:	e92d0004 	stmfd	sp!, {r2}
80027ef8:	e92d4000 	stmfd	sp!, {lr}
80027efc:	e94d6000 	stmdb	sp, {sp, lr}^
80027f00:	e24dd008 	sub	sp, sp, #8
80027f04:	e1a0000d 	mov	r0, sp
80027f08:	eb000054 	bl	80028060 <swi_handler>

80027f0c <trapret>:
80027f0c:	e8dd6000 	ldm	sp, {sp, lr}^
80027f10:	e28dd008 	add	sp, sp, #8
80027f14:	e8bd4000 	ldmfd	sp!, {lr}
80027f18:	e8bd0004 	ldmfd	sp!, {r2}
80027f1c:	e16ff002 	msr	SPSR_fsxc, r2
80027f20:	e8fd9fff 	ldm	sp!, {r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, sl, fp, ip, pc}^

80027f24 <trap_irq>:
80027f24:	e24ee004 	sub	lr, lr, #4
80027f28:	e92d4007 	push	{r0, r1, r2, lr}
80027f2c:	e14f1000 	mrs	r1, SPSR
80027f30:	e1a0000d 	mov	r0, sp
80027f34:	e28dd010 	add	sp, sp, #16
80027f38:	e10f2000 	mrs	r2, CPSR
80027f3c:	e3c2201f 	bic	r2, r2, #31
80027f40:	e3822013 	orr	r2, r2, #19
80027f44:	e12ff002 	msr	CPSR_fsxc, r2
80027f48:	e590200c 	ldr	r2, [r0, #12]
80027f4c:	e92d0004 	stmfd	sp!, {r2}
80027f50:	e92d1ff8 	push	{r3, r4, r5, r6, r7, r8, r9, sl, fp, ip}
80027f54:	e8900038 	ldm	r0, {r3, r4, r5}
80027f58:	e92d0038 	push	{r3, r4, r5}
80027f5c:	e92d0002 	stmfd	sp!, {r1}
80027f60:	e92d4000 	stmfd	sp!, {lr}
80027f64:	e94d6000 	stmdb	sp, {sp, lr}^
80027f68:	e24dd008 	sub	sp, sp, #8
80027f6c:	e1a0000d 	mov	r0, sp
80027f70:	eb000047 	bl	80028094 <irq_handler>
80027f74:	eaffffe4 	b	80027f0c <trapret>

80027f78 <trap_reset>:
80027f78:	e3a0e000 	mov	lr, #0
80027f7c:	e92d5fff 	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, sl, fp, ip, lr}
80027f80:	e14f2000 	mrs	r2, SPSR
80027f84:	e92d0004 	stmfd	sp!, {r2}
80027f88:	e92d4000 	stmfd	sp!, {lr}
80027f8c:	e94d6000 	stmdb	sp, {sp, lr}^
80027f90:	e24dd008 	sub	sp, sp, #8
80027f94:	e1a0000d 	mov	r0, sp
80027f98:	eb00004f 	bl	800280dc <reset_handler>
80027f9c:	eafffffe 	b	80027f9c <trap_reset+0x24>

80027fa0 <trap_und>:
80027fa0:	e92d5fff 	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, sl, fp, ip, lr}
80027fa4:	e14f2000 	mrs	r2, SPSR
80027fa8:	e92d0004 	stmfd	sp!, {r2}
80027fac:	e92d4000 	stmfd	sp!, {lr}
80027fb0:	e94d6000 	stmdb	sp, {sp, lr}^
80027fb4:	e24dd008 	sub	sp, sp, #8
80027fb8:	e1a0000d 	mov	r0, sp
80027fbc:	eb000054 	bl	80028114 <und_handler>
80027fc0:	eafffffe 	b	80027fc0 <trap_und+0x20>

80027fc4 <trap_iabort>:
80027fc4:	e24ee004 	sub	lr, lr, #4
80027fc8:	e92d5fff 	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, sl, fp, ip, lr}
80027fcc:	e14f2000 	mrs	r2, SPSR
80027fd0:	e92d0004 	stmfd	sp!, {r2}
80027fd4:	e92d4000 	stmfd	sp!, {lr}
80027fd8:	e94d6000 	stmdb	sp, {sp, lr}^
80027fdc:	e24dd008 	sub	sp, sp, #8
80027fe0:	e1a0000d 	mov	r0, sp
80027fe4:	eb00006d 	bl	800281a0 <iabort_handler>
80027fe8:	eafffffe 	b	80027fe8 <trap_iabort+0x24>

80027fec <trap_dabort>:
80027fec:	e24ee008 	sub	lr, lr, #8
80027ff0:	e92d5fff 	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, sl, fp, ip, lr}
80027ff4:	e14f2000 	mrs	r2, SPSR
80027ff8:	e92d0004 	stmfd	sp!, {r2}
80027ffc:	e92d4000 	stmfd	sp!, {lr}
80028000:	e94d6000 	stmdb	sp, {sp, lr}^
80028004:	e24dd008 	sub	sp, sp, #8
80028008:	e1a0000d 	mov	r0, sp
8002800c:	eb00004e 	bl	8002814c <dabort_handler>
80028010:	eafffffe 	b	80028010 <trap_dabort+0x24>

80028014 <trap_na>:
80028014:	e92d5fff 	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, sl, fp, ip, lr}
80028018:	e14f2000 	mrs	r2, SPSR
8002801c:	e92d0004 	stmfd	sp!, {r2}
80028020:	e92d4000 	stmfd	sp!, {lr}
80028024:	e94d6000 	stmdb	sp, {sp, lr}^
80028028:	e24dd008 	sub	sp, sp, #8
8002802c:	e1a0000d 	mov	r0, sp
80028030:	eb00006d 	bl	800281ec <na_handler>
80028034:	eafffffe 	b	80028034 <trap_na+0x20>

80028038 <trap_fiq>:
80028038:	e24ee004 	sub	lr, lr, #4
8002803c:	e92d5fff 	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, sl, fp, ip, lr}
80028040:	e14f2000 	mrs	r2, SPSR
80028044:	e92d0004 	stmfd	sp!, {r2}
80028048:	e92d4000 	stmfd	sp!, {lr}
8002804c:	e94d6000 	stmdb	sp, {sp, lr}^
80028050:	e24dd008 	sub	sp, sp, #8
80028054:	e1a0000d 	mov	r0, sp
80028058:	eb000071 	bl	80028224 <fiq_handler>
8002805c:	eafffffe 	b	8002805c <trap_fiq+0x24>

80028060 <swi_handler>:
80028060:	e92d4800 	push	{fp, lr}
80028064:	e28db004 	add	fp, sp, #4
80028068:	e24dd008 	sub	sp, sp, #8
8002806c:	e50b0008 	str	r0, [fp, #-8]
80028070:	e59f3018 	ldr	r3, [pc, #24]	@ 80028090 <swi_handler+0x30>
80028074:	e5933000 	ldr	r3, [r3]
80028078:	e51b2008 	ldr	r2, [fp, #-8]
8002807c:	e5832018 	str	r2, [r3, #24]
80028080:	ebfffa8e 	bl	80026ac0 <syscall>
80028084:	e1a00000 	nop			@ (mov r0, r0)
80028088:	e24bd004 	sub	sp, fp, #4
8002808c:	e8bd8800 	pop	{fp, pc}
80028090:	800b0e98 	.word	0x800b0e98

80028094 <irq_handler>:
80028094:	e92d4800 	push	{fp, lr}
80028098:	e28db004 	add	fp, sp, #4
8002809c:	e24dd008 	sub	sp, sp, #8
800280a0:	e50b0008 	str	r0, [fp, #-8]
800280a4:	e59f302c 	ldr	r3, [pc, #44]	@ 800280d8 <irq_handler+0x44>
800280a8:	e5933000 	ldr	r3, [r3]
800280ac:	e3530000 	cmp	r3, #0
800280b0:	0a000003 	beq	800280c4 <irq_handler+0x30>
800280b4:	e59f301c 	ldr	r3, [pc, #28]	@ 800280d8 <irq_handler+0x44>
800280b8:	e5933000 	ldr	r3, [r3]
800280bc:	e51b2008 	ldr	r2, [fp, #-8]
800280c0:	e5832018 	str	r2, [r3, #24]
800280c4:	e51b0008 	ldr	r0, [fp, #-8]
800280c8:	eb0004d9 	bl	80029434 <pic_dispatch>
800280cc:	e1a00000 	nop			@ (mov r0, r0)
800280d0:	e24bd004 	sub	sp, fp, #4
800280d4:	e8bd8800 	pop	{fp, pc}
800280d8:	800b0e98 	.word	0x800b0e98

800280dc <reset_handler>:
800280dc:	e92d4800 	push	{fp, lr}
800280e0:	e28db004 	add	fp, sp, #4
800280e4:	e24dd008 	sub	sp, sp, #8
800280e8:	e50b0008 	str	r0, [fp, #-8]
800280ec:	ebffe113 	bl	80020540 <cli>
800280f0:	e51b3008 	ldr	r3, [fp, #-8]
800280f4:	e5933044 	ldr	r3, [r3, #68]	@ 0x44
800280f8:	e1a01003 	mov	r1, r3
800280fc:	e59f000c 	ldr	r0, [pc, #12]	@ 80028110 <reset_handler+0x34>
80028100:	ebffe5e4 	bl	80021898 <cprintf>
80028104:	e1a00000 	nop			@ (mov r0, r0)
80028108:	e24bd004 	sub	sp, fp, #4
8002810c:	e8bd8800 	pop	{fp, pc}
80028110:	8002a0a8 	.word	0x8002a0a8

80028114 <und_handler>:
80028114:	e92d4800 	push	{fp, lr}
80028118:	e28db004 	add	fp, sp, #4
8002811c:	e24dd008 	sub	sp, sp, #8
80028120:	e50b0008 	str	r0, [fp, #-8]
80028124:	ebffe105 	bl	80020540 <cli>
80028128:	e51b3008 	ldr	r3, [fp, #-8]
8002812c:	e5933044 	ldr	r3, [r3, #68]	@ 0x44
80028130:	e1a01003 	mov	r1, r3
80028134:	e59f000c 	ldr	r0, [pc, #12]	@ 80028148 <und_handler+0x34>
80028138:	ebffe5d6 	bl	80021898 <cprintf>
8002813c:	e1a00000 	nop			@ (mov r0, r0)
80028140:	e24bd004 	sub	sp, fp, #4
80028144:	e8bd8800 	pop	{fp, pc}
80028148:	8002a0bc 	.word	0x8002a0bc

8002814c <dabort_handler>:
8002814c:	e92d4800 	push	{fp, lr}
80028150:	e28db004 	add	fp, sp, #4
80028154:	e24dd010 	sub	sp, sp, #16
80028158:	e50b0010 	str	r0, [fp, #-16]
8002815c:	ebffe0f7 	bl	80020540 <cli>
80028160:	ee153f10 	mrc	15, 0, r3, cr5, cr0, {0}
80028164:	e50b3008 	str	r3, [fp, #-8]
80028168:	ee163f10 	mrc	15, 0, r3, cr6, cr0, {0}
8002816c:	e50b300c 	str	r3, [fp, #-12]
80028170:	e51b3010 	ldr	r3, [fp, #-16]
80028174:	e5931044 	ldr	r1, [r3, #68]	@ 0x44
80028178:	e51b3008 	ldr	r3, [fp, #-8]
8002817c:	e51b200c 	ldr	r2, [fp, #-12]
80028180:	e59f0014 	ldr	r0, [pc, #20]	@ 8002819c <dabort_handler+0x50>
80028184:	ebffe5c3 	bl	80021898 <cprintf>
80028188:	e51b0010 	ldr	r0, [fp, #-16]
8002818c:	eb0000b3 	bl	80028460 <dump_trapframe>
80028190:	e1a00000 	nop			@ (mov r0, r0)
80028194:	e24bd004 	sub	sp, fp, #4
80028198:	e8bd8800 	pop	{fp, pc}
8002819c:	8002a0cc 	.word	0x8002a0cc

800281a0 <iabort_handler>:
800281a0:	e92d4800 	push	{fp, lr}
800281a4:	e28db004 	add	fp, sp, #4
800281a8:	e24dd010 	sub	sp, sp, #16
800281ac:	e50b0010 	str	r0, [fp, #-16]
800281b0:	ee153f10 	mrc	15, 0, r3, cr5, cr0, {0}
800281b4:	e50b3008 	str	r3, [fp, #-8]
800281b8:	ebffe0e0 	bl	80020540 <cli>
800281bc:	e51b3010 	ldr	r3, [fp, #-16]
800281c0:	e5933044 	ldr	r3, [r3, #68]	@ 0x44
800281c4:	e51b2008 	ldr	r2, [fp, #-8]
800281c8:	e1a01003 	mov	r1, r3
800281cc:	e59f0014 	ldr	r0, [pc, #20]	@ 800281e8 <iabort_handler+0x48>
800281d0:	ebffe5b0 	bl	80021898 <cprintf>
800281d4:	e51b0010 	ldr	r0, [fp, #-16]
800281d8:	eb0000a0 	bl	80028460 <dump_trapframe>
800281dc:	e1a00000 	nop			@ (mov r0, r0)
800281e0:	e24bd004 	sub	sp, fp, #4
800281e4:	e8bd8800 	pop	{fp, pc}
800281e8:	8002a10c 	.word	0x8002a10c

800281ec <na_handler>:
800281ec:	e92d4800 	push	{fp, lr}
800281f0:	e28db004 	add	fp, sp, #4
800281f4:	e24dd008 	sub	sp, sp, #8
800281f8:	e50b0008 	str	r0, [fp, #-8]
800281fc:	ebffe0cf 	bl	80020540 <cli>
80028200:	e51b3008 	ldr	r3, [fp, #-8]
80028204:	e5933044 	ldr	r3, [r3, #68]	@ 0x44
80028208:	e1a01003 	mov	r1, r3
8002820c:	e59f000c 	ldr	r0, [pc, #12]	@ 80028220 <na_handler+0x34>
80028210:	ebffe5a0 	bl	80021898 <cprintf>
80028214:	e1a00000 	nop			@ (mov r0, r0)
80028218:	e24bd004 	sub	sp, fp, #4
8002821c:	e8bd8800 	pop	{fp, pc}
80028220:	8002a134 	.word	0x8002a134

80028224 <fiq_handler>:
80028224:	e92d4800 	push	{fp, lr}
80028228:	e28db004 	add	fp, sp, #4
8002822c:	e24dd008 	sub	sp, sp, #8
80028230:	e50b0008 	str	r0, [fp, #-8]
80028234:	ebffe0c1 	bl	80020540 <cli>
80028238:	e51b3008 	ldr	r3, [fp, #-8]
8002823c:	e5933044 	ldr	r3, [r3, #68]	@ 0x44
80028240:	e1a01003 	mov	r1, r3
80028244:	e59f000c 	ldr	r0, [pc, #12]	@ 80028258 <fiq_handler+0x34>
80028248:	ebffe592 	bl	80021898 <cprintf>
8002824c:	e1a00000 	nop			@ (mov r0, r0)
80028250:	e24bd004 	sub	sp, fp, #4
80028254:	e8bd8800 	pop	{fp, pc}
80028258:	8002a144 	.word	0x8002a144

8002825c <trap_init>:
8002825c:	e92d4800 	push	{fp, lr}
80028260:	e28db004 	add	fp, sp, #4
80028264:	e24dd020 	sub	sp, sp, #32
80028268:	e59f31c0 	ldr	r3, [pc, #448]	@ 80028430 <trap_init+0x1d4>
8002826c:	e24bc020 	sub	ip, fp, #32
80028270:	e893000f 	ldm	r3, {r0, r1, r2, r3}
80028274:	e88c000f 	stm	ip, {r0, r1, r2, r3}
80028278:	e59f31b4 	ldr	r3, [pc, #436]	@ 80028434 <trap_init+0x1d8>
8002827c:	e50b300c 	str	r3, [fp, #-12]
80028280:	e59f31b0 	ldr	r3, [pc, #432]	@ 80028438 <trap_init+0x1dc>
80028284:	e5933000 	ldr	r3, [r3]
80028288:	e3832018 	orr	r2, r3, #24
8002828c:	e51b300c 	ldr	r3, [fp, #-12]
80028290:	e5832000 	str	r2, [r3]
80028294:	e59f319c 	ldr	r3, [pc, #412]	@ 80028438 <trap_init+0x1dc>
80028298:	e5932000 	ldr	r2, [r3]
8002829c:	e51b300c 	ldr	r3, [fp, #-12]
800282a0:	e2833004 	add	r3, r3, #4
800282a4:	e3822018 	orr	r2, r2, #24
800282a8:	e5832000 	str	r2, [r3]
800282ac:	e59f3184 	ldr	r3, [pc, #388]	@ 80028438 <trap_init+0x1dc>
800282b0:	e5932000 	ldr	r2, [r3]
800282b4:	e51b300c 	ldr	r3, [fp, #-12]
800282b8:	e2833008 	add	r3, r3, #8
800282bc:	e3822018 	orr	r2, r2, #24
800282c0:	e5832000 	str	r2, [r3]
800282c4:	e59f316c 	ldr	r3, [pc, #364]	@ 80028438 <trap_init+0x1dc>
800282c8:	e5932000 	ldr	r2, [r3]
800282cc:	e51b300c 	ldr	r3, [fp, #-12]
800282d0:	e283300c 	add	r3, r3, #12
800282d4:	e3822018 	orr	r2, r2, #24
800282d8:	e5832000 	str	r2, [r3]
800282dc:	e59f3154 	ldr	r3, [pc, #340]	@ 80028438 <trap_init+0x1dc>
800282e0:	e5932000 	ldr	r2, [r3]
800282e4:	e51b300c 	ldr	r3, [fp, #-12]
800282e8:	e2833010 	add	r3, r3, #16
800282ec:	e3822018 	orr	r2, r2, #24
800282f0:	e5832000 	str	r2, [r3]
800282f4:	e59f313c 	ldr	r3, [pc, #316]	@ 80028438 <trap_init+0x1dc>
800282f8:	e5932000 	ldr	r2, [r3]
800282fc:	e51b300c 	ldr	r3, [fp, #-12]
80028300:	e2833014 	add	r3, r3, #20
80028304:	e3822018 	orr	r2, r2, #24
80028308:	e5832000 	str	r2, [r3]
8002830c:	e59f3124 	ldr	r3, [pc, #292]	@ 80028438 <trap_init+0x1dc>
80028310:	e5932000 	ldr	r2, [r3]
80028314:	e51b300c 	ldr	r3, [fp, #-12]
80028318:	e2833018 	add	r3, r3, #24
8002831c:	e3822018 	orr	r2, r2, #24
80028320:	e5832000 	str	r2, [r3]
80028324:	e59f310c 	ldr	r3, [pc, #268]	@ 80028438 <trap_init+0x1dc>
80028328:	e5932000 	ldr	r2, [r3]
8002832c:	e51b300c 	ldr	r3, [fp, #-12]
80028330:	e283301c 	add	r3, r3, #28
80028334:	e3822018 	orr	r2, r2, #24
80028338:	e5832000 	str	r2, [r3]
8002833c:	e51b300c 	ldr	r3, [fp, #-12]
80028340:	e2833020 	add	r3, r3, #32
80028344:	e59f20f0 	ldr	r2, [pc, #240]	@ 8002843c <trap_init+0x1e0>
80028348:	e5832000 	str	r2, [r3]
8002834c:	e51b300c 	ldr	r3, [fp, #-12]
80028350:	e2833024 	add	r3, r3, #36	@ 0x24
80028354:	e59f20e4 	ldr	r2, [pc, #228]	@ 80028440 <trap_init+0x1e4>
80028358:	e5832000 	str	r2, [r3]
8002835c:	e51b300c 	ldr	r3, [fp, #-12]
80028360:	e2833028 	add	r3, r3, #40	@ 0x28
80028364:	e59f20d8 	ldr	r2, [pc, #216]	@ 80028444 <trap_init+0x1e8>
80028368:	e5832000 	str	r2, [r3]
8002836c:	e51b300c 	ldr	r3, [fp, #-12]
80028370:	e283302c 	add	r3, r3, #44	@ 0x2c
80028374:	e59f20cc 	ldr	r2, [pc, #204]	@ 80028448 <trap_init+0x1ec>
80028378:	e5832000 	str	r2, [r3]
8002837c:	e51b300c 	ldr	r3, [fp, #-12]
80028380:	e2833030 	add	r3, r3, #48	@ 0x30
80028384:	e59f20c0 	ldr	r2, [pc, #192]	@ 8002844c <trap_init+0x1f0>
80028388:	e5832000 	str	r2, [r3]
8002838c:	e51b300c 	ldr	r3, [fp, #-12]
80028390:	e2833034 	add	r3, r3, #52	@ 0x34
80028394:	e59f20b4 	ldr	r2, [pc, #180]	@ 80028450 <trap_init+0x1f4>
80028398:	e5832000 	str	r2, [r3]
8002839c:	e51b300c 	ldr	r3, [fp, #-12]
800283a0:	e2833038 	add	r3, r3, #56	@ 0x38
800283a4:	e59f20a8 	ldr	r2, [pc, #168]	@ 80028454 <trap_init+0x1f8>
800283a8:	e5832000 	str	r2, [r3]
800283ac:	e51b300c 	ldr	r3, [fp, #-12]
800283b0:	e283303c 	add	r3, r3, #60	@ 0x3c
800283b4:	e59f209c 	ldr	r2, [pc, #156]	@ 80028458 <trap_init+0x1fc>
800283b8:	e5832000 	str	r2, [r3]
800283bc:	e3a03000 	mov	r3, #0
800283c0:	e50b3008 	str	r3, [fp, #-8]
800283c4:	ea000012 	b	80028414 <trap_init+0x1b8>
800283c8:	ebffe498 	bl	80021630 <alloc_page>
800283cc:	e50b0010 	str	r0, [fp, #-16]
800283d0:	e51b3010 	ldr	r3, [fp, #-16]
800283d4:	e3530000 	cmp	r3, #0
800283d8:	1a000001 	bne	800283e4 <trap_init+0x188>
800283dc:	e59f0078 	ldr	r0, [pc, #120]	@ 8002845c <trap_init+0x200>
800283e0:	ebffe5c9 	bl	80021b0c <panic>
800283e4:	e51b3008 	ldr	r3, [fp, #-8]
800283e8:	e1a03103 	lsl	r3, r3, #2
800283ec:	e2433004 	sub	r3, r3, #4
800283f0:	e083300b 	add	r3, r3, fp
800283f4:	e513301c 	ldr	r3, [r3, #-28]	@ 0xffffffe4
800283f8:	e51b2010 	ldr	r2, [fp, #-16]
800283fc:	e1a01002 	mov	r1, r2
80028400:	e1a00003 	mov	r0, r3
80028404:	ebffe126 	bl	800208a4 <set_stk>
80028408:	e51b3008 	ldr	r3, [fp, #-8]
8002840c:	e2833001 	add	r3, r3, #1
80028410:	e50b3008 	str	r3, [fp, #-8]
80028414:	e51b3008 	ldr	r3, [fp, #-8]
80028418:	e3530003 	cmp	r3, #3
8002841c:	9affffe9 	bls	800283c8 <trap_init+0x16c>
80028420:	e1a00000 	nop			@ (mov r0, r0)
80028424:	e1a00000 	nop			@ (mov r0, r0)
80028428:	e24bd004 	sub	sp, fp, #4
8002842c:	e8bd8800 	pop	{fp, pc}
80028430:	8002a17c 	.word	0x8002a17c
80028434:	ffff0000 	.word	0xffff0000
80028438:	8002a28c 	.word	0x8002a28c
8002843c:	80027f78 	.word	0x80027f78
80028440:	80027fa0 	.word	0x80027fa0
80028444:	80027eec 	.word	0x80027eec
80028448:	80027fc4 	.word	0x80027fc4
8002844c:	80027fec 	.word	0x80027fec
80028450:	80028014 	.word	0x80028014
80028454:	80027f24 	.word	0x80027f24
80028458:	80028038 	.word	0x80028038
8002845c:	8002a154 	.word	0x8002a154

80028460 <dump_trapframe>:
80028460:	e92d4800 	push	{fp, lr}
80028464:	e28db004 	add	fp, sp, #4
80028468:	e24dd008 	sub	sp, sp, #8
8002846c:	e50b0008 	str	r0, [fp, #-8]
80028470:	e51b3008 	ldr	r3, [fp, #-8]
80028474:	e5933008 	ldr	r3, [r3, #8]
80028478:	e1a01003 	mov	r1, r3
8002847c:	e59f0138 	ldr	r0, [pc, #312]	@ 800285bc <dump_trapframe+0x15c>
80028480:	ebffe504 	bl	80021898 <cprintf>
80028484:	e51b3008 	ldr	r3, [fp, #-8]
80028488:	e593300c 	ldr	r3, [r3, #12]
8002848c:	e1a01003 	mov	r1, r3
80028490:	e59f0128 	ldr	r0, [pc, #296]	@ 800285c0 <dump_trapframe+0x160>
80028494:	ebffe4ff 	bl	80021898 <cprintf>
80028498:	e51b3008 	ldr	r3, [fp, #-8]
8002849c:	e5933010 	ldr	r3, [r3, #16]
800284a0:	e1a01003 	mov	r1, r3
800284a4:	e59f0118 	ldr	r0, [pc, #280]	@ 800285c4 <dump_trapframe+0x164>
800284a8:	ebffe4fa 	bl	80021898 <cprintf>
800284ac:	e51b3008 	ldr	r3, [fp, #-8]
800284b0:	e5933014 	ldr	r3, [r3, #20]
800284b4:	e1a01003 	mov	r1, r3
800284b8:	e59f0108 	ldr	r0, [pc, #264]	@ 800285c8 <dump_trapframe+0x168>
800284bc:	ebffe4f5 	bl	80021898 <cprintf>
800284c0:	e51b3008 	ldr	r3, [fp, #-8]
800284c4:	e5933018 	ldr	r3, [r3, #24]
800284c8:	e1a01003 	mov	r1, r3
800284cc:	e59f00f8 	ldr	r0, [pc, #248]	@ 800285cc <dump_trapframe+0x16c>
800284d0:	ebffe4f0 	bl	80021898 <cprintf>
800284d4:	e51b3008 	ldr	r3, [fp, #-8]
800284d8:	e593301c 	ldr	r3, [r3, #28]
800284dc:	e1a01003 	mov	r1, r3
800284e0:	e59f00e8 	ldr	r0, [pc, #232]	@ 800285d0 <dump_trapframe+0x170>
800284e4:	ebffe4eb 	bl	80021898 <cprintf>
800284e8:	e51b3008 	ldr	r3, [fp, #-8]
800284ec:	e5933020 	ldr	r3, [r3, #32]
800284f0:	e1a01003 	mov	r1, r3
800284f4:	e59f00d8 	ldr	r0, [pc, #216]	@ 800285d4 <dump_trapframe+0x174>
800284f8:	ebffe4e6 	bl	80021898 <cprintf>
800284fc:	e51b3008 	ldr	r3, [fp, #-8]
80028500:	e5933024 	ldr	r3, [r3, #36]	@ 0x24
80028504:	e1a01003 	mov	r1, r3
80028508:	e59f00c8 	ldr	r0, [pc, #200]	@ 800285d8 <dump_trapframe+0x178>
8002850c:	ebffe4e1 	bl	80021898 <cprintf>
80028510:	e51b3008 	ldr	r3, [fp, #-8]
80028514:	e5933028 	ldr	r3, [r3, #40]	@ 0x28
80028518:	e1a01003 	mov	r1, r3
8002851c:	e59f00b8 	ldr	r0, [pc, #184]	@ 800285dc <dump_trapframe+0x17c>
80028520:	ebffe4dc 	bl	80021898 <cprintf>
80028524:	e51b3008 	ldr	r3, [fp, #-8]
80028528:	e593302c 	ldr	r3, [r3, #44]	@ 0x2c
8002852c:	e1a01003 	mov	r1, r3
80028530:	e59f00a8 	ldr	r0, [pc, #168]	@ 800285e0 <dump_trapframe+0x180>
80028534:	ebffe4d7 	bl	80021898 <cprintf>
80028538:	e51b3008 	ldr	r3, [fp, #-8]
8002853c:	e5933030 	ldr	r3, [r3, #48]	@ 0x30
80028540:	e1a01003 	mov	r1, r3
80028544:	e59f0098 	ldr	r0, [pc, #152]	@ 800285e4 <dump_trapframe+0x184>
80028548:	ebffe4d2 	bl	80021898 <cprintf>
8002854c:	e51b3008 	ldr	r3, [fp, #-8]
80028550:	e5933034 	ldr	r3, [r3, #52]	@ 0x34
80028554:	e1a01003 	mov	r1, r3
80028558:	e59f0088 	ldr	r0, [pc, #136]	@ 800285e8 <dump_trapframe+0x188>
8002855c:	ebffe4cd 	bl	80021898 <cprintf>
80028560:	e51b3008 	ldr	r3, [fp, #-8]
80028564:	e5933038 	ldr	r3, [r3, #56]	@ 0x38
80028568:	e1a01003 	mov	r1, r3
8002856c:	e59f0078 	ldr	r0, [pc, #120]	@ 800285ec <dump_trapframe+0x18c>
80028570:	ebffe4c8 	bl	80021898 <cprintf>
80028574:	e51b3008 	ldr	r3, [fp, #-8]
80028578:	e593303c 	ldr	r3, [r3, #60]	@ 0x3c
8002857c:	e1a01003 	mov	r1, r3
80028580:	e59f0068 	ldr	r0, [pc, #104]	@ 800285f0 <dump_trapframe+0x190>
80028584:	ebffe4c3 	bl	80021898 <cprintf>
80028588:	e51b3008 	ldr	r3, [fp, #-8]
8002858c:	e5933040 	ldr	r3, [r3, #64]	@ 0x40
80028590:	e1a01003 	mov	r1, r3
80028594:	e59f0058 	ldr	r0, [pc, #88]	@ 800285f4 <dump_trapframe+0x194>
80028598:	ebffe4be 	bl	80021898 <cprintf>
8002859c:	e51b3008 	ldr	r3, [fp, #-8]
800285a0:	e5933044 	ldr	r3, [r3, #68]	@ 0x44
800285a4:	e1a01003 	mov	r1, r3
800285a8:	e59f0048 	ldr	r0, [pc, #72]	@ 800285f8 <dump_trapframe+0x198>
800285ac:	ebffe4b9 	bl	80021898 <cprintf>
800285b0:	e1a00000 	nop			@ (mov r0, r0)
800285b4:	e24bd004 	sub	sp, fp, #4
800285b8:	e8bd8800 	pop	{fp, pc}
800285bc:	8002a18c 	.word	0x8002a18c
800285c0:	8002a19c 	.word	0x8002a19c
800285c4:	8002a1ac 	.word	0x8002a1ac
800285c8:	8002a1bc 	.word	0x8002a1bc
800285cc:	8002a1cc 	.word	0x8002a1cc
800285d0:	8002a1dc 	.word	0x8002a1dc
800285d4:	8002a1ec 	.word	0x8002a1ec
800285d8:	8002a1fc 	.word	0x8002a1fc
800285dc:	8002a20c 	.word	0x8002a20c
800285e0:	8002a21c 	.word	0x8002a21c
800285e4:	8002a22c 	.word	0x8002a22c
800285e8:	8002a23c 	.word	0x8002a23c
800285ec:	8002a24c 	.word	0x8002a24c
800285f0:	8002a25c 	.word	0x8002a25c
800285f4:	8002a26c 	.word	0x8002a26c
800285f8:	8002a27c 	.word	0x8002a27c

800285fc <v2p>:
800285fc:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
80028600:	e28db000 	add	fp, sp, #0
80028604:	e24dd00c 	sub	sp, sp, #12
80028608:	e50b0008 	str	r0, [fp, #-8]
8002860c:	e51b3008 	ldr	r3, [fp, #-8]
80028610:	e2833102 	add	r3, r3, #-2147483648	@ 0x80000000
80028614:	e1a00003 	mov	r0, r3
80028618:	e28bd000 	add	sp, fp, #0
8002861c:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
80028620:	e12fff1e 	bx	lr

80028624 <p2v>:
80028624:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
80028628:	e28db000 	add	fp, sp, #0
8002862c:	e24dd00c 	sub	sp, sp, #12
80028630:	e50b0008 	str	r0, [fp, #-8]
80028634:	e51b3008 	ldr	r3, [fp, #-8]
80028638:	e2833102 	add	r3, r3, #-2147483648	@ 0x80000000
8002863c:	e1a00003 	mov	r0, r3
80028640:	e28bd000 	add	sp, fp, #0
80028644:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
80028648:	e12fff1e 	bx	lr

8002864c <init_vmm>:
8002864c:	e92d4800 	push	{fp, lr}
80028650:	e28db004 	add	fp, sp, #4
80028654:	e59f1018 	ldr	r1, [pc, #24]	@ 80028674 <init_vmm+0x28>
80028658:	e59f0018 	ldr	r0, [pc, #24]	@ 80028678 <init_vmm+0x2c>
8002865c:	ebfff83a 	bl	8002674c <initlock>
80028660:	e59f3010 	ldr	r3, [pc, #16]	@ 80028678 <init_vmm+0x2c>
80028664:	e3a02000 	mov	r2, #0
80028668:	e5832034 	str	r2, [r3, #52]	@ 0x34
8002866c:	e1a00000 	nop			@ (mov r0, r0)
80028670:	e8bd8800 	pop	{fp, pc}
80028674:	8002a290 	.word	0x8002a290
80028678:	800b0ea4 	.word	0x800b0ea4

8002867c <_kpt_free>:
8002867c:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
80028680:	e28db000 	add	fp, sp, #0
80028684:	e24dd014 	sub	sp, sp, #20
80028688:	e50b0010 	str	r0, [fp, #-16]
8002868c:	e51b3010 	ldr	r3, [fp, #-16]
80028690:	e50b3008 	str	r3, [fp, #-8]
80028694:	e59f3024 	ldr	r3, [pc, #36]	@ 800286c0 <_kpt_free+0x44>
80028698:	e5932034 	ldr	r2, [r3, #52]	@ 0x34
8002869c:	e51b3008 	ldr	r3, [fp, #-8]
800286a0:	e5832000 	str	r2, [r3]
800286a4:	e59f2014 	ldr	r2, [pc, #20]	@ 800286c0 <_kpt_free+0x44>
800286a8:	e51b3008 	ldr	r3, [fp, #-8]
800286ac:	e5823034 	str	r3, [r2, #52]	@ 0x34
800286b0:	e1a00000 	nop			@ (mov r0, r0)
800286b4:	e28bd000 	add	sp, fp, #0
800286b8:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
800286bc:	e12fff1e 	bx	lr
800286c0:	800b0ea4 	.word	0x800b0ea4

800286c4 <kpt_free>:
800286c4:	e92d4800 	push	{fp, lr}
800286c8:	e28db004 	add	fp, sp, #4
800286cc:	e24dd008 	sub	sp, sp, #8
800286d0:	e50b0008 	str	r0, [fp, #-8]
800286d4:	e51b3008 	ldr	r3, [fp, #-8]
800286d8:	e59f2034 	ldr	r2, [pc, #52]	@ 80028714 <kpt_free+0x50>
800286dc:	e1530002 	cmp	r3, r2
800286e0:	9a000003 	bls	800286f4 <kpt_free+0x30>
800286e4:	e3a0100a 	mov	r1, #10
800286e8:	e51b0008 	ldr	r0, [fp, #-8]
800286ec:	ebffe3a3 	bl	80021580 <kfree>
800286f0:	ea000005 	b	8002870c <kpt_free+0x48>
800286f4:	e59f001c 	ldr	r0, [pc, #28]	@ 80028718 <kpt_free+0x54>
800286f8:	ebfff825 	bl	80026794 <acquire>
800286fc:	e51b0008 	ldr	r0, [fp, #-8]
80028700:	ebffffdd 	bl	8002867c <_kpt_free>
80028704:	e59f000c 	ldr	r0, [pc, #12]	@ 80028718 <kpt_free+0x54>
80028708:	ebfff82c 	bl	800267c0 <release>
8002870c:	e24bd004 	sub	sp, fp, #4
80028710:	e8bd8800 	pop	{fp, pc}
80028714:	800fffff 	.word	0x800fffff
80028718:	800b0ea4 	.word	0x800b0ea4

8002871c <kpt_freerange>:
8002871c:	e92d4800 	push	{fp, lr}
80028720:	e28db004 	add	fp, sp, #4
80028724:	e24dd008 	sub	sp, sp, #8
80028728:	e50b0008 	str	r0, [fp, #-8]
8002872c:	e50b100c 	str	r1, [fp, #-12]
80028730:	ea000005 	b	8002874c <kpt_freerange+0x30>
80028734:	e51b3008 	ldr	r3, [fp, #-8]
80028738:	e1a00003 	mov	r0, r3
8002873c:	ebffffce 	bl	8002867c <_kpt_free>
80028740:	e51b3008 	ldr	r3, [fp, #-8]
80028744:	e2833b01 	add	r3, r3, #1024	@ 0x400
80028748:	e50b3008 	str	r3, [fp, #-8]
8002874c:	e51b2008 	ldr	r2, [fp, #-8]
80028750:	e51b300c 	ldr	r3, [fp, #-12]
80028754:	e1520003 	cmp	r2, r3
80028758:	3afffff5 	bcc	80028734 <kpt_freerange+0x18>
8002875c:	e1a00000 	nop			@ (mov r0, r0)
80028760:	e1a00000 	nop			@ (mov r0, r0)
80028764:	e24bd004 	sub	sp, fp, #4
80028768:	e8bd8800 	pop	{fp, pc}

8002876c <kpt_alloc>:
8002876c:	e92d4800 	push	{fp, lr}
80028770:	e28db004 	add	fp, sp, #4
80028774:	e24dd008 	sub	sp, sp, #8
80028778:	e59f007c 	ldr	r0, [pc, #124]	@ 800287fc <kpt_alloc+0x90>
8002877c:	ebfff804 	bl	80026794 <acquire>
80028780:	e59f3074 	ldr	r3, [pc, #116]	@ 800287fc <kpt_alloc+0x90>
80028784:	e5933034 	ldr	r3, [r3, #52]	@ 0x34
80028788:	e50b3008 	str	r3, [fp, #-8]
8002878c:	e51b3008 	ldr	r3, [fp, #-8]
80028790:	e3530000 	cmp	r3, #0
80028794:	0a000003 	beq	800287a8 <kpt_alloc+0x3c>
80028798:	e51b3008 	ldr	r3, [fp, #-8]
8002879c:	e5933000 	ldr	r3, [r3]
800287a0:	e59f2054 	ldr	r2, [pc, #84]	@ 800287fc <kpt_alloc+0x90>
800287a4:	e5823034 	str	r3, [r2, #52]	@ 0x34
800287a8:	e59f004c 	ldr	r0, [pc, #76]	@ 800287fc <kpt_alloc+0x90>
800287ac:	ebfff803 	bl	800267c0 <release>
800287b0:	e51b3008 	ldr	r3, [fp, #-8]
800287b4:	e3530000 	cmp	r3, #0
800287b8:	1a000007 	bne	800287dc <kpt_alloc+0x70>
800287bc:	e3a0000a 	mov	r0, #10
800287c0:	ebffe317 	bl	80021424 <kmalloc>
800287c4:	e50b0008 	str	r0, [fp, #-8]
800287c8:	e51b3008 	ldr	r3, [fp, #-8]
800287cc:	e3530000 	cmp	r3, #0
800287d0:	1a000001 	bne	800287dc <kpt_alloc+0x70>
800287d4:	e59f0024 	ldr	r0, [pc, #36]	@ 80028800 <kpt_alloc+0x94>
800287d8:	ebffe4cb 	bl	80021b0c <panic>
800287dc:	e3a02b01 	mov	r2, #1024	@ 0x400
800287e0:	e3a01000 	mov	r1, #0
800287e4:	e51b0008 	ldr	r0, [fp, #-8]
800287e8:	ebffde04 	bl	80020000 <memset>
800287ec:	e51b3008 	ldr	r3, [fp, #-8]
800287f0:	e1a00003 	mov	r0, r3
800287f4:	e24bd004 	sub	sp, fp, #4
800287f8:	e8bd8800 	pop	{fp, pc}
800287fc:	800b0ea4 	.word	0x800b0ea4
80028800:	8002a294 	.word	0x8002a294

80028804 <walkpgdir>:
80028804:	e92d4800 	push	{fp, lr}
80028808:	e28db004 	add	fp, sp, #4
8002880c:	e24dd018 	sub	sp, sp, #24
80028810:	e50b0010 	str	r0, [fp, #-16]
80028814:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
80028818:	e50b2018 	str	r2, [fp, #-24]	@ 0xffffffe8
8002881c:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
80028820:	e1a03a23 	lsr	r3, r3, #20
80028824:	e1a03103 	lsl	r3, r3, #2
80028828:	e51b2010 	ldr	r2, [fp, #-16]
8002882c:	e0823003 	add	r3, r2, r3
80028830:	e50b300c 	str	r3, [fp, #-12]
80028834:	e51b300c 	ldr	r3, [fp, #-12]
80028838:	e5933000 	ldr	r3, [r3]
8002883c:	e2033003 	and	r3, r3, #3
80028840:	e3530000 	cmp	r3, #0
80028844:	0a000007 	beq	80028868 <walkpgdir+0x64>
80028848:	e51b300c 	ldr	r3, [fp, #-12]
8002884c:	e5933000 	ldr	r3, [r3]
80028850:	e3c33fff 	bic	r3, r3, #1020	@ 0x3fc
80028854:	e3c33003 	bic	r3, r3, #3
80028858:	e1a00003 	mov	r0, r3
8002885c:	ebffff70 	bl	80028624 <p2v>
80028860:	e50b0008 	str	r0, [fp, #-8]
80028864:	ea000013 	b	800288b8 <walkpgdir+0xb4>
80028868:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
8002886c:	e3530000 	cmp	r3, #0
80028870:	0a000004 	beq	80028888 <walkpgdir+0x84>
80028874:	ebffffbc 	bl	8002876c <kpt_alloc>
80028878:	e50b0008 	str	r0, [fp, #-8]
8002887c:	e51b3008 	ldr	r3, [fp, #-8]
80028880:	e3530000 	cmp	r3, #0
80028884:	1a000001 	bne	80028890 <walkpgdir+0x8c>
80028888:	e3a03000 	mov	r3, #0
8002888c:	ea00000f 	b	800288d0 <walkpgdir+0xcc>
80028890:	e3a02b01 	mov	r2, #1024	@ 0x400
80028894:	e3a01000 	mov	r1, #0
80028898:	e51b0008 	ldr	r0, [fp, #-8]
8002889c:	ebffddd7 	bl	80020000 <memset>
800288a0:	e51b0008 	ldr	r0, [fp, #-8]
800288a4:	ebffff54 	bl	800285fc <v2p>
800288a8:	e1a03000 	mov	r3, r0
800288ac:	e3832001 	orr	r2, r3, #1
800288b0:	e51b300c 	ldr	r3, [fp, #-12]
800288b4:	e5832000 	str	r2, [r3]
800288b8:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
800288bc:	e1a03623 	lsr	r3, r3, #12
800288c0:	e6ef3073 	uxtb	r3, r3
800288c4:	e1a03103 	lsl	r3, r3, #2
800288c8:	e51b2008 	ldr	r2, [fp, #-8]
800288cc:	e0823003 	add	r3, r2, r3
800288d0:	e1a00003 	mov	r0, r3
800288d4:	e24bd004 	sub	sp, fp, #4
800288d8:	e8bd8800 	pop	{fp, pc}

800288dc <mappages>:
800288dc:	e92d4800 	push	{fp, lr}
800288e0:	e28db004 	add	fp, sp, #4
800288e4:	e24dd020 	sub	sp, sp, #32
800288e8:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
800288ec:	e50b101c 	str	r1, [fp, #-28]	@ 0xffffffe4
800288f0:	e50b2020 	str	r2, [fp, #-32]	@ 0xffffffe0
800288f4:	e50b3024 	str	r3, [fp, #-36]	@ 0xffffffdc
800288f8:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
800288fc:	e3c33eff 	bic	r3, r3, #4080	@ 0xff0
80028900:	e3c3300f 	bic	r3, r3, #15
80028904:	e50b3008 	str	r3, [fp, #-8]
80028908:	e51b201c 	ldr	r2, [fp, #-28]	@ 0xffffffe4
8002890c:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
80028910:	e0823003 	add	r3, r2, r3
80028914:	e2433001 	sub	r3, r3, #1
80028918:	e3c33eff 	bic	r3, r3, #4080	@ 0xff0
8002891c:	e3c3300f 	bic	r3, r3, #15
80028920:	e50b300c 	str	r3, [fp, #-12]
80028924:	e3a02001 	mov	r2, #1
80028928:	e51b1008 	ldr	r1, [fp, #-8]
8002892c:	e51b0018 	ldr	r0, [fp, #-24]	@ 0xffffffe8
80028930:	ebffffb3 	bl	80028804 <walkpgdir>
80028934:	e50b0010 	str	r0, [fp, #-16]
80028938:	e51b3010 	ldr	r3, [fp, #-16]
8002893c:	e3530000 	cmp	r3, #0
80028940:	1a000001 	bne	8002894c <mappages+0x70>
80028944:	e3e03000 	mvn	r3, #0
80028948:	ea00001b 	b	800289bc <mappages+0xe0>
8002894c:	e51b3010 	ldr	r3, [fp, #-16]
80028950:	e5933000 	ldr	r3, [r3]
80028954:	e2033003 	and	r3, r3, #3
80028958:	e3530000 	cmp	r3, #0
8002895c:	0a000001 	beq	80028968 <mappages+0x8c>
80028960:	e59f0060 	ldr	r0, [pc, #96]	@ 800289c8 <mappages+0xec>
80028964:	ebffe468 	bl	80021b0c <panic>
80028968:	e59b3004 	ldr	r3, [fp, #4]
8002896c:	e1a03203 	lsl	r3, r3, #4
80028970:	e2032030 	and	r2, r3, #48	@ 0x30
80028974:	e51b3024 	ldr	r3, [fp, #-36]	@ 0xffffffdc
80028978:	e1823003 	orr	r3, r2, r3
8002897c:	e383200e 	orr	r2, r3, #14
80028980:	e51b3010 	ldr	r3, [fp, #-16]
80028984:	e5832000 	str	r2, [r3]
80028988:	e51b2008 	ldr	r2, [fp, #-8]
8002898c:	e51b300c 	ldr	r3, [fp, #-12]
80028990:	e1520003 	cmp	r2, r3
80028994:	0a000006 	beq	800289b4 <mappages+0xd8>
80028998:	e51b3008 	ldr	r3, [fp, #-8]
8002899c:	e2833a01 	add	r3, r3, #4096	@ 0x1000
800289a0:	e50b3008 	str	r3, [fp, #-8]
800289a4:	e51b3024 	ldr	r3, [fp, #-36]	@ 0xffffffdc
800289a8:	e2833a01 	add	r3, r3, #4096	@ 0x1000
800289ac:	e50b3024 	str	r3, [fp, #-36]	@ 0xffffffdc
800289b0:	eaffffdb 	b	80028924 <mappages+0x48>
800289b4:	e1a00000 	nop			@ (mov r0, r0)
800289b8:	e3a03000 	mov	r3, #0
800289bc:	e1a00003 	mov	r0, r3
800289c0:	e24bd004 	sub	sp, fp, #4
800289c4:	e8bd8800 	pop	{fp, pc}
800289c8:	8002a2a4 	.word	0x8002a2a4

800289cc <flush_tlb>:
800289cc:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
800289d0:	e28db000 	add	fp, sp, #0
800289d4:	e24dd00c 	sub	sp, sp, #12
800289d8:	e3a03000 	mov	r3, #0
800289dc:	e50b3008 	str	r3, [fp, #-8]
800289e0:	e51b3008 	ldr	r3, [fp, #-8]
800289e4:	ee083f17 	mcr	15, 0, r3, cr8, cr7, {0}
800289e8:	e51b3008 	ldr	r3, [fp, #-8]
800289ec:	ee073f1a 	mcr	15, 0, r3, cr7, cr10, {0}
800289f0:	e51b3008 	ldr	r3, [fp, #-8]
800289f4:	ee073f1b 	mcr	15, 0, r3, cr7, cr11, {0}
800289f8:	e1a00000 	nop			@ (mov r0, r0)
800289fc:	e28bd000 	add	sp, fp, #0
80028a00:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
80028a04:	e12fff1e 	bx	lr

80028a08 <switchuvm>:
80028a08:	e92d4800 	push	{fp, lr}
80028a0c:	e28db004 	add	fp, sp, #4
80028a10:	e24dd010 	sub	sp, sp, #16
80028a14:	e50b0010 	str	r0, [fp, #-16]
80028a18:	ebffdf03 	bl	8002062c <pushcli>
80028a1c:	e51b3010 	ldr	r3, [fp, #-16]
80028a20:	e5933004 	ldr	r3, [r3, #4]
80028a24:	e3530000 	cmp	r3, #0
80028a28:	1a000001 	bne	80028a34 <switchuvm+0x2c>
80028a2c:	e59f002c 	ldr	r0, [pc, #44]	@ 80028a60 <switchuvm+0x58>
80028a30:	ebffe435 	bl	80021b0c <panic>
80028a34:	e51b3010 	ldr	r3, [fp, #-16]
80028a38:	e5933004 	ldr	r3, [r3, #4]
80028a3c:	e2833102 	add	r3, r3, #-2147483648	@ 0x80000000
80028a40:	e50b3008 	str	r3, [fp, #-8]
80028a44:	e51b3008 	ldr	r3, [fp, #-8]
80028a48:	ee023f10 	mcr	15, 0, r3, cr2, cr0, {0}
80028a4c:	ebffffde 	bl	800289cc <flush_tlb>
80028a50:	ebffdf0a 	bl	80020680 <popcli>
80028a54:	e1a00000 	nop			@ (mov r0, r0)
80028a58:	e24bd004 	sub	sp, fp, #4
80028a5c:	e8bd8800 	pop	{fp, pc}
80028a60:	8002a2ac 	.word	0x8002a2ac

80028a64 <inituvm>:
80028a64:	e92d4800 	push	{fp, lr}
80028a68:	e28db004 	add	fp, sp, #4
80028a6c:	e24dd020 	sub	sp, sp, #32
80028a70:	e50b0010 	str	r0, [fp, #-16]
80028a74:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
80028a78:	e50b2018 	str	r2, [fp, #-24]	@ 0xffffffe8
80028a7c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80028a80:	e3530a01 	cmp	r3, #4096	@ 0x1000
80028a84:	3a000001 	bcc	80028a90 <inituvm+0x2c>
80028a88:	e59f0058 	ldr	r0, [pc, #88]	@ 80028ae8 <inituvm+0x84>
80028a8c:	ebffe41e 	bl	80021b0c <panic>
80028a90:	ebffe2e6 	bl	80021630 <alloc_page>
80028a94:	e50b0008 	str	r0, [fp, #-8]
80028a98:	e3a02a01 	mov	r2, #4096	@ 0x1000
80028a9c:	e3a01000 	mov	r1, #0
80028aa0:	e51b0008 	ldr	r0, [fp, #-8]
80028aa4:	ebffdd55 	bl	80020000 <memset>
80028aa8:	e51b0008 	ldr	r0, [fp, #-8]
80028aac:	ebfffed2 	bl	800285fc <v2p>
80028ab0:	e1a03000 	mov	r3, r0
80028ab4:	e3a02003 	mov	r2, #3
80028ab8:	e58d2000 	str	r2, [sp]
80028abc:	e3a02a01 	mov	r2, #4096	@ 0x1000
80028ac0:	e3a01000 	mov	r1, #0
80028ac4:	e51b0010 	ldr	r0, [fp, #-16]
80028ac8:	ebffff83 	bl	800288dc <mappages>
80028acc:	e51b2018 	ldr	r2, [fp, #-24]	@ 0xffffffe8
80028ad0:	e51b1014 	ldr	r1, [fp, #-20]	@ 0xffffffec
80028ad4:	e51b0008 	ldr	r0, [fp, #-8]
80028ad8:	ebffddba 	bl	800201c8 <memmove>
80028adc:	e1a00000 	nop			@ (mov r0, r0)
80028ae0:	e24bd004 	sub	sp, fp, #4
80028ae4:	e8bd8800 	pop	{fp, pc}
80028ae8:	8002a2c0 	.word	0x8002a2c0

80028aec <loaduvm>:
80028aec:	e92d4800 	push	{fp, lr}
80028af0:	e28db004 	add	fp, sp, #4
80028af4:	e24dd020 	sub	sp, sp, #32
80028af8:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
80028afc:	e50b101c 	str	r1, [fp, #-28]	@ 0xffffffe4
80028b00:	e50b2020 	str	r2, [fp, #-32]	@ 0xffffffe0
80028b04:	e50b3024 	str	r3, [fp, #-36]	@ 0xffffffdc
80028b08:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
80028b0c:	e1a03a03 	lsl	r3, r3, #20
80028b10:	e1a03a23 	lsr	r3, r3, #20
80028b14:	e3530000 	cmp	r3, #0
80028b18:	0a000001 	beq	80028b24 <loaduvm+0x38>
80028b1c:	e59f00f0 	ldr	r0, [pc, #240]	@ 80028c14 <loaduvm+0x128>
80028b20:	ebffe3f9 	bl	80021b0c <panic>
80028b24:	e3a03000 	mov	r3, #0
80028b28:	e50b3008 	str	r3, [fp, #-8]
80028b2c:	ea000030 	b	80028bf4 <loaduvm+0x108>
80028b30:	e51b201c 	ldr	r2, [fp, #-28]	@ 0xffffffe4
80028b34:	e51b3008 	ldr	r3, [fp, #-8]
80028b38:	e0823003 	add	r3, r2, r3
80028b3c:	e3a02000 	mov	r2, #0
80028b40:	e1a01003 	mov	r1, r3
80028b44:	e51b0018 	ldr	r0, [fp, #-24]	@ 0xffffffe8
80028b48:	ebffff2d 	bl	80028804 <walkpgdir>
80028b4c:	e50b0010 	str	r0, [fp, #-16]
80028b50:	e51b3010 	ldr	r3, [fp, #-16]
80028b54:	e3530000 	cmp	r3, #0
80028b58:	1a000001 	bne	80028b64 <loaduvm+0x78>
80028b5c:	e59f00b4 	ldr	r0, [pc, #180]	@ 80028c18 <loaduvm+0x12c>
80028b60:	ebffe3e9 	bl	80021b0c <panic>
80028b64:	e51b3010 	ldr	r3, [fp, #-16]
80028b68:	e5933000 	ldr	r3, [r3]
80028b6c:	e3c33eff 	bic	r3, r3, #4080	@ 0xff0
80028b70:	e3c3300f 	bic	r3, r3, #15
80028b74:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
80028b78:	e59b2004 	ldr	r2, [fp, #4]
80028b7c:	e51b3008 	ldr	r3, [fp, #-8]
80028b80:	e0423003 	sub	r3, r2, r3
80028b84:	e3530a01 	cmp	r3, #4096	@ 0x1000
80028b88:	2a000004 	bcs	80028ba0 <loaduvm+0xb4>
80028b8c:	e59b2004 	ldr	r2, [fp, #4]
80028b90:	e51b3008 	ldr	r3, [fp, #-8]
80028b94:	e0423003 	sub	r3, r2, r3
80028b98:	e50b300c 	str	r3, [fp, #-12]
80028b9c:	ea000001 	b	80028ba8 <loaduvm+0xbc>
80028ba0:	e3a03a01 	mov	r3, #4096	@ 0x1000
80028ba4:	e50b300c 	str	r3, [fp, #-12]
80028ba8:	e51b0014 	ldr	r0, [fp, #-20]	@ 0xffffffec
80028bac:	ebfffe9c 	bl	80028624 <p2v>
80028bb0:	e1a01000 	mov	r1, r0
80028bb4:	e51b2024 	ldr	r2, [fp, #-36]	@ 0xffffffdc
80028bb8:	e51b3008 	ldr	r3, [fp, #-8]
80028bbc:	e0822003 	add	r2, r2, r3
80028bc0:	e51b300c 	ldr	r3, [fp, #-12]
80028bc4:	e51b0020 	ldr	r0, [fp, #-32]	@ 0xffffffe0
80028bc8:	ebffeb48 	bl	800238f0 <readi>
80028bcc:	e1a03000 	mov	r3, r0
80028bd0:	e1a02003 	mov	r2, r3
80028bd4:	e51b300c 	ldr	r3, [fp, #-12]
80028bd8:	e1530002 	cmp	r3, r2
80028bdc:	0a000001 	beq	80028be8 <loaduvm+0xfc>
80028be0:	e3e03000 	mvn	r3, #0
80028be4:	ea000007 	b	80028c08 <loaduvm+0x11c>
80028be8:	e51b3008 	ldr	r3, [fp, #-8]
80028bec:	e2833a01 	add	r3, r3, #4096	@ 0x1000
80028bf0:	e50b3008 	str	r3, [fp, #-8]
80028bf4:	e51b2008 	ldr	r2, [fp, #-8]
80028bf8:	e59b3004 	ldr	r3, [fp, #4]
80028bfc:	e1520003 	cmp	r2, r3
80028c00:	3affffca 	bcc	80028b30 <loaduvm+0x44>
80028c04:	e3a03000 	mov	r3, #0
80028c08:	e1a00003 	mov	r0, r3
80028c0c:	e24bd004 	sub	sp, fp, #4
80028c10:	e8bd8800 	pop	{fp, pc}
80028c14:	8002a2dc 	.word	0x8002a2dc
80028c18:	8002a300 	.word	0x8002a300

80028c1c <allocuvm>:
80028c1c:	e92d4810 	push	{r4, fp, lr}
80028c20:	e28db008 	add	fp, sp, #8
80028c24:	e24dd024 	sub	sp, sp, #36	@ 0x24
80028c28:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
80028c2c:	e50b101c 	str	r1, [fp, #-28]	@ 0xffffffe4
80028c30:	e50b2020 	str	r2, [fp, #-32]	@ 0xffffffe0
80028c34:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
80028c38:	e373021f 	cmn	r3, #-268435455	@ 0xf0000001
80028c3c:	9a000001 	bls	80028c48 <allocuvm+0x2c>
80028c40:	e3a03000 	mov	r3, #0
80028c44:	ea00002f 	b	80028d08 <allocuvm+0xec>
80028c48:	e51b2020 	ldr	r2, [fp, #-32]	@ 0xffffffe0
80028c4c:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
80028c50:	e1520003 	cmp	r2, r3
80028c54:	2a000001 	bcs	80028c60 <allocuvm+0x44>
80028c58:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
80028c5c:	ea000029 	b	80028d08 <allocuvm+0xec>
80028c60:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
80028c64:	e2833eff 	add	r3, r3, #4080	@ 0xff0
80028c68:	e283300f 	add	r3, r3, #15
80028c6c:	e3c33eff 	bic	r3, r3, #4080	@ 0xff0
80028c70:	e3c3300f 	bic	r3, r3, #15
80028c74:	e50b3010 	str	r3, [fp, #-16]
80028c78:	ea00001d 	b	80028cf4 <allocuvm+0xd8>
80028c7c:	ebffe26b 	bl	80021630 <alloc_page>
80028c80:	e50b0014 	str	r0, [fp, #-20]	@ 0xffffffec
80028c84:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
80028c88:	e3530000 	cmp	r3, #0
80028c8c:	1a000007 	bne	80028cb0 <allocuvm+0x94>
80028c90:	e59f007c 	ldr	r0, [pc, #124]	@ 80028d14 <allocuvm+0xf8>
80028c94:	ebffe2ff 	bl	80021898 <cprintf>
80028c98:	e51b201c 	ldr	r2, [fp, #-28]	@ 0xffffffe4
80028c9c:	e51b1020 	ldr	r1, [fp, #-32]	@ 0xffffffe0
80028ca0:	e51b0018 	ldr	r0, [fp, #-24]	@ 0xffffffe8
80028ca4:	eb00001b 	bl	80028d18 <deallocuvm>
80028ca8:	e3a03000 	mov	r3, #0
80028cac:	ea000015 	b	80028d08 <allocuvm+0xec>
80028cb0:	e3a02a01 	mov	r2, #4096	@ 0x1000
80028cb4:	e3a01000 	mov	r1, #0
80028cb8:	e51b0014 	ldr	r0, [fp, #-20]	@ 0xffffffec
80028cbc:	ebffdccf 	bl	80020000 <memset>
80028cc0:	e51b4010 	ldr	r4, [fp, #-16]
80028cc4:	e51b0014 	ldr	r0, [fp, #-20]	@ 0xffffffec
80028cc8:	ebfffe4b 	bl	800285fc <v2p>
80028ccc:	e1a03000 	mov	r3, r0
80028cd0:	e3a02003 	mov	r2, #3
80028cd4:	e58d2000 	str	r2, [sp]
80028cd8:	e3a02a01 	mov	r2, #4096	@ 0x1000
80028cdc:	e1a01004 	mov	r1, r4
80028ce0:	e51b0018 	ldr	r0, [fp, #-24]	@ 0xffffffe8
80028ce4:	ebfffefc 	bl	800288dc <mappages>
80028ce8:	e51b3010 	ldr	r3, [fp, #-16]
80028cec:	e2833a01 	add	r3, r3, #4096	@ 0x1000
80028cf0:	e50b3010 	str	r3, [fp, #-16]
80028cf4:	e51b2010 	ldr	r2, [fp, #-16]
80028cf8:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
80028cfc:	e1520003 	cmp	r2, r3
80028d00:	3affffdd 	bcc	80028c7c <allocuvm+0x60>
80028d04:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
80028d08:	e1a00003 	mov	r0, r3
80028d0c:	e24bd008 	sub	sp, fp, #8
80028d10:	e8bd8810 	pop	{r4, fp, pc}
80028d14:	8002a320 	.word	0x8002a320

80028d18 <deallocuvm>:
80028d18:	e92d4800 	push	{fp, lr}
80028d1c:	e28db004 	add	fp, sp, #4
80028d20:	e24dd020 	sub	sp, sp, #32
80028d24:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
80028d28:	e50b101c 	str	r1, [fp, #-28]	@ 0xffffffe4
80028d2c:	e50b2020 	str	r2, [fp, #-32]	@ 0xffffffe0
80028d30:	e51b2020 	ldr	r2, [fp, #-32]	@ 0xffffffe0
80028d34:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
80028d38:	e1520003 	cmp	r2, r3
80028d3c:	3a000001 	bcc	80028d48 <deallocuvm+0x30>
80028d40:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
80028d44:	ea000035 	b	80028e20 <deallocuvm+0x108>
80028d48:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
80028d4c:	e2833eff 	add	r3, r3, #4080	@ 0xff0
80028d50:	e283300f 	add	r3, r3, #15
80028d54:	e3c33eff 	bic	r3, r3, #4080	@ 0xff0
80028d58:	e3c3300f 	bic	r3, r3, #15
80028d5c:	e50b3008 	str	r3, [fp, #-8]
80028d60:	ea000029 	b	80028e0c <deallocuvm+0xf4>
80028d64:	e51b3008 	ldr	r3, [fp, #-8]
80028d68:	e3a02000 	mov	r2, #0
80028d6c:	e1a01003 	mov	r1, r3
80028d70:	e51b0018 	ldr	r0, [fp, #-24]	@ 0xffffffe8
80028d74:	ebfffea2 	bl	80028804 <walkpgdir>
80028d78:	e50b000c 	str	r0, [fp, #-12]
80028d7c:	e51b300c 	ldr	r3, [fp, #-12]
80028d80:	e3530000 	cmp	r3, #0
80028d84:	1a000006 	bne	80028da4 <deallocuvm+0x8c>
80028d88:	e51b3008 	ldr	r3, [fp, #-8]
80028d8c:	e243337f 	sub	r3, r3, #-67108863	@ 0xfc000001
80028d90:	e243363f 	sub	r3, r3, #66060288	@ 0x3f00000
80028d94:	e1a03a23 	lsr	r3, r3, #20
80028d98:	e1a03a03 	lsl	r3, r3, #20
80028d9c:	e50b3008 	str	r3, [fp, #-8]
80028da0:	ea000016 	b	80028e00 <deallocuvm+0xe8>
80028da4:	e51b300c 	ldr	r3, [fp, #-12]
80028da8:	e5933000 	ldr	r3, [r3]
80028dac:	e2033003 	and	r3, r3, #3
80028db0:	e3530000 	cmp	r3, #0
80028db4:	0a000011 	beq	80028e00 <deallocuvm+0xe8>
80028db8:	e51b300c 	ldr	r3, [fp, #-12]
80028dbc:	e5933000 	ldr	r3, [r3]
80028dc0:	e3c33eff 	bic	r3, r3, #4080	@ 0xff0
80028dc4:	e3c3300f 	bic	r3, r3, #15
80028dc8:	e50b3010 	str	r3, [fp, #-16]
80028dcc:	e51b3010 	ldr	r3, [fp, #-16]
80028dd0:	e3530000 	cmp	r3, #0
80028dd4:	1a000001 	bne	80028de0 <deallocuvm+0xc8>
80028dd8:	e59f004c 	ldr	r0, [pc, #76]	@ 80028e2c <deallocuvm+0x114>
80028ddc:	ebffe34a 	bl	80021b0c <panic>
80028de0:	e51b0010 	ldr	r0, [fp, #-16]
80028de4:	ebfffe0e 	bl	80028624 <p2v>
80028de8:	e1a03000 	mov	r3, r0
80028dec:	e1a00003 	mov	r0, r3
80028df0:	ebffe204 	bl	80021608 <free_page>
80028df4:	e51b300c 	ldr	r3, [fp, #-12]
80028df8:	e3a02000 	mov	r2, #0
80028dfc:	e5832000 	str	r2, [r3]
80028e00:	e51b3008 	ldr	r3, [fp, #-8]
80028e04:	e2833a01 	add	r3, r3, #4096	@ 0x1000
80028e08:	e50b3008 	str	r3, [fp, #-8]
80028e0c:	e51b2008 	ldr	r2, [fp, #-8]
80028e10:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
80028e14:	e1520003 	cmp	r2, r3
80028e18:	3affffd1 	bcc	80028d64 <deallocuvm+0x4c>
80028e1c:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
80028e20:	e1a00003 	mov	r0, r3
80028e24:	e24bd004 	sub	sp, fp, #4
80028e28:	e8bd8800 	pop	{fp, pc}
80028e2c:	8002a338 	.word	0x8002a338

80028e30 <freevm>:
80028e30:	e92d4800 	push	{fp, lr}
80028e34:	e28db004 	add	fp, sp, #4
80028e38:	e24dd010 	sub	sp, sp, #16
80028e3c:	e50b0010 	str	r0, [fp, #-16]
80028e40:	e51b3010 	ldr	r3, [fp, #-16]
80028e44:	e3530000 	cmp	r3, #0
80028e48:	1a000001 	bne	80028e54 <freevm+0x24>
80028e4c:	e59f0098 	ldr	r0, [pc, #152]	@ 80028eec <freevm+0xbc>
80028e50:	ebffe32d 	bl	80021b0c <panic>
80028e54:	e3a02000 	mov	r2, #0
80028e58:	e3a01201 	mov	r1, #268435456	@ 0x10000000
80028e5c:	e51b0010 	ldr	r0, [fp, #-16]
80028e60:	ebffffac 	bl	80028d18 <deallocuvm>
80028e64:	e3a03000 	mov	r3, #0
80028e68:	e50b3008 	str	r3, [fp, #-8]
80028e6c:	ea000016 	b	80028ecc <freevm+0x9c>
80028e70:	e51b3008 	ldr	r3, [fp, #-8]
80028e74:	e1a03103 	lsl	r3, r3, #2
80028e78:	e51b2010 	ldr	r2, [fp, #-16]
80028e7c:	e0823003 	add	r3, r2, r3
80028e80:	e5933000 	ldr	r3, [r3]
80028e84:	e2033003 	and	r3, r3, #3
80028e88:	e3530000 	cmp	r3, #0
80028e8c:	0a00000b 	beq	80028ec0 <freevm+0x90>
80028e90:	e51b3008 	ldr	r3, [fp, #-8]
80028e94:	e1a03103 	lsl	r3, r3, #2
80028e98:	e51b2010 	ldr	r2, [fp, #-16]
80028e9c:	e0823003 	add	r3, r2, r3
80028ea0:	e5933000 	ldr	r3, [r3]
80028ea4:	e3c33fff 	bic	r3, r3, #1020	@ 0x3fc
80028ea8:	e3c33003 	bic	r3, r3, #3
80028eac:	e1a00003 	mov	r0, r3
80028eb0:	ebfffddb 	bl	80028624 <p2v>
80028eb4:	e50b000c 	str	r0, [fp, #-12]
80028eb8:	e51b000c 	ldr	r0, [fp, #-12]
80028ebc:	ebfffe00 	bl	800286c4 <kpt_free>
80028ec0:	e51b3008 	ldr	r3, [fp, #-8]
80028ec4:	e2833001 	add	r3, r3, #1
80028ec8:	e50b3008 	str	r3, [fp, #-8]
80028ecc:	e51b3008 	ldr	r3, [fp, #-8]
80028ed0:	e35300ff 	cmp	r3, #255	@ 0xff
80028ed4:	9affffe5 	bls	80028e70 <freevm+0x40>
80028ed8:	e51b0010 	ldr	r0, [fp, #-16]
80028edc:	ebfffdf8 	bl	800286c4 <kpt_free>
80028ee0:	e1a00000 	nop			@ (mov r0, r0)
80028ee4:	e24bd004 	sub	sp, fp, #4
80028ee8:	e8bd8800 	pop	{fp, pc}
80028eec:	8002a344 	.word	0x8002a344

80028ef0 <clearpteu>:
80028ef0:	e92d4800 	push	{fp, lr}
80028ef4:	e28db004 	add	fp, sp, #4
80028ef8:	e24dd010 	sub	sp, sp, #16
80028efc:	e50b0010 	str	r0, [fp, #-16]
80028f00:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
80028f04:	e3a02000 	mov	r2, #0
80028f08:	e51b1014 	ldr	r1, [fp, #-20]	@ 0xffffffec
80028f0c:	e51b0010 	ldr	r0, [fp, #-16]
80028f10:	ebfffe3b 	bl	80028804 <walkpgdir>
80028f14:	e50b0008 	str	r0, [fp, #-8]
80028f18:	e51b3008 	ldr	r3, [fp, #-8]
80028f1c:	e3530000 	cmp	r3, #0
80028f20:	1a000001 	bne	80028f2c <clearpteu+0x3c>
80028f24:	e59f0024 	ldr	r0, [pc, #36]	@ 80028f50 <clearpteu+0x60>
80028f28:	ebffe2f7 	bl	80021b0c <panic>
80028f2c:	e51b3008 	ldr	r3, [fp, #-8]
80028f30:	e5933000 	ldr	r3, [r3]
80028f34:	e3c33030 	bic	r3, r3, #48	@ 0x30
80028f38:	e3832010 	orr	r2, r3, #16
80028f3c:	e51b3008 	ldr	r3, [fp, #-8]
80028f40:	e5832000 	str	r2, [r3]
80028f44:	e1a00000 	nop			@ (mov r0, r0)
80028f48:	e24bd004 	sub	sp, fp, #4
80028f4c:	e8bd8800 	pop	{fp, pc}
80028f50:	8002a358 	.word	0x8002a358

80028f54 <copyuvm>:
80028f54:	e92d4810 	push	{r4, fp, lr}
80028f58:	e28db008 	add	fp, sp, #8
80028f5c:	e24dd02c 	sub	sp, sp, #44	@ 0x2c
80028f60:	e50b0028 	str	r0, [fp, #-40]	@ 0xffffffd8
80028f64:	e50b102c 	str	r1, [fp, #-44]	@ 0xffffffd4
80028f68:	ebfffdff 	bl	8002876c <kpt_alloc>
80028f6c:	e50b0014 	str	r0, [fp, #-20]	@ 0xffffffec
80028f70:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
80028f74:	e3530000 	cmp	r3, #0
80028f78:	1a000001 	bne	80028f84 <copyuvm+0x30>
80028f7c:	e3a03000 	mov	r3, #0
80028f80:	ea000047 	b	800290a4 <copyuvm+0x150>
80028f84:	e3a03000 	mov	r3, #0
80028f88:	e50b3010 	str	r3, [fp, #-16]
80028f8c:	ea000038 	b	80029074 <copyuvm+0x120>
80028f90:	e51b3010 	ldr	r3, [fp, #-16]
80028f94:	e3a02000 	mov	r2, #0
80028f98:	e1a01003 	mov	r1, r3
80028f9c:	e51b0028 	ldr	r0, [fp, #-40]	@ 0xffffffd8
80028fa0:	ebfffe17 	bl	80028804 <walkpgdir>
80028fa4:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
80028fa8:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80028fac:	e3530000 	cmp	r3, #0
80028fb0:	1a000001 	bne	80028fbc <copyuvm+0x68>
80028fb4:	e59f00f4 	ldr	r0, [pc, #244]	@ 800290b0 <copyuvm+0x15c>
80028fb8:	ebffe2d3 	bl	80021b0c <panic>
80028fbc:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80028fc0:	e5933000 	ldr	r3, [r3]
80028fc4:	e2033003 	and	r3, r3, #3
80028fc8:	e3530000 	cmp	r3, #0
80028fcc:	1a000001 	bne	80028fd8 <copyuvm+0x84>
80028fd0:	e59f00dc 	ldr	r0, [pc, #220]	@ 800290b4 <copyuvm+0x160>
80028fd4:	ebffe2cc 	bl	80021b0c <panic>
80028fd8:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80028fdc:	e5933000 	ldr	r3, [r3]
80028fe0:	e3c33eff 	bic	r3, r3, #4080	@ 0xff0
80028fe4:	e3c3300f 	bic	r3, r3, #15
80028fe8:	e50b301c 	str	r3, [fp, #-28]	@ 0xffffffe4
80028fec:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80028ff0:	e5933000 	ldr	r3, [r3]
80028ff4:	e1a03223 	lsr	r3, r3, #4
80028ff8:	e2033003 	and	r3, r3, #3
80028ffc:	e50b3020 	str	r3, [fp, #-32]	@ 0xffffffe0
80029000:	ebffe18a 	bl	80021630 <alloc_page>
80029004:	e50b0024 	str	r0, [fp, #-36]	@ 0xffffffdc
80029008:	e51b3024 	ldr	r3, [fp, #-36]	@ 0xffffffdc
8002900c:	e3530000 	cmp	r3, #0
80029010:	0a00001d 	beq	8002908c <copyuvm+0x138>
80029014:	e51b001c 	ldr	r0, [fp, #-28]	@ 0xffffffe4
80029018:	ebfffd81 	bl	80028624 <p2v>
8002901c:	e1a03000 	mov	r3, r0
80029020:	e3a02a01 	mov	r2, #4096	@ 0x1000
80029024:	e1a01003 	mov	r1, r3
80029028:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
8002902c:	ebffdc65 	bl	800201c8 <memmove>
80029030:	e51b4010 	ldr	r4, [fp, #-16]
80029034:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
80029038:	ebfffd6f 	bl	800285fc <v2p>
8002903c:	e1a02000 	mov	r2, r0
80029040:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
80029044:	e58d3000 	str	r3, [sp]
80029048:	e1a03002 	mov	r3, r2
8002904c:	e3a02a01 	mov	r2, #4096	@ 0x1000
80029050:	e1a01004 	mov	r1, r4
80029054:	e51b0014 	ldr	r0, [fp, #-20]	@ 0xffffffec
80029058:	ebfffe1f 	bl	800288dc <mappages>
8002905c:	e1a03000 	mov	r3, r0
80029060:	e3530000 	cmp	r3, #0
80029064:	ba00000a 	blt	80029094 <copyuvm+0x140>
80029068:	e51b3010 	ldr	r3, [fp, #-16]
8002906c:	e2833a01 	add	r3, r3, #4096	@ 0x1000
80029070:	e50b3010 	str	r3, [fp, #-16]
80029074:	e51b2010 	ldr	r2, [fp, #-16]
80029078:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
8002907c:	e1520003 	cmp	r2, r3
80029080:	3affffc2 	bcc	80028f90 <copyuvm+0x3c>
80029084:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
80029088:	ea000005 	b	800290a4 <copyuvm+0x150>
8002908c:	e1a00000 	nop			@ (mov r0, r0)
80029090:	ea000000 	b	80029098 <copyuvm+0x144>
80029094:	e1a00000 	nop			@ (mov r0, r0)
80029098:	e51b0014 	ldr	r0, [fp, #-20]	@ 0xffffffec
8002909c:	ebffff63 	bl	80028e30 <freevm>
800290a0:	e3a03000 	mov	r3, #0
800290a4:	e1a00003 	mov	r0, r3
800290a8:	e24bd008 	sub	sp, fp, #8
800290ac:	e8bd8810 	pop	{r4, fp, pc}
800290b0:	8002a364 	.word	0x8002a364
800290b4:	8002a380 	.word	0x8002a380

800290b8 <uva2ka>:
800290b8:	e92d4800 	push	{fp, lr}
800290bc:	e28db004 	add	fp, sp, #4
800290c0:	e24dd010 	sub	sp, sp, #16
800290c4:	e50b0010 	str	r0, [fp, #-16]
800290c8:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
800290cc:	e3a02000 	mov	r2, #0
800290d0:	e51b1014 	ldr	r1, [fp, #-20]	@ 0xffffffec
800290d4:	e51b0010 	ldr	r0, [fp, #-16]
800290d8:	ebfffdc9 	bl	80028804 <walkpgdir>
800290dc:	e50b0008 	str	r0, [fp, #-8]
800290e0:	e51b3008 	ldr	r3, [fp, #-8]
800290e4:	e5933000 	ldr	r3, [r3]
800290e8:	e2033003 	and	r3, r3, #3
800290ec:	e3530000 	cmp	r3, #0
800290f0:	1a000001 	bne	800290fc <uva2ka+0x44>
800290f4:	e3a03000 	mov	r3, #0
800290f8:	ea00000e 	b	80029138 <uva2ka+0x80>
800290fc:	e51b3008 	ldr	r3, [fp, #-8]
80029100:	e5933000 	ldr	r3, [r3]
80029104:	e2033030 	and	r3, r3, #48	@ 0x30
80029108:	e3530030 	cmp	r3, #48	@ 0x30
8002910c:	0a000001 	beq	80029118 <uva2ka+0x60>
80029110:	e3a03000 	mov	r3, #0
80029114:	ea000007 	b	80029138 <uva2ka+0x80>
80029118:	e51b3008 	ldr	r3, [fp, #-8]
8002911c:	e5933000 	ldr	r3, [r3]
80029120:	e3c33eff 	bic	r3, r3, #4080	@ 0xff0
80029124:	e3c3300f 	bic	r3, r3, #15
80029128:	e1a00003 	mov	r0, r3
8002912c:	ebfffd3c 	bl	80028624 <p2v>
80029130:	e1a03000 	mov	r3, r0
80029134:	e1a00000 	nop			@ (mov r0, r0)
80029138:	e1a00003 	mov	r0, r3
8002913c:	e24bd004 	sub	sp, fp, #4
80029140:	e8bd8800 	pop	{fp, pc}

80029144 <copyout>:
80029144:	e92d4800 	push	{fp, lr}
80029148:	e28db004 	add	fp, sp, #4
8002914c:	e24dd020 	sub	sp, sp, #32
80029150:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
80029154:	e50b101c 	str	r1, [fp, #-28]	@ 0xffffffe4
80029158:	e50b2020 	str	r2, [fp, #-32]	@ 0xffffffe0
8002915c:	e50b3024 	str	r3, [fp, #-36]	@ 0xffffffdc
80029160:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
80029164:	e50b3008 	str	r3, [fp, #-8]
80029168:	ea00002c 	b	80029220 <copyout+0xdc>
8002916c:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
80029170:	e3c33eff 	bic	r3, r3, #4080	@ 0xff0
80029174:	e3c3300f 	bic	r3, r3, #15
80029178:	e50b3010 	str	r3, [fp, #-16]
8002917c:	e51b3010 	ldr	r3, [fp, #-16]
80029180:	e1a01003 	mov	r1, r3
80029184:	e51b0018 	ldr	r0, [fp, #-24]	@ 0xffffffe8
80029188:	ebffffca 	bl	800290b8 <uva2ka>
8002918c:	e50b0014 	str	r0, [fp, #-20]	@ 0xffffffec
80029190:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
80029194:	e3530000 	cmp	r3, #0
80029198:	1a000001 	bne	800291a4 <copyout+0x60>
8002919c:	e3e03000 	mvn	r3, #0
800291a0:	ea000022 	b	80029230 <copyout+0xec>
800291a4:	e51b2010 	ldr	r2, [fp, #-16]
800291a8:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
800291ac:	e0423003 	sub	r3, r2, r3
800291b0:	e2833a01 	add	r3, r3, #4096	@ 0x1000
800291b4:	e50b300c 	str	r3, [fp, #-12]
800291b8:	e51b200c 	ldr	r2, [fp, #-12]
800291bc:	e51b3024 	ldr	r3, [fp, #-36]	@ 0xffffffdc
800291c0:	e1520003 	cmp	r2, r3
800291c4:	9a000001 	bls	800291d0 <copyout+0x8c>
800291c8:	e51b3024 	ldr	r3, [fp, #-36]	@ 0xffffffdc
800291cc:	e50b300c 	str	r3, [fp, #-12]
800291d0:	e51b201c 	ldr	r2, [fp, #-28]	@ 0xffffffe4
800291d4:	e51b3010 	ldr	r3, [fp, #-16]
800291d8:	e0423003 	sub	r3, r2, r3
800291dc:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
800291e0:	e0823003 	add	r3, r2, r3
800291e4:	e51b200c 	ldr	r2, [fp, #-12]
800291e8:	e51b1008 	ldr	r1, [fp, #-8]
800291ec:	e1a00003 	mov	r0, r3
800291f0:	ebffdbf4 	bl	800201c8 <memmove>
800291f4:	e51b2024 	ldr	r2, [fp, #-36]	@ 0xffffffdc
800291f8:	e51b300c 	ldr	r3, [fp, #-12]
800291fc:	e0423003 	sub	r3, r2, r3
80029200:	e50b3024 	str	r3, [fp, #-36]	@ 0xffffffdc
80029204:	e51b2008 	ldr	r2, [fp, #-8]
80029208:	e51b300c 	ldr	r3, [fp, #-12]
8002920c:	e0823003 	add	r3, r2, r3
80029210:	e50b3008 	str	r3, [fp, #-8]
80029214:	e51b3010 	ldr	r3, [fp, #-16]
80029218:	e2833a01 	add	r3, r3, #4096	@ 0x1000
8002921c:	e50b301c 	str	r3, [fp, #-28]	@ 0xffffffe4
80029220:	e51b3024 	ldr	r3, [fp, #-36]	@ 0xffffffdc
80029224:	e3530000 	cmp	r3, #0
80029228:	1affffcf 	bne	8002916c <copyout+0x28>
8002922c:	e3a03000 	mov	r3, #0
80029230:	e1a00003 	mov	r0, r3
80029234:	e24bd004 	sub	sp, fp, #4
80029238:	e8bd8800 	pop	{fp, pc}

8002923c <paging_init>:
8002923c:	e92d4800 	push	{fp, lr}
80029240:	e28db004 	add	fp, sp, #4
80029244:	e24dd010 	sub	sp, sp, #16
80029248:	e50b0008 	str	r0, [fp, #-8]
8002924c:	e50b100c 	str	r1, [fp, #-12]
80029250:	e59f0034 	ldr	r0, [pc, #52]	@ 8002928c <paging_init+0x50>
80029254:	e51b3008 	ldr	r3, [fp, #-8]
80029258:	e2833102 	add	r3, r3, #-2147483648	@ 0x80000000
8002925c:	e1a01003 	mov	r1, r3
80029260:	e51b200c 	ldr	r2, [fp, #-12]
80029264:	e51b3008 	ldr	r3, [fp, #-8]
80029268:	e0422003 	sub	r2, r2, r3
8002926c:	e3a03003 	mov	r3, #3
80029270:	e58d3000 	str	r3, [sp]
80029274:	e51b3008 	ldr	r3, [fp, #-8]
80029278:	ebfffd97 	bl	800288dc <mappages>
8002927c:	ebfffdd2 	bl	800289cc <flush_tlb>
80029280:	e1a00000 	nop			@ (mov r0, r0)
80029284:	e24bd004 	sub	sp, fp, #4
80029288:	e8bd8800 	pop	{fp, pc}
8002928c:	80014000 	.word	0x80014000

80029290 <default_isr>:
80029290:	e92d4800 	push	{fp, lr}
80029294:	e28db004 	add	fp, sp, #4
80029298:	e24dd008 	sub	sp, sp, #8
8002929c:	e50b0008 	str	r0, [fp, #-8]
800292a0:	e50b100c 	str	r1, [fp, #-12]
800292a4:	e51b100c 	ldr	r1, [fp, #-12]
800292a8:	e59f000c 	ldr	r0, [pc, #12]	@ 800292bc <default_isr+0x2c>
800292ac:	ebffe179 	bl	80021898 <cprintf>
800292b0:	e1a00000 	nop			@ (mov r0, r0)
800292b4:	e24bd004 	sub	sp, fp, #4
800292b8:	e8bd8800 	pop	{fp, pc}
800292bc:	8002a39c 	.word	0x8002a39c

800292c0 <pic_init>:
800292c0:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
800292c4:	e28db000 	add	fp, sp, #0
800292c8:	e24dd014 	sub	sp, sp, #20
800292cc:	e50b0010 	str	r0, [fp, #-16]
800292d0:	e59f2060 	ldr	r2, [pc, #96]	@ 80029338 <pic_init+0x78>
800292d4:	e51b3010 	ldr	r3, [fp, #-16]
800292d8:	e5823000 	str	r3, [r2]
800292dc:	e59f3054 	ldr	r3, [pc, #84]	@ 80029338 <pic_init+0x78>
800292e0:	e5933000 	ldr	r3, [r3]
800292e4:	e2833014 	add	r3, r3, #20
800292e8:	e3e02000 	mvn	r2, #0
800292ec:	e5832000 	str	r2, [r3]
800292f0:	e3a03000 	mov	r3, #0
800292f4:	e50b3008 	str	r3, [fp, #-8]
800292f8:	ea000006 	b	80029318 <pic_init+0x58>
800292fc:	e59f2038 	ldr	r2, [pc, #56]	@ 8002933c <pic_init+0x7c>
80029300:	e51b3008 	ldr	r3, [fp, #-8]
80029304:	e59f1034 	ldr	r1, [pc, #52]	@ 80029340 <pic_init+0x80>
80029308:	e7821103 	str	r1, [r2, r3, lsl #2]
8002930c:	e51b3008 	ldr	r3, [fp, #-8]
80029310:	e2833001 	add	r3, r3, #1
80029314:	e50b3008 	str	r3, [fp, #-8]
80029318:	e51b3008 	ldr	r3, [fp, #-8]
8002931c:	e353001f 	cmp	r3, #31
80029320:	dafffff5 	ble	800292fc <pic_init+0x3c>
80029324:	e1a00000 	nop			@ (mov r0, r0)
80029328:	e1a00000 	nop			@ (mov r0, r0)
8002932c:	e28bd000 	add	sp, fp, #0
80029330:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
80029334:	e12fff1e 	bx	lr
80029338:	800b0edc 	.word	0x800b0edc
8002933c:	800b0ee0 	.word	0x800b0ee0
80029340:	80029290 	.word	0x80029290

80029344 <pic_enable>:
80029344:	e92d4800 	push	{fp, lr}
80029348:	e28db004 	add	fp, sp, #4
8002934c:	e24dd008 	sub	sp, sp, #8
80029350:	e50b0008 	str	r0, [fp, #-8]
80029354:	e50b100c 	str	r1, [fp, #-12]
80029358:	e51b3008 	ldr	r3, [fp, #-8]
8002935c:	e3530000 	cmp	r3, #0
80029360:	ba000002 	blt	80029370 <pic_enable+0x2c>
80029364:	e51b3008 	ldr	r3, [fp, #-8]
80029368:	e353001f 	cmp	r3, #31
8002936c:	da000001 	ble	80029378 <pic_enable+0x34>
80029370:	e59f0038 	ldr	r0, [pc, #56]	@ 800293b0 <pic_enable+0x6c>
80029374:	ebffe1e4 	bl	80021b0c <panic>
80029378:	e59f1034 	ldr	r1, [pc, #52]	@ 800293b4 <pic_enable+0x70>
8002937c:	e51b3008 	ldr	r3, [fp, #-8]
80029380:	e51b200c 	ldr	r2, [fp, #-12]
80029384:	e7812103 	str	r2, [r1, r3, lsl #2]
80029388:	e3a02001 	mov	r2, #1
8002938c:	e51b3008 	ldr	r3, [fp, #-8]
80029390:	e1a02312 	lsl	r2, r2, r3
80029394:	e59f301c 	ldr	r3, [pc, #28]	@ 800293b8 <pic_enable+0x74>
80029398:	e5933000 	ldr	r3, [r3]
8002939c:	e2833010 	add	r3, r3, #16
800293a0:	e5832000 	str	r2, [r3]
800293a4:	e1a00000 	nop			@ (mov r0, r0)
800293a8:	e24bd004 	sub	sp, fp, #4
800293ac:	e8bd8800 	pop	{fp, pc}
800293b0:	8002a3b8 	.word	0x8002a3b8
800293b4:	800b0ee0 	.word	0x800b0ee0
800293b8:	800b0edc 	.word	0x800b0edc

800293bc <pic_disable>:
800293bc:	e92d4800 	push	{fp, lr}
800293c0:	e28db004 	add	fp, sp, #4
800293c4:	e24dd008 	sub	sp, sp, #8
800293c8:	e50b0008 	str	r0, [fp, #-8]
800293cc:	e51b3008 	ldr	r3, [fp, #-8]
800293d0:	e3530000 	cmp	r3, #0
800293d4:	ba000002 	blt	800293e4 <pic_disable+0x28>
800293d8:	e51b3008 	ldr	r3, [fp, #-8]
800293dc:	e353001f 	cmp	r3, #31
800293e0:	da000001 	ble	800293ec <pic_disable+0x30>
800293e4:	e59f0038 	ldr	r0, [pc, #56]	@ 80029424 <pic_disable+0x68>
800293e8:	ebffe1c7 	bl	80021b0c <panic>
800293ec:	e3a02001 	mov	r2, #1
800293f0:	e51b3008 	ldr	r3, [fp, #-8]
800293f4:	e1a02312 	lsl	r2, r2, r3
800293f8:	e59f3028 	ldr	r3, [pc, #40]	@ 80029428 <pic_disable+0x6c>
800293fc:	e5933000 	ldr	r3, [r3]
80029400:	e2833014 	add	r3, r3, #20
80029404:	e5832000 	str	r2, [r3]
80029408:	e59f201c 	ldr	r2, [pc, #28]	@ 8002942c <pic_disable+0x70>
8002940c:	e51b3008 	ldr	r3, [fp, #-8]
80029410:	e59f1018 	ldr	r1, [pc, #24]	@ 80029430 <pic_disable+0x74>
80029414:	e7821103 	str	r1, [r2, r3, lsl #2]
80029418:	e1a00000 	nop			@ (mov r0, r0)
8002941c:	e24bd004 	sub	sp, fp, #4
80029420:	e8bd8800 	pop	{fp, pc}
80029424:	8002a3b8 	.word	0x8002a3b8
80029428:	800b0edc 	.word	0x800b0edc
8002942c:	800b0ee0 	.word	0x800b0ee0
80029430:	80029290 	.word	0x80029290

80029434 <pic_dispatch>:
80029434:	e92d4800 	push	{fp, lr}
80029438:	e28db004 	add	fp, sp, #4
8002943c:	e24dd010 	sub	sp, sp, #16
80029440:	e50b0010 	str	r0, [fp, #-16]
80029444:	e59f3080 	ldr	r3, [pc, #128]	@ 800294cc <pic_dispatch+0x98>
80029448:	e5933000 	ldr	r3, [r3]
8002944c:	e5933000 	ldr	r3, [r3]
80029450:	e50b300c 	str	r3, [fp, #-12]
80029454:	e3a03000 	mov	r3, #0
80029458:	e50b3008 	str	r3, [fp, #-8]
8002945c:	ea000010 	b	800294a4 <pic_dispatch+0x70>
80029460:	e3a02001 	mov	r2, #1
80029464:	e51b3008 	ldr	r3, [fp, #-8]
80029468:	e1a03312 	lsl	r3, r2, r3
8002946c:	e1a02003 	mov	r2, r3
80029470:	e51b300c 	ldr	r3, [fp, #-12]
80029474:	e0033002 	and	r3, r3, r2
80029478:	e3530000 	cmp	r3, #0
8002947c:	0a000005 	beq	80029498 <pic_dispatch+0x64>
80029480:	e59f2048 	ldr	r2, [pc, #72]	@ 800294d0 <pic_dispatch+0x9c>
80029484:	e51b3008 	ldr	r3, [fp, #-8]
80029488:	e7923103 	ldr	r3, [r2, r3, lsl #2]
8002948c:	e51b1008 	ldr	r1, [fp, #-8]
80029490:	e51b0010 	ldr	r0, [fp, #-16]
80029494:	e12fff33 	blx	r3
80029498:	e51b3008 	ldr	r3, [fp, #-8]
8002949c:	e2833001 	add	r3, r3, #1
800294a0:	e50b3008 	str	r3, [fp, #-8]
800294a4:	e51b3008 	ldr	r3, [fp, #-8]
800294a8:	e353001f 	cmp	r3, #31
800294ac:	daffffeb 	ble	80029460 <pic_dispatch+0x2c>
800294b0:	e59f3014 	ldr	r3, [pc, #20]	@ 800294cc <pic_dispatch+0x98>
800294b4:	e5933000 	ldr	r3, [r3]
800294b8:	e5933000 	ldr	r3, [r3]
800294bc:	e50b300c 	str	r3, [fp, #-12]
800294c0:	e1a00000 	nop			@ (mov r0, r0)
800294c4:	e24bd004 	sub	sp, fp, #4
800294c8:	e8bd8800 	pop	{fp, pc}
800294cc:	800b0edc 	.word	0x800b0edc
800294d0:	800b0ee0 	.word	0x800b0ee0

800294d4 <ack_timer>:
800294d4:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
800294d8:	e28db000 	add	fp, sp, #0
800294dc:	e24dd00c 	sub	sp, sp, #12
800294e0:	e59f3020 	ldr	r3, [pc, #32]	@ 80029508 <ack_timer+0x34>
800294e4:	e50b3008 	str	r3, [fp, #-8]
800294e8:	e51b3008 	ldr	r3, [fp, #-8]
800294ec:	e283300c 	add	r3, r3, #12
800294f0:	e3a02001 	mov	r2, #1
800294f4:	e5832000 	str	r2, [r3]
800294f8:	e1a00000 	nop			@ (mov r0, r0)
800294fc:	e28bd000 	add	sp, fp, #0
80029500:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
80029504:	e12fff1e 	bx	lr
80029508:	901e2000 	.word	0x901e2000

8002950c <timer_init>:
8002950c:	e92d4800 	push	{fp, lr}
80029510:	e28db004 	add	fp, sp, #4
80029514:	e24dd010 	sub	sp, sp, #16
80029518:	e50b0010 	str	r0, [fp, #-16]
8002951c:	e59f3050 	ldr	r3, [pc, #80]	@ 80029574 <timer_init+0x68>
80029520:	e50b3008 	str	r3, [fp, #-8]
80029524:	e59f104c 	ldr	r1, [pc, #76]	@ 80029578 <timer_init+0x6c>
80029528:	e59f004c 	ldr	r0, [pc, #76]	@ 8002957c <timer_init+0x70>
8002952c:	ebfff486 	bl	8002674c <initlock>
80029530:	e51b1010 	ldr	r1, [fp, #-16]
80029534:	e59f0044 	ldr	r0, [pc, #68]	@ 80029580 <timer_init+0x74>
80029538:	eb000109 	bl	80029964 <__divsi3>
8002953c:	e1a03000 	mov	r3, r0
80029540:	e1a02003 	mov	r2, r3
80029544:	e51b3008 	ldr	r3, [fp, #-8]
80029548:	e5832000 	str	r2, [r3]
8002954c:	e51b3008 	ldr	r3, [fp, #-8]
80029550:	e2833008 	add	r3, r3, #8
80029554:	e3a020e2 	mov	r2, #226	@ 0xe2
80029558:	e5832000 	str	r2, [r3]
8002955c:	e59f1020 	ldr	r1, [pc, #32]	@ 80029584 <timer_init+0x78>
80029560:	e3a00004 	mov	r0, #4
80029564:	ebffff76 	bl	80029344 <pic_enable>
80029568:	e1a00000 	nop			@ (mov r0, r0)
8002956c:	e24bd004 	sub	sp, fp, #4
80029570:	e8bd8800 	pop	{fp, pc}
80029574:	901e2000 	.word	0x901e2000
80029578:	8002a3d4 	.word	0x8002a3d4
8002957c:	800b0f60 	.word	0x800b0f60
80029580:	000f4240 	.word	0x000f4240
80029584:	80029588 	.word	0x80029588

80029588 <isr_timer>:
80029588:	e92d4800 	push	{fp, lr}
8002958c:	e28db004 	add	fp, sp, #4
80029590:	e24dd008 	sub	sp, sp, #8
80029594:	e50b0008 	str	r0, [fp, #-8]
80029598:	e50b100c 	str	r1, [fp, #-12]
8002959c:	e59f0034 	ldr	r0, [pc, #52]	@ 800295d8 <isr_timer+0x50>
800295a0:	ebfff47b 	bl	80026794 <acquire>
800295a4:	e59f3030 	ldr	r3, [pc, #48]	@ 800295dc <isr_timer+0x54>
800295a8:	e5933000 	ldr	r3, [r3]
800295ac:	e2833001 	add	r3, r3, #1
800295b0:	e59f2024 	ldr	r2, [pc, #36]	@ 800295dc <isr_timer+0x54>
800295b4:	e5823000 	str	r3, [r2]
800295b8:	e59f001c 	ldr	r0, [pc, #28]	@ 800295dc <isr_timer+0x54>
800295bc:	ebfff362 	bl	8002634c <wakeup>
800295c0:	e59f0010 	ldr	r0, [pc, #16]	@ 800295d8 <isr_timer+0x50>
800295c4:	ebfff47d 	bl	800267c0 <release>
800295c8:	ebffffc1 	bl	800294d4 <ack_timer>
800295cc:	e1a00000 	nop			@ (mov r0, r0)
800295d0:	e24bd004 	sub	sp, fp, #4
800295d4:	e8bd8800 	pop	{fp, pc}
800295d8:	800b0f60 	.word	0x800b0f60
800295dc:	800b0f94 	.word	0x800b0f94

800295e0 <micro_delay>:
800295e0:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
800295e4:	e28db000 	add	fp, sp, #0
800295e8:	e24dd014 	sub	sp, sp, #20
800295ec:	e50b0010 	str	r0, [fp, #-16]
800295f0:	e59f3054 	ldr	r3, [pc, #84]	@ 8002964c <micro_delay+0x6c>
800295f4:	e50b3008 	str	r3, [fp, #-8]
800295f8:	e51b3008 	ldr	r3, [fp, #-8]
800295fc:	e2833008 	add	r3, r3, #8
80029600:	e3a02082 	mov	r2, #130	@ 0x82
80029604:	e5832000 	str	r2, [r3]
80029608:	e51b2010 	ldr	r2, [fp, #-16]
8002960c:	e51b3008 	ldr	r3, [fp, #-8]
80029610:	e5832000 	str	r2, [r3]
80029614:	e1a00000 	nop			@ (mov r0, r0)
80029618:	e51b3008 	ldr	r3, [fp, #-8]
8002961c:	e2833004 	add	r3, r3, #4
80029620:	e5933000 	ldr	r3, [r3]
80029624:	e3530000 	cmp	r3, #0
80029628:	cafffffa 	bgt	80029618 <micro_delay+0x38>
8002962c:	e51b3008 	ldr	r3, [fp, #-8]
80029630:	e2833008 	add	r3, r3, #8
80029634:	e3a02000 	mov	r2, #0
80029638:	e5832000 	str	r2, [r3]
8002963c:	e1a00000 	nop			@ (mov r0, r0)
80029640:	e28bd000 	add	sp, fp, #0
80029644:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
80029648:	e12fff1e 	bx	lr
8002964c:	901e2020 	.word	0x901e2020

80029650 <uart_init>:
80029650:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
80029654:	e28db000 	add	fp, sp, #0
80029658:	e24dd014 	sub	sp, sp, #20
8002965c:	e50b0010 	str	r0, [fp, #-16]
80029660:	e59f20a4 	ldr	r2, [pc, #164]	@ 8002970c <uart_init+0xbc>
80029664:	e51b3010 	ldr	r3, [fp, #-16]
80029668:	e5823000 	str	r3, [r2]
8002966c:	e59f3098 	ldr	r3, [pc, #152]	@ 8002970c <uart_init+0xbc>
80029670:	e5933000 	ldr	r3, [r3]
80029674:	e2833024 	add	r3, r3, #36	@ 0x24
80029678:	e3a0204e 	mov	r2, #78	@ 0x4e
8002967c:	e5832000 	str	r2, [r3]
80029680:	e3a03c96 	mov	r3, #38400	@ 0x9600
80029684:	e50b3008 	str	r3, [fp, #-8]
80029688:	e51b3008 	ldr	r3, [fp, #-8]
8002968c:	e2833e96 	add	r3, r3, #2400	@ 0x960
80029690:	e1a02103 	lsl	r2, r3, #2
80029694:	e59f3070 	ldr	r3, [pc, #112]	@ 8002970c <uart_init+0xbc>
80029698:	e5933000 	ldr	r3, [r3]
8002969c:	e2833028 	add	r3, r3, #40	@ 0x28
800296a0:	e59f1068 	ldr	r1, [pc, #104]	@ 80029710 <uart_init+0xc0>
800296a4:	e0821291 	umull	r1, r2, r1, r2
800296a8:	e1a025a2 	lsr	r2, r2, #11
800296ac:	e5832000 	str	r2, [r3]
800296b0:	e59f3054 	ldr	r3, [pc, #84]	@ 8002970c <uart_init+0xbc>
800296b4:	e5933000 	ldr	r3, [r3]
800296b8:	e2833030 	add	r3, r3, #48	@ 0x30
800296bc:	e5933000 	ldr	r3, [r3]
800296c0:	e59f2044 	ldr	r2, [pc, #68]	@ 8002970c <uart_init+0xbc>
800296c4:	e5922000 	ldr	r2, [r2]
800296c8:	e2822030 	add	r2, r2, #48	@ 0x30
800296cc:	e3833c03 	orr	r3, r3, #768	@ 0x300
800296d0:	e3833001 	orr	r3, r3, #1
800296d4:	e5823000 	str	r3, [r2]
800296d8:	e59f302c 	ldr	r3, [pc, #44]	@ 8002970c <uart_init+0xbc>
800296dc:	e5933000 	ldr	r3, [r3]
800296e0:	e283302c 	add	r3, r3, #44	@ 0x2c
800296e4:	e5932000 	ldr	r2, [r3]
800296e8:	e59f301c 	ldr	r3, [pc, #28]	@ 8002970c <uart_init+0xbc>
800296ec:	e5933000 	ldr	r3, [r3]
800296f0:	e283302c 	add	r3, r3, #44	@ 0x2c
800296f4:	e3822010 	orr	r2, r2, #16
800296f8:	e5832000 	str	r2, [r3]
800296fc:	e1a00000 	nop			@ (mov r0, r0)
80029700:	e28bd000 	add	sp, fp, #0
80029704:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
80029708:	e12fff1e 	bx	lr
8002970c:	800b0f98 	.word	0x800b0f98
80029710:	1b4e81b5 	.word	0x1b4e81b5

80029714 <uart_enable_rx>:
80029714:	e92d4800 	push	{fp, lr}
80029718:	e28db004 	add	fp, sp, #4
8002971c:	e59f3020 	ldr	r3, [pc, #32]	@ 80029744 <uart_enable_rx+0x30>
80029720:	e5933000 	ldr	r3, [r3]
80029724:	e2833038 	add	r3, r3, #56	@ 0x38
80029728:	e3a02010 	mov	r2, #16
8002972c:	e5832000 	str	r2, [r3]
80029730:	e59f1010 	ldr	r1, [pc, #16]	@ 80029748 <uart_enable_rx+0x34>
80029734:	e3a0000c 	mov	r0, #12
80029738:	ebffff01 	bl	80029344 <pic_enable>
8002973c:	e1a00000 	nop			@ (mov r0, r0)
80029740:	e8bd8800 	pop	{fp, pc}
80029744:	800b0f98 	.word	0x800b0f98
80029748:	800297f0 	.word	0x800297f0

8002974c <uartputc>:
8002974c:	e92d4800 	push	{fp, lr}
80029750:	e28db004 	add	fp, sp, #4
80029754:	e24dd008 	sub	sp, sp, #8
80029758:	e50b0008 	str	r0, [fp, #-8]
8002975c:	ea000001 	b	80029768 <uartputc+0x1c>
80029760:	e3a0000a 	mov	r0, #10
80029764:	ebffff9d 	bl	800295e0 <micro_delay>
80029768:	e59f3030 	ldr	r3, [pc, #48]	@ 800297a0 <uartputc+0x54>
8002976c:	e5933000 	ldr	r3, [r3]
80029770:	e2833018 	add	r3, r3, #24
80029774:	e5933000 	ldr	r3, [r3]
80029778:	e2033020 	and	r3, r3, #32
8002977c:	e3530000 	cmp	r3, #0
80029780:	1afffff6 	bne	80029760 <uartputc+0x14>
80029784:	e59f3014 	ldr	r3, [pc, #20]	@ 800297a0 <uartputc+0x54>
80029788:	e5933000 	ldr	r3, [r3]
8002978c:	e51b2008 	ldr	r2, [fp, #-8]
80029790:	e5832000 	str	r2, [r3]
80029794:	e1a00000 	nop			@ (mov r0, r0)
80029798:	e24bd004 	sub	sp, fp, #4
8002979c:	e8bd8800 	pop	{fp, pc}
800297a0:	800b0f98 	.word	0x800b0f98

800297a4 <uartgetc>:
800297a4:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
800297a8:	e28db000 	add	fp, sp, #0
800297ac:	e59f3038 	ldr	r3, [pc, #56]	@ 800297ec <uartgetc+0x48>
800297b0:	e5933000 	ldr	r3, [r3]
800297b4:	e2833018 	add	r3, r3, #24
800297b8:	e5933000 	ldr	r3, [r3]
800297bc:	e2033010 	and	r3, r3, #16
800297c0:	e3530000 	cmp	r3, #0
800297c4:	0a000001 	beq	800297d0 <uartgetc+0x2c>
800297c8:	e3e03000 	mvn	r3, #0
800297cc:	ea000002 	b	800297dc <uartgetc+0x38>
800297d0:	e59f3014 	ldr	r3, [pc, #20]	@ 800297ec <uartgetc+0x48>
800297d4:	e5933000 	ldr	r3, [r3]
800297d8:	e5933000 	ldr	r3, [r3]
800297dc:	e1a00003 	mov	r0, r3
800297e0:	e28bd000 	add	sp, fp, #0
800297e4:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
800297e8:	e12fff1e 	bx	lr
800297ec:	800b0f98 	.word	0x800b0f98

800297f0 <isr_uart>:
800297f0:	e92d4800 	push	{fp, lr}
800297f4:	e28db004 	add	fp, sp, #4
800297f8:	e24dd008 	sub	sp, sp, #8
800297fc:	e50b0008 	str	r0, [fp, #-8]
80029800:	e50b100c 	str	r1, [fp, #-12]
80029804:	e59f303c 	ldr	r3, [pc, #60]	@ 80029848 <isr_uart+0x58>
80029808:	e5933000 	ldr	r3, [r3]
8002980c:	e2833040 	add	r3, r3, #64	@ 0x40
80029810:	e5933000 	ldr	r3, [r3]
80029814:	e2033010 	and	r3, r3, #16
80029818:	e3530000 	cmp	r3, #0
8002981c:	0a000001 	beq	80029828 <isr_uart+0x38>
80029820:	e59f0024 	ldr	r0, [pc, #36]	@ 8002984c <isr_uart+0x5c>
80029824:	ebffe134 	bl	80021cfc <consoleintr>
80029828:	e59f3018 	ldr	r3, [pc, #24]	@ 80029848 <isr_uart+0x58>
8002982c:	e5933000 	ldr	r3, [r3]
80029830:	e2833044 	add	r3, r3, #68	@ 0x44
80029834:	e3a02030 	mov	r2, #48	@ 0x30
80029838:	e5832000 	str	r2, [r3]
8002983c:	e1a00000 	nop			@ (mov r0, r0)
80029840:	e24bd004 	sub	sp, fp, #4
80029844:	e8bd8800 	pop	{fp, pc}
80029848:	800b0f98 	.word	0x800b0f98
8002984c:	800297a4 	.word	0x800297a4

80029850 <__udivsi3>:
80029850:	e2512001 	subs	r2, r1, #1
80029854:	012fff1e 	bxeq	lr
80029858:	3a000036 	bcc	80029938 <__udivsi3+0xe8>
8002985c:	e1500001 	cmp	r0, r1
80029860:	9a000022 	bls	800298f0 <__udivsi3+0xa0>
80029864:	e1110002 	tst	r1, r2
80029868:	0a000023 	beq	800298fc <__udivsi3+0xac>
8002986c:	e311020e 	tst	r1, #-536870912	@ 0xe0000000
80029870:	01a01181 	lsleq	r1, r1, #3
80029874:	03a03008 	moveq	r3, #8
80029878:	13a03001 	movne	r3, #1
8002987c:	e3510201 	cmp	r1, #268435456	@ 0x10000000
80029880:	31510000 	cmpcc	r1, r0
80029884:	31a01201 	lslcc	r1, r1, #4
80029888:	31a03203 	lslcc	r3, r3, #4
8002988c:	3afffffa 	bcc	8002987c <__udivsi3+0x2c>
80029890:	e3510102 	cmp	r1, #-2147483648	@ 0x80000000
80029894:	31510000 	cmpcc	r1, r0
80029898:	31a01081 	lslcc	r1, r1, #1
8002989c:	31a03083 	lslcc	r3, r3, #1
800298a0:	3afffffa 	bcc	80029890 <__udivsi3+0x40>
800298a4:	e3a02000 	mov	r2, #0
800298a8:	e1500001 	cmp	r0, r1
800298ac:	20400001 	subcs	r0, r0, r1
800298b0:	21822003 	orrcs	r2, r2, r3
800298b4:	e15000a1 	cmp	r0, r1, lsr #1
800298b8:	204000a1 	subcs	r0, r0, r1, lsr #1
800298bc:	218220a3 	orrcs	r2, r2, r3, lsr #1
800298c0:	e1500121 	cmp	r0, r1, lsr #2
800298c4:	20400121 	subcs	r0, r0, r1, lsr #2
800298c8:	21822123 	orrcs	r2, r2, r3, lsr #2
800298cc:	e15001a1 	cmp	r0, r1, lsr #3
800298d0:	204001a1 	subcs	r0, r0, r1, lsr #3
800298d4:	218221a3 	orrcs	r2, r2, r3, lsr #3
800298d8:	e3500000 	cmp	r0, #0
800298dc:	11b03223 	lsrsne	r3, r3, #4
800298e0:	11a01221 	lsrne	r1, r1, #4
800298e4:	1affffef 	bne	800298a8 <__udivsi3+0x58>
800298e8:	e1a00002 	mov	r0, r2
800298ec:	e12fff1e 	bx	lr
800298f0:	03a00001 	moveq	r0, #1
800298f4:	13a00000 	movne	r0, #0
800298f8:	e12fff1e 	bx	lr
800298fc:	e3510801 	cmp	r1, #65536	@ 0x10000
80029900:	21a01821 	lsrcs	r1, r1, #16
80029904:	23a02010 	movcs	r2, #16
80029908:	33a02000 	movcc	r2, #0
8002990c:	e3510c01 	cmp	r1, #256	@ 0x100
80029910:	21a01421 	lsrcs	r1, r1, #8
80029914:	22822008 	addcs	r2, r2, #8
80029918:	e3510010 	cmp	r1, #16
8002991c:	21a01221 	lsrcs	r1, r1, #4
80029920:	22822004 	addcs	r2, r2, #4
80029924:	e3510004 	cmp	r1, #4
80029928:	82822003 	addhi	r2, r2, #3
8002992c:	908220a1 	addls	r2, r2, r1, lsr #1
80029930:	e1a00230 	lsr	r0, r0, r2
80029934:	e12fff1e 	bx	lr
80029938:	e3500000 	cmp	r0, #0
8002993c:	13e00000 	mvnne	r0, #0
80029940:	ea000059 	b	80029aac <__aeabi_idiv0>

80029944 <__aeabi_uidivmod>:
80029944:	e3510000 	cmp	r1, #0
80029948:	0afffffa 	beq	80029938 <__udivsi3+0xe8>
8002994c:	e92d4003 	push	{r0, r1, lr}
80029950:	ebffffbe 	bl	80029850 <__udivsi3>
80029954:	e8bd4006 	pop	{r1, r2, lr}
80029958:	e0030092 	mul	r3, r2, r0
8002995c:	e0411003 	sub	r1, r1, r3
80029960:	e12fff1e 	bx	lr

80029964 <__divsi3>:
80029964:	e3510000 	cmp	r1, #0
80029968:	0a000043 	beq	80029a7c <.divsi3_skip_div0_test+0x110>

8002996c <.divsi3_skip_div0_test>:
8002996c:	e020c001 	eor	ip, r0, r1
80029970:	42611000 	rsbmi	r1, r1, #0
80029974:	e2512001 	subs	r2, r1, #1
80029978:	0a000027 	beq	80029a1c <.divsi3_skip_div0_test+0xb0>
8002997c:	e1b03000 	movs	r3, r0
80029980:	42603000 	rsbmi	r3, r0, #0
80029984:	e1530001 	cmp	r3, r1
80029988:	9a000026 	bls	80029a28 <.divsi3_skip_div0_test+0xbc>
8002998c:	e1110002 	tst	r1, r2
80029990:	0a000028 	beq	80029a38 <.divsi3_skip_div0_test+0xcc>
80029994:	e311020e 	tst	r1, #-536870912	@ 0xe0000000
80029998:	01a01181 	lsleq	r1, r1, #3
8002999c:	03a02008 	moveq	r2, #8
800299a0:	13a02001 	movne	r2, #1
800299a4:	e3510201 	cmp	r1, #268435456	@ 0x10000000
800299a8:	31510003 	cmpcc	r1, r3
800299ac:	31a01201 	lslcc	r1, r1, #4
800299b0:	31a02202 	lslcc	r2, r2, #4
800299b4:	3afffffa 	bcc	800299a4 <.divsi3_skip_div0_test+0x38>
800299b8:	e3510102 	cmp	r1, #-2147483648	@ 0x80000000
800299bc:	31510003 	cmpcc	r1, r3
800299c0:	31a01081 	lslcc	r1, r1, #1
800299c4:	31a02082 	lslcc	r2, r2, #1
800299c8:	3afffffa 	bcc	800299b8 <.divsi3_skip_div0_test+0x4c>
800299cc:	e3a00000 	mov	r0, #0
800299d0:	e1530001 	cmp	r3, r1
800299d4:	20433001 	subcs	r3, r3, r1
800299d8:	21800002 	orrcs	r0, r0, r2
800299dc:	e15300a1 	cmp	r3, r1, lsr #1
800299e0:	204330a1 	subcs	r3, r3, r1, lsr #1
800299e4:	218000a2 	orrcs	r0, r0, r2, lsr #1
800299e8:	e1530121 	cmp	r3, r1, lsr #2
800299ec:	20433121 	subcs	r3, r3, r1, lsr #2
800299f0:	21800122 	orrcs	r0, r0, r2, lsr #2
800299f4:	e15301a1 	cmp	r3, r1, lsr #3
800299f8:	204331a1 	subcs	r3, r3, r1, lsr #3
800299fc:	218001a2 	orrcs	r0, r0, r2, lsr #3
80029a00:	e3530000 	cmp	r3, #0
80029a04:	11b02222 	lsrsne	r2, r2, #4
80029a08:	11a01221 	lsrne	r1, r1, #4
80029a0c:	1affffef 	bne	800299d0 <.divsi3_skip_div0_test+0x64>
80029a10:	e35c0000 	cmp	ip, #0
80029a14:	42600000 	rsbmi	r0, r0, #0
80029a18:	e12fff1e 	bx	lr
80029a1c:	e13c0000 	teq	ip, r0
80029a20:	42600000 	rsbmi	r0, r0, #0
80029a24:	e12fff1e 	bx	lr
80029a28:	33a00000 	movcc	r0, #0
80029a2c:	01a00fcc 	asreq	r0, ip, #31
80029a30:	03800001 	orreq	r0, r0, #1
80029a34:	e12fff1e 	bx	lr
80029a38:	e3510801 	cmp	r1, #65536	@ 0x10000
80029a3c:	21a01821 	lsrcs	r1, r1, #16
80029a40:	23a02010 	movcs	r2, #16
80029a44:	33a02000 	movcc	r2, #0
80029a48:	e3510c01 	cmp	r1, #256	@ 0x100
80029a4c:	21a01421 	lsrcs	r1, r1, #8
80029a50:	22822008 	addcs	r2, r2, #8
80029a54:	e3510010 	cmp	r1, #16
80029a58:	21a01221 	lsrcs	r1, r1, #4
80029a5c:	22822004 	addcs	r2, r2, #4
80029a60:	e3510004 	cmp	r1, #4
80029a64:	82822003 	addhi	r2, r2, #3
80029a68:	908220a1 	addls	r2, r2, r1, lsr #1
80029a6c:	e35c0000 	cmp	ip, #0
80029a70:	e1a00233 	lsr	r0, r3, r2
80029a74:	42600000 	rsbmi	r0, r0, #0
80029a78:	e12fff1e 	bx	lr
80029a7c:	e3500000 	cmp	r0, #0
80029a80:	c3e00102 	mvngt	r0, #-2147483648	@ 0x80000000
80029a84:	b3a00102 	movlt	r0, #-2147483648	@ 0x80000000
80029a88:	ea000007 	b	80029aac <__aeabi_idiv0>

80029a8c <__aeabi_idivmod>:
80029a8c:	e3510000 	cmp	r1, #0
80029a90:	0afffff9 	beq	80029a7c <.divsi3_skip_div0_test+0x110>
80029a94:	e92d4003 	push	{r0, r1, lr}
80029a98:	ebffffb3 	bl	8002996c <.divsi3_skip_div0_test>
80029a9c:	e8bd4006 	pop	{r1, r2, lr}
80029aa0:	e0030092 	mul	r3, r2, r0
80029aa4:	e0411003 	sub	r1, r1, r3
80029aa8:	e12fff1e 	bx	lr

80029aac <__aeabi_idiv0>:
80029aac:	e12fff1e 	bx	lr
