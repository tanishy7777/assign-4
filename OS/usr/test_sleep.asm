
_test_sleep:     file format elf32-littlearm


Disassembly of section .text:

00000000 <main>:
       0:	e92d4800 	push	{fp, lr}
       4:	e28db004 	add	fp, sp, #4
       8:	e24dde52 	sub	sp, sp, #1312	@ 0x520
       c:	e24dd008 	sub	sp, sp, #8
      10:	e50b0518 	str	r0, [fp, #-1304]	@ 0xfffffae8
      14:	e50b151c 	str	r1, [fp, #-1308]	@ 0xfffffae4
      18:	eb0001dd 	bl	794 <fork>
      1c:	e50b000c 	str	r0, [fp, #-12]
      20:	e51b300c 	ldr	r3, [fp, #-12]
      24:	e3530000 	cmp	r3, #0
      28:	1a000006 	bne	48 <main+0x48>
      2c:	e59f125c 	ldr	r1, [pc, #604]	@ 290 <main+0x290>
      30:	e3a00001 	mov	r0, #1
      34:	eb000313 	bl	c88 <printf>
      38:	e3a00014 	mov	r0, #20
      3c:	eb00027f 	bl	a40 <sleep>
      40:	e1a00000 	nop			@ (mov r0, r0)
      44:	eafffffd 	b	40 <main+0x40>
      48:	e51b300c 	ldr	r3, [fp, #-12]
      4c:	e3530000 	cmp	r3, #0
      50:	aa000003 	bge	64 <main+0x64>
      54:	e59f1238 	ldr	r1, [pc, #568]	@ 294 <main+0x294>
      58:	e3a00001 	mov	r0, #1
      5c:	eb000309 	bl	c88 <printf>
      60:	ea000005 	b	7c <main+0x7c>
      64:	e59f122c 	ldr	r1, [pc, #556]	@ 298 <main+0x298>
      68:	e3a00001 	mov	r0, #1
      6c:	eb000305 	bl	c88 <printf>
      70:	e51b100c 	ldr	r1, [fp, #-12]
      74:	e3a00010 	mov	r0, #16
      78:	eb000294 	bl	ad0 <setticket>
      7c:	eb0001c4 	bl	794 <fork>
      80:	e50b0010 	str	r0, [fp, #-16]
      84:	e51b3010 	ldr	r3, [fp, #-16]
      88:	e3530000 	cmp	r3, #0
      8c:	1a000004 	bne	a4 <main+0xa4>
      90:	e59f1204 	ldr	r1, [pc, #516]	@ 29c <main+0x29c>
      94:	e3a00001 	mov	r0, #1
      98:	eb0002fa 	bl	c88 <printf>
      9c:	e1a00000 	nop			@ (mov r0, r0)
      a0:	eafffffd 	b	9c <main+0x9c>
      a4:	e51b3010 	ldr	r3, [fp, #-16]
      a8:	e3530000 	cmp	r3, #0
      ac:	aa000003 	bge	c0 <main+0xc0>
      b0:	e59f11dc 	ldr	r1, [pc, #476]	@ 294 <main+0x294>
      b4:	e3a00001 	mov	r0, #1
      b8:	eb0002f2 	bl	c88 <printf>
      bc:	ea000005 	b	d8 <main+0xd8>
      c0:	e59f11d8 	ldr	r1, [pc, #472]	@ 2a0 <main+0x2a0>
      c4:	e3a00001 	mov	r0, #1
      c8:	eb0002ee 	bl	c88 <printf>
      cc:	e51b1010 	ldr	r1, [fp, #-16]
      d0:	e3a00004 	mov	r0, #4
      d4:	eb00027d 	bl	ad0 <setticket>
      d8:	eb0001ad 	bl	794 <fork>
      dc:	e50b0014 	str	r0, [fp, #-20]	@ 0xffffffec
      e0:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
      e4:	e3530000 	cmp	r3, #0
      e8:	1a000007 	bne	10c <main+0x10c>
      ec:	e59f11b0 	ldr	r1, [pc, #432]	@ 2a4 <main+0x2a4>
      f0:	e3a00001 	mov	r0, #1
      f4:	eb0002e3 	bl	c88 <printf>
      f8:	e3a00014 	mov	r0, #20
      fc:	eb00024f 	bl	a40 <sleep>
     100:	e3a00014 	mov	r0, #20
     104:	eb00024d 	bl	a40 <sleep>
     108:	eb0001aa 	bl	7b8 <exit>
     10c:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
     110:	e3530000 	cmp	r3, #0
     114:	aa000003 	bge	128 <main+0x128>
     118:	e59f1174 	ldr	r1, [pc, #372]	@ 294 <main+0x294>
     11c:	e3a00001 	mov	r0, #1
     120:	eb0002d8 	bl	c88 <printf>
     124:	ea000005 	b	140 <main+0x140>
     128:	e59f1178 	ldr	r1, [pc, #376]	@ 2a8 <main+0x2a8>
     12c:	e3a00001 	mov	r0, #1
     130:	eb0002d4 	bl	c88 <printf>
     134:	e51b1014 	ldr	r1, [fp, #-20]	@ 0xffffffec
     138:	e3a00050 	mov	r0, #80	@ 0x50
     13c:	eb000263 	bl	ad0 <setticket>
     140:	e3a00064 	mov	r0, #100	@ 0x64
     144:	eb00023d 	bl	a40 <sleep>
     148:	e24b3e51 	sub	r3, fp, #1296	@ 0x510
     14c:	e2433004 	sub	r3, r3, #4
     150:	e1a00003 	mov	r0, r3
     154:	eb000266 	bl	af4 <getpinfo>
     158:	e1a03000 	mov	r3, r0
     15c:	e3530000 	cmp	r3, #0
     160:	aa000003 	bge	174 <main+0x174>
     164:	e59f1140 	ldr	r1, [pc, #320]	@ 2ac <main+0x2ac>
     168:	e3a00001 	mov	r0, #1
     16c:	eb0002c5 	bl	c88 <printf>
     170:	eb000190 	bl	7b8 <exit>
     174:	e59f1134 	ldr	r1, [pc, #308]	@ 2b0 <main+0x2b0>
     178:	e3a00001 	mov	r0, #1
     17c:	eb0002c1 	bl	c88 <printf>
     180:	e59f112c 	ldr	r1, [pc, #300]	@ 2b4 <main+0x2b4>
     184:	e3a00001 	mov	r0, #1
     188:	eb0002be 	bl	c88 <printf>
     18c:	e3a03000 	mov	r3, #0
     190:	e50b3008 	str	r3, [fp, #-8]
     194:	ea000030 	b	25c <main+0x25c>
     198:	e51b3008 	ldr	r3, [fp, #-8]
     19c:	e1a03103 	lsl	r3, r3, #2
     1a0:	e2433004 	sub	r3, r3, #4
     1a4:	e083300b 	add	r3, r3, fp
     1a8:	e5133510 	ldr	r3, [r3, #-1296]	@ 0xfffffaf0
     1ac:	e3530000 	cmp	r3, #0
     1b0:	0a000025 	beq	24c <main+0x24c>
     1b4:	e51b3008 	ldr	r3, [fp, #-8]
     1b8:	e1a03103 	lsl	r3, r3, #2
     1bc:	e2433004 	sub	r3, r3, #4
     1c0:	e083300b 	add	r3, r3, fp
     1c4:	e5130510 	ldr	r0, [r3, #-1296]	@ 0xfffffaf0
     1c8:	e51b3008 	ldr	r3, [fp, #-8]
     1cc:	e2833040 	add	r3, r3, #64	@ 0x40
     1d0:	e1a03103 	lsl	r3, r3, #2
     1d4:	e2433004 	sub	r3, r3, #4
     1d8:	e083300b 	add	r3, r3, fp
     1dc:	e513c510 	ldr	ip, [r3, #-1296]	@ 0xfffffaf0
     1e0:	e51b3008 	ldr	r3, [fp, #-8]
     1e4:	e2833080 	add	r3, r3, #128	@ 0x80
     1e8:	e1a03103 	lsl	r3, r3, #2
     1ec:	e2433004 	sub	r3, r3, #4
     1f0:	e083300b 	add	r3, r3, fp
     1f4:	e5132510 	ldr	r2, [r3, #-1296]	@ 0xfffffaf0
     1f8:	e51b3008 	ldr	r3, [fp, #-8]
     1fc:	e28330c0 	add	r3, r3, #192	@ 0xc0
     200:	e1a03103 	lsl	r3, r3, #2
     204:	e2433004 	sub	r3, r3, #4
     208:	e083300b 	add	r3, r3, fp
     20c:	e5131510 	ldr	r1, [r3, #-1296]	@ 0xfffffaf0
     210:	e51b3008 	ldr	r3, [fp, #-8]
     214:	e2833c01 	add	r3, r3, #256	@ 0x100
     218:	e1a03103 	lsl	r3, r3, #2
     21c:	e2433004 	sub	r3, r3, #4
     220:	e083300b 	add	r3, r3, fp
     224:	e5133510 	ldr	r3, [r3, #-1296]	@ 0xfffffaf0
     228:	e58d3008 	str	r3, [sp, #8]
     22c:	e58d1004 	str	r1, [sp, #4]
     230:	e58d2000 	str	r2, [sp]
     234:	e1a0300c 	mov	r3, ip
     238:	e1a02000 	mov	r2, r0
     23c:	e59f1074 	ldr	r1, [pc, #116]	@ 2b8 <main+0x2b8>
     240:	e3a00001 	mov	r0, #1
     244:	eb00028f 	bl	c88 <printf>
     248:	ea000000 	b	250 <main+0x250>
     24c:	e1a00000 	nop			@ (mov r0, r0)
     250:	e51b3008 	ldr	r3, [fp, #-8]
     254:	e2833001 	add	r3, r3, #1
     258:	e50b3008 	str	r3, [fp, #-8]
     25c:	e51b3008 	ldr	r3, [fp, #-8]
     260:	e353003f 	cmp	r3, #63	@ 0x3f
     264:	daffffcb 	ble	198 <main+0x198>
     268:	e51b000c 	ldr	r0, [fp, #-12]
     26c:	eb000187 	bl	890 <kill>
     270:	e51b0010 	ldr	r0, [fp, #-16]
     274:	eb000185 	bl	890 <kill>
     278:	e51b0014 	ldr	r0, [fp, #-20]	@ 0xffffffec
     27c:	eb000183 	bl	890 <kill>
     280:	eb000155 	bl	7dc <wait>
     284:	eb000154 	bl	7dc <wait>
     288:	eb000153 	bl	7dc <wait>
     28c:	eb000149 	bl	7b8 <exit>
     290:	00001344 	.word	0x00001344
     294:	00001350 	.word	0x00001350
     298:	00001360 	.word	0x00001360
     29c:	0000136c 	.word	0x0000136c
     2a0:	00001378 	.word	0x00001378
     2a4:	00001384 	.word	0x00001384
     2a8:	00001390 	.word	0x00001390
     2ac:	0000139c 	.word	0x0000139c
     2b0:	000013b0 	.word	0x000013b0
     2b4:	000013c4 	.word	0x000013c4
     2b8:	000013f0 	.word	0x000013f0

000002bc <strcpy>:
     2bc:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     2c0:	e28db000 	add	fp, sp, #0
     2c4:	e24dd014 	sub	sp, sp, #20
     2c8:	e50b0010 	str	r0, [fp, #-16]
     2cc:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
     2d0:	e51b3010 	ldr	r3, [fp, #-16]
     2d4:	e50b3008 	str	r3, [fp, #-8]
     2d8:	e1a00000 	nop			@ (mov r0, r0)
     2dc:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
     2e0:	e2823001 	add	r3, r2, #1
     2e4:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     2e8:	e51b3010 	ldr	r3, [fp, #-16]
     2ec:	e2831001 	add	r1, r3, #1
     2f0:	e50b1010 	str	r1, [fp, #-16]
     2f4:	e5d22000 	ldrb	r2, [r2]
     2f8:	e5c32000 	strb	r2, [r3]
     2fc:	e5d33000 	ldrb	r3, [r3]
     300:	e3530000 	cmp	r3, #0
     304:	1afffff4 	bne	2dc <strcpy+0x20>
     308:	e51b3008 	ldr	r3, [fp, #-8]
     30c:	e1a00003 	mov	r0, r3
     310:	e28bd000 	add	sp, fp, #0
     314:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     318:	e12fff1e 	bx	lr

0000031c <strcmp>:
     31c:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     320:	e28db000 	add	fp, sp, #0
     324:	e24dd00c 	sub	sp, sp, #12
     328:	e50b0008 	str	r0, [fp, #-8]
     32c:	e50b100c 	str	r1, [fp, #-12]
     330:	ea000005 	b	34c <strcmp+0x30>
     334:	e51b3008 	ldr	r3, [fp, #-8]
     338:	e2833001 	add	r3, r3, #1
     33c:	e50b3008 	str	r3, [fp, #-8]
     340:	e51b300c 	ldr	r3, [fp, #-12]
     344:	e2833001 	add	r3, r3, #1
     348:	e50b300c 	str	r3, [fp, #-12]
     34c:	e51b3008 	ldr	r3, [fp, #-8]
     350:	e5d33000 	ldrb	r3, [r3]
     354:	e3530000 	cmp	r3, #0
     358:	0a000005 	beq	374 <strcmp+0x58>
     35c:	e51b3008 	ldr	r3, [fp, #-8]
     360:	e5d32000 	ldrb	r2, [r3]
     364:	e51b300c 	ldr	r3, [fp, #-12]
     368:	e5d33000 	ldrb	r3, [r3]
     36c:	e1520003 	cmp	r2, r3
     370:	0affffef 	beq	334 <strcmp+0x18>
     374:	e51b3008 	ldr	r3, [fp, #-8]
     378:	e5d33000 	ldrb	r3, [r3]
     37c:	e1a02003 	mov	r2, r3
     380:	e51b300c 	ldr	r3, [fp, #-12]
     384:	e5d33000 	ldrb	r3, [r3]
     388:	e0423003 	sub	r3, r2, r3
     38c:	e1a00003 	mov	r0, r3
     390:	e28bd000 	add	sp, fp, #0
     394:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     398:	e12fff1e 	bx	lr

0000039c <strlen>:
     39c:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     3a0:	e28db000 	add	fp, sp, #0
     3a4:	e24dd014 	sub	sp, sp, #20
     3a8:	e50b0010 	str	r0, [fp, #-16]
     3ac:	e3a03000 	mov	r3, #0
     3b0:	e50b3008 	str	r3, [fp, #-8]
     3b4:	ea000002 	b	3c4 <strlen+0x28>
     3b8:	e51b3008 	ldr	r3, [fp, #-8]
     3bc:	e2833001 	add	r3, r3, #1
     3c0:	e50b3008 	str	r3, [fp, #-8]
     3c4:	e51b3008 	ldr	r3, [fp, #-8]
     3c8:	e51b2010 	ldr	r2, [fp, #-16]
     3cc:	e0823003 	add	r3, r2, r3
     3d0:	e5d33000 	ldrb	r3, [r3]
     3d4:	e3530000 	cmp	r3, #0
     3d8:	1afffff6 	bne	3b8 <strlen+0x1c>
     3dc:	e51b3008 	ldr	r3, [fp, #-8]
     3e0:	e1a00003 	mov	r0, r3
     3e4:	e28bd000 	add	sp, fp, #0
     3e8:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     3ec:	e12fff1e 	bx	lr

000003f0 <memset>:
     3f0:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     3f4:	e28db000 	add	fp, sp, #0
     3f8:	e24dd024 	sub	sp, sp, #36	@ 0x24
     3fc:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
     400:	e50b101c 	str	r1, [fp, #-28]	@ 0xffffffe4
     404:	e50b2020 	str	r2, [fp, #-32]	@ 0xffffffe0
     408:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     40c:	e50b3008 	str	r3, [fp, #-8]
     410:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     414:	e54b300d 	strb	r3, [fp, #-13]
     418:	e55b200d 	ldrb	r2, [fp, #-13]
     41c:	e1a03002 	mov	r3, r2
     420:	e1a03403 	lsl	r3, r3, #8
     424:	e0833002 	add	r3, r3, r2
     428:	e1a03803 	lsl	r3, r3, #16
     42c:	e1a02003 	mov	r2, r3
     430:	e55b300d 	ldrb	r3, [fp, #-13]
     434:	e1a03403 	lsl	r3, r3, #8
     438:	e1822003 	orr	r2, r2, r3
     43c:	e55b300d 	ldrb	r3, [fp, #-13]
     440:	e1823003 	orr	r3, r2, r3
     444:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     448:	ea000008 	b	470 <memset+0x80>
     44c:	e51b3008 	ldr	r3, [fp, #-8]
     450:	e55b200d 	ldrb	r2, [fp, #-13]
     454:	e5c32000 	strb	r2, [r3]
     458:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     45c:	e2433001 	sub	r3, r3, #1
     460:	e50b3020 	str	r3, [fp, #-32]	@ 0xffffffe0
     464:	e51b3008 	ldr	r3, [fp, #-8]
     468:	e2833001 	add	r3, r3, #1
     46c:	e50b3008 	str	r3, [fp, #-8]
     470:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     474:	e3530000 	cmp	r3, #0
     478:	0a000003 	beq	48c <memset+0x9c>
     47c:	e51b3008 	ldr	r3, [fp, #-8]
     480:	e2033003 	and	r3, r3, #3
     484:	e3530000 	cmp	r3, #0
     488:	1affffef 	bne	44c <memset+0x5c>
     48c:	e51b3008 	ldr	r3, [fp, #-8]
     490:	e50b300c 	str	r3, [fp, #-12]
     494:	ea000008 	b	4bc <memset+0xcc>
     498:	e51b300c 	ldr	r3, [fp, #-12]
     49c:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
     4a0:	e5832000 	str	r2, [r3]
     4a4:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     4a8:	e2433004 	sub	r3, r3, #4
     4ac:	e50b3020 	str	r3, [fp, #-32]	@ 0xffffffe0
     4b0:	e51b300c 	ldr	r3, [fp, #-12]
     4b4:	e2833004 	add	r3, r3, #4
     4b8:	e50b300c 	str	r3, [fp, #-12]
     4bc:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     4c0:	e3530003 	cmp	r3, #3
     4c4:	8afffff3 	bhi	498 <memset+0xa8>
     4c8:	e51b300c 	ldr	r3, [fp, #-12]
     4cc:	e50b3008 	str	r3, [fp, #-8]
     4d0:	ea000008 	b	4f8 <memset+0x108>
     4d4:	e51b3008 	ldr	r3, [fp, #-8]
     4d8:	e55b200d 	ldrb	r2, [fp, #-13]
     4dc:	e5c32000 	strb	r2, [r3]
     4e0:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     4e4:	e2433001 	sub	r3, r3, #1
     4e8:	e50b3020 	str	r3, [fp, #-32]	@ 0xffffffe0
     4ec:	e51b3008 	ldr	r3, [fp, #-8]
     4f0:	e2833001 	add	r3, r3, #1
     4f4:	e50b3008 	str	r3, [fp, #-8]
     4f8:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     4fc:	e3530000 	cmp	r3, #0
     500:	1afffff3 	bne	4d4 <memset+0xe4>
     504:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     508:	e1a00003 	mov	r0, r3
     50c:	e28bd000 	add	sp, fp, #0
     510:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     514:	e12fff1e 	bx	lr

00000518 <strchr>:
     518:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     51c:	e28db000 	add	fp, sp, #0
     520:	e24dd00c 	sub	sp, sp, #12
     524:	e50b0008 	str	r0, [fp, #-8]
     528:	e1a03001 	mov	r3, r1
     52c:	e54b3009 	strb	r3, [fp, #-9]
     530:	ea000009 	b	55c <strchr+0x44>
     534:	e51b3008 	ldr	r3, [fp, #-8]
     538:	e5d33000 	ldrb	r3, [r3]
     53c:	e55b2009 	ldrb	r2, [fp, #-9]
     540:	e1520003 	cmp	r2, r3
     544:	1a000001 	bne	550 <strchr+0x38>
     548:	e51b3008 	ldr	r3, [fp, #-8]
     54c:	ea000007 	b	570 <strchr+0x58>
     550:	e51b3008 	ldr	r3, [fp, #-8]
     554:	e2833001 	add	r3, r3, #1
     558:	e50b3008 	str	r3, [fp, #-8]
     55c:	e51b3008 	ldr	r3, [fp, #-8]
     560:	e5d33000 	ldrb	r3, [r3]
     564:	e3530000 	cmp	r3, #0
     568:	1afffff1 	bne	534 <strchr+0x1c>
     56c:	e3a03000 	mov	r3, #0
     570:	e1a00003 	mov	r0, r3
     574:	e28bd000 	add	sp, fp, #0
     578:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     57c:	e12fff1e 	bx	lr

00000580 <gets>:
     580:	e92d4800 	push	{fp, lr}
     584:	e28db004 	add	fp, sp, #4
     588:	e24dd018 	sub	sp, sp, #24
     58c:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
     590:	e50b101c 	str	r1, [fp, #-28]	@ 0xffffffe4
     594:	e3a03000 	mov	r3, #0
     598:	e50b3008 	str	r3, [fp, #-8]
     59c:	ea000016 	b	5fc <gets+0x7c>
     5a0:	e24b300d 	sub	r3, fp, #13
     5a4:	e3a02001 	mov	r2, #1
     5a8:	e1a01003 	mov	r1, r3
     5ac:	e3a00000 	mov	r0, #0
     5b0:	eb00009b 	bl	824 <read>
     5b4:	e50b000c 	str	r0, [fp, #-12]
     5b8:	e51b300c 	ldr	r3, [fp, #-12]
     5bc:	e3530000 	cmp	r3, #0
     5c0:	da000013 	ble	614 <gets+0x94>
     5c4:	e51b3008 	ldr	r3, [fp, #-8]
     5c8:	e2832001 	add	r2, r3, #1
     5cc:	e50b2008 	str	r2, [fp, #-8]
     5d0:	e1a02003 	mov	r2, r3
     5d4:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     5d8:	e0833002 	add	r3, r3, r2
     5dc:	e55b200d 	ldrb	r2, [fp, #-13]
     5e0:	e5c32000 	strb	r2, [r3]
     5e4:	e55b300d 	ldrb	r3, [fp, #-13]
     5e8:	e353000a 	cmp	r3, #10
     5ec:	0a000009 	beq	618 <gets+0x98>
     5f0:	e55b300d 	ldrb	r3, [fp, #-13]
     5f4:	e353000d 	cmp	r3, #13
     5f8:	0a000006 	beq	618 <gets+0x98>
     5fc:	e51b3008 	ldr	r3, [fp, #-8]
     600:	e2833001 	add	r3, r3, #1
     604:	e51b201c 	ldr	r2, [fp, #-28]	@ 0xffffffe4
     608:	e1520003 	cmp	r2, r3
     60c:	caffffe3 	bgt	5a0 <gets+0x20>
     610:	ea000000 	b	618 <gets+0x98>
     614:	e1a00000 	nop			@ (mov r0, r0)
     618:	e51b3008 	ldr	r3, [fp, #-8]
     61c:	e51b2018 	ldr	r2, [fp, #-24]	@ 0xffffffe8
     620:	e0823003 	add	r3, r2, r3
     624:	e3a02000 	mov	r2, #0
     628:	e5c32000 	strb	r2, [r3]
     62c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     630:	e1a00003 	mov	r0, r3
     634:	e24bd004 	sub	sp, fp, #4
     638:	e8bd8800 	pop	{fp, pc}

0000063c <stat>:
     63c:	e92d4800 	push	{fp, lr}
     640:	e28db004 	add	fp, sp, #4
     644:	e24dd010 	sub	sp, sp, #16
     648:	e50b0010 	str	r0, [fp, #-16]
     64c:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
     650:	e3a01000 	mov	r1, #0
     654:	e51b0010 	ldr	r0, [fp, #-16]
     658:	eb00009e 	bl	8d8 <open>
     65c:	e50b0008 	str	r0, [fp, #-8]
     660:	e51b3008 	ldr	r3, [fp, #-8]
     664:	e3530000 	cmp	r3, #0
     668:	aa000001 	bge	674 <stat+0x38>
     66c:	e3e03000 	mvn	r3, #0
     670:	ea000006 	b	690 <stat+0x54>
     674:	e51b1014 	ldr	r1, [fp, #-20]	@ 0xffffffec
     678:	e51b0008 	ldr	r0, [fp, #-8]
     67c:	eb0000b0 	bl	944 <fstat>
     680:	e50b000c 	str	r0, [fp, #-12]
     684:	e51b0008 	ldr	r0, [fp, #-8]
     688:	eb000077 	bl	86c <close>
     68c:	e51b300c 	ldr	r3, [fp, #-12]
     690:	e1a00003 	mov	r0, r3
     694:	e24bd004 	sub	sp, fp, #4
     698:	e8bd8800 	pop	{fp, pc}

0000069c <atoi>:
     69c:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     6a0:	e28db000 	add	fp, sp, #0
     6a4:	e24dd014 	sub	sp, sp, #20
     6a8:	e50b0010 	str	r0, [fp, #-16]
     6ac:	e3a03000 	mov	r3, #0
     6b0:	e50b3008 	str	r3, [fp, #-8]
     6b4:	ea00000c 	b	6ec <atoi+0x50>
     6b8:	e51b2008 	ldr	r2, [fp, #-8]
     6bc:	e1a03002 	mov	r3, r2
     6c0:	e1a03103 	lsl	r3, r3, #2
     6c4:	e0833002 	add	r3, r3, r2
     6c8:	e1a03083 	lsl	r3, r3, #1
     6cc:	e1a01003 	mov	r1, r3
     6d0:	e51b3010 	ldr	r3, [fp, #-16]
     6d4:	e2832001 	add	r2, r3, #1
     6d8:	e50b2010 	str	r2, [fp, #-16]
     6dc:	e5d33000 	ldrb	r3, [r3]
     6e0:	e0813003 	add	r3, r1, r3
     6e4:	e2433030 	sub	r3, r3, #48	@ 0x30
     6e8:	e50b3008 	str	r3, [fp, #-8]
     6ec:	e51b3010 	ldr	r3, [fp, #-16]
     6f0:	e5d33000 	ldrb	r3, [r3]
     6f4:	e353002f 	cmp	r3, #47	@ 0x2f
     6f8:	9a000003 	bls	70c <atoi+0x70>
     6fc:	e51b3010 	ldr	r3, [fp, #-16]
     700:	e5d33000 	ldrb	r3, [r3]
     704:	e3530039 	cmp	r3, #57	@ 0x39
     708:	9affffea 	bls	6b8 <atoi+0x1c>
     70c:	e51b3008 	ldr	r3, [fp, #-8]
     710:	e1a00003 	mov	r0, r3
     714:	e28bd000 	add	sp, fp, #0
     718:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     71c:	e12fff1e 	bx	lr

00000720 <memmove>:
     720:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     724:	e28db000 	add	fp, sp, #0
     728:	e24dd01c 	sub	sp, sp, #28
     72c:	e50b0010 	str	r0, [fp, #-16]
     730:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
     734:	e50b2018 	str	r2, [fp, #-24]	@ 0xffffffe8
     738:	e51b3010 	ldr	r3, [fp, #-16]
     73c:	e50b3008 	str	r3, [fp, #-8]
     740:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
     744:	e50b300c 	str	r3, [fp, #-12]
     748:	ea000007 	b	76c <memmove+0x4c>
     74c:	e51b200c 	ldr	r2, [fp, #-12]
     750:	e2823001 	add	r3, r2, #1
     754:	e50b300c 	str	r3, [fp, #-12]
     758:	e51b3008 	ldr	r3, [fp, #-8]
     75c:	e2831001 	add	r1, r3, #1
     760:	e50b1008 	str	r1, [fp, #-8]
     764:	e5d22000 	ldrb	r2, [r2]
     768:	e5c32000 	strb	r2, [r3]
     76c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     770:	e2432001 	sub	r2, r3, #1
     774:	e50b2018 	str	r2, [fp, #-24]	@ 0xffffffe8
     778:	e3530000 	cmp	r3, #0
     77c:	cafffff2 	bgt	74c <memmove+0x2c>
     780:	e51b3010 	ldr	r3, [fp, #-16]
     784:	e1a00003 	mov	r0, r3
     788:	e28bd000 	add	sp, fp, #0
     78c:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     790:	e12fff1e 	bx	lr

00000794 <fork>:
     794:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     798:	e1a04003 	mov	r4, r3
     79c:	e1a03002 	mov	r3, r2
     7a0:	e1a02001 	mov	r2, r1
     7a4:	e1a01000 	mov	r1, r0
     7a8:	e3a00001 	mov	r0, #1
     7ac:	ef000000 	svc	0x00000000
     7b0:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     7b4:	e12fff1e 	bx	lr

000007b8 <exit>:
     7b8:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     7bc:	e1a04003 	mov	r4, r3
     7c0:	e1a03002 	mov	r3, r2
     7c4:	e1a02001 	mov	r2, r1
     7c8:	e1a01000 	mov	r1, r0
     7cc:	e3a00002 	mov	r0, #2
     7d0:	ef000000 	svc	0x00000000
     7d4:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     7d8:	e12fff1e 	bx	lr

000007dc <wait>:
     7dc:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     7e0:	e1a04003 	mov	r4, r3
     7e4:	e1a03002 	mov	r3, r2
     7e8:	e1a02001 	mov	r2, r1
     7ec:	e1a01000 	mov	r1, r0
     7f0:	e3a00003 	mov	r0, #3
     7f4:	ef000000 	svc	0x00000000
     7f8:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     7fc:	e12fff1e 	bx	lr

00000800 <pipe>:
     800:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     804:	e1a04003 	mov	r4, r3
     808:	e1a03002 	mov	r3, r2
     80c:	e1a02001 	mov	r2, r1
     810:	e1a01000 	mov	r1, r0
     814:	e3a00004 	mov	r0, #4
     818:	ef000000 	svc	0x00000000
     81c:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     820:	e12fff1e 	bx	lr

00000824 <read>:
     824:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     828:	e1a04003 	mov	r4, r3
     82c:	e1a03002 	mov	r3, r2
     830:	e1a02001 	mov	r2, r1
     834:	e1a01000 	mov	r1, r0
     838:	e3a00005 	mov	r0, #5
     83c:	ef000000 	svc	0x00000000
     840:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     844:	e12fff1e 	bx	lr

00000848 <write>:
     848:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     84c:	e1a04003 	mov	r4, r3
     850:	e1a03002 	mov	r3, r2
     854:	e1a02001 	mov	r2, r1
     858:	e1a01000 	mov	r1, r0
     85c:	e3a00010 	mov	r0, #16
     860:	ef000000 	svc	0x00000000
     864:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     868:	e12fff1e 	bx	lr

0000086c <close>:
     86c:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     870:	e1a04003 	mov	r4, r3
     874:	e1a03002 	mov	r3, r2
     878:	e1a02001 	mov	r2, r1
     87c:	e1a01000 	mov	r1, r0
     880:	e3a00015 	mov	r0, #21
     884:	ef000000 	svc	0x00000000
     888:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     88c:	e12fff1e 	bx	lr

00000890 <kill>:
     890:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     894:	e1a04003 	mov	r4, r3
     898:	e1a03002 	mov	r3, r2
     89c:	e1a02001 	mov	r2, r1
     8a0:	e1a01000 	mov	r1, r0
     8a4:	e3a00006 	mov	r0, #6
     8a8:	ef000000 	svc	0x00000000
     8ac:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     8b0:	e12fff1e 	bx	lr

000008b4 <exec>:
     8b4:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     8b8:	e1a04003 	mov	r4, r3
     8bc:	e1a03002 	mov	r3, r2
     8c0:	e1a02001 	mov	r2, r1
     8c4:	e1a01000 	mov	r1, r0
     8c8:	e3a00007 	mov	r0, #7
     8cc:	ef000000 	svc	0x00000000
     8d0:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     8d4:	e12fff1e 	bx	lr

000008d8 <open>:
     8d8:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     8dc:	e1a04003 	mov	r4, r3
     8e0:	e1a03002 	mov	r3, r2
     8e4:	e1a02001 	mov	r2, r1
     8e8:	e1a01000 	mov	r1, r0
     8ec:	e3a0000f 	mov	r0, #15
     8f0:	ef000000 	svc	0x00000000
     8f4:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     8f8:	e12fff1e 	bx	lr

000008fc <mknod>:
     8fc:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     900:	e1a04003 	mov	r4, r3
     904:	e1a03002 	mov	r3, r2
     908:	e1a02001 	mov	r2, r1
     90c:	e1a01000 	mov	r1, r0
     910:	e3a00011 	mov	r0, #17
     914:	ef000000 	svc	0x00000000
     918:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     91c:	e12fff1e 	bx	lr

00000920 <unlink>:
     920:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     924:	e1a04003 	mov	r4, r3
     928:	e1a03002 	mov	r3, r2
     92c:	e1a02001 	mov	r2, r1
     930:	e1a01000 	mov	r1, r0
     934:	e3a00012 	mov	r0, #18
     938:	ef000000 	svc	0x00000000
     93c:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     940:	e12fff1e 	bx	lr

00000944 <fstat>:
     944:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     948:	e1a04003 	mov	r4, r3
     94c:	e1a03002 	mov	r3, r2
     950:	e1a02001 	mov	r2, r1
     954:	e1a01000 	mov	r1, r0
     958:	e3a00008 	mov	r0, #8
     95c:	ef000000 	svc	0x00000000
     960:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     964:	e12fff1e 	bx	lr

00000968 <link>:
     968:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     96c:	e1a04003 	mov	r4, r3
     970:	e1a03002 	mov	r3, r2
     974:	e1a02001 	mov	r2, r1
     978:	e1a01000 	mov	r1, r0
     97c:	e3a00013 	mov	r0, #19
     980:	ef000000 	svc	0x00000000
     984:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     988:	e12fff1e 	bx	lr

0000098c <mkdir>:
     98c:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     990:	e1a04003 	mov	r4, r3
     994:	e1a03002 	mov	r3, r2
     998:	e1a02001 	mov	r2, r1
     99c:	e1a01000 	mov	r1, r0
     9a0:	e3a00014 	mov	r0, #20
     9a4:	ef000000 	svc	0x00000000
     9a8:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     9ac:	e12fff1e 	bx	lr

000009b0 <chdir>:
     9b0:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     9b4:	e1a04003 	mov	r4, r3
     9b8:	e1a03002 	mov	r3, r2
     9bc:	e1a02001 	mov	r2, r1
     9c0:	e1a01000 	mov	r1, r0
     9c4:	e3a00009 	mov	r0, #9
     9c8:	ef000000 	svc	0x00000000
     9cc:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     9d0:	e12fff1e 	bx	lr

000009d4 <dup>:
     9d4:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     9d8:	e1a04003 	mov	r4, r3
     9dc:	e1a03002 	mov	r3, r2
     9e0:	e1a02001 	mov	r2, r1
     9e4:	e1a01000 	mov	r1, r0
     9e8:	e3a0000a 	mov	r0, #10
     9ec:	ef000000 	svc	0x00000000
     9f0:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     9f4:	e12fff1e 	bx	lr

000009f8 <getpid>:
     9f8:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     9fc:	e1a04003 	mov	r4, r3
     a00:	e1a03002 	mov	r3, r2
     a04:	e1a02001 	mov	r2, r1
     a08:	e1a01000 	mov	r1, r0
     a0c:	e3a0000b 	mov	r0, #11
     a10:	ef000000 	svc	0x00000000
     a14:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     a18:	e12fff1e 	bx	lr

00000a1c <sbrk>:
     a1c:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     a20:	e1a04003 	mov	r4, r3
     a24:	e1a03002 	mov	r3, r2
     a28:	e1a02001 	mov	r2, r1
     a2c:	e1a01000 	mov	r1, r0
     a30:	e3a0000c 	mov	r0, #12
     a34:	ef000000 	svc	0x00000000
     a38:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     a3c:	e12fff1e 	bx	lr

00000a40 <sleep>:
     a40:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     a44:	e1a04003 	mov	r4, r3
     a48:	e1a03002 	mov	r3, r2
     a4c:	e1a02001 	mov	r2, r1
     a50:	e1a01000 	mov	r1, r0
     a54:	e3a0000d 	mov	r0, #13
     a58:	ef000000 	svc	0x00000000
     a5c:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     a60:	e12fff1e 	bx	lr

00000a64 <uptime>:
     a64:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     a68:	e1a04003 	mov	r4, r3
     a6c:	e1a03002 	mov	r3, r2
     a70:	e1a02001 	mov	r2, r1
     a74:	e1a01000 	mov	r1, r0
     a78:	e3a0000e 	mov	r0, #14
     a7c:	ef000000 	svc	0x00000000
     a80:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     a84:	e12fff1e 	bx	lr

00000a88 <disproc>:
     a88:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     a8c:	e1a04003 	mov	r4, r3
     a90:	e1a03002 	mov	r3, r2
     a94:	e1a02001 	mov	r2, r1
     a98:	e1a01000 	mov	r1, r0
     a9c:	e3a00016 	mov	r0, #22
     aa0:	ef000000 	svc	0x00000000
     aa4:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     aa8:	e12fff1e 	bx	lr

00000aac <srand>:
     aac:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     ab0:	e1a04003 	mov	r4, r3
     ab4:	e1a03002 	mov	r3, r2
     ab8:	e1a02001 	mov	r2, r1
     abc:	e1a01000 	mov	r1, r0
     ac0:	e3a00017 	mov	r0, #23
     ac4:	ef000000 	svc	0x00000000
     ac8:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     acc:	e12fff1e 	bx	lr

00000ad0 <setticket>:
     ad0:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     ad4:	e1a04003 	mov	r4, r3
     ad8:	e1a03002 	mov	r3, r2
     adc:	e1a02001 	mov	r2, r1
     ae0:	e1a01000 	mov	r1, r0
     ae4:	e3a00018 	mov	r0, #24
     ae8:	ef000000 	svc	0x00000000
     aec:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     af0:	e12fff1e 	bx	lr

00000af4 <getpinfo>:
     af4:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     af8:	e1a04003 	mov	r4, r3
     afc:	e1a03002 	mov	r3, r2
     b00:	e1a02001 	mov	r2, r1
     b04:	e1a01000 	mov	r1, r0
     b08:	e3a00019 	mov	r0, #25
     b0c:	ef000000 	svc	0x00000000
     b10:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     b14:	e12fff1e 	bx	lr

00000b18 <putc>:
     b18:	e92d4800 	push	{fp, lr}
     b1c:	e28db004 	add	fp, sp, #4
     b20:	e24dd008 	sub	sp, sp, #8
     b24:	e50b0008 	str	r0, [fp, #-8]
     b28:	e1a03001 	mov	r3, r1
     b2c:	e54b3009 	strb	r3, [fp, #-9]
     b30:	e24b3009 	sub	r3, fp, #9
     b34:	e3a02001 	mov	r2, #1
     b38:	e1a01003 	mov	r1, r3
     b3c:	e51b0008 	ldr	r0, [fp, #-8]
     b40:	ebffff40 	bl	848 <write>
     b44:	e1a00000 	nop			@ (mov r0, r0)
     b48:	e24bd004 	sub	sp, fp, #4
     b4c:	e8bd8800 	pop	{fp, pc}

00000b50 <printint>:
     b50:	e92d4800 	push	{fp, lr}
     b54:	e28db004 	add	fp, sp, #4
     b58:	e24dd030 	sub	sp, sp, #48	@ 0x30
     b5c:	e50b0028 	str	r0, [fp, #-40]	@ 0xffffffd8
     b60:	e50b102c 	str	r1, [fp, #-44]	@ 0xffffffd4
     b64:	e50b2030 	str	r2, [fp, #-48]	@ 0xffffffd0
     b68:	e50b3034 	str	r3, [fp, #-52]	@ 0xffffffcc
     b6c:	e3a03000 	mov	r3, #0
     b70:	e50b300c 	str	r3, [fp, #-12]
     b74:	e51b3034 	ldr	r3, [fp, #-52]	@ 0xffffffcc
     b78:	e3530000 	cmp	r3, #0
     b7c:	0a000008 	beq	ba4 <printint+0x54>
     b80:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
     b84:	e3530000 	cmp	r3, #0
     b88:	aa000005 	bge	ba4 <printint+0x54>
     b8c:	e3a03001 	mov	r3, #1
     b90:	e50b300c 	str	r3, [fp, #-12]
     b94:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
     b98:	e2633000 	rsb	r3, r3, #0
     b9c:	e50b3010 	str	r3, [fp, #-16]
     ba0:	ea000001 	b	bac <printint+0x5c>
     ba4:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
     ba8:	e50b3010 	str	r3, [fp, #-16]
     bac:	e3a03000 	mov	r3, #0
     bb0:	e50b3008 	str	r3, [fp, #-8]
     bb4:	e51b2030 	ldr	r2, [fp, #-48]	@ 0xffffffd0
     bb8:	e51b3010 	ldr	r3, [fp, #-16]
     bbc:	e1a01002 	mov	r1, r2
     bc0:	e1a00003 	mov	r0, r3
     bc4:	eb0001d5 	bl	1320 <__aeabi_uidivmod>
     bc8:	e1a03001 	mov	r3, r1
     bcc:	e1a01003 	mov	r1, r3
     bd0:	e51b3008 	ldr	r3, [fp, #-8]
     bd4:	e2832001 	add	r2, r3, #1
     bd8:	e50b2008 	str	r2, [fp, #-8]
     bdc:	e59f20a0 	ldr	r2, [pc, #160]	@ c84 <printint+0x134>
     be0:	e7d22001 	ldrb	r2, [r2, r1]
     be4:	e2433004 	sub	r3, r3, #4
     be8:	e083300b 	add	r3, r3, fp
     bec:	e543201c 	strb	r2, [r3, #-28]	@ 0xffffffe4
     bf0:	e51b3030 	ldr	r3, [fp, #-48]	@ 0xffffffd0
     bf4:	e1a01003 	mov	r1, r3
     bf8:	e51b0010 	ldr	r0, [fp, #-16]
     bfc:	eb00018a 	bl	122c <__udivsi3>
     c00:	e1a03000 	mov	r3, r0
     c04:	e50b3010 	str	r3, [fp, #-16]
     c08:	e51b3010 	ldr	r3, [fp, #-16]
     c0c:	e3530000 	cmp	r3, #0
     c10:	1affffe7 	bne	bb4 <printint+0x64>
     c14:	e51b300c 	ldr	r3, [fp, #-12]
     c18:	e3530000 	cmp	r3, #0
     c1c:	0a00000e 	beq	c5c <printint+0x10c>
     c20:	e51b3008 	ldr	r3, [fp, #-8]
     c24:	e2832001 	add	r2, r3, #1
     c28:	e50b2008 	str	r2, [fp, #-8]
     c2c:	e2433004 	sub	r3, r3, #4
     c30:	e083300b 	add	r3, r3, fp
     c34:	e3a0202d 	mov	r2, #45	@ 0x2d
     c38:	e543201c 	strb	r2, [r3, #-28]	@ 0xffffffe4
     c3c:	ea000006 	b	c5c <printint+0x10c>
     c40:	e24b2020 	sub	r2, fp, #32
     c44:	e51b3008 	ldr	r3, [fp, #-8]
     c48:	e0823003 	add	r3, r2, r3
     c4c:	e5d33000 	ldrb	r3, [r3]
     c50:	e1a01003 	mov	r1, r3
     c54:	e51b0028 	ldr	r0, [fp, #-40]	@ 0xffffffd8
     c58:	ebffffae 	bl	b18 <putc>
     c5c:	e51b3008 	ldr	r3, [fp, #-8]
     c60:	e2433001 	sub	r3, r3, #1
     c64:	e50b3008 	str	r3, [fp, #-8]
     c68:	e51b3008 	ldr	r3, [fp, #-8]
     c6c:	e3530000 	cmp	r3, #0
     c70:	aafffff2 	bge	c40 <printint+0xf0>
     c74:	e1a00000 	nop			@ (mov r0, r0)
     c78:	e1a00000 	nop			@ (mov r0, r0)
     c7c:	e24bd004 	sub	sp, fp, #4
     c80:	e8bd8800 	pop	{fp, pc}
     c84:	0000140c 	.word	0x0000140c

00000c88 <printf>:
     c88:	e92d000e 	push	{r1, r2, r3}
     c8c:	e92d4800 	push	{fp, lr}
     c90:	e28db004 	add	fp, sp, #4
     c94:	e24dd024 	sub	sp, sp, #36	@ 0x24
     c98:	e50b0024 	str	r0, [fp, #-36]	@ 0xffffffdc
     c9c:	e3a03000 	mov	r3, #0
     ca0:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     ca4:	e28b3008 	add	r3, fp, #8
     ca8:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     cac:	e3a03000 	mov	r3, #0
     cb0:	e50b3010 	str	r3, [fp, #-16]
     cb4:	ea000074 	b	e8c <printf+0x204>
     cb8:	e59b2004 	ldr	r2, [fp, #4]
     cbc:	e51b3010 	ldr	r3, [fp, #-16]
     cc0:	e0823003 	add	r3, r2, r3
     cc4:	e5d33000 	ldrb	r3, [r3]
     cc8:	e50b301c 	str	r3, [fp, #-28]	@ 0xffffffe4
     ccc:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
     cd0:	e3530000 	cmp	r3, #0
     cd4:	1a00000b 	bne	d08 <printf+0x80>
     cd8:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     cdc:	e3530025 	cmp	r3, #37	@ 0x25
     ce0:	1a000002 	bne	cf0 <printf+0x68>
     ce4:	e3a03025 	mov	r3, #37	@ 0x25
     ce8:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     cec:	ea000063 	b	e80 <printf+0x1f8>
     cf0:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     cf4:	e6ef3073 	uxtb	r3, r3
     cf8:	e1a01003 	mov	r1, r3
     cfc:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     d00:	ebffff84 	bl	b18 <putc>
     d04:	ea00005d 	b	e80 <printf+0x1f8>
     d08:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
     d0c:	e3530025 	cmp	r3, #37	@ 0x25
     d10:	1a00005a 	bne	e80 <printf+0x1f8>
     d14:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     d18:	e3530064 	cmp	r3, #100	@ 0x64
     d1c:	1a00000a 	bne	d4c <printf+0xc4>
     d20:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     d24:	e5933000 	ldr	r3, [r3]
     d28:	e1a01003 	mov	r1, r3
     d2c:	e3a03001 	mov	r3, #1
     d30:	e3a0200a 	mov	r2, #10
     d34:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     d38:	ebffff84 	bl	b50 <printint>
     d3c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     d40:	e2833004 	add	r3, r3, #4
     d44:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     d48:	ea00004a 	b	e78 <printf+0x1f0>
     d4c:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     d50:	e3530078 	cmp	r3, #120	@ 0x78
     d54:	0a000002 	beq	d64 <printf+0xdc>
     d58:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     d5c:	e3530070 	cmp	r3, #112	@ 0x70
     d60:	1a00000a 	bne	d90 <printf+0x108>
     d64:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     d68:	e5933000 	ldr	r3, [r3]
     d6c:	e1a01003 	mov	r1, r3
     d70:	e3a03000 	mov	r3, #0
     d74:	e3a02010 	mov	r2, #16
     d78:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     d7c:	ebffff73 	bl	b50 <printint>
     d80:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     d84:	e2833004 	add	r3, r3, #4
     d88:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     d8c:	ea000039 	b	e78 <printf+0x1f0>
     d90:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     d94:	e3530073 	cmp	r3, #115	@ 0x73
     d98:	1a000018 	bne	e00 <printf+0x178>
     d9c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     da0:	e5933000 	ldr	r3, [r3]
     da4:	e50b300c 	str	r3, [fp, #-12]
     da8:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     dac:	e2833004 	add	r3, r3, #4
     db0:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     db4:	e51b300c 	ldr	r3, [fp, #-12]
     db8:	e3530000 	cmp	r3, #0
     dbc:	1a00000a 	bne	dec <printf+0x164>
     dc0:	e59f30f4 	ldr	r3, [pc, #244]	@ ebc <printf+0x234>
     dc4:	e50b300c 	str	r3, [fp, #-12]
     dc8:	ea000007 	b	dec <printf+0x164>
     dcc:	e51b300c 	ldr	r3, [fp, #-12]
     dd0:	e5d33000 	ldrb	r3, [r3]
     dd4:	e1a01003 	mov	r1, r3
     dd8:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     ddc:	ebffff4d 	bl	b18 <putc>
     de0:	e51b300c 	ldr	r3, [fp, #-12]
     de4:	e2833001 	add	r3, r3, #1
     de8:	e50b300c 	str	r3, [fp, #-12]
     dec:	e51b300c 	ldr	r3, [fp, #-12]
     df0:	e5d33000 	ldrb	r3, [r3]
     df4:	e3530000 	cmp	r3, #0
     df8:	1afffff3 	bne	dcc <printf+0x144>
     dfc:	ea00001d 	b	e78 <printf+0x1f0>
     e00:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     e04:	e3530063 	cmp	r3, #99	@ 0x63
     e08:	1a000009 	bne	e34 <printf+0x1ac>
     e0c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     e10:	e5933000 	ldr	r3, [r3]
     e14:	e6ef3073 	uxtb	r3, r3
     e18:	e1a01003 	mov	r1, r3
     e1c:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     e20:	ebffff3c 	bl	b18 <putc>
     e24:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     e28:	e2833004 	add	r3, r3, #4
     e2c:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     e30:	ea000010 	b	e78 <printf+0x1f0>
     e34:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     e38:	e3530025 	cmp	r3, #37	@ 0x25
     e3c:	1a000005 	bne	e58 <printf+0x1d0>
     e40:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     e44:	e6ef3073 	uxtb	r3, r3
     e48:	e1a01003 	mov	r1, r3
     e4c:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     e50:	ebffff30 	bl	b18 <putc>
     e54:	ea000007 	b	e78 <printf+0x1f0>
     e58:	e3a01025 	mov	r1, #37	@ 0x25
     e5c:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     e60:	ebffff2c 	bl	b18 <putc>
     e64:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     e68:	e6ef3073 	uxtb	r3, r3
     e6c:	e1a01003 	mov	r1, r3
     e70:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     e74:	ebffff27 	bl	b18 <putc>
     e78:	e3a03000 	mov	r3, #0
     e7c:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     e80:	e51b3010 	ldr	r3, [fp, #-16]
     e84:	e2833001 	add	r3, r3, #1
     e88:	e50b3010 	str	r3, [fp, #-16]
     e8c:	e59b2004 	ldr	r2, [fp, #4]
     e90:	e51b3010 	ldr	r3, [fp, #-16]
     e94:	e0823003 	add	r3, r2, r3
     e98:	e5d33000 	ldrb	r3, [r3]
     e9c:	e3530000 	cmp	r3, #0
     ea0:	1affff84 	bne	cb8 <printf+0x30>
     ea4:	e1a00000 	nop			@ (mov r0, r0)
     ea8:	e1a00000 	nop			@ (mov r0, r0)
     eac:	e24bd004 	sub	sp, fp, #4
     eb0:	e8bd4800 	pop	{fp, lr}
     eb4:	e28dd00c 	add	sp, sp, #12
     eb8:	e12fff1e 	bx	lr
     ebc:	00001404 	.word	0x00001404

00000ec0 <free>:
     ec0:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     ec4:	e28db000 	add	fp, sp, #0
     ec8:	e24dd014 	sub	sp, sp, #20
     ecc:	e50b0010 	str	r0, [fp, #-16]
     ed0:	e51b3010 	ldr	r3, [fp, #-16]
     ed4:	e2433008 	sub	r3, r3, #8
     ed8:	e50b300c 	str	r3, [fp, #-12]
     edc:	e59f3154 	ldr	r3, [pc, #340]	@ 1038 <free+0x178>
     ee0:	e5933000 	ldr	r3, [r3]
     ee4:	e50b3008 	str	r3, [fp, #-8]
     ee8:	ea000010 	b	f30 <free+0x70>
     eec:	e51b3008 	ldr	r3, [fp, #-8]
     ef0:	e5933000 	ldr	r3, [r3]
     ef4:	e51b2008 	ldr	r2, [fp, #-8]
     ef8:	e1520003 	cmp	r2, r3
     efc:	3a000008 	bcc	f24 <free+0x64>
     f00:	e51b200c 	ldr	r2, [fp, #-12]
     f04:	e51b3008 	ldr	r3, [fp, #-8]
     f08:	e1520003 	cmp	r2, r3
     f0c:	8a000010 	bhi	f54 <free+0x94>
     f10:	e51b3008 	ldr	r3, [fp, #-8]
     f14:	e5933000 	ldr	r3, [r3]
     f18:	e51b200c 	ldr	r2, [fp, #-12]
     f1c:	e1520003 	cmp	r2, r3
     f20:	3a00000b 	bcc	f54 <free+0x94>
     f24:	e51b3008 	ldr	r3, [fp, #-8]
     f28:	e5933000 	ldr	r3, [r3]
     f2c:	e50b3008 	str	r3, [fp, #-8]
     f30:	e51b200c 	ldr	r2, [fp, #-12]
     f34:	e51b3008 	ldr	r3, [fp, #-8]
     f38:	e1520003 	cmp	r2, r3
     f3c:	9affffea 	bls	eec <free+0x2c>
     f40:	e51b3008 	ldr	r3, [fp, #-8]
     f44:	e5933000 	ldr	r3, [r3]
     f48:	e51b200c 	ldr	r2, [fp, #-12]
     f4c:	e1520003 	cmp	r2, r3
     f50:	2affffe5 	bcs	eec <free+0x2c>
     f54:	e51b300c 	ldr	r3, [fp, #-12]
     f58:	e5933004 	ldr	r3, [r3, #4]
     f5c:	e1a03183 	lsl	r3, r3, #3
     f60:	e51b200c 	ldr	r2, [fp, #-12]
     f64:	e0822003 	add	r2, r2, r3
     f68:	e51b3008 	ldr	r3, [fp, #-8]
     f6c:	e5933000 	ldr	r3, [r3]
     f70:	e1520003 	cmp	r2, r3
     f74:	1a00000d 	bne	fb0 <free+0xf0>
     f78:	e51b300c 	ldr	r3, [fp, #-12]
     f7c:	e5932004 	ldr	r2, [r3, #4]
     f80:	e51b3008 	ldr	r3, [fp, #-8]
     f84:	e5933000 	ldr	r3, [r3]
     f88:	e5933004 	ldr	r3, [r3, #4]
     f8c:	e0822003 	add	r2, r2, r3
     f90:	e51b300c 	ldr	r3, [fp, #-12]
     f94:	e5832004 	str	r2, [r3, #4]
     f98:	e51b3008 	ldr	r3, [fp, #-8]
     f9c:	e5933000 	ldr	r3, [r3]
     fa0:	e5932000 	ldr	r2, [r3]
     fa4:	e51b300c 	ldr	r3, [fp, #-12]
     fa8:	e5832000 	str	r2, [r3]
     fac:	ea000003 	b	fc0 <free+0x100>
     fb0:	e51b3008 	ldr	r3, [fp, #-8]
     fb4:	e5932000 	ldr	r2, [r3]
     fb8:	e51b300c 	ldr	r3, [fp, #-12]
     fbc:	e5832000 	str	r2, [r3]
     fc0:	e51b3008 	ldr	r3, [fp, #-8]
     fc4:	e5933004 	ldr	r3, [r3, #4]
     fc8:	e1a03183 	lsl	r3, r3, #3
     fcc:	e51b2008 	ldr	r2, [fp, #-8]
     fd0:	e0823003 	add	r3, r2, r3
     fd4:	e51b200c 	ldr	r2, [fp, #-12]
     fd8:	e1520003 	cmp	r2, r3
     fdc:	1a00000b 	bne	1010 <free+0x150>
     fe0:	e51b3008 	ldr	r3, [fp, #-8]
     fe4:	e5932004 	ldr	r2, [r3, #4]
     fe8:	e51b300c 	ldr	r3, [fp, #-12]
     fec:	e5933004 	ldr	r3, [r3, #4]
     ff0:	e0822003 	add	r2, r2, r3
     ff4:	e51b3008 	ldr	r3, [fp, #-8]
     ff8:	e5832004 	str	r2, [r3, #4]
     ffc:	e51b300c 	ldr	r3, [fp, #-12]
    1000:	e5932000 	ldr	r2, [r3]
    1004:	e51b3008 	ldr	r3, [fp, #-8]
    1008:	e5832000 	str	r2, [r3]
    100c:	ea000002 	b	101c <free+0x15c>
    1010:	e51b3008 	ldr	r3, [fp, #-8]
    1014:	e51b200c 	ldr	r2, [fp, #-12]
    1018:	e5832000 	str	r2, [r3]
    101c:	e59f2014 	ldr	r2, [pc, #20]	@ 1038 <free+0x178>
    1020:	e51b3008 	ldr	r3, [fp, #-8]
    1024:	e5823000 	str	r3, [r2]
    1028:	e1a00000 	nop			@ (mov r0, r0)
    102c:	e28bd000 	add	sp, fp, #0
    1030:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
    1034:	e12fff1e 	bx	lr
    1038:	00001428 	.word	0x00001428

0000103c <morecore>:
    103c:	e92d4800 	push	{fp, lr}
    1040:	e28db004 	add	fp, sp, #4
    1044:	e24dd010 	sub	sp, sp, #16
    1048:	e50b0010 	str	r0, [fp, #-16]
    104c:	e51b3010 	ldr	r3, [fp, #-16]
    1050:	e3530a01 	cmp	r3, #4096	@ 0x1000
    1054:	2a000001 	bcs	1060 <morecore+0x24>
    1058:	e3a03a01 	mov	r3, #4096	@ 0x1000
    105c:	e50b3010 	str	r3, [fp, #-16]
    1060:	e51b3010 	ldr	r3, [fp, #-16]
    1064:	e1a03183 	lsl	r3, r3, #3
    1068:	e1a00003 	mov	r0, r3
    106c:	ebfffe6a 	bl	a1c <sbrk>
    1070:	e50b0008 	str	r0, [fp, #-8]
    1074:	e51b3008 	ldr	r3, [fp, #-8]
    1078:	e3730001 	cmn	r3, #1
    107c:	1a000001 	bne	1088 <morecore+0x4c>
    1080:	e3a03000 	mov	r3, #0
    1084:	ea00000a 	b	10b4 <morecore+0x78>
    1088:	e51b3008 	ldr	r3, [fp, #-8]
    108c:	e50b300c 	str	r3, [fp, #-12]
    1090:	e51b300c 	ldr	r3, [fp, #-12]
    1094:	e51b2010 	ldr	r2, [fp, #-16]
    1098:	e5832004 	str	r2, [r3, #4]
    109c:	e51b300c 	ldr	r3, [fp, #-12]
    10a0:	e2833008 	add	r3, r3, #8
    10a4:	e1a00003 	mov	r0, r3
    10a8:	ebffff84 	bl	ec0 <free>
    10ac:	e59f300c 	ldr	r3, [pc, #12]	@ 10c0 <morecore+0x84>
    10b0:	e5933000 	ldr	r3, [r3]
    10b4:	e1a00003 	mov	r0, r3
    10b8:	e24bd004 	sub	sp, fp, #4
    10bc:	e8bd8800 	pop	{fp, pc}
    10c0:	00001428 	.word	0x00001428

000010c4 <malloc>:
    10c4:	e92d4800 	push	{fp, lr}
    10c8:	e28db004 	add	fp, sp, #4
    10cc:	e24dd018 	sub	sp, sp, #24
    10d0:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
    10d4:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
    10d8:	e2833007 	add	r3, r3, #7
    10dc:	e1a031a3 	lsr	r3, r3, #3
    10e0:	e2833001 	add	r3, r3, #1
    10e4:	e50b3010 	str	r3, [fp, #-16]
    10e8:	e59f3134 	ldr	r3, [pc, #308]	@ 1224 <malloc+0x160>
    10ec:	e5933000 	ldr	r3, [r3]
    10f0:	e50b300c 	str	r3, [fp, #-12]
    10f4:	e51b300c 	ldr	r3, [fp, #-12]
    10f8:	e3530000 	cmp	r3, #0
    10fc:	1a00000b 	bne	1130 <malloc+0x6c>
    1100:	e59f3120 	ldr	r3, [pc, #288]	@ 1228 <malloc+0x164>
    1104:	e50b300c 	str	r3, [fp, #-12]
    1108:	e59f2114 	ldr	r2, [pc, #276]	@ 1224 <malloc+0x160>
    110c:	e51b300c 	ldr	r3, [fp, #-12]
    1110:	e5823000 	str	r3, [r2]
    1114:	e59f3108 	ldr	r3, [pc, #264]	@ 1224 <malloc+0x160>
    1118:	e5933000 	ldr	r3, [r3]
    111c:	e59f2104 	ldr	r2, [pc, #260]	@ 1228 <malloc+0x164>
    1120:	e5823000 	str	r3, [r2]
    1124:	e59f30fc 	ldr	r3, [pc, #252]	@ 1228 <malloc+0x164>
    1128:	e3a02000 	mov	r2, #0
    112c:	e5832004 	str	r2, [r3, #4]
    1130:	e51b300c 	ldr	r3, [fp, #-12]
    1134:	e5933000 	ldr	r3, [r3]
    1138:	e50b3008 	str	r3, [fp, #-8]
    113c:	e51b3008 	ldr	r3, [fp, #-8]
    1140:	e5933004 	ldr	r3, [r3, #4]
    1144:	e51b2010 	ldr	r2, [fp, #-16]
    1148:	e1520003 	cmp	r2, r3
    114c:	8a00001e 	bhi	11cc <malloc+0x108>
    1150:	e51b3008 	ldr	r3, [fp, #-8]
    1154:	e5933004 	ldr	r3, [r3, #4]
    1158:	e51b2010 	ldr	r2, [fp, #-16]
    115c:	e1520003 	cmp	r2, r3
    1160:	1a000004 	bne	1178 <malloc+0xb4>
    1164:	e51b3008 	ldr	r3, [fp, #-8]
    1168:	e5932000 	ldr	r2, [r3]
    116c:	e51b300c 	ldr	r3, [fp, #-12]
    1170:	e5832000 	str	r2, [r3]
    1174:	ea00000e 	b	11b4 <malloc+0xf0>
    1178:	e51b3008 	ldr	r3, [fp, #-8]
    117c:	e5932004 	ldr	r2, [r3, #4]
    1180:	e51b3010 	ldr	r3, [fp, #-16]
    1184:	e0422003 	sub	r2, r2, r3
    1188:	e51b3008 	ldr	r3, [fp, #-8]
    118c:	e5832004 	str	r2, [r3, #4]
    1190:	e51b3008 	ldr	r3, [fp, #-8]
    1194:	e5933004 	ldr	r3, [r3, #4]
    1198:	e1a03183 	lsl	r3, r3, #3
    119c:	e51b2008 	ldr	r2, [fp, #-8]
    11a0:	e0823003 	add	r3, r2, r3
    11a4:	e50b3008 	str	r3, [fp, #-8]
    11a8:	e51b3008 	ldr	r3, [fp, #-8]
    11ac:	e51b2010 	ldr	r2, [fp, #-16]
    11b0:	e5832004 	str	r2, [r3, #4]
    11b4:	e59f2068 	ldr	r2, [pc, #104]	@ 1224 <malloc+0x160>
    11b8:	e51b300c 	ldr	r3, [fp, #-12]
    11bc:	e5823000 	str	r3, [r2]
    11c0:	e51b3008 	ldr	r3, [fp, #-8]
    11c4:	e2833008 	add	r3, r3, #8
    11c8:	ea000012 	b	1218 <malloc+0x154>
    11cc:	e59f3050 	ldr	r3, [pc, #80]	@ 1224 <malloc+0x160>
    11d0:	e5933000 	ldr	r3, [r3]
    11d4:	e51b2008 	ldr	r2, [fp, #-8]
    11d8:	e1520003 	cmp	r2, r3
    11dc:	1a000007 	bne	1200 <malloc+0x13c>
    11e0:	e51b0010 	ldr	r0, [fp, #-16]
    11e4:	ebffff94 	bl	103c <morecore>
    11e8:	e50b0008 	str	r0, [fp, #-8]
    11ec:	e51b3008 	ldr	r3, [fp, #-8]
    11f0:	e3530000 	cmp	r3, #0
    11f4:	1a000001 	bne	1200 <malloc+0x13c>
    11f8:	e3a03000 	mov	r3, #0
    11fc:	ea000005 	b	1218 <malloc+0x154>
    1200:	e51b3008 	ldr	r3, [fp, #-8]
    1204:	e50b300c 	str	r3, [fp, #-12]
    1208:	e51b3008 	ldr	r3, [fp, #-8]
    120c:	e5933000 	ldr	r3, [r3]
    1210:	e50b3008 	str	r3, [fp, #-8]
    1214:	eaffffc8 	b	113c <malloc+0x78>
    1218:	e1a00003 	mov	r0, r3
    121c:	e24bd004 	sub	sp, fp, #4
    1220:	e8bd8800 	pop	{fp, pc}
    1224:	00001428 	.word	0x00001428
    1228:	00001420 	.word	0x00001420

0000122c <__udivsi3>:
    122c:	e2512001 	subs	r2, r1, #1
    1230:	012fff1e 	bxeq	lr
    1234:	3a000036 	bcc	1314 <__udivsi3+0xe8>
    1238:	e1500001 	cmp	r0, r1
    123c:	9a000022 	bls	12cc <__udivsi3+0xa0>
    1240:	e1110002 	tst	r1, r2
    1244:	0a000023 	beq	12d8 <__udivsi3+0xac>
    1248:	e311020e 	tst	r1, #-536870912	@ 0xe0000000
    124c:	01a01181 	lsleq	r1, r1, #3
    1250:	03a03008 	moveq	r3, #8
    1254:	13a03001 	movne	r3, #1
    1258:	e3510201 	cmp	r1, #268435456	@ 0x10000000
    125c:	31510000 	cmpcc	r1, r0
    1260:	31a01201 	lslcc	r1, r1, #4
    1264:	31a03203 	lslcc	r3, r3, #4
    1268:	3afffffa 	bcc	1258 <__udivsi3+0x2c>
    126c:	e3510102 	cmp	r1, #-2147483648	@ 0x80000000
    1270:	31510000 	cmpcc	r1, r0
    1274:	31a01081 	lslcc	r1, r1, #1
    1278:	31a03083 	lslcc	r3, r3, #1
    127c:	3afffffa 	bcc	126c <__udivsi3+0x40>
    1280:	e3a02000 	mov	r2, #0
    1284:	e1500001 	cmp	r0, r1
    1288:	20400001 	subcs	r0, r0, r1
    128c:	21822003 	orrcs	r2, r2, r3
    1290:	e15000a1 	cmp	r0, r1, lsr #1
    1294:	204000a1 	subcs	r0, r0, r1, lsr #1
    1298:	218220a3 	orrcs	r2, r2, r3, lsr #1
    129c:	e1500121 	cmp	r0, r1, lsr #2
    12a0:	20400121 	subcs	r0, r0, r1, lsr #2
    12a4:	21822123 	orrcs	r2, r2, r3, lsr #2
    12a8:	e15001a1 	cmp	r0, r1, lsr #3
    12ac:	204001a1 	subcs	r0, r0, r1, lsr #3
    12b0:	218221a3 	orrcs	r2, r2, r3, lsr #3
    12b4:	e3500000 	cmp	r0, #0
    12b8:	11b03223 	lsrsne	r3, r3, #4
    12bc:	11a01221 	lsrne	r1, r1, #4
    12c0:	1affffef 	bne	1284 <__udivsi3+0x58>
    12c4:	e1a00002 	mov	r0, r2
    12c8:	e12fff1e 	bx	lr
    12cc:	03a00001 	moveq	r0, #1
    12d0:	13a00000 	movne	r0, #0
    12d4:	e12fff1e 	bx	lr
    12d8:	e3510801 	cmp	r1, #65536	@ 0x10000
    12dc:	21a01821 	lsrcs	r1, r1, #16
    12e0:	23a02010 	movcs	r2, #16
    12e4:	33a02000 	movcc	r2, #0
    12e8:	e3510c01 	cmp	r1, #256	@ 0x100
    12ec:	21a01421 	lsrcs	r1, r1, #8
    12f0:	22822008 	addcs	r2, r2, #8
    12f4:	e3510010 	cmp	r1, #16
    12f8:	21a01221 	lsrcs	r1, r1, #4
    12fc:	22822004 	addcs	r2, r2, #4
    1300:	e3510004 	cmp	r1, #4
    1304:	82822003 	addhi	r2, r2, #3
    1308:	908220a1 	addls	r2, r2, r1, lsr #1
    130c:	e1a00230 	lsr	r0, r0, r2
    1310:	e12fff1e 	bx	lr
    1314:	e3500000 	cmp	r0, #0
    1318:	13e00000 	mvnne	r0, #0
    131c:	ea000007 	b	1340 <__aeabi_idiv0>

00001320 <__aeabi_uidivmod>:
    1320:	e3510000 	cmp	r1, #0
    1324:	0afffffa 	beq	1314 <__udivsi3+0xe8>
    1328:	e92d4003 	push	{r0, r1, lr}
    132c:	ebffffbe 	bl	122c <__udivsi3>
    1330:	e8bd4006 	pop	{r1, r2, lr}
    1334:	e0030092 	mul	r3, r2, r0
    1338:	e0411003 	sub	r1, r1, r3
    133c:	e12fff1e 	bx	lr

00001340 <__aeabi_idiv0>:
    1340:	e12fff1e 	bx	lr
