
main.elf:     file format elf32-littleriscv


Disassembly of section .text:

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
  e0:	e2c58593          	addi	a1,a1,-468 # f08 <__crt0_copy_data_src_begin>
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
 184:	fe010113          	addi	sp,sp,-32
 188:	00000613          	li	a2,0
 18c:	00000593          	li	a1,0
 190:	b0050513          	addi	a0,a0,-1280 # 4b00 <__crt0_copy_data_src_begin+0x3bf8>
 194:	00112e23          	sw	ra,28(sp)
 198:	00812c23          	sw	s0,24(sp)
 19c:	00912a23          	sw	s1,20(sp)
 1a0:	01212823          	sw	s2,16(sp)
 1a4:	01312623          	sw	s3,12(sp)
 1a8:	01412423          	sw	s4,8(sp)
 1ac:	7f0000ef          	jal	ra,99c <neorv32_uart0_setup>
 1b0:	21c000ef          	jal	ra,3cc <neorv32_gpio_available>
 1b4:	10050063          	beqz	a0,2b4 <main+0x134>
 1b8:	78c000ef          	jal	ra,944 <neorv32_rte_setup>
 1bc:	00001537          	lui	a0,0x1
 1c0:	c4050513          	addi	a0,a0,-960 # c40 <__etext+0x24>
 1c4:	09d000ef          	jal	ra,a60 <neorv32_uart0_print>
 1c8:	00000593          	li	a1,0
 1cc:	00000513          	li	a0,0
 1d0:	294000ef          	jal	ra,464 <neorv32_gpio_port_set>
 1d4:	00500513          	li	a0,5
 1d8:	234000ef          	jal	ra,40c <neorv32_gpio_pin_clr>
 1dc:	00500513          	li	a0,5
 1e0:	1fc000ef          	jal	ra,3dc <neorv32_gpio_pin_set>
 1e4:	00000413          	li	s0,0
 1e8:	00000993          	li	s3,0
 1ec:	00000493          	li	s1,0
 1f0:	00200a13          	li	s4,2
 1f4:	01400513          	li	a0,20
 1f8:	118000ef          	jal	ra,310 <neorv32_cpu_delay_ms>
 1fc:	00300513          	li	a0,3
 200:	240000ef          	jal	ra,440 <neorv32_gpio_pin_get>
 204:	0ff57913          	zext.b	s2,a0
 208:	00090463          	beqz	s2,210 <main+0x90>
 20c:	00000493          	li	s1,0
 210:	00400513          	li	a0,4
 214:	22c000ef          	jal	ra,440 <neorv32_gpio_pin_get>
 218:	06050263          	beqz	a0,27c <main+0xfc>
 21c:	048a7a63          	bgeu	s4,s0,270 <main+0xf0>
 220:	02099663          	bnez	s3,24c <main+0xcc>
 224:	00049e63          	bnez	s1,240 <main+0xc0>
 228:	06090063          	beqz	s2,288 <main+0x108>
 22c:	00500513          	li	a0,5
 230:	1ac000ef          	jal	ra,3dc <neorv32_gpio_pin_set>
 234:	00500513          	li	a0,5
 238:	1d4000ef          	jal	ra,40c <neorv32_gpio_pin_clr>
 23c:	0080006f          	j	244 <main+0xc4>
 240:	fe0916e3          	bnez	s2,22c <main+0xac>
 244:	00000493          	li	s1,0
 248:	00100993          	li	s3,1
 24c:	00100513          	li	a0,1
 250:	1f0000ef          	jal	ra,440 <neorv32_gpio_pin_get>
 254:	04050463          	beqz	a0,29c <main+0x11c>
 258:	00500513          	li	a0,5
 25c:	1b0000ef          	jal	ra,40c <neorv32_gpio_pin_clr>
 260:	00600513          	li	a0,6
 264:	1a8000ef          	jal	ra,40c <neorv32_gpio_pin_clr>
 268:	00000493          	li	s1,0
 26c:	f89ff06f          	j	1f4 <main+0x74>
 270:	00140413          	addi	s0,s0,1
 274:	0ff47413          	zext.b	s0,s0
 278:	fd5ff06f          	j	24c <main+0xcc>
 27c:	00040c63          	beqz	s0,294 <main+0x114>
 280:	fff40413          	addi	s0,s0,-1
 284:	ff1ff06f          	j	274 <main+0xf4>
 288:	00100993          	li	s3,1
 28c:	00100493          	li	s1,1
 290:	fbdff06f          	j	24c <main+0xcc>
 294:	00000993          	li	s3,0
 298:	fb5ff06f          	j	24c <main+0xcc>
 29c:	00500513          	li	a0,5
 2a0:	13c000ef          	jal	ra,3dc <neorv32_gpio_pin_set>
 2a4:	fa048ee3          	beqz	s1,260 <main+0xe0>
 2a8:	00600513          	li	a0,6
 2ac:	130000ef          	jal	ra,3dc <neorv32_gpio_pin_set>
 2b0:	f45ff06f          	j	1f4 <main+0x74>
 2b4:	00001537          	lui	a0,0x1
 2b8:	c1c50513          	addi	a0,a0,-996 # c1c <__etext>
 2bc:	7a4000ef          	jal	ra,a60 <neorv32_uart0_print>
 2c0:	01c12083          	lw	ra,28(sp)
 2c4:	01812403          	lw	s0,24(sp)
 2c8:	01412483          	lw	s1,20(sp)
 2cc:	01012903          	lw	s2,16(sp)
 2d0:	00c12983          	lw	s3,12(sp)
 2d4:	00812a03          	lw	s4,8(sp)
 2d8:	00100513          	li	a0,1
 2dc:	02010113          	addi	sp,sp,32
 2e0:	00008067          	ret

000002e4 <neorv32_cpu_get_systime>:
 2e4:	ff010113          	addi	sp,sp,-16
 2e8:	c81026f3          	rdtimeh	a3
 2ec:	c0102773          	rdtime	a4
 2f0:	c81027f3          	rdtimeh	a5
 2f4:	fed79ae3          	bne	a5,a3,2e8 <neorv32_cpu_get_systime+0x4>
 2f8:	00e12023          	sw	a4,0(sp)
 2fc:	00f12223          	sw	a5,4(sp)
 300:	00012503          	lw	a0,0(sp)
 304:	00412583          	lw	a1,4(sp)
 308:	01010113          	addi	sp,sp,16
 30c:	00008067          	ret

