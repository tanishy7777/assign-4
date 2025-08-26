
_sh:     file format elf32-littlearm


Disassembly of section .text:

00000000 <fmtname>:
       0:	e92d4810 	push	{r4, fp, lr}
       4:	e28db008 	add	fp, sp, #8
       8:	e24dd014 	sub	sp, sp, #20
       c:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
      10:	e51b0018 	ldr	r0, [fp, #-24]	@ 0xffffffe8
      14:	eb000692 	bl	1a64 <strlen>
      18:	e1a02000 	mov	r2, r0
      1c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
      20:	e0833002 	add	r3, r3, r2
      24:	e50b3010 	str	r3, [fp, #-16]
      28:	ea000002 	b	38 <fmtname+0x38>
      2c:	e51b3010 	ldr	r3, [fp, #-16]
      30:	e2433001 	sub	r3, r3, #1
      34:	e50b3010 	str	r3, [fp, #-16]
      38:	e51b2010 	ldr	r2, [fp, #-16]
      3c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
      40:	e1520003 	cmp	r2, r3
      44:	3a000003 	bcc	58 <fmtname+0x58>
      48:	e51b3010 	ldr	r3, [fp, #-16]
      4c:	e5d33000 	ldrb	r3, [r3]
      50:	e353002f 	cmp	r3, #47	@ 0x2f
      54:	1afffff4 	bne	2c <fmtname+0x2c>
      58:	e51b3010 	ldr	r3, [fp, #-16]
      5c:	e2833001 	add	r3, r3, #1
      60:	e50b3010 	str	r3, [fp, #-16]
      64:	e51b0010 	ldr	r0, [fp, #-16]
      68:	eb00067d 	bl	1a64 <strlen>
      6c:	e1a03000 	mov	r3, r0
      70:	e353000d 	cmp	r3, #13
      74:	9a000001 	bls	80 <fmtname+0x80>
      78:	e51b3010 	ldr	r3, [fp, #-16]
      7c:	ea000014 	b	d4 <fmtname+0xd4>
      80:	e51b0010 	ldr	r0, [fp, #-16]
      84:	eb000676 	bl	1a64 <strlen>
      88:	e1a03000 	mov	r3, r0
      8c:	e1a02003 	mov	r2, r3
      90:	e51b1010 	ldr	r1, [fp, #-16]
      94:	e59f0044 	ldr	r0, [pc, #68]	@ e0 <fmtname+0xe0>
      98:	eb000752 	bl	1de8 <memmove>
      9c:	e51b0010 	ldr	r0, [fp, #-16]
      a0:	eb00066f 	bl	1a64 <strlen>
      a4:	e1a03000 	mov	r3, r0
      a8:	e59f2030 	ldr	r2, [pc, #48]	@ e0 <fmtname+0xe0>
      ac:	e0834002 	add	r4, r3, r2
      b0:	e51b0010 	ldr	r0, [fp, #-16]
      b4:	eb00066a 	bl	1a64 <strlen>
      b8:	e1a03000 	mov	r3, r0
      bc:	e263300e 	rsb	r3, r3, #14
      c0:	e1a02003 	mov	r2, r3
      c4:	e3a01000 	mov	r1, #0
      c8:	e1a00004 	mov	r0, r4
      cc:	eb000679 	bl	1ab8 <memset>
      d0:	e59f3008 	ldr	r3, [pc, #8]	@ e0 <fmtname+0xe0>
      d4:	e1a00003 	mov	r0, r3
      d8:	e24bd008 	sub	sp, fp, #8
      dc:	e8bd8810 	pop	{r4, fp, pc}
      e0:	00002ad4 	.word	0x00002ad4

000000e4 <getcompletions>:
      e4:	e92d4800 	push	{fp, lr}
      e8:	e28db004 	add	fp, sp, #4
      ec:	e24dd048 	sub	sp, sp, #72	@ 0x48
      f0:	e50b0048 	str	r0, [fp, #-72]	@ 0xffffffb8
      f4:	e50b104c 	str	r1, [fp, #-76]	@ 0xffffffb4
      f8:	e51b0048 	ldr	r0, [fp, #-72]	@ 0xffffffb8
      fc:	eb000658 	bl	1a64 <strlen>
     100:	e1a03000 	mov	r3, r0
     104:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     108:	e59f3358 	ldr	r3, [pc, #856]	@ 468 <getcompletions+0x384>
     10c:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     110:	e51b304c 	ldr	r3, [fp, #-76]	@ 0xffffffb4
     114:	e3a02000 	mov	r2, #0
     118:	e58323c0 	str	r2, [r3, #960]	@ 0x3c0
     11c:	e3a01000 	mov	r1, #0
     120:	e51b0018 	ldr	r0, [fp, #-24]	@ 0xffffffe8
     124:	eb00079d 	bl	1fa0 <open>
     128:	e50b001c 	str	r0, [fp, #-28]	@ 0xffffffe4
     12c:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     130:	e3530000 	cmp	r3, #0
     134:	aa000001 	bge	140 <getcompletions+0x5c>
     138:	e3e03000 	mvn	r3, #0
     13c:	ea0000c6 	b	45c <getcompletions+0x378>
     140:	e24b3040 	sub	r3, fp, #64	@ 0x40
     144:	e1a01003 	mov	r1, r3
     148:	e51b001c 	ldr	r0, [fp, #-28]	@ 0xffffffe4
     14c:	eb0007ae 	bl	200c <fstat>
     150:	e1a03000 	mov	r3, r0
     154:	e3530000 	cmp	r3, #0
     158:	aa000070 	bge	320 <getcompletions+0x23c>
     15c:	e51b001c 	ldr	r0, [fp, #-28]	@ 0xffffffe4
     160:	eb000773 	bl	1f34 <close>
     164:	e3e03000 	mvn	r3, #0
     168:	ea0000bb 	b	45c <getcompletions+0x378>
     16c:	e15b32bc 	ldrh	r3, [fp, #-44]	@ 0xffffffd4
     170:	e3530000 	cmp	r3, #0
     174:	0a000068 	beq	31c <getcompletions+0x238>
     178:	e55b302a 	ldrb	r3, [fp, #-42]	@ 0xffffffd6
     17c:	e353002e 	cmp	r3, #46	@ 0x2e
     180:	0a000065 	beq	31c <getcompletions+0x238>
     184:	e15b34f0 	ldrsh	r3, [fp, #-64]	@ 0xffffffc0
     188:	e3530002 	cmp	r3, #2
     18c:	0a000062 	beq	31c <getcompletions+0x238>
     190:	e3a03000 	mov	r3, #0
     194:	e50b3008 	str	r3, [fp, #-8]
     198:	ea00000c 	b	1d0 <getcompletions+0xec>
     19c:	e24b202a 	sub	r2, fp, #42	@ 0x2a
     1a0:	e51b3008 	ldr	r3, [fp, #-8]
     1a4:	e0823003 	add	r3, r2, r3
     1a8:	e5d32000 	ldrb	r2, [r3]
     1ac:	e51b3008 	ldr	r3, [fp, #-8]
     1b0:	e51b1048 	ldr	r1, [fp, #-72]	@ 0xffffffb8
     1b4:	e0813003 	add	r3, r1, r3
     1b8:	e5d33000 	ldrb	r3, [r3]
     1bc:	e1520003 	cmp	r2, r3
     1c0:	1a00000a 	bne	1f0 <getcompletions+0x10c>
     1c4:	e51b3008 	ldr	r3, [fp, #-8]
     1c8:	e2833001 	add	r3, r3, #1
     1cc:	e50b3008 	str	r3, [fp, #-8]
     1d0:	e51b2008 	ldr	r2, [fp, #-8]
     1d4:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
     1d8:	e1520003 	cmp	r2, r3
     1dc:	aa000004 	bge	1f4 <getcompletions+0x110>
     1e0:	e51b3008 	ldr	r3, [fp, #-8]
     1e4:	e353000d 	cmp	r3, #13
     1e8:	daffffeb 	ble	19c <getcompletions+0xb8>
     1ec:	ea000000 	b	1f4 <getcompletions+0x110>
     1f0:	e1a00000 	nop			@ (mov r0, r0)
     1f4:	e51b2008 	ldr	r2, [fp, #-8]
     1f8:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
     1fc:	e1520003 	cmp	r2, r3
     200:	1a000046 	bne	320 <getcompletions+0x23c>
     204:	e51b304c 	ldr	r3, [fp, #-76]	@ 0xffffffb4
     208:	e59323c0 	ldr	r2, [r3, #960]	@ 0x3c0
     20c:	e1a03002 	mov	r3, r2
     210:	e1a03203 	lsl	r3, r3, #4
     214:	e0433002 	sub	r3, r3, r2
     218:	e51b204c 	ldr	r2, [fp, #-76]	@ 0xffffffb4
     21c:	e0820003 	add	r0, r2, r3
     220:	e24b302c 	sub	r3, fp, #44	@ 0x2c
     224:	e2833002 	add	r3, r3, #2
     228:	e3a0200e 	mov	r2, #14
     22c:	e1a01003 	mov	r1, r3
     230:	eb0006ec 	bl	1de8 <memmove>
     234:	e51b304c 	ldr	r3, [fp, #-76]	@ 0xffffffb4
     238:	e59323c0 	ldr	r2, [r3, #960]	@ 0x3c0
     23c:	e51b104c 	ldr	r1, [fp, #-76]	@ 0xffffffb4
     240:	e1a03002 	mov	r3, r2
     244:	e1a03203 	lsl	r3, r3, #4
     248:	e0433002 	sub	r3, r3, r2
     24c:	e0813003 	add	r3, r1, r3
     250:	e283300e 	add	r3, r3, #14
     254:	e3a02000 	mov	r2, #0
     258:	e5c32000 	strb	r2, [r3]
     25c:	e51b304c 	ldr	r3, [fp, #-76]	@ 0xffffffb4
     260:	e59323c0 	ldr	r2, [r3, #960]	@ 0x3c0
     264:	e1a03002 	mov	r3, r2
     268:	e1a03203 	lsl	r3, r3, #4
     26c:	e0433002 	sub	r3, r3, r2
     270:	e51b204c 	ldr	r2, [fp, #-76]	@ 0xffffffb4
     274:	e0823003 	add	r3, r2, r3
     278:	e1a00003 	mov	r0, r3
     27c:	eb0005f8 	bl	1a64 <strlen>
     280:	e1a03000 	mov	r3, r0
     284:	e2433001 	sub	r3, r3, #1
     288:	e50b3008 	str	r3, [fp, #-8]
     28c:	ea00000d 	b	2c8 <getcompletions+0x1e4>
     290:	e51b304c 	ldr	r3, [fp, #-76]	@ 0xffffffb4
     294:	e59323c0 	ldr	r2, [r3, #960]	@ 0x3c0
     298:	e51b104c 	ldr	r1, [fp, #-76]	@ 0xffffffb4
     29c:	e1a03002 	mov	r3, r2
     2a0:	e1a03203 	lsl	r3, r3, #4
     2a4:	e0433002 	sub	r3, r3, r2
     2a8:	e0812003 	add	r2, r1, r3
     2ac:	e51b3008 	ldr	r3, [fp, #-8]
     2b0:	e0823003 	add	r3, r2, r3
     2b4:	e3a02000 	mov	r2, #0
     2b8:	e5c32000 	strb	r2, [r3]
     2bc:	e51b3008 	ldr	r3, [fp, #-8]
     2c0:	e2433001 	sub	r3, r3, #1
     2c4:	e50b3008 	str	r3, [fp, #-8]
     2c8:	e51b3008 	ldr	r3, [fp, #-8]
     2cc:	e3530000 	cmp	r3, #0
     2d0:	ba00000b 	blt	304 <getcompletions+0x220>
     2d4:	e51b304c 	ldr	r3, [fp, #-76]	@ 0xffffffb4
     2d8:	e59323c0 	ldr	r2, [r3, #960]	@ 0x3c0
     2dc:	e51b104c 	ldr	r1, [fp, #-76]	@ 0xffffffb4
     2e0:	e1a03002 	mov	r3, r2
     2e4:	e1a03203 	lsl	r3, r3, #4
     2e8:	e0433002 	sub	r3, r3, r2
     2ec:	e0812003 	add	r2, r1, r3
     2f0:	e51b3008 	ldr	r3, [fp, #-8]
     2f4:	e0823003 	add	r3, r2, r3
     2f8:	e5d33000 	ldrb	r3, [r3]
     2fc:	e3530020 	cmp	r3, #32
     300:	0affffe2 	beq	290 <getcompletions+0x1ac>
     304:	e51b304c 	ldr	r3, [fp, #-76]	@ 0xffffffb4
     308:	e59333c0 	ldr	r3, [r3, #960]	@ 0x3c0
     30c:	e2832001 	add	r2, r3, #1
     310:	e51b304c 	ldr	r3, [fp, #-76]	@ 0xffffffb4
     314:	e58323c0 	str	r2, [r3, #960]	@ 0x3c0
     318:	ea000000 	b	320 <getcompletions+0x23c>
     31c:	e1a00000 	nop			@ (mov r0, r0)
     320:	e24b302c 	sub	r3, fp, #44	@ 0x2c
     324:	e3a02010 	mov	r2, #16
     328:	e1a01003 	mov	r1, r3
     32c:	e51b001c 	ldr	r0, [fp, #-28]	@ 0xffffffe4
     330:	eb0006ed 	bl	1eec <read>
     334:	e1a03000 	mov	r3, r0
     338:	e3530010 	cmp	r3, #16
     33c:	1a000003 	bne	350 <getcompletions+0x26c>
     340:	e51b304c 	ldr	r3, [fp, #-76]	@ 0xffffffb4
     344:	e59333c0 	ldr	r3, [r3, #960]	@ 0x3c0
     348:	e353003f 	cmp	r3, #63	@ 0x3f
     34c:	daffff86 	ble	16c <getcompletions+0x88>
     350:	e51b001c 	ldr	r0, [fp, #-28]	@ 0xffffffe4
     354:	eb0006f6 	bl	1f34 <close>
     358:	e51b304c 	ldr	r3, [fp, #-76]	@ 0xffffffb4
     35c:	e59333c0 	ldr	r3, [r3, #960]	@ 0x3c0
     360:	e3530001 	cmp	r3, #1
     364:	da00002f 	ble	428 <getcompletions+0x344>
     368:	e51b304c 	ldr	r3, [fp, #-76]	@ 0xffffffb4
     36c:	e1a00003 	mov	r0, r3
     370:	eb0005bb 	bl	1a64 <strlen>
     374:	e1a03000 	mov	r3, r0
     378:	e1a02003 	mov	r2, r3
     37c:	e51b304c 	ldr	r3, [fp, #-76]	@ 0xffffffb4
     380:	e58323c4 	str	r2, [r3, #964]	@ 0x3c4
     384:	e3a03001 	mov	r3, #1
     388:	e50b300c 	str	r3, [fp, #-12]
     38c:	ea00001f 	b	410 <getcompletions+0x32c>
     390:	e3a03000 	mov	r3, #0
     394:	e50b3010 	str	r3, [fp, #-16]
     398:	ea000002 	b	3a8 <getcompletions+0x2c4>
     39c:	e51b3010 	ldr	r3, [fp, #-16]
     3a0:	e2833001 	add	r3, r3, #1
     3a4:	e50b3010 	str	r3, [fp, #-16]
     3a8:	e51b304c 	ldr	r3, [fp, #-76]	@ 0xffffffb4
     3ac:	e59333c4 	ldr	r3, [r3, #964]	@ 0x3c4
     3b0:	e51b2010 	ldr	r2, [fp, #-16]
     3b4:	e1520003 	cmp	r2, r3
     3b8:	aa00000e 	bge	3f8 <getcompletions+0x314>
     3bc:	e51b204c 	ldr	r2, [fp, #-76]	@ 0xffffffb4
     3c0:	e51b3010 	ldr	r3, [fp, #-16]
     3c4:	e0823003 	add	r3, r2, r3
     3c8:	e5d31000 	ldrb	r1, [r3]
     3cc:	e51b004c 	ldr	r0, [fp, #-76]	@ 0xffffffb4
     3d0:	e51b200c 	ldr	r2, [fp, #-12]
     3d4:	e1a03002 	mov	r3, r2
     3d8:	e1a03203 	lsl	r3, r3, #4
     3dc:	e0433002 	sub	r3, r3, r2
     3e0:	e0802003 	add	r2, r0, r3
     3e4:	e51b3010 	ldr	r3, [fp, #-16]
     3e8:	e0823003 	add	r3, r2, r3
     3ec:	e5d33000 	ldrb	r3, [r3]
     3f0:	e1510003 	cmp	r1, r3
     3f4:	0affffe8 	beq	39c <getcompletions+0x2b8>
     3f8:	e51b304c 	ldr	r3, [fp, #-76]	@ 0xffffffb4
     3fc:	e51b2010 	ldr	r2, [fp, #-16]
     400:	e58323c4 	str	r2, [r3, #964]	@ 0x3c4
     404:	e51b300c 	ldr	r3, [fp, #-12]
     408:	e2833001 	add	r3, r3, #1
     40c:	e50b300c 	str	r3, [fp, #-12]
     410:	e51b304c 	ldr	r3, [fp, #-76]	@ 0xffffffb4
     414:	e59333c0 	ldr	r3, [r3, #960]	@ 0x3c0
     418:	e51b200c 	ldr	r2, [fp, #-12]
     41c:	e1520003 	cmp	r2, r3
     420:	baffffda 	blt	390 <getcompletions+0x2ac>
     424:	ea00000a 	b	454 <getcompletions+0x370>
     428:	e51b304c 	ldr	r3, [fp, #-76]	@ 0xffffffb4
     42c:	e59333c0 	ldr	r3, [r3, #960]	@ 0x3c0
     430:	e3530001 	cmp	r3, #1
     434:	1a000006 	bne	454 <getcompletions+0x370>
     438:	e51b304c 	ldr	r3, [fp, #-76]	@ 0xffffffb4
     43c:	e1a00003 	mov	r0, r3
     440:	eb000587 	bl	1a64 <strlen>
     444:	e1a03000 	mov	r3, r0
     448:	e1a02003 	mov	r2, r3
     44c:	e51b304c 	ldr	r3, [fp, #-76]	@ 0xffffffb4
     450:	e58323c4 	str	r2, [r3, #964]	@ 0x3c4
     454:	e51b304c 	ldr	r3, [fp, #-76]	@ 0xffffffb4
     458:	e59333c0 	ldr	r3, [r3, #960]	@ 0x3c0
     45c:	e1a00003 	mov	r0, r3
     460:	e24bd004 	sub	sp, fp, #4
     464:	e8bd8800 	pop	{fp, pc}
     468:	000029a0 	.word	0x000029a0

0000046c <handle_completion>:
     46c:	e92d4800 	push	{fp, lr}
     470:	e28db004 	add	fp, sp, #4
     474:	e24ddb01 	sub	sp, sp, #1024	@ 0x400
     478:	e24dd008 	sub	sp, sp, #8
     47c:	e50b0400 	str	r0, [fp, #-1024]	@ 0xfffffc00
     480:	e50b1404 	str	r1, [fp, #-1028]	@ 0xfffffbfc
     484:	e50b2408 	str	r2, [fp, #-1032]	@ 0xfffffbf8
     488:	e51b3404 	ldr	r3, [fp, #-1028]	@ 0xfffffbfc
     48c:	e5933000 	ldr	r3, [r3]
     490:	e50b3008 	str	r3, [fp, #-8]
     494:	ea000002 	b	4a4 <handle_completion+0x38>
     498:	e51b3008 	ldr	r3, [fp, #-8]
     49c:	e2433001 	sub	r3, r3, #1
     4a0:	e50b3008 	str	r3, [fp, #-8]
     4a4:	e51b3008 	ldr	r3, [fp, #-8]
     4a8:	e3530000 	cmp	r3, #0
     4ac:	da000006 	ble	4cc <handle_completion+0x60>
     4b0:	e51b3008 	ldr	r3, [fp, #-8]
     4b4:	e2433001 	sub	r3, r3, #1
     4b8:	e51b2400 	ldr	r2, [fp, #-1024]	@ 0xfffffc00
     4bc:	e0823003 	add	r3, r2, r3
     4c0:	e5d33000 	ldrb	r3, [r3]
     4c4:	e3530020 	cmp	r3, #32
     4c8:	1afffff2 	bne	498 <handle_completion+0x2c>
     4cc:	e51b3404 	ldr	r3, [fp, #-1028]	@ 0xfffffbfc
     4d0:	e5932000 	ldr	r2, [r3]
     4d4:	e51b3008 	ldr	r3, [fp, #-8]
     4d8:	e0423003 	sub	r3, r2, r3
     4dc:	e50b300c 	str	r3, [fp, #-12]
     4e0:	e51b300c 	ldr	r3, [fp, #-12]
     4e4:	e353000e 	cmp	r3, #14
     4e8:	da000001 	ble	4f4 <handle_completion+0x88>
     4ec:	e3a0300e 	mov	r3, #14
     4f0:	e50b300c 	str	r3, [fp, #-12]
     4f4:	e24b3fff 	sub	r3, fp, #1020	@ 0x3fc
     4f8:	e3a0200f 	mov	r2, #15
     4fc:	e3a01000 	mov	r1, #0
     500:	e1a00003 	mov	r0, r3
     504:	eb00056b 	bl	1ab8 <memset>
     508:	e51b3008 	ldr	r3, [fp, #-8]
     50c:	e51b2400 	ldr	r2, [fp, #-1024]	@ 0xfffffc00
     510:	e0821003 	add	r1, r2, r3
     514:	e24b3fff 	sub	r3, fp, #1020	@ 0x3fc
     518:	e51b200c 	ldr	r2, [fp, #-12]
     51c:	e1a00003 	mov	r0, r3
     520:	eb000630 	bl	1de8 <memmove>
     524:	e24b2ffb 	sub	r2, fp, #1004	@ 0x3ec
     528:	e24b3fff 	sub	r3, fp, #1020	@ 0x3fc
     52c:	e1a01002 	mov	r1, r2
     530:	e1a00003 	mov	r0, r3
     534:	ebfffeea 	bl	e4 <getcompletions>
     538:	e1a03000 	mov	r3, r0
     53c:	e3530000 	cmp	r3, #0
     540:	ca000001 	bgt	54c <handle_completion+0xe0>
     544:	e3a03000 	mov	r3, #0
     548:	ea000081 	b	754 <handle_completion+0x2e8>
     54c:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
     550:	e3530000 	cmp	r3, #0
     554:	1a000001 	bne	560 <handle_completion+0xf4>
     558:	e3a03000 	mov	r3, #0
     55c:	ea00007c 	b	754 <handle_completion+0x2e8>
     560:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
     564:	e3530001 	cmp	r3, #1
     568:	1a00003c 	bne	660 <handle_completion+0x1f4>
     56c:	e24b3ffb 	sub	r3, fp, #1004	@ 0x3ec
     570:	e1a00003 	mov	r0, r3
     574:	eb00053a 	bl	1a64 <strlen>
     578:	e1a03000 	mov	r3, r0
     57c:	e50b301c 	str	r3, [fp, #-28]	@ 0xffffffe4
     580:	e51b201c 	ldr	r2, [fp, #-28]	@ 0xffffffe4
     584:	e51b300c 	ldr	r3, [fp, #-12]
     588:	e0423003 	sub	r3, r2, r3
     58c:	e50b3020 	str	r3, [fp, #-32]	@ 0xffffffe0
     590:	e51b3404 	ldr	r3, [fp, #-1028]	@ 0xfffffbfc
     594:	e5932000 	ldr	r2, [r3]
     598:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     59c:	e0822003 	add	r2, r2, r3
     5a0:	e51b3408 	ldr	r3, [fp, #-1032]	@ 0xfffffbf8
     5a4:	e2433001 	sub	r3, r3, #1
     5a8:	e1520003 	cmp	r2, r3
     5ac:	aa000067 	bge	750 <handle_completion+0x2e4>
     5b0:	e3a03000 	mov	r3, #0
     5b4:	e50b3010 	str	r3, [fp, #-16]
     5b8:	ea000015 	b	614 <handle_completion+0x1a8>
     5bc:	e51b200c 	ldr	r2, [fp, #-12]
     5c0:	e51b3010 	ldr	r3, [fp, #-16]
     5c4:	e0823003 	add	r3, r2, r3
     5c8:	e2433004 	sub	r3, r3, #4
     5cc:	e083300b 	add	r3, r3, fp
     5d0:	e55333e8 	ldrb	r3, [r3, #-1000]	@ 0xfffffc18
     5d4:	e54b3021 	strb	r3, [fp, #-33]	@ 0xffffffdf
     5d8:	e51b3404 	ldr	r3, [fp, #-1028]	@ 0xfffffbfc
     5dc:	e5933000 	ldr	r3, [r3]
     5e0:	e1a02003 	mov	r2, r3
     5e4:	e51b3400 	ldr	r3, [fp, #-1024]	@ 0xfffffc00
     5e8:	e0833002 	add	r3, r3, r2
     5ec:	e55b2021 	ldrb	r2, [fp, #-33]	@ 0xffffffdf
     5f0:	e5c32000 	strb	r2, [r3]
     5f4:	e51b3404 	ldr	r3, [fp, #-1028]	@ 0xfffffbfc
     5f8:	e5933000 	ldr	r3, [r3]
     5fc:	e2832001 	add	r2, r3, #1
     600:	e51b3404 	ldr	r3, [fp, #-1028]	@ 0xfffffbfc
     604:	e5832000 	str	r2, [r3]
     608:	e51b3010 	ldr	r3, [fp, #-16]
     60c:	e2833001 	add	r3, r3, #1
     610:	e50b3010 	str	r3, [fp, #-16]
     614:	e51b2010 	ldr	r2, [fp, #-16]
     618:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     61c:	e1520003 	cmp	r2, r3
     620:	baffffe5 	blt	5bc <handle_completion+0x150>
     624:	e51b3404 	ldr	r3, [fp, #-1028]	@ 0xfffffbfc
     628:	e5933000 	ldr	r3, [r3]
     62c:	e1a02003 	mov	r2, r3
     630:	e51b3400 	ldr	r3, [fp, #-1024]	@ 0xfffffc00
     634:	e0833002 	add	r3, r3, r2
     638:	e3a02000 	mov	r2, #0
     63c:	e5c32000 	strb	r2, [r3]
     640:	e51b2400 	ldr	r2, [fp, #-1024]	@ 0xfffffc00
     644:	e59f1114 	ldr	r1, [pc, #276]	@ 760 <handle_completion+0x2f4>
     648:	e3a00002 	mov	r0, #2
     64c:	eb000724 	bl	22e4 <printf>
     650:	e59f110c 	ldr	r1, [pc, #268]	@ 764 <handle_completion+0x2f8>
     654:	e3a00002 	mov	r0, #2
     658:	eb000721 	bl	22e4 <printf>
     65c:	ea00003b 	b	750 <handle_completion+0x2e4>
     660:	e59f1100 	ldr	r1, [pc, #256]	@ 768 <handle_completion+0x2fc>
     664:	e3a00002 	mov	r0, #2
     668:	eb00071d 	bl	22e4 <printf>
     66c:	e3a03000 	mov	r3, #0
     670:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     674:	ea000014 	b	6cc <handle_completion+0x260>
     678:	e24b1ffb 	sub	r1, fp, #1004	@ 0x3ec
     67c:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
     680:	e1a03002 	mov	r3, r2
     684:	e1a03203 	lsl	r3, r3, #4
     688:	e0433002 	sub	r3, r3, r2
     68c:	e0813003 	add	r3, r1, r3
     690:	e1a02003 	mov	r2, r3
     694:	e59f10d0 	ldr	r1, [pc, #208]	@ 76c <handle_completion+0x300>
     698:	e3a00002 	mov	r0, #2
     69c:	eb000710 	bl	22e4 <printf>
     6a0:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
     6a4:	e2833001 	add	r3, r3, #1
     6a8:	e2033003 	and	r3, r3, #3
     6ac:	e3530000 	cmp	r3, #0
     6b0:	1a000002 	bne	6c0 <handle_completion+0x254>
     6b4:	e59f10ac 	ldr	r1, [pc, #172]	@ 768 <handle_completion+0x2fc>
     6b8:	e3a00002 	mov	r0, #2
     6bc:	eb000708 	bl	22e4 <printf>
     6c0:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
     6c4:	e2833001 	add	r3, r3, #1
     6c8:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     6cc:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
     6d0:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
     6d4:	e1520003 	cmp	r2, r3
     6d8:	baffffe6 	blt	678 <handle_completion+0x20c>
     6dc:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
     6e0:	e2033003 	and	r3, r3, #3
     6e4:	e3530000 	cmp	r3, #0
     6e8:	0a000002 	beq	6f8 <handle_completion+0x28c>
     6ec:	e59f1074 	ldr	r1, [pc, #116]	@ 768 <handle_completion+0x2fc>
     6f0:	e3a00002 	mov	r0, #2
     6f4:	eb0006fa 	bl	22e4 <printf>
     6f8:	e59f1070 	ldr	r1, [pc, #112]	@ 770 <handle_completion+0x304>
     6fc:	e3a00002 	mov	r0, #2
     700:	eb0006f7 	bl	22e4 <printf>
     704:	e3a03000 	mov	r3, #0
     708:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     70c:	ea000009 	b	738 <handle_completion+0x2cc>
     710:	e51b2400 	ldr	r2, [fp, #-1024]	@ 0xfffffc00
     714:	e59f1044 	ldr	r1, [pc, #68]	@ 760 <handle_completion+0x2f4>
     718:	e3a00002 	mov	r0, #2
     71c:	eb0006f0 	bl	22e4 <printf>
     720:	e59f103c 	ldr	r1, [pc, #60]	@ 764 <handle_completion+0x2f8>
     724:	e3a00002 	mov	r0, #2
     728:	eb0006ed 	bl	22e4 <printf>
     72c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     730:	e2833001 	add	r3, r3, #1
     734:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     738:	e51b0400 	ldr	r0, [fp, #-1024]	@ 0xfffffc00
     73c:	eb0004c8 	bl	1a64 <strlen>
     740:	e1a02000 	mov	r2, r0
     744:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     748:	e1520003 	cmp	r2, r3
     74c:	8affffef 	bhi	710 <handle_completion+0x2a4>
     750:	e3a03001 	mov	r3, #1
     754:	e1a00003 	mov	r0, r3
     758:	e24bd004 	sub	sp, fp, #4
     75c:	e8bd8800 	pop	{fp, pc}
     760:	000029a4 	.word	0x000029a4
     764:	000029ac 	.word	0x000029ac
     768:	000029b0 	.word	0x000029b0
     76c:	000029b4 	.word	0x000029b4
     770:	000029bc 	.word	0x000029bc

00000774 <getcmd>:
     774:	e92d4800 	push	{fp, lr}
     778:	e28db004 	add	fp, sp, #4
     77c:	e24dd018 	sub	sp, sp, #24
     780:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
     784:	e50b101c 	str	r1, [fp, #-28]	@ 0xffffffe4
     788:	e3a03000 	mov	r3, #0
     78c:	e50b300c 	str	r3, [fp, #-12]
     790:	e59f11e0 	ldr	r1, [pc, #480]	@ 978 <getcmd+0x204>
     794:	e3a00002 	mov	r0, #2
     798:	eb0006d1 	bl	22e4 <printf>
     79c:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     7a0:	e1a02003 	mov	r2, r3
     7a4:	e3a01000 	mov	r1, #0
     7a8:	e51b0018 	ldr	r0, [fp, #-24]	@ 0xffffffe8
     7ac:	eb0004c1 	bl	1ab8 <memset>
     7b0:	e24b300d 	sub	r3, fp, #13
     7b4:	e3a02001 	mov	r2, #1
     7b8:	e1a01003 	mov	r1, r3
     7bc:	e3a00000 	mov	r0, #0
     7c0:	eb0005c9 	bl	1eec <read>
     7c4:	e1a03000 	mov	r3, r0
     7c8:	e3530001 	cmp	r3, #1
     7cc:	0a000001 	beq	7d8 <getcmd+0x64>
     7d0:	e3e03000 	mvn	r3, #0
     7d4:	ea000064 	b	96c <getcmd+0x1f8>
     7d8:	e55b300d 	ldrb	r3, [fp, #-13]
     7dc:	e3530009 	cmp	r3, #9
     7e0:	1a000005 	bne	7fc <getcmd+0x88>
     7e4:	e24b300c 	sub	r3, fp, #12
     7e8:	e51b201c 	ldr	r2, [fp, #-28]	@ 0xffffffe4
     7ec:	e1a01003 	mov	r1, r3
     7f0:	e51b0018 	ldr	r0, [fp, #-24]	@ 0xffffffe8
     7f4:	ebffff1c 	bl	46c <handle_completion>
     7f8:	ea00005a 	b	968 <getcmd+0x1f4>
     7fc:	e55b300d 	ldrb	r3, [fp, #-13]
     800:	e353000a 	cmp	r3, #10
     804:	0a000002 	beq	814 <getcmd+0xa0>
     808:	e55b300d 	ldrb	r3, [fp, #-13]
     80c:	e353000d 	cmp	r3, #13
     810:	1a000010 	bne	858 <getcmd+0xe4>
     814:	e51b300c 	ldr	r3, [fp, #-12]
     818:	e1a02003 	mov	r2, r3
     81c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     820:	e0833002 	add	r3, r3, r2
     824:	e3a0200a 	mov	r2, #10
     828:	e5c32000 	strb	r2, [r3]
     82c:	e51b300c 	ldr	r3, [fp, #-12]
     830:	e2833001 	add	r3, r3, #1
     834:	e51b2018 	ldr	r2, [fp, #-24]	@ 0xffffffe8
     838:	e0823003 	add	r3, r2, r3
     83c:	e3a02000 	mov	r2, #0
     840:	e5c32000 	strb	r2, [r3]
     844:	e59f1130 	ldr	r1, [pc, #304]	@ 97c <getcmd+0x208>
     848:	e3a00002 	mov	r0, #2
     84c:	eb0006a4 	bl	22e4 <printf>
     850:	e3a03000 	mov	r3, #0
     854:	ea000044 	b	96c <getcmd+0x1f8>
     858:	e55b300d 	ldrb	r3, [fp, #-13]
     85c:	e3530008 	cmp	r3, #8
     860:	0a000002 	beq	870 <getcmd+0xfc>
     864:	e55b300d 	ldrb	r3, [fp, #-13]
     868:	e353007f 	cmp	r3, #127	@ 0x7f
     86c:	1a000024 	bne	904 <getcmd+0x190>
     870:	e51b300c 	ldr	r3, [fp, #-12]
     874:	e3530000 	cmp	r3, #0
     878:	da000039 	ble	964 <getcmd+0x1f0>
     87c:	e51b300c 	ldr	r3, [fp, #-12]
     880:	e2433001 	sub	r3, r3, #1
     884:	e50b300c 	str	r3, [fp, #-12]
     888:	e51b300c 	ldr	r3, [fp, #-12]
     88c:	e1a02003 	mov	r2, r3
     890:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     894:	e0833002 	add	r3, r3, r2
     898:	e3a02000 	mov	r2, #0
     89c:	e5c32000 	strb	r2, [r3]
     8a0:	e59f10d8 	ldr	r1, [pc, #216]	@ 980 <getcmd+0x20c>
     8a4:	e3a00002 	mov	r0, #2
     8a8:	eb00068d 	bl	22e4 <printf>
     8ac:	e3a03000 	mov	r3, #0
     8b0:	e50b3008 	str	r3, [fp, #-8]
     8b4:	ea00000a 	b	8e4 <getcmd+0x170>
     8b8:	e51b3008 	ldr	r3, [fp, #-8]
     8bc:	e51b2018 	ldr	r2, [fp, #-24]	@ 0xffffffe8
     8c0:	e0823003 	add	r3, r2, r3
     8c4:	e5d33000 	ldrb	r3, [r3]
     8c8:	e1a02003 	mov	r2, r3
     8cc:	e59f10b0 	ldr	r1, [pc, #176]	@ 984 <getcmd+0x210>
     8d0:	e3a00002 	mov	r0, #2
     8d4:	eb000682 	bl	22e4 <printf>
     8d8:	e51b3008 	ldr	r3, [fp, #-8]
     8dc:	e2833001 	add	r3, r3, #1
     8e0:	e50b3008 	str	r3, [fp, #-8]
     8e4:	e51b300c 	ldr	r3, [fp, #-12]
     8e8:	e51b2008 	ldr	r2, [fp, #-8]
     8ec:	e1520003 	cmp	r2, r3
     8f0:	bafffff0 	blt	8b8 <getcmd+0x144>
     8f4:	e59f108c 	ldr	r1, [pc, #140]	@ 988 <getcmd+0x214>
     8f8:	e3a00002 	mov	r0, #2
     8fc:	eb000678 	bl	22e4 <printf>
     900:	ea000017 	b	964 <getcmd+0x1f0>
     904:	e55b300d 	ldrb	r3, [fp, #-13]
     908:	e353001f 	cmp	r3, #31
     90c:	9affffa7 	bls	7b0 <getcmd+0x3c>
     910:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     914:	e2432002 	sub	r2, r3, #2
     918:	e51b300c 	ldr	r3, [fp, #-12]
     91c:	e1520003 	cmp	r2, r3
     920:	daffffa2 	ble	7b0 <getcmd+0x3c>
     924:	e51b300c 	ldr	r3, [fp, #-12]
     928:	e1a02003 	mov	r2, r3
     92c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     930:	e0833002 	add	r3, r3, r2
     934:	e55b200d 	ldrb	r2, [fp, #-13]
     938:	e5c32000 	strb	r2, [r3]
     93c:	e51b300c 	ldr	r3, [fp, #-12]
     940:	e2833001 	add	r3, r3, #1
     944:	e51b2018 	ldr	r2, [fp, #-24]	@ 0xffffffe8
     948:	e0823003 	add	r3, r2, r3
     94c:	e3a02000 	mov	r2, #0
     950:	e5c32000 	strb	r2, [r3]
     954:	e51b300c 	ldr	r3, [fp, #-12]
     958:	e2833001 	add	r3, r3, #1
     95c:	e50b300c 	str	r3, [fp, #-12]
     960:	eaffff92 	b	7b0 <getcmd+0x3c>
     964:	e1a00000 	nop			@ (mov r0, r0)
     968:	eaffff90 	b	7b0 <getcmd+0x3c>
     96c:	e1a00003 	mov	r0, r3
     970:	e24bd004 	sub	sp, fp, #4
     974:	e8bd8800 	pop	{fp, pc}
     978:	000029bc 	.word	0x000029bc
     97c:	000029b0 	.word	0x000029b0
     980:	000029c0 	.word	0x000029c0
     984:	000029c4 	.word	0x000029c4
     988:	000029c8 	.word	0x000029c8

0000098c <runcmd>:
     98c:	e92d4800 	push	{fp, lr}
     990:	e28db004 	add	fp, sp, #4
     994:	e24dd028 	sub	sp, sp, #40	@ 0x28
     998:	e50b0028 	str	r0, [fp, #-40]	@ 0xffffffd8
     99c:	e51b3028 	ldr	r3, [fp, #-40]	@ 0xffffffd8
     9a0:	e3530000 	cmp	r3, #0
     9a4:	1a000000 	bne	9ac <runcmd+0x20>
     9a8:	eb000534 	bl	1e80 <exit>
     9ac:	e51b3028 	ldr	r3, [fp, #-40]	@ 0xffffffd8
     9b0:	e5933000 	ldr	r3, [r3]
     9b4:	e2433001 	sub	r3, r3, #1
     9b8:	e3530004 	cmp	r3, #4
     9bc:	979ff103 	ldrls	pc, [pc, r3, lsl #2]
     9c0:	ea000004 	b	9d8 <runcmd+0x4c>
     9c4:	000009e0 	.word	0x000009e0
     9c8:	00000a34 	.word	0x00000a34
     9cc:	00000adc 	.word	0x00000adc
     9d0:	00000aa0 	.word	0x00000aa0
     9d4:	00000bc0 	.word	0x00000bc0
     9d8:	e59f0210 	ldr	r0, [pc, #528]	@ bf0 <runcmd+0x264>
     9dc:	eb0000cf 	bl	d20 <panic>
     9e0:	e51b3028 	ldr	r3, [fp, #-40]	@ 0xffffffd8
     9e4:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     9e8:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     9ec:	e5933004 	ldr	r3, [r3, #4]
     9f0:	e3530000 	cmp	r3, #0
     9f4:	1a000000 	bne	9fc <runcmd+0x70>
     9f8:	eb000520 	bl	1e80 <exit>
     9fc:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     a00:	e5932004 	ldr	r2, [r3, #4]
     a04:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     a08:	e2833004 	add	r3, r3, #4
     a0c:	e1a01003 	mov	r1, r3
     a10:	e1a00002 	mov	r0, r2
     a14:	eb000558 	bl	1f7c <exec>
     a18:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     a1c:	e5933004 	ldr	r3, [r3, #4]
     a20:	e1a02003 	mov	r2, r3
     a24:	e59f11c8 	ldr	r1, [pc, #456]	@ bf4 <runcmd+0x268>
     a28:	e3a00002 	mov	r0, #2
     a2c:	eb00062c 	bl	22e4 <printf>
     a30:	ea00006d 	b	bec <runcmd+0x260>
     a34:	e51b3028 	ldr	r3, [fp, #-40]	@ 0xffffffd8
     a38:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     a3c:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
     a40:	e5933014 	ldr	r3, [r3, #20]
     a44:	e1a00003 	mov	r0, r3
     a48:	eb000539 	bl	1f34 <close>
     a4c:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
     a50:	e5932008 	ldr	r2, [r3, #8]
     a54:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
     a58:	e5933010 	ldr	r3, [r3, #16]
     a5c:	e1a01003 	mov	r1, r3
     a60:	e1a00002 	mov	r0, r2
     a64:	eb00054d 	bl	1fa0 <open>
     a68:	e1a03000 	mov	r3, r0
     a6c:	e3530000 	cmp	r3, #0
     a70:	aa000006 	bge	a90 <runcmd+0x104>
     a74:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
     a78:	e5933008 	ldr	r3, [r3, #8]
     a7c:	e1a02003 	mov	r2, r3
     a80:	e59f1170 	ldr	r1, [pc, #368]	@ bf8 <runcmd+0x26c>
     a84:	e3a00002 	mov	r0, #2
     a88:	eb000615 	bl	22e4 <printf>
     a8c:	eb0004fb 	bl	1e80 <exit>
     a90:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
     a94:	e5933004 	ldr	r3, [r3, #4]
     a98:	e1a00003 	mov	r0, r3
     a9c:	ebffffba 	bl	98c <runcmd>
     aa0:	e51b3028 	ldr	r3, [fp, #-40]	@ 0xffffffd8
     aa4:	e50b300c 	str	r3, [fp, #-12]
     aa8:	eb0000a6 	bl	d48 <fork1>
     aac:	e1a03000 	mov	r3, r0
     ab0:	e3530000 	cmp	r3, #0
     ab4:	1a000003 	bne	ac8 <runcmd+0x13c>
     ab8:	e51b300c 	ldr	r3, [fp, #-12]
     abc:	e5933004 	ldr	r3, [r3, #4]
     ac0:	e1a00003 	mov	r0, r3
     ac4:	ebffffb0 	bl	98c <runcmd>
     ac8:	eb0004f5 	bl	1ea4 <wait>
     acc:	e51b300c 	ldr	r3, [fp, #-12]
     ad0:	e5933008 	ldr	r3, [r3, #8]
     ad4:	e1a00003 	mov	r0, r3
     ad8:	ebffffab 	bl	98c <runcmd>
     adc:	e51b3028 	ldr	r3, [fp, #-40]	@ 0xffffffd8
     ae0:	e50b3010 	str	r3, [fp, #-16]
     ae4:	e24b3020 	sub	r3, fp, #32
     ae8:	e1a00003 	mov	r0, r3
     aec:	eb0004f5 	bl	1ec8 <pipe>
     af0:	e1a03000 	mov	r3, r0
     af4:	e3530000 	cmp	r3, #0
     af8:	aa000001 	bge	b04 <runcmd+0x178>
     afc:	e59f00f8 	ldr	r0, [pc, #248]	@ bfc <runcmd+0x270>
     b00:	eb000086 	bl	d20 <panic>
     b04:	eb00008f 	bl	d48 <fork1>
     b08:	e1a03000 	mov	r3, r0
     b0c:	e3530000 	cmp	r3, #0
     b10:	1a00000e 	bne	b50 <runcmd+0x1c4>
     b14:	e3a00001 	mov	r0, #1
     b18:	eb000505 	bl	1f34 <close>
     b1c:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     b20:	e1a00003 	mov	r0, r3
     b24:	eb00055c 	bl	209c <dup>
     b28:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     b2c:	e1a00003 	mov	r0, r3
     b30:	eb0004ff 	bl	1f34 <close>
     b34:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     b38:	e1a00003 	mov	r0, r3
     b3c:	eb0004fc 	bl	1f34 <close>
     b40:	e51b3010 	ldr	r3, [fp, #-16]
     b44:	e5933004 	ldr	r3, [r3, #4]
     b48:	e1a00003 	mov	r0, r3
     b4c:	ebffff8e 	bl	98c <runcmd>
     b50:	eb00007c 	bl	d48 <fork1>
     b54:	e1a03000 	mov	r3, r0
     b58:	e3530000 	cmp	r3, #0
     b5c:	1a00000e 	bne	b9c <runcmd+0x210>
     b60:	e3a00000 	mov	r0, #0
     b64:	eb0004f2 	bl	1f34 <close>
     b68:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     b6c:	e1a00003 	mov	r0, r3
     b70:	eb000549 	bl	209c <dup>
     b74:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     b78:	e1a00003 	mov	r0, r3
     b7c:	eb0004ec 	bl	1f34 <close>
     b80:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     b84:	e1a00003 	mov	r0, r3
     b88:	eb0004e9 	bl	1f34 <close>
     b8c:	e51b3010 	ldr	r3, [fp, #-16]
     b90:	e5933008 	ldr	r3, [r3, #8]
     b94:	e1a00003 	mov	r0, r3
     b98:	ebffff7b 	bl	98c <runcmd>
     b9c:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     ba0:	e1a00003 	mov	r0, r3
     ba4:	eb0004e2 	bl	1f34 <close>
     ba8:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     bac:	e1a00003 	mov	r0, r3
     bb0:	eb0004df 	bl	1f34 <close>
     bb4:	eb0004ba 	bl	1ea4 <wait>
     bb8:	eb0004b9 	bl	1ea4 <wait>
     bbc:	ea00000a 	b	bec <runcmd+0x260>
     bc0:	e51b3028 	ldr	r3, [fp, #-40]	@ 0xffffffd8
     bc4:	e50b3008 	str	r3, [fp, #-8]
     bc8:	eb00005e 	bl	d48 <fork1>
     bcc:	e1a03000 	mov	r3, r0
     bd0:	e3530000 	cmp	r3, #0
     bd4:	1a000003 	bne	be8 <runcmd+0x25c>
     bd8:	e51b3008 	ldr	r3, [fp, #-8]
     bdc:	e5933004 	ldr	r3, [r3, #4]
     be0:	e1a00003 	mov	r0, r3
     be4:	ebffff68 	bl	98c <runcmd>
     be8:	e1a00000 	nop			@ (mov r0, r0)
     bec:	eb0004a3 	bl	1e80 <exit>
     bf0:	000029cc 	.word	0x000029cc
     bf4:	000029d4 	.word	0x000029d4
     bf8:	000029e4 	.word	0x000029e4
     bfc:	000029f4 	.word	0x000029f4

00000c00 <main>:
     c00:	e92d4800 	push	{fp, lr}
     c04:	e28db004 	add	fp, sp, #4
     c08:	e24dd008 	sub	sp, sp, #8
     c0c:	ea000005 	b	c28 <main+0x28>
     c10:	e51b3008 	ldr	r3, [fp, #-8]
     c14:	e3530002 	cmp	r3, #2
     c18:	da000002 	ble	c28 <main+0x28>
     c1c:	e51b0008 	ldr	r0, [fp, #-8]
     c20:	eb0004c3 	bl	1f34 <close>
     c24:	ea000006 	b	c44 <main+0x44>
     c28:	e3a01002 	mov	r1, #2
     c2c:	e59f00dc 	ldr	r0, [pc, #220]	@ d10 <main+0x110>
     c30:	eb0004da 	bl	1fa0 <open>
     c34:	e50b0008 	str	r0, [fp, #-8]
     c38:	e51b3008 	ldr	r3, [fp, #-8]
     c3c:	e3530000 	cmp	r3, #0
     c40:	aafffff2 	bge	c10 <main+0x10>
     c44:	ea00002a 	b	cf4 <main+0xf4>
     c48:	e59f30c4 	ldr	r3, [pc, #196]	@ d14 <main+0x114>
     c4c:	e5d33000 	ldrb	r3, [r3]
     c50:	e3530063 	cmp	r3, #99	@ 0x63
     c54:	1a00001a 	bne	cc4 <main+0xc4>
     c58:	e59f30b4 	ldr	r3, [pc, #180]	@ d14 <main+0x114>
     c5c:	e5d33001 	ldrb	r3, [r3, #1]
     c60:	e3530064 	cmp	r3, #100	@ 0x64
     c64:	1a000016 	bne	cc4 <main+0xc4>
     c68:	e59f30a4 	ldr	r3, [pc, #164]	@ d14 <main+0x114>
     c6c:	e5d33002 	ldrb	r3, [r3, #2]
     c70:	e3530020 	cmp	r3, #32
     c74:	1a000012 	bne	cc4 <main+0xc4>
     c78:	e59f0094 	ldr	r0, [pc, #148]	@ d14 <main+0x114>
     c7c:	eb000378 	bl	1a64 <strlen>
     c80:	e1a03000 	mov	r3, r0
     c84:	e2433001 	sub	r3, r3, #1
     c88:	e59f2084 	ldr	r2, [pc, #132]	@ d14 <main+0x114>
     c8c:	e3a01000 	mov	r1, #0
     c90:	e7c21003 	strb	r1, [r2, r3]
     c94:	e59f307c 	ldr	r3, [pc, #124]	@ d18 <main+0x118>
     c98:	e1a00003 	mov	r0, r3
     c9c:	eb0004f5 	bl	2078 <chdir>
     ca0:	e1a03000 	mov	r3, r0
     ca4:	e3530000 	cmp	r3, #0
     ca8:	aa000010 	bge	cf0 <main+0xf0>
     cac:	e59f3064 	ldr	r3, [pc, #100]	@ d18 <main+0x118>
     cb0:	e1a02003 	mov	r2, r3
     cb4:	e59f1060 	ldr	r1, [pc, #96]	@ d1c <main+0x11c>
     cb8:	e3a00002 	mov	r0, #2
     cbc:	eb000588 	bl	22e4 <printf>
     cc0:	ea00000a 	b	cf0 <main+0xf0>
     cc4:	eb00001f 	bl	d48 <fork1>
     cc8:	e1a03000 	mov	r3, r0
     ccc:	e3530000 	cmp	r3, #0
     cd0:	1a000004 	bne	ce8 <main+0xe8>
     cd4:	e59f0038 	ldr	r0, [pc, #56]	@ d14 <main+0x114>
     cd8:	eb000172 	bl	12a8 <parsecmd>
     cdc:	e1a03000 	mov	r3, r0
     ce0:	e1a00003 	mov	r0, r3
     ce4:	ebffff28 	bl	98c <runcmd>
     ce8:	eb00046d 	bl	1ea4 <wait>
     cec:	ea000000 	b	cf4 <main+0xf4>
     cf0:	e1a00000 	nop			@ (mov r0, r0)
     cf4:	e3a01064 	mov	r1, #100	@ 0x64
     cf8:	e59f0014 	ldr	r0, [pc, #20]	@ d14 <main+0x114>
     cfc:	ebfffe9c 	bl	774 <getcmd>
     d00:	e1a03000 	mov	r3, r0
     d04:	e3530000 	cmp	r3, #0
     d08:	aaffffce 	bge	c48 <main+0x48>
     d0c:	eb00045b 	bl	1e80 <exit>
     d10:	000029fc 	.word	0x000029fc
     d14:	00002ae4 	.word	0x00002ae4
     d18:	00002ae7 	.word	0x00002ae7
     d1c:	00002a04 	.word	0x00002a04

00000d20 <panic>:
     d20:	e92d4800 	push	{fp, lr}
     d24:	e28db004 	add	fp, sp, #4
     d28:	e24dd008 	sub	sp, sp, #8
     d2c:	e50b0008 	str	r0, [fp, #-8]
     d30:	e51b2008 	ldr	r2, [fp, #-8]
     d34:	e59f1008 	ldr	r1, [pc, #8]	@ d44 <panic+0x24>
     d38:	e3a00002 	mov	r0, #2
     d3c:	eb000568 	bl	22e4 <printf>
     d40:	eb00044e 	bl	1e80 <exit>
     d44:	00002a14 	.word	0x00002a14

00000d48 <fork1>:
     d48:	e92d4800 	push	{fp, lr}
     d4c:	e28db004 	add	fp, sp, #4
     d50:	e24dd008 	sub	sp, sp, #8
     d54:	eb000440 	bl	1e5c <fork>
     d58:	e50b0008 	str	r0, [fp, #-8]
     d5c:	e51b3008 	ldr	r3, [fp, #-8]
     d60:	e3730001 	cmn	r3, #1
     d64:	1a000001 	bne	d70 <fork1+0x28>
     d68:	e59f0010 	ldr	r0, [pc, #16]	@ d80 <fork1+0x38>
     d6c:	ebffffeb 	bl	d20 <panic>
     d70:	e51b3008 	ldr	r3, [fp, #-8]
     d74:	e1a00003 	mov	r0, r3
     d78:	e24bd004 	sub	sp, fp, #4
     d7c:	e8bd8800 	pop	{fp, pc}
     d80:	00002a18 	.word	0x00002a18

00000d84 <execcmd>:
     d84:	e92d4800 	push	{fp, lr}
     d88:	e28db004 	add	fp, sp, #4
     d8c:	e24dd008 	sub	sp, sp, #8
     d90:	e3a00054 	mov	r0, #84	@ 0x54
     d94:	eb000661 	bl	2720 <malloc>
     d98:	e50b0008 	str	r0, [fp, #-8]
     d9c:	e3a02054 	mov	r2, #84	@ 0x54
     da0:	e3a01000 	mov	r1, #0
     da4:	e51b0008 	ldr	r0, [fp, #-8]
     da8:	eb000342 	bl	1ab8 <memset>
     dac:	e51b3008 	ldr	r3, [fp, #-8]
     db0:	e3a02001 	mov	r2, #1
     db4:	e5832000 	str	r2, [r3]
     db8:	e51b3008 	ldr	r3, [fp, #-8]
     dbc:	e1a00003 	mov	r0, r3
     dc0:	e24bd004 	sub	sp, fp, #4
     dc4:	e8bd8800 	pop	{fp, pc}

00000dc8 <redircmd>:
     dc8:	e92d4800 	push	{fp, lr}
     dcc:	e28db004 	add	fp, sp, #4
     dd0:	e24dd018 	sub	sp, sp, #24
     dd4:	e50b0010 	str	r0, [fp, #-16]
     dd8:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
     ddc:	e50b2018 	str	r2, [fp, #-24]	@ 0xffffffe8
     de0:	e50b301c 	str	r3, [fp, #-28]	@ 0xffffffe4
     de4:	e3a00018 	mov	r0, #24
     de8:	eb00064c 	bl	2720 <malloc>
     dec:	e50b0008 	str	r0, [fp, #-8]
     df0:	e3a02018 	mov	r2, #24
     df4:	e3a01000 	mov	r1, #0
     df8:	e51b0008 	ldr	r0, [fp, #-8]
     dfc:	eb00032d 	bl	1ab8 <memset>
     e00:	e51b3008 	ldr	r3, [fp, #-8]
     e04:	e3a02002 	mov	r2, #2
     e08:	e5832000 	str	r2, [r3]
     e0c:	e51b3008 	ldr	r3, [fp, #-8]
     e10:	e51b2010 	ldr	r2, [fp, #-16]
     e14:	e5832004 	str	r2, [r3, #4]
     e18:	e51b3008 	ldr	r3, [fp, #-8]
     e1c:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
     e20:	e5832008 	str	r2, [r3, #8]
     e24:	e51b3008 	ldr	r3, [fp, #-8]
     e28:	e51b2018 	ldr	r2, [fp, #-24]	@ 0xffffffe8
     e2c:	e583200c 	str	r2, [r3, #12]
     e30:	e51b3008 	ldr	r3, [fp, #-8]
     e34:	e51b201c 	ldr	r2, [fp, #-28]	@ 0xffffffe4
     e38:	e5832010 	str	r2, [r3, #16]
     e3c:	e51b3008 	ldr	r3, [fp, #-8]
     e40:	e59b2004 	ldr	r2, [fp, #4]
     e44:	e5832014 	str	r2, [r3, #20]
     e48:	e51b3008 	ldr	r3, [fp, #-8]
     e4c:	e1a00003 	mov	r0, r3
     e50:	e24bd004 	sub	sp, fp, #4
     e54:	e8bd8800 	pop	{fp, pc}

00000e58 <pipecmd>:
     e58:	e92d4800 	push	{fp, lr}
     e5c:	e28db004 	add	fp, sp, #4
     e60:	e24dd010 	sub	sp, sp, #16
     e64:	e50b0010 	str	r0, [fp, #-16]
     e68:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
     e6c:	e3a0000c 	mov	r0, #12
     e70:	eb00062a 	bl	2720 <malloc>
     e74:	e50b0008 	str	r0, [fp, #-8]
     e78:	e3a0200c 	mov	r2, #12
     e7c:	e3a01000 	mov	r1, #0
     e80:	e51b0008 	ldr	r0, [fp, #-8]
     e84:	eb00030b 	bl	1ab8 <memset>
     e88:	e51b3008 	ldr	r3, [fp, #-8]
     e8c:	e3a02003 	mov	r2, #3
     e90:	e5832000 	str	r2, [r3]
     e94:	e51b3008 	ldr	r3, [fp, #-8]
     e98:	e51b2010 	ldr	r2, [fp, #-16]
     e9c:	e5832004 	str	r2, [r3, #4]
     ea0:	e51b3008 	ldr	r3, [fp, #-8]
     ea4:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
     ea8:	e5832008 	str	r2, [r3, #8]
     eac:	e51b3008 	ldr	r3, [fp, #-8]
     eb0:	e1a00003 	mov	r0, r3
     eb4:	e24bd004 	sub	sp, fp, #4
     eb8:	e8bd8800 	pop	{fp, pc}

00000ebc <listcmd>:
     ebc:	e92d4800 	push	{fp, lr}
     ec0:	e28db004 	add	fp, sp, #4
     ec4:	e24dd010 	sub	sp, sp, #16
     ec8:	e50b0010 	str	r0, [fp, #-16]
     ecc:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
     ed0:	e3a0000c 	mov	r0, #12
     ed4:	eb000611 	bl	2720 <malloc>
     ed8:	e50b0008 	str	r0, [fp, #-8]
     edc:	e3a0200c 	mov	r2, #12
     ee0:	e3a01000 	mov	r1, #0
     ee4:	e51b0008 	ldr	r0, [fp, #-8]
     ee8:	eb0002f2 	bl	1ab8 <memset>
     eec:	e51b3008 	ldr	r3, [fp, #-8]
     ef0:	e3a02004 	mov	r2, #4
     ef4:	e5832000 	str	r2, [r3]
     ef8:	e51b3008 	ldr	r3, [fp, #-8]
     efc:	e51b2010 	ldr	r2, [fp, #-16]
     f00:	e5832004 	str	r2, [r3, #4]
     f04:	e51b3008 	ldr	r3, [fp, #-8]
     f08:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
     f0c:	e5832008 	str	r2, [r3, #8]
     f10:	e51b3008 	ldr	r3, [fp, #-8]
     f14:	e1a00003 	mov	r0, r3
     f18:	e24bd004 	sub	sp, fp, #4
     f1c:	e8bd8800 	pop	{fp, pc}

00000f20 <backcmd>:
     f20:	e92d4800 	push	{fp, lr}
     f24:	e28db004 	add	fp, sp, #4
     f28:	e24dd010 	sub	sp, sp, #16
     f2c:	e50b0010 	str	r0, [fp, #-16]
     f30:	e3a00008 	mov	r0, #8
     f34:	eb0005f9 	bl	2720 <malloc>
     f38:	e50b0008 	str	r0, [fp, #-8]
     f3c:	e3a02008 	mov	r2, #8
     f40:	e3a01000 	mov	r1, #0
     f44:	e51b0008 	ldr	r0, [fp, #-8]
     f48:	eb0002da 	bl	1ab8 <memset>
     f4c:	e51b3008 	ldr	r3, [fp, #-8]
     f50:	e3a02005 	mov	r2, #5
     f54:	e5832000 	str	r2, [r3]
     f58:	e51b3008 	ldr	r3, [fp, #-8]
     f5c:	e51b2010 	ldr	r2, [fp, #-16]
     f60:	e5832004 	str	r2, [r3, #4]
     f64:	e51b3008 	ldr	r3, [fp, #-8]
     f68:	e1a00003 	mov	r0, r3
     f6c:	e24bd004 	sub	sp, fp, #4
     f70:	e8bd8800 	pop	{fp, pc}

00000f74 <gettoken>:
     f74:	e92d4800 	push	{fp, lr}
     f78:	e28db004 	add	fp, sp, #4
     f7c:	e24dd018 	sub	sp, sp, #24
     f80:	e50b0010 	str	r0, [fp, #-16]
     f84:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
     f88:	e50b2018 	str	r2, [fp, #-24]	@ 0xffffffe8
     f8c:	e50b301c 	str	r3, [fp, #-28]	@ 0xffffffe4
     f90:	e51b3010 	ldr	r3, [fp, #-16]
     f94:	e5933000 	ldr	r3, [r3]
     f98:	e50b3008 	str	r3, [fp, #-8]
     f9c:	ea000002 	b	fac <gettoken+0x38>
     fa0:	e51b3008 	ldr	r3, [fp, #-8]
     fa4:	e2833001 	add	r3, r3, #1
     fa8:	e50b3008 	str	r3, [fp, #-8]
     fac:	e51b2008 	ldr	r2, [fp, #-8]
     fb0:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
     fb4:	e1520003 	cmp	r2, r3
     fb8:	2a000007 	bcs	fdc <gettoken+0x68>
     fbc:	e51b3008 	ldr	r3, [fp, #-8]
     fc0:	e5d33000 	ldrb	r3, [r3]
     fc4:	e1a01003 	mov	r1, r3
     fc8:	e59f0214 	ldr	r0, [pc, #532]	@ 11e4 <gettoken+0x270>
     fcc:	eb000303 	bl	1be0 <strchr>
     fd0:	e1a03000 	mov	r3, r0
     fd4:	e3530000 	cmp	r3, #0
     fd8:	1afffff0 	bne	fa0 <gettoken+0x2c>
     fdc:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     fe0:	e3530000 	cmp	r3, #0
     fe4:	0a000002 	beq	ff4 <gettoken+0x80>
     fe8:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     fec:	e51b2008 	ldr	r2, [fp, #-8]
     ff0:	e5832000 	str	r2, [r3]
     ff4:	e51b3008 	ldr	r3, [fp, #-8]
     ff8:	e5d33000 	ldrb	r3, [r3]
     ffc:	e50b300c 	str	r3, [fp, #-12]
    1000:	e51b3008 	ldr	r3, [fp, #-8]
    1004:	e5d33000 	ldrb	r3, [r3]
    1008:	e353007c 	cmp	r3, #124	@ 0x7c
    100c:	0a000026 	beq	10ac <gettoken+0x138>
    1010:	e353007c 	cmp	r3, #124	@ 0x7c
    1014:	ca000035 	bgt	10f0 <gettoken+0x17c>
    1018:	e3530000 	cmp	r3, #0
    101c:	0a00004e 	beq	115c <gettoken+0x1e8>
    1020:	e3530000 	cmp	r3, #0
    1024:	ba000031 	blt	10f0 <gettoken+0x17c>
    1028:	e353003e 	cmp	r3, #62	@ 0x3e
    102c:	ca00002f 	bgt	10f0 <gettoken+0x17c>
    1030:	e3530026 	cmp	r3, #38	@ 0x26
    1034:	ba00002d 	blt	10f0 <gettoken+0x17c>
    1038:	e2433026 	sub	r3, r3, #38	@ 0x26
    103c:	e3530018 	cmp	r3, #24
    1040:	979ff103 	ldrls	pc, [pc, r3, lsl #2]
    1044:	ea000029 	b	10f0 <gettoken+0x17c>
    1048:	000010ac 	.word	0x000010ac
    104c:	000010f0 	.word	0x000010f0
    1050:	000010ac 	.word	0x000010ac
    1054:	000010ac 	.word	0x000010ac
    1058:	000010f0 	.word	0x000010f0
    105c:	000010f0 	.word	0x000010f0
    1060:	000010f0 	.word	0x000010f0
    1064:	000010f0 	.word	0x000010f0
    1068:	000010f0 	.word	0x000010f0
    106c:	000010f0 	.word	0x000010f0
    1070:	000010f0 	.word	0x000010f0
    1074:	000010f0 	.word	0x000010f0
    1078:	000010f0 	.word	0x000010f0
    107c:	000010f0 	.word	0x000010f0
    1080:	000010f0 	.word	0x000010f0
    1084:	000010f0 	.word	0x000010f0
    1088:	000010f0 	.word	0x000010f0
    108c:	000010f0 	.word	0x000010f0
    1090:	000010f0 	.word	0x000010f0
    1094:	000010f0 	.word	0x000010f0
    1098:	000010f0 	.word	0x000010f0
    109c:	000010ac 	.word	0x000010ac
    10a0:	000010ac 	.word	0x000010ac
    10a4:	000010f0 	.word	0x000010f0
    10a8:	000010bc 	.word	0x000010bc
    10ac:	e51b3008 	ldr	r3, [fp, #-8]
    10b0:	e2833001 	add	r3, r3, #1
    10b4:	e50b3008 	str	r3, [fp, #-8]
    10b8:	ea00002c 	b	1170 <gettoken+0x1fc>
    10bc:	e51b3008 	ldr	r3, [fp, #-8]
    10c0:	e2833001 	add	r3, r3, #1
    10c4:	e50b3008 	str	r3, [fp, #-8]
    10c8:	e51b3008 	ldr	r3, [fp, #-8]
    10cc:	e5d33000 	ldrb	r3, [r3]
    10d0:	e353003e 	cmp	r3, #62	@ 0x3e
    10d4:	1a000022 	bne	1164 <gettoken+0x1f0>
    10d8:	e3a0302b 	mov	r3, #43	@ 0x2b
    10dc:	e50b300c 	str	r3, [fp, #-12]
    10e0:	e51b3008 	ldr	r3, [fp, #-8]
    10e4:	e2833001 	add	r3, r3, #1
    10e8:	e50b3008 	str	r3, [fp, #-8]
    10ec:	ea00001c 	b	1164 <gettoken+0x1f0>
    10f0:	e3a03061 	mov	r3, #97	@ 0x61
    10f4:	e50b300c 	str	r3, [fp, #-12]
    10f8:	ea000002 	b	1108 <gettoken+0x194>
    10fc:	e51b3008 	ldr	r3, [fp, #-8]
    1100:	e2833001 	add	r3, r3, #1
    1104:	e50b3008 	str	r3, [fp, #-8]
    1108:	e51b2008 	ldr	r2, [fp, #-8]
    110c:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
    1110:	e1520003 	cmp	r2, r3
    1114:	2a000014 	bcs	116c <gettoken+0x1f8>
    1118:	e51b3008 	ldr	r3, [fp, #-8]
    111c:	e5d33000 	ldrb	r3, [r3]
    1120:	e1a01003 	mov	r1, r3
    1124:	e59f00b8 	ldr	r0, [pc, #184]	@ 11e4 <gettoken+0x270>
    1128:	eb0002ac 	bl	1be0 <strchr>
    112c:	e1a03000 	mov	r3, r0
    1130:	e3530000 	cmp	r3, #0
    1134:	1a00000c 	bne	116c <gettoken+0x1f8>
    1138:	e51b3008 	ldr	r3, [fp, #-8]
    113c:	e5d33000 	ldrb	r3, [r3]
    1140:	e1a01003 	mov	r1, r3
    1144:	e59f009c 	ldr	r0, [pc, #156]	@ 11e8 <gettoken+0x274>
    1148:	eb0002a4 	bl	1be0 <strchr>
    114c:	e1a03000 	mov	r3, r0
    1150:	e3530000 	cmp	r3, #0
    1154:	0affffe8 	beq	10fc <gettoken+0x188>
    1158:	ea000003 	b	116c <gettoken+0x1f8>
    115c:	e1a00000 	nop			@ (mov r0, r0)
    1160:	ea000002 	b	1170 <gettoken+0x1fc>
    1164:	e1a00000 	nop			@ (mov r0, r0)
    1168:	ea000000 	b	1170 <gettoken+0x1fc>
    116c:	e1a00000 	nop			@ (mov r0, r0)
    1170:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
    1174:	e3530000 	cmp	r3, #0
    1178:	0a000006 	beq	1198 <gettoken+0x224>
    117c:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
    1180:	e51b2008 	ldr	r2, [fp, #-8]
    1184:	e5832000 	str	r2, [r3]
    1188:	ea000002 	b	1198 <gettoken+0x224>
    118c:	e51b3008 	ldr	r3, [fp, #-8]
    1190:	e2833001 	add	r3, r3, #1
    1194:	e50b3008 	str	r3, [fp, #-8]
    1198:	e51b2008 	ldr	r2, [fp, #-8]
    119c:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
    11a0:	e1520003 	cmp	r2, r3
    11a4:	2a000007 	bcs	11c8 <gettoken+0x254>
    11a8:	e51b3008 	ldr	r3, [fp, #-8]
    11ac:	e5d33000 	ldrb	r3, [r3]
    11b0:	e1a01003 	mov	r1, r3
    11b4:	e59f0028 	ldr	r0, [pc, #40]	@ 11e4 <gettoken+0x270>
    11b8:	eb000288 	bl	1be0 <strchr>
    11bc:	e1a03000 	mov	r3, r0
    11c0:	e3530000 	cmp	r3, #0
    11c4:	1afffff0 	bne	118c <gettoken+0x218>
    11c8:	e51b3010 	ldr	r3, [fp, #-16]
    11cc:	e51b2008 	ldr	r2, [fp, #-8]
    11d0:	e5832000 	str	r2, [r3]
    11d4:	e51b300c 	ldr	r3, [fp, #-12]
    11d8:	e1a00003 	mov	r0, r3
    11dc:	e24bd004 	sub	sp, fp, #4
    11e0:	e8bd8800 	pop	{fp, pc}
    11e4:	00002ab0 	.word	0x00002ab0
    11e8:	00002ab8 	.word	0x00002ab8

000011ec <peek>:
    11ec:	e92d4800 	push	{fp, lr}
    11f0:	e28db004 	add	fp, sp, #4
    11f4:	e24dd018 	sub	sp, sp, #24
    11f8:	e50b0010 	str	r0, [fp, #-16]
    11fc:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
    1200:	e50b2018 	str	r2, [fp, #-24]	@ 0xffffffe8
    1204:	e51b3010 	ldr	r3, [fp, #-16]
    1208:	e5933000 	ldr	r3, [r3]
    120c:	e50b3008 	str	r3, [fp, #-8]
    1210:	ea000002 	b	1220 <peek+0x34>
    1214:	e51b3008 	ldr	r3, [fp, #-8]
    1218:	e2833001 	add	r3, r3, #1
    121c:	e50b3008 	str	r3, [fp, #-8]
    1220:	e51b2008 	ldr	r2, [fp, #-8]
    1224:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
    1228:	e1520003 	cmp	r2, r3
    122c:	2a000007 	bcs	1250 <peek+0x64>
    1230:	e51b3008 	ldr	r3, [fp, #-8]
    1234:	e5d33000 	ldrb	r3, [r3]
    1238:	e1a01003 	mov	r1, r3
    123c:	e59f0060 	ldr	r0, [pc, #96]	@ 12a4 <peek+0xb8>
    1240:	eb000266 	bl	1be0 <strchr>
    1244:	e1a03000 	mov	r3, r0
    1248:	e3530000 	cmp	r3, #0
    124c:	1afffff0 	bne	1214 <peek+0x28>
    1250:	e51b3010 	ldr	r3, [fp, #-16]
    1254:	e51b2008 	ldr	r2, [fp, #-8]
    1258:	e5832000 	str	r2, [r3]
    125c:	e51b3008 	ldr	r3, [fp, #-8]
    1260:	e5d33000 	ldrb	r3, [r3]
    1264:	e3530000 	cmp	r3, #0
    1268:	0a000009 	beq	1294 <peek+0xa8>
    126c:	e51b3008 	ldr	r3, [fp, #-8]
    1270:	e5d33000 	ldrb	r3, [r3]
    1274:	e1a01003 	mov	r1, r3
    1278:	e51b0018 	ldr	r0, [fp, #-24]	@ 0xffffffe8
    127c:	eb000257 	bl	1be0 <strchr>
    1280:	e1a03000 	mov	r3, r0
    1284:	e3530000 	cmp	r3, #0
    1288:	0a000001 	beq	1294 <peek+0xa8>
    128c:	e3a03001 	mov	r3, #1
    1290:	ea000000 	b	1298 <peek+0xac>
    1294:	e3a03000 	mov	r3, #0
    1298:	e1a00003 	mov	r0, r3
    129c:	e24bd004 	sub	sp, fp, #4
    12a0:	e8bd8800 	pop	{fp, pc}
    12a4:	00002ab0 	.word	0x00002ab0

000012a8 <parsecmd>:
    12a8:	e92d4810 	push	{r4, fp, lr}
    12ac:	e28db008 	add	fp, sp, #8
    12b0:	e24dd014 	sub	sp, sp, #20
    12b4:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
    12b8:	e51b4018 	ldr	r4, [fp, #-24]	@ 0xffffffe8
    12bc:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
    12c0:	e1a00003 	mov	r0, r3
    12c4:	eb0001e6 	bl	1a64 <strlen>
    12c8:	e1a03000 	mov	r3, r0
    12cc:	e0843003 	add	r3, r4, r3
    12d0:	e50b3010 	str	r3, [fp, #-16]
    12d4:	e24b3018 	sub	r3, fp, #24
    12d8:	e51b1010 	ldr	r1, [fp, #-16]
    12dc:	e1a00003 	mov	r0, r3
    12e0:	eb000019 	bl	134c <parseline>
    12e4:	e50b0014 	str	r0, [fp, #-20]	@ 0xffffffec
    12e8:	e24b3018 	sub	r3, fp, #24
    12ec:	e59f204c 	ldr	r2, [pc, #76]	@ 1340 <parsecmd+0x98>
    12f0:	e51b1010 	ldr	r1, [fp, #-16]
    12f4:	e1a00003 	mov	r0, r3
    12f8:	ebffffbb 	bl	11ec <peek>
    12fc:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
    1300:	e51b2010 	ldr	r2, [fp, #-16]
    1304:	e1520003 	cmp	r2, r3
    1308:	0a000006 	beq	1328 <parsecmd+0x80>
    130c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
    1310:	e1a02003 	mov	r2, r3
    1314:	e59f1028 	ldr	r1, [pc, #40]	@ 1344 <parsecmd+0x9c>
    1318:	e3a00002 	mov	r0, #2
    131c:	eb0003f0 	bl	22e4 <printf>
    1320:	e59f0020 	ldr	r0, [pc, #32]	@ 1348 <parsecmd+0xa0>
    1324:	ebfffe7d 	bl	d20 <panic>
    1328:	e51b0014 	ldr	r0, [fp, #-20]	@ 0xffffffec
    132c:	eb00013c 	bl	1824 <nulterminate>
    1330:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
    1334:	e1a00003 	mov	r0, r3
    1338:	e24bd008 	sub	sp, fp, #8
    133c:	e8bd8810 	pop	{r4, fp, pc}
    1340:	000029ac 	.word	0x000029ac
    1344:	00002a20 	.word	0x00002a20
    1348:	00002a30 	.word	0x00002a30

0000134c <parseline>:
    134c:	e92d4800 	push	{fp, lr}
    1350:	e28db004 	add	fp, sp, #4
    1354:	e24dd010 	sub	sp, sp, #16
    1358:	e50b0010 	str	r0, [fp, #-16]
    135c:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
    1360:	e51b1014 	ldr	r1, [fp, #-20]	@ 0xffffffec
    1364:	e51b0010 	ldr	r0, [fp, #-16]
    1368:	eb00002a 	bl	1418 <parsepipe>
    136c:	e50b0008 	str	r0, [fp, #-8]
    1370:	ea000007 	b	1394 <parseline+0x48>
    1374:	e3a03000 	mov	r3, #0
    1378:	e3a02000 	mov	r2, #0
    137c:	e51b1014 	ldr	r1, [fp, #-20]	@ 0xffffffec
    1380:	e51b0010 	ldr	r0, [fp, #-16]
    1384:	ebfffefa 	bl	f74 <gettoken>
    1388:	e51b0008 	ldr	r0, [fp, #-8]
    138c:	ebfffee3 	bl	f20 <backcmd>
    1390:	e50b0008 	str	r0, [fp, #-8]
    1394:	e59f2074 	ldr	r2, [pc, #116]	@ 1410 <parseline+0xc4>
    1398:	e51b1014 	ldr	r1, [fp, #-20]	@ 0xffffffec
    139c:	e51b0010 	ldr	r0, [fp, #-16]
    13a0:	ebffff91 	bl	11ec <peek>
    13a4:	e1a03000 	mov	r3, r0
    13a8:	e3530000 	cmp	r3, #0
    13ac:	1afffff0 	bne	1374 <parseline+0x28>
    13b0:	e59f205c 	ldr	r2, [pc, #92]	@ 1414 <parseline+0xc8>
    13b4:	e51b1014 	ldr	r1, [fp, #-20]	@ 0xffffffec
    13b8:	e51b0010 	ldr	r0, [fp, #-16]
    13bc:	ebffff8a 	bl	11ec <peek>
    13c0:	e1a03000 	mov	r3, r0
    13c4:	e3530000 	cmp	r3, #0
    13c8:	0a00000c 	beq	1400 <parseline+0xb4>
    13cc:	e3a03000 	mov	r3, #0
    13d0:	e3a02000 	mov	r2, #0
    13d4:	e51b1014 	ldr	r1, [fp, #-20]	@ 0xffffffec
    13d8:	e51b0010 	ldr	r0, [fp, #-16]
    13dc:	ebfffee4 	bl	f74 <gettoken>
    13e0:	e51b1014 	ldr	r1, [fp, #-20]	@ 0xffffffec
    13e4:	e51b0010 	ldr	r0, [fp, #-16]
    13e8:	ebffffd7 	bl	134c <parseline>
    13ec:	e1a03000 	mov	r3, r0
    13f0:	e1a01003 	mov	r1, r3
    13f4:	e51b0008 	ldr	r0, [fp, #-8]
    13f8:	ebfffeaf 	bl	ebc <listcmd>
    13fc:	e50b0008 	str	r0, [fp, #-8]
    1400:	e51b3008 	ldr	r3, [fp, #-8]
    1404:	e1a00003 	mov	r0, r3
    1408:	e24bd004 	sub	sp, fp, #4
    140c:	e8bd8800 	pop	{fp, pc}
    1410:	00002a38 	.word	0x00002a38
    1414:	00002a3c 	.word	0x00002a3c

00001418 <parsepipe>:
    1418:	e92d4800 	push	{fp, lr}
    141c:	e28db004 	add	fp, sp, #4
    1420:	e24dd010 	sub	sp, sp, #16
    1424:	e50b0010 	str	r0, [fp, #-16]
    1428:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
    142c:	e51b1014 	ldr	r1, [fp, #-20]	@ 0xffffffec
    1430:	e51b0010 	ldr	r0, [fp, #-16]
    1434:	eb000097 	bl	1698 <parseexec>
    1438:	e50b0008 	str	r0, [fp, #-8]
    143c:	e59f2058 	ldr	r2, [pc, #88]	@ 149c <parsepipe+0x84>
    1440:	e51b1014 	ldr	r1, [fp, #-20]	@ 0xffffffec
    1444:	e51b0010 	ldr	r0, [fp, #-16]
    1448:	ebffff67 	bl	11ec <peek>
    144c:	e1a03000 	mov	r3, r0
    1450:	e3530000 	cmp	r3, #0
    1454:	0a00000c 	beq	148c <parsepipe+0x74>
    1458:	e3a03000 	mov	r3, #0
    145c:	e3a02000 	mov	r2, #0
    1460:	e51b1014 	ldr	r1, [fp, #-20]	@ 0xffffffec
    1464:	e51b0010 	ldr	r0, [fp, #-16]
    1468:	ebfffec1 	bl	f74 <gettoken>
    146c:	e51b1014 	ldr	r1, [fp, #-20]	@ 0xffffffec
    1470:	e51b0010 	ldr	r0, [fp, #-16]
    1474:	ebffffe7 	bl	1418 <parsepipe>
    1478:	e1a03000 	mov	r3, r0
    147c:	e1a01003 	mov	r1, r3
    1480:	e51b0008 	ldr	r0, [fp, #-8]
    1484:	ebfffe73 	bl	e58 <pipecmd>
    1488:	e50b0008 	str	r0, [fp, #-8]
    148c:	e51b3008 	ldr	r3, [fp, #-8]
    1490:	e1a00003 	mov	r0, r3
    1494:	e24bd004 	sub	sp, fp, #4
    1498:	e8bd8800 	pop	{fp, pc}
    149c:	00002a40 	.word	0x00002a40

000014a0 <parseredirs>:
    14a0:	e92d4800 	push	{fp, lr}
    14a4:	e28db004 	add	fp, sp, #4
    14a8:	e24dd028 	sub	sp, sp, #40	@ 0x28
    14ac:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
    14b0:	e50b101c 	str	r1, [fp, #-28]	@ 0xffffffe4
    14b4:	e50b2020 	str	r2, [fp, #-32]	@ 0xffffffe0
    14b8:	ea000036 	b	1598 <parseredirs+0xf8>
    14bc:	e3a03000 	mov	r3, #0
    14c0:	e3a02000 	mov	r2, #0
    14c4:	e51b1020 	ldr	r1, [fp, #-32]	@ 0xffffffe0
    14c8:	e51b001c 	ldr	r0, [fp, #-28]	@ 0xffffffe4
    14cc:	ebfffea8 	bl	f74 <gettoken>
    14d0:	e50b0008 	str	r0, [fp, #-8]
    14d4:	e24b3010 	sub	r3, fp, #16
    14d8:	e24b200c 	sub	r2, fp, #12
    14dc:	e51b1020 	ldr	r1, [fp, #-32]	@ 0xffffffe0
    14e0:	e51b001c 	ldr	r0, [fp, #-28]	@ 0xffffffe4
    14e4:	ebfffea2 	bl	f74 <gettoken>
    14e8:	e1a03000 	mov	r3, r0
    14ec:	e3530061 	cmp	r3, #97	@ 0x61
    14f0:	0a000001 	beq	14fc <parseredirs+0x5c>
    14f4:	e59f00c8 	ldr	r0, [pc, #200]	@ 15c4 <parseredirs+0x124>
    14f8:	ebfffe08 	bl	d20 <panic>
    14fc:	e51b3008 	ldr	r3, [fp, #-8]
    1500:	e353003e 	cmp	r3, #62	@ 0x3e
    1504:	0a000011 	beq	1550 <parseredirs+0xb0>
    1508:	e51b3008 	ldr	r3, [fp, #-8]
    150c:	e353003e 	cmp	r3, #62	@ 0x3e
    1510:	ca000020 	bgt	1598 <parseredirs+0xf8>
    1514:	e51b3008 	ldr	r3, [fp, #-8]
    1518:	e353002b 	cmp	r3, #43	@ 0x2b
    151c:	0a000014 	beq	1574 <parseredirs+0xd4>
    1520:	e51b3008 	ldr	r3, [fp, #-8]
    1524:	e353003c 	cmp	r3, #60	@ 0x3c
    1528:	1a00001a 	bne	1598 <parseredirs+0xf8>
    152c:	e51b100c 	ldr	r1, [fp, #-12]
    1530:	e51b2010 	ldr	r2, [fp, #-16]
    1534:	e3a03000 	mov	r3, #0
    1538:	e58d3000 	str	r3, [sp]
    153c:	e3a03000 	mov	r3, #0
    1540:	e51b0018 	ldr	r0, [fp, #-24]	@ 0xffffffe8
    1544:	ebfffe1f 	bl	dc8 <redircmd>
    1548:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
    154c:	ea000011 	b	1598 <parseredirs+0xf8>
    1550:	e51b100c 	ldr	r1, [fp, #-12]
    1554:	e51b2010 	ldr	r2, [fp, #-16]
    1558:	e3a03001 	mov	r3, #1
    155c:	e58d3000 	str	r3, [sp]
    1560:	e59f3060 	ldr	r3, [pc, #96]	@ 15c8 <parseredirs+0x128>
    1564:	e51b0018 	ldr	r0, [fp, #-24]	@ 0xffffffe8
    1568:	ebfffe16 	bl	dc8 <redircmd>
    156c:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
    1570:	ea000008 	b	1598 <parseredirs+0xf8>
    1574:	e51b100c 	ldr	r1, [fp, #-12]
    1578:	e51b2010 	ldr	r2, [fp, #-16]
    157c:	e3a03001 	mov	r3, #1
    1580:	e58d3000 	str	r3, [sp]
    1584:	e59f303c 	ldr	r3, [pc, #60]	@ 15c8 <parseredirs+0x128>
    1588:	e51b0018 	ldr	r0, [fp, #-24]	@ 0xffffffe8
    158c:	ebfffe0d 	bl	dc8 <redircmd>
    1590:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
    1594:	e1a00000 	nop			@ (mov r0, r0)
    1598:	e59f202c 	ldr	r2, [pc, #44]	@ 15cc <parseredirs+0x12c>
    159c:	e51b1020 	ldr	r1, [fp, #-32]	@ 0xffffffe0
    15a0:	e51b001c 	ldr	r0, [fp, #-28]	@ 0xffffffe4
    15a4:	ebffff10 	bl	11ec <peek>
    15a8:	e1a03000 	mov	r3, r0
    15ac:	e3530000 	cmp	r3, #0
    15b0:	1affffc1 	bne	14bc <parseredirs+0x1c>
    15b4:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
    15b8:	e1a00003 	mov	r0, r3
    15bc:	e24bd004 	sub	sp, fp, #4
    15c0:	e8bd8800 	pop	{fp, pc}
    15c4:	00002a44 	.word	0x00002a44
    15c8:	00000201 	.word	0x00000201
    15cc:	00002a64 	.word	0x00002a64

000015d0 <parseblock>:
    15d0:	e92d4800 	push	{fp, lr}
    15d4:	e28db004 	add	fp, sp, #4
    15d8:	e24dd010 	sub	sp, sp, #16
    15dc:	e50b0010 	str	r0, [fp, #-16]
    15e0:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
    15e4:	e59f209c 	ldr	r2, [pc, #156]	@ 1688 <parseblock+0xb8>
    15e8:	e51b1014 	ldr	r1, [fp, #-20]	@ 0xffffffec
    15ec:	e51b0010 	ldr	r0, [fp, #-16]
    15f0:	ebfffefd 	bl	11ec <peek>
    15f4:	e1a03000 	mov	r3, r0
    15f8:	e3530000 	cmp	r3, #0
    15fc:	1a000001 	bne	1608 <parseblock+0x38>
    1600:	e59f0084 	ldr	r0, [pc, #132]	@ 168c <parseblock+0xbc>
    1604:	ebfffdc5 	bl	d20 <panic>
    1608:	e3a03000 	mov	r3, #0
    160c:	e3a02000 	mov	r2, #0
    1610:	e51b1014 	ldr	r1, [fp, #-20]	@ 0xffffffec
    1614:	e51b0010 	ldr	r0, [fp, #-16]
    1618:	ebfffe55 	bl	f74 <gettoken>
    161c:	e51b1014 	ldr	r1, [fp, #-20]	@ 0xffffffec
    1620:	e51b0010 	ldr	r0, [fp, #-16]
    1624:	ebffff48 	bl	134c <parseline>
    1628:	e50b0008 	str	r0, [fp, #-8]
    162c:	e59f205c 	ldr	r2, [pc, #92]	@ 1690 <parseblock+0xc0>
    1630:	e51b1014 	ldr	r1, [fp, #-20]	@ 0xffffffec
    1634:	e51b0010 	ldr	r0, [fp, #-16]
    1638:	ebfffeeb 	bl	11ec <peek>
    163c:	e1a03000 	mov	r3, r0
    1640:	e3530000 	cmp	r3, #0
    1644:	1a000001 	bne	1650 <parseblock+0x80>
    1648:	e59f0044 	ldr	r0, [pc, #68]	@ 1694 <parseblock+0xc4>
    164c:	ebfffdb3 	bl	d20 <panic>
    1650:	e3a03000 	mov	r3, #0
    1654:	e3a02000 	mov	r2, #0
    1658:	e51b1014 	ldr	r1, [fp, #-20]	@ 0xffffffec
    165c:	e51b0010 	ldr	r0, [fp, #-16]
    1660:	ebfffe43 	bl	f74 <gettoken>
    1664:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
    1668:	e51b1010 	ldr	r1, [fp, #-16]
    166c:	e51b0008 	ldr	r0, [fp, #-8]
    1670:	ebffff8a 	bl	14a0 <parseredirs>
    1674:	e50b0008 	str	r0, [fp, #-8]
    1678:	e51b3008 	ldr	r3, [fp, #-8]
    167c:	e1a00003 	mov	r0, r3
    1680:	e24bd004 	sub	sp, fp, #4
    1684:	e8bd8800 	pop	{fp, pc}
    1688:	00002a68 	.word	0x00002a68
    168c:	00002a6c 	.word	0x00002a6c
    1690:	00002a78 	.word	0x00002a78
    1694:	00002a7c 	.word	0x00002a7c

00001698 <parseexec>:
    1698:	e92d4800 	push	{fp, lr}
    169c:	e28db004 	add	fp, sp, #4
    16a0:	e24dd020 	sub	sp, sp, #32
    16a4:	e50b0020 	str	r0, [fp, #-32]	@ 0xffffffe0
    16a8:	e50b1024 	str	r1, [fp, #-36]	@ 0xffffffdc
    16ac:	e59f2160 	ldr	r2, [pc, #352]	@ 1814 <parseexec+0x17c>
    16b0:	e51b1024 	ldr	r1, [fp, #-36]	@ 0xffffffdc
    16b4:	e51b0020 	ldr	r0, [fp, #-32]	@ 0xffffffe0
    16b8:	ebfffecb 	bl	11ec <peek>
    16bc:	e1a03000 	mov	r3, r0
    16c0:	e3530000 	cmp	r3, #0
    16c4:	0a000004 	beq	16dc <parseexec+0x44>
    16c8:	e51b1024 	ldr	r1, [fp, #-36]	@ 0xffffffdc
    16cc:	e51b0020 	ldr	r0, [fp, #-32]	@ 0xffffffe0
    16d0:	ebffffbe 	bl	15d0 <parseblock>
    16d4:	e1a03000 	mov	r3, r0
    16d8:	ea00004a 	b	1808 <parseexec+0x170>
    16dc:	ebfffda8 	bl	d84 <execcmd>
    16e0:	e50b000c 	str	r0, [fp, #-12]
    16e4:	e51b300c 	ldr	r3, [fp, #-12]
    16e8:	e50b3010 	str	r3, [fp, #-16]
    16ec:	e3a03000 	mov	r3, #0
    16f0:	e50b3008 	str	r3, [fp, #-8]
    16f4:	e51b2024 	ldr	r2, [fp, #-36]	@ 0xffffffdc
    16f8:	e51b1020 	ldr	r1, [fp, #-32]	@ 0xffffffe0
    16fc:	e51b000c 	ldr	r0, [fp, #-12]
    1700:	ebffff66 	bl	14a0 <parseredirs>
    1704:	e50b000c 	str	r0, [fp, #-12]
    1708:	ea000027 	b	17ac <parseexec+0x114>
    170c:	e24b301c 	sub	r3, fp, #28
    1710:	e24b2018 	sub	r2, fp, #24
    1714:	e51b1024 	ldr	r1, [fp, #-36]	@ 0xffffffdc
    1718:	e51b0020 	ldr	r0, [fp, #-32]	@ 0xffffffe0
    171c:	ebfffe14 	bl	f74 <gettoken>
    1720:	e50b0014 	str	r0, [fp, #-20]	@ 0xffffffec
    1724:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
    1728:	e3530000 	cmp	r3, #0
    172c:	0a000026 	beq	17cc <parseexec+0x134>
    1730:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
    1734:	e3530061 	cmp	r3, #97	@ 0x61
    1738:	0a000001 	beq	1744 <parseexec+0xac>
    173c:	e59f00d4 	ldr	r0, [pc, #212]	@ 1818 <parseexec+0x180>
    1740:	ebfffd76 	bl	d20 <panic>
    1744:	e51b2018 	ldr	r2, [fp, #-24]	@ 0xffffffe8
    1748:	e51b1010 	ldr	r1, [fp, #-16]
    174c:	e51b3008 	ldr	r3, [fp, #-8]
    1750:	e1a03103 	lsl	r3, r3, #2
    1754:	e0813003 	add	r3, r1, r3
    1758:	e5832004 	str	r2, [r3, #4]
    175c:	e51b201c 	ldr	r2, [fp, #-28]	@ 0xffffffe4
    1760:	e51b1010 	ldr	r1, [fp, #-16]
    1764:	e51b3008 	ldr	r3, [fp, #-8]
    1768:	e283300a 	add	r3, r3, #10
    176c:	e1a03103 	lsl	r3, r3, #2
    1770:	e0813003 	add	r3, r1, r3
    1774:	e5832004 	str	r2, [r3, #4]
    1778:	e51b3008 	ldr	r3, [fp, #-8]
    177c:	e2833001 	add	r3, r3, #1
    1780:	e50b3008 	str	r3, [fp, #-8]
    1784:	e51b3008 	ldr	r3, [fp, #-8]
    1788:	e3530009 	cmp	r3, #9
    178c:	da000001 	ble	1798 <parseexec+0x100>
    1790:	e59f0084 	ldr	r0, [pc, #132]	@ 181c <parseexec+0x184>
    1794:	ebfffd61 	bl	d20 <panic>
    1798:	e51b2024 	ldr	r2, [fp, #-36]	@ 0xffffffdc
    179c:	e51b1020 	ldr	r1, [fp, #-32]	@ 0xffffffe0
    17a0:	e51b000c 	ldr	r0, [fp, #-12]
    17a4:	ebffff3d 	bl	14a0 <parseredirs>
    17a8:	e50b000c 	str	r0, [fp, #-12]
    17ac:	e59f206c 	ldr	r2, [pc, #108]	@ 1820 <parseexec+0x188>
    17b0:	e51b1024 	ldr	r1, [fp, #-36]	@ 0xffffffdc
    17b4:	e51b0020 	ldr	r0, [fp, #-32]	@ 0xffffffe0
    17b8:	ebfffe8b 	bl	11ec <peek>
    17bc:	e1a03000 	mov	r3, r0
    17c0:	e3530000 	cmp	r3, #0
    17c4:	0affffd0 	beq	170c <parseexec+0x74>
    17c8:	ea000000 	b	17d0 <parseexec+0x138>
    17cc:	e1a00000 	nop			@ (mov r0, r0)
    17d0:	e51b2010 	ldr	r2, [fp, #-16]
    17d4:	e51b3008 	ldr	r3, [fp, #-8]
    17d8:	e1a03103 	lsl	r3, r3, #2
    17dc:	e0823003 	add	r3, r2, r3
    17e0:	e3a02000 	mov	r2, #0
    17e4:	e5832004 	str	r2, [r3, #4]
    17e8:	e51b2010 	ldr	r2, [fp, #-16]
    17ec:	e51b3008 	ldr	r3, [fp, #-8]
    17f0:	e283300a 	add	r3, r3, #10
    17f4:	e1a03103 	lsl	r3, r3, #2
    17f8:	e0823003 	add	r3, r2, r3
    17fc:	e3a02000 	mov	r2, #0
    1800:	e5832004 	str	r2, [r3, #4]
    1804:	e51b300c 	ldr	r3, [fp, #-12]
    1808:	e1a00003 	mov	r0, r3
    180c:	e24bd004 	sub	sp, fp, #4
    1810:	e8bd8800 	pop	{fp, pc}
    1814:	00002a68 	.word	0x00002a68
    1818:	00002a30 	.word	0x00002a30
    181c:	00002a90 	.word	0x00002a90
    1820:	00002aa0 	.word	0x00002aa0

00001824 <nulterminate>:
    1824:	e92d4800 	push	{fp, lr}
    1828:	e28db004 	add	fp, sp, #4
    182c:	e24dd020 	sub	sp, sp, #32
    1830:	e50b0020 	str	r0, [fp, #-32]	@ 0xffffffe0
    1834:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
    1838:	e3530000 	cmp	r3, #0
    183c:	1a000001 	bne	1848 <nulterminate+0x24>
    1840:	e3a03000 	mov	r3, #0
    1844:	ea00004b 	b	1978 <nulterminate+0x154>
    1848:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
    184c:	e5933000 	ldr	r3, [r3]
    1850:	e2433001 	sub	r3, r3, #1
    1854:	e3530004 	cmp	r3, #4
    1858:	979ff103 	ldrls	pc, [pc, r3, lsl #2]
    185c:	ea000044 	b	1974 <nulterminate+0x150>
    1860:	00001874 	.word	0x00001874
    1864:	000018d4 	.word	0x000018d4
    1868:	00001900 	.word	0x00001900
    186c:	0000192c 	.word	0x0000192c
    1870:	00001958 	.word	0x00001958
    1874:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
    1878:	e50b301c 	str	r3, [fp, #-28]	@ 0xffffffe4
    187c:	e3a03000 	mov	r3, #0
    1880:	e50b3008 	str	r3, [fp, #-8]
    1884:	ea00000a 	b	18b4 <nulterminate+0x90>
    1888:	e51b201c 	ldr	r2, [fp, #-28]	@ 0xffffffe4
    188c:	e51b3008 	ldr	r3, [fp, #-8]
    1890:	e283300a 	add	r3, r3, #10
    1894:	e1a03103 	lsl	r3, r3, #2
    1898:	e0823003 	add	r3, r2, r3
    189c:	e5933004 	ldr	r3, [r3, #4]
    18a0:	e3a02000 	mov	r2, #0
    18a4:	e5c32000 	strb	r2, [r3]
    18a8:	e51b3008 	ldr	r3, [fp, #-8]
    18ac:	e2833001 	add	r3, r3, #1
    18b0:	e50b3008 	str	r3, [fp, #-8]
    18b4:	e51b201c 	ldr	r2, [fp, #-28]	@ 0xffffffe4
    18b8:	e51b3008 	ldr	r3, [fp, #-8]
    18bc:	e1a03103 	lsl	r3, r3, #2
    18c0:	e0823003 	add	r3, r2, r3
    18c4:	e5933004 	ldr	r3, [r3, #4]
    18c8:	e3530000 	cmp	r3, #0
    18cc:	1affffed 	bne	1888 <nulterminate+0x64>
    18d0:	ea000027 	b	1974 <nulterminate+0x150>
    18d4:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
    18d8:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
    18dc:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
    18e0:	e5933004 	ldr	r3, [r3, #4]
    18e4:	e1a00003 	mov	r0, r3
    18e8:	ebffffcd 	bl	1824 <nulterminate>
    18ec:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
    18f0:	e593300c 	ldr	r3, [r3, #12]
    18f4:	e3a02000 	mov	r2, #0
    18f8:	e5c32000 	strb	r2, [r3]
    18fc:	ea00001c 	b	1974 <nulterminate+0x150>
    1900:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
    1904:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
    1908:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
    190c:	e5933004 	ldr	r3, [r3, #4]
    1910:	e1a00003 	mov	r0, r3
    1914:	ebffffc2 	bl	1824 <nulterminate>
    1918:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
    191c:	e5933008 	ldr	r3, [r3, #8]
    1920:	e1a00003 	mov	r0, r3
    1924:	ebffffbe 	bl	1824 <nulterminate>
    1928:	ea000011 	b	1974 <nulterminate+0x150>
    192c:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
    1930:	e50b3010 	str	r3, [fp, #-16]
    1934:	e51b3010 	ldr	r3, [fp, #-16]
    1938:	e5933004 	ldr	r3, [r3, #4]
    193c:	e1a00003 	mov	r0, r3
    1940:	ebffffb7 	bl	1824 <nulterminate>
    1944:	e51b3010 	ldr	r3, [fp, #-16]
    1948:	e5933008 	ldr	r3, [r3, #8]
    194c:	e1a00003 	mov	r0, r3
    1950:	ebffffb3 	bl	1824 <nulterminate>
    1954:	ea000006 	b	1974 <nulterminate+0x150>
    1958:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
    195c:	e50b300c 	str	r3, [fp, #-12]
    1960:	e51b300c 	ldr	r3, [fp, #-12]
    1964:	e5933004 	ldr	r3, [r3, #4]
    1968:	e1a00003 	mov	r0, r3
    196c:	ebffffac 	bl	1824 <nulterminate>
    1970:	e1a00000 	nop			@ (mov r0, r0)
    1974:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
    1978:	e1a00003 	mov	r0, r3
    197c:	e24bd004 	sub	sp, fp, #4
    1980:	e8bd8800 	pop	{fp, pc}

00001984 <strcpy>:
    1984:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
    1988:	e28db000 	add	fp, sp, #0
    198c:	e24dd014 	sub	sp, sp, #20
    1990:	e50b0010 	str	r0, [fp, #-16]
    1994:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
    1998:	e51b3010 	ldr	r3, [fp, #-16]
    199c:	e50b3008 	str	r3, [fp, #-8]
    19a0:	e1a00000 	nop			@ (mov r0, r0)
    19a4:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
    19a8:	e2823001 	add	r3, r2, #1
    19ac:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
    19b0:	e51b3010 	ldr	r3, [fp, #-16]
    19b4:	e2831001 	add	r1, r3, #1
    19b8:	e50b1010 	str	r1, [fp, #-16]
    19bc:	e5d22000 	ldrb	r2, [r2]
    19c0:	e5c32000 	strb	r2, [r3]
    19c4:	e5d33000 	ldrb	r3, [r3]
    19c8:	e3530000 	cmp	r3, #0
    19cc:	1afffff4 	bne	19a4 <strcpy+0x20>
    19d0:	e51b3008 	ldr	r3, [fp, #-8]
    19d4:	e1a00003 	mov	r0, r3
    19d8:	e28bd000 	add	sp, fp, #0
    19dc:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
    19e0:	e12fff1e 	bx	lr

000019e4 <strcmp>:
    19e4:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
    19e8:	e28db000 	add	fp, sp, #0
    19ec:	e24dd00c 	sub	sp, sp, #12
    19f0:	e50b0008 	str	r0, [fp, #-8]
    19f4:	e50b100c 	str	r1, [fp, #-12]
    19f8:	ea000005 	b	1a14 <strcmp+0x30>
    19fc:	e51b3008 	ldr	r3, [fp, #-8]
    1a00:	e2833001 	add	r3, r3, #1
    1a04:	e50b3008 	str	r3, [fp, #-8]
    1a08:	e51b300c 	ldr	r3, [fp, #-12]
    1a0c:	e2833001 	add	r3, r3, #1
    1a10:	e50b300c 	str	r3, [fp, #-12]
    1a14:	e51b3008 	ldr	r3, [fp, #-8]
    1a18:	e5d33000 	ldrb	r3, [r3]
    1a1c:	e3530000 	cmp	r3, #0
    1a20:	0a000005 	beq	1a3c <strcmp+0x58>
    1a24:	e51b3008 	ldr	r3, [fp, #-8]
    1a28:	e5d32000 	ldrb	r2, [r3]
    1a2c:	e51b300c 	ldr	r3, [fp, #-12]
    1a30:	e5d33000 	ldrb	r3, [r3]
    1a34:	e1520003 	cmp	r2, r3
    1a38:	0affffef 	beq	19fc <strcmp+0x18>
    1a3c:	e51b3008 	ldr	r3, [fp, #-8]
    1a40:	e5d33000 	ldrb	r3, [r3]
    1a44:	e1a02003 	mov	r2, r3
    1a48:	e51b300c 	ldr	r3, [fp, #-12]
    1a4c:	e5d33000 	ldrb	r3, [r3]
    1a50:	e0423003 	sub	r3, r2, r3
    1a54:	e1a00003 	mov	r0, r3
    1a58:	e28bd000 	add	sp, fp, #0
    1a5c:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
    1a60:	e12fff1e 	bx	lr

00001a64 <strlen>:
    1a64:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
    1a68:	e28db000 	add	fp, sp, #0
    1a6c:	e24dd014 	sub	sp, sp, #20
    1a70:	e50b0010 	str	r0, [fp, #-16]
    1a74:	e3a03000 	mov	r3, #0
    1a78:	e50b3008 	str	r3, [fp, #-8]
    1a7c:	ea000002 	b	1a8c <strlen+0x28>
    1a80:	e51b3008 	ldr	r3, [fp, #-8]
    1a84:	e2833001 	add	r3, r3, #1
    1a88:	e50b3008 	str	r3, [fp, #-8]
    1a8c:	e51b3008 	ldr	r3, [fp, #-8]
    1a90:	e51b2010 	ldr	r2, [fp, #-16]
    1a94:	e0823003 	add	r3, r2, r3
    1a98:	e5d33000 	ldrb	r3, [r3]
    1a9c:	e3530000 	cmp	r3, #0
    1aa0:	1afffff6 	bne	1a80 <strlen+0x1c>
    1aa4:	e51b3008 	ldr	r3, [fp, #-8]
    1aa8:	e1a00003 	mov	r0, r3
    1aac:	e28bd000 	add	sp, fp, #0
    1ab0:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
    1ab4:	e12fff1e 	bx	lr

00001ab8 <memset>:
    1ab8:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
    1abc:	e28db000 	add	fp, sp, #0
    1ac0:	e24dd024 	sub	sp, sp, #36	@ 0x24
    1ac4:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
    1ac8:	e50b101c 	str	r1, [fp, #-28]	@ 0xffffffe4
    1acc:	e50b2020 	str	r2, [fp, #-32]	@ 0xffffffe0
    1ad0:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
    1ad4:	e50b3008 	str	r3, [fp, #-8]
    1ad8:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
    1adc:	e54b300d 	strb	r3, [fp, #-13]
    1ae0:	e55b200d 	ldrb	r2, [fp, #-13]
    1ae4:	e1a03002 	mov	r3, r2
    1ae8:	e1a03403 	lsl	r3, r3, #8
    1aec:	e0833002 	add	r3, r3, r2
    1af0:	e1a03803 	lsl	r3, r3, #16
    1af4:	e1a02003 	mov	r2, r3
    1af8:	e55b300d 	ldrb	r3, [fp, #-13]
    1afc:	e1a03403 	lsl	r3, r3, #8
    1b00:	e1822003 	orr	r2, r2, r3
    1b04:	e55b300d 	ldrb	r3, [fp, #-13]
    1b08:	e1823003 	orr	r3, r2, r3
    1b0c:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
    1b10:	ea000008 	b	1b38 <memset+0x80>
    1b14:	e51b3008 	ldr	r3, [fp, #-8]
    1b18:	e55b200d 	ldrb	r2, [fp, #-13]
    1b1c:	e5c32000 	strb	r2, [r3]
    1b20:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
    1b24:	e2433001 	sub	r3, r3, #1
    1b28:	e50b3020 	str	r3, [fp, #-32]	@ 0xffffffe0
    1b2c:	e51b3008 	ldr	r3, [fp, #-8]
    1b30:	e2833001 	add	r3, r3, #1
    1b34:	e50b3008 	str	r3, [fp, #-8]
    1b38:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
    1b3c:	e3530000 	cmp	r3, #0
    1b40:	0a000003 	beq	1b54 <memset+0x9c>
    1b44:	e51b3008 	ldr	r3, [fp, #-8]
    1b48:	e2033003 	and	r3, r3, #3
    1b4c:	e3530000 	cmp	r3, #0
    1b50:	1affffef 	bne	1b14 <memset+0x5c>
    1b54:	e51b3008 	ldr	r3, [fp, #-8]
    1b58:	e50b300c 	str	r3, [fp, #-12]
    1b5c:	ea000008 	b	1b84 <memset+0xcc>
    1b60:	e51b300c 	ldr	r3, [fp, #-12]
    1b64:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
    1b68:	e5832000 	str	r2, [r3]
    1b6c:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
    1b70:	e2433004 	sub	r3, r3, #4
    1b74:	e50b3020 	str	r3, [fp, #-32]	@ 0xffffffe0
    1b78:	e51b300c 	ldr	r3, [fp, #-12]
    1b7c:	e2833004 	add	r3, r3, #4
    1b80:	e50b300c 	str	r3, [fp, #-12]
    1b84:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
    1b88:	e3530003 	cmp	r3, #3
    1b8c:	8afffff3 	bhi	1b60 <memset+0xa8>
    1b90:	e51b300c 	ldr	r3, [fp, #-12]
    1b94:	e50b3008 	str	r3, [fp, #-8]
    1b98:	ea000008 	b	1bc0 <memset+0x108>
    1b9c:	e51b3008 	ldr	r3, [fp, #-8]
    1ba0:	e55b200d 	ldrb	r2, [fp, #-13]
    1ba4:	e5c32000 	strb	r2, [r3]
    1ba8:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
    1bac:	e2433001 	sub	r3, r3, #1
    1bb0:	e50b3020 	str	r3, [fp, #-32]	@ 0xffffffe0
    1bb4:	e51b3008 	ldr	r3, [fp, #-8]
    1bb8:	e2833001 	add	r3, r3, #1
    1bbc:	e50b3008 	str	r3, [fp, #-8]
    1bc0:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
    1bc4:	e3530000 	cmp	r3, #0
    1bc8:	1afffff3 	bne	1b9c <memset+0xe4>
    1bcc:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
    1bd0:	e1a00003 	mov	r0, r3
    1bd4:	e28bd000 	add	sp, fp, #0
    1bd8:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
    1bdc:	e12fff1e 	bx	lr

00001be0 <strchr>:
    1be0:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
    1be4:	e28db000 	add	fp, sp, #0
    1be8:	e24dd00c 	sub	sp, sp, #12
    1bec:	e50b0008 	str	r0, [fp, #-8]
    1bf0:	e1a03001 	mov	r3, r1
    1bf4:	e54b3009 	strb	r3, [fp, #-9]
    1bf8:	ea000009 	b	1c24 <strchr+0x44>
    1bfc:	e51b3008 	ldr	r3, [fp, #-8]
    1c00:	e5d33000 	ldrb	r3, [r3]
    1c04:	e55b2009 	ldrb	r2, [fp, #-9]
    1c08:	e1520003 	cmp	r2, r3
    1c0c:	1a000001 	bne	1c18 <strchr+0x38>
    1c10:	e51b3008 	ldr	r3, [fp, #-8]
    1c14:	ea000007 	b	1c38 <strchr+0x58>
    1c18:	e51b3008 	ldr	r3, [fp, #-8]
    1c1c:	e2833001 	add	r3, r3, #1
    1c20:	e50b3008 	str	r3, [fp, #-8]
    1c24:	e51b3008 	ldr	r3, [fp, #-8]
    1c28:	e5d33000 	ldrb	r3, [r3]
    1c2c:	e3530000 	cmp	r3, #0
    1c30:	1afffff1 	bne	1bfc <strchr+0x1c>
    1c34:	e3a03000 	mov	r3, #0
    1c38:	e1a00003 	mov	r0, r3
    1c3c:	e28bd000 	add	sp, fp, #0
    1c40:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
    1c44:	e12fff1e 	bx	lr

00001c48 <gets>:
    1c48:	e92d4800 	push	{fp, lr}
    1c4c:	e28db004 	add	fp, sp, #4
    1c50:	e24dd018 	sub	sp, sp, #24
    1c54:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
    1c58:	e50b101c 	str	r1, [fp, #-28]	@ 0xffffffe4
    1c5c:	e3a03000 	mov	r3, #0
    1c60:	e50b3008 	str	r3, [fp, #-8]
    1c64:	ea000016 	b	1cc4 <gets+0x7c>
    1c68:	e24b300d 	sub	r3, fp, #13
    1c6c:	e3a02001 	mov	r2, #1
    1c70:	e1a01003 	mov	r1, r3
    1c74:	e3a00000 	mov	r0, #0
    1c78:	eb00009b 	bl	1eec <read>
    1c7c:	e50b000c 	str	r0, [fp, #-12]
    1c80:	e51b300c 	ldr	r3, [fp, #-12]
    1c84:	e3530000 	cmp	r3, #0
    1c88:	da000013 	ble	1cdc <gets+0x94>
    1c8c:	e51b3008 	ldr	r3, [fp, #-8]
    1c90:	e2832001 	add	r2, r3, #1
    1c94:	e50b2008 	str	r2, [fp, #-8]
    1c98:	e1a02003 	mov	r2, r3
    1c9c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
    1ca0:	e0833002 	add	r3, r3, r2
    1ca4:	e55b200d 	ldrb	r2, [fp, #-13]
    1ca8:	e5c32000 	strb	r2, [r3]
    1cac:	e55b300d 	ldrb	r3, [fp, #-13]
    1cb0:	e353000a 	cmp	r3, #10
    1cb4:	0a000009 	beq	1ce0 <gets+0x98>
    1cb8:	e55b300d 	ldrb	r3, [fp, #-13]
    1cbc:	e353000d 	cmp	r3, #13
    1cc0:	0a000006 	beq	1ce0 <gets+0x98>
    1cc4:	e51b3008 	ldr	r3, [fp, #-8]
    1cc8:	e2833001 	add	r3, r3, #1
    1ccc:	e51b201c 	ldr	r2, [fp, #-28]	@ 0xffffffe4
    1cd0:	e1520003 	cmp	r2, r3
    1cd4:	caffffe3 	bgt	1c68 <gets+0x20>
    1cd8:	ea000000 	b	1ce0 <gets+0x98>
    1cdc:	e1a00000 	nop			@ (mov r0, r0)
    1ce0:	e51b3008 	ldr	r3, [fp, #-8]
    1ce4:	e51b2018 	ldr	r2, [fp, #-24]	@ 0xffffffe8
    1ce8:	e0823003 	add	r3, r2, r3
    1cec:	e3a02000 	mov	r2, #0
    1cf0:	e5c32000 	strb	r2, [r3]
    1cf4:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
    1cf8:	e1a00003 	mov	r0, r3
    1cfc:	e24bd004 	sub	sp, fp, #4
    1d00:	e8bd8800 	pop	{fp, pc}

00001d04 <stat>:
    1d04:	e92d4800 	push	{fp, lr}
    1d08:	e28db004 	add	fp, sp, #4
    1d0c:	e24dd010 	sub	sp, sp, #16
    1d10:	e50b0010 	str	r0, [fp, #-16]
    1d14:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
    1d18:	e3a01000 	mov	r1, #0
    1d1c:	e51b0010 	ldr	r0, [fp, #-16]
    1d20:	eb00009e 	bl	1fa0 <open>
    1d24:	e50b0008 	str	r0, [fp, #-8]
    1d28:	e51b3008 	ldr	r3, [fp, #-8]
    1d2c:	e3530000 	cmp	r3, #0
    1d30:	aa000001 	bge	1d3c <stat+0x38>
    1d34:	e3e03000 	mvn	r3, #0
    1d38:	ea000006 	b	1d58 <stat+0x54>
    1d3c:	e51b1014 	ldr	r1, [fp, #-20]	@ 0xffffffec
    1d40:	e51b0008 	ldr	r0, [fp, #-8]
    1d44:	eb0000b0 	bl	200c <fstat>
    1d48:	e50b000c 	str	r0, [fp, #-12]
    1d4c:	e51b0008 	ldr	r0, [fp, #-8]
    1d50:	eb000077 	bl	1f34 <close>
    1d54:	e51b300c 	ldr	r3, [fp, #-12]
    1d58:	e1a00003 	mov	r0, r3
    1d5c:	e24bd004 	sub	sp, fp, #4
    1d60:	e8bd8800 	pop	{fp, pc}

00001d64 <atoi>:
    1d64:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
    1d68:	e28db000 	add	fp, sp, #0
    1d6c:	e24dd014 	sub	sp, sp, #20
    1d70:	e50b0010 	str	r0, [fp, #-16]
    1d74:	e3a03000 	mov	r3, #0
    1d78:	e50b3008 	str	r3, [fp, #-8]
    1d7c:	ea00000c 	b	1db4 <atoi+0x50>
    1d80:	e51b2008 	ldr	r2, [fp, #-8]
    1d84:	e1a03002 	mov	r3, r2
    1d88:	e1a03103 	lsl	r3, r3, #2
    1d8c:	e0833002 	add	r3, r3, r2
    1d90:	e1a03083 	lsl	r3, r3, #1
    1d94:	e1a01003 	mov	r1, r3
    1d98:	e51b3010 	ldr	r3, [fp, #-16]
    1d9c:	e2832001 	add	r2, r3, #1
    1da0:	e50b2010 	str	r2, [fp, #-16]
    1da4:	e5d33000 	ldrb	r3, [r3]
    1da8:	e0813003 	add	r3, r1, r3
    1dac:	e2433030 	sub	r3, r3, #48	@ 0x30
    1db0:	e50b3008 	str	r3, [fp, #-8]
    1db4:	e51b3010 	ldr	r3, [fp, #-16]
    1db8:	e5d33000 	ldrb	r3, [r3]
    1dbc:	e353002f 	cmp	r3, #47	@ 0x2f
    1dc0:	9a000003 	bls	1dd4 <atoi+0x70>
    1dc4:	e51b3010 	ldr	r3, [fp, #-16]
    1dc8:	e5d33000 	ldrb	r3, [r3]
    1dcc:	e3530039 	cmp	r3, #57	@ 0x39
    1dd0:	9affffea 	bls	1d80 <atoi+0x1c>
    1dd4:	e51b3008 	ldr	r3, [fp, #-8]
    1dd8:	e1a00003 	mov	r0, r3
    1ddc:	e28bd000 	add	sp, fp, #0
    1de0:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
    1de4:	e12fff1e 	bx	lr

00001de8 <memmove>:
    1de8:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
    1dec:	e28db000 	add	fp, sp, #0
    1df0:	e24dd01c 	sub	sp, sp, #28
    1df4:	e50b0010 	str	r0, [fp, #-16]
    1df8:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
    1dfc:	e50b2018 	str	r2, [fp, #-24]	@ 0xffffffe8
    1e00:	e51b3010 	ldr	r3, [fp, #-16]
    1e04:	e50b3008 	str	r3, [fp, #-8]
    1e08:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
    1e0c:	e50b300c 	str	r3, [fp, #-12]
    1e10:	ea000007 	b	1e34 <memmove+0x4c>
    1e14:	e51b200c 	ldr	r2, [fp, #-12]
    1e18:	e2823001 	add	r3, r2, #1
    1e1c:	e50b300c 	str	r3, [fp, #-12]
    1e20:	e51b3008 	ldr	r3, [fp, #-8]
    1e24:	e2831001 	add	r1, r3, #1
    1e28:	e50b1008 	str	r1, [fp, #-8]
    1e2c:	e5d22000 	ldrb	r2, [r2]
    1e30:	e5c32000 	strb	r2, [r3]
    1e34:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
    1e38:	e2432001 	sub	r2, r3, #1
    1e3c:	e50b2018 	str	r2, [fp, #-24]	@ 0xffffffe8
    1e40:	e3530000 	cmp	r3, #0
    1e44:	cafffff2 	bgt	1e14 <memmove+0x2c>
    1e48:	e51b3010 	ldr	r3, [fp, #-16]
    1e4c:	e1a00003 	mov	r0, r3
    1e50:	e28bd000 	add	sp, fp, #0
    1e54:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
    1e58:	e12fff1e 	bx	lr

00001e5c <fork>:
    1e5c:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
    1e60:	e1a04003 	mov	r4, r3
    1e64:	e1a03002 	mov	r3, r2
    1e68:	e1a02001 	mov	r2, r1
    1e6c:	e1a01000 	mov	r1, r0
    1e70:	e3a00001 	mov	r0, #1
    1e74:	ef000000 	svc	0x00000000
    1e78:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
    1e7c:	e12fff1e 	bx	lr

00001e80 <exit>:
    1e80:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
    1e84:	e1a04003 	mov	r4, r3
    1e88:	e1a03002 	mov	r3, r2
    1e8c:	e1a02001 	mov	r2, r1
    1e90:	e1a01000 	mov	r1, r0
    1e94:	e3a00002 	mov	r0, #2
    1e98:	ef000000 	svc	0x00000000
    1e9c:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
    1ea0:	e12fff1e 	bx	lr

00001ea4 <wait>:
    1ea4:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
    1ea8:	e1a04003 	mov	r4, r3
    1eac:	e1a03002 	mov	r3, r2
    1eb0:	e1a02001 	mov	r2, r1
    1eb4:	e1a01000 	mov	r1, r0
    1eb8:	e3a00003 	mov	r0, #3
    1ebc:	ef000000 	svc	0x00000000
    1ec0:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
    1ec4:	e12fff1e 	bx	lr

00001ec8 <pipe>:
    1ec8:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
    1ecc:	e1a04003 	mov	r4, r3
    1ed0:	e1a03002 	mov	r3, r2
    1ed4:	e1a02001 	mov	r2, r1
    1ed8:	e1a01000 	mov	r1, r0
    1edc:	e3a00004 	mov	r0, #4
    1ee0:	ef000000 	svc	0x00000000
    1ee4:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
    1ee8:	e12fff1e 	bx	lr

00001eec <read>:
    1eec:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
    1ef0:	e1a04003 	mov	r4, r3
    1ef4:	e1a03002 	mov	r3, r2
    1ef8:	e1a02001 	mov	r2, r1
    1efc:	e1a01000 	mov	r1, r0
    1f00:	e3a00005 	mov	r0, #5
    1f04:	ef000000 	svc	0x00000000
    1f08:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
    1f0c:	e12fff1e 	bx	lr

00001f10 <write>:
    1f10:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
    1f14:	e1a04003 	mov	r4, r3
    1f18:	e1a03002 	mov	r3, r2
    1f1c:	e1a02001 	mov	r2, r1
    1f20:	e1a01000 	mov	r1, r0
    1f24:	e3a00010 	mov	r0, #16
    1f28:	ef000000 	svc	0x00000000
    1f2c:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
    1f30:	e12fff1e 	bx	lr

00001f34 <close>:
    1f34:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
    1f38:	e1a04003 	mov	r4, r3
    1f3c:	e1a03002 	mov	r3, r2
    1f40:	e1a02001 	mov	r2, r1
    1f44:	e1a01000 	mov	r1, r0
    1f48:	e3a00015 	mov	r0, #21
    1f4c:	ef000000 	svc	0x00000000
    1f50:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
    1f54:	e12fff1e 	bx	lr

00001f58 <kill>:
    1f58:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
    1f5c:	e1a04003 	mov	r4, r3
    1f60:	e1a03002 	mov	r3, r2
    1f64:	e1a02001 	mov	r2, r1
    1f68:	e1a01000 	mov	r1, r0
    1f6c:	e3a00006 	mov	r0, #6
    1f70:	ef000000 	svc	0x00000000
    1f74:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
    1f78:	e12fff1e 	bx	lr

00001f7c <exec>:
    1f7c:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
    1f80:	e1a04003 	mov	r4, r3
    1f84:	e1a03002 	mov	r3, r2
    1f88:	e1a02001 	mov	r2, r1
    1f8c:	e1a01000 	mov	r1, r0
    1f90:	e3a00007 	mov	r0, #7
    1f94:	ef000000 	svc	0x00000000
    1f98:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
    1f9c:	e12fff1e 	bx	lr

00001fa0 <open>:
    1fa0:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
    1fa4:	e1a04003 	mov	r4, r3
    1fa8:	e1a03002 	mov	r3, r2
    1fac:	e1a02001 	mov	r2, r1
    1fb0:	e1a01000 	mov	r1, r0
    1fb4:	e3a0000f 	mov	r0, #15
    1fb8:	ef000000 	svc	0x00000000
    1fbc:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
    1fc0:	e12fff1e 	bx	lr

00001fc4 <mknod>:
    1fc4:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
    1fc8:	e1a04003 	mov	r4, r3
    1fcc:	e1a03002 	mov	r3, r2
    1fd0:	e1a02001 	mov	r2, r1
    1fd4:	e1a01000 	mov	r1, r0
    1fd8:	e3a00011 	mov	r0, #17
    1fdc:	ef000000 	svc	0x00000000
    1fe0:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
    1fe4:	e12fff1e 	bx	lr

00001fe8 <unlink>:
    1fe8:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
    1fec:	e1a04003 	mov	r4, r3
    1ff0:	e1a03002 	mov	r3, r2
    1ff4:	e1a02001 	mov	r2, r1
    1ff8:	e1a01000 	mov	r1, r0
    1ffc:	e3a00012 	mov	r0, #18
    2000:	ef000000 	svc	0x00000000
    2004:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
    2008:	e12fff1e 	bx	lr

0000200c <fstat>:
    200c:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
    2010:	e1a04003 	mov	r4, r3
    2014:	e1a03002 	mov	r3, r2
    2018:	e1a02001 	mov	r2, r1
    201c:	e1a01000 	mov	r1, r0
    2020:	e3a00008 	mov	r0, #8
    2024:	ef000000 	svc	0x00000000
    2028:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
    202c:	e12fff1e 	bx	lr

00002030 <link>:
    2030:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
    2034:	e1a04003 	mov	r4, r3
    2038:	e1a03002 	mov	r3, r2
    203c:	e1a02001 	mov	r2, r1
    2040:	e1a01000 	mov	r1, r0
    2044:	e3a00013 	mov	r0, #19
    2048:	ef000000 	svc	0x00000000
    204c:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
    2050:	e12fff1e 	bx	lr

00002054 <mkdir>:
    2054:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
    2058:	e1a04003 	mov	r4, r3
    205c:	e1a03002 	mov	r3, r2
    2060:	e1a02001 	mov	r2, r1
    2064:	e1a01000 	mov	r1, r0
    2068:	e3a00014 	mov	r0, #20
    206c:	ef000000 	svc	0x00000000
    2070:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
    2074:	e12fff1e 	bx	lr

00002078 <chdir>:
    2078:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
    207c:	e1a04003 	mov	r4, r3
    2080:	e1a03002 	mov	r3, r2
    2084:	e1a02001 	mov	r2, r1
    2088:	e1a01000 	mov	r1, r0
    208c:	e3a00009 	mov	r0, #9
    2090:	ef000000 	svc	0x00000000
    2094:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
    2098:	e12fff1e 	bx	lr

0000209c <dup>:
    209c:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
    20a0:	e1a04003 	mov	r4, r3
    20a4:	e1a03002 	mov	r3, r2
    20a8:	e1a02001 	mov	r2, r1
    20ac:	e1a01000 	mov	r1, r0
    20b0:	e3a0000a 	mov	r0, #10
    20b4:	ef000000 	svc	0x00000000
    20b8:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
    20bc:	e12fff1e 	bx	lr

000020c0 <getpid>:
    20c0:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
    20c4:	e1a04003 	mov	r4, r3
    20c8:	e1a03002 	mov	r3, r2
    20cc:	e1a02001 	mov	r2, r1
    20d0:	e1a01000 	mov	r1, r0
    20d4:	e3a0000b 	mov	r0, #11
    20d8:	ef000000 	svc	0x00000000
    20dc:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
    20e0:	e12fff1e 	bx	lr

000020e4 <sbrk>:
    20e4:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
    20e8:	e1a04003 	mov	r4, r3
    20ec:	e1a03002 	mov	r3, r2
    20f0:	e1a02001 	mov	r2, r1
    20f4:	e1a01000 	mov	r1, r0
    20f8:	e3a0000c 	mov	r0, #12
    20fc:	ef000000 	svc	0x00000000
    2100:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
    2104:	e12fff1e 	bx	lr

00002108 <sleep>:
    2108:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
    210c:	e1a04003 	mov	r4, r3
    2110:	e1a03002 	mov	r3, r2
    2114:	e1a02001 	mov	r2, r1
    2118:	e1a01000 	mov	r1, r0
    211c:	e3a0000d 	mov	r0, #13
    2120:	ef000000 	svc	0x00000000
    2124:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
    2128:	e12fff1e 	bx	lr

0000212c <uptime>:
    212c:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
    2130:	e1a04003 	mov	r4, r3
    2134:	e1a03002 	mov	r3, r2
    2138:	e1a02001 	mov	r2, r1
    213c:	e1a01000 	mov	r1, r0
    2140:	e3a0000e 	mov	r0, #14
    2144:	ef000000 	svc	0x00000000
    2148:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
    214c:	e12fff1e 	bx	lr

00002150 <disproc>:
    2150:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
    2154:	e1a04003 	mov	r4, r3
    2158:	e1a03002 	mov	r3, r2
    215c:	e1a02001 	mov	r2, r1
    2160:	e1a01000 	mov	r1, r0
    2164:	e3a00016 	mov	r0, #22
    2168:	ef000000 	svc	0x00000000
    216c:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
    2170:	e12fff1e 	bx	lr

00002174 <putc>:
    2174:	e92d4800 	push	{fp, lr}
    2178:	e28db004 	add	fp, sp, #4
    217c:	e24dd008 	sub	sp, sp, #8
    2180:	e50b0008 	str	r0, [fp, #-8]
    2184:	e1a03001 	mov	r3, r1
    2188:	e54b3009 	strb	r3, [fp, #-9]
    218c:	e24b3009 	sub	r3, fp, #9
    2190:	e3a02001 	mov	r2, #1
    2194:	e1a01003 	mov	r1, r3
    2198:	e51b0008 	ldr	r0, [fp, #-8]
    219c:	ebffff5b 	bl	1f10 <write>
    21a0:	e1a00000 	nop			@ (mov r0, r0)
    21a4:	e24bd004 	sub	sp, fp, #4
    21a8:	e8bd8800 	pop	{fp, pc}

000021ac <printint>:
    21ac:	e92d4800 	push	{fp, lr}
    21b0:	e28db004 	add	fp, sp, #4
    21b4:	e24dd030 	sub	sp, sp, #48	@ 0x30
    21b8:	e50b0028 	str	r0, [fp, #-40]	@ 0xffffffd8
    21bc:	e50b102c 	str	r1, [fp, #-44]	@ 0xffffffd4
    21c0:	e50b2030 	str	r2, [fp, #-48]	@ 0xffffffd0
    21c4:	e50b3034 	str	r3, [fp, #-52]	@ 0xffffffcc
    21c8:	e3a03000 	mov	r3, #0
    21cc:	e50b300c 	str	r3, [fp, #-12]
    21d0:	e51b3034 	ldr	r3, [fp, #-52]	@ 0xffffffcc
    21d4:	e3530000 	cmp	r3, #0
    21d8:	0a000008 	beq	2200 <printint+0x54>
    21dc:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
    21e0:	e3530000 	cmp	r3, #0
    21e4:	aa000005 	bge	2200 <printint+0x54>
    21e8:	e3a03001 	mov	r3, #1
    21ec:	e50b300c 	str	r3, [fp, #-12]
    21f0:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
    21f4:	e2633000 	rsb	r3, r3, #0
    21f8:	e50b3010 	str	r3, [fp, #-16]
    21fc:	ea000001 	b	2208 <printint+0x5c>
    2200:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
    2204:	e50b3010 	str	r3, [fp, #-16]
    2208:	e3a03000 	mov	r3, #0
    220c:	e50b3008 	str	r3, [fp, #-8]
    2210:	e51b2030 	ldr	r2, [fp, #-48]	@ 0xffffffd0
    2214:	e51b3010 	ldr	r3, [fp, #-16]
    2218:	e1a01002 	mov	r1, r2
    221c:	e1a00003 	mov	r0, r3
    2220:	eb0001d5 	bl	297c <__aeabi_uidivmod>
    2224:	e1a03001 	mov	r3, r1
    2228:	e1a01003 	mov	r1, r3
    222c:	e51b3008 	ldr	r3, [fp, #-8]
    2230:	e2832001 	add	r2, r3, #1
    2234:	e50b2008 	str	r2, [fp, #-8]
    2238:	e59f20a0 	ldr	r2, [pc, #160]	@ 22e0 <printint+0x134>
    223c:	e7d22001 	ldrb	r2, [r2, r1]
    2240:	e2433004 	sub	r3, r3, #4
    2244:	e083300b 	add	r3, r3, fp
    2248:	e543201c 	strb	r2, [r3, #-28]	@ 0xffffffe4
    224c:	e51b3030 	ldr	r3, [fp, #-48]	@ 0xffffffd0
    2250:	e1a01003 	mov	r1, r3
    2254:	e51b0010 	ldr	r0, [fp, #-16]
    2258:	eb00018a 	bl	2888 <__udivsi3>
    225c:	e1a03000 	mov	r3, r0
    2260:	e50b3010 	str	r3, [fp, #-16]
    2264:	e51b3010 	ldr	r3, [fp, #-16]
    2268:	e3530000 	cmp	r3, #0
    226c:	1affffe7 	bne	2210 <printint+0x64>
    2270:	e51b300c 	ldr	r3, [fp, #-12]
    2274:	e3530000 	cmp	r3, #0
    2278:	0a00000e 	beq	22b8 <printint+0x10c>
    227c:	e51b3008 	ldr	r3, [fp, #-8]
    2280:	e2832001 	add	r2, r3, #1
    2284:	e50b2008 	str	r2, [fp, #-8]
    2288:	e2433004 	sub	r3, r3, #4
    228c:	e083300b 	add	r3, r3, fp
    2290:	e3a0202d 	mov	r2, #45	@ 0x2d
    2294:	e543201c 	strb	r2, [r3, #-28]	@ 0xffffffe4
    2298:	ea000006 	b	22b8 <printint+0x10c>
    229c:	e24b2020 	sub	r2, fp, #32
    22a0:	e51b3008 	ldr	r3, [fp, #-8]
    22a4:	e0823003 	add	r3, r2, r3
    22a8:	e5d33000 	ldrb	r3, [r3]
    22ac:	e1a01003 	mov	r1, r3
    22b0:	e51b0028 	ldr	r0, [fp, #-40]	@ 0xffffffd8
    22b4:	ebffffae 	bl	2174 <putc>
    22b8:	e51b3008 	ldr	r3, [fp, #-8]
    22bc:	e2433001 	sub	r3, r3, #1
    22c0:	e50b3008 	str	r3, [fp, #-8]
    22c4:	e51b3008 	ldr	r3, [fp, #-8]
    22c8:	e3530000 	cmp	r3, #0
    22cc:	aafffff2 	bge	229c <printint+0xf0>
    22d0:	e1a00000 	nop			@ (mov r0, r0)
    22d4:	e1a00000 	nop			@ (mov r0, r0)
    22d8:	e24bd004 	sub	sp, fp, #4
    22dc:	e8bd8800 	pop	{fp, pc}
    22e0:	00002ac0 	.word	0x00002ac0

000022e4 <printf>:
    22e4:	e92d000e 	push	{r1, r2, r3}
    22e8:	e92d4800 	push	{fp, lr}
    22ec:	e28db004 	add	fp, sp, #4
    22f0:	e24dd024 	sub	sp, sp, #36	@ 0x24
    22f4:	e50b0024 	str	r0, [fp, #-36]	@ 0xffffffdc
    22f8:	e3a03000 	mov	r3, #0
    22fc:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
    2300:	e28b3008 	add	r3, fp, #8
    2304:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
    2308:	e3a03000 	mov	r3, #0
    230c:	e50b3010 	str	r3, [fp, #-16]
    2310:	ea000074 	b	24e8 <printf+0x204>
    2314:	e59b2004 	ldr	r2, [fp, #4]
    2318:	e51b3010 	ldr	r3, [fp, #-16]
    231c:	e0823003 	add	r3, r2, r3
    2320:	e5d33000 	ldrb	r3, [r3]
    2324:	e50b301c 	str	r3, [fp, #-28]	@ 0xffffffe4
    2328:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
    232c:	e3530000 	cmp	r3, #0
    2330:	1a00000b 	bne	2364 <printf+0x80>
    2334:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
    2338:	e3530025 	cmp	r3, #37	@ 0x25
    233c:	1a000002 	bne	234c <printf+0x68>
    2340:	e3a03025 	mov	r3, #37	@ 0x25
    2344:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
    2348:	ea000063 	b	24dc <printf+0x1f8>
    234c:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
    2350:	e6ef3073 	uxtb	r3, r3
    2354:	e1a01003 	mov	r1, r3
    2358:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
    235c:	ebffff84 	bl	2174 <putc>
    2360:	ea00005d 	b	24dc <printf+0x1f8>
    2364:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
    2368:	e3530025 	cmp	r3, #37	@ 0x25
    236c:	1a00005a 	bne	24dc <printf+0x1f8>
    2370:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
    2374:	e3530064 	cmp	r3, #100	@ 0x64
    2378:	1a00000a 	bne	23a8 <printf+0xc4>
    237c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
    2380:	e5933000 	ldr	r3, [r3]
    2384:	e1a01003 	mov	r1, r3
    2388:	e3a03001 	mov	r3, #1
    238c:	e3a0200a 	mov	r2, #10
    2390:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
    2394:	ebffff84 	bl	21ac <printint>
    2398:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
    239c:	e2833004 	add	r3, r3, #4
    23a0:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
    23a4:	ea00004a 	b	24d4 <printf+0x1f0>
    23a8:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
    23ac:	e3530078 	cmp	r3, #120	@ 0x78
    23b0:	0a000002 	beq	23c0 <printf+0xdc>
    23b4:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
    23b8:	e3530070 	cmp	r3, #112	@ 0x70
    23bc:	1a00000a 	bne	23ec <printf+0x108>
    23c0:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
    23c4:	e5933000 	ldr	r3, [r3]
    23c8:	e1a01003 	mov	r1, r3
    23cc:	e3a03000 	mov	r3, #0
    23d0:	e3a02010 	mov	r2, #16
    23d4:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
    23d8:	ebffff73 	bl	21ac <printint>
    23dc:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
    23e0:	e2833004 	add	r3, r3, #4
    23e4:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
    23e8:	ea000039 	b	24d4 <printf+0x1f0>
    23ec:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
    23f0:	e3530073 	cmp	r3, #115	@ 0x73
    23f4:	1a000018 	bne	245c <printf+0x178>
    23f8:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
    23fc:	e5933000 	ldr	r3, [r3]
    2400:	e50b300c 	str	r3, [fp, #-12]
    2404:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
    2408:	e2833004 	add	r3, r3, #4
    240c:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
    2410:	e51b300c 	ldr	r3, [fp, #-12]
    2414:	e3530000 	cmp	r3, #0
    2418:	1a00000a 	bne	2448 <printf+0x164>
    241c:	e59f30f4 	ldr	r3, [pc, #244]	@ 2518 <printf+0x234>
    2420:	e50b300c 	str	r3, [fp, #-12]
    2424:	ea000007 	b	2448 <printf+0x164>
    2428:	e51b300c 	ldr	r3, [fp, #-12]
    242c:	e5d33000 	ldrb	r3, [r3]
    2430:	e1a01003 	mov	r1, r3
    2434:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
    2438:	ebffff4d 	bl	2174 <putc>
    243c:	e51b300c 	ldr	r3, [fp, #-12]
    2440:	e2833001 	add	r3, r3, #1
    2444:	e50b300c 	str	r3, [fp, #-12]
    2448:	e51b300c 	ldr	r3, [fp, #-12]
    244c:	e5d33000 	ldrb	r3, [r3]
    2450:	e3530000 	cmp	r3, #0
    2454:	1afffff3 	bne	2428 <printf+0x144>
    2458:	ea00001d 	b	24d4 <printf+0x1f0>
    245c:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
    2460:	e3530063 	cmp	r3, #99	@ 0x63
    2464:	1a000009 	bne	2490 <printf+0x1ac>
    2468:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
    246c:	e5933000 	ldr	r3, [r3]
    2470:	e6ef3073 	uxtb	r3, r3
    2474:	e1a01003 	mov	r1, r3
    2478:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
    247c:	ebffff3c 	bl	2174 <putc>
    2480:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
    2484:	e2833004 	add	r3, r3, #4
    2488:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
    248c:	ea000010 	b	24d4 <printf+0x1f0>
    2490:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
    2494:	e3530025 	cmp	r3, #37	@ 0x25
    2498:	1a000005 	bne	24b4 <printf+0x1d0>
    249c:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
    24a0:	e6ef3073 	uxtb	r3, r3
    24a4:	e1a01003 	mov	r1, r3
    24a8:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
    24ac:	ebffff30 	bl	2174 <putc>
    24b0:	ea000007 	b	24d4 <printf+0x1f0>
    24b4:	e3a01025 	mov	r1, #37	@ 0x25
    24b8:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
    24bc:	ebffff2c 	bl	2174 <putc>
    24c0:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
    24c4:	e6ef3073 	uxtb	r3, r3
    24c8:	e1a01003 	mov	r1, r3
    24cc:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
    24d0:	ebffff27 	bl	2174 <putc>
    24d4:	e3a03000 	mov	r3, #0
    24d8:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
    24dc:	e51b3010 	ldr	r3, [fp, #-16]
    24e0:	e2833001 	add	r3, r3, #1
    24e4:	e50b3010 	str	r3, [fp, #-16]
    24e8:	e59b2004 	ldr	r2, [fp, #4]
    24ec:	e51b3010 	ldr	r3, [fp, #-16]
    24f0:	e0823003 	add	r3, r2, r3
    24f4:	e5d33000 	ldrb	r3, [r3]
    24f8:	e3530000 	cmp	r3, #0
    24fc:	1affff84 	bne	2314 <printf+0x30>
    2500:	e1a00000 	nop			@ (mov r0, r0)
    2504:	e1a00000 	nop			@ (mov r0, r0)
    2508:	e24bd004 	sub	sp, fp, #4
    250c:	e8bd4800 	pop	{fp, lr}
    2510:	e28dd00c 	add	sp, sp, #12
    2514:	e12fff1e 	bx	lr
    2518:	00002aa8 	.word	0x00002aa8

0000251c <free>:
    251c:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
    2520:	e28db000 	add	fp, sp, #0
    2524:	e24dd014 	sub	sp, sp, #20
    2528:	e50b0010 	str	r0, [fp, #-16]
    252c:	e51b3010 	ldr	r3, [fp, #-16]
    2530:	e2433008 	sub	r3, r3, #8
    2534:	e50b300c 	str	r3, [fp, #-12]
    2538:	e59f3154 	ldr	r3, [pc, #340]	@ 2694 <free+0x178>
    253c:	e5933000 	ldr	r3, [r3]
    2540:	e50b3008 	str	r3, [fp, #-8]
    2544:	ea000010 	b	258c <free+0x70>
    2548:	e51b3008 	ldr	r3, [fp, #-8]
    254c:	e5933000 	ldr	r3, [r3]
    2550:	e51b2008 	ldr	r2, [fp, #-8]
    2554:	e1520003 	cmp	r2, r3
    2558:	3a000008 	bcc	2580 <free+0x64>
    255c:	e51b200c 	ldr	r2, [fp, #-12]
    2560:	e51b3008 	ldr	r3, [fp, #-8]
    2564:	e1520003 	cmp	r2, r3
    2568:	8a000010 	bhi	25b0 <free+0x94>
    256c:	e51b3008 	ldr	r3, [fp, #-8]
    2570:	e5933000 	ldr	r3, [r3]
    2574:	e51b200c 	ldr	r2, [fp, #-12]
    2578:	e1520003 	cmp	r2, r3
    257c:	3a00000b 	bcc	25b0 <free+0x94>
    2580:	e51b3008 	ldr	r3, [fp, #-8]
    2584:	e5933000 	ldr	r3, [r3]
    2588:	e50b3008 	str	r3, [fp, #-8]
    258c:	e51b200c 	ldr	r2, [fp, #-12]
    2590:	e51b3008 	ldr	r3, [fp, #-8]
    2594:	e1520003 	cmp	r2, r3
    2598:	9affffea 	bls	2548 <free+0x2c>
    259c:	e51b3008 	ldr	r3, [fp, #-8]
    25a0:	e5933000 	ldr	r3, [r3]
    25a4:	e51b200c 	ldr	r2, [fp, #-12]
    25a8:	e1520003 	cmp	r2, r3
    25ac:	2affffe5 	bcs	2548 <free+0x2c>
    25b0:	e51b300c 	ldr	r3, [fp, #-12]
    25b4:	e5933004 	ldr	r3, [r3, #4]
    25b8:	e1a03183 	lsl	r3, r3, #3
    25bc:	e51b200c 	ldr	r2, [fp, #-12]
    25c0:	e0822003 	add	r2, r2, r3
    25c4:	e51b3008 	ldr	r3, [fp, #-8]
    25c8:	e5933000 	ldr	r3, [r3]
    25cc:	e1520003 	cmp	r2, r3
    25d0:	1a00000d 	bne	260c <free+0xf0>
    25d4:	e51b300c 	ldr	r3, [fp, #-12]
    25d8:	e5932004 	ldr	r2, [r3, #4]
    25dc:	e51b3008 	ldr	r3, [fp, #-8]
    25e0:	e5933000 	ldr	r3, [r3]
    25e4:	e5933004 	ldr	r3, [r3, #4]
    25e8:	e0822003 	add	r2, r2, r3
    25ec:	e51b300c 	ldr	r3, [fp, #-12]
    25f0:	e5832004 	str	r2, [r3, #4]
    25f4:	e51b3008 	ldr	r3, [fp, #-8]
    25f8:	e5933000 	ldr	r3, [r3]
    25fc:	e5932000 	ldr	r2, [r3]
    2600:	e51b300c 	ldr	r3, [fp, #-12]
    2604:	e5832000 	str	r2, [r3]
    2608:	ea000003 	b	261c <free+0x100>
    260c:	e51b3008 	ldr	r3, [fp, #-8]
    2610:	e5932000 	ldr	r2, [r3]
    2614:	e51b300c 	ldr	r3, [fp, #-12]
    2618:	e5832000 	str	r2, [r3]
    261c:	e51b3008 	ldr	r3, [fp, #-8]
    2620:	e5933004 	ldr	r3, [r3, #4]
    2624:	e1a03183 	lsl	r3, r3, #3
    2628:	e51b2008 	ldr	r2, [fp, #-8]
    262c:	e0823003 	add	r3, r2, r3
    2630:	e51b200c 	ldr	r2, [fp, #-12]
    2634:	e1520003 	cmp	r2, r3
    2638:	1a00000b 	bne	266c <free+0x150>
    263c:	e51b3008 	ldr	r3, [fp, #-8]
    2640:	e5932004 	ldr	r2, [r3, #4]
    2644:	e51b300c 	ldr	r3, [fp, #-12]
    2648:	e5933004 	ldr	r3, [r3, #4]
    264c:	e0822003 	add	r2, r2, r3
    2650:	e51b3008 	ldr	r3, [fp, #-8]
    2654:	e5832004 	str	r2, [r3, #4]
    2658:	e51b300c 	ldr	r3, [fp, #-12]
    265c:	e5932000 	ldr	r2, [r3]
    2660:	e51b3008 	ldr	r3, [fp, #-8]
    2664:	e5832000 	str	r2, [r3]
    2668:	ea000002 	b	2678 <free+0x15c>
    266c:	e51b3008 	ldr	r3, [fp, #-8]
    2670:	e51b200c 	ldr	r2, [fp, #-12]
    2674:	e5832000 	str	r2, [r3]
    2678:	e59f2014 	ldr	r2, [pc, #20]	@ 2694 <free+0x178>
    267c:	e51b3008 	ldr	r3, [fp, #-8]
    2680:	e5823000 	str	r3, [r2]
    2684:	e1a00000 	nop			@ (mov r0, r0)
    2688:	e28bd000 	add	sp, fp, #0
    268c:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
    2690:	e12fff1e 	bx	lr
    2694:	00002b50 	.word	0x00002b50

00002698 <morecore>:
    2698:	e92d4800 	push	{fp, lr}
    269c:	e28db004 	add	fp, sp, #4
    26a0:	e24dd010 	sub	sp, sp, #16
    26a4:	e50b0010 	str	r0, [fp, #-16]
    26a8:	e51b3010 	ldr	r3, [fp, #-16]
    26ac:	e3530a01 	cmp	r3, #4096	@ 0x1000
    26b0:	2a000001 	bcs	26bc <morecore+0x24>
    26b4:	e3a03a01 	mov	r3, #4096	@ 0x1000
    26b8:	e50b3010 	str	r3, [fp, #-16]
    26bc:	e51b3010 	ldr	r3, [fp, #-16]
    26c0:	e1a03183 	lsl	r3, r3, #3
    26c4:	e1a00003 	mov	r0, r3
    26c8:	ebfffe85 	bl	20e4 <sbrk>
    26cc:	e50b0008 	str	r0, [fp, #-8]
    26d0:	e51b3008 	ldr	r3, [fp, #-8]
    26d4:	e3730001 	cmn	r3, #1
    26d8:	1a000001 	bne	26e4 <morecore+0x4c>
    26dc:	e3a03000 	mov	r3, #0
    26e0:	ea00000a 	b	2710 <morecore+0x78>
    26e4:	e51b3008 	ldr	r3, [fp, #-8]
    26e8:	e50b300c 	str	r3, [fp, #-12]
    26ec:	e51b300c 	ldr	r3, [fp, #-12]
    26f0:	e51b2010 	ldr	r2, [fp, #-16]
    26f4:	e5832004 	str	r2, [r3, #4]
    26f8:	e51b300c 	ldr	r3, [fp, #-12]
    26fc:	e2833008 	add	r3, r3, #8
    2700:	e1a00003 	mov	r0, r3
    2704:	ebffff84 	bl	251c <free>
    2708:	e59f300c 	ldr	r3, [pc, #12]	@ 271c <morecore+0x84>
    270c:	e5933000 	ldr	r3, [r3]
    2710:	e1a00003 	mov	r0, r3
    2714:	e24bd004 	sub	sp, fp, #4
    2718:	e8bd8800 	pop	{fp, pc}
    271c:	00002b50 	.word	0x00002b50

00002720 <malloc>:
    2720:	e92d4800 	push	{fp, lr}
    2724:	e28db004 	add	fp, sp, #4
    2728:	e24dd018 	sub	sp, sp, #24
    272c:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
    2730:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
    2734:	e2833007 	add	r3, r3, #7
    2738:	e1a031a3 	lsr	r3, r3, #3
    273c:	e2833001 	add	r3, r3, #1
    2740:	e50b3010 	str	r3, [fp, #-16]
    2744:	e59f3134 	ldr	r3, [pc, #308]	@ 2880 <malloc+0x160>
    2748:	e5933000 	ldr	r3, [r3]
    274c:	e50b300c 	str	r3, [fp, #-12]
    2750:	e51b300c 	ldr	r3, [fp, #-12]
    2754:	e3530000 	cmp	r3, #0
    2758:	1a00000b 	bne	278c <malloc+0x6c>
    275c:	e59f3120 	ldr	r3, [pc, #288]	@ 2884 <malloc+0x164>
    2760:	e50b300c 	str	r3, [fp, #-12]
    2764:	e59f2114 	ldr	r2, [pc, #276]	@ 2880 <malloc+0x160>
    2768:	e51b300c 	ldr	r3, [fp, #-12]
    276c:	e5823000 	str	r3, [r2]
    2770:	e59f3108 	ldr	r3, [pc, #264]	@ 2880 <malloc+0x160>
    2774:	e5933000 	ldr	r3, [r3]
    2778:	e59f2104 	ldr	r2, [pc, #260]	@ 2884 <malloc+0x164>
    277c:	e5823000 	str	r3, [r2]
    2780:	e59f30fc 	ldr	r3, [pc, #252]	@ 2884 <malloc+0x164>
    2784:	e3a02000 	mov	r2, #0
    2788:	e5832004 	str	r2, [r3, #4]
    278c:	e51b300c 	ldr	r3, [fp, #-12]
    2790:	e5933000 	ldr	r3, [r3]
    2794:	e50b3008 	str	r3, [fp, #-8]
    2798:	e51b3008 	ldr	r3, [fp, #-8]
    279c:	e5933004 	ldr	r3, [r3, #4]
    27a0:	e51b2010 	ldr	r2, [fp, #-16]
    27a4:	e1520003 	cmp	r2, r3
    27a8:	8a00001e 	bhi	2828 <malloc+0x108>
    27ac:	e51b3008 	ldr	r3, [fp, #-8]
    27b0:	e5933004 	ldr	r3, [r3, #4]
    27b4:	e51b2010 	ldr	r2, [fp, #-16]
    27b8:	e1520003 	cmp	r2, r3
    27bc:	1a000004 	bne	27d4 <malloc+0xb4>
    27c0:	e51b3008 	ldr	r3, [fp, #-8]
    27c4:	e5932000 	ldr	r2, [r3]
    27c8:	e51b300c 	ldr	r3, [fp, #-12]
    27cc:	e5832000 	str	r2, [r3]
    27d0:	ea00000e 	b	2810 <malloc+0xf0>
    27d4:	e51b3008 	ldr	r3, [fp, #-8]
    27d8:	e5932004 	ldr	r2, [r3, #4]
    27dc:	e51b3010 	ldr	r3, [fp, #-16]
    27e0:	e0422003 	sub	r2, r2, r3
    27e4:	e51b3008 	ldr	r3, [fp, #-8]
    27e8:	e5832004 	str	r2, [r3, #4]
    27ec:	e51b3008 	ldr	r3, [fp, #-8]
    27f0:	e5933004 	ldr	r3, [r3, #4]
    27f4:	e1a03183 	lsl	r3, r3, #3
    27f8:	e51b2008 	ldr	r2, [fp, #-8]
    27fc:	e0823003 	add	r3, r2, r3
    2800:	e50b3008 	str	r3, [fp, #-8]
    2804:	e51b3008 	ldr	r3, [fp, #-8]
    2808:	e51b2010 	ldr	r2, [fp, #-16]
    280c:	e5832004 	str	r2, [r3, #4]
    2810:	e59f2068 	ldr	r2, [pc, #104]	@ 2880 <malloc+0x160>
    2814:	e51b300c 	ldr	r3, [fp, #-12]
    2818:	e5823000 	str	r3, [r2]
    281c:	e51b3008 	ldr	r3, [fp, #-8]
    2820:	e2833008 	add	r3, r3, #8
    2824:	ea000012 	b	2874 <malloc+0x154>
    2828:	e59f3050 	ldr	r3, [pc, #80]	@ 2880 <malloc+0x160>
    282c:	e5933000 	ldr	r3, [r3]
    2830:	e51b2008 	ldr	r2, [fp, #-8]
    2834:	e1520003 	cmp	r2, r3
    2838:	1a000007 	bne	285c <malloc+0x13c>
    283c:	e51b0010 	ldr	r0, [fp, #-16]
    2840:	ebffff94 	bl	2698 <morecore>
    2844:	e50b0008 	str	r0, [fp, #-8]
    2848:	e51b3008 	ldr	r3, [fp, #-8]
    284c:	e3530000 	cmp	r3, #0
    2850:	1a000001 	bne	285c <malloc+0x13c>
    2854:	e3a03000 	mov	r3, #0
    2858:	ea000005 	b	2874 <malloc+0x154>
    285c:	e51b3008 	ldr	r3, [fp, #-8]
    2860:	e50b300c 	str	r3, [fp, #-12]
    2864:	e51b3008 	ldr	r3, [fp, #-8]
    2868:	e5933000 	ldr	r3, [r3]
    286c:	e50b3008 	str	r3, [fp, #-8]
    2870:	eaffffc8 	b	2798 <malloc+0x78>
    2874:	e1a00003 	mov	r0, r3
    2878:	e24bd004 	sub	sp, fp, #4
    287c:	e8bd8800 	pop	{fp, pc}
    2880:	00002b50 	.word	0x00002b50
    2884:	00002b48 	.word	0x00002b48

00002888 <__udivsi3>:
    2888:	e2512001 	subs	r2, r1, #1
    288c:	012fff1e 	bxeq	lr
    2890:	3a000036 	bcc	2970 <__udivsi3+0xe8>
    2894:	e1500001 	cmp	r0, r1
    2898:	9a000022 	bls	2928 <__udivsi3+0xa0>
    289c:	e1110002 	tst	r1, r2
    28a0:	0a000023 	beq	2934 <__udivsi3+0xac>
    28a4:	e311020e 	tst	r1, #-536870912	@ 0xe0000000
    28a8:	01a01181 	lsleq	r1, r1, #3
    28ac:	03a03008 	moveq	r3, #8
    28b0:	13a03001 	movne	r3, #1
    28b4:	e3510201 	cmp	r1, #268435456	@ 0x10000000
    28b8:	31510000 	cmpcc	r1, r0
    28bc:	31a01201 	lslcc	r1, r1, #4
    28c0:	31a03203 	lslcc	r3, r3, #4
    28c4:	3afffffa 	bcc	28b4 <__udivsi3+0x2c>
    28c8:	e3510102 	cmp	r1, #-2147483648	@ 0x80000000
    28cc:	31510000 	cmpcc	r1, r0
    28d0:	31a01081 	lslcc	r1, r1, #1
    28d4:	31a03083 	lslcc	r3, r3, #1
    28d8:	3afffffa 	bcc	28c8 <__udivsi3+0x40>
    28dc:	e3a02000 	mov	r2, #0
    28e0:	e1500001 	cmp	r0, r1
    28e4:	20400001 	subcs	r0, r0, r1
    28e8:	21822003 	orrcs	r2, r2, r3
    28ec:	e15000a1 	cmp	r0, r1, lsr #1
    28f0:	204000a1 	subcs	r0, r0, r1, lsr #1
    28f4:	218220a3 	orrcs	r2, r2, r3, lsr #1
    28f8:	e1500121 	cmp	r0, r1, lsr #2
    28fc:	20400121 	subcs	r0, r0, r1, lsr #2
    2900:	21822123 	orrcs	r2, r2, r3, lsr #2
    2904:	e15001a1 	cmp	r0, r1, lsr #3
    2908:	204001a1 	subcs	r0, r0, r1, lsr #3
    290c:	218221a3 	orrcs	r2, r2, r3, lsr #3
    2910:	e3500000 	cmp	r0, #0
    2914:	11b03223 	lsrsne	r3, r3, #4
    2918:	11a01221 	lsrne	r1, r1, #4
    291c:	1affffef 	bne	28e0 <__udivsi3+0x58>
    2920:	e1a00002 	mov	r0, r2
    2924:	e12fff1e 	bx	lr
    2928:	03a00001 	moveq	r0, #1
    292c:	13a00000 	movne	r0, #0
    2930:	e12fff1e 	bx	lr
    2934:	e3510801 	cmp	r1, #65536	@ 0x10000
    2938:	21a01821 	lsrcs	r1, r1, #16
    293c:	23a02010 	movcs	r2, #16
    2940:	33a02000 	movcc	r2, #0
    2944:	e3510c01 	cmp	r1, #256	@ 0x100
    2948:	21a01421 	lsrcs	r1, r1, #8
    294c:	22822008 	addcs	r2, r2, #8
    2950:	e3510010 	cmp	r1, #16
    2954:	21a01221 	lsrcs	r1, r1, #4
    2958:	22822004 	addcs	r2, r2, #4
    295c:	e3510004 	cmp	r1, #4
    2960:	82822003 	addhi	r2, r2, #3
    2964:	908220a1 	addls	r2, r2, r1, lsr #1
    2968:	e1a00230 	lsr	r0, r0, r2
    296c:	e12fff1e 	bx	lr
    2970:	e3500000 	cmp	r0, #0
    2974:	13e00000 	mvnne	r0, #0
    2978:	ea000007 	b	299c <__aeabi_idiv0>

0000297c <__aeabi_uidivmod>:
    297c:	e3510000 	cmp	r1, #0
    2980:	0afffffa 	beq	2970 <__udivsi3+0xe8>
    2984:	e92d4003 	push	{r0, r1, lr}
    2988:	ebffffbe 	bl	2888 <__udivsi3>
    298c:	e8bd4006 	pop	{r1, r2, lr}
    2990:	e0030092 	mul	r3, r2, r0
    2994:	e0411003 	sub	r1, r1, r3
    2998:	e12fff1e 	bx	lr

0000299c <__aeabi_idiv0>:
    299c:	e12fff1e 	bx	lr
