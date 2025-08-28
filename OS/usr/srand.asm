
_srand:     file format elf32-littlearm


Disassembly of section .text:

00000000 <main>:
       0:	e92d4800 	push	{fp, lr}
       4:	e28db004 	add	fp, sp, #4
       8:	e24dd008 	sub	sp, sp, #8
       c:	e50b0008 	str	r0, [fp, #-8]
      10:	e50b100c 	str	r1, [fp, #-12]
      14:	e51b3008 	ldr	r3, [fp, #-8]
      18:	e3530002 	cmp	r3, #2
      1c:	0a000003 	beq	30 <main+0x30>
      20:	e59f102c 	ldr	r1, [pc, #44]	@ 54 <main+0x54>
      24:	e3a00002 	mov	r0, #2
      28:	eb000274 	bl	a00 <printf>
      2c:	eb000148 	bl	554 <exit>
      30:	e51b300c 	ldr	r3, [fp, #-12]
      34:	e2833004 	add	r3, r3, #4
      38:	e5933000 	ldr	r3, [r3]
      3c:	e1a00003 	mov	r0, r3
      40:	eb0000fc 	bl	438 <atoi>
      44:	e1a03000 	mov	r3, r0
      48:	e1a00003 	mov	r0, r3
      4c:	eb0001fd 	bl	848 <srand>
      50:	eb00013f 	bl	554 <exit>
      54:	000010bc 	.word	0x000010bc

00000058 <strcpy>:
      58:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
      5c:	e28db000 	add	fp, sp, #0
      60:	e24dd014 	sub	sp, sp, #20
      64:	e50b0010 	str	r0, [fp, #-16]
      68:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
      6c:	e51b3010 	ldr	r3, [fp, #-16]
      70:	e50b3008 	str	r3, [fp, #-8]
      74:	e1a00000 	nop			@ (mov r0, r0)
      78:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
      7c:	e2823001 	add	r3, r2, #1
      80:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
      84:	e51b3010 	ldr	r3, [fp, #-16]
      88:	e2831001 	add	r1, r3, #1
      8c:	e50b1010 	str	r1, [fp, #-16]
      90:	e5d22000 	ldrb	r2, [r2]
      94:	e5c32000 	strb	r2, [r3]
      98:	e5d33000 	ldrb	r3, [r3]
      9c:	e3530000 	cmp	r3, #0
      a0:	1afffff4 	bne	78 <strcpy+0x20>
      a4:	e51b3008 	ldr	r3, [fp, #-8]
      a8:	e1a00003 	mov	r0, r3
      ac:	e28bd000 	add	sp, fp, #0
      b0:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
      b4:	e12fff1e 	bx	lr

000000b8 <strcmp>:
      b8:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
      bc:	e28db000 	add	fp, sp, #0
      c0:	e24dd00c 	sub	sp, sp, #12
      c4:	e50b0008 	str	r0, [fp, #-8]
      c8:	e50b100c 	str	r1, [fp, #-12]
      cc:	ea000005 	b	e8 <strcmp+0x30>
      d0:	e51b3008 	ldr	r3, [fp, #-8]
      d4:	e2833001 	add	r3, r3, #1
      d8:	e50b3008 	str	r3, [fp, #-8]
      dc:	e51b300c 	ldr	r3, [fp, #-12]
      e0:	e2833001 	add	r3, r3, #1
      e4:	e50b300c 	str	r3, [fp, #-12]
      e8:	e51b3008 	ldr	r3, [fp, #-8]
      ec:	e5d33000 	ldrb	r3, [r3]
      f0:	e3530000 	cmp	r3, #0
      f4:	0a000005 	beq	110 <strcmp+0x58>
      f8:	e51b3008 	ldr	r3, [fp, #-8]
      fc:	e5d32000 	ldrb	r2, [r3]
     100:	e51b300c 	ldr	r3, [fp, #-12]
     104:	e5d33000 	ldrb	r3, [r3]
     108:	e1520003 	cmp	r2, r3
     10c:	0affffef 	beq	d0 <strcmp+0x18>
     110:	e51b3008 	ldr	r3, [fp, #-8]
     114:	e5d33000 	ldrb	r3, [r3]
     118:	e1a02003 	mov	r2, r3
     11c:	e51b300c 	ldr	r3, [fp, #-12]
     120:	e5d33000 	ldrb	r3, [r3]
     124:	e0423003 	sub	r3, r2, r3
     128:	e1a00003 	mov	r0, r3
     12c:	e28bd000 	add	sp, fp, #0
     130:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     134:	e12fff1e 	bx	lr

00000138 <strlen>:
     138:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     13c:	e28db000 	add	fp, sp, #0
     140:	e24dd014 	sub	sp, sp, #20
     144:	e50b0010 	str	r0, [fp, #-16]
     148:	e3a03000 	mov	r3, #0
     14c:	e50b3008 	str	r3, [fp, #-8]
     150:	ea000002 	b	160 <strlen+0x28>
     154:	e51b3008 	ldr	r3, [fp, #-8]
     158:	e2833001 	add	r3, r3, #1
     15c:	e50b3008 	str	r3, [fp, #-8]
     160:	e51b3008 	ldr	r3, [fp, #-8]
     164:	e51b2010 	ldr	r2, [fp, #-16]
     168:	e0823003 	add	r3, r2, r3
     16c:	e5d33000 	ldrb	r3, [r3]
     170:	e3530000 	cmp	r3, #0
     174:	1afffff6 	bne	154 <strlen+0x1c>
     178:	e51b3008 	ldr	r3, [fp, #-8]
     17c:	e1a00003 	mov	r0, r3
     180:	e28bd000 	add	sp, fp, #0
     184:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     188:	e12fff1e 	bx	lr

0000018c <memset>:
     18c:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     190:	e28db000 	add	fp, sp, #0
     194:	e24dd024 	sub	sp, sp, #36	@ 0x24
     198:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
     19c:	e50b101c 	str	r1, [fp, #-28]	@ 0xffffffe4
     1a0:	e50b2020 	str	r2, [fp, #-32]	@ 0xffffffe0
     1a4:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     1a8:	e50b3008 	str	r3, [fp, #-8]
     1ac:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     1b0:	e54b300d 	strb	r3, [fp, #-13]
     1b4:	e55b200d 	ldrb	r2, [fp, #-13]
     1b8:	e1a03002 	mov	r3, r2
     1bc:	e1a03403 	lsl	r3, r3, #8
     1c0:	e0833002 	add	r3, r3, r2
     1c4:	e1a03803 	lsl	r3, r3, #16
     1c8:	e1a02003 	mov	r2, r3
     1cc:	e55b300d 	ldrb	r3, [fp, #-13]
     1d0:	e1a03403 	lsl	r3, r3, #8
     1d4:	e1822003 	orr	r2, r2, r3
     1d8:	e55b300d 	ldrb	r3, [fp, #-13]
     1dc:	e1823003 	orr	r3, r2, r3
     1e0:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     1e4:	ea000008 	b	20c <memset+0x80>
     1e8:	e51b3008 	ldr	r3, [fp, #-8]
     1ec:	e55b200d 	ldrb	r2, [fp, #-13]
     1f0:	e5c32000 	strb	r2, [r3]
     1f4:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     1f8:	e2433001 	sub	r3, r3, #1
     1fc:	e50b3020 	str	r3, [fp, #-32]	@ 0xffffffe0
     200:	e51b3008 	ldr	r3, [fp, #-8]
     204:	e2833001 	add	r3, r3, #1
     208:	e50b3008 	str	r3, [fp, #-8]
     20c:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     210:	e3530000 	cmp	r3, #0
     214:	0a000003 	beq	228 <memset+0x9c>
     218:	e51b3008 	ldr	r3, [fp, #-8]
     21c:	e2033003 	and	r3, r3, #3
     220:	e3530000 	cmp	r3, #0
     224:	1affffef 	bne	1e8 <memset+0x5c>
     228:	e51b3008 	ldr	r3, [fp, #-8]
     22c:	e50b300c 	str	r3, [fp, #-12]
     230:	ea000008 	b	258 <memset+0xcc>
     234:	e51b300c 	ldr	r3, [fp, #-12]
     238:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
     23c:	e5832000 	str	r2, [r3]
     240:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     244:	e2433004 	sub	r3, r3, #4
     248:	e50b3020 	str	r3, [fp, #-32]	@ 0xffffffe0
     24c:	e51b300c 	ldr	r3, [fp, #-12]
     250:	e2833004 	add	r3, r3, #4
     254:	e50b300c 	str	r3, [fp, #-12]
     258:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     25c:	e3530003 	cmp	r3, #3
     260:	8afffff3 	bhi	234 <memset+0xa8>
     264:	e51b300c 	ldr	r3, [fp, #-12]
     268:	e50b3008 	str	r3, [fp, #-8]
     26c:	ea000008 	b	294 <memset+0x108>
     270:	e51b3008 	ldr	r3, [fp, #-8]
     274:	e55b200d 	ldrb	r2, [fp, #-13]
     278:	e5c32000 	strb	r2, [r3]
     27c:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     280:	e2433001 	sub	r3, r3, #1
     284:	e50b3020 	str	r3, [fp, #-32]	@ 0xffffffe0
     288:	e51b3008 	ldr	r3, [fp, #-8]
     28c:	e2833001 	add	r3, r3, #1
     290:	e50b3008 	str	r3, [fp, #-8]
     294:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     298:	e3530000 	cmp	r3, #0
     29c:	1afffff3 	bne	270 <memset+0xe4>
     2a0:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     2a4:	e1a00003 	mov	r0, r3
     2a8:	e28bd000 	add	sp, fp, #0
     2ac:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     2b0:	e12fff1e 	bx	lr

000002b4 <strchr>:
     2b4:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     2b8:	e28db000 	add	fp, sp, #0
     2bc:	e24dd00c 	sub	sp, sp, #12
     2c0:	e50b0008 	str	r0, [fp, #-8]
     2c4:	e1a03001 	mov	r3, r1
     2c8:	e54b3009 	strb	r3, [fp, #-9]
     2cc:	ea000009 	b	2f8 <strchr+0x44>
     2d0:	e51b3008 	ldr	r3, [fp, #-8]
     2d4:	e5d33000 	ldrb	r3, [r3]
     2d8:	e55b2009 	ldrb	r2, [fp, #-9]
     2dc:	e1520003 	cmp	r2, r3
     2e0:	1a000001 	bne	2ec <strchr+0x38>
     2e4:	e51b3008 	ldr	r3, [fp, #-8]
     2e8:	ea000007 	b	30c <strchr+0x58>
     2ec:	e51b3008 	ldr	r3, [fp, #-8]
     2f0:	e2833001 	add	r3, r3, #1
     2f4:	e50b3008 	str	r3, [fp, #-8]
     2f8:	e51b3008 	ldr	r3, [fp, #-8]
     2fc:	e5d33000 	ldrb	r3, [r3]
     300:	e3530000 	cmp	r3, #0
     304:	1afffff1 	bne	2d0 <strchr+0x1c>
     308:	e3a03000 	mov	r3, #0
     30c:	e1a00003 	mov	r0, r3
     310:	e28bd000 	add	sp, fp, #0
     314:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     318:	e12fff1e 	bx	lr

0000031c <gets>:
     31c:	e92d4800 	push	{fp, lr}
     320:	e28db004 	add	fp, sp, #4
     324:	e24dd018 	sub	sp, sp, #24
     328:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
     32c:	e50b101c 	str	r1, [fp, #-28]	@ 0xffffffe4
     330:	e3a03000 	mov	r3, #0
     334:	e50b3008 	str	r3, [fp, #-8]
     338:	ea000016 	b	398 <gets+0x7c>
     33c:	e24b300d 	sub	r3, fp, #13
     340:	e3a02001 	mov	r2, #1
     344:	e1a01003 	mov	r1, r3
     348:	e3a00000 	mov	r0, #0
     34c:	eb00009b 	bl	5c0 <read>
     350:	e50b000c 	str	r0, [fp, #-12]
     354:	e51b300c 	ldr	r3, [fp, #-12]
     358:	e3530000 	cmp	r3, #0
     35c:	da000013 	ble	3b0 <gets+0x94>
     360:	e51b3008 	ldr	r3, [fp, #-8]
     364:	e2832001 	add	r2, r3, #1
     368:	e50b2008 	str	r2, [fp, #-8]
     36c:	e1a02003 	mov	r2, r3
     370:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     374:	e0833002 	add	r3, r3, r2
     378:	e55b200d 	ldrb	r2, [fp, #-13]
     37c:	e5c32000 	strb	r2, [r3]
     380:	e55b300d 	ldrb	r3, [fp, #-13]
     384:	e353000a 	cmp	r3, #10
     388:	0a000009 	beq	3b4 <gets+0x98>
     38c:	e55b300d 	ldrb	r3, [fp, #-13]
     390:	e353000d 	cmp	r3, #13
     394:	0a000006 	beq	3b4 <gets+0x98>
     398:	e51b3008 	ldr	r3, [fp, #-8]
     39c:	e2833001 	add	r3, r3, #1
     3a0:	e51b201c 	ldr	r2, [fp, #-28]	@ 0xffffffe4
     3a4:	e1520003 	cmp	r2, r3
     3a8:	caffffe3 	bgt	33c <gets+0x20>
     3ac:	ea000000 	b	3b4 <gets+0x98>
     3b0:	e1a00000 	nop			@ (mov r0, r0)
     3b4:	e51b3008 	ldr	r3, [fp, #-8]
     3b8:	e51b2018 	ldr	r2, [fp, #-24]	@ 0xffffffe8
     3bc:	e0823003 	add	r3, r2, r3
     3c0:	e3a02000 	mov	r2, #0
     3c4:	e5c32000 	strb	r2, [r3]
     3c8:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     3cc:	e1a00003 	mov	r0, r3
     3d0:	e24bd004 	sub	sp, fp, #4
     3d4:	e8bd8800 	pop	{fp, pc}

000003d8 <stat>:
     3d8:	e92d4800 	push	{fp, lr}
     3dc:	e28db004 	add	fp, sp, #4
     3e0:	e24dd010 	sub	sp, sp, #16
     3e4:	e50b0010 	str	r0, [fp, #-16]
     3e8:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
     3ec:	e3a01000 	mov	r1, #0
     3f0:	e51b0010 	ldr	r0, [fp, #-16]
     3f4:	eb00009e 	bl	674 <open>
     3f8:	e50b0008 	str	r0, [fp, #-8]
     3fc:	e51b3008 	ldr	r3, [fp, #-8]
     400:	e3530000 	cmp	r3, #0
     404:	aa000001 	bge	410 <stat+0x38>
     408:	e3e03000 	mvn	r3, #0
     40c:	ea000006 	b	42c <stat+0x54>
     410:	e51b1014 	ldr	r1, [fp, #-20]	@ 0xffffffec
     414:	e51b0008 	ldr	r0, [fp, #-8]
     418:	eb0000b0 	bl	6e0 <fstat>
     41c:	e50b000c 	str	r0, [fp, #-12]
     420:	e51b0008 	ldr	r0, [fp, #-8]
     424:	eb000077 	bl	608 <close>
     428:	e51b300c 	ldr	r3, [fp, #-12]
     42c:	e1a00003 	mov	r0, r3
     430:	e24bd004 	sub	sp, fp, #4
     434:	e8bd8800 	pop	{fp, pc}

00000438 <atoi>:
     438:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     43c:	e28db000 	add	fp, sp, #0
     440:	e24dd014 	sub	sp, sp, #20
     444:	e50b0010 	str	r0, [fp, #-16]
     448:	e3a03000 	mov	r3, #0
     44c:	e50b3008 	str	r3, [fp, #-8]
     450:	ea00000c 	b	488 <atoi+0x50>
     454:	e51b2008 	ldr	r2, [fp, #-8]
     458:	e1a03002 	mov	r3, r2
     45c:	e1a03103 	lsl	r3, r3, #2
     460:	e0833002 	add	r3, r3, r2
     464:	e1a03083 	lsl	r3, r3, #1
     468:	e1a01003 	mov	r1, r3
     46c:	e51b3010 	ldr	r3, [fp, #-16]
     470:	e2832001 	add	r2, r3, #1
     474:	e50b2010 	str	r2, [fp, #-16]
     478:	e5d33000 	ldrb	r3, [r3]
     47c:	e0813003 	add	r3, r1, r3
     480:	e2433030 	sub	r3, r3, #48	@ 0x30
     484:	e50b3008 	str	r3, [fp, #-8]
     488:	e51b3010 	ldr	r3, [fp, #-16]
     48c:	e5d33000 	ldrb	r3, [r3]
     490:	e353002f 	cmp	r3, #47	@ 0x2f
     494:	9a000003 	bls	4a8 <atoi+0x70>
     498:	e51b3010 	ldr	r3, [fp, #-16]
     49c:	e5d33000 	ldrb	r3, [r3]
     4a0:	e3530039 	cmp	r3, #57	@ 0x39
     4a4:	9affffea 	bls	454 <atoi+0x1c>
     4a8:	e51b3008 	ldr	r3, [fp, #-8]
     4ac:	e1a00003 	mov	r0, r3
     4b0:	e28bd000 	add	sp, fp, #0
     4b4:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     4b8:	e12fff1e 	bx	lr

000004bc <memmove>:
     4bc:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     4c0:	e28db000 	add	fp, sp, #0
     4c4:	e24dd01c 	sub	sp, sp, #28
     4c8:	e50b0010 	str	r0, [fp, #-16]
     4cc:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
     4d0:	e50b2018 	str	r2, [fp, #-24]	@ 0xffffffe8
     4d4:	e51b3010 	ldr	r3, [fp, #-16]
     4d8:	e50b3008 	str	r3, [fp, #-8]
     4dc:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
     4e0:	e50b300c 	str	r3, [fp, #-12]
     4e4:	ea000007 	b	508 <memmove+0x4c>
     4e8:	e51b200c 	ldr	r2, [fp, #-12]
     4ec:	e2823001 	add	r3, r2, #1
     4f0:	e50b300c 	str	r3, [fp, #-12]
     4f4:	e51b3008 	ldr	r3, [fp, #-8]
     4f8:	e2831001 	add	r1, r3, #1
     4fc:	e50b1008 	str	r1, [fp, #-8]
     500:	e5d22000 	ldrb	r2, [r2]
     504:	e5c32000 	strb	r2, [r3]
     508:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     50c:	e2432001 	sub	r2, r3, #1
     510:	e50b2018 	str	r2, [fp, #-24]	@ 0xffffffe8
     514:	e3530000 	cmp	r3, #0
     518:	cafffff2 	bgt	4e8 <memmove+0x2c>
     51c:	e51b3010 	ldr	r3, [fp, #-16]
     520:	e1a00003 	mov	r0, r3
     524:	e28bd000 	add	sp, fp, #0
     528:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     52c:	e12fff1e 	bx	lr

00000530 <fork>:
     530:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     534:	e1a04003 	mov	r4, r3
     538:	e1a03002 	mov	r3, r2
     53c:	e1a02001 	mov	r2, r1
     540:	e1a01000 	mov	r1, r0
     544:	e3a00001 	mov	r0, #1
     548:	ef000000 	svc	0x00000000
     54c:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     550:	e12fff1e 	bx	lr

00000554 <exit>:
     554:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     558:	e1a04003 	mov	r4, r3
     55c:	e1a03002 	mov	r3, r2
     560:	e1a02001 	mov	r2, r1
     564:	e1a01000 	mov	r1, r0
     568:	e3a00002 	mov	r0, #2
     56c:	ef000000 	svc	0x00000000
     570:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     574:	e12fff1e 	bx	lr

00000578 <wait>:
     578:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     57c:	e1a04003 	mov	r4, r3
     580:	e1a03002 	mov	r3, r2
     584:	e1a02001 	mov	r2, r1
     588:	e1a01000 	mov	r1, r0
     58c:	e3a00003 	mov	r0, #3
     590:	ef000000 	svc	0x00000000
     594:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     598:	e12fff1e 	bx	lr

0000059c <pipe>:
     59c:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     5a0:	e1a04003 	mov	r4, r3
     5a4:	e1a03002 	mov	r3, r2
     5a8:	e1a02001 	mov	r2, r1
     5ac:	e1a01000 	mov	r1, r0
     5b0:	e3a00004 	mov	r0, #4
     5b4:	ef000000 	svc	0x00000000
     5b8:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     5bc:	e12fff1e 	bx	lr

000005c0 <read>:
     5c0:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     5c4:	e1a04003 	mov	r4, r3
     5c8:	e1a03002 	mov	r3, r2
     5cc:	e1a02001 	mov	r2, r1
     5d0:	e1a01000 	mov	r1, r0
     5d4:	e3a00005 	mov	r0, #5
     5d8:	ef000000 	svc	0x00000000
     5dc:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     5e0:	e12fff1e 	bx	lr

000005e4 <write>:
     5e4:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     5e8:	e1a04003 	mov	r4, r3
     5ec:	e1a03002 	mov	r3, r2
     5f0:	e1a02001 	mov	r2, r1
     5f4:	e1a01000 	mov	r1, r0
     5f8:	e3a00010 	mov	r0, #16
     5fc:	ef000000 	svc	0x00000000
     600:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     604:	e12fff1e 	bx	lr

00000608 <close>:
     608:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     60c:	e1a04003 	mov	r4, r3
     610:	e1a03002 	mov	r3, r2
     614:	e1a02001 	mov	r2, r1
     618:	e1a01000 	mov	r1, r0
     61c:	e3a00015 	mov	r0, #21
     620:	ef000000 	svc	0x00000000
     624:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     628:	e12fff1e 	bx	lr

0000062c <kill>:
     62c:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     630:	e1a04003 	mov	r4, r3
     634:	e1a03002 	mov	r3, r2
     638:	e1a02001 	mov	r2, r1
     63c:	e1a01000 	mov	r1, r0
     640:	e3a00006 	mov	r0, #6
     644:	ef000000 	svc	0x00000000
     648:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     64c:	e12fff1e 	bx	lr

00000650 <exec>:
     650:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     654:	e1a04003 	mov	r4, r3
     658:	e1a03002 	mov	r3, r2
     65c:	e1a02001 	mov	r2, r1
     660:	e1a01000 	mov	r1, r0
     664:	e3a00007 	mov	r0, #7
     668:	ef000000 	svc	0x00000000
     66c:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     670:	e12fff1e 	bx	lr

00000674 <open>:
     674:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     678:	e1a04003 	mov	r4, r3
     67c:	e1a03002 	mov	r3, r2
     680:	e1a02001 	mov	r2, r1
     684:	e1a01000 	mov	r1, r0
     688:	e3a0000f 	mov	r0, #15
     68c:	ef000000 	svc	0x00000000
     690:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     694:	e12fff1e 	bx	lr

00000698 <mknod>:
     698:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     69c:	e1a04003 	mov	r4, r3
     6a0:	e1a03002 	mov	r3, r2
     6a4:	e1a02001 	mov	r2, r1
     6a8:	e1a01000 	mov	r1, r0
     6ac:	e3a00011 	mov	r0, #17
     6b0:	ef000000 	svc	0x00000000
     6b4:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     6b8:	e12fff1e 	bx	lr

000006bc <unlink>:
     6bc:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     6c0:	e1a04003 	mov	r4, r3
     6c4:	e1a03002 	mov	r3, r2
     6c8:	e1a02001 	mov	r2, r1
     6cc:	e1a01000 	mov	r1, r0
     6d0:	e3a00012 	mov	r0, #18
     6d4:	ef000000 	svc	0x00000000
     6d8:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     6dc:	e12fff1e 	bx	lr

000006e0 <fstat>:
     6e0:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     6e4:	e1a04003 	mov	r4, r3
     6e8:	e1a03002 	mov	r3, r2
     6ec:	e1a02001 	mov	r2, r1
     6f0:	e1a01000 	mov	r1, r0
     6f4:	e3a00008 	mov	r0, #8
     6f8:	ef000000 	svc	0x00000000
     6fc:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     700:	e12fff1e 	bx	lr

00000704 <link>:
     704:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     708:	e1a04003 	mov	r4, r3
     70c:	e1a03002 	mov	r3, r2
     710:	e1a02001 	mov	r2, r1
     714:	e1a01000 	mov	r1, r0
     718:	e3a00013 	mov	r0, #19
     71c:	ef000000 	svc	0x00000000
     720:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     724:	e12fff1e 	bx	lr

00000728 <mkdir>:
     728:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     72c:	e1a04003 	mov	r4, r3
     730:	e1a03002 	mov	r3, r2
     734:	e1a02001 	mov	r2, r1
     738:	e1a01000 	mov	r1, r0
     73c:	e3a00014 	mov	r0, #20
     740:	ef000000 	svc	0x00000000
     744:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     748:	e12fff1e 	bx	lr

0000074c <chdir>:
     74c:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     750:	e1a04003 	mov	r4, r3
     754:	e1a03002 	mov	r3, r2
     758:	e1a02001 	mov	r2, r1
     75c:	e1a01000 	mov	r1, r0
     760:	e3a00009 	mov	r0, #9
     764:	ef000000 	svc	0x00000000
     768:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     76c:	e12fff1e 	bx	lr

00000770 <dup>:
     770:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     774:	e1a04003 	mov	r4, r3
     778:	e1a03002 	mov	r3, r2
     77c:	e1a02001 	mov	r2, r1
     780:	e1a01000 	mov	r1, r0
     784:	e3a0000a 	mov	r0, #10
     788:	ef000000 	svc	0x00000000
     78c:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     790:	e12fff1e 	bx	lr

00000794 <getpid>:
     794:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     798:	e1a04003 	mov	r4, r3
     79c:	e1a03002 	mov	r3, r2
     7a0:	e1a02001 	mov	r2, r1
     7a4:	e1a01000 	mov	r1, r0
     7a8:	e3a0000b 	mov	r0, #11
     7ac:	ef000000 	svc	0x00000000
     7b0:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     7b4:	e12fff1e 	bx	lr

000007b8 <sbrk>:
     7b8:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     7bc:	e1a04003 	mov	r4, r3
     7c0:	e1a03002 	mov	r3, r2
     7c4:	e1a02001 	mov	r2, r1
     7c8:	e1a01000 	mov	r1, r0
     7cc:	e3a0000c 	mov	r0, #12
     7d0:	ef000000 	svc	0x00000000
     7d4:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     7d8:	e12fff1e 	bx	lr

000007dc <sleep>:
     7dc:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     7e0:	e1a04003 	mov	r4, r3
     7e4:	e1a03002 	mov	r3, r2
     7e8:	e1a02001 	mov	r2, r1
     7ec:	e1a01000 	mov	r1, r0
     7f0:	e3a0000d 	mov	r0, #13
     7f4:	ef000000 	svc	0x00000000
     7f8:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     7fc:	e12fff1e 	bx	lr

00000800 <uptime>:
     800:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     804:	e1a04003 	mov	r4, r3
     808:	e1a03002 	mov	r3, r2
     80c:	e1a02001 	mov	r2, r1
     810:	e1a01000 	mov	r1, r0
     814:	e3a0000e 	mov	r0, #14
     818:	ef000000 	svc	0x00000000
     81c:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     820:	e12fff1e 	bx	lr

00000824 <disproc>:
     824:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     828:	e1a04003 	mov	r4, r3
     82c:	e1a03002 	mov	r3, r2
     830:	e1a02001 	mov	r2, r1
     834:	e1a01000 	mov	r1, r0
     838:	e3a00016 	mov	r0, #22
     83c:	ef000000 	svc	0x00000000
     840:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     844:	e12fff1e 	bx	lr

00000848 <srand>:
     848:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     84c:	e1a04003 	mov	r4, r3
     850:	e1a03002 	mov	r3, r2
     854:	e1a02001 	mov	r2, r1
     858:	e1a01000 	mov	r1, r0
     85c:	e3a00017 	mov	r0, #23
     860:	ef000000 	svc	0x00000000
     864:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     868:	e12fff1e 	bx	lr

0000086c <setticket>:
     86c:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     870:	e1a04003 	mov	r4, r3
     874:	e1a03002 	mov	r3, r2
     878:	e1a02001 	mov	r2, r1
     87c:	e1a01000 	mov	r1, r0
     880:	e3a00018 	mov	r0, #24
     884:	ef000000 	svc	0x00000000
     888:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     88c:	e12fff1e 	bx	lr

00000890 <putc>:
     890:	e92d4800 	push	{fp, lr}
     894:	e28db004 	add	fp, sp, #4
     898:	e24dd008 	sub	sp, sp, #8
     89c:	e50b0008 	str	r0, [fp, #-8]
     8a0:	e1a03001 	mov	r3, r1
     8a4:	e54b3009 	strb	r3, [fp, #-9]
     8a8:	e24b3009 	sub	r3, fp, #9
     8ac:	e3a02001 	mov	r2, #1
     8b0:	e1a01003 	mov	r1, r3
     8b4:	e51b0008 	ldr	r0, [fp, #-8]
     8b8:	ebffff49 	bl	5e4 <write>
     8bc:	e1a00000 	nop			@ (mov r0, r0)
     8c0:	e24bd004 	sub	sp, fp, #4
     8c4:	e8bd8800 	pop	{fp, pc}

000008c8 <printint>:
     8c8:	e92d4800 	push	{fp, lr}
     8cc:	e28db004 	add	fp, sp, #4
     8d0:	e24dd030 	sub	sp, sp, #48	@ 0x30
     8d4:	e50b0028 	str	r0, [fp, #-40]	@ 0xffffffd8
     8d8:	e50b102c 	str	r1, [fp, #-44]	@ 0xffffffd4
     8dc:	e50b2030 	str	r2, [fp, #-48]	@ 0xffffffd0
     8e0:	e50b3034 	str	r3, [fp, #-52]	@ 0xffffffcc
     8e4:	e3a03000 	mov	r3, #0
     8e8:	e50b300c 	str	r3, [fp, #-12]
     8ec:	e51b3034 	ldr	r3, [fp, #-52]	@ 0xffffffcc
     8f0:	e3530000 	cmp	r3, #0
     8f4:	0a000008 	beq	91c <printint+0x54>
     8f8:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
     8fc:	e3530000 	cmp	r3, #0
     900:	aa000005 	bge	91c <printint+0x54>
     904:	e3a03001 	mov	r3, #1
     908:	e50b300c 	str	r3, [fp, #-12]
     90c:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
     910:	e2633000 	rsb	r3, r3, #0
     914:	e50b3010 	str	r3, [fp, #-16]
     918:	ea000001 	b	924 <printint+0x5c>
     91c:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
     920:	e50b3010 	str	r3, [fp, #-16]
     924:	e3a03000 	mov	r3, #0
     928:	e50b3008 	str	r3, [fp, #-8]
     92c:	e51b2030 	ldr	r2, [fp, #-48]	@ 0xffffffd0
     930:	e51b3010 	ldr	r3, [fp, #-16]
     934:	e1a01002 	mov	r1, r2
     938:	e1a00003 	mov	r0, r3
     93c:	eb0001d5 	bl	1098 <__aeabi_uidivmod>
     940:	e1a03001 	mov	r3, r1
     944:	e1a01003 	mov	r1, r3
     948:	e51b3008 	ldr	r3, [fp, #-8]
     94c:	e2832001 	add	r2, r3, #1
     950:	e50b2008 	str	r2, [fp, #-8]
     954:	e59f20a0 	ldr	r2, [pc, #160]	@ 9fc <printint+0x134>
     958:	e7d22001 	ldrb	r2, [r2, r1]
     95c:	e2433004 	sub	r3, r3, #4
     960:	e083300b 	add	r3, r3, fp
     964:	e543201c 	strb	r2, [r3, #-28]	@ 0xffffffe4
     968:	e51b3030 	ldr	r3, [fp, #-48]	@ 0xffffffd0
     96c:	e1a01003 	mov	r1, r3
     970:	e51b0010 	ldr	r0, [fp, #-16]
     974:	eb00018a 	bl	fa4 <__udivsi3>
     978:	e1a03000 	mov	r3, r0
     97c:	e50b3010 	str	r3, [fp, #-16]
     980:	e51b3010 	ldr	r3, [fp, #-16]
     984:	e3530000 	cmp	r3, #0
     988:	1affffe7 	bne	92c <printint+0x64>
     98c:	e51b300c 	ldr	r3, [fp, #-12]
     990:	e3530000 	cmp	r3, #0
     994:	0a00000e 	beq	9d4 <printint+0x10c>
     998:	e51b3008 	ldr	r3, [fp, #-8]
     99c:	e2832001 	add	r2, r3, #1
     9a0:	e50b2008 	str	r2, [fp, #-8]
     9a4:	e2433004 	sub	r3, r3, #4
     9a8:	e083300b 	add	r3, r3, fp
     9ac:	e3a0202d 	mov	r2, #45	@ 0x2d
     9b0:	e543201c 	strb	r2, [r3, #-28]	@ 0xffffffe4
     9b4:	ea000006 	b	9d4 <printint+0x10c>
     9b8:	e24b2020 	sub	r2, fp, #32
     9bc:	e51b3008 	ldr	r3, [fp, #-8]
     9c0:	e0823003 	add	r3, r2, r3
     9c4:	e5d33000 	ldrb	r3, [r3]
     9c8:	e1a01003 	mov	r1, r3
     9cc:	e51b0028 	ldr	r0, [fp, #-40]	@ 0xffffffd8
     9d0:	ebffffae 	bl	890 <putc>
     9d4:	e51b3008 	ldr	r3, [fp, #-8]
     9d8:	e2433001 	sub	r3, r3, #1
     9dc:	e50b3008 	str	r3, [fp, #-8]
     9e0:	e51b3008 	ldr	r3, [fp, #-8]
     9e4:	e3530000 	cmp	r3, #0
     9e8:	aafffff2 	bge	9b8 <printint+0xf0>
     9ec:	e1a00000 	nop			@ (mov r0, r0)
     9f0:	e1a00000 	nop			@ (mov r0, r0)
     9f4:	e24bd004 	sub	sp, fp, #4
     9f8:	e8bd8800 	pop	{fp, pc}
     9fc:	000010e4 	.word	0x000010e4

00000a00 <printf>:
     a00:	e92d000e 	push	{r1, r2, r3}
     a04:	e92d4800 	push	{fp, lr}
     a08:	e28db004 	add	fp, sp, #4
     a0c:	e24dd024 	sub	sp, sp, #36	@ 0x24
     a10:	e50b0024 	str	r0, [fp, #-36]	@ 0xffffffdc
     a14:	e3a03000 	mov	r3, #0
     a18:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     a1c:	e28b3008 	add	r3, fp, #8
     a20:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     a24:	e3a03000 	mov	r3, #0
     a28:	e50b3010 	str	r3, [fp, #-16]
     a2c:	ea000074 	b	c04 <printf+0x204>
     a30:	e59b2004 	ldr	r2, [fp, #4]
     a34:	e51b3010 	ldr	r3, [fp, #-16]
     a38:	e0823003 	add	r3, r2, r3
     a3c:	e5d33000 	ldrb	r3, [r3]
     a40:	e50b301c 	str	r3, [fp, #-28]	@ 0xffffffe4
     a44:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
     a48:	e3530000 	cmp	r3, #0
     a4c:	1a00000b 	bne	a80 <printf+0x80>
     a50:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     a54:	e3530025 	cmp	r3, #37	@ 0x25
     a58:	1a000002 	bne	a68 <printf+0x68>
     a5c:	e3a03025 	mov	r3, #37	@ 0x25
     a60:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     a64:	ea000063 	b	bf8 <printf+0x1f8>
     a68:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     a6c:	e6ef3073 	uxtb	r3, r3
     a70:	e1a01003 	mov	r1, r3
     a74:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     a78:	ebffff84 	bl	890 <putc>
     a7c:	ea00005d 	b	bf8 <printf+0x1f8>
     a80:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
     a84:	e3530025 	cmp	r3, #37	@ 0x25
     a88:	1a00005a 	bne	bf8 <printf+0x1f8>
     a8c:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     a90:	e3530064 	cmp	r3, #100	@ 0x64
     a94:	1a00000a 	bne	ac4 <printf+0xc4>
     a98:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     a9c:	e5933000 	ldr	r3, [r3]
     aa0:	e1a01003 	mov	r1, r3
     aa4:	e3a03001 	mov	r3, #1
     aa8:	e3a0200a 	mov	r2, #10
     aac:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     ab0:	ebffff84 	bl	8c8 <printint>
     ab4:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     ab8:	e2833004 	add	r3, r3, #4
     abc:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     ac0:	ea00004a 	b	bf0 <printf+0x1f0>
     ac4:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     ac8:	e3530078 	cmp	r3, #120	@ 0x78
     acc:	0a000002 	beq	adc <printf+0xdc>
     ad0:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     ad4:	e3530070 	cmp	r3, #112	@ 0x70
     ad8:	1a00000a 	bne	b08 <printf+0x108>
     adc:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     ae0:	e5933000 	ldr	r3, [r3]
     ae4:	e1a01003 	mov	r1, r3
     ae8:	e3a03000 	mov	r3, #0
     aec:	e3a02010 	mov	r2, #16
     af0:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     af4:	ebffff73 	bl	8c8 <printint>
     af8:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     afc:	e2833004 	add	r3, r3, #4
     b00:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     b04:	ea000039 	b	bf0 <printf+0x1f0>
     b08:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     b0c:	e3530073 	cmp	r3, #115	@ 0x73
     b10:	1a000018 	bne	b78 <printf+0x178>
     b14:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     b18:	e5933000 	ldr	r3, [r3]
     b1c:	e50b300c 	str	r3, [fp, #-12]
     b20:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     b24:	e2833004 	add	r3, r3, #4
     b28:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     b2c:	e51b300c 	ldr	r3, [fp, #-12]
     b30:	e3530000 	cmp	r3, #0
     b34:	1a00000a 	bne	b64 <printf+0x164>
     b38:	e59f30f4 	ldr	r3, [pc, #244]	@ c34 <printf+0x234>
     b3c:	e50b300c 	str	r3, [fp, #-12]
     b40:	ea000007 	b	b64 <printf+0x164>
     b44:	e51b300c 	ldr	r3, [fp, #-12]
     b48:	e5d33000 	ldrb	r3, [r3]
     b4c:	e1a01003 	mov	r1, r3
     b50:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     b54:	ebffff4d 	bl	890 <putc>
     b58:	e51b300c 	ldr	r3, [fp, #-12]
     b5c:	e2833001 	add	r3, r3, #1
     b60:	e50b300c 	str	r3, [fp, #-12]
     b64:	e51b300c 	ldr	r3, [fp, #-12]
     b68:	e5d33000 	ldrb	r3, [r3]
     b6c:	e3530000 	cmp	r3, #0
     b70:	1afffff3 	bne	b44 <printf+0x144>
     b74:	ea00001d 	b	bf0 <printf+0x1f0>
     b78:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     b7c:	e3530063 	cmp	r3, #99	@ 0x63
     b80:	1a000009 	bne	bac <printf+0x1ac>
     b84:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     b88:	e5933000 	ldr	r3, [r3]
     b8c:	e6ef3073 	uxtb	r3, r3
     b90:	e1a01003 	mov	r1, r3
     b94:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     b98:	ebffff3c 	bl	890 <putc>
     b9c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     ba0:	e2833004 	add	r3, r3, #4
     ba4:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     ba8:	ea000010 	b	bf0 <printf+0x1f0>
     bac:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     bb0:	e3530025 	cmp	r3, #37	@ 0x25
     bb4:	1a000005 	bne	bd0 <printf+0x1d0>
     bb8:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     bbc:	e6ef3073 	uxtb	r3, r3
     bc0:	e1a01003 	mov	r1, r3
     bc4:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     bc8:	ebffff30 	bl	890 <putc>
     bcc:	ea000007 	b	bf0 <printf+0x1f0>
     bd0:	e3a01025 	mov	r1, #37	@ 0x25
     bd4:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     bd8:	ebffff2c 	bl	890 <putc>
     bdc:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     be0:	e6ef3073 	uxtb	r3, r3
     be4:	e1a01003 	mov	r1, r3
     be8:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     bec:	ebffff27 	bl	890 <putc>
     bf0:	e3a03000 	mov	r3, #0
     bf4:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     bf8:	e51b3010 	ldr	r3, [fp, #-16]
     bfc:	e2833001 	add	r3, r3, #1
     c00:	e50b3010 	str	r3, [fp, #-16]
     c04:	e59b2004 	ldr	r2, [fp, #4]
     c08:	e51b3010 	ldr	r3, [fp, #-16]
     c0c:	e0823003 	add	r3, r2, r3
     c10:	e5d33000 	ldrb	r3, [r3]
     c14:	e3530000 	cmp	r3, #0
     c18:	1affff84 	bne	a30 <printf+0x30>
     c1c:	e1a00000 	nop			@ (mov r0, r0)
     c20:	e1a00000 	nop			@ (mov r0, r0)
     c24:	e24bd004 	sub	sp, fp, #4
     c28:	e8bd4800 	pop	{fp, lr}
     c2c:	e28dd00c 	add	sp, sp, #12
     c30:	e12fff1e 	bx	lr
     c34:	000010dc 	.word	0x000010dc

00000c38 <free>:
     c38:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     c3c:	e28db000 	add	fp, sp, #0
     c40:	e24dd014 	sub	sp, sp, #20
     c44:	e50b0010 	str	r0, [fp, #-16]
     c48:	e51b3010 	ldr	r3, [fp, #-16]
     c4c:	e2433008 	sub	r3, r3, #8
     c50:	e50b300c 	str	r3, [fp, #-12]
     c54:	e59f3154 	ldr	r3, [pc, #340]	@ db0 <free+0x178>
     c58:	e5933000 	ldr	r3, [r3]
     c5c:	e50b3008 	str	r3, [fp, #-8]
     c60:	ea000010 	b	ca8 <free+0x70>
     c64:	e51b3008 	ldr	r3, [fp, #-8]
     c68:	e5933000 	ldr	r3, [r3]
     c6c:	e51b2008 	ldr	r2, [fp, #-8]
     c70:	e1520003 	cmp	r2, r3
     c74:	3a000008 	bcc	c9c <free+0x64>
     c78:	e51b200c 	ldr	r2, [fp, #-12]
     c7c:	e51b3008 	ldr	r3, [fp, #-8]
     c80:	e1520003 	cmp	r2, r3
     c84:	8a000010 	bhi	ccc <free+0x94>
     c88:	e51b3008 	ldr	r3, [fp, #-8]
     c8c:	e5933000 	ldr	r3, [r3]
     c90:	e51b200c 	ldr	r2, [fp, #-12]
     c94:	e1520003 	cmp	r2, r3
     c98:	3a00000b 	bcc	ccc <free+0x94>
     c9c:	e51b3008 	ldr	r3, [fp, #-8]
     ca0:	e5933000 	ldr	r3, [r3]
     ca4:	e50b3008 	str	r3, [fp, #-8]
     ca8:	e51b200c 	ldr	r2, [fp, #-12]
     cac:	e51b3008 	ldr	r3, [fp, #-8]
     cb0:	e1520003 	cmp	r2, r3
     cb4:	9affffea 	bls	c64 <free+0x2c>
     cb8:	e51b3008 	ldr	r3, [fp, #-8]
     cbc:	e5933000 	ldr	r3, [r3]
     cc0:	e51b200c 	ldr	r2, [fp, #-12]
     cc4:	e1520003 	cmp	r2, r3
     cc8:	2affffe5 	bcs	c64 <free+0x2c>
     ccc:	e51b300c 	ldr	r3, [fp, #-12]
     cd0:	e5933004 	ldr	r3, [r3, #4]
     cd4:	e1a03183 	lsl	r3, r3, #3
     cd8:	e51b200c 	ldr	r2, [fp, #-12]
     cdc:	e0822003 	add	r2, r2, r3
     ce0:	e51b3008 	ldr	r3, [fp, #-8]
     ce4:	e5933000 	ldr	r3, [r3]
     ce8:	e1520003 	cmp	r2, r3
     cec:	1a00000d 	bne	d28 <free+0xf0>
     cf0:	e51b300c 	ldr	r3, [fp, #-12]
     cf4:	e5932004 	ldr	r2, [r3, #4]
     cf8:	e51b3008 	ldr	r3, [fp, #-8]
     cfc:	e5933000 	ldr	r3, [r3]
     d00:	e5933004 	ldr	r3, [r3, #4]
     d04:	e0822003 	add	r2, r2, r3
     d08:	e51b300c 	ldr	r3, [fp, #-12]
     d0c:	e5832004 	str	r2, [r3, #4]
     d10:	e51b3008 	ldr	r3, [fp, #-8]
     d14:	e5933000 	ldr	r3, [r3]
     d18:	e5932000 	ldr	r2, [r3]
     d1c:	e51b300c 	ldr	r3, [fp, #-12]
     d20:	e5832000 	str	r2, [r3]
     d24:	ea000003 	b	d38 <free+0x100>
     d28:	e51b3008 	ldr	r3, [fp, #-8]
     d2c:	e5932000 	ldr	r2, [r3]
     d30:	e51b300c 	ldr	r3, [fp, #-12]
     d34:	e5832000 	str	r2, [r3]
     d38:	e51b3008 	ldr	r3, [fp, #-8]
     d3c:	e5933004 	ldr	r3, [r3, #4]
     d40:	e1a03183 	lsl	r3, r3, #3
     d44:	e51b2008 	ldr	r2, [fp, #-8]
     d48:	e0823003 	add	r3, r2, r3
     d4c:	e51b200c 	ldr	r2, [fp, #-12]
     d50:	e1520003 	cmp	r2, r3
     d54:	1a00000b 	bne	d88 <free+0x150>
     d58:	e51b3008 	ldr	r3, [fp, #-8]
     d5c:	e5932004 	ldr	r2, [r3, #4]
     d60:	e51b300c 	ldr	r3, [fp, #-12]
     d64:	e5933004 	ldr	r3, [r3, #4]
     d68:	e0822003 	add	r2, r2, r3
     d6c:	e51b3008 	ldr	r3, [fp, #-8]
     d70:	e5832004 	str	r2, [r3, #4]
     d74:	e51b300c 	ldr	r3, [fp, #-12]
     d78:	e5932000 	ldr	r2, [r3]
     d7c:	e51b3008 	ldr	r3, [fp, #-8]
     d80:	e5832000 	str	r2, [r3]
     d84:	ea000002 	b	d94 <free+0x15c>
     d88:	e51b3008 	ldr	r3, [fp, #-8]
     d8c:	e51b200c 	ldr	r2, [fp, #-12]
     d90:	e5832000 	str	r2, [r3]
     d94:	e59f2014 	ldr	r2, [pc, #20]	@ db0 <free+0x178>
     d98:	e51b3008 	ldr	r3, [fp, #-8]
     d9c:	e5823000 	str	r3, [r2]
     da0:	e1a00000 	nop			@ (mov r0, r0)
     da4:	e28bd000 	add	sp, fp, #0
     da8:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     dac:	e12fff1e 	bx	lr
     db0:	00001100 	.word	0x00001100

00000db4 <morecore>:
     db4:	e92d4800 	push	{fp, lr}
     db8:	e28db004 	add	fp, sp, #4
     dbc:	e24dd010 	sub	sp, sp, #16
     dc0:	e50b0010 	str	r0, [fp, #-16]
     dc4:	e51b3010 	ldr	r3, [fp, #-16]
     dc8:	e3530a01 	cmp	r3, #4096	@ 0x1000
     dcc:	2a000001 	bcs	dd8 <morecore+0x24>
     dd0:	e3a03a01 	mov	r3, #4096	@ 0x1000
     dd4:	e50b3010 	str	r3, [fp, #-16]
     dd8:	e51b3010 	ldr	r3, [fp, #-16]
     ddc:	e1a03183 	lsl	r3, r3, #3
     de0:	e1a00003 	mov	r0, r3
     de4:	ebfffe73 	bl	7b8 <sbrk>
     de8:	e50b0008 	str	r0, [fp, #-8]
     dec:	e51b3008 	ldr	r3, [fp, #-8]
     df0:	e3730001 	cmn	r3, #1
     df4:	1a000001 	bne	e00 <morecore+0x4c>
     df8:	e3a03000 	mov	r3, #0
     dfc:	ea00000a 	b	e2c <morecore+0x78>
     e00:	e51b3008 	ldr	r3, [fp, #-8]
     e04:	e50b300c 	str	r3, [fp, #-12]
     e08:	e51b300c 	ldr	r3, [fp, #-12]
     e0c:	e51b2010 	ldr	r2, [fp, #-16]
     e10:	e5832004 	str	r2, [r3, #4]
     e14:	e51b300c 	ldr	r3, [fp, #-12]
     e18:	e2833008 	add	r3, r3, #8
     e1c:	e1a00003 	mov	r0, r3
     e20:	ebffff84 	bl	c38 <free>
     e24:	e59f300c 	ldr	r3, [pc, #12]	@ e38 <morecore+0x84>
     e28:	e5933000 	ldr	r3, [r3]
     e2c:	e1a00003 	mov	r0, r3
     e30:	e24bd004 	sub	sp, fp, #4
     e34:	e8bd8800 	pop	{fp, pc}
     e38:	00001100 	.word	0x00001100

00000e3c <malloc>:
     e3c:	e92d4800 	push	{fp, lr}
     e40:	e28db004 	add	fp, sp, #4
     e44:	e24dd018 	sub	sp, sp, #24
     e48:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
     e4c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     e50:	e2833007 	add	r3, r3, #7
     e54:	e1a031a3 	lsr	r3, r3, #3
     e58:	e2833001 	add	r3, r3, #1
     e5c:	e50b3010 	str	r3, [fp, #-16]
     e60:	e59f3134 	ldr	r3, [pc, #308]	@ f9c <malloc+0x160>
     e64:	e5933000 	ldr	r3, [r3]
     e68:	e50b300c 	str	r3, [fp, #-12]
     e6c:	e51b300c 	ldr	r3, [fp, #-12]
     e70:	e3530000 	cmp	r3, #0
     e74:	1a00000b 	bne	ea8 <malloc+0x6c>
     e78:	e59f3120 	ldr	r3, [pc, #288]	@ fa0 <malloc+0x164>
     e7c:	e50b300c 	str	r3, [fp, #-12]
     e80:	e59f2114 	ldr	r2, [pc, #276]	@ f9c <malloc+0x160>
     e84:	e51b300c 	ldr	r3, [fp, #-12]
     e88:	e5823000 	str	r3, [r2]
     e8c:	e59f3108 	ldr	r3, [pc, #264]	@ f9c <malloc+0x160>
     e90:	e5933000 	ldr	r3, [r3]
     e94:	e59f2104 	ldr	r2, [pc, #260]	@ fa0 <malloc+0x164>
     e98:	e5823000 	str	r3, [r2]
     e9c:	e59f30fc 	ldr	r3, [pc, #252]	@ fa0 <malloc+0x164>
     ea0:	e3a02000 	mov	r2, #0
     ea4:	e5832004 	str	r2, [r3, #4]
     ea8:	e51b300c 	ldr	r3, [fp, #-12]
     eac:	e5933000 	ldr	r3, [r3]
     eb0:	e50b3008 	str	r3, [fp, #-8]
     eb4:	e51b3008 	ldr	r3, [fp, #-8]
     eb8:	e5933004 	ldr	r3, [r3, #4]
     ebc:	e51b2010 	ldr	r2, [fp, #-16]
     ec0:	e1520003 	cmp	r2, r3
     ec4:	8a00001e 	bhi	f44 <malloc+0x108>
     ec8:	e51b3008 	ldr	r3, [fp, #-8]
     ecc:	e5933004 	ldr	r3, [r3, #4]
     ed0:	e51b2010 	ldr	r2, [fp, #-16]
     ed4:	e1520003 	cmp	r2, r3
     ed8:	1a000004 	bne	ef0 <malloc+0xb4>
     edc:	e51b3008 	ldr	r3, [fp, #-8]
     ee0:	e5932000 	ldr	r2, [r3]
     ee4:	e51b300c 	ldr	r3, [fp, #-12]
     ee8:	e5832000 	str	r2, [r3]
     eec:	ea00000e 	b	f2c <malloc+0xf0>
     ef0:	e51b3008 	ldr	r3, [fp, #-8]
     ef4:	e5932004 	ldr	r2, [r3, #4]
     ef8:	e51b3010 	ldr	r3, [fp, #-16]
     efc:	e0422003 	sub	r2, r2, r3
     f00:	e51b3008 	ldr	r3, [fp, #-8]
     f04:	e5832004 	str	r2, [r3, #4]
     f08:	e51b3008 	ldr	r3, [fp, #-8]
     f0c:	e5933004 	ldr	r3, [r3, #4]
     f10:	e1a03183 	lsl	r3, r3, #3
     f14:	e51b2008 	ldr	r2, [fp, #-8]
     f18:	e0823003 	add	r3, r2, r3
     f1c:	e50b3008 	str	r3, [fp, #-8]
     f20:	e51b3008 	ldr	r3, [fp, #-8]
     f24:	e51b2010 	ldr	r2, [fp, #-16]
     f28:	e5832004 	str	r2, [r3, #4]
     f2c:	e59f2068 	ldr	r2, [pc, #104]	@ f9c <malloc+0x160>
     f30:	e51b300c 	ldr	r3, [fp, #-12]
     f34:	e5823000 	str	r3, [r2]
     f38:	e51b3008 	ldr	r3, [fp, #-8]
     f3c:	e2833008 	add	r3, r3, #8
     f40:	ea000012 	b	f90 <malloc+0x154>
     f44:	e59f3050 	ldr	r3, [pc, #80]	@ f9c <malloc+0x160>
     f48:	e5933000 	ldr	r3, [r3]
     f4c:	e51b2008 	ldr	r2, [fp, #-8]
     f50:	e1520003 	cmp	r2, r3
     f54:	1a000007 	bne	f78 <malloc+0x13c>
     f58:	e51b0010 	ldr	r0, [fp, #-16]
     f5c:	ebffff94 	bl	db4 <morecore>
     f60:	e50b0008 	str	r0, [fp, #-8]
     f64:	e51b3008 	ldr	r3, [fp, #-8]
     f68:	e3530000 	cmp	r3, #0
     f6c:	1a000001 	bne	f78 <malloc+0x13c>
     f70:	e3a03000 	mov	r3, #0
     f74:	ea000005 	b	f90 <malloc+0x154>
     f78:	e51b3008 	ldr	r3, [fp, #-8]
     f7c:	e50b300c 	str	r3, [fp, #-12]
     f80:	e51b3008 	ldr	r3, [fp, #-8]
     f84:	e5933000 	ldr	r3, [r3]
     f88:	e50b3008 	str	r3, [fp, #-8]
     f8c:	eaffffc8 	b	eb4 <malloc+0x78>
     f90:	e1a00003 	mov	r0, r3
     f94:	e24bd004 	sub	sp, fp, #4
     f98:	e8bd8800 	pop	{fp, pc}
     f9c:	00001100 	.word	0x00001100
     fa0:	000010f8 	.word	0x000010f8

00000fa4 <__udivsi3>:
     fa4:	e2512001 	subs	r2, r1, #1
     fa8:	012fff1e 	bxeq	lr
     fac:	3a000036 	bcc	108c <__udivsi3+0xe8>
     fb0:	e1500001 	cmp	r0, r1
     fb4:	9a000022 	bls	1044 <__udivsi3+0xa0>
     fb8:	e1110002 	tst	r1, r2
     fbc:	0a000023 	beq	1050 <__udivsi3+0xac>
     fc0:	e311020e 	tst	r1, #-536870912	@ 0xe0000000
     fc4:	01a01181 	lsleq	r1, r1, #3
     fc8:	03a03008 	moveq	r3, #8
     fcc:	13a03001 	movne	r3, #1
     fd0:	e3510201 	cmp	r1, #268435456	@ 0x10000000
     fd4:	31510000 	cmpcc	r1, r0
     fd8:	31a01201 	lslcc	r1, r1, #4
     fdc:	31a03203 	lslcc	r3, r3, #4
     fe0:	3afffffa 	bcc	fd0 <__udivsi3+0x2c>
     fe4:	e3510102 	cmp	r1, #-2147483648	@ 0x80000000
     fe8:	31510000 	cmpcc	r1, r0
     fec:	31a01081 	lslcc	r1, r1, #1
     ff0:	31a03083 	lslcc	r3, r3, #1
     ff4:	3afffffa 	bcc	fe4 <__udivsi3+0x40>
     ff8:	e3a02000 	mov	r2, #0
     ffc:	e1500001 	cmp	r0, r1
    1000:	20400001 	subcs	r0, r0, r1
    1004:	21822003 	orrcs	r2, r2, r3
    1008:	e15000a1 	cmp	r0, r1, lsr #1
    100c:	204000a1 	subcs	r0, r0, r1, lsr #1
    1010:	218220a3 	orrcs	r2, r2, r3, lsr #1
    1014:	e1500121 	cmp	r0, r1, lsr #2
    1018:	20400121 	subcs	r0, r0, r1, lsr #2
    101c:	21822123 	orrcs	r2, r2, r3, lsr #2
    1020:	e15001a1 	cmp	r0, r1, lsr #3
    1024:	204001a1 	subcs	r0, r0, r1, lsr #3
    1028:	218221a3 	orrcs	r2, r2, r3, lsr #3
    102c:	e3500000 	cmp	r0, #0
    1030:	11b03223 	lsrsne	r3, r3, #4
    1034:	11a01221 	lsrne	r1, r1, #4
    1038:	1affffef 	bne	ffc <__udivsi3+0x58>
    103c:	e1a00002 	mov	r0, r2
    1040:	e12fff1e 	bx	lr
    1044:	03a00001 	moveq	r0, #1
    1048:	13a00000 	movne	r0, #0
    104c:	e12fff1e 	bx	lr
    1050:	e3510801 	cmp	r1, #65536	@ 0x10000
    1054:	21a01821 	lsrcs	r1, r1, #16
    1058:	23a02010 	movcs	r2, #16
    105c:	33a02000 	movcc	r2, #0
    1060:	e3510c01 	cmp	r1, #256	@ 0x100
    1064:	21a01421 	lsrcs	r1, r1, #8
    1068:	22822008 	addcs	r2, r2, #8
    106c:	e3510010 	cmp	r1, #16
    1070:	21a01221 	lsrcs	r1, r1, #4
    1074:	22822004 	addcs	r2, r2, #4
    1078:	e3510004 	cmp	r1, #4
    107c:	82822003 	addhi	r2, r2, #3
    1080:	908220a1 	addls	r2, r2, r1, lsr #1
    1084:	e1a00230 	lsr	r0, r0, r2
    1088:	e12fff1e 	bx	lr
    108c:	e3500000 	cmp	r0, #0
    1090:	13e00000 	mvnne	r0, #0
    1094:	ea000007 	b	10b8 <__aeabi_idiv0>

00001098 <__aeabi_uidivmod>:
    1098:	e3510000 	cmp	r1, #0
    109c:	0afffffa 	beq	108c <__udivsi3+0xe8>
    10a0:	e92d4003 	push	{r0, r1, lr}
    10a4:	ebffffbe 	bl	fa4 <__udivsi3>
    10a8:	e8bd4006 	pop	{r1, r2, lr}
    10ac:	e0030092 	mul	r3, r2, r0
    10b0:	e0411003 	sub	r1, r1, r3
    10b4:	e12fff1e 	bx	lr

000010b8 <__aeabi_idiv0>:
    10b8:	e12fff1e 	bx	lr
