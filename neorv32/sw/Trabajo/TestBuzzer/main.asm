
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
  e0:	e1858593          	addi	a1,a1,-488 # ef4 <__crt0_copy_data_src_begin>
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
 190:	b0050513          	addi	a0,a0,-1280 # 4b00 <__crt0_copy_data_src_begin+0x3c0c>
 194:	00112623          	sw	ra,12(sp)
 198:	7f4000ef          	jal	ra,98c <neorv32_uart0_setup>
 19c:	22c000ef          	jal	ra,3c8 <neorv32_gpio_available>
 1a0:	00050c63          	beqz	a0,1b8 <main+0x38>
 1a4:	790000ef          	jal	ra,934 <neorv32_rte_setup>
 1a8:	00001537          	lui	a0,0x1
 1ac:	c3050513          	addi	a0,a0,-976 # c30 <__etext+0x24>
 1b0:	0a1000ef          	jal	ra,a50 <neorv32_uart0_print>
 1b4:	020000ef          	jal	ra,1d4 <tocarNota_demo>
 1b8:	00001537          	lui	a0,0x1
 1bc:	c0c50513          	addi	a0,a0,-1012 # c0c <__etext>
 1c0:	091000ef          	jal	ra,a50 <neorv32_uart0_print>
 1c4:	00c12083          	lw	ra,12(sp)
 1c8:	00100513          	li	a0,1
 1cc:	01010113          	addi	sp,sp,16
 1d0:	00008067          	ret

000001d4 <tocarNota_demo>:
 1d4:	ff010113          	addi	sp,sp,-16
 1d8:	00000593          	li	a1,0
 1dc:	00000513          	li	a0,0
 1e0:	00112623          	sw	ra,12(sp)
 1e4:	00912223          	sw	s1,4(sp)
 1e8:	00812423          	sw	s0,8(sp)
 1ec:	01212023          	sw	s2,0(sp)
 1f0:	270000ef          	jal	ra,460 <neorv32_gpio_port_set>
 1f4:	00500513          	li	a0,5
 1f8:	210000ef          	jal	ra,408 <neorv32_gpio_pin_clr>
 1fc:	00500513          	li	a0,5
 200:	1d8000ef          	jal	ra,3d8 <neorv32_gpio_pin_set>
 204:	00000493          	li	s1,0
 208:	00000413          	li	s0,0
 20c:	01400513          	li	a0,20
 210:	0fc000ef          	jal	ra,30c <neorv32_cpu_delay_ms>
 214:	00300513          	li	a0,3
 218:	224000ef          	jal	ra,43c <neorv32_gpio_pin_get>
 21c:	0ff57913          	zext.b	s2,a0
 220:	00000513          	li	a0,0
 224:	218000ef          	jal	ra,43c <neorv32_gpio_pin_get>
 228:	04050863          	beqz	a0,278 <tocarNota_demo+0xa4>
 22c:	04049863          	bnez	s1,27c <tocarNota_demo+0xa8>
 230:	04041c63          	bnez	s0,288 <tocarNota_demo+0xb4>
 234:	00193413          	seqz	s0,s2
 238:	00100493          	li	s1,1
 23c:	00100513          	li	a0,1
 240:	1fc000ef          	jal	ra,43c <neorv32_gpio_pin_get>
 244:	06050463          	beqz	a0,2ac <tocarNota_demo+0xd8>
 248:	00500513          	li	a0,5
 24c:	1bc000ef          	jal	ra,408 <neorv32_gpio_pin_clr>
 250:	00200513          	li	a0,2
 254:	1e8000ef          	jal	ra,43c <neorv32_gpio_pin_get>
 258:	02050e63          	beqz	a0,294 <tocarNota_demo+0xc0>
 25c:	00500513          	li	a0,5
 260:	1a8000ef          	jal	ra,408 <neorv32_gpio_pin_clr>
 264:	00600513          	li	a0,6
 268:	1a0000ef          	jal	ra,408 <neorv32_gpio_pin_clr>
 26c:	00700513          	li	a0,7
 270:	168000ef          	jal	ra,3d8 <neorv32_gpio_pin_set>
 274:	f95ff06f          	j	208 <tocarNota_demo+0x34>
 278:	00000493          	li	s1,0
 27c:	fc0900e3          	beqz	s2,23c <tocarNota_demo+0x68>
 280:	00000413          	li	s0,0
 284:	fb9ff06f          	j	23c <tocarNota_demo+0x68>
 288:	00040493          	mv	s1,s0
 28c:	00000413          	li	s0,0
 290:	fedff06f          	j	27c <tocarNota_demo+0xa8>
 294:	00500513          	li	a0,5
 298:	140000ef          	jal	ra,3d8 <neorv32_gpio_pin_set>
 29c:	00600513          	li	a0,6
 2a0:	168000ef          	jal	ra,408 <neorv32_gpio_pin_clr>
 2a4:	00000413          	li	s0,0
 2a8:	02c0006f          	j	2d4 <tocarNota_demo+0x100>
 2ac:	00500513          	li	a0,5
 2b0:	128000ef          	jal	ra,3d8 <neorv32_gpio_pin_set>
 2b4:	00200513          	li	a0,2
 2b8:	184000ef          	jal	ra,43c <neorv32_gpio_pin_get>
 2bc:	fa0510e3          	bnez	a0,25c <tocarNota_demo+0x88>
 2c0:	00500513          	li	a0,5
 2c4:	114000ef          	jal	ra,3d8 <neorv32_gpio_pin_set>
 2c8:	fc040ae3          	beqz	s0,29c <tocarNota_demo+0xc8>
 2cc:	00600513          	li	a0,6
 2d0:	108000ef          	jal	ra,3d8 <neorv32_gpio_pin_set>
 2d4:	00700513          	li	a0,7
 2d8:	130000ef          	jal	ra,408 <neorv32_gpio_pin_clr>
 2dc:	f31ff06f          	j	20c <tocarNota_demo+0x38>

