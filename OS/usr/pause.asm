
_pause:     file format elf32-littlearm


Disassembly of section .text:

00000000 <main>:
       0:	e92d4800 	push	{fp, lr}
       4:	e28db004 	add	fp, sp, #4
       8:	e24dd010 	sub	sp, sp, #16
       c:	e50b0010 	str	r0, [fp, #-16]
      10:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
      14:	e51b3010 	ldr	r3, [fp, #-16]
      18:	e3530002 	cmp	r3, #2
      1c:	0a000003 	beq	30 <main+0x30>
      20:	e59f1098 	ldr	r1, [pc, #152]	; c0 <main+0xc0>
      24:	e3a00002 	mov	r0, #2
      28:	eb00027f 	bl	a2c <printf>
      2c:	eb000165 	bl	5c8 <exit>
      30:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
      34:	e2833004 	add	r3, r3, #4
      38:	e5933000 	ldr	r3, [r3]
      3c:	e5d33000 	ldrb	r3, [r3]
      40:	e353002d 	cmp	r3, #45	; 0x2d
      44:	1a000003 	bne	58 <main+0x58>
      48:	e59f1074 	ldr	r1, [pc, #116]	; c4 <main+0xc4>
      4c:	e3a00002 	mov	r0, #2
      50:	eb000275 	bl	a2c <printf>
      54:	eb00015b 	bl	5c8 <exit>
      58:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
      5c:	e2833004 	add	r3, r3, #4
      60:	e5933000 	ldr	r3, [r3]
      64:	e1a00003 	mov	r0, r3
      68:	eb00010f 	bl	4ac <atoi>
      6c:	e50b0008 	str	r0, [fp, #-8]
      70:	e51b2008 	ldr	r2, [fp, #-8]
      74:	e59f104c 	ldr	r1, [pc, #76]	; c8 <main+0xc8>
      78:	e3a00001 	mov	r0, #1
      7c:	eb00026a 	bl	a2c <printf>
      80:	e51b2008 	ldr	r2, [fp, #-8]
      84:	e1a03002 	mov	r3, r2
      88:	e1a03103 	lsl	r3, r3, #2
      8c:	e0833002 	add	r3, r3, r2
      90:	e1a03083 	lsl	r3, r3, #1
      94:	e1a00003 	mov	r0, r3
      98:	eb0001ec 	bl	850 <sleep>
      9c:	e50b000c 	str	r0, [fp, #-12]
      a0:	e51b300c 	ldr	r3, [fp, #-12]
      a4:	e3530000 	cmp	r3, #0
      a8:	aa000003 	bge	bc <main+0xbc>
      ac:	e59f1018 	ldr	r1, [pc, #24]	; cc <main+0xcc>
      b0:	e3a00002 	mov	r0, #2
      b4:	eb00025c 	bl	a2c <printf>
      b8:	eb000142 	bl	5c8 <exit>
      bc:	eb000141 	bl	5c8 <exit>
      c0:	000010e8 	.word	0x000010e8
      c4:	00001120 	.word	0x00001120
      c8:	0000113c 	.word	0x0000113c
      cc:	00001158 	.word	0x00001158

000000d0 <strcpy>:
      d0:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
      d4:	e28db000 	add	fp, sp, #0
      d8:	e24dd014 	sub	sp, sp, #20
      dc:	e50b0010 	str	r0, [fp, #-16]
      e0:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
      e4:	e51b3010 	ldr	r3, [fp, #-16]
      e8:	e50b3008 	str	r3, [fp, #-8]
      ec:	e1a00000 	nop			; (mov r0, r0)
      f0:	e51b2014 	ldr	r2, [fp, #-20]	; 0xffffffec
      f4:	e2823001 	add	r3, r2, #1
      f8:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
      fc:	e51b3010 	ldr	r3, [fp, #-16]
     100:	e2831001 	add	r1, r3, #1
     104:	e50b1010 	str	r1, [fp, #-16]
     108:	e5d22000 	ldrb	r2, [r2]
     10c:	e5c32000 	strb	r2, [r3]
     110:	e5d33000 	ldrb	r3, [r3]
     114:	e3530000 	cmp	r3, #0
     118:	1afffff4 	bne	f0 <strcpy+0x20>
     11c:	e51b3008 	ldr	r3, [fp, #-8]
     120:	e1a00003 	mov	r0, r3
     124:	e28bd000 	add	sp, fp, #0
     128:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     12c:	e12fff1e 	bx	lr

00000130 <strcmp>:
     130:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     134:	e28db000 	add	fp, sp, #0
     138:	e24dd00c 	sub	sp, sp, #12
     13c:	e50b0008 	str	r0, [fp, #-8]
     140:	e50b100c 	str	r1, [fp, #-12]
     144:	ea000005 	b	160 <strcmp+0x30>
     148:	e51b3008 	ldr	r3, [fp, #-8]
     14c:	e2833001 	add	r3, r3, #1
     150:	e50b3008 	str	r3, [fp, #-8]
     154:	e51b300c 	ldr	r3, [fp, #-12]
     158:	e2833001 	add	r3, r3, #1
     15c:	e50b300c 	str	r3, [fp, #-12]
     160:	e51b3008 	ldr	r3, [fp, #-8]
     164:	e5d33000 	ldrb	r3, [r3]
     168:	e3530000 	cmp	r3, #0
     16c:	0a000005 	beq	188 <strcmp+0x58>
     170:	e51b3008 	ldr	r3, [fp, #-8]
     174:	e5d32000 	ldrb	r2, [r3]
     178:	e51b300c 	ldr	r3, [fp, #-12]
     17c:	e5d33000 	ldrb	r3, [r3]
     180:	e1520003 	cmp	r2, r3
     184:	0affffef 	beq	148 <strcmp+0x18>
     188:	e51b3008 	ldr	r3, [fp, #-8]
     18c:	e5d33000 	ldrb	r3, [r3]
     190:	e1a02003 	mov	r2, r3
     194:	e51b300c 	ldr	r3, [fp, #-12]
     198:	e5d33000 	ldrb	r3, [r3]
     19c:	e0423003 	sub	r3, r2, r3
     1a0:	e1a00003 	mov	r0, r3
     1a4:	e28bd000 	add	sp, fp, #0
     1a8:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     1ac:	e12fff1e 	bx	lr

000001b0 <strlen>:
     1b0:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     1b4:	e28db000 	add	fp, sp, #0
     1b8:	e24dd014 	sub	sp, sp, #20
     1bc:	e50b0010 	str	r0, [fp, #-16]
     1c0:	e3a03000 	mov	r3, #0
     1c4:	e50b3008 	str	r3, [fp, #-8]
     1c8:	ea000002 	b	1d8 <strlen+0x28>
     1cc:	e51b3008 	ldr	r3, [fp, #-8]
     1d0:	e2833001 	add	r3, r3, #1
     1d4:	e50b3008 	str	r3, [fp, #-8]
     1d8:	e51b3008 	ldr	r3, [fp, #-8]
     1dc:	e51b2010 	ldr	r2, [fp, #-16]
     1e0:	e0823003 	add	r3, r2, r3
     1e4:	e5d33000 	ldrb	r3, [r3]
     1e8:	e3530000 	cmp	r3, #0
     1ec:	1afffff6 	bne	1cc <strlen+0x1c>
     1f0:	e51b3008 	ldr	r3, [fp, #-8]
     1f4:	e1a00003 	mov	r0, r3
     1f8:	e28bd000 	add	sp, fp, #0
     1fc:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     200:	e12fff1e 	bx	lr

00000204 <memset>:
     204:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     208:	e28db000 	add	fp, sp, #0
     20c:	e24dd024 	sub	sp, sp, #36	; 0x24
     210:	e50b0018 	str	r0, [fp, #-24]	; 0xffffffe8
     214:	e50b101c 	str	r1, [fp, #-28]	; 0xffffffe4
     218:	e50b2020 	str	r2, [fp, #-32]	; 0xffffffe0
     21c:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     220:	e50b3008 	str	r3, [fp, #-8]
     224:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     228:	e54b300d 	strb	r3, [fp, #-13]
     22c:	e55b300d 	ldrb	r3, [fp, #-13]
     230:	e1a02c03 	lsl	r2, r3, #24
     234:	e55b300d 	ldrb	r3, [fp, #-13]
     238:	e1a03803 	lsl	r3, r3, #16
     23c:	e1822003 	orr	r2, r2, r3
     240:	e55b300d 	ldrb	r3, [fp, #-13]
     244:	e1a03403 	lsl	r3, r3, #8
     248:	e1822003 	orr	r2, r2, r3
     24c:	e55b300d 	ldrb	r3, [fp, #-13]
     250:	e1823003 	orr	r3, r2, r3
     254:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
     258:	ea000008 	b	280 <memset+0x7c>
     25c:	e51b3008 	ldr	r3, [fp, #-8]
     260:	e55b200d 	ldrb	r2, [fp, #-13]
     264:	e5c32000 	strb	r2, [r3]
     268:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
     26c:	e2433001 	sub	r3, r3, #1
     270:	e50b3020 	str	r3, [fp, #-32]	; 0xffffffe0
     274:	e51b3008 	ldr	r3, [fp, #-8]
     278:	e2833001 	add	r3, r3, #1
     27c:	e50b3008 	str	r3, [fp, #-8]
     280:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
     284:	e3530000 	cmp	r3, #0
     288:	0a000003 	beq	29c <memset+0x98>
     28c:	e51b3008 	ldr	r3, [fp, #-8]
     290:	e2033003 	and	r3, r3, #3
     294:	e3530000 	cmp	r3, #0
     298:	1affffef 	bne	25c <memset+0x58>
     29c:	e51b3008 	ldr	r3, [fp, #-8]
     2a0:	e50b300c 	str	r3, [fp, #-12]
     2a4:	ea000008 	b	2cc <memset+0xc8>
     2a8:	e51b300c 	ldr	r3, [fp, #-12]
     2ac:	e51b2014 	ldr	r2, [fp, #-20]	; 0xffffffec
     2b0:	e5832000 	str	r2, [r3]
     2b4:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
     2b8:	e2433004 	sub	r3, r3, #4
     2bc:	e50b3020 	str	r3, [fp, #-32]	; 0xffffffe0
     2c0:	e51b300c 	ldr	r3, [fp, #-12]
     2c4:	e2833004 	add	r3, r3, #4
     2c8:	e50b300c 	str	r3, [fp, #-12]
     2cc:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
     2d0:	e3530003 	cmp	r3, #3
     2d4:	8afffff3 	bhi	2a8 <memset+0xa4>
     2d8:	e51b300c 	ldr	r3, [fp, #-12]
     2dc:	e50b3008 	str	r3, [fp, #-8]
     2e0:	ea000008 	b	308 <memset+0x104>
     2e4:	e51b3008 	ldr	r3, [fp, #-8]
     2e8:	e55b200d 	ldrb	r2, [fp, #-13]
     2ec:	e5c32000 	strb	r2, [r3]
     2f0:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
     2f4:	e2433001 	sub	r3, r3, #1
     2f8:	e50b3020 	str	r3, [fp, #-32]	; 0xffffffe0
     2fc:	e51b3008 	ldr	r3, [fp, #-8]
     300:	e2833001 	add	r3, r3, #1
     304:	e50b3008 	str	r3, [fp, #-8]
     308:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
     30c:	e3530000 	cmp	r3, #0
     310:	1afffff3 	bne	2e4 <memset+0xe0>
     314:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     318:	e1a00003 	mov	r0, r3
     31c:	e28bd000 	add	sp, fp, #0
     320:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     324:	e12fff1e 	bx	lr

00000328 <strchr>:
     328:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     32c:	e28db000 	add	fp, sp, #0
     330:	e24dd00c 	sub	sp, sp, #12
     334:	e50b0008 	str	r0, [fp, #-8]
     338:	e1a03001 	mov	r3, r1
     33c:	e54b3009 	strb	r3, [fp, #-9]
     340:	ea000009 	b	36c <strchr+0x44>
     344:	e51b3008 	ldr	r3, [fp, #-8]
     348:	e5d33000 	ldrb	r3, [r3]
     34c:	e55b2009 	ldrb	r2, [fp, #-9]
     350:	e1520003 	cmp	r2, r3
     354:	1a000001 	bne	360 <strchr+0x38>
     358:	e51b3008 	ldr	r3, [fp, #-8]
     35c:	ea000007 	b	380 <strchr+0x58>
     360:	e51b3008 	ldr	r3, [fp, #-8]
     364:	e2833001 	add	r3, r3, #1
     368:	e50b3008 	str	r3, [fp, #-8]
     36c:	e51b3008 	ldr	r3, [fp, #-8]
     370:	e5d33000 	ldrb	r3, [r3]
     374:	e3530000 	cmp	r3, #0
     378:	1afffff1 	bne	344 <strchr+0x1c>
     37c:	e3a03000 	mov	r3, #0
     380:	e1a00003 	mov	r0, r3
     384:	e28bd000 	add	sp, fp, #0
     388:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     38c:	e12fff1e 	bx	lr

00000390 <gets>:
     390:	e92d4800 	push	{fp, lr}
     394:	e28db004 	add	fp, sp, #4
     398:	e24dd018 	sub	sp, sp, #24
     39c:	e50b0018 	str	r0, [fp, #-24]	; 0xffffffe8
     3a0:	e50b101c 	str	r1, [fp, #-28]	; 0xffffffe4
     3a4:	e3a03000 	mov	r3, #0
     3a8:	e50b3008 	str	r3, [fp, #-8]
     3ac:	ea000016 	b	40c <gets+0x7c>
     3b0:	e24b300d 	sub	r3, fp, #13
     3b4:	e3a02001 	mov	r2, #1
     3b8:	e1a01003 	mov	r1, r3
     3bc:	e3a00000 	mov	r0, #0
     3c0:	eb00009b 	bl	634 <read>
     3c4:	e50b000c 	str	r0, [fp, #-12]
     3c8:	e51b300c 	ldr	r3, [fp, #-12]
     3cc:	e3530000 	cmp	r3, #0
     3d0:	da000013 	ble	424 <gets+0x94>
     3d4:	e51b3008 	ldr	r3, [fp, #-8]
     3d8:	e2832001 	add	r2, r3, #1
     3dc:	e50b2008 	str	r2, [fp, #-8]
     3e0:	e1a02003 	mov	r2, r3
     3e4:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     3e8:	e0833002 	add	r3, r3, r2
     3ec:	e55b200d 	ldrb	r2, [fp, #-13]
     3f0:	e5c32000 	strb	r2, [r3]
     3f4:	e55b300d 	ldrb	r3, [fp, #-13]
     3f8:	e353000a 	cmp	r3, #10
     3fc:	0a000009 	beq	428 <gets+0x98>
     400:	e55b300d 	ldrb	r3, [fp, #-13]
     404:	e353000d 	cmp	r3, #13
     408:	0a000006 	beq	428 <gets+0x98>
     40c:	e51b3008 	ldr	r3, [fp, #-8]
     410:	e2833001 	add	r3, r3, #1
     414:	e51b201c 	ldr	r2, [fp, #-28]	; 0xffffffe4
     418:	e1520003 	cmp	r2, r3
     41c:	caffffe3 	bgt	3b0 <gets+0x20>
     420:	ea000000 	b	428 <gets+0x98>
     424:	e1a00000 	nop			; (mov r0, r0)
     428:	e51b3008 	ldr	r3, [fp, #-8]
     42c:	e51b2018 	ldr	r2, [fp, #-24]	; 0xffffffe8
     430:	e0823003 	add	r3, r2, r3
     434:	e3a02000 	mov	r2, #0
     438:	e5c32000 	strb	r2, [r3]
     43c:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     440:	e1a00003 	mov	r0, r3
     444:	e24bd004 	sub	sp, fp, #4
     448:	e8bd8800 	pop	{fp, pc}

0000044c <stat>:
     44c:	e92d4800 	push	{fp, lr}
     450:	e28db004 	add	fp, sp, #4
     454:	e24dd010 	sub	sp, sp, #16
     458:	e50b0010 	str	r0, [fp, #-16]
     45c:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
     460:	e3a01000 	mov	r1, #0
     464:	e51b0010 	ldr	r0, [fp, #-16]
     468:	eb00009e 	bl	6e8 <open>
     46c:	e50b0008 	str	r0, [fp, #-8]
     470:	e51b3008 	ldr	r3, [fp, #-8]
     474:	e3530000 	cmp	r3, #0
     478:	aa000001 	bge	484 <stat+0x38>
     47c:	e3e03000 	mvn	r3, #0
     480:	ea000006 	b	4a0 <stat+0x54>
     484:	e51b1014 	ldr	r1, [fp, #-20]	; 0xffffffec
     488:	e51b0008 	ldr	r0, [fp, #-8]
     48c:	eb0000b0 	bl	754 <fstat>
     490:	e50b000c 	str	r0, [fp, #-12]
     494:	e51b0008 	ldr	r0, [fp, #-8]
     498:	eb000077 	bl	67c <close>
     49c:	e51b300c 	ldr	r3, [fp, #-12]
     4a0:	e1a00003 	mov	r0, r3
     4a4:	e24bd004 	sub	sp, fp, #4
     4a8:	e8bd8800 	pop	{fp, pc}

000004ac <atoi>:
     4ac:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     4b0:	e28db000 	add	fp, sp, #0
     4b4:	e24dd014 	sub	sp, sp, #20
     4b8:	e50b0010 	str	r0, [fp, #-16]
     4bc:	e3a03000 	mov	r3, #0
     4c0:	e50b3008 	str	r3, [fp, #-8]
     4c4:	ea00000c 	b	4fc <atoi+0x50>
     4c8:	e51b2008 	ldr	r2, [fp, #-8]
     4cc:	e1a03002 	mov	r3, r2
     4d0:	e1a03103 	lsl	r3, r3, #2
     4d4:	e0833002 	add	r3, r3, r2
     4d8:	e1a03083 	lsl	r3, r3, #1
     4dc:	e1a01003 	mov	r1, r3
     4e0:	e51b3010 	ldr	r3, [fp, #-16]
     4e4:	e2832001 	add	r2, r3, #1
     4e8:	e50b2010 	str	r2, [fp, #-16]
     4ec:	e5d33000 	ldrb	r3, [r3]
     4f0:	e0813003 	add	r3, r1, r3
     4f4:	e2433030 	sub	r3, r3, #48	; 0x30
     4f8:	e50b3008 	str	r3, [fp, #-8]
     4fc:	e51b3010 	ldr	r3, [fp, #-16]
     500:	e5d33000 	ldrb	r3, [r3]
     504:	e353002f 	cmp	r3, #47	; 0x2f
     508:	9a000003 	bls	51c <atoi+0x70>
     50c:	e51b3010 	ldr	r3, [fp, #-16]
     510:	e5d33000 	ldrb	r3, [r3]
     514:	e3530039 	cmp	r3, #57	; 0x39
     518:	9affffea 	bls	4c8 <atoi+0x1c>
     51c:	e51b3008 	ldr	r3, [fp, #-8]
     520:	e1a00003 	mov	r0, r3
     524:	e28bd000 	add	sp, fp, #0
     528:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     52c:	e12fff1e 	bx	lr

00000530 <memmove>:
     530:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     534:	e28db000 	add	fp, sp, #0
     538:	e24dd01c 	sub	sp, sp, #28
     53c:	e50b0010 	str	r0, [fp, #-16]
     540:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
     544:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
     548:	e51b3010 	ldr	r3, [fp, #-16]
     54c:	e50b3008 	str	r3, [fp, #-8]
     550:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
     554:	e50b300c 	str	r3, [fp, #-12]
     558:	ea000007 	b	57c <memmove+0x4c>
     55c:	e51b200c 	ldr	r2, [fp, #-12]
     560:	e2823001 	add	r3, r2, #1
     564:	e50b300c 	str	r3, [fp, #-12]
     568:	e51b3008 	ldr	r3, [fp, #-8]
     56c:	e2831001 	add	r1, r3, #1
     570:	e50b1008 	str	r1, [fp, #-8]
     574:	e5d22000 	ldrb	r2, [r2]
     578:	e5c32000 	strb	r2, [r3]
     57c:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     580:	e2432001 	sub	r2, r3, #1
     584:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
     588:	e3530000 	cmp	r3, #0
     58c:	cafffff2 	bgt	55c <memmove+0x2c>
     590:	e51b3010 	ldr	r3, [fp, #-16]
     594:	e1a00003 	mov	r0, r3
     598:	e28bd000 	add	sp, fp, #0
     59c:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     5a0:	e12fff1e 	bx	lr

000005a4 <fork>:
     5a4:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     5a8:	e1a04003 	mov	r4, r3
     5ac:	e1a03002 	mov	r3, r2
     5b0:	e1a02001 	mov	r2, r1
     5b4:	e1a01000 	mov	r1, r0
     5b8:	e3a00001 	mov	r0, #1
     5bc:	ef000000 	svc	0x00000000
     5c0:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     5c4:	e12fff1e 	bx	lr

000005c8 <exit>:
     5c8:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     5cc:	e1a04003 	mov	r4, r3
     5d0:	e1a03002 	mov	r3, r2
     5d4:	e1a02001 	mov	r2, r1
     5d8:	e1a01000 	mov	r1, r0
     5dc:	e3a00002 	mov	r0, #2
     5e0:	ef000000 	svc	0x00000000
     5e4:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     5e8:	e12fff1e 	bx	lr

000005ec <wait>:
     5ec:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     5f0:	e1a04003 	mov	r4, r3
     5f4:	e1a03002 	mov	r3, r2
     5f8:	e1a02001 	mov	r2, r1
     5fc:	e1a01000 	mov	r1, r0
     600:	e3a00003 	mov	r0, #3
     604:	ef000000 	svc	0x00000000
     608:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     60c:	e12fff1e 	bx	lr

00000610 <pipe>:
     610:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     614:	e1a04003 	mov	r4, r3
     618:	e1a03002 	mov	r3, r2
     61c:	e1a02001 	mov	r2, r1
     620:	e1a01000 	mov	r1, r0
     624:	e3a00004 	mov	r0, #4
     628:	ef000000 	svc	0x00000000
     62c:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     630:	e12fff1e 	bx	lr

00000634 <read>:
     634:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     638:	e1a04003 	mov	r4, r3
     63c:	e1a03002 	mov	r3, r2
     640:	e1a02001 	mov	r2, r1
     644:	e1a01000 	mov	r1, r0
     648:	e3a00005 	mov	r0, #5
     64c:	ef000000 	svc	0x00000000
     650:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     654:	e12fff1e 	bx	lr

00000658 <write>:
     658:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     65c:	e1a04003 	mov	r4, r3
     660:	e1a03002 	mov	r3, r2
     664:	e1a02001 	mov	r2, r1
     668:	e1a01000 	mov	r1, r0
     66c:	e3a00010 	mov	r0, #16
     670:	ef000000 	svc	0x00000000
     674:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     678:	e12fff1e 	bx	lr

0000067c <close>:
     67c:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     680:	e1a04003 	mov	r4, r3
     684:	e1a03002 	mov	r3, r2
     688:	e1a02001 	mov	r2, r1
     68c:	e1a01000 	mov	r1, r0
     690:	e3a00015 	mov	r0, #21
     694:	ef000000 	svc	0x00000000
     698:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     69c:	e12fff1e 	bx	lr

000006a0 <kill>:
     6a0:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     6a4:	e1a04003 	mov	r4, r3
     6a8:	e1a03002 	mov	r3, r2
     6ac:	e1a02001 	mov	r2, r1
     6b0:	e1a01000 	mov	r1, r0
     6b4:	e3a00006 	mov	r0, #6
     6b8:	ef000000 	svc	0x00000000
     6bc:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     6c0:	e12fff1e 	bx	lr

000006c4 <exec>:
     6c4:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     6c8:	e1a04003 	mov	r4, r3
     6cc:	e1a03002 	mov	r3, r2
     6d0:	e1a02001 	mov	r2, r1
     6d4:	e1a01000 	mov	r1, r0
     6d8:	e3a00007 	mov	r0, #7
     6dc:	ef000000 	svc	0x00000000
     6e0:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     6e4:	e12fff1e 	bx	lr

000006e8 <open>:
     6e8:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     6ec:	e1a04003 	mov	r4, r3
     6f0:	e1a03002 	mov	r3, r2
     6f4:	e1a02001 	mov	r2, r1
     6f8:	e1a01000 	mov	r1, r0
     6fc:	e3a0000f 	mov	r0, #15
     700:	ef000000 	svc	0x00000000
     704:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     708:	e12fff1e 	bx	lr

0000070c <mknod>:
     70c:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     710:	e1a04003 	mov	r4, r3
     714:	e1a03002 	mov	r3, r2
     718:	e1a02001 	mov	r2, r1
     71c:	e1a01000 	mov	r1, r0
     720:	e3a00011 	mov	r0, #17
     724:	ef000000 	svc	0x00000000
     728:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     72c:	e12fff1e 	bx	lr

00000730 <unlink>:
     730:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     734:	e1a04003 	mov	r4, r3
     738:	e1a03002 	mov	r3, r2
     73c:	e1a02001 	mov	r2, r1
     740:	e1a01000 	mov	r1, r0
     744:	e3a00012 	mov	r0, #18
     748:	ef000000 	svc	0x00000000
     74c:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     750:	e12fff1e 	bx	lr

00000754 <fstat>:
     754:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     758:	e1a04003 	mov	r4, r3
     75c:	e1a03002 	mov	r3, r2
     760:	e1a02001 	mov	r2, r1
     764:	e1a01000 	mov	r1, r0
     768:	e3a00008 	mov	r0, #8
     76c:	ef000000 	svc	0x00000000
     770:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     774:	e12fff1e 	bx	lr

00000778 <link>:
     778:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     77c:	e1a04003 	mov	r4, r3
     780:	e1a03002 	mov	r3, r2
     784:	e1a02001 	mov	r2, r1
     788:	e1a01000 	mov	r1, r0
     78c:	e3a00013 	mov	r0, #19
     790:	ef000000 	svc	0x00000000
     794:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     798:	e12fff1e 	bx	lr

0000079c <mkdir>:
     79c:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     7a0:	e1a04003 	mov	r4, r3
     7a4:	e1a03002 	mov	r3, r2
     7a8:	e1a02001 	mov	r2, r1
     7ac:	e1a01000 	mov	r1, r0
     7b0:	e3a00014 	mov	r0, #20
     7b4:	ef000000 	svc	0x00000000
     7b8:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     7bc:	e12fff1e 	bx	lr

000007c0 <chdir>:
     7c0:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     7c4:	e1a04003 	mov	r4, r3
     7c8:	e1a03002 	mov	r3, r2
     7cc:	e1a02001 	mov	r2, r1
     7d0:	e1a01000 	mov	r1, r0
     7d4:	e3a00009 	mov	r0, #9
     7d8:	ef000000 	svc	0x00000000
     7dc:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     7e0:	e12fff1e 	bx	lr

000007e4 <dup>:
     7e4:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     7e8:	e1a04003 	mov	r4, r3
     7ec:	e1a03002 	mov	r3, r2
     7f0:	e1a02001 	mov	r2, r1
     7f4:	e1a01000 	mov	r1, r0
     7f8:	e3a0000a 	mov	r0, #10
     7fc:	ef000000 	svc	0x00000000
     800:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     804:	e12fff1e 	bx	lr

00000808 <getpid>:
     808:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     80c:	e1a04003 	mov	r4, r3
     810:	e1a03002 	mov	r3, r2
     814:	e1a02001 	mov	r2, r1
     818:	e1a01000 	mov	r1, r0
     81c:	e3a0000b 	mov	r0, #11
     820:	ef000000 	svc	0x00000000
     824:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     828:	e12fff1e 	bx	lr

0000082c <sbrk>:
     82c:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     830:	e1a04003 	mov	r4, r3
     834:	e1a03002 	mov	r3, r2
     838:	e1a02001 	mov	r2, r1
     83c:	e1a01000 	mov	r1, r0
     840:	e3a0000c 	mov	r0, #12
     844:	ef000000 	svc	0x00000000
     848:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     84c:	e12fff1e 	bx	lr

00000850 <sleep>:
     850:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     854:	e1a04003 	mov	r4, r3
     858:	e1a03002 	mov	r3, r2
     85c:	e1a02001 	mov	r2, r1
     860:	e1a01000 	mov	r1, r0
     864:	e3a0000d 	mov	r0, #13
     868:	ef000000 	svc	0x00000000
     86c:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     870:	e12fff1e 	bx	lr

00000874 <uptime>:
     874:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     878:	e1a04003 	mov	r4, r3
     87c:	e1a03002 	mov	r3, r2
     880:	e1a02001 	mov	r2, r1
     884:	e1a01000 	mov	r1, r0
     888:	e3a0000e 	mov	r0, #14
     88c:	ef000000 	svc	0x00000000
     890:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     894:	e12fff1e 	bx	lr

00000898 <disproc>:
     898:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     89c:	e1a04003 	mov	r4, r3
     8a0:	e1a03002 	mov	r3, r2
     8a4:	e1a02001 	mov	r2, r1
     8a8:	e1a01000 	mov	r1, r0
     8ac:	e3a00016 	mov	r0, #22
     8b0:	ef000000 	svc	0x00000000
     8b4:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     8b8:	e12fff1e 	bx	lr

000008bc <putc>:
     8bc:	e92d4800 	push	{fp, lr}
     8c0:	e28db004 	add	fp, sp, #4
     8c4:	e24dd008 	sub	sp, sp, #8
     8c8:	e50b0008 	str	r0, [fp, #-8]
     8cc:	e1a03001 	mov	r3, r1
     8d0:	e54b3009 	strb	r3, [fp, #-9]
     8d4:	e24b3009 	sub	r3, fp, #9
     8d8:	e3a02001 	mov	r2, #1
     8dc:	e1a01003 	mov	r1, r3
     8e0:	e51b0008 	ldr	r0, [fp, #-8]
     8e4:	ebffff5b 	bl	658 <write>
     8e8:	e1a00000 	nop			; (mov r0, r0)
     8ec:	e24bd004 	sub	sp, fp, #4
     8f0:	e8bd8800 	pop	{fp, pc}

000008f4 <printint>:
     8f4:	e92d4800 	push	{fp, lr}
     8f8:	e28db004 	add	fp, sp, #4
     8fc:	e24dd030 	sub	sp, sp, #48	; 0x30
     900:	e50b0028 	str	r0, [fp, #-40]	; 0xffffffd8
     904:	e50b102c 	str	r1, [fp, #-44]	; 0xffffffd4
     908:	e50b2030 	str	r2, [fp, #-48]	; 0xffffffd0
     90c:	e50b3034 	str	r3, [fp, #-52]	; 0xffffffcc
     910:	e3a03000 	mov	r3, #0
     914:	e50b300c 	str	r3, [fp, #-12]
     918:	e51b3034 	ldr	r3, [fp, #-52]	; 0xffffffcc
     91c:	e3530000 	cmp	r3, #0
     920:	0a000008 	beq	948 <printint+0x54>
     924:	e51b302c 	ldr	r3, [fp, #-44]	; 0xffffffd4
     928:	e3530000 	cmp	r3, #0
     92c:	aa000005 	bge	948 <printint+0x54>
     930:	e3a03001 	mov	r3, #1
     934:	e50b300c 	str	r3, [fp, #-12]
     938:	e51b302c 	ldr	r3, [fp, #-44]	; 0xffffffd4
     93c:	e2633000 	rsb	r3, r3, #0
     940:	e50b3010 	str	r3, [fp, #-16]
     944:	ea000001 	b	950 <printint+0x5c>
     948:	e51b302c 	ldr	r3, [fp, #-44]	; 0xffffffd4
     94c:	e50b3010 	str	r3, [fp, #-16]
     950:	e3a03000 	mov	r3, #0
     954:	e50b3008 	str	r3, [fp, #-8]
     958:	e51b2030 	ldr	r2, [fp, #-48]	; 0xffffffd0
     95c:	e51b3010 	ldr	r3, [fp, #-16]
     960:	e1a01002 	mov	r1, r2
     964:	e1a00003 	mov	r0, r3
     968:	eb0001d5 	bl	10c4 <__aeabi_uidivmod>
     96c:	e1a03001 	mov	r3, r1
     970:	e1a01003 	mov	r1, r3
     974:	e51b3008 	ldr	r3, [fp, #-8]
     978:	e2832001 	add	r2, r3, #1
     97c:	e50b2008 	str	r2, [fp, #-8]
     980:	e59f20a0 	ldr	r2, [pc, #160]	; a28 <printint+0x134>
     984:	e7d22001 	ldrb	r2, [r2, r1]
     988:	e2433004 	sub	r3, r3, #4
     98c:	e083300b 	add	r3, r3, fp
     990:	e543201c 	strb	r2, [r3, #-28]	; 0xffffffe4
     994:	e51b3030 	ldr	r3, [fp, #-48]	; 0xffffffd0
     998:	e1a01003 	mov	r1, r3
     99c:	e51b0010 	ldr	r0, [fp, #-16]
     9a0:	eb00018a 	bl	fd0 <__udivsi3>
     9a4:	e1a03000 	mov	r3, r0
     9a8:	e50b3010 	str	r3, [fp, #-16]
     9ac:	e51b3010 	ldr	r3, [fp, #-16]
     9b0:	e3530000 	cmp	r3, #0
     9b4:	1affffe7 	bne	958 <printint+0x64>
     9b8:	e51b300c 	ldr	r3, [fp, #-12]
     9bc:	e3530000 	cmp	r3, #0
     9c0:	0a00000e 	beq	a00 <printint+0x10c>
     9c4:	e51b3008 	ldr	r3, [fp, #-8]
     9c8:	e2832001 	add	r2, r3, #1
     9cc:	e50b2008 	str	r2, [fp, #-8]
     9d0:	e2433004 	sub	r3, r3, #4
     9d4:	e083300b 	add	r3, r3, fp
     9d8:	e3a0202d 	mov	r2, #45	; 0x2d
     9dc:	e543201c 	strb	r2, [r3, #-28]	; 0xffffffe4
     9e0:	ea000006 	b	a00 <printint+0x10c>
     9e4:	e24b2020 	sub	r2, fp, #32
     9e8:	e51b3008 	ldr	r3, [fp, #-8]
     9ec:	e0823003 	add	r3, r2, r3
     9f0:	e5d33000 	ldrb	r3, [r3]
     9f4:	e1a01003 	mov	r1, r3
     9f8:	e51b0028 	ldr	r0, [fp, #-40]	; 0xffffffd8
     9fc:	ebffffae 	bl	8bc <putc>
     a00:	e51b3008 	ldr	r3, [fp, #-8]
     a04:	e2433001 	sub	r3, r3, #1
     a08:	e50b3008 	str	r3, [fp, #-8]
     a0c:	e51b3008 	ldr	r3, [fp, #-8]
     a10:	e3530000 	cmp	r3, #0
     a14:	aafffff2 	bge	9e4 <printint+0xf0>
     a18:	e1a00000 	nop			; (mov r0, r0)
     a1c:	e1a00000 	nop			; (mov r0, r0)
     a20:	e24bd004 	sub	sp, fp, #4
     a24:	e8bd8800 	pop	{fp, pc}
     a28:	00001178 	.word	0x00001178

00000a2c <printf>:
     a2c:	e92d000e 	push	{r1, r2, r3}
     a30:	e92d4800 	push	{fp, lr}
     a34:	e28db004 	add	fp, sp, #4
     a38:	e24dd024 	sub	sp, sp, #36	; 0x24
     a3c:	e50b0024 	str	r0, [fp, #-36]	; 0xffffffdc
     a40:	e3a03000 	mov	r3, #0
     a44:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
     a48:	e28b3008 	add	r3, fp, #8
     a4c:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
     a50:	e3a03000 	mov	r3, #0
     a54:	e50b3010 	str	r3, [fp, #-16]
     a58:	ea000074 	b	c30 <printf+0x204>
     a5c:	e59b2004 	ldr	r2, [fp, #4]
     a60:	e51b3010 	ldr	r3, [fp, #-16]
     a64:	e0823003 	add	r3, r2, r3
     a68:	e5d33000 	ldrb	r3, [r3]
     a6c:	e50b301c 	str	r3, [fp, #-28]	; 0xffffffe4
     a70:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
     a74:	e3530000 	cmp	r3, #0
     a78:	1a00000b 	bne	aac <printf+0x80>
     a7c:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     a80:	e3530025 	cmp	r3, #37	; 0x25
     a84:	1a000002 	bne	a94 <printf+0x68>
     a88:	e3a03025 	mov	r3, #37	; 0x25
     a8c:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
     a90:	ea000063 	b	c24 <printf+0x1f8>
     a94:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     a98:	e6ef3073 	uxtb	r3, r3
     a9c:	e1a01003 	mov	r1, r3
     aa0:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     aa4:	ebffff84 	bl	8bc <putc>
     aa8:	ea00005d 	b	c24 <printf+0x1f8>
     aac:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
     ab0:	e3530025 	cmp	r3, #37	; 0x25
     ab4:	1a00005a 	bne	c24 <printf+0x1f8>
     ab8:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     abc:	e3530064 	cmp	r3, #100	; 0x64
     ac0:	1a00000a 	bne	af0 <printf+0xc4>
     ac4:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     ac8:	e5933000 	ldr	r3, [r3]
     acc:	e1a01003 	mov	r1, r3
     ad0:	e3a03001 	mov	r3, #1
     ad4:	e3a0200a 	mov	r2, #10
     ad8:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     adc:	ebffff84 	bl	8f4 <printint>
     ae0:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     ae4:	e2833004 	add	r3, r3, #4
     ae8:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
     aec:	ea00004a 	b	c1c <printf+0x1f0>
     af0:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     af4:	e3530078 	cmp	r3, #120	; 0x78
     af8:	0a000002 	beq	b08 <printf+0xdc>
     afc:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     b00:	e3530070 	cmp	r3, #112	; 0x70
     b04:	1a00000a 	bne	b34 <printf+0x108>
     b08:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     b0c:	e5933000 	ldr	r3, [r3]
     b10:	e1a01003 	mov	r1, r3
     b14:	e3a03000 	mov	r3, #0
     b18:	e3a02010 	mov	r2, #16
     b1c:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     b20:	ebffff73 	bl	8f4 <printint>
     b24:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     b28:	e2833004 	add	r3, r3, #4
     b2c:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
     b30:	ea000039 	b	c1c <printf+0x1f0>
     b34:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     b38:	e3530073 	cmp	r3, #115	; 0x73
     b3c:	1a000018 	bne	ba4 <printf+0x178>
     b40:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     b44:	e5933000 	ldr	r3, [r3]
     b48:	e50b300c 	str	r3, [fp, #-12]
     b4c:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     b50:	e2833004 	add	r3, r3, #4
     b54:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
     b58:	e51b300c 	ldr	r3, [fp, #-12]
     b5c:	e3530000 	cmp	r3, #0
     b60:	1a00000a 	bne	b90 <printf+0x164>
     b64:	e59f30f4 	ldr	r3, [pc, #244]	; c60 <printf+0x234>
     b68:	e50b300c 	str	r3, [fp, #-12]
     b6c:	ea000007 	b	b90 <printf+0x164>
     b70:	e51b300c 	ldr	r3, [fp, #-12]
     b74:	e5d33000 	ldrb	r3, [r3]
     b78:	e1a01003 	mov	r1, r3
     b7c:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     b80:	ebffff4d 	bl	8bc <putc>
     b84:	e51b300c 	ldr	r3, [fp, #-12]
     b88:	e2833001 	add	r3, r3, #1
     b8c:	e50b300c 	str	r3, [fp, #-12]
     b90:	e51b300c 	ldr	r3, [fp, #-12]
     b94:	e5d33000 	ldrb	r3, [r3]
     b98:	e3530000 	cmp	r3, #0
     b9c:	1afffff3 	bne	b70 <printf+0x144>
     ba0:	ea00001d 	b	c1c <printf+0x1f0>
     ba4:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     ba8:	e3530063 	cmp	r3, #99	; 0x63
     bac:	1a000009 	bne	bd8 <printf+0x1ac>
     bb0:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     bb4:	e5933000 	ldr	r3, [r3]
     bb8:	e6ef3073 	uxtb	r3, r3
     bbc:	e1a01003 	mov	r1, r3
     bc0:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     bc4:	ebffff3c 	bl	8bc <putc>
     bc8:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     bcc:	e2833004 	add	r3, r3, #4
     bd0:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
     bd4:	ea000010 	b	c1c <printf+0x1f0>
     bd8:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     bdc:	e3530025 	cmp	r3, #37	; 0x25
     be0:	1a000005 	bne	bfc <printf+0x1d0>
     be4:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     be8:	e6ef3073 	uxtb	r3, r3
     bec:	e1a01003 	mov	r1, r3
     bf0:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     bf4:	ebffff30 	bl	8bc <putc>
     bf8:	ea000007 	b	c1c <printf+0x1f0>
     bfc:	e3a01025 	mov	r1, #37	; 0x25
     c00:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     c04:	ebffff2c 	bl	8bc <putc>
     c08:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     c0c:	e6ef3073 	uxtb	r3, r3
     c10:	e1a01003 	mov	r1, r3
     c14:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     c18:	ebffff27 	bl	8bc <putc>
     c1c:	e3a03000 	mov	r3, #0
     c20:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
     c24:	e51b3010 	ldr	r3, [fp, #-16]
     c28:	e2833001 	add	r3, r3, #1
     c2c:	e50b3010 	str	r3, [fp, #-16]
     c30:	e59b2004 	ldr	r2, [fp, #4]
     c34:	e51b3010 	ldr	r3, [fp, #-16]
     c38:	e0823003 	add	r3, r2, r3
     c3c:	e5d33000 	ldrb	r3, [r3]
     c40:	e3530000 	cmp	r3, #0
     c44:	1affff84 	bne	a5c <printf+0x30>
     c48:	e1a00000 	nop			; (mov r0, r0)
     c4c:	e1a00000 	nop			; (mov r0, r0)
     c50:	e24bd004 	sub	sp, fp, #4
     c54:	e8bd4800 	pop	{fp, lr}
     c58:	e28dd00c 	add	sp, sp, #12
     c5c:	e12fff1e 	bx	lr
     c60:	00001170 	.word	0x00001170

00000c64 <free>:
     c64:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     c68:	e28db000 	add	fp, sp, #0
     c6c:	e24dd014 	sub	sp, sp, #20
     c70:	e50b0010 	str	r0, [fp, #-16]
     c74:	e51b3010 	ldr	r3, [fp, #-16]
     c78:	e2433008 	sub	r3, r3, #8
     c7c:	e50b300c 	str	r3, [fp, #-12]
     c80:	e59f3154 	ldr	r3, [pc, #340]	; ddc <free+0x178>
     c84:	e5933000 	ldr	r3, [r3]
     c88:	e50b3008 	str	r3, [fp, #-8]
     c8c:	ea000010 	b	cd4 <free+0x70>
     c90:	e51b3008 	ldr	r3, [fp, #-8]
     c94:	e5933000 	ldr	r3, [r3]
     c98:	e51b2008 	ldr	r2, [fp, #-8]
     c9c:	e1520003 	cmp	r2, r3
     ca0:	3a000008 	bcc	cc8 <free+0x64>
     ca4:	e51b200c 	ldr	r2, [fp, #-12]
     ca8:	e51b3008 	ldr	r3, [fp, #-8]
     cac:	e1520003 	cmp	r2, r3
     cb0:	8a000010 	bhi	cf8 <free+0x94>
     cb4:	e51b3008 	ldr	r3, [fp, #-8]
     cb8:	e5933000 	ldr	r3, [r3]
     cbc:	e51b200c 	ldr	r2, [fp, #-12]
     cc0:	e1520003 	cmp	r2, r3
     cc4:	3a00000b 	bcc	cf8 <free+0x94>
     cc8:	e51b3008 	ldr	r3, [fp, #-8]
     ccc:	e5933000 	ldr	r3, [r3]
     cd0:	e50b3008 	str	r3, [fp, #-8]
     cd4:	e51b200c 	ldr	r2, [fp, #-12]
     cd8:	e51b3008 	ldr	r3, [fp, #-8]
     cdc:	e1520003 	cmp	r2, r3
     ce0:	9affffea 	bls	c90 <free+0x2c>
     ce4:	e51b3008 	ldr	r3, [fp, #-8]
     ce8:	e5933000 	ldr	r3, [r3]
     cec:	e51b200c 	ldr	r2, [fp, #-12]
     cf0:	e1520003 	cmp	r2, r3
     cf4:	2affffe5 	bcs	c90 <free+0x2c>
     cf8:	e51b300c 	ldr	r3, [fp, #-12]
     cfc:	e5933004 	ldr	r3, [r3, #4]
     d00:	e1a03183 	lsl	r3, r3, #3
     d04:	e51b200c 	ldr	r2, [fp, #-12]
     d08:	e0822003 	add	r2, r2, r3
     d0c:	e51b3008 	ldr	r3, [fp, #-8]
     d10:	e5933000 	ldr	r3, [r3]
     d14:	e1520003 	cmp	r2, r3
     d18:	1a00000d 	bne	d54 <free+0xf0>
     d1c:	e51b300c 	ldr	r3, [fp, #-12]
     d20:	e5932004 	ldr	r2, [r3, #4]
     d24:	e51b3008 	ldr	r3, [fp, #-8]
     d28:	e5933000 	ldr	r3, [r3]
     d2c:	e5933004 	ldr	r3, [r3, #4]
     d30:	e0822003 	add	r2, r2, r3
     d34:	e51b300c 	ldr	r3, [fp, #-12]
     d38:	e5832004 	str	r2, [r3, #4]
     d3c:	e51b3008 	ldr	r3, [fp, #-8]
     d40:	e5933000 	ldr	r3, [r3]
     d44:	e5932000 	ldr	r2, [r3]
     d48:	e51b300c 	ldr	r3, [fp, #-12]
     d4c:	e5832000 	str	r2, [r3]
     d50:	ea000003 	b	d64 <free+0x100>
     d54:	e51b3008 	ldr	r3, [fp, #-8]
     d58:	e5932000 	ldr	r2, [r3]
     d5c:	e51b300c 	ldr	r3, [fp, #-12]
     d60:	e5832000 	str	r2, [r3]
     d64:	e51b3008 	ldr	r3, [fp, #-8]
     d68:	e5933004 	ldr	r3, [r3, #4]
     d6c:	e1a03183 	lsl	r3, r3, #3
     d70:	e51b2008 	ldr	r2, [fp, #-8]
     d74:	e0823003 	add	r3, r2, r3
     d78:	e51b200c 	ldr	r2, [fp, #-12]
     d7c:	e1520003 	cmp	r2, r3
     d80:	1a00000b 	bne	db4 <free+0x150>
     d84:	e51b3008 	ldr	r3, [fp, #-8]
     d88:	e5932004 	ldr	r2, [r3, #4]
     d8c:	e51b300c 	ldr	r3, [fp, #-12]
     d90:	e5933004 	ldr	r3, [r3, #4]
     d94:	e0822003 	add	r2, r2, r3
     d98:	e51b3008 	ldr	r3, [fp, #-8]
     d9c:	e5832004 	str	r2, [r3, #4]
     da0:	e51b300c 	ldr	r3, [fp, #-12]
     da4:	e5932000 	ldr	r2, [r3]
     da8:	e51b3008 	ldr	r3, [fp, #-8]
     dac:	e5832000 	str	r2, [r3]
     db0:	ea000002 	b	dc0 <free+0x15c>
     db4:	e51b3008 	ldr	r3, [fp, #-8]
     db8:	e51b200c 	ldr	r2, [fp, #-12]
     dbc:	e5832000 	str	r2, [r3]
     dc0:	e59f2014 	ldr	r2, [pc, #20]	; ddc <free+0x178>
     dc4:	e51b3008 	ldr	r3, [fp, #-8]
     dc8:	e5823000 	str	r3, [r2]
     dcc:	e1a00000 	nop			; (mov r0, r0)
     dd0:	e28bd000 	add	sp, fp, #0
     dd4:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     dd8:	e12fff1e 	bx	lr
     ddc:	00001194 	.word	0x00001194

00000de0 <morecore>:
     de0:	e92d4800 	push	{fp, lr}
     de4:	e28db004 	add	fp, sp, #4
     de8:	e24dd010 	sub	sp, sp, #16
     dec:	e50b0010 	str	r0, [fp, #-16]
     df0:	e51b3010 	ldr	r3, [fp, #-16]
     df4:	e3530a01 	cmp	r3, #4096	; 0x1000
     df8:	2a000001 	bcs	e04 <morecore+0x24>
     dfc:	e3a03a01 	mov	r3, #4096	; 0x1000
     e00:	e50b3010 	str	r3, [fp, #-16]
     e04:	e51b3010 	ldr	r3, [fp, #-16]
     e08:	e1a03183 	lsl	r3, r3, #3
     e0c:	e1a00003 	mov	r0, r3
     e10:	ebfffe85 	bl	82c <sbrk>
     e14:	e50b0008 	str	r0, [fp, #-8]
     e18:	e51b3008 	ldr	r3, [fp, #-8]
     e1c:	e3730001 	cmn	r3, #1
     e20:	1a000001 	bne	e2c <morecore+0x4c>
     e24:	e3a03000 	mov	r3, #0
     e28:	ea00000a 	b	e58 <morecore+0x78>
     e2c:	e51b3008 	ldr	r3, [fp, #-8]
     e30:	e50b300c 	str	r3, [fp, #-12]
     e34:	e51b300c 	ldr	r3, [fp, #-12]
     e38:	e51b2010 	ldr	r2, [fp, #-16]
     e3c:	e5832004 	str	r2, [r3, #4]
     e40:	e51b300c 	ldr	r3, [fp, #-12]
     e44:	e2833008 	add	r3, r3, #8
     e48:	e1a00003 	mov	r0, r3
     e4c:	ebffff84 	bl	c64 <free>
     e50:	e59f300c 	ldr	r3, [pc, #12]	; e64 <morecore+0x84>
     e54:	e5933000 	ldr	r3, [r3]
     e58:	e1a00003 	mov	r0, r3
     e5c:	e24bd004 	sub	sp, fp, #4
     e60:	e8bd8800 	pop	{fp, pc}
     e64:	00001194 	.word	0x00001194

00000e68 <malloc>:
     e68:	e92d4800 	push	{fp, lr}
     e6c:	e28db004 	add	fp, sp, #4
     e70:	e24dd018 	sub	sp, sp, #24
     e74:	e50b0018 	str	r0, [fp, #-24]	; 0xffffffe8
     e78:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     e7c:	e2833007 	add	r3, r3, #7
     e80:	e1a031a3 	lsr	r3, r3, #3
     e84:	e2833001 	add	r3, r3, #1
     e88:	e50b3010 	str	r3, [fp, #-16]
     e8c:	e59f3134 	ldr	r3, [pc, #308]	; fc8 <malloc+0x160>
     e90:	e5933000 	ldr	r3, [r3]
     e94:	e50b300c 	str	r3, [fp, #-12]
     e98:	e51b300c 	ldr	r3, [fp, #-12]
     e9c:	e3530000 	cmp	r3, #0
     ea0:	1a00000b 	bne	ed4 <malloc+0x6c>
     ea4:	e59f3120 	ldr	r3, [pc, #288]	; fcc <malloc+0x164>
     ea8:	e50b300c 	str	r3, [fp, #-12]
     eac:	e59f2114 	ldr	r2, [pc, #276]	; fc8 <malloc+0x160>
     eb0:	e51b300c 	ldr	r3, [fp, #-12]
     eb4:	e5823000 	str	r3, [r2]
     eb8:	e59f3108 	ldr	r3, [pc, #264]	; fc8 <malloc+0x160>
     ebc:	e5933000 	ldr	r3, [r3]
     ec0:	e59f2104 	ldr	r2, [pc, #260]	; fcc <malloc+0x164>
     ec4:	e5823000 	str	r3, [r2]
     ec8:	e59f30fc 	ldr	r3, [pc, #252]	; fcc <malloc+0x164>
     ecc:	e3a02000 	mov	r2, #0
     ed0:	e5832004 	str	r2, [r3, #4]
     ed4:	e51b300c 	ldr	r3, [fp, #-12]
     ed8:	e5933000 	ldr	r3, [r3]
     edc:	e50b3008 	str	r3, [fp, #-8]
     ee0:	e51b3008 	ldr	r3, [fp, #-8]
     ee4:	e5933004 	ldr	r3, [r3, #4]
     ee8:	e51b2010 	ldr	r2, [fp, #-16]
     eec:	e1520003 	cmp	r2, r3
     ef0:	8a00001e 	bhi	f70 <malloc+0x108>
     ef4:	e51b3008 	ldr	r3, [fp, #-8]
     ef8:	e5933004 	ldr	r3, [r3, #4]
     efc:	e51b2010 	ldr	r2, [fp, #-16]
     f00:	e1520003 	cmp	r2, r3
     f04:	1a000004 	bne	f1c <malloc+0xb4>
     f08:	e51b3008 	ldr	r3, [fp, #-8]
     f0c:	e5932000 	ldr	r2, [r3]
     f10:	e51b300c 	ldr	r3, [fp, #-12]
     f14:	e5832000 	str	r2, [r3]
     f18:	ea00000e 	b	f58 <malloc+0xf0>
     f1c:	e51b3008 	ldr	r3, [fp, #-8]
     f20:	e5932004 	ldr	r2, [r3, #4]
     f24:	e51b3010 	ldr	r3, [fp, #-16]
     f28:	e0422003 	sub	r2, r2, r3
     f2c:	e51b3008 	ldr	r3, [fp, #-8]
     f30:	e5832004 	str	r2, [r3, #4]
     f34:	e51b3008 	ldr	r3, [fp, #-8]
     f38:	e5933004 	ldr	r3, [r3, #4]
     f3c:	e1a03183 	lsl	r3, r3, #3
     f40:	e51b2008 	ldr	r2, [fp, #-8]
     f44:	e0823003 	add	r3, r2, r3
     f48:	e50b3008 	str	r3, [fp, #-8]
     f4c:	e51b3008 	ldr	r3, [fp, #-8]
     f50:	e51b2010 	ldr	r2, [fp, #-16]
     f54:	e5832004 	str	r2, [r3, #4]
     f58:	e59f2068 	ldr	r2, [pc, #104]	; fc8 <malloc+0x160>
     f5c:	e51b300c 	ldr	r3, [fp, #-12]
     f60:	e5823000 	str	r3, [r2]
     f64:	e51b3008 	ldr	r3, [fp, #-8]
     f68:	e2833008 	add	r3, r3, #8
     f6c:	ea000012 	b	fbc <malloc+0x154>
     f70:	e59f3050 	ldr	r3, [pc, #80]	; fc8 <malloc+0x160>
     f74:	e5933000 	ldr	r3, [r3]
     f78:	e51b2008 	ldr	r2, [fp, #-8]
     f7c:	e1520003 	cmp	r2, r3
     f80:	1a000007 	bne	fa4 <malloc+0x13c>
     f84:	e51b0010 	ldr	r0, [fp, #-16]
     f88:	ebffff94 	bl	de0 <morecore>
     f8c:	e50b0008 	str	r0, [fp, #-8]
     f90:	e51b3008 	ldr	r3, [fp, #-8]
     f94:	e3530000 	cmp	r3, #0
     f98:	1a000001 	bne	fa4 <malloc+0x13c>
     f9c:	e3a03000 	mov	r3, #0
     fa0:	ea000005 	b	fbc <malloc+0x154>
     fa4:	e51b3008 	ldr	r3, [fp, #-8]
     fa8:	e50b300c 	str	r3, [fp, #-12]
     fac:	e51b3008 	ldr	r3, [fp, #-8]
     fb0:	e5933000 	ldr	r3, [r3]
     fb4:	e50b3008 	str	r3, [fp, #-8]
     fb8:	eaffffc8 	b	ee0 <malloc+0x78>
     fbc:	e1a00003 	mov	r0, r3
     fc0:	e24bd004 	sub	sp, fp, #4
     fc4:	e8bd8800 	pop	{fp, pc}
     fc8:	00001194 	.word	0x00001194
     fcc:	0000118c 	.word	0x0000118c

00000fd0 <__udivsi3>:
     fd0:	e2512001 	subs	r2, r1, #1
     fd4:	012fff1e 	bxeq	lr
     fd8:	3a000036 	bcc	10b8 <__udivsi3+0xe8>
     fdc:	e1500001 	cmp	r0, r1
     fe0:	9a000022 	bls	1070 <__udivsi3+0xa0>
     fe4:	e1110002 	tst	r1, r2
     fe8:	0a000023 	beq	107c <__udivsi3+0xac>
     fec:	e311020e 	tst	r1, #-536870912	; 0xe0000000
     ff0:	01a01181 	lsleq	r1, r1, #3
     ff4:	03a03008 	moveq	r3, #8
     ff8:	13a03001 	movne	r3, #1
     ffc:	e3510201 	cmp	r1, #268435456	; 0x10000000
    1000:	31510000 	cmpcc	r1, r0
    1004:	31a01201 	lslcc	r1, r1, #4
    1008:	31a03203 	lslcc	r3, r3, #4
    100c:	3afffffa 	bcc	ffc <__udivsi3+0x2c>
    1010:	e3510102 	cmp	r1, #-2147483648	; 0x80000000
    1014:	31510000 	cmpcc	r1, r0
    1018:	31a01081 	lslcc	r1, r1, #1
    101c:	31a03083 	lslcc	r3, r3, #1
    1020:	3afffffa 	bcc	1010 <__udivsi3+0x40>
    1024:	e3a02000 	mov	r2, #0
    1028:	e1500001 	cmp	r0, r1
    102c:	20400001 	subcs	r0, r0, r1
    1030:	21822003 	orrcs	r2, r2, r3
    1034:	e15000a1 	cmp	r0, r1, lsr #1
    1038:	204000a1 	subcs	r0, r0, r1, lsr #1
    103c:	218220a3 	orrcs	r2, r2, r3, lsr #1
    1040:	e1500121 	cmp	r0, r1, lsr #2
    1044:	20400121 	subcs	r0, r0, r1, lsr #2
    1048:	21822123 	orrcs	r2, r2, r3, lsr #2
    104c:	e15001a1 	cmp	r0, r1, lsr #3
    1050:	204001a1 	subcs	r0, r0, r1, lsr #3
    1054:	218221a3 	orrcs	r2, r2, r3, lsr #3
    1058:	e3500000 	cmp	r0, #0
    105c:	11b03223 	lsrsne	r3, r3, #4
    1060:	11a01221 	lsrne	r1, r1, #4
    1064:	1affffef 	bne	1028 <__udivsi3+0x58>
    1068:	e1a00002 	mov	r0, r2
    106c:	e12fff1e 	bx	lr
    1070:	03a00001 	moveq	r0, #1
    1074:	13a00000 	movne	r0, #0
    1078:	e12fff1e 	bx	lr
    107c:	e3510801 	cmp	r1, #65536	; 0x10000
    1080:	21a01821 	lsrcs	r1, r1, #16
    1084:	23a02010 	movcs	r2, #16
    1088:	33a02000 	movcc	r2, #0
    108c:	e3510c01 	cmp	r1, #256	; 0x100
    1090:	21a01421 	lsrcs	r1, r1, #8
    1094:	22822008 	addcs	r2, r2, #8
    1098:	e3510010 	cmp	r1, #16
    109c:	21a01221 	lsrcs	r1, r1, #4
    10a0:	22822004 	addcs	r2, r2, #4
    10a4:	e3510004 	cmp	r1, #4
    10a8:	82822003 	addhi	r2, r2, #3
    10ac:	908220a1 	addls	r2, r2, r1, lsr #1
    10b0:	e1a00230 	lsr	r0, r0, r2
    10b4:	e12fff1e 	bx	lr
    10b8:	e3500000 	cmp	r0, #0
    10bc:	13e00000 	mvnne	r0, #0
    10c0:	ea000007 	b	10e4 <__aeabi_idiv0>

000010c4 <__aeabi_uidivmod>:
    10c4:	e3510000 	cmp	r1, #0
    10c8:	0afffffa 	beq	10b8 <__udivsi3+0xe8>
    10cc:	e92d4003 	push	{r0, r1, lr}
    10d0:	ebffffbe 	bl	fd0 <__udivsi3>
    10d4:	e8bd4006 	pop	{r1, r2, lr}
    10d8:	e0030092 	mul	r3, r2, r0
    10dc:	e0411003 	sub	r1, r1, r3
    10e0:	e12fff1e 	bx	lr

000010e4 <__aeabi_idiv0>:
    10e4:	e12fff1e 	bx	lr
