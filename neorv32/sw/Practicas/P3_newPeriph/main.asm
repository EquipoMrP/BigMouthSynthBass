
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
  e0:	2c858593          	addi	a1,a1,712 # 13a4 <__crt0_copy_data_src_begin>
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
 190:	b0050513          	addi	a0,a0,-1280 # 4b00 <__crt0_copy_data_src_begin+0x375c>
 194:	00112623          	sw	ra,12(sp)
 198:	24d000ef          	jal	ra,be4 <neorv32_uart0_setup>
 19c:	330000ef          	jal	ra,4cc <neorv32_gpio_available>
 1a0:	00050c63          	beqz	a0,1b8 <main+0x38>
 1a4:	0a5000ef          	jal	ra,a48 <neorv32_rte_setup>
 1a8:	00001537          	lui	a0,0x1
 1ac:	09c50513          	addi	a0,a0,156 # 109c <__etext+0xa8>
 1b0:	2f9000ef          	jal	ra,ca8 <neorv32_uart0_print>
 1b4:	13c000ef          	jal	ra,2f0 <newPeriph_demo>
 1b8:	00001537          	lui	a0,0x1
 1bc:	07850513          	addi	a0,a0,120 # 1078 <__etext+0x84>
 1c0:	2e9000ef          	jal	ra,ca8 <neorv32_uart0_print>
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
 1e8:	0cc78793          	addi	a5,a5,204 # 10cc <CSWTCH.8>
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
 224:	2b8000ef          	jal	ra,4dc <neorv32_gpio_pin_set>
 228:	00600513          	li	a0,6
 22c:	2b0000ef          	jal	ra,4dc <neorv32_gpio_pin_set>
 230:	00700513          	li	a0,7
 234:	2a8000ef          	jal	ra,4dc <neorv32_gpio_pin_set>
 238:	00800513          	li	a0,8
 23c:	2a0000ef          	jal	ra,4dc <neorv32_gpio_pin_set>
 240:	00000493          	li	s1,0
 244:	80000a37          	lui	s4,0x80000
 248:	800009b7          	lui	s3,0x80000
 24c:	00400a93          	li	s5,4
 250:	00548913          	addi	s2,s1,5
 254:	00090513          	mv	a0,s2
 258:	2b4000ef          	jal	ra,50c <neorv32_gpio_pin_clr>
 25c:	00100513          	li	a0,1
 260:	1b0000ef          	jal	ra,410 <neorv32_cpu_delay_ms>
 264:	00000413          	li	s0,0
 268:	00340513          	addi	a0,s0,3
 26c:	2d4000ef          	jal	ra,540 <neorv32_gpio_pin_get>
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
 2c8:	214000ef          	jal	ra,4dc <neorv32_gpio_pin_set>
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
 2f4:	00100513          	li	a0,1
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
 330:	234000ef          	jal	ra,564 <neorv32_gpio_port_set>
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
 378:	ff4b0513          	addi	a0,s6,-12 # ff4 <__etext>
 37c:	185000ef          	jal	ra,d00 <neorv32_uart0_printf>
 380:	01a4a023          	sw	s10,0(s1)
 384:	fd9ff06f          	j	35c <newPeriph_demo+0x6c>
 388:	03951063          	bne	a0,s9,3a8 <newPeriph_demo+0xb8>
 38c:	00040593          	mv	a1,s0
 390:	01ca0513          	addi	a0,s4,28 # 101c <__etext+0x28>
 394:	16d000ef          	jal	ra,d00 <neorv32_uart0_printf>
 398:	0004a583          	lw	a1,0(s1)
 39c:	034a8513          	addi	a0,s5,52 # 1034 <__etext+0x40>
 3a0:	161000ef          	jal	ra,d00 <neorv32_uart0_printf>
 3a4:	fb9ff06f          	j	35c <newPeriph_demo+0x6c>
 3a8:	fb751ae3          	bne	a0,s7,35c <newPeriph_demo+0x6c>
 3ac:	00140413          	addi	s0,s0,1
 3b0:	00500793          	li	a5,5
 3b4:	00f41463          	bne	s0,a5,3bc <newPeriph_demo+0xcc>
 3b8:	00000413          	li	s0,0
 3bc:	00040593          	mv	a1,s0
 3c0:	05090513          	addi	a0,s2,80 # 1050 <__etext+0x5c>
 3c4:	13d000ef          	jal	ra,d00 <neorv32_uart0_printf>
 3c8:	00140793          	addi	a5,s0,1
 3cc:	00100513          	li	a0,1
 3d0:	00f51533          	sll	a0,a0,a5
 3d4:	fff50513          	addi	a0,a0,-1
 3d8:	41f55593          	srai	a1,a0,0x1f
 3dc:	188000ef          	jal	ra,564 <neorv32_gpio_port_set>
 3e0:	f69ff06f          	j	348 <newPeriph_demo+0x58>

000003e4 <neorv32_cpu_get_systime>:
 3e4:	ff010113          	addi	sp,sp,-16
 3e8:	c81026f3          	rdtimeh	a3
 3ec:	c0102773          	rdtime	a4
 3f0:	c81027f3          	rdtimeh	a5
 3f4:	fed79ae3          	bne	a5,a3,3e8 <neorv32_cpu_get_systime+0x4>
 3f8:	00e12023          	sw	a4,0(sp)
 3fc:	00f12223          	sw	a5,4(sp)
 400:	00012503          	lw	a0,0(sp)
 404:	00412583          	lw	a1,4(sp)
 408:	01010113          	addi	sp,sp,16
 40c:	00008067          	ret

00000410 <neorv32_cpu_delay_ms>:
 410:	fd010113          	addi	sp,sp,-48
 414:	00a12623          	sw	a0,12(sp)
 418:	fe002503          	lw	a0,-32(zero) # ffffffe0 <__ctr0_io_space_begin+0x1e0>
 41c:	3e800593          	li	a1,1000
 420:	02112623          	sw	ra,44(sp)
 424:	02812423          	sw	s0,40(sp)
 428:	02912223          	sw	s1,36(sp)
 42c:	03212023          	sw	s2,32(sp)
 430:	01312e23          	sw	s3,28(sp)
 434:	315000ef          	jal	ra,f48 <__hidden___udivsi3>
 438:	00c12603          	lw	a2,12(sp)
 43c:	00000693          	li	a3,0
 440:	00000593          	li	a1,0
 444:	271000ef          	jal	ra,eb4 <__muldi3>
 448:	00050413          	mv	s0,a0
 44c:	00058993          	mv	s3,a1
 450:	f95ff0ef          	jal	ra,3e4 <neorv32_cpu_get_systime>
 454:	00058913          	mv	s2,a1
 458:	00050493          	mv	s1,a0
 45c:	f89ff0ef          	jal	ra,3e4 <neorv32_cpu_get_systime>
 460:	00b96663          	bltu	s2,a1,46c <neorv32_cpu_delay_ms+0x5c>
 464:	05259263          	bne	a1,s2,4a8 <neorv32_cpu_delay_ms+0x98>
 468:	04a4f063          	bgeu	s1,a0,4a8 <neorv32_cpu_delay_ms+0x98>
 46c:	008484b3          	add	s1,s1,s0
 470:	0084b433          	sltu	s0,s1,s0
 474:	01390933          	add	s2,s2,s3
 478:	01240433          	add	s0,s0,s2
 47c:	f69ff0ef          	jal	ra,3e4 <neorv32_cpu_get_systime>
 480:	fe85eee3          	bltu	a1,s0,47c <neorv32_cpu_delay_ms+0x6c>
 484:	00b41463          	bne	s0,a1,48c <neorv32_cpu_delay_ms+0x7c>
 488:	fe956ae3          	bltu	a0,s1,47c <neorv32_cpu_delay_ms+0x6c>
 48c:	02c12083          	lw	ra,44(sp)
 490:	02812403          	lw	s0,40(sp)
 494:	02412483          	lw	s1,36(sp)
 498:	02012903          	lw	s2,32(sp)
 49c:	01c12983          	lw	s3,28(sp)
 4a0:	03010113          	addi	sp,sp,48
 4a4:	00008067          	ret
 4a8:	01c99993          	slli	s3,s3,0x1c
 4ac:	00445413          	srli	s0,s0,0x4
 4b0:	0089e433          	or	s0,s3,s0