00000310 <neorv32_cpu_delay_ms>:
 310:	fd010113          	addi	sp,sp,-48
 314:	00a12623          	sw	a0,12(sp)
 318:	fe002503          	lw	a0,-32(zero) # ffffffe0 <__ctr0_io_space_begin+0x1e0>
 31c:	3e800593          	li	a1,1000
 320:	02112623          	sw	ra,44(sp)
 324:	02812423          	sw	s0,40(sp)
 328:	02912223          	sw	s1,36(sp)
 32c:	03212023          	sw	s2,32(sp)
 330:	01312e23          	sw	s3,28(sp)
 334:	03d000ef          	jal	ra,b70 <__hidden___udivsi3>
 338:	00c12603          	lw	a2,12(sp)
 33c:	00000693          	li	a3,0
 340:	00000593          	li	a1,0
 344:	798000ef          	jal	ra,adc <__muldi3>
 348:	00050413          	mv	s0,a0
 34c:	00058993          	mv	s3,a1
 350:	f95ff0ef          	jal	ra,2e4 <neorv32_cpu_get_systime>
 354:	00058913          	mv	s2,a1
 358:	00050493          	mv	s1,a0
 35c:	f89ff0ef          	jal	ra,2e4 <neorv32_cpu_get_systime>
 360:	00b96663          	bltu	s2,a1,36c <neorv32_cpu_delay_ms+0x5c>
 364:	05259263          	bne	a1,s2,3a8 <neorv32_cpu_delay_ms+0x98>
 368:	04a4f063          	bgeu	s1,a0,3a8 <neorv32_cpu_delay_ms+0x98>
 36c:	008484b3          	add	s1,s1,s0
 370:	0084b433          	sltu	s0,s1,s0
 374:	01390933          	add	s2,s2,s3
 378:	01240433          	add	s0,s0,s2
 37c:	f69ff0ef          	jal	ra,2e4 <neorv32_cpu_get_systime>
 380:	fe85eee3          	bltu	a1,s0,37c <neorv32_cpu_delay_ms+0x6c>
 384:	00b41463          	bne	s0,a1,38c <neorv32_cpu_delay_ms+0x7c>
 388:	fe956ae3          	bltu	a0,s1,37c <neorv32_cpu_delay_ms+0x6c>
 38c:	02c12083          	lw	ra,44(sp)
 390:	02812403          	lw	s0,40(sp)
 394:	02412483          	lw	s1,36(sp)
 398:	02012903          	lw	s2,32(sp)
 39c:	01c12983          	lw	s3,28(sp)
 3a0:	03010113          	addi	sp,sp,48
 3a4:	00008067          	ret
 3a8:	01c99993          	slli	s3,s3,0x1c
 3ac:	00445413          	srli	s0,s0,0x4
 3b0:	0089e433          	or	s0,s3,s0

000003b4 <__neorv32_cpu_delay_ms_start>:
 3b4:	00040a63          	beqz	s0,3c8 <__neorv32_cpu_delay_ms_end>
 3b8:	00040863          	beqz	s0,3c8 <__neorv32_cpu_delay_ms_end>
 3bc:	fff40413          	addi	s0,s0,-1
 3c0:	00000013          	nop
 3c4:	ff1ff06f          	j	3b4 <__neorv32_cpu_delay_ms_start>

000003c8 <__neorv32_cpu_delay_ms_end>:
 3c8:	fc5ff06f          	j	38c <neorv32_cpu_delay_ms+0x7c>

000003cc <neorv32_gpio_available>:
 3cc:	fe802503          	lw	a0,-24(zero) # ffffffe8 <__ctr0_io_space_begin+0x1e8>
 3d0:	01055513          	srli	a0,a0,0x10
 3d4:	00157513          	andi	a0,a0,1
 3d8:	00008067          	ret

000003dc <neorv32_gpio_pin_set>:
 3dc:	00100793          	li	a5,1
 3e0:	01f00713          	li	a4,31
 3e4:	00a797b3          	sll	a5,a5,a0
 3e8:	00a74a63          	blt	a4,a0,3fc <neorv32_gpio_pin_set+0x20>
 3ec:	fc802703          	lw	a4,-56(zero) # ffffffc8 <__ctr0_io_space_begin+0x1c8>
 3f0:	00f767b3          	or	a5,a4,a5
 3f4:	fcf02423          	sw	a5,-56(zero) # ffffffc8 <__ctr0_io_space_begin+0x1c8>
 3f8:	00008067          	ret
 3fc:	fcc02703          	lw	a4,-52(zero) # ffffffcc <__ctr0_io_space_begin+0x1cc>
 400:	00f767b3          	or	a5,a4,a5
 404:	fcf02623          	sw	a5,-52(zero) # ffffffcc <__ctr0_io_space_begin+0x1cc>
 408:	00008067          	ret

0000040c <neorv32_gpio_pin_clr>:
 40c:	00100793          	li	a5,1
 410:	00a797b3          	sll	a5,a5,a0
 414:	01f00713          	li	a4,31
 418:	fff7c793          	not	a5,a5
 41c:	00a74a63          	blt	a4,a0,430 <neorv32_gpio_pin_clr+0x24>
 420:	fc802703          	lw	a4,-56(zero) # ffffffc8 <__ctr0_io_space_begin+0x1c8>
 424:	00f777b3          	and	a5,a4,a5
 428:	fcf02423          	sw	a5,-56(zero) # ffffffc8 <__ctr0_io_space_begin+0x1c8>
 42c:	00008067          	ret
 430:	fcc02703          	lw	a4,-52(zero) # ffffffcc <__ctr0_io_space_begin+0x1cc>
 434:	00f777b3          	and	a5,a4,a5
 438:	fcf02623          	sw	a5,-52(zero) # ffffffcc <__ctr0_io_space_begin+0x1cc>
 43c:	00008067          	ret

