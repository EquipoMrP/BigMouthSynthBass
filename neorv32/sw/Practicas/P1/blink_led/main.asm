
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
  e0:	dc458593          	addi	a1,a1,-572 # ea0 <__crt0_copy_data_src_begin>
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
 190:	b0050513          	addi	a0,a0,-1280 # 4b00 <__crt0_copy_data_src_begin+0x3c60>
 194:	00112623          	sw	ra,12(sp)
 198:	764000ef          	jal	ra,8fc <neorv32_uart0_setup>
 19c:	1fc000ef          	jal	ra,398 <neorv32_gpio_available>
 1a0:	00050c63          	beqz	a0,1b8 <main+0x38>
 1a4:	700000ef          	jal	ra,8a4 <neorv32_rte_setup>
 1a8:	00001537          	lui	a0,0x1
 1ac:	bdc50513          	addi	a0,a0,-1060 # bdc <__etext+0x60>
 1b0:	011000ef          	jal	ra,9c0 <neorv32_uart0_print>
 1b4:	020000ef          	jal	ra,1d4 <blink_led_c>
 1b8:	00001537          	lui	a0,0x1
 1bc:	bb850513          	addi	a0,a0,-1096 # bb8 <__etext+0x3c>
 1c0:	001000ef          	jal	ra,9c0 <neorv32_uart0_print>
 1c4:	00c12083          	lw	ra,12(sp)
 1c8:	00100513          	li	a0,1
 1cc:	01010113          	addi	sp,sp,16
 1d0:	00008067          	ret

000001d4 <blink_led_c>:
 1d4:	fe010113          	addi	sp,sp,-32
 1d8:	00000513          	li	a0,0
 1dc:	00000593          	li	a1,0
 1e0:	00812c23          	sw	s0,24(sp)
 1e4:	00912a23          	sw	s1,20(sp)
 1e8:	01312623          	sw	s3,12(sp)
 1ec:	01412423          	sw	s4,8(sp)
 1f0:	01512223          	sw	s5,4(sp)
 1f4:	00112e23          	sw	ra,28(sp)
 1f8:	01212823          	sw	s2,16(sp)
 1fc:	00000413          	li	s0,0
 200:	1cc000ef          	jal	ra,3cc <neorv32_gpio_port_set>
 204:	00000493          	li	s1,0
 208:	000019b7          	lui	s3,0x1
 20c:	00001a37          	lui	s4,0x1
 210:	00001ab7          	lui	s5,0x1
 214:	00200513          	li	a0,2
 218:	190000ef          	jal	ra,3a8 <neorv32_gpio_pin_get>
 21c:	0ff47913          	zext.b	s2,s0
 220:	02050663          	beqz	a0,24c <blink_led_c+0x78>
 224:	b7ca8513          	addi	a0,s5,-1156 # b7c <__etext>
 228:	798000ef          	jal	ra,9c0 <neorv32_uart0_print>
 22c:	00090513          	mv	a0,s2
 230:	00000593          	li	a1,0
 234:	00140413          	addi	s0,s0,1
 238:	194000ef          	jal	ra,3cc <neorv32_gpio_port_set>
 23c:	00000493          	li	s1,0
 240:	0c800513          	li	a0,200
 244:	098000ef          	jal	ra,2dc <neorv32_cpu_delay_ms>
 248:	fcdff06f          	j	214 <blink_led_c+0x40>
 24c:	00100513          	li	a0,1
 250:	158000ef          	jal	ra,3a8 <neorv32_gpio_pin_get>
 254:	02050063          	beqz	a0,274 <blink_led_c+0xa0>
 258:	b90a0513          	addi	a0,s4,-1136 # b90 <__etext+0x14>
 25c:	764000ef          	jal	ra,9c0 <neorv32_uart0_print>
 260:	00090513          	mv	a0,s2
 264:	00000593          	li	a1,0
 268:	164000ef          	jal	ra,3cc <neorv32_gpio_port_set>
 26c:	00100493          	li	s1,1
 270:	fd1ff06f          	j	240 <blink_led_c+0x6c>
 274:	134000ef          	jal	ra,3a8 <neorv32_gpio_pin_get>
 278:	02050263          	beqz	a0,29c <blink_led_c+0xc8>
 27c:	ba498513          	addi	a0,s3,-1116 # ba4 <__etext+0x28>
 280:	740000ef          	jal	ra,9c0 <neorv32_uart0_print>
 284:	00090513          	mv	a0,s2
 288:	00000593          	li	a1,0
 28c:	fff40413          	addi	s0,s0,-1
 290:	13c000ef          	jal	ra,3cc <neorv32_gpio_port_set>
 294:	00200493          	li	s1,2
 298:	fa9ff06f          	j	240 <blink_led_c+0x6c>
 29c:	00100793          	li	a5,1
 2a0:	fcf480e3          	beq	s1,a5,260 <blink_led_c+0x8c>
 2a4:	00200793          	li	a5,2
 2a8:	fcf48ee3          	beq	s1,a5,284 <blink_led_c+0xb0>
 2ac:	f81ff06f          	j	22c <blink_led_c+0x58>

000002b0 <neorv32_cpu_get_systime>:
 2b0:	ff010113          	addi	sp,sp,-16
 2b4:	c81026f3          	rdtimeh	a3
 2b8:	c0102773          	rdtime	a4
 2bc:	c81027f3          	rdtimeh	a5
 2c0:	fed79ae3          	bne	a5,a3,2b4 <neorv32_cpu_get_systime+0x4>
 2c4:	00e12023          	sw	a4,0(sp)
 2c8:	00f12223          	sw	a5,4(sp)
 2cc:	00012503          	lw	a0,0(sp)
 2d0:	00412583          	lw	a1,4(sp)
 2d4:	01010113          	addi	sp,sp,16
 2d8:	00008067          	ret

