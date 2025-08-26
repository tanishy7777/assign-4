
_sh:     file format elf32-littlearm


Disassembly of section .text:

00000000 <fmtname>:
       0:	e92d4810 	push	{r4, fp, lr}
       4:	e28db008 	add	fp, sp, #8
       8:	e24dd014 	sub	sp, sp, #20
       c:	e50b0018 	str	r0, [fp, #-24]	; 0xffffffe8
      10:	e51b0018 	ldr	r0, [fp, #-24]	; 0xffffffe8
      14:	eb00068f 	bl	1a58 <strlen>
      18:	e1a02000 	mov	r2, r0
      1c:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
      20:	e0833002 	add	r3, r3, r2
      24:	e50b3010 	str	r3, [fp, #-16]
      28:	ea000002 	b	38 <fmtname+0x38>
      2c:	e51b3010 	ldr	r3, [fp, #-16]
      30:	e2433001 	sub	r3, r3, #1
      34:	e50b3010 	str	r3, [fp, #-16]
      38:	e51b2010 	ldr	r2, [fp, #-16]
      3c:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
      40:	e1520003 	cmp	r2, r3
      44:	3a000003 	bcc	58 <fmtname+0x58>
      48:	e51b3010 	ldr	r3, [fp, #-16]
      4c:	e5d33000 	ldrb	r3, [r3]
      50:	e353002f 	cmp	r3, #47	; 0x2f
      54:	1afffff4 	bne	2c <fmtname+0x2c>
      58:	e51b3010 	ldr	r3, [fp, #-16]
      5c:	e2833001 	add	r3, r3, #1
      60:	e50b3010 	str	r3, [fp, #-16]
      64:	e51b0010 	ldr	r0, [fp, #-16]
      68:	eb00067a 	bl	1a58 <strlen>
      6c:	e1a03000 	mov	r3, r0
      70:	e353000d 	cmp	r3, #13
      74:	9a000001 	bls	80 <fmtname+0x80>
      78:	e51b3010 	ldr	r3, [fp, #-16]
      7c:	ea000014 	b	d4 <fmtname+0xd4>
      80:	e51b0010 	ldr	r0, [fp, #-16]
      84:	eb000673 	bl	1a58 <strlen>
      88:	e1a03000 	mov	r3, r0
      8c:	e1a02003 	mov	r2, r3
      90:	e51b1010 	ldr	r1, [fp, #-16]
      94:	e59f0044 	ldr	r0, [pc, #68]	; e0 <fmtname+0xe0>
      98:	eb00074e 	bl	1dd8 <memmove>
      9c:	e51b0010 	ldr	r0, [fp, #-16]
      a0:	eb00066c 	bl	1a58 <strlen>
      a4:	e1a03000 	mov	r3, r0
      a8:	e59f2030 	ldr	r2, [pc, #48]	; e0 <fmtname+0xe0>
      ac:	e0834002 	add	r4, r3, r2
      b0:	e51b0010 	ldr	r0, [fp, #-16]
      b4:	eb000667 	bl	1a58 <strlen>
      b8:	e1a03000 	mov	r3, r0
      bc:	e263300e 	rsb	r3, r3, #14
      c0:	e1a02003 	mov	r2, r3
      c4:	e3a01000 	mov	r1, #0
      c8:	e1a00004 	mov	r0, r4
      cc:	eb000676 	bl	1aac <memset>
      d0:	e59f3008 	ldr	r3, [pc, #8]	; e0 <fmtname+0xe0>
      d4:	e1a00003 	mov	r0, r3
      d8:	e24bd008 	sub	sp, fp, #8
      dc:	e8bd8810 	pop	{r4, fp, pc}
      e0:	00002ac4 	.word	0x00002ac4

000000e4 <getcompletions>:
      e4:	e92d4800 	push	{fp, lr}
      e8:	e28db004 	add	fp, sp, #4
      ec:	e24dd048 	sub	sp, sp, #72	; 0x48
      f0:	e50b0048 	str	r0, [fp, #-72]	; 0xffffffb8
      f4:	e50b104c 	str	r1, [fp, #-76]	; 0xffffffb4
      f8:	e51b0048 	ldr	r0, [fp, #-72]	; 0xffffffb8
      fc:	eb000655 	bl	1a58 <strlen>
     100:	e1a03000 	mov	r3, r0
     104:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
     108:	e59f3354 	ldr	r3, [pc, #852]	; 464 <getcompletions+0x380>
     10c:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
     110:	e51b304c 	ldr	r3, [fp, #-76]	; 0xffffffb4
     114:	e3a02000 	mov	r2, #0
     118:	e58323c0 	str	r2, [r3, #960]	; 0x3c0
     11c:	e3a01000 	mov	r1, #0
     120:	e51b0018 	ldr	r0, [fp, #-24]	; 0xffffffe8
     124:	eb000799 	bl	1f90 <open>
     128:	e50b001c 	str	r0, [fp, #-28]	; 0xffffffe4
     12c:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     130:	e3530000 	cmp	r3, #0
     134:	aa000001 	bge	140 <getcompletions+0x5c>
     138:	e3e03000 	mvn	r3, #0
     13c:	ea0000c5 	b	458 <getcompletions+0x374>
     140:	e24b3040 	sub	r3, fp, #64	; 0x40
     144:	e1a01003 	mov	r1, r3
     148:	e51b001c 	ldr	r0, [fp, #-28]	; 0xffffffe4
     14c:	eb0007aa 	bl	1ffc <fstat>
     150:	e1a03000 	mov	r3, r0
     154:	e3530000 	cmp	r3, #0
     158:	aa00006f 	bge	31c <getcompletions+0x238>
     15c:	e51b001c 	ldr	r0, [fp, #-28]	; 0xffffffe4
     160:	eb00076f 	bl	1f24 <close>
     164:	e3e03000 	mvn	r3, #0
     168:	ea0000ba 	b	458 <getcompletions+0x374>
     16c:	e15b32bc 	ldrh	r3, [fp, #-44]	; 0xffffffd4
     170:	e3530000 	cmp	r3, #0
     174:	0a000068 	beq	31c <getcompletions+0x238>
     178:	e55b302a 	ldrb	r3, [fp, #-42]	; 0xffffffd6
     17c:	e353002e 	cmp	r3, #46	; 0x2e
     180:	0a000065 	beq	31c <getcompletions+0x238>
     184:	e15b34f0 	ldrsh	r3, [fp, #-64]	; 0xffffffc0
     188:	e3530002 	cmp	r3, #2
     18c:	1a000000 	bne	194 <getcompletions+0xb0>
     190:	ea000061 	b	31c <getcompletions+0x238>
     194:	e3a03000 	mov	r3, #0
     198:	e50b3008 	str	r3, [fp, #-8]
     19c:	ea00000c 	b	1d4 <getcompletions+0xf0>
     1a0:	e24b202a 	sub	r2, fp, #42	; 0x2a
     1a4:	e51b3008 	ldr	r3, [fp, #-8]
     1a8:	e0823003 	add	r3, r2, r3
     1ac:	e5d32000 	ldrb	r2, [r3]
     1b0:	e51b3008 	ldr	r3, [fp, #-8]
     1b4:	e51b1048 	ldr	r1, [fp, #-72]	; 0xffffffb8
     1b8:	e0813003 	add	r3, r1, r3
     1bc:	e5d33000 	ldrb	r3, [r3]
     1c0:	e1520003 	cmp	r2, r3
     1c4:	1a00000a 	bne	1f4 <getcompletions+0x110>
     1c8:	e51b3008 	ldr	r3, [fp, #-8]
     1cc:	e2833001 	add	r3, r3, #1
     1d0:	e50b3008 	str	r3, [fp, #-8]
     1d4:	e51b2008 	ldr	r2, [fp, #-8]
     1d8:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
     1dc:	e1520003 	cmp	r2, r3
     1e0:	aa000004 	bge	1f8 <getcompletions+0x114>
     1e4:	e51b3008 	ldr	r3, [fp, #-8]
     1e8:	e353000d 	cmp	r3, #13
     1ec:	daffffeb 	ble	1a0 <getcompletions+0xbc>
     1f0:	ea000000 	b	1f8 <getcompletions+0x114>
     1f4:	e1a00000 	nop			; (mov r0, r0)
     1f8:	e51b2008 	ldr	r2, [fp, #-8]
     1fc:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
     200:	e1520003 	cmp	r2, r3
     204:	1a000044 	bne	31c <getcompletions+0x238>
     208:	e51b304c 	ldr	r3, [fp, #-76]	; 0xffffffb4
     20c:	e59323c0 	ldr	r2, [r3, #960]	; 0x3c0
     210:	e1a03002 	mov	r3, r2
     214:	e1a03203 	lsl	r3, r3, #4
     218:	e0433002 	sub	r3, r3, r2
     21c:	e51b204c 	ldr	r2, [fp, #-76]	; 0xffffffb4
     220:	e0820003 	add	r0, r2, r3
     224:	e24b302c 	sub	r3, fp, #44	; 0x2c
     228:	e2833002 	add	r3, r3, #2
     22c:	e3a0200e 	mov	r2, #14
     230:	e1a01003 	mov	r1, r3
     234:	eb0006e7 	bl	1dd8 <memmove>
     238:	e51b304c 	ldr	r3, [fp, #-76]	; 0xffffffb4
     23c:	e59323c0 	ldr	r2, [r3, #960]	; 0x3c0
     240:	e51b104c 	ldr	r1, [fp, #-76]	; 0xffffffb4
     244:	e1a03002 	mov	r3, r2
     248:	e1a03203 	lsl	r3, r3, #4
     24c:	e0433002 	sub	r3, r3, r2
     250:	e0813003 	add	r3, r1, r3
     254:	e283300e 	add	r3, r3, #14
     258:	e3a02000 	mov	r2, #0
     25c:	e5c32000 	strb	r2, [r3]
     260:	e51b304c 	ldr	r3, [fp, #-76]	; 0xffffffb4
     264:	e59323c0 	ldr	r2, [r3, #960]	; 0x3c0
     268:	e1a03002 	mov	r3, r2
     26c:	e1a03203 	lsl	r3, r3, #4
     270:	e0433002 	sub	r3, r3, r2
     274:	e51b204c 	ldr	r2, [fp, #-76]	; 0xffffffb4
     278:	e0823003 	add	r3, r2, r3
     27c:	e1a00003 	mov	r0, r3
     280:	eb0005f4 	bl	1a58 <strlen>
     284:	e1a03000 	mov	r3, r0
     288:	e2433001 	sub	r3, r3, #1
     28c:	e50b3008 	str	r3, [fp, #-8]
     290:	ea00000d 	b	2cc <getcompletions+0x1e8>
     294:	e51b304c 	ldr	r3, [fp, #-76]	; 0xffffffb4
     298:	e59323c0 	ldr	r2, [r3, #960]	; 0x3c0
     29c:	e51b104c 	ldr	r1, [fp, #-76]	; 0xffffffb4
     2a0:	e1a03002 	mov	r3, r2
     2a4:	e1a03203 	lsl	r3, r3, #4
     2a8:	e0433002 	sub	r3, r3, r2
     2ac:	e0812003 	add	r2, r1, r3
     2b0:	e51b3008 	ldr	r3, [fp, #-8]
     2b4:	e0823003 	add	r3, r2, r3
     2b8:	e3a02000 	mov	r2, #0
     2bc:	e5c32000 	strb	r2, [r3]
     2c0:	e51b3008 	ldr	r3, [fp, #-8]
     2c4:	e2433001 	sub	r3, r3, #1
     2c8:	e50b3008 	str	r3, [fp, #-8]
     2cc:	e51b3008 	ldr	r3, [fp, #-8]
     2d0:	e3530000 	cmp	r3, #0
     2d4:	ba00000b 	blt	308 <getcompletions+0x224>
     2d8:	e51b304c 	ldr	r3, [fp, #-76]	; 0xffffffb4
     2dc:	e59323c0 	ldr	r2, [r3, #960]	; 0x3c0
     2e0:	e51b104c 	ldr	r1, [fp, #-76]	; 0xffffffb4
     2e4:	e1a03002 	mov	r3, r2
     2e8:	e1a03203 	lsl	r3, r3, #4
     2ec:	e0433002 	sub	r3, r3, r2
     2f0:	e0812003 	add	r2, r1, r3
     2f4:	e51b3008 	ldr	r3, [fp, #-8]
     2f8:	e0823003 	add	r3, r2, r3
     2fc:	e5d33000 	ldrb	r3, [r3]
     300:	e3530020 	cmp	r3, #32
     304:	0affffe2 	beq	294 <getcompletions+0x1b0>
     308:	e51b304c 	ldr	r3, [fp, #-76]	; 0xffffffb4
     30c:	e59333c0 	ldr	r3, [r3, #960]	; 0x3c0
     310:	e2832001 	add	r2, r3, #1
     314:	e51b304c 	ldr	r3, [fp, #-76]	; 0xffffffb4
     318:	e58323c0 	str	r2, [r3, #960]	; 0x3c0
     31c:	e24b302c 	sub	r3, fp, #44	; 0x2c
     320:	e3a02010 	mov	r2, #16
     324:	e1a01003 	mov	r1, r3
     328:	e51b001c 	ldr	r0, [fp, #-28]	; 0xffffffe4
     32c:	eb0006ea 	bl	1edc <read>
     330:	e1a03000 	mov	r3, r0
     334:	e3530010 	cmp	r3, #16
     338:	1a000003 	bne	34c <getcompletions+0x268>
     33c:	e51b304c 	ldr	r3, [fp, #-76]	; 0xffffffb4
     340:	e59333c0 	ldr	r3, [r3, #960]	; 0x3c0
     344:	e353003f 	cmp	r3, #63	; 0x3f
     348:	daffff87 	ble	16c <getcompletions+0x88>
     34c:	e51b001c 	ldr	r0, [fp, #-28]	; 0xffffffe4
     350:	eb0006f3 	bl	1f24 <close>
     354:	e51b304c 	ldr	r3, [fp, #-76]	; 0xffffffb4
     358:	e59333c0 	ldr	r3, [r3, #960]	; 0x3c0
     35c:	e3530001 	cmp	r3, #1
     360:	da00002f 	ble	424 <getcompletions+0x340>
     364:	e51b304c 	ldr	r3, [fp, #-76]	; 0xffffffb4
     368:	e1a00003 	mov	r0, r3
     36c:	eb0005b9 	bl	1a58 <strlen>
     370:	e1a03000 	mov	r3, r0
     374:	e1a02003 	mov	r2, r3
     378:	e51b304c 	ldr	r3, [fp, #-76]	; 0xffffffb4
     37c:	e58323c4 	str	r2, [r3, #964]	; 0x3c4
     380:	e3a03001 	mov	r3, #1
     384:	e50b300c 	str	r3, [fp, #-12]
     388:	ea00001f 	b	40c <getcompletions+0x328>
     38c:	e3a03000 	mov	r3, #0
     390:	e50b3010 	str	r3, [fp, #-16]
     394:	ea000002 	b	3a4 <getcompletions+0x2c0>
     398:	e51b3010 	ldr	r3, [fp, #-16]
     39c:	e2833001 	add	r3, r3, #1
     3a0:	e50b3010 	str	r3, [fp, #-16]
     3a4:	e51b304c 	ldr	r3, [fp, #-76]	; 0xffffffb4
     3a8:	e59333c4 	ldr	r3, [r3, #964]	; 0x3c4
     3ac:	e51b2010 	ldr	r2, [fp, #-16]
     3b0:	e1520003 	cmp	r2, r3
     3b4:	aa00000e 	bge	3f4 <getcompletions+0x310>
     3b8:	e51b204c 	ldr	r2, [fp, #-76]	; 0xffffffb4
     3bc:	e51b3010 	ldr	r3, [fp, #-16]
     3c0:	e0823003 	add	r3, r2, r3
     3c4:	e5d31000 	ldrb	r1, [r3]
     3c8:	e51b004c 	ldr	r0, [fp, #-76]	; 0xffffffb4
     3cc:	e51b200c 	ldr	r2, [fp, #-12]
     3d0:	e1a03002 	mov	r3, r2
     3d4:	e1a03203 	lsl	r3, r3, #4
     3d8:	e0433002 	sub	r3, r3, r2
     3dc:	e0802003 	add	r2, r0, r3
     3e0:	e51b3010 	ldr	r3, [fp, #-16]
     3e4:	e0823003 	add	r3, r2, r3
     3e8:	e5d33000 	ldrb	r3, [r3]
     3ec:	e1510003 	cmp	r1, r3
     3f0:	0affffe8 	beq	398 <getcompletions+0x2b4>
     3f4:	e51b304c 	ldr	r3, [fp, #-76]	; 0xffffffb4
     3f8:	e51b2010 	ldr	r2, [fp, #-16]
     3fc:	e58323c4 	str	r2, [r3, #964]	; 0x3c4
     400:	e51b300c 	ldr	r3, [fp, #-12]
     404:	e2833001 	add	r3, r3, #1
     408:	e50b300c 	str	r3, [fp, #-12]
     40c:	e51b304c 	ldr	r3, [fp, #-76]	; 0xffffffb4
     410:	e59333c0 	ldr	r3, [r3, #960]	; 0x3c0
     414:	e51b200c 	ldr	r2, [fp, #-12]
     418:	e1520003 	cmp	r2, r3
     41c:	baffffda 	blt	38c <getcompletions+0x2a8>
     420:	ea00000a 	b	450 <getcompletions+0x36c>
     424:	e51b304c 	ldr	r3, [fp, #-76]	; 0xffffffb4
     428:	e59333c0 	ldr	r3, [r3, #960]	; 0x3c0
     42c:	e3530001 	cmp	r3, #1
     430:	1a000006 	bne	450 <getcompletions+0x36c>
     434:	e51b304c 	ldr	r3, [fp, #-76]	; 0xffffffb4
     438:	e1a00003 	mov	r0, r3
     43c:	eb000585 	bl	1a58 <strlen>
     440:	e1a03000 	mov	r3, r0
     444:	e1a02003 	mov	r2, r3
     448:	e51b304c 	ldr	r3, [fp, #-76]	; 0xffffffb4
     44c:	e58323c4 	str	r2, [r3, #964]	; 0x3c4
     450:	e51b304c 	ldr	r3, [fp, #-76]	; 0xffffffb4
     454:	e59333c0 	ldr	r3, [r3, #960]	; 0x3c0
     458:	e1a00003 	mov	r0, r3
     45c:	e24bd004 	sub	sp, fp, #4
     460:	e8bd8800 	pop	{fp, pc}
     464:	00002990 	.word	0x00002990

00000468 <handle_completion>:
     468:	e92d4800 	push	{fp, lr}
     46c:	e28db004 	add	fp, sp, #4
     470:	e24ddb01 	sub	sp, sp, #1024	; 0x400
     474:	e24dd008 	sub	sp, sp, #8
     478:	e50b0400 	str	r0, [fp, #-1024]	; 0xfffffc00
     47c:	e50b1404 	str	r1, [fp, #-1028]	; 0xfffffbfc
     480:	e50b2408 	str	r2, [fp, #-1032]	; 0xfffffbf8
     484:	e51b3404 	ldr	r3, [fp, #-1028]	; 0xfffffbfc
     488:	e5933000 	ldr	r3, [r3]
     48c:	e50b3008 	str	r3, [fp, #-8]
     490:	ea000002 	b	4a0 <handle_completion+0x38>
     494:	e51b3008 	ldr	r3, [fp, #-8]
     498:	e2433001 	sub	r3, r3, #1
     49c:	e50b3008 	str	r3, [fp, #-8]
     4a0:	e51b3008 	ldr	r3, [fp, #-8]
     4a4:	e3530000 	cmp	r3, #0
     4a8:	da000006 	ble	4c8 <handle_completion+0x60>
     4ac:	e51b3008 	ldr	r3, [fp, #-8]
     4b0:	e2433001 	sub	r3, r3, #1
     4b4:	e51b2400 	ldr	r2, [fp, #-1024]	; 0xfffffc00
     4b8:	e0823003 	add	r3, r2, r3
     4bc:	e5d33000 	ldrb	r3, [r3]
     4c0:	e3530020 	cmp	r3, #32
     4c4:	1afffff2 	bne	494 <handle_completion+0x2c>
     4c8:	e51b3404 	ldr	r3, [fp, #-1028]	; 0xfffffbfc
     4cc:	e5932000 	ldr	r2, [r3]
     4d0:	e51b3008 	ldr	r3, [fp, #-8]
     4d4:	e0423003 	sub	r3, r2, r3
     4d8:	e50b300c 	str	r3, [fp, #-12]
     4dc:	e51b300c 	ldr	r3, [fp, #-12]
     4e0:	e353000e 	cmp	r3, #14
     4e4:	da000001 	ble	4f0 <handle_completion+0x88>
     4e8:	e3a0300e 	mov	r3, #14
     4ec:	e50b300c 	str	r3, [fp, #-12]
     4f0:	e24b3fff 	sub	r3, fp, #1020	; 0x3fc
     4f4:	e3a0200f 	mov	r2, #15
     4f8:	e3a01000 	mov	r1, #0
     4fc:	e1a00003 	mov	r0, r3
     500:	eb000569 	bl	1aac <memset>
     504:	e51b3008 	ldr	r3, [fp, #-8]
     508:	e51b2400 	ldr	r2, [fp, #-1024]	; 0xfffffc00
     50c:	e0821003 	add	r1, r2, r3
     510:	e24b3fff 	sub	r3, fp, #1020	; 0x3fc
     514:	e51b200c 	ldr	r2, [fp, #-12]
     518:	e1a00003 	mov	r0, r3
     51c:	eb00062d 	bl	1dd8 <memmove>
     520:	e24b2ffb 	sub	r2, fp, #1004	; 0x3ec
     524:	e24b3fff 	sub	r3, fp, #1020	; 0x3fc
     528:	e1a01002 	mov	r1, r2
     52c:	e1a00003 	mov	r0, r3
     530:	ebfffeeb 	bl	e4 <getcompletions>
     534:	e1a03000 	mov	r3, r0
     538:	e3530000 	cmp	r3, #0
     53c:	ca000001 	bgt	548 <handle_completion+0xe0>
     540:	e3a03000 	mov	r3, #0
     544:	ea000081 	b	750 <handle_completion+0x2e8>
     548:	e51b302c 	ldr	r3, [fp, #-44]	; 0xffffffd4
     54c:	e3530000 	cmp	r3, #0
     550:	1a000001 	bne	55c <handle_completion+0xf4>
     554:	e3a03000 	mov	r3, #0
     558:	ea00007c 	b	750 <handle_completion+0x2e8>
     55c:	e51b302c 	ldr	r3, [fp, #-44]	; 0xffffffd4
     560:	e3530001 	cmp	r3, #1
     564:	1a00003c 	bne	65c <handle_completion+0x1f4>
     568:	e24b3ffb 	sub	r3, fp, #1004	; 0x3ec
     56c:	e1a00003 	mov	r0, r3
     570:	eb000538 	bl	1a58 <strlen>
     574:	e1a03000 	mov	r3, r0
     578:	e50b301c 	str	r3, [fp, #-28]	; 0xffffffe4
     57c:	e51b201c 	ldr	r2, [fp, #-28]	; 0xffffffe4
     580:	e51b300c 	ldr	r3, [fp, #-12]
     584:	e0423003 	sub	r3, r2, r3
     588:	e50b3020 	str	r3, [fp, #-32]	; 0xffffffe0
     58c:	e51b3404 	ldr	r3, [fp, #-1028]	; 0xfffffbfc
     590:	e5932000 	ldr	r2, [r3]
     594:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
     598:	e0822003 	add	r2, r2, r3
     59c:	e51b3408 	ldr	r3, [fp, #-1032]	; 0xfffffbf8
     5a0:	e2433001 	sub	r3, r3, #1
     5a4:	e1520003 	cmp	r2, r3
     5a8:	aa000067 	bge	74c <handle_completion+0x2e4>
     5ac:	e3a03000 	mov	r3, #0
     5b0:	e50b3010 	str	r3, [fp, #-16]
     5b4:	ea000015 	b	610 <handle_completion+0x1a8>
     5b8:	e51b200c 	ldr	r2, [fp, #-12]
     5bc:	e51b3010 	ldr	r3, [fp, #-16]
     5c0:	e0823003 	add	r3, r2, r3
     5c4:	e2433004 	sub	r3, r3, #4
     5c8:	e083300b 	add	r3, r3, fp
     5cc:	e55333e8 	ldrb	r3, [r3, #-1000]	; 0xfffffc18
     5d0:	e54b3021 	strb	r3, [fp, #-33]	; 0xffffffdf
     5d4:	e51b3404 	ldr	r3, [fp, #-1028]	; 0xfffffbfc
     5d8:	e5933000 	ldr	r3, [r3]
     5dc:	e1a02003 	mov	r2, r3
     5e0:	e51b3400 	ldr	r3, [fp, #-1024]	; 0xfffffc00
     5e4:	e0833002 	add	r3, r3, r2
     5e8:	e55b2021 	ldrb	r2, [fp, #-33]	; 0xffffffdf
     5ec:	e5c32000 	strb	r2, [r3]
     5f0:	e51b3404 	ldr	r3, [fp, #-1028]	; 0xfffffbfc
     5f4:	e5933000 	ldr	r3, [r3]
     5f8:	e2832001 	add	r2, r3, #1
     5fc:	e51b3404 	ldr	r3, [fp, #-1028]	; 0xfffffbfc
     600:	e5832000 	str	r2, [r3]
     604:	e51b3010 	ldr	r3, [fp, #-16]
     608:	e2833001 	add	r3, r3, #1
     60c:	e50b3010 	str	r3, [fp, #-16]
     610:	e51b2010 	ldr	r2, [fp, #-16]
     614:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
     618:	e1520003 	cmp	r2, r3
     61c:	baffffe5 	blt	5b8 <handle_completion+0x150>
     620:	e51b3404 	ldr	r3, [fp, #-1028]	; 0xfffffbfc
     624:	e5933000 	ldr	r3, [r3]
     628:	e1a02003 	mov	r2, r3
     62c:	e51b3400 	ldr	r3, [fp, #-1024]	; 0xfffffc00
     630:	e0833002 	add	r3, r3, r2
     634:	e3a02000 	mov	r2, #0
     638:	e5c32000 	strb	r2, [r3]
     63c:	e51b2400 	ldr	r2, [fp, #-1024]	; 0xfffffc00
     640:	e59f1114 	ldr	r1, [pc, #276]	; 75c <handle_completion+0x2f4>
     644:	e3a00002 	mov	r0, #2
     648:	eb000721 	bl	22d4 <printf>
     64c:	e59f110c 	ldr	r1, [pc, #268]	; 760 <handle_completion+0x2f8>
     650:	e3a00002 	mov	r0, #2
     654:	eb00071e 	bl	22d4 <printf>
     658:	ea00003b 	b	74c <handle_completion+0x2e4>
     65c:	e59f1100 	ldr	r1, [pc, #256]	; 764 <handle_completion+0x2fc>
     660:	e3a00002 	mov	r0, #2
     664:	eb00071a 	bl	22d4 <printf>
     668:	e3a03000 	mov	r3, #0
     66c:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
     670:	ea000014 	b	6c8 <handle_completion+0x260>
     674:	e24b1ffb 	sub	r1, fp, #1004	; 0x3ec
     678:	e51b2014 	ldr	r2, [fp, #-20]	; 0xffffffec
     67c:	e1a03002 	mov	r3, r2
     680:	e1a03203 	lsl	r3, r3, #4
     684:	e0433002 	sub	r3, r3, r2
     688:	e0813003 	add	r3, r1, r3
     68c:	e1a02003 	mov	r2, r3
     690:	e59f10d0 	ldr	r1, [pc, #208]	; 768 <handle_completion+0x300>
     694:	e3a00002 	mov	r0, #2
     698:	eb00070d 	bl	22d4 <printf>
     69c:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
     6a0:	e2833001 	add	r3, r3, #1
     6a4:	e2033003 	and	r3, r3, #3
     6a8:	e3530000 	cmp	r3, #0
     6ac:	1a000002 	bne	6bc <handle_completion+0x254>
     6b0:	e59f10ac 	ldr	r1, [pc, #172]	; 764 <handle_completion+0x2fc>
     6b4:	e3a00002 	mov	r0, #2
     6b8:	eb000705 	bl	22d4 <printf>
     6bc:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
     6c0:	e2833001 	add	r3, r3, #1
     6c4:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
     6c8:	e51b302c 	ldr	r3, [fp, #-44]	; 0xffffffd4
     6cc:	e51b2014 	ldr	r2, [fp, #-20]	; 0xffffffec
     6d0:	e1520003 	cmp	r2, r3
     6d4:	baffffe6 	blt	674 <handle_completion+0x20c>
     6d8:	e51b302c 	ldr	r3, [fp, #-44]	; 0xffffffd4
     6dc:	e2033003 	and	r3, r3, #3
     6e0:	e3530000 	cmp	r3, #0
     6e4:	0a000002 	beq	6f4 <handle_completion+0x28c>
     6e8:	e59f1074 	ldr	r1, [pc, #116]	; 764 <handle_completion+0x2fc>
     6ec:	e3a00002 	mov	r0, #2
     6f0:	eb0006f7 	bl	22d4 <printf>
     6f4:	e59f1070 	ldr	r1, [pc, #112]	; 76c <handle_completion+0x304>
     6f8:	e3a00002 	mov	r0, #2
     6fc:	eb0006f4 	bl	22d4 <printf>
     700:	e3a03000 	mov	r3, #0
     704:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
     708:	ea000009 	b	734 <handle_completion+0x2cc>
     70c:	e51b2400 	ldr	r2, [fp, #-1024]	; 0xfffffc00
     710:	e59f1044 	ldr	r1, [pc, #68]	; 75c <handle_completion+0x2f4>
     714:	e3a00002 	mov	r0, #2
     718:	eb0006ed 	bl	22d4 <printf>
     71c:	e59f103c 	ldr	r1, [pc, #60]	; 760 <handle_completion+0x2f8>
     720:	e3a00002 	mov	r0, #2
     724:	eb0006ea 	bl	22d4 <printf>
     728:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     72c:	e2833001 	add	r3, r3, #1
     730:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
     734:	e51b0400 	ldr	r0, [fp, #-1024]	; 0xfffffc00
     738:	eb0004c6 	bl	1a58 <strlen>
     73c:	e1a02000 	mov	r2, r0
     740:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     744:	e1520003 	cmp	r2, r3
     748:	8affffef 	bhi	70c <handle_completion+0x2a4>
     74c:	e3a03001 	mov	r3, #1
     750:	e1a00003 	mov	r0, r3
     754:	e24bd004 	sub	sp, fp, #4
     758:	e8bd8800 	pop	{fp, pc}
     75c:	00002994 	.word	0x00002994
     760:	0000299c 	.word	0x0000299c
     764:	000029a0 	.word	0x000029a0
     768:	000029a4 	.word	0x000029a4
     76c:	000029ac 	.word	0x000029ac

00000770 <getcmd>:
     770:	e92d4800 	push	{fp, lr}
     774:	e28db004 	add	fp, sp, #4
     778:	e24dd018 	sub	sp, sp, #24
     77c:	e50b0018 	str	r0, [fp, #-24]	; 0xffffffe8
     780:	e50b101c 	str	r1, [fp, #-28]	; 0xffffffe4
     784:	e3a03000 	mov	r3, #0
     788:	e50b300c 	str	r3, [fp, #-12]
     78c:	e59f11e0 	ldr	r1, [pc, #480]	; 974 <getcmd+0x204>
     790:	e3a00002 	mov	r0, #2
     794:	eb0006ce 	bl	22d4 <printf>
     798:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     79c:	e1a02003 	mov	r2, r3
     7a0:	e3a01000 	mov	r1, #0
     7a4:	e51b0018 	ldr	r0, [fp, #-24]	; 0xffffffe8
     7a8:	eb0004bf 	bl	1aac <memset>
     7ac:	e24b300d 	sub	r3, fp, #13
     7b0:	e3a02001 	mov	r2, #1
     7b4:	e1a01003 	mov	r1, r3
     7b8:	e3a00000 	mov	r0, #0
     7bc:	eb0005c6 	bl	1edc <read>
     7c0:	e1a03000 	mov	r3, r0
     7c4:	e3530001 	cmp	r3, #1
     7c8:	0a000001 	beq	7d4 <getcmd+0x64>
     7cc:	e3e03000 	mvn	r3, #0
     7d0:	ea000064 	b	968 <getcmd+0x1f8>
     7d4:	e55b300d 	ldrb	r3, [fp, #-13]
     7d8:	e3530009 	cmp	r3, #9
     7dc:	1a000005 	bne	7f8 <getcmd+0x88>
     7e0:	e24b300c 	sub	r3, fp, #12
     7e4:	e51b201c 	ldr	r2, [fp, #-28]	; 0xffffffe4
     7e8:	e1a01003 	mov	r1, r3
     7ec:	e51b0018 	ldr	r0, [fp, #-24]	; 0xffffffe8
     7f0:	ebffff1c 	bl	468 <handle_completion>
     7f4:	ea00005a 	b	964 <getcmd+0x1f4>
     7f8:	e55b300d 	ldrb	r3, [fp, #-13]
     7fc:	e353000a 	cmp	r3, #10
     800:	0a000002 	beq	810 <getcmd+0xa0>
     804:	e55b300d 	ldrb	r3, [fp, #-13]
     808:	e353000d 	cmp	r3, #13
     80c:	1a000010 	bne	854 <getcmd+0xe4>
     810:	e51b300c 	ldr	r3, [fp, #-12]
     814:	e1a02003 	mov	r2, r3
     818:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     81c:	e0833002 	add	r3, r3, r2
     820:	e3a0200a 	mov	r2, #10
     824:	e5c32000 	strb	r2, [r3]
     828:	e51b300c 	ldr	r3, [fp, #-12]
     82c:	e2833001 	add	r3, r3, #1
     830:	e51b2018 	ldr	r2, [fp, #-24]	; 0xffffffe8
     834:	e0823003 	add	r3, r2, r3
     838:	e3a02000 	mov	r2, #0
     83c:	e5c32000 	strb	r2, [r3]
     840:	e59f1130 	ldr	r1, [pc, #304]	; 978 <getcmd+0x208>
     844:	e3a00002 	mov	r0, #2
     848:	eb0006a1 	bl	22d4 <printf>
     84c:	e3a03000 	mov	r3, #0
     850:	ea000044 	b	968 <getcmd+0x1f8>
     854:	e55b300d 	ldrb	r3, [fp, #-13]
     858:	e3530008 	cmp	r3, #8
     85c:	0a000002 	beq	86c <getcmd+0xfc>
     860:	e55b300d 	ldrb	r3, [fp, #-13]
     864:	e353007f 	cmp	r3, #127	; 0x7f
     868:	1a000024 	bne	900 <getcmd+0x190>
     86c:	e51b300c 	ldr	r3, [fp, #-12]
     870:	e3530000 	cmp	r3, #0
     874:	da000039 	ble	960 <getcmd+0x1f0>
     878:	e51b300c 	ldr	r3, [fp, #-12]
     87c:	e2433001 	sub	r3, r3, #1
     880:	e50b300c 	str	r3, [fp, #-12]
     884:	e51b300c 	ldr	r3, [fp, #-12]
     888:	e1a02003 	mov	r2, r3
     88c:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     890:	e0833002 	add	r3, r3, r2
     894:	e3a02000 	mov	r2, #0
     898:	e5c32000 	strb	r2, [r3]
     89c:	e59f10d8 	ldr	r1, [pc, #216]	; 97c <getcmd+0x20c>
     8a0:	e3a00002 	mov	r0, #2
     8a4:	eb00068a 	bl	22d4 <printf>
     8a8:	e3a03000 	mov	r3, #0
     8ac:	e50b3008 	str	r3, [fp, #-8]
     8b0:	ea00000a 	b	8e0 <getcmd+0x170>
     8b4:	e51b3008 	ldr	r3, [fp, #-8]
     8b8:	e51b2018 	ldr	r2, [fp, #-24]	; 0xffffffe8
     8bc:	e0823003 	add	r3, r2, r3
     8c0:	e5d33000 	ldrb	r3, [r3]
     8c4:	e1a02003 	mov	r2, r3
     8c8:	e59f10b0 	ldr	r1, [pc, #176]	; 980 <getcmd+0x210>
     8cc:	e3a00002 	mov	r0, #2
     8d0:	eb00067f 	bl	22d4 <printf>
     8d4:	e51b3008 	ldr	r3, [fp, #-8]
     8d8:	e2833001 	add	r3, r3, #1
     8dc:	e50b3008 	str	r3, [fp, #-8]
     8e0:	e51b300c 	ldr	r3, [fp, #-12]
     8e4:	e51b2008 	ldr	r2, [fp, #-8]
     8e8:	e1520003 	cmp	r2, r3
     8ec:	bafffff0 	blt	8b4 <getcmd+0x144>
     8f0:	e59f108c 	ldr	r1, [pc, #140]	; 984 <getcmd+0x214>
     8f4:	e3a00002 	mov	r0, #2
     8f8:	eb000675 	bl	22d4 <printf>
     8fc:	ea000017 	b	960 <getcmd+0x1f0>
     900:	e55b300d 	ldrb	r3, [fp, #-13]
     904:	e353001f 	cmp	r3, #31
     908:	9affffa7 	bls	7ac <getcmd+0x3c>
     90c:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     910:	e2432002 	sub	r2, r3, #2
     914:	e51b300c 	ldr	r3, [fp, #-12]
     918:	e1520003 	cmp	r2, r3
     91c:	daffffa2 	ble	7ac <getcmd+0x3c>
     920:	e51b300c 	ldr	r3, [fp, #-12]
     924:	e1a02003 	mov	r2, r3
     928:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     92c:	e0833002 	add	r3, r3, r2
     930:	e55b200d 	ldrb	r2, [fp, #-13]
     934:	e5c32000 	strb	r2, [r3]
     938:	e51b300c 	ldr	r3, [fp, #-12]
     93c:	e2833001 	add	r3, r3, #1
     940:	e51b2018 	ldr	r2, [fp, #-24]	; 0xffffffe8
     944:	e0823003 	add	r3, r2, r3
     948:	e3a02000 	mov	r2, #0
     94c:	e5c32000 	strb	r2, [r3]
     950:	e51b300c 	ldr	r3, [fp, #-12]
     954:	e2833001 	add	r3, r3, #1
     958:	e50b300c 	str	r3, [fp, #-12]
     95c:	eaffff92 	b	7ac <getcmd+0x3c>
     960:	e1a00000 	nop			; (mov r0, r0)
     964:	eaffff90 	b	7ac <getcmd+0x3c>
     968:	e1a00003 	mov	r0, r3
     96c:	e24bd004 	sub	sp, fp, #4
     970:	e8bd8800 	pop	{fp, pc}
     974:	000029ac 	.word	0x000029ac
     978:	000029a0 	.word	0x000029a0
     97c:	000029b0 	.word	0x000029b0
     980:	000029b4 	.word	0x000029b4
     984:	000029b8 	.word	0x000029b8

00000988 <runcmd>:
     988:	e92d4800 	push	{fp, lr}
     98c:	e28db004 	add	fp, sp, #4
     990:	e24dd028 	sub	sp, sp, #40	; 0x28
     994:	e50b0028 	str	r0, [fp, #-40]	; 0xffffffd8
     998:	e51b3028 	ldr	r3, [fp, #-40]	; 0xffffffd8
     99c:	e3530000 	cmp	r3, #0
     9a0:	1a000000 	bne	9a8 <runcmd+0x20>
     9a4:	eb000531 	bl	1e70 <exit>
     9a8:	e51b3028 	ldr	r3, [fp, #-40]	; 0xffffffd8
     9ac:	e5933000 	ldr	r3, [r3]
     9b0:	e2433001 	sub	r3, r3, #1
     9b4:	e3530004 	cmp	r3, #4
     9b8:	979ff103 	ldrls	pc, [pc, r3, lsl #2]
     9bc:	ea000004 	b	9d4 <runcmd+0x4c>
     9c0:	000009dc 	.word	0x000009dc
     9c4:	00000a30 	.word	0x00000a30
     9c8:	00000ad8 	.word	0x00000ad8
     9cc:	00000a9c 	.word	0x00000a9c
     9d0:	00000bbc 	.word	0x00000bbc
     9d4:	e59f0210 	ldr	r0, [pc, #528]	; bec <runcmd+0x264>
     9d8:	eb0000cd 	bl	d14 <panic>
     9dc:	e51b3028 	ldr	r3, [fp, #-40]	; 0xffffffd8
     9e0:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
     9e4:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     9e8:	e5933004 	ldr	r3, [r3, #4]
     9ec:	e3530000 	cmp	r3, #0
     9f0:	1a000000 	bne	9f8 <runcmd+0x70>
     9f4:	eb00051d 	bl	1e70 <exit>
     9f8:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     9fc:	e5932004 	ldr	r2, [r3, #4]
     a00:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     a04:	e2833004 	add	r3, r3, #4
     a08:	e1a01003 	mov	r1, r3
     a0c:	e1a00002 	mov	r0, r2
     a10:	eb000555 	bl	1f6c <exec>
     a14:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     a18:	e5933004 	ldr	r3, [r3, #4]
     a1c:	e1a02003 	mov	r2, r3
     a20:	e59f11c8 	ldr	r1, [pc, #456]	; bf0 <runcmd+0x268>
     a24:	e3a00002 	mov	r0, #2
     a28:	eb000629 	bl	22d4 <printf>
     a2c:	ea00006d 	b	be8 <runcmd+0x260>
     a30:	e51b3028 	ldr	r3, [fp, #-40]	; 0xffffffd8
     a34:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
     a38:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
     a3c:	e5933014 	ldr	r3, [r3, #20]
     a40:	e1a00003 	mov	r0, r3
     a44:	eb000536 	bl	1f24 <close>
     a48:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
     a4c:	e5932008 	ldr	r2, [r3, #8]
     a50:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
     a54:	e5933010 	ldr	r3, [r3, #16]
     a58:	e1a01003 	mov	r1, r3
     a5c:	e1a00002 	mov	r0, r2
     a60:	eb00054a 	bl	1f90 <open>
     a64:	e1a03000 	mov	r3, r0
     a68:	e3530000 	cmp	r3, #0
     a6c:	aa000006 	bge	a8c <runcmd+0x104>
     a70:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
     a74:	e5933008 	ldr	r3, [r3, #8]
     a78:	e1a02003 	mov	r2, r3
     a7c:	e59f1170 	ldr	r1, [pc, #368]	; bf4 <runcmd+0x26c>
     a80:	e3a00002 	mov	r0, #2
     a84:	eb000612 	bl	22d4 <printf>
     a88:	eb0004f8 	bl	1e70 <exit>
     a8c:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
     a90:	e5933004 	ldr	r3, [r3, #4]
     a94:	e1a00003 	mov	r0, r3
     a98:	ebffffba 	bl	988 <runcmd>
     a9c:	e51b3028 	ldr	r3, [fp, #-40]	; 0xffffffd8
     aa0:	e50b300c 	str	r3, [fp, #-12]
     aa4:	eb0000a4 	bl	d3c <fork1>
     aa8:	e1a03000 	mov	r3, r0
     aac:	e3530000 	cmp	r3, #0
     ab0:	1a000003 	bne	ac4 <runcmd+0x13c>
     ab4:	e51b300c 	ldr	r3, [fp, #-12]
     ab8:	e5933004 	ldr	r3, [r3, #4]
     abc:	e1a00003 	mov	r0, r3
     ac0:	ebffffb0 	bl	988 <runcmd>
     ac4:	eb0004f2 	bl	1e94 <wait>
     ac8:	e51b300c 	ldr	r3, [fp, #-12]
     acc:	e5933008 	ldr	r3, [r3, #8]
     ad0:	e1a00003 	mov	r0, r3
     ad4:	ebffffab 	bl	988 <runcmd>
     ad8:	e51b3028 	ldr	r3, [fp, #-40]	; 0xffffffd8
     adc:	e50b3010 	str	r3, [fp, #-16]
     ae0:	e24b3020 	sub	r3, fp, #32
     ae4:	e1a00003 	mov	r0, r3
     ae8:	eb0004f2 	bl	1eb8 <pipe>
     aec:	e1a03000 	mov	r3, r0
     af0:	e3530000 	cmp	r3, #0
     af4:	aa000001 	bge	b00 <runcmd+0x178>
     af8:	e59f00f8 	ldr	r0, [pc, #248]	; bf8 <runcmd+0x270>
     afc:	eb000084 	bl	d14 <panic>
     b00:	eb00008d 	bl	d3c <fork1>
     b04:	e1a03000 	mov	r3, r0
     b08:	e3530000 	cmp	r3, #0
     b0c:	1a00000e 	bne	b4c <runcmd+0x1c4>
     b10:	e3a00001 	mov	r0, #1
     b14:	eb000502 	bl	1f24 <close>
     b18:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     b1c:	e1a00003 	mov	r0, r3
     b20:	eb000559 	bl	208c <dup>
     b24:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
     b28:	e1a00003 	mov	r0, r3
     b2c:	eb0004fc 	bl	1f24 <close>
     b30:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     b34:	e1a00003 	mov	r0, r3
     b38:	eb0004f9 	bl	1f24 <close>
     b3c:	e51b3010 	ldr	r3, [fp, #-16]
     b40:	e5933004 	ldr	r3, [r3, #4]
     b44:	e1a00003 	mov	r0, r3
     b48:	ebffff8e 	bl	988 <runcmd>
     b4c:	eb00007a 	bl	d3c <fork1>
     b50:	e1a03000 	mov	r3, r0
     b54:	e3530000 	cmp	r3, #0
     b58:	1a00000e 	bne	b98 <runcmd+0x210>
     b5c:	e3a00000 	mov	r0, #0
     b60:	eb0004ef 	bl	1f24 <close>
     b64:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
     b68:	e1a00003 	mov	r0, r3
     b6c:	eb000546 	bl	208c <dup>
     b70:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
     b74:	e1a00003 	mov	r0, r3
     b78:	eb0004e9 	bl	1f24 <close>
     b7c:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     b80:	e1a00003 	mov	r0, r3
     b84:	eb0004e6 	bl	1f24 <close>
     b88:	e51b3010 	ldr	r3, [fp, #-16]
     b8c:	e5933008 	ldr	r3, [r3, #8]
     b90:	e1a00003 	mov	r0, r3
     b94:	ebffff7b 	bl	988 <runcmd>
     b98:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
     b9c:	e1a00003 	mov	r0, r3
     ba0:	eb0004df 	bl	1f24 <close>
     ba4:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
     ba8:	e1a00003 	mov	r0, r3
     bac:	eb0004dc 	bl	1f24 <close>
     bb0:	eb0004b7 	bl	1e94 <wait>
     bb4:	eb0004b6 	bl	1e94 <wait>
     bb8:	ea00000a 	b	be8 <runcmd+0x260>
     bbc:	e51b3028 	ldr	r3, [fp, #-40]	; 0xffffffd8
     bc0:	e50b3008 	str	r3, [fp, #-8]
     bc4:	eb00005c 	bl	d3c <fork1>
     bc8:	e1a03000 	mov	r3, r0
     bcc:	e3530000 	cmp	r3, #0
     bd0:	1a000003 	bne	be4 <runcmd+0x25c>
     bd4:	e51b3008 	ldr	r3, [fp, #-8]
     bd8:	e5933004 	ldr	r3, [r3, #4]
     bdc:	e1a00003 	mov	r0, r3
     be0:	ebffff68 	bl	988 <runcmd>
     be4:	e1a00000 	nop			; (mov r0, r0)
     be8:	eb0004a0 	bl	1e70 <exit>
     bec:	000029bc 	.word	0x000029bc
     bf0:	000029c4 	.word	0x000029c4
     bf4:	000029d4 	.word	0x000029d4
     bf8:	000029e4 	.word	0x000029e4

00000bfc <main>:
     bfc:	e92d4800 	push	{fp, lr}
     c00:	e28db004 	add	fp, sp, #4
     c04:	e24dd008 	sub	sp, sp, #8
     c08:	ea000005 	b	c24 <main+0x28>
     c0c:	e51b3008 	ldr	r3, [fp, #-8]
     c10:	e3530002 	cmp	r3, #2
     c14:	da000002 	ble	c24 <main+0x28>
     c18:	e51b0008 	ldr	r0, [fp, #-8]
     c1c:	eb0004c0 	bl	1f24 <close>
     c20:	ea000006 	b	c40 <main+0x44>
     c24:	e3a01002 	mov	r1, #2
     c28:	e59f00d4 	ldr	r0, [pc, #212]	; d04 <main+0x108>
     c2c:	eb0004d7 	bl	1f90 <open>
     c30:	e50b0008 	str	r0, [fp, #-8]
     c34:	e51b3008 	ldr	r3, [fp, #-8]
     c38:	e3530000 	cmp	r3, #0
     c3c:	aafffff2 	bge	c0c <main+0x10>
     c40:	ea000028 	b	ce8 <main+0xec>
     c44:	e59f30bc 	ldr	r3, [pc, #188]	; d08 <main+0x10c>
     c48:	e5d33000 	ldrb	r3, [r3]
     c4c:	e3530063 	cmp	r3, #99	; 0x63
     c50:	1a00001a 	bne	cc0 <main+0xc4>
     c54:	e59f30ac 	ldr	r3, [pc, #172]	; d08 <main+0x10c>
     c58:	e5d33001 	ldrb	r3, [r3, #1]
     c5c:	e3530064 	cmp	r3, #100	; 0x64
     c60:	1a000016 	bne	cc0 <main+0xc4>
     c64:	e59f309c 	ldr	r3, [pc, #156]	; d08 <main+0x10c>
     c68:	e5d33002 	ldrb	r3, [r3, #2]
     c6c:	e3530020 	cmp	r3, #32
     c70:	1a000012 	bne	cc0 <main+0xc4>
     c74:	e59f008c 	ldr	r0, [pc, #140]	; d08 <main+0x10c>
     c78:	eb000376 	bl	1a58 <strlen>
     c7c:	e1a03000 	mov	r3, r0
     c80:	e2433001 	sub	r3, r3, #1
     c84:	e59f207c 	ldr	r2, [pc, #124]	; d08 <main+0x10c>
     c88:	e3a01000 	mov	r1, #0
     c8c:	e7c21003 	strb	r1, [r2, r3]
     c90:	e59f3074 	ldr	r3, [pc, #116]	; d0c <main+0x110>
     c94:	e1a00003 	mov	r0, r3
     c98:	eb0004f2 	bl	2068 <chdir>
     c9c:	e1a03000 	mov	r3, r0
     ca0:	e3530000 	cmp	r3, #0
     ca4:	aa00000f 	bge	ce8 <main+0xec>
     ca8:	e59f305c 	ldr	r3, [pc, #92]	; d0c <main+0x110>
     cac:	e1a02003 	mov	r2, r3
     cb0:	e59f1058 	ldr	r1, [pc, #88]	; d10 <main+0x114>
     cb4:	e3a00002 	mov	r0, #2
     cb8:	eb000585 	bl	22d4 <printf>
     cbc:	ea000009 	b	ce8 <main+0xec>
     cc0:	eb00001d 	bl	d3c <fork1>
     cc4:	e1a03000 	mov	r3, r0
     cc8:	e3530000 	cmp	r3, #0
     ccc:	1a000004 	bne	ce4 <main+0xe8>
     cd0:	e59f0030 	ldr	r0, [pc, #48]	; d08 <main+0x10c>
     cd4:	eb000170 	bl	129c <parsecmd>
     cd8:	e1a03000 	mov	r3, r0
     cdc:	e1a00003 	mov	r0, r3
     ce0:	ebffff28 	bl	988 <runcmd>
     ce4:	eb00046a 	bl	1e94 <wait>
     ce8:	e3a01064 	mov	r1, #100	; 0x64
     cec:	e59f0014 	ldr	r0, [pc, #20]	; d08 <main+0x10c>
     cf0:	ebfffe9e 	bl	770 <getcmd>
     cf4:	e1a03000 	mov	r3, r0
     cf8:	e3530000 	cmp	r3, #0
     cfc:	aaffffd0 	bge	c44 <main+0x48>
     d00:	eb00045a 	bl	1e70 <exit>
     d04:	000029ec 	.word	0x000029ec
     d08:	00002ad4 	.word	0x00002ad4
     d0c:	00002ad7 	.word	0x00002ad7
     d10:	000029f4 	.word	0x000029f4

00000d14 <panic>:
     d14:	e92d4800 	push	{fp, lr}
     d18:	e28db004 	add	fp, sp, #4
     d1c:	e24dd008 	sub	sp, sp, #8
     d20:	e50b0008 	str	r0, [fp, #-8]
     d24:	e51b2008 	ldr	r2, [fp, #-8]
     d28:	e59f1008 	ldr	r1, [pc, #8]	; d38 <panic+0x24>
     d2c:	e3a00002 	mov	r0, #2
     d30:	eb000567 	bl	22d4 <printf>
     d34:	eb00044d 	bl	1e70 <exit>
     d38:	00002a04 	.word	0x00002a04

00000d3c <fork1>:
     d3c:	e92d4800 	push	{fp, lr}
     d40:	e28db004 	add	fp, sp, #4
     d44:	e24dd008 	sub	sp, sp, #8
     d48:	eb00043f 	bl	1e4c <fork>
     d4c:	e50b0008 	str	r0, [fp, #-8]
     d50:	e51b3008 	ldr	r3, [fp, #-8]
     d54:	e3730001 	cmn	r3, #1
     d58:	1a000001 	bne	d64 <fork1+0x28>
     d5c:	e59f0010 	ldr	r0, [pc, #16]	; d74 <fork1+0x38>
     d60:	ebffffeb 	bl	d14 <panic>
     d64:	e51b3008 	ldr	r3, [fp, #-8]
     d68:	e1a00003 	mov	r0, r3
     d6c:	e24bd004 	sub	sp, fp, #4
     d70:	e8bd8800 	pop	{fp, pc}
     d74:	00002a08 	.word	0x00002a08

00000d78 <execcmd>:
     d78:	e92d4800 	push	{fp, lr}
     d7c:	e28db004 	add	fp, sp, #4
     d80:	e24dd008 	sub	sp, sp, #8
     d84:	e3a00054 	mov	r0, #84	; 0x54
     d88:	eb000660 	bl	2710 <malloc>
     d8c:	e50b0008 	str	r0, [fp, #-8]
     d90:	e3a02054 	mov	r2, #84	; 0x54
     d94:	e3a01000 	mov	r1, #0
     d98:	e51b0008 	ldr	r0, [fp, #-8]
     d9c:	eb000342 	bl	1aac <memset>
     da0:	e51b3008 	ldr	r3, [fp, #-8]
     da4:	e3a02001 	mov	r2, #1
     da8:	e5832000 	str	r2, [r3]
     dac:	e51b3008 	ldr	r3, [fp, #-8]
     db0:	e1a00003 	mov	r0, r3
     db4:	e24bd004 	sub	sp, fp, #4
     db8:	e8bd8800 	pop	{fp, pc}

00000dbc <redircmd>:
     dbc:	e92d4800 	push	{fp, lr}
     dc0:	e28db004 	add	fp, sp, #4
     dc4:	e24dd018 	sub	sp, sp, #24
     dc8:	e50b0010 	str	r0, [fp, #-16]
     dcc:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
     dd0:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
     dd4:	e50b301c 	str	r3, [fp, #-28]	; 0xffffffe4
     dd8:	e3a00018 	mov	r0, #24
     ddc:	eb00064b 	bl	2710 <malloc>
     de0:	e50b0008 	str	r0, [fp, #-8]
     de4:	e3a02018 	mov	r2, #24
     de8:	e3a01000 	mov	r1, #0
     dec:	e51b0008 	ldr	r0, [fp, #-8]
     df0:	eb00032d 	bl	1aac <memset>
     df4:	e51b3008 	ldr	r3, [fp, #-8]
     df8:	e3a02002 	mov	r2, #2
     dfc:	e5832000 	str	r2, [r3]
     e00:	e51b3008 	ldr	r3, [fp, #-8]
     e04:	e51b2010 	ldr	r2, [fp, #-16]
     e08:	e5832004 	str	r2, [r3, #4]
     e0c:	e51b3008 	ldr	r3, [fp, #-8]
     e10:	e51b2014 	ldr	r2, [fp, #-20]	; 0xffffffec
     e14:	e5832008 	str	r2, [r3, #8]
     e18:	e51b3008 	ldr	r3, [fp, #-8]
     e1c:	e51b2018 	ldr	r2, [fp, #-24]	; 0xffffffe8
     e20:	e583200c 	str	r2, [r3, #12]
     e24:	e51b3008 	ldr	r3, [fp, #-8]
     e28:	e51b201c 	ldr	r2, [fp, #-28]	; 0xffffffe4
     e2c:	e5832010 	str	r2, [r3, #16]
     e30:	e51b3008 	ldr	r3, [fp, #-8]
     e34:	e59b2004 	ldr	r2, [fp, #4]
     e38:	e5832014 	str	r2, [r3, #20]
     e3c:	e51b3008 	ldr	r3, [fp, #-8]
     e40:	e1a00003 	mov	r0, r3
     e44:	e24bd004 	sub	sp, fp, #4
     e48:	e8bd8800 	pop	{fp, pc}

00000e4c <pipecmd>:
     e4c:	e92d4800 	push	{fp, lr}
     e50:	e28db004 	add	fp, sp, #4
     e54:	e24dd010 	sub	sp, sp, #16
     e58:	e50b0010 	str	r0, [fp, #-16]
     e5c:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
     e60:	e3a0000c 	mov	r0, #12
     e64:	eb000629 	bl	2710 <malloc>
     e68:	e50b0008 	str	r0, [fp, #-8]
     e6c:	e3a0200c 	mov	r2, #12
     e70:	e3a01000 	mov	r1, #0
     e74:	e51b0008 	ldr	r0, [fp, #-8]
     e78:	eb00030b 	bl	1aac <memset>
     e7c:	e51b3008 	ldr	r3, [fp, #-8]
     e80:	e3a02003 	mov	r2, #3
     e84:	e5832000 	str	r2, [r3]
     e88:	e51b3008 	ldr	r3, [fp, #-8]
     e8c:	e51b2010 	ldr	r2, [fp, #-16]
     e90:	e5832004 	str	r2, [r3, #4]
     e94:	e51b3008 	ldr	r3, [fp, #-8]
     e98:	e51b2014 	ldr	r2, [fp, #-20]	; 0xffffffec
     e9c:	e5832008 	str	r2, [r3, #8]
     ea0:	e51b3008 	ldr	r3, [fp, #-8]
     ea4:	e1a00003 	mov	r0, r3
     ea8:	e24bd004 	sub	sp, fp, #4
     eac:	e8bd8800 	pop	{fp, pc}

00000eb0 <listcmd>:
     eb0:	e92d4800 	push	{fp, lr}
     eb4:	e28db004 	add	fp, sp, #4
     eb8:	e24dd010 	sub	sp, sp, #16
     ebc:	e50b0010 	str	r0, [fp, #-16]
     ec0:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
     ec4:	e3a0000c 	mov	r0, #12
     ec8:	eb000610 	bl	2710 <malloc>
     ecc:	e50b0008 	str	r0, [fp, #-8]
     ed0:	e3a0200c 	mov	r2, #12
     ed4:	e3a01000 	mov	r1, #0
     ed8:	e51b0008 	ldr	r0, [fp, #-8]
     edc:	eb0002f2 	bl	1aac <memset>
     ee0:	e51b3008 	ldr	r3, [fp, #-8]
     ee4:	e3a02004 	mov	r2, #4
     ee8:	e5832000 	str	r2, [r3]
     eec:	e51b3008 	ldr	r3, [fp, #-8]
     ef0:	e51b2010 	ldr	r2, [fp, #-16]
     ef4:	e5832004 	str	r2, [r3, #4]
     ef8:	e51b3008 	ldr	r3, [fp, #-8]
     efc:	e51b2014 	ldr	r2, [fp, #-20]	; 0xffffffec
     f00:	e5832008 	str	r2, [r3, #8]
     f04:	e51b3008 	ldr	r3, [fp, #-8]
     f08:	e1a00003 	mov	r0, r3
     f0c:	e24bd004 	sub	sp, fp, #4
     f10:	e8bd8800 	pop	{fp, pc}

00000f14 <backcmd>:
     f14:	e92d4800 	push	{fp, lr}
     f18:	e28db004 	add	fp, sp, #4
     f1c:	e24dd010 	sub	sp, sp, #16
     f20:	e50b0010 	str	r0, [fp, #-16]
     f24:	e3a00008 	mov	r0, #8
     f28:	eb0005f8 	bl	2710 <malloc>
     f2c:	e50b0008 	str	r0, [fp, #-8]
     f30:	e3a02008 	mov	r2, #8
     f34:	e3a01000 	mov	r1, #0
     f38:	e51b0008 	ldr	r0, [fp, #-8]
     f3c:	eb0002da 	bl	1aac <memset>
     f40:	e51b3008 	ldr	r3, [fp, #-8]
     f44:	e3a02005 	mov	r2, #5
     f48:	e5832000 	str	r2, [r3]
     f4c:	e51b3008 	ldr	r3, [fp, #-8]
     f50:	e51b2010 	ldr	r2, [fp, #-16]
     f54:	e5832004 	str	r2, [r3, #4]
     f58:	e51b3008 	ldr	r3, [fp, #-8]
     f5c:	e1a00003 	mov	r0, r3
     f60:	e24bd004 	sub	sp, fp, #4
     f64:	e8bd8800 	pop	{fp, pc}

00000f68 <gettoken>:
     f68:	e92d4800 	push	{fp, lr}
     f6c:	e28db004 	add	fp, sp, #4
     f70:	e24dd018 	sub	sp, sp, #24
     f74:	e50b0010 	str	r0, [fp, #-16]
     f78:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
     f7c:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
     f80:	e50b301c 	str	r3, [fp, #-28]	; 0xffffffe4
     f84:	e51b3010 	ldr	r3, [fp, #-16]
     f88:	e5933000 	ldr	r3, [r3]
     f8c:	e50b3008 	str	r3, [fp, #-8]
     f90:	ea000002 	b	fa0 <gettoken+0x38>
     f94:	e51b3008 	ldr	r3, [fp, #-8]
     f98:	e2833001 	add	r3, r3, #1
     f9c:	e50b3008 	str	r3, [fp, #-8]
     fa0:	e51b2008 	ldr	r2, [fp, #-8]
     fa4:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
     fa8:	e1520003 	cmp	r2, r3
     fac:	2a000007 	bcs	fd0 <gettoken+0x68>
     fb0:	e51b3008 	ldr	r3, [fp, #-8]
     fb4:	e5d33000 	ldrb	r3, [r3]
     fb8:	e1a01003 	mov	r1, r3
     fbc:	e59f0214 	ldr	r0, [pc, #532]	; 11d8 <gettoken+0x270>
     fc0:	eb000302 	bl	1bd0 <strchr>
     fc4:	e1a03000 	mov	r3, r0
     fc8:	e3530000 	cmp	r3, #0
     fcc:	1afffff0 	bne	f94 <gettoken+0x2c>
     fd0:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     fd4:	e3530000 	cmp	r3, #0
     fd8:	0a000002 	beq	fe8 <gettoken+0x80>
     fdc:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
     fe0:	e51b2008 	ldr	r2, [fp, #-8]
     fe4:	e5832000 	str	r2, [r3]
     fe8:	e51b3008 	ldr	r3, [fp, #-8]
     fec:	e5d33000 	ldrb	r3, [r3]
     ff0:	e50b300c 	str	r3, [fp, #-12]
     ff4:	e51b3008 	ldr	r3, [fp, #-8]
     ff8:	e5d33000 	ldrb	r3, [r3]
     ffc:	e353007c 	cmp	r3, #124	; 0x7c
    1000:	0a000026 	beq	10a0 <gettoken+0x138>
    1004:	e353007c 	cmp	r3, #124	; 0x7c
    1008:	ca000035 	bgt	10e4 <gettoken+0x17c>
    100c:	e3530000 	cmp	r3, #0
    1010:	0a00004e 	beq	1150 <gettoken+0x1e8>
    1014:	e3530000 	cmp	r3, #0
    1018:	ba000031 	blt	10e4 <gettoken+0x17c>
    101c:	e353003e 	cmp	r3, #62	; 0x3e
    1020:	ca00002f 	bgt	10e4 <gettoken+0x17c>
    1024:	e3530026 	cmp	r3, #38	; 0x26
    1028:	ba00002d 	blt	10e4 <gettoken+0x17c>
    102c:	e2433026 	sub	r3, r3, #38	; 0x26
    1030:	e3530018 	cmp	r3, #24
    1034:	979ff103 	ldrls	pc, [pc, r3, lsl #2]
    1038:	ea000029 	b	10e4 <gettoken+0x17c>
    103c:	000010a0 	.word	0x000010a0
    1040:	000010e4 	.word	0x000010e4
    1044:	000010a0 	.word	0x000010a0
    1048:	000010a0 	.word	0x000010a0
    104c:	000010e4 	.word	0x000010e4
    1050:	000010e4 	.word	0x000010e4
    1054:	000010e4 	.word	0x000010e4
    1058:	000010e4 	.word	0x000010e4
    105c:	000010e4 	.word	0x000010e4
    1060:	000010e4 	.word	0x000010e4
    1064:	000010e4 	.word	0x000010e4
    1068:	000010e4 	.word	0x000010e4
    106c:	000010e4 	.word	0x000010e4
    1070:	000010e4 	.word	0x000010e4
    1074:	000010e4 	.word	0x000010e4
    1078:	000010e4 	.word	0x000010e4
    107c:	000010e4 	.word	0x000010e4
    1080:	000010e4 	.word	0x000010e4
    1084:	000010e4 	.word	0x000010e4
    1088:	000010e4 	.word	0x000010e4
    108c:	000010e4 	.word	0x000010e4
    1090:	000010a0 	.word	0x000010a0
    1094:	000010a0 	.word	0x000010a0
    1098:	000010e4 	.word	0x000010e4
    109c:	000010b0 	.word	0x000010b0
    10a0:	e51b3008 	ldr	r3, [fp, #-8]
    10a4:	e2833001 	add	r3, r3, #1
    10a8:	e50b3008 	str	r3, [fp, #-8]
    10ac:	ea00002c 	b	1164 <gettoken+0x1fc>
    10b0:	e51b3008 	ldr	r3, [fp, #-8]
    10b4:	e2833001 	add	r3, r3, #1
    10b8:	e50b3008 	str	r3, [fp, #-8]
    10bc:	e51b3008 	ldr	r3, [fp, #-8]
    10c0:	e5d33000 	ldrb	r3, [r3]
    10c4:	e353003e 	cmp	r3, #62	; 0x3e
    10c8:	1a000022 	bne	1158 <gettoken+0x1f0>
    10cc:	e3a0302b 	mov	r3, #43	; 0x2b
    10d0:	e50b300c 	str	r3, [fp, #-12]
    10d4:	e51b3008 	ldr	r3, [fp, #-8]
    10d8:	e2833001 	add	r3, r3, #1
    10dc:	e50b3008 	str	r3, [fp, #-8]
    10e0:	ea00001c 	b	1158 <gettoken+0x1f0>
    10e4:	e3a03061 	mov	r3, #97	; 0x61
    10e8:	e50b300c 	str	r3, [fp, #-12]
    10ec:	ea000002 	b	10fc <gettoken+0x194>
    10f0:	e51b3008 	ldr	r3, [fp, #-8]
    10f4:	e2833001 	add	r3, r3, #1
    10f8:	e50b3008 	str	r3, [fp, #-8]
    10fc:	e51b2008 	ldr	r2, [fp, #-8]
    1100:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
    1104:	e1520003 	cmp	r2, r3
    1108:	2a000014 	bcs	1160 <gettoken+0x1f8>
    110c:	e51b3008 	ldr	r3, [fp, #-8]
    1110:	e5d33000 	ldrb	r3, [r3]
    1114:	e1a01003 	mov	r1, r3
    1118:	e59f00b8 	ldr	r0, [pc, #184]	; 11d8 <gettoken+0x270>
    111c:	eb0002ab 	bl	1bd0 <strchr>
    1120:	e1a03000 	mov	r3, r0
    1124:	e3530000 	cmp	r3, #0
    1128:	1a00000c 	bne	1160 <gettoken+0x1f8>
    112c:	e51b3008 	ldr	r3, [fp, #-8]
    1130:	e5d33000 	ldrb	r3, [r3]
    1134:	e1a01003 	mov	r1, r3
    1138:	e59f009c 	ldr	r0, [pc, #156]	; 11dc <gettoken+0x274>
    113c:	eb0002a3 	bl	1bd0 <strchr>
    1140:	e1a03000 	mov	r3, r0
    1144:	e3530000 	cmp	r3, #0
    1148:	0affffe8 	beq	10f0 <gettoken+0x188>
    114c:	ea000003 	b	1160 <gettoken+0x1f8>
    1150:	e1a00000 	nop			; (mov r0, r0)
    1154:	ea000002 	b	1164 <gettoken+0x1fc>
    1158:	e1a00000 	nop			; (mov r0, r0)
    115c:	ea000000 	b	1164 <gettoken+0x1fc>
    1160:	e1a00000 	nop			; (mov r0, r0)
    1164:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
    1168:	e3530000 	cmp	r3, #0
    116c:	0a000006 	beq	118c <gettoken+0x224>
    1170:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
    1174:	e51b2008 	ldr	r2, [fp, #-8]
    1178:	e5832000 	str	r2, [r3]
    117c:	ea000002 	b	118c <gettoken+0x224>
    1180:	e51b3008 	ldr	r3, [fp, #-8]
    1184:	e2833001 	add	r3, r3, #1
    1188:	e50b3008 	str	r3, [fp, #-8]
    118c:	e51b2008 	ldr	r2, [fp, #-8]
    1190:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
    1194:	e1520003 	cmp	r2, r3
    1198:	2a000007 	bcs	11bc <gettoken+0x254>
    119c:	e51b3008 	ldr	r3, [fp, #-8]
    11a0:	e5d33000 	ldrb	r3, [r3]
    11a4:	e1a01003 	mov	r1, r3
    11a8:	e59f0028 	ldr	r0, [pc, #40]	; 11d8 <gettoken+0x270>
    11ac:	eb000287 	bl	1bd0 <strchr>
    11b0:	e1a03000 	mov	r3, r0
    11b4:	e3530000 	cmp	r3, #0
    11b8:	1afffff0 	bne	1180 <gettoken+0x218>
    11bc:	e51b3010 	ldr	r3, [fp, #-16]
    11c0:	e51b2008 	ldr	r2, [fp, #-8]
    11c4:	e5832000 	str	r2, [r3]
    11c8:	e51b300c 	ldr	r3, [fp, #-12]
    11cc:	e1a00003 	mov	r0, r3
    11d0:	e24bd004 	sub	sp, fp, #4
    11d4:	e8bd8800 	pop	{fp, pc}
    11d8:	00002aa0 	.word	0x00002aa0
    11dc:	00002aa8 	.word	0x00002aa8

000011e0 <peek>:
    11e0:	e92d4800 	push	{fp, lr}
    11e4:	e28db004 	add	fp, sp, #4
    11e8:	e24dd018 	sub	sp, sp, #24
    11ec:	e50b0010 	str	r0, [fp, #-16]
    11f0:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
    11f4:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
    11f8:	e51b3010 	ldr	r3, [fp, #-16]
    11fc:	e5933000 	ldr	r3, [r3]
    1200:	e50b3008 	str	r3, [fp, #-8]
    1204:	ea000002 	b	1214 <peek+0x34>
    1208:	e51b3008 	ldr	r3, [fp, #-8]
    120c:	e2833001 	add	r3, r3, #1
    1210:	e50b3008 	str	r3, [fp, #-8]
    1214:	e51b2008 	ldr	r2, [fp, #-8]
    1218:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
    121c:	e1520003 	cmp	r2, r3
    1220:	2a000007 	bcs	1244 <peek+0x64>
    1224:	e51b3008 	ldr	r3, [fp, #-8]
    1228:	e5d33000 	ldrb	r3, [r3]
    122c:	e1a01003 	mov	r1, r3
    1230:	e59f0060 	ldr	r0, [pc, #96]	; 1298 <peek+0xb8>
    1234:	eb000265 	bl	1bd0 <strchr>
    1238:	e1a03000 	mov	r3, r0
    123c:	e3530000 	cmp	r3, #0
    1240:	1afffff0 	bne	1208 <peek+0x28>
    1244:	e51b3010 	ldr	r3, [fp, #-16]
    1248:	e51b2008 	ldr	r2, [fp, #-8]
    124c:	e5832000 	str	r2, [r3]
    1250:	e51b3008 	ldr	r3, [fp, #-8]
    1254:	e5d33000 	ldrb	r3, [r3]
    1258:	e3530000 	cmp	r3, #0
    125c:	0a000009 	beq	1288 <peek+0xa8>
    1260:	e51b3008 	ldr	r3, [fp, #-8]
    1264:	e5d33000 	ldrb	r3, [r3]
    1268:	e1a01003 	mov	r1, r3
    126c:	e51b0018 	ldr	r0, [fp, #-24]	; 0xffffffe8
    1270:	eb000256 	bl	1bd0 <strchr>
    1274:	e1a03000 	mov	r3, r0
    1278:	e3530000 	cmp	r3, #0
    127c:	0a000001 	beq	1288 <peek+0xa8>
    1280:	e3a03001 	mov	r3, #1
    1284:	ea000000 	b	128c <peek+0xac>
    1288:	e3a03000 	mov	r3, #0
    128c:	e1a00003 	mov	r0, r3
    1290:	e24bd004 	sub	sp, fp, #4
    1294:	e8bd8800 	pop	{fp, pc}
    1298:	00002aa0 	.word	0x00002aa0

0000129c <parsecmd>:
    129c:	e92d4810 	push	{r4, fp, lr}
    12a0:	e28db008 	add	fp, sp, #8
    12a4:	e24dd014 	sub	sp, sp, #20
    12a8:	e50b0018 	str	r0, [fp, #-24]	; 0xffffffe8
    12ac:	e51b4018 	ldr	r4, [fp, #-24]	; 0xffffffe8
    12b0:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
    12b4:	e1a00003 	mov	r0, r3
    12b8:	eb0001e6 	bl	1a58 <strlen>
    12bc:	e1a03000 	mov	r3, r0
    12c0:	e0843003 	add	r3, r4, r3
    12c4:	e50b3010 	str	r3, [fp, #-16]
    12c8:	e24b3018 	sub	r3, fp, #24
    12cc:	e51b1010 	ldr	r1, [fp, #-16]
    12d0:	e1a00003 	mov	r0, r3
    12d4:	eb000019 	bl	1340 <parseline>
    12d8:	e50b0014 	str	r0, [fp, #-20]	; 0xffffffec
    12dc:	e24b3018 	sub	r3, fp, #24
    12e0:	e59f204c 	ldr	r2, [pc, #76]	; 1334 <parsecmd+0x98>
    12e4:	e51b1010 	ldr	r1, [fp, #-16]
    12e8:	e1a00003 	mov	r0, r3
    12ec:	ebffffbb 	bl	11e0 <peek>
    12f0:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
    12f4:	e51b2010 	ldr	r2, [fp, #-16]
    12f8:	e1520003 	cmp	r2, r3
    12fc:	0a000006 	beq	131c <parsecmd+0x80>
    1300:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
    1304:	e1a02003 	mov	r2, r3
    1308:	e59f1028 	ldr	r1, [pc, #40]	; 1338 <parsecmd+0x9c>
    130c:	e3a00002 	mov	r0, #2
    1310:	eb0003ef 	bl	22d4 <printf>
    1314:	e59f0020 	ldr	r0, [pc, #32]	; 133c <parsecmd+0xa0>
    1318:	ebfffe7d 	bl	d14 <panic>
    131c:	e51b0014 	ldr	r0, [fp, #-20]	; 0xffffffec
    1320:	eb00013c 	bl	1818 <nulterminate>
    1324:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
    1328:	e1a00003 	mov	r0, r3
    132c:	e24bd008 	sub	sp, fp, #8
    1330:	e8bd8810 	pop	{r4, fp, pc}
    1334:	0000299c 	.word	0x0000299c
    1338:	00002a10 	.word	0x00002a10
    133c:	00002a20 	.word	0x00002a20

00001340 <parseline>:
    1340:	e92d4800 	push	{fp, lr}
    1344:	e28db004 	add	fp, sp, #4
    1348:	e24dd010 	sub	sp, sp, #16
    134c:	e50b0010 	str	r0, [fp, #-16]
    1350:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
    1354:	e51b1014 	ldr	r1, [fp, #-20]	; 0xffffffec
    1358:	e51b0010 	ldr	r0, [fp, #-16]
    135c:	eb00002a 	bl	140c <parsepipe>
    1360:	e50b0008 	str	r0, [fp, #-8]
    1364:	ea000007 	b	1388 <parseline+0x48>
    1368:	e3a03000 	mov	r3, #0
    136c:	e3a02000 	mov	r2, #0
    1370:	e51b1014 	ldr	r1, [fp, #-20]	; 0xffffffec
    1374:	e51b0010 	ldr	r0, [fp, #-16]
    1378:	ebfffefa 	bl	f68 <gettoken>
    137c:	e51b0008 	ldr	r0, [fp, #-8]
    1380:	ebfffee3 	bl	f14 <backcmd>
    1384:	e50b0008 	str	r0, [fp, #-8]
    1388:	e59f2074 	ldr	r2, [pc, #116]	; 1404 <parseline+0xc4>
    138c:	e51b1014 	ldr	r1, [fp, #-20]	; 0xffffffec
    1390:	e51b0010 	ldr	r0, [fp, #-16]
    1394:	ebffff91 	bl	11e0 <peek>
    1398:	e1a03000 	mov	r3, r0
    139c:	e3530000 	cmp	r3, #0
    13a0:	1afffff0 	bne	1368 <parseline+0x28>
    13a4:	e59f205c 	ldr	r2, [pc, #92]	; 1408 <parseline+0xc8>
    13a8:	e51b1014 	ldr	r1, [fp, #-20]	; 0xffffffec
    13ac:	e51b0010 	ldr	r0, [fp, #-16]
    13b0:	ebffff8a 	bl	11e0 <peek>
    13b4:	e1a03000 	mov	r3, r0
    13b8:	e3530000 	cmp	r3, #0
    13bc:	0a00000c 	beq	13f4 <parseline+0xb4>
    13c0:	e3a03000 	mov	r3, #0
    13c4:	e3a02000 	mov	r2, #0
    13c8:	e51b1014 	ldr	r1, [fp, #-20]	; 0xffffffec
    13cc:	e51b0010 	ldr	r0, [fp, #-16]
    13d0:	ebfffee4 	bl	f68 <gettoken>
    13d4:	e51b1014 	ldr	r1, [fp, #-20]	; 0xffffffec
    13d8:	e51b0010 	ldr	r0, [fp, #-16]
    13dc:	ebffffd7 	bl	1340 <parseline>
    13e0:	e1a03000 	mov	r3, r0
    13e4:	e1a01003 	mov	r1, r3
    13e8:	e51b0008 	ldr	r0, [fp, #-8]
    13ec:	ebfffeaf 	bl	eb0 <listcmd>
    13f0:	e50b0008 	str	r0, [fp, #-8]
    13f4:	e51b3008 	ldr	r3, [fp, #-8]
    13f8:	e1a00003 	mov	r0, r3
    13fc:	e24bd004 	sub	sp, fp, #4
    1400:	e8bd8800 	pop	{fp, pc}
    1404:	00002a28 	.word	0x00002a28
    1408:	00002a2c 	.word	0x00002a2c

0000140c <parsepipe>:
    140c:	e92d4800 	push	{fp, lr}
    1410:	e28db004 	add	fp, sp, #4
    1414:	e24dd010 	sub	sp, sp, #16
    1418:	e50b0010 	str	r0, [fp, #-16]
    141c:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
    1420:	e51b1014 	ldr	r1, [fp, #-20]	; 0xffffffec
    1424:	e51b0010 	ldr	r0, [fp, #-16]
    1428:	eb000097 	bl	168c <parseexec>
    142c:	e50b0008 	str	r0, [fp, #-8]
    1430:	e59f2058 	ldr	r2, [pc, #88]	; 1490 <parsepipe+0x84>
    1434:	e51b1014 	ldr	r1, [fp, #-20]	; 0xffffffec
    1438:	e51b0010 	ldr	r0, [fp, #-16]
    143c:	ebffff67 	bl	11e0 <peek>
    1440:	e1a03000 	mov	r3, r0
    1444:	e3530000 	cmp	r3, #0
    1448:	0a00000c 	beq	1480 <parsepipe+0x74>
    144c:	e3a03000 	mov	r3, #0
    1450:	e3a02000 	mov	r2, #0
    1454:	e51b1014 	ldr	r1, [fp, #-20]	; 0xffffffec
    1458:	e51b0010 	ldr	r0, [fp, #-16]
    145c:	ebfffec1 	bl	f68 <gettoken>
    1460:	e51b1014 	ldr	r1, [fp, #-20]	; 0xffffffec
    1464:	e51b0010 	ldr	r0, [fp, #-16]
    1468:	ebffffe7 	bl	140c <parsepipe>
    146c:	e1a03000 	mov	r3, r0
    1470:	e1a01003 	mov	r1, r3
    1474:	e51b0008 	ldr	r0, [fp, #-8]
    1478:	ebfffe73 	bl	e4c <pipecmd>
    147c:	e50b0008 	str	r0, [fp, #-8]
    1480:	e51b3008 	ldr	r3, [fp, #-8]
    1484:	e1a00003 	mov	r0, r3
    1488:	e24bd004 	sub	sp, fp, #4
    148c:	e8bd8800 	pop	{fp, pc}
    1490:	00002a30 	.word	0x00002a30

00001494 <parseredirs>:
    1494:	e92d4800 	push	{fp, lr}
    1498:	e28db004 	add	fp, sp, #4
    149c:	e24dd028 	sub	sp, sp, #40	; 0x28
    14a0:	e50b0018 	str	r0, [fp, #-24]	; 0xffffffe8
    14a4:	e50b101c 	str	r1, [fp, #-28]	; 0xffffffe4
    14a8:	e50b2020 	str	r2, [fp, #-32]	; 0xffffffe0
    14ac:	ea000036 	b	158c <parseredirs+0xf8>
    14b0:	e3a03000 	mov	r3, #0
    14b4:	e3a02000 	mov	r2, #0
    14b8:	e51b1020 	ldr	r1, [fp, #-32]	; 0xffffffe0
    14bc:	e51b001c 	ldr	r0, [fp, #-28]	; 0xffffffe4
    14c0:	ebfffea8 	bl	f68 <gettoken>
    14c4:	e50b0008 	str	r0, [fp, #-8]
    14c8:	e24b3010 	sub	r3, fp, #16
    14cc:	e24b200c 	sub	r2, fp, #12
    14d0:	e51b1020 	ldr	r1, [fp, #-32]	; 0xffffffe0
    14d4:	e51b001c 	ldr	r0, [fp, #-28]	; 0xffffffe4
    14d8:	ebfffea2 	bl	f68 <gettoken>
    14dc:	e1a03000 	mov	r3, r0
    14e0:	e3530061 	cmp	r3, #97	; 0x61
    14e4:	0a000001 	beq	14f0 <parseredirs+0x5c>
    14e8:	e59f00c8 	ldr	r0, [pc, #200]	; 15b8 <parseredirs+0x124>
    14ec:	ebfffe08 	bl	d14 <panic>
    14f0:	e51b3008 	ldr	r3, [fp, #-8]
    14f4:	e353003e 	cmp	r3, #62	; 0x3e
    14f8:	0a000011 	beq	1544 <parseredirs+0xb0>
    14fc:	e51b3008 	ldr	r3, [fp, #-8]
    1500:	e353003e 	cmp	r3, #62	; 0x3e
    1504:	ca000020 	bgt	158c <parseredirs+0xf8>
    1508:	e51b3008 	ldr	r3, [fp, #-8]
    150c:	e353002b 	cmp	r3, #43	; 0x2b
    1510:	0a000014 	beq	1568 <parseredirs+0xd4>
    1514:	e51b3008 	ldr	r3, [fp, #-8]
    1518:	e353003c 	cmp	r3, #60	; 0x3c
    151c:	1a00001a 	bne	158c <parseredirs+0xf8>
    1520:	e51b100c 	ldr	r1, [fp, #-12]
    1524:	e51b2010 	ldr	r2, [fp, #-16]
    1528:	e3a03000 	mov	r3, #0
    152c:	e58d3000 	str	r3, [sp]
    1530:	e3a03000 	mov	r3, #0
    1534:	e51b0018 	ldr	r0, [fp, #-24]	; 0xffffffe8
    1538:	ebfffe1f 	bl	dbc <redircmd>
    153c:	e50b0018 	str	r0, [fp, #-24]	; 0xffffffe8
    1540:	ea000011 	b	158c <parseredirs+0xf8>
    1544:	e51b100c 	ldr	r1, [fp, #-12]
    1548:	e51b2010 	ldr	r2, [fp, #-16]
    154c:	e3a03001 	mov	r3, #1
    1550:	e58d3000 	str	r3, [sp]
    1554:	e59f3060 	ldr	r3, [pc, #96]	; 15bc <parseredirs+0x128>
    1558:	e51b0018 	ldr	r0, [fp, #-24]	; 0xffffffe8
    155c:	ebfffe16 	bl	dbc <redircmd>
    1560:	e50b0018 	str	r0, [fp, #-24]	; 0xffffffe8
    1564:	ea000008 	b	158c <parseredirs+0xf8>
    1568:	e51b100c 	ldr	r1, [fp, #-12]
    156c:	e51b2010 	ldr	r2, [fp, #-16]
    1570:	e3a03001 	mov	r3, #1
    1574:	e58d3000 	str	r3, [sp]
    1578:	e59f303c 	ldr	r3, [pc, #60]	; 15bc <parseredirs+0x128>
    157c:	e51b0018 	ldr	r0, [fp, #-24]	; 0xffffffe8
    1580:	ebfffe0d 	bl	dbc <redircmd>
    1584:	e50b0018 	str	r0, [fp, #-24]	; 0xffffffe8
    1588:	e1a00000 	nop			; (mov r0, r0)
    158c:	e59f202c 	ldr	r2, [pc, #44]	; 15c0 <parseredirs+0x12c>
    1590:	e51b1020 	ldr	r1, [fp, #-32]	; 0xffffffe0
    1594:	e51b001c 	ldr	r0, [fp, #-28]	; 0xffffffe4
    1598:	ebffff10 	bl	11e0 <peek>
    159c:	e1a03000 	mov	r3, r0
    15a0:	e3530000 	cmp	r3, #0
    15a4:	1affffc1 	bne	14b0 <parseredirs+0x1c>
    15a8:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
    15ac:	e1a00003 	mov	r0, r3
    15b0:	e24bd004 	sub	sp, fp, #4
    15b4:	e8bd8800 	pop	{fp, pc}
    15b8:	00002a34 	.word	0x00002a34
    15bc:	00000201 	.word	0x00000201
    15c0:	00002a54 	.word	0x00002a54

000015c4 <parseblock>:
    15c4:	e92d4800 	push	{fp, lr}
    15c8:	e28db004 	add	fp, sp, #4
    15cc:	e24dd010 	sub	sp, sp, #16
    15d0:	e50b0010 	str	r0, [fp, #-16]
    15d4:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
    15d8:	e59f209c 	ldr	r2, [pc, #156]	; 167c <parseblock+0xb8>
    15dc:	e51b1014 	ldr	r1, [fp, #-20]	; 0xffffffec
    15e0:	e51b0010 	ldr	r0, [fp, #-16]
    15e4:	ebfffefd 	bl	11e0 <peek>
    15e8:	e1a03000 	mov	r3, r0
    15ec:	e3530000 	cmp	r3, #0
    15f0:	1a000001 	bne	15fc <parseblock+0x38>
    15f4:	e59f0084 	ldr	r0, [pc, #132]	; 1680 <parseblock+0xbc>
    15f8:	ebfffdc5 	bl	d14 <panic>
    15fc:	e3a03000 	mov	r3, #0
    1600:	e3a02000 	mov	r2, #0
    1604:	e51b1014 	ldr	r1, [fp, #-20]	; 0xffffffec
    1608:	e51b0010 	ldr	r0, [fp, #-16]
    160c:	ebfffe55 	bl	f68 <gettoken>
    1610:	e51b1014 	ldr	r1, [fp, #-20]	; 0xffffffec
    1614:	e51b0010 	ldr	r0, [fp, #-16]
    1618:	ebffff48 	bl	1340 <parseline>
    161c:	e50b0008 	str	r0, [fp, #-8]
    1620:	e59f205c 	ldr	r2, [pc, #92]	; 1684 <parseblock+0xc0>
    1624:	e51b1014 	ldr	r1, [fp, #-20]	; 0xffffffec
    1628:	e51b0010 	ldr	r0, [fp, #-16]
    162c:	ebfffeeb 	bl	11e0 <peek>
    1630:	e1a03000 	mov	r3, r0
    1634:	e3530000 	cmp	r3, #0
    1638:	1a000001 	bne	1644 <parseblock+0x80>
    163c:	e59f0044 	ldr	r0, [pc, #68]	; 1688 <parseblock+0xc4>
    1640:	ebfffdb3 	bl	d14 <panic>
    1644:	e3a03000 	mov	r3, #0
    1648:	e3a02000 	mov	r2, #0
    164c:	e51b1014 	ldr	r1, [fp, #-20]	; 0xffffffec
    1650:	e51b0010 	ldr	r0, [fp, #-16]
    1654:	ebfffe43 	bl	f68 <gettoken>
    1658:	e51b2014 	ldr	r2, [fp, #-20]	; 0xffffffec
    165c:	e51b1010 	ldr	r1, [fp, #-16]
    1660:	e51b0008 	ldr	r0, [fp, #-8]
    1664:	ebffff8a 	bl	1494 <parseredirs>
    1668:	e50b0008 	str	r0, [fp, #-8]
    166c:	e51b3008 	ldr	r3, [fp, #-8]
    1670:	e1a00003 	mov	r0, r3
    1674:	e24bd004 	sub	sp, fp, #4
    1678:	e8bd8800 	pop	{fp, pc}
    167c:	00002a58 	.word	0x00002a58
    1680:	00002a5c 	.word	0x00002a5c
    1684:	00002a68 	.word	0x00002a68
    1688:	00002a6c 	.word	0x00002a6c

0000168c <parseexec>:
    168c:	e92d4800 	push	{fp, lr}
    1690:	e28db004 	add	fp, sp, #4
    1694:	e24dd020 	sub	sp, sp, #32
    1698:	e50b0020 	str	r0, [fp, #-32]	; 0xffffffe0
    169c:	e50b1024 	str	r1, [fp, #-36]	; 0xffffffdc
    16a0:	e59f2160 	ldr	r2, [pc, #352]	; 1808 <parseexec+0x17c>
    16a4:	e51b1024 	ldr	r1, [fp, #-36]	; 0xffffffdc
    16a8:	e51b0020 	ldr	r0, [fp, #-32]	; 0xffffffe0
    16ac:	ebfffecb 	bl	11e0 <peek>
    16b0:	e1a03000 	mov	r3, r0
    16b4:	e3530000 	cmp	r3, #0
    16b8:	0a000004 	beq	16d0 <parseexec+0x44>
    16bc:	e51b1024 	ldr	r1, [fp, #-36]	; 0xffffffdc
    16c0:	e51b0020 	ldr	r0, [fp, #-32]	; 0xffffffe0
    16c4:	ebffffbe 	bl	15c4 <parseblock>
    16c8:	e1a03000 	mov	r3, r0
    16cc:	ea00004a 	b	17fc <parseexec+0x170>
    16d0:	ebfffda8 	bl	d78 <execcmd>
    16d4:	e50b000c 	str	r0, [fp, #-12]
    16d8:	e51b300c 	ldr	r3, [fp, #-12]
    16dc:	e50b3010 	str	r3, [fp, #-16]
    16e0:	e3a03000 	mov	r3, #0
    16e4:	e50b3008 	str	r3, [fp, #-8]
    16e8:	e51b2024 	ldr	r2, [fp, #-36]	; 0xffffffdc
    16ec:	e51b1020 	ldr	r1, [fp, #-32]	; 0xffffffe0
    16f0:	e51b000c 	ldr	r0, [fp, #-12]
    16f4:	ebffff66 	bl	1494 <parseredirs>
    16f8:	e50b000c 	str	r0, [fp, #-12]
    16fc:	ea000027 	b	17a0 <parseexec+0x114>
    1700:	e24b301c 	sub	r3, fp, #28
    1704:	e24b2018 	sub	r2, fp, #24
    1708:	e51b1024 	ldr	r1, [fp, #-36]	; 0xffffffdc
    170c:	e51b0020 	ldr	r0, [fp, #-32]	; 0xffffffe0
    1710:	ebfffe14 	bl	f68 <gettoken>
    1714:	e50b0014 	str	r0, [fp, #-20]	; 0xffffffec
    1718:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
    171c:	e3530000 	cmp	r3, #0
    1720:	0a000026 	beq	17c0 <parseexec+0x134>
    1724:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
    1728:	e3530061 	cmp	r3, #97	; 0x61
    172c:	0a000001 	beq	1738 <parseexec+0xac>
    1730:	e59f00d4 	ldr	r0, [pc, #212]	; 180c <parseexec+0x180>
    1734:	ebfffd76 	bl	d14 <panic>
    1738:	e51b2018 	ldr	r2, [fp, #-24]	; 0xffffffe8
    173c:	e51b1010 	ldr	r1, [fp, #-16]
    1740:	e51b3008 	ldr	r3, [fp, #-8]
    1744:	e1a03103 	lsl	r3, r3, #2
    1748:	e0813003 	add	r3, r1, r3
    174c:	e5832004 	str	r2, [r3, #4]
    1750:	e51b201c 	ldr	r2, [fp, #-28]	; 0xffffffe4
    1754:	e51b1010 	ldr	r1, [fp, #-16]
    1758:	e51b3008 	ldr	r3, [fp, #-8]
    175c:	e283300a 	add	r3, r3, #10
    1760:	e1a03103 	lsl	r3, r3, #2
    1764:	e0813003 	add	r3, r1, r3
    1768:	e5832004 	str	r2, [r3, #4]
    176c:	e51b3008 	ldr	r3, [fp, #-8]
    1770:	e2833001 	add	r3, r3, #1
    1774:	e50b3008 	str	r3, [fp, #-8]
    1778:	e51b3008 	ldr	r3, [fp, #-8]
    177c:	e3530009 	cmp	r3, #9
    1780:	da000001 	ble	178c <parseexec+0x100>
    1784:	e59f0084 	ldr	r0, [pc, #132]	; 1810 <parseexec+0x184>
    1788:	ebfffd61 	bl	d14 <panic>
    178c:	e51b2024 	ldr	r2, [fp, #-36]	; 0xffffffdc
    1790:	e51b1020 	ldr	r1, [fp, #-32]	; 0xffffffe0
    1794:	e51b000c 	ldr	r0, [fp, #-12]
    1798:	ebffff3d 	bl	1494 <parseredirs>
    179c:	e50b000c 	str	r0, [fp, #-12]
    17a0:	e59f206c 	ldr	r2, [pc, #108]	; 1814 <parseexec+0x188>
    17a4:	e51b1024 	ldr	r1, [fp, #-36]	; 0xffffffdc
    17a8:	e51b0020 	ldr	r0, [fp, #-32]	; 0xffffffe0
    17ac:	ebfffe8b 	bl	11e0 <peek>
    17b0:	e1a03000 	mov	r3, r0
    17b4:	e3530000 	cmp	r3, #0
    17b8:	0affffd0 	beq	1700 <parseexec+0x74>
    17bc:	ea000000 	b	17c4 <parseexec+0x138>
    17c0:	e1a00000 	nop			; (mov r0, r0)
    17c4:	e51b2010 	ldr	r2, [fp, #-16]
    17c8:	e51b3008 	ldr	r3, [fp, #-8]
    17cc:	e1a03103 	lsl	r3, r3, #2
    17d0:	e0823003 	add	r3, r2, r3
    17d4:	e3a02000 	mov	r2, #0
    17d8:	e5832004 	str	r2, [r3, #4]
    17dc:	e51b2010 	ldr	r2, [fp, #-16]
    17e0:	e51b3008 	ldr	r3, [fp, #-8]
    17e4:	e283300a 	add	r3, r3, #10
    17e8:	e1a03103 	lsl	r3, r3, #2
    17ec:	e0823003 	add	r3, r2, r3
    17f0:	e3a02000 	mov	r2, #0
    17f4:	e5832004 	str	r2, [r3, #4]
    17f8:	e51b300c 	ldr	r3, [fp, #-12]
    17fc:	e1a00003 	mov	r0, r3
    1800:	e24bd004 	sub	sp, fp, #4
    1804:	e8bd8800 	pop	{fp, pc}
    1808:	00002a58 	.word	0x00002a58
    180c:	00002a20 	.word	0x00002a20
    1810:	00002a80 	.word	0x00002a80
    1814:	00002a90 	.word	0x00002a90

00001818 <nulterminate>:
    1818:	e92d4800 	push	{fp, lr}
    181c:	e28db004 	add	fp, sp, #4
    1820:	e24dd020 	sub	sp, sp, #32
    1824:	e50b0020 	str	r0, [fp, #-32]	; 0xffffffe0
    1828:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
    182c:	e3530000 	cmp	r3, #0
    1830:	1a000001 	bne	183c <nulterminate+0x24>
    1834:	e3a03000 	mov	r3, #0
    1838:	ea00004b 	b	196c <nulterminate+0x154>
    183c:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
    1840:	e5933000 	ldr	r3, [r3]
    1844:	e2433001 	sub	r3, r3, #1
    1848:	e3530004 	cmp	r3, #4
    184c:	979ff103 	ldrls	pc, [pc, r3, lsl #2]
    1850:	ea000044 	b	1968 <nulterminate+0x150>
    1854:	00001868 	.word	0x00001868
    1858:	000018c8 	.word	0x000018c8
    185c:	000018f4 	.word	0x000018f4
    1860:	00001920 	.word	0x00001920
    1864:	0000194c 	.word	0x0000194c
    1868:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
    186c:	e50b301c 	str	r3, [fp, #-28]	; 0xffffffe4
    1870:	e3a03000 	mov	r3, #0
    1874:	e50b3008 	str	r3, [fp, #-8]
    1878:	ea00000a 	b	18a8 <nulterminate+0x90>
    187c:	e51b201c 	ldr	r2, [fp, #-28]	; 0xffffffe4
    1880:	e51b3008 	ldr	r3, [fp, #-8]
    1884:	e283300a 	add	r3, r3, #10
    1888:	e1a03103 	lsl	r3, r3, #2
    188c:	e0823003 	add	r3, r2, r3
    1890:	e5933004 	ldr	r3, [r3, #4]
    1894:	e3a02000 	mov	r2, #0
    1898:	e5c32000 	strb	r2, [r3]
    189c:	e51b3008 	ldr	r3, [fp, #-8]
    18a0:	e2833001 	add	r3, r3, #1
    18a4:	e50b3008 	str	r3, [fp, #-8]
    18a8:	e51b201c 	ldr	r2, [fp, #-28]	; 0xffffffe4
    18ac:	e51b3008 	ldr	r3, [fp, #-8]
    18b0:	e1a03103 	lsl	r3, r3, #2
    18b4:	e0823003 	add	r3, r2, r3
    18b8:	e5933004 	ldr	r3, [r3, #4]
    18bc:	e3530000 	cmp	r3, #0
    18c0:	1affffed 	bne	187c <nulterminate+0x64>
    18c4:	ea000027 	b	1968 <nulterminate+0x150>
    18c8:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
    18cc:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
    18d0:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
    18d4:	e5933004 	ldr	r3, [r3, #4]
    18d8:	e1a00003 	mov	r0, r3
    18dc:	ebffffcd 	bl	1818 <nulterminate>
    18e0:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
    18e4:	e593300c 	ldr	r3, [r3, #12]
    18e8:	e3a02000 	mov	r2, #0
    18ec:	e5c32000 	strb	r2, [r3]
    18f0:	ea00001c 	b	1968 <nulterminate+0x150>
    18f4:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
    18f8:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
    18fc:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
    1900:	e5933004 	ldr	r3, [r3, #4]
    1904:	e1a00003 	mov	r0, r3
    1908:	ebffffc2 	bl	1818 <nulterminate>
    190c:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
    1910:	e5933008 	ldr	r3, [r3, #8]
    1914:	e1a00003 	mov	r0, r3
    1918:	ebffffbe 	bl	1818 <nulterminate>
    191c:	ea000011 	b	1968 <nulterminate+0x150>
    1920:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
    1924:	e50b3010 	str	r3, [fp, #-16]
    1928:	e51b3010 	ldr	r3, [fp, #-16]
    192c:	e5933004 	ldr	r3, [r3, #4]
    1930:	e1a00003 	mov	r0, r3
    1934:	ebffffb7 	bl	1818 <nulterminate>
    1938:	e51b3010 	ldr	r3, [fp, #-16]
    193c:	e5933008 	ldr	r3, [r3, #8]
    1940:	e1a00003 	mov	r0, r3
    1944:	ebffffb3 	bl	1818 <nulterminate>
    1948:	ea000006 	b	1968 <nulterminate+0x150>
    194c:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
    1950:	e50b300c 	str	r3, [fp, #-12]
    1954:	e51b300c 	ldr	r3, [fp, #-12]
    1958:	e5933004 	ldr	r3, [r3, #4]
    195c:	e1a00003 	mov	r0, r3
    1960:	ebffffac 	bl	1818 <nulterminate>
    1964:	e1a00000 	nop			; (mov r0, r0)
    1968:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
    196c:	e1a00003 	mov	r0, r3
    1970:	e24bd004 	sub	sp, fp, #4
    1974:	e8bd8800 	pop	{fp, pc}

00001978 <strcpy>:
    1978:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
    197c:	e28db000 	add	fp, sp, #0
    1980:	e24dd014 	sub	sp, sp, #20
    1984:	e50b0010 	str	r0, [fp, #-16]
    1988:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
    198c:	e51b3010 	ldr	r3, [fp, #-16]
    1990:	e50b3008 	str	r3, [fp, #-8]
    1994:	e1a00000 	nop			; (mov r0, r0)
    1998:	e51b2014 	ldr	r2, [fp, #-20]	; 0xffffffec
    199c:	e2823001 	add	r3, r2, #1
    19a0:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
    19a4:	e51b3010 	ldr	r3, [fp, #-16]
    19a8:	e2831001 	add	r1, r3, #1
    19ac:	e50b1010 	str	r1, [fp, #-16]
    19b0:	e5d22000 	ldrb	r2, [r2]
    19b4:	e5c32000 	strb	r2, [r3]
    19b8:	e5d33000 	ldrb	r3, [r3]
    19bc:	e3530000 	cmp	r3, #0
    19c0:	1afffff4 	bne	1998 <strcpy+0x20>
    19c4:	e51b3008 	ldr	r3, [fp, #-8]
    19c8:	e1a00003 	mov	r0, r3
    19cc:	e28bd000 	add	sp, fp, #0
    19d0:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
    19d4:	e12fff1e 	bx	lr

000019d8 <strcmp>:
    19d8:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
    19dc:	e28db000 	add	fp, sp, #0
    19e0:	e24dd00c 	sub	sp, sp, #12
    19e4:	e50b0008 	str	r0, [fp, #-8]
    19e8:	e50b100c 	str	r1, [fp, #-12]
    19ec:	ea000005 	b	1a08 <strcmp+0x30>
    19f0:	e51b3008 	ldr	r3, [fp, #-8]
    19f4:	e2833001 	add	r3, r3, #1
    19f8:	e50b3008 	str	r3, [fp, #-8]
    19fc:	e51b300c 	ldr	r3, [fp, #-12]
    1a00:	e2833001 	add	r3, r3, #1
    1a04:	e50b300c 	str	r3, [fp, #-12]
    1a08:	e51b3008 	ldr	r3, [fp, #-8]
    1a0c:	e5d33000 	ldrb	r3, [r3]
    1a10:	e3530000 	cmp	r3, #0
    1a14:	0a000005 	beq	1a30 <strcmp+0x58>
    1a18:	e51b3008 	ldr	r3, [fp, #-8]
    1a1c:	e5d32000 	ldrb	r2, [r3]
    1a20:	e51b300c 	ldr	r3, [fp, #-12]
    1a24:	e5d33000 	ldrb	r3, [r3]
    1a28:	e1520003 	cmp	r2, r3
    1a2c:	0affffef 	beq	19f0 <strcmp+0x18>
    1a30:	e51b3008 	ldr	r3, [fp, #-8]
    1a34:	e5d33000 	ldrb	r3, [r3]
    1a38:	e1a02003 	mov	r2, r3
    1a3c:	e51b300c 	ldr	r3, [fp, #-12]
    1a40:	e5d33000 	ldrb	r3, [r3]
    1a44:	e0423003 	sub	r3, r2, r3
    1a48:	e1a00003 	mov	r0, r3
    1a4c:	e28bd000 	add	sp, fp, #0
    1a50:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
    1a54:	e12fff1e 	bx	lr

00001a58 <strlen>:
    1a58:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
    1a5c:	e28db000 	add	fp, sp, #0
    1a60:	e24dd014 	sub	sp, sp, #20
    1a64:	e50b0010 	str	r0, [fp, #-16]
    1a68:	e3a03000 	mov	r3, #0
    1a6c:	e50b3008 	str	r3, [fp, #-8]
    1a70:	ea000002 	b	1a80 <strlen+0x28>
    1a74:	e51b3008 	ldr	r3, [fp, #-8]
    1a78:	e2833001 	add	r3, r3, #1
    1a7c:	e50b3008 	str	r3, [fp, #-8]
    1a80:	e51b3008 	ldr	r3, [fp, #-8]
    1a84:	e51b2010 	ldr	r2, [fp, #-16]
    1a88:	e0823003 	add	r3, r2, r3
    1a8c:	e5d33000 	ldrb	r3, [r3]
    1a90:	e3530000 	cmp	r3, #0
    1a94:	1afffff6 	bne	1a74 <strlen+0x1c>
    1a98:	e51b3008 	ldr	r3, [fp, #-8]
    1a9c:	e1a00003 	mov	r0, r3
    1aa0:	e28bd000 	add	sp, fp, #0
    1aa4:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
    1aa8:	e12fff1e 	bx	lr

00001aac <memset>:
    1aac:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
    1ab0:	e28db000 	add	fp, sp, #0
    1ab4:	e24dd024 	sub	sp, sp, #36	; 0x24
    1ab8:	e50b0018 	str	r0, [fp, #-24]	; 0xffffffe8
    1abc:	e50b101c 	str	r1, [fp, #-28]	; 0xffffffe4
    1ac0:	e50b2020 	str	r2, [fp, #-32]	; 0xffffffe0
    1ac4:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
    1ac8:	e50b3008 	str	r3, [fp, #-8]
    1acc:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
    1ad0:	e54b300d 	strb	r3, [fp, #-13]
    1ad4:	e55b300d 	ldrb	r3, [fp, #-13]
    1ad8:	e1a02c03 	lsl	r2, r3, #24
    1adc:	e55b300d 	ldrb	r3, [fp, #-13]
    1ae0:	e1a03803 	lsl	r3, r3, #16
    1ae4:	e1822003 	orr	r2, r2, r3
    1ae8:	e55b300d 	ldrb	r3, [fp, #-13]
    1aec:	e1a03403 	lsl	r3, r3, #8
    1af0:	e1822003 	orr	r2, r2, r3
    1af4:	e55b300d 	ldrb	r3, [fp, #-13]
    1af8:	e1823003 	orr	r3, r2, r3
    1afc:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
    1b00:	ea000008 	b	1b28 <memset+0x7c>
    1b04:	e51b3008 	ldr	r3, [fp, #-8]
    1b08:	e55b200d 	ldrb	r2, [fp, #-13]
    1b0c:	e5c32000 	strb	r2, [r3]
    1b10:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
    1b14:	e2433001 	sub	r3, r3, #1
    1b18:	e50b3020 	str	r3, [fp, #-32]	; 0xffffffe0
    1b1c:	e51b3008 	ldr	r3, [fp, #-8]
    1b20:	e2833001 	add	r3, r3, #1
    1b24:	e50b3008 	str	r3, [fp, #-8]
    1b28:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
    1b2c:	e3530000 	cmp	r3, #0
    1b30:	0a000003 	beq	1b44 <memset+0x98>
    1b34:	e51b3008 	ldr	r3, [fp, #-8]
    1b38:	e2033003 	and	r3, r3, #3
    1b3c:	e3530000 	cmp	r3, #0
    1b40:	1affffef 	bne	1b04 <memset+0x58>
    1b44:	e51b3008 	ldr	r3, [fp, #-8]
    1b48:	e50b300c 	str	r3, [fp, #-12]
    1b4c:	ea000008 	b	1b74 <memset+0xc8>
    1b50:	e51b300c 	ldr	r3, [fp, #-12]
    1b54:	e51b2014 	ldr	r2, [fp, #-20]	; 0xffffffec
    1b58:	e5832000 	str	r2, [r3]
    1b5c:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
    1b60:	e2433004 	sub	r3, r3, #4
    1b64:	e50b3020 	str	r3, [fp, #-32]	; 0xffffffe0
    1b68:	e51b300c 	ldr	r3, [fp, #-12]
    1b6c:	e2833004 	add	r3, r3, #4
    1b70:	e50b300c 	str	r3, [fp, #-12]
    1b74:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
    1b78:	e3530003 	cmp	r3, #3
    1b7c:	8afffff3 	bhi	1b50 <memset+0xa4>
    1b80:	e51b300c 	ldr	r3, [fp, #-12]
    1b84:	e50b3008 	str	r3, [fp, #-8]
    1b88:	ea000008 	b	1bb0 <memset+0x104>
    1b8c:	e51b3008 	ldr	r3, [fp, #-8]
    1b90:	e55b200d 	ldrb	r2, [fp, #-13]
    1b94:	e5c32000 	strb	r2, [r3]
    1b98:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
    1b9c:	e2433001 	sub	r3, r3, #1
    1ba0:	e50b3020 	str	r3, [fp, #-32]	; 0xffffffe0
    1ba4:	e51b3008 	ldr	r3, [fp, #-8]
    1ba8:	e2833001 	add	r3, r3, #1
    1bac:	e50b3008 	str	r3, [fp, #-8]
    1bb0:	e51b3020 	ldr	r3, [fp, #-32]	; 0xffffffe0
    1bb4:	e3530000 	cmp	r3, #0
    1bb8:	1afffff3 	bne	1b8c <memset+0xe0>
    1bbc:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
    1bc0:	e1a00003 	mov	r0, r3
    1bc4:	e28bd000 	add	sp, fp, #0
    1bc8:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
    1bcc:	e12fff1e 	bx	lr

00001bd0 <strchr>:
    1bd0:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
    1bd4:	e28db000 	add	fp, sp, #0
    1bd8:	e24dd00c 	sub	sp, sp, #12
    1bdc:	e50b0008 	str	r0, [fp, #-8]
    1be0:	e1a03001 	mov	r3, r1
    1be4:	e54b3009 	strb	r3, [fp, #-9]
    1be8:	ea000009 	b	1c14 <strchr+0x44>
    1bec:	e51b3008 	ldr	r3, [fp, #-8]
    1bf0:	e5d33000 	ldrb	r3, [r3]
    1bf4:	e55b2009 	ldrb	r2, [fp, #-9]
    1bf8:	e1520003 	cmp	r2, r3
    1bfc:	1a000001 	bne	1c08 <strchr+0x38>
    1c00:	e51b3008 	ldr	r3, [fp, #-8]
    1c04:	ea000007 	b	1c28 <strchr+0x58>
    1c08:	e51b3008 	ldr	r3, [fp, #-8]
    1c0c:	e2833001 	add	r3, r3, #1
    1c10:	e50b3008 	str	r3, [fp, #-8]
    1c14:	e51b3008 	ldr	r3, [fp, #-8]
    1c18:	e5d33000 	ldrb	r3, [r3]
    1c1c:	e3530000 	cmp	r3, #0
    1c20:	1afffff1 	bne	1bec <strchr+0x1c>
    1c24:	e3a03000 	mov	r3, #0
    1c28:	e1a00003 	mov	r0, r3
    1c2c:	e28bd000 	add	sp, fp, #0
    1c30:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
    1c34:	e12fff1e 	bx	lr

00001c38 <gets>:
    1c38:	e92d4800 	push	{fp, lr}
    1c3c:	e28db004 	add	fp, sp, #4
    1c40:	e24dd018 	sub	sp, sp, #24
    1c44:	e50b0018 	str	r0, [fp, #-24]	; 0xffffffe8
    1c48:	e50b101c 	str	r1, [fp, #-28]	; 0xffffffe4
    1c4c:	e3a03000 	mov	r3, #0
    1c50:	e50b3008 	str	r3, [fp, #-8]
    1c54:	ea000016 	b	1cb4 <gets+0x7c>
    1c58:	e24b300d 	sub	r3, fp, #13
    1c5c:	e3a02001 	mov	r2, #1
    1c60:	e1a01003 	mov	r1, r3
    1c64:	e3a00000 	mov	r0, #0
    1c68:	eb00009b 	bl	1edc <read>
    1c6c:	e50b000c 	str	r0, [fp, #-12]
    1c70:	e51b300c 	ldr	r3, [fp, #-12]
    1c74:	e3530000 	cmp	r3, #0
    1c78:	da000013 	ble	1ccc <gets+0x94>
    1c7c:	e51b3008 	ldr	r3, [fp, #-8]
    1c80:	e2832001 	add	r2, r3, #1
    1c84:	e50b2008 	str	r2, [fp, #-8]
    1c88:	e1a02003 	mov	r2, r3
    1c8c:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
    1c90:	e0833002 	add	r3, r3, r2
    1c94:	e55b200d 	ldrb	r2, [fp, #-13]
    1c98:	e5c32000 	strb	r2, [r3]
    1c9c:	e55b300d 	ldrb	r3, [fp, #-13]
    1ca0:	e353000a 	cmp	r3, #10
    1ca4:	0a000009 	beq	1cd0 <gets+0x98>
    1ca8:	e55b300d 	ldrb	r3, [fp, #-13]
    1cac:	e353000d 	cmp	r3, #13
    1cb0:	0a000006 	beq	1cd0 <gets+0x98>
    1cb4:	e51b3008 	ldr	r3, [fp, #-8]
    1cb8:	e2833001 	add	r3, r3, #1
    1cbc:	e51b201c 	ldr	r2, [fp, #-28]	; 0xffffffe4
    1cc0:	e1520003 	cmp	r2, r3
    1cc4:	caffffe3 	bgt	1c58 <gets+0x20>
    1cc8:	ea000000 	b	1cd0 <gets+0x98>
    1ccc:	e1a00000 	nop			; (mov r0, r0)
    1cd0:	e51b3008 	ldr	r3, [fp, #-8]
    1cd4:	e51b2018 	ldr	r2, [fp, #-24]	; 0xffffffe8
    1cd8:	e0823003 	add	r3, r2, r3
    1cdc:	e3a02000 	mov	r2, #0
    1ce0:	e5c32000 	strb	r2, [r3]
    1ce4:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
    1ce8:	e1a00003 	mov	r0, r3
    1cec:	e24bd004 	sub	sp, fp, #4
    1cf0:	e8bd8800 	pop	{fp, pc}

00001cf4 <stat>:
    1cf4:	e92d4800 	push	{fp, lr}
    1cf8:	e28db004 	add	fp, sp, #4
    1cfc:	e24dd010 	sub	sp, sp, #16
    1d00:	e50b0010 	str	r0, [fp, #-16]
    1d04:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
    1d08:	e3a01000 	mov	r1, #0
    1d0c:	e51b0010 	ldr	r0, [fp, #-16]
    1d10:	eb00009e 	bl	1f90 <open>
    1d14:	e50b0008 	str	r0, [fp, #-8]
    1d18:	e51b3008 	ldr	r3, [fp, #-8]
    1d1c:	e3530000 	cmp	r3, #0
    1d20:	aa000001 	bge	1d2c <stat+0x38>
    1d24:	e3e03000 	mvn	r3, #0
    1d28:	ea000006 	b	1d48 <stat+0x54>
    1d2c:	e51b1014 	ldr	r1, [fp, #-20]	; 0xffffffec
    1d30:	e51b0008 	ldr	r0, [fp, #-8]
    1d34:	eb0000b0 	bl	1ffc <fstat>
    1d38:	e50b000c 	str	r0, [fp, #-12]
    1d3c:	e51b0008 	ldr	r0, [fp, #-8]
    1d40:	eb000077 	bl	1f24 <close>
    1d44:	e51b300c 	ldr	r3, [fp, #-12]
    1d48:	e1a00003 	mov	r0, r3
    1d4c:	e24bd004 	sub	sp, fp, #4
    1d50:	e8bd8800 	pop	{fp, pc}

00001d54 <atoi>:
    1d54:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
    1d58:	e28db000 	add	fp, sp, #0
    1d5c:	e24dd014 	sub	sp, sp, #20
    1d60:	e50b0010 	str	r0, [fp, #-16]
    1d64:	e3a03000 	mov	r3, #0
    1d68:	e50b3008 	str	r3, [fp, #-8]
    1d6c:	ea00000c 	b	1da4 <atoi+0x50>
    1d70:	e51b2008 	ldr	r2, [fp, #-8]
    1d74:	e1a03002 	mov	r3, r2
    1d78:	e1a03103 	lsl	r3, r3, #2
    1d7c:	e0833002 	add	r3, r3, r2
    1d80:	e1a03083 	lsl	r3, r3, #1
    1d84:	e1a01003 	mov	r1, r3
    1d88:	e51b3010 	ldr	r3, [fp, #-16]
    1d8c:	e2832001 	add	r2, r3, #1
    1d90:	e50b2010 	str	r2, [fp, #-16]
    1d94:	e5d33000 	ldrb	r3, [r3]
    1d98:	e0813003 	add	r3, r1, r3
    1d9c:	e2433030 	sub	r3, r3, #48	; 0x30
    1da0:	e50b3008 	str	r3, [fp, #-8]
    1da4:	e51b3010 	ldr	r3, [fp, #-16]
    1da8:	e5d33000 	ldrb	r3, [r3]
    1dac:	e353002f 	cmp	r3, #47	; 0x2f
    1db0:	9a000003 	bls	1dc4 <atoi+0x70>
    1db4:	e51b3010 	ldr	r3, [fp, #-16]
    1db8:	e5d33000 	ldrb	r3, [r3]
    1dbc:	e3530039 	cmp	r3, #57	; 0x39
    1dc0:	9affffea 	bls	1d70 <atoi+0x1c>
    1dc4:	e51b3008 	ldr	r3, [fp, #-8]
    1dc8:	e1a00003 	mov	r0, r3
    1dcc:	e28bd000 	add	sp, fp, #0
    1dd0:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
    1dd4:	e12fff1e 	bx	lr

00001dd8 <memmove>:
    1dd8:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
    1ddc:	e28db000 	add	fp, sp, #0
    1de0:	e24dd01c 	sub	sp, sp, #28
    1de4:	e50b0010 	str	r0, [fp, #-16]
    1de8:	e50b1014 	str	r1, [fp, #-20]	; 0xffffffec
    1dec:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
    1df0:	e51b3010 	ldr	r3, [fp, #-16]
    1df4:	e50b3008 	str	r3, [fp, #-8]
    1df8:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
    1dfc:	e50b300c 	str	r3, [fp, #-12]
    1e00:	ea000007 	b	1e24 <memmove+0x4c>
    1e04:	e51b200c 	ldr	r2, [fp, #-12]
    1e08:	e2823001 	add	r3, r2, #1
    1e0c:	e50b300c 	str	r3, [fp, #-12]
    1e10:	e51b3008 	ldr	r3, [fp, #-8]
    1e14:	e2831001 	add	r1, r3, #1
    1e18:	e50b1008 	str	r1, [fp, #-8]
    1e1c:	e5d22000 	ldrb	r2, [r2]
    1e20:	e5c32000 	strb	r2, [r3]
    1e24:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
    1e28:	e2432001 	sub	r2, r3, #1
    1e2c:	e50b2018 	str	r2, [fp, #-24]	; 0xffffffe8
    1e30:	e3530000 	cmp	r3, #0
    1e34:	cafffff2 	bgt	1e04 <memmove+0x2c>
    1e38:	e51b3010 	ldr	r3, [fp, #-16]
    1e3c:	e1a00003 	mov	r0, r3
    1e40:	e28bd000 	add	sp, fp, #0
    1e44:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
    1e48:	e12fff1e 	bx	lr

00001e4c <fork>:
    1e4c:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
    1e50:	e1a04003 	mov	r4, r3
    1e54:	e1a03002 	mov	r3, r2
    1e58:	e1a02001 	mov	r2, r1
    1e5c:	e1a01000 	mov	r1, r0
    1e60:	e3a00001 	mov	r0, #1
    1e64:	ef000000 	svc	0x00000000
    1e68:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
    1e6c:	e12fff1e 	bx	lr

00001e70 <exit>:
    1e70:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
    1e74:	e1a04003 	mov	r4, r3
    1e78:	e1a03002 	mov	r3, r2
    1e7c:	e1a02001 	mov	r2, r1
    1e80:	e1a01000 	mov	r1, r0
    1e84:	e3a00002 	mov	r0, #2
    1e88:	ef000000 	svc	0x00000000
    1e8c:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
    1e90:	e12fff1e 	bx	lr

00001e94 <wait>:
    1e94:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
    1e98:	e1a04003 	mov	r4, r3
    1e9c:	e1a03002 	mov	r3, r2
    1ea0:	e1a02001 	mov	r2, r1
    1ea4:	e1a01000 	mov	r1, r0
    1ea8:	e3a00003 	mov	r0, #3
    1eac:	ef000000 	svc	0x00000000
    1eb0:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
    1eb4:	e12fff1e 	bx	lr

00001eb8 <pipe>:
    1eb8:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
    1ebc:	e1a04003 	mov	r4, r3
    1ec0:	e1a03002 	mov	r3, r2
    1ec4:	e1a02001 	mov	r2, r1
    1ec8:	e1a01000 	mov	r1, r0
    1ecc:	e3a00004 	mov	r0, #4
    1ed0:	ef000000 	svc	0x00000000
    1ed4:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
    1ed8:	e12fff1e 	bx	lr

00001edc <read>:
    1edc:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
    1ee0:	e1a04003 	mov	r4, r3
    1ee4:	e1a03002 	mov	r3, r2
    1ee8:	e1a02001 	mov	r2, r1
    1eec:	e1a01000 	mov	r1, r0
    1ef0:	e3a00005 	mov	r0, #5
    1ef4:	ef000000 	svc	0x00000000
    1ef8:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
    1efc:	e12fff1e 	bx	lr

00001f00 <write>:
    1f00:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
    1f04:	e1a04003 	mov	r4, r3
    1f08:	e1a03002 	mov	r3, r2
    1f0c:	e1a02001 	mov	r2, r1
    1f10:	e1a01000 	mov	r1, r0
    1f14:	e3a00010 	mov	r0, #16
    1f18:	ef000000 	svc	0x00000000
    1f1c:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
    1f20:	e12fff1e 	bx	lr

00001f24 <close>:
    1f24:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
    1f28:	e1a04003 	mov	r4, r3
    1f2c:	e1a03002 	mov	r3, r2
    1f30:	e1a02001 	mov	r2, r1
    1f34:	e1a01000 	mov	r1, r0
    1f38:	e3a00015 	mov	r0, #21
    1f3c:	ef000000 	svc	0x00000000
    1f40:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
    1f44:	e12fff1e 	bx	lr

00001f48 <kill>:
    1f48:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
    1f4c:	e1a04003 	mov	r4, r3
    1f50:	e1a03002 	mov	r3, r2
    1f54:	e1a02001 	mov	r2, r1
    1f58:	e1a01000 	mov	r1, r0
    1f5c:	e3a00006 	mov	r0, #6
    1f60:	ef000000 	svc	0x00000000
    1f64:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
    1f68:	e12fff1e 	bx	lr

00001f6c <exec>:
    1f6c:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
    1f70:	e1a04003 	mov	r4, r3
    1f74:	e1a03002 	mov	r3, r2
    1f78:	e1a02001 	mov	r2, r1
    1f7c:	e1a01000 	mov	r1, r0
    1f80:	e3a00007 	mov	r0, #7
    1f84:	ef000000 	svc	0x00000000
    1f88:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
    1f8c:	e12fff1e 	bx	lr

00001f90 <open>:
    1f90:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
    1f94:	e1a04003 	mov	r4, r3
    1f98:	e1a03002 	mov	r3, r2
    1f9c:	e1a02001 	mov	r2, r1
    1fa0:	e1a01000 	mov	r1, r0
    1fa4:	e3a0000f 	mov	r0, #15
    1fa8:	ef000000 	svc	0x00000000
    1fac:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
    1fb0:	e12fff1e 	bx	lr

00001fb4 <mknod>:
    1fb4:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
    1fb8:	e1a04003 	mov	r4, r3
    1fbc:	e1a03002 	mov	r3, r2
    1fc0:	e1a02001 	mov	r2, r1
    1fc4:	e1a01000 	mov	r1, r0
    1fc8:	e3a00011 	mov	r0, #17
    1fcc:	ef000000 	svc	0x00000000
    1fd0:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
    1fd4:	e12fff1e 	bx	lr

00001fd8 <unlink>:
    1fd8:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
    1fdc:	e1a04003 	mov	r4, r3
    1fe0:	e1a03002 	mov	r3, r2
    1fe4:	e1a02001 	mov	r2, r1
    1fe8:	e1a01000 	mov	r1, r0
    1fec:	e3a00012 	mov	r0, #18
    1ff0:	ef000000 	svc	0x00000000
    1ff4:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
    1ff8:	e12fff1e 	bx	lr

00001ffc <fstat>:
    1ffc:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
    2000:	e1a04003 	mov	r4, r3
    2004:	e1a03002 	mov	r3, r2
    2008:	e1a02001 	mov	r2, r1
    200c:	e1a01000 	mov	r1, r0
    2010:	e3a00008 	mov	r0, #8
    2014:	ef000000 	svc	0x00000000
    2018:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
    201c:	e12fff1e 	bx	lr

00002020 <link>:
    2020:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
    2024:	e1a04003 	mov	r4, r3
    2028:	e1a03002 	mov	r3, r2
    202c:	e1a02001 	mov	r2, r1
    2030:	e1a01000 	mov	r1, r0
    2034:	e3a00013 	mov	r0, #19
    2038:	ef000000 	svc	0x00000000
    203c:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
    2040:	e12fff1e 	bx	lr

00002044 <mkdir>:
    2044:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
    2048:	e1a04003 	mov	r4, r3
    204c:	e1a03002 	mov	r3, r2
    2050:	e1a02001 	mov	r2, r1
    2054:	e1a01000 	mov	r1, r0
    2058:	e3a00014 	mov	r0, #20
    205c:	ef000000 	svc	0x00000000
    2060:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
    2064:	e12fff1e 	bx	lr

00002068 <chdir>:
    2068:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
    206c:	e1a04003 	mov	r4, r3
    2070:	e1a03002 	mov	r3, r2
    2074:	e1a02001 	mov	r2, r1
    2078:	e1a01000 	mov	r1, r0
    207c:	e3a00009 	mov	r0, #9
    2080:	ef000000 	svc	0x00000000
    2084:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
    2088:	e12fff1e 	bx	lr

0000208c <dup>:
    208c:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
    2090:	e1a04003 	mov	r4, r3
    2094:	e1a03002 	mov	r3, r2
    2098:	e1a02001 	mov	r2, r1
    209c:	e1a01000 	mov	r1, r0
    20a0:	e3a0000a 	mov	r0, #10
    20a4:	ef000000 	svc	0x00000000
    20a8:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
    20ac:	e12fff1e 	bx	lr

000020b0 <getpid>:
    20b0:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
    20b4:	e1a04003 	mov	r4, r3
    20b8:	e1a03002 	mov	r3, r2
    20bc:	e1a02001 	mov	r2, r1
    20c0:	e1a01000 	mov	r1, r0
    20c4:	e3a0000b 	mov	r0, #11
    20c8:	ef000000 	svc	0x00000000
    20cc:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
    20d0:	e12fff1e 	bx	lr

000020d4 <sbrk>:
    20d4:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
    20d8:	e1a04003 	mov	r4, r3
    20dc:	e1a03002 	mov	r3, r2
    20e0:	e1a02001 	mov	r2, r1
    20e4:	e1a01000 	mov	r1, r0
    20e8:	e3a0000c 	mov	r0, #12
    20ec:	ef000000 	svc	0x00000000
    20f0:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
    20f4:	e12fff1e 	bx	lr

000020f8 <sleep>:
    20f8:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
    20fc:	e1a04003 	mov	r4, r3
    2100:	e1a03002 	mov	r3, r2
    2104:	e1a02001 	mov	r2, r1
    2108:	e1a01000 	mov	r1, r0
    210c:	e3a0000d 	mov	r0, #13
    2110:	ef000000 	svc	0x00000000
    2114:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
    2118:	e12fff1e 	bx	lr

0000211c <uptime>:
    211c:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
    2120:	e1a04003 	mov	r4, r3
    2124:	e1a03002 	mov	r3, r2
    2128:	e1a02001 	mov	r2, r1
    212c:	e1a01000 	mov	r1, r0
    2130:	e3a0000e 	mov	r0, #14
    2134:	ef000000 	svc	0x00000000
    2138:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
    213c:	e12fff1e 	bx	lr

00002140 <disproc>:
    2140:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
    2144:	e1a04003 	mov	r4, r3
    2148:	e1a03002 	mov	r3, r2
    214c:	e1a02001 	mov	r2, r1
    2150:	e1a01000 	mov	r1, r0
    2154:	e3a00016 	mov	r0, #22
    2158:	ef000000 	svc	0x00000000
    215c:	e49d4004 	pop	{r4}		; (ldr r4, [sp], #4)
    2160:	e12fff1e 	bx	lr

00002164 <putc>:
    2164:	e92d4800 	push	{fp, lr}
    2168:	e28db004 	add	fp, sp, #4
    216c:	e24dd008 	sub	sp, sp, #8
    2170:	e50b0008 	str	r0, [fp, #-8]
    2174:	e1a03001 	mov	r3, r1
    2178:	e54b3009 	strb	r3, [fp, #-9]
    217c:	e24b3009 	sub	r3, fp, #9
    2180:	e3a02001 	mov	r2, #1
    2184:	e1a01003 	mov	r1, r3
    2188:	e51b0008 	ldr	r0, [fp, #-8]
    218c:	ebffff5b 	bl	1f00 <write>
    2190:	e1a00000 	nop			; (mov r0, r0)
    2194:	e24bd004 	sub	sp, fp, #4
    2198:	e8bd8800 	pop	{fp, pc}

0000219c <printint>:
    219c:	e92d4800 	push	{fp, lr}
    21a0:	e28db004 	add	fp, sp, #4
    21a4:	e24dd030 	sub	sp, sp, #48	; 0x30
    21a8:	e50b0028 	str	r0, [fp, #-40]	; 0xffffffd8
    21ac:	e50b102c 	str	r1, [fp, #-44]	; 0xffffffd4
    21b0:	e50b2030 	str	r2, [fp, #-48]	; 0xffffffd0
    21b4:	e50b3034 	str	r3, [fp, #-52]	; 0xffffffcc
    21b8:	e3a03000 	mov	r3, #0
    21bc:	e50b300c 	str	r3, [fp, #-12]
    21c0:	e51b3034 	ldr	r3, [fp, #-52]	; 0xffffffcc
    21c4:	e3530000 	cmp	r3, #0
    21c8:	0a000008 	beq	21f0 <printint+0x54>
    21cc:	e51b302c 	ldr	r3, [fp, #-44]	; 0xffffffd4
    21d0:	e3530000 	cmp	r3, #0
    21d4:	aa000005 	bge	21f0 <printint+0x54>
    21d8:	e3a03001 	mov	r3, #1
    21dc:	e50b300c 	str	r3, [fp, #-12]
    21e0:	e51b302c 	ldr	r3, [fp, #-44]	; 0xffffffd4
    21e4:	e2633000 	rsb	r3, r3, #0
    21e8:	e50b3010 	str	r3, [fp, #-16]
    21ec:	ea000001 	b	21f8 <printint+0x5c>
    21f0:	e51b302c 	ldr	r3, [fp, #-44]	; 0xffffffd4
    21f4:	e50b3010 	str	r3, [fp, #-16]
    21f8:	e3a03000 	mov	r3, #0
    21fc:	e50b3008 	str	r3, [fp, #-8]
    2200:	e51b2030 	ldr	r2, [fp, #-48]	; 0xffffffd0
    2204:	e51b3010 	ldr	r3, [fp, #-16]
    2208:	e1a01002 	mov	r1, r2
    220c:	e1a00003 	mov	r0, r3
    2210:	eb0001d5 	bl	296c <__aeabi_uidivmod>
    2214:	e1a03001 	mov	r3, r1
    2218:	e1a01003 	mov	r1, r3
    221c:	e51b3008 	ldr	r3, [fp, #-8]
    2220:	e2832001 	add	r2, r3, #1
    2224:	e50b2008 	str	r2, [fp, #-8]
    2228:	e59f20a0 	ldr	r2, [pc, #160]	; 22d0 <printint+0x134>
    222c:	e7d22001 	ldrb	r2, [r2, r1]
    2230:	e2433004 	sub	r3, r3, #4
    2234:	e083300b 	add	r3, r3, fp
    2238:	e543201c 	strb	r2, [r3, #-28]	; 0xffffffe4
    223c:	e51b3030 	ldr	r3, [fp, #-48]	; 0xffffffd0
    2240:	e1a01003 	mov	r1, r3
    2244:	e51b0010 	ldr	r0, [fp, #-16]
    2248:	eb00018a 	bl	2878 <__udivsi3>
    224c:	e1a03000 	mov	r3, r0
    2250:	e50b3010 	str	r3, [fp, #-16]
    2254:	e51b3010 	ldr	r3, [fp, #-16]
    2258:	e3530000 	cmp	r3, #0
    225c:	1affffe7 	bne	2200 <printint+0x64>
    2260:	e51b300c 	ldr	r3, [fp, #-12]
    2264:	e3530000 	cmp	r3, #0
    2268:	0a00000e 	beq	22a8 <printint+0x10c>
    226c:	e51b3008 	ldr	r3, [fp, #-8]
    2270:	e2832001 	add	r2, r3, #1
    2274:	e50b2008 	str	r2, [fp, #-8]
    2278:	e2433004 	sub	r3, r3, #4
    227c:	e083300b 	add	r3, r3, fp
    2280:	e3a0202d 	mov	r2, #45	; 0x2d
    2284:	e543201c 	strb	r2, [r3, #-28]	; 0xffffffe4
    2288:	ea000006 	b	22a8 <printint+0x10c>
    228c:	e24b2020 	sub	r2, fp, #32
    2290:	e51b3008 	ldr	r3, [fp, #-8]
    2294:	e0823003 	add	r3, r2, r3
    2298:	e5d33000 	ldrb	r3, [r3]
    229c:	e1a01003 	mov	r1, r3
    22a0:	e51b0028 	ldr	r0, [fp, #-40]	; 0xffffffd8
    22a4:	ebffffae 	bl	2164 <putc>
    22a8:	e51b3008 	ldr	r3, [fp, #-8]
    22ac:	e2433001 	sub	r3, r3, #1
    22b0:	e50b3008 	str	r3, [fp, #-8]
    22b4:	e51b3008 	ldr	r3, [fp, #-8]
    22b8:	e3530000 	cmp	r3, #0
    22bc:	aafffff2 	bge	228c <printint+0xf0>
    22c0:	e1a00000 	nop			; (mov r0, r0)
    22c4:	e1a00000 	nop			; (mov r0, r0)
    22c8:	e24bd004 	sub	sp, fp, #4
    22cc:	e8bd8800 	pop	{fp, pc}
    22d0:	00002ab0 	.word	0x00002ab0

000022d4 <printf>:
    22d4:	e92d000e 	push	{r1, r2, r3}
    22d8:	e92d4800 	push	{fp, lr}
    22dc:	e28db004 	add	fp, sp, #4
    22e0:	e24dd024 	sub	sp, sp, #36	; 0x24
    22e4:	e50b0024 	str	r0, [fp, #-36]	; 0xffffffdc
    22e8:	e3a03000 	mov	r3, #0
    22ec:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
    22f0:	e28b3008 	add	r3, fp, #8
    22f4:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
    22f8:	e3a03000 	mov	r3, #0
    22fc:	e50b3010 	str	r3, [fp, #-16]
    2300:	ea000074 	b	24d8 <printf+0x204>
    2304:	e59b2004 	ldr	r2, [fp, #4]
    2308:	e51b3010 	ldr	r3, [fp, #-16]
    230c:	e0823003 	add	r3, r2, r3
    2310:	e5d33000 	ldrb	r3, [r3]
    2314:	e50b301c 	str	r3, [fp, #-28]	; 0xffffffe4
    2318:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
    231c:	e3530000 	cmp	r3, #0
    2320:	1a00000b 	bne	2354 <printf+0x80>
    2324:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
    2328:	e3530025 	cmp	r3, #37	; 0x25
    232c:	1a000002 	bne	233c <printf+0x68>
    2330:	e3a03025 	mov	r3, #37	; 0x25
    2334:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
    2338:	ea000063 	b	24cc <printf+0x1f8>
    233c:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
    2340:	e6ef3073 	uxtb	r3, r3
    2344:	e1a01003 	mov	r1, r3
    2348:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
    234c:	ebffff84 	bl	2164 <putc>
    2350:	ea00005d 	b	24cc <printf+0x1f8>
    2354:	e51b3014 	ldr	r3, [fp, #-20]	; 0xffffffec
    2358:	e3530025 	cmp	r3, #37	; 0x25
    235c:	1a00005a 	bne	24cc <printf+0x1f8>
    2360:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
    2364:	e3530064 	cmp	r3, #100	; 0x64
    2368:	1a00000a 	bne	2398 <printf+0xc4>
    236c:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
    2370:	e5933000 	ldr	r3, [r3]
    2374:	e1a01003 	mov	r1, r3
    2378:	e3a03001 	mov	r3, #1
    237c:	e3a0200a 	mov	r2, #10
    2380:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
    2384:	ebffff84 	bl	219c <printint>
    2388:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
    238c:	e2833004 	add	r3, r3, #4
    2390:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
    2394:	ea00004a 	b	24c4 <printf+0x1f0>
    2398:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
    239c:	e3530078 	cmp	r3, #120	; 0x78
    23a0:	0a000002 	beq	23b0 <printf+0xdc>
    23a4:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
    23a8:	e3530070 	cmp	r3, #112	; 0x70
    23ac:	1a00000a 	bne	23dc <printf+0x108>
    23b0:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
    23b4:	e5933000 	ldr	r3, [r3]
    23b8:	e1a01003 	mov	r1, r3
    23bc:	e3a03000 	mov	r3, #0
    23c0:	e3a02010 	mov	r2, #16
    23c4:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
    23c8:	ebffff73 	bl	219c <printint>
    23cc:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
    23d0:	e2833004 	add	r3, r3, #4
    23d4:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
    23d8:	ea000039 	b	24c4 <printf+0x1f0>
    23dc:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
    23e0:	e3530073 	cmp	r3, #115	; 0x73
    23e4:	1a000018 	bne	244c <printf+0x178>
    23e8:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
    23ec:	e5933000 	ldr	r3, [r3]
    23f0:	e50b300c 	str	r3, [fp, #-12]
    23f4:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
    23f8:	e2833004 	add	r3, r3, #4
    23fc:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
    2400:	e51b300c 	ldr	r3, [fp, #-12]
    2404:	e3530000 	cmp	r3, #0
    2408:	1a00000a 	bne	2438 <printf+0x164>
    240c:	e59f30f4 	ldr	r3, [pc, #244]	; 2508 <printf+0x234>
    2410:	e50b300c 	str	r3, [fp, #-12]
    2414:	ea000007 	b	2438 <printf+0x164>
    2418:	e51b300c 	ldr	r3, [fp, #-12]
    241c:	e5d33000 	ldrb	r3, [r3]
    2420:	e1a01003 	mov	r1, r3
    2424:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
    2428:	ebffff4d 	bl	2164 <putc>
    242c:	e51b300c 	ldr	r3, [fp, #-12]
    2430:	e2833001 	add	r3, r3, #1
    2434:	e50b300c 	str	r3, [fp, #-12]
    2438:	e51b300c 	ldr	r3, [fp, #-12]
    243c:	e5d33000 	ldrb	r3, [r3]
    2440:	e3530000 	cmp	r3, #0
    2444:	1afffff3 	bne	2418 <printf+0x144>
    2448:	ea00001d 	b	24c4 <printf+0x1f0>
    244c:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
    2450:	e3530063 	cmp	r3, #99	; 0x63
    2454:	1a000009 	bne	2480 <printf+0x1ac>
    2458:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
    245c:	e5933000 	ldr	r3, [r3]
    2460:	e6ef3073 	uxtb	r3, r3
    2464:	e1a01003 	mov	r1, r3
    2468:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
    246c:	ebffff3c 	bl	2164 <putc>
    2470:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
    2474:	e2833004 	add	r3, r3, #4
    2478:	e50b3018 	str	r3, [fp, #-24]	; 0xffffffe8
    247c:	ea000010 	b	24c4 <printf+0x1f0>
    2480:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
    2484:	e3530025 	cmp	r3, #37	; 0x25
    2488:	1a000005 	bne	24a4 <printf+0x1d0>
    248c:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
    2490:	e6ef3073 	uxtb	r3, r3
    2494:	e1a01003 	mov	r1, r3
    2498:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
    249c:	ebffff30 	bl	2164 <putc>
    24a0:	ea000007 	b	24c4 <printf+0x1f0>
    24a4:	e3a01025 	mov	r1, #37	; 0x25
    24a8:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
    24ac:	ebffff2c 	bl	2164 <putc>
    24b0:	e51b301c 	ldr	r3, [fp, #-28]	; 0xffffffe4
    24b4:	e6ef3073 	uxtb	r3, r3
    24b8:	e1a01003 	mov	r1, r3
    24bc:	e51b0024 	ldr	r0, [fp, #-36]	; 0xffffffdc
    24c0:	ebffff27 	bl	2164 <putc>
    24c4:	e3a03000 	mov	r3, #0
    24c8:	e50b3014 	str	r3, [fp, #-20]	; 0xffffffec
    24cc:	e51b3010 	ldr	r3, [fp, #-16]
    24d0:	e2833001 	add	r3, r3, #1
    24d4:	e50b3010 	str	r3, [fp, #-16]
    24d8:	e59b2004 	ldr	r2, [fp, #4]
    24dc:	e51b3010 	ldr	r3, [fp, #-16]
    24e0:	e0823003 	add	r3, r2, r3
    24e4:	e5d33000 	ldrb	r3, [r3]
    24e8:	e3530000 	cmp	r3, #0
    24ec:	1affff84 	bne	2304 <printf+0x30>
    24f0:	e1a00000 	nop			; (mov r0, r0)
    24f4:	e1a00000 	nop			; (mov r0, r0)
    24f8:	e24bd004 	sub	sp, fp, #4
    24fc:	e8bd4800 	pop	{fp, lr}
    2500:	e28dd00c 	add	sp, sp, #12
    2504:	e12fff1e 	bx	lr
    2508:	00002a98 	.word	0x00002a98

0000250c <free>:
    250c:	e52db004 	push	{fp}		; (str fp, [sp, #-4]!)
    2510:	e28db000 	add	fp, sp, #0
    2514:	e24dd014 	sub	sp, sp, #20
    2518:	e50b0010 	str	r0, [fp, #-16]
    251c:	e51b3010 	ldr	r3, [fp, #-16]
    2520:	e2433008 	sub	r3, r3, #8
    2524:	e50b300c 	str	r3, [fp, #-12]
    2528:	e59f3154 	ldr	r3, [pc, #340]	; 2684 <free+0x178>
    252c:	e5933000 	ldr	r3, [r3]
    2530:	e50b3008 	str	r3, [fp, #-8]
    2534:	ea000010 	b	257c <free+0x70>
    2538:	e51b3008 	ldr	r3, [fp, #-8]
    253c:	e5933000 	ldr	r3, [r3]
    2540:	e51b2008 	ldr	r2, [fp, #-8]
    2544:	e1520003 	cmp	r2, r3
    2548:	3a000008 	bcc	2570 <free+0x64>
    254c:	e51b200c 	ldr	r2, [fp, #-12]
    2550:	e51b3008 	ldr	r3, [fp, #-8]
    2554:	e1520003 	cmp	r2, r3
    2558:	8a000010 	bhi	25a0 <free+0x94>
    255c:	e51b3008 	ldr	r3, [fp, #-8]
    2560:	e5933000 	ldr	r3, [r3]
    2564:	e51b200c 	ldr	r2, [fp, #-12]
    2568:	e1520003 	cmp	r2, r3
    256c:	3a00000b 	bcc	25a0 <free+0x94>
    2570:	e51b3008 	ldr	r3, [fp, #-8]
    2574:	e5933000 	ldr	r3, [r3]
    2578:	e50b3008 	str	r3, [fp, #-8]
    257c:	e51b200c 	ldr	r2, [fp, #-12]
    2580:	e51b3008 	ldr	r3, [fp, #-8]
    2584:	e1520003 	cmp	r2, r3
    2588:	9affffea 	bls	2538 <free+0x2c>
    258c:	e51b3008 	ldr	r3, [fp, #-8]
    2590:	e5933000 	ldr	r3, [r3]
    2594:	e51b200c 	ldr	r2, [fp, #-12]
    2598:	e1520003 	cmp	r2, r3
    259c:	2affffe5 	bcs	2538 <free+0x2c>
    25a0:	e51b300c 	ldr	r3, [fp, #-12]
    25a4:	e5933004 	ldr	r3, [r3, #4]
    25a8:	e1a03183 	lsl	r3, r3, #3
    25ac:	e51b200c 	ldr	r2, [fp, #-12]
    25b0:	e0822003 	add	r2, r2, r3
    25b4:	e51b3008 	ldr	r3, [fp, #-8]
    25b8:	e5933000 	ldr	r3, [r3]
    25bc:	e1520003 	cmp	r2, r3
    25c0:	1a00000d 	bne	25fc <free+0xf0>
    25c4:	e51b300c 	ldr	r3, [fp, #-12]
    25c8:	e5932004 	ldr	r2, [r3, #4]
    25cc:	e51b3008 	ldr	r3, [fp, #-8]
    25d0:	e5933000 	ldr	r3, [r3]
    25d4:	e5933004 	ldr	r3, [r3, #4]
    25d8:	e0822003 	add	r2, r2, r3
    25dc:	e51b300c 	ldr	r3, [fp, #-12]
    25e0:	e5832004 	str	r2, [r3, #4]
    25e4:	e51b3008 	ldr	r3, [fp, #-8]
    25e8:	e5933000 	ldr	r3, [r3]
    25ec:	e5932000 	ldr	r2, [r3]
    25f0:	e51b300c 	ldr	r3, [fp, #-12]
    25f4:	e5832000 	str	r2, [r3]
    25f8:	ea000003 	b	260c <free+0x100>
    25fc:	e51b3008 	ldr	r3, [fp, #-8]
    2600:	e5932000 	ldr	r2, [r3]
    2604:	e51b300c 	ldr	r3, [fp, #-12]
    2608:	e5832000 	str	r2, [r3]
    260c:	e51b3008 	ldr	r3, [fp, #-8]
    2610:	e5933004 	ldr	r3, [r3, #4]
    2614:	e1a03183 	lsl	r3, r3, #3
    2618:	e51b2008 	ldr	r2, [fp, #-8]
    261c:	e0823003 	add	r3, r2, r3
    2620:	e51b200c 	ldr	r2, [fp, #-12]
    2624:	e1520003 	cmp	r2, r3
    2628:	1a00000b 	bne	265c <free+0x150>
    262c:	e51b3008 	ldr	r3, [fp, #-8]
    2630:	e5932004 	ldr	r2, [r3, #4]
    2634:	e51b300c 	ldr	r3, [fp, #-12]
    2638:	e5933004 	ldr	r3, [r3, #4]
    263c:	e0822003 	add	r2, r2, r3
    2640:	e51b3008 	ldr	r3, [fp, #-8]
    2644:	e5832004 	str	r2, [r3, #4]
    2648:	e51b300c 	ldr	r3, [fp, #-12]
    264c:	e5932000 	ldr	r2, [r3]
    2650:	e51b3008 	ldr	r3, [fp, #-8]
    2654:	e5832000 	str	r2, [r3]
    2658:	ea000002 	b	2668 <free+0x15c>
    265c:	e51b3008 	ldr	r3, [fp, #-8]
    2660:	e51b200c 	ldr	r2, [fp, #-12]
    2664:	e5832000 	str	r2, [r3]
    2668:	e59f2014 	ldr	r2, [pc, #20]	; 2684 <free+0x178>
    266c:	e51b3008 	ldr	r3, [fp, #-8]
    2670:	e5823000 	str	r3, [r2]
    2674:	e1a00000 	nop			; (mov r0, r0)
    2678:	e28bd000 	add	sp, fp, #0
    267c:	e49db004 	pop	{fp}		; (ldr fp, [sp], #4)
    2680:	e12fff1e 	bx	lr
    2684:	00002b40 	.word	0x00002b40

00002688 <morecore>:
    2688:	e92d4800 	push	{fp, lr}
    268c:	e28db004 	add	fp, sp, #4
    2690:	e24dd010 	sub	sp, sp, #16
    2694:	e50b0010 	str	r0, [fp, #-16]
    2698:	e51b3010 	ldr	r3, [fp, #-16]
    269c:	e3530a01 	cmp	r3, #4096	; 0x1000
    26a0:	2a000001 	bcs	26ac <morecore+0x24>
    26a4:	e3a03a01 	mov	r3, #4096	; 0x1000
    26a8:	e50b3010 	str	r3, [fp, #-16]
    26ac:	e51b3010 	ldr	r3, [fp, #-16]
    26b0:	e1a03183 	lsl	r3, r3, #3
    26b4:	e1a00003 	mov	r0, r3
    26b8:	ebfffe85 	bl	20d4 <sbrk>
    26bc:	e50b0008 	str	r0, [fp, #-8]
    26c0:	e51b3008 	ldr	r3, [fp, #-8]
    26c4:	e3730001 	cmn	r3, #1
    26c8:	1a000001 	bne	26d4 <morecore+0x4c>
    26cc:	e3a03000 	mov	r3, #0
    26d0:	ea00000a 	b	2700 <morecore+0x78>
    26d4:	e51b3008 	ldr	r3, [fp, #-8]
    26d8:	e50b300c 	str	r3, [fp, #-12]
    26dc:	e51b300c 	ldr	r3, [fp, #-12]
    26e0:	e51b2010 	ldr	r2, [fp, #-16]
    26e4:	e5832004 	str	r2, [r3, #4]
    26e8:	e51b300c 	ldr	r3, [fp, #-12]
    26ec:	e2833008 	add	r3, r3, #8
    26f0:	e1a00003 	mov	r0, r3
    26f4:	ebffff84 	bl	250c <free>
    26f8:	e59f300c 	ldr	r3, [pc, #12]	; 270c <morecore+0x84>
    26fc:	e5933000 	ldr	r3, [r3]
    2700:	e1a00003 	mov	r0, r3
    2704:	e24bd004 	sub	sp, fp, #4
    2708:	e8bd8800 	pop	{fp, pc}
    270c:	00002b40 	.word	0x00002b40

00002710 <malloc>:
    2710:	e92d4800 	push	{fp, lr}
    2714:	e28db004 	add	fp, sp, #4
    2718:	e24dd018 	sub	sp, sp, #24
    271c:	e50b0018 	str	r0, [fp, #-24]	; 0xffffffe8
    2720:	e51b3018 	ldr	r3, [fp, #-24]	; 0xffffffe8
    2724:	e2833007 	add	r3, r3, #7
    2728:	e1a031a3 	lsr	r3, r3, #3
    272c:	e2833001 	add	r3, r3, #1
    2730:	e50b3010 	str	r3, [fp, #-16]
    2734:	e59f3134 	ldr	r3, [pc, #308]	; 2870 <malloc+0x160>
    2738:	e5933000 	ldr	r3, [r3]
    273c:	e50b300c 	str	r3, [fp, #-12]
    2740:	e51b300c 	ldr	r3, [fp, #-12]
    2744:	e3530000 	cmp	r3, #0
    2748:	1a00000b 	bne	277c <malloc+0x6c>
    274c:	e59f3120 	ldr	r3, [pc, #288]	; 2874 <malloc+0x164>
    2750:	e50b300c 	str	r3, [fp, #-12]
    2754:	e59f2114 	ldr	r2, [pc, #276]	; 2870 <malloc+0x160>
    2758:	e51b300c 	ldr	r3, [fp, #-12]
    275c:	e5823000 	str	r3, [r2]
    2760:	e59f3108 	ldr	r3, [pc, #264]	; 2870 <malloc+0x160>
    2764:	e5933000 	ldr	r3, [r3]
    2768:	e59f2104 	ldr	r2, [pc, #260]	; 2874 <malloc+0x164>
    276c:	e5823000 	str	r3, [r2]
    2770:	e59f30fc 	ldr	r3, [pc, #252]	; 2874 <malloc+0x164>
    2774:	e3a02000 	mov	r2, #0
    2778:	e5832004 	str	r2, [r3, #4]
    277c:	e51b300c 	ldr	r3, [fp, #-12]
    2780:	e5933000 	ldr	r3, [r3]
    2784:	e50b3008 	str	r3, [fp, #-8]
    2788:	e51b3008 	ldr	r3, [fp, #-8]
    278c:	e5933004 	ldr	r3, [r3, #4]
    2790:	e51b2010 	ldr	r2, [fp, #-16]
    2794:	e1520003 	cmp	r2, r3
    2798:	8a00001e 	bhi	2818 <malloc+0x108>
    279c:	e51b3008 	ldr	r3, [fp, #-8]
    27a0:	e5933004 	ldr	r3, [r3, #4]
    27a4:	e51b2010 	ldr	r2, [fp, #-16]
    27a8:	e1520003 	cmp	r2, r3
    27ac:	1a000004 	bne	27c4 <malloc+0xb4>
    27b0:	e51b3008 	ldr	r3, [fp, #-8]
    27b4:	e5932000 	ldr	r2, [r3]
    27b8:	e51b300c 	ldr	r3, [fp, #-12]
    27bc:	e5832000 	str	r2, [r3]
    27c0:	ea00000e 	b	2800 <malloc+0xf0>
    27c4:	e51b3008 	ldr	r3, [fp, #-8]
    27c8:	e5932004 	ldr	r2, [r3, #4]
    27cc:	e51b3010 	ldr	r3, [fp, #-16]
    27d0:	e0422003 	sub	r2, r2, r3
    27d4:	e51b3008 	ldr	r3, [fp, #-8]
    27d8:	e5832004 	str	r2, [r3, #4]
    27dc:	e51b3008 	ldr	r3, [fp, #-8]
    27e0:	e5933004 	ldr	r3, [r3, #4]
    27e4:	e1a03183 	lsl	r3, r3, #3
    27e8:	e51b2008 	ldr	r2, [fp, #-8]
    27ec:	e0823003 	add	r3, r2, r3
    27f0:	e50b3008 	str	r3, [fp, #-8]
    27f4:	e51b3008 	ldr	r3, [fp, #-8]
    27f8:	e51b2010 	ldr	r2, [fp, #-16]
    27fc:	e5832004 	str	r2, [r3, #4]
    2800:	e59f2068 	ldr	r2, [pc, #104]	; 2870 <malloc+0x160>
    2804:	e51b300c 	ldr	r3, [fp, #-12]
    2808:	e5823000 	str	r3, [r2]
    280c:	e51b3008 	ldr	r3, [fp, #-8]
    2810:	e2833008 	add	r3, r3, #8
    2814:	ea000012 	b	2864 <malloc+0x154>
    2818:	e59f3050 	ldr	r3, [pc, #80]	; 2870 <malloc+0x160>
    281c:	e5933000 	ldr	r3, [r3]
    2820:	e51b2008 	ldr	r2, [fp, #-8]
    2824:	e1520003 	cmp	r2, r3
    2828:	1a000007 	bne	284c <malloc+0x13c>
    282c:	e51b0010 	ldr	r0, [fp, #-16]
    2830:	ebffff94 	bl	2688 <morecore>
    2834:	e50b0008 	str	r0, [fp, #-8]
    2838:	e51b3008 	ldr	r3, [fp, #-8]
    283c:	e3530000 	cmp	r3, #0
    2840:	1a000001 	bne	284c <malloc+0x13c>
    2844:	e3a03000 	mov	r3, #0
    2848:	ea000005 	b	2864 <malloc+0x154>
    284c:	e51b3008 	ldr	r3, [fp, #-8]
    2850:	e50b300c 	str	r3, [fp, #-12]
    2854:	e51b3008 	ldr	r3, [fp, #-8]
    2858:	e5933000 	ldr	r3, [r3]
    285c:	e50b3008 	str	r3, [fp, #-8]
    2860:	eaffffc8 	b	2788 <malloc+0x78>
    2864:	e1a00003 	mov	r0, r3
    2868:	e24bd004 	sub	sp, fp, #4
    286c:	e8bd8800 	pop	{fp, pc}
    2870:	00002b40 	.word	0x00002b40
    2874:	00002b38 	.word	0x00002b38

00002878 <__udivsi3>:
    2878:	e2512001 	subs	r2, r1, #1
    287c:	012fff1e 	bxeq	lr
    2880:	3a000036 	bcc	2960 <__udivsi3+0xe8>
    2884:	e1500001 	cmp	r0, r1
    2888:	9a000022 	bls	2918 <__udivsi3+0xa0>
    288c:	e1110002 	tst	r1, r2
    2890:	0a000023 	beq	2924 <__udivsi3+0xac>
    2894:	e311020e 	tst	r1, #-536870912	; 0xe0000000
    2898:	01a01181 	lsleq	r1, r1, #3
    289c:	03a03008 	moveq	r3, #8
    28a0:	13a03001 	movne	r3, #1
    28a4:	e3510201 	cmp	r1, #268435456	; 0x10000000
    28a8:	31510000 	cmpcc	r1, r0
    28ac:	31a01201 	lslcc	r1, r1, #4
    28b0:	31a03203 	lslcc	r3, r3, #4
    28b4:	3afffffa 	bcc	28a4 <__udivsi3+0x2c>
    28b8:	e3510102 	cmp	r1, #-2147483648	; 0x80000000
    28bc:	31510000 	cmpcc	r1, r0
    28c0:	31a01081 	lslcc	r1, r1, #1
    28c4:	31a03083 	lslcc	r3, r3, #1
    28c8:	3afffffa 	bcc	28b8 <__udivsi3+0x40>
    28cc:	e3a02000 	mov	r2, #0
    28d0:	e1500001 	cmp	r0, r1
    28d4:	20400001 	subcs	r0, r0, r1
    28d8:	21822003 	orrcs	r2, r2, r3
    28dc:	e15000a1 	cmp	r0, r1, lsr #1
    28e0:	204000a1 	subcs	r0, r0, r1, lsr #1
    28e4:	218220a3 	orrcs	r2, r2, r3, lsr #1
    28e8:	e1500121 	cmp	r0, r1, lsr #2
    28ec:	20400121 	subcs	r0, r0, r1, lsr #2
    28f0:	21822123 	orrcs	r2, r2, r3, lsr #2
    28f4:	e15001a1 	cmp	r0, r1, lsr #3
    28f8:	204001a1 	subcs	r0, r0, r1, lsr #3
    28fc:	218221a3 	orrcs	r2, r2, r3, lsr #3
    2900:	e3500000 	cmp	r0, #0
    2904:	11b03223 	lsrsne	r3, r3, #4
    2908:	11a01221 	lsrne	r1, r1, #4
    290c:	1affffef 	bne	28d0 <__udivsi3+0x58>
    2910:	e1a00002 	mov	r0, r2
    2914:	e12fff1e 	bx	lr
    2918:	03a00001 	moveq	r0, #1
    291c:	13a00000 	movne	r0, #0
    2920:	e12fff1e 	bx	lr
    2924:	e3510801 	cmp	r1, #65536	; 0x10000
    2928:	21a01821 	lsrcs	r1, r1, #16
    292c:	23a02010 	movcs	r2, #16
    2930:	33a02000 	movcc	r2, #0
    2934:	e3510c01 	cmp	r1, #256	; 0x100
    2938:	21a01421 	lsrcs	r1, r1, #8
    293c:	22822008 	addcs	r2, r2, #8
    2940:	e3510010 	cmp	r1, #16
    2944:	21a01221 	lsrcs	r1, r1, #4
    2948:	22822004 	addcs	r2, r2, #4
    294c:	e3510004 	cmp	r1, #4
    2950:	82822003 	addhi	r2, r2, #3
    2954:	908220a1 	addls	r2, r2, r1, lsr #1
    2958:	e1a00230 	lsr	r0, r0, r2
    295c:	e12fff1e 	bx	lr
    2960:	e3500000 	cmp	r0, #0
    2964:	13e00000 	mvnne	r0, #0
    2968:	ea000007 	b	298c <__aeabi_idiv0>

0000296c <__aeabi_uidivmod>:
    296c:	e3510000 	cmp	r1, #0
    2970:	0afffffa 	beq	2960 <__udivsi3+0xe8>
    2974:	e92d4003 	push	{r0, r1, lr}
    2978:	ebffffbe 	bl	2878 <__udivsi3>
    297c:	e8bd4006 	pop	{r1, r2, lr}
    2980:	e0030092 	mul	r3, r2, r0
    2984:	e0411003 	sub	r1, r1, r3
    2988:	e12fff1e 	bx	lr

0000298c <__aeabi_idiv0>:
    298c:	e12fff1e 	bx	lr
