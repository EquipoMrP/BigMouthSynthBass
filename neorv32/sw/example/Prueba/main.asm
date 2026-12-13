
main.elf:     formato del fichero elf32-littleriscv


Desensamblado de la sección .text:

00000000 <_start>:
   0:	00000037          	lui	zero,0x0

00000004 <__crt0_pointer_init>:
   4:	80002117          	auipc	sp,0x80002
   8:	ff810113          	addi	sp,sp,-8 # 80001ffc <__ctr0_io_space_begin+0x800021fc>
   c:	80000197          	auipc	gp,0x80000
  10:	7f418193          	addi	gp,gp,2036 # 80000800 <__ctr0_io_space_begin+0x80000a00>

00000014 <__crt0_cpu_csr_init>:
  14:	00000517          	auipc	a0,0x0
  18:	12050513          	addi	a0,a0,288 # 134 <__crt0_dummy_trap_handler>
  1c:	30551073          	csrw	mtvec,a0
  20:	34151073          	csrw	mepc,a0
  24:	30001073          	csrw	mstatus,zero
  28:	30401073          	csrw	mie,zero
  2c:	30601073          	csrw	mcounteren,zero
  30:	ffa00593          	li	a1,-6
  34:	32059073          	csrw	mcountinhibit,a1
  38:	b0001073          	csrw	mcycle,zero
  3c:	b8001073          	csrw	mcycleh,zero
  40:	b0201073          	csrw	minstret,zero
  44:	b8201073          	csrw	minstreth,zero

00000048 <__crt0_reg_file_clear>:
  48:	00000093          	li	ra,0
  4c:	00000213          	li	tp,0
  50:	00000293          	li	t0,0
  54:	00000313          	li	t1,0
  58:	00000393          	li	t2,0
  5c:	00000713          	li	a4,0
  60:	00000793          	li	a5,0
  64:	00000813          	li	a6,0
  68:	00000893          	li	a7,0
  6c:	00000913          	li	s2,0
  70:	00000993          	li	s3,0
  74:	00000a13          	li	s4,0
  78:	00000a93          	li	s5,0
  7c:	00000b13          	li	s6,0
  80:	00000b93          	li	s7,0
  84:	00000c13          	li	s8,0
  88:	00000c93          	li	s9,0
  8c:	00000d13          	li	s10,0
  90:	00000d93          	li	s11,0
  94:	00000e13          	li	t3,0
  98:	00000e93          	li	t4,0
  9c:	00000f13          	li	t5,0
  a0:	00000f93          	li	t6,0

000000a4 <__crt0_reset_io>:
  a4:	00000417          	auipc	s0,0x0
  a8:	d5c40413          	addi	s0,s0,-676 # fffffe00 <__ctr0_io_space_begin+0x0>
  ac:	00000497          	auipc	s1,0x0
  b0:	f5448493          	addi	s1,s1,-172 # 0 <_start>

000000b4 <__crt0_reset_io_loop>:
  b4:	00042023          	sw	zero,0(s0)
  b8:	00440413          	addi	s0,s0,4
  bc:	fe941ce3          	bne	s0,s1,b4 <__crt0_reset_io_loop>

000000c0 <__crt0_clear_bss>:
  c0:	80000597          	auipc	a1,0x80000
  c4:	f4058593          	addi	a1,a1,-192 # 80000000 <__ctr0_io_space_begin+0x80000200>
  c8:	87418613          	addi	a2,gp,-1932 # 80000074 <__BSS_END__>

000000cc <__crt0_clear_bss_loop>:
  cc:	00c5d863          	bge	a1,a2,dc <__crt0_clear_bss_loop_end>
  d0:	00058023          	sb	zero,0(a1)
  d4:	00158593          	addi	a1,a1,1
  d8:	ff5ff06f          	j	cc <__crt0_clear_bss_loop>

000000dc <__crt0_clear_bss_loop_end>:
  dc:	00001597          	auipc	a1,0x1
  e0:	e3458593          	addi	a1,a1,-460 # f10 <__crt0_copy_data_src_begin>
  e4:	80000617          	auipc	a2,0x80000
  e8:	f1c60613          	addi	a2,a2,-228 # 80000000 <__ctr0_io_space_begin+0x80000200>
  ec:	80000697          	auipc	a3,0x80000
  f0:	f1468693          	addi	a3,a3,-236 # 80000000 <__ctr0_io_space_begin+0x80000200>

000000f4 <__crt0_copy_data_loop>:
  f4:	00d65c63          	bge	a2,a3,10c <__crt0_copy_data_loop_end>
  f8:	00058703          	lb	a4,0(a1)
  fc:	00e60023          	sb	a4,0(a2)
 100:	00158593          	addi	a1,a1,1
 104:	00160613          	addi	a2,a2,1
 108:	fedff06f          	j	f4 <__crt0_copy_data_loop>

0000010c <__crt0_copy_data_loop_end>:
 10c:	00000513          	li	a0,0
 110:	00000593          	li	a1,0
 114:	06c000ef          	jal	ra,180 <main>

00000118 <__crt0_main_aftermath>:
 118:	34051073          	csrw	mscratch,a0
 11c:	00000093          	li	ra,0
 120:	00008463          	beqz	ra,128 <__crt0_main_aftermath_end>
 124:	000080e7          	jalr	ra

00000128 <__crt0_main_aftermath_end>:
 128:	30047073          	csrci	mstatus,8

0000012c <__crt0_main_aftermath_end_loop>:
 12c:	10500073          	wfi
 130:	ffdff06f          	j	12c <__crt0_main_aftermath_end_loop>

00000134 <__crt0_dummy_trap_handler>:
 134:	ff810113          	addi	sp,sp,-8
 138:	00812023          	sw	s0,0(sp)
 13c:	00912223          	sw	s1,4(sp)
 140:	34202473          	csrr	s0,mcause
 144:	02044663          	bltz	s0,170 <__crt0_dummy_trap_handler_irq>
 148:	34102473          	csrr	s0,mepc

0000014c <__crt0_dummy_trap_handler_exc_c_check>:
 14c:	00041483          	lh	s1,0(s0)
 150:	0034f493          	andi	s1,s1,3
 154:	00240413          	addi	s0,s0,2
 158:	34141073          	csrw	mepc,s0
 15c:	00300413          	li	s0,3
 160:	00941863          	bne	s0,s1,170 <__crt0_dummy_trap_handler_irq>

00000164 <__crt0_dummy_trap_handler_exc_uncrompressed>:
 164:	34102473          	csrr	s0,mepc
 168:	00240413          	addi	s0,s0,2
 16c:	34141073          	csrw	mepc,s0

00000170 <__crt0_dummy_trap_handler_irq>:
 170:	00012403          	lw	s0,0(sp)
 174:	00412483          	lw	s1,4(sp)
 178:	00810113          	addi	sp,sp,8
 17c:	30200073          	mret

