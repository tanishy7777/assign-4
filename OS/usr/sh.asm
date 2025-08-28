
_sh:     file format elf32-littlearm


Disassembly of section .text:

00000000 <getcompletions>:
       0:	e92d4800 	push	{fp, lr}
       4:	e28db004 	add	fp, sp, #4
       8:	e24dd040 	sub	sp, sp, #64	@ 0x40
       c:	e50b0040 	str	r0, [fp, #-64]	@ 0xffffffc0
      10:	e50b1044 	str	r1, [fp, #-68]	@ 0xffffffbc
      14:	e51b0040 	ldr	r0, [fp, #-64]	@ 0xffffffc0
      18:	eb000619 	bl	1884 <strlen>
      1c:	e1a03000 	mov	r3, r0
      20:	e50b300c 	str	r3, [fp, #-12]
      24:	e59f325c 	ldr	r3, [pc, #604]	@ 288 <getcompletions+0x288>
      28:	e50b3010 	str	r3, [fp, #-16]
      2c:	e51b3044 	ldr	r3, [fp, #-68]	@ 0xffffffbc
      30:	e3a02000 	mov	r2, #0
      34:	e58323c0 	str	r2, [r3, #960]	@ 0x3c0
      38:	e3a01000 	mov	r1, #0
      3c:	e51b0010 	ldr	r0, [fp, #-16]
      40:	eb00075e 	bl	1dc0 <open>
      44:	e50b0014 	str	r0, [fp, #-20]	@ 0xffffffec
      48:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
      4c:	e3530000 	cmp	r3, #0
      50:	aa000001 	bge	5c <getcompletions+0x5c>
      54:	e3e03000 	mvn	r3, #0
      58:	ea000087 	b	27c <getcompletions+0x27c>
      5c:	e24b3038 	sub	r3, fp, #56	@ 0x38
      60:	e1a01003 	mov	r1, r3
      64:	e51b0014 	ldr	r0, [fp, #-20]	@ 0xffffffec
      68:	eb00076f 	bl	1e2c <fstat>
      6c:	e1a03000 	mov	r3, r0
      70:	e3530000 	cmp	r3, #0
      74:	aa000070 	bge	23c <getcompletions+0x23c>
      78:	e51b0014 	ldr	r0, [fp, #-20]	@ 0xffffffec
      7c:	eb000734 	bl	1d54 <close>
      80:	e3e03000 	mvn	r3, #0
      84:	ea00007c 	b	27c <getcompletions+0x27c>
      88:	e15b32b4 	ldrh	r3, [fp, #-36]	@ 0xffffffdc
      8c:	e3530000 	cmp	r3, #0
      90:	0a000068 	beq	238 <getcompletions+0x238>
      94:	e55b3022 	ldrb	r3, [fp, #-34]	@ 0xffffffde
      98:	e353002e 	cmp	r3, #46	@ 0x2e
      9c:	0a000065 	beq	238 <getcompletions+0x238>
      a0:	e15b33f8 	ldrsh	r3, [fp, #-56]	@ 0xffffffc8
      a4:	e3530002 	cmp	r3, #2
      a8:	0a000062 	beq	238 <getcompletions+0x238>
      ac:	e3a03000 	mov	r3, #0
      b0:	e50b3008 	str	r3, [fp, #-8]
      b4:	ea00000c 	b	ec <getcompletions+0xec>
      b8:	e24b2022 	sub	r2, fp, #34	@ 0x22
      bc:	e51b3008 	ldr	r3, [fp, #-8]
      c0:	e0823003 	add	r3, r2, r3
      c4:	e5d32000 	ldrb	r2, [r3]
      c8:	e51b3008 	ldr	r3, [fp, #-8]
      cc:	e51b1040 	ldr	r1, [fp, #-64]	@ 0xffffffc0
      d0:	e0813003 	add	r3, r1, r3
      d4:	e5d33000 	ldrb	r3, [r3]
      d8:	e1520003 	cmp	r2, r3
      dc:	1a00000a 	bne	10c <getcompletions+0x10c>
      e0:	e51b3008 	ldr	r3, [fp, #-8]
      e4:	e2833001 	add	r3, r3, #1
      e8:	e50b3008 	str	r3, [fp, #-8]
      ec:	e51b2008 	ldr	r2, [fp, #-8]
      f0:	e51b300c 	ldr	r3, [fp, #-12]
      f4:	e1520003 	cmp	r2, r3
      f8:	aa000004 	bge	110 <getcompletions+0x110>
      fc:	e51b3008 	ldr	r3, [fp, #-8]
     100:	e353000d 	cmp	r3, #13
     104:	daffffeb 	ble	b8 <getcompletions+0xb8>
     108:	ea000000 	b	110 <getcompletions+0x110>
     10c:	e1a00000 	nop			@ (mov r0, r0)
     110:	e51b2008 	ldr	r2, [fp, #-8]
     114:	e51b300c 	ldr	r3, [fp, #-12]
     118:	e1520003 	cmp	r2, r3
     11c:	1a000046 	bne	23c <getcompletions+0x23c>
     120:	e51b3044 	ldr	r3, [fp, #-68]	@ 0xffffffbc
     124:	e59323c0 	ldr	r2, [r3, #960]	@ 0x3c0
     128:	e1a03002 	mov	r3, r2
     12c:	e1a03203 	lsl	r3, r3, #4
     130:	e0433002 	sub	r3, r3, r2
     134:	e51b2044 	ldr	r2, [fp, #-68]	@ 0xffffffbc
     138:	e0820003 	add	r0, r2, r3
     13c:	e24b3024 	sub	r3, fp, #36	@ 0x24
     140:	e2833002 	add	r3, r3, #2
     144:	e3a0200e 	mov	r2, #14
     148:	e1a01003 	mov	r1, r3
     14c:	eb0006ad 	bl	1c08 <memmove>
     150:	e51b3044 	ldr	r3, [fp, #-68]	@ 0xffffffbc
     154:	e59323c0 	ldr	r2, [r3, #960]	@ 0x3c0
     158:	e51b1044 	ldr	r1, [fp, #-68]	@ 0xffffffbc
     15c:	e1a03002 	mov	r3, r2
     160:	e1a03203 	lsl	r3, r3, #4
     164:	e0433002 	sub	r3, r3, r2
     168:	e0813003 	add	r3, r1, r3
     16c:	e283300e 	add	r3, r3, #14
     170:	e3a02000 	mov	r2, #0
     174:	e5c32000 	strb	r2, [r3]
     178:	e51b3044 	ldr	r3, [fp, #-68]	@ 0xffffffbc
     17c:	e59323c0 	ldr	r2, [r3, #960]	@ 0x3c0
     180:	e1a03002 	mov	r3, r2
     184:	e1a03203 	lsl	r3, r3, #4
     188:	e0433002 	sub	r3, r3, r2
     18c:	e51b2044 	ldr	r2, [fp, #-68]	@ 0xffffffbc
     190:	e0823003 	add	r3, r2, r3
     194:	e1a00003 	mov	r0, r3
     198:	eb0005b9 	bl	1884 <strlen>
     19c:	e1a03000 	mov	r3, r0
     1a0:	e2433001 	sub	r3, r3, #1
     1a4:	e50b3008 	str	r3, [fp, #-8]
     1a8:	ea00000d 	b	1e4 <getcompletions+0x1e4>
     1ac:	e51b3044 	ldr	r3, [fp, #-68]	@ 0xffffffbc
     1b0:	e59323c0 	ldr	r2, [r3, #960]	@ 0x3c0
     1b4:	e51b1044 	ldr	r1, [fp, #-68]	@ 0xffffffbc
     1b8:	e1a03002 	mov	r3, r2
     1bc:	e1a03203 	lsl	r3, r3, #4
     1c0:	e0433002 	sub	r3, r3, r2
     1c4:	e0812003 	add	r2, r1, r3
     1c8:	e51b3008 	ldr	r3, [fp, #-8]
     1cc:	e0823003 	add	r3, r2, r3
     1d0:	e3a02000 	mov	r2, #0
     1d4:	e5c32000 	strb	r2, [r3]
     1d8:	e51b3008 	ldr	r3, [fp, #-8]
     1dc:	e2433001 	sub	r3, r3, #1
     1e0:	e50b3008 	str	r3, [fp, #-8]
     1e4:	e51b3008 	ldr	r3, [fp, #-8]
     1e8:	e3530000 	cmp	r3, #0
     1ec:	ba00000b 	blt	220 <getcompletions+0x220>
     1f0:	e51b3044 	ldr	r3, [fp, #-68]	@ 0xffffffbc
     1f4:	e59323c0 	ldr	r2, [r3, #960]	@ 0x3c0
     1f8:	e51b1044 	ldr	r1, [fp, #-68]	@ 0xffffffbc
     1fc:	e1a03002 	mov	r3, r2
     200:	e1a03203 	lsl	r3, r3, #4
     204:	e0433002 	sub	r3, r3, r2
     208:	e0812003 	add	r2, r1, r3
     20c:	e51b3008 	ldr	r3, [fp, #-8]
     210:	e0823003 	add	r3, r2, r3
     214:	e5d33000 	ldrb	r3, [r3]
     218:	e3530020 	cmp	r3, #32
     21c:	0affffe2 	beq	1ac <getcompletions+0x1ac>
     220:	e51b3044 	ldr	r3, [fp, #-68]	@ 0xffffffbc
     224:	e59333c0 	ldr	r3, [r3, #960]	@ 0x3c0
     228:	e2832001 	add	r2, r3, #1
     22c:	e51b3044 	ldr	r3, [fp, #-68]	@ 0xffffffbc
     230:	e58323c0 	str	r2, [r3, #960]	@ 0x3c0
     234:	ea000000 	b	23c <getcompletions+0x23c>
     238:	e1a00000 	nop			@ (mov r0, r0)
     23c:	e24b3024 	sub	r3, fp, #36	@ 0x24
     240:	e3a02010 	mov	r2, #16
     244:	e1a01003 	mov	r1, r3
     248:	e51b0014 	ldr	r0, [fp, #-20]	@ 0xffffffec
     24c:	eb0006ae 	bl	1d0c <read>
     250:	e1a03000 	mov	r3, r0
     254:	e3530010 	cmp	r3, #16
     258:	1a000003 	bne	26c <getcompletions+0x26c>
     25c:	e51b3044 	ldr	r3, [fp, #-68]	@ 0xffffffbc
     260:	e59333c0 	ldr	r3, [r3, #960]	@ 0x3c0
     264:	e353003f 	cmp	r3, #63	@ 0x3f
     268:	daffff86 	ble	88 <getcompletions+0x88>
     26c:	e51b0014 	ldr	r0, [fp, #-20]	@ 0xffffffec
     270:	eb0006b7 	bl	1d54 <close>
     274:	e51b3044 	ldr	r3, [fp, #-68]	@ 0xffffffbc
     278:	e59333c0 	ldr	r3, [r3, #960]	@ 0x3c0
     27c:	e1a00003 	mov	r0, r3
     280:	e24bd004 	sub	sp, fp, #4
     284:	e8bd8800 	pop	{fp, pc}
     288:	00002808 	.word	0x00002808

0000028c <handle_completion>:
     28c:	e92d4800 	push	{fp, lr}
     290:	e28db004 	add	fp, sp, #4
     294:	e24ddb01 	sub	sp, sp, #1024	@ 0x400
     298:	e24dd008 	sub	sp, sp, #8
     29c:	e50b0400 	str	r0, [fp, #-1024]	@ 0xfffffc00
     2a0:	e50b1404 	str	r1, [fp, #-1028]	@ 0xfffffbfc
     2a4:	e50b2408 	str	r2, [fp, #-1032]	@ 0xfffffbf8
     2a8:	e51b3404 	ldr	r3, [fp, #-1028]	@ 0xfffffbfc
     2ac:	e5933000 	ldr	r3, [r3]
     2b0:	e50b3008 	str	r3, [fp, #-8]
     2b4:	ea000002 	b	2c4 <handle_completion+0x38>
     2b8:	e51b3008 	ldr	r3, [fp, #-8]
     2bc:	e2433001 	sub	r3, r3, #1
     2c0:	e50b3008 	str	r3, [fp, #-8]
     2c4:	e51b3008 	ldr	r3, [fp, #-8]
     2c8:	e3530000 	cmp	r3, #0
     2cc:	da000006 	ble	2ec <handle_completion+0x60>
     2d0:	e51b3008 	ldr	r3, [fp, #-8]
     2d4:	e2433001 	sub	r3, r3, #1
     2d8:	e51b2400 	ldr	r2, [fp, #-1024]	@ 0xfffffc00
     2dc:	e0823003 	add	r3, r2, r3
     2e0:	e5d33000 	ldrb	r3, [r3]
     2e4:	e3530020 	cmp	r3, #32
     2e8:	1afffff2 	bne	2b8 <handle_completion+0x2c>
     2ec:	e51b3404 	ldr	r3, [fp, #-1028]	@ 0xfffffbfc
     2f0:	e5932000 	ldr	r2, [r3]
     2f4:	e51b3008 	ldr	r3, [fp, #-8]
     2f8:	e0423003 	sub	r3, r2, r3
     2fc:	e50b300c 	str	r3, [fp, #-12]
     300:	e51b300c 	ldr	r3, [fp, #-12]
     304:	e353000e 	cmp	r3, #14
     308:	da000001 	ble	314 <handle_completion+0x88>
     30c:	e3a0300e 	mov	r3, #14
     310:	e50b300c 	str	r3, [fp, #-12]
     314:	e24b3fff 	sub	r3, fp, #1020	@ 0x3fc
     318:	e3a0200f 	mov	r2, #15
     31c:	e3a01000 	mov	r1, #0
     320:	e1a00003 	mov	r0, r3
     324:	eb00056b 	bl	18d8 <memset>
     328:	e51b3008 	ldr	r3, [fp, #-8]
     32c:	e51b2400 	ldr	r2, [fp, #-1024]	@ 0xfffffc00
     330:	e0821003 	add	r1, r2, r3
     334:	e24b3fff 	sub	r3, fp, #1020	@ 0x3fc
     338:	e51b200c 	ldr	r2, [fp, #-12]
     33c:	e1a00003 	mov	r0, r3
     340:	eb000630 	bl	1c08 <memmove>
     344:	e24b2ffb 	sub	r2, fp, #1004	@ 0x3ec
     348:	e24b3fff 	sub	r3, fp, #1020	@ 0x3fc
     34c:	e1a01002 	mov	r1, r2
     350:	e1a00003 	mov	r0, r3
     354:	ebffff29 	bl	0 <getcompletions>
     358:	e1a03000 	mov	r3, r0
     35c:	e3530000 	cmp	r3, #0
     360:	ca000001 	bgt	36c <handle_completion+0xe0>
     364:	e3a03000 	mov	r3, #0
     368:	ea000081 	b	574 <handle_completion+0x2e8>
     36c:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
     370:	e3530000 	cmp	r3, #0
     374:	1a000001 	bne	380 <handle_completion+0xf4>
     378:	e3a03000 	mov	r3, #0
     37c:	ea00007c 	b	574 <handle_completion+0x2e8>
     380:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
     384:	e3530001 	cmp	r3, #1
     388:	1a00003c 	bne	480 <handle_completion+0x1f4>
     38c:	e24b3ffb 	sub	r3, fp, #1004	@ 0x3ec
     390:	e1a00003 	mov	r0, r3
     394:	eb00053a 	bl	1884 <strlen>
     398:	e1a03000 	mov	r3, r0
     39c:	e50b301c 	str	r3, [fp, #-28]	@ 0xffffffe4
     3a0:	e51b201c 	ldr	r2, [fp, #-28]	@ 0xffffffe4
     3a4:	e51b300c 	ldr	r3, [fp, #-12]
     3a8:	e0423003 	sub	r3, r2, r3
     3ac:	e50b3020 	str	r3, [fp, #-32]	@ 0xffffffe0
     3b0:	e51b3404 	ldr	r3, [fp, #-1028]	@ 0xfffffbfc
     3b4:	e5932000 	ldr	r2, [r3]
     3b8:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     3bc:	e0822003 	add	r2, r2, r3
     3c0:	e51b3408 	ldr	r3, [fp, #-1032]	@ 0xfffffbf8
     3c4:	e2433001 	sub	r3, r3, #1
     3c8:	e1520003 	cmp	r2, r3
     3cc:	aa000067 	bge	570 <handle_completion+0x2e4>
     3d0:	e3a03000 	mov	r3, #0
     3d4:	e50b3010 	str	r3, [fp, #-16]
     3d8:	ea000015 	b	434 <handle_completion+0x1a8>
     3dc:	e51b200c 	ldr	r2, [fp, #-12]
     3e0:	e51b3010 	ldr	r3, [fp, #-16]
     3e4:	e0823003 	add	r3, r2, r3
     3e8:	e2433004 	sub	r3, r3, #4
     3ec:	e083300b 	add	r3, r3, fp
     3f0:	e55333e8 	ldrb	r3, [r3, #-1000]	@ 0xfffffc18
     3f4:	e54b3021 	strb	r3, [fp, #-33]	@ 0xffffffdf
     3f8:	e51b3404 	ldr	r3, [fp, #-1028]	@ 0xfffffbfc
     3fc:	e5933000 	ldr	r3, [r3]
     400:	e1a02003 	mov	r2, r3
     404:	e51b3400 	ldr	r3, [fp, #-1024]	@ 0xfffffc00
     408:	e0833002 	add	r3, r3, r2
     40c:	e55b2021 	ldrb	r2, [fp, #-33]	@ 0xffffffdf
     410:	e5c32000 	strb	r2, [r3]
     414:	e51b3404 	ldr	r3, [fp, #-1028]	@ 0xfffffbfc
     418:	e5933000 	ldr	r3, [r3]
     41c:	e2832001 	add	r2, r3, #1
     420:	e51b3404 	ldr	r3, [fp, #-1028]	@ 0xfffffbfc
     424:	e5832000 	str	r2, [r3]
     428:	e51b3010 	ldr	r3, [fp, #-16]
     42c:	e2833001 	add	r3, r3, #1
     430:	e50b3010 	str	r3, [fp, #-16]
     434:	e51b2010 	ldr	r2, [fp, #-16]
     438:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     43c:	e1520003 	cmp	r2, r3
     440:	baffffe5 	blt	3dc <handle_completion+0x150>
     444:	e51b3404 	ldr	r3, [fp, #-1028]	@ 0xfffffbfc
     448:	e5933000 	ldr	r3, [r3]
     44c:	e1a02003 	mov	r2, r3
     450:	e51b3400 	ldr	r3, [fp, #-1024]	@ 0xfffffc00
     454:	e0833002 	add	r3, r3, r2
     458:	e3a02000 	mov	r2, #0
     45c:	e5c32000 	strb	r2, [r3]
     460:	e51b2400 	ldr	r2, [fp, #-1024]	@ 0xfffffc00
     464:	e59f1114 	ldr	r1, [pc, #276]	@ 580 <handle_completion+0x2f4>
     468:	e3a00002 	mov	r0, #2
     46c:	eb000736 	bl	214c <printf>
     470:	e59f110c 	ldr	r1, [pc, #268]	@ 584 <handle_completion+0x2f8>
     474:	e3a00002 	mov	r0, #2
     478:	eb000733 	bl	214c <printf>
     47c:	ea00003b 	b	570 <handle_completion+0x2e4>
     480:	e59f1100 	ldr	r1, [pc, #256]	@ 588 <handle_completion+0x2fc>
     484:	e3a00002 	mov	r0, #2
     488:	eb00072f 	bl	214c <printf>
     48c:	e3a03000 	mov	r3, #0
     490:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     494:	ea000014 	b	4ec <handle_completion+0x260>
     498:	e24b1ffb 	sub	r1, fp, #1004	@ 0x3ec
     49c:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
     4a0:	e1a03002 	mov	r3, r2
     4a4:	e1a03203 	lsl	r3, r3, #4
     4a8:	e0433002 	sub	r3, r3, r2
     4ac:	e0813003 	add	r3, r1, r3
     4b0:	e1a02003 	mov	r2, r3
     4b4:	e59f10d0 	ldr	r1, [pc, #208]	@ 58c <handle_completion+0x300>
     4b8:	e3a00002 	mov	r0, #2
     4bc:	eb000722 	bl	214c <printf>
     4c0:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
     4c4:	e2833001 	add	r3, r3, #1
     4c8:	e2033003 	and	r3, r3, #3
     4cc:	e3530000 	cmp	r3, #0
     4d0:	1a000002 	bne	4e0 <handle_completion+0x254>
     4d4:	e59f10ac 	ldr	r1, [pc, #172]	@ 588 <handle_completion+0x2fc>
     4d8:	e3a00002 	mov	r0, #2
     4dc:	eb00071a 	bl	214c <printf>
     4e0:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
     4e4:	e2833001 	add	r3, r3, #1
     4e8:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     4ec:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
     4f0:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
     4f4:	e1520003 	cmp	r2, r3
     4f8:	baffffe6 	blt	498 <handle_completion+0x20c>
     4fc:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
     500:	e2033003 	and	r3, r3, #3
     504:	e3530000 	cmp	r3, #0
     508:	0a000002 	beq	518 <handle_completion+0x28c>
     50c:	e59f1074 	ldr	r1, [pc, #116]	@ 588 <handle_completion+0x2fc>
     510:	e3a00002 	mov	r0, #2
     514:	eb00070c 	bl	214c <printf>
     518:	e59f1070 	ldr	r1, [pc, #112]	@ 590 <handle_completion+0x304>
     51c:	e3a00002 	mov	r0, #2
     520:	eb000709 	bl	214c <printf>
     524:	e3a03000 	mov	r3, #0
     528:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     52c:	ea000009 	b	558 <handle_completion+0x2cc>
     530:	e51b2400 	ldr	r2, [fp, #-1024]	@ 0xfffffc00
     534:	e59f1044 	ldr	r1, [pc, #68]	@ 580 <handle_completion+0x2f4>
     538:	e3a00002 	mov	r0, #2
     53c:	eb000702 	bl	214c <printf>
     540:	e59f103c 	ldr	r1, [pc, #60]	@ 584 <handle_completion+0x2f8>
     544:	e3a00002 	mov	r0, #2
     548:	eb0006ff 	bl	214c <printf>
     54c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     550:	e2833001 	add	r3, r3, #1
     554:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     558:	e51b0400 	ldr	r0, [fp, #-1024]	@ 0xfffffc00
     55c:	eb0004c8 	bl	1884 <strlen>
     560:	e1a02000 	mov	r2, r0
     564:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     568:	e1520003 	cmp	r2, r3
     56c:	8affffef 	bhi	530 <handle_completion+0x2a4>
     570:	e3a03001 	mov	r3, #1
     574:	e1a00003 	mov	r0, r3
     578:	e24bd004 	sub	sp, fp, #4
     57c:	e8bd8800 	pop	{fp, pc}
     580:	0000280c 	.word	0x0000280c
     584:	00002814 	.word	0x00002814
     588:	00002818 	.word	0x00002818
     58c:	0000281c 	.word	0x0000281c
     590:	00002824 	.word	0x00002824

00000594 <getcmd>:
     594:	e92d4800 	push	{fp, lr}
     598:	e28db004 	add	fp, sp, #4
     59c:	e24dd018 	sub	sp, sp, #24
     5a0:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
     5a4:	e50b101c 	str	r1, [fp, #-28]	@ 0xffffffe4
     5a8:	e3a03000 	mov	r3, #0
     5ac:	e50b300c 	str	r3, [fp, #-12]
     5b0:	e59f11e0 	ldr	r1, [pc, #480]	@ 798 <getcmd+0x204>
     5b4:	e3a00002 	mov	r0, #2
     5b8:	eb0006e3 	bl	214c <printf>
     5bc:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     5c0:	e1a02003 	mov	r2, r3
     5c4:	e3a01000 	mov	r1, #0
     5c8:	e51b0018 	ldr	r0, [fp, #-24]	@ 0xffffffe8
     5cc:	eb0004c1 	bl	18d8 <memset>
     5d0:	e24b300d 	sub	r3, fp, #13
     5d4:	e3a02001 	mov	r2, #1
     5d8:	e1a01003 	mov	r1, r3
     5dc:	e3a00000 	mov	r0, #0
     5e0:	eb0005c9 	bl	1d0c <read>
     5e4:	e1a03000 	mov	r3, r0
     5e8:	e3530001 	cmp	r3, #1
     5ec:	0a000001 	beq	5f8 <getcmd+0x64>
     5f0:	e3e03000 	mvn	r3, #0
     5f4:	ea000064 	b	78c <getcmd+0x1f8>
     5f8:	e55b300d 	ldrb	r3, [fp, #-13]
     5fc:	e3530009 	cmp	r3, #9
     600:	1a000005 	bne	61c <getcmd+0x88>
     604:	e24b300c 	sub	r3, fp, #12
     608:	e51b201c 	ldr	r2, [fp, #-28]	@ 0xffffffe4
     60c:	e1a01003 	mov	r1, r3
     610:	e51b0018 	ldr	r0, [fp, #-24]	@ 0xffffffe8
     614:	ebffff1c 	bl	28c <handle_completion>
     618:	ea00005a 	b	788 <getcmd+0x1f4>
     61c:	e55b300d 	ldrb	r3, [fp, #-13]
     620:	e353000a 	cmp	r3, #10
     624:	0a000002 	beq	634 <getcmd+0xa0>
     628:	e55b300d 	ldrb	r3, [fp, #-13]
     62c:	e353000d 	cmp	r3, #13
     630:	1a000010 	bne	678 <getcmd+0xe4>
     634:	e51b300c 	ldr	r3, [fp, #-12]
     638:	e1a02003 	mov	r2, r3
     63c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     640:	e0833002 	add	r3, r3, r2
     644:	e3a0200a 	mov	r2, #10
     648:	e5c32000 	strb	r2, [r3]
     64c:	e51b300c 	ldr	r3, [fp, #-12]
     650:	e2833001 	add	r3, r3, #1
     654:	e51b2018 	ldr	r2, [fp, #-24]	@ 0xffffffe8
     658:	e0823003 	add	r3, r2, r3
     65c:	e3a02000 	mov	r2, #0
     660:	e5c32000 	strb	r2, [r3]
     664:	e59f1130 	ldr	r1, [pc, #304]	@ 79c <getcmd+0x208>
     668:	e3a00002 	mov	r0, #2
     66c:	eb0006b6 	bl	214c <printf>
     670:	e3a03000 	mov	r3, #0
     674:	ea000044 	b	78c <getcmd+0x1f8>
     678:	e55b300d 	ldrb	r3, [fp, #-13]
     67c:	e3530008 	cmp	r3, #8
     680:	0a000002 	beq	690 <getcmd+0xfc>
     684:	e55b300d 	ldrb	r3, [fp, #-13]
     688:	e353007f 	cmp	r3, #127	@ 0x7f
     68c:	1a000024 	bne	724 <getcmd+0x190>
     690:	e51b300c 	ldr	r3, [fp, #-12]
     694:	e3530000 	cmp	r3, #0
     698:	da000039 	ble	784 <getcmd+0x1f0>
     69c:	e51b300c 	ldr	r3, [fp, #-12]
     6a0:	e2433001 	sub	r3, r3, #1
     6a4:	e50b300c 	str	r3, [fp, #-12]
     6a8:	e51b300c 	ldr	r3, [fp, #-12]
     6ac:	e1a02003 	mov	r2, r3
     6b0:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     6b4:	e0833002 	add	r3, r3, r2
     6b8:	e3a02000 	mov	r2, #0
     6bc:	e5c32000 	strb	r2, [r3]
     6c0:	e59f10d8 	ldr	r1, [pc, #216]	@ 7a0 <getcmd+0x20c>
     6c4:	e3a00002 	mov	r0, #2
     6c8:	eb00069f 	bl	214c <printf>
     6cc:	e3a03000 	mov	r3, #0
     6d0:	e50b3008 	str	r3, [fp, #-8]
     6d4:	ea00000a 	b	704 <getcmd+0x170>
     6d8:	e51b3008 	ldr	r3, [fp, #-8]
     6dc:	e51b2018 	ldr	r2, [fp, #-24]	@ 0xffffffe8
     6e0:	e0823003 	add	r3, r2, r3
     6e4:	e5d33000 	ldrb	r3, [r3]
     6e8:	e1a02003 	mov	r2, r3
     6ec:	e59f10b0 	ldr	r1, [pc, #176]	@ 7a4 <getcmd+0x210>
     6f0:	e3a00002 	mov	r0, #2
     6f4:	eb000694 	bl	214c <printf>
     6f8:	e51b3008 	ldr	r3, [fp, #-8]
     6fc:	e2833001 	add	r3, r3, #1
     700:	e50b3008 	str	r3, [fp, #-8]
     704:	e51b300c 	ldr	r3, [fp, #-12]
     708:	e51b2008 	ldr	r2, [fp, #-8]
     70c:	e1520003 	cmp	r2, r3
     710:	bafffff0 	blt	6d8 <getcmd+0x144>
     714:	e59f108c 	ldr	r1, [pc, #140]	@ 7a8 <getcmd+0x214>
     718:	e3a00002 	mov	r0, #2
     71c:	eb00068a 	bl	214c <printf>
     720:	ea000017 	b	784 <getcmd+0x1f0>
     724:	e55b300d 	ldrb	r3, [fp, #-13]
     728:	e353001f 	cmp	r3, #31
     72c:	9affffa7 	bls	5d0 <getcmd+0x3c>
     730:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     734:	e2432002 	sub	r2, r3, #2
     738:	e51b300c 	ldr	r3, [fp, #-12]
     73c:	e1520003 	cmp	r2, r3
     740:	daffffa2 	ble	5d0 <getcmd+0x3c>
     744:	e51b300c 	ldr	r3, [fp, #-12]
     748:	e1a02003 	mov	r2, r3
     74c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     750:	e0833002 	add	r3, r3, r2
     754:	e55b200d 	ldrb	r2, [fp, #-13]
     758:	e5c32000 	strb	r2, [r3]
     75c:	e51b300c 	ldr	r3, [fp, #-12]
     760:	e2833001 	add	r3, r3, #1
     764:	e51b2018 	ldr	r2, [fp, #-24]	@ 0xffffffe8
     768:	e0823003 	add	r3, r2, r3
     76c:	e3a02000 	mov	r2, #0
     770:	e5c32000 	strb	r2, [r3]
     774:	e51b300c 	ldr	r3, [fp, #-12]
     778:	e2833001 	add	r3, r3, #1
     77c:	e50b300c 	str	r3, [fp, #-12]
     780:	eaffff92 	b	5d0 <getcmd+0x3c>
     784:	e1a00000 	nop			@ (mov r0, r0)
     788:	eaffff90 	b	5d0 <getcmd+0x3c>
     78c:	e1a00003 	mov	r0, r3
     790:	e24bd004 	sub	sp, fp, #4
     794:	e8bd8800 	pop	{fp, pc}
     798:	00002824 	.word	0x00002824
     79c:	00002818 	.word	0x00002818
     7a0:	00002828 	.word	0x00002828
     7a4:	0000282c 	.word	0x0000282c
     7a8:	00002830 	.word	0x00002830

000007ac <runcmd>:
     7ac:	e92d4800 	push	{fp, lr}
     7b0:	e28db004 	add	fp, sp, #4
     7b4:	e24dd028 	sub	sp, sp, #40	@ 0x28
     7b8:	e50b0028 	str	r0, [fp, #-40]	@ 0xffffffd8
     7bc:	e51b3028 	ldr	r3, [fp, #-40]	@ 0xffffffd8
     7c0:	e3530000 	cmp	r3, #0
     7c4:	1a000000 	bne	7cc <runcmd+0x20>
     7c8:	eb000534 	bl	1ca0 <exit>
     7cc:	e51b3028 	ldr	r3, [fp, #-40]	@ 0xffffffd8
     7d0:	e5933000 	ldr	r3, [r3]
     7d4:	e2433001 	sub	r3, r3, #1
     7d8:	e3530004 	cmp	r3, #4
     7dc:	979ff103 	ldrls	pc, [pc, r3, lsl #2]
     7e0:	ea000004 	b	7f8 <runcmd+0x4c>
     7e4:	00000800 	.word	0x00000800
     7e8:	00000854 	.word	0x00000854
     7ec:	000008fc 	.word	0x000008fc
     7f0:	000008c0 	.word	0x000008c0
     7f4:	000009e0 	.word	0x000009e0
     7f8:	e59f0210 	ldr	r0, [pc, #528]	@ a10 <runcmd+0x264>
     7fc:	eb0000cf 	bl	b40 <panic>
     800:	e51b3028 	ldr	r3, [fp, #-40]	@ 0xffffffd8
     804:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     808:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     80c:	e5933004 	ldr	r3, [r3, #4]
     810:	e3530000 	cmp	r3, #0
     814:	1a000000 	bne	81c <runcmd+0x70>
     818:	eb000520 	bl	1ca0 <exit>
     81c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     820:	e5932004 	ldr	r2, [r3, #4]
     824:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     828:	e2833004 	add	r3, r3, #4
     82c:	e1a01003 	mov	r1, r3
     830:	e1a00002 	mov	r0, r2
     834:	eb000558 	bl	1d9c <exec>
     838:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     83c:	e5933004 	ldr	r3, [r3, #4]
     840:	e1a02003 	mov	r2, r3
     844:	e59f11c8 	ldr	r1, [pc, #456]	@ a14 <runcmd+0x268>
     848:	e3a00002 	mov	r0, #2
     84c:	eb00063e 	bl	214c <printf>
     850:	ea00006d 	b	a0c <runcmd+0x260>
     854:	e51b3028 	ldr	r3, [fp, #-40]	@ 0xffffffd8
     858:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     85c:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
     860:	e5933014 	ldr	r3, [r3, #20]
     864:	e1a00003 	mov	r0, r3
     868:	eb000539 	bl	1d54 <close>
     86c:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
     870:	e5932008 	ldr	r2, [r3, #8]
     874:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
     878:	e5933010 	ldr	r3, [r3, #16]
     87c:	e1a01003 	mov	r1, r3
     880:	e1a00002 	mov	r0, r2
     884:	eb00054d 	bl	1dc0 <open>
     888:	e1a03000 	mov	r3, r0
     88c:	e3530000 	cmp	r3, #0
     890:	aa000006 	bge	8b0 <runcmd+0x104>
     894:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
     898:	e5933008 	ldr	r3, [r3, #8]
     89c:	e1a02003 	mov	r2, r3
     8a0:	e59f1170 	ldr	r1, [pc, #368]	@ a18 <runcmd+0x26c>
     8a4:	e3a00002 	mov	r0, #2
     8a8:	eb000627 	bl	214c <printf>
     8ac:	eb0004fb 	bl	1ca0 <exit>
     8b0:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
     8b4:	e5933004 	ldr	r3, [r3, #4]
     8b8:	e1a00003 	mov	r0, r3
     8bc:	ebffffba 	bl	7ac <runcmd>
     8c0:	e51b3028 	ldr	r3, [fp, #-40]	@ 0xffffffd8
     8c4:	e50b300c 	str	r3, [fp, #-12]
     8c8:	eb0000a6 	bl	b68 <fork1>
     8cc:	e1a03000 	mov	r3, r0
     8d0:	e3530000 	cmp	r3, #0
     8d4:	1a000003 	bne	8e8 <runcmd+0x13c>
     8d8:	e51b300c 	ldr	r3, [fp, #-12]
     8dc:	e5933004 	ldr	r3, [r3, #4]
     8e0:	e1a00003 	mov	r0, r3
     8e4:	ebffffb0 	bl	7ac <runcmd>
     8e8:	eb0004f5 	bl	1cc4 <wait>
     8ec:	e51b300c 	ldr	r3, [fp, #-12]
     8f0:	e5933008 	ldr	r3, [r3, #8]
     8f4:	e1a00003 	mov	r0, r3
     8f8:	ebffffab 	bl	7ac <runcmd>
     8fc:	e51b3028 	ldr	r3, [fp, #-40]	@ 0xffffffd8
     900:	e50b3010 	str	r3, [fp, #-16]
     904:	e24b3020 	sub	r3, fp, #32
     908:	e1a00003 	mov	r0, r3
     90c:	eb0004f5 	bl	1ce8 <pipe>
     910:	e1a03000 	mov	r3, r0
     914:	e3530000 	cmp	r3, #0
     918:	aa000001 	bge	924 <runcmd+0x178>
     91c:	e59f00f8 	ldr	r0, [pc, #248]	@ a1c <runcmd+0x270>
     920:	eb000086 	bl	b40 <panic>
     924:	eb00008f 	bl	b68 <fork1>
     928:	e1a03000 	mov	r3, r0
     92c:	e3530000 	cmp	r3, #0
     930:	1a00000e 	bne	970 <runcmd+0x1c4>
     934:	e3a00001 	mov	r0, #1
     938:	eb000505 	bl	1d54 <close>
     93c:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     940:	e1a00003 	mov	r0, r3
     944:	eb00055c 	bl	1ebc <dup>
     948:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     94c:	e1a00003 	mov	r0, r3
     950:	eb0004ff 	bl	1d54 <close>
     954:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     958:	e1a00003 	mov	r0, r3
     95c:	eb0004fc 	bl	1d54 <close>
     960:	e51b3010 	ldr	r3, [fp, #-16]
     964:	e5933004 	ldr	r3, [r3, #4]
     968:	e1a00003 	mov	r0, r3
     96c:	ebffff8e 	bl	7ac <runcmd>
     970:	eb00007c 	bl	b68 <fork1>
     974:	e1a03000 	mov	r3, r0
     978:	e3530000 	cmp	r3, #0
     97c:	1a00000e 	bne	9bc <runcmd+0x210>
     980:	e3a00000 	mov	r0, #0
     984:	eb0004f2 	bl	1d54 <close>
     988:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     98c:	e1a00003 	mov	r0, r3
     990:	eb000549 	bl	1ebc <dup>
     994:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     998:	e1a00003 	mov	r0, r3
     99c:	eb0004ec 	bl	1d54 <close>
     9a0:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     9a4:	e1a00003 	mov	r0, r3
     9a8:	eb0004e9 	bl	1d54 <close>
     9ac:	e51b3010 	ldr	r3, [fp, #-16]
     9b0:	e5933008 	ldr	r3, [r3, #8]
     9b4:	e1a00003 	mov	r0, r3
     9b8:	ebffff7b 	bl	7ac <runcmd>
     9bc:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     9c0:	e1a00003 	mov	r0, r3
     9c4:	eb0004e2 	bl	1d54 <close>
     9c8:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     9cc:	e1a00003 	mov	r0, r3
     9d0:	eb0004df 	bl	1d54 <close>
     9d4:	eb0004ba 	bl	1cc4 <wait>
     9d8:	eb0004b9 	bl	1cc4 <wait>
     9dc:	ea00000a 	b	a0c <runcmd+0x260>
     9e0:	e51b3028 	ldr	r3, [fp, #-40]	@ 0xffffffd8
     9e4:	e50b3008 	str	r3, [fp, #-8]
     9e8:	eb00005e 	bl	b68 <fork1>
     9ec:	e1a03000 	mov	r3, r0
     9f0:	e3530000 	cmp	r3, #0
     9f4:	1a000003 	bne	a08 <runcmd+0x25c>
     9f8:	e51b3008 	ldr	r3, [fp, #-8]
     9fc:	e5933004 	ldr	r3, [r3, #4]
     a00:	e1a00003 	mov	r0, r3
     a04:	ebffff68 	bl	7ac <runcmd>
     a08:	e1a00000 	nop			@ (mov r0, r0)
     a0c:	eb0004a3 	bl	1ca0 <exit>
     a10:	00002834 	.word	0x00002834
     a14:	0000283c 	.word	0x0000283c
     a18:	0000284c 	.word	0x0000284c
     a1c:	0000285c 	.word	0x0000285c

00000a20 <main>:
     a20:	e92d4800 	push	{fp, lr}
     a24:	e28db004 	add	fp, sp, #4
     a28:	e24dd008 	sub	sp, sp, #8
     a2c:	ea000005 	b	a48 <main+0x28>
     a30:	e51b3008 	ldr	r3, [fp, #-8]
     a34:	e3530002 	cmp	r3, #2
     a38:	da000002 	ble	a48 <main+0x28>
     a3c:	e51b0008 	ldr	r0, [fp, #-8]
     a40:	eb0004c3 	bl	1d54 <close>
     a44:	ea000006 	b	a64 <main+0x44>
     a48:	e3a01002 	mov	r1, #2
     a4c:	e59f00dc 	ldr	r0, [pc, #220]	@ b30 <main+0x110>
     a50:	eb0004da 	bl	1dc0 <open>
     a54:	e50b0008 	str	r0, [fp, #-8]
     a58:	e51b3008 	ldr	r3, [fp, #-8]
     a5c:	e3530000 	cmp	r3, #0
     a60:	aafffff2 	bge	a30 <main+0x10>
     a64:	ea00002a 	b	b14 <main+0xf4>
     a68:	e59f30c4 	ldr	r3, [pc, #196]	@ b34 <main+0x114>
     a6c:	e5d33000 	ldrb	r3, [r3]
     a70:	e3530063 	cmp	r3, #99	@ 0x63
     a74:	1a00001a 	bne	ae4 <main+0xc4>
     a78:	e59f30b4 	ldr	r3, [pc, #180]	@ b34 <main+0x114>
     a7c:	e5d33001 	ldrb	r3, [r3, #1]
     a80:	e3530064 	cmp	r3, #100	@ 0x64
     a84:	1a000016 	bne	ae4 <main+0xc4>
     a88:	e59f30a4 	ldr	r3, [pc, #164]	@ b34 <main+0x114>
     a8c:	e5d33002 	ldrb	r3, [r3, #2]
     a90:	e3530020 	cmp	r3, #32
     a94:	1a000012 	bne	ae4 <main+0xc4>
     a98:	e59f0094 	ldr	r0, [pc, #148]	@ b34 <main+0x114>
     a9c:	eb000378 	bl	1884 <strlen>
     aa0:	e1a03000 	mov	r3, r0
     aa4:	e2433001 	sub	r3, r3, #1
     aa8:	e59f2084 	ldr	r2, [pc, #132]	@ b34 <main+0x114>
     aac:	e3a01000 	mov	r1, #0
     ab0:	e7c21003 	strb	r1, [r2, r3]
     ab4:	e59f307c 	ldr	r3, [pc, #124]	@ b38 <main+0x118>
     ab8:	e1a00003 	mov	r0, r3
     abc:	eb0004f5 	bl	1e98 <chdir>
     ac0:	e1a03000 	mov	r3, r0
     ac4:	e3530000 	cmp	r3, #0
     ac8:	aa000010 	bge	b10 <main+0xf0>
     acc:	e59f3064 	ldr	r3, [pc, #100]	@ b38 <main+0x118>
     ad0:	e1a02003 	mov	r2, r3
     ad4:	e59f1060 	ldr	r1, [pc, #96]	@ b3c <main+0x11c>
     ad8:	e3a00002 	mov	r0, #2
     adc:	eb00059a 	bl	214c <printf>
     ae0:	ea00000a 	b	b10 <main+0xf0>
     ae4:	eb00001f 	bl	b68 <fork1>
     ae8:	e1a03000 	mov	r3, r0
     aec:	e3530000 	cmp	r3, #0
     af0:	1a000004 	bne	b08 <main+0xe8>
     af4:	e59f0038 	ldr	r0, [pc, #56]	@ b34 <main+0x114>
     af8:	eb000172 	bl	10c8 <parsecmd>
     afc:	e1a03000 	mov	r3, r0
     b00:	e1a00003 	mov	r0, r3
     b04:	ebffff28 	bl	7ac <runcmd>
     b08:	eb00046d 	bl	1cc4 <wait>
     b0c:	ea000000 	b	b14 <main+0xf4>
     b10:	e1a00000 	nop			@ (mov r0, r0)
     b14:	e3a01064 	mov	r1, #100	@ 0x64
     b18:	e59f0014 	ldr	r0, [pc, #20]	@ b34 <main+0x114>
     b1c:	ebfffe9c 	bl	594 <getcmd>
     b20:	e1a03000 	mov	r3, r0
     b24:	e3530000 	cmp	r3, #0
     b28:	aaffffce 	bge	a68 <main+0x48>
     b2c:	eb00045b 	bl	1ca0 <exit>
     b30:	00002864 	.word	0x00002864
     b34:	0000293c 	.word	0x0000293c
     b38:	0000293f 	.word	0x0000293f
     b3c:	0000286c 	.word	0x0000286c

00000b40 <panic>:
     b40:	e92d4800 	push	{fp, lr}
     b44:	e28db004 	add	fp, sp, #4
     b48:	e24dd008 	sub	sp, sp, #8
     b4c:	e50b0008 	str	r0, [fp, #-8]
     b50:	e51b2008 	ldr	r2, [fp, #-8]
     b54:	e59f1008 	ldr	r1, [pc, #8]	@ b64 <panic+0x24>
     b58:	e3a00002 	mov	r0, #2
     b5c:	eb00057a 	bl	214c <printf>
     b60:	eb00044e 	bl	1ca0 <exit>
     b64:	0000287c 	.word	0x0000287c

00000b68 <fork1>:
     b68:	e92d4800 	push	{fp, lr}
     b6c:	e28db004 	add	fp, sp, #4
     b70:	e24dd008 	sub	sp, sp, #8
     b74:	eb000440 	bl	1c7c <fork>
     b78:	e50b0008 	str	r0, [fp, #-8]
     b7c:	e51b3008 	ldr	r3, [fp, #-8]
     b80:	e3730001 	cmn	r3, #1
     b84:	1a000001 	bne	b90 <fork1+0x28>
     b88:	e59f0010 	ldr	r0, [pc, #16]	@ ba0 <fork1+0x38>
     b8c:	ebffffeb 	bl	b40 <panic>
     b90:	e51b3008 	ldr	r3, [fp, #-8]
     b94:	e1a00003 	mov	r0, r3
     b98:	e24bd004 	sub	sp, fp, #4
     b9c:	e8bd8800 	pop	{fp, pc}
     ba0:	00002880 	.word	0x00002880

00000ba4 <execcmd>:
     ba4:	e92d4800 	push	{fp, lr}
     ba8:	e28db004 	add	fp, sp, #4
     bac:	e24dd008 	sub	sp, sp, #8
     bb0:	e3a00054 	mov	r0, #84	@ 0x54
     bb4:	eb000673 	bl	2588 <malloc>
     bb8:	e50b0008 	str	r0, [fp, #-8]
     bbc:	e3a02054 	mov	r2, #84	@ 0x54
     bc0:	e3a01000 	mov	r1, #0
     bc4:	e51b0008 	ldr	r0, [fp, #-8]
     bc8:	eb000342 	bl	18d8 <memset>
     bcc:	e51b3008 	ldr	r3, [fp, #-8]
     bd0:	e3a02001 	mov	r2, #1
     bd4:	e5832000 	str	r2, [r3]
     bd8:	e51b3008 	ldr	r3, [fp, #-8]
     bdc:	e1a00003 	mov	r0, r3
     be0:	e24bd004 	sub	sp, fp, #4
     be4:	e8bd8800 	pop	{fp, pc}

00000be8 <redircmd>:
     be8:	e92d4800 	push	{fp, lr}
     bec:	e28db004 	add	fp, sp, #4
     bf0:	e24dd018 	sub	sp, sp, #24
     bf4:	e50b0010 	str	r0, [fp, #-16]
     bf8:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
     bfc:	e50b2018 	str	r2, [fp, #-24]	@ 0xffffffe8
     c00:	e50b301c 	str	r3, [fp, #-28]	@ 0xffffffe4
     c04:	e3a00018 	mov	r0, #24
     c08:	eb00065e 	bl	2588 <malloc>
     c0c:	e50b0008 	str	r0, [fp, #-8]
     c10:	e3a02018 	mov	r2, #24
     c14:	e3a01000 	mov	r1, #0
     c18:	e51b0008 	ldr	r0, [fp, #-8]
     c1c:	eb00032d 	bl	18d8 <memset>
     c20:	e51b3008 	ldr	r3, [fp, #-8]
     c24:	e3a02002 	mov	r2, #2
     c28:	e5832000 	str	r2, [r3]
     c2c:	e51b3008 	ldr	r3, [fp, #-8]
     c30:	e51b2010 	ldr	r2, [fp, #-16]
     c34:	e5832004 	str	r2, [r3, #4]
     c38:	e51b3008 	ldr	r3, [fp, #-8]
     c3c:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
     c40:	e5832008 	str	r2, [r3, #8]
     c44:	e51b3008 	ldr	r3, [fp, #-8]
     c48:	e51b2018 	ldr	r2, [fp, #-24]	@ 0xffffffe8
     c4c:	e583200c 	str	r2, [r3, #12]
     c50:	e51b3008 	ldr	r3, [fp, #-8]
     c54:	e51b201c 	ldr	r2, [fp, #-28]	@ 0xffffffe4
     c58:	e5832010 	str	r2, [r3, #16]
     c5c:	e51b3008 	ldr	r3, [fp, #-8]
     c60:	e59b2004 	ldr	r2, [fp, #4]
     c64:	e5832014 	str	r2, [r3, #20]
     c68:	e51b3008 	ldr	r3, [fp, #-8]
     c6c:	e1a00003 	mov	r0, r3
     c70:	e24bd004 	sub	sp, fp, #4
     c74:	e8bd8800 	pop	{fp, pc}

00000c78 <pipecmd>:
     c78:	e92d4800 	push	{fp, lr}
     c7c:	e28db004 	add	fp, sp, #4
     c80:	e24dd010 	sub	sp, sp, #16
     c84:	e50b0010 	str	r0, [fp, #-16]
     c88:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
     c8c:	e3a0000c 	mov	r0, #12
     c90:	eb00063c 	bl	2588 <malloc>
     c94:	e50b0008 	str	r0, [fp, #-8]
     c98:	e3a0200c 	mov	r2, #12
     c9c:	e3a01000 	mov	r1, #0
     ca0:	e51b0008 	ldr	r0, [fp, #-8]
     ca4:	eb00030b 	bl	18d8 <memset>
     ca8:	e51b3008 	ldr	r3, [fp, #-8]
     cac:	e3a02003 	mov	r2, #3
     cb0:	e5832000 	str	r2, [r3]
     cb4:	e51b3008 	ldr	r3, [fp, #-8]
     cb8:	e51b2010 	ldr	r2, [fp, #-16]
     cbc:	e5832004 	str	r2, [r3, #4]
     cc0:	e51b3008 	ldr	r3, [fp, #-8]
     cc4:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
     cc8:	e5832008 	str	r2, [r3, #8]
     ccc:	e51b3008 	ldr	r3, [fp, #-8]
     cd0:	e1a00003 	mov	r0, r3
     cd4:	e24bd004 	sub	sp, fp, #4
     cd8:	e8bd8800 	pop	{fp, pc}

00000cdc <listcmd>:
     cdc:	e92d4800 	push	{fp, lr}
     ce0:	e28db004 	add	fp, sp, #4
     ce4:	e24dd010 	sub	sp, sp, #16
     ce8:	e50b0010 	str	r0, [fp, #-16]
     cec:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
     cf0:	e3a0000c 	mov	r0, #12
     cf4:	eb000623 	bl	2588 <malloc>
     cf8:	e50b0008 	str	r0, [fp, #-8]
     cfc:	e3a0200c 	mov	r2, #12
     d00:	e3a01000 	mov	r1, #0
     d04:	e51b0008 	ldr	r0, [fp, #-8]
     d08:	eb0002f2 	bl	18d8 <memset>
     d0c:	e51b3008 	ldr	r3, [fp, #-8]
     d10:	e3a02004 	mov	r2, #4
     d14:	e5832000 	str	r2, [r3]
     d18:	e51b3008 	ldr	r3, [fp, #-8]
     d1c:	e51b2010 	ldr	r2, [fp, #-16]
     d20:	e5832004 	str	r2, [r3, #4]
     d24:	e51b3008 	ldr	r3, [fp, #-8]
     d28:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
     d2c:	e5832008 	str	r2, [r3, #8]
     d30:	e51b3008 	ldr	r3, [fp, #-8]
     d34:	e1a00003 	mov	r0, r3
     d38:	e24bd004 	sub	sp, fp, #4
     d3c:	e8bd8800 	pop	{fp, pc}

00000d40 <backcmd>:
     d40:	e92d4800 	push	{fp, lr}
     d44:	e28db004 	add	fp, sp, #4
     d48:	e24dd010 	sub	sp, sp, #16
     d4c:	e50b0010 	str	r0, [fp, #-16]
     d50:	e3a00008 	mov	r0, #8
     d54:	eb00060b 	bl	2588 <malloc>
     d58:	e50b0008 	str	r0, [fp, #-8]
     d5c:	e3a02008 	mov	r2, #8
     d60:	e3a01000 	mov	r1, #0
     d64:	e51b0008 	ldr	r0, [fp, #-8]
     d68:	eb0002da 	bl	18d8 <memset>
     d6c:	e51b3008 	ldr	r3, [fp, #-8]
     d70:	e3a02005 	mov	r2, #5
     d74:	e5832000 	str	r2, [r3]
     d78:	e51b3008 	ldr	r3, [fp, #-8]
     d7c:	e51b2010 	ldr	r2, [fp, #-16]
     d80:	e5832004 	str	r2, [r3, #4]
     d84:	e51b3008 	ldr	r3, [fp, #-8]
     d88:	e1a00003 	mov	r0, r3
     d8c:	e24bd004 	sub	sp, fp, #4
     d90:	e8bd8800 	pop	{fp, pc}

00000d94 <gettoken>:
     d94:	e92d4800 	push	{fp, lr}
     d98:	e28db004 	add	fp, sp, #4
     d9c:	e24dd018 	sub	sp, sp, #24
     da0:	e50b0010 	str	r0, [fp, #-16]
     da4:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
     da8:	e50b2018 	str	r2, [fp, #-24]	@ 0xffffffe8
     dac:	e50b301c 	str	r3, [fp, #-28]	@ 0xffffffe4
     db0:	e51b3010 	ldr	r3, [fp, #-16]
     db4:	e5933000 	ldr	r3, [r3]
     db8:	e50b3008 	str	r3, [fp, #-8]
     dbc:	ea000002 	b	dcc <gettoken+0x38>
     dc0:	e51b3008 	ldr	r3, [fp, #-8]
     dc4:	e2833001 	add	r3, r3, #1
     dc8:	e50b3008 	str	r3, [fp, #-8]
     dcc:	e51b2008 	ldr	r2, [fp, #-8]
     dd0:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
     dd4:	e1520003 	cmp	r2, r3
     dd8:	2a000007 	bcs	dfc <gettoken+0x68>
     ddc:	e51b3008 	ldr	r3, [fp, #-8]
     de0:	e5d33000 	ldrb	r3, [r3]
     de4:	e1a01003 	mov	r1, r3
     de8:	e59f0214 	ldr	r0, [pc, #532]	@ 1004 <gettoken+0x270>
     dec:	eb000303 	bl	1a00 <strchr>
     df0:	e1a03000 	mov	r3, r0
     df4:	e3530000 	cmp	r3, #0
     df8:	1afffff0 	bne	dc0 <gettoken+0x2c>
     dfc:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     e00:	e3530000 	cmp	r3, #0
     e04:	0a000002 	beq	e14 <gettoken+0x80>
     e08:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     e0c:	e51b2008 	ldr	r2, [fp, #-8]
     e10:	e5832000 	str	r2, [r3]
     e14:	e51b3008 	ldr	r3, [fp, #-8]
     e18:	e5d33000 	ldrb	r3, [r3]
     e1c:	e50b300c 	str	r3, [fp, #-12]
     e20:	e51b3008 	ldr	r3, [fp, #-8]
     e24:	e5d33000 	ldrb	r3, [r3]
     e28:	e353007c 	cmp	r3, #124	@ 0x7c
     e2c:	0a000026 	beq	ecc <gettoken+0x138>
     e30:	e353007c 	cmp	r3, #124	@ 0x7c
     e34:	ca000035 	bgt	f10 <gettoken+0x17c>
     e38:	e3530000 	cmp	r3, #0
     e3c:	0a00004e 	beq	f7c <gettoken+0x1e8>
     e40:	e3530000 	cmp	r3, #0
     e44:	ba000031 	blt	f10 <gettoken+0x17c>
     e48:	e353003e 	cmp	r3, #62	@ 0x3e
     e4c:	ca00002f 	bgt	f10 <gettoken+0x17c>
     e50:	e3530026 	cmp	r3, #38	@ 0x26
     e54:	ba00002d 	blt	f10 <gettoken+0x17c>
     e58:	e2433026 	sub	r3, r3, #38	@ 0x26
     e5c:	e3530018 	cmp	r3, #24
     e60:	979ff103 	ldrls	pc, [pc, r3, lsl #2]
     e64:	ea000029 	b	f10 <gettoken+0x17c>
     e68:	00000ecc 	.word	0x00000ecc
     e6c:	00000f10 	.word	0x00000f10
     e70:	00000ecc 	.word	0x00000ecc
     e74:	00000ecc 	.word	0x00000ecc
     e78:	00000f10 	.word	0x00000f10
     e7c:	00000f10 	.word	0x00000f10
     e80:	00000f10 	.word	0x00000f10
     e84:	00000f10 	.word	0x00000f10
     e88:	00000f10 	.word	0x00000f10
     e8c:	00000f10 	.word	0x00000f10
     e90:	00000f10 	.word	0x00000f10
     e94:	00000f10 	.word	0x00000f10
     e98:	00000f10 	.word	0x00000f10
     e9c:	00000f10 	.word	0x00000f10
     ea0:	00000f10 	.word	0x00000f10
     ea4:	00000f10 	.word	0x00000f10
     ea8:	00000f10 	.word	0x00000f10
     eac:	00000f10 	.word	0x00000f10
     eb0:	00000f10 	.word	0x00000f10
     eb4:	00000f10 	.word	0x00000f10
     eb8:	00000f10 	.word	0x00000f10
     ebc:	00000ecc 	.word	0x00000ecc
     ec0:	00000ecc 	.word	0x00000ecc
     ec4:	00000f10 	.word	0x00000f10
     ec8:	00000edc 	.word	0x00000edc
     ecc:	e51b3008 	ldr	r3, [fp, #-8]
     ed0:	e2833001 	add	r3, r3, #1
     ed4:	e50b3008 	str	r3, [fp, #-8]
     ed8:	ea00002c 	b	f90 <gettoken+0x1fc>
     edc:	e51b3008 	ldr	r3, [fp, #-8]
     ee0:	e2833001 	add	r3, r3, #1
     ee4:	e50b3008 	str	r3, [fp, #-8]
     ee8:	e51b3008 	ldr	r3, [fp, #-8]
     eec:	e5d33000 	ldrb	r3, [r3]
     ef0:	e353003e 	cmp	r3, #62	@ 0x3e
     ef4:	1a000022 	bne	f84 <gettoken+0x1f0>
     ef8:	e3a0302b 	mov	r3, #43	@ 0x2b
     efc:	e50b300c 	str	r3, [fp, #-12]
     f00:	e51b3008 	ldr	r3, [fp, #-8]
     f04:	e2833001 	add	r3, r3, #1
     f08:	e50b3008 	str	r3, [fp, #-8]
     f0c:	ea00001c 	b	f84 <gettoken+0x1f0>
     f10:	e3a03061 	mov	r3, #97	@ 0x61
     f14:	e50b300c 	str	r3, [fp, #-12]
     f18:	ea000002 	b	f28 <gettoken+0x194>
     f1c:	e51b3008 	ldr	r3, [fp, #-8]
     f20:	e2833001 	add	r3, r3, #1
     f24:	e50b3008 	str	r3, [fp, #-8]
     f28:	e51b2008 	ldr	r2, [fp, #-8]
     f2c:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
     f30:	e1520003 	cmp	r2, r3
     f34:	2a000014 	bcs	f8c <gettoken+0x1f8>
     f38:	e51b3008 	ldr	r3, [fp, #-8]
     f3c:	e5d33000 	ldrb	r3, [r3]
     f40:	e1a01003 	mov	r1, r3
     f44:	e59f00b8 	ldr	r0, [pc, #184]	@ 1004 <gettoken+0x270>
     f48:	eb0002ac 	bl	1a00 <strchr>
     f4c:	e1a03000 	mov	r3, r0
     f50:	e3530000 	cmp	r3, #0
     f54:	1a00000c 	bne	f8c <gettoken+0x1f8>
     f58:	e51b3008 	ldr	r3, [fp, #-8]
     f5c:	e5d33000 	ldrb	r3, [r3]
     f60:	e1a01003 	mov	r1, r3
     f64:	e59f009c 	ldr	r0, [pc, #156]	@ 1008 <gettoken+0x274>
     f68:	eb0002a4 	bl	1a00 <strchr>
     f6c:	e1a03000 	mov	r3, r0
     f70:	e3530000 	cmp	r3, #0
     f74:	0affffe8 	beq	f1c <gettoken+0x188>
     f78:	ea000003 	b	f8c <gettoken+0x1f8>
     f7c:	e1a00000 	nop			@ (mov r0, r0)
     f80:	ea000002 	b	f90 <gettoken+0x1fc>
     f84:	e1a00000 	nop			@ (mov r0, r0)
     f88:	ea000000 	b	f90 <gettoken+0x1fc>
     f8c:	e1a00000 	nop			@ (mov r0, r0)
     f90:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     f94:	e3530000 	cmp	r3, #0
     f98:	0a000006 	beq	fb8 <gettoken+0x224>
     f9c:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     fa0:	e51b2008 	ldr	r2, [fp, #-8]
     fa4:	e5832000 	str	r2, [r3]
     fa8:	ea000002 	b	fb8 <gettoken+0x224>
     fac:	e51b3008 	ldr	r3, [fp, #-8]
     fb0:	e2833001 	add	r3, r3, #1
     fb4:	e50b3008 	str	r3, [fp, #-8]
     fb8:	e51b2008 	ldr	r2, [fp, #-8]
     fbc:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
     fc0:	e1520003 	cmp	r2, r3
     fc4:	2a000007 	bcs	fe8 <gettoken+0x254>
     fc8:	e51b3008 	ldr	r3, [fp, #-8]
     fcc:	e5d33000 	ldrb	r3, [r3]
     fd0:	e1a01003 	mov	r1, r3
     fd4:	e59f0028 	ldr	r0, [pc, #40]	@ 1004 <gettoken+0x270>
     fd8:	eb000288 	bl	1a00 <strchr>
     fdc:	e1a03000 	mov	r3, r0
     fe0:	e3530000 	cmp	r3, #0
     fe4:	1afffff0 	bne	fac <gettoken+0x218>
     fe8:	e51b3010 	ldr	r3, [fp, #-16]
     fec:	e51b2008 	ldr	r2, [fp, #-8]
     ff0:	e5832000 	str	r2, [r3]
     ff4:	e51b300c 	ldr	r3, [fp, #-12]
     ff8:	e1a00003 	mov	r0, r3
     ffc:	e24bd004 	sub	sp, fp, #4
    1000:	e8bd8800 	pop	{fp, pc}
    1004:	00002918 	.word	0x00002918
    1008:	00002920 	.word	0x00002920

0000100c <peek>:
    100c:	e92d4800 	push	{fp, lr}
    1010:	e28db004 	add	fp, sp, #4
    1014:	e24dd018 	sub	sp, sp, #24
    1018:	e50b0010 	str	r0, [fp, #-16]
    101c:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
    1020:	e50b2018 	str	r2, [fp, #-24]	@ 0xffffffe8
    1024:	e51b3010 	ldr	r3, [fp, #-16]
    1028:	e5933000 	ldr	r3, [r3]
    102c:	e50b3008 	str	r3, [fp, #-8]
    1030:	ea000002 	b	1040 <peek+0x34>
    1034:	e51b3008 	ldr	r3, [fp, #-8]
    1038:	e2833001 	add	r3, r3, #1
    103c:	e50b3008 	str	r3, [fp, #-8]
    1040:	e51b2008 	ldr	r2, [fp, #-8]
    1044:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
    1048:	e1520003 	cmp	r2, r3
    104c:	2a000007 	bcs	1070 <peek+0x64>
    1050:	e51b3008 	ldr	r3, [fp, #-8]
    1054:	e5d33000 	ldrb	r3, [r3]
    1058:	e1a01003 	mov	r1, r3
    105c:	e59f0060 	ldr	r0, [pc, #96]	@ 10c4 <peek+0xb8>
    1060:	eb000266 	bl	1a00 <strchr>
    1064:	e1a03000 	mov	r3, r0
    1068:	e3530000 	cmp	r3, #0
    106c:	1afffff0 	bne	1034 <peek+0x28>
    1070:	e51b3010 	ldr	r3, [fp, #-16]
    1074:	e51b2008 	ldr	r2, [fp, #-8]
    1078:	e5832000 	str	r2, [r3]
    107c:	e51b3008 	ldr	r3, [fp, #-8]
    1080:	e5d33000 	ldrb	r3, [r3]
    1084:	e3530000 	cmp	r3, #0
    1088:	0a000009 	beq	10b4 <peek+0xa8>
    108c:	e51b3008 	ldr	r3, [fp, #-8]
    1090:	e5d33000 	ldrb	r3, [r3]
    1094:	e1a01003 	mov	r1, r3
    1098:	e51b0018 	ldr	r0, [fp, #-24]	@ 0xffffffe8
    109c:	eb000257 	bl	1a00 <strchr>
    10a0:	e1a03000 	mov	r3, r0
    10a4:	e3530000 	cmp	r3, #0
    10a8:	0a000001 	beq	10b4 <peek+0xa8>
    10ac:	e3a03001 	mov	r3, #1
    10b0:	ea000000 	b	10b8 <peek+0xac>
    10b4:	e3a03000 	mov	r3, #0
    10b8:	e1a00003 	mov	r0, r3
    10bc:	e24bd004 	sub	sp, fp, #4
    10c0:	e8bd8800 	pop	{fp, pc}
    10c4:	00002918 	.word	0x00002918

000010c8 <parsecmd>:
    10c8:	e92d4810 	push	{r4, fp, lr}
    10cc:	e28db008 	add	fp, sp, #8
    10d0:	e24dd014 	sub	sp, sp, #20
    10d4:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
    10d8:	e51b4018 	ldr	r4, [fp, #-24]	@ 0xffffffe8
    10dc:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
    10e0:	e1a00003 	mov	r0, r3
    10e4:	eb0001e6 	bl	1884 <strlen>
    10e8:	e1a03000 	mov	r3, r0
    10ec:	e0843003 	add	r3, r4, r3
    10f0:	e50b3010 	str	r3, [fp, #-16]
    10f4:	e24b3018 	sub	r3, fp, #24
    10f8:	e51b1010 	ldr	r1, [fp, #-16]
    10fc:	e1a00003 	mov	r0, r3
    1100:	eb000019 	bl	116c <parseline>
    1104:	e50b0014 	str	r0, [fp, #-20]	@ 0xffffffec
    1108:	e24b3018 	sub	r3, fp, #24
    110c:	e59f204c 	ldr	r2, [pc, #76]	@ 1160 <parsecmd+0x98>
    1110:	e51b1010 	ldr	r1, [fp, #-16]
    1114:	e1a00003 	mov	r0, r3
    1118:	ebffffbb 	bl	100c <peek>
    111c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
    1120:	e51b2010 	ldr	r2, [fp, #-16]
    1124:	e1520003 	cmp	r2, r3
    1128:	0a000006 	beq	1148 <parsecmd+0x80>
    112c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
    1130:	e1a02003 	mov	r2, r3
    1134:	e59f1028 	ldr	r1, [pc, #40]	@ 1164 <parsecmd+0x9c>
    1138:	e3a00002 	mov	r0, #2
    113c:	eb000402 	bl	214c <printf>
    1140:	e59f0020 	ldr	r0, [pc, #32]	@ 1168 <parsecmd+0xa0>
    1144:	ebfffe7d 	bl	b40 <panic>
    1148:	e51b0014 	ldr	r0, [fp, #-20]	@ 0xffffffec
    114c:	eb00013c 	bl	1644 <nulterminate>
    1150:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
    1154:	e1a00003 	mov	r0, r3
    1158:	e24bd008 	sub	sp, fp, #8
    115c:	e8bd8810 	pop	{r4, fp, pc}
    1160:	00002814 	.word	0x00002814
    1164:	00002888 	.word	0x00002888
    1168:	00002898 	.word	0x00002898

0000116c <parseline>:
    116c:	e92d4800 	push	{fp, lr}
    1170:	e28db004 	add	fp, sp, #4
    1174:	e24dd010 	sub	sp, sp, #16
    1178:	e50b0010 	str	r0, [fp, #-16]
    117c:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
    1180:	e51b1014 	ldr	r1, [fp, #-20]	@ 0xffffffec
    1184:	e51b0010 	ldr	r0, [fp, #-16]
    1188:	eb00002a 	bl	1238 <parsepipe>
    118c:	e50b0008 	str	r0, [fp, #-8]
    1190:	ea000007 	b	11b4 <parseline+0x48>
    1194:	e3a03000 	mov	r3, #0
    1198:	e3a02000 	mov	r2, #0
    119c:	e51b1014 	ldr	r1, [fp, #-20]	@ 0xffffffec
    11a0:	e51b0010 	ldr	r0, [fp, #-16]
    11a4:	ebfffefa 	bl	d94 <gettoken>
    11a8:	e51b0008 	ldr	r0, [fp, #-8]
    11ac:	ebfffee3 	bl	d40 <backcmd>
    11b0:	e50b0008 	str	r0, [fp, #-8]
    11b4:	e59f2074 	ldr	r2, [pc, #116]	@ 1230 <parseline+0xc4>
    11b8:	e51b1014 	ldr	r1, [fp, #-20]	@ 0xffffffec
    11bc:	e51b0010 	ldr	r0, [fp, #-16]
    11c0:	ebffff91 	bl	100c <peek>
    11c4:	e1a03000 	mov	r3, r0
    11c8:	e3530000 	cmp	r3, #0
    11cc:	1afffff0 	bne	1194 <parseline+0x28>
    11d0:	e59f205c 	ldr	r2, [pc, #92]	@ 1234 <parseline+0xc8>
    11d4:	e51b1014 	ldr	r1, [fp, #-20]	@ 0xffffffec
    11d8:	e51b0010 	ldr	r0, [fp, #-16]
    11dc:	ebffff8a 	bl	100c <peek>
    11e0:	e1a03000 	mov	r3, r0
    11e4:	e3530000 	cmp	r3, #0
    11e8:	0a00000c 	beq	1220 <parseline+0xb4>
    11ec:	e3a03000 	mov	r3, #0
    11f0:	e3a02000 	mov	r2, #0
    11f4:	e51b1014 	ldr	r1, [fp, #-20]	@ 0xffffffec
    11f8:	e51b0010 	ldr	r0, [fp, #-16]
    11fc:	ebfffee4 	bl	d94 <gettoken>
    1200:	e51b1014 	ldr	r1, [fp, #-20]	@ 0xffffffec
    1204:	e51b0010 	ldr	r0, [fp, #-16]
    1208:	ebffffd7 	bl	116c <parseline>
    120c:	e1a03000 	mov	r3, r0
    1210:	e1a01003 	mov	r1, r3
    1214:	e51b0008 	ldr	r0, [fp, #-8]
    1218:	ebfffeaf 	bl	cdc <listcmd>
    121c:	e50b0008 	str	r0, [fp, #-8]
    1220:	e51b3008 	ldr	r3, [fp, #-8]
    1224:	e1a00003 	mov	r0, r3
    1228:	e24bd004 	sub	sp, fp, #4
    122c:	e8bd8800 	pop	{fp, pc}
    1230:	000028a0 	.word	0x000028a0
    1234:	000028a4 	.word	0x000028a4

00001238 <parsepipe>:
    1238:	e92d4800 	push	{fp, lr}
    123c:	e28db004 	add	fp, sp, #4
    1240:	e24dd010 	sub	sp, sp, #16
    1244:	e50b0010 	str	r0, [fp, #-16]
    1248:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
    124c:	e51b1014 	ldr	r1, [fp, #-20]	@ 0xffffffec
    1250:	e51b0010 	ldr	r0, [fp, #-16]
    1254:	eb000097 	bl	14b8 <parseexec>
    1258:	e50b0008 	str	r0, [fp, #-8]
    125c:	e59f2058 	ldr	r2, [pc, #88]	@ 12bc <parsepipe+0x84>
    1260:	e51b1014 	ldr	r1, [fp, #-20]	@ 0xffffffec
    1264:	e51b0010 	ldr	r0, [fp, #-16]
    1268:	ebffff67 	bl	100c <peek>
    126c:	e1a03000 	mov	r3, r0
    1270:	e3530000 	cmp	r3, #0
    1274:	0a00000c 	beq	12ac <parsepipe+0x74>
    1278:	e3a03000 	mov	r3, #0
    127c:	e3a02000 	mov	r2, #0
    1280:	e51b1014 	ldr	r1, [fp, #-20]	@ 0xffffffec
    1284:	e51b0010 	ldr	r0, [fp, #-16]
    1288:	ebfffec1 	bl	d94 <gettoken>
    128c:	e51b1014 	ldr	r1, [fp, #-20]	@ 0xffffffec
    1290:	e51b0010 	ldr	r0, [fp, #-16]
    1294:	ebffffe7 	bl	1238 <parsepipe>
    1298:	e1a03000 	mov	r3, r0
    129c:	e1a01003 	mov	r1, r3
    12a0:	e51b0008 	ldr	r0, [fp, #-8]
    12a4:	ebfffe73 	bl	c78 <pipecmd>
    12a8:	e50b0008 	str	r0, [fp, #-8]
    12ac:	e51b3008 	ldr	r3, [fp, #-8]
    12b0:	e1a00003 	mov	r0, r3
    12b4:	e24bd004 	sub	sp, fp, #4
    12b8:	e8bd8800 	pop	{fp, pc}
    12bc:	000028a8 	.word	0x000028a8

000012c0 <parseredirs>:
    12c0:	e92d4800 	push	{fp, lr}
    12c4:	e28db004 	add	fp, sp, #4
    12c8:	e24dd028 	sub	sp, sp, #40	@ 0x28
    12cc:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
    12d0:	e50b101c 	str	r1, [fp, #-28]	@ 0xffffffe4
    12d4:	e50b2020 	str	r2, [fp, #-32]	@ 0xffffffe0
    12d8:	ea000036 	b	13b8 <parseredirs+0xf8>
    12dc:	e3a03000 	mov	r3, #0
    12e0:	e3a02000 	mov	r2, #0
    12e4:	e51b1020 	ldr	r1, [fp, #-32]	@ 0xffffffe0
    12e8:	e51b001c 	ldr	r0, [fp, #-28]	@ 0xffffffe4
    12ec:	ebfffea8 	bl	d94 <gettoken>
    12f0:	e50b0008 	str	r0, [fp, #-8]
    12f4:	e24b3010 	sub	r3, fp, #16
    12f8:	e24b200c 	sub	r2, fp, #12
    12fc:	e51b1020 	ldr	r1, [fp, #-32]	@ 0xffffffe0
    1300:	e51b001c 	ldr	r0, [fp, #-28]	@ 0xffffffe4
    1304:	ebfffea2 	bl	d94 <gettoken>
    1308:	e1a03000 	mov	r3, r0
    130c:	e3530061 	cmp	r3, #97	@ 0x61
    1310:	0a000001 	beq	131c <parseredirs+0x5c>
    1314:	e59f00c8 	ldr	r0, [pc, #200]	@ 13e4 <parseredirs+0x124>
    1318:	ebfffe08 	bl	b40 <panic>
    131c:	e51b3008 	ldr	r3, [fp, #-8]
    1320:	e353003e 	cmp	r3, #62	@ 0x3e
    1324:	0a000011 	beq	1370 <parseredirs+0xb0>
    1328:	e51b3008 	ldr	r3, [fp, #-8]
    132c:	e353003e 	cmp	r3, #62	@ 0x3e
    1330:	ca000020 	bgt	13b8 <parseredirs+0xf8>
    1334:	e51b3008 	ldr	r3, [fp, #-8]
    1338:	e353002b 	cmp	r3, #43	@ 0x2b
    133c:	0a000014 	beq	1394 <parseredirs+0xd4>
    1340:	e51b3008 	ldr	r3, [fp, #-8]
    1344:	e353003c 	cmp	r3, #60	@ 0x3c
    1348:	1a00001a 	bne	13b8 <parseredirs+0xf8>
    134c:	e51b100c 	ldr	r1, [fp, #-12]
    1350:	e51b2010 	ldr	r2, [fp, #-16]
    1354:	e3a03000 	mov	r3, #0
    1358:	e58d3000 	str	r3, [sp]
    135c:	e3a03000 	mov	r3, #0
    1360:	e51b0018 	ldr	r0, [fp, #-24]	@ 0xffffffe8
    1364:	ebfffe1f 	bl	be8 <redircmd>
    1368:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
    136c:	ea000011 	b	13b8 <parseredirs+0xf8>
    1370:	e51b100c 	ldr	r1, [fp, #-12]
    1374:	e51b2010 	ldr	r2, [fp, #-16]
    1378:	e3a03001 	mov	r3, #1
    137c:	e58d3000 	str	r3, [sp]
    1380:	e59f3060 	ldr	r3, [pc, #96]	@ 13e8 <parseredirs+0x128>
    1384:	e51b0018 	ldr	r0, [fp, #-24]	@ 0xffffffe8
    1388:	ebfffe16 	bl	be8 <redircmd>
    138c:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
    1390:	ea000008 	b	13b8 <parseredirs+0xf8>
    1394:	e51b100c 	ldr	r1, [fp, #-12]
    1398:	e51b2010 	ldr	r2, [fp, #-16]
    139c:	e3a03001 	mov	r3, #1
    13a0:	e58d3000 	str	r3, [sp]
    13a4:	e59f303c 	ldr	r3, [pc, #60]	@ 13e8 <parseredirs+0x128>
    13a8:	e51b0018 	ldr	r0, [fp, #-24]	@ 0xffffffe8
    13ac:	ebfffe0d 	bl	be8 <redircmd>
    13b0:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
    13b4:	e1a00000 	nop			@ (mov r0, r0)
    13b8:	e59f202c 	ldr	r2, [pc, #44]	@ 13ec <parseredirs+0x12c>
    13bc:	e51b1020 	ldr	r1, [fp, #-32]	@ 0xffffffe0
    13c0:	e51b001c 	ldr	r0, [fp, #-28]	@ 0xffffffe4
    13c4:	ebffff10 	bl	100c <peek>
    13c8:	e1a03000 	mov	r3, r0
    13cc:	e3530000 	cmp	r3, #0
    13d0:	1affffc1 	bne	12dc <parseredirs+0x1c>
    13d4:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
    13d8:	e1a00003 	mov	r0, r3
    13dc:	e24bd004 	sub	sp, fp, #4
    13e0:	e8bd8800 	pop	{fp, pc}
    13e4:	000028ac 	.word	0x000028ac
    13e8:	00000201 	.word	0x00000201
    13ec:	000028cc 	.word	0x000028cc

000013f0 <parseblock>:
    13f0:	e92d4800 	push	{fp, lr}
    13f4:	e28db004 	add	fp, sp, #4
    13f8:	e24dd010 	sub	sp, sp, #16
    13fc:	e50b0010 	str	r0, [fp, #-16]
    1400:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
    1404:	e59f209c 	ldr	r2, [pc, #156]	@ 14a8 <parseblock+0xb8>
    1408:	e51b1014 	ldr	r1, [fp, #-20]	@ 0xffffffec
    140c:	e51b0010 	ldr	r0, [fp, #-16]
    1410:	ebfffefd 	bl	100c <peek>
    1414:	e1a03000 	mov	r3, r0
    1418:	e3530000 	cmp	r3, #0
    141c:	1a000001 	bne	1428 <parseblock+0x38>
    1420:	e59f0084 	ldr	r0, [pc, #132]	@ 14ac <parseblock+0xbc>
    1424:	ebfffdc5 	bl	b40 <panic>
    1428:	e3a03000 	mov	r3, #0
    142c:	e3a02000 	mov	r2, #0
    1430:	e51b1014 	ldr	r1, [fp, #-20]	@ 0xffffffec
    1434:	e51b0010 	ldr	r0, [fp, #-16]
    1438:	ebfffe55 	bl	d94 <gettoken>
    143c:	e51b1014 	ldr	r1, [fp, #-20]	@ 0xffffffec
    1440:	e51b0010 	ldr	r0, [fp, #-16]
    1444:	ebffff48 	bl	116c <parseline>
    1448:	e50b0008 	str	r0, [fp, #-8]
    144c:	e59f205c 	ldr	r2, [pc, #92]	@ 14b0 <parseblock+0xc0>
    1450:	e51b1014 	ldr	r1, [fp, #-20]	@ 0xffffffec
    1454:	e51b0010 	ldr	r0, [fp, #-16]
    1458:	ebfffeeb 	bl	100c <peek>
    145c:	e1a03000 	mov	r3, r0
    1460:	e3530000 	cmp	r3, #0
    1464:	1a000001 	bne	1470 <parseblock+0x80>
    1468:	e59f0044 	ldr	r0, [pc, #68]	@ 14b4 <parseblock+0xc4>
    146c:	ebfffdb3 	bl	b40 <panic>
    1470:	e3a03000 	mov	r3, #0
    1474:	e3a02000 	mov	r2, #0
    1478:	e51b1014 	ldr	r1, [fp, #-20]	@ 0xffffffec
    147c:	e51b0010 	ldr	r0, [fp, #-16]
    1480:	ebfffe43 	bl	d94 <gettoken>
    1484:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
    1488:	e51b1010 	ldr	r1, [fp, #-16]
    148c:	e51b0008 	ldr	r0, [fp, #-8]
    1490:	ebffff8a 	bl	12c0 <parseredirs>
    1494:	e50b0008 	str	r0, [fp, #-8]
    1498:	e51b3008 	ldr	r3, [fp, #-8]
    149c:	e1a00003 	mov	r0, r3
    14a0:	e24bd004 	sub	sp, fp, #4
    14a4:	e8bd8800 	pop	{fp, pc}
    14a8:	000028d0 	.word	0x000028d0
    14ac:	000028d4 	.word	0x000028d4
    14b0:	000028e0 	.word	0x000028e0
    14b4:	000028e4 	.word	0x000028e4

000014b8 <parseexec>:
    14b8:	e92d4800 	push	{fp, lr}
    14bc:	e28db004 	add	fp, sp, #4
    14c0:	e24dd020 	sub	sp, sp, #32
    14c4:	e50b0020 	str	r0, [fp, #-32]	@ 0xffffffe0
    14c8:	e50b1024 	str	r1, [fp, #-36]	@ 0xffffffdc
    14cc:	e59f2160 	ldr	r2, [pc, #352]	@ 1634 <parseexec+0x17c>
    14d0:	e51b1024 	ldr	r1, [fp, #-36]	@ 0xffffffdc
    14d4:	e51b0020 	ldr	r0, [fp, #-32]	@ 0xffffffe0
    14d8:	ebfffecb 	bl	100c <peek>
    14dc:	e1a03000 	mov	r3, r0
    14e0:	e3530000 	cmp	r3, #0
    14e4:	0a000004 	beq	14fc <parseexec+0x44>
    14e8:	e51b1024 	ldr	r1, [fp, #-36]	@ 0xffffffdc
    14ec:	e51b0020 	ldr	r0, [fp, #-32]	@ 0xffffffe0
    14f0:	ebffffbe 	bl	13f0 <parseblock>
    14f4:	e1a03000 	mov	r3, r0
    14f8:	ea00004a 	b	1628 <parseexec+0x170>
    14fc:	ebfffda8 	bl	ba4 <execcmd>
    1500:	e50b000c 	str	r0, [fp, #-12]
    1504:	e51b300c 	ldr	r3, [fp, #-12]
    1508:	e50b3010 	str	r3, [fp, #-16]
    150c:	e3a03000 	mov	r3, #0
    1510:	e50b3008 	str	r3, [fp, #-8]
    1514:	e51b2024 	ldr	r2, [fp, #-36]	@ 0xffffffdc
    1518:	e51b1020 	ldr	r1, [fp, #-32]	@ 0xffffffe0
    151c:	e51b000c 	ldr	r0, [fp, #-12]
    1520:	ebffff66 	bl	12c0 <parseredirs>
    1524:	e50b000c 	str	r0, [fp, #-12]
    1528:	ea000027 	b	15cc <parseexec+0x114>
    152c:	e24b301c 	sub	r3, fp, #28
    1530:	e24b2018 	sub	r2, fp, #24
    1534:	e51b1024 	ldr	r1, [fp, #-36]	@ 0xffffffdc
    1538:	e51b0020 	ldr	r0, [fp, #-32]	@ 0xffffffe0
    153c:	ebfffe14 	bl	d94 <gettoken>
    1540:	e50b0014 	str	r0, [fp, #-20]	@ 0xffffffec
    1544:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
    1548:	e3530000 	cmp	r3, #0
    154c:	0a000026 	beq	15ec <parseexec+0x134>
    1550:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
    1554:	e3530061 	cmp	r3, #97	@ 0x61
    1558:	0a000001 	beq	1564 <parseexec+0xac>
    155c:	e59f00d4 	ldr	r0, [pc, #212]	@ 1638 <parseexec+0x180>
    1560:	ebfffd76 	bl	b40 <panic>
    1564:	e51b2018 	ldr	r2, [fp, #-24]	@ 0xffffffe8
    1568:	e51b1010 	ldr	r1, [fp, #-16]
    156c:	e51b3008 	ldr	r3, [fp, #-8]
    1570:	e1a03103 	lsl	r3, r3, #2
    1574:	e0813003 	add	r3, r1, r3
    1578:	e5832004 	str	r2, [r3, #4]
    157c:	e51b201c 	ldr	r2, [fp, #-28]	@ 0xffffffe4
    1580:	e51b1010 	ldr	r1, [fp, #-16]
    1584:	e51b3008 	ldr	r3, [fp, #-8]
    1588:	e283300a 	add	r3, r3, #10
    158c:	e1a03103 	lsl	r3, r3, #2
    1590:	e0813003 	add	r3, r1, r3
    1594:	e5832004 	str	r2, [r3, #4]
    1598:	e51b3008 	ldr	r3, [fp, #-8]
    159c:	e2833001 	add	r3, r3, #1
    15a0:	e50b3008 	str	r3, [fp, #-8]
    15a4:	e51b3008 	ldr	r3, [fp, #-8]
    15a8:	e3530009 	cmp	r3, #9
    15ac:	da000001 	ble	15b8 <parseexec+0x100>
    15b0:	e59f0084 	ldr	r0, [pc, #132]	@ 163c <parseexec+0x184>
    15b4:	ebfffd61 	bl	b40 <panic>
    15b8:	e51b2024 	ldr	r2, [fp, #-36]	@ 0xffffffdc
    15bc:	e51b1020 	ldr	r1, [fp, #-32]	@ 0xffffffe0
    15c0:	e51b000c 	ldr	r0, [fp, #-12]
    15c4:	ebffff3d 	bl	12c0 <parseredirs>
    15c8:	e50b000c 	str	r0, [fp, #-12]
    15cc:	e59f206c 	ldr	r2, [pc, #108]	@ 1640 <parseexec+0x188>
    15d0:	e51b1024 	ldr	r1, [fp, #-36]	@ 0xffffffdc
    15d4:	e51b0020 	ldr	r0, [fp, #-32]	@ 0xffffffe0
    15d8:	ebfffe8b 	bl	100c <peek>
    15dc:	e1a03000 	mov	r3, r0
    15e0:	e3530000 	cmp	r3, #0
    15e4:	0affffd0 	beq	152c <parseexec+0x74>
    15e8:	ea000000 	b	15f0 <parseexec+0x138>
    15ec:	e1a00000 	nop			@ (mov r0, r0)
    15f0:	e51b2010 	ldr	r2, [fp, #-16]
    15f4:	e51b3008 	ldr	r3, [fp, #-8]
    15f8:	e1a03103 	lsl	r3, r3, #2
    15fc:	e0823003 	add	r3, r2, r3
    1600:	e3a02000 	mov	r2, #0
    1604:	e5832004 	str	r2, [r3, #4]
    1608:	e51b2010 	ldr	r2, [fp, #-16]
    160c:	e51b3008 	ldr	r3, [fp, #-8]
    1610:	e283300a 	add	r3, r3, #10
    1614:	e1a03103 	lsl	r3, r3, #2
    1618:	e0823003 	add	r3, r2, r3
    161c:	e3a02000 	mov	r2, #0
    1620:	e5832004 	str	r2, [r3, #4]
    1624:	e51b300c 	ldr	r3, [fp, #-12]
    1628:	e1a00003 	mov	r0, r3
    162c:	e24bd004 	sub	sp, fp, #4
    1630:	e8bd8800 	pop	{fp, pc}
    1634:	000028d0 	.word	0x000028d0
    1638:	00002898 	.word	0x00002898
    163c:	000028f8 	.word	0x000028f8
    1640:	00002908 	.word	0x00002908

00001644 <nulterminate>:
    1644:	e92d4800 	push	{fp, lr}
    1648:	e28db004 	add	fp, sp, #4
    164c:	e24dd020 	sub	sp, sp, #32
    1650:	e50b0020 	str	r0, [fp, #-32]	@ 0xffffffe0
    1654:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
    1658:	e3530000 	cmp	r3, #0
    165c:	1a000001 	bne	1668 <nulterminate+0x24>
    1660:	e3a03000 	mov	r3, #0
    1664:	ea00004b 	b	1798 <nulterminate+0x154>
    1668:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
    166c:	e5933000 	ldr	r3, [r3]
    1670:	e2433001 	sub	r3, r3, #1
    1674:	e3530004 	cmp	r3, #4
    1678:	979ff103 	ldrls	pc, [pc, r3, lsl #2]
    167c:	ea000044 	b	1794 <nulterminate+0x150>
    1680:	00001694 	.word	0x00001694
    1684:	000016f4 	.word	0x000016f4
    1688:	00001720 	.word	0x00001720
    168c:	0000174c 	.word	0x0000174c
    1690:	00001778 	.word	0x00001778
    1694:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
    1698:	e50b301c 	str	r3, [fp, #-28]	@ 0xffffffe4
    169c:	e3a03000 	mov	r3, #0
    16a0:	e50b3008 	str	r3, [fp, #-8]
    16a4:	ea00000a 	b	16d4 <nulterminate+0x90>
    16a8:	e51b201c 	ldr	r2, [fp, #-28]	@ 0xffffffe4
    16ac:	e51b3008 	ldr	r3, [fp, #-8]
    16b0:	e283300a 	add	r3, r3, #10
    16b4:	e1a03103 	lsl	r3, r3, #2
    16b8:	e0823003 	add	r3, r2, r3
    16bc:	e5933004 	ldr	r3, [r3, #4]
    16c0:	e3a02000 	mov	r2, #0
    16c4:	e5c32000 	strb	r2, [r3]
    16c8:	e51b3008 	ldr	r3, [fp, #-8]
    16cc:	e2833001 	add	r3, r3, #1
    16d0:	e50b3008 	str	r3, [fp, #-8]
    16d4:	e51b201c 	ldr	r2, [fp, #-28]	@ 0xffffffe4
    16d8:	e51b3008 	ldr	r3, [fp, #-8]
    16dc:	e1a03103 	lsl	r3, r3, #2
    16e0:	e0823003 	add	r3, r2, r3
    16e4:	e5933004 	ldr	r3, [r3, #4]
    16e8:	e3530000 	cmp	r3, #0
    16ec:	1affffed 	bne	16a8 <nulterminate+0x64>
    16f0:	ea000027 	b	1794 <nulterminate+0x150>
    16f4:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
    16f8:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
    16fc:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
    1700:	e5933004 	ldr	r3, [r3, #4]
    1704:	e1a00003 	mov	r0, r3
    1708:	ebffffcd 	bl	1644 <nulterminate>
    170c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
    1710:	e593300c 	ldr	r3, [r3, #12]
    1714:	e3a02000 	mov	r2, #0
    1718:	e5c32000 	strb	r2, [r3]
    171c:	ea00001c 	b	1794 <nulterminate+0x150>
    1720:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
    1724:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
    1728:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
    172c:	e5933004 	ldr	r3, [r3, #4]
    1730:	e1a00003 	mov	r0, r3
    1734:	ebffffc2 	bl	1644 <nulterminate>
    1738:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
    173c:	e5933008 	ldr	r3, [r3, #8]
    1740:	e1a00003 	mov	r0, r3
    1744:	ebffffbe 	bl	1644 <nulterminate>
    1748:	ea000011 	b	1794 <nulterminate+0x150>
    174c:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
    1750:	e50b3010 	str	r3, [fp, #-16]
    1754:	e51b3010 	ldr	r3, [fp, #-16]
    1758:	e5933004 	ldr	r3, [r3, #4]
    175c:	e1a00003 	mov	r0, r3
    1760:	ebffffb7 	bl	1644 <nulterminate>
    1764:	e51b3010 	ldr	r3, [fp, #-16]
    1768:	e5933008 	ldr	r3, [r3, #8]
    176c:	e1a00003 	mov	r0, r3
    1770:	ebffffb3 	bl	1644 <nulterminate>
    1774:	ea000006 	b	1794 <nulterminate+0x150>
    1778:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
    177c:	e50b300c 	str	r3, [fp, #-12]
    1780:	e51b300c 	ldr	r3, [fp, #-12]
    1784:	e5933004 	ldr	r3, [r3, #4]
    1788:	e1a00003 	mov	r0, r3
    178c:	ebffffac 	bl	1644 <nulterminate>
    1790:	e1a00000 	nop			@ (mov r0, r0)
    1794:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
    1798:	e1a00003 	mov	r0, r3
    179c:	e24bd004 	sub	sp, fp, #4
    17a0:	e8bd8800 	pop	{fp, pc}

000017a4 <strcpy>:
    17a4:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
    17a8:	e28db000 	add	fp, sp, #0
    17ac:	e24dd014 	sub	sp, sp, #20
    17b0:	e50b0010 	str	r0, [fp, #-16]
    17b4:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
    17b8:	e51b3010 	ldr	r3, [fp, #-16]
    17bc:	e50b3008 	str	r3, [fp, #-8]
    17c0:	e1a00000 	nop			@ (mov r0, r0)
    17c4:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
    17c8:	e2823001 	add	r3, r2, #1
    17cc:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
    17d0:	e51b3010 	ldr	r3, [fp, #-16]
    17d4:	e2831001 	add	r1, r3, #1
    17d8:	e50b1010 	str	r1, [fp, #-16]
    17dc:	e5d22000 	ldrb	r2, [r2]
    17e0:	e5c32000 	strb	r2, [r3]
    17e4:	e5d33000 	ldrb	r3, [r3]
    17e8:	e3530000 	cmp	r3, #0
    17ec:	1afffff4 	bne	17c4 <strcpy+0x20>
    17f0:	e51b3008 	ldr	r3, [fp, #-8]
    17f4:	e1a00003 	mov	r0, r3
    17f8:	e28bd000 	add	sp, fp, #0
    17fc:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
    1800:	e12fff1e 	bx	lr

00001804 <strcmp>:
    1804:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
    1808:	e28db000 	add	fp, sp, #0
    180c:	e24dd00c 	sub	sp, sp, #12
    1810:	e50b0008 	str	r0, [fp, #-8]
    1814:	e50b100c 	str	r1, [fp, #-12]
    1818:	ea000005 	b	1834 <strcmp+0x30>
    181c:	e51b3008 	ldr	r3, [fp, #-8]
    1820:	e2833001 	add	r3, r3, #1
    1824:	e50b3008 	str	r3, [fp, #-8]
    1828:	e51b300c 	ldr	r3, [fp, #-12]
    182c:	e2833001 	add	r3, r3, #1
    1830:	e50b300c 	str	r3, [fp, #-12]
    1834:	e51b3008 	ldr	r3, [fp, #-8]
    1838:	e5d33000 	ldrb	r3, [r3]
    183c:	e3530000 	cmp	r3, #0
    1840:	0a000005 	beq	185c <strcmp+0x58>
    1844:	e51b3008 	ldr	r3, [fp, #-8]
    1848:	e5d32000 	ldrb	r2, [r3]
    184c:	e51b300c 	ldr	r3, [fp, #-12]
    1850:	e5d33000 	ldrb	r3, [r3]
    1854:	e1520003 	cmp	r2, r3
    1858:	0affffef 	beq	181c <strcmp+0x18>
    185c:	e51b3008 	ldr	r3, [fp, #-8]
    1860:	e5d33000 	ldrb	r3, [r3]
    1864:	e1a02003 	mov	r2, r3
    1868:	e51b300c 	ldr	r3, [fp, #-12]
    186c:	e5d33000 	ldrb	r3, [r3]
    1870:	e0423003 	sub	r3, r2, r3
    1874:	e1a00003 	mov	r0, r3
    1878:	e28bd000 	add	sp, fp, #0
    187c:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
    1880:	e12fff1e 	bx	lr

00001884 <strlen>:
    1884:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
    1888:	e28db000 	add	fp, sp, #0
    188c:	e24dd014 	sub	sp, sp, #20
    1890:	e50b0010 	str	r0, [fp, #-16]
    1894:	e3a03000 	mov	r3, #0
    1898:	e50b3008 	str	r3, [fp, #-8]
    189c:	ea000002 	b	18ac <strlen+0x28>
    18a0:	e51b3008 	ldr	r3, [fp, #-8]
    18a4:	e2833001 	add	r3, r3, #1
    18a8:	e50b3008 	str	r3, [fp, #-8]
    18ac:	e51b3008 	ldr	r3, [fp, #-8]
    18b0:	e51b2010 	ldr	r2, [fp, #-16]
    18b4:	e0823003 	add	r3, r2, r3
    18b8:	e5d33000 	ldrb	r3, [r3]
    18bc:	e3530000 	cmp	r3, #0
    18c0:	1afffff6 	bne	18a0 <strlen+0x1c>
    18c4:	e51b3008 	ldr	r3, [fp, #-8]
    18c8:	e1a00003 	mov	r0, r3
    18cc:	e28bd000 	add	sp, fp, #0
    18d0:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
    18d4:	e12fff1e 	bx	lr

000018d8 <memset>:
    18d8:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
    18dc:	e28db000 	add	fp, sp, #0
    18e0:	e24dd024 	sub	sp, sp, #36	@ 0x24
    18e4:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
    18e8:	e50b101c 	str	r1, [fp, #-28]	@ 0xffffffe4
    18ec:	e50b2020 	str	r2, [fp, #-32]	@ 0xffffffe0
    18f0:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
    18f4:	e50b3008 	str	r3, [fp, #-8]
    18f8:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
    18fc:	e54b300d 	strb	r3, [fp, #-13]
    1900:	e55b200d 	ldrb	r2, [fp, #-13]
    1904:	e1a03002 	mov	r3, r2
    1908:	e1a03403 	lsl	r3, r3, #8
    190c:	e0833002 	add	r3, r3, r2
    1910:	e1a03803 	lsl	r3, r3, #16
    1914:	e1a02003 	mov	r2, r3
    1918:	e55b300d 	ldrb	r3, [fp, #-13]
    191c:	e1a03403 	lsl	r3, r3, #8
    1920:	e1822003 	orr	r2, r2, r3
    1924:	e55b300d 	ldrb	r3, [fp, #-13]
    1928:	e1823003 	orr	r3, r2, r3
    192c:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
    1930:	ea000008 	b	1958 <memset+0x80>
    1934:	e51b3008 	ldr	r3, [fp, #-8]
    1938:	e55b200d 	ldrb	r2, [fp, #-13]
    193c:	e5c32000 	strb	r2, [r3]
    1940:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
    1944:	e2433001 	sub	r3, r3, #1
    1948:	e50b3020 	str	r3, [fp, #-32]	@ 0xffffffe0
    194c:	e51b3008 	ldr	r3, [fp, #-8]
    1950:	e2833001 	add	r3, r3, #1
    1954:	e50b3008 	str	r3, [fp, #-8]
    1958:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
    195c:	e3530000 	cmp	r3, #0
    1960:	0a000003 	beq	1974 <memset+0x9c>
    1964:	e51b3008 	ldr	r3, [fp, #-8]
    1968:	e2033003 	and	r3, r3, #3
    196c:	e3530000 	cmp	r3, #0
    1970:	1affffef 	bne	1934 <memset+0x5c>
    1974:	e51b3008 	ldr	r3, [fp, #-8]
    1978:	e50b300c 	str	r3, [fp, #-12]
    197c:	ea000008 	b	19a4 <memset+0xcc>
    1980:	e51b300c 	ldr	r3, [fp, #-12]
    1984:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
    1988:	e5832000 	str	r2, [r3]
    198c:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
    1990:	e2433004 	sub	r3, r3, #4
    1994:	e50b3020 	str	r3, [fp, #-32]	@ 0xffffffe0
    1998:	e51b300c 	ldr	r3, [fp, #-12]
    199c:	e2833004 	add	r3, r3, #4
    19a0:	e50b300c 	str	r3, [fp, #-12]
    19a4:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
    19a8:	e3530003 	cmp	r3, #3
    19ac:	8afffff3 	bhi	1980 <memset+0xa8>
    19b0:	e51b300c 	ldr	r3, [fp, #-12]
    19b4:	e50b3008 	str	r3, [fp, #-8]
    19b8:	ea000008 	b	19e0 <memset+0x108>
    19bc:	e51b3008 	ldr	r3, [fp, #-8]
    19c0:	e55b200d 	ldrb	r2, [fp, #-13]
    19c4:	e5c32000 	strb	r2, [r3]
    19c8:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
    19cc:	e2433001 	sub	r3, r3, #1
    19d0:	e50b3020 	str	r3, [fp, #-32]	@ 0xffffffe0
    19d4:	e51b3008 	ldr	r3, [fp, #-8]
    19d8:	e2833001 	add	r3, r3, #1
    19dc:	e50b3008 	str	r3, [fp, #-8]
    19e0:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
    19e4:	e3530000 	cmp	r3, #0
    19e8:	1afffff3 	bne	19bc <memset+0xe4>
    19ec:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
    19f0:	e1a00003 	mov	r0, r3
    19f4:	e28bd000 	add	sp, fp, #0
    19f8:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
    19fc:	e12fff1e 	bx	lr

00001a00 <strchr>:
    1a00:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
    1a04:	e28db000 	add	fp, sp, #0
    1a08:	e24dd00c 	sub	sp, sp, #12
    1a0c:	e50b0008 	str	r0, [fp, #-8]
    1a10:	e1a03001 	mov	r3, r1
    1a14:	e54b3009 	strb	r3, [fp, #-9]
    1a18:	ea000009 	b	1a44 <strchr+0x44>
    1a1c:	e51b3008 	ldr	r3, [fp, #-8]
    1a20:	e5d33000 	ldrb	r3, [r3]
    1a24:	e55b2009 	ldrb	r2, [fp, #-9]
    1a28:	e1520003 	cmp	r2, r3
    1a2c:	1a000001 	bne	1a38 <strchr+0x38>
    1a30:	e51b3008 	ldr	r3, [fp, #-8]
    1a34:	ea000007 	b	1a58 <strchr+0x58>
    1a38:	e51b3008 	ldr	r3, [fp, #-8]
    1a3c:	e2833001 	add	r3, r3, #1
    1a40:	e50b3008 	str	r3, [fp, #-8]
    1a44:	e51b3008 	ldr	r3, [fp, #-8]
    1a48:	e5d33000 	ldrb	r3, [r3]
    1a4c:	e3530000 	cmp	r3, #0
    1a50:	1afffff1 	bne	1a1c <strchr+0x1c>
    1a54:	e3a03000 	mov	r3, #0
    1a58:	e1a00003 	mov	r0, r3
    1a5c:	e28bd000 	add	sp, fp, #0
    1a60:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
    1a64:	e12fff1e 	bx	lr

00001a68 <gets>:
    1a68:	e92d4800 	push	{fp, lr}
    1a6c:	e28db004 	add	fp, sp, #4
    1a70:	e24dd018 	sub	sp, sp, #24
    1a74:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
    1a78:	e50b101c 	str	r1, [fp, #-28]	@ 0xffffffe4
    1a7c:	e3a03000 	mov	r3, #0
    1a80:	e50b3008 	str	r3, [fp, #-8]
    1a84:	ea000016 	b	1ae4 <gets+0x7c>
    1a88:	e24b300d 	sub	r3, fp, #13
    1a8c:	e3a02001 	mov	r2, #1
    1a90:	e1a01003 	mov	r1, r3
    1a94:	e3a00000 	mov	r0, #0
    1a98:	eb00009b 	bl	1d0c <read>
    1a9c:	e50b000c 	str	r0, [fp, #-12]
    1aa0:	e51b300c 	ldr	r3, [fp, #-12]
    1aa4:	e3530000 	cmp	r3, #0
    1aa8:	da000013 	ble	1afc <gets+0x94>
    1aac:	e51b3008 	ldr	r3, [fp, #-8]
    1ab0:	e2832001 	add	r2, r3, #1
    1ab4:	e50b2008 	str	r2, [fp, #-8]
    1ab8:	e1a02003 	mov	r2, r3
    1abc:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
    1ac0:	e0833002 	add	r3, r3, r2
    1ac4:	e55b200d 	ldrb	r2, [fp, #-13]
    1ac8:	e5c32000 	strb	r2, [r3]
    1acc:	e55b300d 	ldrb	r3, [fp, #-13]
    1ad0:	e353000a 	cmp	r3, #10
    1ad4:	0a000009 	beq	1b00 <gets+0x98>
    1ad8:	e55b300d 	ldrb	r3, [fp, #-13]
    1adc:	e353000d 	cmp	r3, #13
    1ae0:	0a000006 	beq	1b00 <gets+0x98>
    1ae4:	e51b3008 	ldr	r3, [fp, #-8]
    1ae8:	e2833001 	add	r3, r3, #1
    1aec:	e51b201c 	ldr	r2, [fp, #-28]	@ 0xffffffe4
    1af0:	e1520003 	cmp	r2, r3
    1af4:	caffffe3 	bgt	1a88 <gets+0x20>
    1af8:	ea000000 	b	1b00 <gets+0x98>
    1afc:	e1a00000 	nop			@ (mov r0, r0)
    1b00:	e51b3008 	ldr	r3, [fp, #-8]
    1b04:	e51b2018 	ldr	r2, [fp, #-24]	@ 0xffffffe8
    1b08:	e0823003 	add	r3, r2, r3
    1b0c:	e3a02000 	mov	r2, #0
    1b10:	e5c32000 	strb	r2, [r3]
    1b14:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
    1b18:	e1a00003 	mov	r0, r3
    1b1c:	e24bd004 	sub	sp, fp, #4
    1b20:	e8bd8800 	pop	{fp, pc}

00001b24 <stat>:
    1b24:	e92d4800 	push	{fp, lr}
    1b28:	e28db004 	add	fp, sp, #4
    1b2c:	e24dd010 	sub	sp, sp, #16
    1b30:	e50b0010 	str	r0, [fp, #-16]
    1b34:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
    1b38:	e3a01000 	mov	r1, #0
    1b3c:	e51b0010 	ldr	r0, [fp, #-16]
    1b40:	eb00009e 	bl	1dc0 <open>
    1b44:	e50b0008 	str	r0, [fp, #-8]
    1b48:	e51b3008 	ldr	r3, [fp, #-8]
    1b4c:	e3530000 	cmp	r3, #0
    1b50:	aa000001 	bge	1b5c <stat+0x38>
    1b54:	e3e03000 	mvn	r3, #0
    1b58:	ea000006 	b	1b78 <stat+0x54>
    1b5c:	e51b1014 	ldr	r1, [fp, #-20]	@ 0xffffffec
    1b60:	e51b0008 	ldr	r0, [fp, #-8]
    1b64:	eb0000b0 	bl	1e2c <fstat>
    1b68:	e50b000c 	str	r0, [fp, #-12]
    1b6c:	e51b0008 	ldr	r0, [fp, #-8]
    1b70:	eb000077 	bl	1d54 <close>
    1b74:	e51b300c 	ldr	r3, [fp, #-12]
    1b78:	e1a00003 	mov	r0, r3
    1b7c:	e24bd004 	sub	sp, fp, #4
    1b80:	e8bd8800 	pop	{fp, pc}

00001b84 <atoi>:
    1b84:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
    1b88:	e28db000 	add	fp, sp, #0
    1b8c:	e24dd014 	sub	sp, sp, #20
    1b90:	e50b0010 	str	r0, [fp, #-16]
    1b94:	e3a03000 	mov	r3, #0
    1b98:	e50b3008 	str	r3, [fp, #-8]
    1b9c:	ea00000c 	b	1bd4 <atoi+0x50>
    1ba0:	e51b2008 	ldr	r2, [fp, #-8]
    1ba4:	e1a03002 	mov	r3, r2
    1ba8:	e1a03103 	lsl	r3, r3, #2
    1bac:	e0833002 	add	r3, r3, r2
    1bb0:	e1a03083 	lsl	r3, r3, #1
    1bb4:	e1a01003 	mov	r1, r3
    1bb8:	e51b3010 	ldr	r3, [fp, #-16]
    1bbc:	e2832001 	add	r2, r3, #1
    1bc0:	e50b2010 	str	r2, [fp, #-16]
    1bc4:	e5d33000 	ldrb	r3, [r3]
    1bc8:	e0813003 	add	r3, r1, r3
    1bcc:	e2433030 	sub	r3, r3, #48	@ 0x30
    1bd0:	e50b3008 	str	r3, [fp, #-8]
    1bd4:	e51b3010 	ldr	r3, [fp, #-16]
    1bd8:	e5d33000 	ldrb	r3, [r3]
    1bdc:	e353002f 	cmp	r3, #47	@ 0x2f
    1be0:	9a000003 	bls	1bf4 <atoi+0x70>
    1be4:	e51b3010 	ldr	r3, [fp, #-16]
    1be8:	e5d33000 	ldrb	r3, [r3]
    1bec:	e3530039 	cmp	r3, #57	@ 0x39
    1bf0:	9affffea 	bls	1ba0 <atoi+0x1c>
    1bf4:	e51b3008 	ldr	r3, [fp, #-8]
    1bf8:	e1a00003 	mov	r0, r3
    1bfc:	e28bd000 	add	sp, fp, #0
    1c00:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
    1c04:	e12fff1e 	bx	lr

00001c08 <memmove>:
    1c08:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
    1c0c:	e28db000 	add	fp, sp, #0
    1c10:	e24dd01c 	sub	sp, sp, #28
    1c14:	e50b0010 	str	r0, [fp, #-16]
    1c18:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
    1c1c:	e50b2018 	str	r2, [fp, #-24]	@ 0xffffffe8
    1c20:	e51b3010 	ldr	r3, [fp, #-16]
    1c24:	e50b3008 	str	r3, [fp, #-8]
    1c28:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
    1c2c:	e50b300c 	str	r3, [fp, #-12]
    1c30:	ea000007 	b	1c54 <memmove+0x4c>
    1c34:	e51b200c 	ldr	r2, [fp, #-12]
    1c38:	e2823001 	add	r3, r2, #1
    1c3c:	e50b300c 	str	r3, [fp, #-12]
    1c40:	e51b3008 	ldr	r3, [fp, #-8]
    1c44:	e2831001 	add	r1, r3, #1
    1c48:	e50b1008 	str	r1, [fp, #-8]
    1c4c:	e5d22000 	ldrb	r2, [r2]
    1c50:	e5c32000 	strb	r2, [r3]
    1c54:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
    1c58:	e2432001 	sub	r2, r3, #1
    1c5c:	e50b2018 	str	r2, [fp, #-24]	@ 0xffffffe8
    1c60:	e3530000 	cmp	r3, #0
    1c64:	cafffff2 	bgt	1c34 <memmove+0x2c>
    1c68:	e51b3010 	ldr	r3, [fp, #-16]
    1c6c:	e1a00003 	mov	r0, r3
    1c70:	e28bd000 	add	sp, fp, #0
    1c74:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
    1c78:	e12fff1e 	bx	lr

00001c7c <fork>:
    1c7c:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
    1c80:	e1a04003 	mov	r4, r3
    1c84:	e1a03002 	mov	r3, r2
    1c88:	e1a02001 	mov	r2, r1
    1c8c:	e1a01000 	mov	r1, r0
    1c90:	e3a00001 	mov	r0, #1
    1c94:	ef000000 	svc	0x00000000
    1c98:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
    1c9c:	e12fff1e 	bx	lr

00001ca0 <exit>:
    1ca0:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
    1ca4:	e1a04003 	mov	r4, r3
    1ca8:	e1a03002 	mov	r3, r2
    1cac:	e1a02001 	mov	r2, r1
    1cb0:	e1a01000 	mov	r1, r0
    1cb4:	e3a00002 	mov	r0, #2
    1cb8:	ef000000 	svc	0x00000000
    1cbc:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
    1cc0:	e12fff1e 	bx	lr

00001cc4 <wait>:
    1cc4:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
    1cc8:	e1a04003 	mov	r4, r3
    1ccc:	e1a03002 	mov	r3, r2
    1cd0:	e1a02001 	mov	r2, r1
    1cd4:	e1a01000 	mov	r1, r0
    1cd8:	e3a00003 	mov	r0, #3
    1cdc:	ef000000 	svc	0x00000000
    1ce0:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
    1ce4:	e12fff1e 	bx	lr

00001ce8 <pipe>:
    1ce8:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
    1cec:	e1a04003 	mov	r4, r3
    1cf0:	e1a03002 	mov	r3, r2
    1cf4:	e1a02001 	mov	r2, r1
    1cf8:	e1a01000 	mov	r1, r0
    1cfc:	e3a00004 	mov	r0, #4
    1d00:	ef000000 	svc	0x00000000
    1d04:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
    1d08:	e12fff1e 	bx	lr

00001d0c <read>:
    1d0c:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
    1d10:	e1a04003 	mov	r4, r3
    1d14:	e1a03002 	mov	r3, r2
    1d18:	e1a02001 	mov	r2, r1
    1d1c:	e1a01000 	mov	r1, r0
    1d20:	e3a00005 	mov	r0, #5
    1d24:	ef000000 	svc	0x00000000
    1d28:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
    1d2c:	e12fff1e 	bx	lr

00001d30 <write>:
    1d30:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
    1d34:	e1a04003 	mov	r4, r3
    1d38:	e1a03002 	mov	r3, r2
    1d3c:	e1a02001 	mov	r2, r1
    1d40:	e1a01000 	mov	r1, r0
    1d44:	e3a00010 	mov	r0, #16
    1d48:	ef000000 	svc	0x00000000
    1d4c:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
    1d50:	e12fff1e 	bx	lr

00001d54 <close>:
    1d54:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
    1d58:	e1a04003 	mov	r4, r3
    1d5c:	e1a03002 	mov	r3, r2
    1d60:	e1a02001 	mov	r2, r1
    1d64:	e1a01000 	mov	r1, r0
    1d68:	e3a00015 	mov	r0, #21
    1d6c:	ef000000 	svc	0x00000000
    1d70:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
    1d74:	e12fff1e 	bx	lr

00001d78 <kill>:
    1d78:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
    1d7c:	e1a04003 	mov	r4, r3
    1d80:	e1a03002 	mov	r3, r2
    1d84:	e1a02001 	mov	r2, r1
    1d88:	e1a01000 	mov	r1, r0
    1d8c:	e3a00006 	mov	r0, #6
    1d90:	ef000000 	svc	0x00000000
    1d94:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
    1d98:	e12fff1e 	bx	lr

00001d9c <exec>:
    1d9c:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
    1da0:	e1a04003 	mov	r4, r3
    1da4:	e1a03002 	mov	r3, r2
    1da8:	e1a02001 	mov	r2, r1
    1dac:	e1a01000 	mov	r1, r0
    1db0:	e3a00007 	mov	r0, #7
    1db4:	ef000000 	svc	0x00000000
    1db8:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
    1dbc:	e12fff1e 	bx	lr

00001dc0 <open>:
    1dc0:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
    1dc4:	e1a04003 	mov	r4, r3
    1dc8:	e1a03002 	mov	r3, r2
    1dcc:	e1a02001 	mov	r2, r1
    1dd0:	e1a01000 	mov	r1, r0
    1dd4:	e3a0000f 	mov	r0, #15
    1dd8:	ef000000 	svc	0x00000000
    1ddc:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
    1de0:	e12fff1e 	bx	lr

00001de4 <mknod>:
    1de4:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
    1de8:	e1a04003 	mov	r4, r3
    1dec:	e1a03002 	mov	r3, r2
    1df0:	e1a02001 	mov	r2, r1
    1df4:	e1a01000 	mov	r1, r0
    1df8:	e3a00011 	mov	r0, #17
    1dfc:	ef000000 	svc	0x00000000
    1e00:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
    1e04:	e12fff1e 	bx	lr

00001e08 <unlink>:
    1e08:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
    1e0c:	e1a04003 	mov	r4, r3
    1e10:	e1a03002 	mov	r3, r2
    1e14:	e1a02001 	mov	r2, r1
    1e18:	e1a01000 	mov	r1, r0
    1e1c:	e3a00012 	mov	r0, #18
    1e20:	ef000000 	svc	0x00000000
    1e24:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
    1e28:	e12fff1e 	bx	lr

00001e2c <fstat>:
    1e2c:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
    1e30:	e1a04003 	mov	r4, r3
    1e34:	e1a03002 	mov	r3, r2
    1e38:	e1a02001 	mov	r2, r1
    1e3c:	e1a01000 	mov	r1, r0
    1e40:	e3a00008 	mov	r0, #8
    1e44:	ef000000 	svc	0x00000000
    1e48:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
    1e4c:	e12fff1e 	bx	lr

00001e50 <link>:
    1e50:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
    1e54:	e1a04003 	mov	r4, r3
    1e58:	e1a03002 	mov	r3, r2
    1e5c:	e1a02001 	mov	r2, r1
    1e60:	e1a01000 	mov	r1, r0
    1e64:	e3a00013 	mov	r0, #19
    1e68:	ef000000 	svc	0x00000000
    1e6c:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
    1e70:	e12fff1e 	bx	lr

00001e74 <mkdir>:
    1e74:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
    1e78:	e1a04003 	mov	r4, r3
    1e7c:	e1a03002 	mov	r3, r2
    1e80:	e1a02001 	mov	r2, r1
    1e84:	e1a01000 	mov	r1, r0
    1e88:	e3a00014 	mov	r0, #20
    1e8c:	ef000000 	svc	0x00000000
    1e90:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
    1e94:	e12fff1e 	bx	lr

00001e98 <chdir>:
    1e98:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
    1e9c:	e1a04003 	mov	r4, r3
    1ea0:	e1a03002 	mov	r3, r2
    1ea4:	e1a02001 	mov	r2, r1
    1ea8:	e1a01000 	mov	r1, r0
    1eac:	e3a00009 	mov	r0, #9
    1eb0:	ef000000 	svc	0x00000000
    1eb4:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
    1eb8:	e12fff1e 	bx	lr

00001ebc <dup>:
    1ebc:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
    1ec0:	e1a04003 	mov	r4, r3
    1ec4:	e1a03002 	mov	r3, r2
    1ec8:	e1a02001 	mov	r2, r1
    1ecc:	e1a01000 	mov	r1, r0
    1ed0:	e3a0000a 	mov	r0, #10
    1ed4:	ef000000 	svc	0x00000000
    1ed8:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
    1edc:	e12fff1e 	bx	lr

00001ee0 <getpid>:
    1ee0:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
    1ee4:	e1a04003 	mov	r4, r3
    1ee8:	e1a03002 	mov	r3, r2
    1eec:	e1a02001 	mov	r2, r1
    1ef0:	e1a01000 	mov	r1, r0
    1ef4:	e3a0000b 	mov	r0, #11
    1ef8:	ef000000 	svc	0x00000000
    1efc:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
    1f00:	e12fff1e 	bx	lr

00001f04 <sbrk>:
    1f04:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
    1f08:	e1a04003 	mov	r4, r3
    1f0c:	e1a03002 	mov	r3, r2
    1f10:	e1a02001 	mov	r2, r1
    1f14:	e1a01000 	mov	r1, r0
    1f18:	e3a0000c 	mov	r0, #12
    1f1c:	ef000000 	svc	0x00000000
    1f20:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
    1f24:	e12fff1e 	bx	lr

00001f28 <sleep>:
    1f28:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
    1f2c:	e1a04003 	mov	r4, r3
    1f30:	e1a03002 	mov	r3, r2
    1f34:	e1a02001 	mov	r2, r1
    1f38:	e1a01000 	mov	r1, r0
    1f3c:	e3a0000d 	mov	r0, #13
    1f40:	ef000000 	svc	0x00000000
    1f44:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
    1f48:	e12fff1e 	bx	lr

00001f4c <uptime>:
    1f4c:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
    1f50:	e1a04003 	mov	r4, r3
    1f54:	e1a03002 	mov	r3, r2
    1f58:	e1a02001 	mov	r2, r1
    1f5c:	e1a01000 	mov	r1, r0
    1f60:	e3a0000e 	mov	r0, #14
    1f64:	ef000000 	svc	0x00000000
    1f68:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
    1f6c:	e12fff1e 	bx	lr

00001f70 <disproc>:
    1f70:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
    1f74:	e1a04003 	mov	r4, r3
    1f78:	e1a03002 	mov	r3, r2
    1f7c:	e1a02001 	mov	r2, r1
    1f80:	e1a01000 	mov	r1, r0
    1f84:	e3a00016 	mov	r0, #22
    1f88:	ef000000 	svc	0x00000000
    1f8c:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
    1f90:	e12fff1e 	bx	lr

00001f94 <srand>:
    1f94:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
    1f98:	e1a04003 	mov	r4, r3
    1f9c:	e1a03002 	mov	r3, r2
    1fa0:	e1a02001 	mov	r2, r1
    1fa4:	e1a01000 	mov	r1, r0
    1fa8:	e3a00017 	mov	r0, #23
    1fac:	ef000000 	svc	0x00000000
    1fb0:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
    1fb4:	e12fff1e 	bx	lr

00001fb8 <setticket>:
    1fb8:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
    1fbc:	e1a04003 	mov	r4, r3
    1fc0:	e1a03002 	mov	r3, r2
    1fc4:	e1a02001 	mov	r2, r1
    1fc8:	e1a01000 	mov	r1, r0
    1fcc:	e3a00018 	mov	r0, #24
    1fd0:	ef000000 	svc	0x00000000
    1fd4:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
    1fd8:	e12fff1e 	bx	lr

00001fdc <putc>:
    1fdc:	e92d4800 	push	{fp, lr}
    1fe0:	e28db004 	add	fp, sp, #4
    1fe4:	e24dd008 	sub	sp, sp, #8
    1fe8:	e50b0008 	str	r0, [fp, #-8]
    1fec:	e1a03001 	mov	r3, r1
    1ff0:	e54b3009 	strb	r3, [fp, #-9]
    1ff4:	e24b3009 	sub	r3, fp, #9
    1ff8:	e3a02001 	mov	r2, #1
    1ffc:	e1a01003 	mov	r1, r3
    2000:	e51b0008 	ldr	r0, [fp, #-8]
    2004:	ebffff49 	bl	1d30 <write>
    2008:	e1a00000 	nop			@ (mov r0, r0)
    200c:	e24bd004 	sub	sp, fp, #4
    2010:	e8bd8800 	pop	{fp, pc}

00002014 <printint>:
    2014:	e92d4800 	push	{fp, lr}
    2018:	e28db004 	add	fp, sp, #4
    201c:	e24dd030 	sub	sp, sp, #48	@ 0x30
    2020:	e50b0028 	str	r0, [fp, #-40]	@ 0xffffffd8
    2024:	e50b102c 	str	r1, [fp, #-44]	@ 0xffffffd4
    2028:	e50b2030 	str	r2, [fp, #-48]	@ 0xffffffd0
    202c:	e50b3034 	str	r3, [fp, #-52]	@ 0xffffffcc
    2030:	e3a03000 	mov	r3, #0
    2034:	e50b300c 	str	r3, [fp, #-12]
    2038:	e51b3034 	ldr	r3, [fp, #-52]	@ 0xffffffcc
    203c:	e3530000 	cmp	r3, #0
    2040:	0a000008 	beq	2068 <printint+0x54>
    2044:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
    2048:	e3530000 	cmp	r3, #0
    204c:	aa000005 	bge	2068 <printint+0x54>
    2050:	e3a03001 	mov	r3, #1
    2054:	e50b300c 	str	r3, [fp, #-12]
    2058:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
    205c:	e2633000 	rsb	r3, r3, #0
    2060:	e50b3010 	str	r3, [fp, #-16]
    2064:	ea000001 	b	2070 <printint+0x5c>
    2068:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
    206c:	e50b3010 	str	r3, [fp, #-16]
    2070:	e3a03000 	mov	r3, #0
    2074:	e50b3008 	str	r3, [fp, #-8]
    2078:	e51b2030 	ldr	r2, [fp, #-48]	@ 0xffffffd0
    207c:	e51b3010 	ldr	r3, [fp, #-16]
    2080:	e1a01002 	mov	r1, r2
    2084:	e1a00003 	mov	r0, r3
    2088:	eb0001d5 	bl	27e4 <__aeabi_uidivmod>
    208c:	e1a03001 	mov	r3, r1
    2090:	e1a01003 	mov	r1, r3
    2094:	e51b3008 	ldr	r3, [fp, #-8]
    2098:	e2832001 	add	r2, r3, #1
    209c:	e50b2008 	str	r2, [fp, #-8]
    20a0:	e59f20a0 	ldr	r2, [pc, #160]	@ 2148 <printint+0x134>
    20a4:	e7d22001 	ldrb	r2, [r2, r1]
    20a8:	e2433004 	sub	r3, r3, #4
    20ac:	e083300b 	add	r3, r3, fp
    20b0:	e543201c 	strb	r2, [r3, #-28]	@ 0xffffffe4
    20b4:	e51b3030 	ldr	r3, [fp, #-48]	@ 0xffffffd0
    20b8:	e1a01003 	mov	r1, r3
    20bc:	e51b0010 	ldr	r0, [fp, #-16]
    20c0:	eb00018a 	bl	26f0 <__udivsi3>
    20c4:	e1a03000 	mov	r3, r0
    20c8:	e50b3010 	str	r3, [fp, #-16]
    20cc:	e51b3010 	ldr	r3, [fp, #-16]
    20d0:	e3530000 	cmp	r3, #0
    20d4:	1affffe7 	bne	2078 <printint+0x64>
    20d8:	e51b300c 	ldr	r3, [fp, #-12]
    20dc:	e3530000 	cmp	r3, #0
    20e0:	0a00000e 	beq	2120 <printint+0x10c>
    20e4:	e51b3008 	ldr	r3, [fp, #-8]
    20e8:	e2832001 	add	r2, r3, #1
    20ec:	e50b2008 	str	r2, [fp, #-8]
    20f0:	e2433004 	sub	r3, r3, #4
    20f4:	e083300b 	add	r3, r3, fp
    20f8:	e3a0202d 	mov	r2, #45	@ 0x2d
    20fc:	e543201c 	strb	r2, [r3, #-28]	@ 0xffffffe4
    2100:	ea000006 	b	2120 <printint+0x10c>
    2104:	e24b2020 	sub	r2, fp, #32
    2108:	e51b3008 	ldr	r3, [fp, #-8]
    210c:	e0823003 	add	r3, r2, r3
    2110:	e5d33000 	ldrb	r3, [r3]
    2114:	e1a01003 	mov	r1, r3
    2118:	e51b0028 	ldr	r0, [fp, #-40]	@ 0xffffffd8
    211c:	ebffffae 	bl	1fdc <putc>
    2120:	e51b3008 	ldr	r3, [fp, #-8]
    2124:	e2433001 	sub	r3, r3, #1
    2128:	e50b3008 	str	r3, [fp, #-8]
    212c:	e51b3008 	ldr	r3, [fp, #-8]
    2130:	e3530000 	cmp	r3, #0
    2134:	aafffff2 	bge	2104 <printint+0xf0>
    2138:	e1a00000 	nop			@ (mov r0, r0)
    213c:	e1a00000 	nop			@ (mov r0, r0)
    2140:	e24bd004 	sub	sp, fp, #4
    2144:	e8bd8800 	pop	{fp, pc}
    2148:	00002928 	.word	0x00002928

0000214c <printf>:
    214c:	e92d000e 	push	{r1, r2, r3}
    2150:	e92d4800 	push	{fp, lr}
    2154:	e28db004 	add	fp, sp, #4
    2158:	e24dd024 	sub	sp, sp, #36	@ 0x24
    215c:	e50b0024 	str	r0, [fp, #-36]	@ 0xffffffdc
    2160:	e3a03000 	mov	r3, #0
    2164:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
    2168:	e28b3008 	add	r3, fp, #8
    216c:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
    2170:	e3a03000 	mov	r3, #0
    2174:	e50b3010 	str	r3, [fp, #-16]
    2178:	ea000074 	b	2350 <printf+0x204>
    217c:	e59b2004 	ldr	r2, [fp, #4]
    2180:	e51b3010 	ldr	r3, [fp, #-16]
    2184:	e0823003 	add	r3, r2, r3
    2188:	e5d33000 	ldrb	r3, [r3]
    218c:	e50b301c 	str	r3, [fp, #-28]	@ 0xffffffe4
    2190:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
    2194:	e3530000 	cmp	r3, #0
    2198:	1a00000b 	bne	21cc <printf+0x80>
    219c:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
    21a0:	e3530025 	cmp	r3, #37	@ 0x25
    21a4:	1a000002 	bne	21b4 <printf+0x68>
    21a8:	e3a03025 	mov	r3, #37	@ 0x25
    21ac:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
    21b0:	ea000063 	b	2344 <printf+0x1f8>
    21b4:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
    21b8:	e6ef3073 	uxtb	r3, r3
    21bc:	e1a01003 	mov	r1, r3
    21c0:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
    21c4:	ebffff84 	bl	1fdc <putc>
    21c8:	ea00005d 	b	2344 <printf+0x1f8>
    21cc:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
    21d0:	e3530025 	cmp	r3, #37	@ 0x25
    21d4:	1a00005a 	bne	2344 <printf+0x1f8>
    21d8:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
    21dc:	e3530064 	cmp	r3, #100	@ 0x64
    21e0:	1a00000a 	bne	2210 <printf+0xc4>
    21e4:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
    21e8:	e5933000 	ldr	r3, [r3]
    21ec:	e1a01003 	mov	r1, r3
    21f0:	e3a03001 	mov	r3, #1
    21f4:	e3a0200a 	mov	r2, #10
    21f8:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
    21fc:	ebffff84 	bl	2014 <printint>
    2200:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
    2204:	e2833004 	add	r3, r3, #4
    2208:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
    220c:	ea00004a 	b	233c <printf+0x1f0>
    2210:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
    2214:	e3530078 	cmp	r3, #120	@ 0x78
    2218:	0a000002 	beq	2228 <printf+0xdc>
    221c:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
    2220:	e3530070 	cmp	r3, #112	@ 0x70
    2224:	1a00000a 	bne	2254 <printf+0x108>
    2228:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
    222c:	e5933000 	ldr	r3, [r3]
    2230:	e1a01003 	mov	r1, r3
    2234:	e3a03000 	mov	r3, #0
    2238:	e3a02010 	mov	r2, #16
    223c:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
    2240:	ebffff73 	bl	2014 <printint>
    2244:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
    2248:	e2833004 	add	r3, r3, #4
    224c:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
    2250:	ea000039 	b	233c <printf+0x1f0>
    2254:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
    2258:	e3530073 	cmp	r3, #115	@ 0x73
    225c:	1a000018 	bne	22c4 <printf+0x178>
    2260:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
    2264:	e5933000 	ldr	r3, [r3]
    2268:	e50b300c 	str	r3, [fp, #-12]
    226c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
    2270:	e2833004 	add	r3, r3, #4
    2274:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
    2278:	e51b300c 	ldr	r3, [fp, #-12]
    227c:	e3530000 	cmp	r3, #0
    2280:	1a00000a 	bne	22b0 <printf+0x164>
    2284:	e59f30f4 	ldr	r3, [pc, #244]	@ 2380 <printf+0x234>
    2288:	e50b300c 	str	r3, [fp, #-12]
    228c:	ea000007 	b	22b0 <printf+0x164>
    2290:	e51b300c 	ldr	r3, [fp, #-12]
    2294:	e5d33000 	ldrb	r3, [r3]
    2298:	e1a01003 	mov	r1, r3
    229c:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
    22a0:	ebffff4d 	bl	1fdc <putc>
    22a4:	e51b300c 	ldr	r3, [fp, #-12]
    22a8:	e2833001 	add	r3, r3, #1
    22ac:	e50b300c 	str	r3, [fp, #-12]
    22b0:	e51b300c 	ldr	r3, [fp, #-12]
    22b4:	e5d33000 	ldrb	r3, [r3]
    22b8:	e3530000 	cmp	r3, #0
    22bc:	1afffff3 	bne	2290 <printf+0x144>
    22c0:	ea00001d 	b	233c <printf+0x1f0>
    22c4:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
    22c8:	e3530063 	cmp	r3, #99	@ 0x63
    22cc:	1a000009 	bne	22f8 <printf+0x1ac>
    22d0:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
    22d4:	e5933000 	ldr	r3, [r3]
    22d8:	e6ef3073 	uxtb	r3, r3
    22dc:	e1a01003 	mov	r1, r3
    22e0:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
    22e4:	ebffff3c 	bl	1fdc <putc>
    22e8:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
    22ec:	e2833004 	add	r3, r3, #4
    22f0:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
    22f4:	ea000010 	b	233c <printf+0x1f0>
    22f8:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
    22fc:	e3530025 	cmp	r3, #37	@ 0x25
    2300:	1a000005 	bne	231c <printf+0x1d0>
    2304:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
    2308:	e6ef3073 	uxtb	r3, r3
    230c:	e1a01003 	mov	r1, r3
    2310:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
    2314:	ebffff30 	bl	1fdc <putc>
    2318:	ea000007 	b	233c <printf+0x1f0>
    231c:	e3a01025 	mov	r1, #37	@ 0x25
    2320:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
    2324:	ebffff2c 	bl	1fdc <putc>
    2328:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
    232c:	e6ef3073 	uxtb	r3, r3
    2330:	e1a01003 	mov	r1, r3
    2334:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
    2338:	ebffff27 	bl	1fdc <putc>
    233c:	e3a03000 	mov	r3, #0
    2340:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
    2344:	e51b3010 	ldr	r3, [fp, #-16]
    2348:	e2833001 	add	r3, r3, #1
    234c:	e50b3010 	str	r3, [fp, #-16]
    2350:	e59b2004 	ldr	r2, [fp, #4]
    2354:	e51b3010 	ldr	r3, [fp, #-16]
    2358:	e0823003 	add	r3, r2, r3
    235c:	e5d33000 	ldrb	r3, [r3]
    2360:	e3530000 	cmp	r3, #0
    2364:	1affff84 	bne	217c <printf+0x30>
    2368:	e1a00000 	nop			@ (mov r0, r0)
    236c:	e1a00000 	nop			@ (mov r0, r0)
    2370:	e24bd004 	sub	sp, fp, #4
    2374:	e8bd4800 	pop	{fp, lr}
    2378:	e28dd00c 	add	sp, sp, #12
    237c:	e12fff1e 	bx	lr
    2380:	00002910 	.word	0x00002910

00002384 <free>:
    2384:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
    2388:	e28db000 	add	fp, sp, #0
    238c:	e24dd014 	sub	sp, sp, #20
    2390:	e50b0010 	str	r0, [fp, #-16]
    2394:	e51b3010 	ldr	r3, [fp, #-16]
    2398:	e2433008 	sub	r3, r3, #8
    239c:	e50b300c 	str	r3, [fp, #-12]
    23a0:	e59f3154 	ldr	r3, [pc, #340]	@ 24fc <free+0x178>
    23a4:	e5933000 	ldr	r3, [r3]
    23a8:	e50b3008 	str	r3, [fp, #-8]
    23ac:	ea000010 	b	23f4 <free+0x70>
    23b0:	e51b3008 	ldr	r3, [fp, #-8]
    23b4:	e5933000 	ldr	r3, [r3]
    23b8:	e51b2008 	ldr	r2, [fp, #-8]
    23bc:	e1520003 	cmp	r2, r3
    23c0:	3a000008 	bcc	23e8 <free+0x64>
    23c4:	e51b200c 	ldr	r2, [fp, #-12]
    23c8:	e51b3008 	ldr	r3, [fp, #-8]
    23cc:	e1520003 	cmp	r2, r3
    23d0:	8a000010 	bhi	2418 <free+0x94>
    23d4:	e51b3008 	ldr	r3, [fp, #-8]
    23d8:	e5933000 	ldr	r3, [r3]
    23dc:	e51b200c 	ldr	r2, [fp, #-12]
    23e0:	e1520003 	cmp	r2, r3
    23e4:	3a00000b 	bcc	2418 <free+0x94>
    23e8:	e51b3008 	ldr	r3, [fp, #-8]
    23ec:	e5933000 	ldr	r3, [r3]
    23f0:	e50b3008 	str	r3, [fp, #-8]
    23f4:	e51b200c 	ldr	r2, [fp, #-12]
    23f8:	e51b3008 	ldr	r3, [fp, #-8]
    23fc:	e1520003 	cmp	r2, r3
    2400:	9affffea 	bls	23b0 <free+0x2c>
    2404:	e51b3008 	ldr	r3, [fp, #-8]
    2408:	e5933000 	ldr	r3, [r3]
    240c:	e51b200c 	ldr	r2, [fp, #-12]
    2410:	e1520003 	cmp	r2, r3
    2414:	2affffe5 	bcs	23b0 <free+0x2c>
    2418:	e51b300c 	ldr	r3, [fp, #-12]
    241c:	e5933004 	ldr	r3, [r3, #4]
    2420:	e1a03183 	lsl	r3, r3, #3
    2424:	e51b200c 	ldr	r2, [fp, #-12]
    2428:	e0822003 	add	r2, r2, r3
    242c:	e51b3008 	ldr	r3, [fp, #-8]
    2430:	e5933000 	ldr	r3, [r3]
    2434:	e1520003 	cmp	r2, r3
    2438:	1a00000d 	bne	2474 <free+0xf0>
    243c:	e51b300c 	ldr	r3, [fp, #-12]
    2440:	e5932004 	ldr	r2, [r3, #4]
    2444:	e51b3008 	ldr	r3, [fp, #-8]
    2448:	e5933000 	ldr	r3, [r3]
    244c:	e5933004 	ldr	r3, [r3, #4]
    2450:	e0822003 	add	r2, r2, r3
    2454:	e51b300c 	ldr	r3, [fp, #-12]
    2458:	e5832004 	str	r2, [r3, #4]
    245c:	e51b3008 	ldr	r3, [fp, #-8]
    2460:	e5933000 	ldr	r3, [r3]
    2464:	e5932000 	ldr	r2, [r3]
    2468:	e51b300c 	ldr	r3, [fp, #-12]
    246c:	e5832000 	str	r2, [r3]
    2470:	ea000003 	b	2484 <free+0x100>
    2474:	e51b3008 	ldr	r3, [fp, #-8]
    2478:	e5932000 	ldr	r2, [r3]
    247c:	e51b300c 	ldr	r3, [fp, #-12]
    2480:	e5832000 	str	r2, [r3]
    2484:	e51b3008 	ldr	r3, [fp, #-8]
    2488:	e5933004 	ldr	r3, [r3, #4]
    248c:	e1a03183 	lsl	r3, r3, #3
    2490:	e51b2008 	ldr	r2, [fp, #-8]
    2494:	e0823003 	add	r3, r2, r3
    2498:	e51b200c 	ldr	r2, [fp, #-12]
    249c:	e1520003 	cmp	r2, r3
    24a0:	1a00000b 	bne	24d4 <free+0x150>
    24a4:	e51b3008 	ldr	r3, [fp, #-8]
    24a8:	e5932004 	ldr	r2, [r3, #4]
    24ac:	e51b300c 	ldr	r3, [fp, #-12]
    24b0:	e5933004 	ldr	r3, [r3, #4]
    24b4:	e0822003 	add	r2, r2, r3
    24b8:	e51b3008 	ldr	r3, [fp, #-8]
    24bc:	e5832004 	str	r2, [r3, #4]
    24c0:	e51b300c 	ldr	r3, [fp, #-12]
    24c4:	e5932000 	ldr	r2, [r3]
    24c8:	e51b3008 	ldr	r3, [fp, #-8]
    24cc:	e5832000 	str	r2, [r3]
    24d0:	ea000002 	b	24e0 <free+0x15c>
    24d4:	e51b3008 	ldr	r3, [fp, #-8]
    24d8:	e51b200c 	ldr	r2, [fp, #-12]
    24dc:	e5832000 	str	r2, [r3]
    24e0:	e59f2014 	ldr	r2, [pc, #20]	@ 24fc <free+0x178>
    24e4:	e51b3008 	ldr	r3, [fp, #-8]
    24e8:	e5823000 	str	r3, [r2]
    24ec:	e1a00000 	nop			@ (mov r0, r0)
    24f0:	e28bd000 	add	sp, fp, #0
    24f4:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
    24f8:	e12fff1e 	bx	lr
    24fc:	000029a8 	.word	0x000029a8

00002500 <morecore>:
    2500:	e92d4800 	push	{fp, lr}
    2504:	e28db004 	add	fp, sp, #4
    2508:	e24dd010 	sub	sp, sp, #16
    250c:	e50b0010 	str	r0, [fp, #-16]
    2510:	e51b3010 	ldr	r3, [fp, #-16]
    2514:	e3530a01 	cmp	r3, #4096	@ 0x1000
    2518:	2a000001 	bcs	2524 <morecore+0x24>
    251c:	e3a03a01 	mov	r3, #4096	@ 0x1000
    2520:	e50b3010 	str	r3, [fp, #-16]
    2524:	e51b3010 	ldr	r3, [fp, #-16]
    2528:	e1a03183 	lsl	r3, r3, #3
    252c:	e1a00003 	mov	r0, r3
    2530:	ebfffe73 	bl	1f04 <sbrk>
    2534:	e50b0008 	str	r0, [fp, #-8]
    2538:	e51b3008 	ldr	r3, [fp, #-8]
    253c:	e3730001 	cmn	r3, #1
    2540:	1a000001 	bne	254c <morecore+0x4c>
    2544:	e3a03000 	mov	r3, #0
    2548:	ea00000a 	b	2578 <morecore+0x78>
    254c:	e51b3008 	ldr	r3, [fp, #-8]
    2550:	e50b300c 	str	r3, [fp, #-12]
    2554:	e51b300c 	ldr	r3, [fp, #-12]
    2558:	e51b2010 	ldr	r2, [fp, #-16]
    255c:	e5832004 	str	r2, [r3, #4]
    2560:	e51b300c 	ldr	r3, [fp, #-12]
    2564:	e2833008 	add	r3, r3, #8
    2568:	e1a00003 	mov	r0, r3
    256c:	ebffff84 	bl	2384 <free>
    2570:	e59f300c 	ldr	r3, [pc, #12]	@ 2584 <morecore+0x84>
    2574:	e5933000 	ldr	r3, [r3]
    2578:	e1a00003 	mov	r0, r3
    257c:	e24bd004 	sub	sp, fp, #4
    2580:	e8bd8800 	pop	{fp, pc}
    2584:	000029a8 	.word	0x000029a8

00002588 <malloc>:
    2588:	e92d4800 	push	{fp, lr}
    258c:	e28db004 	add	fp, sp, #4
    2590:	e24dd018 	sub	sp, sp, #24
    2594:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
    2598:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
    259c:	e2833007 	add	r3, r3, #7
    25a0:	e1a031a3 	lsr	r3, r3, #3
    25a4:	e2833001 	add	r3, r3, #1
    25a8:	e50b3010 	str	r3, [fp, #-16]
    25ac:	e59f3134 	ldr	r3, [pc, #308]	@ 26e8 <malloc+0x160>
    25b0:	e5933000 	ldr	r3, [r3]
    25b4:	e50b300c 	str	r3, [fp, #-12]
    25b8:	e51b300c 	ldr	r3, [fp, #-12]
    25bc:	e3530000 	cmp	r3, #0
    25c0:	1a00000b 	bne	25f4 <malloc+0x6c>
    25c4:	e59f3120 	ldr	r3, [pc, #288]	@ 26ec <malloc+0x164>
    25c8:	e50b300c 	str	r3, [fp, #-12]
    25cc:	e59f2114 	ldr	r2, [pc, #276]	@ 26e8 <malloc+0x160>
    25d0:	e51b300c 	ldr	r3, [fp, #-12]
    25d4:	e5823000 	str	r3, [r2]
    25d8:	e59f3108 	ldr	r3, [pc, #264]	@ 26e8 <malloc+0x160>
    25dc:	e5933000 	ldr	r3, [r3]
    25e0:	e59f2104 	ldr	r2, [pc, #260]	@ 26ec <malloc+0x164>
    25e4:	e5823000 	str	r3, [r2]
    25e8:	e59f30fc 	ldr	r3, [pc, #252]	@ 26ec <malloc+0x164>
    25ec:	e3a02000 	mov	r2, #0
    25f0:	e5832004 	str	r2, [r3, #4]
    25f4:	e51b300c 	ldr	r3, [fp, #-12]
    25f8:	e5933000 	ldr	r3, [r3]
    25fc:	e50b3008 	str	r3, [fp, #-8]
    2600:	e51b3008 	ldr	r3, [fp, #-8]
    2604:	e5933004 	ldr	r3, [r3, #4]
    2608:	e51b2010 	ldr	r2, [fp, #-16]
    260c:	e1520003 	cmp	r2, r3
    2610:	8a00001e 	bhi	2690 <malloc+0x108>
    2614:	e51b3008 	ldr	r3, [fp, #-8]
    2618:	e5933004 	ldr	r3, [r3, #4]
    261c:	e51b2010 	ldr	r2, [fp, #-16]
    2620:	e1520003 	cmp	r2, r3
    2624:	1a000004 	bne	263c <malloc+0xb4>
    2628:	e51b3008 	ldr	r3, [fp, #-8]
    262c:	e5932000 	ldr	r2, [r3]
    2630:	e51b300c 	ldr	r3, [fp, #-12]
    2634:	e5832000 	str	r2, [r3]
    2638:	ea00000e 	b	2678 <malloc+0xf0>
    263c:	e51b3008 	ldr	r3, [fp, #-8]
    2640:	e5932004 	ldr	r2, [r3, #4]
    2644:	e51b3010 	ldr	r3, [fp, #-16]
    2648:	e0422003 	sub	r2, r2, r3
    264c:	e51b3008 	ldr	r3, [fp, #-8]
    2650:	e5832004 	str	r2, [r3, #4]
    2654:	e51b3008 	ldr	r3, [fp, #-8]
    2658:	e5933004 	ldr	r3, [r3, #4]
    265c:	e1a03183 	lsl	r3, r3, #3
    2660:	e51b2008 	ldr	r2, [fp, #-8]
    2664:	e0823003 	add	r3, r2, r3
    2668:	e50b3008 	str	r3, [fp, #-8]
    266c:	e51b3008 	ldr	r3, [fp, #-8]
    2670:	e51b2010 	ldr	r2, [fp, #-16]
    2674:	e5832004 	str	r2, [r3, #4]
    2678:	e59f2068 	ldr	r2, [pc, #104]	@ 26e8 <malloc+0x160>
    267c:	e51b300c 	ldr	r3, [fp, #-12]
    2680:	e5823000 	str	r3, [r2]
    2684:	e51b3008 	ldr	r3, [fp, #-8]
    2688:	e2833008 	add	r3, r3, #8
    268c:	ea000012 	b	26dc <malloc+0x154>
    2690:	e59f3050 	ldr	r3, [pc, #80]	@ 26e8 <malloc+0x160>
    2694:	e5933000 	ldr	r3, [r3]
    2698:	e51b2008 	ldr	r2, [fp, #-8]
    269c:	e1520003 	cmp	r2, r3
    26a0:	1a000007 	bne	26c4 <malloc+0x13c>
    26a4:	e51b0010 	ldr	r0, [fp, #-16]
    26a8:	ebffff94 	bl	2500 <morecore>
    26ac:	e50b0008 	str	r0, [fp, #-8]
    26b0:	e51b3008 	ldr	r3, [fp, #-8]
    26b4:	e3530000 	cmp	r3, #0
    26b8:	1a000001 	bne	26c4 <malloc+0x13c>
    26bc:	e3a03000 	mov	r3, #0
    26c0:	ea000005 	b	26dc <malloc+0x154>
    26c4:	e51b3008 	ldr	r3, [fp, #-8]
    26c8:	e50b300c 	str	r3, [fp, #-12]
    26cc:	e51b3008 	ldr	r3, [fp, #-8]
    26d0:	e5933000 	ldr	r3, [r3]
    26d4:	e50b3008 	str	r3, [fp, #-8]
    26d8:	eaffffc8 	b	2600 <malloc+0x78>
    26dc:	e1a00003 	mov	r0, r3
    26e0:	e24bd004 	sub	sp, fp, #4
    26e4:	e8bd8800 	pop	{fp, pc}
    26e8:	000029a8 	.word	0x000029a8
    26ec:	000029a0 	.word	0x000029a0

000026f0 <__udivsi3>:
    26f0:	e2512001 	subs	r2, r1, #1
    26f4:	012fff1e 	bxeq	lr
    26f8:	3a000036 	bcc	27d8 <__udivsi3+0xe8>
    26fc:	e1500001 	cmp	r0, r1
    2700:	9a000022 	bls	2790 <__udivsi3+0xa0>
    2704:	e1110002 	tst	r1, r2
    2708:	0a000023 	beq	279c <__udivsi3+0xac>
    270c:	e311020e 	tst	r1, #-536870912	@ 0xe0000000
    2710:	01a01181 	lsleq	r1, r1, #3
    2714:	03a03008 	moveq	r3, #8
    2718:	13a03001 	movne	r3, #1
    271c:	e3510201 	cmp	r1, #268435456	@ 0x10000000
    2720:	31510000 	cmpcc	r1, r0
    2724:	31a01201 	lslcc	r1, r1, #4
    2728:	31a03203 	lslcc	r3, r3, #4
    272c:	3afffffa 	bcc	271c <__udivsi3+0x2c>
    2730:	e3510102 	cmp	r1, #-2147483648	@ 0x80000000
    2734:	31510000 	cmpcc	r1, r0
    2738:	31a01081 	lslcc	r1, r1, #1
    273c:	31a03083 	lslcc	r3, r3, #1
    2740:	3afffffa 	bcc	2730 <__udivsi3+0x40>
    2744:	e3a02000 	mov	r2, #0
    2748:	e1500001 	cmp	r0, r1
    274c:	20400001 	subcs	r0, r0, r1
    2750:	21822003 	orrcs	r2, r2, r3
    2754:	e15000a1 	cmp	r0, r1, lsr #1
    2758:	204000a1 	subcs	r0, r0, r1, lsr #1
    275c:	218220a3 	orrcs	r2, r2, r3, lsr #1
    2760:	e1500121 	cmp	r0, r1, lsr #2
    2764:	20400121 	subcs	r0, r0, r1, lsr #2
    2768:	21822123 	orrcs	r2, r2, r3, lsr #2
    276c:	e15001a1 	cmp	r0, r1, lsr #3
    2770:	204001a1 	subcs	r0, r0, r1, lsr #3
    2774:	218221a3 	orrcs	r2, r2, r3, lsr #3
    2778:	e3500000 	cmp	r0, #0
    277c:	11b03223 	lsrsne	r3, r3, #4
    2780:	11a01221 	lsrne	r1, r1, #4
    2784:	1affffef 	bne	2748 <__udivsi3+0x58>
    2788:	e1a00002 	mov	r0, r2
    278c:	e12fff1e 	bx	lr
    2790:	03a00001 	moveq	r0, #1
    2794:	13a00000 	movne	r0, #0
    2798:	e12fff1e 	bx	lr
    279c:	e3510801 	cmp	r1, #65536	@ 0x10000
    27a0:	21a01821 	lsrcs	r1, r1, #16
    27a4:	23a02010 	movcs	r2, #16
    27a8:	33a02000 	movcc	r2, #0
    27ac:	e3510c01 	cmp	r1, #256	@ 0x100
    27b0:	21a01421 	lsrcs	r1, r1, #8
    27b4:	22822008 	addcs	r2, r2, #8
    27b8:	e3510010 	cmp	r1, #16
    27bc:	21a01221 	lsrcs	r1, r1, #4
    27c0:	22822004 	addcs	r2, r2, #4
    27c4:	e3510004 	cmp	r1, #4
    27c8:	82822003 	addhi	r2, r2, #3
    27cc:	908220a1 	addls	r2, r2, r1, lsr #1
    27d0:	e1a00230 	lsr	r0, r0, r2
    27d4:	e12fff1e 	bx	lr
    27d8:	e3500000 	cmp	r0, #0
    27dc:	13e00000 	mvnne	r0, #0
    27e0:	ea000007 	b	2804 <__aeabi_idiv0>

000027e4 <__aeabi_uidivmod>:
    27e4:	e3510000 	cmp	r1, #0
    27e8:	0afffffa 	beq	27d8 <__udivsi3+0xe8>
    27ec:	e92d4003 	push	{r0, r1, lr}
    27f0:	ebffffbe 	bl	26f0 <__udivsi3>
    27f4:	e8bd4006 	pop	{r1, r2, lr}
    27f8:	e0030092 	mul	r3, r2, r0
    27fc:	e0411003 	sub	r1, r1, r3
    2800:	e12fff1e 	bx	lr

00002804 <__aeabi_idiv0>:
    2804:	e12fff1e 	bx	lr