000002dc <neorv32_cpu_delay_ms>:
 2dc:	fd010113          	addi	sp,sp,-48
 2e0:	00a12623          	sw	a0,12(sp)
 2e4:	fe002503          	lw	a0,-32(zero) # ffffffe0 <__ctr0_io_space_begin+0x1e0>
 2e8:	3e800593          	li	a1,1000
 2ec:	02112623          	sw	ra,44(sp)
 2f0:	02812423          	sw	s0,40(sp)
 2f4:	02912223          	sw	s1,36(sp)
 2f8:	03212023          	sw	s2,32(sp)
 2fc:	01312e23          	sw	s3,28(sp)
 300:	7d0000ef          	jal	ra,ad0 <__hidden___udivsi3>
 304:	00c12603          	lw	a2,12(sp)
 308:	00000693          	li	a3,0
 30c:	00000593          	li	a1,0
 310:	72c000ef          	jal	ra,a3c <__muldi3>
 314:	00050413          	mv	s0,a0
 318:	00058993          	mv	s3,a1
 31c:	f95ff0ef          	jal	ra,2b0 <neorv32_cpu_get_systime>
 320:	00058913          	mv	s2,a1
 324:	00050493          	mv	s1,a0
 328:	f89ff0ef          	jal	ra,2b0 <neorv32_cpu_get_systime>
 32c:	00b96663          	bltu	s2,a1,338 <neorv32_cpu_delay_ms+0x5c>
 330:	05259263          	bne	a1,s2,374 <neorv32_cpu_delay_ms+0x98>
 334:	04a4f063          	bgeu	s1,a0,374 <neorv32_cpu_delay_ms+0x98>
 338:	008484b3          	add	s1,s1,s0
 33c:	0084b433          	sltu	s0,s1,s0
 340:	01390933          	add	s2,s2,s3
 344:	01240433          	add	s0,s0,s2
 348:	f69ff0ef          	jal	ra,2b0 <neorv32_cpu_get_systime>
 34c:	fe85eee3          	bltu	a1,s0,348 <neorv32_cpu_delay_ms+0x6c>
 350:	00b41463          	bne	s0,a1,358 <neorv32_cpu_delay_ms+0x7c>
 354:	fe956ae3          	bltu	a0,s1,348 <neorv32_cpu_delay_ms+0x6c>
 358:	02c12083          	lw	ra,44(sp)
 35c:	02812403          	lw	s0,40(sp)
 360:	02412483          	lw	s1,36(sp)
 364:	02012903          	lw	s2,32(sp)
 368:	01c12983          	lw	s3,28(sp)
 36c:	03010113          	addi	sp,sp,48
 370:	00008067          	ret
 374:	01c99993          	slli	s3,s3,0x1c
 378:	00445413          	srli	s0,s0,0x4
 37c:	0089e433          	or	s0,s3,s0

00000380 <__neorv32_cpu_delay_ms_start>:
 380:	00040a63          	beqz	s0,394 <__neorv32_cpu_delay_ms_end>
 384:	00040863          	beqz	s0,394 <__neorv32_cpu_delay_ms_end>
 388:	fff40413          	addi	s0,s0,-1
 38c:	00000013          	nop
 390:	ff1ff06f          	j	380 <__neorv32_cpu_delay_ms_start>

00000394 <__neorv32_cpu_delay_ms_end>:
 394:	fc5ff06f          	j	358 <neorv32_cpu_delay_ms+0x7c>

00000398 <neorv32_gpio_available>:
 398:	fe802503          	lw	a0,-24(zero) # ffffffe8 <__ctr0_io_space_begin+0x1e8>
 39c:	01055513          	srli	a0,a0,0x10
 3a0:	00157513          	andi	a0,a0,1
 3a4:	00008067          	ret

000003a8 <neorv32_gpio_pin_get>:
 3a8:	00100793          	li	a5,1
 3ac:	01f00713          	li	a4,31
 3b0:	00a797b3          	sll	a5,a5,a0
 3b4:	00a74863          	blt	a4,a0,3c4 <neorv32_gpio_pin_get+0x1c>
 3b8:	fc002703          	lw	a4,-64(zero) # ffffffc0 <__ctr0_io_space_begin+0x1c0>
 3bc:	00f77533          	and	a0,a4,a5
 3c0:	00008067          	ret
 3c4:	fc402703          	lw	a4,-60(zero) # ffffffc4 <__ctr0_io_space_begin+0x1c4>
 3c8:	ff5ff06f          	j	3bc <neorv32_gpio_pin_get+0x14>

000003cc <neorv32_gpio_port_set>:
 3cc:	fc000793          	li	a5,-64
 3d0:	00a7a423          	sw	a0,8(a5)
 3d4:	00b7a623          	sw	a1,12(a5)
 3d8:	00008067          	ret
 3dc:	0000                	.2byte	0x0
 3de:	0000                	.2byte	0x0