00000440 <neorv32_gpio_pin_get>:
 440:	00100793          	li	a5,1
 444:	01f00713          	li	a4,31
 448:	00a797b3          	sll	a5,a5,a0
 44c:	00a74863          	blt	a4,a0,45c <neorv32_gpio_pin_get+0x1c>
 450:	fc002703          	lw	a4,-64(zero) # ffffffc0 <__ctr0_io_space_begin+0x1c0>
 454:	00f77533          	and	a0,a4,a5
 458:	00008067          	ret
 45c:	fc402703          	lw	a4,-60(zero) # ffffffc4 <__ctr0_io_space_begin+0x1c4>
 460:	ff5ff06f          	j	454 <neorv32_gpio_pin_get+0x14>

00000464 <neorv32_gpio_port_set>:
 464:	fc000793          	li	a5,-64
 468:	00a7a423          	sw	a0,8(a5)
 46c:	00b7a623          	sw	a1,12(a5)
 470:	00008067          	ret
 474:	0000                	.2byte	0x0
 476:	0000                	.2byte	0x0
 478:	0000                	.2byte	0x0
 47a:	0000                	.2byte	0x0
 47c:	0000                	.2byte	0x0
 47e:	0000                	.2byte	0x0

00000480 <__neorv32_rte_core>:
 480:	fc010113          	addi	sp,sp,-64
 484:	02112e23          	sw	ra,60(sp)
 488:	02512c23          	sw	t0,56(sp)
 48c:	02612a23          	sw	t1,52(sp)
 490:	02712823          	sw	t2,48(sp)
 494:	02a12623          	sw	a0,44(sp)
 498:	02b12423          	sw	a1,40(sp)
 49c:	02c12223          	sw	a2,36(sp)
 4a0:	02d12023          	sw	a3,32(sp)
 4a4:	00e12e23          	sw	a4,28(sp)
 4a8:	00f12c23          	sw	a5,24(sp)
 4ac:	01012a23          	sw	a6,20(sp)
 4b0:	01112823          	sw	a7,16(sp)
 4b4:	01c12623          	sw	t3,12(sp)
 4b8:	01d12423          	sw	t4,8(sp)
 4bc:	01e12223          	sw	t5,4(sp)
 4c0:	01f12023          	sw	t6,0(sp)
 4c4:	34102773          	csrr	a4,mepc
 4c8:	34071073          	csrw	mscratch,a4
 4cc:	342027f3          	csrr	a5,mcause
 4d0:	0807c863          	bltz	a5,560 <__neorv32_rte_core+0xe0>
 4d4:	00071683          	lh	a3,0(a4)
 4d8:	00300593          	li	a1,3
 4dc:	0036f693          	andi	a3,a3,3
 4e0:	00270613          	addi	a2,a4,2
 4e4:	00b69463          	bne	a3,a1,4ec <__neorv32_rte_core+0x6c>
 4e8:	00470613          	addi	a2,a4,4
 4ec:	34161073          	csrw	mepc,a2
 4f0:	00b00713          	li	a4,11
 4f4:	04f77a63          	bgeu	a4,a5,548 <__neorv32_rte_core+0xc8>
 4f8:	73000793          	li	a5,1840
 4fc:	000780e7          	jalr	a5
 500:	03c12083          	lw	ra,60(sp)
 504:	03812283          	lw	t0,56(sp)
 508:	03412303          	lw	t1,52(sp)
 50c:	03012383          	lw	t2,48(sp)
 510:	02c12503          	lw	a0,44(sp)
 514:	02812583          	lw	a1,40(sp)
 518:	02412603          	lw	a2,36(sp)
 51c:	02012683          	lw	a3,32(sp)
 520:	01c12703          	lw	a4,28(sp)
 524:	01812783          	lw	a5,24(sp)
 528:	01412803          	lw	a6,20(sp)
 52c:	01012883          	lw	a7,16(sp)
 530:	00c12e03          	lw	t3,12(sp)
 534:	00812e83          	lw	t4,8(sp)
 538:	00412f03          	lw	t5,4(sp)
 53c:	00012f83          	lw	t6,0(sp)
 540:	04010113          	addi	sp,sp,64
 544:	30200073          	mret
 548:	00001737          	lui	a4,0x1
 54c:	00279793          	slli	a5,a5,0x2
 550:	c6070713          	addi	a4,a4,-928 # c60 <__etext+0x44>
 554:	00e787b3          	add	a5,a5,a4
 558:	0007a783          	lw	a5,0(a5)
 55c:	00078067          	jr	a5
 560:	80000737          	lui	a4,0x80000
 564:	ffd74713          	xori	a4,a4,-3
 568:	00e787b3          	add	a5,a5,a4
 56c:	01c00713          	li	a4,28
 570:	f8f764e3          	bltu	a4,a5,4f8 <__neorv32_rte_core+0x78>
 574:	00001737          	lui	a4,0x1
 578:	00279793          	slli	a5,a5,0x2
 57c:	c9070713          	addi	a4,a4,-880 # c90 <__etext+0x74>
 580:	00e787b3          	add	a5,a5,a4
 584:	0007a783          	lw	a5,0(a5)
 588:	00078067          	jr	a5
 58c:	800007b7          	lui	a5,0x80000
 590:	0007a783          	lw	a5,0(a5) # 80000000 <__ctr0_io_space_begin+0x80000200>
 594:	f69ff06f          	j	4fc <__neorv32_rte_core+0x7c>
 598:	800007b7          	lui	a5,0x80000
 59c:	0047a783          	lw	a5,4(a5) # 80000004 <__ctr0_io_space_begin+0x80000204>
 5a0:	f5dff06f          	j	4fc <__neorv32_rte_core+0x7c>
 5a4:	800007b7          	lui	a5,0x80000
 5a8:	0087a783          	lw	a5,8(a5) # 80000008 <__ctr0_io_space_begin+0x80000208>
 5ac:	f51ff06f          	j	4fc <__neorv32_rte_core+0x7c>
 5b0:	800007b7          	lui	a5,0x80000
 5b4:	00c7a783          	lw	a5,12(a5) # 8000000c <__ctr0_io_space_begin+0x8000020c>
 5b8:	f45ff06f          	j	4fc <__neorv32_rte_core+0x7c>
 5bc:	800007b7          	lui	a5,0x80000
 5c0:	0107a783          	lw	a5,16(a5) # 80000010 <__ctr0_io_space_begin+0x80000210>
 5c4:	f39ff06f          	j	4fc <__neorv32_rte_core+0x7c>
 5c8:	800007b7          	lui	a5,0x80000
 5cc:	0147a783          	lw	a5,20(a5) # 80000014 <__ctr0_io_space_begin+0x80000214>
 5d0:	f2dff06f          	j	4fc <__neorv32_rte_core+0x7c>
 5d4:	800007b7          	lui	a5,0x80000
 5d8:	0187a783          	lw	a5,24(a5) # 80000018 <__ctr0_io_space_begin+0x80000218>
 5dc:	f21ff06f          	j	4fc <__neorv32_rte_core+0x7c>
 5e0:	800007b7          	lui	a5,0x80000
 5e4:	01c7a783          	lw	a5,28(a5) # 8000001c <__ctr0_io_space_begin+0x8000021c>
 5e8:	f15ff06f          	j	4fc <__neorv32_rte_core+0x7c>
 5ec:	800007b7          	lui	a5,0x80000
 5f0:	0207a783          	lw	a5,32(a5) # 80000020 <__ctr0_io_space_begin+0x80000220>
 5f4:	f09ff06f          	j	4fc <__neorv32_rte_core+0x7c>
 5f8:	800007b7          	lui	a5,0x80000
 5fc:	0247a783          	lw	a5,36(a5) # 80000024 <__ctr0_io_space_begin+0x80000224>
 600:	efdff06f          	j	4fc <__neorv32_rte_core+0x7c>
 604:	800007b7          	lui	a5,0x80000
 608:	0287a783          	lw	a5,40(a5) # 80000028 <__ctr0_io_space_begin+0x80000228>
 60c:	ef1ff06f          	j	4fc <__neorv32_rte_core+0x7c>
 610:	800007b7          	lui	a5,0x80000
 614:	02c7a783          	lw	a5,44(a5) # 8000002c <__ctr0_io_space_begin+0x8000022c>
 618:	ee5ff06f          	j	4fc <__neorv32_rte_core+0x7c>
 61c:	800007b7          	lui	a5,0x80000
 620:	0307a783          	lw	a5,48(a5) # 80000030 <__ctr0_io_space_begin+0x80000230>
 624:	ed9ff06f          	j	4fc <__neorv32_rte_core+0x7c>
 628:	800007b7          	lui	a5,0x80000
 62c:	0347a783          	lw	a5,52(a5) # 80000034 <__ctr0_io_space_begin+0x80000234>
 630:	ecdff06f          	j	4fc <__neorv32_rte_core+0x7c>
 634:	800007b7          	lui	a5,0x80000
 638:	0387a783          	lw	a5,56(a5) # 80000038 <__ctr0_io_space_begin+0x80000238>
 63c:	ec1ff06f          	j	4fc <__neorv32_rte_core+0x7c>
 640:	800007b7          	lui	a5,0x80000
 644:	03c7a783          	lw	a5,60(a5) # 8000003c <__ctr0_io_space_begin+0x8000023c>
 648:	eb5ff06f          	j	4fc <__neorv32_rte_core+0x7c>
 64c:	800007b7          	lui	a5,0x80000
 650:	0407a783          	lw	a5,64(a5) # 80000040 <__ctr0_io_space_begin+0x80000240>
 654:	ea9ff06f          	j	4fc <__neorv32_rte_core+0x7c>
 658:	8441a783          	lw	a5,-1980(gp) # 80000044 <__neorv32_rte_vector_lut+0x44>
 65c:	ea1ff06f          	j	4fc <__neorv32_rte_core+0x7c>
 660:	8481a783          	lw	a5,-1976(gp) # 80000048 <__neorv32_rte_vector_lut+0x48>
 664:	e99ff06f          	j	4fc <__neorv32_rte_core+0x7c>
 668:	84c1a783          	lw	a5,-1972(gp) # 8000004c <__neorv32_rte_vector_lut+0x4c>
 66c:	e91ff06f          	j	4fc <__neorv32_rte_core+0x7c>
 670:	8501a783          	lw	a5,-1968(gp) # 80000050 <__neorv32_rte_vector_lut+0x50>
 674:	e89ff06f          	j	4fc <__neorv32_rte_core+0x7c>
 678:	8541a783          	lw	a5,-1964(gp) # 80000054 <__neorv32_rte_vector_lut+0x54>
 67c:	e81ff06f          	j	4fc <__neorv32_rte_core+0x7c>
 680:	8581a783          	lw	a5,-1960(gp) # 80000058 <__neorv32_rte_vector_lut+0x58>
 684:	e79ff06f          	j	4fc <__neorv32_rte_core+0x7c>
 688:	85c1a783          	lw	a5,-1956(gp) # 8000005c <__neorv32_rte_vector_lut+0x5c>
 68c:	e71ff06f          	j	4fc <__neorv32_rte_core+0x7c>
 690:	8601a783          	lw	a5,-1952(gp) # 80000060 <__neorv32_rte_vector_lut+0x60>
 694:	e69ff06f          	j	4fc <__neorv32_rte_core+0x7c>
 698:	8641a783          	lw	a5,-1948(gp) # 80000064 <__neorv32_rte_vector_lut+0x64>
 69c:	e61ff06f          	j	4fc <__neorv32_rte_core+0x7c>
 6a0:	8681a783          	lw	a5,-1944(gp) # 80000068 <__neorv32_rte_vector_lut+0x68>
 6a4:	e59ff06f          	j	4fc <__neorv32_rte_core+0x7c>
 6a8:	86c1a783          	lw	a5,-1940(gp) # 8000006c <__neorv32_rte_vector_lut+0x6c>
 6ac:	e51ff06f          	j	4fc <__neorv32_rte_core+0x7c>
 6b0:	8701a783          	lw	a5,-1936(gp) # 80000070 <__neorv32_rte_vector_lut+0x70>
 6b4:	e49ff06f          	j	4fc <__neorv32_rte_core+0x7c>
 6b8:	0000                	.2byte	0x0
 6ba:	0000                	.2byte	0x0
 6bc:	0000                	.2byte	0x0
 6be:	0000                	.2byte	0x0

