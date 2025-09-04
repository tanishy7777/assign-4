
_test:     file format elf32-littlearm


Disassembly of section .text:

00000000 <main>:
       0:	e92d4810 	push	{r4, fp, lr}
       4:	e28db008 	add	fp, sp, #8
       8:	e24dde53 	sub	sp, sp, #1328	@ 0x530
       c:	e24dd004 	sub	sp, sp, #4
      10:	e50b0528 	str	r0, [fp, #-1320]	@ 0xfffffad8
      14:	e50b152c 	str	r1, [fp, #-1324]	@ 0xfffffad4
      18:	eb000202 	bl	828 <fork>
      1c:	e50b001c 	str	r0, [fp, #-28]	@ 0xffffffe4
      20:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
      24:	e3530000 	cmp	r3, #0
      28:	1a000004 	bne	40 <main+0x40>
      2c:	e59f12f8 	ldr	r1, [pc, #760]	@ 32c <main+0x32c>
      30:	e3a00001 	mov	r0, #1
      34:	eb000338 	bl	d1c <printf>
      38:	e1a00000 	nop			@ (mov r0, r0)
      3c:	eafffffd 	b	38 <main+0x38>
      40:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
      44:	e3530000 	cmp	r3, #0
      48:	aa000003 	bge	5c <main+0x5c>
      4c:	e59f12dc 	ldr	r1, [pc, #732]	@ 330 <main+0x330>
      50:	e3a00001 	mov	r0, #1
      54:	eb000330 	bl	d1c <printf>
      58:	eb0001fb 	bl	84c <exit>
      5c:	e51b101c 	ldr	r1, [fp, #-28]	@ 0xffffffe4
      60:	e3a00010 	mov	r0, #16
      64:	eb0002be 	bl	b64 <setticket>
      68:	eb0001ee 	bl	828 <fork>
      6c:	e50b0020 	str	r0, [fp, #-32]	@ 0xffffffe0
      70:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
      74:	e3530000 	cmp	r3, #0
      78:	1a000004 	bne	90 <main+0x90>
      7c:	e59f12b0 	ldr	r1, [pc, #688]	@ 334 <main+0x334>
      80:	e3a00001 	mov	r0, #1
      84:	eb000324 	bl	d1c <printf>
      88:	e1a00000 	nop			@ (mov r0, r0)
      8c:	eafffffd 	b	88 <main+0x88>
      90:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
      94:	e3530000 	cmp	r3, #0
      98:	aa000003 	bge	ac <main+0xac>
      9c:	e59f128c 	ldr	r1, [pc, #652]	@ 330 <main+0x330>
      a0:	e3a00001 	mov	r0, #1
      a4:	eb00031c 	bl	d1c <printf>
      a8:	eb0001e7 	bl	84c <exit>
      ac:	e51b1020 	ldr	r1, [fp, #-32]	@ 0xffffffe0
      b0:	e3a00004 	mov	r0, #4
      b4:	eb0002aa 	bl	b64 <setticket>
      b8:	e3a00064 	mov	r0, #100	@ 0x64
      bc:	eb000284 	bl	ad4 <sleep>
      c0:	e24b3e51 	sub	r3, fp, #1296	@ 0x510
      c4:	e243300c 	sub	r3, r3, #12
      c8:	e2433008 	sub	r3, r3, #8
      cc:	e1a00003 	mov	r0, r3
      d0:	eb0002ac 	bl	b88 <getpinfo>
      d4:	e1a03000 	mov	r3, r0
      d8:	e3530000 	cmp	r3, #0
      dc:	aa000003 	bge	f0 <main+0xf0>
      e0:	e59f1250 	ldr	r1, [pc, #592]	@ 338 <main+0x338>
      e4:	e3a00001 	mov	r0, #1
      e8:	eb00030b 	bl	d1c <printf>
      ec:	eb0001d6 	bl	84c <exit>
      f0:	e3a03000 	mov	r3, #0
      f4:	e50b3010 	str	r3, [fp, #-16]
      f8:	e3a03000 	mov	r3, #0
      fc:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     100:	e59f1234 	ldr	r1, [pc, #564]	@ 33c <main+0x33c>
     104:	e3a00001 	mov	r0, #1
     108:	eb000303 	bl	d1c <printf>
     10c:	e3a03000 	mov	r3, #0
     110:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     114:	ea000050 	b	25c <main+0x25c>
     118:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     11c:	e1a03103 	lsl	r3, r3, #2
     120:	e243300c 	sub	r3, r3, #12
     124:	e083300b 	add	r3, r3, fp
     128:	e5133518 	ldr	r3, [r3, #-1304]	@ 0xfffffae8
     12c:	e3530000 	cmp	r3, #0
     130:	0a000045 	beq	24c <main+0x24c>
     134:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     138:	e2833040 	add	r3, r3, #64	@ 0x40
     13c:	e1a03103 	lsl	r3, r3, #2
     140:	e243300c 	sub	r3, r3, #12
     144:	e083300b 	add	r3, r3, fp
     148:	e5133518 	ldr	r3, [r3, #-1304]	@ 0xfffffae8
     14c:	e51b201c 	ldr	r2, [fp, #-28]	@ 0xffffffe4
     150:	e1520003 	cmp	r2, r3
     154:	1a000006 	bne	174 <main+0x174>
     158:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     15c:	e28330c0 	add	r3, r3, #192	@ 0xc0
     160:	e1a03103 	lsl	r3, r3, #2
     164:	e243300c 	sub	r3, r3, #12
     168:	e083300b 	add	r3, r3, fp
     16c:	e5133518 	ldr	r3, [r3, #-1304]	@ 0xfffffae8
     170:	e50b3010 	str	r3, [fp, #-16]
     174:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     178:	e2833040 	add	r3, r3, #64	@ 0x40
     17c:	e1a03103 	lsl	r3, r3, #2
     180:	e243300c 	sub	r3, r3, #12
     184:	e083300b 	add	r3, r3, fp
     188:	e5133518 	ldr	r3, [r3, #-1304]	@ 0xfffffae8
     18c:	e51b2020 	ldr	r2, [fp, #-32]	@ 0xffffffe0
     190:	e1520003 	cmp	r2, r3
     194:	1a000006 	bne	1b4 <main+0x1b4>
     198:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     19c:	e28330c0 	add	r3, r3, #192	@ 0xc0
     1a0:	e1a03103 	lsl	r3, r3, #2
     1a4:	e243300c 	sub	r3, r3, #12
     1a8:	e083300b 	add	r3, r3, fp
     1ac:	e5133518 	ldr	r3, [r3, #-1304]	@ 0xfffffae8
     1b0:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     1b4:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     1b8:	e1a03103 	lsl	r3, r3, #2
     1bc:	e243300c 	sub	r3, r3, #12
     1c0:	e083300b 	add	r3, r3, fp
     1c4:	e5130518 	ldr	r0, [r3, #-1304]	@ 0xfffffae8
     1c8:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     1cc:	e2833040 	add	r3, r3, #64	@ 0x40
     1d0:	e1a03103 	lsl	r3, r3, #2
     1d4:	e243300c 	sub	r3, r3, #12
     1d8:	e083300b 	add	r3, r3, fp
     1dc:	e513c518 	ldr	ip, [r3, #-1304]	@ 0xfffffae8
     1e0:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     1e4:	e2833080 	add	r3, r3, #128	@ 0x80
     1e8:	e1a03103 	lsl	r3, r3, #2
     1ec:	e243300c 	sub	r3, r3, #12
     1f0:	e083300b 	add	r3, r3, fp
     1f4:	e5132518 	ldr	r2, [r3, #-1304]	@ 0xfffffae8
     1f8:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     1fc:	e28330c0 	add	r3, r3, #192	@ 0xc0
     200:	e1a03103 	lsl	r3, r3, #2
     204:	e243300c 	sub	r3, r3, #12
     208:	e083300b 	add	r3, r3, fp
     20c:	e5131518 	ldr	r1, [r3, #-1304]	@ 0xfffffae8
     210:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     214:	e2833c01 	add	r3, r3, #256	@ 0x100
     218:	e1a03103 	lsl	r3, r3, #2
     21c:	e243300c 	sub	r3, r3, #12
     220:	e083300b 	add	r3, r3, fp
     224:	e5133518 	ldr	r3, [r3, #-1304]	@ 0xfffffae8
     228:	e58d3008 	str	r3, [sp, #8]
     22c:	e58d1004 	str	r1, [sp, #4]
     230:	e58d2000 	str	r2, [sp]
     234:	e1a0300c 	mov	r3, ip
     238:	e1a02000 	mov	r2, r0
     23c:	e59f10fc 	ldr	r1, [pc, #252]	@ 340 <main+0x340>
     240:	e3a00001 	mov	r0, #1
     244:	eb0002b4 	bl	d1c <printf>
     248:	ea000000 	b	250 <main+0x250>
     24c:	e1a00000 	nop			@ (mov r0, r0)
     250:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     254:	e2833001 	add	r3, r3, #1
     258:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     25c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     260:	e353003f 	cmp	r3, #63	@ 0x3f
     264:	daffffab 	ble	118 <main+0x118>
     268:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
     26c:	e3530000 	cmp	r3, #0
     270:	da000023 	ble	304 <main+0x304>
     274:	e51b0010 	ldr	r0, [fp, #-16]
     278:	eb000530 	bl	1740 <__aeabi_i2f>
     27c:	e1a04000 	mov	r4, r0
     280:	e51b0014 	ldr	r0, [fp, #-20]	@ 0xffffffec
     284:	eb00052d 	bl	1740 <__aeabi_i2f>
     288:	e1a03000 	mov	r3, r0
     28c:	e1a01003 	mov	r1, r3
     290:	e1a00004 	mov	r0, r4
     294:	eb0005c6 	bl	19b4 <__aeabi_fdiv>
     298:	e1a03000 	mov	r3, r0
     29c:	e50b3024 	str	r3, [fp, #-36]	@ 0xffffffdc
     2a0:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     2a4:	eb00061a 	bl	1b14 <__aeabi_f2iz>
     2a8:	e1a04000 	mov	r4, r0
     2ac:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     2b0:	eb000617 	bl	1b14 <__aeabi_f2iz>
     2b4:	e1a03000 	mov	r3, r0
     2b8:	e1a00003 	mov	r0, r3
     2bc:	eb00051f 	bl	1740 <__aeabi_i2f>
     2c0:	e1a03000 	mov	r3, r0
     2c4:	e1a01003 	mov	r1, r3
     2c8:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     2cc:	eb0004a9 	bl	1578 <__aeabi_fsub>
     2d0:	e1a03000 	mov	r3, r0
     2d4:	e59f1068 	ldr	r1, [pc, #104]	@ 344 <main+0x344>
     2d8:	e1a00003 	mov	r0, r3
     2dc:	eb00054e 	bl	181c <__aeabi_fmul>
     2e0:	e1a03000 	mov	r3, r0
     2e4:	e1a00003 	mov	r0, r3
     2e8:	eb000609 	bl	1b14 <__aeabi_f2iz>
     2ec:	e1a03000 	mov	r3, r0
     2f0:	e1a02004 	mov	r2, r4
     2f4:	e59f104c 	ldr	r1, [pc, #76]	@ 348 <main+0x348>
     2f8:	e3a00001 	mov	r0, #1
     2fc:	eb000286 	bl	d1c <printf>
     300:	ea000002 	b	310 <main+0x310>
     304:	e59f1040 	ldr	r1, [pc, #64]	@ 34c <main+0x34c>
     308:	e3a00001 	mov	r0, #1
     30c:	eb000282 	bl	d1c <printf>
     310:	e51b001c 	ldr	r0, [fp, #-28]	@ 0xffffffe4
     314:	eb000182 	bl	924 <kill>
     318:	e51b0020 	ldr	r0, [fp, #-32]	@ 0xffffffe0
     31c:	eb000180 	bl	924 <kill>
     320:	eb000152 	bl	870 <wait>
     324:	eb000151 	bl	870 <wait>
     328:	eb000147 	bl	84c <exit>
     32c:	00001b70 	.word	0x00001b70
     330:	00001b84 	.word	0x00001b84
     334:	00001b94 	.word	0x00001b94
     338:	00001ba8 	.word	0x00001ba8
     33c:	00001bbc 	.word	0x00001bbc
     340:	00001be8 	.word	0x00001be8
     344:	42c80000 	.word	0x42c80000
     348:	00001bf8 	.word	0x00001bf8
     34c:	00001c24 	.word	0x00001c24

00000350 <strcpy>:
     350:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     354:	e28db000 	add	fp, sp, #0
     358:	e24dd014 	sub	sp, sp, #20
     35c:	e50b0010 	str	r0, [fp, #-16]
     360:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
     364:	e51b3010 	ldr	r3, [fp, #-16]
     368:	e50b3008 	str	r3, [fp, #-8]
     36c:	e1a00000 	nop			@ (mov r0, r0)
     370:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
     374:	e2823001 	add	r3, r2, #1
     378:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     37c:	e51b3010 	ldr	r3, [fp, #-16]
     380:	e2831001 	add	r1, r3, #1
     384:	e50b1010 	str	r1, [fp, #-16]
     388:	e5d22000 	ldrb	r2, [r2]
     38c:	e5c32000 	strb	r2, [r3]
     390:	e5d33000 	ldrb	r3, [r3]
     394:	e3530000 	cmp	r3, #0
     398:	1afffff4 	bne	370 <strcpy+0x20>
     39c:	e51b3008 	ldr	r3, [fp, #-8]
     3a0:	e1a00003 	mov	r0, r3
     3a4:	e28bd000 	add	sp, fp, #0
     3a8:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     3ac:	e12fff1e 	bx	lr

000003b0 <strcmp>:
     3b0:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     3b4:	e28db000 	add	fp, sp, #0
     3b8:	e24dd00c 	sub	sp, sp, #12
     3bc:	e50b0008 	str	r0, [fp, #-8]
     3c0:	e50b100c 	str	r1, [fp, #-12]
     3c4:	ea000005 	b	3e0 <strcmp+0x30>
     3c8:	e51b3008 	ldr	r3, [fp, #-8]
     3cc:	e2833001 	add	r3, r3, #1
     3d0:	e50b3008 	str	r3, [fp, #-8]
     3d4:	e51b300c 	ldr	r3, [fp, #-12]
     3d8:	e2833001 	add	r3, r3, #1
     3dc:	e50b300c 	str	r3, [fp, #-12]
     3e0:	e51b3008 	ldr	r3, [fp, #-8]
     3e4:	e5d33000 	ldrb	r3, [r3]
     3e8:	e3530000 	cmp	r3, #0
     3ec:	0a000005 	beq	408 <strcmp+0x58>
     3f0:	e51b3008 	ldr	r3, [fp, #-8]
     3f4:	e5d32000 	ldrb	r2, [r3]
     3f8:	e51b300c 	ldr	r3, [fp, #-12]
     3fc:	e5d33000 	ldrb	r3, [r3]
     400:	e1520003 	cmp	r2, r3
     404:	0affffef 	beq	3c8 <strcmp+0x18>
     408:	e51b3008 	ldr	r3, [fp, #-8]
     40c:	e5d33000 	ldrb	r3, [r3]
     410:	e1a02003 	mov	r2, r3
     414:	e51b300c 	ldr	r3, [fp, #-12]
     418:	e5d33000 	ldrb	r3, [r3]
     41c:	e0423003 	sub	r3, r2, r3
     420:	e1a00003 	mov	r0, r3
     424:	e28bd000 	add	sp, fp, #0
     428:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     42c:	e12fff1e 	bx	lr

00000430 <strlen>:
     430:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     434:	e28db000 	add	fp, sp, #0
     438:	e24dd014 	sub	sp, sp, #20
     43c:	e50b0010 	str	r0, [fp, #-16]
     440:	e3a03000 	mov	r3, #0
     444:	e50b3008 	str	r3, [fp, #-8]
     448:	ea000002 	b	458 <strlen+0x28>
     44c:	e51b3008 	ldr	r3, [fp, #-8]
     450:	e2833001 	add	r3, r3, #1
     454:	e50b3008 	str	r3, [fp, #-8]
     458:	e51b3008 	ldr	r3, [fp, #-8]
     45c:	e51b2010 	ldr	r2, [fp, #-16]
     460:	e0823003 	add	r3, r2, r3
     464:	e5d33000 	ldrb	r3, [r3]
     468:	e3530000 	cmp	r3, #0
     46c:	1afffff6 	bne	44c <strlen+0x1c>
     470:	e51b3008 	ldr	r3, [fp, #-8]
     474:	e1a00003 	mov	r0, r3
     478:	e28bd000 	add	sp, fp, #0
     47c:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     480:	e12fff1e 	bx	lr

00000484 <memset>:
     484:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     488:	e28db000 	add	fp, sp, #0
     48c:	e24dd024 	sub	sp, sp, #36	@ 0x24
     490:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
     494:	e50b101c 	str	r1, [fp, #-28]	@ 0xffffffe4
     498:	e50b2020 	str	r2, [fp, #-32]	@ 0xffffffe0
     49c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     4a0:	e50b3008 	str	r3, [fp, #-8]
     4a4:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     4a8:	e54b300d 	strb	r3, [fp, #-13]
     4ac:	e55b200d 	ldrb	r2, [fp, #-13]
     4b0:	e1a03002 	mov	r3, r2
     4b4:	e1a03403 	lsl	r3, r3, #8
     4b8:	e0833002 	add	r3, r3, r2
     4bc:	e1a03803 	lsl	r3, r3, #16
     4c0:	e1a02003 	mov	r2, r3
     4c4:	e55b300d 	ldrb	r3, [fp, #-13]
     4c8:	e1a03403 	lsl	r3, r3, #8
     4cc:	e1822003 	orr	r2, r2, r3
     4d0:	e55b300d 	ldrb	r3, [fp, #-13]
     4d4:	e1823003 	orr	r3, r2, r3
     4d8:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     4dc:	ea000008 	b	504 <memset+0x80>
     4e0:	e51b3008 	ldr	r3, [fp, #-8]
     4e4:	e55b200d 	ldrb	r2, [fp, #-13]
     4e8:	e5c32000 	strb	r2, [r3]
     4ec:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     4f0:	e2433001 	sub	r3, r3, #1
     4f4:	e50b3020 	str	r3, [fp, #-32]	@ 0xffffffe0
     4f8:	e51b3008 	ldr	r3, [fp, #-8]
     4fc:	e2833001 	add	r3, r3, #1
     500:	e50b3008 	str	r3, [fp, #-8]
     504:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     508:	e3530000 	cmp	r3, #0
     50c:	0a000003 	beq	520 <memset+0x9c>
     510:	e51b3008 	ldr	r3, [fp, #-8]
     514:	e2033003 	and	r3, r3, #3
     518:	e3530000 	cmp	r3, #0
     51c:	1affffef 	bne	4e0 <memset+0x5c>
     520:	e51b3008 	ldr	r3, [fp, #-8]
     524:	e50b300c 	str	r3, [fp, #-12]
     528:	ea000008 	b	550 <memset+0xcc>
     52c:	e51b300c 	ldr	r3, [fp, #-12]
     530:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
     534:	e5832000 	str	r2, [r3]
     538:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     53c:	e2433004 	sub	r3, r3, #4
     540:	e50b3020 	str	r3, [fp, #-32]	@ 0xffffffe0
     544:	e51b300c 	ldr	r3, [fp, #-12]
     548:	e2833004 	add	r3, r3, #4
     54c:	e50b300c 	str	r3, [fp, #-12]
     550:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     554:	e3530003 	cmp	r3, #3
     558:	8afffff3 	bhi	52c <memset+0xa8>
     55c:	e51b300c 	ldr	r3, [fp, #-12]
     560:	e50b3008 	str	r3, [fp, #-8]
     564:	ea000008 	b	58c <memset+0x108>
     568:	e51b3008 	ldr	r3, [fp, #-8]
     56c:	e55b200d 	ldrb	r2, [fp, #-13]
     570:	e5c32000 	strb	r2, [r3]
     574:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     578:	e2433001 	sub	r3, r3, #1
     57c:	e50b3020 	str	r3, [fp, #-32]	@ 0xffffffe0
     580:	e51b3008 	ldr	r3, [fp, #-8]
     584:	e2833001 	add	r3, r3, #1
     588:	e50b3008 	str	r3, [fp, #-8]
     58c:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     590:	e3530000 	cmp	r3, #0
     594:	1afffff3 	bne	568 <memset+0xe4>
     598:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     59c:	e1a00003 	mov	r0, r3
     5a0:	e28bd000 	add	sp, fp, #0
     5a4:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     5a8:	e12fff1e 	bx	lr

000005ac <strchr>:
     5ac:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     5b0:	e28db000 	add	fp, sp, #0
     5b4:	e24dd00c 	sub	sp, sp, #12
     5b8:	e50b0008 	str	r0, [fp, #-8]
     5bc:	e1a03001 	mov	r3, r1
     5c0:	e54b3009 	strb	r3, [fp, #-9]
     5c4:	ea000009 	b	5f0 <strchr+0x44>
     5c8:	e51b3008 	ldr	r3, [fp, #-8]
     5cc:	e5d33000 	ldrb	r3, [r3]
     5d0:	e55b2009 	ldrb	r2, [fp, #-9]
     5d4:	e1520003 	cmp	r2, r3
     5d8:	1a000001 	bne	5e4 <strchr+0x38>
     5dc:	e51b3008 	ldr	r3, [fp, #-8]
     5e0:	ea000007 	b	604 <strchr+0x58>
     5e4:	e51b3008 	ldr	r3, [fp, #-8]
     5e8:	e2833001 	add	r3, r3, #1
     5ec:	e50b3008 	str	r3, [fp, #-8]
     5f0:	e51b3008 	ldr	r3, [fp, #-8]
     5f4:	e5d33000 	ldrb	r3, [r3]
     5f8:	e3530000 	cmp	r3, #0
     5fc:	1afffff1 	bne	5c8 <strchr+0x1c>
     600:	e3a03000 	mov	r3, #0
     604:	e1a00003 	mov	r0, r3
     608:	e28bd000 	add	sp, fp, #0
     60c:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     610:	e12fff1e 	bx	lr

00000614 <gets>:
     614:	e92d4800 	push	{fp, lr}
     618:	e28db004 	add	fp, sp, #4
     61c:	e24dd018 	sub	sp, sp, #24
     620:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
     624:	e50b101c 	str	r1, [fp, #-28]	@ 0xffffffe4
     628:	e3a03000 	mov	r3, #0
     62c:	e50b3008 	str	r3, [fp, #-8]
     630:	ea000016 	b	690 <gets+0x7c>
     634:	e24b300d 	sub	r3, fp, #13
     638:	e3a02001 	mov	r2, #1
     63c:	e1a01003 	mov	r1, r3
     640:	e3a00000 	mov	r0, #0
     644:	eb00009b 	bl	8b8 <read>
     648:	e50b000c 	str	r0, [fp, #-12]
     64c:	e51b300c 	ldr	r3, [fp, #-12]
     650:	e3530000 	cmp	r3, #0
     654:	da000013 	ble	6a8 <gets+0x94>
     658:	e51b3008 	ldr	r3, [fp, #-8]
     65c:	e2832001 	add	r2, r3, #1
     660:	e50b2008 	str	r2, [fp, #-8]
     664:	e1a02003 	mov	r2, r3
     668:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     66c:	e0833002 	add	r3, r3, r2
     670:	e55b200d 	ldrb	r2, [fp, #-13]
     674:	e5c32000 	strb	r2, [r3]
     678:	e55b300d 	ldrb	r3, [fp, #-13]
     67c:	e353000a 	cmp	r3, #10
     680:	0a000009 	beq	6ac <gets+0x98>
     684:	e55b300d 	ldrb	r3, [fp, #-13]
     688:	e353000d 	cmp	r3, #13
     68c:	0a000006 	beq	6ac <gets+0x98>
     690:	e51b3008 	ldr	r3, [fp, #-8]
     694:	e2833001 	add	r3, r3, #1
     698:	e51b201c 	ldr	r2, [fp, #-28]	@ 0xffffffe4
     69c:	e1520003 	cmp	r2, r3
     6a0:	caffffe3 	bgt	634 <gets+0x20>
     6a4:	ea000000 	b	6ac <gets+0x98>
     6a8:	e1a00000 	nop			@ (mov r0, r0)
     6ac:	e51b3008 	ldr	r3, [fp, #-8]
     6b0:	e51b2018 	ldr	r2, [fp, #-24]	@ 0xffffffe8
     6b4:	e0823003 	add	r3, r2, r3
     6b8:	e3a02000 	mov	r2, #0
     6bc:	e5c32000 	strb	r2, [r3]
     6c0:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     6c4:	e1a00003 	mov	r0, r3
     6c8:	e24bd004 	sub	sp, fp, #4
     6cc:	e8bd8800 	pop	{fp, pc}

000006d0 <stat>:
     6d0:	e92d4800 	push	{fp, lr}
     6d4:	e28db004 	add	fp, sp, #4
     6d8:	e24dd010 	sub	sp, sp, #16
     6dc:	e50b0010 	str	r0, [fp, #-16]
     6e0:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
     6e4:	e3a01000 	mov	r1, #0
     6e8:	e51b0010 	ldr	r0, [fp, #-16]
     6ec:	eb00009e 	bl	96c <open>
     6f0:	e50b0008 	str	r0, [fp, #-8]
     6f4:	e51b3008 	ldr	r3, [fp, #-8]
     6f8:	e3530000 	cmp	r3, #0
     6fc:	aa000001 	bge	708 <stat+0x38>
     700:	e3e03000 	mvn	r3, #0
     704:	ea000006 	b	724 <stat+0x54>
     708:	e51b1014 	ldr	r1, [fp, #-20]	@ 0xffffffec
     70c:	e51b0008 	ldr	r0, [fp, #-8]
     710:	eb0000b0 	bl	9d8 <fstat>
     714:	e50b000c 	str	r0, [fp, #-12]
     718:	e51b0008 	ldr	r0, [fp, #-8]
     71c:	eb000077 	bl	900 <close>
     720:	e51b300c 	ldr	r3, [fp, #-12]
     724:	e1a00003 	mov	r0, r3
     728:	e24bd004 	sub	sp, fp, #4
     72c:	e8bd8800 	pop	{fp, pc}

00000730 <atoi>:
     730:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     734:	e28db000 	add	fp, sp, #0
     738:	e24dd014 	sub	sp, sp, #20
     73c:	e50b0010 	str	r0, [fp, #-16]
     740:	e3a03000 	mov	r3, #0
     744:	e50b3008 	str	r3, [fp, #-8]
     748:	ea00000c 	b	780 <atoi+0x50>
     74c:	e51b2008 	ldr	r2, [fp, #-8]
     750:	e1a03002 	mov	r3, r2
     754:	e1a03103 	lsl	r3, r3, #2
     758:	e0833002 	add	r3, r3, r2
     75c:	e1a03083 	lsl	r3, r3, #1
     760:	e1a01003 	mov	r1, r3
     764:	e51b3010 	ldr	r3, [fp, #-16]
     768:	e2832001 	add	r2, r3, #1
     76c:	e50b2010 	str	r2, [fp, #-16]
     770:	e5d33000 	ldrb	r3, [r3]
     774:	e0813003 	add	r3, r1, r3
     778:	e2433030 	sub	r3, r3, #48	@ 0x30
     77c:	e50b3008 	str	r3, [fp, #-8]
     780:	e51b3010 	ldr	r3, [fp, #-16]
     784:	e5d33000 	ldrb	r3, [r3]
     788:	e353002f 	cmp	r3, #47	@ 0x2f
     78c:	9a000003 	bls	7a0 <atoi+0x70>
     790:	e51b3010 	ldr	r3, [fp, #-16]
     794:	e5d33000 	ldrb	r3, [r3]
     798:	e3530039 	cmp	r3, #57	@ 0x39
     79c:	9affffea 	bls	74c <atoi+0x1c>
     7a0:	e51b3008 	ldr	r3, [fp, #-8]
     7a4:	e1a00003 	mov	r0, r3
     7a8:	e28bd000 	add	sp, fp, #0
     7ac:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     7b0:	e12fff1e 	bx	lr

000007b4 <memmove>:
     7b4:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     7b8:	e28db000 	add	fp, sp, #0
     7bc:	e24dd01c 	sub	sp, sp, #28
     7c0:	e50b0010 	str	r0, [fp, #-16]
     7c4:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
     7c8:	e50b2018 	str	r2, [fp, #-24]	@ 0xffffffe8
     7cc:	e51b3010 	ldr	r3, [fp, #-16]
     7d0:	e50b3008 	str	r3, [fp, #-8]
     7d4:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
     7d8:	e50b300c 	str	r3, [fp, #-12]
     7dc:	ea000007 	b	800 <memmove+0x4c>
     7e0:	e51b200c 	ldr	r2, [fp, #-12]
     7e4:	e2823001 	add	r3, r2, #1
     7e8:	e50b300c 	str	r3, [fp, #-12]
     7ec:	e51b3008 	ldr	r3, [fp, #-8]
     7f0:	e2831001 	add	r1, r3, #1
     7f4:	e50b1008 	str	r1, [fp, #-8]
     7f8:	e5d22000 	ldrb	r2, [r2]
     7fc:	e5c32000 	strb	r2, [r3]
     800:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     804:	e2432001 	sub	r2, r3, #1
     808:	e50b2018 	str	r2, [fp, #-24]	@ 0xffffffe8
     80c:	e3530000 	cmp	r3, #0
     810:	cafffff2 	bgt	7e0 <memmove+0x2c>
     814:	e51b3010 	ldr	r3, [fp, #-16]
     818:	e1a00003 	mov	r0, r3
     81c:	e28bd000 	add	sp, fp, #0
     820:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     824:	e12fff1e 	bx	lr

00000828 <fork>:
     828:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     82c:	e1a04003 	mov	r4, r3
     830:	e1a03002 	mov	r3, r2
     834:	e1a02001 	mov	r2, r1
     838:	e1a01000 	mov	r1, r0
     83c:	e3a00001 	mov	r0, #1
     840:	ef000000 	svc	0x00000000
     844:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     848:	e12fff1e 	bx	lr

0000084c <exit>:
     84c:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     850:	e1a04003 	mov	r4, r3
     854:	e1a03002 	mov	r3, r2
     858:	e1a02001 	mov	r2, r1
     85c:	e1a01000 	mov	r1, r0
     860:	e3a00002 	mov	r0, #2
     864:	ef000000 	svc	0x00000000
     868:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     86c:	e12fff1e 	bx	lr

00000870 <wait>:
     870:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     874:	e1a04003 	mov	r4, r3
     878:	e1a03002 	mov	r3, r2
     87c:	e1a02001 	mov	r2, r1
     880:	e1a01000 	mov	r1, r0
     884:	e3a00003 	mov	r0, #3
     888:	ef000000 	svc	0x00000000
     88c:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     890:	e12fff1e 	bx	lr

00000894 <pipe>:
     894:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     898:	e1a04003 	mov	r4, r3
     89c:	e1a03002 	mov	r3, r2
     8a0:	e1a02001 	mov	r2, r1
     8a4:	e1a01000 	mov	r1, r0
     8a8:	e3a00004 	mov	r0, #4
     8ac:	ef000000 	svc	0x00000000
     8b0:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     8b4:	e12fff1e 	bx	lr

000008b8 <read>:
     8b8:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     8bc:	e1a04003 	mov	r4, r3
     8c0:	e1a03002 	mov	r3, r2
     8c4:	e1a02001 	mov	r2, r1
     8c8:	e1a01000 	mov	r1, r0
     8cc:	e3a00005 	mov	r0, #5
     8d0:	ef000000 	svc	0x00000000
     8d4:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     8d8:	e12fff1e 	bx	lr

000008dc <write>:
     8dc:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     8e0:	e1a04003 	mov	r4, r3
     8e4:	e1a03002 	mov	r3, r2
     8e8:	e1a02001 	mov	r2, r1
     8ec:	e1a01000 	mov	r1, r0
     8f0:	e3a00010 	mov	r0, #16
     8f4:	ef000000 	svc	0x00000000
     8f8:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     8fc:	e12fff1e 	bx	lr

00000900 <close>:
     900:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     904:	e1a04003 	mov	r4, r3
     908:	e1a03002 	mov	r3, r2
     90c:	e1a02001 	mov	r2, r1
     910:	e1a01000 	mov	r1, r0
     914:	e3a00015 	mov	r0, #21
     918:	ef000000 	svc	0x00000000
     91c:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     920:	e12fff1e 	bx	lr

00000924 <kill>:
     924:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     928:	e1a04003 	mov	r4, r3
     92c:	e1a03002 	mov	r3, r2
     930:	e1a02001 	mov	r2, r1
     934:	e1a01000 	mov	r1, r0
     938:	e3a00006 	mov	r0, #6
     93c:	ef000000 	svc	0x00000000
     940:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     944:	e12fff1e 	bx	lr

00000948 <exec>:
     948:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     94c:	e1a04003 	mov	r4, r3
     950:	e1a03002 	mov	r3, r2
     954:	e1a02001 	mov	r2, r1
     958:	e1a01000 	mov	r1, r0
     95c:	e3a00007 	mov	r0, #7
     960:	ef000000 	svc	0x00000000
     964:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     968:	e12fff1e 	bx	lr

0000096c <open>:
     96c:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     970:	e1a04003 	mov	r4, r3
     974:	e1a03002 	mov	r3, r2
     978:	e1a02001 	mov	r2, r1
     97c:	e1a01000 	mov	r1, r0
     980:	e3a0000f 	mov	r0, #15
     984:	ef000000 	svc	0x00000000
     988:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     98c:	e12fff1e 	bx	lr

00000990 <mknod>:
     990:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     994:	e1a04003 	mov	r4, r3
     998:	e1a03002 	mov	r3, r2
     99c:	e1a02001 	mov	r2, r1
     9a0:	e1a01000 	mov	r1, r0
     9a4:	e3a00011 	mov	r0, #17
     9a8:	ef000000 	svc	0x00000000
     9ac:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     9b0:	e12fff1e 	bx	lr

000009b4 <unlink>:
     9b4:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     9b8:	e1a04003 	mov	r4, r3
     9bc:	e1a03002 	mov	r3, r2
     9c0:	e1a02001 	mov	r2, r1
     9c4:	e1a01000 	mov	r1, r0
     9c8:	e3a00012 	mov	r0, #18
     9cc:	ef000000 	svc	0x00000000
     9d0:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     9d4:	e12fff1e 	bx	lr

000009d8 <fstat>:
     9d8:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     9dc:	e1a04003 	mov	r4, r3
     9e0:	e1a03002 	mov	r3, r2
     9e4:	e1a02001 	mov	r2, r1
     9e8:	e1a01000 	mov	r1, r0
     9ec:	e3a00008 	mov	r0, #8
     9f0:	ef000000 	svc	0x00000000
     9f4:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     9f8:	e12fff1e 	bx	lr

000009fc <link>:
     9fc:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     a00:	e1a04003 	mov	r4, r3
     a04:	e1a03002 	mov	r3, r2
     a08:	e1a02001 	mov	r2, r1
     a0c:	e1a01000 	mov	r1, r0
     a10:	e3a00013 	mov	r0, #19
     a14:	ef000000 	svc	0x00000000
     a18:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     a1c:	e12fff1e 	bx	lr

00000a20 <mkdir>:
     a20:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     a24:	e1a04003 	mov	r4, r3
     a28:	e1a03002 	mov	r3, r2
     a2c:	e1a02001 	mov	r2, r1
     a30:	e1a01000 	mov	r1, r0
     a34:	e3a00014 	mov	r0, #20
     a38:	ef000000 	svc	0x00000000
     a3c:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     a40:	e12fff1e 	bx	lr

00000a44 <chdir>:
     a44:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     a48:	e1a04003 	mov	r4, r3
     a4c:	e1a03002 	mov	r3, r2
     a50:	e1a02001 	mov	r2, r1
     a54:	e1a01000 	mov	r1, r0
     a58:	e3a00009 	mov	r0, #9
     a5c:	ef000000 	svc	0x00000000
     a60:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     a64:	e12fff1e 	bx	lr

00000a68 <dup>:
     a68:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     a6c:	e1a04003 	mov	r4, r3
     a70:	e1a03002 	mov	r3, r2
     a74:	e1a02001 	mov	r2, r1
     a78:	e1a01000 	mov	r1, r0
     a7c:	e3a0000a 	mov	r0, #10
     a80:	ef000000 	svc	0x00000000
     a84:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     a88:	e12fff1e 	bx	lr

00000a8c <getpid>:
     a8c:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     a90:	e1a04003 	mov	r4, r3
     a94:	e1a03002 	mov	r3, r2
     a98:	e1a02001 	mov	r2, r1
     a9c:	e1a01000 	mov	r1, r0
     aa0:	e3a0000b 	mov	r0, #11
     aa4:	ef000000 	svc	0x00000000
     aa8:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     aac:	e12fff1e 	bx	lr

00000ab0 <sbrk>:
     ab0:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     ab4:	e1a04003 	mov	r4, r3
     ab8:	e1a03002 	mov	r3, r2
     abc:	e1a02001 	mov	r2, r1
     ac0:	e1a01000 	mov	r1, r0
     ac4:	e3a0000c 	mov	r0, #12
     ac8:	ef000000 	svc	0x00000000
     acc:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     ad0:	e12fff1e 	bx	lr

00000ad4 <sleep>:
     ad4:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     ad8:	e1a04003 	mov	r4, r3
     adc:	e1a03002 	mov	r3, r2
     ae0:	e1a02001 	mov	r2, r1
     ae4:	e1a01000 	mov	r1, r0
     ae8:	e3a0000d 	mov	r0, #13
     aec:	ef000000 	svc	0x00000000
     af0:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     af4:	e12fff1e 	bx	lr

00000af8 <uptime>:
     af8:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     afc:	e1a04003 	mov	r4, r3
     b00:	e1a03002 	mov	r3, r2
     b04:	e1a02001 	mov	r2, r1
     b08:	e1a01000 	mov	r1, r0
     b0c:	e3a0000e 	mov	r0, #14
     b10:	ef000000 	svc	0x00000000
     b14:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     b18:	e12fff1e 	bx	lr

00000b1c <disproc>:
     b1c:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     b20:	e1a04003 	mov	r4, r3
     b24:	e1a03002 	mov	r3, r2
     b28:	e1a02001 	mov	r2, r1
     b2c:	e1a01000 	mov	r1, r0
     b30:	e3a00016 	mov	r0, #22
     b34:	ef000000 	svc	0x00000000
     b38:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     b3c:	e12fff1e 	bx	lr

00000b40 <srand>:
     b40:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     b44:	e1a04003 	mov	r4, r3
     b48:	e1a03002 	mov	r3, r2
     b4c:	e1a02001 	mov	r2, r1
     b50:	e1a01000 	mov	r1, r0
     b54:	e3a00017 	mov	r0, #23
     b58:	ef000000 	svc	0x00000000
     b5c:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     b60:	e12fff1e 	bx	lr

00000b64 <setticket>:
     b64:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     b68:	e1a04003 	mov	r4, r3
     b6c:	e1a03002 	mov	r3, r2
     b70:	e1a02001 	mov	r2, r1
     b74:	e1a01000 	mov	r1, r0
     b78:	e3a00018 	mov	r0, #24
     b7c:	ef000000 	svc	0x00000000
     b80:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     b84:	e12fff1e 	bx	lr

00000b88 <getpinfo>:
     b88:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     b8c:	e1a04003 	mov	r4, r3
     b90:	e1a03002 	mov	r3, r2
     b94:	e1a02001 	mov	r2, r1
     b98:	e1a01000 	mov	r1, r0
     b9c:	e3a00019 	mov	r0, #25
     ba0:	ef000000 	svc	0x00000000
     ba4:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     ba8:	e12fff1e 	bx	lr

00000bac <putc>:
     bac:	e92d4800 	push	{fp, lr}
     bb0:	e28db004 	add	fp, sp, #4
     bb4:	e24dd008 	sub	sp, sp, #8
     bb8:	e50b0008 	str	r0, [fp, #-8]
     bbc:	e1a03001 	mov	r3, r1
     bc0:	e54b3009 	strb	r3, [fp, #-9]
     bc4:	e24b3009 	sub	r3, fp, #9
     bc8:	e3a02001 	mov	r2, #1
     bcc:	e1a01003 	mov	r1, r3
     bd0:	e51b0008 	ldr	r0, [fp, #-8]
     bd4:	ebffff40 	bl	8dc <write>
     bd8:	e1a00000 	nop			@ (mov r0, r0)
     bdc:	e24bd004 	sub	sp, fp, #4
     be0:	e8bd8800 	pop	{fp, pc}

00000be4 <printint>:
     be4:	e92d4800 	push	{fp, lr}
     be8:	e28db004 	add	fp, sp, #4
     bec:	e24dd030 	sub	sp, sp, #48	@ 0x30
     bf0:	e50b0028 	str	r0, [fp, #-40]	@ 0xffffffd8
     bf4:	e50b102c 	str	r1, [fp, #-44]	@ 0xffffffd4
     bf8:	e50b2030 	str	r2, [fp, #-48]	@ 0xffffffd0
     bfc:	e50b3034 	str	r3, [fp, #-52]	@ 0xffffffcc
     c00:	e3a03000 	mov	r3, #0
     c04:	e50b300c 	str	r3, [fp, #-12]
     c08:	e51b3034 	ldr	r3, [fp, #-52]	@ 0xffffffcc
     c0c:	e3530000 	cmp	r3, #0
     c10:	0a000008 	beq	c38 <printint+0x54>
     c14:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
     c18:	e3530000 	cmp	r3, #0
     c1c:	aa000005 	bge	c38 <printint+0x54>
     c20:	e3a03001 	mov	r3, #1
     c24:	e50b300c 	str	r3, [fp, #-12]
     c28:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
     c2c:	e2633000 	rsb	r3, r3, #0
     c30:	e50b3010 	str	r3, [fp, #-16]
     c34:	ea000001 	b	c40 <printint+0x5c>
     c38:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
     c3c:	e50b3010 	str	r3, [fp, #-16]
     c40:	e3a03000 	mov	r3, #0
     c44:	e50b3008 	str	r3, [fp, #-8]
     c48:	e51b2030 	ldr	r2, [fp, #-48]	@ 0xffffffd0
     c4c:	e51b3010 	ldr	r3, [fp, #-16]
     c50:	e1a01002 	mov	r1, r2
     c54:	e1a00003 	mov	r0, r3
     c58:	eb00023b 	bl	154c <__aeabi_uidivmod>
     c5c:	e1a03001 	mov	r3, r1
     c60:	e1a01003 	mov	r1, r3
     c64:	e51b3008 	ldr	r3, [fp, #-8]
     c68:	e2832001 	add	r2, r3, #1
     c6c:	e50b2008 	str	r2, [fp, #-8]
     c70:	e59f20a0 	ldr	r2, [pc, #160]	@ d18 <printint+0x134>
     c74:	e7d22001 	ldrb	r2, [r2, r1]
     c78:	e2433004 	sub	r3, r3, #4
     c7c:	e083300b 	add	r3, r3, fp
     c80:	e543201c 	strb	r2, [r3, #-28]	@ 0xffffffe4
     c84:	e51b3030 	ldr	r3, [fp, #-48]	@ 0xffffffd0
     c88:	e1a01003 	mov	r1, r3
     c8c:	e51b0010 	ldr	r0, [fp, #-16]
     c90:	eb0001f0 	bl	1458 <__udivsi3>
     c94:	e1a03000 	mov	r3, r0
     c98:	e50b3010 	str	r3, [fp, #-16]
     c9c:	e51b3010 	ldr	r3, [fp, #-16]
     ca0:	e3530000 	cmp	r3, #0
     ca4:	1affffe7 	bne	c48 <printint+0x64>
     ca8:	e51b300c 	ldr	r3, [fp, #-12]
     cac:	e3530000 	cmp	r3, #0
     cb0:	0a00000e 	beq	cf0 <printint+0x10c>
     cb4:	e51b3008 	ldr	r3, [fp, #-8]
     cb8:	e2832001 	add	r2, r3, #1
     cbc:	e50b2008 	str	r2, [fp, #-8]
     cc0:	e2433004 	sub	r3, r3, #4
     cc4:	e083300b 	add	r3, r3, fp
     cc8:	e3a0202d 	mov	r2, #45	@ 0x2d
     ccc:	e543201c 	strb	r2, [r3, #-28]	@ 0xffffffe4
     cd0:	ea000006 	b	cf0 <printint+0x10c>
     cd4:	e24b2020 	sub	r2, fp, #32
     cd8:	e51b3008 	ldr	r3, [fp, #-8]
     cdc:	e0823003 	add	r3, r2, r3
     ce0:	e5d33000 	ldrb	r3, [r3]
     ce4:	e1a01003 	mov	r1, r3
     ce8:	e51b0028 	ldr	r0, [fp, #-40]	@ 0xffffffd8
     cec:	ebffffae 	bl	bac <putc>
     cf0:	e51b3008 	ldr	r3, [fp, #-8]
     cf4:	e2433001 	sub	r3, r3, #1
     cf8:	e50b3008 	str	r3, [fp, #-8]
     cfc:	e51b3008 	ldr	r3, [fp, #-8]
     d00:	e3530000 	cmp	r3, #0
     d04:	aafffff2 	bge	cd4 <printint+0xf0>
     d08:	e1a00000 	nop			@ (mov r0, r0)
     d0c:	e1a00000 	nop			@ (mov r0, r0)
     d10:	e24bd004 	sub	sp, fp, #4
     d14:	e8bd8800 	pop	{fp, pc}
     d18:	00001c50 	.word	0x00001c50

00000d1c <printf>:
     d1c:	e92d000e 	push	{r1, r2, r3}
     d20:	e92d4800 	push	{fp, lr}
     d24:	e28db004 	add	fp, sp, #4
     d28:	e24dd024 	sub	sp, sp, #36	@ 0x24
     d2c:	e50b0024 	str	r0, [fp, #-36]	@ 0xffffffdc
     d30:	e3a03000 	mov	r3, #0
     d34:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     d38:	e28b3008 	add	r3, fp, #8
     d3c:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     d40:	e3a03000 	mov	r3, #0
     d44:	e50b3010 	str	r3, [fp, #-16]
     d48:	ea000074 	b	f20 <printf+0x204>
     d4c:	e59b2004 	ldr	r2, [fp, #4]
     d50:	e51b3010 	ldr	r3, [fp, #-16]
     d54:	e0823003 	add	r3, r2, r3
     d58:	e5d33000 	ldrb	r3, [r3]
     d5c:	e50b301c 	str	r3, [fp, #-28]	@ 0xffffffe4
     d60:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
     d64:	e3530000 	cmp	r3, #0
     d68:	1a00000b 	bne	d9c <printf+0x80>
     d6c:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     d70:	e3530025 	cmp	r3, #37	@ 0x25
     d74:	1a000002 	bne	d84 <printf+0x68>
     d78:	e3a03025 	mov	r3, #37	@ 0x25
     d7c:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     d80:	ea000063 	b	f14 <printf+0x1f8>
     d84:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     d88:	e6ef3073 	uxtb	r3, r3
     d8c:	e1a01003 	mov	r1, r3
     d90:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     d94:	ebffff84 	bl	bac <putc>
     d98:	ea00005d 	b	f14 <printf+0x1f8>
     d9c:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
     da0:	e3530025 	cmp	r3, #37	@ 0x25
     da4:	1a00005a 	bne	f14 <printf+0x1f8>
     da8:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     dac:	e3530064 	cmp	r3, #100	@ 0x64
     db0:	1a00000a 	bne	de0 <printf+0xc4>
     db4:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     db8:	e5933000 	ldr	r3, [r3]
     dbc:	e1a01003 	mov	r1, r3
     dc0:	e3a03001 	mov	r3, #1
     dc4:	e3a0200a 	mov	r2, #10
     dc8:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     dcc:	ebffff84 	bl	be4 <printint>
     dd0:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     dd4:	e2833004 	add	r3, r3, #4
     dd8:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     ddc:	ea00004a 	b	f0c <printf+0x1f0>
     de0:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     de4:	e3530078 	cmp	r3, #120	@ 0x78
     de8:	0a000002 	beq	df8 <printf+0xdc>
     dec:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     df0:	e3530070 	cmp	r3, #112	@ 0x70
     df4:	1a00000a 	bne	e24 <printf+0x108>
     df8:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     dfc:	e5933000 	ldr	r3, [r3]
     e00:	e1a01003 	mov	r1, r3
     e04:	e3a03000 	mov	r3, #0
     e08:	e3a02010 	mov	r2, #16
     e0c:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     e10:	ebffff73 	bl	be4 <printint>
     e14:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     e18:	e2833004 	add	r3, r3, #4
     e1c:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     e20:	ea000039 	b	f0c <printf+0x1f0>
     e24:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     e28:	e3530073 	cmp	r3, #115	@ 0x73
     e2c:	1a000018 	bne	e94 <printf+0x178>
     e30:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     e34:	e5933000 	ldr	r3, [r3]
     e38:	e50b300c 	str	r3, [fp, #-12]
     e3c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     e40:	e2833004 	add	r3, r3, #4
     e44:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     e48:	e51b300c 	ldr	r3, [fp, #-12]
     e4c:	e3530000 	cmp	r3, #0
     e50:	1a00000a 	bne	e80 <printf+0x164>
     e54:	e59f30f4 	ldr	r3, [pc, #244]	@ f50 <printf+0x234>
     e58:	e50b300c 	str	r3, [fp, #-12]
     e5c:	ea000007 	b	e80 <printf+0x164>
     e60:	e51b300c 	ldr	r3, [fp, #-12]
     e64:	e5d33000 	ldrb	r3, [r3]
     e68:	e1a01003 	mov	r1, r3
     e6c:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     e70:	ebffff4d 	bl	bac <putc>
     e74:	e51b300c 	ldr	r3, [fp, #-12]
     e78:	e2833001 	add	r3, r3, #1
     e7c:	e50b300c 	str	r3, [fp, #-12]
     e80:	e51b300c 	ldr	r3, [fp, #-12]
     e84:	e5d33000 	ldrb	r3, [r3]
     e88:	e3530000 	cmp	r3, #0
     e8c:	1afffff3 	bne	e60 <printf+0x144>
     e90:	ea00001d 	b	f0c <printf+0x1f0>
     e94:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     e98:	e3530063 	cmp	r3, #99	@ 0x63
     e9c:	1a000009 	bne	ec8 <printf+0x1ac>
     ea0:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     ea4:	e5933000 	ldr	r3, [r3]
     ea8:	e6ef3073 	uxtb	r3, r3
     eac:	e1a01003 	mov	r1, r3
     eb0:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     eb4:	ebffff3c 	bl	bac <putc>
     eb8:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     ebc:	e2833004 	add	r3, r3, #4
     ec0:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     ec4:	ea000010 	b	f0c <printf+0x1f0>
     ec8:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     ecc:	e3530025 	cmp	r3, #37	@ 0x25
     ed0:	1a000005 	bne	eec <printf+0x1d0>
     ed4:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     ed8:	e6ef3073 	uxtb	r3, r3
     edc:	e1a01003 	mov	r1, r3
     ee0:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     ee4:	ebffff30 	bl	bac <putc>
     ee8:	ea000007 	b	f0c <printf+0x1f0>
     eec:	e3a01025 	mov	r1, #37	@ 0x25
     ef0:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     ef4:	ebffff2c 	bl	bac <putc>
     ef8:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     efc:	e6ef3073 	uxtb	r3, r3
     f00:	e1a01003 	mov	r1, r3
     f04:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     f08:	ebffff27 	bl	bac <putc>
     f0c:	e3a03000 	mov	r3, #0
     f10:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     f14:	e51b3010 	ldr	r3, [fp, #-16]
     f18:	e2833001 	add	r3, r3, #1
     f1c:	e50b3010 	str	r3, [fp, #-16]
     f20:	e59b2004 	ldr	r2, [fp, #4]
     f24:	e51b3010 	ldr	r3, [fp, #-16]
     f28:	e0823003 	add	r3, r2, r3
     f2c:	e5d33000 	ldrb	r3, [r3]
     f30:	e3530000 	cmp	r3, #0
     f34:	1affff84 	bne	d4c <printf+0x30>
     f38:	e1a00000 	nop			@ (mov r0, r0)
     f3c:	e1a00000 	nop			@ (mov r0, r0)
     f40:	e24bd004 	sub	sp, fp, #4
     f44:	e8bd4800 	pop	{fp, lr}
     f48:	e28dd00c 	add	sp, sp, #12
     f4c:	e12fff1e 	bx	lr
     f50:	00001c48 	.word	0x00001c48

00000f54 <free>:
     f54:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     f58:	e28db000 	add	fp, sp, #0
     f5c:	e24dd014 	sub	sp, sp, #20
     f60:	e50b0010 	str	r0, [fp, #-16]
     f64:	e51b3010 	ldr	r3, [fp, #-16]
     f68:	e2433008 	sub	r3, r3, #8
     f6c:	e50b300c 	str	r3, [fp, #-12]
     f70:	e59f3154 	ldr	r3, [pc, #340]	@ 10cc <free+0x178>
     f74:	e5933000 	ldr	r3, [r3]
     f78:	e50b3008 	str	r3, [fp, #-8]
     f7c:	ea000010 	b	fc4 <free+0x70>
     f80:	e51b3008 	ldr	r3, [fp, #-8]
     f84:	e5933000 	ldr	r3, [r3]
     f88:	e51b2008 	ldr	r2, [fp, #-8]
     f8c:	e1520003 	cmp	r2, r3
     f90:	3a000008 	bcc	fb8 <free+0x64>
     f94:	e51b200c 	ldr	r2, [fp, #-12]
     f98:	e51b3008 	ldr	r3, [fp, #-8]
     f9c:	e1520003 	cmp	r2, r3
     fa0:	8a000010 	bhi	fe8 <free+0x94>
     fa4:	e51b3008 	ldr	r3, [fp, #-8]
     fa8:	e5933000 	ldr	r3, [r3]
     fac:	e51b200c 	ldr	r2, [fp, #-12]
     fb0:	e1520003 	cmp	r2, r3
     fb4:	3a00000b 	bcc	fe8 <free+0x94>
     fb8:	e51b3008 	ldr	r3, [fp, #-8]
     fbc:	e5933000 	ldr	r3, [r3]
     fc0:	e50b3008 	str	r3, [fp, #-8]
     fc4:	e51b200c 	ldr	r2, [fp, #-12]
     fc8:	e51b3008 	ldr	r3, [fp, #-8]
     fcc:	e1520003 	cmp	r2, r3
     fd0:	9affffea 	bls	f80 <free+0x2c>
     fd4:	e51b3008 	ldr	r3, [fp, #-8]
     fd8:	e5933000 	ldr	r3, [r3]
     fdc:	e51b200c 	ldr	r2, [fp, #-12]
     fe0:	e1520003 	cmp	r2, r3
     fe4:	2affffe5 	bcs	f80 <free+0x2c>
     fe8:	e51b300c 	ldr	r3, [fp, #-12]
     fec:	e5933004 	ldr	r3, [r3, #4]
     ff0:	e1a03183 	lsl	r3, r3, #3
     ff4:	e51b200c 	ldr	r2, [fp, #-12]
     ff8:	e0822003 	add	r2, r2, r3
     ffc:	e51b3008 	ldr	r3, [fp, #-8]
    1000:	e5933000 	ldr	r3, [r3]
    1004:	e1520003 	cmp	r2, r3
    1008:	1a00000d 	bne	1044 <free+0xf0>
    100c:	e51b300c 	ldr	r3, [fp, #-12]
    1010:	e5932004 	ldr	r2, [r3, #4]
    1014:	e51b3008 	ldr	r3, [fp, #-8]
    1018:	e5933000 	ldr	r3, [r3]
    101c:	e5933004 	ldr	r3, [r3, #4]
    1020:	e0822003 	add	r2, r2, r3
    1024:	e51b300c 	ldr	r3, [fp, #-12]
    1028:	e5832004 	str	r2, [r3, #4]
    102c:	e51b3008 	ldr	r3, [fp, #-8]
    1030:	e5933000 	ldr	r3, [r3]
    1034:	e5932000 	ldr	r2, [r3]
    1038:	e51b300c 	ldr	r3, [fp, #-12]
    103c:	e5832000 	str	r2, [r3]
    1040:	ea000003 	b	1054 <free+0x100>
    1044:	e51b3008 	ldr	r3, [fp, #-8]
    1048:	e5932000 	ldr	r2, [r3]
    104c:	e51b300c 	ldr	r3, [fp, #-12]
    1050:	e5832000 	str	r2, [r3]
    1054:	e51b3008 	ldr	r3, [fp, #-8]
    1058:	e5933004 	ldr	r3, [r3, #4]
    105c:	e1a03183 	lsl	r3, r3, #3
    1060:	e51b2008 	ldr	r2, [fp, #-8]
    1064:	e0823003 	add	r3, r2, r3
    1068:	e51b200c 	ldr	r2, [fp, #-12]
    106c:	e1520003 	cmp	r2, r3
    1070:	1a00000b 	bne	10a4 <free+0x150>
    1074:	e51b3008 	ldr	r3, [fp, #-8]
    1078:	e5932004 	ldr	r2, [r3, #4]
    107c:	e51b300c 	ldr	r3, [fp, #-12]
    1080:	e5933004 	ldr	r3, [r3, #4]
    1084:	e0822003 	add	r2, r2, r3
    1088:	e51b3008 	ldr	r3, [fp, #-8]
    108c:	e5832004 	str	r2, [r3, #4]
    1090:	e51b300c 	ldr	r3, [fp, #-12]
    1094:	e5932000 	ldr	r2, [r3]
    1098:	e51b3008 	ldr	r3, [fp, #-8]
    109c:	e5832000 	str	r2, [r3]
    10a0:	ea000002 	b	10b0 <free+0x15c>
    10a4:	e51b3008 	ldr	r3, [fp, #-8]
    10a8:	e51b200c 	ldr	r2, [fp, #-12]
    10ac:	e5832000 	str	r2, [r3]
    10b0:	e59f2014 	ldr	r2, [pc, #20]	@ 10cc <free+0x178>
    10b4:	e51b3008 	ldr	r3, [fp, #-8]
    10b8:	e5823000 	str	r3, [r2]
    10bc:	e1a00000 	nop			@ (mov r0, r0)
    10c0:	e28bd000 	add	sp, fp, #0
    10c4:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
    10c8:	e12fff1e 	bx	lr
    10cc:	00001c6c 	.word	0x00001c6c

000010d0 <morecore>:
    10d0:	e92d4800 	push	{fp, lr}
    10d4:	e28db004 	add	fp, sp, #4
    10d8:	e24dd010 	sub	sp, sp, #16
    10dc:	e50b0010 	str	r0, [fp, #-16]
    10e0:	e51b3010 	ldr	r3, [fp, #-16]
    10e4:	e3530a01 	cmp	r3, #4096	@ 0x1000
    10e8:	2a000001 	bcs	10f4 <morecore+0x24>
    10ec:	e3a03a01 	mov	r3, #4096	@ 0x1000
    10f0:	e50b3010 	str	r3, [fp, #-16]
    10f4:	e51b3010 	ldr	r3, [fp, #-16]
    10f8:	e1a03183 	lsl	r3, r3, #3
    10fc:	e1a00003 	mov	r0, r3
    1100:	ebfffe6a 	bl	ab0 <sbrk>
    1104:	e50b0008 	str	r0, [fp, #-8]
    1108:	e51b3008 	ldr	r3, [fp, #-8]
    110c:	e3730001 	cmn	r3, #1
    1110:	1a000001 	bne	111c <morecore+0x4c>
    1114:	e3a03000 	mov	r3, #0
    1118:	ea00000a 	b	1148 <morecore+0x78>
    111c:	e51b3008 	ldr	r3, [fp, #-8]
    1120:	e50b300c 	str	r3, [fp, #-12]
    1124:	e51b300c 	ldr	r3, [fp, #-12]
    1128:	e51b2010 	ldr	r2, [fp, #-16]
    112c:	e5832004 	str	r2, [r3, #4]
    1130:	e51b300c 	ldr	r3, [fp, #-12]
    1134:	e2833008 	add	r3, r3, #8
    1138:	e1a00003 	mov	r0, r3
    113c:	ebffff84 	bl	f54 <free>
    1140:	e59f300c 	ldr	r3, [pc, #12]	@ 1154 <morecore+0x84>
    1144:	e5933000 	ldr	r3, [r3]
    1148:	e1a00003 	mov	r0, r3
    114c:	e24bd004 	sub	sp, fp, #4
    1150:	e8bd8800 	pop	{fp, pc}
    1154:	00001c6c 	.word	0x00001c6c

00001158 <malloc>:
    1158:	e92d4800 	push	{fp, lr}
    115c:	e28db004 	add	fp, sp, #4
    1160:	e24dd018 	sub	sp, sp, #24
    1164:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
    1168:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
    116c:	e2833007 	add	r3, r3, #7
    1170:	e1a031a3 	lsr	r3, r3, #3
    1174:	e2833001 	add	r3, r3, #1
    1178:	e50b3010 	str	r3, [fp, #-16]
    117c:	e59f3134 	ldr	r3, [pc, #308]	@ 12b8 <malloc+0x160>
    1180:	e5933000 	ldr	r3, [r3]
    1184:	e50b300c 	str	r3, [fp, #-12]
    1188:	e51b300c 	ldr	r3, [fp, #-12]
    118c:	e3530000 	cmp	r3, #0
    1190:	1a00000b 	bne	11c4 <malloc+0x6c>
    1194:	e59f3120 	ldr	r3, [pc, #288]	@ 12bc <malloc+0x164>
    1198:	e50b300c 	str	r3, [fp, #-12]
    119c:	e59f2114 	ldr	r2, [pc, #276]	@ 12b8 <malloc+0x160>
    11a0:	e51b300c 	ldr	r3, [fp, #-12]
    11a4:	e5823000 	str	r3, [r2]
    11a8:	e59f3108 	ldr	r3, [pc, #264]	@ 12b8 <malloc+0x160>
    11ac:	e5933000 	ldr	r3, [r3]
    11b0:	e59f2104 	ldr	r2, [pc, #260]	@ 12bc <malloc+0x164>
    11b4:	e5823000 	str	r3, [r2]
    11b8:	e59f30fc 	ldr	r3, [pc, #252]	@ 12bc <malloc+0x164>
    11bc:	e3a02000 	mov	r2, #0
    11c0:	e5832004 	str	r2, [r3, #4]
    11c4:	e51b300c 	ldr	r3, [fp, #-12]
    11c8:	e5933000 	ldr	r3, [r3]
    11cc:	e50b3008 	str	r3, [fp, #-8]
    11d0:	e51b3008 	ldr	r3, [fp, #-8]
    11d4:	e5933004 	ldr	r3, [r3, #4]
    11d8:	e51b2010 	ldr	r2, [fp, #-16]
    11dc:	e1520003 	cmp	r2, r3
    11e0:	8a00001e 	bhi	1260 <malloc+0x108>
    11e4:	e51b3008 	ldr	r3, [fp, #-8]
    11e8:	e5933004 	ldr	r3, [r3, #4]
    11ec:	e51b2010 	ldr	r2, [fp, #-16]
    11f0:	e1520003 	cmp	r2, r3
    11f4:	1a000004 	bne	120c <malloc+0xb4>
    11f8:	e51b3008 	ldr	r3, [fp, #-8]
    11fc:	e5932000 	ldr	r2, [r3]
    1200:	e51b300c 	ldr	r3, [fp, #-12]
    1204:	e5832000 	str	r2, [r3]
    1208:	ea00000e 	b	1248 <malloc+0xf0>
    120c:	e51b3008 	ldr	r3, [fp, #-8]
    1210:	e5932004 	ldr	r2, [r3, #4]
    1214:	e51b3010 	ldr	r3, [fp, #-16]
    1218:	e0422003 	sub	r2, r2, r3
    121c:	e51b3008 	ldr	r3, [fp, #-8]
    1220:	e5832004 	str	r2, [r3, #4]
    1224:	e51b3008 	ldr	r3, [fp, #-8]
    1228:	e5933004 	ldr	r3, [r3, #4]
    122c:	e1a03183 	lsl	r3, r3, #3
    1230:	e51b2008 	ldr	r2, [fp, #-8]
    1234:	e0823003 	add	r3, r2, r3
    1238:	e50b3008 	str	r3, [fp, #-8]
    123c:	e51b3008 	ldr	r3, [fp, #-8]
    1240:	e51b2010 	ldr	r2, [fp, #-16]
    1244:	e5832004 	str	r2, [r3, #4]
    1248:	e59f2068 	ldr	r2, [pc, #104]	@ 12b8 <malloc+0x160>
    124c:	e51b300c 	ldr	r3, [fp, #-12]
    1250:	e5823000 	str	r3, [r2]
    1254:	e51b3008 	ldr	r3, [fp, #-8]
    1258:	e2833008 	add	r3, r3, #8
    125c:	ea000012 	b	12ac <malloc+0x154>
    1260:	e59f3050 	ldr	r3, [pc, #80]	@ 12b8 <malloc+0x160>
    1264:	e5933000 	ldr	r3, [r3]
    1268:	e51b2008 	ldr	r2, [fp, #-8]
    126c:	e1520003 	cmp	r2, r3
    1270:	1a000007 	bne	1294 <malloc+0x13c>
    1274:	e51b0010 	ldr	r0, [fp, #-16]
    1278:	ebffff94 	bl	10d0 <morecore>
    127c:	e50b0008 	str	r0, [fp, #-8]
    1280:	e51b3008 	ldr	r3, [fp, #-8]
    1284:	e3530000 	cmp	r3, #0
    1288:	1a000001 	bne	1294 <malloc+0x13c>
    128c:	e3a03000 	mov	r3, #0
    1290:	ea000005 	b	12ac <malloc+0x154>
    1294:	e51b3008 	ldr	r3, [fp, #-8]
    1298:	e50b300c 	str	r3, [fp, #-12]
    129c:	e51b3008 	ldr	r3, [fp, #-8]
    12a0:	e5933000 	ldr	r3, [r3]
    12a4:	e50b3008 	str	r3, [fp, #-8]
    12a8:	eaffffc8 	b	11d0 <malloc+0x78>
    12ac:	e1a00003 	mov	r0, r3
    12b0:	e24bd004 	sub	sp, fp, #4
    12b4:	e8bd8800 	pop	{fp, pc}
    12b8:	00001c6c 	.word	0x00001c6c
    12bc:	00001c64 	.word	0x00001c64
    12c0:	e3a0c0ff 	mov	ip, #255	@ 0xff
    12c4:	e01c2ba0 	ands	r2, ip, r0, lsr #23
    12c8:	101c3ba1 	andsne	r3, ip, r1, lsr #23
    12cc:	1132000c 	teqne	r2, ip
    12d0:	1133000c 	teqne	r3, ip
    12d4:	0a00003e 	beq	13d4 <malloc+0x27c>
    12d8:	e0822003 	add	r2, r2, r3
    12dc:	e020c001 	eor	ip, r0, r1
    12e0:	e1b00480 	lsls	r0, r0, #9
    12e4:	11b01481 	lslsne	r1, r1, #9
    12e8:	0a000010 	beq	1330 <malloc+0x1d8>
    12ec:	e3a03302 	mov	r3, #134217728	@ 0x8000000
    12f0:	e18302a0 	orr	r0, r3, r0, lsr #5
    12f4:	e18312a1 	orr	r1, r3, r1, lsr #5
    12f8:	e0813190 	umull	r3, r1, r0, r1
    12fc:	e20c0102 	and	r0, ip, #-2147483648	@ 0x80000000
    1300:	e3510502 	cmp	r1, #8388608	@ 0x800000
    1304:	31a01081 	lslcc	r1, r1, #1
    1308:	31811fa3 	orrcc	r1, r1, r3, lsr #31
    130c:	31a03083 	lslcc	r3, r3, #1
    1310:	e1800001 	orr	r0, r0, r1
    1314:	e2c2207f 	sbc	r2, r2, #127	@ 0x7f
    1318:	e35200fd 	cmp	r2, #253	@ 0xfd
    131c:	8a00000f 	bhi	1360 <malloc+0x208>
    1320:	e3530102 	cmp	r3, #-2147483648	@ 0x80000000
    1324:	e0a00b82 	adc	r0, r0, r2, lsl #23
    1328:	03c00001 	biceq	r0, r0, #1
    132c:	e12fff1e 	bx	lr
    1330:	e3300000 	teq	r0, #0
    1334:	e20cc102 	and	ip, ip, #-2147483648	@ 0x80000000
    1338:	01a01481 	lsleq	r1, r1, #9
    133c:	e18c04a0 	orr	r0, ip, r0, lsr #9
    1340:	e18004a1 	orr	r0, r0, r1, lsr #9
    1344:	e252207f 	subs	r2, r2, #127	@ 0x7f
    1348:	c27230ff 	rsbsgt	r3, r2, #255	@ 0xff
    134c:	c1800b82 	orrgt	r0, r0, r2, lsl #23
    1350:	c12fff1e 	bxgt	lr
    1354:	e3800502 	orr	r0, r0, #8388608	@ 0x800000
    1358:	e3a03000 	mov	r3, #0
    135c:	e2522001 	subs	r2, r2, #1
    1360:	ca000035 	bgt	143c <malloc+0x2e4>
    1364:	e3720019 	cmn	r2, #25
    1368:	d2000102 	andle	r0, r0, #-2147483648	@ 0x80000000
    136c:	d12fff1e 	bxle	lr
    1370:	e2622000 	rsb	r2, r2, #0
    1374:	e1b01080 	lsls	r1, r0, #1
    1378:	e1a01231 	lsr	r1, r1, r2
    137c:	e2622020 	rsb	r2, r2, #32
    1380:	e1a0c210 	lsl	ip, r0, r2
    1384:	e1b00061 	rrxs	r0, r1
    1388:	e2a00000 	adc	r0, r0, #0
    138c:	e193308c 	orrs	r3, r3, ip, lsl #1
    1390:	01c00fac 	biceq	r0, r0, ip, lsr #31
    1394:	e12fff1e 	bx	lr
    1398:	e3320000 	teq	r2, #0
    139c:	e200c102 	and	ip, r0, #-2147483648	@ 0x80000000
    13a0:	01a00080 	lsleq	r0, r0, #1
    13a4:	03100502 	tsteq	r0, #8388608	@ 0x800000
    13a8:	02422001 	subeq	r2, r2, #1
    13ac:	0afffffb 	beq	13a0 <malloc+0x248>
    13b0:	e180000c 	orr	r0, r0, ip
    13b4:	e3330000 	teq	r3, #0
    13b8:	e201c102 	and	ip, r1, #-2147483648	@ 0x80000000
    13bc:	01a01081 	lsleq	r1, r1, #1
    13c0:	03110502 	tsteq	r1, #8388608	@ 0x800000
    13c4:	02433001 	subeq	r3, r3, #1
    13c8:	0afffffb 	beq	13bc <malloc+0x264>
    13cc:	e181100c 	orr	r1, r1, ip
    13d0:	eaffffc0 	b	12d8 <malloc+0x180>
    13d4:	e00c3ba1 	and	r3, ip, r1, lsr #23
    13d8:	e132000c 	teq	r2, ip
    13dc:	1133000c 	teqne	r3, ip
    13e0:	0a000005 	beq	13fc <malloc+0x2a4>
    13e4:	e3d0c102 	bics	ip, r0, #-2147483648	@ 0x80000000
    13e8:	13d1c102 	bicsne	ip, r1, #-2147483648	@ 0x80000000
    13ec:	1affffe9 	bne	1398 <malloc+0x240>
    13f0:	e0200001 	eor	r0, r0, r1
    13f4:	e2000102 	and	r0, r0, #-2147483648	@ 0x80000000
    13f8:	e12fff1e 	bx	lr
    13fc:	e3300000 	teq	r0, #0
    1400:	13300102 	teqne	r0, #-2147483648	@ 0x80000000
    1404:	01a00001 	moveq	r0, r1
    1408:	13310000 	teqne	r1, #0
    140c:	13310102 	teqne	r1, #-2147483648	@ 0x80000000
    1410:	0a00000d 	beq	144c <malloc+0x2f4>
    1414:	e132000c 	teq	r2, ip
    1418:	1a000001 	bne	1424 <malloc+0x2cc>
    141c:	e1b02480 	lsls	r2, r0, #9
    1420:	1a000009 	bne	144c <malloc+0x2f4>
    1424:	e133000c 	teq	r3, ip
    1428:	1a000002 	bne	1438 <malloc+0x2e0>
    142c:	e1b03481 	lsls	r3, r1, #9
    1430:	11a00001 	movne	r0, r1
    1434:	1a000004 	bne	144c <malloc+0x2f4>
    1438:	e0200001 	eor	r0, r0, r1
    143c:	e2000102 	and	r0, r0, #-2147483648	@ 0x80000000
    1440:	e380047f 	orr	r0, r0, #2130706432	@ 0x7f000000
    1444:	e3800502 	orr	r0, r0, #8388608	@ 0x800000
    1448:	e12fff1e 	bx	lr
    144c:	e380047f 	orr	r0, r0, #2130706432	@ 0x7f000000
    1450:	e3800503 	orr	r0, r0, #12582912	@ 0xc00000
    1454:	e12fff1e 	bx	lr

00001458 <__udivsi3>:
    1458:	e2512001 	subs	r2, r1, #1
    145c:	012fff1e 	bxeq	lr
    1460:	3a000036 	bcc	1540 <__udivsi3+0xe8>
    1464:	e1500001 	cmp	r0, r1
    1468:	9a000022 	bls	14f8 <__udivsi3+0xa0>
    146c:	e1110002 	tst	r1, r2
    1470:	0a000023 	beq	1504 <__udivsi3+0xac>
    1474:	e311020e 	tst	r1, #-536870912	@ 0xe0000000
    1478:	01a01181 	lsleq	r1, r1, #3
    147c:	03a03008 	moveq	r3, #8
    1480:	13a03001 	movne	r3, #1
    1484:	e3510201 	cmp	r1, #268435456	@ 0x10000000
    1488:	31510000 	cmpcc	r1, r0
    148c:	31a01201 	lslcc	r1, r1, #4
    1490:	31a03203 	lslcc	r3, r3, #4
    1494:	3afffffa 	bcc	1484 <__udivsi3+0x2c>
    1498:	e3510102 	cmp	r1, #-2147483648	@ 0x80000000
    149c:	31510000 	cmpcc	r1, r0
    14a0:	31a01081 	lslcc	r1, r1, #1
    14a4:	31a03083 	lslcc	r3, r3, #1
    14a8:	3afffffa 	bcc	1498 <__udivsi3+0x40>
    14ac:	e3a02000 	mov	r2, #0
    14b0:	e1500001 	cmp	r0, r1
    14b4:	20400001 	subcs	r0, r0, r1
    14b8:	21822003 	orrcs	r2, r2, r3
    14bc:	e15000a1 	cmp	r0, r1, lsr #1
    14c0:	204000a1 	subcs	r0, r0, r1, lsr #1
    14c4:	218220a3 	orrcs	r2, r2, r3, lsr #1
    14c8:	e1500121 	cmp	r0, r1, lsr #2
    14cc:	20400121 	subcs	r0, r0, r1, lsr #2
    14d0:	21822123 	orrcs	r2, r2, r3, lsr #2
    14d4:	e15001a1 	cmp	r0, r1, lsr #3
    14d8:	204001a1 	subcs	r0, r0, r1, lsr #3
    14dc:	218221a3 	orrcs	r2, r2, r3, lsr #3
    14e0:	e3500000 	cmp	r0, #0
    14e4:	11b03223 	lsrsne	r3, r3, #4
    14e8:	11a01221 	lsrne	r1, r1, #4
    14ec:	1affffef 	bne	14b0 <__udivsi3+0x58>
    14f0:	e1a00002 	mov	r0, r2
    14f4:	e12fff1e 	bx	lr
    14f8:	03a00001 	moveq	r0, #1
    14fc:	13a00000 	movne	r0, #0
    1500:	e12fff1e 	bx	lr
    1504:	e3510801 	cmp	r1, #65536	@ 0x10000
    1508:	21a01821 	lsrcs	r1, r1, #16
    150c:	23a02010 	movcs	r2, #16
    1510:	33a02000 	movcc	r2, #0
    1514:	e3510c01 	cmp	r1, #256	@ 0x100
    1518:	21a01421 	lsrcs	r1, r1, #8
    151c:	22822008 	addcs	r2, r2, #8
    1520:	e3510010 	cmp	r1, #16
    1524:	21a01221 	lsrcs	r1, r1, #4
    1528:	22822004 	addcs	r2, r2, #4
    152c:	e3510004 	cmp	r1, #4
    1530:	82822003 	addhi	r2, r2, #3
    1534:	908220a1 	addls	r2, r2, r1, lsr #1
    1538:	e1a00230 	lsr	r0, r0, r2
    153c:	e12fff1e 	bx	lr
    1540:	e3500000 	cmp	r0, #0
    1544:	13e00000 	mvnne	r0, #0
    1548:	ea000007 	b	156c <__aeabi_idiv0>

0000154c <__aeabi_uidivmod>:
    154c:	e3510000 	cmp	r1, #0
    1550:	0afffffa 	beq	1540 <__udivsi3+0xe8>
    1554:	e92d4003 	push	{r0, r1, lr}
    1558:	ebffffbe 	bl	1458 <__udivsi3>
    155c:	e8bd4006 	pop	{r1, r2, lr}
    1560:	e0030092 	mul	r3, r2, r0
    1564:	e0411003 	sub	r1, r1, r3
    1568:	e12fff1e 	bx	lr

0000156c <__aeabi_idiv0>:
    156c:	e12fff1e 	bx	lr

00001570 <__aeabi_frsub>:
    1570:	e2200102 	eor	r0, r0, #-2147483648	@ 0x80000000
    1574:	ea000000 	b	157c <__addsf3>

00001578 <__aeabi_fsub>:
    1578:	e2211102 	eor	r1, r1, #-2147483648	@ 0x80000000

0000157c <__addsf3>:
    157c:	e1b02080 	lsls	r2, r0, #1
    1580:	11b03081 	lslsne	r3, r1, #1
    1584:	11320003 	teqne	r2, r3
    1588:	11f0cc42 	mvnsne	ip, r2, asr #24
    158c:	11f0cc43 	mvnsne	ip, r3, asr #24
    1590:	0a000047 	beq	16b4 <__addsf3+0x138>
    1594:	e1a02c22 	lsr	r2, r2, #24
    1598:	e0723c23 	rsbs	r3, r2, r3, lsr #24
    159c:	c0822003 	addgt	r2, r2, r3
    15a0:	c0201001 	eorgt	r1, r0, r1
    15a4:	c0210000 	eorgt	r0, r1, r0
    15a8:	c0201001 	eorgt	r1, r0, r1
    15ac:	b2633000 	rsblt	r3, r3, #0
    15b0:	e3530019 	cmp	r3, #25
    15b4:	812fff1e 	bxhi	lr
    15b8:	e3100102 	tst	r0, #-2147483648	@ 0x80000000
    15bc:	e3800502 	orr	r0, r0, #8388608	@ 0x800000
    15c0:	e3c004ff 	bic	r0, r0, #-16777216	@ 0xff000000
    15c4:	12600000 	rsbne	r0, r0, #0
    15c8:	e3110102 	tst	r1, #-2147483648	@ 0x80000000
    15cc:	e3811502 	orr	r1, r1, #8388608	@ 0x800000
    15d0:	e3c114ff 	bic	r1, r1, #-16777216	@ 0xff000000
    15d4:	12611000 	rsbne	r1, r1, #0
    15d8:	e1320003 	teq	r2, r3
    15dc:	0a00002e 	beq	169c <__addsf3+0x120>
    15e0:	e2422001 	sub	r2, r2, #1
    15e4:	e0900351 	adds	r0, r0, r1, asr r3
    15e8:	e2633020 	rsb	r3, r3, #32
    15ec:	e1a01311 	lsl	r1, r1, r3
    15f0:	e2003102 	and	r3, r0, #-2147483648	@ 0x80000000
    15f4:	5a000001 	bpl	1600 <__addsf3+0x84>
    15f8:	e2711000 	rsbs	r1, r1, #0
    15fc:	e2e00000 	rsc	r0, r0, #0
    1600:	e3500502 	cmp	r0, #8388608	@ 0x800000
    1604:	3a00000b 	bcc	1638 <__addsf3+0xbc>
    1608:	e3500401 	cmp	r0, #16777216	@ 0x1000000
    160c:	3a000004 	bcc	1624 <__addsf3+0xa8>
    1610:	e1b000a0 	lsrs	r0, r0, #1
    1614:	e1a01061 	rrx	r1, r1
    1618:	e2822001 	add	r2, r2, #1
    161c:	e35200fe 	cmp	r2, #254	@ 0xfe
    1620:	2a000038 	bcs	1708 <__addsf3+0x18c>
    1624:	e3510102 	cmp	r1, #-2147483648	@ 0x80000000
    1628:	e0a00b82 	adc	r0, r0, r2, lsl #23
    162c:	03c00001 	biceq	r0, r0, #1
    1630:	e1800003 	orr	r0, r0, r3
    1634:	e12fff1e 	bx	lr
    1638:	e1b01081 	lsls	r1, r1, #1
    163c:	e0a00000 	adc	r0, r0, r0
    1640:	e2522001 	subs	r2, r2, #1
    1644:	23500502 	cmpcs	r0, #8388608	@ 0x800000
    1648:	2afffff5 	bcs	1624 <__addsf3+0xa8>
    164c:	e1b0c620 	lsrs	ip, r0, #12
    1650:	01a00600 	lsleq	r0, r0, #12
    1654:	0242200c 	subeq	r2, r2, #12
    1658:	e31008ff 	tst	r0, #16711680	@ 0xff0000
    165c:	01a00400 	lsleq	r0, r0, #8
    1660:	02422008 	subeq	r2, r2, #8
    1664:	e310060f 	tst	r0, #15728640	@ 0xf00000
    1668:	01a00200 	lsleq	r0, r0, #4
    166c:	02422004 	subeq	r2, r2, #4
    1670:	e3100503 	tst	r0, #12582912	@ 0xc00000
    1674:	01a00100 	lsleq	r0, r0, #2
    1678:	02422002 	subeq	r2, r2, #2
    167c:	e3500502 	cmp	r0, #8388608	@ 0x800000
    1680:	31a00080 	lslcc	r0, r0, #1
    1684:	e2d22000 	sbcs	r2, r2, #0
    1688:	a0800b82 	addge	r0, r0, r2, lsl #23
    168c:	b2622000 	rsblt	r2, r2, #0
    1690:	a1800003 	orrge	r0, r0, r3
    1694:	b1830230 	orrlt	r0, r3, r0, lsr r2
    1698:	e12fff1e 	bx	lr
    169c:	e3320000 	teq	r2, #0
    16a0:	e2211502 	eor	r1, r1, #8388608	@ 0x800000
    16a4:	02200502 	eoreq	r0, r0, #8388608	@ 0x800000
    16a8:	02822001 	addeq	r2, r2, #1
    16ac:	12433001 	subne	r3, r3, #1
    16b0:	eaffffca 	b	15e0 <__addsf3+0x64>
    16b4:	e1a03081 	lsl	r3, r1, #1
    16b8:	e1f0cc42 	mvns	ip, r2, asr #24
    16bc:	11f0cc43 	mvnsne	ip, r3, asr #24
    16c0:	0a000013 	beq	1714 <__addsf3+0x198>
    16c4:	e1320003 	teq	r2, r3
    16c8:	0a000002 	beq	16d8 <__addsf3+0x15c>
    16cc:	e3320000 	teq	r2, #0
    16d0:	01a00001 	moveq	r0, r1
    16d4:	e12fff1e 	bx	lr
    16d8:	e1300001 	teq	r0, r1
    16dc:	13a00000 	movne	r0, #0
    16e0:	112fff1e 	bxne	lr
    16e4:	e31204ff 	tst	r2, #-16777216	@ 0xff000000
    16e8:	1a000002 	bne	16f8 <__addsf3+0x17c>
    16ec:	e1b00080 	lsls	r0, r0, #1
    16f0:	23800102 	orrcs	r0, r0, #-2147483648	@ 0x80000000
    16f4:	e12fff1e 	bx	lr
    16f8:	e2922402 	adds	r2, r2, #33554432	@ 0x2000000
    16fc:	32800502 	addcc	r0, r0, #8388608	@ 0x800000
    1700:	312fff1e 	bxcc	lr
    1704:	e2003102 	and	r3, r0, #-2147483648	@ 0x80000000
    1708:	e383047f 	orr	r0, r3, #2130706432	@ 0x7f000000
    170c:	e3800502 	orr	r0, r0, #8388608	@ 0x800000
    1710:	e12fff1e 	bx	lr
    1714:	e1f02c42 	mvns	r2, r2, asr #24
    1718:	11a00001 	movne	r0, r1
    171c:	01f03c43 	mvnseq	r3, r3, asr #24
    1720:	11a01000 	movne	r1, r0
    1724:	e1b02480 	lsls	r2, r0, #9
    1728:	01b03481 	lslseq	r3, r1, #9
    172c:	01300001 	teqeq	r0, r1
    1730:	13800501 	orrne	r0, r0, #4194304	@ 0x400000
    1734:	e12fff1e 	bx	lr

00001738 <__aeabi_ui2f>:
    1738:	e3a03000 	mov	r3, #0
    173c:	ea000001 	b	1748 <__aeabi_i2f+0x8>

00001740 <__aeabi_i2f>:
    1740:	e2103102 	ands	r3, r0, #-2147483648	@ 0x80000000
    1744:	42600000 	rsbmi	r0, r0, #0
    1748:	e1b0c000 	movs	ip, r0
    174c:	012fff1e 	bxeq	lr
    1750:	e383344b 	orr	r3, r3, #1258291200	@ 0x4b000000
    1754:	e1a01000 	mov	r1, r0
    1758:	e3a00000 	mov	r0, #0
    175c:	ea00000f 	b	17a0 <__aeabi_l2f+0x30>

00001760 <__aeabi_ul2f>:
    1760:	e1902001 	orrs	r2, r0, r1
    1764:	012fff1e 	bxeq	lr
    1768:	e3a03000 	mov	r3, #0
    176c:	ea000005 	b	1788 <__aeabi_l2f+0x18>

00001770 <__aeabi_l2f>:
    1770:	e1902001 	orrs	r2, r0, r1
    1774:	012fff1e 	bxeq	lr
    1778:	e2113102 	ands	r3, r1, #-2147483648	@ 0x80000000
    177c:	5a000001 	bpl	1788 <__aeabi_l2f+0x18>
    1780:	e2700000 	rsbs	r0, r0, #0
    1784:	e2e11000 	rsc	r1, r1, #0
    1788:	e1b0c001 	movs	ip, r1
    178c:	01a0c000 	moveq	ip, r0
    1790:	01a01000 	moveq	r1, r0
    1794:	03a00000 	moveq	r0, #0
    1798:	e383345b 	orr	r3, r3, #1526726656	@ 0x5b000000
    179c:	02433201 	subeq	r3, r3, #268435456	@ 0x10000000
    17a0:	e2433502 	sub	r3, r3, #8388608	@ 0x800000
    17a4:	e3a02017 	mov	r2, #23
    17a8:	e35c0801 	cmp	ip, #65536	@ 0x10000
    17ac:	21a0c82c 	lsrcs	ip, ip, #16
    17b0:	22422010 	subcs	r2, r2, #16
    17b4:	e35c0c01 	cmp	ip, #256	@ 0x100
    17b8:	21a0c42c 	lsrcs	ip, ip, #8
    17bc:	22422008 	subcs	r2, r2, #8
    17c0:	e35c0010 	cmp	ip, #16
    17c4:	21a0c22c 	lsrcs	ip, ip, #4
    17c8:	22422004 	subcs	r2, r2, #4
    17cc:	e35c0004 	cmp	ip, #4
    17d0:	22422002 	subcs	r2, r2, #2
    17d4:	304220ac 	subcc	r2, r2, ip, lsr #1
    17d8:	e05221ac 	subs	r2, r2, ip, lsr #3
    17dc:	e0433b82 	sub	r3, r3, r2, lsl #23
    17e0:	ba000006 	blt	1800 <__aeabi_l2f+0x90>
    17e4:	e0833211 	add	r3, r3, r1, lsl r2
    17e8:	e1a0c210 	lsl	ip, r0, r2
    17ec:	e2622020 	rsb	r2, r2, #32
    17f0:	e35c0102 	cmp	ip, #-2147483648	@ 0x80000000
    17f4:	e0a30230 	adc	r0, r3, r0, lsr r2
    17f8:	03c00001 	biceq	r0, r0, #1
    17fc:	e12fff1e 	bx	lr
    1800:	e2822020 	add	r2, r2, #32
    1804:	e1a0c211 	lsl	ip, r1, r2
    1808:	e2622020 	rsb	r2, r2, #32
    180c:	e190008c 	orrs	r0, r0, ip, lsl #1
    1810:	e0a30231 	adc	r0, r3, r1, lsr r2
    1814:	01c00fac 	biceq	r0, r0, ip, lsr #31
    1818:	e12fff1e 	bx	lr

0000181c <__aeabi_fmul>:
    181c:	e3a0c0ff 	mov	ip, #255	@ 0xff
    1820:	e01c2ba0 	ands	r2, ip, r0, lsr #23
    1824:	101c3ba1 	andsne	r3, ip, r1, lsr #23
    1828:	1132000c 	teqne	r2, ip
    182c:	1133000c 	teqne	r3, ip
    1830:	0a00003e 	beq	1930 <__aeabi_fmul+0x114>
    1834:	e0822003 	add	r2, r2, r3
    1838:	e020c001 	eor	ip, r0, r1
    183c:	e1b00480 	lsls	r0, r0, #9
    1840:	11b01481 	lslsne	r1, r1, #9
    1844:	0a000010 	beq	188c <__aeabi_fmul+0x70>
    1848:	e3a03302 	mov	r3, #134217728	@ 0x8000000
    184c:	e18302a0 	orr	r0, r3, r0, lsr #5
    1850:	e18312a1 	orr	r1, r3, r1, lsr #5
    1854:	e0813190 	umull	r3, r1, r0, r1
    1858:	e20c0102 	and	r0, ip, #-2147483648	@ 0x80000000
    185c:	e3510502 	cmp	r1, #8388608	@ 0x800000
    1860:	31a01081 	lslcc	r1, r1, #1
    1864:	31811fa3 	orrcc	r1, r1, r3, lsr #31
    1868:	31a03083 	lslcc	r3, r3, #1
    186c:	e1800001 	orr	r0, r0, r1
    1870:	e2c2207f 	sbc	r2, r2, #127	@ 0x7f
    1874:	e35200fd 	cmp	r2, #253	@ 0xfd
    1878:	8a00000f 	bhi	18bc <__aeabi_fmul+0xa0>
    187c:	e3530102 	cmp	r3, #-2147483648	@ 0x80000000
    1880:	e0a00b82 	adc	r0, r0, r2, lsl #23
    1884:	03c00001 	biceq	r0, r0, #1
    1888:	e12fff1e 	bx	lr
    188c:	e3300000 	teq	r0, #0
    1890:	e20cc102 	and	ip, ip, #-2147483648	@ 0x80000000
    1894:	01a01481 	lsleq	r1, r1, #9
    1898:	e18c04a0 	orr	r0, ip, r0, lsr #9
    189c:	e18004a1 	orr	r0, r0, r1, lsr #9
    18a0:	e252207f 	subs	r2, r2, #127	@ 0x7f
    18a4:	c27230ff 	rsbsgt	r3, r2, #255	@ 0xff
    18a8:	c1800b82 	orrgt	r0, r0, r2, lsl #23
    18ac:	c12fff1e 	bxgt	lr
    18b0:	e3800502 	orr	r0, r0, #8388608	@ 0x800000
    18b4:	e3a03000 	mov	r3, #0
    18b8:	e2522001 	subs	r2, r2, #1
    18bc:	ca000035 	bgt	1998 <__aeabi_fmul+0x17c>
    18c0:	e3720019 	cmn	r2, #25
    18c4:	d2000102 	andle	r0, r0, #-2147483648	@ 0x80000000
    18c8:	d12fff1e 	bxle	lr
    18cc:	e2622000 	rsb	r2, r2, #0
    18d0:	e1b01080 	lsls	r1, r0, #1
    18d4:	e1a01231 	lsr	r1, r1, r2
    18d8:	e2622020 	rsb	r2, r2, #32
    18dc:	e1a0c210 	lsl	ip, r0, r2
    18e0:	e1b00061 	rrxs	r0, r1
    18e4:	e2a00000 	adc	r0, r0, #0
    18e8:	e193308c 	orrs	r3, r3, ip, lsl #1
    18ec:	01c00fac 	biceq	r0, r0, ip, lsr #31
    18f0:	e12fff1e 	bx	lr
    18f4:	e3320000 	teq	r2, #0
    18f8:	e200c102 	and	ip, r0, #-2147483648	@ 0x80000000
    18fc:	01a00080 	lsleq	r0, r0, #1
    1900:	03100502 	tsteq	r0, #8388608	@ 0x800000
    1904:	02422001 	subeq	r2, r2, #1
    1908:	0afffffb 	beq	18fc <__aeabi_fmul+0xe0>
    190c:	e180000c 	orr	r0, r0, ip
    1910:	e3330000 	teq	r3, #0
    1914:	e201c102 	and	ip, r1, #-2147483648	@ 0x80000000
    1918:	01a01081 	lsleq	r1, r1, #1
    191c:	03110502 	tsteq	r1, #8388608	@ 0x800000
    1920:	02433001 	subeq	r3, r3, #1
    1924:	0afffffb 	beq	1918 <__aeabi_fmul+0xfc>
    1928:	e181100c 	orr	r1, r1, ip
    192c:	eaffffc0 	b	1834 <__aeabi_fmul+0x18>
    1930:	e00c3ba1 	and	r3, ip, r1, lsr #23
    1934:	e132000c 	teq	r2, ip
    1938:	1133000c 	teqne	r3, ip
    193c:	0a000005 	beq	1958 <__aeabi_fmul+0x13c>
    1940:	e3d0c102 	bics	ip, r0, #-2147483648	@ 0x80000000
    1944:	13d1c102 	bicsne	ip, r1, #-2147483648	@ 0x80000000
    1948:	1affffe9 	bne	18f4 <__aeabi_fmul+0xd8>
    194c:	e0200001 	eor	r0, r0, r1
    1950:	e2000102 	and	r0, r0, #-2147483648	@ 0x80000000
    1954:	e12fff1e 	bx	lr
    1958:	e3300000 	teq	r0, #0
    195c:	13300102 	teqne	r0, #-2147483648	@ 0x80000000
    1960:	01a00001 	moveq	r0, r1
    1964:	13310000 	teqne	r1, #0
    1968:	13310102 	teqne	r1, #-2147483648	@ 0x80000000
    196c:	0a00000d 	beq	19a8 <__aeabi_fmul+0x18c>
    1970:	e132000c 	teq	r2, ip
    1974:	1a000001 	bne	1980 <__aeabi_fmul+0x164>
    1978:	e1b02480 	lsls	r2, r0, #9
    197c:	1a000009 	bne	19a8 <__aeabi_fmul+0x18c>
    1980:	e133000c 	teq	r3, ip
    1984:	1a000002 	bne	1994 <__aeabi_fmul+0x178>
    1988:	e1b03481 	lsls	r3, r1, #9
    198c:	11a00001 	movne	r0, r1
    1990:	1a000004 	bne	19a8 <__aeabi_fmul+0x18c>
    1994:	e0200001 	eor	r0, r0, r1
    1998:	e2000102 	and	r0, r0, #-2147483648	@ 0x80000000
    199c:	e380047f 	orr	r0, r0, #2130706432	@ 0x7f000000
    19a0:	e3800502 	orr	r0, r0, #8388608	@ 0x800000
    19a4:	e12fff1e 	bx	lr
    19a8:	e380047f 	orr	r0, r0, #2130706432	@ 0x7f000000
    19ac:	e3800503 	orr	r0, r0, #12582912	@ 0xc00000
    19b0:	e12fff1e 	bx	lr

000019b4 <__aeabi_fdiv>:
    19b4:	e3a0c0ff 	mov	ip, #255	@ 0xff
    19b8:	e01c2ba0 	ands	r2, ip, r0, lsr #23
    19bc:	101c3ba1 	andsne	r3, ip, r1, lsr #23
    19c0:	1132000c 	teqne	r2, ip
    19c4:	1133000c 	teqne	r3, ip
    19c8:	0a00003a 	beq	1ab8 <__aeabi_fdiv+0x104>
    19cc:	e0422003 	sub	r2, r2, r3
    19d0:	e020c001 	eor	ip, r0, r1
    19d4:	e1b01481 	lsls	r1, r1, #9
    19d8:	e1a00480 	lsl	r0, r0, #9
    19dc:	0a00001c 	beq	1a54 <__aeabi_fdiv+0xa0>
    19e0:	e3a03201 	mov	r3, #268435456	@ 0x10000000
    19e4:	e1831221 	orr	r1, r3, r1, lsr #4
    19e8:	e1833220 	orr	r3, r3, r0, lsr #4
    19ec:	e20c0102 	and	r0, ip, #-2147483648	@ 0x80000000
    19f0:	e1530001 	cmp	r3, r1
    19f4:	31a03083 	lslcc	r3, r3, #1
    19f8:	e2a2207d 	adc	r2, r2, #125	@ 0x7d
    19fc:	e3a0c502 	mov	ip, #8388608	@ 0x800000
    1a00:	e1530001 	cmp	r3, r1
    1a04:	20433001 	subcs	r3, r3, r1
    1a08:	2180000c 	orrcs	r0, r0, ip
    1a0c:	e15300a1 	cmp	r3, r1, lsr #1
    1a10:	204330a1 	subcs	r3, r3, r1, lsr #1
    1a14:	218000ac 	orrcs	r0, r0, ip, lsr #1
    1a18:	e1530121 	cmp	r3, r1, lsr #2
    1a1c:	20433121 	subcs	r3, r3, r1, lsr #2
    1a20:	2180012c 	orrcs	r0, r0, ip, lsr #2
    1a24:	e15301a1 	cmp	r3, r1, lsr #3
    1a28:	204331a1 	subcs	r3, r3, r1, lsr #3
    1a2c:	218001ac 	orrcs	r0, r0, ip, lsr #3
    1a30:	e1b03203 	lsls	r3, r3, #4
    1a34:	11b0c22c 	lsrsne	ip, ip, #4
    1a38:	1afffff0 	bne	1a00 <__aeabi_fdiv+0x4c>
    1a3c:	e35200fd 	cmp	r2, #253	@ 0xfd
    1a40:	8affff9d 	bhi	18bc <__aeabi_fmul+0xa0>
    1a44:	e1530001 	cmp	r3, r1
    1a48:	e0a00b82 	adc	r0, r0, r2, lsl #23
    1a4c:	03c00001 	biceq	r0, r0, #1
    1a50:	e12fff1e 	bx	lr
    1a54:	e20cc102 	and	ip, ip, #-2147483648	@ 0x80000000
    1a58:	e18c04a0 	orr	r0, ip, r0, lsr #9
    1a5c:	e292207f 	adds	r2, r2, #127	@ 0x7f
    1a60:	c27230ff 	rsbsgt	r3, r2, #255	@ 0xff
    1a64:	c1800b82 	orrgt	r0, r0, r2, lsl #23
    1a68:	c12fff1e 	bxgt	lr
    1a6c:	e3800502 	orr	r0, r0, #8388608	@ 0x800000
    1a70:	e3a03000 	mov	r3, #0
    1a74:	e2522001 	subs	r2, r2, #1
    1a78:	eaffff8f 	b	18bc <__aeabi_fmul+0xa0>
    1a7c:	e3320000 	teq	r2, #0
    1a80:	e200c102 	and	ip, r0, #-2147483648	@ 0x80000000
    1a84:	01a00080 	lsleq	r0, r0, #1
    1a88:	03100502 	tsteq	r0, #8388608	@ 0x800000
    1a8c:	02422001 	subeq	r2, r2, #1
    1a90:	0afffffb 	beq	1a84 <__aeabi_fdiv+0xd0>
    1a94:	e180000c 	orr	r0, r0, ip
    1a98:	e3330000 	teq	r3, #0
    1a9c:	e201c102 	and	ip, r1, #-2147483648	@ 0x80000000
    1aa0:	01a01081 	lsleq	r1, r1, #1
    1aa4:	03110502 	tsteq	r1, #8388608	@ 0x800000
    1aa8:	02433001 	subeq	r3, r3, #1
    1aac:	0afffffb 	beq	1aa0 <__aeabi_fdiv+0xec>
    1ab0:	e181100c 	orr	r1, r1, ip
    1ab4:	eaffffc4 	b	19cc <__aeabi_fdiv+0x18>
    1ab8:	e00c3ba1 	and	r3, ip, r1, lsr #23
    1abc:	e132000c 	teq	r2, ip
    1ac0:	1a000005 	bne	1adc <__aeabi_fdiv+0x128>
    1ac4:	e1b02480 	lsls	r2, r0, #9
    1ac8:	1affffb6 	bne	19a8 <__aeabi_fmul+0x18c>
    1acc:	e133000c 	teq	r3, ip
    1ad0:	1affffaf 	bne	1994 <__aeabi_fmul+0x178>
    1ad4:	e1a00001 	mov	r0, r1
    1ad8:	eaffffb2 	b	19a8 <__aeabi_fmul+0x18c>
    1adc:	e133000c 	teq	r3, ip
    1ae0:	1a000003 	bne	1af4 <__aeabi_fdiv+0x140>
    1ae4:	e1b03481 	lsls	r3, r1, #9
    1ae8:	0affff97 	beq	194c <__aeabi_fmul+0x130>
    1aec:	e1a00001 	mov	r0, r1
    1af0:	eaffffac 	b	19a8 <__aeabi_fmul+0x18c>
    1af4:	e3d0c102 	bics	ip, r0, #-2147483648	@ 0x80000000
    1af8:	13d1c102 	bicsne	ip, r1, #-2147483648	@ 0x80000000
    1afc:	1affffde 	bne	1a7c <__aeabi_fdiv+0xc8>
    1b00:	e3d02102 	bics	r2, r0, #-2147483648	@ 0x80000000
    1b04:	1affffa2 	bne	1994 <__aeabi_fmul+0x178>
    1b08:	e3d13102 	bics	r3, r1, #-2147483648	@ 0x80000000
    1b0c:	1affff8e 	bne	194c <__aeabi_fmul+0x130>
    1b10:	eaffffa4 	b	19a8 <__aeabi_fmul+0x18c>

00001b14 <__aeabi_f2iz>:
    1b14:	e1a02080 	lsl	r2, r0, #1
    1b18:	e352047f 	cmp	r2, #2130706432	@ 0x7f000000
    1b1c:	3a000008 	bcc	1b44 <__aeabi_f2iz+0x30>
    1b20:	e3a0309e 	mov	r3, #158	@ 0x9e
    1b24:	e0532c22 	subs	r2, r3, r2, lsr #24
    1b28:	9a000007 	bls	1b4c <__aeabi_f2iz+0x38>
    1b2c:	e1a03400 	lsl	r3, r0, #8
    1b30:	e3833102 	orr	r3, r3, #-2147483648	@ 0x80000000
    1b34:	e3100102 	tst	r0, #-2147483648	@ 0x80000000
    1b38:	e1a00233 	lsr	r0, r3, r2
    1b3c:	12600000 	rsbne	r0, r0, #0
    1b40:	e12fff1e 	bx	lr
    1b44:	e3a00000 	mov	r0, #0
    1b48:	e12fff1e 	bx	lr
    1b4c:	e3720061 	cmn	r2, #97	@ 0x61
    1b50:	1a000001 	bne	1b5c <__aeabi_f2iz+0x48>
    1b54:	e1b02480 	lsls	r2, r0, #9
    1b58:	1a000002 	bne	1b68 <__aeabi_f2iz+0x54>
    1b5c:	e2100102 	ands	r0, r0, #-2147483648	@ 0x80000000
    1b60:	03e00102 	mvneq	r0, #-2147483648	@ 0x80000000
    1b64:	e12fff1e 	bx	lr
    1b68:	e3a00000 	mov	r0, #0
    1b6c:	e12fff1e 	bx	lr
