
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
  c8:	87818613          	addi	a2,gp,-1928 # 80000078 <__BSS_END__>

000000cc <__crt0_clear_bss_loop>:
  cc:	00c5d863          	bge	a1,a2,dc <__crt0_clear_bss_loop_end>
  d0:	00058023          	sb	zero,0(a1)
  d4:	00158593          	addi	a1,a1,1
  d8:	ff5ff06f          	j	cc <__crt0_clear_bss_loop>

000000dc <__crt0_clear_bss_loop_end>:
  dc:	00001597          	auipc	a1,0x1
  e0:	2a858593          	addi	a1,a1,680 # 1384 <__crt0_copy_data_src_begin>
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
 190:	b0050513          	addi	a0,a0,-1280 # 4b00 <__crt0_copy_data_src_begin+0x377c>
 194:	00112623          	sw	ra,12(sp)
 198:	22d000ef          	jal	ra,bc4 <neorv32_uart0_setup>
 19c:	318000ef          	jal	ra,4b4 <neorv32_gpio_available>
 1a0:	00050c63          	beqz	a0,1b8 <main+0x38>
 1a4:	085000ef          	jal	ra,a28 <neorv32_rte_setup>
 1a8:	00001537          	lui	a0,0x1
 1ac:	07c50513          	addi	a0,a0,124 # 107c <__etext+0xa8>
 1b0:	2d9000ef          	jal	ra,c88 <neorv32_uart0_print>
 1b4:	13c000ef          	jal	ra,2f0 <newPeriph_demo>
 1b8:	00001537          	lui	a0,0x1
 1bc:	05850513          	addi	a0,a0,88 # 1058 <__etext+0x84>
 1c0:	2c9000ef          	jal	ra,c88 <neorv32_uart0_print>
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
 1e8:	0ac78793          	addi	a5,a5,172 # 10ac <CSWTCH.8>
 1ec:	00a787b3          	add	a5,a5,a0
 1f0:	0007c503          	lbu	a0,0(a5)
 1f4:	00008067          	ret
 1f8:	02d00513          	li	a0,45
 1fc:	00008067          	ret

00000200 <leerKeypad>:
 200:	fe010113          	addi	sp,sp,-32
 204:	00500513          	li	a0,5
 208:	00112e23          	sw	ra,28(sp)
 20c:	00912a23          	sw	s1,20(sp)
 210:	01312623          	sw	s3,12(sp)
 214:	01412423          	sw	s4,8(sp)
 218:	01512223          	sw	s5,4(sp)
 21c:	00812c23          	sw	s0,24(sp)
 220:	01212823          	sw	s2,16(sp)
 224:	2a0000ef          	jal	ra,4c4 <neorv32_gpio_pin_set>
 228:	00600513          	li	a0,6
 22c:	298000ef          	jal	ra,4c4 <neorv32_gpio_pin_set>
 230:	00700513          	li	a0,7
 234:	290000ef          	jal	ra,4c4 <neorv32_gpio_pin_set>
 238:	00800513          	li	a0,8
 23c:	288000ef          	jal	ra,4c4 <neorv32_gpio_pin_set>
 240:	00000493          	li	s1,0
 244:	80000a37          	lui	s4,0x80000
 248:	800009b7          	lui	s3,0x80000
 24c:	00400a93          	li	s5,4
 250:	00548913          	addi	s2,s1,5
 254:	00090513          	mv	a0,s2
 258:	29c000ef          	jal	ra,4f4 <neorv32_gpio_pin_clr>
 25c:	00100513          	li	a0,1
 260:	198000ef          	jal	ra,3f8 <neorv32_cpu_delay_ms>
 264:	00000413          	li	s0,0
 268:	00340513          	addi	a0,s0,3
 26c:	2bc000ef          	jal	ra,528 <neorv32_gpio_pin_get>
 270:	04051463          	bnez	a0,2b8 <leerKeypad+0xb8>
 274:	00048593          	mv	a1,s1
 278:	00040513          	mv	a0,s0
 27c:	f59ff0ef          	jal	ra,1d4 <translateKey>
 280:	0009c783          	lbu	a5,0(s3) # 80000000 <__ctr0_io_space_begin+0x80000200>
 284:	00aa00a3          	sb	a0,1(s4) # 80000001 <__ctr0_io_space_begin+0x80000201>
 288:	02a78863          	beq	a5,a0,2b8 <leerKeypad+0xb8>
 28c:	02050663          	beqz	a0,2b8 <leerKeypad+0xb8>
 290:	00a98023          	sb	a0,0(s3)
 294:	01c12083          	lw	ra,28(sp)
 298:	01812403          	lw	s0,24(sp)
 29c:	01412483          	lw	s1,20(sp)
 2a0:	01012903          	lw	s2,16(sp)
 2a4:	00c12983          	lw	s3,12(sp)
 2a8:	00812a03          	lw	s4,8(sp)
 2ac:	00412a83          	lw	s5,4(sp)
 2b0:	02010113          	addi	sp,sp,32
 2b4:	00008067          	ret
 2b8:	00140413          	addi	s0,s0,1
 2bc:	fb5416e3          	bne	s0,s5,268 <leerKeypad+0x68>
 2c0:	00090513          	mv	a0,s2
 2c4:	00148493          	addi	s1,s1,1
 2c8:	1fc000ef          	jal	ra,4c4 <neorv32_gpio_pin_set>
 2cc:	f88492e3          	bne	s1,s0,250 <leerKeypad+0x50>
 2d0:	800007b7          	lui	a5,0x80000
 2d4:	0017c703          	lbu	a4,1(a5) # 80000001 <__ctr0_io_space_begin+0x80000201>
 2d8:	00071663          	bnez	a4,2e4 <leerKeypad+0xe4>
 2dc:	80000737          	lui	a4,0x80000
 2e0:	00070023          	sb	zero,0(a4) # 80000000 <__ctr0_io_space_begin+0x80000200>
 2e4:	000780a3          	sb	zero,1(a5)
 2e8:	00000513          	li	a0,0
 2ec:	fa9ff06f          	j	294 <leerKeypad+0x94>

000002f0 <newPeriph_demo>:
 2f0:	fd010113          	addi	sp,sp,-48
 2f4:	00000513          	li	a0,0
 2f8:	00000593          	li	a1,0
 2fc:	02812423          	sw	s0,40(sp)
 300:	03212023          	sw	s2,32(sp)
 304:	01312e23          	sw	s3,28(sp)
 308:	01412c23          	sw	s4,24(sp)
 30c:	01512a23          	sw	s5,20(sp)
 310:	01612823          	sw	s6,16(sp)
 314:	02112623          	sw	ra,44(sp)
 318:	02912223          	sw	s1,36(sp)
 31c:	01712623          	sw	s7,12(sp)
 320:	01812423          	sw	s8,8(sp)
 324:	01912223          	sw	s9,4(sp)
 328:	01a12023          	sw	s10,0(sp)
 32c:	00000413          	li	s0,0
 330:	21c000ef          	jal	ra,54c <neorv32_gpio_port_set>
 334:	900009b7          	lui	s3,0x90000
 338:	00001a37          	lui	s4,0x1
 33c:	00001ab7          	lui	s5,0x1
 340:	00001b37          	lui	s6,0x1
 344:	00001937          	lui	s2,0x1
 348:	00241493          	slli	s1,s0,0x2
 34c:	013484b3          	add	s1,s1,s3
 350:	00900c13          	li	s8,9
 354:	04600c93          	li	s9,70
 358:	04500b93          	li	s7,69
 35c:	ea5ff0ef          	jal	ra,200 <leerKeypad>
 360:	00050593          	mv	a1,a0
 364:	fe050ce3          	beqz	a0,35c <newPeriph_demo+0x6c>
 368:	fd050d13          	addi	s10,a0,-48
 36c:	0ffd7d13          	zext.b	s10,s10
 370:	01ac6c63          	bltu	s8,s10,388 <newPeriph_demo+0x98>
 374:	00040613          	mv	a2,s0
 378:	fd4b0513          	addi	a0,s6,-44 # fd4 <__etext>
 37c:	165000ef          	jal	ra,ce0 <neorv32_uart0_printf>
 380:	01a4a023          	sw	s10,0(s1)
 384:	fd9ff06f          	j	35c <newPeriph_demo+0x6c>
 388:	03951063          	bne	a0,s9,3a8 <newPeriph_demo+0xb8>
 38c:	00040593          	mv	a1,s0
 390:	ffca0513          	addi	a0,s4,-4 # ffc <__etext+0x28>
 394:	14d000ef          	jal	ra,ce0 <neorv32_uart0_printf>
 398:	0004a583          	lw	a1,0(s1)
 39c:	014a8513          	addi	a0,s5,20 # 1014 <__etext+0x40>
 3a0:	141000ef          	jal	ra,ce0 <neorv32_uart0_printf>
 3a4:	fb9ff06f          	j	35c <newPeriph_demo+0x6c>
 3a8:	fb751ae3          	bne	a0,s7,35c <newPeriph_demo+0x6c>
 3ac:	00140413          	addi	s0,s0,1
 3b0:	00400793          	li	a5,4
 3b4:	00f41463          	bne	s0,a5,3bc <newPeriph_demo+0xcc>
 3b8:	00000413          	li	s0,0
 3bc:	00040593          	mv	a1,s0
 3c0:	03090513          	addi	a0,s2,48 # 1030 <__etext+0x5c>
 3c4:	11d000ef          	jal	ra,ce0 <neorv32_uart0_printf>
 3c8:	f81ff06f          	j	348 <newPeriph_demo+0x58>