00000180 <main>:
 180:	00005537          	lui	a0,0x5
 184:	ff010113          	addi	sp,sp,-16
 188:	00000613          	li	a2,0
 18c:	00000593          	li	a1,0
 190:	b0050513          	addi	a0,a0,-1280 # 4b00 <__crt0_copy_data_src_begin+0x3bf0>
 194:	00112623          	sw	ra,12(sp)
 198:	015000ef          	jal	ra,9ac <neorv32_uart0_setup>
 19c:	7b8000ef          	jal	ra,954 <neorv32_rte_setup>
 1a0:	00001537          	lui	a0,0x1
 1a4:	c4850513          	addi	a0,a0,-952 # c48 <__etext+0x1c>
 1a8:	0c9000ef          	jal	ra,a70 <neorv32_uart0_print>
 1ac:	060000ef          	jal	ra,20c <moverservo_p>

000001b0 <escribir_angulo>:
 1b0:	ff010113          	addi	sp,sp,-16
 1b4:	00812423          	sw	s0,8(sp)
 1b8:	00912223          	sw	s1,4(sp)
 1bc:	01212023          	sw	s2,0(sp)
 1c0:	00112623          	sw	ra,12(sp)
 1c4:	00050493          	mv	s1,a0
 1c8:	00000413          	li	s0,0
 1cc:	00800913          	li	s2,8
 1d0:	0084d7b3          	srl	a5,s1,s0
 1d4:	0017f793          	andi	a5,a5,1
 1d8:	00940513          	addi	a0,s0,9
 1dc:	02078463          	beqz	a5,204 <escribir_angulo+0x54>
 1e0:	21c000ef          	jal	ra,3fc <neorv32_gpio_pin_set>
 1e4:	00140413          	addi	s0,s0,1
 1e8:	ff2414e3          	bne	s0,s2,1d0 <escribir_angulo+0x20>
 1ec:	00c12083          	lw	ra,12(sp)
 1f0:	00812403          	lw	s0,8(sp)
 1f4:	00412483          	lw	s1,4(sp)
 1f8:	00012903          	lw	s2,0(sp)
 1fc:	01010113          	addi	sp,sp,16
 200:	00008067          	ret
 204:	228000ef          	jal	ra,42c <neorv32_gpio_pin_clr>
 208:	fddff06f          	j	1e4 <escribir_angulo+0x34>

0000020c <moverservo_p>:
 20c:	fc010113          	addi	sp,sp,-64
 210:	05a00513          	li	a0,90
 214:	02812c23          	sw	s0,56(sp)
 218:	03412423          	sw	s4,40(sp)
 21c:	03512223          	sw	s5,36(sp)
 220:	03612023          	sw	s6,32(sp)
 224:	01712e23          	sw	s7,28(sp)
 228:	01812c23          	sw	s8,24(sp)
 22c:	01912a23          	sw	s9,20(sp)
 230:	01a12823          	sw	s10,16(sp)
 234:	01b12623          	sw	s11,12(sp)
 238:	02112e23          	sw	ra,60(sp)
 23c:	02912a23          	sw	s1,52(sp)
 240:	03212823          	sw	s2,48(sp)
 244:	03312623          	sw	s3,44(sp)
 248:	00000d93          	li	s11,0
 24c:	f65ff0ef          	jal	ra,1b0 <escribir_angulo>
 250:	00000a93          	li	s5,0
 254:	00000a13          	li	s4,0
 258:	05a00413          	li	s0,90
 25c:	00a00b13          	li	s6,10
 260:	00001bb7          	lui	s7,0x1
 264:	0b400c13          	li	s8,180
 268:	00001cb7          	lui	s9,0x1
 26c:	00001d37          	lui	s10,0x1
 270:	00400513          	li	a0,4
 274:	1ec000ef          	jal	ra,460 <neorv32_gpio_pin_get>
 278:	00050493          	mv	s1,a0
 27c:	00500513          	li	a0,5
 280:	1e0000ef          	jal	ra,460 <neorv32_gpio_pin_get>
 284:	00050913          	mv	s2,a0
 288:	00600513          	li	a0,6
 28c:	1d4000ef          	jal	ra,460 <neorv32_gpio_pin_get>
 290:	00050993          	mv	s3,a0
 294:	02050a63          	beqz	a0,2c8 <moverservo_p+0xbc>
 298:	020d9863          	bnez	s11,2c8 <moverservo_p+0xbc>
 29c:	05a00513          	li	a0,90
 2a0:	f11ff0ef          	jal	ra,1b0 <escribir_angulo>
 2a4:	c2cd0513          	addi	a0,s10,-980 # c2c <__etext>
 2a8:	7c8000ef          	jal	ra,a70 <neorv32_uart0_print>
 2ac:	05a00413          	li	s0,90
 2b0:	01400513          	li	a0,20
 2b4:	08c000ef          	jal	ra,340 <neorv32_cpu_delay_ms>
 2b8:	00098d93          	mv	s11,s3
 2bc:	00090a93          	mv	s5,s2
 2c0:	00048a13          	mv	s4,s1
 2c4:	fadff06f          	j	270 <moverservo_p+0x64>
 2c8:	02048463          	beqz	s1,2f0 <moverservo_p+0xe4>
 2cc:	020a1263          	bnez	s4,2f0 <moverservo_p+0xe4>
 2d0:	00a40413          	addi	s0,s0,10
 2d4:	008c7463          	bgeu	s8,s0,2dc <moverservo_p+0xd0>
 2d8:	0b400413          	li	s0,180
 2dc:	00040513          	mv	a0,s0
 2e0:	ed1ff0ef          	jal	ra,1b0 <escribir_angulo>
 2e4:	c38c8513          	addi	a0,s9,-968 # c38 <__etext+0xc>
 2e8:	788000ef          	jal	ra,a70 <neorv32_uart0_print>
 2ec:	fc5ff06f          	j	2b0 <moverservo_p+0xa4>
 2f0:	fc0900e3          	beqz	s2,2b0 <moverservo_p+0xa4>
 2f4:	fa0a9ee3          	bnez	s5,2b0 <moverservo_p+0xa4>
 2f8:	01647463          	bgeu	s0,s6,300 <moverservo_p+0xf4>
 2fc:	00a00413          	li	s0,10
 300:	ff640413          	addi	s0,s0,-10
 304:	00040513          	mv	a0,s0
 308:	ea9ff0ef          	jal	ra,1b0 <escribir_angulo>
 30c:	c40b8513          	addi	a0,s7,-960 # c40 <__etext+0x14>
 310:	fd9ff06f          	j	2e8 <moverservo_p+0xdc>

00000314 <neorv32_cpu_get_systime>:
 314:	ff010113          	addi	sp,sp,-16
 318:	c81026f3          	rdtimeh	a3
 31c:	c0102773          	rdtime	a4
 320:	c81027f3          	rdtimeh	a5
 324:	fed79ae3          	bne	a5,a3,318 <neorv32_cpu_get_systime+0x4>
 328:	00e12023          	sw	a4,0(sp)
 32c:	00f12223          	sw	a5,4(sp)
 330:	00012503          	lw	a0,0(sp)
 334:	00412583          	lw	a1,4(sp)
 338:	01010113          	addi	sp,sp,16
 33c:	00008067          	ret