000002e0 <neorv32_cpu_get_systime>:
 2e0:	ff010113          	addi	sp,sp,-16
 2e4:	c81026f3          	rdtimeh	a3
 2e8:	c0102773          	rdtime	a4
 2ec:	c81027f3          	rdtimeh	a5
 2f0:	fed79ae3          	bne	a5,a3,2e4 <neorv32_cpu_get_systime+0x4>
 2f4:	00e12023          	sw	a4,0(sp)
 2f8:	00f12223          	sw	a5,4(sp)
 2fc:	00012503          	lw	a0,0(sp)
 300:	00412583          	lw	a1,4(sp)
 304:	01010113          	addi	sp,sp,16
 308:	00008067          	ret

0000030c <neorv32_cpu_delay_ms>:
 30c:	fd010113          	addi	sp,sp,-48
 310:	00a12623          	sw	a0,12(sp)
 314:	fe002503          	lw	a0,-32(zero) # ffffffe0 <__ctr0_io_space_begin+0x1e0>
 318:	3e800593          	li	a1,1000
 31c:	02112623          	sw	ra,44(sp)
 320:	02812423          	sw	s0,40(sp)
 324:	02912223          	sw	s1,36(sp)
 328:	03212023          	sw	s2,32(sp)
 32c:	01312e23          	sw	s3,28(sp)
 330:	031000ef          	jal	ra,b60 <__hidden___udivsi3>
 334:	00c12603          	lw	a2,12(sp)
 338:	00000693          	li	a3,0
 33c:	00000593          	li	a1,0
 340:	78c000ef          	jal	ra,acc <__muldi3>
 344:	00050413          	mv	s0,a0
 348:	00058993          	mv	s3,a1
 34c:	f95ff0ef          	jal	ra,2e0 <neorv32_cpu_get_systime>
 350:	00058913          	mv	s2,a1
 354:	00050493          	mv	s1,a0
 358:	f89ff0ef          	jal	ra,2e0 <neorv32_cpu_get_systime>
 35c:	00b96663          	bltu	s2,a1,368 <neorv32_cpu_delay_ms+0x5c>
 360:	05259263          	bne	a1,s2,3a4 <neorv32_cpu_delay_ms+0x98>
 364:	04a4f063          	bgeu	s1,a0,3a4 <neorv32_cpu_delay_ms+0x98>
 368:	008484b3          	add	s1,s1,s0
 36c:	0084b433          	sltu	s0,s1,s0
 370:	01390933          	add	s2,s2,s3
 374:	01240433          	add	s0,s0,s2
 378:	f69ff0ef          	jal	ra,2e0 <neorv32_cpu_get_systime>
 37c:	fe85eee3          	bltu	a1,s0,378 <neorv32_cpu_delay_ms+0x6c>
 380:	00b41463          	bne	s0,a1,388 <neorv32_cpu_delay_ms+0x7c>
 384:	fe956ae3          	bltu	a0,s1,378 <neorv32_cpu_delay_ms+0x6c>
 388:	02c12083          	lw	ra,44(sp)
 38c:	02812403          	lw	s0,40(sp)
 390:	02412483          	lw	s1,36(sp)
 394:	02012903          	lw	s2,32(sp)
 398:	01c12983          	lw	s3,28(sp)
 39c:	03010113          	addi	sp,sp,48
 3a0:	00008067          	ret
 3a4:	01c99993          	slli	s3,s3,0x1c
 3a8:	00445413          	srli	s0,s0,0x4
 3ac:	0089e433          	or	s0,s3,s0

000003b0 <__neorv32_cpu_delay_ms_start>:
 3b0:	00040a63          	beqz	s0,3c4 <__neorv32_cpu_delay_ms_end>
 3b4:	00040863          	beqz	s0,3c4 <__neorv32_cpu_delay_ms_end>
 3b8:	fff40413          	addi	s0,s0,-1
 3bc:	00000013          	nop
 3c0:	ff1ff06f          	j	3b0 <__neorv32_cpu_delay_ms_start>

000003c4 <__neorv32_cpu_delay_ms_end>:
 3c4:	fc5ff06f          	j	388 <neorv32_cpu_delay_ms+0x7c>

000003c8 <neorv32_gpio_available>:
 3c8:	fe802503          	lw	a0,-24(zero) # ffffffe8 <__ctr0_io_space_begin+0x1e8>
 3cc:	01055513          	srli	a0,a0,0x10
 3d0:	00157513          	andi	a0,a0,1
 3d4:	00008067          	ret

000003d8 <neorv32_gpio_pin_set>:
 3d8:	00100793          	li	a5,1
 3dc:	01f00713          	li	a4,31
 3e0:	00a797b3          	sll	a5,a5,a0
 3e4:	00a74a63          	blt	a4,a0,3f8 <neorv32_gpio_pin_set+0x20>
 3e8:	fc802703          	lw	a4,-56(zero) # ffffffc8 <__ctr0_io_space_begin+0x1c8>
 3ec:	00f767b3          	or	a5,a4,a5
 3f0:	fcf02423          	sw	a5,-56(zero) # ffffffc8 <__ctr0_io_space_begin+0x1c8>
 3f4:	00008067          	ret
 3f8:	fcc02703          	lw	a4,-52(zero) # ffffffcc <__ctr0_io_space_begin+0x1cc>
 3fc:	00f767b3          	or	a5,a4,a5
 400:	fcf02623          	sw	a5,-52(zero) # ffffffcc <__ctr0_io_space_begin+0x1cc>
 404:	00008067          	ret

00000408 <neorv32_gpio_pin_clr>:
 408:	00100793          	li	a5,1
 40c:	00a797b3          	sll	a5,a5,a0
 410:	01f00713          	li	a4,31
 414:	fff7c793          	not	a5,a5
 418:	00a74a63          	blt	a4,a0,42c <neorv32_gpio_pin_clr+0x24>
 41c:	fc802703          	lw	a4,-56(zero) # ffffffc8 <__ctr0_io_space_begin+0x1c8>
 420:	00f777b3          	and	a5,a4,a5
 424:	fcf02423          	sw	a5,-56(zero) # ffffffc8 <__ctr0_io_space_begin+0x1c8>
 428:	00008067          	ret
 42c:	fcc02703          	lw	a4,-52(zero) # ffffffcc <__ctr0_io_space_begin+0x1cc>
 430:	00f777b3          	and	a5,a4,a5
 434:	fcf02623          	sw	a5,-52(zero) # ffffffcc <__ctr0_io_space_begin+0x1cc>
 438:	00008067          	ret