000003cc <neorv32_cpu_get_systime>:
 3cc:	ff010113          	addi	sp,sp,-16
 3d0:	c81026f3          	rdtimeh	a3
 3d4:	c0102773          	rdtime	a4
 3d8:	c81027f3          	rdtimeh	a5
 3dc:	fed79ae3          	bne	a5,a3,3d0 <neorv32_cpu_get_systime+0x4>
 3e0:	00e12023          	sw	a4,0(sp)
 3e4:	00f12223          	sw	a5,4(sp)
 3e8:	00012503          	lw	a0,0(sp)
 3ec:	00412583          	lw	a1,4(sp)
 3f0:	01010113          	addi	sp,sp,16
 3f4:	00008067          	ret

000003f8 <neorv32_cpu_delay_ms>:
 3f8:	fd010113          	addi	sp,sp,-48
 3fc:	00a12623          	sw	a0,12(sp)
 400:	fe002503          	lw	a0,-32(zero) # ffffffe0 <__ctr0_io_space_begin+0x1e0>
 404:	3e800593          	li	a1,1000
 408:	02112623          	sw	ra,44(sp)
 40c:	02812423          	sw	s0,40(sp)
 410:	02912223          	sw	s1,36(sp)
 414:	03212023          	sw	s2,32(sp)
 418:	01312e23          	sw	s3,28(sp)
 41c:	30d000ef          	jal	ra,f28 <__hidden___udivsi3>
 420:	00c12603          	lw	a2,12(sp)
 424:	00000693          	li	a3,0
 428:	00000593          	li	a1,0
 42c:	269000ef          	jal	ra,e94 <__muldi3>
 430:	00050413          	mv	s0,a0
 434:	00058993          	mv	s3,a1
 438:	f95ff0ef          	jal	ra,3cc <neorv32_cpu_get_systime>
 43c:	00058913          	mv	s2,a1
 440:	00050493          	mv	s1,a0
 444:	f89ff0ef          	jal	ra,3cc <neorv32_cpu_get_systime>
 448:	00b96663          	bltu	s2,a1,454 <neorv32_cpu_delay_ms+0x5c>
 44c:	05259263          	bne	a1,s2,490 <neorv32_cpu_delay_ms+0x98>
 450:	04a4f063          	bgeu	s1,a0,490 <neorv32_cpu_delay_ms+0x98>
 454:	008484b3          	add	s1,s1,s0
 458:	0084b433          	sltu	s0,s1,s0
 45c:	01390933          	add	s2,s2,s3
 460:	01240433          	add	s0,s0,s2
 464:	f69ff0ef          	jal	ra,3cc <neorv32_cpu_get_systime>
 468:	fe85eee3          	bltu	a1,s0,464 <neorv32_cpu_delay_ms+0x6c>
 46c:	00b41463          	bne	s0,a1,474 <neorv32_cpu_delay_ms+0x7c>
 470:	fe956ae3          	bltu	a0,s1,464 <neorv32_cpu_delay_ms+0x6c>
 474:	02c12083          	lw	ra,44(sp)
 478:	02812403          	lw	s0,40(sp)
 47c:	02412483          	lw	s1,36(sp)
 480:	02012903          	lw	s2,32(sp)
 484:	01c12983          	lw	s3,28(sp)
 488:	03010113          	addi	sp,sp,48
 48c:	00008067          	ret
 490:	01c99993          	slli	s3,s3,0x1c
 494:	00445413          	srli	s0,s0,0x4
 498:	0089e433          	or	s0,s3,s0

0000049c <__neorv32_cpu_delay_ms_start>:
 49c:	00040a63          	beqz	s0,4b0 <__neorv32_cpu_delay_ms_end>
 4a0:	00040863          	beqz	s0,4b0 <__neorv32_cpu_delay_ms_end>
 4a4:	fff40413          	addi	s0,s0,-1
 4a8:	00000013          	nop
 4ac:	ff1ff06f          	j	49c <__neorv32_cpu_delay_ms_start>

000004b0 <__neorv32_cpu_delay_ms_end>:
 4b0:	fc5ff06f          	j	474 <neorv32_cpu_delay_ms+0x7c>

000004b4 <neorv32_gpio_available>:
 4b4:	fe802503          	lw	a0,-24(zero) # ffffffe8 <__ctr0_io_space_begin+0x1e8>
 4b8:	01055513          	srli	a0,a0,0x10
 4bc:	00157513          	andi	a0,a0,1
 4c0:	00008067          	ret

000004c4 <neorv32_gpio_pin_set>:
 4c4:	00100793          	li	a5,1
 4c8:	01f00713          	li	a4,31
 4cc:	00a797b3          	sll	a5,a5,a0
 4d0:	00a74a63          	blt	a4,a0,4e4 <neorv32_gpio_pin_set+0x20>
 4d4:	fc802703          	lw	a4,-56(zero) # ffffffc8 <__ctr0_io_space_begin+0x1c8>
 4d8:	00f767b3          	or	a5,a4,a5
 4dc:	fcf02423          	sw	a5,-56(zero) # ffffffc8 <__ctr0_io_space_begin+0x1c8>
 4e0:	00008067          	ret
 4e4:	fcc02703          	lw	a4,-52(zero) # ffffffcc <__ctr0_io_space_begin+0x1cc>
 4e8:	00f767b3          	or	a5,a4,a5
 4ec:	fcf02623          	sw	a5,-52(zero) # ffffffcc <__ctr0_io_space_begin+0x1cc>
 4f0:	00008067          	ret

000004f4 <neorv32_gpio_pin_clr>:
 4f4:	00100793          	li	a5,1
 4f8:	00a797b3          	sll	a5,a5,a0
 4fc:	01f00713          	li	a4,31
 500:	fff7c793          	not	a5,a5
 504:	00a74a63          	blt	a4,a0,518 <neorv32_gpio_pin_clr+0x24>
 508:	fc802703          	lw	a4,-56(zero) # ffffffc8 <__ctr0_io_space_begin+0x1c8>
 50c:	00f777b3          	and	a5,a4,a5
 510:	fcf02423          	sw	a5,-56(zero) # ffffffc8 <__ctr0_io_space_begin+0x1c8>
 514:	00008067          	ret
 518:	fcc02703          	lw	a4,-52(zero) # ffffffcc <__ctr0_io_space_begin+0x1cc>
 51c:	00f777b3          	and	a5,a4,a5
 520:	fcf02623          	sw	a5,-52(zero) # ffffffcc <__ctr0_io_space_begin+0x1cc>
 524:	00008067          	ret