00000340 <neorv32_cpu_delay_ms>:
 340:	fd010113          	addi	sp,sp,-48
 344:	00a12623          	sw	a0,12(sp)
 348:	fe002503          	lw	a0,-32(zero) # ffffffe0 <__ctr0_io_space_begin+0x1e0>
 34c:	3e800593          	li	a1,1000
 350:	02112623          	sw	ra,44(sp)
 354:	02812423          	sw	s0,40(sp)
 358:	02912223          	sw	s1,36(sp)
 35c:	03212023          	sw	s2,32(sp)
 360:	01312e23          	sw	s3,28(sp)
 364:	01d000ef          	jal	ra,b80 <__hidden___udivsi3>
 368:	00c12603          	lw	a2,12(sp)
 36c:	00000693          	li	a3,0
 370:	00000593          	li	a1,0
 374:	778000ef          	jal	ra,aec <__muldi3>
 378:	00050413          	mv	s0,a0
 37c:	00058993          	mv	s3,a1
 380:	f95ff0ef          	jal	ra,314 <neorv32_cpu_get_systime>
 384:	00058913          	mv	s2,a1
 388:	00050493          	mv	s1,a0
 38c:	f89ff0ef          	jal	ra,314 <neorv32_cpu_get_systime>
 390:	00b96663          	bltu	s2,a1,39c <neorv32_cpu_delay_ms+0x5c>
 394:	05259263          	bne	a1,s2,3d8 <neorv32_cpu_delay_ms+0x98>
 398:	04a4f063          	bgeu	s1,a0,3d8 <neorv32_cpu_delay_ms+0x98>
 39c:	008484b3          	add	s1,s1,s0
 3a0:	0084b433          	sltu	s0,s1,s0
 3a4:	01390933          	add	s2,s2,s3
 3a8:	01240433          	add	s0,s0,s2
 3ac:	f69ff0ef          	jal	ra,314 <neorv32_cpu_get_systime>
 3b0:	fe85eee3          	bltu	a1,s0,3ac <neorv32_cpu_delay_ms+0x6c>
 3b4:	00b41463          	bne	s0,a1,3bc <neorv32_cpu_delay_ms+0x7c>
 3b8:	fe956ae3          	bltu	a0,s1,3ac <neorv32_cpu_delay_ms+0x6c>
 3bc:	02c12083          	lw	ra,44(sp)
 3c0:	02812403          	lw	s0,40(sp)
 3c4:	02412483          	lw	s1,36(sp)
 3c8:	02012903          	lw	s2,32(sp)
 3cc:	01c12983          	lw	s3,28(sp)
 3d0:	03010113          	addi	sp,sp,48
 3d4:	00008067          	ret
 3d8:	01c99993          	slli	s3,s3,0x1c
 3dc:	00445413          	srli	s0,s0,0x4
 3e0:	0089e433          	or	s0,s3,s0

000003e4 <__neorv32_cpu_delay_ms_start>:
 3e4:	00040a63          	beqz	s0,3f8 <__neorv32_cpu_delay_ms_end>
 3e8:	00040863          	beqz	s0,3f8 <__neorv32_cpu_delay_ms_end>
 3ec:	fff40413          	addi	s0,s0,-1
 3f0:	00000013          	nop
 3f4:	ff1ff06f          	j	3e4 <__neorv32_cpu_delay_ms_start>

000003f8 <__neorv32_cpu_delay_ms_end>:
 3f8:	fc5ff06f          	j	3bc <neorv32_cpu_delay_ms+0x7c>

000003fc <neorv32_gpio_pin_set>:
 3fc:	00100793          	li	a5,1
 400:	01f00713          	li	a4,31
 404:	00a797b3          	sll	a5,a5,a0
 408:	00a74a63          	blt	a4,a0,41c <neorv32_gpio_pin_set+0x20>
 40c:	fc802703          	lw	a4,-56(zero) # ffffffc8 <__ctr0_io_space_begin+0x1c8>
 410:	00f767b3          	or	a5,a4,a5
 414:	fcf02423          	sw	a5,-56(zero) # ffffffc8 <__ctr0_io_space_begin+0x1c8>
 418:	00008067          	ret
 41c:	fcc02703          	lw	a4,-52(zero) # ffffffcc <__ctr0_io_space_begin+0x1cc>
 420:	00f767b3          	or	a5,a4,a5
 424:	fcf02623          	sw	a5,-52(zero) # ffffffcc <__ctr0_io_space_begin+0x1cc>
 428:	00008067          	ret

0000042c <neorv32_gpio_pin_clr>:
 42c:	00100793          	li	a5,1
 430:	00a797b3          	sll	a5,a5,a0
 434:	01f00713          	li	a4,31
 438:	fff7c793          	not	a5,a5
 43c:	00a74a63          	blt	a4,a0,450 <neorv32_gpio_pin_clr+0x24>
 440:	fc802703          	lw	a4,-56(zero) # ffffffc8 <__ctr0_io_space_begin+0x1c8>
 444:	00f777b3          	and	a5,a4,a5
 448:	fcf02423          	sw	a5,-56(zero) # ffffffc8 <__ctr0_io_space_begin+0x1c8>
 44c:	00008067          	ret
 450:	fcc02703          	lw	a4,-52(zero) # ffffffcc <__ctr0_io_space_begin+0x1cc>
 454:	00f777b3          	and	a5,a4,a5
 458:	fcf02623          	sw	a5,-52(zero) # ffffffcc <__ctr0_io_space_begin+0x1cc>
 45c:	00008067          	ret

00000460 <neorv32_gpio_pin_get>:
 460:	00100793          	li	a5,1
 464:	01f00713          	li	a4,31
 468:	00a797b3          	sll	a5,a5,a0
 46c:	00a74863          	blt	a4,a0,47c <neorv32_gpio_pin_get+0x1c>
 470:	fc002703          	lw	a4,-64(zero) # ffffffc0 <__ctr0_io_space_begin+0x1c0>
 474:	00f77533          	and	a0,a4,a5
 478:	00008067          	ret
 47c:	fc402703          	lw	a4,-60(zero) # ffffffc4 <__ctr0_io_space_begin+0x1c4>
 480:	ff5ff06f          	j	474 <neorv32_gpio_pin_get+0x14>
 484:	0000                	.2byte	0x0
 486:	0000                	.2byte	0x0
 488:	0000                	.2byte	0x0
 48a:	0000                	.2byte	0x0
 48c:	0000                	.2byte	0x0
 48e:	0000                	.2byte	0x0