000003e0 <__neorv32_rte_core>:
 3e0:	fc010113          	addi	sp,sp,-64
 3e4:	02112e23          	sw	ra,60(sp)
 3e8:	02512c23          	sw	t0,56(sp)
 3ec:	02612a23          	sw	t1,52(sp)
 3f0:	02712823          	sw	t2,48(sp)
 3f4:	02a12623          	sw	a0,44(sp)
 3f8:	02b12423          	sw	a1,40(sp)
 3fc:	02c12223          	sw	a2,36(sp)
 400:	02d12023          	sw	a3,32(sp)
 404:	00e12e23          	sw	a4,28(sp)
 408:	00f12c23          	sw	a5,24(sp)
 40c:	01012a23          	sw	a6,20(sp)
 410:	01112823          	sw	a7,16(sp)
 414:	01c12623          	sw	t3,12(sp)
 418:	01d12423          	sw	t4,8(sp)
 41c:	01e12223          	sw	t5,4(sp)
 420:	01f12023          	sw	t6,0(sp)
 424:	34102773          	csrr	a4,mepc
 428:	34071073          	csrw	mscratch,a4
 42c:	342027f3          	csrr	a5,mcause
 430:	0807c863          	bltz	a5,4c0 <__neorv32_rte_core+0xe0>
 434:	00071683          	lh	a3,0(a4)
 438:	00300593          	li	a1,3
 43c:	0036f693          	andi	a3,a3,3
 440:	00270613          	addi	a2,a4,2
 444:	00b69463          	bne	a3,a1,44c <__neorv32_rte_core+0x6c>
 448:	00470613          	addi	a2,a4,4
 44c:	34161073          	csrw	mepc,a2
 450:	00b00713          	li	a4,11
 454:	04f77a63          	bgeu	a4,a5,4a8 <__neorv32_rte_core+0xc8>
 458:	69000793          	li	a5,1680
 45c:	000780e7          	jalr	a5
 460:	03c12083          	lw	ra,60(sp)
 464:	03812283          	lw	t0,56(sp)
 468:	03412303          	lw	t1,52(sp)
 46c:	03012383          	lw	t2,48(sp)
 470:	02c12503          	lw	a0,44(sp)
 474:	02812583          	lw	a1,40(sp)
 478:	02412603          	lw	a2,36(sp)
 47c:	02012683          	lw	a3,32(sp)
 480:	01c12703          	lw	a4,28(sp)
 484:	01812783          	lw	a5,24(sp)
 488:	01412803          	lw	a6,20(sp)
 48c:	01012883          	lw	a7,16(sp)
 490:	00c12e03          	lw	t3,12(sp)
 494:	00812e83          	lw	t4,8(sp)
 498:	00412f03          	lw	t5,4(sp)
 49c:	00012f83          	lw	t6,0(sp)
 4a0:	04010113          	addi	sp,sp,64
 4a4:	30200073          	mret
 4a8:	00001737          	lui	a4,0x1
 4ac:	00279793          	slli	a5,a5,0x2
 4b0:	bf870713          	addi	a4,a4,-1032 # bf8 <__etext+0x7c>
 4b4:	00e787b3          	add	a5,a5,a4
 4b8:	0007a783          	lw	a5,0(a5)
 4bc:	00078067          	jr	a5
 4c0:	80000737          	lui	a4,0x80000
 4c4:	ffd74713          	xori	a4,a4,-3
 4c8:	00e787b3          	add	a5,a5,a4
 4cc:	01c00713          	li	a4,28
 4d0:	f8f764e3          	bltu	a4,a5,458 <__neorv32_rte_core+0x78>
 4d4:	00001737          	lui	a4,0x1
 4d8:	00279793          	slli	a5,a5,0x2
 4dc:	c2870713          	addi	a4,a4,-984 # c28 <__etext+0xac>
 4e0:	00e787b3          	add	a5,a5,a4
 4e4:	0007a783          	lw	a5,0(a5)
 4e8:	00078067          	jr	a5
 4ec:	800007b7          	lui	a5,0x80000
 4f0:	0007a783          	lw	a5,0(a5) # 80000000 <__ctr0_io_space_begin+0x80000200>
 4f4:	f69ff06f          	j	45c <__neorv32_rte_core+0x7c>
 4f8:	800007b7          	lui	a5,0x80000
 4fc:	0047a783          	lw	a5,4(a5) # 80000004 <__ctr0_io_space_begin+0x80000204>
 500:	f5dff06f          	j	45c <__neorv32_rte_core+0x7c>
 504:	800007b7          	lui	a5,0x80000
 508:	0087a783          	lw	a5,8(a5) # 80000008 <__ctr0_io_space_begin+0x80000208>
 50c:	f51ff06f          	j	45c <__neorv32_rte_core+0x7c>
 510:	800007b7          	lui	a5,0x80000
 514:	00c7a783          	lw	a5,12(a5) # 8000000c <__ctr0_io_space_begin+0x8000020c>
 518:	f45ff06f          	j	45c <__neorv32_rte_core+0x7c>
 51c:	800007b7          	lui	a5,0x80000
 520:	0107a783          	lw	a5,16(a5) # 80000010 <__ctr0_io_space_begin+0x80000210>
 524:	f39ff06f          	j	45c <__neorv32_rte_core+0x7c>
 528:	800007b7          	lui	a5,0x80000
 52c:	0147a783          	lw	a5,20(a5) # 80000014 <__ctr0_io_space_begin+0x80000214>
 530:	f2dff06f          	j	45c <__neorv32_rte_core+0x7c>
 534:	800007b7          	lui	a5,0x80000
 538:	0187a783          	lw	a5,24(a5) # 80000018 <__ctr0_io_space_begin+0x80000218>
 53c:	f21ff06f          	j	45c <__neorv32_rte_core+0x7c>
 540:	800007b7          	lui	a5,0x80000
 544:	01c7a783          	lw	a5,28(a5) # 8000001c <__ctr0_io_space_begin+0x8000021c>
 548:	f15ff06f          	j	45c <__neorv32_rte_core+0x7c>
 54c:	800007b7          	lui	a5,0x80000
 550:	0207a783          	lw	a5,32(a5) # 80000020 <__ctr0_io_space_begin+0x80000220>
 554:	f09ff06f          	j	45c <__neorv32_rte_core+0x7c>
 558:	800007b7          	lui	a5,0x80000
 55c:	0247a783          	lw	a5,36(a5) # 80000024 <__ctr0_io_space_begin+0x80000224>
 560:	efdff06f          	j	45c <__neorv32_rte_core+0x7c>
 564:	800007b7          	lui	a5,0x80000
 568:	0287a783          	lw	a5,40(a5) # 80000028 <__ctr0_io_space_begin+0x80000228>
 56c:	ef1ff06f          	j	45c <__neorv32_rte_core+0x7c>
 570:	800007b7          	lui	a5,0x80000
 574:	02c7a783          	lw	a5,44(a5) # 8000002c <__ctr0_io_space_begin+0x8000022c>
 578:	ee5ff06f          	j	45c <__neorv32_rte_core+0x7c>
 57c:	800007b7          	lui	a5,0x80000
 580:	0307a783          	lw	a5,48(a5) # 80000030 <__ctr0_io_space_begin+0x80000230>
 584:	ed9ff06f          	j	45c <__neorv32_rte_core+0x7c>
 588:	800007b7          	lui	a5,0x80000
 58c:	0347a783          	lw	a5,52(a5) # 80000034 <__ctr0_io_space_begin+0x80000234>
 590:	ecdff06f          	j	45c <__neorv32_rte_core+0x7c>
 594:	800007b7          	lui	a5,0x80000
 598:	0387a783          	lw	a5,56(a5) # 80000038 <__ctr0_io_space_begin+0x80000238>
 59c:	ec1ff06f          	j	45c <__neorv32_rte_core+0x7c>
 5a0:	800007b7          	lui	a5,0x80000
 5a4:	03c7a783          	lw	a5,60(a5) # 8000003c <__ctr0_io_space_begin+0x8000023c>
 5a8:	eb5ff06f          	j	45c <__neorv32_rte_core+0x7c>
 5ac:	800007b7          	lui	a5,0x80000
 5b0:	0407a783          	lw	a5,64(a5) # 80000040 <__ctr0_io_space_begin+0x80000240>
 5b4:	ea9ff06f          	j	45c <__neorv32_rte_core+0x7c>
 5b8:	8441a783          	lw	a5,-1980(gp) # 80000044 <__neorv32_rte_vector_lut+0x44>
 5bc:	ea1ff06f          	j	45c <__neorv32_rte_core+0x7c>
 5c0:	8481a783          	lw	a5,-1976(gp) # 80000048 <__neorv32_rte_vector_lut+0x48>
 5c4:	e99ff06f          	j	45c <__neorv32_rte_core+0x7c>
 5c8:	84c1a783          	lw	a5,-1972(gp) # 8000004c <__neorv32_rte_vector_lut+0x4c>
 5cc:	e91ff06f          	j	45c <__neorv32_rte_core+0x7c>
 5d0:	8501a783          	lw	a5,-1968(gp) # 80000050 <__neorv32_rte_vector_lut+0x50>
 5d4:	e89ff06f          	j	45c <__neorv32_rte_core+0x7c>
 5d8:	8541a783          	lw	a5,-1964(gp) # 80000054 <__neorv32_rte_vector_lut+0x54>
 5dc:	e81ff06f          	j	45c <__neorv32_rte_core+0x7c>
 5e0:	8581a783          	lw	a5,-1960(gp) # 80000058 <__neorv32_rte_vector_lut+0x58>
 5e4:	e79ff06f          	j	45c <__neorv32_rte_core+0x7c>
 5e8:	85c1a783          	lw	a5,-1956(gp) # 8000005c <__neorv32_rte_vector_lut+0x5c>
 5ec:	e71ff06f          	j	45c <__neorv32_rte_core+0x7c>
 5f0:	8601a783          	lw	a5,-1952(gp) # 80000060 <__neorv32_rte_vector_lut+0x60>
 5f4:	e69ff06f          	j	45c <__neorv32_rte_core+0x7c>
 5f8:	8641a783          	lw	a5,-1948(gp) # 80000064 <__neorv32_rte_vector_lut+0x64>
 5fc:	e61ff06f          	j	45c <__neorv32_rte_core+0x7c>
 600:	8681a783          	lw	a5,-1944(gp) # 80000068 <__neorv32_rte_vector_lut+0x68>
 604:	e59ff06f          	j	45c <__neorv32_rte_core+0x7c>
 608:	86c1a783          	lw	a5,-1940(gp) # 8000006c <__neorv32_rte_vector_lut+0x6c>
 60c:	e51ff06f          	j	45c <__neorv32_rte_core+0x7c>
 610:	8701a783          	lw	a5,-1936(gp) # 80000070 <__neorv32_rte_vector_lut+0x70>
 614:	e49ff06f          	j	45c <__neorv32_rte_core+0x7c>
 618:	0000                	.2byte	0x0
 61a:	0000                	.2byte	0x0
 61c:	0000                	.2byte	0x0
 61e:	0000                	.2byte	0x0