00000528 <neorv32_gpio_pin_get>:
 528:	00100793          	li	a5,1
 52c:	01f00713          	li	a4,31
 530:	00a797b3          	sll	a5,a5,a0
 534:	00a74863          	blt	a4,a0,544 <neorv32_gpio_pin_get+0x1c>
 538:	fc002703          	lw	a4,-64(zero) # ffffffc0 <__ctr0_io_space_begin+0x1c0>
 53c:	00f77533          	and	a0,a4,a5
 540:	00008067          	ret
 544:	fc402703          	lw	a4,-60(zero) # ffffffc4 <__ctr0_io_space_begin+0x1c4>
 548:	ff5ff06f          	j	53c <neorv32_gpio_pin_get+0x14>

0000054c <neorv32_gpio_port_set>:
 54c:	fc000793          	li	a5,-64
 550:	00a7a423          	sw	a0,8(a5)
 554:	00b7a623          	sw	a1,12(a5)
 558:	00008067          	ret
 55c:	0000                	.2byte	0x0
 55e:	0000                	.2byte	0x0

00000560 <__neorv32_rte_core>:
 560:	fc010113          	addi	sp,sp,-64
 564:	02112e23          	sw	ra,60(sp)
 568:	02512c23          	sw	t0,56(sp)
 56c:	02612a23          	sw	t1,52(sp)
 570:	02712823          	sw	t2,48(sp)
 574:	02a12623          	sw	a0,44(sp)
 578:	02b12423          	sw	a1,40(sp)
 57c:	02c12223          	sw	a2,36(sp)
 580:	02d12023          	sw	a3,32(sp)
 584:	00e12e23          	sw	a4,28(sp)
 588:	00f12c23          	sw	a5,24(sp)
 58c:	01012a23          	sw	a6,20(sp)
 590:	01112823          	sw	a7,16(sp)
 594:	01c12623          	sw	t3,12(sp)
 598:	01d12423          	sw	t4,8(sp)
 59c:	01e12223          	sw	t5,4(sp)
 5a0:	01f12023          	sw	t6,0(sp)
 5a4:	34102773          	csrr	a4,mepc
 5a8:	34071073          	csrw	mscratch,a4
 5ac:	342027f3          	csrr	a5,mcause
 5b0:	0807ca63          	bltz	a5,644 <__neorv32_rte_core+0xe4>
 5b4:	00071683          	lh	a3,0(a4)
 5b8:	00300593          	li	a1,3
 5bc:	0036f693          	andi	a3,a3,3
 5c0:	00270613          	addi	a2,a4,2
 5c4:	00b69463          	bne	a3,a1,5cc <__neorv32_rte_core+0x6c>
 5c8:	00470613          	addi	a2,a4,4
 5cc:	34161073          	csrw	mepc,a2
 5d0:	00b00713          	li	a4,11
 5d4:	04f77c63          	bgeu	a4,a5,62c <__neorv32_rte_core+0xcc>
 5d8:	000017b7          	lui	a5,0x1
 5dc:	81078793          	addi	a5,a5,-2032 # 810 <__neorv32_rte_debug_exc_handler>
 5e0:	000780e7          	jalr	a5
 5e4:	03c12083          	lw	ra,60(sp)
 5e8:	03812283          	lw	t0,56(sp)
 5ec:	03412303          	lw	t1,52(sp)
 5f0:	03012383          	lw	t2,48(sp)
 5f4:	02c12503          	lw	a0,44(sp)
 5f8:	02812583          	lw	a1,40(sp)
 5fc:	02412603          	lw	a2,36(sp)
 600:	02012683          	lw	a3,32(sp)
 604:	01c12703          	lw	a4,28(sp)
 608:	01812783          	lw	a5,24(sp)
 60c:	01412803          	lw	a6,20(sp)
 610:	01012883          	lw	a7,16(sp)
 614:	00c12e03          	lw	t3,12(sp)
 618:	00812e83          	lw	t4,8(sp)
 61c:	00412f03          	lw	t5,4(sp)
 620:	00012f83          	lw	t6,0(sp)
 624:	04010113          	addi	sp,sp,64
 628:	30200073          	mret
 62c:	00001737          	lui	a4,0x1
 630:	00279793          	slli	a5,a5,0x2
 634:	0bc70713          	addi	a4,a4,188 # 10bc <CSWTCH.8+0x10>
 638:	00e787b3          	add	a5,a5,a4
 63c:	0007a783          	lw	a5,0(a5)
 640:	00078067          	jr	a5
 644:	80000737          	lui	a4,0x80000
 648:	ffd74713          	xori	a4,a4,-3
 64c:	00e787b3          	add	a5,a5,a4
 650:	01c00713          	li	a4,28
 654:	f8f762e3          	bltu	a4,a5,5d8 <__neorv32_rte_core+0x78>
 658:	00001737          	lui	a4,0x1
 65c:	00279793          	slli	a5,a5,0x2
 660:	0ec70713          	addi	a4,a4,236 # 10ec <CSWTCH.8+0x40>
 664:	00e787b3          	add	a5,a5,a4
 668:	0007a783          	lw	a5,0(a5)
 66c:	00078067          	jr	a5
 670:	800007b7          	lui	a5,0x80000
 674:	0047a783          	lw	a5,4(a5) # 80000004 <__ctr0_io_space_begin+0x80000204>
 678:	f69ff06f          	j	5e0 <__neorv32_rte_core+0x80>
 67c:	800007b7          	lui	a5,0x80000
 680:	0087a783          	lw	a5,8(a5) # 80000008 <__ctr0_io_space_begin+0x80000208>
 684:	f5dff06f          	j	5e0 <__neorv32_rte_core+0x80>
 688:	800007b7          	lui	a5,0x80000
 68c:	00c7a783          	lw	a5,12(a5) # 8000000c <__ctr0_io_space_begin+0x8000020c>
 690:	f51ff06f          	j	5e0 <__neorv32_rte_core+0x80>
 694:	800007b7          	lui	a5,0x80000
 698:	0107a783          	lw	a5,16(a5) # 80000010 <__ctr0_io_space_begin+0x80000210>
 69c:	f45ff06f          	j	5e0 <__neorv32_rte_core+0x80>
 6a0:	800007b7          	lui	a5,0x80000
 6a4:	0147a783          	lw	a5,20(a5) # 80000014 <__ctr0_io_space_begin+0x80000214>
 6a8:	f39ff06f          	j	5e0 <__neorv32_rte_core+0x80>
 6ac:	800007b7          	lui	a5,0x80000
 6b0:	0187a783          	lw	a5,24(a5) # 80000018 <__ctr0_io_space_begin+0x80000218>
 6b4:	f2dff06f          	j	5e0 <__neorv32_rte_core+0x80>
 6b8:	800007b7          	lui	a5,0x80000
 6bc:	01c7a783          	lw	a5,28(a5) # 8000001c <__ctr0_io_space_begin+0x8000021c>
 6c0:	f21ff06f          	j	5e0 <__neorv32_rte_core+0x80>
 6c4:	800007b7          	lui	a5,0x80000
 6c8:	0207a783          	lw	a5,32(a5) # 80000020 <__ctr0_io_space_begin+0x80000220>
 6cc:	f15ff06f          	j	5e0 <__neorv32_rte_core+0x80>
 6d0:	800007b7          	lui	a5,0x80000
 6d4:	0247a783          	lw	a5,36(a5) # 80000024 <__ctr0_io_space_begin+0x80000224>
 6d8:	f09ff06f          	j	5e0 <__neorv32_rte_core+0x80>
 6dc:	800007b7          	lui	a5,0x80000
 6e0:	0287a783          	lw	a5,40(a5) # 80000028 <__ctr0_io_space_begin+0x80000228>
 6e4:	efdff06f          	j	5e0 <__neorv32_rte_core+0x80>
 6e8:	800007b7          	lui	a5,0x80000
 6ec:	02c7a783          	lw	a5,44(a5) # 8000002c <__ctr0_io_space_begin+0x8000022c>
 6f0:	ef1ff06f          	j	5e0 <__neorv32_rte_core+0x80>
 6f4:	800007b7          	lui	a5,0x80000
 6f8:	0307a783          	lw	a5,48(a5) # 80000030 <__ctr0_io_space_begin+0x80000230>
 6fc:	ee5ff06f          	j	5e0 <__neorv32_rte_core+0x80>
 700:	800007b7          	lui	a5,0x80000
 704:	0347a783          	lw	a5,52(a5) # 80000034 <__ctr0_io_space_begin+0x80000234>
 708:	ed9ff06f          	j	5e0 <__neorv32_rte_core+0x80>
 70c:	800007b7          	lui	a5,0x80000
 710:	0387a783          	lw	a5,56(a5) # 80000038 <__ctr0_io_space_begin+0x80000238>
 714:	ecdff06f          	j	5e0 <__neorv32_rte_core+0x80>
 718:	800007b7          	lui	a5,0x80000
 71c:	03c7a783          	lw	a5,60(a5) # 8000003c <__ctr0_io_space_begin+0x8000023c>
 720:	ec1ff06f          	j	5e0 <__neorv32_rte_core+0x80>
 724:	800007b7          	lui	a5,0x80000
 728:	0407a783          	lw	a5,64(a5) # 80000040 <__ctr0_io_space_begin+0x80000240>
 72c:	eb5ff06f          	j	5e0 <__neorv32_rte_core+0x80>
 730:	8441a783          	lw	a5,-1980(gp) # 80000044 <__neorv32_rte_vector_lut+0x40>
 734:	eadff06f          	j	5e0 <__neorv32_rte_core+0x80>
 738:	8481a783          	lw	a5,-1976(gp) # 80000048 <__neorv32_rte_vector_lut+0x44>
 73c:	ea5ff06f          	j	5e0 <__neorv32_rte_core+0x80>
 740:	84c1a783          	lw	a5,-1972(gp) # 8000004c <__neorv32_rte_vector_lut+0x48>
 744:	e9dff06f          	j	5e0 <__neorv32_rte_core+0x80>
 748:	8501a783          	lw	a5,-1968(gp) # 80000050 <__neorv32_rte_vector_lut+0x4c>
 74c:	e95ff06f          	j	5e0 <__neorv32_rte_core+0x80>
 750:	8541a783          	lw	a5,-1964(gp) # 80000054 <__neorv32_rte_vector_lut+0x50>
 754:	e8dff06f          	j	5e0 <__neorv32_rte_core+0x80>
 758:	8581a783          	lw	a5,-1960(gp) # 80000058 <__neorv32_rte_vector_lut+0x54>
 75c:	e85ff06f          	j	5e0 <__neorv32_rte_core+0x80>
 760:	85c1a783          	lw	a5,-1956(gp) # 8000005c <__neorv32_rte_vector_lut+0x58>
 764:	e7dff06f          	j	5e0 <__neorv32_rte_core+0x80>
 768:	8601a783          	lw	a5,-1952(gp) # 80000060 <__neorv32_rte_vector_lut+0x5c>
 76c:	e75ff06f          	j	5e0 <__neorv32_rte_core+0x80>
 770:	8641a783          	lw	a5,-1948(gp) # 80000064 <__neorv32_rte_vector_lut+0x60>
 774:	e6dff06f          	j	5e0 <__neorv32_rte_core+0x80>
 778:	8681a783          	lw	a5,-1944(gp) # 80000068 <__neorv32_rte_vector_lut+0x64>
 77c:	e65ff06f          	j	5e0 <__neorv32_rte_core+0x80>
 780:	86c1a783          	lw	a5,-1940(gp) # 8000006c <__neorv32_rte_vector_lut+0x68>
 784:	e5dff06f          	j	5e0 <__neorv32_rte_core+0x80>
 788:	8701a783          	lw	a5,-1936(gp) # 80000070 <__neorv32_rte_vector_lut+0x6c>
 78c:	e55ff06f          	j	5e0 <__neorv32_rte_core+0x80>
 790:	8741a783          	lw	a5,-1932(gp) # 80000074 <__neorv32_rte_vector_lut+0x70>
 794:	e4dff06f          	j	5e0 <__neorv32_rte_core+0x80>
 798:	0000                	.2byte	0x0
 79a:	0000                	.2byte	0x0
 79c:	0000                	.2byte	0x0
 79e:	0000                	.2byte	0x0