00000490 <__neorv32_rte_core>:
 490:	fc010113          	addi	sp,sp,-64
 494:	02112e23          	sw	ra,60(sp)
 498:	02512c23          	sw	t0,56(sp)
 49c:	02612a23          	sw	t1,52(sp)
 4a0:	02712823          	sw	t2,48(sp)
 4a4:	02a12623          	sw	a0,44(sp)
 4a8:	02b12423          	sw	a1,40(sp)
 4ac:	02c12223          	sw	a2,36(sp)
 4b0:	02d12023          	sw	a3,32(sp)
 4b4:	00e12e23          	sw	a4,28(sp)
 4b8:	00f12c23          	sw	a5,24(sp)
 4bc:	01012a23          	sw	a6,20(sp)
 4c0:	01112823          	sw	a7,16(sp)
 4c4:	01c12623          	sw	t3,12(sp)
 4c8:	01d12423          	sw	t4,8(sp)
 4cc:	01e12223          	sw	t5,4(sp)
 4d0:	01f12023          	sw	t6,0(sp)
 4d4:	34102773          	csrr	a4,mepc
 4d8:	34071073          	csrw	mscratch,a4
 4dc:	342027f3          	csrr	a5,mcause
 4e0:	0807c863          	bltz	a5,570 <__neorv32_rte_core+0xe0>
 4e4:	00071683          	lh	a3,0(a4)
 4e8:	00300593          	li	a1,3
 4ec:	0036f693          	andi	a3,a3,3
 4f0:	00270613          	addi	a2,a4,2
 4f4:	00b69463          	bne	a3,a1,4fc <__neorv32_rte_core+0x6c>
 4f8:	00470613          	addi	a2,a4,4
 4fc:	34161073          	csrw	mepc,a2
 500:	00b00713          	li	a4,11
 504:	04f77a63          	bgeu	a4,a5,558 <__neorv32_rte_core+0xc8>
 508:	74000793          	li	a5,1856
 50c:	000780e7          	jalr	a5
 510:	03c12083          	lw	ra,60(sp)
 514:	03812283          	lw	t0,56(sp)
 518:	03412303          	lw	t1,52(sp)
 51c:	03012383          	lw	t2,48(sp)
 520:	02c12503          	lw	a0,44(sp)
 524:	02812583          	lw	a1,40(sp)
 528:	02412603          	lw	a2,36(sp)
 52c:	02012683          	lw	a3,32(sp)
 530:	01c12703          	lw	a4,28(sp)
 534:	01812783          	lw	a5,24(sp)
 538:	01412803          	lw	a6,20(sp)
 53c:	01012883          	lw	a7,16(sp)
 540:	00c12e03          	lw	t3,12(sp)
 544:	00812e83          	lw	t4,8(sp)
 548:	00412f03          	lw	t5,4(sp)
 54c:	00012f83          	lw	t6,0(sp)
 550:	04010113          	addi	sp,sp,64
 554:	30200073          	mret
 558:	00001737          	lui	a4,0x1
 55c:	00279793          	slli	a5,a5,0x2
 560:	c6870713          	addi	a4,a4,-920 # c68 <__etext+0x3c>
 564:	00e787b3          	add	a5,a5,a4
 568:	0007a783          	lw	a5,0(a5)
 56c:	00078067          	jr	a5
 570:	80000737          	lui	a4,0x80000
 574:	ffd74713          	xori	a4,a4,-3
 578:	00e787b3          	add	a5,a5,a4
 57c:	01c00713          	li	a4,28
 580:	f8f764e3          	bltu	a4,a5,508 <__neorv32_rte_core+0x78>
 584:	00001737          	lui	a4,0x1
 588:	00279793          	slli	a5,a5,0x2
 58c:	c9870713          	addi	a4,a4,-872 # c98 <__etext+0x6c>
 590:	00e787b3          	add	a5,a5,a4
 594:	0007a783          	lw	a5,0(a5)
 598:	00078067          	jr	a5
 59c:	800007b7          	lui	a5,0x80000
 5a0:	0007a783          	lw	a5,0(a5) # 80000000 <__ctr0_io_space_begin+0x80000200>
 5a4:	f69ff06f          	j	50c <__neorv32_rte_core+0x7c>
 5a8:	800007b7          	lui	a5,0x80000
 5ac:	0047a783          	lw	a5,4(a5) # 80000004 <__ctr0_io_space_begin+0x80000204>
 5b0:	f5dff06f          	j	50c <__neorv32_rte_core+0x7c>
 5b4:	800007b7          	lui	a5,0x80000
 5b8:	0087a783          	lw	a5,8(a5) # 80000008 <__ctr0_io_space_begin+0x80000208>
 5bc:	f51ff06f          	j	50c <__neorv32_rte_core+0x7c>
 5c0:	800007b7          	lui	a5,0x80000
 5c4:	00c7a783          	lw	a5,12(a5) # 8000000c <__ctr0_io_space_begin+0x8000020c>
 5c8:	f45ff06f          	j	50c <__neorv32_rte_core+0x7c>
 5cc:	800007b7          	lui	a5,0x80000
 5d0:	0107a783          	lw	a5,16(a5) # 80000010 <__ctr0_io_space_begin+0x80000210>
 5d4:	f39ff06f          	j	50c <__neorv32_rte_core+0x7c>
 5d8:	800007b7          	lui	a5,0x80000
 5dc:	0147a783          	lw	a5,20(a5) # 80000014 <__ctr0_io_space_begin+0x80000214>
 5e0:	f2dff06f          	j	50c <__neorv32_rte_core+0x7c>
 5e4:	800007b7          	lui	a5,0x80000
 5e8:	0187a783          	lw	a5,24(a5) # 80000018 <__ctr0_io_space_begin+0x80000218>
 5ec:	f21ff06f          	j	50c <__neorv32_rte_core+0x7c>
 5f0:	800007b7          	lui	a5,0x80000
 5f4:	01c7a783          	lw	a5,28(a5) # 8000001c <__ctr0_io_space_begin+0x8000021c>
 5f8:	f15ff06f          	j	50c <__neorv32_rte_core+0x7c>
 5fc:	800007b7          	lui	a5,0x80000
 600:	0207a783          	lw	a5,32(a5) # 80000020 <__ctr0_io_space_begin+0x80000220>
 604:	f09ff06f          	j	50c <__neorv32_rte_core+0x7c>
 608:	800007b7          	lui	a5,0x80000
 60c:	0247a783          	lw	a5,36(a5) # 80000024 <__ctr0_io_space_begin+0x80000224>
 610:	efdff06f          	j	50c <__neorv32_rte_core+0x7c>
 614:	800007b7          	lui	a5,0x80000
 618:	0287a783          	lw	a5,40(a5) # 80000028 <__ctr0_io_space_begin+0x80000228>
 61c:	ef1ff06f          	j	50c <__neorv32_rte_core+0x7c>
 620:	800007b7          	lui	a5,0x80000
 624:	02c7a783          	lw	a5,44(a5) # 8000002c <__ctr0_io_space_begin+0x8000022c>
 628:	ee5ff06f          	j	50c <__neorv32_rte_core+0x7c>
 62c:	800007b7          	lui	a5,0x80000
 630:	0307a783          	lw	a5,48(a5) # 80000030 <__ctr0_io_space_begin+0x80000230>
 634:	ed9ff06f          	j	50c <__neorv32_rte_core+0x7c>
 638:	800007b7          	lui	a5,0x80000
 63c:	0347a783          	lw	a5,52(a5) # 80000034 <__ctr0_io_space_begin+0x80000234>
 640:	ecdff06f          	j	50c <__neorv32_rte_core+0x7c>
 644:	800007b7          	lui	a5,0x80000
 648:	0387a783          	lw	a5,56(a5) # 80000038 <__ctr0_io_space_begin+0x80000238>
 64c:	ec1ff06f          	j	50c <__neorv32_rte_core+0x7c>
 650:	800007b7          	lui	a5,0x80000
 654:	03c7a783          	lw	a5,60(a5) # 8000003c <__ctr0_io_space_begin+0x8000023c>
 658:	eb5ff06f          	j	50c <__neorv32_rte_core+0x7c>
 65c:	800007b7          	lui	a5,0x80000
 660:	0407a783          	lw	a5,64(a5) # 80000040 <__ctr0_io_space_begin+0x80000240>
 664:	ea9ff06f          	j	50c <__neorv32_rte_core+0x7c>
 668:	8441a783          	lw	a5,-1980(gp) # 80000044 <__neorv32_rte_vector_lut+0x44>
 66c:	ea1ff06f          	j	50c <__neorv32_rte_core+0x7c>
 670:	8481a783          	lw	a5,-1976(gp) # 80000048 <__neorv32_rte_vector_lut+0x48>
 674:	e99ff06f          	j	50c <__neorv32_rte_core+0x7c>
 678:	84c1a783          	lw	a5,-1972(gp) # 8000004c <__neorv32_rte_vector_lut+0x4c>
 67c:	e91ff06f          	j	50c <__neorv32_rte_core+0x7c>
 680:	8501a783          	lw	a5,-1968(gp) # 80000050 <__neorv32_rte_vector_lut+0x50>
 684:	e89ff06f          	j	50c <__neorv32_rte_core+0x7c>
 688:	8541a783          	lw	a5,-1964(gp) # 80000054 <__neorv32_rte_vector_lut+0x54>
 68c:	e81ff06f          	j	50c <__neorv32_rte_core+0x7c>
 690:	8581a783          	lw	a5,-1960(gp) # 80000058 <__neorv32_rte_vector_lut+0x58>
 694:	e79ff06f          	j	50c <__neorv32_rte_core+0x7c>
 698:	85c1a783          	lw	a5,-1956(gp) # 8000005c <__neorv32_rte_vector_lut+0x5c>
 69c:	e71ff06f          	j	50c <__neorv32_rte_core+0x7c>
 6a0:	8601a783          	lw	a5,-1952(gp) # 80000060 <__neorv32_rte_vector_lut+0x60>
 6a4:	e69ff06f          	j	50c <__neorv32_rte_core+0x7c>
 6a8:	8641a783          	lw	a5,-1948(gp) # 80000064 <__neorv32_rte_vector_lut+0x64>
 6ac:	e61ff06f          	j	50c <__neorv32_rte_core+0x7c>
 6b0:	8681a783          	lw	a5,-1944(gp) # 80000068 <__neorv32_rte_vector_lut+0x68>
 6b4:	e59ff06f          	j	50c <__neorv32_rte_core+0x7c>
 6b8:	86c1a783          	lw	a5,-1940(gp) # 8000006c <__neorv32_rte_vector_lut+0x6c>
 6bc:	e51ff06f          	j	50c <__neorv32_rte_core+0x7c>
 6c0:	8701a783          	lw	a5,-1936(gp) # 80000070 <__neorv32_rte_vector_lut+0x70>
 6c4:	e49ff06f          	j	50c <__neorv32_rte_core+0x7c>
 6c8:	0000                	.2byte	0x0
 6ca:	0000                	.2byte	0x0
 6cc:	0000                	.2byte	0x0
 6ce:	0000                	.2byte	0x0