00000620 <__neorv32_rte_print_hex_word>:
 620:	fe010113          	addi	sp,sp,-32
 624:	01212823          	sw	s2,16(sp)
 628:	00050913          	mv	s2,a0
 62c:	00001537          	lui	a0,0x1
 630:	00912a23          	sw	s1,20(sp)
 634:	c9c50513          	addi	a0,a0,-868 # c9c <__etext+0x120>
 638:	000014b7          	lui	s1,0x1
 63c:	00812c23          	sw	s0,24(sp)
 640:	01312623          	sw	s3,12(sp)
 644:	00112e23          	sw	ra,28(sp)
 648:	01c00413          	li	s0,28
 64c:	374000ef          	jal	ra,9c0 <neorv32_uart0_print>
 650:	e9048493          	addi	s1,s1,-368 # e90 <hex_symbols.0>
 654:	ffc00993          	li	s3,-4
 658:	008957b3          	srl	a5,s2,s0
 65c:	00f7f793          	andi	a5,a5,15
 660:	00f487b3          	add	a5,s1,a5
 664:	0007c503          	lbu	a0,0(a5)
 668:	ffc40413          	addi	s0,s0,-4
 66c:	33c000ef          	jal	ra,9a8 <neorv32_uart0_putc>
 670:	ff3414e3          	bne	s0,s3,658 <__neorv32_rte_print_hex_word+0x38>
 674:	01c12083          	lw	ra,28(sp)
 678:	01812403          	lw	s0,24(sp)
 67c:	01412483          	lw	s1,20(sp)
 680:	01012903          	lw	s2,16(sp)
 684:	00c12983          	lw	s3,12(sp)
 688:	02010113          	addi	sp,sp,32
 68c:	00008067          	ret

