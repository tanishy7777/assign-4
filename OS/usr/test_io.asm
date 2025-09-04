
_test_io:     file format elf32-littlearm


Disassembly of section .text:

00000000 <io_operation>:
       0:	e92d4800 	push	{fp, lr}
       4:	e28db004 	add	fp, sp, #4
       8:	e24ddfe2 	sub	sp, sp, #904	@ 0x388
       c:	e1a03000 	mov	r3, r0
      10:	e54b3385 	strb	r3, [fp, #-901]	@ 0xfffffc7b
      14:	e55b3385 	ldrb	r3, [fp, #-901]	@ 0xfffffc7b
      18:	e1a02003 	mov	r2, r3
      1c:	e59f108c 	ldr	r1, [pc, #140]	@ b0 <io_operation+0xb0>
      20:	e3a00001 	mov	r0, #1
      24:	eb000348 	bl	d4c <printf>
      28:	e59f1084 	ldr	r1, [pc, #132]	@ b4 <io_operation+0xb4>
      2c:	e59f0084 	ldr	r0, [pc, #132]	@ b8 <io_operation+0xb8>
      30:	eb000259 	bl	99c <open>
      34:	e50b000c 	str	r0, [fp, #-12]
      38:	e51b300c 	ldr	r3, [fp, #-12]
      3c:	e3530000 	cmp	r3, #0
      40:	aa000003 	bge	54 <io_operation+0x54>
      44:	e59f1070 	ldr	r1, [pc, #112]	@ bc <io_operation+0xbc>
      48:	e3a00002 	mov	r0, #2
      4c:	eb00033e 	bl	d4c <printf>
      50:	eb000209 	bl	87c <exit>
      54:	e51b000c 	ldr	r0, [fp, #-12]
      58:	eb000234 	bl	930 <close>
      5c:	e3a03000 	mov	r3, #0
      60:	e50b3008 	str	r3, [fp, #-8]
      64:	ea000007 	b	88 <io_operation+0x88>
      68:	e24b2fe1 	sub	r2, fp, #900	@ 0x384
      6c:	e51b3008 	ldr	r3, [fp, #-8]
      70:	e0823003 	add	r3, r2, r3
      74:	e3a02061 	mov	r2, #97	@ 0x61
      78:	e5c32000 	strb	r2, [r3]
      7c:	e51b3008 	ldr	r3, [fp, #-8]
      80:	e2833001 	add	r3, r3, #1
      84:	e50b3008 	str	r3, [fp, #-8]
      88:	e51b3008 	ldr	r3, [fp, #-8]
      8c:	e3530fde 	cmp	r3, #888	@ 0x378
      90:	bafffff4 	blt	68 <io_operation+0x68>
      94:	e24b3fe1 	sub	r3, fp, #900	@ 0x384
      98:	e1a01003 	mov	r1, r3
      9c:	e51b000c 	ldr	r0, [fp, #-12]
      a0:	eb000329 	bl	d4c <printf>
      a4:	e1a00000 	nop			@ (mov r0, r0)
      a8:	e24bd004 	sub	sp, fp, #4
      ac:	e8bd8800 	pop	{fp, pc}
      b0:	00001408 	.word	0x00001408
      b4:	00000201 	.word	0x00000201
      b8:	00001424 	.word	0x00001424
      bc:	0000142c 	.word	0x0000142c

000000c0 <main>:
      c0:	e92d4800 	push	{fp, lr}
      c4:	e28db004 	add	fp, sp, #4
      c8:	e24dde52 	sub	sp, sp, #1312	@ 0x520
      cc:	e24dd008 	sub	sp, sp, #8
      d0:	e50b0518 	str	r0, [fp, #-1304]	@ 0xfffffae8
      d4:	e50b151c 	str	r1, [fp, #-1308]	@ 0xfffffae4
      d8:	eb0001de 	bl	858 <fork>
      dc:	e50b000c 	str	r0, [fp, #-12]
      e0:	e51b300c 	ldr	r3, [fp, #-12]
      e4:	e3530000 	cmp	r3, #0
      e8:	1a000006 	bne	108 <main+0x48>
      ec:	e59f1260 	ldr	r1, [pc, #608]	@ 354 <main+0x294>
      f0:	e3a00001 	mov	r0, #1
      f4:	eb000314 	bl	d4c <printf>
      f8:	e3a00041 	mov	r0, #65	@ 0x41
      fc:	ebffffbf 	bl	0 <io_operation>
     100:	e1a00000 	nop			@ (mov r0, r0)
     104:	eafffffd 	b	100 <main+0x40>
     108:	e51b300c 	ldr	r3, [fp, #-12]
     10c:	e3530000 	cmp	r3, #0
     110:	aa000003 	bge	124 <main+0x64>
     114:	e59f123c 	ldr	r1, [pc, #572]	@ 358 <main+0x298>
     118:	e3a00001 	mov	r0, #1
     11c:	eb00030a 	bl	d4c <printf>
     120:	ea000005 	b	13c <main+0x7c>
     124:	e59f1230 	ldr	r1, [pc, #560]	@ 35c <main+0x29c>
     128:	e3a00001 	mov	r0, #1
     12c:	eb000306 	bl	d4c <printf>
     130:	e51b100c 	ldr	r1, [fp, #-12]
     134:	e3a00010 	mov	r0, #16
     138:	eb000295 	bl	b94 <setticket>
     13c:	eb0001c5 	bl	858 <fork>
     140:	e50b0010 	str	r0, [fp, #-16]
     144:	e51b3010 	ldr	r3, [fp, #-16]
     148:	e3530000 	cmp	r3, #0
     14c:	1a000004 	bne	164 <main+0xa4>
     150:	e59f1208 	ldr	r1, [pc, #520]	@ 360 <main+0x2a0>
     154:	e3a00001 	mov	r0, #1
     158:	eb0002fb 	bl	d4c <printf>
     15c:	e1a00000 	nop			@ (mov r0, r0)
     160:	eafffffd 	b	15c <main+0x9c>
     164:	e51b3010 	ldr	r3, [fp, #-16]
     168:	e3530000 	cmp	r3, #0
     16c:	aa000003 	bge	180 <main+0xc0>
     170:	e59f11e0 	ldr	r1, [pc, #480]	@ 358 <main+0x298>
     174:	e3a00001 	mov	r0, #1
     178:	eb0002f3 	bl	d4c <printf>
     17c:	ea000005 	b	198 <main+0xd8>
     180:	e59f11dc 	ldr	r1, [pc, #476]	@ 364 <main+0x2a4>
     184:	e3a00001 	mov	r0, #1
     188:	eb0002ef 	bl	d4c <printf>
     18c:	e51b1010 	ldr	r1, [fp, #-16]
     190:	e3a00004 	mov	r0, #4
     194:	eb00027e 	bl	b94 <setticket>
     198:	eb0001ae 	bl	858 <fork>
     19c:	e50b0014 	str	r0, [fp, #-20]	@ 0xffffffec
     1a0:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
     1a4:	e3530000 	cmp	r3, #0
     1a8:	1a000008 	bne	1d0 <main+0x110>
     1ac:	e59f11b4 	ldr	r1, [pc, #436]	@ 368 <main+0x2a8>
     1b0:	e3a00001 	mov	r0, #1
     1b4:	eb0002e4 	bl	d4c <printf>
     1b8:	e3a00043 	mov	r0, #67	@ 0x43
     1bc:	ebffff8f 	bl	0 <io_operation>
     1c0:	e3a00043 	mov	r0, #67	@ 0x43
     1c4:	ebffff8d 	bl	0 <io_operation>
     1c8:	e1a00000 	nop			@ (mov r0, r0)
     1cc:	eafffffd 	b	1c8 <main+0x108>
     1d0:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
     1d4:	e3530000 	cmp	r3, #0
     1d8:	aa000003 	bge	1ec <main+0x12c>
     1dc:	e59f1174 	ldr	r1, [pc, #372]	@ 358 <main+0x298>
     1e0:	e3a00001 	mov	r0, #1
     1e4:	eb0002d8 	bl	d4c <printf>
     1e8:	ea000005 	b	204 <main+0x144>
     1ec:	e59f1178 	ldr	r1, [pc, #376]	@ 36c <main+0x2ac>
     1f0:	e3a00001 	mov	r0, #1
     1f4:	eb0002d4 	bl	d4c <printf>
     1f8:	e51b1014 	ldr	r1, [fp, #-20]	@ 0xffffffec
     1fc:	e3a00050 	mov	r0, #80	@ 0x50
     200:	eb000263 	bl	b94 <setticket>
     204:	e3a00064 	mov	r0, #100	@ 0x64
     208:	eb00023d 	bl	b04 <sleep>
     20c:	e24b3e51 	sub	r3, fp, #1296	@ 0x510
     210:	e2433004 	sub	r3, r3, #4
     214:	e1a00003 	mov	r0, r3
     218:	eb000266 	bl	bb8 <getpinfo>
     21c:	e1a03000 	mov	r3, r0
     220:	e3530000 	cmp	r3, #0
     224:	aa000003 	bge	238 <main+0x178>
     228:	e59f1140 	ldr	r1, [pc, #320]	@ 370 <main+0x2b0>
     22c:	e3a00001 	mov	r0, #1
     230:	eb0002c5 	bl	d4c <printf>
     234:	eb000190 	bl	87c <exit>
     238:	e59f1134 	ldr	r1, [pc, #308]	@ 374 <main+0x2b4>
     23c:	e3a00001 	mov	r0, #1
     240:	eb0002c1 	bl	d4c <printf>
     244:	e59f112c 	ldr	r1, [pc, #300]	@ 378 <main+0x2b8>
     248:	e3a00001 	mov	r0, #1
     24c:	eb0002be 	bl	d4c <printf>
     250:	e3a03000 	mov	r3, #0
     254:	e50b3008 	str	r3, [fp, #-8]
     258:	ea000030 	b	320 <main+0x260>
     25c:	e51b3008 	ldr	r3, [fp, #-8]
     260:	e1a03103 	lsl	r3, r3, #2
     264:	e2433004 	sub	r3, r3, #4
     268:	e083300b 	add	r3, r3, fp
     26c:	e5133510 	ldr	r3, [r3, #-1296]	@ 0xfffffaf0
     270:	e3530000 	cmp	r3, #0
     274:	0a000025 	beq	310 <main+0x250>
     278:	e51b3008 	ldr	r3, [fp, #-8]
     27c:	e1a03103 	lsl	r3, r3, #2
     280:	e2433004 	sub	r3, r3, #4
     284:	e083300b 	add	r3, r3, fp
     288:	e5130510 	ldr	r0, [r3, #-1296]	@ 0xfffffaf0
     28c:	e51b3008 	ldr	r3, [fp, #-8]
     290:	e2833040 	add	r3, r3, #64	@ 0x40
     294:	e1a03103 	lsl	r3, r3, #2
     298:	e2433004 	sub	r3, r3, #4
     29c:	e083300b 	add	r3, r3, fp
     2a0:	e513c510 	ldr	ip, [r3, #-1296]	@ 0xfffffaf0
     2a4:	e51b3008 	ldr	r3, [fp, #-8]
     2a8:	e2833080 	add	r3, r3, #128	@ 0x80
     2ac:	e1a03103 	lsl	r3, r3, #2
     2b0:	e2433004 	sub	r3, r3, #4
     2b4:	e083300b 	add	r3, r3, fp
     2b8:	e5132510 	ldr	r2, [r3, #-1296]	@ 0xfffffaf0
     2bc:	e51b3008 	ldr	r3, [fp, #-8]
     2c0:	e28330c0 	add	r3, r3, #192	@ 0xc0
     2c4:	e1a03103 	lsl	r3, r3, #2
     2c8:	e2433004 	sub	r3, r3, #4
     2cc:	e083300b 	add	r3, r3, fp
     2d0:	e5131510 	ldr	r1, [r3, #-1296]	@ 0xfffffaf0
     2d4:	e51b3008 	ldr	r3, [fp, #-8]
     2d8:	e2833c01 	add	r3, r3, #256	@ 0x100
     2dc:	e1a03103 	lsl	r3, r3, #2
     2e0:	e2433004 	sub	r3, r3, #4
     2e4:	e083300b 	add	r3, r3, fp
     2e8:	e5133510 	ldr	r3, [r3, #-1296]	@ 0xfffffaf0
     2ec:	e58d3008 	str	r3, [sp, #8]
     2f0:	e58d1004 	str	r1, [sp, #4]
     2f4:	e58d2000 	str	r2, [sp]
     2f8:	e1a0300c 	mov	r3, ip
     2fc:	e1a02000 	mov	r2, r0
     300:	e59f1074 	ldr	r1, [pc, #116]	@ 37c <main+0x2bc>
     304:	e3a00001 	mov	r0, #1
     308:	eb00028f 	bl	d4c <printf>
     30c:	ea000000 	b	314 <main+0x254>
     310:	e1a00000 	nop			@ (mov r0, r0)
     314:	e51b3008 	ldr	r3, [fp, #-8]
     318:	e2833001 	add	r3, r3, #1
     31c:	e50b3008 	str	r3, [fp, #-8]
     320:	e51b3008 	ldr	r3, [fp, #-8]
     324:	e353003f 	cmp	r3, #63	@ 0x3f
     328:	daffffcb 	ble	25c <main+0x19c>
     32c:	e51b000c 	ldr	r0, [fp, #-12]
     330:	eb000187 	bl	954 <kill>
     334:	e51b0010 	ldr	r0, [fp, #-16]
     338:	eb000185 	bl	954 <kill>
     33c:	e51b0014 	ldr	r0, [fp, #-20]	@ 0xffffffec
     340:	eb000183 	bl	954 <kill>
     344:	eb000155 	bl	8a0 <wait>
     348:	eb000154 	bl	8a0 <wait>
     34c:	eb000153 	bl	8a0 <wait>
     350:	eb000149 	bl	87c <exit>
     354:	0000143c 	.word	0x0000143c
     358:	00001448 	.word	0x00001448
     35c:	00001458 	.word	0x00001458
     360:	00001464 	.word	0x00001464
     364:	00001470 	.word	0x00001470
     368:	0000147c 	.word	0x0000147c
     36c:	00001488 	.word	0x00001488
     370:	00001494 	.word	0x00001494
     374:	000014a8 	.word	0x000014a8
     378:	000014bc 	.word	0x000014bc
     37c:	000014e8 	.word	0x000014e8

00000380 <strcpy>:
     380:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     384:	e28db000 	add	fp, sp, #0
     388:	e24dd014 	sub	sp, sp, #20
     38c:	e50b0010 	str	r0, [fp, #-16]
     390:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
     394:	e51b3010 	ldr	r3, [fp, #-16]
     398:	e50b3008 	str	r3, [fp, #-8]
     39c:	e1a00000 	nop			@ (mov r0, r0)
     3a0:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
     3a4:	e2823001 	add	r3, r2, #1
     3a8:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     3ac:	e51b3010 	ldr	r3, [fp, #-16]
     3b0:	e2831001 	add	r1, r3, #1
     3b4:	e50b1010 	str	r1, [fp, #-16]
     3b8:	e5d22000 	ldrb	r2, [r2]
     3bc:	e5c32000 	strb	r2, [r3]
     3c0:	e5d33000 	ldrb	r3, [r3]
     3c4:	e3530000 	cmp	r3, #0
     3c8:	1afffff4 	bne	3a0 <strcpy+0x20>
     3cc:	e51b3008 	ldr	r3, [fp, #-8]
     3d0:	e1a00003 	mov	r0, r3
     3d4:	e28bd000 	add	sp, fp, #0
     3d8:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     3dc:	e12fff1e 	bx	lr

000003e0 <strcmp>:
     3e0:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     3e4:	e28db000 	add	fp, sp, #0
     3e8:	e24dd00c 	sub	sp, sp, #12
     3ec:	e50b0008 	str	r0, [fp, #-8]
     3f0:	e50b100c 	str	r1, [fp, #-12]
     3f4:	ea000005 	b	410 <strcmp+0x30>
     3f8:	e51b3008 	ldr	r3, [fp, #-8]
     3fc:	e2833001 	add	r3, r3, #1
     400:	e50b3008 	str	r3, [fp, #-8]
     404:	e51b300c 	ldr	r3, [fp, #-12]
     408:	e2833001 	add	r3, r3, #1
     40c:	e50b300c 	str	r3, [fp, #-12]
     410:	e51b3008 	ldr	r3, [fp, #-8]
     414:	e5d33000 	ldrb	r3, [r3]
     418:	e3530000 	cmp	r3, #0
     41c:	0a000005 	beq	438 <strcmp+0x58>
     420:	e51b3008 	ldr	r3, [fp, #-8]
     424:	e5d32000 	ldrb	r2, [r3]
     428:	e51b300c 	ldr	r3, [fp, #-12]
     42c:	e5d33000 	ldrb	r3, [r3]
     430:	e1520003 	cmp	r2, r3
     434:	0affffef 	beq	3f8 <strcmp+0x18>
     438:	e51b3008 	ldr	r3, [fp, #-8]
     43c:	e5d33000 	ldrb	r3, [r3]
     440:	e1a02003 	mov	r2, r3
     444:	e51b300c 	ldr	r3, [fp, #-12]
     448:	e5d33000 	ldrb	r3, [r3]
     44c:	e0423003 	sub	r3, r2, r3
     450:	e1a00003 	mov	r0, r3
     454:	e28bd000 	add	sp, fp, #0
     458:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     45c:	e12fff1e 	bx	lr

00000460 <strlen>:
     460:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     464:	e28db000 	add	fp, sp, #0
     468:	e24dd014 	sub	sp, sp, #20
     46c:	e50b0010 	str	r0, [fp, #-16]
     470:	e3a03000 	mov	r3, #0
     474:	e50b3008 	str	r3, [fp, #-8]
     478:	ea000002 	b	488 <strlen+0x28>
     47c:	e51b3008 	ldr	r3, [fp, #-8]
     480:	e2833001 	add	r3, r3, #1
     484:	e50b3008 	str	r3, [fp, #-8]
     488:	e51b3008 	ldr	r3, [fp, #-8]
     48c:	e51b2010 	ldr	r2, [fp, #-16]
     490:	e0823003 	add	r3, r2, r3
     494:	e5d33000 	ldrb	r3, [r3]
     498:	e3530000 	cmp	r3, #0
     49c:	1afffff6 	bne	47c <strlen+0x1c>
     4a0:	e51b3008 	ldr	r3, [fp, #-8]
     4a4:	e1a00003 	mov	r0, r3
     4a8:	e28bd000 	add	sp, fp, #0
     4ac:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     4b0:	e12fff1e 	bx	lr

000004b4 <memset>:
     4b4:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     4b8:	e28db000 	add	fp, sp, #0
     4bc:	e24dd024 	sub	sp, sp, #36	@ 0x24
     4c0:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
     4c4:	e50b101c 	str	r1, [fp, #-28]	@ 0xffffffe4
     4c8:	e50b2020 	str	r2, [fp, #-32]	@ 0xffffffe0
     4cc:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     4d0:	e50b3008 	str	r3, [fp, #-8]
     4d4:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     4d8:	e54b300d 	strb	r3, [fp, #-13]
     4dc:	e55b200d 	ldrb	r2, [fp, #-13]
     4e0:	e1a03002 	mov	r3, r2
     4e4:	e1a03403 	lsl	r3, r3, #8
     4e8:	e0833002 	add	r3, r3, r2
     4ec:	e1a03803 	lsl	r3, r3, #16
     4f0:	e1a02003 	mov	r2, r3
     4f4:	e55b300d 	ldrb	r3, [fp, #-13]
     4f8:	e1a03403 	lsl	r3, r3, #8
     4fc:	e1822003 	orr	r2, r2, r3
     500:	e55b300d 	ldrb	r3, [fp, #-13]
     504:	e1823003 	orr	r3, r2, r3
     508:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     50c:	ea000008 	b	534 <memset+0x80>
     510:	e51b3008 	ldr	r3, [fp, #-8]
     514:	e55b200d 	ldrb	r2, [fp, #-13]
     518:	e5c32000 	strb	r2, [r3]
     51c:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     520:	e2433001 	sub	r3, r3, #1
     524:	e50b3020 	str	r3, [fp, #-32]	@ 0xffffffe0
     528:	e51b3008 	ldr	r3, [fp, #-8]
     52c:	e2833001 	add	r3, r3, #1
     530:	e50b3008 	str	r3, [fp, #-8]
     534:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     538:	e3530000 	cmp	r3, #0
     53c:	0a000003 	beq	550 <memset+0x9c>
     540:	e51b3008 	ldr	r3, [fp, #-8]
     544:	e2033003 	and	r3, r3, #3
     548:	e3530000 	cmp	r3, #0
     54c:	1affffef 	bne	510 <memset+0x5c>
     550:	e51b3008 	ldr	r3, [fp, #-8]
     554:	e50b300c 	str	r3, [fp, #-12]
     558:	ea000008 	b	580 <memset+0xcc>
     55c:	e51b300c 	ldr	r3, [fp, #-12]
     560:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
     564:	e5832000 	str	r2, [r3]
     568:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     56c:	e2433004 	sub	r3, r3, #4
     570:	e50b3020 	str	r3, [fp, #-32]	@ 0xffffffe0
     574:	e51b300c 	ldr	r3, [fp, #-12]
     578:	e2833004 	add	r3, r3, #4
     57c:	e50b300c 	str	r3, [fp, #-12]
     580:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     584:	e3530003 	cmp	r3, #3
     588:	8afffff3 	bhi	55c <memset+0xa8>
     58c:	e51b300c 	ldr	r3, [fp, #-12]
     590:	e50b3008 	str	r3, [fp, #-8]
     594:	ea000008 	b	5bc <memset+0x108>
     598:	e51b3008 	ldr	r3, [fp, #-8]
     59c:	e55b200d 	ldrb	r2, [fp, #-13]
     5a0:	e5c32000 	strb	r2, [r3]
     5a4:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     5a8:	e2433001 	sub	r3, r3, #1
     5ac:	e50b3020 	str	r3, [fp, #-32]	@ 0xffffffe0
     5b0:	e51b3008 	ldr	r3, [fp, #-8]
     5b4:	e2833001 	add	r3, r3, #1
     5b8:	e50b3008 	str	r3, [fp, #-8]
     5bc:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     5c0:	e3530000 	cmp	r3, #0
     5c4:	1afffff3 	bne	598 <memset+0xe4>
     5c8:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     5cc:	e1a00003 	mov	r0, r3
     5d0:	e28bd000 	add	sp, fp, #0
     5d4:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     5d8:	e12fff1e 	bx	lr

000005dc <strchr>:
     5dc:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     5e0:	e28db000 	add	fp, sp, #0
     5e4:	e24dd00c 	sub	sp, sp, #12
     5e8:	e50b0008 	str	r0, [fp, #-8]
     5ec:	e1a03001 	mov	r3, r1
     5f0:	e54b3009 	strb	r3, [fp, #-9]
     5f4:	ea000009 	b	620 <strchr+0x44>
     5f8:	e51b3008 	ldr	r3, [fp, #-8]
     5fc:	e5d33000 	ldrb	r3, [r3]
     600:	e55b2009 	ldrb	r2, [fp, #-9]
     604:	e1520003 	cmp	r2, r3
     608:	1a000001 	bne	614 <strchr+0x38>
     60c:	e51b3008 	ldr	r3, [fp, #-8]
     610:	ea000007 	b	634 <strchr+0x58>
     614:	e51b3008 	ldr	r3, [fp, #-8]
     618:	e2833001 	add	r3, r3, #1
     61c:	e50b3008 	str	r3, [fp, #-8]
     620:	e51b3008 	ldr	r3, [fp, #-8]
     624:	e5d33000 	ldrb	r3, [r3]
     628:	e3530000 	cmp	r3, #0
     62c:	1afffff1 	bne	5f8 <strchr+0x1c>
     630:	e3a03000 	mov	r3, #0
     634:	e1a00003 	mov	r0, r3
     638:	e28bd000 	add	sp, fp, #0
     63c:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     640:	e12fff1e 	bx	lr

00000644 <gets>:
     644:	e92d4800 	push	{fp, lr}
     648:	e28db004 	add	fp, sp, #4
     64c:	e24dd018 	sub	sp, sp, #24
     650:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
     654:	e50b101c 	str	r1, [fp, #-28]	@ 0xffffffe4
     658:	e3a03000 	mov	r3, #0
     65c:	e50b3008 	str	r3, [fp, #-8]
     660:	ea000016 	b	6c0 <gets+0x7c>
     664:	e24b300d 	sub	r3, fp, #13
     668:	e3a02001 	mov	r2, #1
     66c:	e1a01003 	mov	r1, r3
     670:	e3a00000 	mov	r0, #0
     674:	eb00009b 	bl	8e8 <read>
     678:	e50b000c 	str	r0, [fp, #-12]
     67c:	e51b300c 	ldr	r3, [fp, #-12]
     680:	e3530000 	cmp	r3, #0
     684:	da000013 	ble	6d8 <gets+0x94>
     688:	e51b3008 	ldr	r3, [fp, #-8]
     68c:	e2832001 	add	r2, r3, #1
     690:	e50b2008 	str	r2, [fp, #-8]
     694:	e1a02003 	mov	r2, r3
     698:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     69c:	e0833002 	add	r3, r3, r2
     6a0:	e55b200d 	ldrb	r2, [fp, #-13]
     6a4:	e5c32000 	strb	r2, [r3]
     6a8:	e55b300d 	ldrb	r3, [fp, #-13]
     6ac:	e353000a 	cmp	r3, #10
     6b0:	0a000009 	beq	6dc <gets+0x98>
     6b4:	e55b300d 	ldrb	r3, [fp, #-13]
     6b8:	e353000d 	cmp	r3, #13
     6bc:	0a000006 	beq	6dc <gets+0x98>
     6c0:	e51b3008 	ldr	r3, [fp, #-8]
     6c4:	e2833001 	add	r3, r3, #1
     6c8:	e51b201c 	ldr	r2, [fp, #-28]	@ 0xffffffe4
     6cc:	e1520003 	cmp	r2, r3
     6d0:	caffffe3 	bgt	664 <gets+0x20>
     6d4:	ea000000 	b	6dc <gets+0x98>
     6d8:	e1a00000 	nop			@ (mov r0, r0)
     6dc:	e51b3008 	ldr	r3, [fp, #-8]
     6e0:	e51b2018 	ldr	r2, [fp, #-24]	@ 0xffffffe8
     6e4:	e0823003 	add	r3, r2, r3
     6e8:	e3a02000 	mov	r2, #0
     6ec:	e5c32000 	strb	r2, [r3]
     6f0:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     6f4:	e1a00003 	mov	r0, r3
     6f8:	e24bd004 	sub	sp, fp, #4
     6fc:	e8bd8800 	pop	{fp, pc}

00000700 <stat>:
     700:	e92d4800 	push	{fp, lr}
     704:	e28db004 	add	fp, sp, #4
     708:	e24dd010 	sub	sp, sp, #16
     70c:	e50b0010 	str	r0, [fp, #-16]
     710:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
     714:	e3a01000 	mov	r1, #0
     718:	e51b0010 	ldr	r0, [fp, #-16]
     71c:	eb00009e 	bl	99c <open>
     720:	e50b0008 	str	r0, [fp, #-8]
     724:	e51b3008 	ldr	r3, [fp, #-8]
     728:	e3530000 	cmp	r3, #0
     72c:	aa000001 	bge	738 <stat+0x38>
     730:	e3e03000 	mvn	r3, #0
     734:	ea000006 	b	754 <stat+0x54>
     738:	e51b1014 	ldr	r1, [fp, #-20]	@ 0xffffffec
     73c:	e51b0008 	ldr	r0, [fp, #-8]
     740:	eb0000b0 	bl	a08 <fstat>
     744:	e50b000c 	str	r0, [fp, #-12]
     748:	e51b0008 	ldr	r0, [fp, #-8]
     74c:	eb000077 	bl	930 <close>
     750:	e51b300c 	ldr	r3, [fp, #-12]
     754:	e1a00003 	mov	r0, r3
     758:	e24bd004 	sub	sp, fp, #4
     75c:	e8bd8800 	pop	{fp, pc}

00000760 <atoi>:
     760:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     764:	e28db000 	add	fp, sp, #0
     768:	e24dd014 	sub	sp, sp, #20
     76c:	e50b0010 	str	r0, [fp, #-16]
     770:	e3a03000 	mov	r3, #0
     774:	e50b3008 	str	r3, [fp, #-8]
     778:	ea00000c 	b	7b0 <atoi+0x50>
     77c:	e51b2008 	ldr	r2, [fp, #-8]
     780:	e1a03002 	mov	r3, r2
     784:	e1a03103 	lsl	r3, r3, #2
     788:	e0833002 	add	r3, r3, r2
     78c:	e1a03083 	lsl	r3, r3, #1
     790:	e1a01003 	mov	r1, r3
     794:	e51b3010 	ldr	r3, [fp, #-16]
     798:	e2832001 	add	r2, r3, #1
     79c:	e50b2010 	str	r2, [fp, #-16]
     7a0:	e5d33000 	ldrb	r3, [r3]
     7a4:	e0813003 	add	r3, r1, r3
     7a8:	e2433030 	sub	r3, r3, #48	@ 0x30
     7ac:	e50b3008 	str	r3, [fp, #-8]
     7b0:	e51b3010 	ldr	r3, [fp, #-16]
     7b4:	e5d33000 	ldrb	r3, [r3]
     7b8:	e353002f 	cmp	r3, #47	@ 0x2f
     7bc:	9a000003 	bls	7d0 <atoi+0x70>
     7c0:	e51b3010 	ldr	r3, [fp, #-16]
     7c4:	e5d33000 	ldrb	r3, [r3]
     7c8:	e3530039 	cmp	r3, #57	@ 0x39
     7cc:	9affffea 	bls	77c <atoi+0x1c>
     7d0:	e51b3008 	ldr	r3, [fp, #-8]
     7d4:	e1a00003 	mov	r0, r3
     7d8:	e28bd000 	add	sp, fp, #0
     7dc:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     7e0:	e12fff1e 	bx	lr

000007e4 <memmove>:
     7e4:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     7e8:	e28db000 	add	fp, sp, #0
     7ec:	e24dd01c 	sub	sp, sp, #28
     7f0:	e50b0010 	str	r0, [fp, #-16]
     7f4:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
     7f8:	e50b2018 	str	r2, [fp, #-24]	@ 0xffffffe8
     7fc:	e51b3010 	ldr	r3, [fp, #-16]
     800:	e50b3008 	str	r3, [fp, #-8]
     804:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
     808:	e50b300c 	str	r3, [fp, #-12]
     80c:	ea000007 	b	830 <memmove+0x4c>
     810:	e51b200c 	ldr	r2, [fp, #-12]
     814:	e2823001 	add	r3, r2, #1
     818:	e50b300c 	str	r3, [fp, #-12]
     81c:	e51b3008 	ldr	r3, [fp, #-8]
     820:	e2831001 	add	r1, r3, #1
     824:	e50b1008 	str	r1, [fp, #-8]
     828:	e5d22000 	ldrb	r2, [r2]
     82c:	e5c32000 	strb	r2, [r3]
     830:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     834:	e2432001 	sub	r2, r3, #1
     838:	e50b2018 	str	r2, [fp, #-24]	@ 0xffffffe8
     83c:	e3530000 	cmp	r3, #0
     840:	cafffff2 	bgt	810 <memmove+0x2c>
     844:	e51b3010 	ldr	r3, [fp, #-16]
     848:	e1a00003 	mov	r0, r3
     84c:	e28bd000 	add	sp, fp, #0
     850:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     854:	e12fff1e 	bx	lr

00000858 <fork>:
     858:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     85c:	e1a04003 	mov	r4, r3
     860:	e1a03002 	mov	r3, r2
     864:	e1a02001 	mov	r2, r1
     868:	e1a01000 	mov	r1, r0
     86c:	e3a00001 	mov	r0, #1
     870:	ef000000 	svc	0x00000000
     874:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     878:	e12fff1e 	bx	lr

0000087c <exit>:
     87c:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     880:	e1a04003 	mov	r4, r3
     884:	e1a03002 	mov	r3, r2
     888:	e1a02001 	mov	r2, r1
     88c:	e1a01000 	mov	r1, r0
     890:	e3a00002 	mov	r0, #2
     894:	ef000000 	svc	0x00000000
     898:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     89c:	e12fff1e 	bx	lr

000008a0 <wait>:
     8a0:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     8a4:	e1a04003 	mov	r4, r3
     8a8:	e1a03002 	mov	r3, r2
     8ac:	e1a02001 	mov	r2, r1
     8b0:	e1a01000 	mov	r1, r0
     8b4:	e3a00003 	mov	r0, #3
     8b8:	ef000000 	svc	0x00000000
     8bc:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     8c0:	e12fff1e 	bx	lr

000008c4 <pipe>:
     8c4:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     8c8:	e1a04003 	mov	r4, r3
     8cc:	e1a03002 	mov	r3, r2
     8d0:	e1a02001 	mov	r2, r1
     8d4:	e1a01000 	mov	r1, r0
     8d8:	e3a00004 	mov	r0, #4
     8dc:	ef000000 	svc	0x00000000
     8e0:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     8e4:	e12fff1e 	bx	lr

000008e8 <read>:
     8e8:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     8ec:	e1a04003 	mov	r4, r3
     8f0:	e1a03002 	mov	r3, r2
     8f4:	e1a02001 	mov	r2, r1
     8f8:	e1a01000 	mov	r1, r0
     8fc:	e3a00005 	mov	r0, #5
     900:	ef000000 	svc	0x00000000
     904:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     908:	e12fff1e 	bx	lr

0000090c <write>:
     90c:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     910:	e1a04003 	mov	r4, r3
     914:	e1a03002 	mov	r3, r2
     918:	e1a02001 	mov	r2, r1
     91c:	e1a01000 	mov	r1, r0
     920:	e3a00010 	mov	r0, #16
     924:	ef000000 	svc	0x00000000
     928:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     92c:	e12fff1e 	bx	lr

00000930 <close>:
     930:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     934:	e1a04003 	mov	r4, r3
     938:	e1a03002 	mov	r3, r2
     93c:	e1a02001 	mov	r2, r1
     940:	e1a01000 	mov	r1, r0
     944:	e3a00015 	mov	r0, #21
     948:	ef000000 	svc	0x00000000
     94c:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     950:	e12fff1e 	bx	lr

00000954 <kill>:
     954:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     958:	e1a04003 	mov	r4, r3
     95c:	e1a03002 	mov	r3, r2
     960:	e1a02001 	mov	r2, r1
     964:	e1a01000 	mov	r1, r0
     968:	e3a00006 	mov	r0, #6
     96c:	ef000000 	svc	0x00000000
     970:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     974:	e12fff1e 	bx	lr

00000978 <exec>:
     978:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     97c:	e1a04003 	mov	r4, r3
     980:	e1a03002 	mov	r3, r2
     984:	e1a02001 	mov	r2, r1
     988:	e1a01000 	mov	r1, r0
     98c:	e3a00007 	mov	r0, #7
     990:	ef000000 	svc	0x00000000
     994:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     998:	e12fff1e 	bx	lr

0000099c <open>:
     99c:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     9a0:	e1a04003 	mov	r4, r3
     9a4:	e1a03002 	mov	r3, r2
     9a8:	e1a02001 	mov	r2, r1
     9ac:	e1a01000 	mov	r1, r0
     9b0:	e3a0000f 	mov	r0, #15
     9b4:	ef000000 	svc	0x00000000
     9b8:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     9bc:	e12fff1e 	bx	lr

000009c0 <mknod>:
     9c0:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     9c4:	e1a04003 	mov	r4, r3
     9c8:	e1a03002 	mov	r3, r2
     9cc:	e1a02001 	mov	r2, r1
     9d0:	e1a01000 	mov	r1, r0
     9d4:	e3a00011 	mov	r0, #17
     9d8:	ef000000 	svc	0x00000000
     9dc:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     9e0:	e12fff1e 	bx	lr

000009e4 <unlink>:
     9e4:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     9e8:	e1a04003 	mov	r4, r3
     9ec:	e1a03002 	mov	r3, r2
     9f0:	e1a02001 	mov	r2, r1
     9f4:	e1a01000 	mov	r1, r0
     9f8:	e3a00012 	mov	r0, #18
     9fc:	ef000000 	svc	0x00000000
     a00:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     a04:	e12fff1e 	bx	lr

00000a08 <fstat>:
     a08:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     a0c:	e1a04003 	mov	r4, r3
     a10:	e1a03002 	mov	r3, r2
     a14:	e1a02001 	mov	r2, r1
     a18:	e1a01000 	mov	r1, r0
     a1c:	e3a00008 	mov	r0, #8
     a20:	ef000000 	svc	0x00000000
     a24:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     a28:	e12fff1e 	bx	lr

00000a2c <link>:
     a2c:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     a30:	e1a04003 	mov	r4, r3
     a34:	e1a03002 	mov	r3, r2
     a38:	e1a02001 	mov	r2, r1
     a3c:	e1a01000 	mov	r1, r0
     a40:	e3a00013 	mov	r0, #19
     a44:	ef000000 	svc	0x00000000
     a48:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     a4c:	e12fff1e 	bx	lr

00000a50 <mkdir>:
     a50:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     a54:	e1a04003 	mov	r4, r3
     a58:	e1a03002 	mov	r3, r2
     a5c:	e1a02001 	mov	r2, r1
     a60:	e1a01000 	mov	r1, r0
     a64:	e3a00014 	mov	r0, #20
     a68:	ef000000 	svc	0x00000000
     a6c:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     a70:	e12fff1e 	bx	lr

00000a74 <chdir>:
     a74:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     a78:	e1a04003 	mov	r4, r3
     a7c:	e1a03002 	mov	r3, r2
     a80:	e1a02001 	mov	r2, r1
     a84:	e1a01000 	mov	r1, r0
     a88:	e3a00009 	mov	r0, #9
     a8c:	ef000000 	svc	0x00000000
     a90:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     a94:	e12fff1e 	bx	lr

00000a98 <dup>:
     a98:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     a9c:	e1a04003 	mov	r4, r3
     aa0:	e1a03002 	mov	r3, r2
     aa4:	e1a02001 	mov	r2, r1
     aa8:	e1a01000 	mov	r1, r0
     aac:	e3a0000a 	mov	r0, #10
     ab0:	ef000000 	svc	0x00000000
     ab4:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     ab8:	e12fff1e 	bx	lr

00000abc <getpid>:
     abc:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     ac0:	e1a04003 	mov	r4, r3
     ac4:	e1a03002 	mov	r3, r2
     ac8:	e1a02001 	mov	r2, r1
     acc:	e1a01000 	mov	r1, r0
     ad0:	e3a0000b 	mov	r0, #11
     ad4:	ef000000 	svc	0x00000000
     ad8:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     adc:	e12fff1e 	bx	lr

00000ae0 <sbrk>:
     ae0:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     ae4:	e1a04003 	mov	r4, r3
     ae8:	e1a03002 	mov	r3, r2
     aec:	e1a02001 	mov	r2, r1
     af0:	e1a01000 	mov	r1, r0
     af4:	e3a0000c 	mov	r0, #12
     af8:	ef000000 	svc	0x00000000
     afc:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     b00:	e12fff1e 	bx	lr

00000b04 <sleep>:
     b04:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     b08:	e1a04003 	mov	r4, r3
     b0c:	e1a03002 	mov	r3, r2
     b10:	e1a02001 	mov	r2, r1
     b14:	e1a01000 	mov	r1, r0
     b18:	e3a0000d 	mov	r0, #13
     b1c:	ef000000 	svc	0x00000000
     b20:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     b24:	e12fff1e 	bx	lr

00000b28 <uptime>:
     b28:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     b2c:	e1a04003 	mov	r4, r3
     b30:	e1a03002 	mov	r3, r2
     b34:	e1a02001 	mov	r2, r1
     b38:	e1a01000 	mov	r1, r0
     b3c:	e3a0000e 	mov	r0, #14
     b40:	ef000000 	svc	0x00000000
     b44:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     b48:	e12fff1e 	bx	lr

00000b4c <disproc>:
     b4c:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     b50:	e1a04003 	mov	r4, r3
     b54:	e1a03002 	mov	r3, r2
     b58:	e1a02001 	mov	r2, r1
     b5c:	e1a01000 	mov	r1, r0
     b60:	e3a00016 	mov	r0, #22
     b64:	ef000000 	svc	0x00000000
     b68:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     b6c:	e12fff1e 	bx	lr

00000b70 <srand>:
     b70:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     b74:	e1a04003 	mov	r4, r3
     b78:	e1a03002 	mov	r3, r2
     b7c:	e1a02001 	mov	r2, r1
     b80:	e1a01000 	mov	r1, r0
     b84:	e3a00017 	mov	r0, #23
     b88:	ef000000 	svc	0x00000000
     b8c:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     b90:	e12fff1e 	bx	lr

00000b94 <setticket>:
     b94:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     b98:	e1a04003 	mov	r4, r3
     b9c:	e1a03002 	mov	r3, r2
     ba0:	e1a02001 	mov	r2, r1
     ba4:	e1a01000 	mov	r1, r0
     ba8:	e3a00018 	mov	r0, #24
     bac:	ef000000 	svc	0x00000000
     bb0:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     bb4:	e12fff1e 	bx	lr

00000bb8 <getpinfo>:
     bb8:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     bbc:	e1a04003 	mov	r4, r3
     bc0:	e1a03002 	mov	r3, r2
     bc4:	e1a02001 	mov	r2, r1
     bc8:	e1a01000 	mov	r1, r0
     bcc:	e3a00019 	mov	r0, #25
     bd0:	ef000000 	svc	0x00000000
     bd4:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     bd8:	e12fff1e 	bx	lr

00000bdc <putc>:
     bdc:	e92d4800 	push	{fp, lr}
     be0:	e28db004 	add	fp, sp, #4
     be4:	e24dd008 	sub	sp, sp, #8
     be8:	e50b0008 	str	r0, [fp, #-8]
     bec:	e1a03001 	mov	r3, r1
     bf0:	e54b3009 	strb	r3, [fp, #-9]
     bf4:	e24b3009 	sub	r3, fp, #9
     bf8:	e3a02001 	mov	r2, #1
     bfc:	e1a01003 	mov	r1, r3
     c00:	e51b0008 	ldr	r0, [fp, #-8]
     c04:	ebffff40 	bl	90c <write>
     c08:	e1a00000 	nop			@ (mov r0, r0)
     c0c:	e24bd004 	sub	sp, fp, #4
     c10:	e8bd8800 	pop	{fp, pc}

00000c14 <printint>:
     c14:	e92d4800 	push	{fp, lr}
     c18:	e28db004 	add	fp, sp, #4
     c1c:	e24dd030 	sub	sp, sp, #48	@ 0x30
     c20:	e50b0028 	str	r0, [fp, #-40]	@ 0xffffffd8
     c24:	e50b102c 	str	r1, [fp, #-44]	@ 0xffffffd4
     c28:	e50b2030 	str	r2, [fp, #-48]	@ 0xffffffd0
     c2c:	e50b3034 	str	r3, [fp, #-52]	@ 0xffffffcc
     c30:	e3a03000 	mov	r3, #0
     c34:	e50b300c 	str	r3, [fp, #-12]
     c38:	e51b3034 	ldr	r3, [fp, #-52]	@ 0xffffffcc
     c3c:	e3530000 	cmp	r3, #0
     c40:	0a000008 	beq	c68 <printint+0x54>
     c44:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
     c48:	e3530000 	cmp	r3, #0
     c4c:	aa000005 	bge	c68 <printint+0x54>
     c50:	e3a03001 	mov	r3, #1
     c54:	e50b300c 	str	r3, [fp, #-12]
     c58:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
     c5c:	e2633000 	rsb	r3, r3, #0
     c60:	e50b3010 	str	r3, [fp, #-16]
     c64:	ea000001 	b	c70 <printint+0x5c>
     c68:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
     c6c:	e50b3010 	str	r3, [fp, #-16]
     c70:	e3a03000 	mov	r3, #0
     c74:	e50b3008 	str	r3, [fp, #-8]
     c78:	e51b2030 	ldr	r2, [fp, #-48]	@ 0xffffffd0
     c7c:	e51b3010 	ldr	r3, [fp, #-16]
     c80:	e1a01002 	mov	r1, r2
     c84:	e1a00003 	mov	r0, r3
     c88:	eb0001d5 	bl	13e4 <__aeabi_uidivmod>
     c8c:	e1a03001 	mov	r3, r1
     c90:	e1a01003 	mov	r1, r3
     c94:	e51b3008 	ldr	r3, [fp, #-8]
     c98:	e2832001 	add	r2, r3, #1
     c9c:	e50b2008 	str	r2, [fp, #-8]
     ca0:	e59f20a0 	ldr	r2, [pc, #160]	@ d48 <printint+0x134>
     ca4:	e7d22001 	ldrb	r2, [r2, r1]
     ca8:	e2433004 	sub	r3, r3, #4
     cac:	e083300b 	add	r3, r3, fp
     cb0:	e543201c 	strb	r2, [r3, #-28]	@ 0xffffffe4
     cb4:	e51b3030 	ldr	r3, [fp, #-48]	@ 0xffffffd0
     cb8:	e1a01003 	mov	r1, r3
     cbc:	e51b0010 	ldr	r0, [fp, #-16]
     cc0:	eb00018a 	bl	12f0 <__udivsi3>
     cc4:	e1a03000 	mov	r3, r0
     cc8:	e50b3010 	str	r3, [fp, #-16]
     ccc:	e51b3010 	ldr	r3, [fp, #-16]
     cd0:	e3530000 	cmp	r3, #0
     cd4:	1affffe7 	bne	c78 <printint+0x64>
     cd8:	e51b300c 	ldr	r3, [fp, #-12]
     cdc:	e3530000 	cmp	r3, #0
     ce0:	0a00000e 	beq	d20 <printint+0x10c>
     ce4:	e51b3008 	ldr	r3, [fp, #-8]
     ce8:	e2832001 	add	r2, r3, #1
     cec:	e50b2008 	str	r2, [fp, #-8]
     cf0:	e2433004 	sub	r3, r3, #4
     cf4:	e083300b 	add	r3, r3, fp
     cf8:	e3a0202d 	mov	r2, #45	@ 0x2d
     cfc:	e543201c 	strb	r2, [r3, #-28]	@ 0xffffffe4
     d00:	ea000006 	b	d20 <printint+0x10c>
     d04:	e24b2020 	sub	r2, fp, #32
     d08:	e51b3008 	ldr	r3, [fp, #-8]
     d0c:	e0823003 	add	r3, r2, r3
     d10:	e5d33000 	ldrb	r3, [r3]
     d14:	e1a01003 	mov	r1, r3
     d18:	e51b0028 	ldr	r0, [fp, #-40]	@ 0xffffffd8
     d1c:	ebffffae 	bl	bdc <putc>
     d20:	e51b3008 	ldr	r3, [fp, #-8]
     d24:	e2433001 	sub	r3, r3, #1
     d28:	e50b3008 	str	r3, [fp, #-8]
     d2c:	e51b3008 	ldr	r3, [fp, #-8]
     d30:	e3530000 	cmp	r3, #0
     d34:	aafffff2 	bge	d04 <printint+0xf0>
     d38:	e1a00000 	nop			@ (mov r0, r0)
     d3c:	e1a00000 	nop			@ (mov r0, r0)
     d40:	e24bd004 	sub	sp, fp, #4
     d44:	e8bd8800 	pop	{fp, pc}
     d48:	00001504 	.word	0x00001504

00000d4c <printf>:
     d4c:	e92d000e 	push	{r1, r2, r3}
     d50:	e92d4800 	push	{fp, lr}
     d54:	e28db004 	add	fp, sp, #4
     d58:	e24dd024 	sub	sp, sp, #36	@ 0x24
     d5c:	e50b0024 	str	r0, [fp, #-36]	@ 0xffffffdc
     d60:	e3a03000 	mov	r3, #0
     d64:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     d68:	e28b3008 	add	r3, fp, #8
     d6c:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     d70:	e3a03000 	mov	r3, #0
     d74:	e50b3010 	str	r3, [fp, #-16]
     d78:	ea000074 	b	f50 <printf+0x204>
     d7c:	e59b2004 	ldr	r2, [fp, #4]
     d80:	e51b3010 	ldr	r3, [fp, #-16]
     d84:	e0823003 	add	r3, r2, r3
     d88:	e5d33000 	ldrb	r3, [r3]
     d8c:	e50b301c 	str	r3, [fp, #-28]	@ 0xffffffe4
     d90:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
     d94:	e3530000 	cmp	r3, #0
     d98:	1a00000b 	bne	dcc <printf+0x80>
     d9c:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     da0:	e3530025 	cmp	r3, #37	@ 0x25
     da4:	1a000002 	bne	db4 <printf+0x68>
     da8:	e3a03025 	mov	r3, #37	@ 0x25
     dac:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     db0:	ea000063 	b	f44 <printf+0x1f8>
     db4:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     db8:	e6ef3073 	uxtb	r3, r3
     dbc:	e1a01003 	mov	r1, r3
     dc0:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     dc4:	ebffff84 	bl	bdc <putc>
     dc8:	ea00005d 	b	f44 <printf+0x1f8>
     dcc:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
     dd0:	e3530025 	cmp	r3, #37	@ 0x25
     dd4:	1a00005a 	bne	f44 <printf+0x1f8>
     dd8:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     ddc:	e3530064 	cmp	r3, #100	@ 0x64
     de0:	1a00000a 	bne	e10 <printf+0xc4>
     de4:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     de8:	e5933000 	ldr	r3, [r3]
     dec:	e1a01003 	mov	r1, r3
     df0:	e3a03001 	mov	r3, #1
     df4:	e3a0200a 	mov	r2, #10
     df8:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     dfc:	ebffff84 	bl	c14 <printint>
     e00:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     e04:	e2833004 	add	r3, r3, #4
     e08:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     e0c:	ea00004a 	b	f3c <printf+0x1f0>
     e10:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     e14:	e3530078 	cmp	r3, #120	@ 0x78
     e18:	0a000002 	beq	e28 <printf+0xdc>
     e1c:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     e20:	e3530070 	cmp	r3, #112	@ 0x70
     e24:	1a00000a 	bne	e54 <printf+0x108>
     e28:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     e2c:	e5933000 	ldr	r3, [r3]
     e30:	e1a01003 	mov	r1, r3
     e34:	e3a03000 	mov	r3, #0
     e38:	e3a02010 	mov	r2, #16
     e3c:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     e40:	ebffff73 	bl	c14 <printint>
     e44:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     e48:	e2833004 	add	r3, r3, #4
     e4c:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     e50:	ea000039 	b	f3c <printf+0x1f0>
     e54:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     e58:	e3530073 	cmp	r3, #115	@ 0x73
     e5c:	1a000018 	bne	ec4 <printf+0x178>
     e60:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     e64:	e5933000 	ldr	r3, [r3]
     e68:	e50b300c 	str	r3, [fp, #-12]
     e6c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     e70:	e2833004 	add	r3, r3, #4
     e74:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     e78:	e51b300c 	ldr	r3, [fp, #-12]
     e7c:	e3530000 	cmp	r3, #0
     e80:	1a00000a 	bne	eb0 <printf+0x164>
     e84:	e59f30f4 	ldr	r3, [pc, #244]	@ f80 <printf+0x234>
     e88:	e50b300c 	str	r3, [fp, #-12]
     e8c:	ea000007 	b	eb0 <printf+0x164>
     e90:	e51b300c 	ldr	r3, [fp, #-12]
     e94:	e5d33000 	ldrb	r3, [r3]
     e98:	e1a01003 	mov	r1, r3
     e9c:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     ea0:	ebffff4d 	bl	bdc <putc>
     ea4:	e51b300c 	ldr	r3, [fp, #-12]
     ea8:	e2833001 	add	r3, r3, #1
     eac:	e50b300c 	str	r3, [fp, #-12]
     eb0:	e51b300c 	ldr	r3, [fp, #-12]
     eb4:	e5d33000 	ldrb	r3, [r3]
     eb8:	e3530000 	cmp	r3, #0
     ebc:	1afffff3 	bne	e90 <printf+0x144>
     ec0:	ea00001d 	b	f3c <printf+0x1f0>
     ec4:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     ec8:	e3530063 	cmp	r3, #99	@ 0x63
     ecc:	1a000009 	bne	ef8 <printf+0x1ac>
     ed0:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     ed4:	e5933000 	ldr	r3, [r3]
     ed8:	e6ef3073 	uxtb	r3, r3
     edc:	e1a01003 	mov	r1, r3
     ee0:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     ee4:	ebffff3c 	bl	bdc <putc>
     ee8:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     eec:	e2833004 	add	r3, r3, #4
     ef0:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     ef4:	ea000010 	b	f3c <printf+0x1f0>
     ef8:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     efc:	e3530025 	cmp	r3, #37	@ 0x25
     f00:	1a000005 	bne	f1c <printf+0x1d0>
     f04:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     f08:	e6ef3073 	uxtb	r3, r3
     f0c:	e1a01003 	mov	r1, r3
     f10:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     f14:	ebffff30 	bl	bdc <putc>
     f18:	ea000007 	b	f3c <printf+0x1f0>
     f1c:	e3a01025 	mov	r1, #37	@ 0x25
     f20:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     f24:	ebffff2c 	bl	bdc <putc>
     f28:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     f2c:	e6ef3073 	uxtb	r3, r3
     f30:	e1a01003 	mov	r1, r3
     f34:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     f38:	ebffff27 	bl	bdc <putc>
     f3c:	e3a03000 	mov	r3, #0
     f40:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     f44:	e51b3010 	ldr	r3, [fp, #-16]
     f48:	e2833001 	add	r3, r3, #1
     f4c:	e50b3010 	str	r3, [fp, #-16]
     f50:	e59b2004 	ldr	r2, [fp, #4]
     f54:	e51b3010 	ldr	r3, [fp, #-16]
     f58:	e0823003 	add	r3, r2, r3
     f5c:	e5d33000 	ldrb	r3, [r3]
     f60:	e3530000 	cmp	r3, #0
     f64:	1affff84 	bne	d7c <printf+0x30>
     f68:	e1a00000 	nop			@ (mov r0, r0)
     f6c:	e1a00000 	nop			@ (mov r0, r0)
     f70:	e24bd004 	sub	sp, fp, #4
     f74:	e8bd4800 	pop	{fp, lr}
     f78:	e28dd00c 	add	sp, sp, #12
     f7c:	e12fff1e 	bx	lr
     f80:	000014fc 	.word	0x000014fc

00000f84 <free>:
     f84:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     f88:	e28db000 	add	fp, sp, #0
     f8c:	e24dd014 	sub	sp, sp, #20
     f90:	e50b0010 	str	r0, [fp, #-16]
     f94:	e51b3010 	ldr	r3, [fp, #-16]
     f98:	e2433008 	sub	r3, r3, #8
     f9c:	e50b300c 	str	r3, [fp, #-12]
     fa0:	e59f3154 	ldr	r3, [pc, #340]	@ 10fc <free+0x178>
     fa4:	e5933000 	ldr	r3, [r3]
     fa8:	e50b3008 	str	r3, [fp, #-8]
     fac:	ea000010 	b	ff4 <free+0x70>
     fb0:	e51b3008 	ldr	r3, [fp, #-8]
     fb4:	e5933000 	ldr	r3, [r3]
     fb8:	e51b2008 	ldr	r2, [fp, #-8]
     fbc:	e1520003 	cmp	r2, r3
     fc0:	3a000008 	bcc	fe8 <free+0x64>
     fc4:	e51b200c 	ldr	r2, [fp, #-12]
     fc8:	e51b3008 	ldr	r3, [fp, #-8]
     fcc:	e1520003 	cmp	r2, r3
     fd0:	8a000010 	bhi	1018 <free+0x94>
     fd4:	e51b3008 	ldr	r3, [fp, #-8]
     fd8:	e5933000 	ldr	r3, [r3]
     fdc:	e51b200c 	ldr	r2, [fp, #-12]
     fe0:	e1520003 	cmp	r2, r3
     fe4:	3a00000b 	bcc	1018 <free+0x94>
     fe8:	e51b3008 	ldr	r3, [fp, #-8]
     fec:	e5933000 	ldr	r3, [r3]
     ff0:	e50b3008 	str	r3, [fp, #-8]
     ff4:	e51b200c 	ldr	r2, [fp, #-12]
     ff8:	e51b3008 	ldr	r3, [fp, #-8]
     ffc:	e1520003 	cmp	r2, r3
    1000:	9affffea 	bls	fb0 <free+0x2c>
    1004:	e51b3008 	ldr	r3, [fp, #-8]
    1008:	e5933000 	ldr	r3, [r3]
    100c:	e51b200c 	ldr	r2, [fp, #-12]
    1010:	e1520003 	cmp	r2, r3
    1014:	2affffe5 	bcs	fb0 <free+0x2c>
    1018:	e51b300c 	ldr	r3, [fp, #-12]
    101c:	e5933004 	ldr	r3, [r3, #4]
    1020:	e1a03183 	lsl	r3, r3, #3
    1024:	e51b200c 	ldr	r2, [fp, #-12]
    1028:	e0822003 	add	r2, r2, r3
    102c:	e51b3008 	ldr	r3, [fp, #-8]
    1030:	e5933000 	ldr	r3, [r3]
    1034:	e1520003 	cmp	r2, r3
    1038:	1a00000d 	bne	1074 <free+0xf0>
    103c:	e51b300c 	ldr	r3, [fp, #-12]
    1040:	e5932004 	ldr	r2, [r3, #4]
    1044:	e51b3008 	ldr	r3, [fp, #-8]
    1048:	e5933000 	ldr	r3, [r3]
    104c:	e5933004 	ldr	r3, [r3, #4]
    1050:	e0822003 	add	r2, r2, r3
    1054:	e51b300c 	ldr	r3, [fp, #-12]
    1058:	e5832004 	str	r2, [r3, #4]
    105c:	e51b3008 	ldr	r3, [fp, #-8]
    1060:	e5933000 	ldr	r3, [r3]
    1064:	e5932000 	ldr	r2, [r3]
    1068:	e51b300c 	ldr	r3, [fp, #-12]
    106c:	e5832000 	str	r2, [r3]
    1070:	ea000003 	b	1084 <free+0x100>
    1074:	e51b3008 	ldr	r3, [fp, #-8]
    1078:	e5932000 	ldr	r2, [r3]
    107c:	e51b300c 	ldr	r3, [fp, #-12]
    1080:	e5832000 	str	r2, [r3]
    1084:	e51b3008 	ldr	r3, [fp, #-8]
    1088:	e5933004 	ldr	r3, [r3, #4]
    108c:	e1a03183 	lsl	r3, r3, #3
    1090:	e51b2008 	ldr	r2, [fp, #-8]
    1094:	e0823003 	add	r3, r2, r3
    1098:	e51b200c 	ldr	r2, [fp, #-12]
    109c:	e1520003 	cmp	r2, r3
    10a0:	1a00000b 	bne	10d4 <free+0x150>
    10a4:	e51b3008 	ldr	r3, [fp, #-8]
    10a8:	e5932004 	ldr	r2, [r3, #4]
    10ac:	e51b300c 	ldr	r3, [fp, #-12]
    10b0:	e5933004 	ldr	r3, [r3, #4]
    10b4:	e0822003 	add	r2, r2, r3
    10b8:	e51b3008 	ldr	r3, [fp, #-8]
    10bc:	e5832004 	str	r2, [r3, #4]
    10c0:	e51b300c 	ldr	r3, [fp, #-12]
    10c4:	e5932000 	ldr	r2, [r3]
    10c8:	e51b3008 	ldr	r3, [fp, #-8]
    10cc:	e5832000 	str	r2, [r3]
    10d0:	ea000002 	b	10e0 <free+0x15c>
    10d4:	e51b3008 	ldr	r3, [fp, #-8]
    10d8:	e51b200c 	ldr	r2, [fp, #-12]
    10dc:	e5832000 	str	r2, [r3]
    10e0:	e59f2014 	ldr	r2, [pc, #20]	@ 10fc <free+0x178>
    10e4:	e51b3008 	ldr	r3, [fp, #-8]
    10e8:	e5823000 	str	r3, [r2]
    10ec:	e1a00000 	nop			@ (mov r0, r0)
    10f0:	e28bd000 	add	sp, fp, #0
    10f4:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
    10f8:	e12fff1e 	bx	lr
    10fc:	00001520 	.word	0x00001520

00001100 <morecore>:
    1100:	e92d4800 	push	{fp, lr}
    1104:	e28db004 	add	fp, sp, #4
    1108:	e24dd010 	sub	sp, sp, #16
    110c:	e50b0010 	str	r0, [fp, #-16]
    1110:	e51b3010 	ldr	r3, [fp, #-16]
    1114:	e3530a01 	cmp	r3, #4096	@ 0x1000
    1118:	2a000001 	bcs	1124 <morecore+0x24>
    111c:	e3a03a01 	mov	r3, #4096	@ 0x1000
    1120:	e50b3010 	str	r3, [fp, #-16]
    1124:	e51b3010 	ldr	r3, [fp, #-16]
    1128:	e1a03183 	lsl	r3, r3, #3
    112c:	e1a00003 	mov	r0, r3
    1130:	ebfffe6a 	bl	ae0 <sbrk>
    1134:	e50b0008 	str	r0, [fp, #-8]
    1138:	e51b3008 	ldr	r3, [fp, #-8]
    113c:	e3730001 	cmn	r3, #1
    1140:	1a000001 	bne	114c <morecore+0x4c>
    1144:	e3a03000 	mov	r3, #0
    1148:	ea00000a 	b	1178 <morecore+0x78>
    114c:	e51b3008 	ldr	r3, [fp, #-8]
    1150:	e50b300c 	str	r3, [fp, #-12]
    1154:	e51b300c 	ldr	r3, [fp, #-12]
    1158:	e51b2010 	ldr	r2, [fp, #-16]
    115c:	e5832004 	str	r2, [r3, #4]
    1160:	e51b300c 	ldr	r3, [fp, #-12]
    1164:	e2833008 	add	r3, r3, #8
    1168:	e1a00003 	mov	r0, r3
    116c:	ebffff84 	bl	f84 <free>
    1170:	e59f300c 	ldr	r3, [pc, #12]	@ 1184 <morecore+0x84>
    1174:	e5933000 	ldr	r3, [r3]
    1178:	e1a00003 	mov	r0, r3
    117c:	e24bd004 	sub	sp, fp, #4
    1180:	e8bd8800 	pop	{fp, pc}
    1184:	00001520 	.word	0x00001520

00001188 <malloc>:
    1188:	e92d4800 	push	{fp, lr}
    118c:	e28db004 	add	fp, sp, #4
    1190:	e24dd018 	sub	sp, sp, #24
    1194:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
    1198:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
    119c:	e2833007 	add	r3, r3, #7
    11a0:	e1a031a3 	lsr	r3, r3, #3
    11a4:	e2833001 	add	r3, r3, #1
    11a8:	e50b3010 	str	r3, [fp, #-16]
    11ac:	e59f3134 	ldr	r3, [pc, #308]	@ 12e8 <malloc+0x160>
    11b0:	e5933000 	ldr	r3, [r3]
    11b4:	e50b300c 	str	r3, [fp, #-12]
    11b8:	e51b300c 	ldr	r3, [fp, #-12]
    11bc:	e3530000 	cmp	r3, #0
    11c0:	1a00000b 	bne	11f4 <malloc+0x6c>
    11c4:	e59f3120 	ldr	r3, [pc, #288]	@ 12ec <malloc+0x164>
    11c8:	e50b300c 	str	r3, [fp, #-12]
    11cc:	e59f2114 	ldr	r2, [pc, #276]	@ 12e8 <malloc+0x160>
    11d0:	e51b300c 	ldr	r3, [fp, #-12]
    11d4:	e5823000 	str	r3, [r2]
    11d8:	e59f3108 	ldr	r3, [pc, #264]	@ 12e8 <malloc+0x160>
    11dc:	e5933000 	ldr	r3, [r3]
    11e0:	e59f2104 	ldr	r2, [pc, #260]	@ 12ec <malloc+0x164>
    11e4:	e5823000 	str	r3, [r2]
    11e8:	e59f30fc 	ldr	r3, [pc, #252]	@ 12ec <malloc+0x164>
    11ec:	e3a02000 	mov	r2, #0
    11f0:	e5832004 	str	r2, [r3, #4]
    11f4:	e51b300c 	ldr	r3, [fp, #-12]
    11f8:	e5933000 	ldr	r3, [r3]
    11fc:	e50b3008 	str	r3, [fp, #-8]
    1200:	e51b3008 	ldr	r3, [fp, #-8]
    1204:	e5933004 	ldr	r3, [r3, #4]
    1208:	e51b2010 	ldr	r2, [fp, #-16]
    120c:	e1520003 	cmp	r2, r3
    1210:	8a00001e 	bhi	1290 <malloc+0x108>
    1214:	e51b3008 	ldr	r3, [fp, #-8]
    1218:	e5933004 	ldr	r3, [r3, #4]
    121c:	e51b2010 	ldr	r2, [fp, #-16]
    1220:	e1520003 	cmp	r2, r3
    1224:	1a000004 	bne	123c <malloc+0xb4>
    1228:	e51b3008 	ldr	r3, [fp, #-8]
    122c:	e5932000 	ldr	r2, [r3]
    1230:	e51b300c 	ldr	r3, [fp, #-12]
    1234:	e5832000 	str	r2, [r3]
    1238:	ea00000e 	b	1278 <malloc+0xf0>
    123c:	e51b3008 	ldr	r3, [fp, #-8]
    1240:	e5932004 	ldr	r2, [r3, #4]
    1244:	e51b3010 	ldr	r3, [fp, #-16]
    1248:	e0422003 	sub	r2, r2, r3
    124c:	e51b3008 	ldr	r3, [fp, #-8]
    1250:	e5832004 	str	r2, [r3, #4]
    1254:	e51b3008 	ldr	r3, [fp, #-8]
    1258:	e5933004 	ldr	r3, [r3, #4]
    125c:	e1a03183 	lsl	r3, r3, #3
    1260:	e51b2008 	ldr	r2, [fp, #-8]
    1264:	e0823003 	add	r3, r2, r3
    1268:	e50b3008 	str	r3, [fp, #-8]
    126c:	e51b3008 	ldr	r3, [fp, #-8]
    1270:	e51b2010 	ldr	r2, [fp, #-16]
    1274:	e5832004 	str	r2, [r3, #4]
    1278:	e59f2068 	ldr	r2, [pc, #104]	@ 12e8 <malloc+0x160>
    127c:	e51b300c 	ldr	r3, [fp, #-12]
    1280:	e5823000 	str	r3, [r2]
    1284:	e51b3008 	ldr	r3, [fp, #-8]
    1288:	e2833008 	add	r3, r3, #8
    128c:	ea000012 	b	12dc <malloc+0x154>
    1290:	e59f3050 	ldr	r3, [pc, #80]	@ 12e8 <malloc+0x160>
    1294:	e5933000 	ldr	r3, [r3]
    1298:	e51b2008 	ldr	r2, [fp, #-8]
    129c:	e1520003 	cmp	r2, r3
    12a0:	1a000007 	bne	12c4 <malloc+0x13c>
    12a4:	e51b0010 	ldr	r0, [fp, #-16]
    12a8:	ebffff94 	bl	1100 <morecore>
    12ac:	e50b0008 	str	r0, [fp, #-8]
    12b0:	e51b3008 	ldr	r3, [fp, #-8]
    12b4:	e3530000 	cmp	r3, #0
    12b8:	1a000001 	bne	12c4 <malloc+0x13c>
    12bc:	e3a03000 	mov	r3, #0
    12c0:	ea000005 	b	12dc <malloc+0x154>
    12c4:	e51b3008 	ldr	r3, [fp, #-8]
    12c8:	e50b300c 	str	r3, [fp, #-12]
    12cc:	e51b3008 	ldr	r3, [fp, #-8]
    12d0:	e5933000 	ldr	r3, [r3]
    12d4:	e50b3008 	str	r3, [fp, #-8]
    12d8:	eaffffc8 	b	1200 <malloc+0x78>
    12dc:	e1a00003 	mov	r0, r3
    12e0:	e24bd004 	sub	sp, fp, #4
    12e4:	e8bd8800 	pop	{fp, pc}
    12e8:	00001520 	.word	0x00001520
    12ec:	00001518 	.word	0x00001518

000012f0 <__udivsi3>:
    12f0:	e2512001 	subs	r2, r1, #1
    12f4:	012fff1e 	bxeq	lr
    12f8:	3a000036 	bcc	13d8 <__udivsi3+0xe8>
    12fc:	e1500001 	cmp	r0, r1
    1300:	9a000022 	bls	1390 <__udivsi3+0xa0>
    1304:	e1110002 	tst	r1, r2
    1308:	0a000023 	beq	139c <__udivsi3+0xac>
    130c:	e311020e 	tst	r1, #-536870912	@ 0xe0000000
    1310:	01a01181 	lsleq	r1, r1, #3
    1314:	03a03008 	moveq	r3, #8
    1318:	13a03001 	movne	r3, #1
    131c:	e3510201 	cmp	r1, #268435456	@ 0x10000000
    1320:	31510000 	cmpcc	r1, r0
    1324:	31a01201 	lslcc	r1, r1, #4
    1328:	31a03203 	lslcc	r3, r3, #4
    132c:	3afffffa 	bcc	131c <__udivsi3+0x2c>
    1330:	e3510102 	cmp	r1, #-2147483648	@ 0x80000000
    1334:	31510000 	cmpcc	r1, r0
    1338:	31a01081 	lslcc	r1, r1, #1
    133c:	31a03083 	lslcc	r3, r3, #1
    1340:	3afffffa 	bcc	1330 <__udivsi3+0x40>
    1344:	e3a02000 	mov	r2, #0
    1348:	e1500001 	cmp	r0, r1
    134c:	20400001 	subcs	r0, r0, r1
    1350:	21822003 	orrcs	r2, r2, r3
    1354:	e15000a1 	cmp	r0, r1, lsr #1
    1358:	204000a1 	subcs	r0, r0, r1, lsr #1
    135c:	218220a3 	orrcs	r2, r2, r3, lsr #1
    1360:	e1500121 	cmp	r0, r1, lsr #2
    1364:	20400121 	subcs	r0, r0, r1, lsr #2
    1368:	21822123 	orrcs	r2, r2, r3, lsr #2
    136c:	e15001a1 	cmp	r0, r1, lsr #3
    1370:	204001a1 	subcs	r0, r0, r1, lsr #3
    1374:	218221a3 	orrcs	r2, r2, r3, lsr #3
    1378:	e3500000 	cmp	r0, #0
    137c:	11b03223 	lsrsne	r3, r3, #4
    1380:	11a01221 	lsrne	r1, r1, #4
    1384:	1affffef 	bne	1348 <__udivsi3+0x58>
    1388:	e1a00002 	mov	r0, r2
    138c:	e12fff1e 	bx	lr
    1390:	03a00001 	moveq	r0, #1
    1394:	13a00000 	movne	r0, #0
    1398:	e12fff1e 	bx	lr
    139c:	e3510801 	cmp	r1, #65536	@ 0x10000
    13a0:	21a01821 	lsrcs	r1, r1, #16
    13a4:	23a02010 	movcs	r2, #16
    13a8:	33a02000 	movcc	r2, #0
    13ac:	e3510c01 	cmp	r1, #256	@ 0x100
    13b0:	21a01421 	lsrcs	r1, r1, #8
    13b4:	22822008 	addcs	r2, r2, #8
    13b8:	e3510010 	cmp	r1, #16
    13bc:	21a01221 	lsrcs	r1, r1, #4
    13c0:	22822004 	addcs	r2, r2, #4
    13c4:	e3510004 	cmp	r1, #4
    13c8:	82822003 	addhi	r2, r2, #3
    13cc:	908220a1 	addls	r2, r2, r1, lsr #1
    13d0:	e1a00230 	lsr	r0, r0, r2
    13d4:	e12fff1e 	bx	lr
    13d8:	e3500000 	cmp	r0, #0
    13dc:	13e00000 	mvnne	r0, #0
    13e0:	ea000007 	b	1404 <__aeabi_idiv0>

000013e4 <__aeabi_uidivmod>:
    13e4:	e3510000 	cmp	r1, #0
    13e8:	0afffffa 	beq	13d8 <__udivsi3+0xe8>
    13ec:	e92d4003 	push	{r0, r1, lr}
    13f0:	ebffffbe 	bl	12f0 <__udivsi3>
    13f4:	e8bd4006 	pop	{r1, r2, lr}
    13f8:	e0030092 	mul	r3, r2, r0
    13fc:	e0411003 	sub	r1, r1, r3
    1400:	e12fff1e 	bx	lr

00001404 <__aeabi_idiv0>:
    1404:	e12fff1e 	bx	lr
