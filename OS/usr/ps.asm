
_ps:     file format elf32-littlearm


Disassembly of section .text:

00000000 <main>:
       0:	e92d4800 	push	{fp, lr}
       4:	e28db004 	add	fp, sp, #4
       8:	e24dd008 	sub	sp, sp, #8
       c:	e50b0008 	str	r0, [fp, #-8]
      10:	e50b100c 	str	r1, [fp, #-12]
      14:	e51b3008 	ldr	r3, [fp, #-8]
      18:	e3530001 	cmp	r3, #1
      1c:	0a000003 	beq	30 <main+0x30>
      20:	e59f1010 	ldr	r1, [pc, #16]	; 38 <main+0x38>
      24:	e3a00002 	mov	r0, #2
      28:	eb00025a 	bl	998 <printf>
      2c:	eb000140 	bl	534 <exit>
      30:	eb0001f3 	bl	804 <disproc>
      34:	eb00013e 	bl	534 <exit>
      38:	00001054 	.word	0x00001054

0000003c <strcpy>:
      3c:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
      40:	e28db000 	add	fp, sp, #0
      44:	e24dd014 	sub	sp, sp, #20
      48:	e50b0010 	str	r0, [fp, #-16]
      4c:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
      50:	e51b3010 	ldr	r3, [fp, #-16]
      54:	e50b3008 	str	r3, [fp, #-8]
      58:	e1a00000 	nop			; (mov r0, r0)
      5c:	e51b2014 	ldr	r2, [fp, #-20]	; 0xffffffec
      60:	e2823001 	add	r3, r2, #1
      64:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
      68:	e51b3010 	ldr	r3, [fp, #-16]
      6c:	e2831001 	add	r1, r3, #1
      70:	e50b1010 	str	r1, [fp, #-16]
      74:	e5d22000 	ldrb	r2, [r2]
      78:	e5c32000 	strb	r2, [r3]
      7c:	e5d33000 	ldrb	r3, [r3]
      80:	e3530000 	cmp	r3, #0
      84:	1afffff4 	bne	5c <strcpy+0x20>
      88:	e51b3008 	ldr	r3, [fp, #-8]
      8c:	e1a00003 	mov	r0, r3
      90:	e28bd000 	add	sp, fp, #0
      94:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
      98:	e12fff1e 	bx	lr

0000009c <strcmp>:
      9c:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
      a0:	e28db000 	add	fp, sp, #0
      a4:	e24dd00c 	sub	sp, sp, #12
      a8:	e50b0008 	str	r0, [fp, #-8]
      ac:	e50b100c 	str	r1, [fp, #-12]
      b0:	ea000005 	b	cc <strcmp+0x30>
      b4:	e51b3008 	ldr	r3, [fp, #-8]
      b8:	e2833001 	add	r3, r3, #1
      bc:	e50b3008 	str	r3, [fp, #-8]
      c0:	e51b300c 	ldr	r3, [fp, #-12]
      c4:	e2833001 	add	r3, r3, #1
      c8:	e50b300c 	str	r3, [fp, #-12]
      cc:	e51b3008 	ldr	r3, [fp, #-8]
      d0:	e5d33000 	ldrb	r3, [r3]
      d4:	e3530000 	cmp	r3, #0
      d8:	0a000005 	beq	f4 <strcmp+0x58>
      dc:	e51b3008 	ldr	r3, [fp, #-8]
      e0:	e5d32000 	ldrb	r2, [r3]
      e4:	e51b300c 	ldr	r3, [fp, #-12]
      e8:	e5d33000 	ldrb	r3, [r3]
      ec:	e1520003 	cmp	r2, r3
      f0:	0affffef 	beq	b4 <strcmp+0x18>
      f4:	e51b3008 	ldr	r3, [fp, #-8]
      f8:	e5d33000 	ldrb	r3, [r3]
      fc:	e1a02003 	mov	r2, r3
     100:	e51b300c 	ldr	r3, [fp, #-12]
     104:	e5d33000 	ldrb	r3, [r3]
     108:	e0423003 	sub	r3, r2, r3
     10c:	e1a00003 	mov	r0, r3
     110:	e28bd000 	add	sp, fp, #0
     114:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     118:	e12fff1e 	bx	lr

0000011c <strlen>:
     11c:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     120:	e28db000 	add	fp, sp, #0
     124:	e24dd014 	sub	sp, sp, #20
     128:	e50b0010 	str	r0, [fp, #-16]
     12c:	e3a03000 	mov	r3, #0
     130:	e50b3008 	str	r3, [fp, #-8]
     134:	ea000002 	b	144 <strlen+0x28>
     138:	e51b3008 	ldr	r3, [fp, #-8]
     13c:	e2833001 	add	r3, r3, #1
     140:	e50b3008 	str	r3, [fp, #-8]
     144:	e51b3008 	ldr	r3, [fp, #-8]
     148:	e51b2010 	ldr	r2, [fp, #-16]
     14c:	e0823003 	add	r3, r2, r3
     150:	e5d33000 	ldrb	r3, [r3]
     154:	e3530000 	cmp	r3, #0
     158:	1afffff6 	bne	138 <strlen+0x1c>
     15c:	e51b3008 	ldr	r3, [fp, #-8]
     160:	e1a00003 	mov	r0, r3
     164:	e28bd000 	add	sp, fp, #0
     168:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     16c:	e12fff1e 	bx	lr

00000170 <memset>:
     170:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     174:	e28db000 	add	fp, sp, #0
     178:	e24dd024 	sub	sp, sp, #36	; 0x24
     17c:	e50b0018 	str	r0, [fp, #-24]	; 0xffffffe8
     180:	e50b101c 	str	r1, [fp, #-28]	; 0xffffffe4
     184:	e50b2020 	str	r2, [fp, #-32]	; 0xffffffe0
     188:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     18c:	e50b3008 	str	r3, [fp, #-8]
     190:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     194:	e54b300d 	strb	r3, [fp, #-13]
     198:	e55b300d 	ldrb	r3, [fp, #-13]
     19c:	e1a02c03 	lsl	r2, r3, #24
     1a0:	e55b300d 	ldrb	r3, [fp, #-13]
     1a4:	e1a03803 	lsl	r3, r3, #16
     1a8:	e1822003 	orr	r2, r2, r3
     1ac:	e55b300d 	ldrb	r3, [fp, #-13]
     1b0:	e1a03403 	lsl	r3, r3, #8
     1b4:	e1822003 	orr	r2, r2, r3
     1b8:	e55b300d 	ldrb	r3, [fp, #-13]
     1bc:	e1823003 	orr	r3, r2, r3
     1c0:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
     1c4:	ea000008 	b	1ec <memset+0x7c>
     1c8:	e51b3008 	ldr	r3, [fp, #-8]
     1cc:	e55b200d 	ldrb	r2, [fp, #-13]
     1d0:	e5c32000 	strb	r2, [r3]
     1d4:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
     1d8:	e2433001 	sub	r3, r3, #1
     1dc:	e50b3020 	str	r3, [fp, #-32]	; 0xffffffe0
     1e0:	e51b3008 	ldr	r3, [fp, #-8]
     1e4:	e2833001 	add	r3, r3, #1
     1e8:	e50b3008 	str	r3, [fp, #-8]
     1ec:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
     1f0:	e3530000 	cmp	r3, #0
     1f4:	0a000003 	beq	208 <memset+0x98>
     1f8:	e51b3008 	ldr	r3, [fp, #-8]
     1fc:	e2033003 	and	r3, r3, #3
     200:	e3530000 	cmp	r3, #0
     204:	1affffef 	bne	1c8 <memset+0x58>
     208:	e51b3008 	ldr	r3, [fp, #-8]
     20c:	e50b300c 	str	r3, [fp, #-12]
     210:	ea000008 	b	238 <memset+0xc8>
     214:	e51b300c 	ldr	r3, [fp, #-12]
     218:	e51b2014 	ldr	r2, [fp, #-20]	; 0xffffffec
     21c:	e5832000 	str	r2, [r3]
     220:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
     224:	e2433004 	sub	r3, r3, #4
     228:	e50b3020 	str	r3, [fp, #-32]	; 0xffffffe0
     22c:	e51b300c 	ldr	r3, [fp, #-12]
     230:	e2833004 	add	r3, r3, #4
     234:	e50b300c 	str	r3, [fp, #-12]
     238:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
     23c:	e3530003 	cmp	r3, #3
     240:	8afffff3 	bhi	214 <memset+0xa4>
     244:	e51b300c 	ldr	r3, [fp, #-12]
     248:	e50b3008 	str	r3, [fp, #-8]
     24c:	ea000008 	b	274 <memset+0x104>
     250:	e51b3008 	ldr	r3, [fp, #-8]
     254:	e55b200d 	ldrb	r2, [fp, #-13]
     258:	e5c32000 	strb	r2, [r3]
     25c:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
     260:	e2433001 	sub	r3, r3, #1
     264:	e50b3020 	str	r3, [fp, #-32]	; 0xffffffe0
     268:	e51b3008 	ldr	r3, [fp, #-8]
     26c:	e2833001 	add	r3, r3, #1
     270:	e50b3008 	str	r3, [fp, #-8]
     274:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
     278:	e3530000 	cmp	r3, #0
     27c:	1afffff3 	bne	250 <memset+0xe0>
     280:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     284:	e1a00003 	mov	r0, r3
     288:	e28bd000 	add	sp, fp, #0
     28c:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     290:	e12fff1e 	bx	lr

00000294 <strchr>:
     294:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     298:	e28db000 	add	fp, sp, #0
     29c:	e24dd00c 	sub	sp, sp, #12
     2a0:	e50b0008 	str	r0, [fp, #-8]
     2a4:	e1a03001 	mov	r3, r1
     2a8:	e54b3009 	strb	r3, [fp, #-9]
     2ac:	ea000009 	b	2d8 <strchr+0x44>
     2b0:	e51b3008 	ldr	r3, [fp, #-8]
     2b4:	e5d33000 	ldrb	r3, [r3]
     2b8:	e55b2009 	ldrb	r2, [fp, #-9]
     2bc:	e1520003 	cmp	r2, r3
     2c0:	1a000001 	bne	2cc <strchr+0x38>
     2c4:	e51b3008 	ldr	r3, [fp, #-8]
     2c8:	ea000007 	b	2ec <strchr+0x58>
     2cc:	e51b3008 	ldr	r3, [fp, #-8]
     2d0:	e2833001 	add	r3, r3, #1
     2d4:	e50b3008 	str	r3, [fp, #-8]
     2d8:	e51b3008 	ldr	r3, [fp, #-8]
     2dc:	e5d33000 	ldrb	r3, [r3]
     2e0:	e3530000 	cmp	r3, #0
     2e4:	1afffff1 	bne	2b0 <strchr+0x1c>
     2e8:	e3a03000 	mov	r3, #0
     2ec:	e1a00003 	mov	r0, r3
     2f0:	e28bd000 	add	sp, fp, #0
     2f4:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     2f8:	e12fff1e 	bx	lr

000002fc <gets>:
     2fc:	e92d4800 	push	{fp, lr}
     300:	e28db004 	add	fp, sp, #4
     304:	e24dd018 	sub	sp, sp, #24
     308:	e50b0018 	str	r0, [fp, #-24]	; 0xffffffe8
     30c:	e50b101c 	str	r1, [fp, #-28]	; 0xffffffe4
     310:	e3a03000 	mov	r3, #0
     314:	e50b3008 	str	r3, [fp, #-8]
     318:	ea000016 	b	378 <gets+0x7c>
     31c:	e24b300d 	sub	r3, fp, #13
     320:	e3a02001 	mov	r2, #1
     324:	e1a01003 	mov	r1, r3
     328:	e3a00000 	mov	r0, #0
     32c:	eb00009b 	bl	5a0 <read>
     330:	e50b000c 	str	r0, [fp, #-12]
     334:	e51b300c 	ldr	r3, [fp, #-12]
     338:	e3530000 	cmp	r3, #0
     33c:	da000013 	ble	390 <gets+0x94>
     340:	e51b3008 	ldr	r3, [fp, #-8]
     344:	e2832001 	add	r2, r3, #1
     348:	e50b2008 	str	r2, [fp, #-8]
     34c:	e1a02003 	mov	r2, r3
     350:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     354:	e0833002 	add	r3, r3, r2
     358:	e55b200d 	ldrb	r2, [fp, #-13]
     35c:	e5c32000 	strb	r2, [r3]
     360:	e55b300d 	ldrb	r3, [fp, #-13]
     364:	e353000a 	cmp	r3, #10
     368:	0a000009 	beq	394 <gets+0x98>
     36c:	e55b300d 	ldrb	r3, [fp, #-13]
     370:	e353000d 	cmp	r3, #13
     374:	0a000006 	beq	394 <gets+0x98>
     378:	e51b3008 	ldr	r3, [fp, #-8]
     37c:	e2833001 	add	r3, r3, #1
     380:	e51b201c 	ldr	r2, [fp, #-28]	; 0xffffffe4
     384:	e1520003 	cmp	r2, r3
     388:	caffffe3 	bgt	31c <gets+0x20>
     38c:	ea000000 	b	394 <gets+0x98>
     390:	e1a00000 	nop			; (mov r0, r0)
     394:	e51b3008 	ldr	r3, [fp, #-8]
     398:	e51b2018 	ldr	r2, [fp, #-24]	; 0xffffffe8
     39c:	e0823003 	add	r3, r2, r3
     3a0:	e3a02000 	mov	r2, #0
     3a4:	e5c32000 	strb	r2, [r3]
     3a8:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     3ac:	e1a00003 	mov	r0, r3
     3b0:	e24bd004 	sub	sp, fp, #4
     3b4:	e8bd8800 	pop	{fp, pc}

000003b8 <stat>:
     3b8:	e92d4800 	push	{fp, lr}
     3bc:	e28db004 	add	fp, sp, #4
     3c0:	e24dd010 	sub	sp, sp, #16
     3c4:	e50b0010 	str	r0, [fp, #-16]
     3c8:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
     3cc:	e3a01000 	mov	r1, #0
     3d0:	e51b0010 	ldr	r0, [fp, #-16]
     3d4:	eb00009e 	bl	654 <open>
     3d8:	e50b0008 	str	r0, [fp, #-8]
     3dc:	e51b3008 	ldr	r3, [fp, #-8]
     3e0:	e3530000 	cmp	r3, #0
     3e4:	aa000001 	bge	3f0 <stat+0x38>
     3e8:	e3e03000 	mvn	r3, #0
     3ec:	ea000006 	b	40c <stat+0x54>
     3f0:	e51b1014 	ldr	r1, [fp, #-20]	; 0xffffffec
     3f4:	e51b0008 	ldr	r0, [fp, #-8]
     3f8:	eb0000b0 	bl	6c0 <fstat>
     3fc:	e50b000c 	str	r0, [fp, #-12]
     400:	e51b0008 	ldr	r0, [fp, #-8]
     404:	eb000077 	bl	5e8 <close>
     408:	e51b300c 	ldr	r3, [fp, #-12]
     40c:	e1a00003 	mov	r0, r3
     410:	e24bd004 	sub	sp, fp, #4
     414:	e8bd8800 	pop	{fp, pc}

00000418 <atoi>:
     418:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     41c:	e28db000 	add	fp, sp, #0
     420:	e24dd014 	sub	sp, sp, #20
     424:	e50b0010 	str	r0, [fp, #-16]
     428:	e3a03000 	mov	r3, #0
     42c:	e50b3008 	str	r3, [fp, #-8]
     430:	ea00000c 	b	468 <atoi+0x50>
     434:	e51b2008 	ldr	r2, [fp, #-8]
     438:	e1a03002 	mov	r3, r2
     43c:	e1a03103 	lsl	r3, r3, #2
     440:	e0833002 	add	r3, r3, r2
     444:	e1a03083 	lsl	r3, r3, #1
     448:	e1a01003 	mov	r1, r3
     44c:	e51b3010 	ldr	r3, [fp, #-16]
     450:	e2832001 	add	r2, r3, #1
     454:	e50b2010 	str	r2, [fp, #-16]
     458:	e5d33000 	ldrb	r3, [r3]
     45c:	e0813003 	add	r3, r1, r3
     460:	e2433030 	sub	r3, r3, #48	; 0x30
     464:	e50b3008 	str	r3, [fp, #-8]
     468:	e51b3010 	ldr	r3, [fp, #-16]
     46c:	e5d33000 	ldrb	r3, [r3]
     470:	e353002f 	cmp	r3, #47	; 0x2f
     474:	9a000003 	bls	488 <atoi+0x70>
     478:	e51b3010 	ldr	r3, [fp, #-16]
     47c:	e5d33000 	ldrb	r3, [r3]
     480:	e3530039 	cmp	r3, #57	; 0x39
     484:	9affffea 	bls	434 <atoi+0x1c>
     488:	e51b3008 	ldr	r3, [fp, #-8]
     48c:	e1a00003 	mov	r0, r3
     490:	e28bd000 	add	sp, fp, #0
     494:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     498:	e12fff1e 	bx	lr

0000049c <memmove>:
     49c:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     4a0:	e28db000 	add	fp, sp, #0
     4a4:	e24dd01c 	sub	sp, sp, #28
     4a8:	e50b0010 	str	r0, [fp, #-16]
     4ac:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
     4b0:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
     4b4:	e51b3010 	ldr	r3, [fp, #-16]
     4b8:	e50b3008 	str	r3, [fp, #-8]
     4bc:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
     4c0:	e50b300c 	str	r3, [fp, #-12]
     4c4:	ea000007 	b	4e8 <memmove+0x4c>
     4c8:	e51b200c 	ldr	r2, [fp, #-12]
     4cc:	e2823001 	add	r3, r2, #1
     4d0:	e50b300c 	str	r3, [fp, #-12]
     4d4:	e51b3008 	ldr	r3, [fp, #-8]
     4d8:	e2831001 	add	r1, r3, #1
     4dc:	e50b1008 	str	r1, [fp, #-8]
     4e0:	e5d22000 	ldrb	r2, [r2]
     4e4:	e5c32000 	strb	r2, [r3]
     4e8:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     4ec:	e2432001 	sub	r2, r3, #1
     4f0:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
     4f4:	e3530000 	cmp	r3, #0
     4f8:	cafffff2 	bgt	4c8 <memmove+0x2c>
     4fc:	e51b3010 	ldr	r3, [fp, #-16]
     500:	e1a00003 	mov	r0, r3
     504:	e28bd000 	add	sp, fp, #0
     508:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     50c:	e12fff1e 	bx	lr

00000510 <fork>:
     510:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     514:	e1a04003 	mov	r4, r3
     518:	e1a03002 	mov	r3, r2
     51c:	e1a02001 	mov	r2, r1
     520:	e1a01000 	mov	r1, r0
     524:	e3a00001 	mov	r0, #1
     528:	ef000000 	svc	0x00000000
     52c:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     530:	e12fff1e 	bx	lr

00000534 <exit>:
     534:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     538:	e1a04003 	mov	r4, r3
     53c:	e1a03002 	mov	r3, r2
     540:	e1a02001 	mov	r2, r1
     544:	e1a01000 	mov	r1, r0
     548:	e3a00002 	mov	r0, #2
     54c:	ef000000 	svc	0x00000000
     550:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     554:	e12fff1e 	bx	lr

00000558 <wait>:
     558:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     55c:	e1a04003 	mov	r4, r3
     560:	e1a03002 	mov	r3, r2
     564:	e1a02001 	mov	r2, r1
     568:	e1a01000 	mov	r1, r0
     56c:	e3a00003 	mov	r0, #3
     570:	ef000000 	svc	0x00000000
     574:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     578:	e12fff1e 	bx	lr

0000057c <pipe>:
     57c:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     580:	e1a04003 	mov	r4, r3
     584:	e1a03002 	mov	r3, r2
     588:	e1a02001 	mov	r2, r1
     58c:	e1a01000 	mov	r1, r0
     590:	e3a00004 	mov	r0, #4
     594:	ef000000 	svc	0x00000000
     598:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     59c:	e12fff1e 	bx	lr

000005a0 <read>:
     5a0:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     5a4:	e1a04003 	mov	r4, r3
     5a8:	e1a03002 	mov	r3, r2
     5ac:	e1a02001 	mov	r2, r1
     5b0:	e1a01000 	mov	r1, r0
     5b4:	e3a00005 	mov	r0, #5
     5b8:	ef000000 	svc	0x00000000
     5bc:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     5c0:	e12fff1e 	bx	lr

000005c4 <write>:
     5c4:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     5c8:	e1a04003 	mov	r4, r3
     5cc:	e1a03002 	mov	r3, r2
     5d0:	e1a02001 	mov	r2, r1
     5d4:	e1a01000 	mov	r1, r0
     5d8:	e3a00010 	mov	r0, #16
     5dc:	ef000000 	svc	0x00000000
     5e0:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     5e4:	e12fff1e 	bx	lr

000005e8 <close>:
     5e8:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     5ec:	e1a04003 	mov	r4, r3
     5f0:	e1a03002 	mov	r3, r2
     5f4:	e1a02001 	mov	r2, r1
     5f8:	e1a01000 	mov	r1, r0
     5fc:	e3a00015 	mov	r0, #21
     600:	ef000000 	svc	0x00000000
     604:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     608:	e12fff1e 	bx	lr

0000060c <kill>:
     60c:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     610:	e1a04003 	mov	r4, r3
     614:	e1a03002 	mov	r3, r2
     618:	e1a02001 	mov	r2, r1
     61c:	e1a01000 	mov	r1, r0
     620:	e3a00006 	mov	r0, #6
     624:	ef000000 	svc	0x00000000
     628:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     62c:	e12fff1e 	bx	lr

00000630 <exec>:
     630:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     634:	e1a04003 	mov	r4, r3
     638:	e1a03002 	mov	r3, r2
     63c:	e1a02001 	mov	r2, r1
     640:	e1a01000 	mov	r1, r0
     644:	e3a00007 	mov	r0, #7
     648:	ef000000 	svc	0x00000000
     64c:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     650:	e12fff1e 	bx	lr

00000654 <open>:
     654:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     658:	e1a04003 	mov	r4, r3
     65c:	e1a03002 	mov	r3, r2
     660:	e1a02001 	mov	r2, r1
     664:	e1a01000 	mov	r1, r0
     668:	e3a0000f 	mov	r0, #15
     66c:	ef000000 	svc	0x00000000
     670:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     674:	e12fff1e 	bx	lr

00000678 <mknod>:
     678:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     67c:	e1a04003 	mov	r4, r3
     680:	e1a03002 	mov	r3, r2
     684:	e1a02001 	mov	r2, r1
     688:	e1a01000 	mov	r1, r0
     68c:	e3a00011 	mov	r0, #17
     690:	ef000000 	svc	0x00000000
     694:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     698:	e12fff1e 	bx	lr

0000069c <unlink>:
     69c:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     6a0:	e1a04003 	mov	r4, r3
     6a4:	e1a03002 	mov	r3, r2
     6a8:	e1a02001 	mov	r2, r1
     6ac:	e1a01000 	mov	r1, r0
     6b0:	e3a00012 	mov	r0, #18
     6b4:	ef000000 	svc	0x00000000
     6b8:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     6bc:	e12fff1e 	bx	lr

000006c0 <fstat>:
     6c0:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     6c4:	e1a04003 	mov	r4, r3
     6c8:	e1a03002 	mov	r3, r2
     6cc:	e1a02001 	mov	r2, r1
     6d0:	e1a01000 	mov	r1, r0
     6d4:	e3a00008 	mov	r0, #8
     6d8:	ef000000 	svc	0x00000000
     6dc:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     6e0:	e12fff1e 	bx	lr

000006e4 <link>:
     6e4:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     6e8:	e1a04003 	mov	r4, r3
     6ec:	e1a03002 	mov	r3, r2
     6f0:	e1a02001 	mov	r2, r1
     6f4:	e1a01000 	mov	r1, r0
     6f8:	e3a00013 	mov	r0, #19
     6fc:	ef000000 	svc	0x00000000
     700:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     704:	e12fff1e 	bx	lr

00000708 <mkdir>:
     708:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     70c:	e1a04003 	mov	r4, r3
     710:	e1a03002 	mov	r3, r2
     714:	e1a02001 	mov	r2, r1
     718:	e1a01000 	mov	r1, r0
     71c:	e3a00014 	mov	r0, #20
     720:	ef000000 	svc	0x00000000
     724:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     728:	e12fff1e 	bx	lr

0000072c <chdir>:
     72c:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     730:	e1a04003 	mov	r4, r3
     734:	e1a03002 	mov	r3, r2
     738:	e1a02001 	mov	r2, r1
     73c:	e1a01000 	mov	r1, r0
     740:	e3a00009 	mov	r0, #9
     744:	ef000000 	svc	0x00000000
     748:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     74c:	e12fff1e 	bx	lr

00000750 <dup>:
     750:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     754:	e1a04003 	mov	r4, r3
     758:	e1a03002 	mov	r3, r2
     75c:	e1a02001 	mov	r2, r1
     760:	e1a01000 	mov	r1, r0
     764:	e3a0000a 	mov	r0, #10
     768:	ef000000 	svc	0x00000000
     76c:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     770:	e12fff1e 	bx	lr

00000774 <getpid>:
     774:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     778:	e1a04003 	mov	r4, r3
     77c:	e1a03002 	mov	r3, r2
     780:	e1a02001 	mov	r2, r1
     784:	e1a01000 	mov	r1, r0
     788:	e3a0000b 	mov	r0, #11
     78c:	ef000000 	svc	0x00000000
     790:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     794:	e12fff1e 	bx	lr

00000798 <sbrk>:
     798:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     79c:	e1a04003 	mov	r4, r3
     7a0:	e1a03002 	mov	r3, r2
     7a4:	e1a02001 	mov	r2, r1
     7a8:	e1a01000 	mov	r1, r0
     7ac:	e3a0000c 	mov	r0, #12
     7b0:	ef000000 	svc	0x00000000
     7b4:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     7b8:	e12fff1e 	bx	lr

000007bc <sleep>:
     7bc:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     7c0:	e1a04003 	mov	r4, r3
     7c4:	e1a03002 	mov	r3, r2
     7c8:	e1a02001 	mov	r2, r1
     7cc:	e1a01000 	mov	r1, r0
     7d0:	e3a0000d 	mov	r0, #13
     7d4:	ef000000 	svc	0x00000000
     7d8:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     7dc:	e12fff1e 	bx	lr

000007e0 <uptime>:
     7e0:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     7e4:	e1a04003 	mov	r4, r3
     7e8:	e1a03002 	mov	r3, r2
     7ec:	e1a02001 	mov	r2, r1
     7f0:	e1a01000 	mov	r1, r0
     7f4:	e3a0000e 	mov	r0, #14
     7f8:	ef000000 	svc	0x00000000
     7fc:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     800:	e12fff1e 	bx	lr

00000804 <disproc>:
     804:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     808:	e1a04003 	mov	r4, r3
     80c:	e1a03002 	mov	r3, r2
     810:	e1a02001 	mov	r2, r1
     814:	e1a01000 	mov	r1, r0
     818:	e3a00016 	mov	r0, #22
     81c:	ef000000 	svc	0x00000000
     820:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     824:	e12fff1e 	bx	lr

00000828 <putc>:
     828:	e92d4800 	push	{fp, lr}
     82c:	e28db004 	add	fp, sp, #4
     830:	e24dd008 	sub	sp, sp, #8
     834:	e50b0008 	str	r0, [fp, #-8]
     838:	e1a03001 	mov	r3, r1
     83c:	e54b3009 	strb	r3, [fp, #-9]
     840:	e24b3009 	sub	r3, fp, #9
     844:	e3a02001 	mov	r2, #1
     848:	e1a01003 	mov	r1, r3
     84c:	e51b0008 	ldr	r0, [fp, #-8]
     850:	ebffff5b 	bl	5c4 <write>
     854:	e1a00000 	nop			; (mov r0, r0)
     858:	e24bd004 	sub	sp, fp, #4
     85c:	e8bd8800 	pop	{fp, pc}

00000860 <printint>:
     860:	e92d4800 	push	{fp, lr}
     864:	e28db004 	add	fp, sp, #4
     868:	e24dd030 	sub	sp, sp, #48	; 0x30
     86c:	e50b0028 	str	r0, [fp, #-40]	; 0xffffffd8
     870:	e50b102c 	str	r1, [fp, #-44]	; 0xffffffd4
     874:	e50b2030 	str	r2, [fp, #-48]	; 0xffffffd0
     878:	e50b3034 	str	r3, [fp, #-52]	; 0xffffffcc
     87c:	e3a03000 	mov	r3, #0
     880:	e50b300c 	str	r3, [fp, #-12]
     884:	e51b3034 	ldr	r3, [fp, #-52]	; 0xffffffcc
     888:	e3530000 	cmp	r3, #0
     88c:	0a000008 	beq	8b4 <printint+0x54>
     890:	e51b302c 	ldr	r3, [fp, #-44]	; 0xffffffd4
     894:	e3530000 	cmp	r3, #0
     898:	aa000005 	bge	8b4 <printint+0x54>
     89c:	e3a03001 	mov	r3, #1
     8a0:	e50b300c 	str	r3, [fp, #-12]
     8a4:	e51b302c 	ldr	r3, [fp, #-44]	; 0xffffffd4
     8a8:	e2633000 	rsb	r3, r3, #0
     8ac:	e50b3010 	str	r3, [fp, #-16]
     8b0:	ea000001 	b	8bc <printint+0x5c>
     8b4:	e51b302c 	ldr	r3, [fp, #-44]	; 0xffffffd4
     8b8:	e50b3010 	str	r3, [fp, #-16]
     8bc:	e3a03000 	mov	r3, #0
     8c0:	e50b3008 	str	r3, [fp, #-8]
     8c4:	e51b2030 	ldr	r2, [fp, #-48]	; 0xffffffd0
     8c8:	e51b3010 	ldr	r3, [fp, #-16]
     8cc:	e1a01002 	mov	r1, r2
     8d0:	e1a00003 	mov	r0, r3
     8d4:	eb0001d5 	bl	1030 <__aeabi_uidivmod>
     8d8:	e1a03001 	mov	r3, r1
     8dc:	e1a01003 	mov	r1, r3
     8e0:	e51b3008 	ldr	r3, [fp, #-8]
     8e4:	e2832001 	add	r2, r3, #1
     8e8:	e50b2008 	str	r2, [fp, #-8]
     8ec:	e59f20a0 	ldr	r2, [pc, #160]	; 994 <printint+0x134>
     8f0:	e7d22001 	ldrb	r2, [r2, r1]
     8f4:	e2433004 	sub	r3, r3, #4
     8f8:	e083300b 	add	r3, r3, fp
     8fc:	e543201c 	strb	r2, [r3, #-28]	; 0xffffffe4
     900:	e51b3030 	ldr	r3, [fp, #-48]	; 0xffffffd0
     904:	e1a01003 	mov	r1, r3
     908:	e51b0010 	ldr	r0, [fp, #-16]
     90c:	eb00018a 	bl	f3c <__udivsi3>
     910:	e1a03000 	mov	r3, r0
     914:	e50b3010 	str	r3, [fp, #-16]
     918:	e51b3010 	ldr	r3, [fp, #-16]
     91c:	e3530000 	cmp	r3, #0
     920:	1affffe7 	bne	8c4 <printint+0x64>
     924:	e51b300c 	ldr	r3, [fp, #-12]
     928:	e3530000 	cmp	r3, #0
     92c:	0a00000e 	beq	96c <printint+0x10c>
     930:	e51b3008 	ldr	r3, [fp, #-8]
     934:	e2832001 	add	r2, r3, #1
     938:	e50b2008 	str	r2, [fp, #-8]
     93c:	e2433004 	sub	r3, r3, #4
     940:	e083300b 	add	r3, r3, fp
     944:	e3a0202d 	mov	r2, #45	; 0x2d
     948:	e543201c 	strb	r2, [r3, #-28]	; 0xffffffe4
     94c:	ea000006 	b	96c <printint+0x10c>
     950:	e24b2020 	sub	r2, fp, #32
     954:	e51b3008 	ldr	r3, [fp, #-8]
     958:	e0823003 	add	r3, r2, r3
     95c:	e5d33000 	ldrb	r3, [r3]
     960:	e1a01003 	mov	r1, r3
     964:	e51b0028 	ldr	r0, [fp, #-40]	; 0xffffffd8
     968:	ebffffae 	bl	828 <putc>
     96c:	e51b3008 	ldr	r3, [fp, #-8]
     970:	e2433001 	sub	r3, r3, #1
     974:	e50b3008 	str	r3, [fp, #-8]
     978:	e51b3008 	ldr	r3, [fp, #-8]
     97c:	e3530000 	cmp	r3, #0
     980:	aafffff2 	bge	950 <printint+0xf0>
     984:	e1a00000 	nop			; (mov r0, r0)
     988:	e1a00000 	nop			; (mov r0, r0)
     98c:	e24bd004 	sub	sp, fp, #4
     990:	e8bd8800 	pop	{fp, pc}
     994:	00001070 	.word	0x00001070

00000998 <printf>:
     998:	e92d000e 	push	{r1, r2, r3}
     99c:	e92d4800 	push	{fp, lr}
     9a0:	e28db004 	add	fp, sp, #4
     9a4:	e24dd024 	sub	sp, sp, #36	; 0x24
     9a8:	e50b0024 	str	r0, [fp, #-36]	; 0xffffffdc
     9ac:	e3a03000 	mov	r3, #0
     9b0:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
     9b4:	e28b3008 	add	r3, fp, #8
     9b8:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
     9bc:	e3a03000 	mov	r3, #0
     9c0:	e50b3010 	str	r3, [fp, #-16]
     9c4:	ea000074 	b	b9c <printf+0x204>
     9c8:	e59b2004 	ldr	r2, [fp, #4]
     9cc:	e51b3010 	ldr	r3, [fp, #-16]
     9d0:	e0823003 	add	r3, r2, r3
     9d4:	e5d33000 	ldrb	r3, [r3]
     9d8:	e50b301c 	str	r3, [fp, #-28]	; 0xffffffe4
     9dc:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
     9e0:	e3530000 	cmp	r3, #0
     9e4:	1a00000b 	bne	a18 <printf+0x80>
     9e8:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     9ec:	e3530025 	cmp	r3, #37	; 0x25
     9f0:	1a000002 	bne	a00 <printf+0x68>
     9f4:	e3a03025 	mov	r3, #37	; 0x25
     9f8:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
     9fc:	ea000063 	b	b90 <printf+0x1f8>
     a00:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     a04:	e6ef3073 	uxtb	r3, r3
     a08:	e1a01003 	mov	r1, r3
     a0c:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     a10:	ebffff84 	bl	828 <putc>
     a14:	ea00005d 	b	b90 <printf+0x1f8>
     a18:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
     a1c:	e3530025 	cmp	r3, #37	; 0x25
     a20:	1a00005a 	bne	b90 <printf+0x1f8>
     a24:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     a28:	e3530064 	cmp	r3, #100	; 0x64
     a2c:	1a00000a 	bne	a5c <printf+0xc4>
     a30:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     a34:	e5933000 	ldr	r3, [r3]
     a38:	e1a01003 	mov	r1, r3
     a3c:	e3a03001 	mov	r3, #1
     a40:	e3a0200a 	mov	r2, #10
     a44:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     a48:	ebffff84 	bl	860 <printint>
     a4c:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     a50:	e2833004 	add	r3, r3, #4
     a54:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
     a58:	ea00004a 	b	b88 <printf+0x1f0>
     a5c:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     a60:	e3530078 	cmp	r3, #120	; 0x78
     a64:	0a000002 	beq	a74 <printf+0xdc>
     a68:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     a6c:	e3530070 	cmp	r3, #112	; 0x70
     a70:	1a00000a 	bne	aa0 <printf+0x108>
     a74:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     a78:	e5933000 	ldr	r3, [r3]
     a7c:	e1a01003 	mov	r1, r3
     a80:	e3a03000 	mov	r3, #0
     a84:	e3a02010 	mov	r2, #16
     a88:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     a8c:	ebffff73 	bl	860 <printint>
     a90:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     a94:	e2833004 	add	r3, r3, #4
     a98:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
     a9c:	ea000039 	b	b88 <printf+0x1f0>
     aa0:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     aa4:	e3530073 	cmp	r3, #115	; 0x73
     aa8:	1a000018 	bne	b10 <printf+0x178>
     aac:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     ab0:	e5933000 	ldr	r3, [r3]
     ab4:	e50b300c 	str	r3, [fp, #-12]
     ab8:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     abc:	e2833004 	add	r3, r3, #4
     ac0:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
     ac4:	e51b300c 	ldr	r3, [fp, #-12]
     ac8:	e3530000 	cmp	r3, #0
     acc:	1a00000a 	bne	afc <printf+0x164>
     ad0:	e59f30f4 	ldr	r3, [pc, #244]	; bcc <printf+0x234>
     ad4:	e50b300c 	str	r3, [fp, #-12]
     ad8:	ea000007 	b	afc <printf+0x164>
     adc:	e51b300c 	ldr	r3, [fp, #-12]
     ae0:	e5d33000 	ldrb	r3, [r3]
     ae4:	e1a01003 	mov	r1, r3
     ae8:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     aec:	ebffff4d 	bl	828 <putc>
     af0:	e51b300c 	ldr	r3, [fp, #-12]
     af4:	e2833001 	add	r3, r3, #1
     af8:	e50b300c 	str	r3, [fp, #-12]
     afc:	e51b300c 	ldr	r3, [fp, #-12]
     b00:	e5d33000 	ldrb	r3, [r3]
     b04:	e3530000 	cmp	r3, #0
     b08:	1afffff3 	bne	adc <printf+0x144>
     b0c:	ea00001d 	b	b88 <printf+0x1f0>
     b10:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     b14:	e3530063 	cmp	r3, #99	; 0x63
     b18:	1a000009 	bne	b44 <printf+0x1ac>
     b1c:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     b20:	e5933000 	ldr	r3, [r3]
     b24:	e6ef3073 	uxtb	r3, r3
     b28:	e1a01003 	mov	r1, r3
     b2c:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     b30:	ebffff3c 	bl	828 <putc>
     b34:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     b38:	e2833004 	add	r3, r3, #4
     b3c:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
     b40:	ea000010 	b	b88 <printf+0x1f0>
     b44:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     b48:	e3530025 	cmp	r3, #37	; 0x25
     b4c:	1a000005 	bne	b68 <printf+0x1d0>
     b50:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     b54:	e6ef3073 	uxtb	r3, r3
     b58:	e1a01003 	mov	r1, r3
     b5c:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     b60:	ebffff30 	bl	828 <putc>
     b64:	ea000007 	b	b88 <printf+0x1f0>
     b68:	e3a01025 	mov	r1, #37	; 0x25
     b6c:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     b70:	ebffff2c 	bl	828 <putc>
     b74:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     b78:	e6ef3073 	uxtb	r3, r3
     b7c:	e1a01003 	mov	r1, r3
     b80:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     b84:	ebffff27 	bl	828 <putc>
     b88:	e3a03000 	mov	r3, #0
     b8c:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
     b90:	e51b3010 	ldr	r3, [fp, #-16]
     b94:	e2833001 	add	r3, r3, #1
     b98:	e50b3010 	str	r3, [fp, #-16]
     b9c:	e59b2004 	ldr	r2, [fp, #4]
     ba0:	e51b3010 	ldr	r3, [fp, #-16]
     ba4:	e0823003 	add	r3, r2, r3
     ba8:	e5d33000 	ldrb	r3, [r3]
     bac:	e3530000 	cmp	r3, #0
     bb0:	1affff84 	bne	9c8 <printf+0x30>
     bb4:	e1a00000 	nop			; (mov r0, r0)
     bb8:	e1a00000 	nop			; (mov r0, r0)
     bbc:	e24bd004 	sub	sp, fp, #4
     bc0:	e8bd4800 	pop	{fp, lr}
     bc4:	e28dd00c 	add	sp, sp, #12
     bc8:	e12fff1e 	bx	lr
     bcc:	00001068 	.word	0x00001068

00000bd0 <free>:
     bd0:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     bd4:	e28db000 	add	fp, sp, #0
     bd8:	e24dd014 	sub	sp, sp, #20
     bdc:	e50b0010 	str	r0, [fp, #-16]
     be0:	e51b3010 	ldr	r3, [fp, #-16]
     be4:	e2433008 	sub	r3, r3, #8
     be8:	e50b300c 	str	r3, [fp, #-12]
     bec:	e59f3154 	ldr	r3, [pc, #340]	; d48 <free+0x178>
     bf0:	e5933000 	ldr	r3, [r3]
     bf4:	e50b3008 	str	r3, [fp, #-8]
     bf8:	ea000010 	b	c40 <free+0x70>
     bfc:	e51b3008 	ldr	r3, [fp, #-8]
     c00:	e5933000 	ldr	r3, [r3]
     c04:	e51b2008 	ldr	r2, [fp, #-8]
     c08:	e1520003 	cmp	r2, r3
     c0c:	3a000008 	bcc	c34 <free+0x64>
     c10:	e51b200c 	ldr	r2, [fp, #-12]
     c14:	e51b3008 	ldr	r3, [fp, #-8]
     c18:	e1520003 	cmp	r2, r3
     c1c:	8a000010 	bhi	c64 <free+0x94>
     c20:	e51b3008 	ldr	r3, [fp, #-8]
     c24:	e5933000 	ldr	r3, [r3]
     c28:	e51b200c 	ldr	r2, [fp, #-12]
     c2c:	e1520003 	cmp	r2, r3
     c30:	3a00000b 	bcc	c64 <free+0x94>
     c34:	e51b3008 	ldr	r3, [fp, #-8]
     c38:	e5933000 	ldr	r3, [r3]
     c3c:	e50b3008 	str	r3, [fp, #-8]
     c40:	e51b200c 	ldr	r2, [fp, #-12]
     c44:	e51b3008 	ldr	r3, [fp, #-8]
     c48:	e1520003 	cmp	r2, r3
     c4c:	9affffea 	bls	bfc <free+0x2c>
     c50:	e51b3008 	ldr	r3, [fp, #-8]
     c54:	e5933000 	ldr	r3, [r3]
     c58:	e51b200c 	ldr	r2, [fp, #-12]
     c5c:	e1520003 	cmp	r2, r3
     c60:	2affffe5 	bcs	bfc <free+0x2c>
     c64:	e51b300c 	ldr	r3, [fp, #-12]
     c68:	e5933004 	ldr	r3, [r3, #4]
     c6c:	e1a03183 	lsl	r3, r3, #3
     c70:	e51b200c 	ldr	r2, [fp, #-12]
     c74:	e0822003 	add	r2, r2, r3
     c78:	e51b3008 	ldr	r3, [fp, #-8]
     c7c:	e5933000 	ldr	r3, [r3]
     c80:	e1520003 	cmp	r2, r3
     c84:	1a00000d 	bne	cc0 <free+0xf0>
     c88:	e51b300c 	ldr	r3, [fp, #-12]
     c8c:	e5932004 	ldr	r2, [r3, #4]
     c90:	e51b3008 	ldr	r3, [fp, #-8]
     c94:	e5933000 	ldr	r3, [r3]
     c98:	e5933004 	ldr	r3, [r3, #4]
     c9c:	e0822003 	add	r2, r2, r3
     ca0:	e51b300c 	ldr	r3, [fp, #-12]
     ca4:	e5832004 	str	r2, [r3, #4]
     ca8:	e51b3008 	ldr	r3, [fp, #-8]
     cac:	e5933000 	ldr	r3, [r3]
     cb0:	e5932000 	ldr	r2, [r3]
     cb4:	e51b300c 	ldr	r3, [fp, #-12]
     cb8:	e5832000 	str	r2, [r3]
     cbc:	ea000003 	b	cd0 <free+0x100>
     cc0:	e51b3008 	ldr	r3, [fp, #-8]
     cc4:	e5932000 	ldr	r2, [r3]
     cc8:	e51b300c 	ldr	r3, [fp, #-12]
     ccc:	e5832000 	str	r2, [r3]
     cd0:	e51b3008 	ldr	r3, [fp, #-8]
     cd4:	e5933004 	ldr	r3, [r3, #4]
     cd8:	e1a03183 	lsl	r3, r3, #3
     cdc:	e51b2008 	ldr	r2, [fp, #-8]
     ce0:	e0823003 	add	r3, r2, r3
     ce4:	e51b200c 	ldr	r2, [fp, #-12]
     ce8:	e1520003 	cmp	r2, r3
     cec:	1a00000b 	bne	d20 <free+0x150>
     cf0:	e51b3008 	ldr	r3, [fp, #-8]
     cf4:	e5932004 	ldr	r2, [r3, #4]
     cf8:	e51b300c 	ldr	r3, [fp, #-12]
     cfc:	e5933004 	ldr	r3, [r3, #4]
     d00:	e0822003 	add	r2, r2, r3
     d04:	e51b3008 	ldr	r3, [fp, #-8]
     d08:	e5832004 	str	r2, [r3, #4]
     d0c:	e51b300c 	ldr	r3, [fp, #-12]
     d10:	e5932000 	ldr	r2, [r3]
     d14:	e51b3008 	ldr	r3, [fp, #-8]
     d18:	e5832000 	str	r2, [r3]
     d1c:	ea000002 	b	d2c <free+0x15c>
     d20:	e51b3008 	ldr	r3, [fp, #-8]
     d24:	e51b200c 	ldr	r2, [fp, #-12]
     d28:	e5832000 	str	r2, [r3]
     d2c:	e59f2014 	ldr	r2, [pc, #20]	; d48 <free+0x178>
     d30:	e51b3008 	ldr	r3, [fp, #-8]
     d34:	e5823000 	str	r3, [r2]
     d38:	e1a00000 	nop			; (mov r0, r0)
     d3c:	e28bd000 	add	sp, fp, #0
     d40:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     d44:	e12fff1e 	bx	lr
     d48:	0000108c 	.word	0x0000108c

00000d4c <morecore>:
     d4c:	e92d4800 	push	{fp, lr}
     d50:	e28db004 	add	fp, sp, #4
     d54:	e24dd010 	sub	sp, sp, #16
     d58:	e50b0010 	str	r0, [fp, #-16]
     d5c:	e51b3010 	ldr	r3, [fp, #-16]
     d60:	e3530a01 	cmp	r3, #4096	; 0x1000
     d64:	2a000001 	bcs	d70 <morecore+0x24>
     d68:	e3a03a01 	mov	r3, #4096	; 0x1000
     d6c:	e50b3010 	str	r3, [fp, #-16]
     d70:	e51b3010 	ldr	r3, [fp, #-16]
     d74:	e1a03183 	lsl	r3, r3, #3
     d78:	e1a00003 	mov	r0, r3
     d7c:	ebfffe85 	bl	798 <sbrk>
     d80:	e50b0008 	str	r0, [fp, #-8]
     d84:	e51b3008 	ldr	r3, [fp, #-8]
     d88:	e3730001 	cmn	r3, #1
     d8c:	1a000001 	bne	d98 <morecore+0x4c>
     d90:	e3a03000 	mov	r3, #0
     d94:	ea00000a 	b	dc4 <morecore+0x78>
     d98:	e51b3008 	ldr	r3, [fp, #-8]
     d9c:	e50b300c 	str	r3, [fp, #-12]
     da0:	e51b300c 	ldr	r3, [fp, #-12]
     da4:	e51b2010 	ldr	r2, [fp, #-16]
     da8:	e5832004 	str	r2, [r3, #4]
     dac:	e51b300c 	ldr	r3, [fp, #-12]
     db0:	e2833008 	add	r3, r3, #8
     db4:	e1a00003 	mov	r0, r3
     db8:	ebffff84 	bl	bd0 <free>
     dbc:	e59f300c 	ldr	r3, [pc, #12]	; dd0 <morecore+0x84>
     dc0:	e5933000 	ldr	r3, [r3]
     dc4:	e1a00003 	mov	r0, r3
     dc8:	e24bd004 	sub	sp, fp, #4
     dcc:	e8bd8800 	pop	{fp, pc}
     dd0:	0000108c 	.word	0x0000108c

00000dd4 <malloc>:
     dd4:	e92d4800 	push	{fp, lr}
     dd8:	e28db004 	add	fp, sp, #4
     ddc:	e24dd018 	sub	sp, sp, #24
     de0:	e50b0018 	str	r0, [fp, #-24]	; 0xffffffe8
     de4:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     de8:	e2833007 	add	r3, r3, #7
     dec:	e1a031a3 	lsr	r3, r3, #3
     df0:	e2833001 	add	r3, r3, #1
     df4:	e50b3010 	str	r3, [fp, #-16]
     df8:	e59f3134 	ldr	r3, [pc, #308]	; f34 <malloc+0x160>
     dfc:	e5933000 	ldr	r3, [r3]
     e00:	e50b300c 	str	r3, [fp, #-12]
     e04:	e51b300c 	ldr	r3, [fp, #-12]
     e08:	e3530000 	cmp	r3, #0
     e0c:	1a00000b 	bne	e40 <malloc+0x6c>
     e10:	e59f3120 	ldr	r3, [pc, #288]	; f38 <malloc+0x164>
     e14:	e50b300c 	str	r3, [fp, #-12]
     e18:	e59f2114 	ldr	r2, [pc, #276]	; f34 <malloc+0x160>
     e1c:	e51b300c 	ldr	r3, [fp, #-12]
     e20:	e5823000 	str	r3, [r2]
     e24:	e59f3108 	ldr	r3, [pc, #264]	; f34 <malloc+0x160>
     e28:	e5933000 	ldr	r3, [r3]
     e2c:	e59f2104 	ldr	r2, [pc, #260]	; f38 <malloc+0x164>
     e30:	e5823000 	str	r3, [r2]
     e34:	e59f30fc 	ldr	r3, [pc, #252]	; f38 <malloc+0x164>
     e38:	e3a02000 	mov	r2, #0
     e3c:	e5832004 	str	r2, [r3, #4]
     e40:	e51b300c 	ldr	r3, [fp, #-12]
     e44:	e5933000 	ldr	r3, [r3]
     e48:	e50b3008 	str	r3, [fp, #-8]
     e4c:	e51b3008 	ldr	r3, [fp, #-8]
     e50:	e5933004 	ldr	r3, [r3, #4]
     e54:	e51b2010 	ldr	r2, [fp, #-16]
     e58:	e1520003 	cmp	r2, r3
     e5c:	8a00001e 	bhi	edc <malloc+0x108>
     e60:	e51b3008 	ldr	r3, [fp, #-8]
     e64:	e5933004 	ldr	r3, [r3, #4]
     e68:	e51b2010 	ldr	r2, [fp, #-16]
     e6c:	e1520003 	cmp	r2, r3
     e70:	1a000004 	bne	e88 <malloc+0xb4>
     e74:	e51b3008 	ldr	r3, [fp, #-8]
     e78:	e5932000 	ldr	r2, [r3]
     e7c:	e51b300c 	ldr	r3, [fp, #-12]
     e80:	e5832000 	str	r2, [r3]
     e84:	ea00000e 	b	ec4 <malloc+0xf0>
     e88:	e51b3008 	ldr	r3, [fp, #-8]
     e8c:	e5932004 	ldr	r2, [r3, #4]
     e90:	e51b3010 	ldr	r3, [fp, #-16]
     e94:	e0422003 	sub	r2, r2, r3
     e98:	e51b3008 	ldr	r3, [fp, #-8]
     e9c:	e5832004 	str	r2, [r3, #4]
     ea0:	e51b3008 	ldr	r3, [fp, #-8]
     ea4:	e5933004 	ldr	r3, [r3, #4]
     ea8:	e1a03183 	lsl	r3, r3, #3
     eac:	e51b2008 	ldr	r2, [fp, #-8]
     eb0:	e0823003 	add	r3, r2, r3
     eb4:	e50b3008 	str	r3, [fp, #-8]
     eb8:	e51b3008 	ldr	r3, [fp, #-8]
     ebc:	e51b2010 	ldr	r2, [fp, #-16]
     ec0:	e5832004 	str	r2, [r3, #4]
     ec4:	e59f2068 	ldr	r2, [pc, #104]	; f34 <malloc+0x160>
     ec8:	e51b300c 	ldr	r3, [fp, #-12]
     ecc:	e5823000 	str	r3, [r2]
     ed0:	e51b3008 	ldr	r3, [fp, #-8]
     ed4:	e2833008 	add	r3, r3, #8
     ed8:	ea000012 	b	f28 <malloc+0x154>
     edc:	e59f3050 	ldr	r3, [pc, #80]	; f34 <malloc+0x160>
     ee0:	e5933000 	ldr	r3, [r3]
     ee4:	e51b2008 	ldr	r2, [fp, #-8]
     ee8:	e1520003 	cmp	r2, r3
     eec:	1a000007 	bne	f10 <malloc+0x13c>
     ef0:	e51b0010 	ldr	r0, [fp, #-16]
     ef4:	ebffff94 	bl	d4c <morecore>
     ef8:	e50b0008 	str	r0, [fp, #-8]
     efc:	e51b3008 	ldr	r3, [fp, #-8]
     f00:	e3530000 	cmp	r3, #0
     f04:	1a000001 	bne	f10 <malloc+0x13c>
     f08:	e3a03000 	mov	r3, #0
     f0c:	ea000005 	b	f28 <malloc+0x154>
     f10:	e51b3008 	ldr	r3, [fp, #-8]
     f14:	e50b300c 	str	r3, [fp, #-12]
     f18:	e51b3008 	ldr	r3, [fp, #-8]
     f1c:	e5933000 	ldr	r3, [r3]
     f20:	e50b3008 	str	r3, [fp, #-8]
     f24:	eaffffc8 	b	e4c <malloc+0x78>
     f28:	e1a00003 	mov	r0, r3
     f2c:	e24bd004 	sub	sp, fp, #4
     f30:	e8bd8800 	pop	{fp, pc}
     f34:	0000108c 	.word	0x0000108c
     f38:	00001084 	.word	0x00001084

00000f3c <__udivsi3>:
     f3c:	e2512001 	subs	r2, r1, #1
     f40:	012fff1e 	bxeq	lr
     f44:	3a000036 	bcc	1024 <__udivsi3+0xe8>
     f48:	e1500001 	cmp	r0, r1
     f4c:	9a000022 	bls	fdc <__udivsi3+0xa0>
     f50:	e1110002 	tst	r1, r2
     f54:	0a000023 	beq	fe8 <__udivsi3+0xac>
     f58:	e311020e 	tst	r1, #-536870912	; 0xe0000000
     f5c:	01a01181 	lsleq	r1, r1, #3
     f60:	03a03008 	moveq	r3, #8
     f64:	13a03001 	movne	r3, #1
     f68:	e3510201 	cmp	r1, #268435456	; 0x10000000
     f6c:	31510000 	cmpcc	r1, r0
     f70:	31a01201 	lslcc	r1, r1, #4
     f74:	31a03203 	lslcc	r3, r3, #4
     f78:	3afffffa 	bcc	f68 <__udivsi3+0x2c>
     f7c:	e3510102 	cmp	r1, #-2147483648	; 0x80000000
     f80:	31510000 	cmpcc	r1, r0
     f84:	31a01081 	lslcc	r1, r1, #1
     f88:	31a03083 	lslcc	r3, r3, #1
     f8c:	3afffffa 	bcc	f7c <__udivsi3+0x40>
     f90:	e3a02000 	mov	r2, #0
     f94:	e1500001 	cmp	r0, r1
     f98:	20400001 	subcs	r0, r0, r1
     f9c:	21822003 	orrcs	r2, r2, r3
     fa0:	e15000a1 	cmp	r0, r1, lsr #1
     fa4:	204000a1 	subcs	r0, r0, r1, lsr #1
     fa8:	218220a3 	orrcs	r2, r2, r3, lsr #1
     fac:	e1500121 	cmp	r0, r1, lsr #2
     fb0:	20400121 	subcs	r0, r0, r1, lsr #2
     fb4:	21822123 	orrcs	r2, r2, r3, lsr #2
     fb8:	e15001a1 	cmp	r0, r1, lsr #3
     fbc:	204001a1 	subcs	r0, r0, r1, lsr #3
     fc0:	218221a3 	orrcs	r2, r2, r3, lsr #3
     fc4:	e3500000 	cmp	r0, #0
     fc8:	11b03223 	lsrsne	r3, r3, #4
     fcc:	11a01221 	lsrne	r1, r1, #4
     fd0:	1affffef 	bne	f94 <__udivsi3+0x58>
     fd4:	e1a00002 	mov	r0, r2
     fd8:	e12fff1e 	bx	lr
     fdc:	03a00001 	moveq	r0, #1
     fe0:	13a00000 	movne	r0, #0
     fe4:	e12fff1e 	bx	lr
     fe8:	e3510801 	cmp	r1, #65536	; 0x10000
     fec:	21a01821 	lsrcs	r1, r1, #16
     ff0:	23a02010 	movcs	r2, #16
     ff4:	33a02000 	movcc	r2, #0
     ff8:	e3510c01 	cmp	r1, #256	; 0x100
     ffc:	21a01421 	lsrcs	r1, r1, #8
    1000:	22822008 	addcs	r2, r2, #8
    1004:	e3510010 	cmp	r1, #16
    1008:	21a01221 	lsrcs	r1, r1, #4
    100c:	22822004 	addcs	r2, r2, #4
    1010:	e3510004 	cmp	r1, #4
    1014:	82822003 	addhi	r2, r2, #3
    1018:	908220a1 	addls	r2, r2, r1, lsr #1
    101c:	e1a00230 	lsr	r0, r0, r2
    1020:	e12fff1e 	bx	lr
    1024:	e3500000 	cmp	r0, #0
    1028:	13e00000 	mvnne	r0, #0
    102c:	ea000007 	b	1050 <__aeabi_idiv0>

00001030 <__aeabi_uidivmod>:
    1030:	e3510000 	cmp	r1, #0
    1034:	0afffffa 	beq	1024 <__udivsi3+0xe8>
    1038:	e92d4003 	push	{r0, r1, lr}
    103c:	ebffffbe 	bl	f3c <__udivsi3>
    1040:	e8bd4006 	pop	{r1, r2, lr}
    1044:	e0030092 	mul	r3, r2, r0
    1048:	e0411003 	sub	r1, r1, r3
    104c:	e12fff1e 	bx	lr

00001050 <__aeabi_idiv0>:
    1050:	e12fff1e 	bx	lr