000006d0 <__neorv32_rte_print_hex_word>:
 6d0:	fe010113          	addi	sp,sp,-32
 6d4:	01212823          	sw	s2,16(sp)
 6d8:	00050913          	mv	s2,a0
 6dc:	00001537          	lui	a0,0x1
 6e0:	00912a23          	sw	s1,20(sp)
 6e4:	d0c50513          	addi	a0,a0,-756 # d0c <__etext+0xe0>
 6e8:	000014b7          	lui	s1,0x1
 6ec:	00812c23          	sw	s0,24(sp)
 6f0:	01312623          	sw	s3,12(sp)
 6f4:	00112e23          	sw	ra,28(sp)
 6f8:	01c00413          	li	s0,28
 6fc:	374000ef          	jal	ra,a70 <neorv32_uart0_print>
 700:	f0048493          	addi	s1,s1,-256 # f00 <hex_symbols.0>
 704:	ffc00993          	li	s3,-4
 708:	008957b3          	srl	a5,s2,s0
 70c:	00f7f793          	andi	a5,a5,15
 710:	00f487b3          	add	a5,s1,a5
 714:	0007c503          	lbu	a0,0(a5)
 718:	ffc40413          	addi	s0,s0,-4
 71c:	33c000ef          	jal	ra,a58 <neorv32_uart0_putc>
 720:	ff3414e3          	bne	s0,s3,708 <__neorv32_rte_print_hex_word+0x38>
 724:	01c12083          	lw	ra,28(sp)
 728:	01812403          	lw	s0,24(sp)
 72c:	01412483          	lw	s1,20(sp)
 730:	01012903          	lw	s2,16(sp)
 734:	00c12983          	lw	s3,12(sp)
 738:	02010113          	addi	sp,sp,32
 73c:	00008067          	ret