000004b4 <__neorv32_cpu_delay_ms_start>:
 4b4:	00040a63          	beqz	s0,4c8 <__neorv32_cpu_delay_ms_end>
 4b8:	00040863          	beqz	s0,4c8 <__neorv32_cpu_delay_ms_end>
 4bc:	fff40413          	addi	s0,s0,-1
 4c0:	00000013          	nop
 4c4:	ff1ff06f          	j	4b4 <__neorv32_cpu_delay_ms_start>

000004c8 <__neorv32_cpu_delay_ms_end>:
 4c8:	fc5ff06f          	j	48c <neorv32_cpu_delay_ms+0x7c>

000004cc <neorv32_gpio_available>:
 4cc:	fe802503          	lw	a0,-24(zero) # ffffffe8 <__ctr0_io_space_begin+0x1e8>
 4d0:	01055513          	srli	a0,a0,0x10
 4d4:	00157513          	andi	a0,a0,1
 4d8:	00008067          	ret

000004dc <neorv32_gpio_pin_set>:
 4dc:	00100793          	li	a5,1
 4e0:	01f00713          	li	a4,31
 4e4:	00a797b3          	sll	a5,a5,a0
 4e8:	00a74a63          	blt	a4,a0,4fc <neorv32_gpio_pin_set+0x20>
 4ec:	fc802703          	lw	a4,-56(zero) # ffffffc8 <__ctr0_io_space_begin+0x1c8>
 4f0:	00f767b3          	or	a5,a4,a5
 4f4:	fcf02423          	sw	a5,-56(zero) # ffffffc8 <__ctr0_io_space_begin+0x1c8>
 4f8:	00008067          	ret
 4fc:	fcc02703          	lw	a4,-52(zero) # ffffffcc <__ctr0_io_space_begin+0x1cc>
 500:	00f767b3          	or	a5,a4,a5
 504:	fcf02623          	sw	a5,-52(zero) # ffffffcc <__ctr0_io_space_begin+0x1cc>
 508:	00008067          	ret

0000050c <neorv32_gpio_pin_clr>:
 50c:	00100793          	li	a5,1
 510:	00a797b3          	sll	a5,a5,a0
 514:	01f00713          	li	a4,31
 518:	fff7c793          	not	a5,a5
 51c:	00a74a63          	blt	a4,a0,530 <neorv32_gpio_pin_clr+0x24>
 520:	fc802703          	lw	a4,-56(zero) # ffffffc8 <__ctr0_io_space_begin+0x1c8>
 524:	00f777b3          	and	a5,a4,a5
 528:	fcf02423          	sw	a5,-56(zero) # ffffffc8 <__ctr0_io_space_begin+0x1c8>
 52c:	00008067          	ret
 530:	fcc02703          	lw	a4,-52(zero) # ffffffcc <__ctr0_io_space_begin+0x1cc>
 534:	00f777b3          	and	a5,a4,a5
 538:	fcf02623          	sw	a5,-52(zero) # ffffffcc <__ctr0_io_space_begin+0x1cc>
 53c:	00008067          	ret

00000540 <neorv32_gpio_pin_get>:
 540:	00100793          	li	a5,1
 544:	01f00713          	li	a4,31
 548:	00a797b3          	sll	a5,a5,a0
 54c:	00a74863          	blt	a4,a0,55c <neorv32_gpio_pin_get+0x1c>
 550:	fc002703          	lw	a4,-64(zero) # ffffffc0 <__ctr0_io_space_begin+0x1c0>
 554:	00f77533          	and	a0,a4,a5
 558:	00008067          	ret
 55c:	fc402703          	lw	a4,-60(zero) # ffffffc4 <__ctr0_io_space_begin+0x1c4>
 560:	ff5ff06f          	j	554 <neorv32_gpio_pin_get+0x14>

00000564 <neorv32_gpio_port_set>:
 564:	fc000793          	li	a5,-64
 568:	00a7a423          	sw	a0,8(a5)
 56c:	00b7a623          	sw	a1,12(a5)
 570:	00008067          	ret
 574:	0000                	.2byte	0x0
 576:	0000                	.2byte	0x0
 578:	0000                	.2byte	0x0
 57a:	0000                	.2byte	0x0
 57c:	0000                	.2byte	0x0
 57e:	0000                	.2byte	0x0

