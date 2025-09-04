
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
   10408:	800ab0e8 	.word	0x800ab0e8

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
   104f4:	800246e0 	.word	0x800246e0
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
8002067c:	800ae824 	.word	0x800ae824

80020680 <popcli>:
80020680:	e92d4800 	push	{fp, lr}
80020684:	e28db004 	add	fp, sp, #4
80020688:	ebffffd8 	bl	800205f0 <int_enabled>
8002068c:	e1a03000 	mov	r3, r0
80020690:	e3530000 	cmp	r3, #0
80020694:	0a000001 	beq	800206a0 <popcli+0x20>
80020698:	e59f007c 	ldr	r0, [pc, #124]	@ 8002071c <popcli+0x9c>
8002069c:	eb000508 	bl	80021ac4 <panic>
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
800206e4:	eb0004f6 	bl	80021ac4 <panic>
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
8002071c:	80029cd8 	.word	0x80029cd8
80020720:	800ae824 	.word	0x800ae824
80020724:	80029cf0 	.word	0x80029cf0
80020728:	80029d04 	.word	0x80029d04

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
8002089c:	80029d18 	.word	0x80029d18
800208a0:	80029d1c 	.word	0x80029d1c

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
800208e4:	eb0017e6 	bl	80026884 <initlock>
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
8002099c:	80029d28 	.word	0x80029d28
800209a0:	800ab0e8 	.word	0x800ab0e8
800209a4:	800ac60c 	.word	0x800ac60c
800209a8:	800ab11c 	.word	0x800ab11c

800209ac <bget>:
800209ac:	e92d4800 	push	{fp, lr}
800209b0:	e28db004 	add	fp, sp, #4
800209b4:	e24dd010 	sub	sp, sp, #16
800209b8:	e50b0010 	str	r0, [fp, #-16]
800209bc:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
800209c0:	e59f0140 	ldr	r0, [pc, #320]	@ 80020b08 <bget+0x15c>
800209c4:	eb0017c0 	bl	800268cc <acquire>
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
80020a30:	eb0017b0 	bl	800268f8 <release>
80020a34:	e51b3008 	ldr	r3, [fp, #-8]
80020a38:	ea00002f 	b	80020afc <bget+0x150>
80020a3c:	e59f10c4 	ldr	r1, [pc, #196]	@ 80020b08 <bget+0x15c>
80020a40:	e51b0008 	ldr	r0, [fp, #-8]
80020a44:	eb0015cd 	bl	80026180 <sleep>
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
80020acc:	eb001789 	bl	800268f8 <release>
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
80020af8:	eb0003f1 	bl	80021ac4 <panic>
80020afc:	e1a00003 	mov	r0, r3
80020b00:	e24bd004 	sub	sp, fp, #4
80020b04:	e8bd8800 	pop	{fp, pc}
80020b08:	800ab0e8 	.word	0x800ab0e8
80020b0c:	800ac60c 	.word	0x800ac60c
80020b10:	80029d30 	.word	0x80029d30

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
80020b50:	eb000f30 	bl	80024818 <iderw>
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
80020b8c:	eb0003cc 	bl	80021ac4 <panic>
80020b90:	e51b3008 	ldr	r3, [fp, #-8]
80020b94:	e5933000 	ldr	r3, [r3]
80020b98:	e3832004 	orr	r2, r3, #4
80020b9c:	e51b3008 	ldr	r3, [fp, #-8]
80020ba0:	e5832000 	str	r2, [r3]
80020ba4:	e51b0008 	ldr	r0, [fp, #-8]
80020ba8:	eb000f1a 	bl	80024818 <iderw>
80020bac:	e1a00000 	nop			@ (mov r0, r0)
80020bb0:	e24bd004 	sub	sp, fp, #4
80020bb4:	e8bd8800 	pop	{fp, pc}
80020bb8:	80029d44 	.word	0x80029d44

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
80020be4:	eb0003b6 	bl	80021ac4 <panic>
80020be8:	e59f00a4 	ldr	r0, [pc, #164]	@ 80020c94 <brelse+0xd8>
80020bec:	eb001736 	bl	800268cc <acquire>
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
80020c78:	eb0015c0 	bl	80026380 <wakeup>
80020c7c:	e59f0010 	ldr	r0, [pc, #16]	@ 80020c94 <brelse+0xd8>
80020c80:	eb00171c 	bl	800268f8 <release>
80020c84:	e1a00000 	nop			@ (mov r0, r0)
80020c88:	e24bd004 	sub	sp, fp, #4
80020c8c:	e8bd8800 	pop	{fp, pc}
80020c90:	80029d4c 	.word	0x80029d4c
80020c94:	800ab0e8 	.word	0x800ab0e8
80020c98:	800ac60c 	.word	0x800ac60c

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
80020cf4:	800ac824 	.word	0x800ac824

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
80020d34:	800ac824 	.word	0x800ac824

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
80020d74:	800ac824 	.word	0x800ac824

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
80020dc8:	eb0016ad 	bl	80026884 <initlock>
80020dcc:	e1a00000 	nop			@ (mov r0, r0)
80020dd0:	e8bd8800 	pop	{fp, pc}
80020dd4:	80029d54 	.word	0x80029d54
80020dd8:	800ac824 	.word	0x800ac824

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
80020f78:	800ac824 	.word	0x800ac824
80020f7c:	800ac864 	.word	0x800ac864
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
80020ff0:	eb0002b3 	bl	80021ac4 <panic>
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
80021118:	800ac824 	.word	0x800ac824
8002111c:	80029d5c 	.word	0x80029d5c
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
800211ac:	eb000244 	bl	80021ac4 <panic>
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
80021268:	800ac824 	.word	0x800ac824
8002126c:	80029d6c 	.word	0x80029d6c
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
800212cc:	eb0001fc 	bl	80021ac4 <panic>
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
8002135c:	800ac824 	.word	0x800ac824
80021360:	80029d7c 	.word	0x80029d7c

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
8002141c:	800ac824 	.word	0x800ac824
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
80021450:	eb00019b 	bl	80021ac4 <panic>
80021454:	e59f0028 	ldr	r0, [pc, #40]	@ 80021484 <kmalloc+0x60>
80021458:	eb00151b 	bl	800268cc <acquire>
8002145c:	e51b0010 	ldr	r0, [fp, #-16]
80021460:	ebffffbf 	bl	80021364 <_kmalloc>
80021464:	e50b0008 	str	r0, [fp, #-8]
80021468:	e59f0014 	ldr	r0, [pc, #20]	@ 80021484 <kmalloc+0x60>
8002146c:	eb001521 	bl	800268f8 <release>
80021470:	e51b3008 	ldr	r3, [fp, #-8]
80021474:	e1a00003 	mov	r0, r3
80021478:	e24bd004 	sub	sp, fp, #4
8002147c:	e8bd8800 	pop	{fp, pc}
80021480:	80029d94 	.word	0x80029d94
80021484:	800ac824 	.word	0x800ac824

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
800214e8:	eb000175 	bl	80021ac4 <panic>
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
8002157c:	80029db4 	.word	0x80029db4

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
800215d4:	eb00013a 	bl	80021ac4 <panic>
800215d8:	e59f0024 	ldr	r0, [pc, #36]	@ 80021604 <kfree+0x84>
800215dc:	eb0014ba 	bl	800268cc <acquire>
800215e0:	e51b100c 	ldr	r1, [fp, #-12]
800215e4:	e51b0008 	ldr	r0, [fp, #-8]
800215e8:	ebffffa6 	bl	80021488 <_kfree>
800215ec:	e59f0010 	ldr	r0, [pc, #16]	@ 80021604 <kfree+0x84>
800215f0:	eb0014c0 	bl	800268f8 <release>
800215f4:	e1a00000 	nop			@ (mov r0, r0)
800215f8:	e24bd004 	sub	sp, fp, #4
800215fc:	e8bd8800 	pop	{fp, pc}
80021600:	80029dc8 	.word	0x80029dc8
80021604:	800ac824 	.word	0x800ac824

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
8002174c:	eb0000dc 	bl	80021ac4 <panic>
80021750:	e51b3008 	ldr	r3, [fp, #-8]
80021754:	e1a00003 	mov	r0, r3
80021758:	e24bd004 	sub	sp, fp, #4
8002175c:	e8bd8800 	pop	{fp, pc}
80021760:	80029df8 	.word	0x80029df8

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
800217d4:	eb0020e4 	bl	80029b6c <__aeabi_uidivmod>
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
8002180c:	eb002099 	bl	80029a78 <__udivsi3>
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
80021868:	eb0000ae 	bl	80021b28 <consputc>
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
800218a8:	e59f3204 	ldr	r3, [pc, #516]	@ 80021ab4 <cprintf+0x21c>
800218ac:	e5933034 	ldr	r3, [r3, #52]	@ 0x34
800218b0:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
800218b4:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
800218b8:	e3530000 	cmp	r3, #0
800218bc:	0a000001 	beq	800218c8 <cprintf+0x30>
800218c0:	e59f01ec 	ldr	r0, [pc, #492]	@ 80021ab4 <cprintf+0x21c>
800218c4:	eb001400 	bl	800268cc <acquire>
800218c8:	e59b3004 	ldr	r3, [fp, #4]
800218cc:	e3530000 	cmp	r3, #0
800218d0:	1a000001 	bne	800218dc <cprintf+0x44>
800218d4:	e59f01dc 	ldr	r0, [pc, #476]	@ 80021ab8 <cprintf+0x220>
800218d8:	eb000079 	bl	80021ac4 <panic>
800218dc:	e28b3008 	add	r3, fp, #8
800218e0:	e50b300c 	str	r3, [fp, #-12]
800218e4:	e3a03000 	mov	r3, #0
800218e8:	e50b3008 	str	r3, [fp, #-8]
800218ec:	ea00005c 	b	80021a64 <cprintf+0x1cc>
800218f0:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
800218f4:	e3530025 	cmp	r3, #37	@ 0x25
800218f8:	0a000003 	beq	8002190c <cprintf+0x74>
800218fc:	e3a01000 	mov	r1, #0
80021900:	e51b0018 	ldr	r0, [fp, #-24]	@ 0xffffffe8
80021904:	eb000087 	bl	80021b28 <consputc>
80021908:	ea000052 	b	80021a58 <cprintf+0x1c0>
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
80021934:	0a000053 	beq	80021a88 <cprintf+0x1f0>
80021938:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
8002193c:	e3530025 	cmp	r3, #37	@ 0x25
80021940:	0a000039 	beq	80021a2c <cprintf+0x194>
80021944:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80021948:	e3530025 	cmp	r3, #37	@ 0x25
8002194c:	ba00003a 	blt	80021a3c <cprintf+0x1a4>
80021950:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80021954:	e3530078 	cmp	r3, #120	@ 0x78
80021958:	ca000037 	bgt	80021a3c <cprintf+0x1a4>
8002195c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80021960:	e3530064 	cmp	r3, #100	@ 0x64
80021964:	ba000034 	blt	80021a3c <cprintf+0x1a4>
80021968:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
8002196c:	e2432064 	sub	r2, r3, #100	@ 0x64
80021970:	e59f3144 	ldr	r3, [pc, #324]	@ 80021abc <cprintf+0x224>
80021974:	e3520014 	cmp	r2, #20
80021978:	8a00002f 	bhi	80021a3c <cprintf+0x1a4>
8002197c:	e793f102 	ldr	pc, [r3, r2, lsl #2]
80021980:	e1a00000 	nop			@ (mov r0, r0)
80021984:	e51b300c 	ldr	r3, [fp, #-12]
80021988:	e2832004 	add	r2, r3, #4
8002198c:	e50b200c 	str	r2, [fp, #-12]
80021990:	e5933000 	ldr	r3, [r3]
80021994:	e3a02001 	mov	r2, #1
80021998:	e3a0100a 	mov	r1, #10
8002199c:	e1a00003 	mov	r0, r3
800219a0:	ebffff6f 	bl	80021764 <printint>
800219a4:	ea00002b 	b	80021a58 <cprintf+0x1c0>
800219a8:	e51b300c 	ldr	r3, [fp, #-12]
800219ac:	e2832004 	add	r2, r3, #4
800219b0:	e50b200c 	str	r2, [fp, #-12]
800219b4:	e5933000 	ldr	r3, [r3]
800219b8:	e3a02000 	mov	r2, #0
800219bc:	e3a01010 	mov	r1, #16
800219c0:	e1a00003 	mov	r0, r3
800219c4:	ebffff66 	bl	80021764 <printint>
800219c8:	ea000022 	b	80021a58 <cprintf+0x1c0>
800219cc:	e51b300c 	ldr	r3, [fp, #-12]
800219d0:	e2832004 	add	r2, r3, #4
800219d4:	e50b200c 	str	r2, [fp, #-12]
800219d8:	e5933000 	ldr	r3, [r3]
800219dc:	e50b3010 	str	r3, [fp, #-16]
800219e0:	e51b3010 	ldr	r3, [fp, #-16]
800219e4:	e3530000 	cmp	r3, #0
800219e8:	1a00000a 	bne	80021a18 <cprintf+0x180>
800219ec:	e59f30cc 	ldr	r3, [pc, #204]	@ 80021ac0 <cprintf+0x228>
800219f0:	e50b3010 	str	r3, [fp, #-16]
800219f4:	ea000007 	b	80021a18 <cprintf+0x180>
800219f8:	e51b3010 	ldr	r3, [fp, #-16]
800219fc:	e5d33000 	ldrb	r3, [r3]
80021a00:	e3a01000 	mov	r1, #0
80021a04:	e1a00003 	mov	r0, r3
80021a08:	eb000046 	bl	80021b28 <consputc>
80021a0c:	e51b3010 	ldr	r3, [fp, #-16]
80021a10:	e2833001 	add	r3, r3, #1
80021a14:	e50b3010 	str	r3, [fp, #-16]
80021a18:	e51b3010 	ldr	r3, [fp, #-16]
80021a1c:	e5d33000 	ldrb	r3, [r3]
80021a20:	e3530000 	cmp	r3, #0
80021a24:	1afffff3 	bne	800219f8 <cprintf+0x160>
80021a28:	ea00000a 	b	80021a58 <cprintf+0x1c0>
80021a2c:	e3a01000 	mov	r1, #0
80021a30:	e3a00025 	mov	r0, #37	@ 0x25
80021a34:	eb00003b 	bl	80021b28 <consputc>
80021a38:	ea000006 	b	80021a58 <cprintf+0x1c0>
80021a3c:	e3a01000 	mov	r1, #0
80021a40:	e3a00025 	mov	r0, #37	@ 0x25
80021a44:	eb000037 	bl	80021b28 <consputc>
80021a48:	e3a01000 	mov	r1, #0
80021a4c:	e51b0018 	ldr	r0, [fp, #-24]	@ 0xffffffe8
80021a50:	eb000034 	bl	80021b28 <consputc>
80021a54:	e1a00000 	nop			@ (mov r0, r0)
80021a58:	e51b3008 	ldr	r3, [fp, #-8]
80021a5c:	e2833001 	add	r3, r3, #1
80021a60:	e50b3008 	str	r3, [fp, #-8]
80021a64:	e59b2004 	ldr	r2, [fp, #4]
80021a68:	e51b3008 	ldr	r3, [fp, #-8]
80021a6c:	e0823003 	add	r3, r2, r3
80021a70:	e5d33000 	ldrb	r3, [r3]
80021a74:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
80021a78:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80021a7c:	e3530000 	cmp	r3, #0
80021a80:	1affff9a 	bne	800218f0 <cprintf+0x58>
80021a84:	ea000000 	b	80021a8c <cprintf+0x1f4>
80021a88:	e1a00000 	nop			@ (mov r0, r0)
80021a8c:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
80021a90:	e3530000 	cmp	r3, #0
80021a94:	0a000001 	beq	80021aa0 <cprintf+0x208>
80021a98:	e59f0014 	ldr	r0, [pc, #20]	@ 80021ab4 <cprintf+0x21c>
80021a9c:	eb001395 	bl	800268f8 <release>
80021aa0:	e1a00000 	nop			@ (mov r0, r0)
80021aa4:	e24bd004 	sub	sp, fp, #4
80021aa8:	e8bd4800 	pop	{fp, lr}
80021aac:	e28dd010 	add	sp, sp, #16
80021ab0:	e12fff1e 	bx	lr
80021ab4:	800ac8a0 	.word	0x800ac8a0
80021ab8:	80029e08 	.word	0x80029e08
80021abc:	80029e1c 	.word	0x80029e1c
80021ac0:	80029e14 	.word	0x80029e14

80021ac4 <panic>:
80021ac4:	e92d4800 	push	{fp, lr}
80021ac8:	e28db004 	add	fp, sp, #4
80021acc:	e24dd008 	sub	sp, sp, #8
80021ad0:	e50b0008 	str	r0, [fp, #-8]
80021ad4:	ebfffa99 	bl	80020540 <cli>
80021ad8:	e59f3038 	ldr	r3, [pc, #56]	@ 80021b18 <panic+0x54>
80021adc:	e3a02000 	mov	r2, #0
80021ae0:	e5832034 	str	r2, [r3, #52]	@ 0x34
80021ae4:	e59f3030 	ldr	r3, [pc, #48]	@ 80021b1c <panic+0x58>
80021ae8:	e5933000 	ldr	r3, [r3]
80021aec:	e5d33000 	ldrb	r3, [r3]
80021af0:	e1a01003 	mov	r1, r3
80021af4:	e59f0024 	ldr	r0, [pc, #36]	@ 80021b20 <panic+0x5c>
80021af8:	ebffff66 	bl	80021898 <cprintf>
80021afc:	e51b0008 	ldr	r0, [fp, #-8]
80021b00:	ebfffb41 	bl	8002080c <show_callstk>
80021b04:	e59f3018 	ldr	r3, [pc, #24]	@ 80021b24 <panic+0x60>
80021b08:	e3a02001 	mov	r2, #1
80021b0c:	e5832000 	str	r2, [r3]
80021b10:	e1a00000 	nop			@ (mov r0, r0)
80021b14:	eafffffd 	b	80021b10 <panic+0x4c>
80021b18:	800ac8a0 	.word	0x800ac8a0
80021b1c:	800ae824 	.word	0x800ae824
80021b20:	80029e70 	.word	0x80029e70
80021b24:	800ac89c 	.word	0x800ac89c

80021b28 <consputc>:
80021b28:	e92d4800 	push	{fp, lr}
80021b2c:	e28db004 	add	fp, sp, #4
80021b30:	e24dd010 	sub	sp, sp, #16
80021b34:	e50b0010 	str	r0, [fp, #-16]
80021b38:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
80021b3c:	e59f3160 	ldr	r3, [pc, #352]	@ 80021ca4 <consputc+0x17c>
80021b40:	e5933000 	ldr	r3, [r3]
80021b44:	e3530000 	cmp	r3, #0
80021b48:	0a000002 	beq	80021b58 <consputc+0x30>
80021b4c:	ebfffa7b 	bl	80020540 <cli>
80021b50:	e1a00000 	nop			@ (mov r0, r0)
80021b54:	eafffffd 	b	80021b50 <consputc+0x28>
80021b58:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
80021b5c:	e3530001 	cmp	r3, #1
80021b60:	1a000040 	bne	80021c68 <consputc+0x140>
80021b64:	e59f313c 	ldr	r3, [pc, #316]	@ 80021ca8 <consputc+0x180>
80021b68:	e5933234 	ldr	r3, [r3, #564]	@ 0x234
80021b6c:	e50b3008 	str	r3, [fp, #-8]
80021b70:	e3a03000 	mov	r3, #0
80021b74:	e50b300c 	str	r3, [fp, #-12]
80021b78:	ea000011 	b	80021bc4 <consputc+0x9c>
80021b7c:	e51b100c 	ldr	r1, [fp, #-12]
80021b80:	e2813001 	add	r3, r1, #1
80021b84:	e50b300c 	str	r3, [fp, #-12]
80021b88:	e51b3008 	ldr	r3, [fp, #-8]
80021b8c:	e2832001 	add	r2, r3, #1
80021b90:	e50b2008 	str	r2, [fp, #-8]
80021b94:	e2732000 	rsbs	r2, r3, #0
80021b98:	e1a03b83 	lsl	r3, r3, #23
80021b9c:	e1a03ba3 	lsr	r3, r3, #23
80021ba0:	e1a02b82 	lsl	r2, r2, #23
80021ba4:	e1a02ba2 	lsr	r2, r2, #23
80021ba8:	52623000 	rsbpl	r3, r2, #0
80021bac:	e59f20f8 	ldr	r2, [pc, #248]	@ 80021cac <consputc+0x184>
80021bb0:	e7d21001 	ldrb	r1, [r2, r1]
80021bb4:	e59f20ec 	ldr	r2, [pc, #236]	@ 80021ca8 <consputc+0x180>
80021bb8:	e0823003 	add	r3, r2, r3
80021bbc:	e1a02001 	mov	r2, r1
80021bc0:	e5c32034 	strb	r2, [r3, #52]	@ 0x34
80021bc4:	e59f30e4 	ldr	r3, [pc, #228]	@ 80021cb0 <consputc+0x188>
80021bc8:	e5933000 	ldr	r3, [r3]
80021bcc:	e51b200c 	ldr	r2, [fp, #-12]
80021bd0:	e1520003 	cmp	r2, r3
80021bd4:	aa000002 	bge	80021be4 <consputc+0xbc>
80021bd8:	e51b300c 	ldr	r3, [fp, #-12]
80021bdc:	e3530c02 	cmp	r3, #512	@ 0x200
80021be0:	baffffe5 	blt	80021b7c <consputc+0x54>
80021be4:	e51b3008 	ldr	r3, [fp, #-8]
80021be8:	e2832001 	add	r2, r3, #1
80021bec:	e50b2008 	str	r2, [fp, #-8]
80021bf0:	e2732000 	rsbs	r2, r3, #0
80021bf4:	e1a03b83 	lsl	r3, r3, #23
80021bf8:	e1a03ba3 	lsr	r3, r3, #23
80021bfc:	e1a02b82 	lsl	r2, r2, #23
80021c00:	e1a02ba2 	lsr	r2, r2, #23
80021c04:	52623000 	rsbpl	r3, r2, #0
80021c08:	e51b2010 	ldr	r2, [fp, #-16]
80021c0c:	e6ef1072 	uxtb	r1, r2
80021c10:	e59f2090 	ldr	r2, [pc, #144]	@ 80021ca8 <consputc+0x180>
80021c14:	e0823003 	add	r3, r2, r3
80021c18:	e1a02001 	mov	r2, r1
80021c1c:	e5c32034 	strb	r2, [r3, #52]	@ 0x34
80021c20:	e51b3008 	ldr	r3, [fp, #-8]
80021c24:	e59f207c 	ldr	r2, [pc, #124]	@ 80021ca8 <consputc+0x180>
80021c28:	e5823238 	str	r3, [r2, #568]	@ 0x238
80021c2c:	e51b3008 	ldr	r3, [fp, #-8]
80021c30:	e59f2070 	ldr	r2, [pc, #112]	@ 80021ca8 <consputc+0x180>
80021c34:	e582323c 	str	r3, [r2, #572]	@ 0x23c
80021c38:	e51b300c 	ldr	r3, [fp, #-12]
80021c3c:	e2832001 	add	r2, r3, #1
80021c40:	e50b200c 	str	r2, [fp, #-12]
80021c44:	e51b2010 	ldr	r2, [fp, #-16]
80021c48:	e6ef1072 	uxtb	r1, r2
80021c4c:	e59f2058 	ldr	r2, [pc, #88]	@ 80021cac <consputc+0x184>
80021c50:	e7c21003 	strb	r1, [r2, r3]
80021c54:	e59f3054 	ldr	r3, [pc, #84]	@ 80021cb0 <consputc+0x188>
80021c58:	e5933000 	ldr	r3, [r3]
80021c5c:	e2833001 	add	r3, r3, #1
80021c60:	e59f2048 	ldr	r2, [pc, #72]	@ 80021cb0 <consputc+0x188>
80021c64:	e5823000 	str	r3, [r2]
80021c68:	e51b3010 	ldr	r3, [fp, #-16]
80021c6c:	e3530c01 	cmp	r3, #256	@ 0x100
80021c70:	1a000006 	bne	80021c90 <consputc+0x168>
80021c74:	e3a00008 	mov	r0, #8
80021c78:	eb001f3d 	bl	80029974 <uartputc>
80021c7c:	e3a00020 	mov	r0, #32
80021c80:	eb001f3b 	bl	80029974 <uartputc>
80021c84:	e3a00008 	mov	r0, #8
80021c88:	eb001f39 	bl	80029974 <uartputc>
80021c8c:	ea000001 	b	80021c98 <consputc+0x170>
80021c90:	e51b0010 	ldr	r0, [fp, #-16]
80021c94:	eb001f36 	bl	80029974 <uartputc>
80021c98:	e1a00000 	nop			@ (mov r0, r0)
80021c9c:	e24bd004 	sub	sp, fp, #4
80021ca0:	e8bd8800 	pop	{fp, pc}
80021ca4:	800ac89c 	.word	0x800ac89c
80021ca8:	800ac8d8 	.word	0x800ac8d8
80021cac:	800acb18 	.word	0x800acb18
80021cb0:	800acd18 	.word	0x800acd18

80021cb4 <consoleintr>:
80021cb4:	e92d4800 	push	{fp, lr}
80021cb8:	e28db004 	add	fp, sp, #4
80021cbc:	e24dd010 	sub	sp, sp, #16
80021cc0:	e50b0010 	str	r0, [fp, #-16]
80021cc4:	e59f01bc 	ldr	r0, [pc, #444]	@ 80021e88 <consoleintr+0x1d4>
80021cc8:	eb0012ff 	bl	800268cc <acquire>
80021ccc:	ea000062 	b	80021e5c <consoleintr+0x1a8>
80021cd0:	e51b3008 	ldr	r3, [fp, #-8]
80021cd4:	e3530010 	cmp	r3, #16
80021cd8:	0a000003 	beq	80021cec <consoleintr+0x38>
80021cdc:	e51b3008 	ldr	r3, [fp, #-8]
80021ce0:	e3530015 	cmp	r3, #21
80021ce4:	0a00000a 	beq	80021d14 <consoleintr+0x60>
80021ce8:	ea00001a 	b	80021d58 <consoleintr+0xa4>
80021cec:	eb0011e5 	bl	80026488 <procdump>
80021cf0:	ea000059 	b	80021e5c <consoleintr+0x1a8>
80021cf4:	e59f318c 	ldr	r3, [pc, #396]	@ 80021e88 <consoleintr+0x1d4>
80021cf8:	e593323c 	ldr	r3, [r3, #572]	@ 0x23c
80021cfc:	e2433001 	sub	r3, r3, #1
80021d00:	e59f2180 	ldr	r2, [pc, #384]	@ 80021e88 <consoleintr+0x1d4>
80021d04:	e582323c 	str	r3, [r2, #572]	@ 0x23c
80021d08:	e3a01000 	mov	r1, #0
80021d0c:	e3a00c01 	mov	r0, #256	@ 0x100
80021d10:	ebffff84 	bl	80021b28 <consputc>
80021d14:	e59f316c 	ldr	r3, [pc, #364]	@ 80021e88 <consoleintr+0x1d4>
80021d18:	e593223c 	ldr	r2, [r3, #572]	@ 0x23c
80021d1c:	e59f3164 	ldr	r3, [pc, #356]	@ 80021e88 <consoleintr+0x1d4>
80021d20:	e5933238 	ldr	r3, [r3, #568]	@ 0x238
80021d24:	e1520003 	cmp	r2, r3
80021d28:	0a000048 	beq	80021e50 <consoleintr+0x19c>
80021d2c:	e59f3154 	ldr	r3, [pc, #340]	@ 80021e88 <consoleintr+0x1d4>
80021d30:	e593323c 	ldr	r3, [r3, #572]	@ 0x23c
80021d34:	e2433001 	sub	r3, r3, #1
80021d38:	e1a03b83 	lsl	r3, r3, #23
80021d3c:	e1a03ba3 	lsr	r3, r3, #23
80021d40:	e59f2140 	ldr	r2, [pc, #320]	@ 80021e88 <consoleintr+0x1d4>
80021d44:	e0823003 	add	r3, r2, r3
80021d48:	e5d33034 	ldrb	r3, [r3, #52]	@ 0x34
80021d4c:	e353000a 	cmp	r3, #10
80021d50:	1affffe7 	bne	80021cf4 <consoleintr+0x40>
80021d54:	ea00003d 	b	80021e50 <consoleintr+0x19c>
80021d58:	e51b3008 	ldr	r3, [fp, #-8]
80021d5c:	e3530000 	cmp	r3, #0
80021d60:	0a00003c 	beq	80021e58 <consoleintr+0x1a4>
80021d64:	e59f311c 	ldr	r3, [pc, #284]	@ 80021e88 <consoleintr+0x1d4>
80021d68:	e593223c 	ldr	r2, [r3, #572]	@ 0x23c
80021d6c:	e59f3114 	ldr	r3, [pc, #276]	@ 80021e88 <consoleintr+0x1d4>
80021d70:	e5933234 	ldr	r3, [r3, #564]	@ 0x234
80021d74:	e0423003 	sub	r3, r2, r3
80021d78:	e3530c02 	cmp	r3, #512	@ 0x200
80021d7c:	2a000035 	bcs	80021e58 <consoleintr+0x1a4>
80021d80:	e51b3008 	ldr	r3, [fp, #-8]
80021d84:	e353000d 	cmp	r3, #13
80021d88:	0a000001 	beq	80021d94 <consoleintr+0xe0>
80021d8c:	e51b3008 	ldr	r3, [fp, #-8]
80021d90:	ea000000 	b	80021d98 <consoleintr+0xe4>
80021d94:	e3a0300a 	mov	r3, #10
80021d98:	e50b3008 	str	r3, [fp, #-8]
80021d9c:	e59f30e4 	ldr	r3, [pc, #228]	@ 80021e88 <consoleintr+0x1d4>
80021da0:	e593323c 	ldr	r3, [r3, #572]	@ 0x23c
80021da4:	e2832001 	add	r2, r3, #1
80021da8:	e59f10d8 	ldr	r1, [pc, #216]	@ 80021e88 <consoleintr+0x1d4>
80021dac:	e581223c 	str	r2, [r1, #572]	@ 0x23c
80021db0:	e1a03b83 	lsl	r3, r3, #23
80021db4:	e1a03ba3 	lsr	r3, r3, #23
80021db8:	e51b2008 	ldr	r2, [fp, #-8]
80021dbc:	e6ef1072 	uxtb	r1, r2
80021dc0:	e59f20c0 	ldr	r2, [pc, #192]	@ 80021e88 <consoleintr+0x1d4>
80021dc4:	e0823003 	add	r3, r2, r3
80021dc8:	e1a02001 	mov	r2, r1
80021dcc:	e5c32034 	strb	r2, [r3, #52]	@ 0x34
80021dd0:	e51b3008 	ldr	r3, [fp, #-8]
80021dd4:	e3530009 	cmp	r3, #9
80021dd8:	0a000002 	beq	80021de8 <consoleintr+0x134>
80021ddc:	e3a01000 	mov	r1, #0
80021de0:	e51b0008 	ldr	r0, [fp, #-8]
80021de4:	ebffff4f 	bl	80021b28 <consputc>
80021de8:	e51b3008 	ldr	r3, [fp, #-8]
80021dec:	e353000a 	cmp	r3, #10
80021df0:	0a00000f 	beq	80021e34 <consoleintr+0x180>
80021df4:	e51b3008 	ldr	r3, [fp, #-8]
80021df8:	e3530009 	cmp	r3, #9
80021dfc:	0a00000c 	beq	80021e34 <consoleintr+0x180>
80021e00:	e51b3008 	ldr	r3, [fp, #-8]
80021e04:	e353007f 	cmp	r3, #127	@ 0x7f
80021e08:	0a000009 	beq	80021e34 <consoleintr+0x180>
80021e0c:	e51b3008 	ldr	r3, [fp, #-8]
80021e10:	e3530004 	cmp	r3, #4
80021e14:	0a000006 	beq	80021e34 <consoleintr+0x180>
80021e18:	e59f3068 	ldr	r3, [pc, #104]	@ 80021e88 <consoleintr+0x1d4>
80021e1c:	e593223c 	ldr	r2, [r3, #572]	@ 0x23c
80021e20:	e59f3060 	ldr	r3, [pc, #96]	@ 80021e88 <consoleintr+0x1d4>
80021e24:	e5933234 	ldr	r3, [r3, #564]	@ 0x234
80021e28:	e2833c02 	add	r3, r3, #512	@ 0x200
80021e2c:	e1520003 	cmp	r2, r3
80021e30:	1a000008 	bne	80021e58 <consoleintr+0x1a4>
80021e34:	e59f304c 	ldr	r3, [pc, #76]	@ 80021e88 <consoleintr+0x1d4>
80021e38:	e593323c 	ldr	r3, [r3, #572]	@ 0x23c
80021e3c:	e59f2044 	ldr	r2, [pc, #68]	@ 80021e88 <consoleintr+0x1d4>
80021e40:	e5823238 	str	r3, [r2, #568]	@ 0x238
80021e44:	e59f0040 	ldr	r0, [pc, #64]	@ 80021e8c <consoleintr+0x1d8>
80021e48:	eb00114c 	bl	80026380 <wakeup>
80021e4c:	ea000001 	b	80021e58 <consoleintr+0x1a4>
80021e50:	e1a00000 	nop			@ (mov r0, r0)
80021e54:	ea000000 	b	80021e5c <consoleintr+0x1a8>
80021e58:	e1a00000 	nop			@ (mov r0, r0)
80021e5c:	e51b3010 	ldr	r3, [fp, #-16]
80021e60:	e12fff33 	blx	r3
80021e64:	e50b0008 	str	r0, [fp, #-8]
80021e68:	e51b3008 	ldr	r3, [fp, #-8]
80021e6c:	e3530000 	cmp	r3, #0
80021e70:	aaffff96 	bge	80021cd0 <consoleintr+0x1c>
80021e74:	e59f000c 	ldr	r0, [pc, #12]	@ 80021e88 <consoleintr+0x1d4>
80021e78:	eb00129e 	bl	800268f8 <release>
80021e7c:	e1a00000 	nop			@ (mov r0, r0)
80021e80:	e24bd004 	sub	sp, fp, #4
80021e84:	e8bd8800 	pop	{fp, pc}
80021e88:	800ac8d8 	.word	0x800ac8d8
80021e8c:	800acb0c 	.word	0x800acb0c

80021e90 <consoleread>:
80021e90:	e92d4800 	push	{fp, lr}
80021e94:	e28db004 	add	fp, sp, #4
80021e98:	e24dd018 	sub	sp, sp, #24
80021e9c:	e50b0010 	str	r0, [fp, #-16]
80021ea0:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
80021ea4:	e50b2018 	str	r2, [fp, #-24]	@ 0xffffffe8
80021ea8:	e51b0010 	ldr	r0, [fp, #-16]
80021eac:	eb000535 	bl	80023388 <iunlock>
80021eb0:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80021eb4:	e50b3008 	str	r3, [fp, #-8]
80021eb8:	e59f0128 	ldr	r0, [pc, #296]	@ 80021fe8 <consoleread+0x158>
80021ebc:	eb001282 	bl	800268cc <acquire>
80021ec0:	ea000037 	b	80021fa4 <consoleread+0x114>
80021ec4:	e59f3120 	ldr	r3, [pc, #288]	@ 80021fec <consoleread+0x15c>
80021ec8:	e5933000 	ldr	r3, [r3]
80021ecc:	e5933024 	ldr	r3, [r3, #36]	@ 0x24
80021ed0:	e3530000 	cmp	r3, #0
80021ed4:	0a000005 	beq	80021ef0 <consoleread+0x60>
80021ed8:	e59f0108 	ldr	r0, [pc, #264]	@ 80021fe8 <consoleread+0x158>
80021edc:	eb001285 	bl	800268f8 <release>
80021ee0:	e51b0010 	ldr	r0, [fp, #-16]
80021ee4:	eb0004c3 	bl	800231f8 <ilock>
80021ee8:	e3e03000 	mvn	r3, #0
80021eec:	ea00003a 	b	80021fdc <consoleread+0x14c>
80021ef0:	e59f10f0 	ldr	r1, [pc, #240]	@ 80021fe8 <consoleread+0x158>
80021ef4:	e59f00f4 	ldr	r0, [pc, #244]	@ 80021ff0 <consoleread+0x160>
80021ef8:	eb0010a0 	bl	80026180 <sleep>
80021efc:	e59f30e4 	ldr	r3, [pc, #228]	@ 80021fe8 <consoleread+0x158>
80021f00:	e5932234 	ldr	r2, [r3, #564]	@ 0x234
80021f04:	e59f30dc 	ldr	r3, [pc, #220]	@ 80021fe8 <consoleread+0x158>
80021f08:	e5933238 	ldr	r3, [r3, #568]	@ 0x238
80021f0c:	e1520003 	cmp	r2, r3
80021f10:	0affffeb 	beq	80021ec4 <consoleread+0x34>
80021f14:	e59f30cc 	ldr	r3, [pc, #204]	@ 80021fe8 <consoleread+0x158>
80021f18:	e5933234 	ldr	r3, [r3, #564]	@ 0x234
80021f1c:	e2832001 	add	r2, r3, #1
80021f20:	e59f10c0 	ldr	r1, [pc, #192]	@ 80021fe8 <consoleread+0x158>
80021f24:	e5812234 	str	r2, [r1, #564]	@ 0x234
80021f28:	e1a03b83 	lsl	r3, r3, #23
80021f2c:	e1a03ba3 	lsr	r3, r3, #23
80021f30:	e59f20b0 	ldr	r2, [pc, #176]	@ 80021fe8 <consoleread+0x158>
80021f34:	e0823003 	add	r3, r2, r3
80021f38:	e5d33034 	ldrb	r3, [r3, #52]	@ 0x34
80021f3c:	e50b300c 	str	r3, [fp, #-12]
80021f40:	e51b300c 	ldr	r3, [fp, #-12]
80021f44:	e3530004 	cmp	r3, #4
80021f48:	1a000009 	bne	80021f74 <consoleread+0xe4>
80021f4c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80021f50:	e51b2008 	ldr	r2, [fp, #-8]
80021f54:	e1520003 	cmp	r2, r3
80021f58:	9a000015 	bls	80021fb4 <consoleread+0x124>
80021f5c:	e59f3084 	ldr	r3, [pc, #132]	@ 80021fe8 <consoleread+0x158>
80021f60:	e5933234 	ldr	r3, [r3, #564]	@ 0x234
80021f64:	e2433001 	sub	r3, r3, #1
80021f68:	e59f2078 	ldr	r2, [pc, #120]	@ 80021fe8 <consoleread+0x158>
80021f6c:	e5823234 	str	r3, [r2, #564]	@ 0x234
80021f70:	ea00000f 	b	80021fb4 <consoleread+0x124>
80021f74:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
80021f78:	e2832001 	add	r2, r3, #1
80021f7c:	e50b2014 	str	r2, [fp, #-20]	@ 0xffffffec
80021f80:	e51b200c 	ldr	r2, [fp, #-12]
80021f84:	e6ef2072 	uxtb	r2, r2
80021f88:	e5c32000 	strb	r2, [r3]
80021f8c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80021f90:	e2433001 	sub	r3, r3, #1
80021f94:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
80021f98:	e51b300c 	ldr	r3, [fp, #-12]
80021f9c:	e353000a 	cmp	r3, #10
80021fa0:	0a000005 	beq	80021fbc <consoleread+0x12c>
80021fa4:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80021fa8:	e3530000 	cmp	r3, #0
80021fac:	caffffd2 	bgt	80021efc <consoleread+0x6c>
80021fb0:	ea000002 	b	80021fc0 <consoleread+0x130>
80021fb4:	e1a00000 	nop			@ (mov r0, r0)
80021fb8:	ea000000 	b	80021fc0 <consoleread+0x130>
80021fbc:	e1a00000 	nop			@ (mov r0, r0)
80021fc0:	e59f0020 	ldr	r0, [pc, #32]	@ 80021fe8 <consoleread+0x158>
80021fc4:	eb00124b 	bl	800268f8 <release>
80021fc8:	e51b0010 	ldr	r0, [fp, #-16]
80021fcc:	eb000489 	bl	800231f8 <ilock>
80021fd0:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80021fd4:	e51b2008 	ldr	r2, [fp, #-8]
80021fd8:	e0423003 	sub	r3, r2, r3
80021fdc:	e1a00003 	mov	r0, r3
80021fe0:	e24bd004 	sub	sp, fp, #4
80021fe4:	e8bd8800 	pop	{fp, pc}
80021fe8:	800ac8d8 	.word	0x800ac8d8
80021fec:	800b0e9c 	.word	0x800b0e9c
80021ff0:	800acb0c 	.word	0x800acb0c

80021ff4 <consolewrite>:
80021ff4:	e92d4800 	push	{fp, lr}
80021ff8:	e28db004 	add	fp, sp, #4
80021ffc:	e24dd018 	sub	sp, sp, #24
80022000:	e50b0010 	str	r0, [fp, #-16]
80022004:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
80022008:	e50b2018 	str	r2, [fp, #-24]	@ 0xffffffe8
8002200c:	e51b0010 	ldr	r0, [fp, #-16]
80022010:	eb0004dc 	bl	80023388 <iunlock>
80022014:	e59f0064 	ldr	r0, [pc, #100]	@ 80022080 <consolewrite+0x8c>
80022018:	eb00122b 	bl	800268cc <acquire>
8002201c:	e3a03000 	mov	r3, #0
80022020:	e50b3008 	str	r3, [fp, #-8]
80022024:	ea000009 	b	80022050 <consolewrite+0x5c>
80022028:	e51b3008 	ldr	r3, [fp, #-8]
8002202c:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
80022030:	e0823003 	add	r3, r2, r3
80022034:	e5d33000 	ldrb	r3, [r3]
80022038:	e3a01000 	mov	r1, #0
8002203c:	e1a00003 	mov	r0, r3
80022040:	ebfffeb8 	bl	80021b28 <consputc>
80022044:	e51b3008 	ldr	r3, [fp, #-8]
80022048:	e2833001 	add	r3, r3, #1
8002204c:	e50b3008 	str	r3, [fp, #-8]
80022050:	e51b2008 	ldr	r2, [fp, #-8]
80022054:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80022058:	e1520003 	cmp	r2, r3
8002205c:	bafffff1 	blt	80022028 <consolewrite+0x34>
80022060:	e59f0018 	ldr	r0, [pc, #24]	@ 80022080 <consolewrite+0x8c>
80022064:	eb001223 	bl	800268f8 <release>
80022068:	e51b0010 	ldr	r0, [fp, #-16]
8002206c:	eb000461 	bl	800231f8 <ilock>
80022070:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80022074:	e1a00003 	mov	r0, r3
80022078:	e24bd004 	sub	sp, fp, #4
8002207c:	e8bd8800 	pop	{fp, pc}
80022080:	800ac8a0 	.word	0x800ac8a0

80022084 <consoleinit>:
80022084:	e92d4800 	push	{fp, lr}
80022088:	e28db004 	add	fp, sp, #4
8002208c:	e59f103c 	ldr	r1, [pc, #60]	@ 800220d0 <consoleinit+0x4c>
80022090:	e59f003c 	ldr	r0, [pc, #60]	@ 800220d4 <consoleinit+0x50>
80022094:	eb0011fa 	bl	80026884 <initlock>
80022098:	e59f1038 	ldr	r1, [pc, #56]	@ 800220d8 <consoleinit+0x54>
8002209c:	e59f0038 	ldr	r0, [pc, #56]	@ 800220dc <consoleinit+0x58>
800220a0:	eb0011f7 	bl	80026884 <initlock>
800220a4:	e59f3034 	ldr	r3, [pc, #52]	@ 800220e0 <consoleinit+0x5c>
800220a8:	e59f2034 	ldr	r2, [pc, #52]	@ 800220e4 <consoleinit+0x60>
800220ac:	e583200c 	str	r2, [r3, #12]
800220b0:	e59f3028 	ldr	r3, [pc, #40]	@ 800220e0 <consoleinit+0x5c>
800220b4:	e59f202c 	ldr	r2, [pc, #44]	@ 800220e8 <consoleinit+0x64>
800220b8:	e5832008 	str	r2, [r3, #8]
800220bc:	e59f3010 	ldr	r3, [pc, #16]	@ 800220d4 <consoleinit+0x50>
800220c0:	e3a02001 	mov	r2, #1
800220c4:	e5832034 	str	r2, [r3, #52]	@ 0x34
800220c8:	e1a00000 	nop			@ (mov r0, r0)
800220cc:	e8bd8800 	pop	{fp, pc}
800220d0:	80029e80 	.word	0x80029e80
800220d4:	800ac8a0 	.word	0x800ac8a0
800220d8:	80029e88 	.word	0x80029e88
800220dc:	800ac8d8 	.word	0x800ac8d8
800220e0:	800acd1c 	.word	0x800acd1c
800220e4:	80021ff4 	.word	0x80021ff4
800220e8:	80021e90 	.word	0x80021e90

800220ec <exec>:
800220ec:	e92d4810 	push	{r4, fp, lr}
800220f0:	e28db008 	add	fp, sp, #8
800220f4:	e24ddf49 	sub	sp, sp, #292	@ 0x124
800220f8:	e50b0120 	str	r0, [fp, #-288]	@ 0xfffffee0
800220fc:	e50b1124 	str	r1, [fp, #-292]	@ 0xfffffedc
80022100:	e51b0120 	ldr	r0, [fp, #-288]	@ 0xfffffee0
80022104:	eb00080e 	bl	80024144 <namei>
80022108:	e50b0010 	str	r0, [fp, #-16]
8002210c:	e51b3010 	ldr	r3, [fp, #-16]
80022110:	e3530000 	cmp	r3, #0
80022114:	1a000001 	bne	80022120 <exec+0x34>
80022118:	e3e03000 	mvn	r3, #0
8002211c:	ea000120 	b	800225a4 <exec+0x4b8>
80022120:	e51b0010 	ldr	r0, [fp, #-16]
80022124:	eb000433 	bl	800231f8 <ilock>
80022128:	e24b1068 	sub	r1, fp, #104	@ 0x68
8002212c:	e3a03034 	mov	r3, #52	@ 0x34
80022130:	e3a02000 	mov	r2, #0
80022134:	e51b0010 	ldr	r0, [fp, #-16]
80022138:	eb0005da 	bl	800238a8 <readi>
8002213c:	e1a03000 	mov	r3, r0
80022140:	e3530033 	cmp	r3, #51	@ 0x33
80022144:	9a0000f6 	bls	80022524 <exec+0x438>
80022148:	e51b3068 	ldr	r3, [fp, #-104]	@ 0xffffff98
8002214c:	e59f245c 	ldr	r2, [pc, #1116]	@ 800225b0 <exec+0x4c4>
80022150:	e1530002 	cmp	r3, r2
80022154:	1a0000f4 	bne	8002252c <exec+0x440>
80022158:	e3a03000 	mov	r3, #0
8002215c:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
80022160:	eb0019fb 	bl	80028954 <kpt_alloc>
80022164:	e50b0014 	str	r0, [fp, #-20]	@ 0xffffffec
80022168:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
8002216c:	e3530000 	cmp	r3, #0
80022170:	0a0000ef 	beq	80022534 <exec+0x448>
80022174:	e3a03000 	mov	r3, #0
80022178:	e50b302c 	str	r3, [fp, #-44]	@ 0xffffffd4
8002217c:	e3a03000 	mov	r3, #0
80022180:	e50b3020 	str	r3, [fp, #-32]	@ 0xffffffe0
80022184:	e51b304c 	ldr	r3, [fp, #-76]	@ 0xffffffb4
80022188:	e50b3024 	str	r3, [fp, #-36]	@ 0xffffffdc
8002218c:	ea00002e 	b	8002224c <exec+0x160>
80022190:	e51b2024 	ldr	r2, [fp, #-36]	@ 0xffffffdc
80022194:	e24b1088 	sub	r1, fp, #136	@ 0x88
80022198:	e3a03020 	mov	r3, #32
8002219c:	e51b0010 	ldr	r0, [fp, #-16]
800221a0:	eb0005c0 	bl	800238a8 <readi>
800221a4:	e1a03000 	mov	r3, r0
800221a8:	e3530020 	cmp	r3, #32
800221ac:	1a0000e2 	bne	8002253c <exec+0x450>
800221b0:	e51b3088 	ldr	r3, [fp, #-136]	@ 0xffffff78
800221b4:	e3530001 	cmp	r3, #1
800221b8:	1a00001c 	bne	80022230 <exec+0x144>
800221bc:	e51b2074 	ldr	r2, [fp, #-116]	@ 0xffffff8c
800221c0:	e51b3078 	ldr	r3, [fp, #-120]	@ 0xffffff88
800221c4:	e1520003 	cmp	r2, r3
800221c8:	3a0000dd 	bcc	80022544 <exec+0x458>
800221cc:	e51b2080 	ldr	r2, [fp, #-128]	@ 0xffffff80
800221d0:	e51b3074 	ldr	r3, [fp, #-116]	@ 0xffffff8c
800221d4:	e0823003 	add	r3, r2, r3
800221d8:	e1a02003 	mov	r2, r3
800221dc:	e51b102c 	ldr	r1, [fp, #-44]	@ 0xffffffd4
800221e0:	e51b0014 	ldr	r0, [fp, #-20]	@ 0xffffffec
800221e4:	eb001b06 	bl	80028e04 <allocuvm>
800221e8:	e1a03000 	mov	r3, r0
800221ec:	e50b302c 	str	r3, [fp, #-44]	@ 0xffffffd4
800221f0:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
800221f4:	e3530000 	cmp	r3, #0
800221f8:	0a0000d3 	beq	8002254c <exec+0x460>
800221fc:	e51b3080 	ldr	r3, [fp, #-128]	@ 0xffffff80
80022200:	e1a01003 	mov	r1, r3
80022204:	e51b2084 	ldr	r2, [fp, #-132]	@ 0xffffff7c
80022208:	e51b3078 	ldr	r3, [fp, #-120]	@ 0xffffff88
8002220c:	e58d3000 	str	r3, [sp]
80022210:	e1a03002 	mov	r3, r2
80022214:	e51b2010 	ldr	r2, [fp, #-16]
80022218:	e51b0014 	ldr	r0, [fp, #-20]	@ 0xffffffec
8002221c:	eb001aac 	bl	80028cd4 <loaduvm>
80022220:	e1a03000 	mov	r3, r0
80022224:	e3530000 	cmp	r3, #0
80022228:	ba0000c9 	blt	80022554 <exec+0x468>
8002222c:	ea000000 	b	80022234 <exec+0x148>
80022230:	e1a00000 	nop			@ (mov r0, r0)
80022234:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
80022238:	e2833001 	add	r3, r3, #1
8002223c:	e50b3020 	str	r3, [fp, #-32]	@ 0xffffffe0
80022240:	e51b3024 	ldr	r3, [fp, #-36]	@ 0xffffffdc
80022244:	e2833020 	add	r3, r3, #32
80022248:	e50b3024 	str	r3, [fp, #-36]	@ 0xffffffdc
8002224c:	e15b33bc 	ldrh	r3, [fp, #-60]	@ 0xffffffc4
80022250:	e1a02003 	mov	r2, r3
80022254:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
80022258:	e1530002 	cmp	r3, r2
8002225c:	baffffcb 	blt	80022190 <exec+0xa4>
80022260:	e51b0010 	ldr	r0, [fp, #-16]
80022264:	eb0004a4 	bl	800234fc <iunlockput>
80022268:	e3a03000 	mov	r3, #0
8002226c:	e50b3010 	str	r3, [fp, #-16]
80022270:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
80022274:	e2833eff 	add	r3, r3, #4080	@ 0xff0
80022278:	e283300f 	add	r3, r3, #15
8002227c:	e3c33eff 	bic	r3, r3, #4080	@ 0xff0
80022280:	e3c3300f 	bic	r3, r3, #15
80022284:	e50b302c 	str	r3, [fp, #-44]	@ 0xffffffd4
80022288:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
8002228c:	e2833a02 	add	r3, r3, #8192	@ 0x2000
80022290:	e1a02003 	mov	r2, r3
80022294:	e51b102c 	ldr	r1, [fp, #-44]	@ 0xffffffd4
80022298:	e51b0014 	ldr	r0, [fp, #-20]	@ 0xffffffec
8002229c:	eb001ad8 	bl	80028e04 <allocuvm>
800222a0:	e1a03000 	mov	r3, r0
800222a4:	e50b302c 	str	r3, [fp, #-44]	@ 0xffffffd4
800222a8:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
800222ac:	e3530000 	cmp	r3, #0
800222b0:	0a0000a9 	beq	8002255c <exec+0x470>
800222b4:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
800222b8:	e2433a02 	sub	r3, r3, #8192	@ 0x2000
800222bc:	e1a01003 	mov	r1, r3
800222c0:	e51b0014 	ldr	r0, [fp, #-20]	@ 0xffffffec
800222c4:	eb001b83 	bl	800290d8 <clearpteu>
800222c8:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
800222cc:	e50b3030 	str	r3, [fp, #-48]	@ 0xffffffd0
800222d0:	e3a03000 	mov	r3, #0
800222d4:	e50b3028 	str	r3, [fp, #-40]	@ 0xffffffd8
800222d8:	ea00002e 	b	80022398 <exec+0x2ac>
800222dc:	e51b3028 	ldr	r3, [fp, #-40]	@ 0xffffffd8
800222e0:	e353001f 	cmp	r3, #31
800222e4:	8a00009e 	bhi	80022564 <exec+0x478>
800222e8:	e51b3028 	ldr	r3, [fp, #-40]	@ 0xffffffd8
800222ec:	e1a03103 	lsl	r3, r3, #2
800222f0:	e51b2124 	ldr	r2, [fp, #-292]	@ 0xfffffedc
800222f4:	e0823003 	add	r3, r2, r3
800222f8:	e5933000 	ldr	r3, [r3]
800222fc:	e1a00003 	mov	r0, r3
80022300:	ebfff879 	bl	800204ec <strlen>
80022304:	e1a03000 	mov	r3, r0
80022308:	e1a02003 	mov	r2, r3
8002230c:	e51b3030 	ldr	r3, [fp, #-48]	@ 0xffffffd0
80022310:	e0433002 	sub	r3, r3, r2
80022314:	e2433001 	sub	r3, r3, #1
80022318:	e3c33003 	bic	r3, r3, #3
8002231c:	e50b3030 	str	r3, [fp, #-48]	@ 0xffffffd0
80022320:	e51b3028 	ldr	r3, [fp, #-40]	@ 0xffffffd8
80022324:	e1a03103 	lsl	r3, r3, #2
80022328:	e51b2124 	ldr	r2, [fp, #-292]	@ 0xfffffedc
8002232c:	e0823003 	add	r3, r2, r3
80022330:	e5934000 	ldr	r4, [r3]
80022334:	e51b3028 	ldr	r3, [fp, #-40]	@ 0xffffffd8
80022338:	e1a03103 	lsl	r3, r3, #2
8002233c:	e51b2124 	ldr	r2, [fp, #-292]	@ 0xfffffedc
80022340:	e0823003 	add	r3, r2, r3
80022344:	e5933000 	ldr	r3, [r3]
80022348:	e1a00003 	mov	r0, r3
8002234c:	ebfff866 	bl	800204ec <strlen>
80022350:	e1a03000 	mov	r3, r0
80022354:	e2833001 	add	r3, r3, #1
80022358:	e1a02004 	mov	r2, r4
8002235c:	e51b1030 	ldr	r1, [fp, #-48]	@ 0xffffffd0
80022360:	e51b0014 	ldr	r0, [fp, #-20]	@ 0xffffffec
80022364:	eb001bf0 	bl	8002932c <copyout>
80022368:	e1a03000 	mov	r3, r0
8002236c:	e3530000 	cmp	r3, #0
80022370:	ba00007d 	blt	8002256c <exec+0x480>
80022374:	e51b3028 	ldr	r3, [fp, #-40]	@ 0xffffffd8
80022378:	e1a03103 	lsl	r3, r3, #2
8002237c:	e243300c 	sub	r3, r3, #12
80022380:	e083300b 	add	r3, r3, fp
80022384:	e51b2030 	ldr	r2, [fp, #-48]	@ 0xffffffd0
80022388:	e503210c 	str	r2, [r3, #-268]	@ 0xfffffef4
8002238c:	e51b3028 	ldr	r3, [fp, #-40]	@ 0xffffffd8
80022390:	e2833001 	add	r3, r3, #1
80022394:	e50b3028 	str	r3, [fp, #-40]	@ 0xffffffd8
80022398:	e51b3028 	ldr	r3, [fp, #-40]	@ 0xffffffd8
8002239c:	e1a03103 	lsl	r3, r3, #2
800223a0:	e51b2124 	ldr	r2, [fp, #-292]	@ 0xfffffedc
800223a4:	e0823003 	add	r3, r2, r3
800223a8:	e5933000 	ldr	r3, [r3]
800223ac:	e3530000 	cmp	r3, #0
800223b0:	1affffc9 	bne	800222dc <exec+0x1f0>
800223b4:	e51b3028 	ldr	r3, [fp, #-40]	@ 0xffffffd8
800223b8:	e1a03103 	lsl	r3, r3, #2
800223bc:	e243300c 	sub	r3, r3, #12
800223c0:	e083300b 	add	r3, r3, fp
800223c4:	e3a02000 	mov	r2, #0
800223c8:	e503210c 	str	r2, [r3, #-268]	@ 0xfffffef4
800223cc:	e59f31e0 	ldr	r3, [pc, #480]	@ 800225b4 <exec+0x4c8>
800223d0:	e5933000 	ldr	r3, [r3]
800223d4:	e5933018 	ldr	r3, [r3, #24]
800223d8:	e51b2028 	ldr	r2, [fp, #-40]	@ 0xffffffd8
800223dc:	e5832010 	str	r2, [r3, #16]
800223e0:	e51b3028 	ldr	r3, [fp, #-40]	@ 0xffffffd8
800223e4:	e2833001 	add	r3, r3, #1
800223e8:	e1a02103 	lsl	r2, r3, #2
800223ec:	e59f31c0 	ldr	r3, [pc, #448]	@ 800225b4 <exec+0x4c8>
800223f0:	e5933000 	ldr	r3, [r3]
800223f4:	e5933018 	ldr	r3, [r3, #24]
800223f8:	e51b1030 	ldr	r1, [fp, #-48]	@ 0xffffffd0
800223fc:	e0412002 	sub	r2, r1, r2
80022400:	e5832014 	str	r2, [r3, #20]
80022404:	e51b3028 	ldr	r3, [fp, #-40]	@ 0xffffffd8
80022408:	e2833001 	add	r3, r3, #1
8002240c:	e1a03103 	lsl	r3, r3, #2
80022410:	e51b2030 	ldr	r2, [fp, #-48]	@ 0xffffffd0
80022414:	e0423003 	sub	r3, r2, r3
80022418:	e50b3030 	str	r3, [fp, #-48]	@ 0xffffffd0
8002241c:	e51b3028 	ldr	r3, [fp, #-40]	@ 0xffffffd8
80022420:	e2833001 	add	r3, r3, #1
80022424:	e1a03103 	lsl	r3, r3, #2
80022428:	e24b2f46 	sub	r2, fp, #280	@ 0x118
8002242c:	e51b1030 	ldr	r1, [fp, #-48]	@ 0xffffffd0
80022430:	e51b0014 	ldr	r0, [fp, #-20]	@ 0xffffffec
80022434:	eb001bbc 	bl	8002932c <copyout>
80022438:	e1a03000 	mov	r3, r0
8002243c:	e3530000 	cmp	r3, #0
80022440:	ba00004b 	blt	80022574 <exec+0x488>
80022444:	e51b3120 	ldr	r3, [fp, #-288]	@ 0xfffffee0
80022448:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
8002244c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80022450:	e50b301c 	str	r3, [fp, #-28]	@ 0xffffffe4
80022454:	ea000009 	b	80022480 <exec+0x394>
80022458:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
8002245c:	e5d33000 	ldrb	r3, [r3]
80022460:	e353002f 	cmp	r3, #47	@ 0x2f
80022464:	1a000002 	bne	80022474 <exec+0x388>
80022468:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
8002246c:	e2833001 	add	r3, r3, #1
80022470:	e50b301c 	str	r3, [fp, #-28]	@ 0xffffffe4
80022474:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80022478:	e2833001 	add	r3, r3, #1
8002247c:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
80022480:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80022484:	e5d33000 	ldrb	r3, [r3]
80022488:	e3530000 	cmp	r3, #0
8002248c:	1afffff1 	bne	80022458 <exec+0x36c>
80022490:	e59f311c 	ldr	r3, [pc, #284]	@ 800225b4 <exec+0x4c8>
80022494:	e5933000 	ldr	r3, [r3]
80022498:	e283306c 	add	r3, r3, #108	@ 0x6c
8002249c:	e3a02010 	mov	r2, #16
800224a0:	e51b101c 	ldr	r1, [fp, #-28]	@ 0xffffffe4
800224a4:	e1a00003 	mov	r0, r3
800224a8:	ebfff7e8 	bl	80020450 <safestrcpy>
800224ac:	e59f3100 	ldr	r3, [pc, #256]	@ 800225b4 <exec+0x4c8>
800224b0:	e5933000 	ldr	r3, [r3]
800224b4:	e5933004 	ldr	r3, [r3, #4]
800224b8:	e50b3034 	str	r3, [fp, #-52]	@ 0xffffffcc
800224bc:	e59f30f0 	ldr	r3, [pc, #240]	@ 800225b4 <exec+0x4c8>
800224c0:	e5933000 	ldr	r3, [r3]
800224c4:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
800224c8:	e5832004 	str	r2, [r3, #4]
800224cc:	e59f30e0 	ldr	r3, [pc, #224]	@ 800225b4 <exec+0x4c8>
800224d0:	e5933000 	ldr	r3, [r3]
800224d4:	e51b202c 	ldr	r2, [fp, #-44]	@ 0xffffffd4
800224d8:	e5832000 	str	r2, [r3]
800224dc:	e59f30d0 	ldr	r3, [pc, #208]	@ 800225b4 <exec+0x4c8>
800224e0:	e5933000 	ldr	r3, [r3]
800224e4:	e5933018 	ldr	r3, [r3, #24]
800224e8:	e51b2050 	ldr	r2, [fp, #-80]	@ 0xffffffb0
800224ec:	e5832044 	str	r2, [r3, #68]	@ 0x44
800224f0:	e59f30bc 	ldr	r3, [pc, #188]	@ 800225b4 <exec+0x4c8>
800224f4:	e5933000 	ldr	r3, [r3]
800224f8:	e5933018 	ldr	r3, [r3, #24]
800224fc:	e51b2030 	ldr	r2, [fp, #-48]	@ 0xffffffd0
80022500:	e5832000 	str	r2, [r3]
80022504:	e59f30a8 	ldr	r3, [pc, #168]	@ 800225b4 <exec+0x4c8>
80022508:	e5933000 	ldr	r3, [r3]
8002250c:	e1a00003 	mov	r0, r3
80022510:	eb0019b6 	bl	80028bf0 <switchuvm>
80022514:	e51b0034 	ldr	r0, [fp, #-52]	@ 0xffffffcc
80022518:	eb001abe 	bl	80029018 <freevm>
8002251c:	e3a03000 	mov	r3, #0
80022520:	ea00001f 	b	800225a4 <exec+0x4b8>
80022524:	e1a00000 	nop			@ (mov r0, r0)
80022528:	ea000012 	b	80022578 <exec+0x48c>
8002252c:	e1a00000 	nop			@ (mov r0, r0)
80022530:	ea000010 	b	80022578 <exec+0x48c>
80022534:	e1a00000 	nop			@ (mov r0, r0)
80022538:	ea00000e 	b	80022578 <exec+0x48c>
8002253c:	e1a00000 	nop			@ (mov r0, r0)
80022540:	ea00000c 	b	80022578 <exec+0x48c>
80022544:	e1a00000 	nop			@ (mov r0, r0)
80022548:	ea00000a 	b	80022578 <exec+0x48c>
8002254c:	e1a00000 	nop			@ (mov r0, r0)
80022550:	ea000008 	b	80022578 <exec+0x48c>
80022554:	e1a00000 	nop			@ (mov r0, r0)
80022558:	ea000006 	b	80022578 <exec+0x48c>
8002255c:	e1a00000 	nop			@ (mov r0, r0)
80022560:	ea000004 	b	80022578 <exec+0x48c>
80022564:	e1a00000 	nop			@ (mov r0, r0)
80022568:	ea000002 	b	80022578 <exec+0x48c>
8002256c:	e1a00000 	nop			@ (mov r0, r0)
80022570:	ea000000 	b	80022578 <exec+0x48c>
80022574:	e1a00000 	nop			@ (mov r0, r0)
80022578:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
8002257c:	e3530000 	cmp	r3, #0
80022580:	0a000001 	beq	8002258c <exec+0x4a0>
80022584:	e51b0014 	ldr	r0, [fp, #-20]	@ 0xffffffec
80022588:	eb001aa2 	bl	80029018 <freevm>
8002258c:	e51b3010 	ldr	r3, [fp, #-16]
80022590:	e3530000 	cmp	r3, #0
80022594:	0a000001 	beq	800225a0 <exec+0x4b4>
80022598:	e51b0010 	ldr	r0, [fp, #-16]
8002259c:	eb0003d6 	bl	800234fc <iunlockput>
800225a0:	e3e03000 	mvn	r3, #0
800225a4:	e1a00003 	mov	r0, r3
800225a8:	e24bd008 	sub	sp, fp, #8
800225ac:	e8bd8810 	pop	{r4, fp, pc}
800225b0:	464c457f 	.word	0x464c457f
800225b4:	800b0e9c 	.word	0x800b0e9c

800225b8 <fileinit>:
800225b8:	e92d4800 	push	{fp, lr}
800225bc:	e28db004 	add	fp, sp, #4
800225c0:	e59f100c 	ldr	r1, [pc, #12]	@ 800225d4 <fileinit+0x1c>
800225c4:	e59f000c 	ldr	r0, [pc, #12]	@ 800225d8 <fileinit+0x20>
800225c8:	eb0010ad 	bl	80026884 <initlock>
800225cc:	e1a00000 	nop			@ (mov r0, r0)
800225d0:	e8bd8800 	pop	{fp, pc}
800225d4:	80029e90 	.word	0x80029e90
800225d8:	800acd6c 	.word	0x800acd6c

800225dc <filealloc>:
800225dc:	e92d4800 	push	{fp, lr}
800225e0:	e28db004 	add	fp, sp, #4
800225e4:	e24dd008 	sub	sp, sp, #8
800225e8:	e59f006c 	ldr	r0, [pc, #108]	@ 8002265c <filealloc+0x80>
800225ec:	eb0010b6 	bl	800268cc <acquire>
800225f0:	e59f3068 	ldr	r3, [pc, #104]	@ 80022660 <filealloc+0x84>
800225f4:	e50b3008 	str	r3, [fp, #-8]
800225f8:	ea00000d 	b	80022634 <filealloc+0x58>
800225fc:	e51b3008 	ldr	r3, [fp, #-8]
80022600:	e5933004 	ldr	r3, [r3, #4]
80022604:	e3530000 	cmp	r3, #0
80022608:	1a000006 	bne	80022628 <filealloc+0x4c>
8002260c:	e51b3008 	ldr	r3, [fp, #-8]
80022610:	e3a02001 	mov	r2, #1
80022614:	e5832004 	str	r2, [r3, #4]
80022618:	e59f003c 	ldr	r0, [pc, #60]	@ 8002265c <filealloc+0x80>
8002261c:	eb0010b5 	bl	800268f8 <release>
80022620:	e51b3008 	ldr	r3, [fp, #-8]
80022624:	ea000009 	b	80022650 <filealloc+0x74>
80022628:	e51b3008 	ldr	r3, [fp, #-8]
8002262c:	e2833018 	add	r3, r3, #24
80022630:	e50b3008 	str	r3, [fp, #-8]
80022634:	e59f2028 	ldr	r2, [pc, #40]	@ 80022664 <filealloc+0x88>
80022638:	e51b3008 	ldr	r3, [fp, #-8]
8002263c:	e1530002 	cmp	r3, r2
80022640:	3affffed 	bcc	800225fc <filealloc+0x20>
80022644:	e59f0010 	ldr	r0, [pc, #16]	@ 8002265c <filealloc+0x80>
80022648:	eb0010aa 	bl	800268f8 <release>
8002264c:	e3a03000 	mov	r3, #0
80022650:	e1a00003 	mov	r0, r3
80022654:	e24bd004 	sub	sp, fp, #4
80022658:	e8bd8800 	pop	{fp, pc}
8002265c:	800acd6c 	.word	0x800acd6c
80022660:	800acda0 	.word	0x800acda0
80022664:	800ad700 	.word	0x800ad700

80022668 <filedup>:
80022668:	e92d4800 	push	{fp, lr}
8002266c:	e28db004 	add	fp, sp, #4
80022670:	e24dd008 	sub	sp, sp, #8
80022674:	e50b0008 	str	r0, [fp, #-8]
80022678:	e59f0044 	ldr	r0, [pc, #68]	@ 800226c4 <filedup+0x5c>
8002267c:	eb001092 	bl	800268cc <acquire>
80022680:	e51b3008 	ldr	r3, [fp, #-8]
80022684:	e5933004 	ldr	r3, [r3, #4]
80022688:	e3530000 	cmp	r3, #0
8002268c:	ca000001 	bgt	80022698 <filedup+0x30>
80022690:	e59f0030 	ldr	r0, [pc, #48]	@ 800226c8 <filedup+0x60>
80022694:	ebfffd0a 	bl	80021ac4 <panic>
80022698:	e51b3008 	ldr	r3, [fp, #-8]
8002269c:	e5933004 	ldr	r3, [r3, #4]
800226a0:	e2832001 	add	r2, r3, #1
800226a4:	e51b3008 	ldr	r3, [fp, #-8]
800226a8:	e5832004 	str	r2, [r3, #4]
800226ac:	e59f0010 	ldr	r0, [pc, #16]	@ 800226c4 <filedup+0x5c>
800226b0:	eb001090 	bl	800268f8 <release>
800226b4:	e51b3008 	ldr	r3, [fp, #-8]
800226b8:	e1a00003 	mov	r0, r3
800226bc:	e24bd004 	sub	sp, fp, #4
800226c0:	e8bd8800 	pop	{fp, pc}
800226c4:	800acd6c 	.word	0x800acd6c
800226c8:	80029e98 	.word	0x80029e98

800226cc <fileclose>:
800226cc:	e92d4800 	push	{fp, lr}
800226d0:	e28db004 	add	fp, sp, #4
800226d4:	e24dd020 	sub	sp, sp, #32
800226d8:	e50b0020 	str	r0, [fp, #-32]	@ 0xffffffe0
800226dc:	e59f00d0 	ldr	r0, [pc, #208]	@ 800227b4 <fileclose+0xe8>
800226e0:	eb001079 	bl	800268cc <acquire>
800226e4:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
800226e8:	e5933004 	ldr	r3, [r3, #4]
800226ec:	e3530000 	cmp	r3, #0
800226f0:	ca000001 	bgt	800226fc <fileclose+0x30>
800226f4:	e59f00bc 	ldr	r0, [pc, #188]	@ 800227b8 <fileclose+0xec>
800226f8:	ebfffcf1 	bl	80021ac4 <panic>
800226fc:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
80022700:	e5933004 	ldr	r3, [r3, #4]
80022704:	e2432001 	sub	r2, r3, #1
80022708:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
8002270c:	e5832004 	str	r2, [r3, #4]
80022710:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
80022714:	e5933004 	ldr	r3, [r3, #4]
80022718:	e3530000 	cmp	r3, #0
8002271c:	da000002 	ble	8002272c <fileclose+0x60>
80022720:	e59f008c 	ldr	r0, [pc, #140]	@ 800227b4 <fileclose+0xe8>
80022724:	eb001073 	bl	800268f8 <release>
80022728:	ea00001f 	b	800227ac <fileclose+0xe0>
8002272c:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
80022730:	e24bc01c 	sub	ip, fp, #28
80022734:	e1a0e003 	mov	lr, r3
80022738:	e8be000f 	ldm	lr!, {r0, r1, r2, r3}
8002273c:	e8ac000f 	stmia	ip!, {r0, r1, r2, r3}
80022740:	e89e0003 	ldm	lr, {r0, r1}
80022744:	e88c0003 	stm	ip, {r0, r1}
80022748:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
8002274c:	e3a02000 	mov	r2, #0
80022750:	e5832004 	str	r2, [r3, #4]
80022754:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
80022758:	e3a02000 	mov	r2, #0
8002275c:	e5c32000 	strb	r2, [r3]
80022760:	e59f004c 	ldr	r0, [pc, #76]	@ 800227b4 <fileclose+0xe8>
80022764:	eb001063 	bl	800268f8 <release>
80022768:	e55b301c 	ldrb	r3, [fp, #-28]	@ 0xffffffe4
8002276c:	e3530001 	cmp	r3, #1
80022770:	1a000005 	bne	8002278c <fileclose+0xc0>
80022774:	e51b3010 	ldr	r3, [fp, #-16]
80022778:	e55b2013 	ldrb	r2, [fp, #-19]	@ 0xffffffed
8002277c:	e1a01002 	mov	r1, r2
80022780:	e1a00003 	mov	r0, r3
80022784:	eb0008e9 	bl	80024b30 <pipeclose>
80022788:	ea000007 	b	800227ac <fileclose+0xe0>
8002278c:	e55b301c 	ldrb	r3, [fp, #-28]	@ 0xffffffe4
80022790:	e3530002 	cmp	r3, #2
80022794:	1a000004 	bne	800227ac <fileclose+0xe0>
80022798:	eb000742 	bl	800244a8 <begin_trans>
8002279c:	e51b300c 	ldr	r3, [fp, #-12]
800227a0:	e1a00003 	mov	r0, r3
800227a4:	eb000319 	bl	80023410 <iput>
800227a8:	eb000752 	bl	800244f8 <commit_trans>
800227ac:	e24bd004 	sub	sp, fp, #4
800227b0:	e8bd8800 	pop	{fp, pc}
800227b4:	800acd6c 	.word	0x800acd6c
800227b8:	80029ea0 	.word	0x80029ea0

800227bc <filestat>:
800227bc:	e92d4800 	push	{fp, lr}
800227c0:	e28db004 	add	fp, sp, #4
800227c4:	e24dd008 	sub	sp, sp, #8
800227c8:	e50b0008 	str	r0, [fp, #-8]
800227cc:	e50b100c 	str	r1, [fp, #-12]
800227d0:	e51b3008 	ldr	r3, [fp, #-8]
800227d4:	e5d33000 	ldrb	r3, [r3]
800227d8:	e3530002 	cmp	r3, #2
800227dc:	1a00000e 	bne	8002281c <filestat+0x60>
800227e0:	e51b3008 	ldr	r3, [fp, #-8]
800227e4:	e5933010 	ldr	r3, [r3, #16]
800227e8:	e1a00003 	mov	r0, r3
800227ec:	eb000281 	bl	800231f8 <ilock>
800227f0:	e51b3008 	ldr	r3, [fp, #-8]
800227f4:	e5933010 	ldr	r3, [r3, #16]
800227f8:	e51b100c 	ldr	r1, [fp, #-12]
800227fc:	e1a00003 	mov	r0, r3
80022800:	eb00040a 	bl	80023830 <stati>
80022804:	e51b3008 	ldr	r3, [fp, #-8]
80022808:	e5933010 	ldr	r3, [r3, #16]
8002280c:	e1a00003 	mov	r0, r3
80022810:	eb0002dc 	bl	80023388 <iunlock>
80022814:	e3a03000 	mov	r3, #0
80022818:	ea000000 	b	80022820 <filestat+0x64>
8002281c:	e3e03000 	mvn	r3, #0
80022820:	e1a00003 	mov	r0, r3
80022824:	e24bd004 	sub	sp, fp, #4
80022828:	e8bd8800 	pop	{fp, pc}

8002282c <fileread>:
8002282c:	e92d4800 	push	{fp, lr}
80022830:	e28db004 	add	fp, sp, #4
80022834:	e24dd018 	sub	sp, sp, #24
80022838:	e50b0010 	str	r0, [fp, #-16]
8002283c:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
80022840:	e50b2018 	str	r2, [fp, #-24]	@ 0xffffffe8
80022844:	e51b3010 	ldr	r3, [fp, #-16]
80022848:	e5d33008 	ldrb	r3, [r3, #8]
8002284c:	e3530000 	cmp	r3, #0
80022850:	1a000001 	bne	8002285c <fileread+0x30>
80022854:	e3e03000 	mvn	r3, #0
80022858:	ea00002c 	b	80022910 <fileread+0xe4>
8002285c:	e51b3010 	ldr	r3, [fp, #-16]
80022860:	e5d33000 	ldrb	r3, [r3]
80022864:	e3530001 	cmp	r3, #1
80022868:	1a000007 	bne	8002288c <fileread+0x60>
8002286c:	e51b3010 	ldr	r3, [fp, #-16]
80022870:	e593300c 	ldr	r3, [r3, #12]
80022874:	e51b2018 	ldr	r2, [fp, #-24]	@ 0xffffffe8
80022878:	e51b1014 	ldr	r1, [fp, #-20]	@ 0xffffffec
8002287c:	e1a00003 	mov	r0, r3
80022880:	eb000924 	bl	80024d18 <piperead>
80022884:	e1a03000 	mov	r3, r0
80022888:	ea000020 	b	80022910 <fileread+0xe4>
8002288c:	e51b3010 	ldr	r3, [fp, #-16]
80022890:	e5d33000 	ldrb	r3, [r3]
80022894:	e3530002 	cmp	r3, #2
80022898:	1a00001a 	bne	80022908 <fileread+0xdc>
8002289c:	e51b3010 	ldr	r3, [fp, #-16]
800228a0:	e5933010 	ldr	r3, [r3, #16]
800228a4:	e1a00003 	mov	r0, r3
800228a8:	eb000252 	bl	800231f8 <ilock>
800228ac:	e51b3010 	ldr	r3, [fp, #-16]
800228b0:	e5930010 	ldr	r0, [r3, #16]
800228b4:	e51b3010 	ldr	r3, [fp, #-16]
800228b8:	e5932014 	ldr	r2, [r3, #20]
800228bc:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
800228c0:	e51b1014 	ldr	r1, [fp, #-20]	@ 0xffffffec
800228c4:	eb0003f7 	bl	800238a8 <readi>
800228c8:	e50b0008 	str	r0, [fp, #-8]
800228cc:	e51b3008 	ldr	r3, [fp, #-8]
800228d0:	e3530000 	cmp	r3, #0
800228d4:	da000005 	ble	800228f0 <fileread+0xc4>
800228d8:	e51b3010 	ldr	r3, [fp, #-16]
800228dc:	e5932014 	ldr	r2, [r3, #20]
800228e0:	e51b3008 	ldr	r3, [fp, #-8]
800228e4:	e0822003 	add	r2, r2, r3
800228e8:	e51b3010 	ldr	r3, [fp, #-16]
800228ec:	e5832014 	str	r2, [r3, #20]
800228f0:	e51b3010 	ldr	r3, [fp, #-16]
800228f4:	e5933010 	ldr	r3, [r3, #16]
800228f8:	e1a00003 	mov	r0, r3
800228fc:	eb0002a1 	bl	80023388 <iunlock>
80022900:	e51b3008 	ldr	r3, [fp, #-8]
80022904:	ea000001 	b	80022910 <fileread+0xe4>
80022908:	e59f000c 	ldr	r0, [pc, #12]	@ 8002291c <fileread+0xf0>
8002290c:	ebfffc6c 	bl	80021ac4 <panic>
80022910:	e1a00003 	mov	r0, r3
80022914:	e24bd004 	sub	sp, fp, #4
80022918:	e8bd8800 	pop	{fp, pc}
8002291c:	80029eac 	.word	0x80029eac

80022920 <filewrite>:
80022920:	e92d4800 	push	{fp, lr}
80022924:	e28db004 	add	fp, sp, #4
80022928:	e24dd020 	sub	sp, sp, #32
8002292c:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
80022930:	e50b101c 	str	r1, [fp, #-28]	@ 0xffffffe4
80022934:	e50b2020 	str	r2, [fp, #-32]	@ 0xffffffe0
80022938:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
8002293c:	e5d33009 	ldrb	r3, [r3, #9]
80022940:	e3530000 	cmp	r3, #0
80022944:	1a000001 	bne	80022950 <filewrite+0x30>
80022948:	e3e03000 	mvn	r3, #0
8002294c:	ea000058 	b	80022ab4 <filewrite+0x194>
80022950:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80022954:	e5d33000 	ldrb	r3, [r3]
80022958:	e3530001 	cmp	r3, #1
8002295c:	1a000007 	bne	80022980 <filewrite+0x60>
80022960:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80022964:	e593300c 	ldr	r3, [r3, #12]
80022968:	e51b2020 	ldr	r2, [fp, #-32]	@ 0xffffffe0
8002296c:	e51b101c 	ldr	r1, [fp, #-28]	@ 0xffffffe4
80022970:	e1a00003 	mov	r0, r3
80022974:	eb0008a0 	bl	80024bfc <pipewrite>
80022978:	e1a03000 	mov	r3, r0
8002297c:	ea00004c 	b	80022ab4 <filewrite+0x194>
80022980:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80022984:	e5d33000 	ldrb	r3, [r3]
80022988:	e3530002 	cmp	r3, #2
8002298c:	1a000046 	bne	80022aac <filewrite+0x18c>
80022990:	e3a03c06 	mov	r3, #1536	@ 0x600
80022994:	e50b3010 	str	r3, [fp, #-16]
80022998:	e3a03000 	mov	r3, #0
8002299c:	e50b3008 	str	r3, [fp, #-8]
800229a0:	ea000033 	b	80022a74 <filewrite+0x154>
800229a4:	e51b2020 	ldr	r2, [fp, #-32]	@ 0xffffffe0
800229a8:	e51b3008 	ldr	r3, [fp, #-8]
800229ac:	e0423003 	sub	r3, r2, r3
800229b0:	e50b300c 	str	r3, [fp, #-12]
800229b4:	e51b200c 	ldr	r2, [fp, #-12]
800229b8:	e51b3010 	ldr	r3, [fp, #-16]
800229bc:	e1520003 	cmp	r2, r3
800229c0:	da000001 	ble	800229cc <filewrite+0xac>
800229c4:	e51b3010 	ldr	r3, [fp, #-16]
800229c8:	e50b300c 	str	r3, [fp, #-12]
800229cc:	eb0006b5 	bl	800244a8 <begin_trans>
800229d0:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
800229d4:	e5933010 	ldr	r3, [r3, #16]
800229d8:	e1a00003 	mov	r0, r3
800229dc:	eb000205 	bl	800231f8 <ilock>
800229e0:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
800229e4:	e5930010 	ldr	r0, [r3, #16]
800229e8:	e51b3008 	ldr	r3, [fp, #-8]
800229ec:	e51b201c 	ldr	r2, [fp, #-28]	@ 0xffffffe4
800229f0:	e0821003 	add	r1, r2, r3
800229f4:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
800229f8:	e5932014 	ldr	r2, [r3, #20]
800229fc:	e51b300c 	ldr	r3, [fp, #-12]
80022a00:	eb000423 	bl	80023a94 <writei>
80022a04:	e50b0014 	str	r0, [fp, #-20]	@ 0xffffffec
80022a08:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
80022a0c:	e3530000 	cmp	r3, #0
80022a10:	da000005 	ble	80022a2c <filewrite+0x10c>
80022a14:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80022a18:	e5932014 	ldr	r2, [r3, #20]
80022a1c:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
80022a20:	e0822003 	add	r2, r2, r3
80022a24:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80022a28:	e5832014 	str	r2, [r3, #20]
80022a2c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80022a30:	e5933010 	ldr	r3, [r3, #16]
80022a34:	e1a00003 	mov	r0, r3
80022a38:	eb000252 	bl	80023388 <iunlock>
80022a3c:	eb0006ad 	bl	800244f8 <commit_trans>
80022a40:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
80022a44:	e3530000 	cmp	r3, #0
80022a48:	ba00000e 	blt	80022a88 <filewrite+0x168>
80022a4c:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
80022a50:	e51b300c 	ldr	r3, [fp, #-12]
80022a54:	e1520003 	cmp	r2, r3
80022a58:	0a000001 	beq	80022a64 <filewrite+0x144>
80022a5c:	e59f005c 	ldr	r0, [pc, #92]	@ 80022ac0 <filewrite+0x1a0>
80022a60:	ebfffc17 	bl	80021ac4 <panic>
80022a64:	e51b2008 	ldr	r2, [fp, #-8]
80022a68:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
80022a6c:	e0823003 	add	r3, r2, r3
80022a70:	e50b3008 	str	r3, [fp, #-8]
80022a74:	e51b2008 	ldr	r2, [fp, #-8]
80022a78:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
80022a7c:	e1520003 	cmp	r2, r3
80022a80:	baffffc7 	blt	800229a4 <filewrite+0x84>
80022a84:	ea000000 	b	80022a8c <filewrite+0x16c>
80022a88:	e1a00000 	nop			@ (mov r0, r0)
80022a8c:	e51b2008 	ldr	r2, [fp, #-8]
80022a90:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
80022a94:	e1520003 	cmp	r2, r3
80022a98:	1a000001 	bne	80022aa4 <filewrite+0x184>
80022a9c:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
80022aa0:	ea000003 	b	80022ab4 <filewrite+0x194>
80022aa4:	e3e03000 	mvn	r3, #0
80022aa8:	ea000001 	b	80022ab4 <filewrite+0x194>
80022aac:	e59f0010 	ldr	r0, [pc, #16]	@ 80022ac4 <filewrite+0x1a4>
80022ab0:	ebfffc03 	bl	80021ac4 <panic>
80022ab4:	e1a00003 	mov	r0, r3
80022ab8:	e24bd004 	sub	sp, fp, #4
80022abc:	e8bd8800 	pop	{fp, pc}
80022ac0:	80029eb8 	.word	0x80029eb8
80022ac4:	80029ec8 	.word	0x80029ec8

80022ac8 <readsb>:
80022ac8:	e92d4800 	push	{fp, lr}
80022acc:	e28db004 	add	fp, sp, #4
80022ad0:	e24dd010 	sub	sp, sp, #16
80022ad4:	e50b0010 	str	r0, [fp, #-16]
80022ad8:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
80022adc:	e51b3010 	ldr	r3, [fp, #-16]
80022ae0:	e3a01001 	mov	r1, #1
80022ae4:	e1a00003 	mov	r0, r3
80022ae8:	ebfff809 	bl	80020b14 <bread>
80022aec:	e50b0008 	str	r0, [fp, #-8]
80022af0:	e51b3008 	ldr	r3, [fp, #-8]
80022af4:	e2833018 	add	r3, r3, #24
80022af8:	e3a02010 	mov	r2, #16
80022afc:	e1a01003 	mov	r1, r3
80022b00:	e51b0014 	ldr	r0, [fp, #-20]	@ 0xffffffec
80022b04:	ebfff5af 	bl	800201c8 <memmove>
80022b08:	e51b0008 	ldr	r0, [fp, #-8]
80022b0c:	ebfff82a 	bl	80020bbc <brelse>
80022b10:	e1a00000 	nop			@ (mov r0, r0)
80022b14:	e24bd004 	sub	sp, fp, #4
80022b18:	e8bd8800 	pop	{fp, pc}

80022b1c <bzero>:
80022b1c:	e92d4800 	push	{fp, lr}
80022b20:	e28db004 	add	fp, sp, #4
80022b24:	e24dd010 	sub	sp, sp, #16
80022b28:	e50b0010 	str	r0, [fp, #-16]
80022b2c:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
80022b30:	e51b3010 	ldr	r3, [fp, #-16]
80022b34:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
80022b38:	e1a01002 	mov	r1, r2
80022b3c:	e1a00003 	mov	r0, r3
80022b40:	ebfff7f3 	bl	80020b14 <bread>
80022b44:	e50b0008 	str	r0, [fp, #-8]
80022b48:	e51b3008 	ldr	r3, [fp, #-8]
80022b4c:	e2833018 	add	r3, r3, #24
80022b50:	e3a02c02 	mov	r2, #512	@ 0x200
80022b54:	e3a01000 	mov	r1, #0
80022b58:	e1a00003 	mov	r0, r3
80022b5c:	ebfff527 	bl	80020000 <memset>
80022b60:	e51b0008 	ldr	r0, [fp, #-8]
80022b64:	eb00067b 	bl	80024558 <log_write>
80022b68:	e51b0008 	ldr	r0, [fp, #-8]
80022b6c:	ebfff812 	bl	80020bbc <brelse>
80022b70:	e1a00000 	nop			@ (mov r0, r0)
80022b74:	e24bd004 	sub	sp, fp, #4
80022b78:	e8bd8800 	pop	{fp, pc}

80022b7c <balloc>:
80022b7c:	e92d4800 	push	{fp, lr}
80022b80:	e28db004 	add	fp, sp, #4
80022b84:	e24dd028 	sub	sp, sp, #40	@ 0x28
80022b88:	e50b0028 	str	r0, [fp, #-40]	@ 0xffffffd8
80022b8c:	e3a03000 	mov	r3, #0
80022b90:	e50b3010 	str	r3, [fp, #-16]
80022b94:	e51b3028 	ldr	r3, [fp, #-40]	@ 0xffffffd8
80022b98:	e24b2024 	sub	r2, fp, #36	@ 0x24
80022b9c:	e1a01002 	mov	r1, r2
80022ba0:	e1a00003 	mov	r0, r3
80022ba4:	ebffffc7 	bl	80022ac8 <readsb>
80022ba8:	e3a03000 	mov	r3, #0
80022bac:	e50b3008 	str	r3, [fp, #-8]
80022bb0:	ea000059 	b	80022d1c <balloc+0x1a0>
80022bb4:	e51b3008 	ldr	r3, [fp, #-8]
80022bb8:	e2832eff 	add	r2, r3, #4080	@ 0xff0
80022bbc:	e282200f 	add	r2, r2, #15
80022bc0:	e3530000 	cmp	r3, #0
80022bc4:	b1a03002 	movlt	r3, r2
80022bc8:	a1a03003 	movge	r3, r3
80022bcc:	e1a03643 	asr	r3, r3, #12
80022bd0:	e1a02003 	mov	r2, r3
80022bd4:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
80022bd8:	e1a031a3 	lsr	r3, r3, #3
80022bdc:	e0823003 	add	r3, r2, r3
80022be0:	e2833003 	add	r3, r3, #3
80022be4:	e1a01003 	mov	r1, r3
80022be8:	e51b0028 	ldr	r0, [fp, #-40]	@ 0xffffffd8
80022bec:	ebfff7c8 	bl	80020b14 <bread>
80022bf0:	e50b0010 	str	r0, [fp, #-16]
80022bf4:	e3a03000 	mov	r3, #0
80022bf8:	e50b300c 	str	r3, [fp, #-12]
80022bfc:	ea000037 	b	80022ce0 <balloc+0x164>
80022c00:	e51b300c 	ldr	r3, [fp, #-12]
80022c04:	e2033007 	and	r3, r3, #7
80022c08:	e3a02001 	mov	r2, #1
80022c0c:	e1a03312 	lsl	r3, r2, r3
80022c10:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
80022c14:	e51b300c 	ldr	r3, [fp, #-12]
80022c18:	e2832007 	add	r2, r3, #7
80022c1c:	e3530000 	cmp	r3, #0
80022c20:	b1a03002 	movlt	r3, r2
80022c24:	a1a03003 	movge	r3, r3
80022c28:	e1a031c3 	asr	r3, r3, #3
80022c2c:	e1a02003 	mov	r2, r3
80022c30:	e51b3010 	ldr	r3, [fp, #-16]
80022c34:	e0833002 	add	r3, r3, r2
80022c38:	e5d33018 	ldrb	r3, [r3, #24]
80022c3c:	e1a02003 	mov	r2, r3
80022c40:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
80022c44:	e0033002 	and	r3, r3, r2
80022c48:	e3530000 	cmp	r3, #0
80022c4c:	1a000020 	bne	80022cd4 <balloc+0x158>
80022c50:	e51b300c 	ldr	r3, [fp, #-12]
80022c54:	e2832007 	add	r2, r3, #7
80022c58:	e3530000 	cmp	r3, #0
80022c5c:	b1a03002 	movlt	r3, r2
80022c60:	a1a03003 	movge	r3, r3
80022c64:	e1a031c3 	asr	r3, r3, #3
80022c68:	e51b2010 	ldr	r2, [fp, #-16]
80022c6c:	e0822003 	add	r2, r2, r3
80022c70:	e5d22018 	ldrb	r2, [r2, #24]
80022c74:	e6af1072 	sxtb	r1, r2
80022c78:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
80022c7c:	e6af2072 	sxtb	r2, r2
80022c80:	e1812002 	orr	r2, r1, r2
80022c84:	e6af2072 	sxtb	r2, r2
80022c88:	e6ef1072 	uxtb	r1, r2
80022c8c:	e51b2010 	ldr	r2, [fp, #-16]
80022c90:	e0823003 	add	r3, r2, r3
80022c94:	e1a02001 	mov	r2, r1
80022c98:	e5c32018 	strb	r2, [r3, #24]
80022c9c:	e51b0010 	ldr	r0, [fp, #-16]
80022ca0:	eb00062c 	bl	80024558 <log_write>
80022ca4:	e51b0010 	ldr	r0, [fp, #-16]
80022ca8:	ebfff7c3 	bl	80020bbc <brelse>
80022cac:	e51b0028 	ldr	r0, [fp, #-40]	@ 0xffffffd8
80022cb0:	e51b2008 	ldr	r2, [fp, #-8]
80022cb4:	e51b300c 	ldr	r3, [fp, #-12]
80022cb8:	e0823003 	add	r3, r2, r3
80022cbc:	e1a01003 	mov	r1, r3
80022cc0:	ebffff95 	bl	80022b1c <bzero>
80022cc4:	e51b2008 	ldr	r2, [fp, #-8]
80022cc8:	e51b300c 	ldr	r3, [fp, #-12]
80022ccc:	e0823003 	add	r3, r2, r3
80022cd0:	ea000017 	b	80022d34 <balloc+0x1b8>
80022cd4:	e51b300c 	ldr	r3, [fp, #-12]
80022cd8:	e2833001 	add	r3, r3, #1
80022cdc:	e50b300c 	str	r3, [fp, #-12]
80022ce0:	e51b300c 	ldr	r3, [fp, #-12]
80022ce4:	e3530a01 	cmp	r3, #4096	@ 0x1000
80022ce8:	aa000006 	bge	80022d08 <balloc+0x18c>
80022cec:	e51b2008 	ldr	r2, [fp, #-8]
80022cf0:	e51b300c 	ldr	r3, [fp, #-12]
80022cf4:	e0823003 	add	r3, r2, r3
80022cf8:	e1a02003 	mov	r2, r3
80022cfc:	e51b3024 	ldr	r3, [fp, #-36]	@ 0xffffffdc
80022d00:	e1520003 	cmp	r2, r3
80022d04:	3affffbd 	bcc	80022c00 <balloc+0x84>
80022d08:	e51b0010 	ldr	r0, [fp, #-16]
80022d0c:	ebfff7aa 	bl	80020bbc <brelse>
80022d10:	e51b3008 	ldr	r3, [fp, #-8]
80022d14:	e2833a01 	add	r3, r3, #4096	@ 0x1000
80022d18:	e50b3008 	str	r3, [fp, #-8]
80022d1c:	e51b2024 	ldr	r2, [fp, #-36]	@ 0xffffffdc
80022d20:	e51b3008 	ldr	r3, [fp, #-8]
80022d24:	e1520003 	cmp	r2, r3
80022d28:	8affffa1 	bhi	80022bb4 <balloc+0x38>
80022d2c:	e59f000c 	ldr	r0, [pc, #12]	@ 80022d40 <balloc+0x1c4>
80022d30:	ebfffb63 	bl	80021ac4 <panic>
80022d34:	e1a00003 	mov	r0, r3
80022d38:	e24bd004 	sub	sp, fp, #4
80022d3c:	e8bd8800 	pop	{fp, pc}
80022d40:	80029ed4 	.word	0x80029ed4

80022d44 <bfree>:
80022d44:	e92d4800 	push	{fp, lr}
80022d48:	e28db004 	add	fp, sp, #4
80022d4c:	e24dd028 	sub	sp, sp, #40	@ 0x28
80022d50:	e50b0028 	str	r0, [fp, #-40]	@ 0xffffffd8
80022d54:	e50b102c 	str	r1, [fp, #-44]	@ 0xffffffd4
80022d58:	e24b3020 	sub	r3, fp, #32
80022d5c:	e1a01003 	mov	r1, r3
80022d60:	e51b0028 	ldr	r0, [fp, #-40]	@ 0xffffffd8
80022d64:	ebffff57 	bl	80022ac8 <readsb>
80022d68:	e51b0028 	ldr	r0, [fp, #-40]	@ 0xffffffd8
80022d6c:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
80022d70:	e1a02623 	lsr	r2, r3, #12
80022d74:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80022d78:	e1a031a3 	lsr	r3, r3, #3
80022d7c:	e0823003 	add	r3, r2, r3
80022d80:	e2833003 	add	r3, r3, #3
80022d84:	e1a01003 	mov	r1, r3
80022d88:	ebfff761 	bl	80020b14 <bread>
80022d8c:	e50b0008 	str	r0, [fp, #-8]
80022d90:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
80022d94:	e1a03a03 	lsl	r3, r3, #20
80022d98:	e1a03a23 	lsr	r3, r3, #20
80022d9c:	e50b300c 	str	r3, [fp, #-12]
80022da0:	e51b300c 	ldr	r3, [fp, #-12]
80022da4:	e2033007 	and	r3, r3, #7
80022da8:	e3a02001 	mov	r2, #1
80022dac:	e1a03312 	lsl	r3, r2, r3
80022db0:	e50b3010 	str	r3, [fp, #-16]
80022db4:	e51b300c 	ldr	r3, [fp, #-12]
80022db8:	e2832007 	add	r2, r3, #7
80022dbc:	e3530000 	cmp	r3, #0
80022dc0:	b1a03002 	movlt	r3, r2
80022dc4:	a1a03003 	movge	r3, r3
80022dc8:	e1a031c3 	asr	r3, r3, #3
80022dcc:	e1a02003 	mov	r2, r3
80022dd0:	e51b3008 	ldr	r3, [fp, #-8]
80022dd4:	e0833002 	add	r3, r3, r2
80022dd8:	e5d33018 	ldrb	r3, [r3, #24]
80022ddc:	e1a02003 	mov	r2, r3
80022de0:	e51b3010 	ldr	r3, [fp, #-16]
80022de4:	e0033002 	and	r3, r3, r2
80022de8:	e3530000 	cmp	r3, #0
80022dec:	1a000001 	bne	80022df8 <bfree+0xb4>
80022df0:	e59f0070 	ldr	r0, [pc, #112]	@ 80022e68 <bfree+0x124>
80022df4:	ebfffb32 	bl	80021ac4 <panic>
80022df8:	e51b300c 	ldr	r3, [fp, #-12]
80022dfc:	e2832007 	add	r2, r3, #7
80022e00:	e3530000 	cmp	r3, #0
80022e04:	b1a03002 	movlt	r3, r2
80022e08:	a1a03003 	movge	r3, r3
80022e0c:	e1a031c3 	asr	r3, r3, #3
80022e10:	e51b2008 	ldr	r2, [fp, #-8]
80022e14:	e0822003 	add	r2, r2, r3
80022e18:	e5d22018 	ldrb	r2, [r2, #24]
80022e1c:	e6af1072 	sxtb	r1, r2
80022e20:	e51b2010 	ldr	r2, [fp, #-16]
80022e24:	e6af2072 	sxtb	r2, r2
80022e28:	e1e02002 	mvn	r2, r2
80022e2c:	e6af2072 	sxtb	r2, r2
80022e30:	e0022001 	and	r2, r2, r1
80022e34:	e6af2072 	sxtb	r2, r2
80022e38:	e6ef1072 	uxtb	r1, r2
80022e3c:	e51b2008 	ldr	r2, [fp, #-8]
80022e40:	e0823003 	add	r3, r2, r3
80022e44:	e1a02001 	mov	r2, r1
80022e48:	e5c32018 	strb	r2, [r3, #24]
80022e4c:	e51b0008 	ldr	r0, [fp, #-8]
80022e50:	eb0005c0 	bl	80024558 <log_write>
80022e54:	e51b0008 	ldr	r0, [fp, #-8]
80022e58:	ebfff757 	bl	80020bbc <brelse>
80022e5c:	e1a00000 	nop			@ (mov r0, r0)
80022e60:	e24bd004 	sub	sp, fp, #4
80022e64:	e8bd8800 	pop	{fp, pc}
80022e68:	80029eec 	.word	0x80029eec

80022e6c <iinit>:
80022e6c:	e92d4800 	push	{fp, lr}
80022e70:	e28db004 	add	fp, sp, #4
80022e74:	e59f100c 	ldr	r1, [pc, #12]	@ 80022e88 <iinit+0x1c>
80022e78:	e59f000c 	ldr	r0, [pc, #12]	@ 80022e8c <iinit+0x20>
80022e7c:	eb000e80 	bl	80026884 <initlock>
80022e80:	e1a00000 	nop			@ (mov r0, r0)
80022e84:	e8bd8800 	pop	{fp, pc}
80022e88:	80029f00 	.word	0x80029f00
80022e8c:	800ad700 	.word	0x800ad700

80022e90 <ialloc>:
80022e90:	e92d4800 	push	{fp, lr}
80022e94:	e28db004 	add	fp, sp, #4
80022e98:	e24dd028 	sub	sp, sp, #40	@ 0x28
80022e9c:	e50b0028 	str	r0, [fp, #-40]	@ 0xffffffd8
80022ea0:	e1a03001 	mov	r3, r1
80022ea4:	e14b32ba 	strh	r3, [fp, #-42]	@ 0xffffffd6
80022ea8:	e51b3028 	ldr	r3, [fp, #-40]	@ 0xffffffd8
80022eac:	e24b2020 	sub	r2, fp, #32
80022eb0:	e1a01002 	mov	r1, r2
80022eb4:	e1a00003 	mov	r0, r3
80022eb8:	ebffff02 	bl	80022ac8 <readsb>
80022ebc:	e3a03001 	mov	r3, #1
80022ec0:	e50b3008 	str	r3, [fp, #-8]
80022ec4:	ea000027 	b	80022f68 <ialloc+0xd8>
80022ec8:	e51b3008 	ldr	r3, [fp, #-8]
80022ecc:	e1a031a3 	lsr	r3, r3, #3
80022ed0:	e2833002 	add	r3, r3, #2
80022ed4:	e1a01003 	mov	r1, r3
80022ed8:	e51b0028 	ldr	r0, [fp, #-40]	@ 0xffffffd8
80022edc:	ebfff70c 	bl	80020b14 <bread>
80022ee0:	e50b000c 	str	r0, [fp, #-12]
80022ee4:	e51b300c 	ldr	r3, [fp, #-12]
80022ee8:	e2832018 	add	r2, r3, #24
80022eec:	e51b3008 	ldr	r3, [fp, #-8]
80022ef0:	e2033007 	and	r3, r3, #7
80022ef4:	e1a03303 	lsl	r3, r3, #6
80022ef8:	e0823003 	add	r3, r2, r3
80022efc:	e50b3010 	str	r3, [fp, #-16]
80022f00:	e51b3010 	ldr	r3, [fp, #-16]
80022f04:	e1d330f0 	ldrsh	r3, [r3]
80022f08:	e3530000 	cmp	r3, #0
80022f0c:	1a000010 	bne	80022f54 <ialloc+0xc4>
80022f10:	e3a02040 	mov	r2, #64	@ 0x40
80022f14:	e3a01000 	mov	r1, #0
80022f18:	e51b0010 	ldr	r0, [fp, #-16]
80022f1c:	ebfff437 	bl	80020000 <memset>
80022f20:	e51b3010 	ldr	r3, [fp, #-16]
80022f24:	e15b22ba 	ldrh	r2, [fp, #-42]	@ 0xffffffd6
80022f28:	e1c320b0 	strh	r2, [r3]
80022f2c:	e51b000c 	ldr	r0, [fp, #-12]
80022f30:	eb000588 	bl	80024558 <log_write>
80022f34:	e51b000c 	ldr	r0, [fp, #-12]
80022f38:	ebfff71f 	bl	80020bbc <brelse>
80022f3c:	e51b3008 	ldr	r3, [fp, #-8]
80022f40:	e1a01003 	mov	r1, r3
80022f44:	e51b0028 	ldr	r0, [fp, #-40]	@ 0xffffffd8
80022f48:	eb000048 	bl	80023070 <iget>
80022f4c:	e1a03000 	mov	r3, r0
80022f50:	ea00000a 	b	80022f80 <ialloc+0xf0>
80022f54:	e51b000c 	ldr	r0, [fp, #-12]
80022f58:	ebfff717 	bl	80020bbc <brelse>
80022f5c:	e51b3008 	ldr	r3, [fp, #-8]
80022f60:	e2833001 	add	r3, r3, #1
80022f64:	e50b3008 	str	r3, [fp, #-8]
80022f68:	e51b2018 	ldr	r2, [fp, #-24]	@ 0xffffffe8
80022f6c:	e51b3008 	ldr	r3, [fp, #-8]
80022f70:	e1520003 	cmp	r2, r3
80022f74:	8affffd3 	bhi	80022ec8 <ialloc+0x38>
80022f78:	e59f000c 	ldr	r0, [pc, #12]	@ 80022f8c <ialloc+0xfc>
80022f7c:	ebfffad0 	bl	80021ac4 <panic>
80022f80:	e1a00003 	mov	r0, r3
80022f84:	e24bd004 	sub	sp, fp, #4
80022f88:	e8bd8800 	pop	{fp, pc}
80022f8c:	80029f08 	.word	0x80029f08

80022f90 <iupdate>:
80022f90:	e92d4800 	push	{fp, lr}
80022f94:	e28db004 	add	fp, sp, #4
80022f98:	e24dd010 	sub	sp, sp, #16
80022f9c:	e50b0010 	str	r0, [fp, #-16]
80022fa0:	e51b3010 	ldr	r3, [fp, #-16]
80022fa4:	e5932000 	ldr	r2, [r3]
80022fa8:	e51b3010 	ldr	r3, [fp, #-16]
80022fac:	e5933004 	ldr	r3, [r3, #4]
80022fb0:	e1a031a3 	lsr	r3, r3, #3
80022fb4:	e2833002 	add	r3, r3, #2
80022fb8:	e1a01003 	mov	r1, r3
80022fbc:	e1a00002 	mov	r0, r2
80022fc0:	ebfff6d3 	bl	80020b14 <bread>
80022fc4:	e50b0008 	str	r0, [fp, #-8]
80022fc8:	e51b3008 	ldr	r3, [fp, #-8]
80022fcc:	e2832018 	add	r2, r3, #24
80022fd0:	e51b3010 	ldr	r3, [fp, #-16]
80022fd4:	e5933004 	ldr	r3, [r3, #4]
80022fd8:	e2033007 	and	r3, r3, #7
80022fdc:	e1a03303 	lsl	r3, r3, #6
80022fe0:	e0823003 	add	r3, r2, r3
80022fe4:	e50b300c 	str	r3, [fp, #-12]
80022fe8:	e51b3010 	ldr	r3, [fp, #-16]
80022fec:	e1d321f0 	ldrsh	r2, [r3, #16]
80022ff0:	e51b300c 	ldr	r3, [fp, #-12]
80022ff4:	e1c320b0 	strh	r2, [r3]
80022ff8:	e51b3010 	ldr	r3, [fp, #-16]
80022ffc:	e1d321f2 	ldrsh	r2, [r3, #18]
80023000:	e51b300c 	ldr	r3, [fp, #-12]
80023004:	e1c320b2 	strh	r2, [r3, #2]
80023008:	e51b3010 	ldr	r3, [fp, #-16]
8002300c:	e1d321f4 	ldrsh	r2, [r3, #20]
80023010:	e51b300c 	ldr	r3, [fp, #-12]
80023014:	e1c320b4 	strh	r2, [r3, #4]
80023018:	e51b3010 	ldr	r3, [fp, #-16]
8002301c:	e1d321f6 	ldrsh	r2, [r3, #22]
80023020:	e51b300c 	ldr	r3, [fp, #-12]
80023024:	e1c320b6 	strh	r2, [r3, #6]
80023028:	e51b3010 	ldr	r3, [fp, #-16]
8002302c:	e5932018 	ldr	r2, [r3, #24]
80023030:	e51b300c 	ldr	r3, [fp, #-12]
80023034:	e5832008 	str	r2, [r3, #8]
80023038:	e51b300c 	ldr	r3, [fp, #-12]
8002303c:	e283000c 	add	r0, r3, #12
80023040:	e51b3010 	ldr	r3, [fp, #-16]
80023044:	e283301c 	add	r3, r3, #28
80023048:	e3a02034 	mov	r2, #52	@ 0x34
8002304c:	e1a01003 	mov	r1, r3
80023050:	ebfff45c 	bl	800201c8 <memmove>
80023054:	e51b0008 	ldr	r0, [fp, #-8]
80023058:	eb00053e 	bl	80024558 <log_write>
8002305c:	e51b0008 	ldr	r0, [fp, #-8]
80023060:	ebfff6d5 	bl	80020bbc <brelse>
80023064:	e1a00000 	nop			@ (mov r0, r0)
80023068:	e24bd004 	sub	sp, fp, #4
8002306c:	e8bd8800 	pop	{fp, pc}

80023070 <iget>:
80023070:	e92d4800 	push	{fp, lr}
80023074:	e28db004 	add	fp, sp, #4
80023078:	e24dd010 	sub	sp, sp, #16
8002307c:	e50b0010 	str	r0, [fp, #-16]
80023080:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
80023084:	e59f0114 	ldr	r0, [pc, #276]	@ 800231a0 <iget+0x130>
80023088:	eb000e0f 	bl	800268cc <acquire>
8002308c:	e3a03000 	mov	r3, #0
80023090:	e50b300c 	str	r3, [fp, #-12]
80023094:	e59f3108 	ldr	r3, [pc, #264]	@ 800231a4 <iget+0x134>
80023098:	e50b3008 	str	r3, [fp, #-8]
8002309c:	ea000022 	b	8002312c <iget+0xbc>
800230a0:	e51b3008 	ldr	r3, [fp, #-8]
800230a4:	e5933008 	ldr	r3, [r3, #8]
800230a8:	e3530000 	cmp	r3, #0
800230ac:	da000012 	ble	800230fc <iget+0x8c>
800230b0:	e51b3008 	ldr	r3, [fp, #-8]
800230b4:	e5933000 	ldr	r3, [r3]
800230b8:	e51b2010 	ldr	r2, [fp, #-16]
800230bc:	e1520003 	cmp	r2, r3
800230c0:	1a00000d 	bne	800230fc <iget+0x8c>
800230c4:	e51b3008 	ldr	r3, [fp, #-8]
800230c8:	e5933004 	ldr	r3, [r3, #4]
800230cc:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
800230d0:	e1520003 	cmp	r2, r3
800230d4:	1a000008 	bne	800230fc <iget+0x8c>
800230d8:	e51b3008 	ldr	r3, [fp, #-8]
800230dc:	e5933008 	ldr	r3, [r3, #8]
800230e0:	e2832001 	add	r2, r3, #1
800230e4:	e51b3008 	ldr	r3, [fp, #-8]
800230e8:	e5832008 	str	r2, [r3, #8]
800230ec:	e59f00ac 	ldr	r0, [pc, #172]	@ 800231a0 <iget+0x130>
800230f0:	eb000e00 	bl	800268f8 <release>
800230f4:	e51b3008 	ldr	r3, [fp, #-8]
800230f8:	ea000025 	b	80023194 <iget+0x124>
800230fc:	e51b300c 	ldr	r3, [fp, #-12]
80023100:	e3530000 	cmp	r3, #0
80023104:	1a000005 	bne	80023120 <iget+0xb0>
80023108:	e51b3008 	ldr	r3, [fp, #-8]
8002310c:	e5933008 	ldr	r3, [r3, #8]
80023110:	e3530000 	cmp	r3, #0
80023114:	1a000001 	bne	80023120 <iget+0xb0>
80023118:	e51b3008 	ldr	r3, [fp, #-8]
8002311c:	e50b300c 	str	r3, [fp, #-12]
80023120:	e51b3008 	ldr	r3, [fp, #-8]
80023124:	e2833050 	add	r3, r3, #80	@ 0x50
80023128:	e50b3008 	str	r3, [fp, #-8]
8002312c:	e51b3008 	ldr	r3, [fp, #-8]
80023130:	e59f2070 	ldr	r2, [pc, #112]	@ 800231a8 <iget+0x138>
80023134:	e1530002 	cmp	r3, r2
80023138:	3affffd8 	bcc	800230a0 <iget+0x30>
8002313c:	e51b300c 	ldr	r3, [fp, #-12]
80023140:	e3530000 	cmp	r3, #0
80023144:	1a000001 	bne	80023150 <iget+0xe0>
80023148:	e59f005c 	ldr	r0, [pc, #92]	@ 800231ac <iget+0x13c>
8002314c:	ebfffa5c 	bl	80021ac4 <panic>
80023150:	e51b300c 	ldr	r3, [fp, #-12]
80023154:	e50b3008 	str	r3, [fp, #-8]
80023158:	e51b3008 	ldr	r3, [fp, #-8]
8002315c:	e51b2010 	ldr	r2, [fp, #-16]
80023160:	e5832000 	str	r2, [r3]
80023164:	e51b3008 	ldr	r3, [fp, #-8]
80023168:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
8002316c:	e5832004 	str	r2, [r3, #4]
80023170:	e51b3008 	ldr	r3, [fp, #-8]
80023174:	e3a02001 	mov	r2, #1
80023178:	e5832008 	str	r2, [r3, #8]
8002317c:	e51b3008 	ldr	r3, [fp, #-8]
80023180:	e3a02000 	mov	r2, #0
80023184:	e583200c 	str	r2, [r3, #12]
80023188:	e59f0010 	ldr	r0, [pc, #16]	@ 800231a0 <iget+0x130>
8002318c:	eb000dd9 	bl	800268f8 <release>
80023190:	e51b3008 	ldr	r3, [fp, #-8]
80023194:	e1a00003 	mov	r0, r3
80023198:	e24bd004 	sub	sp, fp, #4
8002319c:	e8bd8800 	pop	{fp, pc}
800231a0:	800ad700 	.word	0x800ad700
800231a4:	800ad734 	.word	0x800ad734
800231a8:	800ae6d4 	.word	0x800ae6d4
800231ac:	80029f1c 	.word	0x80029f1c

800231b0 <idup>:
800231b0:	e92d4800 	push	{fp, lr}
800231b4:	e28db004 	add	fp, sp, #4
800231b8:	e24dd008 	sub	sp, sp, #8
800231bc:	e50b0008 	str	r0, [fp, #-8]
800231c0:	e59f002c 	ldr	r0, [pc, #44]	@ 800231f4 <idup+0x44>
800231c4:	eb000dc0 	bl	800268cc <acquire>
800231c8:	e51b3008 	ldr	r3, [fp, #-8]
800231cc:	e5933008 	ldr	r3, [r3, #8]
800231d0:	e2832001 	add	r2, r3, #1
800231d4:	e51b3008 	ldr	r3, [fp, #-8]
800231d8:	e5832008 	str	r2, [r3, #8]
800231dc:	e59f0010 	ldr	r0, [pc, #16]	@ 800231f4 <idup+0x44>
800231e0:	eb000dc4 	bl	800268f8 <release>
800231e4:	e51b3008 	ldr	r3, [fp, #-8]
800231e8:	e1a00003 	mov	r0, r3
800231ec:	e24bd004 	sub	sp, fp, #4
800231f0:	e8bd8800 	pop	{fp, pc}
800231f4:	800ad700 	.word	0x800ad700

800231f8 <ilock>:
800231f8:	e92d4800 	push	{fp, lr}
800231fc:	e28db004 	add	fp, sp, #4
80023200:	e24dd010 	sub	sp, sp, #16
80023204:	e50b0010 	str	r0, [fp, #-16]
80023208:	e51b3010 	ldr	r3, [fp, #-16]
8002320c:	e3530000 	cmp	r3, #0
80023210:	0a000003 	beq	80023224 <ilock+0x2c>
80023214:	e51b3010 	ldr	r3, [fp, #-16]
80023218:	e5933008 	ldr	r3, [r3, #8]
8002321c:	e3530000 	cmp	r3, #0
80023220:	ca000001 	bgt	8002322c <ilock+0x34>
80023224:	e59f0150 	ldr	r0, [pc, #336]	@ 8002337c <ilock+0x184>
80023228:	ebfffa25 	bl	80021ac4 <panic>
8002322c:	e59f014c 	ldr	r0, [pc, #332]	@ 80023380 <ilock+0x188>
80023230:	eb000da5 	bl	800268cc <acquire>
80023234:	ea000002 	b	80023244 <ilock+0x4c>
80023238:	e59f1140 	ldr	r1, [pc, #320]	@ 80023380 <ilock+0x188>
8002323c:	e51b0010 	ldr	r0, [fp, #-16]
80023240:	eb000bce 	bl	80026180 <sleep>
80023244:	e51b3010 	ldr	r3, [fp, #-16]
80023248:	e593300c 	ldr	r3, [r3, #12]
8002324c:	e2033001 	and	r3, r3, #1
80023250:	e3530000 	cmp	r3, #0
80023254:	1afffff7 	bne	80023238 <ilock+0x40>
80023258:	e51b3010 	ldr	r3, [fp, #-16]
8002325c:	e593300c 	ldr	r3, [r3, #12]
80023260:	e3832001 	orr	r2, r3, #1
80023264:	e51b3010 	ldr	r3, [fp, #-16]
80023268:	e583200c 	str	r2, [r3, #12]
8002326c:	e59f010c 	ldr	r0, [pc, #268]	@ 80023380 <ilock+0x188>
80023270:	eb000da0 	bl	800268f8 <release>
80023274:	e51b3010 	ldr	r3, [fp, #-16]
80023278:	e593300c 	ldr	r3, [r3, #12]
8002327c:	e2033002 	and	r3, r3, #2
80023280:	e3530000 	cmp	r3, #0
80023284:	1a000039 	bne	80023370 <ilock+0x178>
80023288:	e51b3010 	ldr	r3, [fp, #-16]
8002328c:	e5932000 	ldr	r2, [r3]
80023290:	e51b3010 	ldr	r3, [fp, #-16]
80023294:	e5933004 	ldr	r3, [r3, #4]
80023298:	e1a031a3 	lsr	r3, r3, #3
8002329c:	e2833002 	add	r3, r3, #2
800232a0:	e1a01003 	mov	r1, r3
800232a4:	e1a00002 	mov	r0, r2
800232a8:	ebfff619 	bl	80020b14 <bread>
800232ac:	e50b0008 	str	r0, [fp, #-8]
800232b0:	e51b3008 	ldr	r3, [fp, #-8]
800232b4:	e2832018 	add	r2, r3, #24
800232b8:	e51b3010 	ldr	r3, [fp, #-16]
800232bc:	e5933004 	ldr	r3, [r3, #4]
800232c0:	e2033007 	and	r3, r3, #7
800232c4:	e1a03303 	lsl	r3, r3, #6
800232c8:	e0823003 	add	r3, r2, r3
800232cc:	e50b300c 	str	r3, [fp, #-12]
800232d0:	e51b300c 	ldr	r3, [fp, #-12]
800232d4:	e1d320f0 	ldrsh	r2, [r3]
800232d8:	e51b3010 	ldr	r3, [fp, #-16]
800232dc:	e1c321b0 	strh	r2, [r3, #16]
800232e0:	e51b300c 	ldr	r3, [fp, #-12]
800232e4:	e1d320f2 	ldrsh	r2, [r3, #2]
800232e8:	e51b3010 	ldr	r3, [fp, #-16]
800232ec:	e1c321b2 	strh	r2, [r3, #18]
800232f0:	e51b300c 	ldr	r3, [fp, #-12]
800232f4:	e1d320f4 	ldrsh	r2, [r3, #4]
800232f8:	e51b3010 	ldr	r3, [fp, #-16]
800232fc:	e1c321b4 	strh	r2, [r3, #20]
80023300:	e51b300c 	ldr	r3, [fp, #-12]
80023304:	e1d320f6 	ldrsh	r2, [r3, #6]
80023308:	e51b3010 	ldr	r3, [fp, #-16]
8002330c:	e1c321b6 	strh	r2, [r3, #22]
80023310:	e51b300c 	ldr	r3, [fp, #-12]
80023314:	e5932008 	ldr	r2, [r3, #8]
80023318:	e51b3010 	ldr	r3, [fp, #-16]
8002331c:	e5832018 	str	r2, [r3, #24]
80023320:	e51b3010 	ldr	r3, [fp, #-16]
80023324:	e283001c 	add	r0, r3, #28
80023328:	e51b300c 	ldr	r3, [fp, #-12]
8002332c:	e283300c 	add	r3, r3, #12
80023330:	e3a02034 	mov	r2, #52	@ 0x34
80023334:	e1a01003 	mov	r1, r3
80023338:	ebfff3a2 	bl	800201c8 <memmove>
8002333c:	e51b0008 	ldr	r0, [fp, #-8]
80023340:	ebfff61d 	bl	80020bbc <brelse>
80023344:	e51b3010 	ldr	r3, [fp, #-16]
80023348:	e593300c 	ldr	r3, [r3, #12]
8002334c:	e3832002 	orr	r2, r3, #2
80023350:	e51b3010 	ldr	r3, [fp, #-16]
80023354:	e583200c 	str	r2, [r3, #12]
80023358:	e51b3010 	ldr	r3, [fp, #-16]
8002335c:	e1d331f0 	ldrsh	r3, [r3, #16]
80023360:	e3530000 	cmp	r3, #0
80023364:	1a000001 	bne	80023370 <ilock+0x178>
80023368:	e59f0014 	ldr	r0, [pc, #20]	@ 80023384 <ilock+0x18c>
8002336c:	ebfff9d4 	bl	80021ac4 <panic>
80023370:	e1a00000 	nop			@ (mov r0, r0)
80023374:	e24bd004 	sub	sp, fp, #4
80023378:	e8bd8800 	pop	{fp, pc}
8002337c:	80029f2c 	.word	0x80029f2c
80023380:	800ad700 	.word	0x800ad700
80023384:	80029f34 	.word	0x80029f34

80023388 <iunlock>:
80023388:	e92d4800 	push	{fp, lr}
8002338c:	e28db004 	add	fp, sp, #4
80023390:	e24dd008 	sub	sp, sp, #8
80023394:	e50b0008 	str	r0, [fp, #-8]
80023398:	e51b3008 	ldr	r3, [fp, #-8]
8002339c:	e3530000 	cmp	r3, #0
800233a0:	0a000008 	beq	800233c8 <iunlock+0x40>
800233a4:	e51b3008 	ldr	r3, [fp, #-8]
800233a8:	e593300c 	ldr	r3, [r3, #12]
800233ac:	e2033001 	and	r3, r3, #1
800233b0:	e3530000 	cmp	r3, #0
800233b4:	0a000003 	beq	800233c8 <iunlock+0x40>
800233b8:	e51b3008 	ldr	r3, [fp, #-8]
800233bc:	e5933008 	ldr	r3, [r3, #8]
800233c0:	e3530000 	cmp	r3, #0
800233c4:	ca000001 	bgt	800233d0 <iunlock+0x48>
800233c8:	e59f0038 	ldr	r0, [pc, #56]	@ 80023408 <iunlock+0x80>
800233cc:	ebfff9bc 	bl	80021ac4 <panic>
800233d0:	e59f0034 	ldr	r0, [pc, #52]	@ 8002340c <iunlock+0x84>
800233d4:	eb000d3c 	bl	800268cc <acquire>
800233d8:	e51b3008 	ldr	r3, [fp, #-8]
800233dc:	e593300c 	ldr	r3, [r3, #12]
800233e0:	e3c32001 	bic	r2, r3, #1
800233e4:	e51b3008 	ldr	r3, [fp, #-8]
800233e8:	e583200c 	str	r2, [r3, #12]
800233ec:	e51b0008 	ldr	r0, [fp, #-8]
800233f0:	eb000be2 	bl	80026380 <wakeup>
800233f4:	e59f0010 	ldr	r0, [pc, #16]	@ 8002340c <iunlock+0x84>
800233f8:	eb000d3e 	bl	800268f8 <release>
800233fc:	e1a00000 	nop			@ (mov r0, r0)
80023400:	e24bd004 	sub	sp, fp, #4
80023404:	e8bd8800 	pop	{fp, pc}
80023408:	80029f44 	.word	0x80029f44
8002340c:	800ad700 	.word	0x800ad700

80023410 <iput>:
80023410:	e92d4800 	push	{fp, lr}
80023414:	e28db004 	add	fp, sp, #4
80023418:	e24dd008 	sub	sp, sp, #8
8002341c:	e50b0008 	str	r0, [fp, #-8]
80023420:	e59f00cc 	ldr	r0, [pc, #204]	@ 800234f4 <iput+0xe4>
80023424:	eb000d28 	bl	800268cc <acquire>
80023428:	e51b3008 	ldr	r3, [fp, #-8]
8002342c:	e5933008 	ldr	r3, [r3, #8]
80023430:	e3530001 	cmp	r3, #1
80023434:	1a000024 	bne	800234cc <iput+0xbc>
80023438:	e51b3008 	ldr	r3, [fp, #-8]
8002343c:	e593300c 	ldr	r3, [r3, #12]
80023440:	e2033002 	and	r3, r3, #2
80023444:	e3530000 	cmp	r3, #0
80023448:	0a00001f 	beq	800234cc <iput+0xbc>
8002344c:	e51b3008 	ldr	r3, [fp, #-8]
80023450:	e1d331f6 	ldrsh	r3, [r3, #22]
80023454:	e3530000 	cmp	r3, #0
80023458:	1a00001b 	bne	800234cc <iput+0xbc>
8002345c:	e51b3008 	ldr	r3, [fp, #-8]
80023460:	e593300c 	ldr	r3, [r3, #12]
80023464:	e2033001 	and	r3, r3, #1
80023468:	e3530000 	cmp	r3, #0
8002346c:	0a000001 	beq	80023478 <iput+0x68>
80023470:	e59f0080 	ldr	r0, [pc, #128]	@ 800234f8 <iput+0xe8>
80023474:	ebfff992 	bl	80021ac4 <panic>
80023478:	e51b3008 	ldr	r3, [fp, #-8]
8002347c:	e593300c 	ldr	r3, [r3, #12]
80023480:	e3832001 	orr	r2, r3, #1
80023484:	e51b3008 	ldr	r3, [fp, #-8]
80023488:	e583200c 	str	r2, [r3, #12]
8002348c:	e59f0060 	ldr	r0, [pc, #96]	@ 800234f4 <iput+0xe4>
80023490:	eb000d18 	bl	800268f8 <release>
80023494:	e51b0008 	ldr	r0, [fp, #-8]
80023498:	eb00007f 	bl	8002369c <itrunc>
8002349c:	e51b3008 	ldr	r3, [fp, #-8]
800234a0:	e3a02000 	mov	r2, #0
800234a4:	e1c321b0 	strh	r2, [r3, #16]
800234a8:	e51b0008 	ldr	r0, [fp, #-8]
800234ac:	ebfffeb7 	bl	80022f90 <iupdate>
800234b0:	e59f003c 	ldr	r0, [pc, #60]	@ 800234f4 <iput+0xe4>
800234b4:	eb000d04 	bl	800268cc <acquire>
800234b8:	e51b3008 	ldr	r3, [fp, #-8]
800234bc:	e3a02000 	mov	r2, #0
800234c0:	e583200c 	str	r2, [r3, #12]
800234c4:	e51b0008 	ldr	r0, [fp, #-8]
800234c8:	eb000bac 	bl	80026380 <wakeup>
800234cc:	e51b3008 	ldr	r3, [fp, #-8]
800234d0:	e5933008 	ldr	r3, [r3, #8]
800234d4:	e2432001 	sub	r2, r3, #1
800234d8:	e51b3008 	ldr	r3, [fp, #-8]
800234dc:	e5832008 	str	r2, [r3, #8]
800234e0:	e59f000c 	ldr	r0, [pc, #12]	@ 800234f4 <iput+0xe4>
800234e4:	eb000d03 	bl	800268f8 <release>
800234e8:	e1a00000 	nop			@ (mov r0, r0)
800234ec:	e24bd004 	sub	sp, fp, #4
800234f0:	e8bd8800 	pop	{fp, pc}
800234f4:	800ad700 	.word	0x800ad700
800234f8:	80029f4c 	.word	0x80029f4c

800234fc <iunlockput>:
800234fc:	e92d4800 	push	{fp, lr}
80023500:	e28db004 	add	fp, sp, #4
80023504:	e24dd008 	sub	sp, sp, #8
80023508:	e50b0008 	str	r0, [fp, #-8]
8002350c:	e51b0008 	ldr	r0, [fp, #-8]
80023510:	ebffff9c 	bl	80023388 <iunlock>
80023514:	e51b0008 	ldr	r0, [fp, #-8]
80023518:	ebffffbc 	bl	80023410 <iput>
8002351c:	e1a00000 	nop			@ (mov r0, r0)
80023520:	e24bd004 	sub	sp, fp, #4
80023524:	e8bd8800 	pop	{fp, pc}

80023528 <bmap>:
80023528:	e92d4800 	push	{fp, lr}
8002352c:	e28db004 	add	fp, sp, #4
80023530:	e24dd018 	sub	sp, sp, #24
80023534:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
80023538:	e50b101c 	str	r1, [fp, #-28]	@ 0xffffffe4
8002353c:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
80023540:	e353000b 	cmp	r3, #11
80023544:	8a000017 	bhi	800235a8 <bmap+0x80>
80023548:	e51b2018 	ldr	r2, [fp, #-24]	@ 0xffffffe8
8002354c:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
80023550:	e2833006 	add	r3, r3, #6
80023554:	e1a03103 	lsl	r3, r3, #2
80023558:	e0823003 	add	r3, r2, r3
8002355c:	e5933004 	ldr	r3, [r3, #4]
80023560:	e50b3008 	str	r3, [fp, #-8]
80023564:	e51b3008 	ldr	r3, [fp, #-8]
80023568:	e3530000 	cmp	r3, #0
8002356c:	1a00000b 	bne	800235a0 <bmap+0x78>
80023570:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80023574:	e5933000 	ldr	r3, [r3]
80023578:	e1a00003 	mov	r0, r3
8002357c:	ebfffd7e 	bl	80022b7c <balloc>
80023580:	e50b0008 	str	r0, [fp, #-8]
80023584:	e51b2018 	ldr	r2, [fp, #-24]	@ 0xffffffe8
80023588:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
8002358c:	e2833006 	add	r3, r3, #6
80023590:	e1a03103 	lsl	r3, r3, #2
80023594:	e0823003 	add	r3, r2, r3
80023598:	e51b2008 	ldr	r2, [fp, #-8]
8002359c:	e5832004 	str	r2, [r3, #4]
800235a0:	e51b3008 	ldr	r3, [fp, #-8]
800235a4:	ea000038 	b	8002368c <bmap+0x164>
800235a8:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
800235ac:	e243300c 	sub	r3, r3, #12
800235b0:	e50b301c 	str	r3, [fp, #-28]	@ 0xffffffe4
800235b4:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
800235b8:	e353007f 	cmp	r3, #127	@ 0x7f
800235bc:	8a000030 	bhi	80023684 <bmap+0x15c>
800235c0:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
800235c4:	e593304c 	ldr	r3, [r3, #76]	@ 0x4c
800235c8:	e50b3008 	str	r3, [fp, #-8]
800235cc:	e51b3008 	ldr	r3, [fp, #-8]
800235d0:	e3530000 	cmp	r3, #0
800235d4:	1a000007 	bne	800235f8 <bmap+0xd0>
800235d8:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
800235dc:	e5933000 	ldr	r3, [r3]
800235e0:	e1a00003 	mov	r0, r3
800235e4:	ebfffd64 	bl	80022b7c <balloc>
800235e8:	e50b0008 	str	r0, [fp, #-8]
800235ec:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
800235f0:	e51b2008 	ldr	r2, [fp, #-8]
800235f4:	e583204c 	str	r2, [r3, #76]	@ 0x4c
800235f8:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
800235fc:	e5933000 	ldr	r3, [r3]
80023600:	e51b1008 	ldr	r1, [fp, #-8]
80023604:	e1a00003 	mov	r0, r3
80023608:	ebfff541 	bl	80020b14 <bread>
8002360c:	e50b000c 	str	r0, [fp, #-12]
80023610:	e51b300c 	ldr	r3, [fp, #-12]
80023614:	e2833018 	add	r3, r3, #24
80023618:	e50b3010 	str	r3, [fp, #-16]
8002361c:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
80023620:	e1a03103 	lsl	r3, r3, #2
80023624:	e51b2010 	ldr	r2, [fp, #-16]
80023628:	e0823003 	add	r3, r2, r3
8002362c:	e5933000 	ldr	r3, [r3]
80023630:	e50b3008 	str	r3, [fp, #-8]
80023634:	e51b3008 	ldr	r3, [fp, #-8]
80023638:	e3530000 	cmp	r3, #0
8002363c:	1a00000c 	bne	80023674 <bmap+0x14c>
80023640:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80023644:	e5933000 	ldr	r3, [r3]
80023648:	e1a00003 	mov	r0, r3
8002364c:	ebfffd4a 	bl	80022b7c <balloc>
80023650:	e50b0008 	str	r0, [fp, #-8]
80023654:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
80023658:	e1a03103 	lsl	r3, r3, #2
8002365c:	e51b2010 	ldr	r2, [fp, #-16]
80023660:	e0823003 	add	r3, r2, r3
80023664:	e51b2008 	ldr	r2, [fp, #-8]
80023668:	e5832000 	str	r2, [r3]
8002366c:	e51b000c 	ldr	r0, [fp, #-12]
80023670:	eb0003b8 	bl	80024558 <log_write>
80023674:	e51b000c 	ldr	r0, [fp, #-12]
80023678:	ebfff54f 	bl	80020bbc <brelse>
8002367c:	e51b3008 	ldr	r3, [fp, #-8]
80023680:	ea000001 	b	8002368c <bmap+0x164>
80023684:	e59f000c 	ldr	r0, [pc, #12]	@ 80023698 <bmap+0x170>
80023688:	ebfff90d 	bl	80021ac4 <panic>
8002368c:	e1a00003 	mov	r0, r3
80023690:	e24bd004 	sub	sp, fp, #4
80023694:	e8bd8800 	pop	{fp, pc}
80023698:	80029f58 	.word	0x80029f58

8002369c <itrunc>:
8002369c:	e92d4800 	push	{fp, lr}
800236a0:	e28db004 	add	fp, sp, #4
800236a4:	e24dd018 	sub	sp, sp, #24
800236a8:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
800236ac:	e3a03000 	mov	r3, #0
800236b0:	e50b3008 	str	r3, [fp, #-8]
800236b4:	ea00001c 	b	8002372c <itrunc+0x90>
800236b8:	e51b2018 	ldr	r2, [fp, #-24]	@ 0xffffffe8
800236bc:	e51b3008 	ldr	r3, [fp, #-8]
800236c0:	e2833006 	add	r3, r3, #6
800236c4:	e1a03103 	lsl	r3, r3, #2
800236c8:	e0823003 	add	r3, r2, r3
800236cc:	e5933004 	ldr	r3, [r3, #4]
800236d0:	e3530000 	cmp	r3, #0
800236d4:	0a000011 	beq	80023720 <itrunc+0x84>
800236d8:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
800236dc:	e5933000 	ldr	r3, [r3]
800236e0:	e1a00003 	mov	r0, r3
800236e4:	e51b2018 	ldr	r2, [fp, #-24]	@ 0xffffffe8
800236e8:	e51b3008 	ldr	r3, [fp, #-8]
800236ec:	e2833006 	add	r3, r3, #6
800236f0:	e1a03103 	lsl	r3, r3, #2
800236f4:	e0823003 	add	r3, r2, r3
800236f8:	e5933004 	ldr	r3, [r3, #4]
800236fc:	e1a01003 	mov	r1, r3
80023700:	ebfffd8f 	bl	80022d44 <bfree>
80023704:	e51b2018 	ldr	r2, [fp, #-24]	@ 0xffffffe8
80023708:	e51b3008 	ldr	r3, [fp, #-8]
8002370c:	e2833006 	add	r3, r3, #6
80023710:	e1a03103 	lsl	r3, r3, #2
80023714:	e0823003 	add	r3, r2, r3
80023718:	e3a02000 	mov	r2, #0
8002371c:	e5832004 	str	r2, [r3, #4]
80023720:	e51b3008 	ldr	r3, [fp, #-8]
80023724:	e2833001 	add	r3, r3, #1
80023728:	e50b3008 	str	r3, [fp, #-8]
8002372c:	e51b3008 	ldr	r3, [fp, #-8]
80023730:	e353000b 	cmp	r3, #11
80023734:	daffffdf 	ble	800236b8 <itrunc+0x1c>
80023738:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
8002373c:	e593304c 	ldr	r3, [r3, #76]	@ 0x4c
80023740:	e3530000 	cmp	r3, #0
80023744:	0a000031 	beq	80023810 <itrunc+0x174>
80023748:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
8002374c:	e5932000 	ldr	r2, [r3]
80023750:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80023754:	e593304c 	ldr	r3, [r3, #76]	@ 0x4c
80023758:	e1a01003 	mov	r1, r3
8002375c:	e1a00002 	mov	r0, r2
80023760:	ebfff4eb 	bl	80020b14 <bread>
80023764:	e50b0010 	str	r0, [fp, #-16]
80023768:	e51b3010 	ldr	r3, [fp, #-16]
8002376c:	e2833018 	add	r3, r3, #24
80023770:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
80023774:	e3a03000 	mov	r3, #0
80023778:	e50b300c 	str	r3, [fp, #-12]
8002377c:	ea000013 	b	800237d0 <itrunc+0x134>
80023780:	e51b300c 	ldr	r3, [fp, #-12]
80023784:	e1a03103 	lsl	r3, r3, #2
80023788:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
8002378c:	e0823003 	add	r3, r2, r3
80023790:	e5933000 	ldr	r3, [r3]
80023794:	e3530000 	cmp	r3, #0
80023798:	0a000009 	beq	800237c4 <itrunc+0x128>
8002379c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
800237a0:	e5933000 	ldr	r3, [r3]
800237a4:	e1a00003 	mov	r0, r3
800237a8:	e51b300c 	ldr	r3, [fp, #-12]
800237ac:	e1a03103 	lsl	r3, r3, #2
800237b0:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
800237b4:	e0823003 	add	r3, r2, r3
800237b8:	e5933000 	ldr	r3, [r3]
800237bc:	e1a01003 	mov	r1, r3
800237c0:	ebfffd5f 	bl	80022d44 <bfree>
800237c4:	e51b300c 	ldr	r3, [fp, #-12]
800237c8:	e2833001 	add	r3, r3, #1
800237cc:	e50b300c 	str	r3, [fp, #-12]
800237d0:	e51b300c 	ldr	r3, [fp, #-12]
800237d4:	e353007f 	cmp	r3, #127	@ 0x7f
800237d8:	9affffe8 	bls	80023780 <itrunc+0xe4>
800237dc:	e51b0010 	ldr	r0, [fp, #-16]
800237e0:	ebfff4f5 	bl	80020bbc <brelse>
800237e4:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
800237e8:	e5933000 	ldr	r3, [r3]
800237ec:	e1a02003 	mov	r2, r3
800237f0:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
800237f4:	e593304c 	ldr	r3, [r3, #76]	@ 0x4c
800237f8:	e1a01003 	mov	r1, r3
800237fc:	e1a00002 	mov	r0, r2
80023800:	ebfffd4f 	bl	80022d44 <bfree>
80023804:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80023808:	e3a02000 	mov	r2, #0
8002380c:	e583204c 	str	r2, [r3, #76]	@ 0x4c
80023810:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80023814:	e3a02000 	mov	r2, #0
80023818:	e5832018 	str	r2, [r3, #24]
8002381c:	e51b0018 	ldr	r0, [fp, #-24]	@ 0xffffffe8
80023820:	ebfffdda 	bl	80022f90 <iupdate>
80023824:	e1a00000 	nop			@ (mov r0, r0)
80023828:	e24bd004 	sub	sp, fp, #4
8002382c:	e8bd8800 	pop	{fp, pc}

80023830 <stati>:
80023830:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
80023834:	e28db000 	add	fp, sp, #0
80023838:	e24dd00c 	sub	sp, sp, #12
8002383c:	e50b0008 	str	r0, [fp, #-8]
80023840:	e50b100c 	str	r1, [fp, #-12]
80023844:	e51b3008 	ldr	r3, [fp, #-8]
80023848:	e5933000 	ldr	r3, [r3]
8002384c:	e1a02003 	mov	r2, r3
80023850:	e51b300c 	ldr	r3, [fp, #-12]
80023854:	e5832004 	str	r2, [r3, #4]
80023858:	e51b3008 	ldr	r3, [fp, #-8]
8002385c:	e5932004 	ldr	r2, [r3, #4]
80023860:	e51b300c 	ldr	r3, [fp, #-12]
80023864:	e5832008 	str	r2, [r3, #8]
80023868:	e51b3008 	ldr	r3, [fp, #-8]
8002386c:	e1d321f0 	ldrsh	r2, [r3, #16]
80023870:	e51b300c 	ldr	r3, [fp, #-12]
80023874:	e1c320b0 	strh	r2, [r3]
80023878:	e51b3008 	ldr	r3, [fp, #-8]
8002387c:	e1d321f6 	ldrsh	r2, [r3, #22]
80023880:	e51b300c 	ldr	r3, [fp, #-12]
80023884:	e1c320bc 	strh	r2, [r3, #12]
80023888:	e51b3008 	ldr	r3, [fp, #-8]
8002388c:	e5932018 	ldr	r2, [r3, #24]
80023890:	e51b300c 	ldr	r3, [fp, #-12]
80023894:	e5832010 	str	r2, [r3, #16]
80023898:	e1a00000 	nop			@ (mov r0, r0)
8002389c:	e28bd000 	add	sp, fp, #0
800238a0:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
800238a4:	e12fff1e 	bx	lr

800238a8 <readi>:
800238a8:	e92d4810 	push	{r4, fp, lr}
800238ac:	e28db008 	add	fp, sp, #8
800238b0:	e24dd024 	sub	sp, sp, #36	@ 0x24
800238b4:	e50b0020 	str	r0, [fp, #-32]	@ 0xffffffe0
800238b8:	e50b1024 	str	r1, [fp, #-36]	@ 0xffffffdc
800238bc:	e50b2028 	str	r2, [fp, #-40]	@ 0xffffffd8
800238c0:	e50b302c 	str	r3, [fp, #-44]	@ 0xffffffd4
800238c4:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
800238c8:	e1d331f0 	ldrsh	r3, [r3, #16]
800238cc:	e3530003 	cmp	r3, #3
800238d0:	1a00001b 	bne	80023944 <readi+0x9c>
800238d4:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
800238d8:	e1d331f2 	ldrsh	r3, [r3, #18]
800238dc:	e3530000 	cmp	r3, #0
800238e0:	ba00000a 	blt	80023910 <readi+0x68>
800238e4:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
800238e8:	e1d331f2 	ldrsh	r3, [r3, #18]
800238ec:	e3530009 	cmp	r3, #9
800238f0:	ca000006 	bgt	80023910 <readi+0x68>
800238f4:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
800238f8:	e1d331f2 	ldrsh	r3, [r3, #18]
800238fc:	e1a02003 	mov	r2, r3
80023900:	e59f3188 	ldr	r3, [pc, #392]	@ 80023a90 <readi+0x1e8>
80023904:	e7933182 	ldr	r3, [r3, r2, lsl #3]
80023908:	e3530000 	cmp	r3, #0
8002390c:	1a000001 	bne	80023918 <readi+0x70>
80023910:	e3e03000 	mvn	r3, #0
80023914:	ea00005a 	b	80023a84 <readi+0x1dc>
80023918:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
8002391c:	e1d331f2 	ldrsh	r3, [r3, #18]
80023920:	e1a02003 	mov	r2, r3
80023924:	e59f3164 	ldr	r3, [pc, #356]	@ 80023a90 <readi+0x1e8>
80023928:	e7933182 	ldr	r3, [r3, r2, lsl #3]
8002392c:	e51b202c 	ldr	r2, [fp, #-44]	@ 0xffffffd4
80023930:	e51b1024 	ldr	r1, [fp, #-36]	@ 0xffffffdc
80023934:	e51b0020 	ldr	r0, [fp, #-32]	@ 0xffffffe0
80023938:	e12fff33 	blx	r3
8002393c:	e1a03000 	mov	r3, r0
80023940:	ea00004f 	b	80023a84 <readi+0x1dc>
80023944:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
80023948:	e5933018 	ldr	r3, [r3, #24]
8002394c:	e51b2028 	ldr	r2, [fp, #-40]	@ 0xffffffd8
80023950:	e1520003 	cmp	r2, r3
80023954:	8a000005 	bhi	80023970 <readi+0xc8>
80023958:	e51b2028 	ldr	r2, [fp, #-40]	@ 0xffffffd8
8002395c:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
80023960:	e0823003 	add	r3, r2, r3
80023964:	e51b2028 	ldr	r2, [fp, #-40]	@ 0xffffffd8
80023968:	e1520003 	cmp	r2, r3
8002396c:	9a000001 	bls	80023978 <readi+0xd0>
80023970:	e3e03000 	mvn	r3, #0
80023974:	ea000042 	b	80023a84 <readi+0x1dc>
80023978:	e51b2028 	ldr	r2, [fp, #-40]	@ 0xffffffd8
8002397c:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
80023980:	e0822003 	add	r2, r2, r3
80023984:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
80023988:	e5933018 	ldr	r3, [r3, #24]
8002398c:	e1520003 	cmp	r2, r3
80023990:	9a000004 	bls	800239a8 <readi+0x100>
80023994:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
80023998:	e5932018 	ldr	r2, [r3, #24]
8002399c:	e51b3028 	ldr	r3, [fp, #-40]	@ 0xffffffd8
800239a0:	e0423003 	sub	r3, r2, r3
800239a4:	e50b302c 	str	r3, [fp, #-44]	@ 0xffffffd4
800239a8:	e3a03000 	mov	r3, #0
800239ac:	e50b3010 	str	r3, [fp, #-16]
800239b0:	ea00002e 	b	80023a70 <readi+0x1c8>
800239b4:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
800239b8:	e5934000 	ldr	r4, [r3]
800239bc:	e51b3028 	ldr	r3, [fp, #-40]	@ 0xffffffd8
800239c0:	e1a034a3 	lsr	r3, r3, #9
800239c4:	e1a01003 	mov	r1, r3
800239c8:	e51b0020 	ldr	r0, [fp, #-32]	@ 0xffffffe0
800239cc:	ebfffed5 	bl	80023528 <bmap>
800239d0:	e1a03000 	mov	r3, r0
800239d4:	e1a01003 	mov	r1, r3
800239d8:	e1a00004 	mov	r0, r4
800239dc:	ebfff44c 	bl	80020b14 <bread>
800239e0:	e50b0014 	str	r0, [fp, #-20]	@ 0xffffffec
800239e4:	e51b3028 	ldr	r3, [fp, #-40]	@ 0xffffffd8
800239e8:	e1a03b83 	lsl	r3, r3, #23
800239ec:	e1a03ba3 	lsr	r3, r3, #23
800239f0:	e2632c02 	rsb	r2, r3, #512	@ 0x200
800239f4:	e51b102c 	ldr	r1, [fp, #-44]	@ 0xffffffd4
800239f8:	e51b3010 	ldr	r3, [fp, #-16]
800239fc:	e0413003 	sub	r3, r1, r3
80023a00:	e1520003 	cmp	r2, r3
80023a04:	31a03002 	movcc	r3, r2
80023a08:	21a03003 	movcs	r3, r3
80023a0c:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
80023a10:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
80023a14:	e2832018 	add	r2, r3, #24
80023a18:	e51b3028 	ldr	r3, [fp, #-40]	@ 0xffffffd8
80023a1c:	e1a03b83 	lsl	r3, r3, #23
80023a20:	e1a03ba3 	lsr	r3, r3, #23
80023a24:	e0823003 	add	r3, r2, r3
80023a28:	e51b2018 	ldr	r2, [fp, #-24]	@ 0xffffffe8
80023a2c:	e1a01003 	mov	r1, r3
80023a30:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
80023a34:	ebfff1e3 	bl	800201c8 <memmove>
80023a38:	e51b0014 	ldr	r0, [fp, #-20]	@ 0xffffffec
80023a3c:	ebfff45e 	bl	80020bbc <brelse>
80023a40:	e51b2010 	ldr	r2, [fp, #-16]
80023a44:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80023a48:	e0823003 	add	r3, r2, r3
80023a4c:	e50b3010 	str	r3, [fp, #-16]
80023a50:	e51b2028 	ldr	r2, [fp, #-40]	@ 0xffffffd8
80023a54:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80023a58:	e0823003 	add	r3, r2, r3
80023a5c:	e50b3028 	str	r3, [fp, #-40]	@ 0xffffffd8
80023a60:	e51b2024 	ldr	r2, [fp, #-36]	@ 0xffffffdc
80023a64:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80023a68:	e0823003 	add	r3, r2, r3
80023a6c:	e50b3024 	str	r3, [fp, #-36]	@ 0xffffffdc
80023a70:	e51b2010 	ldr	r2, [fp, #-16]
80023a74:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
80023a78:	e1520003 	cmp	r2, r3
80023a7c:	3affffcc 	bcc	800239b4 <readi+0x10c>
80023a80:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
80023a84:	e1a00003 	mov	r0, r3
80023a88:	e24bd008 	sub	sp, fp, #8
80023a8c:	e8bd8810 	pop	{r4, fp, pc}
80023a90:	800acd1c 	.word	0x800acd1c

80023a94 <writei>:
80023a94:	e92d4810 	push	{r4, fp, lr}
80023a98:	e28db008 	add	fp, sp, #8
80023a9c:	e24dd024 	sub	sp, sp, #36	@ 0x24
80023aa0:	e50b0020 	str	r0, [fp, #-32]	@ 0xffffffe0
80023aa4:	e50b1024 	str	r1, [fp, #-36]	@ 0xffffffdc
80023aa8:	e50b2028 	str	r2, [fp, #-40]	@ 0xffffffd8
80023aac:	e50b302c 	str	r3, [fp, #-44]	@ 0xffffffd4
80023ab0:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
80023ab4:	e1d331f0 	ldrsh	r3, [r3, #16]
80023ab8:	e3530003 	cmp	r3, #3
80023abc:	1a00001d 	bne	80023b38 <writei+0xa4>
80023ac0:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
80023ac4:	e1d331f2 	ldrsh	r3, [r3, #18]
80023ac8:	e3530000 	cmp	r3, #0
80023acc:	ba00000b 	blt	80023b00 <writei+0x6c>
80023ad0:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
80023ad4:	e1d331f2 	ldrsh	r3, [r3, #18]
80023ad8:	e3530009 	cmp	r3, #9
80023adc:	ca000007 	bgt	80023b00 <writei+0x6c>
80023ae0:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
80023ae4:	e1d331f2 	ldrsh	r3, [r3, #18]
80023ae8:	e59f21bc 	ldr	r2, [pc, #444]	@ 80023cac <writei+0x218>
80023aec:	e1a03183 	lsl	r3, r3, #3
80023af0:	e0823003 	add	r3, r2, r3
80023af4:	e5933004 	ldr	r3, [r3, #4]
80023af8:	e3530000 	cmp	r3, #0
80023afc:	1a000001 	bne	80023b08 <writei+0x74>
80023b00:	e3e03000 	mvn	r3, #0
80023b04:	ea000065 	b	80023ca0 <writei+0x20c>
80023b08:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
80023b0c:	e1d331f2 	ldrsh	r3, [r3, #18]
80023b10:	e59f2194 	ldr	r2, [pc, #404]	@ 80023cac <writei+0x218>
80023b14:	e1a03183 	lsl	r3, r3, #3
80023b18:	e0823003 	add	r3, r2, r3
80023b1c:	e5933004 	ldr	r3, [r3, #4]
80023b20:	e51b202c 	ldr	r2, [fp, #-44]	@ 0xffffffd4
80023b24:	e51b1024 	ldr	r1, [fp, #-36]	@ 0xffffffdc
80023b28:	e51b0020 	ldr	r0, [fp, #-32]	@ 0xffffffe0
80023b2c:	e12fff33 	blx	r3
80023b30:	e1a03000 	mov	r3, r0
80023b34:	ea000059 	b	80023ca0 <writei+0x20c>
80023b38:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
80023b3c:	e5933018 	ldr	r3, [r3, #24]
80023b40:	e51b2028 	ldr	r2, [fp, #-40]	@ 0xffffffd8
80023b44:	e1520003 	cmp	r2, r3
80023b48:	8a000005 	bhi	80023b64 <writei+0xd0>
80023b4c:	e51b2028 	ldr	r2, [fp, #-40]	@ 0xffffffd8
80023b50:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
80023b54:	e0823003 	add	r3, r2, r3
80023b58:	e51b2028 	ldr	r2, [fp, #-40]	@ 0xffffffd8
80023b5c:	e1520003 	cmp	r2, r3
80023b60:	9a000001 	bls	80023b6c <writei+0xd8>
80023b64:	e3e03000 	mvn	r3, #0
80023b68:	ea00004c 	b	80023ca0 <writei+0x20c>
80023b6c:	e51b2028 	ldr	r2, [fp, #-40]	@ 0xffffffd8
80023b70:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
80023b74:	e0823003 	add	r3, r2, r3
80023b78:	e3530b46 	cmp	r3, #71680	@ 0x11800
80023b7c:	9a000001 	bls	80023b88 <writei+0xf4>
80023b80:	e3e03000 	mvn	r3, #0
80023b84:	ea000045 	b	80023ca0 <writei+0x20c>
80023b88:	e3a03000 	mov	r3, #0
80023b8c:	e50b3010 	str	r3, [fp, #-16]
80023b90:	ea000030 	b	80023c58 <writei+0x1c4>
80023b94:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
80023b98:	e5934000 	ldr	r4, [r3]
80023b9c:	e51b3028 	ldr	r3, [fp, #-40]	@ 0xffffffd8
80023ba0:	e1a034a3 	lsr	r3, r3, #9
80023ba4:	e1a01003 	mov	r1, r3
80023ba8:	e51b0020 	ldr	r0, [fp, #-32]	@ 0xffffffe0
80023bac:	ebfffe5d 	bl	80023528 <bmap>
80023bb0:	e1a03000 	mov	r3, r0
80023bb4:	e1a01003 	mov	r1, r3
80023bb8:	e1a00004 	mov	r0, r4
80023bbc:	ebfff3d4 	bl	80020b14 <bread>
80023bc0:	e50b0014 	str	r0, [fp, #-20]	@ 0xffffffec
80023bc4:	e51b3028 	ldr	r3, [fp, #-40]	@ 0xffffffd8
80023bc8:	e1a03b83 	lsl	r3, r3, #23
80023bcc:	e1a03ba3 	lsr	r3, r3, #23
80023bd0:	e2632c02 	rsb	r2, r3, #512	@ 0x200
80023bd4:	e51b102c 	ldr	r1, [fp, #-44]	@ 0xffffffd4
80023bd8:	e51b3010 	ldr	r3, [fp, #-16]
80023bdc:	e0413003 	sub	r3, r1, r3
80023be0:	e1520003 	cmp	r2, r3
80023be4:	31a03002 	movcc	r3, r2
80023be8:	21a03003 	movcs	r3, r3
80023bec:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
80023bf0:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
80023bf4:	e2832018 	add	r2, r3, #24
80023bf8:	e51b3028 	ldr	r3, [fp, #-40]	@ 0xffffffd8
80023bfc:	e1a03b83 	lsl	r3, r3, #23
80023c00:	e1a03ba3 	lsr	r3, r3, #23
80023c04:	e0823003 	add	r3, r2, r3
80023c08:	e51b2018 	ldr	r2, [fp, #-24]	@ 0xffffffe8
80023c0c:	e51b1024 	ldr	r1, [fp, #-36]	@ 0xffffffdc
80023c10:	e1a00003 	mov	r0, r3
80023c14:	ebfff16b 	bl	800201c8 <memmove>
80023c18:	e51b0014 	ldr	r0, [fp, #-20]	@ 0xffffffec
80023c1c:	eb00024d 	bl	80024558 <log_write>
80023c20:	e51b0014 	ldr	r0, [fp, #-20]	@ 0xffffffec
80023c24:	ebfff3e4 	bl	80020bbc <brelse>
80023c28:	e51b2010 	ldr	r2, [fp, #-16]
80023c2c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80023c30:	e0823003 	add	r3, r2, r3
80023c34:	e50b3010 	str	r3, [fp, #-16]
80023c38:	e51b2028 	ldr	r2, [fp, #-40]	@ 0xffffffd8
80023c3c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80023c40:	e0823003 	add	r3, r2, r3
80023c44:	e50b3028 	str	r3, [fp, #-40]	@ 0xffffffd8
80023c48:	e51b2024 	ldr	r2, [fp, #-36]	@ 0xffffffdc
80023c4c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80023c50:	e0823003 	add	r3, r2, r3
80023c54:	e50b3024 	str	r3, [fp, #-36]	@ 0xffffffdc
80023c58:	e51b2010 	ldr	r2, [fp, #-16]
80023c5c:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
80023c60:	e1520003 	cmp	r2, r3
80023c64:	3affffca 	bcc	80023b94 <writei+0x100>
80023c68:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
80023c6c:	e3530000 	cmp	r3, #0
80023c70:	0a000009 	beq	80023c9c <writei+0x208>
80023c74:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
80023c78:	e5933018 	ldr	r3, [r3, #24]
80023c7c:	e51b2028 	ldr	r2, [fp, #-40]	@ 0xffffffd8
80023c80:	e1520003 	cmp	r2, r3
80023c84:	9a000004 	bls	80023c9c <writei+0x208>
80023c88:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
80023c8c:	e51b2028 	ldr	r2, [fp, #-40]	@ 0xffffffd8
80023c90:	e5832018 	str	r2, [r3, #24]
80023c94:	e51b0020 	ldr	r0, [fp, #-32]	@ 0xffffffe0
80023c98:	ebfffcbc 	bl	80022f90 <iupdate>
80023c9c:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
80023ca0:	e1a00003 	mov	r0, r3
80023ca4:	e24bd008 	sub	sp, fp, #8
80023ca8:	e8bd8810 	pop	{r4, fp, pc}
80023cac:	800acd1c 	.word	0x800acd1c

80023cb0 <namecmp>:
80023cb0:	e92d4800 	push	{fp, lr}
80023cb4:	e28db004 	add	fp, sp, #4
80023cb8:	e24dd008 	sub	sp, sp, #8
80023cbc:	e50b0008 	str	r0, [fp, #-8]
80023cc0:	e50b100c 	str	r1, [fp, #-12]
80023cc4:	e3a0200e 	mov	r2, #14
80023cc8:	e51b100c 	ldr	r1, [fp, #-12]
80023ccc:	e51b0008 	ldr	r0, [fp, #-8]
80023cd0:	ebfff189 	bl	800202fc <strncmp>
80023cd4:	e1a03000 	mov	r3, r0
80023cd8:	e1a00003 	mov	r0, r3
80023cdc:	e24bd004 	sub	sp, fp, #4
80023ce0:	e8bd8800 	pop	{fp, pc}

80023ce4 <dirlookup>:
80023ce4:	e92d4800 	push	{fp, lr}
80023ce8:	e28db004 	add	fp, sp, #4
80023cec:	e24dd028 	sub	sp, sp, #40	@ 0x28
80023cf0:	e50b0020 	str	r0, [fp, #-32]	@ 0xffffffe0
80023cf4:	e50b1024 	str	r1, [fp, #-36]	@ 0xffffffdc
80023cf8:	e50b2028 	str	r2, [fp, #-40]	@ 0xffffffd8
80023cfc:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
80023d00:	e1d331f0 	ldrsh	r3, [r3, #16]
80023d04:	e3530001 	cmp	r3, #1
80023d08:	0a000001 	beq	80023d14 <dirlookup+0x30>
80023d0c:	e59f00d0 	ldr	r0, [pc, #208]	@ 80023de4 <dirlookup+0x100>
80023d10:	ebfff76b 	bl	80021ac4 <panic>
80023d14:	e3a03000 	mov	r3, #0
80023d18:	e50b3008 	str	r3, [fp, #-8]
80023d1c:	ea000027 	b	80023dc0 <dirlookup+0xdc>
80023d20:	e24b101c 	sub	r1, fp, #28
80023d24:	e3a03010 	mov	r3, #16
80023d28:	e51b2008 	ldr	r2, [fp, #-8]
80023d2c:	e51b0020 	ldr	r0, [fp, #-32]	@ 0xffffffe0
80023d30:	ebfffedc 	bl	800238a8 <readi>
80023d34:	e1a03000 	mov	r3, r0
80023d38:	e3530010 	cmp	r3, #16
80023d3c:	0a000001 	beq	80023d48 <dirlookup+0x64>
80023d40:	e59f00a0 	ldr	r0, [pc, #160]	@ 80023de8 <dirlookup+0x104>
80023d44:	ebfff75e 	bl	80021ac4 <panic>
80023d48:	e15b31bc 	ldrh	r3, [fp, #-28]	@ 0xffffffe4
80023d4c:	e3530000 	cmp	r3, #0
80023d50:	0a000016 	beq	80023db0 <dirlookup+0xcc>
80023d54:	e24b301c 	sub	r3, fp, #28
80023d58:	e2833002 	add	r3, r3, #2
80023d5c:	e1a01003 	mov	r1, r3
80023d60:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
80023d64:	ebffffd1 	bl	80023cb0 <namecmp>
80023d68:	e1a03000 	mov	r3, r0
80023d6c:	e3530000 	cmp	r3, #0
80023d70:	1a00000f 	bne	80023db4 <dirlookup+0xd0>
80023d74:	e51b3028 	ldr	r3, [fp, #-40]	@ 0xffffffd8
80023d78:	e3530000 	cmp	r3, #0
80023d7c:	0a000002 	beq	80023d8c <dirlookup+0xa8>
80023d80:	e51b3028 	ldr	r3, [fp, #-40]	@ 0xffffffd8
80023d84:	e51b2008 	ldr	r2, [fp, #-8]
80023d88:	e5832000 	str	r2, [r3]
80023d8c:	e15b31bc 	ldrh	r3, [fp, #-28]	@ 0xffffffe4
80023d90:	e50b300c 	str	r3, [fp, #-12]
80023d94:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
80023d98:	e5933000 	ldr	r3, [r3]
80023d9c:	e51b100c 	ldr	r1, [fp, #-12]
80023da0:	e1a00003 	mov	r0, r3
80023da4:	ebfffcb1 	bl	80023070 <iget>
80023da8:	e1a03000 	mov	r3, r0
80023dac:	ea000009 	b	80023dd8 <dirlookup+0xf4>
80023db0:	e1a00000 	nop			@ (mov r0, r0)
80023db4:	e51b3008 	ldr	r3, [fp, #-8]
80023db8:	e2833010 	add	r3, r3, #16
80023dbc:	e50b3008 	str	r3, [fp, #-8]
80023dc0:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
80023dc4:	e5933018 	ldr	r3, [r3, #24]
80023dc8:	e51b2008 	ldr	r2, [fp, #-8]
80023dcc:	e1520003 	cmp	r2, r3
80023dd0:	3affffd2 	bcc	80023d20 <dirlookup+0x3c>
80023dd4:	e3a03000 	mov	r3, #0
80023dd8:	e1a00003 	mov	r0, r3
80023ddc:	e24bd004 	sub	sp, fp, #4
80023de0:	e8bd8800 	pop	{fp, pc}
80023de4:	80029f6c 	.word	0x80029f6c
80023de8:	80029f80 	.word	0x80029f80

80023dec <dirlink>:
80023dec:	e92d4800 	push	{fp, lr}
80023df0:	e28db004 	add	fp, sp, #4
80023df4:	e24dd028 	sub	sp, sp, #40	@ 0x28
80023df8:	e50b0020 	str	r0, [fp, #-32]	@ 0xffffffe0
80023dfc:	e50b1024 	str	r1, [fp, #-36]	@ 0xffffffdc
80023e00:	e50b2028 	str	r2, [fp, #-40]	@ 0xffffffd8
80023e04:	e3a02000 	mov	r2, #0
80023e08:	e51b1024 	ldr	r1, [fp, #-36]	@ 0xffffffdc
80023e0c:	e51b0020 	ldr	r0, [fp, #-32]	@ 0xffffffe0
80023e10:	ebffffb3 	bl	80023ce4 <dirlookup>
80023e14:	e50b000c 	str	r0, [fp, #-12]
80023e18:	e51b300c 	ldr	r3, [fp, #-12]
80023e1c:	e3530000 	cmp	r3, #0
80023e20:	0a000003 	beq	80023e34 <dirlink+0x48>
80023e24:	e51b000c 	ldr	r0, [fp, #-12]
80023e28:	ebfffd78 	bl	80023410 <iput>
80023e2c:	e3e03000 	mvn	r3, #0
80023e30:	ea00002d 	b	80023eec <dirlink+0x100>
80023e34:	e3a03000 	mov	r3, #0
80023e38:	e50b3008 	str	r3, [fp, #-8]
80023e3c:	ea00000f 	b	80023e80 <dirlink+0x94>
80023e40:	e51b2008 	ldr	r2, [fp, #-8]
80023e44:	e24b101c 	sub	r1, fp, #28
80023e48:	e3a03010 	mov	r3, #16
80023e4c:	e51b0020 	ldr	r0, [fp, #-32]	@ 0xffffffe0
80023e50:	ebfffe94 	bl	800238a8 <readi>
80023e54:	e1a03000 	mov	r3, r0
80023e58:	e3530010 	cmp	r3, #16
80023e5c:	0a000001 	beq	80023e68 <dirlink+0x7c>
80023e60:	e59f0090 	ldr	r0, [pc, #144]	@ 80023ef8 <dirlink+0x10c>
80023e64:	ebfff716 	bl	80021ac4 <panic>
80023e68:	e15b31bc 	ldrh	r3, [fp, #-28]	@ 0xffffffe4
80023e6c:	e3530000 	cmp	r3, #0
80023e70:	0a000008 	beq	80023e98 <dirlink+0xac>
80023e74:	e51b3008 	ldr	r3, [fp, #-8]
80023e78:	e2833010 	add	r3, r3, #16
80023e7c:	e50b3008 	str	r3, [fp, #-8]
80023e80:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
80023e84:	e5932018 	ldr	r2, [r3, #24]
80023e88:	e51b3008 	ldr	r3, [fp, #-8]
80023e8c:	e1520003 	cmp	r2, r3
80023e90:	8affffea 	bhi	80023e40 <dirlink+0x54>
80023e94:	ea000000 	b	80023e9c <dirlink+0xb0>
80023e98:	e1a00000 	nop			@ (mov r0, r0)
80023e9c:	e24b301c 	sub	r3, fp, #28
80023ea0:	e2833002 	add	r3, r3, #2
80023ea4:	e3a0200e 	mov	r2, #14
80023ea8:	e51b1024 	ldr	r1, [fp, #-36]	@ 0xffffffdc
80023eac:	e1a00003 	mov	r0, r3
80023eb0:	ebfff13d 	bl	800203ac <strncpy>
80023eb4:	e51b3028 	ldr	r3, [fp, #-40]	@ 0xffffffd8
80023eb8:	e6ff3073 	uxth	r3, r3
80023ebc:	e14b31bc 	strh	r3, [fp, #-28]	@ 0xffffffe4
80023ec0:	e51b2008 	ldr	r2, [fp, #-8]
80023ec4:	e24b101c 	sub	r1, fp, #28
80023ec8:	e3a03010 	mov	r3, #16
80023ecc:	e51b0020 	ldr	r0, [fp, #-32]	@ 0xffffffe0
80023ed0:	ebfffeef 	bl	80023a94 <writei>
80023ed4:	e1a03000 	mov	r3, r0
80023ed8:	e3530010 	cmp	r3, #16
80023edc:	0a000001 	beq	80023ee8 <dirlink+0xfc>
80023ee0:	e59f0014 	ldr	r0, [pc, #20]	@ 80023efc <dirlink+0x110>
80023ee4:	ebfff6f6 	bl	80021ac4 <panic>
80023ee8:	e3a03000 	mov	r3, #0
80023eec:	e1a00003 	mov	r0, r3
80023ef0:	e24bd004 	sub	sp, fp, #4
80023ef4:	e8bd8800 	pop	{fp, pc}
80023ef8:	80029f80 	.word	0x80029f80
80023efc:	80029f90 	.word	0x80029f90

80023f00 <skipelem>:
80023f00:	e92d4800 	push	{fp, lr}
80023f04:	e28db004 	add	fp, sp, #4
80023f08:	e24dd010 	sub	sp, sp, #16
80023f0c:	e50b0010 	str	r0, [fp, #-16]
80023f10:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
80023f14:	ea000002 	b	80023f24 <skipelem+0x24>
80023f18:	e51b3010 	ldr	r3, [fp, #-16]
80023f1c:	e2833001 	add	r3, r3, #1
80023f20:	e50b3010 	str	r3, [fp, #-16]
80023f24:	e51b3010 	ldr	r3, [fp, #-16]
80023f28:	e5d33000 	ldrb	r3, [r3]
80023f2c:	e353002f 	cmp	r3, #47	@ 0x2f
80023f30:	0afffff8 	beq	80023f18 <skipelem+0x18>
80023f34:	e51b3010 	ldr	r3, [fp, #-16]
80023f38:	e5d33000 	ldrb	r3, [r3]
80023f3c:	e3530000 	cmp	r3, #0
80023f40:	1a000001 	bne	80023f4c <skipelem+0x4c>
80023f44:	e3a03000 	mov	r3, #0
80023f48:	ea00002c 	b	80024000 <skipelem+0x100>
80023f4c:	e51b3010 	ldr	r3, [fp, #-16]
80023f50:	e50b3008 	str	r3, [fp, #-8]
80023f54:	ea000002 	b	80023f64 <skipelem+0x64>
80023f58:	e51b3010 	ldr	r3, [fp, #-16]
80023f5c:	e2833001 	add	r3, r3, #1
80023f60:	e50b3010 	str	r3, [fp, #-16]
80023f64:	e51b3010 	ldr	r3, [fp, #-16]
80023f68:	e5d33000 	ldrb	r3, [r3]
80023f6c:	e353002f 	cmp	r3, #47	@ 0x2f
80023f70:	0a000003 	beq	80023f84 <skipelem+0x84>
80023f74:	e51b3010 	ldr	r3, [fp, #-16]
80023f78:	e5d33000 	ldrb	r3, [r3]
80023f7c:	e3530000 	cmp	r3, #0
80023f80:	1afffff4 	bne	80023f58 <skipelem+0x58>
80023f84:	e51b2010 	ldr	r2, [fp, #-16]
80023f88:	e51b3008 	ldr	r3, [fp, #-8]
80023f8c:	e0423003 	sub	r3, r2, r3
80023f90:	e50b300c 	str	r3, [fp, #-12]
80023f94:	e51b300c 	ldr	r3, [fp, #-12]
80023f98:	e353000d 	cmp	r3, #13
80023f9c:	da000004 	ble	80023fb4 <skipelem+0xb4>
80023fa0:	e3a0200e 	mov	r2, #14
80023fa4:	e51b1008 	ldr	r1, [fp, #-8]
80023fa8:	e51b0014 	ldr	r0, [fp, #-20]	@ 0xffffffec
80023fac:	ebfff085 	bl	800201c8 <memmove>
80023fb0:	ea00000d 	b	80023fec <skipelem+0xec>
80023fb4:	e51b300c 	ldr	r3, [fp, #-12]
80023fb8:	e1a02003 	mov	r2, r3
80023fbc:	e51b1008 	ldr	r1, [fp, #-8]
80023fc0:	e51b0014 	ldr	r0, [fp, #-20]	@ 0xffffffec
80023fc4:	ebfff07f 	bl	800201c8 <memmove>
80023fc8:	e51b300c 	ldr	r3, [fp, #-12]
80023fcc:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
80023fd0:	e0823003 	add	r3, r2, r3
80023fd4:	e3a02000 	mov	r2, #0
80023fd8:	e5c32000 	strb	r2, [r3]
80023fdc:	ea000002 	b	80023fec <skipelem+0xec>
80023fe0:	e51b3010 	ldr	r3, [fp, #-16]
80023fe4:	e2833001 	add	r3, r3, #1
80023fe8:	e50b3010 	str	r3, [fp, #-16]
80023fec:	e51b3010 	ldr	r3, [fp, #-16]
80023ff0:	e5d33000 	ldrb	r3, [r3]
80023ff4:	e353002f 	cmp	r3, #47	@ 0x2f
80023ff8:	0afffff8 	beq	80023fe0 <skipelem+0xe0>
80023ffc:	e51b3010 	ldr	r3, [fp, #-16]
80024000:	e1a00003 	mov	r0, r3
80024004:	e24bd004 	sub	sp, fp, #4
80024008:	e8bd8800 	pop	{fp, pc}

8002400c <namex>:
8002400c:	e92d4800 	push	{fp, lr}
80024010:	e28db004 	add	fp, sp, #4
80024014:	e24dd018 	sub	sp, sp, #24
80024018:	e50b0010 	str	r0, [fp, #-16]
8002401c:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
80024020:	e50b2018 	str	r2, [fp, #-24]	@ 0xffffffe8
80024024:	e51b3010 	ldr	r3, [fp, #-16]
80024028:	e5d33000 	ldrb	r3, [r3]
8002402c:	e353002f 	cmp	r3, #47	@ 0x2f
80024030:	1a000004 	bne	80024048 <namex+0x3c>
80024034:	e3a01001 	mov	r1, #1
80024038:	e3a00001 	mov	r0, #1
8002403c:	ebfffc0b 	bl	80023070 <iget>
80024040:	e50b0008 	str	r0, [fp, #-8]
80024044:	ea00002b 	b	800240f8 <namex+0xec>
80024048:	e59f30f0 	ldr	r3, [pc, #240]	@ 80024140 <namex+0x134>
8002404c:	e5933000 	ldr	r3, [r3]
80024050:	e5933068 	ldr	r3, [r3, #104]	@ 0x68
80024054:	e1a00003 	mov	r0, r3
80024058:	ebfffc54 	bl	800231b0 <idup>
8002405c:	e50b0008 	str	r0, [fp, #-8]
80024060:	ea000024 	b	800240f8 <namex+0xec>
80024064:	e51b0008 	ldr	r0, [fp, #-8]
80024068:	ebfffc62 	bl	800231f8 <ilock>
8002406c:	e51b3008 	ldr	r3, [fp, #-8]
80024070:	e1d331f0 	ldrsh	r3, [r3, #16]
80024074:	e3530001 	cmp	r3, #1
80024078:	0a000003 	beq	8002408c <namex+0x80>
8002407c:	e51b0008 	ldr	r0, [fp, #-8]
80024080:	ebfffd1d 	bl	800234fc <iunlockput>
80024084:	e3a03000 	mov	r3, #0
80024088:	ea000029 	b	80024134 <namex+0x128>
8002408c:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
80024090:	e3530000 	cmp	r3, #0
80024094:	0a000007 	beq	800240b8 <namex+0xac>
80024098:	e51b3010 	ldr	r3, [fp, #-16]
8002409c:	e5d33000 	ldrb	r3, [r3]
800240a0:	e3530000 	cmp	r3, #0
800240a4:	1a000003 	bne	800240b8 <namex+0xac>
800240a8:	e51b0008 	ldr	r0, [fp, #-8]
800240ac:	ebfffcb5 	bl	80023388 <iunlock>
800240b0:	e51b3008 	ldr	r3, [fp, #-8]
800240b4:	ea00001e 	b	80024134 <namex+0x128>
800240b8:	e3a02000 	mov	r2, #0
800240bc:	e51b1018 	ldr	r1, [fp, #-24]	@ 0xffffffe8
800240c0:	e51b0008 	ldr	r0, [fp, #-8]
800240c4:	ebffff06 	bl	80023ce4 <dirlookup>
800240c8:	e50b000c 	str	r0, [fp, #-12]
800240cc:	e51b300c 	ldr	r3, [fp, #-12]
800240d0:	e3530000 	cmp	r3, #0
800240d4:	1a000003 	bne	800240e8 <namex+0xdc>
800240d8:	e51b0008 	ldr	r0, [fp, #-8]
800240dc:	ebfffd06 	bl	800234fc <iunlockput>
800240e0:	e3a03000 	mov	r3, #0
800240e4:	ea000012 	b	80024134 <namex+0x128>
800240e8:	e51b0008 	ldr	r0, [fp, #-8]
800240ec:	ebfffd02 	bl	800234fc <iunlockput>
800240f0:	e51b300c 	ldr	r3, [fp, #-12]
800240f4:	e50b3008 	str	r3, [fp, #-8]
800240f8:	e51b1018 	ldr	r1, [fp, #-24]	@ 0xffffffe8
800240fc:	e51b0010 	ldr	r0, [fp, #-16]
80024100:	ebffff7e 	bl	80023f00 <skipelem>
80024104:	e50b0010 	str	r0, [fp, #-16]
80024108:	e51b3010 	ldr	r3, [fp, #-16]
8002410c:	e3530000 	cmp	r3, #0
80024110:	1affffd3 	bne	80024064 <namex+0x58>
80024114:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
80024118:	e3530000 	cmp	r3, #0
8002411c:	0a000003 	beq	80024130 <namex+0x124>
80024120:	e51b0008 	ldr	r0, [fp, #-8]
80024124:	ebfffcb9 	bl	80023410 <iput>
80024128:	e3a03000 	mov	r3, #0
8002412c:	ea000000 	b	80024134 <namex+0x128>
80024130:	e51b3008 	ldr	r3, [fp, #-8]
80024134:	e1a00003 	mov	r0, r3
80024138:	e24bd004 	sub	sp, fp, #4
8002413c:	e8bd8800 	pop	{fp, pc}
80024140:	800b0e9c 	.word	0x800b0e9c

80024144 <namei>:
80024144:	e92d4800 	push	{fp, lr}
80024148:	e28db004 	add	fp, sp, #4
8002414c:	e24dd018 	sub	sp, sp, #24
80024150:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
80024154:	e24b3014 	sub	r3, fp, #20
80024158:	e1a02003 	mov	r2, r3
8002415c:	e3a01000 	mov	r1, #0
80024160:	e51b0018 	ldr	r0, [fp, #-24]	@ 0xffffffe8
80024164:	ebffffa8 	bl	8002400c <namex>
80024168:	e1a03000 	mov	r3, r0
8002416c:	e1a00003 	mov	r0, r3
80024170:	e24bd004 	sub	sp, fp, #4
80024174:	e8bd8800 	pop	{fp, pc}

80024178 <nameiparent>:
80024178:	e92d4800 	push	{fp, lr}
8002417c:	e28db004 	add	fp, sp, #4
80024180:	e24dd008 	sub	sp, sp, #8
80024184:	e50b0008 	str	r0, [fp, #-8]
80024188:	e50b100c 	str	r1, [fp, #-12]
8002418c:	e51b200c 	ldr	r2, [fp, #-12]
80024190:	e3a01001 	mov	r1, #1
80024194:	e51b0008 	ldr	r0, [fp, #-8]
80024198:	ebffff9b 	bl	8002400c <namex>
8002419c:	e1a03000 	mov	r3, r0
800241a0:	e1a00003 	mov	r0, r3
800241a4:	e24bd004 	sub	sp, fp, #4
800241a8:	e8bd8800 	pop	{fp, pc}

800241ac <initlog>:
800241ac:	e92d4800 	push	{fp, lr}
800241b0:	e28db004 	add	fp, sp, #4
800241b4:	e24dd010 	sub	sp, sp, #16
800241b8:	e59f1058 	ldr	r1, [pc, #88]	@ 80024218 <initlog+0x6c>
800241bc:	e59f0058 	ldr	r0, [pc, #88]	@ 8002421c <initlog+0x70>
800241c0:	eb0009af 	bl	80026884 <initlock>
800241c4:	e24b3014 	sub	r3, fp, #20
800241c8:	e1a01003 	mov	r1, r3
800241cc:	e3a00001 	mov	r0, #1
800241d0:	ebfffa3c 	bl	80022ac8 <readsb>
800241d4:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
800241d8:	e51b3008 	ldr	r3, [fp, #-8]
800241dc:	e0423003 	sub	r3, r2, r3
800241e0:	e1a02003 	mov	r2, r3
800241e4:	e59f3030 	ldr	r3, [pc, #48]	@ 8002421c <initlog+0x70>
800241e8:	e5832034 	str	r2, [r3, #52]	@ 0x34
800241ec:	e51b3008 	ldr	r3, [fp, #-8]
800241f0:	e1a02003 	mov	r2, r3
800241f4:	e59f3020 	ldr	r3, [pc, #32]	@ 8002421c <initlog+0x70>
800241f8:	e5832038 	str	r2, [r3, #56]	@ 0x38
800241fc:	e59f3018 	ldr	r3, [pc, #24]	@ 8002421c <initlog+0x70>
80024200:	e3a02001 	mov	r2, #1
80024204:	e5832040 	str	r2, [r3, #64]	@ 0x40
80024208:	eb00009b 	bl	8002447c <recover_from_log>
8002420c:	e1a00000 	nop			@ (mov r0, r0)
80024210:	e24bd004 	sub	sp, fp, #4
80024214:	e8bd8800 	pop	{fp, pc}
80024218:	80029f98 	.word	0x80029f98
8002421c:	800ae6d4 	.word	0x800ae6d4

80024220 <install_trans>:
80024220:	e92d4800 	push	{fp, lr}
80024224:	e28db004 	add	fp, sp, #4
80024228:	e24dd010 	sub	sp, sp, #16
8002422c:	e3a03000 	mov	r3, #0
80024230:	e50b3008 	str	r3, [fp, #-8]
80024234:	ea000026 	b	800242d4 <install_trans+0xb4>
80024238:	e59f30b8 	ldr	r3, [pc, #184]	@ 800242f8 <install_trans+0xd8>
8002423c:	e5933040 	ldr	r3, [r3, #64]	@ 0x40
80024240:	e1a00003 	mov	r0, r3
80024244:	e59f30ac 	ldr	r3, [pc, #172]	@ 800242f8 <install_trans+0xd8>
80024248:	e5932034 	ldr	r2, [r3, #52]	@ 0x34
8002424c:	e51b3008 	ldr	r3, [fp, #-8]
80024250:	e0823003 	add	r3, r2, r3
80024254:	e2833001 	add	r3, r3, #1
80024258:	e1a01003 	mov	r1, r3
8002425c:	ebfff22c 	bl	80020b14 <bread>
80024260:	e50b000c 	str	r0, [fp, #-12]
80024264:	e59f308c 	ldr	r3, [pc, #140]	@ 800242f8 <install_trans+0xd8>
80024268:	e5933040 	ldr	r3, [r3, #64]	@ 0x40
8002426c:	e1a00003 	mov	r0, r3
80024270:	e59f2080 	ldr	r2, [pc, #128]	@ 800242f8 <install_trans+0xd8>
80024274:	e51b3008 	ldr	r3, [fp, #-8]
80024278:	e2833010 	add	r3, r3, #16
8002427c:	e1a03103 	lsl	r3, r3, #2
80024280:	e0823003 	add	r3, r2, r3
80024284:	e5933008 	ldr	r3, [r3, #8]
80024288:	e1a01003 	mov	r1, r3
8002428c:	ebfff220 	bl	80020b14 <bread>
80024290:	e50b0010 	str	r0, [fp, #-16]
80024294:	e51b3010 	ldr	r3, [fp, #-16]
80024298:	e2830018 	add	r0, r3, #24
8002429c:	e51b300c 	ldr	r3, [fp, #-12]
800242a0:	e2833018 	add	r3, r3, #24
800242a4:	e3a02c02 	mov	r2, #512	@ 0x200
800242a8:	e1a01003 	mov	r1, r3
800242ac:	ebffefc5 	bl	800201c8 <memmove>
800242b0:	e51b0010 	ldr	r0, [fp, #-16]
800242b4:	ebfff22a 	bl	80020b64 <bwrite>
800242b8:	e51b000c 	ldr	r0, [fp, #-12]
800242bc:	ebfff23e 	bl	80020bbc <brelse>
800242c0:	e51b0010 	ldr	r0, [fp, #-16]
800242c4:	ebfff23c 	bl	80020bbc <brelse>
800242c8:	e51b3008 	ldr	r3, [fp, #-8]
800242cc:	e2833001 	add	r3, r3, #1
800242d0:	e50b3008 	str	r3, [fp, #-8]
800242d4:	e59f301c 	ldr	r3, [pc, #28]	@ 800242f8 <install_trans+0xd8>
800242d8:	e5933044 	ldr	r3, [r3, #68]	@ 0x44
800242dc:	e51b2008 	ldr	r2, [fp, #-8]
800242e0:	e1520003 	cmp	r2, r3
800242e4:	baffffd3 	blt	80024238 <install_trans+0x18>
800242e8:	e1a00000 	nop			@ (mov r0, r0)
800242ec:	e1a00000 	nop			@ (mov r0, r0)
800242f0:	e24bd004 	sub	sp, fp, #4
800242f4:	e8bd8800 	pop	{fp, pc}
800242f8:	800ae6d4 	.word	0x800ae6d4

800242fc <read_head>:
800242fc:	e92d4800 	push	{fp, lr}
80024300:	e28db004 	add	fp, sp, #4
80024304:	e24dd010 	sub	sp, sp, #16
80024308:	e59f30a4 	ldr	r3, [pc, #164]	@ 800243b4 <read_head+0xb8>
8002430c:	e5933040 	ldr	r3, [r3, #64]	@ 0x40
80024310:	e1a02003 	mov	r2, r3
80024314:	e59f3098 	ldr	r3, [pc, #152]	@ 800243b4 <read_head+0xb8>
80024318:	e5933034 	ldr	r3, [r3, #52]	@ 0x34
8002431c:	e1a01003 	mov	r1, r3
80024320:	e1a00002 	mov	r0, r2
80024324:	ebfff1fa 	bl	80020b14 <bread>
80024328:	e50b000c 	str	r0, [fp, #-12]
8002432c:	e51b300c 	ldr	r3, [fp, #-12]
80024330:	e2833018 	add	r3, r3, #24
80024334:	e50b3010 	str	r3, [fp, #-16]
80024338:	e51b3010 	ldr	r3, [fp, #-16]
8002433c:	e5933000 	ldr	r3, [r3]
80024340:	e59f206c 	ldr	r2, [pc, #108]	@ 800243b4 <read_head+0xb8>
80024344:	e5823044 	str	r3, [r2, #68]	@ 0x44
80024348:	e3a03000 	mov	r3, #0
8002434c:	e50b3008 	str	r3, [fp, #-8]
80024350:	ea00000d 	b	8002438c <read_head+0x90>
80024354:	e51b2010 	ldr	r2, [fp, #-16]
80024358:	e51b3008 	ldr	r3, [fp, #-8]
8002435c:	e1a03103 	lsl	r3, r3, #2
80024360:	e0823003 	add	r3, r2, r3
80024364:	e5932004 	ldr	r2, [r3, #4]
80024368:	e59f1044 	ldr	r1, [pc, #68]	@ 800243b4 <read_head+0xb8>
8002436c:	e51b3008 	ldr	r3, [fp, #-8]
80024370:	e2833010 	add	r3, r3, #16
80024374:	e1a03103 	lsl	r3, r3, #2
80024378:	e0813003 	add	r3, r1, r3
8002437c:	e5832008 	str	r2, [r3, #8]
80024380:	e51b3008 	ldr	r3, [fp, #-8]
80024384:	e2833001 	add	r3, r3, #1
80024388:	e50b3008 	str	r3, [fp, #-8]
8002438c:	e59f3020 	ldr	r3, [pc, #32]	@ 800243b4 <read_head+0xb8>
80024390:	e5933044 	ldr	r3, [r3, #68]	@ 0x44
80024394:	e51b2008 	ldr	r2, [fp, #-8]
80024398:	e1520003 	cmp	r2, r3
8002439c:	baffffec 	blt	80024354 <read_head+0x58>
800243a0:	e51b000c 	ldr	r0, [fp, #-12]
800243a4:	ebfff204 	bl	80020bbc <brelse>
800243a8:	e1a00000 	nop			@ (mov r0, r0)
800243ac:	e24bd004 	sub	sp, fp, #4
800243b0:	e8bd8800 	pop	{fp, pc}
800243b4:	800ae6d4 	.word	0x800ae6d4

800243b8 <write_head>:
800243b8:	e92d4800 	push	{fp, lr}
800243bc:	e28db004 	add	fp, sp, #4
800243c0:	e24dd010 	sub	sp, sp, #16
800243c4:	e59f30ac 	ldr	r3, [pc, #172]	@ 80024478 <write_head+0xc0>
800243c8:	e5933040 	ldr	r3, [r3, #64]	@ 0x40
800243cc:	e1a02003 	mov	r2, r3
800243d0:	e59f30a0 	ldr	r3, [pc, #160]	@ 80024478 <write_head+0xc0>
800243d4:	e5933034 	ldr	r3, [r3, #52]	@ 0x34
800243d8:	e1a01003 	mov	r1, r3
800243dc:	e1a00002 	mov	r0, r2
800243e0:	ebfff1cb 	bl	80020b14 <bread>
800243e4:	e50b000c 	str	r0, [fp, #-12]
800243e8:	e51b300c 	ldr	r3, [fp, #-12]
800243ec:	e2833018 	add	r3, r3, #24
800243f0:	e50b3010 	str	r3, [fp, #-16]
800243f4:	e59f307c 	ldr	r3, [pc, #124]	@ 80024478 <write_head+0xc0>
800243f8:	e5932044 	ldr	r2, [r3, #68]	@ 0x44
800243fc:	e51b3010 	ldr	r3, [fp, #-16]
80024400:	e5832000 	str	r2, [r3]
80024404:	e3a03000 	mov	r3, #0
80024408:	e50b3008 	str	r3, [fp, #-8]
8002440c:	ea00000d 	b	80024448 <write_head+0x90>
80024410:	e59f2060 	ldr	r2, [pc, #96]	@ 80024478 <write_head+0xc0>
80024414:	e51b3008 	ldr	r3, [fp, #-8]
80024418:	e2833010 	add	r3, r3, #16
8002441c:	e1a03103 	lsl	r3, r3, #2
80024420:	e0823003 	add	r3, r2, r3
80024424:	e5932008 	ldr	r2, [r3, #8]
80024428:	e51b1010 	ldr	r1, [fp, #-16]
8002442c:	e51b3008 	ldr	r3, [fp, #-8]
80024430:	e1a03103 	lsl	r3, r3, #2
80024434:	e0813003 	add	r3, r1, r3
80024438:	e5832004 	str	r2, [r3, #4]
8002443c:	e51b3008 	ldr	r3, [fp, #-8]
80024440:	e2833001 	add	r3, r3, #1
80024444:	e50b3008 	str	r3, [fp, #-8]
80024448:	e59f3028 	ldr	r3, [pc, #40]	@ 80024478 <write_head+0xc0>
8002444c:	e5933044 	ldr	r3, [r3, #68]	@ 0x44
80024450:	e51b2008 	ldr	r2, [fp, #-8]
80024454:	e1520003 	cmp	r2, r3
80024458:	baffffec 	blt	80024410 <write_head+0x58>
8002445c:	e51b000c 	ldr	r0, [fp, #-12]
80024460:	ebfff1bf 	bl	80020b64 <bwrite>
80024464:	e51b000c 	ldr	r0, [fp, #-12]
80024468:	ebfff1d3 	bl	80020bbc <brelse>
8002446c:	e1a00000 	nop			@ (mov r0, r0)
80024470:	e24bd004 	sub	sp, fp, #4
80024474:	e8bd8800 	pop	{fp, pc}
80024478:	800ae6d4 	.word	0x800ae6d4

8002447c <recover_from_log>:
8002447c:	e92d4800 	push	{fp, lr}
80024480:	e28db004 	add	fp, sp, #4
80024484:	ebffff9c 	bl	800242fc <read_head>
80024488:	ebffff64 	bl	80024220 <install_trans>
8002448c:	e59f3010 	ldr	r3, [pc, #16]	@ 800244a4 <recover_from_log+0x28>
80024490:	e3a02000 	mov	r2, #0
80024494:	e5832044 	str	r2, [r3, #68]	@ 0x44
80024498:	ebffffc6 	bl	800243b8 <write_head>
8002449c:	e1a00000 	nop			@ (mov r0, r0)
800244a0:	e8bd8800 	pop	{fp, pc}
800244a4:	800ae6d4 	.word	0x800ae6d4

800244a8 <begin_trans>:
800244a8:	e92d4800 	push	{fp, lr}
800244ac:	e28db004 	add	fp, sp, #4
800244b0:	e59f003c 	ldr	r0, [pc, #60]	@ 800244f4 <begin_trans+0x4c>
800244b4:	eb000904 	bl	800268cc <acquire>
800244b8:	ea000002 	b	800244c8 <begin_trans+0x20>
800244bc:	e59f1030 	ldr	r1, [pc, #48]	@ 800244f4 <begin_trans+0x4c>
800244c0:	e59f002c 	ldr	r0, [pc, #44]	@ 800244f4 <begin_trans+0x4c>
800244c4:	eb00072d 	bl	80026180 <sleep>
800244c8:	e59f3024 	ldr	r3, [pc, #36]	@ 800244f4 <begin_trans+0x4c>
800244cc:	e593303c 	ldr	r3, [r3, #60]	@ 0x3c
800244d0:	e3530000 	cmp	r3, #0
800244d4:	1afffff8 	bne	800244bc <begin_trans+0x14>
800244d8:	e59f3014 	ldr	r3, [pc, #20]	@ 800244f4 <begin_trans+0x4c>
800244dc:	e3a02001 	mov	r2, #1
800244e0:	e583203c 	str	r2, [r3, #60]	@ 0x3c
800244e4:	e59f0008 	ldr	r0, [pc, #8]	@ 800244f4 <begin_trans+0x4c>
800244e8:	eb000902 	bl	800268f8 <release>
800244ec:	e1a00000 	nop			@ (mov r0, r0)
800244f0:	e8bd8800 	pop	{fp, pc}
800244f4:	800ae6d4 	.word	0x800ae6d4

800244f8 <commit_trans>:
800244f8:	e92d4800 	push	{fp, lr}
800244fc:	e28db004 	add	fp, sp, #4
80024500:	e59f304c 	ldr	r3, [pc, #76]	@ 80024554 <commit_trans+0x5c>
80024504:	e5933044 	ldr	r3, [r3, #68]	@ 0x44
80024508:	e3530000 	cmp	r3, #0
8002450c:	da000005 	ble	80024528 <commit_trans+0x30>
80024510:	ebffffa8 	bl	800243b8 <write_head>
80024514:	ebffff41 	bl	80024220 <install_trans>
80024518:	e59f3034 	ldr	r3, [pc, #52]	@ 80024554 <commit_trans+0x5c>
8002451c:	e3a02000 	mov	r2, #0
80024520:	e5832044 	str	r2, [r3, #68]	@ 0x44
80024524:	ebffffa3 	bl	800243b8 <write_head>
80024528:	e59f0024 	ldr	r0, [pc, #36]	@ 80024554 <commit_trans+0x5c>
8002452c:	eb0008e6 	bl	800268cc <acquire>
80024530:	e59f301c 	ldr	r3, [pc, #28]	@ 80024554 <commit_trans+0x5c>
80024534:	e3a02000 	mov	r2, #0
80024538:	e583203c 	str	r2, [r3, #60]	@ 0x3c
8002453c:	e59f0010 	ldr	r0, [pc, #16]	@ 80024554 <commit_trans+0x5c>
80024540:	eb00078e 	bl	80026380 <wakeup>
80024544:	e59f0008 	ldr	r0, [pc, #8]	@ 80024554 <commit_trans+0x5c>
80024548:	eb0008ea 	bl	800268f8 <release>
8002454c:	e1a00000 	nop			@ (mov r0, r0)
80024550:	e8bd8800 	pop	{fp, pc}
80024554:	800ae6d4 	.word	0x800ae6d4

80024558 <log_write>:
80024558:	e92d4800 	push	{fp, lr}
8002455c:	e28db004 	add	fp, sp, #4
80024560:	e24dd010 	sub	sp, sp, #16
80024564:	e50b0010 	str	r0, [fp, #-16]
80024568:	e59f3164 	ldr	r3, [pc, #356]	@ 800246d4 <log_write+0x17c>
8002456c:	e5933044 	ldr	r3, [r3, #68]	@ 0x44
80024570:	e3530009 	cmp	r3, #9
80024574:	ca000006 	bgt	80024594 <log_write+0x3c>
80024578:	e59f3154 	ldr	r3, [pc, #340]	@ 800246d4 <log_write+0x17c>
8002457c:	e5932044 	ldr	r2, [r3, #68]	@ 0x44
80024580:	e59f314c 	ldr	r3, [pc, #332]	@ 800246d4 <log_write+0x17c>
80024584:	e5933038 	ldr	r3, [r3, #56]	@ 0x38
80024588:	e2433001 	sub	r3, r3, #1
8002458c:	e1520003 	cmp	r2, r3
80024590:	ba000001 	blt	8002459c <log_write+0x44>
80024594:	e59f013c 	ldr	r0, [pc, #316]	@ 800246d8 <log_write+0x180>
80024598:	ebfff549 	bl	80021ac4 <panic>
8002459c:	e59f3130 	ldr	r3, [pc, #304]	@ 800246d4 <log_write+0x17c>
800245a0:	e593303c 	ldr	r3, [r3, #60]	@ 0x3c
800245a4:	e3530000 	cmp	r3, #0
800245a8:	1a000001 	bne	800245b4 <log_write+0x5c>
800245ac:	e59f0128 	ldr	r0, [pc, #296]	@ 800246dc <log_write+0x184>
800245b0:	ebfff543 	bl	80021ac4 <panic>
800245b4:	e3a03000 	mov	r3, #0
800245b8:	e50b3008 	str	r3, [fp, #-8]
800245bc:	ea00000d 	b	800245f8 <log_write+0xa0>
800245c0:	e59f210c 	ldr	r2, [pc, #268]	@ 800246d4 <log_write+0x17c>
800245c4:	e51b3008 	ldr	r3, [fp, #-8]
800245c8:	e2833010 	add	r3, r3, #16
800245cc:	e1a03103 	lsl	r3, r3, #2
800245d0:	e0823003 	add	r3, r2, r3
800245d4:	e5933008 	ldr	r3, [r3, #8]
800245d8:	e1a02003 	mov	r2, r3
800245dc:	e51b3010 	ldr	r3, [fp, #-16]
800245e0:	e5933008 	ldr	r3, [r3, #8]
800245e4:	e1520003 	cmp	r2, r3
800245e8:	0a000008 	beq	80024610 <log_write+0xb8>
800245ec:	e51b3008 	ldr	r3, [fp, #-8]
800245f0:	e2833001 	add	r3, r3, #1
800245f4:	e50b3008 	str	r3, [fp, #-8]
800245f8:	e59f30d4 	ldr	r3, [pc, #212]	@ 800246d4 <log_write+0x17c>
800245fc:	e5933044 	ldr	r3, [r3, #68]	@ 0x44
80024600:	e51b2008 	ldr	r2, [fp, #-8]
80024604:	e1520003 	cmp	r2, r3
80024608:	baffffec 	blt	800245c0 <log_write+0x68>
8002460c:	ea000000 	b	80024614 <log_write+0xbc>
80024610:	e1a00000 	nop			@ (mov r0, r0)
80024614:	e51b3010 	ldr	r3, [fp, #-16]
80024618:	e5933008 	ldr	r3, [r3, #8]
8002461c:	e1a01003 	mov	r1, r3
80024620:	e59f20ac 	ldr	r2, [pc, #172]	@ 800246d4 <log_write+0x17c>
80024624:	e51b3008 	ldr	r3, [fp, #-8]
80024628:	e2833010 	add	r3, r3, #16
8002462c:	e1a03103 	lsl	r3, r3, #2
80024630:	e0823003 	add	r3, r2, r3
80024634:	e5831008 	str	r1, [r3, #8]
80024638:	e51b3010 	ldr	r3, [fp, #-16]
8002463c:	e5930004 	ldr	r0, [r3, #4]
80024640:	e59f308c 	ldr	r3, [pc, #140]	@ 800246d4 <log_write+0x17c>
80024644:	e5932034 	ldr	r2, [r3, #52]	@ 0x34
80024648:	e51b3008 	ldr	r3, [fp, #-8]
8002464c:	e0823003 	add	r3, r2, r3
80024650:	e2833001 	add	r3, r3, #1
80024654:	e1a01003 	mov	r1, r3
80024658:	ebfff12d 	bl	80020b14 <bread>
8002465c:	e50b000c 	str	r0, [fp, #-12]
80024660:	e51b300c 	ldr	r3, [fp, #-12]
80024664:	e2830018 	add	r0, r3, #24
80024668:	e51b3010 	ldr	r3, [fp, #-16]
8002466c:	e2833018 	add	r3, r3, #24
80024670:	e3a02c02 	mov	r2, #512	@ 0x200
80024674:	e1a01003 	mov	r1, r3
80024678:	ebffeed2 	bl	800201c8 <memmove>
8002467c:	e51b000c 	ldr	r0, [fp, #-12]
80024680:	ebfff137 	bl	80020b64 <bwrite>
80024684:	e51b000c 	ldr	r0, [fp, #-12]
80024688:	ebfff14b 	bl	80020bbc <brelse>
8002468c:	e59f3040 	ldr	r3, [pc, #64]	@ 800246d4 <log_write+0x17c>
80024690:	e5933044 	ldr	r3, [r3, #68]	@ 0x44
80024694:	e51b2008 	ldr	r2, [fp, #-8]
80024698:	e1520003 	cmp	r2, r3
8002469c:	1a000004 	bne	800246b4 <log_write+0x15c>
800246a0:	e59f302c 	ldr	r3, [pc, #44]	@ 800246d4 <log_write+0x17c>
800246a4:	e5933044 	ldr	r3, [r3, #68]	@ 0x44
800246a8:	e2833001 	add	r3, r3, #1
800246ac:	e59f2020 	ldr	r2, [pc, #32]	@ 800246d4 <log_write+0x17c>
800246b0:	e5823044 	str	r3, [r2, #68]	@ 0x44
800246b4:	e51b3010 	ldr	r3, [fp, #-16]
800246b8:	e5933000 	ldr	r3, [r3]
800246bc:	e3832004 	orr	r2, r3, #4
800246c0:	e51b3010 	ldr	r3, [fp, #-16]
800246c4:	e5832000 	str	r2, [r3]
800246c8:	e1a00000 	nop			@ (mov r0, r0)
800246cc:	e24bd004 	sub	sp, fp, #4
800246d0:	e8bd8800 	pop	{fp, pc}
800246d4:	800ae6d4 	.word	0x800ae6d4
800246d8:	80029f9c 	.word	0x80029f9c
800246dc:	80029fb4 	.word	0x80029fb4

800246e0 <kmain>:
800246e0:	e92d4800 	push	{fp, lr}
800246e4:	e28db004 	add	fp, sp, #4
800246e8:	e24dd008 	sub	sp, sp, #8
800246ec:	e59f30a8 	ldr	r3, [pc, #168]	@ 8002479c <kmain+0xbc>
800246f0:	e59f20a8 	ldr	r2, [pc, #168]	@ 800247a0 <kmain+0xc0>
800246f4:	e5832000 	str	r2, [r3]
800246f8:	e59f00a4 	ldr	r0, [pc, #164]	@ 800247a4 <kmain+0xc4>
800246fc:	eb00145d 	bl	80029878 <uart_init>
80024700:	e59f30a0 	ldr	r3, [pc, #160]	@ 800247a8 <kmain+0xc8>
80024704:	e50b3008 	str	r3, [fp, #-8]
80024708:	eb001049 	bl	80028834 <init_vmm>
8002470c:	e59f3098 	ldr	r3, [pc, #152]	@ 800247ac <kmain+0xcc>
80024710:	e2833fff 	add	r3, r3, #1020	@ 0x3fc
80024714:	e2833003 	add	r3, r3, #3
80024718:	e3c33fff 	bic	r3, r3, #1020	@ 0x3fc
8002471c:	e3c33003 	bic	r3, r3, #3
80024720:	e51b1008 	ldr	r1, [fp, #-8]
80024724:	e1a00003 	mov	r0, r3
80024728:	eb001075 	bl	80028904 <kpt_freerange>
8002472c:	e51b3008 	ldr	r3, [fp, #-8]
80024730:	e2833b01 	add	r3, r3, #1024	@ 0x400
80024734:	e59f1074 	ldr	r1, [pc, #116]	@ 800247b0 <kmain+0xd0>
80024738:	e1a00003 	mov	r0, r3
8002473c:	eb001070 	bl	80028904 <kpt_freerange>
80024740:	e3a01302 	mov	r1, #134217728	@ 0x8000000
80024744:	e3a00601 	mov	r0, #1048576	@ 0x100000
80024748:	eb001335 	bl	80029424 <paging_init>
8002474c:	ebfff199 	bl	80020db8 <kmem_init>
80024750:	e3a01322 	mov	r1, #-2013265920	@ 0x88000000
80024754:	e59f0054 	ldr	r0, [pc, #84]	@ 800247b0 <kmain+0xd0>
80024758:	ebfff19f 	bl	80020ddc <kmem_init2>
8002475c:	eb000f38 	bl	80028444 <trap_init>
80024760:	e59f004c 	ldr	r0, [pc, #76]	@ 800247b4 <kmain+0xd4>
80024764:	eb00134f 	bl	800294a8 <pic_init>
80024768:	eb001473 	bl	8002993c <uart_enable_rx>
8002476c:	ebfff644 	bl	80022084 <consoleinit>
80024770:	eb0001b8 	bl	80024e58 <pinit>
80024774:	eb0001c0 	bl	80024e7c <sinit>
80024778:	ebfff054 	bl	800208d0 <binit>
8002477c:	ebfff78d 	bl	800225b8 <fileinit>
80024780:	ebfff9b9 	bl	80022e6c <iinit>
80024784:	eb00000b 	bl	800247b8 <ideinit>
80024788:	e3a0000a 	mov	r0, #10
8002478c:	eb0013d8 	bl	800296f4 <timer_init>
80024790:	ebffef78 	bl	80020578 <sti>
80024794:	eb000408 	bl	800257bc <userinit>
80024798:	eb0005fb 	bl	80025f8c <lottery_scheduler>
8002479c:	800ae824 	.word	0x800ae824
800247a0:	800ae744 	.word	0x800ae744
800247a4:	901f1000 	.word	0x901f1000
800247a8:	800f0000 	.word	0x800f0000
800247ac:	800b1000 	.word	0x800b1000
800247b0:	80100000 	.word	0x80100000
800247b4:	90140000 	.word	0x90140000

800247b8 <ideinit>:
800247b8:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
800247bc:	e28db000 	add	fp, sp, #0
800247c0:	e59f3028 	ldr	r3, [pc, #40]	@ 800247f0 <ideinit+0x38>
800247c4:	e59f2028 	ldr	r2, [pc, #40]	@ 800247f4 <ideinit+0x3c>
800247c8:	e5832000 	str	r2, [r3]
800247cc:	e59f3024 	ldr	r3, [pc, #36]	@ 800247f8 <ideinit+0x40>
800247d0:	e1a034a3 	lsr	r3, r3, #9
800247d4:	e1a02003 	mov	r2, r3
800247d8:	e59f301c 	ldr	r3, [pc, #28]	@ 800247fc <ideinit+0x44>
800247dc:	e5832000 	str	r2, [r3]
800247e0:	e1a00000 	nop			@ (mov r0, r0)
800247e4:	e28bd000 	add	sp, fp, #0
800247e8:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
800247ec:	e12fff1e 	bx	lr
800247f0:	800ae82c 	.word	0x800ae82c
800247f4:	8002b0e8 	.word	0x8002b0e8
800247f8:	00080000 	.word	0x00080000
800247fc:	800ae828 	.word	0x800ae828

80024800 <ideintr>:
80024800:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
80024804:	e28db000 	add	fp, sp, #0
80024808:	e1a00000 	nop			@ (mov r0, r0)
8002480c:	e28bd000 	add	sp, fp, #0
80024810:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
80024814:	e12fff1e 	bx	lr

80024818 <iderw>:
80024818:	e92d4800 	push	{fp, lr}
8002481c:	e28db004 	add	fp, sp, #4
80024820:	e24dd010 	sub	sp, sp, #16
80024824:	e50b0010 	str	r0, [fp, #-16]
80024828:	e51b3010 	ldr	r3, [fp, #-16]
8002482c:	e5933000 	ldr	r3, [r3]
80024830:	e2033001 	and	r3, r3, #1
80024834:	e3530000 	cmp	r3, #0
80024838:	1a000001 	bne	80024844 <iderw+0x2c>
8002483c:	e59f00ec 	ldr	r0, [pc, #236]	@ 80024930 <iderw+0x118>
80024840:	ebfff49f 	bl	80021ac4 <panic>
80024844:	e51b3010 	ldr	r3, [fp, #-16]
80024848:	e5933000 	ldr	r3, [r3]
8002484c:	e2033006 	and	r3, r3, #6
80024850:	e3530002 	cmp	r3, #2
80024854:	1a000001 	bne	80024860 <iderw+0x48>
80024858:	e59f00d4 	ldr	r0, [pc, #212]	@ 80024934 <iderw+0x11c>
8002485c:	ebfff498 	bl	80021ac4 <panic>
80024860:	e51b3010 	ldr	r3, [fp, #-16]
80024864:	e5933004 	ldr	r3, [r3, #4]
80024868:	e3530001 	cmp	r3, #1
8002486c:	0a000001 	beq	80024878 <iderw+0x60>
80024870:	e59f00c0 	ldr	r0, [pc, #192]	@ 80024938 <iderw+0x120>
80024874:	ebfff492 	bl	80021ac4 <panic>
80024878:	e51b3010 	ldr	r3, [fp, #-16]
8002487c:	e5933008 	ldr	r3, [r3, #8]
80024880:	e59f20b4 	ldr	r2, [pc, #180]	@ 8002493c <iderw+0x124>
80024884:	e5922000 	ldr	r2, [r2]
80024888:	e1530002 	cmp	r3, r2
8002488c:	3a000001 	bcc	80024898 <iderw+0x80>
80024890:	e59f00a8 	ldr	r0, [pc, #168]	@ 80024940 <iderw+0x128>
80024894:	ebfff48a 	bl	80021ac4 <panic>
80024898:	e59f30a4 	ldr	r3, [pc, #164]	@ 80024944 <iderw+0x12c>
8002489c:	e5932000 	ldr	r2, [r3]
800248a0:	e51b3010 	ldr	r3, [fp, #-16]
800248a4:	e5933008 	ldr	r3, [r3, #8]
800248a8:	e1a03483 	lsl	r3, r3, #9
800248ac:	e0823003 	add	r3, r2, r3
800248b0:	e50b3008 	str	r3, [fp, #-8]
800248b4:	e51b3010 	ldr	r3, [fp, #-16]
800248b8:	e5933000 	ldr	r3, [r3]
800248bc:	e2033004 	and	r3, r3, #4
800248c0:	e3530000 	cmp	r3, #0
800248c4:	0a00000b 	beq	800248f8 <iderw+0xe0>
800248c8:	e51b3010 	ldr	r3, [fp, #-16]
800248cc:	e5933000 	ldr	r3, [r3]
800248d0:	e3c32004 	bic	r2, r3, #4
800248d4:	e51b3010 	ldr	r3, [fp, #-16]
800248d8:	e5832000 	str	r2, [r3]
800248dc:	e51b3010 	ldr	r3, [fp, #-16]
800248e0:	e2833018 	add	r3, r3, #24
800248e4:	e3a02c02 	mov	r2, #512	@ 0x200
800248e8:	e1a01003 	mov	r1, r3
800248ec:	e51b0008 	ldr	r0, [fp, #-8]
800248f0:	ebffee34 	bl	800201c8 <memmove>
800248f4:	ea000005 	b	80024910 <iderw+0xf8>
800248f8:	e51b3010 	ldr	r3, [fp, #-16]
800248fc:	e2833018 	add	r3, r3, #24
80024900:	e3a02c02 	mov	r2, #512	@ 0x200
80024904:	e51b1008 	ldr	r1, [fp, #-8]
80024908:	e1a00003 	mov	r0, r3
8002490c:	ebffee2d 	bl	800201c8 <memmove>
80024910:	e51b3010 	ldr	r3, [fp, #-16]
80024914:	e5933000 	ldr	r3, [r3]
80024918:	e3832002 	orr	r2, r3, #2
8002491c:	e51b3010 	ldr	r3, [fp, #-16]
80024920:	e5832000 	str	r2, [r3]
80024924:	e1a00000 	nop			@ (mov r0, r0)
80024928:	e24bd004 	sub	sp, fp, #4
8002492c:	e8bd8800 	pop	{fp, pc}
80024930:	80029fcc 	.word	0x80029fcc
80024934:	80029fe0 	.word	0x80029fe0
80024938:	80029ff8 	.word	0x80029ff8
8002493c:	800ae828 	.word	0x800ae828
80024940:	8002a018 	.word	0x8002a018
80024944:	800ae82c 	.word	0x800ae82c

80024948 <pipealloc>:
80024948:	e92d4800 	push	{fp, lr}
8002494c:	e28db004 	add	fp, sp, #4
80024950:	e24dd010 	sub	sp, sp, #16
80024954:	e50b0010 	str	r0, [fp, #-16]
80024958:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
8002495c:	e3a03000 	mov	r3, #0
80024960:	e50b3008 	str	r3, [fp, #-8]
80024964:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
80024968:	e3a02000 	mov	r2, #0
8002496c:	e5832000 	str	r2, [r3]
80024970:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
80024974:	e5932000 	ldr	r2, [r3]
80024978:	e51b3010 	ldr	r3, [fp, #-16]
8002497c:	e5832000 	str	r2, [r3]
80024980:	ebfff715 	bl	800225dc <filealloc>
80024984:	e1a02000 	mov	r2, r0
80024988:	e51b3010 	ldr	r3, [fp, #-16]
8002498c:	e5832000 	str	r2, [r3]
80024990:	e51b3010 	ldr	r3, [fp, #-16]
80024994:	e5933000 	ldr	r3, [r3]
80024998:	e3530000 	cmp	r3, #0
8002499c:	0a000042 	beq	80024aac <pipealloc+0x164>
800249a0:	ebfff70d 	bl	800225dc <filealloc>
800249a4:	e1a02000 	mov	r2, r0
800249a8:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
800249ac:	e5832000 	str	r2, [r3]
800249b0:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
800249b4:	e5933000 	ldr	r3, [r3]
800249b8:	e3530000 	cmp	r3, #0
800249bc:	0a00003a 	beq	80024aac <pipealloc+0x164>
800249c0:	e3a00f91 	mov	r0, #580	@ 0x244
800249c4:	ebfff320 	bl	8002164c <get_order>
800249c8:	e1a03000 	mov	r3, r0
800249cc:	e1a00003 	mov	r0, r3
800249d0:	ebfff293 	bl	80021424 <kmalloc>
800249d4:	e50b0008 	str	r0, [fp, #-8]
800249d8:	e51b3008 	ldr	r3, [fp, #-8]
800249dc:	e3530000 	cmp	r3, #0
800249e0:	0a000033 	beq	80024ab4 <pipealloc+0x16c>
800249e4:	e51b3008 	ldr	r3, [fp, #-8]
800249e8:	e3a02001 	mov	r2, #1
800249ec:	e583223c 	str	r2, [r3, #572]	@ 0x23c
800249f0:	e51b3008 	ldr	r3, [fp, #-8]
800249f4:	e3a02001 	mov	r2, #1
800249f8:	e5832240 	str	r2, [r3, #576]	@ 0x240
800249fc:	e51b3008 	ldr	r3, [fp, #-8]
80024a00:	e3a02000 	mov	r2, #0
80024a04:	e5832238 	str	r2, [r3, #568]	@ 0x238
80024a08:	e51b3008 	ldr	r3, [fp, #-8]
80024a0c:	e3a02000 	mov	r2, #0
80024a10:	e5832234 	str	r2, [r3, #564]	@ 0x234
80024a14:	e51b3008 	ldr	r3, [fp, #-8]
80024a18:	e59f110c 	ldr	r1, [pc, #268]	@ 80024b2c <pipealloc+0x1e4>
80024a1c:	e1a00003 	mov	r0, r3
80024a20:	eb000797 	bl	80026884 <initlock>
80024a24:	e51b3010 	ldr	r3, [fp, #-16]
80024a28:	e5933000 	ldr	r3, [r3]
80024a2c:	e3a02001 	mov	r2, #1
80024a30:	e5c32000 	strb	r2, [r3]
80024a34:	e51b3010 	ldr	r3, [fp, #-16]
80024a38:	e5933000 	ldr	r3, [r3]
80024a3c:	e3a02001 	mov	r2, #1
80024a40:	e5c32008 	strb	r2, [r3, #8]
80024a44:	e51b3010 	ldr	r3, [fp, #-16]
80024a48:	e5933000 	ldr	r3, [r3]
80024a4c:	e3a02000 	mov	r2, #0
80024a50:	e5c32009 	strb	r2, [r3, #9]
80024a54:	e51b3010 	ldr	r3, [fp, #-16]
80024a58:	e5933000 	ldr	r3, [r3]
80024a5c:	e51b2008 	ldr	r2, [fp, #-8]
80024a60:	e583200c 	str	r2, [r3, #12]
80024a64:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
80024a68:	e5933000 	ldr	r3, [r3]
80024a6c:	e3a02001 	mov	r2, #1
80024a70:	e5c32000 	strb	r2, [r3]
80024a74:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
80024a78:	e5933000 	ldr	r3, [r3]
80024a7c:	e3a02000 	mov	r2, #0
80024a80:	e5c32008 	strb	r2, [r3, #8]
80024a84:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
80024a88:	e5933000 	ldr	r3, [r3]
80024a8c:	e3a02001 	mov	r2, #1
80024a90:	e5c32009 	strb	r2, [r3, #9]
80024a94:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
80024a98:	e5933000 	ldr	r3, [r3]
80024a9c:	e51b2008 	ldr	r2, [fp, #-8]
80024aa0:	e583200c 	str	r2, [r3, #12]
80024aa4:	e3a03000 	mov	r3, #0
80024aa8:	ea00001c 	b	80024b20 <pipealloc+0x1d8>
80024aac:	e1a00000 	nop			@ (mov r0, r0)
80024ab0:	ea000000 	b	80024ab8 <pipealloc+0x170>
80024ab4:	e1a00000 	nop			@ (mov r0, r0)
80024ab8:	e51b3008 	ldr	r3, [fp, #-8]
80024abc:	e3530000 	cmp	r3, #0
80024ac0:	0a000005 	beq	80024adc <pipealloc+0x194>
80024ac4:	e3a00f91 	mov	r0, #580	@ 0x244
80024ac8:	ebfff2df 	bl	8002164c <get_order>
80024acc:	e1a03000 	mov	r3, r0
80024ad0:	e1a01003 	mov	r1, r3
80024ad4:	e51b0008 	ldr	r0, [fp, #-8]
80024ad8:	ebfff2a8 	bl	80021580 <kfree>
80024adc:	e51b3010 	ldr	r3, [fp, #-16]
80024ae0:	e5933000 	ldr	r3, [r3]
80024ae4:	e3530000 	cmp	r3, #0
80024ae8:	0a000003 	beq	80024afc <pipealloc+0x1b4>
80024aec:	e51b3010 	ldr	r3, [fp, #-16]
80024af0:	e5933000 	ldr	r3, [r3]
80024af4:	e1a00003 	mov	r0, r3
80024af8:	ebfff6f3 	bl	800226cc <fileclose>
80024afc:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
80024b00:	e5933000 	ldr	r3, [r3]
80024b04:	e3530000 	cmp	r3, #0
80024b08:	0a000003 	beq	80024b1c <pipealloc+0x1d4>
80024b0c:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
80024b10:	e5933000 	ldr	r3, [r3]
80024b14:	e1a00003 	mov	r0, r3
80024b18:	ebfff6eb 	bl	800226cc <fileclose>
80024b1c:	e3e03000 	mvn	r3, #0
80024b20:	e1a00003 	mov	r0, r3
80024b24:	e24bd004 	sub	sp, fp, #4
80024b28:	e8bd8800 	pop	{fp, pc}
80024b2c:	8002a034 	.word	0x8002a034

80024b30 <pipeclose>:
80024b30:	e92d4800 	push	{fp, lr}
80024b34:	e28db004 	add	fp, sp, #4
80024b38:	e24dd008 	sub	sp, sp, #8
80024b3c:	e50b0008 	str	r0, [fp, #-8]
80024b40:	e50b100c 	str	r1, [fp, #-12]
80024b44:	e51b3008 	ldr	r3, [fp, #-8]
80024b48:	e1a00003 	mov	r0, r3
80024b4c:	eb00075e 	bl	800268cc <acquire>
80024b50:	e51b300c 	ldr	r3, [fp, #-12]
80024b54:	e3530000 	cmp	r3, #0
80024b58:	0a000007 	beq	80024b7c <pipeclose+0x4c>
80024b5c:	e51b3008 	ldr	r3, [fp, #-8]
80024b60:	e3a02000 	mov	r2, #0
80024b64:	e5832240 	str	r2, [r3, #576]	@ 0x240
80024b68:	e51b3008 	ldr	r3, [fp, #-8]
80024b6c:	e2833f8d 	add	r3, r3, #564	@ 0x234
80024b70:	e1a00003 	mov	r0, r3
80024b74:	eb000601 	bl	80026380 <wakeup>
80024b78:	ea000006 	b	80024b98 <pipeclose+0x68>
80024b7c:	e51b3008 	ldr	r3, [fp, #-8]
80024b80:	e3a02000 	mov	r2, #0
80024b84:	e583223c 	str	r2, [r3, #572]	@ 0x23c
80024b88:	e51b3008 	ldr	r3, [fp, #-8]
80024b8c:	e2833f8e 	add	r3, r3, #568	@ 0x238
80024b90:	e1a00003 	mov	r0, r3
80024b94:	eb0005f9 	bl	80026380 <wakeup>
80024b98:	e51b3008 	ldr	r3, [fp, #-8]
80024b9c:	e593323c 	ldr	r3, [r3, #572]	@ 0x23c
80024ba0:	e3530000 	cmp	r3, #0
80024ba4:	1a00000d 	bne	80024be0 <pipeclose+0xb0>
80024ba8:	e51b3008 	ldr	r3, [fp, #-8]
80024bac:	e5933240 	ldr	r3, [r3, #576]	@ 0x240
80024bb0:	e3530000 	cmp	r3, #0
80024bb4:	1a000009 	bne	80024be0 <pipeclose+0xb0>
80024bb8:	e51b3008 	ldr	r3, [fp, #-8]
80024bbc:	e1a00003 	mov	r0, r3
80024bc0:	eb00074c 	bl	800268f8 <release>
80024bc4:	e3a00f91 	mov	r0, #580	@ 0x244
80024bc8:	ebfff29f 	bl	8002164c <get_order>
80024bcc:	e1a03000 	mov	r3, r0
80024bd0:	e1a01003 	mov	r1, r3
80024bd4:	e51b0008 	ldr	r0, [fp, #-8]
80024bd8:	ebfff268 	bl	80021580 <kfree>
80024bdc:	ea000003 	b	80024bf0 <pipeclose+0xc0>
80024be0:	e51b3008 	ldr	r3, [fp, #-8]
80024be4:	e1a00003 	mov	r0, r3
80024be8:	eb000742 	bl	800268f8 <release>
80024bec:	e1a00000 	nop			@ (mov r0, r0)
80024bf0:	e1a00000 	nop			@ (mov r0, r0)
80024bf4:	e24bd004 	sub	sp, fp, #4
80024bf8:	e8bd8800 	pop	{fp, pc}

80024bfc <pipewrite>:
80024bfc:	e92d4800 	push	{fp, lr}
80024c00:	e28db004 	add	fp, sp, #4
80024c04:	e24dd018 	sub	sp, sp, #24
80024c08:	e50b0010 	str	r0, [fp, #-16]
80024c0c:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
80024c10:	e50b2018 	str	r2, [fp, #-24]	@ 0xffffffe8
80024c14:	e51b3010 	ldr	r3, [fp, #-16]
80024c18:	e1a00003 	mov	r0, r3
80024c1c:	eb00072a 	bl	800268cc <acquire>
80024c20:	e3a03000 	mov	r3, #0
80024c24:	e50b3008 	str	r3, [fp, #-8]
80024c28:	ea00002b 	b	80024cdc <pipewrite+0xe0>
80024c2c:	e51b3010 	ldr	r3, [fp, #-16]
80024c30:	e593323c 	ldr	r3, [r3, #572]	@ 0x23c
80024c34:	e3530000 	cmp	r3, #0
80024c38:	1a000004 	bne	80024c50 <pipewrite+0x54>
80024c3c:	e51b3010 	ldr	r3, [fp, #-16]
80024c40:	e1a00003 	mov	r0, r3
80024c44:	eb00072b 	bl	800268f8 <release>
80024c48:	e3e03000 	mvn	r3, #0
80024c4c:	ea00002e 	b	80024d0c <pipewrite+0x110>
80024c50:	e51b3010 	ldr	r3, [fp, #-16]
80024c54:	e2833f8d 	add	r3, r3, #564	@ 0x234
80024c58:	e1a00003 	mov	r0, r3
80024c5c:	eb0005c7 	bl	80026380 <wakeup>
80024c60:	e51b3010 	ldr	r3, [fp, #-16]
80024c64:	e2833f8e 	add	r3, r3, #568	@ 0x238
80024c68:	e51b2010 	ldr	r2, [fp, #-16]
80024c6c:	e1a01002 	mov	r1, r2
80024c70:	e1a00003 	mov	r0, r3
80024c74:	eb000541 	bl	80026180 <sleep>
80024c78:	e51b3010 	ldr	r3, [fp, #-16]
80024c7c:	e5932238 	ldr	r2, [r3, #568]	@ 0x238
80024c80:	e51b3010 	ldr	r3, [fp, #-16]
80024c84:	e5933234 	ldr	r3, [r3, #564]	@ 0x234
80024c88:	e2833c02 	add	r3, r3, #512	@ 0x200
80024c8c:	e1520003 	cmp	r2, r3
80024c90:	0affffe5 	beq	80024c2c <pipewrite+0x30>
80024c94:	e51b3008 	ldr	r3, [fp, #-8]
80024c98:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
80024c9c:	e0822003 	add	r2, r2, r3
80024ca0:	e51b3010 	ldr	r3, [fp, #-16]
80024ca4:	e5933238 	ldr	r3, [r3, #568]	@ 0x238
80024ca8:	e2830001 	add	r0, r3, #1
80024cac:	e51b1010 	ldr	r1, [fp, #-16]
80024cb0:	e5810238 	str	r0, [r1, #568]	@ 0x238
80024cb4:	e1a03b83 	lsl	r3, r3, #23
80024cb8:	e1a03ba3 	lsr	r3, r3, #23
80024cbc:	e5d21000 	ldrb	r1, [r2]
80024cc0:	e51b2010 	ldr	r2, [fp, #-16]
80024cc4:	e0823003 	add	r3, r2, r3
80024cc8:	e1a02001 	mov	r2, r1
80024ccc:	e5c32034 	strb	r2, [r3, #52]	@ 0x34
80024cd0:	e51b3008 	ldr	r3, [fp, #-8]
80024cd4:	e2833001 	add	r3, r3, #1
80024cd8:	e50b3008 	str	r3, [fp, #-8]
80024cdc:	e51b2008 	ldr	r2, [fp, #-8]
80024ce0:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80024ce4:	e1520003 	cmp	r2, r3
80024ce8:	baffffe2 	blt	80024c78 <pipewrite+0x7c>
80024cec:	e51b3010 	ldr	r3, [fp, #-16]
80024cf0:	e2833f8d 	add	r3, r3, #564	@ 0x234
80024cf4:	e1a00003 	mov	r0, r3
80024cf8:	eb0005a0 	bl	80026380 <wakeup>
80024cfc:	e51b3010 	ldr	r3, [fp, #-16]
80024d00:	e1a00003 	mov	r0, r3
80024d04:	eb0006fb 	bl	800268f8 <release>
80024d08:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80024d0c:	e1a00003 	mov	r0, r3
80024d10:	e24bd004 	sub	sp, fp, #4
80024d14:	e8bd8800 	pop	{fp, pc}

80024d18 <piperead>:
80024d18:	e92d4800 	push	{fp, lr}
80024d1c:	e28db004 	add	fp, sp, #4
80024d20:	e24dd018 	sub	sp, sp, #24
80024d24:	e50b0010 	str	r0, [fp, #-16]
80024d28:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
80024d2c:	e50b2018 	str	r2, [fp, #-24]	@ 0xffffffe8
80024d30:	e51b3010 	ldr	r3, [fp, #-16]
80024d34:	e1a00003 	mov	r0, r3
80024d38:	eb0006e3 	bl	800268cc <acquire>
80024d3c:	ea00000f 	b	80024d80 <piperead+0x68>
80024d40:	e59f310c 	ldr	r3, [pc, #268]	@ 80024e54 <piperead+0x13c>
80024d44:	e5933000 	ldr	r3, [r3]
80024d48:	e5933024 	ldr	r3, [r3, #36]	@ 0x24
80024d4c:	e3530000 	cmp	r3, #0
80024d50:	0a000004 	beq	80024d68 <piperead+0x50>
80024d54:	e51b3010 	ldr	r3, [fp, #-16]
80024d58:	e1a00003 	mov	r0, r3
80024d5c:	eb0006e5 	bl	800268f8 <release>
80024d60:	e3e03000 	mvn	r3, #0
80024d64:	ea000037 	b	80024e48 <piperead+0x130>
80024d68:	e51b3010 	ldr	r3, [fp, #-16]
80024d6c:	e2833f8d 	add	r3, r3, #564	@ 0x234
80024d70:	e51b2010 	ldr	r2, [fp, #-16]
80024d74:	e1a01002 	mov	r1, r2
80024d78:	e1a00003 	mov	r0, r3
80024d7c:	eb0004ff 	bl	80026180 <sleep>
80024d80:	e51b3010 	ldr	r3, [fp, #-16]
80024d84:	e5932234 	ldr	r2, [r3, #564]	@ 0x234
80024d88:	e51b3010 	ldr	r3, [fp, #-16]
80024d8c:	e5933238 	ldr	r3, [r3, #568]	@ 0x238
80024d90:	e1520003 	cmp	r2, r3
80024d94:	1a000003 	bne	80024da8 <piperead+0x90>
80024d98:	e51b3010 	ldr	r3, [fp, #-16]
80024d9c:	e5933240 	ldr	r3, [r3, #576]	@ 0x240
80024da0:	e3530000 	cmp	r3, #0
80024da4:	1affffe5 	bne	80024d40 <piperead+0x28>
80024da8:	e3a03000 	mov	r3, #0
80024dac:	e50b3008 	str	r3, [fp, #-8]
80024db0:	ea000016 	b	80024e10 <piperead+0xf8>
80024db4:	e51b3010 	ldr	r3, [fp, #-16]
80024db8:	e5932234 	ldr	r2, [r3, #564]	@ 0x234
80024dbc:	e51b3010 	ldr	r3, [fp, #-16]
80024dc0:	e5933238 	ldr	r3, [r3, #568]	@ 0x238
80024dc4:	e1520003 	cmp	r2, r3
80024dc8:	0a000015 	beq	80024e24 <piperead+0x10c>
80024dcc:	e51b3010 	ldr	r3, [fp, #-16]
80024dd0:	e5933234 	ldr	r3, [r3, #564]	@ 0x234
80024dd4:	e2831001 	add	r1, r3, #1
80024dd8:	e51b2010 	ldr	r2, [fp, #-16]
80024ddc:	e5821234 	str	r1, [r2, #564]	@ 0x234
80024de0:	e1a03b83 	lsl	r3, r3, #23
80024de4:	e1a03ba3 	lsr	r3, r3, #23
80024de8:	e51b2008 	ldr	r2, [fp, #-8]
80024dec:	e51b1014 	ldr	r1, [fp, #-20]	@ 0xffffffec
80024df0:	e0812002 	add	r2, r1, r2
80024df4:	e51b1010 	ldr	r1, [fp, #-16]
80024df8:	e0813003 	add	r3, r1, r3
80024dfc:	e5d33034 	ldrb	r3, [r3, #52]	@ 0x34
80024e00:	e5c23000 	strb	r3, [r2]
80024e04:	e51b3008 	ldr	r3, [fp, #-8]
80024e08:	e2833001 	add	r3, r3, #1
80024e0c:	e50b3008 	str	r3, [fp, #-8]
80024e10:	e51b2008 	ldr	r2, [fp, #-8]
80024e14:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80024e18:	e1520003 	cmp	r2, r3
80024e1c:	baffffe4 	blt	80024db4 <piperead+0x9c>
80024e20:	ea000000 	b	80024e28 <piperead+0x110>
80024e24:	e1a00000 	nop			@ (mov r0, r0)
80024e28:	e51b3010 	ldr	r3, [fp, #-16]
80024e2c:	e2833f8e 	add	r3, r3, #568	@ 0x238
80024e30:	e1a00003 	mov	r0, r3
80024e34:	eb000551 	bl	80026380 <wakeup>
80024e38:	e51b3010 	ldr	r3, [fp, #-16]
80024e3c:	e1a00003 	mov	r0, r3
80024e40:	eb0006ac 	bl	800268f8 <release>
80024e44:	e51b3008 	ldr	r3, [fp, #-8]
80024e48:	e1a00003 	mov	r0, r3
80024e4c:	e24bd004 	sub	sp, fp, #4
80024e50:	e8bd8800 	pop	{fp, pc}
80024e54:	800b0e9c 	.word	0x800b0e9c

80024e58 <pinit>:
80024e58:	e92d4800 	push	{fp, lr}
80024e5c:	e28db004 	add	fp, sp, #4
80024e60:	e59f100c 	ldr	r1, [pc, #12]	@ 80024e74 <pinit+0x1c>
80024e64:	e59f000c 	ldr	r0, [pc, #12]	@ 80024e78 <pinit+0x20>
80024e68:	eb000685 	bl	80026884 <initlock>
80024e6c:	e1a00000 	nop			@ (mov r0, r0)
80024e70:	e8bd8800 	pop	{fp, pc}
80024e74:	8002a03c 	.word	0x8002a03c
80024e78:	800aed64 	.word	0x800aed64

80024e7c <sinit>:
80024e7c:	e92d4800 	push	{fp, lr}
80024e80:	e28db004 	add	fp, sp, #4
80024e84:	e59f100c 	ldr	r1, [pc, #12]	@ 80024e98 <sinit+0x1c>
80024e88:	e59f000c 	ldr	r0, [pc, #12]	@ 80024e9c <sinit+0x20>
80024e8c:	eb00067c 	bl	80026884 <initlock>
80024e90:	e1a00000 	nop			@ (mov r0, r0)
80024e94:	e8bd8800 	pop	{fp, pc}
80024e98:	8002a044 	.word	0x8002a044
80024e9c:	800ae830 	.word	0x800ae830

80024ea0 <rand>:
80024ea0:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
80024ea4:	e28db000 	add	fp, sp, #0
80024ea8:	e59f3034 	ldr	r3, [pc, #52]	@ 80024ee4 <rand+0x44>
80024eac:	e5933000 	ldr	r3, [r3]
80024eb0:	e59f2030 	ldr	r2, [pc, #48]	@ 80024ee8 <rand+0x48>
80024eb4:	e0030392 	mul	r3, r2, r3
80024eb8:	e2833a03 	add	r3, r3, #12288	@ 0x3000
80024ebc:	e2833039 	add	r3, r3, #57	@ 0x39
80024ec0:	e3c33102 	bic	r3, r3, #-2147483648	@ 0x80000000
80024ec4:	e59f2018 	ldr	r2, [pc, #24]	@ 80024ee4 <rand+0x44>
80024ec8:	e5823000 	str	r3, [r2]
80024ecc:	e59f3010 	ldr	r3, [pc, #16]	@ 80024ee4 <rand+0x44>
80024ed0:	e5933000 	ldr	r3, [r3]
80024ed4:	e1a00003 	mov	r0, r3
80024ed8:	e28bd000 	add	sp, fp, #0
80024edc:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
80024ee0:	e12fff1e 	bx	lr
80024ee4:	800b0ea0 	.word	0x800b0ea0
80024ee8:	41c64e6d 	.word	0x41c64e6d

80024eec <getIndexStat>:
80024eec:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
80024ef0:	e28db000 	add	fp, sp, #0
80024ef4:	e24dd014 	sub	sp, sp, #20
80024ef8:	e50b0010 	str	r0, [fp, #-16]
80024efc:	e3a03000 	mov	r3, #0
80024f00:	e50b3008 	str	r3, [fp, #-8]
80024f04:	ea000015 	b	80024f60 <getIndexStat+0x74>
80024f08:	e59f2070 	ldr	r2, [pc, #112]	@ 80024f80 <getIndexStat+0x94>
80024f0c:	e51b3008 	ldr	r3, [fp, #-8]
80024f10:	e283300c 	add	r3, r3, #12
80024f14:	e1a03103 	lsl	r3, r3, #2
80024f18:	e0823003 	add	r3, r2, r3
80024f1c:	e5933004 	ldr	r3, [r3, #4]
80024f20:	e3530001 	cmp	r3, #1
80024f24:	1a00000a 	bne	80024f54 <getIndexStat+0x68>
80024f28:	e59f2050 	ldr	r2, [pc, #80]	@ 80024f80 <getIndexStat+0x94>
80024f2c:	e51b3008 	ldr	r3, [fp, #-8]
80024f30:	e283304c 	add	r3, r3, #76	@ 0x4c
80024f34:	e1a03103 	lsl	r3, r3, #2
80024f38:	e0823003 	add	r3, r2, r3
80024f3c:	e5933004 	ldr	r3, [r3, #4]
80024f40:	e51b2010 	ldr	r2, [fp, #-16]
80024f44:	e1520003 	cmp	r2, r3
80024f48:	1a000001 	bne	80024f54 <getIndexStat+0x68>
80024f4c:	e51b3008 	ldr	r3, [fp, #-8]
80024f50:	ea000006 	b	80024f70 <getIndexStat+0x84>
80024f54:	e51b3008 	ldr	r3, [fp, #-8]
80024f58:	e2833001 	add	r3, r3, #1
80024f5c:	e50b3008 	str	r3, [fp, #-8]
80024f60:	e51b3008 	ldr	r3, [fp, #-8]
80024f64:	e353003f 	cmp	r3, #63	@ 0x3f
80024f68:	daffffe6 	ble	80024f08 <getIndexStat+0x1c>
80024f6c:	e3e03000 	mvn	r3, #0
80024f70:	e1a00003 	mov	r0, r3
80024f74:	e28bd000 	add	sp, fp, #0
80024f78:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
80024f7c:	e12fff1e 	bx	lr
80024f80:	800ae830 	.word	0x800ae830

80024f84 <procStatRemover>:
80024f84:	e92d4800 	push	{fp, lr}
80024f88:	e28db004 	add	fp, sp, #4
80024f8c:	e24dd010 	sub	sp, sp, #16
80024f90:	e50b0010 	str	r0, [fp, #-16]
80024f94:	e59f0050 	ldr	r0, [pc, #80]	@ 80024fec <procStatRemover+0x68>
80024f98:	eb00064b 	bl	800268cc <acquire>
80024f9c:	e51b0010 	ldr	r0, [fp, #-16]
80024fa0:	ebffffd1 	bl	80024eec <getIndexStat>
80024fa4:	e50b0008 	str	r0, [fp, #-8]
80024fa8:	e51b3008 	ldr	r3, [fp, #-8]
80024fac:	e3730001 	cmn	r3, #1
80024fb0:	1a000001 	bne	80024fbc <procStatRemover+0x38>
80024fb4:	e59f0034 	ldr	r0, [pc, #52]	@ 80024ff0 <procStatRemover+0x6c>
80024fb8:	ebfff2c1 	bl	80021ac4 <panic>
80024fbc:	e59f2028 	ldr	r2, [pc, #40]	@ 80024fec <procStatRemover+0x68>
80024fc0:	e51b3008 	ldr	r3, [fp, #-8]
80024fc4:	e283300c 	add	r3, r3, #12
80024fc8:	e1a03103 	lsl	r3, r3, #2
80024fcc:	e0823003 	add	r3, r2, r3
80024fd0:	e3a02000 	mov	r2, #0
80024fd4:	e5832004 	str	r2, [r3, #4]
80024fd8:	e59f000c 	ldr	r0, [pc, #12]	@ 80024fec <procStatRemover+0x68>
80024fdc:	eb000645 	bl	800268f8 <release>
80024fe0:	e1a00000 	nop			@ (mov r0, r0)
80024fe4:	e24bd004 	sub	sp, fp, #4
80024fe8:	e8bd8800 	pop	{fp, pc}
80024fec:	800ae830 	.word	0x800ae830
80024ff0:	8002a04c 	.word	0x8002a04c

80024ff4 <hold_lottery>:
80024ff4:	e92d4800 	push	{fp, lr}
80024ff8:	e28db004 	add	fp, sp, #4
80024ffc:	e24dd020 	sub	sp, sp, #32
80025000:	e50b0020 	str	r0, [fp, #-32]	@ 0xffffffe0
80025004:	ebffffa5 	bl	80024ea0 <rand>
80025008:	e50b0014 	str	r0, [fp, #-20]	@ 0xffffffec
8002500c:	e51b2020 	ldr	r2, [fp, #-32]	@ 0xffffffe0
80025010:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
80025014:	e1a01002 	mov	r1, r2
80025018:	e1a00003 	mov	r0, r3
8002501c:	eb0012d2 	bl	80029b6c <__aeabi_uidivmod>
80025020:	e1a03001 	mov	r3, r1
80025024:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
80025028:	e3a03000 	mov	r3, #0
8002502c:	e50b3008 	str	r3, [fp, #-8]
80025030:	e3a03000 	mov	r3, #0
80025034:	e50b3010 	str	r3, [fp, #-16]
80025038:	e59f31f8 	ldr	r3, [pc, #504]	@ 80025238 <hold_lottery+0x244>
8002503c:	e50b300c 	str	r3, [fp, #-12]
80025040:	ea000074 	b	80025218 <hold_lottery+0x224>
80025044:	e51b300c 	ldr	r3, [fp, #-12]
80025048:	e5d3300c 	ldrb	r3, [r3, #12]
8002504c:	e3530002 	cmp	r3, #2
80025050:	1a00001c 	bne	800250c8 <hold_lottery+0xd4>
80025054:	e51b300c 	ldr	r3, [fp, #-12]
80025058:	e5933010 	ldr	r3, [r3, #16]
8002505c:	e1a01003 	mov	r1, r3
80025060:	e59f01d4 	ldr	r0, [pc, #468]	@ 8002523c <hold_lottery+0x248>
80025064:	ebfff20b 	bl	80021898 <cprintf>
80025068:	e51b300c 	ldr	r3, [fp, #-12]
8002506c:	e59f21c4 	ldr	r2, [pc, #452]	@ 80025238 <hold_lottery+0x244>
80025070:	e0433002 	sub	r3, r3, r2
80025074:	e1a01143 	asr	r1, r3, #2
80025078:	e1a03001 	mov	r3, r1
8002507c:	e1a03283 	lsl	r3, r3, #5
80025080:	e0433001 	sub	r3, r3, r1
80025084:	e1a03283 	lsl	r3, r3, #5
80025088:	e0833001 	add	r3, r3, r1
8002508c:	e1a02783 	lsl	r2, r3, #15
80025090:	e0422003 	sub	r2, r2, r3
80025094:	e1a02282 	lsl	r2, r2, #5
80025098:	e0822001 	add	r2, r2, r1
8002509c:	e59f119c 	ldr	r1, [pc, #412]	@ 80025240 <hold_lottery+0x24c>
800250a0:	e2823f43 	add	r3, r2, #268	@ 0x10c
800250a4:	e1a03103 	lsl	r3, r3, #2
800250a8:	e0813003 	add	r3, r1, r3
800250ac:	e5933004 	ldr	r3, [r3, #4]
800250b0:	e2831001 	add	r1, r3, #1
800250b4:	e59f0184 	ldr	r0, [pc, #388]	@ 80025240 <hold_lottery+0x24c>
800250b8:	e2823f43 	add	r3, r2, #268	@ 0x10c
800250bc:	e1a03103 	lsl	r3, r3, #2
800250c0:	e0803003 	add	r3, r0, r3
800250c4:	e5831004 	str	r1, [r3, #4]
800250c8:	e51b300c 	ldr	r3, [fp, #-12]
800250cc:	e5d3300c 	ldrb	r3, [r3, #12]
800250d0:	e3530003 	cmp	r3, #3
800250d4:	1a00004b 	bne	80025208 <hold_lottery+0x214>
800250d8:	e51b300c 	ldr	r3, [fp, #-12]
800250dc:	e59f2154 	ldr	r2, [pc, #340]	@ 80025238 <hold_lottery+0x244>
800250e0:	e0433002 	sub	r3, r3, r2
800250e4:	e1a01143 	asr	r1, r3, #2
800250e8:	e1a03001 	mov	r3, r1
800250ec:	e1a03283 	lsl	r3, r3, #5
800250f0:	e0433001 	sub	r3, r3, r1
800250f4:	e1a03283 	lsl	r3, r3, #5
800250f8:	e0833001 	add	r3, r3, r1
800250fc:	e1a02783 	lsl	r2, r3, #15
80025100:	e0422003 	sub	r2, r2, r3
80025104:	e1a02282 	lsl	r2, r2, #5
80025108:	e0822001 	add	r2, r2, r1
8002510c:	e50b201c 	str	r2, [fp, #-28]	@ 0xffffffe4
80025110:	e59f2128 	ldr	r2, [pc, #296]	@ 80025240 <hold_lottery+0x24c>
80025114:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
80025118:	e283308c 	add	r3, r3, #140	@ 0x8c
8002511c:	e1a03103 	lsl	r3, r3, #2
80025120:	e0823003 	add	r3, r2, r3
80025124:	e5933004 	ldr	r3, [r3, #4]
80025128:	e51b2008 	ldr	r2, [fp, #-8]
8002512c:	e0823003 	add	r3, r2, r3
80025130:	e50b3008 	str	r3, [fp, #-8]
80025134:	e59f2104 	ldr	r2, [pc, #260]	@ 80025240 <hold_lottery+0x24c>
80025138:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
8002513c:	e2833f43 	add	r3, r3, #268	@ 0x10c
80025140:	e1a03103 	lsl	r3, r3, #2
80025144:	e0823003 	add	r3, r2, r3
80025148:	e5933004 	ldr	r3, [r3, #4]
8002514c:	e3530000 	cmp	r3, #0
80025150:	da000015 	ble	800251ac <hold_lottery+0x1b8>
80025154:	e59f20e4 	ldr	r2, [pc, #228]	@ 80025240 <hold_lottery+0x24c>
80025158:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
8002515c:	e283308c 	add	r3, r3, #140	@ 0x8c
80025160:	e1a03103 	lsl	r3, r3, #2
80025164:	e0823003 	add	r3, r2, r3
80025168:	e5933004 	ldr	r3, [r3, #4]
8002516c:	e51b2008 	ldr	r2, [fp, #-8]
80025170:	e0823003 	add	r3, r2, r3
80025174:	e50b3008 	str	r3, [fp, #-8]
80025178:	e59f20c0 	ldr	r2, [pc, #192]	@ 80025240 <hold_lottery+0x24c>
8002517c:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
80025180:	e2833f43 	add	r3, r3, #268	@ 0x10c
80025184:	e1a03103 	lsl	r3, r3, #2
80025188:	e0823003 	add	r3, r2, r3
8002518c:	e5933004 	ldr	r3, [r3, #4]
80025190:	e2432001 	sub	r2, r3, #1
80025194:	e59f10a4 	ldr	r1, [pc, #164]	@ 80025240 <hold_lottery+0x24c>
80025198:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
8002519c:	e2833f43 	add	r3, r3, #268	@ 0x10c
800251a0:	e1a03103 	lsl	r3, r3, #2
800251a4:	e0813003 	add	r3, r1, r3
800251a8:	e5832004 	str	r2, [r3, #4]
800251ac:	e51b3008 	ldr	r3, [fp, #-8]
800251b0:	e51b2018 	ldr	r2, [fp, #-24]	@ 0xffffffe8
800251b4:	e1520003 	cmp	r2, r3
800251b8:	2a000013 	bcs	8002520c <hold_lottery+0x218>
800251bc:	e51b3010 	ldr	r3, [fp, #-16]
800251c0:	e3530000 	cmp	r3, #0
800251c4:	1a000010 	bne	8002520c <hold_lottery+0x218>
800251c8:	e59f2070 	ldr	r2, [pc, #112]	@ 80025240 <hold_lottery+0x24c>
800251cc:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
800251d0:	e28330cc 	add	r3, r3, #204	@ 0xcc
800251d4:	e1a03103 	lsl	r3, r3, #2
800251d8:	e0823003 	add	r3, r2, r3
800251dc:	e5933004 	ldr	r3, [r3, #4]
800251e0:	e2832001 	add	r2, r3, #1
800251e4:	e59f1054 	ldr	r1, [pc, #84]	@ 80025240 <hold_lottery+0x24c>
800251e8:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
800251ec:	e28330cc 	add	r3, r3, #204	@ 0xcc
800251f0:	e1a03103 	lsl	r3, r3, #2
800251f4:	e0813003 	add	r3, r1, r3
800251f8:	e5832004 	str	r2, [r3, #4]
800251fc:	e51b300c 	ldr	r3, [fp, #-12]
80025200:	e50b3010 	str	r3, [fp, #-16]
80025204:	ea000000 	b	8002520c <hold_lottery+0x218>
80025208:	e1a00000 	nop			@ (mov r0, r0)
8002520c:	e51b300c 	ldr	r3, [fp, #-12]
80025210:	e2833084 	add	r3, r3, #132	@ 0x84
80025214:	e50b300c 	str	r3, [fp, #-12]
80025218:	e51b300c 	ldr	r3, [fp, #-12]
8002521c:	e59f2020 	ldr	r2, [pc, #32]	@ 80025244 <hold_lottery+0x250>
80025220:	e1530002 	cmp	r3, r2
80025224:	3affff86 	bcc	80025044 <hold_lottery+0x50>
80025228:	e51b3010 	ldr	r3, [fp, #-16]
8002522c:	e1a00003 	mov	r0, r3
80025230:	e24bd004 	sub	sp, fp, #4
80025234:	e8bd8800 	pop	{fp, pc}
80025238:	800aed98 	.word	0x800aed98
8002523c:	8002a068 	.word	0x8002a068
80025240:	800ae830 	.word	0x800ae830
80025244:	800b0e98 	.word	0x800b0e98

80025248 <lottery>:
80025248:	e92d4800 	push	{fp, lr}
8002524c:	e28db004 	add	fp, sp, #4
80025250:	e24dd010 	sub	sp, sp, #16
80025254:	e3a03000 	mov	r3, #0
80025258:	e50b300c 	str	r3, [fp, #-12]
8002525c:	e59f0240 	ldr	r0, [pc, #576]	@ 800254a4 <lottery+0x25c>
80025260:	eb000599 	bl	800268cc <acquire>
80025264:	e59f323c 	ldr	r3, [pc, #572]	@ 800254a8 <lottery+0x260>
80025268:	e50b3008 	str	r3, [fp, #-8]
8002526c:	ea000073 	b	80025440 <lottery+0x1f8>
80025270:	e51b3008 	ldr	r3, [fp, #-8]
80025274:	e5d3300c 	ldrb	r3, [r3, #12]
80025278:	e3530003 	cmp	r3, #3
8002527c:	1a00006c 	bne	80025434 <lottery+0x1ec>
80025280:	e51b3008 	ldr	r3, [fp, #-8]
80025284:	e5930010 	ldr	r0, [r3, #16]
80025288:	e51b3008 	ldr	r3, [fp, #-8]
8002528c:	e59f2214 	ldr	r2, [pc, #532]	@ 800254a8 <lottery+0x260>
80025290:	e0433002 	sub	r3, r3, r2
80025294:	e1a01143 	asr	r1, r3, #2
80025298:	e1a03001 	mov	r3, r1
8002529c:	e1a03283 	lsl	r3, r3, #5
800252a0:	e0433001 	sub	r3, r3, r1
800252a4:	e1a03283 	lsl	r3, r3, #5
800252a8:	e0833001 	add	r3, r3, r1
800252ac:	e1a02783 	lsl	r2, r3, #15
800252b0:	e0422003 	sub	r2, r2, r3
800252b4:	e1a02282 	lsl	r2, r2, #5
800252b8:	e0822001 	add	r2, r2, r1
800252bc:	e1a03002 	mov	r3, r2
800252c0:	e59f21dc 	ldr	r2, [pc, #476]	@ 800254a4 <lottery+0x25c>
800252c4:	e283308c 	add	r3, r3, #140	@ 0x8c
800252c8:	e1a03103 	lsl	r3, r3, #2
800252cc:	e0823003 	add	r3, r2, r3
800252d0:	e593c004 	ldr	ip, [r3, #4]
800252d4:	e51b3008 	ldr	r3, [fp, #-8]
800252d8:	e59f21c8 	ldr	r2, [pc, #456]	@ 800254a8 <lottery+0x260>
800252dc:	e0433002 	sub	r3, r3, r2
800252e0:	e1a01143 	asr	r1, r3, #2
800252e4:	e1a03001 	mov	r3, r1
800252e8:	e1a03283 	lsl	r3, r3, #5
800252ec:	e0433001 	sub	r3, r3, r1
800252f0:	e1a03283 	lsl	r3, r3, #5
800252f4:	e0833001 	add	r3, r3, r1
800252f8:	e1a02783 	lsl	r2, r3, #15
800252fc:	e0422003 	sub	r2, r2, r3
80025300:	e1a02282 	lsl	r2, r2, #5
80025304:	e0822001 	add	r2, r2, r1
80025308:	e1a03002 	mov	r3, r2
8002530c:	e59f2190 	ldr	r2, [pc, #400]	@ 800254a4 <lottery+0x25c>
80025310:	e2833f43 	add	r3, r3, #268	@ 0x10c
80025314:	e1a03103 	lsl	r3, r3, #2
80025318:	e0823003 	add	r3, r2, r3
8002531c:	e5933004 	ldr	r3, [r3, #4]
80025320:	e1a0200c 	mov	r2, ip
80025324:	e1a01000 	mov	r1, r0
80025328:	e59f017c 	ldr	r0, [pc, #380]	@ 800254ac <lottery+0x264>
8002532c:	ebfff159 	bl	80021898 <cprintf>
80025330:	e51b3008 	ldr	r3, [fp, #-8]
80025334:	e59f216c 	ldr	r2, [pc, #364]	@ 800254a8 <lottery+0x260>
80025338:	e0433002 	sub	r3, r3, r2
8002533c:	e1a01143 	asr	r1, r3, #2
80025340:	e1a03001 	mov	r3, r1
80025344:	e1a03283 	lsl	r3, r3, #5
80025348:	e0433001 	sub	r3, r3, r1
8002534c:	e1a03283 	lsl	r3, r3, #5
80025350:	e0833001 	add	r3, r3, r1
80025354:	e1a02783 	lsl	r2, r3, #15
80025358:	e0422003 	sub	r2, r2, r3
8002535c:	e1a02282 	lsl	r2, r2, #5
80025360:	e0822001 	add	r2, r2, r1
80025364:	e1a03002 	mov	r3, r2
80025368:	e59f2134 	ldr	r2, [pc, #308]	@ 800254a4 <lottery+0x25c>
8002536c:	e283308c 	add	r3, r3, #140	@ 0x8c
80025370:	e1a03103 	lsl	r3, r3, #2
80025374:	e0823003 	add	r3, r2, r3
80025378:	e5933004 	ldr	r3, [r3, #4]
8002537c:	e51b200c 	ldr	r2, [fp, #-12]
80025380:	e0823003 	add	r3, r2, r3
80025384:	e50b300c 	str	r3, [fp, #-12]
80025388:	e51b3008 	ldr	r3, [fp, #-8]
8002538c:	e59f2114 	ldr	r2, [pc, #276]	@ 800254a8 <lottery+0x260>
80025390:	e0433002 	sub	r3, r3, r2
80025394:	e1a01143 	asr	r1, r3, #2
80025398:	e1a03001 	mov	r3, r1
8002539c:	e1a03283 	lsl	r3, r3, #5
800253a0:	e0433001 	sub	r3, r3, r1
800253a4:	e1a03283 	lsl	r3, r3, #5
800253a8:	e0833001 	add	r3, r3, r1
800253ac:	e1a02783 	lsl	r2, r3, #15
800253b0:	e0422003 	sub	r2, r2, r3
800253b4:	e1a02282 	lsl	r2, r2, #5
800253b8:	e0822001 	add	r2, r2, r1
800253bc:	e1a03002 	mov	r3, r2
800253c0:	e59f20dc 	ldr	r2, [pc, #220]	@ 800254a4 <lottery+0x25c>
800253c4:	e2833f43 	add	r3, r3, #268	@ 0x10c
800253c8:	e1a03103 	lsl	r3, r3, #2
800253cc:	e0823003 	add	r3, r2, r3
800253d0:	e5933004 	ldr	r3, [r3, #4]
800253d4:	e3530000 	cmp	r3, #0
800253d8:	da000015 	ble	80025434 <lottery+0x1ec>
800253dc:	e51b3008 	ldr	r3, [fp, #-8]
800253e0:	e59f20c0 	ldr	r2, [pc, #192]	@ 800254a8 <lottery+0x260>
800253e4:	e0433002 	sub	r3, r3, r2
800253e8:	e1a01143 	asr	r1, r3, #2
800253ec:	e1a03001 	mov	r3, r1
800253f0:	e1a03283 	lsl	r3, r3, #5
800253f4:	e0433001 	sub	r3, r3, r1
800253f8:	e1a03283 	lsl	r3, r3, #5
800253fc:	e0833001 	add	r3, r3, r1
80025400:	e1a02783 	lsl	r2, r3, #15
80025404:	e0422003 	sub	r2, r2, r3
80025408:	e1a02282 	lsl	r2, r2, #5
8002540c:	e0822001 	add	r2, r2, r1
80025410:	e1a03002 	mov	r3, r2
80025414:	e59f2088 	ldr	r2, [pc, #136]	@ 800254a4 <lottery+0x25c>
80025418:	e283308c 	add	r3, r3, #140	@ 0x8c
8002541c:	e1a03103 	lsl	r3, r3, #2
80025420:	e0823003 	add	r3, r2, r3
80025424:	e5933004 	ldr	r3, [r3, #4]
80025428:	e51b200c 	ldr	r2, [fp, #-12]
8002542c:	e0823003 	add	r3, r2, r3
80025430:	e50b300c 	str	r3, [fp, #-12]
80025434:	e51b3008 	ldr	r3, [fp, #-8]
80025438:	e2833084 	add	r3, r3, #132	@ 0x84
8002543c:	e50b3008 	str	r3, [fp, #-8]
80025440:	e51b3008 	ldr	r3, [fp, #-8]
80025444:	e59f2064 	ldr	r2, [pc, #100]	@ 800254b0 <lottery+0x268>
80025448:	e1530002 	cmp	r3, r2
8002544c:	3affff87 	bcc	80025270 <lottery+0x28>
80025450:	e51b300c 	ldr	r3, [fp, #-12]
80025454:	e3530000 	cmp	r3, #0
80025458:	ca000003 	bgt	8002546c <lottery+0x224>
8002545c:	e59f0040 	ldr	r0, [pc, #64]	@ 800254a4 <lottery+0x25c>
80025460:	eb000524 	bl	800268f8 <release>
80025464:	e3a03000 	mov	r3, #0
80025468:	ea00000a 	b	80025498 <lottery+0x250>
8002546c:	e51b000c 	ldr	r0, [fp, #-12]
80025470:	ebfffedf 	bl	80024ff4 <hold_lottery>
80025474:	e50b0010 	str	r0, [fp, #-16]
80025478:	e51b3010 	ldr	r3, [fp, #-16]
8002547c:	e5933010 	ldr	r3, [r3, #16]
80025480:	e1a01003 	mov	r1, r3
80025484:	e59f0028 	ldr	r0, [pc, #40]	@ 800254b4 <lottery+0x26c>
80025488:	ebfff102 	bl	80021898 <cprintf>
8002548c:	e59f0010 	ldr	r0, [pc, #16]	@ 800254a4 <lottery+0x25c>
80025490:	eb000518 	bl	800268f8 <release>
80025494:	e51b3010 	ldr	r3, [fp, #-16]
80025498:	e1a00003 	mov	r0, r3
8002549c:	e24bd004 	sub	sp, fp, #4
800254a0:	e8bd8800 	pop	{fp, pc}
800254a4:	800ae830 	.word	0x800ae830
800254a8:	800aed98 	.word	0x800aed98
800254ac:	8002a078 	.word	0x8002a078
800254b0:	800b0e98 	.word	0x800b0e98
800254b4:	8002a0a4 	.word	0x8002a0a4

800254b8 <allocproc>:
800254b8:	e92d4800 	push	{fp, lr}
800254bc:	e28db004 	add	fp, sp, #4
800254c0:	e24dd018 	sub	sp, sp, #24
800254c4:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
800254c8:	e59f02b8 	ldr	r0, [pc, #696]	@ 80025788 <allocproc+0x2d0>
800254cc:	eb0004fe 	bl	800268cc <acquire>
800254d0:	e59f32b4 	ldr	r3, [pc, #692]	@ 8002578c <allocproc+0x2d4>
800254d4:	e50b3008 	str	r3, [fp, #-8]
800254d8:	ea000006 	b	800254f8 <allocproc+0x40>
800254dc:	e51b3008 	ldr	r3, [fp, #-8]
800254e0:	e5d3300c 	ldrb	r3, [r3, #12]
800254e4:	e3530000 	cmp	r3, #0
800254e8:	0a00000a 	beq	80025518 <allocproc+0x60>
800254ec:	e51b3008 	ldr	r3, [fp, #-8]
800254f0:	e2833084 	add	r3, r3, #132	@ 0x84
800254f4:	e50b3008 	str	r3, [fp, #-8]
800254f8:	e51b3008 	ldr	r3, [fp, #-8]
800254fc:	e59f228c 	ldr	r2, [pc, #652]	@ 80025790 <allocproc+0x2d8>
80025500:	e1530002 	cmp	r3, r2
80025504:	3afffff4 	bcc	800254dc <allocproc+0x24>
80025508:	e59f0278 	ldr	r0, [pc, #632]	@ 80025788 <allocproc+0x2d0>
8002550c:	eb0004f9 	bl	800268f8 <release>
80025510:	e3a03000 	mov	r3, #0
80025514:	ea000098 	b	8002577c <allocproc+0x2c4>
80025518:	e1a00000 	nop			@ (mov r0, r0)
8002551c:	e51b3008 	ldr	r3, [fp, #-8]
80025520:	e3a02001 	mov	r2, #1
80025524:	e5c3200c 	strb	r2, [r3, #12]
80025528:	e59f3264 	ldr	r3, [pc, #612]	@ 80025794 <allocproc+0x2dc>
8002552c:	e5933000 	ldr	r3, [r3]
80025530:	e2832001 	add	r2, r3, #1
80025534:	e59f1258 	ldr	r1, [pc, #600]	@ 80025794 <allocproc+0x2dc>
80025538:	e5812000 	str	r2, [r1]
8002553c:	e51b2008 	ldr	r2, [fp, #-8]
80025540:	e5823010 	str	r3, [r2, #16]
80025544:	e51b3008 	ldr	r3, [fp, #-8]
80025548:	e3a02000 	mov	r2, #0
8002554c:	e583207c 	str	r2, [r3, #124]	@ 0x7c
80025550:	e59f0230 	ldr	r0, [pc, #560]	@ 80025788 <allocproc+0x2d0>
80025554:	eb0004e7 	bl	800268f8 <release>
80025558:	e59f0238 	ldr	r0, [pc, #568]	@ 80025798 <allocproc+0x2e0>
8002555c:	eb0004da 	bl	800268cc <acquire>
80025560:	e51b3008 	ldr	r3, [fp, #-8]
80025564:	e59f2220 	ldr	r2, [pc, #544]	@ 8002578c <allocproc+0x2d4>
80025568:	e0433002 	sub	r3, r3, r2
8002556c:	e1a01143 	asr	r1, r3, #2
80025570:	e1a03001 	mov	r3, r1
80025574:	e1a03283 	lsl	r3, r3, #5
80025578:	e0433001 	sub	r3, r3, r1
8002557c:	e1a03283 	lsl	r3, r3, #5
80025580:	e0833001 	add	r3, r3, r1
80025584:	e1a02783 	lsl	r2, r3, #15
80025588:	e0422003 	sub	r2, r2, r3
8002558c:	e1a02282 	lsl	r2, r2, #5
80025590:	e0822001 	add	r2, r2, r1
80025594:	e50b200c 	str	r2, [fp, #-12]
80025598:	e59f21f8 	ldr	r2, [pc, #504]	@ 80025798 <allocproc+0x2e0>
8002559c:	e51b300c 	ldr	r3, [fp, #-12]
800255a0:	e283300c 	add	r3, r3, #12
800255a4:	e1a03103 	lsl	r3, r3, #2
800255a8:	e0823003 	add	r3, r2, r3
800255ac:	e3a02001 	mov	r2, #1
800255b0:	e5832004 	str	r2, [r3, #4]
800255b4:	e51b3008 	ldr	r3, [fp, #-8]
800255b8:	e5932010 	ldr	r2, [r3, #16]
800255bc:	e59f11d4 	ldr	r1, [pc, #468]	@ 80025798 <allocproc+0x2e0>
800255c0:	e51b300c 	ldr	r3, [fp, #-12]
800255c4:	e283304c 	add	r3, r3, #76	@ 0x4c
800255c8:	e1a03103 	lsl	r3, r3, #2
800255cc:	e0813003 	add	r3, r1, r3
800255d0:	e5832004 	str	r2, [r3, #4]
800255d4:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
800255d8:	e3530000 	cmp	r3, #0
800255dc:	1a000007 	bne	80025600 <allocproc+0x148>
800255e0:	e59f21b0 	ldr	r2, [pc, #432]	@ 80025798 <allocproc+0x2e0>
800255e4:	e51b300c 	ldr	r3, [fp, #-12]
800255e8:	e283308c 	add	r3, r3, #140	@ 0x8c
800255ec:	e1a03103 	lsl	r3, r3, #2
800255f0:	e0823003 	add	r3, r2, r3
800255f4:	e3a02001 	mov	r2, #1
800255f8:	e5832004 	str	r2, [r3, #4]
800255fc:	ea000013 	b	80025650 <allocproc+0x198>
80025600:	e51b0018 	ldr	r0, [fp, #-24]	@ 0xffffffe8
80025604:	ebfffe38 	bl	80024eec <getIndexStat>
80025608:	e50b0010 	str	r0, [fp, #-16]
8002560c:	e51b3010 	ldr	r3, [fp, #-16]
80025610:	e3730001 	cmn	r3, #1
80025614:	1a000001 	bne	80025620 <allocproc+0x168>
80025618:	e59f017c 	ldr	r0, [pc, #380]	@ 8002579c <allocproc+0x2e4>
8002561c:	ebfff128 	bl	80021ac4 <panic>
80025620:	e59f2170 	ldr	r2, [pc, #368]	@ 80025798 <allocproc+0x2e0>
80025624:	e51b3010 	ldr	r3, [fp, #-16]
80025628:	e283308c 	add	r3, r3, #140	@ 0x8c
8002562c:	e1a03103 	lsl	r3, r3, #2
80025630:	e0823003 	add	r3, r2, r3
80025634:	e5932004 	ldr	r2, [r3, #4]
80025638:	e59f1158 	ldr	r1, [pc, #344]	@ 80025798 <allocproc+0x2e0>
8002563c:	e51b300c 	ldr	r3, [fp, #-12]
80025640:	e283308c 	add	r3, r3, #140	@ 0x8c
80025644:	e1a03103 	lsl	r3, r3, #2
80025648:	e0813003 	add	r3, r1, r3
8002564c:	e5832004 	str	r2, [r3, #4]
80025650:	e59f2140 	ldr	r2, [pc, #320]	@ 80025798 <allocproc+0x2e0>
80025654:	e51b300c 	ldr	r3, [fp, #-12]
80025658:	e28330cc 	add	r3, r3, #204	@ 0xcc
8002565c:	e1a03103 	lsl	r3, r3, #2
80025660:	e0823003 	add	r3, r2, r3
80025664:	e3a02000 	mov	r2, #0
80025668:	e5832004 	str	r2, [r3, #4]
8002566c:	e59f2124 	ldr	r2, [pc, #292]	@ 80025798 <allocproc+0x2e0>
80025670:	e51b300c 	ldr	r3, [fp, #-12]
80025674:	e2833f43 	add	r3, r3, #268	@ 0x10c
80025678:	e1a03103 	lsl	r3, r3, #2
8002567c:	e0823003 	add	r3, r2, r3
80025680:	e3a02000 	mov	r2, #0
80025684:	e5832004 	str	r2, [r3, #4]
80025688:	e59f0108 	ldr	r0, [pc, #264]	@ 80025798 <allocproc+0x2e0>
8002568c:	eb000499 	bl	800268f8 <release>
80025690:	ebffefe6 	bl	80021630 <alloc_page>
80025694:	e1a02000 	mov	r2, r0
80025698:	e51b3008 	ldr	r3, [fp, #-8]
8002569c:	e5832008 	str	r2, [r3, #8]
800256a0:	e51b3008 	ldr	r3, [fp, #-8]
800256a4:	e5933008 	ldr	r3, [r3, #8]
800256a8:	e3530000 	cmp	r3, #0
800256ac:	1a000008 	bne	800256d4 <allocproc+0x21c>
800256b0:	e51b3008 	ldr	r3, [fp, #-8]
800256b4:	e3a02000 	mov	r2, #0
800256b8:	e5c3200c 	strb	r2, [r3, #12]
800256bc:	e51b3008 	ldr	r3, [fp, #-8]
800256c0:	e5933010 	ldr	r3, [r3, #16]
800256c4:	e1a00003 	mov	r0, r3
800256c8:	ebfffe2d 	bl	80024f84 <procStatRemover>
800256cc:	e3a03000 	mov	r3, #0
800256d0:	ea000029 	b	8002577c <allocproc+0x2c4>
800256d4:	e51b3008 	ldr	r3, [fp, #-8]
800256d8:	e5933008 	ldr	r3, [r3, #8]
800256dc:	e2833a01 	add	r3, r3, #4096	@ 0x1000
800256e0:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
800256e4:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
800256e8:	e2433048 	sub	r3, r3, #72	@ 0x48
800256ec:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
800256f0:	e51b3008 	ldr	r3, [fp, #-8]
800256f4:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
800256f8:	e5832018 	str	r2, [r3, #24]
800256fc:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
80025700:	e2433004 	sub	r3, r3, #4
80025704:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
80025708:	e59f2090 	ldr	r2, [pc, #144]	@ 800257a0 <allocproc+0x2e8>
8002570c:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
80025710:	e5832000 	str	r2, [r3]
80025714:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
80025718:	e2433004 	sub	r3, r3, #4
8002571c:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
80025720:	e51b3008 	ldr	r3, [fp, #-8]
80025724:	e5933008 	ldr	r3, [r3, #8]
80025728:	e2832a01 	add	r2, r3, #4096	@ 0x1000
8002572c:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
80025730:	e5832000 	str	r2, [r3]
80025734:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
80025738:	e2433028 	sub	r3, r3, #40	@ 0x28
8002573c:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
80025740:	e51b3008 	ldr	r3, [fp, #-8]
80025744:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
80025748:	e583201c 	str	r2, [r3, #28]
8002574c:	e51b3008 	ldr	r3, [fp, #-8]
80025750:	e593301c 	ldr	r3, [r3, #28]
80025754:	e3a02028 	mov	r2, #40	@ 0x28
80025758:	e3a01000 	mov	r1, #0
8002575c:	e1a00003 	mov	r0, r3
80025760:	ebffea26 	bl	80020000 <memset>
80025764:	e59f2038 	ldr	r2, [pc, #56]	@ 800257a4 <allocproc+0x2ec>
80025768:	e51b3008 	ldr	r3, [fp, #-8]
8002576c:	e593301c 	ldr	r3, [r3, #28]
80025770:	e2822004 	add	r2, r2, #4
80025774:	e5832024 	str	r2, [r3, #36]	@ 0x24
80025778:	e51b3008 	ldr	r3, [fp, #-8]
8002577c:	e1a00003 	mov	r0, r3
80025780:	e24bd004 	sub	sp, fp, #4
80025784:	e8bd8800 	pop	{fp, pc}
80025788:	800aed64 	.word	0x800aed64
8002578c:	800aed98 	.word	0x800aed98
80025790:	800b0e98 	.word	0x800b0e98
80025794:	8002b014 	.word	0x8002b014
80025798:	800ae830 	.word	0x800ae830
8002579c:	8002a0b8 	.word	0x8002a0b8
800257a0:	800280b8 	.word	0x800280b8
800257a4:	80026140 	.word	0x80026140

800257a8 <error_init>:
800257a8:	e92d4800 	push	{fp, lr}
800257ac:	e28db004 	add	fp, sp, #4
800257b0:	e59f0000 	ldr	r0, [pc]	@ 800257b8 <error_init+0x10>
800257b4:	ebfff0c2 	bl	80021ac4 <panic>
800257b8:	8002a0dc 	.word	0x8002a0dc

800257bc <userinit>:
800257bc:	e92d4810 	push	{r4, fp, lr}
800257c0:	e28db008 	add	fp, sp, #8
800257c4:	e24dd00c 	sub	sp, sp, #12
800257c8:	e3a00000 	mov	r0, #0
800257cc:	ebffff39 	bl	800254b8 <allocproc>
800257d0:	e50b0010 	str	r0, [fp, #-16]
800257d4:	e59f2100 	ldr	r2, [pc, #256]	@ 800258dc <userinit+0x120>
800257d8:	e51b3010 	ldr	r3, [fp, #-16]
800257dc:	e5823000 	str	r3, [r2]
800257e0:	eb000c5b 	bl	80028954 <kpt_alloc>
800257e4:	e1a02000 	mov	r2, r0
800257e8:	e51b3010 	ldr	r3, [fp, #-16]
800257ec:	e5832004 	str	r2, [r3, #4]
800257f0:	e51b3010 	ldr	r3, [fp, #-16]
800257f4:	e5933004 	ldr	r3, [r3, #4]
800257f8:	e3530000 	cmp	r3, #0
800257fc:	1a000001 	bne	80025808 <userinit+0x4c>
80025800:	e59f00d8 	ldr	r0, [pc, #216]	@ 800258e0 <userinit+0x124>
80025804:	ebfff0ae 	bl	80021ac4 <panic>
80025808:	e51b3010 	ldr	r3, [fp, #-16]
8002580c:	e5933004 	ldr	r3, [r3, #4]
80025810:	e59f20cc 	ldr	r2, [pc, #204]	@ 800258e4 <userinit+0x128>
80025814:	e59f10cc 	ldr	r1, [pc, #204]	@ 800258e8 <userinit+0x12c>
80025818:	e1a00003 	mov	r0, r3
8002581c:	eb000d0a 	bl	80028c4c <inituvm>
80025820:	e51b3010 	ldr	r3, [fp, #-16]
80025824:	e3a02a01 	mov	r2, #4096	@ 0x1000
80025828:	e5832000 	str	r2, [r3]
8002582c:	e51b3010 	ldr	r3, [fp, #-16]
80025830:	e5933018 	ldr	r3, [r3, #24]
80025834:	e3a02048 	mov	r2, #72	@ 0x48
80025838:	e3a01000 	mov	r1, #0
8002583c:	e1a00003 	mov	r0, r3
80025840:	ebffe9ee 	bl	80020000 <memset>
80025844:	e51b3010 	ldr	r3, [fp, #-16]
80025848:	e5933018 	ldr	r3, [r3, #24]
8002584c:	e59f2098 	ldr	r2, [pc, #152]	@ 800258ec <userinit+0x130>
80025850:	e5832008 	str	r2, [r3, #8]
80025854:	e51b3010 	ldr	r3, [fp, #-16]
80025858:	e5934018 	ldr	r4, [r3, #24]
8002585c:	ebffeb53 	bl	800205b0 <spsr_usr>
80025860:	e1a03000 	mov	r3, r0
80025864:	e584300c 	str	r3, [r4, #12]
80025868:	e51b3010 	ldr	r3, [fp, #-16]
8002586c:	e5933018 	ldr	r3, [r3, #24]
80025870:	e3a02a01 	mov	r2, #4096	@ 0x1000
80025874:	e5832000 	str	r2, [r3]
80025878:	e51b3010 	ldr	r3, [fp, #-16]
8002587c:	e5933018 	ldr	r3, [r3, #24]
80025880:	e3a02000 	mov	r2, #0
80025884:	e5832004 	str	r2, [r3, #4]
80025888:	e51b3010 	ldr	r3, [fp, #-16]
8002588c:	e5933018 	ldr	r3, [r3, #24]
80025890:	e3a02000 	mov	r2, #0
80025894:	e5832044 	str	r2, [r3, #68]	@ 0x44
80025898:	e51b3010 	ldr	r3, [fp, #-16]
8002589c:	e283306c 	add	r3, r3, #108	@ 0x6c
800258a0:	e3a02010 	mov	r2, #16
800258a4:	e59f1044 	ldr	r1, [pc, #68]	@ 800258f0 <userinit+0x134>
800258a8:	e1a00003 	mov	r0, r3
800258ac:	ebffeae7 	bl	80020450 <safestrcpy>
800258b0:	e59f003c 	ldr	r0, [pc, #60]	@ 800258f4 <userinit+0x138>
800258b4:	ebfffa22 	bl	80024144 <namei>
800258b8:	e1a02000 	mov	r2, r0
800258bc:	e51b3010 	ldr	r3, [fp, #-16]
800258c0:	e5832068 	str	r2, [r3, #104]	@ 0x68
800258c4:	e51b3010 	ldr	r3, [fp, #-16]
800258c8:	e3a02003 	mov	r2, #3
800258cc:	e5c3200c 	strb	r2, [r3, #12]
800258d0:	e1a00000 	nop			@ (mov r0, r0)
800258d4:	e24bd008 	sub	sp, fp, #8
800258d8:	e8bd8810 	pop	{r4, fp, pc}
800258dc:	800b0e98 	.word	0x800b0e98
800258e0:	8002a0fc 	.word	0x8002a0fc
800258e4:	00000034 	.word	0x00000034
800258e8:	8002b0b4 	.word	0x8002b0b4
800258ec:	800257a8 	.word	0x800257a8
800258f0:	8002a118 	.word	0x8002a118
800258f4:	8002a124 	.word	0x8002a124

800258f8 <growproc>:
800258f8:	e92d4800 	push	{fp, lr}
800258fc:	e28db004 	add	fp, sp, #4
80025900:	e24dd010 	sub	sp, sp, #16
80025904:	e50b0010 	str	r0, [fp, #-16]
80025908:	e59f30d0 	ldr	r3, [pc, #208]	@ 800259e0 <growproc+0xe8>
8002590c:	e5933000 	ldr	r3, [r3]
80025910:	e5933000 	ldr	r3, [r3]
80025914:	e50b3008 	str	r3, [fp, #-8]
80025918:	e51b3010 	ldr	r3, [fp, #-16]
8002591c:	e3530000 	cmp	r3, #0
80025920:	da00000f 	ble	80025964 <growproc+0x6c>
80025924:	e59f30b4 	ldr	r3, [pc, #180]	@ 800259e0 <growproc+0xe8>
80025928:	e5933000 	ldr	r3, [r3]
8002592c:	e5930004 	ldr	r0, [r3, #4]
80025930:	e51b2010 	ldr	r2, [fp, #-16]
80025934:	e51b3008 	ldr	r3, [fp, #-8]
80025938:	e0823003 	add	r3, r2, r3
8002593c:	e1a02003 	mov	r2, r3
80025940:	e51b1008 	ldr	r1, [fp, #-8]
80025944:	eb000d2e 	bl	80028e04 <allocuvm>
80025948:	e1a03000 	mov	r3, r0
8002594c:	e50b3008 	str	r3, [fp, #-8]
80025950:	e51b3008 	ldr	r3, [fp, #-8]
80025954:	e3530000 	cmp	r3, #0
80025958:	1a000014 	bne	800259b0 <growproc+0xb8>
8002595c:	e3e03000 	mvn	r3, #0
80025960:	ea00001b 	b	800259d4 <growproc+0xdc>
80025964:	e51b3010 	ldr	r3, [fp, #-16]
80025968:	e3530000 	cmp	r3, #0
8002596c:	aa00000f 	bge	800259b0 <growproc+0xb8>
80025970:	e59f3068 	ldr	r3, [pc, #104]	@ 800259e0 <growproc+0xe8>
80025974:	e5933000 	ldr	r3, [r3]
80025978:	e5930004 	ldr	r0, [r3, #4]
8002597c:	e51b2010 	ldr	r2, [fp, #-16]
80025980:	e51b3008 	ldr	r3, [fp, #-8]
80025984:	e0823003 	add	r3, r2, r3
80025988:	e1a02003 	mov	r2, r3
8002598c:	e51b1008 	ldr	r1, [fp, #-8]
80025990:	eb000d5a 	bl	80028f00 <deallocuvm>
80025994:	e1a03000 	mov	r3, r0
80025998:	e50b3008 	str	r3, [fp, #-8]
8002599c:	e51b3008 	ldr	r3, [fp, #-8]
800259a0:	e3530000 	cmp	r3, #0
800259a4:	1a000001 	bne	800259b0 <growproc+0xb8>
800259a8:	e3e03000 	mvn	r3, #0
800259ac:	ea000008 	b	800259d4 <growproc+0xdc>
800259b0:	e59f3028 	ldr	r3, [pc, #40]	@ 800259e0 <growproc+0xe8>
800259b4:	e5933000 	ldr	r3, [r3]
800259b8:	e51b2008 	ldr	r2, [fp, #-8]
800259bc:	e5832000 	str	r2, [r3]
800259c0:	e59f3018 	ldr	r3, [pc, #24]	@ 800259e0 <growproc+0xe8>
800259c4:	e5933000 	ldr	r3, [r3]
800259c8:	e1a00003 	mov	r0, r3
800259cc:	eb000c87 	bl	80028bf0 <switchuvm>
800259d0:	e3a03000 	mov	r3, #0
800259d4:	e1a00003 	mov	r0, r3
800259d8:	e24bd004 	sub	sp, fp, #4
800259dc:	e8bd8800 	pop	{fp, pc}
800259e0:	800b0e9c 	.word	0x800b0e9c

800259e4 <fork>:
800259e4:	e92d4800 	push	{fp, lr}
800259e8:	e28db004 	add	fp, sp, #4
800259ec:	e24dd010 	sub	sp, sp, #16
800259f0:	e59f31d8 	ldr	r3, [pc, #472]	@ 80025bd0 <fork+0x1ec>
800259f4:	e5933000 	ldr	r3, [r3]
800259f8:	e5933010 	ldr	r3, [r3, #16]
800259fc:	e1a00003 	mov	r0, r3
80025a00:	ebfffeac 	bl	800254b8 <allocproc>
80025a04:	e50b000c 	str	r0, [fp, #-12]
80025a08:	e51b300c 	ldr	r3, [fp, #-12]
80025a0c:	e3530000 	cmp	r3, #0
80025a10:	1a000001 	bne	80025a1c <fork+0x38>
80025a14:	e3e03000 	mvn	r3, #0
80025a18:	ea000069 	b	80025bc4 <fork+0x1e0>
80025a1c:	e59f31ac 	ldr	r3, [pc, #428]	@ 80025bd0 <fork+0x1ec>
80025a20:	e5933000 	ldr	r3, [r3]
80025a24:	e5932004 	ldr	r2, [r3, #4]
80025a28:	e59f31a0 	ldr	r3, [pc, #416]	@ 80025bd0 <fork+0x1ec>
80025a2c:	e5933000 	ldr	r3, [r3]
80025a30:	e5933000 	ldr	r3, [r3]
80025a34:	e1a01003 	mov	r1, r3
80025a38:	e1a00002 	mov	r0, r2
80025a3c:	eb000dbe 	bl	8002913c <copyuvm>
80025a40:	e1a02000 	mov	r2, r0
80025a44:	e51b300c 	ldr	r3, [fp, #-12]
80025a48:	e5832004 	str	r2, [r3, #4]
80025a4c:	e51b300c 	ldr	r3, [fp, #-12]
80025a50:	e5933004 	ldr	r3, [r3, #4]
80025a54:	e3530000 	cmp	r3, #0
80025a58:	1a00000f 	bne	80025a9c <fork+0xb8>
80025a5c:	e51b300c 	ldr	r3, [fp, #-12]
80025a60:	e5933008 	ldr	r3, [r3, #8]
80025a64:	e1a00003 	mov	r0, r3
80025a68:	ebffeee6 	bl	80021608 <free_page>
80025a6c:	e51b300c 	ldr	r3, [fp, #-12]
80025a70:	e3a02000 	mov	r2, #0
80025a74:	e5832008 	str	r2, [r3, #8]
80025a78:	e51b300c 	ldr	r3, [fp, #-12]
80025a7c:	e3a02000 	mov	r2, #0
80025a80:	e5c3200c 	strb	r2, [r3, #12]
80025a84:	e51b300c 	ldr	r3, [fp, #-12]
80025a88:	e5933010 	ldr	r3, [r3, #16]
80025a8c:	e1a00003 	mov	r0, r3
80025a90:	ebfffd3b 	bl	80024f84 <procStatRemover>
80025a94:	e3e03000 	mvn	r3, #0
80025a98:	ea000049 	b	80025bc4 <fork+0x1e0>
80025a9c:	e59f312c 	ldr	r3, [pc, #300]	@ 80025bd0 <fork+0x1ec>
80025aa0:	e5933000 	ldr	r3, [r3]
80025aa4:	e5932000 	ldr	r2, [r3]
80025aa8:	e51b300c 	ldr	r3, [fp, #-12]
80025aac:	e5832000 	str	r2, [r3]
80025ab0:	e59f3118 	ldr	r3, [pc, #280]	@ 80025bd0 <fork+0x1ec>
80025ab4:	e5932000 	ldr	r2, [r3]
80025ab8:	e51b300c 	ldr	r3, [fp, #-12]
80025abc:	e5832014 	str	r2, [r3, #20]
80025ac0:	e59f3108 	ldr	r3, [pc, #264]	@ 80025bd0 <fork+0x1ec>
80025ac4:	e5933000 	ldr	r3, [r3]
80025ac8:	e5932018 	ldr	r2, [r3, #24]
80025acc:	e51b300c 	ldr	r3, [fp, #-12]
80025ad0:	e5933018 	ldr	r3, [r3, #24]
80025ad4:	e1a00003 	mov	r0, r3
80025ad8:	e1a01002 	mov	r1, r2
80025adc:	e3a03048 	mov	r3, #72	@ 0x48
80025ae0:	e1a02003 	mov	r2, r3
80025ae4:	ebffe9f6 	bl	800202c4 <memcpy>
80025ae8:	e51b300c 	ldr	r3, [fp, #-12]
80025aec:	e5933018 	ldr	r3, [r3, #24]
80025af0:	e3a02000 	mov	r2, #0
80025af4:	e5832010 	str	r2, [r3, #16]
80025af8:	e3a03000 	mov	r3, #0
80025afc:	e50b3008 	str	r3, [fp, #-8]
80025b00:	ea000015 	b	80025b5c <fork+0x178>
80025b04:	e59f30c4 	ldr	r3, [pc, #196]	@ 80025bd0 <fork+0x1ec>
80025b08:	e5933000 	ldr	r3, [r3]
80025b0c:	e51b2008 	ldr	r2, [fp, #-8]
80025b10:	e282200a 	add	r2, r2, #10
80025b14:	e7933102 	ldr	r3, [r3, r2, lsl #2]
80025b18:	e3530000 	cmp	r3, #0
80025b1c:	0a00000b 	beq	80025b50 <fork+0x16c>
80025b20:	e59f30a8 	ldr	r3, [pc, #168]	@ 80025bd0 <fork+0x1ec>
80025b24:	e5933000 	ldr	r3, [r3]
80025b28:	e51b2008 	ldr	r2, [fp, #-8]
80025b2c:	e282200a 	add	r2, r2, #10
80025b30:	e7933102 	ldr	r3, [r3, r2, lsl #2]
80025b34:	e1a00003 	mov	r0, r3
80025b38:	ebfff2ca 	bl	80022668 <filedup>
80025b3c:	e1a01000 	mov	r1, r0
80025b40:	e51b300c 	ldr	r3, [fp, #-12]
80025b44:	e51b2008 	ldr	r2, [fp, #-8]
80025b48:	e282200a 	add	r2, r2, #10
80025b4c:	e7831102 	str	r1, [r3, r2, lsl #2]
80025b50:	e51b3008 	ldr	r3, [fp, #-8]
80025b54:	e2833001 	add	r3, r3, #1
80025b58:	e50b3008 	str	r3, [fp, #-8]
80025b5c:	e51b3008 	ldr	r3, [fp, #-8]
80025b60:	e353000f 	cmp	r3, #15
80025b64:	daffffe6 	ble	80025b04 <fork+0x120>
80025b68:	e59f3060 	ldr	r3, [pc, #96]	@ 80025bd0 <fork+0x1ec>
80025b6c:	e5933000 	ldr	r3, [r3]
80025b70:	e5933068 	ldr	r3, [r3, #104]	@ 0x68
80025b74:	e1a00003 	mov	r0, r3
80025b78:	ebfff58c 	bl	800231b0 <idup>
80025b7c:	e1a02000 	mov	r2, r0
80025b80:	e51b300c 	ldr	r3, [fp, #-12]
80025b84:	e5832068 	str	r2, [r3, #104]	@ 0x68
80025b88:	e51b300c 	ldr	r3, [fp, #-12]
80025b8c:	e5933010 	ldr	r3, [r3, #16]
80025b90:	e50b3010 	str	r3, [fp, #-16]
80025b94:	e51b300c 	ldr	r3, [fp, #-12]
80025b98:	e3a02003 	mov	r2, #3
80025b9c:	e5c3200c 	strb	r2, [r3, #12]
80025ba0:	e51b300c 	ldr	r3, [fp, #-12]
80025ba4:	e283006c 	add	r0, r3, #108	@ 0x6c
80025ba8:	e59f3020 	ldr	r3, [pc, #32]	@ 80025bd0 <fork+0x1ec>
80025bac:	e5933000 	ldr	r3, [r3]
80025bb0:	e283306c 	add	r3, r3, #108	@ 0x6c
80025bb4:	e3a02010 	mov	r2, #16
80025bb8:	e1a01003 	mov	r1, r3
80025bbc:	ebffea23 	bl	80020450 <safestrcpy>
80025bc0:	e51b3010 	ldr	r3, [fp, #-16]
80025bc4:	e1a00003 	mov	r0, r3
80025bc8:	e24bd004 	sub	sp, fp, #4
80025bcc:	e8bd8800 	pop	{fp, pc}
80025bd0:	800b0e9c 	.word	0x800b0e9c

80025bd4 <exit>:
80025bd4:	e92d4800 	push	{fp, lr}
80025bd8:	e28db004 	add	fp, sp, #4
80025bdc:	e24dd008 	sub	sp, sp, #8
80025be0:	e59f3158 	ldr	r3, [pc, #344]	@ 80025d40 <exit+0x16c>
80025be4:	e5932000 	ldr	r2, [r3]
80025be8:	e59f3154 	ldr	r3, [pc, #340]	@ 80025d44 <exit+0x170>
80025bec:	e5933000 	ldr	r3, [r3]
80025bf0:	e1520003 	cmp	r2, r3
80025bf4:	1a000001 	bne	80025c00 <exit+0x2c>
80025bf8:	e59f0148 	ldr	r0, [pc, #328]	@ 80025d48 <exit+0x174>
80025bfc:	ebffefb0 	bl	80021ac4 <panic>
80025c00:	e3a03000 	mov	r3, #0
80025c04:	e50b300c 	str	r3, [fp, #-12]
80025c08:	ea000016 	b	80025c68 <exit+0x94>
80025c0c:	e59f312c 	ldr	r3, [pc, #300]	@ 80025d40 <exit+0x16c>
80025c10:	e5933000 	ldr	r3, [r3]
80025c14:	e51b200c 	ldr	r2, [fp, #-12]
80025c18:	e282200a 	add	r2, r2, #10
80025c1c:	e7933102 	ldr	r3, [r3, r2, lsl #2]
80025c20:	e3530000 	cmp	r3, #0
80025c24:	0a00000c 	beq	80025c5c <exit+0x88>
80025c28:	e59f3110 	ldr	r3, [pc, #272]	@ 80025d40 <exit+0x16c>
80025c2c:	e5933000 	ldr	r3, [r3]
80025c30:	e51b200c 	ldr	r2, [fp, #-12]
80025c34:	e282200a 	add	r2, r2, #10
80025c38:	e7933102 	ldr	r3, [r3, r2, lsl #2]
80025c3c:	e1a00003 	mov	r0, r3
80025c40:	ebfff2a1 	bl	800226cc <fileclose>
80025c44:	e59f30f4 	ldr	r3, [pc, #244]	@ 80025d40 <exit+0x16c>
80025c48:	e5933000 	ldr	r3, [r3]
80025c4c:	e51b200c 	ldr	r2, [fp, #-12]
80025c50:	e282200a 	add	r2, r2, #10
80025c54:	e3a01000 	mov	r1, #0
80025c58:	e7831102 	str	r1, [r3, r2, lsl #2]
80025c5c:	e51b300c 	ldr	r3, [fp, #-12]
80025c60:	e2833001 	add	r3, r3, #1
80025c64:	e50b300c 	str	r3, [fp, #-12]
80025c68:	e51b300c 	ldr	r3, [fp, #-12]
80025c6c:	e353000f 	cmp	r3, #15
80025c70:	daffffe5 	ble	80025c0c <exit+0x38>
80025c74:	e59f30c4 	ldr	r3, [pc, #196]	@ 80025d40 <exit+0x16c>
80025c78:	e5933000 	ldr	r3, [r3]
80025c7c:	e5933068 	ldr	r3, [r3, #104]	@ 0x68
80025c80:	e1a00003 	mov	r0, r3
80025c84:	ebfff5e1 	bl	80023410 <iput>
80025c88:	e59f30b0 	ldr	r3, [pc, #176]	@ 80025d40 <exit+0x16c>
80025c8c:	e5933000 	ldr	r3, [r3]
80025c90:	e3a02000 	mov	r2, #0
80025c94:	e5832068 	str	r2, [r3, #104]	@ 0x68
80025c98:	e59f00ac 	ldr	r0, [pc, #172]	@ 80025d4c <exit+0x178>
80025c9c:	eb00030a 	bl	800268cc <acquire>
80025ca0:	e59f3098 	ldr	r3, [pc, #152]	@ 80025d40 <exit+0x16c>
80025ca4:	e5933000 	ldr	r3, [r3]
80025ca8:	e5933014 	ldr	r3, [r3, #20]
80025cac:	e1a00003 	mov	r0, r3
80025cb0:	eb000166 	bl	80026250 <wakeup1>
80025cb4:	e59f3094 	ldr	r3, [pc, #148]	@ 80025d50 <exit+0x17c>
80025cb8:	e50b3008 	str	r3, [fp, #-8]
80025cbc:	ea000014 	b	80025d14 <exit+0x140>
80025cc0:	e51b3008 	ldr	r3, [fp, #-8]
80025cc4:	e5932014 	ldr	r2, [r3, #20]
80025cc8:	e59f3070 	ldr	r3, [pc, #112]	@ 80025d40 <exit+0x16c>
80025ccc:	e5933000 	ldr	r3, [r3]
80025cd0:	e1520003 	cmp	r2, r3
80025cd4:	1a00000b 	bne	80025d08 <exit+0x134>
80025cd8:	e59f3064 	ldr	r3, [pc, #100]	@ 80025d44 <exit+0x170>
80025cdc:	e5932000 	ldr	r2, [r3]
80025ce0:	e51b3008 	ldr	r3, [fp, #-8]
80025ce4:	e5832014 	str	r2, [r3, #20]
80025ce8:	e51b3008 	ldr	r3, [fp, #-8]
80025cec:	e5d3300c 	ldrb	r3, [r3, #12]
80025cf0:	e3530005 	cmp	r3, #5
80025cf4:	1a000003 	bne	80025d08 <exit+0x134>
80025cf8:	e59f3044 	ldr	r3, [pc, #68]	@ 80025d44 <exit+0x170>
80025cfc:	e5933000 	ldr	r3, [r3]
80025d00:	e1a00003 	mov	r0, r3
80025d04:	eb000151 	bl	80026250 <wakeup1>
80025d08:	e51b3008 	ldr	r3, [fp, #-8]
80025d0c:	e2833084 	add	r3, r3, #132	@ 0x84
80025d10:	e50b3008 	str	r3, [fp, #-8]
80025d14:	e51b3008 	ldr	r3, [fp, #-8]
80025d18:	e59f2034 	ldr	r2, [pc, #52]	@ 80025d54 <exit+0x180>
80025d1c:	e1530002 	cmp	r3, r2
80025d20:	3affffe6 	bcc	80025cc0 <exit+0xec>
80025d24:	e59f3014 	ldr	r3, [pc, #20]	@ 80025d40 <exit+0x16c>
80025d28:	e5933000 	ldr	r3, [r3]
80025d2c:	e3a02005 	mov	r2, #5
80025d30:	e5c3200c 	strb	r2, [r3, #12]
80025d34:	eb0000b9 	bl	80026020 <sched>
80025d38:	e59f0018 	ldr	r0, [pc, #24]	@ 80025d58 <exit+0x184>
80025d3c:	ebffef60 	bl	80021ac4 <panic>
80025d40:	800b0e9c 	.word	0x800b0e9c
80025d44:	800b0e98 	.word	0x800b0e98
80025d48:	8002a128 	.word	0x8002a128
80025d4c:	800aed64 	.word	0x800aed64
80025d50:	800aed98 	.word	0x800aed98
80025d54:	800b0e98 	.word	0x800b0e98
80025d58:	8002a138 	.word	0x8002a138

80025d5c <wait>:
80025d5c:	e92d4800 	push	{fp, lr}
80025d60:	e28db004 	add	fp, sp, #4
80025d64:	e24dd010 	sub	sp, sp, #16
80025d68:	e59f0144 	ldr	r0, [pc, #324]	@ 80025eb4 <wait+0x158>
80025d6c:	eb0002d6 	bl	800268cc <acquire>
80025d70:	e3a03000 	mov	r3, #0
80025d74:	e50b300c 	str	r3, [fp, #-12]
80025d78:	e59f3138 	ldr	r3, [pc, #312]	@ 80025eb8 <wait+0x15c>
80025d7c:	e50b3008 	str	r3, [fp, #-8]
80025d80:	ea000032 	b	80025e50 <wait+0xf4>
80025d84:	e51b3008 	ldr	r3, [fp, #-8]
80025d88:	e5932014 	ldr	r2, [r3, #20]
80025d8c:	e59f3128 	ldr	r3, [pc, #296]	@ 80025ebc <wait+0x160>
80025d90:	e5933000 	ldr	r3, [r3]
80025d94:	e1520003 	cmp	r2, r3
80025d98:	1a000028 	bne	80025e40 <wait+0xe4>
80025d9c:	e3a03001 	mov	r3, #1
80025da0:	e50b300c 	str	r3, [fp, #-12]
80025da4:	e51b3008 	ldr	r3, [fp, #-8]
80025da8:	e5d3300c 	ldrb	r3, [r3, #12]
80025dac:	e3530005 	cmp	r3, #5
80025db0:	1a000023 	bne	80025e44 <wait+0xe8>
80025db4:	e51b3008 	ldr	r3, [fp, #-8]
80025db8:	e5933010 	ldr	r3, [r3, #16]
80025dbc:	e50b3010 	str	r3, [fp, #-16]
80025dc0:	e51b3008 	ldr	r3, [fp, #-8]
80025dc4:	e5933008 	ldr	r3, [r3, #8]
80025dc8:	e1a00003 	mov	r0, r3
80025dcc:	ebffee0d 	bl	80021608 <free_page>
80025dd0:	e51b3008 	ldr	r3, [fp, #-8]
80025dd4:	e3a02000 	mov	r2, #0
80025dd8:	e5832008 	str	r2, [r3, #8]
80025ddc:	e51b3008 	ldr	r3, [fp, #-8]
80025de0:	e5933004 	ldr	r3, [r3, #4]
80025de4:	e1a00003 	mov	r0, r3
80025de8:	eb000c8a 	bl	80029018 <freevm>
80025dec:	e51b3008 	ldr	r3, [fp, #-8]
80025df0:	e3a02000 	mov	r2, #0
80025df4:	e5c3200c 	strb	r2, [r3, #12]
80025df8:	e51b3008 	ldr	r3, [fp, #-8]
80025dfc:	e3a02000 	mov	r2, #0
80025e00:	e5832010 	str	r2, [r3, #16]
80025e04:	e51b3008 	ldr	r3, [fp, #-8]
80025e08:	e3a02000 	mov	r2, #0
80025e0c:	e5832014 	str	r2, [r3, #20]
80025e10:	e51b3008 	ldr	r3, [fp, #-8]
80025e14:	e3a02000 	mov	r2, #0
80025e18:	e5c3206c 	strb	r2, [r3, #108]	@ 0x6c
80025e1c:	e51b3008 	ldr	r3, [fp, #-8]
80025e20:	e3a02000 	mov	r2, #0
80025e24:	e5832024 	str	r2, [r3, #36]	@ 0x24
80025e28:	e59f0084 	ldr	r0, [pc, #132]	@ 80025eb4 <wait+0x158>
80025e2c:	eb0002b1 	bl	800268f8 <release>
80025e30:	e51b0010 	ldr	r0, [fp, #-16]
80025e34:	ebfffc52 	bl	80024f84 <procStatRemover>
80025e38:	e51b3010 	ldr	r3, [fp, #-16]
80025e3c:	ea000019 	b	80025ea8 <wait+0x14c>
80025e40:	e1a00000 	nop			@ (mov r0, r0)
80025e44:	e51b3008 	ldr	r3, [fp, #-8]
80025e48:	e2833084 	add	r3, r3, #132	@ 0x84
80025e4c:	e50b3008 	str	r3, [fp, #-8]
80025e50:	e51b3008 	ldr	r3, [fp, #-8]
80025e54:	e59f2064 	ldr	r2, [pc, #100]	@ 80025ec0 <wait+0x164>
80025e58:	e1530002 	cmp	r3, r2
80025e5c:	3affffc8 	bcc	80025d84 <wait+0x28>
80025e60:	e51b300c 	ldr	r3, [fp, #-12]
80025e64:	e3530000 	cmp	r3, #0
80025e68:	0a000004 	beq	80025e80 <wait+0x124>
80025e6c:	e59f3048 	ldr	r3, [pc, #72]	@ 80025ebc <wait+0x160>
80025e70:	e5933000 	ldr	r3, [r3]
80025e74:	e5933024 	ldr	r3, [r3, #36]	@ 0x24
80025e78:	e3530000 	cmp	r3, #0
80025e7c:	0a000003 	beq	80025e90 <wait+0x134>
80025e80:	e59f002c 	ldr	r0, [pc, #44]	@ 80025eb4 <wait+0x158>
80025e84:	eb00029b 	bl	800268f8 <release>
80025e88:	e3e03000 	mvn	r3, #0
80025e8c:	ea000005 	b	80025ea8 <wait+0x14c>
80025e90:	e59f3024 	ldr	r3, [pc, #36]	@ 80025ebc <wait+0x160>
80025e94:	e5933000 	ldr	r3, [r3]
80025e98:	e59f1014 	ldr	r1, [pc, #20]	@ 80025eb4 <wait+0x158>
80025e9c:	e1a00003 	mov	r0, r3
80025ea0:	eb0000b6 	bl	80026180 <sleep>
80025ea4:	eaffffb1 	b	80025d70 <wait+0x14>
80025ea8:	e1a00003 	mov	r0, r3
80025eac:	e24bd004 	sub	sp, fp, #4
80025eb0:	e8bd8800 	pop	{fp, pc}
80025eb4:	800aed64 	.word	0x800aed64
80025eb8:	800aed98 	.word	0x800aed98
80025ebc:	800b0e9c 	.word	0x800b0e9c
80025ec0:	800b0e98 	.word	0x800b0e98

80025ec4 <scheduler>:
80025ec4:	e92d4800 	push	{fp, lr}
80025ec8:	e28db004 	add	fp, sp, #4
80025ecc:	e24dd008 	sub	sp, sp, #8
80025ed0:	ebffe9a8 	bl	80020578 <sti>
80025ed4:	e59f009c 	ldr	r0, [pc, #156]	@ 80025f78 <scheduler+0xb4>
80025ed8:	eb00027b 	bl	800268cc <acquire>
80025edc:	e59f3098 	ldr	r3, [pc, #152]	@ 80025f7c <scheduler+0xb8>
80025ee0:	e50b3008 	str	r3, [fp, #-8]
80025ee4:	ea00001c 	b	80025f5c <scheduler+0x98>
80025ee8:	e51b3008 	ldr	r3, [fp, #-8]
80025eec:	e5d3300c 	ldrb	r3, [r3, #12]
80025ef0:	e3530003 	cmp	r3, #3
80025ef4:	1a000014 	bne	80025f4c <scheduler+0x88>
80025ef8:	e59f2080 	ldr	r2, [pc, #128]	@ 80025f80 <scheduler+0xbc>
80025efc:	e51b3008 	ldr	r3, [fp, #-8]
80025f00:	e5823000 	str	r3, [r2]
80025f04:	e51b0008 	ldr	r0, [fp, #-8]
80025f08:	eb000b38 	bl	80028bf0 <switchuvm>
80025f0c:	e51b3008 	ldr	r3, [fp, #-8]
80025f10:	e3a02004 	mov	r2, #4
80025f14:	e5c3200c 	strb	r2, [r3, #12]
80025f18:	e59f3064 	ldr	r3, [pc, #100]	@ 80025f84 <scheduler+0xc0>
80025f1c:	e5933000 	ldr	r3, [r3]
80025f20:	e2832004 	add	r2, r3, #4
80025f24:	e59f3054 	ldr	r3, [pc, #84]	@ 80025f80 <scheduler+0xbc>
80025f28:	e5933000 	ldr	r3, [r3]
80025f2c:	e593301c 	ldr	r3, [r3, #28]
80025f30:	e1a01003 	mov	r1, r3
80025f34:	e1a00002 	mov	r0, r2
80025f38:	eb000283 	bl	8002694c <swtch>
80025f3c:	e59f303c 	ldr	r3, [pc, #60]	@ 80025f80 <scheduler+0xbc>
80025f40:	e3a02000 	mov	r2, #0
80025f44:	e5832000 	str	r2, [r3]
80025f48:	ea000000 	b	80025f50 <scheduler+0x8c>
80025f4c:	e1a00000 	nop			@ (mov r0, r0)
80025f50:	e51b3008 	ldr	r3, [fp, #-8]
80025f54:	e2833084 	add	r3, r3, #132	@ 0x84
80025f58:	e50b3008 	str	r3, [fp, #-8]
80025f5c:	e51b3008 	ldr	r3, [fp, #-8]
80025f60:	e59f2020 	ldr	r2, [pc, #32]	@ 80025f88 <scheduler+0xc4>
80025f64:	e1530002 	cmp	r3, r2
80025f68:	3affffde 	bcc	80025ee8 <scheduler+0x24>
80025f6c:	e59f0004 	ldr	r0, [pc, #4]	@ 80025f78 <scheduler+0xb4>
80025f70:	eb000260 	bl	800268f8 <release>
80025f74:	eaffffd5 	b	80025ed0 <scheduler+0xc>
80025f78:	800aed64 	.word	0x800aed64
80025f7c:	800aed98 	.word	0x800aed98
80025f80:	800b0e9c 	.word	0x800b0e9c
80025f84:	800ae824 	.word	0x800ae824
80025f88:	800b0e98 	.word	0x800b0e98

80025f8c <lottery_scheduler>:
80025f8c:	e92d4800 	push	{fp, lr}
80025f90:	e28db004 	add	fp, sp, #4
80025f94:	e24dd008 	sub	sp, sp, #8
80025f98:	ebffe976 	bl	80020578 <sti>
80025f9c:	e59f0070 	ldr	r0, [pc, #112]	@ 80026014 <lottery_scheduler+0x88>
80025fa0:	eb000249 	bl	800268cc <acquire>
80025fa4:	ebfffca7 	bl	80025248 <lottery>
80025fa8:	e50b0008 	str	r0, [fp, #-8]
80025fac:	e51b3008 	ldr	r3, [fp, #-8]
80025fb0:	e3530000 	cmp	r3, #0
80025fb4:	0a000013 	beq	80026008 <lottery_scheduler+0x7c>
80025fb8:	e59f2058 	ldr	r2, [pc, #88]	@ 80026018 <lottery_scheduler+0x8c>
80025fbc:	e51b3008 	ldr	r3, [fp, #-8]
80025fc0:	e5823000 	str	r3, [r2]
80025fc4:	e51b0008 	ldr	r0, [fp, #-8]
80025fc8:	eb000b08 	bl	80028bf0 <switchuvm>
80025fcc:	e51b3008 	ldr	r3, [fp, #-8]
80025fd0:	e3a02004 	mov	r2, #4
80025fd4:	e5c3200c 	strb	r2, [r3, #12]
80025fd8:	e59f303c 	ldr	r3, [pc, #60]	@ 8002601c <lottery_scheduler+0x90>
80025fdc:	e5933000 	ldr	r3, [r3]
80025fe0:	e2832004 	add	r2, r3, #4
80025fe4:	e59f302c 	ldr	r3, [pc, #44]	@ 80026018 <lottery_scheduler+0x8c>
80025fe8:	e5933000 	ldr	r3, [r3]
80025fec:	e593301c 	ldr	r3, [r3, #28]
80025ff0:	e1a01003 	mov	r1, r3
80025ff4:	e1a00002 	mov	r0, r2
80025ff8:	eb000253 	bl	8002694c <swtch>
80025ffc:	e59f3014 	ldr	r3, [pc, #20]	@ 80026018 <lottery_scheduler+0x8c>
80026000:	e3a02000 	mov	r2, #0
80026004:	e5832000 	str	r2, [r3]
80026008:	e59f0004 	ldr	r0, [pc, #4]	@ 80026014 <lottery_scheduler+0x88>
8002600c:	eb000239 	bl	800268f8 <release>
80026010:	eaffffe0 	b	80025f98 <lottery_scheduler+0xc>
80026014:	800aed64 	.word	0x800aed64
80026018:	800b0e9c 	.word	0x800b0e9c
8002601c:	800ae824 	.word	0x800ae824

80026020 <sched>:
80026020:	e92d4800 	push	{fp, lr}
80026024:	e28db004 	add	fp, sp, #4
80026028:	e24dd008 	sub	sp, sp, #8
8002602c:	e59f00b4 	ldr	r0, [pc, #180]	@ 800260e8 <sched+0xc8>
80026030:	eb00023b 	bl	80026924 <holding>
80026034:	e1a03000 	mov	r3, r0
80026038:	e3530000 	cmp	r3, #0
8002603c:	1a000001 	bne	80026048 <sched+0x28>
80026040:	e59f00a4 	ldr	r0, [pc, #164]	@ 800260ec <sched+0xcc>
80026044:	ebffee9e 	bl	80021ac4 <panic>
80026048:	e59f30a0 	ldr	r3, [pc, #160]	@ 800260f0 <sched+0xd0>
8002604c:	e5933000 	ldr	r3, [r3]
80026050:	e593300c 	ldr	r3, [r3, #12]
80026054:	e3530001 	cmp	r3, #1
80026058:	0a000001 	beq	80026064 <sched+0x44>
8002605c:	e59f0090 	ldr	r0, [pc, #144]	@ 800260f4 <sched+0xd4>
80026060:	ebffee97 	bl	80021ac4 <panic>
80026064:	e59f308c 	ldr	r3, [pc, #140]	@ 800260f8 <sched+0xd8>
80026068:	e5933000 	ldr	r3, [r3]
8002606c:	e5d3300c 	ldrb	r3, [r3, #12]
80026070:	e3530004 	cmp	r3, #4
80026074:	1a000001 	bne	80026080 <sched+0x60>
80026078:	e59f007c 	ldr	r0, [pc, #124]	@ 800260fc <sched+0xdc>
8002607c:	ebffee90 	bl	80021ac4 <panic>
80026080:	ebffe95a 	bl	800205f0 <int_enabled>
80026084:	e1a03000 	mov	r3, r0
80026088:	e3530000 	cmp	r3, #0
8002608c:	0a000001 	beq	80026098 <sched+0x78>
80026090:	e59f0068 	ldr	r0, [pc, #104]	@ 80026100 <sched+0xe0>
80026094:	ebffee8a 	bl	80021ac4 <panic>
80026098:	e59f3050 	ldr	r3, [pc, #80]	@ 800260f0 <sched+0xd0>
8002609c:	e5933000 	ldr	r3, [r3]
800260a0:	e5933010 	ldr	r3, [r3, #16]
800260a4:	e50b3008 	str	r3, [fp, #-8]
800260a8:	e59f3048 	ldr	r3, [pc, #72]	@ 800260f8 <sched+0xd8>
800260ac:	e5933000 	ldr	r3, [r3]
800260b0:	e283201c 	add	r2, r3, #28
800260b4:	e59f3034 	ldr	r3, [pc, #52]	@ 800260f0 <sched+0xd0>
800260b8:	e5933000 	ldr	r3, [r3]
800260bc:	e5933004 	ldr	r3, [r3, #4]
800260c0:	e1a01003 	mov	r1, r3
800260c4:	e1a00002 	mov	r0, r2
800260c8:	eb00021f 	bl	8002694c <swtch>
800260cc:	e59f301c 	ldr	r3, [pc, #28]	@ 800260f0 <sched+0xd0>
800260d0:	e5933000 	ldr	r3, [r3]
800260d4:	e51b2008 	ldr	r2, [fp, #-8]
800260d8:	e5832010 	str	r2, [r3, #16]
800260dc:	e1a00000 	nop			@ (mov r0, r0)
800260e0:	e24bd004 	sub	sp, fp, #4
800260e4:	e8bd8800 	pop	{fp, pc}
800260e8:	800aed64 	.word	0x800aed64
800260ec:	8002a144 	.word	0x8002a144
800260f0:	800ae824 	.word	0x800ae824
800260f4:	8002a158 	.word	0x8002a158
800260f8:	800b0e9c 	.word	0x800b0e9c
800260fc:	8002a164 	.word	0x8002a164
80026100:	8002a174 	.word	0x8002a174

80026104 <yield>:
80026104:	e92d4800 	push	{fp, lr}
80026108:	e28db004 	add	fp, sp, #4
8002610c:	e59f0024 	ldr	r0, [pc, #36]	@ 80026138 <yield+0x34>
80026110:	eb0001ed 	bl	800268cc <acquire>
80026114:	e59f3020 	ldr	r3, [pc, #32]	@ 8002613c <yield+0x38>
80026118:	e5933000 	ldr	r3, [r3]
8002611c:	e3a02003 	mov	r2, #3
80026120:	e5c3200c 	strb	r2, [r3, #12]
80026124:	ebffffbd 	bl	80026020 <sched>
80026128:	e59f0008 	ldr	r0, [pc, #8]	@ 80026138 <yield+0x34>
8002612c:	eb0001f1 	bl	800268f8 <release>
80026130:	e1a00000 	nop			@ (mov r0, r0)
80026134:	e8bd8800 	pop	{fp, pc}
80026138:	800aed64 	.word	0x800aed64
8002613c:	800b0e9c 	.word	0x800b0e9c

80026140 <forkret>:
80026140:	e92d4800 	push	{fp, lr}
80026144:	e28db004 	add	fp, sp, #4
80026148:	e59f0028 	ldr	r0, [pc, #40]	@ 80026178 <forkret+0x38>
8002614c:	eb0001e9 	bl	800268f8 <release>
80026150:	e59f3024 	ldr	r3, [pc, #36]	@ 8002617c <forkret+0x3c>
80026154:	e5933000 	ldr	r3, [r3]
80026158:	e3530000 	cmp	r3, #0
8002615c:	0a000003 	beq	80026170 <forkret+0x30>
80026160:	e59f3014 	ldr	r3, [pc, #20]	@ 8002617c <forkret+0x3c>
80026164:	e3a02000 	mov	r2, #0
80026168:	e5832000 	str	r2, [r3]
8002616c:	ebfff80e 	bl	800241ac <initlog>
80026170:	e1a00000 	nop			@ (mov r0, r0)
80026174:	e8bd8800 	pop	{fp, pc}
80026178:	800aed64 	.word	0x800aed64
8002617c:	8002b018 	.word	0x8002b018

80026180 <sleep>:
80026180:	e92d4800 	push	{fp, lr}
80026184:	e28db004 	add	fp, sp, #4
80026188:	e24dd008 	sub	sp, sp, #8
8002618c:	e50b0008 	str	r0, [fp, #-8]
80026190:	e50b100c 	str	r1, [fp, #-12]
80026194:	e59f30a4 	ldr	r3, [pc, #164]	@ 80026240 <sleep+0xc0>
80026198:	e5933000 	ldr	r3, [r3]
8002619c:	e3530000 	cmp	r3, #0
800261a0:	1a000001 	bne	800261ac <sleep+0x2c>
800261a4:	e59f0098 	ldr	r0, [pc, #152]	@ 80026244 <sleep+0xc4>
800261a8:	ebffee45 	bl	80021ac4 <panic>
800261ac:	e51b300c 	ldr	r3, [fp, #-12]
800261b0:	e3530000 	cmp	r3, #0
800261b4:	1a000001 	bne	800261c0 <sleep+0x40>
800261b8:	e59f0088 	ldr	r0, [pc, #136]	@ 80026248 <sleep+0xc8>
800261bc:	ebffee40 	bl	80021ac4 <panic>
800261c0:	e51b300c 	ldr	r3, [fp, #-12]
800261c4:	e59f2080 	ldr	r2, [pc, #128]	@ 8002624c <sleep+0xcc>
800261c8:	e1530002 	cmp	r3, r2
800261cc:	0a000003 	beq	800261e0 <sleep+0x60>
800261d0:	e59f0074 	ldr	r0, [pc, #116]	@ 8002624c <sleep+0xcc>
800261d4:	eb0001bc 	bl	800268cc <acquire>
800261d8:	e51b000c 	ldr	r0, [fp, #-12]
800261dc:	eb0001c5 	bl	800268f8 <release>
800261e0:	e59f3058 	ldr	r3, [pc, #88]	@ 80026240 <sleep+0xc0>
800261e4:	e5933000 	ldr	r3, [r3]
800261e8:	e51b2008 	ldr	r2, [fp, #-8]
800261ec:	e5832020 	str	r2, [r3, #32]
800261f0:	e59f3048 	ldr	r3, [pc, #72]	@ 80026240 <sleep+0xc0>
800261f4:	e5933000 	ldr	r3, [r3]
800261f8:	e3a02002 	mov	r2, #2
800261fc:	e5c3200c 	strb	r2, [r3, #12]
80026200:	ebffff86 	bl	80026020 <sched>
80026204:	e59f3034 	ldr	r3, [pc, #52]	@ 80026240 <sleep+0xc0>
80026208:	e5933000 	ldr	r3, [r3]
8002620c:	e3a02000 	mov	r2, #0
80026210:	e5832020 	str	r2, [r3, #32]
80026214:	e51b300c 	ldr	r3, [fp, #-12]
80026218:	e59f202c 	ldr	r2, [pc, #44]	@ 8002624c <sleep+0xcc>
8002621c:	e1530002 	cmp	r3, r2
80026220:	0a000003 	beq	80026234 <sleep+0xb4>
80026224:	e59f0020 	ldr	r0, [pc, #32]	@ 8002624c <sleep+0xcc>
80026228:	eb0001b2 	bl	800268f8 <release>
8002622c:	e51b000c 	ldr	r0, [fp, #-12]
80026230:	eb0001a5 	bl	800268cc <acquire>
80026234:	e1a00000 	nop			@ (mov r0, r0)
80026238:	e24bd004 	sub	sp, fp, #4
8002623c:	e8bd8800 	pop	{fp, pc}
80026240:	800b0e9c 	.word	0x800b0e9c
80026244:	8002a188 	.word	0x8002a188
80026248:	8002a190 	.word	0x8002a190
8002624c:	800aed64 	.word	0x800aed64

80026250 <wakeup1>:
80026250:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
80026254:	e28db000 	add	fp, sp, #0
80026258:	e24dd014 	sub	sp, sp, #20
8002625c:	e50b0010 	str	r0, [fp, #-16]
80026260:	e59f3064 	ldr	r3, [pc, #100]	@ 800262cc <wakeup1+0x7c>
80026264:	e50b3008 	str	r3, [fp, #-8]
80026268:	ea00000e 	b	800262a8 <wakeup1+0x58>
8002626c:	e51b3008 	ldr	r3, [fp, #-8]
80026270:	e5d3300c 	ldrb	r3, [r3, #12]
80026274:	e3530002 	cmp	r3, #2
80026278:	1a000007 	bne	8002629c <wakeup1+0x4c>
8002627c:	e51b3008 	ldr	r3, [fp, #-8]
80026280:	e5933020 	ldr	r3, [r3, #32]
80026284:	e51b2010 	ldr	r2, [fp, #-16]
80026288:	e1520003 	cmp	r2, r3
8002628c:	1a000002 	bne	8002629c <wakeup1+0x4c>
80026290:	e51b3008 	ldr	r3, [fp, #-8]
80026294:	e3a02003 	mov	r2, #3
80026298:	e5c3200c 	strb	r2, [r3, #12]
8002629c:	e51b3008 	ldr	r3, [fp, #-8]
800262a0:	e2833084 	add	r3, r3, #132	@ 0x84
800262a4:	e50b3008 	str	r3, [fp, #-8]
800262a8:	e51b3008 	ldr	r3, [fp, #-8]
800262ac:	e59f201c 	ldr	r2, [pc, #28]	@ 800262d0 <wakeup1+0x80>
800262b0:	e1530002 	cmp	r3, r2
800262b4:	3affffec 	bcc	8002626c <wakeup1+0x1c>
800262b8:	e1a00000 	nop			@ (mov r0, r0)
800262bc:	e1a00000 	nop			@ (mov r0, r0)
800262c0:	e28bd000 	add	sp, fp, #0
800262c4:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
800262c8:	e12fff1e 	bx	lr
800262cc:	800aed98 	.word	0x800aed98
800262d0:	800b0e98 	.word	0x800b0e98

800262d4 <wakeup2>:
800262d4:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
800262d8:	e28db000 	add	fp, sp, #0
800262dc:	e24dd014 	sub	sp, sp, #20
800262e0:	e50b0010 	str	r0, [fp, #-16]
800262e4:	e59f308c 	ldr	r3, [pc, #140]	@ 80026378 <wakeup2+0xa4>
800262e8:	e50b3008 	str	r3, [fp, #-8]
800262ec:	ea000018 	b	80026354 <wakeup2+0x80>
800262f0:	e51b3008 	ldr	r3, [fp, #-8]
800262f4:	e5d3300c 	ldrb	r3, [r3, #12]
800262f8:	e3530002 	cmp	r3, #2
800262fc:	1a000011 	bne	80026348 <wakeup2+0x74>
80026300:	e51b3008 	ldr	r3, [fp, #-8]
80026304:	e5933020 	ldr	r3, [r3, #32]
80026308:	e51b2010 	ldr	r2, [fp, #-16]
8002630c:	e1520003 	cmp	r2, r3
80026310:	1a00000c 	bne	80026348 <wakeup2+0x74>
80026314:	e51b3008 	ldr	r3, [fp, #-8]
80026318:	e5933080 	ldr	r3, [r3, #128]	@ 0x80
8002631c:	e3530000 	cmp	r3, #0
80026320:	da000005 	ble	8002633c <wakeup2+0x68>
80026324:	e51b3008 	ldr	r3, [fp, #-8]
80026328:	e5933080 	ldr	r3, [r3, #128]	@ 0x80
8002632c:	e2432001 	sub	r2, r3, #1
80026330:	e51b3008 	ldr	r3, [fp, #-8]
80026334:	e5832080 	str	r2, [r3, #128]	@ 0x80
80026338:	ea000002 	b	80026348 <wakeup2+0x74>
8002633c:	e51b3008 	ldr	r3, [fp, #-8]
80026340:	e3a02003 	mov	r2, #3
80026344:	e5c3200c 	strb	r2, [r3, #12]
80026348:	e51b3008 	ldr	r3, [fp, #-8]
8002634c:	e2833084 	add	r3, r3, #132	@ 0x84
80026350:	e50b3008 	str	r3, [fp, #-8]
80026354:	e51b3008 	ldr	r3, [fp, #-8]
80026358:	e59f201c 	ldr	r2, [pc, #28]	@ 8002637c <wakeup2+0xa8>
8002635c:	e1530002 	cmp	r3, r2
80026360:	3affffe2 	bcc	800262f0 <wakeup2+0x1c>
80026364:	e1a00000 	nop			@ (mov r0, r0)
80026368:	e1a00000 	nop			@ (mov r0, r0)
8002636c:	e28bd000 	add	sp, fp, #0
80026370:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
80026374:	e12fff1e 	bx	lr
80026378:	800aed98 	.word	0x800aed98
8002637c:	800b0e98 	.word	0x800b0e98

80026380 <wakeup>:
80026380:	e92d4800 	push	{fp, lr}
80026384:	e28db004 	add	fp, sp, #4
80026388:	e24dd008 	sub	sp, sp, #8
8002638c:	e50b0008 	str	r0, [fp, #-8]
80026390:	e59f0038 	ldr	r0, [pc, #56]	@ 800263d0 <wakeup+0x50>
80026394:	eb00014c 	bl	800268cc <acquire>
80026398:	e51b3008 	ldr	r3, [fp, #-8]
8002639c:	e59f2030 	ldr	r2, [pc, #48]	@ 800263d4 <wakeup+0x54>
800263a0:	e1530002 	cmp	r3, r2
800263a4:	1a000002 	bne	800263b4 <wakeup+0x34>
800263a8:	e51b0008 	ldr	r0, [fp, #-8]
800263ac:	ebffffc8 	bl	800262d4 <wakeup2>
800263b0:	ea000001 	b	800263bc <wakeup+0x3c>
800263b4:	e51b0008 	ldr	r0, [fp, #-8]
800263b8:	ebffffa4 	bl	80026250 <wakeup1>
800263bc:	e59f000c 	ldr	r0, [pc, #12]	@ 800263d0 <wakeup+0x50>
800263c0:	eb00014c 	bl	800268f8 <release>
800263c4:	e1a00000 	nop			@ (mov r0, r0)
800263c8:	e24bd004 	sub	sp, fp, #4
800263cc:	e8bd8800 	pop	{fp, pc}
800263d0:	800aed64 	.word	0x800aed64
800263d4:	800b0f98 	.word	0x800b0f98

800263d8 <kill>:
800263d8:	e92d4800 	push	{fp, lr}
800263dc:	e28db004 	add	fp, sp, #4
800263e0:	e24dd010 	sub	sp, sp, #16
800263e4:	e50b0010 	str	r0, [fp, #-16]
800263e8:	e59f008c 	ldr	r0, [pc, #140]	@ 8002647c <kill+0xa4>
800263ec:	eb000136 	bl	800268cc <acquire>
800263f0:	e59f3088 	ldr	r3, [pc, #136]	@ 80026480 <kill+0xa8>
800263f4:	e50b3008 	str	r3, [fp, #-8]
800263f8:	ea000015 	b	80026454 <kill+0x7c>
800263fc:	e51b3008 	ldr	r3, [fp, #-8]
80026400:	e5933010 	ldr	r3, [r3, #16]
80026404:	e51b2010 	ldr	r2, [fp, #-16]
80026408:	e1520003 	cmp	r2, r3
8002640c:	1a00000d 	bne	80026448 <kill+0x70>
80026410:	e51b3008 	ldr	r3, [fp, #-8]
80026414:	e3a02001 	mov	r2, #1
80026418:	e5832024 	str	r2, [r3, #36]	@ 0x24
8002641c:	e51b3008 	ldr	r3, [fp, #-8]
80026420:	e5d3300c 	ldrb	r3, [r3, #12]
80026424:	e3530002 	cmp	r3, #2
80026428:	1a000002 	bne	80026438 <kill+0x60>
8002642c:	e51b3008 	ldr	r3, [fp, #-8]
80026430:	e3a02003 	mov	r2, #3
80026434:	e5c3200c 	strb	r2, [r3, #12]
80026438:	e59f003c 	ldr	r0, [pc, #60]	@ 8002647c <kill+0xa4>
8002643c:	eb00012d 	bl	800268f8 <release>
80026440:	e3a03000 	mov	r3, #0
80026444:	ea000009 	b	80026470 <kill+0x98>
80026448:	e51b3008 	ldr	r3, [fp, #-8]
8002644c:	e2833084 	add	r3, r3, #132	@ 0x84
80026450:	e50b3008 	str	r3, [fp, #-8]
80026454:	e51b3008 	ldr	r3, [fp, #-8]
80026458:	e59f2024 	ldr	r2, [pc, #36]	@ 80026484 <kill+0xac>
8002645c:	e1530002 	cmp	r3, r2
80026460:	3affffe5 	bcc	800263fc <kill+0x24>
80026464:	e59f0010 	ldr	r0, [pc, #16]	@ 8002647c <kill+0xa4>
80026468:	eb000122 	bl	800268f8 <release>
8002646c:	e3e03000 	mvn	r3, #0
80026470:	e1a00003 	mov	r0, r3
80026474:	e24bd004 	sub	sp, fp, #4
80026478:	e8bd8800 	pop	{fp, pc}
8002647c:	800aed64 	.word	0x800aed64
80026480:	800aed98 	.word	0x800aed98
80026484:	800b0e98 	.word	0x800b0e98

80026488 <procdump>:
80026488:	e92d4800 	push	{fp, lr}
8002648c:	e28db004 	add	fp, sp, #4
80026490:	e24dd008 	sub	sp, sp, #8
80026494:	e59f30b8 	ldr	r3, [pc, #184]	@ 80026554 <procdump+0xcc>
80026498:	e50b3008 	str	r3, [fp, #-8]
8002649c:	ea000023 	b	80026530 <procdump+0xa8>
800264a0:	e51b3008 	ldr	r3, [fp, #-8]
800264a4:	e5d3300c 	ldrb	r3, [r3, #12]
800264a8:	e3530000 	cmp	r3, #0
800264ac:	0a00001b 	beq	80026520 <procdump+0x98>
800264b0:	e51b3008 	ldr	r3, [fp, #-8]
800264b4:	e5d3300c 	ldrb	r3, [r3, #12]
800264b8:	e3530005 	cmp	r3, #5
800264bc:	8a00000d 	bhi	800264f8 <procdump+0x70>
800264c0:	e51b3008 	ldr	r3, [fp, #-8]
800264c4:	e5d3300c 	ldrb	r3, [r3, #12]
800264c8:	e1a02003 	mov	r2, r3
800264cc:	e59f3084 	ldr	r3, [pc, #132]	@ 80026558 <procdump+0xd0>
800264d0:	e7933102 	ldr	r3, [r3, r2, lsl #2]
800264d4:	e3530000 	cmp	r3, #0
800264d8:	0a000006 	beq	800264f8 <procdump+0x70>
800264dc:	e51b3008 	ldr	r3, [fp, #-8]
800264e0:	e5d3300c 	ldrb	r3, [r3, #12]
800264e4:	e1a02003 	mov	r2, r3
800264e8:	e59f3068 	ldr	r3, [pc, #104]	@ 80026558 <procdump+0xd0>
800264ec:	e7933102 	ldr	r3, [r3, r2, lsl #2]
800264f0:	e50b300c 	str	r3, [fp, #-12]
800264f4:	ea000001 	b	80026500 <procdump+0x78>
800264f8:	e59f305c 	ldr	r3, [pc, #92]	@ 8002655c <procdump+0xd4>
800264fc:	e50b300c 	str	r3, [fp, #-12]
80026500:	e51b3008 	ldr	r3, [fp, #-8]
80026504:	e5931010 	ldr	r1, [r3, #16]
80026508:	e51b3008 	ldr	r3, [fp, #-8]
8002650c:	e283306c 	add	r3, r3, #108	@ 0x6c
80026510:	e51b200c 	ldr	r2, [fp, #-12]
80026514:	e59f0044 	ldr	r0, [pc, #68]	@ 80026560 <procdump+0xd8>
80026518:	ebffecde 	bl	80021898 <cprintf>
8002651c:	ea000000 	b	80026524 <procdump+0x9c>
80026520:	e1a00000 	nop			@ (mov r0, r0)
80026524:	e51b3008 	ldr	r3, [fp, #-8]
80026528:	e2833084 	add	r3, r3, #132	@ 0x84
8002652c:	e50b3008 	str	r3, [fp, #-8]
80026530:	e51b3008 	ldr	r3, [fp, #-8]
80026534:	e59f2028 	ldr	r2, [pc, #40]	@ 80026564 <procdump+0xdc>
80026538:	e1530002 	cmp	r3, r2
8002653c:	3affffd7 	bcc	800264a0 <procdump+0x18>
80026540:	e59f0020 	ldr	r0, [pc, #32]	@ 80026568 <procdump+0xe0>
80026544:	ebffe8b0 	bl	8002080c <show_callstk>
80026548:	e1a00000 	nop			@ (mov r0, r0)
8002654c:	e24bd004 	sub	sp, fp, #4
80026550:	e8bd8800 	pop	{fp, pc}
80026554:	800aed98 	.word	0x800aed98
80026558:	8002b01c 	.word	0x8002b01c
8002655c:	8002a1a4 	.word	0x8002a1a4
80026560:	8002a1a8 	.word	0x8002a1a8
80026564:	800b0e98 	.word	0x800b0e98
80026568:	8002a1b4 	.word	0x8002a1b4

8002656c <disproc>:
8002656c:	e92d4800 	push	{fp, lr}
80026570:	e28db004 	add	fp, sp, #4
80026574:	e24dd018 	sub	sp, sp, #24
80026578:	e59f00fc 	ldr	r0, [pc, #252]	@ 8002667c <disproc+0x110>
8002657c:	ebffecc5 	bl	80021898 <cprintf>
80026580:	e59f30f8 	ldr	r3, [pc, #248]	@ 80026680 <disproc+0x114>
80026584:	e50b3008 	str	r3, [fp, #-8]
80026588:	ea000033 	b	8002665c <disproc+0xf0>
8002658c:	e51b3008 	ldr	r3, [fp, #-8]
80026590:	e5d3300c 	ldrb	r3, [r3, #12]
80026594:	e3530000 	cmp	r3, #0
80026598:	0a00002b 	beq	8002664c <disproc+0xe0>
8002659c:	e51b3008 	ldr	r3, [fp, #-8]
800265a0:	e5d3300c 	ldrb	r3, [r3, #12]
800265a4:	e3530005 	cmp	r3, #5
800265a8:	8a00000d 	bhi	800265e4 <disproc+0x78>
800265ac:	e51b3008 	ldr	r3, [fp, #-8]
800265b0:	e5d3300c 	ldrb	r3, [r3, #12]
800265b4:	e1a02003 	mov	r2, r3
800265b8:	e59f30c4 	ldr	r3, [pc, #196]	@ 80026684 <disproc+0x118>
800265bc:	e7933102 	ldr	r3, [r3, r2, lsl #2]
800265c0:	e3530000 	cmp	r3, #0
800265c4:	0a000006 	beq	800265e4 <disproc+0x78>
800265c8:	e51b3008 	ldr	r3, [fp, #-8]
800265cc:	e5d3300c 	ldrb	r3, [r3, #12]
800265d0:	e1a02003 	mov	r2, r3
800265d4:	e59f30a8 	ldr	r3, [pc, #168]	@ 80026684 <disproc+0x118>
800265d8:	e7933102 	ldr	r3, [r3, r2, lsl #2]
800265dc:	e50b300c 	str	r3, [fp, #-12]
800265e0:	ea000001 	b	800265ec <disproc+0x80>
800265e4:	e59f309c 	ldr	r3, [pc, #156]	@ 80026688 <disproc+0x11c>
800265e8:	e50b300c 	str	r3, [fp, #-12]
800265ec:	e51b3008 	ldr	r3, [fp, #-8]
800265f0:	e5933010 	ldr	r3, [r3, #16]
800265f4:	e3530001 	cmp	r3, #1
800265f8:	0a000003 	beq	8002660c <disproc+0xa0>
800265fc:	e51b3008 	ldr	r3, [fp, #-8]
80026600:	e5933014 	ldr	r3, [r3, #20]
80026604:	e5933010 	ldr	r3, [r3, #16]
80026608:	ea000000 	b	80026610 <disproc+0xa4>
8002660c:	e3a03000 	mov	r3, #0
80026610:	e50b3010 	str	r3, [fp, #-16]
80026614:	e51b3008 	ldr	r3, [fp, #-8]
80026618:	e5931010 	ldr	r1, [r3, #16]
8002661c:	e51b3008 	ldr	r3, [fp, #-8]
80026620:	e283206c 	add	r2, r3, #108	@ 0x6c
80026624:	e51b3008 	ldr	r3, [fp, #-8]
80026628:	e593307c 	ldr	r3, [r3, #124]	@ 0x7c
8002662c:	e58d3004 	str	r3, [sp, #4]
80026630:	e51b300c 	ldr	r3, [fp, #-12]
80026634:	e58d3000 	str	r3, [sp]
80026638:	e1a03002 	mov	r3, r2
8002663c:	e51b2010 	ldr	r2, [fp, #-16]
80026640:	e59f0044 	ldr	r0, [pc, #68]	@ 8002668c <disproc+0x120>
80026644:	ebffec93 	bl	80021898 <cprintf>
80026648:	ea000000 	b	80026650 <disproc+0xe4>
8002664c:	e1a00000 	nop			@ (mov r0, r0)
80026650:	e51b3008 	ldr	r3, [fp, #-8]
80026654:	e2833084 	add	r3, r3, #132	@ 0x84
80026658:	e50b3008 	str	r3, [fp, #-8]
8002665c:	e51b3008 	ldr	r3, [fp, #-8]
80026660:	e59f2028 	ldr	r2, [pc, #40]	@ 80026690 <disproc+0x124>
80026664:	e1530002 	cmp	r3, r2
80026668:	3affffc7 	bcc	8002658c <disproc+0x20>
8002666c:	e1a00000 	nop			@ (mov r0, r0)
80026670:	e1a00000 	nop			@ (mov r0, r0)
80026674:	e24bd004 	sub	sp, fp, #4
80026678:	e8bd8800 	pop	{fp, pc}
8002667c:	8002a1c0 	.word	0x8002a1c0
80026680:	800aed98 	.word	0x800aed98
80026684:	8002b034 	.word	0x8002b034
80026688:	8002a1a4 	.word	0x8002a1a4
8002668c:	8002a1e4 	.word	0x8002a1e4
80026690:	800b0e98 	.word	0x800b0e98

80026694 <srand>:
80026694:	e92d4800 	push	{fp, lr}
80026698:	e28db004 	add	fp, sp, #4
8002669c:	e24dd008 	sub	sp, sp, #8
800266a0:	e50b0008 	str	r0, [fp, #-8]
800266a4:	e59f2024 	ldr	r2, [pc, #36]	@ 800266d0 <srand+0x3c>
800266a8:	e51b3008 	ldr	r3, [fp, #-8]
800266ac:	e5823000 	str	r3, [r2]
800266b0:	e59f3018 	ldr	r3, [pc, #24]	@ 800266d0 <srand+0x3c>
800266b4:	e5933000 	ldr	r3, [r3]
800266b8:	e1a01003 	mov	r1, r3
800266bc:	e59f0010 	ldr	r0, [pc, #16]	@ 800266d4 <srand+0x40>
800266c0:	ebffec74 	bl	80021898 <cprintf>
800266c4:	e1a00000 	nop			@ (mov r0, r0)
800266c8:	e24bd004 	sub	sp, fp, #4
800266cc:	e8bd8800 	pop	{fp, pc}
800266d0:	800b0ea0 	.word	0x800b0ea0
800266d4:	8002a1f8 	.word	0x8002a1f8

800266d8 <setticket>:
800266d8:	e92d4800 	push	{fp, lr}
800266dc:	e28db004 	add	fp, sp, #4
800266e0:	e24dd010 	sub	sp, sp, #16
800266e4:	e50b0010 	str	r0, [fp, #-16]
800266e8:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
800266ec:	e51b3010 	ldr	r3, [fp, #-16]
800266f0:	e3530000 	cmp	r3, #0
800266f4:	ca000003 	bgt	80026708 <setticket+0x30>
800266f8:	e59f010c 	ldr	r0, [pc, #268]	@ 8002680c <setticket+0x134>
800266fc:	ebffec65 	bl	80021898 <cprintf>
80026700:	e3e03000 	mvn	r3, #0
80026704:	ea00003d 	b	80026800 <setticket+0x128>
80026708:	e3a03000 	mov	r3, #0
8002670c:	e50b3008 	str	r3, [fp, #-8]
80026710:	ea00001b 	b	80026784 <setticket+0xac>
80026714:	e59f20f4 	ldr	r2, [pc, #244]	@ 80026810 <setticket+0x138>
80026718:	e51b3008 	ldr	r3, [fp, #-8]
8002671c:	e283300c 	add	r3, r3, #12
80026720:	e1a03103 	lsl	r3, r3, #2
80026724:	e0823003 	add	r3, r2, r3
80026728:	e5933004 	ldr	r3, [r3, #4]
8002672c:	e3530001 	cmp	r3, #1
80026730:	1a000008 	bne	80026758 <setticket+0x80>
80026734:	e59f20d4 	ldr	r2, [pc, #212]	@ 80026810 <setticket+0x138>
80026738:	e51b3008 	ldr	r3, [fp, #-8]
8002673c:	e283304c 	add	r3, r3, #76	@ 0x4c
80026740:	e1a03103 	lsl	r3, r3, #2
80026744:	e0823003 	add	r3, r2, r3
80026748:	e5933004 	ldr	r3, [r3, #4]
8002674c:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
80026750:	e1520003 	cmp	r2, r3
80026754:	0a00000e 	beq	80026794 <setticket+0xbc>
80026758:	e51b3008 	ldr	r3, [fp, #-8]
8002675c:	e353003f 	cmp	r3, #63	@ 0x3f
80026760:	1a000004 	bne	80026778 <setticket+0xa0>
80026764:	e51b1014 	ldr	r1, [fp, #-20]	@ 0xffffffec
80026768:	e59f00a4 	ldr	r0, [pc, #164]	@ 80026814 <setticket+0x13c>
8002676c:	ebffec49 	bl	80021898 <cprintf>
80026770:	e3e03000 	mvn	r3, #0
80026774:	ea000021 	b	80026800 <setticket+0x128>
80026778:	e51b3008 	ldr	r3, [fp, #-8]
8002677c:	e2833001 	add	r3, r3, #1
80026780:	e50b3008 	str	r3, [fp, #-8]
80026784:	e51b3008 	ldr	r3, [fp, #-8]
80026788:	e353003f 	cmp	r3, #63	@ 0x3f
8002678c:	daffffe0 	ble	80026714 <setticket+0x3c>
80026790:	ea000000 	b	80026798 <setticket+0xc0>
80026794:	e1a00000 	nop			@ (mov r0, r0)
80026798:	e59f0070 	ldr	r0, [pc, #112]	@ 80026810 <setticket+0x138>
8002679c:	eb00004a 	bl	800268cc <acquire>
800267a0:	e51b0014 	ldr	r0, [fp, #-20]	@ 0xffffffec
800267a4:	ebfff9d0 	bl	80024eec <getIndexStat>
800267a8:	e50b000c 	str	r0, [fp, #-12]
800267ac:	e51b300c 	ldr	r3, [fp, #-12]
800267b0:	e3730001 	cmn	r3, #1
800267b4:	1a000003 	bne	800267c8 <setticket+0xf0>
800267b8:	e59f0050 	ldr	r0, [pc, #80]	@ 80026810 <setticket+0x138>
800267bc:	eb00004d 	bl	800268f8 <release>
800267c0:	e59f0050 	ldr	r0, [pc, #80]	@ 80026818 <setticket+0x140>
800267c4:	ebffecbe 	bl	80021ac4 <panic>
800267c8:	e59f2040 	ldr	r2, [pc, #64]	@ 80026810 <setticket+0x138>
800267cc:	e51b300c 	ldr	r3, [fp, #-12]
800267d0:	e283308c 	add	r3, r3, #140	@ 0x8c
800267d4:	e1a03103 	lsl	r3, r3, #2
800267d8:	e0823003 	add	r3, r2, r3
800267dc:	e51b2010 	ldr	r2, [fp, #-16]
800267e0:	e5832004 	str	r2, [r3, #4]
800267e4:	e59f0024 	ldr	r0, [pc, #36]	@ 80026810 <setticket+0x138>
800267e8:	eb000042 	bl	800268f8 <release>
800267ec:	e51b2010 	ldr	r2, [fp, #-16]
800267f0:	e51b1014 	ldr	r1, [fp, #-20]	@ 0xffffffec
800267f4:	e59f0020 	ldr	r0, [pc, #32]	@ 8002681c <setticket+0x144>
800267f8:	ebffec26 	bl	80021898 <cprintf>
800267fc:	e3a03000 	mov	r3, #0
80026800:	e1a00003 	mov	r0, r3
80026804:	e24bd004 	sub	sp, fp, #4
80026808:	e8bd8800 	pop	{fp, pc}
8002680c:	8002a210 	.word	0x8002a210
80026810:	800ae830 	.word	0x800ae830
80026814:	8002a23c 	.word	0x8002a23c
80026818:	8002a04c 	.word	0x8002a04c
8002681c:	8002a25c 	.word	0x8002a25c

80026820 <getpinfo>:
80026820:	e92d4800 	push	{fp, lr}
80026824:	e28db004 	add	fp, sp, #4
80026828:	e24dd008 	sub	sp, sp, #8
8002682c:	e50b0008 	str	r0, [fp, #-8]
80026830:	e51b3008 	ldr	r3, [fp, #-8]
80026834:	e3530000 	cmp	r3, #0
80026838:	1a000003 	bne	8002684c <getpinfo+0x2c>
8002683c:	e59f0038 	ldr	r0, [pc, #56]	@ 8002687c <getpinfo+0x5c>
80026840:	ebffec14 	bl	80021898 <cprintf>
80026844:	e3e03000 	mvn	r3, #0
80026848:	ea000008 	b	80026870 <getpinfo+0x50>
8002684c:	e51b3008 	ldr	r3, [fp, #-8]
80026850:	e5932000 	ldr	r2, [r3]
80026854:	e59f3024 	ldr	r3, [pc, #36]	@ 80026880 <getpinfo+0x60>
80026858:	e1a00002 	mov	r0, r2
8002685c:	e2833034 	add	r3, r3, #52	@ 0x34
80026860:	e3a02c05 	mov	r2, #1280	@ 0x500
80026864:	e1a01003 	mov	r1, r3
80026868:	ebffe695 	bl	800202c4 <memcpy>
8002686c:	e3a03000 	mov	r3, #0
80026870:	e1a00003 	mov	r0, r3
80026874:	e24bd004 	sub	sp, fp, #4
80026878:	e8bd8800 	pop	{fp, pc}
8002687c:	8002a288 	.word	0x8002a288
80026880:	800ae830 	.word	0x800ae830

80026884 <initlock>:
80026884:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
80026888:	e28db000 	add	fp, sp, #0
8002688c:	e24dd00c 	sub	sp, sp, #12
80026890:	e50b0008 	str	r0, [fp, #-8]
80026894:	e50b100c 	str	r1, [fp, #-12]
80026898:	e51b3008 	ldr	r3, [fp, #-8]
8002689c:	e51b200c 	ldr	r2, [fp, #-12]
800268a0:	e5832004 	str	r2, [r3, #4]
800268a4:	e51b3008 	ldr	r3, [fp, #-8]
800268a8:	e3a02000 	mov	r2, #0
800268ac:	e5832000 	str	r2, [r3]
800268b0:	e51b3008 	ldr	r3, [fp, #-8]
800268b4:	e3a02000 	mov	r2, #0
800268b8:	e5832008 	str	r2, [r3, #8]
800268bc:	e1a00000 	nop			@ (mov r0, r0)
800268c0:	e28bd000 	add	sp, fp, #0
800268c4:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
800268c8:	e12fff1e 	bx	lr

800268cc <acquire>:
800268cc:	e92d4800 	push	{fp, lr}
800268d0:	e28db004 	add	fp, sp, #4
800268d4:	e24dd008 	sub	sp, sp, #8
800268d8:	e50b0008 	str	r0, [fp, #-8]
800268dc:	ebffe752 	bl	8002062c <pushcli>
800268e0:	e51b3008 	ldr	r3, [fp, #-8]
800268e4:	e3a02001 	mov	r2, #1
800268e8:	e5832000 	str	r2, [r3]
800268ec:	e1a00000 	nop			@ (mov r0, r0)
800268f0:	e24bd004 	sub	sp, fp, #4
800268f4:	e8bd8800 	pop	{fp, pc}

800268f8 <release>:
800268f8:	e92d4800 	push	{fp, lr}
800268fc:	e28db004 	add	fp, sp, #4
80026900:	e24dd008 	sub	sp, sp, #8
80026904:	e50b0008 	str	r0, [fp, #-8]
80026908:	e51b3008 	ldr	r3, [fp, #-8]
8002690c:	e3a02000 	mov	r2, #0
80026910:	e5832000 	str	r2, [r3]
80026914:	ebffe759 	bl	80020680 <popcli>
80026918:	e1a00000 	nop			@ (mov r0, r0)
8002691c:	e24bd004 	sub	sp, fp, #4
80026920:	e8bd8800 	pop	{fp, pc}

80026924 <holding>:
80026924:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
80026928:	e28db000 	add	fp, sp, #0
8002692c:	e24dd00c 	sub	sp, sp, #12
80026930:	e50b0008 	str	r0, [fp, #-8]
80026934:	e51b3008 	ldr	r3, [fp, #-8]
80026938:	e5933000 	ldr	r3, [r3]
8002693c:	e1a00003 	mov	r0, r3
80026940:	e28bd000 	add	sp, fp, #0
80026944:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
80026948:	e12fff1e 	bx	lr

8002694c <swtch>:
8002694c:	e92d5ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, ip, lr}
80026950:	e580d000 	str	sp, [r0]
80026954:	e1a0d001 	mov	sp, r1
80026958:	e8bd5ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, ip, lr}
8002695c:	e12fff1e 	bx	lr

80026960 <fetchint>:
80026960:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
80026964:	e28db000 	add	fp, sp, #0
80026968:	e24dd00c 	sub	sp, sp, #12
8002696c:	e50b0008 	str	r0, [fp, #-8]
80026970:	e50b100c 	str	r1, [fp, #-12]
80026974:	e59f3058 	ldr	r3, [pc, #88]	@ 800269d4 <fetchint+0x74>
80026978:	e5933000 	ldr	r3, [r3]
8002697c:	e5933000 	ldr	r3, [r3]
80026980:	e51b2008 	ldr	r2, [fp, #-8]
80026984:	e1520003 	cmp	r2, r3
80026988:	2a000006 	bcs	800269a8 <fetchint+0x48>
8002698c:	e51b3008 	ldr	r3, [fp, #-8]
80026990:	e2832004 	add	r2, r3, #4
80026994:	e59f3038 	ldr	r3, [pc, #56]	@ 800269d4 <fetchint+0x74>
80026998:	e5933000 	ldr	r3, [r3]
8002699c:	e5933000 	ldr	r3, [r3]
800269a0:	e1520003 	cmp	r2, r3
800269a4:	9a000001 	bls	800269b0 <fetchint+0x50>
800269a8:	e3e03000 	mvn	r3, #0
800269ac:	ea000004 	b	800269c4 <fetchint+0x64>
800269b0:	e51b3008 	ldr	r3, [fp, #-8]
800269b4:	e5932000 	ldr	r2, [r3]
800269b8:	e51b300c 	ldr	r3, [fp, #-12]
800269bc:	e5832000 	str	r2, [r3]
800269c0:	e3a03000 	mov	r3, #0
800269c4:	e1a00003 	mov	r0, r3
800269c8:	e28bd000 	add	sp, fp, #0
800269cc:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
800269d0:	e12fff1e 	bx	lr
800269d4:	800b0e9c 	.word	0x800b0e9c

800269d8 <fetchstr>:
800269d8:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
800269dc:	e28db000 	add	fp, sp, #0
800269e0:	e24dd014 	sub	sp, sp, #20
800269e4:	e50b0010 	str	r0, [fp, #-16]
800269e8:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
800269ec:	e59f3098 	ldr	r3, [pc, #152]	@ 80026a8c <fetchstr+0xb4>
800269f0:	e5933000 	ldr	r3, [r3]
800269f4:	e5933000 	ldr	r3, [r3]
800269f8:	e51b2010 	ldr	r2, [fp, #-16]
800269fc:	e1520003 	cmp	r2, r3
80026a00:	3a000001 	bcc	80026a0c <fetchstr+0x34>
80026a04:	e3e03000 	mvn	r3, #0
80026a08:	ea00001b 	b	80026a7c <fetchstr+0xa4>
80026a0c:	e51b2010 	ldr	r2, [fp, #-16]
80026a10:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
80026a14:	e5832000 	str	r2, [r3]
80026a18:	e59f306c 	ldr	r3, [pc, #108]	@ 80026a8c <fetchstr+0xb4>
80026a1c:	e5933000 	ldr	r3, [r3]
80026a20:	e5933000 	ldr	r3, [r3]
80026a24:	e50b300c 	str	r3, [fp, #-12]
80026a28:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
80026a2c:	e5933000 	ldr	r3, [r3]
80026a30:	e50b3008 	str	r3, [fp, #-8]
80026a34:	ea00000b 	b	80026a68 <fetchstr+0x90>
80026a38:	e51b3008 	ldr	r3, [fp, #-8]
80026a3c:	e5d33000 	ldrb	r3, [r3]
80026a40:	e3530000 	cmp	r3, #0
80026a44:	1a000004 	bne	80026a5c <fetchstr+0x84>
80026a48:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
80026a4c:	e5933000 	ldr	r3, [r3]
80026a50:	e51b2008 	ldr	r2, [fp, #-8]
80026a54:	e0423003 	sub	r3, r2, r3
80026a58:	ea000007 	b	80026a7c <fetchstr+0xa4>
80026a5c:	e51b3008 	ldr	r3, [fp, #-8]
80026a60:	e2833001 	add	r3, r3, #1
80026a64:	e50b3008 	str	r3, [fp, #-8]
80026a68:	e51b2008 	ldr	r2, [fp, #-8]
80026a6c:	e51b300c 	ldr	r3, [fp, #-12]
80026a70:	e1520003 	cmp	r2, r3
80026a74:	3affffef 	bcc	80026a38 <fetchstr+0x60>
80026a78:	e3e03000 	mvn	r3, #0
80026a7c:	e1a00003 	mov	r0, r3
80026a80:	e28bd000 	add	sp, fp, #0
80026a84:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
80026a88:	e12fff1e 	bx	lr
80026a8c:	800b0e9c 	.word	0x800b0e9c

80026a90 <argint>:
80026a90:	e92d4800 	push	{fp, lr}
80026a94:	e28db004 	add	fp, sp, #4
80026a98:	e24dd008 	sub	sp, sp, #8
80026a9c:	e50b0008 	str	r0, [fp, #-8]
80026aa0:	e50b100c 	str	r1, [fp, #-12]
80026aa4:	e51b3008 	ldr	r3, [fp, #-8]
80026aa8:	e3530003 	cmp	r3, #3
80026aac:	da000001 	ble	80026ab8 <argint+0x28>
80026ab0:	e59f003c 	ldr	r0, [pc, #60]	@ 80026af4 <argint+0x64>
80026ab4:	ebffec02 	bl	80021ac4 <panic>
80026ab8:	e59f3038 	ldr	r3, [pc, #56]	@ 80026af8 <argint+0x68>
80026abc:	e5933000 	ldr	r3, [r3]
80026ac0:	e5933018 	ldr	r3, [r3, #24]
80026ac4:	e2832014 	add	r2, r3, #20
80026ac8:	e51b3008 	ldr	r3, [fp, #-8]
80026acc:	e1a03103 	lsl	r3, r3, #2
80026ad0:	e0823003 	add	r3, r2, r3
80026ad4:	e5933000 	ldr	r3, [r3]
80026ad8:	e1a02003 	mov	r2, r3
80026adc:	e51b300c 	ldr	r3, [fp, #-12]
80026ae0:	e5832000 	str	r2, [r3]
80026ae4:	e3a03000 	mov	r3, #0
80026ae8:	e1a00003 	mov	r0, r3
80026aec:	e24bd004 	sub	sp, fp, #4
80026af0:	e8bd8800 	pop	{fp, pc}
80026af4:	8002a2c8 	.word	0x8002a2c8
80026af8:	800b0e9c 	.word	0x800b0e9c

80026afc <argptr>:
80026afc:	e92d4800 	push	{fp, lr}
80026b00:	e28db004 	add	fp, sp, #4
80026b04:	e24dd018 	sub	sp, sp, #24
80026b08:	e50b0010 	str	r0, [fp, #-16]
80026b0c:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
80026b10:	e50b2018 	str	r2, [fp, #-24]	@ 0xffffffe8
80026b14:	e24b3008 	sub	r3, fp, #8
80026b18:	e1a01003 	mov	r1, r3
80026b1c:	e51b0010 	ldr	r0, [fp, #-16]
80026b20:	ebffffda 	bl	80026a90 <argint>
80026b24:	e1a03000 	mov	r3, r0
80026b28:	e3530000 	cmp	r3, #0
80026b2c:	aa000001 	bge	80026b38 <argptr+0x3c>
80026b30:	e3e03000 	mvn	r3, #0
80026b34:	ea000015 	b	80026b90 <argptr+0x94>
80026b38:	e59f305c 	ldr	r3, [pc, #92]	@ 80026b9c <argptr+0xa0>
80026b3c:	e5933000 	ldr	r3, [r3]
80026b40:	e5933000 	ldr	r3, [r3]
80026b44:	e51b2008 	ldr	r2, [fp, #-8]
80026b48:	e1530002 	cmp	r3, r2
80026b4c:	9a000008 	bls	80026b74 <argptr+0x78>
80026b50:	e51b3008 	ldr	r3, [fp, #-8]
80026b54:	e1a02003 	mov	r2, r3
80026b58:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80026b5c:	e0822003 	add	r2, r2, r3
80026b60:	e59f3034 	ldr	r3, [pc, #52]	@ 80026b9c <argptr+0xa0>
80026b64:	e5933000 	ldr	r3, [r3]
80026b68:	e5933000 	ldr	r3, [r3]
80026b6c:	e1520003 	cmp	r2, r3
80026b70:	9a000001 	bls	80026b7c <argptr+0x80>
80026b74:	e3e03000 	mvn	r3, #0
80026b78:	ea000004 	b	80026b90 <argptr+0x94>
80026b7c:	e51b3008 	ldr	r3, [fp, #-8]
80026b80:	e1a02003 	mov	r2, r3
80026b84:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
80026b88:	e5832000 	str	r2, [r3]
80026b8c:	e3a03000 	mov	r3, #0
80026b90:	e1a00003 	mov	r0, r3
80026b94:	e24bd004 	sub	sp, fp, #4
80026b98:	e8bd8800 	pop	{fp, pc}
80026b9c:	800b0e9c 	.word	0x800b0e9c

80026ba0 <argstr>:
80026ba0:	e92d4800 	push	{fp, lr}
80026ba4:	e28db004 	add	fp, sp, #4
80026ba8:	e24dd010 	sub	sp, sp, #16
80026bac:	e50b0010 	str	r0, [fp, #-16]
80026bb0:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
80026bb4:	e24b3008 	sub	r3, fp, #8
80026bb8:	e1a01003 	mov	r1, r3
80026bbc:	e51b0010 	ldr	r0, [fp, #-16]
80026bc0:	ebffffb2 	bl	80026a90 <argint>
80026bc4:	e1a03000 	mov	r3, r0
80026bc8:	e3530000 	cmp	r3, #0
80026bcc:	aa000001 	bge	80026bd8 <argstr+0x38>
80026bd0:	e3e03000 	mvn	r3, #0
80026bd4:	ea000004 	b	80026bec <argstr+0x4c>
80026bd8:	e51b3008 	ldr	r3, [fp, #-8]
80026bdc:	e51b1014 	ldr	r1, [fp, #-20]	@ 0xffffffec
80026be0:	e1a00003 	mov	r0, r3
80026be4:	ebffff7b 	bl	800269d8 <fetchstr>
80026be8:	e1a03000 	mov	r3, r0
80026bec:	e1a00003 	mov	r0, r3
80026bf0:	e24bd004 	sub	sp, fp, #4
80026bf4:	e8bd8800 	pop	{fp, pc}

80026bf8 <syscall>:
80026bf8:	e92d4800 	push	{fp, lr}
80026bfc:	e28db004 	add	fp, sp, #4
80026c00:	e24dd008 	sub	sp, sp, #8
80026c04:	e59f30d4 	ldr	r3, [pc, #212]	@ 80026ce0 <syscall+0xe8>
80026c08:	e5933000 	ldr	r3, [r3]
80026c0c:	e5933018 	ldr	r3, [r3, #24]
80026c10:	e5933010 	ldr	r3, [r3, #16]
80026c14:	e50b3008 	str	r3, [fp, #-8]
80026c18:	e51b3008 	ldr	r3, [fp, #-8]
80026c1c:	e3530000 	cmp	r3, #0
80026c20:	da00001c 	ble	80026c98 <syscall+0xa0>
80026c24:	e51b3008 	ldr	r3, [fp, #-8]
80026c28:	e353001a 	cmp	r3, #26
80026c2c:	8a000019 	bhi	80026c98 <syscall+0xa0>
80026c30:	e59f20ac 	ldr	r2, [pc, #172]	@ 80026ce4 <syscall+0xec>
80026c34:	e51b3008 	ldr	r3, [fp, #-8]
80026c38:	e7923103 	ldr	r3, [r2, r3, lsl #2]
80026c3c:	e3530000 	cmp	r3, #0
80026c40:	0a000014 	beq	80026c98 <syscall+0xa0>
80026c44:	e59f3094 	ldr	r3, [pc, #148]	@ 80026ce0 <syscall+0xe8>
80026c48:	e5933000 	ldr	r3, [r3]
80026c4c:	e593207c 	ldr	r2, [r3, #124]	@ 0x7c
80026c50:	e59f3088 	ldr	r3, [pc, #136]	@ 80026ce0 <syscall+0xe8>
80026c54:	e5933000 	ldr	r3, [r3]
80026c58:	e2822001 	add	r2, r2, #1
80026c5c:	e583207c 	str	r2, [r3, #124]	@ 0x7c
80026c60:	e59f207c 	ldr	r2, [pc, #124]	@ 80026ce4 <syscall+0xec>
80026c64:	e51b3008 	ldr	r3, [fp, #-8]
80026c68:	e7923103 	ldr	r3, [r2, r3, lsl #2]
80026c6c:	e12fff33 	blx	r3
80026c70:	e50b000c 	str	r0, [fp, #-12]
80026c74:	e51b3008 	ldr	r3, [fp, #-8]
80026c78:	e3530007 	cmp	r3, #7
80026c7c:	0a000014 	beq	80026cd4 <syscall+0xdc>
80026c80:	e59f3058 	ldr	r3, [pc, #88]	@ 80026ce0 <syscall+0xe8>
80026c84:	e5933000 	ldr	r3, [r3]
80026c88:	e5933018 	ldr	r3, [r3, #24]
80026c8c:	e51b200c 	ldr	r2, [fp, #-12]
80026c90:	e5832010 	str	r2, [r3, #16]
80026c94:	ea00000e 	b	80026cd4 <syscall+0xdc>
80026c98:	e59f3040 	ldr	r3, [pc, #64]	@ 80026ce0 <syscall+0xe8>
80026c9c:	e5933000 	ldr	r3, [r3]
80026ca0:	e5931010 	ldr	r1, [r3, #16]
80026ca4:	e59f3034 	ldr	r3, [pc, #52]	@ 80026ce0 <syscall+0xe8>
80026ca8:	e5933000 	ldr	r3, [r3]
80026cac:	e283206c 	add	r2, r3, #108	@ 0x6c
80026cb0:	e51b3008 	ldr	r3, [fp, #-8]
80026cb4:	e59f002c 	ldr	r0, [pc, #44]	@ 80026ce8 <syscall+0xf0>
80026cb8:	ebffeaf6 	bl	80021898 <cprintf>
80026cbc:	e59f301c 	ldr	r3, [pc, #28]	@ 80026ce0 <syscall+0xe8>
80026cc0:	e5933000 	ldr	r3, [r3]
80026cc4:	e5933018 	ldr	r3, [r3, #24]
80026cc8:	e3e02000 	mvn	r2, #0
80026ccc:	e5832010 	str	r2, [r3, #16]
80026cd0:	e1a00000 	nop			@ (mov r0, r0)
80026cd4:	e1a00000 	nop			@ (mov r0, r0)
80026cd8:	e24bd004 	sub	sp, fp, #4
80026cdc:	e8bd8800 	pop	{fp, pc}
80026ce0:	800b0e9c 	.word	0x800b0e9c
80026ce4:	8002b04c 	.word	0x8002b04c
80026ce8:	8002a2ec 	.word	0x8002a2ec

80026cec <argfd>:
80026cec:	e92d4800 	push	{fp, lr}
80026cf0:	e28db004 	add	fp, sp, #4
80026cf4:	e24dd018 	sub	sp, sp, #24
80026cf8:	e50b0010 	str	r0, [fp, #-16]
80026cfc:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
80026d00:	e50b2018 	str	r2, [fp, #-24]	@ 0xffffffe8
80026d04:	e24b300c 	sub	r3, fp, #12
80026d08:	e1a01003 	mov	r1, r3
80026d0c:	e51b0010 	ldr	r0, [fp, #-16]
80026d10:	ebffff5e 	bl	80026a90 <argint>
80026d14:	e1a03000 	mov	r3, r0
80026d18:	e3530000 	cmp	r3, #0
80026d1c:	aa000001 	bge	80026d28 <argfd+0x3c>
80026d20:	e3e03000 	mvn	r3, #0
80026d24:	ea00001d 	b	80026da0 <argfd+0xb4>
80026d28:	e51b300c 	ldr	r3, [fp, #-12]
80026d2c:	e3530000 	cmp	r3, #0
80026d30:	ba00000b 	blt	80026d64 <argfd+0x78>
80026d34:	e51b300c 	ldr	r3, [fp, #-12]
80026d38:	e353000f 	cmp	r3, #15
80026d3c:	ca000008 	bgt	80026d64 <argfd+0x78>
80026d40:	e59f3064 	ldr	r3, [pc, #100]	@ 80026dac <argfd+0xc0>
80026d44:	e5933000 	ldr	r3, [r3]
80026d48:	e51b200c 	ldr	r2, [fp, #-12]
80026d4c:	e282200a 	add	r2, r2, #10
80026d50:	e7933102 	ldr	r3, [r3, r2, lsl #2]
80026d54:	e50b3008 	str	r3, [fp, #-8]
80026d58:	e51b3008 	ldr	r3, [fp, #-8]
80026d5c:	e3530000 	cmp	r3, #0
80026d60:	1a000001 	bne	80026d6c <argfd+0x80>
80026d64:	e3e03000 	mvn	r3, #0
80026d68:	ea00000c 	b	80026da0 <argfd+0xb4>
80026d6c:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
80026d70:	e3530000 	cmp	r3, #0
80026d74:	0a000002 	beq	80026d84 <argfd+0x98>
80026d78:	e51b200c 	ldr	r2, [fp, #-12]
80026d7c:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
80026d80:	e5832000 	str	r2, [r3]
80026d84:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80026d88:	e3530000 	cmp	r3, #0
80026d8c:	0a000002 	beq	80026d9c <argfd+0xb0>
80026d90:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80026d94:	e51b2008 	ldr	r2, [fp, #-8]
80026d98:	e5832000 	str	r2, [r3]
80026d9c:	e3a03000 	mov	r3, #0
80026da0:	e1a00003 	mov	r0, r3
80026da4:	e24bd004 	sub	sp, fp, #4
80026da8:	e8bd8800 	pop	{fp, pc}
80026dac:	800b0e9c 	.word	0x800b0e9c

80026db0 <fdalloc>:
80026db0:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
80026db4:	e28db000 	add	fp, sp, #0
80026db8:	e24dd014 	sub	sp, sp, #20
80026dbc:	e50b0010 	str	r0, [fp, #-16]
80026dc0:	e3a03000 	mov	r3, #0
80026dc4:	e50b3008 	str	r3, [fp, #-8]
80026dc8:	ea000011 	b	80026e14 <fdalloc+0x64>
80026dcc:	e59f3060 	ldr	r3, [pc, #96]	@ 80026e34 <fdalloc+0x84>
80026dd0:	e5933000 	ldr	r3, [r3]
80026dd4:	e51b2008 	ldr	r2, [fp, #-8]
80026dd8:	e282200a 	add	r2, r2, #10
80026ddc:	e7933102 	ldr	r3, [r3, r2, lsl #2]
80026de0:	e3530000 	cmp	r3, #0
80026de4:	1a000007 	bne	80026e08 <fdalloc+0x58>
80026de8:	e59f3044 	ldr	r3, [pc, #68]	@ 80026e34 <fdalloc+0x84>
80026dec:	e5933000 	ldr	r3, [r3]
80026df0:	e51b2008 	ldr	r2, [fp, #-8]
80026df4:	e282200a 	add	r2, r2, #10
80026df8:	e51b1010 	ldr	r1, [fp, #-16]
80026dfc:	e7831102 	str	r1, [r3, r2, lsl #2]
80026e00:	e51b3008 	ldr	r3, [fp, #-8]
80026e04:	ea000006 	b	80026e24 <fdalloc+0x74>
80026e08:	e51b3008 	ldr	r3, [fp, #-8]
80026e0c:	e2833001 	add	r3, r3, #1
80026e10:	e50b3008 	str	r3, [fp, #-8]
80026e14:	e51b3008 	ldr	r3, [fp, #-8]
80026e18:	e353000f 	cmp	r3, #15
80026e1c:	daffffea 	ble	80026dcc <fdalloc+0x1c>
80026e20:	e3e03000 	mvn	r3, #0
80026e24:	e1a00003 	mov	r0, r3
80026e28:	e28bd000 	add	sp, fp, #0
80026e2c:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
80026e30:	e12fff1e 	bx	lr
80026e34:	800b0e9c 	.word	0x800b0e9c

80026e38 <sys_dup>:
80026e38:	e92d4800 	push	{fp, lr}
80026e3c:	e28db004 	add	fp, sp, #4
80026e40:	e24dd008 	sub	sp, sp, #8
80026e44:	e24b300c 	sub	r3, fp, #12
80026e48:	e1a02003 	mov	r2, r3
80026e4c:	e3a01000 	mov	r1, #0
80026e50:	e3a00000 	mov	r0, #0
80026e54:	ebffffa4 	bl	80026cec <argfd>
80026e58:	e1a03000 	mov	r3, r0
80026e5c:	e3530000 	cmp	r3, #0
80026e60:	aa000001 	bge	80026e6c <sys_dup+0x34>
80026e64:	e3e03000 	mvn	r3, #0
80026e68:	ea00000c 	b	80026ea0 <sys_dup+0x68>
80026e6c:	e51b300c 	ldr	r3, [fp, #-12]
80026e70:	e1a00003 	mov	r0, r3
80026e74:	ebffffcd 	bl	80026db0 <fdalloc>
80026e78:	e50b0008 	str	r0, [fp, #-8]
80026e7c:	e51b3008 	ldr	r3, [fp, #-8]
80026e80:	e3530000 	cmp	r3, #0
80026e84:	aa000001 	bge	80026e90 <sys_dup+0x58>
80026e88:	e3e03000 	mvn	r3, #0
80026e8c:	ea000003 	b	80026ea0 <sys_dup+0x68>
80026e90:	e51b300c 	ldr	r3, [fp, #-12]
80026e94:	e1a00003 	mov	r0, r3
80026e98:	ebffedf2 	bl	80022668 <filedup>
80026e9c:	e51b3008 	ldr	r3, [fp, #-8]
80026ea0:	e1a00003 	mov	r0, r3
80026ea4:	e24bd004 	sub	sp, fp, #4
80026ea8:	e8bd8800 	pop	{fp, pc}

80026eac <sys_read>:
80026eac:	e92d4800 	push	{fp, lr}
80026eb0:	e28db004 	add	fp, sp, #4
80026eb4:	e24dd010 	sub	sp, sp, #16
80026eb8:	e24b3008 	sub	r3, fp, #8
80026ebc:	e1a02003 	mov	r2, r3
80026ec0:	e3a01000 	mov	r1, #0
80026ec4:	e3a00000 	mov	r0, #0
80026ec8:	ebffff87 	bl	80026cec <argfd>
80026ecc:	e1a03000 	mov	r3, r0
80026ed0:	e3530000 	cmp	r3, #0
80026ed4:	ba00000e 	blt	80026f14 <sys_read+0x68>
80026ed8:	e24b300c 	sub	r3, fp, #12
80026edc:	e1a01003 	mov	r1, r3
80026ee0:	e3a00002 	mov	r0, #2
80026ee4:	ebfffee9 	bl	80026a90 <argint>
80026ee8:	e1a03000 	mov	r3, r0
80026eec:	e3530000 	cmp	r3, #0
80026ef0:	ba000007 	blt	80026f14 <sys_read+0x68>
80026ef4:	e51b200c 	ldr	r2, [fp, #-12]
80026ef8:	e24b3010 	sub	r3, fp, #16
80026efc:	e1a01003 	mov	r1, r3
80026f00:	e3a00001 	mov	r0, #1
80026f04:	ebfffefc 	bl	80026afc <argptr>
80026f08:	e1a03000 	mov	r3, r0
80026f0c:	e3530000 	cmp	r3, #0
80026f10:	aa000001 	bge	80026f1c <sys_read+0x70>
80026f14:	e3e03000 	mvn	r3, #0
80026f18:	ea000005 	b	80026f34 <sys_read+0x88>
80026f1c:	e51b3008 	ldr	r3, [fp, #-8]
80026f20:	e51b1010 	ldr	r1, [fp, #-16]
80026f24:	e51b200c 	ldr	r2, [fp, #-12]
80026f28:	e1a00003 	mov	r0, r3
80026f2c:	ebffee3e 	bl	8002282c <fileread>
80026f30:	e1a03000 	mov	r3, r0
80026f34:	e1a00003 	mov	r0, r3
80026f38:	e24bd004 	sub	sp, fp, #4
80026f3c:	e8bd8800 	pop	{fp, pc}

80026f40 <sys_write>:
80026f40:	e92d4800 	push	{fp, lr}
80026f44:	e28db004 	add	fp, sp, #4
80026f48:	e24dd010 	sub	sp, sp, #16
80026f4c:	e24b3008 	sub	r3, fp, #8
80026f50:	e1a02003 	mov	r2, r3
80026f54:	e3a01000 	mov	r1, #0
80026f58:	e3a00000 	mov	r0, #0
80026f5c:	ebffff62 	bl	80026cec <argfd>
80026f60:	e1a03000 	mov	r3, r0
80026f64:	e3530000 	cmp	r3, #0
80026f68:	ba00000e 	blt	80026fa8 <sys_write+0x68>
80026f6c:	e24b300c 	sub	r3, fp, #12
80026f70:	e1a01003 	mov	r1, r3
80026f74:	e3a00002 	mov	r0, #2
80026f78:	ebfffec4 	bl	80026a90 <argint>
80026f7c:	e1a03000 	mov	r3, r0
80026f80:	e3530000 	cmp	r3, #0
80026f84:	ba000007 	blt	80026fa8 <sys_write+0x68>
80026f88:	e51b200c 	ldr	r2, [fp, #-12]
80026f8c:	e24b3010 	sub	r3, fp, #16
80026f90:	e1a01003 	mov	r1, r3
80026f94:	e3a00001 	mov	r0, #1
80026f98:	ebfffed7 	bl	80026afc <argptr>
80026f9c:	e1a03000 	mov	r3, r0
80026fa0:	e3530000 	cmp	r3, #0
80026fa4:	aa000001 	bge	80026fb0 <sys_write+0x70>
80026fa8:	e3e03000 	mvn	r3, #0
80026fac:	ea000005 	b	80026fc8 <sys_write+0x88>
80026fb0:	e51b3008 	ldr	r3, [fp, #-8]
80026fb4:	e51b1010 	ldr	r1, [fp, #-16]
80026fb8:	e51b200c 	ldr	r2, [fp, #-12]
80026fbc:	e1a00003 	mov	r0, r3
80026fc0:	ebffee56 	bl	80022920 <filewrite>
80026fc4:	e1a03000 	mov	r3, r0
80026fc8:	e1a00003 	mov	r0, r3
80026fcc:	e24bd004 	sub	sp, fp, #4
80026fd0:	e8bd8800 	pop	{fp, pc}

80026fd4 <sys_close>:
80026fd4:	e92d4800 	push	{fp, lr}
80026fd8:	e28db004 	add	fp, sp, #4
80026fdc:	e24dd008 	sub	sp, sp, #8
80026fe0:	e24b200c 	sub	r2, fp, #12
80026fe4:	e24b3008 	sub	r3, fp, #8
80026fe8:	e1a01003 	mov	r1, r3
80026fec:	e3a00000 	mov	r0, #0
80026ff0:	ebffff3d 	bl	80026cec <argfd>
80026ff4:	e1a03000 	mov	r3, r0
80026ff8:	e3530000 	cmp	r3, #0
80026ffc:	aa000001 	bge	80027008 <sys_close+0x34>
80027000:	e3e03000 	mvn	r3, #0
80027004:	ea000009 	b	80027030 <sys_close+0x5c>
80027008:	e59f302c 	ldr	r3, [pc, #44]	@ 8002703c <sys_close+0x68>
8002700c:	e5933000 	ldr	r3, [r3]
80027010:	e51b2008 	ldr	r2, [fp, #-8]
80027014:	e282200a 	add	r2, r2, #10
80027018:	e3a01000 	mov	r1, #0
8002701c:	e7831102 	str	r1, [r3, r2, lsl #2]
80027020:	e51b300c 	ldr	r3, [fp, #-12]
80027024:	e1a00003 	mov	r0, r3
80027028:	ebffeda7 	bl	800226cc <fileclose>
8002702c:	e3a03000 	mov	r3, #0
80027030:	e1a00003 	mov	r0, r3
80027034:	e24bd004 	sub	sp, fp, #4
80027038:	e8bd8800 	pop	{fp, pc}
8002703c:	800b0e9c 	.word	0x800b0e9c

80027040 <sys_fstat>:
80027040:	e92d4800 	push	{fp, lr}
80027044:	e28db004 	add	fp, sp, #4
80027048:	e24dd008 	sub	sp, sp, #8
8002704c:	e24b3008 	sub	r3, fp, #8
80027050:	e1a02003 	mov	r2, r3
80027054:	e3a01000 	mov	r1, #0
80027058:	e3a00000 	mov	r0, #0
8002705c:	ebffff22 	bl	80026cec <argfd>
80027060:	e1a03000 	mov	r3, r0
80027064:	e3530000 	cmp	r3, #0
80027068:	ba000007 	blt	8002708c <sys_fstat+0x4c>
8002706c:	e24b300c 	sub	r3, fp, #12
80027070:	e3a02014 	mov	r2, #20
80027074:	e1a01003 	mov	r1, r3
80027078:	e3a00001 	mov	r0, #1
8002707c:	ebfffe9e 	bl	80026afc <argptr>
80027080:	e1a03000 	mov	r3, r0
80027084:	e3530000 	cmp	r3, #0
80027088:	aa000001 	bge	80027094 <sys_fstat+0x54>
8002708c:	e3e03000 	mvn	r3, #0
80027090:	ea000005 	b	800270ac <sys_fstat+0x6c>
80027094:	e51b3008 	ldr	r3, [fp, #-8]
80027098:	e51b200c 	ldr	r2, [fp, #-12]
8002709c:	e1a01002 	mov	r1, r2
800270a0:	e1a00003 	mov	r0, r3
800270a4:	ebffedc4 	bl	800227bc <filestat>
800270a8:	e1a03000 	mov	r3, r0
800270ac:	e1a00003 	mov	r0, r3
800270b0:	e24bd004 	sub	sp, fp, #4
800270b4:	e8bd8800 	pop	{fp, pc}

800270b8 <sys_link>:
800270b8:	e92d4800 	push	{fp, lr}
800270bc:	e28db004 	add	fp, sp, #4
800270c0:	e24dd020 	sub	sp, sp, #32
800270c4:	e24b3024 	sub	r3, fp, #36	@ 0x24
800270c8:	e1a01003 	mov	r1, r3
800270cc:	e3a00000 	mov	r0, #0
800270d0:	ebfffeb2 	bl	80026ba0 <argstr>
800270d4:	e1a03000 	mov	r3, r0
800270d8:	e3530000 	cmp	r3, #0
800270dc:	ba000006 	blt	800270fc <sys_link+0x44>
800270e0:	e24b3020 	sub	r3, fp, #32
800270e4:	e1a01003 	mov	r1, r3
800270e8:	e3a00001 	mov	r0, #1
800270ec:	ebfffeab 	bl	80026ba0 <argstr>
800270f0:	e1a03000 	mov	r3, r0
800270f4:	e3530000 	cmp	r3, #0
800270f8:	aa000001 	bge	80027104 <sys_link+0x4c>
800270fc:	e3e03000 	mvn	r3, #0
80027100:	ea000055 	b	8002725c <sys_link+0x1a4>
80027104:	e51b3024 	ldr	r3, [fp, #-36]	@ 0xffffffdc
80027108:	e1a00003 	mov	r0, r3
8002710c:	ebfff40c 	bl	80024144 <namei>
80027110:	e50b0008 	str	r0, [fp, #-8]
80027114:	e51b3008 	ldr	r3, [fp, #-8]
80027118:	e3530000 	cmp	r3, #0
8002711c:	1a000001 	bne	80027128 <sys_link+0x70>
80027120:	e3e03000 	mvn	r3, #0
80027124:	ea00004c 	b	8002725c <sys_link+0x1a4>
80027128:	ebfff4de 	bl	800244a8 <begin_trans>
8002712c:	e51b0008 	ldr	r0, [fp, #-8]
80027130:	ebfff030 	bl	800231f8 <ilock>
80027134:	e51b3008 	ldr	r3, [fp, #-8]
80027138:	e1d331f0 	ldrsh	r3, [r3, #16]
8002713c:	e3530001 	cmp	r3, #1
80027140:	1a000004 	bne	80027158 <sys_link+0xa0>
80027144:	e51b0008 	ldr	r0, [fp, #-8]
80027148:	ebfff0eb 	bl	800234fc <iunlockput>
8002714c:	ebfff4e9 	bl	800244f8 <commit_trans>
80027150:	e3e03000 	mvn	r3, #0
80027154:	ea000040 	b	8002725c <sys_link+0x1a4>
80027158:	e51b3008 	ldr	r3, [fp, #-8]
8002715c:	e1d331f6 	ldrsh	r3, [r3, #22]
80027160:	e6ff3073 	uxth	r3, r3
80027164:	e2833001 	add	r3, r3, #1
80027168:	e6ff3073 	uxth	r3, r3
8002716c:	e6bf2073 	sxth	r2, r3
80027170:	e51b3008 	ldr	r3, [fp, #-8]
80027174:	e1c321b6 	strh	r2, [r3, #22]
80027178:	e51b0008 	ldr	r0, [fp, #-8]
8002717c:	ebffef83 	bl	80022f90 <iupdate>
80027180:	e51b0008 	ldr	r0, [fp, #-8]
80027184:	ebfff07f 	bl	80023388 <iunlock>
80027188:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
8002718c:	e24b201c 	sub	r2, fp, #28
80027190:	e1a01002 	mov	r1, r2
80027194:	e1a00003 	mov	r0, r3
80027198:	ebfff3f6 	bl	80024178 <nameiparent>
8002719c:	e50b000c 	str	r0, [fp, #-12]
800271a0:	e51b300c 	ldr	r3, [fp, #-12]
800271a4:	e3530000 	cmp	r3, #0
800271a8:	0a00001a 	beq	80027218 <sys_link+0x160>
800271ac:	e51b000c 	ldr	r0, [fp, #-12]
800271b0:	ebfff010 	bl	800231f8 <ilock>
800271b4:	e51b300c 	ldr	r3, [fp, #-12]
800271b8:	e5932000 	ldr	r2, [r3]
800271bc:	e51b3008 	ldr	r3, [fp, #-8]
800271c0:	e5933000 	ldr	r3, [r3]
800271c4:	e1520003 	cmp	r2, r3
800271c8:	1a000008 	bne	800271f0 <sys_link+0x138>
800271cc:	e51b3008 	ldr	r3, [fp, #-8]
800271d0:	e5932004 	ldr	r2, [r3, #4]
800271d4:	e24b301c 	sub	r3, fp, #28
800271d8:	e1a01003 	mov	r1, r3
800271dc:	e51b000c 	ldr	r0, [fp, #-12]
800271e0:	ebfff301 	bl	80023dec <dirlink>
800271e4:	e1a03000 	mov	r3, r0
800271e8:	e3530000 	cmp	r3, #0
800271ec:	aa000002 	bge	800271fc <sys_link+0x144>
800271f0:	e51b000c 	ldr	r0, [fp, #-12]
800271f4:	ebfff0c0 	bl	800234fc <iunlockput>
800271f8:	ea000007 	b	8002721c <sys_link+0x164>
800271fc:	e51b000c 	ldr	r0, [fp, #-12]
80027200:	ebfff0bd 	bl	800234fc <iunlockput>
80027204:	e51b0008 	ldr	r0, [fp, #-8]
80027208:	ebfff080 	bl	80023410 <iput>
8002720c:	ebfff4b9 	bl	800244f8 <commit_trans>
80027210:	e3a03000 	mov	r3, #0
80027214:	ea000010 	b	8002725c <sys_link+0x1a4>
80027218:	e1a00000 	nop			@ (mov r0, r0)
8002721c:	e51b0008 	ldr	r0, [fp, #-8]
80027220:	ebffeff4 	bl	800231f8 <ilock>
80027224:	e51b3008 	ldr	r3, [fp, #-8]
80027228:	e1d331f6 	ldrsh	r3, [r3, #22]
8002722c:	e6ff3073 	uxth	r3, r3
80027230:	e2433001 	sub	r3, r3, #1
80027234:	e6ff3073 	uxth	r3, r3
80027238:	e6bf2073 	sxth	r2, r3
8002723c:	e51b3008 	ldr	r3, [fp, #-8]
80027240:	e1c321b6 	strh	r2, [r3, #22]
80027244:	e51b0008 	ldr	r0, [fp, #-8]
80027248:	ebffef50 	bl	80022f90 <iupdate>
8002724c:	e51b0008 	ldr	r0, [fp, #-8]
80027250:	ebfff0a9 	bl	800234fc <iunlockput>
80027254:	ebfff4a7 	bl	800244f8 <commit_trans>
80027258:	e3e03000 	mvn	r3, #0
8002725c:	e1a00003 	mov	r0, r3
80027260:	e24bd004 	sub	sp, fp, #4
80027264:	e8bd8800 	pop	{fp, pc}

80027268 <isdirempty>:
80027268:	e92d4800 	push	{fp, lr}
8002726c:	e28db004 	add	fp, sp, #4
80027270:	e24dd020 	sub	sp, sp, #32
80027274:	e50b0020 	str	r0, [fp, #-32]	@ 0xffffffe0
80027278:	e3a03020 	mov	r3, #32
8002727c:	e50b3008 	str	r3, [fp, #-8]
80027280:	ea000011 	b	800272cc <isdirempty+0x64>
80027284:	e51b2008 	ldr	r2, [fp, #-8]
80027288:	e24b1018 	sub	r1, fp, #24
8002728c:	e3a03010 	mov	r3, #16
80027290:	e51b0020 	ldr	r0, [fp, #-32]	@ 0xffffffe0
80027294:	ebfff183 	bl	800238a8 <readi>
80027298:	e1a03000 	mov	r3, r0
8002729c:	e3530010 	cmp	r3, #16
800272a0:	0a000001 	beq	800272ac <isdirempty+0x44>
800272a4:	e59f0044 	ldr	r0, [pc, #68]	@ 800272f0 <isdirempty+0x88>
800272a8:	ebffea05 	bl	80021ac4 <panic>
800272ac:	e15b31b8 	ldrh	r3, [fp, #-24]	@ 0xffffffe8
800272b0:	e3530000 	cmp	r3, #0
800272b4:	0a000001 	beq	800272c0 <isdirempty+0x58>
800272b8:	e3a03000 	mov	r3, #0
800272bc:	ea000008 	b	800272e4 <isdirempty+0x7c>
800272c0:	e51b3008 	ldr	r3, [fp, #-8]
800272c4:	e2833010 	add	r3, r3, #16
800272c8:	e50b3008 	str	r3, [fp, #-8]
800272cc:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
800272d0:	e5932018 	ldr	r2, [r3, #24]
800272d4:	e51b3008 	ldr	r3, [fp, #-8]
800272d8:	e1520003 	cmp	r2, r3
800272dc:	8affffe8 	bhi	80027284 <isdirempty+0x1c>
800272e0:	e3a03001 	mov	r3, #1
800272e4:	e1a00003 	mov	r0, r3
800272e8:	e24bd004 	sub	sp, fp, #4
800272ec:	e8bd8800 	pop	{fp, pc}
800272f0:	8002a308 	.word	0x8002a308

800272f4 <sys_unlink>:
800272f4:	e92d4800 	push	{fp, lr}
800272f8:	e28db004 	add	fp, sp, #4
800272fc:	e24dd030 	sub	sp, sp, #48	@ 0x30
80027300:	e24b3030 	sub	r3, fp, #48	@ 0x30
80027304:	e1a01003 	mov	r1, r3
80027308:	e3a00000 	mov	r0, #0
8002730c:	ebfffe23 	bl	80026ba0 <argstr>
80027310:	e1a03000 	mov	r3, r0
80027314:	e3530000 	cmp	r3, #0
80027318:	aa000001 	bge	80027324 <sys_unlink+0x30>
8002731c:	e3e03000 	mvn	r3, #0
80027320:	ea00006d 	b	800274dc <sys_unlink+0x1e8>
80027324:	e51b3030 	ldr	r3, [fp, #-48]	@ 0xffffffd0
80027328:	e24b202c 	sub	r2, fp, #44	@ 0x2c
8002732c:	e1a01002 	mov	r1, r2
80027330:	e1a00003 	mov	r0, r3
80027334:	ebfff38f 	bl	80024178 <nameiparent>
80027338:	e50b0008 	str	r0, [fp, #-8]
8002733c:	e51b3008 	ldr	r3, [fp, #-8]
80027340:	e3530000 	cmp	r3, #0
80027344:	1a000001 	bne	80027350 <sys_unlink+0x5c>
80027348:	e3e03000 	mvn	r3, #0
8002734c:	ea000062 	b	800274dc <sys_unlink+0x1e8>
80027350:	ebfff454 	bl	800244a8 <begin_trans>
80027354:	e51b0008 	ldr	r0, [fp, #-8]
80027358:	ebffefa6 	bl	800231f8 <ilock>
8002735c:	e24b302c 	sub	r3, fp, #44	@ 0x2c
80027360:	e59f1180 	ldr	r1, [pc, #384]	@ 800274e8 <sys_unlink+0x1f4>
80027364:	e1a00003 	mov	r0, r3
80027368:	ebfff250 	bl	80023cb0 <namecmp>
8002736c:	e1a03000 	mov	r3, r0
80027370:	e3530000 	cmp	r3, #0
80027374:	0a000051 	beq	800274c0 <sys_unlink+0x1cc>
80027378:	e24b302c 	sub	r3, fp, #44	@ 0x2c
8002737c:	e59f1168 	ldr	r1, [pc, #360]	@ 800274ec <sys_unlink+0x1f8>
80027380:	e1a00003 	mov	r0, r3
80027384:	ebfff249 	bl	80023cb0 <namecmp>
80027388:	e1a03000 	mov	r3, r0
8002738c:	e3530000 	cmp	r3, #0
80027390:	0a00004a 	beq	800274c0 <sys_unlink+0x1cc>
80027394:	e24b2034 	sub	r2, fp, #52	@ 0x34
80027398:	e24b302c 	sub	r3, fp, #44	@ 0x2c
8002739c:	e1a01003 	mov	r1, r3
800273a0:	e51b0008 	ldr	r0, [fp, #-8]
800273a4:	ebfff24e 	bl	80023ce4 <dirlookup>
800273a8:	e50b000c 	str	r0, [fp, #-12]
800273ac:	e51b300c 	ldr	r3, [fp, #-12]
800273b0:	e3530000 	cmp	r3, #0
800273b4:	0a000043 	beq	800274c8 <sys_unlink+0x1d4>
800273b8:	e51b000c 	ldr	r0, [fp, #-12]
800273bc:	ebffef8d 	bl	800231f8 <ilock>
800273c0:	e51b300c 	ldr	r3, [fp, #-12]
800273c4:	e1d331f6 	ldrsh	r3, [r3, #22]
800273c8:	e3530000 	cmp	r3, #0
800273cc:	ca000001 	bgt	800273d8 <sys_unlink+0xe4>
800273d0:	e59f0118 	ldr	r0, [pc, #280]	@ 800274f0 <sys_unlink+0x1fc>
800273d4:	ebffe9ba 	bl	80021ac4 <panic>
800273d8:	e51b300c 	ldr	r3, [fp, #-12]
800273dc:	e1d331f0 	ldrsh	r3, [r3, #16]
800273e0:	e3530001 	cmp	r3, #1
800273e4:	1a000007 	bne	80027408 <sys_unlink+0x114>
800273e8:	e51b000c 	ldr	r0, [fp, #-12]
800273ec:	ebffff9d 	bl	80027268 <isdirempty>
800273f0:	e1a03000 	mov	r3, r0
800273f4:	e3530000 	cmp	r3, #0
800273f8:	1a000002 	bne	80027408 <sys_unlink+0x114>
800273fc:	e51b000c 	ldr	r0, [fp, #-12]
80027400:	ebfff03d 	bl	800234fc <iunlockput>
80027404:	ea000030 	b	800274cc <sys_unlink+0x1d8>
80027408:	e24b301c 	sub	r3, fp, #28
8002740c:	e3a02010 	mov	r2, #16
80027410:	e3a01000 	mov	r1, #0
80027414:	e1a00003 	mov	r0, r3
80027418:	ebffe2f8 	bl	80020000 <memset>
8002741c:	e51b2034 	ldr	r2, [fp, #-52]	@ 0xffffffcc
80027420:	e24b101c 	sub	r1, fp, #28
80027424:	e3a03010 	mov	r3, #16
80027428:	e51b0008 	ldr	r0, [fp, #-8]
8002742c:	ebfff198 	bl	80023a94 <writei>
80027430:	e1a03000 	mov	r3, r0
80027434:	e3530010 	cmp	r3, #16
80027438:	0a000001 	beq	80027444 <sys_unlink+0x150>
8002743c:	e59f00b0 	ldr	r0, [pc, #176]	@ 800274f4 <sys_unlink+0x200>
80027440:	ebffe99f 	bl	80021ac4 <panic>
80027444:	e51b300c 	ldr	r3, [fp, #-12]
80027448:	e1d331f0 	ldrsh	r3, [r3, #16]
8002744c:	e3530001 	cmp	r3, #1
80027450:	1a000009 	bne	8002747c <sys_unlink+0x188>
80027454:	e51b3008 	ldr	r3, [fp, #-8]
80027458:	e1d331f6 	ldrsh	r3, [r3, #22]
8002745c:	e6ff3073 	uxth	r3, r3
80027460:	e2433001 	sub	r3, r3, #1
80027464:	e6ff3073 	uxth	r3, r3
80027468:	e6bf2073 	sxth	r2, r3
8002746c:	e51b3008 	ldr	r3, [fp, #-8]
80027470:	e1c321b6 	strh	r2, [r3, #22]
80027474:	e51b0008 	ldr	r0, [fp, #-8]
80027478:	ebffeec4 	bl	80022f90 <iupdate>
8002747c:	e51b0008 	ldr	r0, [fp, #-8]
80027480:	ebfff01d 	bl	800234fc <iunlockput>
80027484:	e51b300c 	ldr	r3, [fp, #-12]
80027488:	e1d331f6 	ldrsh	r3, [r3, #22]
8002748c:	e6ff3073 	uxth	r3, r3
80027490:	e2433001 	sub	r3, r3, #1
80027494:	e6ff3073 	uxth	r3, r3
80027498:	e6bf2073 	sxth	r2, r3
8002749c:	e51b300c 	ldr	r3, [fp, #-12]
800274a0:	e1c321b6 	strh	r2, [r3, #22]
800274a4:	e51b000c 	ldr	r0, [fp, #-12]
800274a8:	ebffeeb8 	bl	80022f90 <iupdate>
800274ac:	e51b000c 	ldr	r0, [fp, #-12]
800274b0:	ebfff011 	bl	800234fc <iunlockput>
800274b4:	ebfff40f 	bl	800244f8 <commit_trans>
800274b8:	e3a03000 	mov	r3, #0
800274bc:	ea000006 	b	800274dc <sys_unlink+0x1e8>
800274c0:	e1a00000 	nop			@ (mov r0, r0)
800274c4:	ea000000 	b	800274cc <sys_unlink+0x1d8>
800274c8:	e1a00000 	nop			@ (mov r0, r0)
800274cc:	e51b0008 	ldr	r0, [fp, #-8]
800274d0:	ebfff009 	bl	800234fc <iunlockput>
800274d4:	ebfff407 	bl	800244f8 <commit_trans>
800274d8:	e3e03000 	mvn	r3, #0
800274dc:	e1a00003 	mov	r0, r3
800274e0:	e24bd004 	sub	sp, fp, #4
800274e4:	e8bd8800 	pop	{fp, pc}
800274e8:	8002a31c 	.word	0x8002a31c
800274ec:	8002a320 	.word	0x8002a320
800274f0:	8002a324 	.word	0x8002a324
800274f4:	8002a338 	.word	0x8002a338

800274f8 <create>:
800274f8:	e92d4800 	push	{fp, lr}
800274fc:	e28db004 	add	fp, sp, #4
80027500:	e24dd030 	sub	sp, sp, #48	@ 0x30
80027504:	e50b0028 	str	r0, [fp, #-40]	@ 0xffffffd8
80027508:	e1a00001 	mov	r0, r1
8002750c:	e1a01002 	mov	r1, r2
80027510:	e1a02003 	mov	r2, r3
80027514:	e1a03000 	mov	r3, r0
80027518:	e14b32ba 	strh	r3, [fp, #-42]	@ 0xffffffd6
8002751c:	e1a03001 	mov	r3, r1
80027520:	e14b32bc 	strh	r3, [fp, #-44]	@ 0xffffffd4
80027524:	e1a03002 	mov	r3, r2
80027528:	e14b32be 	strh	r3, [fp, #-46]	@ 0xffffffd2
8002752c:	e24b3020 	sub	r3, fp, #32
80027530:	e1a01003 	mov	r1, r3
80027534:	e51b0028 	ldr	r0, [fp, #-40]	@ 0xffffffd8
80027538:	ebfff30e 	bl	80024178 <nameiparent>
8002753c:	e50b0008 	str	r0, [fp, #-8]
80027540:	e51b3008 	ldr	r3, [fp, #-8]
80027544:	e3530000 	cmp	r3, #0
80027548:	1a000001 	bne	80027554 <create+0x5c>
8002754c:	e3a03000 	mov	r3, #0
80027550:	ea000063 	b	800276e4 <create+0x1ec>
80027554:	e51b0008 	ldr	r0, [fp, #-8]
80027558:	ebffef26 	bl	800231f8 <ilock>
8002755c:	e24b2010 	sub	r2, fp, #16
80027560:	e24b3020 	sub	r3, fp, #32
80027564:	e1a01003 	mov	r1, r3
80027568:	e51b0008 	ldr	r0, [fp, #-8]
8002756c:	ebfff1dc 	bl	80023ce4 <dirlookup>
80027570:	e50b000c 	str	r0, [fp, #-12]
80027574:	e51b300c 	ldr	r3, [fp, #-12]
80027578:	e3530000 	cmp	r3, #0
8002757c:	0a000010 	beq	800275c4 <create+0xcc>
80027580:	e51b0008 	ldr	r0, [fp, #-8]
80027584:	ebffefdc 	bl	800234fc <iunlockput>
80027588:	e51b000c 	ldr	r0, [fp, #-12]
8002758c:	ebffef19 	bl	800231f8 <ilock>
80027590:	e15b32fa 	ldrsh	r3, [fp, #-42]	@ 0xffffffd6
80027594:	e3530002 	cmp	r3, #2
80027598:	1a000005 	bne	800275b4 <create+0xbc>
8002759c:	e51b300c 	ldr	r3, [fp, #-12]
800275a0:	e1d331f0 	ldrsh	r3, [r3, #16]
800275a4:	e3530002 	cmp	r3, #2
800275a8:	1a000001 	bne	800275b4 <create+0xbc>
800275ac:	e51b300c 	ldr	r3, [fp, #-12]
800275b0:	ea00004b 	b	800276e4 <create+0x1ec>
800275b4:	e51b000c 	ldr	r0, [fp, #-12]
800275b8:	ebffefcf 	bl	800234fc <iunlockput>
800275bc:	e3a03000 	mov	r3, #0
800275c0:	ea000047 	b	800276e4 <create+0x1ec>
800275c4:	e51b3008 	ldr	r3, [fp, #-8]
800275c8:	e5933000 	ldr	r3, [r3]
800275cc:	e15b22fa 	ldrsh	r2, [fp, #-42]	@ 0xffffffd6
800275d0:	e1a01002 	mov	r1, r2
800275d4:	e1a00003 	mov	r0, r3
800275d8:	ebffee2c 	bl	80022e90 <ialloc>
800275dc:	e50b000c 	str	r0, [fp, #-12]
800275e0:	e51b300c 	ldr	r3, [fp, #-12]
800275e4:	e3530000 	cmp	r3, #0
800275e8:	1a000001 	bne	800275f4 <create+0xfc>
800275ec:	e59f00fc 	ldr	r0, [pc, #252]	@ 800276f0 <create+0x1f8>
800275f0:	ebffe933 	bl	80021ac4 <panic>
800275f4:	e51b000c 	ldr	r0, [fp, #-12]
800275f8:	ebffeefe 	bl	800231f8 <ilock>
800275fc:	e51b300c 	ldr	r3, [fp, #-12]
80027600:	e15b22bc 	ldrh	r2, [fp, #-44]	@ 0xffffffd4
80027604:	e1c321b2 	strh	r2, [r3, #18]
80027608:	e51b300c 	ldr	r3, [fp, #-12]
8002760c:	e15b22be 	ldrh	r2, [fp, #-46]	@ 0xffffffd2
80027610:	e1c321b4 	strh	r2, [r3, #20]
80027614:	e51b300c 	ldr	r3, [fp, #-12]
80027618:	e3a02001 	mov	r2, #1
8002761c:	e1c321b6 	strh	r2, [r3, #22]
80027620:	e51b000c 	ldr	r0, [fp, #-12]
80027624:	ebffee59 	bl	80022f90 <iupdate>
80027628:	e15b32fa 	ldrsh	r3, [fp, #-42]	@ 0xffffffd6
8002762c:	e3530001 	cmp	r3, #1
80027630:	1a00001d 	bne	800276ac <create+0x1b4>
80027634:	e51b3008 	ldr	r3, [fp, #-8]
80027638:	e1d331f6 	ldrsh	r3, [r3, #22]
8002763c:	e6ff3073 	uxth	r3, r3
80027640:	e2833001 	add	r3, r3, #1
80027644:	e6ff3073 	uxth	r3, r3
80027648:	e6bf2073 	sxth	r2, r3
8002764c:	e51b3008 	ldr	r3, [fp, #-8]
80027650:	e1c321b6 	strh	r2, [r3, #22]
80027654:	e51b0008 	ldr	r0, [fp, #-8]
80027658:	ebffee4c 	bl	80022f90 <iupdate>
8002765c:	e51b300c 	ldr	r3, [fp, #-12]
80027660:	e5933004 	ldr	r3, [r3, #4]
80027664:	e1a02003 	mov	r2, r3
80027668:	e59f1084 	ldr	r1, [pc, #132]	@ 800276f4 <create+0x1fc>
8002766c:	e51b000c 	ldr	r0, [fp, #-12]
80027670:	ebfff1dd 	bl	80023dec <dirlink>
80027674:	e1a03000 	mov	r3, r0
80027678:	e3530000 	cmp	r3, #0
8002767c:	ba000008 	blt	800276a4 <create+0x1ac>
80027680:	e51b3008 	ldr	r3, [fp, #-8]
80027684:	e5933004 	ldr	r3, [r3, #4]
80027688:	e1a02003 	mov	r2, r3
8002768c:	e59f1064 	ldr	r1, [pc, #100]	@ 800276f8 <create+0x200>
80027690:	e51b000c 	ldr	r0, [fp, #-12]
80027694:	ebfff1d4 	bl	80023dec <dirlink>
80027698:	e1a03000 	mov	r3, r0
8002769c:	e3530000 	cmp	r3, #0
800276a0:	aa000001 	bge	800276ac <create+0x1b4>
800276a4:	e59f0050 	ldr	r0, [pc, #80]	@ 800276fc <create+0x204>
800276a8:	ebffe905 	bl	80021ac4 <panic>
800276ac:	e51b300c 	ldr	r3, [fp, #-12]
800276b0:	e5932004 	ldr	r2, [r3, #4]
800276b4:	e24b3020 	sub	r3, fp, #32
800276b8:	e1a01003 	mov	r1, r3
800276bc:	e51b0008 	ldr	r0, [fp, #-8]
800276c0:	ebfff1c9 	bl	80023dec <dirlink>
800276c4:	e1a03000 	mov	r3, r0
800276c8:	e3530000 	cmp	r3, #0
800276cc:	aa000001 	bge	800276d8 <create+0x1e0>
800276d0:	e59f0028 	ldr	r0, [pc, #40]	@ 80027700 <create+0x208>
800276d4:	ebffe8fa 	bl	80021ac4 <panic>
800276d8:	e51b0008 	ldr	r0, [fp, #-8]
800276dc:	ebffef86 	bl	800234fc <iunlockput>
800276e0:	e51b300c 	ldr	r3, [fp, #-12]
800276e4:	e1a00003 	mov	r0, r3
800276e8:	e24bd004 	sub	sp, fp, #4
800276ec:	e8bd8800 	pop	{fp, pc}
800276f0:	8002a348 	.word	0x8002a348
800276f4:	8002a31c 	.word	0x8002a31c
800276f8:	8002a320 	.word	0x8002a320
800276fc:	8002a358 	.word	0x8002a358
80027700:	8002a364 	.word	0x8002a364

80027704 <sys_open>:
80027704:	e92d4800 	push	{fp, lr}
80027708:	e28db004 	add	fp, sp, #4
8002770c:	e24dd018 	sub	sp, sp, #24
80027710:	e24b3014 	sub	r3, fp, #20
80027714:	e1a01003 	mov	r1, r3
80027718:	e3a00000 	mov	r0, #0
8002771c:	ebfffd1f 	bl	80026ba0 <argstr>
80027720:	e1a03000 	mov	r3, r0
80027724:	e3530000 	cmp	r3, #0
80027728:	ba000006 	blt	80027748 <sys_open+0x44>
8002772c:	e24b3018 	sub	r3, fp, #24
80027730:	e1a01003 	mov	r1, r3
80027734:	e3a00001 	mov	r0, #1
80027738:	ebfffcd4 	bl	80026a90 <argint>
8002773c:	e1a03000 	mov	r3, r0
80027740:	e3530000 	cmp	r3, #0
80027744:	aa000001 	bge	80027750 <sys_open+0x4c>
80027748:	e3e03000 	mvn	r3, #0
8002774c:	ea00005d 	b	800278c8 <sys_open+0x1c4>
80027750:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80027754:	e2033c02 	and	r3, r3, #512	@ 0x200
80027758:	e3530000 	cmp	r3, #0
8002775c:	0a00000c 	beq	80027794 <sys_open+0x90>
80027760:	ebfff350 	bl	800244a8 <begin_trans>
80027764:	e51b0014 	ldr	r0, [fp, #-20]	@ 0xffffffec
80027768:	e3a03000 	mov	r3, #0
8002776c:	e3a02000 	mov	r2, #0
80027770:	e3a01002 	mov	r1, #2
80027774:	ebffff5f 	bl	800274f8 <create>
80027778:	e50b0008 	str	r0, [fp, #-8]
8002777c:	ebfff35d 	bl	800244f8 <commit_trans>
80027780:	e51b3008 	ldr	r3, [fp, #-8]
80027784:	e3530000 	cmp	r3, #0
80027788:	1a000017 	bne	800277ec <sys_open+0xe8>
8002778c:	e3e03000 	mvn	r3, #0
80027790:	ea00004c 	b	800278c8 <sys_open+0x1c4>
80027794:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
80027798:	e1a00003 	mov	r0, r3
8002779c:	ebfff268 	bl	80024144 <namei>
800277a0:	e50b0008 	str	r0, [fp, #-8]
800277a4:	e51b3008 	ldr	r3, [fp, #-8]
800277a8:	e3530000 	cmp	r3, #0
800277ac:	1a000001 	bne	800277b8 <sys_open+0xb4>
800277b0:	e3e03000 	mvn	r3, #0
800277b4:	ea000043 	b	800278c8 <sys_open+0x1c4>
800277b8:	e51b0008 	ldr	r0, [fp, #-8]
800277bc:	ebffee8d 	bl	800231f8 <ilock>
800277c0:	e51b3008 	ldr	r3, [fp, #-8]
800277c4:	e1d331f0 	ldrsh	r3, [r3, #16]
800277c8:	e3530001 	cmp	r3, #1
800277cc:	1a000006 	bne	800277ec <sys_open+0xe8>
800277d0:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
800277d4:	e3530000 	cmp	r3, #0
800277d8:	0a000003 	beq	800277ec <sys_open+0xe8>
800277dc:	e51b0008 	ldr	r0, [fp, #-8]
800277e0:	ebffef45 	bl	800234fc <iunlockput>
800277e4:	e3e03000 	mvn	r3, #0
800277e8:	ea000036 	b	800278c8 <sys_open+0x1c4>
800277ec:	ebffeb7a 	bl	800225dc <filealloc>
800277f0:	e50b000c 	str	r0, [fp, #-12]
800277f4:	e51b300c 	ldr	r3, [fp, #-12]
800277f8:	e3530000 	cmp	r3, #0
800277fc:	0a000005 	beq	80027818 <sys_open+0x114>
80027800:	e51b000c 	ldr	r0, [fp, #-12]
80027804:	ebfffd69 	bl	80026db0 <fdalloc>
80027808:	e50b0010 	str	r0, [fp, #-16]
8002780c:	e51b3010 	ldr	r3, [fp, #-16]
80027810:	e3530000 	cmp	r3, #0
80027814:	aa000008 	bge	8002783c <sys_open+0x138>
80027818:	e51b300c 	ldr	r3, [fp, #-12]
8002781c:	e3530000 	cmp	r3, #0
80027820:	0a000001 	beq	8002782c <sys_open+0x128>
80027824:	e51b000c 	ldr	r0, [fp, #-12]
80027828:	ebffeba7 	bl	800226cc <fileclose>
8002782c:	e51b0008 	ldr	r0, [fp, #-8]
80027830:	ebffef31 	bl	800234fc <iunlockput>
80027834:	e3e03000 	mvn	r3, #0
80027838:	ea000022 	b	800278c8 <sys_open+0x1c4>
8002783c:	e51b0008 	ldr	r0, [fp, #-8]
80027840:	ebffeed0 	bl	80023388 <iunlock>
80027844:	e51b300c 	ldr	r3, [fp, #-12]
80027848:	e3a02002 	mov	r2, #2
8002784c:	e5c32000 	strb	r2, [r3]
80027850:	e51b300c 	ldr	r3, [fp, #-12]
80027854:	e51b2008 	ldr	r2, [fp, #-8]
80027858:	e5832010 	str	r2, [r3, #16]
8002785c:	e51b300c 	ldr	r3, [fp, #-12]
80027860:	e3a02000 	mov	r2, #0
80027864:	e5832014 	str	r2, [r3, #20]
80027868:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
8002786c:	e2033001 	and	r3, r3, #1
80027870:	e3530000 	cmp	r3, #0
80027874:	03a03001 	moveq	r3, #1
80027878:	13a03000 	movne	r3, #0
8002787c:	e6ef3073 	uxtb	r3, r3
80027880:	e1a02003 	mov	r2, r3
80027884:	e51b300c 	ldr	r3, [fp, #-12]
80027888:	e5c32008 	strb	r2, [r3, #8]
8002788c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80027890:	e2033001 	and	r3, r3, #1
80027894:	e3530000 	cmp	r3, #0
80027898:	1a000003 	bne	800278ac <sys_open+0x1a8>
8002789c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
800278a0:	e2033002 	and	r3, r3, #2
800278a4:	e3530000 	cmp	r3, #0
800278a8:	0a000001 	beq	800278b4 <sys_open+0x1b0>
800278ac:	e3a03001 	mov	r3, #1
800278b0:	ea000000 	b	800278b8 <sys_open+0x1b4>
800278b4:	e3a03000 	mov	r3, #0
800278b8:	e6ef2073 	uxtb	r2, r3
800278bc:	e51b300c 	ldr	r3, [fp, #-12]
800278c0:	e5c32009 	strb	r2, [r3, #9]
800278c4:	e51b3010 	ldr	r3, [fp, #-16]
800278c8:	e1a00003 	mov	r0, r3
800278cc:	e24bd004 	sub	sp, fp, #4
800278d0:	e8bd8800 	pop	{fp, pc}

800278d4 <sys_mkdir>:
800278d4:	e92d4800 	push	{fp, lr}
800278d8:	e28db004 	add	fp, sp, #4
800278dc:	e24dd008 	sub	sp, sp, #8
800278e0:	ebfff2f0 	bl	800244a8 <begin_trans>
800278e4:	e24b300c 	sub	r3, fp, #12
800278e8:	e1a01003 	mov	r1, r3
800278ec:	e3a00000 	mov	r0, #0
800278f0:	ebfffcaa 	bl	80026ba0 <argstr>
800278f4:	e1a03000 	mov	r3, r0
800278f8:	e3530000 	cmp	r3, #0
800278fc:	ba000008 	blt	80027924 <sys_mkdir+0x50>
80027900:	e51b000c 	ldr	r0, [fp, #-12]
80027904:	e3a03000 	mov	r3, #0
80027908:	e3a02000 	mov	r2, #0
8002790c:	e3a01001 	mov	r1, #1
80027910:	ebfffef8 	bl	800274f8 <create>
80027914:	e50b0008 	str	r0, [fp, #-8]
80027918:	e51b3008 	ldr	r3, [fp, #-8]
8002791c:	e3530000 	cmp	r3, #0
80027920:	1a000002 	bne	80027930 <sys_mkdir+0x5c>
80027924:	ebfff2f3 	bl	800244f8 <commit_trans>
80027928:	e3e03000 	mvn	r3, #0
8002792c:	ea000003 	b	80027940 <sys_mkdir+0x6c>
80027930:	e51b0008 	ldr	r0, [fp, #-8]
80027934:	ebffeef0 	bl	800234fc <iunlockput>
80027938:	ebfff2ee 	bl	800244f8 <commit_trans>
8002793c:	e3a03000 	mov	r3, #0
80027940:	e1a00003 	mov	r0, r3
80027944:	e24bd004 	sub	sp, fp, #4
80027948:	e8bd8800 	pop	{fp, pc}

8002794c <sys_mknod>:
8002794c:	e92d4800 	push	{fp, lr}
80027950:	e28db004 	add	fp, sp, #4
80027954:	e24dd018 	sub	sp, sp, #24
80027958:	ebfff2d2 	bl	800244a8 <begin_trans>
8002795c:	e24b3010 	sub	r3, fp, #16
80027960:	e1a01003 	mov	r1, r3
80027964:	e3a00000 	mov	r0, #0
80027968:	ebfffc8c 	bl	80026ba0 <argstr>
8002796c:	e50b0008 	str	r0, [fp, #-8]
80027970:	e51b3008 	ldr	r3, [fp, #-8]
80027974:	e3530000 	cmp	r3, #0
80027978:	ba000018 	blt	800279e0 <sys_mknod+0x94>
8002797c:	e24b3014 	sub	r3, fp, #20
80027980:	e1a01003 	mov	r1, r3
80027984:	e3a00001 	mov	r0, #1
80027988:	ebfffc40 	bl	80026a90 <argint>
8002798c:	e1a03000 	mov	r3, r0
80027990:	e3530000 	cmp	r3, #0
80027994:	ba000011 	blt	800279e0 <sys_mknod+0x94>
80027998:	e24b3018 	sub	r3, fp, #24
8002799c:	e1a01003 	mov	r1, r3
800279a0:	e3a00002 	mov	r0, #2
800279a4:	ebfffc39 	bl	80026a90 <argint>
800279a8:	e1a03000 	mov	r3, r0
800279ac:	e3530000 	cmp	r3, #0
800279b0:	ba00000a 	blt	800279e0 <sys_mknod+0x94>
800279b4:	e51b0010 	ldr	r0, [fp, #-16]
800279b8:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
800279bc:	e6bf2073 	sxth	r2, r3
800279c0:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
800279c4:	e6bf3073 	sxth	r3, r3
800279c8:	e3a01003 	mov	r1, #3
800279cc:	ebfffec9 	bl	800274f8 <create>
800279d0:	e50b000c 	str	r0, [fp, #-12]
800279d4:	e51b300c 	ldr	r3, [fp, #-12]
800279d8:	e3530000 	cmp	r3, #0
800279dc:	1a000002 	bne	800279ec <sys_mknod+0xa0>
800279e0:	ebfff2c4 	bl	800244f8 <commit_trans>
800279e4:	e3e03000 	mvn	r3, #0
800279e8:	ea000003 	b	800279fc <sys_mknod+0xb0>
800279ec:	e51b000c 	ldr	r0, [fp, #-12]
800279f0:	ebffeec1 	bl	800234fc <iunlockput>
800279f4:	ebfff2bf 	bl	800244f8 <commit_trans>
800279f8:	e3a03000 	mov	r3, #0
800279fc:	e1a00003 	mov	r0, r3
80027a00:	e24bd004 	sub	sp, fp, #4
80027a04:	e8bd8800 	pop	{fp, pc}

80027a08 <sys_chdir>:
80027a08:	e92d4800 	push	{fp, lr}
80027a0c:	e28db004 	add	fp, sp, #4
80027a10:	e24dd008 	sub	sp, sp, #8
80027a14:	e24b300c 	sub	r3, fp, #12
80027a18:	e1a01003 	mov	r1, r3
80027a1c:	e3a00000 	mov	r0, #0
80027a20:	ebfffc5e 	bl	80026ba0 <argstr>
80027a24:	e1a03000 	mov	r3, r0
80027a28:	e3530000 	cmp	r3, #0
80027a2c:	ba000006 	blt	80027a4c <sys_chdir+0x44>
80027a30:	e51b300c 	ldr	r3, [fp, #-12]
80027a34:	e1a00003 	mov	r0, r3
80027a38:	ebfff1c1 	bl	80024144 <namei>
80027a3c:	e50b0008 	str	r0, [fp, #-8]
80027a40:	e51b3008 	ldr	r3, [fp, #-8]
80027a44:	e3530000 	cmp	r3, #0
80027a48:	1a000001 	bne	80027a54 <sys_chdir+0x4c>
80027a4c:	e3e03000 	mvn	r3, #0
80027a50:	ea000015 	b	80027aac <sys_chdir+0xa4>
80027a54:	e51b0008 	ldr	r0, [fp, #-8]
80027a58:	ebffede6 	bl	800231f8 <ilock>
80027a5c:	e51b3008 	ldr	r3, [fp, #-8]
80027a60:	e1d331f0 	ldrsh	r3, [r3, #16]
80027a64:	e3530001 	cmp	r3, #1
80027a68:	0a000003 	beq	80027a7c <sys_chdir+0x74>
80027a6c:	e51b0008 	ldr	r0, [fp, #-8]
80027a70:	ebffeea1 	bl	800234fc <iunlockput>
80027a74:	e3e03000 	mvn	r3, #0
80027a78:	ea00000b 	b	80027aac <sys_chdir+0xa4>
80027a7c:	e51b0008 	ldr	r0, [fp, #-8]
80027a80:	ebffee40 	bl	80023388 <iunlock>
80027a84:	e59f302c 	ldr	r3, [pc, #44]	@ 80027ab8 <sys_chdir+0xb0>
80027a88:	e5933000 	ldr	r3, [r3]
80027a8c:	e5933068 	ldr	r3, [r3, #104]	@ 0x68
80027a90:	e1a00003 	mov	r0, r3
80027a94:	ebffee5d 	bl	80023410 <iput>
80027a98:	e59f3018 	ldr	r3, [pc, #24]	@ 80027ab8 <sys_chdir+0xb0>
80027a9c:	e5933000 	ldr	r3, [r3]
80027aa0:	e51b2008 	ldr	r2, [fp, #-8]
80027aa4:	e5832068 	str	r2, [r3, #104]	@ 0x68
80027aa8:	e3a03000 	mov	r3, #0
80027aac:	e1a00003 	mov	r0, r3
80027ab0:	e24bd004 	sub	sp, fp, #4
80027ab4:	e8bd8800 	pop	{fp, pc}
80027ab8:	800b0e9c 	.word	0x800b0e9c

80027abc <sys_exec>:
80027abc:	e92d4800 	push	{fp, lr}
80027ac0:	e28db004 	add	fp, sp, #4
80027ac4:	e24dd090 	sub	sp, sp, #144	@ 0x90
80027ac8:	e24b300c 	sub	r3, fp, #12
80027acc:	e1a01003 	mov	r1, r3
80027ad0:	e3a00000 	mov	r0, #0
80027ad4:	ebfffc31 	bl	80026ba0 <argstr>
80027ad8:	e1a03000 	mov	r3, r0
80027adc:	e3530000 	cmp	r3, #0
80027ae0:	ba000006 	blt	80027b00 <sys_exec+0x44>
80027ae4:	e24b3090 	sub	r3, fp, #144	@ 0x90
80027ae8:	e1a01003 	mov	r1, r3
80027aec:	e3a00001 	mov	r0, #1
80027af0:	ebfffbe6 	bl	80026a90 <argint>
80027af4:	e1a03000 	mov	r3, r0
80027af8:	e3530000 	cmp	r3, #0
80027afc:	aa000001 	bge	80027b08 <sys_exec+0x4c>
80027b00:	e3e03000 	mvn	r3, #0
80027b04:	ea00003a 	b	80027bf4 <sys_exec+0x138>
80027b08:	e24b308c 	sub	r3, fp, #140	@ 0x8c
80027b0c:	e3a02080 	mov	r2, #128	@ 0x80
80027b10:	e3a01000 	mov	r1, #0
80027b14:	e1a00003 	mov	r0, r3
80027b18:	ebffe138 	bl	80020000 <memset>
80027b1c:	e3a03000 	mov	r3, #0
80027b20:	e50b3008 	str	r3, [fp, #-8]
80027b24:	e51b3008 	ldr	r3, [fp, #-8]
80027b28:	e353001f 	cmp	r3, #31
80027b2c:	9a000001 	bls	80027b38 <sys_exec+0x7c>
80027b30:	e3e03000 	mvn	r3, #0
80027b34:	ea00002e 	b	80027bf4 <sys_exec+0x138>
80027b38:	e51b3008 	ldr	r3, [fp, #-8]
80027b3c:	e1a03103 	lsl	r3, r3, #2
80027b40:	e1a02003 	mov	r2, r3
80027b44:	e51b3090 	ldr	r3, [fp, #-144]	@ 0xffffff70
80027b48:	e0823003 	add	r3, r2, r3
80027b4c:	e24b2094 	sub	r2, fp, #148	@ 0x94
80027b50:	e1a01002 	mov	r1, r2
80027b54:	e1a00003 	mov	r0, r3
80027b58:	ebfffb80 	bl	80026960 <fetchint>
80027b5c:	e1a03000 	mov	r3, r0
80027b60:	e3530000 	cmp	r3, #0
80027b64:	aa000001 	bge	80027b70 <sys_exec+0xb4>
80027b68:	e3e03000 	mvn	r3, #0
80027b6c:	ea000020 	b	80027bf4 <sys_exec+0x138>
80027b70:	e51b3094 	ldr	r3, [fp, #-148]	@ 0xffffff6c
80027b74:	e3530000 	cmp	r3, #0
80027b78:	1a00000d 	bne	80027bb4 <sys_exec+0xf8>
80027b7c:	e51b3008 	ldr	r3, [fp, #-8]
80027b80:	e1a03103 	lsl	r3, r3, #2
80027b84:	e2433004 	sub	r3, r3, #4
80027b88:	e083300b 	add	r3, r3, fp
80027b8c:	e3a02000 	mov	r2, #0
80027b90:	e5032088 	str	r2, [r3, #-136]	@ 0xffffff78
80027b94:	e1a00000 	nop			@ (mov r0, r0)
80027b98:	e51b300c 	ldr	r3, [fp, #-12]
80027b9c:	e24b208c 	sub	r2, fp, #140	@ 0x8c
80027ba0:	e1a01002 	mov	r1, r2
80027ba4:	e1a00003 	mov	r0, r3
80027ba8:	ebffe94f 	bl	800220ec <exec>
80027bac:	e1a03000 	mov	r3, r0
80027bb0:	ea00000f 	b	80027bf4 <sys_exec+0x138>
80027bb4:	e51b0094 	ldr	r0, [fp, #-148]	@ 0xffffff6c
80027bb8:	e24b208c 	sub	r2, fp, #140	@ 0x8c
80027bbc:	e51b3008 	ldr	r3, [fp, #-8]
80027bc0:	e1a03103 	lsl	r3, r3, #2
80027bc4:	e0823003 	add	r3, r2, r3
80027bc8:	e1a01003 	mov	r1, r3
80027bcc:	ebfffb81 	bl	800269d8 <fetchstr>
80027bd0:	e1a03000 	mov	r3, r0
80027bd4:	e3530000 	cmp	r3, #0
80027bd8:	aa000001 	bge	80027be4 <sys_exec+0x128>
80027bdc:	e3e03000 	mvn	r3, #0
80027be0:	ea000003 	b	80027bf4 <sys_exec+0x138>
80027be4:	e51b3008 	ldr	r3, [fp, #-8]
80027be8:	e2833001 	add	r3, r3, #1
80027bec:	e50b3008 	str	r3, [fp, #-8]
80027bf0:	eaffffcb 	b	80027b24 <sys_exec+0x68>
80027bf4:	e1a00003 	mov	r0, r3
80027bf8:	e24bd004 	sub	sp, fp, #4
80027bfc:	e8bd8800 	pop	{fp, pc}

80027c00 <sys_pipe>:
80027c00:	e92d4800 	push	{fp, lr}
80027c04:	e28db004 	add	fp, sp, #4
80027c08:	e24dd018 	sub	sp, sp, #24
80027c0c:	e24b3010 	sub	r3, fp, #16
80027c10:	e3a02008 	mov	r2, #8
80027c14:	e1a01003 	mov	r1, r3
80027c18:	e3a00000 	mov	r0, #0
80027c1c:	ebfffbb6 	bl	80026afc <argptr>
80027c20:	e1a03000 	mov	r3, r0
80027c24:	e3530000 	cmp	r3, #0
80027c28:	aa000001 	bge	80027c34 <sys_pipe+0x34>
80027c2c:	e3e03000 	mvn	r3, #0
80027c30:	ea000032 	b	80027d00 <sys_pipe+0x100>
80027c34:	e24b2018 	sub	r2, fp, #24
80027c38:	e24b3014 	sub	r3, fp, #20
80027c3c:	e1a01002 	mov	r1, r2
80027c40:	e1a00003 	mov	r0, r3
80027c44:	ebfff33f 	bl	80024948 <pipealloc>
80027c48:	e1a03000 	mov	r3, r0
80027c4c:	e3530000 	cmp	r3, #0
80027c50:	aa000001 	bge	80027c5c <sys_pipe+0x5c>
80027c54:	e3e03000 	mvn	r3, #0
80027c58:	ea000028 	b	80027d00 <sys_pipe+0x100>
80027c5c:	e3e03000 	mvn	r3, #0
80027c60:	e50b3008 	str	r3, [fp, #-8]
80027c64:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
80027c68:	e1a00003 	mov	r0, r3
80027c6c:	ebfffc4f 	bl	80026db0 <fdalloc>
80027c70:	e50b0008 	str	r0, [fp, #-8]
80027c74:	e51b3008 	ldr	r3, [fp, #-8]
80027c78:	e3530000 	cmp	r3, #0
80027c7c:	ba000006 	blt	80027c9c <sys_pipe+0x9c>
80027c80:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80027c84:	e1a00003 	mov	r0, r3
80027c88:	ebfffc48 	bl	80026db0 <fdalloc>
80027c8c:	e50b000c 	str	r0, [fp, #-12]
80027c90:	e51b300c 	ldr	r3, [fp, #-12]
80027c94:	e3530000 	cmp	r3, #0
80027c98:	aa000010 	bge	80027ce0 <sys_pipe+0xe0>
80027c9c:	e51b3008 	ldr	r3, [fp, #-8]
80027ca0:	e3530000 	cmp	r3, #0
80027ca4:	ba000005 	blt	80027cc0 <sys_pipe+0xc0>
80027ca8:	e59f305c 	ldr	r3, [pc, #92]	@ 80027d0c <sys_pipe+0x10c>
80027cac:	e5933000 	ldr	r3, [r3]
80027cb0:	e51b2008 	ldr	r2, [fp, #-8]
80027cb4:	e282200a 	add	r2, r2, #10
80027cb8:	e3a01000 	mov	r1, #0
80027cbc:	e7831102 	str	r1, [r3, r2, lsl #2]
80027cc0:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
80027cc4:	e1a00003 	mov	r0, r3
80027cc8:	ebffea7f 	bl	800226cc <fileclose>
80027ccc:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80027cd0:	e1a00003 	mov	r0, r3
80027cd4:	ebffea7c 	bl	800226cc <fileclose>
80027cd8:	e3e03000 	mvn	r3, #0
80027cdc:	ea000007 	b	80027d00 <sys_pipe+0x100>
80027ce0:	e51b3010 	ldr	r3, [fp, #-16]
80027ce4:	e51b2008 	ldr	r2, [fp, #-8]
80027ce8:	e5832000 	str	r2, [r3]
80027cec:	e51b3010 	ldr	r3, [fp, #-16]
80027cf0:	e2833004 	add	r3, r3, #4
80027cf4:	e51b200c 	ldr	r2, [fp, #-12]
80027cf8:	e5832000 	str	r2, [r3]
80027cfc:	e3a03000 	mov	r3, #0
80027d00:	e1a00003 	mov	r0, r3
80027d04:	e24bd004 	sub	sp, fp, #4
80027d08:	e8bd8800 	pop	{fp, pc}
80027d0c:	800b0e9c 	.word	0x800b0e9c

80027d10 <sys_fork>:
80027d10:	e92d4800 	push	{fp, lr}
80027d14:	e28db004 	add	fp, sp, #4
80027d18:	ebfff731 	bl	800259e4 <fork>
80027d1c:	e1a03000 	mov	r3, r0
80027d20:	e1a00003 	mov	r0, r3
80027d24:	e8bd8800 	pop	{fp, pc}

80027d28 <sys_exit>:
80027d28:	e92d4800 	push	{fp, lr}
80027d2c:	e28db004 	add	fp, sp, #4
80027d30:	ebfff7a7 	bl	80025bd4 <exit>
80027d34:	e3a03000 	mov	r3, #0
80027d38:	e1a00003 	mov	r0, r3
80027d3c:	e8bd8800 	pop	{fp, pc}

80027d40 <sys_wait>:
80027d40:	e92d4800 	push	{fp, lr}
80027d44:	e28db004 	add	fp, sp, #4
80027d48:	ebfff803 	bl	80025d5c <wait>
80027d4c:	e1a03000 	mov	r3, r0
80027d50:	e1a00003 	mov	r0, r3
80027d54:	e8bd8800 	pop	{fp, pc}

80027d58 <sys_kill>:
80027d58:	e92d4800 	push	{fp, lr}
80027d5c:	e28db004 	add	fp, sp, #4
80027d60:	e24dd008 	sub	sp, sp, #8
80027d64:	e24b3008 	sub	r3, fp, #8
80027d68:	e1a01003 	mov	r1, r3
80027d6c:	e3a00000 	mov	r0, #0
80027d70:	ebfffb46 	bl	80026a90 <argint>
80027d74:	e1a03000 	mov	r3, r0
80027d78:	e3530000 	cmp	r3, #0
80027d7c:	aa000001 	bge	80027d88 <sys_kill+0x30>
80027d80:	e3e03000 	mvn	r3, #0
80027d84:	ea000003 	b	80027d98 <sys_kill+0x40>
80027d88:	e51b3008 	ldr	r3, [fp, #-8]
80027d8c:	e1a00003 	mov	r0, r3
80027d90:	ebfff990 	bl	800263d8 <kill>
80027d94:	e1a03000 	mov	r3, r0
80027d98:	e1a00003 	mov	r0, r3
80027d9c:	e24bd004 	sub	sp, fp, #4
80027da0:	e8bd8800 	pop	{fp, pc}

80027da4 <sys_getpid>:
80027da4:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
80027da8:	e28db000 	add	fp, sp, #0
80027dac:	e59f3014 	ldr	r3, [pc, #20]	@ 80027dc8 <sys_getpid+0x24>
80027db0:	e5933000 	ldr	r3, [r3]
80027db4:	e5933010 	ldr	r3, [r3, #16]
80027db8:	e1a00003 	mov	r0, r3
80027dbc:	e28bd000 	add	sp, fp, #0
80027dc0:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
80027dc4:	e12fff1e 	bx	lr
80027dc8:	800b0e9c 	.word	0x800b0e9c

80027dcc <sys_sbrk>:
80027dcc:	e92d4800 	push	{fp, lr}
80027dd0:	e28db004 	add	fp, sp, #4
80027dd4:	e24dd008 	sub	sp, sp, #8
80027dd8:	e24b300c 	sub	r3, fp, #12
80027ddc:	e1a01003 	mov	r1, r3
80027de0:	e3a00000 	mov	r0, #0
80027de4:	ebfffb29 	bl	80026a90 <argint>
80027de8:	e1a03000 	mov	r3, r0
80027dec:	e3530000 	cmp	r3, #0
80027df0:	aa000001 	bge	80027dfc <sys_sbrk+0x30>
80027df4:	e3e03000 	mvn	r3, #0
80027df8:	ea00000c 	b	80027e30 <sys_sbrk+0x64>
80027dfc:	e59f3038 	ldr	r3, [pc, #56]	@ 80027e3c <sys_sbrk+0x70>
80027e00:	e5933000 	ldr	r3, [r3]
80027e04:	e5933000 	ldr	r3, [r3]
80027e08:	e50b3008 	str	r3, [fp, #-8]
80027e0c:	e51b300c 	ldr	r3, [fp, #-12]
80027e10:	e1a00003 	mov	r0, r3
80027e14:	ebfff6b7 	bl	800258f8 <growproc>
80027e18:	e1a03000 	mov	r3, r0
80027e1c:	e3530000 	cmp	r3, #0
80027e20:	aa000001 	bge	80027e2c <sys_sbrk+0x60>
80027e24:	e3e03000 	mvn	r3, #0
80027e28:	ea000000 	b	80027e30 <sys_sbrk+0x64>
80027e2c:	e51b3008 	ldr	r3, [fp, #-8]
80027e30:	e1a00003 	mov	r0, r3
80027e34:	e24bd004 	sub	sp, fp, #4
80027e38:	e8bd8800 	pop	{fp, pc}
80027e3c:	800b0e9c 	.word	0x800b0e9c

80027e40 <sys_sleep>:
80027e40:	e92d4800 	push	{fp, lr}
80027e44:	e28db004 	add	fp, sp, #4
80027e48:	e24dd008 	sub	sp, sp, #8
80027e4c:	e24b300c 	sub	r3, fp, #12
80027e50:	e1a01003 	mov	r1, r3
80027e54:	e3a00000 	mov	r0, #0
80027e58:	ebfffb0c 	bl	80026a90 <argint>
80027e5c:	e1a03000 	mov	r3, r0
80027e60:	e3530000 	cmp	r3, #0
80027e64:	aa000001 	bge	80027e70 <sys_sleep+0x30>
80027e68:	e3e03000 	mvn	r3, #0
80027e6c:	ea00001f 	b	80027ef0 <sys_sleep+0xb0>
80027e70:	e59f0084 	ldr	r0, [pc, #132]	@ 80027efc <sys_sleep+0xbc>
80027e74:	ebfffa94 	bl	800268cc <acquire>
80027e78:	e59f3080 	ldr	r3, [pc, #128]	@ 80027f00 <sys_sleep+0xc0>
80027e7c:	e5933000 	ldr	r3, [r3]
80027e80:	e50b3008 	str	r3, [fp, #-8]
80027e84:	e59f3078 	ldr	r3, [pc, #120]	@ 80027f04 <sys_sleep+0xc4>
80027e88:	e5933000 	ldr	r3, [r3]
80027e8c:	e51b200c 	ldr	r2, [fp, #-12]
80027e90:	e5832080 	str	r2, [r3, #128]	@ 0x80
80027e94:	e59f1060 	ldr	r1, [pc, #96]	@ 80027efc <sys_sleep+0xbc>
80027e98:	e59f0060 	ldr	r0, [pc, #96]	@ 80027f00 <sys_sleep+0xc0>
80027e9c:	ebfff8b7 	bl	80026180 <sleep>
80027ea0:	ea000008 	b	80027ec8 <sys_sleep+0x88>
80027ea4:	e59f3058 	ldr	r3, [pc, #88]	@ 80027f04 <sys_sleep+0xc4>
80027ea8:	e5933000 	ldr	r3, [r3]
80027eac:	e5933024 	ldr	r3, [r3, #36]	@ 0x24
80027eb0:	e3530000 	cmp	r3, #0
80027eb4:	0a000003 	beq	80027ec8 <sys_sleep+0x88>
80027eb8:	e59f003c 	ldr	r0, [pc, #60]	@ 80027efc <sys_sleep+0xbc>
80027ebc:	ebfffa8d 	bl	800268f8 <release>
80027ec0:	e3e03000 	mvn	r3, #0
80027ec4:	ea000009 	b	80027ef0 <sys_sleep+0xb0>
80027ec8:	e59f3030 	ldr	r3, [pc, #48]	@ 80027f00 <sys_sleep+0xc0>
80027ecc:	e5932000 	ldr	r2, [r3]
80027ed0:	e51b3008 	ldr	r3, [fp, #-8]
80027ed4:	e0423003 	sub	r3, r2, r3
80027ed8:	e51b200c 	ldr	r2, [fp, #-12]
80027edc:	e1530002 	cmp	r3, r2
80027ee0:	3affffef 	bcc	80027ea4 <sys_sleep+0x64>
80027ee4:	e59f0010 	ldr	r0, [pc, #16]	@ 80027efc <sys_sleep+0xbc>
80027ee8:	ebfffa82 	bl	800268f8 <release>
80027eec:	e3a03000 	mov	r3, #0
80027ef0:	e1a00003 	mov	r0, r3
80027ef4:	e24bd004 	sub	sp, fp, #4
80027ef8:	e8bd8800 	pop	{fp, pc}
80027efc:	800b0f64 	.word	0x800b0f64
80027f00:	800b0f98 	.word	0x800b0f98
80027f04:	800b0e9c 	.word	0x800b0e9c

80027f08 <sys_uptime>:
80027f08:	e92d4800 	push	{fp, lr}
80027f0c:	e28db004 	add	fp, sp, #4
80027f10:	e24dd008 	sub	sp, sp, #8
80027f14:	e59f0024 	ldr	r0, [pc, #36]	@ 80027f40 <sys_uptime+0x38>
80027f18:	ebfffa6b 	bl	800268cc <acquire>
80027f1c:	e59f3020 	ldr	r3, [pc, #32]	@ 80027f44 <sys_uptime+0x3c>
80027f20:	e5933000 	ldr	r3, [r3]
80027f24:	e50b3008 	str	r3, [fp, #-8]
80027f28:	e59f0010 	ldr	r0, [pc, #16]	@ 80027f40 <sys_uptime+0x38>
80027f2c:	ebfffa71 	bl	800268f8 <release>
80027f30:	e51b3008 	ldr	r3, [fp, #-8]
80027f34:	e1a00003 	mov	r0, r3
80027f38:	e24bd004 	sub	sp, fp, #4
80027f3c:	e8bd8800 	pop	{fp, pc}
80027f40:	800b0f64 	.word	0x800b0f64
80027f44:	800b0f98 	.word	0x800b0f98

80027f48 <sys_disproc>:
80027f48:	e92d4800 	push	{fp, lr}
80027f4c:	e28db004 	add	fp, sp, #4
80027f50:	ebfff985 	bl	8002656c <disproc>
80027f54:	e3a03000 	mov	r3, #0
80027f58:	e1a00003 	mov	r0, r3
80027f5c:	e8bd8800 	pop	{fp, pc}

80027f60 <sys_srand>:
80027f60:	e92d4800 	push	{fp, lr}
80027f64:	e28db004 	add	fp, sp, #4
80027f68:	e24dd008 	sub	sp, sp, #8
80027f6c:	e24b3008 	sub	r3, fp, #8
80027f70:	e1a01003 	mov	r1, r3
80027f74:	e3a00000 	mov	r0, #0
80027f78:	ebfffac4 	bl	80026a90 <argint>
80027f7c:	e1a03000 	mov	r3, r0
80027f80:	e3530000 	cmp	r3, #0
80027f84:	aa000001 	bge	80027f90 <sys_srand+0x30>
80027f88:	e3e03000 	mvn	r3, #0
80027f8c:	ea000003 	b	80027fa0 <sys_srand+0x40>
80027f90:	e51b3008 	ldr	r3, [fp, #-8]
80027f94:	e1a00003 	mov	r0, r3
80027f98:	ebfff9bd 	bl	80026694 <srand>
80027f9c:	e3a03000 	mov	r3, #0
80027fa0:	e1a00003 	mov	r0, r3
80027fa4:	e24bd004 	sub	sp, fp, #4
80027fa8:	e8bd8800 	pop	{fp, pc}

80027fac <sys_setticket>:
80027fac:	e92d4800 	push	{fp, lr}
80027fb0:	e28db004 	add	fp, sp, #4
80027fb4:	e24dd008 	sub	sp, sp, #8
80027fb8:	e24b3008 	sub	r3, fp, #8
80027fbc:	e1a01003 	mov	r1, r3
80027fc0:	e3a00000 	mov	r0, #0
80027fc4:	ebfffab1 	bl	80026a90 <argint>
80027fc8:	e1a03000 	mov	r3, r0
80027fcc:	e3530000 	cmp	r3, #0
80027fd0:	aa000001 	bge	80027fdc <sys_setticket+0x30>
80027fd4:	e3e03000 	mvn	r3, #0
80027fd8:	ea000015 	b	80028034 <sys_setticket+0x88>
80027fdc:	e24b300c 	sub	r3, fp, #12
80027fe0:	e1a01003 	mov	r1, r3
80027fe4:	e3a00001 	mov	r0, #1
80027fe8:	ebfffaa8 	bl	80026a90 <argint>
80027fec:	e1a03000 	mov	r3, r0
80027ff0:	e3530000 	cmp	r3, #0
80027ff4:	aa000001 	bge	80028000 <sys_setticket+0x54>
80027ff8:	e3e03000 	mvn	r3, #0
80027ffc:	ea00000c 	b	80028034 <sys_setticket+0x88>
80028000:	e51b3008 	ldr	r3, [fp, #-8]
80028004:	e3530000 	cmp	r3, #0
80028008:	aa000003 	bge	8002801c <sys_setticket+0x70>
8002800c:	e59f002c 	ldr	r0, [pc, #44]	@ 80028040 <sys_setticket+0x94>
80028010:	ebffe620 	bl	80021898 <cprintf>
80028014:	e3e03000 	mvn	r3, #0
80028018:	ea000005 	b	80028034 <sys_setticket+0x88>
8002801c:	e51b3008 	ldr	r3, [fp, #-8]
80028020:	e51b200c 	ldr	r2, [fp, #-12]
80028024:	e1a01002 	mov	r1, r2
80028028:	e1a00003 	mov	r0, r3
8002802c:	ebfff9a9 	bl	800266d8 <setticket>
80028030:	e1a03000 	mov	r3, r0
80028034:	e1a00003 	mov	r0, r3
80028038:	e24bd004 	sub	sp, fp, #4
8002803c:	e8bd8800 	pop	{fp, pc}
80028040:	8002a374 	.word	0x8002a374

80028044 <sys_getpinfo>:
80028044:	e92d4800 	push	{fp, lr}
80028048:	e28db004 	add	fp, sp, #4
8002804c:	e24dd008 	sub	sp, sp, #8
80028050:	e24b300c 	sub	r3, fp, #12
80028054:	e3a02c05 	mov	r2, #1280	@ 0x500
80028058:	e1a01003 	mov	r1, r3
8002805c:	e3a00000 	mov	r0, #0
80028060:	ebfffaa5 	bl	80026afc <argptr>
80028064:	e1a03000 	mov	r3, r0
80028068:	e3530000 	cmp	r3, #0
8002806c:	aa000001 	bge	80028078 <sys_getpinfo+0x34>
80028070:	e3e03000 	mvn	r3, #0
80028074:	ea000004 	b	8002808c <sys_getpinfo+0x48>
80028078:	e24b300c 	sub	r3, fp, #12
8002807c:	e1a00003 	mov	r0, r3
80028080:	ebfff9e6 	bl	80026820 <getpinfo>
80028084:	e50b0008 	str	r0, [fp, #-8]
80028088:	e51b3008 	ldr	r3, [fp, #-8]
8002808c:	e1a00003 	mov	r0, r3
80028090:	e24bd004 	sub	sp, fp, #4
80028094:	e8bd8800 	pop	{fp, pc}

80028098 <trap_swi>:
80028098:	e92d5fff 	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, sl, fp, ip, lr}
8002809c:	e14f2000 	mrs	r2, SPSR
800280a0:	e92d0004 	stmfd	sp!, {r2}
800280a4:	e92d4000 	stmfd	sp!, {lr}
800280a8:	e94d6000 	stmdb	sp, {sp, lr}^
800280ac:	e24dd008 	sub	sp, sp, #8
800280b0:	e1a0000d 	mov	r0, sp
800280b4:	eb000054 	bl	8002820c <swi_handler>

800280b8 <trapret>:
800280b8:	e8dd6000 	ldm	sp, {sp, lr}^
800280bc:	e28dd008 	add	sp, sp, #8
800280c0:	e8bd4000 	ldmfd	sp!, {lr}
800280c4:	e8bd0004 	ldmfd	sp!, {r2}
800280c8:	e16ff002 	msr	SPSR_fsxc, r2
800280cc:	e8fd9fff 	ldm	sp!, {r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, sl, fp, ip, pc}^

800280d0 <trap_irq>:
800280d0:	e24ee004 	sub	lr, lr, #4
800280d4:	e92d4007 	push	{r0, r1, r2, lr}
800280d8:	e14f1000 	mrs	r1, SPSR
800280dc:	e1a0000d 	mov	r0, sp
800280e0:	e28dd010 	add	sp, sp, #16
800280e4:	e10f2000 	mrs	r2, CPSR
800280e8:	e3c2201f 	bic	r2, r2, #31
800280ec:	e3822013 	orr	r2, r2, #19
800280f0:	e12ff002 	msr	CPSR_fsxc, r2
800280f4:	e590200c 	ldr	r2, [r0, #12]
800280f8:	e92d0004 	stmfd	sp!, {r2}
800280fc:	e92d1ff8 	push	{r3, r4, r5, r6, r7, r8, r9, sl, fp, ip}
80028100:	e8900038 	ldm	r0, {r3, r4, r5}
80028104:	e92d0038 	push	{r3, r4, r5}
80028108:	e92d0002 	stmfd	sp!, {r1}
8002810c:	e92d4000 	stmfd	sp!, {lr}
80028110:	e94d6000 	stmdb	sp, {sp, lr}^
80028114:	e24dd008 	sub	sp, sp, #8
80028118:	e1a0000d 	mov	r0, sp
8002811c:	eb000047 	bl	80028240 <irq_handler>
80028120:	eaffffe4 	b	800280b8 <trapret>

80028124 <trap_reset>:
80028124:	e3a0e000 	mov	lr, #0
80028128:	e92d5fff 	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, sl, fp, ip, lr}
8002812c:	e14f2000 	mrs	r2, SPSR
80028130:	e92d0004 	stmfd	sp!, {r2}
80028134:	e92d4000 	stmfd	sp!, {lr}
80028138:	e94d6000 	stmdb	sp, {sp, lr}^
8002813c:	e24dd008 	sub	sp, sp, #8
80028140:	e1a0000d 	mov	r0, sp
80028144:	eb00005e 	bl	800282c4 <reset_handler>
80028148:	eafffffe 	b	80028148 <trap_reset+0x24>

8002814c <trap_und>:
8002814c:	e92d5fff 	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, sl, fp, ip, lr}
80028150:	e14f2000 	mrs	r2, SPSR
80028154:	e92d0004 	stmfd	sp!, {r2}
80028158:	e92d4000 	stmfd	sp!, {lr}
8002815c:	e94d6000 	stmdb	sp, {sp, lr}^
80028160:	e24dd008 	sub	sp, sp, #8
80028164:	e1a0000d 	mov	r0, sp
80028168:	eb000063 	bl	800282fc <und_handler>
8002816c:	eafffffe 	b	8002816c <trap_und+0x20>

80028170 <trap_iabort>:
80028170:	e24ee004 	sub	lr, lr, #4
80028174:	e92d5fff 	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, sl, fp, ip, lr}
80028178:	e14f2000 	mrs	r2, SPSR
8002817c:	e92d0004 	stmfd	sp!, {r2}
80028180:	e92d4000 	stmfd	sp!, {lr}
80028184:	e94d6000 	stmdb	sp, {sp, lr}^
80028188:	e24dd008 	sub	sp, sp, #8
8002818c:	e1a0000d 	mov	r0, sp
80028190:	eb00007c 	bl	80028388 <iabort_handler>
80028194:	eafffffe 	b	80028194 <trap_iabort+0x24>

80028198 <trap_dabort>:
80028198:	e24ee008 	sub	lr, lr, #8
8002819c:	e92d5fff 	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, sl, fp, ip, lr}
800281a0:	e14f2000 	mrs	r2, SPSR
800281a4:	e92d0004 	stmfd	sp!, {r2}
800281a8:	e92d4000 	stmfd	sp!, {lr}
800281ac:	e94d6000 	stmdb	sp, {sp, lr}^
800281b0:	e24dd008 	sub	sp, sp, #8
800281b4:	e1a0000d 	mov	r0, sp
800281b8:	eb00005d 	bl	80028334 <dabort_handler>
800281bc:	eafffffe 	b	800281bc <trap_dabort+0x24>

800281c0 <trap_na>:
800281c0:	e92d5fff 	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, sl, fp, ip, lr}
800281c4:	e14f2000 	mrs	r2, SPSR
800281c8:	e92d0004 	stmfd	sp!, {r2}
800281cc:	e92d4000 	stmfd	sp!, {lr}
800281d0:	e94d6000 	stmdb	sp, {sp, lr}^
800281d4:	e24dd008 	sub	sp, sp, #8
800281d8:	e1a0000d 	mov	r0, sp
800281dc:	eb00007c 	bl	800283d4 <na_handler>
800281e0:	eafffffe 	b	800281e0 <trap_na+0x20>

800281e4 <trap_fiq>:
800281e4:	e24ee004 	sub	lr, lr, #4
800281e8:	e92d5fff 	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, sl, fp, ip, lr}
800281ec:	e14f2000 	mrs	r2, SPSR
800281f0:	e92d0004 	stmfd	sp!, {r2}
800281f4:	e92d4000 	stmfd	sp!, {lr}
800281f8:	e94d6000 	stmdb	sp, {sp, lr}^
800281fc:	e24dd008 	sub	sp, sp, #8
80028200:	e1a0000d 	mov	r0, sp
80028204:	eb000080 	bl	8002840c <fiq_handler>
80028208:	eafffffe 	b	80028208 <trap_fiq+0x24>

8002820c <swi_handler>:
8002820c:	e92d4800 	push	{fp, lr}
80028210:	e28db004 	add	fp, sp, #4
80028214:	e24dd008 	sub	sp, sp, #8
80028218:	e50b0008 	str	r0, [fp, #-8]
8002821c:	e59f3018 	ldr	r3, [pc, #24]	@ 8002823c <swi_handler+0x30>
80028220:	e5933000 	ldr	r3, [r3]
80028224:	e51b2008 	ldr	r2, [fp, #-8]
80028228:	e5832018 	str	r2, [r3, #24]
8002822c:	ebfffa71 	bl	80026bf8 <syscall>
80028230:	e1a00000 	nop			@ (mov r0, r0)
80028234:	e24bd004 	sub	sp, fp, #4
80028238:	e8bd8800 	pop	{fp, pc}
8002823c:	800b0e9c 	.word	0x800b0e9c

80028240 <irq_handler>:
80028240:	e92d4800 	push	{fp, lr}
80028244:	e28db004 	add	fp, sp, #4
80028248:	e24dd008 	sub	sp, sp, #8
8002824c:	e50b0008 	str	r0, [fp, #-8]
80028250:	e59f3068 	ldr	r3, [pc, #104]	@ 800282c0 <irq_handler+0x80>
80028254:	e5933000 	ldr	r3, [r3]
80028258:	e3530000 	cmp	r3, #0
8002825c:	0a000003 	beq	80028270 <irq_handler+0x30>
80028260:	e59f3058 	ldr	r3, [pc, #88]	@ 800282c0 <irq_handler+0x80>
80028264:	e5933000 	ldr	r3, [r3]
80028268:	e51b2008 	ldr	r2, [fp, #-8]
8002826c:	e5832018 	str	r2, [r3, #24]
80028270:	e51b0008 	ldr	r0, [fp, #-8]
80028274:	eb0004e8 	bl	8002961c <pic_dispatch>
80028278:	e59f3040 	ldr	r3, [pc, #64]	@ 800282c0 <irq_handler+0x80>
8002827c:	e5933000 	ldr	r3, [r3]
80028280:	e3530000 	cmp	r3, #0
80028284:	0a00000a 	beq	800282b4 <irq_handler+0x74>
80028288:	e59f3030 	ldr	r3, [pc, #48]	@ 800282c0 <irq_handler+0x80>
8002828c:	e5933000 	ldr	r3, [r3]
80028290:	e5933024 	ldr	r3, [r3, #36]	@ 0x24
80028294:	e3530000 	cmp	r3, #0
80028298:	0a000005 	beq	800282b4 <irq_handler+0x74>
8002829c:	e51b3008 	ldr	r3, [fp, #-8]
800282a0:	e593300c 	ldr	r3, [r3, #12]
800282a4:	e203301f 	and	r3, r3, #31
800282a8:	e3530010 	cmp	r3, #16
800282ac:	1a000000 	bne	800282b4 <irq_handler+0x74>
800282b0:	ebfff647 	bl	80025bd4 <exit>
800282b4:	e1a00000 	nop			@ (mov r0, r0)
800282b8:	e24bd004 	sub	sp, fp, #4
800282bc:	e8bd8800 	pop	{fp, pc}
800282c0:	800b0e9c 	.word	0x800b0e9c

800282c4 <reset_handler>:
800282c4:	e92d4800 	push	{fp, lr}
800282c8:	e28db004 	add	fp, sp, #4
800282cc:	e24dd008 	sub	sp, sp, #8
800282d0:	e50b0008 	str	r0, [fp, #-8]
800282d4:	ebffe099 	bl	80020540 <cli>
800282d8:	e51b3008 	ldr	r3, [fp, #-8]
800282dc:	e5933044 	ldr	r3, [r3, #68]	@ 0x44
800282e0:	e1a01003 	mov	r1, r3
800282e4:	e59f000c 	ldr	r0, [pc, #12]	@ 800282f8 <reset_handler+0x34>
800282e8:	ebffe56a 	bl	80021898 <cprintf>
800282ec:	e1a00000 	nop			@ (mov r0, r0)
800282f0:	e24bd004 	sub	sp, fp, #4
800282f4:	e8bd8800 	pop	{fp, pc}
800282f8:	8002a3a0 	.word	0x8002a3a0

800282fc <und_handler>:
800282fc:	e92d4800 	push	{fp, lr}
80028300:	e28db004 	add	fp, sp, #4
80028304:	e24dd008 	sub	sp, sp, #8
80028308:	e50b0008 	str	r0, [fp, #-8]
8002830c:	ebffe08b 	bl	80020540 <cli>
80028310:	e51b3008 	ldr	r3, [fp, #-8]
80028314:	e5933044 	ldr	r3, [r3, #68]	@ 0x44
80028318:	e1a01003 	mov	r1, r3
8002831c:	e59f000c 	ldr	r0, [pc, #12]	@ 80028330 <und_handler+0x34>
80028320:	ebffe55c 	bl	80021898 <cprintf>
80028324:	e1a00000 	nop			@ (mov r0, r0)
80028328:	e24bd004 	sub	sp, fp, #4
8002832c:	e8bd8800 	pop	{fp, pc}
80028330:	8002a3b4 	.word	0x8002a3b4

80028334 <dabort_handler>:
80028334:	e92d4800 	push	{fp, lr}
80028338:	e28db004 	add	fp, sp, #4
8002833c:	e24dd010 	sub	sp, sp, #16
80028340:	e50b0010 	str	r0, [fp, #-16]
80028344:	ebffe07d 	bl	80020540 <cli>
80028348:	ee153f10 	mrc	15, 0, r3, cr5, cr0, {0}
8002834c:	e50b3008 	str	r3, [fp, #-8]
80028350:	ee163f10 	mrc	15, 0, r3, cr6, cr0, {0}
80028354:	e50b300c 	str	r3, [fp, #-12]
80028358:	e51b3010 	ldr	r3, [fp, #-16]
8002835c:	e5931044 	ldr	r1, [r3, #68]	@ 0x44
80028360:	e51b3008 	ldr	r3, [fp, #-8]
80028364:	e51b200c 	ldr	r2, [fp, #-12]
80028368:	e59f0014 	ldr	r0, [pc, #20]	@ 80028384 <dabort_handler+0x50>
8002836c:	ebffe549 	bl	80021898 <cprintf>
80028370:	e51b0010 	ldr	r0, [fp, #-16]
80028374:	eb0000b3 	bl	80028648 <dump_trapframe>
80028378:	e1a00000 	nop			@ (mov r0, r0)
8002837c:	e24bd004 	sub	sp, fp, #4
80028380:	e8bd8800 	pop	{fp, pc}
80028384:	8002a3c4 	.word	0x8002a3c4

80028388 <iabort_handler>:
80028388:	e92d4800 	push	{fp, lr}
8002838c:	e28db004 	add	fp, sp, #4
80028390:	e24dd010 	sub	sp, sp, #16
80028394:	e50b0010 	str	r0, [fp, #-16]
80028398:	ee153f10 	mrc	15, 0, r3, cr5, cr0, {0}
8002839c:	e50b3008 	str	r3, [fp, #-8]
800283a0:	ebffe066 	bl	80020540 <cli>
800283a4:	e51b3010 	ldr	r3, [fp, #-16]
800283a8:	e5933044 	ldr	r3, [r3, #68]	@ 0x44
800283ac:	e51b2008 	ldr	r2, [fp, #-8]
800283b0:	e1a01003 	mov	r1, r3
800283b4:	e59f0014 	ldr	r0, [pc, #20]	@ 800283d0 <iabort_handler+0x48>
800283b8:	ebffe536 	bl	80021898 <cprintf>
800283bc:	e51b0010 	ldr	r0, [fp, #-16]
800283c0:	eb0000a0 	bl	80028648 <dump_trapframe>
800283c4:	e1a00000 	nop			@ (mov r0, r0)
800283c8:	e24bd004 	sub	sp, fp, #4
800283cc:	e8bd8800 	pop	{fp, pc}
800283d0:	8002a404 	.word	0x8002a404

800283d4 <na_handler>:
800283d4:	e92d4800 	push	{fp, lr}
800283d8:	e28db004 	add	fp, sp, #4
800283dc:	e24dd008 	sub	sp, sp, #8
800283e0:	e50b0008 	str	r0, [fp, #-8]
800283e4:	ebffe055 	bl	80020540 <cli>
800283e8:	e51b3008 	ldr	r3, [fp, #-8]
800283ec:	e5933044 	ldr	r3, [r3, #68]	@ 0x44
800283f0:	e1a01003 	mov	r1, r3
800283f4:	e59f000c 	ldr	r0, [pc, #12]	@ 80028408 <na_handler+0x34>
800283f8:	ebffe526 	bl	80021898 <cprintf>
800283fc:	e1a00000 	nop			@ (mov r0, r0)
80028400:	e24bd004 	sub	sp, fp, #4
80028404:	e8bd8800 	pop	{fp, pc}
80028408:	8002a42c 	.word	0x8002a42c

8002840c <fiq_handler>:
8002840c:	e92d4800 	push	{fp, lr}
80028410:	e28db004 	add	fp, sp, #4
80028414:	e24dd008 	sub	sp, sp, #8
80028418:	e50b0008 	str	r0, [fp, #-8]
8002841c:	ebffe047 	bl	80020540 <cli>
80028420:	e51b3008 	ldr	r3, [fp, #-8]
80028424:	e5933044 	ldr	r3, [r3, #68]	@ 0x44
80028428:	e1a01003 	mov	r1, r3
8002842c:	e59f000c 	ldr	r0, [pc, #12]	@ 80028440 <fiq_handler+0x34>
80028430:	ebffe518 	bl	80021898 <cprintf>
80028434:	e1a00000 	nop			@ (mov r0, r0)
80028438:	e24bd004 	sub	sp, fp, #4
8002843c:	e8bd8800 	pop	{fp, pc}
80028440:	8002a43c 	.word	0x8002a43c

80028444 <trap_init>:
80028444:	e92d4800 	push	{fp, lr}
80028448:	e28db004 	add	fp, sp, #4
8002844c:	e24dd020 	sub	sp, sp, #32
80028450:	e59f31c0 	ldr	r3, [pc, #448]	@ 80028618 <trap_init+0x1d4>
80028454:	e24bc020 	sub	ip, fp, #32
80028458:	e893000f 	ldm	r3, {r0, r1, r2, r3}
8002845c:	e88c000f 	stm	ip, {r0, r1, r2, r3}
80028460:	e59f31b4 	ldr	r3, [pc, #436]	@ 8002861c <trap_init+0x1d8>
80028464:	e50b300c 	str	r3, [fp, #-12]
80028468:	e59f31b0 	ldr	r3, [pc, #432]	@ 80028620 <trap_init+0x1dc>
8002846c:	e5933000 	ldr	r3, [r3]
80028470:	e3832018 	orr	r2, r3, #24
80028474:	e51b300c 	ldr	r3, [fp, #-12]
80028478:	e5832000 	str	r2, [r3]
8002847c:	e59f319c 	ldr	r3, [pc, #412]	@ 80028620 <trap_init+0x1dc>
80028480:	e5932000 	ldr	r2, [r3]
80028484:	e51b300c 	ldr	r3, [fp, #-12]
80028488:	e2833004 	add	r3, r3, #4
8002848c:	e3822018 	orr	r2, r2, #24
80028490:	e5832000 	str	r2, [r3]
80028494:	e59f3184 	ldr	r3, [pc, #388]	@ 80028620 <trap_init+0x1dc>
80028498:	e5932000 	ldr	r2, [r3]
8002849c:	e51b300c 	ldr	r3, [fp, #-12]
800284a0:	e2833008 	add	r3, r3, #8
800284a4:	e3822018 	orr	r2, r2, #24
800284a8:	e5832000 	str	r2, [r3]
800284ac:	e59f316c 	ldr	r3, [pc, #364]	@ 80028620 <trap_init+0x1dc>
800284b0:	e5932000 	ldr	r2, [r3]
800284b4:	e51b300c 	ldr	r3, [fp, #-12]
800284b8:	e283300c 	add	r3, r3, #12
800284bc:	e3822018 	orr	r2, r2, #24
800284c0:	e5832000 	str	r2, [r3]
800284c4:	e59f3154 	ldr	r3, [pc, #340]	@ 80028620 <trap_init+0x1dc>
800284c8:	e5932000 	ldr	r2, [r3]
800284cc:	e51b300c 	ldr	r3, [fp, #-12]
800284d0:	e2833010 	add	r3, r3, #16
800284d4:	e3822018 	orr	r2, r2, #24
800284d8:	e5832000 	str	r2, [r3]
800284dc:	e59f313c 	ldr	r3, [pc, #316]	@ 80028620 <trap_init+0x1dc>
800284e0:	e5932000 	ldr	r2, [r3]
800284e4:	e51b300c 	ldr	r3, [fp, #-12]
800284e8:	e2833014 	add	r3, r3, #20
800284ec:	e3822018 	orr	r2, r2, #24
800284f0:	e5832000 	str	r2, [r3]
800284f4:	e59f3124 	ldr	r3, [pc, #292]	@ 80028620 <trap_init+0x1dc>
800284f8:	e5932000 	ldr	r2, [r3]
800284fc:	e51b300c 	ldr	r3, [fp, #-12]
80028500:	e2833018 	add	r3, r3, #24
80028504:	e3822018 	orr	r2, r2, #24
80028508:	e5832000 	str	r2, [r3]
8002850c:	e59f310c 	ldr	r3, [pc, #268]	@ 80028620 <trap_init+0x1dc>
80028510:	e5932000 	ldr	r2, [r3]
80028514:	e51b300c 	ldr	r3, [fp, #-12]
80028518:	e283301c 	add	r3, r3, #28
8002851c:	e3822018 	orr	r2, r2, #24
80028520:	e5832000 	str	r2, [r3]
80028524:	e51b300c 	ldr	r3, [fp, #-12]
80028528:	e2833020 	add	r3, r3, #32
8002852c:	e59f20f0 	ldr	r2, [pc, #240]	@ 80028624 <trap_init+0x1e0>
80028530:	e5832000 	str	r2, [r3]
80028534:	e51b300c 	ldr	r3, [fp, #-12]
80028538:	e2833024 	add	r3, r3, #36	@ 0x24
8002853c:	e59f20e4 	ldr	r2, [pc, #228]	@ 80028628 <trap_init+0x1e4>
80028540:	e5832000 	str	r2, [r3]
80028544:	e51b300c 	ldr	r3, [fp, #-12]
80028548:	e2833028 	add	r3, r3, #40	@ 0x28
8002854c:	e59f20d8 	ldr	r2, [pc, #216]	@ 8002862c <trap_init+0x1e8>
80028550:	e5832000 	str	r2, [r3]
80028554:	e51b300c 	ldr	r3, [fp, #-12]
80028558:	e283302c 	add	r3, r3, #44	@ 0x2c
8002855c:	e59f20cc 	ldr	r2, [pc, #204]	@ 80028630 <trap_init+0x1ec>
80028560:	e5832000 	str	r2, [r3]
80028564:	e51b300c 	ldr	r3, [fp, #-12]
80028568:	e2833030 	add	r3, r3, #48	@ 0x30
8002856c:	e59f20c0 	ldr	r2, [pc, #192]	@ 80028634 <trap_init+0x1f0>
80028570:	e5832000 	str	r2, [r3]
80028574:	e51b300c 	ldr	r3, [fp, #-12]
80028578:	e2833034 	add	r3, r3, #52	@ 0x34
8002857c:	e59f20b4 	ldr	r2, [pc, #180]	@ 80028638 <trap_init+0x1f4>
80028580:	e5832000 	str	r2, [r3]
80028584:	e51b300c 	ldr	r3, [fp, #-12]
80028588:	e2833038 	add	r3, r3, #56	@ 0x38
8002858c:	e59f20a8 	ldr	r2, [pc, #168]	@ 8002863c <trap_init+0x1f8>
80028590:	e5832000 	str	r2, [r3]
80028594:	e51b300c 	ldr	r3, [fp, #-12]
80028598:	e283303c 	add	r3, r3, #60	@ 0x3c
8002859c:	e59f209c 	ldr	r2, [pc, #156]	@ 80028640 <trap_init+0x1fc>
800285a0:	e5832000 	str	r2, [r3]
800285a4:	e3a03000 	mov	r3, #0
800285a8:	e50b3008 	str	r3, [fp, #-8]
800285ac:	ea000012 	b	800285fc <trap_init+0x1b8>
800285b0:	ebffe41e 	bl	80021630 <alloc_page>
800285b4:	e50b0010 	str	r0, [fp, #-16]
800285b8:	e51b3010 	ldr	r3, [fp, #-16]
800285bc:	e3530000 	cmp	r3, #0
800285c0:	1a000001 	bne	800285cc <trap_init+0x188>
800285c4:	e59f0078 	ldr	r0, [pc, #120]	@ 80028644 <trap_init+0x200>
800285c8:	ebffe53d 	bl	80021ac4 <panic>
800285cc:	e51b3008 	ldr	r3, [fp, #-8]
800285d0:	e1a03103 	lsl	r3, r3, #2
800285d4:	e2433004 	sub	r3, r3, #4
800285d8:	e083300b 	add	r3, r3, fp
800285dc:	e513301c 	ldr	r3, [r3, #-28]	@ 0xffffffe4
800285e0:	e51b2010 	ldr	r2, [fp, #-16]
800285e4:	e1a01002 	mov	r1, r2
800285e8:	e1a00003 	mov	r0, r3
800285ec:	ebffe0ac 	bl	800208a4 <set_stk>
800285f0:	e51b3008 	ldr	r3, [fp, #-8]
800285f4:	e2833001 	add	r3, r3, #1
800285f8:	e50b3008 	str	r3, [fp, #-8]
800285fc:	e51b3008 	ldr	r3, [fp, #-8]
80028600:	e3530003 	cmp	r3, #3
80028604:	9affffe9 	bls	800285b0 <trap_init+0x16c>
80028608:	e1a00000 	nop			@ (mov r0, r0)
8002860c:	e1a00000 	nop			@ (mov r0, r0)
80028610:	e24bd004 	sub	sp, fp, #4
80028614:	e8bd8800 	pop	{fp, pc}
80028618:	8002a474 	.word	0x8002a474
8002861c:	ffff0000 	.word	0xffff0000
80028620:	8002a584 	.word	0x8002a584
80028624:	80028124 	.word	0x80028124
80028628:	8002814c 	.word	0x8002814c
8002862c:	80028098 	.word	0x80028098
80028630:	80028170 	.word	0x80028170
80028634:	80028198 	.word	0x80028198
80028638:	800281c0 	.word	0x800281c0
8002863c:	800280d0 	.word	0x800280d0
80028640:	800281e4 	.word	0x800281e4
80028644:	8002a44c 	.word	0x8002a44c

80028648 <dump_trapframe>:
80028648:	e92d4800 	push	{fp, lr}
8002864c:	e28db004 	add	fp, sp, #4
80028650:	e24dd008 	sub	sp, sp, #8
80028654:	e50b0008 	str	r0, [fp, #-8]
80028658:	e51b3008 	ldr	r3, [fp, #-8]
8002865c:	e5933008 	ldr	r3, [r3, #8]
80028660:	e1a01003 	mov	r1, r3
80028664:	e59f0138 	ldr	r0, [pc, #312]	@ 800287a4 <dump_trapframe+0x15c>
80028668:	ebffe48a 	bl	80021898 <cprintf>
8002866c:	e51b3008 	ldr	r3, [fp, #-8]
80028670:	e593300c 	ldr	r3, [r3, #12]
80028674:	e1a01003 	mov	r1, r3
80028678:	e59f0128 	ldr	r0, [pc, #296]	@ 800287a8 <dump_trapframe+0x160>
8002867c:	ebffe485 	bl	80021898 <cprintf>
80028680:	e51b3008 	ldr	r3, [fp, #-8]
80028684:	e5933010 	ldr	r3, [r3, #16]
80028688:	e1a01003 	mov	r1, r3
8002868c:	e59f0118 	ldr	r0, [pc, #280]	@ 800287ac <dump_trapframe+0x164>
80028690:	ebffe480 	bl	80021898 <cprintf>
80028694:	e51b3008 	ldr	r3, [fp, #-8]
80028698:	e5933014 	ldr	r3, [r3, #20]
8002869c:	e1a01003 	mov	r1, r3
800286a0:	e59f0108 	ldr	r0, [pc, #264]	@ 800287b0 <dump_trapframe+0x168>
800286a4:	ebffe47b 	bl	80021898 <cprintf>
800286a8:	e51b3008 	ldr	r3, [fp, #-8]
800286ac:	e5933018 	ldr	r3, [r3, #24]
800286b0:	e1a01003 	mov	r1, r3
800286b4:	e59f00f8 	ldr	r0, [pc, #248]	@ 800287b4 <dump_trapframe+0x16c>
800286b8:	ebffe476 	bl	80021898 <cprintf>
800286bc:	e51b3008 	ldr	r3, [fp, #-8]
800286c0:	e593301c 	ldr	r3, [r3, #28]
800286c4:	e1a01003 	mov	r1, r3
800286c8:	e59f00e8 	ldr	r0, [pc, #232]	@ 800287b8 <dump_trapframe+0x170>
800286cc:	ebffe471 	bl	80021898 <cprintf>
800286d0:	e51b3008 	ldr	r3, [fp, #-8]
800286d4:	e5933020 	ldr	r3, [r3, #32]
800286d8:	e1a01003 	mov	r1, r3
800286dc:	e59f00d8 	ldr	r0, [pc, #216]	@ 800287bc <dump_trapframe+0x174>
800286e0:	ebffe46c 	bl	80021898 <cprintf>
800286e4:	e51b3008 	ldr	r3, [fp, #-8]
800286e8:	e5933024 	ldr	r3, [r3, #36]	@ 0x24
800286ec:	e1a01003 	mov	r1, r3
800286f0:	e59f00c8 	ldr	r0, [pc, #200]	@ 800287c0 <dump_trapframe+0x178>
800286f4:	ebffe467 	bl	80021898 <cprintf>
800286f8:	e51b3008 	ldr	r3, [fp, #-8]
800286fc:	e5933028 	ldr	r3, [r3, #40]	@ 0x28
80028700:	e1a01003 	mov	r1, r3
80028704:	e59f00b8 	ldr	r0, [pc, #184]	@ 800287c4 <dump_trapframe+0x17c>
80028708:	ebffe462 	bl	80021898 <cprintf>
8002870c:	e51b3008 	ldr	r3, [fp, #-8]
80028710:	e593302c 	ldr	r3, [r3, #44]	@ 0x2c
80028714:	e1a01003 	mov	r1, r3
80028718:	e59f00a8 	ldr	r0, [pc, #168]	@ 800287c8 <dump_trapframe+0x180>
8002871c:	ebffe45d 	bl	80021898 <cprintf>
80028720:	e51b3008 	ldr	r3, [fp, #-8]
80028724:	e5933030 	ldr	r3, [r3, #48]	@ 0x30
80028728:	e1a01003 	mov	r1, r3
8002872c:	e59f0098 	ldr	r0, [pc, #152]	@ 800287cc <dump_trapframe+0x184>
80028730:	ebffe458 	bl	80021898 <cprintf>
80028734:	e51b3008 	ldr	r3, [fp, #-8]
80028738:	e5933034 	ldr	r3, [r3, #52]	@ 0x34
8002873c:	e1a01003 	mov	r1, r3
80028740:	e59f0088 	ldr	r0, [pc, #136]	@ 800287d0 <dump_trapframe+0x188>
80028744:	ebffe453 	bl	80021898 <cprintf>
80028748:	e51b3008 	ldr	r3, [fp, #-8]
8002874c:	e5933038 	ldr	r3, [r3, #56]	@ 0x38
80028750:	e1a01003 	mov	r1, r3
80028754:	e59f0078 	ldr	r0, [pc, #120]	@ 800287d4 <dump_trapframe+0x18c>
80028758:	ebffe44e 	bl	80021898 <cprintf>
8002875c:	e51b3008 	ldr	r3, [fp, #-8]
80028760:	e593303c 	ldr	r3, [r3, #60]	@ 0x3c
80028764:	e1a01003 	mov	r1, r3
80028768:	e59f0068 	ldr	r0, [pc, #104]	@ 800287d8 <dump_trapframe+0x190>
8002876c:	ebffe449 	bl	80021898 <cprintf>
80028770:	e51b3008 	ldr	r3, [fp, #-8]
80028774:	e5933040 	ldr	r3, [r3, #64]	@ 0x40
80028778:	e1a01003 	mov	r1, r3
8002877c:	e59f0058 	ldr	r0, [pc, #88]	@ 800287dc <dump_trapframe+0x194>
80028780:	ebffe444 	bl	80021898 <cprintf>
80028784:	e51b3008 	ldr	r3, [fp, #-8]
80028788:	e5933044 	ldr	r3, [r3, #68]	@ 0x44
8002878c:	e1a01003 	mov	r1, r3
80028790:	e59f0048 	ldr	r0, [pc, #72]	@ 800287e0 <dump_trapframe+0x198>
80028794:	ebffe43f 	bl	80021898 <cprintf>
80028798:	e1a00000 	nop			@ (mov r0, r0)
8002879c:	e24bd004 	sub	sp, fp, #4
800287a0:	e8bd8800 	pop	{fp, pc}
800287a4:	8002a484 	.word	0x8002a484
800287a8:	8002a494 	.word	0x8002a494
800287ac:	8002a4a4 	.word	0x8002a4a4
800287b0:	8002a4b4 	.word	0x8002a4b4
800287b4:	8002a4c4 	.word	0x8002a4c4
800287b8:	8002a4d4 	.word	0x8002a4d4
800287bc:	8002a4e4 	.word	0x8002a4e4
800287c0:	8002a4f4 	.word	0x8002a4f4
800287c4:	8002a504 	.word	0x8002a504
800287c8:	8002a514 	.word	0x8002a514
800287cc:	8002a524 	.word	0x8002a524
800287d0:	8002a534 	.word	0x8002a534
800287d4:	8002a544 	.word	0x8002a544
800287d8:	8002a554 	.word	0x8002a554
800287dc:	8002a564 	.word	0x8002a564
800287e0:	8002a574 	.word	0x8002a574

800287e4 <v2p>:
800287e4:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
800287e8:	e28db000 	add	fp, sp, #0
800287ec:	e24dd00c 	sub	sp, sp, #12
800287f0:	e50b0008 	str	r0, [fp, #-8]
800287f4:	e51b3008 	ldr	r3, [fp, #-8]
800287f8:	e2833102 	add	r3, r3, #-2147483648	@ 0x80000000
800287fc:	e1a00003 	mov	r0, r3
80028800:	e28bd000 	add	sp, fp, #0
80028804:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
80028808:	e12fff1e 	bx	lr

8002880c <p2v>:
8002880c:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
80028810:	e28db000 	add	fp, sp, #0
80028814:	e24dd00c 	sub	sp, sp, #12
80028818:	e50b0008 	str	r0, [fp, #-8]
8002881c:	e51b3008 	ldr	r3, [fp, #-8]
80028820:	e2833102 	add	r3, r3, #-2147483648	@ 0x80000000
80028824:	e1a00003 	mov	r0, r3
80028828:	e28bd000 	add	sp, fp, #0
8002882c:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
80028830:	e12fff1e 	bx	lr

80028834 <init_vmm>:
80028834:	e92d4800 	push	{fp, lr}
80028838:	e28db004 	add	fp, sp, #4
8002883c:	e59f1018 	ldr	r1, [pc, #24]	@ 8002885c <init_vmm+0x28>
80028840:	e59f0018 	ldr	r0, [pc, #24]	@ 80028860 <init_vmm+0x2c>
80028844:	ebfff80e 	bl	80026884 <initlock>
80028848:	e59f3010 	ldr	r3, [pc, #16]	@ 80028860 <init_vmm+0x2c>
8002884c:	e3a02000 	mov	r2, #0
80028850:	e5832034 	str	r2, [r3, #52]	@ 0x34
80028854:	e1a00000 	nop			@ (mov r0, r0)
80028858:	e8bd8800 	pop	{fp, pc}
8002885c:	8002a588 	.word	0x8002a588
80028860:	800b0ea8 	.word	0x800b0ea8

80028864 <_kpt_free>:
80028864:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
80028868:	e28db000 	add	fp, sp, #0
8002886c:	e24dd014 	sub	sp, sp, #20
80028870:	e50b0010 	str	r0, [fp, #-16]
80028874:	e51b3010 	ldr	r3, [fp, #-16]
80028878:	e50b3008 	str	r3, [fp, #-8]
8002887c:	e59f3024 	ldr	r3, [pc, #36]	@ 800288a8 <_kpt_free+0x44>
80028880:	e5932034 	ldr	r2, [r3, #52]	@ 0x34
80028884:	e51b3008 	ldr	r3, [fp, #-8]
80028888:	e5832000 	str	r2, [r3]
8002888c:	e59f2014 	ldr	r2, [pc, #20]	@ 800288a8 <_kpt_free+0x44>
80028890:	e51b3008 	ldr	r3, [fp, #-8]
80028894:	e5823034 	str	r3, [r2, #52]	@ 0x34
80028898:	e1a00000 	nop			@ (mov r0, r0)
8002889c:	e28bd000 	add	sp, fp, #0
800288a0:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
800288a4:	e12fff1e 	bx	lr
800288a8:	800b0ea8 	.word	0x800b0ea8

800288ac <kpt_free>:
800288ac:	e92d4800 	push	{fp, lr}
800288b0:	e28db004 	add	fp, sp, #4
800288b4:	e24dd008 	sub	sp, sp, #8
800288b8:	e50b0008 	str	r0, [fp, #-8]
800288bc:	e51b3008 	ldr	r3, [fp, #-8]
800288c0:	e59f2034 	ldr	r2, [pc, #52]	@ 800288fc <kpt_free+0x50>
800288c4:	e1530002 	cmp	r3, r2
800288c8:	9a000003 	bls	800288dc <kpt_free+0x30>
800288cc:	e3a0100a 	mov	r1, #10
800288d0:	e51b0008 	ldr	r0, [fp, #-8]
800288d4:	ebffe329 	bl	80021580 <kfree>
800288d8:	ea000005 	b	800288f4 <kpt_free+0x48>
800288dc:	e59f001c 	ldr	r0, [pc, #28]	@ 80028900 <kpt_free+0x54>
800288e0:	ebfff7f9 	bl	800268cc <acquire>
800288e4:	e51b0008 	ldr	r0, [fp, #-8]
800288e8:	ebffffdd 	bl	80028864 <_kpt_free>
800288ec:	e59f000c 	ldr	r0, [pc, #12]	@ 80028900 <kpt_free+0x54>
800288f0:	ebfff800 	bl	800268f8 <release>
800288f4:	e24bd004 	sub	sp, fp, #4
800288f8:	e8bd8800 	pop	{fp, pc}
800288fc:	800fffff 	.word	0x800fffff
80028900:	800b0ea8 	.word	0x800b0ea8

80028904 <kpt_freerange>:
80028904:	e92d4800 	push	{fp, lr}
80028908:	e28db004 	add	fp, sp, #4
8002890c:	e24dd008 	sub	sp, sp, #8
80028910:	e50b0008 	str	r0, [fp, #-8]
80028914:	e50b100c 	str	r1, [fp, #-12]
80028918:	ea000005 	b	80028934 <kpt_freerange+0x30>
8002891c:	e51b3008 	ldr	r3, [fp, #-8]
80028920:	e1a00003 	mov	r0, r3
80028924:	ebffffce 	bl	80028864 <_kpt_free>
80028928:	e51b3008 	ldr	r3, [fp, #-8]
8002892c:	e2833b01 	add	r3, r3, #1024	@ 0x400
80028930:	e50b3008 	str	r3, [fp, #-8]
80028934:	e51b2008 	ldr	r2, [fp, #-8]
80028938:	e51b300c 	ldr	r3, [fp, #-12]
8002893c:	e1520003 	cmp	r2, r3
80028940:	3afffff5 	bcc	8002891c <kpt_freerange+0x18>
80028944:	e1a00000 	nop			@ (mov r0, r0)
80028948:	e1a00000 	nop			@ (mov r0, r0)
8002894c:	e24bd004 	sub	sp, fp, #4
80028950:	e8bd8800 	pop	{fp, pc}

80028954 <kpt_alloc>:
80028954:	e92d4800 	push	{fp, lr}
80028958:	e28db004 	add	fp, sp, #4
8002895c:	e24dd008 	sub	sp, sp, #8
80028960:	e59f007c 	ldr	r0, [pc, #124]	@ 800289e4 <kpt_alloc+0x90>
80028964:	ebfff7d8 	bl	800268cc <acquire>
80028968:	e59f3074 	ldr	r3, [pc, #116]	@ 800289e4 <kpt_alloc+0x90>
8002896c:	e5933034 	ldr	r3, [r3, #52]	@ 0x34
80028970:	e50b3008 	str	r3, [fp, #-8]
80028974:	e51b3008 	ldr	r3, [fp, #-8]
80028978:	e3530000 	cmp	r3, #0
8002897c:	0a000003 	beq	80028990 <kpt_alloc+0x3c>
80028980:	e51b3008 	ldr	r3, [fp, #-8]
80028984:	e5933000 	ldr	r3, [r3]
80028988:	e59f2054 	ldr	r2, [pc, #84]	@ 800289e4 <kpt_alloc+0x90>
8002898c:	e5823034 	str	r3, [r2, #52]	@ 0x34
80028990:	e59f004c 	ldr	r0, [pc, #76]	@ 800289e4 <kpt_alloc+0x90>
80028994:	ebfff7d7 	bl	800268f8 <release>
80028998:	e51b3008 	ldr	r3, [fp, #-8]
8002899c:	e3530000 	cmp	r3, #0
800289a0:	1a000007 	bne	800289c4 <kpt_alloc+0x70>
800289a4:	e3a0000a 	mov	r0, #10
800289a8:	ebffe29d 	bl	80021424 <kmalloc>
800289ac:	e50b0008 	str	r0, [fp, #-8]
800289b0:	e51b3008 	ldr	r3, [fp, #-8]
800289b4:	e3530000 	cmp	r3, #0
800289b8:	1a000001 	bne	800289c4 <kpt_alloc+0x70>
800289bc:	e59f0024 	ldr	r0, [pc, #36]	@ 800289e8 <kpt_alloc+0x94>
800289c0:	ebffe43f 	bl	80021ac4 <panic>
800289c4:	e3a02b01 	mov	r2, #1024	@ 0x400
800289c8:	e3a01000 	mov	r1, #0
800289cc:	e51b0008 	ldr	r0, [fp, #-8]
800289d0:	ebffdd8a 	bl	80020000 <memset>
800289d4:	e51b3008 	ldr	r3, [fp, #-8]
800289d8:	e1a00003 	mov	r0, r3
800289dc:	e24bd004 	sub	sp, fp, #4
800289e0:	e8bd8800 	pop	{fp, pc}
800289e4:	800b0ea8 	.word	0x800b0ea8
800289e8:	8002a58c 	.word	0x8002a58c

800289ec <walkpgdir>:
800289ec:	e92d4800 	push	{fp, lr}
800289f0:	e28db004 	add	fp, sp, #4
800289f4:	e24dd018 	sub	sp, sp, #24
800289f8:	e50b0010 	str	r0, [fp, #-16]
800289fc:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
80028a00:	e50b2018 	str	r2, [fp, #-24]	@ 0xffffffe8
80028a04:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
80028a08:	e1a03a23 	lsr	r3, r3, #20
80028a0c:	e1a03103 	lsl	r3, r3, #2
80028a10:	e51b2010 	ldr	r2, [fp, #-16]
80028a14:	e0823003 	add	r3, r2, r3
80028a18:	e50b300c 	str	r3, [fp, #-12]
80028a1c:	e51b300c 	ldr	r3, [fp, #-12]
80028a20:	e5933000 	ldr	r3, [r3]
80028a24:	e2033003 	and	r3, r3, #3
80028a28:	e3530000 	cmp	r3, #0
80028a2c:	0a000007 	beq	80028a50 <walkpgdir+0x64>
80028a30:	e51b300c 	ldr	r3, [fp, #-12]
80028a34:	e5933000 	ldr	r3, [r3]
80028a38:	e3c33fff 	bic	r3, r3, #1020	@ 0x3fc
80028a3c:	e3c33003 	bic	r3, r3, #3
80028a40:	e1a00003 	mov	r0, r3
80028a44:	ebffff70 	bl	8002880c <p2v>
80028a48:	e50b0008 	str	r0, [fp, #-8]
80028a4c:	ea000013 	b	80028aa0 <walkpgdir+0xb4>
80028a50:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80028a54:	e3530000 	cmp	r3, #0
80028a58:	0a000004 	beq	80028a70 <walkpgdir+0x84>
80028a5c:	ebffffbc 	bl	80028954 <kpt_alloc>
80028a60:	e50b0008 	str	r0, [fp, #-8]
80028a64:	e51b3008 	ldr	r3, [fp, #-8]
80028a68:	e3530000 	cmp	r3, #0
80028a6c:	1a000001 	bne	80028a78 <walkpgdir+0x8c>
80028a70:	e3a03000 	mov	r3, #0
80028a74:	ea00000f 	b	80028ab8 <walkpgdir+0xcc>
80028a78:	e3a02b01 	mov	r2, #1024	@ 0x400
80028a7c:	e3a01000 	mov	r1, #0
80028a80:	e51b0008 	ldr	r0, [fp, #-8]
80028a84:	ebffdd5d 	bl	80020000 <memset>
80028a88:	e51b0008 	ldr	r0, [fp, #-8]
80028a8c:	ebffff54 	bl	800287e4 <v2p>
80028a90:	e1a03000 	mov	r3, r0
80028a94:	e3832001 	orr	r2, r3, #1
80028a98:	e51b300c 	ldr	r3, [fp, #-12]
80028a9c:	e5832000 	str	r2, [r3]
80028aa0:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
80028aa4:	e1a03623 	lsr	r3, r3, #12
80028aa8:	e6ef3073 	uxtb	r3, r3
80028aac:	e1a03103 	lsl	r3, r3, #2
80028ab0:	e51b2008 	ldr	r2, [fp, #-8]
80028ab4:	e0823003 	add	r3, r2, r3
80028ab8:	e1a00003 	mov	r0, r3
80028abc:	e24bd004 	sub	sp, fp, #4
80028ac0:	e8bd8800 	pop	{fp, pc}

80028ac4 <mappages>:
80028ac4:	e92d4800 	push	{fp, lr}
80028ac8:	e28db004 	add	fp, sp, #4
80028acc:	e24dd020 	sub	sp, sp, #32
80028ad0:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
80028ad4:	e50b101c 	str	r1, [fp, #-28]	@ 0xffffffe4
80028ad8:	e50b2020 	str	r2, [fp, #-32]	@ 0xffffffe0
80028adc:	e50b3024 	str	r3, [fp, #-36]	@ 0xffffffdc
80028ae0:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
80028ae4:	e3c33eff 	bic	r3, r3, #4080	@ 0xff0
80028ae8:	e3c3300f 	bic	r3, r3, #15
80028aec:	e50b3008 	str	r3, [fp, #-8]
80028af0:	e51b201c 	ldr	r2, [fp, #-28]	@ 0xffffffe4
80028af4:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
80028af8:	e0823003 	add	r3, r2, r3
80028afc:	e2433001 	sub	r3, r3, #1
80028b00:	e3c33eff 	bic	r3, r3, #4080	@ 0xff0
80028b04:	e3c3300f 	bic	r3, r3, #15
80028b08:	e50b300c 	str	r3, [fp, #-12]
80028b0c:	e3a02001 	mov	r2, #1
80028b10:	e51b1008 	ldr	r1, [fp, #-8]
80028b14:	e51b0018 	ldr	r0, [fp, #-24]	@ 0xffffffe8
80028b18:	ebffffb3 	bl	800289ec <walkpgdir>
80028b1c:	e50b0010 	str	r0, [fp, #-16]
80028b20:	e51b3010 	ldr	r3, [fp, #-16]
80028b24:	e3530000 	cmp	r3, #0
80028b28:	1a000001 	bne	80028b34 <mappages+0x70>
80028b2c:	e3e03000 	mvn	r3, #0
80028b30:	ea00001b 	b	80028ba4 <mappages+0xe0>
80028b34:	e51b3010 	ldr	r3, [fp, #-16]
80028b38:	e5933000 	ldr	r3, [r3]
80028b3c:	e2033003 	and	r3, r3, #3
80028b40:	e3530000 	cmp	r3, #0
80028b44:	0a000001 	beq	80028b50 <mappages+0x8c>
80028b48:	e59f0060 	ldr	r0, [pc, #96]	@ 80028bb0 <mappages+0xec>
80028b4c:	ebffe3dc 	bl	80021ac4 <panic>
80028b50:	e59b3004 	ldr	r3, [fp, #4]
80028b54:	e1a03203 	lsl	r3, r3, #4
80028b58:	e2032030 	and	r2, r3, #48	@ 0x30
80028b5c:	e51b3024 	ldr	r3, [fp, #-36]	@ 0xffffffdc
80028b60:	e1823003 	orr	r3, r2, r3
80028b64:	e383200e 	orr	r2, r3, #14
80028b68:	e51b3010 	ldr	r3, [fp, #-16]
80028b6c:	e5832000 	str	r2, [r3]
80028b70:	e51b2008 	ldr	r2, [fp, #-8]
80028b74:	e51b300c 	ldr	r3, [fp, #-12]
80028b78:	e1520003 	cmp	r2, r3
80028b7c:	0a000006 	beq	80028b9c <mappages+0xd8>
80028b80:	e51b3008 	ldr	r3, [fp, #-8]
80028b84:	e2833a01 	add	r3, r3, #4096	@ 0x1000
80028b88:	e50b3008 	str	r3, [fp, #-8]
80028b8c:	e51b3024 	ldr	r3, [fp, #-36]	@ 0xffffffdc
80028b90:	e2833a01 	add	r3, r3, #4096	@ 0x1000
80028b94:	e50b3024 	str	r3, [fp, #-36]	@ 0xffffffdc
80028b98:	eaffffdb 	b	80028b0c <mappages+0x48>
80028b9c:	e1a00000 	nop			@ (mov r0, r0)
80028ba0:	e3a03000 	mov	r3, #0
80028ba4:	e1a00003 	mov	r0, r3
80028ba8:	e24bd004 	sub	sp, fp, #4
80028bac:	e8bd8800 	pop	{fp, pc}
80028bb0:	8002a59c 	.word	0x8002a59c

80028bb4 <flush_tlb>:
80028bb4:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
80028bb8:	e28db000 	add	fp, sp, #0
80028bbc:	e24dd00c 	sub	sp, sp, #12
80028bc0:	e3a03000 	mov	r3, #0
80028bc4:	e50b3008 	str	r3, [fp, #-8]
80028bc8:	e51b3008 	ldr	r3, [fp, #-8]
80028bcc:	ee083f17 	mcr	15, 0, r3, cr8, cr7, {0}
80028bd0:	e51b3008 	ldr	r3, [fp, #-8]
80028bd4:	ee073f1a 	mcr	15, 0, r3, cr7, cr10, {0}
80028bd8:	e51b3008 	ldr	r3, [fp, #-8]
80028bdc:	ee073f1b 	mcr	15, 0, r3, cr7, cr11, {0}
80028be0:	e1a00000 	nop			@ (mov r0, r0)
80028be4:	e28bd000 	add	sp, fp, #0
80028be8:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
80028bec:	e12fff1e 	bx	lr

80028bf0 <switchuvm>:
80028bf0:	e92d4800 	push	{fp, lr}
80028bf4:	e28db004 	add	fp, sp, #4
80028bf8:	e24dd010 	sub	sp, sp, #16
80028bfc:	e50b0010 	str	r0, [fp, #-16]
80028c00:	ebffde89 	bl	8002062c <pushcli>
80028c04:	e51b3010 	ldr	r3, [fp, #-16]
80028c08:	e5933004 	ldr	r3, [r3, #4]
80028c0c:	e3530000 	cmp	r3, #0
80028c10:	1a000001 	bne	80028c1c <switchuvm+0x2c>
80028c14:	e59f002c 	ldr	r0, [pc, #44]	@ 80028c48 <switchuvm+0x58>
80028c18:	ebffe3a9 	bl	80021ac4 <panic>
80028c1c:	e51b3010 	ldr	r3, [fp, #-16]
80028c20:	e5933004 	ldr	r3, [r3, #4]
80028c24:	e2833102 	add	r3, r3, #-2147483648	@ 0x80000000
80028c28:	e50b3008 	str	r3, [fp, #-8]
80028c2c:	e51b3008 	ldr	r3, [fp, #-8]
80028c30:	ee023f10 	mcr	15, 0, r3, cr2, cr0, {0}
80028c34:	ebffffde 	bl	80028bb4 <flush_tlb>
80028c38:	ebffde90 	bl	80020680 <popcli>
80028c3c:	e1a00000 	nop			@ (mov r0, r0)
80028c40:	e24bd004 	sub	sp, fp, #4
80028c44:	e8bd8800 	pop	{fp, pc}
80028c48:	8002a5a4 	.word	0x8002a5a4

80028c4c <inituvm>:
80028c4c:	e92d4800 	push	{fp, lr}
80028c50:	e28db004 	add	fp, sp, #4
80028c54:	e24dd020 	sub	sp, sp, #32
80028c58:	e50b0010 	str	r0, [fp, #-16]
80028c5c:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
80028c60:	e50b2018 	str	r2, [fp, #-24]	@ 0xffffffe8
80028c64:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80028c68:	e3530a01 	cmp	r3, #4096	@ 0x1000
80028c6c:	3a000001 	bcc	80028c78 <inituvm+0x2c>
80028c70:	e59f0058 	ldr	r0, [pc, #88]	@ 80028cd0 <inituvm+0x84>
80028c74:	ebffe392 	bl	80021ac4 <panic>
80028c78:	ebffe26c 	bl	80021630 <alloc_page>
80028c7c:	e50b0008 	str	r0, [fp, #-8]
80028c80:	e3a02a01 	mov	r2, #4096	@ 0x1000
80028c84:	e3a01000 	mov	r1, #0
80028c88:	e51b0008 	ldr	r0, [fp, #-8]
80028c8c:	ebffdcdb 	bl	80020000 <memset>
80028c90:	e51b0008 	ldr	r0, [fp, #-8]
80028c94:	ebfffed2 	bl	800287e4 <v2p>
80028c98:	e1a03000 	mov	r3, r0
80028c9c:	e3a02003 	mov	r2, #3
80028ca0:	e58d2000 	str	r2, [sp]
80028ca4:	e3a02a01 	mov	r2, #4096	@ 0x1000
80028ca8:	e3a01000 	mov	r1, #0
80028cac:	e51b0010 	ldr	r0, [fp, #-16]
80028cb0:	ebffff83 	bl	80028ac4 <mappages>
80028cb4:	e51b2018 	ldr	r2, [fp, #-24]	@ 0xffffffe8
80028cb8:	e51b1014 	ldr	r1, [fp, #-20]	@ 0xffffffec
80028cbc:	e51b0008 	ldr	r0, [fp, #-8]
80028cc0:	ebffdd40 	bl	800201c8 <memmove>
80028cc4:	e1a00000 	nop			@ (mov r0, r0)
80028cc8:	e24bd004 	sub	sp, fp, #4
80028ccc:	e8bd8800 	pop	{fp, pc}
80028cd0:	8002a5b8 	.word	0x8002a5b8

80028cd4 <loaduvm>:
80028cd4:	e92d4800 	push	{fp, lr}
80028cd8:	e28db004 	add	fp, sp, #4
80028cdc:	e24dd020 	sub	sp, sp, #32
80028ce0:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
80028ce4:	e50b101c 	str	r1, [fp, #-28]	@ 0xffffffe4
80028ce8:	e50b2020 	str	r2, [fp, #-32]	@ 0xffffffe0
80028cec:	e50b3024 	str	r3, [fp, #-36]	@ 0xffffffdc
80028cf0:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
80028cf4:	e1a03a03 	lsl	r3, r3, #20
80028cf8:	e1a03a23 	lsr	r3, r3, #20
80028cfc:	e3530000 	cmp	r3, #0
80028d00:	0a000001 	beq	80028d0c <loaduvm+0x38>
80028d04:	e59f00f0 	ldr	r0, [pc, #240]	@ 80028dfc <loaduvm+0x128>
80028d08:	ebffe36d 	bl	80021ac4 <panic>
80028d0c:	e3a03000 	mov	r3, #0
80028d10:	e50b3008 	str	r3, [fp, #-8]
80028d14:	ea000030 	b	80028ddc <loaduvm+0x108>
80028d18:	e51b201c 	ldr	r2, [fp, #-28]	@ 0xffffffe4
80028d1c:	e51b3008 	ldr	r3, [fp, #-8]
80028d20:	e0823003 	add	r3, r2, r3
80028d24:	e3a02000 	mov	r2, #0
80028d28:	e1a01003 	mov	r1, r3
80028d2c:	e51b0018 	ldr	r0, [fp, #-24]	@ 0xffffffe8
80028d30:	ebffff2d 	bl	800289ec <walkpgdir>
80028d34:	e50b0010 	str	r0, [fp, #-16]
80028d38:	e51b3010 	ldr	r3, [fp, #-16]
80028d3c:	e3530000 	cmp	r3, #0
80028d40:	1a000001 	bne	80028d4c <loaduvm+0x78>
80028d44:	e59f00b4 	ldr	r0, [pc, #180]	@ 80028e00 <loaduvm+0x12c>
80028d48:	ebffe35d 	bl	80021ac4 <panic>
80028d4c:	e51b3010 	ldr	r3, [fp, #-16]
80028d50:	e5933000 	ldr	r3, [r3]
80028d54:	e3c33eff 	bic	r3, r3, #4080	@ 0xff0
80028d58:	e3c3300f 	bic	r3, r3, #15
80028d5c:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
80028d60:	e59b2004 	ldr	r2, [fp, #4]
80028d64:	e51b3008 	ldr	r3, [fp, #-8]
80028d68:	e0423003 	sub	r3, r2, r3
80028d6c:	e3530a01 	cmp	r3, #4096	@ 0x1000
80028d70:	2a000004 	bcs	80028d88 <loaduvm+0xb4>
80028d74:	e59b2004 	ldr	r2, [fp, #4]
80028d78:	e51b3008 	ldr	r3, [fp, #-8]
80028d7c:	e0423003 	sub	r3, r2, r3
80028d80:	e50b300c 	str	r3, [fp, #-12]
80028d84:	ea000001 	b	80028d90 <loaduvm+0xbc>
80028d88:	e3a03a01 	mov	r3, #4096	@ 0x1000
80028d8c:	e50b300c 	str	r3, [fp, #-12]
80028d90:	e51b0014 	ldr	r0, [fp, #-20]	@ 0xffffffec
80028d94:	ebfffe9c 	bl	8002880c <p2v>
80028d98:	e1a01000 	mov	r1, r0
80028d9c:	e51b2024 	ldr	r2, [fp, #-36]	@ 0xffffffdc
80028da0:	e51b3008 	ldr	r3, [fp, #-8]
80028da4:	e0822003 	add	r2, r2, r3
80028da8:	e51b300c 	ldr	r3, [fp, #-12]
80028dac:	e51b0020 	ldr	r0, [fp, #-32]	@ 0xffffffe0
80028db0:	ebffeabc 	bl	800238a8 <readi>
80028db4:	e1a03000 	mov	r3, r0
80028db8:	e1a02003 	mov	r2, r3
80028dbc:	e51b300c 	ldr	r3, [fp, #-12]
80028dc0:	e1530002 	cmp	r3, r2
80028dc4:	0a000001 	beq	80028dd0 <loaduvm+0xfc>
80028dc8:	e3e03000 	mvn	r3, #0
80028dcc:	ea000007 	b	80028df0 <loaduvm+0x11c>
80028dd0:	e51b3008 	ldr	r3, [fp, #-8]
80028dd4:	e2833a01 	add	r3, r3, #4096	@ 0x1000
80028dd8:	e50b3008 	str	r3, [fp, #-8]
80028ddc:	e51b2008 	ldr	r2, [fp, #-8]
80028de0:	e59b3004 	ldr	r3, [fp, #4]
80028de4:	e1520003 	cmp	r2, r3
80028de8:	3affffca 	bcc	80028d18 <loaduvm+0x44>
80028dec:	e3a03000 	mov	r3, #0
80028df0:	e1a00003 	mov	r0, r3
80028df4:	e24bd004 	sub	sp, fp, #4
80028df8:	e8bd8800 	pop	{fp, pc}
80028dfc:	8002a5d4 	.word	0x8002a5d4
80028e00:	8002a5f8 	.word	0x8002a5f8

80028e04 <allocuvm>:
80028e04:	e92d4810 	push	{r4, fp, lr}
80028e08:	e28db008 	add	fp, sp, #8
80028e0c:	e24dd024 	sub	sp, sp, #36	@ 0x24
80028e10:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
80028e14:	e50b101c 	str	r1, [fp, #-28]	@ 0xffffffe4
80028e18:	e50b2020 	str	r2, [fp, #-32]	@ 0xffffffe0
80028e1c:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
80028e20:	e373021f 	cmn	r3, #-268435455	@ 0xf0000001
80028e24:	9a000001 	bls	80028e30 <allocuvm+0x2c>
80028e28:	e3a03000 	mov	r3, #0
80028e2c:	ea00002f 	b	80028ef0 <allocuvm+0xec>
80028e30:	e51b2020 	ldr	r2, [fp, #-32]	@ 0xffffffe0
80028e34:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
80028e38:	e1520003 	cmp	r2, r3
80028e3c:	2a000001 	bcs	80028e48 <allocuvm+0x44>
80028e40:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
80028e44:	ea000029 	b	80028ef0 <allocuvm+0xec>
80028e48:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
80028e4c:	e2833eff 	add	r3, r3, #4080	@ 0xff0
80028e50:	e283300f 	add	r3, r3, #15
80028e54:	e3c33eff 	bic	r3, r3, #4080	@ 0xff0
80028e58:	e3c3300f 	bic	r3, r3, #15
80028e5c:	e50b3010 	str	r3, [fp, #-16]
80028e60:	ea00001d 	b	80028edc <allocuvm+0xd8>
80028e64:	ebffe1f1 	bl	80021630 <alloc_page>
80028e68:	e50b0014 	str	r0, [fp, #-20]	@ 0xffffffec
80028e6c:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
80028e70:	e3530000 	cmp	r3, #0
80028e74:	1a000007 	bne	80028e98 <allocuvm+0x94>
80028e78:	e59f007c 	ldr	r0, [pc, #124]	@ 80028efc <allocuvm+0xf8>
80028e7c:	ebffe285 	bl	80021898 <cprintf>
80028e80:	e51b201c 	ldr	r2, [fp, #-28]	@ 0xffffffe4
80028e84:	e51b1020 	ldr	r1, [fp, #-32]	@ 0xffffffe0
80028e88:	e51b0018 	ldr	r0, [fp, #-24]	@ 0xffffffe8
80028e8c:	eb00001b 	bl	80028f00 <deallocuvm>
80028e90:	e3a03000 	mov	r3, #0
80028e94:	ea000015 	b	80028ef0 <allocuvm+0xec>
80028e98:	e3a02a01 	mov	r2, #4096	@ 0x1000
80028e9c:	e3a01000 	mov	r1, #0
80028ea0:	e51b0014 	ldr	r0, [fp, #-20]	@ 0xffffffec
80028ea4:	ebffdc55 	bl	80020000 <memset>
80028ea8:	e51b4010 	ldr	r4, [fp, #-16]
80028eac:	e51b0014 	ldr	r0, [fp, #-20]	@ 0xffffffec
80028eb0:	ebfffe4b 	bl	800287e4 <v2p>
80028eb4:	e1a03000 	mov	r3, r0
80028eb8:	e3a02003 	mov	r2, #3
80028ebc:	e58d2000 	str	r2, [sp]
80028ec0:	e3a02a01 	mov	r2, #4096	@ 0x1000
80028ec4:	e1a01004 	mov	r1, r4
80028ec8:	e51b0018 	ldr	r0, [fp, #-24]	@ 0xffffffe8
80028ecc:	ebfffefc 	bl	80028ac4 <mappages>
80028ed0:	e51b3010 	ldr	r3, [fp, #-16]
80028ed4:	e2833a01 	add	r3, r3, #4096	@ 0x1000
80028ed8:	e50b3010 	str	r3, [fp, #-16]
80028edc:	e51b2010 	ldr	r2, [fp, #-16]
80028ee0:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
80028ee4:	e1520003 	cmp	r2, r3
80028ee8:	3affffdd 	bcc	80028e64 <allocuvm+0x60>
80028eec:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
80028ef0:	e1a00003 	mov	r0, r3
80028ef4:	e24bd008 	sub	sp, fp, #8
80028ef8:	e8bd8810 	pop	{r4, fp, pc}
80028efc:	8002a618 	.word	0x8002a618

80028f00 <deallocuvm>:
80028f00:	e92d4800 	push	{fp, lr}
80028f04:	e28db004 	add	fp, sp, #4
80028f08:	e24dd020 	sub	sp, sp, #32
80028f0c:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
80028f10:	e50b101c 	str	r1, [fp, #-28]	@ 0xffffffe4
80028f14:	e50b2020 	str	r2, [fp, #-32]	@ 0xffffffe0
80028f18:	e51b2020 	ldr	r2, [fp, #-32]	@ 0xffffffe0
80028f1c:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
80028f20:	e1520003 	cmp	r2, r3
80028f24:	3a000001 	bcc	80028f30 <deallocuvm+0x30>
80028f28:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
80028f2c:	ea000035 	b	80029008 <deallocuvm+0x108>
80028f30:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
80028f34:	e2833eff 	add	r3, r3, #4080	@ 0xff0
80028f38:	e283300f 	add	r3, r3, #15
80028f3c:	e3c33eff 	bic	r3, r3, #4080	@ 0xff0
80028f40:	e3c3300f 	bic	r3, r3, #15
80028f44:	e50b3008 	str	r3, [fp, #-8]
80028f48:	ea000029 	b	80028ff4 <deallocuvm+0xf4>
80028f4c:	e51b3008 	ldr	r3, [fp, #-8]
80028f50:	e3a02000 	mov	r2, #0
80028f54:	e1a01003 	mov	r1, r3
80028f58:	e51b0018 	ldr	r0, [fp, #-24]	@ 0xffffffe8
80028f5c:	ebfffea2 	bl	800289ec <walkpgdir>
80028f60:	e50b000c 	str	r0, [fp, #-12]
80028f64:	e51b300c 	ldr	r3, [fp, #-12]
80028f68:	e3530000 	cmp	r3, #0
80028f6c:	1a000006 	bne	80028f8c <deallocuvm+0x8c>
80028f70:	e51b3008 	ldr	r3, [fp, #-8]
80028f74:	e243337f 	sub	r3, r3, #-67108863	@ 0xfc000001
80028f78:	e243363f 	sub	r3, r3, #66060288	@ 0x3f00000
80028f7c:	e1a03a23 	lsr	r3, r3, #20
80028f80:	e1a03a03 	lsl	r3, r3, #20
80028f84:	e50b3008 	str	r3, [fp, #-8]
80028f88:	ea000016 	b	80028fe8 <deallocuvm+0xe8>
80028f8c:	e51b300c 	ldr	r3, [fp, #-12]
80028f90:	e5933000 	ldr	r3, [r3]
80028f94:	e2033003 	and	r3, r3, #3
80028f98:	e3530000 	cmp	r3, #0
80028f9c:	0a000011 	beq	80028fe8 <deallocuvm+0xe8>
80028fa0:	e51b300c 	ldr	r3, [fp, #-12]
80028fa4:	e5933000 	ldr	r3, [r3]
80028fa8:	e3c33eff 	bic	r3, r3, #4080	@ 0xff0
80028fac:	e3c3300f 	bic	r3, r3, #15
80028fb0:	e50b3010 	str	r3, [fp, #-16]
80028fb4:	e51b3010 	ldr	r3, [fp, #-16]
80028fb8:	e3530000 	cmp	r3, #0
80028fbc:	1a000001 	bne	80028fc8 <deallocuvm+0xc8>
80028fc0:	e59f004c 	ldr	r0, [pc, #76]	@ 80029014 <deallocuvm+0x114>
80028fc4:	ebffe2be 	bl	80021ac4 <panic>
80028fc8:	e51b0010 	ldr	r0, [fp, #-16]
80028fcc:	ebfffe0e 	bl	8002880c <p2v>
80028fd0:	e1a03000 	mov	r3, r0
80028fd4:	e1a00003 	mov	r0, r3
80028fd8:	ebffe18a 	bl	80021608 <free_page>
80028fdc:	e51b300c 	ldr	r3, [fp, #-12]
80028fe0:	e3a02000 	mov	r2, #0
80028fe4:	e5832000 	str	r2, [r3]
80028fe8:	e51b3008 	ldr	r3, [fp, #-8]
80028fec:	e2833a01 	add	r3, r3, #4096	@ 0x1000
80028ff0:	e50b3008 	str	r3, [fp, #-8]
80028ff4:	e51b2008 	ldr	r2, [fp, #-8]
80028ff8:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
80028ffc:	e1520003 	cmp	r2, r3
80029000:	3affffd1 	bcc	80028f4c <deallocuvm+0x4c>
80029004:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
80029008:	e1a00003 	mov	r0, r3
8002900c:	e24bd004 	sub	sp, fp, #4
80029010:	e8bd8800 	pop	{fp, pc}
80029014:	8002a630 	.word	0x8002a630

80029018 <freevm>:
80029018:	e92d4800 	push	{fp, lr}
8002901c:	e28db004 	add	fp, sp, #4
80029020:	e24dd010 	sub	sp, sp, #16
80029024:	e50b0010 	str	r0, [fp, #-16]
80029028:	e51b3010 	ldr	r3, [fp, #-16]
8002902c:	e3530000 	cmp	r3, #0
80029030:	1a000001 	bne	8002903c <freevm+0x24>
80029034:	e59f0098 	ldr	r0, [pc, #152]	@ 800290d4 <freevm+0xbc>
80029038:	ebffe2a1 	bl	80021ac4 <panic>
8002903c:	e3a02000 	mov	r2, #0
80029040:	e3a01201 	mov	r1, #268435456	@ 0x10000000
80029044:	e51b0010 	ldr	r0, [fp, #-16]
80029048:	ebffffac 	bl	80028f00 <deallocuvm>
8002904c:	e3a03000 	mov	r3, #0
80029050:	e50b3008 	str	r3, [fp, #-8]
80029054:	ea000016 	b	800290b4 <freevm+0x9c>
80029058:	e51b3008 	ldr	r3, [fp, #-8]
8002905c:	e1a03103 	lsl	r3, r3, #2
80029060:	e51b2010 	ldr	r2, [fp, #-16]
80029064:	e0823003 	add	r3, r2, r3
80029068:	e5933000 	ldr	r3, [r3]
8002906c:	e2033003 	and	r3, r3, #3
80029070:	e3530000 	cmp	r3, #0
80029074:	0a00000b 	beq	800290a8 <freevm+0x90>
80029078:	e51b3008 	ldr	r3, [fp, #-8]
8002907c:	e1a03103 	lsl	r3, r3, #2
80029080:	e51b2010 	ldr	r2, [fp, #-16]
80029084:	e0823003 	add	r3, r2, r3
80029088:	e5933000 	ldr	r3, [r3]
8002908c:	e3c33fff 	bic	r3, r3, #1020	@ 0x3fc
80029090:	e3c33003 	bic	r3, r3, #3
80029094:	e1a00003 	mov	r0, r3
80029098:	ebfffddb 	bl	8002880c <p2v>
8002909c:	e50b000c 	str	r0, [fp, #-12]
800290a0:	e51b000c 	ldr	r0, [fp, #-12]
800290a4:	ebfffe00 	bl	800288ac <kpt_free>
800290a8:	e51b3008 	ldr	r3, [fp, #-8]
800290ac:	e2833001 	add	r3, r3, #1
800290b0:	e50b3008 	str	r3, [fp, #-8]
800290b4:	e51b3008 	ldr	r3, [fp, #-8]
800290b8:	e35300ff 	cmp	r3, #255	@ 0xff
800290bc:	9affffe5 	bls	80029058 <freevm+0x40>
800290c0:	e51b0010 	ldr	r0, [fp, #-16]
800290c4:	ebfffdf8 	bl	800288ac <kpt_free>
800290c8:	e1a00000 	nop			@ (mov r0, r0)
800290cc:	e24bd004 	sub	sp, fp, #4
800290d0:	e8bd8800 	pop	{fp, pc}
800290d4:	8002a63c 	.word	0x8002a63c

800290d8 <clearpteu>:
800290d8:	e92d4800 	push	{fp, lr}
800290dc:	e28db004 	add	fp, sp, #4
800290e0:	e24dd010 	sub	sp, sp, #16
800290e4:	e50b0010 	str	r0, [fp, #-16]
800290e8:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
800290ec:	e3a02000 	mov	r2, #0
800290f0:	e51b1014 	ldr	r1, [fp, #-20]	@ 0xffffffec
800290f4:	e51b0010 	ldr	r0, [fp, #-16]
800290f8:	ebfffe3b 	bl	800289ec <walkpgdir>
800290fc:	e50b0008 	str	r0, [fp, #-8]
80029100:	e51b3008 	ldr	r3, [fp, #-8]
80029104:	e3530000 	cmp	r3, #0
80029108:	1a000001 	bne	80029114 <clearpteu+0x3c>
8002910c:	e59f0024 	ldr	r0, [pc, #36]	@ 80029138 <clearpteu+0x60>
80029110:	ebffe26b 	bl	80021ac4 <panic>
80029114:	e51b3008 	ldr	r3, [fp, #-8]
80029118:	e5933000 	ldr	r3, [r3]
8002911c:	e3c33030 	bic	r3, r3, #48	@ 0x30
80029120:	e3832010 	orr	r2, r3, #16
80029124:	e51b3008 	ldr	r3, [fp, #-8]
80029128:	e5832000 	str	r2, [r3]
8002912c:	e1a00000 	nop			@ (mov r0, r0)
80029130:	e24bd004 	sub	sp, fp, #4
80029134:	e8bd8800 	pop	{fp, pc}
80029138:	8002a650 	.word	0x8002a650

8002913c <copyuvm>:
8002913c:	e92d4810 	push	{r4, fp, lr}
80029140:	e28db008 	add	fp, sp, #8
80029144:	e24dd02c 	sub	sp, sp, #44	@ 0x2c
80029148:	e50b0028 	str	r0, [fp, #-40]	@ 0xffffffd8
8002914c:	e50b102c 	str	r1, [fp, #-44]	@ 0xffffffd4
80029150:	ebfffdff 	bl	80028954 <kpt_alloc>
80029154:	e50b0014 	str	r0, [fp, #-20]	@ 0xffffffec
80029158:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
8002915c:	e3530000 	cmp	r3, #0
80029160:	1a000001 	bne	8002916c <copyuvm+0x30>
80029164:	e3a03000 	mov	r3, #0
80029168:	ea000047 	b	8002928c <copyuvm+0x150>
8002916c:	e3a03000 	mov	r3, #0
80029170:	e50b3010 	str	r3, [fp, #-16]
80029174:	ea000038 	b	8002925c <copyuvm+0x120>
80029178:	e51b3010 	ldr	r3, [fp, #-16]
8002917c:	e3a02000 	mov	r2, #0
80029180:	e1a01003 	mov	r1, r3
80029184:	e51b0028 	ldr	r0, [fp, #-40]	@ 0xffffffd8
80029188:	ebfffe17 	bl	800289ec <walkpgdir>
8002918c:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
80029190:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80029194:	e3530000 	cmp	r3, #0
80029198:	1a000001 	bne	800291a4 <copyuvm+0x68>
8002919c:	e59f00f4 	ldr	r0, [pc, #244]	@ 80029298 <copyuvm+0x15c>
800291a0:	ebffe247 	bl	80021ac4 <panic>
800291a4:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
800291a8:	e5933000 	ldr	r3, [r3]
800291ac:	e2033003 	and	r3, r3, #3
800291b0:	e3530000 	cmp	r3, #0
800291b4:	1a000001 	bne	800291c0 <copyuvm+0x84>
800291b8:	e59f00dc 	ldr	r0, [pc, #220]	@ 8002929c <copyuvm+0x160>
800291bc:	ebffe240 	bl	80021ac4 <panic>
800291c0:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
800291c4:	e5933000 	ldr	r3, [r3]
800291c8:	e3c33eff 	bic	r3, r3, #4080	@ 0xff0
800291cc:	e3c3300f 	bic	r3, r3, #15
800291d0:	e50b301c 	str	r3, [fp, #-28]	@ 0xffffffe4
800291d4:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
800291d8:	e5933000 	ldr	r3, [r3]
800291dc:	e1a03223 	lsr	r3, r3, #4
800291e0:	e2033003 	and	r3, r3, #3
800291e4:	e50b3020 	str	r3, [fp, #-32]	@ 0xffffffe0
800291e8:	ebffe110 	bl	80021630 <alloc_page>
800291ec:	e50b0024 	str	r0, [fp, #-36]	@ 0xffffffdc
800291f0:	e51b3024 	ldr	r3, [fp, #-36]	@ 0xffffffdc
800291f4:	e3530000 	cmp	r3, #0
800291f8:	0a00001d 	beq	80029274 <copyuvm+0x138>
800291fc:	e51b001c 	ldr	r0, [fp, #-28]	@ 0xffffffe4
80029200:	ebfffd81 	bl	8002880c <p2v>
80029204:	e1a03000 	mov	r3, r0
80029208:	e3a02a01 	mov	r2, #4096	@ 0x1000
8002920c:	e1a01003 	mov	r1, r3
80029210:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
80029214:	ebffdbeb 	bl	800201c8 <memmove>
80029218:	e51b4010 	ldr	r4, [fp, #-16]
8002921c:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
80029220:	ebfffd6f 	bl	800287e4 <v2p>
80029224:	e1a02000 	mov	r2, r0
80029228:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
8002922c:	e58d3000 	str	r3, [sp]
80029230:	e1a03002 	mov	r3, r2
80029234:	e3a02a01 	mov	r2, #4096	@ 0x1000
80029238:	e1a01004 	mov	r1, r4
8002923c:	e51b0014 	ldr	r0, [fp, #-20]	@ 0xffffffec
80029240:	ebfffe1f 	bl	80028ac4 <mappages>
80029244:	e1a03000 	mov	r3, r0
80029248:	e3530000 	cmp	r3, #0
8002924c:	ba00000a 	blt	8002927c <copyuvm+0x140>
80029250:	e51b3010 	ldr	r3, [fp, #-16]
80029254:	e2833a01 	add	r3, r3, #4096	@ 0x1000
80029258:	e50b3010 	str	r3, [fp, #-16]
8002925c:	e51b2010 	ldr	r2, [fp, #-16]
80029260:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
80029264:	e1520003 	cmp	r2, r3
80029268:	3affffc2 	bcc	80029178 <copyuvm+0x3c>
8002926c:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
80029270:	ea000005 	b	8002928c <copyuvm+0x150>
80029274:	e1a00000 	nop			@ (mov r0, r0)
80029278:	ea000000 	b	80029280 <copyuvm+0x144>
8002927c:	e1a00000 	nop			@ (mov r0, r0)
80029280:	e51b0014 	ldr	r0, [fp, #-20]	@ 0xffffffec
80029284:	ebffff63 	bl	80029018 <freevm>
80029288:	e3a03000 	mov	r3, #0
8002928c:	e1a00003 	mov	r0, r3
80029290:	e24bd008 	sub	sp, fp, #8
80029294:	e8bd8810 	pop	{r4, fp, pc}
80029298:	8002a65c 	.word	0x8002a65c
8002929c:	8002a678 	.word	0x8002a678

800292a0 <uva2ka>:
800292a0:	e92d4800 	push	{fp, lr}
800292a4:	e28db004 	add	fp, sp, #4
800292a8:	e24dd010 	sub	sp, sp, #16
800292ac:	e50b0010 	str	r0, [fp, #-16]
800292b0:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
800292b4:	e3a02000 	mov	r2, #0
800292b8:	e51b1014 	ldr	r1, [fp, #-20]	@ 0xffffffec
800292bc:	e51b0010 	ldr	r0, [fp, #-16]
800292c0:	ebfffdc9 	bl	800289ec <walkpgdir>
800292c4:	e50b0008 	str	r0, [fp, #-8]
800292c8:	e51b3008 	ldr	r3, [fp, #-8]
800292cc:	e5933000 	ldr	r3, [r3]
800292d0:	e2033003 	and	r3, r3, #3
800292d4:	e3530000 	cmp	r3, #0
800292d8:	1a000001 	bne	800292e4 <uva2ka+0x44>
800292dc:	e3a03000 	mov	r3, #0
800292e0:	ea00000e 	b	80029320 <uva2ka+0x80>
800292e4:	e51b3008 	ldr	r3, [fp, #-8]
800292e8:	e5933000 	ldr	r3, [r3]
800292ec:	e2033030 	and	r3, r3, #48	@ 0x30
800292f0:	e3530030 	cmp	r3, #48	@ 0x30
800292f4:	0a000001 	beq	80029300 <uva2ka+0x60>
800292f8:	e3a03000 	mov	r3, #0
800292fc:	ea000007 	b	80029320 <uva2ka+0x80>
80029300:	e51b3008 	ldr	r3, [fp, #-8]
80029304:	e5933000 	ldr	r3, [r3]
80029308:	e3c33eff 	bic	r3, r3, #4080	@ 0xff0
8002930c:	e3c3300f 	bic	r3, r3, #15
80029310:	e1a00003 	mov	r0, r3
80029314:	ebfffd3c 	bl	8002880c <p2v>
80029318:	e1a03000 	mov	r3, r0
8002931c:	e1a00000 	nop			@ (mov r0, r0)
80029320:	e1a00003 	mov	r0, r3
80029324:	e24bd004 	sub	sp, fp, #4
80029328:	e8bd8800 	pop	{fp, pc}

8002932c <copyout>:
8002932c:	e92d4800 	push	{fp, lr}
80029330:	e28db004 	add	fp, sp, #4
80029334:	e24dd020 	sub	sp, sp, #32
80029338:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
8002933c:	e50b101c 	str	r1, [fp, #-28]	@ 0xffffffe4
80029340:	e50b2020 	str	r2, [fp, #-32]	@ 0xffffffe0
80029344:	e50b3024 	str	r3, [fp, #-36]	@ 0xffffffdc
80029348:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
8002934c:	e50b3008 	str	r3, [fp, #-8]
80029350:	ea00002c 	b	80029408 <copyout+0xdc>
80029354:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
80029358:	e3c33eff 	bic	r3, r3, #4080	@ 0xff0
8002935c:	e3c3300f 	bic	r3, r3, #15
80029360:	e50b3010 	str	r3, [fp, #-16]
80029364:	e51b3010 	ldr	r3, [fp, #-16]
80029368:	e1a01003 	mov	r1, r3
8002936c:	e51b0018 	ldr	r0, [fp, #-24]	@ 0xffffffe8
80029370:	ebffffca 	bl	800292a0 <uva2ka>
80029374:	e50b0014 	str	r0, [fp, #-20]	@ 0xffffffec
80029378:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
8002937c:	e3530000 	cmp	r3, #0
80029380:	1a000001 	bne	8002938c <copyout+0x60>
80029384:	e3e03000 	mvn	r3, #0
80029388:	ea000022 	b	80029418 <copyout+0xec>
8002938c:	e51b2010 	ldr	r2, [fp, #-16]
80029390:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
80029394:	e0423003 	sub	r3, r2, r3
80029398:	e2833a01 	add	r3, r3, #4096	@ 0x1000
8002939c:	e50b300c 	str	r3, [fp, #-12]
800293a0:	e51b200c 	ldr	r2, [fp, #-12]
800293a4:	e51b3024 	ldr	r3, [fp, #-36]	@ 0xffffffdc
800293a8:	e1520003 	cmp	r2, r3
800293ac:	9a000001 	bls	800293b8 <copyout+0x8c>
800293b0:	e51b3024 	ldr	r3, [fp, #-36]	@ 0xffffffdc
800293b4:	e50b300c 	str	r3, [fp, #-12]
800293b8:	e51b201c 	ldr	r2, [fp, #-28]	@ 0xffffffe4
800293bc:	e51b3010 	ldr	r3, [fp, #-16]
800293c0:	e0423003 	sub	r3, r2, r3
800293c4:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
800293c8:	e0823003 	add	r3, r2, r3
800293cc:	e51b200c 	ldr	r2, [fp, #-12]
800293d0:	e51b1008 	ldr	r1, [fp, #-8]
800293d4:	e1a00003 	mov	r0, r3
800293d8:	ebffdb7a 	bl	800201c8 <memmove>
800293dc:	e51b2024 	ldr	r2, [fp, #-36]	@ 0xffffffdc
800293e0:	e51b300c 	ldr	r3, [fp, #-12]
800293e4:	e0423003 	sub	r3, r2, r3
800293e8:	e50b3024 	str	r3, [fp, #-36]	@ 0xffffffdc
800293ec:	e51b2008 	ldr	r2, [fp, #-8]
800293f0:	e51b300c 	ldr	r3, [fp, #-12]
800293f4:	e0823003 	add	r3, r2, r3
800293f8:	e50b3008 	str	r3, [fp, #-8]
800293fc:	e51b3010 	ldr	r3, [fp, #-16]
80029400:	e2833a01 	add	r3, r3, #4096	@ 0x1000
80029404:	e50b301c 	str	r3, [fp, #-28]	@ 0xffffffe4
80029408:	e51b3024 	ldr	r3, [fp, #-36]	@ 0xffffffdc
8002940c:	e3530000 	cmp	r3, #0
80029410:	1affffcf 	bne	80029354 <copyout+0x28>
80029414:	e3a03000 	mov	r3, #0
80029418:	e1a00003 	mov	r0, r3
8002941c:	e24bd004 	sub	sp, fp, #4
80029420:	e8bd8800 	pop	{fp, pc}

80029424 <paging_init>:
80029424:	e92d4800 	push	{fp, lr}
80029428:	e28db004 	add	fp, sp, #4
8002942c:	e24dd010 	sub	sp, sp, #16
80029430:	e50b0008 	str	r0, [fp, #-8]
80029434:	e50b100c 	str	r1, [fp, #-12]
80029438:	e59f0034 	ldr	r0, [pc, #52]	@ 80029474 <paging_init+0x50>
8002943c:	e51b3008 	ldr	r3, [fp, #-8]
80029440:	e2833102 	add	r3, r3, #-2147483648	@ 0x80000000
80029444:	e1a01003 	mov	r1, r3
80029448:	e51b200c 	ldr	r2, [fp, #-12]
8002944c:	e51b3008 	ldr	r3, [fp, #-8]
80029450:	e0422003 	sub	r2, r2, r3
80029454:	e3a03003 	mov	r3, #3
80029458:	e58d3000 	str	r3, [sp]
8002945c:	e51b3008 	ldr	r3, [fp, #-8]
80029460:	ebfffd97 	bl	80028ac4 <mappages>
80029464:	ebfffdd2 	bl	80028bb4 <flush_tlb>
80029468:	e1a00000 	nop			@ (mov r0, r0)
8002946c:	e24bd004 	sub	sp, fp, #4
80029470:	e8bd8800 	pop	{fp, pc}
80029474:	80014000 	.word	0x80014000

80029478 <default_isr>:
80029478:	e92d4800 	push	{fp, lr}
8002947c:	e28db004 	add	fp, sp, #4
80029480:	e24dd008 	sub	sp, sp, #8
80029484:	e50b0008 	str	r0, [fp, #-8]
80029488:	e50b100c 	str	r1, [fp, #-12]
8002948c:	e51b100c 	ldr	r1, [fp, #-12]
80029490:	e59f000c 	ldr	r0, [pc, #12]	@ 800294a4 <default_isr+0x2c>
80029494:	ebffe0ff 	bl	80021898 <cprintf>
80029498:	e1a00000 	nop			@ (mov r0, r0)
8002949c:	e24bd004 	sub	sp, fp, #4
800294a0:	e8bd8800 	pop	{fp, pc}
800294a4:	8002a694 	.word	0x8002a694

800294a8 <pic_init>:
800294a8:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
800294ac:	e28db000 	add	fp, sp, #0
800294b0:	e24dd014 	sub	sp, sp, #20
800294b4:	e50b0010 	str	r0, [fp, #-16]
800294b8:	e59f2060 	ldr	r2, [pc, #96]	@ 80029520 <pic_init+0x78>
800294bc:	e51b3010 	ldr	r3, [fp, #-16]
800294c0:	e5823000 	str	r3, [r2]
800294c4:	e59f3054 	ldr	r3, [pc, #84]	@ 80029520 <pic_init+0x78>
800294c8:	e5933000 	ldr	r3, [r3]
800294cc:	e2833014 	add	r3, r3, #20
800294d0:	e3e02000 	mvn	r2, #0
800294d4:	e5832000 	str	r2, [r3]
800294d8:	e3a03000 	mov	r3, #0
800294dc:	e50b3008 	str	r3, [fp, #-8]
800294e0:	ea000006 	b	80029500 <pic_init+0x58>
800294e4:	e59f2038 	ldr	r2, [pc, #56]	@ 80029524 <pic_init+0x7c>
800294e8:	e51b3008 	ldr	r3, [fp, #-8]
800294ec:	e59f1034 	ldr	r1, [pc, #52]	@ 80029528 <pic_init+0x80>
800294f0:	e7821103 	str	r1, [r2, r3, lsl #2]
800294f4:	e51b3008 	ldr	r3, [fp, #-8]
800294f8:	e2833001 	add	r3, r3, #1
800294fc:	e50b3008 	str	r3, [fp, #-8]
80029500:	e51b3008 	ldr	r3, [fp, #-8]
80029504:	e353001f 	cmp	r3, #31
80029508:	dafffff5 	ble	800294e4 <pic_init+0x3c>
8002950c:	e1a00000 	nop			@ (mov r0, r0)
80029510:	e1a00000 	nop			@ (mov r0, r0)
80029514:	e28bd000 	add	sp, fp, #0
80029518:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
8002951c:	e12fff1e 	bx	lr
80029520:	800b0ee0 	.word	0x800b0ee0
80029524:	800b0ee4 	.word	0x800b0ee4
80029528:	80029478 	.word	0x80029478

8002952c <pic_enable>:
8002952c:	e92d4800 	push	{fp, lr}
80029530:	e28db004 	add	fp, sp, #4
80029534:	e24dd008 	sub	sp, sp, #8
80029538:	e50b0008 	str	r0, [fp, #-8]
8002953c:	e50b100c 	str	r1, [fp, #-12]
80029540:	e51b3008 	ldr	r3, [fp, #-8]
80029544:	e3530000 	cmp	r3, #0
80029548:	ba000002 	blt	80029558 <pic_enable+0x2c>
8002954c:	e51b3008 	ldr	r3, [fp, #-8]
80029550:	e353001f 	cmp	r3, #31
80029554:	da000001 	ble	80029560 <pic_enable+0x34>
80029558:	e59f0038 	ldr	r0, [pc, #56]	@ 80029598 <pic_enable+0x6c>
8002955c:	ebffe158 	bl	80021ac4 <panic>
80029560:	e59f1034 	ldr	r1, [pc, #52]	@ 8002959c <pic_enable+0x70>
80029564:	e51b3008 	ldr	r3, [fp, #-8]
80029568:	e51b200c 	ldr	r2, [fp, #-12]
8002956c:	e7812103 	str	r2, [r1, r3, lsl #2]
80029570:	e3a02001 	mov	r2, #1
80029574:	e51b3008 	ldr	r3, [fp, #-8]
80029578:	e1a02312 	lsl	r2, r2, r3
8002957c:	e59f301c 	ldr	r3, [pc, #28]	@ 800295a0 <pic_enable+0x74>
80029580:	e5933000 	ldr	r3, [r3]
80029584:	e2833010 	add	r3, r3, #16
80029588:	e5832000 	str	r2, [r3]
8002958c:	e1a00000 	nop			@ (mov r0, r0)
80029590:	e24bd004 	sub	sp, fp, #4
80029594:	e8bd8800 	pop	{fp, pc}
80029598:	8002a6b0 	.word	0x8002a6b0
8002959c:	800b0ee4 	.word	0x800b0ee4
800295a0:	800b0ee0 	.word	0x800b0ee0

800295a4 <pic_disable>:
800295a4:	e92d4800 	push	{fp, lr}
800295a8:	e28db004 	add	fp, sp, #4
800295ac:	e24dd008 	sub	sp, sp, #8
800295b0:	e50b0008 	str	r0, [fp, #-8]
800295b4:	e51b3008 	ldr	r3, [fp, #-8]
800295b8:	e3530000 	cmp	r3, #0
800295bc:	ba000002 	blt	800295cc <pic_disable+0x28>
800295c0:	e51b3008 	ldr	r3, [fp, #-8]
800295c4:	e353001f 	cmp	r3, #31
800295c8:	da000001 	ble	800295d4 <pic_disable+0x30>
800295cc:	e59f0038 	ldr	r0, [pc, #56]	@ 8002960c <pic_disable+0x68>
800295d0:	ebffe13b 	bl	80021ac4 <panic>
800295d4:	e3a02001 	mov	r2, #1
800295d8:	e51b3008 	ldr	r3, [fp, #-8]
800295dc:	e1a02312 	lsl	r2, r2, r3
800295e0:	e59f3028 	ldr	r3, [pc, #40]	@ 80029610 <pic_disable+0x6c>
800295e4:	e5933000 	ldr	r3, [r3]
800295e8:	e2833014 	add	r3, r3, #20
800295ec:	e5832000 	str	r2, [r3]
800295f0:	e59f201c 	ldr	r2, [pc, #28]	@ 80029614 <pic_disable+0x70>
800295f4:	e51b3008 	ldr	r3, [fp, #-8]
800295f8:	e59f1018 	ldr	r1, [pc, #24]	@ 80029618 <pic_disable+0x74>
800295fc:	e7821103 	str	r1, [r2, r3, lsl #2]
80029600:	e1a00000 	nop			@ (mov r0, r0)
80029604:	e24bd004 	sub	sp, fp, #4
80029608:	e8bd8800 	pop	{fp, pc}
8002960c:	8002a6b0 	.word	0x8002a6b0
80029610:	800b0ee0 	.word	0x800b0ee0
80029614:	800b0ee4 	.word	0x800b0ee4
80029618:	80029478 	.word	0x80029478

8002961c <pic_dispatch>:
8002961c:	e92d4800 	push	{fp, lr}
80029620:	e28db004 	add	fp, sp, #4
80029624:	e24dd010 	sub	sp, sp, #16
80029628:	e50b0010 	str	r0, [fp, #-16]
8002962c:	e59f3080 	ldr	r3, [pc, #128]	@ 800296b4 <pic_dispatch+0x98>
80029630:	e5933000 	ldr	r3, [r3]
80029634:	e5933000 	ldr	r3, [r3]
80029638:	e50b300c 	str	r3, [fp, #-12]
8002963c:	e3a03000 	mov	r3, #0
80029640:	e50b3008 	str	r3, [fp, #-8]
80029644:	ea000010 	b	8002968c <pic_dispatch+0x70>
80029648:	e3a02001 	mov	r2, #1
8002964c:	e51b3008 	ldr	r3, [fp, #-8]
80029650:	e1a03312 	lsl	r3, r2, r3
80029654:	e1a02003 	mov	r2, r3
80029658:	e51b300c 	ldr	r3, [fp, #-12]
8002965c:	e0033002 	and	r3, r3, r2
80029660:	e3530000 	cmp	r3, #0
80029664:	0a000005 	beq	80029680 <pic_dispatch+0x64>
80029668:	e59f2048 	ldr	r2, [pc, #72]	@ 800296b8 <pic_dispatch+0x9c>
8002966c:	e51b3008 	ldr	r3, [fp, #-8]
80029670:	e7923103 	ldr	r3, [r2, r3, lsl #2]
80029674:	e51b1008 	ldr	r1, [fp, #-8]
80029678:	e51b0010 	ldr	r0, [fp, #-16]
8002967c:	e12fff33 	blx	r3
80029680:	e51b3008 	ldr	r3, [fp, #-8]
80029684:	e2833001 	add	r3, r3, #1
80029688:	e50b3008 	str	r3, [fp, #-8]
8002968c:	e51b3008 	ldr	r3, [fp, #-8]
80029690:	e353001f 	cmp	r3, #31
80029694:	daffffeb 	ble	80029648 <pic_dispatch+0x2c>
80029698:	e59f3014 	ldr	r3, [pc, #20]	@ 800296b4 <pic_dispatch+0x98>
8002969c:	e5933000 	ldr	r3, [r3]
800296a0:	e5933000 	ldr	r3, [r3]
800296a4:	e50b300c 	str	r3, [fp, #-12]
800296a8:	e1a00000 	nop			@ (mov r0, r0)
800296ac:	e24bd004 	sub	sp, fp, #4
800296b0:	e8bd8800 	pop	{fp, pc}
800296b4:	800b0ee0 	.word	0x800b0ee0
800296b8:	800b0ee4 	.word	0x800b0ee4

800296bc <ack_timer>:
800296bc:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
800296c0:	e28db000 	add	fp, sp, #0
800296c4:	e24dd00c 	sub	sp, sp, #12
800296c8:	e59f3020 	ldr	r3, [pc, #32]	@ 800296f0 <ack_timer+0x34>
800296cc:	e50b3008 	str	r3, [fp, #-8]
800296d0:	e51b3008 	ldr	r3, [fp, #-8]
800296d4:	e283300c 	add	r3, r3, #12
800296d8:	e3a02001 	mov	r2, #1
800296dc:	e5832000 	str	r2, [r3]
800296e0:	e1a00000 	nop			@ (mov r0, r0)
800296e4:	e28bd000 	add	sp, fp, #0
800296e8:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
800296ec:	e12fff1e 	bx	lr
800296f0:	901e2000 	.word	0x901e2000

800296f4 <timer_init>:
800296f4:	e92d4800 	push	{fp, lr}
800296f8:	e28db004 	add	fp, sp, #4
800296fc:	e24dd010 	sub	sp, sp, #16
80029700:	e50b0010 	str	r0, [fp, #-16]
80029704:	e59f3050 	ldr	r3, [pc, #80]	@ 8002975c <timer_init+0x68>
80029708:	e50b3008 	str	r3, [fp, #-8]
8002970c:	e59f104c 	ldr	r1, [pc, #76]	@ 80029760 <timer_init+0x6c>
80029710:	e59f004c 	ldr	r0, [pc, #76]	@ 80029764 <timer_init+0x70>
80029714:	ebfff45a 	bl	80026884 <initlock>
80029718:	e51b1010 	ldr	r1, [fp, #-16]
8002971c:	e59f0044 	ldr	r0, [pc, #68]	@ 80029768 <timer_init+0x74>
80029720:	eb000119 	bl	80029b8c <__divsi3>
80029724:	e1a03000 	mov	r3, r0
80029728:	e1a02003 	mov	r2, r3
8002972c:	e51b3008 	ldr	r3, [fp, #-8]
80029730:	e5832000 	str	r2, [r3]
80029734:	e51b3008 	ldr	r3, [fp, #-8]
80029738:	e2833008 	add	r3, r3, #8
8002973c:	e3a020e2 	mov	r2, #226	@ 0xe2
80029740:	e5832000 	str	r2, [r3]
80029744:	e59f1020 	ldr	r1, [pc, #32]	@ 8002976c <timer_init+0x78>
80029748:	e3a00004 	mov	r0, #4
8002974c:	ebffff76 	bl	8002952c <pic_enable>
80029750:	e1a00000 	nop			@ (mov r0, r0)
80029754:	e24bd004 	sub	sp, fp, #4
80029758:	e8bd8800 	pop	{fp, pc}
8002975c:	901e2000 	.word	0x901e2000
80029760:	8002a6cc 	.word	0x8002a6cc
80029764:	800b0f64 	.word	0x800b0f64
80029768:	000f4240 	.word	0x000f4240
8002976c:	80029770 	.word	0x80029770

80029770 <isr_timer>:
80029770:	e92d4800 	push	{fp, lr}
80029774:	e28db004 	add	fp, sp, #4
80029778:	e24dd008 	sub	sp, sp, #8
8002977c:	e50b0008 	str	r0, [fp, #-8]
80029780:	e50b100c 	str	r1, [fp, #-12]
80029784:	e59f0070 	ldr	r0, [pc, #112]	@ 800297fc <isr_timer+0x8c>
80029788:	ebfff44f 	bl	800268cc <acquire>
8002978c:	e59f306c 	ldr	r3, [pc, #108]	@ 80029800 <isr_timer+0x90>
80029790:	e5933000 	ldr	r3, [r3]
80029794:	e2833001 	add	r3, r3, #1
80029798:	e59f2060 	ldr	r2, [pc, #96]	@ 80029800 <isr_timer+0x90>
8002979c:	e5823000 	str	r3, [r2]
800297a0:	e59f0058 	ldr	r0, [pc, #88]	@ 80029800 <isr_timer+0x90>
800297a4:	ebfff2f5 	bl	80026380 <wakeup>
800297a8:	e59f004c 	ldr	r0, [pc, #76]	@ 800297fc <isr_timer+0x8c>
800297ac:	ebfff451 	bl	800268f8 <release>
800297b0:	ebffffc1 	bl	800296bc <ack_timer>
800297b4:	e59f3048 	ldr	r3, [pc, #72]	@ 80029804 <isr_timer+0x94>
800297b8:	e5933000 	ldr	r3, [r3]
800297bc:	e3530000 	cmp	r3, #0
800297c0:	0a00000a 	beq	800297f0 <isr_timer+0x80>
800297c4:	e59f3038 	ldr	r3, [pc, #56]	@ 80029804 <isr_timer+0x94>
800297c8:	e5933000 	ldr	r3, [r3]
800297cc:	e5d3300c 	ldrb	r3, [r3, #12]
800297d0:	e3530004 	cmp	r3, #4
800297d4:	1a000005 	bne	800297f0 <isr_timer+0x80>
800297d8:	e51b3008 	ldr	r3, [fp, #-8]
800297dc:	e593300c 	ldr	r3, [r3, #12]
800297e0:	e203301f 	and	r3, r3, #31
800297e4:	e3530010 	cmp	r3, #16
800297e8:	1a000000 	bne	800297f0 <isr_timer+0x80>
800297ec:	ebfff244 	bl	80026104 <yield>
800297f0:	e1a00000 	nop			@ (mov r0, r0)
800297f4:	e24bd004 	sub	sp, fp, #4
800297f8:	e8bd8800 	pop	{fp, pc}
800297fc:	800b0f64 	.word	0x800b0f64
80029800:	800b0f98 	.word	0x800b0f98
80029804:	800b0e9c 	.word	0x800b0e9c

80029808 <micro_delay>:
80029808:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
8002980c:	e28db000 	add	fp, sp, #0
80029810:	e24dd014 	sub	sp, sp, #20
80029814:	e50b0010 	str	r0, [fp, #-16]
80029818:	e59f3054 	ldr	r3, [pc, #84]	@ 80029874 <micro_delay+0x6c>
8002981c:	e50b3008 	str	r3, [fp, #-8]
80029820:	e51b3008 	ldr	r3, [fp, #-8]
80029824:	e2833008 	add	r3, r3, #8
80029828:	e3a02082 	mov	r2, #130	@ 0x82
8002982c:	e5832000 	str	r2, [r3]
80029830:	e51b2010 	ldr	r2, [fp, #-16]
80029834:	e51b3008 	ldr	r3, [fp, #-8]
80029838:	e5832000 	str	r2, [r3]
8002983c:	e1a00000 	nop			@ (mov r0, r0)
80029840:	e51b3008 	ldr	r3, [fp, #-8]
80029844:	e2833004 	add	r3, r3, #4
80029848:	e5933000 	ldr	r3, [r3]
8002984c:	e3530000 	cmp	r3, #0
80029850:	cafffffa 	bgt	80029840 <micro_delay+0x38>
80029854:	e51b3008 	ldr	r3, [fp, #-8]
80029858:	e2833008 	add	r3, r3, #8
8002985c:	e3a02000 	mov	r2, #0
80029860:	e5832000 	str	r2, [r3]
80029864:	e1a00000 	nop			@ (mov r0, r0)
80029868:	e28bd000 	add	sp, fp, #0
8002986c:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
80029870:	e12fff1e 	bx	lr
80029874:	901e2020 	.word	0x901e2020

80029878 <uart_init>:
80029878:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
8002987c:	e28db000 	add	fp, sp, #0
80029880:	e24dd014 	sub	sp, sp, #20
80029884:	e50b0010 	str	r0, [fp, #-16]
80029888:	e59f20a4 	ldr	r2, [pc, #164]	@ 80029934 <uart_init+0xbc>
8002988c:	e51b3010 	ldr	r3, [fp, #-16]
80029890:	e5823000 	str	r3, [r2]
80029894:	e59f3098 	ldr	r3, [pc, #152]	@ 80029934 <uart_init+0xbc>
80029898:	e5933000 	ldr	r3, [r3]
8002989c:	e2833024 	add	r3, r3, #36	@ 0x24
800298a0:	e3a0204e 	mov	r2, #78	@ 0x4e
800298a4:	e5832000 	str	r2, [r3]
800298a8:	e3a03c96 	mov	r3, #38400	@ 0x9600
800298ac:	e50b3008 	str	r3, [fp, #-8]
800298b0:	e51b3008 	ldr	r3, [fp, #-8]
800298b4:	e2833e96 	add	r3, r3, #2400	@ 0x960
800298b8:	e1a02103 	lsl	r2, r3, #2
800298bc:	e59f3070 	ldr	r3, [pc, #112]	@ 80029934 <uart_init+0xbc>
800298c0:	e5933000 	ldr	r3, [r3]
800298c4:	e2833028 	add	r3, r3, #40	@ 0x28
800298c8:	e59f1068 	ldr	r1, [pc, #104]	@ 80029938 <uart_init+0xc0>
800298cc:	e0821291 	umull	r1, r2, r1, r2
800298d0:	e1a025a2 	lsr	r2, r2, #11
800298d4:	e5832000 	str	r2, [r3]
800298d8:	e59f3054 	ldr	r3, [pc, #84]	@ 80029934 <uart_init+0xbc>
800298dc:	e5933000 	ldr	r3, [r3]
800298e0:	e2833030 	add	r3, r3, #48	@ 0x30
800298e4:	e5933000 	ldr	r3, [r3]
800298e8:	e59f2044 	ldr	r2, [pc, #68]	@ 80029934 <uart_init+0xbc>
800298ec:	e5922000 	ldr	r2, [r2]
800298f0:	e2822030 	add	r2, r2, #48	@ 0x30
800298f4:	e3833c03 	orr	r3, r3, #768	@ 0x300
800298f8:	e3833001 	orr	r3, r3, #1
800298fc:	e5823000 	str	r3, [r2]
80029900:	e59f302c 	ldr	r3, [pc, #44]	@ 80029934 <uart_init+0xbc>
80029904:	e5933000 	ldr	r3, [r3]
80029908:	e283302c 	add	r3, r3, #44	@ 0x2c
8002990c:	e5932000 	ldr	r2, [r3]
80029910:	e59f301c 	ldr	r3, [pc, #28]	@ 80029934 <uart_init+0xbc>
80029914:	e5933000 	ldr	r3, [r3]
80029918:	e283302c 	add	r3, r3, #44	@ 0x2c
8002991c:	e3822010 	orr	r2, r2, #16
80029920:	e5832000 	str	r2, [r3]
80029924:	e1a00000 	nop			@ (mov r0, r0)
80029928:	e28bd000 	add	sp, fp, #0
8002992c:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
80029930:	e12fff1e 	bx	lr
80029934:	800b0f9c 	.word	0x800b0f9c
80029938:	1b4e81b5 	.word	0x1b4e81b5

8002993c <uart_enable_rx>:
8002993c:	e92d4800 	push	{fp, lr}
80029940:	e28db004 	add	fp, sp, #4
80029944:	e59f3020 	ldr	r3, [pc, #32]	@ 8002996c <uart_enable_rx+0x30>
80029948:	e5933000 	ldr	r3, [r3]
8002994c:	e2833038 	add	r3, r3, #56	@ 0x38
80029950:	e3a02010 	mov	r2, #16
80029954:	e5832000 	str	r2, [r3]
80029958:	e59f1010 	ldr	r1, [pc, #16]	@ 80029970 <uart_enable_rx+0x34>
8002995c:	e3a0000c 	mov	r0, #12
80029960:	ebfffef1 	bl	8002952c <pic_enable>
80029964:	e1a00000 	nop			@ (mov r0, r0)
80029968:	e8bd8800 	pop	{fp, pc}
8002996c:	800b0f9c 	.word	0x800b0f9c
80029970:	80029a18 	.word	0x80029a18

80029974 <uartputc>:
80029974:	e92d4800 	push	{fp, lr}
80029978:	e28db004 	add	fp, sp, #4
8002997c:	e24dd008 	sub	sp, sp, #8
80029980:	e50b0008 	str	r0, [fp, #-8]
80029984:	ea000001 	b	80029990 <uartputc+0x1c>
80029988:	e3a0000a 	mov	r0, #10
8002998c:	ebffff9d 	bl	80029808 <micro_delay>
80029990:	e59f3030 	ldr	r3, [pc, #48]	@ 800299c8 <uartputc+0x54>
80029994:	e5933000 	ldr	r3, [r3]
80029998:	e2833018 	add	r3, r3, #24
8002999c:	e5933000 	ldr	r3, [r3]
800299a0:	e2033020 	and	r3, r3, #32
800299a4:	e3530000 	cmp	r3, #0
800299a8:	1afffff6 	bne	80029988 <uartputc+0x14>
800299ac:	e59f3014 	ldr	r3, [pc, #20]	@ 800299c8 <uartputc+0x54>
800299b0:	e5933000 	ldr	r3, [r3]
800299b4:	e51b2008 	ldr	r2, [fp, #-8]
800299b8:	e5832000 	str	r2, [r3]
800299bc:	e1a00000 	nop			@ (mov r0, r0)
800299c0:	e24bd004 	sub	sp, fp, #4
800299c4:	e8bd8800 	pop	{fp, pc}
800299c8:	800b0f9c 	.word	0x800b0f9c

800299cc <uartgetc>:
800299cc:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
800299d0:	e28db000 	add	fp, sp, #0
800299d4:	e59f3038 	ldr	r3, [pc, #56]	@ 80029a14 <uartgetc+0x48>
800299d8:	e5933000 	ldr	r3, [r3]
800299dc:	e2833018 	add	r3, r3, #24
800299e0:	e5933000 	ldr	r3, [r3]
800299e4:	e2033010 	and	r3, r3, #16
800299e8:	e3530000 	cmp	r3, #0
800299ec:	0a000001 	beq	800299f8 <uartgetc+0x2c>
800299f0:	e3e03000 	mvn	r3, #0
800299f4:	ea000002 	b	80029a04 <uartgetc+0x38>
800299f8:	e59f3014 	ldr	r3, [pc, #20]	@ 80029a14 <uartgetc+0x48>
800299fc:	e5933000 	ldr	r3, [r3]
80029a00:	e5933000 	ldr	r3, [r3]
80029a04:	e1a00003 	mov	r0, r3
80029a08:	e28bd000 	add	sp, fp, #0
80029a0c:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
80029a10:	e12fff1e 	bx	lr
80029a14:	800b0f9c 	.word	0x800b0f9c

80029a18 <isr_uart>:
80029a18:	e92d4800 	push	{fp, lr}
80029a1c:	e28db004 	add	fp, sp, #4
80029a20:	e24dd008 	sub	sp, sp, #8
80029a24:	e50b0008 	str	r0, [fp, #-8]
80029a28:	e50b100c 	str	r1, [fp, #-12]
80029a2c:	e59f303c 	ldr	r3, [pc, #60]	@ 80029a70 <isr_uart+0x58>
80029a30:	e5933000 	ldr	r3, [r3]
80029a34:	e2833040 	add	r3, r3, #64	@ 0x40
80029a38:	e5933000 	ldr	r3, [r3]
80029a3c:	e2033010 	and	r3, r3, #16
80029a40:	e3530000 	cmp	r3, #0
80029a44:	0a000001 	beq	80029a50 <isr_uart+0x38>
80029a48:	e59f0024 	ldr	r0, [pc, #36]	@ 80029a74 <isr_uart+0x5c>
80029a4c:	ebffe098 	bl	80021cb4 <consoleintr>
80029a50:	e59f3018 	ldr	r3, [pc, #24]	@ 80029a70 <isr_uart+0x58>
80029a54:	e5933000 	ldr	r3, [r3]
80029a58:	e2833044 	add	r3, r3, #68	@ 0x44
80029a5c:	e3a02030 	mov	r2, #48	@ 0x30
80029a60:	e5832000 	str	r2, [r3]
80029a64:	e1a00000 	nop			@ (mov r0, r0)
80029a68:	e24bd004 	sub	sp, fp, #4
80029a6c:	e8bd8800 	pop	{fp, pc}
80029a70:	800b0f9c 	.word	0x800b0f9c
80029a74:	800299cc 	.word	0x800299cc

80029a78 <__udivsi3>:
80029a78:	e2512001 	subs	r2, r1, #1
80029a7c:	012fff1e 	bxeq	lr
80029a80:	3a000036 	bcc	80029b60 <__udivsi3+0xe8>
80029a84:	e1500001 	cmp	r0, r1
80029a88:	9a000022 	bls	80029b18 <__udivsi3+0xa0>
80029a8c:	e1110002 	tst	r1, r2
80029a90:	0a000023 	beq	80029b24 <__udivsi3+0xac>
80029a94:	e311020e 	tst	r1, #-536870912	@ 0xe0000000
80029a98:	01a01181 	lsleq	r1, r1, #3
80029a9c:	03a03008 	moveq	r3, #8
80029aa0:	13a03001 	movne	r3, #1
80029aa4:	e3510201 	cmp	r1, #268435456	@ 0x10000000
80029aa8:	31510000 	cmpcc	r1, r0
80029aac:	31a01201 	lslcc	r1, r1, #4
80029ab0:	31a03203 	lslcc	r3, r3, #4
80029ab4:	3afffffa 	bcc	80029aa4 <__udivsi3+0x2c>
80029ab8:	e3510102 	cmp	r1, #-2147483648	@ 0x80000000
80029abc:	31510000 	cmpcc	r1, r0
80029ac0:	31a01081 	lslcc	r1, r1, #1
80029ac4:	31a03083 	lslcc	r3, r3, #1
80029ac8:	3afffffa 	bcc	80029ab8 <__udivsi3+0x40>
80029acc:	e3a02000 	mov	r2, #0
80029ad0:	e1500001 	cmp	r0, r1
80029ad4:	20400001 	subcs	r0, r0, r1
80029ad8:	21822003 	orrcs	r2, r2, r3
80029adc:	e15000a1 	cmp	r0, r1, lsr #1
80029ae0:	204000a1 	subcs	r0, r0, r1, lsr #1
80029ae4:	218220a3 	orrcs	r2, r2, r3, lsr #1
80029ae8:	e1500121 	cmp	r0, r1, lsr #2
80029aec:	20400121 	subcs	r0, r0, r1, lsr #2
80029af0:	21822123 	orrcs	r2, r2, r3, lsr #2
80029af4:	e15001a1 	cmp	r0, r1, lsr #3
80029af8:	204001a1 	subcs	r0, r0, r1, lsr #3
80029afc:	218221a3 	orrcs	r2, r2, r3, lsr #3
80029b00:	e3500000 	cmp	r0, #0
80029b04:	11b03223 	lsrsne	r3, r3, #4
80029b08:	11a01221 	lsrne	r1, r1, #4
80029b0c:	1affffef 	bne	80029ad0 <__udivsi3+0x58>
80029b10:	e1a00002 	mov	r0, r2
80029b14:	e12fff1e 	bx	lr
80029b18:	03a00001 	moveq	r0, #1
80029b1c:	13a00000 	movne	r0, #0
80029b20:	e12fff1e 	bx	lr
80029b24:	e3510801 	cmp	r1, #65536	@ 0x10000
80029b28:	21a01821 	lsrcs	r1, r1, #16
80029b2c:	23a02010 	movcs	r2, #16
80029b30:	33a02000 	movcc	r2, #0
80029b34:	e3510c01 	cmp	r1, #256	@ 0x100
80029b38:	21a01421 	lsrcs	r1, r1, #8
80029b3c:	22822008 	addcs	r2, r2, #8
80029b40:	e3510010 	cmp	r1, #16
80029b44:	21a01221 	lsrcs	r1, r1, #4
80029b48:	22822004 	addcs	r2, r2, #4
80029b4c:	e3510004 	cmp	r1, #4
80029b50:	82822003 	addhi	r2, r2, #3
80029b54:	908220a1 	addls	r2, r2, r1, lsr #1
80029b58:	e1a00230 	lsr	r0, r0, r2
80029b5c:	e12fff1e 	bx	lr
80029b60:	e3500000 	cmp	r0, #0
80029b64:	13e00000 	mvnne	r0, #0
80029b68:	ea000059 	b	80029cd4 <__aeabi_idiv0>

80029b6c <__aeabi_uidivmod>:
80029b6c:	e3510000 	cmp	r1, #0
80029b70:	0afffffa 	beq	80029b60 <__udivsi3+0xe8>
80029b74:	e92d4003 	push	{r0, r1, lr}
80029b78:	ebffffbe 	bl	80029a78 <__udivsi3>
80029b7c:	e8bd4006 	pop	{r1, r2, lr}
80029b80:	e0030092 	mul	r3, r2, r0
80029b84:	e0411003 	sub	r1, r1, r3
80029b88:	e12fff1e 	bx	lr

80029b8c <__divsi3>:
80029b8c:	e3510000 	cmp	r1, #0
80029b90:	0a000043 	beq	80029ca4 <.divsi3_skip_div0_test+0x110>

80029b94 <.divsi3_skip_div0_test>:
80029b94:	e020c001 	eor	ip, r0, r1
80029b98:	42611000 	rsbmi	r1, r1, #0
80029b9c:	e2512001 	subs	r2, r1, #1
80029ba0:	0a000027 	beq	80029c44 <.divsi3_skip_div0_test+0xb0>
80029ba4:	e1b03000 	movs	r3, r0
80029ba8:	42603000 	rsbmi	r3, r0, #0
80029bac:	e1530001 	cmp	r3, r1
80029bb0:	9a000026 	bls	80029c50 <.divsi3_skip_div0_test+0xbc>
80029bb4:	e1110002 	tst	r1, r2
80029bb8:	0a000028 	beq	80029c60 <.divsi3_skip_div0_test+0xcc>
80029bbc:	e311020e 	tst	r1, #-536870912	@ 0xe0000000
80029bc0:	01a01181 	lsleq	r1, r1, #3
80029bc4:	03a02008 	moveq	r2, #8
80029bc8:	13a02001 	movne	r2, #1
80029bcc:	e3510201 	cmp	r1, #268435456	@ 0x10000000
80029bd0:	31510003 	cmpcc	r1, r3
80029bd4:	31a01201 	lslcc	r1, r1, #4
80029bd8:	31a02202 	lslcc	r2, r2, #4
80029bdc:	3afffffa 	bcc	80029bcc <.divsi3_skip_div0_test+0x38>
80029be0:	e3510102 	cmp	r1, #-2147483648	@ 0x80000000
80029be4:	31510003 	cmpcc	r1, r3
80029be8:	31a01081 	lslcc	r1, r1, #1
80029bec:	31a02082 	lslcc	r2, r2, #1
80029bf0:	3afffffa 	bcc	80029be0 <.divsi3_skip_div0_test+0x4c>
80029bf4:	e3a00000 	mov	r0, #0
80029bf8:	e1530001 	cmp	r3, r1
80029bfc:	20433001 	subcs	r3, r3, r1
80029c00:	21800002 	orrcs	r0, r0, r2
80029c04:	e15300a1 	cmp	r3, r1, lsr #1
80029c08:	204330a1 	subcs	r3, r3, r1, lsr #1
80029c0c:	218000a2 	orrcs	r0, r0, r2, lsr #1
80029c10:	e1530121 	cmp	r3, r1, lsr #2
80029c14:	20433121 	subcs	r3, r3, r1, lsr #2
80029c18:	21800122 	orrcs	r0, r0, r2, lsr #2
80029c1c:	e15301a1 	cmp	r3, r1, lsr #3
80029c20:	204331a1 	subcs	r3, r3, r1, lsr #3
80029c24:	218001a2 	orrcs	r0, r0, r2, lsr #3
80029c28:	e3530000 	cmp	r3, #0
80029c2c:	11b02222 	lsrsne	r2, r2, #4
80029c30:	11a01221 	lsrne	r1, r1, #4
80029c34:	1affffef 	bne	80029bf8 <.divsi3_skip_div0_test+0x64>
80029c38:	e35c0000 	cmp	ip, #0
80029c3c:	42600000 	rsbmi	r0, r0, #0
80029c40:	e12fff1e 	bx	lr
80029c44:	e13c0000 	teq	ip, r0
80029c48:	42600000 	rsbmi	r0, r0, #0
80029c4c:	e12fff1e 	bx	lr
80029c50:	33a00000 	movcc	r0, #0
80029c54:	01a00fcc 	asreq	r0, ip, #31
80029c58:	03800001 	orreq	r0, r0, #1
80029c5c:	e12fff1e 	bx	lr
80029c60:	e3510801 	cmp	r1, #65536	@ 0x10000
80029c64:	21a01821 	lsrcs	r1, r1, #16
80029c68:	23a02010 	movcs	r2, #16
80029c6c:	33a02000 	movcc	r2, #0
80029c70:	e3510c01 	cmp	r1, #256	@ 0x100
80029c74:	21a01421 	lsrcs	r1, r1, #8
80029c78:	22822008 	addcs	r2, r2, #8
80029c7c:	e3510010 	cmp	r1, #16
80029c80:	21a01221 	lsrcs	r1, r1, #4
80029c84:	22822004 	addcs	r2, r2, #4
80029c88:	e3510004 	cmp	r1, #4
80029c8c:	82822003 	addhi	r2, r2, #3
80029c90:	908220a1 	addls	r2, r2, r1, lsr #1
80029c94:	e35c0000 	cmp	ip, #0
80029c98:	e1a00233 	lsr	r0, r3, r2
80029c9c:	42600000 	rsbmi	r0, r0, #0
80029ca0:	e12fff1e 	bx	lr
80029ca4:	e3500000 	cmp	r0, #0
80029ca8:	c3e00102 	mvngt	r0, #-2147483648	@ 0x80000000
80029cac:	b3a00102 	movlt	r0, #-2147483648	@ 0x80000000
80029cb0:	ea000007 	b	80029cd4 <__aeabi_idiv0>

80029cb4 <__aeabi_idivmod>:
80029cb4:	e3510000 	cmp	r1, #0
80029cb8:	0afffff9 	beq	80029ca4 <.divsi3_skip_div0_test+0x110>
80029cbc:	e92d4003 	push	{r0, r1, lr}
80029cc0:	ebffffb3 	bl	80029b94 <.divsi3_skip_div0_test>
80029cc4:	e8bd4006 	pop	{r1, r2, lr}
80029cc8:	e0030092 	mul	r3, r2, r0
80029ccc:	e0411003 	sub	r1, r1, r3
80029cd0:	e12fff1e 	bx	lr

80029cd4 <__aeabi_idiv0>:
80029cd4:	e12fff1e 	bx	lr
