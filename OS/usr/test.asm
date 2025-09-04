
_test:     file format elf32-littlearm


Disassembly of section .text:

00000000 <main>:
       0:	e92d4810 	push	{r4, fp, lr}
       4:	e28db008 	add	fp, sp, #8
       8:	e24ddd15 	sub	sp, sp, #1344	@ 0x540
       c:	e24dd004 	sub	sp, sp, #4
      10:	e50b0538 	str	r0, [fp, #-1336]	@ 0xfffffac8
      14:	e50b153c 	str	r1, [fp, #-1340]	@ 0xfffffac4
      18:	eb000223 	bl	8ac <fork>
      1c:	e50b0024 	str	r0, [fp, #-36]	@ 0xffffffdc
      20:	e51b3024 	ldr	r3, [fp, #-36]	@ 0xffffffdc
      24:	e3530000 	cmp	r3, #0
      28:	1a00000e 	bne	68 <main+0x68>
      2c:	e59f136c 	ldr	r1, [pc, #876]	@ 3a0 <main+0x3a0>
      30:	e3a00001 	mov	r0, #1
      34:	eb000359 	bl	da0 <printf>
      38:	eb00022d 	bl	8f4 <wait>
      3c:	e3a03000 	mov	r3, #0
      40:	e50b3010 	str	r3, [fp, #-16]
      44:	ea000002 	b	54 <main+0x54>
      48:	e51b3010 	ldr	r3, [fp, #-16]
      4c:	e2833001 	add	r3, r3, #1
      50:	e50b3010 	str	r3, [fp, #-16]
      54:	e51b3010 	ldr	r3, [fp, #-16]
      58:	e59f2344 	ldr	r2, [pc, #836]	@ 3a4 <main+0x3a4>
      5c:	e1530002 	cmp	r3, r2
      60:	dafffff8 	ble	48 <main+0x48>
      64:	eb000219 	bl	8d0 <exit>
      68:	e51b3024 	ldr	r3, [fp, #-36]	@ 0xffffffdc
      6c:	e3530000 	cmp	r3, #0
      70:	aa000003 	bge	84 <main+0x84>
      74:	e59f132c 	ldr	r1, [pc, #812]	@ 3a8 <main+0x3a8>
      78:	e3a00001 	mov	r0, #1
      7c:	eb000347 	bl	da0 <printf>
      80:	ea000005 	b	9c <main+0x9c>
      84:	e59f1320 	ldr	r1, [pc, #800]	@ 3ac <main+0x3ac>
      88:	e3a00001 	mov	r0, #1
      8c:	eb000343 	bl	da0 <printf>
      90:	e51b1024 	ldr	r1, [fp, #-36]	@ 0xffffffdc
      94:	e3a00010 	mov	r0, #16
      98:	eb0002d2 	bl	be8 <setticket>
      9c:	eb000202 	bl	8ac <fork>
      a0:	e50b0028 	str	r0, [fp, #-40]	@ 0xffffffd8
      a4:	e51b3028 	ldr	r3, [fp, #-40]	@ 0xffffffd8
      a8:	e3530000 	cmp	r3, #0
      ac:	1a00000e 	bne	ec <main+0xec>
      b0:	e59f12f8 	ldr	r1, [pc, #760]	@ 3b0 <main+0x3b0>
      b4:	e3a00001 	mov	r0, #1
      b8:	eb000338 	bl	da0 <printf>
      bc:	eb00020c 	bl	8f4 <wait>
      c0:	e3a03000 	mov	r3, #0
      c4:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
      c8:	ea000002 	b	d8 <main+0xd8>
      cc:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
      d0:	e2833001 	add	r3, r3, #1
      d4:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
      d8:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
      dc:	e59f22c0 	ldr	r2, [pc, #704]	@ 3a4 <main+0x3a4>
      e0:	e1530002 	cmp	r3, r2
      e4:	dafffff8 	ble	cc <main+0xcc>
      e8:	eb0001f8 	bl	8d0 <exit>
      ec:	e51b3028 	ldr	r3, [fp, #-40]	@ 0xffffffd8
      f0:	e3530000 	cmp	r3, #0
      f4:	aa000003 	bge	108 <main+0x108>
      f8:	e59f12a8 	ldr	r1, [pc, #680]	@ 3a8 <main+0x3a8>
      fc:	e3a00001 	mov	r0, #1
     100:	eb000326 	bl	da0 <printf>
     104:	ea000005 	b	120 <main+0x120>
     108:	e59f12a4 	ldr	r1, [pc, #676]	@ 3b4 <main+0x3b4>
     10c:	e3a00001 	mov	r0, #1
     110:	eb000322 	bl	da0 <printf>
     114:	e51b1028 	ldr	r1, [fp, #-40]	@ 0xffffffd8
     118:	e3a00004 	mov	r0, #4
     11c:	eb0002b1 	bl	be8 <setticket>
     120:	e3a00014 	mov	r0, #20
     124:	eb00028b 	bl	b58 <sleep>
     128:	e24b3e52 	sub	r3, fp, #1312	@ 0x520
     12c:	e243300c 	sub	r3, r3, #12
     130:	e2433008 	sub	r3, r3, #8
     134:	e1a00003 	mov	r0, r3
     138:	eb0002b3 	bl	c0c <getpinfo>
     13c:	e1a03000 	mov	r3, r0
     140:	e3530000 	cmp	r3, #0
     144:	aa000003 	bge	158 <main+0x158>
     148:	e59f1268 	ldr	r1, [pc, #616]	@ 3b8 <main+0x3b8>
     14c:	e3a00001 	mov	r0, #1
     150:	eb000312 	bl	da0 <printf>
     154:	eb0001dd 	bl	8d0 <exit>
     158:	e59f125c 	ldr	r1, [pc, #604]	@ 3bc <main+0x3bc>
     15c:	e3a00001 	mov	r0, #1
     160:	eb00030e 	bl	da0 <printf>
     164:	e3a03000 	mov	r3, #0
     168:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     16c:	e3a03000 	mov	r3, #0
     170:	e50b301c 	str	r3, [fp, #-28]	@ 0xffffffe4
     174:	e59f1244 	ldr	r1, [pc, #580]	@ 3c0 <main+0x3c0>
     178:	e3a00001 	mov	r0, #1
     17c:	eb000307 	bl	da0 <printf>
     180:	e3a03000 	mov	r3, #0
     184:	e50b3020 	str	r3, [fp, #-32]	@ 0xffffffe0
     188:	ea000050 	b	2d0 <main+0x2d0>
     18c:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     190:	e1a03103 	lsl	r3, r3, #2
     194:	e243300c 	sub	r3, r3, #12
     198:	e083300b 	add	r3, r3, fp
     19c:	e5133528 	ldr	r3, [r3, #-1320]	@ 0xfffffad8
     1a0:	e3530000 	cmp	r3, #0
     1a4:	0a000045 	beq	2c0 <main+0x2c0>
     1a8:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     1ac:	e2833040 	add	r3, r3, #64	@ 0x40
     1b0:	e1a03103 	lsl	r3, r3, #2
     1b4:	e243300c 	sub	r3, r3, #12
     1b8:	e083300b 	add	r3, r3, fp
     1bc:	e5133528 	ldr	r3, [r3, #-1320]	@ 0xfffffad8
     1c0:	e51b2024 	ldr	r2, [fp, #-36]	@ 0xffffffdc
     1c4:	e1520003 	cmp	r2, r3
     1c8:	1a000006 	bne	1e8 <main+0x1e8>
     1cc:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     1d0:	e28330c0 	add	r3, r3, #192	@ 0xc0
     1d4:	e1a03103 	lsl	r3, r3, #2
     1d8:	e243300c 	sub	r3, r3, #12
     1dc:	e083300b 	add	r3, r3, fp
     1e0:	e5133528 	ldr	r3, [r3, #-1320]	@ 0xfffffad8
     1e4:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     1e8:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     1ec:	e2833040 	add	r3, r3, #64	@ 0x40
     1f0:	e1a03103 	lsl	r3, r3, #2
     1f4:	e243300c 	sub	r3, r3, #12
     1f8:	e083300b 	add	r3, r3, fp
     1fc:	e5133528 	ldr	r3, [r3, #-1320]	@ 0xfffffad8
     200:	e51b2028 	ldr	r2, [fp, #-40]	@ 0xffffffd8
     204:	e1520003 	cmp	r2, r3
     208:	1a000006 	bne	228 <main+0x228>
     20c:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     210:	e28330c0 	add	r3, r3, #192	@ 0xc0
     214:	e1a03103 	lsl	r3, r3, #2
     218:	e243300c 	sub	r3, r3, #12
     21c:	e083300b 	add	r3, r3, fp
     220:	e5133528 	ldr	r3, [r3, #-1320]	@ 0xfffffad8
     224:	e50b301c 	str	r3, [fp, #-28]	@ 0xffffffe4
     228:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     22c:	e1a03103 	lsl	r3, r3, #2
     230:	e243300c 	sub	r3, r3, #12
     234:	e083300b 	add	r3, r3, fp
     238:	e5130528 	ldr	r0, [r3, #-1320]	@ 0xfffffad8
     23c:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     240:	e2833040 	add	r3, r3, #64	@ 0x40
     244:	e1a03103 	lsl	r3, r3, #2
     248:	e243300c 	sub	r3, r3, #12
     24c:	e083300b 	add	r3, r3, fp
     250:	e513c528 	ldr	ip, [r3, #-1320]	@ 0xfffffad8
     254:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     258:	e2833080 	add	r3, r3, #128	@ 0x80
     25c:	e1a03103 	lsl	r3, r3, #2
     260:	e243300c 	sub	r3, r3, #12
     264:	e083300b 	add	r3, r3, fp
     268:	e5132528 	ldr	r2, [r3, #-1320]	@ 0xfffffad8
     26c:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     270:	e28330c0 	add	r3, r3, #192	@ 0xc0
     274:	e1a03103 	lsl	r3, r3, #2
     278:	e243300c 	sub	r3, r3, #12
     27c:	e083300b 	add	r3, r3, fp
     280:	e5131528 	ldr	r1, [r3, #-1320]	@ 0xfffffad8
     284:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     288:	e2833c01 	add	r3, r3, #256	@ 0x100
     28c:	e1a03103 	lsl	r3, r3, #2
     290:	e243300c 	sub	r3, r3, #12
     294:	e083300b 	add	r3, r3, fp
     298:	e5133528 	ldr	r3, [r3, #-1320]	@ 0xfffffad8
     29c:	e58d3008 	str	r3, [sp, #8]
     2a0:	e58d1004 	str	r1, [sp, #4]
     2a4:	e58d2000 	str	r2, [sp]
     2a8:	e1a0300c 	mov	r3, ip
     2ac:	e1a02000 	mov	r2, r0
     2b0:	e59f110c 	ldr	r1, [pc, #268]	@ 3c4 <main+0x3c4>
     2b4:	e3a00001 	mov	r0, #1
     2b8:	eb0002b8 	bl	da0 <printf>
     2bc:	ea000000 	b	2c4 <main+0x2c4>
     2c0:	e1a00000 	nop			@ (mov r0, r0)
     2c4:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     2c8:	e2833001 	add	r3, r3, #1
     2cc:	e50b3020 	str	r3, [fp, #-32]	@ 0xffffffe0
     2d0:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     2d4:	e353003f 	cmp	r3, #63	@ 0x3f
     2d8:	daffffab 	ble	18c <main+0x18c>
     2dc:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     2e0:	e3530000 	cmp	r3, #0
     2e4:	da000023 	ble	378 <main+0x378>
     2e8:	e51b001c 	ldr	r0, [fp, #-28]	@ 0xffffffe4
     2ec:	eb000534 	bl	17c4 <__aeabi_i2f>
     2f0:	e1a04000 	mov	r4, r0
     2f4:	e51b0018 	ldr	r0, [fp, #-24]	@ 0xffffffe8
     2f8:	eb000531 	bl	17c4 <__aeabi_i2f>
     2fc:	e1a03000 	mov	r3, r0
     300:	e1a01003 	mov	r1, r3
     304:	e1a00004 	mov	r0, r4
     308:	eb0005ca 	bl	1a38 <__aeabi_fdiv>
     30c:	e1a03000 	mov	r3, r0
     310:	e50b302c 	str	r3, [fp, #-44]	@ 0xffffffd4
     314:	e51b002c 	ldr	r0, [fp, #-44]	@ 0xffffffd4
     318:	eb00061e 	bl	1b98 <__aeabi_f2iz>
     31c:	e1a03000 	mov	r3, r0
     320:	e50b3030 	str	r3, [fp, #-48]	@ 0xffffffd0
     324:	e51b0030 	ldr	r0, [fp, #-48]	@ 0xffffffd0
     328:	eb000525 	bl	17c4 <__aeabi_i2f>
     32c:	e1a03000 	mov	r3, r0
     330:	e1a01003 	mov	r1, r3
     334:	e51b002c 	ldr	r0, [fp, #-44]	@ 0xffffffd4
     338:	eb0004af 	bl	15fc <__aeabi_fsub>
     33c:	e1a03000 	mov	r3, r0
     340:	e59f1080 	ldr	r1, [pc, #128]	@ 3c8 <main+0x3c8>
     344:	e1a00003 	mov	r0, r3
     348:	eb000554 	bl	18a0 <__aeabi_fmul>
     34c:	e1a03000 	mov	r3, r0
     350:	e1a00003 	mov	r0, r3
     354:	eb00060f 	bl	1b98 <__aeabi_f2iz>
     358:	e1a03000 	mov	r3, r0
     35c:	e50b3034 	str	r3, [fp, #-52]	@ 0xffffffcc
     360:	e51b3034 	ldr	r3, [fp, #-52]	@ 0xffffffcc
     364:	e51b2030 	ldr	r2, [fp, #-48]	@ 0xffffffd0
     368:	e59f105c 	ldr	r1, [pc, #92]	@ 3cc <main+0x3cc>
     36c:	e3a00001 	mov	r0, #1
     370:	eb00028a 	bl	da0 <printf>
     374:	ea000002 	b	384 <main+0x384>
     378:	e59f1050 	ldr	r1, [pc, #80]	@ 3d0 <main+0x3d0>
     37c:	e3a00001 	mov	r0, #1
     380:	eb000286 	bl	da0 <printf>
     384:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     388:	eb000186 	bl	9a8 <kill>
     38c:	e51b0028 	ldr	r0, [fp, #-40]	@ 0xffffffd8
     390:	eb000184 	bl	9a8 <kill>
     394:	eb000156 	bl	8f4 <wait>
     398:	eb000155 	bl	8f4 <wait>
     39c:	eb00014b 	bl	8d0 <exit>
     3a0:	00001bf4 	.word	0x00001bf4
     3a4:	05f5e0ff 	.word	0x05f5e0ff
     3a8:	00001c00 	.word	0x00001c00
     3ac:	00001c10 	.word	0x00001c10
     3b0:	00001c1c 	.word	0x00001c1c
     3b4:	00001c28 	.word	0x00001c28
     3b8:	00001c34 	.word	0x00001c34
     3bc:	00001c48 	.word	0x00001c48
     3c0:	00001c5c 	.word	0x00001c5c
     3c4:	00001c88 	.word	0x00001c88
     3c8:	42c80000 	.word	0x42c80000
     3cc:	00001c9c 	.word	0x00001c9c
     3d0:	00001cc8 	.word	0x00001cc8

000003d4 <strcpy>:
     3d4:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     3d8:	e28db000 	add	fp, sp, #0
     3dc:	e24dd014 	sub	sp, sp, #20
     3e0:	e50b0010 	str	r0, [fp, #-16]
     3e4:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
     3e8:	e51b3010 	ldr	r3, [fp, #-16]
     3ec:	e50b3008 	str	r3, [fp, #-8]
     3f0:	e1a00000 	nop			@ (mov r0, r0)
     3f4:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
     3f8:	e2823001 	add	r3, r2, #1
     3fc:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     400:	e51b3010 	ldr	r3, [fp, #-16]
     404:	e2831001 	add	r1, r3, #1
     408:	e50b1010 	str	r1, [fp, #-16]
     40c:	e5d22000 	ldrb	r2, [r2]
     410:	e5c32000 	strb	r2, [r3]
     414:	e5d33000 	ldrb	r3, [r3]
     418:	e3530000 	cmp	r3, #0
     41c:	1afffff4 	bne	3f4 <strcpy+0x20>
     420:	e51b3008 	ldr	r3, [fp, #-8]
     424:	e1a00003 	mov	r0, r3
     428:	e28bd000 	add	sp, fp, #0
     42c:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     430:	e12fff1e 	bx	lr

00000434 <strcmp>:
     434:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     438:	e28db000 	add	fp, sp, #0
     43c:	e24dd00c 	sub	sp, sp, #12
     440:	e50b0008 	str	r0, [fp, #-8]
     444:	e50b100c 	str	r1, [fp, #-12]
     448:	ea000005 	b	464 <strcmp+0x30>
     44c:	e51b3008 	ldr	r3, [fp, #-8]
     450:	e2833001 	add	r3, r3, #1
     454:	e50b3008 	str	r3, [fp, #-8]
     458:	e51b300c 	ldr	r3, [fp, #-12]
     45c:	e2833001 	add	r3, r3, #1
     460:	e50b300c 	str	r3, [fp, #-12]
     464:	e51b3008 	ldr	r3, [fp, #-8]
     468:	e5d33000 	ldrb	r3, [r3]
     46c:	e3530000 	cmp	r3, #0
     470:	0a000005 	beq	48c <strcmp+0x58>
     474:	e51b3008 	ldr	r3, [fp, #-8]
     478:	e5d32000 	ldrb	r2, [r3]
     47c:	e51b300c 	ldr	r3, [fp, #-12]
     480:	e5d33000 	ldrb	r3, [r3]
     484:	e1520003 	cmp	r2, r3
     488:	0affffef 	beq	44c <strcmp+0x18>
     48c:	e51b3008 	ldr	r3, [fp, #-8]
     490:	e5d33000 	ldrb	r3, [r3]
     494:	e1a02003 	mov	r2, r3
     498:	e51b300c 	ldr	r3, [fp, #-12]
     49c:	e5d33000 	ldrb	r3, [r3]
     4a0:	e0423003 	sub	r3, r2, r3
     4a4:	e1a00003 	mov	r0, r3
     4a8:	e28bd000 	add	sp, fp, #0
     4ac:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     4b0:	e12fff1e 	bx	lr

000004b4 <strlen>:
     4b4:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     4b8:	e28db000 	add	fp, sp, #0
     4bc:	e24dd014 	sub	sp, sp, #20
     4c0:	e50b0010 	str	r0, [fp, #-16]
     4c4:	e3a03000 	mov	r3, #0
     4c8:	e50b3008 	str	r3, [fp, #-8]
     4cc:	ea000002 	b	4dc <strlen+0x28>
     4d0:	e51b3008 	ldr	r3, [fp, #-8]
     4d4:	e2833001 	add	r3, r3, #1
     4d8:	e50b3008 	str	r3, [fp, #-8]
     4dc:	e51b3008 	ldr	r3, [fp, #-8]
     4e0:	e51b2010 	ldr	r2, [fp, #-16]
     4e4:	e0823003 	add	r3, r2, r3
     4e8:	e5d33000 	ldrb	r3, [r3]
     4ec:	e3530000 	cmp	r3, #0
     4f0:	1afffff6 	bne	4d0 <strlen+0x1c>
     4f4:	e51b3008 	ldr	r3, [fp, #-8]
     4f8:	e1a00003 	mov	r0, r3
     4fc:	e28bd000 	add	sp, fp, #0
     500:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     504:	e12fff1e 	bx	lr

00000508 <memset>:
     508:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     50c:	e28db000 	add	fp, sp, #0
     510:	e24dd024 	sub	sp, sp, #36	@ 0x24
     514:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
     518:	e50b101c 	str	r1, [fp, #-28]	@ 0xffffffe4
     51c:	e50b2020 	str	r2, [fp, #-32]	@ 0xffffffe0
     520:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     524:	e50b3008 	str	r3, [fp, #-8]
     528:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     52c:	e54b300d 	strb	r3, [fp, #-13]
     530:	e55b200d 	ldrb	r2, [fp, #-13]
     534:	e1a03002 	mov	r3, r2
     538:	e1a03403 	lsl	r3, r3, #8
     53c:	e0833002 	add	r3, r3, r2
     540:	e1a03803 	lsl	r3, r3, #16
     544:	e1a02003 	mov	r2, r3
     548:	e55b300d 	ldrb	r3, [fp, #-13]
     54c:	e1a03403 	lsl	r3, r3, #8
     550:	e1822003 	orr	r2, r2, r3
     554:	e55b300d 	ldrb	r3, [fp, #-13]
     558:	e1823003 	orr	r3, r2, r3
     55c:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     560:	ea000008 	b	588 <memset+0x80>
     564:	e51b3008 	ldr	r3, [fp, #-8]
     568:	e55b200d 	ldrb	r2, [fp, #-13]
     56c:	e5c32000 	strb	r2, [r3]
     570:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     574:	e2433001 	sub	r3, r3, #1
     578:	e50b3020 	str	r3, [fp, #-32]	@ 0xffffffe0
     57c:	e51b3008 	ldr	r3, [fp, #-8]
     580:	e2833001 	add	r3, r3, #1
     584:	e50b3008 	str	r3, [fp, #-8]
     588:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     58c:	e3530000 	cmp	r3, #0
     590:	0a000003 	beq	5a4 <memset+0x9c>
     594:	e51b3008 	ldr	r3, [fp, #-8]
     598:	e2033003 	and	r3, r3, #3
     59c:	e3530000 	cmp	r3, #0
     5a0:	1affffef 	bne	564 <memset+0x5c>
     5a4:	e51b3008 	ldr	r3, [fp, #-8]
     5a8:	e50b300c 	str	r3, [fp, #-12]
     5ac:	ea000008 	b	5d4 <memset+0xcc>
     5b0:	e51b300c 	ldr	r3, [fp, #-12]
     5b4:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
     5b8:	e5832000 	str	r2, [r3]
     5bc:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     5c0:	e2433004 	sub	r3, r3, #4
     5c4:	e50b3020 	str	r3, [fp, #-32]	@ 0xffffffe0
     5c8:	e51b300c 	ldr	r3, [fp, #-12]
     5cc:	e2833004 	add	r3, r3, #4
     5d0:	e50b300c 	str	r3, [fp, #-12]
     5d4:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     5d8:	e3530003 	cmp	r3, #3
     5dc:	8afffff3 	bhi	5b0 <memset+0xa8>
     5e0:	e51b300c 	ldr	r3, [fp, #-12]
     5e4:	e50b3008 	str	r3, [fp, #-8]
     5e8:	ea000008 	b	610 <memset+0x108>
     5ec:	e51b3008 	ldr	r3, [fp, #-8]
     5f0:	e55b200d 	ldrb	r2, [fp, #-13]
     5f4:	e5c32000 	strb	r2, [r3]
     5f8:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     5fc:	e2433001 	sub	r3, r3, #1
     600:	e50b3020 	str	r3, [fp, #-32]	@ 0xffffffe0
     604:	e51b3008 	ldr	r3, [fp, #-8]
     608:	e2833001 	add	r3, r3, #1
     60c:	e50b3008 	str	r3, [fp, #-8]
     610:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     614:	e3530000 	cmp	r3, #0
     618:	1afffff3 	bne	5ec <memset+0xe4>
     61c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     620:	e1a00003 	mov	r0, r3
     624:	e28bd000 	add	sp, fp, #0
     628:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     62c:	e12fff1e 	bx	lr

00000630 <strchr>:
     630:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     634:	e28db000 	add	fp, sp, #0
     638:	e24dd00c 	sub	sp, sp, #12
     63c:	e50b0008 	str	r0, [fp, #-8]
     640:	e1a03001 	mov	r3, r1
     644:	e54b3009 	strb	r3, [fp, #-9]
     648:	ea000009 	b	674 <strchr+0x44>
     64c:	e51b3008 	ldr	r3, [fp, #-8]
     650:	e5d33000 	ldrb	r3, [r3]
     654:	e55b2009 	ldrb	r2, [fp, #-9]
     658:	e1520003 	cmp	r2, r3
     65c:	1a000001 	bne	668 <strchr+0x38>
     660:	e51b3008 	ldr	r3, [fp, #-8]
     664:	ea000007 	b	688 <strchr+0x58>
     668:	e51b3008 	ldr	r3, [fp, #-8]
     66c:	e2833001 	add	r3, r3, #1
     670:	e50b3008 	str	r3, [fp, #-8]
     674:	e51b3008 	ldr	r3, [fp, #-8]
     678:	e5d33000 	ldrb	r3, [r3]
     67c:	e3530000 	cmp	r3, #0
     680:	1afffff1 	bne	64c <strchr+0x1c>
     684:	e3a03000 	mov	r3, #0
     688:	e1a00003 	mov	r0, r3
     68c:	e28bd000 	add	sp, fp, #0
     690:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     694:	e12fff1e 	bx	lr

00000698 <gets>:
     698:	e92d4800 	push	{fp, lr}
     69c:	e28db004 	add	fp, sp, #4
     6a0:	e24dd018 	sub	sp, sp, #24
     6a4:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
     6a8:	e50b101c 	str	r1, [fp, #-28]	@ 0xffffffe4
     6ac:	e3a03000 	mov	r3, #0
     6b0:	e50b3008 	str	r3, [fp, #-8]
     6b4:	ea000016 	b	714 <gets+0x7c>
     6b8:	e24b300d 	sub	r3, fp, #13
     6bc:	e3a02001 	mov	r2, #1
     6c0:	e1a01003 	mov	r1, r3
     6c4:	e3a00000 	mov	r0, #0
     6c8:	eb00009b 	bl	93c <read>
     6cc:	e50b000c 	str	r0, [fp, #-12]
     6d0:	e51b300c 	ldr	r3, [fp, #-12]
     6d4:	e3530000 	cmp	r3, #0
     6d8:	da000013 	ble	72c <gets+0x94>
     6dc:	e51b3008 	ldr	r3, [fp, #-8]
     6e0:	e2832001 	add	r2, r3, #1
     6e4:	e50b2008 	str	r2, [fp, #-8]
     6e8:	e1a02003 	mov	r2, r3
     6ec:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     6f0:	e0833002 	add	r3, r3, r2
     6f4:	e55b200d 	ldrb	r2, [fp, #-13]
     6f8:	e5c32000 	strb	r2, [r3]
     6fc:	e55b300d 	ldrb	r3, [fp, #-13]
     700:	e353000a 	cmp	r3, #10
     704:	0a000009 	beq	730 <gets+0x98>
     708:	e55b300d 	ldrb	r3, [fp, #-13]
     70c:	e353000d 	cmp	r3, #13
     710:	0a000006 	beq	730 <gets+0x98>
     714:	e51b3008 	ldr	r3, [fp, #-8]
     718:	e2833001 	add	r3, r3, #1
     71c:	e51b201c 	ldr	r2, [fp, #-28]	@ 0xffffffe4
     720:	e1520003 	cmp	r2, r3
     724:	caffffe3 	bgt	6b8 <gets+0x20>
     728:	ea000000 	b	730 <gets+0x98>
     72c:	e1a00000 	nop			@ (mov r0, r0)
     730:	e51b3008 	ldr	r3, [fp, #-8]
     734:	e51b2018 	ldr	r2, [fp, #-24]	@ 0xffffffe8
     738:	e0823003 	add	r3, r2, r3
     73c:	e3a02000 	mov	r2, #0
     740:	e5c32000 	strb	r2, [r3]
     744:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     748:	e1a00003 	mov	r0, r3
     74c:	e24bd004 	sub	sp, fp, #4
     750:	e8bd8800 	pop	{fp, pc}

00000754 <stat>:
     754:	e92d4800 	push	{fp, lr}
     758:	e28db004 	add	fp, sp, #4
     75c:	e24dd010 	sub	sp, sp, #16
     760:	e50b0010 	str	r0, [fp, #-16]
     764:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
     768:	e3a01000 	mov	r1, #0
     76c:	e51b0010 	ldr	r0, [fp, #-16]
     770:	eb00009e 	bl	9f0 <open>
     774:	e50b0008 	str	r0, [fp, #-8]
     778:	e51b3008 	ldr	r3, [fp, #-8]
     77c:	e3530000 	cmp	r3, #0
     780:	aa000001 	bge	78c <stat+0x38>
     784:	e3e03000 	mvn	r3, #0
     788:	ea000006 	b	7a8 <stat+0x54>
     78c:	e51b1014 	ldr	r1, [fp, #-20]	@ 0xffffffec
     790:	e51b0008 	ldr	r0, [fp, #-8]
     794:	eb0000b0 	bl	a5c <fstat>
     798:	e50b000c 	str	r0, [fp, #-12]
     79c:	e51b0008 	ldr	r0, [fp, #-8]
     7a0:	eb000077 	bl	984 <close>
     7a4:	e51b300c 	ldr	r3, [fp, #-12]
     7a8:	e1a00003 	mov	r0, r3
     7ac:	e24bd004 	sub	sp, fp, #4
     7b0:	e8bd8800 	pop	{fp, pc}

000007b4 <atoi>:
     7b4:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     7b8:	e28db000 	add	fp, sp, #0
     7bc:	e24dd014 	sub	sp, sp, #20
     7c0:	e50b0010 	str	r0, [fp, #-16]
     7c4:	e3a03000 	mov	r3, #0
     7c8:	e50b3008 	str	r3, [fp, #-8]
     7cc:	ea00000c 	b	804 <atoi+0x50>
     7d0:	e51b2008 	ldr	r2, [fp, #-8]
     7d4:	e1a03002 	mov	r3, r2
     7d8:	e1a03103 	lsl	r3, r3, #2
     7dc:	e0833002 	add	r3, r3, r2
     7e0:	e1a03083 	lsl	r3, r3, #1
     7e4:	e1a01003 	mov	r1, r3
     7e8:	e51b3010 	ldr	r3, [fp, #-16]
     7ec:	e2832001 	add	r2, r3, #1
     7f0:	e50b2010 	str	r2, [fp, #-16]
     7f4:	e5d33000 	ldrb	r3, [r3]
     7f8:	e0813003 	add	r3, r1, r3
     7fc:	e2433030 	sub	r3, r3, #48	@ 0x30
     800:	e50b3008 	str	r3, [fp, #-8]
     804:	e51b3010 	ldr	r3, [fp, #-16]
     808:	e5d33000 	ldrb	r3, [r3]
     80c:	e353002f 	cmp	r3, #47	@ 0x2f
     810:	9a000003 	bls	824 <atoi+0x70>
     814:	e51b3010 	ldr	r3, [fp, #-16]
     818:	e5d33000 	ldrb	r3, [r3]
     81c:	e3530039 	cmp	r3, #57	@ 0x39
     820:	9affffea 	bls	7d0 <atoi+0x1c>
     824:	e51b3008 	ldr	r3, [fp, #-8]
     828:	e1a00003 	mov	r0, r3
     82c:	e28bd000 	add	sp, fp, #0
     830:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     834:	e12fff1e 	bx	lr

00000838 <memmove>:
     838:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     83c:	e28db000 	add	fp, sp, #0
     840:	e24dd01c 	sub	sp, sp, #28
     844:	e50b0010 	str	r0, [fp, #-16]
     848:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
     84c:	e50b2018 	str	r2, [fp, #-24]	@ 0xffffffe8
     850:	e51b3010 	ldr	r3, [fp, #-16]
     854:	e50b3008 	str	r3, [fp, #-8]
     858:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
     85c:	e50b300c 	str	r3, [fp, #-12]
     860:	ea000007 	b	884 <memmove+0x4c>
     864:	e51b200c 	ldr	r2, [fp, #-12]
     868:	e2823001 	add	r3, r2, #1
     86c:	e50b300c 	str	r3, [fp, #-12]
     870:	e51b3008 	ldr	r3, [fp, #-8]
     874:	e2831001 	add	r1, r3, #1
     878:	e50b1008 	str	r1, [fp, #-8]
     87c:	e5d22000 	ldrb	r2, [r2]
     880:	e5c32000 	strb	r2, [r3]
     884:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     888:	e2432001 	sub	r2, r3, #1
     88c:	e50b2018 	str	r2, [fp, #-24]	@ 0xffffffe8
     890:	e3530000 	cmp	r3, #0
     894:	cafffff2 	bgt	864 <memmove+0x2c>
     898:	e51b3010 	ldr	r3, [fp, #-16]
     89c:	e1a00003 	mov	r0, r3
     8a0:	e28bd000 	add	sp, fp, #0
     8a4:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     8a8:	e12fff1e 	bx	lr

000008ac <fork>:
     8ac:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     8b0:	e1a04003 	mov	r4, r3
     8b4:	e1a03002 	mov	r3, r2
     8b8:	e1a02001 	mov	r2, r1
     8bc:	e1a01000 	mov	r1, r0
     8c0:	e3a00001 	mov	r0, #1
     8c4:	ef000000 	svc	0x00000000
     8c8:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     8cc:	e12fff1e 	bx	lr

000008d0 <exit>:
     8d0:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     8d4:	e1a04003 	mov	r4, r3
     8d8:	e1a03002 	mov	r3, r2
     8dc:	e1a02001 	mov	r2, r1
     8e0:	e1a01000 	mov	r1, r0
     8e4:	e3a00002 	mov	r0, #2
     8e8:	ef000000 	svc	0x00000000
     8ec:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     8f0:	e12fff1e 	bx	lr

000008f4 <wait>:
     8f4:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     8f8:	e1a04003 	mov	r4, r3
     8fc:	e1a03002 	mov	r3, r2
     900:	e1a02001 	mov	r2, r1
     904:	e1a01000 	mov	r1, r0
     908:	e3a00003 	mov	r0, #3
     90c:	ef000000 	svc	0x00000000
     910:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     914:	e12fff1e 	bx	lr

00000918 <pipe>:
     918:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     91c:	e1a04003 	mov	r4, r3
     920:	e1a03002 	mov	r3, r2
     924:	e1a02001 	mov	r2, r1
     928:	e1a01000 	mov	r1, r0
     92c:	e3a00004 	mov	r0, #4
     930:	ef000000 	svc	0x00000000
     934:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     938:	e12fff1e 	bx	lr

0000093c <read>:
     93c:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     940:	e1a04003 	mov	r4, r3
     944:	e1a03002 	mov	r3, r2
     948:	e1a02001 	mov	r2, r1
     94c:	e1a01000 	mov	r1, r0
     950:	e3a00005 	mov	r0, #5
     954:	ef000000 	svc	0x00000000
     958:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     95c:	e12fff1e 	bx	lr

00000960 <write>:
     960:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     964:	e1a04003 	mov	r4, r3
     968:	e1a03002 	mov	r3, r2
     96c:	e1a02001 	mov	r2, r1
     970:	e1a01000 	mov	r1, r0
     974:	e3a00010 	mov	r0, #16
     978:	ef000000 	svc	0x00000000
     97c:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     980:	e12fff1e 	bx	lr

00000984 <close>:
     984:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     988:	e1a04003 	mov	r4, r3
     98c:	e1a03002 	mov	r3, r2
     990:	e1a02001 	mov	r2, r1
     994:	e1a01000 	mov	r1, r0
     998:	e3a00015 	mov	r0, #21
     99c:	ef000000 	svc	0x00000000
     9a0:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     9a4:	e12fff1e 	bx	lr

000009a8 <kill>:
     9a8:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     9ac:	e1a04003 	mov	r4, r3
     9b0:	e1a03002 	mov	r3, r2
     9b4:	e1a02001 	mov	r2, r1
     9b8:	e1a01000 	mov	r1, r0
     9bc:	e3a00006 	mov	r0, #6
     9c0:	ef000000 	svc	0x00000000
     9c4:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     9c8:	e12fff1e 	bx	lr

000009cc <exec>:
     9cc:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     9d0:	e1a04003 	mov	r4, r3
     9d4:	e1a03002 	mov	r3, r2
     9d8:	e1a02001 	mov	r2, r1
     9dc:	e1a01000 	mov	r1, r0
     9e0:	e3a00007 	mov	r0, #7
     9e4:	ef000000 	svc	0x00000000
     9e8:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     9ec:	e12fff1e 	bx	lr

000009f0 <open>:
     9f0:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     9f4:	e1a04003 	mov	r4, r3
     9f8:	e1a03002 	mov	r3, r2
     9fc:	e1a02001 	mov	r2, r1
     a00:	e1a01000 	mov	r1, r0
     a04:	e3a0000f 	mov	r0, #15
     a08:	ef000000 	svc	0x00000000
     a0c:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     a10:	e12fff1e 	bx	lr

00000a14 <mknod>:
     a14:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     a18:	e1a04003 	mov	r4, r3
     a1c:	e1a03002 	mov	r3, r2
     a20:	e1a02001 	mov	r2, r1
     a24:	e1a01000 	mov	r1, r0
     a28:	e3a00011 	mov	r0, #17
     a2c:	ef000000 	svc	0x00000000
     a30:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     a34:	e12fff1e 	bx	lr

00000a38 <unlink>:
     a38:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     a3c:	e1a04003 	mov	r4, r3
     a40:	e1a03002 	mov	r3, r2
     a44:	e1a02001 	mov	r2, r1
     a48:	e1a01000 	mov	r1, r0
     a4c:	e3a00012 	mov	r0, #18
     a50:	ef000000 	svc	0x00000000
     a54:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     a58:	e12fff1e 	bx	lr

00000a5c <fstat>:
     a5c:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     a60:	e1a04003 	mov	r4, r3
     a64:	e1a03002 	mov	r3, r2
     a68:	e1a02001 	mov	r2, r1
     a6c:	e1a01000 	mov	r1, r0
     a70:	e3a00008 	mov	r0, #8
     a74:	ef000000 	svc	0x00000000
     a78:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     a7c:	e12fff1e 	bx	lr

00000a80 <link>:
     a80:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     a84:	e1a04003 	mov	r4, r3
     a88:	e1a03002 	mov	r3, r2
     a8c:	e1a02001 	mov	r2, r1
     a90:	e1a01000 	mov	r1, r0
     a94:	e3a00013 	mov	r0, #19
     a98:	ef000000 	svc	0x00000000
     a9c:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     aa0:	e12fff1e 	bx	lr

00000aa4 <mkdir>:
     aa4:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     aa8:	e1a04003 	mov	r4, r3
     aac:	e1a03002 	mov	r3, r2
     ab0:	e1a02001 	mov	r2, r1
     ab4:	e1a01000 	mov	r1, r0
     ab8:	e3a00014 	mov	r0, #20
     abc:	ef000000 	svc	0x00000000
     ac0:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     ac4:	e12fff1e 	bx	lr

00000ac8 <chdir>:
     ac8:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     acc:	e1a04003 	mov	r4, r3
     ad0:	e1a03002 	mov	r3, r2
     ad4:	e1a02001 	mov	r2, r1
     ad8:	e1a01000 	mov	r1, r0
     adc:	e3a00009 	mov	r0, #9
     ae0:	ef000000 	svc	0x00000000
     ae4:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     ae8:	e12fff1e 	bx	lr

00000aec <dup>:
     aec:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     af0:	e1a04003 	mov	r4, r3
     af4:	e1a03002 	mov	r3, r2
     af8:	e1a02001 	mov	r2, r1
     afc:	e1a01000 	mov	r1, r0
     b00:	e3a0000a 	mov	r0, #10
     b04:	ef000000 	svc	0x00000000
     b08:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     b0c:	e12fff1e 	bx	lr

00000b10 <getpid>:
     b10:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     b14:	e1a04003 	mov	r4, r3
     b18:	e1a03002 	mov	r3, r2
     b1c:	e1a02001 	mov	r2, r1
     b20:	e1a01000 	mov	r1, r0
     b24:	e3a0000b 	mov	r0, #11
     b28:	ef000000 	svc	0x00000000
     b2c:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     b30:	e12fff1e 	bx	lr

00000b34 <sbrk>:
     b34:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     b38:	e1a04003 	mov	r4, r3
     b3c:	e1a03002 	mov	r3, r2
     b40:	e1a02001 	mov	r2, r1
     b44:	e1a01000 	mov	r1, r0
     b48:	e3a0000c 	mov	r0, #12
     b4c:	ef000000 	svc	0x00000000
     b50:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     b54:	e12fff1e 	bx	lr

00000b58 <sleep>:
     b58:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     b5c:	e1a04003 	mov	r4, r3
     b60:	e1a03002 	mov	r3, r2
     b64:	e1a02001 	mov	r2, r1
     b68:	e1a01000 	mov	r1, r0
     b6c:	e3a0000d 	mov	r0, #13
     b70:	ef000000 	svc	0x00000000
     b74:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     b78:	e12fff1e 	bx	lr

00000b7c <uptime>:
     b7c:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     b80:	e1a04003 	mov	r4, r3
     b84:	e1a03002 	mov	r3, r2
     b88:	e1a02001 	mov	r2, r1
     b8c:	e1a01000 	mov	r1, r0
     b90:	e3a0000e 	mov	r0, #14
     b94:	ef000000 	svc	0x00000000
     b98:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     b9c:	e12fff1e 	bx	lr

00000ba0 <disproc>:
     ba0:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     ba4:	e1a04003 	mov	r4, r3
     ba8:	e1a03002 	mov	r3, r2
     bac:	e1a02001 	mov	r2, r1
     bb0:	e1a01000 	mov	r1, r0
     bb4:	e3a00016 	mov	r0, #22
     bb8:	ef000000 	svc	0x00000000
     bbc:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     bc0:	e12fff1e 	bx	lr

00000bc4 <srand>:
     bc4:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     bc8:	e1a04003 	mov	r4, r3
     bcc:	e1a03002 	mov	r3, r2
     bd0:	e1a02001 	mov	r2, r1
     bd4:	e1a01000 	mov	r1, r0
     bd8:	e3a00017 	mov	r0, #23
     bdc:	ef000000 	svc	0x00000000
     be0:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     be4:	e12fff1e 	bx	lr

00000be8 <setticket>:
     be8:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     bec:	e1a04003 	mov	r4, r3
     bf0:	e1a03002 	mov	r3, r2
     bf4:	e1a02001 	mov	r2, r1
     bf8:	e1a01000 	mov	r1, r0
     bfc:	e3a00018 	mov	r0, #24
     c00:	ef000000 	svc	0x00000000
     c04:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     c08:	e12fff1e 	bx	lr

00000c0c <getpinfo>:
     c0c:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     c10:	e1a04003 	mov	r4, r3
     c14:	e1a03002 	mov	r3, r2
     c18:	e1a02001 	mov	r2, r1
     c1c:	e1a01000 	mov	r1, r0
     c20:	e3a00019 	mov	r0, #25
     c24:	ef000000 	svc	0x00000000
     c28:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     c2c:	e12fff1e 	bx	lr

00000c30 <putc>:
     c30:	e92d4800 	push	{fp, lr}
     c34:	e28db004 	add	fp, sp, #4
     c38:	e24dd008 	sub	sp, sp, #8
     c3c:	e50b0008 	str	r0, [fp, #-8]
     c40:	e1a03001 	mov	r3, r1
     c44:	e54b3009 	strb	r3, [fp, #-9]
     c48:	e24b3009 	sub	r3, fp, #9
     c4c:	e3a02001 	mov	r2, #1
     c50:	e1a01003 	mov	r1, r3
     c54:	e51b0008 	ldr	r0, [fp, #-8]
     c58:	ebffff40 	bl	960 <write>
     c5c:	e1a00000 	nop			@ (mov r0, r0)
     c60:	e24bd004 	sub	sp, fp, #4
     c64:	e8bd8800 	pop	{fp, pc}

00000c68 <printint>:
     c68:	e92d4800 	push	{fp, lr}
     c6c:	e28db004 	add	fp, sp, #4
     c70:	e24dd030 	sub	sp, sp, #48	@ 0x30
     c74:	e50b0028 	str	r0, [fp, #-40]	@ 0xffffffd8
     c78:	e50b102c 	str	r1, [fp, #-44]	@ 0xffffffd4
     c7c:	e50b2030 	str	r2, [fp, #-48]	@ 0xffffffd0
     c80:	e50b3034 	str	r3, [fp, #-52]	@ 0xffffffcc
     c84:	e3a03000 	mov	r3, #0
     c88:	e50b300c 	str	r3, [fp, #-12]
     c8c:	e51b3034 	ldr	r3, [fp, #-52]	@ 0xffffffcc
     c90:	e3530000 	cmp	r3, #0
     c94:	0a000008 	beq	cbc <printint+0x54>
     c98:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
     c9c:	e3530000 	cmp	r3, #0
     ca0:	aa000005 	bge	cbc <printint+0x54>
     ca4:	e3a03001 	mov	r3, #1
     ca8:	e50b300c 	str	r3, [fp, #-12]
     cac:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
     cb0:	e2633000 	rsb	r3, r3, #0
     cb4:	e50b3010 	str	r3, [fp, #-16]
     cb8:	ea000001 	b	cc4 <printint+0x5c>
     cbc:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
     cc0:	e50b3010 	str	r3, [fp, #-16]
     cc4:	e3a03000 	mov	r3, #0
     cc8:	e50b3008 	str	r3, [fp, #-8]
     ccc:	e51b2030 	ldr	r2, [fp, #-48]	@ 0xffffffd0
     cd0:	e51b3010 	ldr	r3, [fp, #-16]
     cd4:	e1a01002 	mov	r1, r2
     cd8:	e1a00003 	mov	r0, r3
     cdc:	eb00023b 	bl	15d0 <__aeabi_uidivmod>
     ce0:	e1a03001 	mov	r3, r1
     ce4:	e1a01003 	mov	r1, r3
     ce8:	e51b3008 	ldr	r3, [fp, #-8]
     cec:	e2832001 	add	r2, r3, #1
     cf0:	e50b2008 	str	r2, [fp, #-8]
     cf4:	e59f20a0 	ldr	r2, [pc, #160]	@ d9c <printint+0x134>
     cf8:	e7d22001 	ldrb	r2, [r2, r1]
     cfc:	e2433004 	sub	r3, r3, #4
     d00:	e083300b 	add	r3, r3, fp
     d04:	e543201c 	strb	r2, [r3, #-28]	@ 0xffffffe4
     d08:	e51b3030 	ldr	r3, [fp, #-48]	@ 0xffffffd0
     d0c:	e1a01003 	mov	r1, r3
     d10:	e51b0010 	ldr	r0, [fp, #-16]
     d14:	eb0001f0 	bl	14dc <__udivsi3>
     d18:	e1a03000 	mov	r3, r0
     d1c:	e50b3010 	str	r3, [fp, #-16]
     d20:	e51b3010 	ldr	r3, [fp, #-16]
     d24:	e3530000 	cmp	r3, #0
     d28:	1affffe7 	bne	ccc <printint+0x64>
     d2c:	e51b300c 	ldr	r3, [fp, #-12]
     d30:	e3530000 	cmp	r3, #0
     d34:	0a00000e 	beq	d74 <printint+0x10c>
     d38:	e51b3008 	ldr	r3, [fp, #-8]
     d3c:	e2832001 	add	r2, r3, #1
     d40:	e50b2008 	str	r2, [fp, #-8]
     d44:	e2433004 	sub	r3, r3, #4
     d48:	e083300b 	add	r3, r3, fp
     d4c:	e3a0202d 	mov	r2, #45	@ 0x2d
     d50:	e543201c 	strb	r2, [r3, #-28]	@ 0xffffffe4
     d54:	ea000006 	b	d74 <printint+0x10c>
     d58:	e24b2020 	sub	r2, fp, #32
     d5c:	e51b3008 	ldr	r3, [fp, #-8]
     d60:	e0823003 	add	r3, r2, r3
     d64:	e5d33000 	ldrb	r3, [r3]
     d68:	e1a01003 	mov	r1, r3
     d6c:	e51b0028 	ldr	r0, [fp, #-40]	@ 0xffffffd8
     d70:	ebffffae 	bl	c30 <putc>
     d74:	e51b3008 	ldr	r3, [fp, #-8]
     d78:	e2433001 	sub	r3, r3, #1
     d7c:	e50b3008 	str	r3, [fp, #-8]
     d80:	e51b3008 	ldr	r3, [fp, #-8]
     d84:	e3530000 	cmp	r3, #0
     d88:	aafffff2 	bge	d58 <printint+0xf0>
     d8c:	e1a00000 	nop			@ (mov r0, r0)
     d90:	e1a00000 	nop			@ (mov r0, r0)
     d94:	e24bd004 	sub	sp, fp, #4
     d98:	e8bd8800 	pop	{fp, pc}
     d9c:	00001cf4 	.word	0x00001cf4

00000da0 <printf>:
     da0:	e92d000e 	push	{r1, r2, r3}
     da4:	e92d4800 	push	{fp, lr}
     da8:	e28db004 	add	fp, sp, #4
     dac:	e24dd024 	sub	sp, sp, #36	@ 0x24
     db0:	e50b0024 	str	r0, [fp, #-36]	@ 0xffffffdc
     db4:	e3a03000 	mov	r3, #0
     db8:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     dbc:	e28b3008 	add	r3, fp, #8
     dc0:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     dc4:	e3a03000 	mov	r3, #0
     dc8:	e50b3010 	str	r3, [fp, #-16]
     dcc:	ea000074 	b	fa4 <printf+0x204>
     dd0:	e59b2004 	ldr	r2, [fp, #4]
     dd4:	e51b3010 	ldr	r3, [fp, #-16]
     dd8:	e0823003 	add	r3, r2, r3
     ddc:	e5d33000 	ldrb	r3, [r3]
     de0:	e50b301c 	str	r3, [fp, #-28]	@ 0xffffffe4
     de4:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
     de8:	e3530000 	cmp	r3, #0
     dec:	1a00000b 	bne	e20 <printf+0x80>
     df0:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     df4:	e3530025 	cmp	r3, #37	@ 0x25
     df8:	1a000002 	bne	e08 <printf+0x68>
     dfc:	e3a03025 	mov	r3, #37	@ 0x25
     e00:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     e04:	ea000063 	b	f98 <printf+0x1f8>
     e08:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     e0c:	e6ef3073 	uxtb	r3, r3
     e10:	e1a01003 	mov	r1, r3
     e14:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     e18:	ebffff84 	bl	c30 <putc>
     e1c:	ea00005d 	b	f98 <printf+0x1f8>
     e20:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
     e24:	e3530025 	cmp	r3, #37	@ 0x25
     e28:	1a00005a 	bne	f98 <printf+0x1f8>
     e2c:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     e30:	e3530064 	cmp	r3, #100	@ 0x64
     e34:	1a00000a 	bne	e64 <printf+0xc4>
     e38:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     e3c:	e5933000 	ldr	r3, [r3]
     e40:	e1a01003 	mov	r1, r3
     e44:	e3a03001 	mov	r3, #1
     e48:	e3a0200a 	mov	r2, #10
     e4c:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     e50:	ebffff84 	bl	c68 <printint>
     e54:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     e58:	e2833004 	add	r3, r3, #4
     e5c:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     e60:	ea00004a 	b	f90 <printf+0x1f0>
     e64:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     e68:	e3530078 	cmp	r3, #120	@ 0x78
     e6c:	0a000002 	beq	e7c <printf+0xdc>
     e70:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     e74:	e3530070 	cmp	r3, #112	@ 0x70
     e78:	1a00000a 	bne	ea8 <printf+0x108>
     e7c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     e80:	e5933000 	ldr	r3, [r3]
     e84:	e1a01003 	mov	r1, r3
     e88:	e3a03000 	mov	r3, #0
     e8c:	e3a02010 	mov	r2, #16
     e90:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     e94:	ebffff73 	bl	c68 <printint>
     e98:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     e9c:	e2833004 	add	r3, r3, #4
     ea0:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     ea4:	ea000039 	b	f90 <printf+0x1f0>
     ea8:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     eac:	e3530073 	cmp	r3, #115	@ 0x73
     eb0:	1a000018 	bne	f18 <printf+0x178>
     eb4:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     eb8:	e5933000 	ldr	r3, [r3]
     ebc:	e50b300c 	str	r3, [fp, #-12]
     ec0:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     ec4:	e2833004 	add	r3, r3, #4
     ec8:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     ecc:	e51b300c 	ldr	r3, [fp, #-12]
     ed0:	e3530000 	cmp	r3, #0
     ed4:	1a00000a 	bne	f04 <printf+0x164>
     ed8:	e59f30f4 	ldr	r3, [pc, #244]	@ fd4 <printf+0x234>
     edc:	e50b300c 	str	r3, [fp, #-12]
     ee0:	ea000007 	b	f04 <printf+0x164>
     ee4:	e51b300c 	ldr	r3, [fp, #-12]
     ee8:	e5d33000 	ldrb	r3, [r3]
     eec:	e1a01003 	mov	r1, r3
     ef0:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     ef4:	ebffff4d 	bl	c30 <putc>
     ef8:	e51b300c 	ldr	r3, [fp, #-12]
     efc:	e2833001 	add	r3, r3, #1
     f00:	e50b300c 	str	r3, [fp, #-12]
     f04:	e51b300c 	ldr	r3, [fp, #-12]
     f08:	e5d33000 	ldrb	r3, [r3]
     f0c:	e3530000 	cmp	r3, #0
     f10:	1afffff3 	bne	ee4 <printf+0x144>
     f14:	ea00001d 	b	f90 <printf+0x1f0>
     f18:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     f1c:	e3530063 	cmp	r3, #99	@ 0x63
     f20:	1a000009 	bne	f4c <printf+0x1ac>
     f24:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     f28:	e5933000 	ldr	r3, [r3]
     f2c:	e6ef3073 	uxtb	r3, r3
     f30:	e1a01003 	mov	r1, r3
     f34:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     f38:	ebffff3c 	bl	c30 <putc>
     f3c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     f40:	e2833004 	add	r3, r3, #4
     f44:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     f48:	ea000010 	b	f90 <printf+0x1f0>
     f4c:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     f50:	e3530025 	cmp	r3, #37	@ 0x25
     f54:	1a000005 	bne	f70 <printf+0x1d0>
     f58:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     f5c:	e6ef3073 	uxtb	r3, r3
     f60:	e1a01003 	mov	r1, r3
     f64:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     f68:	ebffff30 	bl	c30 <putc>
     f6c:	ea000007 	b	f90 <printf+0x1f0>
     f70:	e3a01025 	mov	r1, #37	@ 0x25
     f74:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     f78:	ebffff2c 	bl	c30 <putc>
     f7c:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     f80:	e6ef3073 	uxtb	r3, r3
     f84:	e1a01003 	mov	r1, r3
     f88:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     f8c:	ebffff27 	bl	c30 <putc>
     f90:	e3a03000 	mov	r3, #0
     f94:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     f98:	e51b3010 	ldr	r3, [fp, #-16]
     f9c:	e2833001 	add	r3, r3, #1
     fa0:	e50b3010 	str	r3, [fp, #-16]
     fa4:	e59b2004 	ldr	r2, [fp, #4]
     fa8:	e51b3010 	ldr	r3, [fp, #-16]
     fac:	e0823003 	add	r3, r2, r3
     fb0:	e5d33000 	ldrb	r3, [r3]
     fb4:	e3530000 	cmp	r3, #0
     fb8:	1affff84 	bne	dd0 <printf+0x30>
     fbc:	e1a00000 	nop			@ (mov r0, r0)
     fc0:	e1a00000 	nop			@ (mov r0, r0)
     fc4:	e24bd004 	sub	sp, fp, #4
     fc8:	e8bd4800 	pop	{fp, lr}
     fcc:	e28dd00c 	add	sp, sp, #12
     fd0:	e12fff1e 	bx	lr
     fd4:	00001cec 	.word	0x00001cec

00000fd8 <free>:
     fd8:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     fdc:	e28db000 	add	fp, sp, #0
     fe0:	e24dd014 	sub	sp, sp, #20
     fe4:	e50b0010 	str	r0, [fp, #-16]
     fe8:	e51b3010 	ldr	r3, [fp, #-16]
     fec:	e2433008 	sub	r3, r3, #8
     ff0:	e50b300c 	str	r3, [fp, #-12]
     ff4:	e59f3154 	ldr	r3, [pc, #340]	@ 1150 <free+0x178>
     ff8:	e5933000 	ldr	r3, [r3]
     ffc:	e50b3008 	str	r3, [fp, #-8]
    1000:	ea000010 	b	1048 <free+0x70>
    1004:	e51b3008 	ldr	r3, [fp, #-8]
    1008:	e5933000 	ldr	r3, [r3]
    100c:	e51b2008 	ldr	r2, [fp, #-8]
    1010:	e1520003 	cmp	r2, r3
    1014:	3a000008 	bcc	103c <free+0x64>
    1018:	e51b200c 	ldr	r2, [fp, #-12]
    101c:	e51b3008 	ldr	r3, [fp, #-8]
    1020:	e1520003 	cmp	r2, r3
    1024:	8a000010 	bhi	106c <free+0x94>
    1028:	e51b3008 	ldr	r3, [fp, #-8]
    102c:	e5933000 	ldr	r3, [r3]
    1030:	e51b200c 	ldr	r2, [fp, #-12]
    1034:	e1520003 	cmp	r2, r3
    1038:	3a00000b 	bcc	106c <free+0x94>
    103c:	e51b3008 	ldr	r3, [fp, #-8]
    1040:	e5933000 	ldr	r3, [r3]
    1044:	e50b3008 	str	r3, [fp, #-8]
    1048:	e51b200c 	ldr	r2, [fp, #-12]
    104c:	e51b3008 	ldr	r3, [fp, #-8]
    1050:	e1520003 	cmp	r2, r3
    1054:	9affffea 	bls	1004 <free+0x2c>
    1058:	e51b3008 	ldr	r3, [fp, #-8]
    105c:	e5933000 	ldr	r3, [r3]
    1060:	e51b200c 	ldr	r2, [fp, #-12]
    1064:	e1520003 	cmp	r2, r3
    1068:	2affffe5 	bcs	1004 <free+0x2c>
    106c:	e51b300c 	ldr	r3, [fp, #-12]
    1070:	e5933004 	ldr	r3, [r3, #4]
    1074:	e1a03183 	lsl	r3, r3, #3
    1078:	e51b200c 	ldr	r2, [fp, #-12]
    107c:	e0822003 	add	r2, r2, r3
    1080:	e51b3008 	ldr	r3, [fp, #-8]
    1084:	e5933000 	ldr	r3, [r3]
    1088:	e1520003 	cmp	r2, r3
    108c:	1a00000d 	bne	10c8 <free+0xf0>
    1090:	e51b300c 	ldr	r3, [fp, #-12]
    1094:	e5932004 	ldr	r2, [r3, #4]
    1098:	e51b3008 	ldr	r3, [fp, #-8]
    109c:	e5933000 	ldr	r3, [r3]
    10a0:	e5933004 	ldr	r3, [r3, #4]
    10a4:	e0822003 	add	r2, r2, r3
    10a8:	e51b300c 	ldr	r3, [fp, #-12]
    10ac:	e5832004 	str	r2, [r3, #4]
    10b0:	e51b3008 	ldr	r3, [fp, #-8]
    10b4:	e5933000 	ldr	r3, [r3]
    10b8:	e5932000 	ldr	r2, [r3]
    10bc:	e51b300c 	ldr	r3, [fp, #-12]
    10c0:	e5832000 	str	r2, [r3]
    10c4:	ea000003 	b	10d8 <free+0x100>
    10c8:	e51b3008 	ldr	r3, [fp, #-8]
    10cc:	e5932000 	ldr	r2, [r3]
    10d0:	e51b300c 	ldr	r3, [fp, #-12]
    10d4:	e5832000 	str	r2, [r3]
    10d8:	e51b3008 	ldr	r3, [fp, #-8]
    10dc:	e5933004 	ldr	r3, [r3, #4]
    10e0:	e1a03183 	lsl	r3, r3, #3
    10e4:	e51b2008 	ldr	r2, [fp, #-8]
    10e8:	e0823003 	add	r3, r2, r3
    10ec:	e51b200c 	ldr	r2, [fp, #-12]
    10f0:	e1520003 	cmp	r2, r3
    10f4:	1a00000b 	bne	1128 <free+0x150>
    10f8:	e51b3008 	ldr	r3, [fp, #-8]
    10fc:	e5932004 	ldr	r2, [r3, #4]
    1100:	e51b300c 	ldr	r3, [fp, #-12]
    1104:	e5933004 	ldr	r3, [r3, #4]
    1108:	e0822003 	add	r2, r2, r3
    110c:	e51b3008 	ldr	r3, [fp, #-8]
    1110:	e5832004 	str	r2, [r3, #4]
    1114:	e51b300c 	ldr	r3, [fp, #-12]
    1118:	e5932000 	ldr	r2, [r3]
    111c:	e51b3008 	ldr	r3, [fp, #-8]
    1120:	e5832000 	str	r2, [r3]
    1124:	ea000002 	b	1134 <free+0x15c>
    1128:	e51b3008 	ldr	r3, [fp, #-8]
    112c:	e51b200c 	ldr	r2, [fp, #-12]
    1130:	e5832000 	str	r2, [r3]
    1134:	e59f2014 	ldr	r2, [pc, #20]	@ 1150 <free+0x178>
    1138:	e51b3008 	ldr	r3, [fp, #-8]
    113c:	e5823000 	str	r3, [r2]
    1140:	e1a00000 	nop			@ (mov r0, r0)
    1144:	e28bd000 	add	sp, fp, #0
    1148:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
    114c:	e12fff1e 	bx	lr
    1150:	00001d10 	.word	0x00001d10

00001154 <morecore>:
    1154:	e92d4800 	push	{fp, lr}
    1158:	e28db004 	add	fp, sp, #4
    115c:	e24dd010 	sub	sp, sp, #16
    1160:	e50b0010 	str	r0, [fp, #-16]
    1164:	e51b3010 	ldr	r3, [fp, #-16]
    1168:	e3530a01 	cmp	r3, #4096	@ 0x1000
    116c:	2a000001 	bcs	1178 <morecore+0x24>
    1170:	e3a03a01 	mov	r3, #4096	@ 0x1000
    1174:	e50b3010 	str	r3, [fp, #-16]
    1178:	e51b3010 	ldr	r3, [fp, #-16]
    117c:	e1a03183 	lsl	r3, r3, #3
    1180:	e1a00003 	mov	r0, r3
    1184:	ebfffe6a 	bl	b34 <sbrk>
    1188:	e50b0008 	str	r0, [fp, #-8]
    118c:	e51b3008 	ldr	r3, [fp, #-8]
    1190:	e3730001 	cmn	r3, #1
    1194:	1a000001 	bne	11a0 <morecore+0x4c>
    1198:	e3a03000 	mov	r3, #0
    119c:	ea00000a 	b	11cc <morecore+0x78>
    11a0:	e51b3008 	ldr	r3, [fp, #-8]
    11a4:	e50b300c 	str	r3, [fp, #-12]
    11a8:	e51b300c 	ldr	r3, [fp, #-12]
    11ac:	e51b2010 	ldr	r2, [fp, #-16]
    11b0:	e5832004 	str	r2, [r3, #4]
    11b4:	e51b300c 	ldr	r3, [fp, #-12]
    11b8:	e2833008 	add	r3, r3, #8
    11bc:	e1a00003 	mov	r0, r3
    11c0:	ebffff84 	bl	fd8 <free>
    11c4:	e59f300c 	ldr	r3, [pc, #12]	@ 11d8 <morecore+0x84>
    11c8:	e5933000 	ldr	r3, [r3]
    11cc:	e1a00003 	mov	r0, r3
    11d0:	e24bd004 	sub	sp, fp, #4
    11d4:	e8bd8800 	pop	{fp, pc}
    11d8:	00001d10 	.word	0x00001d10

000011dc <malloc>:
    11dc:	e92d4800 	push	{fp, lr}
    11e0:	e28db004 	add	fp, sp, #4
    11e4:	e24dd018 	sub	sp, sp, #24
    11e8:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
    11ec:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
    11f0:	e2833007 	add	r3, r3, #7
    11f4:	e1a031a3 	lsr	r3, r3, #3
    11f8:	e2833001 	add	r3, r3, #1
    11fc:	e50b3010 	str	r3, [fp, #-16]
    1200:	e59f3134 	ldr	r3, [pc, #308]	@ 133c <malloc+0x160>
    1204:	e5933000 	ldr	r3, [r3]
    1208:	e50b300c 	str	r3, [fp, #-12]
    120c:	e51b300c 	ldr	r3, [fp, #-12]
    1210:	e3530000 	cmp	r3, #0
    1214:	1a00000b 	bne	1248 <malloc+0x6c>
    1218:	e59f3120 	ldr	r3, [pc, #288]	@ 1340 <malloc+0x164>
    121c:	e50b300c 	str	r3, [fp, #-12]
    1220:	e59f2114 	ldr	r2, [pc, #276]	@ 133c <malloc+0x160>
    1224:	e51b300c 	ldr	r3, [fp, #-12]
    1228:	e5823000 	str	r3, [r2]
    122c:	e59f3108 	ldr	r3, [pc, #264]	@ 133c <malloc+0x160>
    1230:	e5933000 	ldr	r3, [r3]
    1234:	e59f2104 	ldr	r2, [pc, #260]	@ 1340 <malloc+0x164>
    1238:	e5823000 	str	r3, [r2]
    123c:	e59f30fc 	ldr	r3, [pc, #252]	@ 1340 <malloc+0x164>
    1240:	e3a02000 	mov	r2, #0
    1244:	e5832004 	str	r2, [r3, #4]
    1248:	e51b300c 	ldr	r3, [fp, #-12]
    124c:	e5933000 	ldr	r3, [r3]
    1250:	e50b3008 	str	r3, [fp, #-8]
    1254:	e51b3008 	ldr	r3, [fp, #-8]
    1258:	e5933004 	ldr	r3, [r3, #4]
    125c:	e51b2010 	ldr	r2, [fp, #-16]
    1260:	e1520003 	cmp	r2, r3
    1264:	8a00001e 	bhi	12e4 <malloc+0x108>
    1268:	e51b3008 	ldr	r3, [fp, #-8]
    126c:	e5933004 	ldr	r3, [r3, #4]
    1270:	e51b2010 	ldr	r2, [fp, #-16]
    1274:	e1520003 	cmp	r2, r3
    1278:	1a000004 	bne	1290 <malloc+0xb4>
    127c:	e51b3008 	ldr	r3, [fp, #-8]
    1280:	e5932000 	ldr	r2, [r3]
    1284:	e51b300c 	ldr	r3, [fp, #-12]
    1288:	e5832000 	str	r2, [r3]
    128c:	ea00000e 	b	12cc <malloc+0xf0>
    1290:	e51b3008 	ldr	r3, [fp, #-8]
    1294:	e5932004 	ldr	r2, [r3, #4]
    1298:	e51b3010 	ldr	r3, [fp, #-16]
    129c:	e0422003 	sub	r2, r2, r3
    12a0:	e51b3008 	ldr	r3, [fp, #-8]
    12a4:	e5832004 	str	r2, [r3, #4]
    12a8:	e51b3008 	ldr	r3, [fp, #-8]
    12ac:	e5933004 	ldr	r3, [r3, #4]
    12b0:	e1a03183 	lsl	r3, r3, #3
    12b4:	e51b2008 	ldr	r2, [fp, #-8]
    12b8:	e0823003 	add	r3, r2, r3
    12bc:	e50b3008 	str	r3, [fp, #-8]
    12c0:	e51b3008 	ldr	r3, [fp, #-8]
    12c4:	e51b2010 	ldr	r2, [fp, #-16]
    12c8:	e5832004 	str	r2, [r3, #4]
    12cc:	e59f2068 	ldr	r2, [pc, #104]	@ 133c <malloc+0x160>
    12d0:	e51b300c 	ldr	r3, [fp, #-12]
    12d4:	e5823000 	str	r3, [r2]
    12d8:	e51b3008 	ldr	r3, [fp, #-8]
    12dc:	e2833008 	add	r3, r3, #8
    12e0:	ea000012 	b	1330 <malloc+0x154>
    12e4:	e59f3050 	ldr	r3, [pc, #80]	@ 133c <malloc+0x160>
    12e8:	e5933000 	ldr	r3, [r3]
    12ec:	e51b2008 	ldr	r2, [fp, #-8]
    12f0:	e1520003 	cmp	r2, r3
    12f4:	1a000007 	bne	1318 <malloc+0x13c>
    12f8:	e51b0010 	ldr	r0, [fp, #-16]
    12fc:	ebffff94 	bl	1154 <morecore>
    1300:	e50b0008 	str	r0, [fp, #-8]
    1304:	e51b3008 	ldr	r3, [fp, #-8]
    1308:	e3530000 	cmp	r3, #0
    130c:	1a000001 	bne	1318 <malloc+0x13c>
    1310:	e3a03000 	mov	r3, #0
    1314:	ea000005 	b	1330 <malloc+0x154>
    1318:	e51b3008 	ldr	r3, [fp, #-8]
    131c:	e50b300c 	str	r3, [fp, #-12]
    1320:	e51b3008 	ldr	r3, [fp, #-8]
    1324:	e5933000 	ldr	r3, [r3]
    1328:	e50b3008 	str	r3, [fp, #-8]
    132c:	eaffffc8 	b	1254 <malloc+0x78>
    1330:	e1a00003 	mov	r0, r3
    1334:	e24bd004 	sub	sp, fp, #4
    1338:	e8bd8800 	pop	{fp, pc}
    133c:	00001d10 	.word	0x00001d10
    1340:	00001d08 	.word	0x00001d08
    1344:	e3a0c0ff 	mov	ip, #255	@ 0xff
    1348:	e01c2ba0 	ands	r2, ip, r0, lsr #23
    134c:	101c3ba1 	andsne	r3, ip, r1, lsr #23
    1350:	1132000c 	teqne	r2, ip
    1354:	1133000c 	teqne	r3, ip
    1358:	0a00003e 	beq	1458 <malloc+0x27c>
    135c:	e0822003 	add	r2, r2, r3
    1360:	e020c001 	eor	ip, r0, r1
    1364:	e1b00480 	lsls	r0, r0, #9
    1368:	11b01481 	lslsne	r1, r1, #9
    136c:	0a000010 	beq	13b4 <malloc+0x1d8>
    1370:	e3a03302 	mov	r3, #134217728	@ 0x8000000
    1374:	e18302a0 	orr	r0, r3, r0, lsr #5
    1378:	e18312a1 	orr	r1, r3, r1, lsr #5
    137c:	e0813190 	umull	r3, r1, r0, r1
    1380:	e20c0102 	and	r0, ip, #-2147483648	@ 0x80000000
    1384:	e3510502 	cmp	r1, #8388608	@ 0x800000
    1388:	31a01081 	lslcc	r1, r1, #1
    138c:	31811fa3 	orrcc	r1, r1, r3, lsr #31
    1390:	31a03083 	lslcc	r3, r3, #1
    1394:	e1800001 	orr	r0, r0, r1
    1398:	e2c2207f 	sbc	r2, r2, #127	@ 0x7f
    139c:	e35200fd 	cmp	r2, #253	@ 0xfd
    13a0:	8a00000f 	bhi	13e4 <malloc+0x208>
    13a4:	e3530102 	cmp	r3, #-2147483648	@ 0x80000000
    13a8:	e0a00b82 	adc	r0, r0, r2, lsl #23
    13ac:	03c00001 	biceq	r0, r0, #1
    13b0:	e12fff1e 	bx	lr
    13b4:	e3300000 	teq	r0, #0
    13b8:	e20cc102 	and	ip, ip, #-2147483648	@ 0x80000000
    13bc:	01a01481 	lsleq	r1, r1, #9
    13c0:	e18c04a0 	orr	r0, ip, r0, lsr #9
    13c4:	e18004a1 	orr	r0, r0, r1, lsr #9
    13c8:	e252207f 	subs	r2, r2, #127	@ 0x7f
    13cc:	c27230ff 	rsbsgt	r3, r2, #255	@ 0xff
    13d0:	c1800b82 	orrgt	r0, r0, r2, lsl #23
    13d4:	c12fff1e 	bxgt	lr
    13d8:	e3800502 	orr	r0, r0, #8388608	@ 0x800000
    13dc:	e3a03000 	mov	r3, #0
    13e0:	e2522001 	subs	r2, r2, #1
    13e4:	ca000035 	bgt	14c0 <malloc+0x2e4>
    13e8:	e3720019 	cmn	r2, #25
    13ec:	d2000102 	andle	r0, r0, #-2147483648	@ 0x80000000
    13f0:	d12fff1e 	bxle	lr
    13f4:	e2622000 	rsb	r2, r2, #0
    13f8:	e1b01080 	lsls	r1, r0, #1
    13fc:	e1a01231 	lsr	r1, r1, r2
    1400:	e2622020 	rsb	r2, r2, #32
    1404:	e1a0c210 	lsl	ip, r0, r2
    1408:	e1b00061 	rrxs	r0, r1
    140c:	e2a00000 	adc	r0, r0, #0
    1410:	e193308c 	orrs	r3, r3, ip, lsl #1
    1414:	01c00fac 	biceq	r0, r0, ip, lsr #31
    1418:	e12fff1e 	bx	lr
    141c:	e3320000 	teq	r2, #0
    1420:	e200c102 	and	ip, r0, #-2147483648	@ 0x80000000
    1424:	01a00080 	lsleq	r0, r0, #1
    1428:	03100502 	tsteq	r0, #8388608	@ 0x800000
    142c:	02422001 	subeq	r2, r2, #1
    1430:	0afffffb 	beq	1424 <malloc+0x248>
    1434:	e180000c 	orr	r0, r0, ip
    1438:	e3330000 	teq	r3, #0
    143c:	e201c102 	and	ip, r1, #-2147483648	@ 0x80000000
    1440:	01a01081 	lsleq	r1, r1, #1
    1444:	03110502 	tsteq	r1, #8388608	@ 0x800000
    1448:	02433001 	subeq	r3, r3, #1
    144c:	0afffffb 	beq	1440 <malloc+0x264>
    1450:	e181100c 	orr	r1, r1, ip
    1454:	eaffffc0 	b	135c <malloc+0x180>
    1458:	e00c3ba1 	and	r3, ip, r1, lsr #23
    145c:	e132000c 	teq	r2, ip
    1460:	1133000c 	teqne	r3, ip
    1464:	0a000005 	beq	1480 <malloc+0x2a4>
    1468:	e3d0c102 	bics	ip, r0, #-2147483648	@ 0x80000000
    146c:	13d1c102 	bicsne	ip, r1, #-2147483648	@ 0x80000000
    1470:	1affffe9 	bne	141c <malloc+0x240>
    1474:	e0200001 	eor	r0, r0, r1
    1478:	e2000102 	and	r0, r0, #-2147483648	@ 0x80000000
    147c:	e12fff1e 	bx	lr
    1480:	e3300000 	teq	r0, #0
    1484:	13300102 	teqne	r0, #-2147483648	@ 0x80000000
    1488:	01a00001 	moveq	r0, r1
    148c:	13310000 	teqne	r1, #0
    1490:	13310102 	teqne	r1, #-2147483648	@ 0x80000000
    1494:	0a00000d 	beq	14d0 <malloc+0x2f4>
    1498:	e132000c 	teq	r2, ip
    149c:	1a000001 	bne	14a8 <malloc+0x2cc>
    14a0:	e1b02480 	lsls	r2, r0, #9
    14a4:	1a000009 	bne	14d0 <malloc+0x2f4>
    14a8:	e133000c 	teq	r3, ip
    14ac:	1a000002 	bne	14bc <malloc+0x2e0>
    14b0:	e1b03481 	lsls	r3, r1, #9
    14b4:	11a00001 	movne	r0, r1
    14b8:	1a000004 	bne	14d0 <malloc+0x2f4>
    14bc:	e0200001 	eor	r0, r0, r1
    14c0:	e2000102 	and	r0, r0, #-2147483648	@ 0x80000000
    14c4:	e380047f 	orr	r0, r0, #2130706432	@ 0x7f000000
    14c8:	e3800502 	orr	r0, r0, #8388608	@ 0x800000
    14cc:	e12fff1e 	bx	lr
    14d0:	e380047f 	orr	r0, r0, #2130706432	@ 0x7f000000
    14d4:	e3800503 	orr	r0, r0, #12582912	@ 0xc00000
    14d8:	e12fff1e 	bx	lr

000014dc <__udivsi3>:
    14dc:	e2512001 	subs	r2, r1, #1
    14e0:	012fff1e 	bxeq	lr
    14e4:	3a000036 	bcc	15c4 <__udivsi3+0xe8>
    14e8:	e1500001 	cmp	r0, r1
    14ec:	9a000022 	bls	157c <__udivsi3+0xa0>
    14f0:	e1110002 	tst	r1, r2
    14f4:	0a000023 	beq	1588 <__udivsi3+0xac>
    14f8:	e311020e 	tst	r1, #-536870912	@ 0xe0000000
    14fc:	01a01181 	lsleq	r1, r1, #3
    1500:	03a03008 	moveq	r3, #8
    1504:	13a03001 	movne	r3, #1
    1508:	e3510201 	cmp	r1, #268435456	@ 0x10000000
    150c:	31510000 	cmpcc	r1, r0
    1510:	31a01201 	lslcc	r1, r1, #4
    1514:	31a03203 	lslcc	r3, r3, #4
    1518:	3afffffa 	bcc	1508 <__udivsi3+0x2c>
    151c:	e3510102 	cmp	r1, #-2147483648	@ 0x80000000
    1520:	31510000 	cmpcc	r1, r0
    1524:	31a01081 	lslcc	r1, r1, #1
    1528:	31a03083 	lslcc	r3, r3, #1
    152c:	3afffffa 	bcc	151c <__udivsi3+0x40>
    1530:	e3a02000 	mov	r2, #0
    1534:	e1500001 	cmp	r0, r1
    1538:	20400001 	subcs	r0, r0, r1
    153c:	21822003 	orrcs	r2, r2, r3
    1540:	e15000a1 	cmp	r0, r1, lsr #1
    1544:	204000a1 	subcs	r0, r0, r1, lsr #1
    1548:	218220a3 	orrcs	r2, r2, r3, lsr #1
    154c:	e1500121 	cmp	r0, r1, lsr #2
    1550:	20400121 	subcs	r0, r0, r1, lsr #2
    1554:	21822123 	orrcs	r2, r2, r3, lsr #2
    1558:	e15001a1 	cmp	r0, r1, lsr #3
    155c:	204001a1 	subcs	r0, r0, r1, lsr #3
    1560:	218221a3 	orrcs	r2, r2, r3, lsr #3
    1564:	e3500000 	cmp	r0, #0
    1568:	11b03223 	lsrsne	r3, r3, #4
    156c:	11a01221 	lsrne	r1, r1, #4
    1570:	1affffef 	bne	1534 <__udivsi3+0x58>
    1574:	e1a00002 	mov	r0, r2
    1578:	e12fff1e 	bx	lr
    157c:	03a00001 	moveq	r0, #1
    1580:	13a00000 	movne	r0, #0
    1584:	e12fff1e 	bx	lr
    1588:	e3510801 	cmp	r1, #65536	@ 0x10000
    158c:	21a01821 	lsrcs	r1, r1, #16
    1590:	23a02010 	movcs	r2, #16
    1594:	33a02000 	movcc	r2, #0
    1598:	e3510c01 	cmp	r1, #256	@ 0x100
    159c:	21a01421 	lsrcs	r1, r1, #8
    15a0:	22822008 	addcs	r2, r2, #8
    15a4:	e3510010 	cmp	r1, #16
    15a8:	21a01221 	lsrcs	r1, r1, #4
    15ac:	22822004 	addcs	r2, r2, #4
    15b0:	e3510004 	cmp	r1, #4
    15b4:	82822003 	addhi	r2, r2, #3
    15b8:	908220a1 	addls	r2, r2, r1, lsr #1
    15bc:	e1a00230 	lsr	r0, r0, r2
    15c0:	e12fff1e 	bx	lr
    15c4:	e3500000 	cmp	r0, #0
    15c8:	13e00000 	mvnne	r0, #0
    15cc:	ea000007 	b	15f0 <__aeabi_idiv0>

000015d0 <__aeabi_uidivmod>:
    15d0:	e3510000 	cmp	r1, #0
    15d4:	0afffffa 	beq	15c4 <__udivsi3+0xe8>
    15d8:	e92d4003 	push	{r0, r1, lr}
    15dc:	ebffffbe 	bl	14dc <__udivsi3>
    15e0:	e8bd4006 	pop	{r1, r2, lr}
    15e4:	e0030092 	mul	r3, r2, r0
    15e8:	e0411003 	sub	r1, r1, r3
    15ec:	e12fff1e 	bx	lr

000015f0 <__aeabi_idiv0>:
    15f0:	e12fff1e 	bx	lr

000015f4 <__aeabi_frsub>:
    15f4:	e2200102 	eor	r0, r0, #-2147483648	@ 0x80000000
    15f8:	ea000000 	b	1600 <__addsf3>

000015fc <__aeabi_fsub>:
    15fc:	e2211102 	eor	r1, r1, #-2147483648	@ 0x80000000

00001600 <__addsf3>:
    1600:	e1b02080 	lsls	r2, r0, #1
    1604:	11b03081 	lslsne	r3, r1, #1
    1608:	11320003 	teqne	r2, r3
    160c:	11f0cc42 	mvnsne	ip, r2, asr #24
    1610:	11f0cc43 	mvnsne	ip, r3, asr #24
    1614:	0a000047 	beq	1738 <__addsf3+0x138>
    1618:	e1a02c22 	lsr	r2, r2, #24
    161c:	e0723c23 	rsbs	r3, r2, r3, lsr #24
    1620:	c0822003 	addgt	r2, r2, r3
    1624:	c0201001 	eorgt	r1, r0, r1
    1628:	c0210000 	eorgt	r0, r1, r0
    162c:	c0201001 	eorgt	r1, r0, r1
    1630:	b2633000 	rsblt	r3, r3, #0
    1634:	e3530019 	cmp	r3, #25
    1638:	812fff1e 	bxhi	lr
    163c:	e3100102 	tst	r0, #-2147483648	@ 0x80000000
    1640:	e3800502 	orr	r0, r0, #8388608	@ 0x800000
    1644:	e3c004ff 	bic	r0, r0, #-16777216	@ 0xff000000
    1648:	12600000 	rsbne	r0, r0, #0
    164c:	e3110102 	tst	r1, #-2147483648	@ 0x80000000
    1650:	e3811502 	orr	r1, r1, #8388608	@ 0x800000
    1654:	e3c114ff 	bic	r1, r1, #-16777216	@ 0xff000000
    1658:	12611000 	rsbne	r1, r1, #0
    165c:	e1320003 	teq	r2, r3
    1660:	0a00002e 	beq	1720 <__addsf3+0x120>
    1664:	e2422001 	sub	r2, r2, #1
    1668:	e0900351 	adds	r0, r0, r1, asr r3
    166c:	e2633020 	rsb	r3, r3, #32
    1670:	e1a01311 	lsl	r1, r1, r3
    1674:	e2003102 	and	r3, r0, #-2147483648	@ 0x80000000
    1678:	5a000001 	bpl	1684 <__addsf3+0x84>
    167c:	e2711000 	rsbs	r1, r1, #0
    1680:	e2e00000 	rsc	r0, r0, #0
    1684:	e3500502 	cmp	r0, #8388608	@ 0x800000
    1688:	3a00000b 	bcc	16bc <__addsf3+0xbc>
    168c:	e3500401 	cmp	r0, #16777216	@ 0x1000000
    1690:	3a000004 	bcc	16a8 <__addsf3+0xa8>
    1694:	e1b000a0 	lsrs	r0, r0, #1
    1698:	e1a01061 	rrx	r1, r1
    169c:	e2822001 	add	r2, r2, #1
    16a0:	e35200fe 	cmp	r2, #254	@ 0xfe
    16a4:	2a000038 	bcs	178c <__addsf3+0x18c>
    16a8:	e3510102 	cmp	r1, #-2147483648	@ 0x80000000
    16ac:	e0a00b82 	adc	r0, r0, r2, lsl #23
    16b0:	03c00001 	biceq	r0, r0, #1
    16b4:	e1800003 	orr	r0, r0, r3
    16b8:	e12fff1e 	bx	lr
    16bc:	e1b01081 	lsls	r1, r1, #1
    16c0:	e0a00000 	adc	r0, r0, r0
    16c4:	e2522001 	subs	r2, r2, #1
    16c8:	23500502 	cmpcs	r0, #8388608	@ 0x800000
    16cc:	2afffff5 	bcs	16a8 <__addsf3+0xa8>
    16d0:	e1b0c620 	lsrs	ip, r0, #12
    16d4:	01a00600 	lsleq	r0, r0, #12
    16d8:	0242200c 	subeq	r2, r2, #12
    16dc:	e31008ff 	tst	r0, #16711680	@ 0xff0000
    16e0:	01a00400 	lsleq	r0, r0, #8
    16e4:	02422008 	subeq	r2, r2, #8
    16e8:	e310060f 	tst	r0, #15728640	@ 0xf00000
    16ec:	01a00200 	lsleq	r0, r0, #4
    16f0:	02422004 	subeq	r2, r2, #4
    16f4:	e3100503 	tst	r0, #12582912	@ 0xc00000
    16f8:	01a00100 	lsleq	r0, r0, #2
    16fc:	02422002 	subeq	r2, r2, #2
    1700:	e3500502 	cmp	r0, #8388608	@ 0x800000
    1704:	31a00080 	lslcc	r0, r0, #1
    1708:	e2d22000 	sbcs	r2, r2, #0
    170c:	a0800b82 	addge	r0, r0, r2, lsl #23
    1710:	b2622000 	rsblt	r2, r2, #0
    1714:	a1800003 	orrge	r0, r0, r3
    1718:	b1830230 	orrlt	r0, r3, r0, lsr r2
    171c:	e12fff1e 	bx	lr
    1720:	e3320000 	teq	r2, #0
    1724:	e2211502 	eor	r1, r1, #8388608	@ 0x800000
    1728:	02200502 	eoreq	r0, r0, #8388608	@ 0x800000
    172c:	02822001 	addeq	r2, r2, #1
    1730:	12433001 	subne	r3, r3, #1
    1734:	eaffffca 	b	1664 <__addsf3+0x64>
    1738:	e1a03081 	lsl	r3, r1, #1
    173c:	e1f0cc42 	mvns	ip, r2, asr #24
    1740:	11f0cc43 	mvnsne	ip, r3, asr #24
    1744:	0a000013 	beq	1798 <__addsf3+0x198>
    1748:	e1320003 	teq	r2, r3
    174c:	0a000002 	beq	175c <__addsf3+0x15c>
    1750:	e3320000 	teq	r2, #0
    1754:	01a00001 	moveq	r0, r1
    1758:	e12fff1e 	bx	lr
    175c:	e1300001 	teq	r0, r1
    1760:	13a00000 	movne	r0, #0
    1764:	112fff1e 	bxne	lr
    1768:	e31204ff 	tst	r2, #-16777216	@ 0xff000000
    176c:	1a000002 	bne	177c <__addsf3+0x17c>
    1770:	e1b00080 	lsls	r0, r0, #1
    1774:	23800102 	orrcs	r0, r0, #-2147483648	@ 0x80000000
    1778:	e12fff1e 	bx	lr
    177c:	e2922402 	adds	r2, r2, #33554432	@ 0x2000000
    1780:	32800502 	addcc	r0, r0, #8388608	@ 0x800000
    1784:	312fff1e 	bxcc	lr
    1788:	e2003102 	and	r3, r0, #-2147483648	@ 0x80000000
    178c:	e383047f 	orr	r0, r3, #2130706432	@ 0x7f000000
    1790:	e3800502 	orr	r0, r0, #8388608	@ 0x800000
    1794:	e12fff1e 	bx	lr
    1798:	e1f02c42 	mvns	r2, r2, asr #24
    179c:	11a00001 	movne	r0, r1
    17a0:	01f03c43 	mvnseq	r3, r3, asr #24
    17a4:	11a01000 	movne	r1, r0
    17a8:	e1b02480 	lsls	r2, r0, #9
    17ac:	01b03481 	lslseq	r3, r1, #9
    17b0:	01300001 	teqeq	r0, r1
    17b4:	13800501 	orrne	r0, r0, #4194304	@ 0x400000
    17b8:	e12fff1e 	bx	lr

000017bc <__aeabi_ui2f>:
    17bc:	e3a03000 	mov	r3, #0
    17c0:	ea000001 	b	17cc <__aeabi_i2f+0x8>

000017c4 <__aeabi_i2f>:
    17c4:	e2103102 	ands	r3, r0, #-2147483648	@ 0x80000000
    17c8:	42600000 	rsbmi	r0, r0, #0
    17cc:	e1b0c000 	movs	ip, r0
    17d0:	012fff1e 	bxeq	lr
    17d4:	e383344b 	orr	r3, r3, #1258291200	@ 0x4b000000
    17d8:	e1a01000 	mov	r1, r0
    17dc:	e3a00000 	mov	r0, #0
    17e0:	ea00000f 	b	1824 <__aeabi_l2f+0x30>

000017e4 <__aeabi_ul2f>:
    17e4:	e1902001 	orrs	r2, r0, r1
    17e8:	012fff1e 	bxeq	lr
    17ec:	e3a03000 	mov	r3, #0
    17f0:	ea000005 	b	180c <__aeabi_l2f+0x18>

000017f4 <__aeabi_l2f>:
    17f4:	e1902001 	orrs	r2, r0, r1
    17f8:	012fff1e 	bxeq	lr
    17fc:	e2113102 	ands	r3, r1, #-2147483648	@ 0x80000000
    1800:	5a000001 	bpl	180c <__aeabi_l2f+0x18>
    1804:	e2700000 	rsbs	r0, r0, #0
    1808:	e2e11000 	rsc	r1, r1, #0
    180c:	e1b0c001 	movs	ip, r1
    1810:	01a0c000 	moveq	ip, r0
    1814:	01a01000 	moveq	r1, r0
    1818:	03a00000 	moveq	r0, #0
    181c:	e383345b 	orr	r3, r3, #1526726656	@ 0x5b000000
    1820:	02433201 	subeq	r3, r3, #268435456	@ 0x10000000
    1824:	e2433502 	sub	r3, r3, #8388608	@ 0x800000
    1828:	e3a02017 	mov	r2, #23
    182c:	e35c0801 	cmp	ip, #65536	@ 0x10000
    1830:	21a0c82c 	lsrcs	ip, ip, #16
    1834:	22422010 	subcs	r2, r2, #16
    1838:	e35c0c01 	cmp	ip, #256	@ 0x100
    183c:	21a0c42c 	lsrcs	ip, ip, #8
    1840:	22422008 	subcs	r2, r2, #8
    1844:	e35c0010 	cmp	ip, #16
    1848:	21a0c22c 	lsrcs	ip, ip, #4
    184c:	22422004 	subcs	r2, r2, #4
    1850:	e35c0004 	cmp	ip, #4
    1854:	22422002 	subcs	r2, r2, #2
    1858:	304220ac 	subcc	r2, r2, ip, lsr #1
    185c:	e05221ac 	subs	r2, r2, ip, lsr #3
    1860:	e0433b82 	sub	r3, r3, r2, lsl #23
    1864:	ba000006 	blt	1884 <__aeabi_l2f+0x90>
    1868:	e0833211 	add	r3, r3, r1, lsl r2
    186c:	e1a0c210 	lsl	ip, r0, r2
    1870:	e2622020 	rsb	r2, r2, #32
    1874:	e35c0102 	cmp	ip, #-2147483648	@ 0x80000000
    1878:	e0a30230 	adc	r0, r3, r0, lsr r2
    187c:	03c00001 	biceq	r0, r0, #1
    1880:	e12fff1e 	bx	lr
    1884:	e2822020 	add	r2, r2, #32
    1888:	e1a0c211 	lsl	ip, r1, r2
    188c:	e2622020 	rsb	r2, r2, #32
    1890:	e190008c 	orrs	r0, r0, ip, lsl #1
    1894:	e0a30231 	adc	r0, r3, r1, lsr r2
    1898:	01c00fac 	biceq	r0, r0, ip, lsr #31
    189c:	e12fff1e 	bx	lr

000018a0 <__aeabi_fmul>:
    18a0:	e3a0c0ff 	mov	ip, #255	@ 0xff
    18a4:	e01c2ba0 	ands	r2, ip, r0, lsr #23
    18a8:	101c3ba1 	andsne	r3, ip, r1, lsr #23
    18ac:	1132000c 	teqne	r2, ip
    18b0:	1133000c 	teqne	r3, ip
    18b4:	0a00003e 	beq	19b4 <__aeabi_fmul+0x114>
    18b8:	e0822003 	add	r2, r2, r3
    18bc:	e020c001 	eor	ip, r0, r1
    18c0:	e1b00480 	lsls	r0, r0, #9
    18c4:	11b01481 	lslsne	r1, r1, #9
    18c8:	0a000010 	beq	1910 <__aeabi_fmul+0x70>
    18cc:	e3a03302 	mov	r3, #134217728	@ 0x8000000
    18d0:	e18302a0 	orr	r0, r3, r0, lsr #5
    18d4:	e18312a1 	orr	r1, r3, r1, lsr #5
    18d8:	e0813190 	umull	r3, r1, r0, r1
    18dc:	e20c0102 	and	r0, ip, #-2147483648	@ 0x80000000
    18e0:	e3510502 	cmp	r1, #8388608	@ 0x800000
    18e4:	31a01081 	lslcc	r1, r1, #1
    18e8:	31811fa3 	orrcc	r1, r1, r3, lsr #31
    18ec:	31a03083 	lslcc	r3, r3, #1
    18f0:	e1800001 	orr	r0, r0, r1
    18f4:	e2c2207f 	sbc	r2, r2, #127	@ 0x7f
    18f8:	e35200fd 	cmp	r2, #253	@ 0xfd
    18fc:	8a00000f 	bhi	1940 <__aeabi_fmul+0xa0>
    1900:	e3530102 	cmp	r3, #-2147483648	@ 0x80000000
    1904:	e0a00b82 	adc	r0, r0, r2, lsl #23
    1908:	03c00001 	biceq	r0, r0, #1
    190c:	e12fff1e 	bx	lr
    1910:	e3300000 	teq	r0, #0
    1914:	e20cc102 	and	ip, ip, #-2147483648	@ 0x80000000
    1918:	01a01481 	lsleq	r1, r1, #9
    191c:	e18c04a0 	orr	r0, ip, r0, lsr #9
    1920:	e18004a1 	orr	r0, r0, r1, lsr #9
    1924:	e252207f 	subs	r2, r2, #127	@ 0x7f
    1928:	c27230ff 	rsbsgt	r3, r2, #255	@ 0xff
    192c:	c1800b82 	orrgt	r0, r0, r2, lsl #23
    1930:	c12fff1e 	bxgt	lr
    1934:	e3800502 	orr	r0, r0, #8388608	@ 0x800000
    1938:	e3a03000 	mov	r3, #0
    193c:	e2522001 	subs	r2, r2, #1
    1940:	ca000035 	bgt	1a1c <__aeabi_fmul+0x17c>
    1944:	e3720019 	cmn	r2, #25
    1948:	d2000102 	andle	r0, r0, #-2147483648	@ 0x80000000
    194c:	d12fff1e 	bxle	lr
    1950:	e2622000 	rsb	r2, r2, #0
    1954:	e1b01080 	lsls	r1, r0, #1
    1958:	e1a01231 	lsr	r1, r1, r2
    195c:	e2622020 	rsb	r2, r2, #32
    1960:	e1a0c210 	lsl	ip, r0, r2
    1964:	e1b00061 	rrxs	r0, r1
    1968:	e2a00000 	adc	r0, r0, #0
    196c:	e193308c 	orrs	r3, r3, ip, lsl #1
    1970:	01c00fac 	biceq	r0, r0, ip, lsr #31
    1974:	e12fff1e 	bx	lr
    1978:	e3320000 	teq	r2, #0
    197c:	e200c102 	and	ip, r0, #-2147483648	@ 0x80000000
    1980:	01a00080 	lsleq	r0, r0, #1
    1984:	03100502 	tsteq	r0, #8388608	@ 0x800000
    1988:	02422001 	subeq	r2, r2, #1
    198c:	0afffffb 	beq	1980 <__aeabi_fmul+0xe0>
    1990:	e180000c 	orr	r0, r0, ip
    1994:	e3330000 	teq	r3, #0
    1998:	e201c102 	and	ip, r1, #-2147483648	@ 0x80000000
    199c:	01a01081 	lsleq	r1, r1, #1
    19a0:	03110502 	tsteq	r1, #8388608	@ 0x800000
    19a4:	02433001 	subeq	r3, r3, #1
    19a8:	0afffffb 	beq	199c <__aeabi_fmul+0xfc>
    19ac:	e181100c 	orr	r1, r1, ip
    19b0:	eaffffc0 	b	18b8 <__aeabi_fmul+0x18>
    19b4:	e00c3ba1 	and	r3, ip, r1, lsr #23
    19b8:	e132000c 	teq	r2, ip
    19bc:	1133000c 	teqne	r3, ip
    19c0:	0a000005 	beq	19dc <__aeabi_fmul+0x13c>
    19c4:	e3d0c102 	bics	ip, r0, #-2147483648	@ 0x80000000
    19c8:	13d1c102 	bicsne	ip, r1, #-2147483648	@ 0x80000000
    19cc:	1affffe9 	bne	1978 <__aeabi_fmul+0xd8>
    19d0:	e0200001 	eor	r0, r0, r1
    19d4:	e2000102 	and	r0, r0, #-2147483648	@ 0x80000000
    19d8:	e12fff1e 	bx	lr
    19dc:	e3300000 	teq	r0, #0
    19e0:	13300102 	teqne	r0, #-2147483648	@ 0x80000000
    19e4:	01a00001 	moveq	r0, r1
    19e8:	13310000 	teqne	r1, #0
    19ec:	13310102 	teqne	r1, #-2147483648	@ 0x80000000
    19f0:	0a00000d 	beq	1a2c <__aeabi_fmul+0x18c>
    19f4:	e132000c 	teq	r2, ip
    19f8:	1a000001 	bne	1a04 <__aeabi_fmul+0x164>
    19fc:	e1b02480 	lsls	r2, r0, #9
    1a00:	1a000009 	bne	1a2c <__aeabi_fmul+0x18c>
    1a04:	e133000c 	teq	r3, ip
    1a08:	1a000002 	bne	1a18 <__aeabi_fmul+0x178>
    1a0c:	e1b03481 	lsls	r3, r1, #9
    1a10:	11a00001 	movne	r0, r1
    1a14:	1a000004 	bne	1a2c <__aeabi_fmul+0x18c>
    1a18:	e0200001 	eor	r0, r0, r1
    1a1c:	e2000102 	and	r0, r0, #-2147483648	@ 0x80000000
    1a20:	e380047f 	orr	r0, r0, #2130706432	@ 0x7f000000
    1a24:	e3800502 	orr	r0, r0, #8388608	@ 0x800000
    1a28:	e12fff1e 	bx	lr
    1a2c:	e380047f 	orr	r0, r0, #2130706432	@ 0x7f000000
    1a30:	e3800503 	orr	r0, r0, #12582912	@ 0xc00000
    1a34:	e12fff1e 	bx	lr

00001a38 <__aeabi_fdiv>:
    1a38:	e3a0c0ff 	mov	ip, #255	@ 0xff
    1a3c:	e01c2ba0 	ands	r2, ip, r0, lsr #23
    1a40:	101c3ba1 	andsne	r3, ip, r1, lsr #23
    1a44:	1132000c 	teqne	r2, ip
    1a48:	1133000c 	teqne	r3, ip
    1a4c:	0a00003a 	beq	1b3c <__aeabi_fdiv+0x104>
    1a50:	e0422003 	sub	r2, r2, r3
    1a54:	e020c001 	eor	ip, r0, r1
    1a58:	e1b01481 	lsls	r1, r1, #9
    1a5c:	e1a00480 	lsl	r0, r0, #9
    1a60:	0a00001c 	beq	1ad8 <__aeabi_fdiv+0xa0>
    1a64:	e3a03201 	mov	r3, #268435456	@ 0x10000000
    1a68:	e1831221 	orr	r1, r3, r1, lsr #4
    1a6c:	e1833220 	orr	r3, r3, r0, lsr #4
    1a70:	e20c0102 	and	r0, ip, #-2147483648	@ 0x80000000
    1a74:	e1530001 	cmp	r3, r1
    1a78:	31a03083 	lslcc	r3, r3, #1
    1a7c:	e2a2207d 	adc	r2, r2, #125	@ 0x7d
    1a80:	e3a0c502 	mov	ip, #8388608	@ 0x800000
    1a84:	e1530001 	cmp	r3, r1
    1a88:	20433001 	subcs	r3, r3, r1
    1a8c:	2180000c 	orrcs	r0, r0, ip
    1a90:	e15300a1 	cmp	r3, r1, lsr #1
    1a94:	204330a1 	subcs	r3, r3, r1, lsr #1
    1a98:	218000ac 	orrcs	r0, r0, ip, lsr #1
    1a9c:	e1530121 	cmp	r3, r1, lsr #2
    1aa0:	20433121 	subcs	r3, r3, r1, lsr #2
    1aa4:	2180012c 	orrcs	r0, r0, ip, lsr #2
    1aa8:	e15301a1 	cmp	r3, r1, lsr #3
    1aac:	204331a1 	subcs	r3, r3, r1, lsr #3
    1ab0:	218001ac 	orrcs	r0, r0, ip, lsr #3
    1ab4:	e1b03203 	lsls	r3, r3, #4
    1ab8:	11b0c22c 	lsrsne	ip, ip, #4
    1abc:	1afffff0 	bne	1a84 <__aeabi_fdiv+0x4c>
    1ac0:	e35200fd 	cmp	r2, #253	@ 0xfd
    1ac4:	8affff9d 	bhi	1940 <__aeabi_fmul+0xa0>
    1ac8:	e1530001 	cmp	r3, r1
    1acc:	e0a00b82 	adc	r0, r0, r2, lsl #23
    1ad0:	03c00001 	biceq	r0, r0, #1
    1ad4:	e12fff1e 	bx	lr
    1ad8:	e20cc102 	and	ip, ip, #-2147483648	@ 0x80000000
    1adc:	e18c04a0 	orr	r0, ip, r0, lsr #9
    1ae0:	e292207f 	adds	r2, r2, #127	@ 0x7f
    1ae4:	c27230ff 	rsbsgt	r3, r2, #255	@ 0xff
    1ae8:	c1800b82 	orrgt	r0, r0, r2, lsl #23
    1aec:	c12fff1e 	bxgt	lr
    1af0:	e3800502 	orr	r0, r0, #8388608	@ 0x800000
    1af4:	e3a03000 	mov	r3, #0
    1af8:	e2522001 	subs	r2, r2, #1
    1afc:	eaffff8f 	b	1940 <__aeabi_fmul+0xa0>
    1b00:	e3320000 	teq	r2, #0
    1b04:	e200c102 	and	ip, r0, #-2147483648	@ 0x80000000
    1b08:	01a00080 	lsleq	r0, r0, #1
    1b0c:	03100502 	tsteq	r0, #8388608	@ 0x800000
    1b10:	02422001 	subeq	r2, r2, #1
    1b14:	0afffffb 	beq	1b08 <__aeabi_fdiv+0xd0>
    1b18:	e180000c 	orr	r0, r0, ip
    1b1c:	e3330000 	teq	r3, #0
    1b20:	e201c102 	and	ip, r1, #-2147483648	@ 0x80000000
    1b24:	01a01081 	lsleq	r1, r1, #1
    1b28:	03110502 	tsteq	r1, #8388608	@ 0x800000
    1b2c:	02433001 	subeq	r3, r3, #1
    1b30:	0afffffb 	beq	1b24 <__aeabi_fdiv+0xec>
    1b34:	e181100c 	orr	r1, r1, ip
    1b38:	eaffffc4 	b	1a50 <__aeabi_fdiv+0x18>
    1b3c:	e00c3ba1 	and	r3, ip, r1, lsr #23
    1b40:	e132000c 	teq	r2, ip
    1b44:	1a000005 	bne	1b60 <__aeabi_fdiv+0x128>
    1b48:	e1b02480 	lsls	r2, r0, #9
    1b4c:	1affffb6 	bne	1a2c <__aeabi_fmul+0x18c>
    1b50:	e133000c 	teq	r3, ip
    1b54:	1affffaf 	bne	1a18 <__aeabi_fmul+0x178>
    1b58:	e1a00001 	mov	r0, r1
    1b5c:	eaffffb2 	b	1a2c <__aeabi_fmul+0x18c>
    1b60:	e133000c 	teq	r3, ip
    1b64:	1a000003 	bne	1b78 <__aeabi_fdiv+0x140>
    1b68:	e1b03481 	lsls	r3, r1, #9
    1b6c:	0affff97 	beq	19d0 <__aeabi_fmul+0x130>
    1b70:	e1a00001 	mov	r0, r1
    1b74:	eaffffac 	b	1a2c <__aeabi_fmul+0x18c>
    1b78:	e3d0c102 	bics	ip, r0, #-2147483648	@ 0x80000000
    1b7c:	13d1c102 	bicsne	ip, r1, #-2147483648	@ 0x80000000
    1b80:	1affffde 	bne	1b00 <__aeabi_fdiv+0xc8>
    1b84:	e3d02102 	bics	r2, r0, #-2147483648	@ 0x80000000
    1b88:	1affffa2 	bne	1a18 <__aeabi_fmul+0x178>
    1b8c:	e3d13102 	bics	r3, r1, #-2147483648	@ 0x80000000
    1b90:	1affff8e 	bne	19d0 <__aeabi_fmul+0x130>
    1b94:	eaffffa4 	b	1a2c <__aeabi_fmul+0x18c>

00001b98 <__aeabi_f2iz>:
    1b98:	e1a02080 	lsl	r2, r0, #1
    1b9c:	e352047f 	cmp	r2, #2130706432	@ 0x7f000000
    1ba0:	3a000008 	bcc	1bc8 <__aeabi_f2iz+0x30>
    1ba4:	e3a0309e 	mov	r3, #158	@ 0x9e
    1ba8:	e0532c22 	subs	r2, r3, r2, lsr #24
    1bac:	9a000007 	bls	1bd0 <__aeabi_f2iz+0x38>
    1bb0:	e1a03400 	lsl	r3, r0, #8
    1bb4:	e3833102 	orr	r3, r3, #-2147483648	@ 0x80000000
    1bb8:	e3100102 	tst	r0, #-2147483648	@ 0x80000000
    1bbc:	e1a00233 	lsr	r0, r3, r2
    1bc0:	12600000 	rsbne	r0, r0, #0
    1bc4:	e12fff1e 	bx	lr
    1bc8:	e3a00000 	mov	r0, #0
    1bcc:	e12fff1e 	bx	lr
    1bd0:	e3720061 	cmn	r2, #97	@ 0x61
    1bd4:	1a000001 	bne	1be0 <__aeabi_f2iz+0x48>
    1bd8:	e1b02480 	lsls	r2, r0, #9
    1bdc:	1a000002 	bne	1bec <__aeabi_f2iz+0x54>
    1be0:	e2100102 	ands	r0, r0, #-2147483648	@ 0x80000000
    1be4:	03e00102 	mvneq	r0, #-2147483648	@ 0x80000000
    1be8:	e12fff1e 	bx	lr
    1bec:	e3a00000 	mov	r0, #0
    1bf0:	e12fff1e 	bx	lr