0000043c <neorv32_gpio_pin_get>:
 43c:	00100793          	li	a5,1
 440:	01f00713          	li	a4,31
 444:	00a797b3          	sll	a5,a5,a0
 448:	00a74863          	blt	a4,a0,458 <neorv32_gpio_pin_get+0x1c>
 44c:	fc002703          	lw	a4,-64(zero) # ffffffc0 <__ctr0_io_space_begin+0x1c0>
 450:	00f77533          	and	a0,a4,a5
 454:	00008067          	ret
 458:	fc402703          	lw	a4,-60(zero) # ffffffc4 <__ctr0_io_space_begin+0x1c4>
 45c:	ff5ff06f          	j	450 <neorv32_gpio_pin_get+0x14>

00000460 <neorv32_gpio_port_set>:
 460:	fc000793          	li	a5,-64
 464:	00a7a423          	sw	a0,8(a5)
 468:	00b7a623          	sw	a1,12(a5)
 46c:	00008067          	ret

00000470 <__neorv32_rte_core>:
 470:	fc010113          	addi	sp,sp,-64
 474:	02112e23          	sw	ra,60(sp)
 478:	02512c23          	sw	t0,56(sp)
 47c:	02612a23          	sw	t1,52(sp)
 480:	02712823          	sw	t2,48(sp)
 484:	02a12623          	sw	a0,44(sp)
 488:	02b12423          	sw	a1,40(sp)
 48c:	02c12223          	sw	a2,36(sp)
 490:	02d12023          	sw	a3,32(sp)
 494:	00e12e23          	sw	a4,28(sp)
 498:	00f12c23          	sw	a5,24(sp)
 49c:	01012a23          	sw	a6,20(sp)
 4a0:	01112823          	sw	a7,16(sp)
 4a4:	01c12623          	sw	t3,12(sp)
 4a8:	01d12423          	sw	t4,8(sp)
 4ac:	01e12223          	sw	t5,4(sp)
 4b0:	01f12023          	sw	t6,0(sp)
 4b4:	34102773          	csrr	a4,mepc
 4b8:	34071073          	csrw	mscratch,a4
 4bc:	342027f3          	csrr	a5,mcause
 4c0:	0807c863          	bltz	a5,550 <__neorv32_rte_core+0xe0>
 4c4:	00071683          	lh	a3,0(a4)
 4c8:	00300593          	li	a1,3
 4cc:	0036f693          	andi	a3,a3,3
 4d0:	00270613          	addi	a2,a4,2
 4d4:	00b69463          	bne	a3,a1,4dc <__neorv32_rte_core+0x6c>
 4d8:	00470613          	addi	a2,a4,4
 4dc:	34161073          	csrw	mepc,a2
 4e0:	00b00713          	li	a4,11
 4e4:	04f77a63          	bgeu	a4,a5,538 <__neorv32_rte_core+0xc8>
 4e8:	72000793          	li	a5,1824
 4ec:	000780e7          	jalr	a5
 4f0:	03c12083          	lw	ra,60(sp)
 4f4:	03812283          	lw	t0,56(sp)
 4f8:	03412303          	lw	t1,52(sp)
 4fc:	03012383          	lw	t2,48(sp)
 500:	02c12503          	lw	a0,44(sp)
 504:	02812583          	lw	a1,40(sp)
 508:	02412603          	lw	a2,36(sp)
 50c:	02012683          	lw	a3,32(sp)
 510:	01c12703          	lw	a4,28(sp)
 514:	01812783          	lw	a5,24(sp)
 518:	01412803          	lw	a6,20(sp)
 51c:	01012883          	lw	a7,16(sp)
 520:	00c12e03          	lw	t3,12(sp)
 524:	00812e83          	lw	t4,8(sp)
 528:	00412f03          	lw	t5,4(sp)
 52c:	00012f83          	lw	t6,0(sp)
 530:	04010113          	addi	sp,sp,64
 534:	30200073          	mret
 538:	00001737          	lui	a4,0x1
 53c:	00279793          	slli	a5,a5,0x2
 540:	c4c70713          	addi	a4,a4,-948 # c4c <__etext+0x40>
 544:	00e787b3          	add	a5,a5,a4
 548:	0007a783          	lw	a5,0(a5)
 54c:	00078067          	jr	a5
 550:	80000737          	lui	a4,0x80000
 554:	ffd74713          	xori	a4,a4,-3
 558:	00e787b3          	add	a5,a5,a4
 55c:	01c00713          	li	a4,28
 560:	f8f764e3          	bltu	a4,a5,4e8 <__neorv32_rte_core+0x78>
 564:	00001737          	lui	a4,0x1
 568:	00279793          	slli	a5,a5,0x2
 56c:	c7c70713          	addi	a4,a4,-900 # c7c <__etext+0x70>
 570:	00e787b3          	add	a5,a5,a4
 574:	0007a783          	lw	a5,0(a5)
 578:	00078067          	jr	a5
 57c:	800007b7          	lui	a5,0x80000
 580:	0007a783          	lw	a5,0(a5) # 80000000 <__ctr0_io_space_begin+0x80000200>
 584:	f69ff06f          	j	4ec <__neorv32_rte_core+0x7c>
 588:	800007b7          	lui	a5,0x80000
 58c:	0047a783          	lw	a5,4(a5) # 80000004 <__ctr0_io_space_begin+0x80000204>
 590:	f5dff06f          	j	4ec <__neorv32_rte_core+0x7c>
 594:	800007b7          	lui	a5,0x80000
 598:	0087a783          	lw	a5,8(a5) # 80000008 <__ctr0_io_space_begin+0x80000208>
 59c:	f51ff06f          	j	4ec <__neorv32_rte_core+0x7c>
 5a0:	800007b7          	lui	a5,0x80000
 5a4:	00c7a783          	lw	a5,12(a5) # 8000000c <__ctr0_io_space_begin+0x8000020c>
 5a8:	f45ff06f          	j	4ec <__neorv32_rte_core+0x7c>
 5ac:	800007b7          	lui	a5,0x80000
 5b0:	0107a783          	lw	a5,16(a5) # 80000010 <__ctr0_io_space_begin+0x80000210>
 5b4:	f39ff06f          	j	4ec <__neorv32_rte_core+0x7c>
 5b8:	800007b7          	lui	a5,0x80000
 5bc:	0147a783          	lw	a5,20(a5) # 80000014 <__ctr0_io_space_begin+0x80000214>
 5c0:	f2dff06f          	j	4ec <__neorv32_rte_core+0x7c>
 5c4:	800007b7          	lui	a5,0x80000
 5c8:	0187a783          	lw	a5,24(a5) # 80000018 <__ctr0_io_space_begin+0x80000218>
 5cc:	f21ff06f          	j	4ec <__neorv32_rte_core+0x7c>
 5d0:	800007b7          	lui	a5,0x80000
 5d4:	01c7a783          	lw	a5,28(a5) # 8000001c <__ctr0_io_space_begin+0x8000021c>
 5d8:	f15ff06f          	j	4ec <__neorv32_rte_core+0x7c>
 5dc:	800007b7          	lui	a5,0x80000
 5e0:	0207a783          	lw	a5,32(a5) # 80000020 <__ctr0_io_space_begin+0x80000220>
 5e4:	f09ff06f          	j	4ec <__neorv32_rte_core+0x7c>
 5e8:	800007b7          	lui	a5,0x80000
 5ec:	0247a783          	lw	a5,36(a5) # 80000024 <__ctr0_io_space_begin+0x80000224>
 5f0:	efdff06f          	j	4ec <__neorv32_rte_core+0x7c>
 5f4:	800007b7          	lui	a5,0x80000
 5f8:	0287a783          	lw	a5,40(a5) # 80000028 <__ctr0_io_space_begin+0x80000228>
 5fc:	ef1ff06f          	j	4ec <__neorv32_rte_core+0x7c>
 600:	800007b7          	lui	a5,0x80000
 604:	02c7a783          	lw	a5,44(a5) # 8000002c <__ctr0_io_space_begin+0x8000022c>
 608:	ee5ff06f          	j	4ec <__neorv32_rte_core+0x7c>
 60c:	800007b7          	lui	a5,0x80000
 610:	0307a783          	lw	a5,48(a5) # 80000030 <__ctr0_io_space_begin+0x80000230>
 614:	ed9ff06f          	j	4ec <__neorv32_rte_core+0x7c>
 618:	800007b7          	lui	a5,0x80000
 61c:	0347a783          	lw	a5,52(a5) # 80000034 <__ctr0_io_space_begin+0x80000234>
 620:	ecdff06f          	j	4ec <__neorv32_rte_core+0x7c>
 624:	800007b7          	lui	a5,0x80000
 628:	0387a783          	lw	a5,56(a5) # 80000038 <__ctr0_io_space_begin+0x80000238>
 62c:	ec1ff06f          	j	4ec <__neorv32_rte_core+0x7c>
 630:	800007b7          	lui	a5,0x80000
 634:	03c7a783          	lw	a5,60(a5) # 8000003c <__ctr0_io_space_begin+0x8000023c>
 638:	eb5ff06f          	j	4ec <__neorv32_rte_core+0x7c>
 63c:	800007b7          	lui	a5,0x80000
 640:	0407a783          	lw	a5,64(a5) # 80000040 <__ctr0_io_space_begin+0x80000240>
 644:	ea9ff06f          	j	4ec <__neorv32_rte_core+0x7c>
 648:	8441a783          	lw	a5,-1980(gp) # 80000044 <__neorv32_rte_vector_lut+0x44>
 64c:	ea1ff06f          	j	4ec <__neorv32_rte_core+0x7c>
 650:	8481a783          	lw	a5,-1976(gp) # 80000048 <__neorv32_rte_vector_lut+0x48>
 654:	e99ff06f          	j	4ec <__neorv32_rte_core+0x7c>
 658:	84c1a783          	lw	a5,-1972(gp) # 8000004c <__neorv32_rte_vector_lut+0x4c>
 65c:	e91ff06f          	j	4ec <__neorv32_rte_core+0x7c>
 660:	8501a783          	lw	a5,-1968(gp) # 80000050 <__neorv32_rte_vector_lut+0x50>
 664:	e89ff06f          	j	4ec <__neorv32_rte_core+0x7c>
 668:	8541a783          	lw	a5,-1964(gp) # 80000054 <__neorv32_rte_vector_lut+0x54>
 66c:	e81ff06f          	j	4ec <__neorv32_rte_core+0x7c>
 670:	8581a783          	lw	a5,-1960(gp) # 80000058 <__neorv32_rte_vector_lut+0x58>
 674:	e79ff06f          	j	4ec <__neorv32_rte_core+0x7c>
 678:	85c1a783          	lw	a5,-1956(gp) # 8000005c <__neorv32_rte_vector_lut+0x5c>
 67c:	e71ff06f          	j	4ec <__neorv32_rte_core+0x7c>
 680:	8601a783          	lw	a5,-1952(gp) # 80000060 <__neorv32_rte_vector_lut+0x60>
 684:	e69ff06f          	j	4ec <__neorv32_rte_core+0x7c>
 688:	8641a783          	lw	a5,-1948(gp) # 80000064 <__neorv32_rte_vector_lut+0x64>
 68c:	e61ff06f          	j	4ec <__neorv32_rte_core+0x7c>
 690:	8681a783          	lw	a5,-1944(gp) # 80000068 <__neorv32_rte_vector_lut+0x68>
 694:	e59ff06f          	j	4ec <__neorv32_rte_core+0x7c>
 698:	86c1a783          	lw	a5,-1940(gp) # 8000006c <__neorv32_rte_vector_lut+0x6c>
 69c:	e51ff06f          	j	4ec <__neorv32_rte_core+0x7c>
 6a0:	8701a783          	lw	a5,-1936(gp) # 80000070 <__neorv32_rte_vector_lut+0x70>
 6a4:	e49ff06f          	j	4ec <__neorv32_rte_core+0x7c>
 6a8:	0000                	.2byte	0x0
 6aa:	0000                	.2byte	0x0
 6ac:	0000                	.2byte	0x0
 6ae:	0000                	.2byte	0x0

