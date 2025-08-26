
_grep:     file format elf32-littlearm


Disassembly of section .text:

00000000 <grep>:
       0:	e92d4800 	push	{fp, lr}
       4:	e28db004 	add	fp, sp, #4
       8:	e24dd018 	sub	sp, sp, #24
       c:	e50b0018 	str	r0, [fp, #-24]	; 0xffffffe8
      10:	e50b101c 	str	r1, [fp, #-28]	; 0xffffffe4
      14:	e3a03000 	mov	r3, #0
      18:	e50b3008 	str	r3, [fp, #-8]
      1c:	ea000037 	b	100 <grep+0x100>
      20:	e51b2008 	ldr	r2, [fp, #-8]
      24:	e51b3010 	ldr	r3, [fp, #-16]
      28:	e0823003 	add	r3, r2, r3
      2c:	e50b3008 	str	r3, [fp, #-8]
      30:	e59f3108 	ldr	r3, [pc, #264]	; 140 <grep+0x140>
      34:	e50b300c 	str	r3, [fp, #-12]
      38:	ea000016 	b	98 <grep+0x98>
      3c:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
      40:	e3a02000 	mov	r2, #0
      44:	e5c32000 	strb	r2, [r3]
      48:	e51b100c 	ldr	r1, [fp, #-12]
      4c:	e51b0018 	ldr	r0, [fp, #-24]	; 0xffffffe8
      50:	eb000079 	bl	23c <match>
      54:	e1a03000 	mov	r3, r0
      58:	e3530000 	cmp	r3, #0
      5c:	0a00000a 	beq	8c <grep+0x8c>
      60:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
      64:	e3a0200a 	mov	r2, #10
      68:	e5c32000 	strb	r2, [r3]
      6c:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
      70:	e2832001 	add	r2, r3, #1
      74:	e51b300c 	ldr	r3, [fp, #-12]
      78:	e0423003 	sub	r3, r2, r3
      7c:	e1a02003 	mov	r2, r3
      80:	e51b100c 	ldr	r1, [fp, #-12]
      84:	e3a00001 	mov	r0, #1
      88:	eb000255 	bl	9e4 <write>
      8c:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
      90:	e2833001 	add	r3, r3, #1
      94:	e50b300c 	str	r3, [fp, #-12]
      98:	e3a0100a 	mov	r1, #10
      9c:	e51b000c 	ldr	r0, [fp, #-12]
      a0:	eb000183 	bl	6b4 <strchr>
      a4:	e50b0014 	str	r0, [fp, #-20]	; 0xffffffec
      a8:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
      ac:	e3530000 	cmp	r3, #0
      b0:	1affffe1 	bne	3c <grep+0x3c>
      b4:	e51b300c 	ldr	r3, [fp, #-12]
      b8:	e59f2080 	ldr	r2, [pc, #128]	; 140 <grep+0x140>
      bc:	e1530002 	cmp	r3, r2
      c0:	1a000001 	bne	cc <grep+0xcc>
      c4:	e3a03000 	mov	r3, #0
      c8:	e50b3008 	str	r3, [fp, #-8]
      cc:	e51b3008 	ldr	r3, [fp, #-8]
      d0:	e3530000 	cmp	r3, #0
      d4:	da000009 	ble	100 <grep+0x100>
      d8:	e51b300c 	ldr	r3, [fp, #-12]
      dc:	e59f205c 	ldr	r2, [pc, #92]	; 140 <grep+0x140>
      e0:	e0433002 	sub	r3, r3, r2
      e4:	e51b2008 	ldr	r2, [fp, #-8]
      e8:	e0423003 	sub	r3, r2, r3
      ec:	e50b3008 	str	r3, [fp, #-8]
      f0:	e51b2008 	ldr	r2, [fp, #-8]
      f4:	e51b100c 	ldr	r1, [fp, #-12]
      f8:	e59f0040 	ldr	r0, [pc, #64]	; 140 <grep+0x140>
      fc:	eb0001ee 	bl	8bc <memmove>
     100:	e51b3008 	ldr	r3, [fp, #-8]
     104:	e59f2034 	ldr	r2, [pc, #52]	; 140 <grep+0x140>
     108:	e0831002 	add	r1, r3, r2
     10c:	e51b3008 	ldr	r3, [fp, #-8]
     110:	e2633b01 	rsb	r3, r3, #1024	; 0x400
     114:	e1a02003 	mov	r2, r3
     118:	e51b001c 	ldr	r0, [fp, #-28]	; 0xffffffe4
     11c:	eb000227 	bl	9c0 <read>
     120:	e50b0010 	str	r0, [fp, #-16]
     124:	e51b3010 	ldr	r3, [fp, #-16]
     128:	e3530000 	cmp	r3, #0
     12c:	caffffbb 	bgt	20 <grep+0x20>
     130:	e1a00000 	nop			; (mov r0, r0)
     134:	e1a00000 	nop			; (mov r0, r0)
     138:	e24bd004 	sub	sp, fp, #4
     13c:	e8bd8800 	pop	{fp, pc}
     140:	000014c8 	.word	0x000014c8

00000144 <main>:
     144:	e92d4800 	push	{fp, lr}
     148:	e28db004 	add	fp, sp, #4
     14c:	e24dd018 	sub	sp, sp, #24
     150:	e50b0018 	str	r0, [fp, #-24]	; 0xffffffe8
     154:	e50b101c 	str	r1, [fp, #-28]	; 0xffffffe4
     158:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     15c:	e3530001 	cmp	r3, #1
     160:	ca000003 	bgt	174 <main+0x30>
     164:	e59f10c8 	ldr	r1, [pc, #200]	; 234 <main+0xf0>
     168:	e3a00002 	mov	r0, #2
     16c:	eb000311 	bl	db8 <printf>
     170:	eb0001f7 	bl	954 <exit>
     174:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     178:	e5933004 	ldr	r3, [r3, #4]
     17c:	e50b300c 	str	r3, [fp, #-12]
     180:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     184:	e3530002 	cmp	r3, #2
     188:	ca000003 	bgt	19c <main+0x58>
     18c:	e3a01000 	mov	r1, #0
     190:	e51b000c 	ldr	r0, [fp, #-12]
     194:	ebffff99 	bl	0 <grep>
     198:	eb0001ed 	bl	954 <exit>
     19c:	e3a03002 	mov	r3, #2
     1a0:	e50b3008 	str	r3, [fp, #-8]
     1a4:	ea00001d 	b	220 <main+0xdc>
     1a8:	e51b3008 	ldr	r3, [fp, #-8]
     1ac:	e1a03103 	lsl	r3, r3, #2
     1b0:	e51b201c 	ldr	r2, [fp, #-28]	; 0xffffffe4
     1b4:	e0823003 	add	r3, r2, r3
     1b8:	e5933000 	ldr	r3, [r3]
     1bc:	e3a01000 	mov	r1, #0
     1c0:	e1a00003 	mov	r0, r3
     1c4:	eb00022a 	bl	a74 <open>
     1c8:	e50b0010 	str	r0, [fp, #-16]
     1cc:	e51b3010 	ldr	r3, [fp, #-16]
     1d0:	e3530000 	cmp	r3, #0
     1d4:	aa000009 	bge	200 <main+0xbc>
     1d8:	e51b3008 	ldr	r3, [fp, #-8]
     1dc:	e1a03103 	lsl	r3, r3, #2
     1e0:	e51b201c 	ldr	r2, [fp, #-28]	; 0xffffffe4
     1e4:	e0823003 	add	r3, r2, r3
     1e8:	e5933000 	ldr	r3, [r3]
     1ec:	e1a02003 	mov	r2, r3
     1f0:	e59f1040 	ldr	r1, [pc, #64]	; 238 <main+0xf4>
     1f4:	e3a00001 	mov	r0, #1
     1f8:	eb0002ee 	bl	db8 <printf>
     1fc:	eb0001d4 	bl	954 <exit>
     200:	e51b1010 	ldr	r1, [fp, #-16]
     204:	e51b000c 	ldr	r0, [fp, #-12]
     208:	ebffff7c 	bl	0 <grep>
     20c:	e51b0010 	ldr	r0, [fp, #-16]
     210:	eb0001fc 	bl	a08 <close>
     214:	e51b3008 	ldr	r3, [fp, #-8]
     218:	e2833001 	add	r3, r3, #1
     21c:	e50b3008 	str	r3, [fp, #-8]
     220:	e51b2008 	ldr	r2, [fp, #-8]
     224:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     228:	e1520003 	cmp	r2, r3
     22c:	baffffdd 	blt	1a8 <main+0x64>
     230:	eb0001c7 	bl	954 <exit>
     234:	00001474 	.word	0x00001474
     238:	00001494 	.word	0x00001494

0000023c <match>:
     23c:	e92d4800 	push	{fp, lr}
     240:	e28db004 	add	fp, sp, #4
     244:	e24dd008 	sub	sp, sp, #8
     248:	e50b0008 	str	r0, [fp, #-8]
     24c:	e50b100c 	str	r1, [fp, #-12]
     250:	e51b3008 	ldr	r3, [fp, #-8]
     254:	e5d33000 	ldrb	r3, [r3]
     258:	e353005e 	cmp	r3, #94	; 0x5e
     25c:	1a000006 	bne	27c <match+0x40>
     260:	e51b3008 	ldr	r3, [fp, #-8]
     264:	e2833001 	add	r3, r3, #1
     268:	e51b100c 	ldr	r1, [fp, #-12]
     26c:	e1a00003 	mov	r0, r3
     270:	eb000013 	bl	2c4 <matchhere>
     274:	e1a03000 	mov	r3, r0
     278:	ea00000e 	b	2b8 <match+0x7c>
     27c:	e51b100c 	ldr	r1, [fp, #-12]
     280:	e51b0008 	ldr	r0, [fp, #-8]
     284:	eb00000e 	bl	2c4 <matchhere>
     288:	e1a03000 	mov	r3, r0
     28c:	e3530000 	cmp	r3, #0
     290:	0a000001 	beq	29c <match+0x60>
     294:	e3a03001 	mov	r3, #1
     298:	ea000006 	b	2b8 <match+0x7c>
     29c:	e51b300c 	ldr	r3, [fp, #-12]
     2a0:	e2832001 	add	r2, r3, #1
     2a4:	e50b200c 	str	r2, [fp, #-12]
     2a8:	e5d33000 	ldrb	r3, [r3]
     2ac:	e3530000 	cmp	r3, #0
     2b0:	1afffff1 	bne	27c <match+0x40>
     2b4:	e3a03000 	mov	r3, #0
     2b8:	e1a00003 	mov	r0, r3
     2bc:	e24bd004 	sub	sp, fp, #4
     2c0:	e8bd8800 	pop	{fp, pc}

000002c4 <matchhere>:
     2c4:	e92d4800 	push	{fp, lr}
     2c8:	e28db004 	add	fp, sp, #4
     2cc:	e24dd008 	sub	sp, sp, #8
     2d0:	e50b0008 	str	r0, [fp, #-8]
     2d4:	e50b100c 	str	r1, [fp, #-12]
     2d8:	e51b3008 	ldr	r3, [fp, #-8]
     2dc:	e5d33000 	ldrb	r3, [r3]
     2e0:	e3530000 	cmp	r3, #0
     2e4:	1a000001 	bne	2f0 <matchhere+0x2c>
     2e8:	e3a03001 	mov	r3, #1
     2ec:	ea000036 	b	3cc <matchhere+0x108>
     2f0:	e51b3008 	ldr	r3, [fp, #-8]
     2f4:	e2833001 	add	r3, r3, #1
     2f8:	e5d33000 	ldrb	r3, [r3]
     2fc:	e353002a 	cmp	r3, #42	; 0x2a
     300:	1a000009 	bne	32c <matchhere+0x68>
     304:	e51b3008 	ldr	r3, [fp, #-8]
     308:	e5d33000 	ldrb	r3, [r3]
     30c:	e1a00003 	mov	r0, r3
     310:	e51b3008 	ldr	r3, [fp, #-8]
     314:	e2833002 	add	r3, r3, #2
     318:	e51b200c 	ldr	r2, [fp, #-12]
     31c:	e1a01003 	mov	r1, r3
     320:	eb00002c 	bl	3d8 <matchstar>
     324:	e1a03000 	mov	r3, r0
     328:	ea000027 	b	3cc <matchhere+0x108>
     32c:	e51b3008 	ldr	r3, [fp, #-8]
     330:	e5d33000 	ldrb	r3, [r3]
     334:	e3530024 	cmp	r3, #36	; 0x24
     338:	1a00000b 	bne	36c <matchhere+0xa8>
     33c:	e51b3008 	ldr	r3, [fp, #-8]
     340:	e2833001 	add	r3, r3, #1
     344:	e5d33000 	ldrb	r3, [r3]
     348:	e3530000 	cmp	r3, #0
     34c:	1a000006 	bne	36c <matchhere+0xa8>
     350:	e51b300c 	ldr	r3, [fp, #-12]
     354:	e5d33000 	ldrb	r3, [r3]
     358:	e3530000 	cmp	r3, #0
     35c:	03a03001 	moveq	r3, #1
     360:	13a03000 	movne	r3, #0
     364:	e6ef3073 	uxtb	r3, r3
     368:	ea000017 	b	3cc <matchhere+0x108>
     36c:	e51b300c 	ldr	r3, [fp, #-12]
     370:	e5d33000 	ldrb	r3, [r3]
     374:	e3530000 	cmp	r3, #0
     378:	0a000012 	beq	3c8 <matchhere+0x104>
     37c:	e51b3008 	ldr	r3, [fp, #-8]
     380:	e5d33000 	ldrb	r3, [r3]
     384:	e353002e 	cmp	r3, #46	; 0x2e
     388:	0a000005 	beq	3a4 <matchhere+0xe0>
     38c:	e51b3008 	ldr	r3, [fp, #-8]
     390:	e5d32000 	ldrb	r2, [r3]
     394:	e51b300c 	ldr	r3, [fp, #-12]
     398:	e5d33000 	ldrb	r3, [r3]
     39c:	e1520003 	cmp	r2, r3
     3a0:	1a000008 	bne	3c8 <matchhere+0x104>
     3a4:	e51b3008 	ldr	r3, [fp, #-8]
     3a8:	e2832001 	add	r2, r3, #1
     3ac:	e51b300c 	ldr	r3, [fp, #-12]
     3b0:	e2833001 	add	r3, r3, #1
     3b4:	e1a01003 	mov	r1, r3
     3b8:	e1a00002 	mov	r0, r2
     3bc:	ebffffc0 	bl	2c4 <matchhere>
     3c0:	e1a03000 	mov	r3, r0
     3c4:	ea000000 	b	3cc <matchhere+0x108>
     3c8:	e3a03000 	mov	r3, #0
     3cc:	e1a00003 	mov	r0, r3
     3d0:	e24bd004 	sub	sp, fp, #4
     3d4:	e8bd8800 	pop	{fp, pc}

000003d8 <matchstar>:
     3d8:	e92d4800 	push	{fp, lr}
     3dc:	e28db004 	add	fp, sp, #4
     3e0:	e24dd010 	sub	sp, sp, #16
     3e4:	e50b0008 	str	r0, [fp, #-8]
     3e8:	e50b100c 	str	r1, [fp, #-12]
     3ec:	e50b2010 	str	r2, [fp, #-16]
     3f0:	e51b1010 	ldr	r1, [fp, #-16]
     3f4:	e51b000c 	ldr	r0, [fp, #-12]
     3f8:	ebffffb1 	bl	2c4 <matchhere>
     3fc:	e1a03000 	mov	r3, r0
     400:	e3530000 	cmp	r3, #0
     404:	0a000001 	beq	410 <matchstar+0x38>
     408:	e3a03001 	mov	r3, #1
     40c:	ea00000f 	b	450 <matchstar+0x78>
     410:	e51b3010 	ldr	r3, [fp, #-16]
     414:	e5d33000 	ldrb	r3, [r3]
     418:	e3530000 	cmp	r3, #0
     41c:	0a00000a 	beq	44c <matchstar+0x74>
     420:	e51b3010 	ldr	r3, [fp, #-16]
     424:	e2832001 	add	r2, r3, #1
     428:	e50b2010 	str	r2, [fp, #-16]
     42c:	e5d33000 	ldrb	r3, [r3]
     430:	e1a02003 	mov	r2, r3
     434:	e51b3008 	ldr	r3, [fp, #-8]
     438:	e1530002 	cmp	r3, r2
     43c:	0affffeb 	beq	3f0 <matchstar+0x18>
     440:	e51b3008 	ldr	r3, [fp, #-8]
     444:	e353002e 	cmp	r3, #46	; 0x2e
     448:	0affffe8 	beq	3f0 <matchstar+0x18>
     44c:	e3a03000 	mov	r3, #0
     450:	e1a00003 	mov	r0, r3
     454:	e24bd004 	sub	sp, fp, #4
     458:	e8bd8800 	pop	{fp, pc}

0000045c <strcpy>:
     45c:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     460:	e28db000 	add	fp, sp, #0
     464:	e24dd014 	sub	sp, sp, #20
     468:	e50b0010 	str	r0, [fp, #-16]
     46c:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
     470:	e51b3010 	ldr	r3, [fp, #-16]
     474:	e50b3008 	str	r3, [fp, #-8]
     478:	e1a00000 	nop			; (mov r0, r0)
     47c:	e51b2014 	ldr	r2, [fp, #-20]	; 0xffffffec
     480:	e2823001 	add	r3, r2, #1
     484:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
     488:	e51b3010 	ldr	r3, [fp, #-16]
     48c:	e2831001 	add	r1, r3, #1
     490:	e50b1010 	str	r1, [fp, #-16]
     494:	e5d22000 	ldrb	r2, [r2]
     498:	e5c32000 	strb	r2, [r3]
     49c:	e5d33000 	ldrb	r3, [r3]
     4a0:	e3530000 	cmp	r3, #0
     4a4:	1afffff4 	bne	47c <strcpy+0x20>
     4a8:	e51b3008 	ldr	r3, [fp, #-8]
     4ac:	e1a00003 	mov	r0, r3
     4b0:	e28bd000 	add	sp, fp, #0
     4b4:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     4b8:	e12fff1e 	bx	lr

000004bc <strcmp>:
     4bc:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     4c0:	e28db000 	add	fp, sp, #0
     4c4:	e24dd00c 	sub	sp, sp, #12
     4c8:	e50b0008 	str	r0, [fp, #-8]
     4cc:	e50b100c 	str	r1, [fp, #-12]
     4d0:	ea000005 	b	4ec <strcmp+0x30>
     4d4:	e51b3008 	ldr	r3, [fp, #-8]
     4d8:	e2833001 	add	r3, r3, #1
     4dc:	e50b3008 	str	r3, [fp, #-8]
     4e0:	e51b300c 	ldr	r3, [fp, #-12]
     4e4:	e2833001 	add	r3, r3, #1
     4e8:	e50b300c 	str	r3, [fp, #-12]
     4ec:	e51b3008 	ldr	r3, [fp, #-8]
     4f0:	e5d33000 	ldrb	r3, [r3]
     4f4:	e3530000 	cmp	r3, #0
     4f8:	0a000005 	beq	514 <strcmp+0x58>
     4fc:	e51b3008 	ldr	r3, [fp, #-8]
     500:	e5d32000 	ldrb	r2, [r3]
     504:	e51b300c 	ldr	r3, [fp, #-12]
     508:	e5d33000 	ldrb	r3, [r3]
     50c:	e1520003 	cmp	r2, r3
     510:	0affffef 	beq	4d4 <strcmp+0x18>
     514:	e51b3008 	ldr	r3, [fp, #-8]
     518:	e5d33000 	ldrb	r3, [r3]
     51c:	e1a02003 	mov	r2, r3
     520:	e51b300c 	ldr	r3, [fp, #-12]
     524:	e5d33000 	ldrb	r3, [r3]
     528:	e0423003 	sub	r3, r2, r3
     52c:	e1a00003 	mov	r0, r3
     530:	e28bd000 	add	sp, fp, #0
     534:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     538:	e12fff1e 	bx	lr

0000053c <strlen>:
     53c:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     540:	e28db000 	add	fp, sp, #0
     544:	e24dd014 	sub	sp, sp, #20
     548:	e50b0010 	str	r0, [fp, #-16]
     54c:	e3a03000 	mov	r3, #0
     550:	e50b3008 	str	r3, [fp, #-8]
     554:	ea000002 	b	564 <strlen+0x28>
     558:	e51b3008 	ldr	r3, [fp, #-8]
     55c:	e2833001 	add	r3, r3, #1
     560:	e50b3008 	str	r3, [fp, #-8]
     564:	e51b3008 	ldr	r3, [fp, #-8]
     568:	e51b2010 	ldr	r2, [fp, #-16]
     56c:	e0823003 	add	r3, r2, r3
     570:	e5d33000 	ldrb	r3, [r3]
     574:	e3530000 	cmp	r3, #0
     578:	1afffff6 	bne	558 <strlen+0x1c>
     57c:	e51b3008 	ldr	r3, [fp, #-8]
     580:	e1a00003 	mov	r0, r3
     584:	e28bd000 	add	sp, fp, #0
     588:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     58c:	e12fff1e 	bx	lr

00000590 <memset>:
     590:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     594:	e28db000 	add	fp, sp, #0
     598:	e24dd024 	sub	sp, sp, #36	; 0x24
     59c:	e50b0018 	str	r0, [fp, #-24]	; 0xffffffe8
     5a0:	e50b101c 	str	r1, [fp, #-28]	; 0xffffffe4
     5a4:	e50b2020 	str	r2, [fp, #-32]	; 0xffffffe0
     5a8:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     5ac:	e50b3008 	str	r3, [fp, #-8]
     5b0:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     5b4:	e54b300d 	strb	r3, [fp, #-13]
     5b8:	e55b300d 	ldrb	r3, [fp, #-13]
     5bc:	e1a02c03 	lsl	r2, r3, #24
     5c0:	e55b300d 	ldrb	r3, [fp, #-13]
     5c4:	e1a03803 	lsl	r3, r3, #16
     5c8:	e1822003 	orr	r2, r2, r3
     5cc:	e55b300d 	ldrb	r3, [fp, #-13]
     5d0:	e1a03403 	lsl	r3, r3, #8
     5d4:	e1822003 	orr	r2, r2, r3
     5d8:	e55b300d 	ldrb	r3, [fp, #-13]
     5dc:	e1823003 	orr	r3, r2, r3
     5e0:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
     5e4:	ea000008 	b	60c <memset+0x7c>
     5e8:	e51b3008 	ldr	r3, [fp, #-8]
     5ec:	e55b200d 	ldrb	r2, [fp, #-13]
     5f0:	e5c32000 	strb	r2, [r3]
     5f4:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
     5f8:	e2433001 	sub	r3, r3, #1
     5fc:	e50b3020 	str	r3, [fp, #-32]	; 0xffffffe0
     600:	e51b3008 	ldr	r3, [fp, #-8]
     604:	e2833001 	add	r3, r3, #1
     608:	e50b3008 	str	r3, [fp, #-8]
     60c:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
     610:	e3530000 	cmp	r3, #0
     614:	0a000003 	beq	628 <memset+0x98>
     618:	e51b3008 	ldr	r3, [fp, #-8]
     61c:	e2033003 	and	r3, r3, #3
     620:	e3530000 	cmp	r3, #0
     624:	1affffef 	bne	5e8 <memset+0x58>
     628:	e51b3008 	ldr	r3, [fp, #-8]
     62c:	e50b300c 	str	r3, [fp, #-12]
     630:	ea000008 	b	658 <memset+0xc8>
     634:	e51b300c 	ldr	r3, [fp, #-12]
     638:	e51b2014 	ldr	r2, [fp, #-20]	; 0xffffffec
     63c:	e5832000 	str	r2, [r3]
     640:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
     644:	e2433004 	sub	r3, r3, #4
     648:	e50b3020 	str	r3, [fp, #-32]	; 0xffffffe0
     64c:	e51b300c 	ldr	r3, [fp, #-12]
     650:	e2833004 	add	r3, r3, #4
     654:	e50b300c 	str	r3, [fp, #-12]
     658:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
     65c:	e3530003 	cmp	r3, #3
     660:	8afffff3 	bhi	634 <memset+0xa4>
     664:	e51b300c 	ldr	r3, [fp, #-12]
     668:	e50b3008 	str	r3, [fp, #-8]
     66c:	ea000008 	b	694 <memset+0x104>
     670:	e51b3008 	ldr	r3, [fp, #-8]
     674:	e55b200d 	ldrb	r2, [fp, #-13]
     678:	e5c32000 	strb	r2, [r3]
     67c:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
     680:	e2433001 	sub	r3, r3, #1
     684:	e50b3020 	str	r3, [fp, #-32]	; 0xffffffe0
     688:	e51b3008 	ldr	r3, [fp, #-8]
     68c:	e2833001 	add	r3, r3, #1
     690:	e50b3008 	str	r3, [fp, #-8]
     694:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
     698:	e3530000 	cmp	r3, #0
     69c:	1afffff3 	bne	670 <memset+0xe0>
     6a0:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     6a4:	e1a00003 	mov	r0, r3
     6a8:	e28bd000 	add	sp, fp, #0
     6ac:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     6b0:	e12fff1e 	bx	lr

000006b4 <strchr>:
     6b4:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     6b8:	e28db000 	add	fp, sp, #0
     6bc:	e24dd00c 	sub	sp, sp, #12
     6c0:	e50b0008 	str	r0, [fp, #-8]
     6c4:	e1a03001 	mov	r3, r1
     6c8:	e54b3009 	strb	r3, [fp, #-9]
     6cc:	ea000009 	b	6f8 <strchr+0x44>
     6d0:	e51b3008 	ldr	r3, [fp, #-8]
     6d4:	e5d33000 	ldrb	r3, [r3]
     6d8:	e55b2009 	ldrb	r2, [fp, #-9]
     6dc:	e1520003 	cmp	r2, r3
     6e0:	1a000001 	bne	6ec <strchr+0x38>
     6e4:	e51b3008 	ldr	r3, [fp, #-8]
     6e8:	ea000007 	b	70c <strchr+0x58>
     6ec:	e51b3008 	ldr	r3, [fp, #-8]
     6f0:	e2833001 	add	r3, r3, #1
     6f4:	e50b3008 	str	r3, [fp, #-8]
     6f8:	e51b3008 	ldr	r3, [fp, #-8]
     6fc:	e5d33000 	ldrb	r3, [r3]
     700:	e3530000 	cmp	r3, #0
     704:	1afffff1 	bne	6d0 <strchr+0x1c>
     708:	e3a03000 	mov	r3, #0
     70c:	e1a00003 	mov	r0, r3
     710:	e28bd000 	add	sp, fp, #0
     714:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     718:	e12fff1e 	bx	lr

0000071c <gets>:
     71c:	e92d4800 	push	{fp, lr}
     720:	e28db004 	add	fp, sp, #4
     724:	e24dd018 	sub	sp, sp, #24
     728:	e50b0018 	str	r0, [fp, #-24]	; 0xffffffe8
     72c:	e50b101c 	str	r1, [fp, #-28]	; 0xffffffe4
     730:	e3a03000 	mov	r3, #0
     734:	e50b3008 	str	r3, [fp, #-8]
     738:	ea000016 	b	798 <gets+0x7c>
     73c:	e24b300d 	sub	r3, fp, #13
     740:	e3a02001 	mov	r2, #1
     744:	e1a01003 	mov	r1, r3
     748:	e3a00000 	mov	r0, #0
     74c:	eb00009b 	bl	9c0 <read>
     750:	e50b000c 	str	r0, [fp, #-12]
     754:	e51b300c 	ldr	r3, [fp, #-12]
     758:	e3530000 	cmp	r3, #0
     75c:	da000013 	ble	7b0 <gets+0x94>
     760:	e51b3008 	ldr	r3, [fp, #-8]
     764:	e2832001 	add	r2, r3, #1
     768:	e50b2008 	str	r2, [fp, #-8]
     76c:	e1a02003 	mov	r2, r3
     770:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     774:	e0833002 	add	r3, r3, r2
     778:	e55b200d 	ldrb	r2, [fp, #-13]
     77c:	e5c32000 	strb	r2, [r3]
     780:	e55b300d 	ldrb	r3, [fp, #-13]
     784:	e353000a 	cmp	r3, #10
     788:	0a000009 	beq	7b4 <gets+0x98>
     78c:	e55b300d 	ldrb	r3, [fp, #-13]
     790:	e353000d 	cmp	r3, #13
     794:	0a000006 	beq	7b4 <gets+0x98>
     798:	e51b3008 	ldr	r3, [fp, #-8]
     79c:	e2833001 	add	r3, r3, #1
     7a0:	e51b201c 	ldr	r2, [fp, #-28]	; 0xffffffe4
     7a4:	e1520003 	cmp	r2, r3
     7a8:	caffffe3 	bgt	73c <gets+0x20>
     7ac:	ea000000 	b	7b4 <gets+0x98>
     7b0:	e1a00000 	nop			; (mov r0, r0)
     7b4:	e51b3008 	ldr	r3, [fp, #-8]
     7b8:	e51b2018 	ldr	r2, [fp, #-24]	; 0xffffffe8
     7bc:	e0823003 	add	r3, r2, r3
     7c0:	e3a02000 	mov	r2, #0
     7c4:	e5c32000 	strb	r2, [r3]
     7c8:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     7cc:	e1a00003 	mov	r0, r3
     7d0:	e24bd004 	sub	sp, fp, #4
     7d4:	e8bd8800 	pop	{fp, pc}

000007d8 <stat>:
     7d8:	e92d4800 	push	{fp, lr}
     7dc:	e28db004 	add	fp, sp, #4
     7e0:	e24dd010 	sub	sp, sp, #16
     7e4:	e50b0010 	str	r0, [fp, #-16]
     7e8:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
     7ec:	e3a01000 	mov	r1, #0
     7f0:	e51b0010 	ldr	r0, [fp, #-16]
     7f4:	eb00009e 	bl	a74 <open>
     7f8:	e50b0008 	str	r0, [fp, #-8]
     7fc:	e51b3008 	ldr	r3, [fp, #-8]
     800:	e3530000 	cmp	r3, #0
     804:	aa000001 	bge	810 <stat+0x38>
     808:	e3e03000 	mvn	r3, #0
     80c:	ea000006 	b	82c <stat+0x54>
     810:	e51b1014 	ldr	r1, [fp, #-20]	; 0xffffffec
     814:	e51b0008 	ldr	r0, [fp, #-8]
     818:	eb0000b0 	bl	ae0 <fstat>
     81c:	e50b000c 	str	r0, [fp, #-12]
     820:	e51b0008 	ldr	r0, [fp, #-8]
     824:	eb000077 	bl	a08 <close>
     828:	e51b300c 	ldr	r3, [fp, #-12]
     82c:	e1a00003 	mov	r0, r3
     830:	e24bd004 	sub	sp, fp, #4
     834:	e8bd8800 	pop	{fp, pc}

00000838 <atoi>:
     838:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     83c:	e28db000 	add	fp, sp, #0
     840:	e24dd014 	sub	sp, sp, #20
     844:	e50b0010 	str	r0, [fp, #-16]
     848:	e3a03000 	mov	r3, #0
     84c:	e50b3008 	str	r3, [fp, #-8]
     850:	ea00000c 	b	888 <atoi+0x50>
     854:	e51b2008 	ldr	r2, [fp, #-8]
     858:	e1a03002 	mov	r3, r2
     85c:	e1a03103 	lsl	r3, r3, #2
     860:	e0833002 	add	r3, r3, r2
     864:	e1a03083 	lsl	r3, r3, #1
     868:	e1a01003 	mov	r1, r3
     86c:	e51b3010 	ldr	r3, [fp, #-16]
     870:	e2832001 	add	r2, r3, #1
     874:	e50b2010 	str	r2, [fp, #-16]
     878:	e5d33000 	ldrb	r3, [r3]
     87c:	e0813003 	add	r3, r1, r3
     880:	e2433030 	sub	r3, r3, #48	; 0x30
     884:	e50b3008 	str	r3, [fp, #-8]
     888:	e51b3010 	ldr	r3, [fp, #-16]
     88c:	e5d33000 	ldrb	r3, [r3]
     890:	e353002f 	cmp	r3, #47	; 0x2f
     894:	9a000003 	bls	8a8 <atoi+0x70>
     898:	e51b3010 	ldr	r3, [fp, #-16]
     89c:	e5d33000 	ldrb	r3, [r3]
     8a0:	e3530039 	cmp	r3, #57	; 0x39
     8a4:	9affffea 	bls	854 <atoi+0x1c>
     8a8:	e51b3008 	ldr	r3, [fp, #-8]
     8ac:	e1a00003 	mov	r0, r3
     8b0:	e28bd000 	add	sp, fp, #0
     8b4:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     8b8:	e12fff1e 	bx	lr

000008bc <memmove>:
     8bc:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     8c0:	e28db000 	add	fp, sp, #0
     8c4:	e24dd01c 	sub	sp, sp, #28
     8c8:	e50b0010 	str	r0, [fp, #-16]
     8cc:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
     8d0:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
     8d4:	e51b3010 	ldr	r3, [fp, #-16]
     8d8:	e50b3008 	str	r3, [fp, #-8]
     8dc:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
     8e0:	e50b300c 	str	r3, [fp, #-12]
     8e4:	ea000007 	b	908 <memmove+0x4c>
     8e8:	e51b200c 	ldr	r2, [fp, #-12]
     8ec:	e2823001 	add	r3, r2, #1
     8f0:	e50b300c 	str	r3, [fp, #-12]
     8f4:	e51b3008 	ldr	r3, [fp, #-8]
     8f8:	e2831001 	add	r1, r3, #1
     8fc:	e50b1008 	str	r1, [fp, #-8]
     900:	e5d22000 	ldrb	r2, [r2]
     904:	e5c32000 	strb	r2, [r3]
     908:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     90c:	e2432001 	sub	r2, r3, #1
     910:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
     914:	e3530000 	cmp	r3, #0
     918:	cafffff2 	bgt	8e8 <memmove+0x2c>
     91c:	e51b3010 	ldr	r3, [fp, #-16]
     920:	e1a00003 	mov	r0, r3
     924:	e28bd000 	add	sp, fp, #0
     928:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
     92c:	e12fff1e 	bx	lr

00000930 <fork>:
     930:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     934:	e1a04003 	mov	r4, r3
     938:	e1a03002 	mov	r3, r2
     93c:	e1a02001 	mov	r2, r1
     940:	e1a01000 	mov	r1, r0
     944:	e3a00001 	mov	r0, #1
     948:	ef000000 	svc	0x00000000
     94c:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     950:	e12fff1e 	bx	lr

00000954 <exit>:
     954:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     958:	e1a04003 	mov	r4, r3
     95c:	e1a03002 	mov	r3, r2
     960:	e1a02001 	mov	r2, r1
     964:	e1a01000 	mov	r1, r0
     968:	e3a00002 	mov	r0, #2
     96c:	ef000000 	svc	0x00000000
     970:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     974:	e12fff1e 	bx	lr

00000978 <wait>:
     978:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     97c:	e1a04003 	mov	r4, r3
     980:	e1a03002 	mov	r3, r2
     984:	e1a02001 	mov	r2, r1
     988:	e1a01000 	mov	r1, r0
     98c:	e3a00003 	mov	r0, #3
     990:	ef000000 	svc	0x00000000
     994:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     998:	e12fff1e 	bx	lr

0000099c <pipe>:
     99c:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     9a0:	e1a04003 	mov	r4, r3
     9a4:	e1a03002 	mov	r3, r2
     9a8:	e1a02001 	mov	r2, r1
     9ac:	e1a01000 	mov	r1, r0
     9b0:	e3a00004 	mov	r0, #4
     9b4:	ef000000 	svc	0x00000000
     9b8:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     9bc:	e12fff1e 	bx	lr

000009c0 <read>:
     9c0:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     9c4:	e1a04003 	mov	r4, r3
     9c8:	e1a03002 	mov	r3, r2
     9cc:	e1a02001 	mov	r2, r1
     9d0:	e1a01000 	mov	r1, r0
     9d4:	e3a00005 	mov	r0, #5
     9d8:	ef000000 	svc	0x00000000
     9dc:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     9e0:	e12fff1e 	bx	lr

000009e4 <write>:
     9e4:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     9e8:	e1a04003 	mov	r4, r3
     9ec:	e1a03002 	mov	r3, r2
     9f0:	e1a02001 	mov	r2, r1
     9f4:	e1a01000 	mov	r1, r0
     9f8:	e3a00010 	mov	r0, #16
     9fc:	ef000000 	svc	0x00000000
     a00:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     a04:	e12fff1e 	bx	lr

00000a08 <close>:
     a08:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     a0c:	e1a04003 	mov	r4, r3
     a10:	e1a03002 	mov	r3, r2
     a14:	e1a02001 	mov	r2, r1
     a18:	e1a01000 	mov	r1, r0
     a1c:	e3a00015 	mov	r0, #21
     a20:	ef000000 	svc	0x00000000
     a24:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     a28:	e12fff1e 	bx	lr

00000a2c <kill>:
     a2c:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     a30:	e1a04003 	mov	r4, r3
     a34:	e1a03002 	mov	r3, r2
     a38:	e1a02001 	mov	r2, r1
     a3c:	e1a01000 	mov	r1, r0
     a40:	e3a00006 	mov	r0, #6
     a44:	ef000000 	svc	0x00000000
     a48:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     a4c:	e12fff1e 	bx	lr

00000a50 <exec>:
     a50:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     a54:	e1a04003 	mov	r4, r3
     a58:	e1a03002 	mov	r3, r2
     a5c:	e1a02001 	mov	r2, r1
     a60:	e1a01000 	mov	r1, r0
     a64:	e3a00007 	mov	r0, #7
     a68:	ef000000 	svc	0x00000000
     a6c:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     a70:	e12fff1e 	bx	lr

00000a74 <open>:
     a74:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     a78:	e1a04003 	mov	r4, r3
     a7c:	e1a03002 	mov	r3, r2
     a80:	e1a02001 	mov	r2, r1
     a84:	e1a01000 	mov	r1, r0
     a88:	e3a0000f 	mov	r0, #15
     a8c:	ef000000 	svc	0x00000000
     a90:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     a94:	e12fff1e 	bx	lr

00000a98 <mknod>:
     a98:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     a9c:	e1a04003 	mov	r4, r3
     aa0:	e1a03002 	mov	r3, r2
     aa4:	e1a02001 	mov	r2, r1
     aa8:	e1a01000 	mov	r1, r0
     aac:	e3a00011 	mov	r0, #17
     ab0:	ef000000 	svc	0x00000000
     ab4:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     ab8:	e12fff1e 	bx	lr

00000abc <unlink>:
     abc:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     ac0:	e1a04003 	mov	r4, r3
     ac4:	e1a03002 	mov	r3, r2
     ac8:	e1a02001 	mov	r2, r1
     acc:	e1a01000 	mov	r1, r0
     ad0:	e3a00012 	mov	r0, #18
     ad4:	ef000000 	svc	0x00000000
     ad8:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     adc:	e12fff1e 	bx	lr

00000ae0 <fstat>:
     ae0:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     ae4:	e1a04003 	mov	r4, r3
     ae8:	e1a03002 	mov	r3, r2
     aec:	e1a02001 	mov	r2, r1
     af0:	e1a01000 	mov	r1, r0
     af4:	e3a00008 	mov	r0, #8
     af8:	ef000000 	svc	0x00000000
     afc:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     b00:	e12fff1e 	bx	lr

00000b04 <link>:
     b04:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     b08:	e1a04003 	mov	r4, r3
     b0c:	e1a03002 	mov	r3, r2
     b10:	e1a02001 	mov	r2, r1
     b14:	e1a01000 	mov	r1, r0
     b18:	e3a00013 	mov	r0, #19
     b1c:	ef000000 	svc	0x00000000
     b20:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     b24:	e12fff1e 	bx	lr

00000b28 <mkdir>:
     b28:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     b2c:	e1a04003 	mov	r4, r3
     b30:	e1a03002 	mov	r3, r2
     b34:	e1a02001 	mov	r2, r1
     b38:	e1a01000 	mov	r1, r0
     b3c:	e3a00014 	mov	r0, #20
     b40:	ef000000 	svc	0x00000000
     b44:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     b48:	e12fff1e 	bx	lr

00000b4c <chdir>:
     b4c:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     b50:	e1a04003 	mov	r4, r3
     b54:	e1a03002 	mov	r3, r2
     b58:	e1a02001 	mov	r2, r1
     b5c:	e1a01000 	mov	r1, r0
     b60:	e3a00009 	mov	r0, #9
     b64:	ef000000 	svc	0x00000000
     b68:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     b6c:	e12fff1e 	bx	lr

00000b70 <dup>:
     b70:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     b74:	e1a04003 	mov	r4, r3
     b78:	e1a03002 	mov	r3, r2
     b7c:	e1a02001 	mov	r2, r1
     b80:	e1a01000 	mov	r1, r0
     b84:	e3a0000a 	mov	r0, #10
     b88:	ef000000 	svc	0x00000000
     b8c:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     b90:	e12fff1e 	bx	lr

00000b94 <getpid>:
     b94:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     b98:	e1a04003 	mov	r4, r3
     b9c:	e1a03002 	mov	r3, r2
     ba0:	e1a02001 	mov	r2, r1
     ba4:	e1a01000 	mov	r1, r0
     ba8:	e3a0000b 	mov	r0, #11
     bac:	ef000000 	svc	0x00000000
     bb0:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     bb4:	e12fff1e 	bx	lr

00000bb8 <sbrk>:
     bb8:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     bbc:	e1a04003 	mov	r4, r3
     bc0:	e1a03002 	mov	r3, r2
     bc4:	e1a02001 	mov	r2, r1
     bc8:	e1a01000 	mov	r1, r0
     bcc:	e3a0000c 	mov	r0, #12
     bd0:	ef000000 	svc	0x00000000
     bd4:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     bd8:	e12fff1e 	bx	lr

00000bdc <sleep>:
     bdc:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     be0:	e1a04003 	mov	r4, r3
     be4:	e1a03002 	mov	r3, r2
     be8:	e1a02001 	mov	r2, r1
     bec:	e1a01000 	mov	r1, r0
     bf0:	e3a0000d 	mov	r0, #13
     bf4:	ef000000 	svc	0x00000000
     bf8:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     bfc:	e12fff1e 	bx	lr

00000c00 <uptime>:
     c00:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     c04:	e1a04003 	mov	r4, r3
     c08:	e1a03002 	mov	r3, r2
     c0c:	e1a02001 	mov	r2, r1
     c10:	e1a01000 	mov	r1, r0
     c14:	e3a0000e 	mov	r0, #14
     c18:	ef000000 	svc	0x00000000
     c1c:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     c20:	e12fff1e 	bx	lr

00000c24 <disproc>:
     c24:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
     c28:	e1a04003 	mov	r4, r3
     c2c:	e1a03002 	mov	r3, r2
     c30:	e1a02001 	mov	r2, r1
     c34:	e1a01000 	mov	r1, r0
     c38:	e3a00016 	mov	r0, #22
     c3c:	ef000000 	svc	0x00000000
     c40:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
     c44:	e12fff1e 	bx	lr

00000c48 <putc>:
     c48:	e92d4800 	push	{fp, lr}
     c4c:	e28db004 	add	fp, sp, #4
     c50:	e24dd008 	sub	sp, sp, #8
     c54:	e50b0008 	str	r0, [fp, #-8]
     c58:	e1a03001 	mov	r3, r1
     c5c:	e54b3009 	strb	r3, [fp, #-9]
     c60:	e24b3009 	sub	r3, fp, #9
     c64:	e3a02001 	mov	r2, #1
     c68:	e1a01003 	mov	r1, r3
     c6c:	e51b0008 	ldr	r0, [fp, #-8]
     c70:	ebffff5b 	bl	9e4 <write>
     c74:	e1a00000 	nop			; (mov r0, r0)
     c78:	e24bd004 	sub	sp, fp, #4
     c7c:	e8bd8800 	pop	{fp, pc}

00000c80 <printint>:
     c80:	e92d4800 	push	{fp, lr}
     c84:	e28db004 	add	fp, sp, #4
     c88:	e24dd030 	sub	sp, sp, #48	; 0x30
     c8c:	e50b0028 	str	r0, [fp, #-40]	; 0xffffffd8
     c90:	e50b102c 	str	r1, [fp, #-44]	; 0xffffffd4
     c94:	e50b2030 	str	r2, [fp, #-48]	; 0xffffffd0
     c98:	e50b3034 	str	r3, [fp, #-52]	; 0xffffffcc
     c9c:	e3a03000 	mov	r3, #0
     ca0:	e50b300c 	str	r3, [fp, #-12]
     ca4:	e51b3034 	ldr	r3, [fp, #-52]	; 0xffffffcc
     ca8:	e3530000 	cmp	r3, #0
     cac:	0a000008 	beq	cd4 <printint+0x54>
     cb0:	e51b302c 	ldr	r3, [fp, #-44]	; 0xffffffd4
     cb4:	e3530000 	cmp	r3, #0
     cb8:	aa000005 	bge	cd4 <printint+0x54>
     cbc:	e3a03001 	mov	r3, #1
     cc0:	e50b300c 	str	r3, [fp, #-12]
     cc4:	e51b302c 	ldr	r3, [fp, #-44]	; 0xffffffd4
     cc8:	e2633000 	rsb	r3, r3, #0
     ccc:	e50b3010 	str	r3, [fp, #-16]
     cd0:	ea000001 	b	cdc <printint+0x5c>
     cd4:	e51b302c 	ldr	r3, [fp, #-44]	; 0xffffffd4
     cd8:	e50b3010 	str	r3, [fp, #-16]
     cdc:	e3a03000 	mov	r3, #0
     ce0:	e50b3008 	str	r3, [fp, #-8]
     ce4:	e51b2030 	ldr	r2, [fp, #-48]	; 0xffffffd0
     ce8:	e51b3010 	ldr	r3, [fp, #-16]
     cec:	e1a01002 	mov	r1, r2
     cf0:	e1a00003 	mov	r0, r3
     cf4:	eb0001d5 	bl	1450 <__aeabi_uidivmod>
     cf8:	e1a03001 	mov	r3, r1
     cfc:	e1a01003 	mov	r1, r3
     d00:	e51b3008 	ldr	r3, [fp, #-8]
     d04:	e2832001 	add	r2, r3, #1
     d08:	e50b2008 	str	r2, [fp, #-8]
     d0c:	e59f20a0 	ldr	r2, [pc, #160]	; db4 <printint+0x134>
     d10:	e7d22001 	ldrb	r2, [r2, r1]
     d14:	e2433004 	sub	r3, r3, #4
     d18:	e083300b 	add	r3, r3, fp
     d1c:	e543201c 	strb	r2, [r3, #-28]	; 0xffffffe4
     d20:	e51b3030 	ldr	r3, [fp, #-48]	; 0xffffffd0
     d24:	e1a01003 	mov	r1, r3
     d28:	e51b0010 	ldr	r0, [fp, #-16]
     d2c:	eb00018a 	bl	135c <__udivsi3>
     d30:	e1a03000 	mov	r3, r0
     d34:	e50b3010 	str	r3, [fp, #-16]
     d38:	e51b3010 	ldr	r3, [fp, #-16]
     d3c:	e3530000 	cmp	r3, #0
     d40:	1affffe7 	bne	ce4 <printint+0x64>
     d44:	e51b300c 	ldr	r3, [fp, #-12]
     d48:	e3530000 	cmp	r3, #0
     d4c:	0a00000e 	beq	d8c <printint+0x10c>
     d50:	e51b3008 	ldr	r3, [fp, #-8]
     d54:	e2832001 	add	r2, r3, #1
     d58:	e50b2008 	str	r2, [fp, #-8]
     d5c:	e2433004 	sub	r3, r3, #4
     d60:	e083300b 	add	r3, r3, fp
     d64:	e3a0202d 	mov	r2, #45	; 0x2d
     d68:	e543201c 	strb	r2, [r3, #-28]	; 0xffffffe4
     d6c:	ea000006 	b	d8c <printint+0x10c>
     d70:	e24b2020 	sub	r2, fp, #32
     d74:	e51b3008 	ldr	r3, [fp, #-8]
     d78:	e0823003 	add	r3, r2, r3
     d7c:	e5d33000 	ldrb	r3, [r3]
     d80:	e1a01003 	mov	r1, r3
     d84:	e51b0028 	ldr	r0, [fp, #-40]	; 0xffffffd8
     d88:	ebffffae 	bl	c48 <putc>
     d8c:	e51b3008 	ldr	r3, [fp, #-8]
     d90:	e2433001 	sub	r3, r3, #1
     d94:	e50b3008 	str	r3, [fp, #-8]
     d98:	e51b3008 	ldr	r3, [fp, #-8]
     d9c:	e3530000 	cmp	r3, #0
     da0:	aafffff2 	bge	d70 <printint+0xf0>
     da4:	e1a00000 	nop			; (mov r0, r0)
     da8:	e1a00000 	nop			; (mov r0, r0)
     dac:	e24bd004 	sub	sp, fp, #4
     db0:	e8bd8800 	pop	{fp, pc}
     db4:	000014b4 	.word	0x000014b4

00000db8 <printf>:
     db8:	e92d000e 	push	{r1, r2, r3}
     dbc:	e92d4800 	push	{fp, lr}
     dc0:	e28db004 	add	fp, sp, #4
     dc4:	e24dd024 	sub	sp, sp, #36	; 0x24
     dc8:	e50b0024 	str	r0, [fp, #-36]	; 0xffffffdc
     dcc:	e3a03000 	mov	r3, #0
     dd0:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
     dd4:	e28b3008 	add	r3, fp, #8
     dd8:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
     ddc:	e3a03000 	mov	r3, #0
     de0:	e50b3010 	str	r3, [fp, #-16]
     de4:	ea000074 	b	fbc <printf+0x204>
     de8:	e59b2004 	ldr	r2, [fp, #4]
     dec:	e51b3010 	ldr	r3, [fp, #-16]
     df0:	e0823003 	add	r3, r2, r3
     df4:	e5d33000 	ldrb	r3, [r3]
     df8:	e50b301c 	str	r3, [fp, #-28]	; 0xffffffe4
     dfc:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
     e00:	e3530000 	cmp	r3, #0
     e04:	1a00000b 	bne	e38 <printf+0x80>
     e08:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     e0c:	e3530025 	cmp	r3, #37	; 0x25
     e10:	1a000002 	bne	e20 <printf+0x68>
     e14:	e3a03025 	mov	r3, #37	; 0x25
     e18:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
     e1c:	ea000063 	b	fb0 <printf+0x1f8>
     e20:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     e24:	e6ef3073 	uxtb	r3, r3
     e28:	e1a01003 	mov	r1, r3
     e2c:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     e30:	ebffff84 	bl	c48 <putc>
     e34:	ea00005d 	b	fb0 <printf+0x1f8>
     e38:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
     e3c:	e3530025 	cmp	r3, #37	; 0x25
     e40:	1a00005a 	bne	fb0 <printf+0x1f8>
     e44:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     e48:	e3530064 	cmp	r3, #100	; 0x64
     e4c:	1a00000a 	bne	e7c <printf+0xc4>
     e50:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     e54:	e5933000 	ldr	r3, [r3]
     e58:	e1a01003 	mov	r1, r3
     e5c:	e3a03001 	mov	r3, #1
     e60:	e3a0200a 	mov	r2, #10
     e64:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     e68:	ebffff84 	bl	c80 <printint>
     e6c:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     e70:	e2833004 	add	r3, r3, #4
     e74:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
     e78:	ea00004a 	b	fa8 <printf+0x1f0>
     e7c:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     e80:	e3530078 	cmp	r3, #120	; 0x78
     e84:	0a000002 	beq	e94 <printf+0xdc>
     e88:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     e8c:	e3530070 	cmp	r3, #112	; 0x70
     e90:	1a00000a 	bne	ec0 <printf+0x108>
     e94:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     e98:	e5933000 	ldr	r3, [r3]
     e9c:	e1a01003 	mov	r1, r3
     ea0:	e3a03000 	mov	r3, #0
     ea4:	e3a02010 	mov	r2, #16
     ea8:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     eac:	ebffff73 	bl	c80 <printint>
     eb0:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     eb4:	e2833004 	add	r3, r3, #4
     eb8:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
     ebc:	ea000039 	b	fa8 <printf+0x1f0>
     ec0:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     ec4:	e3530073 	cmp	r3, #115	; 0x73
     ec8:	1a000018 	bne	f30 <printf+0x178>
     ecc:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     ed0:	e5933000 	ldr	r3, [r3]
     ed4:	e50b300c 	str	r3, [fp, #-12]
     ed8:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     edc:	e2833004 	add	r3, r3, #4
     ee0:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
     ee4:	e51b300c 	ldr	r3, [fp, #-12]
     ee8:	e3530000 	cmp	r3, #0
     eec:	1a00000a 	bne	f1c <printf+0x164>
     ef0:	e59f30f4 	ldr	r3, [pc, #244]	; fec <printf+0x234>
     ef4:	e50b300c 	str	r3, [fp, #-12]
     ef8:	ea000007 	b	f1c <printf+0x164>
     efc:	e51b300c 	ldr	r3, [fp, #-12]
     f00:	e5d33000 	ldrb	r3, [r3]
     f04:	e1a01003 	mov	r1, r3
     f08:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     f0c:	ebffff4d 	bl	c48 <putc>
     f10:	e51b300c 	ldr	r3, [fp, #-12]
     f14:	e2833001 	add	r3, r3, #1
     f18:	e50b300c 	str	r3, [fp, #-12]
     f1c:	e51b300c 	ldr	r3, [fp, #-12]
     f20:	e5d33000 	ldrb	r3, [r3]
     f24:	e3530000 	cmp	r3, #0
     f28:	1afffff3 	bne	efc <printf+0x144>
     f2c:	ea00001d 	b	fa8 <printf+0x1f0>
     f30:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     f34:	e3530063 	cmp	r3, #99	; 0x63
     f38:	1a000009 	bne	f64 <printf+0x1ac>
     f3c:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     f40:	e5933000 	ldr	r3, [r3]
     f44:	e6ef3073 	uxtb	r3, r3
     f48:	e1a01003 	mov	r1, r3
     f4c:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     f50:	ebffff3c 	bl	c48 <putc>
     f54:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     f58:	e2833004 	add	r3, r3, #4
     f5c:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
     f60:	ea000010 	b	fa8 <printf+0x1f0>
     f64:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     f68:	e3530025 	cmp	r3, #37	; 0x25
     f6c:	1a000005 	bne	f88 <printf+0x1d0>
     f70:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     f74:	e6ef3073 	uxtb	r3, r3
     f78:	e1a01003 	mov	r1, r3
     f7c:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     f80:	ebffff30 	bl	c48 <putc>
     f84:	ea000007 	b	fa8 <printf+0x1f0>
     f88:	e3a01025 	mov	r1, #37	; 0x25
     f8c:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     f90:	ebffff2c 	bl	c48 <putc>
     f94:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     f98:	e6ef3073 	uxtb	r3, r3
     f9c:	e1a01003 	mov	r1, r3
     fa0:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
     fa4:	ebffff27 	bl	c48 <putc>
     fa8:	e3a03000 	mov	r3, #0
     fac:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
     fb0:	e51b3010 	ldr	r3, [fp, #-16]
     fb4:	e2833001 	add	r3, r3, #1
     fb8:	e50b3010 	str	r3, [fp, #-16]
     fbc:	e59b2004 	ldr	r2, [fp, #4]
     fc0:	e51b3010 	ldr	r3, [fp, #-16]
     fc4:	e0823003 	add	r3, r2, r3
     fc8:	e5d33000 	ldrb	r3, [r3]
     fcc:	e3530000 	cmp	r3, #0
     fd0:	1affff84 	bne	de8 <printf+0x30>
     fd4:	e1a00000 	nop			; (mov r0, r0)
     fd8:	e1a00000 	nop			; (mov r0, r0)
     fdc:	e24bd004 	sub	sp, fp, #4
     fe0:	e8bd4800 	pop	{fp, lr}
     fe4:	e28dd00c 	add	sp, sp, #12
     fe8:	e12fff1e 	bx	lr
     fec:	000014ac 	.word	0x000014ac

00000ff0 <free>:
     ff0:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
     ff4:	e28db000 	add	fp, sp, #0
     ff8:	e24dd014 	sub	sp, sp, #20
     ffc:	e50b0010 	str	r0, [fp, #-16]
    1000:	e51b3010 	ldr	r3, [fp, #-16]
    1004:	e2433008 	sub	r3, r3, #8
    1008:	e50b300c 	str	r3, [fp, #-12]
    100c:	e59f3154 	ldr	r3, [pc, #340]	; 1168 <free+0x178>
    1010:	e5933000 	ldr	r3, [r3]
    1014:	e50b3008 	str	r3, [fp, #-8]
    1018:	ea000010 	b	1060 <free+0x70>
    101c:	e51b3008 	ldr	r3, [fp, #-8]
    1020:	e5933000 	ldr	r3, [r3]
    1024:	e51b2008 	ldr	r2, [fp, #-8]
    1028:	e1520003 	cmp	r2, r3
    102c:	3a000008 	bcc	1054 <free+0x64>
    1030:	e51b200c 	ldr	r2, [fp, #-12]
    1034:	e51b3008 	ldr	r3, [fp, #-8]
    1038:	e1520003 	cmp	r2, r3
    103c:	8a000010 	bhi	1084 <free+0x94>
    1040:	e51b3008 	ldr	r3, [fp, #-8]
    1044:	e5933000 	ldr	r3, [r3]
    1048:	e51b200c 	ldr	r2, [fp, #-12]
    104c:	e1520003 	cmp	r2, r3
    1050:	3a00000b 	bcc	1084 <free+0x94>
    1054:	e51b3008 	ldr	r3, [fp, #-8]
    1058:	e5933000 	ldr	r3, [r3]
    105c:	e50b3008 	str	r3, [fp, #-8]
    1060:	e51b200c 	ldr	r2, [fp, #-12]
    1064:	e51b3008 	ldr	r3, [fp, #-8]
    1068:	e1520003 	cmp	r2, r3
    106c:	9affffea 	bls	101c <free+0x2c>
    1070:	e51b3008 	ldr	r3, [fp, #-8]
    1074:	e5933000 	ldr	r3, [r3]
    1078:	e51b200c 	ldr	r2, [fp, #-12]
    107c:	e1520003 	cmp	r2, r3
    1080:	2affffe5 	bcs	101c <free+0x2c>
    1084:	e51b300c 	ldr	r3, [fp, #-12]
    1088:	e5933004 	ldr	r3, [r3, #4]
    108c:	e1a03183 	lsl	r3, r3, #3
    1090:	e51b200c 	ldr	r2, [fp, #-12]
    1094:	e0822003 	add	r2, r2, r3
    1098:	e51b3008 	ldr	r3, [fp, #-8]
    109c:	e5933000 	ldr	r3, [r3]
    10a0:	e1520003 	cmp	r2, r3
    10a4:	1a00000d 	bne	10e0 <free+0xf0>
    10a8:	e51b300c 	ldr	r3, [fp, #-12]
    10ac:	e5932004 	ldr	r2, [r3, #4]
    10b0:	e51b3008 	ldr	r3, [fp, #-8]
    10b4:	e5933000 	ldr	r3, [r3]
    10b8:	e5933004 	ldr	r3, [r3, #4]
    10bc:	e0822003 	add	r2, r2, r3
    10c0:	e51b300c 	ldr	r3, [fp, #-12]
    10c4:	e5832004 	str	r2, [r3, #4]
    10c8:	e51b3008 	ldr	r3, [fp, #-8]
    10cc:	e5933000 	ldr	r3, [r3]
    10d0:	e5932000 	ldr	r2, [r3]
    10d4:	e51b300c 	ldr	r3, [fp, #-12]
    10d8:	e5832000 	str	r2, [r3]
    10dc:	ea000003 	b	10f0 <free+0x100>
    10e0:	e51b3008 	ldr	r3, [fp, #-8]
    10e4:	e5932000 	ldr	r2, [r3]
    10e8:	e51b300c 	ldr	r3, [fp, #-12]
    10ec:	e5832000 	str	r2, [r3]
    10f0:	e51b3008 	ldr	r3, [fp, #-8]
    10f4:	e5933004 	ldr	r3, [r3, #4]
    10f8:	e1a03183 	lsl	r3, r3, #3
    10fc:	e51b2008 	ldr	r2, [fp, #-8]
    1100:	e0823003 	add	r3, r2, r3
    1104:	e51b200c 	ldr	r2, [fp, #-12]
    1108:	e1520003 	cmp	r2, r3
    110c:	1a00000b 	bne	1140 <free+0x150>
    1110:	e51b3008 	ldr	r3, [fp, #-8]
    1114:	e5932004 	ldr	r2, [r3, #4]
    1118:	e51b300c 	ldr	r3, [fp, #-12]
    111c:	e5933004 	ldr	r3, [r3, #4]
    1120:	e0822003 	add	r2, r2, r3
    1124:	e51b3008 	ldr	r3, [fp, #-8]
    1128:	e5832004 	str	r2, [r3, #4]
    112c:	e51b300c 	ldr	r3, [fp, #-12]
    1130:	e5932000 	ldr	r2, [r3]
    1134:	e51b3008 	ldr	r3, [fp, #-8]
    1138:	e5832000 	str	r2, [r3]
    113c:	ea000002 	b	114c <free+0x15c>
    1140:	e51b3008 	ldr	r3, [fp, #-8]
    1144:	e51b200c 	ldr	r2, [fp, #-12]
    1148:	e5832000 	str	r2, [r3]
    114c:	e59f2014 	ldr	r2, [pc, #20]	; 1168 <free+0x178>
    1150:	e51b3008 	ldr	r3, [fp, #-8]
    1154:	e5823000 	str	r3, [r2]
    1158:	e1a00000 	nop			; (mov r0, r0)
    115c:	e28bd000 	add	sp, fp, #0
    1160:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
    1164:	e12fff1e 	bx	lr
    1168:	000018d0 	.word	0x000018d0

0000116c <morecore>:
    116c:	e92d4800 	push	{fp, lr}
    1170:	e28db004 	add	fp, sp, #4
    1174:	e24dd010 	sub	sp, sp, #16
    1178:	e50b0010 	str	r0, [fp, #-16]
    117c:	e51b3010 	ldr	r3, [fp, #-16]
    1180:	e3530a01 	cmp	r3, #4096	; 0x1000
    1184:	2a000001 	bcs	1190 <morecore+0x24>
    1188:	e3a03a01 	mov	r3, #4096	; 0x1000
    118c:	e50b3010 	str	r3, [fp, #-16]
    1190:	e51b3010 	ldr	r3, [fp, #-16]
    1194:	e1a03183 	lsl	r3, r3, #3
    1198:	e1a00003 	mov	r0, r3
    119c:	ebfffe85 	bl	bb8 <sbrk>
    11a0:	e50b0008 	str	r0, [fp, #-8]
    11a4:	e51b3008 	ldr	r3, [fp, #-8]
    11a8:	e3730001 	cmn	r3, #1
    11ac:	1a000001 	bne	11b8 <morecore+0x4c>
    11b0:	e3a03000 	mov	r3, #0
    11b4:	ea00000a 	b	11e4 <morecore+0x78>
    11b8:	e51b3008 	ldr	r3, [fp, #-8]
    11bc:	e50b300c 	str	r3, [fp, #-12]
    11c0:	e51b300c 	ldr	r3, [fp, #-12]
    11c4:	e51b2010 	ldr	r2, [fp, #-16]
    11c8:	e5832004 	str	r2, [r3, #4]
    11cc:	e51b300c 	ldr	r3, [fp, #-12]
    11d0:	e2833008 	add	r3, r3, #8
    11d4:	e1a00003 	mov	r0, r3
    11d8:	ebffff84 	bl	ff0 <free>
    11dc:	e59f300c 	ldr	r3, [pc, #12]	; 11f0 <morecore+0x84>
    11e0:	e5933000 	ldr	r3, [r3]
    11e4:	e1a00003 	mov	r0, r3
    11e8:	e24bd004 	sub	sp, fp, #4
    11ec:	e8bd8800 	pop	{fp, pc}
    11f0:	000018d0 	.word	0x000018d0

000011f4 <malloc>:
    11f4:	e92d4800 	push	{fp, lr}
    11f8:	e28db004 	add	fp, sp, #4
    11fc:	e24dd018 	sub	sp, sp, #24
    1200:	e50b0018 	str	r0, [fp, #-24]	; 0xffffffe8
    1204:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
    1208:	e2833007 	add	r3, r3, #7
    120c:	e1a031a3 	lsr	r3, r3, #3
    1210:	e2833001 	add	r3, r3, #1
    1214:	e50b3010 	str	r3, [fp, #-16]
    1218:	e59f3134 	ldr	r3, [pc, #308]	; 1354 <malloc+0x160>
    121c:	e5933000 	ldr	r3, [r3]
    1220:	e50b300c 	str	r3, [fp, #-12]
    1224:	e51b300c 	ldr	r3, [fp, #-12]
    1228:	e3530000 	cmp	r3, #0
    122c:	1a00000b 	bne	1260 <malloc+0x6c>
    1230:	e59f3120 	ldr	r3, [pc, #288]	; 1358 <malloc+0x164>
    1234:	e50b300c 	str	r3, [fp, #-12]
    1238:	e59f2114 	ldr	r2, [pc, #276]	; 1354 <malloc+0x160>
    123c:	e51b300c 	ldr	r3, [fp, #-12]
    1240:	e5823000 	str	r3, [r2]
    1244:	e59f3108 	ldr	r3, [pc, #264]	; 1354 <malloc+0x160>
    1248:	e5933000 	ldr	r3, [r3]
    124c:	e59f2104 	ldr	r2, [pc, #260]	; 1358 <malloc+0x164>
    1250:	e5823000 	str	r3, [r2]
    1254:	e59f30fc 	ldr	r3, [pc, #252]	; 1358 <malloc+0x164>
    1258:	e3a02000 	mov	r2, #0
    125c:	e5832004 	str	r2, [r3, #4]
    1260:	e51b300c 	ldr	r3, [fp, #-12]
    1264:	e5933000 	ldr	r3, [r3]
    1268:	e50b3008 	str	r3, [fp, #-8]
    126c:	e51b3008 	ldr	r3, [fp, #-8]
    1270:	e5933004 	ldr	r3, [r3, #4]
    1274:	e51b2010 	ldr	r2, [fp, #-16]
    1278:	e1520003 	cmp	r2, r3
    127c:	8a00001e 	bhi	12fc <malloc+0x108>
    1280:	e51b3008 	ldr	r3, [fp, #-8]
    1284:	e5933004 	ldr	r3, [r3, #4]
    1288:	e51b2010 	ldr	r2, [fp, #-16]
    128c:	e1520003 	cmp	r2, r3
    1290:	1a000004 	bne	12a8 <malloc+0xb4>
    1294:	e51b3008 	ldr	r3, [fp, #-8]
    1298:	e5932000 	ldr	r2, [r3]
    129c:	e51b300c 	ldr	r3, [fp, #-12]
    12a0:	e5832000 	str	r2, [r3]
    12a4:	ea00000e 	b	12e4 <malloc+0xf0>
    12a8:	e51b3008 	ldr	r3, [fp, #-8]
    12ac:	e5932004 	ldr	r2, [r3, #4]
    12b0:	e51b3010 	ldr	r3, [fp, #-16]
    12b4:	e0422003 	sub	r2, r2, r3
    12b8:	e51b3008 	ldr	r3, [fp, #-8]
    12bc:	e5832004 	str	r2, [r3, #4]
    12c0:	e51b3008 	ldr	r3, [fp, #-8]
    12c4:	e5933004 	ldr	r3, [r3, #4]
    12c8:	e1a03183 	lsl	r3, r3, #3
    12cc:	e51b2008 	ldr	r2, [fp, #-8]
    12d0:	e0823003 	add	r3, r2, r3
    12d4:	e50b3008 	str	r3, [fp, #-8]
    12d8:	e51b3008 	ldr	r3, [fp, #-8]
    12dc:	e51b2010 	ldr	r2, [fp, #-16]
    12e0:	e5832004 	str	r2, [r3, #4]
    12e4:	e59f2068 	ldr	r2, [pc, #104]	; 1354 <malloc+0x160>
    12e8:	e51b300c 	ldr	r3, [fp, #-12]
    12ec:	e5823000 	str	r3, [r2]
    12f0:	e51b3008 	ldr	r3, [fp, #-8]
    12f4:	e2833008 	add	r3, r3, #8
    12f8:	ea000012 	b	1348 <malloc+0x154>
    12fc:	e59f3050 	ldr	r3, [pc, #80]	; 1354 <malloc+0x160>
    1300:	e5933000 	ldr	r3, [r3]
    1304:	e51b2008 	ldr	r2, [fp, #-8]
    1308:	e1520003 	cmp	r2, r3
    130c:	1a000007 	bne	1330 <malloc+0x13c>
    1310:	e51b0010 	ldr	r0, [fp, #-16]
    1314:	ebffff94 	bl	116c <morecore>
    1318:	e50b0008 	str	r0, [fp, #-8]
    131c:	e51b3008 	ldr	r3, [fp, #-8]
    1320:	e3530000 	cmp	r3, #0
    1324:	1a000001 	bne	1330 <malloc+0x13c>
    1328:	e3a03000 	mov	r3, #0
    132c:	ea000005 	b	1348 <malloc+0x154>
    1330:	e51b3008 	ldr	r3, [fp, #-8]
    1334:	e50b300c 	str	r3, [fp, #-12]
    1338:	e51b3008 	ldr	r3, [fp, #-8]
    133c:	e5933000 	ldr	r3, [r3]
    1340:	e50b3008 	str	r3, [fp, #-8]
    1344:	eaffffc8 	b	126c <malloc+0x78>
    1348:	e1a00003 	mov	r0, r3
    134c:	e24bd004 	sub	sp, fp, #4
    1350:	e8bd8800 	pop	{fp, pc}
    1354:	000018d0 	.word	0x000018d0
    1358:	000018c8 	.word	0x000018c8

0000135c <__udivsi3>:
    135c:	e2512001 	subs	r2, r1, #1
    1360:	012fff1e 	bxeq	lr
    1364:	3a000036 	bcc	1444 <__udivsi3+0xe8>
    1368:	e1500001 	cmp	r0, r1
    136c:	9a000022 	bls	13fc <__udivsi3+0xa0>
    1370:	e1110002 	tst	r1, r2
    1374:	0a000023 	beq	1408 <__udivsi3+0xac>
    1378:	e311020e 	tst	r1, #-536870912	; 0xe0000000
    137c:	01a01181 	lsleq	r1, r1, #3
    1380:	03a03008 	moveq	r3, #8
    1384:	13a03001 	movne	r3, #1
    1388:	e3510201 	cmp	r1, #268435456	; 0x10000000
    138c:	31510000 	cmpcc	r1, r0
    1390:	31a01201 	lslcc	r1, r1, #4
    1394:	31a03203 	lslcc	r3, r3, #4
    1398:	3afffffa 	bcc	1388 <__udivsi3+0x2c>
    139c:	e3510102 	cmp	r1, #-2147483648	; 0x80000000
    13a0:	31510000 	cmpcc	r1, r0
    13a4:	31a01081 	lslcc	r1, r1, #1
    13a8:	31a03083 	lslcc	r3, r3, #1
    13ac:	3afffffa 	bcc	139c <__udivsi3+0x40>
    13b0:	e3a02000 	mov	r2, #0
    13b4:	e1500001 	cmp	r0, r1
    13b8:	20400001 	subcs	r0, r0, r1
    13bc:	21822003 	orrcs	r2, r2, r3
    13c0:	e15000a1 	cmp	r0, r1, lsr #1
    13c4:	204000a1 	subcs	r0, r0, r1, lsr #1
    13c8:	218220a3 	orrcs	r2, r2, r3, lsr #1
    13cc:	e1500121 	cmp	r0, r1, lsr #2
    13d0:	20400121 	subcs	r0, r0, r1, lsr #2
    13d4:	21822123 	orrcs	r2, r2, r3, lsr #2
    13d8:	e15001a1 	cmp	r0, r1, lsr #3
    13dc:	204001a1 	subcs	r0, r0, r1, lsr #3
    13e0:	218221a3 	orrcs	r2, r2, r3, lsr #3
    13e4:	e3500000 	cmp	r0, #0
    13e8:	11b03223 	lsrsne	r3, r3, #4
    13ec:	11a01221 	lsrne	r1, r1, #4
    13f0:	1affffef 	bne	13b4 <__udivsi3+0x58>
    13f4:	e1a00002 	mov	r0, r2
    13f8:	e12fff1e 	bx	lr
    13fc:	03a00001 	moveq	r0, #1
    1400:	13a00000 	movne	r0, #0
    1404:	e12fff1e 	bx	lr
    1408:	e3510801 	cmp	r1, #65536	; 0x10000
    140c:	21a01821 	lsrcs	r1, r1, #16
    1410:	23a02010 	movcs	r2, #16
    1414:	33a02000 	movcc	r2, #0
    1418:	e3510c01 	cmp	r1, #256	; 0x100
    141c:	21a01421 	lsrcs	r1, r1, #8
    1420:	22822008 	addcs	r2, r2, #8
    1424:	e3510010 	cmp	r1, #16
    1428:	21a01221 	lsrcs	r1, r1, #4
    142c:	22822004 	addcs	r2, r2, #4
    1430:	e3510004 	cmp	r1, #4
    1434:	82822003 	addhi	r2, r2, #3
    1438:	908220a1 	addls	r2, r2, r1, lsr #1
    143c:	e1a00230 	lsr	r0, r0, r2
    1440:	e12fff1e 	bx	lr
    1444:	e3500000 	cmp	r0, #0
    1448:	13e00000 	mvnne	r0, #0
    144c:	ea000007 	b	1470 <__aeabi_idiv0>

00001450 <__aeabi_uidivmod>:
    1450:	e3510000 	cmp	r1, #0
    1454:	0afffffa 	beq	1444 <__udivsi3+0xe8>
    1458:	e92d4003 	push	{r0, r1, lr}
    145c:	ebffffbe 	bl	135c <__udivsi3>
    1460:	e8bd4006 	pop	{r1, r2, lr}
    1464:	e0030092 	mul	r3, r2, r0
    1468:	e0411003 	sub	r1, r1, r3
    146c:	e12fff1e 	bx	lr

00001470 <__aeabi_idiv0>:
    1470:	e12fff1e 	bx	lr
