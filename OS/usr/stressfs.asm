
_stressfs:     file format elf32-littlearm


Disassembly of section .text:

00000000 <main>:
       0:	e92d4800 	push	{fp, lr}
       4:	e28db004 	add	fp, sp, #4
       8:	e24dde22 	sub	sp, sp, #544	@ 0x220
       c:	e50b0220 	str	r0, [fp, #-544]	@ 0xfffffde0
      10:	e50b1224 	str	r1, [fp, #-548]	@ 0xfffffddc
      14:	e59f214c 	ldr	r2, [pc, #332]	@ 168 <main+0x168>
      18:	e24b3018 	sub	r3, fp, #24
      1c:	e8920007 	ldm	r2, {r0, r1, r2}
      20:	e8a30003 	stmia	r3!, {r0, r1}
      24:	e1c320b0 	strh	r2, [r3]
      28:	e59f113c 	ldr	r1, [pc, #316]	@ 16c <main+0x16c>
      2c:	e3a00001 	mov	r0, #1
      30:	eb0002c4 	bl	b48 <printf>
      34:	e24b3f86 	sub	r3, fp, #536	@ 0x218
      38:	e3a02c02 	mov	r2, #512	@ 0x200
      3c:	e3a01061 	mov	r1, #97	@ 0x61
      40:	e1a00003 	mov	r0, r3
      44:	eb000099 	bl	2b0 <memset>
      48:	e3a03000 	mov	r3, #0
      4c:	e50b3008 	str	r3, [fp, #-8]
      50:	ea000006 	b	70 <main+0x70>
      54:	eb00017e 	bl	654 <fork>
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
      80:	e1a00000 	nop			@ (mov r0, r0)
      84:	e51b2008 	ldr	r2, [fp, #-8]
      88:	e59f10e0 	ldr	r1, [pc, #224]	@ 170 <main+0x170>
      8c:	e3a00001 	mov	r0, #1
      90:	eb0002ac 	bl	b48 <printf>
      94:	e55b2010 	ldrb	r2, [fp, #-16]
      98:	e51b3008 	ldr	r3, [fp, #-8]
      9c:	e6ef3073 	uxtb	r3, r3
      a0:	e0823003 	add	r3, r2, r3
      a4:	e6ef3073 	uxtb	r3, r3
      a8:	e54b3010 	strb	r3, [fp, #-16]
      ac:	e24b3018 	sub	r3, fp, #24
      b0:	e59f10bc 	ldr	r1, [pc, #188]	@ 174 <main+0x174>
      b4:	e1a00003 	mov	r0, r3
      b8:	eb0001b6 	bl	798 <open>
      bc:	e50b000c 	str	r0, [fp, #-12]
      c0:	e3a03000 	mov	r3, #0
      c4:	e50b3008 	str	r3, [fp, #-8]
      c8:	ea000007 	b	ec <main+0xec>
      cc:	e24b3f86 	sub	r3, fp, #536	@ 0x218
      d0:	e3a02c02 	mov	r2, #512	@ 0x200
      d4:	e1a01003 	mov	r1, r3
      d8:	e51b000c 	ldr	r0, [fp, #-12]
      dc:	eb000189 	bl	708 <write>
      e0:	e51b3008 	ldr	r3, [fp, #-8]
      e4:	e2833001 	add	r3, r3, #1
      e8:	e50b3008 	str	r3, [fp, #-8]
      ec:	e51b3008 	ldr	r3, [fp, #-8]
      f0:	e3530013 	cmp	r3, #19
      f4:	dafffff4 	ble	cc <main+0xcc>
      f8:	e51b000c 	ldr	r0, [fp, #-12]
      fc:	eb00018a 	bl	72c <close>
     100:	e59f1070 	ldr	r1, [pc, #112]	@ 178 <main+0x178>
     104:	e3a00001 	mov	r0, #1
     108:	eb00028e 	bl	b48 <printf>
     10c:	e24b3018 	sub	r3, fp, #24
     110:	e3a01000 	mov	r1, #0
     114:	e1a00003 	mov	r0, r3
     118:	eb00019e 	bl	798 <open>
     11c:	e50b000c 	str	r0, [fp, #-12]
     120:	e3a03000 	mov	r3, #0
     124:	e50b3008 	str	r3, [fp, #-8]
     128:	ea000007 	b	14c <main+0x14c>
     12c:	e24b3f86 	sub	r3, fp, #536	@ 0x218
     130:	e3a02c02 	mov	r2, #512	@ 0x200
     134:	e1a01003 	mov	r1, r3
     138:	e51b000c 	ldr	r0, [fp, #-12]
     13c:	eb000168 	bl	6e4 <read>
     140:	e51b3008 	ldr	r3, [fp, #-8]
     144:	e2833001 	add	r3, r3, #1
     148:	e50b3008 	str	r3, [fp, #-8]
     14c:	e51b3008 	ldr	r3, [fp, #-8]
     150:	e3530013 	cmp	r3, #19
     154:	dafffff4 	ble	12c <main+0x12c>
     158:	e51b000c 	ldr	r0, [fp, #-12]
     15c:	eb000172 	bl	72c <close>
     160:	eb00014d 	bl	69c <wait>
     164:	eb000143 	bl	678 <exit>
     168:	0000122c 	.word	0x0000122c
     16c:	00001204 	.word	0x00001204
     170:	00001218 	.word	0x00001218
     174:	00000202 	.word	0x00000202
     178:	00001224 	.word	0x00001224

0000017c <strcpy>:
     17c:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     180:	e28db000 	add	fp, sp, #0
     184:	e24dd014 	sub	sp, sp, #20
     188:	e50b0010 	str	r0, [fp, #-16]
     18c:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
     190:	e51b3010 	ldr	r3, [fp, #-16]
     194:	e50b3008 	str	r3, [fp, #-8]
     198:	e1a00000 	nop			@ (mov r0, r0)
     19c:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
     1a0:	e2823001 	add	r3, r2, #1
     1a4:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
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
     1d4:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     1d8:	e12fff1e 	bx	lr

000001dc <strcmp>:
     1dc:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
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
     254:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     258:	e12fff1e 	bx	lr

0000025c <strlen>:
     25c:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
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
     2a8:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     2ac:	e12fff1e 	bx	lr

000002b0 <memset>:
     2b0:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     2b4:	e28db000 	add	fp, sp, #0
     2b8:	e24dd024 	sub	sp, sp, #36	@ 0x24
     2bc:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
     2c0:	e50b101c 	str	r1, [fp, #-28]	@ 0xffffffe4
     2c4:	e50b2020 	str	r2, [fp, #-32]	@ 0xffffffe0
     2c8:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     2cc:	e50b3008 	str	r3, [fp, #-8]
     2d0:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     2d4:	e54b300d 	strb	r3, [fp, #-13]
     2d8:	e55b200d 	ldrb	r2, [fp, #-13]
     2dc:	e1a03002 	mov	r3, r2
     2e0:	e1a03403 	lsl	r3, r3, #8
     2e4:	e0833002 	add	r3, r3, r2
     2e8:	e1a03803 	lsl	r3, r3, #16
     2ec:	e1a02003 	mov	r2, r3
     2f0:	e55b300d 	ldrb	r3, [fp, #-13]
     2f4:	e1a03403 	lsl	r3, r3, #8
     2f8:	e1822003 	orr	r2, r2, r3
     2fc:	e55b300d 	ldrb	r3, [fp, #-13]
     300:	e1823003 	orr	r3, r2, r3
     304:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     308:	ea000008 	b	330 <memset+0x80>
     30c:	e51b3008 	ldr	r3, [fp, #-8]
     310:	e55b200d 	ldrb	r2, [fp, #-13]
     314:	e5c32000 	strb	r2, [r3]
     318:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     31c:	e2433001 	sub	r3, r3, #1
     320:	e50b3020 	str	r3, [fp, #-32]	@ 0xffffffe0
     324:	e51b3008 	ldr	r3, [fp, #-8]
     328:	e2833001 	add	r3, r3, #1
     32c:	e50b3008 	str	r3, [fp, #-8]
     330:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     334:	e3530000 	cmp	r3, #0
     338:	0a000003 	beq	34c <memset+0x9c>
     33c:	e51b3008 	ldr	r3, [fp, #-8]
     340:	e2033003 	and	r3, r3, #3
     344:	e3530000 	cmp	r3, #0
     348:	1affffef 	bne	30c <memset+0x5c>
     34c:	e51b3008 	ldr	r3, [fp, #-8]
     350:	e50b300c 	str	r3, [fp, #-12]
     354:	ea000008 	b	37c <memset+0xcc>
     358:	e51b300c 	ldr	r3, [fp, #-12]
     35c:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
     360:	e5832000 	str	r2, [r3]
     364:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     368:	e2433004 	sub	r3, r3, #4
     36c:	e50b3020 	str	r3, [fp, #-32]	@ 0xffffffe0
     370:	e51b300c 	ldr	r3, [fp, #-12]
     374:	e2833004 	add	r3, r3, #4
     378:	e50b300c 	str	r3, [fp, #-12]
     37c:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     380:	e3530003 	cmp	r3, #3
     384:	8afffff3 	bhi	358 <memset+0xa8>
     388:	e51b300c 	ldr	r3, [fp, #-12]
     38c:	e50b3008 	str	r3, [fp, #-8]
     390:	ea000008 	b	3b8 <memset+0x108>
     394:	e51b3008 	ldr	r3, [fp, #-8]
     398:	e55b200d 	ldrb	r2, [fp, #-13]
     39c:	e5c32000 	strb	r2, [r3]
     3a0:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     3a4:	e2433001 	sub	r3, r3, #1
     3a8:	e50b3020 	str	r3, [fp, #-32]	@ 0xffffffe0
     3ac:	e51b3008 	ldr	r3, [fp, #-8]
     3b0:	e2833001 	add	r3, r3, #1
     3b4:	e50b3008 	str	r3, [fp, #-8]
     3b8:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     3bc:	e3530000 	cmp	r3, #0
     3c0:	1afffff3 	bne	394 <memset+0xe4>
     3c4:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     3c8:	e1a00003 	mov	r0, r3
     3cc:	e28bd000 	add	sp, fp, #0
     3d0:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     3d4:	e12fff1e 	bx	lr

000003d8 <strchr>:
     3d8:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     3dc:	e28db000 	add	fp, sp, #0
     3e0:	e24dd00c 	sub	sp, sp, #12
     3e4:	e50b0008 	str	r0, [fp, #-8]
     3e8:	e1a03001 	mov	r3, r1
     3ec:	e54b3009 	strb	r3, [fp, #-9]
     3f0:	ea000009 	b	41c <strchr+0x44>
     3f4:	e51b3008 	ldr	r3, [fp, #-8]
     3f8:	e5d33000 	ldrb	r3, [r3]
     3fc:	e55b2009 	ldrb	r2, [fp, #-9]
     400:	e1520003 	cmp	r2, r3
     404:	1a000001 	bne	410 <strchr+0x38>
     408:	e51b3008 	ldr	r3, [fp, #-8]
     40c:	ea000007 	b	430 <strchr+0x58>
     410:	e51b3008 	ldr	r3, [fp, #-8]
     414:	e2833001 	add	r3, r3, #1
     418:	e50b3008 	str	r3, [fp, #-8]
     41c:	e51b3008 	ldr	r3, [fp, #-8]
     420:	e5d33000 	ldrb	r3, [r3]
     424:	e3530000 	cmp	r3, #0
     428:	1afffff1 	bne	3f4 <strchr+0x1c>
     42c:	e3a03000 	mov	r3, #0
     430:	e1a00003 	mov	r0, r3
     434:	e28bd000 	add	sp, fp, #0
     438:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     43c:	e12fff1e 	bx	lr

00000440 <gets>:
     440:	e92d4800 	push	{fp, lr}
     444:	e28db004 	add	fp, sp, #4
     448:	e24dd018 	sub	sp, sp, #24
     44c:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
     450:	e50b101c 	str	r1, [fp, #-28]	@ 0xffffffe4
     454:	e3a03000 	mov	r3, #0
     458:	e50b3008 	str	r3, [fp, #-8]
     45c:	ea000016 	b	4bc <gets+0x7c>
     460:	e24b300d 	sub	r3, fp, #13
     464:	e3a02001 	mov	r2, #1
     468:	e1a01003 	mov	r1, r3
     46c:	e3a00000 	mov	r0, #0
     470:	eb00009b 	bl	6e4 <read>
     474:	e50b000c 	str	r0, [fp, #-12]
     478:	e51b300c 	ldr	r3, [fp, #-12]
     47c:	e3530000 	cmp	r3, #0
     480:	da000013 	ble	4d4 <gets+0x94>
     484:	e51b3008 	ldr	r3, [fp, #-8]
     488:	e2832001 	add	r2, r3, #1
     48c:	e50b2008 	str	r2, [fp, #-8]
     490:	e1a02003 	mov	r2, r3
     494:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     498:	e0833002 	add	r3, r3, r2
     49c:	e55b200d 	ldrb	r2, [fp, #-13]
     4a0:	e5c32000 	strb	r2, [r3]
     4a4:	e55b300d 	ldrb	r3, [fp, #-13]
     4a8:	e353000a 	cmp	r3, #10
     4ac:	0a000009 	beq	4d8 <gets+0x98>
     4b0:	e55b300d 	ldrb	r3, [fp, #-13]
     4b4:	e353000d 	cmp	r3, #13
     4b8:	0a000006 	beq	4d8 <gets+0x98>
     4bc:	e51b3008 	ldr	r3, [fp, #-8]
     4c0:	e2833001 	add	r3, r3, #1
     4c4:	e51b201c 	ldr	r2, [fp, #-28]	@ 0xffffffe4
     4c8:	e1520003 	cmp	r2, r3
     4cc:	caffffe3 	bgt	460 <gets+0x20>
     4d0:	ea000000 	b	4d8 <gets+0x98>
     4d4:	e1a00000 	nop			@ (mov r0, r0)
     4d8:	e51b3008 	ldr	r3, [fp, #-8]
     4dc:	e51b2018 	ldr	r2, [fp, #-24]	@ 0xffffffe8
     4e0:	e0823003 	add	r3, r2, r3
     4e4:	e3a02000 	mov	r2, #0
     4e8:	e5c32000 	strb	r2, [r3]
     4ec:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     4f0:	e1a00003 	mov	r0, r3
     4f4:	e24bd004 	sub	sp, fp, #4
     4f8:	e8bd8800 	pop	{fp, pc}

000004fc <stat>:
     4fc:	e92d4800 	push	{fp, lr}
     500:	e28db004 	add	fp, sp, #4
     504:	e24dd010 	sub	sp, sp, #16
     508:	e50b0010 	str	r0, [fp, #-16]
     50c:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
     510:	e3a01000 	mov	r1, #0
     514:	e51b0010 	ldr	r0, [fp, #-16]
     518:	eb00009e 	bl	798 <open>
     51c:	e50b0008 	str	r0, [fp, #-8]
     520:	e51b3008 	ldr	r3, [fp, #-8]
     524:	e3530000 	cmp	r3, #0
     528:	aa000001 	bge	534 <stat+0x38>
     52c:	e3e03000 	mvn	r3, #0
     530:	ea000006 	b	550 <stat+0x54>
     534:	e51b1014 	ldr	r1, [fp, #-20]	@ 0xffffffec
     538:	e51b0008 	ldr	r0, [fp, #-8]
     53c:	eb0000b0 	bl	804 <fstat>
     540:	e50b000c 	str	r0, [fp, #-12]
     544:	e51b0008 	ldr	r0, [fp, #-8]
     548:	eb000077 	bl	72c <close>
     54c:	e51b300c 	ldr	r3, [fp, #-12]
     550:	e1a00003 	mov	r0, r3
     554:	e24bd004 	sub	sp, fp, #4
     558:	e8bd8800 	pop	{fp, pc}

0000055c <atoi>:
     55c:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     560:	e28db000 	add	fp, sp, #0
     564:	e24dd014 	sub	sp, sp, #20
     568:	e50b0010 	str	r0, [fp, #-16]
     56c:	e3a03000 	mov	r3, #0
     570:	e50b3008 	str	r3, [fp, #-8]
     574:	ea00000c 	b	5ac <atoi+0x50>
     578:	e51b2008 	ldr	r2, [fp, #-8]
     57c:	e1a03002 	mov	r3, r2
     580:	e1a03103 	lsl	r3, r3, #2
     584:	e0833002 	add	r3, r3, r2
     588:	e1a03083 	lsl	r3, r3, #1
     58c:	e1a01003 	mov	r1, r3
     590:	e51b3010 	ldr	r3, [fp, #-16]
     594:	e2832001 	add	r2, r3, #1
     598:	e50b2010 	str	r2, [fp, #-16]
     59c:	e5d33000 	ldrb	r3, [r3]
     5a0:	e0813003 	add	r3, r1, r3
     5a4:	e2433030 	sub	r3, r3, #48	@ 0x30
     5a8:	e50b3008 	str	r3, [fp, #-8]
     5ac:	e51b3010 	ldr	r3, [fp, #-16]
     5b0:	e5d33000 	ldrb	r3, [r3]
     5b4:	e353002f 	cmp	r3, #47	@ 0x2f
     5b8:	9a000003 	bls	5cc <atoi+0x70>
     5bc:	e51b3010 	ldr	r3, [fp, #-16]
     5c0:	e5d33000 	ldrb	r3, [r3]
     5c4:	e3530039 	cmp	r3, #57	@ 0x39
     5c8:	9affffea 	bls	578 <atoi+0x1c>
     5cc:	e51b3008 	ldr	r3, [fp, #-8]
     5d0:	e1a00003 	mov	r0, r3
     5d4:	e28bd000 	add	sp, fp, #0
     5d8:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     5dc:	e12fff1e 	bx	lr

000005e0 <memmove>:
     5e0:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     5e4:	e28db000 	add	fp, sp, #0
     5e8:	e24dd01c 	sub	sp, sp, #28
     5ec:	e50b0010 	str	r0, [fp, #-16]
     5f0:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
     5f4:	e50b2018 	str	r2, [fp, #-24]	@ 0xffffffe8
     5f8:	e51b3010 	ldr	r3, [fp, #-16]
     5fc:	e50b3008 	str	r3, [fp, #-8]
     600:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
     604:	e50b300c 	str	r3, [fp, #-12]
     608:	ea000007 	b	62c <memmove+0x4c>
     60c:	e51b200c 	ldr	r2, [fp, #-12]
     610:	e2823001 	add	r3, r2, #1
     614:	e50b300c 	str	r3, [fp, #-12]
     618:	e51b3008 	ldr	r3, [fp, #-8]
     61c:	e2831001 	add	r1, r3, #1
     620:	e50b1008 	str	r1, [fp, #-8]
     624:	e5d22000 	ldrb	r2, [r2]
     628:	e5c32000 	strb	r2, [r3]
     62c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     630:	e2432001 	sub	r2, r3, #1
     634:	e50b2018 	str	r2, [fp, #-24]	@ 0xffffffe8
     638:	e3530000 	cmp	r3, #0
     63c:	cafffff2 	bgt	60c <memmove+0x2c>
     640:	e51b3010 	ldr	r3, [fp, #-16]
     644:	e1a00003 	mov	r0, r3
     648:	e28bd000 	add	sp, fp, #0
     64c:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     650:	e12fff1e 	bx	lr

00000654 <fork>:
     654:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     658:	e1a04003 	mov	r4, r3
     65c:	e1a03002 	mov	r3, r2
     660:	e1a02001 	mov	r2, r1
     664:	e1a01000 	mov	r1, r0
     668:	e3a00001 	mov	r0, #1
     66c:	ef000000 	svc	0x00000000
     670:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     674:	e12fff1e 	bx	lr

00000678 <exit>:
     678:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     67c:	e1a04003 	mov	r4, r3
     680:	e1a03002 	mov	r3, r2
     684:	e1a02001 	mov	r2, r1
     688:	e1a01000 	mov	r1, r0
     68c:	e3a00002 	mov	r0, #2
     690:	ef000000 	svc	0x00000000
     694:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     698:	e12fff1e 	bx	lr

0000069c <wait>:
     69c:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     6a0:	e1a04003 	mov	r4, r3
     6a4:	e1a03002 	mov	r3, r2
     6a8:	e1a02001 	mov	r2, r1
     6ac:	e1a01000 	mov	r1, r0
     6b0:	e3a00003 	mov	r0, #3
     6b4:	ef000000 	svc	0x00000000
     6b8:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     6bc:	e12fff1e 	bx	lr

000006c0 <pipe>:
     6c0:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     6c4:	e1a04003 	mov	r4, r3
     6c8:	e1a03002 	mov	r3, r2
     6cc:	e1a02001 	mov	r2, r1
     6d0:	e1a01000 	mov	r1, r0
     6d4:	e3a00004 	mov	r0, #4
     6d8:	ef000000 	svc	0x00000000
     6dc:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     6e0:	e12fff1e 	bx	lr

000006e4 <read>:
     6e4:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     6e8:	e1a04003 	mov	r4, r3
     6ec:	e1a03002 	mov	r3, r2
     6f0:	e1a02001 	mov	r2, r1
     6f4:	e1a01000 	mov	r1, r0
     6f8:	e3a00005 	mov	r0, #5
     6fc:	ef000000 	svc	0x00000000
     700:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     704:	e12fff1e 	bx	lr

00000708 <write>:
     708:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     70c:	e1a04003 	mov	r4, r3
     710:	e1a03002 	mov	r3, r2
     714:	e1a02001 	mov	r2, r1
     718:	e1a01000 	mov	r1, r0
     71c:	e3a00010 	mov	r0, #16
     720:	ef000000 	svc	0x00000000
     724:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     728:	e12fff1e 	bx	lr

0000072c <close>:
     72c:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     730:	e1a04003 	mov	r4, r3
     734:	e1a03002 	mov	r3, r2
     738:	e1a02001 	mov	r2, r1
     73c:	e1a01000 	mov	r1, r0
     740:	e3a00015 	mov	r0, #21
     744:	ef000000 	svc	0x00000000
     748:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     74c:	e12fff1e 	bx	lr

00000750 <kill>:
     750:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     754:	e1a04003 	mov	r4, r3
     758:	e1a03002 	mov	r3, r2
     75c:	e1a02001 	mov	r2, r1
     760:	e1a01000 	mov	r1, r0
     764:	e3a00006 	mov	r0, #6
     768:	ef000000 	svc	0x00000000
     76c:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     770:	e12fff1e 	bx	lr

00000774 <exec>:
     774:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     778:	e1a04003 	mov	r4, r3
     77c:	e1a03002 	mov	r3, r2
     780:	e1a02001 	mov	r2, r1
     784:	e1a01000 	mov	r1, r0
     788:	e3a00007 	mov	r0, #7
     78c:	ef000000 	svc	0x00000000
     790:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     794:	e12fff1e 	bx	lr

00000798 <open>:
     798:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     79c:	e1a04003 	mov	r4, r3
     7a0:	e1a03002 	mov	r3, r2
     7a4:	e1a02001 	mov	r2, r1
     7a8:	e1a01000 	mov	r1, r0
     7ac:	e3a0000f 	mov	r0, #15
     7b0:	ef000000 	svc	0x00000000
     7b4:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     7b8:	e12fff1e 	bx	lr

000007bc <mknod>:
     7bc:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     7c0:	e1a04003 	mov	r4, r3
     7c4:	e1a03002 	mov	r3, r2
     7c8:	e1a02001 	mov	r2, r1
     7cc:	e1a01000 	mov	r1, r0
     7d0:	e3a00011 	mov	r0, #17
     7d4:	ef000000 	svc	0x00000000
     7d8:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     7dc:	e12fff1e 	bx	lr

000007e0 <unlink>:
     7e0:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     7e4:	e1a04003 	mov	r4, r3
     7e8:	e1a03002 	mov	r3, r2
     7ec:	e1a02001 	mov	r2, r1
     7f0:	e1a01000 	mov	r1, r0
     7f4:	e3a00012 	mov	r0, #18
     7f8:	ef000000 	svc	0x00000000
     7fc:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     800:	e12fff1e 	bx	lr

00000804 <fstat>:
     804:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     808:	e1a04003 	mov	r4, r3
     80c:	e1a03002 	mov	r3, r2
     810:	e1a02001 	mov	r2, r1
     814:	e1a01000 	mov	r1, r0
     818:	e3a00008 	mov	r0, #8
     81c:	ef000000 	svc	0x00000000
     820:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     824:	e12fff1e 	bx	lr

00000828 <link>:
     828:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     82c:	e1a04003 	mov	r4, r3
     830:	e1a03002 	mov	r3, r2
     834:	e1a02001 	mov	r2, r1
     838:	e1a01000 	mov	r1, r0
     83c:	e3a00013 	mov	r0, #19
     840:	ef000000 	svc	0x00000000
     844:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     848:	e12fff1e 	bx	lr

0000084c <mkdir>:
     84c:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     850:	e1a04003 	mov	r4, r3
     854:	e1a03002 	mov	r3, r2
     858:	e1a02001 	mov	r2, r1
     85c:	e1a01000 	mov	r1, r0
     860:	e3a00014 	mov	r0, #20
     864:	ef000000 	svc	0x00000000
     868:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     86c:	e12fff1e 	bx	lr

00000870 <chdir>:
     870:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     874:	e1a04003 	mov	r4, r3
     878:	e1a03002 	mov	r3, r2
     87c:	e1a02001 	mov	r2, r1
     880:	e1a01000 	mov	r1, r0
     884:	e3a00009 	mov	r0, #9
     888:	ef000000 	svc	0x00000000
     88c:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     890:	e12fff1e 	bx	lr

00000894 <dup>:
     894:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     898:	e1a04003 	mov	r4, r3
     89c:	e1a03002 	mov	r3, r2
     8a0:	e1a02001 	mov	r2, r1
     8a4:	e1a01000 	mov	r1, r0
     8a8:	e3a0000a 	mov	r0, #10
     8ac:	ef000000 	svc	0x00000000
     8b0:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     8b4:	e12fff1e 	bx	lr

000008b8 <getpid>:
     8b8:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     8bc:	e1a04003 	mov	r4, r3
     8c0:	e1a03002 	mov	r3, r2
     8c4:	e1a02001 	mov	r2, r1
     8c8:	e1a01000 	mov	r1, r0
     8cc:	e3a0000b 	mov	r0, #11
     8d0:	ef000000 	svc	0x00000000
     8d4:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     8d8:	e12fff1e 	bx	lr

000008dc <sbrk>:
     8dc:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     8e0:	e1a04003 	mov	r4, r3
     8e4:	e1a03002 	mov	r3, r2
     8e8:	e1a02001 	mov	r2, r1
     8ec:	e1a01000 	mov	r1, r0
     8f0:	e3a0000c 	mov	r0, #12
     8f4:	ef000000 	svc	0x00000000
     8f8:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     8fc:	e12fff1e 	bx	lr

00000900 <sleep>:
     900:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     904:	e1a04003 	mov	r4, r3
     908:	e1a03002 	mov	r3, r2
     90c:	e1a02001 	mov	r2, r1
     910:	e1a01000 	mov	r1, r0
     914:	e3a0000d 	mov	r0, #13
     918:	ef000000 	svc	0x00000000
     91c:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     920:	e12fff1e 	bx	lr

00000924 <uptime>:
     924:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     928:	e1a04003 	mov	r4, r3
     92c:	e1a03002 	mov	r3, r2
     930:	e1a02001 	mov	r2, r1
     934:	e1a01000 	mov	r1, r0
     938:	e3a0000e 	mov	r0, #14
     93c:	ef000000 	svc	0x00000000
     940:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     944:	e12fff1e 	bx	lr

00000948 <disproc>:
     948:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     94c:	e1a04003 	mov	r4, r3
     950:	e1a03002 	mov	r3, r2
     954:	e1a02001 	mov	r2, r1
     958:	e1a01000 	mov	r1, r0
     95c:	e3a00016 	mov	r0, #22
     960:	ef000000 	svc	0x00000000
     964:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     968:	e12fff1e 	bx	lr

0000096c <srand>:
     96c:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     970:	e1a04003 	mov	r4, r3
     974:	e1a03002 	mov	r3, r2
     978:	e1a02001 	mov	r2, r1
     97c:	e1a01000 	mov	r1, r0
     980:	e3a00017 	mov	r0, #23
     984:	ef000000 	svc	0x00000000
     988:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     98c:	e12fff1e 	bx	lr

00000990 <setticket>:
     990:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     994:	e1a04003 	mov	r4, r3
     998:	e1a03002 	mov	r3, r2
     99c:	e1a02001 	mov	r2, r1
     9a0:	e1a01000 	mov	r1, r0
     9a4:	e3a00018 	mov	r0, #24
     9a8:	ef000000 	svc	0x00000000
     9ac:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     9b0:	e12fff1e 	bx	lr

000009b4 <getpinfo>:
     9b4:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     9b8:	e1a04003 	mov	r4, r3
     9bc:	e1a03002 	mov	r3, r2
     9c0:	e1a02001 	mov	r2, r1
     9c4:	e1a01000 	mov	r1, r0
     9c8:	e3a00019 	mov	r0, #25
     9cc:	ef000000 	svc	0x00000000
     9d0:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     9d4:	e12fff1e 	bx	lr

000009d8 <putc>:
     9d8:	e92d4800 	push	{fp, lr}
     9dc:	e28db004 	add	fp, sp, #4
     9e0:	e24dd008 	sub	sp, sp, #8
     9e4:	e50b0008 	str	r0, [fp, #-8]
     9e8:	e1a03001 	mov	r3, r1
     9ec:	e54b3009 	strb	r3, [fp, #-9]
     9f0:	e24b3009 	sub	r3, fp, #9
     9f4:	e3a02001 	mov	r2, #1
     9f8:	e1a01003 	mov	r1, r3
     9fc:	e51b0008 	ldr	r0, [fp, #-8]
     a00:	ebffff40 	bl	708 <write>
     a04:	e1a00000 	nop			@ (mov r0, r0)
     a08:	e24bd004 	sub	sp, fp, #4
     a0c:	e8bd8800 	pop	{fp, pc}

00000a10 <printint>:
     a10:	e92d4800 	push	{fp, lr}
     a14:	e28db004 	add	fp, sp, #4
     a18:	e24dd030 	sub	sp, sp, #48	@ 0x30
     a1c:	e50b0028 	str	r0, [fp, #-40]	@ 0xffffffd8
     a20:	e50b102c 	str	r1, [fp, #-44]	@ 0xffffffd4
     a24:	e50b2030 	str	r2, [fp, #-48]	@ 0xffffffd0
     a28:	e50b3034 	str	r3, [fp, #-52]	@ 0xffffffcc
     a2c:	e3a03000 	mov	r3, #0
     a30:	e50b300c 	str	r3, [fp, #-12]
     a34:	e51b3034 	ldr	r3, [fp, #-52]	@ 0xffffffcc
     a38:	e3530000 	cmp	r3, #0
     a3c:	0a000008 	beq	a64 <printint+0x54>
     a40:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
     a44:	e3530000 	cmp	r3, #0
     a48:	aa000005 	bge	a64 <printint+0x54>
     a4c:	e3a03001 	mov	r3, #1
     a50:	e50b300c 	str	r3, [fp, #-12]
     a54:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
     a58:	e2633000 	rsb	r3, r3, #0
     a5c:	e50b3010 	str	r3, [fp, #-16]
     a60:	ea000001 	b	a6c <printint+0x5c>
     a64:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
     a68:	e50b3010 	str	r3, [fp, #-16]
     a6c:	e3a03000 	mov	r3, #0
     a70:	e50b3008 	str	r3, [fp, #-8]
     a74:	e51b2030 	ldr	r2, [fp, #-48]	@ 0xffffffd0
     a78:	e51b3010 	ldr	r3, [fp, #-16]
     a7c:	e1a01002 	mov	r1, r2
     a80:	e1a00003 	mov	r0, r3
     a84:	eb0001d5 	bl	11e0 <__aeabi_uidivmod>
     a88:	e1a03001 	mov	r3, r1
     a8c:	e1a01003 	mov	r1, r3
     a90:	e51b3008 	ldr	r3, [fp, #-8]
     a94:	e2832001 	add	r2, r3, #1
     a98:	e50b2008 	str	r2, [fp, #-8]
     a9c:	e59f20a0 	ldr	r2, [pc, #160]	@ b44 <printint+0x134>
     aa0:	e7d22001 	ldrb	r2, [r2, r1]
     aa4:	e2433004 	sub	r3, r3, #4
     aa8:	e083300b 	add	r3, r3, fp
     aac:	e543201c 	strb	r2, [r3, #-28]	@ 0xffffffe4
     ab0:	e51b3030 	ldr	r3, [fp, #-48]	@ 0xffffffd0
     ab4:	e1a01003 	mov	r1, r3
     ab8:	e51b0010 	ldr	r0, [fp, #-16]
     abc:	eb00018a 	bl	10ec <__udivsi3>
     ac0:	e1a03000 	mov	r3, r0
     ac4:	e50b3010 	str	r3, [fp, #-16]
     ac8:	e51b3010 	ldr	r3, [fp, #-16]
     acc:	e3530000 	cmp	r3, #0
     ad0:	1affffe7 	bne	a74 <printint+0x64>
     ad4:	e51b300c 	ldr	r3, [fp, #-12]
     ad8:	e3530000 	cmp	r3, #0
     adc:	0a00000e 	beq	b1c <printint+0x10c>
     ae0:	e51b3008 	ldr	r3, [fp, #-8]
     ae4:	e2832001 	add	r2, r3, #1
     ae8:	e50b2008 	str	r2, [fp, #-8]
     aec:	e2433004 	sub	r3, r3, #4
     af0:	e083300b 	add	r3, r3, fp
     af4:	e3a0202d 	mov	r2, #45	@ 0x2d
     af8:	e543201c 	strb	r2, [r3, #-28]	@ 0xffffffe4
     afc:	ea000006 	b	b1c <printint+0x10c>
     b00:	e24b2020 	sub	r2, fp, #32
     b04:	e51b3008 	ldr	r3, [fp, #-8]
     b08:	e0823003 	add	r3, r2, r3
     b0c:	e5d33000 	ldrb	r3, [r3]
     b10:	e1a01003 	mov	r1, r3
     b14:	e51b0028 	ldr	r0, [fp, #-40]	@ 0xffffffd8
     b18:	ebffffae 	bl	9d8 <putc>
     b1c:	e51b3008 	ldr	r3, [fp, #-8]
     b20:	e2433001 	sub	r3, r3, #1
     b24:	e50b3008 	str	r3, [fp, #-8]
     b28:	e51b3008 	ldr	r3, [fp, #-8]
     b2c:	e3530000 	cmp	r3, #0
     b30:	aafffff2 	bge	b00 <printint+0xf0>
     b34:	e1a00000 	nop			@ (mov r0, r0)
     b38:	e1a00000 	nop			@ (mov r0, r0)
     b3c:	e24bd004 	sub	sp, fp, #4
     b40:	e8bd8800 	pop	{fp, pc}
     b44:	00001240 	.word	0x00001240

00000b48 <printf>:
     b48:	e92d000e 	push	{r1, r2, r3}
     b4c:	e92d4800 	push	{fp, lr}
     b50:	e28db004 	add	fp, sp, #4
     b54:	e24dd024 	sub	sp, sp, #36	@ 0x24
     b58:	e50b0024 	str	r0, [fp, #-36]	@ 0xffffffdc
     b5c:	e3a03000 	mov	r3, #0
     b60:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     b64:	e28b3008 	add	r3, fp, #8
     b68:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     b6c:	e3a03000 	mov	r3, #0
     b70:	e50b3010 	str	r3, [fp, #-16]
     b74:	ea000074 	b	d4c <printf+0x204>
     b78:	e59b2004 	ldr	r2, [fp, #4]
     b7c:	e51b3010 	ldr	r3, [fp, #-16]
     b80:	e0823003 	add	r3, r2, r3
     b84:	e5d33000 	ldrb	r3, [r3]
     b88:	e50b301c 	str	r3, [fp, #-28]	@ 0xffffffe4
     b8c:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
     b90:	e3530000 	cmp	r3, #0
     b94:	1a00000b 	bne	bc8 <printf+0x80>
     b98:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     b9c:	e3530025 	cmp	r3, #37	@ 0x25
     ba0:	1a000002 	bne	bb0 <printf+0x68>
     ba4:	e3a03025 	mov	r3, #37	@ 0x25
     ba8:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     bac:	ea000063 	b	d40 <printf+0x1f8>
     bb0:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     bb4:	e6ef3073 	uxtb	r3, r3
     bb8:	e1a01003 	mov	r1, r3
     bbc:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     bc0:	ebffff84 	bl	9d8 <putc>
     bc4:	ea00005d 	b	d40 <printf+0x1f8>
     bc8:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
     bcc:	e3530025 	cmp	r3, #37	@ 0x25
     bd0:	1a00005a 	bne	d40 <printf+0x1f8>
     bd4:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     bd8:	e3530064 	cmp	r3, #100	@ 0x64
     bdc:	1a00000a 	bne	c0c <printf+0xc4>
     be0:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     be4:	e5933000 	ldr	r3, [r3]
     be8:	e1a01003 	mov	r1, r3
     bec:	e3a03001 	mov	r3, #1
     bf0:	e3a0200a 	mov	r2, #10
     bf4:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     bf8:	ebffff84 	bl	a10 <printint>
     bfc:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     c00:	e2833004 	add	r3, r3, #4
     c04:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     c08:	ea00004a 	b	d38 <printf+0x1f0>
     c0c:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     c10:	e3530078 	cmp	r3, #120	@ 0x78
     c14:	0a000002 	beq	c24 <printf+0xdc>
     c18:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     c1c:	e3530070 	cmp	r3, #112	@ 0x70
     c20:	1a00000a 	bne	c50 <printf+0x108>
     c24:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     c28:	e5933000 	ldr	r3, [r3]
     c2c:	e1a01003 	mov	r1, r3
     c30:	e3a03000 	mov	r3, #0
     c34:	e3a02010 	mov	r2, #16
     c38:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     c3c:	ebffff73 	bl	a10 <printint>
     c40:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     c44:	e2833004 	add	r3, r3, #4
     c48:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     c4c:	ea000039 	b	d38 <printf+0x1f0>
     c50:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     c54:	e3530073 	cmp	r3, #115	@ 0x73
     c58:	1a000018 	bne	cc0 <printf+0x178>
     c5c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     c60:	e5933000 	ldr	r3, [r3]
     c64:	e50b300c 	str	r3, [fp, #-12]
     c68:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     c6c:	e2833004 	add	r3, r3, #4
     c70:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     c74:	e51b300c 	ldr	r3, [fp, #-12]
     c78:	e3530000 	cmp	r3, #0
     c7c:	1a00000a 	bne	cac <printf+0x164>
     c80:	e59f30f4 	ldr	r3, [pc, #244]	@ d7c <printf+0x234>
     c84:	e50b300c 	str	r3, [fp, #-12]
     c88:	ea000007 	b	cac <printf+0x164>
     c8c:	e51b300c 	ldr	r3, [fp, #-12]
     c90:	e5d33000 	ldrb	r3, [r3]
     c94:	e1a01003 	mov	r1, r3
     c98:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     c9c:	ebffff4d 	bl	9d8 <putc>
     ca0:	e51b300c 	ldr	r3, [fp, #-12]
     ca4:	e2833001 	add	r3, r3, #1
     ca8:	e50b300c 	str	r3, [fp, #-12]
     cac:	e51b300c 	ldr	r3, [fp, #-12]
     cb0:	e5d33000 	ldrb	r3, [r3]
     cb4:	e3530000 	cmp	r3, #0
     cb8:	1afffff3 	bne	c8c <printf+0x144>
     cbc:	ea00001d 	b	d38 <printf+0x1f0>
     cc0:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     cc4:	e3530063 	cmp	r3, #99	@ 0x63
     cc8:	1a000009 	bne	cf4 <printf+0x1ac>
     ccc:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     cd0:	e5933000 	ldr	r3, [r3]
     cd4:	e6ef3073 	uxtb	r3, r3
     cd8:	e1a01003 	mov	r1, r3
     cdc:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     ce0:	ebffff3c 	bl	9d8 <putc>
     ce4:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     ce8:	e2833004 	add	r3, r3, #4
     cec:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     cf0:	ea000010 	b	d38 <printf+0x1f0>
     cf4:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     cf8:	e3530025 	cmp	r3, #37	@ 0x25
     cfc:	1a000005 	bne	d18 <printf+0x1d0>
     d00:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     d04:	e6ef3073 	uxtb	r3, r3
     d08:	e1a01003 	mov	r1, r3
     d0c:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     d10:	ebffff30 	bl	9d8 <putc>
     d14:	ea000007 	b	d38 <printf+0x1f0>
     d18:	e3a01025 	mov	r1, #37	@ 0x25
     d1c:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     d20:	ebffff2c 	bl	9d8 <putc>
     d24:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     d28:	e6ef3073 	uxtb	r3, r3
     d2c:	e1a01003 	mov	r1, r3
     d30:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     d34:	ebffff27 	bl	9d8 <putc>
     d38:	e3a03000 	mov	r3, #0
     d3c:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     d40:	e51b3010 	ldr	r3, [fp, #-16]
     d44:	e2833001 	add	r3, r3, #1
     d48:	e50b3010 	str	r3, [fp, #-16]
     d4c:	e59b2004 	ldr	r2, [fp, #4]
     d50:	e51b3010 	ldr	r3, [fp, #-16]
     d54:	e0823003 	add	r3, r2, r3
     d58:	e5d33000 	ldrb	r3, [r3]
     d5c:	e3530000 	cmp	r3, #0
     d60:	1affff84 	bne	b78 <printf+0x30>
     d64:	e1a00000 	nop			@ (mov r0, r0)
     d68:	e1a00000 	nop			@ (mov r0, r0)
     d6c:	e24bd004 	sub	sp, fp, #4
     d70:	e8bd4800 	pop	{fp, lr}
     d74:	e28dd00c 	add	sp, sp, #12
     d78:	e12fff1e 	bx	lr
     d7c:	00001238 	.word	0x00001238

00000d80 <free>:
     d80:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     d84:	e28db000 	add	fp, sp, #0
     d88:	e24dd014 	sub	sp, sp, #20
     d8c:	e50b0010 	str	r0, [fp, #-16]
     d90:	e51b3010 	ldr	r3, [fp, #-16]
     d94:	e2433008 	sub	r3, r3, #8
     d98:	e50b300c 	str	r3, [fp, #-12]
     d9c:	e59f3154 	ldr	r3, [pc, #340]	@ ef8 <free+0x178>
     da0:	e5933000 	ldr	r3, [r3]
     da4:	e50b3008 	str	r3, [fp, #-8]
     da8:	ea000010 	b	df0 <free+0x70>
     dac:	e51b3008 	ldr	r3, [fp, #-8]
     db0:	e5933000 	ldr	r3, [r3]
     db4:	e51b2008 	ldr	r2, [fp, #-8]
     db8:	e1520003 	cmp	r2, r3
     dbc:	3a000008 	bcc	de4 <free+0x64>
     dc0:	e51b200c 	ldr	r2, [fp, #-12]
     dc4:	e51b3008 	ldr	r3, [fp, #-8]
     dc8:	e1520003 	cmp	r2, r3
     dcc:	8a000010 	bhi	e14 <free+0x94>
     dd0:	e51b3008 	ldr	r3, [fp, #-8]
     dd4:	e5933000 	ldr	r3, [r3]
     dd8:	e51b200c 	ldr	r2, [fp, #-12]
     ddc:	e1520003 	cmp	r2, r3
     de0:	3a00000b 	bcc	e14 <free+0x94>
     de4:	e51b3008 	ldr	r3, [fp, #-8]
     de8:	e5933000 	ldr	r3, [r3]
     dec:	e50b3008 	str	r3, [fp, #-8]
     df0:	e51b200c 	ldr	r2, [fp, #-12]
     df4:	e51b3008 	ldr	r3, [fp, #-8]
     df8:	e1520003 	cmp	r2, r3
     dfc:	9affffea 	bls	dac <free+0x2c>
     e00:	e51b3008 	ldr	r3, [fp, #-8]
     e04:	e5933000 	ldr	r3, [r3]
     e08:	e51b200c 	ldr	r2, [fp, #-12]
     e0c:	e1520003 	cmp	r2, r3
     e10:	2affffe5 	bcs	dac <free+0x2c>
     e14:	e51b300c 	ldr	r3, [fp, #-12]
     e18:	e5933004 	ldr	r3, [r3, #4]
     e1c:	e1a03183 	lsl	r3, r3, #3
     e20:	e51b200c 	ldr	r2, [fp, #-12]
     e24:	e0822003 	add	r2, r2, r3
     e28:	e51b3008 	ldr	r3, [fp, #-8]
     e2c:	e5933000 	ldr	r3, [r3]
     e30:	e1520003 	cmp	r2, r3
     e34:	1a00000d 	bne	e70 <free+0xf0>
     e38:	e51b300c 	ldr	r3, [fp, #-12]
     e3c:	e5932004 	ldr	r2, [r3, #4]
     e40:	e51b3008 	ldr	r3, [fp, #-8]
     e44:	e5933000 	ldr	r3, [r3]
     e48:	e5933004 	ldr	r3, [r3, #4]
     e4c:	e0822003 	add	r2, r2, r3
     e50:	e51b300c 	ldr	r3, [fp, #-12]
     e54:	e5832004 	str	r2, [r3, #4]
     e58:	e51b3008 	ldr	r3, [fp, #-8]
     e5c:	e5933000 	ldr	r3, [r3]
     e60:	e5932000 	ldr	r2, [r3]
     e64:	e51b300c 	ldr	r3, [fp, #-12]
     e68:	e5832000 	str	r2, [r3]
     e6c:	ea000003 	b	e80 <free+0x100>
     e70:	e51b3008 	ldr	r3, [fp, #-8]
     e74:	e5932000 	ldr	r2, [r3]
     e78:	e51b300c 	ldr	r3, [fp, #-12]
     e7c:	e5832000 	str	r2, [r3]
     e80:	e51b3008 	ldr	r3, [fp, #-8]
     e84:	e5933004 	ldr	r3, [r3, #4]
     e88:	e1a03183 	lsl	r3, r3, #3
     e8c:	e51b2008 	ldr	r2, [fp, #-8]
     e90:	e0823003 	add	r3, r2, r3
     e94:	e51b200c 	ldr	r2, [fp, #-12]
     e98:	e1520003 	cmp	r2, r3
     e9c:	1a00000b 	bne	ed0 <free+0x150>
     ea0:	e51b3008 	ldr	r3, [fp, #-8]
     ea4:	e5932004 	ldr	r2, [r3, #4]
     ea8:	e51b300c 	ldr	r3, [fp, #-12]
     eac:	e5933004 	ldr	r3, [r3, #4]
     eb0:	e0822003 	add	r2, r2, r3
     eb4:	e51b3008 	ldr	r3, [fp, #-8]
     eb8:	e5832004 	str	r2, [r3, #4]
     ebc:	e51b300c 	ldr	r3, [fp, #-12]
     ec0:	e5932000 	ldr	r2, [r3]
     ec4:	e51b3008 	ldr	r3, [fp, #-8]
     ec8:	e5832000 	str	r2, [r3]
     ecc:	ea000002 	b	edc <free+0x15c>
     ed0:	e51b3008 	ldr	r3, [fp, #-8]
     ed4:	e51b200c 	ldr	r2, [fp, #-12]
     ed8:	e5832000 	str	r2, [r3]
     edc:	e59f2014 	ldr	r2, [pc, #20]	@ ef8 <free+0x178>
     ee0:	e51b3008 	ldr	r3, [fp, #-8]
     ee4:	e5823000 	str	r3, [r2]
     ee8:	e1a00000 	nop			@ (mov r0, r0)
     eec:	e28bd000 	add	sp, fp, #0
     ef0:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     ef4:	e12fff1e 	bx	lr
     ef8:	0000125c 	.word	0x0000125c

00000efc <morecore>:
     efc:	e92d4800 	push	{fp, lr}
     f00:	e28db004 	add	fp, sp, #4
     f04:	e24dd010 	sub	sp, sp, #16
     f08:	e50b0010 	str	r0, [fp, #-16]
     f0c:	e51b3010 	ldr	r3, [fp, #-16]
     f10:	e3530a01 	cmp	r3, #4096	@ 0x1000
     f14:	2a000001 	bcs	f20 <morecore+0x24>
     f18:	e3a03a01 	mov	r3, #4096	@ 0x1000
     f1c:	e50b3010 	str	r3, [fp, #-16]
     f20:	e51b3010 	ldr	r3, [fp, #-16]
     f24:	e1a03183 	lsl	r3, r3, #3
     f28:	e1a00003 	mov	r0, r3
     f2c:	ebfffe6a 	bl	8dc <sbrk>
     f30:	e50b0008 	str	r0, [fp, #-8]
     f34:	e51b3008 	ldr	r3, [fp, #-8]
     f38:	e3730001 	cmn	r3, #1
     f3c:	1a000001 	bne	f48 <morecore+0x4c>
     f40:	e3a03000 	mov	r3, #0
     f44:	ea00000a 	b	f74 <morecore+0x78>
     f48:	e51b3008 	ldr	r3, [fp, #-8]
     f4c:	e50b300c 	str	r3, [fp, #-12]
     f50:	e51b300c 	ldr	r3, [fp, #-12]
     f54:	e51b2010 	ldr	r2, [fp, #-16]
     f58:	e5832004 	str	r2, [r3, #4]
     f5c:	e51b300c 	ldr	r3, [fp, #-12]
     f60:	e2833008 	add	r3, r3, #8
     f64:	e1a00003 	mov	r0, r3
     f68:	ebffff84 	bl	d80 <free>
     f6c:	e59f300c 	ldr	r3, [pc, #12]	@ f80 <morecore+0x84>
     f70:	e5933000 	ldr	r3, [r3]
     f74:	e1a00003 	mov	r0, r3
     f78:	e24bd004 	sub	sp, fp, #4
     f7c:	e8bd8800 	pop	{fp, pc}
     f80:	0000125c 	.word	0x0000125c

00000f84 <malloc>:
     f84:	e92d4800 	push	{fp, lr}
     f88:	e28db004 	add	fp, sp, #4
     f8c:	e24dd018 	sub	sp, sp, #24
     f90:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
     f94:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     f98:	e2833007 	add	r3, r3, #7
     f9c:	e1a031a3 	lsr	r3, r3, #3
     fa0:	e2833001 	add	r3, r3, #1
     fa4:	e50b3010 	str	r3, [fp, #-16]
     fa8:	e59f3134 	ldr	r3, [pc, #308]	@ 10e4 <malloc+0x160>
     fac:	e5933000 	ldr	r3, [r3]
     fb0:	e50b300c 	str	r3, [fp, #-12]
     fb4:	e51b300c 	ldr	r3, [fp, #-12]
     fb8:	e3530000 	cmp	r3, #0
     fbc:	1a00000b 	bne	ff0 <malloc+0x6c>
     fc0:	e59f3120 	ldr	r3, [pc, #288]	@ 10e8 <malloc+0x164>
     fc4:	e50b300c 	str	r3, [fp, #-12]
     fc8:	e59f2114 	ldr	r2, [pc, #276]	@ 10e4 <malloc+0x160>
     fcc:	e51b300c 	ldr	r3, [fp, #-12]
     fd0:	e5823000 	str	r3, [r2]
     fd4:	e59f3108 	ldr	r3, [pc, #264]	@ 10e4 <malloc+0x160>
     fd8:	e5933000 	ldr	r3, [r3]
     fdc:	e59f2104 	ldr	r2, [pc, #260]	@ 10e8 <malloc+0x164>
     fe0:	e5823000 	str	r3, [r2]
     fe4:	e59f30fc 	ldr	r3, [pc, #252]	@ 10e8 <malloc+0x164>
     fe8:	e3a02000 	mov	r2, #0
     fec:	e5832004 	str	r2, [r3, #4]
     ff0:	e51b300c 	ldr	r3, [fp, #-12]
     ff4:	e5933000 	ldr	r3, [r3]
     ff8:	e50b3008 	str	r3, [fp, #-8]
     ffc:	e51b3008 	ldr	r3, [fp, #-8]
    1000:	e5933004 	ldr	r3, [r3, #4]
    1004:	e51b2010 	ldr	r2, [fp, #-16]
    1008:	e1520003 	cmp	r2, r3
    100c:	8a00001e 	bhi	108c <malloc+0x108>
    1010:	e51b3008 	ldr	r3, [fp, #-8]
    1014:	e5933004 	ldr	r3, [r3, #4]
    1018:	e51b2010 	ldr	r2, [fp, #-16]
    101c:	e1520003 	cmp	r2, r3
    1020:	1a000004 	bne	1038 <malloc+0xb4>
    1024:	e51b3008 	ldr	r3, [fp, #-8]
    1028:	e5932000 	ldr	r2, [r3]
    102c:	e51b300c 	ldr	r3, [fp, #-12]
    1030:	e5832000 	str	r2, [r3]
    1034:	ea00000e 	b	1074 <malloc+0xf0>
    1038:	e51b3008 	ldr	r3, [fp, #-8]
    103c:	e5932004 	ldr	r2, [r3, #4]
    1040:	e51b3010 	ldr	r3, [fp, #-16]
    1044:	e0422003 	sub	r2, r2, r3
    1048:	e51b3008 	ldr	r3, [fp, #-8]
    104c:	e5832004 	str	r2, [r3, #4]
    1050:	e51b3008 	ldr	r3, [fp, #-8]
    1054:	e5933004 	ldr	r3, [r3, #4]
    1058:	e1a03183 	lsl	r3, r3, #3
    105c:	e51b2008 	ldr	r2, [fp, #-8]
    1060:	e0823003 	add	r3, r2, r3
    1064:	e50b3008 	str	r3, [fp, #-8]
    1068:	e51b3008 	ldr	r3, [fp, #-8]
    106c:	e51b2010 	ldr	r2, [fp, #-16]
    1070:	e5832004 	str	r2, [r3, #4]
    1074:	e59f2068 	ldr	r2, [pc, #104]	@ 10e4 <malloc+0x160>
    1078:	e51b300c 	ldr	r3, [fp, #-12]
    107c:	e5823000 	str	r3, [r2]
    1080:	e51b3008 	ldr	r3, [fp, #-8]
    1084:	e2833008 	add	r3, r3, #8
    1088:	ea000012 	b	10d8 <malloc+0x154>
    108c:	e59f3050 	ldr	r3, [pc, #80]	@ 10e4 <malloc+0x160>
    1090:	e5933000 	ldr	r3, [r3]
    1094:	e51b2008 	ldr	r2, [fp, #-8]
    1098:	e1520003 	cmp	r2, r3
    109c:	1a000007 	bne	10c0 <malloc+0x13c>
    10a0:	e51b0010 	ldr	r0, [fp, #-16]
    10a4:	ebffff94 	bl	efc <morecore>
    10a8:	e50b0008 	str	r0, [fp, #-8]
    10ac:	e51b3008 	ldr	r3, [fp, #-8]
    10b0:	e3530000 	cmp	r3, #0
    10b4:	1a000001 	bne	10c0 <malloc+0x13c>
    10b8:	e3a03000 	mov	r3, #0
    10bc:	ea000005 	b	10d8 <malloc+0x154>
    10c0:	e51b3008 	ldr	r3, [fp, #-8]
    10c4:	e50b300c 	str	r3, [fp, #-12]
    10c8:	e51b3008 	ldr	r3, [fp, #-8]
    10cc:	e5933000 	ldr	r3, [r3]
    10d0:	e50b3008 	str	r3, [fp, #-8]
    10d4:	eaffffc8 	b	ffc <malloc+0x78>
    10d8:	e1a00003 	mov	r0, r3
    10dc:	e24bd004 	sub	sp, fp, #4
    10e0:	e8bd8800 	pop	{fp, pc}
    10e4:	0000125c 	.word	0x0000125c
    10e8:	00001254 	.word	0x00001254

000010ec <__udivsi3>:
    10ec:	e2512001 	subs	r2, r1, #1
    10f0:	012fff1e 	bxeq	lr
    10f4:	3a000036 	bcc	11d4 <__udivsi3+0xe8>
    10f8:	e1500001 	cmp	r0, r1
    10fc:	9a000022 	bls	118c <__udivsi3+0xa0>
    1100:	e1110002 	tst	r1, r2
    1104:	0a000023 	beq	1198 <__udivsi3+0xac>
    1108:	e311020e 	tst	r1, #-536870912	@ 0xe0000000
    110c:	01a01181 	lsleq	r1, r1, #3
    1110:	03a03008 	moveq	r3, #8
    1114:	13a03001 	movne	r3, #1
    1118:	e3510201 	cmp	r1, #268435456	@ 0x10000000
    111c:	31510000 	cmpcc	r1, r0
    1120:	31a01201 	lslcc	r1, r1, #4
    1124:	31a03203 	lslcc	r3, r3, #4
    1128:	3afffffa 	bcc	1118 <__udivsi3+0x2c>
    112c:	e3510102 	cmp	r1, #-2147483648	@ 0x80000000
    1130:	31510000 	cmpcc	r1, r0
    1134:	31a01081 	lslcc	r1, r1, #1
    1138:	31a03083 	lslcc	r3, r3, #1
    113c:	3afffffa 	bcc	112c <__udivsi3+0x40>
    1140:	e3a02000 	mov	r2, #0
    1144:	e1500001 	cmp	r0, r1
    1148:	20400001 	subcs	r0, r0, r1
    114c:	21822003 	orrcs	r2, r2, r3
    1150:	e15000a1 	cmp	r0, r1, lsr #1
    1154:	204000a1 	subcs	r0, r0, r1, lsr #1
    1158:	218220a3 	orrcs	r2, r2, r3, lsr #1
    115c:	e1500121 	cmp	r0, r1, lsr #2
    1160:	20400121 	subcs	r0, r0, r1, lsr #2
    1164:	21822123 	orrcs	r2, r2, r3, lsr #2
    1168:	e15001a1 	cmp	r0, r1, lsr #3
    116c:	204001a1 	subcs	r0, r0, r1, lsr #3
    1170:	218221a3 	orrcs	r2, r2, r3, lsr #3
    1174:	e3500000 	cmp	r0, #0
    1178:	11b03223 	lsrsne	r3, r3, #4
    117c:	11a01221 	lsrne	r1, r1, #4
    1180:	1affffef 	bne	1144 <__udivsi3+0x58>
    1184:	e1a00002 	mov	r0, r2
    1188:	e12fff1e 	bx	lr
    118c:	03a00001 	moveq	r0, #1
    1190:	13a00000 	movne	r0, #0
    1194:	e12fff1e 	bx	lr
    1198:	e3510801 	cmp	r1, #65536	@ 0x10000
    119c:	21a01821 	lsrcs	r1, r1, #16
    11a0:	23a02010 	movcs	r2, #16
    11a4:	33a02000 	movcc	r2, #0
    11a8:	e3510c01 	cmp	r1, #256	@ 0x100
    11ac:	21a01421 	lsrcs	r1, r1, #8
    11b0:	22822008 	addcs	r2, r2, #8
    11b4:	e3510010 	cmp	r1, #16
    11b8:	21a01221 	lsrcs	r1, r1, #4
    11bc:	22822004 	addcs	r2, r2, #4
    11c0:	e3510004 	cmp	r1, #4
    11c4:	82822003 	addhi	r2, r2, #3
    11c8:	908220a1 	addls	r2, r2, r1, lsr #1
    11cc:	e1a00230 	lsr	r0, r0, r2
    11d0:	e12fff1e 	bx	lr
    11d4:	e3500000 	cmp	r0, #0
    11d8:	13e00000 	mvnne	r0, #0
    11dc:	ea000007 	b	1200 <__aeabi_idiv0>

000011e0 <__aeabi_uidivmod>:
    11e0:	e3510000 	cmp	r1, #0
    11e4:	0afffffa 	beq	11d4 <__udivsi3+0xe8>
    11e8:	e92d4003 	push	{r0, r1, lr}
    11ec:	ebffffbe 	bl	10ec <__udivsi3>
    11f0:	e8bd4006 	pop	{r1, r2, lr}
    11f4:	e0030092 	mul	r3, r2, r0
    11f8:	e0411003 	sub	r1, r1, r3
    11fc:	e12fff1e 	bx	lr

00001200 <__aeabi_idiv0>:
    1200:	e12fff1e 	bx	lr