000006b0 <__neorv32_rte_print_hex_word>:
 6b0:	fe010113          	addi	sp,sp,-32
 6b4:	01212823          	sw	s2,16(sp)
 6b8:	00050913          	mv	s2,a0
 6bc:	00001537          	lui	a0,0x1
 6c0:	00912a23          	sw	s1,20(sp)
 6c4:	cf050513          	addi	a0,a0,-784 # cf0 <__etext+0xe4>
 6c8:	000014b7          	lui	s1,0x1
 6cc:	00812c23          	sw	s0,24(sp)
 6d0:	01312623          	sw	s3,12(sp)
 6d4:	00112e23          	sw	ra,28(sp)
 6d8:	01c00413          	li	s0,28
 6dc:	374000ef          	jal	ra,a50 <neorv32_uart0_print>
 6e0:	ee448493          	addi	s1,s1,-284 # ee4 <hex_symbols.0>
 6e4:	ffc00993          	li	s3,-4
 6e8:	008957b3          	srl	a5,s2,s0
 6ec:	00f7f793          	andi	a5,a5,15
 6f0:	00f487b3          	add	a5,s1,a5
 6f4:	0007c503          	lbu	a0,0(a5)
 6f8:	ffc40413          	addi	s0,s0,-4
 6fc:	33c000ef          	jal	ra,a38 <neorv32_uart0_putc>
 700:	ff3414e3          	bne	s0,s3,6e8 <__neorv32_rte_print_hex_word+0x38>
 704:	01c12083          	lw	ra,28(sp)
 708:	01812403          	lw	s0,24(sp)
 70c:	01412483          	lw	s1,20(sp)
 710:	01012903          	lw	s2,16(sp)
 714:	00c12983          	lw	s3,12(sp)
 718:	02010113          	addi	sp,sp,32
 71c:	00008067          	ret