00000580 <__neorv32_rte_core>:
 580:	fc010113          	addi	sp,sp,-64
 584:	02112e23          	sw	ra,60(sp)
 588:	02512c23          	sw	t0,56(sp)
 58c:	02612a23          	sw	t1,52(sp)
 590:	02712823          	sw	t2,48(sp)
 594:	02a12623          	sw	a0,44(sp)
 598:	02b12423          	sw	a1,40(sp)
 59c:	02c12223          	sw	a2,36(sp)
 5a0:	02d12023          	sw	a3,32(sp)
 5a4:	00e12e23          	sw	a4,28(sp)
 5a8:	00f12c23          	sw	a5,24(sp)
 5ac:	01012a23          	sw	a6,20(sp)
 5b0:	01112823          	sw	a7,16(sp)
 5b4:	01c12623          	sw	t3,12(sp)
 5b8:	01d12423          	sw	t4,8(sp)
 5bc:	01e12223          	sw	t5,4(sp)
 5c0:	01f12023          	sw	t6,0(sp)
 5c4:	34102773          	csrr	a4,mepc
 5c8:	34071073          	csrw	mscratch,a4
 5cc:	342027f3          	csrr	a5,mcause
 5d0:	0807ca63          	bltz	a5,664 <__neorv32_rte_core+0xe4>
 5d4:	00071683          	lh	a3,0(a4)
 5d8:	00300593          	li	a1,3
 5dc:	0036f693          	andi	a3,a3,3
 5e0:	00270613          	addi	a2,a4,2
 5e4:	00b69463          	bne	a3,a1,5ec <__neorv32_rte_core+0x6c>
 5e8:	00470613          	addi	a2,a4,4
 5ec:	34161073          	csrw	mepc,a2
 5f0:	00b00713          	li	a4,11
 5f4:	04f77c63          	bgeu	a4,a5,64c <__neorv32_rte_core+0xcc>
 5f8:	000017b7          	lui	a5,0x1
 5fc:	83078793          	addi	a5,a5,-2000 # 830 <__neorv32_rte_debug_exc_handler>
 600:	000780e7          	jalr	a5
 604:	03c12083          	lw	ra,60(sp)
 608:	03812283          	lw	t0,56(sp)
 60c:	03412303          	lw	t1,52(sp)
 610:	03012383          	lw	t2,48(sp)
 614:	02c12503          	lw	a0,44(sp)
 618:	02812583          	lw	a1,40(sp)
 61c:	02412603          	lw	a2,36(sp)
 620:	02012683          	lw	a3,32(sp)
 624:	01c12703          	lw	a4,28(sp)
 628:	01812783          	lw	a5,24(sp)
 62c:	01412803          	lw	a6,20(sp)
 630:	01012883          	lw	a7,16(sp)
 634:	00c12e03          	lw	t3,12(sp)
 638:	00812e83          	lw	t4,8(sp)
 63c:	00412f03          	lw	t5,4(sp)
 640:	00012f83          	lw	t6,0(sp)
 644:	04010113          	addi	sp,sp,64
 648:	30200073          	mret
 64c:	00001737          	lui	a4,0x1
 650:	00279793          	slli	a5,a5,0x2
 654:	0dc70713          	addi	a4,a4,220 # 10dc <CSWTCH.8+0x10>
 658:	00e787b3          	add	a5,a5,a4
 65c:	0007a783          	lw	a5,0(a5)
 660:	00078067          	jr	a5
 664:	80000737          	lui	a4,0x80000
 668:	ffd74713          	xori	a4,a4,-3
 66c:	00e787b3          	add	a5,a5,a4
 670:	01c00713          	li	a4,28
 674:	f8f762e3          	bltu	a4,a5,5f8 <__neorv32_rte_core+0x78>
 678:	00001737          	lui	a4,0x1
 67c:	00279793          	slli	a5,a5,0x2
 680:	10c70713          	addi	a4,a4,268 # 110c <CSWTCH.8+0x40>
 684:	00e787b3          	add	a5,a5,a4
 688:	0007a783          	lw	a5,0(a5)
 68c:	00078067          	jr	a5
 690:	800007b7          	lui	a5,0x80000
 694:	0047a783          	lw	a5,4(a5) # 80000004 <__ctr0_io_space_begin+0x80000204>
 698:	f69ff06f          	j	600 <__neorv32_rte_core+0x80>
 69c:	800007b7          	lui	a5,0x80000
 6a0:	0087a783          	lw	a5,8(a5) # 80000008 <__ctr0_io_space_begin+0x80000208>
 6a4:	f5dff06f          	j	600 <__neorv32_rte_core+0x80>
 6a8:	800007b7          	lui	a5,0x80000
 6ac:	00c7a783          	lw	a5,12(a5) # 8000000c <__ctr0_io_space_begin+0x8000020c>
 6b0:	f51ff06f          	j	600 <__neorv32_rte_core+0x80>
 6b4:	800007b7          	lui	a5,0x80000
 6b8:	0107a783          	lw	a5,16(a5) # 80000010 <__ctr0_io_space_begin+0x80000210>
 6bc:	f45ff06f          	j	600 <__neorv32_rte_core+0x80>
 6c0:	800007b7          	lui	a5,0x80000
 6c4:	0147a783          	lw	a5,20(a5) # 80000014 <__ctr0_io_space_begin+0x80000214>
 6c8:	f39ff06f          	j	600 <__neorv32_rte_core+0x80>
 6cc:	800007b7          	lui	a5,0x80000
 6d0:	0187a783          	lw	a5,24(a5) # 80000018 <__ctr0_io_space_begin+0x80000218>
 6d4:	f2dff06f          	j	600 <__neorv32_rte_core+0x80>
 6d8:	800007b7          	lui	a5,0x80000
 6dc:	01c7a783          	lw	a5,28(a5) # 8000001c <__ctr0_io_space_begin+0x8000021c>
 6e0:	f21ff06f          	j	600 <__neorv32_rte_core+0x80>
 6e4:	800007b7          	lui	a5,0x80000
 6e8:	0207a783          	lw	a5,32(a5) # 80000020 <__ctr0_io_space_begin+0x80000220>
 6ec:	f15ff06f          	j	600 <__neorv32_rte_core+0x80>
 6f0:	800007b7          	lui	a5,0x80000
 6f4:	0247a783          	lw	a5,36(a5) # 80000024 <__ctr0_io_space_begin+0x80000224>
 6f8:	f09ff06f          	j	600 <__neorv32_rte_core+0x80>
 6fc:	800007b7          	lui	a5,0x80000
 700:	0287a783          	lw	a5,40(a5) # 80000028 <__ctr0_io_space_begin+0x80000228>
 704:	efdff06f          	j	600 <__neorv32_rte_core+0x80>
 708:	800007b7          	lui	a5,0x80000
 70c:	02c7a783          	lw	a5,44(a5) # 8000002c <__ctr0_io_space_begin+0x8000022c>
 710:	ef1ff06f          	j	600 <__neorv32_rte_core+0x80>
 714:	800007b7          	lui	a5,0x80000
 718:	0307a783          	lw	a5,48(a5) # 80000030 <__ctr0_io_space_begin+0x80000230>
 71c:	ee5ff06f          	j	600 <__neorv32_rte_core+0x80>
 720:	800007b7          	lui	a5,0x80000
 724:	0347a783          	lw	a5,52(a5) # 80000034 <__ctr0_io_space_begin+0x80000234>
 728:	ed9ff06f          	j	600 <__neorv32_rte_core+0x80>
 72c:	800007b7          	lui	a5,0x80000
 730:	0387a783          	lw	a5,56(a5) # 80000038 <__ctr0_io_space_begin+0x80000238>
 734:	ecdff06f          	j	600 <__neorv32_rte_core+0x80>
 738:	800007b7          	lui	a5,0x80000
 73c:	03c7a783          	lw	a5,60(a5) # 8000003c <__ctr0_io_space_begin+0x8000023c>
 740:	ec1ff06f          	j	600 <__neorv32_rte_core+0x80>
 744:	800007b7          	lui	a5,0x80000
 748:	0407a783          	lw	a5,64(a5) # 80000040 <__ctr0_io_space_begin+0x80000240>
 74c:	eb5ff06f          	j	600 <__neorv32_rte_core+0x80>
 750:	8441a783          	lw	a5,-1980(gp) # 80000044 <__neorv32_rte_vector_lut+0x40>
 754:	eadff06f          	j	600 <__neorv32_rte_core+0x80>
 758:	8481a783          	lw	a5,-1976(gp) # 80000048 <__neorv32_rte_vector_lut+0x44>
 75c:	ea5ff06f          	j	600 <__neorv32_rte_core+0x80>
 760:	84c1a783          	lw	a5,-1972(gp) # 8000004c <__neorv32_rte_vector_lut+0x48>
 764:	e9dff06f          	j	600 <__neorv32_rte_core+0x80>
 768:	8501a783          	lw	a5,-1968(gp) # 80000050 <__neorv32_rte_vector_lut+0x4c>
 76c:	e95ff06f          	j	600 <__neorv32_rte_core+0x80>
 770:	8541a783          	lw	a5,-1964(gp) # 80000054 <__neorv32_rte_vector_lut+0x50>
 774:	e8dff06f          	j	600 <__neorv32_rte_core+0x80>
 778:	8581a783          	lw	a5,-1960(gp) # 80000058 <__neorv32_rte_vector_lut+0x54>
 77c:	e85ff06f          	j	600 <__neorv32_rte_core+0x80>
 780:	85c1a783          	lw	a5,-1956(gp) # 8000005c <__neorv32_rte_vector_lut+0x58>
 784:	e7dff06f          	j	600 <__neorv32_rte_core+0x80>
 788:	8601a783          	lw	a5,-1952(gp) # 80000060 <__neorv32_rte_vector_lut+0x5c>
 78c:	e75ff06f          	j	600 <__neorv32_rte_core+0x80>
 790:	8641a783          	lw	a5,-1948(gp) # 80000064 <__neorv32_rte_vector_lut+0x60>
 794:	e6dff06f          	j	600 <__neorv32_rte_core+0x80>
 798:	8681a783          	lw	a5,-1944(gp) # 80000068 <__neorv32_rte_vector_lut+0x64>
 79c:	e65ff06f          	j	600 <__neorv32_rte_core+0x80>
 7a0:	86c1a783          	lw	a5,-1940(gp) # 8000006c <__neorv32_rte_vector_lut+0x68>
 7a4:	e5dff06f          	j	600 <__neorv32_rte_core+0x80>
 7a8:	8701a783          	lw	a5,-1936(gp) # 80000070 <__neorv32_rte_vector_lut+0x6c>
 7ac:	e55ff06f          	j	600 <__neorv32_rte_core+0x80>
 7b0:	8741a783          	lw	a5,-1932(gp) # 80000074 <__neorv32_rte_vector_lut+0x70>
 7b4:	e4dff06f          	j	600 <__neorv32_rte_core+0x80>
 7b8:	0000                	.2byte	0x0
 7ba:	0000                	.2byte	0x0
 7bc:	0000                	.2byte	0x0
 7be:	0000                	.2byte	0x0