00000690 <__neorv32_rte_debug_exc_handler>:
 690:	ff010113          	addi	sp,sp,-16
 694:	00112623          	sw	ra,12(sp)
 698:	00812423          	sw	s0,8(sp)
 69c:	00912223          	sw	s1,4(sp)
 6a0:	24c000ef          	jal	ra,8ec <neorv32_uart0_available>
 6a4:	1a050e63          	beqz	a0,860 <__neorv32_rte_debug_exc_handler+0x1d0>
 6a8:	00001537          	lui	a0,0x1
 6ac:	ca050513          	addi	a0,a0,-864 # ca0 <__etext+0x124>
 6b0:	310000ef          	jal	ra,9c0 <neorv32_uart0_print>
 6b4:	34202473          	csrr	s0,mcause
 6b8:	00900713          	li	a4,9
 6bc:	00f47793          	andi	a5,s0,15
 6c0:	03078493          	addi	s1,a5,48
 6c4:	00f77463          	bgeu	a4,a5,6cc <__neorv32_rte_debug_exc_handler+0x3c>
 6c8:	05778493          	addi	s1,a5,87
 6cc:	00b00793          	li	a5,11
 6d0:	0087ee63          	bltu	a5,s0,6ec <__neorv32_rte_debug_exc_handler+0x5c>
 6d4:	00001737          	lui	a4,0x1
 6d8:	00241793          	slli	a5,s0,0x2
 6dc:	e6070713          	addi	a4,a4,-416 # e60 <__etext+0x2e4>
 6e0:	00e787b3          	add	a5,a5,a4
 6e4:	0007a783          	lw	a5,0(a5)
 6e8:	00078067          	jr	a5
 6ec:	800007b7          	lui	a5,0x80000
 6f0:	00b78713          	addi	a4,a5,11 # 8000000b <__ctr0_io_space_begin+0x8000020b>
 6f4:	14e40463          	beq	s0,a4,83c <__neorv32_rte_debug_exc_handler+0x1ac>
 6f8:	02876663          	bltu	a4,s0,724 <__neorv32_rte_debug_exc_handler+0x94>
 6fc:	00378713          	addi	a4,a5,3
 700:	12e40263          	beq	s0,a4,824 <__neorv32_rte_debug_exc_handler+0x194>
 704:	00778793          	addi	a5,a5,7
 708:	12f40463          	beq	s0,a5,830 <__neorv32_rte_debug_exc_handler+0x1a0>
 70c:	00001537          	lui	a0,0x1
 710:	e0050513          	addi	a0,a0,-512 # e00 <__etext+0x284>
 714:	2ac000ef          	jal	ra,9c0 <neorv32_uart0_print>
 718:	00040513          	mv	a0,s0
 71c:	f05ff0ef          	jal	ra,620 <__neorv32_rte_print_hex_word>
 720:	0280006f          	j	748 <__neorv32_rte_debug_exc_handler+0xb8>
 724:	ff07c793          	xori	a5,a5,-16
 728:	00f407b3          	add	a5,s0,a5
 72c:	00f00713          	li	a4,15
 730:	fcf76ee3          	bltu	a4,a5,70c <__neorv32_rte_debug_exc_handler+0x7c>
 734:	00001537          	lui	a0,0x1
 738:	df050513          	addi	a0,a0,-528 # df0 <__etext+0x274>
 73c:	284000ef          	jal	ra,9c0 <neorv32_uart0_print>
 740:	00048513          	mv	a0,s1
 744:	264000ef          	jal	ra,9a8 <neorv32_uart0_putc>
 748:	00001537          	lui	a0,0x1
 74c:	e4450513          	addi	a0,a0,-444 # e44 <__etext+0x2c8>
 750:	270000ef          	jal	ra,9c0 <neorv32_uart0_print>
 754:	34002573          	csrr	a0,mscratch
 758:	ec9ff0ef          	jal	ra,620 <__neorv32_rte_print_hex_word>
 75c:	00001537          	lui	a0,0x1
 760:	e4c50513          	addi	a0,a0,-436 # e4c <__etext+0x2d0>
 764:	25c000ef          	jal	ra,9c0 <neorv32_uart0_print>
 768:	34302573          	csrr	a0,mtval
 76c:	eb5ff0ef          	jal	ra,620 <__neorv32_rte_print_hex_word>
 770:	00812403          	lw	s0,8(sp)
 774:	00c12083          	lw	ra,12(sp)
 778:	00412483          	lw	s1,4(sp)
 77c:	00001537          	lui	a0,0x1
 780:	e5850513          	addi	a0,a0,-424 # e58 <__etext+0x2dc>
 784:	01010113          	addi	sp,sp,16
 788:	2380006f          	j	9c0 <neorv32_uart0_print>
 78c:	00001537          	lui	a0,0x1
 790:	ca850513          	addi	a0,a0,-856 # ca8 <__etext+0x12c>
 794:	22c000ef          	jal	ra,9c0 <neorv32_uart0_print>
 798:	fb1ff06f          	j	748 <__neorv32_rte_debug_exc_handler+0xb8>
 79c:	00001537          	lui	a0,0x1
 7a0:	cc850513          	addi	a0,a0,-824 # cc8 <__etext+0x14c>
 7a4:	21c000ef          	jal	ra,9c0 <neorv32_uart0_print>
 7a8:	f7c02783          	lw	a5,-132(zero) # ffffff7c <__ctr0_io_space_begin+0x17c>
 7ac:	0a07d463          	bgez	a5,854 <__neorv32_rte_debug_exc_handler+0x1c4>
 7b0:	0017f793          	andi	a5,a5,1
 7b4:	08078a63          	beqz	a5,848 <__neorv32_rte_debug_exc_handler+0x1b8>
 7b8:	00001537          	lui	a0,0x1
 7bc:	e1850513          	addi	a0,a0,-488 # e18 <__etext+0x29c>
 7c0:	fd5ff06f          	j	794 <__neorv32_rte_debug_exc_handler+0x104>
 7c4:	00001537          	lui	a0,0x1
 7c8:	ce450513          	addi	a0,a0,-796 # ce4 <__etext+0x168>
 7cc:	fc9ff06f          	j	794 <__neorv32_rte_debug_exc_handler+0x104>
 7d0:	00001537          	lui	a0,0x1
 7d4:	cf850513          	addi	a0,a0,-776 # cf8 <__etext+0x17c>
 7d8:	fbdff06f          	j	794 <__neorv32_rte_debug_exc_handler+0x104>
 7dc:	00001537          	lui	a0,0x1
 7e0:	d0450513          	addi	a0,a0,-764 # d04 <__etext+0x188>
 7e4:	fb1ff06f          	j	794 <__neorv32_rte_debug_exc_handler+0x104>
 7e8:	00001537          	lui	a0,0x1
 7ec:	d1c50513          	addi	a0,a0,-740 # d1c <__etext+0x1a0>
 7f0:	fb5ff06f          	j	7a4 <__neorv32_rte_debug_exc_handler+0x114>
 7f4:	00001537          	lui	a0,0x1
 7f8:	d3050513          	addi	a0,a0,-720 # d30 <__etext+0x1b4>
 7fc:	f99ff06f          	j	794 <__neorv32_rte_debug_exc_handler+0x104>
 800:	00001537          	lui	a0,0x1
 804:	d4c50513          	addi	a0,a0,-692 # d4c <__etext+0x1d0>
 808:	f9dff06f          	j	7a4 <__neorv32_rte_debug_exc_handler+0x114>
 80c:	00001537          	lui	a0,0x1
 810:	d6050513          	addi	a0,a0,-672 # d60 <__etext+0x1e4>
 814:	f81ff06f          	j	794 <__neorv32_rte_debug_exc_handler+0x104>
 818:	00001537          	lui	a0,0x1
 81c:	d8050513          	addi	a0,a0,-640 # d80 <__etext+0x204>
 820:	f75ff06f          	j	794 <__neorv32_rte_debug_exc_handler+0x104>
 824:	00001537          	lui	a0,0x1
 828:	da050513          	addi	a0,a0,-608 # da0 <__etext+0x224>
 82c:	f69ff06f          	j	794 <__neorv32_rte_debug_exc_handler+0x104>
 830:	00001537          	lui	a0,0x1
 834:	dbc50513          	addi	a0,a0,-580 # dbc <__etext+0x240>
 838:	f5dff06f          	j	794 <__neorv32_rte_debug_exc_handler+0x104>
 83c:	00001537          	lui	a0,0x1
 840:	dd450513          	addi	a0,a0,-556 # dd4 <__etext+0x258>
 844:	f51ff06f          	j	794 <__neorv32_rte_debug_exc_handler+0x104>
 848:	00001537          	lui	a0,0x1
 84c:	e2850513          	addi	a0,a0,-472 # e28 <__etext+0x2ac>
 850:	f45ff06f          	j	794 <__neorv32_rte_debug_exc_handler+0x104>
 854:	00001537          	lui	a0,0x1
 858:	e3850513          	addi	a0,a0,-456 # e38 <__etext+0x2bc>
 85c:	f39ff06f          	j	794 <__neorv32_rte_debug_exc_handler+0x104>
 860:	00c12083          	lw	ra,12(sp)
 864:	00812403          	lw	s0,8(sp)
 868:	00412483          	lw	s1,4(sp)
 86c:	01010113          	addi	sp,sp,16
 870:	00008067          	ret

