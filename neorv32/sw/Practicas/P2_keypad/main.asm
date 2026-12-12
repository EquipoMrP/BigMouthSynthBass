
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
  e0:	13058593          	addi	a1,a1,304 # 120c <__crt0_copy_data_src_begin>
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
 190:	b0050513          	addi	a0,a0,-1280 # 4b00 <__crt0_copy_data_src_begin+0x38f4>
 194:	00112623          	sw	ra,12(sp)
 198:	139000ef          	jal	ra,ad0 <neorv32_uart0_setup>
 19c:	224000ef          	jal	ra,3c0 <neorv32_gpio_available>
 1a0:	00050c63          	beqz	a0,1b8 <main+0x38>
 1a4:	790000ef          	jal	ra,934 <neorv32_rte_setup>
 1a8:	00001537          	lui	a0,0x1
 1ac:	f1c50513          	addi	a0,a0,-228 # f1c <__etext+0x3c>
 1b0:	1e5000ef          	jal	ra,b94 <neorv32_uart0_print>
 1b4:	04c000ef          	jal	ra,200 <keypad_demo>
 1b8:	00001537          	lui	a0,0x1
 1bc:	ef850513          	addi	a0,a0,-264 # ef8 <__etext+0x18>
 1c0:	1d5000ef          	jal	ra,b94 <neorv32_uart0_print>
 1c4:	00c12083          	lw	ra,12(sp)
 1c8:	00100513          	li	a0,1
 1cc:	01010113          	addi	sp,sp,16
 1d0:	00008067          	ret

000001d4 <translateKey>:
 1d4:	00259593          	slli	a1,a1,0x2
 1d8:	00a58533          	add	a0,a1,a0
 1dc:	00f00793          	li	a5,15
 1e0:	00a7ec63          	bltu	a5,a0,1f8 <translateKey+0x24>
 1e4:	000017b7          	lui	a5,0x1
 1e8:	f3478793          	addi	a5,a5,-204 # f34 <CSWTCH.1>
 1ec:	00a787b3          	add	a5,a5,a0
 1f0:	0007c503          	lbu	a0,0(a5)
 1f4:	00008067          	ret
 1f8:	02d00513          	li	a0,45
 1fc:	00008067          	ret

00000200 <keypad_demo>:
 200:	fe010113          	addi	sp,sp,-32
 204:	00000593          	li	a1,0
 208:	00000513          	li	a0,0
 20c:	00112e23          	sw	ra,28(sp)
 210:	01312623          	sw	s3,12(sp)
 214:	01412423          	sw	s4,8(sp)
 218:	01512223          	sw	s5,4(sp)
 21c:	00812c23          	sw	s0,24(sp)
 220:	00912a23          	sw	s1,20(sp)
 224:	01212823          	sw	s2,16(sp)
 228:	230000ef          	jal	ra,458 <neorv32_gpio_port_set>
 22c:	00000513          	li	a0,0
 230:	1a0000ef          	jal	ra,3d0 <neorv32_gpio_pin_set>
 234:	00100513          	li	a0,1
 238:	198000ef          	jal	ra,3d0 <neorv32_gpio_pin_set>
 23c:	00200513          	li	a0,2
 240:	190000ef          	jal	ra,3d0 <neorv32_gpio_pin_set>
 244:	00300513          	li	a0,3
 248:	188000ef          	jal	ra,3d0 <neorv32_gpio_pin_set>
 24c:	00000993          	li	s3,0
 250:	00400a13          	li	s4,4
 254:	00001ab7          	lui	s5,0x1
 258:	01400513          	li	a0,20
 25c:	0a8000ef          	jal	ra,304 <neorv32_cpu_delay_ms>
 260:	00000413          	li	s0,0
 264:	00000493          	li	s1,0
 268:	00048513          	mv	a0,s1
 26c:	194000ef          	jal	ra,400 <neorv32_gpio_pin_clr>
 270:	00100513          	li	a0,1
 274:	090000ef          	jal	ra,304 <neorv32_cpu_delay_ms>
 278:	00000913          	li	s2,0
 27c:	00090513          	mv	a0,s2
 280:	1b4000ef          	jal	ra,434 <neorv32_gpio_pin_get>
 284:	02051663          	bnez	a0,2b0 <keypad_demo+0xb0>
 288:	00048593          	mv	a1,s1
 28c:	00090513          	mv	a0,s2
 290:	f45ff0ef          	jal	ra,1d4 <translateKey>
 294:	00050413          	mv	s0,a0
 298:	01350c63          	beq	a0,s3,2b0 <keypad_demo+0xb0>
 29c:	00050a63          	beqz	a0,2b0 <keypad_demo+0xb0>
 2a0:	00050593          	mv	a1,a0
 2a4:	ee0a8513          	addi	a0,s5,-288 # ee0 <__etext>
 2a8:	145000ef          	jal	ra,bec <neorv32_uart0_printf>
 2ac:	00040993          	mv	s3,s0
 2b0:	00190913          	addi	s2,s2,1
 2b4:	fd4914e3          	bne	s2,s4,27c <keypad_demo+0x7c>
 2b8:	00048513          	mv	a0,s1
 2bc:	00148493          	addi	s1,s1,1
 2c0:	110000ef          	jal	ra,3d0 <neorv32_gpio_pin_set>
 2c4:	fb4492e3          	bne	s1,s4,268 <keypad_demo+0x68>
 2c8:	00040463          	beqz	s0,2d0 <keypad_demo+0xd0>
 2cc:	00098413          	mv	s0,s3
 2d0:	00040993          	mv	s3,s0
 2d4:	f85ff06f          	j	258 <keypad_demo+0x58>