000007c0 <__neorv32_rte_print_hex_word>:
 7c0:	fe010113          	addi	sp,sp,-32
 7c4:	01212823          	sw	s2,16(sp)
 7c8:	00050913          	mv	s2,a0
 7cc:	00001537          	lui	a0,0x1
 7d0:	00912a23          	sw	s1,20(sp)
 7d4:	18050513          	addi	a0,a0,384 # 1180 <CSWTCH.8+0xb4>
 7d8:	000014b7          	lui	s1,0x1
 7dc:	00812c23          	sw	s0,24(sp)
 7e0:	01312623          	sw	s3,12(sp)
 7e4:	00112e23          	sw	ra,28(sp)
 7e8:	01c00413          	li	s0,28
 7ec:	4bc000ef          	jal	ra,ca8 <neorv32_uart0_print>
 7f0:	37448493          	addi	s1,s1,884 # 1374 <hex_symbols.0>
 7f4:	ffc00993          	li	s3,-4
 7f8:	008957b3          	srl	a5,s2,s0
 7fc:	00f7f793          	andi	a5,a5,15
 800:	00f487b3          	add	a5,s1,a5
 804:	0007c503          	lbu	a0,0(a5)
 808:	ffc40413          	addi	s0,s0,-4
 80c:	484000ef          	jal	ra,c90 <neorv32_uart0_putc>
 810:	ff3414e3          	bne	s0,s3,7f8 <__neorv32_rte_print_hex_word+0x38>
 814:	01c12083          	lw	ra,28(sp)
 818:	01812403          	lw	s0,24(sp)
 81c:	01412483          	lw	s1,20(sp)
 820:	01012903          	lw	s2,16(sp)
 824:	00c12983          	lw	s3,12(sp)
 828:	02010113          	addi	sp,sp,32
 82c:	00008067          	ret