00000720 <__neorv32_rte_debug_exc_handler>:
 720:	ff010113          	addi	sp,sp,-16
 724:	00112623          	sw	ra,12(sp)
 728:	00812423          	sw	s0,8(sp)
 72c:	00912223          	sw	s1,4(sp)
 730:	24c000ef          	jal	ra,97c <neorv32_uart0_available>
 734:	1a050e63          	beqz	a0,8f0 <__neorv32_rte_debug_exc_handler+0x1d0>
 738:	00001537          	lui	a0,0x1
 73c:	cf450513          	addi	a0,a0,-780 # cf4 <__etext+0xe8>
 740:	310000ef          	jal	ra,a50 <neorv32_uart0_print>
 744:	34202473          	csrr	s0,mcause
 748:	00900713          	li	a4,9
 74c:	00f47793          	andi	a5,s0,15
 750:	03078493          	addi	s1,a5,48
 754:	00f77463          	bgeu	a4,a5,75c <__neorv32_rte_debug_exc_handler+0x3c>
 758:	05778493          	addi	s1,a5,87
 75c:	00b00793          	li	a5,11
 760:	0087ee63          	bltu	a5,s0,77c <__neorv32_rte_debug_exc_handler+0x5c>
 764:	00001737          	lui	a4,0x1
 768:	00241793          	slli	a5,s0,0x2
 76c:	eb470713          	addi	a4,a4,-332 # eb4 <__etext+0x2a8>
 770:	00e787b3          	add	a5,a5,a4
 774:	0007a783          	lw	a5,0(a5)
 778:	00078067          	jr	a5
 77c:	800007b7          	lui	a5,0x80000
 780:	00b78713          	addi	a4,a5,11 # 8000000b <__ctr0_io_space_begin+0x8000020b>
 784:	14e40463          	beq	s0,a4,8cc <__neorv32_rte_debug_exc_handler+0x1ac>
 788:	02876663          	bltu	a4,s0,7b4 <__neorv32_rte_debug_exc_handler+0x94>
 78c:	00378713          	addi	a4,a5,3
 790:	12e40263          	beq	s0,a4,8b4 <__neorv32_rte_debug_exc_handler+0x194>
 794:	00778793          	addi	a5,a5,7
 798:	12f40463          	beq	s0,a5,8c0 <__neorv32_rte_debug_exc_handler+0x1a0>
 79c:	00001537          	lui	a0,0x1
 7a0:	e5450513          	addi	a0,a0,-428 # e54 <__etext+0x248>
 7a4:	2ac000ef          	jal	ra,a50 <neorv32_uart0_print>
 7a8:	00040513          	mv	a0,s0
 7ac:	f05ff0ef          	jal	ra,6b0 <__neorv32_rte_print_hex_word>
 7b0:	0280006f          	j	7d8 <__neorv32_rte_debug_exc_handler+0xb8>
 7b4:	ff07c793          	xori	a5,a5,-16
 7b8:	00f407b3          	add	a5,s0,a5
 7bc:	00f00713          	li	a4,15
 7c0:	fcf76ee3          	bltu	a4,a5,79c <__neorv32_rte_debug_exc_handler+0x7c>
 7c4:	00001537          	lui	a0,0x1
 7c8:	e4450513          	addi	a0,a0,-444 # e44 <__etext+0x238>
 7cc:	284000ef          	jal	ra,a50 <neorv32_uart0_print>
 7d0:	00048513          	mv	a0,s1
 7d4:	264000ef          	jal	ra,a38 <neorv32_uart0_putc>
 7d8:	00001537          	lui	a0,0x1
 7dc:	e9850513          	addi	a0,a0,-360 # e98 <__etext+0x28c>
 7e0:	270000ef          	jal	ra,a50 <neorv32_uart0_print>
 7e4:	34002573          	csrr	a0,mscratch
 7e8:	ec9ff0ef          	jal	ra,6b0 <__neorv32_rte_print_hex_word>
 7ec:	00001537          	lui	a0,0x1
 7f0:	ea050513          	addi	a0,a0,-352 # ea0 <__etext+0x294>
 7f4:	25c000ef          	jal	ra,a50 <neorv32_uart0_print>
 7f8:	34302573          	csrr	a0,mtval
 7fc:	eb5ff0ef          	jal	ra,6b0 <__neorv32_rte_print_hex_word>
 800:	00812403          	lw	s0,8(sp)
 804:	00c12083          	lw	ra,12(sp)
 808:	00412483          	lw	s1,4(sp)
 80c:	00001537          	lui	a0,0x1
 810:	eac50513          	addi	a0,a0,-340 # eac <__etext+0x2a0>
 814:	01010113          	addi	sp,sp,16
 818:	2380006f          	j	a50 <neorv32_uart0_print>
 81c:	00001537          	lui	a0,0x1
 820:	cfc50513          	addi	a0,a0,-772 # cfc <__etext+0xf0>
 824:	22c000ef          	jal	ra,a50 <neorv32_uart0_print>
 828:	fb1ff06f          	j	7d8 <__neorv32_rte_debug_exc_handler+0xb8>
 82c:	00001537          	lui	a0,0x1
 830:	d1c50513          	addi	a0,a0,-740 # d1c <__etext+0x110>
 834:	21c000ef          	jal	ra,a50 <neorv32_uart0_print>
 838:	f7c02783          	lw	a5,-132(zero) # ffffff7c <__ctr0_io_space_begin+0x17c>
 83c:	0a07d463          	bgez	a5,8e4 <__neorv32_rte_debug_exc_handler+0x1c4>
 840:	0017f793          	andi	a5,a5,1
 844:	08078a63          	beqz	a5,8d8 <__neorv32_rte_debug_exc_handler+0x1b8>
 848:	00001537          	lui	a0,0x1
 84c:	e6c50513          	addi	a0,a0,-404 # e6c <__etext+0x260>
 850:	fd5ff06f          	j	824 <__neorv32_rte_debug_exc_handler+0x104>
 854:	00001537          	lui	a0,0x1
 858:	d3850513          	addi	a0,a0,-712 # d38 <__etext+0x12c>
 85c:	fc9ff06f          	j	824 <__neorv32_rte_debug_exc_handler+0x104>
 860:	00001537          	lui	a0,0x1
 864:	d4c50513          	addi	a0,a0,-692 # d4c <__etext+0x140>
 868:	fbdff06f          	j	824 <__neorv32_rte_debug_exc_handler+0x104>
 86c:	00001537          	lui	a0,0x1
 870:	d5850513          	addi	a0,a0,-680 # d58 <__etext+0x14c>
 874:	fb1ff06f          	j	824 <__neorv32_rte_debug_exc_handler+0x104>
 878:	00001537          	lui	a0,0x1
 87c:	d7050513          	addi	a0,a0,-656 # d70 <__etext+0x164>
 880:	fb5ff06f          	j	834 <__neorv32_rte_debug_exc_handler+0x114>
 884:	00001537          	lui	a0,0x1
 888:	d8450513          	addi	a0,a0,-636 # d84 <__etext+0x178>
 88c:	f99ff06f          	j	824 <__neorv32_rte_debug_exc_handler+0x104>
 890:	00001537          	lui	a0,0x1
 894:	da050513          	addi	a0,a0,-608 # da0 <__etext+0x194>
 898:	f9dff06f          	j	834 <__neorv32_rte_debug_exc_handler+0x114>
 89c:	00001537          	lui	a0,0x1
 8a0:	db450513          	addi	a0,a0,-588 # db4 <__etext+0x1a8>
 8a4:	f81ff06f          	j	824 <__neorv32_rte_debug_exc_handler+0x104>
 8a8:	00001537          	lui	a0,0x1
 8ac:	dd450513          	addi	a0,a0,-556 # dd4 <__etext+0x1c8>
 8b0:	f75ff06f          	j	824 <__neorv32_rte_debug_exc_handler+0x104>
 8b4:	00001537          	lui	a0,0x1
 8b8:	df450513          	addi	a0,a0,-524 # df4 <__etext+0x1e8>
 8bc:	f69ff06f          	j	824 <__neorv32_rte_debug_exc_handler+0x104>
 8c0:	00001537          	lui	a0,0x1
 8c4:	e1050513          	addi	a0,a0,-496 # e10 <__etext+0x204>
 8c8:	f5dff06f          	j	824 <__neorv32_rte_debug_exc_handler+0x104>
 8cc:	00001537          	lui	a0,0x1
 8d0:	e2850513          	addi	a0,a0,-472 # e28 <__etext+0x21c>
 8d4:	f51ff06f          	j	824 <__neorv32_rte_debug_exc_handler+0x104>
 8d8:	00001537          	lui	a0,0x1
 8dc:	e7c50513          	addi	a0,a0,-388 # e7c <__etext+0x270>
 8e0:	f45ff06f          	j	824 <__neorv32_rte_debug_exc_handler+0x104>
 8e4:	00001537          	lui	a0,0x1
 8e8:	e8c50513          	addi	a0,a0,-372 # e8c <__etext+0x280>
 8ec:	f39ff06f          	j	824 <__neorv32_rte_debug_exc_handler+0x104>
 8f0:	00c12083          	lw	ra,12(sp)
 8f4:	00812403          	lw	s0,8(sp)
 8f8:	00412483          	lw	s1,4(sp)
 8fc:	01010113          	addi	sp,sp,16
 900:	00008067          	ret