00000740 <__neorv32_rte_debug_exc_handler>:
 740:	ff010113          	addi	sp,sp,-16
 744:	00112623          	sw	ra,12(sp)
 748:	00812423          	sw	s0,8(sp)
 74c:	00912223          	sw	s1,4(sp)
 750:	24c000ef          	jal	ra,99c <neorv32_uart0_available>
 754:	1a050e63          	beqz	a0,910 <__neorv32_rte_debug_exc_handler+0x1d0>
 758:	00001537          	lui	a0,0x1
 75c:	d1050513          	addi	a0,a0,-752 # d10 <__etext+0xe4>
 760:	310000ef          	jal	ra,a70 <neorv32_uart0_print>
 764:	34202473          	csrr	s0,mcause
 768:	00900713          	li	a4,9
 76c:	00f47793          	andi	a5,s0,15
 770:	03078493          	addi	s1,a5,48
 774:	00f77463          	bgeu	a4,a5,77c <__neorv32_rte_debug_exc_handler+0x3c>
 778:	05778493          	addi	s1,a5,87
 77c:	00b00793          	li	a5,11
 780:	0087ee63          	bltu	a5,s0,79c <__neorv32_rte_debug_exc_handler+0x5c>
 784:	00001737          	lui	a4,0x1
 788:	00241793          	slli	a5,s0,0x2
 78c:	ed070713          	addi	a4,a4,-304 # ed0 <__etext+0x2a4>
 790:	00e787b3          	add	a5,a5,a4
 794:	0007a783          	lw	a5,0(a5)
 798:	00078067          	jr	a5
 79c:	800007b7          	lui	a5,0x80000
 7a0:	00b78713          	addi	a4,a5,11 # 8000000b <__ctr0_io_space_begin+0x8000020b>
 7a4:	14e40463          	beq	s0,a4,8ec <__neorv32_rte_debug_exc_handler+0x1ac>
 7a8:	02876663          	bltu	a4,s0,7d4 <__neorv32_rte_debug_exc_handler+0x94>
 7ac:	00378713          	addi	a4,a5,3
 7b0:	12e40263          	beq	s0,a4,8d4 <__neorv32_rte_debug_exc_handler+0x194>
 7b4:	00778793          	addi	a5,a5,7
 7b8:	12f40463          	beq	s0,a5,8e0 <__neorv32_rte_debug_exc_handler+0x1a0>
 7bc:	00001537          	lui	a0,0x1
 7c0:	e7050513          	addi	a0,a0,-400 # e70 <__etext+0x244>
 7c4:	2ac000ef          	jal	ra,a70 <neorv32_uart0_print>
 7c8:	00040513          	mv	a0,s0
 7cc:	f05ff0ef          	jal	ra,6d0 <__neorv32_rte_print_hex_word>
 7d0:	0280006f          	j	7f8 <__neorv32_rte_debug_exc_handler+0xb8>
 7d4:	ff07c793          	xori	a5,a5,-16
 7d8:	00f407b3          	add	a5,s0,a5
 7dc:	00f00713          	li	a4,15
 7e0:	fcf76ee3          	bltu	a4,a5,7bc <__neorv32_rte_debug_exc_handler+0x7c>
 7e4:	00001537          	lui	a0,0x1
 7e8:	e6050513          	addi	a0,a0,-416 # e60 <__etext+0x234>
 7ec:	284000ef          	jal	ra,a70 <neorv32_uart0_print>
 7f0:	00048513          	mv	a0,s1
 7f4:	264000ef          	jal	ra,a58 <neorv32_uart0_putc>
 7f8:	00001537          	lui	a0,0x1
 7fc:	eb450513          	addi	a0,a0,-332 # eb4 <__etext+0x288>
 800:	270000ef          	jal	ra,a70 <neorv32_uart0_print>
 804:	34002573          	csrr	a0,mscratch
 808:	ec9ff0ef          	jal	ra,6d0 <__neorv32_rte_print_hex_word>
 80c:	00001537          	lui	a0,0x1
 810:	ebc50513          	addi	a0,a0,-324 # ebc <__etext+0x290>
 814:	25c000ef          	jal	ra,a70 <neorv32_uart0_print>
 818:	34302573          	csrr	a0,mtval
 81c:	eb5ff0ef          	jal	ra,6d0 <__neorv32_rte_print_hex_word>
 820:	00812403          	lw	s0,8(sp)
 824:	00c12083          	lw	ra,12(sp)
 828:	00412483          	lw	s1,4(sp)
 82c:	00001537          	lui	a0,0x1
 830:	ec850513          	addi	a0,a0,-312 # ec8 <__etext+0x29c>
 834:	01010113          	addi	sp,sp,16
 838:	2380006f          	j	a70 <neorv32_uart0_print>
 83c:	00001537          	lui	a0,0x1
 840:	d1850513          	addi	a0,a0,-744 # d18 <__etext+0xec>
 844:	22c000ef          	jal	ra,a70 <neorv32_uart0_print>
 848:	fb1ff06f          	j	7f8 <__neorv32_rte_debug_exc_handler+0xb8>
 84c:	00001537          	lui	a0,0x1
 850:	d3850513          	addi	a0,a0,-712 # d38 <__etext+0x10c>
 854:	21c000ef          	jal	ra,a70 <neorv32_uart0_print>
 858:	f7c02783          	lw	a5,-132(zero) # ffffff7c <__ctr0_io_space_begin+0x17c>
 85c:	0a07d463          	bgez	a5,904 <__neorv32_rte_debug_exc_handler+0x1c4>
 860:	0017f793          	andi	a5,a5,1
 864:	08078a63          	beqz	a5,8f8 <__neorv32_rte_debug_exc_handler+0x1b8>
 868:	00001537          	lui	a0,0x1
 86c:	e8850513          	addi	a0,a0,-376 # e88 <__etext+0x25c>
 870:	fd5ff06f          	j	844 <__neorv32_rte_debug_exc_handler+0x104>
 874:	00001537          	lui	a0,0x1
 878:	d5450513          	addi	a0,a0,-684 # d54 <__etext+0x128>
 87c:	fc9ff06f          	j	844 <__neorv32_rte_debug_exc_handler+0x104>
 880:	00001537          	lui	a0,0x1
 884:	d6850513          	addi	a0,a0,-664 # d68 <__etext+0x13c>
 888:	fbdff06f          	j	844 <__neorv32_rte_debug_exc_handler+0x104>
 88c:	00001537          	lui	a0,0x1
 890:	d7450513          	addi	a0,a0,-652 # d74 <__etext+0x148>
 894:	fb1ff06f          	j	844 <__neorv32_rte_debug_exc_handler+0x104>
 898:	00001537          	lui	a0,0x1
 89c:	d8c50513          	addi	a0,a0,-628 # d8c <__etext+0x160>
 8a0:	fb5ff06f          	j	854 <__neorv32_rte_debug_exc_handler+0x114>
 8a4:	00001537          	lui	a0,0x1
 8a8:	da050513          	addi	a0,a0,-608 # da0 <__etext+0x174>
 8ac:	f99ff06f          	j	844 <__neorv32_rte_debug_exc_handler+0x104>
 8b0:	00001537          	lui	a0,0x1
 8b4:	dbc50513          	addi	a0,a0,-580 # dbc <__etext+0x190>
 8b8:	f9dff06f          	j	854 <__neorv32_rte_debug_exc_handler+0x114>
 8bc:	00001537          	lui	a0,0x1
 8c0:	dd050513          	addi	a0,a0,-560 # dd0 <__etext+0x1a4>
 8c4:	f81ff06f          	j	844 <__neorv32_rte_debug_exc_handler+0x104>
 8c8:	00001537          	lui	a0,0x1
 8cc:	df050513          	addi	a0,a0,-528 # df0 <__etext+0x1c4>
 8d0:	f75ff06f          	j	844 <__neorv32_rte_debug_exc_handler+0x104>
 8d4:	00001537          	lui	a0,0x1
 8d8:	e1050513          	addi	a0,a0,-496 # e10 <__etext+0x1e4>
 8dc:	f69ff06f          	j	844 <__neorv32_rte_debug_exc_handler+0x104>
 8e0:	00001537          	lui	a0,0x1
 8e4:	e2c50513          	addi	a0,a0,-468 # e2c <__etext+0x200>
 8e8:	f5dff06f          	j	844 <__neorv32_rte_debug_exc_handler+0x104>
 8ec:	00001537          	lui	a0,0x1
 8f0:	e4450513          	addi	a0,a0,-444 # e44 <__etext+0x218>
 8f4:	f51ff06f          	j	844 <__neorv32_rte_debug_exc_handler+0x104>
 8f8:	00001537          	lui	a0,0x1
 8fc:	e9850513          	addi	a0,a0,-360 # e98 <__etext+0x26c>
 900:	f45ff06f          	j	844 <__neorv32_rte_debug_exc_handler+0x104>
 904:	00001537          	lui	a0,0x1
 908:	ea850513          	addi	a0,a0,-344 # ea8 <__etext+0x27c>
 90c:	f39ff06f          	j	844 <__neorv32_rte_debug_exc_handler+0x104>
 910:	00c12083          	lw	ra,12(sp)
 914:	00812403          	lw	s0,8(sp)
 918:	00412483          	lw	s1,4(sp)
 91c:	01010113          	addi	sp,sp,16
 920:	00008067          	ret