000007a0 <__neorv32_rte_print_hex_word>:
 7a0:	fe010113          	addi	sp,sp,-32
 7a4:	01212823          	sw	s2,16(sp)
 7a8:	00050913          	mv	s2,a0
 7ac:	00001537          	lui	a0,0x1
 7b0:	00912a23          	sw	s1,20(sp)
 7b4:	16050513          	addi	a0,a0,352 # 1160 <CSWTCH.8+0xb4>
 7b8:	000014b7          	lui	s1,0x1
 7bc:	00812c23          	sw	s0,24(sp)
 7c0:	01312623          	sw	s3,12(sp)
 7c4:	00112e23          	sw	ra,28(sp)
 7c8:	01c00413          	li	s0,28
 7cc:	4bc000ef          	jal	ra,c88 <neorv32_uart0_print>
 7d0:	35448493          	addi	s1,s1,852 # 1354 <hex_symbols.0>
 7d4:	ffc00993          	li	s3,-4
 7d8:	008957b3          	srl	a5,s2,s0
 7dc:	00f7f793          	andi	a5,a5,15
 7e0:	00f487b3          	add	a5,s1,a5
 7e4:	0007c503          	lbu	a0,0(a5)
 7e8:	ffc40413          	addi	s0,s0,-4
 7ec:	484000ef          	jal	ra,c70 <neorv32_uart0_putc>
 7f0:	ff3414e3          	bne	s0,s3,7d8 <__neorv32_rte_print_hex_word+0x38>
 7f4:	01c12083          	lw	ra,28(sp)
 7f8:	01812403          	lw	s0,24(sp)
 7fc:	01412483          	lw	s1,20(sp)
 800:	01012903          	lw	s2,16(sp)
 804:	00c12983          	lw	s3,12(sp)
 808:	02010113          	addi	sp,sp,32
 80c:	00008067          	ret