000006c0 <__neorv32_rte_print_hex_word>:
 6c0:	fe010113          	addi	sp,sp,-32
 6c4:	01212823          	sw	s2,16(sp)
 6c8:	00050913          	mv	s2,a0
 6cc:	00001537          	lui	a0,0x1
 6d0:	00912a23          	sw	s1,20(sp)
 6d4:	d0450513          	addi	a0,a0,-764 # d04 <__etext+0xe8>
 6d8:	000014b7          	lui	s1,0x1
 6dc:	00812c23          	sw	s0,24(sp)
 6e0:	01312623          	sw	s3,12(sp)
 6e4:	00112e23          	sw	ra,28(sp)
 6e8:	01c00413          	li	s0,28
 6ec:	374000ef          	jal	ra,a60 <neorv32_uart0_print>
 6f0:	ef848493          	addi	s1,s1,-264 # ef8 <hex_symbols.0>
 6f4:	ffc00993          	li	s3,-4
 6f8:	008957b3          	srl	a5,s2,s0
 6fc:	00f7f793          	andi	a5,a5,15
 700:	00f487b3          	add	a5,s1,a5
 704:	0007c503          	lbu	a0,0(a5)
 708:	ffc40413          	addi	s0,s0,-4
 70c:	33c000ef          	jal	ra,a48 <neorv32_uart0_putc>
 710:	ff3414e3          	bne	s0,s3,6f8 <__neorv32_rte_print_hex_word+0x38>
 714:	01c12083          	lw	ra,28(sp)
 718:	01812403          	lw	s0,24(sp)
 71c:	01412483          	lw	s1,20(sp)
 720:	01012903          	lw	s2,16(sp)
 724:	00c12983          	lw	s3,12(sp)
 728:	02010113          	addi	sp,sp,32
 72c:	00008067          	ret