000002d8 <neorv32_cpu_get_systime>:
 2d8:	ff010113          	addi	sp,sp,-16
 2dc:	c81026f3          	rdtimeh	a3
 2e0:	c0102773          	rdtime	a4
 2e4:	c81027f3          	rdtimeh	a5
 2e8:	fed79ae3          	bne	a5,a3,2dc <neorv32_cpu_get_systime+0x4>
 2ec:	00e12023          	sw	a4,0(sp)
 2f0:	00f12223          	sw	a5,4(sp)
 2f4:	00012503          	lw	a0,0(sp)
 2f8:	00412583          	lw	a1,4(sp)
 2fc:	01010113          	addi	sp,sp,16
 300:	00008067          	ret

00000304 <neorv32_cpu_delay_ms>:
 304:	fd010113          	addi	sp,sp,-48
 308:	00a12623          	sw	a0,12(sp)
 30c:	fe002503          	lw	a0,-32(zero) # ffffffe0 <__ctr0_io_space_begin+0x1e0>
 310:	3e800593          	li	a1,1000
 314:	02112623          	sw	ra,44(sp)
 318:	02812423          	sw	s0,40(sp)
 31c:	02912223          	sw	s1,36(sp)
 320:	03212023          	sw	s2,32(sp)
 324:	01312e23          	sw	s3,28(sp)
 328:	30d000ef          	jal	ra,e34 <__hidden___udivsi3>
 32c:	00c12603          	lw	a2,12(sp)
 330:	00000693          	li	a3,0
 334:	00000593          	li	a1,0
 338:	269000ef          	jal	ra,da0 <__muldi3>
 33c:	00050413          	mv	s0,a0
 340:	00058993          	mv	s3,a1
 344:	f95ff0ef          	jal	ra,2d8 <neorv32_cpu_get_systime>
 348:	00058913          	mv	s2,a1
 34c:	00050493          	mv	s1,a0
 350:	f89ff0ef          	jal	ra,2d8 <neorv32_cpu_get_systime>
 354:	00b96663          	bltu	s2,a1,360 <neorv32_cpu_delay_ms+0x5c>
 358:	05259263          	bne	a1,s2,39c <neorv32_cpu_delay_ms+0x98>
 35c:	04a4f063          	bgeu	s1,a0,39c <neorv32_cpu_delay_ms+0x98>
 360:	008484b3          	add	s1,s1,s0
 364:	0084b433          	sltu	s0,s1,s0
 368:	01390933          	add	s2,s2,s3
 36c:	01240433          	add	s0,s0,s2
 370:	f69ff0ef          	jal	ra,2d8 <neorv32_cpu_get_systime>
 374:	fe85eee3          	bltu	a1,s0,370 <neorv32_cpu_delay_ms+0x6c>
 378:	00b41463          	bne	s0,a1,380 <neorv32_cpu_delay_ms+0x7c>
 37c:	fe956ae3          	bltu	a0,s1,370 <neorv32_cpu_delay_ms+0x6c>
 380:	02c12083          	lw	ra,44(sp)
 384:	02812403          	lw	s0,40(sp)
 388:	02412483          	lw	s1,36(sp)
 38c:	02012903          	lw	s2,32(sp)
 390:	01c12983          	lw	s3,28(sp)
 394:	03010113          	addi	sp,sp,48
 398:	00008067          	ret
 39c:	01c99993          	slli	s3,s3,0x1c
 3a0:	00445413          	srli	s0,s0,0x4
 3a4:	0089e433          	or	s0,s3,s0

000003a8 <__neorv32_cpu_delay_ms_start>:
 3a8:	00040a63          	beqz	s0,3bc <__neorv32_cpu_delay_ms_end>
 3ac:	00040863          	beqz	s0,3bc <__neorv32_cpu_delay_ms_end>
 3b0:	fff40413          	addi	s0,s0,-1
 3b4:	00000013          	nop
 3b8:	ff1ff06f          	j	3a8 <__neorv32_cpu_delay_ms_start>

000003bc <__neorv32_cpu_delay_ms_end>:
 3bc:	fc5ff06f          	j	380 <neorv32_cpu_delay_ms+0x7c>

000003c0 <neorv32_gpio_available>:
 3c0:	fe802503          	lw	a0,-24(zero) # ffffffe8 <__ctr0_io_space_begin+0x1e8>
 3c4:	01055513          	srli	a0,a0,0x10
 3c8:	00157513          	andi	a0,a0,1
 3cc:	00008067          	ret

000003d0 <neorv32_gpio_pin_set>:
 3d0:	00100793          	li	a5,1
 3d4:	01f00713          	li	a4,31
 3d8:	00a797b3          	sll	a5,a5,a0
 3dc:	00a74a63          	blt	a4,a0,3f0 <neorv32_gpio_pin_set+0x20>
 3e0:	fc802703          	lw	a4,-56(zero) # ffffffc8 <__ctr0_io_space_begin+0x1c8>
 3e4:	00f767b3          	or	a5,a4,a5
 3e8:	fcf02423          	sw	a5,-56(zero) # ffffffc8 <__ctr0_io_space_begin+0x1c8>
 3ec:	00008067          	ret
 3f0:	fcc02703          	lw	a4,-52(zero) # ffffffcc <__ctr0_io_space_begin+0x1cc>
 3f4:	00f767b3          	or	a5,a4,a5
 3f8:	fcf02623          	sw	a5,-52(zero) # ffffffcc <__ctr0_io_space_begin+0x1cc>
 3fc:	00008067          	ret

