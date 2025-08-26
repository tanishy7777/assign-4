
_kill:     file format elf32-littlearm


Disassembly of section .text:

00000000 <main>:
       0:	e92d4800 	push	{fp, lr}
       4:	e28db004 	add	fp, sp, #4
       8:	e24dd010 	sub	sp, sp, #16
       c:	e50b0010 	str	r0, [fp, #-16]
      10:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
      14:	e51b3010 	ldr	r3, [fp, #-16]
      18:	e3530000 	cmp	r3, #0
      1c:	ca000003 	bgt	30 <main+0x30>
      20:	e59f105c 	ldr	r1, [pc, #92]	; 84 <main+0x84>
      24:	e3a00002 	mov	r0, #2
      28:	eb00026d 	bl	9e4 <printf>
      2c:	eb000153 	bl	580 <exit>
      30:	e3a03001 	mov	r3, #1
      34:	e50b3008 	str	r3, [fp, #-8]
      38:	ea00000c 	b	70 <main+0x70>
      3c:	e51b3008 	ldr	r3, [fp, #-8]
      40:	e1a03103 	lsl	r3, r3, #2
      44:	e51b2014 	ldr	r2, [fp, #-20]	; 0xffffffec
      48:	e0823003 	add	r3, r2, r3
      4c:	e5933000 	ldr	r3, [r3]
      50:	e1a00003 	mov	r0, r3
      54:	eb000102 	bl	464 <atoi>
      58:	e1a03000 	mov	r3, r0
      5c:	e1a00003 	mov	r0, r3
      60:	eb00017c 	bl	658 <kill>
      64:	e51b3008 	ldr	r3, [fp, #-8]
      68:	e2833001 	add	r3, r3, #1
      6c:	e50b3008 	str	r3, [fp, #-8]
      70:	e51b2008 	ldr	r2, [fp, #-8]
      74:	e51b3010 	ldr	r3, [fp, #-16]
      78:	e1520003 	cmp	r2, r3
      7c:	baffffee 	blt	3c <main+0x3c>
      80:	eb00013e 	bl	580 <exit>
      84:	000010a0 	.word	0x000010a0

00000088 <strcpy>:
      88:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
      8c:	e28db000 	add	fp, sp, #0
      90:	e24dd014 	sub	sp, sp, #20
      94:	e50b0010 	str	r0, [fp, #-16]
      98:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
      9c:	e51b3010 	ldr	r3, [fp, #-16]
      a0:	e50b3008 	str	r3, [fp, #-8]
      a4:	e1a00000 	nop			; (mov r0, r0)
      a8:	e51b2014 	ldr	r2, [fp, #-20]	; 0xffffffec
      ac:	e2823001 	add	r3, r2, #1
      b0:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
      b4:	e51b3010 	ldr	r3, [fp, #-16]
      b8:	e2831001 	add	r1, r3, #1
      bc:	e50b1010 	str	r1, [fp, #-16]
      c0:	e5d22000 	ldrb	r2, [r2]
      c4:	e5c32000 	strb	r2, [r3]
      c8:	e5d33000 	ldrb	r3, [r3]
      cc:	e3530000 	cmp	r3, #0
      d0:	1afffff4 	bne	a8 <strcpy+0x20>
      d4:	e51b3008 	ldr	r3, [fp, #-8]
      d8:	e1a00003 	mov	r0, r3
      dc:	e28bd000 	add	sp, fp, #0
      e0:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
      e4:	e12fff1e 	bx	lr

000000e8 <strcmp>:
      e8:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
      ec:	e28db000 	add	fp, sp, #0
      f0:	e24dd00c 	sub	sp, sp, #12
      f4:	e50b0008 	str	r0, [fp, #-8]
      f8:	e50b100c 	str	r1, [fp, #-12]
      fc:	ea000005 	b	118 <strcmp+0x30>
     100:	e51b3008 	ldr	r3, [fp, #-8]
     104:	e2833001 	add	r3, r3, #1
     108:	e50b3008 	str	r3, [fp, #-8]
     10c:	e51b300c 	ldr	r3, [fp, #-12]
     110:	e2833001 	add	r3, r3, #1
     114:	e50b300c 	str	r3, [fp, #-12]
     118:	e51b3008 	ldr	r3, [fp, #-8]
     11c:	e5d33000 	ldrb	r3, [r3]
     120:	e3530000 	cmp	r3, #0
     124:	0a000005 	beq	140 <strcmp+0x58>
     128:	e51b3008 	ldr	r3, [fp, #-8]
     12c:	e5d32000 	ldrb	r2, [r3]
     130:	e51b300c 	ldr	r3, [fp, #-12]
     134:	e5d33000 	ldrb	r3, [r3]
     138:	e1520003 	cmp	r2, r3
     13c:	0affffef 	beq	100 <strcmp+0x18>
     140:	e51b3008 	ldr	r3, [fp, #-8]
     144:	e5d33000 	ldrb	r3, [r3]
     148:	e1a02003 	mov	r2, r3
     14c:	e51b300c 	ldr	r3, [fp, #-12]
     150:	e5d33000 	ldrb	r3, [r3]
     154:	e0423003 	sub	r3, r2, r3
     158:	e1a00003 	mov	r0, r3
     15c:	e28bd000 	add	sp, fp, #0
     160:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     164:	e12fff1e 	bx	lr

00000168 <strlen>:
     168:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     16c:	e28db000 	add	fp, sp, #0
     170:	e24dd014 	sub	sp, sp, #20
     174:	e50b0010 	str	r0, [fp, #-16]
     178:	e3a03000 	mov	r3, #0
     17c:	e50b3008 	str	r3, [fp, #-8]
     180:	ea000002 	b	190 <strlen+0x28>
     184:	e51b3008 	ldr	r3, [fp, #-8]
     188:	e2833001 	add	r3, r3, #1
     18c:	e50b3008 	str	r3, [fp, #-8]
     190:	e51b3008 	ldr	r3, [fp, #-8]
     194:	e51b2010 	ldr	r2, [fp, #-16]
     198:	e0823003 	add	r3, r2, r3
     19c:	e5d33000 	ldrb	r3, [r3]
     1a0:	e3530000 	cmp	r3, #0
     1a4:	1afffff6 	bne	184 <strlen+0x1c>
     1a8:	e51b3008 	ldr	r3, [fp, #-8]
     1ac:	e1a00003 	mov	r0, r3
     1b0:	e28bd000 	add	sp, fp, #0
     1b4:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     1b8:	e12fff1e 	bx	lr

000001bc <memset>:
     1bc:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     1c0:	e28db000 	add	fp, sp, #0
     1c4:	e24dd024 	sub	sp, sp, #36	; 0x24
     1c8:	e50b0018 	str	r0, [fp, #-24]	; 0xffffffe8
     1cc:	e50b101c 	str	r1, [fp, #-28]	; 0xffffffe4
     1d0:	e50b2020 	str	r2, [fp, #-32]	; 0xffffffe0
     1d4:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     1d8:	e50b3008 	str	r3, [fp, #-8]
     1dc:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     1e0:	e54b300d 	strb	r3, [fp, #-13]
     1e4:	e55b300d 	ldrb	r3, [fp, #-13]
     1e8:	e1a02c03 	lsl	r2, r3, #24
     1ec:	e55b300d 	ldrb	r3, [fp, #-13]
     1f0:	e1a03803 	lsl	r3, r3, #16
     1f4:	e1822003 	orr	r2, r2, r3
     1f8:	e55b300d 	ldrb	r3, [fp, #-13]
     1fc:	e1a03403 	lsl	r3, r3, #8
     200:	e1822003 	orr	r2, r2, r3
     204:	e55b300d 	ldrb	r3, [fp, #-13]
     208:	e1823003 	orr	r3, r2, r3
     20c:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
     210:	ea000008 	b	238 <memset+0x7c>
     214:	e51b3008 	ldr	r3, [fp, #-8]
     218:	e55b200d 	ldrb	r2, [fp, #-13]
     21c:	e5c32000 	strb	r2, [r3]
     220:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
     224:	e2433001 	sub	r3, r3, #1
     228:	e50b3020 	str	r3, [fp, #-32]	; 0xffffffe0
     22c:	e51b3008 	ldr	r3, [fp, #-8]
     230:	e2833001 	add	r3, r3, #1
     234:	e50b3008 	str	r3, [fp, #-8]
     238:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
     23c:	e3530000 	cmp	r3, #0
     240:	0a000003 	beq	254 <memset+0x98>
     244:	e51b3008 	ldr	r3, [fp, #-8]
     248:	e2033003 	and	r3, r3, #3
     24c:	e3530000 	cmp	r3, #0
     250:	1affffef 	bne	214 <memset+0x58>
     254:	e51b3008 	ldr	r3, [fp, #-8]
     258:	e50b300c 	str	r3, [fp, #-12]
     25c:	ea000008 	b	284 <memset+0xc8>
     260:	e51b300c 	ldr	r3, [fp, #-12]
     264:	e51b2014 	ldr	r2, [fp, #-20]	; 0xffffffec
     268:	e5832000 	str	r2, [r3]
     26c:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
     270:	e2433004 	sub	r3, r3, #4
     274:	e50b3020 	str	r3, [fp, #-32]	; 0xffffffe0
     278:	e51b300c 	ldr	r3, [fp, #-12]
     27c:	e2833004 	add	r3, r3, #4
     280:	e50b300c 	str	r3, [fp, #-12]
     284:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
     288:	e3530003 	cmp	r3, #3
     28c:	8afffff3 	bhi	260 <memset+0xa4>
     290:	e51b300c 	ldr	r3, [fp, #-12]
     294:	e50b3008 	str	r3, [fp, #-8]
     298:	ea000008 	b	2c0 <memset+0x104>
     29c:	e51b3008 	ldr	r3, [fp, #-8]
     2a0:	e55b200d 	ldrb	r2, [fp, #-13]
     2a4:	e5c32000 	strb	r2, [r3]
     2a8:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
     2ac:	e2433001 	sub	r3, r3, #1
     2b0:	e50b3020 	str	r3, [fp, #-32]	; 0xffffffe0
     2b4:	e51b3008 	ldr	r3, [fp, #-8]
     2b8:	e2833001 	add	r3, r3, #1
     2bc:	e50b3008 	str	r3, [fp, #-8]
     2c0:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
     2c4:	e3530000 	cmp	r3, #0
     2c8:	1afffff3 	bne	29c <memset+0xe0>
     2cc:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     2d0:	e1a00003 	mov	r0, r3
     2d4:	e28bd000 	add	sp, fp, #0
     2d8:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     2dc:	e12fff1e 	bx	lr

000002e0 <strchr>:
     2e0:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     2e4:	e28db000 	add	fp, sp, #0
     2e8:	e24dd00c 	sub	sp, sp, #12
     2ec:	e50b0008 	str	r0, [fp, #-8]
     2f0:	e1a03001 	mov	r3, r1
     2f4:	e54b3009 	strb	r3, [fp, #-9]
     2f8:	ea000009 	b	324 <strchr+0x44>
     2fc:	e51b3008 	ldr	r3, [fp, #-8]
     300:	e5d33000 	ldrb	r3, [r3]
     304:	e55b2009 	ldrb	r2, [fp, #-9]
     308:	e1520003 	cmp	r2, r3
     30c:	1a000001 	bne	318 <strchr+0x38>
     310:	e51b3008 	ldr	r3, [fp, #-8]
     314:	ea000007 	b	338 <strchr+0x58>
     318:	e51b3008 	ldr	r3, [fp, #-8]
     31c:	e2833001 	add	r3, r3, #1
     320:	e50b3008 	str	r3, [fp, #-8]
     324:	e51b3008 	ldr	r3, [fp, #-8]
     328:	e5d33000 	ldrb	r3, [r3]
     32c:	e3530000 	cmp	r3, #0
     330:	1afffff1 	bne	2fc <strchr+0x1c>
     334:	e3a03000 	mov	r3, #0
     338:	e1a00003 	mov	r0, r3
     33c:	e28bd000 	add	sp, fp, #0
     340:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     344:	e12fff1e 	bx	lr

00000348 <gets>:
     348:	e92d4800 	push	{fp, lr}
     34c:	e28db004 	add	fp, sp, #4
     350:	e24dd018 	sub	sp, sp, #24
     354:	e50b0018 	str	r0, [fp, #-24]	; 0xffffffe8
     358:	e50b101c 	str	r1, [fp, #-28]	; 0xffffffe4
     35c:	e3a03000 	mov	r3, #0
     360:	e50b3008 	str	r3, [fp, #-8]
     364:	ea000016 	b	3c4 <gets+0x7c>
     368:	e24b300d 	sub	r3, fp, #13
     36c:	e3a02001 	mov	r2, #1
     370:	e1a01003 	mov	r1, r3
     374:	e3a00000 	mov	r0, #0
     378:	eb00009b 	bl	5ec <read>
     37c:	e50b000c 	str	r0, [fp, #-12]
     380:	e51b300c 	ldr	r3, [fp, #-12]
     384:	e3530000 	cmp	r3, #0
     388:	da000013 	ble	3dc <gets+0x94>
     38c:	e51b3008 	ldr	r3, [fp, #-8]
     390:	e2832001 	add	r2, r3, #1
     394:	e50b2008 	str	r2, [fp, #-8]
     398:	e1a02003 	mov	r2, r3
     39c:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     3a0:	e0833002 	add	r3, r3, r2
     3a4:	e55b200d 	ldrb	r2, [fp, #-13]
     3a8:	e5c32000 	strb	r2, [r3]
     3ac:	e55b300d 	ldrb	r3, [fp, #-13]
     3b0:	e353000a 	cmp	r3, #10
     3b4:	0a000009 	beq	3e0 <gets+0x98>
     3b8:	e55b300d 	ldrb	r3, [fp, #-13]
     3bc:	e353000d 	cmp	r3, #13
     3c0:	0a000006 	beq	3e0 <gets+0x98>
     3c4:	e51b3008 	ldr	r3, [fp, #-8]
     3c8:	e2833001 	add	r3, r3, #1
     3cc:	e51b201c 	ldr	r2, [fp, #-28]	; 0xffffffe4
     3d0:	e1520003 	cmp	r2, r3
     3d4:	caffffe3 	bgt	368 <gets+0x20>
     3d8:	ea000000 	b	3e0 <gets+0x98>
     3dc:	e1a00000 	nop			; (mov r0, r0)
     3e0:	e51b3008 	ldr	r3, [fp, #-8]
     3e4:	e51b2018 	ldr	r2, [fp, #-24]	; 0xffffffe8
     3e8:	e0823003 	add	r3, r2, r3
     3ec:	e3a02000 	mov	r2, #0
     3f0:	e5c32000 	strb	r2, [r3]
     3f4:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     3f8:	e1a00003 	mov	r0, r3
     3fc:	e24bd004 	sub	sp, fp, #4
     400:	e8bd8800 	pop	{fp, pc}

00000404 <stat>:
     404:	e92d4800 	push	{fp, lr}
     408:	e28db004 	add	fp, sp, #4
     40c:	e24dd010 	sub	sp, sp, #16
     410:	e50b0010 	str	r0, [fp, #-16]
     414:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
     418:	e3a01000 	mov	r1, #0
     41c:	e51b0010 	ldr	r0, [fp, #-16]
     420:	eb00009e 	bl	6a0 <open>
     424:	e50b0008 	str	r0, [fp, #-8]
     428:	e51b3008 	ldr	r3, [fp, #-8]
     42c:	e3530000 	cmp	r3, #0
     430:	aa000001 	bge	43c <stat+0x38>
     434:	e3e03000 	mvn	r3, #0
     438:	ea000006 	b	458 <stat+0x54>
     43c:	e51b1014 	ldr	r1, [fp, #-20]	; 0xffffffec
     440:	e51b0008 	ldr	r0, [fp, #-8]
     444:	eb0000b0 	bl	70c <fstat>
     448:	e50b000c 	str	r0, [fp, #-12]
     44c:	e51b0008 	ldr	r0, [fp, #-8]
     450:	eb000077 	bl	634 <close>
     454:	e51b300c 	ldr	r3, [fp, #-12]
     458:	e1a00003 	mov	r0, r3
     45c:	e24bd004 	sub	sp, fp, #4
     460:	e8bd8800 	pop	{fp, pc}

00000464 <atoi>:
     464:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     468:	e28db000 	add	fp, sp, #0
     46c:	e24dd014 	sub	sp, sp, #20
     470:	e50b0010 	str	r0, [fp, #-16]
     474:	e3a03000 	mov	r3, #0
     478:	e50b3008 	str	r3, [fp, #-8]
     47c:	ea00000c 	b	4b4 <atoi+0x50>
     480:	e51b2008 	ldr	r2, [fp, #-8]
     484:	e1a03002 	mov	r3, r2
     488:	e1a03103 	lsl	r3, r3, #2
     48c:	e0833002 	add	r3, r3, r2
     490:	e1a03083 	lsl	r3, r3, #1
     494:	e1a01003 	mov	r1, r3
     498:	e51b3010 	ldr	r3, [fp, #-16]
     49c:	e2832001 	add	r2, r3, #1
     4a0:	e50b2010 	str	r2, [fp, #-16]
     4a4:	e5d33000 	ldrb	r3, [r3]
     4a8:	e0813003 	add	r3, r1, r3
     4ac:	e2433030 	sub	r3, r3, #48	; 0x30
     4b0:	e50b3008 	str	r3, [fp, #-8]
     4b4:	e51b3010 	ldr	r3, [fp, #-16]
     4b8:	e5d33000 	ldrb	r3, [r3]
     4bc:	e353002f 	cmp	r3, #47	; 0x2f
     4c0:	9a000003 	bls	4d4 <atoi+0x70>
     4c4:	e51b3010 	ldr	r3, [fp, #-16]
     4c8:	e5d33000 	ldrb	r3, [r3]
     4cc:	e3530039 	cmp	r3, #57	; 0x39
     4d0:	9affffea 	bls	480 <atoi+0x1c>
     4d4:	e51b3008 	ldr	r3, [fp, #-8]
     4d8:	e1a00003 	mov	r0, r3
     4dc:	e28bd000 	add	sp, fp, #0
     4e0:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     4e4:	e12fff1e 	bx	lr

000004e8 <memmove>:
     4e8:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     4ec:	e28db000 	add	fp, sp, #0
     4f0:	e24dd01c 	sub	sp, sp, #28
     4f4:	e50b0010 	str	r0, [fp, #-16]
     4f8:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
     4fc:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
     500:	e51b3010 	ldr	r3, [fp, #-16]
     504:	e50b3008 	str	r3, [fp, #-8]
     508:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
     50c:	e50b300c 	str	r3, [fp, #-12]
     510:	ea000007 	b	534 <memmove+0x4c>
     514:	e51b200c 	ldr	r2, [fp, #-12]
     518:	e2823001 	add	r3, r2, #1
     51c:	e50b300c 	str	r3, [fp, #-12]
     520:	e51b3008 	ldr	r3, [fp, #-8]
     524:	e2831001 	add	r1, r3, #1
     528:	e50b1008 	str	r1, [fp, #-8]
     52c:	e5d22000 	ldrb	r2, [r2]
     530:	e5c32000 	strb	r2, [r3]
     534:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     538:	e2432001 	sub	r2, r3, #1
     53c:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
     540:	e3530000 	cmp	r3, #0
     544:	cafffff2 	bgt	514 <memmove+0x2c>
     548:	e51b3010 	ldr	r3, [fp, #-16]
     54c:	e1a00003 	mov	r0, r3
     550:	e28bd000 	add	sp, fp, #0
     554:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     558:	e12fff1e 	bx	lr

0000055c <fork>:
     55c:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     560:	e1a04003 	mov	r4, r3
     564:	e1a03002 	mov	r3, r2
     568:	e1a02001 	mov	r2, r1
     56c:	e1a01000 	mov	r1, r0
     570:	e3a00001 	mov	r0, #1
     574:	ef000000 	svc	0x00000000
     578:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     57c:	e12fff1e 	bx	lr

00000580 <exit>:
     580:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     584:	e1a04003 	mov	r4, r3
     588:	e1a03002 	mov	r3, r2
     58c:	e1a02001 	mov	r2, r1
     590:	e1a01000 	mov	r1, r0
     594:	e3a00002 	mov	r0, #2
     598:	ef000000 	svc	0x00000000
     59c:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     5a0:	e12fff1e 	bx	lr

000005a4 <wait>:
     5a4:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     5a8:	e1a04003 	mov	r4, r3
     5ac:	e1a03002 	mov	r3, r2
     5b0:	e1a02001 	mov	r2, r1
     5b4:	e1a01000 	mov	r1, r0
     5b8:	e3a00003 	mov	r0, #3
     5bc:	ef000000 	svc	0x00000000
     5c0:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     5c4:	e12fff1e 	bx	lr

000005c8 <pipe>:
     5c8:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     5cc:	e1a04003 	mov	r4, r3
     5d0:	e1a03002 	mov	r3, r2
     5d4:	e1a02001 	mov	r2, r1
     5d8:	e1a01000 	mov	r1, r0
     5dc:	e3a00004 	mov	r0, #4
     5e0:	ef000000 	svc	0x00000000
     5e4:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     5e8:	e12fff1e 	bx	lr

000005ec <read>:
     5ec:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     5f0:	e1a04003 	mov	r4, r3
     5f4:	e1a03002 	mov	r3, r2
     5f8:	e1a02001 	mov	r2, r1
     5fc:	e1a01000 	mov	r1, r0
     600:	e3a00005 	mov	r0, #5
     604:	ef000000 	svc	0x00000000
     608:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     60c:	e12fff1e 	bx	lr

00000610 <write>:
     610:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     614:	e1a04003 	mov	r4, r3
     618:	e1a03002 	mov	r3, r2
     61c:	e1a02001 	mov	r2, r1
     620:	e1a01000 	mov	r1, r0
     624:	e3a00010 	mov	r0, #16
     628:	ef000000 	svc	0x00000000
     62c:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     630:	e12fff1e 	bx	lr

00000634 <close>:
     634:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     638:	e1a04003 	mov	r4, r3
     63c:	e1a03002 	mov	r3, r2
     640:	e1a02001 	mov	r2, r1
     644:	e1a01000 	mov	r1, r0
     648:	e3a00015 	mov	r0, #21
     64c:	ef000000 	svc	0x00000000
     650:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     654:	e12fff1e 	bx	lr

00000658 <kill>:
     658:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     65c:	e1a04003 	mov	r4, r3
     660:	e1a03002 	mov	r3, r2
     664:	e1a02001 	mov	r2, r1
     668:	e1a01000 	mov	r1, r0
     66c:	e3a00006 	mov	r0, #6
     670:	ef000000 	svc	0x00000000
     674:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     678:	e12fff1e 	bx	lr

0000067c <exec>:
     67c:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     680:	e1a04003 	mov	r4, r3
     684:	e1a03002 	mov	r3, r2
     688:	e1a02001 	mov	r2, r1
     68c:	e1a01000 	mov	r1, r0
     690:	e3a00007 	mov	r0, #7
     694:	ef000000 	svc	0x00000000
     698:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     69c:	e12fff1e 	bx	lr

000006a0 <open>:
     6a0:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     6a4:	e1a04003 	mov	r4, r3
     6a8:	e1a03002 	mov	r3, r2
     6ac:	e1a02001 	mov	r2, r1
     6b0:	e1a01000 	mov	r1, r0
     6b4:	e3a0000f 	mov	r0, #15
     6b8:	ef000000 	svc	0x00000000
     6bc:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     6c0:	e12fff1e 	bx	lr

000006c4 <mknod>:
     6c4:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     6c8:	e1a04003 	mov	r4, r3
     6cc:	e1a03002 	mov	r3, r2
     6d0:	e1a02001 	mov	r2, r1
     6d4:	e1a01000 	mov	r1, r0
     6d8:	e3a00011 	mov	r0, #17
     6dc:	ef000000 	svc	0x00000000
     6e0:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     6e4:	e12fff1e 	bx	lr

000006e8 <unlink>:
     6e8:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     6ec:	e1a04003 	mov	r4, r3
     6f0:	e1a03002 	mov	r3, r2
     6f4:	e1a02001 	mov	r2, r1
     6f8:	e1a01000 	mov	r1, r0
     6fc:	e3a00012 	mov	r0, #18
     700:	ef000000 	svc	0x00000000
     704:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     708:	e12fff1e 	bx	lr

0000070c <fstat>:
     70c:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     710:	e1a04003 	mov	r4, r3
     714:	e1a03002 	mov	r3, r2
     718:	e1a02001 	mov	r2, r1
     71c:	e1a01000 	mov	r1, r0
     720:	e3a00008 	mov	r0, #8
     724:	ef000000 	svc	0x00000000
     728:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     72c:	e12fff1e 	bx	lr

00000730 <link>:
     730:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     734:	e1a04003 	mov	r4, r3
     738:	e1a03002 	mov	r3, r2
     73c:	e1a02001 	mov	r2, r1
     740:	e1a01000 	mov	r1, r0
     744:	e3a00013 	mov	r0, #19
     748:	ef000000 	svc	0x00000000
     74c:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     750:	e12fff1e 	bx	lr

00000754 <mkdir>:
     754:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     758:	e1a04003 	mov	r4, r3
     75c:	e1a03002 	mov	r3, r2
     760:	e1a02001 	mov	r2, r1
     764:	e1a01000 	mov	r1, r0
     768:	e3a00014 	mov	r0, #20
     76c:	ef000000 	svc	0x00000000
     770:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     774:	e12fff1e 	bx	lr

00000778 <chdir>:
     778:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     77c:	e1a04003 	mov	r4, r3
     780:	e1a03002 	mov	r3, r2
     784:	e1a02001 	mov	r2, r1
     788:	e1a01000 	mov	r1, r0
     78c:	e3a00009 	mov	r0, #9
     790:	ef000000 	svc	0x00000000
     794:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     798:	e12fff1e 	bx	lr

0000079c <dup>:
     79c:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     7a0:	e1a04003 	mov	r4, r3
     7a4:	e1a03002 	mov	r3, r2
     7a8:	e1a02001 	mov	r2, r1
     7ac:	e1a01000 	mov	r1, r0
     7b0:	e3a0000a 	mov	r0, #10
     7b4:	ef000000 	svc	0x00000000
     7b8:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     7bc:	e12fff1e 	bx	lr

000007c0 <getpid>:
     7c0:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     7c4:	e1a04003 	mov	r4, r3
     7c8:	e1a03002 	mov	r3, r2
     7cc:	e1a02001 	mov	r2, r1
     7d0:	e1a01000 	mov	r1, r0
     7d4:	e3a0000b 	mov	r0, #11
     7d8:	ef000000 	svc	0x00000000
     7dc:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     7e0:	e12fff1e 	bx	lr

000007e4 <sbrk>:
     7e4:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     7e8:	e1a04003 	mov	r4, r3
     7ec:	e1a03002 	mov	r3, r2
     7f0:	e1a02001 	mov	r2, r1
     7f4:	e1a01000 	mov	r1, r0
     7f8:	e3a0000c 	mov	r0, #12
     7fc:	ef000000 	svc	0x00000000
     800:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     804:	e12fff1e 	bx	lr

00000808 <sleep>:
     808:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     80c:	e1a04003 	mov	r4, r3
     810:	e1a03002 	mov	r3, r2
     814:	e1a02001 	mov	r2, r1
     818:	e1a01000 	mov	r1, r0
     81c:	e3a0000d 	mov	r0, #13
     820:	ef000000 	svc	0x00000000
     824:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     828:	e12fff1e 	bx	lr

0000082c <uptime>:
     82c:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     830:	e1a04003 	mov	r4, r3
     834:	e1a03002 	mov	r3, r2
     838:	e1a02001 	mov	r2, r1
     83c:	e1a01000 	mov	r1, r0
     840:	e3a0000e 	mov	r0, #14
     844:	ef000000 	svc	0x00000000
     848:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     84c:	e12fff1e 	bx	lr

00000850 <disproc>:
     850:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     854:	e1a04003 	mov	r4, r3
     858:	e1a03002 	mov	r3, r2
     85c:	e1a02001 	mov	r2, r1
     860:	e1a01000 	mov	r1, r0
     864:	e3a00016 	mov	r0, #22
     868:	ef000000 	svc	0x00000000
     86c:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     870:	e12fff1e 	bx	lr

00000874 <putc>:
     874:	e92d4800 	push	{fp, lr}
     878:	e28db004 	add	fp, sp, #4
     87c:	e24dd008 	sub	sp, sp, #8
     880:	e50b0008 	str	r0, [fp, #-8]
     884:	e1a03001 	mov	r3, r1
     888:	e54b3009 	strb	r3, [fp, #-9]
     88c:	e24b3009 	sub	r3, fp, #9
     890:	e3a02001 	mov	r2, #1
     894:	e1a01003 	mov	r1, r3
     898:	e51b0008 	ldr	r0, [fp, #-8]
     89c:	ebffff5b 	bl	610 <write>
     8a0:	e1a00000 	nop			; (mov r0, r0)
     8a4:	e24bd004 	sub	sp, fp, #4
     8a8:	e8bd8800 	pop	{fp, pc}

000008ac <printint>:
     8ac:	e92d4800 	push	{fp, lr}
     8b0:	e28db004 	add	fp, sp, #4
     8b4:	e24dd030 	sub	sp, sp, #48	; 0x30
     8b8:	e50b0028 	str	r0, [fp, #-40]	; 0xffffffd8
     8bc:	e50b102c 	str	r1, [fp, #-44]	; 0xffffffd4
     8c0:	e50b2030 	str	r2, [fp, #-48]	; 0xffffffd0
     8c4:	e50b3034 	str	r3, [fp, #-52]	; 0xffffffcc
     8c8:	e3a03000 	mov	r3, #0
     8cc:	e50b300c 	str	r3, [fp, #-12]
     8d0:	e51b3034 	ldr	r3, [fp, #-52]	; 0xffffffcc
     8d4:	e3530000 	cmp	r3, #0
     8d8:	0a000008 	beq	900 <printint+0x54>
     8dc:	e51b302c 	ldr	r3, [fp, #-44]	; 0xffffffd4
     8e0:	e3530000 	cmp	r3, #0
     8e4:	aa000005 	bge	900 <printint+0x54>
     8e8:	e3a03001 	mov	r3, #1
     8ec:	e50b300c 	str	r3, [fp, #-12]
     8f0:	e51b302c 	ldr	r3, [fp, #-44]	; 0xffffffd4
     8f4:	e2633000 	rsb	r3, r3, #0
     8f8:	e50b3010 	str	r3, [fp, #-16]
     8fc:	ea000001 	b	908 <printint+0x5c>
     900:	e51b302c 	ldr	r3, [fp, #-44]	; 0xffffffd4
     904:	e50b3010 	str	r3, [fp, #-16]
     908:	e3a03000 	mov	r3, #0
     90c:	e50b3008 	str	r3, [fp, #-8]
     910:	e51b2030 	ldr	r2, [fp, #-48]	; 0xffffffd0
     914:	e51b3010 	ldr	r3, [fp, #-16]
     918:	e1a01002 	mov	r1, r2
     91c:	e1a00003 	mov	r0, r3
     920:	eb0001d5 	bl	107c <__aeabi_uidivmod>
     924:	e1a03001 	mov	r3, r1
     928:	e1a01003 	mov	r1, r3
     92c:	e51b3008 	ldr	r3, [fp, #-8]
     930:	e2832001 	add	r2, r3, #1
     934:	e50b2008 	str	r2, [fp, #-8]
     938:	e59f20a0 	ldr	r2, [pc, #160]	; 9e0 <printint+0x134>
     93c:	e7d22001 	ldrb	r2, [r2, r1]
     940:	e2433004 	sub	r3, r3, #4
     944:	e083300b 	add	r3, r3, fp
     948:	e543201c 	strb	r2, [r3, #-28]	; 0xffffffe4
     94c:	e51b3030 	ldr	r3, [fp, #-48]	; 0xffffffd0
     950:	e1a01003 	mov	r1, r3
     954:	e51b0010 	ldr	r0, [fp, #-16]
     958:	eb00018a 	bl	f88 <__udivsi3>
     95c:	e1a03000 	mov	r3, r0
     960:	e50b3010 	str	r3, [fp, #-16]
     964:	e51b3010 	ldr	r3, [fp, #-16]
     968:	e3530000 	cmp	r3, #0
     96c:	1affffe7 	bne	910 <printint+0x64>
     970:	e51b300c 	ldr	r3, [fp, #-12]
     974:	e3530000 	cmp	r3, #0
     978:	0a00000e 	beq	9b8 <printint+0x10c>
     97c:	e51b3008 	ldr	r3, [fp, #-8]
     980:	e2832001 	add	r2, r3, #1
     984:	e50b2008 	str	r2, [fp, #-8]
     988:	e2433004 	sub	r3, r3, #4
     98c:	e083300b 	add	r3, r3, fp
     990:	e3a0202d 	mov	r2, #45	; 0x2d
     994:	e543201c 	strb	r2, [r3, #-28]	; 0xffffffe4
     998:	ea000006 	b	9b8 <printint+0x10c>
     99c:	e24b2020 	sub	r2, fp, #32
     9a0:	e51b3008 	ldr	r3, [fp, #-8]
     9a4:	e0823003 	add	r3, r2, r3
     9a8:	e5d33000 	ldrb	r3, [r3]
     9ac:	e1a01003 	mov	r1, r3
     9b0:	e51b0028 	ldr	r0, [fp, #-40]	; 0xffffffd8
     9b4:	ebffffae 	bl	874 <putc>
     9b8:	e51b3008 	ldr	r3, [fp, #-8]
     9bc:	e2433001 	sub	r3, r3, #1
     9c0:	e50b3008 	str	r3, [fp, #-8]
     9c4:	e51b3008 	ldr	r3, [fp, #-8]
     9c8:	e3530000 	cmp	r3, #0
     9cc:	aafffff2 	bge	99c <printint+0xf0>
     9d0:	e1a00000 	nop			; (mov r0, r0)
     9d4:	e1a00000 	nop			; (mov r0, r0)
     9d8:	e24bd004 	sub	sp, fp, #4
     9dc:	e8bd8800 	pop	{fp, pc}
     9e0:	000010bc 	.word	0x000010bc

000009e4 <printf>:
     9e4:	e92d000e 	push	{r1, r2, r3}
     9e8:	e92d4800 	push	{fp, lr}
     9ec:	e28db004 	add	fp, sp, #4
     9f0:	e24dd024 	sub	sp, sp, #36	; 0x24
     9f4:	e50b0024 	str	r0, [fp, #-36]	; 0xffffffdc
     9f8:	e3a03000 	mov	r3, #0
     9fc:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
     a00:	e28b3008 	add	r3, fp, #8
     a04:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
     a08:	e3a03000 	mov	r3, #0
     a0c:	e50b3010 	str	r3, [fp, #-16]
     a10:	ea000074 	b	be8 <printf+0x204>
     a14:	e59b2004 	ldr	r2, [fp, #4]
     a18:	e51b3010 	ldr	r3, [fp, #-16]
     a1c:	e0823003 	add	r3, r2, r3
     a20:	e5d33000 	ldrb	r3, [r3]
     a24:	e50b301c 	str	r3, [fp, #-28]	; 0xffffffe4
     a28:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
     a2c:	e3530000 	cmp	r3, #0
     a30:	1a00000b 	bne	a64 <printf+0x80>
     a34:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     a38:	e3530025 	cmp	r3, #37	; 0x25
     a3c:	1a000002 	bne	a4c <printf+0x68>
     a40:	e3a03025 	mov	r3, #37	; 0x25
     a44:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
     a48:	ea000063 	b	bdc <printf+0x1f8>
     a4c:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     a50:	e6ef3073 	uxtb	r3, r3
     a54:	e1a01003 	mov	r1, r3
     a58:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     a5c:	ebffff84 	bl	874 <putc>
     a60:	ea00005d 	b	bdc <printf+0x1f8>
     a64:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
     a68:	e3530025 	cmp	r3, #37	; 0x25
     a6c:	1a00005a 	bne	bdc <printf+0x1f8>
     a70:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     a74:	e3530064 	cmp	r3, #100	; 0x64
     a78:	1a00000a 	bne	aa8 <printf+0xc4>
     a7c:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     a80:	e5933000 	ldr	r3, [r3]
     a84:	e1a01003 	mov	r1, r3
     a88:	e3a03001 	mov	r3, #1
     a8c:	e3a0200a 	mov	r2, #10
     a90:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     a94:	ebffff84 	bl	8ac <printint>
     a98:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     a9c:	e2833004 	add	r3, r3, #4
     aa0:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
     aa4:	ea00004a 	b	bd4 <printf+0x1f0>
     aa8:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     aac:	e3530078 	cmp	r3, #120	; 0x78
     ab0:	0a000002 	beq	ac0 <printf+0xdc>
     ab4:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     ab8:	e3530070 	cmp	r3, #112	; 0x70
     abc:	1a00000a 	bne	aec <printf+0x108>
     ac0:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     ac4:	e5933000 	ldr	r3, [r3]
     ac8:	e1a01003 	mov	r1, r3
     acc:	e3a03000 	mov	r3, #0
     ad0:	e3a02010 	mov	r2, #16
     ad4:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     ad8:	ebffff73 	bl	8ac <printint>
     adc:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     ae0:	e2833004 	add	r3, r3, #4
     ae4:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
     ae8:	ea000039 	b	bd4 <printf+0x1f0>
     aec:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     af0:	e3530073 	cmp	r3, #115	; 0x73
     af4:	1a000018 	bne	b5c <printf+0x178>
     af8:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     afc:	e5933000 	ldr	r3, [r3]
     b00:	e50b300c 	str	r3, [fp, #-12]
     b04:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     b08:	e2833004 	add	r3, r3, #4
     b0c:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
     b10:	e51b300c 	ldr	r3, [fp, #-12]
     b14:	e3530000 	cmp	r3, #0
     b18:	1a00000a 	bne	b48 <printf+0x164>
     b1c:	e59f30f4 	ldr	r3, [pc, #244]	; c18 <printf+0x234>
     b20:	e50b300c 	str	r3, [fp, #-12]
     b24:	ea000007 	b	b48 <printf+0x164>
     b28:	e51b300c 	ldr	r3, [fp, #-12]
     b2c:	e5d33000 	ldrb	r3, [r3]
     b30:	e1a01003 	mov	r1, r3
     b34:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     b38:	ebffff4d 	bl	874 <putc>
     b3c:	e51b300c 	ldr	r3, [fp, #-12]
     b40:	e2833001 	add	r3, r3, #1
     b44:	e50b300c 	str	r3, [fp, #-12]
     b48:	e51b300c 	ldr	r3, [fp, #-12]
     b4c:	e5d33000 	ldrb	r3, [r3]
     b50:	e3530000 	cmp	r3, #0
     b54:	1afffff3 	bne	b28 <printf+0x144>
     b58:	ea00001d 	b	bd4 <printf+0x1f0>
     b5c:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     b60:	e3530063 	cmp	r3, #99	; 0x63
     b64:	1a000009 	bne	b90 <printf+0x1ac>
     b68:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     b6c:	e5933000 	ldr	r3, [r3]
     b70:	e6ef3073 	uxtb	r3, r3
     b74:	e1a01003 	mov	r1, r3
     b78:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     b7c:	ebffff3c 	bl	874 <putc>
     b80:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     b84:	e2833004 	add	r3, r3, #4
     b88:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
     b8c:	ea000010 	b	bd4 <printf+0x1f0>
     b90:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     b94:	e3530025 	cmp	r3, #37	; 0x25
     b98:	1a000005 	bne	bb4 <printf+0x1d0>
     b9c:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     ba0:	e6ef3073 	uxtb	r3, r3
     ba4:	e1a01003 	mov	r1, r3
     ba8:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     bac:	ebffff30 	bl	874 <putc>
     bb0:	ea000007 	b	bd4 <printf+0x1f0>
     bb4:	e3a01025 	mov	r1, #37	; 0x25
     bb8:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     bbc:	ebffff2c 	bl	874 <putc>
     bc0:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     bc4:	e6ef3073 	uxtb	r3, r3
     bc8:	e1a01003 	mov	r1, r3
     bcc:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     bd0:	ebffff27 	bl	874 <putc>
     bd4:	e3a03000 	mov	r3, #0
     bd8:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
     bdc:	e51b3010 	ldr	r3, [fp, #-16]
     be0:	e2833001 	add	r3, r3, #1
     be4:	e50b3010 	str	r3, [fp, #-16]
     be8:	e59b2004 	ldr	r2, [fp, #4]
     bec:	e51b3010 	ldr	r3, [fp, #-16]
     bf0:	e0823003 	add	r3, r2, r3
     bf4:	e5d33000 	ldrb	r3, [r3]
     bf8:	e3530000 	cmp	r3, #0
     bfc:	1affff84 	bne	a14 <printf+0x30>
     c00:	e1a00000 	nop			; (mov r0, r0)
     c04:	e1a00000 	nop			; (mov r0, r0)
     c08:	e24bd004 	sub	sp, fp, #4
     c0c:	e8bd4800 	pop	{fp, lr}
     c10:	e28dd00c 	add	sp, sp, #12
     c14:	e12fff1e 	bx	lr
     c18:	000010b4 	.word	0x000010b4

00000c1c <free>:
     c1c:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     c20:	e28db000 	add	fp, sp, #0
     c24:	e24dd014 	sub	sp, sp, #20
     c28:	e50b0010 	str	r0, [fp, #-16]
     c2c:	e51b3010 	ldr	r3, [fp, #-16]
     c30:	e2433008 	sub	r3, r3, #8
     c34:	e50b300c 	str	r3, [fp, #-12]
     c38:	e59f3154 	ldr	r3, [pc, #340]	; d94 <free+0x178>
     c3c:	e5933000 	ldr	r3, [r3]
     c40:	e50b3008 	str	r3, [fp, #-8]
     c44:	ea000010 	b	c8c <free+0x70>
     c48:	e51b3008 	ldr	r3, [fp, #-8]
     c4c:	e5933000 	ldr	r3, [r3]
     c50:	e51b2008 	ldr	r2, [fp, #-8]
     c54:	e1520003 	cmp	r2, r3
     c58:	3a000008 	bcc	c80 <free+0x64>
     c5c:	e51b200c 	ldr	r2, [fp, #-12]
     c60:	e51b3008 	ldr	r3, [fp, #-8]
     c64:	e1520003 	cmp	r2, r3
     c68:	8a000010 	bhi	cb0 <free+0x94>
     c6c:	e51b3008 	ldr	r3, [fp, #-8]
     c70:	e5933000 	ldr	r3, [r3]
     c74:	e51b200c 	ldr	r2, [fp, #-12]
     c78:	e1520003 	cmp	r2, r3
     c7c:	3a00000b 	bcc	cb0 <free+0x94>
     c80:	e51b3008 	ldr	r3, [fp, #-8]
     c84:	e5933000 	ldr	r3, [r3]
     c88:	e50b3008 	str	r3, [fp, #-8]
     c8c:	e51b200c 	ldr	r2, [fp, #-12]
     c90:	e51b3008 	ldr	r3, [fp, #-8]
     c94:	e1520003 	cmp	r2, r3
     c98:	9affffea 	bls	c48 <free+0x2c>
     c9c:	e51b3008 	ldr	r3, [fp, #-8]
     ca0:	e5933000 	ldr	r3, [r3]
     ca4:	e51b200c 	ldr	r2, [fp, #-12]
     ca8:	e1520003 	cmp	r2, r3
     cac:	2affffe5 	bcs	c48 <free+0x2c>
     cb0:	e51b300c 	ldr	r3, [fp, #-12]
     cb4:	e5933004 	ldr	r3, [r3, #4]
     cb8:	e1a03183 	lsl	r3, r3, #3
     cbc:	e51b200c 	ldr	r2, [fp, #-12]
     cc0:	e0822003 	add	r2, r2, r3
     cc4:	e51b3008 	ldr	r3, [fp, #-8]
     cc8:	e5933000 	ldr	r3, [r3]
     ccc:	e1520003 	cmp	r2, r3
     cd0:	1a00000d 	bne	d0c <free+0xf0>
     cd4:	e51b300c 	ldr	r3, [fp, #-12]
     cd8:	e5932004 	ldr	r2, [r3, #4]
     cdc:	e51b3008 	ldr	r3, [fp, #-8]
     ce0:	e5933000 	ldr	r3, [r3]
     ce4:	e5933004 	ldr	r3, [r3, #4]
     ce8:	e0822003 	add	r2, r2, r3
     cec:	e51b300c 	ldr	r3, [fp, #-12]
     cf0:	e5832004 	str	r2, [r3, #4]
     cf4:	e51b3008 	ldr	r3, [fp, #-8]
     cf8:	e5933000 	ldr	r3, [r3]
     cfc:	e5932000 	ldr	r2, [r3]
     d00:	e51b300c 	ldr	r3, [fp, #-12]
     d04:	e5832000 	str	r2, [r3]
     d08:	ea000003 	b	d1c <free+0x100>
     d0c:	e51b3008 	ldr	r3, [fp, #-8]
     d10:	e5932000 	ldr	r2, [r3]
     d14:	e51b300c 	ldr	r3, [fp, #-12]
     d18:	e5832000 	str	r2, [r3]
     d1c:	e51b3008 	ldr	r3, [fp, #-8]
     d20:	e5933004 	ldr	r3, [r3, #4]
     d24:	e1a03183 	lsl	r3, r3, #3
     d28:	e51b2008 	ldr	r2, [fp, #-8]
     d2c:	e0823003 	add	r3, r2, r3
     d30:	e51b200c 	ldr	r2, [fp, #-12]
     d34:	e1520003 	cmp	r2, r3
     d38:	1a00000b 	bne	d6c <free+0x150>
     d3c:	e51b3008 	ldr	r3, [fp, #-8]
     d40:	e5932004 	ldr	r2, [r3, #4]
     d44:	e51b300c 	ldr	r3, [fp, #-12]
     d48:	e5933004 	ldr	r3, [r3, #4]
     d4c:	e0822003 	add	r2, r2, r3
     d50:	e51b3008 	ldr	r3, [fp, #-8]
     d54:	e5832004 	str	r2, [r3, #4]
     d58:	e51b300c 	ldr	r3, [fp, #-12]
     d5c:	e5932000 	ldr	r2, [r3]
     d60:	e51b3008 	ldr	r3, [fp, #-8]
     d64:	e5832000 	str	r2, [r3]
     d68:	ea000002 	b	d78 <free+0x15c>
     d6c:	e51b3008 	ldr	r3, [fp, #-8]
     d70:	e51b200c 	ldr	r2, [fp, #-12]
     d74:	e5832000 	str	r2, [r3]
     d78:	e59f2014 	ldr	r2, [pc, #20]	; d94 <free+0x178>
     d7c:	e51b3008 	ldr	r3, [fp, #-8]
     d80:	e5823000 	str	r3, [r2]
     d84:	e1a00000 	nop			; (mov r0, r0)
     d88:	e28bd000 	add	sp, fp, #0
     d8c:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     d90:	e12fff1e 	bx	lr
     d94:	000010d8 	.word	0x000010d8

00000d98 <morecore>:
     d98:	e92d4800 	push	{fp, lr}
     d9c:	e28db004 	add	fp, sp, #4
     da0:	e24dd010 	sub	sp, sp, #16
     da4:	e50b0010 	str	r0, [fp, #-16]
     da8:	e51b3010 	ldr	r3, [fp, #-16]
     dac:	e3530a01 	cmp	r3, #4096	; 0x1000
     db0:	2a000001 	bcs	dbc <morecore+0x24>
     db4:	e3a03a01 	mov	r3, #4096	; 0x1000
     db8:	e50b3010 	str	r3, [fp, #-16]
     dbc:	e51b3010 	ldr	r3, [fp, #-16]
     dc0:	e1a03183 	lsl	r3, r3, #3
     dc4:	e1a00003 	mov	r0, r3
     dc8:	ebfffe85 	bl	7e4 <sbrk>
     dcc:	e50b0008 	str	r0, [fp, #-8]
     dd0:	e51b3008 	ldr	r3, [fp, #-8]
     dd4:	e3730001 	cmn	r3, #1
     dd8:	1a000001 	bne	de4 <morecore+0x4c>
     ddc:	e3a03000 	mov	r3, #0
     de0:	ea00000a 	b	e10 <morecore+0x78>
     de4:	e51b3008 	ldr	r3, [fp, #-8]
     de8:	e50b300c 	str	r3, [fp, #-12]
     dec:	e51b300c 	ldr	r3, [fp, #-12]
     df0:	e51b2010 	ldr	r2, [fp, #-16]
     df4:	e5832004 	str	r2, [r3, #4]
     df8:	e51b300c 	ldr	r3, [fp, #-12]
     dfc:	e2833008 	add	r3, r3, #8
     e00:	e1a00003 	mov	r0, r3
     e04:	ebffff84 	bl	c1c <free>
     e08:	e59f300c 	ldr	r3, [pc, #12]	; e1c <morecore+0x84>
     e0c:	e5933000 	ldr	r3, [r3]
     e10:	e1a00003 	mov	r0, r3
     e14:	e24bd004 	sub	sp, fp, #4
     e18:	e8bd8800 	pop	{fp, pc}
     e1c:	000010d8 	.word	0x000010d8

00000e20 <malloc>:
     e20:	e92d4800 	push	{fp, lr}
     e24:	e28db004 	add	fp, sp, #4
     e28:	e24dd018 	sub	sp, sp, #24
     e2c:	e50b0018 	str	r0, [fp, #-24]	; 0xffffffe8
     e30:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     e34:	e2833007 	add	r3, r3, #7
     e38:	e1a031a3 	lsr	r3, r3, #3
     e3c:	e2833001 	add	r3, r3, #1
     e40:	e50b3010 	str	r3, [fp, #-16]
     e44:	e59f3134 	ldr	r3, [pc, #308]	; f80 <malloc+0x160>
     e48:	e5933000 	ldr	r3, [r3]
     e4c:	e50b300c 	str	r3, [fp, #-12]
     e50:	e51b300c 	ldr	r3, [fp, #-12]
     e54:	e3530000 	cmp	r3, #0
     e58:	1a00000b 	bne	e8c <malloc+0x6c>
     e5c:	e59f3120 	ldr	r3, [pc, #288]	; f84 <malloc+0x164>
     e60:	e50b300c 	str	r3, [fp, #-12]
     e64:	e59f2114 	ldr	r2, [pc, #276]	; f80 <malloc+0x160>
     e68:	e51b300c 	ldr	r3, [fp, #-12]
     e6c:	e5823000 	str	r3, [r2]
     e70:	e59f3108 	ldr	r3, [pc, #264]	; f80 <malloc+0x160>
     e74:	e5933000 	ldr	r3, [r3]
     e78:	e59f2104 	ldr	r2, [pc, #260]	; f84 <malloc+0x164>
     e7c:	e5823000 	str	r3, [r2]
     e80:	e59f30fc 	ldr	r3, [pc, #252]	; f84 <malloc+0x164>
     e84:	e3a02000 	mov	r2, #0
     e88:	e5832004 	str	r2, [r3, #4]
     e8c:	e51b300c 	ldr	r3, [fp, #-12]
     e90:	e5933000 	ldr	r3, [r3]
     e94:	e50b3008 	str	r3, [fp, #-8]
     e98:	e51b3008 	ldr	r3, [fp, #-8]
     e9c:	e5933004 	ldr	r3, [r3, #4]
     ea0:	e51b2010 	ldr	r2, [fp, #-16]
     ea4:	e1520003 	cmp	r2, r3
     ea8:	8a00001e 	bhi	f28 <malloc+0x108>
     eac:	e51b3008 	ldr	r3, [fp, #-8]
     eb0:	e5933004 	ldr	r3, [r3, #4]
     eb4:	e51b2010 	ldr	r2, [fp, #-16]
     eb8:	e1520003 	cmp	r2, r3
     ebc:	1a000004 	bne	ed4 <malloc+0xb4>
     ec0:	e51b3008 	ldr	r3, [fp, #-8]
     ec4:	e5932000 	ldr	r2, [r3]
     ec8:	e51b300c 	ldr	r3, [fp, #-12]
     ecc:	e5832000 	str	r2, [r3]
     ed0:	ea00000e 	b	f10 <malloc+0xf0>
     ed4:	e51b3008 	ldr	r3, [fp, #-8]
     ed8:	e5932004 	ldr	r2, [r3, #4]
     edc:	e51b3010 	ldr	r3, [fp, #-16]
     ee0:	e0422003 	sub	r2, r2, r3
     ee4:	e51b3008 	ldr	r3, [fp, #-8]
     ee8:	e5832004 	str	r2, [r3, #4]
     eec:	e51b3008 	ldr	r3, [fp, #-8]
     ef0:	e5933004 	ldr	r3, [r3, #4]
     ef4:	e1a03183 	lsl	r3, r3, #3
     ef8:	e51b2008 	ldr	r2, [fp, #-8]
     efc:	e0823003 	add	r3, r2, r3
     f00:	e50b3008 	str	r3, [fp, #-8]
     f04:	e51b3008 	ldr	r3, [fp, #-8]
     f08:	e51b2010 	ldr	r2, [fp, #-16]
     f0c:	e5832004 	str	r2, [r3, #4]
     f10:	e59f2068 	ldr	r2, [pc, #104]	; f80 <malloc+0x160>
     f14:	e51b300c 	ldr	r3, [fp, #-12]
     f18:	e5823000 	str	r3, [r2]
     f1c:	e51b3008 	ldr	r3, [fp, #-8]
     f20:	e2833008 	add	r3, r3, #8
     f24:	ea000012 	b	f74 <malloc+0x154>
     f28:	e59f3050 	ldr	r3, [pc, #80]	; f80 <malloc+0x160>
     f2c:	e5933000 	ldr	r3, [r3]
     f30:	e51b2008 	ldr	r2, [fp, #-8]
     f34:	e1520003 	cmp	r2, r3
     f38:	1a000007 	bne	f5c <malloc+0x13c>
     f3c:	e51b0010 	ldr	r0, [fp, #-16]
     f40:	ebffff94 	bl	d98 <morecore>
     f44:	e50b0008 	str	r0, [fp, #-8]
     f48:	e51b3008 	ldr	r3, [fp, #-8]
     f4c:	e3530000 	cmp	r3, #0
     f50:	1a000001 	bne	f5c <malloc+0x13c>
     f54:	e3a03000 	mov	r3, #0
     f58:	ea000005 	b	f74 <malloc+0x154>
     f5c:	e51b3008 	ldr	r3, [fp, #-8]
     f60:	e50b300c 	str	r3, [fp, #-12]
     f64:	e51b3008 	ldr	r3, [fp, #-8]
     f68:	e5933000 	ldr	r3, [r3]
     f6c:	e50b3008 	str	r3, [fp, #-8]
     f70:	eaffffc8 	b	e98 <malloc+0x78>
     f74:	e1a00003 	mov	r0, r3
     f78:	e24bd004 	sub	sp, fp, #4
     f7c:	e8bd8800 	pop	{fp, pc}
     f80:	000010d8 	.word	0x000010d8
     f84:	000010d0 	.word	0x000010d0

00000f88 <__udivsi3>:
     f88:	e2512001 	subs	r2, r1, #1
     f8c:	012fff1e 	bxeq	lr
     f90:	3a000036 	bcc	1070 <__udivsi3+0xe8>
     f94:	e1500001 	cmp	r0, r1
     f98:	9a000022 	bls	1028 <__udivsi3+0xa0>
     f9c:	e1110002 	tst	r1, r2
     fa0:	0a000023 	beq	1034 <__udivsi3+0xac>
     fa4:	e311020e 	tst	r1, #-536870912	; 0xe0000000
     fa8:	01a01181 	lsleq	r1, r1, #3
     fac:	03a03008 	moveq	r3, #8
     fb0:	13a03001 	movne	r3, #1
     fb4:	e3510201 	cmp	r1, #268435456	; 0x10000000
     fb8:	31510000 	cmpcc	r1, r0
     fbc:	31a01201 	lslcc	r1, r1, #4
     fc0:	31a03203 	lslcc	r3, r3, #4
     fc4:	3afffffa 	bcc	fb4 <__udivsi3+0x2c>
     fc8:	e3510102 	cmp	r1, #-2147483648	; 0x80000000
     fcc:	31510000 	cmpcc	r1, r0
     fd0:	31a01081 	lslcc	r1, r1, #1
     fd4:	31a03083 	lslcc	r3, r3, #1
     fd8:	3afffffa 	bcc	fc8 <__udivsi3+0x40>
     fdc:	e3a02000 	mov	r2, #0
     fe0:	e1500001 	cmp	r0, r1
     fe4:	20400001 	subcs	r0, r0, r1
     fe8:	21822003 	orrcs	r2, r2, r3
     fec:	e15000a1 	cmp	r0, r1, lsr #1
     ff0:	204000a1 	subcs	r0, r0, r1, lsr #1
     ff4:	218220a3 	orrcs	r2, r2, r3, lsr #1
     ff8:	e1500121 	cmp	r0, r1, lsr #2
     ffc:	20400121 	subcs	r0, r0, r1, lsr #2
    1000:	21822123 	orrcs	r2, r2, r3, lsr #2
    1004:	e15001a1 	cmp	r0, r1, lsr #3
    1008:	204001a1 	subcs	r0, r0, r1, lsr #3
    100c:	218221a3 	orrcs	r2, r2, r3, lsr #3
    1010:	e3500000 	cmp	r0, #0
    1014:	11b03223 	lsrsne	r3, r3, #4
    1018:	11a01221 	lsrne	r1, r1, #4
    101c:	1affffef 	bne	fe0 <__udivsi3+0x58>
    1020:	e1a00002 	mov	r0, r2
    1024:	e12fff1e 	bx	lr
    1028:	03a00001 	moveq	r0, #1
    102c:	13a00000 	movne	r0, #0
    1030:	e12fff1e 	bx	lr
    1034:	e3510801 	cmp	r1, #65536	; 0x10000
    1038:	21a01821 	lsrcs	r1, r1, #16
    103c:	23a02010 	movcs	r2, #16
    1040:	33a02000 	movcc	r2, #0
    1044:	e3510c01 	cmp	r1, #256	; 0x100
    1048:	21a01421 	lsrcs	r1, r1, #8
    104c:	22822008 	addcs	r2, r2, #8
    1050:	e3510010 	cmp	r1, #16
    1054:	21a01221 	lsrcs	r1, r1, #4
    1058:	22822004 	addcs	r2, r2, #4
    105c:	e3510004 	cmp	r1, #4
    1060:	82822003 	addhi	r2, r2, #3
    1064:	908220a1 	addls	r2, r2, r1, lsr #1
    1068:	e1a00230 	lsr	r0, r0, r2
    106c:	e12fff1e 	bx	lr
    1070:	e3500000 	cmp	r0, #0
    1074:	13e00000 	mvnne	r0, #0
    1078:	ea000007 	b	109c <__aeabi_idiv0>

0000107c <__aeabi_uidivmod>:
    107c:	e3510000 	cmp	r1, #0
    1080:	0afffffa 	beq	1070 <__udivsi3+0xe8>
    1084:	e92d4003 	push	{r0, r1, lr}
    1088:	ebffffbe 	bl	f88 <__udivsi3>
    108c:	e8bd4006 	pop	{r1, r2, lr}
    1090:	e0030092 	mul	r3, r2, r0
    1094:	e0411003 	sub	r1, r1, r3
    1098:	e12fff1e 	bx	lr

0000109c <__aeabi_idiv0>:
    109c:	e12fff1e 	bx	lr