00000730 <__neorv32_rte_debug_exc_handler>:
 730:	ff010113          	addi	sp,sp,-16
 734:	00112623          	sw	ra,12(sp)
 738:	00812423          	sw	s0,8(sp)
 73c:	00912223          	sw	s1,4(sp)
 740:	24c000ef          	jal	ra,98c <neorv32_uart0_available>
 744:	1a050e63          	beqz	a0,900 <__neorv32_rte_debug_exc_handler+0x1d0>
 748:	00001537          	lui	a0,0x1
 74c:	d0850513          	addi	a0,a0,-760 # d08 <__etext+0xec>
 750:	310000ef          	jal	ra,a60 <neorv32_uart0_print>
 754:	34202473          	csrr	s0,mcause
 758:	00900713          	li	a4,9
 75c:	00f47793          	andi	a5,s0,15
 760:	03078493          	addi	s1,a5,48
 764:	00f77463          	bgeu	a4,a5,76c <__neorv32_rte_debug_exc_handler+0x3c>
 768:	05778493          	addi	s1,a5,87
 76c:	00b00793          	li	a5,11
 770:	0087ee63          	bltu	a5,s0,78c <__neorv32_rte_debug_exc_handler+0x5c>
 774:	00001737          	lui	a4,0x1
 778:	00241793          	slli	a5,s0,0x2
 77c:	ec870713          	addi	a4,a4,-312 # ec8 <__etext+0x2ac>
 780:	00e787b3          	add	a5,a5,a4
 784:	0007a783          	lw	a5,0(a5)
 788:	00078067          	jr	a5
 78c:	800007b7          	lui	a5,0x80000
 790:	00b78713          	addi	a4,a5,11 # 8000000b <__ctr0_io_space_begin+0x8000020b>
 794:	14e40463          	beq	s0,a4,8dc <__neorv32_rte_debug_exc_handler+0x1ac>
 798:	02876663          	bltu	a4,s0,7c4 <__neorv32_rte_debug_exc_handler+0x94>
 79c:	00378713          	addi	a4,a5,3
 7a0:	12e40263          	beq	s0,a4,8c4 <__neorv32_rte_debug_exc_handler+0x194>
 7a4:	00778793          	addi	a5,a5,7
 7a8:	12f40463          	beq	s0,a5,8d0 <__neorv32_rte_debug_exc_handler+0x1a0>
 7ac:	00001537          	lui	a0,0x1
 7b0:	e6850513          	addi	a0,a0,-408 # e68 <__etext+0x24c>
 7b4:	2ac000ef          	jal	ra,a60 <neorv32_uart0_print>
 7b8:	00040513          	mv	a0,s0
 7bc:	f05ff0ef          	jal	ra,6c0 <__neorv32_rte_print_hex_word>
 7c0:	0280006f          	j	7e8 <__neorv32_rte_debug_exc_handler+0xb8>
 7c4:	ff07c793          	xori	a5,a5,-16
 7c8:	00f407b3          	add	a5,s0,a5
 7cc:	00f00713          	li	a4,15
 7d0:	fcf76ee3          	bltu	a4,a5,7ac <__neorv32_rte_debug_exc_handler+0x7c>
 7d4:	00001537          	lui	a0,0x1
 7d8:	e5850513          	addi	a0,a0,-424 # e58 <__etext+0x23c>
 7dc:	284000ef          	jal	ra,a60 <neorv32_uart0_print>
 7e0:	00048513          	mv	a0,s1
 7e4:	264000ef          	jal	ra,a48 <neorv32_uart0_putc>
 7e8:	00001537          	lui	a0,0x1
 7ec:	eac50513          	addi	a0,a0,-340 # eac <__etext+0x290>
 7f0:	270000ef          	jal	ra,a60 <neorv32_uart0_print>
 7f4:	34002573          	csrr	a0,mscratch
 7f8:	ec9ff0ef          	jal	ra,6c0 <__neorv32_rte_print_hex_word>
 7fc:	00001537          	lui	a0,0x1
 800:	eb450513          	addi	a0,a0,-332 # eb4 <__etext+0x298>
 804:	25c000ef          	jal	ra,a60 <neorv32_uart0_print>
 808:	34302573          	csrr	a0,mtval
 80c:	eb5ff0ef          	jal	ra,6c0 <__neorv32_rte_print_hex_word>
 810:	00812403          	lw	s0,8(sp)
 814:	00c12083          	lw	ra,12(sp)
 818:	00412483          	lw	s1,4(sp)
 81c:	00001537          	lui	a0,0x1
 820:	ec050513          	addi	a0,a0,-320 # ec0 <__etext+0x2a4>
 824:	01010113          	addi	sp,sp,16
 828:	2380006f          	j	a60 <neorv32_uart0_print>
 82c:	00001537          	lui	a0,0x1
 830:	d1050513          	addi	a0,a0,-752 # d10 <__etext+0xf4>
 834:	22c000ef          	jal	ra,a60 <neorv32_uart0_print>
 838:	fb1ff06f          	j	7e8 <__neorv32_rte_debug_exc_handler+0xb8>
 83c:	00001537          	lui	a0,0x1
 840:	d3050513          	addi	a0,a0,-720 # d30 <__etext+0x114>
 844:	21c000ef          	jal	ra,a60 <neorv32_uart0_print>
 848:	f7c02783          	lw	a5,-132(zero) # ffffff7c <__ctr0_io_space_begin+0x17c>
 84c:	0a07d463          	bgez	a5,8f4 <__neorv32_rte_debug_exc_handler+0x1c4>
 850:	0017f793          	andi	a5,a5,1
 854:	08078a63          	beqz	a5,8e8 <__neorv32_rte_debug_exc_handler+0x1b8>
 858:	00001537          	lui	a0,0x1
 85c:	e8050513          	addi	a0,a0,-384 # e80 <__etext+0x264>
 860:	fd5ff06f          	j	834 <__neorv32_rte_debug_exc_handler+0x104>
 864:	00001537          	lui	a0,0x1
 868:	d4c50513          	addi	a0,a0,-692 # d4c <__etext+0x130>
 86c:	fc9ff06f          	j	834 <__neorv32_rte_debug_exc_handler+0x104>
 870:	00001537          	lui	a0,0x1
 874:	d6050513          	addi	a0,a0,-672 # d60 <__etext+0x144>
 878:	fbdff06f          	j	834 <__neorv32_rte_debug_exc_handler+0x104>
 87c:	00001537          	lui	a0,0x1
 880:	d6c50513          	addi	a0,a0,-660 # d6c <__etext+0x150>
 884:	fb1ff06f          	j	834 <__neorv32_rte_debug_exc_handler+0x104>
 888:	00001537          	lui	a0,0x1
 88c:	d8450513          	addi	a0,a0,-636 # d84 <__etext+0x168>
 890:	fb5ff06f          	j	844 <__neorv32_rte_debug_exc_handler+0x114>
 894:	00001537          	lui	a0,0x1
 898:	d9850513          	addi	a0,a0,-616 # d98 <__etext+0x17c>
 89c:	f99ff06f          	j	834 <__neorv32_rte_debug_exc_handler+0x104>
 8a0:	00001537          	lui	a0,0x1
 8a4:	db450513          	addi	a0,a0,-588 # db4 <__etext+0x198>
 8a8:	f9dff06f          	j	844 <__neorv32_rte_debug_exc_handler+0x114>
 8ac:	00001537          	lui	a0,0x1
 8b0:	dc850513          	addi	a0,a0,-568 # dc8 <__etext+0x1ac>
 8b4:	f81ff06f          	j	834 <__neorv32_rte_debug_exc_handler+0x104>
 8b8:	00001537          	lui	a0,0x1
 8bc:	de850513          	addi	a0,a0,-536 # de8 <__etext+0x1cc>
 8c0:	f75ff06f          	j	834 <__neorv32_rte_debug_exc_handler+0x104>
 8c4:	00001537          	lui	a0,0x1
 8c8:	e0850513          	addi	a0,a0,-504 # e08 <__etext+0x1ec>
 8cc:	f69ff06f          	j	834 <__neorv32_rte_debug_exc_handler+0x104>
 8d0:	00001537          	lui	a0,0x1
 8d4:	e2450513          	addi	a0,a0,-476 # e24 <__etext+0x208>
 8d8:	f5dff06f          	j	834 <__neorv32_rte_debug_exc_handler+0x104>
 8dc:	00001537          	lui	a0,0x1
 8e0:	e3c50513          	addi	a0,a0,-452 # e3c <__etext+0x220>
 8e4:	f51ff06f          	j	834 <__neorv32_rte_debug_exc_handler+0x104>
 8e8:	00001537          	lui	a0,0x1
 8ec:	e9050513          	addi	a0,a0,-368 # e90 <__etext+0x274>
 8f0:	f45ff06f          	j	834 <__neorv32_rte_debug_exc_handler+0x104>
 8f4:	00001537          	lui	a0,0x1
 8f8:	ea050513          	addi	a0,a0,-352 # ea0 <__etext+0x284>
 8fc:	f39ff06f          	j	834 <__neorv32_rte_debug_exc_handler+0x104>
 900:	00c12083          	lw	ra,12(sp)
 904:	00812403          	lw	s0,8(sp)
 908:	00412483          	lw	s1,4(sp)
 90c:	01010113          	addi	sp,sp,16
 910:	00008067          	ret