00000400 <neorv32_gpio_pin_clr>:
 400:	00100793          	li	a5,1
 404:	00a797b3          	sll	a5,a5,a0
 408:	01f00713          	li	a4,31
 40c:	fff7c793          	not	a5,a5
 410:	00a74a63          	blt	a4,a0,424 <neorv32_gpio_pin_clr+0x24>
 414:	fc802703          	lw	a4,-56(zero) # ffffffc8 <__ctr0_io_space_begin+0x1c8>
 418:	00f777b3          	and	a5,a4,a5
 41c:	fcf02423          	sw	a5,-56(zero) # ffffffc8 <__ctr0_io_space_begin+0x1c8>
 420:	00008067          	ret
 424:	fcc02703          	lw	a4,-52(zero) # ffffffcc <__ctr0_io_space_begin+0x1cc>
 428:	00f777b3          	and	a5,a4,a5
 42c:	fcf02623          	sw	a5,-52(zero) # ffffffcc <__ctr0_io_space_begin+0x1cc>
 430:	00008067          	ret

00000434 <neorv32_gpio_pin_get>:
 434:	00100793          	li	a5,1
 438:	01f00713          	li	a4,31
 43c:	00a797b3          	sll	a5,a5,a0
 440:	00a74863          	blt	a4,a0,450 <neorv32_gpio_pin_get+0x1c>
 444:	fc002703          	lw	a4,-64(zero) # ffffffc0 <__ctr0_io_space_begin+0x1c0>
 448:	00f77533          	and	a0,a4,a5
 44c:	00008067          	ret
 450:	fc402703          	lw	a4,-60(zero) # ffffffc4 <__ctr0_io_space_begin+0x1c4>
 454:	ff5ff06f          	j	448 <neorv32_gpio_pin_get+0x14>