00000924 <neorv32_rte_exception_uninstall>:
 924:	01f00793          	li	a5,31
 928:	02a7e263          	bltu	a5,a0,94c <neorv32_rte_exception_uninstall+0x28>
 92c:	800007b7          	lui	a5,0x80000
 930:	00251513          	slli	a0,a0,0x2
 934:	00078793          	mv	a5,a5
 938:	00a787b3          	add	a5,a5,a0
 93c:	74000713          	li	a4,1856
 940:	00e7a023          	sw	a4,0(a5) # 80000000 <__ctr0_io_space_begin+0x80000200>
 944:	00000513          	li	a0,0
 948:	00008067          	ret
 94c:	00100513          	li	a0,1
 950:	00008067          	ret

00000954 <neorv32_rte_setup>:
 954:	ff010113          	addi	sp,sp,-16
 958:	00112623          	sw	ra,12(sp)
 95c:	00812423          	sw	s0,8(sp)
 960:	00912223          	sw	s1,4(sp)
 964:	49000793          	li	a5,1168
 968:	30579073          	csrw	mtvec,a5
 96c:	00000413          	li	s0,0
 970:	01d00493          	li	s1,29
 974:	00040513          	mv	a0,s0
 978:	00140413          	addi	s0,s0,1
 97c:	0ff47413          	zext.b	s0,s0
 980:	fa5ff0ef          	jal	ra,924 <neorv32_rte_exception_uninstall>
 984:	fe9418e3          	bne	s0,s1,974 <neorv32_rte_setup+0x20>
 988:	00c12083          	lw	ra,12(sp)
 98c:	00812403          	lw	s0,8(sp)
 990:	00412483          	lw	s1,4(sp)
 994:	01010113          	addi	sp,sp,16
 998:	00008067          	ret

0000099c <neorv32_uart0_available>:
 99c:	fe802503          	lw	a0,-24(zero) # ffffffe8 <__ctr0_io_space_begin+0x1e8>
 9a0:	01255513          	srli	a0,a0,0x12
 9a4:	00157513          	andi	a0,a0,1
 9a8:	00008067          	ret

000009ac <neorv32_uart0_setup>:
 9ac:	ff010113          	addi	sp,sp,-16
 9b0:	00812423          	sw	s0,8(sp)
 9b4:	00912223          	sw	s1,4(sp)
 9b8:	00112623          	sw	ra,12(sp)
 9bc:	fa002023          	sw	zero,-96(zero) # ffffffa0 <__ctr0_io_space_begin+0x1a0>
 9c0:	fe002783          	lw	a5,-32(zero) # ffffffe0 <__ctr0_io_space_begin+0x1e0>
 9c4:	00058413          	mv	s0,a1
 9c8:	00151593          	slli	a1,a0,0x1
 9cc:	00078513          	mv	a0,a5
 9d0:	00060493          	mv	s1,a2
 9d4:	1ac000ef          	jal	ra,b80 <__hidden___udivsi3>
 9d8:	01051513          	slli	a0,a0,0x10
 9dc:	000017b7          	lui	a5,0x1
 9e0:	01055513          	srli	a0,a0,0x10
 9e4:	00000713          	li	a4,0
 9e8:	ffe78793          	addi	a5,a5,-2 # ffe <__crt0_copy_data_src_begin+0xee>
 9ec:	04a7e463          	bltu	a5,a0,a34 <neorv32_uart0_setup+0x88>
 9f0:	0034f493          	andi	s1,s1,3
 9f4:	01449493          	slli	s1,s1,0x14
 9f8:	00347413          	andi	s0,s0,3
 9fc:	fff50793          	addi	a5,a0,-1
 a00:	0097e7b3          	or	a5,a5,s1
 a04:	01641413          	slli	s0,s0,0x16
 a08:	0087e7b3          	or	a5,a5,s0
 a0c:	01871713          	slli	a4,a4,0x18
 a10:	00c12083          	lw	ra,12(sp)
 a14:	00812403          	lw	s0,8(sp)
 a18:	00e7e7b3          	or	a5,a5,a4
 a1c:	10000737          	lui	a4,0x10000
 a20:	00e7e7b3          	or	a5,a5,a4
 a24:	faf02023          	sw	a5,-96(zero) # ffffffa0 <__ctr0_io_space_begin+0x1a0>
 a28:	00412483          	lw	s1,4(sp)
 a2c:	01010113          	addi	sp,sp,16
 a30:	00008067          	ret
 a34:	ffe70693          	addi	a3,a4,-2 # ffffffe <__crt0_copy_data_src_begin+0xffff0ee>
 a38:	0fd6f693          	andi	a3,a3,253
 a3c:	00069a63          	bnez	a3,a50 <neorv32_uart0_setup+0xa4>
 a40:	00355513          	srli	a0,a0,0x3
 a44:	00170713          	addi	a4,a4,1
 a48:	0ff77713          	zext.b	a4,a4
 a4c:	fa1ff06f          	j	9ec <neorv32_uart0_setup+0x40>
 a50:	00155513          	srli	a0,a0,0x1
 a54:	ff1ff06f          	j	a44 <neorv32_uart0_setup+0x98>

00000a58 <neorv32_uart0_putc>:
 a58:	00040737          	lui	a4,0x40
 a5c:	fa002783          	lw	a5,-96(zero) # ffffffa0 <__ctr0_io_space_begin+0x1a0>
 a60:	00e7f7b3          	and	a5,a5,a4
 a64:	fe079ce3          	bnez	a5,a5c <neorv32_uart0_putc+0x4>
 a68:	faa02223          	sw	a0,-92(zero) # ffffffa4 <__ctr0_io_space_begin+0x1a4>
 a6c:	00008067          	ret

