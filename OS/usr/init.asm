
_init:     file format elf32-littlearm


Disassembly of section .text:

00000000 <main>:
       0:	e92d4800 	push	{fp, lr}
       4:	e28db004 	add	fp, sp, #4
       8:	e24dd008 	sub	sp, sp, #8
       c:	e3a01002 	mov	r1, #2
      10:	e59f00c4 	ldr	r0, [pc, #196]	; dc <main+0xdc>
      14:	eb0001bd 	bl	710 <open>
      18:	e1a03000 	mov	r3, r0
      1c:	e3530000 	cmp	r3, #0
      20:	aa000006 	bge	40 <main+0x40>
      24:	e3a02001 	mov	r2, #1
      28:	e3a01001 	mov	r1, #1
      2c:	e59f00a8 	ldr	r0, [pc, #168]	; dc <main+0xdc>
      30:	eb0001bf 	bl	734 <mknod>
      34:	e3a01002 	mov	r1, #2
      38:	e59f009c 	ldr	r0, [pc, #156]	; dc <main+0xdc>
      3c:	eb0001b3 	bl	710 <open>
      40:	e3a00000 	mov	r0, #0
      44:	eb0001f0 	bl	80c <dup>
      48:	e3a00000 	mov	r0, #0
      4c:	eb0001ee 	bl	80c <dup>
      50:	e59f1088 	ldr	r1, [pc, #136]	; e0 <main+0xe0>
      54:	e3a00001 	mov	r0, #1
      58:	eb00027d 	bl	a54 <printf>
      5c:	eb00015a 	bl	5cc <fork>
      60:	e50b0008 	str	r0, [fp, #-8]
      64:	e51b3008 	ldr	r3, [fp, #-8]
      68:	e3530000 	cmp	r3, #0
      6c:	aa000003 	bge	80 <main+0x80>
      70:	e59f106c 	ldr	r1, [pc, #108]	; e4 <main+0xe4>
      74:	e3a00001 	mov	r0, #1
      78:	eb000275 	bl	a54 <printf>
      7c:	eb00015b 	bl	5f0 <exit>
      80:	e51b3008 	ldr	r3, [fp, #-8]
      84:	e3530000 	cmp	r3, #0
      88:	1a000009 	bne	b4 <main+0xb4>
      8c:	e59f1054 	ldr	r1, [pc, #84]	; e8 <main+0xe8>
      90:	e59f0054 	ldr	r0, [pc, #84]	; ec <main+0xec>
      94:	eb000194 	bl	6ec <exec>
      98:	e59f1050 	ldr	r1, [pc, #80]	; f0 <main+0xf0>
      9c:	e3a00001 	mov	r0, #1
      a0:	eb00026b 	bl	a54 <printf>
      a4:	eb000151 	bl	5f0 <exit>
      a8:	e59f1044 	ldr	r1, [pc, #68]	; f4 <main+0xf4>
      ac:	e3a00001 	mov	r0, #1
      b0:	eb000267 	bl	a54 <printf>
      b4:	eb000156 	bl	614 <wait>
      b8:	e50b000c 	str	r0, [fp, #-12]
      bc:	e51b300c 	ldr	r3, [fp, #-12]
      c0:	e3530000 	cmp	r3, #0
      c4:	baffffe1 	blt	50 <main+0x50>
      c8:	e51b200c 	ldr	r2, [fp, #-12]
      cc:	e51b3008 	ldr	r3, [fp, #-8]
      d0:	e1520003 	cmp	r2, r3
      d4:	1afffff3 	bne	a8 <main+0xa8>
      d8:	eaffffdc 	b	50 <main+0x50>
      dc:	00001114 	.word	0x00001114
      e0:	0000111c 	.word	0x0000111c
      e4:	00001130 	.word	0x00001130
      e8:	00001170 	.word	0x00001170
      ec:	00001110 	.word	0x00001110
      f0:	00001144 	.word	0x00001144
      f4:	0000115c 	.word	0x0000115c

000000f8 <strcpy>:
      f8:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
      fc:	e28db000 	add	fp, sp, #0
     100:	e24dd014 	sub	sp, sp, #20
     104:	e50b0010 	str	r0, [fp, #-16]
     108:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
     10c:	e51b3010 	ldr	r3, [fp, #-16]
     110:	e50b3008 	str	r3, [fp, #-8]
     114:	e1a00000 	nop			; (mov r0, r0)
     118:	e51b2014 	ldr	r2, [fp, #-20]	; 0xffffffec
     11c:	e2823001 	add	r3, r2, #1
     120:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
     124:	e51b3010 	ldr	r3, [fp, #-16]
     128:	e2831001 	add	r1, r3, #1
     12c:	e50b1010 	str	r1, [fp, #-16]
     130:	e5d22000 	ldrb	r2, [r2]
     134:	e5c32000 	strb	r2, [r3]
     138:	e5d33000 	ldrb	r3, [r3]
     13c:	e3530000 	cmp	r3, #0
     140:	1afffff4 	bne	118 <strcpy+0x20>
     144:	e51b3008 	ldr	r3, [fp, #-8]
     148:	e1a00003 	mov	r0, r3
     14c:	e28bd000 	add	sp, fp, #0
     150:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     154:	e12fff1e 	bx	lr

00000158 <strcmp>:
     158:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     15c:	e28db000 	add	fp, sp, #0
     160:	e24dd00c 	sub	sp, sp, #12
     164:	e50b0008 	str	r0, [fp, #-8]
     168:	e50b100c 	str	r1, [fp, #-12]
     16c:	ea000005 	b	188 <strcmp+0x30>
     170:	e51b3008 	ldr	r3, [fp, #-8]
     174:	e2833001 	add	r3, r3, #1
     178:	e50b3008 	str	r3, [fp, #-8]
     17c:	e51b300c 	ldr	r3, [fp, #-12]
     180:	e2833001 	add	r3, r3, #1
     184:	e50b300c 	str	r3, [fp, #-12]
     188:	e51b3008 	ldr	r3, [fp, #-8]
     18c:	e5d33000 	ldrb	r3, [r3]
     190:	e3530000 	cmp	r3, #0
     194:	0a000005 	beq	1b0 <strcmp+0x58>
     198:	e51b3008 	ldr	r3, [fp, #-8]
     19c:	e5d32000 	ldrb	r2, [r3]
     1a0:	e51b300c 	ldr	r3, [fp, #-12]
     1a4:	e5d33000 	ldrb	r3, [r3]
     1a8:	e1520003 	cmp	r2, r3
     1ac:	0affffef 	beq	170 <strcmp+0x18>
     1b0:	e51b3008 	ldr	r3, [fp, #-8]
     1b4:	e5d33000 	ldrb	r3, [r3]
     1b8:	e1a02003 	mov	r2, r3
     1bc:	e51b300c 	ldr	r3, [fp, #-12]
     1c0:	e5d33000 	ldrb	r3, [r3]
     1c4:	e0423003 	sub	r3, r2, r3
     1c8:	e1a00003 	mov	r0, r3
     1cc:	e28bd000 	add	sp, fp, #0
     1d0:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     1d4:	e12fff1e 	bx	lr

000001d8 <strlen>:
     1d8:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     1dc:	e28db000 	add	fp, sp, #0
     1e0:	e24dd014 	sub	sp, sp, #20
     1e4:	e50b0010 	str	r0, [fp, #-16]
     1e8:	e3a03000 	mov	r3, #0
     1ec:	e50b3008 	str	r3, [fp, #-8]
     1f0:	ea000002 	b	200 <strlen+0x28>
     1f4:	e51b3008 	ldr	r3, [fp, #-8]
     1f8:	e2833001 	add	r3, r3, #1
     1fc:	e50b3008 	str	r3, [fp, #-8]
     200:	e51b3008 	ldr	r3, [fp, #-8]
     204:	e51b2010 	ldr	r2, [fp, #-16]
     208:	e0823003 	add	r3, r2, r3
     20c:	e5d33000 	ldrb	r3, [r3]
     210:	e3530000 	cmp	r3, #0
     214:	1afffff6 	bne	1f4 <strlen+0x1c>
     218:	e51b3008 	ldr	r3, [fp, #-8]
     21c:	e1a00003 	mov	r0, r3
     220:	e28bd000 	add	sp, fp, #0
     224:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     228:	e12fff1e 	bx	lr

0000022c <memset>:
     22c:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     230:	e28db000 	add	fp, sp, #0
     234:	e24dd024 	sub	sp, sp, #36	; 0x24
     238:	e50b0018 	str	r0, [fp, #-24]	; 0xffffffe8
     23c:	e50b101c 	str	r1, [fp, #-28]	; 0xffffffe4
     240:	e50b2020 	str	r2, [fp, #-32]	; 0xffffffe0
     244:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     248:	e50b3008 	str	r3, [fp, #-8]
     24c:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     250:	e54b300d 	strb	r3, [fp, #-13]
     254:	e55b300d 	ldrb	r3, [fp, #-13]
     258:	e1a02c03 	lsl	r2, r3, #24
     25c:	e55b300d 	ldrb	r3, [fp, #-13]
     260:	e1a03803 	lsl	r3, r3, #16
     264:	e1822003 	orr	r2, r2, r3
     268:	e55b300d 	ldrb	r3, [fp, #-13]
     26c:	e1a03403 	lsl	r3, r3, #8
     270:	e1822003 	orr	r2, r2, r3
     274:	e55b300d 	ldrb	r3, [fp, #-13]
     278:	e1823003 	orr	r3, r2, r3
     27c:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
     280:	ea000008 	b	2a8 <memset+0x7c>
     284:	e51b3008 	ldr	r3, [fp, #-8]
     288:	e55b200d 	ldrb	r2, [fp, #-13]
     28c:	e5c32000 	strb	r2, [r3]
     290:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
     294:	e2433001 	sub	r3, r3, #1
     298:	e50b3020 	str	r3, [fp, #-32]	; 0xffffffe0
     29c:	e51b3008 	ldr	r3, [fp, #-8]
     2a0:	e2833001 	add	r3, r3, #1
     2a4:	e50b3008 	str	r3, [fp, #-8]
     2a8:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
     2ac:	e3530000 	cmp	r3, #0
     2b0:	0a000003 	beq	2c4 <memset+0x98>
     2b4:	e51b3008 	ldr	r3, [fp, #-8]
     2b8:	e2033003 	and	r3, r3, #3
     2bc:	e3530000 	cmp	r3, #0
     2c0:	1affffef 	bne	284 <memset+0x58>
     2c4:	e51b3008 	ldr	r3, [fp, #-8]
     2c8:	e50b300c 	str	r3, [fp, #-12]
     2cc:	ea000008 	b	2f4 <memset+0xc8>
     2d0:	e51b300c 	ldr	r3, [fp, #-12]
     2d4:	e51b2014 	ldr	r2, [fp, #-20]	; 0xffffffec
     2d8:	e5832000 	str	r2, [r3]
     2dc:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
     2e0:	e2433004 	sub	r3, r3, #4
     2e4:	e50b3020 	str	r3, [fp, #-32]	; 0xffffffe0
     2e8:	e51b300c 	ldr	r3, [fp, #-12]
     2ec:	e2833004 	add	r3, r3, #4
     2f0:	e50b300c 	str	r3, [fp, #-12]
     2f4:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
     2f8:	e3530003 	cmp	r3, #3
     2fc:	8afffff3 	bhi	2d0 <memset+0xa4>
     300:	e51b300c 	ldr	r3, [fp, #-12]
     304:	e50b3008 	str	r3, [fp, #-8]
     308:	ea000008 	b	330 <memset+0x104>
     30c:	e51b3008 	ldr	r3, [fp, #-8]
     310:	e55b200d 	ldrb	r2, [fp, #-13]
     314:	e5c32000 	strb	r2, [r3]
     318:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
     31c:	e2433001 	sub	r3, r3, #1
     320:	e50b3020 	str	r3, [fp, #-32]	; 0xffffffe0
     324:	e51b3008 	ldr	r3, [fp, #-8]
     328:	e2833001 	add	r3, r3, #1
     32c:	e50b3008 	str	r3, [fp, #-8]
     330:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
     334:	e3530000 	cmp	r3, #0
     338:	1afffff3 	bne	30c <memset+0xe0>
     33c:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     340:	e1a00003 	mov	r0, r3
     344:	e28bd000 	add	sp, fp, #0
     348:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     34c:	e12fff1e 	bx	lr

00000350 <strchr>:
     350:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     354:	e28db000 	add	fp, sp, #0
     358:	e24dd00c 	sub	sp, sp, #12
     35c:	e50b0008 	str	r0, [fp, #-8]
     360:	e1a03001 	mov	r3, r1
     364:	e54b3009 	strb	r3, [fp, #-9]
     368:	ea000009 	b	394 <strchr+0x44>
     36c:	e51b3008 	ldr	r3, [fp, #-8]
     370:	e5d33000 	ldrb	r3, [r3]
     374:	e55b2009 	ldrb	r2, [fp, #-9]
     378:	e1520003 	cmp	r2, r3
     37c:	1a000001 	bne	388 <strchr+0x38>
     380:	e51b3008 	ldr	r3, [fp, #-8]
     384:	ea000007 	b	3a8 <strchr+0x58>
     388:	e51b3008 	ldr	r3, [fp, #-8]
     38c:	e2833001 	add	r3, r3, #1
     390:	e50b3008 	str	r3, [fp, #-8]
     394:	e51b3008 	ldr	r3, [fp, #-8]
     398:	e5d33000 	ldrb	r3, [r3]
     39c:	e3530000 	cmp	r3, #0
     3a0:	1afffff1 	bne	36c <strchr+0x1c>
     3a4:	e3a03000 	mov	r3, #0
     3a8:	e1a00003 	mov	r0, r3
     3ac:	e28bd000 	add	sp, fp, #0
     3b0:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     3b4:	e12fff1e 	bx	lr

000003b8 <gets>:
     3b8:	e92d4800 	push	{fp, lr}
     3bc:	e28db004 	add	fp, sp, #4
     3c0:	e24dd018 	sub	sp, sp, #24
     3c4:	e50b0018 	str	r0, [fp, #-24]	; 0xffffffe8
     3c8:	e50b101c 	str	r1, [fp, #-28]	; 0xffffffe4
     3cc:	e3a03000 	mov	r3, #0
     3d0:	e50b3008 	str	r3, [fp, #-8]
     3d4:	ea000016 	b	434 <gets+0x7c>
     3d8:	e24b300d 	sub	r3, fp, #13
     3dc:	e3a02001 	mov	r2, #1
     3e0:	e1a01003 	mov	r1, r3
     3e4:	e3a00000 	mov	r0, #0
     3e8:	eb00009b 	bl	65c <read>
     3ec:	e50b000c 	str	r0, [fp, #-12]
     3f0:	e51b300c 	ldr	r3, [fp, #-12]
     3f4:	e3530000 	cmp	r3, #0
     3f8:	da000013 	ble	44c <gets+0x94>
     3fc:	e51b3008 	ldr	r3, [fp, #-8]
     400:	e2832001 	add	r2, r3, #1
     404:	e50b2008 	str	r2, [fp, #-8]
     408:	e1a02003 	mov	r2, r3
     40c:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     410:	e0833002 	add	r3, r3, r2
     414:	e55b200d 	ldrb	r2, [fp, #-13]
     418:	e5c32000 	strb	r2, [r3]
     41c:	e55b300d 	ldrb	r3, [fp, #-13]
     420:	e353000a 	cmp	r3, #10
     424:	0a000009 	beq	450 <gets+0x98>
     428:	e55b300d 	ldrb	r3, [fp, #-13]
     42c:	e353000d 	cmp	r3, #13
     430:	0a000006 	beq	450 <gets+0x98>
     434:	e51b3008 	ldr	r3, [fp, #-8]
     438:	e2833001 	add	r3, r3, #1
     43c:	e51b201c 	ldr	r2, [fp, #-28]	; 0xffffffe4
     440:	e1520003 	cmp	r2, r3
     444:	caffffe3 	bgt	3d8 <gets+0x20>
     448:	ea000000 	b	450 <gets+0x98>
     44c:	e1a00000 	nop			; (mov r0, r0)
     450:	e51b3008 	ldr	r3, [fp, #-8]
     454:	e51b2018 	ldr	r2, [fp, #-24]	; 0xffffffe8
     458:	e0823003 	add	r3, r2, r3
     45c:	e3a02000 	mov	r2, #0
     460:	e5c32000 	strb	r2, [r3]
     464:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     468:	e1a00003 	mov	r0, r3
     46c:	e24bd004 	sub	sp, fp, #4
     470:	e8bd8800 	pop	{fp, pc}

00000474 <stat>:
     474:	e92d4800 	push	{fp, lr}
     478:	e28db004 	add	fp, sp, #4
     47c:	e24dd010 	sub	sp, sp, #16
     480:	e50b0010 	str	r0, [fp, #-16]
     484:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
     488:	e3a01000 	mov	r1, #0
     48c:	e51b0010 	ldr	r0, [fp, #-16]
     490:	eb00009e 	bl	710 <open>
     494:	e50b0008 	str	r0, [fp, #-8]
     498:	e51b3008 	ldr	r3, [fp, #-8]
     49c:	e3530000 	cmp	r3, #0
     4a0:	aa000001 	bge	4ac <stat+0x38>
     4a4:	e3e03000 	mvn	r3, #0
     4a8:	ea000006 	b	4c8 <stat+0x54>
     4ac:	e51b1014 	ldr	r1, [fp, #-20]	; 0xffffffec
     4b0:	e51b0008 	ldr	r0, [fp, #-8]
     4b4:	eb0000b0 	bl	77c <fstat>
     4b8:	e50b000c 	str	r0, [fp, #-12]
     4bc:	e51b0008 	ldr	r0, [fp, #-8]
     4c0:	eb000077 	bl	6a4 <close>
     4c4:	e51b300c 	ldr	r3, [fp, #-12]
     4c8:	e1a00003 	mov	r0, r3
     4cc:	e24bd004 	sub	sp, fp, #4
     4d0:	e8bd8800 	pop	{fp, pc}

000004d4 <atoi>:
     4d4:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     4d8:	e28db000 	add	fp, sp, #0
     4dc:	e24dd014 	sub	sp, sp, #20
     4e0:	e50b0010 	str	r0, [fp, #-16]
     4e4:	e3a03000 	mov	r3, #0
     4e8:	e50b3008 	str	r3, [fp, #-8]
     4ec:	ea00000c 	b	524 <atoi+0x50>
     4f0:	e51b2008 	ldr	r2, [fp, #-8]
     4f4:	e1a03002 	mov	r3, r2
     4f8:	e1a03103 	lsl	r3, r3, #2
     4fc:	e0833002 	add	r3, r3, r2
     500:	e1a03083 	lsl	r3, r3, #1
     504:	e1a01003 	mov	r1, r3
     508:	e51b3010 	ldr	r3, [fp, #-16]
     50c:	e2832001 	add	r2, r3, #1
     510:	e50b2010 	str	r2, [fp, #-16]
     514:	e5d33000 	ldrb	r3, [r3]
     518:	e0813003 	add	r3, r1, r3
     51c:	e2433030 	sub	r3, r3, #48	; 0x30
     520:	e50b3008 	str	r3, [fp, #-8]
     524:	e51b3010 	ldr	r3, [fp, #-16]
     528:	e5d33000 	ldrb	r3, [r3]
     52c:	e353002f 	cmp	r3, #47	; 0x2f
     530:	9a000003 	bls	544 <atoi+0x70>
     534:	e51b3010 	ldr	r3, [fp, #-16]
     538:	e5d33000 	ldrb	r3, [r3]
     53c:	e3530039 	cmp	r3, #57	; 0x39
     540:	9affffea 	bls	4f0 <atoi+0x1c>
     544:	e51b3008 	ldr	r3, [fp, #-8]
     548:	e1a00003 	mov	r0, r3
     54c:	e28bd000 	add	sp, fp, #0
     550:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     554:	e12fff1e 	bx	lr

00000558 <memmove>:
     558:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     55c:	e28db000 	add	fp, sp, #0
     560:	e24dd01c 	sub	sp, sp, #28
     564:	e50b0010 	str	r0, [fp, #-16]
     568:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
     56c:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
     570:	e51b3010 	ldr	r3, [fp, #-16]
     574:	e50b3008 	str	r3, [fp, #-8]
     578:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
     57c:	e50b300c 	str	r3, [fp, #-12]
     580:	ea000007 	b	5a4 <memmove+0x4c>
     584:	e51b200c 	ldr	r2, [fp, #-12]
     588:	e2823001 	add	r3, r2, #1
     58c:	e50b300c 	str	r3, [fp, #-12]
     590:	e51b3008 	ldr	r3, [fp, #-8]
     594:	e2831001 	add	r1, r3, #1
     598:	e50b1008 	str	r1, [fp, #-8]
     59c:	e5d22000 	ldrb	r2, [r2]
     5a0:	e5c32000 	strb	r2, [r3]
     5a4:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     5a8:	e2432001 	sub	r2, r3, #1
     5ac:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
     5b0:	e3530000 	cmp	r3, #0
     5b4:	cafffff2 	bgt	584 <memmove+0x2c>
     5b8:	e51b3010 	ldr	r3, [fp, #-16]
     5bc:	e1a00003 	mov	r0, r3
     5c0:	e28bd000 	add	sp, fp, #0
     5c4:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     5c8:	e12fff1e 	bx	lr

000005cc <fork>:
     5cc:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     5d0:	e1a04003 	mov	r4, r3
     5d4:	e1a03002 	mov	r3, r2
     5d8:	e1a02001 	mov	r2, r1
     5dc:	e1a01000 	mov	r1, r0
     5e0:	e3a00001 	mov	r0, #1
     5e4:	ef000000 	svc	0x00000000
     5e8:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     5ec:	e12fff1e 	bx	lr

000005f0 <exit>:
     5f0:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     5f4:	e1a04003 	mov	r4, r3
     5f8:	e1a03002 	mov	r3, r2
     5fc:	e1a02001 	mov	r2, r1
     600:	e1a01000 	mov	r1, r0
     604:	e3a00002 	mov	r0, #2
     608:	ef000000 	svc	0x00000000
     60c:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     610:	e12fff1e 	bx	lr

00000614 <wait>:
     614:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     618:	e1a04003 	mov	r4, r3
     61c:	e1a03002 	mov	r3, r2
     620:	e1a02001 	mov	r2, r1
     624:	e1a01000 	mov	r1, r0
     628:	e3a00003 	mov	r0, #3
     62c:	ef000000 	svc	0x00000000
     630:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     634:	e12fff1e 	bx	lr

00000638 <pipe>:
     638:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     63c:	e1a04003 	mov	r4, r3
     640:	e1a03002 	mov	r3, r2
     644:	e1a02001 	mov	r2, r1
     648:	e1a01000 	mov	r1, r0
     64c:	e3a00004 	mov	r0, #4
     650:	ef000000 	svc	0x00000000
     654:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     658:	e12fff1e 	bx	lr

0000065c <read>:
     65c:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     660:	e1a04003 	mov	r4, r3
     664:	e1a03002 	mov	r3, r2
     668:	e1a02001 	mov	r2, r1
     66c:	e1a01000 	mov	r1, r0
     670:	e3a00005 	mov	r0, #5
     674:	ef000000 	svc	0x00000000
     678:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     67c:	e12fff1e 	bx	lr

00000680 <write>:
     680:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     684:	e1a04003 	mov	r4, r3
     688:	e1a03002 	mov	r3, r2
     68c:	e1a02001 	mov	r2, r1
     690:	e1a01000 	mov	r1, r0
     694:	e3a00010 	mov	r0, #16
     698:	ef000000 	svc	0x00000000
     69c:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     6a0:	e12fff1e 	bx	lr

000006a4 <close>:
     6a4:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     6a8:	e1a04003 	mov	r4, r3
     6ac:	e1a03002 	mov	r3, r2
     6b0:	e1a02001 	mov	r2, r1
     6b4:	e1a01000 	mov	r1, r0
     6b8:	e3a00015 	mov	r0, #21
     6bc:	ef000000 	svc	0x00000000
     6c0:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     6c4:	e12fff1e 	bx	lr

000006c8 <kill>:
     6c8:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     6cc:	e1a04003 	mov	r4, r3
     6d0:	e1a03002 	mov	r3, r2
     6d4:	e1a02001 	mov	r2, r1
     6d8:	e1a01000 	mov	r1, r0
     6dc:	e3a00006 	mov	r0, #6
     6e0:	ef000000 	svc	0x00000000
     6e4:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     6e8:	e12fff1e 	bx	lr

000006ec <exec>:
     6ec:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     6f0:	e1a04003 	mov	r4, r3
     6f4:	e1a03002 	mov	r3, r2
     6f8:	e1a02001 	mov	r2, r1
     6fc:	e1a01000 	mov	r1, r0
     700:	e3a00007 	mov	r0, #7
     704:	ef000000 	svc	0x00000000
     708:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     70c:	e12fff1e 	bx	lr

00000710 <open>:
     710:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     714:	e1a04003 	mov	r4, r3
     718:	e1a03002 	mov	r3, r2
     71c:	e1a02001 	mov	r2, r1
     720:	e1a01000 	mov	r1, r0
     724:	e3a0000f 	mov	r0, #15
     728:	ef000000 	svc	0x00000000
     72c:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     730:	e12fff1e 	bx	lr

00000734 <mknod>:
     734:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     738:	e1a04003 	mov	r4, r3
     73c:	e1a03002 	mov	r3, r2
     740:	e1a02001 	mov	r2, r1
     744:	e1a01000 	mov	r1, r0
     748:	e3a00011 	mov	r0, #17
     74c:	ef000000 	svc	0x00000000
     750:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     754:	e12fff1e 	bx	lr

00000758 <unlink>:
     758:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     75c:	e1a04003 	mov	r4, r3
     760:	e1a03002 	mov	r3, r2
     764:	e1a02001 	mov	r2, r1
     768:	e1a01000 	mov	r1, r0
     76c:	e3a00012 	mov	r0, #18
     770:	ef000000 	svc	0x00000000
     774:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     778:	e12fff1e 	bx	lr

0000077c <fstat>:
     77c:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     780:	e1a04003 	mov	r4, r3
     784:	e1a03002 	mov	r3, r2
     788:	e1a02001 	mov	r2, r1
     78c:	e1a01000 	mov	r1, r0
     790:	e3a00008 	mov	r0, #8
     794:	ef000000 	svc	0x00000000
     798:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     79c:	e12fff1e 	bx	lr

000007a0 <link>:
     7a0:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     7a4:	e1a04003 	mov	r4, r3
     7a8:	e1a03002 	mov	r3, r2
     7ac:	e1a02001 	mov	r2, r1
     7b0:	e1a01000 	mov	r1, r0
     7b4:	e3a00013 	mov	r0, #19
     7b8:	ef000000 	svc	0x00000000
     7bc:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     7c0:	e12fff1e 	bx	lr

000007c4 <mkdir>:
     7c4:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     7c8:	e1a04003 	mov	r4, r3
     7cc:	e1a03002 	mov	r3, r2
     7d0:	e1a02001 	mov	r2, r1
     7d4:	e1a01000 	mov	r1, r0
     7d8:	e3a00014 	mov	r0, #20
     7dc:	ef000000 	svc	0x00000000
     7e0:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     7e4:	e12fff1e 	bx	lr

000007e8 <chdir>:
     7e8:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     7ec:	e1a04003 	mov	r4, r3
     7f0:	e1a03002 	mov	r3, r2
     7f4:	e1a02001 	mov	r2, r1
     7f8:	e1a01000 	mov	r1, r0
     7fc:	e3a00009 	mov	r0, #9
     800:	ef000000 	svc	0x00000000
     804:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     808:	e12fff1e 	bx	lr

0000080c <dup>:
     80c:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     810:	e1a04003 	mov	r4, r3
     814:	e1a03002 	mov	r3, r2
     818:	e1a02001 	mov	r2, r1
     81c:	e1a01000 	mov	r1, r0
     820:	e3a0000a 	mov	r0, #10
     824:	ef000000 	svc	0x00000000
     828:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     82c:	e12fff1e 	bx	lr

00000830 <getpid>:
     830:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     834:	e1a04003 	mov	r4, r3
     838:	e1a03002 	mov	r3, r2
     83c:	e1a02001 	mov	r2, r1
     840:	e1a01000 	mov	r1, r0
     844:	e3a0000b 	mov	r0, #11
     848:	ef000000 	svc	0x00000000
     84c:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     850:	e12fff1e 	bx	lr

00000854 <sbrk>:
     854:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     858:	e1a04003 	mov	r4, r3
     85c:	e1a03002 	mov	r3, r2
     860:	e1a02001 	mov	r2, r1
     864:	e1a01000 	mov	r1, r0
     868:	e3a0000c 	mov	r0, #12
     86c:	ef000000 	svc	0x00000000
     870:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     874:	e12fff1e 	bx	lr

00000878 <sleep>:
     878:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     87c:	e1a04003 	mov	r4, r3
     880:	e1a03002 	mov	r3, r2
     884:	e1a02001 	mov	r2, r1
     888:	e1a01000 	mov	r1, r0
     88c:	e3a0000d 	mov	r0, #13
     890:	ef000000 	svc	0x00000000
     894:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     898:	e12fff1e 	bx	lr

0000089c <uptime>:
     89c:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     8a0:	e1a04003 	mov	r4, r3
     8a4:	e1a03002 	mov	r3, r2
     8a8:	e1a02001 	mov	r2, r1
     8ac:	e1a01000 	mov	r1, r0
     8b0:	e3a0000e 	mov	r0, #14
     8b4:	ef000000 	svc	0x00000000
     8b8:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     8bc:	e12fff1e 	bx	lr

000008c0 <disproc>:
     8c0:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     8c4:	e1a04003 	mov	r4, r3
     8c8:	e1a03002 	mov	r3, r2
     8cc:	e1a02001 	mov	r2, r1
     8d0:	e1a01000 	mov	r1, r0
     8d4:	e3a00016 	mov	r0, #22
     8d8:	ef000000 	svc	0x00000000
     8dc:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     8e0:	e12fff1e 	bx	lr

000008e4 <putc>:
     8e4:	e92d4800 	push	{fp, lr}
     8e8:	e28db004 	add	fp, sp, #4
     8ec:	e24dd008 	sub	sp, sp, #8
     8f0:	e50b0008 	str	r0, [fp, #-8]
     8f4:	e1a03001 	mov	r3, r1
     8f8:	e54b3009 	strb	r3, [fp, #-9]
     8fc:	e24b3009 	sub	r3, fp, #9
     900:	e3a02001 	mov	r2, #1
     904:	e1a01003 	mov	r1, r3
     908:	e51b0008 	ldr	r0, [fp, #-8]
     90c:	ebffff5b 	bl	680 <write>
     910:	e1a00000 	nop			; (mov r0, r0)
     914:	e24bd004 	sub	sp, fp, #4
     918:	e8bd8800 	pop	{fp, pc}

0000091c <printint>:
     91c:	e92d4800 	push	{fp, lr}
     920:	e28db004 	add	fp, sp, #4
     924:	e24dd030 	sub	sp, sp, #48	; 0x30
     928:	e50b0028 	str	r0, [fp, #-40]	; 0xffffffd8
     92c:	e50b102c 	str	r1, [fp, #-44]	; 0xffffffd4
     930:	e50b2030 	str	r2, [fp, #-48]	; 0xffffffd0
     934:	e50b3034 	str	r3, [fp, #-52]	; 0xffffffcc
     938:	e3a03000 	mov	r3, #0
     93c:	e50b300c 	str	r3, [fp, #-12]
     940:	e51b3034 	ldr	r3, [fp, #-52]	; 0xffffffcc
     944:	e3530000 	cmp	r3, #0
     948:	0a000008 	beq	970 <printint+0x54>
     94c:	e51b302c 	ldr	r3, [fp, #-44]	; 0xffffffd4
     950:	e3530000 	cmp	r3, #0
     954:	aa000005 	bge	970 <printint+0x54>
     958:	e3a03001 	mov	r3, #1
     95c:	e50b300c 	str	r3, [fp, #-12]
     960:	e51b302c 	ldr	r3, [fp, #-44]	; 0xffffffd4
     964:	e2633000 	rsb	r3, r3, #0
     968:	e50b3010 	str	r3, [fp, #-16]
     96c:	ea000001 	b	978 <printint+0x5c>
     970:	e51b302c 	ldr	r3, [fp, #-44]	; 0xffffffd4
     974:	e50b3010 	str	r3, [fp, #-16]
     978:	e3a03000 	mov	r3, #0
     97c:	e50b3008 	str	r3, [fp, #-8]
     980:	e51b2030 	ldr	r2, [fp, #-48]	; 0xffffffd0
     984:	e51b3010 	ldr	r3, [fp, #-16]
     988:	e1a01002 	mov	r1, r2
     98c:	e1a00003 	mov	r0, r3
     990:	eb0001d5 	bl	10ec <__aeabi_uidivmod>
     994:	e1a03001 	mov	r3, r1
     998:	e1a01003 	mov	r1, r3
     99c:	e51b3008 	ldr	r3, [fp, #-8]
     9a0:	e2832001 	add	r2, r3, #1
     9a4:	e50b2008 	str	r2, [fp, #-8]
     9a8:	e59f20a0 	ldr	r2, [pc, #160]	; a50 <printint+0x134>
     9ac:	e7d22001 	ldrb	r2, [r2, r1]
     9b0:	e2433004 	sub	r3, r3, #4
     9b4:	e083300b 	add	r3, r3, fp
     9b8:	e543201c 	strb	r2, [r3, #-28]	; 0xffffffe4
     9bc:	e51b3030 	ldr	r3, [fp, #-48]	; 0xffffffd0
     9c0:	e1a01003 	mov	r1, r3
     9c4:	e51b0010 	ldr	r0, [fp, #-16]
     9c8:	eb00018a 	bl	ff8 <__udivsi3>
     9cc:	e1a03000 	mov	r3, r0
     9d0:	e50b3010 	str	r3, [fp, #-16]
     9d4:	e51b3010 	ldr	r3, [fp, #-16]
     9d8:	e3530000 	cmp	r3, #0
     9dc:	1affffe7 	bne	980 <printint+0x64>
     9e0:	e51b300c 	ldr	r3, [fp, #-12]
     9e4:	e3530000 	cmp	r3, #0
     9e8:	0a00000e 	beq	a28 <printint+0x10c>
     9ec:	e51b3008 	ldr	r3, [fp, #-8]
     9f0:	e2832001 	add	r2, r3, #1
     9f4:	e50b2008 	str	r2, [fp, #-8]
     9f8:	e2433004 	sub	r3, r3, #4
     9fc:	e083300b 	add	r3, r3, fp
     a00:	e3a0202d 	mov	r2, #45	; 0x2d
     a04:	e543201c 	strb	r2, [r3, #-28]	; 0xffffffe4
     a08:	ea000006 	b	a28 <printint+0x10c>
     a0c:	e24b2020 	sub	r2, fp, #32
     a10:	e51b3008 	ldr	r3, [fp, #-8]
     a14:	e0823003 	add	r3, r2, r3
     a18:	e5d33000 	ldrb	r3, [r3]
     a1c:	e1a01003 	mov	r1, r3
     a20:	e51b0028 	ldr	r0, [fp, #-40]	; 0xffffffd8
     a24:	ebffffae 	bl	8e4 <putc>
     a28:	e51b3008 	ldr	r3, [fp, #-8]
     a2c:	e2433001 	sub	r3, r3, #1
     a30:	e50b3008 	str	r3, [fp, #-8]
     a34:	e51b3008 	ldr	r3, [fp, #-8]
     a38:	e3530000 	cmp	r3, #0
     a3c:	aafffff2 	bge	a0c <printint+0xf0>
     a40:	e1a00000 	nop			; (mov r0, r0)
     a44:	e1a00000 	nop			; (mov r0, r0)
     a48:	e24bd004 	sub	sp, fp, #4
     a4c:	e8bd8800 	pop	{fp, pc}
     a50:	00001178 	.word	0x00001178

00000a54 <printf>:
     a54:	e92d000e 	push	{r1, r2, r3}
     a58:	e92d4800 	push	{fp, lr}
     a5c:	e28db004 	add	fp, sp, #4
     a60:	e24dd024 	sub	sp, sp, #36	; 0x24
     a64:	e50b0024 	str	r0, [fp, #-36]	; 0xffffffdc
     a68:	e3a03000 	mov	r3, #0
     a6c:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
     a70:	e28b3008 	add	r3, fp, #8
     a74:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
     a78:	e3a03000 	mov	r3, #0
     a7c:	e50b3010 	str	r3, [fp, #-16]
     a80:	ea000074 	b	c58 <printf+0x204>
     a84:	e59b2004 	ldr	r2, [fp, #4]
     a88:	e51b3010 	ldr	r3, [fp, #-16]
     a8c:	e0823003 	add	r3, r2, r3
     a90:	e5d33000 	ldrb	r3, [r3]
     a94:	e50b301c 	str	r3, [fp, #-28]	; 0xffffffe4
     a98:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
     a9c:	e3530000 	cmp	r3, #0
     aa0:	1a00000b 	bne	ad4 <printf+0x80>
     aa4:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     aa8:	e3530025 	cmp	r3, #37	; 0x25
     aac:	1a000002 	bne	abc <printf+0x68>
     ab0:	e3a03025 	mov	r3, #37	; 0x25
     ab4:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
     ab8:	ea000063 	b	c4c <printf+0x1f8>
     abc:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     ac0:	e6ef3073 	uxtb	r3, r3
     ac4:	e1a01003 	mov	r1, r3
     ac8:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     acc:	ebffff84 	bl	8e4 <putc>
     ad0:	ea00005d 	b	c4c <printf+0x1f8>
     ad4:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
     ad8:	e3530025 	cmp	r3, #37	; 0x25
     adc:	1a00005a 	bne	c4c <printf+0x1f8>
     ae0:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     ae4:	e3530064 	cmp	r3, #100	; 0x64
     ae8:	1a00000a 	bne	b18 <printf+0xc4>
     aec:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     af0:	e5933000 	ldr	r3, [r3]
     af4:	e1a01003 	mov	r1, r3
     af8:	e3a03001 	mov	r3, #1
     afc:	e3a0200a 	mov	r2, #10
     b00:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     b04:	ebffff84 	bl	91c <printint>
     b08:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     b0c:	e2833004 	add	r3, r3, #4
     b10:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
     b14:	ea00004a 	b	c44 <printf+0x1f0>
     b18:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     b1c:	e3530078 	cmp	r3, #120	; 0x78
     b20:	0a000002 	beq	b30 <printf+0xdc>
     b24:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     b28:	e3530070 	cmp	r3, #112	; 0x70
     b2c:	1a00000a 	bne	b5c <printf+0x108>
     b30:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     b34:	e5933000 	ldr	r3, [r3]
     b38:	e1a01003 	mov	r1, r3
     b3c:	e3a03000 	mov	r3, #0
     b40:	e3a02010 	mov	r2, #16
     b44:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     b48:	ebffff73 	bl	91c <printint>
     b4c:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     b50:	e2833004 	add	r3, r3, #4
     b54:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
     b58:	ea000039 	b	c44 <printf+0x1f0>
     b5c:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     b60:	e3530073 	cmp	r3, #115	; 0x73
     b64:	1a000018 	bne	bcc <printf+0x178>
     b68:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     b6c:	e5933000 	ldr	r3, [r3]
     b70:	e50b300c 	str	r3, [fp, #-12]
     b74:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     b78:	e2833004 	add	r3, r3, #4
     b7c:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
     b80:	e51b300c 	ldr	r3, [fp, #-12]
     b84:	e3530000 	cmp	r3, #0
     b88:	1a00000a 	bne	bb8 <printf+0x164>
     b8c:	e59f30f4 	ldr	r3, [pc, #244]	; c88 <printf+0x234>
     b90:	e50b300c 	str	r3, [fp, #-12]
     b94:	ea000007 	b	bb8 <printf+0x164>
     b98:	e51b300c 	ldr	r3, [fp, #-12]
     b9c:	e5d33000 	ldrb	r3, [r3]
     ba0:	e1a01003 	mov	r1, r3
     ba4:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     ba8:	ebffff4d 	bl	8e4 <putc>
     bac:	e51b300c 	ldr	r3, [fp, #-12]
     bb0:	e2833001 	add	r3, r3, #1
     bb4:	e50b300c 	str	r3, [fp, #-12]
     bb8:	e51b300c 	ldr	r3, [fp, #-12]
     bbc:	e5d33000 	ldrb	r3, [r3]
     bc0:	e3530000 	cmp	r3, #0
     bc4:	1afffff3 	bne	b98 <printf+0x144>
     bc8:	ea00001d 	b	c44 <printf+0x1f0>
     bcc:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     bd0:	e3530063 	cmp	r3, #99	; 0x63
     bd4:	1a000009 	bne	c00 <printf+0x1ac>
     bd8:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     bdc:	e5933000 	ldr	r3, [r3]
     be0:	e6ef3073 	uxtb	r3, r3
     be4:	e1a01003 	mov	r1, r3
     be8:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     bec:	ebffff3c 	bl	8e4 <putc>
     bf0:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     bf4:	e2833004 	add	r3, r3, #4
     bf8:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
     bfc:	ea000010 	b	c44 <printf+0x1f0>
     c00:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     c04:	e3530025 	cmp	r3, #37	; 0x25
     c08:	1a000005 	bne	c24 <printf+0x1d0>
     c0c:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     c10:	e6ef3073 	uxtb	r3, r3
     c14:	e1a01003 	mov	r1, r3
     c18:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     c1c:	ebffff30 	bl	8e4 <putc>
     c20:	ea000007 	b	c44 <printf+0x1f0>
     c24:	e3a01025 	mov	r1, #37	; 0x25
     c28:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     c2c:	ebffff2c 	bl	8e4 <putc>
     c30:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     c34:	e6ef3073 	uxtb	r3, r3
     c38:	e1a01003 	mov	r1, r3
     c3c:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     c40:	ebffff27 	bl	8e4 <putc>
     c44:	e3a03000 	mov	r3, #0
     c48:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
     c4c:	e51b3010 	ldr	r3, [fp, #-16]
     c50:	e2833001 	add	r3, r3, #1
     c54:	e50b3010 	str	r3, [fp, #-16]
     c58:	e59b2004 	ldr	r2, [fp, #4]
     c5c:	e51b3010 	ldr	r3, [fp, #-16]
     c60:	e0823003 	add	r3, r2, r3
     c64:	e5d33000 	ldrb	r3, [r3]
     c68:	e3530000 	cmp	r3, #0
     c6c:	1affff84 	bne	a84 <printf+0x30>
     c70:	e1a00000 	nop			; (mov r0, r0)
     c74:	e1a00000 	nop			; (mov r0, r0)
     c78:	e24bd004 	sub	sp, fp, #4
     c7c:	e8bd4800 	pop	{fp, lr}
     c80:	e28dd00c 	add	sp, sp, #12
     c84:	e12fff1e 	bx	lr
     c88:	00001168 	.word	0x00001168

00000c8c <free>:
     c8c:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     c90:	e28db000 	add	fp, sp, #0
     c94:	e24dd014 	sub	sp, sp, #20
     c98:	e50b0010 	str	r0, [fp, #-16]
     c9c:	e51b3010 	ldr	r3, [fp, #-16]
     ca0:	e2433008 	sub	r3, r3, #8
     ca4:	e50b300c 	str	r3, [fp, #-12]
     ca8:	e59f3154 	ldr	r3, [pc, #340]	; e04 <free+0x178>
     cac:	e5933000 	ldr	r3, [r3]
     cb0:	e50b3008 	str	r3, [fp, #-8]
     cb4:	ea000010 	b	cfc <free+0x70>
     cb8:	e51b3008 	ldr	r3, [fp, #-8]
     cbc:	e5933000 	ldr	r3, [r3]
     cc0:	e51b2008 	ldr	r2, [fp, #-8]
     cc4:	e1520003 	cmp	r2, r3
     cc8:	3a000008 	bcc	cf0 <free+0x64>
     ccc:	e51b200c 	ldr	r2, [fp, #-12]
     cd0:	e51b3008 	ldr	r3, [fp, #-8]
     cd4:	e1520003 	cmp	r2, r3
     cd8:	8a000010 	bhi	d20 <free+0x94>
     cdc:	e51b3008 	ldr	r3, [fp, #-8]
     ce0:	e5933000 	ldr	r3, [r3]
     ce4:	e51b200c 	ldr	r2, [fp, #-12]
     ce8:	e1520003 	cmp	r2, r3
     cec:	3a00000b 	bcc	d20 <free+0x94>
     cf0:	e51b3008 	ldr	r3, [fp, #-8]
     cf4:	e5933000 	ldr	r3, [r3]
     cf8:	e50b3008 	str	r3, [fp, #-8]
     cfc:	e51b200c 	ldr	r2, [fp, #-12]
     d00:	e51b3008 	ldr	r3, [fp, #-8]
     d04:	e1520003 	cmp	r2, r3
     d08:	9affffea 	bls	cb8 <free+0x2c>
     d0c:	e51b3008 	ldr	r3, [fp, #-8]
     d10:	e5933000 	ldr	r3, [r3]
     d14:	e51b200c 	ldr	r2, [fp, #-12]
     d18:	e1520003 	cmp	r2, r3
     d1c:	2affffe5 	bcs	cb8 <free+0x2c>
     d20:	e51b300c 	ldr	r3, [fp, #-12]
     d24:	e5933004 	ldr	r3, [r3, #4]
     d28:	e1a03183 	lsl	r3, r3, #3
     d2c:	e51b200c 	ldr	r2, [fp, #-12]
     d30:	e0822003 	add	r2, r2, r3
     d34:	e51b3008 	ldr	r3, [fp, #-8]
     d38:	e5933000 	ldr	r3, [r3]
     d3c:	e1520003 	cmp	r2, r3
     d40:	1a00000d 	bne	d7c <free+0xf0>
     d44:	e51b300c 	ldr	r3, [fp, #-12]
     d48:	e5932004 	ldr	r2, [r3, #4]
     d4c:	e51b3008 	ldr	r3, [fp, #-8]
     d50:	e5933000 	ldr	r3, [r3]
     d54:	e5933004 	ldr	r3, [r3, #4]
     d58:	e0822003 	add	r2, r2, r3
     d5c:	e51b300c 	ldr	r3, [fp, #-12]
     d60:	e5832004 	str	r2, [r3, #4]
     d64:	e51b3008 	ldr	r3, [fp, #-8]
     d68:	e5933000 	ldr	r3, [r3]
     d6c:	e5932000 	ldr	r2, [r3]
     d70:	e51b300c 	ldr	r3, [fp, #-12]
     d74:	e5832000 	str	r2, [r3]
     d78:	ea000003 	b	d8c <free+0x100>
     d7c:	e51b3008 	ldr	r3, [fp, #-8]
     d80:	e5932000 	ldr	r2, [r3]
     d84:	e51b300c 	ldr	r3, [fp, #-12]
     d88:	e5832000 	str	r2, [r3]
     d8c:	e51b3008 	ldr	r3, [fp, #-8]
     d90:	e5933004 	ldr	r3, [r3, #4]
     d94:	e1a03183 	lsl	r3, r3, #3
     d98:	e51b2008 	ldr	r2, [fp, #-8]
     d9c:	e0823003 	add	r3, r2, r3
     da0:	e51b200c 	ldr	r2, [fp, #-12]
     da4:	e1520003 	cmp	r2, r3
     da8:	1a00000b 	bne	ddc <free+0x150>
     dac:	e51b3008 	ldr	r3, [fp, #-8]
     db0:	e5932004 	ldr	r2, [r3, #4]
     db4:	e51b300c 	ldr	r3, [fp, #-12]
     db8:	e5933004 	ldr	r3, [r3, #4]
     dbc:	e0822003 	add	r2, r2, r3
     dc0:	e51b3008 	ldr	r3, [fp, #-8]
     dc4:	e5832004 	str	r2, [r3, #4]
     dc8:	e51b300c 	ldr	r3, [fp, #-12]
     dcc:	e5932000 	ldr	r2, [r3]
     dd0:	e51b3008 	ldr	r3, [fp, #-8]
     dd4:	e5832000 	str	r2, [r3]
     dd8:	ea000002 	b	de8 <free+0x15c>
     ddc:	e51b3008 	ldr	r3, [fp, #-8]
     de0:	e51b200c 	ldr	r2, [fp, #-12]
     de4:	e5832000 	str	r2, [r3]
     de8:	e59f2014 	ldr	r2, [pc, #20]	; e04 <free+0x178>
     dec:	e51b3008 	ldr	r3, [fp, #-8]
     df0:	e5823000 	str	r3, [r2]
     df4:	e1a00000 	nop			; (mov r0, r0)
     df8:	e28bd000 	add	sp, fp, #0
     dfc:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     e00:	e12fff1e 	bx	lr
     e04:	00001194 	.word	0x00001194

00000e08 <morecore>:
     e08:	e92d4800 	push	{fp, lr}
     e0c:	e28db004 	add	fp, sp, #4
     e10:	e24dd010 	sub	sp, sp, #16
     e14:	e50b0010 	str	r0, [fp, #-16]
     e18:	e51b3010 	ldr	r3, [fp, #-16]
     e1c:	e3530a01 	cmp	r3, #4096	; 0x1000
     e20:	2a000001 	bcs	e2c <morecore+0x24>
     e24:	e3a03a01 	mov	r3, #4096	; 0x1000
     e28:	e50b3010 	str	r3, [fp, #-16]
     e2c:	e51b3010 	ldr	r3, [fp, #-16]
     e30:	e1a03183 	lsl	r3, r3, #3
     e34:	e1a00003 	mov	r0, r3
     e38:	ebfffe85 	bl	854 <sbrk>
     e3c:	e50b0008 	str	r0, [fp, #-8]
     e40:	e51b3008 	ldr	r3, [fp, #-8]
     e44:	e3730001 	cmn	r3, #1
     e48:	1a000001 	bne	e54 <morecore+0x4c>
     e4c:	e3a03000 	mov	r3, #0
     e50:	ea00000a 	b	e80 <morecore+0x78>
     e54:	e51b3008 	ldr	r3, [fp, #-8]
     e58:	e50b300c 	str	r3, [fp, #-12]
     e5c:	e51b300c 	ldr	r3, [fp, #-12]
     e60:	e51b2010 	ldr	r2, [fp, #-16]
     e64:	e5832004 	str	r2, [r3, #4]
     e68:	e51b300c 	ldr	r3, [fp, #-12]
     e6c:	e2833008 	add	r3, r3, #8
     e70:	e1a00003 	mov	r0, r3
     e74:	ebffff84 	bl	c8c <free>
     e78:	e59f300c 	ldr	r3, [pc, #12]	; e8c <morecore+0x84>
     e7c:	e5933000 	ldr	r3, [r3]
     e80:	e1a00003 	mov	r0, r3
     e84:	e24bd004 	sub	sp, fp, #4
     e88:	e8bd8800 	pop	{fp, pc}
     e8c:	00001194 	.word	0x00001194

00000e90 <malloc>:
     e90:	e92d4800 	push	{fp, lr}
     e94:	e28db004 	add	fp, sp, #4
     e98:	e24dd018 	sub	sp, sp, #24
     e9c:	e50b0018 	str	r0, [fp, #-24]	; 0xffffffe8
     ea0:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     ea4:	e2833007 	add	r3, r3, #7
     ea8:	e1a031a3 	lsr	r3, r3, #3
     eac:	e2833001 	add	r3, r3, #1
     eb0:	e50b3010 	str	r3, [fp, #-16]
     eb4:	e59f3134 	ldr	r3, [pc, #308]	; ff0 <malloc+0x160>
     eb8:	e5933000 	ldr	r3, [r3]
     ebc:	e50b300c 	str	r3, [fp, #-12]
     ec0:	e51b300c 	ldr	r3, [fp, #-12]
     ec4:	e3530000 	cmp	r3, #0
     ec8:	1a00000b 	bne	efc <malloc+0x6c>
     ecc:	e59f3120 	ldr	r3, [pc, #288]	; ff4 <malloc+0x164>
     ed0:	e50b300c 	str	r3, [fp, #-12]
     ed4:	e59f2114 	ldr	r2, [pc, #276]	; ff0 <malloc+0x160>
     ed8:	e51b300c 	ldr	r3, [fp, #-12]
     edc:	e5823000 	str	r3, [r2]
     ee0:	e59f3108 	ldr	r3, [pc, #264]	; ff0 <malloc+0x160>
     ee4:	e5933000 	ldr	r3, [r3]
     ee8:	e59f2104 	ldr	r2, [pc, #260]	; ff4 <malloc+0x164>
     eec:	e5823000 	str	r3, [r2]
     ef0:	e59f30fc 	ldr	r3, [pc, #252]	; ff4 <malloc+0x164>
     ef4:	e3a02000 	mov	r2, #0
     ef8:	e5832004 	str	r2, [r3, #4]
     efc:	e51b300c 	ldr	r3, [fp, #-12]
     f00:	e5933000 	ldr	r3, [r3]
     f04:	e50b3008 	str	r3, [fp, #-8]
     f08:	e51b3008 	ldr	r3, [fp, #-8]
     f0c:	e5933004 	ldr	r3, [r3, #4]
     f10:	e51b2010 	ldr	r2, [fp, #-16]
     f14:	e1520003 	cmp	r2, r3
     f18:	8a00001e 	bhi	f98 <malloc+0x108>
     f1c:	e51b3008 	ldr	r3, [fp, #-8]
     f20:	e5933004 	ldr	r3, [r3, #4]
     f24:	e51b2010 	ldr	r2, [fp, #-16]
     f28:	e1520003 	cmp	r2, r3
     f2c:	1a000004 	bne	f44 <malloc+0xb4>
     f30:	e51b3008 	ldr	r3, [fp, #-8]
     f34:	e5932000 	ldr	r2, [r3]
     f38:	e51b300c 	ldr	r3, [fp, #-12]
     f3c:	e5832000 	str	r2, [r3]
     f40:	ea00000e 	b	f80 <malloc+0xf0>
     f44:	e51b3008 	ldr	r3, [fp, #-8]
     f48:	e5932004 	ldr	r2, [r3, #4]
     f4c:	e51b3010 	ldr	r3, [fp, #-16]
     f50:	e0422003 	sub	r2, r2, r3
     f54:	e51b3008 	ldr	r3, [fp, #-8]
     f58:	e5832004 	str	r2, [r3, #4]
     f5c:	e51b3008 	ldr	r3, [fp, #-8]
     f60:	e5933004 	ldr	r3, [r3, #4]
     f64:	e1a03183 	lsl	r3, r3, #3
     f68:	e51b2008 	ldr	r2, [fp, #-8]
     f6c:	e0823003 	add	r3, r2, r3
     f70:	e50b3008 	str	r3, [fp, #-8]
     f74:	e51b3008 	ldr	r3, [fp, #-8]
     f78:	e51b2010 	ldr	r2, [fp, #-16]
     f7c:	e5832004 	str	r2, [r3, #4]
     f80:	e59f2068 	ldr	r2, [pc, #104]	; ff0 <malloc+0x160>
     f84:	e51b300c 	ldr	r3, [fp, #-12]
     f88:	e5823000 	str	r3, [r2]
     f8c:	e51b3008 	ldr	r3, [fp, #-8]
     f90:	e2833008 	add	r3, r3, #8
     f94:	ea000012 	b	fe4 <malloc+0x154>
     f98:	e59f3050 	ldr	r3, [pc, #80]	; ff0 <malloc+0x160>
     f9c:	e5933000 	ldr	r3, [r3]
     fa0:	e51b2008 	ldr	r2, [fp, #-8]
     fa4:	e1520003 	cmp	r2, r3
     fa8:	1a000007 	bne	fcc <malloc+0x13c>
     fac:	e51b0010 	ldr	r0, [fp, #-16]
     fb0:	ebffff94 	bl	e08 <morecore>
     fb4:	e50b0008 	str	r0, [fp, #-8]
     fb8:	e51b3008 	ldr	r3, [fp, #-8]
     fbc:	e3530000 	cmp	r3, #0
     fc0:	1a000001 	bne	fcc <malloc+0x13c>
     fc4:	e3a03000 	mov	r3, #0
     fc8:	ea000005 	b	fe4 <malloc+0x154>
     fcc:	e51b3008 	ldr	r3, [fp, #-8]
     fd0:	e50b300c 	str	r3, [fp, #-12]
     fd4:	e51b3008 	ldr	r3, [fp, #-8]
     fd8:	e5933000 	ldr	r3, [r3]
     fdc:	e50b3008 	str	r3, [fp, #-8]
     fe0:	eaffffc8 	b	f08 <malloc+0x78>
     fe4:	e1a00003 	mov	r0, r3
     fe8:	e24bd004 	sub	sp, fp, #4
     fec:	e8bd8800 	pop	{fp, pc}
     ff0:	00001194 	.word	0x00001194
     ff4:	0000118c 	.word	0x0000118c

00000ff8 <__udivsi3>:
     ff8:	e2512001 	subs	r2, r1, #1
     ffc:	012fff1e 	bxeq	lr
    1000:	3a000036 	bcc	10e0 <__udivsi3+0xe8>
    1004:	e1500001 	cmp	r0, r1
    1008:	9a000022 	bls	1098 <__udivsi3+0xa0>
    100c:	e1110002 	tst	r1, r2
    1010:	0a000023 	beq	10a4 <__udivsi3+0xac>
    1014:	e311020e 	tst	r1, #-536870912	; 0xe0000000
    1018:	01a01181 	lsleq	r1, r1, #3
    101c:	03a03008 	moveq	r3, #8
    1020:	13a03001 	movne	r3, #1
    1024:	e3510201 	cmp	r1, #268435456	; 0x10000000
    1028:	31510000 	cmpcc	r1, r0
    102c:	31a01201 	lslcc	r1, r1, #4
    1030:	31a03203 	lslcc	r3, r3, #4
    1034:	3afffffa 	bcc	1024 <__udivsi3+0x2c>
    1038:	e3510102 	cmp	r1, #-2147483648	; 0x80000000
    103c:	31510000 	cmpcc	r1, r0
    1040:	31a01081 	lslcc	r1, r1, #1
    1044:	31a03083 	lslcc	r3, r3, #1
    1048:	3afffffa 	bcc	1038 <__udivsi3+0x40>
    104c:	e3a02000 	mov	r2, #0
    1050:	e1500001 	cmp	r0, r1
    1054:	20400001 	subcs	r0, r0, r1
    1058:	21822003 	orrcs	r2, r2, r3
    105c:	e15000a1 	cmp	r0, r1, lsr #1
    1060:	204000a1 	subcs	r0, r0, r1, lsr #1
    1064:	218220a3 	orrcs	r2, r2, r3, lsr #1
    1068:	e1500121 	cmp	r0, r1, lsr #2
    106c:	20400121 	subcs	r0, r0, r1, lsr #2
    1070:	21822123 	orrcs	r2, r2, r3, lsr #2
    1074:	e15001a1 	cmp	r0, r1, lsr #3
    1078:	204001a1 	subcs	r0, r0, r1, lsr #3
    107c:	218221a3 	orrcs	r2, r2, r3, lsr #3
    1080:	e3500000 	cmp	r0, #0
    1084:	11b03223 	lsrsne	r3, r3, #4
    1088:	11a01221 	lsrne	r1, r1, #4
    108c:	1affffef 	bne	1050 <__udivsi3+0x58>
    1090:	e1a00002 	mov	r0, r2
    1094:	e12fff1e 	bx	lr
    1098:	03a00001 	moveq	r0, #1
    109c:	13a00000 	movne	r0, #0
    10a0:	e12fff1e 	bx	lr
    10a4:	e3510801 	cmp	r1, #65536	; 0x10000
    10a8:	21a01821 	lsrcs	r1, r1, #16
    10ac:	23a02010 	movcs	r2, #16
    10b0:	33a02000 	movcc	r2, #0
    10b4:	e3510c01 	cmp	r1, #256	; 0x100
    10b8:	21a01421 	lsrcs	r1, r1, #8
    10bc:	22822008 	addcs	r2, r2, #8
    10c0:	e3510010 	cmp	r1, #16
    10c4:	21a01221 	lsrcs	r1, r1, #4
    10c8:	22822004 	addcs	r2, r2, #4
    10cc:	e3510004 	cmp	r1, #4
    10d0:	82822003 	addhi	r2, r2, #3
    10d4:	908220a1 	addls	r2, r2, r1, lsr #1
    10d8:	e1a00230 	lsr	r0, r0, r2
    10dc:	e12fff1e 	bx	lr
    10e0:	e3500000 	cmp	r0, #0
    10e4:	13e00000 	mvnne	r0, #0
    10e8:	ea000007 	b	110c <__aeabi_idiv0>

000010ec <__aeabi_uidivmod>:
    10ec:	e3510000 	cmp	r1, #0
    10f0:	0afffffa 	beq	10e0 <__udivsi3+0xe8>
    10f4:	e92d4003 	push	{r0, r1, lr}
    10f8:	ebffffbe 	bl	ff8 <__udivsi3>
    10fc:	e8bd4006 	pop	{r1, r2, lr}
    1100:	e0030092 	mul	r3, r2, r0
    1104:	e0411003 	sub	r1, r1, r3
    1108:	e12fff1e 	bx	lr

0000110c <__aeabi_idiv0>:
    110c:	e12fff1e 	bx	lr