00000458 <neorv32_gpio_port_set>:
 458:	fc000793          	li	a5,-64
 45c:	00a7a423          	sw	a0,8(a5)
 460:	00b7a623          	sw	a1,12(a5)
 464:	00008067          	ret
 468:	0000                	.2byte	0x0
 46a:	0000                	.2byte	0x0
 46c:	0000                	.2byte	0x0
 46e:	0000                	.2byte	0x0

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
 540:	f4470713          	addi	a4,a4,-188 # f44 <CSWTCH.1+0x10>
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
 56c:	f7470713          	addi	a4,a4,-140 # f74 <CSWTCH.1+0x40>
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
 6c4:	fe850513          	addi	a0,a0,-24 # fe8 <CSWTCH.1+0xb4>
 6c8:	000014b7          	lui	s1,0x1
 6cc:	00812c23          	sw	s0,24(sp)
 6d0:	01312623          	sw	s3,12(sp)
 6d4:	00112e23          	sw	ra,28(sp)
 6d8:	01c00413          	li	s0,28
 6dc:	4b8000ef          	jal	ra,b94 <neorv32_uart0_print>
 6e0:	1dc48493          	addi	s1,s1,476 # 11dc <hex_symbols.0>
 6e4:	ffc00993          	li	s3,-4
 6e8:	008957b3          	srl	a5,s2,s0
 6ec:	00f7f793          	andi	a5,a5,15
 6f0:	00f487b3          	add	a5,s1,a5
 6f4:	0007c503          	lbu	a0,0(a5)
 6f8:	ffc40413          	addi	s0,s0,-4
 6fc:	480000ef          	jal	ra,b7c <neorv32_uart0_putc>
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
 730:	390000ef          	jal	ra,ac0 <neorv32_uart0_available>
 734:	1a050e63          	beqz	a0,8f0 <__neorv32_rte_debug_exc_handler+0x1d0>
 738:	00001537          	lui	a0,0x1
 73c:	fec50513          	addi	a0,a0,-20 # fec <CSWTCH.1+0xb8>
 740:	454000ef          	jal	ra,b94 <neorv32_uart0_print>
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
 76c:	1ac70713          	addi	a4,a4,428 # 11ac <CSWTCH.1+0x278>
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
 7a0:	14c50513          	addi	a0,a0,332 # 114c <CSWTCH.1+0x218>
 7a4:	3f0000ef          	jal	ra,b94 <neorv32_uart0_print>
 7a8:	00040513          	mv	a0,s0
 7ac:	f05ff0ef          	jal	ra,6b0 <__neorv32_rte_print_hex_word>
 7b0:	0280006f          	j	7d8 <__neorv32_rte_debug_exc_handler+0xb8>
 7b4:	ff07c793          	xori	a5,a5,-16
 7b8:	00f407b3          	add	a5,s0,a5
 7bc:	00f00713          	li	a4,15
 7c0:	fcf76ee3          	bltu	a4,a5,79c <__neorv32_rte_debug_exc_handler+0x7c>
 7c4:	00001537          	lui	a0,0x1
 7c8:	13c50513          	addi	a0,a0,316 # 113c <CSWTCH.1+0x208>
 7cc:	3c8000ef          	jal	ra,b94 <neorv32_uart0_print>
 7d0:	00048513          	mv	a0,s1
 7d4:	3a8000ef          	jal	ra,b7c <neorv32_uart0_putc>
 7d8:	00001537          	lui	a0,0x1
 7dc:	19050513          	addi	a0,a0,400 # 1190 <CSWTCH.1+0x25c>
 7e0:	3b4000ef          	jal	ra,b94 <neorv32_uart0_print>
 7e4:	34002573          	csrr	a0,mscratch
 7e8:	ec9ff0ef          	jal	ra,6b0 <__neorv32_rte_print_hex_word>
 7ec:	00001537          	lui	a0,0x1
 7f0:	19850513          	addi	a0,a0,408 # 1198 <CSWTCH.1+0x264>
 7f4:	3a0000ef          	jal	ra,b94 <neorv32_uart0_print>
 7f8:	34302573          	csrr	a0,mtval
 7fc:	eb5ff0ef          	jal	ra,6b0 <__neorv32_rte_print_hex_word>
 800:	00812403          	lw	s0,8(sp)
 804:	00c12083          	lw	ra,12(sp)
 808:	00412483          	lw	s1,4(sp)
 80c:	00001537          	lui	a0,0x1
 810:	1a450513          	addi	a0,a0,420 # 11a4 <CSWTCH.1+0x270>
 814:	01010113          	addi	sp,sp,16
 818:	37c0006f          	j	b94 <neorv32_uart0_print>
 81c:	00001537          	lui	a0,0x1
 820:	ff450513          	addi	a0,a0,-12 # ff4 <CSWTCH.1+0xc0>
 824:	370000ef          	jal	ra,b94 <neorv32_uart0_print>
 828:	fb1ff06f          	j	7d8 <__neorv32_rte_debug_exc_handler+0xb8>
 82c:	00001537          	lui	a0,0x1
 830:	01450513          	addi	a0,a0,20 # 1014 <CSWTCH.1+0xe0>
 834:	360000ef          	jal	ra,b94 <neorv32_uart0_print>
 838:	f7c02783          	lw	a5,-132(zero) # ffffff7c <__ctr0_io_space_begin+0x17c>
 83c:	0a07d463          	bgez	a5,8e4 <__neorv32_rte_debug_exc_handler+0x1c4>
 840:	0017f793          	andi	a5,a5,1
 844:	08078a63          	beqz	a5,8d8 <__neorv32_rte_debug_exc_handler+0x1b8>
 848:	00001537          	lui	a0,0x1
 84c:	16450513          	addi	a0,a0,356 # 1164 <CSWTCH.1+0x230>
 850:	fd5ff06f          	j	824 <__neorv32_rte_debug_exc_handler+0x104>
 854:	00001537          	lui	a0,0x1
 858:	03050513          	addi	a0,a0,48 # 1030 <CSWTCH.1+0xfc>
 85c:	fc9ff06f          	j	824 <__neorv32_rte_debug_exc_handler+0x104>
 860:	00001537          	lui	a0,0x1
 864:	04450513          	addi	a0,a0,68 # 1044 <CSWTCH.1+0x110>
 868:	fbdff06f          	j	824 <__neorv32_rte_debug_exc_handler+0x104>
 86c:	00001537          	lui	a0,0x1
 870:	05050513          	addi	a0,a0,80 # 1050 <CSWTCH.1+0x11c>
 874:	fb1ff06f          	j	824 <__neorv32_rte_debug_exc_handler+0x104>
 878:	00001537          	lui	a0,0x1
 87c:	06850513          	addi	a0,a0,104 # 1068 <CSWTCH.1+0x134>
 880:	fb5ff06f          	j	834 <__neorv32_rte_debug_exc_handler+0x114>
 884:	00001537          	lui	a0,0x1
 888:	07c50513          	addi	a0,a0,124 # 107c <CSWTCH.1+0x148>
 88c:	f99ff06f          	j	824 <__neorv32_rte_debug_exc_handler+0x104>
 890:	00001537          	lui	a0,0x1
 894:	09850513          	addi	a0,a0,152 # 1098 <CSWTCH.1+0x164>
 898:	f9dff06f          	j	834 <__neorv32_rte_debug_exc_handler+0x114>
 89c:	00001537          	lui	a0,0x1
 8a0:	0ac50513          	addi	a0,a0,172 # 10ac <CSWTCH.1+0x178>
 8a4:	f81ff06f          	j	824 <__neorv32_rte_debug_exc_handler+0x104>
 8a8:	00001537          	lui	a0,0x1
 8ac:	0cc50513          	addi	a0,a0,204 # 10cc <CSWTCH.1+0x198>
 8b0:	f75ff06f          	j	824 <__neorv32_rte_debug_exc_handler+0x104>
 8b4:	00001537          	lui	a0,0x1
 8b8:	0ec50513          	addi	a0,a0,236 # 10ec <CSWTCH.1+0x1b8>
 8bc:	f69ff06f          	j	824 <__neorv32_rte_debug_exc_handler+0x104>
 8c0:	00001537          	lui	a0,0x1
 8c4:	10850513          	addi	a0,a0,264 # 1108 <CSWTCH.1+0x1d4>
 8c8:	f5dff06f          	j	824 <__neorv32_rte_debug_exc_handler+0x104>
 8cc:	00001537          	lui	a0,0x1
 8d0:	12050513          	addi	a0,a0,288 # 1120 <CSWTCH.1+0x1ec>
 8d4:	f51ff06f          	j	824 <__neorv32_rte_debug_exc_handler+0x104>
 8d8:	00001537          	lui	a0,0x1
 8dc:	17450513          	addi	a0,a0,372 # 1174 <CSWTCH.1+0x240>
 8e0:	f45ff06f          	j	824 <__neorv32_rte_debug_exc_handler+0x104>
 8e4:	00001537          	lui	a0,0x1
 8e8:	18450513          	addi	a0,a0,388 # 1184 <CSWTCH.1+0x250>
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