00000904 <neorv32_rte_exception_uninstall>:
 904:	01f00793          	li	a5,31
 908:	02a7e263          	bltu	a5,a0,92c <neorv32_rte_exception_uninstall+0x28>
 90c:	800007b7          	lui	a5,0x80000
 910:	00251513          	slli	a0,a0,0x2
 914:	00078793          	mv	a5,a5
 918:	00a787b3          	add	a5,a5,a0
 91c:	72000713          	li	a4,1824
 920:	00e7a023          	sw	a4,0(a5) # 80000000 <__ctr0_io_space_begin+0x80000200>
 924:	00000513          	li	a0,0
 928:	00008067          	ret
 92c:	00100513          	li	a0,1
 930:	00008067          	ret

00000934 <neorv32_rte_setup>:
 934:	ff010113          	addi	sp,sp,-16
 938:	00112623          	sw	ra,12(sp)
 93c:	00812423          	sw	s0,8(sp)
 940:	00912223          	sw	s1,4(sp)
 944:	47000793          	li	a5,1136
 948:	30579073          	csrw	mtvec,a5
 94c:	00000413          	li	s0,0
 950:	01d00493          	li	s1,29
 954:	00040513          	mv	a0,s0
 958:	00140413          	addi	s0,s0,1
 95c:	0ff47413          	zext.b	s0,s0
 960:	fa5ff0ef          	jal	ra,904 <neorv32_rte_exception_uninstall>
 964:	fe9418e3          	bne	s0,s1,954 <neorv32_rte_setup+0x20>
 968:	00c12083          	lw	ra,12(sp)
 96c:	00812403          	lw	s0,8(sp)
 970:	00412483          	lw	s1,4(sp)
 974:	01010113          	addi	sp,sp,16
 978:	00008067          	ret