00000874 <neorv32_rte_exception_uninstall>:
 874:	01f00793          	li	a5,31
 878:	02a7e263          	bltu	a5,a0,89c <neorv32_rte_exception_uninstall+0x28>
 87c:	800007b7          	lui	a5,0x80000
 880:	00251513          	slli	a0,a0,0x2
 884:	00078793          	mv	a5,a5
 888:	00a787b3          	add	a5,a5,a0
 88c:	69000713          	li	a4,1680
 890:	00e7a023          	sw	a4,0(a5) # 80000000 <__ctr0_io_space_begin+0x80000200>
 894:	00000513          	li	a0,0
 898:	00008067          	ret
 89c:	00100513          	li	a0,1
 8a0:	00008067          	ret

000008a4 <neorv32_rte_setup>:
 8a4:	ff010113          	addi	sp,sp,-16
 8a8:	00112623          	sw	ra,12(sp)
 8ac:	00812423          	sw	s0,8(sp)
 8b0:	00912223          	sw	s1,4(sp)
 8b4:	3e000793          	li	a5,992
 8b8:	30579073          	csrw	mtvec,a5
 8bc:	00000413          	li	s0,0
 8c0:	01d00493          	li	s1,29
 8c4:	00040513          	mv	a0,s0
 8c8:	00140413          	addi	s0,s0,1
 8cc:	0ff47413          	zext.b	s0,s0
 8d0:	fa5ff0ef          	jal	ra,874 <neorv32_rte_exception_uninstall>
 8d4:	fe9418e3          	bne	s0,s1,8c4 <neorv32_rte_setup+0x20>
 8d8:	00c12083          	lw	ra,12(sp)
 8dc:	00812403          	lw	s0,8(sp)
 8e0:	00412483          	lw	s1,4(sp)
 8e4:	01010113          	addi	sp,sp,16
 8e8:	00008067          	ret