0000097c <__neorv32_uart_itoa>:
 97c:	fd010113          	addi	sp,sp,-48
 980:	02812423          	sw	s0,40(sp)
 984:	02912223          	sw	s1,36(sp)
 988:	03212023          	sw	s2,32(sp)
 98c:	01312e23          	sw	s3,28(sp)
 990:	01412c23          	sw	s4,24(sp)
 994:	02112623          	sw	ra,44(sp)
 998:	01512a23          	sw	s5,20(sp)
 99c:	00001a37          	lui	s4,0x1
 9a0:	00050493          	mv	s1,a0
 9a4:	00058413          	mv	s0,a1
 9a8:	00058523          	sb	zero,10(a1)
 9ac:	00000993          	li	s3,0
 9b0:	00410913          	addi	s2,sp,4
 9b4:	200a0a13          	addi	s4,s4,512 # 1200 <numbers.1>
 9b8:	00a00593          	li	a1,10
 9bc:	00048513          	mv	a0,s1
 9c0:	4bc000ef          	jal	ra,e7c <__umodsi3>
 9c4:	00aa0533          	add	a0,s4,a0
 9c8:	00054783          	lbu	a5,0(a0)
 9cc:	01390ab3          	add	s5,s2,s3
 9d0:	00048513          	mv	a0,s1
 9d4:	00fa8023          	sb	a5,0(s5)
 9d8:	00a00593          	li	a1,10
 9dc:	458000ef          	jal	ra,e34 <__hidden___udivsi3>
 9e0:	00198993          	addi	s3,s3,1
 9e4:	00a00793          	li	a5,10
 9e8:	00050493          	mv	s1,a0
 9ec:	fcf996e3          	bne	s3,a5,9b8 <__neorv32_uart_itoa+0x3c>
 9f0:	00090693          	mv	a3,s2
 9f4:	00900713          	li	a4,9
 9f8:	03000613          	li	a2,48
 9fc:	0096c583          	lbu	a1,9(a3)
 a00:	00070793          	mv	a5,a4
 a04:	fff70713          	addi	a4,a4,-1
 a08:	01071713          	slli	a4,a4,0x10
 a0c:	01075713          	srli	a4,a4,0x10
 a10:	00c59a63          	bne	a1,a2,a24 <__neorv32_uart_itoa+0xa8>
 a14:	000684a3          	sb	zero,9(a3)
 a18:	fff68693          	addi	a3,a3,-1
 a1c:	fe0710e3          	bnez	a4,9fc <__neorv32_uart_itoa+0x80>
 a20:	00000793          	li	a5,0
 a24:	00f907b3          	add	a5,s2,a5
 a28:	00000713          	li	a4,0
 a2c:	0007c683          	lbu	a3,0(a5)
 a30:	00068c63          	beqz	a3,a48 <__neorv32_uart_itoa+0xcc>
 a34:	00170613          	addi	a2,a4,1
 a38:	00e40733          	add	a4,s0,a4
 a3c:	00d70023          	sb	a3,0(a4)
 a40:	01061713          	slli	a4,a2,0x10
 a44:	01075713          	srli	a4,a4,0x10
 a48:	fff78693          	addi	a3,a5,-1
 a4c:	02f91863          	bne	s2,a5,a7c <__neorv32_uart_itoa+0x100>
 a50:	00e40433          	add	s0,s0,a4
 a54:	00040023          	sb	zero,0(s0)
 a58:	02c12083          	lw	ra,44(sp)
 a5c:	02812403          	lw	s0,40(sp)
 a60:	02412483          	lw	s1,36(sp)
 a64:	02012903          	lw	s2,32(sp)
 a68:	01c12983          	lw	s3,28(sp)
 a6c:	01812a03          	lw	s4,24(sp)
 a70:	01412a83          	lw	s5,20(sp)
 a74:	03010113          	addi	sp,sp,48
 a78:	00008067          	ret
 a7c:	00068793          	mv	a5,a3
 a80:	fadff06f          	j	a2c <__neorv32_uart_itoa+0xb0>

00000a84 <__neorv32_uart_tohex>:
 a84:	00001637          	lui	a2,0x1
 a88:	00758693          	addi	a3,a1,7
 a8c:	00000713          	li	a4,0
 a90:	1ec60613          	addi	a2,a2,492 # 11ec <symbols.0>
 a94:	02000813          	li	a6,32
 a98:	00e557b3          	srl	a5,a0,a4
 a9c:	00f7f793          	andi	a5,a5,15
 aa0:	00f607b3          	add	a5,a2,a5
 aa4:	0007c783          	lbu	a5,0(a5)
 aa8:	00470713          	addi	a4,a4,4
 aac:	fff68693          	addi	a3,a3,-1
 ab0:	00f680a3          	sb	a5,1(a3)
 ab4:	ff0712e3          	bne	a4,a6,a98 <__neorv32_uart_tohex+0x14>
 ab8:	00058423          	sb	zero,8(a1)
 abc:	00008067          	ret

00000ac0 <neorv32_uart0_available>:
 ac0:	fe802503          	lw	a0,-24(zero) # ffffffe8 <__ctr0_io_space_begin+0x1e8>
 ac4:	01255513          	srli	a0,a0,0x12
 ac8:	00157513          	andi	a0,a0,1
 acc:	00008067          	ret