00000830 <__neorv32_rte_debug_exc_handler>:
 830:	ff010113          	addi	sp,sp,-16
 834:	00112623          	sw	ra,12(sp)
 838:	00812423          	sw	s0,8(sp)
 83c:	00912223          	sw	s1,4(sp)
 840:	394000ef          	jal	ra,bd4 <neorv32_uart0_available>
 844:	1a050e63          	beqz	a0,a00 <__neorv32_rte_debug_exc_handler+0x1d0>
 848:	00001537          	lui	a0,0x1
 84c:	18450513          	addi	a0,a0,388 # 1184 <CSWTCH.8+0xb8>
 850:	458000ef          	jal	ra,ca8 <neorv32_uart0_print>
 854:	34202473          	csrr	s0,mcause
 858:	00900713          	li	a4,9
 85c:	00f47793          	andi	a5,s0,15
 860:	03078493          	addi	s1,a5,48
 864:	00f77463          	bgeu	a4,a5,86c <__neorv32_rte_debug_exc_handler+0x3c>
 868:	05778493          	addi	s1,a5,87
 86c:	00b00793          	li	a5,11
 870:	0087ee63          	bltu	a5,s0,88c <__neorv32_rte_debug_exc_handler+0x5c>
 874:	00001737          	lui	a4,0x1
 878:	00241793          	slli	a5,s0,0x2
 87c:	34470713          	addi	a4,a4,836 # 1344 <CSWTCH.8+0x278>
 880:	00e787b3          	add	a5,a5,a4
 884:	0007a783          	lw	a5,0(a5)
 888:	00078067          	jr	a5
 88c:	800007b7          	lui	a5,0x80000
 890:	00b78713          	addi	a4,a5,11 # 8000000b <__ctr0_io_space_begin+0x8000020b>
 894:	14e40463          	beq	s0,a4,9dc <__neorv32_rte_debug_exc_handler+0x1ac>
 898:	02876663          	bltu	a4,s0,8c4 <__neorv32_rte_debug_exc_handler+0x94>
 89c:	00378713          	addi	a4,a5,3
 8a0:	12e40263          	beq	s0,a4,9c4 <__neorv32_rte_debug_exc_handler+0x194>
 8a4:	00778793          	addi	a5,a5,7
 8a8:	12f40463          	beq	s0,a5,9d0 <__neorv32_rte_debug_exc_handler+0x1a0>
 8ac:	00001537          	lui	a0,0x1
 8b0:	2e450513          	addi	a0,a0,740 # 12e4 <CSWTCH.8+0x218>
 8b4:	3f4000ef          	jal	ra,ca8 <neorv32_uart0_print>
 8b8:	00040513          	mv	a0,s0
 8bc:	f05ff0ef          	jal	ra,7c0 <__neorv32_rte_print_hex_word>
 8c0:	0280006f          	j	8e8 <__neorv32_rte_debug_exc_handler+0xb8>
 8c4:	ff07c793          	xori	a5,a5,-16
 8c8:	00f407b3          	add	a5,s0,a5
 8cc:	00f00713          	li	a4,15
 8d0:	fcf76ee3          	bltu	a4,a5,8ac <__neorv32_rte_debug_exc_handler+0x7c>
 8d4:	00001537          	lui	a0,0x1
 8d8:	2d450513          	addi	a0,a0,724 # 12d4 <CSWTCH.8+0x208>
 8dc:	3cc000ef          	jal	ra,ca8 <neorv32_uart0_print>
 8e0:	00048513          	mv	a0,s1
 8e4:	3ac000ef          	jal	ra,c90 <neorv32_uart0_putc>
 8e8:	00001537          	lui	a0,0x1
 8ec:	32850513          	addi	a0,a0,808 # 1328 <CSWTCH.8+0x25c>
 8f0:	3b8000ef          	jal	ra,ca8 <neorv32_uart0_print>
 8f4:	34002573          	csrr	a0,mscratch
 8f8:	ec9ff0ef          	jal	ra,7c0 <__neorv32_rte_print_hex_word>
 8fc:	00001537          	lui	a0,0x1
 900:	33050513          	addi	a0,a0,816 # 1330 <CSWTCH.8+0x264>
 904:	3a4000ef          	jal	ra,ca8 <neorv32_uart0_print>
 908:	34302573          	csrr	a0,mtval
 90c:	eb5ff0ef          	jal	ra,7c0 <__neorv32_rte_print_hex_word>
 910:	00812403          	lw	s0,8(sp)
 914:	00c12083          	lw	ra,12(sp)
 918:	00412483          	lw	s1,4(sp)
 91c:	00001537          	lui	a0,0x1
 920:	33c50513          	addi	a0,a0,828 # 133c <CSWTCH.8+0x270>
 924:	01010113          	addi	sp,sp,16
 928:	3800006f          	j	ca8 <neorv32_uart0_print>
 92c:	00001537          	lui	a0,0x1
 930:	18c50513          	addi	a0,a0,396 # 118c <CSWTCH.8+0xc0>
 934:	374000ef          	jal	ra,ca8 <neorv32_uart0_print>
 938:	fb1ff06f          	j	8e8 <__neorv32_rte_debug_exc_handler+0xb8>
 93c:	00001537          	lui	a0,0x1
 940:	1ac50513          	addi	a0,a0,428 # 11ac <CSWTCH.8+0xe0>
 944:	364000ef          	jal	ra,ca8 <neorv32_uart0_print>
 948:	f7c02783          	lw	a5,-132(zero) # ffffff7c <__ctr0_io_space_begin+0x17c>
 94c:	0a07d463          	bgez	a5,9f4 <__neorv32_rte_debug_exc_handler+0x1c4>
 950:	0017f793          	andi	a5,a5,1
 954:	08078a63          	beqz	a5,9e8 <__neorv32_rte_debug_exc_handler+0x1b8>
 958:	00001537          	lui	a0,0x1
 95c:	2fc50513          	addi	a0,a0,764 # 12fc <CSWTCH.8+0x230>
 960:	fd5ff06f          	j	934 <__neorv32_rte_debug_exc_handler+0x104>
 964:	00001537          	lui	a0,0x1
 968:	1c850513          	addi	a0,a0,456 # 11c8 <CSWTCH.8+0xfc>
 96c:	fc9ff06f          	j	934 <__neorv32_rte_debug_exc_handler+0x104>
 970:	00001537          	lui	a0,0x1
 974:	1dc50513          	addi	a0,a0,476 # 11dc <CSWTCH.8+0x110>
 978:	fbdff06f          	j	934 <__neorv32_rte_debug_exc_handler+0x104>
 97c:	00001537          	lui	a0,0x1
 980:	1e850513          	addi	a0,a0,488 # 11e8 <CSWTCH.8+0x11c>
 984:	fb1ff06f          	j	934 <__neorv32_rte_debug_exc_handler+0x104>
 988:	00001537          	lui	a0,0x1
 98c:	20050513          	addi	a0,a0,512 # 1200 <CSWTCH.8+0x134>
 990:	fb5ff06f          	j	944 <__neorv32_rte_debug_exc_handler+0x114>
 994:	00001537          	lui	a0,0x1
 998:	21450513          	addi	a0,a0,532 # 1214 <CSWTCH.8+0x148>
 99c:	f99ff06f          	j	934 <__neorv32_rte_debug_exc_handler+0x104>
 9a0:	00001537          	lui	a0,0x1
 9a4:	23050513          	addi	a0,a0,560 # 1230 <CSWTCH.8+0x164>
 9a8:	f9dff06f          	j	944 <__neorv32_rte_debug_exc_handler+0x114>
 9ac:	00001537          	lui	a0,0x1
 9b0:	24450513          	addi	a0,a0,580 # 1244 <CSWTCH.8+0x178>
 9b4:	f81ff06f          	j	934 <__neorv32_rte_debug_exc_handler+0x104>
 9b8:	00001537          	lui	a0,0x1
 9bc:	26450513          	addi	a0,a0,612 # 1264 <CSWTCH.8+0x198>
 9c0:	f75ff06f          	j	934 <__neorv32_rte_debug_exc_handler+0x104>
 9c4:	00001537          	lui	a0,0x1
 9c8:	28450513          	addi	a0,a0,644 # 1284 <CSWTCH.8+0x1b8>
 9cc:	f69ff06f          	j	934 <__neorv32_rte_debug_exc_handler+0x104>
 9d0:	00001537          	lui	a0,0x1
 9d4:	2a050513          	addi	a0,a0,672 # 12a0 <CSWTCH.8+0x1d4>
 9d8:	f5dff06f          	j	934 <__neorv32_rte_debug_exc_handler+0x104>
 9dc:	00001537          	lui	a0,0x1
 9e0:	2b850513          	addi	a0,a0,696 # 12b8 <CSWTCH.8+0x1ec>
 9e4:	f51ff06f          	j	934 <__neorv32_rte_debug_exc_handler+0x104>
 9e8:	00001537          	lui	a0,0x1
 9ec:	30c50513          	addi	a0,a0,780 # 130c <CSWTCH.8+0x240>
 9f0:	f45ff06f          	j	934 <__neorv32_rte_debug_exc_handler+0x104>
 9f4:	00001537          	lui	a0,0x1
 9f8:	31c50513          	addi	a0,a0,796 # 131c <CSWTCH.8+0x250>
 9fc:	f39ff06f          	j	934 <__neorv32_rte_debug_exc_handler+0x104>
 a00:	00c12083          	lw	ra,12(sp)
 a04:	00812403          	lw	s0,8(sp)
 a08:	00412483          	lw	s1,4(sp)
 a0c:	01010113          	addi	sp,sp,16
 a10:	00008067          	ret

00000a14 <neorv32_rte_exception_uninstall>:
 a14:	01f00793          	li	a5,31
 a18:	02a7e463          	bltu	a5,a0,a40 <neorv32_rte_exception_uninstall+0x2c>
 a1c:	800007b7          	lui	a5,0x80000
 a20:	00251513          	slli	a0,a0,0x2
 a24:	00478793          	addi	a5,a5,4 # 80000004 <__ctr0_io_space_begin+0x80000204>
 a28:	00001737          	lui	a4,0x1
 a2c:	00a787b3          	add	a5,a5,a0
 a30:	83070713          	addi	a4,a4,-2000 # 830 <__neorv32_rte_debug_exc_handler>
 a34:	00e7a023          	sw	a4,0(a5)
 a38:	00000513          	li	a0,0
 a3c:	00008067          	ret
 a40:	00100513          	li	a0,1
 a44:	00008067          	ret

00000a48 <neorv32_rte_setup>:
 a48:	ff010113          	addi	sp,sp,-16
 a4c:	00112623          	sw	ra,12(sp)
 a50:	00812423          	sw	s0,8(sp)
 a54:	00912223          	sw	s1,4(sp)
 a58:	58000793          	li	a5,1408
 a5c:	30579073          	csrw	mtvec,a5
 a60:	00000413          	li	s0,0
 a64:	01d00493          	li	s1,29
 a68:	00040513          	mv	a0,s0
 a6c:	00140413          	addi	s0,s0,1
 a70:	0ff47413          	zext.b	s0,s0
 a74:	fa1ff0ef          	jal	ra,a14 <neorv32_rte_exception_uninstall>
 a78:	fe9418e3          	bne	s0,s1,a68 <neorv32_rte_setup+0x20>
 a7c:	00c12083          	lw	ra,12(sp)
 a80:	00812403          	lw	s0,8(sp)
 a84:	00412483          	lw	s1,4(sp)
 a88:	01010113          	addi	sp,sp,16
 a8c:	00008067          	ret