000008ec <neorv32_uart0_available>:
 8ec:	fe802503          	lw	a0,-24(zero) # ffffffe8 <__ctr0_io_space_begin+0x1e8>
 8f0:	01255513          	srli	a0,a0,0x12
 8f4:	00157513          	andi	a0,a0,1
 8f8:	00008067          	ret

000008fc <neorv32_uart0_setup>:
 8fc:	ff010113          	addi	sp,sp,-16
 900:	00812423          	sw	s0,8(sp)
 904:	00912223          	sw	s1,4(sp)
 908:	00112623          	sw	ra,12(sp)
 90c:	fa002023          	sw	zero,-96(zero) # ffffffa0 <__ctr0_io_space_begin+0x1a0>
 910:	fe002783          	lw	a5,-32(zero) # ffffffe0 <__ctr0_io_space_begin+0x1e0>
 914:	00058413          	mv	s0,a1
 918:	00151593          	slli	a1,a0,0x1
 91c:	00078513          	mv	a0,a5
 920:	00060493          	mv	s1,a2
 924:	1ac000ef          	jal	ra,ad0 <__hidden___udivsi3>
 928:	01051513          	slli	a0,a0,0x10
 92c:	000017b7          	lui	a5,0x1
 930:	01055513          	srli	a0,a0,0x10
 934:	00000713          	li	a4,0
 938:	ffe78793          	addi	a5,a5,-2 # ffe <__crt0_copy_data_src_begin+0x15e>
 93c:	04a7e463          	bltu	a5,a0,984 <neorv32_uart0_setup+0x88>
 940:	0034f493          	andi	s1,s1,3
 944:	01449493          	slli	s1,s1,0x14
 948:	00347413          	andi	s0,s0,3
 94c:	fff50793          	addi	a5,a0,-1
 950:	0097e7b3          	or	a5,a5,s1
 954:	01641413          	slli	s0,s0,0x16
 958:	0087e7b3          	or	a5,a5,s0
 95c:	01871713          	slli	a4,a4,0x18
 960:	00c12083          	lw	ra,12(sp)
 964:	00812403          	lw	s0,8(sp)
 968:	00e7e7b3          	or	a5,a5,a4
 96c:	10000737          	lui	a4,0x10000
 970:	00e7e7b3          	or	a5,a5,a4
 974:	faf02023          	sw	a5,-96(zero) # ffffffa0 <__ctr0_io_space_begin+0x1a0>
 978:	00412483          	lw	s1,4(sp)
 97c:	01010113          	addi	sp,sp,16
 980:	00008067          	ret
 984:	ffe70693          	addi	a3,a4,-2 # ffffffe <__crt0_copy_data_src_begin+0xffff15e>
 988:	0fd6f693          	andi	a3,a3,253
 98c:	00069a63          	bnez	a3,9a0 <neorv32_uart0_setup+0xa4>
 990:	00355513          	srli	a0,a0,0x3
 994:	00170713          	addi	a4,a4,1
 998:	0ff77713          	zext.b	a4,a4
 99c:	fa1ff06f          	j	93c <neorv32_uart0_setup+0x40>
 9a0:	00155513          	srli	a0,a0,0x1
 9a4:	ff1ff06f          	j	994 <neorv32_uart0_setup+0x98>

000009a8 <neorv32_uart0_putc>:
 9a8:	00040737          	lui	a4,0x40
 9ac:	fa002783          	lw	a5,-96(zero) # ffffffa0 <__ctr0_io_space_begin+0x1a0>
 9b0:	00e7f7b3          	and	a5,a5,a4
 9b4:	fe079ce3          	bnez	a5,9ac <neorv32_uart0_putc+0x4>
 9b8:	faa02223          	sw	a0,-92(zero) # ffffffa4 <__ctr0_io_space_begin+0x1a4>
 9bc:	00008067          	ret

000009c0 <neorv32_uart0_print>:
 9c0:	ff010113          	addi	sp,sp,-16
 9c4:	00812423          	sw	s0,8(sp)
 9c8:	01212023          	sw	s2,0(sp)
 9cc:	00112623          	sw	ra,12(sp)
 9d0:	00912223          	sw	s1,4(sp)
 9d4:	00050413          	mv	s0,a0
 9d8:	00a00913          	li	s2,10
 9dc:	00044483          	lbu	s1,0(s0)
 9e0:	00140413          	addi	s0,s0,1
 9e4:	00049e63          	bnez	s1,a00 <neorv32_uart0_print+0x40>
 9e8:	00c12083          	lw	ra,12(sp)
 9ec:	00812403          	lw	s0,8(sp)
 9f0:	00412483          	lw	s1,4(sp)
 9f4:	00012903          	lw	s2,0(sp)
 9f8:	01010113          	addi	sp,sp,16
 9fc:	00008067          	ret
 a00:	01249663          	bne	s1,s2,a0c <neorv32_uart0_print+0x4c>
 a04:	00d00513          	li	a0,13
 a08:	fa1ff0ef          	jal	ra,9a8 <neorv32_uart0_putc>
 a0c:	00048513          	mv	a0,s1
 a10:	f99ff0ef          	jal	ra,9a8 <neorv32_uart0_putc>
 a14:	fc9ff06f          	j	9dc <neorv32_uart0_print+0x1c>