00000ad0 <neorv32_uart0_setup>:
 ad0:	ff010113          	addi	sp,sp,-16
 ad4:	00812423          	sw	s0,8(sp)
 ad8:	00912223          	sw	s1,4(sp)
 adc:	00112623          	sw	ra,12(sp)
 ae0:	fa002023          	sw	zero,-96(zero) # ffffffa0 <__ctr0_io_space_begin+0x1a0>
 ae4:	fe002783          	lw	a5,-32(zero) # ffffffe0 <__ctr0_io_space_begin+0x1e0>
 ae8:	00058413          	mv	s0,a1
 aec:	00151593          	slli	a1,a0,0x1
 af0:	00078513          	mv	a0,a5
 af4:	00060493          	mv	s1,a2
 af8:	33c000ef          	jal	ra,e34 <__hidden___udivsi3>
 afc:	01051513          	slli	a0,a0,0x10
 b00:	000017b7          	lui	a5,0x1
 b04:	01055513          	srli	a0,a0,0x10
 b08:	00000713          	li	a4,0
 b0c:	ffe78793          	addi	a5,a5,-2 # ffe <CSWTCH.1+0xca>
 b10:	04a7e463          	bltu	a5,a0,b58 <neorv32_uart0_setup+0x88>
 b14:	0034f493          	andi	s1,s1,3
 b18:	01449493          	slli	s1,s1,0x14
 b1c:	00347413          	andi	s0,s0,3
 b20:	fff50793          	addi	a5,a0,-1
 b24:	0097e7b3          	or	a5,a5,s1
 b28:	01641413          	slli	s0,s0,0x16
 b2c:	0087e7b3          	or	a5,a5,s0
 b30:	01871713          	slli	a4,a4,0x18
 b34:	00c12083          	lw	ra,12(sp)
 b38:	00812403          	lw	s0,8(sp)
 b3c:	00e7e7b3          	or	a5,a5,a4
 b40:	10000737          	lui	a4,0x10000
 b44:	00e7e7b3          	or	a5,a5,a4
 b48:	faf02023          	sw	a5,-96(zero) # ffffffa0 <__ctr0_io_space_begin+0x1a0>
 b4c:	00412483          	lw	s1,4(sp)
 b50:	01010113          	addi	sp,sp,16
 b54:	00008067          	ret
 b58:	ffe70693          	addi	a3,a4,-2 # ffffffe <__crt0_copy_data_src_begin+0xfffedf2>
 b5c:	0fd6f693          	andi	a3,a3,253
 b60:	00069a63          	bnez	a3,b74 <neorv32_uart0_setup+0xa4>
 b64:	00355513          	srli	a0,a0,0x3
 b68:	00170713          	addi	a4,a4,1
 b6c:	0ff77713          	zext.b	a4,a4
 b70:	fa1ff06f          	j	b10 <neorv32_uart0_setup+0x40>
 b74:	00155513          	srli	a0,a0,0x1
 b78:	ff1ff06f          	j	b68 <neorv32_uart0_setup+0x98>

00000b7c <neorv32_uart0_putc>:
 b7c:	00040737          	lui	a4,0x40
 b80:	fa002783          	lw	a5,-96(zero) # ffffffa0 <__ctr0_io_space_begin+0x1a0>
 b84:	00e7f7b3          	and	a5,a5,a4
 b88:	fe079ce3          	bnez	a5,b80 <neorv32_uart0_putc+0x4>
 b8c:	faa02223          	sw	a0,-92(zero) # ffffffa4 <__ctr0_io_space_begin+0x1a4>
 b90:	00008067          	ret

00000b94 <neorv32_uart0_print>:
 b94:	ff010113          	addi	sp,sp,-16
 b98:	00812423          	sw	s0,8(sp)
 b9c:	01212023          	sw	s2,0(sp)
 ba0:	00112623          	sw	ra,12(sp)
 ba4:	00912223          	sw	s1,4(sp)
 ba8:	00050413          	mv	s0,a0
 bac:	00a00913          	li	s2,10
 bb0:	00044483          	lbu	s1,0(s0)
 bb4:	00140413          	addi	s0,s0,1
 bb8:	00049e63          	bnez	s1,bd4 <neorv32_uart0_print+0x40>
 bbc:	00c12083          	lw	ra,12(sp)
 bc0:	00812403          	lw	s0,8(sp)
 bc4:	00412483          	lw	s1,4(sp)
 bc8:	00012903          	lw	s2,0(sp)
 bcc:	01010113          	addi	sp,sp,16
 bd0:	00008067          	ret
 bd4:	01249663          	bne	s1,s2,be0 <neorv32_uart0_print+0x4c>
 bd8:	00d00513          	li	a0,13
 bdc:	fa1ff0ef          	jal	ra,b7c <neorv32_uart0_putc>
 be0:	00048513          	mv	a0,s1
 be4:	f99ff0ef          	jal	ra,b7c <neorv32_uart0_putc>
 be8:	fc9ff06f          	j	bb0 <neorv32_uart0_print+0x1c>