00000914 <neorv32_rte_exception_uninstall>:
 914:	01f00793          	li	a5,31
 918:	02a7e263          	bltu	a5,a0,93c <neorv32_rte_exception_uninstall+0x28>
 91c:	800007b7          	lui	a5,0x80000
 920:	00251513          	slli	a0,a0,0x2
 924:	00078793          	mv	a5,a5
 928:	00a787b3          	add	a5,a5,a0
 92c:	73000713          	li	a4,1840
 930:	00e7a023          	sw	a4,0(a5) # 80000000 <__ctr0_io_space_begin+0x80000200>
 934:	00000513          	li	a0,0
 938:	00008067          	ret
 93c:	00100513          	li	a0,1
 940:	00008067          	ret

00000944 <neorv32_rte_setup>:
 944:	ff010113          	addi	sp,sp,-16
 948:	00112623          	sw	ra,12(sp)
 94c:	00812423          	sw	s0,8(sp)
 950:	00912223          	sw	s1,4(sp)
 954:	48000793          	li	a5,1152
 958:	30579073          	csrw	mtvec,a5
 95c:	00000413          	li	s0,0
 960:	01d00493          	li	s1,29
 964:	00040513          	mv	a0,s0
 968:	00140413          	addi	s0,s0,1
 96c:	0ff47413          	zext.b	s0,s0
 970:	fa5ff0ef          	jal	ra,914 <neorv32_rte_exception_uninstall>
 974:	fe9418e3          	bne	s0,s1,964 <neorv32_rte_setup+0x20>
 978:	00c12083          	lw	ra,12(sp)
 97c:	00812403          	lw	s0,8(sp)
 980:	00412483          	lw	s1,4(sp)
 984:	01010113          	addi	sp,sp,16
 988:	00008067          	ret