00000a18 <__mulsi3>:
 a18:	00050613          	mv	a2,a0
 a1c:	00000513          	li	a0,0
 a20:	0015f693          	andi	a3,a1,1
 a24:	00068463          	beqz	a3,a2c <__mulsi3+0x14>
 a28:	00c50533          	add	a0,a0,a2
 a2c:	0015d593          	srli	a1,a1,0x1
 a30:	00161613          	slli	a2,a2,0x1
 a34:	fe0596e3          	bnez	a1,a20 <__mulsi3+0x8>
 a38:	00008067          	ret

00000a3c <__muldi3>:
 a3c:	00050e13          	mv	t3,a0
 a40:	ff010113          	addi	sp,sp,-16
 a44:	00068313          	mv	t1,a3
 a48:	00112623          	sw	ra,12(sp)
 a4c:	00060513          	mv	a0,a2
 a50:	000e0893          	mv	a7,t3
 a54:	00060693          	mv	a3,a2
 a58:	00000713          	li	a4,0
 a5c:	00000793          	li	a5,0
 a60:	00000813          	li	a6,0
 a64:	0016fe93          	andi	t4,a3,1
 a68:	00171613          	slli	a2,a4,0x1
 a6c:	000e8a63          	beqz	t4,a80 <__muldi3+0x44>
 a70:	01088833          	add	a6,a7,a6
 a74:	00e787b3          	add	a5,a5,a4
 a78:	01183733          	sltu	a4,a6,a7
 a7c:	00f707b3          	add	a5,a4,a5
 a80:	01f8d713          	srli	a4,a7,0x1f
 a84:	0016d693          	srli	a3,a3,0x1
 a88:	00e66733          	or	a4,a2,a4
 a8c:	00189893          	slli	a7,a7,0x1
 a90:	fc069ae3          	bnez	a3,a64 <__muldi3+0x28>
 a94:	00058663          	beqz	a1,aa0 <__muldi3+0x64>
 a98:	f81ff0ef          	jal	ra,a18 <__mulsi3>
 a9c:	00a787b3          	add	a5,a5,a0
 aa0:	00030a63          	beqz	t1,ab4 <__muldi3+0x78>
 aa4:	000e0513          	mv	a0,t3
 aa8:	00030593          	mv	a1,t1
 aac:	f6dff0ef          	jal	ra,a18 <__mulsi3>
 ab0:	00f507b3          	add	a5,a0,a5
 ab4:	00c12083          	lw	ra,12(sp)
 ab8:	00080513          	mv	a0,a6
 abc:	00078593          	mv	a1,a5
 ac0:	01010113          	addi	sp,sp,16
 ac4:	00008067          	ret

00000ac8 <__divsi3>:
 ac8:	06054063          	bltz	a0,b28 <__umodsi3+0x10>
 acc:	0605c663          	bltz	a1,b38 <__umodsi3+0x20>

00000ad0 <__hidden___udivsi3>:
 ad0:	00058613          	mv	a2,a1
 ad4:	00050593          	mv	a1,a0
 ad8:	fff00513          	li	a0,-1
 adc:	02060c63          	beqz	a2,b14 <__hidden___udivsi3+0x44>
 ae0:	00100693          	li	a3,1
 ae4:	00b67a63          	bgeu	a2,a1,af8 <__hidden___udivsi3+0x28>
 ae8:	00c05863          	blez	a2,af8 <__hidden___udivsi3+0x28>
 aec:	00161613          	slli	a2,a2,0x1
 af0:	00169693          	slli	a3,a3,0x1
 af4:	feb66ae3          	bltu	a2,a1,ae8 <__hidden___udivsi3+0x18>
 af8:	00000513          	li	a0,0
 afc:	00c5e663          	bltu	a1,a2,b08 <__hidden___udivsi3+0x38>
 b00:	40c585b3          	sub	a1,a1,a2
 b04:	00d56533          	or	a0,a0,a3
 b08:	0016d693          	srli	a3,a3,0x1
 b0c:	00165613          	srli	a2,a2,0x1
 b10:	fe0696e3          	bnez	a3,afc <__hidden___udivsi3+0x2c>
 b14:	00008067          	ret

00000b18 <__umodsi3>:
 b18:	00008293          	mv	t0,ra
 b1c:	fb5ff0ef          	jal	ra,ad0 <__hidden___udivsi3>
 b20:	00058513          	mv	a0,a1
 b24:	00028067          	jr	t0
 b28:	40a00533          	neg	a0,a0
 b2c:	00b04863          	bgtz	a1,b3c <__umodsi3+0x24>
 b30:	40b005b3          	neg	a1,a1
 b34:	f9dff06f          	j	ad0 <__hidden___udivsi3>
 b38:	40b005b3          	neg	a1,a1
 b3c:	00008293          	mv	t0,ra
 b40:	f91ff0ef          	jal	ra,ad0 <__hidden___udivsi3>
 b44:	40a00533          	neg	a0,a0
 b48:	00028067          	jr	t0

00000b4c <__modsi3>:
 b4c:	00008293          	mv	t0,ra
 b50:	0005ca63          	bltz	a1,b64 <__modsi3+0x18>
 b54:	00054c63          	bltz	a0,b6c <__modsi3+0x20>
 b58:	f79ff0ef          	jal	ra,ad0 <__hidden___udivsi3>
 b5c:	00058513          	mv	a0,a1
 b60:	00028067          	jr	t0
 b64:	40b005b3          	neg	a1,a1
 b68:	fe0558e3          	bgez	a0,b58 <__modsi3+0xc>
 b6c:	40a00533          	neg	a0,a0
 b70:	f61ff0ef          	jal	ra,ad0 <__hidden___udivsi3>
 b74:	40b00533          	neg	a0,a1
 b78:	00028067          	jr	t0
