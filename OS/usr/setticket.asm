
_setticket:     file format elf32-littlearm


Disassembly of section .text:

00000000 <main>:
       0:	e92d4810 	push	{r4, fp, lr}
       4:	e28db008 	add	fp, sp, #8
       8:	e24dd00c 	sub	sp, sp, #12
       c:	e50b0010 	str	r0, [fp, #-16]
      10:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
      14:	e51b3010 	ldr	r3, [fp, #-16]
      18:	e3530003 	cmp	r3, #3
      1c:	0a000003 	beq	30 <main+0x30>
      20:	e59f1048 	ldr	r1, [pc, #72]	@ 70 <main+0x70>
      24:	e3a00002 	mov	r0, #2
      28:	eb000284 	bl	a40 <printf>
      2c:	eb00014f 	bl	570 <exit>
      30:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
      34:	e2833004 	add	r3, r3, #4
      38:	e5933000 	ldr	r3, [r3]
      3c:	e1a00003 	mov	r0, r3
      40:	eb000103 	bl	454 <atoi>
      44:	e1a04000 	mov	r4, r0
      48:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
      4c:	e2833008 	add	r3, r3, #8
      50:	e5933000 	ldr	r3, [r3]
      54:	e1a00003 	mov	r0, r3
      58:	eb0000fd 	bl	454 <atoi>
      5c:	e1a03000 	mov	r3, r0
      60:	e1a01003 	mov	r1, r3
      64:	e1a00004 	mov	r0, r4
      68:	eb000206 	bl	888 <setticket>
      6c:	eb00013f 	bl	570 <exit>
      70:	000010fc 	.word	0x000010fc

00000074 <strcpy>:
      74:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
      78:	e28db000 	add	fp, sp, #0
      7c:	e24dd014 	sub	sp, sp, #20
      80:	e50b0010 	str	r0, [fp, #-16]
      84:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
      88:	e51b3010 	ldr	r3, [fp, #-16]
      8c:	e50b3008 	str	r3, [fp, #-8]
      90:	e1a00000 	nop			@ (mov r0, r0)
      94:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
      98:	e2823001 	add	r3, r2, #1
      9c:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
      a0:	e51b3010 	ldr	r3, [fp, #-16]
      a4:	e2831001 	add	r1, r3, #1
      a8:	e50b1010 	str	r1, [fp, #-16]
      ac:	e5d22000 	ldrb	r2, [r2]
      b0:	e5c32000 	strb	r2, [r3]
      b4:	e5d33000 	ldrb	r3, [r3]
      b8:	e3530000 	cmp	r3, #0
      bc:	1afffff4 	bne	94 <strcpy+0x20>
      c0:	e51b3008 	ldr	r3, [fp, #-8]
      c4:	e1a00003 	mov	r0, r3
      c8:	e28bd000 	add	sp, fp, #0
      cc:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
      d0:	e12fff1e 	bx	lr

000000d4 <strcmp>:
      d4:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
      d8:	e28db000 	add	fp, sp, #0
      dc:	e24dd00c 	sub	sp, sp, #12
      e0:	e50b0008 	str	r0, [fp, #-8]
      e4:	e50b100c 	str	r1, [fp, #-12]
      e8:	ea000005 	b	104 <strcmp+0x30>
      ec:	e51b3008 	ldr	r3, [fp, #-8]
      f0:	e2833001 	add	r3, r3, #1
      f4:	e50b3008 	str	r3, [fp, #-8]
      f8:	e51b300c 	ldr	r3, [fp, #-12]
      fc:	e2833001 	add	r3, r3, #1
     100:	e50b300c 	str	r3, [fp, #-12]
     104:	e51b3008 	ldr	r3, [fp, #-8]
     108:	e5d33000 	ldrb	r3, [r3]
     10c:	e3530000 	cmp	r3, #0
     110:	0a000005 	beq	12c <strcmp+0x58>
     114:	e51b3008 	ldr	r3, [fp, #-8]
     118:	e5d32000 	ldrb	r2, [r3]
     11c:	e51b300c 	ldr	r3, [fp, #-12]
     120:	e5d33000 	ldrb	r3, [r3]
     124:	e1520003 	cmp	r2, r3
     128:	0affffef 	beq	ec <strcmp+0x18>
     12c:	e51b3008 	ldr	r3, [fp, #-8]
     130:	e5d33000 	ldrb	r3, [r3]
     134:	e1a02003 	mov	r2, r3
     138:	e51b300c 	ldr	r3, [fp, #-12]
     13c:	e5d33000 	ldrb	r3, [r3]
     140:	e0423003 	sub	r3, r2, r3
     144:	e1a00003 	mov	r0, r3
     148:	e28bd000 	add	sp, fp, #0
     14c:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     150:	e12fff1e 	bx	lr

00000154 <strlen>:
     154:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     158:	e28db000 	add	fp, sp, #0
     15c:	e24dd014 	sub	sp, sp, #20
     160:	e50b0010 	str	r0, [fp, #-16]
     164:	e3a03000 	mov	r3, #0
     168:	e50b3008 	str	r3, [fp, #-8]
     16c:	ea000002 	b	17c <strlen+0x28>
     170:	e51b3008 	ldr	r3, [fp, #-8]
     174:	e2833001 	add	r3, r3, #1
     178:	e50b3008 	str	r3, [fp, #-8]
     17c:	e51b3008 	ldr	r3, [fp, #-8]
     180:	e51b2010 	ldr	r2, [fp, #-16]
     184:	e0823003 	add	r3, r2, r3
     188:	e5d33000 	ldrb	r3, [r3]
     18c:	e3530000 	cmp	r3, #0
     190:	1afffff6 	bne	170 <strlen+0x1c>
     194:	e51b3008 	ldr	r3, [fp, #-8]
     198:	e1a00003 	mov	r0, r3
     19c:	e28bd000 	add	sp, fp, #0
     1a0:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     1a4:	e12fff1e 	bx	lr

000001a8 <memset>:
     1a8:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     1ac:	e28db000 	add	fp, sp, #0
     1b0:	e24dd024 	sub	sp, sp, #36	@ 0x24
     1b4:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
     1b8:	e50b101c 	str	r1, [fp, #-28]	@ 0xffffffe4
     1bc:	e50b2020 	str	r2, [fp, #-32]	@ 0xffffffe0
     1c0:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     1c4:	e50b3008 	str	r3, [fp, #-8]
     1c8:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     1cc:	e54b300d 	strb	r3, [fp, #-13]
     1d0:	e55b200d 	ldrb	r2, [fp, #-13]
     1d4:	e1a03002 	mov	r3, r2
     1d8:	e1a03403 	lsl	r3, r3, #8
     1dc:	e0833002 	add	r3, r3, r2
     1e0:	e1a03803 	lsl	r3, r3, #16
     1e4:	e1a02003 	mov	r2, r3
     1e8:	e55b300d 	ldrb	r3, [fp, #-13]
     1ec:	e1a03403 	lsl	r3, r3, #8
     1f0:	e1822003 	orr	r2, r2, r3
     1f4:	e55b300d 	ldrb	r3, [fp, #-13]
     1f8:	e1823003 	orr	r3, r2, r3
     1fc:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     200:	ea000008 	b	228 <memset+0x80>
     204:	e51b3008 	ldr	r3, [fp, #-8]
     208:	e55b200d 	ldrb	r2, [fp, #-13]
     20c:	e5c32000 	strb	r2, [r3]
     210:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     214:	e2433001 	sub	r3, r3, #1
     218:	e50b3020 	str	r3, [fp, #-32]	@ 0xffffffe0
     21c:	e51b3008 	ldr	r3, [fp, #-8]
     220:	e2833001 	add	r3, r3, #1
     224:	e50b3008 	str	r3, [fp, #-8]
     228:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     22c:	e3530000 	cmp	r3, #0
     230:	0a000003 	beq	244 <memset+0x9c>
     234:	e51b3008 	ldr	r3, [fp, #-8]
     238:	e2033003 	and	r3, r3, #3
     23c:	e3530000 	cmp	r3, #0
     240:	1affffef 	bne	204 <memset+0x5c>
     244:	e51b3008 	ldr	r3, [fp, #-8]
     248:	e50b300c 	str	r3, [fp, #-12]
     24c:	ea000008 	b	274 <memset+0xcc>
     250:	e51b300c 	ldr	r3, [fp, #-12]
     254:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
     258:	e5832000 	str	r2, [r3]
     25c:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     260:	e2433004 	sub	r3, r3, #4
     264:	e50b3020 	str	r3, [fp, #-32]	@ 0xffffffe0
     268:	e51b300c 	ldr	r3, [fp, #-12]
     26c:	e2833004 	add	r3, r3, #4
     270:	e50b300c 	str	r3, [fp, #-12]
     274:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     278:	e3530003 	cmp	r3, #3
     27c:	8afffff3 	bhi	250 <memset+0xa8>
     280:	e51b300c 	ldr	r3, [fp, #-12]
     284:	e50b3008 	str	r3, [fp, #-8]
     288:	ea000008 	b	2b0 <memset+0x108>
     28c:	e51b3008 	ldr	r3, [fp, #-8]
     290:	e55b200d 	ldrb	r2, [fp, #-13]
     294:	e5c32000 	strb	r2, [r3]
     298:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     29c:	e2433001 	sub	r3, r3, #1
     2a0:	e50b3020 	str	r3, [fp, #-32]	@ 0xffffffe0
     2a4:	e51b3008 	ldr	r3, [fp, #-8]
     2a8:	e2833001 	add	r3, r3, #1
     2ac:	e50b3008 	str	r3, [fp, #-8]
     2b0:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     2b4:	e3530000 	cmp	r3, #0
     2b8:	1afffff3 	bne	28c <memset+0xe4>
     2bc:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     2c0:	e1a00003 	mov	r0, r3
     2c4:	e28bd000 	add	sp, fp, #0
     2c8:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     2cc:	e12fff1e 	bx	lr

000002d0 <strchr>:
     2d0:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     2d4:	e28db000 	add	fp, sp, #0
     2d8:	e24dd00c 	sub	sp, sp, #12
     2dc:	e50b0008 	str	r0, [fp, #-8]
     2e0:	e1a03001 	mov	r3, r1
     2e4:	e54b3009 	strb	r3, [fp, #-9]
     2e8:	ea000009 	b	314 <strchr+0x44>
     2ec:	e51b3008 	ldr	r3, [fp, #-8]
     2f0:	e5d33000 	ldrb	r3, [r3]
     2f4:	e55b2009 	ldrb	r2, [fp, #-9]
     2f8:	e1520003 	cmp	r2, r3
     2fc:	1a000001 	bne	308 <strchr+0x38>
     300:	e51b3008 	ldr	r3, [fp, #-8]
     304:	ea000007 	b	328 <strchr+0x58>
     308:	e51b3008 	ldr	r3, [fp, #-8]
     30c:	e2833001 	add	r3, r3, #1
     310:	e50b3008 	str	r3, [fp, #-8]
     314:	e51b3008 	ldr	r3, [fp, #-8]
     318:	e5d33000 	ldrb	r3, [r3]
     31c:	e3530000 	cmp	r3, #0
     320:	1afffff1 	bne	2ec <strchr+0x1c>
     324:	e3a03000 	mov	r3, #0
     328:	e1a00003 	mov	r0, r3
     32c:	e28bd000 	add	sp, fp, #0
     330:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     334:	e12fff1e 	bx	lr

00000338 <gets>:
     338:	e92d4800 	push	{fp, lr}
     33c:	e28db004 	add	fp, sp, #4
     340:	e24dd018 	sub	sp, sp, #24
     344:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
     348:	e50b101c 	str	r1, [fp, #-28]	@ 0xffffffe4
     34c:	e3a03000 	mov	r3, #0
     350:	e50b3008 	str	r3, [fp, #-8]
     354:	ea000016 	b	3b4 <gets+0x7c>
     358:	e24b300d 	sub	r3, fp, #13
     35c:	e3a02001 	mov	r2, #1
     360:	e1a01003 	mov	r1, r3
     364:	e3a00000 	mov	r0, #0
     368:	eb00009b 	bl	5dc <read>
     36c:	e50b000c 	str	r0, [fp, #-12]
     370:	e51b300c 	ldr	r3, [fp, #-12]
     374:	e3530000 	cmp	r3, #0
     378:	da000013 	ble	3cc <gets+0x94>
     37c:	e51b3008 	ldr	r3, [fp, #-8]
     380:	e2832001 	add	r2, r3, #1
     384:	e50b2008 	str	r2, [fp, #-8]
     388:	e1a02003 	mov	r2, r3
     38c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     390:	e0833002 	add	r3, r3, r2
     394:	e55b200d 	ldrb	r2, [fp, #-13]
     398:	e5c32000 	strb	r2, [r3]
     39c:	e55b300d 	ldrb	r3, [fp, #-13]
     3a0:	e353000a 	cmp	r3, #10
     3a4:	0a000009 	beq	3d0 <gets+0x98>
     3a8:	e55b300d 	ldrb	r3, [fp, #-13]
     3ac:	e353000d 	cmp	r3, #13
     3b0:	0a000006 	beq	3d0 <gets+0x98>
     3b4:	e51b3008 	ldr	r3, [fp, #-8]
     3b8:	e2833001 	add	r3, r3, #1
     3bc:	e51b201c 	ldr	r2, [fp, #-28]	@ 0xffffffe4
     3c0:	e1520003 	cmp	r2, r3
     3c4:	caffffe3 	bgt	358 <gets+0x20>
     3c8:	ea000000 	b	3d0 <gets+0x98>
     3cc:	e1a00000 	nop			@ (mov r0, r0)
     3d0:	e51b3008 	ldr	r3, [fp, #-8]
     3d4:	e51b2018 	ldr	r2, [fp, #-24]	@ 0xffffffe8
     3d8:	e0823003 	add	r3, r2, r3
     3dc:	e3a02000 	mov	r2, #0
     3e0:	e5c32000 	strb	r2, [r3]
     3e4:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     3e8:	e1a00003 	mov	r0, r3
     3ec:	e24bd004 	sub	sp, fp, #4
     3f0:	e8bd8800 	pop	{fp, pc}

000003f4 <stat>:
     3f4:	e92d4800 	push	{fp, lr}
     3f8:	e28db004 	add	fp, sp, #4
     3fc:	e24dd010 	sub	sp, sp, #16
     400:	e50b0010 	str	r0, [fp, #-16]
     404:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
     408:	e3a01000 	mov	r1, #0
     40c:	e51b0010 	ldr	r0, [fp, #-16]
     410:	eb00009e 	bl	690 <open>
     414:	e50b0008 	str	r0, [fp, #-8]
     418:	e51b3008 	ldr	r3, [fp, #-8]
     41c:	e3530000 	cmp	r3, #0
     420:	aa000001 	bge	42c <stat+0x38>
     424:	e3e03000 	mvn	r3, #0
     428:	ea000006 	b	448 <stat+0x54>
     42c:	e51b1014 	ldr	r1, [fp, #-20]	@ 0xffffffec
     430:	e51b0008 	ldr	r0, [fp, #-8]
     434:	eb0000b0 	bl	6fc <fstat>
     438:	e50b000c 	str	r0, [fp, #-12]
     43c:	e51b0008 	ldr	r0, [fp, #-8]
     440:	eb000077 	bl	624 <close>
     444:	e51b300c 	ldr	r3, [fp, #-12]
     448:	e1a00003 	mov	r0, r3
     44c:	e24bd004 	sub	sp, fp, #4
     450:	e8bd8800 	pop	{fp, pc}

00000454 <atoi>:
     454:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     458:	e28db000 	add	fp, sp, #0
     45c:	e24dd014 	sub	sp, sp, #20
     460:	e50b0010 	str	r0, [fp, #-16]
     464:	e3a03000 	mov	r3, #0
     468:	e50b3008 	str	r3, [fp, #-8]
     46c:	ea00000c 	b	4a4 <atoi+0x50>
     470:	e51b2008 	ldr	r2, [fp, #-8]
     474:	e1a03002 	mov	r3, r2
     478:	e1a03103 	lsl	r3, r3, #2
     47c:	e0833002 	add	r3, r3, r2
     480:	e1a03083 	lsl	r3, r3, #1
     484:	e1a01003 	mov	r1, r3
     488:	e51b3010 	ldr	r3, [fp, #-16]
     48c:	e2832001 	add	r2, r3, #1
     490:	e50b2010 	str	r2, [fp, #-16]
     494:	e5d33000 	ldrb	r3, [r3]
     498:	e0813003 	add	r3, r1, r3
     49c:	e2433030 	sub	r3, r3, #48	@ 0x30
     4a0:	e50b3008 	str	r3, [fp, #-8]
     4a4:	e51b3010 	ldr	r3, [fp, #-16]
     4a8:	e5d33000 	ldrb	r3, [r3]
     4ac:	e353002f 	cmp	r3, #47	@ 0x2f
     4b0:	9a000003 	bls	4c4 <atoi+0x70>
     4b4:	e51b3010 	ldr	r3, [fp, #-16]
     4b8:	e5d33000 	ldrb	r3, [r3]
     4bc:	e3530039 	cmp	r3, #57	@ 0x39
     4c0:	9affffea 	bls	470 <atoi+0x1c>
     4c4:	e51b3008 	ldr	r3, [fp, #-8]
     4c8:	e1a00003 	mov	r0, r3
     4cc:	e28bd000 	add	sp, fp, #0
     4d0:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     4d4:	e12fff1e 	bx	lr

000004d8 <memmove>:
     4d8:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     4dc:	e28db000 	add	fp, sp, #0
     4e0:	e24dd01c 	sub	sp, sp, #28
     4e4:	e50b0010 	str	r0, [fp, #-16]
     4e8:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
     4ec:	e50b2018 	str	r2, [fp, #-24]	@ 0xffffffe8
     4f0:	e51b3010 	ldr	r3, [fp, #-16]
     4f4:	e50b3008 	str	r3, [fp, #-8]
     4f8:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
     4fc:	e50b300c 	str	r3, [fp, #-12]
     500:	ea000007 	b	524 <memmove+0x4c>
     504:	e51b200c 	ldr	r2, [fp, #-12]
     508:	e2823001 	add	r3, r2, #1
     50c:	e50b300c 	str	r3, [fp, #-12]
     510:	e51b3008 	ldr	r3, [fp, #-8]
     514:	e2831001 	add	r1, r3, #1
     518:	e50b1008 	str	r1, [fp, #-8]
     51c:	e5d22000 	ldrb	r2, [r2]
     520:	e5c32000 	strb	r2, [r3]
     524:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     528:	e2432001 	sub	r2, r3, #1
     52c:	e50b2018 	str	r2, [fp, #-24]	@ 0xffffffe8
     530:	e3530000 	cmp	r3, #0
     534:	cafffff2 	bgt	504 <memmove+0x2c>
     538:	e51b3010 	ldr	r3, [fp, #-16]
     53c:	e1a00003 	mov	r0, r3
     540:	e28bd000 	add	sp, fp, #0
     544:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     548:	e12fff1e 	bx	lr

0000054c <fork>:
     54c:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     550:	e1a04003 	mov	r4, r3
     554:	e1a03002 	mov	r3, r2
     558:	e1a02001 	mov	r2, r1
     55c:	e1a01000 	mov	r1, r0
     560:	e3a00001 	mov	r0, #1
     564:	ef000000 	svc	0x00000000
     568:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     56c:	e12fff1e 	bx	lr

00000570 <exit>:
     570:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     574:	e1a04003 	mov	r4, r3
     578:	e1a03002 	mov	r3, r2
     57c:	e1a02001 	mov	r2, r1
     580:	e1a01000 	mov	r1, r0
     584:	e3a00002 	mov	r0, #2
     588:	ef000000 	svc	0x00000000
     58c:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     590:	e12fff1e 	bx	lr

00000594 <wait>:
     594:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     598:	e1a04003 	mov	r4, r3
     59c:	e1a03002 	mov	r3, r2
     5a0:	e1a02001 	mov	r2, r1
     5a4:	e1a01000 	mov	r1, r0
     5a8:	e3a00003 	mov	r0, #3
     5ac:	ef000000 	svc	0x00000000
     5b0:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     5b4:	e12fff1e 	bx	lr

000005b8 <pipe>:
     5b8:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     5bc:	e1a04003 	mov	r4, r3
     5c0:	e1a03002 	mov	r3, r2
     5c4:	e1a02001 	mov	r2, r1
     5c8:	e1a01000 	mov	r1, r0
     5cc:	e3a00004 	mov	r0, #4
     5d0:	ef000000 	svc	0x00000000
     5d4:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     5d8:	e12fff1e 	bx	lr

000005dc <read>:
     5dc:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     5e0:	e1a04003 	mov	r4, r3
     5e4:	e1a03002 	mov	r3, r2
     5e8:	e1a02001 	mov	r2, r1
     5ec:	e1a01000 	mov	r1, r0
     5f0:	e3a00005 	mov	r0, #5
     5f4:	ef000000 	svc	0x00000000
     5f8:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     5fc:	e12fff1e 	bx	lr

00000600 <write>:
     600:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     604:	e1a04003 	mov	r4, r3
     608:	e1a03002 	mov	r3, r2
     60c:	e1a02001 	mov	r2, r1
     610:	e1a01000 	mov	r1, r0
     614:	e3a00010 	mov	r0, #16
     618:	ef000000 	svc	0x00000000
     61c:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     620:	e12fff1e 	bx	lr

00000624 <close>:
     624:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     628:	e1a04003 	mov	r4, r3
     62c:	e1a03002 	mov	r3, r2
     630:	e1a02001 	mov	r2, r1
     634:	e1a01000 	mov	r1, r0
     638:	e3a00015 	mov	r0, #21
     63c:	ef000000 	svc	0x00000000
     640:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     644:	e12fff1e 	bx	lr

00000648 <kill>:
     648:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     64c:	e1a04003 	mov	r4, r3
     650:	e1a03002 	mov	r3, r2
     654:	e1a02001 	mov	r2, r1
     658:	e1a01000 	mov	r1, r0
     65c:	e3a00006 	mov	r0, #6
     660:	ef000000 	svc	0x00000000
     664:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     668:	e12fff1e 	bx	lr

0000066c <exec>:
     66c:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     670:	e1a04003 	mov	r4, r3
     674:	e1a03002 	mov	r3, r2
     678:	e1a02001 	mov	r2, r1
     67c:	e1a01000 	mov	r1, r0
     680:	e3a00007 	mov	r0, #7
     684:	ef000000 	svc	0x00000000
     688:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     68c:	e12fff1e 	bx	lr

00000690 <open>:
     690:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     694:	e1a04003 	mov	r4, r3
     698:	e1a03002 	mov	r3, r2
     69c:	e1a02001 	mov	r2, r1
     6a0:	e1a01000 	mov	r1, r0
     6a4:	e3a0000f 	mov	r0, #15
     6a8:	ef000000 	svc	0x00000000
     6ac:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     6b0:	e12fff1e 	bx	lr

000006b4 <mknod>:
     6b4:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     6b8:	e1a04003 	mov	r4, r3
     6bc:	e1a03002 	mov	r3, r2
     6c0:	e1a02001 	mov	r2, r1
     6c4:	e1a01000 	mov	r1, r0
     6c8:	e3a00011 	mov	r0, #17
     6cc:	ef000000 	svc	0x00000000
     6d0:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     6d4:	e12fff1e 	bx	lr

000006d8 <unlink>:
     6d8:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     6dc:	e1a04003 	mov	r4, r3
     6e0:	e1a03002 	mov	r3, r2
     6e4:	e1a02001 	mov	r2, r1
     6e8:	e1a01000 	mov	r1, r0
     6ec:	e3a00012 	mov	r0, #18
     6f0:	ef000000 	svc	0x00000000
     6f4:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     6f8:	e12fff1e 	bx	lr

000006fc <fstat>:
     6fc:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     700:	e1a04003 	mov	r4, r3
     704:	e1a03002 	mov	r3, r2
     708:	e1a02001 	mov	r2, r1
     70c:	e1a01000 	mov	r1, r0
     710:	e3a00008 	mov	r0, #8
     714:	ef000000 	svc	0x00000000
     718:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     71c:	e12fff1e 	bx	lr

00000720 <link>:
     720:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     724:	e1a04003 	mov	r4, r3
     728:	e1a03002 	mov	r3, r2
     72c:	e1a02001 	mov	r2, r1
     730:	e1a01000 	mov	r1, r0
     734:	e3a00013 	mov	r0, #19
     738:	ef000000 	svc	0x00000000
     73c:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     740:	e12fff1e 	bx	lr

00000744 <mkdir>:
     744:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     748:	e1a04003 	mov	r4, r3
     74c:	e1a03002 	mov	r3, r2
     750:	e1a02001 	mov	r2, r1
     754:	e1a01000 	mov	r1, r0
     758:	e3a00014 	mov	r0, #20
     75c:	ef000000 	svc	0x00000000
     760:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     764:	e12fff1e 	bx	lr

00000768 <chdir>:
     768:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     76c:	e1a04003 	mov	r4, r3
     770:	e1a03002 	mov	r3, r2
     774:	e1a02001 	mov	r2, r1
     778:	e1a01000 	mov	r1, r0
     77c:	e3a00009 	mov	r0, #9
     780:	ef000000 	svc	0x00000000
     784:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     788:	e12fff1e 	bx	lr

0000078c <dup>:
     78c:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     790:	e1a04003 	mov	r4, r3
     794:	e1a03002 	mov	r3, r2
     798:	e1a02001 	mov	r2, r1
     79c:	e1a01000 	mov	r1, r0
     7a0:	e3a0000a 	mov	r0, #10
     7a4:	ef000000 	svc	0x00000000
     7a8:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     7ac:	e12fff1e 	bx	lr

000007b0 <getpid>:
     7b0:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     7b4:	e1a04003 	mov	r4, r3
     7b8:	e1a03002 	mov	r3, r2
     7bc:	e1a02001 	mov	r2, r1
     7c0:	e1a01000 	mov	r1, r0
     7c4:	e3a0000b 	mov	r0, #11
     7c8:	ef000000 	svc	0x00000000
     7cc:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     7d0:	e12fff1e 	bx	lr

000007d4 <sbrk>:
     7d4:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     7d8:	e1a04003 	mov	r4, r3
     7dc:	e1a03002 	mov	r3, r2
     7e0:	e1a02001 	mov	r2, r1
     7e4:	e1a01000 	mov	r1, r0
     7e8:	e3a0000c 	mov	r0, #12
     7ec:	ef000000 	svc	0x00000000
     7f0:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     7f4:	e12fff1e 	bx	lr

000007f8 <sleep>:
     7f8:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     7fc:	e1a04003 	mov	r4, r3
     800:	e1a03002 	mov	r3, r2
     804:	e1a02001 	mov	r2, r1
     808:	e1a01000 	mov	r1, r0
     80c:	e3a0000d 	mov	r0, #13
     810:	ef000000 	svc	0x00000000
     814:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     818:	e12fff1e 	bx	lr

0000081c <uptime>:
     81c:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     820:	e1a04003 	mov	r4, r3
     824:	e1a03002 	mov	r3, r2
     828:	e1a02001 	mov	r2, r1
     82c:	e1a01000 	mov	r1, r0
     830:	e3a0000e 	mov	r0, #14
     834:	ef000000 	svc	0x00000000
     838:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     83c:	e12fff1e 	bx	lr

00000840 <disproc>:
     840:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     844:	e1a04003 	mov	r4, r3
     848:	e1a03002 	mov	r3, r2
     84c:	e1a02001 	mov	r2, r1
     850:	e1a01000 	mov	r1, r0
     854:	e3a00016 	mov	r0, #22
     858:	ef000000 	svc	0x00000000
     85c:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     860:	e12fff1e 	bx	lr

00000864 <srand>:
     864:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     868:	e1a04003 	mov	r4, r3
     86c:	e1a03002 	mov	r3, r2
     870:	e1a02001 	mov	r2, r1
     874:	e1a01000 	mov	r1, r0
     878:	e3a00017 	mov	r0, #23
     87c:	ef000000 	svc	0x00000000
     880:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     884:	e12fff1e 	bx	lr

00000888 <setticket>:
     888:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     88c:	e1a04003 	mov	r4, r3
     890:	e1a03002 	mov	r3, r2
     894:	e1a02001 	mov	r2, r1
     898:	e1a01000 	mov	r1, r0
     89c:	e3a00018 	mov	r0, #24
     8a0:	ef000000 	svc	0x00000000
     8a4:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     8a8:	e12fff1e 	bx	lr

000008ac <getpinfo>:
     8ac:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     8b0:	e1a04003 	mov	r4, r3
     8b4:	e1a03002 	mov	r3, r2
     8b8:	e1a02001 	mov	r2, r1
     8bc:	e1a01000 	mov	r1, r0
     8c0:	e3a00019 	mov	r0, #25
     8c4:	ef000000 	svc	0x00000000
     8c8:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     8cc:	e12fff1e 	bx	lr

000008d0 <putc>:
     8d0:	e92d4800 	push	{fp, lr}
     8d4:	e28db004 	add	fp, sp, #4
     8d8:	e24dd008 	sub	sp, sp, #8
     8dc:	e50b0008 	str	r0, [fp, #-8]
     8e0:	e1a03001 	mov	r3, r1
     8e4:	e54b3009 	strb	r3, [fp, #-9]
     8e8:	e24b3009 	sub	r3, fp, #9
     8ec:	e3a02001 	mov	r2, #1
     8f0:	e1a01003 	mov	r1, r3
     8f4:	e51b0008 	ldr	r0, [fp, #-8]
     8f8:	ebffff40 	bl	600 <write>
     8fc:	e1a00000 	nop			@ (mov r0, r0)
     900:	e24bd004 	sub	sp, fp, #4
     904:	e8bd8800 	pop	{fp, pc}

00000908 <printint>:
     908:	e92d4800 	push	{fp, lr}
     90c:	e28db004 	add	fp, sp, #4
     910:	e24dd030 	sub	sp, sp, #48	@ 0x30
     914:	e50b0028 	str	r0, [fp, #-40]	@ 0xffffffd8
     918:	e50b102c 	str	r1, [fp, #-44]	@ 0xffffffd4
     91c:	e50b2030 	str	r2, [fp, #-48]	@ 0xffffffd0
     920:	e50b3034 	str	r3, [fp, #-52]	@ 0xffffffcc
     924:	e3a03000 	mov	r3, #0
     928:	e50b300c 	str	r3, [fp, #-12]
     92c:	e51b3034 	ldr	r3, [fp, #-52]	@ 0xffffffcc
     930:	e3530000 	cmp	r3, #0
     934:	0a000008 	beq	95c <printint+0x54>
     938:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
     93c:	e3530000 	cmp	r3, #0
     940:	aa000005 	bge	95c <printint+0x54>
     944:	e3a03001 	mov	r3, #1
     948:	e50b300c 	str	r3, [fp, #-12]
     94c:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
     950:	e2633000 	rsb	r3, r3, #0
     954:	e50b3010 	str	r3, [fp, #-16]
     958:	ea000001 	b	964 <printint+0x5c>
     95c:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
     960:	e50b3010 	str	r3, [fp, #-16]
     964:	e3a03000 	mov	r3, #0
     968:	e50b3008 	str	r3, [fp, #-8]
     96c:	e51b2030 	ldr	r2, [fp, #-48]	@ 0xffffffd0
     970:	e51b3010 	ldr	r3, [fp, #-16]
     974:	e1a01002 	mov	r1, r2
     978:	e1a00003 	mov	r0, r3
     97c:	eb0001d5 	bl	10d8 <__aeabi_uidivmod>
     980:	e1a03001 	mov	r3, r1
     984:	e1a01003 	mov	r1, r3
     988:	e51b3008 	ldr	r3, [fp, #-8]
     98c:	e2832001 	add	r2, r3, #1
     990:	e50b2008 	str	r2, [fp, #-8]
     994:	e59f20a0 	ldr	r2, [pc, #160]	@ a3c <printint+0x134>
     998:	e7d22001 	ldrb	r2, [r2, r1]
     99c:	e2433004 	sub	r3, r3, #4
     9a0:	e083300b 	add	r3, r3, fp
     9a4:	e543201c 	strb	r2, [r3, #-28]	@ 0xffffffe4
     9a8:	e51b3030 	ldr	r3, [fp, #-48]	@ 0xffffffd0
     9ac:	e1a01003 	mov	r1, r3
     9b0:	e51b0010 	ldr	r0, [fp, #-16]
     9b4:	eb00018a 	bl	fe4 <__udivsi3>
     9b8:	e1a03000 	mov	r3, r0
     9bc:	e50b3010 	str	r3, [fp, #-16]
     9c0:	e51b3010 	ldr	r3, [fp, #-16]
     9c4:	e3530000 	cmp	r3, #0
     9c8:	1affffe7 	bne	96c <printint+0x64>
     9cc:	e51b300c 	ldr	r3, [fp, #-12]
     9d0:	e3530000 	cmp	r3, #0
     9d4:	0a00000e 	beq	a14 <printint+0x10c>
     9d8:	e51b3008 	ldr	r3, [fp, #-8]
     9dc:	e2832001 	add	r2, r3, #1
     9e0:	e50b2008 	str	r2, [fp, #-8]
     9e4:	e2433004 	sub	r3, r3, #4
     9e8:	e083300b 	add	r3, r3, fp
     9ec:	e3a0202d 	mov	r2, #45	@ 0x2d
     9f0:	e543201c 	strb	r2, [r3, #-28]	@ 0xffffffe4
     9f4:	ea000006 	b	a14 <printint+0x10c>
     9f8:	e24b2020 	sub	r2, fp, #32
     9fc:	e51b3008 	ldr	r3, [fp, #-8]
     a00:	e0823003 	add	r3, r2, r3
     a04:	e5d33000 	ldrb	r3, [r3]
     a08:	e1a01003 	mov	r1, r3
     a0c:	e51b0028 	ldr	r0, [fp, #-40]	@ 0xffffffd8
     a10:	ebffffae 	bl	8d0 <putc>
     a14:	e51b3008 	ldr	r3, [fp, #-8]
     a18:	e2433001 	sub	r3, r3, #1
     a1c:	e50b3008 	str	r3, [fp, #-8]
     a20:	e51b3008 	ldr	r3, [fp, #-8]
     a24:	e3530000 	cmp	r3, #0
     a28:	aafffff2 	bge	9f8 <printint+0xf0>
     a2c:	e1a00000 	nop			@ (mov r0, r0)
     a30:	e1a00000 	nop			@ (mov r0, r0)
     a34:	e24bd004 	sub	sp, fp, #4
     a38:	e8bd8800 	pop	{fp, pc}
     a3c:	00001124 	.word	0x00001124

00000a40 <printf>:
     a40:	e92d000e 	push	{r1, r2, r3}
     a44:	e92d4800 	push	{fp, lr}
     a48:	e28db004 	add	fp, sp, #4
     a4c:	e24dd024 	sub	sp, sp, #36	@ 0x24
     a50:	e50b0024 	str	r0, [fp, #-36]	@ 0xffffffdc
     a54:	e3a03000 	mov	r3, #0
     a58:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     a5c:	e28b3008 	add	r3, fp, #8
     a60:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     a64:	e3a03000 	mov	r3, #0
     a68:	e50b3010 	str	r3, [fp, #-16]
     a6c:	ea000074 	b	c44 <printf+0x204>
     a70:	e59b2004 	ldr	r2, [fp, #4]
     a74:	e51b3010 	ldr	r3, [fp, #-16]
     a78:	e0823003 	add	r3, r2, r3
     a7c:	e5d33000 	ldrb	r3, [r3]
     a80:	e50b301c 	str	r3, [fp, #-28]	@ 0xffffffe4
     a84:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
     a88:	e3530000 	cmp	r3, #0
     a8c:	1a00000b 	bne	ac0 <printf+0x80>
     a90:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     a94:	e3530025 	cmp	r3, #37	@ 0x25
     a98:	1a000002 	bne	aa8 <printf+0x68>
     a9c:	e3a03025 	mov	r3, #37	@ 0x25
     aa0:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     aa4:	ea000063 	b	c38 <printf+0x1f8>
     aa8:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     aac:	e6ef3073 	uxtb	r3, r3
     ab0:	e1a01003 	mov	r1, r3
     ab4:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     ab8:	ebffff84 	bl	8d0 <putc>
     abc:	ea00005d 	b	c38 <printf+0x1f8>
     ac0:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
     ac4:	e3530025 	cmp	r3, #37	@ 0x25
     ac8:	1a00005a 	bne	c38 <printf+0x1f8>
     acc:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     ad0:	e3530064 	cmp	r3, #100	@ 0x64
     ad4:	1a00000a 	bne	b04 <printf+0xc4>
     ad8:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     adc:	e5933000 	ldr	r3, [r3]
     ae0:	e1a01003 	mov	r1, r3
     ae4:	e3a03001 	mov	r3, #1
     ae8:	e3a0200a 	mov	r2, #10
     aec:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     af0:	ebffff84 	bl	908 <printint>
     af4:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     af8:	e2833004 	add	r3, r3, #4
     afc:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     b00:	ea00004a 	b	c30 <printf+0x1f0>
     b04:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     b08:	e3530078 	cmp	r3, #120	@ 0x78
     b0c:	0a000002 	beq	b1c <printf+0xdc>
     b10:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     b14:	e3530070 	cmp	r3, #112	@ 0x70
     b18:	1a00000a 	bne	b48 <printf+0x108>
     b1c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     b20:	e5933000 	ldr	r3, [r3]
     b24:	e1a01003 	mov	r1, r3
     b28:	e3a03000 	mov	r3, #0
     b2c:	e3a02010 	mov	r2, #16
     b30:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     b34:	ebffff73 	bl	908 <printint>
     b38:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     b3c:	e2833004 	add	r3, r3, #4
     b40:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     b44:	ea000039 	b	c30 <printf+0x1f0>
     b48:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     b4c:	e3530073 	cmp	r3, #115	@ 0x73
     b50:	1a000018 	bne	bb8 <printf+0x178>
     b54:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     b58:	e5933000 	ldr	r3, [r3]
     b5c:	e50b300c 	str	r3, [fp, #-12]
     b60:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     b64:	e2833004 	add	r3, r3, #4
     b68:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     b6c:	e51b300c 	ldr	r3, [fp, #-12]
     b70:	e3530000 	cmp	r3, #0
     b74:	1a00000a 	bne	ba4 <printf+0x164>
     b78:	e59f30f4 	ldr	r3, [pc, #244]	@ c74 <printf+0x234>
     b7c:	e50b300c 	str	r3, [fp, #-12]
     b80:	ea000007 	b	ba4 <printf+0x164>
     b84:	e51b300c 	ldr	r3, [fp, #-12]
     b88:	e5d33000 	ldrb	r3, [r3]
     b8c:	e1a01003 	mov	r1, r3
     b90:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     b94:	ebffff4d 	bl	8d0 <putc>
     b98:	e51b300c 	ldr	r3, [fp, #-12]
     b9c:	e2833001 	add	r3, r3, #1
     ba0:	e50b300c 	str	r3, [fp, #-12]
     ba4:	e51b300c 	ldr	r3, [fp, #-12]
     ba8:	e5d33000 	ldrb	r3, [r3]
     bac:	e3530000 	cmp	r3, #0
     bb0:	1afffff3 	bne	b84 <printf+0x144>
     bb4:	ea00001d 	b	c30 <printf+0x1f0>
     bb8:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     bbc:	e3530063 	cmp	r3, #99	@ 0x63
     bc0:	1a000009 	bne	bec <printf+0x1ac>
     bc4:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     bc8:	e5933000 	ldr	r3, [r3]
     bcc:	e6ef3073 	uxtb	r3, r3
     bd0:	e1a01003 	mov	r1, r3
     bd4:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     bd8:	ebffff3c 	bl	8d0 <putc>
     bdc:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     be0:	e2833004 	add	r3, r3, #4
     be4:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     be8:	ea000010 	b	c30 <printf+0x1f0>
     bec:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     bf0:	e3530025 	cmp	r3, #37	@ 0x25
     bf4:	1a000005 	bne	c10 <printf+0x1d0>
     bf8:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     bfc:	e6ef3073 	uxtb	r3, r3
     c00:	e1a01003 	mov	r1, r3
     c04:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     c08:	ebffff30 	bl	8d0 <putc>
     c0c:	ea000007 	b	c30 <printf+0x1f0>
     c10:	e3a01025 	mov	r1, #37	@ 0x25
     c14:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     c18:	ebffff2c 	bl	8d0 <putc>
     c1c:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     c20:	e6ef3073 	uxtb	r3, r3
     c24:	e1a01003 	mov	r1, r3
     c28:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     c2c:	ebffff27 	bl	8d0 <putc>
     c30:	e3a03000 	mov	r3, #0
     c34:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     c38:	e51b3010 	ldr	r3, [fp, #-16]
     c3c:	e2833001 	add	r3, r3, #1
     c40:	e50b3010 	str	r3, [fp, #-16]
     c44:	e59b2004 	ldr	r2, [fp, #4]
     c48:	e51b3010 	ldr	r3, [fp, #-16]
     c4c:	e0823003 	add	r3, r2, r3
     c50:	e5d33000 	ldrb	r3, [r3]
     c54:	e3530000 	cmp	r3, #0
     c58:	1affff84 	bne	a70 <printf+0x30>
     c5c:	e1a00000 	nop			@ (mov r0, r0)
     c60:	e1a00000 	nop			@ (mov r0, r0)
     c64:	e24bd004 	sub	sp, fp, #4
     c68:	e8bd4800 	pop	{fp, lr}
     c6c:	e28dd00c 	add	sp, sp, #12
     c70:	e12fff1e 	bx	lr
     c74:	0000111c 	.word	0x0000111c

00000c78 <free>:
     c78:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     c7c:	e28db000 	add	fp, sp, #0
     c80:	e24dd014 	sub	sp, sp, #20
     c84:	e50b0010 	str	r0, [fp, #-16]
     c88:	e51b3010 	ldr	r3, [fp, #-16]
     c8c:	e2433008 	sub	r3, r3, #8
     c90:	e50b300c 	str	r3, [fp, #-12]
     c94:	e59f3154 	ldr	r3, [pc, #340]	@ df0 <free+0x178>
     c98:	e5933000 	ldr	r3, [r3]
     c9c:	e50b3008 	str	r3, [fp, #-8]
     ca0:	ea000010 	b	ce8 <free+0x70>
     ca4:	e51b3008 	ldr	r3, [fp, #-8]
     ca8:	e5933000 	ldr	r3, [r3]
     cac:	e51b2008 	ldr	r2, [fp, #-8]
     cb0:	e1520003 	cmp	r2, r3
     cb4:	3a000008 	bcc	cdc <free+0x64>
     cb8:	e51b200c 	ldr	r2, [fp, #-12]
     cbc:	e51b3008 	ldr	r3, [fp, #-8]
     cc0:	e1520003 	cmp	r2, r3
     cc4:	8a000010 	bhi	d0c <free+0x94>
     cc8:	e51b3008 	ldr	r3, [fp, #-8]
     ccc:	e5933000 	ldr	r3, [r3]
     cd0:	e51b200c 	ldr	r2, [fp, #-12]
     cd4:	e1520003 	cmp	r2, r3
     cd8:	3a00000b 	bcc	d0c <free+0x94>
     cdc:	e51b3008 	ldr	r3, [fp, #-8]
     ce0:	e5933000 	ldr	r3, [r3]
     ce4:	e50b3008 	str	r3, [fp, #-8]
     ce8:	e51b200c 	ldr	r2, [fp, #-12]
     cec:	e51b3008 	ldr	r3, [fp, #-8]
     cf0:	e1520003 	cmp	r2, r3
     cf4:	9affffea 	bls	ca4 <free+0x2c>
     cf8:	e51b3008 	ldr	r3, [fp, #-8]
     cfc:	e5933000 	ldr	r3, [r3]
     d00:	e51b200c 	ldr	r2, [fp, #-12]
     d04:	e1520003 	cmp	r2, r3
     d08:	2affffe5 	bcs	ca4 <free+0x2c>
     d0c:	e51b300c 	ldr	r3, [fp, #-12]
     d10:	e5933004 	ldr	r3, [r3, #4]
     d14:	e1a03183 	lsl	r3, r3, #3
     d18:	e51b200c 	ldr	r2, [fp, #-12]
     d1c:	e0822003 	add	r2, r2, r3
     d20:	e51b3008 	ldr	r3, [fp, #-8]
     d24:	e5933000 	ldr	r3, [r3]
     d28:	e1520003 	cmp	r2, r3
     d2c:	1a00000d 	bne	d68 <free+0xf0>
     d30:	e51b300c 	ldr	r3, [fp, #-12]
     d34:	e5932004 	ldr	r2, [r3, #4]
     d38:	e51b3008 	ldr	r3, [fp, #-8]
     d3c:	e5933000 	ldr	r3, [r3]
     d40:	e5933004 	ldr	r3, [r3, #4]
     d44:	e0822003 	add	r2, r2, r3
     d48:	e51b300c 	ldr	r3, [fp, #-12]
     d4c:	e5832004 	str	r2, [r3, #4]
     d50:	e51b3008 	ldr	r3, [fp, #-8]
     d54:	e5933000 	ldr	r3, [r3]
     d58:	e5932000 	ldr	r2, [r3]
     d5c:	e51b300c 	ldr	r3, [fp, #-12]
     d60:	e5832000 	str	r2, [r3]
     d64:	ea000003 	b	d78 <free+0x100>
     d68:	e51b3008 	ldr	r3, [fp, #-8]
     d6c:	e5932000 	ldr	r2, [r3]
     d70:	e51b300c 	ldr	r3, [fp, #-12]
     d74:	e5832000 	str	r2, [r3]
     d78:	e51b3008 	ldr	r3, [fp, #-8]
     d7c:	e5933004 	ldr	r3, [r3, #4]
     d80:	e1a03183 	lsl	r3, r3, #3
     d84:	e51b2008 	ldr	r2, [fp, #-8]
     d88:	e0823003 	add	r3, r2, r3
     d8c:	e51b200c 	ldr	r2, [fp, #-12]
     d90:	e1520003 	cmp	r2, r3
     d94:	1a00000b 	bne	dc8 <free+0x150>
     d98:	e51b3008 	ldr	r3, [fp, #-8]
     d9c:	e5932004 	ldr	r2, [r3, #4]
     da0:	e51b300c 	ldr	r3, [fp, #-12]
     da4:	e5933004 	ldr	r3, [r3, #4]
     da8:	e0822003 	add	r2, r2, r3
     dac:	e51b3008 	ldr	r3, [fp, #-8]
     db0:	e5832004 	str	r2, [r3, #4]
     db4:	e51b300c 	ldr	r3, [fp, #-12]
     db8:	e5932000 	ldr	r2, [r3]
     dbc:	e51b3008 	ldr	r3, [fp, #-8]
     dc0:	e5832000 	str	r2, [r3]
     dc4:	ea000002 	b	dd4 <free+0x15c>
     dc8:	e51b3008 	ldr	r3, [fp, #-8]
     dcc:	e51b200c 	ldr	r2, [fp, #-12]
     dd0:	e5832000 	str	r2, [r3]
     dd4:	e59f2014 	ldr	r2, [pc, #20]	@ df0 <free+0x178>
     dd8:	e51b3008 	ldr	r3, [fp, #-8]
     ddc:	e5823000 	str	r3, [r2]
     de0:	e1a00000 	nop			@ (mov r0, r0)
     de4:	e28bd000 	add	sp, fp, #0
     de8:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     dec:	e12fff1e 	bx	lr
     df0:	00001140 	.word	0x00001140

00000df4 <morecore>:
     df4:	e92d4800 	push	{fp, lr}
     df8:	e28db004 	add	fp, sp, #4
     dfc:	e24dd010 	sub	sp, sp, #16
     e00:	e50b0010 	str	r0, [fp, #-16]
     e04:	e51b3010 	ldr	r3, [fp, #-16]
     e08:	e3530a01 	cmp	r3, #4096	@ 0x1000
     e0c:	2a000001 	bcs	e18 <morecore+0x24>
     e10:	e3a03a01 	mov	r3, #4096	@ 0x1000
     e14:	e50b3010 	str	r3, [fp, #-16]
     e18:	e51b3010 	ldr	r3, [fp, #-16]
     e1c:	e1a03183 	lsl	r3, r3, #3
     e20:	e1a00003 	mov	r0, r3
     e24:	ebfffe6a 	bl	7d4 <sbrk>
     e28:	e50b0008 	str	r0, [fp, #-8]
     e2c:	e51b3008 	ldr	r3, [fp, #-8]
     e30:	e3730001 	cmn	r3, #1
     e34:	1a000001 	bne	e40 <morecore+0x4c>
     e38:	e3a03000 	mov	r3, #0
     e3c:	ea00000a 	b	e6c <morecore+0x78>
     e40:	e51b3008 	ldr	r3, [fp, #-8]
     e44:	e50b300c 	str	r3, [fp, #-12]
     e48:	e51b300c 	ldr	r3, [fp, #-12]
     e4c:	e51b2010 	ldr	r2, [fp, #-16]
     e50:	e5832004 	str	r2, [r3, #4]
     e54:	e51b300c 	ldr	r3, [fp, #-12]
     e58:	e2833008 	add	r3, r3, #8
     e5c:	e1a00003 	mov	r0, r3
     e60:	ebffff84 	bl	c78 <free>
     e64:	e59f300c 	ldr	r3, [pc, #12]	@ e78 <morecore+0x84>
     e68:	e5933000 	ldr	r3, [r3]
     e6c:	e1a00003 	mov	r0, r3
     e70:	e24bd004 	sub	sp, fp, #4
     e74:	e8bd8800 	pop	{fp, pc}
     e78:	00001140 	.word	0x00001140

00000e7c <malloc>:
     e7c:	e92d4800 	push	{fp, lr}
     e80:	e28db004 	add	fp, sp, #4
     e84:	e24dd018 	sub	sp, sp, #24
     e88:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
     e8c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     e90:	e2833007 	add	r3, r3, #7
     e94:	e1a031a3 	lsr	r3, r3, #3
     e98:	e2833001 	add	r3, r3, #1
     e9c:	e50b3010 	str	r3, [fp, #-16]
     ea0:	e59f3134 	ldr	r3, [pc, #308]	@ fdc <malloc+0x160>
     ea4:	e5933000 	ldr	r3, [r3]
     ea8:	e50b300c 	str	r3, [fp, #-12]
     eac:	e51b300c 	ldr	r3, [fp, #-12]
     eb0:	e3530000 	cmp	r3, #0
     eb4:	1a00000b 	bne	ee8 <malloc+0x6c>
     eb8:	e59f3120 	ldr	r3, [pc, #288]	@ fe0 <malloc+0x164>
     ebc:	e50b300c 	str	r3, [fp, #-12]
     ec0:	e59f2114 	ldr	r2, [pc, #276]	@ fdc <malloc+0x160>
     ec4:	e51b300c 	ldr	r3, [fp, #-12]
     ec8:	e5823000 	str	r3, [r2]
     ecc:	e59f3108 	ldr	r3, [pc, #264]	@ fdc <malloc+0x160>
     ed0:	e5933000 	ldr	r3, [r3]
     ed4:	e59f2104 	ldr	r2, [pc, #260]	@ fe0 <malloc+0x164>
     ed8:	e5823000 	str	r3, [r2]
     edc:	e59f30fc 	ldr	r3, [pc, #252]	@ fe0 <malloc+0x164>
     ee0:	e3a02000 	mov	r2, #0
     ee4:	e5832004 	str	r2, [r3, #4]
     ee8:	e51b300c 	ldr	r3, [fp, #-12]
     eec:	e5933000 	ldr	r3, [r3]
     ef0:	e50b3008 	str	r3, [fp, #-8]
     ef4:	e51b3008 	ldr	r3, [fp, #-8]
     ef8:	e5933004 	ldr	r3, [r3, #4]
     efc:	e51b2010 	ldr	r2, [fp, #-16]
     f00:	e1520003 	cmp	r2, r3
     f04:	8a00001e 	bhi	f84 <malloc+0x108>
     f08:	e51b3008 	ldr	r3, [fp, #-8]
     f0c:	e5933004 	ldr	r3, [r3, #4]
     f10:	e51b2010 	ldr	r2, [fp, #-16]
     f14:	e1520003 	cmp	r2, r3
     f18:	1a000004 	bne	f30 <malloc+0xb4>
     f1c:	e51b3008 	ldr	r3, [fp, #-8]
     f20:	e5932000 	ldr	r2, [r3]
     f24:	e51b300c 	ldr	r3, [fp, #-12]
     f28:	e5832000 	str	r2, [r3]
     f2c:	ea00000e 	b	f6c <malloc+0xf0>
     f30:	e51b3008 	ldr	r3, [fp, #-8]
     f34:	e5932004 	ldr	r2, [r3, #4]
     f38:	e51b3010 	ldr	r3, [fp, #-16]
     f3c:	e0422003 	sub	r2, r2, r3
     f40:	e51b3008 	ldr	r3, [fp, #-8]
     f44:	e5832004 	str	r2, [r3, #4]
     f48:	e51b3008 	ldr	r3, [fp, #-8]
     f4c:	e5933004 	ldr	r3, [r3, #4]
     f50:	e1a03183 	lsl	r3, r3, #3
     f54:	e51b2008 	ldr	r2, [fp, #-8]
     f58:	e0823003 	add	r3, r2, r3
     f5c:	e50b3008 	str	r3, [fp, #-8]
     f60:	e51b3008 	ldr	r3, [fp, #-8]
     f64:	e51b2010 	ldr	r2, [fp, #-16]
     f68:	e5832004 	str	r2, [r3, #4]
     f6c:	e59f2068 	ldr	r2, [pc, #104]	@ fdc <malloc+0x160>
     f70:	e51b300c 	ldr	r3, [fp, #-12]
     f74:	e5823000 	str	r3, [r2]
     f78:	e51b3008 	ldr	r3, [fp, #-8]
     f7c:	e2833008 	add	r3, r3, #8
     f80:	ea000012 	b	fd0 <malloc+0x154>
     f84:	e59f3050 	ldr	r3, [pc, #80]	@ fdc <malloc+0x160>
     f88:	e5933000 	ldr	r3, [r3]
     f8c:	e51b2008 	ldr	r2, [fp, #-8]
     f90:	e1520003 	cmp	r2, r3
     f94:	1a000007 	bne	fb8 <malloc+0x13c>
     f98:	e51b0010 	ldr	r0, [fp, #-16]
     f9c:	ebffff94 	bl	df4 <morecore>
     fa0:	e50b0008 	str	r0, [fp, #-8]
     fa4:	e51b3008 	ldr	r3, [fp, #-8]
     fa8:	e3530000 	cmp	r3, #0
     fac:	1a000001 	bne	fb8 <malloc+0x13c>
     fb0:	e3a03000 	mov	r3, #0
     fb4:	ea000005 	b	fd0 <malloc+0x154>
     fb8:	e51b3008 	ldr	r3, [fp, #-8]
     fbc:	e50b300c 	str	r3, [fp, #-12]
     fc0:	e51b3008 	ldr	r3, [fp, #-8]
     fc4:	e5933000 	ldr	r3, [r3]
     fc8:	e50b3008 	str	r3, [fp, #-8]
     fcc:	eaffffc8 	b	ef4 <malloc+0x78>
     fd0:	e1a00003 	mov	r0, r3
     fd4:	e24bd004 	sub	sp, fp, #4
     fd8:	e8bd8800 	pop	{fp, pc}
     fdc:	00001140 	.word	0x00001140
     fe0:	00001138 	.word	0x00001138

00000fe4 <__udivsi3>:
     fe4:	e2512001 	subs	r2, r1, #1
     fe8:	012fff1e 	bxeq	lr
     fec:	3a000036 	bcc	10cc <__udivsi3+0xe8>
     ff0:	e1500001 	cmp	r0, r1
     ff4:	9a000022 	bls	1084 <__udivsi3+0xa0>
     ff8:	e1110002 	tst	r1, r2
     ffc:	0a000023 	beq	1090 <__udivsi3+0xac>
    1000:	e311020e 	tst	r1, #-536870912	@ 0xe0000000
    1004:	01a01181 	lsleq	r1, r1, #3
    1008:	03a03008 	moveq	r3, #8
    100c:	13a03001 	movne	r3, #1
    1010:	e3510201 	cmp	r1, #268435456	@ 0x10000000
    1014:	31510000 	cmpcc	r1, r0
    1018:	31a01201 	lslcc	r1, r1, #4
    101c:	31a03203 	lslcc	r3, r3, #4
    1020:	3afffffa 	bcc	1010 <__udivsi3+0x2c>
    1024:	e3510102 	cmp	r1, #-2147483648	@ 0x80000000
    1028:	31510000 	cmpcc	r1, r0
    102c:	31a01081 	lslcc	r1, r1, #1
    1030:	31a03083 	lslcc	r3, r3, #1
    1034:	3afffffa 	bcc	1024 <__udivsi3+0x40>
    1038:	e3a02000 	mov	r2, #0
    103c:	e1500001 	cmp	r0, r1
    1040:	20400001 	subcs	r0, r0, r1
    1044:	21822003 	orrcs	r2, r2, r3
    1048:	e15000a1 	cmp	r0, r1, lsr #1
    104c:	204000a1 	subcs	r0, r0, r1, lsr #1
    1050:	218220a3 	orrcs	r2, r2, r3, lsr #1
    1054:	e1500121 	cmp	r0, r1, lsr #2
    1058:	20400121 	subcs	r0, r0, r1, lsr #2
    105c:	21822123 	orrcs	r2, r2, r3, lsr #2
    1060:	e15001a1 	cmp	r0, r1, lsr #3
    1064:	204001a1 	subcs	r0, r0, r1, lsr #3
    1068:	218221a3 	orrcs	r2, r2, r3, lsr #3
    106c:	e3500000 	cmp	r0, #0
    1070:	11b03223 	lsrsne	r3, r3, #4
    1074:	11a01221 	lsrne	r1, r1, #4
    1078:	1affffef 	bne	103c <__udivsi3+0x58>
    107c:	e1a00002 	mov	r0, r2
    1080:	e12fff1e 	bx	lr
    1084:	03a00001 	moveq	r0, #1
    1088:	13a00000 	movne	r0, #0
    108c:	e12fff1e 	bx	lr
    1090:	e3510801 	cmp	r1, #65536	@ 0x10000
    1094:	21a01821 	lsrcs	r1, r1, #16
    1098:	23a02010 	movcs	r2, #16
    109c:	33a02000 	movcc	r2, #0
    10a0:	e3510c01 	cmp	r1, #256	@ 0x100
    10a4:	21a01421 	lsrcs	r1, r1, #8
    10a8:	22822008 	addcs	r2, r2, #8
    10ac:	e3510010 	cmp	r1, #16
    10b0:	21a01221 	lsrcs	r1, r1, #4
    10b4:	22822004 	addcs	r2, r2, #4
    10b8:	e3510004 	cmp	r1, #4
    10bc:	82822003 	addhi	r2, r2, #3
    10c0:	908220a1 	addls	r2, r2, r1, lsr #1
    10c4:	e1a00230 	lsr	r0, r0, r2
    10c8:	e12fff1e 	bx	lr
    10cc:	e3500000 	cmp	r0, #0
    10d0:	13e00000 	mvnne	r0, #0
    10d4:	ea000007 	b	10f8 <__aeabi_idiv0>

000010d8 <__aeabi_uidivmod>:
    10d8:	e3510000 	cmp	r1, #0
    10dc:	0afffffa 	beq	10cc <__udivsi3+0xe8>
    10e0:	e92d4003 	push	{r0, r1, lr}
    10e4:	ebffffbe 	bl	fe4 <__udivsi3>
    10e8:	e8bd4006 	pop	{r1, r2, lr}
    10ec:	e0030092 	mul	r3, r2, r0
    10f0:	e0411003 	sub	r1, r1, r3
    10f4:	e12fff1e 	bx	lr

000010f8 <__aeabi_idiv0>:
    10f8:	e12fff1e 	bx	lr