0000098c <neorv32_uart0_available>:
 98c:	fe802503          	lw	a0,-24(zero) # ffffffe8 <__ctr0_io_space_begin+0x1e8>
 990:	01255513          	srli	a0,a0,0x12
 994:	00157513          	andi	a0,a0,1
 998:	00008067          	ret

0000099c <neorv32_uart0_setup>:
 99c:	ff010113          	addi	sp,sp,-16
 9a0:	00812423          	sw	s0,8(sp)
 9a4:	00912223          	sw	s1,4(sp)
 9a8:	00112623          	sw	ra,12(sp)
 9ac:	fa002023          	sw	zero,-96(zero) # ffffffa0 <__ctr0_io_space_begin+0x1a0>
 9b0:	fe002783          	lw	a5,-32(zero) # ffffffe0 <__ctr0_io_space_begin+0x1e0>
 9b4:	00058413          	mv	s0,a1
 9b8:	00151593          	slli	a1,a0,0x1
 9bc:	00078513          	mv	a0,a5
 9c0:	00060493          	mv	s1,a2
 9c4:	1ac000ef          	jal	ra,b70 <__hidden___udivsi3>
 9c8:	01051513          	slli	a0,a0,0x10
 9cc:	000017b7          	lui	a5,0x1
 9d0:	01055513          	srli	a0,a0,0x10
 9d4:	00000713          	li	a4,0
 9d8:	ffe78793          	addi	a5,a5,-2 # ffe <__crt0_copy_data_src_begin+0xf6>
 9dc:	04a7e463          	bltu	a5,a0,a24 <neorv32_uart0_setup+0x88>
 9e0:	0034f493          	andi	s1,s1,3
 9e4:	01449493          	slli	s1,s1,0x14
 9e8:	00347413          	andi	s0,s0,3
 9ec:	fff50793          	addi	a5,a0,-1
 9f0:	0097e7b3          	or	a5,a5,s1
 9f4:	01641413          	slli	s0,s0,0x16
 9f8:	0087e7b3          	or	a5,a5,s0
 9fc:	01871713          	slli	a4,a4,0x18
 a00:	00c12083          	lw	ra,12(sp)
 a04:	00812403          	lw	s0,8(sp)
 a08:	00e7e7b3          	or	a5,a5,a4
 a0c:	10000737          	lui	a4,0x10000
 a10:	00e7e7b3          	or	a5,a5,a4
 a14:	faf02023          	sw	a5,-96(zero) # ffffffa0 <__ctr0_io_space_begin+0x1a0>
 a18:	00412483          	lw	s1,4(sp)
 a1c:	01010113          	addi	sp,sp,16
 a20:	00008067          	ret
 a24:	ffe70693          	addi	a3,a4,-2 # ffffffe <__crt0_copy_data_src_begin+0xffff0f6>
 a28:	0fd6f693          	andi	a3,a3,253
 a2c:	00069a63          	bnez	a3,a40 <neorv32_uart0_setup+0xa4>
 a30:	00355513          	srli	a0,a0,0x3
 a34:	00170713          	addi	a4,a4,1
 a38:	0ff77713          	zext.b	a4,a4
 a3c:	fa1ff06f          	j	9dc <neorv32_uart0_setup+0x40>
 a40:	00155513          	srli	a0,a0,0x1
 a44:	ff1ff06f          	j	a34 <neorv32_uart0_setup+0x98>

00000a48 <neorv32_uart0_putc>:
 a48:	00040737          	lui	a4,0x40
 a4c:	fa002783          	lw	a5,-96(zero) # ffffffa0 <__ctr0_io_space_begin+0x1a0>
 a50:	00e7f7b3          	and	a5,a5,a4
 a54:	fe079ce3          	bnez	a5,a4c <neorv32_uart0_putc+0x4>
 a58:	faa02223          	sw	a0,-92(zero) # ffffffa4 <__ctr0_io_space_begin+0x1a4>
 a5c:	00008067          	ret

00000a60 <neorv32_uart0_print>:
 a60:	ff010113          	addi	sp,sp,-16
 a64:	00812423          	sw	s0,8(sp)
 a68:	01212023          	sw	s2,0(sp)
 a6c:	00112623          	sw	ra,12(sp)
 a70:	00912223          	sw	s1,4(sp)
 a74:	00050413          	mv	s0,a0
 a78:	00a00913          	li	s2,10
 a7c:	00044483          	lbu	s1,0(s0)
 a80:	00140413          	addi	s0,s0,1
 a84:	00049e63          	bnez	s1,aa0 <neorv32_uart0_print+0x40>
 a88:	00c12083          	lw	ra,12(sp)
 a8c:	00812403          	lw	s0,8(sp)
 a90:	00412483          	lw	s1,4(sp)
 a94:	00012903          	lw	s2,0(sp)
 a98:	01010113          	addi	sp,sp,16
 a9c:	00008067          	ret
 aa0:	01249663          	bne	s1,s2,aac <neorv32_uart0_print+0x4c>
 aa4:	00d00513          	li	a0,13
 aa8:	fa1ff0ef          	jal	ra,a48 <neorv32_uart0_putc>
 aac:	00048513          	mv	a0,s1
 ab0:	f99ff0ef          	jal	ra,a48 <neorv32_uart0_putc>
 ab4:	fc9ff06f          	j	a7c <neorv32_uart0_print+0x1c>

