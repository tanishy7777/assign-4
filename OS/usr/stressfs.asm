
_stressfs:     file format elf32-littlearm


Disassembly of section .text:

00000000 <main>:
       0:	e92d4800 	push	{fp, lr}
       4:	e28db004 	add	fp, sp, #4
       8:	e24dde22 	sub	sp, sp, #544	; 0x220
       c:	e50b0220 	str	r0, [fp, #-544]	; 0xfffffde0
      10:	e50b1224 	str	r1, [fp, #-548]	; 0xfffffddc
      14:	e59f214c 	ldr	r2, [pc, #332]	; 168 <main+0x168>
      18:	e24b3018 	sub	r3, fp, #24
      1c:	e8920007 	ldm	r2, {r0, r1, r2}
      20:	e8a30003 	stmia	r3!, {r0, r1}
      24:	e1c320b0 	strh	r2, [r3]
      28:	e59f113c 	ldr	r1, [pc, #316]	; 16c <main+0x16c>
      2c:	e3a00001 	mov	r0, #1
      30:	eb0002a8 	bl	ad8 <printf>
      34:	e24b3f86 	sub	r3, fp, #536	; 0x218
      38:	e3a02c02 	mov	r2, #512	; 0x200
      3c:	e3a01061 	mov	r1, #97	; 0x61
      40:	e1a00003 	mov	r0, r3
      44:	eb000099 	bl	2b0 <memset>
      48:	e3a03000 	mov	r3, #0
      4c:	e50b3008 	str	r3, [fp, #-8]
      50:	ea000006 	b	70 <main+0x70>
      54:	eb00017d 	bl	650 <fork>
      58:	e1a03000 	mov	r3, r0
      5c:	e3530000 	cmp	r3, #0
      60:	ca000006 	bgt	80 <main+0x80>
      64:	e51b3008 	ldr	r3, [fp, #-8]
      68:	e2833001 	add	r3, r3, #1
      6c:	e50b3008 	str	r3, [fp, #-8]
      70:	e51b3008 	ldr	r3, [fp, #-8]
      74:	e3530003 	cmp	r3, #3
      78:	dafffff5 	ble	54 <main+0x54>
      7c:	ea000000 	b	84 <main+0x84>
      80:	e1a00000 	nop			; (mov r0, r0)
      84:	e51b2008 	ldr	r2, [fp, #-8]
      88:	e59f10e0 	ldr	r1, [pc, #224]	; 170 <main+0x170>
      8c:	e3a00001 	mov	r0, #1
      90:	eb000290 	bl	ad8 <printf>
      94:	e55b2010 	ldrb	r2, [fp, #-16]
      98:	e51b3008 	ldr	r3, [fp, #-8]
      9c:	e6ef3073 	uxtb	r3, r3
      a0:	e0823003 	add	r3, r2, r3
      a4:	e6ef3073 	uxtb	r3, r3
      a8:	e54b3010 	strb	r3, [fp, #-16]
      ac:	e24b3018 	sub	r3, fp, #24
      b0:	e59f10bc 	ldr	r1, [pc, #188]	; 174 <main+0x174>
      b4:	e1a00003 	mov	r0, r3
      b8:	eb0001b5 	bl	794 <open>
      bc:	e50b000c 	str	r0, [fp, #-12]
      c0:	e3a03000 	mov	r3, #0
      c4:	e50b3008 	str	r3, [fp, #-8]
      c8:	ea000007 	b	ec <main+0xec>
      cc:	e24b3f86 	sub	r3, fp, #536	; 0x218
      d0:	e3a02c02 	mov	r2, #512	; 0x200
      d4:	e1a01003 	mov	r1, r3
      d8:	e51b000c 	ldr	r0, [fp, #-12]
      dc:	eb000188 	bl	704 <write>
      e0:	e51b3008 	ldr	r3, [fp, #-8]
      e4:	e2833001 	add	r3, r3, #1
      e8:	e50b3008 	str	r3, [fp, #-8]
      ec:	e51b3008 	ldr	r3, [fp, #-8]
      f0:	e3530013 	cmp	r3, #19
      f4:	dafffff4 	ble	cc <main+0xcc>
      f8:	e51b000c 	ldr	r0, [fp, #-12]
      fc:	eb000189 	bl	728 <close>
     100:	e59f1070 	ldr	r1, [pc, #112]	; 178 <main+0x178>
     104:	e3a00001 	mov	r0, #1
     108:	eb000272 	bl	ad8 <printf>
     10c:	e24b3018 	sub	r3, fp, #24
     110:	e3a01000 	mov	r1, #0
     114:	e1a00003 	mov	r0, r3
     118:	eb00019d 	bl	794 <open>
     11c:	e50b000c 	str	r0, [fp, #-12]
     120:	e3a03000 	mov	r3, #0
     124:	e50b3008 	str	r3, [fp, #-8]
     128:	ea000007 	b	14c <main+0x14c>
     12c:	e24b3f86 	sub	r3, fp, #536	; 0x218
     130:	e3a02c02 	mov	r2, #512	; 0x200
     134:	e1a01003 	mov	r1, r3
     138:	e51b000c 	ldr	r0, [fp, #-12]
     13c:	eb000167 	bl	6e0 <read>
     140:	e51b3008 	ldr	r3, [fp, #-8]
     144:	e2833001 	add	r3, r3, #1
     148:	e50b3008 	str	r3, [fp, #-8]
     14c:	e51b3008 	ldr	r3, [fp, #-8]
     150:	e3530013 	cmp	r3, #19
     154:	dafffff4 	ble	12c <main+0x12c>
     158:	e51b000c 	ldr	r0, [fp, #-12]
     15c:	eb000171 	bl	728 <close>
     160:	eb00014c 	bl	698 <wait>
     164:	eb000142 	bl	674 <exit>
     168:	000011bc 	.word	0x000011bc
     16c:	00001194 	.word	0x00001194
     170:	000011a8 	.word	0x000011a8
     174:	00000202 	.word	0x00000202
     178:	000011b4 	.word	0x000011b4

0000017c <strcpy>:
     17c:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     180:	e28db000 	add	fp, sp, #0
     184:	e24dd014 	sub	sp, sp, #20
     188:	e50b0010 	str	r0, [fp, #-16]
     18c:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
     190:	e51b3010 	ldr	r3, [fp, #-16]
     194:	e50b3008 	str	r3, [fp, #-8]
     198:	e1a00000 	nop			; (mov r0, r0)
     19c:	e51b2014 	ldr	r2, [fp, #-20]	; 0xffffffec
     1a0:	e2823001 	add	r3, r2, #1
     1a4:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
     1a8:	e51b3010 	ldr	r3, [fp, #-16]
     1ac:	e2831001 	add	r1, r3, #1
     1b0:	e50b1010 	str	r1, [fp, #-16]
     1b4:	e5d22000 	ldrb	r2, [r2]
     1b8:	e5c32000 	strb	r2, [r3]
     1bc:	e5d33000 	ldrb	r3, [r3]
     1c0:	e3530000 	cmp	r3, #0
     1c4:	1afffff4 	bne	19c <strcpy+0x20>
     1c8:	e51b3008 	ldr	r3, [fp, #-8]
     1cc:	e1a00003 	mov	r0, r3
     1d0:	e28bd000 	add	sp, fp, #0
     1d4:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     1d8:	e12fff1e 	bx	lr

000001dc <strcmp>:
     1dc:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     1e0:	e28db000 	add	fp, sp, #0
     1e4:	e24dd00c 	sub	sp, sp, #12
     1e8:	e50b0008 	str	r0, [fp, #-8]
     1ec:	e50b100c 	str	r1, [fp, #-12]
     1f0:	ea000005 	b	20c <strcmp+0x30>
     1f4:	e51b3008 	ldr	r3, [fp, #-8]
     1f8:	e2833001 	add	r3, r3, #1
     1fc:	e50b3008 	str	r3, [fp, #-8]
     200:	e51b300c 	ldr	r3, [fp, #-12]
     204:	e2833001 	add	r3, r3, #1
     208:	e50b300c 	str	r3, [fp, #-12]
     20c:	e51b3008 	ldr	r3, [fp, #-8]
     210:	e5d33000 	ldrb	r3, [r3]
     214:	e3530000 	cmp	r3, #0
     218:	0a000005 	beq	234 <strcmp+0x58>
     21c:	e51b3008 	ldr	r3, [fp, #-8]
     220:	e5d32000 	ldrb	r2, [r3]
     224:	e51b300c 	ldr	r3, [fp, #-12]
     228:	e5d33000 	ldrb	r3, [r3]
     22c:	e1520003 	cmp	r2, r3
     230:	0affffef 	beq	1f4 <strcmp+0x18>
     234:	e51b3008 	ldr	r3, [fp, #-8]
     238:	e5d33000 	ldrb	r3, [r3]
     23c:	e1a02003 	mov	r2, r3
     240:	e51b300c 	ldr	r3, [fp, #-12]
     244:	e5d33000 	ldrb	r3, [r3]
     248:	e0423003 	sub	r3, r2, r3
     24c:	e1a00003 	mov	r0, r3
     250:	e28bd000 	add	sp, fp, #0
     254:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     258:	e12fff1e 	bx	lr

0000025c <strlen>:
     25c:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     260:	e28db000 	add	fp, sp, #0
     264:	e24dd014 	sub	sp, sp, #20
     268:	e50b0010 	str	r0, [fp, #-16]
     26c:	e3a03000 	mov	r3, #0
     270:	e50b3008 	str	r3, [fp, #-8]
     274:	ea000002 	b	284 <strlen+0x28>
     278:	e51b3008 	ldr	r3, [fp, #-8]
     27c:	e2833001 	add	r3, r3, #1
     280:	e50b3008 	str	r3, [fp, #-8]
     284:	e51b3008 	ldr	r3, [fp, #-8]
     288:	e51b2010 	ldr	r2, [fp, #-16]
     28c:	e0823003 	add	r3, r2, r3
     290:	e5d33000 	ldrb	r3, [r3]
     294:	e3530000 	cmp	r3, #0
     298:	1afffff6 	bne	278 <strlen+0x1c>
     29c:	e51b3008 	ldr	r3, [fp, #-8]
     2a0:	e1a00003 	mov	r0, r3
     2a4:	e28bd000 	add	sp, fp, #0
     2a8:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     2ac:	e12fff1e 	bx	lr

000002b0 <memset>:
     2b0:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     2b4:	e28db000 	add	fp, sp, #0
     2b8:	e24dd024 	sub	sp, sp, #36	; 0x24
     2bc:	e50b0018 	str	r0, [fp, #-24]	; 0xffffffe8
     2c0:	e50b101c 	str	r1, [fp, #-28]	; 0xffffffe4
     2c4:	e50b2020 	str	r2, [fp, #-32]	; 0xffffffe0
     2c8:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     2cc:	e50b3008 	str	r3, [fp, #-8]
     2d0:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     2d4:	e54b300d 	strb	r3, [fp, #-13]
     2d8:	e55b300d 	ldrb	r3, [fp, #-13]
     2dc:	e1a02c03 	lsl	r2, r3, #24
     2e0:	e55b300d 	ldrb	r3, [fp, #-13]
     2e4:	e1a03803 	lsl	r3, r3, #16
     2e8:	e1822003 	orr	r2, r2, r3
     2ec:	e55b300d 	ldrb	r3, [fp, #-13]
     2f0:	e1a03403 	lsl	r3, r3, #8
     2f4:	e1822003 	orr	r2, r2, r3
     2f8:	e55b300d 	ldrb	r3, [fp, #-13]
     2fc:	e1823003 	orr	r3, r2, r3
     300:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
     304:	ea000008 	b	32c <memset+0x7c>
     308:	e51b3008 	ldr	r3, [fp, #-8]
     30c:	e55b200d 	ldrb	r2, [fp, #-13]
     310:	e5c32000 	strb	r2, [r3]
     314:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
     318:	e2433001 	sub	r3, r3, #1
     31c:	e50b3020 	str	r3, [fp, #-32]	; 0xffffffe0
     320:	e51b3008 	ldr	r3, [fp, #-8]
     324:	e2833001 	add	r3, r3, #1
     328:	e50b3008 	str	r3, [fp, #-8]
     32c:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
     330:	e3530000 	cmp	r3, #0
     334:	0a000003 	beq	348 <memset+0x98>
     338:	e51b3008 	ldr	r3, [fp, #-8]
     33c:	e2033003 	and	r3, r3, #3
     340:	e3530000 	cmp	r3, #0
     344:	1affffef 	bne	308 <memset+0x58>
     348:	e51b3008 	ldr	r3, [fp, #-8]
     34c:	e50b300c 	str	r3, [fp, #-12]
     350:	ea000008 	b	378 <memset+0xc8>
     354:	e51b300c 	ldr	r3, [fp, #-12]
     358:	e51b2014 	ldr	r2, [fp, #-20]	; 0xffffffec
     35c:	e5832000 	str	r2, [r3]
     360:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
     364:	e2433004 	sub	r3, r3, #4
     368:	e50b3020 	str	r3, [fp, #-32]	; 0xffffffe0
     36c:	e51b300c 	ldr	r3, [fp, #-12]
     370:	e2833004 	add	r3, r3, #4
     374:	e50b300c 	str	r3, [fp, #-12]
     378:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
     37c:	e3530003 	cmp	r3, #3
     380:	8afffff3 	bhi	354 <memset+0xa4>
     384:	e51b300c 	ldr	r3, [fp, #-12]
     388:	e50b3008 	str	r3, [fp, #-8]
     38c:	ea000008 	b	3b4 <memset+0x104>
     390:	e51b3008 	ldr	r3, [fp, #-8]
     394:	e55b200d 	ldrb	r2, [fp, #-13]
     398:	e5c32000 	strb	r2, [r3]
     39c:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
     3a0:	e2433001 	sub	r3, r3, #1
     3a4:	e50b3020 	str	r3, [fp, #-32]	; 0xffffffe0
     3a8:	e51b3008 	ldr	r3, [fp, #-8]
     3ac:	e2833001 	add	r3, r3, #1
     3b0:	e50b3008 	str	r3, [fp, #-8]
     3b4:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
     3b8:	e3530000 	cmp	r3, #0
     3bc:	1afffff3 	bne	390 <memset+0xe0>
     3c0:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     3c4:	e1a00003 	mov	r0, r3
     3c8:	e28bd000 	add	sp, fp, #0
     3cc:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     3d0:	e12fff1e 	bx	lr

000003d4 <strchr>:
     3d4:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     3d8:	e28db000 	add	fp, sp, #0
     3dc:	e24dd00c 	sub	sp, sp, #12
     3e0:	e50b0008 	str	r0, [fp, #-8]
     3e4:	e1a03001 	mov	r3, r1
     3e8:	e54b3009 	strb	r3, [fp, #-9]
     3ec:	ea000009 	b	418 <strchr+0x44>
     3f0:	e51b3008 	ldr	r3, [fp, #-8]
     3f4:	e5d33000 	ldrb	r3, [r3]
     3f8:	e55b2009 	ldrb	r2, [fp, #-9]
     3fc:	e1520003 	cmp	r2, r3
     400:	1a000001 	bne	40c <strchr+0x38>
     404:	e51b3008 	ldr	r3, [fp, #-8]
     408:	ea000007 	b	42c <strchr+0x58>
     40c:	e51b3008 	ldr	r3, [fp, #-8]
     410:	e2833001 	add	r3, r3, #1
     414:	e50b3008 	str	r3, [fp, #-8]
     418:	e51b3008 	ldr	r3, [fp, #-8]
     41c:	e5d33000 	ldrb	r3, [r3]
     420:	e3530000 	cmp	r3, #0
     424:	1afffff1 	bne	3f0 <strchr+0x1c>
     428:	e3a03000 	mov	r3, #0
     42c:	e1a00003 	mov	r0, r3
     430:	e28bd000 	add	sp, fp, #0
     434:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     438:	e12fff1e 	bx	lr

0000043c <gets>:
     43c:	e92d4800 	push	{fp, lr}
     440:	e28db004 	add	fp, sp, #4
     444:	e24dd018 	sub	sp, sp, #24
     448:	e50b0018 	str	r0, [fp, #-24]	; 0xffffffe8
     44c:	e50b101c 	str	r1, [fp, #-28]	; 0xffffffe4
     450:	e3a03000 	mov	r3, #0
     454:	e50b3008 	str	r3, [fp, #-8]
     458:	ea000016 	b	4b8 <gets+0x7c>
     45c:	e24b300d 	sub	r3, fp, #13
     460:	e3a02001 	mov	r2, #1
     464:	e1a01003 	mov	r1, r3
     468:	e3a00000 	mov	r0, #0
     46c:	eb00009b 	bl	6e0 <read>
     470:	e50b000c 	str	r0, [fp, #-12]
     474:	e51b300c 	ldr	r3, [fp, #-12]
     478:	e3530000 	cmp	r3, #0
     47c:	da000013 	ble	4d0 <gets+0x94>
     480:	e51b3008 	ldr	r3, [fp, #-8]
     484:	e2832001 	add	r2, r3, #1
     488:	e50b2008 	str	r2, [fp, #-8]
     48c:	e1a02003 	mov	r2, r3
     490:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     494:	e0833002 	add	r3, r3, r2
     498:	e55b200d 	ldrb	r2, [fp, #-13]
     49c:	e5c32000 	strb	r2, [r3]
     4a0:	e55b300d 	ldrb	r3, [fp, #-13]
     4a4:	e353000a 	cmp	r3, #10
     4a8:	0a000009 	beq	4d4 <gets+0x98>
     4ac:	e55b300d 	ldrb	r3, [fp, #-13]
     4b0:	e353000d 	cmp	r3, #13
     4b4:	0a000006 	beq	4d4 <gets+0x98>
     4b8:	e51b3008 	ldr	r3, [fp, #-8]
     4bc:	e2833001 	add	r3, r3, #1
     4c0:	e51b201c 	ldr	r2, [fp, #-28]	; 0xffffffe4
     4c4:	e1520003 	cmp	r2, r3
     4c8:	caffffe3 	bgt	45c <gets+0x20>
     4cc:	ea000000 	b	4d4 <gets+0x98>
     4d0:	e1a00000 	nop			; (mov r0, r0)
     4d4:	e51b3008 	ldr	r3, [fp, #-8]
     4d8:	e51b2018 	ldr	r2, [fp, #-24]	; 0xffffffe8
     4dc:	e0823003 	add	r3, r2, r3
     4e0:	e3a02000 	mov	r2, #0
     4e4:	e5c32000 	strb	r2, [r3]
     4e8:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     4ec:	e1a00003 	mov	r0, r3
     4f0:	e24bd004 	sub	sp, fp, #4
     4f4:	e8bd8800 	pop	{fp, pc}

000004f8 <stat>:
     4f8:	e92d4800 	push	{fp, lr}
     4fc:	e28db004 	add	fp, sp, #4
     500:	e24dd010 	sub	sp, sp, #16
     504:	e50b0010 	str	r0, [fp, #-16]
     508:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
     50c:	e3a01000 	mov	r1, #0
     510:	e51b0010 	ldr	r0, [fp, #-16]
     514:	eb00009e 	bl	794 <open>
     518:	e50b0008 	str	r0, [fp, #-8]
     51c:	e51b3008 	ldr	r3, [fp, #-8]
     520:	e3530000 	cmp	r3, #0
     524:	aa000001 	bge	530 <stat+0x38>
     528:	e3e03000 	mvn	r3, #0
     52c:	ea000006 	b	54c <stat+0x54>
     530:	e51b1014 	ldr	r1, [fp, #-20]	; 0xffffffec
     534:	e51b0008 	ldr	r0, [fp, #-8]
     538:	eb0000b0 	bl	800 <fstat>
     53c:	e50b000c 	str	r0, [fp, #-12]
     540:	e51b0008 	ldr	r0, [fp, #-8]
     544:	eb000077 	bl	728 <close>
     548:	e51b300c 	ldr	r3, [fp, #-12]
     54c:	e1a00003 	mov	r0, r3
     550:	e24bd004 	sub	sp, fp, #4
     554:	e8bd8800 	pop	{fp, pc}

00000558 <atoi>:
     558:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     55c:	e28db000 	add	fp, sp, #0
     560:	e24dd014 	sub	sp, sp, #20
     564:	e50b0010 	str	r0, [fp, #-16]
     568:	e3a03000 	mov	r3, #0
     56c:	e50b3008 	str	r3, [fp, #-8]
     570:	ea00000c 	b	5a8 <atoi+0x50>
     574:	e51b2008 	ldr	r2, [fp, #-8]
     578:	e1a03002 	mov	r3, r2
     57c:	e1a03103 	lsl	r3, r3, #2
     580:	e0833002 	add	r3, r3, r2
     584:	e1a03083 	lsl	r3, r3, #1
     588:	e1a01003 	mov	r1, r3
     58c:	e51b3010 	ldr	r3, [fp, #-16]
     590:	e2832001 	add	r2, r3, #1
     594:	e50b2010 	str	r2, [fp, #-16]
     598:	e5d33000 	ldrb	r3, [r3]
     59c:	e0813003 	add	r3, r1, r3
     5a0:	e2433030 	sub	r3, r3, #48	; 0x30
     5a4:	e50b3008 	str	r3, [fp, #-8]
     5a8:	e51b3010 	ldr	r3, [fp, #-16]
     5ac:	e5d33000 	ldrb	r3, [r3]
     5b0:	e353002f 	cmp	r3, #47	; 0x2f
     5b4:	9a000003 	bls	5c8 <atoi+0x70>
     5b8:	e51b3010 	ldr	r3, [fp, #-16]
     5bc:	e5d33000 	ldrb	r3, [r3]
     5c0:	e3530039 	cmp	r3, #57	; 0x39
     5c4:	9affffea 	bls	574 <atoi+0x1c>
     5c8:	e51b3008 	ldr	r3, [fp, #-8]
     5cc:	e1a00003 	mov	r0, r3
     5d0:	e28bd000 	add	sp, fp, #0
     5d4:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     5d8:	e12fff1e 	bx	lr

000005dc <memmove>:
     5dc:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     5e0:	e28db000 	add	fp, sp, #0
     5e4:	e24dd01c 	sub	sp, sp, #28
     5e8:	e50b0010 	str	r0, [fp, #-16]
     5ec:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
     5f0:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
     5f4:	e51b3010 	ldr	r3, [fp, #-16]
     5f8:	e50b3008 	str	r3, [fp, #-8]
     5fc:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
     600:	e50b300c 	str	r3, [fp, #-12]
     604:	ea000007 	b	628 <memmove+0x4c>
     608:	e51b200c 	ldr	r2, [fp, #-12]
     60c:	e2823001 	add	r3, r2, #1
     610:	e50b300c 	str	r3, [fp, #-12]
     614:	e51b3008 	ldr	r3, [fp, #-8]
     618:	e2831001 	add	r1, r3, #1
     61c:	e50b1008 	str	r1, [fp, #-8]
     620:	e5d22000 	ldrb	r2, [r2]
     624:	e5c32000 	strb	r2, [r3]
     628:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     62c:	e2432001 	sub	r2, r3, #1
     630:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
     634:	e3530000 	cmp	r3, #0
     638:	cafffff2 	bgt	608 <memmove+0x2c>
     63c:	e51b3010 	ldr	r3, [fp, #-16]
     640:	e1a00003 	mov	r0, r3
     644:	e28bd000 	add	sp, fp, #0
     648:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     64c:	e12fff1e 	bx	lr

00000650 <fork>:
     650:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     654:	e1a04003 	mov	r4, r3
     658:	e1a03002 	mov	r3, r2
     65c:	e1a02001 	mov	r2, r1
     660:	e1a01000 	mov	r1, r0
     664:	e3a00001 	mov	r0, #1
     668:	ef000000 	svc	0x00000000
     66c:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     670:	e12fff1e 	bx	lr

00000674 <exit>:
     674:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     678:	e1a04003 	mov	r4, r3
     67c:	e1a03002 	mov	r3, r2
     680:	e1a02001 	mov	r2, r1
     684:	e1a01000 	mov	r1, r0
     688:	e3a00002 	mov	r0, #2
     68c:	ef000000 	svc	0x00000000
     690:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     694:	e12fff1e 	bx	lr

00000698 <wait>:
     698:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     69c:	e1a04003 	mov	r4, r3
     6a0:	e1a03002 	mov	r3, r2
     6a4:	e1a02001 	mov	r2, r1
     6a8:	e1a01000 	mov	r1, r0
     6ac:	e3a00003 	mov	r0, #3
     6b0:	ef000000 	svc	0x00000000
     6b4:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     6b8:	e12fff1e 	bx	lr

000006bc <pipe>:
     6bc:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     6c0:	e1a04003 	mov	r4, r3
     6c4:	e1a03002 	mov	r3, r2
     6c8:	e1a02001 	mov	r2, r1
     6cc:	e1a01000 	mov	r1, r0
     6d0:	e3a00004 	mov	r0, #4
     6d4:	ef000000 	svc	0x00000000
     6d8:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     6dc:	e12fff1e 	bx	lr

000006e0 <read>:
     6e0:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     6e4:	e1a04003 	mov	r4, r3
     6e8:	e1a03002 	mov	r3, r2
     6ec:	e1a02001 	mov	r2, r1
     6f0:	e1a01000 	mov	r1, r0
     6f4:	e3a00005 	mov	r0, #5
     6f8:	ef000000 	svc	0x00000000
     6fc:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     700:	e12fff1e 	bx	lr

00000704 <write>:
     704:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     708:	e1a04003 	mov	r4, r3
     70c:	e1a03002 	mov	r3, r2
     710:	e1a02001 	mov	r2, r1
     714:	e1a01000 	mov	r1, r0
     718:	e3a00010 	mov	r0, #16
     71c:	ef000000 	svc	0x00000000
     720:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     724:	e12fff1e 	bx	lr

00000728 <close>:
     728:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     72c:	e1a04003 	mov	r4, r3
     730:	e1a03002 	mov	r3, r2
     734:	e1a02001 	mov	r2, r1
     738:	e1a01000 	mov	r1, r0
     73c:	e3a00015 	mov	r0, #21
     740:	ef000000 	svc	0x00000000
     744:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     748:	e12fff1e 	bx	lr

0000074c <kill>:
     74c:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     750:	e1a04003 	mov	r4, r3
     754:	e1a03002 	mov	r3, r2
     758:	e1a02001 	mov	r2, r1
     75c:	e1a01000 	mov	r1, r0
     760:	e3a00006 	mov	r0, #6
     764:	ef000000 	svc	0x00000000
     768:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     76c:	e12fff1e 	bx	lr

00000770 <exec>:
     770:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     774:	e1a04003 	mov	r4, r3
     778:	e1a03002 	mov	r3, r2
     77c:	e1a02001 	mov	r2, r1
     780:	e1a01000 	mov	r1, r0
     784:	e3a00007 	mov	r0, #7
     788:	ef000000 	svc	0x00000000
     78c:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     790:	e12fff1e 	bx	lr

00000794 <open>:
     794:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     798:	e1a04003 	mov	r4, r3
     79c:	e1a03002 	mov	r3, r2
     7a0:	e1a02001 	mov	r2, r1
     7a4:	e1a01000 	mov	r1, r0
     7a8:	e3a0000f 	mov	r0, #15
     7ac:	ef000000 	svc	0x00000000
     7b0:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     7b4:	e12fff1e 	bx	lr

000007b8 <mknod>:
     7b8:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     7bc:	e1a04003 	mov	r4, r3
     7c0:	e1a03002 	mov	r3, r2
     7c4:	e1a02001 	mov	r2, r1
     7c8:	e1a01000 	mov	r1, r0
     7cc:	e3a00011 	mov	r0, #17
     7d0:	ef000000 	svc	0x00000000
     7d4:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     7d8:	e12fff1e 	bx	lr

000007dc <unlink>:
     7dc:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     7e0:	e1a04003 	mov	r4, r3
     7e4:	e1a03002 	mov	r3, r2
     7e8:	e1a02001 	mov	r2, r1
     7ec:	e1a01000 	mov	r1, r0
     7f0:	e3a00012 	mov	r0, #18
     7f4:	ef000000 	svc	0x00000000
     7f8:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     7fc:	e12fff1e 	bx	lr

00000800 <fstat>:
     800:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     804:	e1a04003 	mov	r4, r3
     808:	e1a03002 	mov	r3, r2
     80c:	e1a02001 	mov	r2, r1
     810:	e1a01000 	mov	r1, r0
     814:	e3a00008 	mov	r0, #8
     818:	ef000000 	svc	0x00000000
     81c:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     820:	e12fff1e 	bx	lr

00000824 <link>:
     824:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     828:	e1a04003 	mov	r4, r3
     82c:	e1a03002 	mov	r3, r2
     830:	e1a02001 	mov	r2, r1
     834:	e1a01000 	mov	r1, r0
     838:	e3a00013 	mov	r0, #19
     83c:	ef000000 	svc	0x00000000
     840:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     844:	e12fff1e 	bx	lr

00000848 <mkdir>:
     848:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     84c:	e1a04003 	mov	r4, r3
     850:	e1a03002 	mov	r3, r2
     854:	e1a02001 	mov	r2, r1
     858:	e1a01000 	mov	r1, r0
     85c:	e3a00014 	mov	r0, #20
     860:	ef000000 	svc	0x00000000
     864:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     868:	e12fff1e 	bx	lr

0000086c <chdir>:
     86c:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     870:	e1a04003 	mov	r4, r3
     874:	e1a03002 	mov	r3, r2
     878:	e1a02001 	mov	r2, r1
     87c:	e1a01000 	mov	r1, r0
     880:	e3a00009 	mov	r0, #9
     884:	ef000000 	svc	0x00000000
     888:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     88c:	e12fff1e 	bx	lr

00000890 <dup>:
     890:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     894:	e1a04003 	mov	r4, r3
     898:	e1a03002 	mov	r3, r2
     89c:	e1a02001 	mov	r2, r1
     8a0:	e1a01000 	mov	r1, r0
     8a4:	e3a0000a 	mov	r0, #10
     8a8:	ef000000 	svc	0x00000000
     8ac:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     8b0:	e12fff1e 	bx	lr

000008b4 <getpid>:
     8b4:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     8b8:	e1a04003 	mov	r4, r3
     8bc:	e1a03002 	mov	r3, r2
     8c0:	e1a02001 	mov	r2, r1
     8c4:	e1a01000 	mov	r1, r0
     8c8:	e3a0000b 	mov	r0, #11
     8cc:	ef000000 	svc	0x00000000
     8d0:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     8d4:	e12fff1e 	bx	lr

000008d8 <sbrk>:
     8d8:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     8dc:	e1a04003 	mov	r4, r3
     8e0:	e1a03002 	mov	r3, r2
     8e4:	e1a02001 	mov	r2, r1
     8e8:	e1a01000 	mov	r1, r0
     8ec:	e3a0000c 	mov	r0, #12
     8f0:	ef000000 	svc	0x00000000
     8f4:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     8f8:	e12fff1e 	bx	lr

000008fc <sleep>:
     8fc:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     900:	e1a04003 	mov	r4, r3
     904:	e1a03002 	mov	r3, r2
     908:	e1a02001 	mov	r2, r1
     90c:	e1a01000 	mov	r1, r0
     910:	e3a0000d 	mov	r0, #13
     914:	ef000000 	svc	0x00000000
     918:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     91c:	e12fff1e 	bx	lr

00000920 <uptime>:
     920:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     924:	e1a04003 	mov	r4, r3
     928:	e1a03002 	mov	r3, r2
     92c:	e1a02001 	mov	r2, r1
     930:	e1a01000 	mov	r1, r0
     934:	e3a0000e 	mov	r0, #14
     938:	ef000000 	svc	0x00000000
     93c:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     940:	e12fff1e 	bx	lr

00000944 <disproc>:
     944:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     948:	e1a04003 	mov	r4, r3
     94c:	e1a03002 	mov	r3, r2
     950:	e1a02001 	mov	r2, r1
     954:	e1a01000 	mov	r1, r0
     958:	e3a00016 	mov	r0, #22
     95c:	ef000000 	svc	0x00000000
     960:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     964:	e12fff1e 	bx	lr

00000968 <putc>:
     968:	e92d4800 	push	{fp, lr}
     96c:	e28db004 	add	fp, sp, #4
     970:	e24dd008 	sub	sp, sp, #8
     974:	e50b0008 	str	r0, [fp, #-8]
     978:	e1a03001 	mov	r3, r1
     97c:	e54b3009 	strb	r3, [fp, #-9]
     980:	e24b3009 	sub	r3, fp, #9
     984:	e3a02001 	mov	r2, #1
     988:	e1a01003 	mov	r1, r3
     98c:	e51b0008 	ldr	r0, [fp, #-8]
     990:	ebffff5b 	bl	704 <write>
     994:	e1a00000 	nop			; (mov r0, r0)
     998:	e24bd004 	sub	sp, fp, #4
     99c:	e8bd8800 	pop	{fp, pc}

000009a0 <printint>:
     9a0:	e92d4800 	push	{fp, lr}
     9a4:	e28db004 	add	fp, sp, #4
     9a8:	e24dd030 	sub	sp, sp, #48	; 0x30
     9ac:	e50b0028 	str	r0, [fp, #-40]	; 0xffffffd8
     9b0:	e50b102c 	str	r1, [fp, #-44]	; 0xffffffd4
     9b4:	e50b2030 	str	r2, [fp, #-48]	; 0xffffffd0
     9b8:	e50b3034 	str	r3, [fp, #-52]	; 0xffffffcc
     9bc:	e3a03000 	mov	r3, #0
     9c0:	e50b300c 	str	r3, [fp, #-12]
     9c4:	e51b3034 	ldr	r3, [fp, #-52]	; 0xffffffcc
     9c8:	e3530000 	cmp	r3, #0
     9cc:	0a000008 	beq	9f4 <printint+0x54>
     9d0:	e51b302c 	ldr	r3, [fp, #-44]	; 0xffffffd4
     9d4:	e3530000 	cmp	r3, #0
     9d8:	aa000005 	bge	9f4 <printint+0x54>
     9dc:	e3a03001 	mov	r3, #1
     9e0:	e50b300c 	str	r3, [fp, #-12]
     9e4:	e51b302c 	ldr	r3, [fp, #-44]	; 0xffffffd4
     9e8:	e2633000 	rsb	r3, r3, #0
     9ec:	e50b3010 	str	r3, [fp, #-16]
     9f0:	ea000001 	b	9fc <printint+0x5c>
     9f4:	e51b302c 	ldr	r3, [fp, #-44]	; 0xffffffd4
     9f8:	e50b3010 	str	r3, [fp, #-16]
     9fc:	e3a03000 	mov	r3, #0
     a00:	e50b3008 	str	r3, [fp, #-8]
     a04:	e51b2030 	ldr	r2, [fp, #-48]	; 0xffffffd0
     a08:	e51b3010 	ldr	r3, [fp, #-16]
     a0c:	e1a01002 	mov	r1, r2
     a10:	e1a00003 	mov	r0, r3
     a14:	eb0001d5 	bl	1170 <__aeabi_uidivmod>
     a18:	e1a03001 	mov	r3, r1
     a1c:	e1a01003 	mov	r1, r3
     a20:	e51b3008 	ldr	r3, [fp, #-8]
     a24:	e2832001 	add	r2, r3, #1
     a28:	e50b2008 	str	r2, [fp, #-8]
     a2c:	e59f20a0 	ldr	r2, [pc, #160]	; ad4 <printint+0x134>
     a30:	e7d22001 	ldrb	r2, [r2, r1]
     a34:	e2433004 	sub	r3, r3, #4
     a38:	e083300b 	add	r3, r3, fp
     a3c:	e543201c 	strb	r2, [r3, #-28]	; 0xffffffe4
     a40:	e51b3030 	ldr	r3, [fp, #-48]	; 0xffffffd0
     a44:	e1a01003 	mov	r1, r3
     a48:	e51b0010 	ldr	r0, [fp, #-16]
     a4c:	eb00018a 	bl	107c <__udivsi3>
     a50:	e1a03000 	mov	r3, r0
     a54:	e50b3010 	str	r3, [fp, #-16]
     a58:	e51b3010 	ldr	r3, [fp, #-16]
     a5c:	e3530000 	cmp	r3, #0
     a60:	1affffe7 	bne	a04 <printint+0x64>
     a64:	e51b300c 	ldr	r3, [fp, #-12]
     a68:	e3530000 	cmp	r3, #0
     a6c:	0a00000e 	beq	aac <printint+0x10c>
     a70:	e51b3008 	ldr	r3, [fp, #-8]
     a74:	e2832001 	add	r2, r3, #1
     a78:	e50b2008 	str	r2, [fp, #-8]
     a7c:	e2433004 	sub	r3, r3, #4
     a80:	e083300b 	add	r3, r3, fp
     a84:	e3a0202d 	mov	r2, #45	; 0x2d
     a88:	e543201c 	strb	r2, [r3, #-28]	; 0xffffffe4
     a8c:	ea000006 	b	aac <printint+0x10c>
     a90:	e24b2020 	sub	r2, fp, #32
     a94:	e51b3008 	ldr	r3, [fp, #-8]
     a98:	e0823003 	add	r3, r2, r3
     a9c:	e5d33000 	ldrb	r3, [r3]
     aa0:	e1a01003 	mov	r1, r3
     aa4:	e51b0028 	ldr	r0, [fp, #-40]	; 0xffffffd8
     aa8:	ebffffae 	bl	968 <putc>
     aac:	e51b3008 	ldr	r3, [fp, #-8]
     ab0:	e2433001 	sub	r3, r3, #1
     ab4:	e50b3008 	str	r3, [fp, #-8]
     ab8:	e51b3008 	ldr	r3, [fp, #-8]
     abc:	e3530000 	cmp	r3, #0
     ac0:	aafffff2 	bge	a90 <printint+0xf0>
     ac4:	e1a00000 	nop			; (mov r0, r0)
     ac8:	e1a00000 	nop			; (mov r0, r0)
     acc:	e24bd004 	sub	sp, fp, #4
     ad0:	e8bd8800 	pop	{fp, pc}
     ad4:	000011d0 	.word	0x000011d0

00000ad8 <printf>:
     ad8:	e92d000e 	push	{r1, r2, r3}
     adc:	e92d4800 	push	{fp, lr}
     ae0:	e28db004 	add	fp, sp, #4
     ae4:	e24dd024 	sub	sp, sp, #36	; 0x24
     ae8:	e50b0024 	str	r0, [fp, #-36]	; 0xffffffdc
     aec:	e3a03000 	mov	r3, #0
     af0:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
     af4:	e28b3008 	add	r3, fp, #8
     af8:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
     afc:	e3a03000 	mov	r3, #0
     b00:	e50b3010 	str	r3, [fp, #-16]
     b04:	ea000074 	b	cdc <printf+0x204>
     b08:	e59b2004 	ldr	r2, [fp, #4]
     b0c:	e51b3010 	ldr	r3, [fp, #-16]
     b10:	e0823003 	add	r3, r2, r3
     b14:	e5d33000 	ldrb	r3, [r3]
     b18:	e50b301c 	str	r3, [fp, #-28]	; 0xffffffe4
     b1c:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
     b20:	e3530000 	cmp	r3, #0
     b24:	1a00000b 	bne	b58 <printf+0x80>
     b28:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     b2c:	e3530025 	cmp	r3, #37	; 0x25
     b30:	1a000002 	bne	b40 <printf+0x68>
     b34:	e3a03025 	mov	r3, #37	; 0x25
     b38:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
     b3c:	ea000063 	b	cd0 <printf+0x1f8>
     b40:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     b44:	e6ef3073 	uxtb	r3, r3
     b48:	e1a01003 	mov	r1, r3
     b4c:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     b50:	ebffff84 	bl	968 <putc>
     b54:	ea00005d 	b	cd0 <printf+0x1f8>
     b58:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
     b5c:	e3530025 	cmp	r3, #37	; 0x25
     b60:	1a00005a 	bne	cd0 <printf+0x1f8>
     b64:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     b68:	e3530064 	cmp	r3, #100	; 0x64
     b6c:	1a00000a 	bne	b9c <printf+0xc4>
     b70:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     b74:	e5933000 	ldr	r3, [r3]
     b78:	e1a01003 	mov	r1, r3
     b7c:	e3a03001 	mov	r3, #1
     b80:	e3a0200a 	mov	r2, #10
     b84:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     b88:	ebffff84 	bl	9a0 <printint>
     b8c:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     b90:	e2833004 	add	r3, r3, #4
     b94:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
     b98:	ea00004a 	b	cc8 <printf+0x1f0>
     b9c:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     ba0:	e3530078 	cmp	r3, #120	; 0x78
     ba4:	0a000002 	beq	bb4 <printf+0xdc>
     ba8:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     bac:	e3530070 	cmp	r3, #112	; 0x70
     bb0:	1a00000a 	bne	be0 <printf+0x108>
     bb4:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     bb8:	e5933000 	ldr	r3, [r3]
     bbc:	e1a01003 	mov	r1, r3
     bc0:	e3a03000 	mov	r3, #0
     bc4:	e3a02010 	mov	r2, #16
     bc8:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     bcc:	ebffff73 	bl	9a0 <printint>
     bd0:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     bd4:	e2833004 	add	r3, r3, #4
     bd8:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
     bdc:	ea000039 	b	cc8 <printf+0x1f0>
     be0:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     be4:	e3530073 	cmp	r3, #115	; 0x73
     be8:	1a000018 	bne	c50 <printf+0x178>
     bec:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     bf0:	e5933000 	ldr	r3, [r3]
     bf4:	e50b300c 	str	r3, [fp, #-12]
     bf8:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     bfc:	e2833004 	add	r3, r3, #4
     c00:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
     c04:	e51b300c 	ldr	r3, [fp, #-12]
     c08:	e3530000 	cmp	r3, #0
     c0c:	1a00000a 	bne	c3c <printf+0x164>
     c10:	e59f30f4 	ldr	r3, [pc, #244]	; d0c <printf+0x234>
     c14:	e50b300c 	str	r3, [fp, #-12]
     c18:	ea000007 	b	c3c <printf+0x164>
     c1c:	e51b300c 	ldr	r3, [fp, #-12]
     c20:	e5d33000 	ldrb	r3, [r3]
     c24:	e1a01003 	mov	r1, r3
     c28:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     c2c:	ebffff4d 	bl	968 <putc>
     c30:	e51b300c 	ldr	r3, [fp, #-12]
     c34:	e2833001 	add	r3, r3, #1
     c38:	e50b300c 	str	r3, [fp, #-12]
     c3c:	e51b300c 	ldr	r3, [fp, #-12]
     c40:	e5d33000 	ldrb	r3, [r3]
     c44:	e3530000 	cmp	r3, #0
     c48:	1afffff3 	bne	c1c <printf+0x144>
     c4c:	ea00001d 	b	cc8 <printf+0x1f0>
     c50:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     c54:	e3530063 	cmp	r3, #99	; 0x63
     c58:	1a000009 	bne	c84 <printf+0x1ac>
     c5c:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     c60:	e5933000 	ldr	r3, [r3]
     c64:	e6ef3073 	uxtb	r3, r3
     c68:	e1a01003 	mov	r1, r3
     c6c:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     c70:	ebffff3c 	bl	968 <putc>
     c74:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     c78:	e2833004 	add	r3, r3, #4
     c7c:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
     c80:	ea000010 	b	cc8 <printf+0x1f0>
     c84:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     c88:	e3530025 	cmp	r3, #37	; 0x25
     c8c:	1a000005 	bne	ca8 <printf+0x1d0>
     c90:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     c94:	e6ef3073 	uxtb	r3, r3
     c98:	e1a01003 	mov	r1, r3
     c9c:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     ca0:	ebffff30 	bl	968 <putc>
     ca4:	ea000007 	b	cc8 <printf+0x1f0>
     ca8:	e3a01025 	mov	r1, #37	; 0x25
     cac:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     cb0:	ebffff2c 	bl	968 <putc>
     cb4:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     cb8:	e6ef3073 	uxtb	r3, r3
     cbc:	e1a01003 	mov	r1, r3
     cc0:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     cc4:	ebffff27 	bl	968 <putc>
     cc8:	e3a03000 	mov	r3, #0
     ccc:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
     cd0:	e51b3010 	ldr	r3, [fp, #-16]
     cd4:	e2833001 	add	r3, r3, #1
     cd8:	e50b3010 	str	r3, [fp, #-16]
     cdc:	e59b2004 	ldr	r2, [fp, #4]
     ce0:	e51b3010 	ldr	r3, [fp, #-16]
     ce4:	e0823003 	add	r3, r2, r3
     ce8:	e5d33000 	ldrb	r3, [r3]
     cec:	e3530000 	cmp	r3, #0
     cf0:	1affff84 	bne	b08 <printf+0x30>
     cf4:	e1a00000 	nop			; (mov r0, r0)
     cf8:	e1a00000 	nop			; (mov r0, r0)
     cfc:	e24bd004 	sub	sp, fp, #4
     d00:	e8bd4800 	pop	{fp, lr}
     d04:	e28dd00c 	add	sp, sp, #12
     d08:	e12fff1e 	bx	lr
     d0c:	000011c8 	.word	0x000011c8

00000d10 <free>:
     d10:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     d14:	e28db000 	add	fp, sp, #0
     d18:	e24dd014 	sub	sp, sp, #20
     d1c:	e50b0010 	str	r0, [fp, #-16]
     d20:	e51b3010 	ldr	r3, [fp, #-16]
     d24:	e2433008 	sub	r3, r3, #8
     d28:	e50b300c 	str	r3, [fp, #-12]
     d2c:	e59f3154 	ldr	r3, [pc, #340]	; e88 <free+0x178>
     d30:	e5933000 	ldr	r3, [r3]
     d34:	e50b3008 	str	r3, [fp, #-8]
     d38:	ea000010 	b	d80 <free+0x70>
     d3c:	e51b3008 	ldr	r3, [fp, #-8]
     d40:	e5933000 	ldr	r3, [r3]
     d44:	e51b2008 	ldr	r2, [fp, #-8]
     d48:	e1520003 	cmp	r2, r3
     d4c:	3a000008 	bcc	d74 <free+0x64>
     d50:	e51b200c 	ldr	r2, [fp, #-12]
     d54:	e51b3008 	ldr	r3, [fp, #-8]
     d58:	e1520003 	cmp	r2, r3
     d5c:	8a000010 	bhi	da4 <free+0x94>
     d60:	e51b3008 	ldr	r3, [fp, #-8]
     d64:	e5933000 	ldr	r3, [r3]
     d68:	e51b200c 	ldr	r2, [fp, #-12]
     d6c:	e1520003 	cmp	r2, r3
     d70:	3a00000b 	bcc	da4 <free+0x94>
     d74:	e51b3008 	ldr	r3, [fp, #-8]
     d78:	e5933000 	ldr	r3, [r3]
     d7c:	e50b3008 	str	r3, [fp, #-8]
     d80:	e51b200c 	ldr	r2, [fp, #-12]
     d84:	e51b3008 	ldr	r3, [fp, #-8]
     d88:	e1520003 	cmp	r2, r3
     d8c:	9affffea 	bls	d3c <free+0x2c>
     d90:	e51b3008 	ldr	r3, [fp, #-8]
     d94:	e5933000 	ldr	r3, [r3]
     d98:	e51b200c 	ldr	r2, [fp, #-12]
     d9c:	e1520003 	cmp	r2, r3
     da0:	2affffe5 	bcs	d3c <free+0x2c>
     da4:	e51b300c 	ldr	r3, [fp, #-12]
     da8:	e5933004 	ldr	r3, [r3, #4]
     dac:	e1a03183 	lsl	r3, r3, #3
     db0:	e51b200c 	ldr	r2, [fp, #-12]
     db4:	e0822003 	add	r2, r2, r3
     db8:	e51b3008 	ldr	r3, [fp, #-8]
     dbc:	e5933000 	ldr	r3, [r3]
     dc0:	e1520003 	cmp	r2, r3
     dc4:	1a00000d 	bne	e00 <free+0xf0>
     dc8:	e51b300c 	ldr	r3, [fp, #-12]
     dcc:	e5932004 	ldr	r2, [r3, #4]
     dd0:	e51b3008 	ldr	r3, [fp, #-8]
     dd4:	e5933000 	ldr	r3, [r3]
     dd8:	e5933004 	ldr	r3, [r3, #4]
     ddc:	e0822003 	add	r2, r2, r3
     de0:	e51b300c 	ldr	r3, [fp, #-12]
     de4:	e5832004 	str	r2, [r3, #4]
     de8:	e51b3008 	ldr	r3, [fp, #-8]
     dec:	e5933000 	ldr	r3, [r3]
     df0:	e5932000 	ldr	r2, [r3]
     df4:	e51b300c 	ldr	r3, [fp, #-12]
     df8:	e5832000 	str	r2, [r3]
     dfc:	ea000003 	b	e10 <free+0x100>
     e00:	e51b3008 	ldr	r3, [fp, #-8]
     e04:	e5932000 	ldr	r2, [r3]
     e08:	e51b300c 	ldr	r3, [fp, #-12]
     e0c:	e5832000 	str	r2, [r3]
     e10:	e51b3008 	ldr	r3, [fp, #-8]
     e14:	e5933004 	ldr	r3, [r3, #4]
     e18:	e1a03183 	lsl	r3, r3, #3
     e1c:	e51b2008 	ldr	r2, [fp, #-8]
     e20:	e0823003 	add	r3, r2, r3
     e24:	e51b200c 	ldr	r2, [fp, #-12]
     e28:	e1520003 	cmp	r2, r3
     e2c:	1a00000b 	bne	e60 <free+0x150>
     e30:	e51b3008 	ldr	r3, [fp, #-8]
     e34:	e5932004 	ldr	r2, [r3, #4]
     e38:	e51b300c 	ldr	r3, [fp, #-12]
     e3c:	e5933004 	ldr	r3, [r3, #4]
     e40:	e0822003 	add	r2, r2, r3
     e44:	e51b3008 	ldr	r3, [fp, #-8]
     e48:	e5832004 	str	r2, [r3, #4]
     e4c:	e51b300c 	ldr	r3, [fp, #-12]
     e50:	e5932000 	ldr	r2, [r3]
     e54:	e51b3008 	ldr	r3, [fp, #-8]
     e58:	e5832000 	str	r2, [r3]
     e5c:	ea000002 	b	e6c <free+0x15c>
     e60:	e51b3008 	ldr	r3, [fp, #-8]
     e64:	e51b200c 	ldr	r2, [fp, #-12]
     e68:	e5832000 	str	r2, [r3]
     e6c:	e59f2014 	ldr	r2, [pc, #20]	; e88 <free+0x178>
     e70:	e51b3008 	ldr	r3, [fp, #-8]
     e74:	e5823000 	str	r3, [r2]
     e78:	e1a00000 	nop			; (mov r0, r0)
     e7c:	e28bd000 	add	sp, fp, #0
     e80:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     e84:	e12fff1e 	bx	lr
     e88:	000011ec 	.word	0x000011ec

00000e8c <morecore>:
     e8c:	e92d4800 	push	{fp, lr}
     e90:	e28db004 	add	fp, sp, #4
     e94:	e24dd010 	sub	sp, sp, #16
     e98:	e50b0010 	str	r0, [fp, #-16]
     e9c:	e51b3010 	ldr	r3, [fp, #-16]
     ea0:	e3530a01 	cmp	r3, #4096	; 0x1000
     ea4:	2a000001 	bcs	eb0 <morecore+0x24>
     ea8:	e3a03a01 	mov	r3, #4096	; 0x1000
     eac:	e50b3010 	str	r3, [fp, #-16]
     eb0:	e51b3010 	ldr	r3, [fp, #-16]
     eb4:	e1a03183 	lsl	r3, r3, #3
     eb8:	e1a00003 	mov	r0, r3
     ebc:	ebfffe85 	bl	8d8 <sbrk>
     ec0:	e50b0008 	str	r0, [fp, #-8]
     ec4:	e51b3008 	ldr	r3, [fp, #-8]
     ec8:	e3730001 	cmn	r3, #1
     ecc:	1a000001 	bne	ed8 <morecore+0x4c>
     ed0:	e3a03000 	mov	r3, #0
     ed4:	ea00000a 	b	f04 <morecore+0x78>
     ed8:	e51b3008 	ldr	r3, [fp, #-8]
     edc:	e50b300c 	str	r3, [fp, #-12]
     ee0:	e51b300c 	ldr	r3, [fp, #-12]
     ee4:	e51b2010 	ldr	r2, [fp, #-16]
     ee8:	e5832004 	str	r2, [r3, #4]
     eec:	e51b300c 	ldr	r3, [fp, #-12]
     ef0:	e2833008 	add	r3, r3, #8
     ef4:	e1a00003 	mov	r0, r3
     ef8:	ebffff84 	bl	d10 <free>
     efc:	e59f300c 	ldr	r3, [pc, #12]	; f10 <morecore+0x84>
     f00:	e5933000 	ldr	r3, [r3]
     f04:	e1a00003 	mov	r0, r3
     f08:	e24bd004 	sub	sp, fp, #4
     f0c:	e8bd8800 	pop	{fp, pc}
     f10:	000011ec 	.word	0x000011ec

00000f14 <malloc>:
     f14:	e92d4800 	push	{fp, lr}
     f18:	e28db004 	add	fp, sp, #4
     f1c:	e24dd018 	sub	sp, sp, #24
     f20:	e50b0018 	str	r0, [fp, #-24]	; 0xffffffe8
     f24:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     f28:	e2833007 	add	r3, r3, #7
     f2c:	e1a031a3 	lsr	r3, r3, #3
     f30:	e2833001 	add	r3, r3, #1
     f34:	e50b3010 	str	r3, [fp, #-16]
     f38:	e59f3134 	ldr	r3, [pc, #308]	; 1074 <malloc+0x160>
     f3c:	e5933000 	ldr	r3, [r3]
     f40:	e50b300c 	str	r3, [fp, #-12]
     f44:	e51b300c 	ldr	r3, [fp, #-12]
     f48:	e3530000 	cmp	r3, #0
     f4c:	1a00000b 	bne	f80 <malloc+0x6c>
     f50:	e59f3120 	ldr	r3, [pc, #288]	; 1078 <malloc+0x164>
     f54:	e50b300c 	str	r3, [fp, #-12]
     f58:	e59f2114 	ldr	r2, [pc, #276]	; 1074 <malloc+0x160>
     f5c:	e51b300c 	ldr	r3, [fp, #-12]
     f60:	e5823000 	str	r3, [r2]
     f64:	e59f3108 	ldr	r3, [pc, #264]	; 1074 <malloc+0x160>
     f68:	e5933000 	ldr	r3, [r3]
     f6c:	e59f2104 	ldr	r2, [pc, #260]	; 1078 <malloc+0x164>
     f70:	e5823000 	str	r3, [r2]
     f74:	e59f30fc 	ldr	r3, [pc, #252]	; 1078 <malloc+0x164>
     f78:	e3a02000 	mov	r2, #0
     f7c:	e5832004 	str	r2, [r3, #4]
     f80:	e51b300c 	ldr	r3, [fp, #-12]
     f84:	e5933000 	ldr	r3, [r3]
     f88:	e50b3008 	str	r3, [fp, #-8]
     f8c:	e51b3008 	ldr	r3, [fp, #-8]
     f90:	e5933004 	ldr	r3, [r3, #4]
     f94:	e51b2010 	ldr	r2, [fp, #-16]
     f98:	e1520003 	cmp	r2, r3
     f9c:	8a00001e 	bhi	101c <malloc+0x108>
     fa0:	e51b3008 	ldr	r3, [fp, #-8]
     fa4:	e5933004 	ldr	r3, [r3, #4]
     fa8:	e51b2010 	ldr	r2, [fp, #-16]
     fac:	e1520003 	cmp	r2, r3
     fb0:	1a000004 	bne	fc8 <malloc+0xb4>
     fb4:	e51b3008 	ldr	r3, [fp, #-8]
     fb8:	e5932000 	ldr	r2, [r3]
     fbc:	e51b300c 	ldr	r3, [fp, #-12]
     fc0:	e5832000 	str	r2, [r3]
     fc4:	ea00000e 	b	1004 <malloc+0xf0>
     fc8:	e51b3008 	ldr	r3, [fp, #-8]
     fcc:	e5932004 	ldr	r2, [r3, #4]
     fd0:	e51b3010 	ldr	r3, [fp, #-16]
     fd4:	e0422003 	sub	r2, r2, r3
     fd8:	e51b3008 	ldr	r3, [fp, #-8]
     fdc:	e5832004 	str	r2, [r3, #4]
     fe0:	e51b3008 	ldr	r3, [fp, #-8]
     fe4:	e5933004 	ldr	r3, [r3, #4]
     fe8:	e1a03183 	lsl	r3, r3, #3
     fec:	e51b2008 	ldr	r2, [fp, #-8]
     ff0:	e0823003 	add	r3, r2, r3
     ff4:	e50b3008 	str	r3, [fp, #-8]
     ff8:	e51b3008 	ldr	r3, [fp, #-8]
     ffc:	e51b2010 	ldr	r2, [fp, #-16]
    1000:	e5832004 	str	r2, [r3, #4]
    1004:	e59f2068 	ldr	r2, [pc, #104]	; 1074 <malloc+0x160>
    1008:	e51b300c 	ldr	r3, [fp, #-12]
    100c:	e5823000 	str	r3, [r2]
    1010:	e51b3008 	ldr	r3, [fp, #-8]
    1014:	e2833008 	add	r3, r3, #8
    1018:	ea000012 	b	1068 <malloc+0x154>
    101c:	e59f3050 	ldr	r3, [pc, #80]	; 1074 <malloc+0x160>
    1020:	e5933000 	ldr	r3, [r3]
    1024:	e51b2008 	ldr	r2, [fp, #-8]
    1028:	e1520003 	cmp	r2, r3
    102c:	1a000007 	bne	1050 <malloc+0x13c>
    1030:	e51b0010 	ldr	r0, [fp, #-16]
    1034:	ebffff94 	bl	e8c <morecore>
    1038:	e50b0008 	str	r0, [fp, #-8]
    103c:	e51b3008 	ldr	r3, [fp, #-8]
    1040:	e3530000 	cmp	r3, #0
    1044:	1a000001 	bne	1050 <malloc+0x13c>
    1048:	e3a03000 	mov	r3, #0
    104c:	ea000005 	b	1068 <malloc+0x154>
    1050:	e51b3008 	ldr	r3, [fp, #-8]
    1054:	e50b300c 	str	r3, [fp, #-12]
    1058:	e51b3008 	ldr	r3, [fp, #-8]
    105c:	e5933000 	ldr	r3, [r3]
    1060:	e50b3008 	str	r3, [fp, #-8]
    1064:	eaffffc8 	b	f8c <malloc+0x78>
    1068:	e1a00003 	mov	r0, r3
    106c:	e24bd004 	sub	sp, fp, #4
    1070:	e8bd8800 	pop	{fp, pc}
    1074:	000011ec 	.word	0x000011ec
    1078:	000011e4 	.word	0x000011e4

0000107c <__udivsi3>:
    107c:	e2512001 	subs	r2, r1, #1
    1080:	012fff1e 	bxeq	lr
    1084:	3a000036 	bcc	1164 <__udivsi3+0xe8>
    1088:	e1500001 	cmp	r0, r1
    108c:	9a000022 	bls	111c <__udivsi3+0xa0>
    1090:	e1110002 	tst	r1, r2
    1094:	0a000023 	beq	1128 <__udivsi3+0xac>
    1098:	e311020e 	tst	r1, #-536870912	; 0xe0000000
    109c:	01a01181 	lsleq	r1, r1, #3
    10a0:	03a03008 	moveq	r3, #8
    10a4:	13a03001 	movne	r3, #1
    10a8:	e3510201 	cmp	r1, #268435456	; 0x10000000
    10ac:	31510000 	cmpcc	r1, r0
    10b0:	31a01201 	lslcc	r1, r1, #4
    10b4:	31a03203 	lslcc	r3, r3, #4
    10b8:	3afffffa 	bcc	10a8 <__udivsi3+0x2c>
    10bc:	e3510102 	cmp	r1, #-2147483648	; 0x80000000
    10c0:	31510000 	cmpcc	r1, r0
    10c4:	31a01081 	lslcc	r1, r1, #1
    10c8:	31a03083 	lslcc	r3, r3, #1
    10cc:	3afffffa 	bcc	10bc <__udivsi3+0x40>
    10d0:	e3a02000 	mov	r2, #0
    10d4:	e1500001 	cmp	r0, r1
    10d8:	20400001 	subcs	r0, r0, r1
    10dc:	21822003 	orrcs	r2, r2, r3
    10e0:	e15000a1 	cmp	r0, r1, lsr #1
    10e4:	204000a1 	subcs	r0, r0, r1, lsr #1
    10e8:	218220a3 	orrcs	r2, r2, r3, lsr #1
    10ec:	e1500121 	cmp	r0, r1, lsr #2
    10f0:	20400121 	subcs	r0, r0, r1, lsr #2
    10f4:	21822123 	orrcs	r2, r2, r3, lsr #2
    10f8:	e15001a1 	cmp	r0, r1, lsr #3
    10fc:	204001a1 	subcs	r0, r0, r1, lsr #3
    1100:	218221a3 	orrcs	r2, r2, r3, lsr #3
    1104:	e3500000 	cmp	r0, #0
    1108:	11b03223 	lsrsne	r3, r3, #4
    110c:	11a01221 	lsrne	r1, r1, #4
    1110:	1affffef 	bne	10d4 <__udivsi3+0x58>
    1114:	e1a00002 	mov	r0, r2
    1118:	e12fff1e 	bx	lr
    111c:	03a00001 	moveq	r0, #1
    1120:	13a00000 	movne	r0, #0
    1124:	e12fff1e 	bx	lr
    1128:	e3510801 	cmp	r1, #65536	; 0x10000
    112c:	21a01821 	lsrcs	r1, r1, #16
    1130:	23a02010 	movcs	r2, #16
    1134:	33a02000 	movcc	r2, #0
    1138:	e3510c01 	cmp	r1, #256	; 0x100
    113c:	21a01421 	lsrcs	r1, r1, #8
    1140:	22822008 	addcs	r2, r2, #8
    1144:	e3510010 	cmp	r1, #16
    1148:	21a01221 	lsrcs	r1, r1, #4
    114c:	22822004 	addcs	r2, r2, #4
    1150:	e3510004 	cmp	r1, #4
    1154:	82822003 	addhi	r2, r2, #3
    1158:	908220a1 	addls	r2, r2, r1, lsr #1
    115c:	e1a00230 	lsr	r0, r0, r2
    1160:	e12fff1e 	bx	lr
    1164:	e3500000 	cmp	r0, #0
    1168:	13e00000 	mvnne	r0, #0
    116c:	ea000007 	b	1190 <__aeabi_idiv0>

00001170 <__aeabi_uidivmod>:
    1170:	e3510000 	cmp	r1, #0
    1174:	0afffffa 	beq	1164 <__udivsi3+0xe8>
    1178:	e92d4003 	push	{r0, r1, lr}
    117c:	ebffffbe 	bl	107c <__udivsi3>
    1180:	e8bd4006 	pop	{r1, r2, lr}
    1184:	e0030092 	mul	r3, r2, r0
    1188:	e0411003 	sub	r1, r1, r3
    118c:	e12fff1e 	bx	lr

00001190 <__aeabi_idiv0>:
    1190:	e12fff1e 	bx	lr
