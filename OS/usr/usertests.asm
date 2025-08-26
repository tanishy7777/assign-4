
_usertests:     file format elf32-littlearm


Disassembly of section .text:

00000000 <opentest>:
       0:	e92d4800 	push	{fp, lr}
       4:	e28db004 	add	fp, sp, #4
       8:	e24dd008 	sub	sp, sp, #8
       c:	e59f309c 	ldr	r3, [pc, #156]	; b0 <opentest+0xb0>
      10:	e5933000 	ldr	r3, [r3]
      14:	e59f1098 	ldr	r1, [pc, #152]	; b4 <opentest+0xb4>
      18:	e1a00003 	mov	r0, r3
      1c:	eb00126f 	bl	49e0 <printf>
      20:	e3a01000 	mov	r1, #0
      24:	e59f008c 	ldr	r0, [pc, #140]	; b8 <opentest+0xb8>
      28:	eb00119b 	bl	469c <open>
      2c:	e50b0008 	str	r0, [fp, #-8]
      30:	e51b3008 	ldr	r3, [fp, #-8]
      34:	e3530000 	cmp	r3, #0
      38:	aa000005 	bge	54 <opentest+0x54>
      3c:	e59f306c 	ldr	r3, [pc, #108]	; b0 <opentest+0xb0>
      40:	e5933000 	ldr	r3, [r3]
      44:	e59f1070 	ldr	r1, [pc, #112]	; bc <opentest+0xbc>
      48:	e1a00003 	mov	r0, r3
      4c:	eb001263 	bl	49e0 <printf>
      50:	eb001149 	bl	457c <exit>
      54:	e51b0008 	ldr	r0, [fp, #-8]
      58:	eb001174 	bl	4630 <close>
      5c:	e3a01000 	mov	r1, #0
      60:	e59f0058 	ldr	r0, [pc, #88]	; c0 <opentest+0xc0>
      64:	eb00118c 	bl	469c <open>
      68:	e50b0008 	str	r0, [fp, #-8]
      6c:	e51b3008 	ldr	r3, [fp, #-8]
      70:	e3530000 	cmp	r3, #0
      74:	ba000005 	blt	90 <opentest+0x90>
      78:	e59f3030 	ldr	r3, [pc, #48]	; b0 <opentest+0xb0>
      7c:	e5933000 	ldr	r3, [r3]
      80:	e59f103c 	ldr	r1, [pc, #60]	; c4 <opentest+0xc4>
      84:	e1a00003 	mov	r0, r3
      88:	eb001254 	bl	49e0 <printf>
      8c:	eb00113a 	bl	457c <exit>
      90:	e59f3018 	ldr	r3, [pc, #24]	; b0 <opentest+0xb0>
      94:	e5933000 	ldr	r3, [r3]
      98:	e59f1028 	ldr	r1, [pc, #40]	; c8 <opentest+0xc8>
      9c:	e1a00003 	mov	r0, r3
      a0:	eb00124e 	bl	49e0 <printf>
      a4:	e1a00000 	nop			; (mov r0, r0)
      a8:	e24bd004 	sub	sp, fp, #4
      ac:	e8bd8800 	pop	{fp, pc}
      b0:	000068e8 	.word	0x000068e8
      b4:	000050b8 	.word	0x000050b8
      b8:	0000509c 	.word	0x0000509c
      bc:	000050c4 	.word	0x000050c4
      c0:	000050d8 	.word	0x000050d8
      c4:	000050e8 	.word	0x000050e8
      c8:	00005108 	.word	0x00005108

000000cc <writetest>:
      cc:	e92d4800 	push	{fp, lr}
      d0:	e28db004 	add	fp, sp, #4
      d4:	e24dd008 	sub	sp, sp, #8
      d8:	e59f31f4 	ldr	r3, [pc, #500]	; 2d4 <writetest+0x208>
      dc:	e5933000 	ldr	r3, [r3]
      e0:	e59f11f0 	ldr	r1, [pc, #496]	; 2d8 <writetest+0x20c>
      e4:	e1a00003 	mov	r0, r3
      e8:	eb00123c 	bl	49e0 <printf>
      ec:	e59f11e8 	ldr	r1, [pc, #488]	; 2dc <writetest+0x210>
      f0:	e59f01e8 	ldr	r0, [pc, #488]	; 2e0 <writetest+0x214>
      f4:	eb001168 	bl	469c <open>
      f8:	e50b000c 	str	r0, [fp, #-12]
      fc:	e51b300c 	ldr	r3, [fp, #-12]
     100:	e3530000 	cmp	r3, #0
     104:	ba000007 	blt	128 <writetest+0x5c>
     108:	e59f31c4 	ldr	r3, [pc, #452]	; 2d4 <writetest+0x208>
     10c:	e5933000 	ldr	r3, [r3]
     110:	e59f11cc 	ldr	r1, [pc, #460]	; 2e4 <writetest+0x218>
     114:	e1a00003 	mov	r0, r3
     118:	eb001230 	bl	49e0 <printf>
     11c:	e3a03000 	mov	r3, #0
     120:	e50b3008 	str	r3, [fp, #-8]
     124:	ea000024 	b	1bc <writetest+0xf0>
     128:	e59f31a4 	ldr	r3, [pc, #420]	; 2d4 <writetest+0x208>
     12c:	e5933000 	ldr	r3, [r3]
     130:	e59f11b0 	ldr	r1, [pc, #432]	; 2e8 <writetest+0x21c>
     134:	e1a00003 	mov	r0, r3
     138:	eb001228 	bl	49e0 <printf>
     13c:	eb00110e 	bl	457c <exit>
     140:	e3a0200a 	mov	r2, #10
     144:	e59f11a0 	ldr	r1, [pc, #416]	; 2ec <writetest+0x220>
     148:	e51b000c 	ldr	r0, [fp, #-12]
     14c:	eb00112e 	bl	460c <write>
     150:	e1a03000 	mov	r3, r0
     154:	e353000a 	cmp	r3, #10
     158:	0a000006 	beq	178 <writetest+0xac>
     15c:	e59f3170 	ldr	r3, [pc, #368]	; 2d4 <writetest+0x208>
     160:	e5933000 	ldr	r3, [r3]
     164:	e51b2008 	ldr	r2, [fp, #-8]
     168:	e59f1180 	ldr	r1, [pc, #384]	; 2f0 <writetest+0x224>
     16c:	e1a00003 	mov	r0, r3
     170:	eb00121a 	bl	49e0 <printf>
     174:	eb001100 	bl	457c <exit>
     178:	e3a0200a 	mov	r2, #10
     17c:	e59f1170 	ldr	r1, [pc, #368]	; 2f4 <writetest+0x228>
     180:	e51b000c 	ldr	r0, [fp, #-12]
     184:	eb001120 	bl	460c <write>
     188:	e1a03000 	mov	r3, r0
     18c:	e353000a 	cmp	r3, #10
     190:	0a000006 	beq	1b0 <writetest+0xe4>
     194:	e59f3138 	ldr	r3, [pc, #312]	; 2d4 <writetest+0x208>
     198:	e5933000 	ldr	r3, [r3]
     19c:	e51b2008 	ldr	r2, [fp, #-8]
     1a0:	e59f1150 	ldr	r1, [pc, #336]	; 2f8 <writetest+0x22c>
     1a4:	e1a00003 	mov	r0, r3
     1a8:	eb00120c 	bl	49e0 <printf>
     1ac:	eb0010f2 	bl	457c <exit>
     1b0:	e51b3008 	ldr	r3, [fp, #-8]
     1b4:	e2833001 	add	r3, r3, #1
     1b8:	e50b3008 	str	r3, [fp, #-8]
     1bc:	e51b3008 	ldr	r3, [fp, #-8]
     1c0:	e3530063 	cmp	r3, #99	; 0x63
     1c4:	daffffdd 	ble	140 <writetest+0x74>
     1c8:	e59f3104 	ldr	r3, [pc, #260]	; 2d4 <writetest+0x208>
     1cc:	e5933000 	ldr	r3, [r3]
     1d0:	e59f1124 	ldr	r1, [pc, #292]	; 2fc <writetest+0x230>
     1d4:	e1a00003 	mov	r0, r3
     1d8:	eb001200 	bl	49e0 <printf>
     1dc:	e51b000c 	ldr	r0, [fp, #-12]
     1e0:	eb001112 	bl	4630 <close>
     1e4:	e3a01000 	mov	r1, #0
     1e8:	e59f00f0 	ldr	r0, [pc, #240]	; 2e0 <writetest+0x214>
     1ec:	eb00112a 	bl	469c <open>
     1f0:	e50b000c 	str	r0, [fp, #-12]
     1f4:	e51b300c 	ldr	r3, [fp, #-12]
     1f8:	e3530000 	cmp	r3, #0
     1fc:	ba00000d 	blt	238 <writetest+0x16c>
     200:	e59f30cc 	ldr	r3, [pc, #204]	; 2d4 <writetest+0x208>
     204:	e5933000 	ldr	r3, [r3]
     208:	e59f10f0 	ldr	r1, [pc, #240]	; 300 <writetest+0x234>
     20c:	e1a00003 	mov	r0, r3
     210:	eb0011f2 	bl	49e0 <printf>
     214:	e3a02e7d 	mov	r2, #2000	; 0x7d0
     218:	e59f10e4 	ldr	r1, [pc, #228]	; 304 <writetest+0x238>
     21c:	e51b000c 	ldr	r0, [fp, #-12]
     220:	eb0010f0 	bl	45e8 <read>
     224:	e50b0008 	str	r0, [fp, #-8]
     228:	e51b3008 	ldr	r3, [fp, #-8]
     22c:	e3530e7d 	cmp	r3, #2000	; 0x7d0
     230:	1a000013 	bne	284 <writetest+0x1b8>
     234:	ea000005 	b	250 <writetest+0x184>
     238:	e59f3094 	ldr	r3, [pc, #148]	; 2d4 <writetest+0x208>
     23c:	e5933000 	ldr	r3, [r3]
     240:	e59f10c0 	ldr	r1, [pc, #192]	; 308 <writetest+0x23c>
     244:	e1a00003 	mov	r0, r3
     248:	eb0011e4 	bl	49e0 <printf>
     24c:	eb0010ca 	bl	457c <exit>
     250:	e59f307c 	ldr	r3, [pc, #124]	; 2d4 <writetest+0x208>
     254:	e5933000 	ldr	r3, [r3]
     258:	e59f10ac 	ldr	r1, [pc, #172]	; 30c <writetest+0x240>
     25c:	e1a00003 	mov	r0, r3
     260:	eb0011de 	bl	49e0 <printf>
     264:	e51b000c 	ldr	r0, [fp, #-12]
     268:	eb0010f0 	bl	4630 <close>
     26c:	e59f006c 	ldr	r0, [pc, #108]	; 2e0 <writetest+0x214>
     270:	eb00111b 	bl	46e4 <unlink>
     274:	e1a03000 	mov	r3, r0
     278:	e3530000 	cmp	r3, #0
     27c:	aa00000c 	bge	2b4 <writetest+0x1e8>
     280:	ea000005 	b	29c <writetest+0x1d0>
     284:	e59f3048 	ldr	r3, [pc, #72]	; 2d4 <writetest+0x208>
     288:	e5933000 	ldr	r3, [r3]
     28c:	e59f107c 	ldr	r1, [pc, #124]	; 310 <writetest+0x244>
     290:	e1a00003 	mov	r0, r3
     294:	eb0011d1 	bl	49e0 <printf>
     298:	eb0010b7 	bl	457c <exit>
     29c:	e59f3030 	ldr	r3, [pc, #48]	; 2d4 <writetest+0x208>
     2a0:	e5933000 	ldr	r3, [r3]
     2a4:	e59f1068 	ldr	r1, [pc, #104]	; 314 <writetest+0x248>
     2a8:	e1a00003 	mov	r0, r3
     2ac:	eb0011cb 	bl	49e0 <printf>
     2b0:	eb0010b1 	bl	457c <exit>
     2b4:	e59f3018 	ldr	r3, [pc, #24]	; 2d4 <writetest+0x208>
     2b8:	e5933000 	ldr	r3, [r3]
     2bc:	e59f1054 	ldr	r1, [pc, #84]	; 318 <writetest+0x24c>
     2c0:	e1a00003 	mov	r0, r3
     2c4:	eb0011c5 	bl	49e0 <printf>
     2c8:	e1a00000 	nop			; (mov r0, r0)
     2cc:	e24bd004 	sub	sp, fp, #4
     2d0:	e8bd8800 	pop	{fp, pc}
     2d4:	000068e8 	.word	0x000068e8
     2d8:	00005118 	.word	0x00005118
     2dc:	00000202 	.word	0x00000202
     2e0:	0000512c 	.word	0x0000512c
     2e4:	00005134 	.word	0x00005134
     2e8:	00005150 	.word	0x00005150
     2ec:	0000516c 	.word	0x0000516c
     2f0:	00005178 	.word	0x00005178
     2f4:	0000519c 	.word	0x0000519c
     2f8:	000051a8 	.word	0x000051a8
     2fc:	000051cc 	.word	0x000051cc
     300:	000051d8 	.word	0x000051d8
     304:	00006904 	.word	0x00006904
     308:	000051f4 	.word	0x000051f4
     30c:	00005210 	.word	0x00005210
     310:	00005224 	.word	0x00005224
     314:	00005234 	.word	0x00005234
     318:	0000524c 	.word	0x0000524c

0000031c <writetest1>:
     31c:	e92d4800 	push	{fp, lr}
     320:	e28db004 	add	fp, sp, #4
     324:	e24dd010 	sub	sp, sp, #16
     328:	e59f31f8 	ldr	r3, [pc, #504]	; 528 <writetest1+0x20c>
     32c:	e5933000 	ldr	r3, [r3]
     330:	e59f11f4 	ldr	r1, [pc, #500]	; 52c <writetest1+0x210>
     334:	e1a00003 	mov	r0, r3
     338:	eb0011a8 	bl	49e0 <printf>
     33c:	e59f11ec 	ldr	r1, [pc, #492]	; 530 <writetest1+0x214>
     340:	e59f01ec 	ldr	r0, [pc, #492]	; 534 <writetest1+0x218>
     344:	eb0010d4 	bl	469c <open>
     348:	e50b0010 	str	r0, [fp, #-16]
     34c:	e51b3010 	ldr	r3, [fp, #-16]
     350:	e3530000 	cmp	r3, #0
     354:	aa000005 	bge	370 <writetest1+0x54>
     358:	e59f31c8 	ldr	r3, [pc, #456]	; 528 <writetest1+0x20c>
     35c:	e5933000 	ldr	r3, [r3]
     360:	e59f11d0 	ldr	r1, [pc, #464]	; 538 <writetest1+0x21c>
     364:	e1a00003 	mov	r0, r3
     368:	eb00119c 	bl	49e0 <printf>
     36c:	eb001082 	bl	457c <exit>
     370:	e3a03000 	mov	r3, #0
     374:	e50b3008 	str	r3, [fp, #-8]
     378:	ea000013 	b	3cc <writetest1+0xb0>
     37c:	e59f21b8 	ldr	r2, [pc, #440]	; 53c <writetest1+0x220>
     380:	e51b3008 	ldr	r3, [fp, #-8]
     384:	e5823000 	str	r3, [r2]
     388:	e3a02c02 	mov	r2, #512	; 0x200
     38c:	e59f11a8 	ldr	r1, [pc, #424]	; 53c <writetest1+0x220>
     390:	e51b0010 	ldr	r0, [fp, #-16]
     394:	eb00109c 	bl	460c <write>
     398:	e1a03000 	mov	r3, r0
     39c:	e3530c02 	cmp	r3, #512	; 0x200
     3a0:	0a000006 	beq	3c0 <writetest1+0xa4>
     3a4:	e59f317c 	ldr	r3, [pc, #380]	; 528 <writetest1+0x20c>
     3a8:	e5933000 	ldr	r3, [r3]
     3ac:	e51b2008 	ldr	r2, [fp, #-8]
     3b0:	e59f1188 	ldr	r1, [pc, #392]	; 540 <writetest1+0x224>
     3b4:	e1a00003 	mov	r0, r3
     3b8:	eb001188 	bl	49e0 <printf>
     3bc:	eb00106e 	bl	457c <exit>
     3c0:	e51b3008 	ldr	r3, [fp, #-8]
     3c4:	e2833001 	add	r3, r3, #1
     3c8:	e50b3008 	str	r3, [fp, #-8]
     3cc:	e51b3008 	ldr	r3, [fp, #-8]
     3d0:	e353008b 	cmp	r3, #139	; 0x8b
     3d4:	9affffe8 	bls	37c <writetest1+0x60>
     3d8:	e51b0010 	ldr	r0, [fp, #-16]
     3dc:	eb001093 	bl	4630 <close>
     3e0:	e3a01000 	mov	r1, #0
     3e4:	e59f0148 	ldr	r0, [pc, #328]	; 534 <writetest1+0x218>
     3e8:	eb0010ab 	bl	469c <open>
     3ec:	e50b0010 	str	r0, [fp, #-16]
     3f0:	e51b3010 	ldr	r3, [fp, #-16]
     3f4:	e3530000 	cmp	r3, #0
     3f8:	aa000005 	bge	414 <writetest1+0xf8>
     3fc:	e59f3124 	ldr	r3, [pc, #292]	; 528 <writetest1+0x20c>
     400:	e5933000 	ldr	r3, [r3]
     404:	e59f1138 	ldr	r1, [pc, #312]	; 544 <writetest1+0x228>
     408:	e1a00003 	mov	r0, r3
     40c:	eb001173 	bl	49e0 <printf>
     410:	eb001059 	bl	457c <exit>
     414:	e3a03000 	mov	r3, #0
     418:	e50b300c 	str	r3, [fp, #-12]
     41c:	e3a02c02 	mov	r2, #512	; 0x200
     420:	e59f1114 	ldr	r1, [pc, #276]	; 53c <writetest1+0x220>
     424:	e51b0010 	ldr	r0, [fp, #-16]
     428:	eb00106e 	bl	45e8 <read>
     42c:	e50b0008 	str	r0, [fp, #-8]
     430:	e51b3008 	ldr	r3, [fp, #-8]
     434:	e3530000 	cmp	r3, #0
     438:	1a000009 	bne	464 <writetest1+0x148>
     43c:	e51b300c 	ldr	r3, [fp, #-12]
     440:	e353008b 	cmp	r3, #139	; 0x8b
     444:	1a000021 	bne	4d0 <writetest1+0x1b4>
     448:	e59f30d8 	ldr	r3, [pc, #216]	; 528 <writetest1+0x20c>
     44c:	e5933000 	ldr	r3, [r3]
     450:	e51b200c 	ldr	r2, [fp, #-12]
     454:	e59f10ec 	ldr	r1, [pc, #236]	; 548 <writetest1+0x22c>
     458:	e1a00003 	mov	r0, r3
     45c:	eb00115f 	bl	49e0 <printf>
     460:	eb001045 	bl	457c <exit>
     464:	e51b3008 	ldr	r3, [fp, #-8]
     468:	e3530c02 	cmp	r3, #512	; 0x200
     46c:	0a000006 	beq	48c <writetest1+0x170>
     470:	e59f30b0 	ldr	r3, [pc, #176]	; 528 <writetest1+0x20c>
     474:	e5933000 	ldr	r3, [r3]
     478:	e51b2008 	ldr	r2, [fp, #-8]
     47c:	e59f10c8 	ldr	r1, [pc, #200]	; 54c <writetest1+0x230>
     480:	e1a00003 	mov	r0, r3
     484:	eb001155 	bl	49e0 <printf>
     488:	eb00103b 	bl	457c <exit>
     48c:	e59f30a8 	ldr	r3, [pc, #168]	; 53c <writetest1+0x220>
     490:	e5933000 	ldr	r3, [r3]
     494:	e51b200c 	ldr	r2, [fp, #-12]
     498:	e1520003 	cmp	r2, r3
     49c:	0a000007 	beq	4c0 <writetest1+0x1a4>
     4a0:	e59f3080 	ldr	r3, [pc, #128]	; 528 <writetest1+0x20c>
     4a4:	e5930000 	ldr	r0, [r3]
     4a8:	e59f308c 	ldr	r3, [pc, #140]	; 53c <writetest1+0x220>
     4ac:	e5933000 	ldr	r3, [r3]
     4b0:	e51b200c 	ldr	r2, [fp, #-12]
     4b4:	e59f1094 	ldr	r1, [pc, #148]	; 550 <writetest1+0x234>
     4b8:	eb001148 	bl	49e0 <printf>
     4bc:	eb00102e 	bl	457c <exit>
     4c0:	e51b300c 	ldr	r3, [fp, #-12]
     4c4:	e2833001 	add	r3, r3, #1
     4c8:	e50b300c 	str	r3, [fp, #-12]
     4cc:	eaffffd2 	b	41c <writetest1+0x100>
     4d0:	e1a00000 	nop			; (mov r0, r0)
     4d4:	e51b0010 	ldr	r0, [fp, #-16]
     4d8:	eb001054 	bl	4630 <close>
     4dc:	e59f0050 	ldr	r0, [pc, #80]	; 534 <writetest1+0x218>
     4e0:	eb00107f 	bl	46e4 <unlink>
     4e4:	e1a03000 	mov	r3, r0
     4e8:	e3530000 	cmp	r3, #0
     4ec:	aa000005 	bge	508 <writetest1+0x1ec>
     4f0:	e59f3030 	ldr	r3, [pc, #48]	; 528 <writetest1+0x20c>
     4f4:	e5933000 	ldr	r3, [r3]
     4f8:	e59f1054 	ldr	r1, [pc, #84]	; 554 <writetest1+0x238>
     4fc:	e1a00003 	mov	r0, r3
     500:	eb001136 	bl	49e0 <printf>
     504:	eb00101c 	bl	457c <exit>
     508:	e59f3018 	ldr	r3, [pc, #24]	; 528 <writetest1+0x20c>
     50c:	e5933000 	ldr	r3, [r3]
     510:	e59f1040 	ldr	r1, [pc, #64]	; 558 <writetest1+0x23c>
     514:	e1a00003 	mov	r0, r3
     518:	eb001130 	bl	49e0 <printf>
     51c:	e1a00000 	nop			; (mov r0, r0)
     520:	e24bd004 	sub	sp, fp, #4
     524:	e8bd8800 	pop	{fp, pc}
     528:	000068e8 	.word	0x000068e8
     52c:	00005260 	.word	0x00005260
     530:	00000202 	.word	0x00000202
     534:	00005270 	.word	0x00005270
     538:	00005274 	.word	0x00005274
     53c:	00006904 	.word	0x00006904
     540:	00005290 	.word	0x00005290
     544:	000052b0 	.word	0x000052b0
     548:	000052cc 	.word	0x000052cc
     54c:	000052ec 	.word	0x000052ec
     550:	000052fc 	.word	0x000052fc
     554:	0000531c 	.word	0x0000531c
     558:	00005330 	.word	0x00005330

0000055c <createtest>:
     55c:	e92d4800 	push	{fp, lr}
     560:	e28db004 	add	fp, sp, #4
     564:	e24dd008 	sub	sp, sp, #8
     568:	e59f30f4 	ldr	r3, [pc, #244]	; 664 <createtest+0x108>
     56c:	e5933000 	ldr	r3, [r3]
     570:	e59f10f0 	ldr	r1, [pc, #240]	; 668 <createtest+0x10c>
     574:	e1a00003 	mov	r0, r3
     578:	eb001118 	bl	49e0 <printf>
     57c:	e59f30e8 	ldr	r3, [pc, #232]	; 66c <createtest+0x110>
     580:	e3a02061 	mov	r2, #97	; 0x61
     584:	e5c32000 	strb	r2, [r3]
     588:	e59f30dc 	ldr	r3, [pc, #220]	; 66c <createtest+0x110>
     58c:	e3a02000 	mov	r2, #0
     590:	e5c32002 	strb	r2, [r3, #2]
     594:	e3a03000 	mov	r3, #0
     598:	e50b3008 	str	r3, [fp, #-8]
     59c:	ea00000e 	b	5dc <createtest+0x80>
     5a0:	e51b3008 	ldr	r3, [fp, #-8]
     5a4:	e6ef3073 	uxtb	r3, r3
     5a8:	e2833030 	add	r3, r3, #48	; 0x30
     5ac:	e6ef2073 	uxtb	r2, r3
     5b0:	e59f30b4 	ldr	r3, [pc, #180]	; 66c <createtest+0x110>
     5b4:	e5c32001 	strb	r2, [r3, #1]
     5b8:	e59f10b0 	ldr	r1, [pc, #176]	; 670 <createtest+0x114>
     5bc:	e59f00a8 	ldr	r0, [pc, #168]	; 66c <createtest+0x110>
     5c0:	eb001035 	bl	469c <open>
     5c4:	e50b000c 	str	r0, [fp, #-12]
     5c8:	e51b000c 	ldr	r0, [fp, #-12]
     5cc:	eb001017 	bl	4630 <close>
     5d0:	e51b3008 	ldr	r3, [fp, #-8]
     5d4:	e2833001 	add	r3, r3, #1
     5d8:	e50b3008 	str	r3, [fp, #-8]
     5dc:	e51b3008 	ldr	r3, [fp, #-8]
     5e0:	e3530033 	cmp	r3, #51	; 0x33
     5e4:	daffffed 	ble	5a0 <createtest+0x44>
     5e8:	e59f307c 	ldr	r3, [pc, #124]	; 66c <createtest+0x110>
     5ec:	e3a02061 	mov	r2, #97	; 0x61
     5f0:	e5c32000 	strb	r2, [r3]
     5f4:	e59f3070 	ldr	r3, [pc, #112]	; 66c <createtest+0x110>
     5f8:	e3a02000 	mov	r2, #0
     5fc:	e5c32002 	strb	r2, [r3, #2]
     600:	e3a03000 	mov	r3, #0
     604:	e50b3008 	str	r3, [fp, #-8]
     608:	ea00000a 	b	638 <createtest+0xdc>
     60c:	e51b3008 	ldr	r3, [fp, #-8]
     610:	e6ef3073 	uxtb	r3, r3
     614:	e2833030 	add	r3, r3, #48	; 0x30
     618:	e6ef2073 	uxtb	r2, r3
     61c:	e59f3048 	ldr	r3, [pc, #72]	; 66c <createtest+0x110>
     620:	e5c32001 	strb	r2, [r3, #1]
     624:	e59f0040 	ldr	r0, [pc, #64]	; 66c <createtest+0x110>
     628:	eb00102d 	bl	46e4 <unlink>
     62c:	e51b3008 	ldr	r3, [fp, #-8]
     630:	e2833001 	add	r3, r3, #1
     634:	e50b3008 	str	r3, [fp, #-8]
     638:	e51b3008 	ldr	r3, [fp, #-8]
     63c:	e3530033 	cmp	r3, #51	; 0x33
     640:	dafffff1 	ble	60c <createtest+0xb0>
     644:	e59f3018 	ldr	r3, [pc, #24]	; 664 <createtest+0x108>
     648:	e5933000 	ldr	r3, [r3]
     64c:	e59f1020 	ldr	r1, [pc, #32]	; 674 <createtest+0x118>
     650:	e1a00003 	mov	r0, r3
     654:	eb0010e1 	bl	49e0 <printf>
     658:	e1a00000 	nop			; (mov r0, r0)
     65c:	e24bd004 	sub	sp, fp, #4
     660:	e8bd8800 	pop	{fp, pc}
     664:	000068e8 	.word	0x000068e8
     668:	00005340 	.word	0x00005340
     66c:	00008904 	.word	0x00008904
     670:	00000202 	.word	0x00000202
     674:	00005368 	.word	0x00005368

00000678 <dirtest>:
     678:	e92d4800 	push	{fp, lr}
     67c:	e28db004 	add	fp, sp, #4
     680:	e59f30d8 	ldr	r3, [pc, #216]	; 760 <dirtest+0xe8>
     684:	e5933000 	ldr	r3, [r3]
     688:	e59f10d4 	ldr	r1, [pc, #212]	; 764 <dirtest+0xec>
     68c:	e1a00003 	mov	r0, r3
     690:	eb0010d2 	bl	49e0 <printf>
     694:	e59f00cc 	ldr	r0, [pc, #204]	; 768 <dirtest+0xf0>
     698:	eb00102c 	bl	4750 <mkdir>
     69c:	e1a03000 	mov	r3, r0
     6a0:	e3530000 	cmp	r3, #0
     6a4:	aa000005 	bge	6c0 <dirtest+0x48>
     6a8:	e59f30b0 	ldr	r3, [pc, #176]	; 760 <dirtest+0xe8>
     6ac:	e5933000 	ldr	r3, [r3]
     6b0:	e59f10b4 	ldr	r1, [pc, #180]	; 76c <dirtest+0xf4>
     6b4:	e1a00003 	mov	r0, r3
     6b8:	eb0010c8 	bl	49e0 <printf>
     6bc:	eb000fae 	bl	457c <exit>
     6c0:	e59f00a0 	ldr	r0, [pc, #160]	; 768 <dirtest+0xf0>
     6c4:	eb00102a 	bl	4774 <chdir>
     6c8:	e1a03000 	mov	r3, r0
     6cc:	e3530000 	cmp	r3, #0
     6d0:	aa000005 	bge	6ec <dirtest+0x74>
     6d4:	e59f3084 	ldr	r3, [pc, #132]	; 760 <dirtest+0xe8>
     6d8:	e5933000 	ldr	r3, [r3]
     6dc:	e59f108c 	ldr	r1, [pc, #140]	; 770 <dirtest+0xf8>
     6e0:	e1a00003 	mov	r0, r3
     6e4:	eb0010bd 	bl	49e0 <printf>
     6e8:	eb000fa3 	bl	457c <exit>
     6ec:	e59f0080 	ldr	r0, [pc, #128]	; 774 <dirtest+0xfc>
     6f0:	eb00101f 	bl	4774 <chdir>
     6f4:	e1a03000 	mov	r3, r0
     6f8:	e3530000 	cmp	r3, #0
     6fc:	aa000005 	bge	718 <dirtest+0xa0>
     700:	e59f3058 	ldr	r3, [pc, #88]	; 760 <dirtest+0xe8>
     704:	e5933000 	ldr	r3, [r3]
     708:	e59f1068 	ldr	r1, [pc, #104]	; 778 <dirtest+0x100>
     70c:	e1a00003 	mov	r0, r3
     710:	eb0010b2 	bl	49e0 <printf>
     714:	eb000f98 	bl	457c <exit>
     718:	e59f0048 	ldr	r0, [pc, #72]	; 768 <dirtest+0xf0>
     71c:	eb000ff0 	bl	46e4 <unlink>
     720:	e1a03000 	mov	r3, r0
     724:	e3530000 	cmp	r3, #0
     728:	aa000005 	bge	744 <dirtest+0xcc>
     72c:	e59f302c 	ldr	r3, [pc, #44]	; 760 <dirtest+0xe8>
     730:	e5933000 	ldr	r3, [r3]
     734:	e59f1040 	ldr	r1, [pc, #64]	; 77c <dirtest+0x104>
     738:	e1a00003 	mov	r0, r3
     73c:	eb0010a7 	bl	49e0 <printf>
     740:	eb000f8d 	bl	457c <exit>
     744:	e59f3014 	ldr	r3, [pc, #20]	; 760 <dirtest+0xe8>
     748:	e5933000 	ldr	r3, [r3]
     74c:	e59f1010 	ldr	r1, [pc, #16]	; 764 <dirtest+0xec>
     750:	e1a00003 	mov	r0, r3
     754:	eb0010a1 	bl	49e0 <printf>
     758:	e1a00000 	nop			; (mov r0, r0)
     75c:	e8bd8800 	pop	{fp, pc}
     760:	000068e8 	.word	0x000068e8
     764:	00005390 	.word	0x00005390
     768:	0000539c 	.word	0x0000539c
     76c:	000053a4 	.word	0x000053a4
     770:	000053b4 	.word	0x000053b4
     774:	000053c8 	.word	0x000053c8
     778:	000053cc 	.word	0x000053cc
     77c:	000053e0 	.word	0x000053e0

00000780 <exectest>:
     780:	e92d4800 	push	{fp, lr}
     784:	e28db004 	add	fp, sp, #4
     788:	e59f3044 	ldr	r3, [pc, #68]	; 7d4 <exectest+0x54>
     78c:	e5933000 	ldr	r3, [r3]
     790:	e59f1040 	ldr	r1, [pc, #64]	; 7d8 <exectest+0x58>
     794:	e1a00003 	mov	r0, r3
     798:	eb001090 	bl	49e0 <printf>
     79c:	e59f1038 	ldr	r1, [pc, #56]	; 7dc <exectest+0x5c>
     7a0:	e59f0038 	ldr	r0, [pc, #56]	; 7e0 <exectest+0x60>
     7a4:	eb000fb3 	bl	4678 <exec>
     7a8:	e1a03000 	mov	r3, r0
     7ac:	e3530000 	cmp	r3, #0
     7b0:	aa000005 	bge	7cc <exectest+0x4c>
     7b4:	e59f3018 	ldr	r3, [pc, #24]	; 7d4 <exectest+0x54>
     7b8:	e5933000 	ldr	r3, [r3]
     7bc:	e59f1020 	ldr	r1, [pc, #32]	; 7e4 <exectest+0x64>
     7c0:	e1a00003 	mov	r0, r3
     7c4:	eb001085 	bl	49e0 <printf>
     7c8:	eb000f6b 	bl	457c <exit>
     7cc:	e1a00000 	nop			; (mov r0, r0)
     7d0:	e8bd8800 	pop	{fp, pc}
     7d4:	000068e8 	.word	0x000068e8
     7d8:	000053f4 	.word	0x000053f4
     7dc:	000068d4 	.word	0x000068d4
     7e0:	0000509c 	.word	0x0000509c
     7e4:	00005400 	.word	0x00005400

000007e8 <pipe1>:
     7e8:	e92d4800 	push	{fp, lr}
     7ec:	e28db004 	add	fp, sp, #4
     7f0:	e24dd020 	sub	sp, sp, #32
     7f4:	e24b3024 	sub	r3, fp, #36	; 0x24
     7f8:	e1a00003 	mov	r0, r3
     7fc:	eb000f70 	bl	45c4 <pipe>
     800:	e1a03000 	mov	r3, r0
     804:	e3530000 	cmp	r3, #0
     808:	0a000003 	beq	81c <pipe1+0x34>
     80c:	e59f1218 	ldr	r1, [pc, #536]	; a2c <pipe1+0x244>
     810:	e3a00001 	mov	r0, #1
     814:	eb001071 	bl	49e0 <printf>
     818:	eb000f57 	bl	457c <exit>
     81c:	eb000f4d 	bl	4558 <fork>
     820:	e50b001c 	str	r0, [fp, #-28]	; 0xffffffe4
     824:	e3a03000 	mov	r3, #0
     828:	e50b3008 	str	r3, [fp, #-8]
     82c:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     830:	e3530000 	cmp	r3, #0
     834:	1a00002c 	bne	8ec <pipe1+0x104>
     838:	e51b3024 	ldr	r3, [fp, #-36]	; 0xffffffdc
     83c:	e1a00003 	mov	r0, r3
     840:	eb000f7a 	bl	4630 <close>
     844:	e3a03000 	mov	r3, #0
     848:	e50b3010 	str	r3, [fp, #-16]
     84c:	ea000022 	b	8dc <pipe1+0xf4>
     850:	e3a03000 	mov	r3, #0
     854:	e50b300c 	str	r3, [fp, #-12]
     858:	ea00000b 	b	88c <pipe1+0xa4>
     85c:	e51b3008 	ldr	r3, [fp, #-8]
     860:	e2832001 	add	r2, r3, #1
     864:	e50b2008 	str	r2, [fp, #-8]
     868:	e6ef1073 	uxtb	r1, r3
     86c:	e59f21bc 	ldr	r2, [pc, #444]	; a30 <pipe1+0x248>
     870:	e51b300c 	ldr	r3, [fp, #-12]
     874:	e0823003 	add	r3, r2, r3
     878:	e1a02001 	mov	r2, r1
     87c:	e5c32000 	strb	r2, [r3]
     880:	e51b300c 	ldr	r3, [fp, #-12]
     884:	e2833001 	add	r3, r3, #1
     888:	e50b300c 	str	r3, [fp, #-12]
     88c:	e51b300c 	ldr	r3, [fp, #-12]
     890:	e59f219c 	ldr	r2, [pc, #412]	; a34 <pipe1+0x24c>
     894:	e1530002 	cmp	r3, r2
     898:	daffffef 	ble	85c <pipe1+0x74>
     89c:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
     8a0:	e59f2190 	ldr	r2, [pc, #400]	; a38 <pipe1+0x250>
     8a4:	e59f1184 	ldr	r1, [pc, #388]	; a30 <pipe1+0x248>
     8a8:	e1a00003 	mov	r0, r3
     8ac:	eb000f56 	bl	460c <write>
     8b0:	e1a03000 	mov	r3, r0
     8b4:	e59f217c 	ldr	r2, [pc, #380]	; a38 <pipe1+0x250>
     8b8:	e1530002 	cmp	r3, r2
     8bc:	0a000003 	beq	8d0 <pipe1+0xe8>
     8c0:	e59f1174 	ldr	r1, [pc, #372]	; a3c <pipe1+0x254>
     8c4:	e3a00001 	mov	r0, #1
     8c8:	eb001044 	bl	49e0 <printf>
     8cc:	eb000f2a 	bl	457c <exit>
     8d0:	e51b3010 	ldr	r3, [fp, #-16]
     8d4:	e2833001 	add	r3, r3, #1
     8d8:	e50b3010 	str	r3, [fp, #-16]
     8dc:	e51b3010 	ldr	r3, [fp, #-16]
     8e0:	e3530004 	cmp	r3, #4
     8e4:	daffffd9 	ble	850 <pipe1+0x68>
     8e8:	eb000f23 	bl	457c <exit>
     8ec:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     8f0:	e3530000 	cmp	r3, #0
     8f4:	da000046 	ble	a14 <pipe1+0x22c>
     8f8:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
     8fc:	e1a00003 	mov	r0, r3
     900:	eb000f4a 	bl	4630 <close>
     904:	e3a03000 	mov	r3, #0
     908:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
     90c:	e3a03001 	mov	r3, #1
     910:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
     914:	ea000024 	b	9ac <pipe1+0x1c4>
     918:	e3a03000 	mov	r3, #0
     91c:	e50b300c 	str	r3, [fp, #-12]
     920:	ea000011 	b	96c <pipe1+0x184>
     924:	e59f2104 	ldr	r2, [pc, #260]	; a30 <pipe1+0x248>
     928:	e51b300c 	ldr	r3, [fp, #-12]
     92c:	e0823003 	add	r3, r2, r3
     930:	e5d33000 	ldrb	r3, [r3]
     934:	e1a01003 	mov	r1, r3
     938:	e51b3008 	ldr	r3, [fp, #-8]
     93c:	e2832001 	add	r2, r3, #1
     940:	e50b2008 	str	r2, [fp, #-8]
     944:	e6ef3073 	uxtb	r3, r3
     948:	e1510003 	cmp	r1, r3
     94c:	0a000003 	beq	960 <pipe1+0x178>
     950:	e59f10e8 	ldr	r1, [pc, #232]	; a40 <pipe1+0x258>
     954:	e3a00001 	mov	r0, #1
     958:	eb001020 	bl	49e0 <printf>
     95c:	ea000030 	b	a24 <pipe1+0x23c>
     960:	e51b300c 	ldr	r3, [fp, #-12]
     964:	e2833001 	add	r3, r3, #1
     968:	e50b300c 	str	r3, [fp, #-12]
     96c:	e51b200c 	ldr	r2, [fp, #-12]
     970:	e51b3010 	ldr	r3, [fp, #-16]
     974:	e1520003 	cmp	r2, r3
     978:	baffffe9 	blt	924 <pipe1+0x13c>
     97c:	e51b2018 	ldr	r2, [fp, #-24]	; 0xffffffe8
     980:	e51b3010 	ldr	r3, [fp, #-16]
     984:	e0823003 	add	r3, r2, r3
     988:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
     98c:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
     990:	e1a03083 	lsl	r3, r3, #1
     994:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
     998:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
     99c:	e3530a02 	cmp	r3, #8192	; 0x2000
     9a0:	9a000001 	bls	9ac <pipe1+0x1c4>
     9a4:	e3a03a02 	mov	r3, #8192	; 0x2000
     9a8:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
     9ac:	e51b3024 	ldr	r3, [fp, #-36]	; 0xffffffdc
     9b0:	e51b2014 	ldr	r2, [fp, #-20]	; 0xffffffec
     9b4:	e59f1074 	ldr	r1, [pc, #116]	; a30 <pipe1+0x248>
     9b8:	e1a00003 	mov	r0, r3
     9bc:	eb000f09 	bl	45e8 <read>
     9c0:	e50b0010 	str	r0, [fp, #-16]
     9c4:	e51b3010 	ldr	r3, [fp, #-16]
     9c8:	e3530000 	cmp	r3, #0
     9cc:	caffffd1 	bgt	918 <pipe1+0x130>
     9d0:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     9d4:	e59f2068 	ldr	r2, [pc, #104]	; a44 <pipe1+0x25c>
     9d8:	e1530002 	cmp	r3, r2
     9dc:	0a000004 	beq	9f4 <pipe1+0x20c>
     9e0:	e51b2018 	ldr	r2, [fp, #-24]	; 0xffffffe8
     9e4:	e59f105c 	ldr	r1, [pc, #92]	; a48 <pipe1+0x260>
     9e8:	e3a00001 	mov	r0, #1
     9ec:	eb000ffb 	bl	49e0 <printf>
     9f0:	eb000ee1 	bl	457c <exit>
     9f4:	e51b3024 	ldr	r3, [fp, #-36]	; 0xffffffdc
     9f8:	e1a00003 	mov	r0, r3
     9fc:	eb000f0b 	bl	4630 <close>
     a00:	eb000ee6 	bl	45a0 <wait>
     a04:	e59f1040 	ldr	r1, [pc, #64]	; a4c <pipe1+0x264>
     a08:	e3a00001 	mov	r0, #1
     a0c:	eb000ff3 	bl	49e0 <printf>
     a10:	ea000003 	b	a24 <pipe1+0x23c>
     a14:	e59f1034 	ldr	r1, [pc, #52]	; a50 <pipe1+0x268>
     a18:	e3a00001 	mov	r0, #1
     a1c:	eb000fef 	bl	49e0 <printf>
     a20:	eb000ed5 	bl	457c <exit>
     a24:	e24bd004 	sub	sp, fp, #4
     a28:	e8bd8800 	pop	{fp, pc}
     a2c:	00005414 	.word	0x00005414
     a30:	00006904 	.word	0x00006904
     a34:	00000408 	.word	0x00000408
     a38:	00000409 	.word	0x00000409
     a3c:	00005424 	.word	0x00005424
     a40:	00005434 	.word	0x00005434
     a44:	0000142d 	.word	0x0000142d
     a48:	00005444 	.word	0x00005444
     a4c:	0000546c 	.word	0x0000546c
     a50:	0000545c 	.word	0x0000545c

00000a54 <preempt>:
     a54:	e92d4800 	push	{fp, lr}
     a58:	e28db004 	add	fp, sp, #4
     a5c:	e24dd018 	sub	sp, sp, #24
     a60:	e59f1134 	ldr	r1, [pc, #308]	; b9c <preempt+0x148>
     a64:	e3a00001 	mov	r0, #1
     a68:	eb000fdc 	bl	49e0 <printf>
     a6c:	eb000eb9 	bl	4558 <fork>
     a70:	e50b0008 	str	r0, [fp, #-8]
     a74:	e51b3008 	ldr	r3, [fp, #-8]
     a78:	e3530000 	cmp	r3, #0
     a7c:	1a000000 	bne	a84 <preempt+0x30>
     a80:	eafffffe 	b	a80 <preempt+0x2c>
     a84:	eb000eb3 	bl	4558 <fork>
     a88:	e50b000c 	str	r0, [fp, #-12]
     a8c:	e51b300c 	ldr	r3, [fp, #-12]
     a90:	e3530000 	cmp	r3, #0
     a94:	1a000000 	bne	a9c <preempt+0x48>
     a98:	eafffffe 	b	a98 <preempt+0x44>
     a9c:	e24b3018 	sub	r3, fp, #24
     aa0:	e1a00003 	mov	r0, r3
     aa4:	eb000ec6 	bl	45c4 <pipe>
     aa8:	eb000eaa 	bl	4558 <fork>
     aac:	e50b0010 	str	r0, [fp, #-16]
     ab0:	e51b3010 	ldr	r3, [fp, #-16]
     ab4:	e3530000 	cmp	r3, #0
     ab8:	1a000011 	bne	b04 <preempt+0xb0>
     abc:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     ac0:	e1a00003 	mov	r0, r3
     ac4:	eb000ed9 	bl	4630 <close>
     ac8:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
     acc:	e3a02001 	mov	r2, #1
     ad0:	e59f10c8 	ldr	r1, [pc, #200]	; ba0 <preempt+0x14c>
     ad4:	e1a00003 	mov	r0, r3
     ad8:	eb000ecb 	bl	460c <write>
     adc:	e1a03000 	mov	r3, r0
     ae0:	e3530001 	cmp	r3, #1
     ae4:	0a000002 	beq	af4 <preempt+0xa0>
     ae8:	e59f10b4 	ldr	r1, [pc, #180]	; ba4 <preempt+0x150>
     aec:	e3a00001 	mov	r0, #1
     af0:	eb000fba 	bl	49e0 <printf>
     af4:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
     af8:	e1a00003 	mov	r0, r3
     afc:	eb000ecb 	bl	4630 <close>
     b00:	eafffffe 	b	b00 <preempt+0xac>
     b04:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
     b08:	e1a00003 	mov	r0, r3
     b0c:	eb000ec7 	bl	4630 <close>
     b10:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     b14:	e3a02a02 	mov	r2, #8192	; 0x2000
     b18:	e59f1088 	ldr	r1, [pc, #136]	; ba8 <preempt+0x154>
     b1c:	e1a00003 	mov	r0, r3
     b20:	eb000eb0 	bl	45e8 <read>
     b24:	e1a03000 	mov	r3, r0
     b28:	e3530001 	cmp	r3, #1
     b2c:	0a000003 	beq	b40 <preempt+0xec>
     b30:	e59f1074 	ldr	r1, [pc, #116]	; bac <preempt+0x158>
     b34:	e3a00001 	mov	r0, #1
     b38:	eb000fa8 	bl	49e0 <printf>
     b3c:	ea000014 	b	b94 <preempt+0x140>
     b40:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     b44:	e1a00003 	mov	r0, r3
     b48:	eb000eb8 	bl	4630 <close>
     b4c:	e59f105c 	ldr	r1, [pc, #92]	; bb0 <preempt+0x15c>
     b50:	e3a00001 	mov	r0, #1
     b54:	eb000fa1 	bl	49e0 <printf>
     b58:	e51b0008 	ldr	r0, [fp, #-8]
     b5c:	eb000ebc 	bl	4654 <kill>
     b60:	e51b000c 	ldr	r0, [fp, #-12]
     b64:	eb000eba 	bl	4654 <kill>
     b68:	e51b0010 	ldr	r0, [fp, #-16]
     b6c:	eb000eb8 	bl	4654 <kill>
     b70:	e59f103c 	ldr	r1, [pc, #60]	; bb4 <preempt+0x160>
     b74:	e3a00001 	mov	r0, #1
     b78:	eb000f98 	bl	49e0 <printf>
     b7c:	eb000e87 	bl	45a0 <wait>
     b80:	eb000e86 	bl	45a0 <wait>
     b84:	eb000e85 	bl	45a0 <wait>
     b88:	e59f1028 	ldr	r1, [pc, #40]	; bb8 <preempt+0x164>
     b8c:	e3a00001 	mov	r0, #1
     b90:	eb000f92 	bl	49e0 <printf>
     b94:	e24bd004 	sub	sp, fp, #4
     b98:	e8bd8800 	pop	{fp, pc}
     b9c:	00005478 	.word	0x00005478
     ba0:	00005484 	.word	0x00005484
     ba4:	00005488 	.word	0x00005488
     ba8:	00006904 	.word	0x00006904
     bac:	0000549c 	.word	0x0000549c
     bb0:	000054b0 	.word	0x000054b0
     bb4:	000054bc 	.word	0x000054bc
     bb8:	000054c8 	.word	0x000054c8

00000bbc <exitwait>:
     bbc:	e92d4800 	push	{fp, lr}
     bc0:	e28db004 	add	fp, sp, #4
     bc4:	e24dd008 	sub	sp, sp, #8
     bc8:	e3a03000 	mov	r3, #0
     bcc:	e50b3008 	str	r3, [fp, #-8]
     bd0:	ea000018 	b	c38 <exitwait+0x7c>
     bd4:	eb000e5f 	bl	4558 <fork>
     bd8:	e50b000c 	str	r0, [fp, #-12]
     bdc:	e51b300c 	ldr	r3, [fp, #-12]
     be0:	e3530000 	cmp	r3, #0
     be4:	aa000003 	bge	bf8 <exitwait+0x3c>
     be8:	e59f1068 	ldr	r1, [pc, #104]	; c58 <exitwait+0x9c>
     bec:	e3a00001 	mov	r0, #1
     bf0:	eb000f7a 	bl	49e0 <printf>
     bf4:	ea000015 	b	c50 <exitwait+0x94>
     bf8:	e51b300c 	ldr	r3, [fp, #-12]
     bfc:	e3530000 	cmp	r3, #0
     c00:	0a000008 	beq	c28 <exitwait+0x6c>
     c04:	eb000e65 	bl	45a0 <wait>
     c08:	e1a02000 	mov	r2, r0
     c0c:	e51b300c 	ldr	r3, [fp, #-12]
     c10:	e1530002 	cmp	r3, r2
     c14:	0a000004 	beq	c2c <exitwait+0x70>
     c18:	e59f103c 	ldr	r1, [pc, #60]	; c5c <exitwait+0xa0>
     c1c:	e3a00001 	mov	r0, #1
     c20:	eb000f6e 	bl	49e0 <printf>
     c24:	ea000009 	b	c50 <exitwait+0x94>
     c28:	eb000e53 	bl	457c <exit>
     c2c:	e51b3008 	ldr	r3, [fp, #-8]
     c30:	e2833001 	add	r3, r3, #1
     c34:	e50b3008 	str	r3, [fp, #-8]
     c38:	e51b3008 	ldr	r3, [fp, #-8]
     c3c:	e3530063 	cmp	r3, #99	; 0x63
     c40:	daffffe3 	ble	bd4 <exitwait+0x18>
     c44:	e59f1014 	ldr	r1, [pc, #20]	; c60 <exitwait+0xa4>
     c48:	e3a00001 	mov	r0, #1
     c4c:	eb000f63 	bl	49e0 <printf>
     c50:	e24bd004 	sub	sp, fp, #4
     c54:	e8bd8800 	pop	{fp, pc}
     c58:	000054d4 	.word	0x000054d4
     c5c:	000054e4 	.word	0x000054e4
     c60:	000054f4 	.word	0x000054f4

00000c64 <mem>:
     c64:	e92d4800 	push	{fp, lr}
     c68:	e28db004 	add	fp, sp, #4
     c6c:	e24dd010 	sub	sp, sp, #16
     c70:	e59f10dc 	ldr	r1, [pc, #220]	; d54 <mem+0xf0>
     c74:	e3a00001 	mov	r0, #1
     c78:	eb000f58 	bl	49e0 <printf>
     c7c:	eb000ece 	bl	47bc <getpid>
     c80:	e50b000c 	str	r0, [fp, #-12]
     c84:	eb000e33 	bl	4558 <fork>
     c88:	e50b0010 	str	r0, [fp, #-16]
     c8c:	e51b3010 	ldr	r3, [fp, #-16]
     c90:	e3530000 	cmp	r3, #0
     c94:	1a00002a 	bne	d44 <mem+0xe0>
     c98:	e3a03000 	mov	r3, #0
     c9c:	e50b3008 	str	r3, [fp, #-8]
     ca0:	ea000004 	b	cb8 <mem+0x54>
     ca4:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
     ca8:	e51b2008 	ldr	r2, [fp, #-8]
     cac:	e5832000 	str	r2, [r3]
     cb0:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
     cb4:	e50b3008 	str	r3, [fp, #-8]
     cb8:	e59f0098 	ldr	r0, [pc, #152]	; d58 <mem+0xf4>
     cbc:	eb001056 	bl	4e1c <malloc>
     cc0:	e50b0014 	str	r0, [fp, #-20]	; 0xffffffec
     cc4:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
     cc8:	e3530000 	cmp	r3, #0
     ccc:	1afffff4 	bne	ca4 <mem+0x40>
     cd0:	ea000006 	b	cf0 <mem+0x8c>
     cd4:	e51b3008 	ldr	r3, [fp, #-8]
     cd8:	e5933000 	ldr	r3, [r3]
     cdc:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
     ce0:	e51b0008 	ldr	r0, [fp, #-8]
     ce4:	eb000fcb 	bl	4c18 <free>
     ce8:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
     cec:	e50b3008 	str	r3, [fp, #-8]
     cf0:	e51b3008 	ldr	r3, [fp, #-8]
     cf4:	e3530000 	cmp	r3, #0
     cf8:	1afffff5 	bne	cd4 <mem+0x70>
     cfc:	e3a00a05 	mov	r0, #20480	; 0x5000
     d00:	eb001045 	bl	4e1c <malloc>
     d04:	e50b0008 	str	r0, [fp, #-8]
     d08:	e51b3008 	ldr	r3, [fp, #-8]
     d0c:	e3530000 	cmp	r3, #0
     d10:	1a000005 	bne	d2c <mem+0xc8>
     d14:	e59f1040 	ldr	r1, [pc, #64]	; d5c <mem+0xf8>
     d18:	e3a00001 	mov	r0, #1
     d1c:	eb000f2f 	bl	49e0 <printf>
     d20:	e51b000c 	ldr	r0, [fp, #-12]
     d24:	eb000e4a 	bl	4654 <kill>
     d28:	eb000e13 	bl	457c <exit>
     d2c:	e51b0008 	ldr	r0, [fp, #-8]
     d30:	eb000fb8 	bl	4c18 <free>
     d34:	e59f1024 	ldr	r1, [pc, #36]	; d60 <mem+0xfc>
     d38:	e3a00001 	mov	r0, #1
     d3c:	eb000f27 	bl	49e0 <printf>
     d40:	eb000e0d 	bl	457c <exit>
     d44:	eb000e15 	bl	45a0 <wait>
     d48:	e1a00000 	nop			; (mov r0, r0)
     d4c:	e24bd004 	sub	sp, fp, #4
     d50:	e8bd8800 	pop	{fp, pc}
     d54:	00005504 	.word	0x00005504
     d58:	00002711 	.word	0x00002711
     d5c:	00005510 	.word	0x00005510
     d60:	0000552c 	.word	0x0000552c

00000d64 <sharedfd>:
     d64:	e92d4800 	push	{fp, lr}
     d68:	e28db004 	add	fp, sp, #4
     d6c:	e24dd028 	sub	sp, sp, #40	; 0x28
     d70:	e59f1208 	ldr	r1, [pc, #520]	; f80 <sharedfd+0x21c>
     d74:	e3a00001 	mov	r0, #1
     d78:	eb000f18 	bl	49e0 <printf>
     d7c:	e59f0200 	ldr	r0, [pc, #512]	; f84 <sharedfd+0x220>
     d80:	eb000e57 	bl	46e4 <unlink>
     d84:	e59f11fc 	ldr	r1, [pc, #508]	; f88 <sharedfd+0x224>
     d88:	e59f01f4 	ldr	r0, [pc, #500]	; f84 <sharedfd+0x220>
     d8c:	eb000e42 	bl	469c <open>
     d90:	e50b0014 	str	r0, [fp, #-20]	; 0xffffffec
     d94:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
     d98:	e3530000 	cmp	r3, #0
     d9c:	aa000003 	bge	db0 <sharedfd+0x4c>
     da0:	e59f11e4 	ldr	r1, [pc, #484]	; f8c <sharedfd+0x228>
     da4:	e3a00001 	mov	r0, #1
     da8:	eb000f0c 	bl	49e0 <printf>
     dac:	ea000071 	b	f78 <sharedfd+0x214>
     db0:	eb000de8 	bl	4558 <fork>
     db4:	e50b0018 	str	r0, [fp, #-24]	; 0xffffffe8
     db8:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     dbc:	e3530000 	cmp	r3, #0
     dc0:	1a000001 	bne	dcc <sharedfd+0x68>
     dc4:	e3a01063 	mov	r1, #99	; 0x63
     dc8:	ea000000 	b	dd0 <sharedfd+0x6c>
     dcc:	e3a01070 	mov	r1, #112	; 0x70
     dd0:	e24b3028 	sub	r3, fp, #40	; 0x28
     dd4:	e3a0200a 	mov	r2, #10
     dd8:	e1a00003 	mov	r0, r3
     ddc:	eb000cf5 	bl	41b8 <memset>
     de0:	e3a03000 	mov	r3, #0
     de4:	e50b3008 	str	r3, [fp, #-8]
     de8:	ea00000e 	b	e28 <sharedfd+0xc4>
     dec:	e24b3028 	sub	r3, fp, #40	; 0x28
     df0:	e3a0200a 	mov	r2, #10
     df4:	e1a01003 	mov	r1, r3
     df8:	e51b0014 	ldr	r0, [fp, #-20]	; 0xffffffec
     dfc:	eb000e02 	bl	460c <write>
     e00:	e1a03000 	mov	r3, r0
     e04:	e353000a 	cmp	r3, #10
     e08:	0a000003 	beq	e1c <sharedfd+0xb8>
     e0c:	e59f117c 	ldr	r1, [pc, #380]	; f90 <sharedfd+0x22c>
     e10:	e3a00001 	mov	r0, #1
     e14:	eb000ef1 	bl	49e0 <printf>
     e18:	ea000005 	b	e34 <sharedfd+0xd0>
     e1c:	e51b3008 	ldr	r3, [fp, #-8]
     e20:	e2833001 	add	r3, r3, #1
     e24:	e50b3008 	str	r3, [fp, #-8]
     e28:	e51b3008 	ldr	r3, [fp, #-8]
     e2c:	e3530ffa 	cmp	r3, #1000	; 0x3e8
     e30:	baffffed 	blt	dec <sharedfd+0x88>
     e34:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     e38:	e3530000 	cmp	r3, #0
     e3c:	1a000000 	bne	e44 <sharedfd+0xe0>
     e40:	eb000dcd 	bl	457c <exit>
     e44:	eb000dd5 	bl	45a0 <wait>
     e48:	e51b0014 	ldr	r0, [fp, #-20]	; 0xffffffec
     e4c:	eb000df7 	bl	4630 <close>
     e50:	e3a01000 	mov	r1, #0
     e54:	e59f0128 	ldr	r0, [pc, #296]	; f84 <sharedfd+0x220>
     e58:	eb000e0f 	bl	469c <open>
     e5c:	e50b0014 	str	r0, [fp, #-20]	; 0xffffffec
     e60:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
     e64:	e3530000 	cmp	r3, #0
     e68:	aa000003 	bge	e7c <sharedfd+0x118>
     e6c:	e59f1120 	ldr	r1, [pc, #288]	; f94 <sharedfd+0x230>
     e70:	e3a00001 	mov	r0, #1
     e74:	eb000ed9 	bl	49e0 <printf>
     e78:	ea00003e 	b	f78 <sharedfd+0x214>
     e7c:	e3a03000 	mov	r3, #0
     e80:	e50b3010 	str	r3, [fp, #-16]
     e84:	e51b3010 	ldr	r3, [fp, #-16]
     e88:	e50b300c 	str	r3, [fp, #-12]
     e8c:	ea00001a 	b	efc <sharedfd+0x198>
     e90:	e3a03000 	mov	r3, #0
     e94:	e50b3008 	str	r3, [fp, #-8]
     e98:	ea000014 	b	ef0 <sharedfd+0x18c>
     e9c:	e24b2028 	sub	r2, fp, #40	; 0x28
     ea0:	e51b3008 	ldr	r3, [fp, #-8]
     ea4:	e0823003 	add	r3, r2, r3
     ea8:	e5d33000 	ldrb	r3, [r3]
     eac:	e3530063 	cmp	r3, #99	; 0x63
     eb0:	1a000002 	bne	ec0 <sharedfd+0x15c>
     eb4:	e51b300c 	ldr	r3, [fp, #-12]
     eb8:	e2833001 	add	r3, r3, #1
     ebc:	e50b300c 	str	r3, [fp, #-12]
     ec0:	e24b2028 	sub	r2, fp, #40	; 0x28
     ec4:	e51b3008 	ldr	r3, [fp, #-8]
     ec8:	e0823003 	add	r3, r2, r3
     ecc:	e5d33000 	ldrb	r3, [r3]
     ed0:	e3530070 	cmp	r3, #112	; 0x70
     ed4:	1a000002 	bne	ee4 <sharedfd+0x180>
     ed8:	e51b3010 	ldr	r3, [fp, #-16]
     edc:	e2833001 	add	r3, r3, #1
     ee0:	e50b3010 	str	r3, [fp, #-16]
     ee4:	e51b3008 	ldr	r3, [fp, #-8]
     ee8:	e2833001 	add	r3, r3, #1
     eec:	e50b3008 	str	r3, [fp, #-8]
     ef0:	e51b3008 	ldr	r3, [fp, #-8]
     ef4:	e3530009 	cmp	r3, #9
     ef8:	9affffe7 	bls	e9c <sharedfd+0x138>
     efc:	e24b3028 	sub	r3, fp, #40	; 0x28
     f00:	e3a0200a 	mov	r2, #10
     f04:	e1a01003 	mov	r1, r3
     f08:	e51b0014 	ldr	r0, [fp, #-20]	; 0xffffffec
     f0c:	eb000db5 	bl	45e8 <read>
     f10:	e50b001c 	str	r0, [fp, #-28]	; 0xffffffe4
     f14:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     f18:	e3530000 	cmp	r3, #0
     f1c:	caffffdb 	bgt	e90 <sharedfd+0x12c>
     f20:	e51b0014 	ldr	r0, [fp, #-20]	; 0xffffffec
     f24:	eb000dc1 	bl	4630 <close>
     f28:	e59f0054 	ldr	r0, [pc, #84]	; f84 <sharedfd+0x220>
     f2c:	eb000dec 	bl	46e4 <unlink>
     f30:	e51b300c 	ldr	r3, [fp, #-12]
     f34:	e59f205c 	ldr	r2, [pc, #92]	; f98 <sharedfd+0x234>
     f38:	e1530002 	cmp	r3, r2
     f3c:	1a000007 	bne	f60 <sharedfd+0x1fc>
     f40:	e51b3010 	ldr	r3, [fp, #-16]
     f44:	e59f204c 	ldr	r2, [pc, #76]	; f98 <sharedfd+0x234>
     f48:	e1530002 	cmp	r3, r2
     f4c:	1a000003 	bne	f60 <sharedfd+0x1fc>
     f50:	e59f1044 	ldr	r1, [pc, #68]	; f9c <sharedfd+0x238>
     f54:	e3a00001 	mov	r0, #1
     f58:	eb000ea0 	bl	49e0 <printf>
     f5c:	ea000005 	b	f78 <sharedfd+0x214>
     f60:	e51b3010 	ldr	r3, [fp, #-16]
     f64:	e51b200c 	ldr	r2, [fp, #-12]
     f68:	e59f1030 	ldr	r1, [pc, #48]	; fa0 <sharedfd+0x23c>
     f6c:	e3a00001 	mov	r0, #1
     f70:	eb000e9a 	bl	49e0 <printf>
     f74:	eb000d80 	bl	457c <exit>
     f78:	e24bd004 	sub	sp, fp, #4
     f7c:	e8bd8800 	pop	{fp, pc}
     f80:	00005534 	.word	0x00005534
     f84:	00005544 	.word	0x00005544
     f88:	00000202 	.word	0x00000202
     f8c:	00005550 	.word	0x00005550
     f90:	0000557c 	.word	0x0000557c
     f94:	0000559c 	.word	0x0000559c
     f98:	00002710 	.word	0x00002710
     f9c:	000055c8 	.word	0x000055c8
     fa0:	000055d8 	.word	0x000055d8

00000fa4 <twofiles>:
     fa4:	e92d4800 	push	{fp, lr}
     fa8:	e28db004 	add	fp, sp, #4
     fac:	e24dd020 	sub	sp, sp, #32
     fb0:	e59f1264 	ldr	r1, [pc, #612]	; 121c <twofiles+0x278>
     fb4:	e3a00001 	mov	r0, #1
     fb8:	eb000e88 	bl	49e0 <printf>
     fbc:	e59f025c 	ldr	r0, [pc, #604]	; 1220 <twofiles+0x27c>
     fc0:	eb000dc7 	bl	46e4 <unlink>
     fc4:	e59f0258 	ldr	r0, [pc, #600]	; 1224 <twofiles+0x280>
     fc8:	eb000dc5 	bl	46e4 <unlink>
     fcc:	eb000d61 	bl	4558 <fork>
     fd0:	e50b0014 	str	r0, [fp, #-20]	; 0xffffffec
     fd4:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
     fd8:	e3530000 	cmp	r3, #0
     fdc:	aa000003 	bge	ff0 <twofiles+0x4c>
     fe0:	e59f1240 	ldr	r1, [pc, #576]	; 1228 <twofiles+0x284>
     fe4:	e3a00001 	mov	r0, #1
     fe8:	eb000e7c 	bl	49e0 <printf>
     fec:	eb000d62 	bl	457c <exit>
     ff0:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
     ff4:	e3530000 	cmp	r3, #0
     ff8:	0a000001 	beq	1004 <twofiles+0x60>
     ffc:	e59f321c 	ldr	r3, [pc, #540]	; 1220 <twofiles+0x27c>
    1000:	ea000000 	b	1008 <twofiles+0x64>
    1004:	e59f3218 	ldr	r3, [pc, #536]	; 1224 <twofiles+0x280>
    1008:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
    100c:	e59f1218 	ldr	r1, [pc, #536]	; 122c <twofiles+0x288>
    1010:	e51b0018 	ldr	r0, [fp, #-24]	; 0xffffffe8
    1014:	eb000da0 	bl	469c <open>
    1018:	e50b001c 	str	r0, [fp, #-28]	; 0xffffffe4
    101c:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
    1020:	e3530000 	cmp	r3, #0
    1024:	aa000003 	bge	1038 <twofiles+0x94>
    1028:	e59f1200 	ldr	r1, [pc, #512]	; 1230 <twofiles+0x28c>
    102c:	e3a00001 	mov	r0, #1
    1030:	eb000e6a 	bl	49e0 <printf>
    1034:	eb000d50 	bl	457c <exit>
    1038:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
    103c:	e3530000 	cmp	r3, #0
    1040:	0a000001 	beq	104c <twofiles+0xa8>
    1044:	e3a03070 	mov	r3, #112	; 0x70
    1048:	ea000000 	b	1050 <twofiles+0xac>
    104c:	e3a03063 	mov	r3, #99	; 0x63
    1050:	e3a02c02 	mov	r2, #512	; 0x200
    1054:	e1a01003 	mov	r1, r3
    1058:	e59f01d4 	ldr	r0, [pc, #468]	; 1234 <twofiles+0x290>
    105c:	eb000c55 	bl	41b8 <memset>
    1060:	e3a03000 	mov	r3, #0
    1064:	e50b3008 	str	r3, [fp, #-8]
    1068:	ea00000f 	b	10ac <twofiles+0x108>
    106c:	e3a02f7d 	mov	r2, #500	; 0x1f4
    1070:	e59f11bc 	ldr	r1, [pc, #444]	; 1234 <twofiles+0x290>
    1074:	e51b001c 	ldr	r0, [fp, #-28]	; 0xffffffe4
    1078:	eb000d63 	bl	460c <write>
    107c:	e50b0020 	str	r0, [fp, #-32]	; 0xffffffe0
    1080:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
    1084:	e3530f7d 	cmp	r3, #500	; 0x1f4
    1088:	0a000004 	beq	10a0 <twofiles+0xfc>
    108c:	e51b2020 	ldr	r2, [fp, #-32]	; 0xffffffe0
    1090:	e59f11a0 	ldr	r1, [pc, #416]	; 1238 <twofiles+0x294>
    1094:	e3a00001 	mov	r0, #1
    1098:	eb000e50 	bl	49e0 <printf>
    109c:	eb000d36 	bl	457c <exit>
    10a0:	e51b3008 	ldr	r3, [fp, #-8]
    10a4:	e2833001 	add	r3, r3, #1
    10a8:	e50b3008 	str	r3, [fp, #-8]
    10ac:	e51b3008 	ldr	r3, [fp, #-8]
    10b0:	e353000b 	cmp	r3, #11
    10b4:	daffffec 	ble	106c <twofiles+0xc8>
    10b8:	e51b001c 	ldr	r0, [fp, #-28]	; 0xffffffe4
    10bc:	eb000d5b 	bl	4630 <close>
    10c0:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
    10c4:	e3530000 	cmp	r3, #0
    10c8:	0a000003 	beq	10dc <twofiles+0x138>
    10cc:	eb000d33 	bl	45a0 <wait>
    10d0:	e3a03000 	mov	r3, #0
    10d4:	e50b3008 	str	r3, [fp, #-8]
    10d8:	ea000042 	b	11e8 <twofiles+0x244>
    10dc:	eb000d26 	bl	457c <exit>
    10e0:	e51b3008 	ldr	r3, [fp, #-8]
    10e4:	e3530000 	cmp	r3, #0
    10e8:	0a000001 	beq	10f4 <twofiles+0x150>
    10ec:	e59f312c 	ldr	r3, [pc, #300]	; 1220 <twofiles+0x27c>
    10f0:	ea000000 	b	10f8 <twofiles+0x154>
    10f4:	e59f3128 	ldr	r3, [pc, #296]	; 1224 <twofiles+0x280>
    10f8:	e3a01000 	mov	r1, #0
    10fc:	e1a00003 	mov	r0, r3
    1100:	eb000d65 	bl	469c <open>
    1104:	e50b001c 	str	r0, [fp, #-28]	; 0xffffffe4
    1108:	e3a03000 	mov	r3, #0
    110c:	e50b3010 	str	r3, [fp, #-16]
    1110:	ea00001e 	b	1190 <twofiles+0x1ec>
    1114:	e3a03000 	mov	r3, #0
    1118:	e50b300c 	str	r3, [fp, #-12]
    111c:	ea000013 	b	1170 <twofiles+0x1cc>
    1120:	e59f210c 	ldr	r2, [pc, #268]	; 1234 <twofiles+0x290>
    1124:	e51b300c 	ldr	r3, [fp, #-12]
    1128:	e0823003 	add	r3, r2, r3
    112c:	e5d33000 	ldrb	r3, [r3]
    1130:	e1a02003 	mov	r2, r3
    1134:	e51b3008 	ldr	r3, [fp, #-8]
    1138:	e3530000 	cmp	r3, #0
    113c:	0a000001 	beq	1148 <twofiles+0x1a4>
    1140:	e3a03070 	mov	r3, #112	; 0x70
    1144:	ea000000 	b	114c <twofiles+0x1a8>
    1148:	e3a03063 	mov	r3, #99	; 0x63
    114c:	e1530002 	cmp	r3, r2
    1150:	0a000003 	beq	1164 <twofiles+0x1c0>
    1154:	e59f10e0 	ldr	r1, [pc, #224]	; 123c <twofiles+0x298>
    1158:	e3a00001 	mov	r0, #1
    115c:	eb000e1f 	bl	49e0 <printf>
    1160:	eb000d05 	bl	457c <exit>
    1164:	e51b300c 	ldr	r3, [fp, #-12]
    1168:	e2833001 	add	r3, r3, #1
    116c:	e50b300c 	str	r3, [fp, #-12]
    1170:	e51b200c 	ldr	r2, [fp, #-12]
    1174:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
    1178:	e1520003 	cmp	r2, r3
    117c:	baffffe7 	blt	1120 <twofiles+0x17c>
    1180:	e51b2010 	ldr	r2, [fp, #-16]
    1184:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
    1188:	e0823003 	add	r3, r2, r3
    118c:	e50b3010 	str	r3, [fp, #-16]
    1190:	e3a02a02 	mov	r2, #8192	; 0x2000
    1194:	e59f1098 	ldr	r1, [pc, #152]	; 1234 <twofiles+0x290>
    1198:	e51b001c 	ldr	r0, [fp, #-28]	; 0xffffffe4
    119c:	eb000d11 	bl	45e8 <read>
    11a0:	e50b0020 	str	r0, [fp, #-32]	; 0xffffffe0
    11a4:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
    11a8:	e3530000 	cmp	r3, #0
    11ac:	caffffd8 	bgt	1114 <twofiles+0x170>
    11b0:	e51b001c 	ldr	r0, [fp, #-28]	; 0xffffffe4
    11b4:	eb000d1d 	bl	4630 <close>
    11b8:	e51b3010 	ldr	r3, [fp, #-16]
    11bc:	e59f207c 	ldr	r2, [pc, #124]	; 1240 <twofiles+0x29c>
    11c0:	e1530002 	cmp	r3, r2
    11c4:	0a000004 	beq	11dc <twofiles+0x238>
    11c8:	e51b2010 	ldr	r2, [fp, #-16]
    11cc:	e59f1070 	ldr	r1, [pc, #112]	; 1244 <twofiles+0x2a0>
    11d0:	e3a00001 	mov	r0, #1
    11d4:	eb000e01 	bl	49e0 <printf>
    11d8:	eb000ce7 	bl	457c <exit>
    11dc:	e51b3008 	ldr	r3, [fp, #-8]
    11e0:	e2833001 	add	r3, r3, #1
    11e4:	e50b3008 	str	r3, [fp, #-8]
    11e8:	e51b3008 	ldr	r3, [fp, #-8]
    11ec:	e3530001 	cmp	r3, #1
    11f0:	daffffba 	ble	10e0 <twofiles+0x13c>
    11f4:	e59f0024 	ldr	r0, [pc, #36]	; 1220 <twofiles+0x27c>
    11f8:	eb000d39 	bl	46e4 <unlink>
    11fc:	e59f0020 	ldr	r0, [pc, #32]	; 1224 <twofiles+0x280>
    1200:	eb000d37 	bl	46e4 <unlink>
    1204:	e59f103c 	ldr	r1, [pc, #60]	; 1248 <twofiles+0x2a4>
    1208:	e3a00001 	mov	r0, #1
    120c:	eb000df3 	bl	49e0 <printf>
    1210:	e1a00000 	nop			; (mov r0, r0)
    1214:	e24bd004 	sub	sp, fp, #4
    1218:	e8bd8800 	pop	{fp, pc}
    121c:	000055f0 	.word	0x000055f0
    1220:	00005600 	.word	0x00005600
    1224:	00005604 	.word	0x00005604
    1228:	000054d4 	.word	0x000054d4
    122c:	00000202 	.word	0x00000202
    1230:	00005608 	.word	0x00005608
    1234:	00006904 	.word	0x00006904
    1238:	00005618 	.word	0x00005618
    123c:	0000562c 	.word	0x0000562c
    1240:	00001770 	.word	0x00001770
    1244:	00005638 	.word	0x00005638
    1248:	0000564c 	.word	0x0000564c

0000124c <createdelete>:
    124c:	e92d4800 	push	{fp, lr}
    1250:	e28db004 	add	fp, sp, #4
    1254:	e24dd030 	sub	sp, sp, #48	; 0x30
    1258:	e59f1348 	ldr	r1, [pc, #840]	; 15a8 <createdelete+0x35c>
    125c:	e3a00001 	mov	r0, #1
    1260:	eb000dde 	bl	49e0 <printf>
    1264:	eb000cbb 	bl	4558 <fork>
    1268:	e50b000c 	str	r0, [fp, #-12]
    126c:	e51b300c 	ldr	r3, [fp, #-12]
    1270:	e3530000 	cmp	r3, #0
    1274:	aa000003 	bge	1288 <createdelete+0x3c>
    1278:	e59f132c 	ldr	r1, [pc, #812]	; 15ac <createdelete+0x360>
    127c:	e3a00001 	mov	r0, #1
    1280:	eb000dd6 	bl	49e0 <printf>
    1284:	eb000cbc 	bl	457c <exit>
    1288:	e51b300c 	ldr	r3, [fp, #-12]
    128c:	e3530000 	cmp	r3, #0
    1290:	0a000001 	beq	129c <createdelete+0x50>
    1294:	e3a03070 	mov	r3, #112	; 0x70
    1298:	ea000000 	b	12a0 <createdelete+0x54>
    129c:	e3a03063 	mov	r3, #99	; 0x63
    12a0:	e54b3030 	strb	r3, [fp, #-48]	; 0xffffffd0
    12a4:	e3a03000 	mov	r3, #0
    12a8:	e54b302e 	strb	r3, [fp, #-46]	; 0xffffffd2
    12ac:	e3a03000 	mov	r3, #0
    12b0:	e50b3008 	str	r3, [fp, #-8]
    12b4:	ea00002e 	b	1374 <createdelete+0x128>
    12b8:	e51b3008 	ldr	r3, [fp, #-8]
    12bc:	e6ef3073 	uxtb	r3, r3
    12c0:	e2833030 	add	r3, r3, #48	; 0x30
    12c4:	e6ef3073 	uxtb	r3, r3
    12c8:	e54b302f 	strb	r3, [fp, #-47]	; 0xffffffd1
    12cc:	e24b3030 	sub	r3, fp, #48	; 0x30
    12d0:	e59f12d8 	ldr	r1, [pc, #728]	; 15b0 <createdelete+0x364>
    12d4:	e1a00003 	mov	r0, r3
    12d8:	eb000cef 	bl	469c <open>
    12dc:	e50b0010 	str	r0, [fp, #-16]
    12e0:	e51b3010 	ldr	r3, [fp, #-16]
    12e4:	e3530000 	cmp	r3, #0
    12e8:	aa000003 	bge	12fc <createdelete+0xb0>
    12ec:	e59f12c0 	ldr	r1, [pc, #704]	; 15b4 <createdelete+0x368>
    12f0:	e3a00001 	mov	r0, #1
    12f4:	eb000db9 	bl	49e0 <printf>
    12f8:	eb000c9f 	bl	457c <exit>
    12fc:	e51b0010 	ldr	r0, [fp, #-16]
    1300:	eb000cca 	bl	4630 <close>
    1304:	e51b3008 	ldr	r3, [fp, #-8]
    1308:	e3530000 	cmp	r3, #0
    130c:	da000015 	ble	1368 <createdelete+0x11c>
    1310:	e51b3008 	ldr	r3, [fp, #-8]
    1314:	e2033001 	and	r3, r3, #1
    1318:	e3530000 	cmp	r3, #0
    131c:	1a000011 	bne	1368 <createdelete+0x11c>
    1320:	e51b3008 	ldr	r3, [fp, #-8]
    1324:	e1a02fa3 	lsr	r2, r3, #31
    1328:	e0823003 	add	r3, r2, r3
    132c:	e1a030c3 	asr	r3, r3, #1
    1330:	e6ef3073 	uxtb	r3, r3
    1334:	e2833030 	add	r3, r3, #48	; 0x30
    1338:	e6ef3073 	uxtb	r3, r3
    133c:	e54b302f 	strb	r3, [fp, #-47]	; 0xffffffd1
    1340:	e24b3030 	sub	r3, fp, #48	; 0x30
    1344:	e1a00003 	mov	r0, r3
    1348:	eb000ce5 	bl	46e4 <unlink>
    134c:	e1a03000 	mov	r3, r0
    1350:	e3530000 	cmp	r3, #0
    1354:	aa000003 	bge	1368 <createdelete+0x11c>
    1358:	e59f1258 	ldr	r1, [pc, #600]	; 15b8 <createdelete+0x36c>
    135c:	e3a00001 	mov	r0, #1
    1360:	eb000d9e 	bl	49e0 <printf>
    1364:	eb000c84 	bl	457c <exit>
    1368:	e51b3008 	ldr	r3, [fp, #-8]
    136c:	e2833001 	add	r3, r3, #1
    1370:	e50b3008 	str	r3, [fp, #-8]
    1374:	e51b3008 	ldr	r3, [fp, #-8]
    1378:	e3530013 	cmp	r3, #19
    137c:	daffffcd 	ble	12b8 <createdelete+0x6c>
    1380:	e51b300c 	ldr	r3, [fp, #-12]
    1384:	e3530000 	cmp	r3, #0
    1388:	1a000000 	bne	1390 <createdelete+0x144>
    138c:	eb000c7a 	bl	457c <exit>
    1390:	eb000c82 	bl	45a0 <wait>
    1394:	e3a03000 	mov	r3, #0
    1398:	e50b3008 	str	r3, [fp, #-8]
    139c:	ea000060 	b	1524 <createdelete+0x2d8>
    13a0:	e3a03070 	mov	r3, #112	; 0x70
    13a4:	e54b3030 	strb	r3, [fp, #-48]	; 0xffffffd0
    13a8:	e51b3008 	ldr	r3, [fp, #-8]
    13ac:	e6ef3073 	uxtb	r3, r3
    13b0:	e2833030 	add	r3, r3, #48	; 0x30
    13b4:	e6ef3073 	uxtb	r3, r3
    13b8:	e54b302f 	strb	r3, [fp, #-47]	; 0xffffffd1
    13bc:	e24b3030 	sub	r3, fp, #48	; 0x30
    13c0:	e3a01000 	mov	r1, #0
    13c4:	e1a00003 	mov	r0, r3
    13c8:	eb000cb3 	bl	469c <open>
    13cc:	e50b0010 	str	r0, [fp, #-16]
    13d0:	e51b3008 	ldr	r3, [fp, #-8]
    13d4:	e3530000 	cmp	r3, #0
    13d8:	0a000002 	beq	13e8 <createdelete+0x19c>
    13dc:	e51b3008 	ldr	r3, [fp, #-8]
    13e0:	e3530009 	cmp	r3, #9
    13e4:	da000008 	ble	140c <createdelete+0x1c0>
    13e8:	e51b3010 	ldr	r3, [fp, #-16]
    13ec:	e3530000 	cmp	r3, #0
    13f0:	aa000005 	bge	140c <createdelete+0x1c0>
    13f4:	e24b3030 	sub	r3, fp, #48	; 0x30
    13f8:	e1a02003 	mov	r2, r3
    13fc:	e59f11b8 	ldr	r1, [pc, #440]	; 15bc <createdelete+0x370>
    1400:	e3a00001 	mov	r0, #1
    1404:	eb000d75 	bl	49e0 <printf>
    1408:	eb000c5b 	bl	457c <exit>
    140c:	e51b3008 	ldr	r3, [fp, #-8]
    1410:	e3530000 	cmp	r3, #0
    1414:	da00000b 	ble	1448 <createdelete+0x1fc>
    1418:	e51b3008 	ldr	r3, [fp, #-8]
    141c:	e3530009 	cmp	r3, #9
    1420:	ca000008 	bgt	1448 <createdelete+0x1fc>
    1424:	e51b3010 	ldr	r3, [fp, #-16]
    1428:	e3530000 	cmp	r3, #0
    142c:	ba000005 	blt	1448 <createdelete+0x1fc>
    1430:	e24b3030 	sub	r3, fp, #48	; 0x30
    1434:	e1a02003 	mov	r2, r3
    1438:	e59f1180 	ldr	r1, [pc, #384]	; 15c0 <createdelete+0x374>
    143c:	e3a00001 	mov	r0, #1
    1440:	eb000d66 	bl	49e0 <printf>
    1444:	eb000c4c 	bl	457c <exit>
    1448:	e51b3010 	ldr	r3, [fp, #-16]
    144c:	e3530000 	cmp	r3, #0
    1450:	ba000001 	blt	145c <createdelete+0x210>
    1454:	e51b0010 	ldr	r0, [fp, #-16]
    1458:	eb000c74 	bl	4630 <close>
    145c:	e3a03063 	mov	r3, #99	; 0x63
    1460:	e54b3030 	strb	r3, [fp, #-48]	; 0xffffffd0
    1464:	e51b3008 	ldr	r3, [fp, #-8]
    1468:	e6ef3073 	uxtb	r3, r3
    146c:	e2833030 	add	r3, r3, #48	; 0x30
    1470:	e6ef3073 	uxtb	r3, r3
    1474:	e54b302f 	strb	r3, [fp, #-47]	; 0xffffffd1
    1478:	e24b3030 	sub	r3, fp, #48	; 0x30
    147c:	e3a01000 	mov	r1, #0
    1480:	e1a00003 	mov	r0, r3
    1484:	eb000c84 	bl	469c <open>
    1488:	e50b0010 	str	r0, [fp, #-16]
    148c:	e51b3008 	ldr	r3, [fp, #-8]
    1490:	e3530000 	cmp	r3, #0
    1494:	0a000002 	beq	14a4 <createdelete+0x258>
    1498:	e51b3008 	ldr	r3, [fp, #-8]
    149c:	e3530009 	cmp	r3, #9
    14a0:	da000008 	ble	14c8 <createdelete+0x27c>
    14a4:	e51b3010 	ldr	r3, [fp, #-16]
    14a8:	e3530000 	cmp	r3, #0
    14ac:	aa000005 	bge	14c8 <createdelete+0x27c>
    14b0:	e24b3030 	sub	r3, fp, #48	; 0x30
    14b4:	e1a02003 	mov	r2, r3
    14b8:	e59f10fc 	ldr	r1, [pc, #252]	; 15bc <createdelete+0x370>
    14bc:	e3a00001 	mov	r0, #1
    14c0:	eb000d46 	bl	49e0 <printf>
    14c4:	eb000c2c 	bl	457c <exit>
    14c8:	e51b3008 	ldr	r3, [fp, #-8]
    14cc:	e3530000 	cmp	r3, #0
    14d0:	da00000b 	ble	1504 <createdelete+0x2b8>
    14d4:	e51b3008 	ldr	r3, [fp, #-8]
    14d8:	e3530009 	cmp	r3, #9
    14dc:	ca000008 	bgt	1504 <createdelete+0x2b8>
    14e0:	e51b3010 	ldr	r3, [fp, #-16]
    14e4:	e3530000 	cmp	r3, #0
    14e8:	ba000005 	blt	1504 <createdelete+0x2b8>
    14ec:	e24b3030 	sub	r3, fp, #48	; 0x30
    14f0:	e1a02003 	mov	r2, r3
    14f4:	e59f10c4 	ldr	r1, [pc, #196]	; 15c0 <createdelete+0x374>
    14f8:	e3a00001 	mov	r0, #1
    14fc:	eb000d37 	bl	49e0 <printf>
    1500:	eb000c1d 	bl	457c <exit>
    1504:	e51b3010 	ldr	r3, [fp, #-16]
    1508:	e3530000 	cmp	r3, #0
    150c:	ba000001 	blt	1518 <createdelete+0x2cc>
    1510:	e51b0010 	ldr	r0, [fp, #-16]
    1514:	eb000c45 	bl	4630 <close>
    1518:	e51b3008 	ldr	r3, [fp, #-8]
    151c:	e2833001 	add	r3, r3, #1
    1520:	e50b3008 	str	r3, [fp, #-8]
    1524:	e51b3008 	ldr	r3, [fp, #-8]
    1528:	e3530013 	cmp	r3, #19
    152c:	daffff9b 	ble	13a0 <createdelete+0x154>
    1530:	e3a03000 	mov	r3, #0
    1534:	e50b3008 	str	r3, [fp, #-8]
    1538:	ea000011 	b	1584 <createdelete+0x338>
    153c:	e3a03070 	mov	r3, #112	; 0x70
    1540:	e54b3030 	strb	r3, [fp, #-48]	; 0xffffffd0
    1544:	e51b3008 	ldr	r3, [fp, #-8]
    1548:	e6ef3073 	uxtb	r3, r3
    154c:	e2833030 	add	r3, r3, #48	; 0x30
    1550:	e6ef3073 	uxtb	r3, r3
    1554:	e54b302f 	strb	r3, [fp, #-47]	; 0xffffffd1
    1558:	e24b3030 	sub	r3, fp, #48	; 0x30
    155c:	e1a00003 	mov	r0, r3
    1560:	eb000c5f 	bl	46e4 <unlink>
    1564:	e3a03063 	mov	r3, #99	; 0x63
    1568:	e54b3030 	strb	r3, [fp, #-48]	; 0xffffffd0
    156c:	e24b3030 	sub	r3, fp, #48	; 0x30
    1570:	e1a00003 	mov	r0, r3
    1574:	eb000c5a 	bl	46e4 <unlink>
    1578:	e51b3008 	ldr	r3, [fp, #-8]
    157c:	e2833001 	add	r3, r3, #1
    1580:	e50b3008 	str	r3, [fp, #-8]
    1584:	e51b3008 	ldr	r3, [fp, #-8]
    1588:	e3530013 	cmp	r3, #19
    158c:	daffffea 	ble	153c <createdelete+0x2f0>
    1590:	e59f102c 	ldr	r1, [pc, #44]	; 15c4 <createdelete+0x378>
    1594:	e3a00001 	mov	r0, #1
    1598:	eb000d10 	bl	49e0 <printf>
    159c:	e1a00000 	nop			; (mov r0, r0)
    15a0:	e24bd004 	sub	sp, fp, #4
    15a4:	e8bd8800 	pop	{fp, pc}
    15a8:	0000565c 	.word	0x0000565c
    15ac:	000054d4 	.word	0x000054d4
    15b0:	00000202 	.word	0x00000202
    15b4:	00005608 	.word	0x00005608
    15b8:	00005670 	.word	0x00005670
    15bc:	00005680 	.word	0x00005680
    15c0:	000056a4 	.word	0x000056a4
    15c4:	000056c4 	.word	0x000056c4

000015c8 <unlinkread>:
    15c8:	e92d4800 	push	{fp, lr}
    15cc:	e28db004 	add	fp, sp, #4
    15d0:	e24dd008 	sub	sp, sp, #8
    15d4:	e59f1160 	ldr	r1, [pc, #352]	; 173c <unlinkread+0x174>
    15d8:	e3a00001 	mov	r0, #1
    15dc:	eb000cff 	bl	49e0 <printf>
    15e0:	e59f1158 	ldr	r1, [pc, #344]	; 1740 <unlinkread+0x178>
    15e4:	e59f0158 	ldr	r0, [pc, #344]	; 1744 <unlinkread+0x17c>
    15e8:	eb000c2b 	bl	469c <open>
    15ec:	e50b0008 	str	r0, [fp, #-8]
    15f0:	e51b3008 	ldr	r3, [fp, #-8]
    15f4:	e3530000 	cmp	r3, #0
    15f8:	aa000003 	bge	160c <unlinkread+0x44>
    15fc:	e59f1144 	ldr	r1, [pc, #324]	; 1748 <unlinkread+0x180>
    1600:	e3a00001 	mov	r0, #1
    1604:	eb000cf5 	bl	49e0 <printf>
    1608:	eb000bdb 	bl	457c <exit>
    160c:	e3a02005 	mov	r2, #5
    1610:	e59f1134 	ldr	r1, [pc, #308]	; 174c <unlinkread+0x184>
    1614:	e51b0008 	ldr	r0, [fp, #-8]
    1618:	eb000bfb 	bl	460c <write>
    161c:	e51b0008 	ldr	r0, [fp, #-8]
    1620:	eb000c02 	bl	4630 <close>
    1624:	e3a01002 	mov	r1, #2
    1628:	e59f0114 	ldr	r0, [pc, #276]	; 1744 <unlinkread+0x17c>
    162c:	eb000c1a 	bl	469c <open>
    1630:	e50b0008 	str	r0, [fp, #-8]
    1634:	e51b3008 	ldr	r3, [fp, #-8]
    1638:	e3530000 	cmp	r3, #0
    163c:	aa000003 	bge	1650 <unlinkread+0x88>
    1640:	e59f1108 	ldr	r1, [pc, #264]	; 1750 <unlinkread+0x188>
    1644:	e3a00001 	mov	r0, #1
    1648:	eb000ce4 	bl	49e0 <printf>
    164c:	eb000bca 	bl	457c <exit>
    1650:	e59f00ec 	ldr	r0, [pc, #236]	; 1744 <unlinkread+0x17c>
    1654:	eb000c22 	bl	46e4 <unlink>
    1658:	e1a03000 	mov	r3, r0
    165c:	e3530000 	cmp	r3, #0
    1660:	0a000003 	beq	1674 <unlinkread+0xac>
    1664:	e59f10e8 	ldr	r1, [pc, #232]	; 1754 <unlinkread+0x18c>
    1668:	e3a00001 	mov	r0, #1
    166c:	eb000cdb 	bl	49e0 <printf>
    1670:	eb000bc1 	bl	457c <exit>
    1674:	e59f10c4 	ldr	r1, [pc, #196]	; 1740 <unlinkread+0x178>
    1678:	e59f00c4 	ldr	r0, [pc, #196]	; 1744 <unlinkread+0x17c>
    167c:	eb000c06 	bl	469c <open>
    1680:	e50b000c 	str	r0, [fp, #-12]
    1684:	e3a02003 	mov	r2, #3
    1688:	e59f10c8 	ldr	r1, [pc, #200]	; 1758 <unlinkread+0x190>
    168c:	e51b000c 	ldr	r0, [fp, #-12]
    1690:	eb000bdd 	bl	460c <write>
    1694:	e51b000c 	ldr	r0, [fp, #-12]
    1698:	eb000be4 	bl	4630 <close>
    169c:	e3a02a02 	mov	r2, #8192	; 0x2000
    16a0:	e59f10b4 	ldr	r1, [pc, #180]	; 175c <unlinkread+0x194>
    16a4:	e51b0008 	ldr	r0, [fp, #-8]
    16a8:	eb000bce 	bl	45e8 <read>
    16ac:	e1a03000 	mov	r3, r0
    16b0:	e3530005 	cmp	r3, #5
    16b4:	0a000003 	beq	16c8 <unlinkread+0x100>
    16b8:	e59f10a0 	ldr	r1, [pc, #160]	; 1760 <unlinkread+0x198>
    16bc:	e3a00001 	mov	r0, #1
    16c0:	eb000cc6 	bl	49e0 <printf>
    16c4:	eb000bac 	bl	457c <exit>
    16c8:	e59f308c 	ldr	r3, [pc, #140]	; 175c <unlinkread+0x194>
    16cc:	e5d33000 	ldrb	r3, [r3]
    16d0:	e3530068 	cmp	r3, #104	; 0x68
    16d4:	0a000003 	beq	16e8 <unlinkread+0x120>
    16d8:	e59f1084 	ldr	r1, [pc, #132]	; 1764 <unlinkread+0x19c>
    16dc:	e3a00001 	mov	r0, #1
    16e0:	eb000cbe 	bl	49e0 <printf>
    16e4:	eb000ba4 	bl	457c <exit>
    16e8:	e3a0200a 	mov	r2, #10
    16ec:	e59f1068 	ldr	r1, [pc, #104]	; 175c <unlinkread+0x194>
    16f0:	e51b0008 	ldr	r0, [fp, #-8]
    16f4:	eb000bc4 	bl	460c <write>
    16f8:	e1a03000 	mov	r3, r0
    16fc:	e353000a 	cmp	r3, #10
    1700:	0a000003 	beq	1714 <unlinkread+0x14c>
    1704:	e59f105c 	ldr	r1, [pc, #92]	; 1768 <unlinkread+0x1a0>
    1708:	e3a00001 	mov	r0, #1
    170c:	eb000cb3 	bl	49e0 <printf>
    1710:	eb000b99 	bl	457c <exit>
    1714:	e51b0008 	ldr	r0, [fp, #-8]
    1718:	eb000bc4 	bl	4630 <close>
    171c:	e59f0020 	ldr	r0, [pc, #32]	; 1744 <unlinkread+0x17c>
    1720:	eb000bef 	bl	46e4 <unlink>
    1724:	e59f1040 	ldr	r1, [pc, #64]	; 176c <unlinkread+0x1a4>
    1728:	e3a00001 	mov	r0, #1
    172c:	eb000cab 	bl	49e0 <printf>
    1730:	e1a00000 	nop			; (mov r0, r0)
    1734:	e24bd004 	sub	sp, fp, #4
    1738:	e8bd8800 	pop	{fp, pc}
    173c:	000056d8 	.word	0x000056d8
    1740:	00000202 	.word	0x00000202
    1744:	000056ec 	.word	0x000056ec
    1748:	000056f8 	.word	0x000056f8
    174c:	00005714 	.word	0x00005714
    1750:	0000571c 	.word	0x0000571c
    1754:	00005734 	.word	0x00005734
    1758:	00005750 	.word	0x00005750
    175c:	00006904 	.word	0x00006904
    1760:	00005754 	.word	0x00005754
    1764:	0000576c 	.word	0x0000576c
    1768:	00005784 	.word	0x00005784
    176c:	000057a0 	.word	0x000057a0

00001770 <linktest>:
    1770:	e92d4800 	push	{fp, lr}
    1774:	e28db004 	add	fp, sp, #4
    1778:	e24dd008 	sub	sp, sp, #8
    177c:	e59f11c4 	ldr	r1, [pc, #452]	; 1948 <linktest+0x1d8>
    1780:	e3a00001 	mov	r0, #1
    1784:	eb000c95 	bl	49e0 <printf>
    1788:	e59f01bc 	ldr	r0, [pc, #444]	; 194c <linktest+0x1dc>
    178c:	eb000bd4 	bl	46e4 <unlink>
    1790:	e59f01b8 	ldr	r0, [pc, #440]	; 1950 <linktest+0x1e0>
    1794:	eb000bd2 	bl	46e4 <unlink>
    1798:	e59f11b4 	ldr	r1, [pc, #436]	; 1954 <linktest+0x1e4>
    179c:	e59f01a8 	ldr	r0, [pc, #424]	; 194c <linktest+0x1dc>
    17a0:	eb000bbd 	bl	469c <open>
    17a4:	e50b0008 	str	r0, [fp, #-8]
    17a8:	e51b3008 	ldr	r3, [fp, #-8]
    17ac:	e3530000 	cmp	r3, #0
    17b0:	aa000003 	bge	17c4 <linktest+0x54>
    17b4:	e59f119c 	ldr	r1, [pc, #412]	; 1958 <linktest+0x1e8>
    17b8:	e3a00001 	mov	r0, #1
    17bc:	eb000c87 	bl	49e0 <printf>
    17c0:	eb000b6d 	bl	457c <exit>
    17c4:	e3a02005 	mov	r2, #5
    17c8:	e59f118c 	ldr	r1, [pc, #396]	; 195c <linktest+0x1ec>
    17cc:	e51b0008 	ldr	r0, [fp, #-8]
    17d0:	eb000b8d 	bl	460c <write>
    17d4:	e1a03000 	mov	r3, r0
    17d8:	e3530005 	cmp	r3, #5
    17dc:	0a000003 	beq	17f0 <linktest+0x80>
    17e0:	e59f1178 	ldr	r1, [pc, #376]	; 1960 <linktest+0x1f0>
    17e4:	e3a00001 	mov	r0, #1
    17e8:	eb000c7c 	bl	49e0 <printf>
    17ec:	eb000b62 	bl	457c <exit>
    17f0:	e51b0008 	ldr	r0, [fp, #-8]
    17f4:	eb000b8d 	bl	4630 <close>
    17f8:	e59f1150 	ldr	r1, [pc, #336]	; 1950 <linktest+0x1e0>
    17fc:	e59f0148 	ldr	r0, [pc, #328]	; 194c <linktest+0x1dc>
    1800:	eb000bc9 	bl	472c <link>
    1804:	e1a03000 	mov	r3, r0
    1808:	e3530000 	cmp	r3, #0
    180c:	aa000003 	bge	1820 <linktest+0xb0>
    1810:	e59f114c 	ldr	r1, [pc, #332]	; 1964 <linktest+0x1f4>
    1814:	e3a00001 	mov	r0, #1
    1818:	eb000c70 	bl	49e0 <printf>
    181c:	eb000b56 	bl	457c <exit>
    1820:	e59f0124 	ldr	r0, [pc, #292]	; 194c <linktest+0x1dc>
    1824:	eb000bae 	bl	46e4 <unlink>
    1828:	e3a01000 	mov	r1, #0
    182c:	e59f0118 	ldr	r0, [pc, #280]	; 194c <linktest+0x1dc>
    1830:	eb000b99 	bl	469c <open>
    1834:	e1a03000 	mov	r3, r0
    1838:	e3530000 	cmp	r3, #0
    183c:	ba000003 	blt	1850 <linktest+0xe0>
    1840:	e59f1120 	ldr	r1, [pc, #288]	; 1968 <linktest+0x1f8>
    1844:	e3a00001 	mov	r0, #1
    1848:	eb000c64 	bl	49e0 <printf>
    184c:	eb000b4a 	bl	457c <exit>
    1850:	e3a01000 	mov	r1, #0
    1854:	e59f00f4 	ldr	r0, [pc, #244]	; 1950 <linktest+0x1e0>
    1858:	eb000b8f 	bl	469c <open>
    185c:	e50b0008 	str	r0, [fp, #-8]
    1860:	e51b3008 	ldr	r3, [fp, #-8]
    1864:	e3530000 	cmp	r3, #0
    1868:	aa000003 	bge	187c <linktest+0x10c>
    186c:	e59f10f8 	ldr	r1, [pc, #248]	; 196c <linktest+0x1fc>
    1870:	e3a00001 	mov	r0, #1
    1874:	eb000c59 	bl	49e0 <printf>
    1878:	eb000b3f 	bl	457c <exit>
    187c:	e3a02a02 	mov	r2, #8192	; 0x2000
    1880:	e59f10e8 	ldr	r1, [pc, #232]	; 1970 <linktest+0x200>
    1884:	e51b0008 	ldr	r0, [fp, #-8]
    1888:	eb000b56 	bl	45e8 <read>
    188c:	e1a03000 	mov	r3, r0
    1890:	e3530005 	cmp	r3, #5
    1894:	0a000003 	beq	18a8 <linktest+0x138>
    1898:	e59f10d4 	ldr	r1, [pc, #212]	; 1974 <linktest+0x204>
    189c:	e3a00001 	mov	r0, #1
    18a0:	eb000c4e 	bl	49e0 <printf>
    18a4:	eb000b34 	bl	457c <exit>
    18a8:	e51b0008 	ldr	r0, [fp, #-8]
    18ac:	eb000b5f 	bl	4630 <close>
    18b0:	e59f1098 	ldr	r1, [pc, #152]	; 1950 <linktest+0x1e0>
    18b4:	e59f0094 	ldr	r0, [pc, #148]	; 1950 <linktest+0x1e0>
    18b8:	eb000b9b 	bl	472c <link>
    18bc:	e1a03000 	mov	r3, r0
    18c0:	e3530000 	cmp	r3, #0
    18c4:	ba000003 	blt	18d8 <linktest+0x168>
    18c8:	e59f10a8 	ldr	r1, [pc, #168]	; 1978 <linktest+0x208>
    18cc:	e3a00001 	mov	r0, #1
    18d0:	eb000c42 	bl	49e0 <printf>
    18d4:	eb000b28 	bl	457c <exit>
    18d8:	e59f0070 	ldr	r0, [pc, #112]	; 1950 <linktest+0x1e0>
    18dc:	eb000b80 	bl	46e4 <unlink>
    18e0:	e59f1064 	ldr	r1, [pc, #100]	; 194c <linktest+0x1dc>
    18e4:	e59f0064 	ldr	r0, [pc, #100]	; 1950 <linktest+0x1e0>
    18e8:	eb000b8f 	bl	472c <link>
    18ec:	e1a03000 	mov	r3, r0
    18f0:	e3530000 	cmp	r3, #0
    18f4:	ba000003 	blt	1908 <linktest+0x198>
    18f8:	e59f107c 	ldr	r1, [pc, #124]	; 197c <linktest+0x20c>
    18fc:	e3a00001 	mov	r0, #1
    1900:	eb000c36 	bl	49e0 <printf>
    1904:	eb000b1c 	bl	457c <exit>
    1908:	e59f103c 	ldr	r1, [pc, #60]	; 194c <linktest+0x1dc>
    190c:	e59f006c 	ldr	r0, [pc, #108]	; 1980 <linktest+0x210>
    1910:	eb000b85 	bl	472c <link>
    1914:	e1a03000 	mov	r3, r0
    1918:	e3530000 	cmp	r3, #0
    191c:	ba000003 	blt	1930 <linktest+0x1c0>
    1920:	e59f105c 	ldr	r1, [pc, #92]	; 1984 <linktest+0x214>
    1924:	e3a00001 	mov	r0, #1
    1928:	eb000c2c 	bl	49e0 <printf>
    192c:	eb000b12 	bl	457c <exit>
    1930:	e59f1050 	ldr	r1, [pc, #80]	; 1988 <linktest+0x218>
    1934:	e3a00001 	mov	r0, #1
    1938:	eb000c28 	bl	49e0 <printf>
    193c:	e1a00000 	nop			; (mov r0, r0)
    1940:	e24bd004 	sub	sp, fp, #4
    1944:	e8bd8800 	pop	{fp, pc}
    1948:	000057b0 	.word	0x000057b0
    194c:	000057bc 	.word	0x000057bc
    1950:	000057c0 	.word	0x000057c0
    1954:	00000202 	.word	0x00000202
    1958:	000057c4 	.word	0x000057c4
    195c:	00005714 	.word	0x00005714
    1960:	000057d8 	.word	0x000057d8
    1964:	000057ec 	.word	0x000057ec
    1968:	00005804 	.word	0x00005804
    196c:	0000582c 	.word	0x0000582c
    1970:	00006904 	.word	0x00006904
    1974:	00005840 	.word	0x00005840
    1978:	00005854 	.word	0x00005854
    197c:	00005874 	.word	0x00005874
    1980:	00005898 	.word	0x00005898
    1984:	0000589c 	.word	0x0000589c
    1988:	000058b8 	.word	0x000058b8

0000198c <concreate>:
    198c:	e92d4800 	push	{fp, lr}
    1990:	e28db004 	add	fp, sp, #4
    1994:	e24dd050 	sub	sp, sp, #80	; 0x50
    1998:	e59f141c 	ldr	r1, [pc, #1052]	; 1dbc <concreate+0x430>
    199c:	e3a00001 	mov	r0, #1
    19a0:	eb000c0e 	bl	49e0 <printf>
    19a4:	e3a03043 	mov	r3, #67	; 0x43
    19a8:	e54b3018 	strb	r3, [fp, #-24]	; 0xffffffe8
    19ac:	e3a03000 	mov	r3, #0
    19b0:	e54b3016 	strb	r3, [fp, #-22]	; 0xffffffea
    19b4:	e3a03000 	mov	r3, #0
    19b8:	e50b3008 	str	r3, [fp, #-8]
    19bc:	ea000048 	b	1ae4 <concreate+0x158>
    19c0:	e51b3008 	ldr	r3, [fp, #-8]
    19c4:	e6ef3073 	uxtb	r3, r3
    19c8:	e2833030 	add	r3, r3, #48	; 0x30
    19cc:	e6ef3073 	uxtb	r3, r3
    19d0:	e54b3017 	strb	r3, [fp, #-23]	; 0xffffffe9
    19d4:	e24b3018 	sub	r3, fp, #24
    19d8:	e1a00003 	mov	r0, r3
    19dc:	eb000b40 	bl	46e4 <unlink>
    19e0:	eb000adc 	bl	4558 <fork>
    19e4:	e50b0014 	str	r0, [fp, #-20]	; 0xffffffec
    19e8:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
    19ec:	e3530000 	cmp	r3, #0
    19f0:	0a00000f 	beq	1a34 <concreate+0xa8>
    19f4:	e51b1008 	ldr	r1, [fp, #-8]
    19f8:	e59f33c0 	ldr	r3, [pc, #960]	; 1dc0 <concreate+0x434>
    19fc:	e0c23193 	smull	r3, r2, r3, r1
    1a00:	e1a03fc1 	asr	r3, r1, #31
    1a04:	e0422003 	sub	r2, r2, r3
    1a08:	e1a03002 	mov	r3, r2
    1a0c:	e1a03083 	lsl	r3, r3, #1
    1a10:	e0833002 	add	r3, r3, r2
    1a14:	e0412003 	sub	r2, r1, r3
    1a18:	e3520001 	cmp	r2, #1
    1a1c:	1a000004 	bne	1a34 <concreate+0xa8>
    1a20:	e24b3018 	sub	r3, fp, #24
    1a24:	e1a01003 	mov	r1, r3
    1a28:	e59f0394 	ldr	r0, [pc, #916]	; 1dc4 <concreate+0x438>
    1a2c:	eb000b3e 	bl	472c <link>
    1a30:	ea000023 	b	1ac4 <concreate+0x138>
    1a34:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
    1a38:	e3530000 	cmp	r3, #0
    1a3c:	1a000010 	bne	1a84 <concreate+0xf8>
    1a40:	e51b1008 	ldr	r1, [fp, #-8]
    1a44:	e59f337c 	ldr	r3, [pc, #892]	; 1dc8 <concreate+0x43c>
    1a48:	e0c32193 	smull	r2, r3, r3, r1
    1a4c:	e1a020c3 	asr	r2, r3, #1
    1a50:	e1a03fc1 	asr	r3, r1, #31
    1a54:	e0422003 	sub	r2, r2, r3
    1a58:	e1a03002 	mov	r3, r2
    1a5c:	e1a03103 	lsl	r3, r3, #2
    1a60:	e0833002 	add	r3, r3, r2
    1a64:	e0412003 	sub	r2, r1, r3
    1a68:	e3520001 	cmp	r2, #1
    1a6c:	1a000004 	bne	1a84 <concreate+0xf8>
    1a70:	e24b3018 	sub	r3, fp, #24
    1a74:	e1a01003 	mov	r1, r3
    1a78:	e59f0344 	ldr	r0, [pc, #836]	; 1dc4 <concreate+0x438>
    1a7c:	eb000b2a 	bl	472c <link>
    1a80:	ea00000f 	b	1ac4 <concreate+0x138>
    1a84:	e24b3018 	sub	r3, fp, #24
    1a88:	e59f133c 	ldr	r1, [pc, #828]	; 1dcc <concreate+0x440>
    1a8c:	e1a00003 	mov	r0, r3
    1a90:	eb000b01 	bl	469c <open>
    1a94:	e50b0010 	str	r0, [fp, #-16]
    1a98:	e51b3010 	ldr	r3, [fp, #-16]
    1a9c:	e3530000 	cmp	r3, #0
    1aa0:	aa000005 	bge	1abc <concreate+0x130>
    1aa4:	e24b3018 	sub	r3, fp, #24
    1aa8:	e1a02003 	mov	r2, r3
    1aac:	e59f131c 	ldr	r1, [pc, #796]	; 1dd0 <concreate+0x444>
    1ab0:	e3a00001 	mov	r0, #1
    1ab4:	eb000bc9 	bl	49e0 <printf>
    1ab8:	eb000aaf 	bl	457c <exit>
    1abc:	e51b0010 	ldr	r0, [fp, #-16]
    1ac0:	eb000ada 	bl	4630 <close>
    1ac4:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
    1ac8:	e3530000 	cmp	r3, #0
    1acc:	1a000000 	bne	1ad4 <concreate+0x148>
    1ad0:	eb000aa9 	bl	457c <exit>
    1ad4:	eb000ab1 	bl	45a0 <wait>
    1ad8:	e51b3008 	ldr	r3, [fp, #-8]
    1adc:	e2833001 	add	r3, r3, #1
    1ae0:	e50b3008 	str	r3, [fp, #-8]
    1ae4:	e51b3008 	ldr	r3, [fp, #-8]
    1ae8:	e3530027 	cmp	r3, #39	; 0x27
    1aec:	daffffb3 	ble	19c0 <concreate+0x34>
    1af0:	e24b3040 	sub	r3, fp, #64	; 0x40
    1af4:	e3a02028 	mov	r2, #40	; 0x28
    1af8:	e3a01000 	mov	r1, #0
    1afc:	e1a00003 	mov	r0, r3
    1b00:	eb0009ac 	bl	41b8 <memset>
    1b04:	e3a01000 	mov	r1, #0
    1b08:	e59f02c4 	ldr	r0, [pc, #708]	; 1dd4 <concreate+0x448>
    1b0c:	eb000ae2 	bl	469c <open>
    1b10:	e50b0010 	str	r0, [fp, #-16]
    1b14:	e3a03000 	mov	r3, #0
    1b18:	e50b300c 	str	r3, [fp, #-12]
    1b1c:	ea00002e 	b	1bdc <concreate+0x250>
    1b20:	e15b35b0 	ldrh	r3, [fp, #-80]	; 0xffffffb0
    1b24:	e3530000 	cmp	r3, #0
    1b28:	1a000000 	bne	1b30 <concreate+0x1a4>
    1b2c:	ea00002a 	b	1bdc <concreate+0x250>
    1b30:	e55b304e 	ldrb	r3, [fp, #-78]	; 0xffffffb2
    1b34:	e3530043 	cmp	r3, #67	; 0x43
    1b38:	1a000027 	bne	1bdc <concreate+0x250>
    1b3c:	e55b304c 	ldrb	r3, [fp, #-76]	; 0xffffffb4
    1b40:	e3530000 	cmp	r3, #0
    1b44:	1a000024 	bne	1bdc <concreate+0x250>
    1b48:	e55b304d 	ldrb	r3, [fp, #-77]	; 0xffffffb3
    1b4c:	e2433030 	sub	r3, r3, #48	; 0x30
    1b50:	e50b3008 	str	r3, [fp, #-8]
    1b54:	e51b3008 	ldr	r3, [fp, #-8]
    1b58:	e3530000 	cmp	r3, #0
    1b5c:	ba000002 	blt	1b6c <concreate+0x1e0>
    1b60:	e51b3008 	ldr	r3, [fp, #-8]
    1b64:	e3530027 	cmp	r3, #39	; 0x27
    1b68:	9a000006 	bls	1b88 <concreate+0x1fc>
    1b6c:	e24b3050 	sub	r3, fp, #80	; 0x50
    1b70:	e2833002 	add	r3, r3, #2
    1b74:	e1a02003 	mov	r2, r3
    1b78:	e59f1258 	ldr	r1, [pc, #600]	; 1dd8 <concreate+0x44c>
    1b7c:	e3a00001 	mov	r0, #1
    1b80:	eb000b96 	bl	49e0 <printf>
    1b84:	eb000a7c 	bl	457c <exit>
    1b88:	e24b2040 	sub	r2, fp, #64	; 0x40
    1b8c:	e51b3008 	ldr	r3, [fp, #-8]
    1b90:	e0823003 	add	r3, r2, r3
    1b94:	e5d33000 	ldrb	r3, [r3]
    1b98:	e3530000 	cmp	r3, #0
    1b9c:	0a000006 	beq	1bbc <concreate+0x230>
    1ba0:	e24b3050 	sub	r3, fp, #80	; 0x50
    1ba4:	e2833002 	add	r3, r3, #2
    1ba8:	e1a02003 	mov	r2, r3
    1bac:	e59f1228 	ldr	r1, [pc, #552]	; 1ddc <concreate+0x450>
    1bb0:	e3a00001 	mov	r0, #1
    1bb4:	eb000b89 	bl	49e0 <printf>
    1bb8:	eb000a6f 	bl	457c <exit>
    1bbc:	e24b2040 	sub	r2, fp, #64	; 0x40
    1bc0:	e51b3008 	ldr	r3, [fp, #-8]
    1bc4:	e0823003 	add	r3, r2, r3
    1bc8:	e3a02001 	mov	r2, #1
    1bcc:	e5c32000 	strb	r2, [r3]
    1bd0:	e51b300c 	ldr	r3, [fp, #-12]
    1bd4:	e2833001 	add	r3, r3, #1
    1bd8:	e50b300c 	str	r3, [fp, #-12]
    1bdc:	e24b3050 	sub	r3, fp, #80	; 0x50
    1be0:	e3a02010 	mov	r2, #16
    1be4:	e1a01003 	mov	r1, r3
    1be8:	e51b0010 	ldr	r0, [fp, #-16]
    1bec:	eb000a7d 	bl	45e8 <read>
    1bf0:	e1a03000 	mov	r3, r0
    1bf4:	e3530000 	cmp	r3, #0
    1bf8:	caffffc8 	bgt	1b20 <concreate+0x194>
    1bfc:	e51b0010 	ldr	r0, [fp, #-16]
    1c00:	eb000a8a 	bl	4630 <close>
    1c04:	e51b300c 	ldr	r3, [fp, #-12]
    1c08:	e3530028 	cmp	r3, #40	; 0x28
    1c0c:	0a000003 	beq	1c20 <concreate+0x294>
    1c10:	e59f11c8 	ldr	r1, [pc, #456]	; 1de0 <concreate+0x454>
    1c14:	e3a00001 	mov	r0, #1
    1c18:	eb000b70 	bl	49e0 <printf>
    1c1c:	eb000a56 	bl	457c <exit>
    1c20:	e3a03000 	mov	r3, #0
    1c24:	e50b3008 	str	r3, [fp, #-8]
    1c28:	ea00005a 	b	1d98 <concreate+0x40c>
    1c2c:	e51b3008 	ldr	r3, [fp, #-8]
    1c30:	e6ef3073 	uxtb	r3, r3
    1c34:	e2833030 	add	r3, r3, #48	; 0x30
    1c38:	e6ef3073 	uxtb	r3, r3
    1c3c:	e54b3017 	strb	r3, [fp, #-23]	; 0xffffffe9
    1c40:	eb000a44 	bl	4558 <fork>
    1c44:	e50b0014 	str	r0, [fp, #-20]	; 0xffffffec
    1c48:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
    1c4c:	e3530000 	cmp	r3, #0
    1c50:	aa000003 	bge	1c64 <concreate+0x2d8>
    1c54:	e59f1188 	ldr	r1, [pc, #392]	; 1de4 <concreate+0x458>
    1c58:	e3a00001 	mov	r0, #1
    1c5c:	eb000b5f 	bl	49e0 <printf>
    1c60:	eb000a45 	bl	457c <exit>
    1c64:	e51b1008 	ldr	r1, [fp, #-8]
    1c68:	e59f3150 	ldr	r3, [pc, #336]	; 1dc0 <concreate+0x434>
    1c6c:	e0c23193 	smull	r3, r2, r3, r1
    1c70:	e1a03fc1 	asr	r3, r1, #31
    1c74:	e0422003 	sub	r2, r2, r3
    1c78:	e1a03002 	mov	r3, r2
    1c7c:	e1a03083 	lsl	r3, r3, #1
    1c80:	e0833002 	add	r3, r3, r2
    1c84:	e0412003 	sub	r2, r1, r3
    1c88:	e3520000 	cmp	r2, #0
    1c8c:	1a000002 	bne	1c9c <concreate+0x310>
    1c90:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
    1c94:	e3530000 	cmp	r3, #0
    1c98:	0a00000d 	beq	1cd4 <concreate+0x348>
    1c9c:	e51b1008 	ldr	r1, [fp, #-8]
    1ca0:	e59f3118 	ldr	r3, [pc, #280]	; 1dc0 <concreate+0x434>
    1ca4:	e0c23193 	smull	r3, r2, r3, r1
    1ca8:	e1a03fc1 	asr	r3, r1, #31
    1cac:	e0422003 	sub	r2, r2, r3
    1cb0:	e1a03002 	mov	r3, r2
    1cb4:	e1a03083 	lsl	r3, r3, #1
    1cb8:	e0833002 	add	r3, r3, r2
    1cbc:	e0412003 	sub	r2, r1, r3
    1cc0:	e3520001 	cmp	r2, #1
    1cc4:	1a00001f 	bne	1d48 <concreate+0x3bc>
    1cc8:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
    1ccc:	e3530000 	cmp	r3, #0
    1cd0:	0a00001c 	beq	1d48 <concreate+0x3bc>
    1cd4:	e24b3018 	sub	r3, fp, #24
    1cd8:	e3a01000 	mov	r1, #0
    1cdc:	e1a00003 	mov	r0, r3
    1ce0:	eb000a6d 	bl	469c <open>
    1ce4:	e1a03000 	mov	r3, r0
    1ce8:	e1a00003 	mov	r0, r3
    1cec:	eb000a4f 	bl	4630 <close>
    1cf0:	e24b3018 	sub	r3, fp, #24
    1cf4:	e3a01000 	mov	r1, #0
    1cf8:	e1a00003 	mov	r0, r3
    1cfc:	eb000a66 	bl	469c <open>
    1d00:	e1a03000 	mov	r3, r0
    1d04:	e1a00003 	mov	r0, r3
    1d08:	eb000a48 	bl	4630 <close>
    1d0c:	e24b3018 	sub	r3, fp, #24
    1d10:	e3a01000 	mov	r1, #0
    1d14:	e1a00003 	mov	r0, r3
    1d18:	eb000a5f 	bl	469c <open>
    1d1c:	e1a03000 	mov	r3, r0
    1d20:	e1a00003 	mov	r0, r3
    1d24:	eb000a41 	bl	4630 <close>
    1d28:	e24b3018 	sub	r3, fp, #24
    1d2c:	e3a01000 	mov	r1, #0
    1d30:	e1a00003 	mov	r0, r3
    1d34:	eb000a58 	bl	469c <open>
    1d38:	e1a03000 	mov	r3, r0
    1d3c:	e1a00003 	mov	r0, r3
    1d40:	eb000a3a 	bl	4630 <close>
    1d44:	ea00000b 	b	1d78 <concreate+0x3ec>
    1d48:	e24b3018 	sub	r3, fp, #24
    1d4c:	e1a00003 	mov	r0, r3
    1d50:	eb000a63 	bl	46e4 <unlink>
    1d54:	e24b3018 	sub	r3, fp, #24
    1d58:	e1a00003 	mov	r0, r3
    1d5c:	eb000a60 	bl	46e4 <unlink>
    1d60:	e24b3018 	sub	r3, fp, #24
    1d64:	e1a00003 	mov	r0, r3
    1d68:	eb000a5d 	bl	46e4 <unlink>
    1d6c:	e24b3018 	sub	r3, fp, #24
    1d70:	e1a00003 	mov	r0, r3
    1d74:	eb000a5a 	bl	46e4 <unlink>
    1d78:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
    1d7c:	e3530000 	cmp	r3, #0
    1d80:	1a000000 	bne	1d88 <concreate+0x3fc>
    1d84:	eb0009fc 	bl	457c <exit>
    1d88:	eb000a04 	bl	45a0 <wait>
    1d8c:	e51b3008 	ldr	r3, [fp, #-8]
    1d90:	e2833001 	add	r3, r3, #1
    1d94:	e50b3008 	str	r3, [fp, #-8]
    1d98:	e51b3008 	ldr	r3, [fp, #-8]
    1d9c:	e3530027 	cmp	r3, #39	; 0x27
    1da0:	daffffa1 	ble	1c2c <concreate+0x2a0>
    1da4:	e59f103c 	ldr	r1, [pc, #60]	; 1de8 <concreate+0x45c>
    1da8:	e3a00001 	mov	r0, #1
    1dac:	eb000b0b 	bl	49e0 <printf>
    1db0:	e1a00000 	nop			; (mov r0, r0)
    1db4:	e24bd004 	sub	sp, fp, #4
    1db8:	e8bd8800 	pop	{fp, pc}
    1dbc:	000058c8 	.word	0x000058c8
    1dc0:	55555556 	.word	0x55555556
    1dc4:	000058d8 	.word	0x000058d8
    1dc8:	66666667 	.word	0x66666667
    1dcc:	00000202 	.word	0x00000202
    1dd0:	000058dc 	.word	0x000058dc
    1dd4:	00005898 	.word	0x00005898
    1dd8:	000058f8 	.word	0x000058f8
    1ddc:	00005914 	.word	0x00005914
    1de0:	00005934 	.word	0x00005934
    1de4:	000054d4 	.word	0x000054d4
    1de8:	00005968 	.word	0x00005968

00001dec <linkunlink>:
    1dec:	e92d4800 	push	{fp, lr}
    1df0:	e28db004 	add	fp, sp, #4
    1df4:	e24dd010 	sub	sp, sp, #16
    1df8:	e59f113c 	ldr	r1, [pc, #316]	; 1f3c <linkunlink+0x150>
    1dfc:	e3a00001 	mov	r0, #1
    1e00:	eb000af6 	bl	49e0 <printf>
    1e04:	e59f0134 	ldr	r0, [pc, #308]	; 1f40 <linkunlink+0x154>
    1e08:	eb000a35 	bl	46e4 <unlink>
    1e0c:	eb0009d1 	bl	4558 <fork>
    1e10:	e50b0010 	str	r0, [fp, #-16]
    1e14:	e51b3010 	ldr	r3, [fp, #-16]
    1e18:	e3530000 	cmp	r3, #0
    1e1c:	aa000003 	bge	1e30 <linkunlink+0x44>
    1e20:	e59f111c 	ldr	r1, [pc, #284]	; 1f44 <linkunlink+0x158>
    1e24:	e3a00001 	mov	r0, #1
    1e28:	eb000aec 	bl	49e0 <printf>
    1e2c:	eb0009d2 	bl	457c <exit>
    1e30:	e51b3010 	ldr	r3, [fp, #-16]
    1e34:	e3530000 	cmp	r3, #0
    1e38:	0a000001 	beq	1e44 <linkunlink+0x58>
    1e3c:	e3a03001 	mov	r3, #1
    1e40:	ea000000 	b	1e48 <linkunlink+0x5c>
    1e44:	e3a03061 	mov	r3, #97	; 0x61
    1e48:	e50b300c 	str	r3, [fp, #-12]
    1e4c:	e3a03000 	mov	r3, #0
    1e50:	e50b3008 	str	r3, [fp, #-8]
    1e54:	ea000029 	b	1f00 <linkunlink+0x114>
    1e58:	e51b300c 	ldr	r3, [fp, #-12]
    1e5c:	e59f20e4 	ldr	r2, [pc, #228]	; 1f48 <linkunlink+0x15c>
    1e60:	e0030392 	mul	r3, r2, r3
    1e64:	e2833a03 	add	r3, r3, #12288	; 0x3000
    1e68:	e2833039 	add	r3, r3, #57	; 0x39
    1e6c:	e50b300c 	str	r3, [fp, #-12]
    1e70:	e51b100c 	ldr	r1, [fp, #-12]
    1e74:	e59f30d0 	ldr	r3, [pc, #208]	; 1f4c <linkunlink+0x160>
    1e78:	e0832193 	umull	r2, r3, r3, r1
    1e7c:	e1a020a3 	lsr	r2, r3, #1
    1e80:	e1a03002 	mov	r3, r2
    1e84:	e1a03083 	lsl	r3, r3, #1
    1e88:	e0833002 	add	r3, r3, r2
    1e8c:	e0412003 	sub	r2, r1, r3
    1e90:	e3520000 	cmp	r2, #0
    1e94:	1a000006 	bne	1eb4 <linkunlink+0xc8>
    1e98:	e59f10b0 	ldr	r1, [pc, #176]	; 1f50 <linkunlink+0x164>
    1e9c:	e59f009c 	ldr	r0, [pc, #156]	; 1f40 <linkunlink+0x154>
    1ea0:	eb0009fd 	bl	469c <open>
    1ea4:	e1a03000 	mov	r3, r0
    1ea8:	e1a00003 	mov	r0, r3
    1eac:	eb0009df 	bl	4630 <close>
    1eb0:	ea00000f 	b	1ef4 <linkunlink+0x108>
    1eb4:	e51b100c 	ldr	r1, [fp, #-12]
    1eb8:	e59f308c 	ldr	r3, [pc, #140]	; 1f4c <linkunlink+0x160>
    1ebc:	e0832193 	umull	r2, r3, r3, r1
    1ec0:	e1a020a3 	lsr	r2, r3, #1
    1ec4:	e1a03002 	mov	r3, r2
    1ec8:	e1a03083 	lsl	r3, r3, #1
    1ecc:	e0833002 	add	r3, r3, r2
    1ed0:	e0412003 	sub	r2, r1, r3
    1ed4:	e3520001 	cmp	r2, #1
    1ed8:	1a000003 	bne	1eec <linkunlink+0x100>
    1edc:	e59f105c 	ldr	r1, [pc, #92]	; 1f40 <linkunlink+0x154>
    1ee0:	e59f006c 	ldr	r0, [pc, #108]	; 1f54 <linkunlink+0x168>
    1ee4:	eb000a10 	bl	472c <link>
    1ee8:	ea000001 	b	1ef4 <linkunlink+0x108>
    1eec:	e59f004c 	ldr	r0, [pc, #76]	; 1f40 <linkunlink+0x154>
    1ef0:	eb0009fb 	bl	46e4 <unlink>
    1ef4:	e51b3008 	ldr	r3, [fp, #-8]
    1ef8:	e2833001 	add	r3, r3, #1
    1efc:	e50b3008 	str	r3, [fp, #-8]
    1f00:	e51b3008 	ldr	r3, [fp, #-8]
    1f04:	e3530063 	cmp	r3, #99	; 0x63
    1f08:	daffffd2 	ble	1e58 <linkunlink+0x6c>
    1f0c:	e51b3010 	ldr	r3, [fp, #-16]
    1f10:	e3530000 	cmp	r3, #0
    1f14:	0a000001 	beq	1f20 <linkunlink+0x134>
    1f18:	eb0009a0 	bl	45a0 <wait>
    1f1c:	ea000000 	b	1f24 <linkunlink+0x138>
    1f20:	eb000995 	bl	457c <exit>
    1f24:	e59f102c 	ldr	r1, [pc, #44]	; 1f58 <linkunlink+0x16c>
    1f28:	e3a00001 	mov	r0, #1
    1f2c:	eb000aab 	bl	49e0 <printf>
    1f30:	e1a00000 	nop			; (mov r0, r0)
    1f34:	e24bd004 	sub	sp, fp, #4
    1f38:	e8bd8800 	pop	{fp, pc}
    1f3c:	00005978 	.word	0x00005978
    1f40:	00005484 	.word	0x00005484
    1f44:	000054d4 	.word	0x000054d4
    1f48:	41c64e6d 	.word	0x41c64e6d
    1f4c:	aaaaaaab 	.word	0xaaaaaaab
    1f50:	00000202 	.word	0x00000202
    1f54:	0000598c 	.word	0x0000598c
    1f58:	00005990 	.word	0x00005990

00001f5c <bigdir>:
    1f5c:	e92d4800 	push	{fp, lr}
    1f60:	e28db004 	add	fp, sp, #4
    1f64:	e24dd018 	sub	sp, sp, #24
    1f68:	e59f11b4 	ldr	r1, [pc, #436]	; 2124 <bigdir+0x1c8>
    1f6c:	e3a00001 	mov	r0, #1
    1f70:	eb000a9a 	bl	49e0 <printf>
    1f74:	e59f01ac 	ldr	r0, [pc, #428]	; 2128 <bigdir+0x1cc>
    1f78:	eb0009d9 	bl	46e4 <unlink>
    1f7c:	e3a01c02 	mov	r1, #512	; 0x200
    1f80:	e59f01a0 	ldr	r0, [pc, #416]	; 2128 <bigdir+0x1cc>
    1f84:	eb0009c4 	bl	469c <open>
    1f88:	e50b000c 	str	r0, [fp, #-12]
    1f8c:	e51b300c 	ldr	r3, [fp, #-12]
    1f90:	e3530000 	cmp	r3, #0
    1f94:	aa000003 	bge	1fa8 <bigdir+0x4c>
    1f98:	e59f118c 	ldr	r1, [pc, #396]	; 212c <bigdir+0x1d0>
    1f9c:	e3a00001 	mov	r0, #1
    1fa0:	eb000a8e 	bl	49e0 <printf>
    1fa4:	eb000974 	bl	457c <exit>
    1fa8:	e51b000c 	ldr	r0, [fp, #-12]
    1fac:	eb00099f 	bl	4630 <close>
    1fb0:	e3a03000 	mov	r3, #0
    1fb4:	e50b3008 	str	r3, [fp, #-8]
    1fb8:	ea000024 	b	2050 <bigdir+0xf4>
    1fbc:	e3a03078 	mov	r3, #120	; 0x78
    1fc0:	e54b3018 	strb	r3, [fp, #-24]	; 0xffffffe8
    1fc4:	e51b3008 	ldr	r3, [fp, #-8]
    1fc8:	e283203f 	add	r2, r3, #63	; 0x3f
    1fcc:	e3530000 	cmp	r3, #0
    1fd0:	b1a03002 	movlt	r3, r2
    1fd4:	a1a03003 	movge	r3, r3
    1fd8:	e1a03343 	asr	r3, r3, #6
    1fdc:	e6ef3073 	uxtb	r3, r3
    1fe0:	e2833030 	add	r3, r3, #48	; 0x30
    1fe4:	e6ef3073 	uxtb	r3, r3
    1fe8:	e54b3017 	strb	r3, [fp, #-23]	; 0xffffffe9
    1fec:	e51b3008 	ldr	r3, [fp, #-8]
    1ff0:	e2732000 	rsbs	r2, r3, #0
    1ff4:	e203303f 	and	r3, r3, #63	; 0x3f
    1ff8:	e202203f 	and	r2, r2, #63	; 0x3f
    1ffc:	52623000 	rsbpl	r3, r2, #0
    2000:	e6ef3073 	uxtb	r3, r3
    2004:	e2833030 	add	r3, r3, #48	; 0x30
    2008:	e6ef3073 	uxtb	r3, r3
    200c:	e54b3016 	strb	r3, [fp, #-22]	; 0xffffffea
    2010:	e3a03000 	mov	r3, #0
    2014:	e54b3015 	strb	r3, [fp, #-21]	; 0xffffffeb
    2018:	e24b3018 	sub	r3, fp, #24
    201c:	e1a01003 	mov	r1, r3
    2020:	e59f0100 	ldr	r0, [pc, #256]	; 2128 <bigdir+0x1cc>
    2024:	eb0009c0 	bl	472c <link>
    2028:	e1a03000 	mov	r3, r0
    202c:	e3530000 	cmp	r3, #0
    2030:	0a000003 	beq	2044 <bigdir+0xe8>
    2034:	e59f10f4 	ldr	r1, [pc, #244]	; 2130 <bigdir+0x1d4>
    2038:	e3a00001 	mov	r0, #1
    203c:	eb000a67 	bl	49e0 <printf>
    2040:	eb00094d 	bl	457c <exit>
    2044:	e51b3008 	ldr	r3, [fp, #-8]
    2048:	e2833001 	add	r3, r3, #1
    204c:	e50b3008 	str	r3, [fp, #-8]
    2050:	e51b3008 	ldr	r3, [fp, #-8]
    2054:	e3530f7d 	cmp	r3, #500	; 0x1f4
    2058:	baffffd7 	blt	1fbc <bigdir+0x60>
    205c:	e59f00c4 	ldr	r0, [pc, #196]	; 2128 <bigdir+0x1cc>
    2060:	eb00099f 	bl	46e4 <unlink>
    2064:	e3a03000 	mov	r3, #0
    2068:	e50b3008 	str	r3, [fp, #-8]
    206c:	ea000023 	b	2100 <bigdir+0x1a4>
    2070:	e3a03078 	mov	r3, #120	; 0x78
    2074:	e54b3018 	strb	r3, [fp, #-24]	; 0xffffffe8
    2078:	e51b3008 	ldr	r3, [fp, #-8]
    207c:	e283203f 	add	r2, r3, #63	; 0x3f
    2080:	e3530000 	cmp	r3, #0
    2084:	b1a03002 	movlt	r3, r2
    2088:	a1a03003 	movge	r3, r3
    208c:	e1a03343 	asr	r3, r3, #6
    2090:	e6ef3073 	uxtb	r3, r3
    2094:	e2833030 	add	r3, r3, #48	; 0x30
    2098:	e6ef3073 	uxtb	r3, r3
    209c:	e54b3017 	strb	r3, [fp, #-23]	; 0xffffffe9
    20a0:	e51b3008 	ldr	r3, [fp, #-8]
    20a4:	e2732000 	rsbs	r2, r3, #0
    20a8:	e203303f 	and	r3, r3, #63	; 0x3f
    20ac:	e202203f 	and	r2, r2, #63	; 0x3f
    20b0:	52623000 	rsbpl	r3, r2, #0
    20b4:	e6ef3073 	uxtb	r3, r3
    20b8:	e2833030 	add	r3, r3, #48	; 0x30
    20bc:	e6ef3073 	uxtb	r3, r3
    20c0:	e54b3016 	strb	r3, [fp, #-22]	; 0xffffffea
    20c4:	e3a03000 	mov	r3, #0
    20c8:	e54b3015 	strb	r3, [fp, #-21]	; 0xffffffeb
    20cc:	e24b3018 	sub	r3, fp, #24
    20d0:	e1a00003 	mov	r0, r3
    20d4:	eb000982 	bl	46e4 <unlink>
    20d8:	e1a03000 	mov	r3, r0
    20dc:	e3530000 	cmp	r3, #0
    20e0:	0a000003 	beq	20f4 <bigdir+0x198>
    20e4:	e59f1048 	ldr	r1, [pc, #72]	; 2134 <bigdir+0x1d8>
    20e8:	e3a00001 	mov	r0, #1
    20ec:	eb000a3b 	bl	49e0 <printf>
    20f0:	eb000921 	bl	457c <exit>
    20f4:	e51b3008 	ldr	r3, [fp, #-8]
    20f8:	e2833001 	add	r3, r3, #1
    20fc:	e50b3008 	str	r3, [fp, #-8]
    2100:	e51b3008 	ldr	r3, [fp, #-8]
    2104:	e3530f7d 	cmp	r3, #500	; 0x1f4
    2108:	baffffd8 	blt	2070 <bigdir+0x114>
    210c:	e59f1024 	ldr	r1, [pc, #36]	; 2138 <bigdir+0x1dc>
    2110:	e3a00001 	mov	r0, #1
    2114:	eb000a31 	bl	49e0 <printf>
    2118:	e1a00000 	nop			; (mov r0, r0)
    211c:	e24bd004 	sub	sp, fp, #4
    2120:	e8bd8800 	pop	{fp, pc}
    2124:	000059a0 	.word	0x000059a0
    2128:	000059b0 	.word	0x000059b0
    212c:	000059b4 	.word	0x000059b4
    2130:	000059cc 	.word	0x000059cc
    2134:	000059e0 	.word	0x000059e0
    2138:	000059f8 	.word	0x000059f8

0000213c <subdir>:
    213c:	e92d4800 	push	{fp, lr}
    2140:	e28db004 	add	fp, sp, #4
    2144:	e24dd008 	sub	sp, sp, #8
    2148:	e59f1608 	ldr	r1, [pc, #1544]	; 2758 <subdir+0x61c>
    214c:	e3a00001 	mov	r0, #1
    2150:	eb000a22 	bl	49e0 <printf>
    2154:	e59f0600 	ldr	r0, [pc, #1536]	; 275c <subdir+0x620>
    2158:	eb000961 	bl	46e4 <unlink>
    215c:	e59f05fc 	ldr	r0, [pc, #1532]	; 2760 <subdir+0x624>
    2160:	eb00097a 	bl	4750 <mkdir>
    2164:	e1a03000 	mov	r3, r0
    2168:	e3530000 	cmp	r3, #0
    216c:	0a000003 	beq	2180 <subdir+0x44>
    2170:	e59f15ec 	ldr	r1, [pc, #1516]	; 2764 <subdir+0x628>
    2174:	e3a00001 	mov	r0, #1
    2178:	eb000a18 	bl	49e0 <printf>
    217c:	eb0008fe 	bl	457c <exit>
    2180:	e59f15e0 	ldr	r1, [pc, #1504]	; 2768 <subdir+0x62c>
    2184:	e59f05e0 	ldr	r0, [pc, #1504]	; 276c <subdir+0x630>
    2188:	eb000943 	bl	469c <open>
    218c:	e50b0008 	str	r0, [fp, #-8]
    2190:	e51b3008 	ldr	r3, [fp, #-8]
    2194:	e3530000 	cmp	r3, #0
    2198:	aa000003 	bge	21ac <subdir+0x70>
    219c:	e59f15cc 	ldr	r1, [pc, #1484]	; 2770 <subdir+0x634>
    21a0:	e3a00001 	mov	r0, #1
    21a4:	eb000a0d 	bl	49e0 <printf>
    21a8:	eb0008f3 	bl	457c <exit>
    21ac:	e3a02002 	mov	r2, #2
    21b0:	e59f15a4 	ldr	r1, [pc, #1444]	; 275c <subdir+0x620>
    21b4:	e51b0008 	ldr	r0, [fp, #-8]
    21b8:	eb000913 	bl	460c <write>
    21bc:	e51b0008 	ldr	r0, [fp, #-8]
    21c0:	eb00091a 	bl	4630 <close>
    21c4:	e59f0594 	ldr	r0, [pc, #1428]	; 2760 <subdir+0x624>
    21c8:	eb000945 	bl	46e4 <unlink>
    21cc:	e1a03000 	mov	r3, r0
    21d0:	e3530000 	cmp	r3, #0
    21d4:	ba000003 	blt	21e8 <subdir+0xac>
    21d8:	e59f1594 	ldr	r1, [pc, #1428]	; 2774 <subdir+0x638>
    21dc:	e3a00001 	mov	r0, #1
    21e0:	eb0009fe 	bl	49e0 <printf>
    21e4:	eb0008e4 	bl	457c <exit>
    21e8:	e59f0588 	ldr	r0, [pc, #1416]	; 2778 <subdir+0x63c>
    21ec:	eb000957 	bl	4750 <mkdir>
    21f0:	e1a03000 	mov	r3, r0
    21f4:	e3530000 	cmp	r3, #0
    21f8:	0a000003 	beq	220c <subdir+0xd0>
    21fc:	e59f1578 	ldr	r1, [pc, #1400]	; 277c <subdir+0x640>
    2200:	e3a00001 	mov	r0, #1
    2204:	eb0009f5 	bl	49e0 <printf>
    2208:	eb0008db 	bl	457c <exit>
    220c:	e59f1554 	ldr	r1, [pc, #1364]	; 2768 <subdir+0x62c>
    2210:	e59f0568 	ldr	r0, [pc, #1384]	; 2780 <subdir+0x644>
    2214:	eb000920 	bl	469c <open>
    2218:	e50b0008 	str	r0, [fp, #-8]
    221c:	e51b3008 	ldr	r3, [fp, #-8]
    2220:	e3530000 	cmp	r3, #0
    2224:	aa000003 	bge	2238 <subdir+0xfc>
    2228:	e59f1554 	ldr	r1, [pc, #1364]	; 2784 <subdir+0x648>
    222c:	e3a00001 	mov	r0, #1
    2230:	eb0009ea 	bl	49e0 <printf>
    2234:	eb0008d0 	bl	457c <exit>
    2238:	e3a02002 	mov	r2, #2
    223c:	e59f1544 	ldr	r1, [pc, #1348]	; 2788 <subdir+0x64c>
    2240:	e51b0008 	ldr	r0, [fp, #-8]
    2244:	eb0008f0 	bl	460c <write>
    2248:	e51b0008 	ldr	r0, [fp, #-8]
    224c:	eb0008f7 	bl	4630 <close>
    2250:	e3a01000 	mov	r1, #0
    2254:	e59f0530 	ldr	r0, [pc, #1328]	; 278c <subdir+0x650>
    2258:	eb00090f 	bl	469c <open>
    225c:	e50b0008 	str	r0, [fp, #-8]
    2260:	e51b3008 	ldr	r3, [fp, #-8]
    2264:	e3530000 	cmp	r3, #0
    2268:	aa000003 	bge	227c <subdir+0x140>
    226c:	e59f151c 	ldr	r1, [pc, #1308]	; 2790 <subdir+0x654>
    2270:	e3a00001 	mov	r0, #1
    2274:	eb0009d9 	bl	49e0 <printf>
    2278:	eb0008bf 	bl	457c <exit>
    227c:	e3a02a02 	mov	r2, #8192	; 0x2000
    2280:	e59f150c 	ldr	r1, [pc, #1292]	; 2794 <subdir+0x658>
    2284:	e51b0008 	ldr	r0, [fp, #-8]
    2288:	eb0008d6 	bl	45e8 <read>
    228c:	e50b000c 	str	r0, [fp, #-12]
    2290:	e51b300c 	ldr	r3, [fp, #-12]
    2294:	e3530002 	cmp	r3, #2
    2298:	1a000003 	bne	22ac <subdir+0x170>
    229c:	e59f34f0 	ldr	r3, [pc, #1264]	; 2794 <subdir+0x658>
    22a0:	e5d33000 	ldrb	r3, [r3]
    22a4:	e3530066 	cmp	r3, #102	; 0x66
    22a8:	0a000003 	beq	22bc <subdir+0x180>
    22ac:	e59f14e4 	ldr	r1, [pc, #1252]	; 2798 <subdir+0x65c>
    22b0:	e3a00001 	mov	r0, #1
    22b4:	eb0009c9 	bl	49e0 <printf>
    22b8:	eb0008af 	bl	457c <exit>
    22bc:	e51b0008 	ldr	r0, [fp, #-8]
    22c0:	eb0008da 	bl	4630 <close>
    22c4:	e59f14d0 	ldr	r1, [pc, #1232]	; 279c <subdir+0x660>
    22c8:	e59f04b0 	ldr	r0, [pc, #1200]	; 2780 <subdir+0x644>
    22cc:	eb000916 	bl	472c <link>
    22d0:	e1a03000 	mov	r3, r0
    22d4:	e3530000 	cmp	r3, #0
    22d8:	0a000003 	beq	22ec <subdir+0x1b0>
    22dc:	e59f14bc 	ldr	r1, [pc, #1212]	; 27a0 <subdir+0x664>
    22e0:	e3a00001 	mov	r0, #1
    22e4:	eb0009bd 	bl	49e0 <printf>
    22e8:	eb0008a3 	bl	457c <exit>
    22ec:	e59f048c 	ldr	r0, [pc, #1164]	; 2780 <subdir+0x644>
    22f0:	eb0008fb 	bl	46e4 <unlink>
    22f4:	e1a03000 	mov	r3, r0
    22f8:	e3530000 	cmp	r3, #0
    22fc:	0a000003 	beq	2310 <subdir+0x1d4>
    2300:	e59f149c 	ldr	r1, [pc, #1180]	; 27a4 <subdir+0x668>
    2304:	e3a00001 	mov	r0, #1
    2308:	eb0009b4 	bl	49e0 <printf>
    230c:	eb00089a 	bl	457c <exit>
    2310:	e3a01000 	mov	r1, #0
    2314:	e59f0464 	ldr	r0, [pc, #1124]	; 2780 <subdir+0x644>
    2318:	eb0008df 	bl	469c <open>
    231c:	e1a03000 	mov	r3, r0
    2320:	e3530000 	cmp	r3, #0
    2324:	ba000003 	blt	2338 <subdir+0x1fc>
    2328:	e59f1478 	ldr	r1, [pc, #1144]	; 27a8 <subdir+0x66c>
    232c:	e3a00001 	mov	r0, #1
    2330:	eb0009aa 	bl	49e0 <printf>
    2334:	eb000890 	bl	457c <exit>
    2338:	e59f0420 	ldr	r0, [pc, #1056]	; 2760 <subdir+0x624>
    233c:	eb00090c 	bl	4774 <chdir>
    2340:	e1a03000 	mov	r3, r0
    2344:	e3530000 	cmp	r3, #0
    2348:	0a000003 	beq	235c <subdir+0x220>
    234c:	e59f1458 	ldr	r1, [pc, #1112]	; 27ac <subdir+0x670>
    2350:	e3a00001 	mov	r0, #1
    2354:	eb0009a1 	bl	49e0 <printf>
    2358:	eb000887 	bl	457c <exit>
    235c:	e59f044c 	ldr	r0, [pc, #1100]	; 27b0 <subdir+0x674>
    2360:	eb000903 	bl	4774 <chdir>
    2364:	e1a03000 	mov	r3, r0
    2368:	e3530000 	cmp	r3, #0
    236c:	0a000003 	beq	2380 <subdir+0x244>
    2370:	e59f143c 	ldr	r1, [pc, #1084]	; 27b4 <subdir+0x678>
    2374:	e3a00001 	mov	r0, #1
    2378:	eb000998 	bl	49e0 <printf>
    237c:	eb00087e 	bl	457c <exit>
    2380:	e59f0430 	ldr	r0, [pc, #1072]	; 27b8 <subdir+0x67c>
    2384:	eb0008fa 	bl	4774 <chdir>
    2388:	e1a03000 	mov	r3, r0
    238c:	e3530000 	cmp	r3, #0
    2390:	0a000003 	beq	23a4 <subdir+0x268>
    2394:	e59f1418 	ldr	r1, [pc, #1048]	; 27b4 <subdir+0x678>
    2398:	e3a00001 	mov	r0, #1
    239c:	eb00098f 	bl	49e0 <printf>
    23a0:	eb000875 	bl	457c <exit>
    23a4:	e59f0410 	ldr	r0, [pc, #1040]	; 27bc <subdir+0x680>
    23a8:	eb0008f1 	bl	4774 <chdir>
    23ac:	e1a03000 	mov	r3, r0
    23b0:	e3530000 	cmp	r3, #0
    23b4:	0a000003 	beq	23c8 <subdir+0x28c>
    23b8:	e59f1400 	ldr	r1, [pc, #1024]	; 27c0 <subdir+0x684>
    23bc:	e3a00001 	mov	r0, #1
    23c0:	eb000986 	bl	49e0 <printf>
    23c4:	eb00086c 	bl	457c <exit>
    23c8:	e3a01000 	mov	r1, #0
    23cc:	e59f03c8 	ldr	r0, [pc, #968]	; 279c <subdir+0x660>
    23d0:	eb0008b1 	bl	469c <open>
    23d4:	e50b0008 	str	r0, [fp, #-8]
    23d8:	e51b3008 	ldr	r3, [fp, #-8]
    23dc:	e3530000 	cmp	r3, #0
    23e0:	aa000003 	bge	23f4 <subdir+0x2b8>
    23e4:	e59f13d8 	ldr	r1, [pc, #984]	; 27c4 <subdir+0x688>
    23e8:	e3a00001 	mov	r0, #1
    23ec:	eb00097b 	bl	49e0 <printf>
    23f0:	eb000861 	bl	457c <exit>
    23f4:	e3a02a02 	mov	r2, #8192	; 0x2000
    23f8:	e59f1394 	ldr	r1, [pc, #916]	; 2794 <subdir+0x658>
    23fc:	e51b0008 	ldr	r0, [fp, #-8]
    2400:	eb000878 	bl	45e8 <read>
    2404:	e1a03000 	mov	r3, r0
    2408:	e3530002 	cmp	r3, #2
    240c:	0a000003 	beq	2420 <subdir+0x2e4>
    2410:	e59f13b0 	ldr	r1, [pc, #944]	; 27c8 <subdir+0x68c>
    2414:	e3a00001 	mov	r0, #1
    2418:	eb000970 	bl	49e0 <printf>
    241c:	eb000856 	bl	457c <exit>
    2420:	e51b0008 	ldr	r0, [fp, #-8]
    2424:	eb000881 	bl	4630 <close>
    2428:	e3a01000 	mov	r1, #0
    242c:	e59f034c 	ldr	r0, [pc, #844]	; 2780 <subdir+0x644>
    2430:	eb000899 	bl	469c <open>
    2434:	e1a03000 	mov	r3, r0
    2438:	e3530000 	cmp	r3, #0
    243c:	ba000003 	blt	2450 <subdir+0x314>
    2440:	e59f1384 	ldr	r1, [pc, #900]	; 27cc <subdir+0x690>
    2444:	e3a00001 	mov	r0, #1
    2448:	eb000964 	bl	49e0 <printf>
    244c:	eb00084a 	bl	457c <exit>
    2450:	e59f1310 	ldr	r1, [pc, #784]	; 2768 <subdir+0x62c>
    2454:	e59f0374 	ldr	r0, [pc, #884]	; 27d0 <subdir+0x694>
    2458:	eb00088f 	bl	469c <open>
    245c:	e1a03000 	mov	r3, r0
    2460:	e3530000 	cmp	r3, #0
    2464:	ba000003 	blt	2478 <subdir+0x33c>
    2468:	e59f1364 	ldr	r1, [pc, #868]	; 27d4 <subdir+0x698>
    246c:	e3a00001 	mov	r0, #1
    2470:	eb00095a 	bl	49e0 <printf>
    2474:	eb000840 	bl	457c <exit>
    2478:	e59f12e8 	ldr	r1, [pc, #744]	; 2768 <subdir+0x62c>
    247c:	e59f0354 	ldr	r0, [pc, #852]	; 27d8 <subdir+0x69c>
    2480:	eb000885 	bl	469c <open>
    2484:	e1a03000 	mov	r3, r0
    2488:	e3530000 	cmp	r3, #0
    248c:	ba000003 	blt	24a0 <subdir+0x364>
    2490:	e59f1344 	ldr	r1, [pc, #836]	; 27dc <subdir+0x6a0>
    2494:	e3a00001 	mov	r0, #1
    2498:	eb000950 	bl	49e0 <printf>
    249c:	eb000836 	bl	457c <exit>
    24a0:	e3a01c02 	mov	r1, #512	; 0x200
    24a4:	e59f02b4 	ldr	r0, [pc, #692]	; 2760 <subdir+0x624>
    24a8:	eb00087b 	bl	469c <open>
    24ac:	e1a03000 	mov	r3, r0
    24b0:	e3530000 	cmp	r3, #0
    24b4:	ba000003 	blt	24c8 <subdir+0x38c>
    24b8:	e59f1320 	ldr	r1, [pc, #800]	; 27e0 <subdir+0x6a4>
    24bc:	e3a00001 	mov	r0, #1
    24c0:	eb000946 	bl	49e0 <printf>
    24c4:	eb00082c 	bl	457c <exit>
    24c8:	e3a01002 	mov	r1, #2
    24cc:	e59f028c 	ldr	r0, [pc, #652]	; 2760 <subdir+0x624>
    24d0:	eb000871 	bl	469c <open>
    24d4:	e1a03000 	mov	r3, r0
    24d8:	e3530000 	cmp	r3, #0
    24dc:	ba000003 	blt	24f0 <subdir+0x3b4>
    24e0:	e59f12fc 	ldr	r1, [pc, #764]	; 27e4 <subdir+0x6a8>
    24e4:	e3a00001 	mov	r0, #1
    24e8:	eb00093c 	bl	49e0 <printf>
    24ec:	eb000822 	bl	457c <exit>
    24f0:	e3a01001 	mov	r1, #1
    24f4:	e59f0264 	ldr	r0, [pc, #612]	; 2760 <subdir+0x624>
    24f8:	eb000867 	bl	469c <open>
    24fc:	e1a03000 	mov	r3, r0
    2500:	e3530000 	cmp	r3, #0
    2504:	ba000003 	blt	2518 <subdir+0x3dc>
    2508:	e59f12d8 	ldr	r1, [pc, #728]	; 27e8 <subdir+0x6ac>
    250c:	e3a00001 	mov	r0, #1
    2510:	eb000932 	bl	49e0 <printf>
    2514:	eb000818 	bl	457c <exit>
    2518:	e59f12cc 	ldr	r1, [pc, #716]	; 27ec <subdir+0x6b0>
    251c:	e59f02ac 	ldr	r0, [pc, #684]	; 27d0 <subdir+0x694>
    2520:	eb000881 	bl	472c <link>
    2524:	e1a03000 	mov	r3, r0
    2528:	e3530000 	cmp	r3, #0
    252c:	1a000003 	bne	2540 <subdir+0x404>
    2530:	e59f12b8 	ldr	r1, [pc, #696]	; 27f0 <subdir+0x6b4>
    2534:	e3a00001 	mov	r0, #1
    2538:	eb000928 	bl	49e0 <printf>
    253c:	eb00080e 	bl	457c <exit>
    2540:	e59f12a4 	ldr	r1, [pc, #676]	; 27ec <subdir+0x6b0>
    2544:	e59f028c 	ldr	r0, [pc, #652]	; 27d8 <subdir+0x69c>
    2548:	eb000877 	bl	472c <link>
    254c:	e1a03000 	mov	r3, r0
    2550:	e3530000 	cmp	r3, #0
    2554:	1a000003 	bne	2568 <subdir+0x42c>
    2558:	e59f1294 	ldr	r1, [pc, #660]	; 27f4 <subdir+0x6b8>
    255c:	e3a00001 	mov	r0, #1
    2560:	eb00091e 	bl	49e0 <printf>
    2564:	eb000804 	bl	457c <exit>
    2568:	e59f122c 	ldr	r1, [pc, #556]	; 279c <subdir+0x660>
    256c:	e59f01f8 	ldr	r0, [pc, #504]	; 276c <subdir+0x630>
    2570:	eb00086d 	bl	472c <link>
    2574:	e1a03000 	mov	r3, r0
    2578:	e3530000 	cmp	r3, #0
    257c:	1a000003 	bne	2590 <subdir+0x454>
    2580:	e59f1270 	ldr	r1, [pc, #624]	; 27f8 <subdir+0x6bc>
    2584:	e3a00001 	mov	r0, #1
    2588:	eb000914 	bl	49e0 <printf>
    258c:	eb0007fa 	bl	457c <exit>
    2590:	e59f0238 	ldr	r0, [pc, #568]	; 27d0 <subdir+0x694>
    2594:	eb00086d 	bl	4750 <mkdir>
    2598:	e1a03000 	mov	r3, r0
    259c:	e3530000 	cmp	r3, #0
    25a0:	1a000003 	bne	25b4 <subdir+0x478>
    25a4:	e59f1250 	ldr	r1, [pc, #592]	; 27fc <subdir+0x6c0>
    25a8:	e3a00001 	mov	r0, #1
    25ac:	eb00090b 	bl	49e0 <printf>
    25b0:	eb0007f1 	bl	457c <exit>
    25b4:	e59f021c 	ldr	r0, [pc, #540]	; 27d8 <subdir+0x69c>
    25b8:	eb000864 	bl	4750 <mkdir>
    25bc:	e1a03000 	mov	r3, r0
    25c0:	e3530000 	cmp	r3, #0
    25c4:	1a000003 	bne	25d8 <subdir+0x49c>
    25c8:	e59f1230 	ldr	r1, [pc, #560]	; 2800 <subdir+0x6c4>
    25cc:	e3a00001 	mov	r0, #1
    25d0:	eb000902 	bl	49e0 <printf>
    25d4:	eb0007e8 	bl	457c <exit>
    25d8:	e59f01bc 	ldr	r0, [pc, #444]	; 279c <subdir+0x660>
    25dc:	eb00085b 	bl	4750 <mkdir>
    25e0:	e1a03000 	mov	r3, r0
    25e4:	e3530000 	cmp	r3, #0
    25e8:	1a000003 	bne	25fc <subdir+0x4c0>
    25ec:	e59f1210 	ldr	r1, [pc, #528]	; 2804 <subdir+0x6c8>
    25f0:	e3a00001 	mov	r0, #1
    25f4:	eb0008f9 	bl	49e0 <printf>
    25f8:	eb0007df 	bl	457c <exit>
    25fc:	e59f01d4 	ldr	r0, [pc, #468]	; 27d8 <subdir+0x69c>
    2600:	eb000837 	bl	46e4 <unlink>
    2604:	e1a03000 	mov	r3, r0
    2608:	e3530000 	cmp	r3, #0
    260c:	1a000003 	bne	2620 <subdir+0x4e4>
    2610:	e59f11f0 	ldr	r1, [pc, #496]	; 2808 <subdir+0x6cc>
    2614:	e3a00001 	mov	r0, #1
    2618:	eb0008f0 	bl	49e0 <printf>
    261c:	eb0007d6 	bl	457c <exit>
    2620:	e59f01a8 	ldr	r0, [pc, #424]	; 27d0 <subdir+0x694>
    2624:	eb00082e 	bl	46e4 <unlink>
    2628:	e1a03000 	mov	r3, r0
    262c:	e3530000 	cmp	r3, #0
    2630:	1a000003 	bne	2644 <subdir+0x508>
    2634:	e59f11d0 	ldr	r1, [pc, #464]	; 280c <subdir+0x6d0>
    2638:	e3a00001 	mov	r0, #1
    263c:	eb0008e7 	bl	49e0 <printf>
    2640:	eb0007cd 	bl	457c <exit>
    2644:	e59f0120 	ldr	r0, [pc, #288]	; 276c <subdir+0x630>
    2648:	eb000849 	bl	4774 <chdir>
    264c:	e1a03000 	mov	r3, r0
    2650:	e3530000 	cmp	r3, #0
    2654:	1a000003 	bne	2668 <subdir+0x52c>
    2658:	e59f11b0 	ldr	r1, [pc, #432]	; 2810 <subdir+0x6d4>
    265c:	e3a00001 	mov	r0, #1
    2660:	eb0008de 	bl	49e0 <printf>
    2664:	eb0007c4 	bl	457c <exit>
    2668:	e59f01a4 	ldr	r0, [pc, #420]	; 2814 <subdir+0x6d8>
    266c:	eb000840 	bl	4774 <chdir>
    2670:	e1a03000 	mov	r3, r0
    2674:	e3530000 	cmp	r3, #0
    2678:	1a000003 	bne	268c <subdir+0x550>
    267c:	e59f1194 	ldr	r1, [pc, #404]	; 2818 <subdir+0x6dc>
    2680:	e3a00001 	mov	r0, #1
    2684:	eb0008d5 	bl	49e0 <printf>
    2688:	eb0007bb 	bl	457c <exit>
    268c:	e59f0108 	ldr	r0, [pc, #264]	; 279c <subdir+0x660>
    2690:	eb000813 	bl	46e4 <unlink>
    2694:	e1a03000 	mov	r3, r0
    2698:	e3530000 	cmp	r3, #0
    269c:	0a000003 	beq	26b0 <subdir+0x574>
    26a0:	e59f10fc 	ldr	r1, [pc, #252]	; 27a4 <subdir+0x668>
    26a4:	e3a00001 	mov	r0, #1
    26a8:	eb0008cc 	bl	49e0 <printf>
    26ac:	eb0007b2 	bl	457c <exit>
    26b0:	e59f00b4 	ldr	r0, [pc, #180]	; 276c <subdir+0x630>
    26b4:	eb00080a 	bl	46e4 <unlink>
    26b8:	e1a03000 	mov	r3, r0
    26bc:	e3530000 	cmp	r3, #0
    26c0:	0a000003 	beq	26d4 <subdir+0x598>
    26c4:	e59f1150 	ldr	r1, [pc, #336]	; 281c <subdir+0x6e0>
    26c8:	e3a00001 	mov	r0, #1
    26cc:	eb0008c3 	bl	49e0 <printf>
    26d0:	eb0007a9 	bl	457c <exit>
    26d4:	e59f0084 	ldr	r0, [pc, #132]	; 2760 <subdir+0x624>
    26d8:	eb000801 	bl	46e4 <unlink>
    26dc:	e1a03000 	mov	r3, r0
    26e0:	e3530000 	cmp	r3, #0
    26e4:	1a000003 	bne	26f8 <subdir+0x5bc>
    26e8:	e59f1130 	ldr	r1, [pc, #304]	; 2820 <subdir+0x6e4>
    26ec:	e3a00001 	mov	r0, #1
    26f0:	eb0008ba 	bl	49e0 <printf>
    26f4:	eb0007a0 	bl	457c <exit>
    26f8:	e59f0124 	ldr	r0, [pc, #292]	; 2824 <subdir+0x6e8>
    26fc:	eb0007f8 	bl	46e4 <unlink>
    2700:	e1a03000 	mov	r3, r0
    2704:	e3530000 	cmp	r3, #0
    2708:	aa000003 	bge	271c <subdir+0x5e0>
    270c:	e59f1114 	ldr	r1, [pc, #276]	; 2828 <subdir+0x6ec>
    2710:	e3a00001 	mov	r0, #1
    2714:	eb0008b1 	bl	49e0 <printf>
    2718:	eb000797 	bl	457c <exit>
    271c:	e59f003c 	ldr	r0, [pc, #60]	; 2760 <subdir+0x624>
    2720:	eb0007ef 	bl	46e4 <unlink>
    2724:	e1a03000 	mov	r3, r0
    2728:	e3530000 	cmp	r3, #0
    272c:	aa000003 	bge	2740 <subdir+0x604>
    2730:	e59f10f4 	ldr	r1, [pc, #244]	; 282c <subdir+0x6f0>
    2734:	e3a00001 	mov	r0, #1
    2738:	eb0008a8 	bl	49e0 <printf>
    273c:	eb00078e 	bl	457c <exit>
    2740:	e59f10e8 	ldr	r1, [pc, #232]	; 2830 <subdir+0x6f4>
    2744:	e3a00001 	mov	r0, #1
    2748:	eb0008a4 	bl	49e0 <printf>
    274c:	e1a00000 	nop			; (mov r0, r0)
    2750:	e24bd004 	sub	sp, fp, #4
    2754:	e8bd8800 	pop	{fp, pc}
    2758:	00005a04 	.word	0x00005a04
    275c:	00005a14 	.word	0x00005a14
    2760:	00005a18 	.word	0x00005a18
    2764:	00005a1c 	.word	0x00005a1c
    2768:	00000202 	.word	0x00000202
    276c:	00005a34 	.word	0x00005a34
    2770:	00005a3c 	.word	0x00005a3c
    2774:	00005a54 	.word	0x00005a54
    2778:	00005a7c 	.word	0x00005a7c
    277c:	00005a84 	.word	0x00005a84
    2780:	00005aa0 	.word	0x00005aa0
    2784:	00005aac 	.word	0x00005aac
    2788:	00005ac4 	.word	0x00005ac4
    278c:	00005ac8 	.word	0x00005ac8
    2790:	00005ad4 	.word	0x00005ad4
    2794:	00006904 	.word	0x00006904
    2798:	00005af0 	.word	0x00005af0
    279c:	00005b0c 	.word	0x00005b0c
    27a0:	00005b18 	.word	0x00005b18
    27a4:	00005b3c 	.word	0x00005b3c
    27a8:	00005b54 	.word	0x00005b54
    27ac:	00005b78 	.word	0x00005b78
    27b0:	00005b8c 	.word	0x00005b8c
    27b4:	00005b98 	.word	0x00005b98
    27b8:	00005bb4 	.word	0x00005bb4
    27bc:	00005bc4 	.word	0x00005bc4
    27c0:	00005bcc 	.word	0x00005bcc
    27c4:	00005be0 	.word	0x00005be0
    27c8:	00005bf8 	.word	0x00005bf8
    27cc:	00005c14 	.word	0x00005c14
    27d0:	00005c3c 	.word	0x00005c3c
    27d4:	00005c48 	.word	0x00005c48
    27d8:	00005c64 	.word	0x00005c64
    27dc:	00005c70 	.word	0x00005c70
    27e0:	00005c8c 	.word	0x00005c8c
    27e4:	00005ca4 	.word	0x00005ca4
    27e8:	00005cc0 	.word	0x00005cc0
    27ec:	00005cdc 	.word	0x00005cdc
    27f0:	00005ce8 	.word	0x00005ce8
    27f4:	00005d0c 	.word	0x00005d0c
    27f8:	00005d30 	.word	0x00005d30
    27fc:	00005d54 	.word	0x00005d54
    2800:	00005d70 	.word	0x00005d70
    2804:	00005d8c 	.word	0x00005d8c
    2808:	00005dac 	.word	0x00005dac
    280c:	00005dc8 	.word	0x00005dc8
    2810:	00005de4 	.word	0x00005de4
    2814:	00005dfc 	.word	0x00005dfc
    2818:	00005e04 	.word	0x00005e04
    281c:	00005e1c 	.word	0x00005e1c
    2820:	00005e34 	.word	0x00005e34
    2824:	00005e54 	.word	0x00005e54
    2828:	00005e5c 	.word	0x00005e5c
    282c:	00005e74 	.word	0x00005e74
    2830:	00005e88 	.word	0x00005e88

00002834 <bigwrite>:
    2834:	e92d4800 	push	{fp, lr}
    2838:	e28db004 	add	fp, sp, #4
    283c:	e24dd010 	sub	sp, sp, #16
    2840:	e59f10e8 	ldr	r1, [pc, #232]	; 2930 <bigwrite+0xfc>
    2844:	e3a00001 	mov	r0, #1
    2848:	eb000864 	bl	49e0 <printf>
    284c:	e59f00e0 	ldr	r0, [pc, #224]	; 2934 <bigwrite+0x100>
    2850:	eb0007a3 	bl	46e4 <unlink>
    2854:	e59f30dc 	ldr	r3, [pc, #220]	; 2938 <bigwrite+0x104>
    2858:	e50b3008 	str	r3, [fp, #-8]
    285c:	ea00002a 	b	290c <bigwrite+0xd8>
    2860:	e59f10d4 	ldr	r1, [pc, #212]	; 293c <bigwrite+0x108>
    2864:	e59f00c8 	ldr	r0, [pc, #200]	; 2934 <bigwrite+0x100>
    2868:	eb00078b 	bl	469c <open>
    286c:	e50b0010 	str	r0, [fp, #-16]
    2870:	e51b3010 	ldr	r3, [fp, #-16]
    2874:	e3530000 	cmp	r3, #0
    2878:	aa000003 	bge	288c <bigwrite+0x58>
    287c:	e59f10bc 	ldr	r1, [pc, #188]	; 2940 <bigwrite+0x10c>
    2880:	e3a00001 	mov	r0, #1
    2884:	eb000855 	bl	49e0 <printf>
    2888:	eb00073b 	bl	457c <exit>
    288c:	e3a03000 	mov	r3, #0
    2890:	e50b300c 	str	r3, [fp, #-12]
    2894:	ea000011 	b	28e0 <bigwrite+0xac>
    2898:	e51b2008 	ldr	r2, [fp, #-8]
    289c:	e59f10a0 	ldr	r1, [pc, #160]	; 2944 <bigwrite+0x110>
    28a0:	e51b0010 	ldr	r0, [fp, #-16]
    28a4:	eb000758 	bl	460c <write>
    28a8:	e50b0014 	str	r0, [fp, #-20]	; 0xffffffec
    28ac:	e51b2014 	ldr	r2, [fp, #-20]	; 0xffffffec
    28b0:	e51b3008 	ldr	r3, [fp, #-8]
    28b4:	e1520003 	cmp	r2, r3
    28b8:	0a000005 	beq	28d4 <bigwrite+0xa0>
    28bc:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
    28c0:	e51b2008 	ldr	r2, [fp, #-8]
    28c4:	e59f107c 	ldr	r1, [pc, #124]	; 2948 <bigwrite+0x114>
    28c8:	e3a00001 	mov	r0, #1
    28cc:	eb000843 	bl	49e0 <printf>
    28d0:	eb000729 	bl	457c <exit>
    28d4:	e51b300c 	ldr	r3, [fp, #-12]
    28d8:	e2833001 	add	r3, r3, #1
    28dc:	e50b300c 	str	r3, [fp, #-12]
    28e0:	e51b300c 	ldr	r3, [fp, #-12]
    28e4:	e3530001 	cmp	r3, #1
    28e8:	daffffea 	ble	2898 <bigwrite+0x64>
    28ec:	e51b0010 	ldr	r0, [fp, #-16]
    28f0:	eb00074e 	bl	4630 <close>
    28f4:	e59f0038 	ldr	r0, [pc, #56]	; 2934 <bigwrite+0x100>
    28f8:	eb000779 	bl	46e4 <unlink>
    28fc:	e51b3008 	ldr	r3, [fp, #-8]
    2900:	e2833f75 	add	r3, r3, #468	; 0x1d4
    2904:	e2833003 	add	r3, r3, #3
    2908:	e50b3008 	str	r3, [fp, #-8]
    290c:	e51b3008 	ldr	r3, [fp, #-8]
    2910:	e3530b06 	cmp	r3, #6144	; 0x1800
    2914:	baffffd1 	blt	2860 <bigwrite+0x2c>
    2918:	e59f102c 	ldr	r1, [pc, #44]	; 294c <bigwrite+0x118>
    291c:	e3a00001 	mov	r0, #1
    2920:	eb00082e 	bl	49e0 <printf>
    2924:	e1a00000 	nop			; (mov r0, r0)
    2928:	e24bd004 	sub	sp, fp, #4
    292c:	e8bd8800 	pop	{fp, pc}
    2930:	00005e94 	.word	0x00005e94
    2934:	00005ea4 	.word	0x00005ea4
    2938:	000001f3 	.word	0x000001f3
    293c:	00000202 	.word	0x00000202
    2940:	00005eb0 	.word	0x00005eb0
    2944:	00006904 	.word	0x00006904
    2948:	00005ec8 	.word	0x00005ec8
    294c:	00005edc 	.word	0x00005edc

00002950 <bigfile>:
    2950:	e92d4800 	push	{fp, lr}
    2954:	e28db004 	add	fp, sp, #4
    2958:	e24dd010 	sub	sp, sp, #16
    295c:	e59f11f8 	ldr	r1, [pc, #504]	; 2b5c <bigfile+0x20c>
    2960:	e3a00001 	mov	r0, #1
    2964:	eb00081d 	bl	49e0 <printf>
    2968:	e59f01f0 	ldr	r0, [pc, #496]	; 2b60 <bigfile+0x210>
    296c:	eb00075c 	bl	46e4 <unlink>
    2970:	e59f11ec 	ldr	r1, [pc, #492]	; 2b64 <bigfile+0x214>
    2974:	e59f01e4 	ldr	r0, [pc, #484]	; 2b60 <bigfile+0x210>
    2978:	eb000747 	bl	469c <open>
    297c:	e50b0010 	str	r0, [fp, #-16]
    2980:	e51b3010 	ldr	r3, [fp, #-16]
    2984:	e3530000 	cmp	r3, #0
    2988:	aa000003 	bge	299c <bigfile+0x4c>
    298c:	e59f11d4 	ldr	r1, [pc, #468]	; 2b68 <bigfile+0x218>
    2990:	e3a00001 	mov	r0, #1
    2994:	eb000811 	bl	49e0 <printf>
    2998:	eb0006f7 	bl	457c <exit>
    299c:	e3a03000 	mov	r3, #0
    29a0:	e50b3008 	str	r3, [fp, #-8]
    29a4:	ea000011 	b	29f0 <bigfile+0xa0>
    29a8:	e3a02f96 	mov	r2, #600	; 0x258
    29ac:	e51b1008 	ldr	r1, [fp, #-8]
    29b0:	e59f01b4 	ldr	r0, [pc, #436]	; 2b6c <bigfile+0x21c>
    29b4:	eb0005ff 	bl	41b8 <memset>
    29b8:	e3a02f96 	mov	r2, #600	; 0x258
    29bc:	e59f11a8 	ldr	r1, [pc, #424]	; 2b6c <bigfile+0x21c>
    29c0:	e51b0010 	ldr	r0, [fp, #-16]
    29c4:	eb000710 	bl	460c <write>
    29c8:	e1a03000 	mov	r3, r0
    29cc:	e3530f96 	cmp	r3, #600	; 0x258
    29d0:	0a000003 	beq	29e4 <bigfile+0x94>
    29d4:	e59f1194 	ldr	r1, [pc, #404]	; 2b70 <bigfile+0x220>
    29d8:	e3a00001 	mov	r0, #1
    29dc:	eb0007ff 	bl	49e0 <printf>
    29e0:	eb0006e5 	bl	457c <exit>
    29e4:	e51b3008 	ldr	r3, [fp, #-8]
    29e8:	e2833001 	add	r3, r3, #1
    29ec:	e50b3008 	str	r3, [fp, #-8]
    29f0:	e51b3008 	ldr	r3, [fp, #-8]
    29f4:	e3530013 	cmp	r3, #19
    29f8:	daffffea 	ble	29a8 <bigfile+0x58>
    29fc:	e51b0010 	ldr	r0, [fp, #-16]
    2a00:	eb00070a 	bl	4630 <close>
    2a04:	e3a01000 	mov	r1, #0
    2a08:	e59f0150 	ldr	r0, [pc, #336]	; 2b60 <bigfile+0x210>
    2a0c:	eb000722 	bl	469c <open>
    2a10:	e50b0010 	str	r0, [fp, #-16]
    2a14:	e51b3010 	ldr	r3, [fp, #-16]
    2a18:	e3530000 	cmp	r3, #0
    2a1c:	aa000003 	bge	2a30 <bigfile+0xe0>
    2a20:	e59f114c 	ldr	r1, [pc, #332]	; 2b74 <bigfile+0x224>
    2a24:	e3a00001 	mov	r0, #1
    2a28:	eb0007ec 	bl	49e0 <printf>
    2a2c:	eb0006d2 	bl	457c <exit>
    2a30:	e3a03000 	mov	r3, #0
    2a34:	e50b300c 	str	r3, [fp, #-12]
    2a38:	e3a03000 	mov	r3, #0
    2a3c:	e50b3008 	str	r3, [fp, #-8]
    2a40:	e3a02f4b 	mov	r2, #300	; 0x12c
    2a44:	e59f1120 	ldr	r1, [pc, #288]	; 2b6c <bigfile+0x21c>
    2a48:	e51b0010 	ldr	r0, [fp, #-16]
    2a4c:	eb0006e5 	bl	45e8 <read>
    2a50:	e50b0014 	str	r0, [fp, #-20]	; 0xffffffec
    2a54:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
    2a58:	e3530000 	cmp	r3, #0
    2a5c:	aa000003 	bge	2a70 <bigfile+0x120>
    2a60:	e59f1110 	ldr	r1, [pc, #272]	; 2b78 <bigfile+0x228>
    2a64:	e3a00001 	mov	r0, #1
    2a68:	eb0007dc 	bl	49e0 <printf>
    2a6c:	eb0006c2 	bl	457c <exit>
    2a70:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
    2a74:	e3530000 	cmp	r3, #0
    2a78:	0a000024 	beq	2b10 <bigfile+0x1c0>
    2a7c:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
    2a80:	e3530f4b 	cmp	r3, #300	; 0x12c
    2a84:	0a000003 	beq	2a98 <bigfile+0x148>
    2a88:	e59f10ec 	ldr	r1, [pc, #236]	; 2b7c <bigfile+0x22c>
    2a8c:	e3a00001 	mov	r0, #1
    2a90:	eb0007d2 	bl	49e0 <printf>
    2a94:	eb0006b8 	bl	457c <exit>
    2a98:	e59f30cc 	ldr	r3, [pc, #204]	; 2b6c <bigfile+0x21c>
    2a9c:	e5d33000 	ldrb	r3, [r3]
    2aa0:	e1a01003 	mov	r1, r3
    2aa4:	e51b3008 	ldr	r3, [fp, #-8]
    2aa8:	e1a02fa3 	lsr	r2, r3, #31
    2aac:	e0823003 	add	r3, r2, r3
    2ab0:	e1a030c3 	asr	r3, r3, #1
    2ab4:	e1510003 	cmp	r1, r3
    2ab8:	1a000008 	bne	2ae0 <bigfile+0x190>
    2abc:	e59f30a8 	ldr	r3, [pc, #168]	; 2b6c <bigfile+0x21c>
    2ac0:	e5d3312b 	ldrb	r3, [r3, #299]	; 0x12b
    2ac4:	e1a01003 	mov	r1, r3
    2ac8:	e51b3008 	ldr	r3, [fp, #-8]
    2acc:	e1a02fa3 	lsr	r2, r3, #31
    2ad0:	e0823003 	add	r3, r2, r3
    2ad4:	e1a030c3 	asr	r3, r3, #1
    2ad8:	e1510003 	cmp	r1, r3
    2adc:	0a000003 	beq	2af0 <bigfile+0x1a0>
    2ae0:	e59f1098 	ldr	r1, [pc, #152]	; 2b80 <bigfile+0x230>
    2ae4:	e3a00001 	mov	r0, #1
    2ae8:	eb0007bc 	bl	49e0 <printf>
    2aec:	eb0006a2 	bl	457c <exit>
    2af0:	e51b200c 	ldr	r2, [fp, #-12]
    2af4:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
    2af8:	e0823003 	add	r3, r2, r3
    2afc:	e50b300c 	str	r3, [fp, #-12]
    2b00:	e51b3008 	ldr	r3, [fp, #-8]
    2b04:	e2833001 	add	r3, r3, #1
    2b08:	e50b3008 	str	r3, [fp, #-8]
    2b0c:	eaffffcb 	b	2a40 <bigfile+0xf0>
    2b10:	e1a00000 	nop			; (mov r0, r0)
    2b14:	e51b0010 	ldr	r0, [fp, #-16]
    2b18:	eb0006c4 	bl	4630 <close>
    2b1c:	e51b300c 	ldr	r3, [fp, #-12]
    2b20:	e59f205c 	ldr	r2, [pc, #92]	; 2b84 <bigfile+0x234>
    2b24:	e1530002 	cmp	r3, r2
    2b28:	0a000003 	beq	2b3c <bigfile+0x1ec>
    2b2c:	e59f1054 	ldr	r1, [pc, #84]	; 2b88 <bigfile+0x238>
    2b30:	e3a00001 	mov	r0, #1
    2b34:	eb0007a9 	bl	49e0 <printf>
    2b38:	eb00068f 	bl	457c <exit>
    2b3c:	e59f001c 	ldr	r0, [pc, #28]	; 2b60 <bigfile+0x210>
    2b40:	eb0006e7 	bl	46e4 <unlink>
    2b44:	e59f1040 	ldr	r1, [pc, #64]	; 2b8c <bigfile+0x23c>
    2b48:	e3a00001 	mov	r0, #1
    2b4c:	eb0007a3 	bl	49e0 <printf>
    2b50:	e1a00000 	nop			; (mov r0, r0)
    2b54:	e24bd004 	sub	sp, fp, #4
    2b58:	e8bd8800 	pop	{fp, pc}
    2b5c:	00005eec 	.word	0x00005eec
    2b60:	00005efc 	.word	0x00005efc
    2b64:	00000202 	.word	0x00000202
    2b68:	00005f04 	.word	0x00005f04
    2b6c:	00006904 	.word	0x00006904
    2b70:	00005f1c 	.word	0x00005f1c
    2b74:	00005f34 	.word	0x00005f34
    2b78:	00005f4c 	.word	0x00005f4c
    2b7c:	00005f64 	.word	0x00005f64
    2b80:	00005f78 	.word	0x00005f78
    2b84:	00002ee0 	.word	0x00002ee0
    2b88:	00005f94 	.word	0x00005f94
    2b8c:	00005fb0 	.word	0x00005fb0

00002b90 <fourteen>:
    2b90:	e92d4800 	push	{fp, lr}
    2b94:	e28db004 	add	fp, sp, #4
    2b98:	e24dd008 	sub	sp, sp, #8
    2b9c:	e59f1114 	ldr	r1, [pc, #276]	; 2cb8 <fourteen+0x128>
    2ba0:	e3a00001 	mov	r0, #1
    2ba4:	eb00078d 	bl	49e0 <printf>
    2ba8:	e59f010c 	ldr	r0, [pc, #268]	; 2cbc <fourteen+0x12c>
    2bac:	eb0006e7 	bl	4750 <mkdir>
    2bb0:	e1a03000 	mov	r3, r0
    2bb4:	e3530000 	cmp	r3, #0
    2bb8:	0a000003 	beq	2bcc <fourteen+0x3c>
    2bbc:	e59f10fc 	ldr	r1, [pc, #252]	; 2cc0 <fourteen+0x130>
    2bc0:	e3a00001 	mov	r0, #1
    2bc4:	eb000785 	bl	49e0 <printf>
    2bc8:	eb00066b 	bl	457c <exit>
    2bcc:	e59f00f0 	ldr	r0, [pc, #240]	; 2cc4 <fourteen+0x134>
    2bd0:	eb0006de 	bl	4750 <mkdir>
    2bd4:	e1a03000 	mov	r3, r0
    2bd8:	e3530000 	cmp	r3, #0
    2bdc:	0a000003 	beq	2bf0 <fourteen+0x60>
    2be0:	e59f10e0 	ldr	r1, [pc, #224]	; 2cc8 <fourteen+0x138>
    2be4:	e3a00001 	mov	r0, #1
    2be8:	eb00077c 	bl	49e0 <printf>
    2bec:	eb000662 	bl	457c <exit>
    2bf0:	e3a01c02 	mov	r1, #512	; 0x200
    2bf4:	e59f00d0 	ldr	r0, [pc, #208]	; 2ccc <fourteen+0x13c>
    2bf8:	eb0006a7 	bl	469c <open>
    2bfc:	e50b0008 	str	r0, [fp, #-8]
    2c00:	e51b3008 	ldr	r3, [fp, #-8]
    2c04:	e3530000 	cmp	r3, #0
    2c08:	aa000003 	bge	2c1c <fourteen+0x8c>
    2c0c:	e59f10bc 	ldr	r1, [pc, #188]	; 2cd0 <fourteen+0x140>
    2c10:	e3a00001 	mov	r0, #1
    2c14:	eb000771 	bl	49e0 <printf>
    2c18:	eb000657 	bl	457c <exit>
    2c1c:	e51b0008 	ldr	r0, [fp, #-8]
    2c20:	eb000682 	bl	4630 <close>
    2c24:	e3a01000 	mov	r1, #0
    2c28:	e59f00a4 	ldr	r0, [pc, #164]	; 2cd4 <fourteen+0x144>
    2c2c:	eb00069a 	bl	469c <open>
    2c30:	e50b0008 	str	r0, [fp, #-8]
    2c34:	e51b3008 	ldr	r3, [fp, #-8]
    2c38:	e3530000 	cmp	r3, #0
    2c3c:	aa000003 	bge	2c50 <fourteen+0xc0>
    2c40:	e59f1090 	ldr	r1, [pc, #144]	; 2cd8 <fourteen+0x148>
    2c44:	e3a00001 	mov	r0, #1
    2c48:	eb000764 	bl	49e0 <printf>
    2c4c:	eb00064a 	bl	457c <exit>
    2c50:	e51b0008 	ldr	r0, [fp, #-8]
    2c54:	eb000675 	bl	4630 <close>
    2c58:	e59f007c 	ldr	r0, [pc, #124]	; 2cdc <fourteen+0x14c>
    2c5c:	eb0006bb 	bl	4750 <mkdir>
    2c60:	e1a03000 	mov	r3, r0
    2c64:	e3530000 	cmp	r3, #0
    2c68:	1a000003 	bne	2c7c <fourteen+0xec>
    2c6c:	e59f106c 	ldr	r1, [pc, #108]	; 2ce0 <fourteen+0x150>
    2c70:	e3a00001 	mov	r0, #1
    2c74:	eb000759 	bl	49e0 <printf>
    2c78:	eb00063f 	bl	457c <exit>
    2c7c:	e59f0060 	ldr	r0, [pc, #96]	; 2ce4 <fourteen+0x154>
    2c80:	eb0006b2 	bl	4750 <mkdir>
    2c84:	e1a03000 	mov	r3, r0
    2c88:	e3530000 	cmp	r3, #0
    2c8c:	1a000003 	bne	2ca0 <fourteen+0x110>
    2c90:	e59f1050 	ldr	r1, [pc, #80]	; 2ce8 <fourteen+0x158>
    2c94:	e3a00001 	mov	r0, #1
    2c98:	eb000750 	bl	49e0 <printf>
    2c9c:	eb000636 	bl	457c <exit>
    2ca0:	e59f1044 	ldr	r1, [pc, #68]	; 2cec <fourteen+0x15c>
    2ca4:	e3a00001 	mov	r0, #1
    2ca8:	eb00074c 	bl	49e0 <printf>
    2cac:	e1a00000 	nop			; (mov r0, r0)
    2cb0:	e24bd004 	sub	sp, fp, #4
    2cb4:	e8bd8800 	pop	{fp, pc}
    2cb8:	00005fc4 	.word	0x00005fc4
    2cbc:	00005fd4 	.word	0x00005fd4
    2cc0:	00005fe4 	.word	0x00005fe4
    2cc4:	00006004 	.word	0x00006004
    2cc8:	00006024 	.word	0x00006024
    2ccc:	00006054 	.word	0x00006054
    2cd0:	00006084 	.word	0x00006084
    2cd4:	000060c4 	.word	0x000060c4
    2cd8:	000060f4 	.word	0x000060f4
    2cdc:	00006130 	.word	0x00006130
    2ce0:	00006150 	.word	0x00006150
    2ce4:	00006180 	.word	0x00006180
    2ce8:	000061a0 	.word	0x000061a0
    2cec:	000061d4 	.word	0x000061d4

00002cf0 <rmdot>:
    2cf0:	e92d4800 	push	{fp, lr}
    2cf4:	e28db004 	add	fp, sp, #4
    2cf8:	e59f1138 	ldr	r1, [pc, #312]	; 2e38 <rmdot+0x148>
    2cfc:	e3a00001 	mov	r0, #1
    2d00:	eb000736 	bl	49e0 <printf>
    2d04:	e59f0130 	ldr	r0, [pc, #304]	; 2e3c <rmdot+0x14c>
    2d08:	eb000690 	bl	4750 <mkdir>
    2d0c:	e1a03000 	mov	r3, r0
    2d10:	e3530000 	cmp	r3, #0
    2d14:	0a000003 	beq	2d28 <rmdot+0x38>
    2d18:	e59f1120 	ldr	r1, [pc, #288]	; 2e40 <rmdot+0x150>
    2d1c:	e3a00001 	mov	r0, #1
    2d20:	eb00072e 	bl	49e0 <printf>
    2d24:	eb000614 	bl	457c <exit>
    2d28:	e59f010c 	ldr	r0, [pc, #268]	; 2e3c <rmdot+0x14c>
    2d2c:	eb000690 	bl	4774 <chdir>
    2d30:	e1a03000 	mov	r3, r0
    2d34:	e3530000 	cmp	r3, #0
    2d38:	0a000003 	beq	2d4c <rmdot+0x5c>
    2d3c:	e59f1100 	ldr	r1, [pc, #256]	; 2e44 <rmdot+0x154>
    2d40:	e3a00001 	mov	r0, #1
    2d44:	eb000725 	bl	49e0 <printf>
    2d48:	eb00060b 	bl	457c <exit>
    2d4c:	e59f00f4 	ldr	r0, [pc, #244]	; 2e48 <rmdot+0x158>
    2d50:	eb000663 	bl	46e4 <unlink>
    2d54:	e1a03000 	mov	r3, r0
    2d58:	e3530000 	cmp	r3, #0
    2d5c:	1a000003 	bne	2d70 <rmdot+0x80>
    2d60:	e59f10e4 	ldr	r1, [pc, #228]	; 2e4c <rmdot+0x15c>
    2d64:	e3a00001 	mov	r0, #1
    2d68:	eb00071c 	bl	49e0 <printf>
    2d6c:	eb000602 	bl	457c <exit>
    2d70:	e59f00d8 	ldr	r0, [pc, #216]	; 2e50 <rmdot+0x160>
    2d74:	eb00065a 	bl	46e4 <unlink>
    2d78:	e1a03000 	mov	r3, r0
    2d7c:	e3530000 	cmp	r3, #0
    2d80:	1a000003 	bne	2d94 <rmdot+0xa4>
    2d84:	e59f10c8 	ldr	r1, [pc, #200]	; 2e54 <rmdot+0x164>
    2d88:	e3a00001 	mov	r0, #1
    2d8c:	eb000713 	bl	49e0 <printf>
    2d90:	eb0005f9 	bl	457c <exit>
    2d94:	e59f00bc 	ldr	r0, [pc, #188]	; 2e58 <rmdot+0x168>
    2d98:	eb000675 	bl	4774 <chdir>
    2d9c:	e1a03000 	mov	r3, r0
    2da0:	e3530000 	cmp	r3, #0
    2da4:	0a000003 	beq	2db8 <rmdot+0xc8>
    2da8:	e59f10ac 	ldr	r1, [pc, #172]	; 2e5c <rmdot+0x16c>
    2dac:	e3a00001 	mov	r0, #1
    2db0:	eb00070a 	bl	49e0 <printf>
    2db4:	eb0005f0 	bl	457c <exit>
    2db8:	e59f00a0 	ldr	r0, [pc, #160]	; 2e60 <rmdot+0x170>
    2dbc:	eb000648 	bl	46e4 <unlink>
    2dc0:	e1a03000 	mov	r3, r0
    2dc4:	e3530000 	cmp	r3, #0
    2dc8:	1a000003 	bne	2ddc <rmdot+0xec>
    2dcc:	e59f1090 	ldr	r1, [pc, #144]	; 2e64 <rmdot+0x174>
    2dd0:	e3a00001 	mov	r0, #1
    2dd4:	eb000701 	bl	49e0 <printf>
    2dd8:	eb0005e7 	bl	457c <exit>
    2ddc:	e59f0084 	ldr	r0, [pc, #132]	; 2e68 <rmdot+0x178>
    2de0:	eb00063f 	bl	46e4 <unlink>
    2de4:	e1a03000 	mov	r3, r0
    2de8:	e3530000 	cmp	r3, #0
    2dec:	1a000003 	bne	2e00 <rmdot+0x110>
    2df0:	e59f1074 	ldr	r1, [pc, #116]	; 2e6c <rmdot+0x17c>
    2df4:	e3a00001 	mov	r0, #1
    2df8:	eb0006f8 	bl	49e0 <printf>
    2dfc:	eb0005de 	bl	457c <exit>
    2e00:	e59f0034 	ldr	r0, [pc, #52]	; 2e3c <rmdot+0x14c>
    2e04:	eb000636 	bl	46e4 <unlink>
    2e08:	e1a03000 	mov	r3, r0
    2e0c:	e3530000 	cmp	r3, #0
    2e10:	0a000003 	beq	2e24 <rmdot+0x134>
    2e14:	e59f1054 	ldr	r1, [pc, #84]	; 2e70 <rmdot+0x180>
    2e18:	e3a00001 	mov	r0, #1
    2e1c:	eb0006ef 	bl	49e0 <printf>
    2e20:	eb0005d5 	bl	457c <exit>
    2e24:	e59f1048 	ldr	r1, [pc, #72]	; 2e74 <rmdot+0x184>
    2e28:	e3a00001 	mov	r0, #1
    2e2c:	eb0006eb 	bl	49e0 <printf>
    2e30:	e1a00000 	nop			; (mov r0, r0)
    2e34:	e8bd8800 	pop	{fp, pc}
    2e38:	000061e4 	.word	0x000061e4
    2e3c:	000061f0 	.word	0x000061f0
    2e40:	000061f8 	.word	0x000061f8
    2e44:	0000620c 	.word	0x0000620c
    2e48:	00005898 	.word	0x00005898
    2e4c:	00006220 	.word	0x00006220
    2e50:	000053c8 	.word	0x000053c8
    2e54:	00006230 	.word	0x00006230
    2e58:	00006240 	.word	0x00006240
    2e5c:	00006244 	.word	0x00006244
    2e60:	00006254 	.word	0x00006254
    2e64:	0000625c 	.word	0x0000625c
    2e68:	00006274 	.word	0x00006274
    2e6c:	0000627c 	.word	0x0000627c
    2e70:	00006294 	.word	0x00006294
    2e74:	000062ac 	.word	0x000062ac

00002e78 <dirfile>:
    2e78:	e92d4800 	push	{fp, lr}
    2e7c:	e28db004 	add	fp, sp, #4
    2e80:	e24dd008 	sub	sp, sp, #8
    2e84:	e59f11d0 	ldr	r1, [pc, #464]	; 305c <dirfile+0x1e4>
    2e88:	e3a00001 	mov	r0, #1
    2e8c:	eb0006d3 	bl	49e0 <printf>
    2e90:	e3a01c02 	mov	r1, #512	; 0x200
    2e94:	e59f01c4 	ldr	r0, [pc, #452]	; 3060 <dirfile+0x1e8>
    2e98:	eb0005ff 	bl	469c <open>
    2e9c:	e50b0008 	str	r0, [fp, #-8]
    2ea0:	e51b3008 	ldr	r3, [fp, #-8]
    2ea4:	e3530000 	cmp	r3, #0
    2ea8:	aa000003 	bge	2ebc <dirfile+0x44>
    2eac:	e59f11b0 	ldr	r1, [pc, #432]	; 3064 <dirfile+0x1ec>
    2eb0:	e3a00001 	mov	r0, #1
    2eb4:	eb0006c9 	bl	49e0 <printf>
    2eb8:	eb0005af 	bl	457c <exit>
    2ebc:	e51b0008 	ldr	r0, [fp, #-8]
    2ec0:	eb0005da 	bl	4630 <close>
    2ec4:	e59f0194 	ldr	r0, [pc, #404]	; 3060 <dirfile+0x1e8>
    2ec8:	eb000629 	bl	4774 <chdir>
    2ecc:	e1a03000 	mov	r3, r0
    2ed0:	e3530000 	cmp	r3, #0
    2ed4:	1a000003 	bne	2ee8 <dirfile+0x70>
    2ed8:	e59f1188 	ldr	r1, [pc, #392]	; 3068 <dirfile+0x1f0>
    2edc:	e3a00001 	mov	r0, #1
    2ee0:	eb0006be 	bl	49e0 <printf>
    2ee4:	eb0005a4 	bl	457c <exit>
    2ee8:	e3a01000 	mov	r1, #0
    2eec:	e59f0178 	ldr	r0, [pc, #376]	; 306c <dirfile+0x1f4>
    2ef0:	eb0005e9 	bl	469c <open>
    2ef4:	e50b0008 	str	r0, [fp, #-8]
    2ef8:	e51b3008 	ldr	r3, [fp, #-8]
    2efc:	e3530000 	cmp	r3, #0
    2f00:	ba000003 	blt	2f14 <dirfile+0x9c>
    2f04:	e59f1164 	ldr	r1, [pc, #356]	; 3070 <dirfile+0x1f8>
    2f08:	e3a00001 	mov	r0, #1
    2f0c:	eb0006b3 	bl	49e0 <printf>
    2f10:	eb000599 	bl	457c <exit>
    2f14:	e3a01c02 	mov	r1, #512	; 0x200
    2f18:	e59f014c 	ldr	r0, [pc, #332]	; 306c <dirfile+0x1f4>
    2f1c:	eb0005de 	bl	469c <open>
    2f20:	e50b0008 	str	r0, [fp, #-8]
    2f24:	e51b3008 	ldr	r3, [fp, #-8]
    2f28:	e3530000 	cmp	r3, #0
    2f2c:	ba000003 	blt	2f40 <dirfile+0xc8>
    2f30:	e59f1138 	ldr	r1, [pc, #312]	; 3070 <dirfile+0x1f8>
    2f34:	e3a00001 	mov	r0, #1
    2f38:	eb0006a8 	bl	49e0 <printf>
    2f3c:	eb00058e 	bl	457c <exit>
    2f40:	e59f0124 	ldr	r0, [pc, #292]	; 306c <dirfile+0x1f4>
    2f44:	eb000601 	bl	4750 <mkdir>
    2f48:	e1a03000 	mov	r3, r0
    2f4c:	e3530000 	cmp	r3, #0
    2f50:	1a000003 	bne	2f64 <dirfile+0xec>
    2f54:	e59f1118 	ldr	r1, [pc, #280]	; 3074 <dirfile+0x1fc>
    2f58:	e3a00001 	mov	r0, #1
    2f5c:	eb00069f 	bl	49e0 <printf>
    2f60:	eb000585 	bl	457c <exit>
    2f64:	e59f0100 	ldr	r0, [pc, #256]	; 306c <dirfile+0x1f4>
    2f68:	eb0005dd 	bl	46e4 <unlink>
    2f6c:	e1a03000 	mov	r3, r0
    2f70:	e3530000 	cmp	r3, #0
    2f74:	1a000003 	bne	2f88 <dirfile+0x110>
    2f78:	e59f10f8 	ldr	r1, [pc, #248]	; 3078 <dirfile+0x200>
    2f7c:	e3a00001 	mov	r0, #1
    2f80:	eb000696 	bl	49e0 <printf>
    2f84:	eb00057c 	bl	457c <exit>
    2f88:	e59f10dc 	ldr	r1, [pc, #220]	; 306c <dirfile+0x1f4>
    2f8c:	e59f00e8 	ldr	r0, [pc, #232]	; 307c <dirfile+0x204>
    2f90:	eb0005e5 	bl	472c <link>
    2f94:	e1a03000 	mov	r3, r0
    2f98:	e3530000 	cmp	r3, #0
    2f9c:	1a000003 	bne	2fb0 <dirfile+0x138>
    2fa0:	e59f10d8 	ldr	r1, [pc, #216]	; 3080 <dirfile+0x208>
    2fa4:	e3a00001 	mov	r0, #1
    2fa8:	eb00068c 	bl	49e0 <printf>
    2fac:	eb000572 	bl	457c <exit>
    2fb0:	e59f00a8 	ldr	r0, [pc, #168]	; 3060 <dirfile+0x1e8>
    2fb4:	eb0005ca 	bl	46e4 <unlink>
    2fb8:	e1a03000 	mov	r3, r0
    2fbc:	e3530000 	cmp	r3, #0
    2fc0:	0a000003 	beq	2fd4 <dirfile+0x15c>
    2fc4:	e59f10b8 	ldr	r1, [pc, #184]	; 3084 <dirfile+0x20c>
    2fc8:	e3a00001 	mov	r0, #1
    2fcc:	eb000683 	bl	49e0 <printf>
    2fd0:	eb000569 	bl	457c <exit>
    2fd4:	e3a01002 	mov	r1, #2
    2fd8:	e59f00a8 	ldr	r0, [pc, #168]	; 3088 <dirfile+0x210>
    2fdc:	eb0005ae 	bl	469c <open>
    2fe0:	e50b0008 	str	r0, [fp, #-8]
    2fe4:	e51b3008 	ldr	r3, [fp, #-8]
    2fe8:	e3530000 	cmp	r3, #0
    2fec:	ba000003 	blt	3000 <dirfile+0x188>
    2ff0:	e59f1094 	ldr	r1, [pc, #148]	; 308c <dirfile+0x214>
    2ff4:	e3a00001 	mov	r0, #1
    2ff8:	eb000678 	bl	49e0 <printf>
    2ffc:	eb00055e 	bl	457c <exit>
    3000:	e3a01000 	mov	r1, #0
    3004:	e59f007c 	ldr	r0, [pc, #124]	; 3088 <dirfile+0x210>
    3008:	eb0005a3 	bl	469c <open>
    300c:	e50b0008 	str	r0, [fp, #-8]
    3010:	e3a02001 	mov	r2, #1
    3014:	e59f1074 	ldr	r1, [pc, #116]	; 3090 <dirfile+0x218>
    3018:	e51b0008 	ldr	r0, [fp, #-8]
    301c:	eb00057a 	bl	460c <write>
    3020:	e1a03000 	mov	r3, r0
    3024:	e3530000 	cmp	r3, #0
    3028:	da000003 	ble	303c <dirfile+0x1c4>
    302c:	e59f1060 	ldr	r1, [pc, #96]	; 3094 <dirfile+0x21c>
    3030:	e3a00001 	mov	r0, #1
    3034:	eb000669 	bl	49e0 <printf>
    3038:	eb00054f 	bl	457c <exit>
    303c:	e51b0008 	ldr	r0, [fp, #-8]
    3040:	eb00057a 	bl	4630 <close>
    3044:	e59f104c 	ldr	r1, [pc, #76]	; 3098 <dirfile+0x220>
    3048:	e3a00001 	mov	r0, #1
    304c:	eb000663 	bl	49e0 <printf>
    3050:	e1a00000 	nop			; (mov r0, r0)
    3054:	e24bd004 	sub	sp, fp, #4
    3058:	e8bd8800 	pop	{fp, pc}
    305c:	000062b8 	.word	0x000062b8
    3060:	000062c8 	.word	0x000062c8
    3064:	000062d0 	.word	0x000062d0
    3068:	000062e8 	.word	0x000062e8
    306c:	00006304 	.word	0x00006304
    3070:	00006310 	.word	0x00006310
    3074:	00006330 	.word	0x00006330
    3078:	00006350 	.word	0x00006350
    307c:	00006370 	.word	0x00006370
    3080:	00006378 	.word	0x00006378
    3084:	00006398 	.word	0x00006398
    3088:	00005898 	.word	0x00005898
    308c:	000063b0 	.word	0x000063b0
    3090:	00005484 	.word	0x00005484
    3094:	000063d0 	.word	0x000063d0
    3098:	000063e4 	.word	0x000063e4

0000309c <iref>:
    309c:	e92d4800 	push	{fp, lr}
    30a0:	e28db004 	add	fp, sp, #4
    30a4:	e24dd008 	sub	sp, sp, #8
    30a8:	e59f10f4 	ldr	r1, [pc, #244]	; 31a4 <iref+0x108>
    30ac:	e3a00001 	mov	r0, #1
    30b0:	eb00064a 	bl	49e0 <printf>
    30b4:	e3a03000 	mov	r3, #0
    30b8:	e50b3008 	str	r3, [fp, #-8]
    30bc:	ea00002d 	b	3178 <iref+0xdc>
    30c0:	e59f00e0 	ldr	r0, [pc, #224]	; 31a8 <iref+0x10c>
    30c4:	eb0005a1 	bl	4750 <mkdir>
    30c8:	e1a03000 	mov	r3, r0
    30cc:	e3530000 	cmp	r3, #0
    30d0:	0a000003 	beq	30e4 <iref+0x48>
    30d4:	e59f10d0 	ldr	r1, [pc, #208]	; 31ac <iref+0x110>
    30d8:	e3a00001 	mov	r0, #1
    30dc:	eb00063f 	bl	49e0 <printf>
    30e0:	eb000525 	bl	457c <exit>
    30e4:	e59f00bc 	ldr	r0, [pc, #188]	; 31a8 <iref+0x10c>
    30e8:	eb0005a1 	bl	4774 <chdir>
    30ec:	e1a03000 	mov	r3, r0
    30f0:	e3530000 	cmp	r3, #0
    30f4:	0a000003 	beq	3108 <iref+0x6c>
    30f8:	e59f10b0 	ldr	r1, [pc, #176]	; 31b0 <iref+0x114>
    30fc:	e3a00001 	mov	r0, #1
    3100:	eb000636 	bl	49e0 <printf>
    3104:	eb00051c 	bl	457c <exit>
    3108:	e59f00a4 	ldr	r0, [pc, #164]	; 31b4 <iref+0x118>
    310c:	eb00058f 	bl	4750 <mkdir>
    3110:	e59f109c 	ldr	r1, [pc, #156]	; 31b4 <iref+0x118>
    3114:	e59f009c 	ldr	r0, [pc, #156]	; 31b8 <iref+0x11c>
    3118:	eb000583 	bl	472c <link>
    311c:	e3a01c02 	mov	r1, #512	; 0x200
    3120:	e59f008c 	ldr	r0, [pc, #140]	; 31b4 <iref+0x118>
    3124:	eb00055c 	bl	469c <open>
    3128:	e50b000c 	str	r0, [fp, #-12]
    312c:	e51b300c 	ldr	r3, [fp, #-12]
    3130:	e3530000 	cmp	r3, #0
    3134:	ba000001 	blt	3140 <iref+0xa4>
    3138:	e51b000c 	ldr	r0, [fp, #-12]
    313c:	eb00053b 	bl	4630 <close>
    3140:	e3a01c02 	mov	r1, #512	; 0x200
    3144:	e59f0070 	ldr	r0, [pc, #112]	; 31bc <iref+0x120>
    3148:	eb000553 	bl	469c <open>
    314c:	e50b000c 	str	r0, [fp, #-12]
    3150:	e51b300c 	ldr	r3, [fp, #-12]
    3154:	e3530000 	cmp	r3, #0
    3158:	ba000001 	blt	3164 <iref+0xc8>
    315c:	e51b000c 	ldr	r0, [fp, #-12]
    3160:	eb000532 	bl	4630 <close>
    3164:	e59f0050 	ldr	r0, [pc, #80]	; 31bc <iref+0x120>
    3168:	eb00055d 	bl	46e4 <unlink>
    316c:	e51b3008 	ldr	r3, [fp, #-8]
    3170:	e2833001 	add	r3, r3, #1
    3174:	e50b3008 	str	r3, [fp, #-8]
    3178:	e51b3008 	ldr	r3, [fp, #-8]
    317c:	e3530032 	cmp	r3, #50	; 0x32
    3180:	daffffce 	ble	30c0 <iref+0x24>
    3184:	e59f0034 	ldr	r0, [pc, #52]	; 31c0 <iref+0x124>
    3188:	eb000579 	bl	4774 <chdir>
    318c:	e59f1030 	ldr	r1, [pc, #48]	; 31c4 <iref+0x128>
    3190:	e3a00001 	mov	r0, #1
    3194:	eb000611 	bl	49e0 <printf>
    3198:	e1a00000 	nop			; (mov r0, r0)
    319c:	e24bd004 	sub	sp, fp, #4
    31a0:	e8bd8800 	pop	{fp, pc}
    31a4:	000063f4 	.word	0x000063f4
    31a8:	00006408 	.word	0x00006408
    31ac:	00006410 	.word	0x00006410
    31b0:	00006424 	.word	0x00006424
    31b4:	00006438 	.word	0x00006438
    31b8:	00006370 	.word	0x00006370
    31bc:	0000643c 	.word	0x0000643c
    31c0:	00006240 	.word	0x00006240
    31c4:	00006440 	.word	0x00006440

000031c8 <forktest>:
    31c8:	e92d4800 	push	{fp, lr}
    31cc:	e28db004 	add	fp, sp, #4
    31d0:	e24dd008 	sub	sp, sp, #8
    31d4:	e59f10e0 	ldr	r1, [pc, #224]	; 32bc <forktest+0xf4>
    31d8:	e3a00001 	mov	r0, #1
    31dc:	eb0005ff 	bl	49e0 <printf>
    31e0:	e3a03000 	mov	r3, #0
    31e4:	e50b3008 	str	r3, [fp, #-8]
    31e8:	ea00000b 	b	321c <forktest+0x54>
    31ec:	eb0004d9 	bl	4558 <fork>
    31f0:	e50b000c 	str	r0, [fp, #-12]
    31f4:	e51b300c 	ldr	r3, [fp, #-12]
    31f8:	e3530000 	cmp	r3, #0
    31fc:	ba00000a 	blt	322c <forktest+0x64>
    3200:	e51b300c 	ldr	r3, [fp, #-12]
    3204:	e3530000 	cmp	r3, #0
    3208:	1a000000 	bne	3210 <forktest+0x48>
    320c:	eb0004da 	bl	457c <exit>
    3210:	e51b3008 	ldr	r3, [fp, #-8]
    3214:	e2833001 	add	r3, r3, #1
    3218:	e50b3008 	str	r3, [fp, #-8]
    321c:	e51b3008 	ldr	r3, [fp, #-8]
    3220:	e3530ffa 	cmp	r3, #1000	; 0x3e8
    3224:	bafffff0 	blt	31ec <forktest+0x24>
    3228:	ea000000 	b	3230 <forktest+0x68>
    322c:	e1a00000 	nop			; (mov r0, r0)
    3230:	e51b3008 	ldr	r3, [fp, #-8]
    3234:	e3530ffa 	cmp	r3, #1000	; 0x3e8
    3238:	1a00000e 	bne	3278 <forktest+0xb0>
    323c:	e59f107c 	ldr	r1, [pc, #124]	; 32c0 <forktest+0xf8>
    3240:	e3a00001 	mov	r0, #1
    3244:	eb0005e5 	bl	49e0 <printf>
    3248:	eb0004cb 	bl	457c <exit>
    324c:	eb0004d3 	bl	45a0 <wait>
    3250:	e1a03000 	mov	r3, r0
    3254:	e3530000 	cmp	r3, #0
    3258:	aa000003 	bge	326c <forktest+0xa4>
    325c:	e59f1060 	ldr	r1, [pc, #96]	; 32c4 <forktest+0xfc>
    3260:	e3a00001 	mov	r0, #1
    3264:	eb0005dd 	bl	49e0 <printf>
    3268:	eb0004c3 	bl	457c <exit>
    326c:	e51b3008 	ldr	r3, [fp, #-8]
    3270:	e2433001 	sub	r3, r3, #1
    3274:	e50b3008 	str	r3, [fp, #-8]
    3278:	e51b3008 	ldr	r3, [fp, #-8]
    327c:	e3530000 	cmp	r3, #0
    3280:	cafffff1 	bgt	324c <forktest+0x84>
    3284:	eb0004c5 	bl	45a0 <wait>
    3288:	e1a03000 	mov	r3, r0
    328c:	e3730001 	cmn	r3, #1
    3290:	0a000003 	beq	32a4 <forktest+0xdc>
    3294:	e59f102c 	ldr	r1, [pc, #44]	; 32c8 <forktest+0x100>
    3298:	e3a00001 	mov	r0, #1
    329c:	eb0005cf 	bl	49e0 <printf>
    32a0:	eb0004b5 	bl	457c <exit>
    32a4:	e59f1020 	ldr	r1, [pc, #32]	; 32cc <forktest+0x104>
    32a8:	e3a00001 	mov	r0, #1
    32ac:	eb0005cb 	bl	49e0 <printf>
    32b0:	e1a00000 	nop			; (mov r0, r0)
    32b4:	e24bd004 	sub	sp, fp, #4
    32b8:	e8bd8800 	pop	{fp, pc}
    32bc:	00006454 	.word	0x00006454
    32c0:	00006460 	.word	0x00006460
    32c4:	00006484 	.word	0x00006484
    32c8:	00006498 	.word	0x00006498
    32cc:	000064ac 	.word	0x000064ac

000032d0 <sbrktest>:
    32d0:	e92d4800 	push	{fp, lr}
    32d4:	e28db004 	add	fp, sp, #4
    32d8:	e24dd068 	sub	sp, sp, #104	; 0x68
    32dc:	e59f3554 	ldr	r3, [pc, #1364]	; 3838 <sbrktest+0x568>
    32e0:	e5933000 	ldr	r3, [r3]
    32e4:	e59f1550 	ldr	r1, [pc, #1360]	; 383c <sbrktest+0x56c>
    32e8:	e1a00003 	mov	r0, r3
    32ec:	eb0005bb 	bl	49e0 <printf>
    32f0:	e3a00000 	mov	r0, #0
    32f4:	eb000539 	bl	47e0 <sbrk>
    32f8:	e50b0010 	str	r0, [fp, #-16]
    32fc:	e3a00000 	mov	r0, #0
    3300:	eb000536 	bl	47e0 <sbrk>
    3304:	e50b0008 	str	r0, [fp, #-8]
    3308:	e3a03000 	mov	r3, #0
    330c:	e50b300c 	str	r3, [fp, #-12]
    3310:	ea000018 	b	3378 <sbrktest+0xa8>
    3314:	e3a00001 	mov	r0, #1
    3318:	eb000530 	bl	47e0 <sbrk>
    331c:	e50b002c 	str	r0, [fp, #-44]	; 0xffffffd4
    3320:	e51b202c 	ldr	r2, [fp, #-44]	; 0xffffffd4
    3324:	e51b3008 	ldr	r3, [fp, #-8]
    3328:	e1520003 	cmp	r2, r3
    332c:	0a000008 	beq	3354 <sbrktest+0x84>
    3330:	e59f3500 	ldr	r3, [pc, #1280]	; 3838 <sbrktest+0x568>
    3334:	e5930000 	ldr	r0, [r3]
    3338:	e51b302c 	ldr	r3, [fp, #-44]	; 0xffffffd4
    333c:	e58d3000 	str	r3, [sp]
    3340:	e51b3008 	ldr	r3, [fp, #-8]
    3344:	e51b200c 	ldr	r2, [fp, #-12]
    3348:	e59f14f0 	ldr	r1, [pc, #1264]	; 3840 <sbrktest+0x570>
    334c:	eb0005a3 	bl	49e0 <printf>
    3350:	eb000489 	bl	457c <exit>
    3354:	e51b302c 	ldr	r3, [fp, #-44]	; 0xffffffd4
    3358:	e3a02001 	mov	r2, #1
    335c:	e5c32000 	strb	r2, [r3]
    3360:	e51b302c 	ldr	r3, [fp, #-44]	; 0xffffffd4
    3364:	e2833001 	add	r3, r3, #1
    3368:	e50b3008 	str	r3, [fp, #-8]
    336c:	e51b300c 	ldr	r3, [fp, #-12]
    3370:	e2833001 	add	r3, r3, #1
    3374:	e50b300c 	str	r3, [fp, #-12]
    3378:	e51b300c 	ldr	r3, [fp, #-12]
    337c:	e59f24c0 	ldr	r2, [pc, #1216]	; 3844 <sbrktest+0x574>
    3380:	e1530002 	cmp	r3, r2
    3384:	daffffe2 	ble	3314 <sbrktest+0x44>
    3388:	eb000472 	bl	4558 <fork>
    338c:	e50b0014 	str	r0, [fp, #-20]	; 0xffffffec
    3390:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
    3394:	e3530000 	cmp	r3, #0
    3398:	aa000005 	bge	33b4 <sbrktest+0xe4>
    339c:	e59f3494 	ldr	r3, [pc, #1172]	; 3838 <sbrktest+0x568>
    33a0:	e5933000 	ldr	r3, [r3]
    33a4:	e59f149c 	ldr	r1, [pc, #1180]	; 3848 <sbrktest+0x578>
    33a8:	e1a00003 	mov	r0, r3
    33ac:	eb00058b 	bl	49e0 <printf>
    33b0:	eb000471 	bl	457c <exit>
    33b4:	e3a00001 	mov	r0, #1
    33b8:	eb000508 	bl	47e0 <sbrk>
    33bc:	e50b0018 	str	r0, [fp, #-24]	; 0xffffffe8
    33c0:	e3a00001 	mov	r0, #1
    33c4:	eb000505 	bl	47e0 <sbrk>
    33c8:	e50b0018 	str	r0, [fp, #-24]	; 0xffffffe8
    33cc:	e51b3008 	ldr	r3, [fp, #-8]
    33d0:	e2833001 	add	r3, r3, #1
    33d4:	e51b2018 	ldr	r2, [fp, #-24]	; 0xffffffe8
    33d8:	e1520003 	cmp	r2, r3
    33dc:	0a000005 	beq	33f8 <sbrktest+0x128>
    33e0:	e59f3450 	ldr	r3, [pc, #1104]	; 3838 <sbrktest+0x568>
    33e4:	e5933000 	ldr	r3, [r3]
    33e8:	e59f145c 	ldr	r1, [pc, #1116]	; 384c <sbrktest+0x57c>
    33ec:	e1a00003 	mov	r0, r3
    33f0:	eb00057a 	bl	49e0 <printf>
    33f4:	eb000460 	bl	457c <exit>
    33f8:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
    33fc:	e3530000 	cmp	r3, #0
    3400:	1a000000 	bne	3408 <sbrktest+0x138>
    3404:	eb00045c 	bl	457c <exit>
    3408:	eb000464 	bl	45a0 <wait>
    340c:	e3a00000 	mov	r0, #0
    3410:	eb0004f2 	bl	47e0 <sbrk>
    3414:	e50b0008 	str	r0, [fp, #-8]
    3418:	e51b3008 	ldr	r3, [fp, #-8]
    341c:	e2633519 	rsb	r3, r3, #104857600	; 0x6400000
    3420:	e50b301c 	str	r3, [fp, #-28]	; 0xffffffe4
    3424:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
    3428:	e1a00003 	mov	r0, r3
    342c:	eb0004eb 	bl	47e0 <sbrk>
    3430:	e50b0020 	str	r0, [fp, #-32]	; 0xffffffe0
    3434:	e51b2020 	ldr	r2, [fp, #-32]	; 0xffffffe0
    3438:	e51b3008 	ldr	r3, [fp, #-8]
    343c:	e1520003 	cmp	r2, r3
    3440:	0a000005 	beq	345c <sbrktest+0x18c>
    3444:	e59f33ec 	ldr	r3, [pc, #1004]	; 3838 <sbrktest+0x568>
    3448:	e5933000 	ldr	r3, [r3]
    344c:	e59f13fc 	ldr	r1, [pc, #1020]	; 3850 <sbrktest+0x580>
    3450:	e1a00003 	mov	r0, r3
    3454:	eb000561 	bl	49e0 <printf>
    3458:	eb000447 	bl	457c <exit>
    345c:	e59f33f0 	ldr	r3, [pc, #1008]	; 3854 <sbrktest+0x584>
    3460:	e50b3024 	str	r3, [fp, #-36]	; 0xffffffdc
    3464:	e51b3024 	ldr	r3, [fp, #-36]	; 0xffffffdc
    3468:	e3a02063 	mov	r2, #99	; 0x63
    346c:	e5c32000 	strb	r2, [r3]
    3470:	e3a00000 	mov	r0, #0
    3474:	eb0004d9 	bl	47e0 <sbrk>
    3478:	e50b0008 	str	r0, [fp, #-8]
    347c:	e59f03d4 	ldr	r0, [pc, #980]	; 3858 <sbrktest+0x588>
    3480:	eb0004d6 	bl	47e0 <sbrk>
    3484:	e50b0018 	str	r0, [fp, #-24]	; 0xffffffe8
    3488:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
    348c:	e3730001 	cmn	r3, #1
    3490:	1a000005 	bne	34ac <sbrktest+0x1dc>
    3494:	e59f339c 	ldr	r3, [pc, #924]	; 3838 <sbrktest+0x568>
    3498:	e5933000 	ldr	r3, [r3]
    349c:	e59f13b8 	ldr	r1, [pc, #952]	; 385c <sbrktest+0x58c>
    34a0:	e1a00003 	mov	r0, r3
    34a4:	eb00054d 	bl	49e0 <printf>
    34a8:	eb000433 	bl	457c <exit>
    34ac:	e3a00000 	mov	r0, #0
    34b0:	eb0004ca 	bl	47e0 <sbrk>
    34b4:	e50b0018 	str	r0, [fp, #-24]	; 0xffffffe8
    34b8:	e51b3008 	ldr	r3, [fp, #-8]
    34bc:	e2433a01 	sub	r3, r3, #4096	; 0x1000
    34c0:	e51b2018 	ldr	r2, [fp, #-24]	; 0xffffffe8
    34c4:	e1520003 	cmp	r2, r3
    34c8:	0a000006 	beq	34e8 <sbrktest+0x218>
    34cc:	e59f3364 	ldr	r3, [pc, #868]	; 3838 <sbrktest+0x568>
    34d0:	e5930000 	ldr	r0, [r3]
    34d4:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
    34d8:	e51b2008 	ldr	r2, [fp, #-8]
    34dc:	e59f137c 	ldr	r1, [pc, #892]	; 3860 <sbrktest+0x590>
    34e0:	eb00053e 	bl	49e0 <printf>
    34e4:	eb000424 	bl	457c <exit>
    34e8:	e3a00000 	mov	r0, #0
    34ec:	eb0004bb 	bl	47e0 <sbrk>
    34f0:	e50b0008 	str	r0, [fp, #-8]
    34f4:	e3a00a01 	mov	r0, #4096	; 0x1000
    34f8:	eb0004b8 	bl	47e0 <sbrk>
    34fc:	e50b0018 	str	r0, [fp, #-24]	; 0xffffffe8
    3500:	e51b2018 	ldr	r2, [fp, #-24]	; 0xffffffe8
    3504:	e51b3008 	ldr	r3, [fp, #-8]
    3508:	e1520003 	cmp	r2, r3
    350c:	1a000006 	bne	352c <sbrktest+0x25c>
    3510:	e3a00000 	mov	r0, #0
    3514:	eb0004b1 	bl	47e0 <sbrk>
    3518:	e1a02000 	mov	r2, r0
    351c:	e51b3008 	ldr	r3, [fp, #-8]
    3520:	e2833a01 	add	r3, r3, #4096	; 0x1000
    3524:	e1520003 	cmp	r2, r3
    3528:	0a000006 	beq	3548 <sbrktest+0x278>
    352c:	e59f3304 	ldr	r3, [pc, #772]	; 3838 <sbrktest+0x568>
    3530:	e5930000 	ldr	r0, [r3]
    3534:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
    3538:	e51b2008 	ldr	r2, [fp, #-8]
    353c:	e59f1320 	ldr	r1, [pc, #800]	; 3864 <sbrktest+0x594>
    3540:	eb000526 	bl	49e0 <printf>
    3544:	eb00040c 	bl	457c <exit>
    3548:	e51b3024 	ldr	r3, [fp, #-36]	; 0xffffffdc
    354c:	e5d33000 	ldrb	r3, [r3]
    3550:	e3530063 	cmp	r3, #99	; 0x63
    3554:	1a000005 	bne	3570 <sbrktest+0x2a0>
    3558:	e59f32d8 	ldr	r3, [pc, #728]	; 3838 <sbrktest+0x568>
    355c:	e5933000 	ldr	r3, [r3]
    3560:	e59f1300 	ldr	r1, [pc, #768]	; 3868 <sbrktest+0x598>
    3564:	e1a00003 	mov	r0, r3
    3568:	eb00051c 	bl	49e0 <printf>
    356c:	eb000402 	bl	457c <exit>
    3570:	e3a00000 	mov	r0, #0
    3574:	eb000499 	bl	47e0 <sbrk>
    3578:	e50b0008 	str	r0, [fp, #-8]
    357c:	e3a00000 	mov	r0, #0
    3580:	eb000496 	bl	47e0 <sbrk>
    3584:	e1a02000 	mov	r2, r0
    3588:	e51b3010 	ldr	r3, [fp, #-16]
    358c:	e0433002 	sub	r3, r3, r2
    3590:	e1a00003 	mov	r0, r3
    3594:	eb000491 	bl	47e0 <sbrk>
    3598:	e50b0018 	str	r0, [fp, #-24]	; 0xffffffe8
    359c:	e51b2018 	ldr	r2, [fp, #-24]	; 0xffffffe8
    35a0:	e51b3008 	ldr	r3, [fp, #-8]
    35a4:	e1520003 	cmp	r2, r3
    35a8:	0a000006 	beq	35c8 <sbrktest+0x2f8>
    35ac:	e59f3284 	ldr	r3, [pc, #644]	; 3838 <sbrktest+0x568>
    35b0:	e5930000 	ldr	r0, [r3]
    35b4:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
    35b8:	e51b2008 	ldr	r2, [fp, #-8]
    35bc:	e59f12a8 	ldr	r1, [pc, #680]	; 386c <sbrktest+0x59c>
    35c0:	eb000506 	bl	49e0 <printf>
    35c4:	eb0003ec 	bl	457c <exit>
    35c8:	e3a03102 	mov	r3, #-2147483648	; 0x80000000
    35cc:	e50b3008 	str	r3, [fp, #-8]
    35d0:	ea00001e 	b	3650 <sbrktest+0x380>
    35d4:	eb000478 	bl	47bc <getpid>
    35d8:	e50b0028 	str	r0, [fp, #-40]	; 0xffffffd8
    35dc:	eb0003dd 	bl	4558 <fork>
    35e0:	e50b0014 	str	r0, [fp, #-20]	; 0xffffffec
    35e4:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
    35e8:	e3530000 	cmp	r3, #0
    35ec:	aa000005 	bge	3608 <sbrktest+0x338>
    35f0:	e59f3240 	ldr	r3, [pc, #576]	; 3838 <sbrktest+0x568>
    35f4:	e5933000 	ldr	r3, [r3]
    35f8:	e59f1270 	ldr	r1, [pc, #624]	; 3870 <sbrktest+0x5a0>
    35fc:	e1a00003 	mov	r0, r3
    3600:	eb0004f6 	bl	49e0 <printf>
    3604:	eb0003dc 	bl	457c <exit>
    3608:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
    360c:	e3530000 	cmp	r3, #0
    3610:	1a000009 	bne	363c <sbrktest+0x36c>
    3614:	e59f321c 	ldr	r3, [pc, #540]	; 3838 <sbrktest+0x568>
    3618:	e5930000 	ldr	r0, [r3]
    361c:	e51b3008 	ldr	r3, [fp, #-8]
    3620:	e5d33000 	ldrb	r3, [r3]
    3624:	e51b2008 	ldr	r2, [fp, #-8]
    3628:	e59f1244 	ldr	r1, [pc, #580]	; 3874 <sbrktest+0x5a4>
    362c:	eb0004eb 	bl	49e0 <printf>
    3630:	e51b0028 	ldr	r0, [fp, #-40]	; 0xffffffd8
    3634:	eb000406 	bl	4654 <kill>
    3638:	eb0003cf 	bl	457c <exit>
    363c:	eb0003d7 	bl	45a0 <wait>
    3640:	e51b3008 	ldr	r3, [fp, #-8]
    3644:	e2833cc3 	add	r3, r3, #49920	; 0xc300
    3648:	e2833050 	add	r3, r3, #80	; 0x50
    364c:	e50b3008 	str	r3, [fp, #-8]
    3650:	e51b3008 	ldr	r3, [fp, #-8]
    3654:	e59f221c 	ldr	r2, [pc, #540]	; 3878 <sbrktest+0x5a8>
    3658:	e1530002 	cmp	r3, r2
    365c:	9affffdc 	bls	35d4 <sbrktest+0x304>
    3660:	e24b3034 	sub	r3, fp, #52	; 0x34
    3664:	e1a00003 	mov	r0, r3
    3668:	eb0003d5 	bl	45c4 <pipe>
    366c:	e1a03000 	mov	r3, r0
    3670:	e3530000 	cmp	r3, #0
    3674:	0a000003 	beq	3688 <sbrktest+0x3b8>
    3678:	e59f11fc 	ldr	r1, [pc, #508]	; 387c <sbrktest+0x5ac>
    367c:	e3a00001 	mov	r0, #1
    3680:	eb0004d6 	bl	49e0 <printf>
    3684:	eb0003bc 	bl	457c <exit>
    3688:	e3a03000 	mov	r3, #0
    368c:	e50b300c 	str	r3, [fp, #-12]
    3690:	ea00002a 	b	3740 <sbrktest+0x470>
    3694:	eb0003af 	bl	4558 <fork>
    3698:	e1a02000 	mov	r2, r0
    369c:	e51b300c 	ldr	r3, [fp, #-12]
    36a0:	e1a03103 	lsl	r3, r3, #2
    36a4:	e2433004 	sub	r3, r3, #4
    36a8:	e083300b 	add	r3, r3, fp
    36ac:	e5032058 	str	r2, [r3, #-88]	; 0xffffffa8
    36b0:	e51b300c 	ldr	r3, [fp, #-12]
    36b4:	e1a03103 	lsl	r3, r3, #2
    36b8:	e2433004 	sub	r3, r3, #4
    36bc:	e083300b 	add	r3, r3, fp
    36c0:	e5133058 	ldr	r3, [r3, #-88]	; 0xffffffa8
    36c4:	e3530000 	cmp	r3, #0
    36c8:	1a00000d 	bne	3704 <sbrktest+0x434>
    36cc:	e3a00000 	mov	r0, #0
    36d0:	eb000442 	bl	47e0 <sbrk>
    36d4:	e1a03000 	mov	r3, r0
    36d8:	e2633519 	rsb	r3, r3, #104857600	; 0x6400000
    36dc:	e1a00003 	mov	r0, r3
    36e0:	eb00043e 	bl	47e0 <sbrk>
    36e4:	e51b3030 	ldr	r3, [fp, #-48]	; 0xffffffd0
    36e8:	e3a02001 	mov	r2, #1
    36ec:	e59f118c 	ldr	r1, [pc, #396]	; 3880 <sbrktest+0x5b0>
    36f0:	e1a00003 	mov	r0, r3
    36f4:	eb0003c4 	bl	460c <write>
    36f8:	e3a00ffa 	mov	r0, #1000	; 0x3e8
    36fc:	eb000440 	bl	4804 <sleep>
    3700:	eafffffc 	b	36f8 <sbrktest+0x428>
    3704:	e51b300c 	ldr	r3, [fp, #-12]
    3708:	e1a03103 	lsl	r3, r3, #2
    370c:	e2433004 	sub	r3, r3, #4
    3710:	e083300b 	add	r3, r3, fp
    3714:	e5133058 	ldr	r3, [r3, #-88]	; 0xffffffa8
    3718:	e3730001 	cmn	r3, #1
    371c:	0a000004 	beq	3734 <sbrktest+0x464>
    3720:	e51b3034 	ldr	r3, [fp, #-52]	; 0xffffffcc
    3724:	e24b105d 	sub	r1, fp, #93	; 0x5d
    3728:	e3a02001 	mov	r2, #1
    372c:	e1a00003 	mov	r0, r3
    3730:	eb0003ac 	bl	45e8 <read>
    3734:	e51b300c 	ldr	r3, [fp, #-12]
    3738:	e2833001 	add	r3, r3, #1
    373c:	e50b300c 	str	r3, [fp, #-12]
    3740:	e51b300c 	ldr	r3, [fp, #-12]
    3744:	e3530009 	cmp	r3, #9
    3748:	9affffd1 	bls	3694 <sbrktest+0x3c4>
    374c:	e3a00a01 	mov	r0, #4096	; 0x1000
    3750:	eb000422 	bl	47e0 <sbrk>
    3754:	e50b0018 	str	r0, [fp, #-24]	; 0xffffffe8
    3758:	e3a03000 	mov	r3, #0
    375c:	e50b300c 	str	r3, [fp, #-12]
    3760:	ea000013 	b	37b4 <sbrktest+0x4e4>
    3764:	e51b300c 	ldr	r3, [fp, #-12]
    3768:	e1a03103 	lsl	r3, r3, #2
    376c:	e2433004 	sub	r3, r3, #4
    3770:	e083300b 	add	r3, r3, fp
    3774:	e5133058 	ldr	r3, [r3, #-88]	; 0xffffffa8
    3778:	e3730001 	cmn	r3, #1
    377c:	0a000008 	beq	37a4 <sbrktest+0x4d4>
    3780:	e51b300c 	ldr	r3, [fp, #-12]
    3784:	e1a03103 	lsl	r3, r3, #2
    3788:	e2433004 	sub	r3, r3, #4
    378c:	e083300b 	add	r3, r3, fp
    3790:	e5133058 	ldr	r3, [r3, #-88]	; 0xffffffa8
    3794:	e1a00003 	mov	r0, r3
    3798:	eb0003ad 	bl	4654 <kill>
    379c:	eb00037f 	bl	45a0 <wait>
    37a0:	ea000000 	b	37a8 <sbrktest+0x4d8>
    37a4:	e1a00000 	nop			; (mov r0, r0)
    37a8:	e51b300c 	ldr	r3, [fp, #-12]
    37ac:	e2833001 	add	r3, r3, #1
    37b0:	e50b300c 	str	r3, [fp, #-12]
    37b4:	e51b300c 	ldr	r3, [fp, #-12]
    37b8:	e3530009 	cmp	r3, #9
    37bc:	9affffe8 	bls	3764 <sbrktest+0x494>
    37c0:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
    37c4:	e3730001 	cmn	r3, #1
    37c8:	1a000005 	bne	37e4 <sbrktest+0x514>
    37cc:	e59f3064 	ldr	r3, [pc, #100]	; 3838 <sbrktest+0x568>
    37d0:	e5933000 	ldr	r3, [r3]
    37d4:	e59f10a8 	ldr	r1, [pc, #168]	; 3884 <sbrktest+0x5b4>
    37d8:	e1a00003 	mov	r0, r3
    37dc:	eb00047f 	bl	49e0 <printf>
    37e0:	eb000365 	bl	457c <exit>
    37e4:	e3a00000 	mov	r0, #0
    37e8:	eb0003fc 	bl	47e0 <sbrk>
    37ec:	e1a02000 	mov	r2, r0
    37f0:	e51b3010 	ldr	r3, [fp, #-16]
    37f4:	e1530002 	cmp	r3, r2
    37f8:	2a000006 	bcs	3818 <sbrktest+0x548>
    37fc:	e3a00000 	mov	r0, #0
    3800:	eb0003f6 	bl	47e0 <sbrk>
    3804:	e1a02000 	mov	r2, r0
    3808:	e51b3010 	ldr	r3, [fp, #-16]
    380c:	e0433002 	sub	r3, r3, r2
    3810:	e1a00003 	mov	r0, r3
    3814:	eb0003f1 	bl	47e0 <sbrk>
    3818:	e59f3018 	ldr	r3, [pc, #24]	; 3838 <sbrktest+0x568>
    381c:	e5933000 	ldr	r3, [r3]
    3820:	e59f1060 	ldr	r1, [pc, #96]	; 3888 <sbrktest+0x5b8>
    3824:	e1a00003 	mov	r0, r3
    3828:	eb00046c 	bl	49e0 <printf>
    382c:	e1a00000 	nop			; (mov r0, r0)
    3830:	e24bd004 	sub	sp, fp, #4
    3834:	e8bd8800 	pop	{fp, pc}
    3838:	000068e8 	.word	0x000068e8
    383c:	000064bc 	.word	0x000064bc
    3840:	000064c8 	.word	0x000064c8
    3844:	00001387 	.word	0x00001387
    3848:	000064e4 	.word	0x000064e4
    384c:	000064fc 	.word	0x000064fc
    3850:	00006518 	.word	0x00006518
    3854:	063fffff 	.word	0x063fffff
    3858:	fffff000 	.word	0xfffff000
    385c:	00006558 	.word	0x00006558
    3860:	00006574 	.word	0x00006574
    3864:	000065ac 	.word	0x000065ac
    3868:	000065d4 	.word	0x000065d4
    386c:	00006604 	.word	0x00006604
    3870:	000054d4 	.word	0x000054d4
    3874:	00006628 	.word	0x00006628
    3878:	801e847f 	.word	0x801e847f
    387c:	00005414 	.word	0x00005414
    3880:	00005484 	.word	0x00005484
    3884:	00006644 	.word	0x00006644
    3888:	00006660 	.word	0x00006660

0000388c <validateint>:
    388c:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
    3890:	e28db000 	add	fp, sp, #0
    3894:	e24dd00c 	sub	sp, sp, #12
    3898:	e50b0008 	str	r0, [fp, #-8]
    389c:	e1a00000 	nop			; (mov r0, r0)
    38a0:	e28bd000 	add	sp, fp, #0
    38a4:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
    38a8:	e12fff1e 	bx	lr

000038ac <validatetest>:
    38ac:	e92d4800 	push	{fp, lr}
    38b0:	e28db004 	add	fp, sp, #4
    38b4:	e24dd010 	sub	sp, sp, #16
    38b8:	e59f30d0 	ldr	r3, [pc, #208]	; 3990 <validatetest+0xe4>
    38bc:	e5933000 	ldr	r3, [r3]
    38c0:	e59f10cc 	ldr	r1, [pc, #204]	; 3994 <validatetest+0xe8>
    38c4:	e1a00003 	mov	r0, r3
    38c8:	eb000444 	bl	49e0 <printf>
    38cc:	e59f30c4 	ldr	r3, [pc, #196]	; 3998 <validatetest+0xec>
    38d0:	e50b300c 	str	r3, [fp, #-12]
    38d4:	e3a03000 	mov	r3, #0
    38d8:	e50b3008 	str	r3, [fp, #-8]
    38dc:	ea00001f 	b	3960 <validatetest+0xb4>
    38e0:	eb00031c 	bl	4558 <fork>
    38e4:	e50b0010 	str	r0, [fp, #-16]
    38e8:	e51b3010 	ldr	r3, [fp, #-16]
    38ec:	e3530000 	cmp	r3, #0
    38f0:	1a000003 	bne	3904 <validatetest+0x58>
    38f4:	e51b3008 	ldr	r3, [fp, #-8]
    38f8:	e1a00003 	mov	r0, r3
    38fc:	ebffffe2 	bl	388c <validateint>
    3900:	eb00031d 	bl	457c <exit>
    3904:	e3a00000 	mov	r0, #0
    3908:	eb0003bd 	bl	4804 <sleep>
    390c:	e3a00000 	mov	r0, #0
    3910:	eb0003bb 	bl	4804 <sleep>
    3914:	e51b0010 	ldr	r0, [fp, #-16]
    3918:	eb00034d 	bl	4654 <kill>
    391c:	eb00031f 	bl	45a0 <wait>
    3920:	e51b3008 	ldr	r3, [fp, #-8]
    3924:	e1a01003 	mov	r1, r3
    3928:	e59f006c 	ldr	r0, [pc, #108]	; 399c <validatetest+0xf0>
    392c:	eb00037e 	bl	472c <link>
    3930:	e1a03000 	mov	r3, r0
    3934:	e3730001 	cmn	r3, #1
    3938:	0a000005 	beq	3954 <validatetest+0xa8>
    393c:	e59f304c 	ldr	r3, [pc, #76]	; 3990 <validatetest+0xe4>
    3940:	e5933000 	ldr	r3, [r3]
    3944:	e59f1054 	ldr	r1, [pc, #84]	; 39a0 <validatetest+0xf4>
    3948:	e1a00003 	mov	r0, r3
    394c:	eb000423 	bl	49e0 <printf>
    3950:	eb000309 	bl	457c <exit>
    3954:	e51b3008 	ldr	r3, [fp, #-8]
    3958:	e2833a01 	add	r3, r3, #4096	; 0x1000
    395c:	e50b3008 	str	r3, [fp, #-8]
    3960:	e51b300c 	ldr	r3, [fp, #-12]
    3964:	e51b2008 	ldr	r2, [fp, #-8]
    3968:	e1520003 	cmp	r2, r3
    396c:	9affffdb 	bls	38e0 <validatetest+0x34>
    3970:	e59f3018 	ldr	r3, [pc, #24]	; 3990 <validatetest+0xe4>
    3974:	e5933000 	ldr	r3, [r3]
    3978:	e59f1024 	ldr	r1, [pc, #36]	; 39a4 <validatetest+0xf8>
    397c:	e1a00003 	mov	r0, r3
    3980:	eb000416 	bl	49e0 <printf>
    3984:	e1a00000 	nop			; (mov r0, r0)
    3988:	e24bd004 	sub	sp, fp, #4
    398c:	e8bd8800 	pop	{fp, pc}
    3990:	000068e8 	.word	0x000068e8
    3994:	00006670 	.word	0x00006670
    3998:	00113000 	.word	0x00113000
    399c:	00006680 	.word	0x00006680
    39a0:	0000668c 	.word	0x0000668c
    39a4:	000066a8 	.word	0x000066a8

000039a8 <bsstest>:
    39a8:	e92d4800 	push	{fp, lr}
    39ac:	e28db004 	add	fp, sp, #4
    39b0:	e24dd008 	sub	sp, sp, #8
    39b4:	e59f3084 	ldr	r3, [pc, #132]	; 3a40 <bsstest+0x98>
    39b8:	e5933000 	ldr	r3, [r3]
    39bc:	e59f1080 	ldr	r1, [pc, #128]	; 3a44 <bsstest+0x9c>
    39c0:	e1a00003 	mov	r0, r3
    39c4:	eb000405 	bl	49e0 <printf>
    39c8:	e3a03000 	mov	r3, #0
    39cc:	e50b3008 	str	r3, [fp, #-8]
    39d0:	ea00000e 	b	3a10 <bsstest+0x68>
    39d4:	e59f206c 	ldr	r2, [pc, #108]	; 3a48 <bsstest+0xa0>
    39d8:	e51b3008 	ldr	r3, [fp, #-8]
    39dc:	e0823003 	add	r3, r2, r3
    39e0:	e5d33000 	ldrb	r3, [r3]
    39e4:	e3530000 	cmp	r3, #0
    39e8:	0a000005 	beq	3a04 <bsstest+0x5c>
    39ec:	e59f304c 	ldr	r3, [pc, #76]	; 3a40 <bsstest+0x98>
    39f0:	e5933000 	ldr	r3, [r3]
    39f4:	e59f1050 	ldr	r1, [pc, #80]	; 3a4c <bsstest+0xa4>
    39f8:	e1a00003 	mov	r0, r3
    39fc:	eb0003f7 	bl	49e0 <printf>
    3a00:	eb0002dd 	bl	457c <exit>
    3a04:	e51b3008 	ldr	r3, [fp, #-8]
    3a08:	e2833001 	add	r3, r3, #1
    3a0c:	e50b3008 	str	r3, [fp, #-8]
    3a10:	e51b3008 	ldr	r3, [fp, #-8]
    3a14:	e59f2034 	ldr	r2, [pc, #52]	; 3a50 <bsstest+0xa8>
    3a18:	e1530002 	cmp	r3, r2
    3a1c:	9affffec 	bls	39d4 <bsstest+0x2c>
    3a20:	e59f3018 	ldr	r3, [pc, #24]	; 3a40 <bsstest+0x98>
    3a24:	e5933000 	ldr	r3, [r3]
    3a28:	e59f1024 	ldr	r1, [pc, #36]	; 3a54 <bsstest+0xac>
    3a2c:	e1a00003 	mov	r0, r3
    3a30:	eb0003ea 	bl	49e0 <printf>
    3a34:	e1a00000 	nop			; (mov r0, r0)
    3a38:	e24bd004 	sub	sp, fp, #4
    3a3c:	e8bd8800 	pop	{fp, pc}
    3a40:	000068e8 	.word	0x000068e8
    3a44:	000066b8 	.word	0x000066b8
    3a48:	00008908 	.word	0x00008908
    3a4c:	000066c4 	.word	0x000066c4
    3a50:	0000270f 	.word	0x0000270f
    3a54:	000066d8 	.word	0x000066d8

00003a58 <bigargtest>:
    3a58:	e92d4800 	push	{fp, lr}
    3a5c:	e28db004 	add	fp, sp, #4
    3a60:	e24dd010 	sub	sp, sp, #16
    3a64:	e59f011c 	ldr	r0, [pc, #284]	; 3b88 <bigargtest+0x130>
    3a68:	eb00031d 	bl	46e4 <unlink>
    3a6c:	eb0002b9 	bl	4558 <fork>
    3a70:	e50b000c 	str	r0, [fp, #-12]
    3a74:	e51b300c 	ldr	r3, [fp, #-12]
    3a78:	e3530000 	cmp	r3, #0
    3a7c:	1a000023 	bne	3b10 <bigargtest+0xb8>
    3a80:	e3a03000 	mov	r3, #0
    3a84:	e50b3008 	str	r3, [fp, #-8]
    3a88:	ea000006 	b	3aa8 <bigargtest+0x50>
    3a8c:	e59f20f8 	ldr	r2, [pc, #248]	; 3b8c <bigargtest+0x134>
    3a90:	e51b3008 	ldr	r3, [fp, #-8]
    3a94:	e59f10f4 	ldr	r1, [pc, #244]	; 3b90 <bigargtest+0x138>
    3a98:	e7821103 	str	r1, [r2, r3, lsl #2]
    3a9c:	e51b3008 	ldr	r3, [fp, #-8]
    3aa0:	e2833001 	add	r3, r3, #1
    3aa4:	e50b3008 	str	r3, [fp, #-8]
    3aa8:	e51b3008 	ldr	r3, [fp, #-8]
    3aac:	e353001e 	cmp	r3, #30
    3ab0:	dafffff5 	ble	3a8c <bigargtest+0x34>
    3ab4:	e59f30d0 	ldr	r3, [pc, #208]	; 3b8c <bigargtest+0x134>
    3ab8:	e3a02000 	mov	r2, #0
    3abc:	e583207c 	str	r2, [r3, #124]	; 0x7c
    3ac0:	e59f30cc 	ldr	r3, [pc, #204]	; 3b94 <bigargtest+0x13c>
    3ac4:	e5933000 	ldr	r3, [r3]
    3ac8:	e59f10c8 	ldr	r1, [pc, #200]	; 3b98 <bigargtest+0x140>
    3acc:	e1a00003 	mov	r0, r3
    3ad0:	eb0003c2 	bl	49e0 <printf>
    3ad4:	e59f10b0 	ldr	r1, [pc, #176]	; 3b8c <bigargtest+0x134>
    3ad8:	e59f00bc 	ldr	r0, [pc, #188]	; 3b9c <bigargtest+0x144>
    3adc:	eb0002e5 	bl	4678 <exec>
    3ae0:	e59f30ac 	ldr	r3, [pc, #172]	; 3b94 <bigargtest+0x13c>
    3ae4:	e5933000 	ldr	r3, [r3]
    3ae8:	e59f10b0 	ldr	r1, [pc, #176]	; 3ba0 <bigargtest+0x148>
    3aec:	e1a00003 	mov	r0, r3
    3af0:	eb0003ba 	bl	49e0 <printf>
    3af4:	e3a01c02 	mov	r1, #512	; 0x200
    3af8:	e59f0088 	ldr	r0, [pc, #136]	; 3b88 <bigargtest+0x130>
    3afc:	eb0002e6 	bl	469c <open>
    3b00:	e50b0010 	str	r0, [fp, #-16]
    3b04:	e51b0010 	ldr	r0, [fp, #-16]
    3b08:	eb0002c8 	bl	4630 <close>
    3b0c:	eb00029a 	bl	457c <exit>
    3b10:	e51b300c 	ldr	r3, [fp, #-12]
    3b14:	e3530000 	cmp	r3, #0
    3b18:	aa000005 	bge	3b34 <bigargtest+0xdc>
    3b1c:	e59f3070 	ldr	r3, [pc, #112]	; 3b94 <bigargtest+0x13c>
    3b20:	e5933000 	ldr	r3, [r3]
    3b24:	e59f1078 	ldr	r1, [pc, #120]	; 3ba4 <bigargtest+0x14c>
    3b28:	e1a00003 	mov	r0, r3
    3b2c:	eb0003ab 	bl	49e0 <printf>
    3b30:	eb000291 	bl	457c <exit>
    3b34:	eb000299 	bl	45a0 <wait>
    3b38:	e3a01000 	mov	r1, #0
    3b3c:	e59f0044 	ldr	r0, [pc, #68]	; 3b88 <bigargtest+0x130>
    3b40:	eb0002d5 	bl	469c <open>
    3b44:	e50b0010 	str	r0, [fp, #-16]
    3b48:	e51b3010 	ldr	r3, [fp, #-16]
    3b4c:	e3530000 	cmp	r3, #0
    3b50:	aa000005 	bge	3b6c <bigargtest+0x114>
    3b54:	e59f3038 	ldr	r3, [pc, #56]	; 3b94 <bigargtest+0x13c>
    3b58:	e5933000 	ldr	r3, [r3]
    3b5c:	e59f1044 	ldr	r1, [pc, #68]	; 3ba8 <bigargtest+0x150>
    3b60:	e1a00003 	mov	r0, r3
    3b64:	eb00039d 	bl	49e0 <printf>
    3b68:	eb000283 	bl	457c <exit>
    3b6c:	e51b0010 	ldr	r0, [fp, #-16]
    3b70:	eb0002ae 	bl	4630 <close>
    3b74:	e59f000c 	ldr	r0, [pc, #12]	; 3b88 <bigargtest+0x130>
    3b78:	eb0002d9 	bl	46e4 <unlink>
    3b7c:	e1a00000 	nop			; (mov r0, r0)
    3b80:	e24bd004 	sub	sp, fp, #4
    3b84:	e8bd8800 	pop	{fp, pc}
    3b88:	000066e8 	.word	0x000066e8
    3b8c:	0000b018 	.word	0x0000b018
    3b90:	000066f4 	.word	0x000066f4
    3b94:	000068e8 	.word	0x000068e8
    3b98:	000067d4 	.word	0x000067d4
    3b9c:	0000509c 	.word	0x0000509c
    3ba0:	000067e4 	.word	0x000067e4
    3ba4:	000067f4 	.word	0x000067f4
    3ba8:	00006810 	.word	0x00006810

00003bac <fsfull>:
    3bac:	e92d4800 	push	{fp, lr}
    3bb0:	e28db004 	add	fp, sp, #4
    3bb4:	e24dd058 	sub	sp, sp, #88	; 0x58
    3bb8:	e3a03000 	mov	r3, #0
    3bbc:	e50b300c 	str	r3, [fp, #-12]
    3bc0:	e59f1364 	ldr	r1, [pc, #868]	; 3f2c <fsfull+0x380>
    3bc4:	e3a00001 	mov	r0, #1
    3bc8:	eb000384 	bl	49e0 <printf>
    3bcc:	e3a03000 	mov	r3, #0
    3bd0:	e50b3008 	str	r3, [fp, #-8]
    3bd4:	e3a03066 	mov	r3, #102	; 0x66
    3bd8:	e54b3058 	strb	r3, [fp, #-88]	; 0xffffffa8
    3bdc:	e51b3008 	ldr	r3, [fp, #-8]
    3be0:	e59f2348 	ldr	r2, [pc, #840]	; 3f30 <fsfull+0x384>
    3be4:	e0c21392 	smull	r1, r2, r2, r3
    3be8:	e1a02342 	asr	r2, r2, #6
    3bec:	e1a03fc3 	asr	r3, r3, #31
    3bf0:	e0423003 	sub	r3, r2, r3
    3bf4:	e6ef3073 	uxtb	r3, r3
    3bf8:	e2833030 	add	r3, r3, #48	; 0x30
    3bfc:	e6ef3073 	uxtb	r3, r3
    3c00:	e54b3057 	strb	r3, [fp, #-87]	; 0xffffffa9
    3c04:	e51b1008 	ldr	r1, [fp, #-8]
    3c08:	e59f3320 	ldr	r3, [pc, #800]	; 3f30 <fsfull+0x384>
    3c0c:	e0c32193 	smull	r2, r3, r3, r1
    3c10:	e1a02343 	asr	r2, r3, #6
    3c14:	e1a03fc1 	asr	r3, r1, #31
    3c18:	e0422003 	sub	r2, r2, r3
    3c1c:	e1a03002 	mov	r3, r2
    3c20:	e1a03283 	lsl	r3, r3, #5
    3c24:	e0433002 	sub	r3, r3, r2
    3c28:	e1a03103 	lsl	r3, r3, #2
    3c2c:	e0833002 	add	r3, r3, r2
    3c30:	e1a03183 	lsl	r3, r3, #3
    3c34:	e0412003 	sub	r2, r1, r3
    3c38:	e59f32f4 	ldr	r3, [pc, #756]	; 3f34 <fsfull+0x388>
    3c3c:	e0c31293 	smull	r1, r3, r3, r2
    3c40:	e1a012c3 	asr	r1, r3, #5
    3c44:	e1a03fc2 	asr	r3, r2, #31
    3c48:	e0413003 	sub	r3, r1, r3
    3c4c:	e6ef3073 	uxtb	r3, r3
    3c50:	e2833030 	add	r3, r3, #48	; 0x30
    3c54:	e6ef3073 	uxtb	r3, r3
    3c58:	e54b3056 	strb	r3, [fp, #-86]	; 0xffffffaa
    3c5c:	e51b1008 	ldr	r1, [fp, #-8]
    3c60:	e59f32cc 	ldr	r3, [pc, #716]	; 3f34 <fsfull+0x388>
    3c64:	e0c32193 	smull	r2, r3, r3, r1
    3c68:	e1a022c3 	asr	r2, r3, #5
    3c6c:	e1a03fc1 	asr	r3, r1, #31
    3c70:	e0422003 	sub	r2, r2, r3
    3c74:	e1a03002 	mov	r3, r2
    3c78:	e1a03103 	lsl	r3, r3, #2
    3c7c:	e0833002 	add	r3, r3, r2
    3c80:	e1a02103 	lsl	r2, r3, #2
    3c84:	e0833002 	add	r3, r3, r2
    3c88:	e1a03103 	lsl	r3, r3, #2
    3c8c:	e0412003 	sub	r2, r1, r3
    3c90:	e59f32a0 	ldr	r3, [pc, #672]	; 3f38 <fsfull+0x38c>
    3c94:	e0c31293 	smull	r1, r3, r3, r2
    3c98:	e1a01143 	asr	r1, r3, #2
    3c9c:	e1a03fc2 	asr	r3, r2, #31
    3ca0:	e0413003 	sub	r3, r1, r3
    3ca4:	e6ef3073 	uxtb	r3, r3
    3ca8:	e2833030 	add	r3, r3, #48	; 0x30
    3cac:	e6ef3073 	uxtb	r3, r3
    3cb0:	e54b3055 	strb	r3, [fp, #-85]	; 0xffffffab
    3cb4:	e51b2008 	ldr	r2, [fp, #-8]
    3cb8:	e59f3278 	ldr	r3, [pc, #632]	; 3f38 <fsfull+0x38c>
    3cbc:	e0c31293 	smull	r1, r3, r3, r2
    3cc0:	e1a01143 	asr	r1, r3, #2
    3cc4:	e1a03fc2 	asr	r3, r2, #31
    3cc8:	e0411003 	sub	r1, r1, r3
    3ccc:	e1a03001 	mov	r3, r1
    3cd0:	e1a03103 	lsl	r3, r3, #2
    3cd4:	e0833001 	add	r3, r3, r1
    3cd8:	e1a03083 	lsl	r3, r3, #1
    3cdc:	e0421003 	sub	r1, r2, r3
    3ce0:	e6ef3071 	uxtb	r3, r1
    3ce4:	e2833030 	add	r3, r3, #48	; 0x30
    3ce8:	e6ef3073 	uxtb	r3, r3
    3cec:	e54b3054 	strb	r3, [fp, #-84]	; 0xffffffac
    3cf0:	e3a03000 	mov	r3, #0
    3cf4:	e54b3053 	strb	r3, [fp, #-83]	; 0xffffffad
    3cf8:	e24b3058 	sub	r3, fp, #88	; 0x58
    3cfc:	e1a02003 	mov	r2, r3
    3d00:	e59f1234 	ldr	r1, [pc, #564]	; 3f3c <fsfull+0x390>
    3d04:	e3a00001 	mov	r0, #1
    3d08:	eb000334 	bl	49e0 <printf>
    3d0c:	e24b3058 	sub	r3, fp, #88	; 0x58
    3d10:	e59f1228 	ldr	r1, [pc, #552]	; 3f40 <fsfull+0x394>
    3d14:	e1a00003 	mov	r0, r3
    3d18:	eb00025f 	bl	469c <open>
    3d1c:	e50b0014 	str	r0, [fp, #-20]	; 0xffffffec
    3d20:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
    3d24:	e3530000 	cmp	r3, #0
    3d28:	aa000005 	bge	3d44 <fsfull+0x198>
    3d2c:	e24b3058 	sub	r3, fp, #88	; 0x58
    3d30:	e1a02003 	mov	r2, r3
    3d34:	e59f1208 	ldr	r1, [pc, #520]	; 3f44 <fsfull+0x398>
    3d38:	e3a00001 	mov	r0, #1
    3d3c:	eb000327 	bl	49e0 <printf>
    3d40:	ea000020 	b	3dc8 <fsfull+0x21c>
    3d44:	e3a03000 	mov	r3, #0
    3d48:	e50b3010 	str	r3, [fp, #-16]
    3d4c:	e3a02c02 	mov	r2, #512	; 0x200
    3d50:	e59f11f0 	ldr	r1, [pc, #496]	; 3f48 <fsfull+0x39c>
    3d54:	e51b0014 	ldr	r0, [fp, #-20]	; 0xffffffec
    3d58:	eb00022b 	bl	460c <write>
    3d5c:	e50b0018 	str	r0, [fp, #-24]	; 0xffffffe8
    3d60:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
    3d64:	e3530c02 	cmp	r3, #512	; 0x200
    3d68:	ba000007 	blt	3d8c <fsfull+0x1e0>
    3d6c:	e51b2010 	ldr	r2, [fp, #-16]
    3d70:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
    3d74:	e0823003 	add	r3, r2, r3
    3d78:	e50b3010 	str	r3, [fp, #-16]
    3d7c:	e51b300c 	ldr	r3, [fp, #-12]
    3d80:	e2833001 	add	r3, r3, #1
    3d84:	e50b300c 	str	r3, [fp, #-12]
    3d88:	eaffffef 	b	3d4c <fsfull+0x1a0>
    3d8c:	e1a00000 	nop			; (mov r0, r0)
    3d90:	e51b2010 	ldr	r2, [fp, #-16]
    3d94:	e59f11b0 	ldr	r1, [pc, #432]	; 3f4c <fsfull+0x3a0>
    3d98:	e3a00001 	mov	r0, #1
    3d9c:	eb00030f 	bl	49e0 <printf>
    3da0:	e51b0014 	ldr	r0, [fp, #-20]	; 0xffffffec
    3da4:	eb000221 	bl	4630 <close>
    3da8:	e51b3010 	ldr	r3, [fp, #-16]
    3dac:	e3530000 	cmp	r3, #0
    3db0:	0a000003 	beq	3dc4 <fsfull+0x218>
    3db4:	e51b3008 	ldr	r3, [fp, #-8]
    3db8:	e2833001 	add	r3, r3, #1
    3dbc:	e50b3008 	str	r3, [fp, #-8]
    3dc0:	eaffff83 	b	3bd4 <fsfull+0x28>
    3dc4:	e1a00000 	nop			; (mov r0, r0)
    3dc8:	ea00004e 	b	3f08 <fsfull+0x35c>
    3dcc:	e3a03066 	mov	r3, #102	; 0x66
    3dd0:	e54b3058 	strb	r3, [fp, #-88]	; 0xffffffa8
    3dd4:	e51b3008 	ldr	r3, [fp, #-8]
    3dd8:	e59f2150 	ldr	r2, [pc, #336]	; 3f30 <fsfull+0x384>
    3ddc:	e0c21392 	smull	r1, r2, r2, r3
    3de0:	e1a02342 	asr	r2, r2, #6
    3de4:	e1a03fc3 	asr	r3, r3, #31
    3de8:	e0423003 	sub	r3, r2, r3
    3dec:	e6ef3073 	uxtb	r3, r3
    3df0:	e2833030 	add	r3, r3, #48	; 0x30
    3df4:	e6ef3073 	uxtb	r3, r3
    3df8:	e54b3057 	strb	r3, [fp, #-87]	; 0xffffffa9
    3dfc:	e51b1008 	ldr	r1, [fp, #-8]
    3e00:	e59f3128 	ldr	r3, [pc, #296]	; 3f30 <fsfull+0x384>
    3e04:	e0c32193 	smull	r2, r3, r3, r1
    3e08:	e1a02343 	asr	r2, r3, #6
    3e0c:	e1a03fc1 	asr	r3, r1, #31
    3e10:	e0422003 	sub	r2, r2, r3
    3e14:	e1a03002 	mov	r3, r2
    3e18:	e1a03283 	lsl	r3, r3, #5
    3e1c:	e0433002 	sub	r3, r3, r2
    3e20:	e1a03103 	lsl	r3, r3, #2
    3e24:	e0833002 	add	r3, r3, r2
    3e28:	e1a03183 	lsl	r3, r3, #3
    3e2c:	e0412003 	sub	r2, r1, r3
    3e30:	e59f30fc 	ldr	r3, [pc, #252]	; 3f34 <fsfull+0x388>
    3e34:	e0c31293 	smull	r1, r3, r3, r2
    3e38:	e1a012c3 	asr	r1, r3, #5
    3e3c:	e1a03fc2 	asr	r3, r2, #31
    3e40:	e0413003 	sub	r3, r1, r3
    3e44:	e6ef3073 	uxtb	r3, r3
    3e48:	e2833030 	add	r3, r3, #48	; 0x30
    3e4c:	e6ef3073 	uxtb	r3, r3
    3e50:	e54b3056 	strb	r3, [fp, #-86]	; 0xffffffaa
    3e54:	e51b1008 	ldr	r1, [fp, #-8]
    3e58:	e59f30d4 	ldr	r3, [pc, #212]	; 3f34 <fsfull+0x388>
    3e5c:	e0c32193 	smull	r2, r3, r3, r1
    3e60:	e1a022c3 	asr	r2, r3, #5
    3e64:	e1a03fc1 	asr	r3, r1, #31
    3e68:	e0422003 	sub	r2, r2, r3
    3e6c:	e1a03002 	mov	r3, r2
    3e70:	e1a03103 	lsl	r3, r3, #2
    3e74:	e0833002 	add	r3, r3, r2
    3e78:	e1a02103 	lsl	r2, r3, #2
    3e7c:	e0833002 	add	r3, r3, r2
    3e80:	e1a03103 	lsl	r3, r3, #2
    3e84:	e0412003 	sub	r2, r1, r3
    3e88:	e59f30a8 	ldr	r3, [pc, #168]	; 3f38 <fsfull+0x38c>
    3e8c:	e0c31293 	smull	r1, r3, r3, r2
    3e90:	e1a01143 	asr	r1, r3, #2
    3e94:	e1a03fc2 	asr	r3, r2, #31
    3e98:	e0413003 	sub	r3, r1, r3
    3e9c:	e6ef3073 	uxtb	r3, r3
    3ea0:	e2833030 	add	r3, r3, #48	; 0x30
    3ea4:	e6ef3073 	uxtb	r3, r3
    3ea8:	e54b3055 	strb	r3, [fp, #-85]	; 0xffffffab
    3eac:	e51b2008 	ldr	r2, [fp, #-8]
    3eb0:	e59f3080 	ldr	r3, [pc, #128]	; 3f38 <fsfull+0x38c>
    3eb4:	e0c31293 	smull	r1, r3, r3, r2
    3eb8:	e1a01143 	asr	r1, r3, #2
    3ebc:	e1a03fc2 	asr	r3, r2, #31
    3ec0:	e0411003 	sub	r1, r1, r3
    3ec4:	e1a03001 	mov	r3, r1
    3ec8:	e1a03103 	lsl	r3, r3, #2
    3ecc:	e0833001 	add	r3, r3, r1
    3ed0:	e1a03083 	lsl	r3, r3, #1
    3ed4:	e0421003 	sub	r1, r2, r3
    3ed8:	e6ef3071 	uxtb	r3, r1
    3edc:	e2833030 	add	r3, r3, #48	; 0x30
    3ee0:	e6ef3073 	uxtb	r3, r3
    3ee4:	e54b3054 	strb	r3, [fp, #-84]	; 0xffffffac
    3ee8:	e3a03000 	mov	r3, #0
    3eec:	e54b3053 	strb	r3, [fp, #-83]	; 0xffffffad
    3ef0:	e24b3058 	sub	r3, fp, #88	; 0x58
    3ef4:	e1a00003 	mov	r0, r3
    3ef8:	eb0001f9 	bl	46e4 <unlink>
    3efc:	e51b3008 	ldr	r3, [fp, #-8]
    3f00:	e2433001 	sub	r3, r3, #1
    3f04:	e50b3008 	str	r3, [fp, #-8]
    3f08:	e51b3008 	ldr	r3, [fp, #-8]
    3f0c:	e3530000 	cmp	r3, #0
    3f10:	aaffffad 	bge	3dcc <fsfull+0x220>
    3f14:	e59f1034 	ldr	r1, [pc, #52]	; 3f50 <fsfull+0x3a4>
    3f18:	e3a00001 	mov	r0, #1
    3f1c:	eb0002af 	bl	49e0 <printf>
    3f20:	e1a00000 	nop			; (mov r0, r0)
    3f24:	e24bd004 	sub	sp, fp, #4
    3f28:	e8bd8800 	pop	{fp, pc}
    3f2c:	00006828 	.word	0x00006828
    3f30:	10624dd3 	.word	0x10624dd3
    3f34:	51eb851f 	.word	0x51eb851f
    3f38:	66666667 	.word	0x66666667
    3f3c:	00006838 	.word	0x00006838
    3f40:	00000202 	.word	0x00000202
    3f44:	00006844 	.word	0x00006844
    3f48:	00006904 	.word	0x00006904
    3f4c:	00006854 	.word	0x00006854
    3f50:	00006864 	.word	0x00006864

00003f54 <rand>:
    3f54:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
    3f58:	e28db000 	add	fp, sp, #0
    3f5c:	e59f3030 	ldr	r3, [pc, #48]	; 3f94 <rand+0x40>
    3f60:	e5933000 	ldr	r3, [r3]
    3f64:	e59f202c 	ldr	r2, [pc, #44]	; 3f98 <rand+0x44>
    3f68:	e0020392 	mul	r2, r2, r3
    3f6c:	e59f3028 	ldr	r3, [pc, #40]	; 3f9c <rand+0x48>
    3f70:	e0823003 	add	r3, r2, r3
    3f74:	e59f2018 	ldr	r2, [pc, #24]	; 3f94 <rand+0x40>
    3f78:	e5823000 	str	r3, [r2]
    3f7c:	e59f3010 	ldr	r3, [pc, #16]	; 3f94 <rand+0x40>
    3f80:	e5933000 	ldr	r3, [r3]
    3f84:	e1a00003 	mov	r0, r3
    3f88:	e28bd000 	add	sp, fp, #0
    3f8c:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
    3f90:	e12fff1e 	bx	lr
    3f94:	000068ec 	.word	0x000068ec
    3f98:	0019660d 	.word	0x0019660d
    3f9c:	3c6ef35f 	.word	0x3c6ef35f

00003fa0 <main>:
    3fa0:	e92d4800 	push	{fp, lr}
    3fa4:	e28db004 	add	fp, sp, #4
    3fa8:	e24dd008 	sub	sp, sp, #8
    3fac:	e50b0008 	str	r0, [fp, #-8]
    3fb0:	e50b100c 	str	r1, [fp, #-12]
    3fb4:	e59f10bc 	ldr	r1, [pc, #188]	; 4078 <main+0xd8>
    3fb8:	e3a00001 	mov	r0, #1
    3fbc:	eb000287 	bl	49e0 <printf>
    3fc0:	e3a01000 	mov	r1, #0
    3fc4:	e59f00b0 	ldr	r0, [pc, #176]	; 407c <main+0xdc>
    3fc8:	eb0001b3 	bl	469c <open>
    3fcc:	e1a03000 	mov	r3, r0
    3fd0:	e3530000 	cmp	r3, #0
    3fd4:	ba000003 	blt	3fe8 <main+0x48>
    3fd8:	e59f10a0 	ldr	r1, [pc, #160]	; 4080 <main+0xe0>
    3fdc:	e3a00001 	mov	r0, #1
    3fe0:	eb00027e 	bl	49e0 <printf>
    3fe4:	eb000164 	bl	457c <exit>
    3fe8:	e3a01c02 	mov	r1, #512	; 0x200
    3fec:	e59f0088 	ldr	r0, [pc, #136]	; 407c <main+0xdc>
    3ff0:	eb0001a9 	bl	469c <open>
    3ff4:	e1a03000 	mov	r3, r0
    3ff8:	e1a00003 	mov	r0, r3
    3ffc:	eb00018b 	bl	4630 <close>
    4000:	ebfffe94 	bl	3a58 <bigargtest>
    4004:	ebfffa0a 	bl	2834 <bigwrite>
    4008:	ebfffe92 	bl	3a58 <bigargtest>
    400c:	ebfffe65 	bl	39a8 <bsstest>
    4010:	ebfffcae 	bl	32d0 <sbrktest>
    4014:	ebfffe24 	bl	38ac <validatetest>
    4018:	ebffeff8 	bl	0 <opentest>
    401c:	ebfff02a 	bl	cc <writetest>
    4020:	ebfff0bd 	bl	31c <writetest1>
    4024:	ebfff14c 	bl	55c <createtest>
    4028:	ebfff30d 	bl	c64 <mem>
    402c:	ebfff1ed 	bl	7e8 <pipe1>
    4030:	ebfff2e1 	bl	bbc <exitwait>
    4034:	ebfffb2d 	bl	2cf0 <rmdot>
    4038:	ebfffad4 	bl	2b90 <fourteen>
    403c:	ebfffa43 	bl	2950 <bigfile>
    4040:	ebfff83d 	bl	213c <subdir>
    4044:	ebfff650 	bl	198c <concreate>
    4048:	ebfff767 	bl	1dec <linkunlink>
    404c:	ebfff5c7 	bl	1770 <linktest>
    4050:	ebfff55c 	bl	15c8 <unlinkread>
    4054:	ebfff47c 	bl	124c <createdelete>
    4058:	ebfff3d1 	bl	fa4 <twofiles>
    405c:	ebfff340 	bl	d64 <sharedfd>
    4060:	ebfffb84 	bl	2e78 <dirfile>
    4064:	ebfffc0c 	bl	309c <iref>
    4068:	ebfffc56 	bl	31c8 <forktest>
    406c:	ebfff7ba 	bl	1f5c <bigdir>
    4070:	ebfff1c2 	bl	780 <exectest>
    4074:	eb000140 	bl	457c <exit>
    4078:	0000687c 	.word	0x0000687c
    407c:	00006890 	.word	0x00006890
    4080:	000068a0 	.word	0x000068a0

00004084 <strcpy>:
    4084:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
    4088:	e28db000 	add	fp, sp, #0
    408c:	e24dd014 	sub	sp, sp, #20
    4090:	e50b0010 	str	r0, [fp, #-16]
    4094:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
    4098:	e51b3010 	ldr	r3, [fp, #-16]
    409c:	e50b3008 	str	r3, [fp, #-8]
    40a0:	e1a00000 	nop			; (mov r0, r0)
    40a4:	e51b2014 	ldr	r2, [fp, #-20]	; 0xffffffec
    40a8:	e2823001 	add	r3, r2, #1
    40ac:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
    40b0:	e51b3010 	ldr	r3, [fp, #-16]
    40b4:	e2831001 	add	r1, r3, #1
    40b8:	e50b1010 	str	r1, [fp, #-16]
    40bc:	e5d22000 	ldrb	r2, [r2]
    40c0:	e5c32000 	strb	r2, [r3]
    40c4:	e5d33000 	ldrb	r3, [r3]
    40c8:	e3530000 	cmp	r3, #0
    40cc:	1afffff4 	bne	40a4 <strcpy+0x20>
    40d0:	e51b3008 	ldr	r3, [fp, #-8]
    40d4:	e1a00003 	mov	r0, r3
    40d8:	e28bd000 	add	sp, fp, #0
    40dc:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
    40e0:	e12fff1e 	bx	lr

000040e4 <strcmp>:
    40e4:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
    40e8:	e28db000 	add	fp, sp, #0
    40ec:	e24dd00c 	sub	sp, sp, #12
    40f0:	e50b0008 	str	r0, [fp, #-8]
    40f4:	e50b100c 	str	r1, [fp, #-12]
    40f8:	ea000005 	b	4114 <strcmp+0x30>
    40fc:	e51b3008 	ldr	r3, [fp, #-8]
    4100:	e2833001 	add	r3, r3, #1
    4104:	e50b3008 	str	r3, [fp, #-8]
    4108:	e51b300c 	ldr	r3, [fp, #-12]
    410c:	e2833001 	add	r3, r3, #1
    4110:	e50b300c 	str	r3, [fp, #-12]
    4114:	e51b3008 	ldr	r3, [fp, #-8]
    4118:	e5d33000 	ldrb	r3, [r3]
    411c:	e3530000 	cmp	r3, #0
    4120:	0a000005 	beq	413c <strcmp+0x58>
    4124:	e51b3008 	ldr	r3, [fp, #-8]
    4128:	e5d32000 	ldrb	r2, [r3]
    412c:	e51b300c 	ldr	r3, [fp, #-12]
    4130:	e5d33000 	ldrb	r3, [r3]
    4134:	e1520003 	cmp	r2, r3
    4138:	0affffef 	beq	40fc <strcmp+0x18>
    413c:	e51b3008 	ldr	r3, [fp, #-8]
    4140:	e5d33000 	ldrb	r3, [r3]
    4144:	e1a02003 	mov	r2, r3
    4148:	e51b300c 	ldr	r3, [fp, #-12]
    414c:	e5d33000 	ldrb	r3, [r3]
    4150:	e0423003 	sub	r3, r2, r3
    4154:	e1a00003 	mov	r0, r3
    4158:	e28bd000 	add	sp, fp, #0
    415c:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
    4160:	e12fff1e 	bx	lr

00004164 <strlen>:
    4164:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
    4168:	e28db000 	add	fp, sp, #0
    416c:	e24dd014 	sub	sp, sp, #20
    4170:	e50b0010 	str	r0, [fp, #-16]
    4174:	e3a03000 	mov	r3, #0
    4178:	e50b3008 	str	r3, [fp, #-8]
    417c:	ea000002 	b	418c <strlen+0x28>
    4180:	e51b3008 	ldr	r3, [fp, #-8]
    4184:	e2833001 	add	r3, r3, #1
    4188:	e50b3008 	str	r3, [fp, #-8]
    418c:	e51b3008 	ldr	r3, [fp, #-8]
    4190:	e51b2010 	ldr	r2, [fp, #-16]
    4194:	e0823003 	add	r3, r2, r3
    4198:	e5d33000 	ldrb	r3, [r3]
    419c:	e3530000 	cmp	r3, #0
    41a0:	1afffff6 	bne	4180 <strlen+0x1c>
    41a4:	e51b3008 	ldr	r3, [fp, #-8]
    41a8:	e1a00003 	mov	r0, r3
    41ac:	e28bd000 	add	sp, fp, #0
    41b0:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
    41b4:	e12fff1e 	bx	lr

000041b8 <memset>:
    41b8:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
    41bc:	e28db000 	add	fp, sp, #0
    41c0:	e24dd024 	sub	sp, sp, #36	; 0x24
    41c4:	e50b0018 	str	r0, [fp, #-24]	; 0xffffffe8
    41c8:	e50b101c 	str	r1, [fp, #-28]	; 0xffffffe4
    41cc:	e50b2020 	str	r2, [fp, #-32]	; 0xffffffe0
    41d0:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
    41d4:	e50b3008 	str	r3, [fp, #-8]
    41d8:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
    41dc:	e54b300d 	strb	r3, [fp, #-13]
    41e0:	e55b300d 	ldrb	r3, [fp, #-13]
    41e4:	e1a02c03 	lsl	r2, r3, #24
    41e8:	e55b300d 	ldrb	r3, [fp, #-13]
    41ec:	e1a03803 	lsl	r3, r3, #16
    41f0:	e1822003 	orr	r2, r2, r3
    41f4:	e55b300d 	ldrb	r3, [fp, #-13]
    41f8:	e1a03403 	lsl	r3, r3, #8
    41fc:	e1822003 	orr	r2, r2, r3
    4200:	e55b300d 	ldrb	r3, [fp, #-13]
    4204:	e1823003 	orr	r3, r2, r3
    4208:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
    420c:	ea000008 	b	4234 <memset+0x7c>
    4210:	e51b3008 	ldr	r3, [fp, #-8]
    4214:	e55b200d 	ldrb	r2, [fp, #-13]
    4218:	e5c32000 	strb	r2, [r3]
    421c:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
    4220:	e2433001 	sub	r3, r3, #1
    4224:	e50b3020 	str	r3, [fp, #-32]	; 0xffffffe0
    4228:	e51b3008 	ldr	r3, [fp, #-8]
    422c:	e2833001 	add	r3, r3, #1
    4230:	e50b3008 	str	r3, [fp, #-8]
    4234:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
    4238:	e3530000 	cmp	r3, #0
    423c:	0a000003 	beq	4250 <memset+0x98>
    4240:	e51b3008 	ldr	r3, [fp, #-8]
    4244:	e2033003 	and	r3, r3, #3
    4248:	e3530000 	cmp	r3, #0
    424c:	1affffef 	bne	4210 <memset+0x58>
    4250:	e51b3008 	ldr	r3, [fp, #-8]
    4254:	e50b300c 	str	r3, [fp, #-12]
    4258:	ea000008 	b	4280 <memset+0xc8>
    425c:	e51b300c 	ldr	r3, [fp, #-12]
    4260:	e51b2014 	ldr	r2, [fp, #-20]	; 0xffffffec
    4264:	e5832000 	str	r2, [r3]
    4268:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
    426c:	e2433004 	sub	r3, r3, #4
    4270:	e50b3020 	str	r3, [fp, #-32]	; 0xffffffe0
    4274:	e51b300c 	ldr	r3, [fp, #-12]
    4278:	e2833004 	add	r3, r3, #4
    427c:	e50b300c 	str	r3, [fp, #-12]
    4280:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
    4284:	e3530003 	cmp	r3, #3
    4288:	8afffff3 	bhi	425c <memset+0xa4>
    428c:	e51b300c 	ldr	r3, [fp, #-12]
    4290:	e50b3008 	str	r3, [fp, #-8]
    4294:	ea000008 	b	42bc <memset+0x104>
    4298:	e51b3008 	ldr	r3, [fp, #-8]
    429c:	e55b200d 	ldrb	r2, [fp, #-13]
    42a0:	e5c32000 	strb	r2, [r3]
    42a4:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
    42a8:	e2433001 	sub	r3, r3, #1
    42ac:	e50b3020 	str	r3, [fp, #-32]	; 0xffffffe0
    42b0:	e51b3008 	ldr	r3, [fp, #-8]
    42b4:	e2833001 	add	r3, r3, #1
    42b8:	e50b3008 	str	r3, [fp, #-8]
    42bc:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
    42c0:	e3530000 	cmp	r3, #0
    42c4:	1afffff3 	bne	4298 <memset+0xe0>
    42c8:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
    42cc:	e1a00003 	mov	r0, r3
    42d0:	e28bd000 	add	sp, fp, #0
    42d4:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
    42d8:	e12fff1e 	bx	lr

000042dc <strchr>:
    42dc:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
    42e0:	e28db000 	add	fp, sp, #0
    42e4:	e24dd00c 	sub	sp, sp, #12
    42e8:	e50b0008 	str	r0, [fp, #-8]
    42ec:	e1a03001 	mov	r3, r1
    42f0:	e54b3009 	strb	r3, [fp, #-9]
    42f4:	ea000009 	b	4320 <strchr+0x44>
    42f8:	e51b3008 	ldr	r3, [fp, #-8]
    42fc:	e5d33000 	ldrb	r3, [r3]
    4300:	e55b2009 	ldrb	r2, [fp, #-9]
    4304:	e1520003 	cmp	r2, r3
    4308:	1a000001 	bne	4314 <strchr+0x38>
    430c:	e51b3008 	ldr	r3, [fp, #-8]
    4310:	ea000007 	b	4334 <strchr+0x58>
    4314:	e51b3008 	ldr	r3, [fp, #-8]
    4318:	e2833001 	add	r3, r3, #1
    431c:	e50b3008 	str	r3, [fp, #-8]
    4320:	e51b3008 	ldr	r3, [fp, #-8]
    4324:	e5d33000 	ldrb	r3, [r3]
    4328:	e3530000 	cmp	r3, #0
    432c:	1afffff1 	bne	42f8 <strchr+0x1c>
    4330:	e3a03000 	mov	r3, #0
    4334:	e1a00003 	mov	r0, r3
    4338:	e28bd000 	add	sp, fp, #0
    433c:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
    4340:	e12fff1e 	bx	lr

00004344 <gets>:
    4344:	e92d4800 	push	{fp, lr}
    4348:	e28db004 	add	fp, sp, #4
    434c:	e24dd018 	sub	sp, sp, #24
    4350:	e50b0018 	str	r0, [fp, #-24]	; 0xffffffe8
    4354:	e50b101c 	str	r1, [fp, #-28]	; 0xffffffe4
    4358:	e3a03000 	mov	r3, #0
    435c:	e50b3008 	str	r3, [fp, #-8]
    4360:	ea000016 	b	43c0 <gets+0x7c>
    4364:	e24b300d 	sub	r3, fp, #13
    4368:	e3a02001 	mov	r2, #1
    436c:	e1a01003 	mov	r1, r3
    4370:	e3a00000 	mov	r0, #0
    4374:	eb00009b 	bl	45e8 <read>
    4378:	e50b000c 	str	r0, [fp, #-12]
    437c:	e51b300c 	ldr	r3, [fp, #-12]
    4380:	e3530000 	cmp	r3, #0
    4384:	da000013 	ble	43d8 <gets+0x94>
    4388:	e51b3008 	ldr	r3, [fp, #-8]
    438c:	e2832001 	add	r2, r3, #1
    4390:	e50b2008 	str	r2, [fp, #-8]
    4394:	e1a02003 	mov	r2, r3
    4398:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
    439c:	e0833002 	add	r3, r3, r2
    43a0:	e55b200d 	ldrb	r2, [fp, #-13]
    43a4:	e5c32000 	strb	r2, [r3]
    43a8:	e55b300d 	ldrb	r3, [fp, #-13]
    43ac:	e353000a 	cmp	r3, #10
    43b0:	0a000009 	beq	43dc <gets+0x98>
    43b4:	e55b300d 	ldrb	r3, [fp, #-13]
    43b8:	e353000d 	cmp	r3, #13
    43bc:	0a000006 	beq	43dc <gets+0x98>
    43c0:	e51b3008 	ldr	r3, [fp, #-8]
    43c4:	e2833001 	add	r3, r3, #1
    43c8:	e51b201c 	ldr	r2, [fp, #-28]	; 0xffffffe4
    43cc:	e1520003 	cmp	r2, r3
    43d0:	caffffe3 	bgt	4364 <gets+0x20>
    43d4:	ea000000 	b	43dc <gets+0x98>
    43d8:	e1a00000 	nop			; (mov r0, r0)
    43dc:	e51b3008 	ldr	r3, [fp, #-8]
    43e0:	e51b2018 	ldr	r2, [fp, #-24]	; 0xffffffe8
    43e4:	e0823003 	add	r3, r2, r3
    43e8:	e3a02000 	mov	r2, #0
    43ec:	e5c32000 	strb	r2, [r3]
    43f0:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
    43f4:	e1a00003 	mov	r0, r3
    43f8:	e24bd004 	sub	sp, fp, #4
    43fc:	e8bd8800 	pop	{fp, pc}

00004400 <stat>:
    4400:	e92d4800 	push	{fp, lr}
    4404:	e28db004 	add	fp, sp, #4
    4408:	e24dd010 	sub	sp, sp, #16
    440c:	e50b0010 	str	r0, [fp, #-16]
    4410:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
    4414:	e3a01000 	mov	r1, #0
    4418:	e51b0010 	ldr	r0, [fp, #-16]
    441c:	eb00009e 	bl	469c <open>
    4420:	e50b0008 	str	r0, [fp, #-8]
    4424:	e51b3008 	ldr	r3, [fp, #-8]
    4428:	e3530000 	cmp	r3, #0
    442c:	aa000001 	bge	4438 <stat+0x38>
    4430:	e3e03000 	mvn	r3, #0
    4434:	ea000006 	b	4454 <stat+0x54>
    4438:	e51b1014 	ldr	r1, [fp, #-20]	; 0xffffffec
    443c:	e51b0008 	ldr	r0, [fp, #-8]
    4440:	eb0000b0 	bl	4708 <fstat>
    4444:	e50b000c 	str	r0, [fp, #-12]
    4448:	e51b0008 	ldr	r0, [fp, #-8]
    444c:	eb000077 	bl	4630 <close>
    4450:	e51b300c 	ldr	r3, [fp, #-12]
    4454:	e1a00003 	mov	r0, r3
    4458:	e24bd004 	sub	sp, fp, #4
    445c:	e8bd8800 	pop	{fp, pc}

00004460 <atoi>:
    4460:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
    4464:	e28db000 	add	fp, sp, #0
    4468:	e24dd014 	sub	sp, sp, #20
    446c:	e50b0010 	str	r0, [fp, #-16]
    4470:	e3a03000 	mov	r3, #0
    4474:	e50b3008 	str	r3, [fp, #-8]
    4478:	ea00000c 	b	44b0 <atoi+0x50>
    447c:	e51b2008 	ldr	r2, [fp, #-8]
    4480:	e1a03002 	mov	r3, r2
    4484:	e1a03103 	lsl	r3, r3, #2
    4488:	e0833002 	add	r3, r3, r2
    448c:	e1a03083 	lsl	r3, r3, #1
    4490:	e1a01003 	mov	r1, r3
    4494:	e51b3010 	ldr	r3, [fp, #-16]
    4498:	e2832001 	add	r2, r3, #1
    449c:	e50b2010 	str	r2, [fp, #-16]
    44a0:	e5d33000 	ldrb	r3, [r3]
    44a4:	e0813003 	add	r3, r1, r3
    44a8:	e2433030 	sub	r3, r3, #48	; 0x30
    44ac:	e50b3008 	str	r3, [fp, #-8]
    44b0:	e51b3010 	ldr	r3, [fp, #-16]
    44b4:	e5d33000 	ldrb	r3, [r3]
    44b8:	e353002f 	cmp	r3, #47	; 0x2f
    44bc:	9a000003 	bls	44d0 <atoi+0x70>
    44c0:	e51b3010 	ldr	r3, [fp, #-16]
    44c4:	e5d33000 	ldrb	r3, [r3]
    44c8:	e3530039 	cmp	r3, #57	; 0x39
    44cc:	9affffea 	bls	447c <atoi+0x1c>
    44d0:	e51b3008 	ldr	r3, [fp, #-8]
    44d4:	e1a00003 	mov	r0, r3
    44d8:	e28bd000 	add	sp, fp, #0
    44dc:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
    44e0:	e12fff1e 	bx	lr

000044e4 <memmove>:
    44e4:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
    44e8:	e28db000 	add	fp, sp, #0
    44ec:	e24dd01c 	sub	sp, sp, #28
    44f0:	e50b0010 	str	r0, [fp, #-16]
    44f4:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
    44f8:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
    44fc:	e51b3010 	ldr	r3, [fp, #-16]
    4500:	e50b3008 	str	r3, [fp, #-8]
    4504:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
    4508:	e50b300c 	str	r3, [fp, #-12]
    450c:	ea000007 	b	4530 <memmove+0x4c>
    4510:	e51b200c 	ldr	r2, [fp, #-12]
    4514:	e2823001 	add	r3, r2, #1
    4518:	e50b300c 	str	r3, [fp, #-12]
    451c:	e51b3008 	ldr	r3, [fp, #-8]
    4520:	e2831001 	add	r1, r3, #1
    4524:	e50b1008 	str	r1, [fp, #-8]
    4528:	e5d22000 	ldrb	r2, [r2]
    452c:	e5c32000 	strb	r2, [r3]
    4530:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
    4534:	e2432001 	sub	r2, r3, #1
    4538:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
    453c:	e3530000 	cmp	r3, #0
    4540:	cafffff2 	bgt	4510 <memmove+0x2c>
    4544:	e51b3010 	ldr	r3, [fp, #-16]
    4548:	e1a00003 	mov	r0, r3
    454c:	e28bd000 	add	sp, fp, #0
    4550:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
    4554:	e12fff1e 	bx	lr

00004558 <fork>:
    4558:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
    455c:	e1a04003 	mov	r4, r3
    4560:	e1a03002 	mov	r3, r2
    4564:	e1a02001 	mov	r2, r1
    4568:	e1a01000 	mov	r1, r0
    456c:	e3a00001 	mov	r0, #1
    4570:	ef000000 	svc	0x00000000
    4574:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
    4578:	e12fff1e 	bx	lr

0000457c <exit>:
    457c:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
    4580:	e1a04003 	mov	r4, r3
    4584:	e1a03002 	mov	r3, r2
    4588:	e1a02001 	mov	r2, r1
    458c:	e1a01000 	mov	r1, r0
    4590:	e3a00002 	mov	r0, #2
    4594:	ef000000 	svc	0x00000000
    4598:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
    459c:	e12fff1e 	bx	lr

000045a0 <wait>:
    45a0:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
    45a4:	e1a04003 	mov	r4, r3
    45a8:	e1a03002 	mov	r3, r2
    45ac:	e1a02001 	mov	r2, r1
    45b0:	e1a01000 	mov	r1, r0
    45b4:	e3a00003 	mov	r0, #3
    45b8:	ef000000 	svc	0x00000000
    45bc:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
    45c0:	e12fff1e 	bx	lr

000045c4 <pipe>:
    45c4:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
    45c8:	e1a04003 	mov	r4, r3
    45cc:	e1a03002 	mov	r3, r2
    45d0:	e1a02001 	mov	r2, r1
    45d4:	e1a01000 	mov	r1, r0
    45d8:	e3a00004 	mov	r0, #4
    45dc:	ef000000 	svc	0x00000000
    45e0:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
    45e4:	e12fff1e 	bx	lr

000045e8 <read>:
    45e8:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
    45ec:	e1a04003 	mov	r4, r3
    45f0:	e1a03002 	mov	r3, r2
    45f4:	e1a02001 	mov	r2, r1
    45f8:	e1a01000 	mov	r1, r0
    45fc:	e3a00005 	mov	r0, #5
    4600:	ef000000 	svc	0x00000000
    4604:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
    4608:	e12fff1e 	bx	lr

0000460c <write>:
    460c:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
    4610:	e1a04003 	mov	r4, r3
    4614:	e1a03002 	mov	r3, r2
    4618:	e1a02001 	mov	r2, r1
    461c:	e1a01000 	mov	r1, r0
    4620:	e3a00010 	mov	r0, #16
    4624:	ef000000 	svc	0x00000000
    4628:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
    462c:	e12fff1e 	bx	lr

00004630 <close>:
    4630:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
    4634:	e1a04003 	mov	r4, r3
    4638:	e1a03002 	mov	r3, r2
    463c:	e1a02001 	mov	r2, r1
    4640:	e1a01000 	mov	r1, r0
    4644:	e3a00015 	mov	r0, #21
    4648:	ef000000 	svc	0x00000000
    464c:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
    4650:	e12fff1e 	bx	lr

00004654 <kill>:
    4654:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
    4658:	e1a04003 	mov	r4, r3
    465c:	e1a03002 	mov	r3, r2
    4660:	e1a02001 	mov	r2, r1
    4664:	e1a01000 	mov	r1, r0
    4668:	e3a00006 	mov	r0, #6
    466c:	ef000000 	svc	0x00000000
    4670:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
    4674:	e12fff1e 	bx	lr

00004678 <exec>:
    4678:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
    467c:	e1a04003 	mov	r4, r3
    4680:	e1a03002 	mov	r3, r2
    4684:	e1a02001 	mov	r2, r1
    4688:	e1a01000 	mov	r1, r0
    468c:	e3a00007 	mov	r0, #7
    4690:	ef000000 	svc	0x00000000
    4694:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
    4698:	e12fff1e 	bx	lr

0000469c <open>:
    469c:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
    46a0:	e1a04003 	mov	r4, r3
    46a4:	e1a03002 	mov	r3, r2
    46a8:	e1a02001 	mov	r2, r1
    46ac:	e1a01000 	mov	r1, r0
    46b0:	e3a0000f 	mov	r0, #15
    46b4:	ef000000 	svc	0x00000000
    46b8:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
    46bc:	e12fff1e 	bx	lr

000046c0 <mknod>:
    46c0:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
    46c4:	e1a04003 	mov	r4, r3
    46c8:	e1a03002 	mov	r3, r2
    46cc:	e1a02001 	mov	r2, r1
    46d0:	e1a01000 	mov	r1, r0
    46d4:	e3a00011 	mov	r0, #17
    46d8:	ef000000 	svc	0x00000000
    46dc:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
    46e0:	e12fff1e 	bx	lr

000046e4 <unlink>:
    46e4:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
    46e8:	e1a04003 	mov	r4, r3
    46ec:	e1a03002 	mov	r3, r2
    46f0:	e1a02001 	mov	r2, r1
    46f4:	e1a01000 	mov	r1, r0
    46f8:	e3a00012 	mov	r0, #18
    46fc:	ef000000 	svc	0x00000000
    4700:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
    4704:	e12fff1e 	bx	lr

00004708 <fstat>:
    4708:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
    470c:	e1a04003 	mov	r4, r3
    4710:	e1a03002 	mov	r3, r2
    4714:	e1a02001 	mov	r2, r1
    4718:	e1a01000 	mov	r1, r0
    471c:	e3a00008 	mov	r0, #8
    4720:	ef000000 	svc	0x00000000
    4724:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
    4728:	e12fff1e 	bx	lr

0000472c <link>:
    472c:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
    4730:	e1a04003 	mov	r4, r3
    4734:	e1a03002 	mov	r3, r2
    4738:	e1a02001 	mov	r2, r1
    473c:	e1a01000 	mov	r1, r0
    4740:	e3a00013 	mov	r0, #19
    4744:	ef000000 	svc	0x00000000
    4748:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
    474c:	e12fff1e 	bx	lr

00004750 <mkdir>:
    4750:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
    4754:	e1a04003 	mov	r4, r3
    4758:	e1a03002 	mov	r3, r2
    475c:	e1a02001 	mov	r2, r1
    4760:	e1a01000 	mov	r1, r0
    4764:	e3a00014 	mov	r0, #20
    4768:	ef000000 	svc	0x00000000
    476c:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
    4770:	e12fff1e 	bx	lr

00004774 <chdir>:
    4774:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
    4778:	e1a04003 	mov	r4, r3
    477c:	e1a03002 	mov	r3, r2
    4780:	e1a02001 	mov	r2, r1
    4784:	e1a01000 	mov	r1, r0
    4788:	e3a00009 	mov	r0, #9
    478c:	ef000000 	svc	0x00000000
    4790:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
    4794:	e12fff1e 	bx	lr

00004798 <dup>:
    4798:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
    479c:	e1a04003 	mov	r4, r3
    47a0:	e1a03002 	mov	r3, r2
    47a4:	e1a02001 	mov	r2, r1
    47a8:	e1a01000 	mov	r1, r0
    47ac:	e3a0000a 	mov	r0, #10
    47b0:	ef000000 	svc	0x00000000
    47b4:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
    47b8:	e12fff1e 	bx	lr

000047bc <getpid>:
    47bc:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
    47c0:	e1a04003 	mov	r4, r3
    47c4:	e1a03002 	mov	r3, r2
    47c8:	e1a02001 	mov	r2, r1
    47cc:	e1a01000 	mov	r1, r0
    47d0:	e3a0000b 	mov	r0, #11
    47d4:	ef000000 	svc	0x00000000
    47d8:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
    47dc:	e12fff1e 	bx	lr

000047e0 <sbrk>:
    47e0:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
    47e4:	e1a04003 	mov	r4, r3
    47e8:	e1a03002 	mov	r3, r2
    47ec:	e1a02001 	mov	r2, r1
    47f0:	e1a01000 	mov	r1, r0
    47f4:	e3a0000c 	mov	r0, #12
    47f8:	ef000000 	svc	0x00000000
    47fc:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
    4800:	e12fff1e 	bx	lr

00004804 <sleep>:
    4804:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
    4808:	e1a04003 	mov	r4, r3
    480c:	e1a03002 	mov	r3, r2
    4810:	e1a02001 	mov	r2, r1
    4814:	e1a01000 	mov	r1, r0
    4818:	e3a0000d 	mov	r0, #13
    481c:	ef000000 	svc	0x00000000
    4820:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
    4824:	e12fff1e 	bx	lr

00004828 <uptime>:
    4828:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
    482c:	e1a04003 	mov	r4, r3
    4830:	e1a03002 	mov	r3, r2
    4834:	e1a02001 	mov	r2, r1
    4838:	e1a01000 	mov	r1, r0
    483c:	e3a0000e 	mov	r0, #14
    4840:	ef000000 	svc	0x00000000
    4844:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
    4848:	e12fff1e 	bx	lr

0000484c <disproc>:
    484c:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
    4850:	e1a04003 	mov	r4, r3
    4854:	e1a03002 	mov	r3, r2
    4858:	e1a02001 	mov	r2, r1
    485c:	e1a01000 	mov	r1, r0
    4860:	e3a00016 	mov	r0, #22
    4864:	ef000000 	svc	0x00000000
    4868:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
    486c:	e12fff1e 	bx	lr

00004870 <putc>:
    4870:	e92d4800 	push	{fp, lr}
    4874:	e28db004 	add	fp, sp, #4
    4878:	e24dd008 	sub	sp, sp, #8
    487c:	e50b0008 	str	r0, [fp, #-8]
    4880:	e1a03001 	mov	r3, r1
    4884:	e54b3009 	strb	r3, [fp, #-9]
    4888:	e24b3009 	sub	r3, fp, #9
    488c:	e3a02001 	mov	r2, #1
    4890:	e1a01003 	mov	r1, r3
    4894:	e51b0008 	ldr	r0, [fp, #-8]
    4898:	ebffff5b 	bl	460c <write>
    489c:	e1a00000 	nop			; (mov r0, r0)
    48a0:	e24bd004 	sub	sp, fp, #4
    48a4:	e8bd8800 	pop	{fp, pc}

000048a8 <printint>:
    48a8:	e92d4800 	push	{fp, lr}
    48ac:	e28db004 	add	fp, sp, #4
    48b0:	e24dd030 	sub	sp, sp, #48	; 0x30
    48b4:	e50b0028 	str	r0, [fp, #-40]	; 0xffffffd8
    48b8:	e50b102c 	str	r1, [fp, #-44]	; 0xffffffd4
    48bc:	e50b2030 	str	r2, [fp, #-48]	; 0xffffffd0
    48c0:	e50b3034 	str	r3, [fp, #-52]	; 0xffffffcc
    48c4:	e3a03000 	mov	r3, #0
    48c8:	e50b300c 	str	r3, [fp, #-12]
    48cc:	e51b3034 	ldr	r3, [fp, #-52]	; 0xffffffcc
    48d0:	e3530000 	cmp	r3, #0
    48d4:	0a000008 	beq	48fc <printint+0x54>
    48d8:	e51b302c 	ldr	r3, [fp, #-44]	; 0xffffffd4
    48dc:	e3530000 	cmp	r3, #0
    48e0:	aa000005 	bge	48fc <printint+0x54>
    48e4:	e3a03001 	mov	r3, #1
    48e8:	e50b300c 	str	r3, [fp, #-12]
    48ec:	e51b302c 	ldr	r3, [fp, #-44]	; 0xffffffd4
    48f0:	e2633000 	rsb	r3, r3, #0
    48f4:	e50b3010 	str	r3, [fp, #-16]
    48f8:	ea000001 	b	4904 <printint+0x5c>
    48fc:	e51b302c 	ldr	r3, [fp, #-44]	; 0xffffffd4
    4900:	e50b3010 	str	r3, [fp, #-16]
    4904:	e3a03000 	mov	r3, #0
    4908:	e50b3008 	str	r3, [fp, #-8]
    490c:	e51b2030 	ldr	r2, [fp, #-48]	; 0xffffffd0
    4910:	e51b3010 	ldr	r3, [fp, #-16]
    4914:	e1a01002 	mov	r1, r2
    4918:	e1a00003 	mov	r0, r3
    491c:	eb0001d5 	bl	5078 <__aeabi_uidivmod>
    4920:	e1a03001 	mov	r3, r1
    4924:	e1a01003 	mov	r1, r3
    4928:	e51b3008 	ldr	r3, [fp, #-8]
    492c:	e2832001 	add	r2, r3, #1
    4930:	e50b2008 	str	r2, [fp, #-8]
    4934:	e59f20a0 	ldr	r2, [pc, #160]	; 49dc <printint+0x134>
    4938:	e7d22001 	ldrb	r2, [r2, r1]
    493c:	e2433004 	sub	r3, r3, #4
    4940:	e083300b 	add	r3, r3, fp
    4944:	e543201c 	strb	r2, [r3, #-28]	; 0xffffffe4
    4948:	e51b3030 	ldr	r3, [fp, #-48]	; 0xffffffd0
    494c:	e1a01003 	mov	r1, r3
    4950:	e51b0010 	ldr	r0, [fp, #-16]
    4954:	eb00018a 	bl	4f84 <__udivsi3>
    4958:	e1a03000 	mov	r3, r0
    495c:	e50b3010 	str	r3, [fp, #-16]
    4960:	e51b3010 	ldr	r3, [fp, #-16]
    4964:	e3530000 	cmp	r3, #0
    4968:	1affffe7 	bne	490c <printint+0x64>
    496c:	e51b300c 	ldr	r3, [fp, #-12]
    4970:	e3530000 	cmp	r3, #0
    4974:	0a00000e 	beq	49b4 <printint+0x10c>
    4978:	e51b3008 	ldr	r3, [fp, #-8]
    497c:	e2832001 	add	r2, r3, #1
    4980:	e50b2008 	str	r2, [fp, #-8]
    4984:	e2433004 	sub	r3, r3, #4
    4988:	e083300b 	add	r3, r3, fp
    498c:	e3a0202d 	mov	r2, #45	; 0x2d
    4990:	e543201c 	strb	r2, [r3, #-28]	; 0xffffffe4
    4994:	ea000006 	b	49b4 <printint+0x10c>
    4998:	e24b2020 	sub	r2, fp, #32
    499c:	e51b3008 	ldr	r3, [fp, #-8]
    49a0:	e0823003 	add	r3, r2, r3
    49a4:	e5d33000 	ldrb	r3, [r3]
    49a8:	e1a01003 	mov	r1, r3
    49ac:	e51b0028 	ldr	r0, [fp, #-40]	; 0xffffffd8
    49b0:	ebffffae 	bl	4870 <putc>
    49b4:	e51b3008 	ldr	r3, [fp, #-8]
    49b8:	e2433001 	sub	r3, r3, #1
    49bc:	e50b3008 	str	r3, [fp, #-8]
    49c0:	e51b3008 	ldr	r3, [fp, #-8]
    49c4:	e3530000 	cmp	r3, #0
    49c8:	aafffff2 	bge	4998 <printint+0xf0>
    49cc:	e1a00000 	nop			; (mov r0, r0)
    49d0:	e1a00000 	nop			; (mov r0, r0)
    49d4:	e24bd004 	sub	sp, fp, #4
    49d8:	e8bd8800 	pop	{fp, pc}
    49dc:	000068f0 	.word	0x000068f0

000049e0 <printf>:
    49e0:	e92d000e 	push	{r1, r2, r3}
    49e4:	e92d4800 	push	{fp, lr}
    49e8:	e28db004 	add	fp, sp, #4
    49ec:	e24dd024 	sub	sp, sp, #36	; 0x24
    49f0:	e50b0024 	str	r0, [fp, #-36]	; 0xffffffdc
    49f4:	e3a03000 	mov	r3, #0
    49f8:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
    49fc:	e28b3008 	add	r3, fp, #8
    4a00:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
    4a04:	e3a03000 	mov	r3, #0
    4a08:	e50b3010 	str	r3, [fp, #-16]
    4a0c:	ea000074 	b	4be4 <printf+0x204>
    4a10:	e59b2004 	ldr	r2, [fp, #4]
    4a14:	e51b3010 	ldr	r3, [fp, #-16]
    4a18:	e0823003 	add	r3, r2, r3
    4a1c:	e5d33000 	ldrb	r3, [r3]
    4a20:	e50b301c 	str	r3, [fp, #-28]	; 0xffffffe4
    4a24:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
    4a28:	e3530000 	cmp	r3, #0
    4a2c:	1a00000b 	bne	4a60 <printf+0x80>
    4a30:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
    4a34:	e3530025 	cmp	r3, #37	; 0x25
    4a38:	1a000002 	bne	4a48 <printf+0x68>
    4a3c:	e3a03025 	mov	r3, #37	; 0x25
    4a40:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
    4a44:	ea000063 	b	4bd8 <printf+0x1f8>
    4a48:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
    4a4c:	e6ef3073 	uxtb	r3, r3
    4a50:	e1a01003 	mov	r1, r3
    4a54:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
    4a58:	ebffff84 	bl	4870 <putc>
    4a5c:	ea00005d 	b	4bd8 <printf+0x1f8>
    4a60:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
    4a64:	e3530025 	cmp	r3, #37	; 0x25
    4a68:	1a00005a 	bne	4bd8 <printf+0x1f8>
    4a6c:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
    4a70:	e3530064 	cmp	r3, #100	; 0x64
    4a74:	1a00000a 	bne	4aa4 <printf+0xc4>
    4a78:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
    4a7c:	e5933000 	ldr	r3, [r3]
    4a80:	e1a01003 	mov	r1, r3
    4a84:	e3a03001 	mov	r3, #1
    4a88:	e3a0200a 	mov	r2, #10
    4a8c:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
    4a90:	ebffff84 	bl	48a8 <printint>
    4a94:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
    4a98:	e2833004 	add	r3, r3, #4
    4a9c:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
    4aa0:	ea00004a 	b	4bd0 <printf+0x1f0>
    4aa4:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
    4aa8:	e3530078 	cmp	r3, #120	; 0x78
    4aac:	0a000002 	beq	4abc <printf+0xdc>
    4ab0:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
    4ab4:	e3530070 	cmp	r3, #112	; 0x70
    4ab8:	1a00000a 	bne	4ae8 <printf+0x108>
    4abc:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
    4ac0:	e5933000 	ldr	r3, [r3]
    4ac4:	e1a01003 	mov	r1, r3
    4ac8:	e3a03000 	mov	r3, #0
    4acc:	e3a02010 	mov	r2, #16
    4ad0:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
    4ad4:	ebffff73 	bl	48a8 <printint>
    4ad8:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
    4adc:	e2833004 	add	r3, r3, #4
    4ae0:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
    4ae4:	ea000039 	b	4bd0 <printf+0x1f0>
    4ae8:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
    4aec:	e3530073 	cmp	r3, #115	; 0x73
    4af0:	1a000018 	bne	4b58 <printf+0x178>
    4af4:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
    4af8:	e5933000 	ldr	r3, [r3]
    4afc:	e50b300c 	str	r3, [fp, #-12]
    4b00:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
    4b04:	e2833004 	add	r3, r3, #4
    4b08:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
    4b0c:	e51b300c 	ldr	r3, [fp, #-12]
    4b10:	e3530000 	cmp	r3, #0
    4b14:	1a00000a 	bne	4b44 <printf+0x164>
    4b18:	e59f30f4 	ldr	r3, [pc, #244]	; 4c14 <printf+0x234>
    4b1c:	e50b300c 	str	r3, [fp, #-12]
    4b20:	ea000007 	b	4b44 <printf+0x164>
    4b24:	e51b300c 	ldr	r3, [fp, #-12]
    4b28:	e5d33000 	ldrb	r3, [r3]
    4b2c:	e1a01003 	mov	r1, r3
    4b30:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
    4b34:	ebffff4d 	bl	4870 <putc>
    4b38:	e51b300c 	ldr	r3, [fp, #-12]
    4b3c:	e2833001 	add	r3, r3, #1
    4b40:	e50b300c 	str	r3, [fp, #-12]
    4b44:	e51b300c 	ldr	r3, [fp, #-12]
    4b48:	e5d33000 	ldrb	r3, [r3]
    4b4c:	e3530000 	cmp	r3, #0
    4b50:	1afffff3 	bne	4b24 <printf+0x144>
    4b54:	ea00001d 	b	4bd0 <printf+0x1f0>
    4b58:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
    4b5c:	e3530063 	cmp	r3, #99	; 0x63
    4b60:	1a000009 	bne	4b8c <printf+0x1ac>
    4b64:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
    4b68:	e5933000 	ldr	r3, [r3]
    4b6c:	e6ef3073 	uxtb	r3, r3
    4b70:	e1a01003 	mov	r1, r3
    4b74:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
    4b78:	ebffff3c 	bl	4870 <putc>
    4b7c:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
    4b80:	e2833004 	add	r3, r3, #4
    4b84:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
    4b88:	ea000010 	b	4bd0 <printf+0x1f0>
    4b8c:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
    4b90:	e3530025 	cmp	r3, #37	; 0x25
    4b94:	1a000005 	bne	4bb0 <printf+0x1d0>
    4b98:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
    4b9c:	e6ef3073 	uxtb	r3, r3
    4ba0:	e1a01003 	mov	r1, r3
    4ba4:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
    4ba8:	ebffff30 	bl	4870 <putc>
    4bac:	ea000007 	b	4bd0 <printf+0x1f0>
    4bb0:	e3a01025 	mov	r1, #37	; 0x25
    4bb4:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
    4bb8:	ebffff2c 	bl	4870 <putc>
    4bbc:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
    4bc0:	e6ef3073 	uxtb	r3, r3
    4bc4:	e1a01003 	mov	r1, r3
    4bc8:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
    4bcc:	ebffff27 	bl	4870 <putc>
    4bd0:	e3a03000 	mov	r3, #0
    4bd4:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
    4bd8:	e51b3010 	ldr	r3, [fp, #-16]
    4bdc:	e2833001 	add	r3, r3, #1
    4be0:	e50b3010 	str	r3, [fp, #-16]
    4be4:	e59b2004 	ldr	r2, [fp, #4]
    4be8:	e51b3010 	ldr	r3, [fp, #-16]
    4bec:	e0823003 	add	r3, r2, r3
    4bf0:	e5d33000 	ldrb	r3, [r3]
    4bf4:	e3530000 	cmp	r3, #0
    4bf8:	1affff84 	bne	4a10 <printf+0x30>
    4bfc:	e1a00000 	nop			; (mov r0, r0)
    4c00:	e1a00000 	nop			; (mov r0, r0)
    4c04:	e24bd004 	sub	sp, fp, #4
    4c08:	e8bd4800 	pop	{fp, lr}
    4c0c:	e28dd00c 	add	sp, sp, #12
    4c10:	e12fff1e 	bx	lr
    4c14:	000068cc 	.word	0x000068cc

00004c18 <free>:
    4c18:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
    4c1c:	e28db000 	add	fp, sp, #0
    4c20:	e24dd014 	sub	sp, sp, #20
    4c24:	e50b0010 	str	r0, [fp, #-16]
    4c28:	e51b3010 	ldr	r3, [fp, #-16]
    4c2c:	e2433008 	sub	r3, r3, #8
    4c30:	e50b300c 	str	r3, [fp, #-12]
    4c34:	e59f3154 	ldr	r3, [pc, #340]	; 4d90 <free+0x178>
    4c38:	e5933000 	ldr	r3, [r3]
    4c3c:	e50b3008 	str	r3, [fp, #-8]
    4c40:	ea000010 	b	4c88 <free+0x70>
    4c44:	e51b3008 	ldr	r3, [fp, #-8]
    4c48:	e5933000 	ldr	r3, [r3]
    4c4c:	e51b2008 	ldr	r2, [fp, #-8]
    4c50:	e1520003 	cmp	r2, r3
    4c54:	3a000008 	bcc	4c7c <free+0x64>
    4c58:	e51b200c 	ldr	r2, [fp, #-12]
    4c5c:	e51b3008 	ldr	r3, [fp, #-8]
    4c60:	e1520003 	cmp	r2, r3
    4c64:	8a000010 	bhi	4cac <free+0x94>
    4c68:	e51b3008 	ldr	r3, [fp, #-8]
    4c6c:	e5933000 	ldr	r3, [r3]
    4c70:	e51b200c 	ldr	r2, [fp, #-12]
    4c74:	e1520003 	cmp	r2, r3
    4c78:	3a00000b 	bcc	4cac <free+0x94>
    4c7c:	e51b3008 	ldr	r3, [fp, #-8]
    4c80:	e5933000 	ldr	r3, [r3]
    4c84:	e50b3008 	str	r3, [fp, #-8]
    4c88:	e51b200c 	ldr	r2, [fp, #-12]
    4c8c:	e51b3008 	ldr	r3, [fp, #-8]
    4c90:	e1520003 	cmp	r2, r3
    4c94:	9affffea 	bls	4c44 <free+0x2c>
    4c98:	e51b3008 	ldr	r3, [fp, #-8]
    4c9c:	e5933000 	ldr	r3, [r3]
    4ca0:	e51b200c 	ldr	r2, [fp, #-12]
    4ca4:	e1520003 	cmp	r2, r3
    4ca8:	2affffe5 	bcs	4c44 <free+0x2c>
    4cac:	e51b300c 	ldr	r3, [fp, #-12]
    4cb0:	e5933004 	ldr	r3, [r3, #4]
    4cb4:	e1a03183 	lsl	r3, r3, #3
    4cb8:	e51b200c 	ldr	r2, [fp, #-12]
    4cbc:	e0822003 	add	r2, r2, r3
    4cc0:	e51b3008 	ldr	r3, [fp, #-8]
    4cc4:	e5933000 	ldr	r3, [r3]
    4cc8:	e1520003 	cmp	r2, r3
    4ccc:	1a00000d 	bne	4d08 <free+0xf0>
    4cd0:	e51b300c 	ldr	r3, [fp, #-12]
    4cd4:	e5932004 	ldr	r2, [r3, #4]
    4cd8:	e51b3008 	ldr	r3, [fp, #-8]
    4cdc:	e5933000 	ldr	r3, [r3]
    4ce0:	e5933004 	ldr	r3, [r3, #4]
    4ce4:	e0822003 	add	r2, r2, r3
    4ce8:	e51b300c 	ldr	r3, [fp, #-12]
    4cec:	e5832004 	str	r2, [r3, #4]
    4cf0:	e51b3008 	ldr	r3, [fp, #-8]
    4cf4:	e5933000 	ldr	r3, [r3]
    4cf8:	e5932000 	ldr	r2, [r3]
    4cfc:	e51b300c 	ldr	r3, [fp, #-12]
    4d00:	e5832000 	str	r2, [r3]
    4d04:	ea000003 	b	4d18 <free+0x100>
    4d08:	e51b3008 	ldr	r3, [fp, #-8]
    4d0c:	e5932000 	ldr	r2, [r3]
    4d10:	e51b300c 	ldr	r3, [fp, #-12]
    4d14:	e5832000 	str	r2, [r3]
    4d18:	e51b3008 	ldr	r3, [fp, #-8]
    4d1c:	e5933004 	ldr	r3, [r3, #4]
    4d20:	e1a03183 	lsl	r3, r3, #3
    4d24:	e51b2008 	ldr	r2, [fp, #-8]
    4d28:	e0823003 	add	r3, r2, r3
    4d2c:	e51b200c 	ldr	r2, [fp, #-12]
    4d30:	e1520003 	cmp	r2, r3
    4d34:	1a00000b 	bne	4d68 <free+0x150>
    4d38:	e51b3008 	ldr	r3, [fp, #-8]
    4d3c:	e5932004 	ldr	r2, [r3, #4]
    4d40:	e51b300c 	ldr	r3, [fp, #-12]
    4d44:	e5933004 	ldr	r3, [r3, #4]
    4d48:	e0822003 	add	r2, r2, r3
    4d4c:	e51b3008 	ldr	r3, [fp, #-8]
    4d50:	e5832004 	str	r2, [r3, #4]
    4d54:	e51b300c 	ldr	r3, [fp, #-12]
    4d58:	e5932000 	ldr	r2, [r3]
    4d5c:	e51b3008 	ldr	r3, [fp, #-8]
    4d60:	e5832000 	str	r2, [r3]
    4d64:	ea000002 	b	4d74 <free+0x15c>
    4d68:	e51b3008 	ldr	r3, [fp, #-8]
    4d6c:	e51b200c 	ldr	r2, [fp, #-12]
    4d70:	e5832000 	str	r2, [r3]
    4d74:	e59f2014 	ldr	r2, [pc, #20]	; 4d90 <free+0x178>
    4d78:	e51b3008 	ldr	r3, [fp, #-8]
    4d7c:	e5823000 	str	r3, [r2]
    4d80:	e1a00000 	nop			; (mov r0, r0)
    4d84:	e28bd000 	add	sp, fp, #0
    4d88:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
    4d8c:	e12fff1e 	bx	lr
    4d90:	0000b0a0 	.word	0x0000b0a0

00004d94 <morecore>:
    4d94:	e92d4800 	push	{fp, lr}
    4d98:	e28db004 	add	fp, sp, #4
    4d9c:	e24dd010 	sub	sp, sp, #16
    4da0:	e50b0010 	str	r0, [fp, #-16]
    4da4:	e51b3010 	ldr	r3, [fp, #-16]
    4da8:	e3530a01 	cmp	r3, #4096	; 0x1000
    4dac:	2a000001 	bcs	4db8 <morecore+0x24>
    4db0:	e3a03a01 	mov	r3, #4096	; 0x1000
    4db4:	e50b3010 	str	r3, [fp, #-16]
    4db8:	e51b3010 	ldr	r3, [fp, #-16]
    4dbc:	e1a03183 	lsl	r3, r3, #3
    4dc0:	e1a00003 	mov	r0, r3
    4dc4:	ebfffe85 	bl	47e0 <sbrk>
    4dc8:	e50b0008 	str	r0, [fp, #-8]
    4dcc:	e51b3008 	ldr	r3, [fp, #-8]
    4dd0:	e3730001 	cmn	r3, #1
    4dd4:	1a000001 	bne	4de0 <morecore+0x4c>
    4dd8:	e3a03000 	mov	r3, #0
    4ddc:	ea00000a 	b	4e0c <morecore+0x78>
    4de0:	e51b3008 	ldr	r3, [fp, #-8]
    4de4:	e50b300c 	str	r3, [fp, #-12]
    4de8:	e51b300c 	ldr	r3, [fp, #-12]
    4dec:	e51b2010 	ldr	r2, [fp, #-16]
    4df0:	e5832004 	str	r2, [r3, #4]
    4df4:	e51b300c 	ldr	r3, [fp, #-12]
    4df8:	e2833008 	add	r3, r3, #8
    4dfc:	e1a00003 	mov	r0, r3
    4e00:	ebffff84 	bl	4c18 <free>
    4e04:	e59f300c 	ldr	r3, [pc, #12]	; 4e18 <morecore+0x84>
    4e08:	e5933000 	ldr	r3, [r3]
    4e0c:	e1a00003 	mov	r0, r3
    4e10:	e24bd004 	sub	sp, fp, #4
    4e14:	e8bd8800 	pop	{fp, pc}
    4e18:	0000b0a0 	.word	0x0000b0a0

00004e1c <malloc>:
    4e1c:	e92d4800 	push	{fp, lr}
    4e20:	e28db004 	add	fp, sp, #4
    4e24:	e24dd018 	sub	sp, sp, #24
    4e28:	e50b0018 	str	r0, [fp, #-24]	; 0xffffffe8
    4e2c:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
    4e30:	e2833007 	add	r3, r3, #7
    4e34:	e1a031a3 	lsr	r3, r3, #3
    4e38:	e2833001 	add	r3, r3, #1
    4e3c:	e50b3010 	str	r3, [fp, #-16]
    4e40:	e59f3134 	ldr	r3, [pc, #308]	; 4f7c <malloc+0x160>
    4e44:	e5933000 	ldr	r3, [r3]
    4e48:	e50b300c 	str	r3, [fp, #-12]
    4e4c:	e51b300c 	ldr	r3, [fp, #-12]
    4e50:	e3530000 	cmp	r3, #0
    4e54:	1a00000b 	bne	4e88 <malloc+0x6c>
    4e58:	e59f3120 	ldr	r3, [pc, #288]	; 4f80 <malloc+0x164>
    4e5c:	e50b300c 	str	r3, [fp, #-12]
    4e60:	e59f2114 	ldr	r2, [pc, #276]	; 4f7c <malloc+0x160>
    4e64:	e51b300c 	ldr	r3, [fp, #-12]
    4e68:	e5823000 	str	r3, [r2]
    4e6c:	e59f3108 	ldr	r3, [pc, #264]	; 4f7c <malloc+0x160>
    4e70:	e5933000 	ldr	r3, [r3]
    4e74:	e59f2104 	ldr	r2, [pc, #260]	; 4f80 <malloc+0x164>
    4e78:	e5823000 	str	r3, [r2]
    4e7c:	e59f30fc 	ldr	r3, [pc, #252]	; 4f80 <malloc+0x164>
    4e80:	e3a02000 	mov	r2, #0
    4e84:	e5832004 	str	r2, [r3, #4]
    4e88:	e51b300c 	ldr	r3, [fp, #-12]
    4e8c:	e5933000 	ldr	r3, [r3]
    4e90:	e50b3008 	str	r3, [fp, #-8]
    4e94:	e51b3008 	ldr	r3, [fp, #-8]
    4e98:	e5933004 	ldr	r3, [r3, #4]
    4e9c:	e51b2010 	ldr	r2, [fp, #-16]
    4ea0:	e1520003 	cmp	r2, r3
    4ea4:	8a00001e 	bhi	4f24 <malloc+0x108>
    4ea8:	e51b3008 	ldr	r3, [fp, #-8]
    4eac:	e5933004 	ldr	r3, [r3, #4]
    4eb0:	e51b2010 	ldr	r2, [fp, #-16]
    4eb4:	e1520003 	cmp	r2, r3
    4eb8:	1a000004 	bne	4ed0 <malloc+0xb4>
    4ebc:	e51b3008 	ldr	r3, [fp, #-8]
    4ec0:	e5932000 	ldr	r2, [r3]
    4ec4:	e51b300c 	ldr	r3, [fp, #-12]
    4ec8:	e5832000 	str	r2, [r3]
    4ecc:	ea00000e 	b	4f0c <malloc+0xf0>
    4ed0:	e51b3008 	ldr	r3, [fp, #-8]
    4ed4:	e5932004 	ldr	r2, [r3, #4]
    4ed8:	e51b3010 	ldr	r3, [fp, #-16]
    4edc:	e0422003 	sub	r2, r2, r3
    4ee0:	e51b3008 	ldr	r3, [fp, #-8]
    4ee4:	e5832004 	str	r2, [r3, #4]
    4ee8:	e51b3008 	ldr	r3, [fp, #-8]
    4eec:	e5933004 	ldr	r3, [r3, #4]
    4ef0:	e1a03183 	lsl	r3, r3, #3
    4ef4:	e51b2008 	ldr	r2, [fp, #-8]
    4ef8:	e0823003 	add	r3, r2, r3
    4efc:	e50b3008 	str	r3, [fp, #-8]
    4f00:	e51b3008 	ldr	r3, [fp, #-8]
    4f04:	e51b2010 	ldr	r2, [fp, #-16]
    4f08:	e5832004 	str	r2, [r3, #4]
    4f0c:	e59f2068 	ldr	r2, [pc, #104]	; 4f7c <malloc+0x160>
    4f10:	e51b300c 	ldr	r3, [fp, #-12]
    4f14:	e5823000 	str	r3, [r2]
    4f18:	e51b3008 	ldr	r3, [fp, #-8]
    4f1c:	e2833008 	add	r3, r3, #8
    4f20:	ea000012 	b	4f70 <malloc+0x154>
    4f24:	e59f3050 	ldr	r3, [pc, #80]	; 4f7c <malloc+0x160>
    4f28:	e5933000 	ldr	r3, [r3]
    4f2c:	e51b2008 	ldr	r2, [fp, #-8]
    4f30:	e1520003 	cmp	r2, r3
    4f34:	1a000007 	bne	4f58 <malloc+0x13c>
    4f38:	e51b0010 	ldr	r0, [fp, #-16]
    4f3c:	ebffff94 	bl	4d94 <morecore>
    4f40:	e50b0008 	str	r0, [fp, #-8]
    4f44:	e51b3008 	ldr	r3, [fp, #-8]
    4f48:	e3530000 	cmp	r3, #0
    4f4c:	1a000001 	bne	4f58 <malloc+0x13c>
    4f50:	e3a03000 	mov	r3, #0
    4f54:	ea000005 	b	4f70 <malloc+0x154>
    4f58:	e51b3008 	ldr	r3, [fp, #-8]
    4f5c:	e50b300c 	str	r3, [fp, #-12]
    4f60:	e51b3008 	ldr	r3, [fp, #-8]
    4f64:	e5933000 	ldr	r3, [r3]
    4f68:	e50b3008 	str	r3, [fp, #-8]
    4f6c:	eaffffc8 	b	4e94 <malloc+0x78>
    4f70:	e1a00003 	mov	r0, r3
    4f74:	e24bd004 	sub	sp, fp, #4
    4f78:	e8bd8800 	pop	{fp, pc}
    4f7c:	0000b0a0 	.word	0x0000b0a0
    4f80:	0000b098 	.word	0x0000b098

00004f84 <__udivsi3>:
    4f84:	e2512001 	subs	r2, r1, #1
    4f88:	012fff1e 	bxeq	lr
    4f8c:	3a000036 	bcc	506c <__udivsi3+0xe8>
    4f90:	e1500001 	cmp	r0, r1
    4f94:	9a000022 	bls	5024 <__udivsi3+0xa0>
    4f98:	e1110002 	tst	r1, r2
    4f9c:	0a000023 	beq	5030 <__udivsi3+0xac>
    4fa0:	e311020e 	tst	r1, #-536870912	; 0xe0000000
    4fa4:	01a01181 	lsleq	r1, r1, #3
    4fa8:	03a03008 	moveq	r3, #8
    4fac:	13a03001 	movne	r3, #1
    4fb0:	e3510201 	cmp	r1, #268435456	; 0x10000000
    4fb4:	31510000 	cmpcc	r1, r0
    4fb8:	31a01201 	lslcc	r1, r1, #4
    4fbc:	31a03203 	lslcc	r3, r3, #4
    4fc0:	3afffffa 	bcc	4fb0 <__udivsi3+0x2c>
    4fc4:	e3510102 	cmp	r1, #-2147483648	; 0x80000000
    4fc8:	31510000 	cmpcc	r1, r0
    4fcc:	31a01081 	lslcc	r1, r1, #1
    4fd0:	31a03083 	lslcc	r3, r3, #1
    4fd4:	3afffffa 	bcc	4fc4 <__udivsi3+0x40>
    4fd8:	e3a02000 	mov	r2, #0
    4fdc:	e1500001 	cmp	r0, r1
    4fe0:	20400001 	subcs	r0, r0, r1
    4fe4:	21822003 	orrcs	r2, r2, r3
    4fe8:	e15000a1 	cmp	r0, r1, lsr #1
    4fec:	204000a1 	subcs	r0, r0, r1, lsr #1
    4ff0:	218220a3 	orrcs	r2, r2, r3, lsr #1
    4ff4:	e1500121 	cmp	r0, r1, lsr #2
    4ff8:	20400121 	subcs	r0, r0, r1, lsr #2
    4ffc:	21822123 	orrcs	r2, r2, r3, lsr #2
    5000:	e15001a1 	cmp	r0, r1, lsr #3
    5004:	204001a1 	subcs	r0, r0, r1, lsr #3
    5008:	218221a3 	orrcs	r2, r2, r3, lsr #3
    500c:	e3500000 	cmp	r0, #0
    5010:	11b03223 	lsrsne	r3, r3, #4
    5014:	11a01221 	lsrne	r1, r1, #4
    5018:	1affffef 	bne	4fdc <__udivsi3+0x58>
    501c:	e1a00002 	mov	r0, r2
    5020:	e12fff1e 	bx	lr
    5024:	03a00001 	moveq	r0, #1
    5028:	13a00000 	movne	r0, #0
    502c:	e12fff1e 	bx	lr
    5030:	e3510801 	cmp	r1, #65536	; 0x10000
    5034:	21a01821 	lsrcs	r1, r1, #16
    5038:	23a02010 	movcs	r2, #16
    503c:	33a02000 	movcc	r2, #0
    5040:	e3510c01 	cmp	r1, #256	; 0x100
    5044:	21a01421 	lsrcs	r1, r1, #8
    5048:	22822008 	addcs	r2, r2, #8
    504c:	e3510010 	cmp	r1, #16
    5050:	21a01221 	lsrcs	r1, r1, #4
    5054:	22822004 	addcs	r2, r2, #4
    5058:	e3510004 	cmp	r1, #4
    505c:	82822003 	addhi	r2, r2, #3
    5060:	908220a1 	addls	r2, r2, r1, lsr #1
    5064:	e1a00230 	lsr	r0, r0, r2
    5068:	e12fff1e 	bx	lr
    506c:	e3500000 	cmp	r0, #0
    5070:	13e00000 	mvnne	r0, #0
    5074:	ea000007 	b	5098 <__aeabi_idiv0>

00005078 <__aeabi_uidivmod>:
    5078:	e3510000 	cmp	r1, #0
    507c:	0afffffa 	beq	506c <__udivsi3+0xe8>
    5080:	e92d4003 	push	{r0, r1, lr}
    5084:	ebffffbe 	bl	4f84 <__udivsi3>
    5088:	e8bd4006 	pop	{r1, r2, lr}
    508c:	e0030092 	mul	r3, r2, r0
    5090:	e0411003 	sub	r1, r1, r3
    5094:	e12fff1e 	bx	lr

00005098 <__aeabi_idiv0>:
    5098:	e12fff1e 	bx	lr