00000810 <__neorv32_rte_debug_exc_handler>:
 810:	ff010113          	addi	sp,sp,-16
 814:	00112623          	sw	ra,12(sp)
 818:	00812423          	sw	s0,8(sp)
 81c:	00912223          	sw	s1,4(sp)
 820:	394000ef          	jal	ra,bb4 <neorv32_uart0_available>
 824:	1a050e63          	beqz	a0,9e0 <__neorv32_rte_debug_exc_handler+0x1d0>
 828:	00001537          	lui	a0,0x1
 82c:	16450513          	addi	a0,a0,356 # 1164 <CSWTCH.8+0xb8>
 830:	458000ef          	jal	ra,c88 <neorv32_uart0_print>
 834:	34202473          	csrr	s0,mcause
 838:	00900713          	li	a4,9
 83c:	00f47793          	andi	a5,s0,15
 840:	03078493          	addi	s1,a5,48
 844:	00f77463          	bgeu	a4,a5,84c <__neorv32_rte_debug_exc_handler+0x3c>
 848:	05778493          	addi	s1,a5,87
 84c:	00b00793          	li	a5,11
 850:	0087ee63          	bltu	a5,s0,86c <__neorv32_rte_debug_exc_handler+0x5c>
 854:	00001737          	lui	a4,0x1
 858:	00241793          	slli	a5,s0,0x2
 85c:	32470713          	addi	a4,a4,804 # 1324 <CSWTCH.8+0x278>
 860:	00e787b3          	add	a5,a5,a4
 864:	0007a783          	lw	a5,0(a5)
 868:	00078067          	jr	a5
 86c:	800007b7          	lui	a5,0x80000
 870:	00b78713          	addi	a4,a5,11 # 8000000b <__ctr0_io_space_begin+0x8000020b>
 874:	14e40463          	beq	s0,a4,9bc <__neorv32_rte_debug_exc_handler+0x1ac>
 878:	02876663          	bltu	a4,s0,8a4 <__neorv32_rte_debug_exc_handler+0x94>
 87c:	00378713          	addi	a4,a5,3
 880:	12e40263          	beq	s0,a4,9a4 <__neorv32_rte_debug_exc_handler+0x194>
 884:	00778793          	addi	a5,a5,7
 888:	12f40463          	beq	s0,a5,9b0 <__neorv32_rte_debug_exc_handler+0x1a0>
 88c:	00001537          	lui	a0,0x1
 890:	2c450513          	addi	a0,a0,708 # 12c4 <CSWTCH.8+0x218>
 894:	3f4000ef          	jal	ra,c88 <neorv32_uart0_print>
 898:	00040513          	mv	a0,s0
 89c:	f05ff0ef          	jal	ra,7a0 <__neorv32_rte_print_hex_word>
 8a0:	0280006f          	j	8c8 <__neorv32_rte_debug_exc_handler+0xb8>
 8a4:	ff07c793          	xori	a5,a5,-16
 8a8:	00f407b3          	add	a5,s0,a5
 8ac:	00f00713          	li	a4,15
 8b0:	fcf76ee3          	bltu	a4,a5,88c <__neorv32_rte_debug_exc_handler+0x7c>
 8b4:	00001537          	lui	a0,0x1
 8b8:	2b450513          	addi	a0,a0,692 # 12b4 <CSWTCH.8+0x208>
 8bc:	3cc000ef          	jal	ra,c88 <neorv32_uart0_print>
 8c0:	00048513          	mv	a0,s1
 8c4:	3ac000ef          	jal	ra,c70 <neorv32_uart0_putc>
 8c8:	00001537          	lui	a0,0x1
 8cc:	30850513          	addi	a0,a0,776 # 1308 <CSWTCH.8+0x25c>
 8d0:	3b8000ef          	jal	ra,c88 <neorv32_uart0_print>
 8d4:	34002573          	csrr	a0,mscratch
 8d8:	ec9ff0ef          	jal	ra,7a0 <__neorv32_rte_print_hex_word>
 8dc:	00001537          	lui	a0,0x1
 8e0:	31050513          	addi	a0,a0,784 # 1310 <CSWTCH.8+0x264>
 8e4:	3a4000ef          	jal	ra,c88 <neorv32_uart0_print>
 8e8:	34302573          	csrr	a0,mtval
 8ec:	eb5ff0ef          	jal	ra,7a0 <__neorv32_rte_print_hex_word>
 8f0:	00812403          	lw	s0,8(sp)
 8f4:	00c12083          	lw	ra,12(sp)
 8f8:	00412483          	lw	s1,4(sp)
 8fc:	00001537          	lui	a0,0x1
 900:	31c50513          	addi	a0,a0,796 # 131c <CSWTCH.8+0x270>
 904:	01010113          	addi	sp,sp,16
 908:	3800006f          	j	c88 <neorv32_uart0_print>
 90c:	00001537          	lui	a0,0x1
 910:	16c50513          	addi	a0,a0,364 # 116c <CSWTCH.8+0xc0>
 914:	374000ef          	jal	ra,c88 <neorv32_uart0_print>
 918:	fb1ff06f          	j	8c8 <__neorv32_rte_debug_exc_handler+0xb8>
 91c:	00001537          	lui	a0,0x1
 920:	18c50513          	addi	a0,a0,396 # 118c <CSWTCH.8+0xe0>
 924:	364000ef          	jal	ra,c88 <neorv32_uart0_print>
 928:	f7c02783          	lw	a5,-132(zero) # ffffff7c <__ctr0_io_space_begin+0x17c>
 92c:	0a07d463          	bgez	a5,9d4 <__neorv32_rte_debug_exc_handler+0x1c4>
 930:	0017f793          	andi	a5,a5,1
 934:	08078a63          	beqz	a5,9c8 <__neorv32_rte_debug_exc_handler+0x1b8>
 938:	00001537          	lui	a0,0x1
 93c:	2dc50513          	addi	a0,a0,732 # 12dc <CSWTCH.8+0x230>
 940:	fd5ff06f          	j	914 <__neorv32_rte_debug_exc_handler+0x104>
 944:	00001537          	lui	a0,0x1
 948:	1a850513          	addi	a0,a0,424 # 11a8 <CSWTCH.8+0xfc>
 94c:	fc9ff06f          	j	914 <__neorv32_rte_debug_exc_handler+0x104>
 950:	00001537          	lui	a0,0x1
 954:	1bc50513          	addi	a0,a0,444 # 11bc <CSWTCH.8+0x110>
 958:	fbdff06f          	j	914 <__neorv32_rte_debug_exc_handler+0x104>
 95c:	00001537          	lui	a0,0x1
 960:	1c850513          	addi	a0,a0,456 # 11c8 <CSWTCH.8+0x11c>
 964:	fb1ff06f          	j	914 <__neorv32_rte_debug_exc_handler+0x104>
 968:	00001537          	lui	a0,0x1
 96c:	1e050513          	addi	a0,a0,480 # 11e0 <CSWTCH.8+0x134>
 970:	fb5ff06f          	j	924 <__neorv32_rte_debug_exc_handler+0x114>
 974:	00001537          	lui	a0,0x1
 978:	1f450513          	addi	a0,a0,500 # 11f4 <CSWTCH.8+0x148>
 97c:	f99ff06f          	j	914 <__neorv32_rte_debug_exc_handler+0x104>
 980:	00001537          	lui	a0,0x1
 984:	21050513          	addi	a0,a0,528 # 1210 <CSWTCH.8+0x164>
 988:	f9dff06f          	j	924 <__neorv32_rte_debug_exc_handler+0x114>
 98c:	00001537          	lui	a0,0x1
 990:	22450513          	addi	a0,a0,548 # 1224 <CSWTCH.8+0x178>
 994:	f81ff06f          	j	914 <__neorv32_rte_debug_exc_handler+0x104>
 998:	00001537          	lui	a0,0x1
 99c:	24450513          	addi	a0,a0,580 # 1244 <CSWTCH.8+0x198>
 9a0:	f75ff06f          	j	914 <__neorv32_rte_debug_exc_handler+0x104>
 9a4:	00001537          	lui	a0,0x1
 9a8:	26450513          	addi	a0,a0,612 # 1264 <CSWTCH.8+0x1b8>
 9ac:	f69ff06f          	j	914 <__neorv32_rte_debug_exc_handler+0x104>
 9b0:	00001537          	lui	a0,0x1
 9b4:	28050513          	addi	a0,a0,640 # 1280 <CSWTCH.8+0x1d4>
 9b8:	f5dff06f          	j	914 <__neorv32_rte_debug_exc_handler+0x104>
 9bc:	00001537          	lui	a0,0x1
 9c0:	29850513          	addi	a0,a0,664 # 1298 <CSWTCH.8+0x1ec>
 9c4:	f51ff06f          	j	914 <__neorv32_rte_debug_exc_handler+0x104>
 9c8:	00001537          	lui	a0,0x1
 9cc:	2ec50513          	addi	a0,a0,748 # 12ec <CSWTCH.8+0x240>
 9d0:	f45ff06f          	j	914 <__neorv32_rte_debug_exc_handler+0x104>
 9d4:	00001537          	lui	a0,0x1
 9d8:	2fc50513          	addi	a0,a0,764 # 12fc <CSWTCH.8+0x250>
 9dc:	f39ff06f          	j	914 <__neorv32_rte_debug_exc_handler+0x104>
 9e0:	00c12083          	lw	ra,12(sp)
 9e4:	00812403          	lw	s0,8(sp)
 9e8:	00412483          	lw	s1,4(sp)
 9ec:	01010113          	addi	sp,sp,16
 9f0:	00008067          	ret

