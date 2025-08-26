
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
      20:	e59f1010 	ldr	r1, [pc, #16]	@ 38 <main+0x38>
      24:	e3a00002 	mov	r0, #2
      28:	eb00025b 	bl	99c <printf>
      2c:	eb000141 	bl	538 <exit>
      30:	eb0001f4 	bl	808 <disproc>
      34:	eb00013f 	bl	538 <exit>
      38:	00001058 	.word	0x00001058

0000003c <strcpy>:
      3c:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
      40:	e28db000 	add	fp, sp, #0
      44:	e24dd014 	sub	sp, sp, #20
      48:	e50b0010 	str	r0, [fp, #-16]
      4c:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
      50:	e51b3010 	ldr	r3, [fp, #-16]
      54:	e50b3008 	str	r3, [fp, #-8]
      58:	e1a00000 	nop			@ (mov r0, r0)
      5c:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
      60:	e2823001 	add	r3, r2, #1
      64:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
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
      94:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
      98:	e12fff1e 	bx	lr

0000009c <strcmp>:
      9c:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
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
     114:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     118:	e12fff1e 	bx	lr

0000011c <strlen>:
     11c:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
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
     168:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     16c:	e12fff1e 	bx	lr

00000170 <memset>:
     170:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     174:	e28db000 	add	fp, sp, #0
     178:	e24dd024 	sub	sp, sp, #36	@ 0x24
     17c:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
     180:	e50b101c 	str	r1, [fp, #-28]	@ 0xffffffe4
     184:	e50b2020 	str	r2, [fp, #-32]	@ 0xffffffe0
     188:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     18c:	e50b3008 	str	r3, [fp, #-8]
     190:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     194:	e54b300d 	strb	r3, [fp, #-13]
     198:	e55b200d 	ldrb	r2, [fp, #-13]
     19c:	e1a03002 	mov	r3, r2
     1a0:	e1a03403 	lsl	r3, r3, #8
     1a4:	e0833002 	add	r3, r3, r2
     1a8:	e1a03803 	lsl	r3, r3, #16
     1ac:	e1a02003 	mov	r2, r3
     1b0:	e55b300d 	ldrb	r3, [fp, #-13]
     1b4:	e1a03403 	lsl	r3, r3, #8
     1b8:	e1822003 	orr	r2, r2, r3
     1bc:	e55b300d 	ldrb	r3, [fp, #-13]
     1c0:	e1823003 	orr	r3, r2, r3
     1c4:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     1c8:	ea000008 	b	1f0 <memset+0x80>
     1cc:	e51b3008 	ldr	r3, [fp, #-8]
     1d0:	e55b200d 	ldrb	r2, [fp, #-13]
     1d4:	e5c32000 	strb	r2, [r3]
     1d8:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     1dc:	e2433001 	sub	r3, r3, #1
     1e0:	e50b3020 	str	r3, [fp, #-32]	@ 0xffffffe0
     1e4:	e51b3008 	ldr	r3, [fp, #-8]
     1e8:	e2833001 	add	r3, r3, #1
     1ec:	e50b3008 	str	r3, [fp, #-8]
     1f0:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     1f4:	e3530000 	cmp	r3, #0
     1f8:	0a000003 	beq	20c <memset+0x9c>
     1fc:	e51b3008 	ldr	r3, [fp, #-8]
     200:	e2033003 	and	r3, r3, #3
     204:	e3530000 	cmp	r3, #0
     208:	1affffef 	bne	1cc <memset+0x5c>
     20c:	e51b3008 	ldr	r3, [fp, #-8]
     210:	e50b300c 	str	r3, [fp, #-12]
     214:	ea000008 	b	23c <memset+0xcc>
     218:	e51b300c 	ldr	r3, [fp, #-12]
     21c:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
     220:	e5832000 	str	r2, [r3]
     224:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     228:	e2433004 	sub	r3, r3, #4
     22c:	e50b3020 	str	r3, [fp, #-32]	@ 0xffffffe0
     230:	e51b300c 	ldr	r3, [fp, #-12]
     234:	e2833004 	add	r3, r3, #4
     238:	e50b300c 	str	r3, [fp, #-12]
     23c:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     240:	e3530003 	cmp	r3, #3
     244:	8afffff3 	bhi	218 <memset+0xa8>
     248:	e51b300c 	ldr	r3, [fp, #-12]
     24c:	e50b3008 	str	r3, [fp, #-8]
     250:	ea000008 	b	278 <memset+0x108>
     254:	e51b3008 	ldr	r3, [fp, #-8]
     258:	e55b200d 	ldrb	r2, [fp, #-13]
     25c:	e5c32000 	strb	r2, [r3]
     260:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     264:	e2433001 	sub	r3, r3, #1
     268:	e50b3020 	str	r3, [fp, #-32]	@ 0xffffffe0
     26c:	e51b3008 	ldr	r3, [fp, #-8]
     270:	e2833001 	add	r3, r3, #1
     274:	e50b3008 	str	r3, [fp, #-8]
     278:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     27c:	e3530000 	cmp	r3, #0
     280:	1afffff3 	bne	254 <memset+0xe4>
     284:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     288:	e1a00003 	mov	r0, r3
     28c:	e28bd000 	add	sp, fp, #0
     290:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     294:	e12fff1e 	bx	lr

00000298 <strchr>:
     298:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     29c:	e28db000 	add	fp, sp, #0
     2a0:	e24dd00c 	sub	sp, sp, #12
     2a4:	e50b0008 	str	r0, [fp, #-8]
     2a8:	e1a03001 	mov	r3, r1
     2ac:	e54b3009 	strb	r3, [fp, #-9]
     2b0:	ea000009 	b	2dc <strchr+0x44>
     2b4:	e51b3008 	ldr	r3, [fp, #-8]
     2b8:	e5d33000 	ldrb	r3, [r3]
     2bc:	e55b2009 	ldrb	r2, [fp, #-9]
     2c0:	e1520003 	cmp	r2, r3
     2c4:	1a000001 	bne	2d0 <strchr+0x38>
     2c8:	e51b3008 	ldr	r3, [fp, #-8]
     2cc:	ea000007 	b	2f0 <strchr+0x58>
     2d0:	e51b3008 	ldr	r3, [fp, #-8]
     2d4:	e2833001 	add	r3, r3, #1
     2d8:	e50b3008 	str	r3, [fp, #-8]
     2dc:	e51b3008 	ldr	r3, [fp, #-8]
     2e0:	e5d33000 	ldrb	r3, [r3]
     2e4:	e3530000 	cmp	r3, #0
     2e8:	1afffff1 	bne	2b4 <strchr+0x1c>
     2ec:	e3a03000 	mov	r3, #0
     2f0:	e1a00003 	mov	r0, r3
     2f4:	e28bd000 	add	sp, fp, #0
     2f8:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     2fc:	e12fff1e 	bx	lr

00000300 <gets>:
     300:	e92d4800 	push	{fp, lr}
     304:	e28db004 	add	fp, sp, #4
     308:	e24dd018 	sub	sp, sp, #24
     30c:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
     310:	e50b101c 	str	r1, [fp, #-28]	@ 0xffffffe4
     314:	e3a03000 	mov	r3, #0
     318:	e50b3008 	str	r3, [fp, #-8]
     31c:	ea000016 	b	37c <gets+0x7c>
     320:	e24b300d 	sub	r3, fp, #13
     324:	e3a02001 	mov	r2, #1
     328:	e1a01003 	mov	r1, r3
     32c:	e3a00000 	mov	r0, #0
     330:	eb00009b 	bl	5a4 <read>
     334:	e50b000c 	str	r0, [fp, #-12]
     338:	e51b300c 	ldr	r3, [fp, #-12]
     33c:	e3530000 	cmp	r3, #0
     340:	da000013 	ble	394 <gets+0x94>
     344:	e51b3008 	ldr	r3, [fp, #-8]
     348:	e2832001 	add	r2, r3, #1
     34c:	e50b2008 	str	r2, [fp, #-8]
     350:	e1a02003 	mov	r2, r3
     354:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     358:	e0833002 	add	r3, r3, r2
     35c:	e55b200d 	ldrb	r2, [fp, #-13]
     360:	e5c32000 	strb	r2, [r3]
     364:	e55b300d 	ldrb	r3, [fp, #-13]
     368:	e353000a 	cmp	r3, #10
     36c:	0a000009 	beq	398 <gets+0x98>
     370:	e55b300d 	ldrb	r3, [fp, #-13]
     374:	e353000d 	cmp	r3, #13
     378:	0a000006 	beq	398 <gets+0x98>
     37c:	e51b3008 	ldr	r3, [fp, #-8]
     380:	e2833001 	add	r3, r3, #1
     384:	e51b201c 	ldr	r2, [fp, #-28]	@ 0xffffffe4
     388:	e1520003 	cmp	r2, r3
     38c:	caffffe3 	bgt	320 <gets+0x20>
     390:	ea000000 	b	398 <gets+0x98>
     394:	e1a00000 	nop			@ (mov r0, r0)
     398:	e51b3008 	ldr	r3, [fp, #-8]
     39c:	e51b2018 	ldr	r2, [fp, #-24]	@ 0xffffffe8
     3a0:	e0823003 	add	r3, r2, r3
     3a4:	e3a02000 	mov	r2, #0
     3a8:	e5c32000 	strb	r2, [r3]
     3ac:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     3b0:	e1a00003 	mov	r0, r3
     3b4:	e24bd004 	sub	sp, fp, #4
     3b8:	e8bd8800 	pop	{fp, pc}

000003bc <stat>:
     3bc:	e92d4800 	push	{fp, lr}
     3c0:	e28db004 	add	fp, sp, #4
     3c4:	e24dd010 	sub	sp, sp, #16
     3c8:	e50b0010 	str	r0, [fp, #-16]
     3cc:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
     3d0:	e3a01000 	mov	r1, #0
     3d4:	e51b0010 	ldr	r0, [fp, #-16]
     3d8:	eb00009e 	bl	658 <open>
     3dc:	e50b0008 	str	r0, [fp, #-8]
     3e0:	e51b3008 	ldr	r3, [fp, #-8]
     3e4:	e3530000 	cmp	r3, #0
     3e8:	aa000001 	bge	3f4 <stat+0x38>
     3ec:	e3e03000 	mvn	r3, #0
     3f0:	ea000006 	b	410 <stat+0x54>
     3f4:	e51b1014 	ldr	r1, [fp, #-20]	@ 0xffffffec
     3f8:	e51b0008 	ldr	r0, [fp, #-8]
     3fc:	eb0000b0 	bl	6c4 <fstat>
     400:	e50b000c 	str	r0, [fp, #-12]
     404:	e51b0008 	ldr	r0, [fp, #-8]
     408:	eb000077 	bl	5ec <close>
     40c:	e51b300c 	ldr	r3, [fp, #-12]
     410:	e1a00003 	mov	r0, r3
     414:	e24bd004 	sub	sp, fp, #4
     418:	e8bd8800 	pop	{fp, pc}

0000041c <atoi>:
     41c:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     420:	e28db000 	add	fp, sp, #0
     424:	e24dd014 	sub	sp, sp, #20
     428:	e50b0010 	str	r0, [fp, #-16]
     42c:	e3a03000 	mov	r3, #0
     430:	e50b3008 	str	r3, [fp, #-8]
     434:	ea00000c 	b	46c <atoi+0x50>
     438:	e51b2008 	ldr	r2, [fp, #-8]
     43c:	e1a03002 	mov	r3, r2
     440:	e1a03103 	lsl	r3, r3, #2
     444:	e0833002 	add	r3, r3, r2
     448:	e1a03083 	lsl	r3, r3, #1
     44c:	e1a01003 	mov	r1, r3
     450:	e51b3010 	ldr	r3, [fp, #-16]
     454:	e2832001 	add	r2, r3, #1
     458:	e50b2010 	str	r2, [fp, #-16]
     45c:	e5d33000 	ldrb	r3, [r3]
     460:	e0813003 	add	r3, r1, r3
     464:	e2433030 	sub	r3, r3, #48	@ 0x30
     468:	e50b3008 	str	r3, [fp, #-8]
     46c:	e51b3010 	ldr	r3, [fp, #-16]
     470:	e5d33000 	ldrb	r3, [r3]
     474:	e353002f 	cmp	r3, #47	@ 0x2f
     478:	9a000003 	bls	48c <atoi+0x70>
     47c:	e51b3010 	ldr	r3, [fp, #-16]
     480:	e5d33000 	ldrb	r3, [r3]
     484:	e3530039 	cmp	r3, #57	@ 0x39
     488:	9affffea 	bls	438 <atoi+0x1c>
     48c:	e51b3008 	ldr	r3, [fp, #-8]
     490:	e1a00003 	mov	r0, r3
     494:	e28bd000 	add	sp, fp, #0
     498:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     49c:	e12fff1e 	bx	lr

000004a0 <memmove>:
     4a0:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     4a4:	e28db000 	add	fp, sp, #0
     4a8:	e24dd01c 	sub	sp, sp, #28
     4ac:	e50b0010 	str	r0, [fp, #-16]
     4b0:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
     4b4:	e50b2018 	str	r2, [fp, #-24]	@ 0xffffffe8
     4b8:	e51b3010 	ldr	r3, [fp, #-16]
     4bc:	e50b3008 	str	r3, [fp, #-8]
     4c0:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
     4c4:	e50b300c 	str	r3, [fp, #-12]
     4c8:	ea000007 	b	4ec <memmove+0x4c>
     4cc:	e51b200c 	ldr	r2, [fp, #-12]
     4d0:	e2823001 	add	r3, r2, #1
     4d4:	e50b300c 	str	r3, [fp, #-12]
     4d8:	e51b3008 	ldr	r3, [fp, #-8]
     4dc:	e2831001 	add	r1, r3, #1
     4e0:	e50b1008 	str	r1, [fp, #-8]
     4e4:	e5d22000 	ldrb	r2, [r2]
     4e8:	e5c32000 	strb	r2, [r3]
     4ec:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     4f0:	e2432001 	sub	r2, r3, #1
     4f4:	e50b2018 	str	r2, [fp, #-24]	@ 0xffffffe8
     4f8:	e3530000 	cmp	r3, #0
     4fc:	cafffff2 	bgt	4cc <memmove+0x2c>
     500:	e51b3010 	ldr	r3, [fp, #-16]
     504:	e1a00003 	mov	r0, r3
     508:	e28bd000 	add	sp, fp, #0
     50c:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     510:	e12fff1e 	bx	lr

00000514 <fork>:
     514:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     518:	e1a04003 	mov	r4, r3
     51c:	e1a03002 	mov	r3, r2
     520:	e1a02001 	mov	r2, r1
     524:	e1a01000 	mov	r1, r0
     528:	e3a00001 	mov	r0, #1
     52c:	ef000000 	svc	0x00000000
     530:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     534:	e12fff1e 	bx	lr

00000538 <exit>:
     538:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     53c:	e1a04003 	mov	r4, r3
     540:	e1a03002 	mov	r3, r2
     544:	e1a02001 	mov	r2, r1
     548:	e1a01000 	mov	r1, r0
     54c:	e3a00002 	mov	r0, #2
     550:	ef000000 	svc	0x00000000
     554:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     558:	e12fff1e 	bx	lr

0000055c <wait>:
     55c:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     560:	e1a04003 	mov	r4, r3
     564:	e1a03002 	mov	r3, r2
     568:	e1a02001 	mov	r2, r1
     56c:	e1a01000 	mov	r1, r0
     570:	e3a00003 	mov	r0, #3
     574:	ef000000 	svc	0x00000000
     578:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     57c:	e12fff1e 	bx	lr

00000580 <pipe>:
     580:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     584:	e1a04003 	mov	r4, r3
     588:	e1a03002 	mov	r3, r2
     58c:	e1a02001 	mov	r2, r1
     590:	e1a01000 	mov	r1, r0
     594:	e3a00004 	mov	r0, #4
     598:	ef000000 	svc	0x00000000
     59c:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     5a0:	e12fff1e 	bx	lr

000005a4 <read>:
     5a4:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     5a8:	e1a04003 	mov	r4, r3
     5ac:	e1a03002 	mov	r3, r2
     5b0:	e1a02001 	mov	r2, r1
     5b4:	e1a01000 	mov	r1, r0
     5b8:	e3a00005 	mov	r0, #5
     5bc:	ef000000 	svc	0x00000000
     5c0:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     5c4:	e12fff1e 	bx	lr

000005c8 <write>:
     5c8:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     5cc:	e1a04003 	mov	r4, r3
     5d0:	e1a03002 	mov	r3, r2
     5d4:	e1a02001 	mov	r2, r1
     5d8:	e1a01000 	mov	r1, r0
     5dc:	e3a00010 	mov	r0, #16
     5e0:	ef000000 	svc	0x00000000
     5e4:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     5e8:	e12fff1e 	bx	lr

000005ec <close>:
     5ec:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     5f0:	e1a04003 	mov	r4, r3
     5f4:	e1a03002 	mov	r3, r2
     5f8:	e1a02001 	mov	r2, r1
     5fc:	e1a01000 	mov	r1, r0
     600:	e3a00015 	mov	r0, #21
     604:	ef000000 	svc	0x00000000
     608:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     60c:	e12fff1e 	bx	lr

00000610 <kill>:
     610:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     614:	e1a04003 	mov	r4, r3
     618:	e1a03002 	mov	r3, r2
     61c:	e1a02001 	mov	r2, r1
     620:	e1a01000 	mov	r1, r0
     624:	e3a00006 	mov	r0, #6
     628:	ef000000 	svc	0x00000000
     62c:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     630:	e12fff1e 	bx	lr

00000634 <exec>:
     634:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     638:	e1a04003 	mov	r4, r3
     63c:	e1a03002 	mov	r3, r2
     640:	e1a02001 	mov	r2, r1
     644:	e1a01000 	mov	r1, r0
     648:	e3a00007 	mov	r0, #7
     64c:	ef000000 	svc	0x00000000
     650:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     654:	e12fff1e 	bx	lr

00000658 <open>:
     658:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     65c:	e1a04003 	mov	r4, r3
     660:	e1a03002 	mov	r3, r2
     664:	e1a02001 	mov	r2, r1
     668:	e1a01000 	mov	r1, r0
     66c:	e3a0000f 	mov	r0, #15
     670:	ef000000 	svc	0x00000000
     674:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     678:	e12fff1e 	bx	lr

0000067c <mknod>:
     67c:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     680:	e1a04003 	mov	r4, r3
     684:	e1a03002 	mov	r3, r2
     688:	e1a02001 	mov	r2, r1
     68c:	e1a01000 	mov	r1, r0
     690:	e3a00011 	mov	r0, #17
     694:	ef000000 	svc	0x00000000
     698:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     69c:	e12fff1e 	bx	lr

000006a0 <unlink>:
     6a0:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     6a4:	e1a04003 	mov	r4, r3
     6a8:	e1a03002 	mov	r3, r2
     6ac:	e1a02001 	mov	r2, r1
     6b0:	e1a01000 	mov	r1, r0
     6b4:	e3a00012 	mov	r0, #18
     6b8:	ef000000 	svc	0x00000000
     6bc:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     6c0:	e12fff1e 	bx	lr

000006c4 <fstat>:
     6c4:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     6c8:	e1a04003 	mov	r4, r3
     6cc:	e1a03002 	mov	r3, r2
     6d0:	e1a02001 	mov	r2, r1
     6d4:	e1a01000 	mov	r1, r0
     6d8:	e3a00008 	mov	r0, #8
     6dc:	ef000000 	svc	0x00000000
     6e0:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     6e4:	e12fff1e 	bx	lr

000006e8 <link>:
     6e8:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     6ec:	e1a04003 	mov	r4, r3
     6f0:	e1a03002 	mov	r3, r2
     6f4:	e1a02001 	mov	r2, r1
     6f8:	e1a01000 	mov	r1, r0
     6fc:	e3a00013 	mov	r0, #19
     700:	ef000000 	svc	0x00000000
     704:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     708:	e12fff1e 	bx	lr

0000070c <mkdir>:
     70c:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     710:	e1a04003 	mov	r4, r3
     714:	e1a03002 	mov	r3, r2
     718:	e1a02001 	mov	r2, r1
     71c:	e1a01000 	mov	r1, r0
     720:	e3a00014 	mov	r0, #20
     724:	ef000000 	svc	0x00000000
     728:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     72c:	e12fff1e 	bx	lr

00000730 <chdir>:
     730:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     734:	e1a04003 	mov	r4, r3
     738:	e1a03002 	mov	r3, r2
     73c:	e1a02001 	mov	r2, r1
     740:	e1a01000 	mov	r1, r0
     744:	e3a00009 	mov	r0, #9
     748:	ef000000 	svc	0x00000000
     74c:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     750:	e12fff1e 	bx	lr

00000754 <dup>:
     754:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     758:	e1a04003 	mov	r4, r3
     75c:	e1a03002 	mov	r3, r2
     760:	e1a02001 	mov	r2, r1
     764:	e1a01000 	mov	r1, r0
     768:	e3a0000a 	mov	r0, #10
     76c:	ef000000 	svc	0x00000000
     770:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     774:	e12fff1e 	bx	lr

00000778 <getpid>:
     778:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     77c:	e1a04003 	mov	r4, r3
     780:	e1a03002 	mov	r3, r2
     784:	e1a02001 	mov	r2, r1
     788:	e1a01000 	mov	r1, r0
     78c:	e3a0000b 	mov	r0, #11
     790:	ef000000 	svc	0x00000000
     794:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     798:	e12fff1e 	bx	lr

0000079c <sbrk>:
     79c:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     7a0:	e1a04003 	mov	r4, r3
     7a4:	e1a03002 	mov	r3, r2
     7a8:	e1a02001 	mov	r2, r1
     7ac:	e1a01000 	mov	r1, r0
     7b0:	e3a0000c 	mov	r0, #12
     7b4:	ef000000 	svc	0x00000000
     7b8:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     7bc:	e12fff1e 	bx	lr

000007c0 <sleep>:
     7c0:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     7c4:	e1a04003 	mov	r4, r3
     7c8:	e1a03002 	mov	r3, r2
     7cc:	e1a02001 	mov	r2, r1
     7d0:	e1a01000 	mov	r1, r0
     7d4:	e3a0000d 	mov	r0, #13
     7d8:	ef000000 	svc	0x00000000
     7dc:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     7e0:	e12fff1e 	bx	lr

000007e4 <uptime>:
     7e4:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     7e8:	e1a04003 	mov	r4, r3
     7ec:	e1a03002 	mov	r3, r2
     7f0:	e1a02001 	mov	r2, r1
     7f4:	e1a01000 	mov	r1, r0
     7f8:	e3a0000e 	mov	r0, #14
     7fc:	ef000000 	svc	0x00000000
     800:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     804:	e12fff1e 	bx	lr

00000808 <disproc>:
     808:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     80c:	e1a04003 	mov	r4, r3
     810:	e1a03002 	mov	r3, r2
     814:	e1a02001 	mov	r2, r1
     818:	e1a01000 	mov	r1, r0
     81c:	e3a00016 	mov	r0, #22
     820:	ef000000 	svc	0x00000000
     824:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     828:	e12fff1e 	bx	lr

0000082c <putc>:
     82c:	e92d4800 	push	{fp, lr}
     830:	e28db004 	add	fp, sp, #4
     834:	e24dd008 	sub	sp, sp, #8
     838:	e50b0008 	str	r0, [fp, #-8]
     83c:	e1a03001 	mov	r3, r1
     840:	e54b3009 	strb	r3, [fp, #-9]
     844:	e24b3009 	sub	r3, fp, #9
     848:	e3a02001 	mov	r2, #1
     84c:	e1a01003 	mov	r1, r3
     850:	e51b0008 	ldr	r0, [fp, #-8]
     854:	ebffff5b 	bl	5c8 <write>
     858:	e1a00000 	nop			@ (mov r0, r0)
     85c:	e24bd004 	sub	sp, fp, #4
     860:	e8bd8800 	pop	{fp, pc}

00000864 <printint>:
     864:	e92d4800 	push	{fp, lr}
     868:	e28db004 	add	fp, sp, #4
     86c:	e24dd030 	sub	sp, sp, #48	@ 0x30
     870:	e50b0028 	str	r0, [fp, #-40]	@ 0xffffffd8
     874:	e50b102c 	str	r1, [fp, #-44]	@ 0xffffffd4
     878:	e50b2030 	str	r2, [fp, #-48]	@ 0xffffffd0
     87c:	e50b3034 	str	r3, [fp, #-52]	@ 0xffffffcc
     880:	e3a03000 	mov	r3, #0
     884:	e50b300c 	str	r3, [fp, #-12]
     888:	e51b3034 	ldr	r3, [fp, #-52]	@ 0xffffffcc
     88c:	e3530000 	cmp	r3, #0
     890:	0a000008 	beq	8b8 <printint+0x54>
     894:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
     898:	e3530000 	cmp	r3, #0
     89c:	aa000005 	bge	8b8 <printint+0x54>
     8a0:	e3a03001 	mov	r3, #1
     8a4:	e50b300c 	str	r3, [fp, #-12]
     8a8:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
     8ac:	e2633000 	rsb	r3, r3, #0
     8b0:	e50b3010 	str	r3, [fp, #-16]
     8b4:	ea000001 	b	8c0 <printint+0x5c>
     8b8:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
     8bc:	e50b3010 	str	r3, [fp, #-16]
     8c0:	e3a03000 	mov	r3, #0
     8c4:	e50b3008 	str	r3, [fp, #-8]
     8c8:	e51b2030 	ldr	r2, [fp, #-48]	@ 0xffffffd0
     8cc:	e51b3010 	ldr	r3, [fp, #-16]
     8d0:	e1a01002 	mov	r1, r2
     8d4:	e1a00003 	mov	r0, r3
     8d8:	eb0001d5 	bl	1034 <__aeabi_uidivmod>
     8dc:	e1a03001 	mov	r3, r1
     8e0:	e1a01003 	mov	r1, r3
     8e4:	e51b3008 	ldr	r3, [fp, #-8]
     8e8:	e2832001 	add	r2, r3, #1
     8ec:	e50b2008 	str	r2, [fp, #-8]
     8f0:	e59f20a0 	ldr	r2, [pc, #160]	@ 998 <printint+0x134>
     8f4:	e7d22001 	ldrb	r2, [r2, r1]
     8f8:	e2433004 	sub	r3, r3, #4
     8fc:	e083300b 	add	r3, r3, fp
     900:	e543201c 	strb	r2, [r3, #-28]	@ 0xffffffe4
     904:	e51b3030 	ldr	r3, [fp, #-48]	@ 0xffffffd0
     908:	e1a01003 	mov	r1, r3
     90c:	e51b0010 	ldr	r0, [fp, #-16]
     910:	eb00018a 	bl	f40 <__udivsi3>
     914:	e1a03000 	mov	r3, r0
     918:	e50b3010 	str	r3, [fp, #-16]
     91c:	e51b3010 	ldr	r3, [fp, #-16]
     920:	e3530000 	cmp	r3, #0
     924:	1affffe7 	bne	8c8 <printint+0x64>
     928:	e51b300c 	ldr	r3, [fp, #-12]
     92c:	e3530000 	cmp	r3, #0
     930:	0a00000e 	beq	970 <printint+0x10c>
     934:	e51b3008 	ldr	r3, [fp, #-8]
     938:	e2832001 	add	r2, r3, #1
     93c:	e50b2008 	str	r2, [fp, #-8]
     940:	e2433004 	sub	r3, r3, #4
     944:	e083300b 	add	r3, r3, fp
     948:	e3a0202d 	mov	r2, #45	@ 0x2d
     94c:	e543201c 	strb	r2, [r3, #-28]	@ 0xffffffe4
     950:	ea000006 	b	970 <printint+0x10c>
     954:	e24b2020 	sub	r2, fp, #32
     958:	e51b3008 	ldr	r3, [fp, #-8]
     95c:	e0823003 	add	r3, r2, r3
     960:	e5d33000 	ldrb	r3, [r3]
     964:	e1a01003 	mov	r1, r3
     968:	e51b0028 	ldr	r0, [fp, #-40]	@ 0xffffffd8
     96c:	ebffffae 	bl	82c <putc>
     970:	e51b3008 	ldr	r3, [fp, #-8]
     974:	e2433001 	sub	r3, r3, #1
     978:	e50b3008 	str	r3, [fp, #-8]
     97c:	e51b3008 	ldr	r3, [fp, #-8]
     980:	e3530000 	cmp	r3, #0
     984:	aafffff2 	bge	954 <printint+0xf0>
     988:	e1a00000 	nop			@ (mov r0, r0)
     98c:	e1a00000 	nop			@ (mov r0, r0)
     990:	e24bd004 	sub	sp, fp, #4
     994:	e8bd8800 	pop	{fp, pc}
     998:	00001074 	.word	0x00001074

0000099c <printf>:
     99c:	e92d000e 	push	{r1, r2, r3}
     9a0:	e92d4800 	push	{fp, lr}
     9a4:	e28db004 	add	fp, sp, #4
     9a8:	e24dd024 	sub	sp, sp, #36	@ 0x24
     9ac:	e50b0024 	str	r0, [fp, #-36]	@ 0xffffffdc
     9b0:	e3a03000 	mov	r3, #0
     9b4:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     9b8:	e28b3008 	add	r3, fp, #8
     9bc:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     9c0:	e3a03000 	mov	r3, #0
     9c4:	e50b3010 	str	r3, [fp, #-16]
     9c8:	ea000074 	b	ba0 <printf+0x204>
     9cc:	e59b2004 	ldr	r2, [fp, #4]
     9d0:	e51b3010 	ldr	r3, [fp, #-16]
     9d4:	e0823003 	add	r3, r2, r3
     9d8:	e5d33000 	ldrb	r3, [r3]
     9dc:	e50b301c 	str	r3, [fp, #-28]	@ 0xffffffe4
     9e0:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
     9e4:	e3530000 	cmp	r3, #0
     9e8:	1a00000b 	bne	a1c <printf+0x80>
     9ec:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     9f0:	e3530025 	cmp	r3, #37	@ 0x25
     9f4:	1a000002 	bne	a04 <printf+0x68>
     9f8:	e3a03025 	mov	r3, #37	@ 0x25
     9fc:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     a00:	ea000063 	b	b94 <printf+0x1f8>
     a04:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     a08:	e6ef3073 	uxtb	r3, r3
     a0c:	e1a01003 	mov	r1, r3
     a10:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     a14:	ebffff84 	bl	82c <putc>
     a18:	ea00005d 	b	b94 <printf+0x1f8>
     a1c:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
     a20:	e3530025 	cmp	r3, #37	@ 0x25
     a24:	1a00005a 	bne	b94 <printf+0x1f8>
     a28:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     a2c:	e3530064 	cmp	r3, #100	@ 0x64
     a30:	1a00000a 	bne	a60 <printf+0xc4>
     a34:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     a38:	e5933000 	ldr	r3, [r3]
     a3c:	e1a01003 	mov	r1, r3
     a40:	e3a03001 	mov	r3, #1
     a44:	e3a0200a 	mov	r2, #10
     a48:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     a4c:	ebffff84 	bl	864 <printint>
     a50:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     a54:	e2833004 	add	r3, r3, #4
     a58:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     a5c:	ea00004a 	b	b8c <printf+0x1f0>
     a60:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     a64:	e3530078 	cmp	r3, #120	@ 0x78
     a68:	0a000002 	beq	a78 <printf+0xdc>
     a6c:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     a70:	e3530070 	cmp	r3, #112	@ 0x70
     a74:	1a00000a 	bne	aa4 <printf+0x108>
     a78:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     a7c:	e5933000 	ldr	r3, [r3]
     a80:	e1a01003 	mov	r1, r3
     a84:	e3a03000 	mov	r3, #0
     a88:	e3a02010 	mov	r2, #16
     a8c:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     a90:	ebffff73 	bl	864 <printint>
     a94:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     a98:	e2833004 	add	r3, r3, #4
     a9c:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     aa0:	ea000039 	b	b8c <printf+0x1f0>
     aa4:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     aa8:	e3530073 	cmp	r3, #115	@ 0x73
     aac:	1a000018 	bne	b14 <printf+0x178>
     ab0:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     ab4:	e5933000 	ldr	r3, [r3]
     ab8:	e50b300c 	str	r3, [fp, #-12]
     abc:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     ac0:	e2833004 	add	r3, r3, #4
     ac4:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     ac8:	e51b300c 	ldr	r3, [fp, #-12]
     acc:	e3530000 	cmp	r3, #0
     ad0:	1a00000a 	bne	b00 <printf+0x164>
     ad4:	e59f30f4 	ldr	r3, [pc, #244]	@ bd0 <printf+0x234>
     ad8:	e50b300c 	str	r3, [fp, #-12]
     adc:	ea000007 	b	b00 <printf+0x164>
     ae0:	e51b300c 	ldr	r3, [fp, #-12]
     ae4:	e5d33000 	ldrb	r3, [r3]
     ae8:	e1a01003 	mov	r1, r3
     aec:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     af0:	ebffff4d 	bl	82c <putc>
     af4:	e51b300c 	ldr	r3, [fp, #-12]
     af8:	e2833001 	add	r3, r3, #1
     afc:	e50b300c 	str	r3, [fp, #-12]
     b00:	e51b300c 	ldr	r3, [fp, #-12]
     b04:	e5d33000 	ldrb	r3, [r3]
     b08:	e3530000 	cmp	r3, #0
     b0c:	1afffff3 	bne	ae0 <printf+0x144>
     b10:	ea00001d 	b	b8c <printf+0x1f0>
     b14:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     b18:	e3530063 	cmp	r3, #99	@ 0x63
     b1c:	1a000009 	bne	b48 <printf+0x1ac>
     b20:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     b24:	e5933000 	ldr	r3, [r3]
     b28:	e6ef3073 	uxtb	r3, r3
     b2c:	e1a01003 	mov	r1, r3
     b30:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     b34:	ebffff3c 	bl	82c <putc>
     b38:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     b3c:	e2833004 	add	r3, r3, #4
     b40:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     b44:	ea000010 	b	b8c <printf+0x1f0>
     b48:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     b4c:	e3530025 	cmp	r3, #37	@ 0x25
     b50:	1a000005 	bne	b6c <printf+0x1d0>
     b54:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     b58:	e6ef3073 	uxtb	r3, r3
     b5c:	e1a01003 	mov	r1, r3
     b60:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     b64:	ebffff30 	bl	82c <putc>
     b68:	ea000007 	b	b8c <printf+0x1f0>
     b6c:	e3a01025 	mov	r1, #37	@ 0x25
     b70:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     b74:	ebffff2c 	bl	82c <putc>
     b78:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     b7c:	e6ef3073 	uxtb	r3, r3
     b80:	e1a01003 	mov	r1, r3
     b84:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     b88:	ebffff27 	bl	82c <putc>
     b8c:	e3a03000 	mov	r3, #0
     b90:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     b94:	e51b3010 	ldr	r3, [fp, #-16]
     b98:	e2833001 	add	r3, r3, #1
     b9c:	e50b3010 	str	r3, [fp, #-16]
     ba0:	e59b2004 	ldr	r2, [fp, #4]
     ba4:	e51b3010 	ldr	r3, [fp, #-16]
     ba8:	e0823003 	add	r3, r2, r3
     bac:	e5d33000 	ldrb	r3, [r3]
     bb0:	e3530000 	cmp	r3, #0
     bb4:	1affff84 	bne	9cc <printf+0x30>
     bb8:	e1a00000 	nop			@ (mov r0, r0)
     bbc:	e1a00000 	nop			@ (mov r0, r0)
     bc0:	e24bd004 	sub	sp, fp, #4
     bc4:	e8bd4800 	pop	{fp, lr}
     bc8:	e28dd00c 	add	sp, sp, #12
     bcc:	e12fff1e 	bx	lr
     bd0:	0000106c 	.word	0x0000106c

00000bd4 <free>:
     bd4:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     bd8:	e28db000 	add	fp, sp, #0
     bdc:	e24dd014 	sub	sp, sp, #20
     be0:	e50b0010 	str	r0, [fp, #-16]
     be4:	e51b3010 	ldr	r3, [fp, #-16]
     be8:	e2433008 	sub	r3, r3, #8
     bec:	e50b300c 	str	r3, [fp, #-12]
     bf0:	e59f3154 	ldr	r3, [pc, #340]	@ d4c <free+0x178>
     bf4:	e5933000 	ldr	r3, [r3]
     bf8:	e50b3008 	str	r3, [fp, #-8]
     bfc:	ea000010 	b	c44 <free+0x70>
     c00:	e51b3008 	ldr	r3, [fp, #-8]
     c04:	e5933000 	ldr	r3, [r3]
     c08:	e51b2008 	ldr	r2, [fp, #-8]
     c0c:	e1520003 	cmp	r2, r3
     c10:	3a000008 	bcc	c38 <free+0x64>
     c14:	e51b200c 	ldr	r2, [fp, #-12]
     c18:	e51b3008 	ldr	r3, [fp, #-8]
     c1c:	e1520003 	cmp	r2, r3
     c20:	8a000010 	bhi	c68 <free+0x94>
     c24:	e51b3008 	ldr	r3, [fp, #-8]
     c28:	e5933000 	ldr	r3, [r3]
     c2c:	e51b200c 	ldr	r2, [fp, #-12]
     c30:	e1520003 	cmp	r2, r3
     c34:	3a00000b 	bcc	c68 <free+0x94>
     c38:	e51b3008 	ldr	r3, [fp, #-8]
     c3c:	e5933000 	ldr	r3, [r3]
     c40:	e50b3008 	str	r3, [fp, #-8]
     c44:	e51b200c 	ldr	r2, [fp, #-12]
     c48:	e51b3008 	ldr	r3, [fp, #-8]
     c4c:	e1520003 	cmp	r2, r3
     c50:	9affffea 	bls	c00 <free+0x2c>
     c54:	e51b3008 	ldr	r3, [fp, #-8]
     c58:	e5933000 	ldr	r3, [r3]
     c5c:	e51b200c 	ldr	r2, [fp, #-12]
     c60:	e1520003 	cmp	r2, r3
     c64:	2affffe5 	bcs	c00 <free+0x2c>
     c68:	e51b300c 	ldr	r3, [fp, #-12]
     c6c:	e5933004 	ldr	r3, [r3, #4]
     c70:	e1a03183 	lsl	r3, r3, #3
     c74:	e51b200c 	ldr	r2, [fp, #-12]
     c78:	e0822003 	add	r2, r2, r3
     c7c:	e51b3008 	ldr	r3, [fp, #-8]
     c80:	e5933000 	ldr	r3, [r3]
     c84:	e1520003 	cmp	r2, r3
     c88:	1a00000d 	bne	cc4 <free+0xf0>
     c8c:	e51b300c 	ldr	r3, [fp, #-12]
     c90:	e5932004 	ldr	r2, [r3, #4]
     c94:	e51b3008 	ldr	r3, [fp, #-8]
     c98:	e5933000 	ldr	r3, [r3]
     c9c:	e5933004 	ldr	r3, [r3, #4]
     ca0:	e0822003 	add	r2, r2, r3
     ca4:	e51b300c 	ldr	r3, [fp, #-12]
     ca8:	e5832004 	str	r2, [r3, #4]
     cac:	e51b3008 	ldr	r3, [fp, #-8]
     cb0:	e5933000 	ldr	r3, [r3]
     cb4:	e5932000 	ldr	r2, [r3]
     cb8:	e51b300c 	ldr	r3, [fp, #-12]
     cbc:	e5832000 	str	r2, [r3]
     cc0:	ea000003 	b	cd4 <free+0x100>
     cc4:	e51b3008 	ldr	r3, [fp, #-8]
     cc8:	e5932000 	ldr	r2, [r3]
     ccc:	e51b300c 	ldr	r3, [fp, #-12]
     cd0:	e5832000 	str	r2, [r3]
     cd4:	e51b3008 	ldr	r3, [fp, #-8]
     cd8:	e5933004 	ldr	r3, [r3, #4]
     cdc:	e1a03183 	lsl	r3, r3, #3
     ce0:	e51b2008 	ldr	r2, [fp, #-8]
     ce4:	e0823003 	add	r3, r2, r3
     ce8:	e51b200c 	ldr	r2, [fp, #-12]
     cec:	e1520003 	cmp	r2, r3
     cf0:	1a00000b 	bne	d24 <free+0x150>
     cf4:	e51b3008 	ldr	r3, [fp, #-8]
     cf8:	e5932004 	ldr	r2, [r3, #4]
     cfc:	e51b300c 	ldr	r3, [fp, #-12]
     d00:	e5933004 	ldr	r3, [r3, #4]
     d04:	e0822003 	add	r2, r2, r3
     d08:	e51b3008 	ldr	r3, [fp, #-8]
     d0c:	e5832004 	str	r2, [r3, #4]
     d10:	e51b300c 	ldr	r3, [fp, #-12]
     d14:	e5932000 	ldr	r2, [r3]
     d18:	e51b3008 	ldr	r3, [fp, #-8]
     d1c:	e5832000 	str	r2, [r3]
     d20:	ea000002 	b	d30 <free+0x15c>
     d24:	e51b3008 	ldr	r3, [fp, #-8]
     d28:	e51b200c 	ldr	r2, [fp, #-12]
     d2c:	e5832000 	str	r2, [r3]
     d30:	e59f2014 	ldr	r2, [pc, #20]	@ d4c <free+0x178>
     d34:	e51b3008 	ldr	r3, [fp, #-8]
     d38:	e5823000 	str	r3, [r2]
     d3c:	e1a00000 	nop			@ (mov r0, r0)
     d40:	e28bd000 	add	sp, fp, #0
     d44:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     d48:	e12fff1e 	bx	lr
     d4c:	00001090 	.word	0x00001090

00000d50 <morecore>:
     d50:	e92d4800 	push	{fp, lr}
     d54:	e28db004 	add	fp, sp, #4
     d58:	e24dd010 	sub	sp, sp, #16
     d5c:	e50b0010 	str	r0, [fp, #-16]
     d60:	e51b3010 	ldr	r3, [fp, #-16]
     d64:	e3530a01 	cmp	r3, #4096	@ 0x1000
     d68:	2a000001 	bcs	d74 <morecore+0x24>
     d6c:	e3a03a01 	mov	r3, #4096	@ 0x1000
     d70:	e50b3010 	str	r3, [fp, #-16]
     d74:	e51b3010 	ldr	r3, [fp, #-16]
     d78:	e1a03183 	lsl	r3, r3, #3
     d7c:	e1a00003 	mov	r0, r3
     d80:	ebfffe85 	bl	79c <sbrk>
     d84:	e50b0008 	str	r0, [fp, #-8]
     d88:	e51b3008 	ldr	r3, [fp, #-8]
     d8c:	e3730001 	cmn	r3, #1
     d90:	1a000001 	bne	d9c <morecore+0x4c>
     d94:	e3a03000 	mov	r3, #0
     d98:	ea00000a 	b	dc8 <morecore+0x78>
     d9c:	e51b3008 	ldr	r3, [fp, #-8]
     da0:	e50b300c 	str	r3, [fp, #-12]
     da4:	e51b300c 	ldr	r3, [fp, #-12]
     da8:	e51b2010 	ldr	r2, [fp, #-16]
     dac:	e5832004 	str	r2, [r3, #4]
     db0:	e51b300c 	ldr	r3, [fp, #-12]
     db4:	e2833008 	add	r3, r3, #8
     db8:	e1a00003 	mov	r0, r3
     dbc:	ebffff84 	bl	bd4 <free>
     dc0:	e59f300c 	ldr	r3, [pc, #12]	@ dd4 <morecore+0x84>
     dc4:	e5933000 	ldr	r3, [r3]
     dc8:	e1a00003 	mov	r0, r3
     dcc:	e24bd004 	sub	sp, fp, #4
     dd0:	e8bd8800 	pop	{fp, pc}
     dd4:	00001090 	.word	0x00001090

00000dd8 <malloc>:
     dd8:	e92d4800 	push	{fp, lr}
     ddc:	e28db004 	add	fp, sp, #4
     de0:	e24dd018 	sub	sp, sp, #24
     de4:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
     de8:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     dec:	e2833007 	add	r3, r3, #7
     df0:	e1a031a3 	lsr	r3, r3, #3
     df4:	e2833001 	add	r3, r3, #1
     df8:	e50b3010 	str	r3, [fp, #-16]
     dfc:	e59f3134 	ldr	r3, [pc, #308]	@ f38 <malloc+0x160>
     e00:	e5933000 	ldr	r3, [r3]
     e04:	e50b300c 	str	r3, [fp, #-12]
     e08:	e51b300c 	ldr	r3, [fp, #-12]
     e0c:	e3530000 	cmp	r3, #0
     e10:	1a00000b 	bne	e44 <malloc+0x6c>
     e14:	e59f3120 	ldr	r3, [pc, #288]	@ f3c <malloc+0x164>
     e18:	e50b300c 	str	r3, [fp, #-12]
     e1c:	e59f2114 	ldr	r2, [pc, #276]	@ f38 <malloc+0x160>
     e20:	e51b300c 	ldr	r3, [fp, #-12]
     e24:	e5823000 	str	r3, [r2]
     e28:	e59f3108 	ldr	r3, [pc, #264]	@ f38 <malloc+0x160>
     e2c:	e5933000 	ldr	r3, [r3]
     e30:	e59f2104 	ldr	r2, [pc, #260]	@ f3c <malloc+0x164>
     e34:	e5823000 	str	r3, [r2]
     e38:	e59f30fc 	ldr	r3, [pc, #252]	@ f3c <malloc+0x164>
     e3c:	e3a02000 	mov	r2, #0
     e40:	e5832004 	str	r2, [r3, #4]
     e44:	e51b300c 	ldr	r3, [fp, #-12]
     e48:	e5933000 	ldr	r3, [r3]
     e4c:	e50b3008 	str	r3, [fp, #-8]
     e50:	e51b3008 	ldr	r3, [fp, #-8]
     e54:	e5933004 	ldr	r3, [r3, #4]
     e58:	e51b2010 	ldr	r2, [fp, #-16]
     e5c:	e1520003 	cmp	r2, r3
     e60:	8a00001e 	bhi	ee0 <malloc+0x108>
     e64:	e51b3008 	ldr	r3, [fp, #-8]
     e68:	e5933004 	ldr	r3, [r3, #4]
     e6c:	e51b2010 	ldr	r2, [fp, #-16]
     e70:	e1520003 	cmp	r2, r3
     e74:	1a000004 	bne	e8c <malloc+0xb4>
     e78:	e51b3008 	ldr	r3, [fp, #-8]
     e7c:	e5932000 	ldr	r2, [r3]
     e80:	e51b300c 	ldr	r3, [fp, #-12]
     e84:	e5832000 	str	r2, [r3]
     e88:	ea00000e 	b	ec8 <malloc+0xf0>
     e8c:	e51b3008 	ldr	r3, [fp, #-8]
     e90:	e5932004 	ldr	r2, [r3, #4]
     e94:	e51b3010 	ldr	r3, [fp, #-16]
     e98:	e0422003 	sub	r2, r2, r3
     e9c:	e51b3008 	ldr	r3, [fp, #-8]
     ea0:	e5832004 	str	r2, [r3, #4]
     ea4:	e51b3008 	ldr	r3, [fp, #-8]
     ea8:	e5933004 	ldr	r3, [r3, #4]
     eac:	e1a03183 	lsl	r3, r3, #3
     eb0:	e51b2008 	ldr	r2, [fp, #-8]
     eb4:	e0823003 	add	r3, r2, r3
     eb8:	e50b3008 	str	r3, [fp, #-8]
     ebc:	e51b3008 	ldr	r3, [fp, #-8]
     ec0:	e51b2010 	ldr	r2, [fp, #-16]
     ec4:	e5832004 	str	r2, [r3, #4]
     ec8:	e59f2068 	ldr	r2, [pc, #104]	@ f38 <malloc+0x160>
     ecc:	e51b300c 	ldr	r3, [fp, #-12]
     ed0:	e5823000 	str	r3, [r2]
     ed4:	e51b3008 	ldr	r3, [fp, #-8]
     ed8:	e2833008 	add	r3, r3, #8
     edc:	ea000012 	b	f2c <malloc+0x154>
     ee0:	e59f3050 	ldr	r3, [pc, #80]	@ f38 <malloc+0x160>
     ee4:	e5933000 	ldr	r3, [r3]
     ee8:	e51b2008 	ldr	r2, [fp, #-8]
     eec:	e1520003 	cmp	r2, r3
     ef0:	1a000007 	bne	f14 <malloc+0x13c>
     ef4:	e51b0010 	ldr	r0, [fp, #-16]
     ef8:	ebffff94 	bl	d50 <morecore>
     efc:	e50b0008 	str	r0, [fp, #-8]
     f00:	e51b3008 	ldr	r3, [fp, #-8]
     f04:	e3530000 	cmp	r3, #0
     f08:	1a000001 	bne	f14 <malloc+0x13c>
     f0c:	e3a03000 	mov	r3, #0
     f10:	ea000005 	b	f2c <malloc+0x154>
     f14:	e51b3008 	ldr	r3, [fp, #-8]
     f18:	e50b300c 	str	r3, [fp, #-12]
     f1c:	e51b3008 	ldr	r3, [fp, #-8]
     f20:	e5933000 	ldr	r3, [r3]
     f24:	e50b3008 	str	r3, [fp, #-8]
     f28:	eaffffc8 	b	e50 <malloc+0x78>
     f2c:	e1a00003 	mov	r0, r3
     f30:	e24bd004 	sub	sp, fp, #4
     f34:	e8bd8800 	pop	{fp, pc}
     f38:	00001090 	.word	0x00001090
     f3c:	00001088 	.word	0x00001088

00000f40 <__udivsi3>:
     f40:	e2512001 	subs	r2, r1, #1
     f44:	012fff1e 	bxeq	lr
     f48:	3a000036 	bcc	1028 <__udivsi3+0xe8>
     f4c:	e1500001 	cmp	r0, r1
     f50:	9a000022 	bls	fe0 <__udivsi3+0xa0>
     f54:	e1110002 	tst	r1, r2
     f58:	0a000023 	beq	fec <__udivsi3+0xac>
     f5c:	e311020e 	tst	r1, #-536870912	@ 0xe0000000
     f60:	01a01181 	lsleq	r1, r1, #3
     f64:	03a03008 	moveq	r3, #8
     f68:	13a03001 	movne	r3, #1
     f6c:	e3510201 	cmp	r1, #268435456	@ 0x10000000
     f70:	31510000 	cmpcc	r1, r0
     f74:	31a01201 	lslcc	r1, r1, #4
     f78:	31a03203 	lslcc	r3, r3, #4
     f7c:	3afffffa 	bcc	f6c <__udivsi3+0x2c>
     f80:	e3510102 	cmp	r1, #-2147483648	@ 0x80000000
     f84:	31510000 	cmpcc	r1, r0
     f88:	31a01081 	lslcc	r1, r1, #1
     f8c:	31a03083 	lslcc	r3, r3, #1
     f90:	3afffffa 	bcc	f80 <__udivsi3+0x40>
     f94:	e3a02000 	mov	r2, #0
     f98:	e1500001 	cmp	r0, r1
     f9c:	20400001 	subcs	r0, r0, r1
     fa0:	21822003 	orrcs	r2, r2, r3
     fa4:	e15000a1 	cmp	r0, r1, lsr #1
     fa8:	204000a1 	subcs	r0, r0, r1, lsr #1
     fac:	218220a3 	orrcs	r2, r2, r3, lsr #1
     fb0:	e1500121 	cmp	r0, r1, lsr #2
     fb4:	20400121 	subcs	r0, r0, r1, lsr #2
     fb8:	21822123 	orrcs	r2, r2, r3, lsr #2
     fbc:	e15001a1 	cmp	r0, r1, lsr #3
     fc0:	204001a1 	subcs	r0, r0, r1, lsr #3
     fc4:	218221a3 	orrcs	r2, r2, r3, lsr #3
     fc8:	e3500000 	cmp	r0, #0
     fcc:	11b03223 	lsrsne	r3, r3, #4
     fd0:	11a01221 	lsrne	r1, r1, #4
     fd4:	1affffef 	bne	f98 <__udivsi3+0x58>
     fd8:	e1a00002 	mov	r0, r2
     fdc:	e12fff1e 	bx	lr
     fe0:	03a00001 	moveq	r0, #1
     fe4:	13a00000 	movne	r0, #0
     fe8:	e12fff1e 	bx	lr
     fec:	e3510801 	cmp	r1, #65536	@ 0x10000
     ff0:	21a01821 	lsrcs	r1, r1, #16
     ff4:	23a02010 	movcs	r2, #16
     ff8:	33a02000 	movcc	r2, #0
     ffc:	e3510c01 	cmp	r1, #256	@ 0x100
    1000:	21a01421 	lsrcs	r1, r1, #8
    1004:	22822008 	addcs	r2, r2, #8
    1008:	e3510010 	cmp	r1, #16
    100c:	21a01221 	lsrcs	r1, r1, #4
    1010:	22822004 	addcs	r2, r2, #4
    1014:	e3510004 	cmp	r1, #4
    1018:	82822003 	addhi	r2, r2, #3
    101c:	908220a1 	addls	r2, r2, r1, lsr #1
    1020:	e1a00230 	lsr	r0, r0, r2
    1024:	e12fff1e 	bx	lr
    1028:	e3500000 	cmp	r0, #0
    102c:	13e00000 	mvnne	r0, #0
    1030:	ea000007 	b	1054 <__aeabi_idiv0>

00001034 <__aeabi_uidivmod>:
    1034:	e3510000 	cmp	r1, #0
    1038:	0afffffa 	beq	1028 <__udivsi3+0xe8>
    103c:	e92d4003 	push	{r0, r1, lr}
    1040:	ebffffbe 	bl	f40 <__udivsi3>
    1044:	e8bd4006 	pop	{r1, r2, lr}
    1048:	e0030092 	mul	r3, r2, r0
    104c:	e0411003 	sub	r1, r1, r3
    1050:	e12fff1e 	bx	lr

00001054 <__aeabi_idiv0>:
    1054:	e12fff1e 	bx	lr