00000bec <neorv32_uart0_printf>:
 bec:	fa010113          	addi	sp,sp,-96
 bf0:	04f12a23          	sw	a5,84(sp)
 bf4:	04410793          	addi	a5,sp,68
 bf8:	02812c23          	sw	s0,56(sp)
 bfc:	03212823          	sw	s2,48(sp)
 c00:	03312623          	sw	s3,44(sp)
 c04:	03412423          	sw	s4,40(sp)
 c08:	03512223          	sw	s5,36(sp)
 c0c:	03612023          	sw	s6,32(sp)
 c10:	01712e23          	sw	s7,28(sp)
 c14:	01812c23          	sw	s8,24(sp)
 c18:	02112e23          	sw	ra,60(sp)
 c1c:	02912a23          	sw	s1,52(sp)
 c20:	00050413          	mv	s0,a0
 c24:	04b12223          	sw	a1,68(sp)
 c28:	04c12423          	sw	a2,72(sp)
 c2c:	04d12623          	sw	a3,76(sp)
 c30:	04e12823          	sw	a4,80(sp)
 c34:	05012c23          	sw	a6,88(sp)
 c38:	05112e23          	sw	a7,92(sp)
 c3c:	00f12023          	sw	a5,0(sp)
 c40:	02500993          	li	s3,37
 c44:	00a00a13          	li	s4,10
 c48:	07300913          	li	s2,115
 c4c:	07500a93          	li	s5,117
 c50:	07800b13          	li	s6,120
 c54:	06300b93          	li	s7,99
 c58:	06900c13          	li	s8,105
 c5c:	00044483          	lbu	s1,0(s0)
 c60:	02049a63          	bnez	s1,c94 <neorv32_uart0_printf+0xa8>
 c64:	03c12083          	lw	ra,60(sp)
 c68:	03812403          	lw	s0,56(sp)
 c6c:	03412483          	lw	s1,52(sp)
 c70:	03012903          	lw	s2,48(sp)
 c74:	02c12983          	lw	s3,44(sp)
 c78:	02812a03          	lw	s4,40(sp)
 c7c:	02412a83          	lw	s5,36(sp)
 c80:	02012b03          	lw	s6,32(sp)
 c84:	01c12b83          	lw	s7,28(sp)
 c88:	01812c03          	lw	s8,24(sp)
 c8c:	06010113          	addi	sp,sp,96
 c90:	00008067          	ret
 c94:	0d349663          	bne	s1,s3,d60 <neorv32_uart0_printf+0x174>
 c98:	00144483          	lbu	s1,1(s0)
 c9c:	05248263          	beq	s1,s2,ce0 <neorv32_uart0_printf+0xf4>
 ca0:	00996e63          	bltu	s2,s1,cbc <neorv32_uart0_printf+0xd0>
 ca4:	05748c63          	beq	s1,s7,cfc <neorv32_uart0_printf+0x110>
 ca8:	07848663          	beq	s1,s8,d14 <neorv32_uart0_printf+0x128>
 cac:	02500513          	li	a0,37
 cb0:	ecdff0ef          	jal	ra,b7c <neorv32_uart0_putc>
 cb4:	00048513          	mv	a0,s1
 cb8:	0540006f          	j	d0c <neorv32_uart0_printf+0x120>
 cbc:	09548663          	beq	s1,s5,d48 <neorv32_uart0_printf+0x15c>
 cc0:	ff6496e3          	bne	s1,s6,cac <neorv32_uart0_printf+0xc0>
 cc4:	00012783          	lw	a5,0(sp)
 cc8:	00410593          	addi	a1,sp,4
 ccc:	0007a503          	lw	a0,0(a5)
 cd0:	00478713          	addi	a4,a5,4
 cd4:	00e12023          	sw	a4,0(sp)
 cd8:	dadff0ef          	jal	ra,a84 <__neorv32_uart_tohex>
 cdc:	0640006f          	j	d40 <neorv32_uart0_printf+0x154>
 ce0:	00012783          	lw	a5,0(sp)
 ce4:	0007a503          	lw	a0,0(a5)
 ce8:	00478713          	addi	a4,a5,4
 cec:	00e12023          	sw	a4,0(sp)
 cf0:	ea5ff0ef          	jal	ra,b94 <neorv32_uart0_print>
 cf4:	00240413          	addi	s0,s0,2
 cf8:	f65ff06f          	j	c5c <neorv32_uart0_printf+0x70>
 cfc:	00012783          	lw	a5,0(sp)
 d00:	0007c503          	lbu	a0,0(a5)
 d04:	00478713          	addi	a4,a5,4
 d08:	00e12023          	sw	a4,0(sp)
 d0c:	e71ff0ef          	jal	ra,b7c <neorv32_uart0_putc>
 d10:	fe5ff06f          	j	cf4 <neorv32_uart0_printf+0x108>
 d14:	00012783          	lw	a5,0(sp)
 d18:	0007a483          	lw	s1,0(a5)
 d1c:	00478713          	addi	a4,a5,4
 d20:	00e12023          	sw	a4,0(sp)
 d24:	0004d863          	bgez	s1,d34 <neorv32_uart0_printf+0x148>
 d28:	02d00513          	li	a0,45
 d2c:	409004b3          	neg	s1,s1
 d30:	e4dff0ef          	jal	ra,b7c <neorv32_uart0_putc>
 d34:	00410593          	addi	a1,sp,4
 d38:	00048513          	mv	a0,s1
 d3c:	c41ff0ef          	jal	ra,97c <__neorv32_uart_itoa>
 d40:	00410513          	addi	a0,sp,4
 d44:	fadff06f          	j	cf0 <neorv32_uart0_printf+0x104>
 d48:	00012783          	lw	a5,0(sp)
 d4c:	00410593          	addi	a1,sp,4
 d50:	00478713          	addi	a4,a5,4
 d54:	0007a503          	lw	a0,0(a5)
 d58:	00e12023          	sw	a4,0(sp)
 d5c:	fe1ff06f          	j	d3c <neorv32_uart0_printf+0x150>
 d60:	01449663          	bne	s1,s4,d6c <neorv32_uart0_printf+0x180>
 d64:	00d00513          	li	a0,13
 d68:	e15ff0ef          	jal	ra,b7c <neorv32_uart0_putc>
 d6c:	00048513          	mv	a0,s1
 d70:	00140413          	addi	s0,s0,1
 d74:	e09ff0ef          	jal	ra,b7c <neorv32_uart0_putc>
 d78:	ee5ff06f          	j	c5c <neorv32_uart0_printf+0x70>