00000a90 <__neorv32_uart_itoa>:
 a90:	fd010113          	addi	sp,sp,-48
 a94:	02812423          	sw	s0,40(sp)
 a98:	02912223          	sw	s1,36(sp)
 a9c:	03212023          	sw	s2,32(sp)
 aa0:	01312e23          	sw	s3,28(sp)
 aa4:	01412c23          	sw	s4,24(sp)
 aa8:	02112623          	sw	ra,44(sp)
 aac:	01512a23          	sw	s5,20(sp)
 ab0:	00001a37          	lui	s4,0x1
 ab4:	00050493          	mv	s1,a0
 ab8:	00058413          	mv	s0,a1
 abc:	00058523          	sb	zero,10(a1)
 ac0:	00000993          	li	s3,0
 ac4:	00410913          	addi	s2,sp,4
 ac8:	398a0a13          	addi	s4,s4,920 # 1398 <numbers.1>
 acc:	00a00593          	li	a1,10
 ad0:	00048513          	mv	a0,s1
 ad4:	4bc000ef          	jal	ra,f90 <__umodsi3>
 ad8:	00aa0533          	add	a0,s4,a0
 adc:	00054783          	lbu	a5,0(a0)
 ae0:	01390ab3          	add	s5,s2,s3
 ae4:	00048513          	mv	a0,s1
 ae8:	00fa8023          	sb	a5,0(s5)
 aec:	00a00593          	li	a1,10
 af0:	458000ef          	jal	ra,f48 <__hidden___udivsi3>
 af4:	00198993          	addi	s3,s3,1 # 90000001 <__ctr0_io_space_begin+0x90000201>
 af8:	00a00793          	li	a5,10
 afc:	00050493          	mv	s1,a0
 b00:	fcf996e3          	bne	s3,a5,acc <__neorv32_uart_itoa+0x3c>
 b04:	00090693          	mv	a3,s2
 b08:	00900713          	li	a4,9
 b0c:	03000613          	li	a2,48
 b10:	0096c583          	lbu	a1,9(a3)
 b14:	00070793          	mv	a5,a4
 b18:	fff70713          	addi	a4,a4,-1
 b1c:	01071713          	slli	a4,a4,0x10
 b20:	01075713          	srli	a4,a4,0x10
 b24:	00c59a63          	bne	a1,a2,b38 <__neorv32_uart_itoa+0xa8>
 b28:	000684a3          	sb	zero,9(a3)
 b2c:	fff68693          	addi	a3,a3,-1
 b30:	fe0710e3          	bnez	a4,b10 <__neorv32_uart_itoa+0x80>
 b34:	00000793          	li	a5,0
 b38:	00f907b3          	add	a5,s2,a5
 b3c:	00000713          	li	a4,0
 b40:	0007c683          	lbu	a3,0(a5)
 b44:	00068c63          	beqz	a3,b5c <__neorv32_uart_itoa+0xcc>
 b48:	00170613          	addi	a2,a4,1
 b4c:	00e40733          	add	a4,s0,a4
 b50:	00d70023          	sb	a3,0(a4)
 b54:	01061713          	slli	a4,a2,0x10
 b58:	01075713          	srli	a4,a4,0x10
 b5c:	fff78693          	addi	a3,a5,-1
 b60:	02f91863          	bne	s2,a5,b90 <__neorv32_uart_itoa+0x100>
 b64:	00e40433          	add	s0,s0,a4
 b68:	00040023          	sb	zero,0(s0)
 b6c:	02c12083          	lw	ra,44(sp)
 b70:	02812403          	lw	s0,40(sp)
 b74:	02412483          	lw	s1,36(sp)
 b78:	02012903          	lw	s2,32(sp)
 b7c:	01c12983          	lw	s3,28(sp)
 b80:	01812a03          	lw	s4,24(sp)
 b84:	01412a83          	lw	s5,20(sp)
 b88:	03010113          	addi	sp,sp,48
 b8c:	00008067          	ret
 b90:	00068793          	mv	a5,a3
 b94:	fadff06f          	j	b40 <__neorv32_uart_itoa+0xb0>

00000b98 <__neorv32_uart_tohex>:
 b98:	00001637          	lui	a2,0x1
 b9c:	00758693          	addi	a3,a1,7
 ba0:	00000713          	li	a4,0
 ba4:	38460613          	addi	a2,a2,900 # 1384 <symbols.0>
 ba8:	02000813          	li	a6,32
 bac:	00e557b3          	srl	a5,a0,a4
 bb0:	00f7f793          	andi	a5,a5,15
 bb4:	00f607b3          	add	a5,a2,a5
 bb8:	0007c783          	lbu	a5,0(a5)
 bbc:	00470713          	addi	a4,a4,4
 bc0:	fff68693          	addi	a3,a3,-1
 bc4:	00f680a3          	sb	a5,1(a3)
 bc8:	ff0712e3          	bne	a4,a6,bac <__neorv32_uart_tohex+0x14>
 bcc:	00058423          	sb	zero,8(a1)
 bd0:	00008067          	ret

00000bd4 <neorv32_uart0_available>:
 bd4:	fe802503          	lw	a0,-24(zero) # ffffffe8 <__ctr0_io_space_begin+0x1e8>
 bd8:	01255513          	srli	a0,a0,0x12
 bdc:	00157513          	andi	a0,a0,1
 be0:	00008067          	ret

00000be4 <neorv32_uart0_setup>:
 be4:	ff010113          	addi	sp,sp,-16
 be8:	00812423          	sw	s0,8(sp)
 bec:	00912223          	sw	s1,4(sp)
 bf0:	00112623          	sw	ra,12(sp)
 bf4:	fa002023          	sw	zero,-96(zero) # ffffffa0 <__ctr0_io_space_begin+0x1a0>
 bf8:	fe002783          	lw	a5,-32(zero) # ffffffe0 <__ctr0_io_space_begin+0x1e0>
 bfc:	00058413          	mv	s0,a1
 c00:	00151593          	slli	a1,a0,0x1
 c04:	00078513          	mv	a0,a5
 c08:	00060493          	mv	s1,a2
 c0c:	33c000ef          	jal	ra,f48 <__hidden___udivsi3>
 c10:	01051513          	slli	a0,a0,0x10
 c14:	000017b7          	lui	a5,0x1
 c18:	01055513          	srli	a0,a0,0x10
 c1c:	00000713          	li	a4,0
 c20:	ffe78793          	addi	a5,a5,-2 # ffe <__etext+0xa>
 c24:	04a7e463          	bltu	a5,a0,c6c <neorv32_uart0_setup+0x88>
 c28:	0034f493          	andi	s1,s1,3
 c2c:	01449493          	slli	s1,s1,0x14
 c30:	00347413          	andi	s0,s0,3
 c34:	fff50793          	addi	a5,a0,-1
 c38:	0097e7b3          	or	a5,a5,s1
 c3c:	01641413          	slli	s0,s0,0x16
 c40:	0087e7b3          	or	a5,a5,s0
 c44:	01871713          	slli	a4,a4,0x18
 c48:	00c12083          	lw	ra,12(sp)
 c4c:	00812403          	lw	s0,8(sp)
 c50:	00e7e7b3          	or	a5,a5,a4
 c54:	10000737          	lui	a4,0x10000
 c58:	00e7e7b3          	or	a5,a5,a4
 c5c:	faf02023          	sw	a5,-96(zero) # ffffffa0 <__ctr0_io_space_begin+0x1a0>
 c60:	00412483          	lw	s1,4(sp)
 c64:	01010113          	addi	sp,sp,16
 c68:	00008067          	ret
 c6c:	ffe70693          	addi	a3,a4,-2 # ffffffe <__crt0_copy_data_src_begin+0xfffec5a>
 c70:	0fd6f693          	andi	a3,a3,253
 c74:	00069a63          	bnez	a3,c88 <neorv32_uart0_setup+0xa4>
 c78:	00355513          	srli	a0,a0,0x3
 c7c:	00170713          	addi	a4,a4,1
 c80:	0ff77713          	zext.b	a4,a4
 c84:	fa1ff06f          	j	c24 <neorv32_uart0_setup+0x40>
 c88:	00155513          	srli	a0,a0,0x1
 c8c:	ff1ff06f          	j	c7c <neorv32_uart0_setup+0x98>

