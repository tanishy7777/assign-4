
_test:     file format elf32-littlearm


Disassembly of section .text:

00000000 <main>:
       0:	e92d4810 	push	{r4, fp, lr}
       4:	e28db008 	add	fp, sp, #8
       8:	e24dde53 	sub	sp, sp, #1328	@ 0x530
       c:	e24dd004 	sub	sp, sp, #4
      10:	e50b0528 	str	r0, [fp, #-1320]	@ 0xfffffad8
      14:	e50b152c 	str	r1, [fp, #-1324]	@ 0xfffffad4
      18:	eb0001df 	bl	79c <fork>
      1c:	e50b0014 	str	r0, [fp, #-20]	@ 0xffffffec
      20:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
      24:	e3530000 	cmp	r3, #0
      28:	1a000005 	bne	44 <main+0x44>
      2c:	e59f1264 	ldr	r1, [pc, #612]	@ 298 <main+0x298>
      30:	e3a00001 	mov	r0, #1
      34:	eb000315 	bl	c90 <printf>
      38:	eb0001e9 	bl	7e4 <wait>
      3c:	e1a00000 	nop			@ (mov r0, r0)
      40:	eafffffd 	b	3c <main+0x3c>
      44:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
      48:	e3530000 	cmp	r3, #0
      4c:	aa000003 	bge	60 <main+0x60>
      50:	e59f1244 	ldr	r1, [pc, #580]	@ 29c <main+0x29c>
      54:	e3a00001 	mov	r0, #1
      58:	eb00030c 	bl	c90 <printf>
      5c:	ea000005 	b	78 <main+0x78>
      60:	e59f1238 	ldr	r1, [pc, #568]	@ 2a0 <main+0x2a0>
      64:	e3a00001 	mov	r0, #1
      68:	eb000308 	bl	c90 <printf>
      6c:	e51b1014 	ldr	r1, [fp, #-20]	@ 0xffffffec
      70:	e3a00010 	mov	r0, #16
      74:	eb000297 	bl	ad8 <setticket>
      78:	eb0001c7 	bl	79c <fork>
      7c:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
      80:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
      84:	e3530000 	cmp	r3, #0
      88:	1a000005 	bne	a4 <main+0xa4>
      8c:	e59f1210 	ldr	r1, [pc, #528]	@ 2a4 <main+0x2a4>
      90:	e3a00001 	mov	r0, #1
      94:	eb0002fd 	bl	c90 <printf>
      98:	eb0001d1 	bl	7e4 <wait>
      9c:	e1a00000 	nop			@ (mov r0, r0)
      a0:	eafffffd 	b	9c <main+0x9c>
      a4:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
      a8:	e3530000 	cmp	r3, #0
      ac:	aa000003 	bge	c0 <main+0xc0>
      b0:	e59f11e4 	ldr	r1, [pc, #484]	@ 29c <main+0x29c>
      b4:	e3a00001 	mov	r0, #1
      b8:	eb0002f4 	bl	c90 <printf>
      bc:	ea000005 	b	d8 <main+0xd8>
      c0:	e59f11e0 	ldr	r1, [pc, #480]	@ 2a8 <main+0x2a8>
      c4:	e3a00001 	mov	r0, #1
      c8:	eb0002f0 	bl	c90 <printf>
      cc:	e51b1018 	ldr	r1, [fp, #-24]	@ 0xffffffe8
      d0:	e3a00004 	mov	r0, #4
      d4:	eb00027f 	bl	ad8 <setticket>
      d8:	e3a00014 	mov	r0, #20
      dc:	eb000259 	bl	a48 <sleep>
      e0:	e24b3e51 	sub	r3, fp, #1296	@ 0x510
      e4:	e243300c 	sub	r3, r3, #12
      e8:	e2433008 	sub	r3, r3, #8
      ec:	e1a00003 	mov	r0, r3
      f0:	eb000281 	bl	afc <getpinfo>
      f4:	e1a03000 	mov	r3, r0
      f8:	e3530000 	cmp	r3, #0
      fc:	aa000003 	bge	110 <main+0x110>
     100:	e59f11a4 	ldr	r1, [pc, #420]	@ 2ac <main+0x2ac>
     104:	e3a00001 	mov	r0, #1
     108:	eb0002e0 	bl	c90 <printf>
     10c:	eb0001ab 	bl	7c0 <exit>
     110:	e59f1198 	ldr	r1, [pc, #408]	@ 2b0 <main+0x2b0>
     114:	e3a00001 	mov	r0, #1
     118:	eb0002dc 	bl	c90 <printf>
     11c:	e3a03000 	mov	r3, #0
     120:	e50b301c 	str	r3, [fp, #-28]	@ 0xffffffe4
     124:	e3a03000 	mov	r3, #0
     128:	e50b3020 	str	r3, [fp, #-32]	@ 0xffffffe0
     12c:	e59f1180 	ldr	r1, [pc, #384]	@ 2b4 <main+0x2b4>
     130:	e3a00001 	mov	r0, #1
     134:	eb0002d5 	bl	c90 <printf>
     138:	e3a03000 	mov	r3, #0
     13c:	e50b3010 	str	r3, [fp, #-16]
     140:	ea000030 	b	208 <main+0x208>
     144:	e51b3010 	ldr	r3, [fp, #-16]
     148:	e1a03103 	lsl	r3, r3, #2
     14c:	e243300c 	sub	r3, r3, #12
     150:	e083300b 	add	r3, r3, fp
     154:	e5133518 	ldr	r3, [r3, #-1304]	@ 0xfffffae8
     158:	e3530000 	cmp	r3, #0
     15c:	0a000025 	beq	1f8 <main+0x1f8>
     160:	e51b3010 	ldr	r3, [fp, #-16]
     164:	e1a03103 	lsl	r3, r3, #2
     168:	e243300c 	sub	r3, r3, #12
     16c:	e083300b 	add	r3, r3, fp
     170:	e5130518 	ldr	r0, [r3, #-1304]	@ 0xfffffae8
     174:	e51b3010 	ldr	r3, [fp, #-16]
     178:	e2833040 	add	r3, r3, #64	@ 0x40
     17c:	e1a03103 	lsl	r3, r3, #2
     180:	e243300c 	sub	r3, r3, #12
     184:	e083300b 	add	r3, r3, fp
     188:	e513c518 	ldr	ip, [r3, #-1304]	@ 0xfffffae8
     18c:	e51b3010 	ldr	r3, [fp, #-16]
     190:	e2833080 	add	r3, r3, #128	@ 0x80
     194:	e1a03103 	lsl	r3, r3, #2
     198:	e243300c 	sub	r3, r3, #12
     19c:	e083300b 	add	r3, r3, fp
     1a0:	e5132518 	ldr	r2, [r3, #-1304]	@ 0xfffffae8
     1a4:	e51b3010 	ldr	r3, [fp, #-16]
     1a8:	e28330c0 	add	r3, r3, #192	@ 0xc0
     1ac:	e1a03103 	lsl	r3, r3, #2
     1b0:	e243300c 	sub	r3, r3, #12
     1b4:	e083300b 	add	r3, r3, fp
     1b8:	e5131518 	ldr	r1, [r3, #-1304]	@ 0xfffffae8
     1bc:	e51b3010 	ldr	r3, [fp, #-16]
     1c0:	e2833c01 	add	r3, r3, #256	@ 0x100
     1c4:	e1a03103 	lsl	r3, r3, #2
     1c8:	e243300c 	sub	r3, r3, #12
     1cc:	e083300b 	add	r3, r3, fp
     1d0:	e5133518 	ldr	r3, [r3, #-1304]	@ 0xfffffae8
     1d4:	e58d3008 	str	r3, [sp, #8]
     1d8:	e58d1004 	str	r1, [sp, #4]
     1dc:	e58d2000 	str	r2, [sp]
     1e0:	e1a0300c 	mov	r3, ip
     1e4:	e1a02000 	mov	r2, r0
     1e8:	e59f10c8 	ldr	r1, [pc, #200]	@ 2b8 <main+0x2b8>
     1ec:	e3a00001 	mov	r0, #1
     1f0:	eb0002a6 	bl	c90 <printf>
     1f4:	ea000000 	b	1fc <main+0x1fc>
     1f8:	e1a00000 	nop			@ (mov r0, r0)
     1fc:	e51b3010 	ldr	r3, [fp, #-16]
     200:	e2833001 	add	r3, r3, #1
     204:	e50b3010 	str	r3, [fp, #-16]
     208:	e51b3010 	ldr	r3, [fp, #-16]
     20c:	e353003f 	cmp	r3, #63	@ 0x3f
     210:	daffffcb 	ble	144 <main+0x144>
     214:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     218:	e3530000 	cmp	r3, #0
     21c:	da000012 	ble	26c <main+0x26c>
     220:	e51b0020 	ldr	r0, [fp, #-32]	@ 0xffffffe0
     224:	eb0005c5 	bl	1940 <__aeabi_i2f>
     228:	e1a04000 	mov	r4, r0
     22c:	e51b001c 	ldr	r0, [fp, #-28]	@ 0xffffffe4
     230:	eb0005c2 	bl	1940 <__aeabi_i2f>
     234:	e1a03000 	mov	r3, r0
     238:	e1a01003 	mov	r1, r3
     23c:	e1a00004 	mov	r0, r4
     240:	eb00065b 	bl	1bb4 <__aeabi_fdiv>
     244:	e1a03000 	mov	r3, r0
     248:	e50b3024 	str	r3, [fp, #-36]	@ 0xffffffdc
     24c:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     250:	eb000517 	bl	16b4 <__aeabi_f2d>
     254:	e1a02000 	mov	r2, r0
     258:	e1a03001 	mov	r3, r1
     25c:	e59f1058 	ldr	r1, [pc, #88]	@ 2bc <main+0x2bc>
     260:	e3a00001 	mov	r0, #1
     264:	eb000289 	bl	c90 <printf>
     268:	ea000002 	b	278 <main+0x278>
     26c:	e59f104c 	ldr	r1, [pc, #76]	@ 2c0 <main+0x2c0>
     270:	e3a00001 	mov	r0, #1
     274:	eb000285 	bl	c90 <printf>
     278:	eb000204 	bl	a90 <disproc>
     27c:	e51b0014 	ldr	r0, [fp, #-20]	@ 0xffffffec
     280:	eb000184 	bl	898 <kill>
     284:	e51b0018 	ldr	r0, [fp, #-24]	@ 0xffffffe8
     288:	eb000182 	bl	898 <kill>
     28c:	eb000154 	bl	7e4 <wait>
     290:	eb000153 	bl	7e4 <wait>
     294:	eb000149 	bl	7c0 <exit>
     298:	00001d14 	.word	0x00001d14
     29c:	00001d20 	.word	0x00001d20
     2a0:	00001d30 	.word	0x00001d30
     2a4:	00001d3c 	.word	0x00001d3c
     2a8:	00001d48 	.word	0x00001d48
     2ac:	00001d54 	.word	0x00001d54
     2b0:	00001d68 	.word	0x00001d68
     2b4:	00001d7c 	.word	0x00001d7c
     2b8:	00001da8 	.word	0x00001da8
     2bc:	00001dbc 	.word	0x00001dbc
     2c0:	00001de8 	.word	0x00001de8

000002c4 <strcpy>:
     2c4:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     2c8:	e28db000 	add	fp, sp, #0
     2cc:	e24dd014 	sub	sp, sp, #20
     2d0:	e50b0010 	str	r0, [fp, #-16]
     2d4:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
     2d8:	e51b3010 	ldr	r3, [fp, #-16]
     2dc:	e50b3008 	str	r3, [fp, #-8]
     2e0:	e1a00000 	nop			@ (mov r0, r0)
     2e4:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
     2e8:	e2823001 	add	r3, r2, #1
     2ec:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     2f0:	e51b3010 	ldr	r3, [fp, #-16]
     2f4:	e2831001 	add	r1, r3, #1
     2f8:	e50b1010 	str	r1, [fp, #-16]
     2fc:	e5d22000 	ldrb	r2, [r2]
     300:	e5c32000 	strb	r2, [r3]
     304:	e5d33000 	ldrb	r3, [r3]
     308:	e3530000 	cmp	r3, #0
     30c:	1afffff4 	bne	2e4 <strcpy+0x20>
     310:	e51b3008 	ldr	r3, [fp, #-8]
     314:	e1a00003 	mov	r0, r3
     318:	e28bd000 	add	sp, fp, #0
     31c:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     320:	e12fff1e 	bx	lr

00000324 <strcmp>:
     324:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     328:	e28db000 	add	fp, sp, #0
     32c:	e24dd00c 	sub	sp, sp, #12
     330:	e50b0008 	str	r0, [fp, #-8]
     334:	e50b100c 	str	r1, [fp, #-12]
     338:	ea000005 	b	354 <strcmp+0x30>
     33c:	e51b3008 	ldr	r3, [fp, #-8]
     340:	e2833001 	add	r3, r3, #1
     344:	e50b3008 	str	r3, [fp, #-8]
     348:	e51b300c 	ldr	r3, [fp, #-12]
     34c:	e2833001 	add	r3, r3, #1
     350:	e50b300c 	str	r3, [fp, #-12]
     354:	e51b3008 	ldr	r3, [fp, #-8]
     358:	e5d33000 	ldrb	r3, [r3]
     35c:	e3530000 	cmp	r3, #0
     360:	0a000005 	beq	37c <strcmp+0x58>
     364:	e51b3008 	ldr	r3, [fp, #-8]
     368:	e5d32000 	ldrb	r2, [r3]
     36c:	e51b300c 	ldr	r3, [fp, #-12]
     370:	e5d33000 	ldrb	r3, [r3]
     374:	e1520003 	cmp	r2, r3
     378:	0affffef 	beq	33c <strcmp+0x18>
     37c:	e51b3008 	ldr	r3, [fp, #-8]
     380:	e5d33000 	ldrb	r3, [r3]
     384:	e1a02003 	mov	r2, r3
     388:	e51b300c 	ldr	r3, [fp, #-12]
     38c:	e5d33000 	ldrb	r3, [r3]
     390:	e0423003 	sub	r3, r2, r3
     394:	e1a00003 	mov	r0, r3
     398:	e28bd000 	add	sp, fp, #0
     39c:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     3a0:	e12fff1e 	bx	lr

000003a4 <strlen>:
     3a4:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     3a8:	e28db000 	add	fp, sp, #0
     3ac:	e24dd014 	sub	sp, sp, #20
     3b0:	e50b0010 	str	r0, [fp, #-16]
     3b4:	e3a03000 	mov	r3, #0
     3b8:	e50b3008 	str	r3, [fp, #-8]
     3bc:	ea000002 	b	3cc <strlen+0x28>
     3c0:	e51b3008 	ldr	r3, [fp, #-8]
     3c4:	e2833001 	add	r3, r3, #1
     3c8:	e50b3008 	str	r3, [fp, #-8]
     3cc:	e51b3008 	ldr	r3, [fp, #-8]
     3d0:	e51b2010 	ldr	r2, [fp, #-16]
     3d4:	e0823003 	add	r3, r2, r3
     3d8:	e5d33000 	ldrb	r3, [r3]
     3dc:	e3530000 	cmp	r3, #0
     3e0:	1afffff6 	bne	3c0 <strlen+0x1c>
     3e4:	e51b3008 	ldr	r3, [fp, #-8]
     3e8:	e1a00003 	mov	r0, r3
     3ec:	e28bd000 	add	sp, fp, #0
     3f0:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     3f4:	e12fff1e 	bx	lr

000003f8 <memset>:
     3f8:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     3fc:	e28db000 	add	fp, sp, #0
     400:	e24dd024 	sub	sp, sp, #36	@ 0x24
     404:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
     408:	e50b101c 	str	r1, [fp, #-28]	@ 0xffffffe4
     40c:	e50b2020 	str	r2, [fp, #-32]	@ 0xffffffe0
     410:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     414:	e50b3008 	str	r3, [fp, #-8]
     418:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     41c:	e54b300d 	strb	r3, [fp, #-13]
     420:	e55b200d 	ldrb	r2, [fp, #-13]
     424:	e1a03002 	mov	r3, r2
     428:	e1a03403 	lsl	r3, r3, #8
     42c:	e0833002 	add	r3, r3, r2
     430:	e1a03803 	lsl	r3, r3, #16
     434:	e1a02003 	mov	r2, r3
     438:	e55b300d 	ldrb	r3, [fp, #-13]
     43c:	e1a03403 	lsl	r3, r3, #8
     440:	e1822003 	orr	r2, r2, r3
     444:	e55b300d 	ldrb	r3, [fp, #-13]
     448:	e1823003 	orr	r3, r2, r3
     44c:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     450:	ea000008 	b	478 <memset+0x80>
     454:	e51b3008 	ldr	r3, [fp, #-8]
     458:	e55b200d 	ldrb	r2, [fp, #-13]
     45c:	e5c32000 	strb	r2, [r3]
     460:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     464:	e2433001 	sub	r3, r3, #1
     468:	e50b3020 	str	r3, [fp, #-32]	@ 0xffffffe0
     46c:	e51b3008 	ldr	r3, [fp, #-8]
     470:	e2833001 	add	r3, r3, #1
     474:	e50b3008 	str	r3, [fp, #-8]
     478:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     47c:	e3530000 	cmp	r3, #0
     480:	0a000003 	beq	494 <memset+0x9c>
     484:	e51b3008 	ldr	r3, [fp, #-8]
     488:	e2033003 	and	r3, r3, #3
     48c:	e3530000 	cmp	r3, #0
     490:	1affffef 	bne	454 <memset+0x5c>
     494:	e51b3008 	ldr	r3, [fp, #-8]
     498:	e50b300c 	str	r3, [fp, #-12]
     49c:	ea000008 	b	4c4 <memset+0xcc>
     4a0:	e51b300c 	ldr	r3, [fp, #-12]
     4a4:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
     4a8:	e5832000 	str	r2, [r3]
     4ac:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     4b0:	e2433004 	sub	r3, r3, #4
     4b4:	e50b3020 	str	r3, [fp, #-32]	@ 0xffffffe0
     4b8:	e51b300c 	ldr	r3, [fp, #-12]
     4bc:	e2833004 	add	r3, r3, #4
     4c0:	e50b300c 	str	r3, [fp, #-12]
     4c4:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     4c8:	e3530003 	cmp	r3, #3
     4cc:	8afffff3 	bhi	4a0 <memset+0xa8>
     4d0:	e51b300c 	ldr	r3, [fp, #-12]
     4d4:	e50b3008 	str	r3, [fp, #-8]
     4d8:	ea000008 	b	500 <memset+0x108>
     4dc:	e51b3008 	ldr	r3, [fp, #-8]
     4e0:	e55b200d 	ldrb	r2, [fp, #-13]
     4e4:	e5c32000 	strb	r2, [r3]
     4e8:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     4ec:	e2433001 	sub	r3, r3, #1
     4f0:	e50b3020 	str	r3, [fp, #-32]	@ 0xffffffe0
     4f4:	e51b3008 	ldr	r3, [fp, #-8]
     4f8:	e2833001 	add	r3, r3, #1
     4fc:	e50b3008 	str	r3, [fp, #-8]
     500:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     504:	e3530000 	cmp	r3, #0
     508:	1afffff3 	bne	4dc <memset+0xe4>
     50c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     510:	e1a00003 	mov	r0, r3
     514:	e28bd000 	add	sp, fp, #0
     518:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     51c:	e12fff1e 	bx	lr

00000520 <strchr>:
     520:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     524:	e28db000 	add	fp, sp, #0
     528:	e24dd00c 	sub	sp, sp, #12
     52c:	e50b0008 	str	r0, [fp, #-8]
     530:	e1a03001 	mov	r3, r1
     534:	e54b3009 	strb	r3, [fp, #-9]
     538:	ea000009 	b	564 <strchr+0x44>
     53c:	e51b3008 	ldr	r3, [fp, #-8]
     540:	e5d33000 	ldrb	r3, [r3]
     544:	e55b2009 	ldrb	r2, [fp, #-9]
     548:	e1520003 	cmp	r2, r3
     54c:	1a000001 	bne	558 <strchr+0x38>
     550:	e51b3008 	ldr	r3, [fp, #-8]
     554:	ea000007 	b	578 <strchr+0x58>
     558:	e51b3008 	ldr	r3, [fp, #-8]
     55c:	e2833001 	add	r3, r3, #1
     560:	e50b3008 	str	r3, [fp, #-8]
     564:	e51b3008 	ldr	r3, [fp, #-8]
     568:	e5d33000 	ldrb	r3, [r3]
     56c:	e3530000 	cmp	r3, #0
     570:	1afffff1 	bne	53c <strchr+0x1c>
     574:	e3a03000 	mov	r3, #0
     578:	e1a00003 	mov	r0, r3
     57c:	e28bd000 	add	sp, fp, #0
     580:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     584:	e12fff1e 	bx	lr

00000588 <gets>:
     588:	e92d4800 	push	{fp, lr}
     58c:	e28db004 	add	fp, sp, #4
     590:	e24dd018 	sub	sp, sp, #24
     594:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
     598:	e50b101c 	str	r1, [fp, #-28]	@ 0xffffffe4
     59c:	e3a03000 	mov	r3, #0
     5a0:	e50b3008 	str	r3, [fp, #-8]
     5a4:	ea000016 	b	604 <gets+0x7c>
     5a8:	e24b300d 	sub	r3, fp, #13
     5ac:	e3a02001 	mov	r2, #1
     5b0:	e1a01003 	mov	r1, r3
     5b4:	e3a00000 	mov	r0, #0
     5b8:	eb00009b 	bl	82c <read>
     5bc:	e50b000c 	str	r0, [fp, #-12]
     5c0:	e51b300c 	ldr	r3, [fp, #-12]
     5c4:	e3530000 	cmp	r3, #0
     5c8:	da000013 	ble	61c <gets+0x94>
     5cc:	e51b3008 	ldr	r3, [fp, #-8]
     5d0:	e2832001 	add	r2, r3, #1
     5d4:	e50b2008 	str	r2, [fp, #-8]
     5d8:	e1a02003 	mov	r2, r3
     5dc:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     5e0:	e0833002 	add	r3, r3, r2
     5e4:	e55b200d 	ldrb	r2, [fp, #-13]
     5e8:	e5c32000 	strb	r2, [r3]
     5ec:	e55b300d 	ldrb	r3, [fp, #-13]
     5f0:	e353000a 	cmp	r3, #10
     5f4:	0a000009 	beq	620 <gets+0x98>
     5f8:	e55b300d 	ldrb	r3, [fp, #-13]
     5fc:	e353000d 	cmp	r3, #13
     600:	0a000006 	beq	620 <gets+0x98>
     604:	e51b3008 	ldr	r3, [fp, #-8]
     608:	e2833001 	add	r3, r3, #1
     60c:	e51b201c 	ldr	r2, [fp, #-28]	@ 0xffffffe4
     610:	e1520003 	cmp	r2, r3
     614:	caffffe3 	bgt	5a8 <gets+0x20>
     618:	ea000000 	b	620 <gets+0x98>
     61c:	e1a00000 	nop			@ (mov r0, r0)
     620:	e51b3008 	ldr	r3, [fp, #-8]
     624:	e51b2018 	ldr	r2, [fp, #-24]	@ 0xffffffe8
     628:	e0823003 	add	r3, r2, r3
     62c:	e3a02000 	mov	r2, #0
     630:	e5c32000 	strb	r2, [r3]
     634:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     638:	e1a00003 	mov	r0, r3
     63c:	e24bd004 	sub	sp, fp, #4
     640:	e8bd8800 	pop	{fp, pc}

00000644 <stat>:
     644:	e92d4800 	push	{fp, lr}
     648:	e28db004 	add	fp, sp, #4
     64c:	e24dd010 	sub	sp, sp, #16
     650:	e50b0010 	str	r0, [fp, #-16]
     654:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
     658:	e3a01000 	mov	r1, #0
     65c:	e51b0010 	ldr	r0, [fp, #-16]
     660:	eb00009e 	bl	8e0 <open>
     664:	e50b0008 	str	r0, [fp, #-8]
     668:	e51b3008 	ldr	r3, [fp, #-8]
     66c:	e3530000 	cmp	r3, #0
     670:	aa000001 	bge	67c <stat+0x38>
     674:	e3e03000 	mvn	r3, #0
     678:	ea000006 	b	698 <stat+0x54>
     67c:	e51b1014 	ldr	r1, [fp, #-20]	@ 0xffffffec
     680:	e51b0008 	ldr	r0, [fp, #-8]
     684:	eb0000b0 	bl	94c <fstat>
     688:	e50b000c 	str	r0, [fp, #-12]
     68c:	e51b0008 	ldr	r0, [fp, #-8]
     690:	eb000077 	bl	874 <close>
     694:	e51b300c 	ldr	r3, [fp, #-12]
     698:	e1a00003 	mov	r0, r3
     69c:	e24bd004 	sub	sp, fp, #4
     6a0:	e8bd8800 	pop	{fp, pc}

000006a4 <atoi>:
     6a4:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     6a8:	e28db000 	add	fp, sp, #0
     6ac:	e24dd014 	sub	sp, sp, #20
     6b0:	e50b0010 	str	r0, [fp, #-16]
     6b4:	e3a03000 	mov	r3, #0
     6b8:	e50b3008 	str	r3, [fp, #-8]
     6bc:	ea00000c 	b	6f4 <atoi+0x50>
     6c0:	e51b2008 	ldr	r2, [fp, #-8]
     6c4:	e1a03002 	mov	r3, r2
     6c8:	e1a03103 	lsl	r3, r3, #2
     6cc:	e0833002 	add	r3, r3, r2
     6d0:	e1a03083 	lsl	r3, r3, #1
     6d4:	e1a01003 	mov	r1, r3
     6d8:	e51b3010 	ldr	r3, [fp, #-16]
     6dc:	e2832001 	add	r2, r3, #1
     6e0:	e50b2010 	str	r2, [fp, #-16]
     6e4:	e5d33000 	ldrb	r3, [r3]
     6e8:	e0813003 	add	r3, r1, r3
     6ec:	e2433030 	sub	r3, r3, #48	@ 0x30
     6f0:	e50b3008 	str	r3, [fp, #-8]
     6f4:	e51b3010 	ldr	r3, [fp, #-16]
     6f8:	e5d33000 	ldrb	r3, [r3]
     6fc:	e353002f 	cmp	r3, #47	@ 0x2f
     700:	9a000003 	bls	714 <atoi+0x70>
     704:	e51b3010 	ldr	r3, [fp, #-16]
     708:	e5d33000 	ldrb	r3, [r3]
     70c:	e3530039 	cmp	r3, #57	@ 0x39
     710:	9affffea 	bls	6c0 <atoi+0x1c>
     714:	e51b3008 	ldr	r3, [fp, #-8]
     718:	e1a00003 	mov	r0, r3
     71c:	e28bd000 	add	sp, fp, #0
     720:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     724:	e12fff1e 	bx	lr

00000728 <memmove>:
     728:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     72c:	e28db000 	add	fp, sp, #0
     730:	e24dd01c 	sub	sp, sp, #28
     734:	e50b0010 	str	r0, [fp, #-16]
     738:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
     73c:	e50b2018 	str	r2, [fp, #-24]	@ 0xffffffe8
     740:	e51b3010 	ldr	r3, [fp, #-16]
     744:	e50b3008 	str	r3, [fp, #-8]
     748:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
     74c:	e50b300c 	str	r3, [fp, #-12]
     750:	ea000007 	b	774 <memmove+0x4c>
     754:	e51b200c 	ldr	r2, [fp, #-12]
     758:	e2823001 	add	r3, r2, #1
     75c:	e50b300c 	str	r3, [fp, #-12]
     760:	e51b3008 	ldr	r3, [fp, #-8]
     764:	e2831001 	add	r1, r3, #1
     768:	e50b1008 	str	r1, [fp, #-8]
     76c:	e5d22000 	ldrb	r2, [r2]
     770:	e5c32000 	strb	r2, [r3]
     774:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     778:	e2432001 	sub	r2, r3, #1
     77c:	e50b2018 	str	r2, [fp, #-24]	@ 0xffffffe8
     780:	e3530000 	cmp	r3, #0
     784:	cafffff2 	bgt	754 <memmove+0x2c>
     788:	e51b3010 	ldr	r3, [fp, #-16]
     78c:	e1a00003 	mov	r0, r3
     790:	e28bd000 	add	sp, fp, #0
     794:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     798:	e12fff1e 	bx	lr

0000079c <fork>:
     79c:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     7a0:	e1a04003 	mov	r4, r3
     7a4:	e1a03002 	mov	r3, r2
     7a8:	e1a02001 	mov	r2, r1
     7ac:	e1a01000 	mov	r1, r0
     7b0:	e3a00001 	mov	r0, #1
     7b4:	ef000000 	svc	0x00000000
     7b8:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     7bc:	e12fff1e 	bx	lr

000007c0 <exit>:
     7c0:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     7c4:	e1a04003 	mov	r4, r3
     7c8:	e1a03002 	mov	r3, r2
     7cc:	e1a02001 	mov	r2, r1
     7d0:	e1a01000 	mov	r1, r0
     7d4:	e3a00002 	mov	r0, #2
     7d8:	ef000000 	svc	0x00000000
     7dc:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     7e0:	e12fff1e 	bx	lr

000007e4 <wait>:
     7e4:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     7e8:	e1a04003 	mov	r4, r3
     7ec:	e1a03002 	mov	r3, r2
     7f0:	e1a02001 	mov	r2, r1
     7f4:	e1a01000 	mov	r1, r0
     7f8:	e3a00003 	mov	r0, #3
     7fc:	ef000000 	svc	0x00000000
     800:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     804:	e12fff1e 	bx	lr

00000808 <pipe>:
     808:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     80c:	e1a04003 	mov	r4, r3
     810:	e1a03002 	mov	r3, r2
     814:	e1a02001 	mov	r2, r1
     818:	e1a01000 	mov	r1, r0
     81c:	e3a00004 	mov	r0, #4
     820:	ef000000 	svc	0x00000000
     824:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     828:	e12fff1e 	bx	lr

0000082c <read>:
     82c:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     830:	e1a04003 	mov	r4, r3
     834:	e1a03002 	mov	r3, r2
     838:	e1a02001 	mov	r2, r1
     83c:	e1a01000 	mov	r1, r0
     840:	e3a00005 	mov	r0, #5
     844:	ef000000 	svc	0x00000000
     848:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     84c:	e12fff1e 	bx	lr

00000850 <write>:
     850:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     854:	e1a04003 	mov	r4, r3
     858:	e1a03002 	mov	r3, r2
     85c:	e1a02001 	mov	r2, r1
     860:	e1a01000 	mov	r1, r0
     864:	e3a00010 	mov	r0, #16
     868:	ef000000 	svc	0x00000000
     86c:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     870:	e12fff1e 	bx	lr

00000874 <close>:
     874:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     878:	e1a04003 	mov	r4, r3
     87c:	e1a03002 	mov	r3, r2
     880:	e1a02001 	mov	r2, r1
     884:	e1a01000 	mov	r1, r0
     888:	e3a00015 	mov	r0, #21
     88c:	ef000000 	svc	0x00000000
     890:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     894:	e12fff1e 	bx	lr

00000898 <kill>:
     898:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     89c:	e1a04003 	mov	r4, r3
     8a0:	e1a03002 	mov	r3, r2
     8a4:	e1a02001 	mov	r2, r1
     8a8:	e1a01000 	mov	r1, r0
     8ac:	e3a00006 	mov	r0, #6
     8b0:	ef000000 	svc	0x00000000
     8b4:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     8b8:	e12fff1e 	bx	lr

000008bc <exec>:
     8bc:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     8c0:	e1a04003 	mov	r4, r3
     8c4:	e1a03002 	mov	r3, r2
     8c8:	e1a02001 	mov	r2, r1
     8cc:	e1a01000 	mov	r1, r0
     8d0:	e3a00007 	mov	r0, #7
     8d4:	ef000000 	svc	0x00000000
     8d8:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     8dc:	e12fff1e 	bx	lr

000008e0 <open>:
     8e0:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     8e4:	e1a04003 	mov	r4, r3
     8e8:	e1a03002 	mov	r3, r2
     8ec:	e1a02001 	mov	r2, r1
     8f0:	e1a01000 	mov	r1, r0
     8f4:	e3a0000f 	mov	r0, #15
     8f8:	ef000000 	svc	0x00000000
     8fc:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     900:	e12fff1e 	bx	lr

00000904 <mknod>:
     904:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     908:	e1a04003 	mov	r4, r3
     90c:	e1a03002 	mov	r3, r2
     910:	e1a02001 	mov	r2, r1
     914:	e1a01000 	mov	r1, r0
     918:	e3a00011 	mov	r0, #17
     91c:	ef000000 	svc	0x00000000
     920:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     924:	e12fff1e 	bx	lr

00000928 <unlink>:
     928:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     92c:	e1a04003 	mov	r4, r3
     930:	e1a03002 	mov	r3, r2
     934:	e1a02001 	mov	r2, r1
     938:	e1a01000 	mov	r1, r0
     93c:	e3a00012 	mov	r0, #18
     940:	ef000000 	svc	0x00000000
     944:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     948:	e12fff1e 	bx	lr

0000094c <fstat>:
     94c:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     950:	e1a04003 	mov	r4, r3
     954:	e1a03002 	mov	r3, r2
     958:	e1a02001 	mov	r2, r1
     95c:	e1a01000 	mov	r1, r0
     960:	e3a00008 	mov	r0, #8
     964:	ef000000 	svc	0x00000000
     968:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     96c:	e12fff1e 	bx	lr

00000970 <link>:
     970:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     974:	e1a04003 	mov	r4, r3
     978:	e1a03002 	mov	r3, r2
     97c:	e1a02001 	mov	r2, r1
     980:	e1a01000 	mov	r1, r0
     984:	e3a00013 	mov	r0, #19
     988:	ef000000 	svc	0x00000000
     98c:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     990:	e12fff1e 	bx	lr

00000994 <mkdir>:
     994:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     998:	e1a04003 	mov	r4, r3
     99c:	e1a03002 	mov	r3, r2
     9a0:	e1a02001 	mov	r2, r1
     9a4:	e1a01000 	mov	r1, r0
     9a8:	e3a00014 	mov	r0, #20
     9ac:	ef000000 	svc	0x00000000
     9b0:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     9b4:	e12fff1e 	bx	lr

000009b8 <chdir>:
     9b8:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     9bc:	e1a04003 	mov	r4, r3
     9c0:	e1a03002 	mov	r3, r2
     9c4:	e1a02001 	mov	r2, r1
     9c8:	e1a01000 	mov	r1, r0
     9cc:	e3a00009 	mov	r0, #9
     9d0:	ef000000 	svc	0x00000000
     9d4:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     9d8:	e12fff1e 	bx	lr

000009dc <dup>:
     9dc:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     9e0:	e1a04003 	mov	r4, r3
     9e4:	e1a03002 	mov	r3, r2
     9e8:	e1a02001 	mov	r2, r1
     9ec:	e1a01000 	mov	r1, r0
     9f0:	e3a0000a 	mov	r0, #10
     9f4:	ef000000 	svc	0x00000000
     9f8:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     9fc:	e12fff1e 	bx	lr

00000a00 <getpid>:
     a00:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     a04:	e1a04003 	mov	r4, r3
     a08:	e1a03002 	mov	r3, r2
     a0c:	e1a02001 	mov	r2, r1
     a10:	e1a01000 	mov	r1, r0
     a14:	e3a0000b 	mov	r0, #11
     a18:	ef000000 	svc	0x00000000
     a1c:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     a20:	e12fff1e 	bx	lr

00000a24 <sbrk>:
     a24:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     a28:	e1a04003 	mov	r4, r3
     a2c:	e1a03002 	mov	r3, r2
     a30:	e1a02001 	mov	r2, r1
     a34:	e1a01000 	mov	r1, r0
     a38:	e3a0000c 	mov	r0, #12
     a3c:	ef000000 	svc	0x00000000
     a40:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     a44:	e12fff1e 	bx	lr

00000a48 <sleep>:
     a48:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     a4c:	e1a04003 	mov	r4, r3
     a50:	e1a03002 	mov	r3, r2
     a54:	e1a02001 	mov	r2, r1
     a58:	e1a01000 	mov	r1, r0
     a5c:	e3a0000d 	mov	r0, #13
     a60:	ef000000 	svc	0x00000000
     a64:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     a68:	e12fff1e 	bx	lr

00000a6c <uptime>:
     a6c:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     a70:	e1a04003 	mov	r4, r3
     a74:	e1a03002 	mov	r3, r2
     a78:	e1a02001 	mov	r2, r1
     a7c:	e1a01000 	mov	r1, r0
     a80:	e3a0000e 	mov	r0, #14
     a84:	ef000000 	svc	0x00000000
     a88:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     a8c:	e12fff1e 	bx	lr

00000a90 <disproc>:
     a90:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     a94:	e1a04003 	mov	r4, r3
     a98:	e1a03002 	mov	r3, r2
     a9c:	e1a02001 	mov	r2, r1
     aa0:	e1a01000 	mov	r1, r0
     aa4:	e3a00016 	mov	r0, #22
     aa8:	ef000000 	svc	0x00000000
     aac:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     ab0:	e12fff1e 	bx	lr

00000ab4 <srand>:
     ab4:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     ab8:	e1a04003 	mov	r4, r3
     abc:	e1a03002 	mov	r3, r2
     ac0:	e1a02001 	mov	r2, r1
     ac4:	e1a01000 	mov	r1, r0
     ac8:	e3a00017 	mov	r0, #23
     acc:	ef000000 	svc	0x00000000
     ad0:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     ad4:	e12fff1e 	bx	lr

00000ad8 <setticket>:
     ad8:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     adc:	e1a04003 	mov	r4, r3
     ae0:	e1a03002 	mov	r3, r2
     ae4:	e1a02001 	mov	r2, r1
     ae8:	e1a01000 	mov	r1, r0
     aec:	e3a00018 	mov	r0, #24
     af0:	ef000000 	svc	0x00000000
     af4:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     af8:	e12fff1e 	bx	lr

00000afc <getpinfo>:
     afc:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     b00:	e1a04003 	mov	r4, r3
     b04:	e1a03002 	mov	r3, r2
     b08:	e1a02001 	mov	r2, r1
     b0c:	e1a01000 	mov	r1, r0
     b10:	e3a00019 	mov	r0, #25
     b14:	ef000000 	svc	0x00000000
     b18:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     b1c:	e12fff1e 	bx	lr

00000b20 <putc>:
     b20:	e92d4800 	push	{fp, lr}
     b24:	e28db004 	add	fp, sp, #4
     b28:	e24dd008 	sub	sp, sp, #8
     b2c:	e50b0008 	str	r0, [fp, #-8]
     b30:	e1a03001 	mov	r3, r1
     b34:	e54b3009 	strb	r3, [fp, #-9]
     b38:	e24b3009 	sub	r3, fp, #9
     b3c:	e3a02001 	mov	r2, #1
     b40:	e1a01003 	mov	r1, r3
     b44:	e51b0008 	ldr	r0, [fp, #-8]
     b48:	ebffff40 	bl	850 <write>
     b4c:	e1a00000 	nop			@ (mov r0, r0)
     b50:	e24bd004 	sub	sp, fp, #4
     b54:	e8bd8800 	pop	{fp, pc}

00000b58 <printint>:
     b58:	e92d4800 	push	{fp, lr}
     b5c:	e28db004 	add	fp, sp, #4
     b60:	e24dd030 	sub	sp, sp, #48	@ 0x30
     b64:	e50b0028 	str	r0, [fp, #-40]	@ 0xffffffd8
     b68:	e50b102c 	str	r1, [fp, #-44]	@ 0xffffffd4
     b6c:	e50b2030 	str	r2, [fp, #-48]	@ 0xffffffd0
     b70:	e50b3034 	str	r3, [fp, #-52]	@ 0xffffffcc
     b74:	e3a03000 	mov	r3, #0
     b78:	e50b300c 	str	r3, [fp, #-12]
     b7c:	e51b3034 	ldr	r3, [fp, #-52]	@ 0xffffffcc
     b80:	e3530000 	cmp	r3, #0
     b84:	0a000008 	beq	bac <printint+0x54>
     b88:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
     b8c:	e3530000 	cmp	r3, #0
     b90:	aa000005 	bge	bac <printint+0x54>
     b94:	e3a03001 	mov	r3, #1
     b98:	e50b300c 	str	r3, [fp, #-12]
     b9c:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
     ba0:	e2633000 	rsb	r3, r3, #0
     ba4:	e50b3010 	str	r3, [fp, #-16]
     ba8:	ea000001 	b	bb4 <printint+0x5c>
     bac:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
     bb0:	e50b3010 	str	r3, [fp, #-16]
     bb4:	e3a03000 	mov	r3, #0
     bb8:	e50b3008 	str	r3, [fp, #-8]
     bbc:	e51b2030 	ldr	r2, [fp, #-48]	@ 0xffffffd0
     bc0:	e51b3010 	ldr	r3, [fp, #-16]
     bc4:	e1a01002 	mov	r1, r2
     bc8:	e1a00003 	mov	r0, r3
     bcc:	eb0001d5 	bl	1328 <__aeabi_uidivmod>
     bd0:	e1a03001 	mov	r3, r1
     bd4:	e1a01003 	mov	r1, r3
     bd8:	e51b3008 	ldr	r3, [fp, #-8]
     bdc:	e2832001 	add	r2, r3, #1
     be0:	e50b2008 	str	r2, [fp, #-8]
     be4:	e59f20a0 	ldr	r2, [pc, #160]	@ c8c <printint+0x134>
     be8:	e7d22001 	ldrb	r2, [r2, r1]
     bec:	e2433004 	sub	r3, r3, #4
     bf0:	e083300b 	add	r3, r3, fp
     bf4:	e543201c 	strb	r2, [r3, #-28]	@ 0xffffffe4
     bf8:	e51b3030 	ldr	r3, [fp, #-48]	@ 0xffffffd0
     bfc:	e1a01003 	mov	r1, r3
     c00:	e51b0010 	ldr	r0, [fp, #-16]
     c04:	eb00018a 	bl	1234 <__udivsi3>
     c08:	e1a03000 	mov	r3, r0
     c0c:	e50b3010 	str	r3, [fp, #-16]
     c10:	e51b3010 	ldr	r3, [fp, #-16]
     c14:	e3530000 	cmp	r3, #0
     c18:	1affffe7 	bne	bbc <printint+0x64>
     c1c:	e51b300c 	ldr	r3, [fp, #-12]
     c20:	e3530000 	cmp	r3, #0
     c24:	0a00000e 	beq	c64 <printint+0x10c>
     c28:	e51b3008 	ldr	r3, [fp, #-8]
     c2c:	e2832001 	add	r2, r3, #1
     c30:	e50b2008 	str	r2, [fp, #-8]
     c34:	e2433004 	sub	r3, r3, #4
     c38:	e083300b 	add	r3, r3, fp
     c3c:	e3a0202d 	mov	r2, #45	@ 0x2d
     c40:	e543201c 	strb	r2, [r3, #-28]	@ 0xffffffe4
     c44:	ea000006 	b	c64 <printint+0x10c>
     c48:	e24b2020 	sub	r2, fp, #32
     c4c:	e51b3008 	ldr	r3, [fp, #-8]
     c50:	e0823003 	add	r3, r2, r3
     c54:	e5d33000 	ldrb	r3, [r3]
     c58:	e1a01003 	mov	r1, r3
     c5c:	e51b0028 	ldr	r0, [fp, #-40]	@ 0xffffffd8
     c60:	ebffffae 	bl	b20 <putc>
     c64:	e51b3008 	ldr	r3, [fp, #-8]
     c68:	e2433001 	sub	r3, r3, #1
     c6c:	e50b3008 	str	r3, [fp, #-8]
     c70:	e51b3008 	ldr	r3, [fp, #-8]
     c74:	e3530000 	cmp	r3, #0
     c78:	aafffff2 	bge	c48 <printint+0xf0>
     c7c:	e1a00000 	nop			@ (mov r0, r0)
     c80:	e1a00000 	nop			@ (mov r0, r0)
     c84:	e24bd004 	sub	sp, fp, #4
     c88:	e8bd8800 	pop	{fp, pc}
     c8c:	00001e14 	.word	0x00001e14

00000c90 <printf>:
     c90:	e92d000e 	push	{r1, r2, r3}
     c94:	e92d4800 	push	{fp, lr}
     c98:	e28db004 	add	fp, sp, #4
     c9c:	e24dd024 	sub	sp, sp, #36	@ 0x24
     ca0:	e50b0024 	str	r0, [fp, #-36]	@ 0xffffffdc
     ca4:	e3a03000 	mov	r3, #0
     ca8:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     cac:	e28b3008 	add	r3, fp, #8
     cb0:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     cb4:	e3a03000 	mov	r3, #0
     cb8:	e50b3010 	str	r3, [fp, #-16]
     cbc:	ea000074 	b	e94 <printf+0x204>
     cc0:	e59b2004 	ldr	r2, [fp, #4]
     cc4:	e51b3010 	ldr	r3, [fp, #-16]
     cc8:	e0823003 	add	r3, r2, r3
     ccc:	e5d33000 	ldrb	r3, [r3]
     cd0:	e50b301c 	str	r3, [fp, #-28]	@ 0xffffffe4
     cd4:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
     cd8:	e3530000 	cmp	r3, #0
     cdc:	1a00000b 	bne	d10 <printf+0x80>
     ce0:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     ce4:	e3530025 	cmp	r3, #37	@ 0x25
     ce8:	1a000002 	bne	cf8 <printf+0x68>
     cec:	e3a03025 	mov	r3, #37	@ 0x25
     cf0:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     cf4:	ea000063 	b	e88 <printf+0x1f8>
     cf8:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     cfc:	e6ef3073 	uxtb	r3, r3
     d00:	e1a01003 	mov	r1, r3
     d04:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     d08:	ebffff84 	bl	b20 <putc>
     d0c:	ea00005d 	b	e88 <printf+0x1f8>
     d10:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
     d14:	e3530025 	cmp	r3, #37	@ 0x25
     d18:	1a00005a 	bne	e88 <printf+0x1f8>
     d1c:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     d20:	e3530064 	cmp	r3, #100	@ 0x64
     d24:	1a00000a 	bne	d54 <printf+0xc4>
     d28:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     d2c:	e5933000 	ldr	r3, [r3]
     d30:	e1a01003 	mov	r1, r3
     d34:	e3a03001 	mov	r3, #1
     d38:	e3a0200a 	mov	r2, #10
     d3c:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     d40:	ebffff84 	bl	b58 <printint>
     d44:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     d48:	e2833004 	add	r3, r3, #4
     d4c:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     d50:	ea00004a 	b	e80 <printf+0x1f0>
     d54:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     d58:	e3530078 	cmp	r3, #120	@ 0x78
     d5c:	0a000002 	beq	d6c <printf+0xdc>
     d60:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     d64:	e3530070 	cmp	r3, #112	@ 0x70
     d68:	1a00000a 	bne	d98 <printf+0x108>
     d6c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     d70:	e5933000 	ldr	r3, [r3]
     d74:	e1a01003 	mov	r1, r3
     d78:	e3a03000 	mov	r3, #0
     d7c:	e3a02010 	mov	r2, #16
     d80:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     d84:	ebffff73 	bl	b58 <printint>
     d88:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     d8c:	e2833004 	add	r3, r3, #4
     d90:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     d94:	ea000039 	b	e80 <printf+0x1f0>
     d98:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     d9c:	e3530073 	cmp	r3, #115	@ 0x73
     da0:	1a000018 	bne	e08 <printf+0x178>
     da4:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     da8:	e5933000 	ldr	r3, [r3]
     dac:	e50b300c 	str	r3, [fp, #-12]
     db0:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     db4:	e2833004 	add	r3, r3, #4
     db8:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     dbc:	e51b300c 	ldr	r3, [fp, #-12]
     dc0:	e3530000 	cmp	r3, #0
     dc4:	1a00000a 	bne	df4 <printf+0x164>
     dc8:	e59f30f4 	ldr	r3, [pc, #244]	@ ec4 <printf+0x234>
     dcc:	e50b300c 	str	r3, [fp, #-12]
     dd0:	ea000007 	b	df4 <printf+0x164>
     dd4:	e51b300c 	ldr	r3, [fp, #-12]
     dd8:	e5d33000 	ldrb	r3, [r3]
     ddc:	e1a01003 	mov	r1, r3
     de0:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     de4:	ebffff4d 	bl	b20 <putc>
     de8:	e51b300c 	ldr	r3, [fp, #-12]
     dec:	e2833001 	add	r3, r3, #1
     df0:	e50b300c 	str	r3, [fp, #-12]
     df4:	e51b300c 	ldr	r3, [fp, #-12]
     df8:	e5d33000 	ldrb	r3, [r3]
     dfc:	e3530000 	cmp	r3, #0
     e00:	1afffff3 	bne	dd4 <printf+0x144>
     e04:	ea00001d 	b	e80 <printf+0x1f0>
     e08:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     e0c:	e3530063 	cmp	r3, #99	@ 0x63
     e10:	1a000009 	bne	e3c <printf+0x1ac>
     e14:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     e18:	e5933000 	ldr	r3, [r3]
     e1c:	e6ef3073 	uxtb	r3, r3
     e20:	e1a01003 	mov	r1, r3
     e24:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     e28:	ebffff3c 	bl	b20 <putc>
     e2c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     e30:	e2833004 	add	r3, r3, #4
     e34:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     e38:	ea000010 	b	e80 <printf+0x1f0>
     e3c:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     e40:	e3530025 	cmp	r3, #37	@ 0x25
     e44:	1a000005 	bne	e60 <printf+0x1d0>
     e48:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     e4c:	e6ef3073 	uxtb	r3, r3
     e50:	e1a01003 	mov	r1, r3
     e54:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     e58:	ebffff30 	bl	b20 <putc>
     e5c:	ea000007 	b	e80 <printf+0x1f0>
     e60:	e3a01025 	mov	r1, #37	@ 0x25
     e64:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     e68:	ebffff2c 	bl	b20 <putc>
     e6c:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     e70:	e6ef3073 	uxtb	r3, r3
     e74:	e1a01003 	mov	r1, r3
     e78:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     e7c:	ebffff27 	bl	b20 <putc>
     e80:	e3a03000 	mov	r3, #0
     e84:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     e88:	e51b3010 	ldr	r3, [fp, #-16]
     e8c:	e2833001 	add	r3, r3, #1
     e90:	e50b3010 	str	r3, [fp, #-16]
     e94:	e59b2004 	ldr	r2, [fp, #4]
     e98:	e51b3010 	ldr	r3, [fp, #-16]
     e9c:	e0823003 	add	r3, r2, r3
     ea0:	e5d33000 	ldrb	r3, [r3]
     ea4:	e3530000 	cmp	r3, #0
     ea8:	1affff84 	bne	cc0 <printf+0x30>
     eac:	e1a00000 	nop			@ (mov r0, r0)
     eb0:	e1a00000 	nop			@ (mov r0, r0)
     eb4:	e24bd004 	sub	sp, fp, #4
     eb8:	e8bd4800 	pop	{fp, lr}
     ebc:	e28dd00c 	add	sp, sp, #12
     ec0:	e12fff1e 	bx	lr
     ec4:	00001e0c 	.word	0x00001e0c

00000ec8 <free>:
     ec8:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     ecc:	e28db000 	add	fp, sp, #0
     ed0:	e24dd014 	sub	sp, sp, #20
     ed4:	e50b0010 	str	r0, [fp, #-16]
     ed8:	e51b3010 	ldr	r3, [fp, #-16]
     edc:	e2433008 	sub	r3, r3, #8
     ee0:	e50b300c 	str	r3, [fp, #-12]
     ee4:	e59f3154 	ldr	r3, [pc, #340]	@ 1040 <free+0x178>
     ee8:	e5933000 	ldr	r3, [r3]
     eec:	e50b3008 	str	r3, [fp, #-8]
     ef0:	ea000010 	b	f38 <free+0x70>
     ef4:	e51b3008 	ldr	r3, [fp, #-8]
     ef8:	e5933000 	ldr	r3, [r3]
     efc:	e51b2008 	ldr	r2, [fp, #-8]
     f00:	e1520003 	cmp	r2, r3
     f04:	3a000008 	bcc	f2c <free+0x64>
     f08:	e51b200c 	ldr	r2, [fp, #-12]
     f0c:	e51b3008 	ldr	r3, [fp, #-8]
     f10:	e1520003 	cmp	r2, r3
     f14:	8a000010 	bhi	f5c <free+0x94>
     f18:	e51b3008 	ldr	r3, [fp, #-8]
     f1c:	e5933000 	ldr	r3, [r3]
     f20:	e51b200c 	ldr	r2, [fp, #-12]
     f24:	e1520003 	cmp	r2, r3
     f28:	3a00000b 	bcc	f5c <free+0x94>
     f2c:	e51b3008 	ldr	r3, [fp, #-8]
     f30:	e5933000 	ldr	r3, [r3]
     f34:	e50b3008 	str	r3, [fp, #-8]
     f38:	e51b200c 	ldr	r2, [fp, #-12]
     f3c:	e51b3008 	ldr	r3, [fp, #-8]
     f40:	e1520003 	cmp	r2, r3
     f44:	9affffea 	bls	ef4 <free+0x2c>
     f48:	e51b3008 	ldr	r3, [fp, #-8]
     f4c:	e5933000 	ldr	r3, [r3]
     f50:	e51b200c 	ldr	r2, [fp, #-12]
     f54:	e1520003 	cmp	r2, r3
     f58:	2affffe5 	bcs	ef4 <free+0x2c>
     f5c:	e51b300c 	ldr	r3, [fp, #-12]
     f60:	e5933004 	ldr	r3, [r3, #4]
     f64:	e1a03183 	lsl	r3, r3, #3
     f68:	e51b200c 	ldr	r2, [fp, #-12]
     f6c:	e0822003 	add	r2, r2, r3
     f70:	e51b3008 	ldr	r3, [fp, #-8]
     f74:	e5933000 	ldr	r3, [r3]
     f78:	e1520003 	cmp	r2, r3
     f7c:	1a00000d 	bne	fb8 <free+0xf0>
     f80:	e51b300c 	ldr	r3, [fp, #-12]
     f84:	e5932004 	ldr	r2, [r3, #4]
     f88:	e51b3008 	ldr	r3, [fp, #-8]
     f8c:	e5933000 	ldr	r3, [r3]
     f90:	e5933004 	ldr	r3, [r3, #4]
     f94:	e0822003 	add	r2, r2, r3
     f98:	e51b300c 	ldr	r3, [fp, #-12]
     f9c:	e5832004 	str	r2, [r3, #4]
     fa0:	e51b3008 	ldr	r3, [fp, #-8]
     fa4:	e5933000 	ldr	r3, [r3]
     fa8:	e5932000 	ldr	r2, [r3]
     fac:	e51b300c 	ldr	r3, [fp, #-12]
     fb0:	e5832000 	str	r2, [r3]
     fb4:	ea000003 	b	fc8 <free+0x100>
     fb8:	e51b3008 	ldr	r3, [fp, #-8]
     fbc:	e5932000 	ldr	r2, [r3]
     fc0:	e51b300c 	ldr	r3, [fp, #-12]
     fc4:	e5832000 	str	r2, [r3]
     fc8:	e51b3008 	ldr	r3, [fp, #-8]
     fcc:	e5933004 	ldr	r3, [r3, #4]
     fd0:	e1a03183 	lsl	r3, r3, #3
     fd4:	e51b2008 	ldr	r2, [fp, #-8]
     fd8:	e0823003 	add	r3, r2, r3
     fdc:	e51b200c 	ldr	r2, [fp, #-12]
     fe0:	e1520003 	cmp	r2, r3
     fe4:	1a00000b 	bne	1018 <free+0x150>
     fe8:	e51b3008 	ldr	r3, [fp, #-8]
     fec:	e5932004 	ldr	r2, [r3, #4]
     ff0:	e51b300c 	ldr	r3, [fp, #-12]
     ff4:	e5933004 	ldr	r3, [r3, #4]
     ff8:	e0822003 	add	r2, r2, r3
     ffc:	e51b3008 	ldr	r3, [fp, #-8]
    1000:	e5832004 	str	r2, [r3, #4]
    1004:	e51b300c 	ldr	r3, [fp, #-12]
    1008:	e5932000 	ldr	r2, [r3]
    100c:	e51b3008 	ldr	r3, [fp, #-8]
    1010:	e5832000 	str	r2, [r3]
    1014:	ea000002 	b	1024 <free+0x15c>
    1018:	e51b3008 	ldr	r3, [fp, #-8]
    101c:	e51b200c 	ldr	r2, [fp, #-12]
    1020:	e5832000 	str	r2, [r3]
    1024:	e59f2014 	ldr	r2, [pc, #20]	@ 1040 <free+0x178>
    1028:	e51b3008 	ldr	r3, [fp, #-8]
    102c:	e5823000 	str	r3, [r2]
    1030:	e1a00000 	nop			@ (mov r0, r0)
    1034:	e28bd000 	add	sp, fp, #0
    1038:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
    103c:	e12fff1e 	bx	lr
    1040:	00001e30 	.word	0x00001e30

00001044 <morecore>:
    1044:	e92d4800 	push	{fp, lr}
    1048:	e28db004 	add	fp, sp, #4
    104c:	e24dd010 	sub	sp, sp, #16
    1050:	e50b0010 	str	r0, [fp, #-16]
    1054:	e51b3010 	ldr	r3, [fp, #-16]
    1058:	e3530a01 	cmp	r3, #4096	@ 0x1000
    105c:	2a000001 	bcs	1068 <morecore+0x24>
    1060:	e3a03a01 	mov	r3, #4096	@ 0x1000
    1064:	e50b3010 	str	r3, [fp, #-16]
    1068:	e51b3010 	ldr	r3, [fp, #-16]
    106c:	e1a03183 	lsl	r3, r3, #3
    1070:	e1a00003 	mov	r0, r3
    1074:	ebfffe6a 	bl	a24 <sbrk>
    1078:	e50b0008 	str	r0, [fp, #-8]
    107c:	e51b3008 	ldr	r3, [fp, #-8]
    1080:	e3730001 	cmn	r3, #1
    1084:	1a000001 	bne	1090 <morecore+0x4c>
    1088:	e3a03000 	mov	r3, #0
    108c:	ea00000a 	b	10bc <morecore+0x78>
    1090:	e51b3008 	ldr	r3, [fp, #-8]
    1094:	e50b300c 	str	r3, [fp, #-12]
    1098:	e51b300c 	ldr	r3, [fp, #-12]
    109c:	e51b2010 	ldr	r2, [fp, #-16]
    10a0:	e5832004 	str	r2, [r3, #4]
    10a4:	e51b300c 	ldr	r3, [fp, #-12]
    10a8:	e2833008 	add	r3, r3, #8
    10ac:	e1a00003 	mov	r0, r3
    10b0:	ebffff84 	bl	ec8 <free>
    10b4:	e59f300c 	ldr	r3, [pc, #12]	@ 10c8 <morecore+0x84>
    10b8:	e5933000 	ldr	r3, [r3]
    10bc:	e1a00003 	mov	r0, r3
    10c0:	e24bd004 	sub	sp, fp, #4
    10c4:	e8bd8800 	pop	{fp, pc}
    10c8:	00001e30 	.word	0x00001e30

000010cc <malloc>:
    10cc:	e92d4800 	push	{fp, lr}
    10d0:	e28db004 	add	fp, sp, #4
    10d4:	e24dd018 	sub	sp, sp, #24
    10d8:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
    10dc:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
    10e0:	e2833007 	add	r3, r3, #7
    10e4:	e1a031a3 	lsr	r3, r3, #3
    10e8:	e2833001 	add	r3, r3, #1
    10ec:	e50b3010 	str	r3, [fp, #-16]
    10f0:	e59f3134 	ldr	r3, [pc, #308]	@ 122c <malloc+0x160>
    10f4:	e5933000 	ldr	r3, [r3]
    10f8:	e50b300c 	str	r3, [fp, #-12]
    10fc:	e51b300c 	ldr	r3, [fp, #-12]
    1100:	e3530000 	cmp	r3, #0
    1104:	1a00000b 	bne	1138 <malloc+0x6c>
    1108:	e59f3120 	ldr	r3, [pc, #288]	@ 1230 <malloc+0x164>
    110c:	e50b300c 	str	r3, [fp, #-12]
    1110:	e59f2114 	ldr	r2, [pc, #276]	@ 122c <malloc+0x160>
    1114:	e51b300c 	ldr	r3, [fp, #-12]
    1118:	e5823000 	str	r3, [r2]
    111c:	e59f3108 	ldr	r3, [pc, #264]	@ 122c <malloc+0x160>
    1120:	e5933000 	ldr	r3, [r3]
    1124:	e59f2104 	ldr	r2, [pc, #260]	@ 1230 <malloc+0x164>
    1128:	e5823000 	str	r3, [r2]
    112c:	e59f30fc 	ldr	r3, [pc, #252]	@ 1230 <malloc+0x164>
    1130:	e3a02000 	mov	r2, #0
    1134:	e5832004 	str	r2, [r3, #4]
    1138:	e51b300c 	ldr	r3, [fp, #-12]
    113c:	e5933000 	ldr	r3, [r3]
    1140:	e50b3008 	str	r3, [fp, #-8]
    1144:	e51b3008 	ldr	r3, [fp, #-8]
    1148:	e5933004 	ldr	r3, [r3, #4]
    114c:	e51b2010 	ldr	r2, [fp, #-16]
    1150:	e1520003 	cmp	r2, r3
    1154:	8a00001e 	bhi	11d4 <malloc+0x108>
    1158:	e51b3008 	ldr	r3, [fp, #-8]
    115c:	e5933004 	ldr	r3, [r3, #4]
    1160:	e51b2010 	ldr	r2, [fp, #-16]
    1164:	e1520003 	cmp	r2, r3
    1168:	1a000004 	bne	1180 <malloc+0xb4>
    116c:	e51b3008 	ldr	r3, [fp, #-8]
    1170:	e5932000 	ldr	r2, [r3]
    1174:	e51b300c 	ldr	r3, [fp, #-12]
    1178:	e5832000 	str	r2, [r3]
    117c:	ea00000e 	b	11bc <malloc+0xf0>
    1180:	e51b3008 	ldr	r3, [fp, #-8]
    1184:	e5932004 	ldr	r2, [r3, #4]
    1188:	e51b3010 	ldr	r3, [fp, #-16]
    118c:	e0422003 	sub	r2, r2, r3
    1190:	e51b3008 	ldr	r3, [fp, #-8]
    1194:	e5832004 	str	r2, [r3, #4]
    1198:	e51b3008 	ldr	r3, [fp, #-8]
    119c:	e5933004 	ldr	r3, [r3, #4]
    11a0:	e1a03183 	lsl	r3, r3, #3
    11a4:	e51b2008 	ldr	r2, [fp, #-8]
    11a8:	e0823003 	add	r3, r2, r3
    11ac:	e50b3008 	str	r3, [fp, #-8]
    11b0:	e51b3008 	ldr	r3, [fp, #-8]
    11b4:	e51b2010 	ldr	r2, [fp, #-16]
    11b8:	e5832004 	str	r2, [r3, #4]
    11bc:	e59f2068 	ldr	r2, [pc, #104]	@ 122c <malloc+0x160>
    11c0:	e51b300c 	ldr	r3, [fp, #-12]
    11c4:	e5823000 	str	r3, [r2]
    11c8:	e51b3008 	ldr	r3, [fp, #-8]
    11cc:	e2833008 	add	r3, r3, #8
    11d0:	ea000012 	b	1220 <malloc+0x154>
    11d4:	e59f3050 	ldr	r3, [pc, #80]	@ 122c <malloc+0x160>
    11d8:	e5933000 	ldr	r3, [r3]
    11dc:	e51b2008 	ldr	r2, [fp, #-8]
    11e0:	e1520003 	cmp	r2, r3
    11e4:	1a000007 	bne	1208 <malloc+0x13c>
    11e8:	e51b0010 	ldr	r0, [fp, #-16]
    11ec:	ebffff94 	bl	1044 <morecore>
    11f0:	e50b0008 	str	r0, [fp, #-8]
    11f4:	e51b3008 	ldr	r3, [fp, #-8]
    11f8:	e3530000 	cmp	r3, #0
    11fc:	1a000001 	bne	1208 <malloc+0x13c>
    1200:	e3a03000 	mov	r3, #0
    1204:	ea000005 	b	1220 <malloc+0x154>
    1208:	e51b3008 	ldr	r3, [fp, #-8]
    120c:	e50b300c 	str	r3, [fp, #-12]
    1210:	e51b3008 	ldr	r3, [fp, #-8]
    1214:	e5933000 	ldr	r3, [r3]
    1218:	e50b3008 	str	r3, [fp, #-8]
    121c:	eaffffc8 	b	1144 <malloc+0x78>
    1220:	e1a00003 	mov	r0, r3
    1224:	e24bd004 	sub	sp, fp, #4
    1228:	e8bd8800 	pop	{fp, pc}
    122c:	00001e30 	.word	0x00001e30
    1230:	00001e28 	.word	0x00001e28

00001234 <__udivsi3>:
    1234:	e2512001 	subs	r2, r1, #1
    1238:	012fff1e 	bxeq	lr
    123c:	3a000036 	bcc	131c <__udivsi3+0xe8>
    1240:	e1500001 	cmp	r0, r1
    1244:	9a000022 	bls	12d4 <__udivsi3+0xa0>
    1248:	e1110002 	tst	r1, r2
    124c:	0a000023 	beq	12e0 <__udivsi3+0xac>
    1250:	e311020e 	tst	r1, #-536870912	@ 0xe0000000
    1254:	01a01181 	lsleq	r1, r1, #3
    1258:	03a03008 	moveq	r3, #8
    125c:	13a03001 	movne	r3, #1
    1260:	e3510201 	cmp	r1, #268435456	@ 0x10000000
    1264:	31510000 	cmpcc	r1, r0
    1268:	31a01201 	lslcc	r1, r1, #4
    126c:	31a03203 	lslcc	r3, r3, #4
    1270:	3afffffa 	bcc	1260 <__udivsi3+0x2c>
    1274:	e3510102 	cmp	r1, #-2147483648	@ 0x80000000
    1278:	31510000 	cmpcc	r1, r0
    127c:	31a01081 	lslcc	r1, r1, #1
    1280:	31a03083 	lslcc	r3, r3, #1
    1284:	3afffffa 	bcc	1274 <__udivsi3+0x40>
    1288:	e3a02000 	mov	r2, #0
    128c:	e1500001 	cmp	r0, r1
    1290:	20400001 	subcs	r0, r0, r1
    1294:	21822003 	orrcs	r2, r2, r3
    1298:	e15000a1 	cmp	r0, r1, lsr #1
    129c:	204000a1 	subcs	r0, r0, r1, lsr #1
    12a0:	218220a3 	orrcs	r2, r2, r3, lsr #1
    12a4:	e1500121 	cmp	r0, r1, lsr #2
    12a8:	20400121 	subcs	r0, r0, r1, lsr #2
    12ac:	21822123 	orrcs	r2, r2, r3, lsr #2
    12b0:	e15001a1 	cmp	r0, r1, lsr #3
    12b4:	204001a1 	subcs	r0, r0, r1, lsr #3
    12b8:	218221a3 	orrcs	r2, r2, r3, lsr #3
    12bc:	e3500000 	cmp	r0, #0
    12c0:	11b03223 	lsrsne	r3, r3, #4
    12c4:	11a01221 	lsrne	r1, r1, #4
    12c8:	1affffef 	bne	128c <__udivsi3+0x58>
    12cc:	e1a00002 	mov	r0, r2
    12d0:	e12fff1e 	bx	lr
    12d4:	03a00001 	moveq	r0, #1
    12d8:	13a00000 	movne	r0, #0
    12dc:	e12fff1e 	bx	lr
    12e0:	e3510801 	cmp	r1, #65536	@ 0x10000
    12e4:	21a01821 	lsrcs	r1, r1, #16
    12e8:	23a02010 	movcs	r2, #16
    12ec:	33a02000 	movcc	r2, #0
    12f0:	e3510c01 	cmp	r1, #256	@ 0x100
    12f4:	21a01421 	lsrcs	r1, r1, #8
    12f8:	22822008 	addcs	r2, r2, #8
    12fc:	e3510010 	cmp	r1, #16
    1300:	21a01221 	lsrcs	r1, r1, #4
    1304:	22822004 	addcs	r2, r2, #4
    1308:	e3510004 	cmp	r1, #4
    130c:	82822003 	addhi	r2, r2, #3
    1310:	908220a1 	addls	r2, r2, r1, lsr #1
    1314:	e1a00230 	lsr	r0, r0, r2
    1318:	e12fff1e 	bx	lr
    131c:	e3500000 	cmp	r0, #0
    1320:	13e00000 	mvnne	r0, #0
    1324:	ea000007 	b	1348 <__aeabi_idiv0>

00001328 <__aeabi_uidivmod>:
    1328:	e3510000 	cmp	r1, #0
    132c:	0afffffa 	beq	131c <__udivsi3+0xe8>
    1330:	e92d4003 	push	{r0, r1, lr}
    1334:	ebffffbe 	bl	1234 <__udivsi3>
    1338:	e8bd4006 	pop	{r1, r2, lr}
    133c:	e0030092 	mul	r3, r2, r0
    1340:	e0411003 	sub	r1, r1, r3
    1344:	e12fff1e 	bx	lr

00001348 <__aeabi_idiv0>:
    1348:	e12fff1e 	bx	lr

0000134c <__aeabi_drsub>:
    134c:	e2211102 	eor	r1, r1, #-2147483648	@ 0x80000000
    1350:	ea000000 	b	1358 <__adddf3>

00001354 <__aeabi_dsub>:
    1354:	e2233102 	eor	r3, r3, #-2147483648	@ 0x80000000

00001358 <__adddf3>:
    1358:	e92d4030 	push	{r4, r5, lr}
    135c:	e1a04081 	lsl	r4, r1, #1
    1360:	e1a05083 	lsl	r5, r3, #1
    1364:	e1340005 	teq	r4, r5
    1368:	01300002 	teqeq	r0, r2
    136c:	1194c000 	orrsne	ip, r4, r0
    1370:	1195c002 	orrsne	ip, r5, r2
    1374:	11f0cac4 	mvnsne	ip, r4, asr #21
    1378:	11f0cac5 	mvnsne	ip, r5, asr #21
    137c:	0a00008c 	beq	15b4 <__adddf3+0x25c>
    1380:	e1a04aa4 	lsr	r4, r4, #21
    1384:	e0745aa5 	rsbs	r5, r4, r5, lsr #21
    1388:	b2655000 	rsblt	r5, r5, #0
    138c:	da000006 	ble	13ac <__adddf3+0x54>
    1390:	e0844005 	add	r4, r4, r5
    1394:	e0202002 	eor	r2, r0, r2
    1398:	e0213003 	eor	r3, r1, r3
    139c:	e0220000 	eor	r0, r2, r0
    13a0:	e0231001 	eor	r1, r3, r1
    13a4:	e0202002 	eor	r2, r0, r2
    13a8:	e0213003 	eor	r3, r1, r3
    13ac:	e3550036 	cmp	r5, #54	@ 0x36
    13b0:	88bd4030 	pophi	{r4, r5, lr}
    13b4:	812fff1e 	bxhi	lr
    13b8:	e3110102 	tst	r1, #-2147483648	@ 0x80000000
    13bc:	e1a01601 	lsl	r1, r1, #12
    13c0:	e3a0c601 	mov	ip, #1048576	@ 0x100000
    13c4:	e18c1621 	orr	r1, ip, r1, lsr #12
    13c8:	0a000001 	beq	13d4 <__adddf3+0x7c>
    13cc:	e2700000 	rsbs	r0, r0, #0
    13d0:	e2e11000 	rsc	r1, r1, #0
    13d4:	e3130102 	tst	r3, #-2147483648	@ 0x80000000
    13d8:	e1a03603 	lsl	r3, r3, #12
    13dc:	e18c3623 	orr	r3, ip, r3, lsr #12
    13e0:	0a000001 	beq	13ec <__adddf3+0x94>
    13e4:	e2722000 	rsbs	r2, r2, #0
    13e8:	e2e33000 	rsc	r3, r3, #0
    13ec:	e1340005 	teq	r4, r5
    13f0:	0a000069 	beq	159c <__adddf3+0x244>
    13f4:	e2444001 	sub	r4, r4, #1
    13f8:	e275e020 	rsbs	lr, r5, #32
    13fc:	ba000005 	blt	1418 <__adddf3+0xc0>
    1400:	e1a0ce12 	lsl	ip, r2, lr
    1404:	e0900532 	adds	r0, r0, r2, lsr r5
    1408:	e2a11000 	adc	r1, r1, #0
    140c:	e0900e13 	adds	r0, r0, r3, lsl lr
    1410:	e0b11553 	adcs	r1, r1, r3, asr r5
    1414:	ea000006 	b	1434 <__adddf3+0xdc>
    1418:	e2455020 	sub	r5, r5, #32
    141c:	e28ee020 	add	lr, lr, #32
    1420:	e3520001 	cmp	r2, #1
    1424:	e1a0ce13 	lsl	ip, r3, lr
    1428:	238cc002 	orrcs	ip, ip, #2
    142c:	e0900553 	adds	r0, r0, r3, asr r5
    1430:	e0b11fc3 	adcs	r1, r1, r3, asr #31
    1434:	e2015102 	and	r5, r1, #-2147483648	@ 0x80000000
    1438:	5a000002 	bpl	1448 <__adddf3+0xf0>
    143c:	e27cc000 	rsbs	ip, ip, #0
    1440:	e2f00000 	rscs	r0, r0, #0
    1444:	e2e11000 	rsc	r1, r1, #0
    1448:	e3510601 	cmp	r1, #1048576	@ 0x100000
    144c:	3a00000f 	bcc	1490 <__adddf3+0x138>
    1450:	e3510602 	cmp	r1, #2097152	@ 0x200000
    1454:	3a000006 	bcc	1474 <__adddf3+0x11c>
    1458:	e1b010a1 	lsrs	r1, r1, #1
    145c:	e1b00060 	rrxs	r0, r0
    1460:	e1a0c06c 	rrx	ip, ip
    1464:	e2844001 	add	r4, r4, #1
    1468:	e1a02a84 	lsl	r2, r4, #21
    146c:	e3720501 	cmn	r2, #4194304	@ 0x400000
    1470:	2a00006b 	bcs	1624 <__adddf3+0x2cc>
    1474:	e35c0102 	cmp	ip, #-2147483648	@ 0x80000000
    1478:	01b0c0a0 	lsrseq	ip, r0, #1
    147c:	e2b00000 	adcs	r0, r0, #0
    1480:	e0a11a04 	adc	r1, r1, r4, lsl #20
    1484:	e1811005 	orr	r1, r1, r5
    1488:	e8bd4030 	pop	{r4, r5, lr}
    148c:	e12fff1e 	bx	lr
    1490:	e1b0c08c 	lsls	ip, ip, #1
    1494:	e0b00000 	adcs	r0, r0, r0
    1498:	e0a11001 	adc	r1, r1, r1
    149c:	e2544001 	subs	r4, r4, #1
    14a0:	23510601 	cmpcs	r1, #1048576	@ 0x100000
    14a4:	2afffff2 	bcs	1474 <__adddf3+0x11c>
    14a8:	e3310000 	teq	r1, #0
    14ac:	13a03014 	movne	r3, #20
    14b0:	03a03034 	moveq	r3, #52	@ 0x34
    14b4:	01a01000 	moveq	r1, r0
    14b8:	03a00000 	moveq	r0, #0
    14bc:	e1a02001 	mov	r2, r1
    14c0:	e3520801 	cmp	r2, #65536	@ 0x10000
    14c4:	21a02822 	lsrcs	r2, r2, #16
    14c8:	22433010 	subcs	r3, r3, #16
    14cc:	e3520c01 	cmp	r2, #256	@ 0x100
    14d0:	21a02422 	lsrcs	r2, r2, #8
    14d4:	22433008 	subcs	r3, r3, #8
    14d8:	e3520010 	cmp	r2, #16
    14dc:	21a02222 	lsrcs	r2, r2, #4
    14e0:	22433004 	subcs	r3, r3, #4
    14e4:	e3520004 	cmp	r2, #4
    14e8:	22433002 	subcs	r3, r3, #2
    14ec:	304330a2 	subcc	r3, r3, r2, lsr #1
    14f0:	e04331a2 	sub	r3, r3, r2, lsr #3
    14f4:	e2532020 	subs	r2, r3, #32
    14f8:	aa000007 	bge	151c <__adddf3+0x1c4>
    14fc:	e292200c 	adds	r2, r2, #12
    1500:	da000004 	ble	1518 <__adddf3+0x1c0>
    1504:	e282c014 	add	ip, r2, #20
    1508:	e262200c 	rsb	r2, r2, #12
    150c:	e1a00c11 	lsl	r0, r1, ip
    1510:	e1a01231 	lsr	r1, r1, r2
    1514:	ea000004 	b	152c <__adddf3+0x1d4>
    1518:	e2822014 	add	r2, r2, #20
    151c:	d262c020 	rsble	ip, r2, #32
    1520:	e1a01211 	lsl	r1, r1, r2
    1524:	d1811c30 	orrle	r1, r1, r0, lsr ip
    1528:	d1a00210 	lslle	r0, r0, r2
    152c:	e0544003 	subs	r4, r4, r3
    1530:	a0811a04 	addge	r1, r1, r4, lsl #20
    1534:	a1811005 	orrge	r1, r1, r5
    1538:	a8bd4030 	popge	{r4, r5, lr}
    153c:	a12fff1e 	bxge	lr
    1540:	e1e04004 	mvn	r4, r4
    1544:	e254401f 	subs	r4, r4, #31
    1548:	aa00000f 	bge	158c <__adddf3+0x234>
    154c:	e294400c 	adds	r4, r4, #12
    1550:	ca000006 	bgt	1570 <__adddf3+0x218>
    1554:	e2844014 	add	r4, r4, #20
    1558:	e2642020 	rsb	r2, r4, #32
    155c:	e1a00430 	lsr	r0, r0, r4
    1560:	e1800211 	orr	r0, r0, r1, lsl r2
    1564:	e1851431 	orr	r1, r5, r1, lsr r4
    1568:	e8bd4030 	pop	{r4, r5, lr}
    156c:	e12fff1e 	bx	lr
    1570:	e264400c 	rsb	r4, r4, #12
    1574:	e2642020 	rsb	r2, r4, #32
    1578:	e1a00230 	lsr	r0, r0, r2
    157c:	e1800411 	orr	r0, r0, r1, lsl r4
    1580:	e1a01005 	mov	r1, r5
    1584:	e8bd4030 	pop	{r4, r5, lr}
    1588:	e12fff1e 	bx	lr
    158c:	e1a00431 	lsr	r0, r1, r4
    1590:	e1a01005 	mov	r1, r5
    1594:	e8bd4030 	pop	{r4, r5, lr}
    1598:	e12fff1e 	bx	lr
    159c:	e3340000 	teq	r4, #0
    15a0:	e2233601 	eor	r3, r3, #1048576	@ 0x100000
    15a4:	02211601 	eoreq	r1, r1, #1048576	@ 0x100000
    15a8:	02844001 	addeq	r4, r4, #1
    15ac:	12455001 	subne	r5, r5, #1
    15b0:	eaffff8f 	b	13f4 <__adddf3+0x9c>
    15b4:	e1f0cac4 	mvns	ip, r4, asr #21
    15b8:	11f0cac5 	mvnsne	ip, r5, asr #21
    15bc:	0a00001d 	beq	1638 <__adddf3+0x2e0>
    15c0:	e1340005 	teq	r4, r5
    15c4:	01300002 	teqeq	r0, r2
    15c8:	0a000004 	beq	15e0 <__adddf3+0x288>
    15cc:	e194c000 	orrs	ip, r4, r0
    15d0:	01a01003 	moveq	r1, r3
    15d4:	01a00002 	moveq	r0, r2
    15d8:	e8bd4030 	pop	{r4, r5, lr}
    15dc:	e12fff1e 	bx	lr
    15e0:	e1310003 	teq	r1, r3
    15e4:	13a01000 	movne	r1, #0
    15e8:	13a00000 	movne	r0, #0
    15ec:	18bd4030 	popne	{r4, r5, lr}
    15f0:	112fff1e 	bxne	lr
    15f4:	e1b0caa4 	lsrs	ip, r4, #21
    15f8:	1a000004 	bne	1610 <__adddf3+0x2b8>
    15fc:	e1b00080 	lsls	r0, r0, #1
    1600:	e0b11001 	adcs	r1, r1, r1
    1604:	23811102 	orrcs	r1, r1, #-2147483648	@ 0x80000000
    1608:	e8bd4030 	pop	{r4, r5, lr}
    160c:	e12fff1e 	bx	lr
    1610:	e2944501 	adds	r4, r4, #4194304	@ 0x400000
    1614:	32811601 	addcc	r1, r1, #1048576	@ 0x100000
    1618:	38bd4030 	popcc	{r4, r5, lr}
    161c:	312fff1e 	bxcc	lr
    1620:	e2015102 	and	r5, r1, #-2147483648	@ 0x80000000
    1624:	e385147f 	orr	r1, r5, #2130706432	@ 0x7f000000
    1628:	e381160f 	orr	r1, r1, #15728640	@ 0xf00000
    162c:	e3a00000 	mov	r0, #0
    1630:	e8bd4030 	pop	{r4, r5, lr}
    1634:	e12fff1e 	bx	lr
    1638:	e1f0cac4 	mvns	ip, r4, asr #21
    163c:	11a01003 	movne	r1, r3
    1640:	11a00002 	movne	r0, r2
    1644:	01f0cac5 	mvnseq	ip, r5, asr #21
    1648:	11a03001 	movne	r3, r1
    164c:	11a02000 	movne	r2, r0
    1650:	e1904601 	orrs	r4, r0, r1, lsl #12
    1654:	01925603 	orrseq	r5, r2, r3, lsl #12
    1658:	01310003 	teqeq	r1, r3
    165c:	13811702 	orrne	r1, r1, #524288	@ 0x80000
    1660:	e8bd4030 	pop	{r4, r5, lr}
    1664:	e12fff1e 	bx	lr

00001668 <__aeabi_ui2d>:
    1668:	e3300000 	teq	r0, #0
    166c:	03a01000 	moveq	r1, #0
    1670:	012fff1e 	bxeq	lr
    1674:	e92d4030 	push	{r4, r5, lr}
    1678:	e3a04b01 	mov	r4, #1024	@ 0x400
    167c:	e2844032 	add	r4, r4, #50	@ 0x32
    1680:	e3a05000 	mov	r5, #0
    1684:	e3a01000 	mov	r1, #0
    1688:	eaffff86 	b	14a8 <__adddf3+0x150>

0000168c <__aeabi_i2d>:
    168c:	e3300000 	teq	r0, #0
    1690:	03a01000 	moveq	r1, #0
    1694:	012fff1e 	bxeq	lr
    1698:	e92d4030 	push	{r4, r5, lr}
    169c:	e3a04b01 	mov	r4, #1024	@ 0x400
    16a0:	e2844032 	add	r4, r4, #50	@ 0x32
    16a4:	e2105102 	ands	r5, r0, #-2147483648	@ 0x80000000
    16a8:	42600000 	rsbmi	r0, r0, #0
    16ac:	e3a01000 	mov	r1, #0
    16b0:	eaffff7c 	b	14a8 <__adddf3+0x150>

000016b4 <__aeabi_f2d>:
    16b4:	e1b02080 	lsls	r2, r0, #1
    16b8:	e1a011c2 	asr	r1, r2, #3
    16bc:	e1a01061 	rrx	r1, r1
    16c0:	e1a00e02 	lsl	r0, r2, #28
    16c4:	121234ff 	andsne	r3, r2, #-16777216	@ 0xff000000
    16c8:	133304ff 	teqne	r3, #-16777216	@ 0xff000000
    16cc:	1221130e 	eorne	r1, r1, #939524096	@ 0x38000000
    16d0:	112fff1e 	bxne	lr
    16d4:	e3d224ff 	bics	r2, r2, #-16777216	@ 0xff000000
    16d8:	012fff1e 	bxeq	lr
    16dc:	e33304ff 	teq	r3, #-16777216	@ 0xff000000
    16e0:	03811702 	orreq	r1, r1, #524288	@ 0x80000
    16e4:	012fff1e 	bxeq	lr
    16e8:	e92d4030 	push	{r4, r5, lr}
    16ec:	e3a04d0e 	mov	r4, #896	@ 0x380
    16f0:	e2015102 	and	r5, r1, #-2147483648	@ 0x80000000
    16f4:	e3c11102 	bic	r1, r1, #-2147483648	@ 0x80000000
    16f8:	eaffff6a 	b	14a8 <__adddf3+0x150>

000016fc <__aeabi_ul2d>:
    16fc:	e1902001 	orrs	r2, r0, r1
    1700:	012fff1e 	bxeq	lr
    1704:	e92d4030 	push	{r4, r5, lr}
    1708:	e3a05000 	mov	r5, #0
    170c:	ea000006 	b	172c <__aeabi_l2d+0x1c>

00001710 <__aeabi_l2d>:
    1710:	e1902001 	orrs	r2, r0, r1
    1714:	012fff1e 	bxeq	lr
    1718:	e92d4030 	push	{r4, r5, lr}
    171c:	e2115102 	ands	r5, r1, #-2147483648	@ 0x80000000
    1720:	5a000001 	bpl	172c <__aeabi_l2d+0x1c>
    1724:	e2700000 	rsbs	r0, r0, #0
    1728:	e2e11000 	rsc	r1, r1, #0
    172c:	e3a04b01 	mov	r4, #1024	@ 0x400
    1730:	e2844032 	add	r4, r4, #50	@ 0x32
    1734:	e1b0cb21 	lsrs	ip, r1, #22
    1738:	0affff42 	beq	1448 <__adddf3+0xf0>
    173c:	e3a02003 	mov	r2, #3
    1740:	e1b0c1ac 	lsrs	ip, ip, #3
    1744:	12822003 	addne	r2, r2, #3
    1748:	e1b0c1ac 	lsrs	ip, ip, #3
    174c:	12822003 	addne	r2, r2, #3
    1750:	e08221ac 	add	r2, r2, ip, lsr #3
    1754:	e2623020 	rsb	r3, r2, #32
    1758:	e1a0c310 	lsl	ip, r0, r3
    175c:	e1a00230 	lsr	r0, r0, r2
    1760:	e1800311 	orr	r0, r0, r1, lsl r3
    1764:	e1a01231 	lsr	r1, r1, r2
    1768:	e0844002 	add	r4, r4, r2
    176c:	eaffff35 	b	1448 <__adddf3+0xf0>

00001770 <__aeabi_frsub>:
    1770:	e2200102 	eor	r0, r0, #-2147483648	@ 0x80000000
    1774:	ea000000 	b	177c <__addsf3>

00001778 <__aeabi_fsub>:
    1778:	e2211102 	eor	r1, r1, #-2147483648	@ 0x80000000

0000177c <__addsf3>:
    177c:	e1b02080 	lsls	r2, r0, #1
    1780:	11b03081 	lslsne	r3, r1, #1
    1784:	11320003 	teqne	r2, r3
    1788:	11f0cc42 	mvnsne	ip, r2, asr #24
    178c:	11f0cc43 	mvnsne	ip, r3, asr #24
    1790:	0a000047 	beq	18b4 <__addsf3+0x138>
    1794:	e1a02c22 	lsr	r2, r2, #24
    1798:	e0723c23 	rsbs	r3, r2, r3, lsr #24
    179c:	c0822003 	addgt	r2, r2, r3
    17a0:	c0201001 	eorgt	r1, r0, r1
    17a4:	c0210000 	eorgt	r0, r1, r0
    17a8:	c0201001 	eorgt	r1, r0, r1
    17ac:	b2633000 	rsblt	r3, r3, #0
    17b0:	e3530019 	cmp	r3, #25
    17b4:	812fff1e 	bxhi	lr
    17b8:	e3100102 	tst	r0, #-2147483648	@ 0x80000000
    17bc:	e3800502 	orr	r0, r0, #8388608	@ 0x800000
    17c0:	e3c004ff 	bic	r0, r0, #-16777216	@ 0xff000000
    17c4:	12600000 	rsbne	r0, r0, #0
    17c8:	e3110102 	tst	r1, #-2147483648	@ 0x80000000
    17cc:	e3811502 	orr	r1, r1, #8388608	@ 0x800000
    17d0:	e3c114ff 	bic	r1, r1, #-16777216	@ 0xff000000
    17d4:	12611000 	rsbne	r1, r1, #0
    17d8:	e1320003 	teq	r2, r3
    17dc:	0a00002e 	beq	189c <__addsf3+0x120>
    17e0:	e2422001 	sub	r2, r2, #1
    17e4:	e0900351 	adds	r0, r0, r1, asr r3
    17e8:	e2633020 	rsb	r3, r3, #32
    17ec:	e1a01311 	lsl	r1, r1, r3
    17f0:	e2003102 	and	r3, r0, #-2147483648	@ 0x80000000
    17f4:	5a000001 	bpl	1800 <__addsf3+0x84>
    17f8:	e2711000 	rsbs	r1, r1, #0
    17fc:	e2e00000 	rsc	r0, r0, #0
    1800:	e3500502 	cmp	r0, #8388608	@ 0x800000
    1804:	3a00000b 	bcc	1838 <__addsf3+0xbc>
    1808:	e3500401 	cmp	r0, #16777216	@ 0x1000000
    180c:	3a000004 	bcc	1824 <__addsf3+0xa8>
    1810:	e1b000a0 	lsrs	r0, r0, #1
    1814:	e1a01061 	rrx	r1, r1
    1818:	e2822001 	add	r2, r2, #1
    181c:	e35200fe 	cmp	r2, #254	@ 0xfe
    1820:	2a000038 	bcs	1908 <__addsf3+0x18c>
    1824:	e3510102 	cmp	r1, #-2147483648	@ 0x80000000
    1828:	e0a00b82 	adc	r0, r0, r2, lsl #23
    182c:	03c00001 	biceq	r0, r0, #1
    1830:	e1800003 	orr	r0, r0, r3
    1834:	e12fff1e 	bx	lr
    1838:	e1b01081 	lsls	r1, r1, #1
    183c:	e0a00000 	adc	r0, r0, r0
    1840:	e2522001 	subs	r2, r2, #1
    1844:	23500502 	cmpcs	r0, #8388608	@ 0x800000
    1848:	2afffff5 	bcs	1824 <__addsf3+0xa8>
    184c:	e1b0c620 	lsrs	ip, r0, #12
    1850:	01a00600 	lsleq	r0, r0, #12
    1854:	0242200c 	subeq	r2, r2, #12
    1858:	e31008ff 	tst	r0, #16711680	@ 0xff0000
    185c:	01a00400 	lsleq	r0, r0, #8
    1860:	02422008 	subeq	r2, r2, #8
    1864:	e310060f 	tst	r0, #15728640	@ 0xf00000
    1868:	01a00200 	lsleq	r0, r0, #4
    186c:	02422004 	subeq	r2, r2, #4
    1870:	e3100503 	tst	r0, #12582912	@ 0xc00000
    1874:	01a00100 	lsleq	r0, r0, #2
    1878:	02422002 	subeq	r2, r2, #2
    187c:	e3500502 	cmp	r0, #8388608	@ 0x800000
    1880:	31a00080 	lslcc	r0, r0, #1
    1884:	e2d22000 	sbcs	r2, r2, #0
    1888:	a0800b82 	addge	r0, r0, r2, lsl #23
    188c:	b2622000 	rsblt	r2, r2, #0
    1890:	a1800003 	orrge	r0, r0, r3
    1894:	b1830230 	orrlt	r0, r3, r0, lsr r2
    1898:	e12fff1e 	bx	lr
    189c:	e3320000 	teq	r2, #0
    18a0:	e2211502 	eor	r1, r1, #8388608	@ 0x800000
    18a4:	02200502 	eoreq	r0, r0, #8388608	@ 0x800000
    18a8:	02822001 	addeq	r2, r2, #1
    18ac:	12433001 	subne	r3, r3, #1
    18b0:	eaffffca 	b	17e0 <__addsf3+0x64>
    18b4:	e1a03081 	lsl	r3, r1, #1
    18b8:	e1f0cc42 	mvns	ip, r2, asr #24
    18bc:	11f0cc43 	mvnsne	ip, r3, asr #24
    18c0:	0a000013 	beq	1914 <__addsf3+0x198>
    18c4:	e1320003 	teq	r2, r3
    18c8:	0a000002 	beq	18d8 <__addsf3+0x15c>
    18cc:	e3320000 	teq	r2, #0
    18d0:	01a00001 	moveq	r0, r1
    18d4:	e12fff1e 	bx	lr
    18d8:	e1300001 	teq	r0, r1
    18dc:	13a00000 	movne	r0, #0
    18e0:	112fff1e 	bxne	lr
    18e4:	e31204ff 	tst	r2, #-16777216	@ 0xff000000
    18e8:	1a000002 	bne	18f8 <__addsf3+0x17c>
    18ec:	e1b00080 	lsls	r0, r0, #1
    18f0:	23800102 	orrcs	r0, r0, #-2147483648	@ 0x80000000
    18f4:	e12fff1e 	bx	lr
    18f8:	e2922402 	adds	r2, r2, #33554432	@ 0x2000000
    18fc:	32800502 	addcc	r0, r0, #8388608	@ 0x800000
    1900:	312fff1e 	bxcc	lr
    1904:	e2003102 	and	r3, r0, #-2147483648	@ 0x80000000
    1908:	e383047f 	orr	r0, r3, #2130706432	@ 0x7f000000
    190c:	e3800502 	orr	r0, r0, #8388608	@ 0x800000
    1910:	e12fff1e 	bx	lr
    1914:	e1f02c42 	mvns	r2, r2, asr #24
    1918:	11a00001 	movne	r0, r1
    191c:	01f03c43 	mvnseq	r3, r3, asr #24
    1920:	11a01000 	movne	r1, r0
    1924:	e1b02480 	lsls	r2, r0, #9
    1928:	01b03481 	lslseq	r3, r1, #9
    192c:	01300001 	teqeq	r0, r1
    1930:	13800501 	orrne	r0, r0, #4194304	@ 0x400000
    1934:	e12fff1e 	bx	lr

00001938 <__aeabi_ui2f>:
    1938:	e3a03000 	mov	r3, #0
    193c:	ea000001 	b	1948 <__aeabi_i2f+0x8>

00001940 <__aeabi_i2f>:
    1940:	e2103102 	ands	r3, r0, #-2147483648	@ 0x80000000
    1944:	42600000 	rsbmi	r0, r0, #0
    1948:	e1b0c000 	movs	ip, r0
    194c:	012fff1e 	bxeq	lr
    1950:	e383344b 	orr	r3, r3, #1258291200	@ 0x4b000000
    1954:	e1a01000 	mov	r1, r0
    1958:	e3a00000 	mov	r0, #0
    195c:	ea00000f 	b	19a0 <__aeabi_l2f+0x30>

00001960 <__aeabi_ul2f>:
    1960:	e1902001 	orrs	r2, r0, r1
    1964:	012fff1e 	bxeq	lr
    1968:	e3a03000 	mov	r3, #0
    196c:	ea000005 	b	1988 <__aeabi_l2f+0x18>

00001970 <__aeabi_l2f>:
    1970:	e1902001 	orrs	r2, r0, r1
    1974:	012fff1e 	bxeq	lr
    1978:	e2113102 	ands	r3, r1, #-2147483648	@ 0x80000000
    197c:	5a000001 	bpl	1988 <__aeabi_l2f+0x18>
    1980:	e2700000 	rsbs	r0, r0, #0
    1984:	e2e11000 	rsc	r1, r1, #0
    1988:	e1b0c001 	movs	ip, r1
    198c:	01a0c000 	moveq	ip, r0
    1990:	01a01000 	moveq	r1, r0
    1994:	03a00000 	moveq	r0, #0
    1998:	e383345b 	orr	r3, r3, #1526726656	@ 0x5b000000
    199c:	02433201 	subeq	r3, r3, #268435456	@ 0x10000000
    19a0:	e2433502 	sub	r3, r3, #8388608	@ 0x800000
    19a4:	e3a02017 	mov	r2, #23
    19a8:	e35c0801 	cmp	ip, #65536	@ 0x10000
    19ac:	21a0c82c 	lsrcs	ip, ip, #16
    19b0:	22422010 	subcs	r2, r2, #16
    19b4:	e35c0c01 	cmp	ip, #256	@ 0x100
    19b8:	21a0c42c 	lsrcs	ip, ip, #8
    19bc:	22422008 	subcs	r2, r2, #8
    19c0:	e35c0010 	cmp	ip, #16
    19c4:	21a0c22c 	lsrcs	ip, ip, #4
    19c8:	22422004 	subcs	r2, r2, #4
    19cc:	e35c0004 	cmp	ip, #4
    19d0:	22422002 	subcs	r2, r2, #2
    19d4:	304220ac 	subcc	r2, r2, ip, lsr #1
    19d8:	e05221ac 	subs	r2, r2, ip, lsr #3
    19dc:	e0433b82 	sub	r3, r3, r2, lsl #23
    19e0:	ba000006 	blt	1a00 <__aeabi_l2f+0x90>
    19e4:	e0833211 	add	r3, r3, r1, lsl r2
    19e8:	e1a0c210 	lsl	ip, r0, r2
    19ec:	e2622020 	rsb	r2, r2, #32
    19f0:	e35c0102 	cmp	ip, #-2147483648	@ 0x80000000
    19f4:	e0a30230 	adc	r0, r3, r0, lsr r2
    19f8:	03c00001 	biceq	r0, r0, #1
    19fc:	e12fff1e 	bx	lr
    1a00:	e2822020 	add	r2, r2, #32
    1a04:	e1a0c211 	lsl	ip, r1, r2
    1a08:	e2622020 	rsb	r2, r2, #32
    1a0c:	e190008c 	orrs	r0, r0, ip, lsl #1
    1a10:	e0a30231 	adc	r0, r3, r1, lsr r2
    1a14:	01c00fac 	biceq	r0, r0, ip, lsr #31
    1a18:	e12fff1e 	bx	lr

00001a1c <__aeabi_fmul>:
    1a1c:	e3a0c0ff 	mov	ip, #255	@ 0xff
    1a20:	e01c2ba0 	ands	r2, ip, r0, lsr #23
    1a24:	101c3ba1 	andsne	r3, ip, r1, lsr #23
    1a28:	1132000c 	teqne	r2, ip
    1a2c:	1133000c 	teqne	r3, ip
    1a30:	0a00003e 	beq	1b30 <__aeabi_fmul+0x114>
    1a34:	e0822003 	add	r2, r2, r3
    1a38:	e020c001 	eor	ip, r0, r1
    1a3c:	e1b00480 	lsls	r0, r0, #9
    1a40:	11b01481 	lslsne	r1, r1, #9
    1a44:	0a000010 	beq	1a8c <__aeabi_fmul+0x70>
    1a48:	e3a03302 	mov	r3, #134217728	@ 0x8000000
    1a4c:	e18302a0 	orr	r0, r3, r0, lsr #5
    1a50:	e18312a1 	orr	r1, r3, r1, lsr #5
    1a54:	e0813190 	umull	r3, r1, r0, r1
    1a58:	e20c0102 	and	r0, ip, #-2147483648	@ 0x80000000
    1a5c:	e3510502 	cmp	r1, #8388608	@ 0x800000
    1a60:	31a01081 	lslcc	r1, r1, #1
    1a64:	31811fa3 	orrcc	r1, r1, r3, lsr #31
    1a68:	31a03083 	lslcc	r3, r3, #1
    1a6c:	e1800001 	orr	r0, r0, r1
    1a70:	e2c2207f 	sbc	r2, r2, #127	@ 0x7f
    1a74:	e35200fd 	cmp	r2, #253	@ 0xfd
    1a78:	8a00000f 	bhi	1abc <__aeabi_fmul+0xa0>
    1a7c:	e3530102 	cmp	r3, #-2147483648	@ 0x80000000
    1a80:	e0a00b82 	adc	r0, r0, r2, lsl #23
    1a84:	03c00001 	biceq	r0, r0, #1
    1a88:	e12fff1e 	bx	lr
    1a8c:	e3300000 	teq	r0, #0
    1a90:	e20cc102 	and	ip, ip, #-2147483648	@ 0x80000000
    1a94:	01a01481 	lsleq	r1, r1, #9
    1a98:	e18c04a0 	orr	r0, ip, r0, lsr #9
    1a9c:	e18004a1 	orr	r0, r0, r1, lsr #9
    1aa0:	e252207f 	subs	r2, r2, #127	@ 0x7f
    1aa4:	c27230ff 	rsbsgt	r3, r2, #255	@ 0xff
    1aa8:	c1800b82 	orrgt	r0, r0, r2, lsl #23
    1aac:	c12fff1e 	bxgt	lr
    1ab0:	e3800502 	orr	r0, r0, #8388608	@ 0x800000
    1ab4:	e3a03000 	mov	r3, #0
    1ab8:	e2522001 	subs	r2, r2, #1
    1abc:	ca000035 	bgt	1b98 <__aeabi_fmul+0x17c>
    1ac0:	e3720019 	cmn	r2, #25
    1ac4:	d2000102 	andle	r0, r0, #-2147483648	@ 0x80000000
    1ac8:	d12fff1e 	bxle	lr
    1acc:	e2622000 	rsb	r2, r2, #0
    1ad0:	e1b01080 	lsls	r1, r0, #1
    1ad4:	e1a01231 	lsr	r1, r1, r2
    1ad8:	e2622020 	rsb	r2, r2, #32
    1adc:	e1a0c210 	lsl	ip, r0, r2
    1ae0:	e1b00061 	rrxs	r0, r1
    1ae4:	e2a00000 	adc	r0, r0, #0
    1ae8:	e193308c 	orrs	r3, r3, ip, lsl #1
    1aec:	01c00fac 	biceq	r0, r0, ip, lsr #31
    1af0:	e12fff1e 	bx	lr
    1af4:	e3320000 	teq	r2, #0
    1af8:	e200c102 	and	ip, r0, #-2147483648	@ 0x80000000
    1afc:	01a00080 	lsleq	r0, r0, #1
    1b00:	03100502 	tsteq	r0, #8388608	@ 0x800000
    1b04:	02422001 	subeq	r2, r2, #1
    1b08:	0afffffb 	beq	1afc <__aeabi_fmul+0xe0>
    1b0c:	e180000c 	orr	r0, r0, ip
    1b10:	e3330000 	teq	r3, #0
    1b14:	e201c102 	and	ip, r1, #-2147483648	@ 0x80000000
    1b18:	01a01081 	lsleq	r1, r1, #1
    1b1c:	03110502 	tsteq	r1, #8388608	@ 0x800000
    1b20:	02433001 	subeq	r3, r3, #1
    1b24:	0afffffb 	beq	1b18 <__aeabi_fmul+0xfc>
    1b28:	e181100c 	orr	r1, r1, ip
    1b2c:	eaffffc0 	b	1a34 <__aeabi_fmul+0x18>
    1b30:	e00c3ba1 	and	r3, ip, r1, lsr #23
    1b34:	e132000c 	teq	r2, ip
    1b38:	1133000c 	teqne	r3, ip
    1b3c:	0a000005 	beq	1b58 <__aeabi_fmul+0x13c>
    1b40:	e3d0c102 	bics	ip, r0, #-2147483648	@ 0x80000000
    1b44:	13d1c102 	bicsne	ip, r1, #-2147483648	@ 0x80000000
    1b48:	1affffe9 	bne	1af4 <__aeabi_fmul+0xd8>
    1b4c:	e0200001 	eor	r0, r0, r1
    1b50:	e2000102 	and	r0, r0, #-2147483648	@ 0x80000000
    1b54:	e12fff1e 	bx	lr
    1b58:	e3300000 	teq	r0, #0
    1b5c:	13300102 	teqne	r0, #-2147483648	@ 0x80000000
    1b60:	01a00001 	moveq	r0, r1
    1b64:	13310000 	teqne	r1, #0
    1b68:	13310102 	teqne	r1, #-2147483648	@ 0x80000000
    1b6c:	0a00000d 	beq	1ba8 <__aeabi_fmul+0x18c>
    1b70:	e132000c 	teq	r2, ip
    1b74:	1a000001 	bne	1b80 <__aeabi_fmul+0x164>
    1b78:	e1b02480 	lsls	r2, r0, #9
    1b7c:	1a000009 	bne	1ba8 <__aeabi_fmul+0x18c>
    1b80:	e133000c 	teq	r3, ip
    1b84:	1a000002 	bne	1b94 <__aeabi_fmul+0x178>
    1b88:	e1b03481 	lsls	r3, r1, #9
    1b8c:	11a00001 	movne	r0, r1
    1b90:	1a000004 	bne	1ba8 <__aeabi_fmul+0x18c>
    1b94:	e0200001 	eor	r0, r0, r1
    1b98:	e2000102 	and	r0, r0, #-2147483648	@ 0x80000000
    1b9c:	e380047f 	orr	r0, r0, #2130706432	@ 0x7f000000
    1ba0:	e3800502 	orr	r0, r0, #8388608	@ 0x800000
    1ba4:	e12fff1e 	bx	lr
    1ba8:	e380047f 	orr	r0, r0, #2130706432	@ 0x7f000000
    1bac:	e3800503 	orr	r0, r0, #12582912	@ 0xc00000
    1bb0:	e12fff1e 	bx	lr

00001bb4 <__aeabi_fdiv>:
    1bb4:	e3a0c0ff 	mov	ip, #255	@ 0xff
    1bb8:	e01c2ba0 	ands	r2, ip, r0, lsr #23
    1bbc:	101c3ba1 	andsne	r3, ip, r1, lsr #23
    1bc0:	1132000c 	teqne	r2, ip
    1bc4:	1133000c 	teqne	r3, ip
    1bc8:	0a00003a 	beq	1cb8 <__aeabi_fdiv+0x104>
    1bcc:	e0422003 	sub	r2, r2, r3
    1bd0:	e020c001 	eor	ip, r0, r1
    1bd4:	e1b01481 	lsls	r1, r1, #9
    1bd8:	e1a00480 	lsl	r0, r0, #9
    1bdc:	0a00001c 	beq	1c54 <__aeabi_fdiv+0xa0>
    1be0:	e3a03201 	mov	r3, #268435456	@ 0x10000000
    1be4:	e1831221 	orr	r1, r3, r1, lsr #4
    1be8:	e1833220 	orr	r3, r3, r0, lsr #4
    1bec:	e20c0102 	and	r0, ip, #-2147483648	@ 0x80000000
    1bf0:	e1530001 	cmp	r3, r1
    1bf4:	31a03083 	lslcc	r3, r3, #1
    1bf8:	e2a2207d 	adc	r2, r2, #125	@ 0x7d
    1bfc:	e3a0c502 	mov	ip, #8388608	@ 0x800000
    1c00:	e1530001 	cmp	r3, r1
    1c04:	20433001 	subcs	r3, r3, r1
    1c08:	2180000c 	orrcs	r0, r0, ip
    1c0c:	e15300a1 	cmp	r3, r1, lsr #1
    1c10:	204330a1 	subcs	r3, r3, r1, lsr #1
    1c14:	218000ac 	orrcs	r0, r0, ip, lsr #1
    1c18:	e1530121 	cmp	r3, r1, lsr #2
    1c1c:	20433121 	subcs	r3, r3, r1, lsr #2
    1c20:	2180012c 	orrcs	r0, r0, ip, lsr #2
    1c24:	e15301a1 	cmp	r3, r1, lsr #3
    1c28:	204331a1 	subcs	r3, r3, r1, lsr #3
    1c2c:	218001ac 	orrcs	r0, r0, ip, lsr #3
    1c30:	e1b03203 	lsls	r3, r3, #4
    1c34:	11b0c22c 	lsrsne	ip, ip, #4
    1c38:	1afffff0 	bne	1c00 <__aeabi_fdiv+0x4c>
    1c3c:	e35200fd 	cmp	r2, #253	@ 0xfd
    1c40:	8affff9d 	bhi	1abc <__aeabi_fmul+0xa0>
    1c44:	e1530001 	cmp	r3, r1
    1c48:	e0a00b82 	adc	r0, r0, r2, lsl #23
    1c4c:	03c00001 	biceq	r0, r0, #1
    1c50:	e12fff1e 	bx	lr
    1c54:	e20cc102 	and	ip, ip, #-2147483648	@ 0x80000000
    1c58:	e18c04a0 	orr	r0, ip, r0, lsr #9
    1c5c:	e292207f 	adds	r2, r2, #127	@ 0x7f
    1c60:	c27230ff 	rsbsgt	r3, r2, #255	@ 0xff
    1c64:	c1800b82 	orrgt	r0, r0, r2, lsl #23
    1c68:	c12fff1e 	bxgt	lr
    1c6c:	e3800502 	orr	r0, r0, #8388608	@ 0x800000
    1c70:	e3a03000 	mov	r3, #0
    1c74:	e2522001 	subs	r2, r2, #1
    1c78:	eaffff8f 	b	1abc <__aeabi_fmul+0xa0>
    1c7c:	e3320000 	teq	r2, #0
    1c80:	e200c102 	and	ip, r0, #-2147483648	@ 0x80000000
    1c84:	01a00080 	lsleq	r0, r0, #1
    1c88:	03100502 	tsteq	r0, #8388608	@ 0x800000
    1c8c:	02422001 	subeq	r2, r2, #1
    1c90:	0afffffb 	beq	1c84 <__aeabi_fdiv+0xd0>
    1c94:	e180000c 	orr	r0, r0, ip
    1c98:	e3330000 	teq	r3, #0
    1c9c:	e201c102 	and	ip, r1, #-2147483648	@ 0x80000000
    1ca0:	01a01081 	lsleq	r1, r1, #1
    1ca4:	03110502 	tsteq	r1, #8388608	@ 0x800000
    1ca8:	02433001 	subeq	r3, r3, #1
    1cac:	0afffffb 	beq	1ca0 <__aeabi_fdiv+0xec>
    1cb0:	e181100c 	orr	r1, r1, ip
    1cb4:	eaffffc4 	b	1bcc <__aeabi_fdiv+0x18>
    1cb8:	e00c3ba1 	and	r3, ip, r1, lsr #23
    1cbc:	e132000c 	teq	r2, ip
    1cc0:	1a000005 	bne	1cdc <__aeabi_fdiv+0x128>
    1cc4:	e1b02480 	lsls	r2, r0, #9
    1cc8:	1affffb6 	bne	1ba8 <__aeabi_fmul+0x18c>
    1ccc:	e133000c 	teq	r3, ip
    1cd0:	1affffaf 	bne	1b94 <__aeabi_fmul+0x178>
    1cd4:	e1a00001 	mov	r0, r1
    1cd8:	eaffffb2 	b	1ba8 <__aeabi_fmul+0x18c>
    1cdc:	e133000c 	teq	r3, ip
    1ce0:	1a000003 	bne	1cf4 <__aeabi_fdiv+0x140>
    1ce4:	e1b03481 	lsls	r3, r1, #9
    1ce8:	0affff97 	beq	1b4c <__aeabi_fmul+0x130>
    1cec:	e1a00001 	mov	r0, r1
    1cf0:	eaffffac 	b	1ba8 <__aeabi_fmul+0x18c>
    1cf4:	e3d0c102 	bics	ip, r0, #-2147483648	@ 0x80000000
    1cf8:	13d1c102 	bicsne	ip, r1, #-2147483648	@ 0x80000000
    1cfc:	1affffde 	bne	1c7c <__aeabi_fdiv+0xc8>
    1d00:	e3d02102 	bics	r2, r0, #-2147483648	@ 0x80000000
    1d04:	1affffa2 	bne	1b94 <__aeabi_fmul+0x178>
    1d08:	e3d13102 	bics	r3, r1, #-2147483648	@ 0x80000000
    1d0c:	1affff8e 	bne	1b4c <__aeabi_fmul+0x130>
    1d10:	eaffffa4 	b	1ba8 <__aeabi_fmul+0x18c>
