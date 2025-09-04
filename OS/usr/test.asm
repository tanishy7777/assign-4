
_test:     file format elf32-littlearm


Disassembly of section .text:

00000000 <main>:
       0:	e92d4810 	push	{r4, fp, lr}
       4:	e28db008 	add	fp, sp, #8
       8:	e24dde53 	sub	sp, sp, #1328	@ 0x530
       c:	e24dd004 	sub	sp, sp, #4
      10:	e50b0528 	str	r0, [fp, #-1320]	@ 0xfffffad8
      14:	e50b152c 	str	r1, [fp, #-1324]	@ 0xfffffad4
      18:	e3a0002a 	mov	r0, #42	@ 0x2a
      1c:	eb0002c9 	bl	b48 <srand>
      20:	eb000202 	bl	830 <fork>
      24:	e50b001c 	str	r0, [fp, #-28]	@ 0xffffffe4
      28:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
      2c:	e3530000 	cmp	r3, #0
      30:	1a000004 	bne	48 <main+0x48>
      34:	e59f12f8 	ldr	r1, [pc, #760]	@ 334 <main+0x334>
      38:	e3a00001 	mov	r0, #1
      3c:	eb000338 	bl	d24 <printf>
      40:	e1a00000 	nop			@ (mov r0, r0)
      44:	eafffffd 	b	40 <main+0x40>
      48:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
      4c:	e3530000 	cmp	r3, #0
      50:	aa000003 	bge	64 <main+0x64>
      54:	e59f12dc 	ldr	r1, [pc, #732]	@ 338 <main+0x338>
      58:	e3a00001 	mov	r0, #1
      5c:	eb000330 	bl	d24 <printf>
      60:	eb0001fb 	bl	854 <exit>
      64:	e51b101c 	ldr	r1, [fp, #-28]	@ 0xffffffe4
      68:	e3a00010 	mov	r0, #16
      6c:	eb0002be 	bl	b6c <setticket>
      70:	eb0001ee 	bl	830 <fork>
      74:	e50b0020 	str	r0, [fp, #-32]	@ 0xffffffe0
      78:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
      7c:	e3530000 	cmp	r3, #0
      80:	1a000004 	bne	98 <main+0x98>
      84:	e59f12b0 	ldr	r1, [pc, #688]	@ 33c <main+0x33c>
      88:	e3a00001 	mov	r0, #1
      8c:	eb000324 	bl	d24 <printf>
      90:	e1a00000 	nop			@ (mov r0, r0)
      94:	eafffffd 	b	90 <main+0x90>
      98:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
      9c:	e3530000 	cmp	r3, #0
      a0:	aa000003 	bge	b4 <main+0xb4>
      a4:	e59f128c 	ldr	r1, [pc, #652]	@ 338 <main+0x338>
      a8:	e3a00001 	mov	r0, #1
      ac:	eb00031c 	bl	d24 <printf>
      b0:	eb0001e7 	bl	854 <exit>
      b4:	e51b1020 	ldr	r1, [fp, #-32]	@ 0xffffffe0
      b8:	e3a00004 	mov	r0, #4
      bc:	eb0002aa 	bl	b6c <setticket>
      c0:	e3a00064 	mov	r0, #100	@ 0x64
      c4:	eb000284 	bl	adc <sleep>
      c8:	e24b3e51 	sub	r3, fp, #1296	@ 0x510
      cc:	e243300c 	sub	r3, r3, #12
      d0:	e2433008 	sub	r3, r3, #8
      d4:	e1a00003 	mov	r0, r3
      d8:	eb0002ac 	bl	b90 <getpinfo>
      dc:	e1a03000 	mov	r3, r0
      e0:	e3530000 	cmp	r3, #0
      e4:	aa000003 	bge	f8 <main+0xf8>
      e8:	e59f1250 	ldr	r1, [pc, #592]	@ 340 <main+0x340>
      ec:	e3a00001 	mov	r0, #1
      f0:	eb00030b 	bl	d24 <printf>
      f4:	eb0001d6 	bl	854 <exit>
      f8:	e3a03000 	mov	r3, #0
      fc:	e50b3010 	str	r3, [fp, #-16]
     100:	e3a03000 	mov	r3, #0
     104:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     108:	e59f1234 	ldr	r1, [pc, #564]	@ 344 <main+0x344>
     10c:	e3a00001 	mov	r0, #1
     110:	eb000303 	bl	d24 <printf>
     114:	e3a03000 	mov	r3, #0
     118:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     11c:	ea000050 	b	264 <main+0x264>
     120:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     124:	e1a03103 	lsl	r3, r3, #2
     128:	e243300c 	sub	r3, r3, #12
     12c:	e083300b 	add	r3, r3, fp
     130:	e5133518 	ldr	r3, [r3, #-1304]	@ 0xfffffae8
     134:	e3530000 	cmp	r3, #0
     138:	0a000045 	beq	254 <main+0x254>
     13c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     140:	e2833040 	add	r3, r3, #64	@ 0x40
     144:	e1a03103 	lsl	r3, r3, #2
     148:	e243300c 	sub	r3, r3, #12
     14c:	e083300b 	add	r3, r3, fp
     150:	e5133518 	ldr	r3, [r3, #-1304]	@ 0xfffffae8
     154:	e51b201c 	ldr	r2, [fp, #-28]	@ 0xffffffe4
     158:	e1520003 	cmp	r2, r3
     15c:	1a000006 	bne	17c <main+0x17c>
     160:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     164:	e28330c0 	add	r3, r3, #192	@ 0xc0
     168:	e1a03103 	lsl	r3, r3, #2
     16c:	e243300c 	sub	r3, r3, #12
     170:	e083300b 	add	r3, r3, fp
     174:	e5133518 	ldr	r3, [r3, #-1304]	@ 0xfffffae8
     178:	e50b3010 	str	r3, [fp, #-16]
     17c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     180:	e2833040 	add	r3, r3, #64	@ 0x40
     184:	e1a03103 	lsl	r3, r3, #2
     188:	e243300c 	sub	r3, r3, #12
     18c:	e083300b 	add	r3, r3, fp
     190:	e5133518 	ldr	r3, [r3, #-1304]	@ 0xfffffae8
     194:	e51b2020 	ldr	r2, [fp, #-32]	@ 0xffffffe0
     198:	e1520003 	cmp	r2, r3
     19c:	1a000006 	bne	1bc <main+0x1bc>
     1a0:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     1a4:	e28330c0 	add	r3, r3, #192	@ 0xc0
     1a8:	e1a03103 	lsl	r3, r3, #2
     1ac:	e243300c 	sub	r3, r3, #12
     1b0:	e083300b 	add	r3, r3, fp
     1b4:	e5133518 	ldr	r3, [r3, #-1304]	@ 0xfffffae8
     1b8:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     1bc:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     1c0:	e1a03103 	lsl	r3, r3, #2
     1c4:	e243300c 	sub	r3, r3, #12
     1c8:	e083300b 	add	r3, r3, fp
     1cc:	e5130518 	ldr	r0, [r3, #-1304]	@ 0xfffffae8
     1d0:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     1d4:	e2833040 	add	r3, r3, #64	@ 0x40
     1d8:	e1a03103 	lsl	r3, r3, #2
     1dc:	e243300c 	sub	r3, r3, #12
     1e0:	e083300b 	add	r3, r3, fp
     1e4:	e513c518 	ldr	ip, [r3, #-1304]	@ 0xfffffae8
     1e8:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     1ec:	e2833080 	add	r3, r3, #128	@ 0x80
     1f0:	e1a03103 	lsl	r3, r3, #2
     1f4:	e243300c 	sub	r3, r3, #12
     1f8:	e083300b 	add	r3, r3, fp
     1fc:	e5132518 	ldr	r2, [r3, #-1304]	@ 0xfffffae8
     200:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     204:	e28330c0 	add	r3, r3, #192	@ 0xc0
     208:	e1a03103 	lsl	r3, r3, #2
     20c:	e243300c 	sub	r3, r3, #12
     210:	e083300b 	add	r3, r3, fp
     214:	e5131518 	ldr	r1, [r3, #-1304]	@ 0xfffffae8
     218:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     21c:	e2833c01 	add	r3, r3, #256	@ 0x100
     220:	e1a03103 	lsl	r3, r3, #2
     224:	e243300c 	sub	r3, r3, #12
     228:	e083300b 	add	r3, r3, fp
     22c:	e5133518 	ldr	r3, [r3, #-1304]	@ 0xfffffae8
     230:	e58d3008 	str	r3, [sp, #8]
     234:	e58d1004 	str	r1, [sp, #4]
     238:	e58d2000 	str	r2, [sp]
     23c:	e1a0300c 	mov	r3, ip
     240:	e1a02000 	mov	r2, r0
     244:	e59f10fc 	ldr	r1, [pc, #252]	@ 348 <main+0x348>
     248:	e3a00001 	mov	r0, #1
     24c:	eb0002b4 	bl	d24 <printf>
     250:	ea000000 	b	258 <main+0x258>
     254:	e1a00000 	nop			@ (mov r0, r0)
     258:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     25c:	e2833001 	add	r3, r3, #1
     260:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     264:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     268:	e353003f 	cmp	r3, #63	@ 0x3f
     26c:	daffffab 	ble	120 <main+0x120>
     270:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
     274:	e3530000 	cmp	r3, #0
     278:	da000023 	ble	30c <main+0x30c>
     27c:	e51b0010 	ldr	r0, [fp, #-16]
     280:	eb000530 	bl	1748 <__aeabi_i2f>
     284:	e1a04000 	mov	r4, r0
     288:	e51b0014 	ldr	r0, [fp, #-20]	@ 0xffffffec
     28c:	eb00052d 	bl	1748 <__aeabi_i2f>
     290:	e1a03000 	mov	r3, r0
     294:	e1a01003 	mov	r1, r3
     298:	e1a00004 	mov	r0, r4
     29c:	eb0005c6 	bl	19bc <__aeabi_fdiv>
     2a0:	e1a03000 	mov	r3, r0
     2a4:	e50b3024 	str	r3, [fp, #-36]	@ 0xffffffdc
     2a8:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     2ac:	eb00061a 	bl	1b1c <__aeabi_f2iz>
     2b0:	e1a04000 	mov	r4, r0
     2b4:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     2b8:	eb000617 	bl	1b1c <__aeabi_f2iz>
     2bc:	e1a03000 	mov	r3, r0
     2c0:	e1a00003 	mov	r0, r3
     2c4:	eb00051f 	bl	1748 <__aeabi_i2f>
     2c8:	e1a03000 	mov	r3, r0
     2cc:	e1a01003 	mov	r1, r3
     2d0:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     2d4:	eb0004a9 	bl	1580 <__aeabi_fsub>
     2d8:	e1a03000 	mov	r3, r0
     2dc:	e59f1068 	ldr	r1, [pc, #104]	@ 34c <main+0x34c>
     2e0:	e1a00003 	mov	r0, r3
     2e4:	eb00054e 	bl	1824 <__aeabi_fmul>
     2e8:	e1a03000 	mov	r3, r0
     2ec:	e1a00003 	mov	r0, r3
     2f0:	eb000609 	bl	1b1c <__aeabi_f2iz>
     2f4:	e1a03000 	mov	r3, r0
     2f8:	e1a02004 	mov	r2, r4
     2fc:	e59f104c 	ldr	r1, [pc, #76]	@ 350 <main+0x350>
     300:	e3a00001 	mov	r0, #1
     304:	eb000286 	bl	d24 <printf>
     308:	ea000002 	b	318 <main+0x318>
     30c:	e59f1040 	ldr	r1, [pc, #64]	@ 354 <main+0x354>
     310:	e3a00001 	mov	r0, #1
     314:	eb000282 	bl	d24 <printf>
     318:	e51b001c 	ldr	r0, [fp, #-28]	@ 0xffffffe4
     31c:	eb000182 	bl	92c <kill>
     320:	e51b0020 	ldr	r0, [fp, #-32]	@ 0xffffffe0
     324:	eb000180 	bl	92c <kill>
     328:	eb000152 	bl	878 <wait>
     32c:	eb000151 	bl	878 <wait>
     330:	eb000147 	bl	854 <exit>
     334:	00001b78 	.word	0x00001b78
     338:	00001b8c 	.word	0x00001b8c
     33c:	00001b9c 	.word	0x00001b9c
     340:	00001bb0 	.word	0x00001bb0
     344:	00001bc4 	.word	0x00001bc4
     348:	00001bf0 	.word	0x00001bf0
     34c:	42c80000 	.word	0x42c80000
     350:	00001c00 	.word	0x00001c00
     354:	00001c2c 	.word	0x00001c2c

00000358 <strcpy>:
     358:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     35c:	e28db000 	add	fp, sp, #0
     360:	e24dd014 	sub	sp, sp, #20
     364:	e50b0010 	str	r0, [fp, #-16]
     368:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
     36c:	e51b3010 	ldr	r3, [fp, #-16]
     370:	e50b3008 	str	r3, [fp, #-8]
     374:	e1a00000 	nop			@ (mov r0, r0)
     378:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
     37c:	e2823001 	add	r3, r2, #1
     380:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     384:	e51b3010 	ldr	r3, [fp, #-16]
     388:	e2831001 	add	r1, r3, #1
     38c:	e50b1010 	str	r1, [fp, #-16]
     390:	e5d22000 	ldrb	r2, [r2]
     394:	e5c32000 	strb	r2, [r3]
     398:	e5d33000 	ldrb	r3, [r3]
     39c:	e3530000 	cmp	r3, #0
     3a0:	1afffff4 	bne	378 <strcpy+0x20>
     3a4:	e51b3008 	ldr	r3, [fp, #-8]
     3a8:	e1a00003 	mov	r0, r3
     3ac:	e28bd000 	add	sp, fp, #0
     3b0:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     3b4:	e12fff1e 	bx	lr

000003b8 <strcmp>:
     3b8:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     3bc:	e28db000 	add	fp, sp, #0
     3c0:	e24dd00c 	sub	sp, sp, #12
     3c4:	e50b0008 	str	r0, [fp, #-8]
     3c8:	e50b100c 	str	r1, [fp, #-12]
     3cc:	ea000005 	b	3e8 <strcmp+0x30>
     3d0:	e51b3008 	ldr	r3, [fp, #-8]
     3d4:	e2833001 	add	r3, r3, #1
     3d8:	e50b3008 	str	r3, [fp, #-8]
     3dc:	e51b300c 	ldr	r3, [fp, #-12]
     3e0:	e2833001 	add	r3, r3, #1
     3e4:	e50b300c 	str	r3, [fp, #-12]
     3e8:	e51b3008 	ldr	r3, [fp, #-8]
     3ec:	e5d33000 	ldrb	r3, [r3]
     3f0:	e3530000 	cmp	r3, #0
     3f4:	0a000005 	beq	410 <strcmp+0x58>
     3f8:	e51b3008 	ldr	r3, [fp, #-8]
     3fc:	e5d32000 	ldrb	r2, [r3]
     400:	e51b300c 	ldr	r3, [fp, #-12]
     404:	e5d33000 	ldrb	r3, [r3]
     408:	e1520003 	cmp	r2, r3
     40c:	0affffef 	beq	3d0 <strcmp+0x18>
     410:	e51b3008 	ldr	r3, [fp, #-8]
     414:	e5d33000 	ldrb	r3, [r3]
     418:	e1a02003 	mov	r2, r3
     41c:	e51b300c 	ldr	r3, [fp, #-12]
     420:	e5d33000 	ldrb	r3, [r3]
     424:	e0423003 	sub	r3, r2, r3
     428:	e1a00003 	mov	r0, r3
     42c:	e28bd000 	add	sp, fp, #0
     430:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     434:	e12fff1e 	bx	lr

00000438 <strlen>:
     438:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     43c:	e28db000 	add	fp, sp, #0
     440:	e24dd014 	sub	sp, sp, #20
     444:	e50b0010 	str	r0, [fp, #-16]
     448:	e3a03000 	mov	r3, #0
     44c:	e50b3008 	str	r3, [fp, #-8]
     450:	ea000002 	b	460 <strlen+0x28>
     454:	e51b3008 	ldr	r3, [fp, #-8]
     458:	e2833001 	add	r3, r3, #1
     45c:	e50b3008 	str	r3, [fp, #-8]
     460:	e51b3008 	ldr	r3, [fp, #-8]
     464:	e51b2010 	ldr	r2, [fp, #-16]
     468:	e0823003 	add	r3, r2, r3
     46c:	e5d33000 	ldrb	r3, [r3]
     470:	e3530000 	cmp	r3, #0
     474:	1afffff6 	bne	454 <strlen+0x1c>
     478:	e51b3008 	ldr	r3, [fp, #-8]
     47c:	e1a00003 	mov	r0, r3
     480:	e28bd000 	add	sp, fp, #0
     484:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     488:	e12fff1e 	bx	lr

0000048c <memset>:
     48c:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     490:	e28db000 	add	fp, sp, #0
     494:	e24dd024 	sub	sp, sp, #36	@ 0x24
     498:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
     49c:	e50b101c 	str	r1, [fp, #-28]	@ 0xffffffe4
     4a0:	e50b2020 	str	r2, [fp, #-32]	@ 0xffffffe0
     4a4:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     4a8:	e50b3008 	str	r3, [fp, #-8]
     4ac:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     4b0:	e54b300d 	strb	r3, [fp, #-13]
     4b4:	e55b200d 	ldrb	r2, [fp, #-13]
     4b8:	e1a03002 	mov	r3, r2
     4bc:	e1a03403 	lsl	r3, r3, #8
     4c0:	e0833002 	add	r3, r3, r2
     4c4:	e1a03803 	lsl	r3, r3, #16
     4c8:	e1a02003 	mov	r2, r3
     4cc:	e55b300d 	ldrb	r3, [fp, #-13]
     4d0:	e1a03403 	lsl	r3, r3, #8
     4d4:	e1822003 	orr	r2, r2, r3
     4d8:	e55b300d 	ldrb	r3, [fp, #-13]
     4dc:	e1823003 	orr	r3, r2, r3
     4e0:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     4e4:	ea000008 	b	50c <memset+0x80>
     4e8:	e51b3008 	ldr	r3, [fp, #-8]
     4ec:	e55b200d 	ldrb	r2, [fp, #-13]
     4f0:	e5c32000 	strb	r2, [r3]
     4f4:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     4f8:	e2433001 	sub	r3, r3, #1
     4fc:	e50b3020 	str	r3, [fp, #-32]	@ 0xffffffe0
     500:	e51b3008 	ldr	r3, [fp, #-8]
     504:	e2833001 	add	r3, r3, #1
     508:	e50b3008 	str	r3, [fp, #-8]
     50c:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     510:	e3530000 	cmp	r3, #0
     514:	0a000003 	beq	528 <memset+0x9c>
     518:	e51b3008 	ldr	r3, [fp, #-8]
     51c:	e2033003 	and	r3, r3, #3
     520:	e3530000 	cmp	r3, #0
     524:	1affffef 	bne	4e8 <memset+0x5c>
     528:	e51b3008 	ldr	r3, [fp, #-8]
     52c:	e50b300c 	str	r3, [fp, #-12]
     530:	ea000008 	b	558 <memset+0xcc>
     534:	e51b300c 	ldr	r3, [fp, #-12]
     538:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
     53c:	e5832000 	str	r2, [r3]
     540:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     544:	e2433004 	sub	r3, r3, #4
     548:	e50b3020 	str	r3, [fp, #-32]	@ 0xffffffe0
     54c:	e51b300c 	ldr	r3, [fp, #-12]
     550:	e2833004 	add	r3, r3, #4
     554:	e50b300c 	str	r3, [fp, #-12]
     558:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     55c:	e3530003 	cmp	r3, #3
     560:	8afffff3 	bhi	534 <memset+0xa8>
     564:	e51b300c 	ldr	r3, [fp, #-12]
     568:	e50b3008 	str	r3, [fp, #-8]
     56c:	ea000008 	b	594 <memset+0x108>
     570:	e51b3008 	ldr	r3, [fp, #-8]
     574:	e55b200d 	ldrb	r2, [fp, #-13]
     578:	e5c32000 	strb	r2, [r3]
     57c:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     580:	e2433001 	sub	r3, r3, #1
     584:	e50b3020 	str	r3, [fp, #-32]	@ 0xffffffe0
     588:	e51b3008 	ldr	r3, [fp, #-8]
     58c:	e2833001 	add	r3, r3, #1
     590:	e50b3008 	str	r3, [fp, #-8]
     594:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     598:	e3530000 	cmp	r3, #0
     59c:	1afffff3 	bne	570 <memset+0xe4>
     5a0:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     5a4:	e1a00003 	mov	r0, r3
     5a8:	e28bd000 	add	sp, fp, #0
     5ac:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     5b0:	e12fff1e 	bx	lr

000005b4 <strchr>:
     5b4:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     5b8:	e28db000 	add	fp, sp, #0
     5bc:	e24dd00c 	sub	sp, sp, #12
     5c0:	e50b0008 	str	r0, [fp, #-8]
     5c4:	e1a03001 	mov	r3, r1
     5c8:	e54b3009 	strb	r3, [fp, #-9]
     5cc:	ea000009 	b	5f8 <strchr+0x44>
     5d0:	e51b3008 	ldr	r3, [fp, #-8]
     5d4:	e5d33000 	ldrb	r3, [r3]
     5d8:	e55b2009 	ldrb	r2, [fp, #-9]
     5dc:	e1520003 	cmp	r2, r3
     5e0:	1a000001 	bne	5ec <strchr+0x38>
     5e4:	e51b3008 	ldr	r3, [fp, #-8]
     5e8:	ea000007 	b	60c <strchr+0x58>
     5ec:	e51b3008 	ldr	r3, [fp, #-8]
     5f0:	e2833001 	add	r3, r3, #1
     5f4:	e50b3008 	str	r3, [fp, #-8]
     5f8:	e51b3008 	ldr	r3, [fp, #-8]
     5fc:	e5d33000 	ldrb	r3, [r3]
     600:	e3530000 	cmp	r3, #0
     604:	1afffff1 	bne	5d0 <strchr+0x1c>
     608:	e3a03000 	mov	r3, #0
     60c:	e1a00003 	mov	r0, r3
     610:	e28bd000 	add	sp, fp, #0
     614:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     618:	e12fff1e 	bx	lr

0000061c <gets>:
     61c:	e92d4800 	push	{fp, lr}
     620:	e28db004 	add	fp, sp, #4
     624:	e24dd018 	sub	sp, sp, #24
     628:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
     62c:	e50b101c 	str	r1, [fp, #-28]	@ 0xffffffe4
     630:	e3a03000 	mov	r3, #0
     634:	e50b3008 	str	r3, [fp, #-8]
     638:	ea000016 	b	698 <gets+0x7c>
     63c:	e24b300d 	sub	r3, fp, #13
     640:	e3a02001 	mov	r2, #1
     644:	e1a01003 	mov	r1, r3
     648:	e3a00000 	mov	r0, #0
     64c:	eb00009b 	bl	8c0 <read>
     650:	e50b000c 	str	r0, [fp, #-12]
     654:	e51b300c 	ldr	r3, [fp, #-12]
     658:	e3530000 	cmp	r3, #0
     65c:	da000013 	ble	6b0 <gets+0x94>
     660:	e51b3008 	ldr	r3, [fp, #-8]
     664:	e2832001 	add	r2, r3, #1
     668:	e50b2008 	str	r2, [fp, #-8]
     66c:	e1a02003 	mov	r2, r3
     670:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     674:	e0833002 	add	r3, r3, r2
     678:	e55b200d 	ldrb	r2, [fp, #-13]
     67c:	e5c32000 	strb	r2, [r3]
     680:	e55b300d 	ldrb	r3, [fp, #-13]
     684:	e353000a 	cmp	r3, #10
     688:	0a000009 	beq	6b4 <gets+0x98>
     68c:	e55b300d 	ldrb	r3, [fp, #-13]
     690:	e353000d 	cmp	r3, #13
     694:	0a000006 	beq	6b4 <gets+0x98>
     698:	e51b3008 	ldr	r3, [fp, #-8]
     69c:	e2833001 	add	r3, r3, #1
     6a0:	e51b201c 	ldr	r2, [fp, #-28]	@ 0xffffffe4
     6a4:	e1520003 	cmp	r2, r3
     6a8:	caffffe3 	bgt	63c <gets+0x20>
     6ac:	ea000000 	b	6b4 <gets+0x98>
     6b0:	e1a00000 	nop			@ (mov r0, r0)
     6b4:	e51b3008 	ldr	r3, [fp, #-8]
     6b8:	e51b2018 	ldr	r2, [fp, #-24]	@ 0xffffffe8
     6bc:	e0823003 	add	r3, r2, r3
     6c0:	e3a02000 	mov	r2, #0
     6c4:	e5c32000 	strb	r2, [r3]
     6c8:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     6cc:	e1a00003 	mov	r0, r3
     6d0:	e24bd004 	sub	sp, fp, #4
     6d4:	e8bd8800 	pop	{fp, pc}

000006d8 <stat>:
     6d8:	e92d4800 	push	{fp, lr}
     6dc:	e28db004 	add	fp, sp, #4
     6e0:	e24dd010 	sub	sp, sp, #16
     6e4:	e50b0010 	str	r0, [fp, #-16]
     6e8:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
     6ec:	e3a01000 	mov	r1, #0
     6f0:	e51b0010 	ldr	r0, [fp, #-16]
     6f4:	eb00009e 	bl	974 <open>
     6f8:	e50b0008 	str	r0, [fp, #-8]
     6fc:	e51b3008 	ldr	r3, [fp, #-8]
     700:	e3530000 	cmp	r3, #0
     704:	aa000001 	bge	710 <stat+0x38>
     708:	e3e03000 	mvn	r3, #0
     70c:	ea000006 	b	72c <stat+0x54>
     710:	e51b1014 	ldr	r1, [fp, #-20]	@ 0xffffffec
     714:	e51b0008 	ldr	r0, [fp, #-8]
     718:	eb0000b0 	bl	9e0 <fstat>
     71c:	e50b000c 	str	r0, [fp, #-12]
     720:	e51b0008 	ldr	r0, [fp, #-8]
     724:	eb000077 	bl	908 <close>
     728:	e51b300c 	ldr	r3, [fp, #-12]
     72c:	e1a00003 	mov	r0, r3
     730:	e24bd004 	sub	sp, fp, #4
     734:	e8bd8800 	pop	{fp, pc}

00000738 <atoi>:
     738:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     73c:	e28db000 	add	fp, sp, #0
     740:	e24dd014 	sub	sp, sp, #20
     744:	e50b0010 	str	r0, [fp, #-16]
     748:	e3a03000 	mov	r3, #0
     74c:	e50b3008 	str	r3, [fp, #-8]
     750:	ea00000c 	b	788 <atoi+0x50>
     754:	e51b2008 	ldr	r2, [fp, #-8]
     758:	e1a03002 	mov	r3, r2
     75c:	e1a03103 	lsl	r3, r3, #2
     760:	e0833002 	add	r3, r3, r2
     764:	e1a03083 	lsl	r3, r3, #1
     768:	e1a01003 	mov	r1, r3
     76c:	e51b3010 	ldr	r3, [fp, #-16]
     770:	e2832001 	add	r2, r3, #1
     774:	e50b2010 	str	r2, [fp, #-16]
     778:	e5d33000 	ldrb	r3, [r3]
     77c:	e0813003 	add	r3, r1, r3
     780:	e2433030 	sub	r3, r3, #48	@ 0x30
     784:	e50b3008 	str	r3, [fp, #-8]
     788:	e51b3010 	ldr	r3, [fp, #-16]
     78c:	e5d33000 	ldrb	r3, [r3]
     790:	e353002f 	cmp	r3, #47	@ 0x2f
     794:	9a000003 	bls	7a8 <atoi+0x70>
     798:	e51b3010 	ldr	r3, [fp, #-16]
     79c:	e5d33000 	ldrb	r3, [r3]
     7a0:	e3530039 	cmp	r3, #57	@ 0x39
     7a4:	9affffea 	bls	754 <atoi+0x1c>
     7a8:	e51b3008 	ldr	r3, [fp, #-8]
     7ac:	e1a00003 	mov	r0, r3
     7b0:	e28bd000 	add	sp, fp, #0
     7b4:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     7b8:	e12fff1e 	bx	lr

000007bc <memmove>:
     7bc:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     7c0:	e28db000 	add	fp, sp, #0
     7c4:	e24dd01c 	sub	sp, sp, #28
     7c8:	e50b0010 	str	r0, [fp, #-16]
     7cc:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
     7d0:	e50b2018 	str	r2, [fp, #-24]	@ 0xffffffe8
     7d4:	e51b3010 	ldr	r3, [fp, #-16]
     7d8:	e50b3008 	str	r3, [fp, #-8]
     7dc:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
     7e0:	e50b300c 	str	r3, [fp, #-12]
     7e4:	ea000007 	b	808 <memmove+0x4c>
     7e8:	e51b200c 	ldr	r2, [fp, #-12]
     7ec:	e2823001 	add	r3, r2, #1
     7f0:	e50b300c 	str	r3, [fp, #-12]
     7f4:	e51b3008 	ldr	r3, [fp, #-8]
     7f8:	e2831001 	add	r1, r3, #1
     7fc:	e50b1008 	str	r1, [fp, #-8]
     800:	e5d22000 	ldrb	r2, [r2]
     804:	e5c32000 	strb	r2, [r3]
     808:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     80c:	e2432001 	sub	r2, r3, #1
     810:	e50b2018 	str	r2, [fp, #-24]	@ 0xffffffe8
     814:	e3530000 	cmp	r3, #0
     818:	cafffff2 	bgt	7e8 <memmove+0x2c>
     81c:	e51b3010 	ldr	r3, [fp, #-16]
     820:	e1a00003 	mov	r0, r3
     824:	e28bd000 	add	sp, fp, #0
     828:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     82c:	e12fff1e 	bx	lr

00000830 <fork>:
     830:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     834:	e1a04003 	mov	r4, r3
     838:	e1a03002 	mov	r3, r2
     83c:	e1a02001 	mov	r2, r1
     840:	e1a01000 	mov	r1, r0
     844:	e3a00001 	mov	r0, #1
     848:	ef000000 	svc	0x00000000
     84c:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     850:	e12fff1e 	bx	lr

00000854 <exit>:
     854:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     858:	e1a04003 	mov	r4, r3
     85c:	e1a03002 	mov	r3, r2
     860:	e1a02001 	mov	r2, r1
     864:	e1a01000 	mov	r1, r0
     868:	e3a00002 	mov	r0, #2
     86c:	ef000000 	svc	0x00000000
     870:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     874:	e12fff1e 	bx	lr

00000878 <wait>:
     878:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     87c:	e1a04003 	mov	r4, r3
     880:	e1a03002 	mov	r3, r2
     884:	e1a02001 	mov	r2, r1
     888:	e1a01000 	mov	r1, r0
     88c:	e3a00003 	mov	r0, #3
     890:	ef000000 	svc	0x00000000
     894:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     898:	e12fff1e 	bx	lr

0000089c <pipe>:
     89c:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     8a0:	e1a04003 	mov	r4, r3
     8a4:	e1a03002 	mov	r3, r2
     8a8:	e1a02001 	mov	r2, r1
     8ac:	e1a01000 	mov	r1, r0
     8b0:	e3a00004 	mov	r0, #4
     8b4:	ef000000 	svc	0x00000000
     8b8:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     8bc:	e12fff1e 	bx	lr

000008c0 <read>:
     8c0:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     8c4:	e1a04003 	mov	r4, r3
     8c8:	e1a03002 	mov	r3, r2
     8cc:	e1a02001 	mov	r2, r1
     8d0:	e1a01000 	mov	r1, r0
     8d4:	e3a00005 	mov	r0, #5
     8d8:	ef000000 	svc	0x00000000
     8dc:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     8e0:	e12fff1e 	bx	lr

000008e4 <write>:
     8e4:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     8e8:	e1a04003 	mov	r4, r3
     8ec:	e1a03002 	mov	r3, r2
     8f0:	e1a02001 	mov	r2, r1
     8f4:	e1a01000 	mov	r1, r0
     8f8:	e3a00010 	mov	r0, #16
     8fc:	ef000000 	svc	0x00000000
     900:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     904:	e12fff1e 	bx	lr

00000908 <close>:
     908:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     90c:	e1a04003 	mov	r4, r3
     910:	e1a03002 	mov	r3, r2
     914:	e1a02001 	mov	r2, r1
     918:	e1a01000 	mov	r1, r0
     91c:	e3a00015 	mov	r0, #21
     920:	ef000000 	svc	0x00000000
     924:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     928:	e12fff1e 	bx	lr

0000092c <kill>:
     92c:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     930:	e1a04003 	mov	r4, r3
     934:	e1a03002 	mov	r3, r2
     938:	e1a02001 	mov	r2, r1
     93c:	e1a01000 	mov	r1, r0
     940:	e3a00006 	mov	r0, #6
     944:	ef000000 	svc	0x00000000
     948:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     94c:	e12fff1e 	bx	lr

00000950 <exec>:
     950:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     954:	e1a04003 	mov	r4, r3
     958:	e1a03002 	mov	r3, r2
     95c:	e1a02001 	mov	r2, r1
     960:	e1a01000 	mov	r1, r0
     964:	e3a00007 	mov	r0, #7
     968:	ef000000 	svc	0x00000000
     96c:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     970:	e12fff1e 	bx	lr

00000974 <open>:
     974:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     978:	e1a04003 	mov	r4, r3
     97c:	e1a03002 	mov	r3, r2
     980:	e1a02001 	mov	r2, r1
     984:	e1a01000 	mov	r1, r0
     988:	e3a0000f 	mov	r0, #15
     98c:	ef000000 	svc	0x00000000
     990:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     994:	e12fff1e 	bx	lr

00000998 <mknod>:
     998:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     99c:	e1a04003 	mov	r4, r3
     9a0:	e1a03002 	mov	r3, r2
     9a4:	e1a02001 	mov	r2, r1
     9a8:	e1a01000 	mov	r1, r0
     9ac:	e3a00011 	mov	r0, #17
     9b0:	ef000000 	svc	0x00000000
     9b4:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     9b8:	e12fff1e 	bx	lr

000009bc <unlink>:
     9bc:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     9c0:	e1a04003 	mov	r4, r3
     9c4:	e1a03002 	mov	r3, r2
     9c8:	e1a02001 	mov	r2, r1
     9cc:	e1a01000 	mov	r1, r0
     9d0:	e3a00012 	mov	r0, #18
     9d4:	ef000000 	svc	0x00000000
     9d8:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     9dc:	e12fff1e 	bx	lr

000009e0 <fstat>:
     9e0:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     9e4:	e1a04003 	mov	r4, r3
     9e8:	e1a03002 	mov	r3, r2
     9ec:	e1a02001 	mov	r2, r1
     9f0:	e1a01000 	mov	r1, r0
     9f4:	e3a00008 	mov	r0, #8
     9f8:	ef000000 	svc	0x00000000
     9fc:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     a00:	e12fff1e 	bx	lr

00000a04 <link>:
     a04:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     a08:	e1a04003 	mov	r4, r3
     a0c:	e1a03002 	mov	r3, r2
     a10:	e1a02001 	mov	r2, r1
     a14:	e1a01000 	mov	r1, r0
     a18:	e3a00013 	mov	r0, #19
     a1c:	ef000000 	svc	0x00000000
     a20:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     a24:	e12fff1e 	bx	lr

00000a28 <mkdir>:
     a28:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     a2c:	e1a04003 	mov	r4, r3
     a30:	e1a03002 	mov	r3, r2
     a34:	e1a02001 	mov	r2, r1
     a38:	e1a01000 	mov	r1, r0
     a3c:	e3a00014 	mov	r0, #20
     a40:	ef000000 	svc	0x00000000
     a44:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     a48:	e12fff1e 	bx	lr

00000a4c <chdir>:
     a4c:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     a50:	e1a04003 	mov	r4, r3
     a54:	e1a03002 	mov	r3, r2
     a58:	e1a02001 	mov	r2, r1
     a5c:	e1a01000 	mov	r1, r0
     a60:	e3a00009 	mov	r0, #9
     a64:	ef000000 	svc	0x00000000
     a68:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     a6c:	e12fff1e 	bx	lr

00000a70 <dup>:
     a70:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     a74:	e1a04003 	mov	r4, r3
     a78:	e1a03002 	mov	r3, r2
     a7c:	e1a02001 	mov	r2, r1
     a80:	e1a01000 	mov	r1, r0
     a84:	e3a0000a 	mov	r0, #10
     a88:	ef000000 	svc	0x00000000
     a8c:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     a90:	e12fff1e 	bx	lr

00000a94 <getpid>:
     a94:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     a98:	e1a04003 	mov	r4, r3
     a9c:	e1a03002 	mov	r3, r2
     aa0:	e1a02001 	mov	r2, r1
     aa4:	e1a01000 	mov	r1, r0
     aa8:	e3a0000b 	mov	r0, #11
     aac:	ef000000 	svc	0x00000000
     ab0:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     ab4:	e12fff1e 	bx	lr

00000ab8 <sbrk>:
     ab8:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     abc:	e1a04003 	mov	r4, r3
     ac0:	e1a03002 	mov	r3, r2
     ac4:	e1a02001 	mov	r2, r1
     ac8:	e1a01000 	mov	r1, r0
     acc:	e3a0000c 	mov	r0, #12
     ad0:	ef000000 	svc	0x00000000
     ad4:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     ad8:	e12fff1e 	bx	lr

00000adc <sleep>:
     adc:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     ae0:	e1a04003 	mov	r4, r3
     ae4:	e1a03002 	mov	r3, r2
     ae8:	e1a02001 	mov	r2, r1
     aec:	e1a01000 	mov	r1, r0
     af0:	e3a0000d 	mov	r0, #13
     af4:	ef000000 	svc	0x00000000
     af8:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     afc:	e12fff1e 	bx	lr

00000b00 <uptime>:
     b00:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     b04:	e1a04003 	mov	r4, r3
     b08:	e1a03002 	mov	r3, r2
     b0c:	e1a02001 	mov	r2, r1
     b10:	e1a01000 	mov	r1, r0
     b14:	e3a0000e 	mov	r0, #14
     b18:	ef000000 	svc	0x00000000
     b1c:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     b20:	e12fff1e 	bx	lr

00000b24 <disproc>:
     b24:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     b28:	e1a04003 	mov	r4, r3
     b2c:	e1a03002 	mov	r3, r2
     b30:	e1a02001 	mov	r2, r1
     b34:	e1a01000 	mov	r1, r0
     b38:	e3a00016 	mov	r0, #22
     b3c:	ef000000 	svc	0x00000000
     b40:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     b44:	e12fff1e 	bx	lr

00000b48 <srand>:
     b48:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     b4c:	e1a04003 	mov	r4, r3
     b50:	e1a03002 	mov	r3, r2
     b54:	e1a02001 	mov	r2, r1
     b58:	e1a01000 	mov	r1, r0
     b5c:	e3a00017 	mov	r0, #23
     b60:	ef000000 	svc	0x00000000
     b64:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     b68:	e12fff1e 	bx	lr

00000b6c <setticket>:
     b6c:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     b70:	e1a04003 	mov	r4, r3
     b74:	e1a03002 	mov	r3, r2
     b78:	e1a02001 	mov	r2, r1
     b7c:	e1a01000 	mov	r1, r0
     b80:	e3a00018 	mov	r0, #24
     b84:	ef000000 	svc	0x00000000
     b88:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     b8c:	e12fff1e 	bx	lr

00000b90 <getpinfo>:
     b90:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     b94:	e1a04003 	mov	r4, r3
     b98:	e1a03002 	mov	r3, r2
     b9c:	e1a02001 	mov	r2, r1
     ba0:	e1a01000 	mov	r1, r0
     ba4:	e3a00019 	mov	r0, #25
     ba8:	ef000000 	svc	0x00000000
     bac:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     bb0:	e12fff1e 	bx	lr

00000bb4 <putc>:
     bb4:	e92d4800 	push	{fp, lr}
     bb8:	e28db004 	add	fp, sp, #4
     bbc:	e24dd008 	sub	sp, sp, #8
     bc0:	e50b0008 	str	r0, [fp, #-8]
     bc4:	e1a03001 	mov	r3, r1
     bc8:	e54b3009 	strb	r3, [fp, #-9]
     bcc:	e24b3009 	sub	r3, fp, #9
     bd0:	e3a02001 	mov	r2, #1
     bd4:	e1a01003 	mov	r1, r3
     bd8:	e51b0008 	ldr	r0, [fp, #-8]
     bdc:	ebffff40 	bl	8e4 <write>
     be0:	e1a00000 	nop			@ (mov r0, r0)
     be4:	e24bd004 	sub	sp, fp, #4
     be8:	e8bd8800 	pop	{fp, pc}

00000bec <printint>:
     bec:	e92d4800 	push	{fp, lr}
     bf0:	e28db004 	add	fp, sp, #4
     bf4:	e24dd030 	sub	sp, sp, #48	@ 0x30
     bf8:	e50b0028 	str	r0, [fp, #-40]	@ 0xffffffd8
     bfc:	e50b102c 	str	r1, [fp, #-44]	@ 0xffffffd4
     c00:	e50b2030 	str	r2, [fp, #-48]	@ 0xffffffd0
     c04:	e50b3034 	str	r3, [fp, #-52]	@ 0xffffffcc
     c08:	e3a03000 	mov	r3, #0
     c0c:	e50b300c 	str	r3, [fp, #-12]
     c10:	e51b3034 	ldr	r3, [fp, #-52]	@ 0xffffffcc
     c14:	e3530000 	cmp	r3, #0
     c18:	0a000008 	beq	c40 <printint+0x54>
     c1c:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
     c20:	e3530000 	cmp	r3, #0
     c24:	aa000005 	bge	c40 <printint+0x54>
     c28:	e3a03001 	mov	r3, #1
     c2c:	e50b300c 	str	r3, [fp, #-12]
     c30:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
     c34:	e2633000 	rsb	r3, r3, #0
     c38:	e50b3010 	str	r3, [fp, #-16]
     c3c:	ea000001 	b	c48 <printint+0x5c>
     c40:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
     c44:	e50b3010 	str	r3, [fp, #-16]
     c48:	e3a03000 	mov	r3, #0
     c4c:	e50b3008 	str	r3, [fp, #-8]
     c50:	e51b2030 	ldr	r2, [fp, #-48]	@ 0xffffffd0
     c54:	e51b3010 	ldr	r3, [fp, #-16]
     c58:	e1a01002 	mov	r1, r2
     c5c:	e1a00003 	mov	r0, r3
     c60:	eb00023b 	bl	1554 <__aeabi_uidivmod>
     c64:	e1a03001 	mov	r3, r1
     c68:	e1a01003 	mov	r1, r3
     c6c:	e51b3008 	ldr	r3, [fp, #-8]
     c70:	e2832001 	add	r2, r3, #1
     c74:	e50b2008 	str	r2, [fp, #-8]
     c78:	e59f20a0 	ldr	r2, [pc, #160]	@ d20 <printint+0x134>
     c7c:	e7d22001 	ldrb	r2, [r2, r1]
     c80:	e2433004 	sub	r3, r3, #4
     c84:	e083300b 	add	r3, r3, fp
     c88:	e543201c 	strb	r2, [r3, #-28]	@ 0xffffffe4
     c8c:	e51b3030 	ldr	r3, [fp, #-48]	@ 0xffffffd0
     c90:	e1a01003 	mov	r1, r3
     c94:	e51b0010 	ldr	r0, [fp, #-16]
     c98:	eb0001f0 	bl	1460 <__udivsi3>
     c9c:	e1a03000 	mov	r3, r0
     ca0:	e50b3010 	str	r3, [fp, #-16]
     ca4:	e51b3010 	ldr	r3, [fp, #-16]
     ca8:	e3530000 	cmp	r3, #0
     cac:	1affffe7 	bne	c50 <printint+0x64>
     cb0:	e51b300c 	ldr	r3, [fp, #-12]
     cb4:	e3530000 	cmp	r3, #0
     cb8:	0a00000e 	beq	cf8 <printint+0x10c>
     cbc:	e51b3008 	ldr	r3, [fp, #-8]
     cc0:	e2832001 	add	r2, r3, #1
     cc4:	e50b2008 	str	r2, [fp, #-8]
     cc8:	e2433004 	sub	r3, r3, #4
     ccc:	e083300b 	add	r3, r3, fp
     cd0:	e3a0202d 	mov	r2, #45	@ 0x2d
     cd4:	e543201c 	strb	r2, [r3, #-28]	@ 0xffffffe4
     cd8:	ea000006 	b	cf8 <printint+0x10c>
     cdc:	e24b2020 	sub	r2, fp, #32
     ce0:	e51b3008 	ldr	r3, [fp, #-8]
     ce4:	e0823003 	add	r3, r2, r3
     ce8:	e5d33000 	ldrb	r3, [r3]
     cec:	e1a01003 	mov	r1, r3
     cf0:	e51b0028 	ldr	r0, [fp, #-40]	@ 0xffffffd8
     cf4:	ebffffae 	bl	bb4 <putc>
     cf8:	e51b3008 	ldr	r3, [fp, #-8]
     cfc:	e2433001 	sub	r3, r3, #1
     d00:	e50b3008 	str	r3, [fp, #-8]
     d04:	e51b3008 	ldr	r3, [fp, #-8]
     d08:	e3530000 	cmp	r3, #0
     d0c:	aafffff2 	bge	cdc <printint+0xf0>
     d10:	e1a00000 	nop			@ (mov r0, r0)
     d14:	e1a00000 	nop			@ (mov r0, r0)
     d18:	e24bd004 	sub	sp, fp, #4
     d1c:	e8bd8800 	pop	{fp, pc}
     d20:	00001c58 	.word	0x00001c58

00000d24 <printf>:
     d24:	e92d000e 	push	{r1, r2, r3}
     d28:	e92d4800 	push	{fp, lr}
     d2c:	e28db004 	add	fp, sp, #4
     d30:	e24dd024 	sub	sp, sp, #36	@ 0x24
     d34:	e50b0024 	str	r0, [fp, #-36]	@ 0xffffffdc
     d38:	e3a03000 	mov	r3, #0
     d3c:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     d40:	e28b3008 	add	r3, fp, #8
     d44:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     d48:	e3a03000 	mov	r3, #0
     d4c:	e50b3010 	str	r3, [fp, #-16]
     d50:	ea000074 	b	f28 <printf+0x204>
     d54:	e59b2004 	ldr	r2, [fp, #4]
     d58:	e51b3010 	ldr	r3, [fp, #-16]
     d5c:	e0823003 	add	r3, r2, r3
     d60:	e5d33000 	ldrb	r3, [r3]
     d64:	e50b301c 	str	r3, [fp, #-28]	@ 0xffffffe4
     d68:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
     d6c:	e3530000 	cmp	r3, #0
     d70:	1a00000b 	bne	da4 <printf+0x80>
     d74:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     d78:	e3530025 	cmp	r3, #37	@ 0x25
     d7c:	1a000002 	bne	d8c <printf+0x68>
     d80:	e3a03025 	mov	r3, #37	@ 0x25
     d84:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     d88:	ea000063 	b	f1c <printf+0x1f8>
     d8c:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     d90:	e6ef3073 	uxtb	r3, r3
     d94:	e1a01003 	mov	r1, r3
     d98:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     d9c:	ebffff84 	bl	bb4 <putc>
     da0:	ea00005d 	b	f1c <printf+0x1f8>
     da4:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
     da8:	e3530025 	cmp	r3, #37	@ 0x25
     dac:	1a00005a 	bne	f1c <printf+0x1f8>
     db0:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     db4:	e3530064 	cmp	r3, #100	@ 0x64
     db8:	1a00000a 	bne	de8 <printf+0xc4>
     dbc:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     dc0:	e5933000 	ldr	r3, [r3]
     dc4:	e1a01003 	mov	r1, r3
     dc8:	e3a03001 	mov	r3, #1
     dcc:	e3a0200a 	mov	r2, #10
     dd0:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     dd4:	ebffff84 	bl	bec <printint>
     dd8:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     ddc:	e2833004 	add	r3, r3, #4
     de0:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     de4:	ea00004a 	b	f14 <printf+0x1f0>
     de8:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     dec:	e3530078 	cmp	r3, #120	@ 0x78
     df0:	0a000002 	beq	e00 <printf+0xdc>
     df4:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     df8:	e3530070 	cmp	r3, #112	@ 0x70
     dfc:	1a00000a 	bne	e2c <printf+0x108>
     e00:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     e04:	e5933000 	ldr	r3, [r3]
     e08:	e1a01003 	mov	r1, r3
     e0c:	e3a03000 	mov	r3, #0
     e10:	e3a02010 	mov	r2, #16
     e14:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     e18:	ebffff73 	bl	bec <printint>
     e1c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     e20:	e2833004 	add	r3, r3, #4
     e24:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     e28:	ea000039 	b	f14 <printf+0x1f0>
     e2c:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     e30:	e3530073 	cmp	r3, #115	@ 0x73
     e34:	1a000018 	bne	e9c <printf+0x178>
     e38:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     e3c:	e5933000 	ldr	r3, [r3]
     e40:	e50b300c 	str	r3, [fp, #-12]
     e44:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     e48:	e2833004 	add	r3, r3, #4
     e4c:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     e50:	e51b300c 	ldr	r3, [fp, #-12]
     e54:	e3530000 	cmp	r3, #0
     e58:	1a00000a 	bne	e88 <printf+0x164>
     e5c:	e59f30f4 	ldr	r3, [pc, #244]	@ f58 <printf+0x234>
     e60:	e50b300c 	str	r3, [fp, #-12]
     e64:	ea000007 	b	e88 <printf+0x164>
     e68:	e51b300c 	ldr	r3, [fp, #-12]
     e6c:	e5d33000 	ldrb	r3, [r3]
     e70:	e1a01003 	mov	r1, r3
     e74:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     e78:	ebffff4d 	bl	bb4 <putc>
     e7c:	e51b300c 	ldr	r3, [fp, #-12]
     e80:	e2833001 	add	r3, r3, #1
     e84:	e50b300c 	str	r3, [fp, #-12]
     e88:	e51b300c 	ldr	r3, [fp, #-12]
     e8c:	e5d33000 	ldrb	r3, [r3]
     e90:	e3530000 	cmp	r3, #0
     e94:	1afffff3 	bne	e68 <printf+0x144>
     e98:	ea00001d 	b	f14 <printf+0x1f0>
     e9c:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     ea0:	e3530063 	cmp	r3, #99	@ 0x63
     ea4:	1a000009 	bne	ed0 <printf+0x1ac>
     ea8:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     eac:	e5933000 	ldr	r3, [r3]
     eb0:	e6ef3073 	uxtb	r3, r3
     eb4:	e1a01003 	mov	r1, r3
     eb8:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     ebc:	ebffff3c 	bl	bb4 <putc>
     ec0:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     ec4:	e2833004 	add	r3, r3, #4
     ec8:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     ecc:	ea000010 	b	f14 <printf+0x1f0>
     ed0:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     ed4:	e3530025 	cmp	r3, #37	@ 0x25
     ed8:	1a000005 	bne	ef4 <printf+0x1d0>
     edc:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     ee0:	e6ef3073 	uxtb	r3, r3
     ee4:	e1a01003 	mov	r1, r3
     ee8:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     eec:	ebffff30 	bl	bb4 <putc>
     ef0:	ea000007 	b	f14 <printf+0x1f0>
     ef4:	e3a01025 	mov	r1, #37	@ 0x25
     ef8:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     efc:	ebffff2c 	bl	bb4 <putc>
     f00:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     f04:	e6ef3073 	uxtb	r3, r3
     f08:	e1a01003 	mov	r1, r3
     f0c:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     f10:	ebffff27 	bl	bb4 <putc>
     f14:	e3a03000 	mov	r3, #0
     f18:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     f1c:	e51b3010 	ldr	r3, [fp, #-16]
     f20:	e2833001 	add	r3, r3, #1
     f24:	e50b3010 	str	r3, [fp, #-16]
     f28:	e59b2004 	ldr	r2, [fp, #4]
     f2c:	e51b3010 	ldr	r3, [fp, #-16]
     f30:	e0823003 	add	r3, r2, r3
     f34:	e5d33000 	ldrb	r3, [r3]
     f38:	e3530000 	cmp	r3, #0
     f3c:	1affff84 	bne	d54 <printf+0x30>
     f40:	e1a00000 	nop			@ (mov r0, r0)
     f44:	e1a00000 	nop			@ (mov r0, r0)
     f48:	e24bd004 	sub	sp, fp, #4
     f4c:	e8bd4800 	pop	{fp, lr}
     f50:	e28dd00c 	add	sp, sp, #12
     f54:	e12fff1e 	bx	lr
     f58:	00001c50 	.word	0x00001c50

00000f5c <free>:
     f5c:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     f60:	e28db000 	add	fp, sp, #0
     f64:	e24dd014 	sub	sp, sp, #20
     f68:	e50b0010 	str	r0, [fp, #-16]
     f6c:	e51b3010 	ldr	r3, [fp, #-16]
     f70:	e2433008 	sub	r3, r3, #8
     f74:	e50b300c 	str	r3, [fp, #-12]
     f78:	e59f3154 	ldr	r3, [pc, #340]	@ 10d4 <free+0x178>
     f7c:	e5933000 	ldr	r3, [r3]
     f80:	e50b3008 	str	r3, [fp, #-8]
     f84:	ea000010 	b	fcc <free+0x70>
     f88:	e51b3008 	ldr	r3, [fp, #-8]
     f8c:	e5933000 	ldr	r3, [r3]
     f90:	e51b2008 	ldr	r2, [fp, #-8]
     f94:	e1520003 	cmp	r2, r3
     f98:	3a000008 	bcc	fc0 <free+0x64>
     f9c:	e51b200c 	ldr	r2, [fp, #-12]
     fa0:	e51b3008 	ldr	r3, [fp, #-8]
     fa4:	e1520003 	cmp	r2, r3
     fa8:	8a000010 	bhi	ff0 <free+0x94>
     fac:	e51b3008 	ldr	r3, [fp, #-8]
     fb0:	e5933000 	ldr	r3, [r3]
     fb4:	e51b200c 	ldr	r2, [fp, #-12]
     fb8:	e1520003 	cmp	r2, r3
     fbc:	3a00000b 	bcc	ff0 <free+0x94>
     fc0:	e51b3008 	ldr	r3, [fp, #-8]
     fc4:	e5933000 	ldr	r3, [r3]
     fc8:	e50b3008 	str	r3, [fp, #-8]
     fcc:	e51b200c 	ldr	r2, [fp, #-12]
     fd0:	e51b3008 	ldr	r3, [fp, #-8]
     fd4:	e1520003 	cmp	r2, r3
     fd8:	9affffea 	bls	f88 <free+0x2c>
     fdc:	e51b3008 	ldr	r3, [fp, #-8]
     fe0:	e5933000 	ldr	r3, [r3]
     fe4:	e51b200c 	ldr	r2, [fp, #-12]
     fe8:	e1520003 	cmp	r2, r3
     fec:	2affffe5 	bcs	f88 <free+0x2c>
     ff0:	e51b300c 	ldr	r3, [fp, #-12]
     ff4:	e5933004 	ldr	r3, [r3, #4]
     ff8:	e1a03183 	lsl	r3, r3, #3
     ffc:	e51b200c 	ldr	r2, [fp, #-12]
    1000:	e0822003 	add	r2, r2, r3
    1004:	e51b3008 	ldr	r3, [fp, #-8]
    1008:	e5933000 	ldr	r3, [r3]
    100c:	e1520003 	cmp	r2, r3
    1010:	1a00000d 	bne	104c <free+0xf0>
    1014:	e51b300c 	ldr	r3, [fp, #-12]
    1018:	e5932004 	ldr	r2, [r3, #4]
    101c:	e51b3008 	ldr	r3, [fp, #-8]
    1020:	e5933000 	ldr	r3, [r3]
    1024:	e5933004 	ldr	r3, [r3, #4]
    1028:	e0822003 	add	r2, r2, r3
    102c:	e51b300c 	ldr	r3, [fp, #-12]
    1030:	e5832004 	str	r2, [r3, #4]
    1034:	e51b3008 	ldr	r3, [fp, #-8]
    1038:	e5933000 	ldr	r3, [r3]
    103c:	e5932000 	ldr	r2, [r3]
    1040:	e51b300c 	ldr	r3, [fp, #-12]
    1044:	e5832000 	str	r2, [r3]
    1048:	ea000003 	b	105c <free+0x100>
    104c:	e51b3008 	ldr	r3, [fp, #-8]
    1050:	e5932000 	ldr	r2, [r3]
    1054:	e51b300c 	ldr	r3, [fp, #-12]
    1058:	e5832000 	str	r2, [r3]
    105c:	e51b3008 	ldr	r3, [fp, #-8]
    1060:	e5933004 	ldr	r3, [r3, #4]
    1064:	e1a03183 	lsl	r3, r3, #3
    1068:	e51b2008 	ldr	r2, [fp, #-8]
    106c:	e0823003 	add	r3, r2, r3
    1070:	e51b200c 	ldr	r2, [fp, #-12]
    1074:	e1520003 	cmp	r2, r3
    1078:	1a00000b 	bne	10ac <free+0x150>
    107c:	e51b3008 	ldr	r3, [fp, #-8]
    1080:	e5932004 	ldr	r2, [r3, #4]
    1084:	e51b300c 	ldr	r3, [fp, #-12]
    1088:	e5933004 	ldr	r3, [r3, #4]
    108c:	e0822003 	add	r2, r2, r3
    1090:	e51b3008 	ldr	r3, [fp, #-8]
    1094:	e5832004 	str	r2, [r3, #4]
    1098:	e51b300c 	ldr	r3, [fp, #-12]
    109c:	e5932000 	ldr	r2, [r3]
    10a0:	e51b3008 	ldr	r3, [fp, #-8]
    10a4:	e5832000 	str	r2, [r3]
    10a8:	ea000002 	b	10b8 <free+0x15c>
    10ac:	e51b3008 	ldr	r3, [fp, #-8]
    10b0:	e51b200c 	ldr	r2, [fp, #-12]
    10b4:	e5832000 	str	r2, [r3]
    10b8:	e59f2014 	ldr	r2, [pc, #20]	@ 10d4 <free+0x178>
    10bc:	e51b3008 	ldr	r3, [fp, #-8]
    10c0:	e5823000 	str	r3, [r2]
    10c4:	e1a00000 	nop			@ (mov r0, r0)
    10c8:	e28bd000 	add	sp, fp, #0
    10cc:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
    10d0:	e12fff1e 	bx	lr
    10d4:	00001c74 	.word	0x00001c74

000010d8 <morecore>:
    10d8:	e92d4800 	push	{fp, lr}
    10dc:	e28db004 	add	fp, sp, #4
    10e0:	e24dd010 	sub	sp, sp, #16
    10e4:	e50b0010 	str	r0, [fp, #-16]
    10e8:	e51b3010 	ldr	r3, [fp, #-16]
    10ec:	e3530a01 	cmp	r3, #4096	@ 0x1000
    10f0:	2a000001 	bcs	10fc <morecore+0x24>
    10f4:	e3a03a01 	mov	r3, #4096	@ 0x1000
    10f8:	e50b3010 	str	r3, [fp, #-16]
    10fc:	e51b3010 	ldr	r3, [fp, #-16]
    1100:	e1a03183 	lsl	r3, r3, #3
    1104:	e1a00003 	mov	r0, r3
    1108:	ebfffe6a 	bl	ab8 <sbrk>
    110c:	e50b0008 	str	r0, [fp, #-8]
    1110:	e51b3008 	ldr	r3, [fp, #-8]
    1114:	e3730001 	cmn	r3, #1
    1118:	1a000001 	bne	1124 <morecore+0x4c>
    111c:	e3a03000 	mov	r3, #0
    1120:	ea00000a 	b	1150 <morecore+0x78>
    1124:	e51b3008 	ldr	r3, [fp, #-8]
    1128:	e50b300c 	str	r3, [fp, #-12]
    112c:	e51b300c 	ldr	r3, [fp, #-12]
    1130:	e51b2010 	ldr	r2, [fp, #-16]
    1134:	e5832004 	str	r2, [r3, #4]
    1138:	e51b300c 	ldr	r3, [fp, #-12]
    113c:	e2833008 	add	r3, r3, #8
    1140:	e1a00003 	mov	r0, r3
    1144:	ebffff84 	bl	f5c <free>
    1148:	e59f300c 	ldr	r3, [pc, #12]	@ 115c <morecore+0x84>
    114c:	e5933000 	ldr	r3, [r3]
    1150:	e1a00003 	mov	r0, r3
    1154:	e24bd004 	sub	sp, fp, #4
    1158:	e8bd8800 	pop	{fp, pc}
    115c:	00001c74 	.word	0x00001c74

00001160 <malloc>:
    1160:	e92d4800 	push	{fp, lr}
    1164:	e28db004 	add	fp, sp, #4
    1168:	e24dd018 	sub	sp, sp, #24
    116c:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
    1170:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
    1174:	e2833007 	add	r3, r3, #7
    1178:	e1a031a3 	lsr	r3, r3, #3
    117c:	e2833001 	add	r3, r3, #1
    1180:	e50b3010 	str	r3, [fp, #-16]
    1184:	e59f3134 	ldr	r3, [pc, #308]	@ 12c0 <malloc+0x160>
    1188:	e5933000 	ldr	r3, [r3]
    118c:	e50b300c 	str	r3, [fp, #-12]
    1190:	e51b300c 	ldr	r3, [fp, #-12]
    1194:	e3530000 	cmp	r3, #0
    1198:	1a00000b 	bne	11cc <malloc+0x6c>
    119c:	e59f3120 	ldr	r3, [pc, #288]	@ 12c4 <malloc+0x164>
    11a0:	e50b300c 	str	r3, [fp, #-12]
    11a4:	e59f2114 	ldr	r2, [pc, #276]	@ 12c0 <malloc+0x160>
    11a8:	e51b300c 	ldr	r3, [fp, #-12]
    11ac:	e5823000 	str	r3, [r2]
    11b0:	e59f3108 	ldr	r3, [pc, #264]	@ 12c0 <malloc+0x160>
    11b4:	e5933000 	ldr	r3, [r3]
    11b8:	e59f2104 	ldr	r2, [pc, #260]	@ 12c4 <malloc+0x164>
    11bc:	e5823000 	str	r3, [r2]
    11c0:	e59f30fc 	ldr	r3, [pc, #252]	@ 12c4 <malloc+0x164>
    11c4:	e3a02000 	mov	r2, #0
    11c8:	e5832004 	str	r2, [r3, #4]
    11cc:	e51b300c 	ldr	r3, [fp, #-12]
    11d0:	e5933000 	ldr	r3, [r3]
    11d4:	e50b3008 	str	r3, [fp, #-8]
    11d8:	e51b3008 	ldr	r3, [fp, #-8]
    11dc:	e5933004 	ldr	r3, [r3, #4]
    11e0:	e51b2010 	ldr	r2, [fp, #-16]
    11e4:	e1520003 	cmp	r2, r3
    11e8:	8a00001e 	bhi	1268 <malloc+0x108>
    11ec:	e51b3008 	ldr	r3, [fp, #-8]
    11f0:	e5933004 	ldr	r3, [r3, #4]
    11f4:	e51b2010 	ldr	r2, [fp, #-16]
    11f8:	e1520003 	cmp	r2, r3
    11fc:	1a000004 	bne	1214 <malloc+0xb4>
    1200:	e51b3008 	ldr	r3, [fp, #-8]
    1204:	e5932000 	ldr	r2, [r3]
    1208:	e51b300c 	ldr	r3, [fp, #-12]
    120c:	e5832000 	str	r2, [r3]
    1210:	ea00000e 	b	1250 <malloc+0xf0>
    1214:	e51b3008 	ldr	r3, [fp, #-8]
    1218:	e5932004 	ldr	r2, [r3, #4]
    121c:	e51b3010 	ldr	r3, [fp, #-16]
    1220:	e0422003 	sub	r2, r2, r3
    1224:	e51b3008 	ldr	r3, [fp, #-8]
    1228:	e5832004 	str	r2, [r3, #4]
    122c:	e51b3008 	ldr	r3, [fp, #-8]
    1230:	e5933004 	ldr	r3, [r3, #4]
    1234:	e1a03183 	lsl	r3, r3, #3
    1238:	e51b2008 	ldr	r2, [fp, #-8]
    123c:	e0823003 	add	r3, r2, r3
    1240:	e50b3008 	str	r3, [fp, #-8]
    1244:	e51b3008 	ldr	r3, [fp, #-8]
    1248:	e51b2010 	ldr	r2, [fp, #-16]
    124c:	e5832004 	str	r2, [r3, #4]
    1250:	e59f2068 	ldr	r2, [pc, #104]	@ 12c0 <malloc+0x160>
    1254:	e51b300c 	ldr	r3, [fp, #-12]
    1258:	e5823000 	str	r3, [r2]
    125c:	e51b3008 	ldr	r3, [fp, #-8]
    1260:	e2833008 	add	r3, r3, #8
    1264:	ea000012 	b	12b4 <malloc+0x154>
    1268:	e59f3050 	ldr	r3, [pc, #80]	@ 12c0 <malloc+0x160>
    126c:	e5933000 	ldr	r3, [r3]
    1270:	e51b2008 	ldr	r2, [fp, #-8]
    1274:	e1520003 	cmp	r2, r3
    1278:	1a000007 	bne	129c <malloc+0x13c>
    127c:	e51b0010 	ldr	r0, [fp, #-16]
    1280:	ebffff94 	bl	10d8 <morecore>
    1284:	e50b0008 	str	r0, [fp, #-8]
    1288:	e51b3008 	ldr	r3, [fp, #-8]
    128c:	e3530000 	cmp	r3, #0
    1290:	1a000001 	bne	129c <malloc+0x13c>
    1294:	e3a03000 	mov	r3, #0
    1298:	ea000005 	b	12b4 <malloc+0x154>
    129c:	e51b3008 	ldr	r3, [fp, #-8]
    12a0:	e50b300c 	str	r3, [fp, #-12]
    12a4:	e51b3008 	ldr	r3, [fp, #-8]
    12a8:	e5933000 	ldr	r3, [r3]
    12ac:	e50b3008 	str	r3, [fp, #-8]
    12b0:	eaffffc8 	b	11d8 <malloc+0x78>
    12b4:	e1a00003 	mov	r0, r3
    12b8:	e24bd004 	sub	sp, fp, #4
    12bc:	e8bd8800 	pop	{fp, pc}
    12c0:	00001c74 	.word	0x00001c74
    12c4:	00001c6c 	.word	0x00001c6c
    12c8:	e3a0c0ff 	mov	ip, #255	@ 0xff
    12cc:	e01c2ba0 	ands	r2, ip, r0, lsr #23
    12d0:	101c3ba1 	andsne	r3, ip, r1, lsr #23
    12d4:	1132000c 	teqne	r2, ip
    12d8:	1133000c 	teqne	r3, ip
    12dc:	0a00003e 	beq	13dc <malloc+0x27c>
    12e0:	e0822003 	add	r2, r2, r3
    12e4:	e020c001 	eor	ip, r0, r1
    12e8:	e1b00480 	lsls	r0, r0, #9
    12ec:	11b01481 	lslsne	r1, r1, #9
    12f0:	0a000010 	beq	1338 <malloc+0x1d8>
    12f4:	e3a03302 	mov	r3, #134217728	@ 0x8000000
    12f8:	e18302a0 	orr	r0, r3, r0, lsr #5
    12fc:	e18312a1 	orr	r1, r3, r1, lsr #5
    1300:	e0813190 	umull	r3, r1, r0, r1
    1304:	e20c0102 	and	r0, ip, #-2147483648	@ 0x80000000
    1308:	e3510502 	cmp	r1, #8388608	@ 0x800000
    130c:	31a01081 	lslcc	r1, r1, #1
    1310:	31811fa3 	orrcc	r1, r1, r3, lsr #31
    1314:	31a03083 	lslcc	r3, r3, #1
    1318:	e1800001 	orr	r0, r0, r1
    131c:	e2c2207f 	sbc	r2, r2, #127	@ 0x7f
    1320:	e35200fd 	cmp	r2, #253	@ 0xfd
    1324:	8a00000f 	bhi	1368 <malloc+0x208>
    1328:	e3530102 	cmp	r3, #-2147483648	@ 0x80000000
    132c:	e0a00b82 	adc	r0, r0, r2, lsl #23
    1330:	03c00001 	biceq	r0, r0, #1
    1334:	e12fff1e 	bx	lr
    1338:	e3300000 	teq	r0, #0
    133c:	e20cc102 	and	ip, ip, #-2147483648	@ 0x80000000
    1340:	01a01481 	lsleq	r1, r1, #9
    1344:	e18c04a0 	orr	r0, ip, r0, lsr #9
    1348:	e18004a1 	orr	r0, r0, r1, lsr #9
    134c:	e252207f 	subs	r2, r2, #127	@ 0x7f
    1350:	c27230ff 	rsbsgt	r3, r2, #255	@ 0xff
    1354:	c1800b82 	orrgt	r0, r0, r2, lsl #23
    1358:	c12fff1e 	bxgt	lr
    135c:	e3800502 	orr	r0, r0, #8388608	@ 0x800000
    1360:	e3a03000 	mov	r3, #0
    1364:	e2522001 	subs	r2, r2, #1
    1368:	ca000035 	bgt	1444 <malloc+0x2e4>
    136c:	e3720019 	cmn	r2, #25
    1370:	d2000102 	andle	r0, r0, #-2147483648	@ 0x80000000
    1374:	d12fff1e 	bxle	lr
    1378:	e2622000 	rsb	r2, r2, #0
    137c:	e1b01080 	lsls	r1, r0, #1
    1380:	e1a01231 	lsr	r1, r1, r2
    1384:	e2622020 	rsb	r2, r2, #32
    1388:	e1a0c210 	lsl	ip, r0, r2
    138c:	e1b00061 	rrxs	r0, r1
    1390:	e2a00000 	adc	r0, r0, #0
    1394:	e193308c 	orrs	r3, r3, ip, lsl #1
    1398:	01c00fac 	biceq	r0, r0, ip, lsr #31
    139c:	e12fff1e 	bx	lr
    13a0:	e3320000 	teq	r2, #0
    13a4:	e200c102 	and	ip, r0, #-2147483648	@ 0x80000000
    13a8:	01a00080 	lsleq	r0, r0, #1
    13ac:	03100502 	tsteq	r0, #8388608	@ 0x800000
    13b0:	02422001 	subeq	r2, r2, #1
    13b4:	0afffffb 	beq	13a8 <malloc+0x248>
    13b8:	e180000c 	orr	r0, r0, ip
    13bc:	e3330000 	teq	r3, #0
    13c0:	e201c102 	and	ip, r1, #-2147483648	@ 0x80000000
    13c4:	01a01081 	lsleq	r1, r1, #1
    13c8:	03110502 	tsteq	r1, #8388608	@ 0x800000
    13cc:	02433001 	subeq	r3, r3, #1
    13d0:	0afffffb 	beq	13c4 <malloc+0x264>
    13d4:	e181100c 	orr	r1, r1, ip
    13d8:	eaffffc0 	b	12e0 <malloc+0x180>
    13dc:	e00c3ba1 	and	r3, ip, r1, lsr #23
    13e0:	e132000c 	teq	r2, ip
    13e4:	1133000c 	teqne	r3, ip
    13e8:	0a000005 	beq	1404 <malloc+0x2a4>
    13ec:	e3d0c102 	bics	ip, r0, #-2147483648	@ 0x80000000
    13f0:	13d1c102 	bicsne	ip, r1, #-2147483648	@ 0x80000000
    13f4:	1affffe9 	bne	13a0 <malloc+0x240>
    13f8:	e0200001 	eor	r0, r0, r1
    13fc:	e2000102 	and	r0, r0, #-2147483648	@ 0x80000000
    1400:	e12fff1e 	bx	lr
    1404:	e3300000 	teq	r0, #0
    1408:	13300102 	teqne	r0, #-2147483648	@ 0x80000000
    140c:	01a00001 	moveq	r0, r1
    1410:	13310000 	teqne	r1, #0
    1414:	13310102 	teqne	r1, #-2147483648	@ 0x80000000
    1418:	0a00000d 	beq	1454 <malloc+0x2f4>
    141c:	e132000c 	teq	r2, ip
    1420:	1a000001 	bne	142c <malloc+0x2cc>
    1424:	e1b02480 	lsls	r2, r0, #9
    1428:	1a000009 	bne	1454 <malloc+0x2f4>
    142c:	e133000c 	teq	r3, ip
    1430:	1a000002 	bne	1440 <malloc+0x2e0>
    1434:	e1b03481 	lsls	r3, r1, #9
    1438:	11a00001 	movne	r0, r1
    143c:	1a000004 	bne	1454 <malloc+0x2f4>
    1440:	e0200001 	eor	r0, r0, r1
    1444:	e2000102 	and	r0, r0, #-2147483648	@ 0x80000000
    1448:	e380047f 	orr	r0, r0, #2130706432	@ 0x7f000000
    144c:	e3800502 	orr	r0, r0, #8388608	@ 0x800000
    1450:	e12fff1e 	bx	lr
    1454:	e380047f 	orr	r0, r0, #2130706432	@ 0x7f000000
    1458:	e3800503 	orr	r0, r0, #12582912	@ 0xc00000
    145c:	e12fff1e 	bx	lr

00001460 <__udivsi3>:
    1460:	e2512001 	subs	r2, r1, #1
    1464:	012fff1e 	bxeq	lr
    1468:	3a000036 	bcc	1548 <__udivsi3+0xe8>
    146c:	e1500001 	cmp	r0, r1
    1470:	9a000022 	bls	1500 <__udivsi3+0xa0>
    1474:	e1110002 	tst	r1, r2
    1478:	0a000023 	beq	150c <__udivsi3+0xac>
    147c:	e311020e 	tst	r1, #-536870912	@ 0xe0000000
    1480:	01a01181 	lsleq	r1, r1, #3
    1484:	03a03008 	moveq	r3, #8
    1488:	13a03001 	movne	r3, #1
    148c:	e3510201 	cmp	r1, #268435456	@ 0x10000000
    1490:	31510000 	cmpcc	r1, r0
    1494:	31a01201 	lslcc	r1, r1, #4
    1498:	31a03203 	lslcc	r3, r3, #4
    149c:	3afffffa 	bcc	148c <__udivsi3+0x2c>
    14a0:	e3510102 	cmp	r1, #-2147483648	@ 0x80000000
    14a4:	31510000 	cmpcc	r1, r0
    14a8:	31a01081 	lslcc	r1, r1, #1
    14ac:	31a03083 	lslcc	r3, r3, #1
    14b0:	3afffffa 	bcc	14a0 <__udivsi3+0x40>
    14b4:	e3a02000 	mov	r2, #0
    14b8:	e1500001 	cmp	r0, r1
    14bc:	20400001 	subcs	r0, r0, r1
    14c0:	21822003 	orrcs	r2, r2, r3
    14c4:	e15000a1 	cmp	r0, r1, lsr #1
    14c8:	204000a1 	subcs	r0, r0, r1, lsr #1
    14cc:	218220a3 	orrcs	r2, r2, r3, lsr #1
    14d0:	e1500121 	cmp	r0, r1, lsr #2
    14d4:	20400121 	subcs	r0, r0, r1, lsr #2
    14d8:	21822123 	orrcs	r2, r2, r3, lsr #2
    14dc:	e15001a1 	cmp	r0, r1, lsr #3
    14e0:	204001a1 	subcs	r0, r0, r1, lsr #3
    14e4:	218221a3 	orrcs	r2, r2, r3, lsr #3
    14e8:	e3500000 	cmp	r0, #0
    14ec:	11b03223 	lsrsne	r3, r3, #4
    14f0:	11a01221 	lsrne	r1, r1, #4
    14f4:	1affffef 	bne	14b8 <__udivsi3+0x58>
    14f8:	e1a00002 	mov	r0, r2
    14fc:	e12fff1e 	bx	lr
    1500:	03a00001 	moveq	r0, #1
    1504:	13a00000 	movne	r0, #0
    1508:	e12fff1e 	bx	lr
    150c:	e3510801 	cmp	r1, #65536	@ 0x10000
    1510:	21a01821 	lsrcs	r1, r1, #16
    1514:	23a02010 	movcs	r2, #16
    1518:	33a02000 	movcc	r2, #0
    151c:	e3510c01 	cmp	r1, #256	@ 0x100
    1520:	21a01421 	lsrcs	r1, r1, #8
    1524:	22822008 	addcs	r2, r2, #8
    1528:	e3510010 	cmp	r1, #16
    152c:	21a01221 	lsrcs	r1, r1, #4
    1530:	22822004 	addcs	r2, r2, #4
    1534:	e3510004 	cmp	r1, #4
    1538:	82822003 	addhi	r2, r2, #3
    153c:	908220a1 	addls	r2, r2, r1, lsr #1
    1540:	e1a00230 	lsr	r0, r0, r2
    1544:	e12fff1e 	bx	lr
    1548:	e3500000 	cmp	r0, #0
    154c:	13e00000 	mvnne	r0, #0
    1550:	ea000007 	b	1574 <__aeabi_idiv0>

00001554 <__aeabi_uidivmod>:
    1554:	e3510000 	cmp	r1, #0
    1558:	0afffffa 	beq	1548 <__udivsi3+0xe8>
    155c:	e92d4003 	push	{r0, r1, lr}
    1560:	ebffffbe 	bl	1460 <__udivsi3>
    1564:	e8bd4006 	pop	{r1, r2, lr}
    1568:	e0030092 	mul	r3, r2, r0
    156c:	e0411003 	sub	r1, r1, r3
    1570:	e12fff1e 	bx	lr

00001574 <__aeabi_idiv0>:
    1574:	e12fff1e 	bx	lr

00001578 <__aeabi_frsub>:
    1578:	e2200102 	eor	r0, r0, #-2147483648	@ 0x80000000
    157c:	ea000000 	b	1584 <__addsf3>

00001580 <__aeabi_fsub>:
    1580:	e2211102 	eor	r1, r1, #-2147483648	@ 0x80000000

00001584 <__addsf3>:
    1584:	e1b02080 	lsls	r2, r0, #1
    1588:	11b03081 	lslsne	r3, r1, #1
    158c:	11320003 	teqne	r2, r3
    1590:	11f0cc42 	mvnsne	ip, r2, asr #24
    1594:	11f0cc43 	mvnsne	ip, r3, asr #24
    1598:	0a000047 	beq	16bc <__addsf3+0x138>
    159c:	e1a02c22 	lsr	r2, r2, #24
    15a0:	e0723c23 	rsbs	r3, r2, r3, lsr #24
    15a4:	c0822003 	addgt	r2, r2, r3
    15a8:	c0201001 	eorgt	r1, r0, r1
    15ac:	c0210000 	eorgt	r0, r1, r0
    15b0:	c0201001 	eorgt	r1, r0, r1
    15b4:	b2633000 	rsblt	r3, r3, #0
    15b8:	e3530019 	cmp	r3, #25
    15bc:	812fff1e 	bxhi	lr
    15c0:	e3100102 	tst	r0, #-2147483648	@ 0x80000000
    15c4:	e3800502 	orr	r0, r0, #8388608	@ 0x800000
    15c8:	e3c004ff 	bic	r0, r0, #-16777216	@ 0xff000000
    15cc:	12600000 	rsbne	r0, r0, #0
    15d0:	e3110102 	tst	r1, #-2147483648	@ 0x80000000
    15d4:	e3811502 	orr	r1, r1, #8388608	@ 0x800000
    15d8:	e3c114ff 	bic	r1, r1, #-16777216	@ 0xff000000
    15dc:	12611000 	rsbne	r1, r1, #0
    15e0:	e1320003 	teq	r2, r3
    15e4:	0a00002e 	beq	16a4 <__addsf3+0x120>
    15e8:	e2422001 	sub	r2, r2, #1
    15ec:	e0900351 	adds	r0, r0, r1, asr r3
    15f0:	e2633020 	rsb	r3, r3, #32
    15f4:	e1a01311 	lsl	r1, r1, r3
    15f8:	e2003102 	and	r3, r0, #-2147483648	@ 0x80000000
    15fc:	5a000001 	bpl	1608 <__addsf3+0x84>
    1600:	e2711000 	rsbs	r1, r1, #0
    1604:	e2e00000 	rsc	r0, r0, #0
    1608:	e3500502 	cmp	r0, #8388608	@ 0x800000
    160c:	3a00000b 	bcc	1640 <__addsf3+0xbc>
    1610:	e3500401 	cmp	r0, #16777216	@ 0x1000000
    1614:	3a000004 	bcc	162c <__addsf3+0xa8>
    1618:	e1b000a0 	lsrs	r0, r0, #1
    161c:	e1a01061 	rrx	r1, r1
    1620:	e2822001 	add	r2, r2, #1
    1624:	e35200fe 	cmp	r2, #254	@ 0xfe
    1628:	2a000038 	bcs	1710 <__addsf3+0x18c>
    162c:	e3510102 	cmp	r1, #-2147483648	@ 0x80000000
    1630:	e0a00b82 	adc	r0, r0, r2, lsl #23
    1634:	03c00001 	biceq	r0, r0, #1
    1638:	e1800003 	orr	r0, r0, r3
    163c:	e12fff1e 	bx	lr
    1640:	e1b01081 	lsls	r1, r1, #1
    1644:	e0a00000 	adc	r0, r0, r0
    1648:	e2522001 	subs	r2, r2, #1
    164c:	23500502 	cmpcs	r0, #8388608	@ 0x800000
    1650:	2afffff5 	bcs	162c <__addsf3+0xa8>
    1654:	e1b0c620 	lsrs	ip, r0, #12
    1658:	01a00600 	lsleq	r0, r0, #12
    165c:	0242200c 	subeq	r2, r2, #12
    1660:	e31008ff 	tst	r0, #16711680	@ 0xff0000
    1664:	01a00400 	lsleq	r0, r0, #8
    1668:	02422008 	subeq	r2, r2, #8
    166c:	e310060f 	tst	r0, #15728640	@ 0xf00000
    1670:	01a00200 	lsleq	r0, r0, #4
    1674:	02422004 	subeq	r2, r2, #4
    1678:	e3100503 	tst	r0, #12582912	@ 0xc00000
    167c:	01a00100 	lsleq	r0, r0, #2
    1680:	02422002 	subeq	r2, r2, #2
    1684:	e3500502 	cmp	r0, #8388608	@ 0x800000
    1688:	31a00080 	lslcc	r0, r0, #1
    168c:	e2d22000 	sbcs	r2, r2, #0
    1690:	a0800b82 	addge	r0, r0, r2, lsl #23
    1694:	b2622000 	rsblt	r2, r2, #0
    1698:	a1800003 	orrge	r0, r0, r3
    169c:	b1830230 	orrlt	r0, r3, r0, lsr r2
    16a0:	e12fff1e 	bx	lr
    16a4:	e3320000 	teq	r2, #0
    16a8:	e2211502 	eor	r1, r1, #8388608	@ 0x800000
    16ac:	02200502 	eoreq	r0, r0, #8388608	@ 0x800000
    16b0:	02822001 	addeq	r2, r2, #1
    16b4:	12433001 	subne	r3, r3, #1
    16b8:	eaffffca 	b	15e8 <__addsf3+0x64>
    16bc:	e1a03081 	lsl	r3, r1, #1
    16c0:	e1f0cc42 	mvns	ip, r2, asr #24
    16c4:	11f0cc43 	mvnsne	ip, r3, asr #24
    16c8:	0a000013 	beq	171c <__addsf3+0x198>
    16cc:	e1320003 	teq	r2, r3
    16d0:	0a000002 	beq	16e0 <__addsf3+0x15c>
    16d4:	e3320000 	teq	r2, #0
    16d8:	01a00001 	moveq	r0, r1
    16dc:	e12fff1e 	bx	lr
    16e0:	e1300001 	teq	r0, r1
    16e4:	13a00000 	movne	r0, #0
    16e8:	112fff1e 	bxne	lr
    16ec:	e31204ff 	tst	r2, #-16777216	@ 0xff000000
    16f0:	1a000002 	bne	1700 <__addsf3+0x17c>
    16f4:	e1b00080 	lsls	r0, r0, #1
    16f8:	23800102 	orrcs	r0, r0, #-2147483648	@ 0x80000000
    16fc:	e12fff1e 	bx	lr
    1700:	e2922402 	adds	r2, r2, #33554432	@ 0x2000000
    1704:	32800502 	addcc	r0, r0, #8388608	@ 0x800000
    1708:	312fff1e 	bxcc	lr
    170c:	e2003102 	and	r3, r0, #-2147483648	@ 0x80000000
    1710:	e383047f 	orr	r0, r3, #2130706432	@ 0x7f000000
    1714:	e3800502 	orr	r0, r0, #8388608	@ 0x800000
    1718:	e12fff1e 	bx	lr
    171c:	e1f02c42 	mvns	r2, r2, asr #24
    1720:	11a00001 	movne	r0, r1
    1724:	01f03c43 	mvnseq	r3, r3, asr #24
    1728:	11a01000 	movne	r1, r0
    172c:	e1b02480 	lsls	r2, r0, #9
    1730:	01b03481 	lslseq	r3, r1, #9
    1734:	01300001 	teqeq	r0, r1
    1738:	13800501 	orrne	r0, r0, #4194304	@ 0x400000
    173c:	e12fff1e 	bx	lr

00001740 <__aeabi_ui2f>:
    1740:	e3a03000 	mov	r3, #0
    1744:	ea000001 	b	1750 <__aeabi_i2f+0x8>

00001748 <__aeabi_i2f>:
    1748:	e2103102 	ands	r3, r0, #-2147483648	@ 0x80000000
    174c:	42600000 	rsbmi	r0, r0, #0
    1750:	e1b0c000 	movs	ip, r0
    1754:	012fff1e 	bxeq	lr
    1758:	e383344b 	orr	r3, r3, #1258291200	@ 0x4b000000
    175c:	e1a01000 	mov	r1, r0
    1760:	e3a00000 	mov	r0, #0
    1764:	ea00000f 	b	17a8 <__aeabi_l2f+0x30>

00001768 <__aeabi_ul2f>:
    1768:	e1902001 	orrs	r2, r0, r1
    176c:	012fff1e 	bxeq	lr
    1770:	e3a03000 	mov	r3, #0
    1774:	ea000005 	b	1790 <__aeabi_l2f+0x18>

00001778 <__aeabi_l2f>:
    1778:	e1902001 	orrs	r2, r0, r1
    177c:	012fff1e 	bxeq	lr
    1780:	e2113102 	ands	r3, r1, #-2147483648	@ 0x80000000
    1784:	5a000001 	bpl	1790 <__aeabi_l2f+0x18>
    1788:	e2700000 	rsbs	r0, r0, #0
    178c:	e2e11000 	rsc	r1, r1, #0
    1790:	e1b0c001 	movs	ip, r1
    1794:	01a0c000 	moveq	ip, r0
    1798:	01a01000 	moveq	r1, r0
    179c:	03a00000 	moveq	r0, #0
    17a0:	e383345b 	orr	r3, r3, #1526726656	@ 0x5b000000
    17a4:	02433201 	subeq	r3, r3, #268435456	@ 0x10000000
    17a8:	e2433502 	sub	r3, r3, #8388608	@ 0x800000
    17ac:	e3a02017 	mov	r2, #23
    17b0:	e35c0801 	cmp	ip, #65536	@ 0x10000
    17b4:	21a0c82c 	lsrcs	ip, ip, #16
    17b8:	22422010 	subcs	r2, r2, #16
    17bc:	e35c0c01 	cmp	ip, #256	@ 0x100
    17c0:	21a0c42c 	lsrcs	ip, ip, #8
    17c4:	22422008 	subcs	r2, r2, #8
    17c8:	e35c0010 	cmp	ip, #16
    17cc:	21a0c22c 	lsrcs	ip, ip, #4
    17d0:	22422004 	subcs	r2, r2, #4
    17d4:	e35c0004 	cmp	ip, #4
    17d8:	22422002 	subcs	r2, r2, #2
    17dc:	304220ac 	subcc	r2, r2, ip, lsr #1
    17e0:	e05221ac 	subs	r2, r2, ip, lsr #3
    17e4:	e0433b82 	sub	r3, r3, r2, lsl #23
    17e8:	ba000006 	blt	1808 <__aeabi_l2f+0x90>
    17ec:	e0833211 	add	r3, r3, r1, lsl r2
    17f0:	e1a0c210 	lsl	ip, r0, r2
    17f4:	e2622020 	rsb	r2, r2, #32
    17f8:	e35c0102 	cmp	ip, #-2147483648	@ 0x80000000
    17fc:	e0a30230 	adc	r0, r3, r0, lsr r2
    1800:	03c00001 	biceq	r0, r0, #1
    1804:	e12fff1e 	bx	lr
    1808:	e2822020 	add	r2, r2, #32
    180c:	e1a0c211 	lsl	ip, r1, r2
    1810:	e2622020 	rsb	r2, r2, #32
    1814:	e190008c 	orrs	r0, r0, ip, lsl #1
    1818:	e0a30231 	adc	r0, r3, r1, lsr r2
    181c:	01c00fac 	biceq	r0, r0, ip, lsr #31
    1820:	e12fff1e 	bx	lr

00001824 <__aeabi_fmul>:
    1824:	e3a0c0ff 	mov	ip, #255	@ 0xff
    1828:	e01c2ba0 	ands	r2, ip, r0, lsr #23
    182c:	101c3ba1 	andsne	r3, ip, r1, lsr #23
    1830:	1132000c 	teqne	r2, ip
    1834:	1133000c 	teqne	r3, ip
    1838:	0a00003e 	beq	1938 <__aeabi_fmul+0x114>
    183c:	e0822003 	add	r2, r2, r3
    1840:	e020c001 	eor	ip, r0, r1
    1844:	e1b00480 	lsls	r0, r0, #9
    1848:	11b01481 	lslsne	r1, r1, #9
    184c:	0a000010 	beq	1894 <__aeabi_fmul+0x70>
    1850:	e3a03302 	mov	r3, #134217728	@ 0x8000000
    1854:	e18302a0 	orr	r0, r3, r0, lsr #5
    1858:	e18312a1 	orr	r1, r3, r1, lsr #5
    185c:	e0813190 	umull	r3, r1, r0, r1
    1860:	e20c0102 	and	r0, ip, #-2147483648	@ 0x80000000
    1864:	e3510502 	cmp	r1, #8388608	@ 0x800000
    1868:	31a01081 	lslcc	r1, r1, #1
    186c:	31811fa3 	orrcc	r1, r1, r3, lsr #31
    1870:	31a03083 	lslcc	r3, r3, #1
    1874:	e1800001 	orr	r0, r0, r1
    1878:	e2c2207f 	sbc	r2, r2, #127	@ 0x7f
    187c:	e35200fd 	cmp	r2, #253	@ 0xfd
    1880:	8a00000f 	bhi	18c4 <__aeabi_fmul+0xa0>
    1884:	e3530102 	cmp	r3, #-2147483648	@ 0x80000000
    1888:	e0a00b82 	adc	r0, r0, r2, lsl #23
    188c:	03c00001 	biceq	r0, r0, #1
    1890:	e12fff1e 	bx	lr
    1894:	e3300000 	teq	r0, #0
    1898:	e20cc102 	and	ip, ip, #-2147483648	@ 0x80000000
    189c:	01a01481 	lsleq	r1, r1, #9
    18a0:	e18c04a0 	orr	r0, ip, r0, lsr #9
    18a4:	e18004a1 	orr	r0, r0, r1, lsr #9
    18a8:	e252207f 	subs	r2, r2, #127	@ 0x7f
    18ac:	c27230ff 	rsbsgt	r3, r2, #255	@ 0xff
    18b0:	c1800b82 	orrgt	r0, r0, r2, lsl #23
    18b4:	c12fff1e 	bxgt	lr
    18b8:	e3800502 	orr	r0, r0, #8388608	@ 0x800000
    18bc:	e3a03000 	mov	r3, #0
    18c0:	e2522001 	subs	r2, r2, #1
    18c4:	ca000035 	bgt	19a0 <__aeabi_fmul+0x17c>
    18c8:	e3720019 	cmn	r2, #25
    18cc:	d2000102 	andle	r0, r0, #-2147483648	@ 0x80000000
    18d0:	d12fff1e 	bxle	lr
    18d4:	e2622000 	rsb	r2, r2, #0
    18d8:	e1b01080 	lsls	r1, r0, #1
    18dc:	e1a01231 	lsr	r1, r1, r2
    18e0:	e2622020 	rsb	r2, r2, #32
    18e4:	e1a0c210 	lsl	ip, r0, r2
    18e8:	e1b00061 	rrxs	r0, r1
    18ec:	e2a00000 	adc	r0, r0, #0
    18f0:	e193308c 	orrs	r3, r3, ip, lsl #1
    18f4:	01c00fac 	biceq	r0, r0, ip, lsr #31
    18f8:	e12fff1e 	bx	lr
    18fc:	e3320000 	teq	r2, #0
    1900:	e200c102 	and	ip, r0, #-2147483648	@ 0x80000000
    1904:	01a00080 	lsleq	r0, r0, #1
    1908:	03100502 	tsteq	r0, #8388608	@ 0x800000
    190c:	02422001 	subeq	r2, r2, #1
    1910:	0afffffb 	beq	1904 <__aeabi_fmul+0xe0>
    1914:	e180000c 	orr	r0, r0, ip
    1918:	e3330000 	teq	r3, #0
    191c:	e201c102 	and	ip, r1, #-2147483648	@ 0x80000000
    1920:	01a01081 	lsleq	r1, r1, #1
    1924:	03110502 	tsteq	r1, #8388608	@ 0x800000
    1928:	02433001 	subeq	r3, r3, #1
    192c:	0afffffb 	beq	1920 <__aeabi_fmul+0xfc>
    1930:	e181100c 	orr	r1, r1, ip
    1934:	eaffffc0 	b	183c <__aeabi_fmul+0x18>
    1938:	e00c3ba1 	and	r3, ip, r1, lsr #23
    193c:	e132000c 	teq	r2, ip
    1940:	1133000c 	teqne	r3, ip
    1944:	0a000005 	beq	1960 <__aeabi_fmul+0x13c>
    1948:	e3d0c102 	bics	ip, r0, #-2147483648	@ 0x80000000
    194c:	13d1c102 	bicsne	ip, r1, #-2147483648	@ 0x80000000
    1950:	1affffe9 	bne	18fc <__aeabi_fmul+0xd8>
    1954:	e0200001 	eor	r0, r0, r1
    1958:	e2000102 	and	r0, r0, #-2147483648	@ 0x80000000
    195c:	e12fff1e 	bx	lr
    1960:	e3300000 	teq	r0, #0
    1964:	13300102 	teqne	r0, #-2147483648	@ 0x80000000
    1968:	01a00001 	moveq	r0, r1
    196c:	13310000 	teqne	r1, #0
    1970:	13310102 	teqne	r1, #-2147483648	@ 0x80000000
    1974:	0a00000d 	beq	19b0 <__aeabi_fmul+0x18c>
    1978:	e132000c 	teq	r2, ip
    197c:	1a000001 	bne	1988 <__aeabi_fmul+0x164>
    1980:	e1b02480 	lsls	r2, r0, #9
    1984:	1a000009 	bne	19b0 <__aeabi_fmul+0x18c>
    1988:	e133000c 	teq	r3, ip
    198c:	1a000002 	bne	199c <__aeabi_fmul+0x178>
    1990:	e1b03481 	lsls	r3, r1, #9
    1994:	11a00001 	movne	r0, r1
    1998:	1a000004 	bne	19b0 <__aeabi_fmul+0x18c>
    199c:	e0200001 	eor	r0, r0, r1
    19a0:	e2000102 	and	r0, r0, #-2147483648	@ 0x80000000
    19a4:	e380047f 	orr	r0, r0, #2130706432	@ 0x7f000000
    19a8:	e3800502 	orr	r0, r0, #8388608	@ 0x800000
    19ac:	e12fff1e 	bx	lr
    19b0:	e380047f 	orr	r0, r0, #2130706432	@ 0x7f000000
    19b4:	e3800503 	orr	r0, r0, #12582912	@ 0xc00000
    19b8:	e12fff1e 	bx	lr

000019bc <__aeabi_fdiv>:
    19bc:	e3a0c0ff 	mov	ip, #255	@ 0xff
    19c0:	e01c2ba0 	ands	r2, ip, r0, lsr #23
    19c4:	101c3ba1 	andsne	r3, ip, r1, lsr #23
    19c8:	1132000c 	teqne	r2, ip
    19cc:	1133000c 	teqne	r3, ip
    19d0:	0a00003a 	beq	1ac0 <__aeabi_fdiv+0x104>
    19d4:	e0422003 	sub	r2, r2, r3
    19d8:	e020c001 	eor	ip, r0, r1
    19dc:	e1b01481 	lsls	r1, r1, #9
    19e0:	e1a00480 	lsl	r0, r0, #9
    19e4:	0a00001c 	beq	1a5c <__aeabi_fdiv+0xa0>
    19e8:	e3a03201 	mov	r3, #268435456	@ 0x10000000
    19ec:	e1831221 	orr	r1, r3, r1, lsr #4
    19f0:	e1833220 	orr	r3, r3, r0, lsr #4
    19f4:	e20c0102 	and	r0, ip, #-2147483648	@ 0x80000000
    19f8:	e1530001 	cmp	r3, r1
    19fc:	31a03083 	lslcc	r3, r3, #1
    1a00:	e2a2207d 	adc	r2, r2, #125	@ 0x7d
    1a04:	e3a0c502 	mov	ip, #8388608	@ 0x800000
    1a08:	e1530001 	cmp	r3, r1
    1a0c:	20433001 	subcs	r3, r3, r1
    1a10:	2180000c 	orrcs	r0, r0, ip
    1a14:	e15300a1 	cmp	r3, r1, lsr #1
    1a18:	204330a1 	subcs	r3, r3, r1, lsr #1
    1a1c:	218000ac 	orrcs	r0, r0, ip, lsr #1
    1a20:	e1530121 	cmp	r3, r1, lsr #2
    1a24:	20433121 	subcs	r3, r3, r1, lsr #2
    1a28:	2180012c 	orrcs	r0, r0, ip, lsr #2
    1a2c:	e15301a1 	cmp	r3, r1, lsr #3
    1a30:	204331a1 	subcs	r3, r3, r1, lsr #3
    1a34:	218001ac 	orrcs	r0, r0, ip, lsr #3
    1a38:	e1b03203 	lsls	r3, r3, #4
    1a3c:	11b0c22c 	lsrsne	ip, ip, #4
    1a40:	1afffff0 	bne	1a08 <__aeabi_fdiv+0x4c>
    1a44:	e35200fd 	cmp	r2, #253	@ 0xfd
    1a48:	8affff9d 	bhi	18c4 <__aeabi_fmul+0xa0>
    1a4c:	e1530001 	cmp	r3, r1
    1a50:	e0a00b82 	adc	r0, r0, r2, lsl #23
    1a54:	03c00001 	biceq	r0, r0, #1
    1a58:	e12fff1e 	bx	lr
    1a5c:	e20cc102 	and	ip, ip, #-2147483648	@ 0x80000000
    1a60:	e18c04a0 	orr	r0, ip, r0, lsr #9
    1a64:	e292207f 	adds	r2, r2, #127	@ 0x7f
    1a68:	c27230ff 	rsbsgt	r3, r2, #255	@ 0xff
    1a6c:	c1800b82 	orrgt	r0, r0, r2, lsl #23
    1a70:	c12fff1e 	bxgt	lr
    1a74:	e3800502 	orr	r0, r0, #8388608	@ 0x800000
    1a78:	e3a03000 	mov	r3, #0
    1a7c:	e2522001 	subs	r2, r2, #1
    1a80:	eaffff8f 	b	18c4 <__aeabi_fmul+0xa0>
    1a84:	e3320000 	teq	r2, #0
    1a88:	e200c102 	and	ip, r0, #-2147483648	@ 0x80000000
    1a8c:	01a00080 	lsleq	r0, r0, #1
    1a90:	03100502 	tsteq	r0, #8388608	@ 0x800000
    1a94:	02422001 	subeq	r2, r2, #1
    1a98:	0afffffb 	beq	1a8c <__aeabi_fdiv+0xd0>
    1a9c:	e180000c 	orr	r0, r0, ip
    1aa0:	e3330000 	teq	r3, #0
    1aa4:	e201c102 	and	ip, r1, #-2147483648	@ 0x80000000
    1aa8:	01a01081 	lsleq	r1, r1, #1
    1aac:	03110502 	tsteq	r1, #8388608	@ 0x800000
    1ab0:	02433001 	subeq	r3, r3, #1
    1ab4:	0afffffb 	beq	1aa8 <__aeabi_fdiv+0xec>
    1ab8:	e181100c 	orr	r1, r1, ip
    1abc:	eaffffc4 	b	19d4 <__aeabi_fdiv+0x18>
    1ac0:	e00c3ba1 	and	r3, ip, r1, lsr #23
    1ac4:	e132000c 	teq	r2, ip
    1ac8:	1a000005 	bne	1ae4 <__aeabi_fdiv+0x128>
    1acc:	e1b02480 	lsls	r2, r0, #9
    1ad0:	1affffb6 	bne	19b0 <__aeabi_fmul+0x18c>
    1ad4:	e133000c 	teq	r3, ip
    1ad8:	1affffaf 	bne	199c <__aeabi_fmul+0x178>
    1adc:	e1a00001 	mov	r0, r1
    1ae0:	eaffffb2 	b	19b0 <__aeabi_fmul+0x18c>
    1ae4:	e133000c 	teq	r3, ip
    1ae8:	1a000003 	bne	1afc <__aeabi_fdiv+0x140>
    1aec:	e1b03481 	lsls	r3, r1, #9
    1af0:	0affff97 	beq	1954 <__aeabi_fmul+0x130>
    1af4:	e1a00001 	mov	r0, r1
    1af8:	eaffffac 	b	19b0 <__aeabi_fmul+0x18c>
    1afc:	e3d0c102 	bics	ip, r0, #-2147483648	@ 0x80000000
    1b00:	13d1c102 	bicsne	ip, r1, #-2147483648	@ 0x80000000
    1b04:	1affffde 	bne	1a84 <__aeabi_fdiv+0xc8>
    1b08:	e3d02102 	bics	r2, r0, #-2147483648	@ 0x80000000
    1b0c:	1affffa2 	bne	199c <__aeabi_fmul+0x178>
    1b10:	e3d13102 	bics	r3, r1, #-2147483648	@ 0x80000000
    1b14:	1affff8e 	bne	1954 <__aeabi_fmul+0x130>
    1b18:	eaffffa4 	b	19b0 <__aeabi_fmul+0x18c>

00001b1c <__aeabi_f2iz>:
    1b1c:	e1a02080 	lsl	r2, r0, #1
    1b20:	e352047f 	cmp	r2, #2130706432	@ 0x7f000000
    1b24:	3a000008 	bcc	1b4c <__aeabi_f2iz+0x30>
    1b28:	e3a0309e 	mov	r3, #158	@ 0x9e
    1b2c:	e0532c22 	subs	r2, r3, r2, lsr #24
    1b30:	9a000007 	bls	1b54 <__aeabi_f2iz+0x38>
    1b34:	e1a03400 	lsl	r3, r0, #8
    1b38:	e3833102 	orr	r3, r3, #-2147483648	@ 0x80000000
    1b3c:	e3100102 	tst	r0, #-2147483648	@ 0x80000000
    1b40:	e1a00233 	lsr	r0, r3, r2
    1b44:	12600000 	rsbne	r0, r0, #0
    1b48:	e12fff1e 	bx	lr
    1b4c:	e3a00000 	mov	r0, #0
    1b50:	e12fff1e 	bx	lr
    1b54:	e3720061 	cmn	r2, #97	@ 0x61
    1b58:	1a000001 	bne	1b64 <__aeabi_f2iz+0x48>
    1b5c:	e1b02480 	lsls	r2, r0, #9
    1b60:	1a000002 	bne	1b70 <__aeabi_f2iz+0x54>
    1b64:	e2100102 	ands	r0, r0, #-2147483648	@ 0x80000000
    1b68:	03e00102 	mvneq	r0, #-2147483648	@ 0x80000000
    1b6c:	e12fff1e 	bx	lr
    1b70:	e3a00000 	mov	r0, #0
    1b74:	e12fff1e 	bx	lr