00000c90 <neorv32_uart0_putc>:
 c90:	00040737          	lui	a4,0x40
 c94:	fa002783          	lw	a5,-96(zero) # ffffffa0 <__ctr0_io_space_begin+0x1a0>
 c98:	00e7f7b3          	and	a5,a5,a4
 c9c:	fe079ce3          	bnez	a5,c94 <neorv32_uart0_putc+0x4>
 ca0:	faa02223          	sw	a0,-92(zero) # ffffffa4 <__ctr0_io_space_begin+0x1a4>
 ca4:	00008067          	ret

00000ca8 <neorv32_uart0_print>:
 ca8:	ff010113          	addi	sp,sp,-16
 cac:	00812423          	sw	s0,8(sp)
 cb0:	01212023          	sw	s2,0(sp)
 cb4:	00112623          	sw	ra,12(sp)
 cb8:	00912223          	sw	s1,4(sp)
 cbc:	00050413          	mv	s0,a0
 cc0:	00a00913          	li	s2,10
 cc4:	00044483          	lbu	s1,0(s0)
 cc8:	00140413          	addi	s0,s0,1
 ccc:	00049e63          	bnez	s1,ce8 <neorv32_uart0_print+0x40>
 cd0:	00c12083          	lw	ra,12(sp)
 cd4:	00812403          	lw	s0,8(sp)
 cd8:	00412483          	lw	s1,4(sp)
 cdc:	00012903          	lw	s2,0(sp)
 ce0:	01010113          	addi	sp,sp,16
 ce4:	00008067          	ret
 ce8:	01249663          	bne	s1,s2,cf4 <neorv32_uart0_print+0x4c>
 cec:	00d00513          	li	a0,13
 cf0:	fa1ff0ef          	jal	ra,c90 <neorv32_uart0_putc>
 cf4:	00048513          	mv	a0,s1
 cf8:	f99ff0ef          	jal	ra,c90 <neorv32_uart0_putc>
 cfc:	fc9ff06f          	j	cc4 <neorv32_uart0_print+0x1c>

00000d00 <neorv32_uart0_printf>:
 d00:	fa010113          	addi	sp,sp,-96
 d04:	04f12a23          	sw	a5,84(sp)
 d08:	04410793          	addi	a5,sp,68
 d0c:	02812c23          	sw	s0,56(sp)
 d10:	03212823          	sw	s2,48(sp)
 d14:	03312623          	sw	s3,44(sp)
 d18:	03412423          	sw	s4,40(sp)
 d1c:	03512223          	sw	s5,36(sp)
 d20:	03612023          	sw	s6,32(sp)
 d24:	01712e23          	sw	s7,28(sp)
 d28:	01812c23          	sw	s8,24(sp)
 d2c:	02112e23          	sw	ra,60(sp)
 d30:	02912a23          	sw	s1,52(sp)
 d34:	00050413          	mv	s0,a0
 d38:	04b12223          	sw	a1,68(sp)
 d3c:	04c12423          	sw	a2,72(sp)
 d40:	04d12623          	sw	a3,76(sp)
 d44:	04e12823          	sw	a4,80(sp)
 d48:	05012c23          	sw	a6,88(sp)
 d4c:	05112e23          	sw	a7,92(sp)
 d50:	00f12023          	sw	a5,0(sp)
 d54:	02500993          	li	s3,37
 d58:	00a00a13          	li	s4,10
 d5c:	07300913          	li	s2,115
 d60:	07500a93          	li	s5,117
 d64:	07800b13          	li	s6,120
 d68:	06300b93          	li	s7,99
 d6c:	06900c13          	li	s8,105
 d70:	00044483          	lbu	s1,0(s0)
 d74:	02049a63          	bnez	s1,da8 <neorv32_uart0_printf+0xa8>
 d78:	03c12083          	lw	ra,60(sp)
 d7c:	03812403          	lw	s0,56(sp)
 d80:	03412483          	lw	s1,52(sp)
 d84:	03012903          	lw	s2,48(sp)
 d88:	02c12983          	lw	s3,44(sp)
 d8c:	02812a03          	lw	s4,40(sp)
 d90:	02412a83          	lw	s5,36(sp)
 d94:	02012b03          	lw	s6,32(sp)
 d98:	01c12b83          	lw	s7,28(sp)
 d9c:	01812c03          	lw	s8,24(sp)
 da0:	06010113          	addi	sp,sp,96
 da4:	00008067          	ret
 da8:	0d349663          	bne	s1,s3,e74 <neorv32_uart0_printf+0x174>
 dac:	00144483          	lbu	s1,1(s0)
 db0:	05248263          	beq	s1,s2,df4 <neorv32_uart0_printf+0xf4>
 db4:	00996e63          	bltu	s2,s1,dd0 <neorv32_uart0_printf+0xd0>
 db8:	05748c63          	beq	s1,s7,e10 <neorv32_uart0_printf+0x110>
 dbc:	07848663          	beq	s1,s8,e28 <neorv32_uart0_printf+0x128>
 dc0:	02500513          	li	a0,37
 dc4:	ecdff0ef          	jal	ra,c90 <neorv32_uart0_putc>
 dc8:	00048513          	mv	a0,s1
 dcc:	0540006f          	j	e20 <neorv32_uart0_printf+0x120>
 dd0:	09548663          	beq	s1,s5,e5c <neorv32_uart0_printf+0x15c>
 dd4:	ff6496e3          	bne	s1,s6,dc0 <neorv32_uart0_printf+0xc0>
 dd8:	00012783          	lw	a5,0(sp)
 ddc:	00410593          	addi	a1,sp,4
 de0:	0007a503          	lw	a0,0(a5)
 de4:	00478713          	addi	a4,a5,4
 de8:	00e12023          	sw	a4,0(sp)
 dec:	dadff0ef          	jal	ra,b98 <__neorv32_uart_tohex>
 df0:	0640006f          	j	e54 <neorv32_uart0_printf+0x154>
 df4:	00012783          	lw	a5,0(sp)
 df8:	0007a503          	lw	a0,0(a5)
 dfc:	00478713          	addi	a4,a5,4
 e00:	00e12023          	sw	a4,0(sp)
 e04:	ea5ff0ef          	jal	ra,ca8 <neorv32_uart0_print>
 e08:	00240413          	addi	s0,s0,2
 e0c:	f65ff06f          	j	d70 <neorv32_uart0_printf+0x70>
 e10:	00012783          	lw	a5,0(sp)
 e14:	0007c503          	lbu	a0,0(a5)
 e18:	00478713          	addi	a4,a5,4
 e1c:	00e12023          	sw	a4,0(sp)
 e20:	e71ff0ef          	jal	ra,c90 <neorv32_uart0_putc>
 e24:	fe5ff06f          	j	e08 <neorv32_uart0_printf+0x108>
 e28:	00012783          	lw	a5,0(sp)
 e2c:	0007a483          	lw	s1,0(a5)
 e30:	00478713          	addi	a4,a5,4
 e34:	00e12023          	sw	a4,0(sp)
 e38:	0004d863          	bgez	s1,e48 <neorv32_uart0_printf+0x148>
 e3c:	02d00513          	li	a0,45
 e40:	409004b3          	neg	s1,s1
 e44:	e4dff0ef          	jal	ra,c90 <neorv32_uart0_putc>
 e48:	00410593          	addi	a1,sp,4
 e4c:	00048513          	mv	a0,s1
 e50:	c41ff0ef          	jal	ra,a90 <__neorv32_uart_itoa>
 e54:	00410513          	addi	a0,sp,4
 e58:	fadff06f          	j	e04 <neorv32_uart0_printf+0x104>
 e5c:	00012783          	lw	a5,0(sp)
 e60:	00410593          	addi	a1,sp,4
 e64:	00478713          	addi	a4,a5,4
 e68:	0007a503          	lw	a0,0(a5)
 e6c:	00e12023          	sw	a4,0(sp)
 e70:	fe1ff06f          	j	e50 <neorv32_uart0_printf+0x150>
 e74:	01449663          	bne	s1,s4,e80 <neorv32_uart0_printf+0x180>
 e78:	00d00513          	li	a0,13
 e7c:	e15ff0ef          	jal	ra,c90 <neorv32_uart0_putc>
 e80:	00048513          	mv	a0,s1
 e84:	00140413          	addi	s0,s0,1
 e88:	e09ff0ef          	jal	ra,c90 <neorv32_uart0_putc>
 e8c:	ee5ff06f          	j	d70 <neorv32_uart0_printf+0x70>