0000097c <neorv32_uart0_available>:
 97c:	fe802503          	lw	a0,-24(zero) # ffffffe8 <__ctr0_io_space_begin+0x1e8>
 980:	01255513          	srli	a0,a0,0x12
 984:	00157513          	andi	a0,a0,1
 988:	00008067          	ret

0000098c <neorv32_uart0_setup>:
 98c:	ff010113          	addi	sp,sp,-16
 990:	00812423          	sw	s0,8(sp)
 994:	00912223          	sw	s1,4(sp)
 998:	00112623          	sw	ra,12(sp)
 99c:	fa002023          	sw	zero,-96(zero) # ffffffa0 <__ctr0_io_space_begin+0x1a0>
 9a0:	fe002783          	lw	a5,-32(zero) # ffffffe0 <__ctr0_io_space_begin+0x1e0>
 9a4:	00058413          	mv	s0,a1
 9a8:	00151593          	slli	a1,a0,0x1
 9ac:	00078513          	mv	a0,a5
 9b0:	00060493          	mv	s1,a2
 9b4:	1ac000ef          	jal	ra,b60 <__hidden___udivsi3>
 9b8:	01051513          	slli	a0,a0,0x10
 9bc:	000017b7          	lui	a5,0x1
 9c0:	01055513          	srli	a0,a0,0x10
 9c4:	00000713          	li	a4,0
 9c8:	ffe78793          	addi	a5,a5,-2 # ffe <__crt0_copy_data_src_begin+0x10a>
 9cc:	04a7e463          	bltu	a5,a0,a14 <neorv32_uart0_setup+0x88>
 9d0:	0034f493          	andi	s1,s1,3
 9d4:	01449493          	slli	s1,s1,0x14
 9d8:	00347413          	andi	s0,s0,3
 9dc:	fff50793          	addi	a5,a0,-1
 9e0:	0097e7b3          	or	a5,a5,s1
 9e4:	01641413          	slli	s0,s0,0x16
 9e8:	0087e7b3          	or	a5,a5,s0
 9ec:	01871713          	slli	a4,a4,0x18
 9f0:	00c12083          	lw	ra,12(sp)
 9f4:	00812403          	lw	s0,8(sp)
 9f8:	00e7e7b3          	or	a5,a5,a4
 9fc:	10000737          	lui	a4,0x10000
 a00:	00e7e7b3          	or	a5,a5,a4
 a04:	faf02023          	sw	a5,-96(zero) # ffffffa0 <__ctr0_io_space_begin+0x1a0>
 a08:	00412483          	lw	s1,4(sp)
 a0c:	01010113          	addi	sp,sp,16
 a10:	00008067          	ret
 a14:	ffe70693          	addi	a3,a4,-2 # ffffffe <__crt0_copy_data_src_begin+0xffff10a>
 a18:	0fd6f693          	andi	a3,a3,253
 a1c:	00069a63          	bnez	a3,a30 <neorv32_uart0_setup+0xa4>
 a20:	00355513          	srli	a0,a0,0x3
 a24:	00170713          	addi	a4,a4,1
 a28:	0ff77713          	zext.b	a4,a4
 a2c:	fa1ff06f          	j	9cc <neorv32_uart0_setup+0x40>
 a30:	00155513          	srli	a0,a0,0x1
 a34:	ff1ff06f          	j	a24 <neorv32_uart0_setup+0x98>

00000a38 <neorv32_uart0_putc>:
 a38:	00040737          	lui	a4,0x40
 a3c:	fa002783          	lw	a5,-96(zero) # ffffffa0 <__ctr0_io_space_begin+0x1a0>
 a40:	00e7f7b3          	and	a5,a5,a4
 a44:	fe079ce3          	bnez	a5,a3c <neorv32_uart0_putc+0x4>
 a48:	faa02223          	sw	a0,-92(zero) # ffffffa4 <__ctr0_io_space_begin+0x1a4>
 a4c:	00008067          	ret

00000a50 <neorv32_uart0_print>:
 a50:	ff010113          	addi	sp,sp,-16
 a54:	00812423          	sw	s0,8(sp)
 a58:	01212023          	sw	s2,0(sp)
 a5c:	00112623          	sw	ra,12(sp)
 a60:	00912223          	sw	s1,4(sp)
 a64:	00050413          	mv	s0,a0
 a68:	00a00913          	li	s2,10
 a6c:	00044483          	lbu	s1,0(s0)
 a70:	00140413          	addi	s0,s0,1
 a74:	00049e63          	bnez	s1,a90 <neorv32_uart0_print+0x40>
 a78:	00c12083          	lw	ra,12(sp)
 a7c:	00812403          	lw	s0,8(sp)
 a80:	00412483          	lw	s1,4(sp)
 a84:	00012903          	lw	s2,0(sp)
 a88:	01010113          	addi	sp,sp,16
 a8c:	00008067          	ret
 a90:	01249663          	bne	s1,s2,a9c <neorv32_uart0_print+0x4c>
 a94:	00d00513          	li	a0,13
 a98:	fa1ff0ef          	jal	ra,a38 <neorv32_uart0_putc>
 a9c:	00048513          	mv	a0,s1
 aa0:	f99ff0ef          	jal	ra,a38 <neorv32_uart0_putc>
 aa4:	fc9ff06f          	j	a6c <neorv32_uart0_print+0x1c>