00000a70 <neorv32_uart0_print>:
 a70:	ff010113          	addi	sp,sp,-16
 a74:	00812423          	sw	s0,8(sp)
 a78:	01212023          	sw	s2,0(sp)
 a7c:	00112623          	sw	ra,12(sp)
 a80:	00912223          	sw	s1,4(sp)
 a84:	00050413          	mv	s0,a0
 a88:	00a00913          	li	s2,10
 a8c:	00044483          	lbu	s1,0(s0)
 a90:	00140413          	addi	s0,s0,1
 a94:	00049e63          	bnez	s1,ab0 <neorv32_uart0_print+0x40>
 a98:	00c12083          	lw	ra,12(sp)
 a9c:	00812403          	lw	s0,8(sp)
 aa0:	00412483          	lw	s1,4(sp)
 aa4:	00012903          	lw	s2,0(sp)
 aa8:	01010113          	addi	sp,sp,16
 aac:	00008067          	ret
 ab0:	01249663          	bne	s1,s2,abc <neorv32_uart0_print+0x4c>
 ab4:	00d00513          	li	a0,13
 ab8:	fa1ff0ef          	jal	ra,a58 <neorv32_uart0_putc>
 abc:	00048513          	mv	a0,s1
 ac0:	f99ff0ef          	jal	ra,a58 <neorv32_uart0_putc>
 ac4:	fc9ff06f          	j	a8c <neorv32_uart0_print+0x1c>

00000ac8 <__mulsi3>:
 ac8:	00050613          	mv	a2,a0
 acc:	00000513          	li	a0,0
 ad0:	0015f693          	andi	a3,a1,1
 ad4:	00068463          	beqz	a3,adc <__mulsi3+0x14>
 ad8:	00c50533          	add	a0,a0,a2
 adc:	0015d593          	srli	a1,a1,0x1
 ae0:	00161613          	slli	a2,a2,0x1
 ae4:	fe0596e3          	bnez	a1,ad0 <__mulsi3+0x8>
 ae8:	00008067          	ret

00000aec <__muldi3>:
 aec:	00050e13          	mv	t3,a0
 af0:	ff010113          	addi	sp,sp,-16
 af4:	00068313          	mv	t1,a3
 af8:	00112623          	sw	ra,12(sp)
 afc:	00060513          	mv	a0,a2
 b00:	000e0893          	mv	a7,t3
 b04:	00060693          	mv	a3,a2
 b08:	00000713          	li	a4,0
 b0c:	00000793          	li	a5,0
 b10:	00000813          	li	a6,0
 b14:	0016fe93          	andi	t4,a3,1
 b18:	00171613          	slli	a2,a4,0x1
 b1c:	000e8a63          	beqz	t4,b30 <__muldi3+0x44>
 b20:	01088833          	add	a6,a7,a6
 b24:	00e787b3          	add	a5,a5,a4
 b28:	01183733          	sltu	a4,a6,a7
 b2c:	00f707b3          	add	a5,a4,a5
 b30:	01f8d713          	srli	a4,a7,0x1f
 b34:	0016d693          	srli	a3,a3,0x1
 b38:	00e66733          	or	a4,a2,a4
 b3c:	00189893          	slli	a7,a7,0x1
 b40:	fc069ae3          	bnez	a3,b14 <__muldi3+0x28>
 b44:	00058663          	beqz	a1,b50 <__muldi3+0x64>
 b48:	f81ff0ef          	jal	ra,ac8 <__mulsi3>
 b4c:	00a787b3          	add	a5,a5,a0
 b50:	00030a63          	beqz	t1,b64 <__muldi3+0x78>
 b54:	000e0513          	mv	a0,t3
 b58:	00030593          	mv	a1,t1
 b5c:	f6dff0ef          	jal	ra,ac8 <__mulsi3>
 b60:	00f507b3          	add	a5,a0,a5
 b64:	00c12083          	lw	ra,12(sp)
 b68:	00080513          	mv	a0,a6
 b6c:	00078593          	mv	a1,a5
 b70:	01010113          	addi	sp,sp,16
 b74:	00008067          	ret

00000b78 <__divsi3>:
 b78:	06054063          	bltz	a0,bd8 <__umodsi3+0x10>
 b7c:	0605c663          	bltz	a1,be8 <__umodsi3+0x20>

00000b80 <__hidden___udivsi3>:
 b80:	00058613          	mv	a2,a1
 b84:	00050593          	mv	a1,a0
 b88:	fff00513          	li	a0,-1
 b8c:	02060c63          	beqz	a2,bc4 <__hidden___udivsi3+0x44>
 b90:	00100693          	li	a3,1
 b94:	00b67a63          	bgeu	a2,a1,ba8 <__hidden___udivsi3+0x28>
 b98:	00c05863          	blez	a2,ba8 <__hidden___udivsi3+0x28>
 b9c:	00161613          	slli	a2,a2,0x1
 ba0:	00169693          	slli	a3,a3,0x1
 ba4:	feb66ae3          	bltu	a2,a1,b98 <__hidden___udivsi3+0x18>
 ba8:	00000513          	li	a0,0
 bac:	00c5e663          	bltu	a1,a2,bb8 <__hidden___udivsi3+0x38>
 bb0:	40c585b3          	sub	a1,a1,a2
 bb4:	00d56533          	or	a0,a0,a3
 bb8:	0016d693          	srli	a3,a3,0x1
 bbc:	00165613          	srli	a2,a2,0x1
 bc0:	fe0696e3          	bnez	a3,bac <__hidden___udivsi3+0x2c>
 bc4:	00008067          	ret

00000bc8 <__umodsi3>:
 bc8:	00008293          	mv	t0,ra
 bcc:	fb5ff0ef          	jal	ra,b80 <__hidden___udivsi3>
 bd0:	00058513          	mv	a0,a1
 bd4:	00028067          	jr	t0
 bd8:	40a00533          	neg	a0,a0
 bdc:	00b04863          	bgtz	a1,bec <__umodsi3+0x24>
 be0:	40b005b3          	neg	a1,a1
 be4:	f9dff06f          	j	b80 <__hidden___udivsi3>
 be8:	40b005b3          	neg	a1,a1
 bec:	00008293          	mv	t0,ra
 bf0:	f91ff0ef          	jal	ra,b80 <__hidden___udivsi3>
 bf4:	40a00533          	neg	a0,a0
 bf8:	00028067          	jr	t0

00000bfc <__modsi3>:
 bfc:	00008293          	mv	t0,ra
 c00:	0005ca63          	bltz	a1,c14 <__modsi3+0x18>
 c04:	00054c63          	bltz	a0,c1c <__modsi3+0x20>
 c08:	f79ff0ef          	jal	ra,b80 <__hidden___udivsi3>
 c0c:	00058513          	mv	a0,a1
 c10:	00028067          	jr	t0
 c14:	40b005b3          	neg	a1,a1
 c18:	fe0558e3          	bgez	a0,c08 <__modsi3+0xc>
 c1c:	40a00533          	neg	a0,a0
 c20:	f61ff0ef          	jal	ra,b80 <__hidden___udivsi3>
 c24:	40b00533          	neg	a0,a1
 c28:	00028067          	jr	t0