000009f4 <neorv32_rte_exception_uninstall>:
 9f4:	01f00793          	li	a5,31
 9f8:	02a7e463          	bltu	a5,a0,a20 <neorv32_rte_exception_uninstall+0x2c>
 9fc:	800007b7          	lui	a5,0x80000
 a00:	00251513          	slli	a0,a0,0x2
 a04:	00478793          	addi	a5,a5,4 # 80000004 <__ctr0_io_space_begin+0x80000204>
 a08:	00001737          	lui	a4,0x1
 a0c:	00a787b3          	add	a5,a5,a0
 a10:	81070713          	addi	a4,a4,-2032 # 810 <__neorv32_rte_debug_exc_handler>
 a14:	00e7a023          	sw	a4,0(a5)
 a18:	00000513          	li	a0,0
 a1c:	00008067          	ret
 a20:	00100513          	li	a0,1
 a24:	00008067          	ret

00000a28 <neorv32_rte_setup>:
 a28:	ff010113          	addi	sp,sp,-16
 a2c:	00112623          	sw	ra,12(sp)
 a30:	00812423          	sw	s0,8(sp)
 a34:	00912223          	sw	s1,4(sp)
 a38:	56000793          	li	a5,1376
 a3c:	30579073          	csrw	mtvec,a5
 a40:	00000413          	li	s0,0
 a44:	01d00493          	li	s1,29
 a48:	00040513          	mv	a0,s0
 a4c:	00140413          	addi	s0,s0,1
 a50:	0ff47413          	zext.b	s0,s0
 a54:	fa1ff0ef          	jal	ra,9f4 <neorv32_rte_exception_uninstall>
 a58:	fe9418e3          	bne	s0,s1,a48 <neorv32_rte_setup+0x20>
 a5c:	00c12083          	lw	ra,12(sp)
 a60:	00812403          	lw	s0,8(sp)
 a64:	00412483          	lw	s1,4(sp)
 a68:	01010113          	addi	sp,sp,16
 a6c:	00008067          	ret

00000a70 <__neorv32_uart_itoa>:
 a70:	fd010113          	addi	sp,sp,-48
 a74:	02812423          	sw	s0,40(sp)
 a78:	02912223          	sw	s1,36(sp)
 a7c:	03212023          	sw	s2,32(sp)
 a80:	01312e23          	sw	s3,28(sp)
 a84:	01412c23          	sw	s4,24(sp)
 a88:	02112623          	sw	ra,44(sp)
 a8c:	01512a23          	sw	s5,20(sp)
 a90:	00001a37          	lui	s4,0x1
 a94:	00050493          	mv	s1,a0
 a98:	00058413          	mv	s0,a1
 a9c:	00058523          	sb	zero,10(a1)
 aa0:	00000993          	li	s3,0
 aa4:	00410913          	addi	s2,sp,4
 aa8:	378a0a13          	addi	s4,s4,888 # 1378 <numbers.1>
 aac:	00a00593          	li	a1,10
 ab0:	00048513          	mv	a0,s1
 ab4:	4bc000ef          	jal	ra,f70 <__umodsi3>
 ab8:	00aa0533          	add	a0,s4,a0
 abc:	00054783          	lbu	a5,0(a0)
 ac0:	01390ab3          	add	s5,s2,s3
 ac4:	00048513          	mv	a0,s1
 ac8:	00fa8023          	sb	a5,0(s5)
 acc:	00a00593          	li	a1,10
 ad0:	458000ef          	jal	ra,f28 <__hidden___udivsi3>
 ad4:	00198993          	addi	s3,s3,1 # 90000001 <__ctr0_io_space_begin+0x90000201>
 ad8:	00a00793          	li	a5,10
 adc:	00050493          	mv	s1,a0
 ae0:	fcf996e3          	bne	s3,a5,aac <__neorv32_uart_itoa+0x3c>
 ae4:	00090693          	mv	a3,s2
 ae8:	00900713          	li	a4,9
 aec:	03000613          	li	a2,48
 af0:	0096c583          	lbu	a1,9(a3)
 af4:	00070793          	mv	a5,a4
 af8:	fff70713          	addi	a4,a4,-1
 afc:	01071713          	slli	a4,a4,0x10
 b00:	01075713          	srli	a4,a4,0x10
 b04:	00c59a63          	bne	a1,a2,b18 <__neorv32_uart_itoa+0xa8>
 b08:	000684a3          	sb	zero,9(a3)
 b0c:	fff68693          	addi	a3,a3,-1
 b10:	fe0710e3          	bnez	a4,af0 <__neorv32_uart_itoa+0x80>
 b14:	00000793          	li	a5,0
 b18:	00f907b3          	add	a5,s2,a5
 b1c:	00000713          	li	a4,0
 b20:	0007c683          	lbu	a3,0(a5)
 b24:	00068c63          	beqz	a3,b3c <__neorv32_uart_itoa+0xcc>
 b28:	00170613          	addi	a2,a4,1
 b2c:	00e40733          	add	a4,s0,a4
 b30:	00d70023          	sb	a3,0(a4)
 b34:	01061713          	slli	a4,a2,0x10
 b38:	01075713          	srli	a4,a4,0x10
 b3c:	fff78693          	addi	a3,a5,-1
 b40:	02f91863          	bne	s2,a5,b70 <__neorv32_uart_itoa+0x100>
 b44:	00e40433          	add	s0,s0,a4
 b48:	00040023          	sb	zero,0(s0)
 b4c:	02c12083          	lw	ra,44(sp)
 b50:	02812403          	lw	s0,40(sp)
 b54:	02412483          	lw	s1,36(sp)
 b58:	02012903          	lw	s2,32(sp)
 b5c:	01c12983          	lw	s3,28(sp)
 b60:	01812a03          	lw	s4,24(sp)
 b64:	01412a83          	lw	s5,20(sp)
 b68:	03010113          	addi	sp,sp,48
 b6c:	00008067          	ret
 b70:	00068793          	mv	a5,a3
 b74:	fadff06f          	j	b20 <__neorv32_uart_itoa+0xb0>

00000b78 <__neorv32_uart_tohex>:
 b78:	00001637          	lui	a2,0x1
 b7c:	00758693          	addi	a3,a1,7
 b80:	00000713          	li	a4,0
 b84:	36460613          	addi	a2,a2,868 # 1364 <symbols.0>
 b88:	02000813          	li	a6,32
 b8c:	00e557b3          	srl	a5,a0,a4
 b90:	00f7f793          	andi	a5,a5,15
 b94:	00f607b3          	add	a5,a2,a5
 b98:	0007c783          	lbu	a5,0(a5)
 b9c:	00470713          	addi	a4,a4,4
 ba0:	fff68693          	addi	a3,a3,-1
 ba4:	00f680a3          	sb	a5,1(a3)
 ba8:	ff0712e3          	bne	a4,a6,b8c <__neorv32_uart_tohex+0x14>
 bac:	00058423          	sb	zero,8(a1)
 bb0:	00008067          	ret

00000bb4 <neorv32_uart0_available>:
 bb4:	fe802503          	lw	a0,-24(zero) # ffffffe8 <__ctr0_io_space_begin+0x1e8>
 bb8:	01255513          	srli	a0,a0,0x12
 bbc:	00157513          	andi	a0,a0,1
 bc0:	00008067          	ret