00000d7c <__mulsi3>:
 d7c:	00050613          	mv	a2,a0
 d80:	00000513          	li	a0,0
 d84:	0015f693          	andi	a3,a1,1
 d88:	00068463          	beqz	a3,d90 <__mulsi3+0x14>
 d8c:	00c50533          	add	a0,a0,a2
 d90:	0015d593          	srli	a1,a1,0x1
 d94:	00161613          	slli	a2,a2,0x1
 d98:	fe0596e3          	bnez	a1,d84 <__mulsi3+0x8>
 d9c:	00008067          	ret

00000da0 <__muldi3>:
 da0:	00050e13          	mv	t3,a0
 da4:	ff010113          	addi	sp,sp,-16
 da8:	00068313          	mv	t1,a3
 dac:	00112623          	sw	ra,12(sp)
 db0:	00060513          	mv	a0,a2
 db4:	000e0893          	mv	a7,t3
 db8:	00060693          	mv	a3,a2
 dbc:	00000713          	li	a4,0
 dc0:	00000793          	li	a5,0
 dc4:	00000813          	li	a6,0
 dc8:	0016fe93          	andi	t4,a3,1
 dcc:	00171613          	slli	a2,a4,0x1
 dd0:	000e8a63          	beqz	t4,de4 <__muldi3+0x44>
 dd4:	01088833          	add	a6,a7,a6
 dd8:	00e787b3          	add	a5,a5,a4
 ddc:	01183733          	sltu	a4,a6,a7
 de0:	00f707b3          	add	a5,a4,a5
 de4:	01f8d713          	srli	a4,a7,0x1f
 de8:	0016d693          	srli	a3,a3,0x1
 dec:	00e66733          	or	a4,a2,a4
 df0:	00189893          	slli	a7,a7,0x1
 df4:	fc069ae3          	bnez	a3,dc8 <__muldi3+0x28>
 df8:	00058663          	beqz	a1,e04 <__muldi3+0x64>
 dfc:	f81ff0ef          	jal	ra,d7c <__mulsi3>
 e00:	00a787b3          	add	a5,a5,a0
 e04:	00030a63          	beqz	t1,e18 <__muldi3+0x78>
 e08:	000e0513          	mv	a0,t3
 e0c:	00030593          	mv	a1,t1
 e10:	f6dff0ef          	jal	ra,d7c <__mulsi3>
 e14:	00f507b3          	add	a5,a0,a5
 e18:	00c12083          	lw	ra,12(sp)
 e1c:	00080513          	mv	a0,a6
 e20:	00078593          	mv	a1,a5
 e24:	01010113          	addi	sp,sp,16
 e28:	00008067          	ret

00000e2c <__divsi3>:
 e2c:	06054063          	bltz	a0,e8c <__umodsi3+0x10>
 e30:	0605c663          	bltz	a1,e9c <__umodsi3+0x20>

00000e34 <__hidden___udivsi3>:
 e34:	00058613          	mv	a2,a1
 e38:	00050593          	mv	a1,a0
 e3c:	fff00513          	li	a0,-1
 e40:	02060c63          	beqz	a2,e78 <__hidden___udivsi3+0x44>
 e44:	00100693          	li	a3,1
 e48:	00b67a63          	bgeu	a2,a1,e5c <__hidden___udivsi3+0x28>
 e4c:	00c05863          	blez	a2,e5c <__hidden___udivsi3+0x28>
 e50:	00161613          	slli	a2,a2,0x1
 e54:	00169693          	slli	a3,a3,0x1
 e58:	feb66ae3          	bltu	a2,a1,e4c <__hidden___udivsi3+0x18>
 e5c:	00000513          	li	a0,0
 e60:	00c5e663          	bltu	a1,a2,e6c <__hidden___udivsi3+0x38>
 e64:	40c585b3          	sub	a1,a1,a2
 e68:	00d56533          	or	a0,a0,a3
 e6c:	0016d693          	srli	a3,a3,0x1
 e70:	00165613          	srli	a2,a2,0x1
 e74:	fe0696e3          	bnez	a3,e60 <__hidden___udivsi3+0x2c>
 e78:	00008067          	ret

00000e7c <__umodsi3>:
 e7c:	00008293          	mv	t0,ra
 e80:	fb5ff0ef          	jal	ra,e34 <__hidden___udivsi3>
 e84:	00058513          	mv	a0,a1
 e88:	00028067          	jr	t0
 e8c:	40a00533          	neg	a0,a0
 e90:	00b04863          	bgtz	a1,ea0 <__umodsi3+0x24>
 e94:	40b005b3          	neg	a1,a1
 e98:	f9dff06f          	j	e34 <__hidden___udivsi3>
 e9c:	40b005b3          	neg	a1,a1
 ea0:	00008293          	mv	t0,ra
 ea4:	f91ff0ef          	jal	ra,e34 <__hidden___udivsi3>
 ea8:	40a00533          	neg	a0,a0
 eac:	00028067          	jr	t0

00000eb0 <__modsi3>:
 eb0:	00008293          	mv	t0,ra
 eb4:	0005ca63          	bltz	a1,ec8 <__modsi3+0x18>
 eb8:	00054c63          	bltz	a0,ed0 <__modsi3+0x20>
 ebc:	f79ff0ef          	jal	ra,e34 <__hidden___udivsi3>
 ec0:	00058513          	mv	a0,a1
 ec4:	00028067          	jr	t0
 ec8:	40b005b3          	neg	a1,a1
 ecc:	fe0558e3          	bgez	a0,ebc <__modsi3+0xc>
 ed0:	40a00533          	neg	a0,a0
 ed4:	f61ff0ef          	jal	ra,e34 <__hidden___udivsi3>
 ed8:	40b00533          	neg	a0,a1
 edc:	00028067          	jr	t0