00000aa8 <__mulsi3>:
 aa8:	00050613          	mv	a2,a0
 aac:	00000513          	li	a0,0
 ab0:	0015f693          	andi	a3,a1,1
 ab4:	00068463          	beqz	a3,abc <__mulsi3+0x14>
 ab8:	00c50533          	add	a0,a0,a2
 abc:	0015d593          	srli	a1,a1,0x1
 ac0:	00161613          	slli	a2,a2,0x1
 ac4:	fe0596e3          	bnez	a1,ab0 <__mulsi3+0x8>
 ac8:	00008067          	ret

00000acc <__muldi3>:
 acc:	00050e13          	mv	t3,a0
 ad0:	ff010113          	addi	sp,sp,-16
 ad4:	00068313          	mv	t1,a3
 ad8:	00112623          	sw	ra,12(sp)
 adc:	00060513          	mv	a0,a2
 ae0:	000e0893          	mv	a7,t3
 ae4:	00060693          	mv	a3,a2
 ae8:	00000713          	li	a4,0
 aec:	00000793          	li	a5,0
 af0:	00000813          	li	a6,0
 af4:	0016fe93          	andi	t4,a3,1
 af8:	00171613          	slli	a2,a4,0x1
 afc:	000e8a63          	beqz	t4,b10 <__muldi3+0x44>
 b00:	01088833          	add	a6,a7,a6
 b04:	00e787b3          	add	a5,a5,a4
 b08:	01183733          	sltu	a4,a6,a7
 b0c:	00f707b3          	add	a5,a4,a5
 b10:	01f8d713          	srli	a4,a7,0x1f
 b14:	0016d693          	srli	a3,a3,0x1
 b18:	00e66733          	or	a4,a2,a4
 b1c:	00189893          	slli	a7,a7,0x1
 b20:	fc069ae3          	bnez	a3,af4 <__muldi3+0x28>
 b24:	00058663          	beqz	a1,b30 <__muldi3+0x64>
 b28:	f81ff0ef          	jal	ra,aa8 <__mulsi3>
 b2c:	00a787b3          	add	a5,a5,a0
 b30:	00030a63          	beqz	t1,b44 <__muldi3+0x78>
 b34:	000e0513          	mv	a0,t3
 b38:	00030593          	mv	a1,t1
 b3c:	f6dff0ef          	jal	ra,aa8 <__mulsi3>
 b40:	00f507b3          	add	a5,a0,a5
 b44:	00c12083          	lw	ra,12(sp)
 b48:	00080513          	mv	a0,a6
 b4c:	00078593          	mv	a1,a5
 b50:	01010113          	addi	sp,sp,16
 b54:	00008067          	ret

00000b58 <__divsi3>:
 b58:	06054063          	bltz	a0,bb8 <__umodsi3+0x10>
 b5c:	0605c663          	bltz	a1,bc8 <__umodsi3+0x20>

00000b60 <__hidden___udivsi3>:
 b60:	00058613          	mv	a2,a1
 b64:	00050593          	mv	a1,a0
 b68:	fff00513          	li	a0,-1
 b6c:	02060c63          	beqz	a2,ba4 <__hidden___udivsi3+0x44>
 b70:	00100693          	li	a3,1
 b74:	00b67a63          	bgeu	a2,a1,b88 <__hidden___udivsi3+0x28>
 b78:	00c05863          	blez	a2,b88 <__hidden___udivsi3+0x28>
 b7c:	00161613          	slli	a2,a2,0x1
 b80:	00169693          	slli	a3,a3,0x1
 b84:	feb66ae3          	bltu	a2,a1,b78 <__hidden___udivsi3+0x18>
 b88:	00000513          	li	a0,0
 b8c:	00c5e663          	bltu	a1,a2,b98 <__hidden___udivsi3+0x38>
 b90:	40c585b3          	sub	a1,a1,a2
 b94:	00d56533          	or	a0,a0,a3
 b98:	0016d693          	srli	a3,a3,0x1
 b9c:	00165613          	srli	a2,a2,0x1
 ba0:	fe0696e3          	bnez	a3,b8c <__hidden___udivsi3+0x2c>
 ba4:	00008067          	ret

00000ba8 <__umodsi3>:
 ba8:	00008293          	mv	t0,ra
 bac:	fb5ff0ef          	jal	ra,b60 <__hidden___udivsi3>
 bb0:	00058513          	mv	a0,a1
 bb4:	00028067          	jr	t0
 bb8:	40a00533          	neg	a0,a0
 bbc:	00b04863          	bgtz	a1,bcc <__umodsi3+0x24>
 bc0:	40b005b3          	neg	a1,a1
 bc4:	f9dff06f          	j	b60 <__hidden___udivsi3>
 bc8:	40b005b3          	neg	a1,a1
 bcc:	00008293          	mv	t0,ra
 bd0:	f91ff0ef          	jal	ra,b60 <__hidden___udivsi3>
 bd4:	40a00533          	neg	a0,a0
 bd8:	00028067          	jr	t0

00000bdc <__modsi3>:
 bdc:	00008293          	mv	t0,ra
 be0:	0005ca63          	bltz	a1,bf4 <__modsi3+0x18>
 be4:	00054c63          	bltz	a0,bfc <__modsi3+0x20>
 be8:	f79ff0ef          	jal	ra,b60 <__hidden___udivsi3>
 bec:	00058513          	mv	a0,a1
 bf0:	00028067          	jr	t0
 bf4:	40b005b3          	neg	a1,a1
 bf8:	fe0558e3          	bgez	a0,be8 <__modsi3+0xc>
 bfc:	40a00533          	neg	a0,a0
 c00:	f61ff0ef          	jal	ra,b60 <__hidden___udivsi3>
 c04:	40b00533          	neg	a0,a1
 c08:	00028067          	jr	t0
