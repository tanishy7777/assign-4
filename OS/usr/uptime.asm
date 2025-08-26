
_uptime:     file format elf32-littlearm


Disassembly of section .text:

00000000 <main>:
       0:	e92d4800 	push	{fp, lr}
       4:	e28db004 	add	fp, sp, #4
       8:	e24dd010 	sub	sp, sp, #16
       c:	e50b0010 	str	r0, [fp, #-16]
      10:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
      14:	e51b3010 	ldr	r3, [fp, #-16]
      18:	e3530001 	cmp	r3, #1
      1c:	0a000003 	beq	30 <main+0x30>
      20:	e59f103c 	ldr	r1, [pc, #60]	@ 64 <main+0x64>
      24:	e3a00002 	mov	r0, #2
      28:	eb000268 	bl	9d0 <printf>
      2c:	eb00014e 	bl	56c <exit>
      30:	eb0001f8 	bl	818 <uptime>
      34:	e50b0008 	str	r0, [fp, #-8]
      38:	e51b3008 	ldr	r3, [fp, #-8]
      3c:	e59f2024 	ldr	r2, [pc, #36]	@ 68 <main+0x68>
      40:	e0c21392 	smull	r1, r2, r2, r3
      44:	e1a02142 	asr	r2, r2, #2
      48:	e1a03fc3 	asr	r3, r3, #31
      4c:	e0423003 	sub	r3, r2, r3
      50:	e1a02003 	mov	r2, r3
      54:	e59f1010 	ldr	r1, [pc, #16]	@ 6c <main+0x6c>
      58:	e3a00001 	mov	r0, #1
      5c:	eb00025b 	bl	9d0 <printf>
      60:	eb000141 	bl	56c <exit>
      64:	0000108c 	.word	0x0000108c
      68:	66666667 	.word	0x66666667
      6c:	000010ac 	.word	0x000010ac

00000070 <strcpy>:
      70:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
      74:	e28db000 	add	fp, sp, #0
      78:	e24dd014 	sub	sp, sp, #20
      7c:	e50b0010 	str	r0, [fp, #-16]
      80:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
      84:	e51b3010 	ldr	r3, [fp, #-16]
      88:	e50b3008 	str	r3, [fp, #-8]
      8c:	e1a00000 	nop			@ (mov r0, r0)
      90:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
      94:	e2823001 	add	r3, r2, #1
      98:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
      9c:	e51b3010 	ldr	r3, [fp, #-16]
      a0:	e2831001 	add	r1, r3, #1
      a4:	e50b1010 	str	r1, [fp, #-16]
      a8:	e5d22000 	ldrb	r2, [r2]
      ac:	e5c32000 	strb	r2, [r3]
      b0:	e5d33000 	ldrb	r3, [r3]
      b4:	e3530000 	cmp	r3, #0
      b8:	1afffff4 	bne	90 <strcpy+0x20>
      bc:	e51b3008 	ldr	r3, [fp, #-8]
      c0:	e1a00003 	mov	r0, r3
      c4:	e28bd000 	add	sp, fp, #0
      c8:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
      cc:	e12fff1e 	bx	lr

000000d0 <strcmp>:
      d0:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
      d4:	e28db000 	add	fp, sp, #0
      d8:	e24dd00c 	sub	sp, sp, #12
      dc:	e50b0008 	str	r0, [fp, #-8]
      e0:	e50b100c 	str	r1, [fp, #-12]
      e4:	ea000005 	b	100 <strcmp+0x30>
      e8:	e51b3008 	ldr	r3, [fp, #-8]
      ec:	e2833001 	add	r3, r3, #1
      f0:	e50b3008 	str	r3, [fp, #-8]
      f4:	e51b300c 	ldr	r3, [fp, #-12]
      f8:	e2833001 	add	r3, r3, #1
      fc:	e50b300c 	str	r3, [fp, #-12]
     100:	e51b3008 	ldr	r3, [fp, #-8]
     104:	e5d33000 	ldrb	r3, [r3]
     108:	e3530000 	cmp	r3, #0
     10c:	0a000005 	beq	128 <strcmp+0x58>
     110:	e51b3008 	ldr	r3, [fp, #-8]
     114:	e5d32000 	ldrb	r2, [r3]
     118:	e51b300c 	ldr	r3, [fp, #-12]
     11c:	e5d33000 	ldrb	r3, [r3]
     120:	e1520003 	cmp	r2, r3
     124:	0affffef 	beq	e8 <strcmp+0x18>
     128:	e51b3008 	ldr	r3, [fp, #-8]
     12c:	e5d33000 	ldrb	r3, [r3]
     130:	e1a02003 	mov	r2, r3
     134:	e51b300c 	ldr	r3, [fp, #-12]
     138:	e5d33000 	ldrb	r3, [r3]
     13c:	e0423003 	sub	r3, r2, r3
     140:	e1a00003 	mov	r0, r3
     144:	e28bd000 	add	sp, fp, #0
     148:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     14c:	e12fff1e 	bx	lr

00000150 <strlen>:
     150:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     154:	e28db000 	add	fp, sp, #0
     158:	e24dd014 	sub	sp, sp, #20
     15c:	e50b0010 	str	r0, [fp, #-16]
     160:	e3a03000 	mov	r3, #0
     164:	e50b3008 	str	r3, [fp, #-8]
     168:	ea000002 	b	178 <strlen+0x28>
     16c:	e51b3008 	ldr	r3, [fp, #-8]
     170:	e2833001 	add	r3, r3, #1
     174:	e50b3008 	str	r3, [fp, #-8]
     178:	e51b3008 	ldr	r3, [fp, #-8]
     17c:	e51b2010 	ldr	r2, [fp, #-16]
     180:	e0823003 	add	r3, r2, r3
     184:	e5d33000 	ldrb	r3, [r3]
     188:	e3530000 	cmp	r3, #0
     18c:	1afffff6 	bne	16c <strlen+0x1c>
     190:	e51b3008 	ldr	r3, [fp, #-8]
     194:	e1a00003 	mov	r0, r3
     198:	e28bd000 	add	sp, fp, #0
     19c:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     1a0:	e12fff1e 	bx	lr

000001a4 <memset>:
     1a4:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     1a8:	e28db000 	add	fp, sp, #0
     1ac:	e24dd024 	sub	sp, sp, #36	@ 0x24
     1b0:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
     1b4:	e50b101c 	str	r1, [fp, #-28]	@ 0xffffffe4
     1b8:	e50b2020 	str	r2, [fp, #-32]	@ 0xffffffe0
     1bc:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     1c0:	e50b3008 	str	r3, [fp, #-8]
     1c4:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     1c8:	e54b300d 	strb	r3, [fp, #-13]
     1cc:	e55b200d 	ldrb	r2, [fp, #-13]
     1d0:	e1a03002 	mov	r3, r2
     1d4:	e1a03403 	lsl	r3, r3, #8
     1d8:	e0833002 	add	r3, r3, r2
     1dc:	e1a03803 	lsl	r3, r3, #16
     1e0:	e1a02003 	mov	r2, r3
     1e4:	e55b300d 	ldrb	r3, [fp, #-13]
     1e8:	e1a03403 	lsl	r3, r3, #8
     1ec:	e1822003 	orr	r2, r2, r3
     1f0:	e55b300d 	ldrb	r3, [fp, #-13]
     1f4:	e1823003 	orr	r3, r2, r3
     1f8:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     1fc:	ea000008 	b	224 <memset+0x80>
     200:	e51b3008 	ldr	r3, [fp, #-8]
     204:	e55b200d 	ldrb	r2, [fp, #-13]
     208:	e5c32000 	strb	r2, [r3]
     20c:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     210:	e2433001 	sub	r3, r3, #1
     214:	e50b3020 	str	r3, [fp, #-32]	@ 0xffffffe0
     218:	e51b3008 	ldr	r3, [fp, #-8]
     21c:	e2833001 	add	r3, r3, #1
     220:	e50b3008 	str	r3, [fp, #-8]
     224:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     228:	e3530000 	cmp	r3, #0
     22c:	0a000003 	beq	240 <memset+0x9c>
     230:	e51b3008 	ldr	r3, [fp, #-8]
     234:	e2033003 	and	r3, r3, #3
     238:	e3530000 	cmp	r3, #0
     23c:	1affffef 	bne	200 <memset+0x5c>
     240:	e51b3008 	ldr	r3, [fp, #-8]
     244:	e50b300c 	str	r3, [fp, #-12]
     248:	ea000008 	b	270 <memset+0xcc>
     24c:	e51b300c 	ldr	r3, [fp, #-12]
     250:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
     254:	e5832000 	str	r2, [r3]
     258:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     25c:	e2433004 	sub	r3, r3, #4
     260:	e50b3020 	str	r3, [fp, #-32]	@ 0xffffffe0
     264:	e51b300c 	ldr	r3, [fp, #-12]
     268:	e2833004 	add	r3, r3, #4
     26c:	e50b300c 	str	r3, [fp, #-12]
     270:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     274:	e3530003 	cmp	r3, #3
     278:	8afffff3 	bhi	24c <memset+0xa8>
     27c:	e51b300c 	ldr	r3, [fp, #-12]
     280:	e50b3008 	str	r3, [fp, #-8]
     284:	ea000008 	b	2ac <memset+0x108>
     288:	e51b3008 	ldr	r3, [fp, #-8]
     28c:	e55b200d 	ldrb	r2, [fp, #-13]
     290:	e5c32000 	strb	r2, [r3]
     294:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     298:	e2433001 	sub	r3, r3, #1
     29c:	e50b3020 	str	r3, [fp, #-32]	@ 0xffffffe0
     2a0:	e51b3008 	ldr	r3, [fp, #-8]
     2a4:	e2833001 	add	r3, r3, #1
     2a8:	e50b3008 	str	r3, [fp, #-8]
     2ac:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     2b0:	e3530000 	cmp	r3, #0
     2b4:	1afffff3 	bne	288 <memset+0xe4>
     2b8:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     2bc:	e1a00003 	mov	r0, r3
     2c0:	e28bd000 	add	sp, fp, #0
     2c4:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     2c8:	e12fff1e 	bx	lr

000002cc <strchr>:
     2cc:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     2d0:	e28db000 	add	fp, sp, #0
     2d4:	e24dd00c 	sub	sp, sp, #12
     2d8:	e50b0008 	str	r0, [fp, #-8]
     2dc:	e1a03001 	mov	r3, r1
     2e0:	e54b3009 	strb	r3, [fp, #-9]
     2e4:	ea000009 	b	310 <strchr+0x44>
     2e8:	e51b3008 	ldr	r3, [fp, #-8]
     2ec:	e5d33000 	ldrb	r3, [r3]
     2f0:	e55b2009 	ldrb	r2, [fp, #-9]
     2f4:	e1520003 	cmp	r2, r3
     2f8:	1a000001 	bne	304 <strchr+0x38>
     2fc:	e51b3008 	ldr	r3, [fp, #-8]
     300:	ea000007 	b	324 <strchr+0x58>
     304:	e51b3008 	ldr	r3, [fp, #-8]
     308:	e2833001 	add	r3, r3, #1
     30c:	e50b3008 	str	r3, [fp, #-8]
     310:	e51b3008 	ldr	r3, [fp, #-8]
     314:	e5d33000 	ldrb	r3, [r3]
     318:	e3530000 	cmp	r3, #0
     31c:	1afffff1 	bne	2e8 <strchr+0x1c>
     320:	e3a03000 	mov	r3, #0
     324:	e1a00003 	mov	r0, r3
     328:	e28bd000 	add	sp, fp, #0
     32c:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     330:	e12fff1e 	bx	lr

00000334 <gets>:
     334:	e92d4800 	push	{fp, lr}
     338:	e28db004 	add	fp, sp, #4
     33c:	e24dd018 	sub	sp, sp, #24
     340:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
     344:	e50b101c 	str	r1, [fp, #-28]	@ 0xffffffe4
     348:	e3a03000 	mov	r3, #0
     34c:	e50b3008 	str	r3, [fp, #-8]
     350:	ea000016 	b	3b0 <gets+0x7c>
     354:	e24b300d 	sub	r3, fp, #13
     358:	e3a02001 	mov	r2, #1
     35c:	e1a01003 	mov	r1, r3
     360:	e3a00000 	mov	r0, #0
     364:	eb00009b 	bl	5d8 <read>
     368:	e50b000c 	str	r0, [fp, #-12]
     36c:	e51b300c 	ldr	r3, [fp, #-12]
     370:	e3530000 	cmp	r3, #0
     374:	da000013 	ble	3c8 <gets+0x94>
     378:	e51b3008 	ldr	r3, [fp, #-8]
     37c:	e2832001 	add	r2, r3, #1
     380:	e50b2008 	str	r2, [fp, #-8]
     384:	e1a02003 	mov	r2, r3
     388:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     38c:	e0833002 	add	r3, r3, r2
     390:	e55b200d 	ldrb	r2, [fp, #-13]
     394:	e5c32000 	strb	r2, [r3]
     398:	e55b300d 	ldrb	r3, [fp, #-13]
     39c:	e353000a 	cmp	r3, #10
     3a0:	0a000009 	beq	3cc <gets+0x98>
     3a4:	e55b300d 	ldrb	r3, [fp, #-13]
     3a8:	e353000d 	cmp	r3, #13
     3ac:	0a000006 	beq	3cc <gets+0x98>
     3b0:	e51b3008 	ldr	r3, [fp, #-8]
     3b4:	e2833001 	add	r3, r3, #1
     3b8:	e51b201c 	ldr	r2, [fp, #-28]	@ 0xffffffe4
     3bc:	e1520003 	cmp	r2, r3
     3c0:	caffffe3 	bgt	354 <gets+0x20>
     3c4:	ea000000 	b	3cc <gets+0x98>
     3c8:	e1a00000 	nop			@ (mov r0, r0)
     3cc:	e51b3008 	ldr	r3, [fp, #-8]
     3d0:	e51b2018 	ldr	r2, [fp, #-24]	@ 0xffffffe8
     3d4:	e0823003 	add	r3, r2, r3
     3d8:	e3a02000 	mov	r2, #0
     3dc:	e5c32000 	strb	r2, [r3]
     3e0:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     3e4:	e1a00003 	mov	r0, r3
     3e8:	e24bd004 	sub	sp, fp, #4
     3ec:	e8bd8800 	pop	{fp, pc}

000003f0 <stat>:
     3f0:	e92d4800 	push	{fp, lr}
     3f4:	e28db004 	add	fp, sp, #4
     3f8:	e24dd010 	sub	sp, sp, #16
     3fc:	e50b0010 	str	r0, [fp, #-16]
     400:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
     404:	e3a01000 	mov	r1, #0
     408:	e51b0010 	ldr	r0, [fp, #-16]
     40c:	eb00009e 	bl	68c <open>
     410:	e50b0008 	str	r0, [fp, #-8]
     414:	e51b3008 	ldr	r3, [fp, #-8]
     418:	e3530000 	cmp	r3, #0
     41c:	aa000001 	bge	428 <stat+0x38>
     420:	e3e03000 	mvn	r3, #0
     424:	ea000006 	b	444 <stat+0x54>
     428:	e51b1014 	ldr	r1, [fp, #-20]	@ 0xffffffec
     42c:	e51b0008 	ldr	r0, [fp, #-8]
     430:	eb0000b0 	bl	6f8 <fstat>
     434:	e50b000c 	str	r0, [fp, #-12]
     438:	e51b0008 	ldr	r0, [fp, #-8]
     43c:	eb000077 	bl	620 <close>
     440:	e51b300c 	ldr	r3, [fp, #-12]
     444:	e1a00003 	mov	r0, r3
     448:	e24bd004 	sub	sp, fp, #4
     44c:	e8bd8800 	pop	{fp, pc}

00000450 <atoi>:
     450:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     454:	e28db000 	add	fp, sp, #0
     458:	e24dd014 	sub	sp, sp, #20
     45c:	e50b0010 	str	r0, [fp, #-16]
     460:	e3a03000 	mov	r3, #0
     464:	e50b3008 	str	r3, [fp, #-8]
     468:	ea00000c 	b	4a0 <atoi+0x50>
     46c:	e51b2008 	ldr	r2, [fp, #-8]
     470:	e1a03002 	mov	r3, r2
     474:	e1a03103 	lsl	r3, r3, #2
     478:	e0833002 	add	r3, r3, r2
     47c:	e1a03083 	lsl	r3, r3, #1
     480:	e1a01003 	mov	r1, r3
     484:	e51b3010 	ldr	r3, [fp, #-16]
     488:	e2832001 	add	r2, r3, #1
     48c:	e50b2010 	str	r2, [fp, #-16]
     490:	e5d33000 	ldrb	r3, [r3]
     494:	e0813003 	add	r3, r1, r3
     498:	e2433030 	sub	r3, r3, #48	@ 0x30
     49c:	e50b3008 	str	r3, [fp, #-8]
     4a0:	e51b3010 	ldr	r3, [fp, #-16]
     4a4:	e5d33000 	ldrb	r3, [r3]
     4a8:	e353002f 	cmp	r3, #47	@ 0x2f
     4ac:	9a000003 	bls	4c0 <atoi+0x70>
     4b0:	e51b3010 	ldr	r3, [fp, #-16]
     4b4:	e5d33000 	ldrb	r3, [r3]
     4b8:	e3530039 	cmp	r3, #57	@ 0x39
     4bc:	9affffea 	bls	46c <atoi+0x1c>
     4c0:	e51b3008 	ldr	r3, [fp, #-8]
     4c4:	e1a00003 	mov	r0, r3
     4c8:	e28bd000 	add	sp, fp, #0
     4cc:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     4d0:	e12fff1e 	bx	lr

000004d4 <memmove>:
     4d4:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     4d8:	e28db000 	add	fp, sp, #0
     4dc:	e24dd01c 	sub	sp, sp, #28
     4e0:	e50b0010 	str	r0, [fp, #-16]
     4e4:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
     4e8:	e50b2018 	str	r2, [fp, #-24]	@ 0xffffffe8
     4ec:	e51b3010 	ldr	r3, [fp, #-16]
     4f0:	e50b3008 	str	r3, [fp, #-8]
     4f4:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
     4f8:	e50b300c 	str	r3, [fp, #-12]
     4fc:	ea000007 	b	520 <memmove+0x4c>
     500:	e51b200c 	ldr	r2, [fp, #-12]
     504:	e2823001 	add	r3, r2, #1
     508:	e50b300c 	str	r3, [fp, #-12]
     50c:	e51b3008 	ldr	r3, [fp, #-8]
     510:	e2831001 	add	r1, r3, #1
     514:	e50b1008 	str	r1, [fp, #-8]
     518:	e5d22000 	ldrb	r2, [r2]
     51c:	e5c32000 	strb	r2, [r3]
     520:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     524:	e2432001 	sub	r2, r3, #1
     528:	e50b2018 	str	r2, [fp, #-24]	@ 0xffffffe8
     52c:	e3530000 	cmp	r3, #0
     530:	cafffff2 	bgt	500 <memmove+0x2c>
     534:	e51b3010 	ldr	r3, [fp, #-16]
     538:	e1a00003 	mov	r0, r3
     53c:	e28bd000 	add	sp, fp, #0
     540:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     544:	e12fff1e 	bx	lr

00000548 <fork>:
     548:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     54c:	e1a04003 	mov	r4, r3
     550:	e1a03002 	mov	r3, r2
     554:	e1a02001 	mov	r2, r1
     558:	e1a01000 	mov	r1, r0
     55c:	e3a00001 	mov	r0, #1
     560:	ef000000 	svc	0x00000000
     564:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     568:	e12fff1e 	bx	lr

0000056c <exit>:
     56c:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     570:	e1a04003 	mov	r4, r3
     574:	e1a03002 	mov	r3, r2
     578:	e1a02001 	mov	r2, r1
     57c:	e1a01000 	mov	r1, r0
     580:	e3a00002 	mov	r0, #2
     584:	ef000000 	svc	0x00000000
     588:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     58c:	e12fff1e 	bx	lr

00000590 <wait>:
     590:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     594:	e1a04003 	mov	r4, r3
     598:	e1a03002 	mov	r3, r2
     59c:	e1a02001 	mov	r2, r1
     5a0:	e1a01000 	mov	r1, r0
     5a4:	e3a00003 	mov	r0, #3
     5a8:	ef000000 	svc	0x00000000
     5ac:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     5b0:	e12fff1e 	bx	lr

000005b4 <pipe>:
     5b4:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     5b8:	e1a04003 	mov	r4, r3
     5bc:	e1a03002 	mov	r3, r2
     5c0:	e1a02001 	mov	r2, r1
     5c4:	e1a01000 	mov	r1, r0
     5c8:	e3a00004 	mov	r0, #4
     5cc:	ef000000 	svc	0x00000000
     5d0:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     5d4:	e12fff1e 	bx	lr

000005d8 <read>:
     5d8:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     5dc:	e1a04003 	mov	r4, r3
     5e0:	e1a03002 	mov	r3, r2
     5e4:	e1a02001 	mov	r2, r1
     5e8:	e1a01000 	mov	r1, r0
     5ec:	e3a00005 	mov	r0, #5
     5f0:	ef000000 	svc	0x00000000
     5f4:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     5f8:	e12fff1e 	bx	lr

000005fc <write>:
     5fc:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     600:	e1a04003 	mov	r4, r3
     604:	e1a03002 	mov	r3, r2
     608:	e1a02001 	mov	r2, r1
     60c:	e1a01000 	mov	r1, r0
     610:	e3a00010 	mov	r0, #16
     614:	ef000000 	svc	0x00000000
     618:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     61c:	e12fff1e 	bx	lr

00000620 <close>:
     620:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     624:	e1a04003 	mov	r4, r3
     628:	e1a03002 	mov	r3, r2
     62c:	e1a02001 	mov	r2, r1
     630:	e1a01000 	mov	r1, r0
     634:	e3a00015 	mov	r0, #21
     638:	ef000000 	svc	0x00000000
     63c:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     640:	e12fff1e 	bx	lr

00000644 <kill>:
     644:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     648:	e1a04003 	mov	r4, r3
     64c:	e1a03002 	mov	r3, r2
     650:	e1a02001 	mov	r2, r1
     654:	e1a01000 	mov	r1, r0
     658:	e3a00006 	mov	r0, #6
     65c:	ef000000 	svc	0x00000000
     660:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     664:	e12fff1e 	bx	lr

00000668 <exec>:
     668:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     66c:	e1a04003 	mov	r4, r3
     670:	e1a03002 	mov	r3, r2
     674:	e1a02001 	mov	r2, r1
     678:	e1a01000 	mov	r1, r0
     67c:	e3a00007 	mov	r0, #7
     680:	ef000000 	svc	0x00000000
     684:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     688:	e12fff1e 	bx	lr

0000068c <open>:
     68c:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     690:	e1a04003 	mov	r4, r3
     694:	e1a03002 	mov	r3, r2
     698:	e1a02001 	mov	r2, r1
     69c:	e1a01000 	mov	r1, r0
     6a0:	e3a0000f 	mov	r0, #15
     6a4:	ef000000 	svc	0x00000000
     6a8:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     6ac:	e12fff1e 	bx	lr

000006b0 <mknod>:
     6b0:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     6b4:	e1a04003 	mov	r4, r3
     6b8:	e1a03002 	mov	r3, r2
     6bc:	e1a02001 	mov	r2, r1
     6c0:	e1a01000 	mov	r1, r0
     6c4:	e3a00011 	mov	r0, #17
     6c8:	ef000000 	svc	0x00000000
     6cc:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     6d0:	e12fff1e 	bx	lr

000006d4 <unlink>:
     6d4:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     6d8:	e1a04003 	mov	r4, r3
     6dc:	e1a03002 	mov	r3, r2
     6e0:	e1a02001 	mov	r2, r1
     6e4:	e1a01000 	mov	r1, r0
     6e8:	e3a00012 	mov	r0, #18
     6ec:	ef000000 	svc	0x00000000
     6f0:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     6f4:	e12fff1e 	bx	lr

000006f8 <fstat>:
     6f8:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     6fc:	e1a04003 	mov	r4, r3
     700:	e1a03002 	mov	r3, r2
     704:	e1a02001 	mov	r2, r1
     708:	e1a01000 	mov	r1, r0
     70c:	e3a00008 	mov	r0, #8
     710:	ef000000 	svc	0x00000000
     714:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     718:	e12fff1e 	bx	lr

0000071c <link>:
     71c:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     720:	e1a04003 	mov	r4, r3
     724:	e1a03002 	mov	r3, r2
     728:	e1a02001 	mov	r2, r1
     72c:	e1a01000 	mov	r1, r0
     730:	e3a00013 	mov	r0, #19
     734:	ef000000 	svc	0x00000000
     738:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     73c:	e12fff1e 	bx	lr

00000740 <mkdir>:
     740:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     744:	e1a04003 	mov	r4, r3
     748:	e1a03002 	mov	r3, r2
     74c:	e1a02001 	mov	r2, r1
     750:	e1a01000 	mov	r1, r0
     754:	e3a00014 	mov	r0, #20
     758:	ef000000 	svc	0x00000000
     75c:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     760:	e12fff1e 	bx	lr

00000764 <chdir>:
     764:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     768:	e1a04003 	mov	r4, r3
     76c:	e1a03002 	mov	r3, r2
     770:	e1a02001 	mov	r2, r1
     774:	e1a01000 	mov	r1, r0
     778:	e3a00009 	mov	r0, #9
     77c:	ef000000 	svc	0x00000000
     780:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     784:	e12fff1e 	bx	lr

00000788 <dup>:
     788:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     78c:	e1a04003 	mov	r4, r3
     790:	e1a03002 	mov	r3, r2
     794:	e1a02001 	mov	r2, r1
     798:	e1a01000 	mov	r1, r0
     79c:	e3a0000a 	mov	r0, #10
     7a0:	ef000000 	svc	0x00000000
     7a4:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     7a8:	e12fff1e 	bx	lr

000007ac <getpid>:
     7ac:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     7b0:	e1a04003 	mov	r4, r3
     7b4:	e1a03002 	mov	r3, r2
     7b8:	e1a02001 	mov	r2, r1
     7bc:	e1a01000 	mov	r1, r0
     7c0:	e3a0000b 	mov	r0, #11
     7c4:	ef000000 	svc	0x00000000
     7c8:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     7cc:	e12fff1e 	bx	lr

000007d0 <sbrk>:
     7d0:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     7d4:	e1a04003 	mov	r4, r3
     7d8:	e1a03002 	mov	r3, r2
     7dc:	e1a02001 	mov	r2, r1
     7e0:	e1a01000 	mov	r1, r0
     7e4:	e3a0000c 	mov	r0, #12
     7e8:	ef000000 	svc	0x00000000
     7ec:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     7f0:	e12fff1e 	bx	lr

000007f4 <sleep>:
     7f4:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     7f8:	e1a04003 	mov	r4, r3
     7fc:	e1a03002 	mov	r3, r2
     800:	e1a02001 	mov	r2, r1
     804:	e1a01000 	mov	r1, r0
     808:	e3a0000d 	mov	r0, #13
     80c:	ef000000 	svc	0x00000000
     810:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     814:	e12fff1e 	bx	lr

00000818 <uptime>:
     818:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     81c:	e1a04003 	mov	r4, r3
     820:	e1a03002 	mov	r3, r2
     824:	e1a02001 	mov	r2, r1
     828:	e1a01000 	mov	r1, r0
     82c:	e3a0000e 	mov	r0, #14
     830:	ef000000 	svc	0x00000000
     834:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     838:	e12fff1e 	bx	lr

0000083c <disproc>:
     83c:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     840:	e1a04003 	mov	r4, r3
     844:	e1a03002 	mov	r3, r2
     848:	e1a02001 	mov	r2, r1
     84c:	e1a01000 	mov	r1, r0
     850:	e3a00016 	mov	r0, #22
     854:	ef000000 	svc	0x00000000
     858:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     85c:	e12fff1e 	bx	lr

00000860 <putc>:
     860:	e92d4800 	push	{fp, lr}
     864:	e28db004 	add	fp, sp, #4
     868:	e24dd008 	sub	sp, sp, #8
     86c:	e50b0008 	str	r0, [fp, #-8]
     870:	e1a03001 	mov	r3, r1
     874:	e54b3009 	strb	r3, [fp, #-9]
     878:	e24b3009 	sub	r3, fp, #9
     87c:	e3a02001 	mov	r2, #1
     880:	e1a01003 	mov	r1, r3
     884:	e51b0008 	ldr	r0, [fp, #-8]
     888:	ebffff5b 	bl	5fc <write>
     88c:	e1a00000 	nop			@ (mov r0, r0)
     890:	e24bd004 	sub	sp, fp, #4
     894:	e8bd8800 	pop	{fp, pc}

00000898 <printint>:
     898:	e92d4800 	push	{fp, lr}
     89c:	e28db004 	add	fp, sp, #4
     8a0:	e24dd030 	sub	sp, sp, #48	@ 0x30
     8a4:	e50b0028 	str	r0, [fp, #-40]	@ 0xffffffd8
     8a8:	e50b102c 	str	r1, [fp, #-44]	@ 0xffffffd4
     8ac:	e50b2030 	str	r2, [fp, #-48]	@ 0xffffffd0
     8b0:	e50b3034 	str	r3, [fp, #-52]	@ 0xffffffcc
     8b4:	e3a03000 	mov	r3, #0
     8b8:	e50b300c 	str	r3, [fp, #-12]
     8bc:	e51b3034 	ldr	r3, [fp, #-52]	@ 0xffffffcc
     8c0:	e3530000 	cmp	r3, #0
     8c4:	0a000008 	beq	8ec <printint+0x54>
     8c8:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
     8cc:	e3530000 	cmp	r3, #0
     8d0:	aa000005 	bge	8ec <printint+0x54>
     8d4:	e3a03001 	mov	r3, #1
     8d8:	e50b300c 	str	r3, [fp, #-12]
     8dc:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
     8e0:	e2633000 	rsb	r3, r3, #0
     8e4:	e50b3010 	str	r3, [fp, #-16]
     8e8:	ea000001 	b	8f4 <printint+0x5c>
     8ec:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
     8f0:	e50b3010 	str	r3, [fp, #-16]
     8f4:	e3a03000 	mov	r3, #0
     8f8:	e50b3008 	str	r3, [fp, #-8]
     8fc:	e51b2030 	ldr	r2, [fp, #-48]	@ 0xffffffd0
     900:	e51b3010 	ldr	r3, [fp, #-16]
     904:	e1a01002 	mov	r1, r2
     908:	e1a00003 	mov	r0, r3
     90c:	eb0001d5 	bl	1068 <__aeabi_uidivmod>
     910:	e1a03001 	mov	r3, r1
     914:	e1a01003 	mov	r1, r3
     918:	e51b3008 	ldr	r3, [fp, #-8]
     91c:	e2832001 	add	r2, r3, #1
     920:	e50b2008 	str	r2, [fp, #-8]
     924:	e59f20a0 	ldr	r2, [pc, #160]	@ 9cc <printint+0x134>
     928:	e7d22001 	ldrb	r2, [r2, r1]
     92c:	e2433004 	sub	r3, r3, #4
     930:	e083300b 	add	r3, r3, fp
     934:	e543201c 	strb	r2, [r3, #-28]	@ 0xffffffe4
     938:	e51b3030 	ldr	r3, [fp, #-48]	@ 0xffffffd0
     93c:	e1a01003 	mov	r1, r3
     940:	e51b0010 	ldr	r0, [fp, #-16]
     944:	eb00018a 	bl	f74 <__udivsi3>
     948:	e1a03000 	mov	r3, r0
     94c:	e50b3010 	str	r3, [fp, #-16]
     950:	e51b3010 	ldr	r3, [fp, #-16]
     954:	e3530000 	cmp	r3, #0
     958:	1affffe7 	bne	8fc <printint+0x64>
     95c:	e51b300c 	ldr	r3, [fp, #-12]
     960:	e3530000 	cmp	r3, #0
     964:	0a00000e 	beq	9a4 <printint+0x10c>
     968:	e51b3008 	ldr	r3, [fp, #-8]
     96c:	e2832001 	add	r2, r3, #1
     970:	e50b2008 	str	r2, [fp, #-8]
     974:	e2433004 	sub	r3, r3, #4
     978:	e083300b 	add	r3, r3, fp
     97c:	e3a0202d 	mov	r2, #45	@ 0x2d
     980:	e543201c 	strb	r2, [r3, #-28]	@ 0xffffffe4
     984:	ea000006 	b	9a4 <printint+0x10c>
     988:	e24b2020 	sub	r2, fp, #32
     98c:	e51b3008 	ldr	r3, [fp, #-8]
     990:	e0823003 	add	r3, r2, r3
     994:	e5d33000 	ldrb	r3, [r3]
     998:	e1a01003 	mov	r1, r3
     99c:	e51b0028 	ldr	r0, [fp, #-40]	@ 0xffffffd8
     9a0:	ebffffae 	bl	860 <putc>
     9a4:	e51b3008 	ldr	r3, [fp, #-8]
     9a8:	e2433001 	sub	r3, r3, #1
     9ac:	e50b3008 	str	r3, [fp, #-8]
     9b0:	e51b3008 	ldr	r3, [fp, #-8]
     9b4:	e3530000 	cmp	r3, #0
     9b8:	aafffff2 	bge	988 <printint+0xf0>
     9bc:	e1a00000 	nop			@ (mov r0, r0)
     9c0:	e1a00000 	nop			@ (mov r0, r0)
     9c4:	e24bd004 	sub	sp, fp, #4
     9c8:	e8bd8800 	pop	{fp, pc}
     9cc:	000010dc 	.word	0x000010dc

000009d0 <printf>:
     9d0:	e92d000e 	push	{r1, r2, r3}
     9d4:	e92d4800 	push	{fp, lr}
     9d8:	e28db004 	add	fp, sp, #4
     9dc:	e24dd024 	sub	sp, sp, #36	@ 0x24
     9e0:	e50b0024 	str	r0, [fp, #-36]	@ 0xffffffdc
     9e4:	e3a03000 	mov	r3, #0
     9e8:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     9ec:	e28b3008 	add	r3, fp, #8
     9f0:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     9f4:	e3a03000 	mov	r3, #0
     9f8:	e50b3010 	str	r3, [fp, #-16]
     9fc:	ea000074 	b	bd4 <printf+0x204>
     a00:	e59b2004 	ldr	r2, [fp, #4]
     a04:	e51b3010 	ldr	r3, [fp, #-16]
     a08:	e0823003 	add	r3, r2, r3
     a0c:	e5d33000 	ldrb	r3, [r3]
     a10:	e50b301c 	str	r3, [fp, #-28]	@ 0xffffffe4
     a14:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
     a18:	e3530000 	cmp	r3, #0
     a1c:	1a00000b 	bne	a50 <printf+0x80>
     a20:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     a24:	e3530025 	cmp	r3, #37	@ 0x25
     a28:	1a000002 	bne	a38 <printf+0x68>
     a2c:	e3a03025 	mov	r3, #37	@ 0x25
     a30:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     a34:	ea000063 	b	bc8 <printf+0x1f8>
     a38:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     a3c:	e6ef3073 	uxtb	r3, r3
     a40:	e1a01003 	mov	r1, r3
     a44:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     a48:	ebffff84 	bl	860 <putc>
     a4c:	ea00005d 	b	bc8 <printf+0x1f8>
     a50:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
     a54:	e3530025 	cmp	r3, #37	@ 0x25
     a58:	1a00005a 	bne	bc8 <printf+0x1f8>
     a5c:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     a60:	e3530064 	cmp	r3, #100	@ 0x64
     a64:	1a00000a 	bne	a94 <printf+0xc4>
     a68:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     a6c:	e5933000 	ldr	r3, [r3]
     a70:	e1a01003 	mov	r1, r3
     a74:	e3a03001 	mov	r3, #1
     a78:	e3a0200a 	mov	r2, #10
     a7c:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     a80:	ebffff84 	bl	898 <printint>
     a84:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     a88:	e2833004 	add	r3, r3, #4
     a8c:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     a90:	ea00004a 	b	bc0 <printf+0x1f0>
     a94:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     a98:	e3530078 	cmp	r3, #120	@ 0x78
     a9c:	0a000002 	beq	aac <printf+0xdc>
     aa0:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     aa4:	e3530070 	cmp	r3, #112	@ 0x70
     aa8:	1a00000a 	bne	ad8 <printf+0x108>
     aac:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     ab0:	e5933000 	ldr	r3, [r3]
     ab4:	e1a01003 	mov	r1, r3
     ab8:	e3a03000 	mov	r3, #0
     abc:	e3a02010 	mov	r2, #16
     ac0:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     ac4:	ebffff73 	bl	898 <printint>
     ac8:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     acc:	e2833004 	add	r3, r3, #4
     ad0:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     ad4:	ea000039 	b	bc0 <printf+0x1f0>
     ad8:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     adc:	e3530073 	cmp	r3, #115	@ 0x73
     ae0:	1a000018 	bne	b48 <printf+0x178>
     ae4:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     ae8:	e5933000 	ldr	r3, [r3]
     aec:	e50b300c 	str	r3, [fp, #-12]
     af0:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     af4:	e2833004 	add	r3, r3, #4
     af8:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     afc:	e51b300c 	ldr	r3, [fp, #-12]
     b00:	e3530000 	cmp	r3, #0
     b04:	1a00000a 	bne	b34 <printf+0x164>
     b08:	e59f30f4 	ldr	r3, [pc, #244]	@ c04 <printf+0x234>
     b0c:	e50b300c 	str	r3, [fp, #-12]
     b10:	ea000007 	b	b34 <printf+0x164>
     b14:	e51b300c 	ldr	r3, [fp, #-12]
     b18:	e5d33000 	ldrb	r3, [r3]
     b1c:	e1a01003 	mov	r1, r3
     b20:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     b24:	ebffff4d 	bl	860 <putc>
     b28:	e51b300c 	ldr	r3, [fp, #-12]
     b2c:	e2833001 	add	r3, r3, #1
     b30:	e50b300c 	str	r3, [fp, #-12]
     b34:	e51b300c 	ldr	r3, [fp, #-12]
     b38:	e5d33000 	ldrb	r3, [r3]
     b3c:	e3530000 	cmp	r3, #0
     b40:	1afffff3 	bne	b14 <printf+0x144>
     b44:	ea00001d 	b	bc0 <printf+0x1f0>
     b48:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     b4c:	e3530063 	cmp	r3, #99	@ 0x63
     b50:	1a000009 	bne	b7c <printf+0x1ac>
     b54:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     b58:	e5933000 	ldr	r3, [r3]
     b5c:	e6ef3073 	uxtb	r3, r3
     b60:	e1a01003 	mov	r1, r3
     b64:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     b68:	ebffff3c 	bl	860 <putc>
     b6c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     b70:	e2833004 	add	r3, r3, #4
     b74:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     b78:	ea000010 	b	bc0 <printf+0x1f0>
     b7c:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     b80:	e3530025 	cmp	r3, #37	@ 0x25
     b84:	1a000005 	bne	ba0 <printf+0x1d0>
     b88:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     b8c:	e6ef3073 	uxtb	r3, r3
     b90:	e1a01003 	mov	r1, r3
     b94:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     b98:	ebffff30 	bl	860 <putc>
     b9c:	ea000007 	b	bc0 <printf+0x1f0>
     ba0:	e3a01025 	mov	r1, #37	@ 0x25
     ba4:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     ba8:	ebffff2c 	bl	860 <putc>
     bac:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     bb0:	e6ef3073 	uxtb	r3, r3
     bb4:	e1a01003 	mov	r1, r3
     bb8:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     bbc:	ebffff27 	bl	860 <putc>
     bc0:	e3a03000 	mov	r3, #0
     bc4:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     bc8:	e51b3010 	ldr	r3, [fp, #-16]
     bcc:	e2833001 	add	r3, r3, #1
     bd0:	e50b3010 	str	r3, [fp, #-16]
     bd4:	e59b2004 	ldr	r2, [fp, #4]
     bd8:	e51b3010 	ldr	r3, [fp, #-16]
     bdc:	e0823003 	add	r3, r2, r3
     be0:	e5d33000 	ldrb	r3, [r3]
     be4:	e3530000 	cmp	r3, #0
     be8:	1affff84 	bne	a00 <printf+0x30>
     bec:	e1a00000 	nop			@ (mov r0, r0)
     bf0:	e1a00000 	nop			@ (mov r0, r0)
     bf4:	e24bd004 	sub	sp, fp, #4
     bf8:	e8bd4800 	pop	{fp, lr}
     bfc:	e28dd00c 	add	sp, sp, #12
     c00:	e12fff1e 	bx	lr
     c04:	000010d4 	.word	0x000010d4

00000c08 <free>:
     c08:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     c0c:	e28db000 	add	fp, sp, #0
     c10:	e24dd014 	sub	sp, sp, #20
     c14:	e50b0010 	str	r0, [fp, #-16]
     c18:	e51b3010 	ldr	r3, [fp, #-16]
     c1c:	e2433008 	sub	r3, r3, #8
     c20:	e50b300c 	str	r3, [fp, #-12]
     c24:	e59f3154 	ldr	r3, [pc, #340]	@ d80 <free+0x178>
     c28:	e5933000 	ldr	r3, [r3]
     c2c:	e50b3008 	str	r3, [fp, #-8]
     c30:	ea000010 	b	c78 <free+0x70>
     c34:	e51b3008 	ldr	r3, [fp, #-8]
     c38:	e5933000 	ldr	r3, [r3]
     c3c:	e51b2008 	ldr	r2, [fp, #-8]
     c40:	e1520003 	cmp	r2, r3
     c44:	3a000008 	bcc	c6c <free+0x64>
     c48:	e51b200c 	ldr	r2, [fp, #-12]
     c4c:	e51b3008 	ldr	r3, [fp, #-8]
     c50:	e1520003 	cmp	r2, r3
     c54:	8a000010 	bhi	c9c <free+0x94>
     c58:	e51b3008 	ldr	r3, [fp, #-8]
     c5c:	e5933000 	ldr	r3, [r3]
     c60:	e51b200c 	ldr	r2, [fp, #-12]
     c64:	e1520003 	cmp	r2, r3
     c68:	3a00000b 	bcc	c9c <free+0x94>
     c6c:	e51b3008 	ldr	r3, [fp, #-8]
     c70:	e5933000 	ldr	r3, [r3]
     c74:	e50b3008 	str	r3, [fp, #-8]
     c78:	e51b200c 	ldr	r2, [fp, #-12]
     c7c:	e51b3008 	ldr	r3, [fp, #-8]
     c80:	e1520003 	cmp	r2, r3
     c84:	9affffea 	bls	c34 <free+0x2c>
     c88:	e51b3008 	ldr	r3, [fp, #-8]
     c8c:	e5933000 	ldr	r3, [r3]
     c90:	e51b200c 	ldr	r2, [fp, #-12]
     c94:	e1520003 	cmp	r2, r3
     c98:	2affffe5 	bcs	c34 <free+0x2c>
     c9c:	e51b300c 	ldr	r3, [fp, #-12]
     ca0:	e5933004 	ldr	r3, [r3, #4]
     ca4:	e1a03183 	lsl	r3, r3, #3
     ca8:	e51b200c 	ldr	r2, [fp, #-12]
     cac:	e0822003 	add	r2, r2, r3
     cb0:	e51b3008 	ldr	r3, [fp, #-8]
     cb4:	e5933000 	ldr	r3, [r3]
     cb8:	e1520003 	cmp	r2, r3
     cbc:	1a00000d 	bne	cf8 <free+0xf0>
     cc0:	e51b300c 	ldr	r3, [fp, #-12]
     cc4:	e5932004 	ldr	r2, [r3, #4]
     cc8:	e51b3008 	ldr	r3, [fp, #-8]
     ccc:	e5933000 	ldr	r3, [r3]
     cd0:	e5933004 	ldr	r3, [r3, #4]
     cd4:	e0822003 	add	r2, r2, r3
     cd8:	e51b300c 	ldr	r3, [fp, #-12]
     cdc:	e5832004 	str	r2, [r3, #4]
     ce0:	e51b3008 	ldr	r3, [fp, #-8]
     ce4:	e5933000 	ldr	r3, [r3]
     ce8:	e5932000 	ldr	r2, [r3]
     cec:	e51b300c 	ldr	r3, [fp, #-12]
     cf0:	e5832000 	str	r2, [r3]
     cf4:	ea000003 	b	d08 <free+0x100>
     cf8:	e51b3008 	ldr	r3, [fp, #-8]
     cfc:	e5932000 	ldr	r2, [r3]
     d00:	e51b300c 	ldr	r3, [fp, #-12]
     d04:	e5832000 	str	r2, [r3]
     d08:	e51b3008 	ldr	r3, [fp, #-8]
     d0c:	e5933004 	ldr	r3, [r3, #4]
     d10:	e1a03183 	lsl	r3, r3, #3
     d14:	e51b2008 	ldr	r2, [fp, #-8]
     d18:	e0823003 	add	r3, r2, r3
     d1c:	e51b200c 	ldr	r2, [fp, #-12]
     d20:	e1520003 	cmp	r2, r3
     d24:	1a00000b 	bne	d58 <free+0x150>
     d28:	e51b3008 	ldr	r3, [fp, #-8]
     d2c:	e5932004 	ldr	r2, [r3, #4]
     d30:	e51b300c 	ldr	r3, [fp, #-12]
     d34:	e5933004 	ldr	r3, [r3, #4]
     d38:	e0822003 	add	r2, r2, r3
     d3c:	e51b3008 	ldr	r3, [fp, #-8]
     d40:	e5832004 	str	r2, [r3, #4]
     d44:	e51b300c 	ldr	r3, [fp, #-12]
     d48:	e5932000 	ldr	r2, [r3]
     d4c:	e51b3008 	ldr	r3, [fp, #-8]
     d50:	e5832000 	str	r2, [r3]
     d54:	ea000002 	b	d64 <free+0x15c>
     d58:	e51b3008 	ldr	r3, [fp, #-8]
     d5c:	e51b200c 	ldr	r2, [fp, #-12]
     d60:	e5832000 	str	r2, [r3]
     d64:	e59f2014 	ldr	r2, [pc, #20]	@ d80 <free+0x178>
     d68:	e51b3008 	ldr	r3, [fp, #-8]
     d6c:	e5823000 	str	r3, [r2]
     d70:	e1a00000 	nop			@ (mov r0, r0)
     d74:	e28bd000 	add	sp, fp, #0
     d78:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     d7c:	e12fff1e 	bx	lr
     d80:	000010f8 	.word	0x000010f8

00000d84 <morecore>:
     d84:	e92d4800 	push	{fp, lr}
     d88:	e28db004 	add	fp, sp, #4
     d8c:	e24dd010 	sub	sp, sp, #16
     d90:	e50b0010 	str	r0, [fp, #-16]
     d94:	e51b3010 	ldr	r3, [fp, #-16]
     d98:	e3530a01 	cmp	r3, #4096	@ 0x1000
     d9c:	2a000001 	bcs	da8 <morecore+0x24>
     da0:	e3a03a01 	mov	r3, #4096	@ 0x1000
     da4:	e50b3010 	str	r3, [fp, #-16]
     da8:	e51b3010 	ldr	r3, [fp, #-16]
     dac:	e1a03183 	lsl	r3, r3, #3
     db0:	e1a00003 	mov	r0, r3
     db4:	ebfffe85 	bl	7d0 <sbrk>
     db8:	e50b0008 	str	r0, [fp, #-8]
     dbc:	e51b3008 	ldr	r3, [fp, #-8]
     dc0:	e3730001 	cmn	r3, #1
     dc4:	1a000001 	bne	dd0 <morecore+0x4c>
     dc8:	e3a03000 	mov	r3, #0
     dcc:	ea00000a 	b	dfc <morecore+0x78>
     dd0:	e51b3008 	ldr	r3, [fp, #-8]
     dd4:	e50b300c 	str	r3, [fp, #-12]
     dd8:	e51b300c 	ldr	r3, [fp, #-12]
     ddc:	e51b2010 	ldr	r2, [fp, #-16]
     de0:	e5832004 	str	r2, [r3, #4]
     de4:	e51b300c 	ldr	r3, [fp, #-12]
     de8:	e2833008 	add	r3, r3, #8
     dec:	e1a00003 	mov	r0, r3
     df0:	ebffff84 	bl	c08 <free>
     df4:	e59f300c 	ldr	r3, [pc, #12]	@ e08 <morecore+0x84>
     df8:	e5933000 	ldr	r3, [r3]
     dfc:	e1a00003 	mov	r0, r3
     e00:	e24bd004 	sub	sp, fp, #4
     e04:	e8bd8800 	pop	{fp, pc}
     e08:	000010f8 	.word	0x000010f8

00000e0c <malloc>:
     e0c:	e92d4800 	push	{fp, lr}
     e10:	e28db004 	add	fp, sp, #4
     e14:	e24dd018 	sub	sp, sp, #24
     e18:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
     e1c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     e20:	e2833007 	add	r3, r3, #7
     e24:	e1a031a3 	lsr	r3, r3, #3
     e28:	e2833001 	add	r3, r3, #1
     e2c:	e50b3010 	str	r3, [fp, #-16]
     e30:	e59f3134 	ldr	r3, [pc, #308]	@ f6c <malloc+0x160>
     e34:	e5933000 	ldr	r3, [r3]
     e38:	e50b300c 	str	r3, [fp, #-12]
     e3c:	e51b300c 	ldr	r3, [fp, #-12]
     e40:	e3530000 	cmp	r3, #0
     e44:	1a00000b 	bne	e78 <malloc+0x6c>
     e48:	e59f3120 	ldr	r3, [pc, #288]	@ f70 <malloc+0x164>
     e4c:	e50b300c 	str	r3, [fp, #-12]
     e50:	e59f2114 	ldr	r2, [pc, #276]	@ f6c <malloc+0x160>
     e54:	e51b300c 	ldr	r3, [fp, #-12]
     e58:	e5823000 	str	r3, [r2]
     e5c:	e59f3108 	ldr	r3, [pc, #264]	@ f6c <malloc+0x160>
     e60:	e5933000 	ldr	r3, [r3]
     e64:	e59f2104 	ldr	r2, [pc, #260]	@ f70 <malloc+0x164>
     e68:	e5823000 	str	r3, [r2]
     e6c:	e59f30fc 	ldr	r3, [pc, #252]	@ f70 <malloc+0x164>
     e70:	e3a02000 	mov	r2, #0
     e74:	e5832004 	str	r2, [r3, #4]
     e78:	e51b300c 	ldr	r3, [fp, #-12]
     e7c:	e5933000 	ldr	r3, [r3]
     e80:	e50b3008 	str	r3, [fp, #-8]
     e84:	e51b3008 	ldr	r3, [fp, #-8]
     e88:	e5933004 	ldr	r3, [r3, #4]
     e8c:	e51b2010 	ldr	r2, [fp, #-16]
     e90:	e1520003 	cmp	r2, r3
     e94:	8a00001e 	bhi	f14 <malloc+0x108>
     e98:	e51b3008 	ldr	r3, [fp, #-8]
     e9c:	e5933004 	ldr	r3, [r3, #4]
     ea0:	e51b2010 	ldr	r2, [fp, #-16]
     ea4:	e1520003 	cmp	r2, r3
     ea8:	1a000004 	bne	ec0 <malloc+0xb4>
     eac:	e51b3008 	ldr	r3, [fp, #-8]
     eb0:	e5932000 	ldr	r2, [r3]
     eb4:	e51b300c 	ldr	r3, [fp, #-12]
     eb8:	e5832000 	str	r2, [r3]
     ebc:	ea00000e 	b	efc <malloc+0xf0>
     ec0:	e51b3008 	ldr	r3, [fp, #-8]
     ec4:	e5932004 	ldr	r2, [r3, #4]
     ec8:	e51b3010 	ldr	r3, [fp, #-16]
     ecc:	e0422003 	sub	r2, r2, r3
     ed0:	e51b3008 	ldr	r3, [fp, #-8]
     ed4:	e5832004 	str	r2, [r3, #4]
     ed8:	e51b3008 	ldr	r3, [fp, #-8]
     edc:	e5933004 	ldr	r3, [r3, #4]
     ee0:	e1a03183 	lsl	r3, r3, #3
     ee4:	e51b2008 	ldr	r2, [fp, #-8]
     ee8:	e0823003 	add	r3, r2, r3
     eec:	e50b3008 	str	r3, [fp, #-8]
     ef0:	e51b3008 	ldr	r3, [fp, #-8]
     ef4:	e51b2010 	ldr	r2, [fp, #-16]
     ef8:	e5832004 	str	r2, [r3, #4]
     efc:	e59f2068 	ldr	r2, [pc, #104]	@ f6c <malloc+0x160>
     f00:	e51b300c 	ldr	r3, [fp, #-12]
     f04:	e5823000 	str	r3, [r2]
     f08:	e51b3008 	ldr	r3, [fp, #-8]
     f0c:	e2833008 	add	r3, r3, #8
     f10:	ea000012 	b	f60 <malloc+0x154>
     f14:	e59f3050 	ldr	r3, [pc, #80]	@ f6c <malloc+0x160>
     f18:	e5933000 	ldr	r3, [r3]
     f1c:	e51b2008 	ldr	r2, [fp, #-8]
     f20:	e1520003 	cmp	r2, r3
     f24:	1a000007 	bne	f48 <malloc+0x13c>
     f28:	e51b0010 	ldr	r0, [fp, #-16]
     f2c:	ebffff94 	bl	d84 <morecore>
     f30:	e50b0008 	str	r0, [fp, #-8]
     f34:	e51b3008 	ldr	r3, [fp, #-8]
     f38:	e3530000 	cmp	r3, #0
     f3c:	1a000001 	bne	f48 <malloc+0x13c>
     f40:	e3a03000 	mov	r3, #0
     f44:	ea000005 	b	f60 <malloc+0x154>
     f48:	e51b3008 	ldr	r3, [fp, #-8]
     f4c:	e50b300c 	str	r3, [fp, #-12]
     f50:	e51b3008 	ldr	r3, [fp, #-8]
     f54:	e5933000 	ldr	r3, [r3]
     f58:	e50b3008 	str	r3, [fp, #-8]
     f5c:	eaffffc8 	b	e84 <malloc+0x78>
     f60:	e1a00003 	mov	r0, r3
     f64:	e24bd004 	sub	sp, fp, #4
     f68:	e8bd8800 	pop	{fp, pc}
     f6c:	000010f8 	.word	0x000010f8
     f70:	000010f0 	.word	0x000010f0

00000f74 <__udivsi3>:
     f74:	e2512001 	subs	r2, r1, #1
     f78:	012fff1e 	bxeq	lr
     f7c:	3a000036 	bcc	105c <__udivsi3+0xe8>
     f80:	e1500001 	cmp	r0, r1
     f84:	9a000022 	bls	1014 <__udivsi3+0xa0>
     f88:	e1110002 	tst	r1, r2
     f8c:	0a000023 	beq	1020 <__udivsi3+0xac>
     f90:	e311020e 	tst	r1, #-536870912	@ 0xe0000000
     f94:	01a01181 	lsleq	r1, r1, #3
     f98:	03a03008 	moveq	r3, #8
     f9c:	13a03001 	movne	r3, #1
     fa0:	e3510201 	cmp	r1, #268435456	@ 0x10000000
     fa4:	31510000 	cmpcc	r1, r0
     fa8:	31a01201 	lslcc	r1, r1, #4
     fac:	31a03203 	lslcc	r3, r3, #4
     fb0:	3afffffa 	bcc	fa0 <__udivsi3+0x2c>
     fb4:	e3510102 	cmp	r1, #-2147483648	@ 0x80000000
     fb8:	31510000 	cmpcc	r1, r0
     fbc:	31a01081 	lslcc	r1, r1, #1
     fc0:	31a03083 	lslcc	r3, r3, #1
     fc4:	3afffffa 	bcc	fb4 <__udivsi3+0x40>
     fc8:	e3a02000 	mov	r2, #0
     fcc:	e1500001 	cmp	r0, r1
     fd0:	20400001 	subcs	r0, r0, r1
     fd4:	21822003 	orrcs	r2, r2, r3
     fd8:	e15000a1 	cmp	r0, r1, lsr #1
     fdc:	204000a1 	subcs	r0, r0, r1, lsr #1
     fe0:	218220a3 	orrcs	r2, r2, r3, lsr #1
     fe4:	e1500121 	cmp	r0, r1, lsr #2
     fe8:	20400121 	subcs	r0, r0, r1, lsr #2
     fec:	21822123 	orrcs	r2, r2, r3, lsr #2
     ff0:	e15001a1 	cmp	r0, r1, lsr #3
     ff4:	204001a1 	subcs	r0, r0, r1, lsr #3
     ff8:	218221a3 	orrcs	r2, r2, r3, lsr #3
     ffc:	e3500000 	cmp	r0, #0
    1000:	11b03223 	lsrsne	r3, r3, #4
    1004:	11a01221 	lsrne	r1, r1, #4
    1008:	1affffef 	bne	fcc <__udivsi3+0x58>
    100c:	e1a00002 	mov	r0, r2
    1010:	e12fff1e 	bx	lr
    1014:	03a00001 	moveq	r0, #1
    1018:	13a00000 	movne	r0, #0
    101c:	e12fff1e 	bx	lr
    1020:	e3510801 	cmp	r1, #65536	@ 0x10000
    1024:	21a01821 	lsrcs	r1, r1, #16
    1028:	23a02010 	movcs	r2, #16
    102c:	33a02000 	movcc	r2, #0
    1030:	e3510c01 	cmp	r1, #256	@ 0x100
    1034:	21a01421 	lsrcs	r1, r1, #8
    1038:	22822008 	addcs	r2, r2, #8
    103c:	e3510010 	cmp	r1, #16
    1040:	21a01221 	lsrcs	r1, r1, #4
    1044:	22822004 	addcs	r2, r2, #4
    1048:	e3510004 	cmp	r1, #4
    104c:	82822003 	addhi	r2, r2, #3
    1050:	908220a1 	addls	r2, r2, r1, lsr #1
    1054:	e1a00230 	lsr	r0, r0, r2
    1058:	e12fff1e 	bx	lr
    105c:	e3500000 	cmp	r0, #0
    1060:	13e00000 	mvnne	r0, #0
    1064:	ea000007 	b	1088 <__aeabi_idiv0>

00001068 <__aeabi_uidivmod>:
    1068:	e3510000 	cmp	r1, #0
    106c:	0afffffa 	beq	105c <__udivsi3+0xe8>
    1070:	e92d4003 	push	{r0, r1, lr}
    1074:	ebffffbe 	bl	f74 <__udivsi3>
    1078:	e8bd4006 	pop	{r1, r2, lr}
    107c:	e0030092 	mul	r3, r2, r0
    1080:	e0411003 	sub	r1, r1, r3
    1084:	e12fff1e 	bx	lr

00001088 <__aeabi_idiv0>:
    1088:	e12fff1e 	bx	lr