00000ab8 <__mulsi3>:
 ab8:	00050613          	mv	a2,a0
 abc:	00000513          	li	a0,0
 ac0:	0015f693          	andi	a3,a1,1
 ac4:	00068463          	beqz	a3,acc <__mulsi3+0x14>
 ac8:	00c50533          	add	a0,a0,a2
 acc:	0015d593          	srli	a1,a1,0x1
 ad0:	00161613          	slli	a2,a2,0x1
 ad4:	fe0596e3          	bnez	a1,ac0 <__mulsi3+0x8>
 ad8:	00008067          	ret

00000adc <__muldi3>:
 adc:	00050e13          	mv	t3,a0
 ae0:	ff010113          	addi	sp,sp,-16
 ae4:	00068313          	mv	t1,a3
 ae8:	00112623          	sw	ra,12(sp)
 aec:	00060513          	mv	a0,a2
 af0:	000e0893          	mv	a7,t3
 af4:	00060693          	mv	a3,a2
 af8:	00000713          	li	a4,0
 afc:	00000793          	li	a5,0
 b00:	00000813          	li	a6,0
 b04:	0016fe93          	andi	t4,a3,1
 b08:	00171613          	slli	a2,a4,0x1
 b0c:	000e8a63          	beqz	t4,b20 <__muldi3+0x44>
 b10:	01088833          	add	a6,a7,a6
 b14:	00e787b3          	add	a5,a5,a4
 b18:	01183733          	sltu	a4,a6,a7
 b1c:	00f707b3          	add	a5,a4,a5
 b20:	01f8d713          	srli	a4,a7,0x1f
 b24:	0016d693          	srli	a3,a3,0x1
 b28:	00e66733          	or	a4,a2,a4
 b2c:	00189893          	slli	a7,a7,0x1
 b30:	fc069ae3          	bnez	a3,b04 <__muldi3+0x28>
 b34:	00058663          	beqz	a1,b40 <__muldi3+0x64>
 b38:	f81ff0ef          	jal	ra,ab8 <__mulsi3>
 b3c:	00a787b3          	add	a5,a5,a0
 b40:	00030a63          	beqz	t1,b54 <__muldi3+0x78>
 b44:	000e0513          	mv	a0,t3
 b48:	00030593          	mv	a1,t1
 b4c:	f6dff0ef          	jal	ra,ab8 <__mulsi3>
 b50:	00f507b3          	add	a5,a0,a5
 b54:	00c12083          	lw	ra,12(sp)
 b58:	00080513          	mv	a0,a6
 b5c:	00078593          	mv	a1,a5
 b60:	01010113          	addi	sp,sp,16
 b64:	00008067          	ret

00000b68 <__divsi3>:
 b68:	06054063          	bltz	a0,bc8 <__umodsi3+0x10>
 b6c:	0605c663          	bltz	a1,bd8 <__umodsi3+0x20>

00000b70 <__hidden___udivsi3>:
 b70:	00058613          	mv	a2,a1
 b74:	00050593          	mv	a1,a0
 b78:	fff00513          	li	a0,-1
 b7c:	02060c63          	beqz	a2,bb4 <__hidden___udivsi3+0x44>
 b80:	00100693          	li	a3,1
 b84:	00b67a63          	bgeu	a2,a1,b98 <__hidden___udivsi3+0x28>
 b88:	00c05863          	blez	a2,b98 <__hidden___udivsi3+0x28>
 b8c:	00161613          	slli	a2,a2,0x1
 b90:	00169693          	slli	a3,a3,0x1
 b94:	feb66ae3          	bltu	a2,a1,b88 <__hidden___udivsi3+0x18>
 b98:	00000513          	li	a0,0
 b9c:	00c5e663          	bltu	a1,a2,ba8 <__hidden___udivsi3+0x38>
 ba0:	40c585b3          	sub	a1,a1,a2
 ba4:	00d56533          	or	a0,a0,a3
 ba8:	0016d693          	srli	a3,a3,0x1
 bac:	00165613          	srli	a2,a2,0x1
 bb0:	fe0696e3          	bnez	a3,b9c <__hidden___udivsi3+0x2c>
 bb4:	00008067          	ret

00000bb8 <__umodsi3>:
 bb8:	00008293          	mv	t0,ra
 bbc:	fb5ff0ef          	jal	ra,b70 <__hidden___udivsi3>
 bc0:	00058513          	mv	a0,a1
 bc4:	00028067          	jr	t0
 bc8:	40a00533          	neg	a0,a0
 bcc:	00b04863          	bgtz	a1,bdc <__umodsi3+0x24>
 bd0:	40b005b3          	neg	a1,a1
 bd4:	f9dff06f          	j	b70 <__hidden___udivsi3>
 bd8:	40b005b3          	neg	a1,a1
 bdc:	00008293          	mv	t0,ra
 be0:	f91ff0ef          	jal	ra,b70 <__hidden___udivsi3>
 be4:	40a00533          	neg	a0,a0
 be8:	00028067          	jr	t0

00000bec <__modsi3>:
 bec:	00008293          	mv	t0,ra
 bf0:	0005ca63          	bltz	a1,c04 <__modsi3+0x18>
 bf4:	00054c63          	bltz	a0,c0c <__modsi3+0x20>
 bf8:	f79ff0ef          	jal	ra,b70 <__hidden___udivsi3>
 bfc:	00058513          	mv	a0,a1
 c00:	00028067          	jr	t0
 c04:	40b005b3          	neg	a1,a1
 c08:	fe0558e3          	bgez	a0,bf8 <__modsi3+0xc>
 c0c:	40a00533          	neg	a0,a0
 c10:	f61ff0ef          	jal	ra,b70 <__hidden___udivsi3>
 c14:	40b00533          	neg	a0,a1
 c18:	00028067          	jr	t0
