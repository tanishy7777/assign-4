
_test:     file format elf32-littlearm


Disassembly of section .text:

00000000 <main>:
       0:	e92d4810 	push	{r4, fp, lr}
       4:	e28db008 	add	fp, sp, #8
       8:	e24dde53 	sub	sp, sp, #1328	@ 0x530
       c:	e24dd004 	sub	sp, sp, #4
      10:	e50b0528 	str	r0, [fp, #-1320]	@ 0xfffffad8
      14:	e50b152c 	str	r1, [fp, #-1324]	@ 0xfffffad4
      18:	eb0001ce 	bl	758 <fork>
      1c:	e50b0014 	str	r0, [fp, #-20]	@ 0xffffffec
      20:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
      24:	e3530000 	cmp	r3, #0
      28:	1a000005 	bne	44 <main+0x44>
      2c:	e59f1228 	ldr	r1, [pc, #552]	@ 25c <main+0x25c>
      30:	e3a00001 	mov	r0, #1
      34:	eb0002fb 	bl	c28 <printf>
      38:	eb0001d8 	bl	7a0 <wait>
      3c:	e1a00000 	nop			@ (mov r0, r0)
      40:	eafffffd 	b	3c <main+0x3c>
      44:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
      48:	e3530000 	cmp	r3, #0
      4c:	aa000003 	bge	60 <main+0x60>
      50:	e59f1208 	ldr	r1, [pc, #520]	@ 260 <main+0x260>
      54:	e3a00001 	mov	r0, #1
      58:	eb0002f2 	bl	c28 <printf>
      5c:	ea000005 	b	78 <main+0x78>
      60:	e59f11fc 	ldr	r1, [pc, #508]	@ 264 <main+0x264>
      64:	e3a00001 	mov	r0, #1
      68:	eb0002ee 	bl	c28 <printf>
      6c:	e51b1014 	ldr	r1, [fp, #-20]	@ 0xffffffec
      70:	e3a00010 	mov	r0, #16
      74:	eb000286 	bl	a94 <setticket>
      78:	eb0001b6 	bl	758 <fork>
      7c:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
      80:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
      84:	e3530000 	cmp	r3, #0
      88:	1a000005 	bne	a4 <main+0xa4>
      8c:	e59f11d4 	ldr	r1, [pc, #468]	@ 268 <main+0x268>
      90:	e3a00001 	mov	r0, #1
      94:	eb0002e3 	bl	c28 <printf>
      98:	eb0001c0 	bl	7a0 <wait>
      9c:	e1a00000 	nop			@ (mov r0, r0)
      a0:	eafffffd 	b	9c <main+0x9c>
      a4:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
      a8:	e3530000 	cmp	r3, #0
      ac:	aa000003 	bge	c0 <main+0xc0>
      b0:	e59f11a8 	ldr	r1, [pc, #424]	@ 260 <main+0x260>
      b4:	e3a00001 	mov	r0, #1
      b8:	eb0002da 	bl	c28 <printf>
      bc:	ea000005 	b	d8 <main+0xd8>
      c0:	e59f11a4 	ldr	r1, [pc, #420]	@ 26c <main+0x26c>
      c4:	e3a00001 	mov	r0, #1
      c8:	eb0002d6 	bl	c28 <printf>
      cc:	e51b1018 	ldr	r1, [fp, #-24]	@ 0xffffffe8
      d0:	e3a00004 	mov	r0, #4
      d4:	eb00026e 	bl	a94 <setticket>
      d8:	e3a00014 	mov	r0, #20
      dc:	eb000248 	bl	a04 <sleep>
      e0:	e3a03000 	mov	r3, #0
      e4:	e50b301c 	str	r3, [fp, #-28]	@ 0xffffffe4
      e8:	e3a03000 	mov	r3, #0
      ec:	e50b3020 	str	r3, [fp, #-32]	@ 0xffffffe0
      f0:	e59f1178 	ldr	r1, [pc, #376]	@ 270 <main+0x270>
      f4:	e3a00001 	mov	r0, #1
      f8:	eb0002ca 	bl	c28 <printf>
      fc:	e3a03000 	mov	r3, #0
     100:	e50b3010 	str	r3, [fp, #-16]
     104:	ea000030 	b	1cc <main+0x1cc>
     108:	e51b3010 	ldr	r3, [fp, #-16]
     10c:	e1a03103 	lsl	r3, r3, #2
     110:	e243300c 	sub	r3, r3, #12
     114:	e083300b 	add	r3, r3, fp
     118:	e5133518 	ldr	r3, [r3, #-1304]	@ 0xfffffae8
     11c:	e3530000 	cmp	r3, #0
     120:	0a000025 	beq	1bc <main+0x1bc>
     124:	e51b3010 	ldr	r3, [fp, #-16]
     128:	e1a03103 	lsl	r3, r3, #2
     12c:	e243300c 	sub	r3, r3, #12
     130:	e083300b 	add	r3, r3, fp
     134:	e5130518 	ldr	r0, [r3, #-1304]	@ 0xfffffae8
     138:	e51b3010 	ldr	r3, [fp, #-16]
     13c:	e2833040 	add	r3, r3, #64	@ 0x40
     140:	e1a03103 	lsl	r3, r3, #2
     144:	e243300c 	sub	r3, r3, #12
     148:	e083300b 	add	r3, r3, fp
     14c:	e513c518 	ldr	ip, [r3, #-1304]	@ 0xfffffae8
     150:	e51b3010 	ldr	r3, [fp, #-16]
     154:	e2833080 	add	r3, r3, #128	@ 0x80
     158:	e1a03103 	lsl	r3, r3, #2
     15c:	e243300c 	sub	r3, r3, #12
     160:	e083300b 	add	r3, r3, fp
     164:	e5132518 	ldr	r2, [r3, #-1304]	@ 0xfffffae8
     168:	e51b3010 	ldr	r3, [fp, #-16]
     16c:	e28330c0 	add	r3, r3, #192	@ 0xc0
     170:	e1a03103 	lsl	r3, r3, #2
     174:	e243300c 	sub	r3, r3, #12
     178:	e083300b 	add	r3, r3, fp
     17c:	e5131518 	ldr	r1, [r3, #-1304]	@ 0xfffffae8
     180:	e51b3010 	ldr	r3, [fp, #-16]
     184:	e2833c01 	add	r3, r3, #256	@ 0x100
     188:	e1a03103 	lsl	r3, r3, #2
     18c:	e243300c 	sub	r3, r3, #12
     190:	e083300b 	add	r3, r3, fp
     194:	e5133518 	ldr	r3, [r3, #-1304]	@ 0xfffffae8
     198:	e58d3008 	str	r3, [sp, #8]
     19c:	e58d1004 	str	r1, [sp, #4]
     1a0:	e58d2000 	str	r2, [sp]
     1a4:	e1a0300c 	mov	r3, ip
     1a8:	e1a02000 	mov	r2, r0
     1ac:	e59f10c0 	ldr	r1, [pc, #192]	@ 274 <main+0x274>
     1b0:	e3a00001 	mov	r0, #1
     1b4:	eb00029b 	bl	c28 <printf>
     1b8:	ea000000 	b	1c0 <main+0x1c0>
     1bc:	e1a00000 	nop			@ (mov r0, r0)
     1c0:	e51b3010 	ldr	r3, [fp, #-16]
     1c4:	e2833001 	add	r3, r3, #1
     1c8:	e50b3010 	str	r3, [fp, #-16]
     1cc:	e51b3010 	ldr	r3, [fp, #-16]
     1d0:	e353003f 	cmp	r3, #63	@ 0x3f
     1d4:	daffffcb 	ble	108 <main+0x108>
     1d8:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     1dc:	e3530000 	cmp	r3, #0
     1e0:	da000012 	ble	230 <main+0x230>
     1e4:	e51b0020 	ldr	r0, [fp, #-32]	@ 0xffffffe0
     1e8:	eb0005ba 	bl	18d8 <__aeabi_i2f>
     1ec:	e1a04000 	mov	r4, r0
     1f0:	e51b001c 	ldr	r0, [fp, #-28]	@ 0xffffffe4
     1f4:	eb0005b7 	bl	18d8 <__aeabi_i2f>
     1f8:	e1a03000 	mov	r3, r0
     1fc:	e1a01003 	mov	r1, r3
     200:	e1a00004 	mov	r0, r4
     204:	eb000650 	bl	1b4c <__aeabi_fdiv>
     208:	e1a03000 	mov	r3, r0
     20c:	e50b3024 	str	r3, [fp, #-36]	@ 0xffffffdc
     210:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     214:	eb00050c 	bl	164c <__aeabi_f2d>
     218:	e1a02000 	mov	r2, r0
     21c:	e1a03001 	mov	r3, r1
     220:	e59f1050 	ldr	r1, [pc, #80]	@ 278 <main+0x278>
     224:	e3a00001 	mov	r0, #1
     228:	eb00027e 	bl	c28 <printf>
     22c:	ea000002 	b	23c <main+0x23c>
     230:	e59f1044 	ldr	r1, [pc, #68]	@ 27c <main+0x27c>
     234:	e3a00001 	mov	r0, #1
     238:	eb00027a 	bl	c28 <printf>
     23c:	eb000202 	bl	a4c <disproc>
     240:	e51b0014 	ldr	r0, [fp, #-20]	@ 0xffffffec
     244:	eb000182 	bl	854 <kill>
     248:	e51b0018 	ldr	r0, [fp, #-24]	@ 0xffffffe8
     24c:	eb000180 	bl	854 <kill>
     250:	eb000152 	bl	7a0 <wait>
     254:	eb000151 	bl	7a0 <wait>
     258:	eb000147 	bl	77c <exit>
     25c:	00001cac 	.word	0x00001cac
     260:	00001cb8 	.word	0x00001cb8
     264:	00001cc8 	.word	0x00001cc8
     268:	00001cd4 	.word	0x00001cd4
     26c:	00001ce0 	.word	0x00001ce0
     270:	00001cec 	.word	0x00001cec
     274:	00001d18 	.word	0x00001d18
     278:	00001d2c 	.word	0x00001d2c
     27c:	00001d58 	.word	0x00001d58

00000280 <strcpy>:
     280:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     284:	e28db000 	add	fp, sp, #0
     288:	e24dd014 	sub	sp, sp, #20
     28c:	e50b0010 	str	r0, [fp, #-16]
     290:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
     294:	e51b3010 	ldr	r3, [fp, #-16]
     298:	e50b3008 	str	r3, [fp, #-8]
     29c:	e1a00000 	nop			@ (mov r0, r0)
     2a0:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
     2a4:	e2823001 	add	r3, r2, #1
     2a8:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     2ac:	e51b3010 	ldr	r3, [fp, #-16]
     2b0:	e2831001 	add	r1, r3, #1
     2b4:	e50b1010 	str	r1, [fp, #-16]
     2b8:	e5d22000 	ldrb	r2, [r2]
     2bc:	e5c32000 	strb	r2, [r3]
     2c0:	e5d33000 	ldrb	r3, [r3]
     2c4:	e3530000 	cmp	r3, #0
     2c8:	1afffff4 	bne	2a0 <strcpy+0x20>
     2cc:	e51b3008 	ldr	r3, [fp, #-8]
     2d0:	e1a00003 	mov	r0, r3
     2d4:	e28bd000 	add	sp, fp, #0
     2d8:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     2dc:	e12fff1e 	bx	lr

000002e0 <strcmp>:
     2e0:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     2e4:	e28db000 	add	fp, sp, #0
     2e8:	e24dd00c 	sub	sp, sp, #12
     2ec:	e50b0008 	str	r0, [fp, #-8]
     2f0:	e50b100c 	str	r1, [fp, #-12]
     2f4:	ea000005 	b	310 <strcmp+0x30>
     2f8:	e51b3008 	ldr	r3, [fp, #-8]
     2fc:	e2833001 	add	r3, r3, #1
     300:	e50b3008 	str	r3, [fp, #-8]
     304:	e51b300c 	ldr	r3, [fp, #-12]
     308:	e2833001 	add	r3, r3, #1
     30c:	e50b300c 	str	r3, [fp, #-12]
     310:	e51b3008 	ldr	r3, [fp, #-8]
     314:	e5d33000 	ldrb	r3, [r3]
     318:	e3530000 	cmp	r3, #0
     31c:	0a000005 	beq	338 <strcmp+0x58>
     320:	e51b3008 	ldr	r3, [fp, #-8]
     324:	e5d32000 	ldrb	r2, [r3]
     328:	e51b300c 	ldr	r3, [fp, #-12]
     32c:	e5d33000 	ldrb	r3, [r3]
     330:	e1520003 	cmp	r2, r3
     334:	0affffef 	beq	2f8 <strcmp+0x18>
     338:	e51b3008 	ldr	r3, [fp, #-8]
     33c:	e5d33000 	ldrb	r3, [r3]
     340:	e1a02003 	mov	r2, r3
     344:	e51b300c 	ldr	r3, [fp, #-12]
     348:	e5d33000 	ldrb	r3, [r3]
     34c:	e0423003 	sub	r3, r2, r3
     350:	e1a00003 	mov	r0, r3
     354:	e28bd000 	add	sp, fp, #0
     358:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     35c:	e12fff1e 	bx	lr

00000360 <strlen>:
     360:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     364:	e28db000 	add	fp, sp, #0
     368:	e24dd014 	sub	sp, sp, #20
     36c:	e50b0010 	str	r0, [fp, #-16]
     370:	e3a03000 	mov	r3, #0
     374:	e50b3008 	str	r3, [fp, #-8]
     378:	ea000002 	b	388 <strlen+0x28>
     37c:	e51b3008 	ldr	r3, [fp, #-8]
     380:	e2833001 	add	r3, r3, #1
     384:	e50b3008 	str	r3, [fp, #-8]
     388:	e51b3008 	ldr	r3, [fp, #-8]
     38c:	e51b2010 	ldr	r2, [fp, #-16]
     390:	e0823003 	add	r3, r2, r3
     394:	e5d33000 	ldrb	r3, [r3]
     398:	e3530000 	cmp	r3, #0
     39c:	1afffff6 	bne	37c <strlen+0x1c>
     3a0:	e51b3008 	ldr	r3, [fp, #-8]
     3a4:	e1a00003 	mov	r0, r3
     3a8:	e28bd000 	add	sp, fp, #0
     3ac:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     3b0:	e12fff1e 	bx	lr

000003b4 <memset>:
     3b4:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     3b8:	e28db000 	add	fp, sp, #0
     3bc:	e24dd024 	sub	sp, sp, #36	@ 0x24
     3c0:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
     3c4:	e50b101c 	str	r1, [fp, #-28]	@ 0xffffffe4
     3c8:	e50b2020 	str	r2, [fp, #-32]	@ 0xffffffe0
     3cc:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     3d0:	e50b3008 	str	r3, [fp, #-8]
     3d4:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     3d8:	e54b300d 	strb	r3, [fp, #-13]
     3dc:	e55b200d 	ldrb	r2, [fp, #-13]
     3e0:	e1a03002 	mov	r3, r2
     3e4:	e1a03403 	lsl	r3, r3, #8
     3e8:	e0833002 	add	r3, r3, r2
     3ec:	e1a03803 	lsl	r3, r3, #16
     3f0:	e1a02003 	mov	r2, r3
     3f4:	e55b300d 	ldrb	r3, [fp, #-13]
     3f8:	e1a03403 	lsl	r3, r3, #8
     3fc:	e1822003 	orr	r2, r2, r3
     400:	e55b300d 	ldrb	r3, [fp, #-13]
     404:	e1823003 	orr	r3, r2, r3
     408:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     40c:	ea000008 	b	434 <memset+0x80>
     410:	e51b3008 	ldr	r3, [fp, #-8]
     414:	e55b200d 	ldrb	r2, [fp, #-13]
     418:	e5c32000 	strb	r2, [r3]
     41c:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     420:	e2433001 	sub	r3, r3, #1
     424:	e50b3020 	str	r3, [fp, #-32]	@ 0xffffffe0
     428:	e51b3008 	ldr	r3, [fp, #-8]
     42c:	e2833001 	add	r3, r3, #1
     430:	e50b3008 	str	r3, [fp, #-8]
     434:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     438:	e3530000 	cmp	r3, #0
     43c:	0a000003 	beq	450 <memset+0x9c>
     440:	e51b3008 	ldr	r3, [fp, #-8]
     444:	e2033003 	and	r3, r3, #3
     448:	e3530000 	cmp	r3, #0
     44c:	1affffef 	bne	410 <memset+0x5c>
     450:	e51b3008 	ldr	r3, [fp, #-8]
     454:	e50b300c 	str	r3, [fp, #-12]
     458:	ea000008 	b	480 <memset+0xcc>
     45c:	e51b300c 	ldr	r3, [fp, #-12]
     460:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
     464:	e5832000 	str	r2, [r3]
     468:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     46c:	e2433004 	sub	r3, r3, #4
     470:	e50b3020 	str	r3, [fp, #-32]	@ 0xffffffe0
     474:	e51b300c 	ldr	r3, [fp, #-12]
     478:	e2833004 	add	r3, r3, #4
     47c:	e50b300c 	str	r3, [fp, #-12]
     480:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     484:	e3530003 	cmp	r3, #3
     488:	8afffff3 	bhi	45c <memset+0xa8>
     48c:	e51b300c 	ldr	r3, [fp, #-12]
     490:	e50b3008 	str	r3, [fp, #-8]
     494:	ea000008 	b	4bc <memset+0x108>
     498:	e51b3008 	ldr	r3, [fp, #-8]
     49c:	e55b200d 	ldrb	r2, [fp, #-13]
     4a0:	e5c32000 	strb	r2, [r3]
     4a4:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     4a8:	e2433001 	sub	r3, r3, #1
     4ac:	e50b3020 	str	r3, [fp, #-32]	@ 0xffffffe0
     4b0:	e51b3008 	ldr	r3, [fp, #-8]
     4b4:	e2833001 	add	r3, r3, #1
     4b8:	e50b3008 	str	r3, [fp, #-8]
     4bc:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     4c0:	e3530000 	cmp	r3, #0
     4c4:	1afffff3 	bne	498 <memset+0xe4>
     4c8:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     4cc:	e1a00003 	mov	r0, r3
     4d0:	e28bd000 	add	sp, fp, #0
     4d4:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     4d8:	e12fff1e 	bx	lr

000004dc <strchr>:
     4dc:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     4e0:	e28db000 	add	fp, sp, #0
     4e4:	e24dd00c 	sub	sp, sp, #12
     4e8:	e50b0008 	str	r0, [fp, #-8]
     4ec:	e1a03001 	mov	r3, r1
     4f0:	e54b3009 	strb	r3, [fp, #-9]
     4f4:	ea000009 	b	520 <strchr+0x44>
     4f8:	e51b3008 	ldr	r3, [fp, #-8]
     4fc:	e5d33000 	ldrb	r3, [r3]
     500:	e55b2009 	ldrb	r2, [fp, #-9]
     504:	e1520003 	cmp	r2, r3
     508:	1a000001 	bne	514 <strchr+0x38>
     50c:	e51b3008 	ldr	r3, [fp, #-8]
     510:	ea000007 	b	534 <strchr+0x58>
     514:	e51b3008 	ldr	r3, [fp, #-8]
     518:	e2833001 	add	r3, r3, #1
     51c:	e50b3008 	str	r3, [fp, #-8]
     520:	e51b3008 	ldr	r3, [fp, #-8]
     524:	e5d33000 	ldrb	r3, [r3]
     528:	e3530000 	cmp	r3, #0
     52c:	1afffff1 	bne	4f8 <strchr+0x1c>
     530:	e3a03000 	mov	r3, #0
     534:	e1a00003 	mov	r0, r3
     538:	e28bd000 	add	sp, fp, #0
     53c:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     540:	e12fff1e 	bx	lr

00000544 <gets>:
     544:	e92d4800 	push	{fp, lr}
     548:	e28db004 	add	fp, sp, #4
     54c:	e24dd018 	sub	sp, sp, #24
     550:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
     554:	e50b101c 	str	r1, [fp, #-28]	@ 0xffffffe4
     558:	e3a03000 	mov	r3, #0
     55c:	e50b3008 	str	r3, [fp, #-8]
     560:	ea000016 	b	5c0 <gets+0x7c>
     564:	e24b300d 	sub	r3, fp, #13
     568:	e3a02001 	mov	r2, #1
     56c:	e1a01003 	mov	r1, r3
     570:	e3a00000 	mov	r0, #0
     574:	eb00009b 	bl	7e8 <read>
     578:	e50b000c 	str	r0, [fp, #-12]
     57c:	e51b300c 	ldr	r3, [fp, #-12]
     580:	e3530000 	cmp	r3, #0
     584:	da000013 	ble	5d8 <gets+0x94>
     588:	e51b3008 	ldr	r3, [fp, #-8]
     58c:	e2832001 	add	r2, r3, #1
     590:	e50b2008 	str	r2, [fp, #-8]
     594:	e1a02003 	mov	r2, r3
     598:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     59c:	e0833002 	add	r3, r3, r2
     5a0:	e55b200d 	ldrb	r2, [fp, #-13]
     5a4:	e5c32000 	strb	r2, [r3]
     5a8:	e55b300d 	ldrb	r3, [fp, #-13]
     5ac:	e353000a 	cmp	r3, #10
     5b0:	0a000009 	beq	5dc <gets+0x98>
     5b4:	e55b300d 	ldrb	r3, [fp, #-13]
     5b8:	e353000d 	cmp	r3, #13
     5bc:	0a000006 	beq	5dc <gets+0x98>
     5c0:	e51b3008 	ldr	r3, [fp, #-8]
     5c4:	e2833001 	add	r3, r3, #1
     5c8:	e51b201c 	ldr	r2, [fp, #-28]	@ 0xffffffe4
     5cc:	e1520003 	cmp	r2, r3
     5d0:	caffffe3 	bgt	564 <gets+0x20>
     5d4:	ea000000 	b	5dc <gets+0x98>
     5d8:	e1a00000 	nop			@ (mov r0, r0)
     5dc:	e51b3008 	ldr	r3, [fp, #-8]
     5e0:	e51b2018 	ldr	r2, [fp, #-24]	@ 0xffffffe8
     5e4:	e0823003 	add	r3, r2, r3
     5e8:	e3a02000 	mov	r2, #0
     5ec:	e5c32000 	strb	r2, [r3]
     5f0:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     5f4:	e1a00003 	mov	r0, r3
     5f8:	e24bd004 	sub	sp, fp, #4
     5fc:	e8bd8800 	pop	{fp, pc}

00000600 <stat>:
     600:	e92d4800 	push	{fp, lr}
     604:	e28db004 	add	fp, sp, #4
     608:	e24dd010 	sub	sp, sp, #16
     60c:	e50b0010 	str	r0, [fp, #-16]
     610:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
     614:	e3a01000 	mov	r1, #0
     618:	e51b0010 	ldr	r0, [fp, #-16]
     61c:	eb00009e 	bl	89c <open>
     620:	e50b0008 	str	r0, [fp, #-8]
     624:	e51b3008 	ldr	r3, [fp, #-8]
     628:	e3530000 	cmp	r3, #0
     62c:	aa000001 	bge	638 <stat+0x38>
     630:	e3e03000 	mvn	r3, #0
     634:	ea000006 	b	654 <stat+0x54>
     638:	e51b1014 	ldr	r1, [fp, #-20]	@ 0xffffffec
     63c:	e51b0008 	ldr	r0, [fp, #-8]
     640:	eb0000b0 	bl	908 <fstat>
     644:	e50b000c 	str	r0, [fp, #-12]
     648:	e51b0008 	ldr	r0, [fp, #-8]
     64c:	eb000077 	bl	830 <close>
     650:	e51b300c 	ldr	r3, [fp, #-12]
     654:	e1a00003 	mov	r0, r3
     658:	e24bd004 	sub	sp, fp, #4
     65c:	e8bd8800 	pop	{fp, pc}

00000660 <atoi>:
     660:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     664:	e28db000 	add	fp, sp, #0
     668:	e24dd014 	sub	sp, sp, #20
     66c:	e50b0010 	str	r0, [fp, #-16]
     670:	e3a03000 	mov	r3, #0
     674:	e50b3008 	str	r3, [fp, #-8]
     678:	ea00000c 	b	6b0 <atoi+0x50>
     67c:	e51b2008 	ldr	r2, [fp, #-8]
     680:	e1a03002 	mov	r3, r2
     684:	e1a03103 	lsl	r3, r3, #2
     688:	e0833002 	add	r3, r3, r2
     68c:	e1a03083 	lsl	r3, r3, #1
     690:	e1a01003 	mov	r1, r3
     694:	e51b3010 	ldr	r3, [fp, #-16]
     698:	e2832001 	add	r2, r3, #1
     69c:	e50b2010 	str	r2, [fp, #-16]
     6a0:	e5d33000 	ldrb	r3, [r3]
     6a4:	e0813003 	add	r3, r1, r3
     6a8:	e2433030 	sub	r3, r3, #48	@ 0x30
     6ac:	e50b3008 	str	r3, [fp, #-8]
     6b0:	e51b3010 	ldr	r3, [fp, #-16]
     6b4:	e5d33000 	ldrb	r3, [r3]
     6b8:	e353002f 	cmp	r3, #47	@ 0x2f
     6bc:	9a000003 	bls	6d0 <atoi+0x70>
     6c0:	e51b3010 	ldr	r3, [fp, #-16]
     6c4:	e5d33000 	ldrb	r3, [r3]
     6c8:	e3530039 	cmp	r3, #57	@ 0x39
     6cc:	9affffea 	bls	67c <atoi+0x1c>
     6d0:	e51b3008 	ldr	r3, [fp, #-8]
     6d4:	e1a00003 	mov	r0, r3
     6d8:	e28bd000 	add	sp, fp, #0
     6dc:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     6e0:	e12fff1e 	bx	lr

000006e4 <memmove>:
     6e4:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     6e8:	e28db000 	add	fp, sp, #0
     6ec:	e24dd01c 	sub	sp, sp, #28
     6f0:	e50b0010 	str	r0, [fp, #-16]
     6f4:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
     6f8:	e50b2018 	str	r2, [fp, #-24]	@ 0xffffffe8
     6fc:	e51b3010 	ldr	r3, [fp, #-16]
     700:	e50b3008 	str	r3, [fp, #-8]
     704:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
     708:	e50b300c 	str	r3, [fp, #-12]
     70c:	ea000007 	b	730 <memmove+0x4c>
     710:	e51b200c 	ldr	r2, [fp, #-12]
     714:	e2823001 	add	r3, r2, #1
     718:	e50b300c 	str	r3, [fp, #-12]
     71c:	e51b3008 	ldr	r3, [fp, #-8]
     720:	e2831001 	add	r1, r3, #1
     724:	e50b1008 	str	r1, [fp, #-8]
     728:	e5d22000 	ldrb	r2, [r2]
     72c:	e5c32000 	strb	r2, [r3]
     730:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     734:	e2432001 	sub	r2, r3, #1
     738:	e50b2018 	str	r2, [fp, #-24]	@ 0xffffffe8
     73c:	e3530000 	cmp	r3, #0
     740:	cafffff2 	bgt	710 <memmove+0x2c>
     744:	e51b3010 	ldr	r3, [fp, #-16]
     748:	e1a00003 	mov	r0, r3
     74c:	e28bd000 	add	sp, fp, #0
     750:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     754:	e12fff1e 	bx	lr

00000758 <fork>:
     758:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     75c:	e1a04003 	mov	r4, r3
     760:	e1a03002 	mov	r3, r2
     764:	e1a02001 	mov	r2, r1
     768:	e1a01000 	mov	r1, r0
     76c:	e3a00001 	mov	r0, #1
     770:	ef000000 	svc	0x00000000
     774:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     778:	e12fff1e 	bx	lr

0000077c <exit>:
     77c:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     780:	e1a04003 	mov	r4, r3
     784:	e1a03002 	mov	r3, r2
     788:	e1a02001 	mov	r2, r1
     78c:	e1a01000 	mov	r1, r0
     790:	e3a00002 	mov	r0, #2
     794:	ef000000 	svc	0x00000000
     798:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     79c:	e12fff1e 	bx	lr

000007a0 <wait>:
     7a0:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     7a4:	e1a04003 	mov	r4, r3
     7a8:	e1a03002 	mov	r3, r2
     7ac:	e1a02001 	mov	r2, r1
     7b0:	e1a01000 	mov	r1, r0
     7b4:	e3a00003 	mov	r0, #3
     7b8:	ef000000 	svc	0x00000000
     7bc:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     7c0:	e12fff1e 	bx	lr

000007c4 <pipe>:
     7c4:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     7c8:	e1a04003 	mov	r4, r3
     7cc:	e1a03002 	mov	r3, r2
     7d0:	e1a02001 	mov	r2, r1
     7d4:	e1a01000 	mov	r1, r0
     7d8:	e3a00004 	mov	r0, #4
     7dc:	ef000000 	svc	0x00000000
     7e0:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     7e4:	e12fff1e 	bx	lr

000007e8 <read>:
     7e8:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     7ec:	e1a04003 	mov	r4, r3
     7f0:	e1a03002 	mov	r3, r2
     7f4:	e1a02001 	mov	r2, r1
     7f8:	e1a01000 	mov	r1, r0
     7fc:	e3a00005 	mov	r0, #5
     800:	ef000000 	svc	0x00000000
     804:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     808:	e12fff1e 	bx	lr

0000080c <write>:
     80c:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     810:	e1a04003 	mov	r4, r3
     814:	e1a03002 	mov	r3, r2
     818:	e1a02001 	mov	r2, r1
     81c:	e1a01000 	mov	r1, r0
     820:	e3a00010 	mov	r0, #16
     824:	ef000000 	svc	0x00000000
     828:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     82c:	e12fff1e 	bx	lr

00000830 <close>:
     830:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     834:	e1a04003 	mov	r4, r3
     838:	e1a03002 	mov	r3, r2
     83c:	e1a02001 	mov	r2, r1
     840:	e1a01000 	mov	r1, r0
     844:	e3a00015 	mov	r0, #21
     848:	ef000000 	svc	0x00000000
     84c:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     850:	e12fff1e 	bx	lr

00000854 <kill>:
     854:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     858:	e1a04003 	mov	r4, r3
     85c:	e1a03002 	mov	r3, r2
     860:	e1a02001 	mov	r2, r1
     864:	e1a01000 	mov	r1, r0
     868:	e3a00006 	mov	r0, #6
     86c:	ef000000 	svc	0x00000000
     870:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     874:	e12fff1e 	bx	lr

00000878 <exec>:
     878:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     87c:	e1a04003 	mov	r4, r3
     880:	e1a03002 	mov	r3, r2
     884:	e1a02001 	mov	r2, r1
     888:	e1a01000 	mov	r1, r0
     88c:	e3a00007 	mov	r0, #7
     890:	ef000000 	svc	0x00000000
     894:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     898:	e12fff1e 	bx	lr

0000089c <open>:
     89c:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     8a0:	e1a04003 	mov	r4, r3
     8a4:	e1a03002 	mov	r3, r2
     8a8:	e1a02001 	mov	r2, r1
     8ac:	e1a01000 	mov	r1, r0
     8b0:	e3a0000f 	mov	r0, #15
     8b4:	ef000000 	svc	0x00000000
     8b8:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     8bc:	e12fff1e 	bx	lr

000008c0 <mknod>:
     8c0:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     8c4:	e1a04003 	mov	r4, r3
     8c8:	e1a03002 	mov	r3, r2
     8cc:	e1a02001 	mov	r2, r1
     8d0:	e1a01000 	mov	r1, r0
     8d4:	e3a00011 	mov	r0, #17
     8d8:	ef000000 	svc	0x00000000
     8dc:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     8e0:	e12fff1e 	bx	lr

000008e4 <unlink>:
     8e4:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     8e8:	e1a04003 	mov	r4, r3
     8ec:	e1a03002 	mov	r3, r2
     8f0:	e1a02001 	mov	r2, r1
     8f4:	e1a01000 	mov	r1, r0
     8f8:	e3a00012 	mov	r0, #18
     8fc:	ef000000 	svc	0x00000000
     900:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     904:	e12fff1e 	bx	lr

00000908 <fstat>:
     908:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     90c:	e1a04003 	mov	r4, r3
     910:	e1a03002 	mov	r3, r2
     914:	e1a02001 	mov	r2, r1
     918:	e1a01000 	mov	r1, r0
     91c:	e3a00008 	mov	r0, #8
     920:	ef000000 	svc	0x00000000
     924:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     928:	e12fff1e 	bx	lr

0000092c <link>:
     92c:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     930:	e1a04003 	mov	r4, r3
     934:	e1a03002 	mov	r3, r2
     938:	e1a02001 	mov	r2, r1
     93c:	e1a01000 	mov	r1, r0
     940:	e3a00013 	mov	r0, #19
     944:	ef000000 	svc	0x00000000
     948:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     94c:	e12fff1e 	bx	lr

00000950 <mkdir>:
     950:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     954:	e1a04003 	mov	r4, r3
     958:	e1a03002 	mov	r3, r2
     95c:	e1a02001 	mov	r2, r1
     960:	e1a01000 	mov	r1, r0
     964:	e3a00014 	mov	r0, #20
     968:	ef000000 	svc	0x00000000
     96c:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     970:	e12fff1e 	bx	lr

00000974 <chdir>:
     974:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     978:	e1a04003 	mov	r4, r3
     97c:	e1a03002 	mov	r3, r2
     980:	e1a02001 	mov	r2, r1
     984:	e1a01000 	mov	r1, r0
     988:	e3a00009 	mov	r0, #9
     98c:	ef000000 	svc	0x00000000
     990:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     994:	e12fff1e 	bx	lr

00000998 <dup>:
     998:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     99c:	e1a04003 	mov	r4, r3
     9a0:	e1a03002 	mov	r3, r2
     9a4:	e1a02001 	mov	r2, r1
     9a8:	e1a01000 	mov	r1, r0
     9ac:	e3a0000a 	mov	r0, #10
     9b0:	ef000000 	svc	0x00000000
     9b4:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     9b8:	e12fff1e 	bx	lr

000009bc <getpid>:
     9bc:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     9c0:	e1a04003 	mov	r4, r3
     9c4:	e1a03002 	mov	r3, r2
     9c8:	e1a02001 	mov	r2, r1
     9cc:	e1a01000 	mov	r1, r0
     9d0:	e3a0000b 	mov	r0, #11
     9d4:	ef000000 	svc	0x00000000
     9d8:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     9dc:	e12fff1e 	bx	lr

000009e0 <sbrk>:
     9e0:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     9e4:	e1a04003 	mov	r4, r3
     9e8:	e1a03002 	mov	r3, r2
     9ec:	e1a02001 	mov	r2, r1
     9f0:	e1a01000 	mov	r1, r0
     9f4:	e3a0000c 	mov	r0, #12
     9f8:	ef000000 	svc	0x00000000
     9fc:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     a00:	e12fff1e 	bx	lr

00000a04 <sleep>:
     a04:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     a08:	e1a04003 	mov	r4, r3
     a0c:	e1a03002 	mov	r3, r2
     a10:	e1a02001 	mov	r2, r1
     a14:	e1a01000 	mov	r1, r0
     a18:	e3a0000d 	mov	r0, #13
     a1c:	ef000000 	svc	0x00000000
     a20:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     a24:	e12fff1e 	bx	lr

00000a28 <uptime>:
     a28:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     a2c:	e1a04003 	mov	r4, r3
     a30:	e1a03002 	mov	r3, r2
     a34:	e1a02001 	mov	r2, r1
     a38:	e1a01000 	mov	r1, r0
     a3c:	e3a0000e 	mov	r0, #14
     a40:	ef000000 	svc	0x00000000
     a44:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     a48:	e12fff1e 	bx	lr

00000a4c <disproc>:
     a4c:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     a50:	e1a04003 	mov	r4, r3
     a54:	e1a03002 	mov	r3, r2
     a58:	e1a02001 	mov	r2, r1
     a5c:	e1a01000 	mov	r1, r0
     a60:	e3a00016 	mov	r0, #22
     a64:	ef000000 	svc	0x00000000
     a68:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     a6c:	e12fff1e 	bx	lr

00000a70 <srand>:
     a70:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     a74:	e1a04003 	mov	r4, r3
     a78:	e1a03002 	mov	r3, r2
     a7c:	e1a02001 	mov	r2, r1
     a80:	e1a01000 	mov	r1, r0
     a84:	e3a00017 	mov	r0, #23
     a88:	ef000000 	svc	0x00000000
     a8c:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     a90:	e12fff1e 	bx	lr

00000a94 <setticket>:
     a94:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     a98:	e1a04003 	mov	r4, r3
     a9c:	e1a03002 	mov	r3, r2
     aa0:	e1a02001 	mov	r2, r1
     aa4:	e1a01000 	mov	r1, r0
     aa8:	e3a00018 	mov	r0, #24
     aac:	ef000000 	svc	0x00000000
     ab0:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     ab4:	e12fff1e 	bx	lr

00000ab8 <putc>:
     ab8:	e92d4800 	push	{fp, lr}
     abc:	e28db004 	add	fp, sp, #4
     ac0:	e24dd008 	sub	sp, sp, #8
     ac4:	e50b0008 	str	r0, [fp, #-8]
     ac8:	e1a03001 	mov	r3, r1
     acc:	e54b3009 	strb	r3, [fp, #-9]
     ad0:	e24b3009 	sub	r3, fp, #9
     ad4:	e3a02001 	mov	r2, #1
     ad8:	e1a01003 	mov	r1, r3
     adc:	e51b0008 	ldr	r0, [fp, #-8]
     ae0:	ebffff49 	bl	80c <write>
     ae4:	e1a00000 	nop			@ (mov r0, r0)
     ae8:	e24bd004 	sub	sp, fp, #4
     aec:	e8bd8800 	pop	{fp, pc}

00000af0 <printint>:
     af0:	e92d4800 	push	{fp, lr}
     af4:	e28db004 	add	fp, sp, #4
     af8:	e24dd030 	sub	sp, sp, #48	@ 0x30
     afc:	e50b0028 	str	r0, [fp, #-40]	@ 0xffffffd8
     b00:	e50b102c 	str	r1, [fp, #-44]	@ 0xffffffd4
     b04:	e50b2030 	str	r2, [fp, #-48]	@ 0xffffffd0
     b08:	e50b3034 	str	r3, [fp, #-52]	@ 0xffffffcc
     b0c:	e3a03000 	mov	r3, #0
     b10:	e50b300c 	str	r3, [fp, #-12]
     b14:	e51b3034 	ldr	r3, [fp, #-52]	@ 0xffffffcc
     b18:	e3530000 	cmp	r3, #0
     b1c:	0a000008 	beq	b44 <printint+0x54>
     b20:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
     b24:	e3530000 	cmp	r3, #0
     b28:	aa000005 	bge	b44 <printint+0x54>
     b2c:	e3a03001 	mov	r3, #1
     b30:	e50b300c 	str	r3, [fp, #-12]
     b34:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
     b38:	e2633000 	rsb	r3, r3, #0
     b3c:	e50b3010 	str	r3, [fp, #-16]
     b40:	ea000001 	b	b4c <printint+0x5c>
     b44:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
     b48:	e50b3010 	str	r3, [fp, #-16]
     b4c:	e3a03000 	mov	r3, #0
     b50:	e50b3008 	str	r3, [fp, #-8]
     b54:	e51b2030 	ldr	r2, [fp, #-48]	@ 0xffffffd0
     b58:	e51b3010 	ldr	r3, [fp, #-16]
     b5c:	e1a01002 	mov	r1, r2
     b60:	e1a00003 	mov	r0, r3
     b64:	eb0001d5 	bl	12c0 <__aeabi_uidivmod>
     b68:	e1a03001 	mov	r3, r1
     b6c:	e1a01003 	mov	r1, r3
     b70:	e51b3008 	ldr	r3, [fp, #-8]
     b74:	e2832001 	add	r2, r3, #1
     b78:	e50b2008 	str	r2, [fp, #-8]
     b7c:	e59f20a0 	ldr	r2, [pc, #160]	@ c24 <printint+0x134>
     b80:	e7d22001 	ldrb	r2, [r2, r1]
     b84:	e2433004 	sub	r3, r3, #4
     b88:	e083300b 	add	r3, r3, fp
     b8c:	e543201c 	strb	r2, [r3, #-28]	@ 0xffffffe4
     b90:	e51b3030 	ldr	r3, [fp, #-48]	@ 0xffffffd0
     b94:	e1a01003 	mov	r1, r3
     b98:	e51b0010 	ldr	r0, [fp, #-16]
     b9c:	eb00018a 	bl	11cc <__udivsi3>
     ba0:	e1a03000 	mov	r3, r0
     ba4:	e50b3010 	str	r3, [fp, #-16]
     ba8:	e51b3010 	ldr	r3, [fp, #-16]
     bac:	e3530000 	cmp	r3, #0
     bb0:	1affffe7 	bne	b54 <printint+0x64>
     bb4:	e51b300c 	ldr	r3, [fp, #-12]
     bb8:	e3530000 	cmp	r3, #0
     bbc:	0a00000e 	beq	bfc <printint+0x10c>
     bc0:	e51b3008 	ldr	r3, [fp, #-8]
     bc4:	e2832001 	add	r2, r3, #1
     bc8:	e50b2008 	str	r2, [fp, #-8]
     bcc:	e2433004 	sub	r3, r3, #4
     bd0:	e083300b 	add	r3, r3, fp
     bd4:	e3a0202d 	mov	r2, #45	@ 0x2d
     bd8:	e543201c 	strb	r2, [r3, #-28]	@ 0xffffffe4
     bdc:	ea000006 	b	bfc <printint+0x10c>
     be0:	e24b2020 	sub	r2, fp, #32
     be4:	e51b3008 	ldr	r3, [fp, #-8]
     be8:	e0823003 	add	r3, r2, r3
     bec:	e5d33000 	ldrb	r3, [r3]
     bf0:	e1a01003 	mov	r1, r3
     bf4:	e51b0028 	ldr	r0, [fp, #-40]	@ 0xffffffd8
     bf8:	ebffffae 	bl	ab8 <putc>
     bfc:	e51b3008 	ldr	r3, [fp, #-8]
     c00:	e2433001 	sub	r3, r3, #1
     c04:	e50b3008 	str	r3, [fp, #-8]
     c08:	e51b3008 	ldr	r3, [fp, #-8]
     c0c:	e3530000 	cmp	r3, #0
     c10:	aafffff2 	bge	be0 <printint+0xf0>
     c14:	e1a00000 	nop			@ (mov r0, r0)
     c18:	e1a00000 	nop			@ (mov r0, r0)
     c1c:	e24bd004 	sub	sp, fp, #4
     c20:	e8bd8800 	pop	{fp, pc}
     c24:	00001d84 	.word	0x00001d84

00000c28 <printf>:
     c28:	e92d000e 	push	{r1, r2, r3}
     c2c:	e92d4800 	push	{fp, lr}
     c30:	e28db004 	add	fp, sp, #4
     c34:	e24dd024 	sub	sp, sp, #36	@ 0x24
     c38:	e50b0024 	str	r0, [fp, #-36]	@ 0xffffffdc
     c3c:	e3a03000 	mov	r3, #0
     c40:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     c44:	e28b3008 	add	r3, fp, #8
     c48:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     c4c:	e3a03000 	mov	r3, #0
     c50:	e50b3010 	str	r3, [fp, #-16]
     c54:	ea000074 	b	e2c <printf+0x204>
     c58:	e59b2004 	ldr	r2, [fp, #4]
     c5c:	e51b3010 	ldr	r3, [fp, #-16]
     c60:	e0823003 	add	r3, r2, r3
     c64:	e5d33000 	ldrb	r3, [r3]
     c68:	e50b301c 	str	r3, [fp, #-28]	@ 0xffffffe4
     c6c:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
     c70:	e3530000 	cmp	r3, #0
     c74:	1a00000b 	bne	ca8 <printf+0x80>
     c78:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     c7c:	e3530025 	cmp	r3, #37	@ 0x25
     c80:	1a000002 	bne	c90 <printf+0x68>
     c84:	e3a03025 	mov	r3, #37	@ 0x25
     c88:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     c8c:	ea000063 	b	e20 <printf+0x1f8>
     c90:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     c94:	e6ef3073 	uxtb	r3, r3
     c98:	e1a01003 	mov	r1, r3
     c9c:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     ca0:	ebffff84 	bl	ab8 <putc>
     ca4:	ea00005d 	b	e20 <printf+0x1f8>
     ca8:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
     cac:	e3530025 	cmp	r3, #37	@ 0x25
     cb0:	1a00005a 	bne	e20 <printf+0x1f8>
     cb4:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     cb8:	e3530064 	cmp	r3, #100	@ 0x64
     cbc:	1a00000a 	bne	cec <printf+0xc4>
     cc0:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     cc4:	e5933000 	ldr	r3, [r3]
     cc8:	e1a01003 	mov	r1, r3
     ccc:	e3a03001 	mov	r3, #1
     cd0:	e3a0200a 	mov	r2, #10
     cd4:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     cd8:	ebffff84 	bl	af0 <printint>
     cdc:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     ce0:	e2833004 	add	r3, r3, #4
     ce4:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     ce8:	ea00004a 	b	e18 <printf+0x1f0>
     cec:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     cf0:	e3530078 	cmp	r3, #120	@ 0x78
     cf4:	0a000002 	beq	d04 <printf+0xdc>
     cf8:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     cfc:	e3530070 	cmp	r3, #112	@ 0x70
     d00:	1a00000a 	bne	d30 <printf+0x108>
     d04:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     d08:	e5933000 	ldr	r3, [r3]
     d0c:	e1a01003 	mov	r1, r3
     d10:	e3a03000 	mov	r3, #0
     d14:	e3a02010 	mov	r2, #16
     d18:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     d1c:	ebffff73 	bl	af0 <printint>
     d20:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     d24:	e2833004 	add	r3, r3, #4
     d28:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     d2c:	ea000039 	b	e18 <printf+0x1f0>
     d30:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     d34:	e3530073 	cmp	r3, #115	@ 0x73
     d38:	1a000018 	bne	da0 <printf+0x178>
     d3c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     d40:	e5933000 	ldr	r3, [r3]
     d44:	e50b300c 	str	r3, [fp, #-12]
     d48:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     d4c:	e2833004 	add	r3, r3, #4
     d50:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     d54:	e51b300c 	ldr	r3, [fp, #-12]
     d58:	e3530000 	cmp	r3, #0
     d5c:	1a00000a 	bne	d8c <printf+0x164>
     d60:	e59f30f4 	ldr	r3, [pc, #244]	@ e5c <printf+0x234>
     d64:	e50b300c 	str	r3, [fp, #-12]
     d68:	ea000007 	b	d8c <printf+0x164>
     d6c:	e51b300c 	ldr	r3, [fp, #-12]
     d70:	e5d33000 	ldrb	r3, [r3]
     d74:	e1a01003 	mov	r1, r3
     d78:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     d7c:	ebffff4d 	bl	ab8 <putc>
     d80:	e51b300c 	ldr	r3, [fp, #-12]
     d84:	e2833001 	add	r3, r3, #1
     d88:	e50b300c 	str	r3, [fp, #-12]
     d8c:	e51b300c 	ldr	r3, [fp, #-12]
     d90:	e5d33000 	ldrb	r3, [r3]
     d94:	e3530000 	cmp	r3, #0
     d98:	1afffff3 	bne	d6c <printf+0x144>
     d9c:	ea00001d 	b	e18 <printf+0x1f0>
     da0:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     da4:	e3530063 	cmp	r3, #99	@ 0x63
     da8:	1a000009 	bne	dd4 <printf+0x1ac>
     dac:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     db0:	e5933000 	ldr	r3, [r3]
     db4:	e6ef3073 	uxtb	r3, r3
     db8:	e1a01003 	mov	r1, r3
     dbc:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     dc0:	ebffff3c 	bl	ab8 <putc>
     dc4:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     dc8:	e2833004 	add	r3, r3, #4
     dcc:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     dd0:	ea000010 	b	e18 <printf+0x1f0>
     dd4:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     dd8:	e3530025 	cmp	r3, #37	@ 0x25
     ddc:	1a000005 	bne	df8 <printf+0x1d0>
     de0:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     de4:	e6ef3073 	uxtb	r3, r3
     de8:	e1a01003 	mov	r1, r3
     dec:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     df0:	ebffff30 	bl	ab8 <putc>
     df4:	ea000007 	b	e18 <printf+0x1f0>
     df8:	e3a01025 	mov	r1, #37	@ 0x25
     dfc:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     e00:	ebffff2c 	bl	ab8 <putc>
     e04:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     e08:	e6ef3073 	uxtb	r3, r3
     e0c:	e1a01003 	mov	r1, r3
     e10:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     e14:	ebffff27 	bl	ab8 <putc>
     e18:	e3a03000 	mov	r3, #0
     e1c:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     e20:	e51b3010 	ldr	r3, [fp, #-16]
     e24:	e2833001 	add	r3, r3, #1
     e28:	e50b3010 	str	r3, [fp, #-16]
     e2c:	e59b2004 	ldr	r2, [fp, #4]
     e30:	e51b3010 	ldr	r3, [fp, #-16]
     e34:	e0823003 	add	r3, r2, r3
     e38:	e5d33000 	ldrb	r3, [r3]
     e3c:	e3530000 	cmp	r3, #0
     e40:	1affff84 	bne	c58 <printf+0x30>
     e44:	e1a00000 	nop			@ (mov r0, r0)
     e48:	e1a00000 	nop			@ (mov r0, r0)
     e4c:	e24bd004 	sub	sp, fp, #4
     e50:	e8bd4800 	pop	{fp, lr}
     e54:	e28dd00c 	add	sp, sp, #12
     e58:	e12fff1e 	bx	lr
     e5c:	00001d7c 	.word	0x00001d7c

00000e60 <free>:
     e60:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     e64:	e28db000 	add	fp, sp, #0
     e68:	e24dd014 	sub	sp, sp, #20
     e6c:	e50b0010 	str	r0, [fp, #-16]
     e70:	e51b3010 	ldr	r3, [fp, #-16]
     e74:	e2433008 	sub	r3, r3, #8
     e78:	e50b300c 	str	r3, [fp, #-12]
     e7c:	e59f3154 	ldr	r3, [pc, #340]	@ fd8 <free+0x178>
     e80:	e5933000 	ldr	r3, [r3]
     e84:	e50b3008 	str	r3, [fp, #-8]
     e88:	ea000010 	b	ed0 <free+0x70>
     e8c:	e51b3008 	ldr	r3, [fp, #-8]
     e90:	e5933000 	ldr	r3, [r3]
     e94:	e51b2008 	ldr	r2, [fp, #-8]
     e98:	e1520003 	cmp	r2, r3
     e9c:	3a000008 	bcc	ec4 <free+0x64>
     ea0:	e51b200c 	ldr	r2, [fp, #-12]
     ea4:	e51b3008 	ldr	r3, [fp, #-8]
     ea8:	e1520003 	cmp	r2, r3
     eac:	8a000010 	bhi	ef4 <free+0x94>
     eb0:	e51b3008 	ldr	r3, [fp, #-8]
     eb4:	e5933000 	ldr	r3, [r3]
     eb8:	e51b200c 	ldr	r2, [fp, #-12]
     ebc:	e1520003 	cmp	r2, r3
     ec0:	3a00000b 	bcc	ef4 <free+0x94>
     ec4:	e51b3008 	ldr	r3, [fp, #-8]
     ec8:	e5933000 	ldr	r3, [r3]
     ecc:	e50b3008 	str	r3, [fp, #-8]
     ed0:	e51b200c 	ldr	r2, [fp, #-12]
     ed4:	e51b3008 	ldr	r3, [fp, #-8]
     ed8:	e1520003 	cmp	r2, r3
     edc:	9affffea 	bls	e8c <free+0x2c>
     ee0:	e51b3008 	ldr	r3, [fp, #-8]
     ee4:	e5933000 	ldr	r3, [r3]
     ee8:	e51b200c 	ldr	r2, [fp, #-12]
     eec:	e1520003 	cmp	r2, r3
     ef0:	2affffe5 	bcs	e8c <free+0x2c>
     ef4:	e51b300c 	ldr	r3, [fp, #-12]
     ef8:	e5933004 	ldr	r3, [r3, #4]
     efc:	e1a03183 	lsl	r3, r3, #3
     f00:	e51b200c 	ldr	r2, [fp, #-12]
     f04:	e0822003 	add	r2, r2, r3
     f08:	e51b3008 	ldr	r3, [fp, #-8]
     f0c:	e5933000 	ldr	r3, [r3]
     f10:	e1520003 	cmp	r2, r3
     f14:	1a00000d 	bne	f50 <free+0xf0>
     f18:	e51b300c 	ldr	r3, [fp, #-12]
     f1c:	e5932004 	ldr	r2, [r3, #4]
     f20:	e51b3008 	ldr	r3, [fp, #-8]
     f24:	e5933000 	ldr	r3, [r3]
     f28:	e5933004 	ldr	r3, [r3, #4]
     f2c:	e0822003 	add	r2, r2, r3
     f30:	e51b300c 	ldr	r3, [fp, #-12]
     f34:	e5832004 	str	r2, [r3, #4]
     f38:	e51b3008 	ldr	r3, [fp, #-8]
     f3c:	e5933000 	ldr	r3, [r3]
     f40:	e5932000 	ldr	r2, [r3]
     f44:	e51b300c 	ldr	r3, [fp, #-12]
     f48:	e5832000 	str	r2, [r3]
     f4c:	ea000003 	b	f60 <free+0x100>
     f50:	e51b3008 	ldr	r3, [fp, #-8]
     f54:	e5932000 	ldr	r2, [r3]
     f58:	e51b300c 	ldr	r3, [fp, #-12]
     f5c:	e5832000 	str	r2, [r3]
     f60:	e51b3008 	ldr	r3, [fp, #-8]
     f64:	e5933004 	ldr	r3, [r3, #4]
     f68:	e1a03183 	lsl	r3, r3, #3
     f6c:	e51b2008 	ldr	r2, [fp, #-8]
     f70:	e0823003 	add	r3, r2, r3
     f74:	e51b200c 	ldr	r2, [fp, #-12]
     f78:	e1520003 	cmp	r2, r3
     f7c:	1a00000b 	bne	fb0 <free+0x150>
     f80:	e51b3008 	ldr	r3, [fp, #-8]
     f84:	e5932004 	ldr	r2, [r3, #4]
     f88:	e51b300c 	ldr	r3, [fp, #-12]
     f8c:	e5933004 	ldr	r3, [r3, #4]
     f90:	e0822003 	add	r2, r2, r3
     f94:	e51b3008 	ldr	r3, [fp, #-8]
     f98:	e5832004 	str	r2, [r3, #4]
     f9c:	e51b300c 	ldr	r3, [fp, #-12]
     fa0:	e5932000 	ldr	r2, [r3]
     fa4:	e51b3008 	ldr	r3, [fp, #-8]
     fa8:	e5832000 	str	r2, [r3]
     fac:	ea000002 	b	fbc <free+0x15c>
     fb0:	e51b3008 	ldr	r3, [fp, #-8]
     fb4:	e51b200c 	ldr	r2, [fp, #-12]
     fb8:	e5832000 	str	r2, [r3]
     fbc:	e59f2014 	ldr	r2, [pc, #20]	@ fd8 <free+0x178>
     fc0:	e51b3008 	ldr	r3, [fp, #-8]
     fc4:	e5823000 	str	r3, [r2]
     fc8:	e1a00000 	nop			@ (mov r0, r0)
     fcc:	e28bd000 	add	sp, fp, #0
     fd0:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     fd4:	e12fff1e 	bx	lr
     fd8:	00001da0 	.word	0x00001da0

00000fdc <morecore>:
     fdc:	e92d4800 	push	{fp, lr}
     fe0:	e28db004 	add	fp, sp, #4
     fe4:	e24dd010 	sub	sp, sp, #16
     fe8:	e50b0010 	str	r0, [fp, #-16]
     fec:	e51b3010 	ldr	r3, [fp, #-16]
     ff0:	e3530a01 	cmp	r3, #4096	@ 0x1000
     ff4:	2a000001 	bcs	1000 <morecore+0x24>
     ff8:	e3a03a01 	mov	r3, #4096	@ 0x1000
     ffc:	e50b3010 	str	r3, [fp, #-16]
    1000:	e51b3010 	ldr	r3, [fp, #-16]
    1004:	e1a03183 	lsl	r3, r3, #3
    1008:	e1a00003 	mov	r0, r3
    100c:	ebfffe73 	bl	9e0 <sbrk>
    1010:	e50b0008 	str	r0, [fp, #-8]
    1014:	e51b3008 	ldr	r3, [fp, #-8]
    1018:	e3730001 	cmn	r3, #1
    101c:	1a000001 	bne	1028 <morecore+0x4c>
    1020:	e3a03000 	mov	r3, #0
    1024:	ea00000a 	b	1054 <morecore+0x78>
    1028:	e51b3008 	ldr	r3, [fp, #-8]
    102c:	e50b300c 	str	r3, [fp, #-12]
    1030:	e51b300c 	ldr	r3, [fp, #-12]
    1034:	e51b2010 	ldr	r2, [fp, #-16]
    1038:	e5832004 	str	r2, [r3, #4]
    103c:	e51b300c 	ldr	r3, [fp, #-12]
    1040:	e2833008 	add	r3, r3, #8
    1044:	e1a00003 	mov	r0, r3
    1048:	ebffff84 	bl	e60 <free>
    104c:	e59f300c 	ldr	r3, [pc, #12]	@ 1060 <morecore+0x84>
    1050:	e5933000 	ldr	r3, [r3]
    1054:	e1a00003 	mov	r0, r3
    1058:	e24bd004 	sub	sp, fp, #4
    105c:	e8bd8800 	pop	{fp, pc}
    1060:	00001da0 	.word	0x00001da0

00001064 <malloc>:
    1064:	e92d4800 	push	{fp, lr}
    1068:	e28db004 	add	fp, sp, #4
    106c:	e24dd018 	sub	sp, sp, #24
    1070:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
    1074:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
    1078:	e2833007 	add	r3, r3, #7
    107c:	e1a031a3 	lsr	r3, r3, #3
    1080:	e2833001 	add	r3, r3, #1
    1084:	e50b3010 	str	r3, [fp, #-16]
    1088:	e59f3134 	ldr	r3, [pc, #308]	@ 11c4 <malloc+0x160>
    108c:	e5933000 	ldr	r3, [r3]
    1090:	e50b300c 	str	r3, [fp, #-12]
    1094:	e51b300c 	ldr	r3, [fp, #-12]
    1098:	e3530000 	cmp	r3, #0
    109c:	1a00000b 	bne	10d0 <malloc+0x6c>
    10a0:	e59f3120 	ldr	r3, [pc, #288]	@ 11c8 <malloc+0x164>
    10a4:	e50b300c 	str	r3, [fp, #-12]
    10a8:	e59f2114 	ldr	r2, [pc, #276]	@ 11c4 <malloc+0x160>
    10ac:	e51b300c 	ldr	r3, [fp, #-12]
    10b0:	e5823000 	str	r3, [r2]
    10b4:	e59f3108 	ldr	r3, [pc, #264]	@ 11c4 <malloc+0x160>
    10b8:	e5933000 	ldr	r3, [r3]
    10bc:	e59f2104 	ldr	r2, [pc, #260]	@ 11c8 <malloc+0x164>
    10c0:	e5823000 	str	r3, [r2]
    10c4:	e59f30fc 	ldr	r3, [pc, #252]	@ 11c8 <malloc+0x164>
    10c8:	e3a02000 	mov	r2, #0
    10cc:	e5832004 	str	r2, [r3, #4]
    10d0:	e51b300c 	ldr	r3, [fp, #-12]
    10d4:	e5933000 	ldr	r3, [r3]
    10d8:	e50b3008 	str	r3, [fp, #-8]
    10dc:	e51b3008 	ldr	r3, [fp, #-8]
    10e0:	e5933004 	ldr	r3, [r3, #4]
    10e4:	e51b2010 	ldr	r2, [fp, #-16]
    10e8:	e1520003 	cmp	r2, r3
    10ec:	8a00001e 	bhi	116c <malloc+0x108>
    10f0:	e51b3008 	ldr	r3, [fp, #-8]
    10f4:	e5933004 	ldr	r3, [r3, #4]
    10f8:	e51b2010 	ldr	r2, [fp, #-16]
    10fc:	e1520003 	cmp	r2, r3
    1100:	1a000004 	bne	1118 <malloc+0xb4>
    1104:	e51b3008 	ldr	r3, [fp, #-8]
    1108:	e5932000 	ldr	r2, [r3]
    110c:	e51b300c 	ldr	r3, [fp, #-12]
    1110:	e5832000 	str	r2, [r3]
    1114:	ea00000e 	b	1154 <malloc+0xf0>
    1118:	e51b3008 	ldr	r3, [fp, #-8]
    111c:	e5932004 	ldr	r2, [r3, #4]
    1120:	e51b3010 	ldr	r3, [fp, #-16]
    1124:	e0422003 	sub	r2, r2, r3
    1128:	e51b3008 	ldr	r3, [fp, #-8]
    112c:	e5832004 	str	r2, [r3, #4]
    1130:	e51b3008 	ldr	r3, [fp, #-8]
    1134:	e5933004 	ldr	r3, [r3, #4]
    1138:	e1a03183 	lsl	r3, r3, #3
    113c:	e51b2008 	ldr	r2, [fp, #-8]
    1140:	e0823003 	add	r3, r2, r3
    1144:	e50b3008 	str	r3, [fp, #-8]
    1148:	e51b3008 	ldr	r3, [fp, #-8]
    114c:	e51b2010 	ldr	r2, [fp, #-16]
    1150:	e5832004 	str	r2, [r3, #4]
    1154:	e59f2068 	ldr	r2, [pc, #104]	@ 11c4 <malloc+0x160>
    1158:	e51b300c 	ldr	r3, [fp, #-12]
    115c:	e5823000 	str	r3, [r2]
    1160:	e51b3008 	ldr	r3, [fp, #-8]
    1164:	e2833008 	add	r3, r3, #8
    1168:	ea000012 	b	11b8 <malloc+0x154>
    116c:	e59f3050 	ldr	r3, [pc, #80]	@ 11c4 <malloc+0x160>
    1170:	e5933000 	ldr	r3, [r3]
    1174:	e51b2008 	ldr	r2, [fp, #-8]
    1178:	e1520003 	cmp	r2, r3
    117c:	1a000007 	bne	11a0 <malloc+0x13c>
    1180:	e51b0010 	ldr	r0, [fp, #-16]
    1184:	ebffff94 	bl	fdc <morecore>
    1188:	e50b0008 	str	r0, [fp, #-8]
    118c:	e51b3008 	ldr	r3, [fp, #-8]
    1190:	e3530000 	cmp	r3, #0
    1194:	1a000001 	bne	11a0 <malloc+0x13c>
    1198:	e3a03000 	mov	r3, #0
    119c:	ea000005 	b	11b8 <malloc+0x154>
    11a0:	e51b3008 	ldr	r3, [fp, #-8]
    11a4:	e50b300c 	str	r3, [fp, #-12]
    11a8:	e51b3008 	ldr	r3, [fp, #-8]
    11ac:	e5933000 	ldr	r3, [r3]
    11b0:	e50b3008 	str	r3, [fp, #-8]
    11b4:	eaffffc8 	b	10dc <malloc+0x78>
    11b8:	e1a00003 	mov	r0, r3
    11bc:	e24bd004 	sub	sp, fp, #4
    11c0:	e8bd8800 	pop	{fp, pc}
    11c4:	00001da0 	.word	0x00001da0
    11c8:	00001d98 	.word	0x00001d98

000011cc <__udivsi3>:
    11cc:	e2512001 	subs	r2, r1, #1
    11d0:	012fff1e 	bxeq	lr
    11d4:	3a000036 	bcc	12b4 <__udivsi3+0xe8>
    11d8:	e1500001 	cmp	r0, r1
    11dc:	9a000022 	bls	126c <__udivsi3+0xa0>
    11e0:	e1110002 	tst	r1, r2
    11e4:	0a000023 	beq	1278 <__udivsi3+0xac>
    11e8:	e311020e 	tst	r1, #-536870912	@ 0xe0000000
    11ec:	01a01181 	lsleq	r1, r1, #3
    11f0:	03a03008 	moveq	r3, #8
    11f4:	13a03001 	movne	r3, #1
    11f8:	e3510201 	cmp	r1, #268435456	@ 0x10000000
    11fc:	31510000 	cmpcc	r1, r0
    1200:	31a01201 	lslcc	r1, r1, #4
    1204:	31a03203 	lslcc	r3, r3, #4
    1208:	3afffffa 	bcc	11f8 <__udivsi3+0x2c>
    120c:	e3510102 	cmp	r1, #-2147483648	@ 0x80000000
    1210:	31510000 	cmpcc	r1, r0
    1214:	31a01081 	lslcc	r1, r1, #1
    1218:	31a03083 	lslcc	r3, r3, #1
    121c:	3afffffa 	bcc	120c <__udivsi3+0x40>
    1220:	e3a02000 	mov	r2, #0
    1224:	e1500001 	cmp	r0, r1
    1228:	20400001 	subcs	r0, r0, r1
    122c:	21822003 	orrcs	r2, r2, r3
    1230:	e15000a1 	cmp	r0, r1, lsr #1
    1234:	204000a1 	subcs	r0, r0, r1, lsr #1
    1238:	218220a3 	orrcs	r2, r2, r3, lsr #1
    123c:	e1500121 	cmp	r0, r1, lsr #2
    1240:	20400121 	subcs	r0, r0, r1, lsr #2
    1244:	21822123 	orrcs	r2, r2, r3, lsr #2
    1248:	e15001a1 	cmp	r0, r1, lsr #3
    124c:	204001a1 	subcs	r0, r0, r1, lsr #3
    1250:	218221a3 	orrcs	r2, r2, r3, lsr #3
    1254:	e3500000 	cmp	r0, #0
    1258:	11b03223 	lsrsne	r3, r3, #4
    125c:	11a01221 	lsrne	r1, r1, #4
    1260:	1affffef 	bne	1224 <__udivsi3+0x58>
    1264:	e1a00002 	mov	r0, r2
    1268:	e12fff1e 	bx	lr
    126c:	03a00001 	moveq	r0, #1
    1270:	13a00000 	movne	r0, #0
    1274:	e12fff1e 	bx	lr
    1278:	e3510801 	cmp	r1, #65536	@ 0x10000
    127c:	21a01821 	lsrcs	r1, r1, #16
    1280:	23a02010 	movcs	r2, #16
    1284:	33a02000 	movcc	r2, #0
    1288:	e3510c01 	cmp	r1, #256	@ 0x100
    128c:	21a01421 	lsrcs	r1, r1, #8
    1290:	22822008 	addcs	r2, r2, #8
    1294:	e3510010 	cmp	r1, #16
    1298:	21a01221 	lsrcs	r1, r1, #4
    129c:	22822004 	addcs	r2, r2, #4
    12a0:	e3510004 	cmp	r1, #4
    12a4:	82822003 	addhi	r2, r2, #3
    12a8:	908220a1 	addls	r2, r2, r1, lsr #1
    12ac:	e1a00230 	lsr	r0, r0, r2
    12b0:	e12fff1e 	bx	lr
    12b4:	e3500000 	cmp	r0, #0
    12b8:	13e00000 	mvnne	r0, #0
    12bc:	ea000007 	b	12e0 <__aeabi_idiv0>

000012c0 <__aeabi_uidivmod>:
    12c0:	e3510000 	cmp	r1, #0
    12c4:	0afffffa 	beq	12b4 <__udivsi3+0xe8>
    12c8:	e92d4003 	push	{r0, r1, lr}
    12cc:	ebffffbe 	bl	11cc <__udivsi3>
    12d0:	e8bd4006 	pop	{r1, r2, lr}
    12d4:	e0030092 	mul	r3, r2, r0
    12d8:	e0411003 	sub	r1, r1, r3
    12dc:	e12fff1e 	bx	lr

000012e0 <__aeabi_idiv0>:
    12e0:	e12fff1e 	bx	lr

000012e4 <__aeabi_drsub>:
    12e4:	e2211102 	eor	r1, r1, #-2147483648	@ 0x80000000
    12e8:	ea000000 	b	12f0 <__adddf3>

000012ec <__aeabi_dsub>:
    12ec:	e2233102 	eor	r3, r3, #-2147483648	@ 0x80000000

000012f0 <__adddf3>:
    12f0:	e92d4030 	push	{r4, r5, lr}
    12f4:	e1a04081 	lsl	r4, r1, #1
    12f8:	e1a05083 	lsl	r5, r3, #1
    12fc:	e1340005 	teq	r4, r5
    1300:	01300002 	teqeq	r0, r2
    1304:	1194c000 	orrsne	ip, r4, r0
    1308:	1195c002 	orrsne	ip, r5, r2
    130c:	11f0cac4 	mvnsne	ip, r4, asr #21
    1310:	11f0cac5 	mvnsne	ip, r5, asr #21
    1314:	0a00008c 	beq	154c <__adddf3+0x25c>
    1318:	e1a04aa4 	lsr	r4, r4, #21
    131c:	e0745aa5 	rsbs	r5, r4, r5, lsr #21
    1320:	b2655000 	rsblt	r5, r5, #0
    1324:	da000006 	ble	1344 <__adddf3+0x54>
    1328:	e0844005 	add	r4, r4, r5
    132c:	e0202002 	eor	r2, r0, r2
    1330:	e0213003 	eor	r3, r1, r3
    1334:	e0220000 	eor	r0, r2, r0
    1338:	e0231001 	eor	r1, r3, r1
    133c:	e0202002 	eor	r2, r0, r2
    1340:	e0213003 	eor	r3, r1, r3
    1344:	e3550036 	cmp	r5, #54	@ 0x36
    1348:	88bd4030 	pophi	{r4, r5, lr}
    134c:	812fff1e 	bxhi	lr
    1350:	e3110102 	tst	r1, #-2147483648	@ 0x80000000
    1354:	e1a01601 	lsl	r1, r1, #12
    1358:	e3a0c601 	mov	ip, #1048576	@ 0x100000
    135c:	e18c1621 	orr	r1, ip, r1, lsr #12
    1360:	0a000001 	beq	136c <__adddf3+0x7c>
    1364:	e2700000 	rsbs	r0, r0, #0
    1368:	e2e11000 	rsc	r1, r1, #0
    136c:	e3130102 	tst	r3, #-2147483648	@ 0x80000000
    1370:	e1a03603 	lsl	r3, r3, #12
    1374:	e18c3623 	orr	r3, ip, r3, lsr #12
    1378:	0a000001 	beq	1384 <__adddf3+0x94>
    137c:	e2722000 	rsbs	r2, r2, #0
    1380:	e2e33000 	rsc	r3, r3, #0
    1384:	e1340005 	teq	r4, r5
    1388:	0a000069 	beq	1534 <__adddf3+0x244>
    138c:	e2444001 	sub	r4, r4, #1
    1390:	e275e020 	rsbs	lr, r5, #32
    1394:	ba000005 	blt	13b0 <__adddf3+0xc0>
    1398:	e1a0ce12 	lsl	ip, r2, lr
    139c:	e0900532 	adds	r0, r0, r2, lsr r5
    13a0:	e2a11000 	adc	r1, r1, #0
    13a4:	e0900e13 	adds	r0, r0, r3, lsl lr
    13a8:	e0b11553 	adcs	r1, r1, r3, asr r5
    13ac:	ea000006 	b	13cc <__adddf3+0xdc>
    13b0:	e2455020 	sub	r5, r5, #32
    13b4:	e28ee020 	add	lr, lr, #32
    13b8:	e3520001 	cmp	r2, #1
    13bc:	e1a0ce13 	lsl	ip, r3, lr
    13c0:	238cc002 	orrcs	ip, ip, #2
    13c4:	e0900553 	adds	r0, r0, r3, asr r5
    13c8:	e0b11fc3 	adcs	r1, r1, r3, asr #31
    13cc:	e2015102 	and	r5, r1, #-2147483648	@ 0x80000000
    13d0:	5a000002 	bpl	13e0 <__adddf3+0xf0>
    13d4:	e27cc000 	rsbs	ip, ip, #0
    13d8:	e2f00000 	rscs	r0, r0, #0
    13dc:	e2e11000 	rsc	r1, r1, #0
    13e0:	e3510601 	cmp	r1, #1048576	@ 0x100000
    13e4:	3a00000f 	bcc	1428 <__adddf3+0x138>
    13e8:	e3510602 	cmp	r1, #2097152	@ 0x200000
    13ec:	3a000006 	bcc	140c <__adddf3+0x11c>
    13f0:	e1b010a1 	lsrs	r1, r1, #1
    13f4:	e1b00060 	rrxs	r0, r0
    13f8:	e1a0c06c 	rrx	ip, ip
    13fc:	e2844001 	add	r4, r4, #1
    1400:	e1a02a84 	lsl	r2, r4, #21
    1404:	e3720501 	cmn	r2, #4194304	@ 0x400000
    1408:	2a00006b 	bcs	15bc <__adddf3+0x2cc>
    140c:	e35c0102 	cmp	ip, #-2147483648	@ 0x80000000
    1410:	01b0c0a0 	lsrseq	ip, r0, #1
    1414:	e2b00000 	adcs	r0, r0, #0
    1418:	e0a11a04 	adc	r1, r1, r4, lsl #20
    141c:	e1811005 	orr	r1, r1, r5
    1420:	e8bd4030 	pop	{r4, r5, lr}
    1424:	e12fff1e 	bx	lr
    1428:	e1b0c08c 	lsls	ip, ip, #1
    142c:	e0b00000 	adcs	r0, r0, r0
    1430:	e0a11001 	adc	r1, r1, r1
    1434:	e2544001 	subs	r4, r4, #1
    1438:	23510601 	cmpcs	r1, #1048576	@ 0x100000
    143c:	2afffff2 	bcs	140c <__adddf3+0x11c>
    1440:	e3310000 	teq	r1, #0
    1444:	13a03014 	movne	r3, #20
    1448:	03a03034 	moveq	r3, #52	@ 0x34
    144c:	01a01000 	moveq	r1, r0
    1450:	03a00000 	moveq	r0, #0
    1454:	e1a02001 	mov	r2, r1
    1458:	e3520801 	cmp	r2, #65536	@ 0x10000
    145c:	21a02822 	lsrcs	r2, r2, #16
    1460:	22433010 	subcs	r3, r3, #16
    1464:	e3520c01 	cmp	r2, #256	@ 0x100
    1468:	21a02422 	lsrcs	r2, r2, #8
    146c:	22433008 	subcs	r3, r3, #8
    1470:	e3520010 	cmp	r2, #16
    1474:	21a02222 	lsrcs	r2, r2, #4
    1478:	22433004 	subcs	r3, r3, #4
    147c:	e3520004 	cmp	r2, #4
    1480:	22433002 	subcs	r3, r3, #2
    1484:	304330a2 	subcc	r3, r3, r2, lsr #1
    1488:	e04331a2 	sub	r3, r3, r2, lsr #3
    148c:	e2532020 	subs	r2, r3, #32
    1490:	aa000007 	bge	14b4 <__adddf3+0x1c4>
    1494:	e292200c 	adds	r2, r2, #12
    1498:	da000004 	ble	14b0 <__adddf3+0x1c0>
    149c:	e282c014 	add	ip, r2, #20
    14a0:	e262200c 	rsb	r2, r2, #12
    14a4:	e1a00c11 	lsl	r0, r1, ip
    14a8:	e1a01231 	lsr	r1, r1, r2
    14ac:	ea000004 	b	14c4 <__adddf3+0x1d4>
    14b0:	e2822014 	add	r2, r2, #20
    14b4:	d262c020 	rsble	ip, r2, #32
    14b8:	e1a01211 	lsl	r1, r1, r2
    14bc:	d1811c30 	orrle	r1, r1, r0, lsr ip
    14c0:	d1a00210 	lslle	r0, r0, r2
    14c4:	e0544003 	subs	r4, r4, r3
    14c8:	a0811a04 	addge	r1, r1, r4, lsl #20
    14cc:	a1811005 	orrge	r1, r1, r5
    14d0:	a8bd4030 	popge	{r4, r5, lr}
    14d4:	a12fff1e 	bxge	lr
    14d8:	e1e04004 	mvn	r4, r4
    14dc:	e254401f 	subs	r4, r4, #31
    14e0:	aa00000f 	bge	1524 <__adddf3+0x234>
    14e4:	e294400c 	adds	r4, r4, #12
    14e8:	ca000006 	bgt	1508 <__adddf3+0x218>
    14ec:	e2844014 	add	r4, r4, #20
    14f0:	e2642020 	rsb	r2, r4, #32
    14f4:	e1a00430 	lsr	r0, r0, r4
    14f8:	e1800211 	orr	r0, r0, r1, lsl r2
    14fc:	e1851431 	orr	r1, r5, r1, lsr r4
    1500:	e8bd4030 	pop	{r4, r5, lr}
    1504:	e12fff1e 	bx	lr
    1508:	e264400c 	rsb	r4, r4, #12
    150c:	e2642020 	rsb	r2, r4, #32
    1510:	e1a00230 	lsr	r0, r0, r2
    1514:	e1800411 	orr	r0, r0, r1, lsl r4
    1518:	e1a01005 	mov	r1, r5
    151c:	e8bd4030 	pop	{r4, r5, lr}
    1520:	e12fff1e 	bx	lr
    1524:	e1a00431 	lsr	r0, r1, r4
    1528:	e1a01005 	mov	r1, r5
    152c:	e8bd4030 	pop	{r4, r5, lr}
    1530:	e12fff1e 	bx	lr
    1534:	e3340000 	teq	r4, #0
    1538:	e2233601 	eor	r3, r3, #1048576	@ 0x100000
    153c:	02211601 	eoreq	r1, r1, #1048576	@ 0x100000
    1540:	02844001 	addeq	r4, r4, #1
    1544:	12455001 	subne	r5, r5, #1
    1548:	eaffff8f 	b	138c <__adddf3+0x9c>
    154c:	e1f0cac4 	mvns	ip, r4, asr #21
    1550:	11f0cac5 	mvnsne	ip, r5, asr #21
    1554:	0a00001d 	beq	15d0 <__adddf3+0x2e0>
    1558:	e1340005 	teq	r4, r5
    155c:	01300002 	teqeq	r0, r2
    1560:	0a000004 	beq	1578 <__adddf3+0x288>
    1564:	e194c000 	orrs	ip, r4, r0
    1568:	01a01003 	moveq	r1, r3
    156c:	01a00002 	moveq	r0, r2
    1570:	e8bd4030 	pop	{r4, r5, lr}
    1574:	e12fff1e 	bx	lr
    1578:	e1310003 	teq	r1, r3
    157c:	13a01000 	movne	r1, #0
    1580:	13a00000 	movne	r0, #0
    1584:	18bd4030 	popne	{r4, r5, lr}
    1588:	112fff1e 	bxne	lr
    158c:	e1b0caa4 	lsrs	ip, r4, #21
    1590:	1a000004 	bne	15a8 <__adddf3+0x2b8>
    1594:	e1b00080 	lsls	r0, r0, #1
    1598:	e0b11001 	adcs	r1, r1, r1
    159c:	23811102 	orrcs	r1, r1, #-2147483648	@ 0x80000000
    15a0:	e8bd4030 	pop	{r4, r5, lr}
    15a4:	e12fff1e 	bx	lr
    15a8:	e2944501 	adds	r4, r4, #4194304	@ 0x400000
    15ac:	32811601 	addcc	r1, r1, #1048576	@ 0x100000
    15b0:	38bd4030 	popcc	{r4, r5, lr}
    15b4:	312fff1e 	bxcc	lr
    15b8:	e2015102 	and	r5, r1, #-2147483648	@ 0x80000000
    15bc:	e385147f 	orr	r1, r5, #2130706432	@ 0x7f000000
    15c0:	e381160f 	orr	r1, r1, #15728640	@ 0xf00000
    15c4:	e3a00000 	mov	r0, #0
    15c8:	e8bd4030 	pop	{r4, r5, lr}
    15cc:	e12fff1e 	bx	lr
    15d0:	e1f0cac4 	mvns	ip, r4, asr #21
    15d4:	11a01003 	movne	r1, r3
    15d8:	11a00002 	movne	r0, r2
    15dc:	01f0cac5 	mvnseq	ip, r5, asr #21
    15e0:	11a03001 	movne	r3, r1
    15e4:	11a02000 	movne	r2, r0
    15e8:	e1904601 	orrs	r4, r0, r1, lsl #12
    15ec:	01925603 	orrseq	r5, r2, r3, lsl #12
    15f0:	01310003 	teqeq	r1, r3
    15f4:	13811702 	orrne	r1, r1, #524288	@ 0x80000
    15f8:	e8bd4030 	pop	{r4, r5, lr}
    15fc:	e12fff1e 	bx	lr

00001600 <__aeabi_ui2d>:
    1600:	e3300000 	teq	r0, #0
    1604:	03a01000 	moveq	r1, #0
    1608:	012fff1e 	bxeq	lr
    160c:	e92d4030 	push	{r4, r5, lr}
    1610:	e3a04b01 	mov	r4, #1024	@ 0x400
    1614:	e2844032 	add	r4, r4, #50	@ 0x32
    1618:	e3a05000 	mov	r5, #0
    161c:	e3a01000 	mov	r1, #0
    1620:	eaffff86 	b	1440 <__adddf3+0x150>

00001624 <__aeabi_i2d>:
    1624:	e3300000 	teq	r0, #0
    1628:	03a01000 	moveq	r1, #0
    162c:	012fff1e 	bxeq	lr
    1630:	e92d4030 	push	{r4, r5, lr}
    1634:	e3a04b01 	mov	r4, #1024	@ 0x400
    1638:	e2844032 	add	r4, r4, #50	@ 0x32
    163c:	e2105102 	ands	r5, r0, #-2147483648	@ 0x80000000
    1640:	42600000 	rsbmi	r0, r0, #0
    1644:	e3a01000 	mov	r1, #0
    1648:	eaffff7c 	b	1440 <__adddf3+0x150>

0000164c <__aeabi_f2d>:
    164c:	e1b02080 	lsls	r2, r0, #1
    1650:	e1a011c2 	asr	r1, r2, #3
    1654:	e1a01061 	rrx	r1, r1
    1658:	e1a00e02 	lsl	r0, r2, #28
    165c:	121234ff 	andsne	r3, r2, #-16777216	@ 0xff000000
    1660:	133304ff 	teqne	r3, #-16777216	@ 0xff000000
    1664:	1221130e 	eorne	r1, r1, #939524096	@ 0x38000000
    1668:	112fff1e 	bxne	lr
    166c:	e3d224ff 	bics	r2, r2, #-16777216	@ 0xff000000
    1670:	012fff1e 	bxeq	lr
    1674:	e33304ff 	teq	r3, #-16777216	@ 0xff000000
    1678:	03811702 	orreq	r1, r1, #524288	@ 0x80000
    167c:	012fff1e 	bxeq	lr
    1680:	e92d4030 	push	{r4, r5, lr}
    1684:	e3a04d0e 	mov	r4, #896	@ 0x380
    1688:	e2015102 	and	r5, r1, #-2147483648	@ 0x80000000
    168c:	e3c11102 	bic	r1, r1, #-2147483648	@ 0x80000000
    1690:	eaffff6a 	b	1440 <__adddf3+0x150>

00001694 <__aeabi_ul2d>:
    1694:	e1902001 	orrs	r2, r0, r1
    1698:	012fff1e 	bxeq	lr
    169c:	e92d4030 	push	{r4, r5, lr}
    16a0:	e3a05000 	mov	r5, #0
    16a4:	ea000006 	b	16c4 <__aeabi_l2d+0x1c>

000016a8 <__aeabi_l2d>:
    16a8:	e1902001 	orrs	r2, r0, r1
    16ac:	012fff1e 	bxeq	lr
    16b0:	e92d4030 	push	{r4, r5, lr}
    16b4:	e2115102 	ands	r5, r1, #-2147483648	@ 0x80000000
    16b8:	5a000001 	bpl	16c4 <__aeabi_l2d+0x1c>
    16bc:	e2700000 	rsbs	r0, r0, #0
    16c0:	e2e11000 	rsc	r1, r1, #0
    16c4:	e3a04b01 	mov	r4, #1024	@ 0x400
    16c8:	e2844032 	add	r4, r4, #50	@ 0x32
    16cc:	e1b0cb21 	lsrs	ip, r1, #22
    16d0:	0affff42 	beq	13e0 <__adddf3+0xf0>
    16d4:	e3a02003 	mov	r2, #3
    16d8:	e1b0c1ac 	lsrs	ip, ip, #3
    16dc:	12822003 	addne	r2, r2, #3
    16e0:	e1b0c1ac 	lsrs	ip, ip, #3
    16e4:	12822003 	addne	r2, r2, #3
    16e8:	e08221ac 	add	r2, r2, ip, lsr #3
    16ec:	e2623020 	rsb	r3, r2, #32
    16f0:	e1a0c310 	lsl	ip, r0, r3
    16f4:	e1a00230 	lsr	r0, r0, r2
    16f8:	e1800311 	orr	r0, r0, r1, lsl r3
    16fc:	e1a01231 	lsr	r1, r1, r2
    1700:	e0844002 	add	r4, r4, r2
    1704:	eaffff35 	b	13e0 <__adddf3+0xf0>

00001708 <__aeabi_frsub>:
    1708:	e2200102 	eor	r0, r0, #-2147483648	@ 0x80000000
    170c:	ea000000 	b	1714 <__addsf3>

00001710 <__aeabi_fsub>:
    1710:	e2211102 	eor	r1, r1, #-2147483648	@ 0x80000000

00001714 <__addsf3>:
    1714:	e1b02080 	lsls	r2, r0, #1
    1718:	11b03081 	lslsne	r3, r1, #1
    171c:	11320003 	teqne	r2, r3
    1720:	11f0cc42 	mvnsne	ip, r2, asr #24
    1724:	11f0cc43 	mvnsne	ip, r3, asr #24
    1728:	0a000047 	beq	184c <__addsf3+0x138>
    172c:	e1a02c22 	lsr	r2, r2, #24
    1730:	e0723c23 	rsbs	r3, r2, r3, lsr #24
    1734:	c0822003 	addgt	r2, r2, r3
    1738:	c0201001 	eorgt	r1, r0, r1
    173c:	c0210000 	eorgt	r0, r1, r0
    1740:	c0201001 	eorgt	r1, r0, r1
    1744:	b2633000 	rsblt	r3, r3, #0
    1748:	e3530019 	cmp	r3, #25
    174c:	812fff1e 	bxhi	lr
    1750:	e3100102 	tst	r0, #-2147483648	@ 0x80000000
    1754:	e3800502 	orr	r0, r0, #8388608	@ 0x800000
    1758:	e3c004ff 	bic	r0, r0, #-16777216	@ 0xff000000
    175c:	12600000 	rsbne	r0, r0, #0
    1760:	e3110102 	tst	r1, #-2147483648	@ 0x80000000
    1764:	e3811502 	orr	r1, r1, #8388608	@ 0x800000
    1768:	e3c114ff 	bic	r1, r1, #-16777216	@ 0xff000000
    176c:	12611000 	rsbne	r1, r1, #0
    1770:	e1320003 	teq	r2, r3
    1774:	0a00002e 	beq	1834 <__addsf3+0x120>
    1778:	e2422001 	sub	r2, r2, #1
    177c:	e0900351 	adds	r0, r0, r1, asr r3
    1780:	e2633020 	rsb	r3, r3, #32
    1784:	e1a01311 	lsl	r1, r1, r3
    1788:	e2003102 	and	r3, r0, #-2147483648	@ 0x80000000
    178c:	5a000001 	bpl	1798 <__addsf3+0x84>
    1790:	e2711000 	rsbs	r1, r1, #0
    1794:	e2e00000 	rsc	r0, r0, #0
    1798:	e3500502 	cmp	r0, #8388608	@ 0x800000
    179c:	3a00000b 	bcc	17d0 <__addsf3+0xbc>
    17a0:	e3500401 	cmp	r0, #16777216	@ 0x1000000
    17a4:	3a000004 	bcc	17bc <__addsf3+0xa8>
    17a8:	e1b000a0 	lsrs	r0, r0, #1
    17ac:	e1a01061 	rrx	r1, r1
    17b0:	e2822001 	add	r2, r2, #1
    17b4:	e35200fe 	cmp	r2, #254	@ 0xfe
    17b8:	2a000038 	bcs	18a0 <__addsf3+0x18c>
    17bc:	e3510102 	cmp	r1, #-2147483648	@ 0x80000000
    17c0:	e0a00b82 	adc	r0, r0, r2, lsl #23
    17c4:	03c00001 	biceq	r0, r0, #1
    17c8:	e1800003 	orr	r0, r0, r3
    17cc:	e12fff1e 	bx	lr
    17d0:	e1b01081 	lsls	r1, r1, #1
    17d4:	e0a00000 	adc	r0, r0, r0
    17d8:	e2522001 	subs	r2, r2, #1
    17dc:	23500502 	cmpcs	r0, #8388608	@ 0x800000
    17e0:	2afffff5 	bcs	17bc <__addsf3+0xa8>
    17e4:	e1b0c620 	lsrs	ip, r0, #12
    17e8:	01a00600 	lsleq	r0, r0, #12
    17ec:	0242200c 	subeq	r2, r2, #12
    17f0:	e31008ff 	tst	r0, #16711680	@ 0xff0000
    17f4:	01a00400 	lsleq	r0, r0, #8
    17f8:	02422008 	subeq	r2, r2, #8
    17fc:	e310060f 	tst	r0, #15728640	@ 0xf00000
    1800:	01a00200 	lsleq	r0, r0, #4
    1804:	02422004 	subeq	r2, r2, #4
    1808:	e3100503 	tst	r0, #12582912	@ 0xc00000
    180c:	01a00100 	lsleq	r0, r0, #2
    1810:	02422002 	subeq	r2, r2, #2
    1814:	e3500502 	cmp	r0, #8388608	@ 0x800000
    1818:	31a00080 	lslcc	r0, r0, #1
    181c:	e2d22000 	sbcs	r2, r2, #0
    1820:	a0800b82 	addge	r0, r0, r2, lsl #23
    1824:	b2622000 	rsblt	r2, r2, #0
    1828:	a1800003 	orrge	r0, r0, r3
    182c:	b1830230 	orrlt	r0, r3, r0, lsr r2
    1830:	e12fff1e 	bx	lr
    1834:	e3320000 	teq	r2, #0
    1838:	e2211502 	eor	r1, r1, #8388608	@ 0x800000
    183c:	02200502 	eoreq	r0, r0, #8388608	@ 0x800000
    1840:	02822001 	addeq	r2, r2, #1
    1844:	12433001 	subne	r3, r3, #1
    1848:	eaffffca 	b	1778 <__addsf3+0x64>
    184c:	e1a03081 	lsl	r3, r1, #1
    1850:	e1f0cc42 	mvns	ip, r2, asr #24
    1854:	11f0cc43 	mvnsne	ip, r3, asr #24
    1858:	0a000013 	beq	18ac <__addsf3+0x198>
    185c:	e1320003 	teq	r2, r3
    1860:	0a000002 	beq	1870 <__addsf3+0x15c>
    1864:	e3320000 	teq	r2, #0
    1868:	01a00001 	moveq	r0, r1
    186c:	e12fff1e 	bx	lr
    1870:	e1300001 	teq	r0, r1
    1874:	13a00000 	movne	r0, #0
    1878:	112fff1e 	bxne	lr
    187c:	e31204ff 	tst	r2, #-16777216	@ 0xff000000
    1880:	1a000002 	bne	1890 <__addsf3+0x17c>
    1884:	e1b00080 	lsls	r0, r0, #1
    1888:	23800102 	orrcs	r0, r0, #-2147483648	@ 0x80000000
    188c:	e12fff1e 	bx	lr
    1890:	e2922402 	adds	r2, r2, #33554432	@ 0x2000000
    1894:	32800502 	addcc	r0, r0, #8388608	@ 0x800000
    1898:	312fff1e 	bxcc	lr
    189c:	e2003102 	and	r3, r0, #-2147483648	@ 0x80000000
    18a0:	e383047f 	orr	r0, r3, #2130706432	@ 0x7f000000
    18a4:	e3800502 	orr	r0, r0, #8388608	@ 0x800000
    18a8:	e12fff1e 	bx	lr
    18ac:	e1f02c42 	mvns	r2, r2, asr #24
    18b0:	11a00001 	movne	r0, r1
    18b4:	01f03c43 	mvnseq	r3, r3, asr #24
    18b8:	11a01000 	movne	r1, r0
    18bc:	e1b02480 	lsls	r2, r0, #9
    18c0:	01b03481 	lslseq	r3, r1, #9
    18c4:	01300001 	teqeq	r0, r1
    18c8:	13800501 	orrne	r0, r0, #4194304	@ 0x400000
    18cc:	e12fff1e 	bx	lr

000018d0 <__aeabi_ui2f>:
    18d0:	e3a03000 	mov	r3, #0
    18d4:	ea000001 	b	18e0 <__aeabi_i2f+0x8>

000018d8 <__aeabi_i2f>:
    18d8:	e2103102 	ands	r3, r0, #-2147483648	@ 0x80000000
    18dc:	42600000 	rsbmi	r0, r0, #0
    18e0:	e1b0c000 	movs	ip, r0
    18e4:	012fff1e 	bxeq	lr
    18e8:	e383344b 	orr	r3, r3, #1258291200	@ 0x4b000000
    18ec:	e1a01000 	mov	r1, r0
    18f0:	e3a00000 	mov	r0, #0
    18f4:	ea00000f 	b	1938 <__aeabi_l2f+0x30>

000018f8 <__aeabi_ul2f>:
    18f8:	e1902001 	orrs	r2, r0, r1
    18fc:	012fff1e 	bxeq	lr
    1900:	e3a03000 	mov	r3, #0
    1904:	ea000005 	b	1920 <__aeabi_l2f+0x18>

00001908 <__aeabi_l2f>:
    1908:	e1902001 	orrs	r2, r0, r1
    190c:	012fff1e 	bxeq	lr
    1910:	e2113102 	ands	r3, r1, #-2147483648	@ 0x80000000
    1914:	5a000001 	bpl	1920 <__aeabi_l2f+0x18>
    1918:	e2700000 	rsbs	r0, r0, #0
    191c:	e2e11000 	rsc	r1, r1, #0
    1920:	e1b0c001 	movs	ip, r1
    1924:	01a0c000 	moveq	ip, r0
    1928:	01a01000 	moveq	r1, r0
    192c:	03a00000 	moveq	r0, #0
    1930:	e383345b 	orr	r3, r3, #1526726656	@ 0x5b000000
    1934:	02433201 	subeq	r3, r3, #268435456	@ 0x10000000
    1938:	e2433502 	sub	r3, r3, #8388608	@ 0x800000
    193c:	e3a02017 	mov	r2, #23
    1940:	e35c0801 	cmp	ip, #65536	@ 0x10000
    1944:	21a0c82c 	lsrcs	ip, ip, #16
    1948:	22422010 	subcs	r2, r2, #16
    194c:	e35c0c01 	cmp	ip, #256	@ 0x100
    1950:	21a0c42c 	lsrcs	ip, ip, #8
    1954:	22422008 	subcs	r2, r2, #8
    1958:	e35c0010 	cmp	ip, #16
    195c:	21a0c22c 	lsrcs	ip, ip, #4
    1960:	22422004 	subcs	r2, r2, #4
    1964:	e35c0004 	cmp	ip, #4
    1968:	22422002 	subcs	r2, r2, #2
    196c:	304220ac 	subcc	r2, r2, ip, lsr #1
    1970:	e05221ac 	subs	r2, r2, ip, lsr #3
    1974:	e0433b82 	sub	r3, r3, r2, lsl #23
    1978:	ba000006 	blt	1998 <__aeabi_l2f+0x90>
    197c:	e0833211 	add	r3, r3, r1, lsl r2
    1980:	e1a0c210 	lsl	ip, r0, r2
    1984:	e2622020 	rsb	r2, r2, #32
    1988:	e35c0102 	cmp	ip, #-2147483648	@ 0x80000000
    198c:	e0a30230 	adc	r0, r3, r0, lsr r2
    1990:	03c00001 	biceq	r0, r0, #1
    1994:	e12fff1e 	bx	lr
    1998:	e2822020 	add	r2, r2, #32
    199c:	e1a0c211 	lsl	ip, r1, r2
    19a0:	e2622020 	rsb	r2, r2, #32
    19a4:	e190008c 	orrs	r0, r0, ip, lsl #1
    19a8:	e0a30231 	adc	r0, r3, r1, lsr r2
    19ac:	01c00fac 	biceq	r0, r0, ip, lsr #31
    19b0:	e12fff1e 	bx	lr

000019b4 <__aeabi_fmul>:
    19b4:	e3a0c0ff 	mov	ip, #255	@ 0xff
    19b8:	e01c2ba0 	ands	r2, ip, r0, lsr #23
    19bc:	101c3ba1 	andsne	r3, ip, r1, lsr #23
    19c0:	1132000c 	teqne	r2, ip
    19c4:	1133000c 	teqne	r3, ip
    19c8:	0a00003e 	beq	1ac8 <__aeabi_fmul+0x114>
    19cc:	e0822003 	add	r2, r2, r3
    19d0:	e020c001 	eor	ip, r0, r1
    19d4:	e1b00480 	lsls	r0, r0, #9
    19d8:	11b01481 	lslsne	r1, r1, #9
    19dc:	0a000010 	beq	1a24 <__aeabi_fmul+0x70>
    19e0:	e3a03302 	mov	r3, #134217728	@ 0x8000000
    19e4:	e18302a0 	orr	r0, r3, r0, lsr #5
    19e8:	e18312a1 	orr	r1, r3, r1, lsr #5
    19ec:	e0813190 	umull	r3, r1, r0, r1
    19f0:	e20c0102 	and	r0, ip, #-2147483648	@ 0x80000000
    19f4:	e3510502 	cmp	r1, #8388608	@ 0x800000
    19f8:	31a01081 	lslcc	r1, r1, #1
    19fc:	31811fa3 	orrcc	r1, r1, r3, lsr #31
    1a00:	31a03083 	lslcc	r3, r3, #1
    1a04:	e1800001 	orr	r0, r0, r1
    1a08:	e2c2207f 	sbc	r2, r2, #127	@ 0x7f
    1a0c:	e35200fd 	cmp	r2, #253	@ 0xfd
    1a10:	8a00000f 	bhi	1a54 <__aeabi_fmul+0xa0>
    1a14:	e3530102 	cmp	r3, #-2147483648	@ 0x80000000
    1a18:	e0a00b82 	adc	r0, r0, r2, lsl #23
    1a1c:	03c00001 	biceq	r0, r0, #1
    1a20:	e12fff1e 	bx	lr
    1a24:	e3300000 	teq	r0, #0
    1a28:	e20cc102 	and	ip, ip, #-2147483648	@ 0x80000000
    1a2c:	01a01481 	lsleq	r1, r1, #9
    1a30:	e18c04a0 	orr	r0, ip, r0, lsr #9
    1a34:	e18004a1 	orr	r0, r0, r1, lsr #9
    1a38:	e252207f 	subs	r2, r2, #127	@ 0x7f
    1a3c:	c27230ff 	rsbsgt	r3, r2, #255	@ 0xff
    1a40:	c1800b82 	orrgt	r0, r0, r2, lsl #23
    1a44:	c12fff1e 	bxgt	lr
    1a48:	e3800502 	orr	r0, r0, #8388608	@ 0x800000
    1a4c:	e3a03000 	mov	r3, #0
    1a50:	e2522001 	subs	r2, r2, #1
    1a54:	ca000035 	bgt	1b30 <__aeabi_fmul+0x17c>
    1a58:	e3720019 	cmn	r2, #25
    1a5c:	d2000102 	andle	r0, r0, #-2147483648	@ 0x80000000
    1a60:	d12fff1e 	bxle	lr
    1a64:	e2622000 	rsb	r2, r2, #0
    1a68:	e1b01080 	lsls	r1, r0, #1
    1a6c:	e1a01231 	lsr	r1, r1, r2
    1a70:	e2622020 	rsb	r2, r2, #32
    1a74:	e1a0c210 	lsl	ip, r0, r2
    1a78:	e1b00061 	rrxs	r0, r1
    1a7c:	e2a00000 	adc	r0, r0, #0
    1a80:	e193308c 	orrs	r3, r3, ip, lsl #1
    1a84:	01c00fac 	biceq	r0, r0, ip, lsr #31
    1a88:	e12fff1e 	bx	lr
    1a8c:	e3320000 	teq	r2, #0
    1a90:	e200c102 	and	ip, r0, #-2147483648	@ 0x80000000
    1a94:	01a00080 	lsleq	r0, r0, #1
    1a98:	03100502 	tsteq	r0, #8388608	@ 0x800000
    1a9c:	02422001 	subeq	r2, r2, #1
    1aa0:	0afffffb 	beq	1a94 <__aeabi_fmul+0xe0>
    1aa4:	e180000c 	orr	r0, r0, ip
    1aa8:	e3330000 	teq	r3, #0
    1aac:	e201c102 	and	ip, r1, #-2147483648	@ 0x80000000
    1ab0:	01a01081 	lsleq	r1, r1, #1
    1ab4:	03110502 	tsteq	r1, #8388608	@ 0x800000
    1ab8:	02433001 	subeq	r3, r3, #1
    1abc:	0afffffb 	beq	1ab0 <__aeabi_fmul+0xfc>
    1ac0:	e181100c 	orr	r1, r1, ip
    1ac4:	eaffffc0 	b	19cc <__aeabi_fmul+0x18>
    1ac8:	e00c3ba1 	and	r3, ip, r1, lsr #23
    1acc:	e132000c 	teq	r2, ip
    1ad0:	1133000c 	teqne	r3, ip
    1ad4:	0a000005 	beq	1af0 <__aeabi_fmul+0x13c>
    1ad8:	e3d0c102 	bics	ip, r0, #-2147483648	@ 0x80000000
    1adc:	13d1c102 	bicsne	ip, r1, #-2147483648	@ 0x80000000
    1ae0:	1affffe9 	bne	1a8c <__aeabi_fmul+0xd8>
    1ae4:	e0200001 	eor	r0, r0, r1
    1ae8:	e2000102 	and	r0, r0, #-2147483648	@ 0x80000000
    1aec:	e12fff1e 	bx	lr
    1af0:	e3300000 	teq	r0, #0
    1af4:	13300102 	teqne	r0, #-2147483648	@ 0x80000000
    1af8:	01a00001 	moveq	r0, r1
    1afc:	13310000 	teqne	r1, #0
    1b00:	13310102 	teqne	r1, #-2147483648	@ 0x80000000
    1b04:	0a00000d 	beq	1b40 <__aeabi_fmul+0x18c>
    1b08:	e132000c 	teq	r2, ip
    1b0c:	1a000001 	bne	1b18 <__aeabi_fmul+0x164>
    1b10:	e1b02480 	lsls	r2, r0, #9
    1b14:	1a000009 	bne	1b40 <__aeabi_fmul+0x18c>
    1b18:	e133000c 	teq	r3, ip
    1b1c:	1a000002 	bne	1b2c <__aeabi_fmul+0x178>
    1b20:	e1b03481 	lsls	r3, r1, #9
    1b24:	11a00001 	movne	r0, r1
    1b28:	1a000004 	bne	1b40 <__aeabi_fmul+0x18c>
    1b2c:	e0200001 	eor	r0, r0, r1
    1b30:	e2000102 	and	r0, r0, #-2147483648	@ 0x80000000
    1b34:	e380047f 	orr	r0, r0, #2130706432	@ 0x7f000000
    1b38:	e3800502 	orr	r0, r0, #8388608	@ 0x800000
    1b3c:	e12fff1e 	bx	lr
    1b40:	e380047f 	orr	r0, r0, #2130706432	@ 0x7f000000
    1b44:	e3800503 	orr	r0, r0, #12582912	@ 0xc00000
    1b48:	e12fff1e 	bx	lr

00001b4c <__aeabi_fdiv>:
    1b4c:	e3a0c0ff 	mov	ip, #255	@ 0xff
    1b50:	e01c2ba0 	ands	r2, ip, r0, lsr #23
    1b54:	101c3ba1 	andsne	r3, ip, r1, lsr #23
    1b58:	1132000c 	teqne	r2, ip
    1b5c:	1133000c 	teqne	r3, ip
    1b60:	0a00003a 	beq	1c50 <__aeabi_fdiv+0x104>
    1b64:	e0422003 	sub	r2, r2, r3
    1b68:	e020c001 	eor	ip, r0, r1
    1b6c:	e1b01481 	lsls	r1, r1, #9
    1b70:	e1a00480 	lsl	r0, r0, #9
    1b74:	0a00001c 	beq	1bec <__aeabi_fdiv+0xa0>
    1b78:	e3a03201 	mov	r3, #268435456	@ 0x10000000
    1b7c:	e1831221 	orr	r1, r3, r1, lsr #4
    1b80:	e1833220 	orr	r3, r3, r0, lsr #4
    1b84:	e20c0102 	and	r0, ip, #-2147483648	@ 0x80000000
    1b88:	e1530001 	cmp	r3, r1
    1b8c:	31a03083 	lslcc	r3, r3, #1
    1b90:	e2a2207d 	adc	r2, r2, #125	@ 0x7d
    1b94:	e3a0c502 	mov	ip, #8388608	@ 0x800000
    1b98:	e1530001 	cmp	r3, r1
    1b9c:	20433001 	subcs	r3, r3, r1
    1ba0:	2180000c 	orrcs	r0, r0, ip
    1ba4:	e15300a1 	cmp	r3, r1, lsr #1
    1ba8:	204330a1 	subcs	r3, r3, r1, lsr #1
    1bac:	218000ac 	orrcs	r0, r0, ip, lsr #1
    1bb0:	e1530121 	cmp	r3, r1, lsr #2
    1bb4:	20433121 	subcs	r3, r3, r1, lsr #2
    1bb8:	2180012c 	orrcs	r0, r0, ip, lsr #2
    1bbc:	e15301a1 	cmp	r3, r1, lsr #3
    1bc0:	204331a1 	subcs	r3, r3, r1, lsr #3
    1bc4:	218001ac 	orrcs	r0, r0, ip, lsr #3
    1bc8:	e1b03203 	lsls	r3, r3, #4
    1bcc:	11b0c22c 	lsrsne	ip, ip, #4
    1bd0:	1afffff0 	bne	1b98 <__aeabi_fdiv+0x4c>
    1bd4:	e35200fd 	cmp	r2, #253	@ 0xfd
    1bd8:	8affff9d 	bhi	1a54 <__aeabi_fmul+0xa0>
    1bdc:	e1530001 	cmp	r3, r1
    1be0:	e0a00b82 	adc	r0, r0, r2, lsl #23
    1be4:	03c00001 	biceq	r0, r0, #1
    1be8:	e12fff1e 	bx	lr
    1bec:	e20cc102 	and	ip, ip, #-2147483648	@ 0x80000000
    1bf0:	e18c04a0 	orr	r0, ip, r0, lsr #9
    1bf4:	e292207f 	adds	r2, r2, #127	@ 0x7f
    1bf8:	c27230ff 	rsbsgt	r3, r2, #255	@ 0xff
    1bfc:	c1800b82 	orrgt	r0, r0, r2, lsl #23
    1c00:	c12fff1e 	bxgt	lr
    1c04:	e3800502 	orr	r0, r0, #8388608	@ 0x800000
    1c08:	e3a03000 	mov	r3, #0
    1c0c:	e2522001 	subs	r2, r2, #1
    1c10:	eaffff8f 	b	1a54 <__aeabi_fmul+0xa0>
    1c14:	e3320000 	teq	r2, #0
    1c18:	e200c102 	and	ip, r0, #-2147483648	@ 0x80000000
    1c1c:	01a00080 	lsleq	r0, r0, #1
    1c20:	03100502 	tsteq	r0, #8388608	@ 0x800000
    1c24:	02422001 	subeq	r2, r2, #1
    1c28:	0afffffb 	beq	1c1c <__aeabi_fdiv+0xd0>
    1c2c:	e180000c 	orr	r0, r0, ip
    1c30:	e3330000 	teq	r3, #0
    1c34:	e201c102 	and	ip, r1, #-2147483648	@ 0x80000000
    1c38:	01a01081 	lsleq	r1, r1, #1
    1c3c:	03110502 	tsteq	r1, #8388608	@ 0x800000
    1c40:	02433001 	subeq	r3, r3, #1
    1c44:	0afffffb 	beq	1c38 <__aeabi_fdiv+0xec>
    1c48:	e181100c 	orr	r1, r1, ip
    1c4c:	eaffffc4 	b	1b64 <__aeabi_fdiv+0x18>
    1c50:	e00c3ba1 	and	r3, ip, r1, lsr #23
    1c54:	e132000c 	teq	r2, ip
    1c58:	1a000005 	bne	1c74 <__aeabi_fdiv+0x128>
    1c5c:	e1b02480 	lsls	r2, r0, #9
    1c60:	1affffb6 	bne	1b40 <__aeabi_fmul+0x18c>
    1c64:	e133000c 	teq	r3, ip
    1c68:	1affffaf 	bne	1b2c <__aeabi_fmul+0x178>
    1c6c:	e1a00001 	mov	r0, r1
    1c70:	eaffffb2 	b	1b40 <__aeabi_fmul+0x18c>
    1c74:	e133000c 	teq	r3, ip
    1c78:	1a000003 	bne	1c8c <__aeabi_fdiv+0x140>
    1c7c:	e1b03481 	lsls	r3, r1, #9
    1c80:	0affff97 	beq	1ae4 <__aeabi_fmul+0x130>
    1c84:	e1a00001 	mov	r0, r1
    1c88:	eaffffac 	b	1b40 <__aeabi_fmul+0x18c>
    1c8c:	e3d0c102 	bics	ip, r0, #-2147483648	@ 0x80000000
    1c90:	13d1c102 	bicsne	ip, r1, #-2147483648	@ 0x80000000
    1c94:	1affffde 	bne	1c14 <__aeabi_fdiv+0xc8>
    1c98:	e3d02102 	bics	r2, r0, #-2147483648	@ 0x80000000
    1c9c:	1affffa2 	bne	1b2c <__aeabi_fmul+0x178>
    1ca0:	e3d13102 	bics	r3, r1, #-2147483648	@ 0x80000000
    1ca4:	1affff8e 	bne	1ae4 <__aeabi_fmul+0x130>
    1ca8:	eaffffa4 	b	1b40 <__aeabi_fmul+0x18c>