00000bc4 <neorv32_uart0_setup>:
 bc4:	ff010113          	addi	sp,sp,-16
 bc8:	00812423          	sw	s0,8(sp)
 bcc:	00912223          	sw	s1,4(sp)
 bd0:	00112623          	sw	ra,12(sp)
 bd4:	fa002023          	sw	zero,-96(zero) # ffffffa0 <__ctr0_io_space_begin+0x1a0>
 bd8:	fe002783          	lw	a5,-32(zero) # ffffffe0 <__ctr0_io_space_begin+0x1e0>
 bdc:	00058413          	mv	s0,a1
 be0:	00151593          	slli	a1,a0,0x1
 be4:	00078513          	mv	a0,a5
 be8:	00060493          	mv	s1,a2
 bec:	33c000ef          	jal	ra,f28 <__hidden___udivsi3>
 bf0:	01051513          	slli	a0,a0,0x10
 bf4:	000017b7          	lui	a5,0x1
 bf8:	01055513          	srli	a0,a0,0x10
 bfc:	00000713          	li	a4,0
 c00:	ffe78793          	addi	a5,a5,-2 # ffe <__etext+0x2a>
 c04:	04a7e463          	bltu	a5,a0,c4c <neorv32_uart0_setup+0x88>
 c08:	0034f493          	andi	s1,s1,3
 c0c:	01449493          	slli	s1,s1,0x14
 c10:	00347413          	andi	s0,s0,3
 c14:	fff50793          	addi	a5,a0,-1
 c18:	0097e7b3          	or	a5,a5,s1
 c1c:	01641413          	slli	s0,s0,0x16
 c20:	0087e7b3          	or	a5,a5,s0
 c24:	01871713          	slli	a4,a4,0x18
 c28:	00c12083          	lw	ra,12(sp)
 c2c:	00812403          	lw	s0,8(sp)
 c30:	00e7e7b3          	or	a5,a5,a4
 c34:	10000737          	lui	a4,0x10000
 c38:	00e7e7b3          	or	a5,a5,a4
 c3c:	faf02023          	sw	a5,-96(zero) # ffffffa0 <__ctr0_io_space_begin+0x1a0>
 c40:	00412483          	lw	s1,4(sp)
 c44:	01010113          	addi	sp,sp,16
 c48:	00008067          	ret
 c4c:	ffe70693          	addi	a3,a4,-2 # ffffffe <__crt0_copy_data_src_begin+0xfffec7a>
 c50:	0fd6f693          	andi	a3,a3,253
 c54:	00069a63          	bnez	a3,c68 <neorv32_uart0_setup+0xa4>
 c58:	00355513          	srli	a0,a0,0x3
 c5c:	00170713          	addi	a4,a4,1
 c60:	0ff77713          	zext.b	a4,a4
 c64:	fa1ff06f          	j	c04 <neorv32_uart0_setup+0x40>
 c68:	00155513          	srli	a0,a0,0x1
 c6c:	ff1ff06f          	j	c5c <neorv32_uart0_setup+0x98>

00000c70 <neorv32_uart0_putc>:
 c70:	00040737          	lui	a4,0x40
 c74:	fa002783          	lw	a5,-96(zero) # ffffffa0 <__ctr0_io_space_begin+0x1a0>
 c78:	00e7f7b3          	and	a5,a5,a4
 c7c:	fe079ce3          	bnez	a5,c74 <neorv32_uart0_putc+0x4>
 c80:	faa02223          	sw	a0,-92(zero) # ffffffa4 <__ctr0_io_space_begin+0x1a4>
 c84:	00008067          	ret

00000c88 <neorv32_uart0_print>:
 c88:	ff010113          	addi	sp,sp,-16
 c8c:	00812423          	sw	s0,8(sp)
 c90:	01212023          	sw	s2,0(sp)
 c94:	00112623          	sw	ra,12(sp)
 c98:	00912223          	sw	s1,4(sp)
 c9c:	00050413          	mv	s0,a0
 ca0:	00a00913          	li	s2,10
 ca4:	00044483          	lbu	s1,0(s0)
 ca8:	00140413          	addi	s0,s0,1
 cac:	00049e63          	bnez	s1,cc8 <neorv32_uart0_print+0x40>
 cb0:	00c12083          	lw	ra,12(sp)
 cb4:	00812403          	lw	s0,8(sp)
 cb8:	00412483          	lw	s1,4(sp)
 cbc:	00012903          	lw	s2,0(sp)
 cc0:	01010113          	addi	sp,sp,16
 cc4:	00008067          	ret
 cc8:	01249663          	bne	s1,s2,cd4 <neorv32_uart0_print+0x4c>
 ccc:	00d00513          	li	a0,13
 cd0:	fa1ff0ef          	jal	ra,c70 <neorv32_uart0_putc>
 cd4:	00048513          	mv	a0,s1
 cd8:	f99ff0ef          	jal	ra,c70 <neorv32_uart0_putc>
 cdc:	fc9ff06f          	j	ca4 <neorv32_uart0_print+0x1c>

00000ce0 <neorv32_uart0_printf>:
 ce0:	fa010113          	addi	sp,sp,-96
 ce4:	04f12a23          	sw	a5,84(sp)
 ce8:	04410793          	addi	a5,sp,68
 cec:	02812c23          	sw	s0,56(sp)
 cf0:	03212823          	sw	s2,48(sp)
 cf4:	03312623          	sw	s3,44(sp)
 cf8:	03412423          	sw	s4,40(sp)
 cfc:	03512223          	sw	s5,36(sp)
 d00:	03612023          	sw	s6,32(sp)
 d04:	01712e23          	sw	s7,28(sp)
 d08:	01812c23          	sw	s8,24(sp)
 d0c:	02112e23          	sw	ra,60(sp)
 d10:	02912a23          	sw	s1,52(sp)
 d14:	00050413          	mv	s0,a0
 d18:	04b12223          	sw	a1,68(sp)
 d1c:	04c12423          	sw	a2,72(sp)
 d20:	04d12623          	sw	a3,76(sp)
 d24:	04e12823          	sw	a4,80(sp)
 d28:	05012c23          	sw	a6,88(sp)
 d2c:	05112e23          	sw	a7,92(sp)
 d30:	00f12023          	sw	a5,0(sp)
 d34:	02500993          	li	s3,37
 d38:	00a00a13          	li	s4,10
 d3c:	07300913          	li	s2,115
 d40:	07500a93          	li	s5,117
 d44:	07800b13          	li	s6,120
 d48:	06300b93          	li	s7,99
 d4c:	06900c13          	li	s8,105
 d50:	00044483          	lbu	s1,0(s0)
 d54:	02049a63          	bnez	s1,d88 <neorv32_uart0_printf+0xa8>
 d58:	03c12083          	lw	ra,60(sp)
 d5c:	03812403          	lw	s0,56(sp)
 d60:	03412483          	lw	s1,52(sp)
 d64:	03012903          	lw	s2,48(sp)
 d68:	02c12983          	lw	s3,44(sp)
 d6c:	02812a03          	lw	s4,40(sp)
 d70:	02412a83          	lw	s5,36(sp)
 d74:	02012b03          	lw	s6,32(sp)
 d78:	01c12b83          	lw	s7,28(sp)
 d7c:	01812c03          	lw	s8,24(sp)
 d80:	06010113          	addi	sp,sp,96
 d84:	00008067          	ret
 d88:	0d349663          	bne	s1,s3,e54 <neorv32_uart0_printf+0x174>
 d8c:	00144483          	lbu	s1,1(s0)
 d90:	05248263          	beq	s1,s2,dd4 <neorv32_uart0_printf+0xf4>
 d94:	00996e63          	bltu	s2,s1,db0 <neorv32_uart0_printf+0xd0>
 d98:	05748c63          	beq	s1,s7,df0 <neorv32_uart0_printf+0x110>
 d9c:	07848663          	beq	s1,s8,e08 <neorv32_uart0_printf+0x128>
 da0:	02500513          	li	a0,37
 da4:	ecdff0ef          	jal	ra,c70 <neorv32_uart0_putc>
 da8:	00048513          	mv	a0,s1
 dac:	0540006f          	j	e00 <neorv32_uart0_printf+0x120>
 db0:	09548663          	beq	s1,s5,e3c <neorv32_uart0_printf+0x15c>
 db4:	ff6496e3          	bne	s1,s6,da0 <neorv32_uart0_printf+0xc0>
 db8:	00012783          	lw	a5,0(sp)
 dbc:	00410593          	addi	a1,sp,4
 dc0:	0007a503          	lw	a0,0(a5)
 dc4:	00478713          	addi	a4,a5,4
 dc8:	00e12023          	sw	a4,0(sp)
 dcc:	dadff0ef          	jal	ra,b78 <__neorv32_uart_tohex>
 dd0:	0640006f          	j	e34 <neorv32_uart0_printf+0x154>
 dd4:	00012783          	lw	a5,0(sp)
 dd8:	0007a503          	lw	a0,0(a5)
 ddc:	00478713          	addi	a4,a5,4
 de0:	00e12023          	sw	a4,0(sp)
 de4:	ea5ff0ef          	jal	ra,c88 <neorv32_uart0_print>
 de8:	00240413          	addi	s0,s0,2
 dec:	f65ff06f          	j	d50 <neorv32_uart0_printf+0x70>
 df0:	00012783          	lw	a5,0(sp)
 df4:	0007c503          	lbu	a0,0(a5)
 df8:	00478713          	addi	a4,a5,4
 dfc:	00e12023          	sw	a4,0(sp)
 e00:	e71ff0ef          	jal	ra,c70 <neorv32_uart0_putc>
 e04:	fe5ff06f          	j	de8 <neorv32_uart0_printf+0x108>
 e08:	00012783          	lw	a5,0(sp)
 e0c:	0007a483          	lw	s1,0(a5)
 e10:	00478713          	addi	a4,a5,4
 e14:	00e12023          	sw	a4,0(sp)
 e18:	0004d863          	bgez	s1,e28 <neorv32_uart0_printf+0x148>
 e1c:	02d00513          	li	a0,45
 e20:	409004b3          	neg	s1,s1
 e24:	e4dff0ef          	jal	ra,c70 <neorv32_uart0_putc>
 e28:	00410593          	addi	a1,sp,4
 e2c:	00048513          	mv	a0,s1
 e30:	c41ff0ef          	jal	ra,a70 <__neorv32_uart_itoa>
 e34:	00410513          	addi	a0,sp,4
 e38:	fadff06f          	j	de4 <neorv32_uart0_printf+0x104>
 e3c:	00012783          	lw	a5,0(sp)
 e40:	00410593          	addi	a1,sp,4
 e44:	00478713          	addi	a4,a5,4
 e48:	0007a503          	lw	a0,0(a5)
 e4c:	00e12023          	sw	a4,0(sp)
 e50:	fe1ff06f          	j	e30 <neorv32_uart0_printf+0x150>
 e54:	01449663          	bne	s1,s4,e60 <neorv32_uart0_printf+0x180>
 e58:	00d00513          	li	a0,13
 e5c:	e15ff0ef          	jal	ra,c70 <neorv32_uart0_putc>
 e60:	00048513          	mv	a0,s1
 e64:	00140413          	addi	s0,s0,1
 e68:	e09ff0ef          	jal	ra,c70 <neorv32_uart0_putc>
 e6c:	ee5ff06f          	j	d50 <neorv32_uart0_printf+0x70>