00000e90 <__mulsi3>:
 e90:	00050613          	mv	a2,a0
 e94:	00000513          	li	a0,0
 e98:	0015f693          	andi	a3,a1,1
 e9c:	00068463          	beqz	a3,ea4 <__mulsi3+0x14>
 ea0:	00c50533          	add	a0,a0,a2
 ea4:	0015d593          	srli	a1,a1,0x1
 ea8:	00161613          	slli	a2,a2,0x1
 eac:	fe0596e3          	bnez	a1,e98 <__mulsi3+0x8>
 eb0:	00008067          	ret

00000eb4 <__muldi3>:
 eb4:	00050e13          	mv	t3,a0
 eb8:	ff010113          	addi	sp,sp,-16
 ebc:	00068313          	mv	t1,a3
 ec0:	00112623          	sw	ra,12(sp)
 ec4:	00060513          	mv	a0,a2
 ec8:	000e0893          	mv	a7,t3
 ecc:	00060693          	mv	a3,a2
 ed0:	00000713          	li	a4,0
 ed4:	00000793          	li	a5,0
 ed8:	00000813          	li	a6,0
 edc:	0016fe93          	andi	t4,a3,1
 ee0:	00171613          	slli	a2,a4,0x1
 ee4:	000e8a63          	beqz	t4,ef8 <__muldi3+0x44>
 ee8:	01088833          	add	a6,a7,a6
 eec:	00e787b3          	add	a5,a5,a4
 ef0:	01183733          	sltu	a4,a6,a7
 ef4:	00f707b3          	add	a5,a4,a5
 ef8:	01f8d713          	srli	a4,a7,0x1f
 efc:	0016d693          	srli	a3,a3,0x1
 f00:	00e66733          	or	a4,a2,a4
 f04:	00189893          	slli	a7,a7,0x1
 f08:	fc069ae3          	bnez	a3,edc <__muldi3+0x28>
 f0c:	00058663          	beqz	a1,f18 <__muldi3+0x64>
 f10:	f81ff0ef          	jal	ra,e90 <__mulsi3>
 f14:	00a787b3          	add	a5,a5,a0
 f18:	00030a63          	beqz	t1,f2c <__muldi3+0x78>
 f1c:	000e0513          	mv	a0,t3
 f20:	00030593          	mv	a1,t1
 f24:	f6dff0ef          	jal	ra,e90 <__mulsi3>
 f28:	00f507b3          	add	a5,a0,a5
 f2c:	00c12083          	lw	ra,12(sp)
 f30:	00080513          	mv	a0,a6
 f34:	00078593          	mv	a1,a5
 f38:	01010113          	addi	sp,sp,16
 f3c:	00008067          	ret

00000f40 <__divsi3>:
 f40:	06054063          	bltz	a0,fa0 <__umodsi3+0x10>
 f44:	0605c663          	bltz	a1,fb0 <__umodsi3+0x20>

00000f48 <__hidden___udivsi3>:
 f48:	00058613          	mv	a2,a1
 f4c:	00050593          	mv	a1,a0
 f50:	fff00513          	li	a0,-1
 f54:	02060c63          	beqz	a2,f8c <__hidden___udivsi3+0x44>
 f58:	00100693          	li	a3,1
 f5c:	00b67a63          	bgeu	a2,a1,f70 <__hidden___udivsi3+0x28>
 f60:	00c05863          	blez	a2,f70 <__hidden___udivsi3+0x28>
 f64:	00161613          	slli	a2,a2,0x1
 f68:	00169693          	slli	a3,a3,0x1
 f6c:	feb66ae3          	bltu	a2,a1,f60 <__hidden___udivsi3+0x18>
 f70:	00000513          	li	a0,0
 f74:	00c5e663          	bltu	a1,a2,f80 <__hidden___udivsi3+0x38>
 f78:	40c585b3          	sub	a1,a1,a2
 f7c:	00d56533          	or	a0,a0,a3
 f80:	0016d693          	srli	a3,a3,0x1
 f84:	00165613          	srli	a2,a2,0x1
 f88:	fe0696e3          	bnez	a3,f74 <__hidden___udivsi3+0x2c>
 f8c:	00008067          	ret

00000f90 <__umodsi3>:
 f90:	00008293          	mv	t0,ra
 f94:	fb5ff0ef          	jal	ra,f48 <__hidden___udivsi3>
 f98:	00058513          	mv	a0,a1
 f9c:	00028067          	jr	t0
 fa0:	40a00533          	neg	a0,a0
 fa4:	00b04863          	bgtz	a1,fb4 <__umodsi3+0x24>
 fa8:	40b005b3          	neg	a1,a1
 fac:	f9dff06f          	j	f48 <__hidden___udivsi3>
 fb0:	40b005b3          	neg	a1,a1
 fb4:	00008293          	mv	t0,ra
 fb8:	f91ff0ef          	jal	ra,f48 <__hidden___udivsi3>
 fbc:	40a00533          	neg	a0,a0
 fc0:	00028067          	jr	t0

00000fc4 <__modsi3>:
 fc4:	00008293          	mv	t0,ra
 fc8:	0005ca63          	bltz	a1,fdc <__modsi3+0x18>
 fcc:	00054c63          	bltz	a0,fe4 <__modsi3+0x20>
 fd0:	f79ff0ef          	jal	ra,f48 <__hidden___udivsi3>
 fd4:	00058513          	mv	a0,a1
 fd8:	00028067          	jr	t0
 fdc:	40b005b3          	neg	a1,a1
 fe0:	fe0558e3          	bgez	a0,fd0 <__modsi3+0xc>
 fe4:	40a00533          	neg	a0,a0
 fe8:	f61ff0ef          	jal	ra,f48 <__hidden___udivsi3>
 fec:	40b00533          	neg	a0,a1
 ff0:	00028067          	jr	t0