00000e70 <__mulsi3>:
 e70:	00050613          	mv	a2,a0
 e74:	00000513          	li	a0,0
 e78:	0015f693          	andi	a3,a1,1
 e7c:	00068463          	beqz	a3,e84 <__mulsi3+0x14>
 e80:	00c50533          	add	a0,a0,a2
 e84:	0015d593          	srli	a1,a1,0x1
 e88:	00161613          	slli	a2,a2,0x1
 e8c:	fe0596e3          	bnez	a1,e78 <__mulsi3+0x8>
 e90:	00008067          	ret

00000e94 <__muldi3>:
 e94:	00050e13          	mv	t3,a0
 e98:	ff010113          	addi	sp,sp,-16
 e9c:	00068313          	mv	t1,a3
 ea0:	00112623          	sw	ra,12(sp)
 ea4:	00060513          	mv	a0,a2
 ea8:	000e0893          	mv	a7,t3
 eac:	00060693          	mv	a3,a2
 eb0:	00000713          	li	a4,0
 eb4:	00000793          	li	a5,0
 eb8:	00000813          	li	a6,0
 ebc:	0016fe93          	andi	t4,a3,1
 ec0:	00171613          	slli	a2,a4,0x1
 ec4:	000e8a63          	beqz	t4,ed8 <__muldi3+0x44>
 ec8:	01088833          	add	a6,a7,a6
 ecc:	00e787b3          	add	a5,a5,a4
 ed0:	01183733          	sltu	a4,a6,a7
 ed4:	00f707b3          	add	a5,a4,a5
 ed8:	01f8d713          	srli	a4,a7,0x1f
 edc:	0016d693          	srli	a3,a3,0x1
 ee0:	00e66733          	or	a4,a2,a4
 ee4:	00189893          	slli	a7,a7,0x1
 ee8:	fc069ae3          	bnez	a3,ebc <__muldi3+0x28>
 eec:	00058663          	beqz	a1,ef8 <__muldi3+0x64>
 ef0:	f81ff0ef          	jal	ra,e70 <__mulsi3>
 ef4:	00a787b3          	add	a5,a5,a0
 ef8:	00030a63          	beqz	t1,f0c <__muldi3+0x78>
 efc:	000e0513          	mv	a0,t3
 f00:	00030593          	mv	a1,t1
 f04:	f6dff0ef          	jal	ra,e70 <__mulsi3>
 f08:	00f507b3          	add	a5,a0,a5
 f0c:	00c12083          	lw	ra,12(sp)
 f10:	00080513          	mv	a0,a6
 f14:	00078593          	mv	a1,a5
 f18:	01010113          	addi	sp,sp,16
 f1c:	00008067          	ret

00000f20 <__divsi3>:
 f20:	06054063          	bltz	a0,f80 <__umodsi3+0x10>
 f24:	0605c663          	bltz	a1,f90 <__umodsi3+0x20>

00000f28 <__hidden___udivsi3>:
 f28:	00058613          	mv	a2,a1
 f2c:	00050593          	mv	a1,a0
 f30:	fff00513          	li	a0,-1
 f34:	02060c63          	beqz	a2,f6c <__hidden___udivsi3+0x44>
 f38:	00100693          	li	a3,1
 f3c:	00b67a63          	bgeu	a2,a1,f50 <__hidden___udivsi3+0x28>
 f40:	00c05863          	blez	a2,f50 <__hidden___udivsi3+0x28>
 f44:	00161613          	slli	a2,a2,0x1
 f48:	00169693          	slli	a3,a3,0x1
 f4c:	feb66ae3          	bltu	a2,a1,f40 <__hidden___udivsi3+0x18>
 f50:	00000513          	li	a0,0
 f54:	00c5e663          	bltu	a1,a2,f60 <__hidden___udivsi3+0x38>
 f58:	40c585b3          	sub	a1,a1,a2
 f5c:	00d56533          	or	a0,a0,a3
 f60:	0016d693          	srli	a3,a3,0x1
 f64:	00165613          	srli	a2,a2,0x1
 f68:	fe0696e3          	bnez	a3,f54 <__hidden___udivsi3+0x2c>
 f6c:	00008067          	ret

00000f70 <__umodsi3>:
 f70:	00008293          	mv	t0,ra
 f74:	fb5ff0ef          	jal	ra,f28 <__hidden___udivsi3>
 f78:	00058513          	mv	a0,a1
 f7c:	00028067          	jr	t0
 f80:	40a00533          	neg	a0,a0
 f84:	00b04863          	bgtz	a1,f94 <__umodsi3+0x24>
 f88:	40b005b3          	neg	a1,a1
 f8c:	f9dff06f          	j	f28 <__hidden___udivsi3>
 f90:	40b005b3          	neg	a1,a1
 f94:	00008293          	mv	t0,ra
 f98:	f91ff0ef          	jal	ra,f28 <__hidden___udivsi3>
 f9c:	40a00533          	neg	a0,a0
 fa0:	00028067          	jr	t0

00000fa4 <__modsi3>:
 fa4:	00008293          	mv	t0,ra
 fa8:	0005ca63          	bltz	a1,fbc <__modsi3+0x18>
 fac:	00054c63          	bltz	a0,fc4 <__modsi3+0x20>
 fb0:	f79ff0ef          	jal	ra,f28 <__hidden___udivsi3>
 fb4:	00058513          	mv	a0,a1
 fb8:	00028067          	jr	t0
 fbc:	40b005b3          	neg	a1,a1
 fc0:	fe0558e3          	bgez	a0,fb0 <__modsi3+0xc>
 fc4:	40a00533          	neg	a0,a0
 fc8:	f61ff0ef          	jal	ra,f28 <__hidden___udivsi3>
 fcc:	40b00533          	neg	a0,a1
 fd0:	00028067          	jr	t0
