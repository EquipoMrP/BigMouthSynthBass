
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
      18:	11850513          	addi	a0,a0,280 # 12c <__crt0_dummy_trap_handler>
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
      c0:	1b418593          	addi	a1,gp,436 # 800009b4 <__malloc_max_total_mem>
      c4:	26418613          	addi	a2,gp,612 # 80000a64 <__BSS_END__>

000000c8 <__crt0_clear_bss_loop>:
      c8:	00c5d863          	bge	a1,a2,d8 <__crt0_clear_bss_loop_end>
      cc:	00058023          	sb	zero,0(a1)
      d0:	00158593          	addi	a1,a1,1
      d4:	ff5ff06f          	j	c8 <__crt0_clear_bss_loop>

000000d8 <__crt0_clear_bss_loop_end>:
      d8:	00010597          	auipc	a1,0x10
      dc:	ca858593          	addi	a1,a1,-856 # fd80 <__crt0_copy_data_src_begin>
      e0:	80000617          	auipc	a2,0x80000
      e4:	f2060613          	addi	a2,a2,-224 # 80000000 <__ctr0_io_space_begin+0x80000200>
      e8:	1b418693          	addi	a3,gp,436 # 800009b4 <__malloc_max_total_mem>

000000ec <__crt0_copy_data_loop>:
      ec:	00d65c63          	bge	a2,a3,104 <__crt0_copy_data_loop_end>
      f0:	00058703          	lb	a4,0(a1)
      f4:	00e60023          	sb	a4,0(a2)
      f8:	00158593          	addi	a1,a1,1
      fc:	00160613          	addi	a2,a2,1
     100:	fedff06f          	j	ec <__crt0_copy_data_loop>

00000104 <__crt0_copy_data_loop_end>:
     104:	00000513          	li	a0,0
     108:	00000593          	li	a1,0
     10c:	06c000ef          	jal	ra,178 <main>

00000110 <__crt0_main_aftermath>:
     110:	34051073          	csrw	mscratch,a0
     114:	00000093          	li	ra,0
     118:	00008463          	beqz	ra,120 <__crt0_main_aftermath_end>
     11c:	000080e7          	jalr	ra

00000120 <__crt0_main_aftermath_end>:
     120:	30047073          	csrci	mstatus,8

00000124 <__crt0_main_aftermath_end_loop>:
     124:	10500073          	wfi
     128:	ffdff06f          	j	124 <__crt0_main_aftermath_end_loop>

0000012c <__crt0_dummy_trap_handler>:
     12c:	ff810113          	addi	sp,sp,-8
     130:	00812023          	sw	s0,0(sp)
     134:	00912223          	sw	s1,4(sp)
     138:	34202473          	csrr	s0,mcause
     13c:	02044663          	bltz	s0,168 <__crt0_dummy_trap_handler_irq>
     140:	34102473          	csrr	s0,mepc

00000144 <__crt0_dummy_trap_handler_exc_c_check>:
     144:	00041483          	lh	s1,0(s0)
     148:	0034f493          	andi	s1,s1,3
     14c:	00240413          	addi	s0,s0,2
     150:	34141073          	csrw	mepc,s0
     154:	00300413          	li	s0,3
     158:	00941863          	bne	s0,s1,168 <__crt0_dummy_trap_handler_irq>

0000015c <__crt0_dummy_trap_handler_exc_uncrompressed>:
     15c:	34102473          	csrr	s0,mepc
     160:	00240413          	addi	s0,s0,2
     164:	34141073          	csrw	mepc,s0

00000168 <__crt0_dummy_trap_handler_irq>:
     168:	00012403          	lw	s0,0(sp)
     16c:	00412483          	lw	s1,4(sp)
     170:	00810113          	addi	sp,sp,8
     174:	30200073          	mret

00000178 <main>:
     178:	00005537          	lui	a0,0x5
     17c:	ff010113          	addi	sp,sp,-16
     180:	00000613          	li	a2,0
     184:	00000593          	li	a1,0
     188:	b0050513          	addi	a0,a0,-1280 # 4b00 <ediv+0x360>
     18c:	00112623          	sw	ra,12(sp)
     190:	694000ef          	jal	ra,824 <neorv32_uart0_setup>
     194:	114000ef          	jal	ra,2a8 <neorv32_gpio_available>
     198:	00050c63          	beqz	a0,1b0 <main+0x38>
     19c:	630000ef          	jal	ra,7cc <neorv32_rte_setup>
     1a0:	0000f537          	lui	a0,0xf
     1a4:	19450513          	addi	a0,a0,404 # f194 <__etext+0x3c>
     1a8:	740000ef          	jal	ra,8e8 <neorv32_uart0_print>
     1ac:	04c000ef          	jal	ra,1f8 <keypad_demo>
     1b0:	0000f537          	lui	a0,0xf
     1b4:	17050513          	addi	a0,a0,368 # f170 <__etext+0x18>
     1b8:	730000ef          	jal	ra,8e8 <neorv32_uart0_print>
     1bc:	00c12083          	lw	ra,12(sp)
     1c0:	00100513          	li	a0,1
     1c4:	01010113          	addi	sp,sp,16
     1c8:	00008067          	ret

000001cc <translateKey>:
     1cc:	00259593          	slli	a1,a1,0x2
     1d0:	00a58533          	add	a0,a1,a0
     1d4:	00f00793          	li	a5,15
     1d8:	00a7ec63          	bltu	a5,a0,1f0 <translateKey+0x24>
     1dc:	0000f7b7          	lui	a5,0xf
     1e0:	1ac78793          	addi	a5,a5,428 # f1ac <CSWTCH.1>
     1e4:	00a787b3          	add	a5,a5,a0
     1e8:	0007c503          	lbu	a0,0(a5)
     1ec:	00008067          	ret
     1f0:	02d00513          	li	a0,45
     1f4:	00008067          	ret

000001f8 <keypad_demo>:
     1f8:	fc010113          	addi	sp,sp,-64
     1fc:	00000593          	li	a1,0
     200:	00000513          	li	a0,0
     204:	02112e23          	sw	ra,60(sp)
     208:	03212823          	sw	s2,48(sp)
     20c:	03412423          	sw	s4,40(sp)
     210:	02812c23          	sw	s0,56(sp)
     214:	02912a23          	sw	s1,52(sp)
     218:	03312623          	sw	s3,44(sp)
     21c:	124000ef          	jal	ra,340 <neorv32_gpio_port_set>
     220:	00500513          	li	a0,5
     224:	094000ef          	jal	ra,2b8 <neorv32_gpio_pin_set>
     228:	00600513          	li	a0,6
     22c:	08c000ef          	jal	ra,2b8 <neorv32_gpio_pin_set>
     230:	00700513          	li	a0,7
     234:	084000ef          	jal	ra,2b8 <neorv32_gpio_pin_set>
     238:	00800513          	li	a0,8
     23c:	07c000ef          	jal	ra,2b8 <neorv32_gpio_pin_set>
     240:	0000fa37          	lui	s4,0xf
     244:	00400913          	li	s2,4
     248:	00000413          	li	s0,0
     24c:	00540993          	addi	s3,s0,5
     250:	00098513          	mv	a0,s3
     254:	094000ef          	jal	ra,2e8 <neorv32_gpio_pin_clr>
     258:	00000493          	li	s1,0
     25c:	00348513          	addi	a0,s1,3
     260:	0bc000ef          	jal	ra,31c <neorv32_gpio_pin_get>
     264:	02050463          	beqz	a0,28c <keypad_demo+0x94>
     268:	00040593          	mv	a1,s0
     26c:	00048513          	mv	a0,s1
     270:	f5dff0ef          	jal	ra,1cc <translateKey>
     274:	00050613          	mv	a2,a0
     278:	158a0593          	addi	a1,s4,344 # f158 <__etext>
     27c:	00410513          	addi	a0,sp,4
     280:	13d000ef          	jal	ra,bbc <sprintf>
     284:	00410513          	addi	a0,sp,4
     288:	660000ef          	jal	ra,8e8 <neorv32_uart0_print>
     28c:	00148493          	addi	s1,s1,1
     290:	fd2496e3          	bne	s1,s2,25c <keypad_demo+0x64>
     294:	00098513          	mv	a0,s3
     298:	00140413          	addi	s0,s0,1
     29c:	01c000ef          	jal	ra,2b8 <neorv32_gpio_pin_set>
     2a0:	fb2416e3          	bne	s0,s2,24c <keypad_demo+0x54>
     2a4:	fa5ff06f          	j	248 <keypad_demo+0x50>

000002a8 <neorv32_gpio_available>:
     2a8:	fe802503          	lw	a0,-24(zero) # ffffffe8 <__ctr0_io_space_begin+0x1e8>
     2ac:	01055513          	srli	a0,a0,0x10
     2b0:	00157513          	andi	a0,a0,1
     2b4:	00008067          	ret

000002b8 <neorv32_gpio_pin_set>:
     2b8:	00100793          	li	a5,1
     2bc:	01f00713          	li	a4,31
     2c0:	00a797b3          	sll	a5,a5,a0
     2c4:	00a74a63          	blt	a4,a0,2d8 <neorv32_gpio_pin_set+0x20>
     2c8:	fc802703          	lw	a4,-56(zero) # ffffffc8 <__ctr0_io_space_begin+0x1c8>
     2cc:	00f767b3          	or	a5,a4,a5
     2d0:	fcf02423          	sw	a5,-56(zero) # ffffffc8 <__ctr0_io_space_begin+0x1c8>
     2d4:	00008067          	ret
     2d8:	fcc02703          	lw	a4,-52(zero) # ffffffcc <__ctr0_io_space_begin+0x1cc>
     2dc:	00f767b3          	or	a5,a4,a5
     2e0:	fcf02623          	sw	a5,-52(zero) # ffffffcc <__ctr0_io_space_begin+0x1cc>
     2e4:	00008067          	ret

000002e8 <neorv32_gpio_pin_clr>:
     2e8:	00100793          	li	a5,1
     2ec:	00a797b3          	sll	a5,a5,a0
     2f0:	01f00713          	li	a4,31
     2f4:	fff7c793          	not	a5,a5
     2f8:	00a74a63          	blt	a4,a0,30c <neorv32_gpio_pin_clr+0x24>
     2fc:	fc802703          	lw	a4,-56(zero) # ffffffc8 <__ctr0_io_space_begin+0x1c8>
     300:	00f777b3          	and	a5,a4,a5
     304:	fcf02423          	sw	a5,-56(zero) # ffffffc8 <__ctr0_io_space_begin+0x1c8>
     308:	00008067          	ret
     30c:	fcc02703          	lw	a4,-52(zero) # ffffffcc <__ctr0_io_space_begin+0x1cc>
     310:	00f777b3          	and	a5,a4,a5
     314:	fcf02623          	sw	a5,-52(zero) # ffffffcc <__ctr0_io_space_begin+0x1cc>
     318:	00008067          	ret

0000031c <neorv32_gpio_pin_get>:
     31c:	00100793          	li	a5,1
     320:	01f00713          	li	a4,31
     324:	00a797b3          	sll	a5,a5,a0
     328:	00a74863          	blt	a4,a0,338 <neorv32_gpio_pin_get+0x1c>
     32c:	fc002703          	lw	a4,-64(zero) # ffffffc0 <__ctr0_io_space_begin+0x1c0>
     330:	00f77533          	and	a0,a4,a5
     334:	00008067          	ret
     338:	fc402703          	lw	a4,-60(zero) # ffffffc4 <__ctr0_io_space_begin+0x1c4>
     33c:	ff5ff06f          	j	330 <neorv32_gpio_pin_get+0x14>

00000340 <neorv32_gpio_port_set>:
     340:	fc000793          	li	a5,-64
     344:	00a7a423          	sw	a0,8(a5)
     348:	00b7a623          	sw	a1,12(a5)
     34c:	00008067          	ret

00000350 <__neorv32_rte_core>:
     350:	fc010113          	addi	sp,sp,-64
     354:	02112e23          	sw	ra,60(sp)
     358:	02512c23          	sw	t0,56(sp)
     35c:	02612a23          	sw	t1,52(sp)
     360:	02712823          	sw	t2,48(sp)
     364:	02a12623          	sw	a0,44(sp)
     368:	02b12423          	sw	a1,40(sp)
     36c:	02c12223          	sw	a2,36(sp)
     370:	02d12023          	sw	a3,32(sp)
     374:	00e12e23          	sw	a4,28(sp)
     378:	00f12c23          	sw	a5,24(sp)
     37c:	01012a23          	sw	a6,20(sp)
     380:	01112823          	sw	a7,16(sp)
     384:	01c12623          	sw	t3,12(sp)
     388:	01d12423          	sw	t4,8(sp)
     38c:	01e12223          	sw	t5,4(sp)
     390:	01f12023          	sw	t6,0(sp)
     394:	34102773          	csrr	a4,mepc
     398:	34071073          	csrw	mscratch,a4
     39c:	342027f3          	csrr	a5,mcause
     3a0:	0807c863          	bltz	a5,430 <__neorv32_rte_core+0xe0>
     3a4:	00071683          	lh	a3,0(a4)
     3a8:	00300593          	li	a1,3
     3ac:	0036f693          	andi	a3,a3,3
     3b0:	00270613          	addi	a2,a4,2
     3b4:	00b69463          	bne	a3,a1,3bc <__neorv32_rte_core+0x6c>
     3b8:	00470613          	addi	a2,a4,4
     3bc:	34161073          	csrw	mepc,a2
     3c0:	00b00713          	li	a4,11
     3c4:	04f77a63          	bgeu	a4,a5,418 <__neorv32_rte_core+0xc8>
     3c8:	5bc00793          	li	a5,1468
     3cc:	000780e7          	jalr	a5
     3d0:	03c12083          	lw	ra,60(sp)
     3d4:	03812283          	lw	t0,56(sp)
     3d8:	03412303          	lw	t1,52(sp)
     3dc:	03012383          	lw	t2,48(sp)
     3e0:	02c12503          	lw	a0,44(sp)
     3e4:	02812583          	lw	a1,40(sp)
     3e8:	02412603          	lw	a2,36(sp)
     3ec:	02012683          	lw	a3,32(sp)
     3f0:	01c12703          	lw	a4,28(sp)
     3f4:	01812783          	lw	a5,24(sp)
     3f8:	01412803          	lw	a6,20(sp)
     3fc:	01012883          	lw	a7,16(sp)
     400:	00c12e03          	lw	t3,12(sp)
     404:	00812e83          	lw	t4,8(sp)
     408:	00412f03          	lw	t5,4(sp)
     40c:	00012f83          	lw	t6,0(sp)
     410:	04010113          	addi	sp,sp,64
     414:	30200073          	mret
     418:	0000f737          	lui	a4,0xf
     41c:	00279793          	slli	a5,a5,0x2
     420:	1bc70713          	addi	a4,a4,444 # f1bc <CSWTCH.1+0x10>
     424:	00e787b3          	add	a5,a5,a4
     428:	0007a783          	lw	a5,0(a5)
     42c:	00078067          	jr	a5
     430:	80000737          	lui	a4,0x80000
     434:	ffd74713          	xori	a4,a4,-3
     438:	00e787b3          	add	a5,a5,a4
     43c:	01c00713          	li	a4,28
     440:	f8f764e3          	bltu	a4,a5,3c8 <__neorv32_rte_core+0x78>
     444:	0000f737          	lui	a4,0xf
     448:	00279793          	slli	a5,a5,0x2
     44c:	1ec70713          	addi	a4,a4,492 # f1ec <CSWTCH.1+0x40>
     450:	00e787b3          	add	a5,a5,a4
     454:	0007a783          	lw	a5,0(a5)
     458:	00078067          	jr	a5
     45c:	1c81a783          	lw	a5,456(gp) # 800009c8 <__neorv32_rte_vector_lut>
     460:	f6dff06f          	j	3cc <__neorv32_rte_core+0x7c>
     464:	1cc1a783          	lw	a5,460(gp) # 800009cc <__neorv32_rte_vector_lut+0x4>
     468:	f65ff06f          	j	3cc <__neorv32_rte_core+0x7c>
     46c:	1d01a783          	lw	a5,464(gp) # 800009d0 <__neorv32_rte_vector_lut+0x8>
     470:	f5dff06f          	j	3cc <__neorv32_rte_core+0x7c>
     474:	1d41a783          	lw	a5,468(gp) # 800009d4 <__neorv32_rte_vector_lut+0xc>
     478:	f55ff06f          	j	3cc <__neorv32_rte_core+0x7c>
     47c:	1d81a783          	lw	a5,472(gp) # 800009d8 <__neorv32_rte_vector_lut+0x10>
     480:	f4dff06f          	j	3cc <__neorv32_rte_core+0x7c>
     484:	1dc1a783          	lw	a5,476(gp) # 800009dc <__neorv32_rte_vector_lut+0x14>
     488:	f45ff06f          	j	3cc <__neorv32_rte_core+0x7c>
     48c:	1e01a783          	lw	a5,480(gp) # 800009e0 <__neorv32_rte_vector_lut+0x18>
     490:	f3dff06f          	j	3cc <__neorv32_rte_core+0x7c>
     494:	1e41a783          	lw	a5,484(gp) # 800009e4 <__neorv32_rte_vector_lut+0x1c>
     498:	f35ff06f          	j	3cc <__neorv32_rte_core+0x7c>
     49c:	1e81a783          	lw	a5,488(gp) # 800009e8 <__neorv32_rte_vector_lut+0x20>
     4a0:	f2dff06f          	j	3cc <__neorv32_rte_core+0x7c>
     4a4:	1ec1a783          	lw	a5,492(gp) # 800009ec <__neorv32_rte_vector_lut+0x24>
     4a8:	f25ff06f          	j	3cc <__neorv32_rte_core+0x7c>
     4ac:	1f01a783          	lw	a5,496(gp) # 800009f0 <__neorv32_rte_vector_lut+0x28>
     4b0:	f1dff06f          	j	3cc <__neorv32_rte_core+0x7c>
     4b4:	1f41a783          	lw	a5,500(gp) # 800009f4 <__neorv32_rte_vector_lut+0x2c>
     4b8:	f15ff06f          	j	3cc <__neorv32_rte_core+0x7c>
     4bc:	1f81a783          	lw	a5,504(gp) # 800009f8 <__neorv32_rte_vector_lut+0x30>
     4c0:	f0dff06f          	j	3cc <__neorv32_rte_core+0x7c>
     4c4:	1fc1a783          	lw	a5,508(gp) # 800009fc <__neorv32_rte_vector_lut+0x34>
     4c8:	f05ff06f          	j	3cc <__neorv32_rte_core+0x7c>
     4cc:	2001a783          	lw	a5,512(gp) # 80000a00 <__neorv32_rte_vector_lut+0x38>
     4d0:	efdff06f          	j	3cc <__neorv32_rte_core+0x7c>
     4d4:	2041a783          	lw	a5,516(gp) # 80000a04 <__neorv32_rte_vector_lut+0x3c>
     4d8:	ef5ff06f          	j	3cc <__neorv32_rte_core+0x7c>
     4dc:	2081a783          	lw	a5,520(gp) # 80000a08 <__neorv32_rte_vector_lut+0x40>
     4e0:	eedff06f          	j	3cc <__neorv32_rte_core+0x7c>
     4e4:	20c1a783          	lw	a5,524(gp) # 80000a0c <__neorv32_rte_vector_lut+0x44>
     4e8:	ee5ff06f          	j	3cc <__neorv32_rte_core+0x7c>
     4ec:	2101a783          	lw	a5,528(gp) # 80000a10 <__neorv32_rte_vector_lut+0x48>
     4f0:	eddff06f          	j	3cc <__neorv32_rte_core+0x7c>
     4f4:	2141a783          	lw	a5,532(gp) # 80000a14 <__neorv32_rte_vector_lut+0x4c>
     4f8:	ed5ff06f          	j	3cc <__neorv32_rte_core+0x7c>
     4fc:	2181a783          	lw	a5,536(gp) # 80000a18 <__neorv32_rte_vector_lut+0x50>
     500:	ecdff06f          	j	3cc <__neorv32_rte_core+0x7c>
     504:	21c1a783          	lw	a5,540(gp) # 80000a1c <__neorv32_rte_vector_lut+0x54>
     508:	ec5ff06f          	j	3cc <__neorv32_rte_core+0x7c>
     50c:	2201a783          	lw	a5,544(gp) # 80000a20 <__neorv32_rte_vector_lut+0x58>
     510:	ebdff06f          	j	3cc <__neorv32_rte_core+0x7c>
     514:	2241a783          	lw	a5,548(gp) # 80000a24 <__neorv32_rte_vector_lut+0x5c>
     518:	eb5ff06f          	j	3cc <__neorv32_rte_core+0x7c>
     51c:	2281a783          	lw	a5,552(gp) # 80000a28 <__neorv32_rte_vector_lut+0x60>
     520:	eadff06f          	j	3cc <__neorv32_rte_core+0x7c>
     524:	22c1a783          	lw	a5,556(gp) # 80000a2c <__neorv32_rte_vector_lut+0x64>
     528:	ea5ff06f          	j	3cc <__neorv32_rte_core+0x7c>
     52c:	2301a783          	lw	a5,560(gp) # 80000a30 <__neorv32_rte_vector_lut+0x68>
     530:	e9dff06f          	j	3cc <__neorv32_rte_core+0x7c>
     534:	2341a783          	lw	a5,564(gp) # 80000a34 <__neorv32_rte_vector_lut+0x6c>
     538:	e95ff06f          	j	3cc <__neorv32_rte_core+0x7c>
     53c:	2381a783          	lw	a5,568(gp) # 80000a38 <__neorv32_rte_vector_lut+0x70>
     540:	e8dff06f          	j	3cc <__neorv32_rte_core+0x7c>
     544:	0000                	.2byte	0x0
     546:	0000                	.2byte	0x0
     548:	0000                	.2byte	0x0
     54a:	0000                	.2byte	0x0

0000054c <__neorv32_rte_print_hex_word>:
     54c:	fe010113          	addi	sp,sp,-32
     550:	01212823          	sw	s2,16(sp)
     554:	00050913          	mv	s2,a0
     558:	0000f537          	lui	a0,0xf
     55c:	00912a23          	sw	s1,20(sp)
     560:	26050513          	addi	a0,a0,608 # f260 <CSWTCH.1+0xb4>
     564:	0000f4b7          	lui	s1,0xf
     568:	00812c23          	sw	s0,24(sp)
     56c:	01312623          	sw	s3,12(sp)
     570:	00112e23          	sw	ra,28(sp)
     574:	01c00413          	li	s0,28
     578:	370000ef          	jal	ra,8e8 <neorv32_uart0_print>
     57c:	45448493          	addi	s1,s1,1108 # f454 <hex_symbols.0>
     580:	ffc00993          	li	s3,-4
     584:	008957b3          	srl	a5,s2,s0
     588:	00f7f793          	andi	a5,a5,15
     58c:	00f487b3          	add	a5,s1,a5
     590:	0007c503          	lbu	a0,0(a5)
     594:	ffc40413          	addi	s0,s0,-4
     598:	338000ef          	jal	ra,8d0 <neorv32_uart0_putc>
     59c:	ff3414e3          	bne	s0,s3,584 <__neorv32_rte_print_hex_word+0x38>
     5a0:	01c12083          	lw	ra,28(sp)
     5a4:	01812403          	lw	s0,24(sp)
     5a8:	01412483          	lw	s1,20(sp)
     5ac:	01012903          	lw	s2,16(sp)
     5b0:	00c12983          	lw	s3,12(sp)
     5b4:	02010113          	addi	sp,sp,32
     5b8:	00008067          	ret

000005bc <__neorv32_rte_debug_exc_handler>:
     5bc:	ff010113          	addi	sp,sp,-16
     5c0:	00112623          	sw	ra,12(sp)
     5c4:	00812423          	sw	s0,8(sp)
     5c8:	00912223          	sw	s1,4(sp)
     5cc:	248000ef          	jal	ra,814 <neorv32_uart0_available>
     5d0:	1a050e63          	beqz	a0,78c <__neorv32_rte_debug_exc_handler+0x1d0>
     5d4:	0000f537          	lui	a0,0xf
     5d8:	26450513          	addi	a0,a0,612 # f264 <CSWTCH.1+0xb8>
     5dc:	30c000ef          	jal	ra,8e8 <neorv32_uart0_print>
     5e0:	34202473          	csrr	s0,mcause
     5e4:	00900713          	li	a4,9
     5e8:	00f47793          	andi	a5,s0,15
     5ec:	03078493          	addi	s1,a5,48
     5f0:	00f77463          	bgeu	a4,a5,5f8 <__neorv32_rte_debug_exc_handler+0x3c>
     5f4:	05778493          	addi	s1,a5,87
     5f8:	00b00793          	li	a5,11
     5fc:	0087ee63          	bltu	a5,s0,618 <__neorv32_rte_debug_exc_handler+0x5c>
     600:	0000f737          	lui	a4,0xf
     604:	00241793          	slli	a5,s0,0x2
     608:	42470713          	addi	a4,a4,1060 # f424 <CSWTCH.1+0x278>
     60c:	00e787b3          	add	a5,a5,a4
     610:	0007a783          	lw	a5,0(a5)
     614:	00078067          	jr	a5
     618:	800007b7          	lui	a5,0x80000
     61c:	00b78713          	addi	a4,a5,11 # 8000000b <__ctr0_io_space_begin+0x8000020b>
     620:	14e40463          	beq	s0,a4,768 <__neorv32_rte_debug_exc_handler+0x1ac>
     624:	02876663          	bltu	a4,s0,650 <__neorv32_rte_debug_exc_handler+0x94>
     628:	00378713          	addi	a4,a5,3
     62c:	12e40263          	beq	s0,a4,750 <__neorv32_rte_debug_exc_handler+0x194>
     630:	00778793          	addi	a5,a5,7
     634:	12f40463          	beq	s0,a5,75c <__neorv32_rte_debug_exc_handler+0x1a0>
     638:	0000f537          	lui	a0,0xf
     63c:	3c450513          	addi	a0,a0,964 # f3c4 <CSWTCH.1+0x218>
     640:	2a8000ef          	jal	ra,8e8 <neorv32_uart0_print>
     644:	00040513          	mv	a0,s0
     648:	f05ff0ef          	jal	ra,54c <__neorv32_rte_print_hex_word>
     64c:	0280006f          	j	674 <__neorv32_rte_debug_exc_handler+0xb8>
     650:	ff07c793          	xori	a5,a5,-16
     654:	00f407b3          	add	a5,s0,a5
     658:	00f00713          	li	a4,15
     65c:	fcf76ee3          	bltu	a4,a5,638 <__neorv32_rte_debug_exc_handler+0x7c>
     660:	0000f537          	lui	a0,0xf
     664:	3b450513          	addi	a0,a0,948 # f3b4 <CSWTCH.1+0x208>
     668:	280000ef          	jal	ra,8e8 <neorv32_uart0_print>
     66c:	00048513          	mv	a0,s1
     670:	260000ef          	jal	ra,8d0 <neorv32_uart0_putc>
     674:	0000f537          	lui	a0,0xf
     678:	40850513          	addi	a0,a0,1032 # f408 <CSWTCH.1+0x25c>
     67c:	26c000ef          	jal	ra,8e8 <neorv32_uart0_print>
     680:	34002573          	csrr	a0,mscratch
     684:	ec9ff0ef          	jal	ra,54c <__neorv32_rte_print_hex_word>
     688:	0000f537          	lui	a0,0xf
     68c:	41050513          	addi	a0,a0,1040 # f410 <CSWTCH.1+0x264>
     690:	258000ef          	jal	ra,8e8 <neorv32_uart0_print>
     694:	34302573          	csrr	a0,mtval
     698:	eb5ff0ef          	jal	ra,54c <__neorv32_rte_print_hex_word>
     69c:	00812403          	lw	s0,8(sp)
     6a0:	00c12083          	lw	ra,12(sp)
     6a4:	00412483          	lw	s1,4(sp)
     6a8:	0000f537          	lui	a0,0xf
     6ac:	41c50513          	addi	a0,a0,1052 # f41c <CSWTCH.1+0x270>
     6b0:	01010113          	addi	sp,sp,16
     6b4:	2340006f          	j	8e8 <neorv32_uart0_print>
     6b8:	0000f537          	lui	a0,0xf
     6bc:	26c50513          	addi	a0,a0,620 # f26c <CSWTCH.1+0xc0>
     6c0:	228000ef          	jal	ra,8e8 <neorv32_uart0_print>
     6c4:	fb1ff06f          	j	674 <__neorv32_rte_debug_exc_handler+0xb8>
     6c8:	0000f537          	lui	a0,0xf
     6cc:	28c50513          	addi	a0,a0,652 # f28c <CSWTCH.1+0xe0>
     6d0:	218000ef          	jal	ra,8e8 <neorv32_uart0_print>
     6d4:	f7c02783          	lw	a5,-132(zero) # ffffff7c <__ctr0_io_space_begin+0x17c>
     6d8:	0a07d463          	bgez	a5,780 <__neorv32_rte_debug_exc_handler+0x1c4>
     6dc:	0017f793          	andi	a5,a5,1
     6e0:	08078a63          	beqz	a5,774 <__neorv32_rte_debug_exc_handler+0x1b8>
     6e4:	0000f537          	lui	a0,0xf
     6e8:	3dc50513          	addi	a0,a0,988 # f3dc <CSWTCH.1+0x230>
     6ec:	fd5ff06f          	j	6c0 <__neorv32_rte_debug_exc_handler+0x104>
     6f0:	0000f537          	lui	a0,0xf
     6f4:	2a850513          	addi	a0,a0,680 # f2a8 <CSWTCH.1+0xfc>
     6f8:	fc9ff06f          	j	6c0 <__neorv32_rte_debug_exc_handler+0x104>
     6fc:	0000f537          	lui	a0,0xf
     700:	2bc50513          	addi	a0,a0,700 # f2bc <CSWTCH.1+0x110>
     704:	fbdff06f          	j	6c0 <__neorv32_rte_debug_exc_handler+0x104>
     708:	0000f537          	lui	a0,0xf
     70c:	2c850513          	addi	a0,a0,712 # f2c8 <CSWTCH.1+0x11c>
     710:	fb1ff06f          	j	6c0 <__neorv32_rte_debug_exc_handler+0x104>
     714:	0000f537          	lui	a0,0xf
     718:	2e050513          	addi	a0,a0,736 # f2e0 <CSWTCH.1+0x134>
     71c:	fb5ff06f          	j	6d0 <__neorv32_rte_debug_exc_handler+0x114>
     720:	0000f537          	lui	a0,0xf
     724:	2f450513          	addi	a0,a0,756 # f2f4 <CSWTCH.1+0x148>
     728:	f99ff06f          	j	6c0 <__neorv32_rte_debug_exc_handler+0x104>
     72c:	0000f537          	lui	a0,0xf
     730:	31050513          	addi	a0,a0,784 # f310 <CSWTCH.1+0x164>
     734:	f9dff06f          	j	6d0 <__neorv32_rte_debug_exc_handler+0x114>
     738:	0000f537          	lui	a0,0xf
     73c:	32450513          	addi	a0,a0,804 # f324 <CSWTCH.1+0x178>
     740:	f81ff06f          	j	6c0 <__neorv32_rte_debug_exc_handler+0x104>
     744:	0000f537          	lui	a0,0xf
     748:	34450513          	addi	a0,a0,836 # f344 <CSWTCH.1+0x198>
     74c:	f75ff06f          	j	6c0 <__neorv32_rte_debug_exc_handler+0x104>
     750:	0000f537          	lui	a0,0xf
     754:	36450513          	addi	a0,a0,868 # f364 <CSWTCH.1+0x1b8>
     758:	f69ff06f          	j	6c0 <__neorv32_rte_debug_exc_handler+0x104>
     75c:	0000f537          	lui	a0,0xf
     760:	38050513          	addi	a0,a0,896 # f380 <CSWTCH.1+0x1d4>
     764:	f5dff06f          	j	6c0 <__neorv32_rte_debug_exc_handler+0x104>
     768:	0000f537          	lui	a0,0xf
     76c:	39850513          	addi	a0,a0,920 # f398 <CSWTCH.1+0x1ec>
     770:	f51ff06f          	j	6c0 <__neorv32_rte_debug_exc_handler+0x104>
     774:	0000f537          	lui	a0,0xf
     778:	3ec50513          	addi	a0,a0,1004 # f3ec <CSWTCH.1+0x240>
     77c:	f45ff06f          	j	6c0 <__neorv32_rte_debug_exc_handler+0x104>
     780:	0000f537          	lui	a0,0xf
     784:	3fc50513          	addi	a0,a0,1020 # f3fc <CSWTCH.1+0x250>
     788:	f39ff06f          	j	6c0 <__neorv32_rte_debug_exc_handler+0x104>
     78c:	00c12083          	lw	ra,12(sp)
     790:	00812403          	lw	s0,8(sp)
     794:	00412483          	lw	s1,4(sp)
     798:	01010113          	addi	sp,sp,16
     79c:	00008067          	ret

000007a0 <neorv32_rte_exception_uninstall>:
     7a0:	01f00793          	li	a5,31
     7a4:	02a7e063          	bltu	a5,a0,7c4 <neorv32_rte_exception_uninstall+0x24>
     7a8:	00251513          	slli	a0,a0,0x2
     7ac:	1c818793          	addi	a5,gp,456 # 800009c8 <__neorv32_rte_vector_lut>
     7b0:	00a787b3          	add	a5,a5,a0
     7b4:	5bc00713          	li	a4,1468
     7b8:	00e7a023          	sw	a4,0(a5)
     7bc:	00000513          	li	a0,0
     7c0:	00008067          	ret
     7c4:	00100513          	li	a0,1
     7c8:	00008067          	ret

000007cc <neorv32_rte_setup>:
     7cc:	ff010113          	addi	sp,sp,-16
     7d0:	00112623          	sw	ra,12(sp)
     7d4:	00812423          	sw	s0,8(sp)
     7d8:	00912223          	sw	s1,4(sp)
     7dc:	35000793          	li	a5,848
     7e0:	30579073          	csrw	mtvec,a5
     7e4:	00000413          	li	s0,0
     7e8:	01d00493          	li	s1,29
     7ec:	00040513          	mv	a0,s0
     7f0:	00140413          	addi	s0,s0,1
     7f4:	0ff47413          	zext.b	s0,s0
     7f8:	fa9ff0ef          	jal	ra,7a0 <neorv32_rte_exception_uninstall>
     7fc:	fe9418e3          	bne	s0,s1,7ec <neorv32_rte_setup+0x20>
     800:	00c12083          	lw	ra,12(sp)
     804:	00812403          	lw	s0,8(sp)
     808:	00412483          	lw	s1,4(sp)
     80c:	01010113          	addi	sp,sp,16
     810:	00008067          	ret

00000814 <neorv32_uart0_available>:
     814:	fe802503          	lw	a0,-24(zero) # ffffffe8 <__ctr0_io_space_begin+0x1e8>
     818:	01255513          	srli	a0,a0,0x12
     81c:	00157513          	andi	a0,a0,1
     820:	00008067          	ret

00000824 <neorv32_uart0_setup>:
     824:	ff010113          	addi	sp,sp,-16
     828:	00812423          	sw	s0,8(sp)
     82c:	00912223          	sw	s1,4(sp)
     830:	00112623          	sw	ra,12(sp)
     834:	fa002023          	sw	zero,-96(zero) # ffffffa0 <__ctr0_io_space_begin+0x1a0>
     838:	fe002783          	lw	a5,-32(zero) # ffffffe0 <__ctr0_io_space_begin+0x1e0>
     83c:	00058413          	mv	s0,a1
     840:	00151593          	slli	a1,a0,0x1
     844:	00078513          	mv	a0,a5
     848:	00060493          	mv	s1,a2
     84c:	120000ef          	jal	ra,96c <__hidden___udivsi3>
     850:	01051513          	slli	a0,a0,0x10
     854:	000017b7          	lui	a5,0x1
     858:	01055513          	srli	a0,a0,0x10
     85c:	00000713          	li	a4,0
     860:	ffe78793          	addi	a5,a5,-2 # ffe <_svfprintf_r+0x3ca>
     864:	04a7e463          	bltu	a5,a0,8ac <neorv32_uart0_setup+0x88>
     868:	0034f493          	andi	s1,s1,3
     86c:	01449493          	slli	s1,s1,0x14
     870:	00347413          	andi	s0,s0,3
     874:	fff50793          	addi	a5,a0,-1
     878:	0097e7b3          	or	a5,a5,s1
     87c:	01641413          	slli	s0,s0,0x16
     880:	0087e7b3          	or	a5,a5,s0
     884:	01871713          	slli	a4,a4,0x18
     888:	00c12083          	lw	ra,12(sp)
     88c:	00812403          	lw	s0,8(sp)
     890:	00e7e7b3          	or	a5,a5,a4
     894:	10000737          	lui	a4,0x10000
     898:	00e7e7b3          	or	a5,a5,a4
     89c:	faf02023          	sw	a5,-96(zero) # ffffffa0 <__ctr0_io_space_begin+0x1a0>
     8a0:	00412483          	lw	s1,4(sp)
     8a4:	01010113          	addi	sp,sp,16
     8a8:	00008067          	ret
     8ac:	ffe70693          	addi	a3,a4,-2 # ffffffe <__crt0_copy_data_src_begin+0xfff027e>
     8b0:	0fd6f693          	andi	a3,a3,253
     8b4:	00069a63          	bnez	a3,8c8 <neorv32_uart0_setup+0xa4>
     8b8:	00355513          	srli	a0,a0,0x3
     8bc:	00170713          	addi	a4,a4,1
     8c0:	0ff77713          	zext.b	a4,a4
     8c4:	fa1ff06f          	j	864 <neorv32_uart0_setup+0x40>
     8c8:	00155513          	srli	a0,a0,0x1
     8cc:	ff1ff06f          	j	8bc <neorv32_uart0_setup+0x98>

000008d0 <neorv32_uart0_putc>:
     8d0:	00040737          	lui	a4,0x40
     8d4:	fa002783          	lw	a5,-96(zero) # ffffffa0 <__ctr0_io_space_begin+0x1a0>
     8d8:	00e7f7b3          	and	a5,a5,a4
     8dc:	fe079ce3          	bnez	a5,8d4 <neorv32_uart0_putc+0x4>
     8e0:	faa02223          	sw	a0,-92(zero) # ffffffa4 <__ctr0_io_space_begin+0x1a4>
     8e4:	00008067          	ret

000008e8 <neorv32_uart0_print>:
     8e8:	ff010113          	addi	sp,sp,-16
     8ec:	00812423          	sw	s0,8(sp)
     8f0:	01212023          	sw	s2,0(sp)
     8f4:	00112623          	sw	ra,12(sp)
     8f8:	00912223          	sw	s1,4(sp)
     8fc:	00050413          	mv	s0,a0
     900:	00a00913          	li	s2,10
     904:	00044483          	lbu	s1,0(s0)
     908:	00140413          	addi	s0,s0,1
     90c:	00049e63          	bnez	s1,928 <neorv32_uart0_print+0x40>
     910:	00c12083          	lw	ra,12(sp)
     914:	00812403          	lw	s0,8(sp)
     918:	00412483          	lw	s1,4(sp)
     91c:	00012903          	lw	s2,0(sp)
     920:	01010113          	addi	sp,sp,16
     924:	00008067          	ret
     928:	01249663          	bne	s1,s2,934 <neorv32_uart0_print+0x4c>
     92c:	00d00513          	li	a0,13
     930:	fa1ff0ef          	jal	ra,8d0 <neorv32_uart0_putc>
     934:	00048513          	mv	a0,s1
     938:	f99ff0ef          	jal	ra,8d0 <neorv32_uart0_putc>
     93c:	fc9ff06f          	j	904 <neorv32_uart0_print+0x1c>

00000940 <__mulsi3>:
     940:	00050613          	mv	a2,a0
     944:	00000513          	li	a0,0
     948:	0015f693          	andi	a3,a1,1
     94c:	00068463          	beqz	a3,954 <__mulsi3+0x14>
     950:	00c50533          	add	a0,a0,a2
     954:	0015d593          	srli	a1,a1,0x1
     958:	00161613          	slli	a2,a2,0x1
     95c:	fe0596e3          	bnez	a1,948 <__mulsi3+0x8>
     960:	00008067          	ret

00000964 <__divsi3>:
     964:	06054063          	bltz	a0,9c4 <__umodsi3+0x10>
     968:	0605c663          	bltz	a1,9d4 <__umodsi3+0x20>

0000096c <__hidden___udivsi3>:
     96c:	00058613          	mv	a2,a1
     970:	00050593          	mv	a1,a0
     974:	fff00513          	li	a0,-1
     978:	02060c63          	beqz	a2,9b0 <__hidden___udivsi3+0x44>
     97c:	00100693          	li	a3,1
     980:	00b67a63          	bgeu	a2,a1,994 <__hidden___udivsi3+0x28>
     984:	00c05863          	blez	a2,994 <__hidden___udivsi3+0x28>
     988:	00161613          	slli	a2,a2,0x1
     98c:	00169693          	slli	a3,a3,0x1
     990:	feb66ae3          	bltu	a2,a1,984 <__hidden___udivsi3+0x18>
     994:	00000513          	li	a0,0
     998:	00c5e663          	bltu	a1,a2,9a4 <__hidden___udivsi3+0x38>
     99c:	40c585b3          	sub	a1,a1,a2
     9a0:	00d56533          	or	a0,a0,a3
     9a4:	0016d693          	srli	a3,a3,0x1
     9a8:	00165613          	srli	a2,a2,0x1
     9ac:	fe0696e3          	bnez	a3,998 <__hidden___udivsi3+0x2c>
     9b0:	00008067          	ret

000009b4 <__umodsi3>:
     9b4:	00008293          	mv	t0,ra
     9b8:	fb5ff0ef          	jal	ra,96c <__hidden___udivsi3>
     9bc:	00058513          	mv	a0,a1
     9c0:	00028067          	jr	t0
     9c4:	40a00533          	neg	a0,a0
     9c8:	00b04863          	bgtz	a1,9d8 <__umodsi3+0x24>
     9cc:	40b005b3          	neg	a1,a1
     9d0:	f9dff06f          	j	96c <__hidden___udivsi3>
     9d4:	40b005b3          	neg	a1,a1
     9d8:	00008293          	mv	t0,ra
     9dc:	f91ff0ef          	jal	ra,96c <__hidden___udivsi3>
     9e0:	40a00533          	neg	a0,a0
     9e4:	00028067          	jr	t0

000009e8 <__modsi3>:
     9e8:	00008293          	mv	t0,ra
     9ec:	0005ca63          	bltz	a1,a00 <__modsi3+0x18>
     9f0:	00054c63          	bltz	a0,a08 <__modsi3+0x20>
     9f4:	f79ff0ef          	jal	ra,96c <__hidden___udivsi3>
     9f8:	00058513          	mv	a0,a1
     9fc:	00028067          	jr	t0
     a00:	40b005b3          	neg	a1,a1
     a04:	fe0558e3          	bgez	a0,9f4 <__modsi3+0xc>
     a08:	40a00533          	neg	a0,a0
     a0c:	f61ff0ef          	jal	ra,96c <__hidden___udivsi3>
     a10:	40b00533          	neg	a0,a1
     a14:	00028067          	jr	t0

00000a18 <memcpy>:
     a18:	00b547b3          	xor	a5,a0,a1
     a1c:	0037f793          	andi	a5,a5,3
     a20:	00c508b3          	add	a7,a0,a2
     a24:	06079463          	bnez	a5,a8c <memcpy+0x74>
     a28:	00300793          	li	a5,3
     a2c:	06c7f063          	bgeu	a5,a2,a8c <memcpy+0x74>
     a30:	00357793          	andi	a5,a0,3
     a34:	00050713          	mv	a4,a0
     a38:	06079a63          	bnez	a5,aac <memcpy+0x94>
     a3c:	ffc8f613          	andi	a2,a7,-4
     a40:	40e606b3          	sub	a3,a2,a4
     a44:	02000793          	li	a5,32
     a48:	08d7ce63          	blt	a5,a3,ae4 <memcpy+0xcc>
     a4c:	00058693          	mv	a3,a1
     a50:	00070793          	mv	a5,a4
     a54:	02c77863          	bgeu	a4,a2,a84 <memcpy+0x6c>
     a58:	0006a803          	lw	a6,0(a3)
     a5c:	00478793          	addi	a5,a5,4
     a60:	00468693          	addi	a3,a3,4
     a64:	ff07ae23          	sw	a6,-4(a5)
     a68:	fec7e8e3          	bltu	a5,a2,a58 <memcpy+0x40>
     a6c:	fff60793          	addi	a5,a2,-1
     a70:	40e787b3          	sub	a5,a5,a4
     a74:	ffc7f793          	andi	a5,a5,-4
     a78:	00478793          	addi	a5,a5,4
     a7c:	00f70733          	add	a4,a4,a5
     a80:	00f585b3          	add	a1,a1,a5
     a84:	01176863          	bltu	a4,a7,a94 <memcpy+0x7c>
     a88:	00008067          	ret
     a8c:	00050713          	mv	a4,a0
     a90:	05157863          	bgeu	a0,a7,ae0 <memcpy+0xc8>
     a94:	0005c783          	lbu	a5,0(a1)
     a98:	00170713          	addi	a4,a4,1 # 40001 <__crt0_copy_data_src_begin+0x30281>
     a9c:	00158593          	addi	a1,a1,1
     aa0:	fef70fa3          	sb	a5,-1(a4)
     aa4:	fee898e3          	bne	a7,a4,a94 <memcpy+0x7c>
     aa8:	00008067          	ret
     aac:	0005c683          	lbu	a3,0(a1)
     ab0:	00170713          	addi	a4,a4,1
     ab4:	00377793          	andi	a5,a4,3
     ab8:	fed70fa3          	sb	a3,-1(a4)
     abc:	00158593          	addi	a1,a1,1
     ac0:	f6078ee3          	beqz	a5,a3c <memcpy+0x24>
     ac4:	0005c683          	lbu	a3,0(a1)
     ac8:	00170713          	addi	a4,a4,1
     acc:	00377793          	andi	a5,a4,3
     ad0:	fed70fa3          	sb	a3,-1(a4)
     ad4:	00158593          	addi	a1,a1,1
     ad8:	fc079ae3          	bnez	a5,aac <memcpy+0x94>
     adc:	f61ff06f          	j	a3c <memcpy+0x24>
     ae0:	00008067          	ret
     ae4:	ff010113          	addi	sp,sp,-16
     ae8:	00812623          	sw	s0,12(sp)
     aec:	02000413          	li	s0,32
     af0:	0005a383          	lw	t2,0(a1)
     af4:	0045a283          	lw	t0,4(a1)
     af8:	0085af83          	lw	t6,8(a1)
     afc:	00c5af03          	lw	t5,12(a1)
     b00:	0105ae83          	lw	t4,16(a1)
     b04:	0145ae03          	lw	t3,20(a1)
     b08:	0185a303          	lw	t1,24(a1)
     b0c:	01c5a803          	lw	a6,28(a1)
     b10:	0205a683          	lw	a3,32(a1)
     b14:	02470713          	addi	a4,a4,36
     b18:	40e607b3          	sub	a5,a2,a4
     b1c:	fc772e23          	sw	t2,-36(a4)
     b20:	fe572023          	sw	t0,-32(a4)
     b24:	fff72223          	sw	t6,-28(a4)
     b28:	ffe72423          	sw	t5,-24(a4)
     b2c:	ffd72623          	sw	t4,-20(a4)
     b30:	ffc72823          	sw	t3,-16(a4)
     b34:	fe672a23          	sw	t1,-12(a4)
     b38:	ff072c23          	sw	a6,-8(a4)
     b3c:	fed72e23          	sw	a3,-4(a4)
     b40:	02458593          	addi	a1,a1,36
     b44:	faf446e3          	blt	s0,a5,af0 <memcpy+0xd8>
     b48:	00058693          	mv	a3,a1
     b4c:	00070793          	mv	a5,a4
     b50:	02c77863          	bgeu	a4,a2,b80 <memcpy+0x168>
     b54:	0006a803          	lw	a6,0(a3)
     b58:	00478793          	addi	a5,a5,4
     b5c:	00468693          	addi	a3,a3,4
     b60:	ff07ae23          	sw	a6,-4(a5)
     b64:	fec7e8e3          	bltu	a5,a2,b54 <memcpy+0x13c>
     b68:	fff60793          	addi	a5,a2,-1
     b6c:	40e787b3          	sub	a5,a5,a4
     b70:	ffc7f793          	andi	a5,a5,-4
     b74:	00478793          	addi	a5,a5,4
     b78:	00f70733          	add	a4,a4,a5
     b7c:	00f585b3          	add	a1,a1,a5
     b80:	01176863          	bltu	a4,a7,b90 <memcpy+0x178>
     b84:	00c12403          	lw	s0,12(sp)
     b88:	01010113          	addi	sp,sp,16
     b8c:	00008067          	ret
     b90:	0005c783          	lbu	a5,0(a1)
     b94:	00170713          	addi	a4,a4,1
     b98:	00158593          	addi	a1,a1,1
     b9c:	fef70fa3          	sb	a5,-1(a4)
     ba0:	fee882e3          	beq	a7,a4,b84 <memcpy+0x16c>
     ba4:	0005c783          	lbu	a5,0(a1)
     ba8:	00170713          	addi	a4,a4,1
     bac:	00158593          	addi	a1,a1,1
     bb0:	fef70fa3          	sb	a5,-1(a4)
     bb4:	fce89ee3          	bne	a7,a4,b90 <memcpy+0x178>
     bb8:	fcdff06f          	j	b84 <memcpy+0x16c>

00000bbc <sprintf>:
     bbc:	00050e13          	mv	t3,a0
     bc0:	f6010113          	addi	sp,sp,-160
     bc4:	1a81a503          	lw	a0,424(gp) # 800009a8 <_impure_ptr>
     bc8:	08810e93          	addi	t4,sp,136
     bcc:	08f12a23          	sw	a5,148(sp)
     bd0:	80000337          	lui	t1,0x80000
     bd4:	ffff07b7          	lui	a5,0xffff0
     bd8:	fff34313          	not	t1,t1
     bdc:	08c12423          	sw	a2,136(sp)
     be0:	08d12623          	sw	a3,140(sp)
     be4:	20878793          	addi	a5,a5,520 # ffff0208 <__ctr0_io_space_begin+0xffff0408>
     be8:	00058613          	mv	a2,a1
     bec:	000e8693          	mv	a3,t4
     bf0:	00810593          	addi	a1,sp,8
     bf4:	06112e23          	sw	ra,124(sp)
     bf8:	00f12a23          	sw	a5,20(sp)
     bfc:	08e12823          	sw	a4,144(sp)
     c00:	09012c23          	sw	a6,152(sp)
     c04:	09112e23          	sw	a7,156(sp)
     c08:	01c12423          	sw	t3,8(sp)
     c0c:	01c12c23          	sw	t3,24(sp)
     c10:	00612823          	sw	t1,16(sp)
     c14:	00612e23          	sw	t1,28(sp)
     c18:	01d12223          	sw	t4,4(sp)
     c1c:	018000ef          	jal	ra,c34 <_svfprintf_r>
     c20:	00812783          	lw	a5,8(sp)
     c24:	00078023          	sb	zero,0(a5)
     c28:	07c12083          	lw	ra,124(sp)
     c2c:	0a010113          	addi	sp,sp,160
     c30:	00008067          	ret

00000c34 <_svfprintf_r>:
     c34:	e1010113          	addi	sp,sp,-496
     c38:	1e112623          	sw	ra,492(sp)
     c3c:	1e812423          	sw	s0,488(sp)
     c40:	1f212023          	sw	s2,480(sp)
     c44:	00058413          	mv	s0,a1
     c48:	00b12423          	sw	a1,8(sp)
     c4c:	00060913          	mv	s2,a2
     c50:	00d12c23          	sw	a3,24(sp)
     c54:	1e912223          	sw	s1,484(sp)
     c58:	1d312e23          	sw	s3,476(sp)
     c5c:	1d412c23          	sw	s4,472(sp)
     c60:	1d512a23          	sw	s5,468(sp)
     c64:	1d612823          	sw	s6,464(sp)
     c68:	1d712623          	sw	s7,460(sp)
     c6c:	1d812423          	sw	s8,456(sp)
     c70:	1d912223          	sw	s9,452(sp)
     c74:	1da12023          	sw	s10,448(sp)
     c78:	1bb12e23          	sw	s11,444(sp)
     c7c:	02a12823          	sw	a0,48(sp)
     c80:	125050ef          	jal	ra,65a4 <_localeconv_r>
     c84:	00052783          	lw	a5,0(a0)
     c88:	00078513          	mv	a0,a5
     c8c:	02f12c23          	sw	a5,56(sp)
     c90:	3dc060ef          	jal	ra,706c <strlen>
     c94:	00c45783          	lhu	a5,12(s0)
     c98:	0e012823          	sw	zero,240(sp)
     c9c:	0e012a23          	sw	zero,244(sp)
     ca0:	0e012c23          	sw	zero,248(sp)
     ca4:	0e012e23          	sw	zero,252(sp)
     ca8:	0807f793          	andi	a5,a5,128
     cac:	02a12a23          	sw	a0,52(sp)
     cb0:	00078863          	beqz	a5,cc0 <_svfprintf_r+0x8c>
     cb4:	01042783          	lw	a5,16(s0)
     cb8:	00079463          	bnez	a5,cc0 <_svfprintf_r+0x8c>
     cbc:	3e00106f          	j	209c <_svfprintf_r+0x1468>
     cc0:	0000f7b7          	lui	a5,0xf
     cc4:	4a878793          	addi	a5,a5,1192 # f4a8 <hex_symbols.0+0x54>
     cc8:	00090c93          	mv	s9,s2
     ccc:	00f12e23          	sw	a5,28(sp)
     cd0:	000cc703          	lbu	a4,0(s9)
     cd4:	0000f7b7          	lui	a5,0xf
     cd8:	10c10b13          	addi	s6,sp,268
     cdc:	6ac78793          	addi	a5,a5,1708 # f6ac <zeroes.0>
     ce0:	0f612223          	sw	s6,228(sp)
     ce4:	0e012623          	sw	zero,236(sp)
     ce8:	0e012423          	sw	zero,232(sp)
     cec:	02012223          	sw	zero,36(sp)
     cf0:	02012e23          	sw	zero,60(sp)
     cf4:	04012223          	sw	zero,68(sp)
     cf8:	04012023          	sw	zero,64(sp)
     cfc:	04012623          	sw	zero,76(sp)
     d00:	04012423          	sw	zero,72(sp)
     d04:	00012823          	sw	zero,16(sp)
     d08:	00f12623          	sw	a5,12(sp)
     d0c:	03012a03          	lw	s4,48(sp)
     d10:	000b0413          	mv	s0,s6
     d14:	22070463          	beqz	a4,f3c <_svfprintf_r+0x308>
     d18:	000c8493          	mv	s1,s9
     d1c:	02500693          	li	a3,37
     d20:	3cd70e63          	beq	a4,a3,10fc <_svfprintf_r+0x4c8>
     d24:	0014c703          	lbu	a4,1(s1)
     d28:	00148493          	addi	s1,s1,1
     d2c:	fe071ae3          	bnez	a4,d20 <_svfprintf_r+0xec>
     d30:	41948933          	sub	s2,s1,s9
     d34:	21948463          	beq	s1,s9,f3c <_svfprintf_r+0x308>
     d38:	0ec12683          	lw	a3,236(sp)
     d3c:	0e812703          	lw	a4,232(sp)
     d40:	01942023          	sw	s9,0(s0)
     d44:	012686b3          	add	a3,a3,s2
     d48:	00170713          	addi	a4,a4,1
     d4c:	01242223          	sw	s2,4(s0)
     d50:	0ed12623          	sw	a3,236(sp)
     d54:	0ee12423          	sw	a4,232(sp)
     d58:	00700693          	li	a3,7
     d5c:	00840413          	addi	s0,s0,8
     d60:	3ae6c663          	blt	a3,a4,110c <_svfprintf_r+0x4d8>
     d64:	01012783          	lw	a5,16(sp)
     d68:	0004c703          	lbu	a4,0(s1)
     d6c:	012787b3          	add	a5,a5,s2
     d70:	00f12823          	sw	a5,16(sp)
     d74:	1c070463          	beqz	a4,f3c <_svfprintf_r+0x308>
     d78:	0014c883          	lbu	a7,1(s1)
     d7c:	0c0103a3          	sb	zero,199(sp)
     d80:	00148493          	addi	s1,s1,1
     d84:	fff00993          	li	s3,-1
     d88:	00000d13          	li	s10,0
     d8c:	00000c13          	li	s8,0
     d90:	05a00913          	li	s2,90
     d94:	00148493          	addi	s1,s1,1
     d98:	fe088793          	addi	a5,a7,-32
     d9c:	04f96663          	bltu	s2,a5,de8 <_svfprintf_r+0x1b4>
     da0:	01c12703          	lw	a4,28(sp)
     da4:	00279793          	slli	a5,a5,0x2
     da8:	00e787b3          	add	a5,a5,a4
     dac:	0007a783          	lw	a5,0(a5)
     db0:	00078067          	jr	a5
     db4:	00000d13          	li	s10,0
     db8:	fd088793          	addi	a5,a7,-48
     dbc:	00900693          	li	a3,9
     dc0:	0004c883          	lbu	a7,0(s1)
     dc4:	002d1713          	slli	a4,s10,0x2
     dc8:	01a70d33          	add	s10,a4,s10
     dcc:	001d1d13          	slli	s10,s10,0x1
     dd0:	01a78d33          	add	s10,a5,s10
     dd4:	fd088793          	addi	a5,a7,-48
     dd8:	00148493          	addi	s1,s1,1
     ddc:	fef6f2e3          	bgeu	a3,a5,dc0 <_svfprintf_r+0x18c>
     de0:	fe088793          	addi	a5,a7,-32
     de4:	faf97ee3          	bgeu	s2,a5,da0 <_svfprintf_r+0x16c>
     de8:	14088a63          	beqz	a7,f3c <_svfprintf_r+0x308>
     dec:	15110623          	sb	a7,332(sp)
     df0:	0c0103a3          	sb	zero,199(sp)
     df4:	00100a93          	li	s5,1
     df8:	00100913          	li	s2,1
     dfc:	14c10c93          	addi	s9,sp,332
     e00:	00012a23          	sw	zero,20(sp)
     e04:	00000993          	li	s3,0
     e08:	02012423          	sw	zero,40(sp)
     e0c:	02012623          	sw	zero,44(sp)
     e10:	02012023          	sw	zero,32(sp)
     e14:	002c7293          	andi	t0,s8,2
     e18:	00028463          	beqz	t0,e20 <_svfprintf_r+0x1ec>
     e1c:	002a8a93          	addi	s5,s5,2
     e20:	084c7d93          	andi	s11,s8,132
     e24:	000d9663          	bnez	s11,e30 <_svfprintf_r+0x1fc>
     e28:	415d06b3          	sub	a3,s10,s5
     e2c:	3ed04ee3          	bgtz	a3,1a28 <_svfprintf_r+0xdf4>
     e30:	0c714683          	lbu	a3,199(sp)
     e34:	02068c63          	beqz	a3,e6c <_svfprintf_r+0x238>
     e38:	0ec12603          	lw	a2,236(sp)
     e3c:	0e812683          	lw	a3,232(sp)
     e40:	0c710593          	addi	a1,sp,199
     e44:	00160613          	addi	a2,a2,1
     e48:	00b42023          	sw	a1,0(s0)
     e4c:	00168693          	addi	a3,a3,1
     e50:	00100593          	li	a1,1
     e54:	00b42223          	sw	a1,4(s0)
     e58:	0ec12623          	sw	a2,236(sp)
     e5c:	0ed12423          	sw	a3,232(sp)
     e60:	00700613          	li	a2,7
     e64:	00840413          	addi	s0,s0,8
     e68:	3ad64463          	blt	a2,a3,1210 <_svfprintf_r+0x5dc>
     e6c:	02028c63          	beqz	t0,ea4 <_svfprintf_r+0x270>
     e70:	0ec12603          	lw	a2,236(sp)
     e74:	0e812683          	lw	a3,232(sp)
     e78:	0c810793          	addi	a5,sp,200
     e7c:	00260613          	addi	a2,a2,2
     e80:	00168693          	addi	a3,a3,1
     e84:	00200593          	li	a1,2
     e88:	00f42023          	sw	a5,0(s0)
     e8c:	00b42223          	sw	a1,4(s0)
     e90:	0ec12623          	sw	a2,236(sp)
     e94:	0ed12423          	sw	a3,232(sp)
     e98:	00700613          	li	a2,7
     e9c:	00840413          	addi	s0,s0,8
     ea0:	48d64ae3          	blt	a2,a3,1b34 <_svfprintf_r+0xf00>
     ea4:	08000693          	li	a3,128
     ea8:	16dd88e3          	beq	s11,a3,1818 <_svfprintf_r+0xbe4>
     eac:	412989b3          	sub	s3,s3,s2
     eb0:	273040e3          	bgtz	s3,1910 <_svfprintf_r+0xcdc>
     eb4:	100c7693          	andi	a3,s8,256
     eb8:	7c069663          	bnez	a3,1684 <_svfprintf_r+0xa50>
     ebc:	0ec12683          	lw	a3,236(sp)
     ec0:	0e812783          	lw	a5,232(sp)
     ec4:	01942023          	sw	s9,0(s0)
     ec8:	00d906b3          	add	a3,s2,a3
     ecc:	00178793          	addi	a5,a5,1
     ed0:	01242223          	sw	s2,4(s0)
     ed4:	0ed12623          	sw	a3,236(sp)
     ed8:	0ef12423          	sw	a5,232(sp)
     edc:	00700613          	li	a2,7
     ee0:	46f64063          	blt	a2,a5,1340 <_svfprintf_r+0x70c>
     ee4:	00840413          	addi	s0,s0,8
     ee8:	004c7713          	andi	a4,s8,4
     eec:	00070663          	beqz	a4,ef8 <_svfprintf_r+0x2c4>
     ef0:	415d0933          	sub	s2,s10,s5
     ef4:	472042e3          	bgtz	s2,1b58 <_svfprintf_r+0xf24>
     ef8:	000d0313          	mv	t1,s10
     efc:	015d5463          	bge	s10,s5,f04 <_svfprintf_r+0x2d0>
     f00:	000a8313          	mv	t1,s5
     f04:	01012783          	lw	a5,16(sp)
     f08:	006787b3          	add	a5,a5,t1
     f0c:	00f12823          	sw	a5,16(sp)
     f10:	2e0694e3          	bnez	a3,19f8 <_svfprintf_r+0xdc4>
     f14:	01412783          	lw	a5,20(sp)
     f18:	0e012423          	sw	zero,232(sp)
     f1c:	00078863          	beqz	a5,f2c <_svfprintf_r+0x2f8>
     f20:	01412583          	lw	a1,20(sp)
     f24:	000a0513          	mv	a0,s4
     f28:	6c8020ef          	jal	ra,35f0 <_free_r>
     f2c:	000b0413          	mv	s0,s6
     f30:	00048c93          	mv	s9,s1
     f34:	000cc703          	lbu	a4,0(s9)
     f38:	de0710e3          	bnez	a4,d18 <_svfprintf_r+0xe4>
     f3c:	0ec12783          	lw	a5,236(sp)
     f40:	00078463          	beqz	a5,f48 <_svfprintf_r+0x314>
     f44:	2a50106f          	j	29e8 <_svfprintf_r+0x1db4>
     f48:	00812783          	lw	a5,8(sp)
     f4c:	00c7d783          	lhu	a5,12(a5)
     f50:	0407f793          	andi	a5,a5,64
     f54:	00078463          	beqz	a5,f5c <_svfprintf_r+0x328>
     f58:	30c0206f          	j	3264 <_svfprintf_r+0x2630>
     f5c:	1ec12083          	lw	ra,492(sp)
     f60:	1e812403          	lw	s0,488(sp)
     f64:	01012503          	lw	a0,16(sp)
     f68:	1e412483          	lw	s1,484(sp)
     f6c:	1e012903          	lw	s2,480(sp)
     f70:	1dc12983          	lw	s3,476(sp)
     f74:	1d812a03          	lw	s4,472(sp)
     f78:	1d412a83          	lw	s5,468(sp)
     f7c:	1d012b03          	lw	s6,464(sp)
     f80:	1cc12b83          	lw	s7,460(sp)
     f84:	1c812c03          	lw	s8,456(sp)
     f88:	1c412c83          	lw	s9,452(sp)
     f8c:	1c012d03          	lw	s10,448(sp)
     f90:	1bc12d83          	lw	s11,444(sp)
     f94:	1f010113          	addi	sp,sp,496
     f98:	00008067          	ret
     f9c:	000a0513          	mv	a0,s4
     fa0:	604050ef          	jal	ra,65a4 <_localeconv_r>
     fa4:	00452783          	lw	a5,4(a0)
     fa8:	00078513          	mv	a0,a5
     fac:	04f12423          	sw	a5,72(sp)
     fb0:	0bc060ef          	jal	ra,706c <strlen>
     fb4:	00050793          	mv	a5,a0
     fb8:	000a0513          	mv	a0,s4
     fbc:	00078a93          	mv	s5,a5
     fc0:	04f12623          	sw	a5,76(sp)
     fc4:	5e0050ef          	jal	ra,65a4 <_localeconv_r>
     fc8:	00852703          	lw	a4,8(a0)
     fcc:	04e12023          	sw	a4,64(sp)
     fd0:	000a8463          	beqz	s5,fd8 <_svfprintf_r+0x3a4>
     fd4:	7cd0006f          	j	1fa0 <_svfprintf_r+0x136c>
     fd8:	0004c883          	lbu	a7,0(s1)
     fdc:	db9ff06f          	j	d94 <_svfprintf_r+0x160>
     fe0:	0004c883          	lbu	a7,0(s1)
     fe4:	020c6c13          	ori	s8,s8,32
     fe8:	dadff06f          	j	d94 <_svfprintf_r+0x160>
     fec:	010c6c13          	ori	s8,s8,16
     ff0:	020c7793          	andi	a5,s8,32
     ff4:	38078e63          	beqz	a5,1390 <_svfprintf_r+0x75c>
     ff8:	01812783          	lw	a5,24(sp)
     ffc:	00778b93          	addi	s7,a5,7
    1000:	ff8bfb93          	andi	s7,s7,-8
    1004:	004ba783          	lw	a5,4(s7)
    1008:	000bad83          	lw	s11,0(s7)
    100c:	008b8713          	addi	a4,s7,8
    1010:	00e12c23          	sw	a4,24(sp)
    1014:	00078913          	mv	s2,a5
    1018:	3a07c663          	bltz	a5,13c4 <_svfprintf_r+0x790>
    101c:	fff00793          	li	a5,-1
    1020:	000c0693          	mv	a3,s8
    1024:	00f98a63          	beq	s3,a5,1038 <_svfprintf_r+0x404>
    1028:	012de7b3          	or	a5,s11,s2
    102c:	f7fc7693          	andi	a3,s8,-129
    1030:	00079463          	bnez	a5,1038 <_svfprintf_r+0x404>
    1034:	7a10006f          	j	1fd4 <_svfprintf_r+0x13a0>
    1038:	00090463          	beqz	s2,1040 <_svfprintf_r+0x40c>
    103c:	35c0106f          	j	2398 <_svfprintf_r+0x1764>
    1040:	00900793          	li	a5,9
    1044:	01b7f463          	bgeu	a5,s11,104c <_svfprintf_r+0x418>
    1048:	3500106f          	j	2398 <_svfprintf_r+0x1764>
    104c:	030d8d93          	addi	s11,s11,48
    1050:	1bb107a3          	sb	s11,431(sp)
    1054:	00068c13          	mv	s8,a3
    1058:	00100913          	li	s2,1
    105c:	1af10c93          	addi	s9,sp,431
    1060:	0c714683          	lbu	a3,199(sp)
    1064:	00090a93          	mv	s5,s2
    1068:	01395463          	bge	s2,s3,1070 <_svfprintf_r+0x43c>
    106c:	00098a93          	mv	s5,s3
    1070:	00012a23          	sw	zero,20(sp)
    1074:	02012423          	sw	zero,40(sp)
    1078:	02012623          	sw	zero,44(sp)
    107c:	02012023          	sw	zero,32(sp)
    1080:	d8068ae3          	beqz	a3,e14 <_svfprintf_r+0x1e0>
    1084:	001a8a93          	addi	s5,s5,1
    1088:	d8dff06f          	j	e14 <_svfprintf_r+0x1e0>
    108c:	010c6c13          	ori	s8,s8,16
    1090:	020c7793          	andi	a5,s8,32
    1094:	2c078663          	beqz	a5,1360 <_svfprintf_r+0x72c>
    1098:	01812783          	lw	a5,24(sp)
    109c:	00778b93          	addi	s7,a5,7
    10a0:	ff8bfb93          	andi	s7,s7,-8
    10a4:	000bad83          	lw	s11,0(s7)
    10a8:	004ba903          	lw	s2,4(s7)
    10ac:	008b8793          	addi	a5,s7,8
    10b0:	00f12c23          	sw	a5,24(sp)
    10b4:	bffc7693          	andi	a3,s8,-1025
    10b8:	00000613          	li	a2,0
    10bc:	00000793          	li	a5,0
    10c0:	0cf103a3          	sb	a5,199(sp)
    10c4:	fff00793          	li	a5,-1
    10c8:	32f98263          	beq	s3,a5,13ec <_svfprintf_r+0x7b8>
    10cc:	012de7b3          	or	a5,s11,s2
    10d0:	f7f6fc13          	andi	s8,a3,-129
    10d4:	140796e3          	bnez	a5,1a20 <_svfprintf_r+0xdec>
    10d8:	6e099263          	bnez	s3,17bc <_svfprintf_r+0xb88>
    10dc:	5e0610e3          	bnez	a2,1ebc <_svfprintf_r+0x1288>
    10e0:	0016f913          	andi	s2,a3,1
    10e4:	1b010c93          	addi	s9,sp,432
    10e8:	f6090ce3          	beqz	s2,1060 <_svfprintf_r+0x42c>
    10ec:	03000793          	li	a5,48
    10f0:	1af107a3          	sb	a5,431(sp)
    10f4:	1af10c93          	addi	s9,sp,431
    10f8:	f69ff06f          	j	1060 <_svfprintf_r+0x42c>
    10fc:	41948933          	sub	s2,s1,s9
    1100:	c3949ce3          	bne	s1,s9,d38 <_svfprintf_r+0x104>
    1104:	0004c703          	lbu	a4,0(s1)
    1108:	c6dff06f          	j	d74 <_svfprintf_r+0x140>
    110c:	00812583          	lw	a1,8(sp)
    1110:	0e410613          	addi	a2,sp,228
    1114:	000a0513          	mv	a0,s4
    1118:	08c060ef          	jal	ra,71a4 <__ssprint_r>
    111c:	e20516e3          	bnez	a0,f48 <_svfprintf_r+0x314>
    1120:	000b0413          	mv	s0,s6
    1124:	c41ff06f          	j	d64 <_svfprintf_r+0x130>
    1128:	008c7693          	andi	a3,s8,8
    112c:	620692e3          	bnez	a3,1f50 <_svfprintf_r+0x131c>
    1130:	01812783          	lw	a5,24(sp)
    1134:	0b010513          	addi	a0,sp,176
    1138:	01112a23          	sw	a7,20(sp)
    113c:	00778b93          	addi	s7,a5,7
    1140:	ff8bfb93          	andi	s7,s7,-8
    1144:	000ba583          	lw	a1,0(s7)
    1148:	004ba603          	lw	a2,4(s7)
    114c:	008b8793          	addi	a5,s7,8
    1150:	00f12c23          	sw	a5,24(sp)
    1154:	25d0d0ef          	jal	ra,ebb0 <__extenddftf2>
    1158:	0b012803          	lw	a6,176(sp)
    115c:	0b412583          	lw	a1,180(sp)
    1160:	0b812603          	lw	a2,184(sp)
    1164:	0bc12683          	lw	a3,188(sp)
    1168:	01412883          	lw	a7,20(sp)
    116c:	0f010513          	addi	a0,sp,240
    1170:	01112a23          	sw	a7,20(sp)
    1174:	0ed12e23          	sw	a3,252(sp)
    1178:	0f012823          	sw	a6,240(sp)
    117c:	0eb12a23          	sw	a1,244(sp)
    1180:	0ec12c23          	sw	a2,248(sp)
    1184:	3a8050ef          	jal	ra,652c <_ldcheck>
    1188:	0ca12623          	sw	a0,204(sp)
    118c:	00200693          	li	a3,2
    1190:	01412883          	lw	a7,20(sp)
    1194:	00d51463          	bne	a0,a3,119c <_svfprintf_r+0x568>
    1198:	3e40106f          	j	257c <_svfprintf_r+0x1948>
    119c:	00100693          	li	a3,1
    11a0:	00d51463          	bne	a0,a3,11a8 <_svfprintf_r+0x574>
    11a4:	7140106f          	j	28b8 <_svfprintf_r+0x1c84>
    11a8:	06100693          	li	a3,97
    11ac:	00d89463          	bne	a7,a3,11b4 <_svfprintf_r+0x580>
    11b0:	5440106f          	j	26f4 <_svfprintf_r+0x1ac0>
    11b4:	04100693          	li	a3,65
    11b8:	05800793          	li	a5,88
    11bc:	00d89463          	bne	a7,a3,11c4 <_svfprintf_r+0x590>
    11c0:	5380106f          	j	26f8 <_svfprintf_r+0x1ac4>
    11c4:	fff00693          	li	a3,-1
    11c8:	00d99463          	bne	s3,a3,11d0 <_svfprintf_r+0x59c>
    11cc:	1e90106f          	j	2bb4 <_svfprintf_r+0x1f80>
    11d0:	fdf8f693          	andi	a3,a7,-33
    11d4:	04700613          	li	a2,71
    11d8:	00c69463          	bne	a3,a2,11e0 <_svfprintf_r+0x5ac>
    11dc:	0280206f          	j	3204 <_svfprintf_r+0x25d0>
    11e0:	0fc12d83          	lw	s11,252(sp)
    11e4:	100c6793          	ori	a5,s8,256
    11e8:	04f12c23          	sw	a5,88(sp)
    11ec:	03812423          	sw	s8,40(sp)
    11f0:	0f012f03          	lw	t5,240(sp)
    11f4:	0f412e83          	lw	t4,244(sp)
    11f8:	0f812e03          	lw	t3,248(sp)
    11fc:	000dd463          	bgez	s11,1204 <_svfprintf_r+0x5d0>
    1200:	6a00106f          	j	28a0 <_svfprintf_r+0x1c6c>
    1204:	06012023          	sw	zero,96(sp)
    1208:	00012a23          	sw	zero,20(sp)
    120c:	5380106f          	j	2744 <_svfprintf_r+0x1b10>
    1210:	00812583          	lw	a1,8(sp)
    1214:	0e410613          	addi	a2,sp,228
    1218:	000a0513          	mv	a0,s4
    121c:	05112a23          	sw	a7,84(sp)
    1220:	04512823          	sw	t0,80(sp)
    1224:	781050ef          	jal	ra,71a4 <__ssprint_r>
    1228:	7e051263          	bnez	a0,1a0c <_svfprintf_r+0xdd8>
    122c:	05412883          	lw	a7,84(sp)
    1230:	05012283          	lw	t0,80(sp)
    1234:	000b0413          	mv	s0,s6
    1238:	c35ff06f          	j	e6c <_svfprintf_r+0x238>
    123c:	02412783          	lw	a5,36(sp)
    1240:	00100613          	li	a2,1
    1244:	00840993          	addi	s3,s0,8
    1248:	34f656e3          	bge	a2,a5,1d94 <_svfprintf_r+0x1160>
    124c:	0ec12683          	lw	a3,236(sp)
    1250:	0e812903          	lw	s2,232(sp)
    1254:	00100613          	li	a2,1
    1258:	00168693          	addi	a3,a3,1
    125c:	00190913          	addi	s2,s2,1
    1260:	00c42223          	sw	a2,4(s0)
    1264:	01942023          	sw	s9,0(s0)
    1268:	0ed12623          	sw	a3,236(sp)
    126c:	0f212423          	sw	s2,232(sp)
    1270:	00700613          	li	a2,7
    1274:	45264ae3          	blt	a2,s2,1ec8 <_svfprintf_r+0x1294>
    1278:	03412783          	lw	a5,52(sp)
    127c:	03812703          	lw	a4,56(sp)
    1280:	00190913          	addi	s2,s2,1
    1284:	00d78db3          	add	s11,a5,a3
    1288:	00e9a023          	sw	a4,0(s3)
    128c:	00f9a223          	sw	a5,4(s3)
    1290:	0fb12623          	sw	s11,236(sp)
    1294:	0f212423          	sw	s2,232(sp)
    1298:	00700693          	li	a3,7
    129c:	00898993          	addi	s3,s3,8
    12a0:	4526c6e3          	blt	a3,s2,1eec <_svfprintf_r+0x12b8>
    12a4:	0f012683          	lw	a3,240(sp)
    12a8:	0a010593          	addi	a1,sp,160
    12ac:	0b010513          	addi	a0,sp,176
    12b0:	0ad12823          	sw	a3,176(sp)
    12b4:	0f412683          	lw	a3,244(sp)
    12b8:	0a012023          	sw	zero,160(sp)
    12bc:	0a012223          	sw	zero,164(sp)
    12c0:	0ad12a23          	sw	a3,180(sp)
    12c4:	0f812683          	lw	a3,248(sp)
    12c8:	0a012423          	sw	zero,168(sp)
    12cc:	0a012623          	sw	zero,172(sp)
    12d0:	0ad12c23          	sw	a3,184(sp)
    12d4:	0fc12683          	lw	a3,252(sp)
    12d8:	0ad12e23          	sw	a3,188(sp)
    12dc:	1d10a0ef          	jal	ra,bcac <__eqtf2>
    12e0:	02412783          	lw	a5,36(sp)
    12e4:	fff78413          	addi	s0,a5,-1
    12e8:	300500e3          	beqz	a0,1de8 <_svfprintf_r+0x11b4>
    12ec:	001c8793          	addi	a5,s9,1
    12f0:	00190913          	addi	s2,s2,1
    12f4:	008d8db3          	add	s11,s11,s0
    12f8:	00f9a023          	sw	a5,0(s3)
    12fc:	0089a223          	sw	s0,4(s3)
    1300:	0fb12623          	sw	s11,236(sp)
    1304:	0f212423          	sw	s2,232(sp)
    1308:	00700793          	li	a5,7
    130c:	00898993          	addi	s3,s3,8
    1310:	2b27cae3          	blt	a5,s2,1dc4 <_svfprintf_r+0x1190>
    1314:	04412703          	lw	a4,68(sp)
    1318:	0d410613          	addi	a2,sp,212
    131c:	00190793          	addi	a5,s2,1
    1320:	01b706b3          	add	a3,a4,s11
    1324:	00c9a023          	sw	a2,0(s3)
    1328:	00e9a223          	sw	a4,4(s3)
    132c:	0ed12623          	sw	a3,236(sp)
    1330:	0ef12423          	sw	a5,232(sp)
    1334:	00700613          	li	a2,7
    1338:	00898413          	addi	s0,s3,8
    133c:	baf656e3          	bge	a2,a5,ee8 <_svfprintf_r+0x2b4>
    1340:	00812583          	lw	a1,8(sp)
    1344:	0e410613          	addi	a2,sp,228
    1348:	000a0513          	mv	a0,s4
    134c:	659050ef          	jal	ra,71a4 <__ssprint_r>
    1350:	6a051e63          	bnez	a0,1a0c <_svfprintf_r+0xdd8>
    1354:	0ec12683          	lw	a3,236(sp)
    1358:	000b0413          	mv	s0,s6
    135c:	b8dff06f          	j	ee8 <_svfprintf_r+0x2b4>
    1360:	01812703          	lw	a4,24(sp)
    1364:	010c7793          	andi	a5,s8,16
    1368:	00072d83          	lw	s11,0(a4)
    136c:	00470713          	addi	a4,a4,4
    1370:	00e12c23          	sw	a4,24(sp)
    1374:	3c079ae3          	bnez	a5,1f48 <_svfprintf_r+0x1314>
    1378:	040c7793          	andi	a5,s8,64
    137c:	3c0782e3          	beqz	a5,1f40 <_svfprintf_r+0x130c>
    1380:	010d9d93          	slli	s11,s11,0x10
    1384:	010ddd93          	srli	s11,s11,0x10
    1388:	00000913          	li	s2,0
    138c:	d29ff06f          	j	10b4 <_svfprintf_r+0x480>
    1390:	01812703          	lw	a4,24(sp)
    1394:	010c7793          	andi	a5,s8,16
    1398:	00072d83          	lw	s11,0(a4)
    139c:	00470713          	addi	a4,a4,4
    13a0:	00e12c23          	sw	a4,24(sp)
    13a4:	380798e3          	bnez	a5,1f34 <_svfprintf_r+0x1300>
    13a8:	040c7793          	andi	a5,s8,64
    13ac:	380780e3          	beqz	a5,1f2c <_svfprintf_r+0x12f8>
    13b0:	010d9d93          	slli	s11,s11,0x10
    13b4:	410ddd93          	srai	s11,s11,0x10
    13b8:	41fdd913          	srai	s2,s11,0x1f
    13bc:	00090793          	mv	a5,s2
    13c0:	c407dee3          	bgez	a5,101c <_svfprintf_r+0x3e8>
    13c4:	01b037b3          	snez	a5,s11
    13c8:	41200833          	neg	a6,s2
    13cc:	40f80933          	sub	s2,a6,a5
    13d0:	02d00793          	li	a5,45
    13d4:	0cf103a3          	sb	a5,199(sp)
    13d8:	fff00793          	li	a5,-1
    13dc:	41b00db3          	neg	s11,s11
    13e0:	000c0693          	mv	a3,s8
    13e4:	00100613          	li	a2,1
    13e8:	cef992e3          	bne	s3,a5,10cc <_svfprintf_r+0x498>
    13ec:	00100793          	li	a5,1
    13f0:	c4f604e3          	beq	a2,a5,1038 <_svfprintf_r+0x404>
    13f4:	00200793          	li	a5,2
    13f8:	3cf60e63          	beq	a2,a5,17d4 <_svfprintf_r+0xba0>
    13fc:	1b010c93          	addi	s9,sp,432
    1400:	01d91793          	slli	a5,s2,0x1d
    1404:	007df713          	andi	a4,s11,7
    1408:	003ddd93          	srli	s11,s11,0x3
    140c:	03070713          	addi	a4,a4,48
    1410:	01b7edb3          	or	s11,a5,s11
    1414:	00395913          	srli	s2,s2,0x3
    1418:	feec8fa3          	sb	a4,-1(s9)
    141c:	012de7b3          	or	a5,s11,s2
    1420:	000c8593          	mv	a1,s9
    1424:	fffc8c93          	addi	s9,s9,-1
    1428:	fc079ce3          	bnez	a5,1400 <_svfprintf_r+0x7cc>
    142c:	0016f613          	andi	a2,a3,1
    1430:	3c060c63          	beqz	a2,1808 <_svfprintf_r+0xbd4>
    1434:	03000613          	li	a2,48
    1438:	3cc70863          	beq	a4,a2,1808 <_svfprintf_r+0xbd4>
    143c:	ffe58593          	addi	a1,a1,-2
    1440:	1b010793          	addi	a5,sp,432
    1444:	fecc8fa3          	sb	a2,-1(s9)
    1448:	40b78933          	sub	s2,a5,a1
    144c:	00068c13          	mv	s8,a3
    1450:	00058c93          	mv	s9,a1
    1454:	c0dff06f          	j	1060 <_svfprintf_r+0x42c>
    1458:	01812783          	lw	a5,24(sp)
    145c:	0c0103a3          	sb	zero,199(sp)
    1460:	0007ac83          	lw	s9,0(a5)
    1464:	00478b93          	addi	s7,a5,4
    1468:	000c9463          	bnez	s9,1470 <_svfprintf_r+0x83c>
    146c:	1a80106f          	j	2614 <_svfprintf_r+0x19e0>
    1470:	fff00693          	li	a3,-1
    1474:	44d98ce3          	beq	s3,a3,20cc <_svfprintf_r+0x1498>
    1478:	00098613          	mv	a2,s3
    147c:	00000593          	li	a1,0
    1480:	000c8513          	mv	a0,s9
    1484:	01112c23          	sw	a7,24(sp)
    1488:	099050ef          	jal	ra,6d20 <memchr>
    148c:	00a12a23          	sw	a0,20(sp)
    1490:	01812883          	lw	a7,24(sp)
    1494:	00051463          	bnez	a0,149c <_svfprintf_r+0x868>
    1498:	3bd0106f          	j	3054 <_svfprintf_r+0x2420>
    149c:	01412783          	lw	a5,20(sp)
    14a0:	0c714683          	lbu	a3,199(sp)
    14a4:	01712c23          	sw	s7,24(sp)
    14a8:	41978933          	sub	s2,a5,s9
    14ac:	fff94813          	not	a6,s2
    14b0:	41f85813          	srai	a6,a6,0x1f
    14b4:	00012a23          	sw	zero,20(sp)
    14b8:	02012423          	sw	zero,40(sp)
    14bc:	02012623          	sw	zero,44(sp)
    14c0:	02012023          	sw	zero,32(sp)
    14c4:	01097ab3          	and	s5,s2,a6
    14c8:	00000993          	li	s3,0
    14cc:	ba069ce3          	bnez	a3,1084 <_svfprintf_r+0x450>
    14d0:	945ff06f          	j	e14 <_svfprintf_r+0x1e0>
    14d4:	01812703          	lw	a4,24(sp)
    14d8:	0c0103a3          	sb	zero,199(sp)
    14dc:	00100a93          	li	s5,1
    14e0:	00072783          	lw	a5,0(a4)
    14e4:	00470713          	addi	a4,a4,4
    14e8:	00e12c23          	sw	a4,24(sp)
    14ec:	14f10623          	sb	a5,332(sp)
    14f0:	00100913          	li	s2,1
    14f4:	14c10c93          	addi	s9,sp,332
    14f8:	909ff06f          	j	e00 <_svfprintf_r+0x1cc>
    14fc:	01812783          	lw	a5,24(sp)
    1500:	0007ad03          	lw	s10,0(a5)
    1504:	00478793          	addi	a5,a5,4
    1508:	200d5ce3          	bgez	s10,1f20 <_svfprintf_r+0x12ec>
    150c:	41a00d33          	neg	s10,s10
    1510:	00f12c23          	sw	a5,24(sp)
    1514:	0004c883          	lbu	a7,0(s1)
    1518:	004c6c13          	ori	s8,s8,4
    151c:	879ff06f          	j	d94 <_svfprintf_r+0x160>
    1520:	02b00793          	li	a5,43
    1524:	0004c883          	lbu	a7,0(s1)
    1528:	0cf103a3          	sb	a5,199(sp)
    152c:	869ff06f          	j	d94 <_svfprintf_r+0x160>
    1530:	0004c883          	lbu	a7,0(s1)
    1534:	080c6c13          	ori	s8,s8,128
    1538:	85dff06f          	j	d94 <_svfprintf_r+0x160>
    153c:	0004c883          	lbu	a7,0(s1)
    1540:	02a00793          	li	a5,42
    1544:	00148713          	addi	a4,s1,1
    1548:	00f89463          	bne	a7,a5,1550 <_svfprintf_r+0x91c>
    154c:	6e90106f          	j	3434 <_svfprintf_r+0x2800>
    1550:	fd088793          	addi	a5,a7,-48
    1554:	00900613          	li	a2,9
    1558:	00070493          	mv	s1,a4
    155c:	00000993          	li	s3,0
    1560:	00900693          	li	a3,9
    1564:	82f66ae3          	bltu	a2,a5,d98 <_svfprintf_r+0x164>
    1568:	0004c883          	lbu	a7,0(s1)
    156c:	00299713          	slli	a4,s3,0x2
    1570:	013709b3          	add	s3,a4,s3
    1574:	00199993          	slli	s3,s3,0x1
    1578:	00f989b3          	add	s3,s3,a5
    157c:	fd088793          	addi	a5,a7,-48
    1580:	00148493          	addi	s1,s1,1
    1584:	fef6f2e3          	bgeu	a3,a5,1568 <_svfprintf_r+0x934>
    1588:	811ff06f          	j	d98 <_svfprintf_r+0x164>
    158c:	0004c883          	lbu	a7,0(s1)
    1590:	001c6c13          	ori	s8,s8,1
    1594:	801ff06f          	j	d94 <_svfprintf_r+0x160>
    1598:	0c714783          	lbu	a5,199(sp)
    159c:	0004c883          	lbu	a7,0(s1)
    15a0:	fe079a63          	bnez	a5,d94 <_svfprintf_r+0x160>
    15a4:	02000793          	li	a5,32
    15a8:	0cf103a3          	sb	a5,199(sp)
    15ac:	fe8ff06f          	j	d94 <_svfprintf_r+0x160>
    15b0:	010c6693          	ori	a3,s8,16
    15b4:	0206f793          	andi	a5,a3,32
    15b8:	0a078ce3          	beqz	a5,1e70 <_svfprintf_r+0x123c>
    15bc:	01812783          	lw	a5,24(sp)
    15c0:	00100613          	li	a2,1
    15c4:	00778b93          	addi	s7,a5,7
    15c8:	ff8bfb93          	andi	s7,s7,-8
    15cc:	008b8793          	addi	a5,s7,8
    15d0:	000bad83          	lw	s11,0(s7)
    15d4:	004ba903          	lw	s2,4(s7)
    15d8:	00f12c23          	sw	a5,24(sp)
    15dc:	ae1ff06f          	j	10bc <_svfprintf_r+0x488>
    15e0:	0004c883          	lbu	a7,0(s1)
    15e4:	008c6c13          	ori	s8,s8,8
    15e8:	facff06f          	j	d94 <_svfprintf_r+0x160>
    15ec:	01812703          	lw	a4,24(sp)
    15f0:	ffff87b7          	lui	a5,0xffff8
    15f4:	8307c793          	xori	a5,a5,-2000
    15f8:	0cf11423          	sh	a5,200(sp)
    15fc:	00470793          	addi	a5,a4,4
    1600:	00f12c23          	sw	a5,24(sp)
    1604:	0000f7b7          	lui	a5,0xf
    1608:	47478793          	addi	a5,a5,1140 # f474 <hex_symbols.0+0x20>
    160c:	00072d83          	lw	s11,0(a4)
    1610:	00000913          	li	s2,0
    1614:	002c6693          	ori	a3,s8,2
    1618:	02f12e23          	sw	a5,60(sp)
    161c:	00200613          	li	a2,2
    1620:	07800893          	li	a7,120
    1624:	a99ff06f          	j	10bc <_svfprintf_r+0x488>
    1628:	020c7793          	andi	a5,s8,32
    162c:	140784e3          	beqz	a5,1f74 <_svfprintf_r+0x1340>
    1630:	01812783          	lw	a5,24(sp)
    1634:	01012683          	lw	a3,16(sp)
    1638:	0007a783          	lw	a5,0(a5)
    163c:	41f6d713          	srai	a4,a3,0x1f
    1640:	00d7a023          	sw	a3,0(a5)
    1644:	00e7a223          	sw	a4,4(a5)
    1648:	01812783          	lw	a5,24(sp)
    164c:	00048c93          	mv	s9,s1
    1650:	00478793          	addi	a5,a5,4
    1654:	00f12c23          	sw	a5,24(sp)
    1658:	8ddff06f          	j	f34 <_svfprintf_r+0x300>
    165c:	0004c883          	lbu	a7,0(s1)
    1660:	06c00793          	li	a5,108
    1664:	20f884e3          	beq	a7,a5,206c <_svfprintf_r+0x1438>
    1668:	010c6c13          	ori	s8,s8,16
    166c:	f28ff06f          	j	d94 <_svfprintf_r+0x160>
    1670:	0004c883          	lbu	a7,0(s1)
    1674:	06800793          	li	a5,104
    1678:	1ef882e3          	beq	a7,a5,205c <_svfprintf_r+0x1428>
    167c:	040c6c13          	ori	s8,s8,64
    1680:	f14ff06f          	j	d94 <_svfprintf_r+0x160>
    1684:	06500693          	li	a3,101
    1688:	bb16dae3          	bge	a3,a7,123c <_svfprintf_r+0x608>
    168c:	0f012683          	lw	a3,240(sp)
    1690:	0a010593          	addi	a1,sp,160
    1694:	0b010513          	addi	a0,sp,176
    1698:	0ad12823          	sw	a3,176(sp)
    169c:	0f412683          	lw	a3,244(sp)
    16a0:	0a012023          	sw	zero,160(sp)
    16a4:	0a012223          	sw	zero,164(sp)
    16a8:	0ad12a23          	sw	a3,180(sp)
    16ac:	0f812683          	lw	a3,248(sp)
    16b0:	0a012423          	sw	zero,168(sp)
    16b4:	0a012623          	sw	zero,172(sp)
    16b8:	0ad12c23          	sw	a3,184(sp)
    16bc:	0fc12683          	lw	a3,252(sp)
    16c0:	0ad12e23          	sw	a3,188(sp)
    16c4:	5e80a0ef          	jal	ra,bcac <__eqtf2>
    16c8:	54051063          	bnez	a0,1c08 <_svfprintf_r+0xfd4>
    16cc:	0ec12683          	lw	a3,236(sp)
    16d0:	0e812783          	lw	a5,232(sp)
    16d4:	0000f637          	lui	a2,0xf
    16d8:	4a460613          	addi	a2,a2,1188 # f4a4 <hex_symbols.0+0x50>
    16dc:	00c42023          	sw	a2,0(s0)
    16e0:	00168693          	addi	a3,a3,1
    16e4:	00100613          	li	a2,1
    16e8:	00178793          	addi	a5,a5,1
    16ec:	00c42223          	sw	a2,4(s0)
    16f0:	0ed12623          	sw	a3,236(sp)
    16f4:	0ef12423          	sw	a5,232(sp)
    16f8:	00700613          	li	a2,7
    16fc:	00840413          	addi	s0,s0,8
    1700:	62f644e3          	blt	a2,a5,2528 <_svfprintf_r+0x18f4>
    1704:	0cc12783          	lw	a5,204(sp)
    1708:	02412703          	lw	a4,36(sp)
    170c:	00e7d2e3          	bge	a5,a4,1f10 <_svfprintf_r+0x12dc>
    1710:	03812783          	lw	a5,56(sp)
    1714:	03412703          	lw	a4,52(sp)
    1718:	00700613          	li	a2,7
    171c:	00f42023          	sw	a5,0(s0)
    1720:	0e812783          	lw	a5,232(sp)
    1724:	00d706b3          	add	a3,a4,a3
    1728:	00e42223          	sw	a4,4(s0)
    172c:	00178793          	addi	a5,a5,1
    1730:	0ed12623          	sw	a3,236(sp)
    1734:	0ef12423          	sw	a5,232(sp)
    1738:	00840413          	addi	s0,s0,8
    173c:	14f640e3          	blt	a2,a5,207c <_svfprintf_r+0x1448>
    1740:	02412783          	lw	a5,36(sp)
    1744:	fff78913          	addi	s2,a5,-1
    1748:	fb205063          	blez	s2,ee8 <_svfprintf_r+0x2b4>
    174c:	0000fe37          	lui	t3,0xf
    1750:	01000613          	li	a2,16
    1754:	0e812783          	lw	a5,232(sp)
    1758:	6ace0b93          	addi	s7,t3,1708 # f6ac <zeroes.0>
    175c:	5f2656e3          	bge	a2,s2,2548 <_svfprintf_r+0x1914>
    1760:	00812c83          	lw	s9,8(sp)
    1764:	01000993          	li	s3,16
    1768:	00700d93          	li	s11,7
    176c:	00c0006f          	j	1778 <_svfprintf_r+0xb44>
    1770:	ff090913          	addi	s2,s2,-16
    1774:	5d29dae3          	bge	s3,s2,2548 <_svfprintf_r+0x1914>
    1778:	01068693          	addi	a3,a3,16
    177c:	00178793          	addi	a5,a5,1
    1780:	01742023          	sw	s7,0(s0)
    1784:	01342223          	sw	s3,4(s0)
    1788:	0ed12623          	sw	a3,236(sp)
    178c:	0ef12423          	sw	a5,232(sp)
    1790:	00840413          	addi	s0,s0,8
    1794:	fcfddee3          	bge	s11,a5,1770 <_svfprintf_r+0xb3c>
    1798:	0e410613          	addi	a2,sp,228
    179c:	000c8593          	mv	a1,s9
    17a0:	000a0513          	mv	a0,s4
    17a4:	201050ef          	jal	ra,71a4 <__ssprint_r>
    17a8:	26051263          	bnez	a0,1a0c <_svfprintf_r+0xdd8>
    17ac:	0ec12683          	lw	a3,236(sp)
    17b0:	0e812783          	lw	a5,232(sp)
    17b4:	000b0413          	mv	s0,s6
    17b8:	fb9ff06f          	j	1770 <_svfprintf_r+0xb3c>
    17bc:	00100793          	li	a5,1
    17c0:	00f61463          	bne	a2,a5,17c8 <_svfprintf_r+0xb94>
    17c4:	0f90106f          	j	30bc <_svfprintf_r+0x2488>
    17c8:	00200793          	li	a5,2
    17cc:	000c0693          	mv	a3,s8
    17d0:	c2f616e3          	bne	a2,a5,13fc <_svfprintf_r+0x7c8>
    17d4:	03c12603          	lw	a2,60(sp)
    17d8:	1b010c93          	addi	s9,sp,432
    17dc:	00fdf793          	andi	a5,s11,15
    17e0:	00f607b3          	add	a5,a2,a5
    17e4:	0007c703          	lbu	a4,0(a5)
    17e8:	004ddd93          	srli	s11,s11,0x4
    17ec:	01c91793          	slli	a5,s2,0x1c
    17f0:	01b7edb3          	or	s11,a5,s11
    17f4:	00495913          	srli	s2,s2,0x4
    17f8:	feec8fa3          	sb	a4,-1(s9)
    17fc:	012de7b3          	or	a5,s11,s2
    1800:	fffc8c93          	addi	s9,s9,-1
    1804:	fc079ce3          	bnez	a5,17dc <_svfprintf_r+0xba8>
    1808:	1b010793          	addi	a5,sp,432
    180c:	41978933          	sub	s2,a5,s9
    1810:	00068c13          	mv	s8,a3
    1814:	84dff06f          	j	1060 <_svfprintf_r+0x42c>
    1818:	415d0db3          	sub	s11,s10,s5
    181c:	e9b05863          	blez	s11,eac <_svfprintf_r+0x278>
    1820:	0000fe37          	lui	t3,0xf
    1824:	01000513          	li	a0,16
    1828:	0ec12583          	lw	a1,236(sp)
    182c:	0e812603          	lw	a2,232(sp)
    1830:	6ace0b93          	addi	s7,t3,1708 # f6ac <zeroes.0>
    1834:	09b55863          	bge	a0,s11,18c4 <_svfprintf_r+0xc90>
    1838:	00040793          	mv	a5,s0
    183c:	01000f13          	li	t5,16
    1840:	000b8413          	mv	s0,s7
    1844:	00700f93          	li	t6,7
    1848:	000a8b93          	mv	s7,s5
    184c:	00090a93          	mv	s5,s2
    1850:	00088913          	mv	s2,a7
    1854:	00c0006f          	j	1860 <_svfprintf_r+0xc2c>
    1858:	ff0d8d93          	addi	s11,s11,-16
    185c:	05bf5a63          	bge	t5,s11,18b0 <_svfprintf_r+0xc7c>
    1860:	01058593          	addi	a1,a1,16
    1864:	00160613          	addi	a2,a2,1
    1868:	0087a023          	sw	s0,0(a5)
    186c:	01e7a223          	sw	t5,4(a5)
    1870:	0eb12623          	sw	a1,236(sp)
    1874:	0ec12423          	sw	a2,232(sp)
    1878:	00878793          	addi	a5,a5,8
    187c:	fccfdee3          	bge	t6,a2,1858 <_svfprintf_r+0xc24>
    1880:	00812583          	lw	a1,8(sp)
    1884:	0e410613          	addi	a2,sp,228
    1888:	000a0513          	mv	a0,s4
    188c:	119050ef          	jal	ra,71a4 <__ssprint_r>
    1890:	16051e63          	bnez	a0,1a0c <_svfprintf_r+0xdd8>
    1894:	01000f13          	li	t5,16
    1898:	ff0d8d93          	addi	s11,s11,-16
    189c:	0ec12583          	lw	a1,236(sp)
    18a0:	0e812603          	lw	a2,232(sp)
    18a4:	000b0793          	mv	a5,s6
    18a8:	00700f93          	li	t6,7
    18ac:	fbbf4ae3          	blt	t5,s11,1860 <_svfprintf_r+0xc2c>
    18b0:	00090893          	mv	a7,s2
    18b4:	000a8913          	mv	s2,s5
    18b8:	000b8a93          	mv	s5,s7
    18bc:	00040b93          	mv	s7,s0
    18c0:	00078413          	mv	s0,a5
    18c4:	00bd85b3          	add	a1,s11,a1
    18c8:	00160613          	addi	a2,a2,1
    18cc:	01742023          	sw	s7,0(s0)
    18d0:	01b42223          	sw	s11,4(s0)
    18d4:	0eb12623          	sw	a1,236(sp)
    18d8:	0ec12423          	sw	a2,232(sp)
    18dc:	00700693          	li	a3,7
    18e0:	00840413          	addi	s0,s0,8
    18e4:	dcc6d463          	bge	a3,a2,eac <_svfprintf_r+0x278>
    18e8:	00812583          	lw	a1,8(sp)
    18ec:	0e410613          	addi	a2,sp,228
    18f0:	000a0513          	mv	a0,s4
    18f4:	05112823          	sw	a7,80(sp)
    18f8:	0ad050ef          	jal	ra,71a4 <__ssprint_r>
    18fc:	10051863          	bnez	a0,1a0c <_svfprintf_r+0xdd8>
    1900:	412989b3          	sub	s3,s3,s2
    1904:	05012883          	lw	a7,80(sp)
    1908:	000b0413          	mv	s0,s6
    190c:	db305463          	blez	s3,eb4 <_svfprintf_r+0x280>
    1910:	0000fe37          	lui	t3,0xf
    1914:	01000693          	li	a3,16
    1918:	0ec12583          	lw	a1,236(sp)
    191c:	0e812603          	lw	a2,232(sp)
    1920:	6ace0b93          	addi	s7,t3,1708 # f6ac <zeroes.0>
    1924:	0936d663          	bge	a3,s3,19b0 <_svfprintf_r+0xd7c>
    1928:	00040793          	mv	a5,s0
    192c:	00c12b83          	lw	s7,12(sp)
    1930:	00098413          	mv	s0,s3
    1934:	01000693          	li	a3,16
    1938:	00090993          	mv	s3,s2
    193c:	00700d93          	li	s11,7
    1940:	00088913          	mv	s2,a7
    1944:	00c0006f          	j	1950 <_svfprintf_r+0xd1c>
    1948:	ff040413          	addi	s0,s0,-16
    194c:	0486da63          	bge	a3,s0,19a0 <_svfprintf_r+0xd6c>
    1950:	00c12703          	lw	a4,12(sp)
    1954:	01058593          	addi	a1,a1,16
    1958:	00160613          	addi	a2,a2,1
    195c:	00e7a023          	sw	a4,0(a5)
    1960:	00d7a223          	sw	a3,4(a5)
    1964:	0eb12623          	sw	a1,236(sp)
    1968:	0ec12423          	sw	a2,232(sp)
    196c:	00878793          	addi	a5,a5,8
    1970:	fccddce3          	bge	s11,a2,1948 <_svfprintf_r+0xd14>
    1974:	00812583          	lw	a1,8(sp)
    1978:	0e410613          	addi	a2,sp,228
    197c:	000a0513          	mv	a0,s4
    1980:	025050ef          	jal	ra,71a4 <__ssprint_r>
    1984:	08051463          	bnez	a0,1a0c <_svfprintf_r+0xdd8>
    1988:	01000693          	li	a3,16
    198c:	ff040413          	addi	s0,s0,-16
    1990:	0ec12583          	lw	a1,236(sp)
    1994:	0e812603          	lw	a2,232(sp)
    1998:	000b0793          	mv	a5,s6
    199c:	fa86cae3          	blt	a3,s0,1950 <_svfprintf_r+0xd1c>
    19a0:	00090893          	mv	a7,s2
    19a4:	00098913          	mv	s2,s3
    19a8:	00040993          	mv	s3,s0
    19ac:	00078413          	mv	s0,a5
    19b0:	00b985b3          	add	a1,s3,a1
    19b4:	00160613          	addi	a2,a2,1
    19b8:	01742023          	sw	s7,0(s0)
    19bc:	01342223          	sw	s3,4(s0)
    19c0:	0eb12623          	sw	a1,236(sp)
    19c4:	0ec12423          	sw	a2,232(sp)
    19c8:	00700693          	li	a3,7
    19cc:	00840413          	addi	s0,s0,8
    19d0:	cec6d263          	bge	a3,a2,eb4 <_svfprintf_r+0x280>
    19d4:	00812583          	lw	a1,8(sp)
    19d8:	0e410613          	addi	a2,sp,228
    19dc:	000a0513          	mv	a0,s4
    19e0:	05112823          	sw	a7,80(sp)
    19e4:	7c0050ef          	jal	ra,71a4 <__ssprint_r>
    19e8:	02051263          	bnez	a0,1a0c <_svfprintf_r+0xdd8>
    19ec:	05012883          	lw	a7,80(sp)
    19f0:	000b0413          	mv	s0,s6
    19f4:	cc0ff06f          	j	eb4 <_svfprintf_r+0x280>
    19f8:	00812583          	lw	a1,8(sp)
    19fc:	0e410613          	addi	a2,sp,228
    1a00:	000a0513          	mv	a0,s4
    1a04:	7a0050ef          	jal	ra,71a4 <__ssprint_r>
    1a08:	d0050663          	beqz	a0,f14 <_svfprintf_r+0x2e0>
    1a0c:	01412583          	lw	a1,20(sp)
    1a10:	d2058c63          	beqz	a1,f48 <_svfprintf_r+0x314>
    1a14:	03012503          	lw	a0,48(sp)
    1a18:	3d9010ef          	jal	ra,35f0 <_free_r>
    1a1c:	d2cff06f          	j	f48 <_svfprintf_r+0x314>
    1a20:	000c0693          	mv	a3,s8
    1a24:	9c9ff06f          	j	13ec <_svfprintf_r+0x7b8>
    1a28:	0000fe37          	lui	t3,0xf
    1a2c:	01000513          	li	a0,16
    1a30:	0ec12583          	lw	a1,236(sp)
    1a34:	0e812603          	lw	a2,232(sp)
    1a38:	6bce0b93          	addi	s7,t3,1724 # f6bc <blanks.1>
    1a3c:	0ad55463          	bge	a0,a3,1ae4 <_svfprintf_r+0xeb0>
    1a40:	04912823          	sw	s1,80(sp)
    1a44:	00040793          	mv	a5,s0
    1a48:	000b8493          	mv	s1,s7
    1a4c:	01000f13          	li	t5,16
    1a50:	000a8b93          	mv	s7,s5
    1a54:	00700393          	li	t2,7
    1a58:	00090a93          	mv	s5,s2
    1a5c:	04512a23          	sw	t0,84(sp)
    1a60:	00068413          	mv	s0,a3
    1a64:	00088913          	mv	s2,a7
    1a68:	00c0006f          	j	1a74 <_svfprintf_r+0xe40>
    1a6c:	ff040413          	addi	s0,s0,-16
    1a70:	048f5a63          	bge	t5,s0,1ac4 <_svfprintf_r+0xe90>
    1a74:	01058593          	addi	a1,a1,16
    1a78:	00160613          	addi	a2,a2,1
    1a7c:	0097a023          	sw	s1,0(a5)
    1a80:	01e7a223          	sw	t5,4(a5)
    1a84:	0eb12623          	sw	a1,236(sp)
    1a88:	0ec12423          	sw	a2,232(sp)
    1a8c:	00878793          	addi	a5,a5,8
    1a90:	fcc3dee3          	bge	t2,a2,1a6c <_svfprintf_r+0xe38>
    1a94:	00812583          	lw	a1,8(sp)
    1a98:	0e410613          	addi	a2,sp,228
    1a9c:	000a0513          	mv	a0,s4
    1aa0:	704050ef          	jal	ra,71a4 <__ssprint_r>
    1aa4:	f60514e3          	bnez	a0,1a0c <_svfprintf_r+0xdd8>
    1aa8:	01000f13          	li	t5,16
    1aac:	ff040413          	addi	s0,s0,-16
    1ab0:	0ec12583          	lw	a1,236(sp)
    1ab4:	0e812603          	lw	a2,232(sp)
    1ab8:	000b0793          	mv	a5,s6
    1abc:	00700393          	li	t2,7
    1ac0:	fa8f4ae3          	blt	t5,s0,1a74 <_svfprintf_r+0xe40>
    1ac4:	00090893          	mv	a7,s2
    1ac8:	05412283          	lw	t0,84(sp)
    1acc:	000a8913          	mv	s2,s5
    1ad0:	000b8a93          	mv	s5,s7
    1ad4:	00048b93          	mv	s7,s1
    1ad8:	05012483          	lw	s1,80(sp)
    1adc:	00040693          	mv	a3,s0
    1ae0:	00078413          	mv	s0,a5
    1ae4:	00b685b3          	add	a1,a3,a1
    1ae8:	00160613          	addi	a2,a2,1
    1aec:	00d42223          	sw	a3,4(s0)
    1af0:	01742023          	sw	s7,0(s0)
    1af4:	0eb12623          	sw	a1,236(sp)
    1af8:	0ec12423          	sw	a2,232(sp)
    1afc:	00700693          	li	a3,7
    1b00:	00840413          	addi	s0,s0,8
    1b04:	b2c6d663          	bge	a3,a2,e30 <_svfprintf_r+0x1fc>
    1b08:	00812583          	lw	a1,8(sp)
    1b0c:	0e410613          	addi	a2,sp,228
    1b10:	000a0513          	mv	a0,s4
    1b14:	05112a23          	sw	a7,84(sp)
    1b18:	04512823          	sw	t0,80(sp)
    1b1c:	688050ef          	jal	ra,71a4 <__ssprint_r>
    1b20:	ee0516e3          	bnez	a0,1a0c <_svfprintf_r+0xdd8>
    1b24:	05412883          	lw	a7,84(sp)
    1b28:	05012283          	lw	t0,80(sp)
    1b2c:	000b0413          	mv	s0,s6
    1b30:	b00ff06f          	j	e30 <_svfprintf_r+0x1fc>
    1b34:	00812583          	lw	a1,8(sp)
    1b38:	0e410613          	addi	a2,sp,228
    1b3c:	000a0513          	mv	a0,s4
    1b40:	05112823          	sw	a7,80(sp)
    1b44:	660050ef          	jal	ra,71a4 <__ssprint_r>
    1b48:	ec0512e3          	bnez	a0,1a0c <_svfprintf_r+0xdd8>
    1b4c:	05012883          	lw	a7,80(sp)
    1b50:	000b0413          	mv	s0,s6
    1b54:	b50ff06f          	j	ea4 <_svfprintf_r+0x270>
    1b58:	0000fe37          	lui	t3,0xf
    1b5c:	01000713          	li	a4,16
    1b60:	0e812783          	lw	a5,232(sp)
    1b64:	6bce0b93          	addi	s7,t3,1724 # f6bc <blanks.1>
    1b68:	07275263          	bge	a4,s2,1bcc <_svfprintf_r+0xf98>
    1b6c:	00812c03          	lw	s8,8(sp)
    1b70:	01000993          	li	s3,16
    1b74:	00700d93          	li	s11,7
    1b78:	00c0006f          	j	1b84 <_svfprintf_r+0xf50>
    1b7c:	ff090913          	addi	s2,s2,-16
    1b80:	0529d663          	bge	s3,s2,1bcc <_svfprintf_r+0xf98>
    1b84:	01068693          	addi	a3,a3,16
    1b88:	00178793          	addi	a5,a5,1
    1b8c:	01742023          	sw	s7,0(s0)
    1b90:	01342223          	sw	s3,4(s0)
    1b94:	0ed12623          	sw	a3,236(sp)
    1b98:	0ef12423          	sw	a5,232(sp)
    1b9c:	00840413          	addi	s0,s0,8
    1ba0:	fcfddee3          	bge	s11,a5,1b7c <_svfprintf_r+0xf48>
    1ba4:	0e410613          	addi	a2,sp,228
    1ba8:	000c0593          	mv	a1,s8
    1bac:	000a0513          	mv	a0,s4
    1bb0:	5f4050ef          	jal	ra,71a4 <__ssprint_r>
    1bb4:	e4051ce3          	bnez	a0,1a0c <_svfprintf_r+0xdd8>
    1bb8:	ff090913          	addi	s2,s2,-16
    1bbc:	0ec12683          	lw	a3,236(sp)
    1bc0:	0e812783          	lw	a5,232(sp)
    1bc4:	000b0413          	mv	s0,s6
    1bc8:	fb29cee3          	blt	s3,s2,1b84 <_svfprintf_r+0xf50>
    1bcc:	012686b3          	add	a3,a3,s2
    1bd0:	00178793          	addi	a5,a5,1
    1bd4:	01742023          	sw	s7,0(s0)
    1bd8:	01242223          	sw	s2,4(s0)
    1bdc:	0ed12623          	sw	a3,236(sp)
    1be0:	0ef12423          	sw	a5,232(sp)
    1be4:	00700713          	li	a4,7
    1be8:	b0f75863          	bge	a4,a5,ef8 <_svfprintf_r+0x2c4>
    1bec:	00812583          	lw	a1,8(sp)
    1bf0:	0e410613          	addi	a2,sp,228
    1bf4:	000a0513          	mv	a0,s4
    1bf8:	5ac050ef          	jal	ra,71a4 <__ssprint_r>
    1bfc:	e00518e3          	bnez	a0,1a0c <_svfprintf_r+0xdd8>
    1c00:	0ec12683          	lw	a3,236(sp)
    1c04:	af4ff06f          	j	ef8 <_svfprintf_r+0x2c4>
    1c08:	0cc12503          	lw	a0,204(sp)
    1c0c:	04a056e3          	blez	a0,2458 <_svfprintf_r+0x1824>
    1c10:	02412783          	lw	a5,36(sp)
    1c14:	00fc8733          	add	a4,s9,a5
    1c18:	04e12823          	sw	a4,80(sp)
    1c1c:	02012703          	lw	a4,32(sp)
    1c20:	00070913          	mv	s2,a4
    1c24:	3ae7c063          	blt	a5,a4,1fc4 <_svfprintf_r+0x1390>
    1c28:	0ec12683          	lw	a3,236(sp)
    1c2c:	03205663          	blez	s2,1c58 <_svfprintf_r+0x1024>
    1c30:	0e812603          	lw	a2,232(sp)
    1c34:	012686b3          	add	a3,a3,s2
    1c38:	01942023          	sw	s9,0(s0)
    1c3c:	00160613          	addi	a2,a2,1
    1c40:	01242223          	sw	s2,4(s0)
    1c44:	0ed12623          	sw	a3,236(sp)
    1c48:	0ec12423          	sw	a2,232(sp)
    1c4c:	00700593          	li	a1,7
    1c50:	00840413          	addi	s0,s0,8
    1c54:	50c5cae3          	blt	a1,a2,2968 <_svfprintf_r+0x1d34>
    1c58:	fff94613          	not	a2,s2
    1c5c:	02012783          	lw	a5,32(sp)
    1c60:	41f65613          	srai	a2,a2,0x1f
    1c64:	00c978b3          	and	a7,s2,a2
    1c68:	41178933          	sub	s2,a5,a7
    1c6c:	4b204463          	bgtz	s2,2114 <_svfprintf_r+0x14e0>
    1c70:	02012783          	lw	a5,32(sp)
    1c74:	400c7613          	andi	a2,s8,1024
    1c78:	00fc8cb3          	add	s9,s9,a5
    1c7c:	50061663          	bnez	a2,2188 <_svfprintf_r+0x1554>
    1c80:	0cc12903          	lw	s2,204(sp)
    1c84:	02412783          	lw	a5,36(sp)
    1c88:	00f94663          	blt	s2,a5,1c94 <_svfprintf_r+0x1060>
    1c8c:	001c7613          	andi	a2,s8,1
    1c90:	500600e3          	beqz	a2,2990 <_svfprintf_r+0x1d5c>
    1c94:	03412783          	lw	a5,52(sp)
    1c98:	0e812603          	lw	a2,232(sp)
    1c9c:	03812703          	lw	a4,56(sp)
    1ca0:	00d786b3          	add	a3,a5,a3
    1ca4:	00160613          	addi	a2,a2,1
    1ca8:	00e42023          	sw	a4,0(s0)
    1cac:	00f42223          	sw	a5,4(s0)
    1cb0:	0ed12623          	sw	a3,236(sp)
    1cb4:	0ec12423          	sw	a2,232(sp)
    1cb8:	00700593          	li	a1,7
    1cbc:	00840413          	addi	s0,s0,8
    1cc0:	00c5d463          	bge	a1,a2,1cc8 <_svfprintf_r+0x1094>
    1cc4:	3580106f          	j	301c <_svfprintf_r+0x23e8>
    1cc8:	02412783          	lw	a5,36(sp)
    1ccc:	41278933          	sub	s2,a5,s2
    1cd0:	05012783          	lw	a5,80(sp)
    1cd4:	419789b3          	sub	s3,a5,s9
    1cd8:	01395463          	bge	s2,s3,1ce0 <_svfprintf_r+0x10ac>
    1cdc:	00090993          	mv	s3,s2
    1ce0:	03305863          	blez	s3,1d10 <_svfprintf_r+0x10dc>
    1ce4:	0e812783          	lw	a5,232(sp)
    1ce8:	013686b3          	add	a3,a3,s3
    1cec:	01942023          	sw	s9,0(s0)
    1cf0:	00178793          	addi	a5,a5,1
    1cf4:	01342223          	sw	s3,4(s0)
    1cf8:	0ed12623          	sw	a3,236(sp)
    1cfc:	0ef12423          	sw	a5,232(sp)
    1d00:	00700613          	li	a2,7
    1d04:	00840413          	addi	s0,s0,8
    1d08:	00f65463          	bge	a2,a5,1d10 <_svfprintf_r+0x10dc>
    1d0c:	3800106f          	j	308c <_svfprintf_r+0x2458>
    1d10:	fff9c793          	not	a5,s3
    1d14:	41f7d793          	srai	a5,a5,0x1f
    1d18:	00f9f9b3          	and	s3,s3,a5
    1d1c:	41390933          	sub	s2,s2,s3
    1d20:	9d205463          	blez	s2,ee8 <_svfprintf_r+0x2b4>
    1d24:	0000fe37          	lui	t3,0xf
    1d28:	01000613          	li	a2,16
    1d2c:	0e812783          	lw	a5,232(sp)
    1d30:	6ace0b93          	addi	s7,t3,1708 # f6ac <zeroes.0>
    1d34:	01265ae3          	bge	a2,s2,2548 <_svfprintf_r+0x1914>
    1d38:	00812c83          	lw	s9,8(sp)
    1d3c:	01000993          	li	s3,16
    1d40:	00700d93          	li	s11,7
    1d44:	00c0006f          	j	1d50 <_svfprintf_r+0x111c>
    1d48:	ff090913          	addi	s2,s2,-16
    1d4c:	7f29de63          	bge	s3,s2,2548 <_svfprintf_r+0x1914>
    1d50:	01068693          	addi	a3,a3,16
    1d54:	00178793          	addi	a5,a5,1
    1d58:	01742023          	sw	s7,0(s0)
    1d5c:	01342223          	sw	s3,4(s0)
    1d60:	0ed12623          	sw	a3,236(sp)
    1d64:	0ef12423          	sw	a5,232(sp)
    1d68:	00840413          	addi	s0,s0,8
    1d6c:	fcfddee3          	bge	s11,a5,1d48 <_svfprintf_r+0x1114>
    1d70:	0e410613          	addi	a2,sp,228
    1d74:	000c8593          	mv	a1,s9
    1d78:	000a0513          	mv	a0,s4
    1d7c:	428050ef          	jal	ra,71a4 <__ssprint_r>
    1d80:	c80516e3          	bnez	a0,1a0c <_svfprintf_r+0xdd8>
    1d84:	0ec12683          	lw	a3,236(sp)
    1d88:	0e812783          	lw	a5,232(sp)
    1d8c:	000b0413          	mv	s0,s6
    1d90:	fb9ff06f          	j	1d48 <_svfprintf_r+0x1114>
    1d94:	001c7693          	andi	a3,s8,1
    1d98:	ca069a63          	bnez	a3,124c <_svfprintf_r+0x618>
    1d9c:	0e812783          	lw	a5,232(sp)
    1da0:	0ec12683          	lw	a3,236(sp)
    1da4:	01942023          	sw	s9,0(s0)
    1da8:	00178913          	addi	s2,a5,1
    1dac:	00168d93          	addi	s11,a3,1
    1db0:	00c42223          	sw	a2,4(s0)
    1db4:	0fb12623          	sw	s11,236(sp)
    1db8:	0f212423          	sw	s2,232(sp)
    1dbc:	00700793          	li	a5,7
    1dc0:	d527da63          	bge	a5,s2,1314 <_svfprintf_r+0x6e0>
    1dc4:	00812583          	lw	a1,8(sp)
    1dc8:	0e410613          	addi	a2,sp,228
    1dcc:	000a0513          	mv	a0,s4
    1dd0:	3d4050ef          	jal	ra,71a4 <__ssprint_r>
    1dd4:	c2051ce3          	bnez	a0,1a0c <_svfprintf_r+0xdd8>
    1dd8:	0ec12d83          	lw	s11,236(sp)
    1ddc:	0e812903          	lw	s2,232(sp)
    1de0:	000b0993          	mv	s3,s6
    1de4:	d30ff06f          	j	1314 <_svfprintf_r+0x6e0>
    1de8:	02412703          	lw	a4,36(sp)
    1dec:	00100793          	li	a5,1
    1df0:	d2e7d263          	bge	a5,a4,1314 <_svfprintf_r+0x6e0>
    1df4:	0000fe37          	lui	t3,0xf
    1df8:	01100793          	li	a5,17
    1dfc:	6ace0b93          	addi	s7,t3,1708 # f6ac <zeroes.0>
    1e00:	04e7d2e3          	bge	a5,a4,2644 <_svfprintf_r+0x1a10>
    1e04:	000b8713          	mv	a4,s7
    1e08:	01000793          	li	a5,16
    1e0c:	000a8b93          	mv	s7,s5
    1e10:	00700c93          	li	s9,7
    1e14:	00048a93          	mv	s5,s1
    1e18:	00070493          	mv	s1,a4
    1e1c:	00c0006f          	j	1e28 <_svfprintf_r+0x11f4>
    1e20:	ff040413          	addi	s0,s0,-16
    1e24:	0087d8e3          	bge	a5,s0,2634 <_svfprintf_r+0x1a00>
    1e28:	010d8d93          	addi	s11,s11,16
    1e2c:	00190913          	addi	s2,s2,1
    1e30:	0099a023          	sw	s1,0(s3)
    1e34:	00f9a223          	sw	a5,4(s3)
    1e38:	0fb12623          	sw	s11,236(sp)
    1e3c:	0f212423          	sw	s2,232(sp)
    1e40:	00898993          	addi	s3,s3,8
    1e44:	fd2cdee3          	bge	s9,s2,1e20 <_svfprintf_r+0x11ec>
    1e48:	00812583          	lw	a1,8(sp)
    1e4c:	0e410613          	addi	a2,sp,228
    1e50:	000a0513          	mv	a0,s4
    1e54:	350050ef          	jal	ra,71a4 <__ssprint_r>
    1e58:	ba051ae3          	bnez	a0,1a0c <_svfprintf_r+0xdd8>
    1e5c:	0ec12d83          	lw	s11,236(sp)
    1e60:	0e812903          	lw	s2,232(sp)
    1e64:	000b0993          	mv	s3,s6
    1e68:	01000793          	li	a5,16
    1e6c:	fb5ff06f          	j	1e20 <_svfprintf_r+0x11ec>
    1e70:	01812703          	lw	a4,24(sp)
    1e74:	0106f793          	andi	a5,a3,16
    1e78:	00072d83          	lw	s11,0(a4)
    1e7c:	00470713          	addi	a4,a4,4
    1e80:	00e12c23          	sw	a4,24(sp)
    1e84:	02079663          	bnez	a5,1eb0 <_svfprintf_r+0x127c>
    1e88:	0406f793          	andi	a5,a3,64
    1e8c:	00078c63          	beqz	a5,1ea4 <_svfprintf_r+0x1270>
    1e90:	010d9d93          	slli	s11,s11,0x10
    1e94:	010ddd93          	srli	s11,s11,0x10
    1e98:	00000913          	li	s2,0
    1e9c:	00100613          	li	a2,1
    1ea0:	a1cff06f          	j	10bc <_svfprintf_r+0x488>
    1ea4:	2006f793          	andi	a5,a3,512
    1ea8:	00078463          	beqz	a5,1eb0 <_svfprintf_r+0x127c>
    1eac:	0ffdfd93          	zext.b	s11,s11
    1eb0:	00000913          	li	s2,0
    1eb4:	00100613          	li	a2,1
    1eb8:	a04ff06f          	j	10bc <_svfprintf_r+0x488>
    1ebc:	00000913          	li	s2,0
    1ec0:	1b010c93          	addi	s9,sp,432
    1ec4:	99cff06f          	j	1060 <_svfprintf_r+0x42c>
    1ec8:	00812583          	lw	a1,8(sp)
    1ecc:	0e410613          	addi	a2,sp,228
    1ed0:	000a0513          	mv	a0,s4
    1ed4:	2d0050ef          	jal	ra,71a4 <__ssprint_r>
    1ed8:	b2051ae3          	bnez	a0,1a0c <_svfprintf_r+0xdd8>
    1edc:	0ec12683          	lw	a3,236(sp)
    1ee0:	0e812903          	lw	s2,232(sp)
    1ee4:	000b0993          	mv	s3,s6
    1ee8:	b90ff06f          	j	1278 <_svfprintf_r+0x644>
    1eec:	00812583          	lw	a1,8(sp)
    1ef0:	0e410613          	addi	a2,sp,228
    1ef4:	000a0513          	mv	a0,s4
    1ef8:	2ac050ef          	jal	ra,71a4 <__ssprint_r>
    1efc:	b00518e3          	bnez	a0,1a0c <_svfprintf_r+0xdd8>
    1f00:	0ec12d83          	lw	s11,236(sp)
    1f04:	0e812903          	lw	s2,232(sp)
    1f08:	000b0993          	mv	s3,s6
    1f0c:	b98ff06f          	j	12a4 <_svfprintf_r+0x670>
    1f10:	001c7793          	andi	a5,s8,1
    1f14:	00079463          	bnez	a5,1f1c <_svfprintf_r+0x12e8>
    1f18:	fd1fe06f          	j	ee8 <_svfprintf_r+0x2b4>
    1f1c:	ff4ff06f          	j	1710 <_svfprintf_r+0xadc>
    1f20:	0004c883          	lbu	a7,0(s1)
    1f24:	00f12c23          	sw	a5,24(sp)
    1f28:	e6dfe06f          	j	d94 <_svfprintf_r+0x160>
    1f2c:	200c7793          	andi	a5,s8,512
    1f30:	280792e3          	bnez	a5,29b4 <_svfprintf_r+0x1d80>
    1f34:	41fdd913          	srai	s2,s11,0x1f
    1f38:	00090793          	mv	a5,s2
    1f3c:	8dcff06f          	j	1018 <_svfprintf_r+0x3e4>
    1f40:	200c7793          	andi	a5,s8,512
    1f44:	280792e3          	bnez	a5,29c8 <_svfprintf_r+0x1d94>
    1f48:	00000913          	li	s2,0
    1f4c:	968ff06f          	j	10b4 <_svfprintf_r+0x480>
    1f50:	01812783          	lw	a5,24(sp)
    1f54:	0007a683          	lw	a3,0(a5)
    1f58:	00478793          	addi	a5,a5,4
    1f5c:	00f12c23          	sw	a5,24(sp)
    1f60:	0006a803          	lw	a6,0(a3)
    1f64:	0046a583          	lw	a1,4(a3)
    1f68:	0086a603          	lw	a2,8(a3)
    1f6c:	00c6a683          	lw	a3,12(a3)
    1f70:	9fcff06f          	j	116c <_svfprintf_r+0x538>
    1f74:	010c7793          	andi	a5,s8,16
    1f78:	68079463          	bnez	a5,2600 <_svfprintf_r+0x19cc>
    1f7c:	040c7793          	andi	a5,s8,64
    1f80:	24079ae3          	bnez	a5,29d4 <_svfprintf_r+0x1da0>
    1f84:	200c7713          	andi	a4,s8,512
    1f88:	66070c63          	beqz	a4,2600 <_svfprintf_r+0x19cc>
    1f8c:	01812783          	lw	a5,24(sp)
    1f90:	01012703          	lw	a4,16(sp)
    1f94:	0007a783          	lw	a5,0(a5)
    1f98:	00e78023          	sb	a4,0(a5)
    1f9c:	eacff06f          	j	1648 <_svfprintf_r+0xa14>
    1fa0:	04012783          	lw	a5,64(sp)
    1fa4:	0004c883          	lbu	a7,0(s1)
    1fa8:	00079463          	bnez	a5,1fb0 <_svfprintf_r+0x137c>
    1fac:	de9fe06f          	j	d94 <_svfprintf_r+0x160>
    1fb0:	0007c783          	lbu	a5,0(a5)
    1fb4:	00079463          	bnez	a5,1fbc <_svfprintf_r+0x1388>
    1fb8:	dddfe06f          	j	d94 <_svfprintf_r+0x160>
    1fbc:	400c6c13          	ori	s8,s8,1024
    1fc0:	dd5fe06f          	j	d94 <_svfprintf_r+0x160>
    1fc4:	00078913          	mv	s2,a5
    1fc8:	0ec12683          	lw	a3,236(sp)
    1fcc:	c72042e3          	bgtz	s2,1c30 <_svfprintf_r+0xffc>
    1fd0:	c89ff06f          	j	1c58 <_svfprintf_r+0x1024>
    1fd4:	86099c63          	bnez	s3,104c <_svfprintf_r+0x418>
    1fd8:	00000913          	li	s2,0
    1fdc:	00068c13          	mv	s8,a3
    1fe0:	1b010c93          	addi	s9,sp,432
    1fe4:	87cff06f          	j	1060 <_svfprintf_r+0x42c>
    1fe8:	0000f7b7          	lui	a5,0xf
    1fec:	48878793          	addi	a5,a5,1160 # f488 <hex_symbols.0+0x34>
    1ff0:	02f12e23          	sw	a5,60(sp)
    1ff4:	020c7793          	andi	a5,s8,32
    1ff8:	34078063          	beqz	a5,2338 <_svfprintf_r+0x1704>
    1ffc:	01812783          	lw	a5,24(sp)
    2000:	00778b93          	addi	s7,a5,7
    2004:	ff8bfb93          	andi	s7,s7,-8
    2008:	000bad83          	lw	s11,0(s7)
    200c:	004ba903          	lw	s2,4(s7)
    2010:	008b8793          	addi	a5,s7,8
    2014:	00f12c23          	sw	a5,24(sp)
    2018:	001c7793          	andi	a5,s8,1
    201c:	00078e63          	beqz	a5,2038 <_svfprintf_r+0x1404>
    2020:	012de7b3          	or	a5,s11,s2
    2024:	00078a63          	beqz	a5,2038 <_svfprintf_r+0x1404>
    2028:	03000793          	li	a5,48
    202c:	0cf10423          	sb	a5,200(sp)
    2030:	0d1104a3          	sb	a7,201(sp)
    2034:	002c6c13          	ori	s8,s8,2
    2038:	bffc7693          	andi	a3,s8,-1025
    203c:	00200613          	li	a2,2
    2040:	87cff06f          	j	10bc <_svfprintf_r+0x488>
    2044:	000c0693          	mv	a3,s8
    2048:	d6cff06f          	j	15b4 <_svfprintf_r+0x980>
    204c:	0000f7b7          	lui	a5,0xf
    2050:	47478793          	addi	a5,a5,1140 # f474 <hex_symbols.0+0x20>
    2054:	02f12e23          	sw	a5,60(sp)
    2058:	f9dff06f          	j	1ff4 <_svfprintf_r+0x13c0>
    205c:	0014c883          	lbu	a7,1(s1)
    2060:	200c6c13          	ori	s8,s8,512
    2064:	00148493          	addi	s1,s1,1
    2068:	d2dfe06f          	j	d94 <_svfprintf_r+0x160>
    206c:	0014c883          	lbu	a7,1(s1)
    2070:	020c6c13          	ori	s8,s8,32
    2074:	00148493          	addi	s1,s1,1
    2078:	d1dfe06f          	j	d94 <_svfprintf_r+0x160>
    207c:	00812583          	lw	a1,8(sp)
    2080:	0e410613          	addi	a2,sp,228
    2084:	000a0513          	mv	a0,s4
    2088:	11c050ef          	jal	ra,71a4 <__ssprint_r>
    208c:	980510e3          	bnez	a0,1a0c <_svfprintf_r+0xdd8>
    2090:	0ec12683          	lw	a3,236(sp)
    2094:	000b0413          	mv	s0,s6
    2098:	ea8ff06f          	j	1740 <_svfprintf_r+0xb0c>
    209c:	03012503          	lw	a0,48(sp)
    20a0:	04000593          	li	a1,64
    20a4:	508040ef          	jal	ra,65ac <_malloc_r>
    20a8:	00812783          	lw	a5,8(sp)
    20ac:	00a7a023          	sw	a0,0(a5)
    20b0:	00a7a823          	sw	a0,16(a5)
    20b4:	00051463          	bnez	a0,20bc <_svfprintf_r+0x1488>
    20b8:	1a00106f          	j	3258 <_svfprintf_r+0x2624>
    20bc:	00812703          	lw	a4,8(sp)
    20c0:	04000793          	li	a5,64
    20c4:	00f72a23          	sw	a5,20(a4)
    20c8:	bf9fe06f          	j	cc0 <_svfprintf_r+0x8c>
    20cc:	000c8513          	mv	a0,s9
    20d0:	05112823          	sw	a7,80(sp)
    20d4:	799040ef          	jal	ra,706c <strlen>
    20d8:	0c714683          	lbu	a3,199(sp)
    20dc:	fff54813          	not	a6,a0
    20e0:	41f85813          	srai	a6,a6,0x1f
    20e4:	01712c23          	sw	s7,24(sp)
    20e8:	00012a23          	sw	zero,20(sp)
    20ec:	02012423          	sw	zero,40(sp)
    20f0:	02012623          	sw	zero,44(sp)
    20f4:	02012023          	sw	zero,32(sp)
    20f8:	05012883          	lw	a7,80(sp)
    20fc:	00050913          	mv	s2,a0
    2100:	01057ab3          	and	s5,a0,a6
    2104:	00000993          	li	s3,0
    2108:	00068463          	beqz	a3,2110 <_svfprintf_r+0x14dc>
    210c:	f79fe06f          	j	1084 <_svfprintf_r+0x450>
    2110:	d05fe06f          	j	e14 <_svfprintf_r+0x1e0>
    2114:	0000fe37          	lui	t3,0xf
    2118:	01000593          	li	a1,16
    211c:	0e812603          	lw	a2,232(sp)
    2120:	6ace0b93          	addi	s7,t3,1708 # f6ac <zeroes.0>
    2124:	7b25da63          	bge	a1,s2,28d8 <_svfprintf_r+0x1ca4>
    2128:	00812d83          	lw	s11,8(sp)
    212c:	01000e93          	li	t4,16
    2130:	00700993          	li	s3,7
    2134:	00c0006f          	j	2140 <_svfprintf_r+0x150c>
    2138:	ff090913          	addi	s2,s2,-16
    213c:	792ede63          	bge	t4,s2,28d8 <_svfprintf_r+0x1ca4>
    2140:	01068693          	addi	a3,a3,16
    2144:	00160613          	addi	a2,a2,1
    2148:	01742023          	sw	s7,0(s0)
    214c:	01d42223          	sw	t4,4(s0)
    2150:	0ed12623          	sw	a3,236(sp)
    2154:	0ec12423          	sw	a2,232(sp)
    2158:	00840413          	addi	s0,s0,8
    215c:	fcc9dee3          	bge	s3,a2,2138 <_svfprintf_r+0x1504>
    2160:	0e410613          	addi	a2,sp,228
    2164:	000d8593          	mv	a1,s11
    2168:	000a0513          	mv	a0,s4
    216c:	038050ef          	jal	ra,71a4 <__ssprint_r>
    2170:	88051ee3          	bnez	a0,1a0c <_svfprintf_r+0xdd8>
    2174:	0ec12683          	lw	a3,236(sp)
    2178:	0e812603          	lw	a2,232(sp)
    217c:	000b0413          	mv	s0,s6
    2180:	01000e93          	li	t4,16
    2184:	fb5ff06f          	j	2138 <_svfprintf_r+0x1504>
    2188:	02c12d83          	lw	s11,44(sp)
    218c:	0000feb7          	lui	t4,0xf
    2190:	04912a23          	sw	s1,84(sp)
    2194:	05812c23          	sw	s8,88(sp)
    2198:	05a12e23          	sw	s10,92(sp)
    219c:	000c8d13          	mv	s10,s9
    21a0:	02812c83          	lw	s9,40(sp)
    21a4:	03512423          	sw	s5,40(sp)
    21a8:	00040613          	mv	a2,s0
    21ac:	04012c03          	lw	s8,64(sp)
    21b0:	04c12403          	lw	s0,76(sp)
    21b4:	00812483          	lw	s1,8(sp)
    21b8:	00700993          	li	s3,7
    21bc:	01000b93          	li	s7,16
    21c0:	6ace8913          	addi	s2,t4,1708 # f6ac <zeroes.0>
    21c4:	080d8863          	beqz	s11,2254 <_svfprintf_r+0x1620>
    21c8:	160c8263          	beqz	s9,232c <_svfprintf_r+0x16f8>
    21cc:	fffc8c93          	addi	s9,s9,-1
    21d0:	04812783          	lw	a5,72(sp)
    21d4:	008686b3          	add	a3,a3,s0
    21d8:	00862223          	sw	s0,4(a2)
    21dc:	00f62023          	sw	a5,0(a2)
    21e0:	0e812783          	lw	a5,232(sp)
    21e4:	0ed12623          	sw	a3,236(sp)
    21e8:	00860613          	addi	a2,a2,8
    21ec:	00178793          	addi	a5,a5,1
    21f0:	0ef12423          	sw	a5,232(sp)
    21f4:	16f9ca63          	blt	s3,a5,2368 <_svfprintf_r+0x1734>
    21f8:	05012783          	lw	a5,80(sp)
    21fc:	000c4703          	lbu	a4,0(s8)
    2200:	41a78ab3          	sub	s5,a5,s10
    2204:	01575463          	bge	a4,s5,220c <_svfprintf_r+0x15d8>
    2208:	00070a93          	mv	s5,a4
    220c:	03505663          	blez	s5,2238 <_svfprintf_r+0x1604>
    2210:	0e812703          	lw	a4,232(sp)
    2214:	015686b3          	add	a3,a3,s5
    2218:	01a62023          	sw	s10,0(a2)
    221c:	00170713          	addi	a4,a4,1
    2220:	01562223          	sw	s5,4(a2)
    2224:	0ed12623          	sw	a3,236(sp)
    2228:	0ee12423          	sw	a4,232(sp)
    222c:	32e9c663          	blt	s3,a4,2558 <_svfprintf_r+0x1924>
    2230:	000c4703          	lbu	a4,0(s8)
    2234:	00860613          	addi	a2,a2,8
    2238:	fffac593          	not	a1,s5
    223c:	41f5d593          	srai	a1,a1,0x1f
    2240:	00baf7b3          	and	a5,s5,a1
    2244:	40f70ab3          	sub	s5,a4,a5
    2248:	03504e63          	bgtz	s5,2284 <_svfprintf_r+0x1650>
    224c:	00ed0d33          	add	s10,s10,a4
    2250:	f60d9ce3          	bnez	s11,21c8 <_svfprintf_r+0x1594>
    2254:	f60c9ce3          	bnez	s9,21cc <_svfprintf_r+0x1598>
    2258:	05012783          	lw	a5,80(sp)
    225c:	05812023          	sw	s8,64(sp)
    2260:	000d0c93          	mv	s9,s10
    2264:	05412483          	lw	s1,84(sp)
    2268:	05812c03          	lw	s8,88(sp)
    226c:	05c12d03          	lw	s10,92(sp)
    2270:	02812a83          	lw	s5,40(sp)
    2274:	00060413          	mv	s0,a2
    2278:	a197f4e3          	bgeu	a5,s9,1c80 <_svfprintf_r+0x104c>
    227c:	00078c93          	mv	s9,a5
    2280:	a01ff06f          	j	1c80 <_svfprintf_r+0x104c>
    2284:	0000f5b7          	lui	a1,0xf
    2288:	0e812703          	lw	a4,232(sp)
    228c:	6ac58593          	addi	a1,a1,1708 # f6ac <zeroes.0>
    2290:	075bd863          	bge	s7,s5,2300 <_svfprintf_r+0x16cc>
    2294:	02812023          	sw	s0,32(sp)
    2298:	000a8413          	mv	s0,s5
    229c:	00090a93          	mv	s5,s2
    22a0:	00c0006f          	j	22ac <_svfprintf_r+0x1678>
    22a4:	ff040413          	addi	s0,s0,-16
    22a8:	048bd663          	bge	s7,s0,22f4 <_svfprintf_r+0x16c0>
    22ac:	01068693          	addi	a3,a3,16
    22b0:	00170713          	addi	a4,a4,1
    22b4:	01262023          	sw	s2,0(a2)
    22b8:	01762223          	sw	s7,4(a2)
    22bc:	0ed12623          	sw	a3,236(sp)
    22c0:	0ee12423          	sw	a4,232(sp)
    22c4:	00860613          	addi	a2,a2,8
    22c8:	fce9dee3          	bge	s3,a4,22a4 <_svfprintf_r+0x1670>
    22cc:	0e410613          	addi	a2,sp,228
    22d0:	00048593          	mv	a1,s1
    22d4:	000a0513          	mv	a0,s4
    22d8:	6cd040ef          	jal	ra,71a4 <__ssprint_r>
    22dc:	f2051863          	bnez	a0,1a0c <_svfprintf_r+0xdd8>
    22e0:	ff040413          	addi	s0,s0,-16
    22e4:	0ec12683          	lw	a3,236(sp)
    22e8:	0e812703          	lw	a4,232(sp)
    22ec:	000b0613          	mv	a2,s6
    22f0:	fa8bcee3          	blt	s7,s0,22ac <_svfprintf_r+0x1678>
    22f4:	000a8593          	mv	a1,s5
    22f8:	00040a93          	mv	s5,s0
    22fc:	02012403          	lw	s0,32(sp)
    2300:	00da86b3          	add	a3,s5,a3
    2304:	00170713          	addi	a4,a4,1
    2308:	00b62023          	sw	a1,0(a2)
    230c:	01562223          	sw	s5,4(a2)
    2310:	0ed12623          	sw	a3,236(sp)
    2314:	0ee12423          	sw	a4,232(sp)
    2318:	4ce9c6e3          	blt	s3,a4,2fe4 <_svfprintf_r+0x23b0>
    231c:	000c4703          	lbu	a4,0(s8)
    2320:	00860613          	addi	a2,a2,8
    2324:	00ed0d33          	add	s10,s10,a4
    2328:	f29ff06f          	j	2250 <_svfprintf_r+0x161c>
    232c:	fffc0c13          	addi	s8,s8,-1
    2330:	fffd8d93          	addi	s11,s11,-1
    2334:	e9dff06f          	j	21d0 <_svfprintf_r+0x159c>
    2338:	01812703          	lw	a4,24(sp)
    233c:	010c7793          	andi	a5,s8,16
    2340:	00072d83          	lw	s11,0(a4)
    2344:	00470713          	addi	a4,a4,4
    2348:	00e12c23          	sw	a4,24(sp)
    234c:	04079263          	bnez	a5,2390 <_svfprintf_r+0x175c>
    2350:	040c7793          	andi	a5,s8,64
    2354:	02078a63          	beqz	a5,2388 <_svfprintf_r+0x1754>
    2358:	010d9d93          	slli	s11,s11,0x10
    235c:	010ddd93          	srli	s11,s11,0x10
    2360:	00000913          	li	s2,0
    2364:	cb5ff06f          	j	2018 <_svfprintf_r+0x13e4>
    2368:	0e410613          	addi	a2,sp,228
    236c:	00048593          	mv	a1,s1
    2370:	000a0513          	mv	a0,s4
    2374:	631040ef          	jal	ra,71a4 <__ssprint_r>
    2378:	e8051a63          	bnez	a0,1a0c <_svfprintf_r+0xdd8>
    237c:	0ec12683          	lw	a3,236(sp)
    2380:	000b0613          	mv	a2,s6
    2384:	e75ff06f          	j	21f8 <_svfprintf_r+0x15c4>
    2388:	200c7793          	andi	a5,s8,512
    238c:	60079e63          	bnez	a5,29a8 <_svfprintf_r+0x1d74>
    2390:	00000913          	li	s2,0
    2394:	c85ff06f          	j	2018 <_svfprintf_r+0x13e4>
    2398:	1b010c93          	addi	s9,sp,432
    239c:	00912a23          	sw	s1,20(sp)
    23a0:	4006fb93          	andi	s7,a3,1024
    23a4:	000c8493          	mv	s1,s9
    23a8:	00000c13          	li	s8,0
    23ac:	000a0c93          	mv	s9,s4
    23b0:	0ff00a93          	li	s5,255
    23b4:	00040a13          	mv	s4,s0
    23b8:	03112023          	sw	a7,32(sp)
    23bc:	04012403          	lw	s0,64(sp)
    23c0:	02d12423          	sw	a3,40(sp)
    23c4:	0240006f          	j	23e8 <_svfprintf_r+0x17b4>
    23c8:	00a00613          	li	a2,10
    23cc:	00000693          	li	a3,0
    23d0:	000d8513          	mv	a0,s11
    23d4:	00090593          	mv	a1,s2
    23d8:	784080ef          	jal	ra,ab5c <__udivdi3>
    23dc:	42090ae3          	beqz	s2,3010 <_svfprintf_r+0x23dc>
    23e0:	00050d93          	mv	s11,a0
    23e4:	00058913          	mv	s2,a1
    23e8:	00a00613          	li	a2,10
    23ec:	00000693          	li	a3,0
    23f0:	000d8513          	mv	a0,s11
    23f4:	00090593          	mv	a1,s2
    23f8:	529080ef          	jal	ra,b120 <__umoddi3>
    23fc:	03050513          	addi	a0,a0,48
    2400:	fea48fa3          	sb	a0,-1(s1)
    2404:	001c0c13          	addi	s8,s8,1
    2408:	fff48493          	addi	s1,s1,-1
    240c:	fa0b8ee3          	beqz	s7,23c8 <_svfprintf_r+0x1794>
    2410:	00044703          	lbu	a4,0(s0)
    2414:	faec1ae3          	bne	s8,a4,23c8 <_svfprintf_r+0x1794>
    2418:	fb5c08e3          	beq	s8,s5,23c8 <_svfprintf_r+0x1794>
    241c:	50091063          	bnez	s2,291c <_svfprintf_r+0x1ce8>
    2420:	00900713          	li	a4,9
    2424:	4fb76c63          	bltu	a4,s11,291c <_svfprintf_r+0x1ce8>
    2428:	02812683          	lw	a3,40(sp)
    242c:	04812023          	sw	s0,64(sp)
    2430:	1b010793          	addi	a5,sp,432
    2434:	000a0413          	mv	s0,s4
    2438:	000c8a13          	mv	s4,s9
    243c:	00048c93          	mv	s9,s1
    2440:	03812223          	sw	s8,36(sp)
    2444:	02012883          	lw	a7,32(sp)
    2448:	01412483          	lw	s1,20(sp)
    244c:	41978933          	sub	s2,a5,s9
    2450:	00068c13          	mv	s8,a3
    2454:	c0dfe06f          	j	1060 <_svfprintf_r+0x42c>
    2458:	0ec12683          	lw	a3,236(sp)
    245c:	0e812603          	lw	a2,232(sp)
    2460:	0000f5b7          	lui	a1,0xf
    2464:	4a458593          	addi	a1,a1,1188 # f4a4 <hex_symbols.0+0x50>
    2468:	00b42023          	sw	a1,0(s0)
    246c:	00168693          	addi	a3,a3,1
    2470:	00100593          	li	a1,1
    2474:	00160613          	addi	a2,a2,1
    2478:	00b42223          	sw	a1,4(s0)
    247c:	0ed12623          	sw	a3,236(sp)
    2480:	0ec12423          	sw	a2,232(sp)
    2484:	00700593          	li	a1,7
    2488:	00840413          	addi	s0,s0,8
    248c:	06c5cc63          	blt	a1,a2,2504 <_svfprintf_r+0x18d0>
    2490:	1c051263          	bnez	a0,2654 <_svfprintf_r+0x1a20>
    2494:	02412783          	lw	a5,36(sp)
    2498:	001c7613          	andi	a2,s8,1
    249c:	00f66633          	or	a2,a2,a5
    24a0:	00061463          	bnez	a2,24a8 <_svfprintf_r+0x1874>
    24a4:	a45fe06f          	j	ee8 <_svfprintf_r+0x2b4>
    24a8:	03412783          	lw	a5,52(sp)
    24ac:	0e812603          	lw	a2,232(sp)
    24b0:	03812703          	lw	a4,56(sp)
    24b4:	00d786b3          	add	a3,a5,a3
    24b8:	00160613          	addi	a2,a2,1
    24bc:	00e42023          	sw	a4,0(s0)
    24c0:	00f42223          	sw	a5,4(s0)
    24c4:	0ed12623          	sw	a3,236(sp)
    24c8:	0ec12423          	sw	a2,232(sp)
    24cc:	00700593          	li	a1,7
    24d0:	52c5ce63          	blt	a1,a2,2a0c <_svfprintf_r+0x1dd8>
    24d4:	00840413          	addi	s0,s0,8
    24d8:	02412783          	lw	a5,36(sp)
    24dc:	00160613          	addi	a2,a2,1
    24e0:	01942023          	sw	s9,0(s0)
    24e4:	00d786b3          	add	a3,a5,a3
    24e8:	00f42223          	sw	a5,4(s0)
    24ec:	0ed12623          	sw	a3,236(sp)
    24f0:	0ec12423          	sw	a2,232(sp)
    24f4:	00700793          	li	a5,7
    24f8:	00c7c463          	blt	a5,a2,2500 <_svfprintf_r+0x18cc>
    24fc:	9e9fe06f          	j	ee4 <_svfprintf_r+0x2b0>
    2500:	e41fe06f          	j	1340 <_svfprintf_r+0x70c>
    2504:	00812583          	lw	a1,8(sp)
    2508:	0e410613          	addi	a2,sp,228
    250c:	000a0513          	mv	a0,s4
    2510:	495040ef          	jal	ra,71a4 <__ssprint_r>
    2514:	ce051c63          	bnez	a0,1a0c <_svfprintf_r+0xdd8>
    2518:	0cc12503          	lw	a0,204(sp)
    251c:	0ec12683          	lw	a3,236(sp)
    2520:	000b0413          	mv	s0,s6
    2524:	f6dff06f          	j	2490 <_svfprintf_r+0x185c>
    2528:	00812583          	lw	a1,8(sp)
    252c:	0e410613          	addi	a2,sp,228
    2530:	000a0513          	mv	a0,s4
    2534:	471040ef          	jal	ra,71a4 <__ssprint_r>
    2538:	cc051a63          	bnez	a0,1a0c <_svfprintf_r+0xdd8>
    253c:	0ec12683          	lw	a3,236(sp)
    2540:	000b0413          	mv	s0,s6
    2544:	9c0ff06f          	j	1704 <_svfprintf_r+0xad0>
    2548:	012686b3          	add	a3,a3,s2
    254c:	00178793          	addi	a5,a5,1
    2550:	01742023          	sw	s7,0(s0)
    2554:	97dfe06f          	j	ed0 <_svfprintf_r+0x29c>
    2558:	0e410613          	addi	a2,sp,228
    255c:	00048593          	mv	a1,s1
    2560:	000a0513          	mv	a0,s4
    2564:	441040ef          	jal	ra,71a4 <__ssprint_r>
    2568:	ca051263          	bnez	a0,1a0c <_svfprintf_r+0xdd8>
    256c:	000c4703          	lbu	a4,0(s8)
    2570:	0ec12683          	lw	a3,236(sp)
    2574:	000b0613          	mv	a2,s6
    2578:	cc1ff06f          	j	2238 <_svfprintf_r+0x1604>
    257c:	0f012783          	lw	a5,240(sp)
    2580:	0a010593          	addi	a1,sp,160
    2584:	0b010513          	addi	a0,sp,176
    2588:	0af12823          	sw	a5,176(sp)
    258c:	0f412783          	lw	a5,244(sp)
    2590:	0a012023          	sw	zero,160(sp)
    2594:	0a012223          	sw	zero,164(sp)
    2598:	0af12a23          	sw	a5,180(sp)
    259c:	0f812783          	lw	a5,248(sp)
    25a0:	0a012423          	sw	zero,168(sp)
    25a4:	0a012623          	sw	zero,172(sp)
    25a8:	0af12c23          	sw	a5,184(sp)
    25ac:	0fc12783          	lw	a5,252(sp)
    25b0:	0af12e23          	sw	a5,188(sp)
    25b4:	131090ef          	jal	ra,bee4 <__letf2>
    25b8:	01412883          	lw	a7,20(sp)
    25bc:	280544e3          	bltz	a0,3044 <_svfprintf_r+0x2410>
    25c0:	0c714683          	lbu	a3,199(sp)
    25c4:	04700793          	li	a5,71
    25c8:	3917da63          	bge	a5,a7,295c <_svfprintf_r+0x1d28>
    25cc:	0000f7b7          	lui	a5,0xf
    25d0:	46878c93          	addi	s9,a5,1128 # f468 <hex_symbols.0+0x14>
    25d4:	00012a23          	sw	zero,20(sp)
    25d8:	02012423          	sw	zero,40(sp)
    25dc:	02012623          	sw	zero,44(sp)
    25e0:	02012023          	sw	zero,32(sp)
    25e4:	f7fc7c13          	andi	s8,s8,-129
    25e8:	00300a93          	li	s5,3
    25ec:	00300913          	li	s2,3
    25f0:	00000993          	li	s3,0
    25f4:	00068463          	beqz	a3,25fc <_svfprintf_r+0x19c8>
    25f8:	a8dfe06f          	j	1084 <_svfprintf_r+0x450>
    25fc:	819fe06f          	j	e14 <_svfprintf_r+0x1e0>
    2600:	01812783          	lw	a5,24(sp)
    2604:	01012703          	lw	a4,16(sp)
    2608:	0007a783          	lw	a5,0(a5)
    260c:	00e7a023          	sw	a4,0(a5)
    2610:	838ff06f          	j	1648 <_svfprintf_r+0xa14>
    2614:	00600793          	li	a5,6
    2618:	00098913          	mv	s2,s3
    261c:	3737e663          	bltu	a5,s3,2988 <_svfprintf_r+0x1d54>
    2620:	0000f7b7          	lui	a5,0xf
    2624:	00090a93          	mv	s5,s2
    2628:	01712c23          	sw	s7,24(sp)
    262c:	49c78c93          	addi	s9,a5,1180 # f49c <hex_symbols.0+0x48>
    2630:	fd0fe06f          	j	e00 <_svfprintf_r+0x1cc>
    2634:	00048793          	mv	a5,s1
    2638:	000a8493          	mv	s1,s5
    263c:	000b8a93          	mv	s5,s7
    2640:	00078b93          	mv	s7,a5
    2644:	008d8db3          	add	s11,s11,s0
    2648:	00190913          	addi	s2,s2,1
    264c:	0179a023          	sw	s7,0(s3)
    2650:	cadfe06f          	j	12fc <_svfprintf_r+0x6c8>
    2654:	03412783          	lw	a5,52(sp)
    2658:	0e812603          	lw	a2,232(sp)
    265c:	03812703          	lw	a4,56(sp)
    2660:	00d786b3          	add	a3,a5,a3
    2664:	00160613          	addi	a2,a2,1
    2668:	00e42023          	sw	a4,0(s0)
    266c:	00f42223          	sw	a5,4(s0)
    2670:	0ed12623          	sw	a3,236(sp)
    2674:	0ec12423          	sw	a2,232(sp)
    2678:	00700593          	li	a1,7
    267c:	00840413          	addi	s0,s0,8
    2680:	38c5c663          	blt	a1,a2,2a0c <_svfprintf_r+0x1dd8>
    2684:	e4055ae3          	bgez	a0,24d8 <_svfprintf_r+0x18a4>
    2688:	0000fe37          	lui	t3,0xf
    268c:	ff000593          	li	a1,-16
    2690:	40a00933          	neg	s2,a0
    2694:	6ace0b93          	addi	s7,t3,1708 # f6ac <zeroes.0>
    2698:	01000993          	li	s3,16
    269c:	00700d93          	li	s11,7
    26a0:	00b54863          	blt	a0,a1,26b0 <_svfprintf_r+0x1a7c>
    26a4:	3190006f          	j	31bc <_svfprintf_r+0x2588>
    26a8:	ff090913          	addi	s2,s2,-16
    26ac:	3129d8e3          	bge	s3,s2,31bc <_svfprintf_r+0x2588>
    26b0:	01068693          	addi	a3,a3,16
    26b4:	00160613          	addi	a2,a2,1
    26b8:	01742023          	sw	s7,0(s0)
    26bc:	01342223          	sw	s3,4(s0)
    26c0:	0ed12623          	sw	a3,236(sp)
    26c4:	0ec12423          	sw	a2,232(sp)
    26c8:	00840413          	addi	s0,s0,8
    26cc:	fccddee3          	bge	s11,a2,26a8 <_svfprintf_r+0x1a74>
    26d0:	00812583          	lw	a1,8(sp)
    26d4:	0e410613          	addi	a2,sp,228
    26d8:	000a0513          	mv	a0,s4
    26dc:	2c9040ef          	jal	ra,71a4 <__ssprint_r>
    26e0:	b2051663          	bnez	a0,1a0c <_svfprintf_r+0xdd8>
    26e4:	0ec12683          	lw	a3,236(sp)
    26e8:	0e812603          	lw	a2,232(sp)
    26ec:	000b0413          	mv	s0,s6
    26f0:	fb9ff06f          	j	26a8 <_svfprintf_r+0x1a74>
    26f4:	07800793          	li	a5,120
    26f8:	03000693          	li	a3,48
    26fc:	0cf104a3          	sb	a5,201(sp)
    2700:	002c6793          	ori	a5,s8,2
    2704:	0cd10423          	sb	a3,200(sp)
    2708:	02f12423          	sw	a5,40(sp)
    270c:	06300693          	li	a3,99
    2710:	00012a23          	sw	zero,20(sp)
    2714:	14c10c93          	addi	s9,sp,332
    2718:	3336c263          	blt	a3,s3,2a3c <_svfprintf_r+0x1e08>
    271c:	0fc12d83          	lw	s11,252(sp)
    2720:	102c6793          	ori	a5,s8,258
    2724:	04f12c23          	sw	a5,88(sp)
    2728:	06012023          	sw	zero,96(sp)
    272c:	0f012f03          	lw	t5,240(sp)
    2730:	0f412e83          	lw	t4,244(sp)
    2734:	0f812e03          	lw	t3,248(sp)
    2738:	160dc663          	bltz	s11,28a4 <_svfprintf_r+0x1c70>
    273c:	06100713          	li	a4,97
    2740:	32e888e3          	beq	a7,a4,3270 <_svfprintf_r+0x263c>
    2744:	fbf88713          	addi	a4,a7,-65
    2748:	02500693          	li	a3,37
    274c:	00e6ee63          	bltu	a3,a4,2768 <_svfprintf_r+0x1b34>
    2750:	0000f6b7          	lui	a3,0xf
    2754:	00271713          	slli	a4,a4,0x2
    2758:	61468693          	addi	a3,a3,1556 # f614 <hex_symbols.0+0x1c0>
    275c:	00d70733          	add	a4,a4,a3
    2760:	00072703          	lw	a4,0(a4)
    2764:	00070067          	jr	a4
    2768:	00098693          	mv	a3,s3
    276c:	00200613          	li	a2,2
    2770:	0b010913          	addi	s2,sp,176
    2774:	0cc10713          	addi	a4,sp,204
    2778:	0dc10813          	addi	a6,sp,220
    277c:	0d010793          	addi	a5,sp,208
    2780:	00090593          	mv	a1,s2
    2784:	000a0513          	mv	a0,s4
    2788:	05112a23          	sw	a7,84(sp)
    278c:	04d12823          	sw	a3,80(sp)
    2790:	0be12823          	sw	t5,176(sp)
    2794:	03e12623          	sw	t5,44(sp)
    2798:	0bd12a23          	sw	t4,180(sp)
    279c:	03d12223          	sw	t4,36(sp)
    27a0:	0bc12c23          	sw	t3,184(sp)
    27a4:	03c12023          	sw	t3,32(sp)
    27a8:	0bb12e23          	sw	s11,188(sp)
    27ac:	259020ef          	jal	ra,5204 <_ldtoa_r>
    27b0:	05412883          	lw	a7,84(sp)
    27b4:	06700713          	li	a4,103
    27b8:	02012e03          	lw	t3,32(sp)
    27bc:	02412e83          	lw	t4,36(sp)
    27c0:	02c12f03          	lw	t5,44(sp)
    27c4:	05012683          	lw	a3,80(sp)
    27c8:	00050c93          	mv	s9,a0
    27cc:	28e88a63          	beq	a7,a4,2a60 <_svfprintf_r+0x1e2c>
    27d0:	04700713          	li	a4,71
    27d4:	28e88663          	beq	a7,a4,2a60 <_svfprintf_r+0x1e2c>
    27d8:	fdf8fa93          	andi	s5,a7,-33
    27dc:	04600593          	li	a1,70
    27e0:	00d50bb3          	add	s7,a0,a3
    27e4:	0a010c13          	addi	s8,sp,160
    27e8:	00ba9c63          	bne	s5,a1,2800 <_svfprintf_r+0x1bcc>
    27ec:	00054503          	lbu	a0,0(a0)
    27f0:	03000593          	li	a1,48
    27f4:	3cb50463          	beq	a0,a1,2bbc <_svfprintf_r+0x1f88>
    27f8:	0cc12683          	lw	a3,204(sp)
    27fc:	00db8bb3          	add	s7,s7,a3
    2800:	000c0593          	mv	a1,s8
    2804:	00090513          	mv	a0,s2
    2808:	03112023          	sw	a7,32(sp)
    280c:	0be12823          	sw	t5,176(sp)
    2810:	0bd12a23          	sw	t4,180(sp)
    2814:	0bc12c23          	sw	t3,184(sp)
    2818:	0bb12e23          	sw	s11,188(sp)
    281c:	0a012023          	sw	zero,160(sp)
    2820:	0a012223          	sw	zero,164(sp)
    2824:	0a012423          	sw	zero,168(sp)
    2828:	0a012623          	sw	zero,172(sp)
    282c:	480090ef          	jal	ra,bcac <__eqtf2>
    2830:	02012883          	lw	a7,32(sp)
    2834:	000b8c13          	mv	s8,s7
    2838:	02050263          	beqz	a0,285c <_svfprintf_r+0x1c28>
    283c:	0dc12c03          	lw	s8,220(sp)
    2840:	017c7e63          	bgeu	s8,s7,285c <_svfprintf_r+0x1c28>
    2844:	03000593          	li	a1,48
    2848:	001c0793          	addi	a5,s8,1
    284c:	0cf12e23          	sw	a5,220(sp)
    2850:	00bc0023          	sb	a1,0(s8)
    2854:	0dc12c03          	lw	s8,220(sp)
    2858:	ff7c68e3          	bltu	s8,s7,2848 <_svfprintf_r+0x1c14>
    285c:	419c07b3          	sub	a5,s8,s9
    2860:	02f12223          	sw	a5,36(sp)
    2864:	0cc12703          	lw	a4,204(sp)
    2868:	04700693          	li	a3,71
    286c:	02e12023          	sw	a4,32(sp)
    2870:	20da8663          	beq	s5,a3,2a7c <_svfprintf_r+0x1e48>
    2874:	04600693          	li	a3,70
    2878:	08da82e3          	beq	s5,a3,30fc <_svfprintf_r+0x24c8>
    287c:	fff70d93          	addi	s11,a4,-1
    2880:	0db12623          	sw	s11,204(sp)
    2884:	06100693          	li	a3,97
    2888:	3ad880e3          	beq	a7,a3,3428 <_svfprintf_r+0x27f4>
    288c:	04100613          	li	a2,65
    2890:	05000693          	li	a3,80
    2894:	20c89263          	bne	a7,a2,2a98 <_svfprintf_r+0x1e64>
    2898:	00100613          	li	a2,1
    289c:	2040006f          	j	2aa0 <_svfprintf_r+0x1e6c>
    28a0:	00012a23          	sw	zero,20(sp)
    28a4:	80000737          	lui	a4,0x80000
    28a8:	02d00793          	li	a5,45
    28ac:	01b74db3          	xor	s11,a4,s11
    28b0:	06f12023          	sw	a5,96(sp)
    28b4:	e89ff06f          	j	273c <_svfprintf_r+0x1b08>
    28b8:	0fc12783          	lw	a5,252(sp)
    28bc:	1407c063          	bltz	a5,29fc <_svfprintf_r+0x1dc8>
    28c0:	0c714683          	lbu	a3,199(sp)
    28c4:	04700793          	li	a5,71
    28c8:	7b17dc63          	bge	a5,a7,3080 <_svfprintf_r+0x244c>
    28cc:	0000f7b7          	lui	a5,0xf
    28d0:	47078c93          	addi	s9,a5,1136 # f470 <hex_symbols.0+0x1c>
    28d4:	d01ff06f          	j	25d4 <_svfprintf_r+0x19a0>
    28d8:	00d906b3          	add	a3,s2,a3
    28dc:	00160613          	addi	a2,a2,1
    28e0:	01742023          	sw	s7,0(s0)
    28e4:	01242223          	sw	s2,4(s0)
    28e8:	0ed12623          	sw	a3,236(sp)
    28ec:	0ec12423          	sw	a2,232(sp)
    28f0:	00700593          	li	a1,7
    28f4:	00840413          	addi	s0,s0,8
    28f8:	b6c5dc63          	bge	a1,a2,1c70 <_svfprintf_r+0x103c>
    28fc:	00812583          	lw	a1,8(sp)
    2900:	0e410613          	addi	a2,sp,228
    2904:	000a0513          	mv	a0,s4
    2908:	09d040ef          	jal	ra,71a4 <__ssprint_r>
    290c:	90051063          	bnez	a0,1a0c <_svfprintf_r+0xdd8>
    2910:	0ec12683          	lw	a3,236(sp)
    2914:	000b0413          	mv	s0,s6
    2918:	b58ff06f          	j	1c70 <_svfprintf_r+0x103c>
    291c:	04c12783          	lw	a5,76(sp)
    2920:	04812583          	lw	a1,72(sp)
    2924:	00000c13          	li	s8,0
    2928:	40f484b3          	sub	s1,s1,a5
    292c:	00078613          	mv	a2,a5
    2930:	00048513          	mv	a0,s1
    2934:	7c4040ef          	jal	ra,70f8 <strncpy>
    2938:	00144703          	lbu	a4,1(s0)
    293c:	00a00613          	li	a2,10
    2940:	00000693          	li	a3,0
    2944:	00e03733          	snez	a4,a4
    2948:	000d8513          	mv	a0,s11
    294c:	00090593          	mv	a1,s2
    2950:	00e40433          	add	s0,s0,a4
    2954:	208080ef          	jal	ra,ab5c <__udivdi3>
    2958:	a89ff06f          	j	23e0 <_svfprintf_r+0x17ac>
    295c:	0000f7b7          	lui	a5,0xf
    2960:	46478c93          	addi	s9,a5,1124 # f464 <hex_symbols.0+0x10>
    2964:	c71ff06f          	j	25d4 <_svfprintf_r+0x19a0>
    2968:	00812583          	lw	a1,8(sp)
    296c:	0e410613          	addi	a2,sp,228
    2970:	000a0513          	mv	a0,s4
    2974:	031040ef          	jal	ra,71a4 <__ssprint_r>
    2978:	88051a63          	bnez	a0,1a0c <_svfprintf_r+0xdd8>
    297c:	0ec12683          	lw	a3,236(sp)
    2980:	000b0413          	mv	s0,s6
    2984:	ad4ff06f          	j	1c58 <_svfprintf_r+0x1024>
    2988:	00600913          	li	s2,6
    298c:	c95ff06f          	j	2620 <_svfprintf_r+0x19ec>
    2990:	41278933          	sub	s2,a5,s2
    2994:	05012783          	lw	a5,80(sp)
    2998:	419789b3          	sub	s3,a5,s9
    299c:	b7395a63          	bge	s2,s3,1d10 <_svfprintf_r+0x10dc>
    29a0:	00090993          	mv	s3,s2
    29a4:	b6cff06f          	j	1d10 <_svfprintf_r+0x10dc>
    29a8:	0ffdfd93          	zext.b	s11,s11
    29ac:	00000913          	li	s2,0
    29b0:	e68ff06f          	j	2018 <_svfprintf_r+0x13e4>
    29b4:	018d9d93          	slli	s11,s11,0x18
    29b8:	418ddd93          	srai	s11,s11,0x18
    29bc:	41fdd913          	srai	s2,s11,0x1f
    29c0:	00090793          	mv	a5,s2
    29c4:	e54fe06f          	j	1018 <_svfprintf_r+0x3e4>
    29c8:	0ffdfd93          	zext.b	s11,s11
    29cc:	00000913          	li	s2,0
    29d0:	ee4fe06f          	j	10b4 <_svfprintf_r+0x480>
    29d4:	01812783          	lw	a5,24(sp)
    29d8:	01012703          	lw	a4,16(sp)
    29dc:	0007a783          	lw	a5,0(a5)
    29e0:	00e79023          	sh	a4,0(a5)
    29e4:	c65fe06f          	j	1648 <_svfprintf_r+0xa14>
    29e8:	00812583          	lw	a1,8(sp)
    29ec:	03012503          	lw	a0,48(sp)
    29f0:	0e410613          	addi	a2,sp,228
    29f4:	7b0040ef          	jal	ra,71a4 <__ssprint_r>
    29f8:	d50fe06f          	j	f48 <_svfprintf_r+0x314>
    29fc:	02d00793          	li	a5,45
    2a00:	0cf103a3          	sb	a5,199(sp)
    2a04:	02d00693          	li	a3,45
    2a08:	ebdff06f          	j	28c4 <_svfprintf_r+0x1c90>
    2a0c:	00812583          	lw	a1,8(sp)
    2a10:	0e410613          	addi	a2,sp,228
    2a14:	000a0513          	mv	a0,s4
    2a18:	78c040ef          	jal	ra,71a4 <__ssprint_r>
    2a1c:	00050463          	beqz	a0,2a24 <_svfprintf_r+0x1df0>
    2a20:	fedfe06f          	j	1a0c <_svfprintf_r+0xdd8>
    2a24:	0cc12503          	lw	a0,204(sp)
    2a28:	0ec12683          	lw	a3,236(sp)
    2a2c:	0e812603          	lw	a2,232(sp)
    2a30:	000b0413          	mv	s0,s6
    2a34:	aa0552e3          	bgez	a0,24d8 <_svfprintf_r+0x18a4>
    2a38:	c51ff06f          	j	2688 <_svfprintf_r+0x1a54>
    2a3c:	00198593          	addi	a1,s3,1
    2a40:	000a0513          	mv	a0,s4
    2a44:	01112a23          	sw	a7,20(sp)
    2a48:	365030ef          	jal	ra,65ac <_malloc_r>
    2a4c:	01412883          	lw	a7,20(sp)
    2a50:	00050c93          	mv	s9,a0
    2a54:	24050ce3          	beqz	a0,34ac <_svfprintf_r+0x2878>
    2a58:	00a12a23          	sw	a0,20(sp)
    2a5c:	cc1ff06f          	j	271c <_svfprintf_r+0x1ae8>
    2a60:	02812783          	lw	a5,40(sp)
    2a64:	0017f713          	andi	a4,a5,1
    2a68:	6a071c63          	bnez	a4,3120 <_svfprintf_r+0x24ec>
    2a6c:	0dc12c03          	lw	s8,220(sp)
    2a70:	0cc12703          	lw	a4,204(sp)
    2a74:	419c07b3          	sub	a5,s8,s9
    2a78:	02f12223          	sw	a5,36(sp)
    2a7c:	ffd00693          	li	a3,-3
    2a80:	02e12023          	sw	a4,32(sp)
    2a84:	00d74463          	blt	a4,a3,2a8c <_svfprintf_r+0x1e58>
    2a88:	50e9d663          	bge	s3,a4,2f94 <_svfprintf_r+0x2360>
    2a8c:	fff70d93          	addi	s11,a4,-1 # 7fffffff <__ctr0_io_space_begin+0x800001ff>
    2a90:	ffe88893          	addi	a7,a7,-2
    2a94:	0db12623          	sw	s11,204(sp)
    2a98:	0ff8f693          	zext.b	a3,a7
    2a9c:	00000613          	li	a2,0
    2aa0:	0cd10a23          	sb	a3,212(sp)
    2aa4:	02b00693          	li	a3,43
    2aa8:	000dd863          	bgez	s11,2ab8 <_svfprintf_r+0x1e84>
    2aac:	00100d93          	li	s11,1
    2ab0:	40ed8db3          	sub	s11,s11,a4
    2ab4:	02d00693          	li	a3,45
    2ab8:	0cd10aa3          	sb	a3,213(sp)
    2abc:	00900713          	li	a4,9
    2ac0:	67b75863          	bge	a4,s11,3130 <_svfprintf_r+0x24fc>
    2ac4:	0e310913          	addi	s2,sp,227
    2ac8:	00090b93          	mv	s7,s2
    2acc:	06300993          	li	s3,99
    2ad0:	00088c13          	mv	s8,a7
    2ad4:	02812023          	sw	s0,32(sp)
    2ad8:	00a00593          	li	a1,10
    2adc:	000d8513          	mv	a0,s11
    2ae0:	f09fd0ef          	jal	ra,9e8 <__modsi3>
    2ae4:	03050793          	addi	a5,a0,48
    2ae8:	fefb8fa3          	sb	a5,-1(s7)
    2aec:	000d8513          	mv	a0,s11
    2af0:	00a00593          	li	a1,10
    2af4:	000d8413          	mv	s0,s11
    2af8:	e6dfd0ef          	jal	ra,964 <__divsi3>
    2afc:	000b8a93          	mv	s5,s7
    2b00:	00050d93          	mv	s11,a0
    2b04:	fffb8b93          	addi	s7,s7,-1
    2b08:	fc89c8e3          	blt	s3,s0,2ad8 <_svfprintf_r+0x1ea4>
    2b0c:	03050d93          	addi	s11,a0,48
    2b10:	ffea8713          	addi	a4,s5,-2
    2b14:	ffbb8fa3          	sb	s11,-1(s7)
    2b18:	02012403          	lw	s0,32(sp)
    2b1c:	000c0893          	mv	a7,s8
    2b20:	17277ae3          	bgeu	a4,s2,3494 <_svfprintf_r+0x2860>
    2b24:	0d610613          	addi	a2,sp,214
    2b28:	00074783          	lbu	a5,0(a4)
    2b2c:	00170713          	addi	a4,a4,1
    2b30:	00160613          	addi	a2,a2,1
    2b34:	fef60fa3          	sb	a5,-1(a2)
    2b38:	ff2718e3          	bne	a4,s2,2b28 <_svfprintf_r+0x1ef4>
    2b3c:	0e510713          	addi	a4,sp,229
    2b40:	0d610793          	addi	a5,sp,214
    2b44:	41570733          	sub	a4,a4,s5
    2b48:	00e78733          	add	a4,a5,a4
    2b4c:	0d410693          	addi	a3,sp,212
    2b50:	40d707b3          	sub	a5,a4,a3
    2b54:	04f12223          	sw	a5,68(sp)
    2b58:	04412683          	lw	a3,68(sp)
    2b5c:	02412783          	lw	a5,36(sp)
    2b60:	00100713          	li	a4,1
    2b64:	00f68933          	add	s2,a3,a5
    2b68:	6ef75063          	bge	a4,a5,3248 <_svfprintf_r+0x2614>
    2b6c:	03412783          	lw	a5,52(sp)
    2b70:	00f90933          	add	s2,s2,a5
    2b74:	02812783          	lw	a5,40(sp)
    2b78:	fff94813          	not	a6,s2
    2b7c:	41f85813          	srai	a6,a6,0x1f
    2b80:	bff7f713          	andi	a4,a5,-1025
    2b84:	10076c13          	ori	s8,a4,256
    2b88:	01097ab3          	and	s5,s2,a6
    2b8c:	02012423          	sw	zero,40(sp)
    2b90:	02012623          	sw	zero,44(sp)
    2b94:	02012023          	sw	zero,32(sp)
    2b98:	06012783          	lw	a5,96(sp)
    2b9c:	3e078263          	beqz	a5,2f80 <_svfprintf_r+0x234c>
    2ba0:	02d00693          	li	a3,45
    2ba4:	0cd103a3          	sb	a3,199(sp)
    2ba8:	00000993          	li	s3,0
    2bac:	001a8a93          	addi	s5,s5,1
    2bb0:	a64fe06f          	j	e14 <_svfprintf_r+0x1e0>
    2bb4:	00600993          	li	s3,6
    2bb8:	e28fe06f          	j	11e0 <_svfprintf_r+0x5ac>
    2bbc:	000c0593          	mv	a1,s8
    2bc0:	00090513          	mv	a0,s2
    2bc4:	05112823          	sw	a7,80(sp)
    2bc8:	0be12823          	sw	t5,176(sp)
    2bcc:	03e12623          	sw	t5,44(sp)
    2bd0:	0bd12a23          	sw	t4,180(sp)
    2bd4:	03d12223          	sw	t4,36(sp)
    2bd8:	0bc12c23          	sw	t3,184(sp)
    2bdc:	03c12023          	sw	t3,32(sp)
    2be0:	04d12a23          	sw	a3,84(sp)
    2be4:	0bb12e23          	sw	s11,188(sp)
    2be8:	0a012023          	sw	zero,160(sp)
    2bec:	0a012223          	sw	zero,164(sp)
    2bf0:	0a012423          	sw	zero,168(sp)
    2bf4:	0a012623          	sw	zero,172(sp)
    2bf8:	0b4090ef          	jal	ra,bcac <__eqtf2>
    2bfc:	02012e03          	lw	t3,32(sp)
    2c00:	02412e83          	lw	t4,36(sp)
    2c04:	02c12f03          	lw	t5,44(sp)
    2c08:	05012883          	lw	a7,80(sp)
    2c0c:	be0506e3          	beqz	a0,27f8 <_svfprintf_r+0x1bc4>
    2c10:	05412683          	lw	a3,84(sp)
    2c14:	00100593          	li	a1,1
    2c18:	40d586b3          	sub	a3,a1,a3
    2c1c:	0cd12623          	sw	a3,204(sp)
    2c20:	bddff06f          	j	27fc <_svfprintf_r+0x1bc8>
    2c24:	00198693          	addi	a3,s3,1
    2c28:	00200613          	li	a2,2
    2c2c:	b45ff06f          	j	2770 <_svfprintf_r+0x1b3c>
    2c30:	00098693          	mv	a3,s3
    2c34:	00300613          	li	a2,3
    2c38:	b39ff06f          	j	2770 <_svfprintf_r+0x1b3c>
    2c3c:	0b010913          	addi	s2,sp,176
    2c40:	00090513          	mv	a0,s2
    2c44:	07112223          	sw	a7,100(sp)
    2c48:	0be12823          	sw	t5,176(sp)
    2c4c:	0bd12a23          	sw	t4,180(sp)
    2c50:	0bc12c23          	sw	t3,184(sp)
    2c54:	0bb12e23          	sw	s11,188(sp)
    2c58:	1600c0ef          	jal	ra,edb8 <__trunctfdf2>
    2c5c:	0cc10613          	addi	a2,sp,204
    2c60:	258040ef          	jal	ra,6eb8 <frexp>
    2c64:	00058613          	mv	a2,a1
    2c68:	00050593          	mv	a1,a0
    2c6c:	00090513          	mv	a0,s2
    2c70:	7410b0ef          	jal	ra,ebb0 <__extenddftf2>
    2c74:	0b012703          	lw	a4,176(sp)
    2c78:	09010793          	addi	a5,sp,144
    2c7c:	0a010c13          	addi	s8,sp,160
    2c80:	08e12823          	sw	a4,144(sp)
    2c84:	0b412703          	lw	a4,180(sp)
    2c88:	08010613          	addi	a2,sp,128
    2c8c:	00078593          	mv	a1,a5
    2c90:	08e12a23          	sw	a4,148(sp)
    2c94:	0b812703          	lw	a4,184(sp)
    2c98:	000c0513          	mv	a0,s8
    2c9c:	04f12a23          	sw	a5,84(sp)
    2ca0:	08e12c23          	sw	a4,152(sp)
    2ca4:	0bc12703          	lw	a4,188(sp)
    2ca8:	04c12823          	sw	a2,80(sp)
    2cac:	08012023          	sw	zero,128(sp)
    2cb0:	08e12e23          	sw	a4,156(sp)
    2cb4:	3ffc0737          	lui	a4,0x3ffc0
    2cb8:	08e12623          	sw	a4,140(sp)
    2cbc:	08012223          	sw	zero,132(sp)
    2cc0:	08012423          	sw	zero,136(sp)
    2cc4:	384090ef          	jal	ra,c048 <__multf3>
    2cc8:	0a012683          	lw	a3,160(sp)
    2ccc:	0a412803          	lw	a6,164(sp)
    2cd0:	0a812e03          	lw	t3,168(sp)
    2cd4:	0ac12e83          	lw	t4,172(sp)
    2cd8:	000c0593          	mv	a1,s8
    2cdc:	00090513          	mv	a0,s2
    2ce0:	0ad12823          	sw	a3,176(sp)
    2ce4:	04d12e23          	sw	a3,92(sp)
    2ce8:	0b012a23          	sw	a6,180(sp)
    2cec:	03012623          	sw	a6,44(sp)
    2cf0:	0bc12c23          	sw	t3,184(sp)
    2cf4:	03c12223          	sw	t3,36(sp)
    2cf8:	0bd12e23          	sw	t4,188(sp)
    2cfc:	03d12023          	sw	t4,32(sp)
    2d00:	0a012023          	sw	zero,160(sp)
    2d04:	0a012223          	sw	zero,164(sp)
    2d08:	0a012423          	sw	zero,168(sp)
    2d0c:	0a012623          	sw	zero,172(sp)
    2d10:	79d080ef          	jal	ra,bcac <__eqtf2>
    2d14:	02012e83          	lw	t4,32(sp)
    2d18:	02412e03          	lw	t3,36(sp)
    2d1c:	02c12803          	lw	a6,44(sp)
    2d20:	05c12683          	lw	a3,92(sp)
    2d24:	06412883          	lw	a7,100(sp)
    2d28:	00051a63          	bnez	a0,2d3c <_svfprintf_r+0x2108>
    2d2c:	00100713          	li	a4,1
    2d30:	0ce12623          	sw	a4,204(sp)
    2d34:	06100713          	li	a4,97
    2d38:	62e88463          	beq	a7,a4,3360 <_svfprintf_r+0x272c>
    2d3c:	0000f737          	lui	a4,0xf
    2d40:	48870393          	addi	t2,a4,1160 # f488 <hex_symbols.0+0x34>
    2d44:	fff98b93          	addi	s7,s3,-1
    2d48:	07312823          	sw	s3,112(sp)
    2d4c:	06812a23          	sw	s0,116(sp)
    2d50:	000c8993          	mv	s3,s9
    2d54:	07412c23          	sw	s4,120(sp)
    2d58:	07912e23          	sw	s9,124(sp)
    2d5c:	06912223          	sw	s1,100(sp)
    2d60:	07112423          	sw	a7,104(sp)
    2d64:	07a12623          	sw	s10,108(sp)
    2d68:	02712623          	sw	t2,44(sp)
    2d6c:	00068a13          	mv	s4,a3
    2d70:	00080a93          	mv	s5,a6
    2d74:	000e0c93          	mv	s9,t3
    2d78:	000e8413          	mv	s0,t4
    2d7c:	04c0006f          	j	2dc8 <_svfprintf_r+0x2194>
    2d80:	000c0593          	mv	a1,s8
    2d84:	00090513          	mv	a0,s2
    2d88:	02f12223          	sw	a5,36(sp)
    2d8c:	02c12023          	sw	a2,32(sp)
    2d90:	0ac12c23          	sw	a2,184(sp)
    2d94:	0af12e23          	sw	a5,188(sp)
    2d98:	0a912823          	sw	s1,176(sp)
    2d9c:	0ba12a23          	sw	s10,180(sp)
    2da0:	0a012023          	sw	zero,160(sp)
    2da4:	0a012223          	sw	zero,164(sp)
    2da8:	0a012423          	sw	zero,168(sp)
    2dac:	0a012623          	sw	zero,172(sp)
    2db0:	6fd080ef          	jal	ra,bcac <__eqtf2>
    2db4:	fffb8593          	addi	a1,s7,-1
    2db8:	000c8613          	mv	a2,s9
    2dbc:	00040793          	mv	a5,s0
    2dc0:	44050a63          	beqz	a0,3214 <_svfprintf_r+0x25e0>
    2dc4:	00058b93          	mv	s7,a1
    2dc8:	05412d03          	lw	s10,84(sp)
    2dcc:	400307b7          	lui	a5,0x40030
    2dd0:	000c0593          	mv	a1,s8
    2dd4:	000d0613          	mv	a2,s10
    2dd8:	00090513          	mv	a0,s2
    2ddc:	08f12e23          	sw	a5,156(sp)
    2de0:	0b412023          	sw	s4,160(sp)
    2de4:	0b512223          	sw	s5,164(sp)
    2de8:	0b912423          	sw	s9,168(sp)
    2dec:	0a812623          	sw	s0,172(sp)
    2df0:	08012823          	sw	zero,144(sp)
    2df4:	08012a23          	sw	zero,148(sp)
    2df8:	08012c23          	sw	zero,152(sp)
    2dfc:	24c090ef          	jal	ra,c048 <__multf3>
    2e00:	00090513          	mv	a0,s2
    2e04:	3650b0ef          	jal	ra,e968 <__fixtfsi>
    2e08:	00050593          	mv	a1,a0
    2e0c:	00050d93          	mv	s11,a0
    2e10:	00090513          	mv	a0,s2
    2e14:	0b012a83          	lw	s5,176(sp)
    2e18:	0b412a03          	lw	s4,180(sp)
    2e1c:	0b812483          	lw	s1,184(sp)
    2e20:	0bc12403          	lw	s0,188(sp)
    2e24:	4390b0ef          	jal	ra,ea5c <__floatsitf>
    2e28:	0b012783          	lw	a5,176(sp)
    2e2c:	05012603          	lw	a2,80(sp)
    2e30:	000d0593          	mv	a1,s10
    2e34:	08f12023          	sw	a5,128(sp)
    2e38:	0b412783          	lw	a5,180(sp)
    2e3c:	000c0513          	mv	a0,s8
    2e40:	09512823          	sw	s5,144(sp)
    2e44:	08f12223          	sw	a5,132(sp)
    2e48:	0b812783          	lw	a5,184(sp)
    2e4c:	09412a23          	sw	s4,148(sp)
    2e50:	08912c23          	sw	s1,152(sp)
    2e54:	08f12423          	sw	a5,136(sp)
    2e58:	0bc12783          	lw	a5,188(sp)
    2e5c:	08812e23          	sw	s0,156(sp)
    2e60:	08f12623          	sw	a5,140(sp)
    2e64:	6100a0ef          	jal	ra,d474 <__subtf3>
    2e68:	02c12783          	lw	a5,44(sp)
    2e6c:	0a012483          	lw	s1,160(sp)
    2e70:	0a412d03          	lw	s10,164(sp)
    2e74:	01b787b3          	add	a5,a5,s11
    2e78:	0007c683          	lbu	a3,0(a5) # 40030000 <__crt0_copy_data_src_begin+0x40020280>
    2e7c:	0a812603          	lw	a2,168(sp)
    2e80:	0ac12783          	lw	a5,172(sp)
    2e84:	05312e23          	sw	s3,92(sp)
    2e88:	00d98023          	sb	a3,0(s3)
    2e8c:	fff00713          	li	a4,-1
    2e90:	00198993          	addi	s3,s3,1
    2e94:	00048a13          	mv	s4,s1
    2e98:	000d0a93          	mv	s5,s10
    2e9c:	00060c93          	mv	s9,a2
    2ea0:	00078413          	mv	s0,a5
    2ea4:	eceb9ee3          	bne	s7,a4,2d80 <_svfprintf_r+0x214c>
    2ea8:	00098a93          	mv	s5,s3
    2eac:	00048f93          	mv	t6,s1
    2eb0:	000d0f13          	mv	t5,s10
    2eb4:	06812883          	lw	a7,104(sp)
    2eb8:	07412403          	lw	s0,116(sp)
    2ebc:	07012983          	lw	s3,112(sp)
    2ec0:	02c12383          	lw	t2,44(sp)
    2ec4:	07812a03          	lw	s4,120(sp)
    2ec8:	07c12c83          	lw	s9,124(sp)
    2ecc:	06412483          	lw	s1,100(sp)
    2ed0:	06c12d03          	lw	s10,108(sp)
    2ed4:	fff00693          	li	a3,-1
    2ed8:	3ffe0837          	lui	a6,0x3ffe0
    2edc:	000c0593          	mv	a1,s8
    2ee0:	00090513          	mv	a0,s2
    2ee4:	02712223          	sw	t2,36(sp)
    2ee8:	03112023          	sw	a7,32(sp)
    2eec:	06d12423          	sw	a3,104(sp)
    2ef0:	0bf12823          	sw	t6,176(sp)
    2ef4:	07f12223          	sw	t6,100(sp)
    2ef8:	0be12a23          	sw	t5,180(sp)
    2efc:	05e12a23          	sw	t5,84(sp)
    2f00:	0ac12c23          	sw	a2,184(sp)
    2f04:	04c12823          	sw	a2,80(sp)
    2f08:	0af12e23          	sw	a5,188(sp)
    2f0c:	02f12623          	sw	a5,44(sp)
    2f10:	0a012023          	sw	zero,160(sp)
    2f14:	0a012223          	sw	zero,164(sp)
    2f18:	0a012423          	sw	zero,168(sp)
    2f1c:	0b012623          	sw	a6,172(sp)
    2f20:	661080ef          	jal	ra,bd80 <__getf2>
    2f24:	02012883          	lw	a7,32(sp)
    2f28:	02412383          	lw	t2,36(sp)
    2f2c:	22a04a63          	bgtz	a0,3160 <_svfprintf_r+0x252c>
    2f30:	000c0593          	mv	a1,s8
    2f34:	00090513          	mv	a0,s2
    2f38:	575080ef          	jal	ra,bcac <__eqtf2>
    2f3c:	02012883          	lw	a7,32(sp)
    2f40:	02412383          	lw	t2,36(sp)
    2f44:	06812683          	lw	a3,104(sp)
    2f48:	00051663          	bnez	a0,2f54 <_svfprintf_r+0x2320>
    2f4c:	001dfd93          	andi	s11,s11,1
    2f50:	200d9863          	bnez	s11,3160 <_svfprintf_r+0x252c>
    2f54:	00168c13          	addi	s8,a3,1
    2f58:	018a8c33          	add	s8,s5,s8
    2f5c:	03000613          	li	a2,48
    2f60:	2406c463          	bltz	a3,31a8 <_svfprintf_r+0x2574>
    2f64:	001a8a93          	addi	s5,s5,1
    2f68:	feca8fa3          	sb	a2,-1(s5)
    2f6c:	ff5c1ce3          	bne	s8,s5,2f64 <_svfprintf_r+0x2330>
    2f70:	419c07b3          	sub	a5,s8,s9
    2f74:	02f12223          	sw	a5,36(sp)
    2f78:	fdf8fa93          	andi	s5,a7,-33
    2f7c:	8e9ff06f          	j	2864 <_svfprintf_r+0x1c30>
    2f80:	0c714683          	lbu	a3,199(sp)
    2f84:	00000993          	li	s3,0
    2f88:	00068463          	beqz	a3,2f90 <_svfprintf_r+0x235c>
    2f8c:	8f8fe06f          	j	1084 <_svfprintf_r+0x450>
    2f90:	e85fd06f          	j	e14 <_svfprintf_r+0x1e0>
    2f94:	02412783          	lw	a5,36(sp)
    2f98:	12f74663          	blt	a4,a5,30c4 <_svfprintf_r+0x2490>
    2f9c:	02812783          	lw	a5,40(sp)
    2fa0:	00070913          	mv	s2,a4
    2fa4:	0017f693          	andi	a3,a5,1
    2fa8:	00068663          	beqz	a3,2fb4 <_svfprintf_r+0x2380>
    2fac:	03412783          	lw	a5,52(sp)
    2fb0:	00f70933          	add	s2,a4,a5
    2fb4:	02812783          	lw	a5,40(sp)
    2fb8:	4007f693          	andi	a3,a5,1024
    2fbc:	00068463          	beqz	a3,2fc4 <_svfprintf_r+0x2390>
    2fc0:	3ae04663          	bgtz	a4,336c <_svfprintf_r+0x2738>
    2fc4:	fff94813          	not	a6,s2
    2fc8:	05812c03          	lw	s8,88(sp)
    2fcc:	41f85813          	srai	a6,a6,0x1f
    2fd0:	01097ab3          	and	s5,s2,a6
    2fd4:	06700893          	li	a7,103
    2fd8:	02012423          	sw	zero,40(sp)
    2fdc:	02012623          	sw	zero,44(sp)
    2fe0:	bb9ff06f          	j	2b98 <_svfprintf_r+0x1f64>
    2fe4:	0e410613          	addi	a2,sp,228
    2fe8:	00048593          	mv	a1,s1
    2fec:	000a0513          	mv	a0,s4
    2ff0:	1b4040ef          	jal	ra,71a4 <__ssprint_r>
    2ff4:	00050463          	beqz	a0,2ffc <_svfprintf_r+0x23c8>
    2ff8:	a15fe06f          	j	1a0c <_svfprintf_r+0xdd8>
    2ffc:	000c4703          	lbu	a4,0(s8)
    3000:	0ec12683          	lw	a3,236(sp)
    3004:	000b0613          	mv	a2,s6
    3008:	00ed0d33          	add	s10,s10,a4
    300c:	a44ff06f          	j	2250 <_svfprintf_r+0x161c>
    3010:	00900713          	li	a4,9
    3014:	bdb76663          	bltu	a4,s11,23e0 <_svfprintf_r+0x17ac>
    3018:	c10ff06f          	j	2428 <_svfprintf_r+0x17f4>
    301c:	00812583          	lw	a1,8(sp)
    3020:	0e410613          	addi	a2,sp,228
    3024:	000a0513          	mv	a0,s4
    3028:	17c040ef          	jal	ra,71a4 <__ssprint_r>
    302c:	00050463          	beqz	a0,3034 <_svfprintf_r+0x2400>
    3030:	9ddfe06f          	j	1a0c <_svfprintf_r+0xdd8>
    3034:	0cc12903          	lw	s2,204(sp)
    3038:	0ec12683          	lw	a3,236(sp)
    303c:	000b0413          	mv	s0,s6
    3040:	c89fe06f          	j	1cc8 <_svfprintf_r+0x1094>
    3044:	02d00793          	li	a5,45
    3048:	0cf103a3          	sb	a5,199(sp)
    304c:	02d00693          	li	a3,45
    3050:	d74ff06f          	j	25c4 <_svfprintf_r+0x1990>
    3054:	0c714683          	lbu	a3,199(sp)
    3058:	01712c23          	sw	s7,24(sp)
    305c:	02012423          	sw	zero,40(sp)
    3060:	02012623          	sw	zero,44(sp)
    3064:	02012023          	sw	zero,32(sp)
    3068:	00098a93          	mv	s5,s3
    306c:	00098913          	mv	s2,s3
    3070:	00000993          	li	s3,0
    3074:	00068463          	beqz	a3,307c <_svfprintf_r+0x2448>
    3078:	80cfe06f          	j	1084 <_svfprintf_r+0x450>
    307c:	d99fd06f          	j	e14 <_svfprintf_r+0x1e0>
    3080:	0000f7b7          	lui	a5,0xf
    3084:	46c78c93          	addi	s9,a5,1132 # f46c <hex_symbols.0+0x18>
    3088:	d4cff06f          	j	25d4 <_svfprintf_r+0x19a0>
    308c:	00812583          	lw	a1,8(sp)
    3090:	0e410613          	addi	a2,sp,228
    3094:	000a0513          	mv	a0,s4
    3098:	10c040ef          	jal	ra,71a4 <__ssprint_r>
    309c:	00050463          	beqz	a0,30a4 <_svfprintf_r+0x2470>
    30a0:	96dfe06f          	j	1a0c <_svfprintf_r+0xdd8>
    30a4:	0cc12903          	lw	s2,204(sp)
    30a8:	02412783          	lw	a5,36(sp)
    30ac:	0ec12683          	lw	a3,236(sp)
    30b0:	000b0413          	mv	s0,s6
    30b4:	41278933          	sub	s2,a5,s2
    30b8:	c59fe06f          	j	1d10 <_svfprintf_r+0x10dc>
    30bc:	000c0693          	mv	a3,s8
    30c0:	f8dfd06f          	j	104c <_svfprintf_r+0x418>
    30c4:	02412783          	lw	a5,36(sp)
    30c8:	03412703          	lw	a4,52(sp)
    30cc:	06700893          	li	a7,103
    30d0:	00e78933          	add	s2,a5,a4
    30d4:	02012783          	lw	a5,32(sp)
    30d8:	32f05063          	blez	a5,33f8 <_svfprintf_r+0x27c4>
    30dc:	02812783          	lw	a5,40(sp)
    30e0:	4007f713          	andi	a4,a5,1024
    30e4:	28071663          	bnez	a4,3370 <_svfprintf_r+0x273c>
    30e8:	fff94813          	not	a6,s2
    30ec:	41f85813          	srai	a6,a6,0x1f
    30f0:	05812c03          	lw	s8,88(sp)
    30f4:	01097ab3          	and	s5,s2,a6
    30f8:	ee1ff06f          	j	2fd8 <_svfprintf_r+0x23a4>
    30fc:	02812783          	lw	a5,40(sp)
    3100:	0017f713          	andi	a4,a5,1
    3104:	02012783          	lw	a5,32(sp)
    3108:	01376733          	or	a4,a4,s3
    310c:	34f05663          	blez	a5,3458 <_svfprintf_r+0x2824>
    3110:	30071263          	bnez	a4,3414 <_svfprintf_r+0x27e0>
    3114:	02012903          	lw	s2,32(sp)
    3118:	06600893          	li	a7,102
    311c:	fc1ff06f          	j	30dc <_svfprintf_r+0x24a8>
    3120:	00dc8bb3          	add	s7,s9,a3
    3124:	04700a93          	li	s5,71
    3128:	0a010c13          	addi	s8,sp,160
    312c:	ed4ff06f          	j	2800 <_svfprintf_r+0x1bcc>
    3130:	0d610713          	addi	a4,sp,214
    3134:	00061863          	bnez	a2,3144 <_svfprintf_r+0x2510>
    3138:	03000713          	li	a4,48
    313c:	0ce10b23          	sb	a4,214(sp)
    3140:	0d710713          	addi	a4,sp,215
    3144:	1b010793          	addi	a5,sp,432
    3148:	40f706b3          	sub	a3,a4,a5
    314c:	030d8d93          	addi	s11,s11,48
    3150:	0dd68793          	addi	a5,a3,221
    3154:	01b70023          	sb	s11,0(a4)
    3158:	04f12223          	sw	a5,68(sp)
    315c:	9fdff06f          	j	2b58 <_svfprintf_r+0x1f24>
    3160:	05c12783          	lw	a5,92(sp)
    3164:	00f3c583          	lbu	a1,15(t2)
    3168:	000a8693          	mv	a3,s5
    316c:	0cf12e23          	sw	a5,220(sp)
    3170:	fffac603          	lbu	a2,-1(s5)
    3174:	02b61063          	bne	a2,a1,3194 <_svfprintf_r+0x2560>
    3178:	03000513          	li	a0,48
    317c:	fea68fa3          	sb	a0,-1(a3)
    3180:	0dc12683          	lw	a3,220(sp)
    3184:	fff68793          	addi	a5,a3,-1
    3188:	0cf12e23          	sw	a5,220(sp)
    318c:	fff6c603          	lbu	a2,-1(a3)
    3190:	fec586e3          	beq	a1,a2,317c <_svfprintf_r+0x2548>
    3194:	00160593          	addi	a1,a2,1
    3198:	03900513          	li	a0,57
    319c:	0ff5f593          	zext.b	a1,a1
    31a0:	00a60863          	beq	a2,a0,31b0 <_svfprintf_r+0x257c>
    31a4:	feb68fa3          	sb	a1,-1(a3)
    31a8:	000a8c13          	mv	s8,s5
    31ac:	dc5ff06f          	j	2f70 <_svfprintf_r+0x233c>
    31b0:	00a3c583          	lbu	a1,10(t2)
    31b4:	feb68fa3          	sb	a1,-1(a3)
    31b8:	ff1ff06f          	j	31a8 <_svfprintf_r+0x2574>
    31bc:	012686b3          	add	a3,a3,s2
    31c0:	00160613          	addi	a2,a2,1
    31c4:	01742023          	sw	s7,0(s0)
    31c8:	01242223          	sw	s2,4(s0)
    31cc:	0ed12623          	sw	a3,236(sp)
    31d0:	0ec12423          	sw	a2,232(sp)
    31d4:	00700593          	li	a1,7
    31d8:	aec5de63          	bge	a1,a2,24d4 <_svfprintf_r+0x18a0>
    31dc:	00812583          	lw	a1,8(sp)
    31e0:	0e410613          	addi	a2,sp,228
    31e4:	000a0513          	mv	a0,s4
    31e8:	7bd030ef          	jal	ra,71a4 <__ssprint_r>
    31ec:	00050463          	beqz	a0,31f4 <_svfprintf_r+0x25c0>
    31f0:	81dfe06f          	j	1a0c <_svfprintf_r+0xdd8>
    31f4:	0ec12683          	lw	a3,236(sp)
    31f8:	0e812603          	lw	a2,232(sp)
    31fc:	000b0413          	mv	s0,s6
    3200:	ad8ff06f          	j	24d8 <_svfprintf_r+0x18a4>
    3204:	00098463          	beqz	s3,320c <_svfprintf_r+0x25d8>
    3208:	fd9fd06f          	j	11e0 <_svfprintf_r+0x5ac>
    320c:	00100993          	li	s3,1
    3210:	fd1fd06f          	j	11e0 <_svfprintf_r+0x5ac>
    3214:	00098a93          	mv	s5,s3
    3218:	00048f93          	mv	t6,s1
    321c:	000d0f13          	mv	t5,s10
    3220:	06812883          	lw	a7,104(sp)
    3224:	07412403          	lw	s0,116(sp)
    3228:	07012983          	lw	s3,112(sp)
    322c:	02c12383          	lw	t2,44(sp)
    3230:	07812a03          	lw	s4,120(sp)
    3234:	07c12c83          	lw	s9,124(sp)
    3238:	06412483          	lw	s1,100(sp)
    323c:	06c12d03          	lw	s10,108(sp)
    3240:	000b8693          	mv	a3,s7
    3244:	c95ff06f          	j	2ed8 <_svfprintf_r+0x22a4>
    3248:	02812783          	lw	a5,40(sp)
    324c:	0017f713          	andi	a4,a5,1
    3250:	920702e3          	beqz	a4,2b74 <_svfprintf_r+0x1f40>
    3254:	919ff06f          	j	2b6c <_svfprintf_r+0x1f38>
    3258:	03012703          	lw	a4,48(sp)
    325c:	00c00793          	li	a5,12
    3260:	00f72023          	sw	a5,0(a4)
    3264:	fff00793          	li	a5,-1
    3268:	00f12823          	sw	a5,16(sp)
    326c:	cf1fd06f          	j	f5c <_svfprintf_r+0x328>
    3270:	0b010913          	addi	s2,sp,176
    3274:	00090513          	mv	a0,s2
    3278:	07112223          	sw	a7,100(sp)
    327c:	0be12823          	sw	t5,176(sp)
    3280:	0bd12a23          	sw	t4,180(sp)
    3284:	0bc12c23          	sw	t3,184(sp)
    3288:	0bb12e23          	sw	s11,188(sp)
    328c:	32d0b0ef          	jal	ra,edb8 <__trunctfdf2>
    3290:	0cc10613          	addi	a2,sp,204
    3294:	425030ef          	jal	ra,6eb8 <frexp>
    3298:	00058613          	mv	a2,a1
    329c:	00050593          	mv	a1,a0
    32a0:	00090513          	mv	a0,s2
    32a4:	10d0b0ef          	jal	ra,ebb0 <__extenddftf2>
    32a8:	0b012703          	lw	a4,176(sp)
    32ac:	09010793          	addi	a5,sp,144
    32b0:	0a010c13          	addi	s8,sp,160
    32b4:	08e12823          	sw	a4,144(sp)
    32b8:	0b412703          	lw	a4,180(sp)
    32bc:	08010613          	addi	a2,sp,128
    32c0:	00078593          	mv	a1,a5
    32c4:	08e12a23          	sw	a4,148(sp)
    32c8:	0b812703          	lw	a4,184(sp)
    32cc:	000c0513          	mv	a0,s8
    32d0:	04f12a23          	sw	a5,84(sp)
    32d4:	08e12c23          	sw	a4,152(sp)
    32d8:	0bc12703          	lw	a4,188(sp)
    32dc:	04c12823          	sw	a2,80(sp)
    32e0:	08012023          	sw	zero,128(sp)
    32e4:	08e12e23          	sw	a4,156(sp)
    32e8:	3ffc0737          	lui	a4,0x3ffc0
    32ec:	08e12623          	sw	a4,140(sp)
    32f0:	08012223          	sw	zero,132(sp)
    32f4:	08012423          	sw	zero,136(sp)
    32f8:	551080ef          	jal	ra,c048 <__multf3>
    32fc:	0a012683          	lw	a3,160(sp)
    3300:	0a412803          	lw	a6,164(sp)
    3304:	0a812e03          	lw	t3,168(sp)
    3308:	0ac12e83          	lw	t4,172(sp)
    330c:	000c0593          	mv	a1,s8
    3310:	00090513          	mv	a0,s2
    3314:	0ad12823          	sw	a3,176(sp)
    3318:	04d12e23          	sw	a3,92(sp)
    331c:	0b012a23          	sw	a6,180(sp)
    3320:	03012623          	sw	a6,44(sp)
    3324:	0bc12c23          	sw	t3,184(sp)
    3328:	03c12223          	sw	t3,36(sp)
    332c:	0bd12e23          	sw	t4,188(sp)
    3330:	03d12023          	sw	t4,32(sp)
    3334:	0a012023          	sw	zero,160(sp)
    3338:	0a012223          	sw	zero,164(sp)
    333c:	0a012423          	sw	zero,168(sp)
    3340:	0a012623          	sw	zero,172(sp)
    3344:	169080ef          	jal	ra,bcac <__eqtf2>
    3348:	02012e83          	lw	t4,32(sp)
    334c:	02412e03          	lw	t3,36(sp)
    3350:	02c12803          	lw	a6,44(sp)
    3354:	05c12683          	lw	a3,92(sp)
    3358:	06412883          	lw	a7,100(sp)
    335c:	9c0508e3          	beqz	a0,2d2c <_svfprintf_r+0x20f8>
    3360:	0000f737          	lui	a4,0xf
    3364:	47470393          	addi	t2,a4,1140 # f474 <hex_symbols.0+0x20>
    3368:	9ddff06f          	j	2d44 <_svfprintf_r+0x2110>
    336c:	06700893          	li	a7,103
    3370:	04012603          	lw	a2,64(sp)
    3374:	0ff00693          	li	a3,255
    3378:	00064703          	lbu	a4,0(a2)
    337c:	12d70263          	beq	a4,a3,34a0 <_svfprintf_r+0x286c>
    3380:	02012783          	lw	a5,32(sp)
    3384:	00000593          	li	a1,0
    3388:	00000513          	li	a0,0
    338c:	00f75e63          	bge	a4,a5,33a8 <_svfprintf_r+0x2774>
    3390:	40e787b3          	sub	a5,a5,a4
    3394:	00164703          	lbu	a4,1(a2)
    3398:	04070a63          	beqz	a4,33ec <_svfprintf_r+0x27b8>
    339c:	00150513          	addi	a0,a0,1
    33a0:	00160613          	addi	a2,a2,1
    33a4:	fed714e3          	bne	a4,a3,338c <_svfprintf_r+0x2758>
    33a8:	04c12023          	sw	a2,64(sp)
    33ac:	02b12423          	sw	a1,40(sp)
    33b0:	02f12023          	sw	a5,32(sp)
    33b4:	02a12623          	sw	a0,44(sp)
    33b8:	02812783          	lw	a5,40(sp)
    33bc:	02c12703          	lw	a4,44(sp)
    33c0:	04c12583          	lw	a1,76(sp)
    33c4:	05112823          	sw	a7,80(sp)
    33c8:	00e78533          	add	a0,a5,a4
    33cc:	d74fd0ef          	jal	ra,940 <__mulsi3>
    33d0:	01250933          	add	s2,a0,s2
    33d4:	fff94813          	not	a6,s2
    33d8:	41f85813          	srai	a6,a6,0x1f
    33dc:	05812c03          	lw	s8,88(sp)
    33e0:	05012883          	lw	a7,80(sp)
    33e4:	01097ab3          	and	s5,s2,a6
    33e8:	fb0ff06f          	j	2b98 <_svfprintf_r+0x1f64>
    33ec:	00064703          	lbu	a4,0(a2)
    33f0:	00158593          	addi	a1,a1,1
    33f4:	fb1ff06f          	j	33a4 <_svfprintf_r+0x2770>
    33f8:	40f90eb3          	sub	t4,s2,a5
    33fc:	001e8913          	addi	s2,t4,1
    3400:	fff94813          	not	a6,s2
    3404:	41f85813          	srai	a6,a6,0x1f
    3408:	05812c03          	lw	s8,88(sp)
    340c:	01097ab3          	and	s5,s2,a6
    3410:	bc9ff06f          	j	2fd8 <_svfprintf_r+0x23a4>
    3414:	03412703          	lw	a4,52(sp)
    3418:	06600893          	li	a7,102
    341c:	00e78eb3          	add	t4,a5,a4
    3420:	013e8933          	add	s2,t4,s3
    3424:	cb9ff06f          	j	30dc <_svfprintf_r+0x24a8>
    3428:	07000693          	li	a3,112
    342c:	00100613          	li	a2,1
    3430:	e70ff06f          	j	2aa0 <_svfprintf_r+0x1e6c>
    3434:	01812783          	lw	a5,24(sp)
    3438:	0007a983          	lw	s3,0(a5)
    343c:	00478793          	addi	a5,a5,4
    3440:	0009d463          	bgez	s3,3448 <_svfprintf_r+0x2814>
    3444:	fff00993          	li	s3,-1
    3448:	0014c883          	lbu	a7,1(s1)
    344c:	00f12c23          	sw	a5,24(sp)
    3450:	00070493          	mv	s1,a4
    3454:	941fd06f          	j	d94 <_svfprintf_r+0x160>
    3458:	00071c63          	bnez	a4,3470 <_svfprintf_r+0x283c>
    345c:	05812c03          	lw	s8,88(sp)
    3460:	00100a93          	li	s5,1
    3464:	06600893          	li	a7,102
    3468:	00100913          	li	s2,1
    346c:	b6dff06f          	j	2fd8 <_svfprintf_r+0x23a4>
    3470:	03412783          	lw	a5,52(sp)
    3474:	05812c03          	lw	s8,88(sp)
    3478:	06600893          	li	a7,102
    347c:	00178e93          	addi	t4,a5,1
    3480:	013e8933          	add	s2,t4,s3
    3484:	fff94813          	not	a6,s2
    3488:	41f85813          	srai	a6,a6,0x1f
    348c:	01097ab3          	and	s5,s2,a6
    3490:	b49ff06f          	j	2fd8 <_svfprintf_r+0x23a4>
    3494:	00200793          	li	a5,2
    3498:	04f12223          	sw	a5,68(sp)
    349c:	ebcff06f          	j	2b58 <_svfprintf_r+0x1f24>
    34a0:	02012423          	sw	zero,40(sp)
    34a4:	02012623          	sw	zero,44(sp)
    34a8:	f11ff06f          	j	33b8 <_svfprintf_r+0x2784>
    34ac:	00812703          	lw	a4,8(sp)
    34b0:	00c75783          	lhu	a5,12(a4)
    34b4:	0407e793          	ori	a5,a5,64
    34b8:	00f71623          	sh	a5,12(a4)
    34bc:	a8dfd06f          	j	f48 <_svfprintf_r+0x314>

000034c0 <_malloc_trim_r>:
    34c0:	fe010113          	addi	sp,sp,-32
    34c4:	01312623          	sw	s3,12(sp)
    34c8:	00812c23          	sw	s0,24(sp)
    34cc:	00912a23          	sw	s1,20(sp)
    34d0:	01212823          	sw	s2,16(sp)
    34d4:	01412423          	sw	s4,8(sp)
    34d8:	00112e23          	sw	ra,28(sp)
    34dc:	00058a13          	mv	s4,a1
    34e0:	00050913          	mv	s2,a0
    34e4:	c2818993          	addi	s3,gp,-984 # 80000428 <__malloc_av_>
    34e8:	0fd030ef          	jal	ra,6de4 <__malloc_lock>
    34ec:	0089a703          	lw	a4,8(s3)
    34f0:	000017b7          	lui	a5,0x1
    34f4:	fef78413          	addi	s0,a5,-17 # fef <_svfprintf_r+0x3bb>
    34f8:	00472483          	lw	s1,4(a4)
    34fc:	ffc4f493          	andi	s1,s1,-4
    3500:	00848433          	add	s0,s1,s0
    3504:	41440433          	sub	s0,s0,s4
    3508:	00c45413          	srli	s0,s0,0xc
    350c:	fff40413          	addi	s0,s0,-1
    3510:	00c41413          	slli	s0,s0,0xc
    3514:	00f44e63          	blt	s0,a5,3530 <_malloc_trim_r+0x70>
    3518:	00000593          	li	a1,0
    351c:	00090513          	mv	a0,s2
    3520:	241030ef          	jal	ra,6f60 <_sbrk_r>
    3524:	0089a783          	lw	a5,8(s3)
    3528:	009787b3          	add	a5,a5,s1
    352c:	02f50863          	beq	a0,a5,355c <_malloc_trim_r+0x9c>
    3530:	00090513          	mv	a0,s2
    3534:	0b5030ef          	jal	ra,6de8 <__malloc_unlock>
    3538:	01c12083          	lw	ra,28(sp)
    353c:	01812403          	lw	s0,24(sp)
    3540:	01412483          	lw	s1,20(sp)
    3544:	01012903          	lw	s2,16(sp)
    3548:	00c12983          	lw	s3,12(sp)
    354c:	00812a03          	lw	s4,8(sp)
    3550:	00000513          	li	a0,0
    3554:	02010113          	addi	sp,sp,32
    3558:	00008067          	ret
    355c:	408005b3          	neg	a1,s0
    3560:	00090513          	mv	a0,s2
    3564:	1fd030ef          	jal	ra,6f60 <_sbrk_r>
    3568:	fff00793          	li	a5,-1
    356c:	04f50863          	beq	a0,a5,35bc <_malloc_trim_r+0xfc>
    3570:	23c18793          	addi	a5,gp,572 # 80000a3c <__malloc_current_mallinfo>
    3574:	0007a703          	lw	a4,0(a5)
    3578:	0089a683          	lw	a3,8(s3)
    357c:	408484b3          	sub	s1,s1,s0
    3580:	0014e493          	ori	s1,s1,1
    3584:	40870733          	sub	a4,a4,s0
    3588:	00090513          	mv	a0,s2
    358c:	0096a223          	sw	s1,4(a3)
    3590:	00e7a023          	sw	a4,0(a5)
    3594:	055030ef          	jal	ra,6de8 <__malloc_unlock>
    3598:	01c12083          	lw	ra,28(sp)
    359c:	01812403          	lw	s0,24(sp)
    35a0:	01412483          	lw	s1,20(sp)
    35a4:	01012903          	lw	s2,16(sp)
    35a8:	00c12983          	lw	s3,12(sp)
    35ac:	00812a03          	lw	s4,8(sp)
    35b0:	00100513          	li	a0,1
    35b4:	02010113          	addi	sp,sp,32
    35b8:	00008067          	ret
    35bc:	00000593          	li	a1,0
    35c0:	00090513          	mv	a0,s2
    35c4:	19d030ef          	jal	ra,6f60 <_sbrk_r>
    35c8:	0089a703          	lw	a4,8(s3)
    35cc:	00f00693          	li	a3,15
    35d0:	40e507b3          	sub	a5,a0,a4
    35d4:	f4f6dee3          	bge	a3,a5,3530 <_malloc_trim_r+0x70>
    35d8:	1ac1a683          	lw	a3,428(gp) # 800009ac <__malloc_sbrk_base>
    35dc:	0017e793          	ori	a5,a5,1
    35e0:	00f72223          	sw	a5,4(a4)
    35e4:	40d50533          	sub	a0,a0,a3
    35e8:	22a1ae23          	sw	a0,572(gp) # 80000a3c <__malloc_current_mallinfo>
    35ec:	f45ff06f          	j	3530 <_malloc_trim_r+0x70>

000035f0 <_free_r>:
    35f0:	16058e63          	beqz	a1,376c <_free_r+0x17c>
    35f4:	ff010113          	addi	sp,sp,-16
    35f8:	00812423          	sw	s0,8(sp)
    35fc:	00912223          	sw	s1,4(sp)
    3600:	00058413          	mv	s0,a1
    3604:	00050493          	mv	s1,a0
    3608:	00112623          	sw	ra,12(sp)
    360c:	7d8030ef          	jal	ra,6de4 <__malloc_lock>
    3610:	ffc42503          	lw	a0,-4(s0)
    3614:	ff840713          	addi	a4,s0,-8
    3618:	ffe57793          	andi	a5,a0,-2
    361c:	00f70633          	add	a2,a4,a5
    3620:	c2818593          	addi	a1,gp,-984 # 80000428 <__malloc_av_>
    3624:	00462683          	lw	a3,4(a2)
    3628:	0085a803          	lw	a6,8(a1)
    362c:	ffc6f693          	andi	a3,a3,-4
    3630:	18c80e63          	beq	a6,a2,37cc <_free_r+0x1dc>
    3634:	00d62223          	sw	a3,4(a2)
    3638:	00157513          	andi	a0,a0,1
    363c:	00d60833          	add	a6,a2,a3
    3640:	08051e63          	bnez	a0,36dc <_free_r+0xec>
    3644:	ff842303          	lw	t1,-8(s0)
    3648:	00482803          	lw	a6,4(a6) # 3ffe0004 <__crt0_copy_data_src_begin+0x3ffd0284>
    364c:	40670733          	sub	a4,a4,t1
    3650:	00872883          	lw	a7,8(a4)
    3654:	c3018513          	addi	a0,gp,-976 # 80000430 <__malloc_av_+0x8>
    3658:	006787b3          	add	a5,a5,t1
    365c:	00187813          	andi	a6,a6,1
    3660:	14a88063          	beq	a7,a0,37a0 <_free_r+0x1b0>
    3664:	00c72303          	lw	t1,12(a4)
    3668:	0068a623          	sw	t1,12(a7)
    366c:	01132423          	sw	a7,8(t1) # 80000008 <__ctr0_io_space_begin+0x80000208>
    3670:	1a080463          	beqz	a6,3818 <_free_r+0x228>
    3674:	0017e693          	ori	a3,a5,1
    3678:	00d72223          	sw	a3,4(a4)
    367c:	00f62023          	sw	a5,0(a2)
    3680:	1ff00693          	li	a3,511
    3684:	06f6ec63          	bltu	a3,a5,36fc <_free_r+0x10c>
    3688:	ff87f693          	andi	a3,a5,-8
    368c:	00868693          	addi	a3,a3,8
    3690:	0045a503          	lw	a0,4(a1)
    3694:	00d586b3          	add	a3,a1,a3
    3698:	0006a603          	lw	a2,0(a3)
    369c:	0057d813          	srli	a6,a5,0x5
    36a0:	00100793          	li	a5,1
    36a4:	010797b3          	sll	a5,a5,a6
    36a8:	00a7e7b3          	or	a5,a5,a0
    36ac:	ff868513          	addi	a0,a3,-8
    36b0:	00a72623          	sw	a0,12(a4)
    36b4:	00c72423          	sw	a2,8(a4)
    36b8:	00f5a223          	sw	a5,4(a1)
    36bc:	00e6a023          	sw	a4,0(a3)
    36c0:	00e62623          	sw	a4,12(a2)
    36c4:	00812403          	lw	s0,8(sp)
    36c8:	00c12083          	lw	ra,12(sp)
    36cc:	00048513          	mv	a0,s1
    36d0:	00412483          	lw	s1,4(sp)
    36d4:	01010113          	addi	sp,sp,16
    36d8:	7100306f          	j	6de8 <__malloc_unlock>
    36dc:	00482503          	lw	a0,4(a6)
    36e0:	00157513          	andi	a0,a0,1
    36e4:	08050663          	beqz	a0,3770 <_free_r+0x180>
    36e8:	0017e693          	ori	a3,a5,1
    36ec:	fed42e23          	sw	a3,-4(s0)
    36f0:	00f62023          	sw	a5,0(a2)
    36f4:	1ff00693          	li	a3,511
    36f8:	f8f6f8e3          	bgeu	a3,a5,3688 <_free_r+0x98>
    36fc:	0097d693          	srli	a3,a5,0x9
    3700:	00400613          	li	a2,4
    3704:	10d66e63          	bltu	a2,a3,3820 <_free_r+0x230>
    3708:	0067d693          	srli	a3,a5,0x6
    370c:	03968513          	addi	a0,a3,57
    3710:	03868613          	addi	a2,a3,56
    3714:	00351513          	slli	a0,a0,0x3
    3718:	00a58533          	add	a0,a1,a0
    371c:	00052683          	lw	a3,0(a0)
    3720:	ff850513          	addi	a0,a0,-8
    3724:	00d51863          	bne	a0,a3,3734 <_free_r+0x144>
    3728:	1500006f          	j	3878 <_free_r+0x288>
    372c:	0086a683          	lw	a3,8(a3)
    3730:	00d50863          	beq	a0,a3,3740 <_free_r+0x150>
    3734:	0046a603          	lw	a2,4(a3)
    3738:	ffc67613          	andi	a2,a2,-4
    373c:	fec7e8e3          	bltu	a5,a2,372c <_free_r+0x13c>
    3740:	00c6a503          	lw	a0,12(a3)
    3744:	00a72623          	sw	a0,12(a4)
    3748:	00d72423          	sw	a3,8(a4)
    374c:	00812403          	lw	s0,8(sp)
    3750:	00e52423          	sw	a4,8(a0)
    3754:	00c12083          	lw	ra,12(sp)
    3758:	00048513          	mv	a0,s1
    375c:	00412483          	lw	s1,4(sp)
    3760:	00e6a623          	sw	a4,12(a3)
    3764:	01010113          	addi	sp,sp,16
    3768:	6800306f          	j	6de8 <__malloc_unlock>
    376c:	00008067          	ret
    3770:	00d787b3          	add	a5,a5,a3
    3774:	c3018513          	addi	a0,gp,-976 # 80000430 <__malloc_av_+0x8>
    3778:	00862683          	lw	a3,8(a2)
    377c:	0ca68c63          	beq	a3,a0,3854 <_free_r+0x264>
    3780:	00c62803          	lw	a6,12(a2)
    3784:	0017e513          	ori	a0,a5,1
    3788:	00f70633          	add	a2,a4,a5
    378c:	0106a623          	sw	a6,12(a3)
    3790:	00d82423          	sw	a3,8(a6)
    3794:	00a72223          	sw	a0,4(a4)
    3798:	00f62023          	sw	a5,0(a2)
    379c:	ee5ff06f          	j	3680 <_free_r+0x90>
    37a0:	12081c63          	bnez	a6,38d8 <_free_r+0x2e8>
    37a4:	00862583          	lw	a1,8(a2)
    37a8:	00c62603          	lw	a2,12(a2)
    37ac:	00f686b3          	add	a3,a3,a5
    37b0:	0016e793          	ori	a5,a3,1
    37b4:	00c5a623          	sw	a2,12(a1)
    37b8:	00b62423          	sw	a1,8(a2)
    37bc:	00f72223          	sw	a5,4(a4)
    37c0:	00d70733          	add	a4,a4,a3
    37c4:	00d72023          	sw	a3,0(a4)
    37c8:	efdff06f          	j	36c4 <_free_r+0xd4>
    37cc:	00157513          	andi	a0,a0,1
    37d0:	00d786b3          	add	a3,a5,a3
    37d4:	02051063          	bnez	a0,37f4 <_free_r+0x204>
    37d8:	ff842503          	lw	a0,-8(s0)
    37dc:	40a70733          	sub	a4,a4,a0
    37e0:	00c72783          	lw	a5,12(a4)
    37e4:	00872603          	lw	a2,8(a4)
    37e8:	00a686b3          	add	a3,a3,a0
    37ec:	00f62623          	sw	a5,12(a2)
    37f0:	00c7a423          	sw	a2,8(a5)
    37f4:	0016e613          	ori	a2,a3,1
    37f8:	1b01a783          	lw	a5,432(gp) # 800009b0 <__malloc_trim_threshold>
    37fc:	00c72223          	sw	a2,4(a4)
    3800:	00e5a423          	sw	a4,8(a1)
    3804:	ecf6e0e3          	bltu	a3,a5,36c4 <_free_r+0xd4>
    3808:	1bc1a583          	lw	a1,444(gp) # 800009bc <__malloc_top_pad>
    380c:	00048513          	mv	a0,s1
    3810:	cb1ff0ef          	jal	ra,34c0 <_malloc_trim_r>
    3814:	eb1ff06f          	j	36c4 <_free_r+0xd4>
    3818:	00d787b3          	add	a5,a5,a3
    381c:	f5dff06f          	j	3778 <_free_r+0x188>
    3820:	01400613          	li	a2,20
    3824:	02d67063          	bgeu	a2,a3,3844 <_free_r+0x254>
    3828:	05400613          	li	a2,84
    382c:	06d66463          	bltu	a2,a3,3894 <_free_r+0x2a4>
    3830:	00c7d693          	srli	a3,a5,0xc
    3834:	06f68513          	addi	a0,a3,111
    3838:	06e68613          	addi	a2,a3,110
    383c:	00351513          	slli	a0,a0,0x3
    3840:	ed9ff06f          	j	3718 <_free_r+0x128>
    3844:	05c68513          	addi	a0,a3,92
    3848:	05b68613          	addi	a2,a3,91
    384c:	00351513          	slli	a0,a0,0x3
    3850:	ec9ff06f          	j	3718 <_free_r+0x128>
    3854:	00e5aa23          	sw	a4,20(a1)
    3858:	00e5a823          	sw	a4,16(a1)
    385c:	0017e693          	ori	a3,a5,1
    3860:	00a72623          	sw	a0,12(a4)
    3864:	00a72423          	sw	a0,8(a4)
    3868:	00d72223          	sw	a3,4(a4)
    386c:	00f70733          	add	a4,a4,a5
    3870:	00f72023          	sw	a5,0(a4)
    3874:	e51ff06f          	j	36c4 <_free_r+0xd4>
    3878:	0045a803          	lw	a6,4(a1)
    387c:	40265613          	srai	a2,a2,0x2
    3880:	00100793          	li	a5,1
    3884:	00c797b3          	sll	a5,a5,a2
    3888:	0107e7b3          	or	a5,a5,a6
    388c:	00f5a223          	sw	a5,4(a1)
    3890:	eb5ff06f          	j	3744 <_free_r+0x154>
    3894:	15400613          	li	a2,340
    3898:	00d66c63          	bltu	a2,a3,38b0 <_free_r+0x2c0>
    389c:	00f7d693          	srli	a3,a5,0xf
    38a0:	07868513          	addi	a0,a3,120
    38a4:	07768613          	addi	a2,a3,119
    38a8:	00351513          	slli	a0,a0,0x3
    38ac:	e6dff06f          	j	3718 <_free_r+0x128>
    38b0:	55400613          	li	a2,1364
    38b4:	00d66c63          	bltu	a2,a3,38cc <_free_r+0x2dc>
    38b8:	0127d693          	srli	a3,a5,0x12
    38bc:	07d68513          	addi	a0,a3,125
    38c0:	07c68613          	addi	a2,a3,124
    38c4:	00351513          	slli	a0,a0,0x3
    38c8:	e51ff06f          	j	3718 <_free_r+0x128>
    38cc:	3f800513          	li	a0,1016
    38d0:	07e00613          	li	a2,126
    38d4:	e45ff06f          	j	3718 <_free_r+0x128>
    38d8:	0017e693          	ori	a3,a5,1
    38dc:	00d72223          	sw	a3,4(a4)
    38e0:	00f62023          	sw	a5,0(a2)
    38e4:	de1ff06f          	j	36c4 <_free_r+0xd4>

000038e8 <eshdn1>:
    38e8:	00450693          	addi	a3,a0,4
    38ec:	00000713          	li	a4,0
    38f0:	01a50513          	addi	a0,a0,26
    38f4:	ffff8837          	lui	a6,0xffff8
    38f8:	0006d783          	lhu	a5,0(a3)
    38fc:	0017f613          	andi	a2,a5,1
    3900:	00060463          	beqz	a2,3908 <eshdn1+0x20>
    3904:	00176713          	ori	a4,a4,1
    3908:	00277613          	andi	a2,a4,2
    390c:	0017d793          	srli	a5,a5,0x1
    3910:	00171713          	slli	a4,a4,0x1
    3914:	0107e5b3          	or	a1,a5,a6
    3918:	00060663          	beqz	a2,3924 <eshdn1+0x3c>
    391c:	01059793          	slli	a5,a1,0x10
    3920:	0107d793          	srli	a5,a5,0x10
    3924:	00f69023          	sh	a5,0(a3)
    3928:	01071713          	slli	a4,a4,0x10
    392c:	00268693          	addi	a3,a3,2
    3930:	01075713          	srli	a4,a4,0x10
    3934:	fcd512e3          	bne	a0,a3,38f8 <eshdn1+0x10>
    3938:	00008067          	ret

0000393c <eshup1>:
    393c:	01850693          	addi	a3,a0,24
    3940:	00000713          	li	a4,0
    3944:	00250513          	addi	a0,a0,2
    3948:	0006d783          	lhu	a5,0(a3)
    394c:	01079613          	slli	a2,a5,0x10
    3950:	41065613          	srai	a2,a2,0x10
    3954:	00179793          	slli	a5,a5,0x1
    3958:	00065463          	bgez	a2,3960 <eshup1+0x24>
    395c:	00176713          	ori	a4,a4,1
    3960:	00277613          	andi	a2,a4,2
    3964:	01079793          	slli	a5,a5,0x10
    3968:	00171713          	slli	a4,a4,0x1
    396c:	0107d793          	srli	a5,a5,0x10
    3970:	00060463          	beqz	a2,3978 <eshup1+0x3c>
    3974:	0017e793          	ori	a5,a5,1
    3978:	00f69023          	sh	a5,0(a3)
    397c:	01071713          	slli	a4,a4,0x10
    3980:	ffe68693          	addi	a3,a3,-2
    3984:	01075713          	srli	a4,a4,0x10
    3988:	fcd510e3          	bne	a0,a3,3948 <eshup1+0xc>
    398c:	00008067          	ret

00003990 <m16m>:
    3990:	fc010113          	addi	sp,sp,-64
    3994:	03412423          	sw	s4,40(sp)
    3998:	00010a37          	lui	s4,0x10
    399c:	02812c23          	sw	s0,56(sp)
    39a0:	02912a23          	sw	s1,52(sp)
    39a4:	03212823          	sw	s2,48(sp)
    39a8:	03312623          	sw	s3,44(sp)
    39ac:	03512223          	sw	s5,36(sp)
    39b0:	02112e23          	sw	ra,60(sp)
    39b4:	00050993          	mv	s3,a0
    39b8:	00060493          	mv	s1,a2
    39bc:	00011d23          	sh	zero,26(sp)
    39c0:	00011e23          	sh	zero,28(sp)
    39c4:	01858913          	addi	s2,a1,24
    39c8:	01c10413          	addi	s0,sp,28
    39cc:	00810a93          	addi	s5,sp,8
    39d0:	fffa0a13          	addi	s4,s4,-1 # ffff <__crt0_copy_data_src_begin+0x27f>
    39d4:	00095503          	lhu	a0,0(s2)
    39d8:	00098593          	mv	a1,s3
    39dc:	ffe40413          	addi	s0,s0,-2
    39e0:	ffe90913          	addi	s2,s2,-2
    39e4:	02050a63          	beqz	a0,3a18 <m16m+0x88>
    39e8:	f59fc0ef          	jal	ra,940 <__mulsi3>
    39ec:	00245703          	lhu	a4,2(s0)
    39f0:	00045683          	lhu	a3,0(s0)
    39f4:	014577b3          	and	a5,a0,s4
    39f8:	00e787b3          	add	a5,a5,a4
    39fc:	01055513          	srli	a0,a0,0x10
    3a00:	0107d713          	srli	a4,a5,0x10
    3a04:	00d50533          	add	a0,a0,a3
    3a08:	00e50533          	add	a0,a0,a4
    3a0c:	00a41023          	sh	a0,0(s0)
    3a10:	00f41123          	sh	a5,2(s0)
    3a14:	01055513          	srli	a0,a0,0x10
    3a18:	fea41f23          	sh	a0,-2(s0)
    3a1c:	fb541ce3          	bne	s0,s5,39d4 <m16m+0x44>
    3a20:	00448613          	addi	a2,s1,4
    3a24:	01e10713          	addi	a4,sp,30
    3a28:	00045783          	lhu	a5,0(s0)
    3a2c:	00240413          	addi	s0,s0,2
    3a30:	00260613          	addi	a2,a2,2
    3a34:	fef61f23          	sh	a5,-2(a2)
    3a38:	fee418e3          	bne	s0,a4,3a28 <m16m+0x98>
    3a3c:	03c12083          	lw	ra,60(sp)
    3a40:	03812403          	lw	s0,56(sp)
    3a44:	03412483          	lw	s1,52(sp)
    3a48:	03012903          	lw	s2,48(sp)
    3a4c:	02c12983          	lw	s3,44(sp)
    3a50:	02812a03          	lw	s4,40(sp)
    3a54:	02412a83          	lw	s5,36(sp)
    3a58:	04010113          	addi	sp,sp,64
    3a5c:	00008067          	ret

00003a60 <emovo.constprop.0>:
    3a60:	00055703          	lhu	a4,0(a0)
    3a64:	00255783          	lhu	a5,2(a0)
    3a68:	00070663          	beqz	a4,3a74 <emovo.constprop.0+0x14>
    3a6c:	00008737          	lui	a4,0x8
    3a70:	00e7e7b3          	or	a5,a5,a4
    3a74:	00f59923          	sh	a5,18(a1)
    3a78:	00255703          	lhu	a4,2(a0)
    3a7c:	000087b7          	lui	a5,0x8
    3a80:	fff78793          	addi	a5,a5,-1 # 7fff <_vfiprintf_r+0x17f>
    3a84:	02f70463          	beq	a4,a5,3aac <emovo.constprop.0+0x4c>
    3a88:	00650793          	addi	a5,a0,6
    3a8c:	01058593          	addi	a1,a1,16
    3a90:	01850513          	addi	a0,a0,24
    3a94:	0007d703          	lhu	a4,0(a5)
    3a98:	00278793          	addi	a5,a5,2
    3a9c:	ffe58593          	addi	a1,a1,-2
    3aa0:	00e59123          	sh	a4,2(a1)
    3aa4:	fea798e3          	bne	a5,a0,3a94 <emovo.constprop.0+0x34>
    3aa8:	00008067          	ret
    3aac:	00650793          	addi	a5,a0,6
    3ab0:	01a50513          	addi	a0,a0,26
    3ab4:	0007d703          	lhu	a4,0(a5)
    3ab8:	00278793          	addi	a5,a5,2
    3abc:	02071a63          	bnez	a4,3af0 <emovo.constprop.0+0x90>
    3ac0:	fef51ae3          	bne	a0,a5,3ab4 <emovo.constprop.0+0x54>
    3ac4:	01258713          	addi	a4,a1,18
    3ac8:	00058793          	mv	a5,a1
    3acc:	00278793          	addi	a5,a5,2
    3ad0:	fe079f23          	sh	zero,-2(a5)
    3ad4:	fee79ce3          	bne	a5,a4,3acc <emovo.constprop.0+0x6c>
    3ad8:	0125d783          	lhu	a5,18(a1)
    3adc:	00008737          	lui	a4,0x8
    3ae0:	fff70713          	addi	a4,a4,-1 # 7fff <_vfiprintf_r+0x17f>
    3ae4:	00e7e7b3          	or	a5,a5,a4
    3ae8:	00f59923          	sh	a5,18(a1)
    3aec:	00008067          	ret
    3af0:	01058713          	addi	a4,a1,16
    3af4:	00058793          	mv	a5,a1
    3af8:	00278793          	addi	a5,a5,2
    3afc:	fe079f23          	sh	zero,-2(a5)
    3b00:	fee79ce3          	bne	a5,a4,3af8 <emovo.constprop.0+0x98>
    3b04:	ffffc7b7          	lui	a5,0xffffc
    3b08:	00f59823          	sh	a5,16(a1)
    3b0c:	ffff87b7          	lui	a5,0xffff8
    3b10:	fff7c793          	not	a5,a5
    3b14:	00f59923          	sh	a5,18(a1)
    3b18:	00008067          	ret

00003b1c <enormlz>:
    3b1c:	00455783          	lhu	a5,4(a0)
    3b20:	ff010113          	addi	sp,sp,-16
    3b24:	00912223          	sw	s1,4(sp)
    3b28:	00112623          	sw	ra,12(sp)
    3b2c:	00812423          	sw	s0,8(sp)
    3b30:	01212023          	sw	s2,0(sp)
    3b34:	00050493          	mv	s1,a0
    3b38:	0c079a63          	bnez	a5,3c0c <enormlz+0xf0>
    3b3c:	00655783          	lhu	a5,6(a0)
    3b40:	00000413          	li	s0,0
    3b44:	01079713          	slli	a4,a5,0x10
    3b48:	41075713          	srai	a4,a4,0x10
    3b4c:	0a074263          	bltz	a4,3bf0 <enormlz+0xd4>
    3b50:	01850693          	addi	a3,a0,24
    3b54:	0a000613          	li	a2,160
    3b58:	02079663          	bnez	a5,3b84 <enormlz+0x68>
    3b5c:	00448793          	addi	a5,s1,4
    3b60:	0027d703          	lhu	a4,2(a5) # ffff8002 <__ctr0_io_space_begin+0xffff8202>
    3b64:	00278793          	addi	a5,a5,2
    3b68:	fee79f23          	sh	a4,-2(a5)
    3b6c:	fed79ae3          	bne	a5,a3,3b60 <enormlz+0x44>
    3b70:	00049c23          	sh	zero,24(s1)
    3b74:	01040413          	addi	s0,s0,16
    3b78:	06c40c63          	beq	s0,a2,3bf0 <enormlz+0xd4>
    3b7c:	0064d783          	lhu	a5,6(s1)
    3b80:	fc078ee3          	beqz	a5,3b5c <enormlz+0x40>
    3b84:	0ff00713          	li	a4,255
    3b88:	04f76063          	bltu	a4,a5,3bc8 <enormlz+0xac>
    3b8c:	01848813          	addi	a6,s1,24
    3b90:	00248593          	addi	a1,s1,2
    3b94:	0ff00513          	li	a0,255
    3b98:	00000793          	li	a5,0
    3b9c:	00080713          	mv	a4,a6
    3ba0:	00075683          	lhu	a3,0(a4)
    3ba4:	ffe70713          	addi	a4,a4,-2
    3ba8:	00869613          	slli	a2,a3,0x8
    3bac:	00c7e7b3          	or	a5,a5,a2
    3bb0:	00f71123          	sh	a5,2(a4)
    3bb4:	0086d793          	srli	a5,a3,0x8
    3bb8:	feb714e3          	bne	a4,a1,3ba0 <enormlz+0x84>
    3bbc:	0064d783          	lhu	a5,6(s1)
    3bc0:	00840413          	addi	s0,s0,8
    3bc4:	fcf57ae3          	bgeu	a0,a5,3b98 <enormlz+0x7c>
    3bc8:	0a000913          	li	s2,160
    3bcc:	0140006f          	j	3be0 <enormlz+0xc4>
    3bd0:	00140413          	addi	s0,s0,1
    3bd4:	d69ff0ef          	jal	ra,393c <eshup1>
    3bd8:	00894c63          	blt	s2,s0,3bf0 <enormlz+0xd4>
    3bdc:	0064d783          	lhu	a5,6(s1)
    3be0:	01079793          	slli	a5,a5,0x10
    3be4:	4107d793          	srai	a5,a5,0x10
    3be8:	00048513          	mv	a0,s1
    3bec:	fe07d2e3          	bgez	a5,3bd0 <enormlz+0xb4>
    3bf0:	00c12083          	lw	ra,12(sp)
    3bf4:	00040513          	mv	a0,s0
    3bf8:	00812403          	lw	s0,8(sp)
    3bfc:	00412483          	lw	s1,4(sp)
    3c00:	00012903          	lw	s2,0(sp)
    3c04:	01010113          	addi	sp,sp,16
    3c08:	00008067          	ret
    3c0c:	0ff00713          	li	a4,255
    3c10:	00000413          	li	s0,0
    3c14:	04f76063          	bltu	a4,a5,3c54 <enormlz+0x138>
    3c18:	f6f00913          	li	s2,-145
    3c1c:	0140006f          	j	3c30 <enormlz+0x114>
    3c20:	fff40413          	addi	s0,s0,-1
    3c24:	cc5ff0ef          	jal	ra,38e8 <eshdn1>
    3c28:	fd2404e3          	beq	s0,s2,3bf0 <enormlz+0xd4>
    3c2c:	0044d783          	lhu	a5,4(s1)
    3c30:	00048513          	mv	a0,s1
    3c34:	fe0796e3          	bnez	a5,3c20 <enormlz+0x104>
    3c38:	00c12083          	lw	ra,12(sp)
    3c3c:	00040513          	mv	a0,s0
    3c40:	00812403          	lw	s0,8(sp)
    3c44:	00412483          	lw	s1,4(sp)
    3c48:	00012903          	lw	s2,0(sp)
    3c4c:	01010113          	addi	sp,sp,16
    3c50:	00008067          	ret
    3c54:	00450713          	addi	a4,a0,4
    3c58:	01a50593          	addi	a1,a0,26
    3c5c:	00000793          	li	a5,0
    3c60:	00075683          	lhu	a3,0(a4)
    3c64:	00270713          	addi	a4,a4,2
    3c68:	0086d613          	srli	a2,a3,0x8
    3c6c:	00c7e7b3          	or	a5,a5,a2
    3c70:	00869693          	slli	a3,a3,0x8
    3c74:	fef71f23          	sh	a5,-2(a4)
    3c78:	01069793          	slli	a5,a3,0x10
    3c7c:	0107d793          	srli	a5,a5,0x10
    3c80:	feb710e3          	bne	a4,a1,3c60 <enormlz+0x144>
    3c84:	0044d783          	lhu	a5,4(s1)
    3c88:	ff800413          	li	s0,-8
    3c8c:	f8dff06f          	j	3c18 <enormlz+0xfc>

00003c90 <eshift.part.0>:
    3c90:	fe010113          	addi	sp,sp,-32
    3c94:	00812c23          	sw	s0,24(sp)
    3c98:	00912a23          	sw	s1,20(sp)
    3c9c:	00112e23          	sw	ra,28(sp)
    3ca0:	01212823          	sw	s2,16(sp)
    3ca4:	01312623          	sw	s3,12(sp)
    3ca8:	00058493          	mv	s1,a1
    3cac:	00050413          	mv	s0,a0
    3cb0:	0a05c463          	bltz	a1,3d58 <eshift.part.0+0xc8>
    3cb4:	00f00793          	li	a5,15
    3cb8:	00058613          	mv	a2,a1
    3cbc:	00450513          	addi	a0,a0,4
    3cc0:	01840693          	addi	a3,s0,24
    3cc4:	00f00593          	li	a1,15
    3cc8:	0297d463          	bge	a5,s1,3cf0 <eshift.part.0+0x60>
    3ccc:	00050793          	mv	a5,a0
    3cd0:	0027d703          	lhu	a4,2(a5)
    3cd4:	00278793          	addi	a5,a5,2
    3cd8:	fee79f23          	sh	a4,-2(a5)
    3cdc:	fed79ae3          	bne	a5,a3,3cd0 <eshift.part.0+0x40>
    3ce0:	00041c23          	sh	zero,24(s0)
    3ce4:	ff060613          	addi	a2,a2,-16
    3ce8:	fec5c2e3          	blt	a1,a2,3ccc <eshift.part.0+0x3c>
    3cec:	00f4f493          	andi	s1,s1,15
    3cf0:	00700793          	li	a5,7
    3cf4:	0297d863          	bge	a5,s1,3d24 <eshift.part.0+0x94>
    3cf8:	01840713          	addi	a4,s0,24
    3cfc:	00240593          	addi	a1,s0,2
    3d00:	00000793          	li	a5,0
    3d04:	00075683          	lhu	a3,0(a4)
    3d08:	ffe70713          	addi	a4,a4,-2
    3d0c:	00869613          	slli	a2,a3,0x8
    3d10:	00c7e7b3          	or	a5,a5,a2
    3d14:	00f71123          	sh	a5,2(a4)
    3d18:	0086d793          	srli	a5,a3,0x8
    3d1c:	feb714e3          	bne	a4,a1,3d04 <eshift.part.0+0x74>
    3d20:	ff848493          	addi	s1,s1,-8
    3d24:	00048a63          	beqz	s1,3d38 <eshift.part.0+0xa8>
    3d28:	fff48493          	addi	s1,s1,-1
    3d2c:	00040513          	mv	a0,s0
    3d30:	c0dff0ef          	jal	ra,393c <eshup1>
    3d34:	fe049ae3          	bnez	s1,3d28 <eshift.part.0+0x98>
    3d38:	01c12083          	lw	ra,28(sp)
    3d3c:	01812403          	lw	s0,24(sp)
    3d40:	01412483          	lw	s1,20(sp)
    3d44:	01012903          	lw	s2,16(sp)
    3d48:	00c12983          	lw	s3,12(sp)
    3d4c:	00000513          	li	a0,0
    3d50:	02010113          	addi	sp,sp,32
    3d54:	00008067          	ret
    3d58:	ff100793          	li	a5,-15
    3d5c:	40b00933          	neg	s2,a1
    3d60:	00000993          	li	s3,0
    3d64:	01850593          	addi	a1,a0,24
    3d68:	00450693          	addi	a3,a0,4
    3d6c:	00f00613          	li	a2,15
    3d70:	0cf4d863          	bge	s1,a5,3e40 <eshift.part.0+0x1b0>
    3d74:	01845703          	lhu	a4,24(s0)
    3d78:	00058793          	mv	a5,a1
    3d7c:	00e9e9b3          	or	s3,s3,a4
    3d80:	ffe7d703          	lhu	a4,-2(a5)
    3d84:	ffe78793          	addi	a5,a5,-2
    3d88:	00e79123          	sh	a4,2(a5)
    3d8c:	fed79ae3          	bne	a5,a3,3d80 <eshift.part.0+0xf0>
    3d90:	00041223          	sh	zero,4(s0)
    3d94:	ff090913          	addi	s2,s2,-16
    3d98:	fd264ee3          	blt	a2,s2,3d74 <eshift.part.0+0xe4>
    3d9c:	ff000913          	li	s2,-16
    3da0:	ff100713          	li	a4,-15
    3da4:	40990933          	sub	s2,s2,s1
    3da8:	00000793          	li	a5,0
    3dac:	08e4c463          	blt	s1,a4,3e34 <eshift.part.0+0x1a4>
    3db0:	00f90933          	add	s2,s2,a5
    3db4:	00700793          	li	a5,7
    3db8:	0327de63          	bge	a5,s2,3df4 <eshift.part.0+0x164>
    3dbc:	01844783          	lbu	a5,24(s0)
    3dc0:	01a40593          	addi	a1,s0,26
    3dc4:	00f9e9b3          	or	s3,s3,a5
    3dc8:	00000793          	li	a5,0
    3dcc:	0006d703          	lhu	a4,0(a3)
    3dd0:	00268693          	addi	a3,a3,2
    3dd4:	00875613          	srli	a2,a4,0x8
    3dd8:	00c7e7b3          	or	a5,a5,a2
    3ddc:	00871713          	slli	a4,a4,0x8
    3de0:	fef69f23          	sh	a5,-2(a3)
    3de4:	01071793          	slli	a5,a4,0x10
    3de8:	0107d793          	srli	a5,a5,0x10
    3dec:	feb690e3          	bne	a3,a1,3dcc <eshift.part.0+0x13c>
    3df0:	ff890913          	addi	s2,s2,-8
    3df4:	02090063          	beqz	s2,3e14 <eshift.part.0+0x184>
    3df8:	01845783          	lhu	a5,24(s0)
    3dfc:	fff90913          	addi	s2,s2,-1
    3e00:	00040513          	mv	a0,s0
    3e04:	0017f793          	andi	a5,a5,1
    3e08:	00f9e9b3          	or	s3,s3,a5
    3e0c:	addff0ef          	jal	ra,38e8 <eshdn1>
    3e10:	fe0914e3          	bnez	s2,3df8 <eshift.part.0+0x168>
    3e14:	01c12083          	lw	ra,28(sp)
    3e18:	01812403          	lw	s0,24(sp)
    3e1c:	01412483          	lw	s1,20(sp)
    3e20:	01012903          	lw	s2,16(sp)
    3e24:	01303533          	snez	a0,s3
    3e28:	00c12983          	lw	s3,12(sp)
    3e2c:	02010113          	addi	sp,sp,32
    3e30:	00008067          	ret
    3e34:	ff097793          	andi	a5,s2,-16
    3e38:	40f007b3          	neg	a5,a5
    3e3c:	f75ff06f          	j	3db0 <eshift.part.0+0x120>
    3e40:	ff900793          	li	a5,-7
    3e44:	f6f4cce3          	blt	s1,a5,3dbc <eshift.part.0+0x12c>
    3e48:	fb1ff06f          	j	3df8 <eshift.part.0+0x168>

00003e4c <emovi>:
    3e4c:	01255783          	lhu	a5,18(a0)
    3e50:	000086b7          	lui	a3,0x8
    3e54:	fff68693          	addi	a3,a3,-1 # 7fff <_vfiprintf_r+0x17f>
    3e58:	00f7d793          	srli	a5,a5,0xf
    3e5c:	40f007b3          	neg	a5,a5
    3e60:	00f59023          	sh	a5,0(a1)
    3e64:	01255703          	lhu	a4,18(a0)
    3e68:	01050793          	addi	a5,a0,16
    3e6c:	00d77733          	and	a4,a4,a3
    3e70:	00e59123          	sh	a4,2(a1)
    3e74:	02d70663          	beq	a4,a3,3ea0 <emovi+0x54>
    3e78:	00658713          	addi	a4,a1,6
    3e7c:	00059223          	sh	zero,4(a1)
    3e80:	ffe50513          	addi	a0,a0,-2
    3e84:	0007d683          	lhu	a3,0(a5)
    3e88:	ffe78793          	addi	a5,a5,-2
    3e8c:	00270713          	addi	a4,a4,2
    3e90:	fed71f23          	sh	a3,-2(a4)
    3e94:	fea798e3          	bne	a5,a0,3e84 <emovi+0x38>
    3e98:	00059c23          	sh	zero,24(a1)
    3e9c:	00008067          	ret
    3ea0:	01255683          	lhu	a3,18(a0)
    3ea4:	00e6f6b3          	and	a3,a3,a4
    3ea8:	00e69e63          	bne	a3,a4,3ec4 <emovi+0x78>
    3eac:	01250613          	addi	a2,a0,18
    3eb0:	00050713          	mv	a4,a0
    3eb4:	00075683          	lhu	a3,0(a4)
    3eb8:	00270713          	addi	a4,a4,2
    3ebc:	02069063          	bnez	a3,3edc <emovi+0x90>
    3ec0:	fec71ae3          	bne	a4,a2,3eb4 <emovi+0x68>
    3ec4:	00458793          	addi	a5,a1,4
    3ec8:	01a58593          	addi	a1,a1,26
    3ecc:	00278793          	addi	a5,a5,2
    3ed0:	fe079f23          	sh	zero,-2(a5)
    3ed4:	feb79ce3          	bne	a5,a1,3ecc <emovi+0x80>
    3ed8:	00008067          	ret
    3edc:	00658713          	addi	a4,a1,6
    3ee0:	00059223          	sh	zero,4(a1)
    3ee4:	ffc50513          	addi	a0,a0,-4
    3ee8:	0007d683          	lhu	a3,0(a5)
    3eec:	ffe78793          	addi	a5,a5,-2
    3ef0:	00270713          	addi	a4,a4,2
    3ef4:	fed71f23          	sh	a3,-2(a4)
    3ef8:	fef518e3          	bne	a0,a5,3ee8 <emovi+0x9c>
    3efc:	00008067          	ret

00003f00 <ecmp>:
    3f00:	01255783          	lhu	a5,18(a0)
    3f04:	fb010113          	addi	sp,sp,-80
    3f08:	04812423          	sw	s0,72(sp)
    3f0c:	fff7c793          	not	a5,a5
    3f10:	04112623          	sw	ra,76(sp)
    3f14:	01179713          	slli	a4,a5,0x11
    3f18:	00058413          	mv	s0,a1
    3f1c:	00071e63          	bnez	a4,3f38 <ecmp+0x38>
    3f20:	01250693          	addi	a3,a0,18
    3f24:	00050793          	mv	a5,a0
    3f28:	0007d703          	lhu	a4,0(a5)
    3f2c:	00278793          	addi	a5,a5,2
    3f30:	08071c63          	bnez	a4,3fc8 <ecmp+0xc8>
    3f34:	fed79ae3          	bne	a5,a3,3f28 <ecmp+0x28>
    3f38:	01245783          	lhu	a5,18(s0)
    3f3c:	fff7c793          	not	a5,a5
    3f40:	01179713          	slli	a4,a5,0x11
    3f44:	06070063          	beqz	a4,3fa4 <ecmp+0xa4>
    3f48:	00810593          	addi	a1,sp,8
    3f4c:	f01ff0ef          	jal	ra,3e4c <emovi>
    3f50:	02410593          	addi	a1,sp,36
    3f54:	00040513          	mv	a0,s0
    3f58:	ef5ff0ef          	jal	ra,3e4c <emovi>
    3f5c:	00815583          	lhu	a1,8(sp)
    3f60:	02415503          	lhu	a0,36(sp)
    3f64:	06b50c63          	beq	a0,a1,3fdc <ecmp+0xdc>
    3f68:	00a10793          	addi	a5,sp,10
    3f6c:	02610713          	addi	a4,sp,38
    3f70:	02010613          	addi	a2,sp,32
    3f74:	0007d683          	lhu	a3,0(a5)
    3f78:	00278793          	addi	a5,a5,2
    3f7c:	0a069863          	bnez	a3,402c <ecmp+0x12c>
    3f80:	00075683          	lhu	a3,0(a4)
    3f84:	00270713          	addi	a4,a4,2
    3f88:	0a069263          	bnez	a3,402c <ecmp+0x12c>
    3f8c:	fef614e3          	bne	a2,a5,3f74 <ecmp+0x74>
    3f90:	00000513          	li	a0,0
    3f94:	04c12083          	lw	ra,76(sp)
    3f98:	04812403          	lw	s0,72(sp)
    3f9c:	05010113          	addi	sp,sp,80
    3fa0:	00008067          	ret
    3fa4:	00040793          	mv	a5,s0
    3fa8:	0007d703          	lhu	a4,0(a5)
    3fac:	01240693          	addi	a3,s0,18
    3fb0:	00278793          	addi	a5,a5,2
    3fb4:	00071a63          	bnez	a4,3fc8 <ecmp+0xc8>
    3fb8:	f8d788e3          	beq	a5,a3,3f48 <ecmp+0x48>
    3fbc:	0007d703          	lhu	a4,0(a5)
    3fc0:	00278793          	addi	a5,a5,2
    3fc4:	fe070ae3          	beqz	a4,3fb8 <ecmp+0xb8>
    3fc8:	04c12083          	lw	ra,76(sp)
    3fcc:	04812403          	lw	s0,72(sp)
    3fd0:	ffe00513          	li	a0,-2
    3fd4:	05010113          	addi	sp,sp,80
    3fd8:	00008067          	ret
    3fdc:	00815603          	lhu	a2,8(sp)
    3fe0:	02415683          	lhu	a3,36(sp)
    3fe4:	00a03533          	snez	a0,a0
    3fe8:	02410713          	addi	a4,sp,36
    3fec:	00810793          	addi	a5,sp,8
    3ff0:	40a00533          	neg	a0,a0
    3ff4:	00156513          	ori	a0,a0,1
    3ff8:	02010593          	addi	a1,sp,32
    3ffc:	00278793          	addi	a5,a5,2
    4000:	00270713          	addi	a4,a4,2
    4004:	00d61e63          	bne	a2,a3,4020 <ecmp+0x120>
    4008:	f8b784e3          	beq	a5,a1,3f90 <ecmp+0x90>
    400c:	0007d603          	lhu	a2,0(a5)
    4010:	00075683          	lhu	a3,0(a4)
    4014:	00278793          	addi	a5,a5,2
    4018:	00270713          	addi	a4,a4,2
    401c:	fed606e3          	beq	a2,a3,4008 <ecmp+0x108>
    4020:	f6c6eae3          	bltu	a3,a2,3f94 <ecmp+0x94>
    4024:	40a00533          	neg	a0,a0
    4028:	f6dff06f          	j	3f94 <ecmp+0x94>
    402c:	00059c63          	bnez	a1,4044 <ecmp+0x144>
    4030:	04c12083          	lw	ra,76(sp)
    4034:	04812403          	lw	s0,72(sp)
    4038:	00100513          	li	a0,1
    403c:	05010113          	addi	sp,sp,80
    4040:	00008067          	ret
    4044:	fff00513          	li	a0,-1
    4048:	f4dff06f          	j	3f94 <ecmp+0x94>

0000404c <emdnorm>:
    404c:	fe010113          	addi	sp,sp,-32
    4050:	00812c23          	sw	s0,24(sp)
    4054:	00912a23          	sw	s1,20(sp)
    4058:	01212823          	sw	s2,16(sp)
    405c:	01312623          	sw	s3,12(sp)
    4060:	01412423          	sw	s4,8(sp)
    4064:	01512223          	sw	s5,4(sp)
    4068:	00068913          	mv	s2,a3
    406c:	00078413          	mv	s0,a5
    4070:	00112e23          	sw	ra,28(sp)
    4074:	00050493          	mv	s1,a0
    4078:	00058993          	mv	s3,a1
    407c:	00060a13          	mv	s4,a2
    4080:	00070a93          	mv	s5,a4
    4084:	a99ff0ef          	jal	ra,3b1c <enormlz>
    4088:	09000793          	li	a5,144
    408c:	40a90933          	sub	s2,s2,a0
    4090:	16a7da63          	bge	a5,a0,4204 <emdnorm+0x1b8>
    4094:	000087b7          	lui	a5,0x8
    4098:	ffe78793          	addi	a5,a5,-2 # 7ffe <_vfiprintf_r+0x17e>
    409c:	2b27da63          	bge	a5,s2,4350 <emdnorm+0x304>
    40a0:	200a8c63          	beqz	s5,42b8 <emdnorm+0x26c>
    40a4:	00442a83          	lw	s5,4(s0)
    40a8:	00042783          	lw	a5,0(s0)
    40ac:	26fa8a63          	beq	s5,a5,4320 <emdnorm+0x2d4>
    40b0:	01a40713          	addi	a4,s0,26
    40b4:	03440793          	addi	a5,s0,52
    40b8:	00270713          	addi	a4,a4,2
    40bc:	fe071f23          	sh	zero,-2(a4)
    40c0:	fee79ce3          	bne	a5,a4,40b8 <emdnorm+0x6c>
    40c4:	03800793          	li	a5,56
    40c8:	36fa8863          	beq	s5,a5,4438 <emdnorm+0x3ec>
    40cc:	1957dc63          	bge	a5,s5,4264 <emdnorm+0x218>
    40d0:	04000793          	li	a5,64
    40d4:	28fa8a63          	beq	s5,a5,4368 <emdnorm+0x31c>
    40d8:	07100793          	li	a5,113
    40dc:	38fa9c63          	bne	s5,a5,4474 <emdnorm+0x428>
    40e0:	400087b7          	lui	a5,0x40008
    40e4:	00a00693          	li	a3,10
    40e8:	ffff8737          	lui	a4,0xffff8
    40ec:	fff78793          	addi	a5,a5,-1 # 40007fff <__crt0_copy_data_src_begin+0x3fff827f>
    40f0:	00d42423          	sw	a3,8(s0)
    40f4:	00f42a23          	sw	a5,20(s0)
    40f8:	00e41c23          	sh	a4,24(s0)
    40fc:	00d42623          	sw	a3,12(s0)
    4100:	02e41723          	sh	a4,46(s0)
    4104:	01542023          	sw	s5,0(s0)
    4108:	21205263          	blez	s2,430c <emdnorm+0x2c0>
    410c:	0144d683          	lhu	a3,20(s1)
    4110:	01448613          	addi	a2,s1,20
    4114:	00b00793          	li	a5,11
    4118:	01169693          	slli	a3,a3,0x11
    411c:	0116d693          	srli	a3,a3,0x11
    4120:	00179793          	slli	a5,a5,0x1
    4124:	00f487b3          	add	a5,s1,a5
    4128:	01a48593          	addi	a1,s1,26
    412c:	0007d703          	lhu	a4,0(a5)
    4130:	00070463          	beqz	a4,4138 <emdnorm+0xec>
    4134:	0016e693          	ori	a3,a3,1
    4138:	00079023          	sh	zero,0(a5)
    413c:	00278793          	addi	a5,a5,2
    4140:	feb796e3          	bne	a5,a1,412c <emdnorm+0xe0>
    4144:	00065703          	lhu	a4,0(a2)
    4148:	01445583          	lhu	a1,20(s0)
    414c:	fff5c593          	not	a1,a1
    4150:	00b77733          	and	a4,a4,a1
    4154:	00e61023          	sh	a4,0(a2)
    4158:	01645783          	lhu	a5,22(s0)
    415c:	00d7f733          	and	a4,a5,a3
    4160:	06070063          	beqz	a4,41c0 <emdnorm+0x174>
    4164:	02d79263          	bne	a5,a3,4188 <emdnorm+0x13c>
    4168:	2c099463          	bnez	s3,4430 <emdnorm+0x3e4>
    416c:	00c42783          	lw	a5,12(s0)
    4170:	01845703          	lhu	a4,24(s0)
    4174:	00179793          	slli	a5,a5,0x1
    4178:	00f487b3          	add	a5,s1,a5
    417c:	0007d783          	lhu	a5,0(a5)
    4180:	00e7f7b3          	and	a5,a5,a4
    4184:	02078e63          	beqz	a5,41c0 <emdnorm+0x174>
    4188:	03240793          	addi	a5,s0,50
    418c:	01848613          	addi	a2,s1,24
    4190:	00248593          	addi	a1,s1,2
    4194:	00000513          	li	a0,0
    4198:	0007d703          	lhu	a4,0(a5)
    419c:	00065683          	lhu	a3,0(a2)
    41a0:	ffe60613          	addi	a2,a2,-2
    41a4:	ffe78793          	addi	a5,a5,-2
    41a8:	00d70733          	add	a4,a4,a3
    41ac:	00a70733          	add	a4,a4,a0
    41b0:	01075513          	srli	a0,a4,0x10
    41b4:	00e61123          	sh	a4,2(a2)
    41b8:	00157513          	andi	a0,a0,1
    41bc:	fcc59ee3          	bne	a1,a2,4198 <emdnorm+0x14c>
    41c0:	23205863          	blez	s2,43f0 <emdnorm+0x3a4>
    41c4:	0044d783          	lhu	a5,4(s1)
    41c8:	20079463          	bnez	a5,43d0 <emdnorm+0x384>
    41cc:	000087b7          	lui	a5,0x8
    41d0:	00049c23          	sh	zero,24(s1)
    41d4:	ffe78793          	addi	a5,a5,-2 # 7ffe <_vfiprintf_r+0x17e>
    41d8:	0f27c263          	blt	a5,s2,42bc <emdnorm+0x270>
    41dc:	01249123          	sh	s2,2(s1)
    41e0:	01c12083          	lw	ra,28(sp)
    41e4:	01812403          	lw	s0,24(sp)
    41e8:	01412483          	lw	s1,20(sp)
    41ec:	01012903          	lw	s2,16(sp)
    41f0:	00c12983          	lw	s3,12(sp)
    41f4:	00812a03          	lw	s4,8(sp)
    41f8:	00412a83          	lw	s5,4(sp)
    41fc:	02010113          	addi	sp,sp,32
    4200:	00008067          	ret
    4204:	04094063          	bltz	s2,4244 <emdnorm+0x1f8>
    4208:	fc0a82e3          	beqz	s5,41cc <emdnorm+0x180>
    420c:	00442a83          	lw	s5,4(s0)
    4210:	00042783          	lw	a5,0(s0)
    4214:	e8fa9ee3          	bne	s5,a5,40b0 <emdnorm+0x64>
    4218:	2d204063          	bgtz	s2,44d8 <emdnorm+0x48c>
    421c:	09000713          	li	a4,144
    4220:	2ce79063          	bne	a5,a4,44e0 <emdnorm+0x494>
    4224:	00842603          	lw	a2,8(s0)
    4228:	01445583          	lhu	a1,20(s0)
    422c:	09000a93          	li	s5,144
    4230:	00161613          	slli	a2,a2,0x1
    4234:	00c48633          	add	a2,s1,a2
    4238:	00065703          	lhu	a4,0(a2)
    423c:	00b776b3          	and	a3,a4,a1
    4240:	f0dff06f          	j	414c <emdnorm+0x100>
    4244:	f7000793          	li	a5,-144
    4248:	16f95063          	bge	s2,a5,43a8 <emdnorm+0x35c>
    424c:	00248793          	addi	a5,s1,2
    4250:	01a48493          	addi	s1,s1,26
    4254:	00278793          	addi	a5,a5,2
    4258:	fe079f23          	sh	zero,-2(a5)
    425c:	fef49ce3          	bne	s1,a5,4254 <emdnorm+0x208>
    4260:	f81ff06f          	j	41e0 <emdnorm+0x194>
    4264:	01800793          	li	a5,24
    4268:	06fa8c63          	beq	s5,a5,42e0 <emdnorm+0x294>
    426c:	03500793          	li	a5,53
    4270:	20fa9263          	bne	s5,a5,4474 <emdnorm+0x428>
    4274:	000017b7          	lui	a5,0x1
    4278:	04000737          	lui	a4,0x4000
    427c:	00600693          	li	a3,6
    4280:	80078793          	addi	a5,a5,-2048 # 800 <neorv32_rte_setup+0x34>
    4284:	7ff70713          	addi	a4,a4,2047 # 40007ff <__crt0_copy_data_src_begin+0x3ff0a7f>
    4288:	00d42423          	sw	a3,8(s0)
    428c:	00e42a23          	sw	a4,20(s0)
    4290:	00f41c23          	sh	a5,24(s0)
    4294:	00d42623          	sw	a3,12(s0)
    4298:	02f41323          	sh	a5,38(s0)
    429c:	01542023          	sw	s5,0(s0)
    42a0:	07205663          	blez	s2,430c <emdnorm+0x2c0>
    42a4:	00c4d683          	lhu	a3,12(s1)
    42a8:	00c48613          	addi	a2,s1,12
    42ac:	00700793          	li	a5,7
    42b0:	7ff6f693          	andi	a3,a3,2047
    42b4:	e6dff06f          	j	4120 <emdnorm+0xd4>
    42b8:	00049c23          	sh	zero,24(s1)
    42bc:	ffff87b7          	lui	a5,0xffff8
    42c0:	fff7c793          	not	a5,a5
    42c4:	00f49123          	sh	a5,2(s1)
    42c8:	00448793          	addi	a5,s1,4
    42cc:	01848493          	addi	s1,s1,24
    42d0:	00079023          	sh	zero,0(a5) # ffff8000 <__ctr0_io_space_begin+0xffff8200>
    42d4:	00278793          	addi	a5,a5,2
    42d8:	fef49ce3          	bne	s1,a5,42d0 <emdnorm+0x284>
    42dc:	f05ff06f          	j	41e0 <emdnorm+0x194>
    42e0:	008007b7          	lui	a5,0x800
    42e4:	00400693          	li	a3,4
    42e8:	10000713          	li	a4,256
    42ec:	0ff78793          	addi	a5,a5,255 # 8000ff <__crt0_copy_data_src_begin+0x7f037f>
    42f0:	00d42423          	sw	a3,8(s0)
    42f4:	00f42a23          	sw	a5,20(s0)
    42f8:	00e41c23          	sh	a4,24(s0)
    42fc:	00d42623          	sw	a3,12(s0)
    4300:	02e41123          	sh	a4,34(s0)
    4304:	01542023          	sw	s5,0(s0)
    4308:	1b204a63          	bgtz	s2,44bc <emdnorm+0x470>
    430c:	0184d783          	lhu	a5,24(s1)
    4310:	00048513          	mv	a0,s1
    4314:	0017f793          	andi	a5,a5,1
    4318:	00f9e9b3          	or	s3,s3,a5
    431c:	dccff0ef          	jal	ra,38e8 <eshdn1>
    4320:	00842783          	lw	a5,8(s0)
    4324:	01445583          	lhu	a1,20(s0)
    4328:	08f00513          	li	a0,143
    432c:	00179613          	slli	a2,a5,0x1
    4330:	00c48633          	add	a2,s1,a2
    4334:	00065703          	lhu	a4,0(a2)
    4338:	00b776b3          	and	a3,a4,a1
    433c:	e15548e3          	blt	a0,s5,414c <emdnorm+0x100>
    4340:	00178793          	addi	a5,a5,1
    4344:	00c00513          	li	a0,12
    4348:	dcf55ce3          	bge	a0,a5,4120 <emdnorm+0xd4>
    434c:	e01ff06f          	j	414c <emdnorm+0x100>
    4350:	00248793          	addi	a5,s1,2
    4354:	01a48493          	addi	s1,s1,26
    4358:	00278793          	addi	a5,a5,2
    435c:	fe079f23          	sh	zero,-2(a5)
    4360:	fe979ce3          	bne	a5,s1,4358 <emdnorm+0x30c>
    4364:	e7dff06f          	j	41e0 <emdnorm+0x194>
    4368:	00700793          	li	a5,7
    436c:	00f42423          	sw	a5,8(s0)
    4370:	800107b7          	lui	a5,0x80010
    4374:	fff78793          	addi	a5,a5,-1 # 8000ffff <__ctr0_io_space_begin+0x800101ff>
    4378:	00100713          	li	a4,1
    437c:	00f42a23          	sw	a5,20(s0)
    4380:	00600793          	li	a5,6
    4384:	00e41c23          	sh	a4,24(s0)
    4388:	00f42623          	sw	a5,12(s0)
    438c:	02e41323          	sh	a4,38(s0)
    4390:	01542023          	sw	s5,0(s0)
    4394:	f7205ce3          	blez	s2,430c <emdnorm+0x2c0>
    4398:	00e4d683          	lhu	a3,14(s1)
    439c:	00e48613          	addi	a2,s1,14
    43a0:	00800793          	li	a5,8
    43a4:	d7dff06f          	j	4120 <emdnorm+0xd4>
    43a8:	00090593          	mv	a1,s2
    43ac:	00048513          	mv	a0,s1
    43b0:	8e1ff0ef          	jal	ra,3c90 <eshift.part.0>
    43b4:	0e050a63          	beqz	a0,44a8 <emdnorm+0x45c>
    43b8:	100a8a63          	beqz	s5,44cc <emdnorm+0x480>
    43bc:	00442a83          	lw	s5,4(s0)
    43c0:	00042783          	lw	a5,0(s0)
    43c4:	00100993          	li	s3,1
    43c8:	cefa94e3          	bne	s5,a5,40b0 <emdnorm+0x64>
    43cc:	e51ff06f          	j	421c <emdnorm+0x1d0>
    43d0:	00048513          	mv	a0,s1
    43d4:	d14ff0ef          	jal	ra,38e8 <eshdn1>
    43d8:	000087b7          	lui	a5,0x8
    43dc:	00190913          	addi	s2,s2,1
    43e0:	00049c23          	sh	zero,24(s1)
    43e4:	ffe78793          	addi	a5,a5,-2 # 7ffe <_vfiprintf_r+0x17e>
    43e8:	ed27cae3          	blt	a5,s2,42bc <emdnorm+0x270>
    43ec:	df1ff06f          	j	41dc <emdnorm+0x190>
    43f0:	09000793          	li	a5,144
    43f4:	02fa8263          	beq	s5,a5,4418 <emdnorm+0x3cc>
    43f8:	00048513          	mv	a0,s1
    43fc:	d40ff0ef          	jal	ra,393c <eshup1>
    4400:	0044d783          	lhu	a5,4(s1)
    4404:	00079e63          	bnez	a5,4420 <emdnorm+0x3d4>
    4408:	00049c23          	sh	zero,24(s1)
    440c:	dc0958e3          	bgez	s2,41dc <emdnorm+0x190>
    4410:	00049123          	sh	zero,2(s1)
    4414:	dcdff06f          	j	41e0 <emdnorm+0x194>
    4418:	0044d783          	lhu	a5,4(s1)
    441c:	fe0786e3          	beqz	a5,4408 <emdnorm+0x3bc>
    4420:	00048513          	mv	a0,s1
    4424:	cc4ff0ef          	jal	ra,38e8 <eshdn1>
    4428:	00190913          	addi	s2,s2,1
    442c:	fddff06f          	j	4408 <emdnorm+0x3bc>
    4430:	d40a0ce3          	beqz	s4,4188 <emdnorm+0x13c>
    4434:	d8dff06f          	j	41c0 <emdnorm+0x174>
    4438:	008007b7          	lui	a5,0x800
    443c:	00600693          	li	a3,6
    4440:	10000713          	li	a4,256
    4444:	0ff78793          	addi	a5,a5,255 # 8000ff <__crt0_copy_data_src_begin+0x7f037f>
    4448:	00d42423          	sw	a3,8(s0)
    444c:	00f42a23          	sw	a5,20(s0)
    4450:	00e41c23          	sh	a4,24(s0)
    4454:	00d42623          	sw	a3,12(s0)
    4458:	02e41323          	sh	a4,38(s0)
    445c:	01542023          	sw	s5,0(s0)
    4460:	eb2056e3          	blez	s2,430c <emdnorm+0x2c0>
    4464:	00c4c683          	lbu	a3,12(s1)
    4468:	00c48613          	addi	a2,s1,12
    446c:	00700793          	li	a5,7
    4470:	cb1ff06f          	j	4120 <emdnorm+0xd4>
    4474:	00c00793          	li	a5,12
    4478:	00f42423          	sw	a5,8(s0)
    447c:	800107b7          	lui	a5,0x80010
    4480:	fff78793          	addi	a5,a5,-1 # 8000ffff <__ctr0_io_space_begin+0x800101ff>
    4484:	00100713          	li	a4,1
    4488:	00f42a23          	sw	a5,20(s0)
    448c:	00b00793          	li	a5,11
    4490:	00f42623          	sw	a5,12(s0)
    4494:	00e41c23          	sh	a4,24(s0)
    4498:	02e41823          	sh	a4,48(s0)
    449c:	01542023          	sw	s5,0(s0)
    44a0:	000a8793          	mv	a5,s5
    44a4:	d75ff06f          	j	4218 <emdnorm+0x1cc>
    44a8:	020a8263          	beqz	s5,44cc <emdnorm+0x480>
    44ac:	00442a83          	lw	s5,4(s0)
    44b0:	00042783          	lw	a5,0(s0)
    44b4:	befa9ee3          	bne	s5,a5,40b0 <emdnorm+0x64>
    44b8:	d65ff06f          	j	421c <emdnorm+0x1d0>
    44bc:	0084c683          	lbu	a3,8(s1)
    44c0:	00848613          	addi	a2,s1,8
    44c4:	00500793          	li	a5,5
    44c8:	c59ff06f          	j	4120 <emdnorm+0xd4>
    44cc:	00049c23          	sh	zero,24(s1)
    44d0:	00049123          	sh	zero,2(s1)
    44d4:	d0dff06f          	j	41e0 <emdnorm+0x194>
    44d8:	00078a93          	mv	s5,a5
    44dc:	e45ff06f          	j	4320 <emdnorm+0x2d4>
    44e0:	00078a93          	mv	s5,a5
    44e4:	e29ff06f          	j	430c <emdnorm+0x2c0>

000044e8 <eiremain>:
    44e8:	fd010113          	addi	sp,sp,-48
    44ec:	03212023          	sw	s2,32(sp)
    44f0:	01312e23          	sw	s3,28(sp)
    44f4:	00058913          	mv	s2,a1
    44f8:	00255983          	lhu	s3,2(a0)
    44fc:	02112623          	sw	ra,44(sp)
    4500:	02812423          	sw	s0,40(sp)
    4504:	02912223          	sw	s1,36(sp)
    4508:	01412c23          	sw	s4,24(sp)
    450c:	00060493          	mv	s1,a2
    4510:	01712623          	sw	s7,12(sp)
    4514:	01512a23          	sw	s5,20(sp)
    4518:	01612823          	sw	s6,16(sp)
    451c:	01812423          	sw	s8,8(sp)
    4520:	01912223          	sw	s9,4(sp)
    4524:	01a12023          	sw	s10,0(sp)
    4528:	00050b93          	mv	s7,a0
    452c:	df0ff0ef          	jal	ra,3b1c <enormlz>
    4530:	00295403          	lhu	s0,2(s2)
    4534:	00050793          	mv	a5,a0
    4538:	00090513          	mv	a0,s2
    453c:	40f989b3          	sub	s3,s3,a5
    4540:	03448a13          	addi	s4,s1,52
    4544:	dd8ff0ef          	jal	ra,3b1c <enormlz>
    4548:	40a40433          	sub	s0,s0,a0
    454c:	04e48713          	addi	a4,s1,78
    4550:	000a0793          	mv	a5,s4
    4554:	00278793          	addi	a5,a5,2
    4558:	fe079f23          	sh	zero,-2(a5)
    455c:	fee79ce3          	bne	a5,a4,4554 <eiremain+0x6c>
    4560:	09344863          	blt	s0,s3,45f0 <eiremain+0x108>
    4564:	004b8b13          	addi	s6,s7,4
    4568:	00490a93          	addi	s5,s2,4
    456c:	01ab8c13          	addi	s8,s7,26
    4570:	00290d13          	addi	s10,s2,2
    4574:	000a8713          	mv	a4,s5
    4578:	000b0793          	mv	a5,s6
    457c:	0007d603          	lhu	a2,0(a5)
    4580:	00075683          	lhu	a3,0(a4)
    4584:	00278793          	addi	a5,a5,2
    4588:	00270713          	addi	a4,a4,2
    458c:	0ad61a63          	bne	a2,a3,4640 <eiremain+0x158>
    4590:	fefc16e3          	bne	s8,a5,457c <eiremain+0x94>
    4594:	018b8613          	addi	a2,s7,24
    4598:	01890713          	addi	a4,s2,24
    459c:	00000693          	li	a3,0
    45a0:	00075783          	lhu	a5,0(a4)
    45a4:	00065583          	lhu	a1,0(a2)
    45a8:	ffe70713          	addi	a4,a4,-2
    45ac:	ffe60613          	addi	a2,a2,-2
    45b0:	40b787b3          	sub	a5,a5,a1
    45b4:	40d787b3          	sub	a5,a5,a3
    45b8:	0107d693          	srli	a3,a5,0x10
    45bc:	00f71123          	sh	a5,2(a4)
    45c0:	0016f693          	andi	a3,a3,1
    45c4:	fda71ee3          	bne	a4,s10,45a0 <eiremain+0xb8>
    45c8:	00100c93          	li	s9,1
    45cc:	000a0513          	mv	a0,s4
    45d0:	b6cff0ef          	jal	ra,393c <eshup1>
    45d4:	04c4d783          	lhu	a5,76(s1)
    45d8:	fff40413          	addi	s0,s0,-1
    45dc:	00090513          	mv	a0,s2
    45e0:	00fce7b3          	or	a5,s9,a5
    45e4:	04f49623          	sh	a5,76(s1)
    45e8:	b54ff0ef          	jal	ra,393c <eshup1>
    45ec:	f93454e3          	bge	s0,s3,4574 <eiremain+0x8c>
    45f0:	00040693          	mv	a3,s0
    45f4:	02812403          	lw	s0,40(sp)
    45f8:	02c12083          	lw	ra,44(sp)
    45fc:	01c12983          	lw	s3,28(sp)
    4600:	01812a03          	lw	s4,24(sp)
    4604:	01412a83          	lw	s5,20(sp)
    4608:	01012b03          	lw	s6,16(sp)
    460c:	00c12b83          	lw	s7,12(sp)
    4610:	00812c03          	lw	s8,8(sp)
    4614:	00412c83          	lw	s9,4(sp)
    4618:	00012d03          	lw	s10,0(sp)
    461c:	00048793          	mv	a5,s1
    4620:	00090513          	mv	a0,s2
    4624:	02412483          	lw	s1,36(sp)
    4628:	02012903          	lw	s2,32(sp)
    462c:	00000713          	li	a4,0
    4630:	00000613          	li	a2,0
    4634:	00000593          	li	a1,0
    4638:	03010113          	addi	sp,sp,48
    463c:	a11ff06f          	j	404c <emdnorm>
    4640:	00000c93          	li	s9,0
    4644:	f8c6e4e3          	bltu	a3,a2,45cc <eiremain+0xe4>
    4648:	f4dff06f          	j	4594 <eiremain+0xac>

0000464c <e113toe.isra.0>:
    464c:	fd010113          	addi	sp,sp,-48
    4650:	02812423          	sw	s0,40(sp)
    4654:	02112623          	sw	ra,44(sp)
    4658:	00058413          	mv	s0,a1
    465c:	00410793          	addi	a5,sp,4
    4660:	01e10713          	addi	a4,sp,30
    4664:	00278793          	addi	a5,a5,2
    4668:	fe079f23          	sh	zero,-2(a5)
    466c:	fee79ce3          	bne	a5,a4,4664 <e113toe.isra.0+0x18>
    4670:	00e55603          	lhu	a2,14(a0)
    4674:	000087b7          	lui	a5,0x8
    4678:	fff78793          	addi	a5,a5,-1 # 7fff <_vfiprintf_r+0x17f>
    467c:	00f65713          	srli	a4,a2,0xf
    4680:	40e00733          	neg	a4,a4
    4684:	00e11223          	sh	a4,4(sp)
    4688:	00f67633          	and	a2,a2,a5
    468c:	06f60063          	beq	a2,a5,46ec <e113toe.isra.0+0xa0>
    4690:	00e50793          	addi	a5,a0,14
    4694:	00c11323          	sh	a2,6(sp)
    4698:	00a10713          	addi	a4,sp,10
    469c:	ffe7d683          	lhu	a3,-2(a5)
    46a0:	ffe78793          	addi	a5,a5,-2
    46a4:	00270713          	addi	a4,a4,2
    46a8:	fed71f23          	sh	a3,-2(a4)
    46ac:	fef518e3          	bne	a0,a5,469c <e113toe.isra.0+0x50>
    46b0:	02061263          	bnez	a2,46d4 <e113toe.isra.0+0x88>
    46b4:	00011423          	sh	zero,8(sp)
    46b8:	00040593          	mv	a1,s0
    46bc:	00410513          	addi	a0,sp,4
    46c0:	ba0ff0ef          	jal	ra,3a60 <emovo.constprop.0>
    46c4:	02c12083          	lw	ra,44(sp)
    46c8:	02812403          	lw	s0,40(sp)
    46cc:	03010113          	addi	sp,sp,48
    46d0:	00008067          	ret
    46d4:	00100793          	li	a5,1
    46d8:	fff00593          	li	a1,-1
    46dc:	00410513          	addi	a0,sp,4
    46e0:	00f11423          	sh	a5,8(sp)
    46e4:	dacff0ef          	jal	ra,3c90 <eshift.part.0>
    46e8:	fd1ff06f          	j	46b8 <e113toe.isra.0+0x6c>
    46ec:	00050793          	mv	a5,a0
    46f0:	00e50693          	addi	a3,a0,14
    46f4:	0007d703          	lhu	a4,0(a5)
    46f8:	00278793          	addi	a5,a5,2
    46fc:	06071c63          	bnez	a4,4774 <e113toe.isra.0+0x128>
    4700:	fed79ae3          	bne	a5,a3,46f4 <e113toe.isra.0+0xa8>
    4704:	01440713          	addi	a4,s0,20
    4708:	00040793          	mv	a5,s0
    470c:	00278793          	addi	a5,a5,2
    4710:	fe079f23          	sh	zero,-2(a5)
    4714:	fee79ce3          	bne	a5,a4,470c <e113toe.isra.0+0xc0>
    4718:	01240713          	addi	a4,s0,18
    471c:	00040793          	mv	a5,s0
    4720:	00278793          	addi	a5,a5,2
    4724:	fe079f23          	sh	zero,-2(a5)
    4728:	fee79ce3          	bne	a5,a4,4720 <e113toe.isra.0+0xd4>
    472c:	01245783          	lhu	a5,18(s0)
    4730:	000086b7          	lui	a3,0x8
    4734:	fff68693          	addi	a3,a3,-1 # 7fff <_vfiprintf_r+0x17f>
    4738:	00d7e7b3          	or	a5,a5,a3
    473c:	01079793          	slli	a5,a5,0x10
    4740:	0107d793          	srli	a5,a5,0x10
    4744:	00f41923          	sh	a5,18(s0)
    4748:	00e51683          	lh	a3,14(a0)
    474c:	f606dce3          	bgez	a3,46c4 <e113toe.isra.0+0x78>
    4750:	00040693          	mv	a3,s0
    4754:	0006d603          	lhu	a2,0(a3)
    4758:	00268693          	addi	a3,a3,2
    475c:	f60614e3          	bnez	a2,46c4 <e113toe.isra.0+0x78>
    4760:	fee69ae3          	bne	a3,a4,4754 <e113toe.isra.0+0x108>
    4764:	ffff8737          	lui	a4,0xffff8
    4768:	00e7c7b3          	xor	a5,a5,a4
    476c:	00f41923          	sh	a5,18(s0)
    4770:	f55ff06f          	j	46c4 <e113toe.isra.0+0x78>
    4774:	01040713          	addi	a4,s0,16
    4778:	00040793          	mv	a5,s0
    477c:	00278793          	addi	a5,a5,2
    4780:	fe079f23          	sh	zero,-2(a5)
    4784:	fee79ce3          	bne	a5,a4,477c <e113toe.isra.0+0x130>
    4788:	ffffc7b7          	lui	a5,0xffffc
    478c:	00f41823          	sh	a5,16(s0)
    4790:	ffff87b7          	lui	a5,0xffff8
    4794:	fff7c793          	not	a5,a5
    4798:	00f41923          	sh	a5,18(s0)
    479c:	f29ff06f          	j	46c4 <e113toe.isra.0+0x78>

000047a0 <ediv>:
    47a0:	01255783          	lhu	a5,18(a0)
    47a4:	f5010113          	addi	sp,sp,-176
    47a8:	0a812423          	sw	s0,168(sp)
    47ac:	fff7c793          	not	a5,a5
    47b0:	0a912223          	sw	s1,164(sp)
    47b4:	0b212023          	sw	s2,160(sp)
    47b8:	09312e23          	sw	s3,156(sp)
    47bc:	0a112623          	sw	ra,172(sp)
    47c0:	09412c23          	sw	s4,152(sp)
    47c4:	09512a23          	sw	s5,148(sp)
    47c8:	09612823          	sw	s6,144(sp)
    47cc:	09712623          	sw	s7,140(sp)
    47d0:	09812423          	sw	s8,136(sp)
    47d4:	09912223          	sw	s9,132(sp)
    47d8:	09a12023          	sw	s10,128(sp)
    47dc:	07b12e23          	sw	s11,124(sp)
    47e0:	01179713          	slli	a4,a5,0x11
    47e4:	00050493          	mv	s1,a0
    47e8:	00058993          	mv	s3,a1
    47ec:	00060413          	mv	s0,a2
    47f0:	00068913          	mv	s2,a3
    47f4:	00071e63          	bnez	a4,4810 <ediv+0x70>
    47f8:	01250693          	addi	a3,a0,18
    47fc:	00050793          	mv	a5,a0
    4800:	0007d703          	lhu	a4,0(a5) # ffff8000 <__ctr0_io_space_begin+0xffff8200>
    4804:	00278793          	addi	a5,a5,2
    4808:	0e071e63          	bnez	a4,4904 <ediv+0x164>
    480c:	fed79ae3          	bne	a5,a3,4800 <ediv+0x60>
    4810:	0129d783          	lhu	a5,18(s3)
    4814:	fff7c793          	not	a5,a5
    4818:	01179713          	slli	a4,a5,0x11
    481c:	00071e63          	bnez	a4,4838 <ediv+0x98>
    4820:	01298693          	addi	a3,s3,18
    4824:	00098793          	mv	a5,s3
    4828:	0007d703          	lhu	a4,0(a5)
    482c:	00278793          	addi	a5,a5,2
    4830:	0e071863          	bnez	a4,4920 <ediv+0x180>
    4834:	fed79ae3          	bne	a5,a3,4828 <ediv+0x88>
    4838:	00010a37          	lui	s4,0x10
    483c:	98ca0593          	addi	a1,s4,-1652 # f98c <ezero>
    4840:	00048513          	mv	a0,s1
    4844:	ebcff0ef          	jal	ra,3f00 <ecmp>
    4848:	18050a63          	beqz	a0,49dc <ediv+0x23c>
    484c:	0124d603          	lhu	a2,18(s1)
    4850:	000087b7          	lui	a5,0x8
    4854:	fff78793          	addi	a5,a5,-1 # 7fff <_vfiprintf_r+0x17f>
    4858:	00f67533          	and	a0,a2,a5
    485c:	0ef51063          	bne	a0,a5,493c <ediv+0x19c>
    4860:	01248693          	addi	a3,s1,18
    4864:	00048793          	mv	a5,s1
    4868:	0007d703          	lhu	a4,0(a5)
    486c:	00278793          	addi	a5,a5,2
    4870:	0c071663          	bnez	a4,493c <ediv+0x19c>
    4874:	fed79ae3          	bne	a5,a3,4868 <ediv+0xc8>
    4878:	0129d703          	lhu	a4,18(s3)
    487c:	fff74793          	not	a5,a4
    4880:	01179693          	slli	a3,a5,0x11
    4884:	14069263          	bnez	a3,49c8 <ediv+0x228>
    4888:	01298693          	addi	a3,s3,18
    488c:	00098793          	mv	a5,s3
    4890:	0007d583          	lhu	a1,0(a5)
    4894:	00278793          	addi	a5,a5,2
    4898:	48059a63          	bnez	a1,4d2c <ediv+0x58c>
    489c:	fed79ae3          	bne	a5,a3,4890 <ediv+0xf0>
    48a0:	01040713          	addi	a4,s0,16
    48a4:	00040793          	mv	a5,s0
    48a8:	00278793          	addi	a5,a5,2
    48ac:	fe079f23          	sh	zero,-2(a5)
    48b0:	fee79ce3          	bne	a5,a4,48a8 <ediv+0x108>
    48b4:	ffffc7b7          	lui	a5,0xffffc
    48b8:	00f41823          	sh	a5,16(s0)
    48bc:	ffff87b7          	lui	a5,0xffff8
    48c0:	fff7c793          	not	a5,a5
    48c4:	00f41923          	sh	a5,18(s0)
    48c8:	0ac12083          	lw	ra,172(sp)
    48cc:	0a812403          	lw	s0,168(sp)
    48d0:	0a412483          	lw	s1,164(sp)
    48d4:	0a012903          	lw	s2,160(sp)
    48d8:	09c12983          	lw	s3,156(sp)
    48dc:	09812a03          	lw	s4,152(sp)
    48e0:	09412a83          	lw	s5,148(sp)
    48e4:	09012b03          	lw	s6,144(sp)
    48e8:	08c12b83          	lw	s7,140(sp)
    48ec:	08812c03          	lw	s8,136(sp)
    48f0:	08412c83          	lw	s9,132(sp)
    48f4:	08012d03          	lw	s10,128(sp)
    48f8:	07c12d83          	lw	s11,124(sp)
    48fc:	0b010113          	addi	sp,sp,176
    4900:	00008067          	ret
    4904:	01448713          	addi	a4,s1,20
    4908:	0004d783          	lhu	a5,0(s1)
    490c:	00248493          	addi	s1,s1,2
    4910:	00240413          	addi	s0,s0,2
    4914:	fef41f23          	sh	a5,-2(s0)
    4918:	fee498e3          	bne	s1,a4,4908 <ediv+0x168>
    491c:	fadff06f          	j	48c8 <ediv+0x128>
    4920:	01440713          	addi	a4,s0,20
    4924:	0009d783          	lhu	a5,0(s3)
    4928:	00240413          	addi	s0,s0,2
    492c:	00298993          	addi	s3,s3,2
    4930:	fef41f23          	sh	a5,-2(s0)
    4934:	fee418e3          	bne	s0,a4,4924 <ediv+0x184>
    4938:	f91ff06f          	j	48c8 <ediv+0x128>
    493c:	0129d703          	lhu	a4,18(s3)
    4940:	fff74793          	not	a5,a4
    4944:	01179693          	slli	a3,a5,0x11
    4948:	0a069463          	bnez	a3,49f0 <ediv+0x250>
    494c:	00000813          	li	a6,0
    4950:	01298693          	addi	a3,s3,18
    4954:	00098793          	mv	a5,s3
    4958:	0007d583          	lhu	a1,0(a5) # ffff8000 <__ctr0_io_space_begin+0xffff8200>
    495c:	00278793          	addi	a5,a5,2
    4960:	06059263          	bnez	a1,49c4 <ediv+0x224>
    4964:	fed79ae3          	bne	a5,a3,4958 <ediv+0x1b8>
    4968:	000087b7          	lui	a5,0x8
    496c:	fff78793          	addi	a5,a5,-1 # 7fff <_vfiprintf_r+0x17f>
    4970:	0cf50863          	beq	a0,a5,4a40 <ediv+0x2a0>
    4974:	00f65613          	srli	a2,a2,0xf
    4978:	0009d783          	lhu	a5,0(s3)
    497c:	00298993          	addi	s3,s3,2
    4980:	38079e63          	bnez	a5,4d1c <ediv+0x57c>
    4984:	fed99ae3          	bne	s3,a3,4978 <ediv+0x1d8>
    4988:	00f75793          	srli	a5,a4,0xf
    498c:	00c7c7b3          	xor	a5,a5,a2
    4990:	00f79793          	slli	a5,a5,0xf
    4994:	00f41923          	sh	a5,18(s0)
    4998:	01240713          	addi	a4,s0,18
    499c:	00040793          	mv	a5,s0
    49a0:	00278793          	addi	a5,a5,2
    49a4:	fe079f23          	sh	zero,-2(a5)
    49a8:	fee79ce3          	bne	a5,a4,49a0 <ediv+0x200>
    49ac:	01245783          	lhu	a5,18(s0)
    49b0:	00008737          	lui	a4,0x8
    49b4:	fff70713          	addi	a4,a4,-1 # 7fff <_vfiprintf_r+0x17f>
    49b8:	00e7e7b3          	or	a5,a5,a4
    49bc:	00f41923          	sh	a5,18(s0)
    49c0:	f09ff06f          	j	48c8 <ediv+0x128>
    49c4:	02080663          	beqz	a6,49f0 <ediv+0x250>
    49c8:	01440793          	addi	a5,s0,20
    49cc:	00240413          	addi	s0,s0,2
    49d0:	fe041f23          	sh	zero,-2(s0)
    49d4:	fef41ce3          	bne	s0,a5,49cc <ediv+0x22c>
    49d8:	ef1ff06f          	j	48c8 <ediv+0x128>
    49dc:	98ca0593          	addi	a1,s4,-1652
    49e0:	00098513          	mv	a0,s3
    49e4:	d1cff0ef          	jal	ra,3f00 <ecmp>
    49e8:	e60512e3          	bnez	a0,484c <ediv+0xac>
    49ec:	eb5ff06f          	j	48a0 <ediv+0x100>
    49f0:	01c10593          	addi	a1,sp,28
    49f4:	00048513          	mv	a0,s1
    49f8:	c54ff0ef          	jal	ra,3e4c <emovi>
    49fc:	03810593          	addi	a1,sp,56
    4a00:	00098513          	mv	a0,s3
    4a04:	c48ff0ef          	jal	ra,3e4c <emovi>
    4a08:	03a15b03          	lhu	s6,58(sp)
    4a0c:	01e15c03          	lhu	s8,30(sp)
    4a10:	040b1463          	bnez	s6,4a58 <ediv+0x2b8>
    4a14:	03a10793          	addi	a5,sp,58
    4a18:	05010c93          	addi	s9,sp,80
    4a1c:	0007d703          	lhu	a4,0(a5)
    4a20:	00278793          	addi	a5,a5,2
    4a24:	2c071863          	bnez	a4,4cf4 <ediv+0x554>
    4a28:	fefc9ae3          	bne	s9,a5,4a1c <ediv+0x27c>
    4a2c:	01440793          	addi	a5,s0,20
    4a30:	00240413          	addi	s0,s0,2
    4a34:	fe041f23          	sh	zero,-2(s0)
    4a38:	fef41ce3          	bne	s0,a5,4a30 <ediv+0x290>
    4a3c:	e8dff06f          	j	48c8 <ediv+0x128>
    4a40:	01248593          	addi	a1,s1,18
    4a44:	0004d783          	lhu	a5,0(s1)
    4a48:	00248493          	addi	s1,s1,2
    4a4c:	2c079c63          	bnez	a5,4d24 <ediv+0x584>
    4a50:	feb49ae3          	bne	s1,a1,4a44 <ediv+0x2a4>
    4a54:	f21ff06f          	j	4974 <ediv+0x1d4>
    4a58:	01612223          	sw	s6,4(sp)
    4a5c:	040c1663          	bnez	s8,4aa8 <ediv+0x308>
    4a60:	01e10793          	addi	a5,sp,30
    4a64:	03410693          	addi	a3,sp,52
    4a68:	0007d703          	lhu	a4,0(a5)
    4a6c:	00278793          	addi	a5,a5,2
    4a70:	28071c63          	bnez	a4,4d08 <ediv+0x568>
    4a74:	fed79ae3          	bne	a5,a3,4a68 <ediv+0x2c8>
    4a78:	01c15683          	lhu	a3,28(sp)
    4a7c:	03815603          	lhu	a2,56(sp)
    4a80:	01240713          	addi	a4,s0,18
    4a84:	00040793          	mv	a5,s0
    4a88:	40c686b3          	sub	a3,a3,a2
    4a8c:	00d036b3          	snez	a3,a3
    4a90:	00f69693          	slli	a3,a3,0xf
    4a94:	00d41923          	sh	a3,18(s0)
    4a98:	00278793          	addi	a5,a5,2
    4a9c:	fe079f23          	sh	zero,-2(a5)
    4aa0:	fee79ce3          	bne	a5,a4,4a98 <ediv+0x2f8>
    4aa4:	f09ff06f          	j	49ac <ediv+0x20c>
    4aa8:	01812423          	sw	s8,8(sp)
    4aac:	03490793          	addi	a5,s2,52
    4ab0:	00f12623          	sw	a5,12(sp)
    4ab4:	03812783          	lw	a5,56(sp)
    4ab8:	03890493          	addi	s1,s2,56
    4abc:	04e90993          	addi	s3,s2,78
    4ac0:	02f92a23          	sw	a5,52(s2)
    4ac4:	00048793          	mv	a5,s1
    4ac8:	00278793          	addi	a5,a5,2
    4acc:	fe079f23          	sh	zero,-2(a5)
    4ad0:	ff379ce3          	bne	a5,s3,4ac8 <ediv+0x328>
    4ad4:	03810513          	addi	a0,sp,56
    4ad8:	e11fe0ef          	jal	ra,38e8 <eshdn1>
    4adc:	02215b83          	lhu	s7,34(sp)
    4ae0:	00010a37          	lui	s4,0x10
    4ae4:	03a10d13          	addi	s10,sp,58
    4ae8:	010b9a93          	slli	s5,s7,0x10
    4aec:	417a8ab3          	sub	s5,s5,s7
    4af0:	05010c93          	addi	s9,sp,80
    4af4:	fffa0a13          	addi	s4,s4,-1 # ffff <__crt0_copy_data_src_begin+0x27f>
    4af8:	06e10d93          	addi	s11,sp,110
    4afc:	05610c13          	addi	s8,sp,86
    4b00:	03c15503          	lhu	a0,60(sp)
    4b04:	03e15783          	lhu	a5,62(sp)
    4b08:	000a0b13          	mv	s6,s4
    4b0c:	01051513          	slli	a0,a0,0x10
    4b10:	00f50533          	add	a0,a0,a5
    4b14:	00aaea63          	bltu	s5,a0,4b28 <ediv+0x388>
    4b18:	000b8593          	mv	a1,s7
    4b1c:	e51fb0ef          	jal	ra,96c <__hidden___udivsi3>
    4b20:	01051b13          	slli	s6,a0,0x10
    4b24:	010b5b13          	srli	s6,s6,0x10
    4b28:	05410613          	addi	a2,sp,84
    4b2c:	01c10593          	addi	a1,sp,28
    4b30:	000b0513          	mv	a0,s6
    4b34:	e5dfe0ef          	jal	ra,3990 <m16m>
    4b38:	03c10713          	addi	a4,sp,60
    4b3c:	05810793          	addi	a5,sp,88
    4b40:	0007d603          	lhu	a2,0(a5)
    4b44:	00075683          	lhu	a3,0(a4)
    4b48:	00278793          	addi	a5,a5,2
    4b4c:	00270713          	addi	a4,a4,2
    4b50:	0ed61863          	bne	a2,a3,4c40 <ediv+0x4a0>
    4b54:	ffb796e3          	bne	a5,s11,4b40 <ediv+0x3a0>
    4b58:	00000693          	li	a3,0
    4b5c:	06c10613          	addi	a2,sp,108
    4b60:	000c8793          	mv	a5,s9
    4b64:	0007d703          	lhu	a4,0(a5)
    4b68:	00065583          	lhu	a1,0(a2)
    4b6c:	ffe78793          	addi	a5,a5,-2
    4b70:	ffe60613          	addi	a2,a2,-2
    4b74:	40b70733          	sub	a4,a4,a1
    4b78:	40d70733          	sub	a4,a4,a3
    4b7c:	01075693          	srli	a3,a4,0x10
    4b80:	00e79123          	sh	a4,2(a5)
    4b84:	0016f693          	andi	a3,a3,1
    4b88:	fda79ee3          	bne	a5,s10,4b64 <ediv+0x3c4>
    4b8c:	01649023          	sh	s6,0(s1)
    4b90:	03c10793          	addi	a5,sp,60
    4b94:	0027d703          	lhu	a4,2(a5)
    4b98:	00278793          	addi	a5,a5,2
    4b9c:	fee79f23          	sh	a4,-2(a5)
    4ba0:	ff979ae3          	bne	a5,s9,4b94 <ediv+0x3f4>
    4ba4:	04011823          	sh	zero,80(sp)
    4ba8:	00248493          	addi	s1,s1,2
    4bac:	f4999ae3          	bne	s3,s1,4b00 <ediv+0x360>
    4bb0:	00000713          	li	a4,0
    4bb4:	03c10793          	addi	a5,sp,60
    4bb8:	05210693          	addi	a3,sp,82
    4bbc:	0007d603          	lhu	a2,0(a5)
    4bc0:	00278793          	addi	a5,a5,2
    4bc4:	00c76733          	or	a4,a4,a2
    4bc8:	fed79ae3          	bne	a5,a3,4bbc <ediv+0x41c>
    4bcc:	00c12483          	lw	s1,12(sp)
    4bd0:	00e035b3          	snez	a1,a4
    4bd4:	03810793          	addi	a5,sp,56
    4bd8:	0004d703          	lhu	a4,0(s1)
    4bdc:	00278793          	addi	a5,a5,2
    4be0:	00248493          	addi	s1,s1,2
    4be4:	fee79f23          	sh	a4,-2(a5)
    4be8:	fef698e3          	bne	a3,a5,4bd8 <ediv+0x438>
    4bec:	00412783          	lw	a5,4(sp)
    4bf0:	00812703          	lw	a4,8(sp)
    4bf4:	000046b7          	lui	a3,0x4
    4bf8:	fff68693          	addi	a3,a3,-1 # 3fff <ecmp+0xff>
    4bfc:	40e78b33          	sub	s6,a5,a4
    4c00:	03810513          	addi	a0,sp,56
    4c04:	00090793          	mv	a5,s2
    4c08:	04000713          	li	a4,64
    4c0c:	00db06b3          	add	a3,s6,a3
    4c10:	00000613          	li	a2,0
    4c14:	c38ff0ef          	jal	ra,404c <emdnorm>
    4c18:	03815703          	lhu	a4,56(sp)
    4c1c:	01c15783          	lhu	a5,28(sp)
    4c20:	00040593          	mv	a1,s0
    4c24:	03810513          	addi	a0,sp,56
    4c28:	40e787b3          	sub	a5,a5,a4
    4c2c:	00f037b3          	snez	a5,a5
    4c30:	40f007b3          	neg	a5,a5
    4c34:	02f11c23          	sh	a5,56(sp)
    4c38:	e29fe0ef          	jal	ra,3a60 <emovo.constprop.0>
    4c3c:	c8dff06f          	j	48c8 <ediv+0x128>
    4c40:	f0c6fce3          	bgeu	a3,a2,4b58 <ediv+0x3b8>
    4c44:	fffb0793          	addi	a5,s6,-1
    4c48:	01079513          	slli	a0,a5,0x10
    4c4c:	01055513          	srli	a0,a0,0x10
    4c50:	00000693          	li	a3,0
    4c54:	03410613          	addi	a2,sp,52
    4c58:	06c10713          	addi	a4,sp,108
    4c5c:	00075783          	lhu	a5,0(a4)
    4c60:	00065583          	lhu	a1,0(a2)
    4c64:	ffe70713          	addi	a4,a4,-2
    4c68:	ffe60613          	addi	a2,a2,-2
    4c6c:	40b787b3          	sub	a5,a5,a1
    4c70:	40d787b3          	sub	a5,a5,a3
    4c74:	0107d693          	srli	a3,a5,0x10
    4c78:	00f71123          	sh	a5,2(a4)
    4c7c:	0016f693          	andi	a3,a3,1
    4c80:	fd871ee3          	bne	a4,s8,4c5c <ediv+0x4bc>
    4c84:	03c10713          	addi	a4,sp,60
    4c88:	05810793          	addi	a5,sp,88
    4c8c:	0007d603          	lhu	a2,0(a5)
    4c90:	00075683          	lhu	a3,0(a4)
    4c94:	00278793          	addi	a5,a5,2
    4c98:	00270713          	addi	a4,a4,2
    4c9c:	00d61863          	bne	a2,a3,4cac <ediv+0x50c>
    4ca0:	ffb796e3          	bne	a5,s11,4c8c <ediv+0x4ec>
    4ca4:	00050b13          	mv	s6,a0
    4ca8:	eb1ff06f          	j	4b58 <ediv+0x3b8>
    4cac:	fec6fce3          	bgeu	a3,a2,4ca4 <ediv+0x504>
    4cb0:	ffeb0313          	addi	t1,s6,-2
    4cb4:	01031b13          	slli	s6,t1,0x10
    4cb8:	010b5b13          	srli	s6,s6,0x10
    4cbc:	00000693          	li	a3,0
    4cc0:	03410613          	addi	a2,sp,52
    4cc4:	06c10713          	addi	a4,sp,108
    4cc8:	00075783          	lhu	a5,0(a4)
    4ccc:	00065583          	lhu	a1,0(a2)
    4cd0:	ffe70713          	addi	a4,a4,-2
    4cd4:	ffe60613          	addi	a2,a2,-2
    4cd8:	40b787b3          	sub	a5,a5,a1
    4cdc:	40d787b3          	sub	a5,a5,a3
    4ce0:	0107d693          	srli	a3,a5,0x10
    4ce4:	00f71123          	sh	a5,2(a4)
    4ce8:	0016f693          	andi	a3,a3,1
    4cec:	fd871ee3          	bne	a4,s8,4cc8 <ediv+0x528>
    4cf0:	e69ff06f          	j	4b58 <ediv+0x3b8>
    4cf4:	03810513          	addi	a0,sp,56
    4cf8:	e25fe0ef          	jal	ra,3b1c <enormlz>
    4cfc:	40a007b3          	neg	a5,a0
    4d00:	00f12223          	sw	a5,4(sp)
    4d04:	d59ff06f          	j	4a5c <ediv+0x2bc>
    4d08:	01c10513          	addi	a0,sp,28
    4d0c:	e11fe0ef          	jal	ra,3b1c <enormlz>
    4d10:	40a007b3          	neg	a5,a0
    4d14:	00f12423          	sw	a5,8(sp)
    4d18:	d95ff06f          	j	4aac <ediv+0x30c>
    4d1c:	00000793          	li	a5,0
    4d20:	c6dff06f          	j	498c <ediv+0x1ec>
    4d24:	00000613          	li	a2,0
    4d28:	c51ff06f          	j	4978 <ediv+0x1d8>
    4d2c:	00100813          	li	a6,1
    4d30:	c25ff06f          	j	4954 <ediv+0x1b4>

00004d34 <emul>:
    4d34:	01255803          	lhu	a6,18(a0)
    4d38:	00008737          	lui	a4,0x8
    4d3c:	f7010113          	addi	sp,sp,-144
    4d40:	fff70713          	addi	a4,a4,-1 # 7fff <_vfiprintf_r+0x17f>
    4d44:	08812423          	sw	s0,136(sp)
    4d48:	08912223          	sw	s1,132(sp)
    4d4c:	09212023          	sw	s2,128(sp)
    4d50:	07512a23          	sw	s5,116(sp)
    4d54:	00050493          	mv	s1,a0
    4d58:	08112623          	sw	ra,140(sp)
    4d5c:	07312e23          	sw	s3,124(sp)
    4d60:	07412c23          	sw	s4,120(sp)
    4d64:	07612823          	sw	s6,112(sp)
    4d68:	07712623          	sw	s7,108(sp)
    4d6c:	07812423          	sw	s8,104(sp)
    4d70:	07912223          	sw	s9,100(sp)
    4d74:	07a12023          	sw	s10,96(sp)
    4d78:	00e87533          	and	a0,a6,a4
    4d7c:	00058913          	mv	s2,a1
    4d80:	00060413          	mv	s0,a2
    4d84:	00068a93          	mv	s5,a3
    4d88:	16e51e63          	bne	a0,a4,4f04 <emul+0x1d0>
    4d8c:	01248993          	addi	s3,s1,18
    4d90:	00048713          	mv	a4,s1
    4d94:	00075603          	lhu	a2,0(a4)
    4d98:	00270713          	addi	a4,a4,2
    4d9c:	1e061c63          	bnez	a2,4f94 <emul+0x260>
    4da0:	ff371ae3          	bne	a4,s3,4d94 <emul+0x60>
    4da4:	01295603          	lhu	a2,18(s2)
    4da8:	fff64793          	not	a5,a2
    4dac:	01179713          	slli	a4,a5,0x11
    4db0:	16070063          	beqz	a4,4f10 <emul+0x1dc>
    4db4:	00048793          	mv	a5,s1
    4db8:	0007d703          	lhu	a4,0(a5)
    4dbc:	00278793          	addi	a5,a5,2
    4dc0:	28071063          	bnez	a4,5040 <emul+0x30c>
    4dc4:	ff379ae3          	bne	a5,s3,4db8 <emul+0x84>
    4dc8:	000105b7          	lui	a1,0x10
    4dcc:	98c58593          	addi	a1,a1,-1652 # f98c <ezero>
    4dd0:	00090513          	mv	a0,s2
    4dd4:	92cff0ef          	jal	ra,3f00 <ecmp>
    4dd8:	28050063          	beqz	a0,5058 <emul+0x324>
    4ddc:	01295603          	lhu	a2,18(s2)
    4de0:	00008737          	lui	a4,0x8
    4de4:	fff70713          	addi	a4,a4,-1 # 7fff <_vfiprintf_r+0x17f>
    4de8:	00e676b3          	and	a3,a2,a4
    4dec:	01290793          	addi	a5,s2,18
    4df0:	40e69263          	bne	a3,a4,51f4 <emul+0x4c0>
    4df4:	00090713          	mv	a4,s2
    4df8:	00075683          	lhu	a3,0(a4)
    4dfc:	00270713          	addi	a4,a4,2
    4e00:	1e069c63          	bnez	a3,4ff8 <emul+0x2c4>
    4e04:	fef71ae3          	bne	a4,a5,4df8 <emul+0xc4>
    4e08:	000105b7          	lui	a1,0x10
    4e0c:	98c58593          	addi	a1,a1,-1652 # f98c <ezero>
    4e10:	00048513          	mv	a0,s1
    4e14:	8ecff0ef          	jal	ra,3f00 <ecmp>
    4e18:	24050063          	beqz	a0,5058 <emul+0x324>
    4e1c:	0124d803          	lhu	a6,18(s1)
    4e20:	01295603          	lhu	a2,18(s2)
    4e24:	000087b7          	lui	a5,0x8
    4e28:	fff78793          	addi	a5,a5,-1 # 7fff <_vfiprintf_r+0x17f>
    4e2c:	00f87733          	and	a4,a6,a5
    4e30:	00f676b3          	and	a3,a2,a5
    4e34:	1cf70c63          	beq	a4,a5,500c <emul+0x2d8>
    4e38:	00068593          	mv	a1,a3
    4e3c:	00070693          	mv	a3,a4
    4e40:	000087b7          	lui	a5,0x8
    4e44:	fff78793          	addi	a5,a5,-1 # 7fff <_vfiprintf_r+0x17f>
    4e48:	0ef59c63          	bne	a1,a5,4f40 <emul+0x20c>
    4e4c:	01290793          	addi	a5,s2,18
    4e50:	00090713          	mv	a4,s2
    4e54:	00075583          	lhu	a1,0(a4)
    4e58:	00270713          	addi	a4,a4,2
    4e5c:	0e059263          	bnez	a1,4f40 <emul+0x20c>
    4e60:	fee79ae3          	bne	a5,a4,4e54 <emul+0x120>
    4e64:	00008737          	lui	a4,0x8
    4e68:	fff70713          	addi	a4,a4,-1 # 7fff <_vfiprintf_r+0x17f>
    4e6c:	01248993          	addi	s3,s1,18
    4e70:	20e69a63          	bne	a3,a4,5084 <emul+0x350>
    4e74:	0004d783          	lhu	a5,0(s1)
    4e78:	00248493          	addi	s1,s1,2
    4e7c:	20079c63          	bnez	a5,5094 <emul+0x360>
    4e80:	fe999ae3          	bne	s3,s1,4e74 <emul+0x140>
    4e84:	00f85813          	srli	a6,a6,0xf
    4e88:	000087b7          	lui	a5,0x8
    4e8c:	fff78793          	addi	a5,a5,-1 # 7fff <_vfiprintf_r+0x17f>
    4e90:	18f68c63          	beq	a3,a5,5028 <emul+0x2f4>
    4e94:	00f65793          	srli	a5,a2,0xf
    4e98:	0107c7b3          	xor	a5,a5,a6
    4e9c:	00f79793          	slli	a5,a5,0xf
    4ea0:	00f41923          	sh	a5,18(s0)
    4ea4:	01240713          	addi	a4,s0,18
    4ea8:	00040793          	mv	a5,s0
    4eac:	00278793          	addi	a5,a5,2
    4eb0:	fe079f23          	sh	zero,-2(a5)
    4eb4:	fee79ce3          	bne	a5,a4,4eac <emul+0x178>
    4eb8:	01245783          	lhu	a5,18(s0)
    4ebc:	00008737          	lui	a4,0x8
    4ec0:	fff70713          	addi	a4,a4,-1 # 7fff <_vfiprintf_r+0x17f>
    4ec4:	00e7e7b3          	or	a5,a5,a4
    4ec8:	00f41923          	sh	a5,18(s0)
    4ecc:	08c12083          	lw	ra,140(sp)
    4ed0:	08812403          	lw	s0,136(sp)
    4ed4:	08412483          	lw	s1,132(sp)
    4ed8:	08012903          	lw	s2,128(sp)
    4edc:	07c12983          	lw	s3,124(sp)
    4ee0:	07812a03          	lw	s4,120(sp)
    4ee4:	07412a83          	lw	s5,116(sp)
    4ee8:	07012b03          	lw	s6,112(sp)
    4eec:	06c12b83          	lw	s7,108(sp)
    4ef0:	06812c03          	lw	s8,104(sp)
    4ef4:	06412c83          	lw	s9,100(sp)
    4ef8:	06012d03          	lw	s10,96(sp)
    4efc:	09010113          	addi	sp,sp,144
    4f00:	00008067          	ret
    4f04:	0125d603          	lhu	a2,18(a1)
    4f08:	00e677b3          	and	a5,a2,a4
    4f0c:	02e79a63          	bne	a5,a4,4f40 <emul+0x20c>
    4f10:	01290793          	addi	a5,s2,18
    4f14:	00090713          	mv	a4,s2
    4f18:	00075683          	lhu	a3,0(a4)
    4f1c:	00270713          	addi	a4,a4,2
    4f20:	08069863          	bnez	a3,4fb0 <emul+0x27c>
    4f24:	fef71ae3          	bne	a4,a5,4f18 <emul+0x1e4>
    4f28:	00008737          	lui	a4,0x8
    4f2c:	fff70713          	addi	a4,a4,-1 # 7fff <_vfiprintf_r+0x17f>
    4f30:	01248993          	addi	s3,s1,18
    4f34:	e8e500e3          	beq	a0,a4,4db4 <emul+0x80>
    4f38:	00e676b3          	and	a3,a2,a4
    4f3c:	eae68ce3          	beq	a3,a4,4df4 <emul+0xc0>
    4f40:	00048513          	mv	a0,s1
    4f44:	00c10593          	addi	a1,sp,12
    4f48:	f05fe0ef          	jal	ra,3e4c <emovi>
    4f4c:	00090513          	mv	a0,s2
    4f50:	02810593          	addi	a1,sp,40
    4f54:	ef9fe0ef          	jal	ra,3e4c <emovi>
    4f58:	00e15903          	lhu	s2,14(sp)
    4f5c:	02a15483          	lhu	s1,42(sp)
    4f60:	06090663          	beqz	s2,4fcc <emul+0x298>
    4f64:	14049463          	bnez	s1,50ac <emul+0x378>
    4f68:	02a10793          	addi	a5,sp,42
    4f6c:	04010693          	addi	a3,sp,64
    4f70:	0007d703          	lhu	a4,0(a5)
    4f74:	00278793          	addi	a5,a5,2
    4f78:	26071463          	bnez	a4,51e0 <emul+0x4ac>
    4f7c:	fed79ae3          	bne	a5,a3,4f70 <emul+0x23c>
    4f80:	01440793          	addi	a5,s0,20
    4f84:	00240413          	addi	s0,s0,2
    4f88:	fe041f23          	sh	zero,-2(s0)
    4f8c:	fe879ce3          	bne	a5,s0,4f84 <emul+0x250>
    4f90:	f3dff06f          	j	4ecc <emul+0x198>
    4f94:	01440713          	addi	a4,s0,20
    4f98:	0004d783          	lhu	a5,0(s1)
    4f9c:	00240413          	addi	s0,s0,2
    4fa0:	00248493          	addi	s1,s1,2
    4fa4:	fef41f23          	sh	a5,-2(s0)
    4fa8:	fee418e3          	bne	s0,a4,4f98 <emul+0x264>
    4fac:	f21ff06f          	j	4ecc <emul+0x198>
    4fb0:	01490713          	addi	a4,s2,20
    4fb4:	00095783          	lhu	a5,0(s2)
    4fb8:	00290913          	addi	s2,s2,2
    4fbc:	00240413          	addi	s0,s0,2
    4fc0:	fef41f23          	sh	a5,-2(s0)
    4fc4:	ff2718e3          	bne	a4,s2,4fb4 <emul+0x280>
    4fc8:	f05ff06f          	j	4ecc <emul+0x198>
    4fcc:	00e10793          	addi	a5,sp,14
    4fd0:	02410693          	addi	a3,sp,36
    4fd4:	0007d703          	lhu	a4,0(a5)
    4fd8:	00278793          	addi	a5,a5,2
    4fdc:	1e071a63          	bnez	a4,51d0 <emul+0x49c>
    4fe0:	fef69ae3          	bne	a3,a5,4fd4 <emul+0x2a0>
    4fe4:	01440793          	addi	a5,s0,20
    4fe8:	00240413          	addi	s0,s0,2
    4fec:	fe041f23          	sh	zero,-2(s0)
    4ff0:	fef41ce3          	bne	s0,a5,4fe8 <emul+0x2b4>
    4ff4:	ed9ff06f          	j	4ecc <emul+0x198>
    4ff8:	0124d803          	lhu	a6,18(s1)
    4ffc:	00008737          	lui	a4,0x8
    5000:	fff70713          	addi	a4,a4,-1 # 7fff <_vfiprintf_r+0x17f>
    5004:	00e876b3          	and	a3,a6,a4
    5008:	e4e694e3          	bne	a3,a4,4e50 <emul+0x11c>
    500c:	01248993          	addi	s3,s1,18
    5010:	00048793          	mv	a5,s1
    5014:	0007d703          	lhu	a4,0(a5)
    5018:	00278793          	addi	a5,a5,2
    501c:	08071063          	bnez	a4,509c <emul+0x368>
    5020:	fef99ae3          	bne	s3,a5,5014 <emul+0x2e0>
    5024:	e51ff06f          	j	4e74 <emul+0x140>
    5028:	01290793          	addi	a5,s2,18
    502c:	00095703          	lhu	a4,0(s2)
    5030:	00290913          	addi	s2,s2,2
    5034:	04071c63          	bnez	a4,508c <emul+0x358>
    5038:	ff279ae3          	bne	a5,s2,502c <emul+0x2f8>
    503c:	e59ff06f          	j	4e94 <emul+0x160>
    5040:	00008737          	lui	a4,0x8
    5044:	fff70713          	addi	a4,a4,-1 # 7fff <_vfiprintf_r+0x17f>
    5048:	00e676b3          	and	a3,a2,a4
    504c:	01290793          	addi	a5,s2,18
    5050:	dae682e3          	beq	a3,a4,4df4 <emul+0xc0>
    5054:	fbdff06f          	j	5010 <emul+0x2dc>
    5058:	01040713          	addi	a4,s0,16
    505c:	00040793          	mv	a5,s0
    5060:	00278793          	addi	a5,a5,2
    5064:	fe079f23          	sh	zero,-2(a5)
    5068:	fee79ce3          	bne	a5,a4,5060 <emul+0x32c>
    506c:	ffffc7b7          	lui	a5,0xffffc
    5070:	00f41823          	sh	a5,16(s0)
    5074:	ffff87b7          	lui	a5,0xffff8
    5078:	fff7c793          	not	a5,a5
    507c:	00f41923          	sh	a5,18(s0)
    5080:	e4dff06f          	j	4ecc <emul+0x198>
    5084:	00f85813          	srli	a6,a6,0xf
    5088:	fa5ff06f          	j	502c <emul+0x2f8>
    508c:	00000793          	li	a5,0
    5090:	e09ff06f          	j	4e98 <emul+0x164>
    5094:	00000813          	li	a6,0
    5098:	df1ff06f          	j	4e88 <emul+0x154>
    509c:	00068593          	mv	a1,a3
    50a0:	000086b7          	lui	a3,0x8
    50a4:	fff68693          	addi	a3,a3,-1 # 7fff <_vfiprintf_r+0x17f>
    50a8:	d99ff06f          	j	4e40 <emul+0x10c>
    50ac:	00048993          	mv	s3,s1
    50b0:	02815783          	lhu	a5,40(sp)
    50b4:	01049493          	slli	s1,s1,0x10
    50b8:	038a8a13          	addi	s4,s5,56
    50bc:	0097e7b3          	or	a5,a5,s1
    50c0:	02faaa23          	sw	a5,52(s5)
    50c4:	034a8493          	addi	s1,s5,52
    50c8:	000a0793          	mv	a5,s4
    50cc:	04ea8713          	addi	a4,s5,78
    50d0:	00079023          	sh	zero,0(a5) # ffff8000 <__ctr0_io_space_begin+0xffff8200>
    50d4:	00278793          	addi	a5,a5,2
    50d8:	fee79ce3          	bne	a5,a4,50d0 <emul+0x39c>
    50dc:	04ca8c93          	addi	s9,s5,76
    50e0:	00000c13          	li	s8,0
    50e4:	02410b13          	addi	s6,sp,36
    50e8:	01010d13          	addi	s10,sp,16
    50ec:	04610b93          	addi	s7,sp,70
    50f0:	000b5503          	lhu	a0,0(s6)
    50f4:	ffeb0b13          	addi	s6,s6,-2
    50f8:	08051a63          	bnez	a0,518c <emul+0x458>
    50fc:	04cad783          	lhu	a5,76(s5)
    5100:	000c8713          	mv	a4,s9
    5104:	00fc6c33          	or	s8,s8,a5
    5108:	ffe75603          	lhu	a2,-2(a4)
    510c:	ffe70713          	addi	a4,a4,-2
    5110:	00c71123          	sh	a2,2(a4)
    5114:	feea1ae3          	bne	s4,a4,5108 <emul+0x3d4>
    5118:	020a9c23          	sh	zero,56(s5)
    511c:	fdab1ae3          	bne	s6,s10,50f0 <emul+0x3bc>
    5120:	02810793          	addi	a5,sp,40
    5124:	04210693          	addi	a3,sp,66
    5128:	0004d703          	lhu	a4,0(s1)
    512c:	00278793          	addi	a5,a5,2
    5130:	00248493          	addi	s1,s1,2
    5134:	fee79f23          	sh	a4,-2(a5)
    5138:	fef698e3          	bne	a3,a5,5128 <emul+0x3f4>
    513c:	ffffc6b7          	lui	a3,0xffffc
    5140:	01390933          	add	s2,s2,s3
    5144:	00268693          	addi	a3,a3,2 # ffffc002 <__ctr0_io_space_begin+0xffffc202>
    5148:	000c0593          	mv	a1,s8
    514c:	02810513          	addi	a0,sp,40
    5150:	000a8793          	mv	a5,s5
    5154:	04000713          	li	a4,64
    5158:	00d906b3          	add	a3,s2,a3
    515c:	00000613          	li	a2,0
    5160:	eedfe0ef          	jal	ra,404c <emdnorm>
    5164:	02815703          	lhu	a4,40(sp)
    5168:	00c15783          	lhu	a5,12(sp)
    516c:	00040593          	mv	a1,s0
    5170:	02810513          	addi	a0,sp,40
    5174:	40e787b3          	sub	a5,a5,a4
    5178:	00f037b3          	snez	a5,a5
    517c:	40f007b3          	neg	a5,a5
    5180:	02f11423          	sh	a5,40(sp)
    5184:	8ddfe0ef          	jal	ra,3a60 <emovo.constprop.0>
    5188:	d45ff06f          	j	4ecc <emul+0x198>
    518c:	04410613          	addi	a2,sp,68
    5190:	02810593          	addi	a1,sp,40
    5194:	ffcfe0ef          	jal	ra,3990 <m16m>
    5198:	000c8513          	mv	a0,s9
    519c:	00000593          	li	a1,0
    51a0:	05c10613          	addi	a2,sp,92
    51a4:	00055783          	lhu	a5,0(a0)
    51a8:	00065703          	lhu	a4,0(a2)
    51ac:	ffe50513          	addi	a0,a0,-2
    51b0:	ffe60613          	addi	a2,a2,-2
    51b4:	00f70733          	add	a4,a4,a5
    51b8:	00b70733          	add	a4,a4,a1
    51bc:	01075593          	srli	a1,a4,0x10
    51c0:	00e51123          	sh	a4,2(a0)
    51c4:	0015f593          	andi	a1,a1,1
    51c8:	fd761ee3          	bne	a2,s7,51a4 <emul+0x470>
    51cc:	f31ff06f          	j	50fc <emul+0x3c8>
    51d0:	00c10513          	addi	a0,sp,12
    51d4:	949fe0ef          	jal	ra,3b1c <enormlz>
    51d8:	40a00933          	neg	s2,a0
    51dc:	d89ff06f          	j	4f64 <emul+0x230>
    51e0:	02810513          	addi	a0,sp,40
    51e4:	939fe0ef          	jal	ra,3b1c <enormlz>
    51e8:	40a009b3          	neg	s3,a0
    51ec:	02a15483          	lhu	s1,42(sp)
    51f0:	ec1ff06f          	j	50b0 <emul+0x37c>
    51f4:	0124d803          	lhu	a6,18(s1)
    51f8:	00e877b3          	and	a5,a6,a4
    51fc:	e0e78ae3          	beq	a5,a4,5010 <emul+0x2dc>
    5200:	d41ff06f          	j	4f40 <emul+0x20c>

00005204 <_ldtoa_r>:
    5204:	00c5a883          	lw	a7,12(a1)
    5208:	e0010113          	addi	sp,sp,-512
    520c:	0005ae83          	lw	t4,0(a1)
    5210:	0045ae03          	lw	t3,4(a1)
    5214:	0085a303          	lw	t1,8(a1)
    5218:	05112623          	sw	a7,76(sp)
    521c:	04052583          	lw	a1,64(a0)
    5220:	fff00893          	li	a7,-1
    5224:	17112823          	sw	a7,368(sp)
    5228:	09000893          	li	a7,144
    522c:	1e812c23          	sw	s0,504(sp)
    5230:	1f412423          	sw	s4,488(sp)
    5234:	1e112e23          	sw	ra,508(sp)
    5238:	1e912a23          	sw	s1,500(sp)
    523c:	1f212823          	sw	s2,496(sp)
    5240:	1f312623          	sw	s3,492(sp)
    5244:	1f512223          	sw	s5,484(sp)
    5248:	1f612023          	sw	s6,480(sp)
    524c:	1d712e23          	sw	s7,476(sp)
    5250:	1d812c23          	sw	s8,472(sp)
    5254:	1d912a23          	sw	s9,468(sp)
    5258:	1da12823          	sw	s10,464(sp)
    525c:	1db12623          	sw	s11,460(sp)
    5260:	00a12023          	sw	a0,0(sp)
    5264:	05d12023          	sw	t4,64(sp)
    5268:	05c12223          	sw	t3,68(sp)
    526c:	04612423          	sw	t1,72(sp)
    5270:	17112a23          	sw	a7,372(sp)
    5274:	00d12423          	sw	a3,8(sp)
    5278:	00e12623          	sw	a4,12(sp)
    527c:	01012823          	sw	a6,16(sp)
    5280:	00060a13          	mv	s4,a2
    5284:	00078413          	mv	s0,a5
    5288:	02058263          	beqz	a1,52ac <_ldtoa_r+0xa8>
    528c:	04452703          	lw	a4,68(a0)
    5290:	00100793          	li	a5,1
    5294:	00050493          	mv	s1,a0
    5298:	00e797b3          	sll	a5,a5,a4
    529c:	00e5a223          	sw	a4,4(a1)
    52a0:	00f5a423          	sw	a5,8(a1)
    52a4:	3f1010ef          	jal	ra,6e94 <_Bfree>
    52a8:	0404a023          	sw	zero,64(s1)
    52ac:	07010593          	addi	a1,sp,112
    52b0:	04010513          	addi	a0,sp,64
    52b4:	b98ff0ef          	jal	ra,464c <e113toe.isra.0>
    52b8:	08215603          	lhu	a2,130(sp)
    52bc:	00008737          	lui	a4,0x8
    52c0:	fff70713          	addi	a4,a4,-1 # 7fff <_vfiprintf_r+0x17f>
    52c4:	00e677b3          	and	a5,a2,a4
    52c8:	00f12a23          	sw	a5,20(sp)
    52cc:	46e78c63          	beq	a5,a4,5744 <_ldtoa_r+0x540>
    52d0:	00f65613          	srli	a2,a2,0xf
    52d4:	00c42023          	sw	a2,0(s0)
    52d8:	00300793          	li	a5,3
    52dc:	14fa06e3          	beq	s4,a5,5c28 <_ldtoa_r+0xa24>
    52e0:	01400793          	li	a5,20
    52e4:	00f12223          	sw	a5,4(sp)
    52e8:	140a1ce3          	bnez	s4,5c40 <_ldtoa_r+0xa3c>
    52ec:	07010793          	addi	a5,sp,112
    52f0:	08410613          	addi	a2,sp,132
    52f4:	08c10713          	addi	a4,sp,140
    52f8:	0007a683          	lw	a3,0(a5)
    52fc:	00478793          	addi	a5,a5,4
    5300:	00470713          	addi	a4,a4,4
    5304:	fed72e23          	sw	a3,-4(a4)
    5308:	fef618e3          	bne	a2,a5,52f8 <_ldtoa_r+0xf4>
    530c:	09e15d03          	lhu	s10,158(sp)
    5310:	00000913          	li	s2,0
    5314:	010d1793          	slli	a5,s10,0x10
    5318:	4107d793          	srai	a5,a5,0x10
    531c:	0007dc63          	bgez	a5,5334 <_ldtoa_r+0x130>
    5320:	011d1d13          	slli	s10,s10,0x11
    5324:	011d5d13          	srli	s10,s10,0x11
    5328:	000107b7          	lui	a5,0x10
    532c:	09a11f23          	sh	s10,158(sp)
    5330:	fff78913          	addi	s2,a5,-1 # ffff <__crt0_copy_data_src_begin+0x27f>
    5334:	00010bb7          	lui	s7,0x10
    5338:	978b8713          	addi	a4,s7,-1672 # f978 <eone>
    533c:	0a810993          	addi	s3,sp,168
    5340:	01470a93          	addi	s5,a4,20
    5344:	00098613          	mv	a2,s3
    5348:	978b8693          	addi	a3,s7,-1672
    534c:	0006a783          	lw	a5,0(a3)
    5350:	00468693          	addi	a3,a3,4
    5354:	00460613          	addi	a2,a2,4
    5358:	fef62e23          	sw	a5,-4(a2)
    535c:	ff5698e3          	bne	a3,s5,534c <_ldtoa_r+0x148>
    5360:	6a0d1e63          	bnez	s10,5a1c <_ldtoa_r+0x818>
    5364:	08c10793          	addi	a5,sp,140
    5368:	09e10593          	addi	a1,sp,158
    536c:	00078693          	mv	a3,a5
    5370:	0006d783          	lhu	a5,0(a3)
    5374:	6a079e63          	bnez	a5,5a30 <_ldtoa_r+0x82c>
    5378:	00268693          	addi	a3,a3,2
    537c:	fed59ae3          	bne	a1,a3,5370 <_ldtoa_r+0x16c>
    5380:	00000413          	li	s0,0
    5384:	13410d93          	addi	s11,sp,308
    5388:	17010b13          	addi	s6,sp,368
    538c:	0e010c13          	addi	s8,sp,224
    5390:	0f810493          	addi	s1,sp,248
    5394:	000c0593          	mv	a1,s8
    5398:	0a810513          	addi	a0,sp,168
    539c:	ab1fe0ef          	jal	ra,3e4c <emovi>
    53a0:	000c0a93          	mv	s5,s8
    53a4:	000c0713          	mv	a4,s8
    53a8:	00072783          	lw	a5,0(a4)
    53ac:	00470713          	addi	a4,a4,4
    53b0:	00498993          	addi	s3,s3,4
    53b4:	fef9ae23          	sw	a5,-4(s3)
    53b8:	fee498e3          	bne	s1,a4,53a8 <_ldtoa_r+0x1a4>
    53bc:	000c0593          	mv	a1,s8
    53c0:	08c10513          	addi	a0,sp,140
    53c4:	0c011023          	sh	zero,192(sp)
    53c8:	a85fe0ef          	jal	ra,3e4c <emovi>
    53cc:	0a410d13          	addi	s10,sp,164
    53d0:	08c10793          	addi	a5,sp,140
    53d4:	000aa703          	lw	a4,0(s5)
    53d8:	00478793          	addi	a5,a5,4
    53dc:	004a8a93          	addi	s5,s5,4
    53e0:	fee7ae23          	sw	a4,-4(a5)
    53e4:	ffa798e3          	bne	a5,s10,53d4 <_ldtoa_r+0x1d0>
    53e8:	0a810513          	addi	a0,sp,168
    53ec:	000b0613          	mv	a2,s6
    53f0:	08c10593          	addi	a1,sp,140
    53f4:	0a011223          	sh	zero,164(sp)
    53f8:	8f0ff0ef          	jal	ra,44e8 <eiremain>
    53fc:	1bc15503          	lhu	a0,444(sp)
    5400:	00010ab7          	lui	s5,0x10
    5404:	16051863          	bnez	a0,5574 <_ldtoa_r+0x370>
    5408:	08e10c93          	addi	s9,sp,142
    540c:	0c610b93          	addi	s7,sp,198
    5410:	98ca8593          	addi	a1,s5,-1652 # f98c <ezero>
    5414:	08c10513          	addi	a0,sp,140
    5418:	ae9fe0ef          	jal	ra,3f00 <ecmp>
    541c:	14050c63          	beqz	a0,5574 <_ldtoa_r+0x370>
    5420:	00000713          	li	a4,0
    5424:	0a410693          	addi	a3,sp,164
    5428:	0006d783          	lhu	a5,0(a3)
    542c:	01079613          	slli	a2,a5,0x10
    5430:	41065613          	srai	a2,a2,0x10
    5434:	00065463          	bgez	a2,543c <_ldtoa_r+0x238>
    5438:	00176713          	ori	a4,a4,1
    543c:	00179793          	slli	a5,a5,0x1
    5440:	01079793          	slli	a5,a5,0x10
    5444:	00277613          	andi	a2,a4,2
    5448:	0107d793          	srli	a5,a5,0x10
    544c:	00060463          	beqz	a2,5454 <_ldtoa_r+0x250>
    5450:	0017e793          	ori	a5,a5,1
    5454:	00171713          	slli	a4,a4,0x1
    5458:	00f69023          	sh	a5,0(a3)
    545c:	01071713          	slli	a4,a4,0x10
    5460:	ffe68693          	addi	a3,a3,-2
    5464:	01075713          	srli	a4,a4,0x10
    5468:	fd9690e3          	bne	a3,s9,5428 <_ldtoa_r+0x224>
    546c:	0c410713          	addi	a4,sp,196
    5470:	08c10793          	addi	a5,sp,140
    5474:	0007a683          	lw	a3,0(a5)
    5478:	00478793          	addi	a5,a5,4
    547c:	00470713          	addi	a4,a4,4
    5480:	fed72e23          	sw	a3,-4(a4)
    5484:	ffa798e3          	bne	a5,s10,5474 <_ldtoa_r+0x270>
    5488:	0c011e23          	sh	zero,220(sp)
    548c:	00000713          	li	a4,0
    5490:	0dc10693          	addi	a3,sp,220
    5494:	0006d783          	lhu	a5,0(a3)
    5498:	01079613          	slli	a2,a5,0x10
    549c:	41065613          	srai	a2,a2,0x10
    54a0:	00065463          	bgez	a2,54a8 <_ldtoa_r+0x2a4>
    54a4:	00176713          	ori	a4,a4,1
    54a8:	00179793          	slli	a5,a5,0x1
    54ac:	01079793          	slli	a5,a5,0x10
    54b0:	00277613          	andi	a2,a4,2
    54b4:	0107d793          	srli	a5,a5,0x10
    54b8:	00060463          	beqz	a2,54c0 <_ldtoa_r+0x2bc>
    54bc:	0017e793          	ori	a5,a5,1
    54c0:	00171713          	slli	a4,a4,0x1
    54c4:	00f69023          	sh	a5,0(a3)
    54c8:	01071713          	slli	a4,a4,0x10
    54cc:	ffe68693          	addi	a3,a3,-2
    54d0:	01075713          	srli	a4,a4,0x10
    54d4:	fd7690e3          	bne	a3,s7,5494 <_ldtoa_r+0x290>
    54d8:	00000713          	li	a4,0
    54dc:	0dc10693          	addi	a3,sp,220
    54e0:	0006d783          	lhu	a5,0(a3)
    54e4:	01079613          	slli	a2,a5,0x10
    54e8:	41065613          	srai	a2,a2,0x10
    54ec:	00065463          	bgez	a2,54f4 <_ldtoa_r+0x2f0>
    54f0:	00176713          	ori	a4,a4,1
    54f4:	00179793          	slli	a5,a5,0x1
    54f8:	01079793          	slli	a5,a5,0x10
    54fc:	00277613          	andi	a2,a4,2
    5500:	0107d793          	srli	a5,a5,0x10
    5504:	00060463          	beqz	a2,550c <_ldtoa_r+0x308>
    5508:	0017e793          	ori	a5,a5,1
    550c:	00171713          	slli	a4,a4,0x1
    5510:	00f69023          	sh	a5,0(a3)
    5514:	01071713          	slli	a4,a4,0x10
    5518:	ffe68693          	addi	a3,a3,-2
    551c:	01075713          	srli	a4,a4,0x10
    5520:	fd7690e3          	bne	a3,s7,54e0 <_ldtoa_r+0x2dc>
    5524:	00000613          	li	a2,0
    5528:	0a410693          	addi	a3,sp,164
    552c:	0dc10713          	addi	a4,sp,220
    5530:	0006d583          	lhu	a1,0(a3)
    5534:	00075783          	lhu	a5,0(a4)
    5538:	ffe68693          	addi	a3,a3,-2
    553c:	ffe70713          	addi	a4,a4,-2
    5540:	00b787b3          	add	a5,a5,a1
    5544:	00c787b3          	add	a5,a5,a2
    5548:	0107d613          	srli	a2,a5,0x10
    554c:	00f69123          	sh	a5,2(a3)
    5550:	00167613          	andi	a2,a2,1
    5554:	fd771ee3          	bne	a4,s7,5530 <_ldtoa_r+0x32c>
    5558:	0a810513          	addi	a0,sp,168
    555c:	000b0613          	mv	a2,s6
    5560:	08c10593          	addi	a1,sp,140
    5564:	f85fe0ef          	jal	ra,44e8 <eiremain>
    5568:	1bc15503          	lhu	a0,444(sp)
    556c:	fff40413          	addi	s0,s0,-1
    5570:	ea0500e3          	beqz	a0,5410 <_ldtoa_r+0x20c>
    5574:	00193793          	seqz	a5,s2
    5578:	40f007b3          	neg	a5,a5
    557c:	ff37f793          	andi	a5,a5,-13
    5580:	02d78793          	addi	a5,a5,45
    5584:	12f10a23          	sb	a5,308(sp)
    5588:	00300713          	li	a4,3
    558c:	00412783          	lw	a5,4(sp)
    5590:	00ea1463          	bne	s4,a4,5598 <_ldtoa_r+0x394>
    5594:	008787b3          	add	a5,a5,s0
    5598:	02a00713          	li	a4,42
    559c:	00078493          	mv	s1,a5
    55a0:	00f75463          	bge	a4,a5,55a8 <_ldtoa_r+0x3a4>
    55a4:	02a00493          	li	s1,42
    55a8:	00a00713          	li	a4,10
    55ac:	64e50863          	beq	a0,a4,5bfc <_ldtoa_r+0x9f8>
    55b0:	03050513          	addi	a0,a0,48
    55b4:	02e00713          	li	a4,46
    55b8:	12a10aa3          	sb	a0,309(sp)
    55bc:	12e10b23          	sb	a4,310(sp)
    55c0:	2407c463          	bltz	a5,5808 <_ldtoa_r+0x604>
    55c4:	13710993          	addi	s3,sp,311
    55c8:	00000c13          	li	s8,0
    55cc:	0c410c93          	addi	s9,sp,196
    55d0:	0dc10d13          	addi	s10,sp,220
    55d4:	08e10b93          	addi	s7,sp,142
    55d8:	0c610a93          	addi	s5,sp,198
    55dc:	00000713          	li	a4,0
    55e0:	0a410693          	addi	a3,sp,164
    55e4:	0006d783          	lhu	a5,0(a3)
    55e8:	01079613          	slli	a2,a5,0x10
    55ec:	41065613          	srai	a2,a2,0x10
    55f0:	00065463          	bgez	a2,55f8 <_ldtoa_r+0x3f4>
    55f4:	00176713          	ori	a4,a4,1
    55f8:	00179793          	slli	a5,a5,0x1
    55fc:	01079793          	slli	a5,a5,0x10
    5600:	00277613          	andi	a2,a4,2
    5604:	0107d793          	srli	a5,a5,0x10
    5608:	00060463          	beqz	a2,5610 <_ldtoa_r+0x40c>
    560c:	0017e793          	ori	a5,a5,1
    5610:	00171713          	slli	a4,a4,0x1
    5614:	00f69023          	sh	a5,0(a3)
    5618:	01071713          	slli	a4,a4,0x10
    561c:	ffe68693          	addi	a3,a3,-2
    5620:	01075713          	srli	a4,a4,0x10
    5624:	fd7690e3          	bne	a3,s7,55e4 <_ldtoa_r+0x3e0>
    5628:	000c8793          	mv	a5,s9
    562c:	08c10713          	addi	a4,sp,140
    5630:	00072683          	lw	a3,0(a4)
    5634:	00478793          	addi	a5,a5,4
    5638:	00470713          	addi	a4,a4,4
    563c:	fed7ae23          	sw	a3,-4(a5)
    5640:	fefd18e3          	bne	s10,a5,5630 <_ldtoa_r+0x42c>
    5644:	0c011e23          	sh	zero,220(sp)
    5648:	00000713          	li	a4,0
    564c:	000d0693          	mv	a3,s10
    5650:	0006d783          	lhu	a5,0(a3)
    5654:	01079613          	slli	a2,a5,0x10
    5658:	41065613          	srai	a2,a2,0x10
    565c:	00065463          	bgez	a2,5664 <_ldtoa_r+0x460>
    5660:	00176713          	ori	a4,a4,1
    5664:	00179793          	slli	a5,a5,0x1
    5668:	01079793          	slli	a5,a5,0x10
    566c:	00277613          	andi	a2,a4,2
    5670:	0107d793          	srli	a5,a5,0x10
    5674:	00060463          	beqz	a2,567c <_ldtoa_r+0x478>
    5678:	0017e793          	ori	a5,a5,1
    567c:	00171713          	slli	a4,a4,0x1
    5680:	00f69023          	sh	a5,0(a3)
    5684:	01071713          	slli	a4,a4,0x10
    5688:	ffe68693          	addi	a3,a3,-2
    568c:	01075713          	srli	a4,a4,0x10
    5690:	fd5690e3          	bne	a3,s5,5650 <_ldtoa_r+0x44c>
    5694:	00000713          	li	a4,0
    5698:	000d0693          	mv	a3,s10
    569c:	0006d783          	lhu	a5,0(a3)
    56a0:	01079613          	slli	a2,a5,0x10
    56a4:	41065613          	srai	a2,a2,0x10
    56a8:	00065463          	bgez	a2,56b0 <_ldtoa_r+0x4ac>
    56ac:	00176713          	ori	a4,a4,1
    56b0:	00179793          	slli	a5,a5,0x1
    56b4:	01079793          	slli	a5,a5,0x10
    56b8:	00277613          	andi	a2,a4,2
    56bc:	0107d793          	srli	a5,a5,0x10
    56c0:	00060463          	beqz	a2,56c8 <_ldtoa_r+0x4c4>
    56c4:	0017e793          	ori	a5,a5,1
    56c8:	00171713          	slli	a4,a4,0x1
    56cc:	00f69023          	sh	a5,0(a3)
    56d0:	01071713          	slli	a4,a4,0x10
    56d4:	ffe68693          	addi	a3,a3,-2
    56d8:	01075713          	srli	a4,a4,0x10
    56dc:	fd5690e3          	bne	a3,s5,569c <_ldtoa_r+0x498>
    56e0:	00000613          	li	a2,0
    56e4:	0a410693          	addi	a3,sp,164
    56e8:	000d0713          	mv	a4,s10
    56ec:	0006d583          	lhu	a1,0(a3)
    56f0:	00075783          	lhu	a5,0(a4)
    56f4:	ffe68693          	addi	a3,a3,-2
    56f8:	ffe70713          	addi	a4,a4,-2
    56fc:	00b787b3          	add	a5,a5,a1
    5700:	00c787b3          	add	a5,a5,a2
    5704:	0107d613          	srli	a2,a5,0x10
    5708:	00f69123          	sh	a5,2(a3)
    570c:	00167613          	andi	a2,a2,1
    5710:	fd571ee3          	bne	a4,s5,56ec <_ldtoa_r+0x4e8>
    5714:	08c10593          	addi	a1,sp,140
    5718:	000b0613          	mv	a2,s6
    571c:	0a810513          	addi	a0,sp,168
    5720:	dc9fe0ef          	jal	ra,44e8 <eiremain>
    5724:	1bc15583          	lhu	a1,444(sp)
    5728:	00198793          	addi	a5,s3,1
    572c:	001c0c13          	addi	s8,s8,1
    5730:	03058713          	addi	a4,a1,48
    5734:	fee78fa3          	sb	a4,-1(a5)
    5738:	0d84ce63          	blt	s1,s8,5814 <_ldtoa_r+0x610>
    573c:	00078993          	mv	s3,a5
    5740:	e9dff06f          	j	55dc <_ldtoa_r+0x3d8>
    5744:	07010713          	addi	a4,sp,112
    5748:	08210793          	addi	a5,sp,130
    574c:	00075683          	lhu	a3,0(a4)
    5750:	00270713          	addi	a4,a4,2
    5754:	000692e3          	bnez	a3,5f58 <_ldtoa_r+0xd54>
    5758:	fef71ae3          	bne	a4,a5,574c <_ldtoa_r+0x548>
    575c:	00f65613          	srli	a2,a2,0xf
    5760:	00c42023          	sw	a2,0(s0)
    5764:	00300793          	li	a5,3
    5768:	7cfa0863          	beq	s4,a5,5f38 <_ldtoa_r+0xd34>
    576c:	01400793          	li	a5,20
    5770:	00f12223          	sw	a5,4(sp)
    5774:	000a0e63          	beqz	s4,5790 <_ldtoa_r+0x58c>
    5778:	00812783          	lw	a5,8(sp)
    577c:	fff78793          	addi	a5,a5,-1
    5780:	00078713          	mv	a4,a5
    5784:	00f12223          	sw	a5,4(sp)
    5788:	02a00793          	li	a5,42
    578c:	7ae7ce63          	blt	a5,a4,5f48 <_ldtoa_r+0xd44>
    5790:	07015703          	lhu	a4,112(sp)
    5794:	07010793          	addi	a5,sp,112
    5798:	08210693          	addi	a3,sp,130
    579c:	00278793          	addi	a5,a5,2
    57a0:	00071a63          	bnez	a4,57b4 <_ldtoa_r+0x5b0>
    57a4:	b4d784e3          	beq	a5,a3,52ec <_ldtoa_r+0xe8>
    57a8:	0007d703          	lhu	a4,0(a5)
    57ac:	00278793          	addi	a5,a5,2
    57b0:	fe070ae3          	beqz	a4,57a4 <_ldtoa_r+0x5a0>
    57b4:	13410d93          	addi	s11,sp,308
    57b8:	0000f5b7          	lui	a1,0xf
    57bc:	74458593          	addi	a1,a1,1860 # f744 <blanks.1+0x88>
    57c0:	000d8513          	mv	a0,s11
    57c4:	bf8fb0ef          	jal	ra,bbc <sprintf>
    57c8:	00002437          	lui	s0,0x2
    57cc:	70f40413          	addi	s0,s0,1807 # 270f <_svfprintf_r+0x1adb>
    57d0:	09000793          	li	a5,144
    57d4:	16f12a23          	sw	a5,372(sp)
    57d8:	18812023          	sw	s0,384(sp)
    57dc:	07010793          	addi	a5,sp,112
    57e0:	08210693          	addi	a3,sp,130
    57e4:	0007d703          	lhu	a4,0(a5)
    57e8:	00278793          	addi	a5,a5,2
    57ec:	160710e3          	bnez	a4,614c <_ldtoa_r+0xf48>
    57f0:	fed79ae3          	bne	a5,a3,57e4 <_ldtoa_r+0x5e0>
    57f4:	00c12703          	lw	a4,12(sp)
    57f8:	000027b7          	lui	a5,0x2
    57fc:	70f78793          	addi	a5,a5,1807 # 270f <_svfprintf_r+0x1adb>
    5800:	00f72023          	sw	a5,0(a4)
    5804:	0e00006f          	j	58e4 <_ldtoa_r+0x6e0>
    5808:	1bc15583          	lhu	a1,444(sp)
    580c:	13610993          	addi	s3,sp,310
    5810:	13710793          	addi	a5,sp,311
    5814:	00400713          	li	a4,4
    5818:	04b75863          	bge	a4,a1,5868 <_ldtoa_r+0x664>
    581c:	00500713          	li	a4,5
    5820:	16e58ae3          	beq	a1,a4,6194 <_ldtoa_r+0xf90>
    5824:	ffe7c703          	lbu	a4,-2(a5)
    5828:	ffe78593          	addi	a1,a5,-2
    582c:	07f77713          	andi	a4,a4,127
    5830:	0204c663          	bltz	s1,585c <_ldtoa_r+0x658>
    5834:	02e00793          	li	a5,46
    5838:	03800613          	li	a2,56
    583c:	03000513          	li	a0,48
    5840:	0ef708e3          	beq	a4,a5,6130 <_ldtoa_r+0xf2c>
    5844:	0ee670e3          	bgeu	a2,a4,6124 <_ldtoa_r+0xf20>
    5848:	fff5c703          	lbu	a4,-1(a1)
    584c:	00a58023          	sb	a0,0(a1)
    5850:	fff58593          	addi	a1,a1,-1
    5854:	07f77713          	andi	a4,a4,127
    5858:	fe9ff06f          	j	5840 <_ldtoa_r+0x63c>
    585c:	03100713          	li	a4,49
    5860:	fee78f23          	sb	a4,-2(a5)
    5864:	00140413          	addi	s0,s0,1
    5868:	0000f5b7          	lui	a1,0xf
    586c:	00040613          	mv	a2,s0
    5870:	6e858593          	addi	a1,a1,1768 # f6e8 <blanks.1+0x2c>
    5874:	00098513          	mv	a0,s3
    5878:	b44fb0ef          	jal	ra,bbc <sprintf>
    587c:	09000793          	li	a5,144
    5880:	01412703          	lw	a4,20(sp)
    5884:	16f12a23          	sw	a5,372(sp)
    5888:	000087b7          	lui	a5,0x8
    588c:	18812023          	sw	s0,384(sp)
    5890:	fff78793          	addi	a5,a5,-1 # 7fff <_vfiprintf_r+0x17f>
    5894:	f4f704e3          	beq	a4,a5,57dc <_ldtoa_r+0x5d8>
    5898:	00c12683          	lw	a3,12(sp)
    589c:	13414703          	lbu	a4,308(sp)
    58a0:	00140793          	addi	a5,s0,1
    58a4:	00f6a023          	sw	a5,0(a3)
    58a8:	6a070463          	beqz	a4,5f50 <_ldtoa_r+0xd4c>
    58ac:	000d8793          	mv	a5,s11
    58b0:	02e00693          	li	a3,46
    58b4:	30d70e63          	beq	a4,a3,5bd0 <_ldtoa_r+0x9cc>
    58b8:	0017c703          	lbu	a4,1(a5)
    58bc:	00178793          	addi	a5,a5,1
    58c0:	fe071ae3          	bnez	a4,58b4 <_ldtoa_r+0x6b0>
    58c4:	04500693          	li	a3,69
    58c8:	00fde663          	bltu	s11,a5,58d4 <_ldtoa_r+0x6d0>
    58cc:	0140006f          	j	58e0 <_ldtoa_r+0x6dc>
    58d0:	69b78063          	beq	a5,s11,5f50 <_ldtoa_r+0xd4c>
    58d4:	fff7c703          	lbu	a4,-1(a5)
    58d8:	fff78793          	addi	a5,a5,-1
    58dc:	fed71ae3          	bne	a4,a3,58d0 <_ldtoa_r+0x6cc>
    58e0:	00078023          	sb	zero,0(a5)
    58e4:	000d8793          	mv	a5,s11
    58e8:	02000693          	li	a3,32
    58ec:	02d00613          	li	a2,45
    58f0:	0007c703          	lbu	a4,0(a5)
    58f4:	00d70463          	beq	a4,a3,58fc <_ldtoa_r+0x6f8>
    58f8:	00c71663          	bne	a4,a2,5904 <_ldtoa_r+0x700>
    58fc:	00178793          	addi	a5,a5,1
    5900:	ff1ff06f          	j	58f0 <_ldtoa_r+0x6ec>
    5904:	000d8693          	mv	a3,s11
    5908:	0007c703          	lbu	a4,0(a5)
    590c:	00068993          	mv	s3,a3
    5910:	00178793          	addi	a5,a5,1
    5914:	00e68023          	sb	a4,0(a3)
    5918:	00168693          	addi	a3,a3,1
    591c:	fe0716e3          	bnez	a4,5908 <_ldtoa_r+0x704>
    5920:	00200793          	li	a5,2
    5924:	fff9c683          	lbu	a3,-1(s3)
    5928:	28fa0863          	beq	s4,a5,5bb8 <_ldtoa_r+0x9b4>
    592c:	00412783          	lw	a5,4(sp)
    5930:	00040713          	mv	a4,s0
    5934:	00f45463          	bge	s0,a5,593c <_ldtoa_r+0x738>
    5938:	00078713          	mv	a4,a5
    593c:	03000793          	li	a5,48
    5940:	02f69663          	bne	a3,a5,596c <_ldtoa_r+0x768>
    5944:	41b987b3          	sub	a5,s3,s11
    5948:	02f75263          	bge	a4,a5,596c <_ldtoa_r+0x768>
    594c:	03000693          	li	a3,48
    5950:	00c0006f          	j	595c <_ldtoa_r+0x758>
    5954:	41b987b3          	sub	a5,s3,s11
    5958:	00f75a63          	bge	a4,a5,596c <_ldtoa_r+0x768>
    595c:	ffe9c783          	lbu	a5,-2(s3)
    5960:	fe098fa3          	sb	zero,-1(s3)
    5964:	fff98993          	addi	s3,s3,-1
    5968:	fed786e3          	beq	a5,a3,5954 <_ldtoa_r+0x750>
    596c:	00300793          	li	a5,3
    5970:	20fa0063          	beq	s4,a5,5b70 <_ldtoa_r+0x96c>
    5974:	00812783          	lw	a5,8(sp)
    5978:	01700693          	li	a3,23
    597c:	00100713          	li	a4,1
    5980:	00978493          	addi	s1,a5,9
    5984:	00400793          	li	a5,4
    5988:	2296f063          	bgeu	a3,s1,5ba8 <_ldtoa_r+0x9a4>
    598c:	00179793          	slli	a5,a5,0x1
    5990:	01478693          	addi	a3,a5,20
    5994:	00070593          	mv	a1,a4
    5998:	00170713          	addi	a4,a4,1
    599c:	fed4f8e3          	bgeu	s1,a3,598c <_ldtoa_r+0x788>
    59a0:	00012783          	lw	a5,0(sp)
    59a4:	04b7a223          	sw	a1,68(a5)
    59a8:	00012503          	lw	a0,0(sp)
    59ac:	440010ef          	jal	ra,6dec <_Balloc>
    59b0:	00050413          	mv	s0,a0
    59b4:	20050ae3          	beqz	a0,63c8 <_ldtoa_r+0x11c4>
    59b8:	00012783          	lw	a5,0(sp)
    59bc:	000d8593          	mv	a1,s11
    59c0:	04a7a023          	sw	a0,64(a5)
    59c4:	5f8010ef          	jal	ra,6fbc <strcpy>
    59c8:	01012703          	lw	a4,16(sp)
    59cc:	00070863          	beqz	a4,59dc <_ldtoa_r+0x7d8>
    59d0:	41b987b3          	sub	a5,s3,s11
    59d4:	00f407b3          	add	a5,s0,a5
    59d8:	00f72023          	sw	a5,0(a4)
    59dc:	1fc12083          	lw	ra,508(sp)
    59e0:	00040513          	mv	a0,s0
    59e4:	1f812403          	lw	s0,504(sp)
    59e8:	1f412483          	lw	s1,500(sp)
    59ec:	1f012903          	lw	s2,496(sp)
    59f0:	1ec12983          	lw	s3,492(sp)
    59f4:	1e812a03          	lw	s4,488(sp)
    59f8:	1e412a83          	lw	s5,484(sp)
    59fc:	1e012b03          	lw	s6,480(sp)
    5a00:	1dc12b83          	lw	s7,476(sp)
    5a04:	1d812c03          	lw	s8,472(sp)
    5a08:	1d412c83          	lw	s9,468(sp)
    5a0c:	1d012d03          	lw	s10,464(sp)
    5a10:	1cc12d83          	lw	s11,460(sp)
    5a14:	20010113          	addi	sp,sp,512
    5a18:	00008067          	ret
    5a1c:	000086b7          	lui	a3,0x8
    5a20:	fff68693          	addi	a3,a3,-1 # 7fff <_vfiprintf_r+0x17f>
    5a24:	6cdd0a63          	beq	s10,a3,60f8 <_ldtoa_r+0xef4>
    5a28:	09c11683          	lh	a3,156(sp)
    5a2c:	7406d863          	bgez	a3,617c <_ldtoa_r+0xf78>
    5a30:	08c10593          	addi	a1,sp,140
    5a34:	978b8513          	addi	a0,s7,-1672
    5a38:	00e12c23          	sw	a4,24(sp)
    5a3c:	cc4fe0ef          	jal	ra,3f00 <ecmp>
    5a40:	940500e3          	beqz	a0,5380 <_ldtoa_r+0x17c>
    5a44:	01812703          	lw	a4,24(sp)
    5a48:	20054c63          	bltz	a0,5c60 <_ldtoa_r+0xa5c>
    5a4c:	7c0d1063          	bnez	s10,620c <_ldtoa_r+0x1008>
    5a50:	09c11683          	lh	a3,156(sp)
    5a54:	00000413          	li	s0,0
    5a58:	17010b13          	addi	s6,sp,368
    5a5c:	1006cce3          	bltz	a3,6374 <_ldtoa_r+0x1170>
    5a60:	00010d37          	lui	s10,0x10
    5a64:	00070493          	mv	s1,a4
    5a68:	08c10613          	addi	a2,sp,140
    5a6c:	000b0693          	mv	a3,s6
    5a70:	00060593          	mv	a1,a2
    5a74:	964d0513          	addi	a0,s10,-1692 # f964 <etens+0xf0>
    5a78:	abcff0ef          	jal	ra,4d34 <emul>
    5a7c:	09c11783          	lh	a5,156(sp)
    5a80:	fff40413          	addi	s0,s0,-1
    5a84:	fe07d2e3          	bgez	a5,5a68 <_ldtoa_r+0x864>
    5a88:	00048713          	mv	a4,s1
    5a8c:	0e010c13          	addi	s8,sp,224
    5a90:	0f810493          	addi	s1,sp,248
    5a94:	08c10793          	addi	a5,sp,140
    5a98:	000c0613          	mv	a2,s8
    5a9c:	0a010513          	addi	a0,sp,160
    5aa0:	00078693          	mv	a3,a5
    5aa4:	0006a783          	lw	a5,0(a3)
    5aa8:	00468693          	addi	a3,a3,4
    5aac:	00460613          	addi	a2,a2,4
    5ab0:	fef62e23          	sw	a5,-4(a2)
    5ab4:	fea698e3          	bne	a3,a0,5aa4 <_ldtoa_r+0x8a0>
    5ab8:	0a810693          	addi	a3,sp,168
    5abc:	00072783          	lw	a5,0(a4)
    5ac0:	00470713          	addi	a4,a4,4
    5ac4:	00468693          	addi	a3,a3,4
    5ac8:	fef6ae23          	sw	a5,-4(a3)
    5acc:	ff5718e3          	bne	a4,s5,5abc <_ldtoa_r+0x8b8>
    5ad0:	00010d37          	lui	s10,0x10
    5ad4:	0000fcb7          	lui	s9,0xf
    5ad8:	00010db7          	lui	s11,0x10
    5adc:	fffffab7          	lui	s5,0xfffff
    5ae0:	874d0d13          	addi	s10,s10,-1932 # f874 <etens>
    5ae4:	770c8c93          	addi	s9,s9,1904 # f770 <emtens>
    5ae8:	860d8d93          	addi	s11,s11,-1952 # f860 <emtens+0xf0>
    5aec:	00c0006f          	j	5af8 <_ldtoa_r+0x8f4>
    5af0:	014c8c93          	addi	s9,s9,20
    5af4:	014d0d13          	addi	s10,s10,20
    5af8:	000c0593          	mv	a1,s8
    5afc:	978b8513          	addi	a0,s7,-1672
    5b00:	c00fe0ef          	jal	ra,3f00 <ecmp>
    5b04:	04a05863          	blez	a0,5b54 <_ldtoa_r+0x950>
    5b08:	000c0593          	mv	a1,s8
    5b0c:	000c8513          	mv	a0,s9
    5b10:	bf0fe0ef          	jal	ra,3f00 <ecmp>
    5b14:	02054863          	bltz	a0,5b44 <_ldtoa_r+0x940>
    5b18:	000b0693          	mv	a3,s6
    5b1c:	000c0613          	mv	a2,s8
    5b20:	000c0593          	mv	a1,s8
    5b24:	000d0513          	mv	a0,s10
    5b28:	a0cff0ef          	jal	ra,4d34 <emul>
    5b2c:	0a810613          	addi	a2,sp,168
    5b30:	000b0693          	mv	a3,s6
    5b34:	00060593          	mv	a1,a2
    5b38:	000d0513          	mv	a0,s10
    5b3c:	9f8ff0ef          	jal	ra,4d34 <emul>
    5b40:	01540433          	add	s0,s0,s5
    5b44:	01fad793          	srli	a5,s5,0x1f
    5b48:	015787b3          	add	a5,a5,s5
    5b4c:	4017da93          	srai	s5,a5,0x1
    5b50:	fbbc90e3          	bne	s9,s11,5af0 <_ldtoa_r+0x8ec>
    5b54:	0a810613          	addi	a2,sp,168
    5b58:	000b0693          	mv	a3,s6
    5b5c:	978b8593          	addi	a1,s7,-1672
    5b60:	00060513          	mv	a0,a2
    5b64:	c3dfe0ef          	jal	ra,47a0 <ediv>
    5b68:	13410d93          	addi	s11,sp,308
    5b6c:	829ff06f          	j	5394 <_ldtoa_r+0x190>
    5b70:	00412783          	lw	a5,4(sp)
    5b74:	00f40433          	add	s0,s0,a5
    5b78:	54044a63          	bltz	s0,60cc <_ldtoa_r+0xec8>
    5b7c:	00c12783          	lw	a5,12(sp)
    5b80:	00812703          	lw	a4,8(sp)
    5b84:	0007a783          	lw	a5,0(a5)
    5b88:	00f707b3          	add	a5,a4,a5
    5b8c:	00f12423          	sw	a5,8(sp)
    5b90:	00812783          	lw	a5,8(sp)
    5b94:	01700693          	li	a3,23
    5b98:	00100713          	li	a4,1
    5b9c:	00378493          	addi	s1,a5,3
    5ba0:	00400793          	li	a5,4
    5ba4:	de96e4e3          	bltu	a3,s1,598c <_ldtoa_r+0x788>
    5ba8:	00012783          	lw	a5,0(sp)
    5bac:	00000593          	li	a1,0
    5bb0:	0407a223          	sw	zero,68(a5)
    5bb4:	df5ff06f          	j	59a8 <_ldtoa_r+0x7a4>
    5bb8:	03000793          	li	a5,48
    5bbc:	daf69ce3          	bne	a3,a5,5974 <_ldtoa_r+0x770>
    5bc0:	41b987b3          	sub	a5,s3,s11
    5bc4:	00100713          	li	a4,1
    5bc8:	d8f742e3          	blt	a4,a5,594c <_ldtoa_r+0x748>
    5bcc:	da9ff06f          	j	5974 <_ldtoa_r+0x770>
    5bd0:	0007c703          	lbu	a4,0(a5)
    5bd4:	ce0708e3          	beqz	a4,58c4 <_ldtoa_r+0x6c0>
    5bd8:	0017c703          	lbu	a4,1(a5)
    5bdc:	00178793          	addi	a5,a5,1
    5be0:	fee78fa3          	sb	a4,-1(a5)
    5be4:	ce0700e3          	beqz	a4,58c4 <_ldtoa_r+0x6c0>
    5be8:	0017c703          	lbu	a4,1(a5)
    5bec:	00178793          	addi	a5,a5,1
    5bf0:	fee78fa3          	sb	a4,-1(a5)
    5bf4:	fe0712e3          	bnez	a4,5bd8 <_ldtoa_r+0x9d4>
    5bf8:	ccdff06f          	j	58c4 <_ldtoa_r+0x6c0>
    5bfc:	03100713          	li	a4,49
    5c00:	12e10aa3          	sb	a4,309(sp)
    5c04:	02e00713          	li	a4,46
    5c08:	12e10b23          	sb	a4,310(sp)
    5c0c:	00140413          	addi	s0,s0,1
    5c10:	30f05c63          	blez	a5,5f28 <_ldtoa_r+0xd24>
    5c14:	03000793          	li	a5,48
    5c18:	12f10ba3          	sb	a5,311(sp)
    5c1c:	fff48493          	addi	s1,s1,-1
    5c20:	13810993          	addi	s3,sp,312
    5c24:	9a5ff06f          	j	55c8 <_ldtoa_r+0x3c4>
    5c28:	00812703          	lw	a4,8(sp)
    5c2c:	02a00793          	li	a5,42
    5c30:	00e12223          	sw	a4,4(sp)
    5c34:	eae7dc63          	bge	a5,a4,52ec <_ldtoa_r+0xe8>
    5c38:	00f12223          	sw	a5,4(sp)
    5c3c:	eb0ff06f          	j	52ec <_ldtoa_r+0xe8>
    5c40:	00812783          	lw	a5,8(sp)
    5c44:	fff78793          	addi	a5,a5,-1
    5c48:	00078713          	mv	a4,a5
    5c4c:	00f12223          	sw	a5,4(sp)
    5c50:	02a00793          	li	a5,42
    5c54:	e8e7dc63          	bge	a5,a4,52ec <_ldtoa_r+0xe8>
    5c58:	00f12223          	sw	a5,4(sp)
    5c5c:	e90ff06f          	j	52ec <_ldtoa_r+0xe8>
    5c60:	0c410c93          	addi	s9,sp,196
    5c64:	000c8493          	mv	s1,s9
    5c68:	0a010813          	addi	a6,sp,160
    5c6c:	000c8593          	mv	a1,s9
    5c70:	08c10613          	addi	a2,sp,140
    5c74:	00062783          	lw	a5,0(a2)
    5c78:	00460613          	addi	a2,a2,4
    5c7c:	00458593          	addi	a1,a1,4
    5c80:	fef5ae23          	sw	a5,-4(a1)
    5c84:	ff0618e3          	bne	a2,a6,5c74 <_ldtoa_r+0xa70>
    5c88:	00004637          	lui	a2,0x4
    5c8c:	08e60613          	addi	a2,a2,142 # 408e <emdnorm+0x42>
    5c90:	0cc11b23          	sh	a2,214(sp)
    5c94:	00010637          	lui	a2,0x10
    5c98:	91460393          	addi	t2,a2,-1772 # f914 <etens+0xa0>
    5c9c:	0a810693          	addi	a3,sp,168
    5ca0:	00010637          	lui	a2,0x10
    5ca4:	01268313          	addi	t1,a3,18
    5ca8:	97860693          	addi	a3,a2,-1672 # f978 <eone>
    5cac:	00008637          	lui	a2,0x8
    5cb0:	02d12023          	sw	a3,32(sp)
    5cb4:	fff60693          	addi	a3,a2,-1 # 7fff <_vfiprintf_r+0x17f>
    5cb8:	ffffc637          	lui	a2,0xffffc
    5cbc:	00d12c23          	sw	a3,24(sp)
    5cc0:	00260693          	addi	a3,a2,2 # ffffc002 <__ctr0_io_space_begin+0xffffc202>
    5cc4:	0000f637          	lui	a2,0xf
    5cc8:	0e010c13          	addi	s8,sp,224
    5ccc:	01000793          	li	a5,16
    5cd0:	0bc10893          	addi	a7,sp,188
    5cd4:	00d12e23          	sw	a3,28(sp)
    5cd8:	74c60693          	addi	a3,a2,1868 # f74c <bmask>
    5cdc:	03a12423          	sw	s10,40(sp)
    5ce0:	03212623          	sw	s2,44(sp)
    5ce4:	02912823          	sw	s1,48(sp)
    5ce8:	03312c23          	sw	s3,56(sp)
    5cec:	000c0913          	mv	s2,s8
    5cf0:	00000413          	li	s0,0
    5cf4:	000a0c13          	mv	s8,s4
    5cf8:	13410d93          	addi	s11,sp,308
    5cfc:	17010b13          	addi	s6,sp,368
    5d00:	02d12223          	sw	a3,36(sp)
    5d04:	00078d13          	mv	s10,a5
    5d08:	00038493          	mv	s1,t2
    5d0c:	02e12a23          	sw	a4,52(sp)
    5d10:	00030993          	mv	s3,t1
    5d14:	00088a13          	mv	s4,a7
    5d18:	0a810613          	addi	a2,sp,168
    5d1c:	000b0693          	mv	a3,s6
    5d20:	000c8593          	mv	a1,s9
    5d24:	00048513          	mv	a0,s1
    5d28:	a79fe0ef          	jal	ra,47a0 <ediv>
    5d2c:	05c10613          	addi	a2,sp,92
    5d30:	00060713          	mv	a4,a2
    5d34:	0a810793          	addi	a5,sp,168
    5d38:	07010813          	addi	a6,sp,112
    5d3c:	0007a683          	lw	a3,0(a5)
    5d40:	00478793          	addi	a5,a5,4
    5d44:	00470713          	addi	a4,a4,4
    5d48:	fed72e23          	sw	a3,-4(a4)
    5d4c:	fefa18e3          	bne	s4,a5,5d3c <_ldtoa_r+0xb38>
    5d50:	01812783          	lw	a5,24(sp)
    5d54:	06e15503          	lhu	a0,110(sp)
    5d58:	00f57eb3          	and	t4,a0,a5
    5d5c:	01c12783          	lw	a5,28(sp)
    5d60:	00fe8eb3          	add	t4,t4,a5
    5d64:	37d05e63          	blez	t4,60e0 <_ldtoa_r+0xedc>
    5d68:	09000793          	li	a5,144
    5d6c:	41d785b3          	sub	a1,a5,t4
    5d70:	00090713          	mv	a4,s2
    5d74:	05c10793          	addi	a5,sp,92
    5d78:	0007a683          	lw	a3,0(a5)
    5d7c:	00478793          	addi	a5,a5,4
    5d80:	00470713          	addi	a4,a4,4
    5d84:	fed72e23          	sw	a3,-4(a4)
    5d88:	ff0798e3          	bne	a5,a6,5d78 <_ldtoa_r+0xb74>
    5d8c:	06b05863          	blez	a1,5dfc <_ldtoa_r+0xbf8>
    5d90:	00f00793          	li	a5,15
    5d94:	00090713          	mv	a4,s2
    5d98:	02b7de63          	bge	a5,a1,5dd4 <_ldtoa_r+0xbd0>
    5d9c:	08000693          	li	a3,128
    5da0:	41d686b3          	sub	a3,a3,t4
    5da4:	0046d693          	srli	a3,a3,0x4
    5da8:	00168713          	addi	a4,a3,1
    5dac:	00171713          	slli	a4,a4,0x1
    5db0:	00e90733          	add	a4,s2,a4
    5db4:	00090793          	mv	a5,s2
    5db8:	00278793          	addi	a5,a5,2
    5dbc:	fe079f23          	sh	zero,-2(a5)
    5dc0:	fef71ce3          	bne	a4,a5,5db8 <_ldtoa_r+0xbb4>
    5dc4:	08000593          	li	a1,128
    5dc8:	41d585b3          	sub	a1,a1,t4
    5dcc:	00469693          	slli	a3,a3,0x4
    5dd0:	40d585b3          	sub	a1,a1,a3
    5dd4:	02412683          	lw	a3,36(sp)
    5dd8:	00159793          	slli	a5,a1,0x1
    5ddc:	00f687b3          	add	a5,a3,a5
    5de0:	0007d783          	lhu	a5,0(a5)
    5de4:	00075683          	lhu	a3,0(a4)
    5de8:	00f6f7b3          	and	a5,a3,a5
    5dec:	00f71023          	sh	a5,0(a4)
    5df0:	01051513          	slli	a0,a0,0x10
    5df4:	41055513          	srai	a0,a0,0x10
    5df8:	16054463          	bltz	a0,5f60 <_ldtoa_r+0xd5c>
    5dfc:	00090713          	mv	a4,s2
    5e00:	0a810793          	addi	a5,sp,168
    5e04:	0007d603          	lhu	a2,0(a5)
    5e08:	00075683          	lhu	a3,0(a4)
    5e0c:	02d61863          	bne	a2,a3,5e3c <_ldtoa_r+0xc38>
    5e10:	00278793          	addi	a5,a5,2
    5e14:	00270713          	addi	a4,a4,2
    5e18:	ff3796e3          	bne	a5,s3,5e04 <_ldtoa_r+0xc00>
    5e1c:	000c8713          	mv	a4,s9
    5e20:	0a810793          	addi	a5,sp,168
    5e24:	0007a683          	lw	a3,0(a5)
    5e28:	00478793          	addi	a5,a5,4
    5e2c:	00470713          	addi	a4,a4,4
    5e30:	fed72e23          	sw	a3,-4(a4)
    5e34:	fefa18e3          	bne	s4,a5,5e24 <_ldtoa_r+0xc20>
    5e38:	01a40433          	add	s0,s0,s10
    5e3c:	02012783          	lw	a5,32(sp)
    5e40:	01448493          	addi	s1,s1,20
    5e44:	001d5d13          	srli	s10,s10,0x1
    5e48:	ecf498e3          	bne	s1,a5,5d18 <_ldtoa_r+0xb14>
    5e4c:	0d615603          	lhu	a2,214(sp)
    5e50:	02812d03          	lw	s10,40(sp)
    5e54:	ffffc5b7          	lui	a1,0xffffc
    5e58:	f7258593          	addi	a1,a1,-142 # ffffbf72 <__ctr0_io_space_begin+0xffffc172>
    5e5c:	000c0a13          	mv	s4,s8
    5e60:	00b60633          	add	a2,a2,a1
    5e64:	00090c13          	mv	s8,s2
    5e68:	03012483          	lw	s1,48(sp)
    5e6c:	03412703          	lw	a4,52(sp)
    5e70:	03812983          	lw	s3,56(sp)
    5e74:	02c12903          	lw	s2,44(sp)
    5e78:	00cd0633          	add	a2,s10,a2
    5e7c:	0cc11b23          	sh	a2,214(sp)
    5e80:	014c8513          	addi	a0,s9,20
    5e84:	08c10613          	addi	a2,sp,140
    5e88:	0004a783          	lw	a5,0(s1)
    5e8c:	00448493          	addi	s1,s1,4
    5e90:	00460613          	addi	a2,a2,4
    5e94:	fef62e23          	sw	a5,-4(a2)
    5e98:	fe9518e3          	bne	a0,s1,5e88 <_ldtoa_r+0xc84>
    5e9c:	0a810693          	addi	a3,sp,168
    5ea0:	00072783          	lw	a5,0(a4)
    5ea4:	00470713          	addi	a4,a4,4
    5ea8:	00468693          	addi	a3,a3,4
    5eac:	fef6ae23          	sw	a5,-4(a3)
    5eb0:	ff5718e3          	bne	a4,s5,5ea0 <_ldtoa_r+0xc9c>
    5eb4:	00010ab7          	lui	s5,0x10
    5eb8:	00001bb7          	lui	s7,0x1
    5ebc:	874a8a93          	addi	s5,s5,-1932 # f874 <etens>
    5ec0:	00010d37          	lui	s10,0x10
    5ec4:	0140006f          	j	5ed8 <_ldtoa_r+0xcd4>
    5ec8:	964d0793          	addi	a5,s10,-1692 # f964 <etens+0xf0>
    5ecc:	001bdb93          	srli	s7,s7,0x1
    5ed0:	24fa8663          	beq	s5,a5,611c <_ldtoa_r+0xf18>
    5ed4:	014a8a93          	addi	s5,s5,20
    5ed8:	000c8593          	mv	a1,s9
    5edc:	964d0513          	addi	a0,s10,-1692
    5ee0:	820fe0ef          	jal	ra,3f00 <ecmp>
    5ee4:	22a04c63          	bgtz	a0,611c <_ldtoa_r+0xf18>
    5ee8:	000c8593          	mv	a1,s9
    5eec:	000a8513          	mv	a0,s5
    5ef0:	810fe0ef          	jal	ra,3f00 <ecmp>
    5ef4:	fca04ae3          	bgtz	a0,5ec8 <_ldtoa_r+0xcc4>
    5ef8:	000b0693          	mv	a3,s6
    5efc:	000c8613          	mv	a2,s9
    5f00:	000c8593          	mv	a1,s9
    5f04:	000a8513          	mv	a0,s5
    5f08:	899fe0ef          	jal	ra,47a0 <ediv>
    5f0c:	0a810613          	addi	a2,sp,168
    5f10:	000b0693          	mv	a3,s6
    5f14:	00060593          	mv	a1,a2
    5f18:	000a8513          	mv	a0,s5
    5f1c:	e19fe0ef          	jal	ra,4d34 <emul>
    5f20:	01740433          	add	s0,s0,s7
    5f24:	fa5ff06f          	j	5ec8 <_ldtoa_r+0xcc4>
    5f28:	13710993          	addi	s3,sp,311
    5f2c:	00000493          	li	s1,0
    5f30:	92079ce3          	bnez	a5,5868 <_ldtoa_r+0x664>
    5f34:	e94ff06f          	j	55c8 <_ldtoa_r+0x3c4>
    5f38:	00812703          	lw	a4,8(sp)
    5f3c:	02a00793          	li	a5,42
    5f40:	00e12223          	sw	a4,4(sp)
    5f44:	84e7d6e3          	bge	a5,a4,5790 <_ldtoa_r+0x58c>
    5f48:	00f12223          	sw	a5,4(sp)
    5f4c:	845ff06f          	j	5790 <_ldtoa_r+0x58c>
    5f50:	000d8793          	mv	a5,s11
    5f54:	98dff06f          	j	58e0 <_ldtoa_r+0x6dc>
    5f58:	00000613          	li	a2,0
    5f5c:	805ff06f          	j	5760 <_ldtoa_r+0x55c>
    5f60:	00090793          	mv	a5,s2
    5f64:	0140006f          	j	5f78 <_ldtoa_r+0xd74>
    5f68:	00260613          	addi	a2,a2,2
    5f6c:	06e10713          	addi	a4,sp,110
    5f70:	00278793          	addi	a5,a5,2
    5f74:	e8c704e3          	beq	a4,a2,5dfc <_ldtoa_r+0xbf8>
    5f78:	00065683          	lhu	a3,0(a2)
    5f7c:	0007d703          	lhu	a4,0(a5)
    5f80:	fee684e3          	beq	a3,a4,5f68 <_ldtoa_r+0xd64>
    5f84:	0f215783          	lhu	a5,242(sp)
    5f88:	fff7c793          	not	a5,a5
    5f8c:	01179713          	slli	a4,a5,0x11
    5f90:	3a070a63          	beqz	a4,6344 <_ldtoa_r+0x1140>
    5f94:	0fc10593          	addi	a1,sp,252
    5f98:	978b8513          	addi	a0,s7,-1672 # 978 <__hidden___udivsi3+0xc>
    5f9c:	eb1fd0ef          	jal	ra,3e4c <emovi>
    5fa0:	11810593          	addi	a1,sp,280
    5fa4:	00090513          	mv	a0,s2
    5fa8:	ea5fd0ef          	jal	ra,3e4c <emovi>
    5fac:	0fc15783          	lhu	a5,252(sp)
    5fb0:	11a15603          	lhu	a2,282(sp)
    5fb4:	0fe15e83          	lhu	t4,254(sp)
    5fb8:	fff7c793          	not	a5,a5
    5fbc:	0ef11e23          	sh	a5,252(sp)
    5fc0:	40ce85b3          	sub	a1,t4,a2
    5fc4:	00060693          	mv	a3,a2
    5fc8:	06b05e63          	blez	a1,6044 <_ldtoa_r+0xe40>
    5fcc:	11810513          	addi	a0,sp,280
    5fd0:	000d8693          	mv	a3,s11
    5fd4:	13010793          	addi	a5,sp,304
    5fd8:	000d8593          	mv	a1,s11
    5fdc:	00050713          	mv	a4,a0
    5fe0:	00072883          	lw	a7,0(a4)
    5fe4:	00470713          	addi	a4,a4,4
    5fe8:	00458593          	addi	a1,a1,4
    5fec:	ff15ae23          	sw	a7,-4(a1)
    5ff0:	fee798e3          	bne	a5,a4,5fe0 <_ldtoa_r+0xddc>
    5ff4:	0fc10593          	addi	a1,sp,252
    5ff8:	14011623          	sh	zero,332(sp)
    5ffc:	11410713          	addi	a4,sp,276
    6000:	00058793          	mv	a5,a1
    6004:	0007a883          	lw	a7,0(a5)
    6008:	00478793          	addi	a5,a5,4
    600c:	00450513          	addi	a0,a0,4
    6010:	ff152e23          	sw	a7,-4(a0)
    6014:	fef718e3          	bne	a4,a5,6004 <_ldtoa_r+0xe00>
    6018:	12011823          	sh	zero,304(sp)
    601c:	018d8793          	addi	a5,s11,24
    6020:	0006a703          	lw	a4,0(a3)
    6024:	00468693          	addi	a3,a3,4
    6028:	00458593          	addi	a1,a1,4
    602c:	fee5ae23          	sw	a4,-4(a1)
    6030:	fed798e3          	bne	a5,a3,6020 <_ldtoa_r+0xe1c>
    6034:	11a15683          	lhu	a3,282(sp)
    6038:	41d605b3          	sub	a1,a2,t4
    603c:	10011a23          	sh	zero,276(sp)
    6040:	00068613          	mv	a2,a3
    6044:	32058e63          	beqz	a1,6380 <_ldtoa_r+0x117c>
    6048:	02d12e23          	sw	a3,60(sp)
    604c:	f6f00793          	li	a5,-145
    6050:	06f5c663          	blt	a1,a5,60bc <_ldtoa_r+0xeb8>
    6054:	0fc10513          	addi	a0,sp,252
    6058:	c39fd0ef          	jal	ra,3c90 <eshift.part.0>
    605c:	03c12683          	lw	a3,60(sp)
    6060:	00050593          	mv	a1,a0
    6064:	13010793          	addi	a5,sp,304
    6068:	11410713          	addi	a4,sp,276
    606c:	0fc15503          	lhu	a0,252(sp)
    6070:	11815603          	lhu	a2,280(sp)
    6074:	3ac50a63          	beq	a0,a2,6428 <_ldtoa_r+0x1224>
    6078:	00000613          	li	a2,0
    607c:	11a10e93          	addi	t4,sp,282
    6080:	0007d503          	lhu	a0,0(a5)
    6084:	00075883          	lhu	a7,0(a4)
    6088:	ffe78793          	addi	a5,a5,-2
    608c:	ffe70713          	addi	a4,a4,-2
    6090:	41150533          	sub	a0,a0,a7
    6094:	40c50633          	sub	a2,a0,a2
    6098:	01065513          	srli	a0,a2,0x10
    609c:	00c79123          	sh	a2,2(a5)
    60a0:	00157613          	andi	a2,a0,1
    60a4:	fdd79ee3          	bne	a5,t4,6080 <_ldtoa_r+0xe7c>
    60a8:	00100613          	li	a2,1
    60ac:	000b0793          	mv	a5,s6
    60b0:	04000713          	li	a4,64
    60b4:	11810513          	addi	a0,sp,280
    60b8:	f95fd0ef          	jal	ra,404c <emdnorm>
    60bc:	00090593          	mv	a1,s2
    60c0:	11810513          	addi	a0,sp,280
    60c4:	99dfd0ef          	jal	ra,3a60 <emovo.constprop.0>
    60c8:	d35ff06f          	j	5dfc <_ldtoa_r+0xbf8>
    60cc:	00c12783          	lw	a5,12(sp)
    60d0:	12010a23          	sb	zero,308(sp)
    60d4:	000d8993          	mv	s3,s11
    60d8:	0007a023          	sw	zero,0(a5)
    60dc:	ab5ff06f          	j	5b90 <_ldtoa_r+0x98c>
    60e0:	00090793          	mv	a5,s2
    60e4:	00278793          	addi	a5,a5,2
    60e8:	0f410713          	addi	a4,sp,244
    60ec:	fe079f23          	sh	zero,-2(a5)
    60f0:	fee79ae3          	bne	a5,a4,60e4 <_ldtoa_r+0xee0>
    60f4:	cfdff06f          	j	5df0 <_ldtoa_r+0xbec>
    60f8:	13410d93          	addi	s11,sp,308
    60fc:	0e090863          	beqz	s2,61ec <_ldtoa_r+0xfe8>
    6100:	0000f5b7          	lui	a1,0xf
    6104:	6cc58593          	addi	a1,a1,1740 # f6cc <blanks.1+0x10>
    6108:	000d8513          	mv	a0,s11
    610c:	ab1fa0ef          	jal	ra,bbc <sprintf>
    6110:	00002437          	lui	s0,0x2
    6114:	70f40413          	addi	s0,s0,1807 # 270f <_svfprintf_r+0x1adb>
    6118:	f64ff06f          	j	587c <_ldtoa_r+0x678>
    611c:	0f810493          	addi	s1,sp,248
    6120:	a74ff06f          	j	5394 <_ldtoa_r+0x190>
    6124:	00170713          	addi	a4,a4,1
    6128:	00e58023          	sb	a4,0(a1)
    612c:	f3cff06f          	j	5868 <_ldtoa_r+0x664>
    6130:	fff5c783          	lbu	a5,-1(a1)
    6134:	03800713          	li	a4,56
    6138:	0cf77463          	bgeu	a4,a5,6200 <_ldtoa_r+0xffc>
    613c:	03100793          	li	a5,49
    6140:	00140413          	addi	s0,s0,1
    6144:	fef58fa3          	sb	a5,-1(a1)
    6148:	f20ff06f          	j	5868 <_ldtoa_r+0x664>
    614c:	07010793          	addi	a5,sp,112
    6150:	08210693          	addi	a3,sp,130
    6154:	0080006f          	j	615c <_ldtoa_r+0xf58>
    6158:	f4d78063          	beq	a5,a3,5898 <_ldtoa_r+0x694>
    615c:	0007d703          	lhu	a4,0(a5)
    6160:	00278793          	addi	a5,a5,2
    6164:	fe070ae3          	beqz	a4,6158 <_ldtoa_r+0xf54>
    6168:	00c12703          	lw	a4,12(sp)
    616c:	000027b7          	lui	a5,0x2
    6170:	70f78793          	addi	a5,a5,1807 # 270f <_svfprintf_r+0x1adb>
    6174:	00f72023          	sw	a5,0(a4)
    6178:	f6cff06f          	j	58e4 <_ldtoa_r+0x6e0>
    617c:	13410d93          	addi	s11,sp,308
    6180:	0000f5b7          	lui	a1,0xf
    6184:	6e458593          	addi	a1,a1,1764 # f6e4 <blanks.1+0x28>
    6188:	000d8513          	mv	a0,s11
    618c:	a31fa0ef          	jal	ra,bbc <sprintf>
    6190:	f81ff06f          	j	6110 <_ldtoa_r+0xf0c>
    6194:	0a810593          	addi	a1,sp,168
    6198:	08c10513          	addi	a0,sp,140
    619c:	00f12c23          	sw	a5,24(sp)
    61a0:	8c1fd0ef          	jal	ra,3a60 <emovo.constprop.0>
    61a4:	000105b7          	lui	a1,0x10
    61a8:	98c58593          	addi	a1,a1,-1652 # f98c <ezero>
    61ac:	0a810513          	addi	a0,sp,168
    61b0:	d51fd0ef          	jal	ra,3f00 <ecmp>
    61b4:	01812783          	lw	a5,24(sp)
    61b8:	e6051663          	bnez	a0,5824 <_ldtoa_r+0x620>
    61bc:	ea04c663          	bltz	s1,5868 <_ldtoa_r+0x664>
    61c0:	ffe7c703          	lbu	a4,-2(a5)
    61c4:	ffe78593          	addi	a1,a5,-2
    61c8:	fd270613          	addi	a2,a4,-46
    61cc:	00163613          	seqz	a2,a2
    61d0:	fff64613          	not	a2,a2
    61d4:	00c98633          	add	a2,s3,a2
    61d8:	00064603          	lbu	a2,0(a2)
    61dc:	07f77713          	andi	a4,a4,127
    61e0:	00167613          	andi	a2,a2,1
    61e4:	e4061863          	bnez	a2,5834 <_ldtoa_r+0x630>
    61e8:	e80ff06f          	j	5868 <_ldtoa_r+0x664>
    61ec:	0000f5b7          	lui	a1,0xf
    61f0:	6d858593          	addi	a1,a1,1752 # f6d8 <blanks.1+0x1c>
    61f4:	000d8513          	mv	a0,s11
    61f8:	9c5fa0ef          	jal	ra,bbc <sprintf>
    61fc:	f15ff06f          	j	6110 <_ldtoa_r+0xf0c>
    6200:	00178793          	addi	a5,a5,1
    6204:	fef58fa3          	sb	a5,-1(a1)
    6208:	e60ff06f          	j	5868 <_ldtoa_r+0x664>
    620c:	0e010c13          	addi	s8,sp,224
    6210:	000c0593          	mv	a1,s8
    6214:	08c10513          	addi	a0,sp,140
    6218:	00004d37          	lui	s10,0x4
    621c:	00e12e23          	sw	a4,28(sp)
    6220:	00000413          	li	s0,0
    6224:	c29fd0ef          	jal	ra,3e4c <emovi>
    6228:	0f810493          	addi	s1,sp,248
    622c:	0e210b13          	addi	s6,sp,226
    6230:	ffed0d13          	addi	s10,s10,-2 # 3ffe <ecmp+0xfe>
    6234:	0dc10c93          	addi	s9,sp,220
    6238:	fd500d93          	li	s11,-43
    623c:	01212c23          	sw	s2,24(sp)
    6240:	03312023          	sw	s3,32(sp)
    6244:	0f815783          	lhu	a5,248(sp)
    6248:	0077f793          	andi	a5,a5,7
    624c:	0c079863          	bnez	a5,631c <_ldtoa_r+0x1118>
    6250:	0c410993          	addi	s3,sp,196
    6254:	000c0913          	mv	s2,s8
    6258:	00098713          	mv	a4,s3
    625c:	000c0793          	mv	a5,s8
    6260:	0007a683          	lw	a3,0(a5)
    6264:	00478793          	addi	a5,a5,4
    6268:	00470713          	addi	a4,a4,4
    626c:	fed72e23          	sw	a3,-4(a4)
    6270:	fe9798e3          	bne	a5,s1,6260 <_ldtoa_r+0x105c>
    6274:	0c410513          	addi	a0,sp,196
    6278:	0c011e23          	sh	zero,220(sp)
    627c:	e6cfd0ef          	jal	ra,38e8 <eshdn1>
    6280:	0c410513          	addi	a0,sp,196
    6284:	e64fd0ef          	jal	ra,38e8 <eshdn1>
    6288:	00000613          	li	a2,0
    628c:	0dc10693          	addi	a3,sp,220
    6290:	00048713          	mv	a4,s1
    6294:	0006d503          	lhu	a0,0(a3)
    6298:	00075783          	lhu	a5,0(a4)
    629c:	ffe68693          	addi	a3,a3,-2
    62a0:	ffe70713          	addi	a4,a4,-2
    62a4:	00a787b3          	add	a5,a5,a0
    62a8:	00c787b3          	add	a5,a5,a2
    62ac:	0107d613          	srli	a2,a5,0x10
    62b0:	00f69123          	sh	a5,2(a3)
    62b4:	00167613          	andi	a2,a2,1
    62b8:	fd671ee3          	bne	a4,s6,6294 <_ldtoa_r+0x1090>
    62bc:	0c615783          	lhu	a5,198(sp)
    62c0:	0c815703          	lhu	a4,200(sp)
    62c4:	00378793          	addi	a5,a5,3
    62c8:	0cf11323          	sh	a5,198(sp)
    62cc:	02070063          	beqz	a4,62ec <_ldtoa_r+0x10e8>
    62d0:	0c410513          	addi	a0,sp,196
    62d4:	e14fd0ef          	jal	ra,38e8 <eshdn1>
    62d8:	0c615783          	lhu	a5,198(sp)
    62dc:	0c815703          	lhu	a4,200(sp)
    62e0:	00178793          	addi	a5,a5,1
    62e4:	0cf11323          	sh	a5,198(sp)
    62e8:	fe0714e3          	bnez	a4,62d0 <_ldtoa_r+0x10cc>
    62ec:	0dc15783          	lhu	a5,220(sp)
    62f0:	02079663          	bnez	a5,631c <_ldtoa_r+0x1118>
    62f4:	0c615783          	lhu	a5,198(sp)
    62f8:	02fd6263          	bltu	s10,a5,631c <_ldtoa_r+0x1118>
    62fc:	0009a783          	lw	a5,0(s3)
    6300:	00498993          	addi	s3,s3,4
    6304:	00490913          	addi	s2,s2,4
    6308:	fef92e23          	sw	a5,-4(s2)
    630c:	ff9998e3          	bne	s3,s9,62fc <_ldtoa_r+0x10f8>
    6310:	0e011c23          	sh	zero,248(sp)
    6314:	fff40413          	addi	s0,s0,-1
    6318:	f3b416e3          	bne	s0,s11,6244 <_ldtoa_r+0x1040>
    631c:	01c12703          	lw	a4,28(sp)
    6320:	08c10593          	addi	a1,sp,140
    6324:	000c0513          	mv	a0,s8
    6328:	01812903          	lw	s2,24(sp)
    632c:	02012983          	lw	s3,32(sp)
    6330:	00e12c23          	sw	a4,24(sp)
    6334:	f2cfd0ef          	jal	ra,3a60 <emovo.constprop.0>
    6338:	01812703          	lw	a4,24(sp)
    633c:	17010b13          	addi	s6,sp,368
    6340:	f54ff06f          	j	5a94 <_ldtoa_r+0x890>
    6344:	00090793          	mv	a5,s2
    6348:	0f210713          	addi	a4,sp,242
    634c:	0007d683          	lhu	a3,0(a5)
    6350:	00278793          	addi	a5,a5,2
    6354:	aa0694e3          	bnez	a3,5dfc <_ldtoa_r+0xbf8>
    6358:	fee79ae3          	bne	a5,a4,634c <_ldtoa_r+0x1148>
    635c:	00090793          	mv	a5,s2
    6360:	0007d683          	lhu	a3,0(a5)
    6364:	00278793          	addi	a5,a5,2
    6368:	c20696e3          	bnez	a3,5f94 <_ldtoa_r+0xd90>
    636c:	fee79ae3          	bne	a5,a4,6360 <_ldtoa_r+0x115c>
    6370:	a8dff06f          	j	5dfc <_ldtoa_r+0xbf8>
    6374:	0e010c13          	addi	s8,sp,224
    6378:	0f810493          	addi	s1,sp,248
    637c:	f18ff06f          	j	5a94 <_ldtoa_r+0x890>
    6380:	11c10713          	addi	a4,sp,284
    6384:	10010793          	addi	a5,sp,256
    6388:	11610f13          	addi	t5,sp,278
    638c:	0007de83          	lhu	t4,0(a5)
    6390:	00075503          	lhu	a0,0(a4)
    6394:	00278793          	addi	a5,a5,2
    6398:	00270713          	addi	a4,a4,2
    639c:	04ae9663          	bne	t4,a0,63e8 <_ldtoa_r+0x11e4>
    63a0:	ffe796e3          	bne	a5,t5,638c <_ldtoa_r+0x1188>
    63a4:	0fc15703          	lhu	a4,252(sp)
    63a8:	11815783          	lhu	a5,280(sp)
    63ac:	04f70663          	beq	a4,a5,63f8 <_ldtoa_r+0x11f4>
    63b0:	00090793          	mv	a5,s2
    63b4:	0f410713          	addi	a4,sp,244
    63b8:	00278793          	addi	a5,a5,2
    63bc:	fe079f23          	sh	zero,-2(a5)
    63c0:	fee79ce3          	bne	a5,a4,63b8 <_ldtoa_r+0x11b4>
    63c4:	a39ff06f          	j	5dfc <_ldtoa_r+0xbf8>
    63c8:	0000f6b7          	lui	a3,0xf
    63cc:	000015b7          	lui	a1,0x1
    63d0:	0000f537          	lui	a0,0xf
    63d4:	6ec68693          	addi	a3,a3,1772 # f6ec <blanks.1+0x30>
    63d8:	00000613          	li	a2,0
    63dc:	b6e58593          	addi	a1,a1,-1170 # b6e <memcpy+0x156>
    63e0:	70050513          	addi	a0,a0,1792 # f700 <blanks.1+0x44>
    63e4:	789000ef          	jal	ra,736c <__assert_func>
    63e8:	07d56c63          	bltu	a0,t4,6460 <_ldtoa_r+0x125c>
    63ec:	13010793          	addi	a5,sp,304
    63f0:	11410713          	addi	a4,sp,276
    63f4:	c79ff06f          	j	606c <_ldtoa_r+0xe68>
    63f8:	00068793          	mv	a5,a3
    63fc:	00069663          	bnez	a3,6408 <_ldtoa_r+0x1204>
    6400:	11e11703          	lh	a4,286(sp)
    6404:	0c075663          	bgez	a4,64d0 <_ldtoa_r+0x12cc>
    6408:	11a10713          	addi	a4,sp,282
    640c:	13010793          	addi	a5,sp,304
    6410:	00075583          	lhu	a1,0(a4)
    6414:	10059663          	bnez	a1,6520 <_ldtoa_r+0x131c>
    6418:	00270713          	addi	a4,a4,2
    641c:	fee79ae3          	bne	a5,a4,6410 <_ldtoa_r+0x120c>
    6420:	10c11d23          	sh	a2,282(sp)
    6424:	c99ff06f          	j	60bc <_ldtoa_r+0xeb8>
    6428:	00000613          	li	a2,0
    642c:	0fe10e93          	addi	t4,sp,254
    6430:	0007d883          	lhu	a7,0(a5)
    6434:	00075503          	lhu	a0,0(a4)
    6438:	ffe78793          	addi	a5,a5,-2
    643c:	ffe70713          	addi	a4,a4,-2
    6440:	01150533          	add	a0,a0,a7
    6444:	00c50633          	add	a2,a0,a2
    6448:	01065513          	srli	a0,a2,0x10
    644c:	00c79123          	sh	a2,2(a5)
    6450:	00157613          	andi	a2,a0,1
    6454:	fdd71ee3          	bne	a4,t4,6430 <_ldtoa_r+0x122c>
    6458:	00000613          	li	a2,0
    645c:	c51ff06f          	j	60ac <_ldtoa_r+0xea8>
    6460:	11810f13          	addi	t5,sp,280
    6464:	000d8513          	mv	a0,s11
    6468:	13010793          	addi	a5,sp,304
    646c:	000d8613          	mv	a2,s11
    6470:	000f0713          	mv	a4,t5
    6474:	00072883          	lw	a7,0(a4)
    6478:	00470713          	addi	a4,a4,4
    647c:	00460613          	addi	a2,a2,4
    6480:	ff162e23          	sw	a7,-4(a2)
    6484:	fee798e3          	bne	a5,a4,6474 <_ldtoa_r+0x1270>
    6488:	0fc10613          	addi	a2,sp,252
    648c:	14011623          	sh	zero,332(sp)
    6490:	11410713          	addi	a4,sp,276
    6494:	00060e93          	mv	t4,a2
    6498:	000ea883          	lw	a7,0(t4)
    649c:	004e8e93          	addi	t4,t4,4
    64a0:	004f0f13          	addi	t5,t5,4
    64a4:	ff1f2e23          	sw	a7,-4(t5)
    64a8:	ffd718e3          	bne	a4,t4,6498 <_ldtoa_r+0x1294>
    64ac:	12011823          	sh	zero,304(sp)
    64b0:	018d8e93          	addi	t4,s11,24
    64b4:	00052883          	lw	a7,0(a0)
    64b8:	00450513          	addi	a0,a0,4
    64bc:	00460613          	addi	a2,a2,4
    64c0:	ff162e23          	sw	a7,-4(a2)
    64c4:	feae98e3          	bne	t4,a0,64b4 <_ldtoa_r+0x12b0>
    64c8:	10011a23          	sh	zero,276(sp)
    64cc:	ba1ff06f          	j	606c <_ldtoa_r+0xe68>
    64d0:	13010693          	addi	a3,sp,304
    64d4:	11a10e93          	addi	t4,sp,282
    64d8:	0006d703          	lhu	a4,0(a3)
    64dc:	01071613          	slli	a2,a4,0x10
    64e0:	41065613          	srai	a2,a2,0x10
    64e4:	00065463          	bgez	a2,64ec <_ldtoa_r+0x12e8>
    64e8:	0017e793          	ori	a5,a5,1
    64ec:	00171713          	slli	a4,a4,0x1
    64f0:	01071713          	slli	a4,a4,0x10
    64f4:	0027f613          	andi	a2,a5,2
    64f8:	01075713          	srli	a4,a4,0x10
    64fc:	00060463          	beqz	a2,6504 <_ldtoa_r+0x1300>
    6500:	00176713          	ori	a4,a4,1
    6504:	00179793          	slli	a5,a5,0x1
    6508:	00e69023          	sh	a4,0(a3)
    650c:	01079793          	slli	a5,a5,0x10
    6510:	ffe68693          	addi	a3,a3,-2
    6514:	0107d793          	srli	a5,a5,0x10
    6518:	fdd690e3          	bne	a3,t4,64d8 <_ldtoa_r+0x12d4>
    651c:	ba1ff06f          	j	60bc <_ldtoa_r+0xeb8>
    6520:	00168613          	addi	a2,a3,1
    6524:	10c11d23          	sh	a2,282(sp)
    6528:	b95ff06f          	j	60bc <_ldtoa_r+0xeb8>

0000652c <_ldcheck>:
    652c:	00852703          	lw	a4,8(a0)
    6530:	00c52783          	lw	a5,12(a0)
    6534:	00052603          	lw	a2,0(a0)
    6538:	00452683          	lw	a3,4(a0)
    653c:	fc010113          	addi	sp,sp,-64
    6540:	00010513          	mv	a0,sp
    6544:	01410593          	addi	a1,sp,20
    6548:	00e12423          	sw	a4,8(sp)
    654c:	00f12623          	sw	a5,12(sp)
    6550:	02112e23          	sw	ra,60(sp)
    6554:	00c12023          	sw	a2,0(sp)
    6558:	00d12223          	sw	a3,4(sp)
    655c:	8f0fe0ef          	jal	ra,464c <e113toe.isra.0>
    6560:	02615783          	lhu	a5,38(sp)
    6564:	00000513          	li	a0,0
    6568:	fff7c793          	not	a5,a5
    656c:	01179713          	slli	a4,a5,0x11
    6570:	02071063          	bnez	a4,6590 <_ldcheck+0x64>
    6574:	01410793          	addi	a5,sp,20
    6578:	02610693          	addi	a3,sp,38
    657c:	0007d703          	lhu	a4,0(a5)
    6580:	00278793          	addi	a5,a5,2
    6584:	00071c63          	bnez	a4,659c <_ldcheck+0x70>
    6588:	fed79ae3          	bne	a5,a3,657c <_ldcheck+0x50>
    658c:	00200513          	li	a0,2
    6590:	03c12083          	lw	ra,60(sp)
    6594:	04010113          	addi	sp,sp,64
    6598:	00008067          	ret
    659c:	00100513          	li	a0,1
    65a0:	ff1ff06f          	j	6590 <_ldcheck+0x64>

000065a4 <_localeconv_r>:
    65a4:	12018513          	addi	a0,gp,288 # 80000920 <__global_locale+0xf0>
    65a8:	00008067          	ret

000065ac <_malloc_r>:
    65ac:	fd010113          	addi	sp,sp,-48
    65b0:	01312e23          	sw	s3,28(sp)
    65b4:	02112623          	sw	ra,44(sp)
    65b8:	02812423          	sw	s0,40(sp)
    65bc:	02912223          	sw	s1,36(sp)
    65c0:	03212023          	sw	s2,32(sp)
    65c4:	01412c23          	sw	s4,24(sp)
    65c8:	01512a23          	sw	s5,20(sp)
    65cc:	01612823          	sw	s6,16(sp)
    65d0:	01712623          	sw	s7,12(sp)
    65d4:	01812423          	sw	s8,8(sp)
    65d8:	01912223          	sw	s9,4(sp)
    65dc:	00b58793          	addi	a5,a1,11
    65e0:	01600713          	li	a4,22
    65e4:	00050993          	mv	s3,a0
    65e8:	08f76c63          	bltu	a4,a5,6680 <_malloc_r+0xd4>
    65ec:	01000793          	li	a5,16
    65f0:	20b7ea63          	bltu	a5,a1,6804 <_malloc_r+0x258>
    65f4:	7f0000ef          	jal	ra,6de4 <__malloc_lock>
    65f8:	01000493          	li	s1,16
    65fc:	01800793          	li	a5,24
    6600:	00200593          	li	a1,2
    6604:	c2818913          	addi	s2,gp,-984 # 80000428 <__malloc_av_>
    6608:	00f907b3          	add	a5,s2,a5
    660c:	0047a403          	lw	s0,4(a5)
    6610:	ff878713          	addi	a4,a5,-8
    6614:	30e40063          	beq	s0,a4,6914 <_malloc_r+0x368>
    6618:	00442783          	lw	a5,4(s0)
    661c:	00c42683          	lw	a3,12(s0)
    6620:	00842603          	lw	a2,8(s0)
    6624:	ffc7f793          	andi	a5,a5,-4
    6628:	00f407b3          	add	a5,s0,a5
    662c:	0047a703          	lw	a4,4(a5)
    6630:	00d62623          	sw	a3,12(a2)
    6634:	00c6a423          	sw	a2,8(a3)
    6638:	00176713          	ori	a4,a4,1
    663c:	00098513          	mv	a0,s3
    6640:	00e7a223          	sw	a4,4(a5)
    6644:	7a4000ef          	jal	ra,6de8 <__malloc_unlock>
    6648:	00840513          	addi	a0,s0,8
    664c:	02c12083          	lw	ra,44(sp)
    6650:	02812403          	lw	s0,40(sp)
    6654:	02412483          	lw	s1,36(sp)
    6658:	02012903          	lw	s2,32(sp)
    665c:	01c12983          	lw	s3,28(sp)
    6660:	01812a03          	lw	s4,24(sp)
    6664:	01412a83          	lw	s5,20(sp)
    6668:	01012b03          	lw	s6,16(sp)
    666c:	00c12b83          	lw	s7,12(sp)
    6670:	00812c03          	lw	s8,8(sp)
    6674:	00412c83          	lw	s9,4(sp)
    6678:	03010113          	addi	sp,sp,48
    667c:	00008067          	ret
    6680:	ff87f493          	andi	s1,a5,-8
    6684:	1807c063          	bltz	a5,6804 <_malloc_r+0x258>
    6688:	16b4ee63          	bltu	s1,a1,6804 <_malloc_r+0x258>
    668c:	758000ef          	jal	ra,6de4 <__malloc_lock>
    6690:	1f700793          	li	a5,503
    6694:	3897fa63          	bgeu	a5,s1,6a28 <_malloc_r+0x47c>
    6698:	0094d793          	srli	a5,s1,0x9
    669c:	16078c63          	beqz	a5,6814 <_malloc_r+0x268>
    66a0:	00400713          	li	a4,4
    66a4:	2ef76063          	bltu	a4,a5,6984 <_malloc_r+0x3d8>
    66a8:	0064d793          	srli	a5,s1,0x6
    66ac:	03978593          	addi	a1,a5,57
    66b0:	03878513          	addi	a0,a5,56
    66b4:	00359693          	slli	a3,a1,0x3
    66b8:	c2818913          	addi	s2,gp,-984 # 80000428 <__malloc_av_>
    66bc:	00d906b3          	add	a3,s2,a3
    66c0:	0046a403          	lw	s0,4(a3)
    66c4:	ff868693          	addi	a3,a3,-8
    66c8:	02868663          	beq	a3,s0,66f4 <_malloc_r+0x148>
    66cc:	00f00613          	li	a2,15
    66d0:	0100006f          	j	66e0 <_malloc_r+0x134>
    66d4:	22075a63          	bgez	a4,6908 <_malloc_r+0x35c>
    66d8:	00c42403          	lw	s0,12(s0)
    66dc:	00868c63          	beq	a3,s0,66f4 <_malloc_r+0x148>
    66e0:	00442783          	lw	a5,4(s0)
    66e4:	ffc7f793          	andi	a5,a5,-4
    66e8:	40978733          	sub	a4,a5,s1
    66ec:	fee654e3          	bge	a2,a4,66d4 <_malloc_r+0x128>
    66f0:	00050593          	mv	a1,a0
    66f4:	01092403          	lw	s0,16(s2)
    66f8:	c3018813          	addi	a6,gp,-976 # 80000430 <__malloc_av_+0x8>
    66fc:	1d040e63          	beq	s0,a6,68d8 <_malloc_r+0x32c>
    6700:	00442783          	lw	a5,4(s0)
    6704:	00f00693          	li	a3,15
    6708:	ffc7f793          	andi	a5,a5,-4
    670c:	40978733          	sub	a4,a5,s1
    6710:	32e6c263          	blt	a3,a4,6a34 <_malloc_r+0x488>
    6714:	01092a23          	sw	a6,20(s2)
    6718:	01092823          	sw	a6,16(s2)
    671c:	2e075663          	bgez	a4,6a08 <_malloc_r+0x45c>
    6720:	1ff00713          	li	a4,511
    6724:	00492503          	lw	a0,4(s2)
    6728:	1ef76e63          	bltu	a4,a5,6924 <_malloc_r+0x378>
    672c:	ff87f713          	andi	a4,a5,-8
    6730:	00870713          	addi	a4,a4,8
    6734:	00e90733          	add	a4,s2,a4
    6738:	00072683          	lw	a3,0(a4)
    673c:	0057d613          	srli	a2,a5,0x5
    6740:	00100793          	li	a5,1
    6744:	00c797b3          	sll	a5,a5,a2
    6748:	00f56533          	or	a0,a0,a5
    674c:	ff870793          	addi	a5,a4,-8
    6750:	00f42623          	sw	a5,12(s0)
    6754:	00d42423          	sw	a3,8(s0)
    6758:	00a92223          	sw	a0,4(s2)
    675c:	00872023          	sw	s0,0(a4)
    6760:	0086a623          	sw	s0,12(a3)
    6764:	4025d793          	srai	a5,a1,0x2
    6768:	00100613          	li	a2,1
    676c:	00f61633          	sll	a2,a2,a5
    6770:	0ac56a63          	bltu	a0,a2,6824 <_malloc_r+0x278>
    6774:	00a677b3          	and	a5,a2,a0
    6778:	02079463          	bnez	a5,67a0 <_malloc_r+0x1f4>
    677c:	00161613          	slli	a2,a2,0x1
    6780:	ffc5f593          	andi	a1,a1,-4
    6784:	00a677b3          	and	a5,a2,a0
    6788:	00458593          	addi	a1,a1,4
    678c:	00079a63          	bnez	a5,67a0 <_malloc_r+0x1f4>
    6790:	00161613          	slli	a2,a2,0x1
    6794:	00a677b3          	and	a5,a2,a0
    6798:	00458593          	addi	a1,a1,4
    679c:	fe078ae3          	beqz	a5,6790 <_malloc_r+0x1e4>
    67a0:	00f00893          	li	a7,15
    67a4:	00359313          	slli	t1,a1,0x3
    67a8:	00690333          	add	t1,s2,t1
    67ac:	00030513          	mv	a0,t1
    67b0:	00c52783          	lw	a5,12(a0)
    67b4:	00058e13          	mv	t3,a1
    67b8:	1ef50863          	beq	a0,a5,69a8 <_malloc_r+0x3fc>
    67bc:	0047a703          	lw	a4,4(a5)
    67c0:	00078413          	mv	s0,a5
    67c4:	00c7a783          	lw	a5,12(a5)
    67c8:	ffc77713          	andi	a4,a4,-4
    67cc:	409706b3          	sub	a3,a4,s1
    67d0:	1ed8c863          	blt	a7,a3,69c0 <_malloc_r+0x414>
    67d4:	fe06c2e3          	bltz	a3,67b8 <_malloc_r+0x20c>
    67d8:	00e40733          	add	a4,s0,a4
    67dc:	00472683          	lw	a3,4(a4)
    67e0:	00842603          	lw	a2,8(s0)
    67e4:	00098513          	mv	a0,s3
    67e8:	0016e693          	ori	a3,a3,1
    67ec:	00d72223          	sw	a3,4(a4)
    67f0:	00f62623          	sw	a5,12(a2)
    67f4:	00c7a423          	sw	a2,8(a5)
    67f8:	5f0000ef          	jal	ra,6de8 <__malloc_unlock>
    67fc:	00840513          	addi	a0,s0,8
    6800:	e4dff06f          	j	664c <_malloc_r+0xa0>
    6804:	00c00793          	li	a5,12
    6808:	00f9a023          	sw	a5,0(s3)
    680c:	00000513          	li	a0,0
    6810:	e3dff06f          	j	664c <_malloc_r+0xa0>
    6814:	20000693          	li	a3,512
    6818:	04000593          	li	a1,64
    681c:	03f00513          	li	a0,63
    6820:	e99ff06f          	j	66b8 <_malloc_r+0x10c>
    6824:	00892403          	lw	s0,8(s2)
    6828:	00442783          	lw	a5,4(s0)
    682c:	ffc7fb13          	andi	s6,a5,-4
    6830:	009b6863          	bltu	s6,s1,6840 <_malloc_r+0x294>
    6834:	409b0733          	sub	a4,s6,s1
    6838:	00f00793          	li	a5,15
    683c:	0ae7c263          	blt	a5,a4,68e0 <_malloc_r+0x334>
    6840:	1bc1aa83          	lw	s5,444(gp) # 800009bc <__malloc_top_pad>
    6844:	1ac1a703          	lw	a4,428(gp) # 800009ac <__malloc_sbrk_base>
    6848:	fff00793          	li	a5,-1
    684c:	01640a33          	add	s4,s0,s6
    6850:	01548ab3          	add	s5,s1,s5
    6854:	3af70463          	beq	a4,a5,6bfc <_malloc_r+0x650>
    6858:	000017b7          	lui	a5,0x1
    685c:	00f78793          	addi	a5,a5,15 # 100f <_svfprintf_r+0x3db>
    6860:	00fa8ab3          	add	s5,s5,a5
    6864:	fffff7b7          	lui	a5,0xfffff
    6868:	00fafab3          	and	s5,s5,a5
    686c:	000a8593          	mv	a1,s5
    6870:	00098513          	mv	a0,s3
    6874:	6ec000ef          	jal	ra,6f60 <_sbrk_r>
    6878:	fff00793          	li	a5,-1
    687c:	00050b93          	mv	s7,a0
    6880:	20f50463          	beq	a0,a5,6a88 <_malloc_r+0x4dc>
    6884:	21456063          	bltu	a0,s4,6a84 <_malloc_r+0x4d8>
    6888:	23c18c13          	addi	s8,gp,572 # 80000a3c <__malloc_current_mallinfo>
    688c:	000c2583          	lw	a1,0(s8)
    6890:	00ba85b3          	add	a1,s5,a1
    6894:	00bc2023          	sw	a1,0(s8)
    6898:	00058713          	mv	a4,a1
    689c:	28aa1663          	bne	s4,a0,6b28 <_malloc_r+0x57c>
    68a0:	01451793          	slli	a5,a0,0x14
    68a4:	28079263          	bnez	a5,6b28 <_malloc_r+0x57c>
    68a8:	00892b83          	lw	s7,8(s2)
    68ac:	015b07b3          	add	a5,s6,s5
    68b0:	0017e793          	ori	a5,a5,1
    68b4:	00fba223          	sw	a5,4(s7)
    68b8:	1b81a683          	lw	a3,440(gp) # 800009b8 <__malloc_max_sbrked_mem>
    68bc:	00b6f463          	bgeu	a3,a1,68c4 <_malloc_r+0x318>
    68c0:	1ab1ac23          	sw	a1,440(gp) # 800009b8 <__malloc_max_sbrked_mem>
    68c4:	1b41a683          	lw	a3,436(gp) # 800009b4 <__malloc_max_total_mem>
    68c8:	00b6f463          	bgeu	a3,a1,68d0 <_malloc_r+0x324>
    68cc:	1ab1aa23          	sw	a1,436(gp) # 800009b4 <__malloc_max_total_mem>
    68d0:	000b8413          	mv	s0,s7
    68d4:	1bc0006f          	j	6a90 <_malloc_r+0x4e4>
    68d8:	00492503          	lw	a0,4(s2)
    68dc:	e89ff06f          	j	6764 <_malloc_r+0x1b8>
    68e0:	0014e793          	ori	a5,s1,1
    68e4:	00f42223          	sw	a5,4(s0)
    68e8:	009404b3          	add	s1,s0,s1
    68ec:	00992423          	sw	s1,8(s2)
    68f0:	00176713          	ori	a4,a4,1
    68f4:	00098513          	mv	a0,s3
    68f8:	00e4a223          	sw	a4,4(s1)
    68fc:	4ec000ef          	jal	ra,6de8 <__malloc_unlock>
    6900:	00840513          	addi	a0,s0,8
    6904:	d49ff06f          	j	664c <_malloc_r+0xa0>
    6908:	00c42683          	lw	a3,12(s0)
    690c:	00842603          	lw	a2,8(s0)
    6910:	d19ff06f          	j	6628 <_malloc_r+0x7c>
    6914:	00c7a403          	lw	s0,12(a5) # fffff00c <__ctr0_io_space_begin+0xfffff20c>
    6918:	00258593          	addi	a1,a1,2
    691c:	dc878ce3          	beq	a5,s0,66f4 <_malloc_r+0x148>
    6920:	cf9ff06f          	j	6618 <_malloc_r+0x6c>
    6924:	0097d713          	srli	a4,a5,0x9
    6928:	00400693          	li	a3,4
    692c:	14e6f263          	bgeu	a3,a4,6a70 <_malloc_r+0x4c4>
    6930:	01400693          	li	a3,20
    6934:	30e6ea63          	bltu	a3,a4,6c48 <_malloc_r+0x69c>
    6938:	05c70613          	addi	a2,a4,92
    693c:	05b70693          	addi	a3,a4,91
    6940:	00361613          	slli	a2,a2,0x3
    6944:	00c90633          	add	a2,s2,a2
    6948:	00062703          	lw	a4,0(a2)
    694c:	ff860613          	addi	a2,a2,-8
    6950:	00e61863          	bne	a2,a4,6960 <_malloc_r+0x3b4>
    6954:	2b00006f          	j	6c04 <_malloc_r+0x658>
    6958:	00872703          	lw	a4,8(a4)
    695c:	00e60863          	beq	a2,a4,696c <_malloc_r+0x3c0>
    6960:	00472683          	lw	a3,4(a4)
    6964:	ffc6f693          	andi	a3,a3,-4
    6968:	fed7e8e3          	bltu	a5,a3,6958 <_malloc_r+0x3ac>
    696c:	00c72603          	lw	a2,12(a4)
    6970:	00c42623          	sw	a2,12(s0)
    6974:	00e42423          	sw	a4,8(s0)
    6978:	00862423          	sw	s0,8(a2)
    697c:	00872623          	sw	s0,12(a4)
    6980:	de5ff06f          	j	6764 <_malloc_r+0x1b8>
    6984:	01400713          	li	a4,20
    6988:	12f77663          	bgeu	a4,a5,6ab4 <_malloc_r+0x508>
    698c:	05400713          	li	a4,84
    6990:	2cf76a63          	bltu	a4,a5,6c64 <_malloc_r+0x6b8>
    6994:	00c4d793          	srli	a5,s1,0xc
    6998:	06f78593          	addi	a1,a5,111
    699c:	06e78513          	addi	a0,a5,110
    69a0:	00359693          	slli	a3,a1,0x3
    69a4:	d15ff06f          	j	66b8 <_malloc_r+0x10c>
    69a8:	001e0e13          	addi	t3,t3,1
    69ac:	003e7793          	andi	a5,t3,3
    69b0:	00850513          	addi	a0,a0,8
    69b4:	10078e63          	beqz	a5,6ad0 <_malloc_r+0x524>
    69b8:	00c52783          	lw	a5,12(a0)
    69bc:	dfdff06f          	j	67b8 <_malloc_r+0x20c>
    69c0:	00842603          	lw	a2,8(s0)
    69c4:	0014e593          	ori	a1,s1,1
    69c8:	00b42223          	sw	a1,4(s0)
    69cc:	00f62623          	sw	a5,12(a2)
    69d0:	00c7a423          	sw	a2,8(a5)
    69d4:	009404b3          	add	s1,s0,s1
    69d8:	00992a23          	sw	s1,20(s2)
    69dc:	00992823          	sw	s1,16(s2)
    69e0:	0016e793          	ori	a5,a3,1
    69e4:	0104a623          	sw	a6,12(s1)
    69e8:	0104a423          	sw	a6,8(s1)
    69ec:	00f4a223          	sw	a5,4(s1)
    69f0:	00e40733          	add	a4,s0,a4
    69f4:	00098513          	mv	a0,s3
    69f8:	00d72023          	sw	a3,0(a4)
    69fc:	3ec000ef          	jal	ra,6de8 <__malloc_unlock>
    6a00:	00840513          	addi	a0,s0,8
    6a04:	c49ff06f          	j	664c <_malloc_r+0xa0>
    6a08:	00f407b3          	add	a5,s0,a5
    6a0c:	0047a703          	lw	a4,4(a5)
    6a10:	00098513          	mv	a0,s3
    6a14:	00176713          	ori	a4,a4,1
    6a18:	00e7a223          	sw	a4,4(a5)
    6a1c:	3cc000ef          	jal	ra,6de8 <__malloc_unlock>
    6a20:	00840513          	addi	a0,s0,8
    6a24:	c29ff06f          	j	664c <_malloc_r+0xa0>
    6a28:	0034d593          	srli	a1,s1,0x3
    6a2c:	00848793          	addi	a5,s1,8
    6a30:	bd5ff06f          	j	6604 <_malloc_r+0x58>
    6a34:	0014e693          	ori	a3,s1,1
    6a38:	00d42223          	sw	a3,4(s0)
    6a3c:	009404b3          	add	s1,s0,s1
    6a40:	00992a23          	sw	s1,20(s2)
    6a44:	00992823          	sw	s1,16(s2)
    6a48:	00176693          	ori	a3,a4,1
    6a4c:	0104a623          	sw	a6,12(s1)
    6a50:	0104a423          	sw	a6,8(s1)
    6a54:	00d4a223          	sw	a3,4(s1)
    6a58:	00f407b3          	add	a5,s0,a5
    6a5c:	00098513          	mv	a0,s3
    6a60:	00e7a023          	sw	a4,0(a5)
    6a64:	384000ef          	jal	ra,6de8 <__malloc_unlock>
    6a68:	00840513          	addi	a0,s0,8
    6a6c:	be1ff06f          	j	664c <_malloc_r+0xa0>
    6a70:	0067d713          	srli	a4,a5,0x6
    6a74:	03970613          	addi	a2,a4,57
    6a78:	03870693          	addi	a3,a4,56
    6a7c:	00361613          	slli	a2,a2,0x3
    6a80:	ec5ff06f          	j	6944 <_malloc_r+0x398>
    6a84:	09240a63          	beq	s0,s2,6b18 <_malloc_r+0x56c>
    6a88:	00892403          	lw	s0,8(s2)
    6a8c:	00442783          	lw	a5,4(s0)
    6a90:	ffc7f793          	andi	a5,a5,-4
    6a94:	40978733          	sub	a4,a5,s1
    6a98:	0097e663          	bltu	a5,s1,6aa4 <_malloc_r+0x4f8>
    6a9c:	00f00793          	li	a5,15
    6aa0:	e4e7c0e3          	blt	a5,a4,68e0 <_malloc_r+0x334>
    6aa4:	00098513          	mv	a0,s3
    6aa8:	340000ef          	jal	ra,6de8 <__malloc_unlock>
    6aac:	00000513          	li	a0,0
    6ab0:	b9dff06f          	j	664c <_malloc_r+0xa0>
    6ab4:	05c78593          	addi	a1,a5,92
    6ab8:	05b78513          	addi	a0,a5,91
    6abc:	00359693          	slli	a3,a1,0x3
    6ac0:	bf9ff06f          	j	66b8 <_malloc_r+0x10c>
    6ac4:	00832783          	lw	a5,8(t1)
    6ac8:	fff58593          	addi	a1,a1,-1
    6acc:	24679663          	bne	a5,t1,6d18 <_malloc_r+0x76c>
    6ad0:	0035f793          	andi	a5,a1,3
    6ad4:	ff830313          	addi	t1,t1,-8
    6ad8:	fe0796e3          	bnez	a5,6ac4 <_malloc_r+0x518>
    6adc:	00492703          	lw	a4,4(s2)
    6ae0:	fff64793          	not	a5,a2
    6ae4:	00e7f7b3          	and	a5,a5,a4
    6ae8:	00f92223          	sw	a5,4(s2)
    6aec:	00161613          	slli	a2,a2,0x1
    6af0:	d2c7eae3          	bltu	a5,a2,6824 <_malloc_r+0x278>
    6af4:	d20608e3          	beqz	a2,6824 <_malloc_r+0x278>
    6af8:	00f67733          	and	a4,a2,a5
    6afc:	00071a63          	bnez	a4,6b10 <_malloc_r+0x564>
    6b00:	00161613          	slli	a2,a2,0x1
    6b04:	00f67733          	and	a4,a2,a5
    6b08:	004e0e13          	addi	t3,t3,4
    6b0c:	fe070ae3          	beqz	a4,6b00 <_malloc_r+0x554>
    6b10:	000e0593          	mv	a1,t3
    6b14:	c91ff06f          	j	67a4 <_malloc_r+0x1f8>
    6b18:	23c18c13          	addi	s8,gp,572 # 80000a3c <__malloc_current_mallinfo>
    6b1c:	000c2703          	lw	a4,0(s8)
    6b20:	00ea8733          	add	a4,s5,a4
    6b24:	00ec2023          	sw	a4,0(s8)
    6b28:	1ac1a683          	lw	a3,428(gp) # 800009ac <__malloc_sbrk_base>
    6b2c:	fff00793          	li	a5,-1
    6b30:	14f68863          	beq	a3,a5,6c80 <_malloc_r+0x6d4>
    6b34:	414b87b3          	sub	a5,s7,s4
    6b38:	00e787b3          	add	a5,a5,a4
    6b3c:	00fc2023          	sw	a5,0(s8)
    6b40:	007bfc93          	andi	s9,s7,7
    6b44:	0c0c8c63          	beqz	s9,6c1c <_malloc_r+0x670>
    6b48:	00001737          	lui	a4,0x1
    6b4c:	419b8bb3          	sub	s7,s7,s9
    6b50:	00870593          	addi	a1,a4,8 # 1008 <_svfprintf_r+0x3d4>
    6b54:	008b8b93          	addi	s7,s7,8
    6b58:	419585b3          	sub	a1,a1,s9
    6b5c:	015b8ab3          	add	s5,s7,s5
    6b60:	415585b3          	sub	a1,a1,s5
    6b64:	fff70713          	addi	a4,a4,-1
    6b68:	00e5fa33          	and	s4,a1,a4
    6b6c:	000a0593          	mv	a1,s4
    6b70:	00098513          	mv	a0,s3
    6b74:	3ec000ef          	jal	ra,6f60 <_sbrk_r>
    6b78:	fff00793          	li	a5,-1
    6b7c:	14f50863          	beq	a0,a5,6ccc <_malloc_r+0x720>
    6b80:	41750533          	sub	a0,a0,s7
    6b84:	01450ab3          	add	s5,a0,s4
    6b88:	000c2703          	lw	a4,0(s8)
    6b8c:	01792423          	sw	s7,8(s2)
    6b90:	001ae793          	ori	a5,s5,1
    6b94:	00ea05b3          	add	a1,s4,a4
    6b98:	00bc2023          	sw	a1,0(s8)
    6b9c:	00fba223          	sw	a5,4(s7)
    6ba0:	d1240ce3          	beq	s0,s2,68b8 <_malloc_r+0x30c>
    6ba4:	00f00693          	li	a3,15
    6ba8:	0f66f063          	bgeu	a3,s6,6c88 <_malloc_r+0x6dc>
    6bac:	00442703          	lw	a4,4(s0)
    6bb0:	ff4b0793          	addi	a5,s6,-12
    6bb4:	ff87f793          	andi	a5,a5,-8
    6bb8:	00177713          	andi	a4,a4,1
    6bbc:	00f76733          	or	a4,a4,a5
    6bc0:	00e42223          	sw	a4,4(s0)
    6bc4:	00500613          	li	a2,5
    6bc8:	00f40733          	add	a4,s0,a5
    6bcc:	00c72223          	sw	a2,4(a4)
    6bd0:	00c72423          	sw	a2,8(a4)
    6bd4:	00f6e663          	bltu	a3,a5,6be0 <_malloc_r+0x634>
    6bd8:	004ba783          	lw	a5,4(s7)
    6bdc:	cddff06f          	j	68b8 <_malloc_r+0x30c>
    6be0:	00840593          	addi	a1,s0,8
    6be4:	00098513          	mv	a0,s3
    6be8:	a09fc0ef          	jal	ra,35f0 <_free_r>
    6bec:	00892b83          	lw	s7,8(s2)
    6bf0:	000c2583          	lw	a1,0(s8)
    6bf4:	004ba783          	lw	a5,4(s7)
    6bf8:	cc1ff06f          	j	68b8 <_malloc_r+0x30c>
    6bfc:	010a8a93          	addi	s5,s5,16
    6c00:	c6dff06f          	j	686c <_malloc_r+0x2c0>
    6c04:	4026d693          	srai	a3,a3,0x2
    6c08:	00100793          	li	a5,1
    6c0c:	00d797b3          	sll	a5,a5,a3
    6c10:	00f56533          	or	a0,a0,a5
    6c14:	00a92223          	sw	a0,4(s2)
    6c18:	d59ff06f          	j	6970 <_malloc_r+0x3c4>
    6c1c:	015b85b3          	add	a1,s7,s5
    6c20:	40b005b3          	neg	a1,a1
    6c24:	01459593          	slli	a1,a1,0x14
    6c28:	0145da13          	srli	s4,a1,0x14
    6c2c:	000a0593          	mv	a1,s4
    6c30:	00098513          	mv	a0,s3
    6c34:	32c000ef          	jal	ra,6f60 <_sbrk_r>
    6c38:	fff00793          	li	a5,-1
    6c3c:	f4f512e3          	bne	a0,a5,6b80 <_malloc_r+0x5d4>
    6c40:	00000a13          	li	s4,0
    6c44:	f45ff06f          	j	6b88 <_malloc_r+0x5dc>
    6c48:	05400693          	li	a3,84
    6c4c:	04e6e463          	bltu	a3,a4,6c94 <_malloc_r+0x6e8>
    6c50:	00c7d713          	srli	a4,a5,0xc
    6c54:	06f70613          	addi	a2,a4,111
    6c58:	06e70693          	addi	a3,a4,110
    6c5c:	00361613          	slli	a2,a2,0x3
    6c60:	ce5ff06f          	j	6944 <_malloc_r+0x398>
    6c64:	15400713          	li	a4,340
    6c68:	04f76463          	bltu	a4,a5,6cb0 <_malloc_r+0x704>
    6c6c:	00f4d793          	srli	a5,s1,0xf
    6c70:	07878593          	addi	a1,a5,120
    6c74:	07778513          	addi	a0,a5,119
    6c78:	00359693          	slli	a3,a1,0x3
    6c7c:	a3dff06f          	j	66b8 <_malloc_r+0x10c>
    6c80:	1b71a623          	sw	s7,428(gp) # 800009ac <__malloc_sbrk_base>
    6c84:	ebdff06f          	j	6b40 <_malloc_r+0x594>
    6c88:	00100793          	li	a5,1
    6c8c:	00fba223          	sw	a5,4(s7)
    6c90:	e15ff06f          	j	6aa4 <_malloc_r+0x4f8>
    6c94:	15400693          	li	a3,340
    6c98:	04e6e463          	bltu	a3,a4,6ce0 <_malloc_r+0x734>
    6c9c:	00f7d713          	srli	a4,a5,0xf
    6ca0:	07870613          	addi	a2,a4,120
    6ca4:	07770693          	addi	a3,a4,119
    6ca8:	00361613          	slli	a2,a2,0x3
    6cac:	c99ff06f          	j	6944 <_malloc_r+0x398>
    6cb0:	55400713          	li	a4,1364
    6cb4:	04f76463          	bltu	a4,a5,6cfc <_malloc_r+0x750>
    6cb8:	0124d793          	srli	a5,s1,0x12
    6cbc:	07d78593          	addi	a1,a5,125
    6cc0:	07c78513          	addi	a0,a5,124
    6cc4:	00359693          	slli	a3,a1,0x3
    6cc8:	9f1ff06f          	j	66b8 <_malloc_r+0x10c>
    6ccc:	ff8c8c93          	addi	s9,s9,-8
    6cd0:	019a8ab3          	add	s5,s5,s9
    6cd4:	417a8ab3          	sub	s5,s5,s7
    6cd8:	00000a13          	li	s4,0
    6cdc:	eadff06f          	j	6b88 <_malloc_r+0x5dc>
    6ce0:	55400693          	li	a3,1364
    6ce4:	02e6e463          	bltu	a3,a4,6d0c <_malloc_r+0x760>
    6ce8:	0127d713          	srli	a4,a5,0x12
    6cec:	07d70613          	addi	a2,a4,125
    6cf0:	07c70693          	addi	a3,a4,124
    6cf4:	00361613          	slli	a2,a2,0x3
    6cf8:	c4dff06f          	j	6944 <_malloc_r+0x398>
    6cfc:	3f800693          	li	a3,1016
    6d00:	07f00593          	li	a1,127
    6d04:	07e00513          	li	a0,126
    6d08:	9b1ff06f          	j	66b8 <_malloc_r+0x10c>
    6d0c:	3f800613          	li	a2,1016
    6d10:	07e00693          	li	a3,126
    6d14:	c31ff06f          	j	6944 <_malloc_r+0x398>
    6d18:	00492783          	lw	a5,4(s2)
    6d1c:	dd1ff06f          	j	6aec <_malloc_r+0x540>

00006d20 <memchr>:
    6d20:	00357793          	andi	a5,a0,3
    6d24:	0ff5f693          	zext.b	a3,a1
    6d28:	02078e63          	beqz	a5,6d64 <memchr+0x44>
    6d2c:	fff60793          	addi	a5,a2,-1
    6d30:	02060663          	beqz	a2,6d5c <memchr+0x3c>
    6d34:	fff00613          	li	a2,-1
    6d38:	0180006f          	j	6d50 <memchr+0x30>
    6d3c:	00150513          	addi	a0,a0,1
    6d40:	00357713          	andi	a4,a0,3
    6d44:	02070263          	beqz	a4,6d68 <memchr+0x48>
    6d48:	fff78793          	addi	a5,a5,-1
    6d4c:	00c78863          	beq	a5,a2,6d5c <memchr+0x3c>
    6d50:	00054703          	lbu	a4,0(a0)
    6d54:	fed714e3          	bne	a4,a3,6d3c <memchr+0x1c>
    6d58:	00008067          	ret
    6d5c:	00000513          	li	a0,0
    6d60:	00008067          	ret
    6d64:	00060793          	mv	a5,a2
    6d68:	00300713          	li	a4,3
    6d6c:	04f77c63          	bgeu	a4,a5,6dc4 <memchr+0xa4>
    6d70:	0ff5f593          	zext.b	a1,a1
    6d74:	00859713          	slli	a4,a1,0x8
    6d78:	00b705b3          	add	a1,a4,a1
    6d7c:	01059713          	slli	a4,a1,0x10
    6d80:	feff08b7          	lui	a7,0xfeff0
    6d84:	80808837          	lui	a6,0x80808
    6d88:	00e585b3          	add	a1,a1,a4
    6d8c:	eff88893          	addi	a7,a7,-257 # fefefeff <__ctr0_io_space_begin+0xfeff00ff>
    6d90:	08080813          	addi	a6,a6,128 # 80808080 <__ctr0_io_space_begin+0x80808280>
    6d94:	00300313          	li	t1,3
    6d98:	0100006f          	j	6da8 <memchr+0x88>
    6d9c:	ffc78793          	addi	a5,a5,-4
    6da0:	00450513          	addi	a0,a0,4
    6da4:	02f37063          	bgeu	t1,a5,6dc4 <memchr+0xa4>
    6da8:	00052703          	lw	a4,0(a0)
    6dac:	00e5c733          	xor	a4,a1,a4
    6db0:	01170633          	add	a2,a4,a7
    6db4:	fff74713          	not	a4,a4
    6db8:	00e67733          	and	a4,a2,a4
    6dbc:	01077733          	and	a4,a4,a6
    6dc0:	fc070ee3          	beqz	a4,6d9c <memchr+0x7c>
    6dc4:	00f50733          	add	a4,a0,a5
    6dc8:	00079863          	bnez	a5,6dd8 <memchr+0xb8>
    6dcc:	f91ff06f          	j	6d5c <memchr+0x3c>
    6dd0:	00150513          	addi	a0,a0,1
    6dd4:	f8e504e3          	beq	a0,a4,6d5c <memchr+0x3c>
    6dd8:	00054783          	lbu	a5,0(a0)
    6ddc:	fed79ae3          	bne	a5,a3,6dd0 <memchr+0xb0>
    6de0:	00008067          	ret

00006de4 <__malloc_lock>:
    6de4:	00008067          	ret

00006de8 <__malloc_unlock>:
    6de8:	00008067          	ret

00006dec <_Balloc>:
    6dec:	04c52783          	lw	a5,76(a0)
    6df0:	ff010113          	addi	sp,sp,-16
    6df4:	00812423          	sw	s0,8(sp)
    6df8:	00912223          	sw	s1,4(sp)
    6dfc:	00112623          	sw	ra,12(sp)
    6e00:	01212023          	sw	s2,0(sp)
    6e04:	00050413          	mv	s0,a0
    6e08:	00058493          	mv	s1,a1
    6e0c:	02078e63          	beqz	a5,6e48 <_Balloc+0x5c>
    6e10:	00249713          	slli	a4,s1,0x2
    6e14:	00e787b3          	add	a5,a5,a4
    6e18:	0007a503          	lw	a0,0(a5)
    6e1c:	04050663          	beqz	a0,6e68 <_Balloc+0x7c>
    6e20:	00052703          	lw	a4,0(a0)
    6e24:	00e7a023          	sw	a4,0(a5)
    6e28:	00052823          	sw	zero,16(a0)
    6e2c:	00052623          	sw	zero,12(a0)
    6e30:	00c12083          	lw	ra,12(sp)
    6e34:	00812403          	lw	s0,8(sp)
    6e38:	00412483          	lw	s1,4(sp)
    6e3c:	00012903          	lw	s2,0(sp)
    6e40:	01010113          	addi	sp,sp,16
    6e44:	00008067          	ret
    6e48:	02100613          	li	a2,33
    6e4c:	00400593          	li	a1,4
    6e50:	570000ef          	jal	ra,73c0 <_calloc_r>
    6e54:	04a42623          	sw	a0,76(s0)
    6e58:	00050793          	mv	a5,a0
    6e5c:	fa051ae3          	bnez	a0,6e10 <_Balloc+0x24>
    6e60:	00000513          	li	a0,0
    6e64:	fcdff06f          	j	6e30 <_Balloc+0x44>
    6e68:	00100913          	li	s2,1
    6e6c:	00991933          	sll	s2,s2,s1
    6e70:	00590613          	addi	a2,s2,5
    6e74:	00261613          	slli	a2,a2,0x2
    6e78:	00100593          	li	a1,1
    6e7c:	00040513          	mv	a0,s0
    6e80:	540000ef          	jal	ra,73c0 <_calloc_r>
    6e84:	fc050ee3          	beqz	a0,6e60 <_Balloc+0x74>
    6e88:	00952223          	sw	s1,4(a0)
    6e8c:	01252423          	sw	s2,8(a0)
    6e90:	f99ff06f          	j	6e28 <_Balloc+0x3c>

00006e94 <_Bfree>:
    6e94:	02058063          	beqz	a1,6eb4 <_Bfree+0x20>
    6e98:	0045a703          	lw	a4,4(a1)
    6e9c:	04c52783          	lw	a5,76(a0)
    6ea0:	00271713          	slli	a4,a4,0x2
    6ea4:	00e787b3          	add	a5,a5,a4
    6ea8:	0007a703          	lw	a4,0(a5)
    6eac:	00e5a023          	sw	a4,0(a1)
    6eb0:	00b7a023          	sw	a1,0(a5)
    6eb4:	00008067          	ret

00006eb8 <frexp>:
    6eb8:	ff010113          	addi	sp,sp,-16
    6ebc:	00912223          	sw	s1,4(sp)
    6ec0:	800004b7          	lui	s1,0x80000
    6ec4:	00812423          	sw	s0,8(sp)
    6ec8:	00112623          	sw	ra,12(sp)
    6ecc:	fff4c493          	not	s1,s1
    6ed0:	00060413          	mv	s0,a2
    6ed4:	00062023          	sw	zero,0(a2)
    6ed8:	00b4f6b3          	and	a3,s1,a1
    6edc:	7ff00637          	lui	a2,0x7ff00
    6ee0:	00058793          	mv	a5,a1
    6ee4:	00050713          	mv	a4,a0
    6ee8:	02c6fe63          	bgeu	a3,a2,6f24 <frexp+0x6c>
    6eec:	00a6e8b3          	or	a7,a3,a0
    6ef0:	02088a63          	beqz	a7,6f24 <frexp+0x6c>
    6ef4:	00c5f833          	and	a6,a1,a2
    6ef8:	04080463          	beqz	a6,6f40 <frexp+0x88>
    6efc:	00000593          	li	a1,0
    6f00:	4146d693          	srai	a3,a3,0x14
    6f04:	80100637          	lui	a2,0x80100
    6f08:	fff60613          	addi	a2,a2,-1 # 800fffff <__ctr0_io_space_begin+0x801001ff>
    6f0c:	c0268693          	addi	a3,a3,-1022
    6f10:	00c7f7b3          	and	a5,a5,a2
    6f14:	00b686b3          	add	a3,a3,a1
    6f18:	3fe00637          	lui	a2,0x3fe00
    6f1c:	00c7e7b3          	or	a5,a5,a2
    6f20:	00d42023          	sw	a3,0(s0)
    6f24:	00c12083          	lw	ra,12(sp)
    6f28:	00812403          	lw	s0,8(sp)
    6f2c:	00412483          	lw	s1,4(sp)
    6f30:	00070513          	mv	a0,a4
    6f34:	00078593          	mv	a1,a5
    6f38:	01010113          	addi	sp,sp,16
    6f3c:	00008067          	ret
    6f40:	1a41a683          	lw	a3,420(gp) # 800009a4 <__global_locale+0x174>
    6f44:	1a01a603          	lw	a2,416(gp) # 800009a0 <__global_locale+0x170>
    6f48:	6a8040ef          	jal	ra,b5f0 <__muldf3>
    6f4c:	00058793          	mv	a5,a1
    6f50:	00b4f6b3          	and	a3,s1,a1
    6f54:	00050713          	mv	a4,a0
    6f58:	fca00593          	li	a1,-54
    6f5c:	fa5ff06f          	j	6f00 <frexp+0x48>

00006f60 <_sbrk_r>:
    6f60:	ff010113          	addi	sp,sp,-16
    6f64:	00812423          	sw	s0,8(sp)
    6f68:	00912223          	sw	s1,4(sp)
    6f6c:	00050413          	mv	s0,a0
    6f70:	00058513          	mv	a0,a1
    6f74:	00112623          	sw	ra,12(sp)
    6f78:	1c01a023          	sw	zero,448(gp) # 800009c0 <errno>
    6f7c:	27d030ef          	jal	ra,a9f8 <_sbrk>
    6f80:	fff00793          	li	a5,-1
    6f84:	00f50c63          	beq	a0,a5,6f9c <_sbrk_r+0x3c>
    6f88:	00c12083          	lw	ra,12(sp)
    6f8c:	00812403          	lw	s0,8(sp)
    6f90:	00412483          	lw	s1,4(sp)
    6f94:	01010113          	addi	sp,sp,16
    6f98:	00008067          	ret
    6f9c:	1c01a783          	lw	a5,448(gp) # 800009c0 <errno>
    6fa0:	fe0784e3          	beqz	a5,6f88 <_sbrk_r+0x28>
    6fa4:	00c12083          	lw	ra,12(sp)
    6fa8:	00f42023          	sw	a5,0(s0)
    6fac:	00812403          	lw	s0,8(sp)
    6fb0:	00412483          	lw	s1,4(sp)
    6fb4:	01010113          	addi	sp,sp,16
    6fb8:	00008067          	ret

00006fbc <strcpy>:
    6fbc:	00b567b3          	or	a5,a0,a1
    6fc0:	0037f793          	andi	a5,a5,3
    6fc4:	08079263          	bnez	a5,7048 <strcpy+0x8c>
    6fc8:	0005a703          	lw	a4,0(a1)
    6fcc:	7f7f86b7          	lui	a3,0x7f7f8
    6fd0:	f7f68693          	addi	a3,a3,-129 # 7f7f7f7f <__crt0_copy_data_src_begin+0x7f7e81ff>
    6fd4:	00d777b3          	and	a5,a4,a3
    6fd8:	00d787b3          	add	a5,a5,a3
    6fdc:	00e7e7b3          	or	a5,a5,a4
    6fe0:	00d7e7b3          	or	a5,a5,a3
    6fe4:	fff00613          	li	a2,-1
    6fe8:	06c79e63          	bne	a5,a2,7064 <strcpy+0xa8>
    6fec:	00050613          	mv	a2,a0
    6ff0:	fff00813          	li	a6,-1
    6ff4:	00e62023          	sw	a4,0(a2) # 3fe00000 <__crt0_copy_data_src_begin+0x3fdf0280>
    6ff8:	0045a703          	lw	a4,4(a1)
    6ffc:	00458593          	addi	a1,a1,4
    7000:	00460613          	addi	a2,a2,4
    7004:	00d777b3          	and	a5,a4,a3
    7008:	00d787b3          	add	a5,a5,a3
    700c:	00e7e7b3          	or	a5,a5,a4
    7010:	00d7e7b3          	or	a5,a5,a3
    7014:	ff0780e3          	beq	a5,a6,6ff4 <strcpy+0x38>
    7018:	0005c783          	lbu	a5,0(a1)
    701c:	0015c703          	lbu	a4,1(a1)
    7020:	0025c683          	lbu	a3,2(a1)
    7024:	00f60023          	sb	a5,0(a2)
    7028:	00078a63          	beqz	a5,703c <strcpy+0x80>
    702c:	00e600a3          	sb	a4,1(a2)
    7030:	00070663          	beqz	a4,703c <strcpy+0x80>
    7034:	00d60123          	sb	a3,2(a2)
    7038:	00069463          	bnez	a3,7040 <strcpy+0x84>
    703c:	00008067          	ret
    7040:	000601a3          	sb	zero,3(a2)
    7044:	00008067          	ret
    7048:	00050793          	mv	a5,a0
    704c:	0005c703          	lbu	a4,0(a1)
    7050:	00178793          	addi	a5,a5,1
    7054:	00158593          	addi	a1,a1,1
    7058:	fee78fa3          	sb	a4,-1(a5)
    705c:	fe0718e3          	bnez	a4,704c <strcpy+0x90>
    7060:	00008067          	ret
    7064:	00050613          	mv	a2,a0
    7068:	fb1ff06f          	j	7018 <strcpy+0x5c>

0000706c <strlen>:
    706c:	00357793          	andi	a5,a0,3
    7070:	00050713          	mv	a4,a0
    7074:	04079c63          	bnez	a5,70cc <strlen+0x60>
    7078:	7f7f86b7          	lui	a3,0x7f7f8
    707c:	f7f68693          	addi	a3,a3,-129 # 7f7f7f7f <__crt0_copy_data_src_begin+0x7f7e81ff>
    7080:	fff00593          	li	a1,-1
    7084:	00072603          	lw	a2,0(a4)
    7088:	00470713          	addi	a4,a4,4
    708c:	00d677b3          	and	a5,a2,a3
    7090:	00d787b3          	add	a5,a5,a3
    7094:	00c7e7b3          	or	a5,a5,a2
    7098:	00d7e7b3          	or	a5,a5,a3
    709c:	feb784e3          	beq	a5,a1,7084 <strlen+0x18>
    70a0:	ffc74683          	lbu	a3,-4(a4)
    70a4:	40a707b3          	sub	a5,a4,a0
    70a8:	04068463          	beqz	a3,70f0 <strlen+0x84>
    70ac:	ffd74683          	lbu	a3,-3(a4)
    70b0:	02068c63          	beqz	a3,70e8 <strlen+0x7c>
    70b4:	ffe74503          	lbu	a0,-2(a4)
    70b8:	00a03533          	snez	a0,a0
    70bc:	00f50533          	add	a0,a0,a5
    70c0:	ffe50513          	addi	a0,a0,-2
    70c4:	00008067          	ret
    70c8:	fa0688e3          	beqz	a3,7078 <strlen+0xc>
    70cc:	00074783          	lbu	a5,0(a4)
    70d0:	00170713          	addi	a4,a4,1
    70d4:	00377693          	andi	a3,a4,3
    70d8:	fe0798e3          	bnez	a5,70c8 <strlen+0x5c>
    70dc:	40a70733          	sub	a4,a4,a0
    70e0:	fff70513          	addi	a0,a4,-1
    70e4:	00008067          	ret
    70e8:	ffd78513          	addi	a0,a5,-3
    70ec:	00008067          	ret
    70f0:	ffc78513          	addi	a0,a5,-4
    70f4:	00008067          	ret

000070f8 <strncpy>:
    70f8:	00b567b3          	or	a5,a0,a1
    70fc:	0037f793          	andi	a5,a5,3
    7100:	00050713          	mv	a4,a0
    7104:	06079a63          	bnez	a5,7178 <strncpy+0x80>
    7108:	00300793          	li	a5,3
    710c:	06c7f663          	bgeu	a5,a2,7178 <strncpy+0x80>
    7110:	feff0337          	lui	t1,0xfeff0
    7114:	808088b7          	lui	a7,0x80808
    7118:	eff30313          	addi	t1,t1,-257 # fefefeff <__ctr0_io_space_begin+0xfeff00ff>
    711c:	08088893          	addi	a7,a7,128 # 80808080 <__ctr0_io_space_begin+0x80808280>
    7120:	00300e13          	li	t3,3
    7124:	0180006f          	j	713c <strncpy+0x44>
    7128:	00d72023          	sw	a3,0(a4)
    712c:	ffc60613          	addi	a2,a2,-4
    7130:	00470713          	addi	a4,a4,4
    7134:	00458593          	addi	a1,a1,4
    7138:	04ce7063          	bgeu	t3,a2,7178 <strncpy+0x80>
    713c:	0005a683          	lw	a3,0(a1)
    7140:	006687b3          	add	a5,a3,t1
    7144:	fff6c813          	not	a6,a3
    7148:	0107f7b3          	and	a5,a5,a6
    714c:	0117f7b3          	and	a5,a5,a7
    7150:	fc078ce3          	beqz	a5,7128 <strncpy+0x30>
    7154:	00158593          	addi	a1,a1,1
    7158:	00170793          	addi	a5,a4,1
    715c:	02060463          	beqz	a2,7184 <strncpy+0x8c>
    7160:	fff5c683          	lbu	a3,-1(a1)
    7164:	fff60813          	addi	a6,a2,-1
    7168:	fed78fa3          	sb	a3,-1(a5)
    716c:	00068e63          	beqz	a3,7188 <strncpy+0x90>
    7170:	00078713          	mv	a4,a5
    7174:	00080613          	mv	a2,a6
    7178:	00158593          	addi	a1,a1,1
    717c:	00170793          	addi	a5,a4,1
    7180:	fe0610e3          	bnez	a2,7160 <strncpy+0x68>
    7184:	00008067          	ret
    7188:	00c70733          	add	a4,a4,a2
    718c:	00080a63          	beqz	a6,71a0 <strncpy+0xa8>
    7190:	00178793          	addi	a5,a5,1
    7194:	fe078fa3          	sb	zero,-1(a5)
    7198:	fee79ce3          	bne	a5,a4,7190 <strncpy+0x98>
    719c:	00008067          	ret
    71a0:	00008067          	ret

000071a4 <__ssprint_r>:
    71a4:	00862783          	lw	a5,8(a2)
    71a8:	fd010113          	addi	sp,sp,-48
    71ac:	01312e23          	sw	s3,28(sp)
    71b0:	01412c23          	sw	s4,24(sp)
    71b4:	02112623          	sw	ra,44(sp)
    71b8:	02812423          	sw	s0,40(sp)
    71bc:	02912223          	sw	s1,36(sp)
    71c0:	03212023          	sw	s2,32(sp)
    71c4:	01512a23          	sw	s5,20(sp)
    71c8:	01612823          	sw	s6,16(sp)
    71cc:	01712623          	sw	s7,12(sp)
    71d0:	01812423          	sw	s8,8(sp)
    71d4:	00062983          	lw	s3,0(a2)
    71d8:	00060a13          	mv	s4,a2
    71dc:	14078c63          	beqz	a5,7334 <__ssprint_r+0x190>
    71e0:	0085a703          	lw	a4,8(a1)
    71e4:	0005a783          	lw	a5,0(a1)
    71e8:	00050a93          	mv	s5,a0
    71ec:	00058493          	mv	s1,a1
    71f0:	00000b93          	li	s7,0
    71f4:	00000913          	li	s2,0
    71f8:	0e00006f          	j	72d8 <__ssprint_r+0x134>
    71fc:	00c49703          	lh	a4,12(s1) # 8000000c <__ctr0_io_space_begin+0x8000020c>
    7200:	48077693          	andi	a3,a4,1152
    7204:	08068a63          	beqz	a3,7298 <__ssprint_r+0xf4>
    7208:	0144a603          	lw	a2,20(s1)
    720c:	0104a583          	lw	a1,16(s1)
    7210:	00161693          	slli	a3,a2,0x1
    7214:	00c686b3          	add	a3,a3,a2
    7218:	40b78433          	sub	s0,a5,a1
    721c:	01f6db13          	srli	s6,a3,0x1f
    7220:	00db0b33          	add	s6,s6,a3
    7224:	00140793          	addi	a5,s0,1
    7228:	401b5b13          	srai	s6,s6,0x1
    722c:	012787b3          	add	a5,a5,s2
    7230:	000b0613          	mv	a2,s6
    7234:	00fb7663          	bgeu	s6,a5,7240 <__ssprint_r+0x9c>
    7238:	00078b13          	mv	s6,a5
    723c:	00078613          	mv	a2,a5
    7240:	40077713          	andi	a4,a4,1024
    7244:	0a070a63          	beqz	a4,72f8 <__ssprint_r+0x154>
    7248:	00060593          	mv	a1,a2
    724c:	000a8513          	mv	a0,s5
    7250:	b5cff0ef          	jal	ra,65ac <_malloc_r>
    7254:	00050c13          	mv	s8,a0
    7258:	0a050e63          	beqz	a0,7314 <__ssprint_r+0x170>
    725c:	0104a583          	lw	a1,16(s1)
    7260:	00040613          	mv	a2,s0
    7264:	fb4f90ef          	jal	ra,a18 <memcpy>
    7268:	00c4d783          	lhu	a5,12(s1)
    726c:	b7f7f793          	andi	a5,a5,-1153
    7270:	0807e793          	ori	a5,a5,128
    7274:	00f49623          	sh	a5,12(s1)
    7278:	408b07b3          	sub	a5,s6,s0
    727c:	008c0533          	add	a0,s8,s0
    7280:	0164aa23          	sw	s6,20(s1)
    7284:	0184a823          	sw	s8,16(s1)
    7288:	00a4a023          	sw	a0,0(s1)
    728c:	00090b13          	mv	s6,s2
    7290:	00f4a423          	sw	a5,8(s1)
    7294:	00090413          	mv	s0,s2
    7298:	00040613          	mv	a2,s0
    729c:	000b8593          	mv	a1,s7
    72a0:	3a0000ef          	jal	ra,7640 <memmove>
    72a4:	0084a703          	lw	a4,8(s1)
    72a8:	0004a783          	lw	a5,0(s1)
    72ac:	008a2683          	lw	a3,8(s4)
    72b0:	41670733          	sub	a4,a4,s6
    72b4:	008787b3          	add	a5,a5,s0
    72b8:	00e4a423          	sw	a4,8(s1)
    72bc:	00f4a023          	sw	a5,0(s1)
    72c0:	412686b3          	sub	a3,a3,s2
    72c4:	00da2423          	sw	a3,8(s4)
    72c8:	06068663          	beqz	a3,7334 <__ssprint_r+0x190>
    72cc:	0009ab83          	lw	s7,0(s3)
    72d0:	0049a903          	lw	s2,4(s3)
    72d4:	00898993          	addi	s3,s3,8
    72d8:	00070b13          	mv	s6,a4
    72dc:	00078513          	mv	a0,a5
    72e0:	fe0906e3          	beqz	s2,72cc <__ssprint_r+0x128>
    72e4:	00070413          	mv	s0,a4
    72e8:	f0e97ae3          	bgeu	s2,a4,71fc <__ssprint_r+0x58>
    72ec:	00090b13          	mv	s6,s2
    72f0:	00090413          	mv	s0,s2
    72f4:	fa5ff06f          	j	7298 <__ssprint_r+0xf4>
    72f8:	000a8513          	mv	a0,s5
    72fc:	53c000ef          	jal	ra,7838 <_realloc_r>
    7300:	00050c13          	mv	s8,a0
    7304:	f6051ae3          	bnez	a0,7278 <__ssprint_r+0xd4>
    7308:	0104a583          	lw	a1,16(s1)
    730c:	000a8513          	mv	a0,s5
    7310:	ae0fc0ef          	jal	ra,35f0 <_free_r>
    7314:	00c4d783          	lhu	a5,12(s1)
    7318:	00c00713          	li	a4,12
    731c:	00eaa023          	sw	a4,0(s5)
    7320:	0407e793          	ori	a5,a5,64
    7324:	00f49623          	sh	a5,12(s1)
    7328:	000a2423          	sw	zero,8(s4)
    732c:	fff00513          	li	a0,-1
    7330:	0080006f          	j	7338 <__ssprint_r+0x194>
    7334:	00000513          	li	a0,0
    7338:	02c12083          	lw	ra,44(sp)
    733c:	02812403          	lw	s0,40(sp)
    7340:	000a2223          	sw	zero,4(s4)
    7344:	02412483          	lw	s1,36(sp)
    7348:	02012903          	lw	s2,32(sp)
    734c:	01c12983          	lw	s3,28(sp)
    7350:	01812a03          	lw	s4,24(sp)
    7354:	01412a83          	lw	s5,20(sp)
    7358:	01012b03          	lw	s6,16(sp)
    735c:	00c12b83          	lw	s7,12(sp)
    7360:	00812c03          	lw	s8,8(sp)
    7364:	03010113          	addi	sp,sp,48
    7368:	00008067          	ret

0000736c <__assert_func>:
    736c:	1a81a703          	lw	a4,424(gp) # 800009a8 <_impure_ptr>
    7370:	ff010113          	addi	sp,sp,-16
    7374:	00068793          	mv	a5,a3
    7378:	00060813          	mv	a6,a2
    737c:	00112623          	sw	ra,12(sp)
    7380:	00c72883          	lw	a7,12(a4)
    7384:	00050693          	mv	a3,a0
    7388:	00058713          	mv	a4,a1
    738c:	00078613          	mv	a2,a5
    7390:	02080063          	beqz	a6,73b0 <__assert_func+0x44>
    7394:	000107b7          	lui	a5,0x10
    7398:	9a078793          	addi	a5,a5,-1632 # f9a0 <ezero+0x14>
    739c:	000105b7          	lui	a1,0x10
    73a0:	9b058593          	addi	a1,a1,-1616 # f9b0 <ezero+0x24>
    73a4:	00088513          	mv	a0,a7
    73a8:	1dc000ef          	jal	ra,7584 <fiprintf>
    73ac:	03c020ef          	jal	ra,93e8 <abort>
    73b0:	0000f837          	lui	a6,0xf
    73b4:	1a880793          	addi	a5,a6,424 # f1a8 <__etext+0x50>
    73b8:	1a880813          	addi	a6,a6,424
    73bc:	fe1ff06f          	j	739c <__assert_func+0x30>

000073c0 <_calloc_r>:
    73c0:	fe010113          	addi	sp,sp,-32
    73c4:	00812c23          	sw	s0,24(sp)
    73c8:	00112e23          	sw	ra,28(sp)
    73cc:	00912a23          	sw	s1,20(sp)
    73d0:	01212823          	sw	s2,16(sp)
    73d4:	01312623          	sw	s3,12(sp)
    73d8:	0105d693          	srli	a3,a1,0x10
    73dc:	00058793          	mv	a5,a1
    73e0:	00050413          	mv	s0,a0
    73e4:	01065713          	srli	a4,a2,0x10
    73e8:	0c069c63          	bnez	a3,74c0 <_calloc_r+0x100>
    73ec:	16071063          	bnez	a4,754c <_calloc_r+0x18c>
    73f0:	01061593          	slli	a1,a2,0x10
    73f4:	01079513          	slli	a0,a5,0x10
    73f8:	0105d593          	srli	a1,a1,0x10
    73fc:	01055513          	srli	a0,a0,0x10
    7400:	d40f90ef          	jal	ra,940 <__mulsi3>
    7404:	00050593          	mv	a1,a0
    7408:	00040513          	mv	a0,s0
    740c:	9a0ff0ef          	jal	ra,65ac <_malloc_r>
    7410:	00050413          	mv	s0,a0
    7414:	10050a63          	beqz	a0,7528 <_calloc_r+0x168>
    7418:	ffc52603          	lw	a2,-4(a0)
    741c:	02400713          	li	a4,36
    7420:	ffc67613          	andi	a2,a2,-4
    7424:	ffc60613          	addi	a2,a2,-4
    7428:	04c76e63          	bltu	a4,a2,7484 <_calloc_r+0xc4>
    742c:	01300693          	li	a3,19
    7430:	00050793          	mv	a5,a0
    7434:	02c6f263          	bgeu	a3,a2,7458 <_calloc_r+0x98>
    7438:	00052023          	sw	zero,0(a0)
    743c:	00052223          	sw	zero,4(a0)
    7440:	01b00793          	li	a5,27
    7444:	06c7f463          	bgeu	a5,a2,74ac <_calloc_r+0xec>
    7448:	00052423          	sw	zero,8(a0)
    744c:	00052623          	sw	zero,12(a0)
    7450:	01050793          	addi	a5,a0,16
    7454:	10e60263          	beq	a2,a4,7558 <_calloc_r+0x198>
    7458:	0007a023          	sw	zero,0(a5)
    745c:	0007a223          	sw	zero,4(a5)
    7460:	0007a423          	sw	zero,8(a5)
    7464:	01c12083          	lw	ra,28(sp)
    7468:	00040513          	mv	a0,s0
    746c:	01812403          	lw	s0,24(sp)
    7470:	01412483          	lw	s1,20(sp)
    7474:	01012903          	lw	s2,16(sp)
    7478:	00c12983          	lw	s3,12(sp)
    747c:	02010113          	addi	sp,sp,32
    7480:	00008067          	ret
    7484:	00000593          	li	a1,0
    7488:	2d4000ef          	jal	ra,775c <memset>
    748c:	01c12083          	lw	ra,28(sp)
    7490:	00040513          	mv	a0,s0
    7494:	01812403          	lw	s0,24(sp)
    7498:	01412483          	lw	s1,20(sp)
    749c:	01012903          	lw	s2,16(sp)
    74a0:	00c12983          	lw	s3,12(sp)
    74a4:	02010113          	addi	sp,sp,32
    74a8:	00008067          	ret
    74ac:	00850793          	addi	a5,a0,8
    74b0:	0007a023          	sw	zero,0(a5)
    74b4:	0007a223          	sw	zero,4(a5)
    74b8:	0007a423          	sw	zero,8(a5)
    74bc:	fa9ff06f          	j	7464 <_calloc_r+0xa4>
    74c0:	0a071463          	bnez	a4,7568 <_calloc_r+0x1a8>
    74c4:	00068913          	mv	s2,a3
    74c8:	00060993          	mv	s3,a2
    74cc:	01079513          	slli	a0,a5,0x10
    74d0:	01061593          	slli	a1,a2,0x10
    74d4:	0105d593          	srli	a1,a1,0x10
    74d8:	01055513          	srli	a0,a0,0x10
    74dc:	c64f90ef          	jal	ra,940 <__mulsi3>
    74e0:	00050493          	mv	s1,a0
    74e4:	01091593          	slli	a1,s2,0x10
    74e8:	01099513          	slli	a0,s3,0x10
    74ec:	0105d593          	srli	a1,a1,0x10
    74f0:	01055513          	srli	a0,a0,0x10
    74f4:	c4cf90ef          	jal	ra,940 <__mulsi3>
    74f8:	0104d793          	srli	a5,s1,0x10
    74fc:	00f505b3          	add	a1,a0,a5
    7500:	0105d793          	srli	a5,a1,0x10
    7504:	06079263          	bnez	a5,7568 <_calloc_r+0x1a8>
    7508:	01049493          	slli	s1,s1,0x10
    750c:	01059593          	slli	a1,a1,0x10
    7510:	0104d493          	srli	s1,s1,0x10
    7514:	00040513          	mv	a0,s0
    7518:	0095e5b3          	or	a1,a1,s1
    751c:	890ff0ef          	jal	ra,65ac <_malloc_r>
    7520:	00050413          	mv	s0,a0
    7524:	ee051ae3          	bnez	a0,7418 <_calloc_r+0x58>
    7528:	00000413          	li	s0,0
    752c:	01c12083          	lw	ra,28(sp)
    7530:	00040513          	mv	a0,s0
    7534:	01812403          	lw	s0,24(sp)
    7538:	01412483          	lw	s1,20(sp)
    753c:	01012903          	lw	s2,16(sp)
    7540:	00c12983          	lw	s3,12(sp)
    7544:	02010113          	addi	sp,sp,32
    7548:	00008067          	ret
    754c:	00070913          	mv	s2,a4
    7550:	00058993          	mv	s3,a1
    7554:	f79ff06f          	j	74cc <_calloc_r+0x10c>
    7558:	00052823          	sw	zero,16(a0)
    755c:	01850793          	addi	a5,a0,24
    7560:	00052a23          	sw	zero,20(a0)
    7564:	ef5ff06f          	j	7458 <_calloc_r+0x98>
    7568:	014000ef          	jal	ra,757c <__errno>
    756c:	00c00793          	li	a5,12
    7570:	00f52023          	sw	a5,0(a0)
    7574:	00000413          	li	s0,0
    7578:	fb5ff06f          	j	752c <_calloc_r+0x16c>

0000757c <__errno>:
    757c:	1a81a503          	lw	a0,424(gp) # 800009a8 <_impure_ptr>
    7580:	00008067          	ret

00007584 <fiprintf>:
    7584:	00050e13          	mv	t3,a0
    7588:	fc010113          	addi	sp,sp,-64
    758c:	1a81a503          	lw	a0,424(gp) # 800009a8 <_impure_ptr>
    7590:	02810313          	addi	t1,sp,40
    7594:	02c12423          	sw	a2,40(sp)
    7598:	02d12623          	sw	a3,44(sp)
    759c:	00058613          	mv	a2,a1
    75a0:	00030693          	mv	a3,t1
    75a4:	000e0593          	mv	a1,t3
    75a8:	00112e23          	sw	ra,28(sp)
    75ac:	02e12823          	sw	a4,48(sp)
    75b0:	02f12a23          	sw	a5,52(sp)
    75b4:	03012c23          	sw	a6,56(sp)
    75b8:	03112e23          	sw	a7,60(sp)
    75bc:	00612623          	sw	t1,12(sp)
    75c0:	0c1000ef          	jal	ra,7e80 <_vfiprintf_r>
    75c4:	01c12083          	lw	ra,28(sp)
    75c8:	04010113          	addi	sp,sp,64
    75cc:	00008067          	ret

000075d0 <__locale_mb_cur_max>:
    75d0:	1581c503          	lbu	a0,344(gp) # 80000958 <__global_locale+0x128>
    75d4:	00008067          	ret

000075d8 <__ascii_mbtowc>:
    75d8:	02058063          	beqz	a1,75f8 <__ascii_mbtowc+0x20>
    75dc:	04060263          	beqz	a2,7620 <__ascii_mbtowc+0x48>
    75e0:	04068863          	beqz	a3,7630 <__ascii_mbtowc+0x58>
    75e4:	00064783          	lbu	a5,0(a2)
    75e8:	00f5a023          	sw	a5,0(a1)
    75ec:	00064503          	lbu	a0,0(a2)
    75f0:	00a03533          	snez	a0,a0
    75f4:	00008067          	ret
    75f8:	ff010113          	addi	sp,sp,-16
    75fc:	00c10593          	addi	a1,sp,12
    7600:	02060463          	beqz	a2,7628 <__ascii_mbtowc+0x50>
    7604:	02068a63          	beqz	a3,7638 <__ascii_mbtowc+0x60>
    7608:	00064783          	lbu	a5,0(a2)
    760c:	00f5a023          	sw	a5,0(a1)
    7610:	00064503          	lbu	a0,0(a2)
    7614:	00a03533          	snez	a0,a0
    7618:	01010113          	addi	sp,sp,16
    761c:	00008067          	ret
    7620:	00000513          	li	a0,0
    7624:	00008067          	ret
    7628:	00000513          	li	a0,0
    762c:	fedff06f          	j	7618 <__ascii_mbtowc+0x40>
    7630:	ffe00513          	li	a0,-2
    7634:	00008067          	ret
    7638:	ffe00513          	li	a0,-2
    763c:	fddff06f          	j	7618 <__ascii_mbtowc+0x40>

00007640 <memmove>:
    7640:	02a5f663          	bgeu	a1,a0,766c <memmove+0x2c>
    7644:	00c58733          	add	a4,a1,a2
    7648:	02e57263          	bgeu	a0,a4,766c <memmove+0x2c>
    764c:	00c507b3          	add	a5,a0,a2
    7650:	04060663          	beqz	a2,769c <memmove+0x5c>
    7654:	fff74683          	lbu	a3,-1(a4)
    7658:	fff78793          	addi	a5,a5,-1
    765c:	fff70713          	addi	a4,a4,-1
    7660:	00d78023          	sb	a3,0(a5)
    7664:	fef518e3          	bne	a0,a5,7654 <memmove+0x14>
    7668:	00008067          	ret
    766c:	00f00793          	li	a5,15
    7670:	02c7e863          	bltu	a5,a2,76a0 <memmove+0x60>
    7674:	00050793          	mv	a5,a0
    7678:	fff60693          	addi	a3,a2,-1
    767c:	0c060a63          	beqz	a2,7750 <memmove+0x110>
    7680:	00168693          	addi	a3,a3,1
    7684:	00d786b3          	add	a3,a5,a3
    7688:	0005c703          	lbu	a4,0(a1)
    768c:	00178793          	addi	a5,a5,1
    7690:	00158593          	addi	a1,a1,1
    7694:	fee78fa3          	sb	a4,-1(a5)
    7698:	fed798e3          	bne	a5,a3,7688 <memmove+0x48>
    769c:	00008067          	ret
    76a0:	00b567b3          	or	a5,a0,a1
    76a4:	0037f793          	andi	a5,a5,3
    76a8:	08079e63          	bnez	a5,7744 <memmove+0x104>
    76ac:	ff060893          	addi	a7,a2,-16
    76b0:	ff08f893          	andi	a7,a7,-16
    76b4:	01088893          	addi	a7,a7,16
    76b8:	011507b3          	add	a5,a0,a7
    76bc:	00058693          	mv	a3,a1
    76c0:	00050713          	mv	a4,a0
    76c4:	0006a803          	lw	a6,0(a3)
    76c8:	01068693          	addi	a3,a3,16
    76cc:	01070713          	addi	a4,a4,16
    76d0:	ff072823          	sw	a6,-16(a4)
    76d4:	ff46a803          	lw	a6,-12(a3)
    76d8:	ff072a23          	sw	a6,-12(a4)
    76dc:	ff86a803          	lw	a6,-8(a3)
    76e0:	ff072c23          	sw	a6,-8(a4)
    76e4:	ffc6a803          	lw	a6,-4(a3)
    76e8:	ff072e23          	sw	a6,-4(a4)
    76ec:	fcf71ce3          	bne	a4,a5,76c4 <memmove+0x84>
    76f0:	00c67713          	andi	a4,a2,12
    76f4:	011585b3          	add	a1,a1,a7
    76f8:	00f67813          	andi	a6,a2,15
    76fc:	04070c63          	beqz	a4,7754 <memmove+0x114>
    7700:	00058693          	mv	a3,a1
    7704:	00078713          	mv	a4,a5
    7708:	01078eb3          	add	t4,a5,a6
    770c:	00300e13          	li	t3,3
    7710:	0006a303          	lw	t1,0(a3)
    7714:	00470713          	addi	a4,a4,4
    7718:	40ee88b3          	sub	a7,t4,a4
    771c:	fe672e23          	sw	t1,-4(a4)
    7720:	00468693          	addi	a3,a3,4
    7724:	ff1e66e3          	bltu	t3,a7,7710 <memmove+0xd0>
    7728:	ffc80713          	addi	a4,a6,-4
    772c:	ffc77713          	andi	a4,a4,-4
    7730:	00470713          	addi	a4,a4,4
    7734:	00367613          	andi	a2,a2,3
    7738:	00e787b3          	add	a5,a5,a4
    773c:	00e585b3          	add	a1,a1,a4
    7740:	f39ff06f          	j	7678 <memmove+0x38>
    7744:	fff60693          	addi	a3,a2,-1
    7748:	00050793          	mv	a5,a0
    774c:	f35ff06f          	j	7680 <memmove+0x40>
    7750:	00008067          	ret
    7754:	00080613          	mv	a2,a6
    7758:	f21ff06f          	j	7678 <memmove+0x38>

0000775c <memset>:
    775c:	00f00313          	li	t1,15
    7760:	00050713          	mv	a4,a0
    7764:	02c37e63          	bgeu	t1,a2,77a0 <memset+0x44>
    7768:	00f77793          	andi	a5,a4,15
    776c:	0a079063          	bnez	a5,780c <memset+0xb0>
    7770:	08059263          	bnez	a1,77f4 <memset+0x98>
    7774:	ff067693          	andi	a3,a2,-16
    7778:	00f67613          	andi	a2,a2,15
    777c:	00e686b3          	add	a3,a3,a4
    7780:	00b72023          	sw	a1,0(a4)
    7784:	00b72223          	sw	a1,4(a4)
    7788:	00b72423          	sw	a1,8(a4)
    778c:	00b72623          	sw	a1,12(a4)
    7790:	01070713          	addi	a4,a4,16
    7794:	fed766e3          	bltu	a4,a3,7780 <memset+0x24>
    7798:	00061463          	bnez	a2,77a0 <memset+0x44>
    779c:	00008067          	ret
    77a0:	40c306b3          	sub	a3,t1,a2
    77a4:	00269693          	slli	a3,a3,0x2
    77a8:	00000297          	auipc	t0,0x0
    77ac:	005686b3          	add	a3,a3,t0
    77b0:	00c68067          	jr	12(a3)
    77b4:	00b70723          	sb	a1,14(a4)
    77b8:	00b706a3          	sb	a1,13(a4)
    77bc:	00b70623          	sb	a1,12(a4)
    77c0:	00b705a3          	sb	a1,11(a4)
    77c4:	00b70523          	sb	a1,10(a4)
    77c8:	00b704a3          	sb	a1,9(a4)
    77cc:	00b70423          	sb	a1,8(a4)
    77d0:	00b703a3          	sb	a1,7(a4)
    77d4:	00b70323          	sb	a1,6(a4)
    77d8:	00b702a3          	sb	a1,5(a4)
    77dc:	00b70223          	sb	a1,4(a4)
    77e0:	00b701a3          	sb	a1,3(a4)
    77e4:	00b70123          	sb	a1,2(a4)
    77e8:	00b700a3          	sb	a1,1(a4)
    77ec:	00b70023          	sb	a1,0(a4)
    77f0:	00008067          	ret
    77f4:	0ff5f593          	zext.b	a1,a1
    77f8:	00859693          	slli	a3,a1,0x8
    77fc:	00d5e5b3          	or	a1,a1,a3
    7800:	01059693          	slli	a3,a1,0x10
    7804:	00d5e5b3          	or	a1,a1,a3
    7808:	f6dff06f          	j	7774 <memset+0x18>
    780c:	00279693          	slli	a3,a5,0x2
    7810:	00000297          	auipc	t0,0x0
    7814:	005686b3          	add	a3,a3,t0
    7818:	00008293          	mv	t0,ra
    781c:	fa0680e7          	jalr	-96(a3)
    7820:	00028093          	mv	ra,t0
    7824:	ff078793          	addi	a5,a5,-16
    7828:	40f70733          	sub	a4,a4,a5
    782c:	00f60633          	add	a2,a2,a5
    7830:	f6c378e3          	bgeu	t1,a2,77a0 <memset+0x44>
    7834:	f3dff06f          	j	7770 <memset+0x14>

00007838 <_realloc_r>:
    7838:	fd010113          	addi	sp,sp,-48
    783c:	02912223          	sw	s1,36(sp)
    7840:	02112623          	sw	ra,44(sp)
    7844:	02812423          	sw	s0,40(sp)
    7848:	03212023          	sw	s2,32(sp)
    784c:	01312e23          	sw	s3,28(sp)
    7850:	01412c23          	sw	s4,24(sp)
    7854:	01512a23          	sw	s5,20(sp)
    7858:	01612823          	sw	s6,16(sp)
    785c:	01712623          	sw	s7,12(sp)
    7860:	01812423          	sw	s8,8(sp)
    7864:	00060493          	mv	s1,a2
    7868:	1c058063          	beqz	a1,7a28 <_realloc_r+0x1f0>
    786c:	00058413          	mv	s0,a1
    7870:	00050913          	mv	s2,a0
    7874:	d70ff0ef          	jal	ra,6de4 <__malloc_lock>
    7878:	ffc42703          	lw	a4,-4(s0)
    787c:	00b48793          	addi	a5,s1,11
    7880:	01600693          	li	a3,22
    7884:	ff840a93          	addi	s5,s0,-8
    7888:	ffc77993          	andi	s3,a4,-4
    788c:	0ef6f463          	bgeu	a3,a5,7974 <_realloc_r+0x13c>
    7890:	ff87fa13          	andi	s4,a5,-8
    7894:	0e07c463          	bltz	a5,797c <_realloc_r+0x144>
    7898:	0e9a6263          	bltu	s4,s1,797c <_realloc_r+0x144>
    789c:	1149d263          	bge	s3,s4,79a0 <_realloc_r+0x168>
    78a0:	c2818c13          	addi	s8,gp,-984 # 80000428 <__malloc_av_>
    78a4:	008c2603          	lw	a2,8(s8)
    78a8:	013a86b3          	add	a3,s5,s3
    78ac:	0046a783          	lw	a5,4(a3)
    78b0:	1cd60e63          	beq	a2,a3,7a8c <_realloc_r+0x254>
    78b4:	ffe7f613          	andi	a2,a5,-2
    78b8:	00c68633          	add	a2,a3,a2
    78bc:	00462603          	lw	a2,4(a2)
    78c0:	00167613          	andi	a2,a2,1
    78c4:	14061463          	bnez	a2,7a0c <_realloc_r+0x1d4>
    78c8:	ffc7f793          	andi	a5,a5,-4
    78cc:	00f98633          	add	a2,s3,a5
    78d0:	0b465e63          	bge	a2,s4,798c <_realloc_r+0x154>
    78d4:	00177713          	andi	a4,a4,1
    78d8:	02071463          	bnez	a4,7900 <_realloc_r+0xc8>
    78dc:	ff842b83          	lw	s7,-8(s0)
    78e0:	417a8bb3          	sub	s7,s5,s7
    78e4:	004ba703          	lw	a4,4(s7)
    78e8:	ffc77713          	andi	a4,a4,-4
    78ec:	00e787b3          	add	a5,a5,a4
    78f0:	01378b33          	add	s6,a5,s3
    78f4:	334b5463          	bge	s6,s4,7c1c <_realloc_r+0x3e4>
    78f8:	00e98b33          	add	s6,s3,a4
    78fc:	294b5663          	bge	s6,s4,7b88 <_realloc_r+0x350>
    7900:	00048593          	mv	a1,s1
    7904:	00090513          	mv	a0,s2
    7908:	ca5fe0ef          	jal	ra,65ac <_malloc_r>
    790c:	00050493          	mv	s1,a0
    7910:	40050263          	beqz	a0,7d14 <_realloc_r+0x4dc>
    7914:	ffc42783          	lw	a5,-4(s0)
    7918:	ff850713          	addi	a4,a0,-8
    791c:	ffe7f793          	andi	a5,a5,-2
    7920:	00fa87b3          	add	a5,s5,a5
    7924:	24e78a63          	beq	a5,a4,7b78 <_realloc_r+0x340>
    7928:	ffc98613          	addi	a2,s3,-4
    792c:	02400793          	li	a5,36
    7930:	2ec7e063          	bltu	a5,a2,7c10 <_realloc_r+0x3d8>
    7934:	01300713          	li	a4,19
    7938:	20c76e63          	bltu	a4,a2,7b54 <_realloc_r+0x31c>
    793c:	00050793          	mv	a5,a0
    7940:	00040713          	mv	a4,s0
    7944:	00072683          	lw	a3,0(a4)
    7948:	00d7a023          	sw	a3,0(a5)
    794c:	00472683          	lw	a3,4(a4)
    7950:	00d7a223          	sw	a3,4(a5)
    7954:	00872703          	lw	a4,8(a4)
    7958:	00e7a423          	sw	a4,8(a5)
    795c:	00090513          	mv	a0,s2
    7960:	00040593          	mv	a1,s0
    7964:	c8dfb0ef          	jal	ra,35f0 <_free_r>
    7968:	00090513          	mv	a0,s2
    796c:	c7cff0ef          	jal	ra,6de8 <__malloc_unlock>
    7970:	0680006f          	j	79d8 <_realloc_r+0x1a0>
    7974:	01000a13          	li	s4,16
    7978:	f29a72e3          	bgeu	s4,s1,789c <_realloc_r+0x64>
    797c:	00c00793          	li	a5,12
    7980:	00f92023          	sw	a5,0(s2)
    7984:	00000493          	li	s1,0
    7988:	0500006f          	j	79d8 <_realloc_r+0x1a0>
    798c:	00c6a783          	lw	a5,12(a3)
    7990:	0086a703          	lw	a4,8(a3)
    7994:	00060993          	mv	s3,a2
    7998:	00f72623          	sw	a5,12(a4)
    799c:	00e7a423          	sw	a4,8(a5)
    79a0:	004aa783          	lw	a5,4(s5)
    79a4:	414986b3          	sub	a3,s3,s4
    79a8:	00f00613          	li	a2,15
    79ac:	0017f793          	andi	a5,a5,1
    79b0:	013a8733          	add	a4,s5,s3
    79b4:	0ad66463          	bltu	a2,a3,7a5c <_realloc_r+0x224>
    79b8:	0137e7b3          	or	a5,a5,s3
    79bc:	00faa223          	sw	a5,4(s5)
    79c0:	00472783          	lw	a5,4(a4)
    79c4:	0017e793          	ori	a5,a5,1
    79c8:	00f72223          	sw	a5,4(a4)
    79cc:	00090513          	mv	a0,s2
    79d0:	c18ff0ef          	jal	ra,6de8 <__malloc_unlock>
    79d4:	00040493          	mv	s1,s0
    79d8:	02c12083          	lw	ra,44(sp)
    79dc:	02812403          	lw	s0,40(sp)
    79e0:	02012903          	lw	s2,32(sp)
    79e4:	01c12983          	lw	s3,28(sp)
    79e8:	01812a03          	lw	s4,24(sp)
    79ec:	01412a83          	lw	s5,20(sp)
    79f0:	01012b03          	lw	s6,16(sp)
    79f4:	00c12b83          	lw	s7,12(sp)
    79f8:	00812c03          	lw	s8,8(sp)
    79fc:	00048513          	mv	a0,s1
    7a00:	02412483          	lw	s1,36(sp)
    7a04:	03010113          	addi	sp,sp,48
    7a08:	00008067          	ret
    7a0c:	00177713          	andi	a4,a4,1
    7a10:	ee0718e3          	bnez	a4,7900 <_realloc_r+0xc8>
    7a14:	ff842b83          	lw	s7,-8(s0)
    7a18:	417a8bb3          	sub	s7,s5,s7
    7a1c:	004ba703          	lw	a4,4(s7)
    7a20:	ffc77713          	andi	a4,a4,-4
    7a24:	ed5ff06f          	j	78f8 <_realloc_r+0xc0>
    7a28:	02812403          	lw	s0,40(sp)
    7a2c:	02c12083          	lw	ra,44(sp)
    7a30:	02412483          	lw	s1,36(sp)
    7a34:	02012903          	lw	s2,32(sp)
    7a38:	01c12983          	lw	s3,28(sp)
    7a3c:	01812a03          	lw	s4,24(sp)
    7a40:	01412a83          	lw	s5,20(sp)
    7a44:	01012b03          	lw	s6,16(sp)
    7a48:	00c12b83          	lw	s7,12(sp)
    7a4c:	00812c03          	lw	s8,8(sp)
    7a50:	00060593          	mv	a1,a2
    7a54:	03010113          	addi	sp,sp,48
    7a58:	b55fe06f          	j	65ac <_malloc_r>
    7a5c:	0147e7b3          	or	a5,a5,s4
    7a60:	00faa223          	sw	a5,4(s5)
    7a64:	014a85b3          	add	a1,s5,s4
    7a68:	0016e693          	ori	a3,a3,1
    7a6c:	00d5a223          	sw	a3,4(a1)
    7a70:	00472783          	lw	a5,4(a4)
    7a74:	00858593          	addi	a1,a1,8
    7a78:	00090513          	mv	a0,s2
    7a7c:	0017e793          	ori	a5,a5,1
    7a80:	00f72223          	sw	a5,4(a4)
    7a84:	b6dfb0ef          	jal	ra,35f0 <_free_r>
    7a88:	f45ff06f          	j	79cc <_realloc_r+0x194>
    7a8c:	ffc7f793          	andi	a5,a5,-4
    7a90:	013786b3          	add	a3,a5,s3
    7a94:	010a0613          	addi	a2,s4,16
    7a98:	22c6de63          	bge	a3,a2,7cd4 <_realloc_r+0x49c>
    7a9c:	00177713          	andi	a4,a4,1
    7aa0:	e60710e3          	bnez	a4,7900 <_realloc_r+0xc8>
    7aa4:	ff842b83          	lw	s7,-8(s0)
    7aa8:	417a8bb3          	sub	s7,s5,s7
    7aac:	004ba703          	lw	a4,4(s7)
    7ab0:	ffc77713          	andi	a4,a4,-4
    7ab4:	00e787b3          	add	a5,a5,a4
    7ab8:	01378b33          	add	s6,a5,s3
    7abc:	e2cb4ee3          	blt	s6,a2,78f8 <_realloc_r+0xc0>
    7ac0:	00cba783          	lw	a5,12(s7)
    7ac4:	008ba703          	lw	a4,8(s7)
    7ac8:	ffc98613          	addi	a2,s3,-4
    7acc:	02400693          	li	a3,36
    7ad0:	00f72623          	sw	a5,12(a4)
    7ad4:	00e7a423          	sw	a4,8(a5)
    7ad8:	008b8493          	addi	s1,s7,8
    7adc:	26c6e263          	bltu	a3,a2,7d40 <_realloc_r+0x508>
    7ae0:	01300713          	li	a4,19
    7ae4:	00048793          	mv	a5,s1
    7ae8:	02c77263          	bgeu	a4,a2,7b0c <_realloc_r+0x2d4>
    7aec:	00042703          	lw	a4,0(s0)
    7af0:	01b00793          	li	a5,27
    7af4:	00eba423          	sw	a4,8(s7)
    7af8:	00442703          	lw	a4,4(s0)
    7afc:	00eba623          	sw	a4,12(s7)
    7b00:	24c7e863          	bltu	a5,a2,7d50 <_realloc_r+0x518>
    7b04:	00840413          	addi	s0,s0,8
    7b08:	010b8793          	addi	a5,s7,16
    7b0c:	00042703          	lw	a4,0(s0)
    7b10:	00e7a023          	sw	a4,0(a5)
    7b14:	00442703          	lw	a4,4(s0)
    7b18:	00e7a223          	sw	a4,4(a5)
    7b1c:	00842703          	lw	a4,8(s0)
    7b20:	00e7a423          	sw	a4,8(a5)
    7b24:	014b8733          	add	a4,s7,s4
    7b28:	414b0b33          	sub	s6,s6,s4
    7b2c:	00ec2423          	sw	a4,8(s8)
    7b30:	001b6793          	ori	a5,s6,1
    7b34:	00f72223          	sw	a5,4(a4)
    7b38:	004ba783          	lw	a5,4(s7)
    7b3c:	00090513          	mv	a0,s2
    7b40:	0017f793          	andi	a5,a5,1
    7b44:	0147e7b3          	or	a5,a5,s4
    7b48:	00fba223          	sw	a5,4(s7)
    7b4c:	a9cff0ef          	jal	ra,6de8 <__malloc_unlock>
    7b50:	e89ff06f          	j	79d8 <_realloc_r+0x1a0>
    7b54:	00042683          	lw	a3,0(s0)
    7b58:	01b00713          	li	a4,27
    7b5c:	00d52023          	sw	a3,0(a0)
    7b60:	00442683          	lw	a3,4(s0)
    7b64:	00d52223          	sw	a3,4(a0)
    7b68:	14c76663          	bltu	a4,a2,7cb4 <_realloc_r+0x47c>
    7b6c:	00840713          	addi	a4,s0,8
    7b70:	00850793          	addi	a5,a0,8
    7b74:	dd1ff06f          	j	7944 <_realloc_r+0x10c>
    7b78:	ffc52783          	lw	a5,-4(a0)
    7b7c:	ffc7f793          	andi	a5,a5,-4
    7b80:	00f989b3          	add	s3,s3,a5
    7b84:	e1dff06f          	j	79a0 <_realloc_r+0x168>
    7b88:	00cba783          	lw	a5,12(s7)
    7b8c:	008ba703          	lw	a4,8(s7)
    7b90:	ffc98613          	addi	a2,s3,-4
    7b94:	02400693          	li	a3,36
    7b98:	00f72623          	sw	a5,12(a4)
    7b9c:	00e7a423          	sw	a4,8(a5)
    7ba0:	008b8493          	addi	s1,s7,8
    7ba4:	10c6e063          	bltu	a3,a2,7ca4 <_realloc_r+0x46c>
    7ba8:	01300713          	li	a4,19
    7bac:	00048793          	mv	a5,s1
    7bb0:	02c77c63          	bgeu	a4,a2,7be8 <_realloc_r+0x3b0>
    7bb4:	00042703          	lw	a4,0(s0)
    7bb8:	01b00793          	li	a5,27
    7bbc:	00eba423          	sw	a4,8(s7)
    7bc0:	00442703          	lw	a4,4(s0)
    7bc4:	00eba623          	sw	a4,12(s7)
    7bc8:	14c7f063          	bgeu	a5,a2,7d08 <_realloc_r+0x4d0>
    7bcc:	00842783          	lw	a5,8(s0)
    7bd0:	00fba823          	sw	a5,16(s7)
    7bd4:	00c42783          	lw	a5,12(s0)
    7bd8:	00fbaa23          	sw	a5,20(s7)
    7bdc:	0ad60663          	beq	a2,a3,7c88 <_realloc_r+0x450>
    7be0:	01040413          	addi	s0,s0,16
    7be4:	018b8793          	addi	a5,s7,24
    7be8:	00042703          	lw	a4,0(s0)
    7bec:	00e7a023          	sw	a4,0(a5)
    7bf0:	00442703          	lw	a4,4(s0)
    7bf4:	00e7a223          	sw	a4,4(a5)
    7bf8:	00842703          	lw	a4,8(s0)
    7bfc:	00e7a423          	sw	a4,8(a5)
    7c00:	00048413          	mv	s0,s1
    7c04:	000b0993          	mv	s3,s6
    7c08:	000b8a93          	mv	s5,s7
    7c0c:	d95ff06f          	j	79a0 <_realloc_r+0x168>
    7c10:	00040593          	mv	a1,s0
    7c14:	a2dff0ef          	jal	ra,7640 <memmove>
    7c18:	d45ff06f          	j	795c <_realloc_r+0x124>
    7c1c:	00c6a783          	lw	a5,12(a3)
    7c20:	0086a703          	lw	a4,8(a3)
    7c24:	ffc98613          	addi	a2,s3,-4
    7c28:	02400693          	li	a3,36
    7c2c:	00f72623          	sw	a5,12(a4)
    7c30:	00e7a423          	sw	a4,8(a5)
    7c34:	008ba703          	lw	a4,8(s7)
    7c38:	00cba783          	lw	a5,12(s7)
    7c3c:	008b8493          	addi	s1,s7,8
    7c40:	00f72623          	sw	a5,12(a4)
    7c44:	00e7a423          	sw	a4,8(a5)
    7c48:	04c6ee63          	bltu	a3,a2,7ca4 <_realloc_r+0x46c>
    7c4c:	01300713          	li	a4,19
    7c50:	00048793          	mv	a5,s1
    7c54:	f8c77ae3          	bgeu	a4,a2,7be8 <_realloc_r+0x3b0>
    7c58:	00042703          	lw	a4,0(s0)
    7c5c:	01b00793          	li	a5,27
    7c60:	00eba423          	sw	a4,8(s7)
    7c64:	00442703          	lw	a4,4(s0)
    7c68:	00eba623          	sw	a4,12(s7)
    7c6c:	08c7fe63          	bgeu	a5,a2,7d08 <_realloc_r+0x4d0>
    7c70:	00842703          	lw	a4,8(s0)
    7c74:	02400793          	li	a5,36
    7c78:	00eba823          	sw	a4,16(s7)
    7c7c:	00c42703          	lw	a4,12(s0)
    7c80:	00ebaa23          	sw	a4,20(s7)
    7c84:	f4f61ee3          	bne	a2,a5,7be0 <_realloc_r+0x3a8>
    7c88:	01042703          	lw	a4,16(s0)
    7c8c:	020b8793          	addi	a5,s7,32
    7c90:	01840413          	addi	s0,s0,24
    7c94:	00ebac23          	sw	a4,24(s7)
    7c98:	ffc42703          	lw	a4,-4(s0)
    7c9c:	00ebae23          	sw	a4,28(s7)
    7ca0:	f49ff06f          	j	7be8 <_realloc_r+0x3b0>
    7ca4:	00040593          	mv	a1,s0
    7ca8:	00048513          	mv	a0,s1
    7cac:	995ff0ef          	jal	ra,7640 <memmove>
    7cb0:	f51ff06f          	j	7c00 <_realloc_r+0x3c8>
    7cb4:	00842703          	lw	a4,8(s0)
    7cb8:	00e52423          	sw	a4,8(a0)
    7cbc:	00c42703          	lw	a4,12(s0)
    7cc0:	00e52623          	sw	a4,12(a0)
    7cc4:	06f60063          	beq	a2,a5,7d24 <_realloc_r+0x4ec>
    7cc8:	01040713          	addi	a4,s0,16
    7ccc:	01050793          	addi	a5,a0,16
    7cd0:	c75ff06f          	j	7944 <_realloc_r+0x10c>
    7cd4:	014a8ab3          	add	s5,s5,s4
    7cd8:	414686b3          	sub	a3,a3,s4
    7cdc:	015c2423          	sw	s5,8(s8)
    7ce0:	0016e793          	ori	a5,a3,1
    7ce4:	00faa223          	sw	a5,4(s5)
    7ce8:	ffc42783          	lw	a5,-4(s0)
    7cec:	00090513          	mv	a0,s2
    7cf0:	00040493          	mv	s1,s0
    7cf4:	0017f793          	andi	a5,a5,1
    7cf8:	0147e7b3          	or	a5,a5,s4
    7cfc:	fef42e23          	sw	a5,-4(s0)
    7d00:	8e8ff0ef          	jal	ra,6de8 <__malloc_unlock>
    7d04:	cd5ff06f          	j	79d8 <_realloc_r+0x1a0>
    7d08:	00840413          	addi	s0,s0,8
    7d0c:	010b8793          	addi	a5,s7,16
    7d10:	ed9ff06f          	j	7be8 <_realloc_r+0x3b0>
    7d14:	00090513          	mv	a0,s2
    7d18:	8d0ff0ef          	jal	ra,6de8 <__malloc_unlock>
    7d1c:	00000493          	li	s1,0
    7d20:	cb9ff06f          	j	79d8 <_realloc_r+0x1a0>
    7d24:	01042683          	lw	a3,16(s0)
    7d28:	01840713          	addi	a4,s0,24
    7d2c:	01850793          	addi	a5,a0,24
    7d30:	00d52823          	sw	a3,16(a0)
    7d34:	01442683          	lw	a3,20(s0)
    7d38:	00d52a23          	sw	a3,20(a0)
    7d3c:	c09ff06f          	j	7944 <_realloc_r+0x10c>
    7d40:	00040593          	mv	a1,s0
    7d44:	00048513          	mv	a0,s1
    7d48:	8f9ff0ef          	jal	ra,7640 <memmove>
    7d4c:	dd9ff06f          	j	7b24 <_realloc_r+0x2ec>
    7d50:	00842783          	lw	a5,8(s0)
    7d54:	00fba823          	sw	a5,16(s7)
    7d58:	00c42783          	lw	a5,12(s0)
    7d5c:	00fbaa23          	sw	a5,20(s7)
    7d60:	00d60863          	beq	a2,a3,7d70 <_realloc_r+0x538>
    7d64:	01040413          	addi	s0,s0,16
    7d68:	018b8793          	addi	a5,s7,24
    7d6c:	da1ff06f          	j	7b0c <_realloc_r+0x2d4>
    7d70:	01042703          	lw	a4,16(s0)
    7d74:	020b8793          	addi	a5,s7,32
    7d78:	01840413          	addi	s0,s0,24
    7d7c:	00ebac23          	sw	a4,24(s7)
    7d80:	ffc42703          	lw	a4,-4(s0)
    7d84:	00ebae23          	sw	a4,28(s7)
    7d88:	d85ff06f          	j	7b0c <_realloc_r+0x2d4>

00007d8c <__sprint_r.part.0>:
    7d8c:	0645a703          	lw	a4,100(a1)
    7d90:	fd010113          	addi	sp,sp,-48
    7d94:	000027b7          	lui	a5,0x2
    7d98:	01612823          	sw	s6,16(sp)
    7d9c:	02112623          	sw	ra,44(sp)
    7da0:	02812423          	sw	s0,40(sp)
    7da4:	02912223          	sw	s1,36(sp)
    7da8:	03212023          	sw	s2,32(sp)
    7dac:	01312e23          	sw	s3,28(sp)
    7db0:	01412c23          	sw	s4,24(sp)
    7db4:	01512a23          	sw	s5,20(sp)
    7db8:	01712623          	sw	s7,12(sp)
    7dbc:	01812423          	sw	s8,8(sp)
    7dc0:	00e7f7b3          	and	a5,a5,a4
    7dc4:	00060b13          	mv	s6,a2
    7dc8:	0a078863          	beqz	a5,7e78 <__sprint_r.part.0+0xec>
    7dcc:	00862783          	lw	a5,8(a2)
    7dd0:	00062b83          	lw	s7,0(a2)
    7dd4:	00058913          	mv	s2,a1
    7dd8:	00050993          	mv	s3,a0
    7ddc:	fff00a93          	li	s5,-1
    7de0:	08078863          	beqz	a5,7e70 <__sprint_r.part.0+0xe4>
    7de4:	004bac03          	lw	s8,4(s7)
    7de8:	000ba403          	lw	s0,0(s7)
    7dec:	002c5a13          	srli	s4,s8,0x2
    7df0:	060a0663          	beqz	s4,7e5c <__sprint_r.part.0+0xd0>
    7df4:	00000493          	li	s1,0
    7df8:	00c0006f          	j	7e04 <__sprint_r.part.0+0x78>
    7dfc:	00440413          	addi	s0,s0,4
    7e00:	049a0c63          	beq	s4,s1,7e58 <__sprint_r.part.0+0xcc>
    7e04:	00042583          	lw	a1,0(s0)
    7e08:	00090613          	mv	a2,s2
    7e0c:	00098513          	mv	a0,s3
    7e10:	339010ef          	jal	ra,9948 <_fputwc_r>
    7e14:	00148493          	addi	s1,s1,1
    7e18:	ff5512e3          	bne	a0,s5,7dfc <__sprint_r.part.0+0x70>
    7e1c:	fff00513          	li	a0,-1
    7e20:	02c12083          	lw	ra,44(sp)
    7e24:	02812403          	lw	s0,40(sp)
    7e28:	000b2423          	sw	zero,8(s6)
    7e2c:	000b2223          	sw	zero,4(s6)
    7e30:	02412483          	lw	s1,36(sp)
    7e34:	02012903          	lw	s2,32(sp)
    7e38:	01c12983          	lw	s3,28(sp)
    7e3c:	01812a03          	lw	s4,24(sp)
    7e40:	01412a83          	lw	s5,20(sp)
    7e44:	01012b03          	lw	s6,16(sp)
    7e48:	00c12b83          	lw	s7,12(sp)
    7e4c:	00812c03          	lw	s8,8(sp)
    7e50:	03010113          	addi	sp,sp,48
    7e54:	00008067          	ret
    7e58:	008b2783          	lw	a5,8(s6)
    7e5c:	ffcc7c13          	andi	s8,s8,-4
    7e60:	418787b3          	sub	a5,a5,s8
    7e64:	00fb2423          	sw	a5,8(s6)
    7e68:	008b8b93          	addi	s7,s7,8
    7e6c:	f6079ce3          	bnez	a5,7de4 <__sprint_r.part.0+0x58>
    7e70:	00000513          	li	a0,0
    7e74:	fadff06f          	j	7e20 <__sprint_r.part.0+0x94>
    7e78:	2fd010ef          	jal	ra,9974 <__sfvwrite_r>
    7e7c:	fa5ff06f          	j	7e20 <__sprint_r.part.0+0x94>

00007e80 <_vfiprintf_r>:
    7e80:	ed010113          	addi	sp,sp,-304
    7e84:	13212023          	sw	s2,288(sp)
    7e88:	11312e23          	sw	s3,284(sp)
    7e8c:	11412c23          	sw	s4,280(sp)
    7e90:	11812423          	sw	s8,264(sp)
    7e94:	12112623          	sw	ra,300(sp)
    7e98:	12812423          	sw	s0,296(sp)
    7e9c:	12912223          	sw	s1,292(sp)
    7ea0:	11512a23          	sw	s5,276(sp)
    7ea4:	11612823          	sw	s6,272(sp)
    7ea8:	11712623          	sw	s7,268(sp)
    7eac:	11912223          	sw	s9,260(sp)
    7eb0:	11a12023          	sw	s10,256(sp)
    7eb4:	0fb12e23          	sw	s11,252(sp)
    7eb8:	00050a13          	mv	s4,a0
    7ebc:	00058913          	mv	s2,a1
    7ec0:	00060c13          	mv	s8,a2
    7ec4:	00068993          	mv	s3,a3
    7ec8:	00050663          	beqz	a0,7ed4 <_vfiprintf_r+0x54>
    7ecc:	03852783          	lw	a5,56(a0)
    7ed0:	54078663          	beqz	a5,841c <_vfiprintf_r+0x59c>
    7ed4:	00c91783          	lh	a5,12(s2)
    7ed8:	01279713          	slli	a4,a5,0x12
    7edc:	02074663          	bltz	a4,7f08 <_vfiprintf_r+0x88>
    7ee0:	06492703          	lw	a4,100(s2)
    7ee4:	000026b7          	lui	a3,0x2
    7ee8:	00d7e7b3          	or	a5,a5,a3
    7eec:	ffffe6b7          	lui	a3,0xffffe
    7ef0:	01079793          	slli	a5,a5,0x10
    7ef4:	fff68693          	addi	a3,a3,-1 # ffffdfff <__ctr0_io_space_begin+0xffffe1ff>
    7ef8:	4107d793          	srai	a5,a5,0x10
    7efc:	00d77733          	and	a4,a4,a3
    7f00:	00f91623          	sh	a5,12(s2)
    7f04:	06e92223          	sw	a4,100(s2)
    7f08:	0087f713          	andi	a4,a5,8
    7f0c:	12070663          	beqz	a4,8038 <_vfiprintf_r+0x1b8>
    7f10:	01092703          	lw	a4,16(s2)
    7f14:	12070263          	beqz	a4,8038 <_vfiprintf_r+0x1b8>
    7f18:	01a7f793          	andi	a5,a5,26
    7f1c:	00a00713          	li	a4,10
    7f20:	12e78e63          	beq	a5,a4,805c <_vfiprintf_r+0x1dc>
    7f24:	000107b7          	lui	a5,0x10
    7f28:	04c10493          	addi	s1,sp,76
    7f2c:	00000b13          	li	s6,0
    7f30:	9f078793          	addi	a5,a5,-1552 # f9f0 <ezero+0x64>
    7f34:	00010ab7          	lui	s5,0x10
    7f38:	04912023          	sw	s1,64(sp)
    7f3c:	04012423          	sw	zero,72(sp)
    7f40:	04012223          	sw	zero,68(sp)
    7f44:	00048713          	mv	a4,s1
    7f48:	00012423          	sw	zero,8(sp)
    7f4c:	00012e23          	sw	zero,28(sp)
    7f50:	02012023          	sw	zero,32(sp)
    7f54:	02012223          	sw	zero,36(sp)
    7f58:	00f12223          	sw	a5,4(sp)
    7f5c:	01000413          	li	s0,16
    7f60:	b5ca8a93          	addi	s5,s5,-1188 # fb5c <zeroes.0>
    7f64:	000b0c93          	mv	s9,s6
    7f68:	00098813          	mv	a6,s3
    7f6c:	000c4783          	lbu	a5,0(s8)
    7f70:	36078463          	beqz	a5,82d8 <_vfiprintf_r+0x458>
    7f74:	000c0b93          	mv	s7,s8
    7f78:	02500693          	li	a3,37
    7f7c:	38d78e63          	beq	a5,a3,8318 <_vfiprintf_r+0x498>
    7f80:	001bc783          	lbu	a5,1(s7)
    7f84:	001b8b93          	addi	s7,s7,1
    7f88:	fe079ae3          	bnez	a5,7f7c <_vfiprintf_r+0xfc>
    7f8c:	418b89b3          	sub	s3,s7,s8
    7f90:	358b8463          	beq	s7,s8,82d8 <_vfiprintf_r+0x458>
    7f94:	04812683          	lw	a3,72(sp)
    7f98:	04412783          	lw	a5,68(sp)
    7f9c:	01872023          	sw	s8,0(a4)
    7fa0:	00d986b3          	add	a3,s3,a3
    7fa4:	00178793          	addi	a5,a5,1
    7fa8:	01372223          	sw	s3,4(a4)
    7fac:	04d12423          	sw	a3,72(sp)
    7fb0:	04f12223          	sw	a5,68(sp)
    7fb4:	00700613          	li	a2,7
    7fb8:	00870713          	addi	a4,a4,8
    7fbc:	02f65463          	bge	a2,a5,7fe4 <_vfiprintf_r+0x164>
    7fc0:	5e068ae3          	beqz	a3,8db4 <_vfiprintf_r+0xf34>
    7fc4:	04010613          	addi	a2,sp,64
    7fc8:	00090593          	mv	a1,s2
    7fcc:	000a0513          	mv	a0,s4
    7fd0:	01012623          	sw	a6,12(sp)
    7fd4:	db9ff0ef          	jal	ra,7d8c <__sprint_r.part.0>
    7fd8:	00c12803          	lw	a6,12(sp)
    7fdc:	0e051863          	bnez	a0,80cc <_vfiprintf_r+0x24c>
    7fe0:	00048713          	mv	a4,s1
    7fe4:	000bc783          	lbu	a5,0(s7)
    7fe8:	013c8cb3          	add	s9,s9,s3
    7fec:	2e078663          	beqz	a5,82d8 <_vfiprintf_r+0x458>
    7ff0:	00000313          	li	t1,0
    7ff4:	001bc783          	lbu	a5,1(s7)
    7ff8:	001b8c13          	addi	s8,s7,1
    7ffc:	02010da3          	sb	zero,59(sp)
    8000:	fff00d13          	li	s10,-1
    8004:	00000b13          	li	s6,0
    8008:	05a00993          	li	s3,90
    800c:	00030b93          	mv	s7,t1
    8010:	00070d93          	mv	s11,a4
    8014:	001c0c13          	addi	s8,s8,1
    8018:	00078613          	mv	a2,a5
    801c:	fe060693          	addi	a3,a2,-32
    8020:	12d9ea63          	bltu	s3,a3,8154 <_vfiprintf_r+0x2d4>
    8024:	00412783          	lw	a5,4(sp)
    8028:	00269693          	slli	a3,a3,0x2
    802c:	00f686b3          	add	a3,a3,a5
    8030:	0006a783          	lw	a5,0(a3)
    8034:	00078067          	jr	a5
    8038:	00090593          	mv	a1,s2
    803c:	000a0513          	mv	a0,s4
    8040:	268010ef          	jal	ra,92a8 <__swsetup_r>
    8044:	00050463          	beqz	a0,804c <_vfiprintf_r+0x1cc>
    8048:	1300106f          	j	9178 <_vfiprintf_r+0x12f8>
    804c:	00c91783          	lh	a5,12(s2)
    8050:	00a00713          	li	a4,10
    8054:	01a7f793          	andi	a5,a5,26
    8058:	ece796e3          	bne	a5,a4,7f24 <_vfiprintf_r+0xa4>
    805c:	00e91783          	lh	a5,14(s2)
    8060:	ec07c2e3          	bltz	a5,7f24 <_vfiprintf_r+0xa4>
    8064:	12812403          	lw	s0,296(sp)
    8068:	12c12083          	lw	ra,300(sp)
    806c:	12412483          	lw	s1,292(sp)
    8070:	11412a83          	lw	s5,276(sp)
    8074:	11012b03          	lw	s6,272(sp)
    8078:	10c12b83          	lw	s7,268(sp)
    807c:	10412c83          	lw	s9,260(sp)
    8080:	10012d03          	lw	s10,256(sp)
    8084:	0fc12d83          	lw	s11,252(sp)
    8088:	00098693          	mv	a3,s3
    808c:	000c0613          	mv	a2,s8
    8090:	11c12983          	lw	s3,284(sp)
    8094:	10812c03          	lw	s8,264(sp)
    8098:	00090593          	mv	a1,s2
    809c:	000a0513          	mv	a0,s4
    80a0:	12012903          	lw	s2,288(sp)
    80a4:	11812a03          	lw	s4,280(sp)
    80a8:	13010113          	addi	sp,sp,304
    80ac:	1000106f          	j	91ac <__sbprintf>
    80b0:	04010613          	addi	a2,sp,64
    80b4:	00090593          	mv	a1,s2
    80b8:	000a0513          	mv	a0,s4
    80bc:	01012623          	sw	a6,12(sp)
    80c0:	ccdff0ef          	jal	ra,7d8c <__sprint_r.part.0>
    80c4:	00c12803          	lw	a6,12(sp)
    80c8:	20050063          	beqz	a0,82c8 <_vfiprintf_r+0x448>
    80cc:	000c8b13          	mv	s6,s9
    80d0:	00c95783          	lhu	a5,12(s2)
    80d4:	0407f793          	andi	a5,a5,64
    80d8:	00078463          	beqz	a5,80e0 <_vfiprintf_r+0x260>
    80dc:	09c0106f          	j	9178 <_vfiprintf_r+0x12f8>
    80e0:	12c12083          	lw	ra,300(sp)
    80e4:	12812403          	lw	s0,296(sp)
    80e8:	12412483          	lw	s1,292(sp)
    80ec:	12012903          	lw	s2,288(sp)
    80f0:	11c12983          	lw	s3,284(sp)
    80f4:	11812a03          	lw	s4,280(sp)
    80f8:	11412a83          	lw	s5,276(sp)
    80fc:	10c12b83          	lw	s7,268(sp)
    8100:	10812c03          	lw	s8,264(sp)
    8104:	10412c83          	lw	s9,260(sp)
    8108:	10012d03          	lw	s10,256(sp)
    810c:	0fc12d83          	lw	s11,252(sp)
    8110:	000b0513          	mv	a0,s6
    8114:	11012b03          	lw	s6,272(sp)
    8118:	13010113          	addi	sp,sp,304
    811c:	00008067          	ret
    8120:	00000b13          	li	s6,0
    8124:	fd060793          	addi	a5,a2,-48
    8128:	00900593          	li	a1,9
    812c:	000c4603          	lbu	a2,0(s8)
    8130:	002b1693          	slli	a3,s6,0x2
    8134:	01668b33          	add	s6,a3,s6
    8138:	001b1b13          	slli	s6,s6,0x1
    813c:	01678b33          	add	s6,a5,s6
    8140:	fd060793          	addi	a5,a2,-48
    8144:	001c0c13          	addi	s8,s8,1
    8148:	fef5f2e3          	bgeu	a1,a5,812c <_vfiprintf_r+0x2ac>
    814c:	fe060693          	addi	a3,a2,-32
    8150:	ecd9fae3          	bgeu	s3,a3,8024 <_vfiprintf_r+0x1a4>
    8154:	000b8313          	mv	t1,s7
    8158:	000d8713          	mv	a4,s11
    815c:	16060e63          	beqz	a2,82d8 <_vfiprintf_r+0x458>
    8160:	08c10623          	sb	a2,140(sp)
    8164:	02010da3          	sb	zero,59(sp)
    8168:	00100d93          	li	s11,1
    816c:	00100e13          	li	t3,1
    8170:	08c10b93          	addi	s7,sp,140
    8174:	00000d13          	li	s10,0
    8178:	00237f93          	andi	t6,t1,2
    817c:	000f8463          	beqz	t6,8184 <_vfiprintf_r+0x304>
    8180:	002d8d93          	addi	s11,s11,2
    8184:	04412683          	lw	a3,68(sp)
    8188:	08437293          	andi	t0,t1,132
    818c:	04812783          	lw	a5,72(sp)
    8190:	00168613          	addi	a2,a3,1
    8194:	00060593          	mv	a1,a2
    8198:	00029663          	bnez	t0,81a4 <_vfiprintf_r+0x324>
    819c:	41bb09b3          	sub	s3,s6,s11
    81a0:	2d3044e3          	bgtz	s3,8c68 <_vfiprintf_r+0xde8>
    81a4:	03b14603          	lbu	a2,59(sp)
    81a8:	02060a63          	beqz	a2,81dc <_vfiprintf_r+0x35c>
    81ac:	03b10693          	addi	a3,sp,59
    81b0:	00178793          	addi	a5,a5,1
    81b4:	00d72023          	sw	a3,0(a4)
    81b8:	00100693          	li	a3,1
    81bc:	00d72223          	sw	a3,4(a4)
    81c0:	04f12423          	sw	a5,72(sp)
    81c4:	04b12223          	sw	a1,68(sp)
    81c8:	00700693          	li	a3,7
    81cc:	1cb6c2e3          	blt	a3,a1,8b90 <_vfiprintf_r+0xd10>
    81d0:	00058693          	mv	a3,a1
    81d4:	00870713          	addi	a4,a4,8
    81d8:	00158593          	addi	a1,a1,1
    81dc:	060f8863          	beqz	t6,824c <_vfiprintf_r+0x3cc>
    81e0:	03c10693          	addi	a3,sp,60
    81e4:	00278793          	addi	a5,a5,2
    81e8:	00d72023          	sw	a3,0(a4)
    81ec:	00200693          	li	a3,2
    81f0:	00d72223          	sw	a3,4(a4)
    81f4:	04f12423          	sw	a5,72(sp)
    81f8:	04b12223          	sw	a1,68(sp)
    81fc:	00700693          	li	a3,7
    8200:	20b6d0e3          	bge	a3,a1,8c00 <_vfiprintf_r+0xd80>
    8204:	440784e3          	beqz	a5,8e4c <_vfiprintf_r+0xfcc>
    8208:	04010613          	addi	a2,sp,64
    820c:	00090593          	mv	a1,s2
    8210:	000a0513          	mv	a0,s4
    8214:	01012c23          	sw	a6,24(sp)
    8218:	00612a23          	sw	t1,20(sp)
    821c:	01c12823          	sw	t3,16(sp)
    8220:	00512623          	sw	t0,12(sp)
    8224:	b69ff0ef          	jal	ra,7d8c <__sprint_r.part.0>
    8228:	ea0512e3          	bnez	a0,80cc <_vfiprintf_r+0x24c>
    822c:	04412683          	lw	a3,68(sp)
    8230:	04812783          	lw	a5,72(sp)
    8234:	01812803          	lw	a6,24(sp)
    8238:	01412303          	lw	t1,20(sp)
    823c:	01012e03          	lw	t3,16(sp)
    8240:	00c12283          	lw	t0,12(sp)
    8244:	00048713          	mv	a4,s1
    8248:	00168593          	addi	a1,a3,1
    824c:	08000613          	li	a2,128
    8250:	72c28e63          	beq	t0,a2,898c <_vfiprintf_r+0xb0c>
    8254:	41cd0d33          	sub	s10,s10,t3
    8258:	05a046e3          	bgtz	s10,8aa4 <_vfiprintf_r+0xc24>
    825c:	00fe07b3          	add	a5,t3,a5
    8260:	01772023          	sw	s7,0(a4)
    8264:	01c72223          	sw	t3,4(a4)
    8268:	04f12423          	sw	a5,72(sp)
    826c:	04b12223          	sw	a1,68(sp)
    8270:	00700693          	li	a3,7
    8274:	70b6d063          	bge	a3,a1,8974 <_vfiprintf_r+0xaf4>
    8278:	0a078863          	beqz	a5,8328 <_vfiprintf_r+0x4a8>
    827c:	04010613          	addi	a2,sp,64
    8280:	00090593          	mv	a1,s2
    8284:	000a0513          	mv	a0,s4
    8288:	01012823          	sw	a6,16(sp)
    828c:	00612623          	sw	t1,12(sp)
    8290:	afdff0ef          	jal	ra,7d8c <__sprint_r.part.0>
    8294:	e2051ce3          	bnez	a0,80cc <_vfiprintf_r+0x24c>
    8298:	04812783          	lw	a5,72(sp)
    829c:	01012803          	lw	a6,16(sp)
    82a0:	00c12303          	lw	t1,12(sp)
    82a4:	00048713          	mv	a4,s1
    82a8:	00437313          	andi	t1,t1,4
    82ac:	00030663          	beqz	t1,82b8 <_vfiprintf_r+0x438>
    82b0:	41bb09b3          	sub	s3,s6,s11
    82b4:	09304663          	bgtz	s3,8340 <_vfiprintf_r+0x4c0>
    82b8:	01bb5463          	bge	s6,s11,82c0 <_vfiprintf_r+0x440>
    82bc:	000d8b13          	mv	s6,s11
    82c0:	016c8cb3          	add	s9,s9,s6
    82c4:	de0796e3          	bnez	a5,80b0 <_vfiprintf_r+0x230>
    82c8:	000c4783          	lbu	a5,0(s8)
    82cc:	04012223          	sw	zero,68(sp)
    82d0:	00048713          	mv	a4,s1
    82d4:	ca0790e3          	bnez	a5,7f74 <_vfiprintf_r+0xf4>
    82d8:	04812783          	lw	a5,72(sp)
    82dc:	000c8b13          	mv	s6,s9
    82e0:	de0788e3          	beqz	a5,80d0 <_vfiprintf_r+0x250>
    82e4:	04010613          	addi	a2,sp,64
    82e8:	00090593          	mv	a1,s2
    82ec:	000a0513          	mv	a0,s4
    82f0:	a9dff0ef          	jal	ra,7d8c <__sprint_r.part.0>
    82f4:	dddff06f          	j	80d0 <_vfiprintf_r+0x250>
    82f8:	00082b03          	lw	s6,0(a6)
    82fc:	00480813          	addi	a6,a6,4
    8300:	200b4063          	bltz	s6,8500 <_vfiprintf_r+0x680>
    8304:	000c4783          	lbu	a5,0(s8)
    8308:	d0dff06f          	j	8014 <_vfiprintf_r+0x194>
    830c:	000c4783          	lbu	a5,0(s8)
    8310:	020beb93          	ori	s7,s7,32
    8314:	d01ff06f          	j	8014 <_vfiprintf_r+0x194>
    8318:	418b89b3          	sub	s3,s7,s8
    831c:	c78b9ce3          	bne	s7,s8,7f94 <_vfiprintf_r+0x114>
    8320:	000bc783          	lbu	a5,0(s7)
    8324:	cc9ff06f          	j	7fec <_vfiprintf_r+0x16c>
    8328:	04012223          	sw	zero,68(sp)
    832c:	00437313          	andi	t1,t1,4
    8330:	220308e3          	beqz	t1,8d60 <_vfiprintf_r+0xee0>
    8334:	41bb09b3          	sub	s3,s6,s11
    8338:	233054e3          	blez	s3,8d60 <_vfiprintf_r+0xee0>
    833c:	00048713          	mv	a4,s1
    8340:	01000693          	li	a3,16
    8344:	04412603          	lw	a2,68(sp)
    8348:	6336d0e3          	bge	a3,s3,9168 <_vfiprintf_r+0x12e8>
    834c:	00010eb7          	lui	t4,0x10
    8350:	b6ce8e93          	addi	t4,t4,-1172 # fb6c <blanks.1>
    8354:	01612623          	sw	s6,12(sp)
    8358:	01000b93          	li	s7,16
    835c:	00700d13          	li	s10,7
    8360:	01012823          	sw	a6,16(sp)
    8364:	000e8b13          	mv	s6,t4
    8368:	0180006f          	j	8380 <_vfiprintf_r+0x500>
    836c:	00260593          	addi	a1,a2,2
    8370:	00870713          	addi	a4,a4,8
    8374:	00068613          	mv	a2,a3
    8378:	ff098993          	addi	s3,s3,-16
    837c:	053bd863          	bge	s7,s3,83cc <_vfiprintf_r+0x54c>
    8380:	01078793          	addi	a5,a5,16
    8384:	00160693          	addi	a3,a2,1
    8388:	01672023          	sw	s6,0(a4)
    838c:	01772223          	sw	s7,4(a4)
    8390:	04f12423          	sw	a5,72(sp)
    8394:	04d12223          	sw	a3,68(sp)
    8398:	fcdd5ae3          	bge	s10,a3,836c <_vfiprintf_r+0x4ec>
    839c:	5e078063          	beqz	a5,897c <_vfiprintf_r+0xafc>
    83a0:	04010613          	addi	a2,sp,64
    83a4:	00090593          	mv	a1,s2
    83a8:	000a0513          	mv	a0,s4
    83ac:	9e1ff0ef          	jal	ra,7d8c <__sprint_r.part.0>
    83b0:	d0051ee3          	bnez	a0,80cc <_vfiprintf_r+0x24c>
    83b4:	04412603          	lw	a2,68(sp)
    83b8:	ff098993          	addi	s3,s3,-16
    83bc:	04812783          	lw	a5,72(sp)
    83c0:	00048713          	mv	a4,s1
    83c4:	00160593          	addi	a1,a2,1
    83c8:	fb3bcce3          	blt	s7,s3,8380 <_vfiprintf_r+0x500>
    83cc:	000b0e93          	mv	t4,s6
    83d0:	01012803          	lw	a6,16(sp)
    83d4:	00c12b03          	lw	s6,12(sp)
    83d8:	013787b3          	add	a5,a5,s3
    83dc:	01d72023          	sw	t4,0(a4)
    83e0:	01372223          	sw	s3,4(a4)
    83e4:	04f12423          	sw	a5,72(sp)
    83e8:	04b12223          	sw	a1,68(sp)
    83ec:	00700713          	li	a4,7
    83f0:	ecb754e3          	bge	a4,a1,82b8 <_vfiprintf_r+0x438>
    83f4:	160786e3          	beqz	a5,8d60 <_vfiprintf_r+0xee0>
    83f8:	04010613          	addi	a2,sp,64
    83fc:	00090593          	mv	a1,s2
    8400:	000a0513          	mv	a0,s4
    8404:	01012623          	sw	a6,12(sp)
    8408:	985ff0ef          	jal	ra,7d8c <__sprint_r.part.0>
    840c:	cc0510e3          	bnez	a0,80cc <_vfiprintf_r+0x24c>
    8410:	04812783          	lw	a5,72(sp)
    8414:	00c12803          	lw	a6,12(sp)
    8418:	ea1ff06f          	j	82b8 <_vfiprintf_r+0x438>
    841c:	420010ef          	jal	ra,983c <__sinit>
    8420:	ab5ff06f          	j	7ed4 <_vfiprintf_r+0x54>
    8424:	000b8313          	mv	t1,s7
    8428:	00082b83          	lw	s7,0(a6)
    842c:	02010da3          	sb	zero,59(sp)
    8430:	000d8713          	mv	a4,s11
    8434:	00480993          	addi	s3,a6,4
    8438:	440b8ee3          	beqz	s7,9094 <_vfiprintf_r+0x1214>
    843c:	fff00793          	li	a5,-1
    8440:	01b12823          	sw	s11,16(sp)
    8444:	00612623          	sw	t1,12(sp)
    8448:	36fd06e3          	beq	s10,a5,8fb4 <_vfiprintf_r+0x1134>
    844c:	000d0613          	mv	a2,s10
    8450:	00000593          	li	a1,0
    8454:	000b8513          	mv	a0,s7
    8458:	8c9fe0ef          	jal	ra,6d20 <memchr>
    845c:	00c12303          	lw	t1,12(sp)
    8460:	01012703          	lw	a4,16(sp)
    8464:	4e0500e3          	beqz	a0,9144 <_vfiprintf_r+0x12c4>
    8468:	41750e33          	sub	t3,a0,s7
    846c:	fffe4d93          	not	s11,t3
    8470:	41fddd93          	srai	s11,s11,0x1f
    8474:	01be7db3          	and	s11,t3,s11
    8478:	00098813          	mv	a6,s3
    847c:	00000d13          	li	s10,0
    8480:	2b00006f          	j	8730 <_vfiprintf_r+0x8b0>
    8484:	00082783          	lw	a5,0(a6)
    8488:	000b8313          	mv	t1,s7
    848c:	000d8713          	mv	a4,s11
    8490:	02010da3          	sb	zero,59(sp)
    8494:	00480813          	addi	a6,a6,4
    8498:	08f10623          	sb	a5,140(sp)
    849c:	00100d93          	li	s11,1
    84a0:	00100e13          	li	t3,1
    84a4:	08c10b93          	addi	s7,sp,140
    84a8:	ccdff06f          	j	8174 <_vfiprintf_r+0x2f4>
    84ac:	000b8313          	mv	t1,s7
    84b0:	02037793          	andi	a5,t1,32
    84b4:	000d8713          	mv	a4,s11
    84b8:	1e078e63          	beqz	a5,86b4 <_vfiprintf_r+0x834>
    84bc:	00780813          	addi	a6,a6,7
    84c0:	ff887813          	andi	a6,a6,-8
    84c4:	00482683          	lw	a3,4(a6)
    84c8:	00082983          	lw	s3,0(a6)
    84cc:	00880813          	addi	a6,a6,8
    84d0:	00068d93          	mv	s11,a3
    84d4:	2006c663          	bltz	a3,86e0 <_vfiprintf_r+0x860>
    84d8:	fff00693          	li	a3,-1
    84dc:	22dd0463          	beq	s10,a3,8704 <_vfiprintf_r+0x884>
    84e0:	01b9e6b3          	or	a3,s3,s11
    84e4:	f7f37313          	andi	t1,t1,-129
    84e8:	20069e63          	bnez	a3,8704 <_vfiprintf_r+0x884>
    84ec:	440d18e3          	bnez	s10,913c <_vfiprintf_r+0x12bc>
    84f0:	00000d93          	li	s11,0
    84f4:	00000e13          	li	t3,0
    84f8:	0f010b93          	addi	s7,sp,240
    84fc:	2340006f          	j	8730 <_vfiprintf_r+0x8b0>
    8500:	41600b33          	neg	s6,s6
    8504:	000c4783          	lbu	a5,0(s8)
    8508:	004beb93          	ori	s7,s7,4
    850c:	b09ff06f          	j	8014 <_vfiprintf_r+0x194>
    8510:	000d8713          	mv	a4,s11
    8514:	010be693          	ori	a3,s7,16
    8518:	0206f793          	andi	a5,a3,32
    851c:	0a078ee3          	beqz	a5,8dd8 <_vfiprintf_r+0xf58>
    8520:	00780813          	addi	a6,a6,7
    8524:	ff887813          	andi	a6,a6,-8
    8528:	00082783          	lw	a5,0(a6)
    852c:	00482583          	lw	a1,4(a6)
    8530:	00880813          	addi	a6,a6,8
    8534:	02010da3          	sb	zero,59(sp)
    8538:	fff00613          	li	a2,-1
    853c:	bff6f313          	andi	t1,a3,-1025
    8540:	0acd0e63          	beq	s10,a2,85fc <_vfiprintf_r+0x77c>
    8544:	00b7e633          	or	a2,a5,a1
    8548:	b7f6f693          	andi	a3,a3,-1153
    854c:	300614e3          	bnez	a2,9054 <_vfiprintf_r+0x11d4>
    8550:	00030e13          	mv	t3,t1
    8554:	00000793          	li	a5,0
    8558:	00068313          	mv	t1,a3
    855c:	080d1463          	bnez	s10,85e4 <_vfiprintf_r+0x764>
    8560:	f80798e3          	bnez	a5,84f0 <_vfiprintf_r+0x670>
    8564:	001e7e13          	andi	t3,t3,1
    8568:	140e04e3          	beqz	t3,8eb0 <_vfiprintf_r+0x1030>
    856c:	03000793          	li	a5,48
    8570:	0ef107a3          	sb	a5,239(sp)
    8574:	000e0d93          	mv	s11,t3
    8578:	0ef10b93          	addi	s7,sp,239
    857c:	1b40006f          	j	8730 <_vfiprintf_r+0x8b0>
    8580:	02b00693          	li	a3,43
    8584:	000c4783          	lbu	a5,0(s8)
    8588:	02d10da3          	sb	a3,59(sp)
    858c:	a89ff06f          	j	8014 <_vfiprintf_r+0x194>
    8590:	ffff86b7          	lui	a3,0xffff8
    8594:	8306c693          	xori	a3,a3,-2000
    8598:	02d11e23          	sh	a3,60(sp)
    859c:	0000f6b7          	lui	a3,0xf
    85a0:	47468693          	addi	a3,a3,1140 # f474 <hex_symbols.0+0x20>
    85a4:	00082783          	lw	a5,0(a6)
    85a8:	000d8713          	mv	a4,s11
    85ac:	00000593          	li	a1,0
    85b0:	002be313          	ori	t1,s7,2
    85b4:	00480813          	addi	a6,a6,4
    85b8:	00d12423          	sw	a3,8(sp)
    85bc:	02010da3          	sb	zero,59(sp)
    85c0:	fff00693          	li	a3,-1
    85c4:	64dd0c63          	beq	s10,a3,8c1c <_vfiprintf_r+0xd9c>
    85c8:	00b7e6b3          	or	a3,a5,a1
    85cc:	f7f37613          	andi	a2,t1,-129
    85d0:	64069063          	bnez	a3,8c10 <_vfiprintf_r+0xd90>
    85d4:	00030e13          	mv	t3,t1
    85d8:	00200793          	li	a5,2
    85dc:	00060313          	mv	t1,a2
    85e0:	f80d00e3          	beqz	s10,8560 <_vfiprintf_r+0x6e0>
    85e4:	00100693          	li	a3,1
    85e8:	34d78ae3          	beq	a5,a3,913c <_vfiprintf_r+0x12bc>
    85ec:	00200693          	li	a3,2
    85f0:	2cd782e3          	beq	a5,a3,90b4 <_vfiprintf_r+0x1234>
    85f4:	00000793          	li	a5,0
    85f8:	00000593          	li	a1,0
    85fc:	0f010b93          	addi	s7,sp,240
    8600:	01d59613          	slli	a2,a1,0x1d
    8604:	0077f693          	andi	a3,a5,7
    8608:	0037d793          	srli	a5,a5,0x3
    860c:	03068693          	addi	a3,a3,48
    8610:	00f667b3          	or	a5,a2,a5
    8614:	0035d593          	srli	a1,a1,0x3
    8618:	fedb8fa3          	sb	a3,-1(s7)
    861c:	00b7e633          	or	a2,a5,a1
    8620:	000b8513          	mv	a0,s7
    8624:	fffb8b93          	addi	s7,s7,-1
    8628:	fc061ce3          	bnez	a2,8600 <_vfiprintf_r+0x780>
    862c:	00137793          	andi	a5,t1,1
    8630:	62078063          	beqz	a5,8c50 <_vfiprintf_r+0xdd0>
    8634:	03000793          	li	a5,48
    8638:	60f68c63          	beq	a3,a5,8c50 <_vfiprintf_r+0xdd0>
    863c:	ffe50513          	addi	a0,a0,-2
    8640:	0f010693          	addi	a3,sp,240
    8644:	40a68e33          	sub	t3,a3,a0
    8648:	fefb8fa3          	sb	a5,-1(s7)
    864c:	000e0d93          	mv	s11,t3
    8650:	0bae42e3          	blt	t3,s10,8ef4 <_vfiprintf_r+0x1074>
    8654:	00050b93          	mv	s7,a0
    8658:	0d80006f          	j	8730 <_vfiprintf_r+0x8b0>
    865c:	020bf793          	andi	a5,s7,32
    8660:	000d8713          	mv	a4,s11
    8664:	060794e3          	bnez	a5,8ecc <_vfiprintf_r+0x104c>
    8668:	010bf793          	andi	a5,s7,16
    866c:	20079ce3          	bnez	a5,9084 <_vfiprintf_r+0x1204>
    8670:	040bf793          	andi	a5,s7,64
    8674:	2a079ce3          	bnez	a5,912c <_vfiprintf_r+0x12ac>
    8678:	200bf313          	andi	t1,s7,512
    867c:	200304e3          	beqz	t1,9084 <_vfiprintf_r+0x1204>
    8680:	00082783          	lw	a5,0(a6)
    8684:	00480813          	addi	a6,a6,4
    8688:	01978023          	sb	s9,0(a5)
    868c:	8e1ff06f          	j	7f6c <_vfiprintf_r+0xec>
    8690:	000c4783          	lbu	a5,0(s8)
    8694:	06c00693          	li	a3,108
    8698:	1cd78ee3          	beq	a5,a3,9074 <_vfiprintf_r+0x11f4>
    869c:	010beb93          	ori	s7,s7,16
    86a0:	975ff06f          	j	8014 <_vfiprintf_r+0x194>
    86a4:	010be313          	ori	t1,s7,16
    86a8:	02037793          	andi	a5,t1,32
    86ac:	000d8713          	mv	a4,s11
    86b0:	e00796e3          	bnez	a5,84bc <_vfiprintf_r+0x63c>
    86b4:	01037693          	andi	a3,t1,16
    86b8:	00082783          	lw	a5,0(a6)
    86bc:	00480813          	addi	a6,a6,4
    86c0:	70069463          	bnez	a3,8dc8 <_vfiprintf_r+0xf48>
    86c4:	04037693          	andi	a3,t1,64
    86c8:	6e068c63          	beqz	a3,8dc0 <_vfiprintf_r+0xf40>
    86cc:	01079993          	slli	s3,a5,0x10
    86d0:	4109d993          	srai	s3,s3,0x10
    86d4:	41f9dd93          	srai	s11,s3,0x1f
    86d8:	000d8693          	mv	a3,s11
    86dc:	de06dee3          	bgez	a3,84d8 <_vfiprintf_r+0x658>
    86e0:	02d00613          	li	a2,45
    86e4:	013036b3          	snez	a3,s3
    86e8:	41b00eb3          	neg	t4,s11
    86ec:	02c10da3          	sb	a2,59(sp)
    86f0:	fff00613          	li	a2,-1
    86f4:	40de8db3          	sub	s11,t4,a3
    86f8:	413009b3          	neg	s3,s3
    86fc:	00cd0463          	beq	s10,a2,8704 <_vfiprintf_r+0x884>
    8700:	f7f37313          	andi	t1,t1,-129
    8704:	080d9c63          	bnez	s11,879c <_vfiprintf_r+0x91c>
    8708:	00900693          	li	a3,9
    870c:	0936e863          	bltu	a3,s3,879c <_vfiprintf_r+0x91c>
    8710:	03098793          	addi	a5,s3,48
    8714:	0ff7f793          	zext.b	a5,a5
    8718:	0ef107a3          	sb	a5,239(sp)
    871c:	000d0d93          	mv	s11,s10
    8720:	01a04463          	bgtz	s10,8728 <_vfiprintf_r+0x8a8>
    8724:	00100d93          	li	s11,1
    8728:	00100e13          	li	t3,1
    872c:	0ef10b93          	addi	s7,sp,239
    8730:	03b14783          	lbu	a5,59(sp)
    8734:	00f037b3          	snez	a5,a5
    8738:	00fd8db3          	add	s11,s11,a5
    873c:	a3dff06f          	j	8178 <_vfiprintf_r+0x2f8>
    8740:	000c4783          	lbu	a5,0(s8)
    8744:	06800693          	li	a3,104
    8748:	10d78ee3          	beq	a5,a3,9064 <_vfiprintf_r+0x11e4>
    874c:	040beb93          	ori	s7,s7,64
    8750:	8c5ff06f          	j	8014 <_vfiprintf_r+0x194>
    8754:	000d8713          	mv	a4,s11
    8758:	010bee13          	ori	t3,s7,16
    875c:	020e7793          	andi	a5,t3,32
    8760:	6a078863          	beqz	a5,8e10 <_vfiprintf_r+0xf90>
    8764:	00780813          	addi	a6,a6,7
    8768:	ff887813          	andi	a6,a6,-8
    876c:	00082983          	lw	s3,0(a6)
    8770:	00482d83          	lw	s11,4(a6)
    8774:	00880813          	addi	a6,a6,8
    8778:	02010da3          	sb	zero,59(sp)
    877c:	fff00693          	li	a3,-1
    8780:	000e0313          	mv	t1,t3
    8784:	f8dd00e3          	beq	s10,a3,8704 <_vfiprintf_r+0x884>
    8788:	01b9e6b3          	or	a3,s3,s11
    878c:	f7fe7313          	andi	t1,t3,-129
    8790:	00100793          	li	a5,1
    8794:	dc0684e3          	beqz	a3,855c <_vfiprintf_r+0x6dc>
    8798:	f60d88e3          	beqz	s11,8708 <_vfiprintf_r+0x888>
    879c:	0f010b93          	addi	s7,sp,240
    87a0:	40037793          	andi	a5,t1,1024
    87a4:	00000693          	li	a3,0
    87a8:	01612823          	sw	s6,16(sp)
    87ac:	01a12a23          	sw	s10,20(sp)
    87b0:	03412423          	sw	s4,40(sp)
    87b4:	00612623          	sw	t1,12(sp)
    87b8:	000b8a13          	mv	s4,s7
    87bc:	00e12c23          	sw	a4,24(sp)
    87c0:	000c0b93          	mv	s7,s8
    87c4:	00078d13          	mv	s10,a5
    87c8:	00090c13          	mv	s8,s2
    87cc:	00068b13          	mv	s6,a3
    87d0:	01c12903          	lw	s2,28(sp)
    87d4:	03012623          	sw	a6,44(sp)
    87d8:	0240006f          	j	87fc <_vfiprintf_r+0x97c>
    87dc:	00a00613          	li	a2,10
    87e0:	00000693          	li	a3,0
    87e4:	00098513          	mv	a0,s3
    87e8:	000d8593          	mv	a1,s11
    87ec:	370020ef          	jal	ra,ab5c <__udivdi3>
    87f0:	0e0d80e3          	beqz	s11,90d0 <_vfiprintf_r+0x1250>
    87f4:	00050993          	mv	s3,a0
    87f8:	00058d93          	mv	s11,a1
    87fc:	00a00613          	li	a2,10
    8800:	00000693          	li	a3,0
    8804:	00098513          	mv	a0,s3
    8808:	000d8593          	mv	a1,s11
    880c:	115020ef          	jal	ra,b120 <__umoddi3>
    8810:	03050513          	addi	a0,a0,48
    8814:	feaa0fa3          	sb	a0,-1(s4)
    8818:	001b0b13          	addi	s6,s6,1
    881c:	fffa0a13          	addi	s4,s4,-1
    8820:	fa0d0ee3          	beqz	s10,87dc <_vfiprintf_r+0x95c>
    8824:	00094703          	lbu	a4,0(s2)
    8828:	fb671ae3          	bne	a4,s6,87dc <_vfiprintf_r+0x95c>
    882c:	0ff00793          	li	a5,255
    8830:	fafb06e3          	beq	s6,a5,87dc <_vfiprintf_r+0x95c>
    8834:	7c0d9863          	bnez	s11,9004 <_vfiprintf_r+0x1184>
    8838:	00900713          	li	a4,9
    883c:	7d376463          	bltu	a4,s3,9004 <_vfiprintf_r+0x1184>
    8840:	01412d03          	lw	s10,20(sp)
    8844:	01212e23          	sw	s2,28(sp)
    8848:	0f010793          	addi	a5,sp,240
    884c:	000c0913          	mv	s2,s8
    8850:	000b8c13          	mv	s8,s7
    8854:	000a0b93          	mv	s7,s4
    8858:	41778e33          	sub	t3,a5,s7
    885c:	00c12303          	lw	t1,12(sp)
    8860:	01012b03          	lw	s6,16(sp)
    8864:	01812703          	lw	a4,24(sp)
    8868:	02812a03          	lw	s4,40(sp)
    886c:	02c12803          	lw	a6,44(sp)
    8870:	000e0d93          	mv	s11,t3
    8874:	ebae5ee3          	bge	t3,s10,8730 <_vfiprintf_r+0x8b0>
    8878:	000d0d93          	mv	s11,s10
    887c:	eb5ff06f          	j	8730 <_vfiprintf_r+0x8b0>
    8880:	000a0513          	mv	a0,s4
    8884:	01012623          	sw	a6,12(sp)
    8888:	d1dfd0ef          	jal	ra,65a4 <_localeconv_r>
    888c:	00452783          	lw	a5,4(a0)
    8890:	00078513          	mv	a0,a5
    8894:	02f12223          	sw	a5,36(sp)
    8898:	fd4fe0ef          	jal	ra,706c <strlen>
    889c:	00050793          	mv	a5,a0
    88a0:	000a0513          	mv	a0,s4
    88a4:	02f12023          	sw	a5,32(sp)
    88a8:	cfdfd0ef          	jal	ra,65a4 <_localeconv_r>
    88ac:	00852703          	lw	a4,8(a0)
    88b0:	02012783          	lw	a5,32(sp)
    88b4:	00c12803          	lw	a6,12(sp)
    88b8:	00e12e23          	sw	a4,28(sp)
    88bc:	a40784e3          	beqz	a5,8304 <_vfiprintf_r+0x484>
    88c0:	01c12703          	lw	a4,28(sp)
    88c4:	000c4783          	lbu	a5,0(s8)
    88c8:	f4070663          	beqz	a4,8014 <_vfiprintf_r+0x194>
    88cc:	00074683          	lbu	a3,0(a4)
    88d0:	f4068263          	beqz	a3,8014 <_vfiprintf_r+0x194>
    88d4:	400beb93          	ori	s7,s7,1024
    88d8:	f3cff06f          	j	8014 <_vfiprintf_r+0x194>
    88dc:	000c4783          	lbu	a5,0(s8)
    88e0:	080beb93          	ori	s7,s7,128
    88e4:	f30ff06f          	j	8014 <_vfiprintf_r+0x194>
    88e8:	000c4603          	lbu	a2,0(s8)
    88ec:	02a00793          	li	a5,42
    88f0:	001c0693          	addi	a3,s8,1
    88f4:	08f60ee3          	beq	a2,a5,9190 <_vfiprintf_r+0x1310>
    88f8:	fd060793          	addi	a5,a2,-48
    88fc:	00900513          	li	a0,9
    8900:	00068c13          	mv	s8,a3
    8904:	00000d13          	li	s10,0
    8908:	00900593          	li	a1,9
    890c:	f0f56863          	bltu	a0,a5,801c <_vfiprintf_r+0x19c>
    8910:	000c4603          	lbu	a2,0(s8)
    8914:	002d1693          	slli	a3,s10,0x2
    8918:	01a68d33          	add	s10,a3,s10
    891c:	001d1d13          	slli	s10,s10,0x1
    8920:	00fd0d33          	add	s10,s10,a5
    8924:	fd060793          	addi	a5,a2,-48
    8928:	001c0c13          	addi	s8,s8,1
    892c:	fef5f2e3          	bgeu	a1,a5,8910 <_vfiprintf_r+0xa90>
    8930:	eecff06f          	j	801c <_vfiprintf_r+0x19c>
    8934:	000c4783          	lbu	a5,0(s8)
    8938:	001beb93          	ori	s7,s7,1
    893c:	ed8ff06f          	j	8014 <_vfiprintf_r+0x194>
    8940:	03b14683          	lbu	a3,59(sp)
    8944:	000c4783          	lbu	a5,0(s8)
    8948:	ec069663          	bnez	a3,8014 <_vfiprintf_r+0x194>
    894c:	02000693          	li	a3,32
    8950:	02d10da3          	sb	a3,59(sp)
    8954:	ec0ff06f          	j	8014 <_vfiprintf_r+0x194>
    8958:	00100713          	li	a4,1
    895c:	04e12223          	sw	a4,68(sp)
    8960:	000e0793          	mv	a5,t3
    8964:	05712623          	sw	s7,76(sp)
    8968:	05c12823          	sw	t3,80(sp)
    896c:	05c12423          	sw	t3,72(sp)
    8970:	00048713          	mv	a4,s1
    8974:	00870713          	addi	a4,a4,8
    8978:	931ff06f          	j	82a8 <_vfiprintf_r+0x428>
    897c:	00100593          	li	a1,1
    8980:	00000613          	li	a2,0
    8984:	00048713          	mv	a4,s1
    8988:	9f1ff06f          	j	8378 <_vfiprintf_r+0x4f8>
    898c:	41bb09b3          	sub	s3,s6,s11
    8990:	8d3052e3          	blez	s3,8254 <_vfiprintf_r+0x3d4>
    8994:	01000613          	li	a2,16
    8998:	7f365463          	bge	a2,s3,9180 <_vfiprintf_r+0x1300>
    899c:	00010eb7          	lui	t4,0x10
    89a0:	b5ce8e93          	addi	t4,t4,-1188 # fb5c <zeroes.0>
    89a4:	01612a23          	sw	s6,20(sp)
    89a8:	01000f13          	li	t5,16
    89ac:	00700f93          	li	t6,7
    89b0:	01c12623          	sw	t3,12(sp)
    89b4:	00612823          	sw	t1,16(sp)
    89b8:	01012c23          	sw	a6,24(sp)
    89bc:	000e8b13          	mv	s6,t4
    89c0:	0180006f          	j	89d8 <_vfiprintf_r+0xb58>
    89c4:	00268513          	addi	a0,a3,2
    89c8:	00870713          	addi	a4,a4,8
    89cc:	00060693          	mv	a3,a2
    89d0:	ff098993          	addi	s3,s3,-16
    89d4:	053f5c63          	bge	t5,s3,8a2c <_vfiprintf_r+0xbac>
    89d8:	01078793          	addi	a5,a5,16
    89dc:	00168613          	addi	a2,a3,1
    89e0:	01672023          	sw	s6,0(a4)
    89e4:	01e72223          	sw	t5,4(a4)
    89e8:	04f12423          	sw	a5,72(sp)
    89ec:	04c12223          	sw	a2,68(sp)
    89f0:	fccfdae3          	bge	t6,a2,89c4 <_vfiprintf_r+0xb44>
    89f4:	18078663          	beqz	a5,8b80 <_vfiprintf_r+0xd00>
    89f8:	04010613          	addi	a2,sp,64
    89fc:	00090593          	mv	a1,s2
    8a00:	000a0513          	mv	a0,s4
    8a04:	b88ff0ef          	jal	ra,7d8c <__sprint_r.part.0>
    8a08:	ec051263          	bnez	a0,80cc <_vfiprintf_r+0x24c>
    8a0c:	04412683          	lw	a3,68(sp)
    8a10:	01000f13          	li	t5,16
    8a14:	ff098993          	addi	s3,s3,-16
    8a18:	04812783          	lw	a5,72(sp)
    8a1c:	00048713          	mv	a4,s1
    8a20:	00168513          	addi	a0,a3,1
    8a24:	00700f93          	li	t6,7
    8a28:	fb3f48e3          	blt	t5,s3,89d8 <_vfiprintf_r+0xb58>
    8a2c:	000b0e93          	mv	t4,s6
    8a30:	00c12e03          	lw	t3,12(sp)
    8a34:	01012303          	lw	t1,16(sp)
    8a38:	01812803          	lw	a6,24(sp)
    8a3c:	01412b03          	lw	s6,20(sp)
    8a40:	013787b3          	add	a5,a5,s3
    8a44:	01d72023          	sw	t4,0(a4)
    8a48:	01372223          	sw	s3,4(a4)
    8a4c:	04f12423          	sw	a5,72(sp)
    8a50:	04a12223          	sw	a0,68(sp)
    8a54:	00700693          	li	a3,7
    8a58:	46a6d263          	bge	a3,a0,8ebc <_vfiprintf_r+0x103c>
    8a5c:	66078263          	beqz	a5,90c0 <_vfiprintf_r+0x1240>
    8a60:	04010613          	addi	a2,sp,64
    8a64:	00090593          	mv	a1,s2
    8a68:	000a0513          	mv	a0,s4
    8a6c:	01012a23          	sw	a6,20(sp)
    8a70:	00612823          	sw	t1,16(sp)
    8a74:	01c12623          	sw	t3,12(sp)
    8a78:	b14ff0ef          	jal	ra,7d8c <__sprint_r.part.0>
    8a7c:	e4051863          	bnez	a0,80cc <_vfiprintf_r+0x24c>
    8a80:	00c12e03          	lw	t3,12(sp)
    8a84:	04412683          	lw	a3,68(sp)
    8a88:	04812783          	lw	a5,72(sp)
    8a8c:	41cd0d33          	sub	s10,s10,t3
    8a90:	01412803          	lw	a6,20(sp)
    8a94:	01012303          	lw	t1,16(sp)
    8a98:	00048713          	mv	a4,s1
    8a9c:	00168593          	addi	a1,a3,1
    8aa0:	fba05e63          	blez	s10,825c <_vfiprintf_r+0x3dc>
    8aa4:	00010eb7          	lui	t4,0x10
    8aa8:	b5ce8e93          	addi	t4,t4,-1188 # fb5c <zeroes.0>
    8aac:	09a45e63          	bge	s0,s10,8b48 <_vfiprintf_r+0xcc8>
    8ab0:	01612a23          	sw	s6,20(sp)
    8ab4:	00700993          	li	s3,7
    8ab8:	000d0b13          	mv	s6,s10
    8abc:	01c12623          	sw	t3,12(sp)
    8ac0:	00612823          	sw	t1,16(sp)
    8ac4:	01012c23          	sw	a6,24(sp)
    8ac8:	000a8d13          	mv	s10,s5
    8acc:	0180006f          	j	8ae4 <_vfiprintf_r+0xc64>
    8ad0:	00268593          	addi	a1,a3,2
    8ad4:	00870713          	addi	a4,a4,8
    8ad8:	00060693          	mv	a3,a2
    8adc:	ff0b0b13          	addi	s6,s6,-16
    8ae0:	05645863          	bge	s0,s6,8b30 <_vfiprintf_r+0xcb0>
    8ae4:	01078793          	addi	a5,a5,16
    8ae8:	00168613          	addi	a2,a3,1
    8aec:	01572023          	sw	s5,0(a4)
    8af0:	00872223          	sw	s0,4(a4)
    8af4:	04f12423          	sw	a5,72(sp)
    8af8:	04c12223          	sw	a2,68(sp)
    8afc:	fcc9dae3          	bge	s3,a2,8ad0 <_vfiprintf_r+0xc50>
    8b00:	06078863          	beqz	a5,8b70 <_vfiprintf_r+0xcf0>
    8b04:	04010613          	addi	a2,sp,64
    8b08:	00090593          	mv	a1,s2
    8b0c:	000a0513          	mv	a0,s4
    8b10:	a7cff0ef          	jal	ra,7d8c <__sprint_r.part.0>
    8b14:	da051c63          	bnez	a0,80cc <_vfiprintf_r+0x24c>
    8b18:	04412683          	lw	a3,68(sp)
    8b1c:	ff0b0b13          	addi	s6,s6,-16
    8b20:	04812783          	lw	a5,72(sp)
    8b24:	00048713          	mv	a4,s1
    8b28:	00168593          	addi	a1,a3,1
    8b2c:	fb644ce3          	blt	s0,s6,8ae4 <_vfiprintf_r+0xc64>
    8b30:	000d0e93          	mv	t4,s10
    8b34:	00c12e03          	lw	t3,12(sp)
    8b38:	000b0d13          	mv	s10,s6
    8b3c:	01012303          	lw	t1,16(sp)
    8b40:	01812803          	lw	a6,24(sp)
    8b44:	01412b03          	lw	s6,20(sp)
    8b48:	01a787b3          	add	a5,a5,s10
    8b4c:	01d72023          	sw	t4,0(a4)
    8b50:	01a72223          	sw	s10,4(a4)
    8b54:	04f12423          	sw	a5,72(sp)
    8b58:	04b12223          	sw	a1,68(sp)
    8b5c:	00700693          	li	a3,7
    8b60:	20b6c863          	blt	a3,a1,8d70 <_vfiprintf_r+0xef0>
    8b64:	00870713          	addi	a4,a4,8
    8b68:	00158593          	addi	a1,a1,1
    8b6c:	ef0ff06f          	j	825c <_vfiprintf_r+0x3dc>
    8b70:	00100593          	li	a1,1
    8b74:	00000693          	li	a3,0
    8b78:	00048713          	mv	a4,s1
    8b7c:	f61ff06f          	j	8adc <_vfiprintf_r+0xc5c>
    8b80:	00100513          	li	a0,1
    8b84:	00000693          	li	a3,0
    8b88:	00048713          	mv	a4,s1
    8b8c:	e45ff06f          	j	89d0 <_vfiprintf_r+0xb50>
    8b90:	04078a63          	beqz	a5,8be4 <_vfiprintf_r+0xd64>
    8b94:	04010613          	addi	a2,sp,64
    8b98:	00090593          	mv	a1,s2
    8b9c:	000a0513          	mv	a0,s4
    8ba0:	03012423          	sw	a6,40(sp)
    8ba4:	00612c23          	sw	t1,24(sp)
    8ba8:	01c12a23          	sw	t3,20(sp)
    8bac:	00512823          	sw	t0,16(sp)
    8bb0:	01f12623          	sw	t6,12(sp)
    8bb4:	9d8ff0ef          	jal	ra,7d8c <__sprint_r.part.0>
    8bb8:	d0051a63          	bnez	a0,80cc <_vfiprintf_r+0x24c>
    8bbc:	04412683          	lw	a3,68(sp)
    8bc0:	04812783          	lw	a5,72(sp)
    8bc4:	02812803          	lw	a6,40(sp)
    8bc8:	01812303          	lw	t1,24(sp)
    8bcc:	01412e03          	lw	t3,20(sp)
    8bd0:	01012283          	lw	t0,16(sp)
    8bd4:	00c12f83          	lw	t6,12(sp)
    8bd8:	00048713          	mv	a4,s1
    8bdc:	00168593          	addi	a1,a3,1
    8be0:	dfcff06f          	j	81dc <_vfiprintf_r+0x35c>
    8be4:	300f8063          	beqz	t6,8ee4 <_vfiprintf_r+0x1064>
    8be8:	03c10793          	addi	a5,sp,60
    8bec:	04f12623          	sw	a5,76(sp)
    8bf0:	00200793          	li	a5,2
    8bf4:	04f12823          	sw	a5,80(sp)
    8bf8:	00100593          	li	a1,1
    8bfc:	00048713          	mv	a4,s1
    8c00:	00058693          	mv	a3,a1
    8c04:	00870713          	addi	a4,a4,8
    8c08:	00158593          	addi	a1,a1,1
    8c0c:	e40ff06f          	j	824c <_vfiprintf_r+0x3cc>
    8c10:	00200693          	li	a3,2
    8c14:	00060313          	mv	t1,a2
    8c18:	9e0682e3          	beqz	a3,85fc <_vfiprintf_r+0x77c>
    8c1c:	00812503          	lw	a0,8(sp)
    8c20:	0f010b93          	addi	s7,sp,240
    8c24:	00f7f693          	andi	a3,a5,15
    8c28:	00d506b3          	add	a3,a0,a3
    8c2c:	0006c603          	lbu	a2,0(a3)
    8c30:	0047d793          	srli	a5,a5,0x4
    8c34:	01c59693          	slli	a3,a1,0x1c
    8c38:	00f6e7b3          	or	a5,a3,a5
    8c3c:	0045d593          	srli	a1,a1,0x4
    8c40:	fecb8fa3          	sb	a2,-1(s7)
    8c44:	00b7e6b3          	or	a3,a5,a1
    8c48:	fffb8b93          	addi	s7,s7,-1
    8c4c:	fc069ce3          	bnez	a3,8c24 <_vfiprintf_r+0xda4>
    8c50:	0f010793          	addi	a5,sp,240
    8c54:	41778e33          	sub	t3,a5,s7
    8c58:	000e0d93          	mv	s11,t3
    8c5c:	adae5ae3          	bge	t3,s10,8730 <_vfiprintf_r+0x8b0>
    8c60:	000d0d93          	mv	s11,s10
    8c64:	acdff06f          	j	8730 <_vfiprintf_r+0x8b0>
    8c68:	01000593          	li	a1,16
    8c6c:	4f35d663          	bge	a1,s3,9158 <_vfiprintf_r+0x12d8>
    8c70:	00010eb7          	lui	t4,0x10
    8c74:	b6ce8e93          	addi	t4,t4,-1172 # fb6c <blanks.1>
    8c78:	03612423          	sw	s6,40(sp)
    8c7c:	01000f13          	li	t5,16
    8c80:	00700393          	li	t2,7
    8c84:	01f12623          	sw	t6,12(sp)
    8c88:	00512823          	sw	t0,16(sp)
    8c8c:	01c12a23          	sw	t3,20(sp)
    8c90:	00612c23          	sw	t1,24(sp)
    8c94:	03012623          	sw	a6,44(sp)
    8c98:	000e8b13          	mv	s6,t4
    8c9c:	01c0006f          	j	8cb8 <_vfiprintf_r+0xe38>
    8ca0:	00268513          	addi	a0,a3,2
    8ca4:	00870713          	addi	a4,a4,8
    8ca8:	00060693          	mv	a3,a2
    8cac:	ff098993          	addi	s3,s3,-16
    8cb0:	053f5c63          	bge	t5,s3,8d08 <_vfiprintf_r+0xe88>
    8cb4:	00168613          	addi	a2,a3,1
    8cb8:	01078793          	addi	a5,a5,16
    8cbc:	01672023          	sw	s6,0(a4)
    8cc0:	01e72223          	sw	t5,4(a4)
    8cc4:	04f12423          	sw	a5,72(sp)
    8cc8:	04c12223          	sw	a2,68(sp)
    8ccc:	fcc3dae3          	bge	t2,a2,8ca0 <_vfiprintf_r+0xe20>
    8cd0:	08078063          	beqz	a5,8d50 <_vfiprintf_r+0xed0>
    8cd4:	04010613          	addi	a2,sp,64
    8cd8:	00090593          	mv	a1,s2
    8cdc:	000a0513          	mv	a0,s4
    8ce0:	8acff0ef          	jal	ra,7d8c <__sprint_r.part.0>
    8ce4:	be051463          	bnez	a0,80cc <_vfiprintf_r+0x24c>
    8ce8:	04412683          	lw	a3,68(sp)
    8cec:	01000f13          	li	t5,16
    8cf0:	ff098993          	addi	s3,s3,-16
    8cf4:	04812783          	lw	a5,72(sp)
    8cf8:	00048713          	mv	a4,s1
    8cfc:	00168513          	addi	a0,a3,1
    8d00:	00700393          	li	t2,7
    8d04:	fb3f48e3          	blt	t5,s3,8cb4 <_vfiprintf_r+0xe34>
    8d08:	000b0e93          	mv	t4,s6
    8d0c:	00c12f83          	lw	t6,12(sp)
    8d10:	01012283          	lw	t0,16(sp)
    8d14:	01412e03          	lw	t3,20(sp)
    8d18:	01812303          	lw	t1,24(sp)
    8d1c:	02c12803          	lw	a6,44(sp)
    8d20:	02812b03          	lw	s6,40(sp)
    8d24:	013787b3          	add	a5,a5,s3
    8d28:	01d72023          	sw	t4,0(a4)
    8d2c:	01372223          	sw	s3,4(a4)
    8d30:	04f12423          	sw	a5,72(sp)
    8d34:	04a12223          	sw	a0,68(sp)
    8d38:	00700693          	li	a3,7
    8d3c:	12a6c063          	blt	a3,a0,8e5c <_vfiprintf_r+0xfdc>
    8d40:	00870713          	addi	a4,a4,8
    8d44:	00150593          	addi	a1,a0,1
    8d48:	00050693          	mv	a3,a0
    8d4c:	c58ff06f          	j	81a4 <_vfiprintf_r+0x324>
    8d50:	00000693          	li	a3,0
    8d54:	00100513          	li	a0,1
    8d58:	00048713          	mv	a4,s1
    8d5c:	f51ff06f          	j	8cac <_vfiprintf_r+0xe2c>
    8d60:	01bb5463          	bge	s6,s11,8d68 <_vfiprintf_r+0xee8>
    8d64:	000d8b13          	mv	s6,s11
    8d68:	016c8cb3          	add	s9,s9,s6
    8d6c:	d5cff06f          	j	82c8 <_vfiprintf_r+0x448>
    8d70:	be0784e3          	beqz	a5,8958 <_vfiprintf_r+0xad8>
    8d74:	04010613          	addi	a2,sp,64
    8d78:	00090593          	mv	a1,s2
    8d7c:	000a0513          	mv	a0,s4
    8d80:	01012a23          	sw	a6,20(sp)
    8d84:	00612823          	sw	t1,16(sp)
    8d88:	01c12623          	sw	t3,12(sp)
    8d8c:	800ff0ef          	jal	ra,7d8c <__sprint_r.part.0>
    8d90:	b2051e63          	bnez	a0,80cc <_vfiprintf_r+0x24c>
    8d94:	04412583          	lw	a1,68(sp)
    8d98:	04812783          	lw	a5,72(sp)
    8d9c:	01412803          	lw	a6,20(sp)
    8da0:	01012303          	lw	t1,16(sp)
    8da4:	00c12e03          	lw	t3,12(sp)
    8da8:	00048713          	mv	a4,s1
    8dac:	00158593          	addi	a1,a1,1
    8db0:	cacff06f          	j	825c <_vfiprintf_r+0x3dc>
    8db4:	04012223          	sw	zero,68(sp)
    8db8:	00048713          	mv	a4,s1
    8dbc:	a28ff06f          	j	7fe4 <_vfiprintf_r+0x164>
    8dc0:	20037693          	andi	a3,t1,512
    8dc4:	34069a63          	bnez	a3,9118 <_vfiprintf_r+0x1298>
    8dc8:	41f7dd93          	srai	s11,a5,0x1f
    8dcc:	00078993          	mv	s3,a5
    8dd0:	000d8693          	mv	a3,s11
    8dd4:	f00ff06f          	j	84d4 <_vfiprintf_r+0x654>
    8dd8:	0106f613          	andi	a2,a3,16
    8ddc:	00082783          	lw	a5,0(a6)
    8de0:	00480813          	addi	a6,a6,4
    8de4:	02061263          	bnez	a2,8e08 <_vfiprintf_r+0xf88>
    8de8:	0406f613          	andi	a2,a3,64
    8dec:	00060a63          	beqz	a2,8e00 <_vfiprintf_r+0xf80>
    8df0:	01079793          	slli	a5,a5,0x10
    8df4:	0107d793          	srli	a5,a5,0x10
    8df8:	00000593          	li	a1,0
    8dfc:	f38ff06f          	j	8534 <_vfiprintf_r+0x6b4>
    8e00:	2006f613          	andi	a2,a3,512
    8e04:	2e061863          	bnez	a2,90f4 <_vfiprintf_r+0x1274>
    8e08:	00000593          	li	a1,0
    8e0c:	f28ff06f          	j	8534 <_vfiprintf_r+0x6b4>
    8e10:	010e7693          	andi	a3,t3,16
    8e14:	00082783          	lw	a5,0(a6)
    8e18:	00480813          	addi	a6,a6,4
    8e1c:	02069263          	bnez	a3,8e40 <_vfiprintf_r+0xfc0>
    8e20:	040e7693          	andi	a3,t3,64
    8e24:	00068a63          	beqz	a3,8e38 <_vfiprintf_r+0xfb8>
    8e28:	01079993          	slli	s3,a5,0x10
    8e2c:	0109d993          	srli	s3,s3,0x10
    8e30:	00000d93          	li	s11,0
    8e34:	945ff06f          	j	8778 <_vfiprintf_r+0x8f8>
    8e38:	200e7693          	andi	a3,t3,512
    8e3c:	2c069263          	bnez	a3,9100 <_vfiprintf_r+0x1280>
    8e40:	00078993          	mv	s3,a5
    8e44:	00000d93          	li	s11,0
    8e48:	931ff06f          	j	8778 <_vfiprintf_r+0x8f8>
    8e4c:	00100593          	li	a1,1
    8e50:	00000693          	li	a3,0
    8e54:	00048713          	mv	a4,s1
    8e58:	bf4ff06f          	j	824c <_vfiprintf_r+0x3cc>
    8e5c:	18078263          	beqz	a5,8fe0 <_vfiprintf_r+0x1160>
    8e60:	04010613          	addi	a2,sp,64
    8e64:	00090593          	mv	a1,s2
    8e68:	000a0513          	mv	a0,s4
    8e6c:	03012423          	sw	a6,40(sp)
    8e70:	00612c23          	sw	t1,24(sp)
    8e74:	01c12a23          	sw	t3,20(sp)
    8e78:	00512823          	sw	t0,16(sp)
    8e7c:	01f12623          	sw	t6,12(sp)
    8e80:	f0dfe0ef          	jal	ra,7d8c <__sprint_r.part.0>
    8e84:	a4051463          	bnez	a0,80cc <_vfiprintf_r+0x24c>
    8e88:	04412683          	lw	a3,68(sp)
    8e8c:	04812783          	lw	a5,72(sp)
    8e90:	02812803          	lw	a6,40(sp)
    8e94:	01812303          	lw	t1,24(sp)
    8e98:	01412e03          	lw	t3,20(sp)
    8e9c:	01012283          	lw	t0,16(sp)
    8ea0:	00c12f83          	lw	t6,12(sp)
    8ea4:	00048713          	mv	a4,s1
    8ea8:	00168593          	addi	a1,a3,1
    8eac:	af8ff06f          	j	81a4 <_vfiprintf_r+0x324>
    8eb0:	00000d93          	li	s11,0
    8eb4:	0f010b93          	addi	s7,sp,240
    8eb8:	879ff06f          	j	8730 <_vfiprintf_r+0x8b0>
    8ebc:	00870713          	addi	a4,a4,8
    8ec0:	00150593          	addi	a1,a0,1
    8ec4:	00050693          	mv	a3,a0
    8ec8:	b8cff06f          	j	8254 <_vfiprintf_r+0x3d4>
    8ecc:	00082783          	lw	a5,0(a6)
    8ed0:	41fcd693          	srai	a3,s9,0x1f
    8ed4:	00480813          	addi	a6,a6,4
    8ed8:	0197a023          	sw	s9,0(a5)
    8edc:	00d7a223          	sw	a3,4(a5)
    8ee0:	88cff06f          	j	7f6c <_vfiprintf_r+0xec>
    8ee4:	00000693          	li	a3,0
    8ee8:	00100593          	li	a1,1
    8eec:	00048713          	mv	a4,s1
    8ef0:	b5cff06f          	j	824c <_vfiprintf_r+0x3cc>
    8ef4:	000d0d93          	mv	s11,s10
    8ef8:	00050b93          	mv	s7,a0
    8efc:	835ff06f          	j	8730 <_vfiprintf_r+0x8b0>
    8f00:	000d8713          	mv	a4,s11
    8f04:	000b8693          	mv	a3,s7
    8f08:	e10ff06f          	j	8518 <_vfiprintf_r+0x698>
    8f0c:	000d8713          	mv	a4,s11
    8f10:	000b8e13          	mv	t3,s7
    8f14:	849ff06f          	j	875c <_vfiprintf_r+0x8dc>
    8f18:	0000f7b7          	lui	a5,0xf
    8f1c:	48878793          	addi	a5,a5,1160 # f488 <hex_symbols.0+0x34>
    8f20:	000b8313          	mv	t1,s7
    8f24:	00f12423          	sw	a5,8(sp)
    8f28:	02037793          	andi	a5,t1,32
    8f2c:	000d8713          	mv	a4,s11
    8f30:	04078e63          	beqz	a5,8f8c <_vfiprintf_r+0x110c>
    8f34:	00780813          	addi	a6,a6,7
    8f38:	ff887813          	andi	a6,a6,-8
    8f3c:	00082783          	lw	a5,0(a6)
    8f40:	00482583          	lw	a1,4(a6)
    8f44:	00880813          	addi	a6,a6,8
    8f48:	00137693          	andi	a3,t1,1
    8f4c:	00068e63          	beqz	a3,8f68 <_vfiprintf_r+0x10e8>
    8f50:	00b7e6b3          	or	a3,a5,a1
    8f54:	00068a63          	beqz	a3,8f68 <_vfiprintf_r+0x10e8>
    8f58:	03000693          	li	a3,48
    8f5c:	02d10e23          	sb	a3,60(sp)
    8f60:	02c10ea3          	sb	a2,61(sp)
    8f64:	00236313          	ori	t1,t1,2
    8f68:	bff37313          	andi	t1,t1,-1025
    8f6c:	e50ff06f          	j	85bc <_vfiprintf_r+0x73c>
    8f70:	0000f7b7          	lui	a5,0xf
    8f74:	47478793          	addi	a5,a5,1140 # f474 <hex_symbols.0+0x20>
    8f78:	000b8313          	mv	t1,s7
    8f7c:	00f12423          	sw	a5,8(sp)
    8f80:	02037793          	andi	a5,t1,32
    8f84:	000d8713          	mv	a4,s11
    8f88:	fa0796e3          	bnez	a5,8f34 <_vfiprintf_r+0x10b4>
    8f8c:	01037693          	andi	a3,t1,16
    8f90:	00082783          	lw	a5,0(a6)
    8f94:	00480813          	addi	a6,a6,4
    8f98:	0a069a63          	bnez	a3,904c <_vfiprintf_r+0x11cc>
    8f9c:	04037693          	andi	a3,t1,64
    8fa0:	0a068263          	beqz	a3,9044 <_vfiprintf_r+0x11c4>
    8fa4:	01079793          	slli	a5,a5,0x10
    8fa8:	0107d793          	srli	a5,a5,0x10
    8fac:	00000593          	li	a1,0
    8fb0:	f99ff06f          	j	8f48 <_vfiprintf_r+0x10c8>
    8fb4:	000b8513          	mv	a0,s7
    8fb8:	8b4fe0ef          	jal	ra,706c <strlen>
    8fbc:	fff54d93          	not	s11,a0
    8fc0:	41fddd93          	srai	s11,s11,0x1f
    8fc4:	00c12303          	lw	t1,12(sp)
    8fc8:	01012703          	lw	a4,16(sp)
    8fcc:	00050e13          	mv	t3,a0
    8fd0:	01b57db3          	and	s11,a0,s11
    8fd4:	00098813          	mv	a6,s3
    8fd8:	00000d13          	li	s10,0
    8fdc:	f54ff06f          	j	8730 <_vfiprintf_r+0x8b0>
    8fe0:	03b14703          	lbu	a4,59(sp)
    8fe4:	10070063          	beqz	a4,90e4 <_vfiprintf_r+0x1264>
    8fe8:	03b10793          	addi	a5,sp,59
    8fec:	04f12623          	sw	a5,76(sp)
    8ff0:	00100793          	li	a5,1
    8ff4:	04f12823          	sw	a5,80(sp)
    8ff8:	00100593          	li	a1,1
    8ffc:	00048713          	mv	a4,s1
    9000:	9d0ff06f          	j	81d0 <_vfiprintf_r+0x350>
    9004:	02012783          	lw	a5,32(sp)
    9008:	02412583          	lw	a1,36(sp)
    900c:	00000b13          	li	s6,0
    9010:	40fa0a33          	sub	s4,s4,a5
    9014:	00078613          	mv	a2,a5
    9018:	000a0513          	mv	a0,s4
    901c:	8dcfe0ef          	jal	ra,70f8 <strncpy>
    9020:	00194703          	lbu	a4,1(s2)
    9024:	00a00613          	li	a2,10
    9028:	00000693          	li	a3,0
    902c:	00e03733          	snez	a4,a4
    9030:	00098513          	mv	a0,s3
    9034:	000d8593          	mv	a1,s11
    9038:	00e90933          	add	s2,s2,a4
    903c:	321010ef          	jal	ra,ab5c <__udivdi3>
    9040:	fb4ff06f          	j	87f4 <_vfiprintf_r+0x974>
    9044:	20037693          	andi	a3,t1,512
    9048:	0c069263          	bnez	a3,910c <_vfiprintf_r+0x128c>
    904c:	00000593          	li	a1,0
    9050:	ef9ff06f          	j	8f48 <_vfiprintf_r+0x10c8>
    9054:	00068313          	mv	t1,a3
    9058:	00000693          	li	a3,0
    905c:	da068063          	beqz	a3,85fc <_vfiprintf_r+0x77c>
    9060:	bbdff06f          	j	8c1c <_vfiprintf_r+0xd9c>
    9064:	001c4783          	lbu	a5,1(s8)
    9068:	200beb93          	ori	s7,s7,512
    906c:	001c0c13          	addi	s8,s8,1
    9070:	fa5fe06f          	j	8014 <_vfiprintf_r+0x194>
    9074:	001c4783          	lbu	a5,1(s8)
    9078:	020beb93          	ori	s7,s7,32
    907c:	001c0c13          	addi	s8,s8,1
    9080:	f95fe06f          	j	8014 <_vfiprintf_r+0x194>
    9084:	00082783          	lw	a5,0(a6)
    9088:	00480813          	addi	a6,a6,4
    908c:	0197a023          	sw	s9,0(a5)
    9090:	eddfe06f          	j	7f6c <_vfiprintf_r+0xec>
    9094:	00600793          	li	a5,6
    9098:	000d0e13          	mv	t3,s10
    909c:	05a7e063          	bltu	a5,s10,90dc <_vfiprintf_r+0x125c>
    90a0:	0000fbb7          	lui	s7,0xf
    90a4:	000e0d93          	mv	s11,t3
    90a8:	00098813          	mv	a6,s3
    90ac:	49cb8b93          	addi	s7,s7,1180 # f49c <hex_symbols.0+0x48>
    90b0:	8c4ff06f          	j	8174 <_vfiprintf_r+0x2f4>
    90b4:	00000793          	li	a5,0
    90b8:	00000593          	li	a1,0
    90bc:	b61ff06f          	j	8c1c <_vfiprintf_r+0xd9c>
    90c0:	00100593          	li	a1,1
    90c4:	00000693          	li	a3,0
    90c8:	00048713          	mv	a4,s1
    90cc:	988ff06f          	j	8254 <_vfiprintf_r+0x3d4>
    90d0:	00900713          	li	a4,9
    90d4:	f3376063          	bltu	a4,s3,87f4 <_vfiprintf_r+0x974>
    90d8:	f68ff06f          	j	8840 <_vfiprintf_r+0x9c0>
    90dc:	00600e13          	li	t3,6
    90e0:	fc1ff06f          	j	90a0 <_vfiprintf_r+0x1220>
    90e4:	00000693          	li	a3,0
    90e8:	00100593          	li	a1,1
    90ec:	00048713          	mv	a4,s1
    90f0:	8ecff06f          	j	81dc <_vfiprintf_r+0x35c>
    90f4:	0ff7f793          	zext.b	a5,a5
    90f8:	00000593          	li	a1,0
    90fc:	c38ff06f          	j	8534 <_vfiprintf_r+0x6b4>
    9100:	0ff7f993          	zext.b	s3,a5
    9104:	00000d93          	li	s11,0
    9108:	e70ff06f          	j	8778 <_vfiprintf_r+0x8f8>
    910c:	0ff7f793          	zext.b	a5,a5
    9110:	00000593          	li	a1,0
    9114:	e35ff06f          	j	8f48 <_vfiprintf_r+0x10c8>
    9118:	01879993          	slli	s3,a5,0x18
    911c:	4189d993          	srai	s3,s3,0x18
    9120:	41f9dd93          	srai	s11,s3,0x1f
    9124:	000d8693          	mv	a3,s11
    9128:	bacff06f          	j	84d4 <_vfiprintf_r+0x654>
    912c:	00082783          	lw	a5,0(a6)
    9130:	00480813          	addi	a6,a6,4
    9134:	01979023          	sh	s9,0(a5)
    9138:	e35fe06f          	j	7f6c <_vfiprintf_r+0xec>
    913c:	03000793          	li	a5,48
    9140:	dd8ff06f          	j	8718 <_vfiprintf_r+0x898>
    9144:	000d0d93          	mv	s11,s10
    9148:	000d0e13          	mv	t3,s10
    914c:	00098813          	mv	a6,s3
    9150:	00000d13          	li	s10,0
    9154:	ddcff06f          	j	8730 <_vfiprintf_r+0x8b0>
    9158:	00010eb7          	lui	t4,0x10
    915c:	00060513          	mv	a0,a2
    9160:	b6ce8e93          	addi	t4,t4,-1172 # fb6c <blanks.1>
    9164:	bc1ff06f          	j	8d24 <_vfiprintf_r+0xea4>
    9168:	00010eb7          	lui	t4,0x10
    916c:	00160593          	addi	a1,a2,1
    9170:	b6ce8e93          	addi	t4,t4,-1172 # fb6c <blanks.1>
    9174:	a64ff06f          	j	83d8 <_vfiprintf_r+0x558>
    9178:	fff00b13          	li	s6,-1
    917c:	f65fe06f          	j	80e0 <_vfiprintf_r+0x260>
    9180:	00010eb7          	lui	t4,0x10
    9184:	00058513          	mv	a0,a1
    9188:	b5ce8e93          	addi	t4,t4,-1188 # fb5c <zeroes.0>
    918c:	8b5ff06f          	j	8a40 <_vfiprintf_r+0xbc0>
    9190:	00082d03          	lw	s10,0(a6)
    9194:	00480813          	addi	a6,a6,4
    9198:	000d5463          	bgez	s10,91a0 <_vfiprintf_r+0x1320>
    919c:	fff00d13          	li	s10,-1
    91a0:	001c4783          	lbu	a5,1(s8)
    91a4:	00068c13          	mv	s8,a3
    91a8:	e6dfe06f          	j	8014 <_vfiprintf_r+0x194>

000091ac <__sbprintf>:
    91ac:	00c59783          	lh	a5,12(a1)
    91b0:	00e5d703          	lhu	a4,14(a1)
    91b4:	0645a303          	lw	t1,100(a1)
    91b8:	ffd7f793          	andi	a5,a5,-3
    91bc:	01079793          	slli	a5,a5,0x10
    91c0:	01c5a883          	lw	a7,28(a1)
    91c4:	0245a803          	lw	a6,36(a1)
    91c8:	01071713          	slli	a4,a4,0x10
    91cc:	0107d793          	srli	a5,a5,0x10
    91d0:	b8010113          	addi	sp,sp,-1152
    91d4:	00e7e7b3          	or	a5,a5,a4
    91d8:	46812c23          	sw	s0,1144(sp)
    91dc:	40000713          	li	a4,1024
    91e0:	00f12a23          	sw	a5,20(sp)
    91e4:	00058413          	mv	s0,a1
    91e8:	07010793          	addi	a5,sp,112
    91ec:	00810593          	addi	a1,sp,8
    91f0:	46912a23          	sw	s1,1140(sp)
    91f4:	47212823          	sw	s2,1136(sp)
    91f8:	46112e23          	sw	ra,1148(sp)
    91fc:	00050913          	mv	s2,a0
    9200:	06612623          	sw	t1,108(sp)
    9204:	03112223          	sw	a7,36(sp)
    9208:	03012623          	sw	a6,44(sp)
    920c:	00f12423          	sw	a5,8(sp)
    9210:	00f12c23          	sw	a5,24(sp)
    9214:	00e12823          	sw	a4,16(sp)
    9218:	00e12e23          	sw	a4,28(sp)
    921c:	02012023          	sw	zero,32(sp)
    9220:	c61fe0ef          	jal	ra,7e80 <_vfiprintf_r>
    9224:	00050493          	mv	s1,a0
    9228:	02055c63          	bgez	a0,9260 <__sbprintf+0xb4>
    922c:	01415783          	lhu	a5,20(sp)
    9230:	0407f793          	andi	a5,a5,64
    9234:	00078863          	beqz	a5,9244 <__sbprintf+0x98>
    9238:	00c45783          	lhu	a5,12(s0)
    923c:	0407e793          	ori	a5,a5,64
    9240:	00f41623          	sh	a5,12(s0)
    9244:	47c12083          	lw	ra,1148(sp)
    9248:	47812403          	lw	s0,1144(sp)
    924c:	47012903          	lw	s2,1136(sp)
    9250:	00048513          	mv	a0,s1
    9254:	47412483          	lw	s1,1140(sp)
    9258:	48010113          	addi	sp,sp,1152
    925c:	00008067          	ret
    9260:	00810593          	addi	a1,sp,8
    9264:	00090513          	mv	a0,s2
    9268:	3e4000ef          	jal	ra,964c <_fflush_r>
    926c:	fc0500e3          	beqz	a0,922c <__sbprintf+0x80>
    9270:	fff00493          	li	s1,-1
    9274:	fb9ff06f          	j	922c <__sbprintf+0x80>

00009278 <__ascii_wctomb>:
    9278:	02058463          	beqz	a1,92a0 <__ascii_wctomb+0x28>
    927c:	0ff00793          	li	a5,255
    9280:	00c7e863          	bltu	a5,a2,9290 <__ascii_wctomb+0x18>
    9284:	00c58023          	sb	a2,0(a1)
    9288:	00100513          	li	a0,1
    928c:	00008067          	ret
    9290:	08a00793          	li	a5,138
    9294:	00f52023          	sw	a5,0(a0)
    9298:	fff00513          	li	a0,-1
    929c:	00008067          	ret
    92a0:	00000513          	li	a0,0
    92a4:	00008067          	ret

000092a8 <__swsetup_r>:
    92a8:	1a81a783          	lw	a5,424(gp) # 800009a8 <_impure_ptr>
    92ac:	ff010113          	addi	sp,sp,-16
    92b0:	00812423          	sw	s0,8(sp)
    92b4:	00912223          	sw	s1,4(sp)
    92b8:	00112623          	sw	ra,12(sp)
    92bc:	00050493          	mv	s1,a0
    92c0:	00058413          	mv	s0,a1
    92c4:	00078663          	beqz	a5,92d0 <__swsetup_r+0x28>
    92c8:	0387a703          	lw	a4,56(a5)
    92cc:	08070063          	beqz	a4,934c <__swsetup_r+0xa4>
    92d0:	00c41783          	lh	a5,12(s0)
    92d4:	0087f713          	andi	a4,a5,8
    92d8:	08070463          	beqz	a4,9360 <__swsetup_r+0xb8>
    92dc:	01042703          	lw	a4,16(s0)
    92e0:	0a070063          	beqz	a4,9380 <__swsetup_r+0xd8>
    92e4:	0017f693          	andi	a3,a5,1
    92e8:	02068863          	beqz	a3,9318 <__swsetup_r+0x70>
    92ec:	01442683          	lw	a3,20(s0)
    92f0:	00042423          	sw	zero,8(s0)
    92f4:	00000513          	li	a0,0
    92f8:	40d006b3          	neg	a3,a3
    92fc:	00d42c23          	sw	a3,24(s0)
    9300:	02070a63          	beqz	a4,9334 <__swsetup_r+0x8c>
    9304:	00c12083          	lw	ra,12(sp)
    9308:	00812403          	lw	s0,8(sp)
    930c:	00412483          	lw	s1,4(sp)
    9310:	01010113          	addi	sp,sp,16
    9314:	00008067          	ret
    9318:	0027f693          	andi	a3,a5,2
    931c:	00000613          	li	a2,0
    9320:	00069463          	bnez	a3,9328 <__swsetup_r+0x80>
    9324:	01442603          	lw	a2,20(s0)
    9328:	00c42423          	sw	a2,8(s0)
    932c:	00000513          	li	a0,0
    9330:	fc071ae3          	bnez	a4,9304 <__swsetup_r+0x5c>
    9334:	0807f713          	andi	a4,a5,128
    9338:	fc0706e3          	beqz	a4,9304 <__swsetup_r+0x5c>
    933c:	0407e793          	ori	a5,a5,64
    9340:	00f41623          	sh	a5,12(s0)
    9344:	fff00513          	li	a0,-1
    9348:	fbdff06f          	j	9304 <__swsetup_r+0x5c>
    934c:	00078513          	mv	a0,a5
    9350:	4ec000ef          	jal	ra,983c <__sinit>
    9354:	00c41783          	lh	a5,12(s0)
    9358:	0087f713          	andi	a4,a5,8
    935c:	f80710e3          	bnez	a4,92dc <__swsetup_r+0x34>
    9360:	0107f713          	andi	a4,a5,16
    9364:	06070a63          	beqz	a4,93d8 <__swsetup_r+0x130>
    9368:	0047f713          	andi	a4,a5,4
    936c:	02071c63          	bnez	a4,93a4 <__swsetup_r+0xfc>
    9370:	01042703          	lw	a4,16(s0)
    9374:	0087e793          	ori	a5,a5,8
    9378:	00f41623          	sh	a5,12(s0)
    937c:	f60714e3          	bnez	a4,92e4 <__swsetup_r+0x3c>
    9380:	2807f693          	andi	a3,a5,640
    9384:	20000613          	li	a2,512
    9388:	f4c68ee3          	beq	a3,a2,92e4 <__swsetup_r+0x3c>
    938c:	00040593          	mv	a1,s0
    9390:	00048513          	mv	a0,s1
    9394:	335000ef          	jal	ra,9ec8 <__smakebuf_r>
    9398:	00c41783          	lh	a5,12(s0)
    939c:	01042703          	lw	a4,16(s0)
    93a0:	f45ff06f          	j	92e4 <__swsetup_r+0x3c>
    93a4:	03042583          	lw	a1,48(s0)
    93a8:	00058e63          	beqz	a1,93c4 <__swsetup_r+0x11c>
    93ac:	04040713          	addi	a4,s0,64
    93b0:	00e58863          	beq	a1,a4,93c0 <__swsetup_r+0x118>
    93b4:	00048513          	mv	a0,s1
    93b8:	a38fa0ef          	jal	ra,35f0 <_free_r>
    93bc:	00c41783          	lh	a5,12(s0)
    93c0:	02042823          	sw	zero,48(s0)
    93c4:	01042703          	lw	a4,16(s0)
    93c8:	fdb7f793          	andi	a5,a5,-37
    93cc:	00042223          	sw	zero,4(s0)
    93d0:	00e42023          	sw	a4,0(s0)
    93d4:	fa1ff06f          	j	9374 <__swsetup_r+0xcc>
    93d8:	00900713          	li	a4,9
    93dc:	00e4a023          	sw	a4,0(s1)
    93e0:	0407e793          	ori	a5,a5,64
    93e4:	f5dff06f          	j	9340 <__swsetup_r+0x98>

000093e8 <abort>:
    93e8:	ff010113          	addi	sp,sp,-16
    93ec:	00600513          	li	a0,6
    93f0:	00112623          	sw	ra,12(sp)
    93f4:	465000ef          	jal	ra,a058 <raise>
    93f8:	00100513          	li	a0,1
    93fc:	478010ef          	jal	ra,a874 <_exit>

00009400 <__sflush_r>:
    9400:	00c59783          	lh	a5,12(a1)
    9404:	fe010113          	addi	sp,sp,-32
    9408:	00812c23          	sw	s0,24(sp)
    940c:	01312623          	sw	s3,12(sp)
    9410:	00112e23          	sw	ra,28(sp)
    9414:	00912a23          	sw	s1,20(sp)
    9418:	01212823          	sw	s2,16(sp)
    941c:	0087f713          	andi	a4,a5,8
    9420:	00058413          	mv	s0,a1
    9424:	00050993          	mv	s3,a0
    9428:	12071263          	bnez	a4,954c <__sflush_r+0x14c>
    942c:	00001737          	lui	a4,0x1
    9430:	80070713          	addi	a4,a4,-2048 # 800 <neorv32_rte_setup+0x34>
    9434:	0045a683          	lw	a3,4(a1)
    9438:	00e7e733          	or	a4,a5,a4
    943c:	00e59623          	sh	a4,12(a1)
    9440:	18d05863          	blez	a3,95d0 <__sflush_r+0x1d0>
    9444:	02842803          	lw	a6,40(s0)
    9448:	0e080263          	beqz	a6,952c <__sflush_r+0x12c>
    944c:	00c7d793          	srli	a5,a5,0xc
    9450:	0009a483          	lw	s1,0(s3)
    9454:	0017f793          	andi	a5,a5,1
    9458:	0009a023          	sw	zero,0(s3)
    945c:	01c42583          	lw	a1,28(s0)
    9460:	18079063          	bnez	a5,95e0 <__sflush_r+0x1e0>
    9464:	00000613          	li	a2,0
    9468:	00100693          	li	a3,1
    946c:	00098513          	mv	a0,s3
    9470:	000800e7          	jalr	a6
    9474:	fff00793          	li	a5,-1
    9478:	00050613          	mv	a2,a0
    947c:	1af50063          	beq	a0,a5,961c <__sflush_r+0x21c>
    9480:	00c41703          	lh	a4,12(s0)
    9484:	02842803          	lw	a6,40(s0)
    9488:	01c42583          	lw	a1,28(s0)
    948c:	00477713          	andi	a4,a4,4
    9490:	00070e63          	beqz	a4,94ac <__sflush_r+0xac>
    9494:	00442703          	lw	a4,4(s0)
    9498:	03042783          	lw	a5,48(s0)
    949c:	40e60633          	sub	a2,a2,a4
    94a0:	00078663          	beqz	a5,94ac <__sflush_r+0xac>
    94a4:	03c42783          	lw	a5,60(s0)
    94a8:	40f60633          	sub	a2,a2,a5
    94ac:	00000693          	li	a3,0
    94b0:	00098513          	mv	a0,s3
    94b4:	000800e7          	jalr	a6
    94b8:	fff00793          	li	a5,-1
    94bc:	12f51663          	bne	a0,a5,95e8 <__sflush_r+0x1e8>
    94c0:	0009a683          	lw	a3,0(s3)
    94c4:	01d00793          	li	a5,29
    94c8:	0cd7ee63          	bltu	a5,a3,95a4 <__sflush_r+0x1a4>
    94cc:	dfc00737          	lui	a4,0xdfc00
    94d0:	ffe70713          	addi	a4,a4,-2 # dfbffffe <__ctr0_io_space_begin+0xdfc001fe>
    94d4:	40d75733          	sra	a4,a4,a3
    94d8:	00177713          	andi	a4,a4,1
    94dc:	00c41783          	lh	a5,12(s0)
    94e0:	0c071463          	bnez	a4,95a8 <__sflush_r+0x1a8>
    94e4:	01042603          	lw	a2,16(s0)
    94e8:	fffff737          	lui	a4,0xfffff
    94ec:	7ff70713          	addi	a4,a4,2047 # fffff7ff <__ctr0_io_space_begin+0xfffff9ff>
    94f0:	00e7f733          	and	a4,a5,a4
    94f4:	00c7d793          	srli	a5,a5,0xc
    94f8:	00e41623          	sh	a4,12(s0)
    94fc:	00042223          	sw	zero,4(s0)
    9500:	00c42023          	sw	a2,0(s0)
    9504:	0017f793          	andi	a5,a5,1
    9508:	12079c63          	bnez	a5,9640 <__sflush_r+0x240>
    950c:	03042583          	lw	a1,48(s0)
    9510:	0099a023          	sw	s1,0(s3)
    9514:	00058c63          	beqz	a1,952c <__sflush_r+0x12c>
    9518:	04040793          	addi	a5,s0,64
    951c:	00f58663          	beq	a1,a5,9528 <__sflush_r+0x128>
    9520:	00098513          	mv	a0,s3
    9524:	8ccfa0ef          	jal	ra,35f0 <_free_r>
    9528:	02042823          	sw	zero,48(s0)
    952c:	00000513          	li	a0,0
    9530:	01c12083          	lw	ra,28(sp)
    9534:	01812403          	lw	s0,24(sp)
    9538:	01412483          	lw	s1,20(sp)
    953c:	01012903          	lw	s2,16(sp)
    9540:	00c12983          	lw	s3,12(sp)
    9544:	02010113          	addi	sp,sp,32
    9548:	00008067          	ret
    954c:	0105a903          	lw	s2,16(a1)
    9550:	fc090ee3          	beqz	s2,952c <__sflush_r+0x12c>
    9554:	0005a483          	lw	s1,0(a1)
    9558:	0037f793          	andi	a5,a5,3
    955c:	0125a023          	sw	s2,0(a1)
    9560:	412484b3          	sub	s1,s1,s2
    9564:	00000713          	li	a4,0
    9568:	00079463          	bnez	a5,9570 <__sflush_r+0x170>
    956c:	0145a703          	lw	a4,20(a1)
    9570:	00e42423          	sw	a4,8(s0)
    9574:	00904863          	bgtz	s1,9584 <__sflush_r+0x184>
    9578:	fb5ff06f          	j	952c <__sflush_r+0x12c>
    957c:	00a90933          	add	s2,s2,a0
    9580:	fa9056e3          	blez	s1,952c <__sflush_r+0x12c>
    9584:	02442783          	lw	a5,36(s0)
    9588:	01c42583          	lw	a1,28(s0)
    958c:	00048693          	mv	a3,s1
    9590:	00090613          	mv	a2,s2
    9594:	00098513          	mv	a0,s3
    9598:	000780e7          	jalr	a5
    959c:	40a484b3          	sub	s1,s1,a0
    95a0:	fca04ee3          	bgtz	a0,957c <__sflush_r+0x17c>
    95a4:	00c41783          	lh	a5,12(s0)
    95a8:	0407e793          	ori	a5,a5,64
    95ac:	01c12083          	lw	ra,28(sp)
    95b0:	00f41623          	sh	a5,12(s0)
    95b4:	01812403          	lw	s0,24(sp)
    95b8:	01412483          	lw	s1,20(sp)
    95bc:	01012903          	lw	s2,16(sp)
    95c0:	00c12983          	lw	s3,12(sp)
    95c4:	fff00513          	li	a0,-1
    95c8:	02010113          	addi	sp,sp,32
    95cc:	00008067          	ret
    95d0:	03c5a683          	lw	a3,60(a1)
    95d4:	e6d048e3          	bgtz	a3,9444 <__sflush_r+0x44>
    95d8:	00000513          	li	a0,0
    95dc:	f55ff06f          	j	9530 <__sflush_r+0x130>
    95e0:	05042603          	lw	a2,80(s0)
    95e4:	ea9ff06f          	j	948c <__sflush_r+0x8c>
    95e8:	00c41783          	lh	a5,12(s0)
    95ec:	01042683          	lw	a3,16(s0)
    95f0:	fffff737          	lui	a4,0xfffff
    95f4:	7ff70713          	addi	a4,a4,2047 # fffff7ff <__ctr0_io_space_begin+0xfffff9ff>
    95f8:	00e7f733          	and	a4,a5,a4
    95fc:	00c7d793          	srli	a5,a5,0xc
    9600:	00e41623          	sh	a4,12(s0)
    9604:	00042223          	sw	zero,4(s0)
    9608:	00d42023          	sw	a3,0(s0)
    960c:	0017f793          	andi	a5,a5,1
    9610:	ee078ee3          	beqz	a5,950c <__sflush_r+0x10c>
    9614:	04a42823          	sw	a0,80(s0)
    9618:	ef5ff06f          	j	950c <__sflush_r+0x10c>
    961c:	0009a783          	lw	a5,0(s3)
    9620:	e60780e3          	beqz	a5,9480 <__sflush_r+0x80>
    9624:	01d00713          	li	a4,29
    9628:	00e78663          	beq	a5,a4,9634 <__sflush_r+0x234>
    962c:	01600713          	li	a4,22
    9630:	f6e79ae3          	bne	a5,a4,95a4 <__sflush_r+0x1a4>
    9634:	0099a023          	sw	s1,0(s3)
    9638:	00000513          	li	a0,0
    963c:	ef5ff06f          	j	9530 <__sflush_r+0x130>
    9640:	ec0696e3          	bnez	a3,950c <__sflush_r+0x10c>
    9644:	04a42823          	sw	a0,80(s0)
    9648:	ec5ff06f          	j	950c <__sflush_r+0x10c>

0000964c <_fflush_r>:
    964c:	fe010113          	addi	sp,sp,-32
    9650:	00812c23          	sw	s0,24(sp)
    9654:	00112e23          	sw	ra,28(sp)
    9658:	00050413          	mv	s0,a0
    965c:	00050663          	beqz	a0,9668 <_fflush_r+0x1c>
    9660:	03852783          	lw	a5,56(a0)
    9664:	02078063          	beqz	a5,9684 <_fflush_r+0x38>
    9668:	00c59783          	lh	a5,12(a1)
    966c:	02079663          	bnez	a5,9698 <_fflush_r+0x4c>
    9670:	01c12083          	lw	ra,28(sp)
    9674:	01812403          	lw	s0,24(sp)
    9678:	00000513          	li	a0,0
    967c:	02010113          	addi	sp,sp,32
    9680:	00008067          	ret
    9684:	00b12623          	sw	a1,12(sp)
    9688:	1b4000ef          	jal	ra,983c <__sinit>
    968c:	00c12583          	lw	a1,12(sp)
    9690:	00c59783          	lh	a5,12(a1)
    9694:	fc078ee3          	beqz	a5,9670 <_fflush_r+0x24>
    9698:	00040513          	mv	a0,s0
    969c:	01812403          	lw	s0,24(sp)
    96a0:	01c12083          	lw	ra,28(sp)
    96a4:	02010113          	addi	sp,sp,32
    96a8:	d59ff06f          	j	9400 <__sflush_r>

000096ac <_cleanup_r>:
    96ac:	0000a5b7          	lui	a1,0xa
    96b0:	59058593          	addi	a1,a1,1424 # a590 <_fclose_r>
    96b4:	7600006f          	j	9e14 <_fwalk_reent>

000096b8 <__sinit.part.0>:
    96b8:	fe010113          	addi	sp,sp,-32
    96bc:	000097b7          	lui	a5,0x9
    96c0:	00112e23          	sw	ra,28(sp)
    96c4:	00812c23          	sw	s0,24(sp)
    96c8:	00912a23          	sw	s1,20(sp)
    96cc:	01212823          	sw	s2,16(sp)
    96d0:	01312623          	sw	s3,12(sp)
    96d4:	01412423          	sw	s4,8(sp)
    96d8:	01512223          	sw	s5,4(sp)
    96dc:	01612023          	sw	s6,0(sp)
    96e0:	00452403          	lw	s0,4(a0)
    96e4:	6ac78793          	addi	a5,a5,1708 # 96ac <_cleanup_r>
    96e8:	02f52e23          	sw	a5,60(a0)
    96ec:	2ec50713          	addi	a4,a0,748
    96f0:	00300793          	li	a5,3
    96f4:	2ee52423          	sw	a4,744(a0)
    96f8:	2ef52223          	sw	a5,740(a0)
    96fc:	2e052023          	sw	zero,736(a0)
    9700:	00400793          	li	a5,4
    9704:	00050913          	mv	s2,a0
    9708:	00f42623          	sw	a5,12(s0)
    970c:	00800613          	li	a2,8
    9710:	00000593          	li	a1,0
    9714:	00042023          	sw	zero,0(s0)
    9718:	00042223          	sw	zero,4(s0)
    971c:	00042423          	sw	zero,8(s0)
    9720:	06042223          	sw	zero,100(s0)
    9724:	00042823          	sw	zero,16(s0)
    9728:	00042a23          	sw	zero,20(s0)
    972c:	00042c23          	sw	zero,24(s0)
    9730:	05c40513          	addi	a0,s0,92
    9734:	828fe0ef          	jal	ra,775c <memset>
    9738:	0000ab37          	lui	s6,0xa
    973c:	00892483          	lw	s1,8(s2)
    9740:	0000aab7          	lui	s5,0xa
    9744:	0000aa37          	lui	s4,0xa
    9748:	0000a9b7          	lui	s3,0xa
    974c:	180b0b13          	addi	s6,s6,384 # a180 <__sread>
    9750:	1dca8a93          	addi	s5,s5,476 # a1dc <__swrite>
    9754:	264a0a13          	addi	s4,s4,612 # a264 <__sseek>
    9758:	2dc98993          	addi	s3,s3,732 # a2dc <__sclose>
    975c:	000107b7          	lui	a5,0x10
    9760:	03642023          	sw	s6,32(s0)
    9764:	03542223          	sw	s5,36(s0)
    9768:	03442423          	sw	s4,40(s0)
    976c:	03342623          	sw	s3,44(s0)
    9770:	00842e23          	sw	s0,28(s0)
    9774:	00978793          	addi	a5,a5,9 # 10009 <__crt0_copy_data_src_begin+0x289>
    9778:	00f4a623          	sw	a5,12(s1)
    977c:	00800613          	li	a2,8
    9780:	00000593          	li	a1,0
    9784:	0004a023          	sw	zero,0(s1)
    9788:	0004a223          	sw	zero,4(s1)
    978c:	0004a423          	sw	zero,8(s1)
    9790:	0604a223          	sw	zero,100(s1)
    9794:	0004a823          	sw	zero,16(s1)
    9798:	0004aa23          	sw	zero,20(s1)
    979c:	0004ac23          	sw	zero,24(s1)
    97a0:	05c48513          	addi	a0,s1,92
    97a4:	fb9fd0ef          	jal	ra,775c <memset>
    97a8:	00c92403          	lw	s0,12(s2)
    97ac:	000207b7          	lui	a5,0x20
    97b0:	0364a023          	sw	s6,32(s1)
    97b4:	0354a223          	sw	s5,36(s1)
    97b8:	0344a423          	sw	s4,40(s1)
    97bc:	0334a623          	sw	s3,44(s1)
    97c0:	0094ae23          	sw	s1,28(s1)
    97c4:	01278793          	addi	a5,a5,18 # 20012 <__crt0_copy_data_src_begin+0x10292>
    97c8:	00f42623          	sw	a5,12(s0)
    97cc:	00042023          	sw	zero,0(s0)
    97d0:	00042223          	sw	zero,4(s0)
    97d4:	00042423          	sw	zero,8(s0)
    97d8:	06042223          	sw	zero,100(s0)
    97dc:	00042823          	sw	zero,16(s0)
    97e0:	00042a23          	sw	zero,20(s0)
    97e4:	00042c23          	sw	zero,24(s0)
    97e8:	05c40513          	addi	a0,s0,92
    97ec:	00800613          	li	a2,8
    97f0:	00000593          	li	a1,0
    97f4:	f69fd0ef          	jal	ra,775c <memset>
    97f8:	01c12083          	lw	ra,28(sp)
    97fc:	03642023          	sw	s6,32(s0)
    9800:	03542223          	sw	s5,36(s0)
    9804:	03442423          	sw	s4,40(s0)
    9808:	03342623          	sw	s3,44(s0)
    980c:	00842e23          	sw	s0,28(s0)
    9810:	01812403          	lw	s0,24(sp)
    9814:	00100793          	li	a5,1
    9818:	02f92c23          	sw	a5,56(s2)
    981c:	01412483          	lw	s1,20(sp)
    9820:	01012903          	lw	s2,16(sp)
    9824:	00c12983          	lw	s3,12(sp)
    9828:	00812a03          	lw	s4,8(sp)
    982c:	00412a83          	lw	s5,4(sp)
    9830:	00012b03          	lw	s6,0(sp)
    9834:	02010113          	addi	sp,sp,32
    9838:	00008067          	ret

0000983c <__sinit>:
    983c:	03852783          	lw	a5,56(a0)
    9840:	00078463          	beqz	a5,9848 <__sinit+0xc>
    9844:	00008067          	ret
    9848:	e71ff06f          	j	96b8 <__sinit.part.0>

0000984c <__sfp_lock_acquire>:
    984c:	00008067          	ret

00009850 <__sfp_lock_release>:
    9850:	00008067          	ret

00009854 <__fputwc>:
    9854:	fe010113          	addi	sp,sp,-32
    9858:	00812c23          	sw	s0,24(sp)
    985c:	00912a23          	sw	s1,20(sp)
    9860:	01212823          	sw	s2,16(sp)
    9864:	00112e23          	sw	ra,28(sp)
    9868:	00050913          	mv	s2,a0
    986c:	00058493          	mv	s1,a1
    9870:	00060413          	mv	s0,a2
    9874:	d5dfd0ef          	jal	ra,75d0 <__locale_mb_cur_max>
    9878:	00100793          	li	a5,1
    987c:	00f51c63          	bne	a0,a5,9894 <__fputwc+0x40>
    9880:	fff48793          	addi	a5,s1,-1
    9884:	0fe00713          	li	a4,254
    9888:	00f76663          	bltu	a4,a5,9894 <__fputwc+0x40>
    988c:	00910623          	sb	s1,12(sp)
    9890:	0240006f          	j	98b4 <__fputwc+0x60>
    9894:	05c40693          	addi	a3,s0,92
    9898:	00048613          	mv	a2,s1
    989c:	00c10593          	addi	a1,sp,12
    98a0:	00090513          	mv	a0,s2
    98a4:	3b5000ef          	jal	ra,a458 <_wcrtomb_r>
    98a8:	fff00793          	li	a5,-1
    98ac:	08f50463          	beq	a0,a5,9934 <__fputwc+0xe0>
    98b0:	02050c63          	beqz	a0,98e8 <__fputwc+0x94>
    98b4:	00842783          	lw	a5,8(s0)
    98b8:	00c14583          	lbu	a1,12(sp)
    98bc:	fff78793          	addi	a5,a5,-1
    98c0:	00f42423          	sw	a5,8(s0)
    98c4:	0007da63          	bgez	a5,98d8 <__fputwc+0x84>
    98c8:	01842703          	lw	a4,24(s0)
    98cc:	02e7cc63          	blt	a5,a4,9904 <__fputwc+0xb0>
    98d0:	00a00793          	li	a5,10
    98d4:	02f58863          	beq	a1,a5,9904 <__fputwc+0xb0>
    98d8:	00042783          	lw	a5,0(s0)
    98dc:	00178713          	addi	a4,a5,1
    98e0:	00e42023          	sw	a4,0(s0)
    98e4:	00b78023          	sb	a1,0(a5)
    98e8:	01c12083          	lw	ra,28(sp)
    98ec:	01812403          	lw	s0,24(sp)
    98f0:	01012903          	lw	s2,16(sp)
    98f4:	00048513          	mv	a0,s1
    98f8:	01412483          	lw	s1,20(sp)
    98fc:	02010113          	addi	sp,sp,32
    9900:	00008067          	ret
    9904:	00040613          	mv	a2,s0
    9908:	00090513          	mv	a0,s2
    990c:	1d9000ef          	jal	ra,a2e4 <__swbuf_r>
    9910:	fff00793          	li	a5,-1
    9914:	fcf51ae3          	bne	a0,a5,98e8 <__fputwc+0x94>
    9918:	fff00513          	li	a0,-1
    991c:	01c12083          	lw	ra,28(sp)
    9920:	01812403          	lw	s0,24(sp)
    9924:	01412483          	lw	s1,20(sp)
    9928:	01012903          	lw	s2,16(sp)
    992c:	02010113          	addi	sp,sp,32
    9930:	00008067          	ret
    9934:	00c45783          	lhu	a5,12(s0)
    9938:	fff00513          	li	a0,-1
    993c:	0407e793          	ori	a5,a5,64
    9940:	00f41623          	sh	a5,12(s0)
    9944:	fd9ff06f          	j	991c <__fputwc+0xc8>

00009948 <_fputwc_r>:
    9948:	00c61783          	lh	a5,12(a2)
    994c:	01279713          	slli	a4,a5,0x12
    9950:	02074063          	bltz	a4,9970 <_fputwc_r+0x28>
    9954:	06462703          	lw	a4,100(a2)
    9958:	000026b7          	lui	a3,0x2
    995c:	00d7e7b3          	or	a5,a5,a3
    9960:	000026b7          	lui	a3,0x2
    9964:	00d76733          	or	a4,a4,a3
    9968:	00f61623          	sh	a5,12(a2)
    996c:	06e62223          	sw	a4,100(a2)
    9970:	ee5ff06f          	j	9854 <__fputwc>

00009974 <__sfvwrite_r>:
    9974:	00862783          	lw	a5,8(a2)
    9978:	30078a63          	beqz	a5,9c8c <__sfvwrite_r+0x318>
    997c:	00c59683          	lh	a3,12(a1)
    9980:	fd010113          	addi	sp,sp,-48
    9984:	02812423          	sw	s0,40(sp)
    9988:	01412c23          	sw	s4,24(sp)
    998c:	01612823          	sw	s6,16(sp)
    9990:	02112623          	sw	ra,44(sp)
    9994:	02912223          	sw	s1,36(sp)
    9998:	03212023          	sw	s2,32(sp)
    999c:	01312e23          	sw	s3,28(sp)
    99a0:	01512a23          	sw	s5,20(sp)
    99a4:	01712623          	sw	s7,12(sp)
    99a8:	01812423          	sw	s8,8(sp)
    99ac:	01912223          	sw	s9,4(sp)
    99b0:	0086f793          	andi	a5,a3,8
    99b4:	00060b13          	mv	s6,a2
    99b8:	00050a13          	mv	s4,a0
    99bc:	00058413          	mv	s0,a1
    99c0:	08078663          	beqz	a5,9a4c <__sfvwrite_r+0xd8>
    99c4:	0105a783          	lw	a5,16(a1)
    99c8:	08078263          	beqz	a5,9a4c <__sfvwrite_r+0xd8>
    99cc:	0026f793          	andi	a5,a3,2
    99d0:	000b2483          	lw	s1,0(s6)
    99d4:	08078c63          	beqz	a5,9a6c <__sfvwrite_r+0xf8>
    99d8:	02442783          	lw	a5,36(s0)
    99dc:	01c42583          	lw	a1,28(s0)
    99e0:	80000ab7          	lui	s5,0x80000
    99e4:	00000993          	li	s3,0
    99e8:	00000913          	li	s2,0
    99ec:	c00aca93          	xori	s5,s5,-1024
    99f0:	00098613          	mv	a2,s3
    99f4:	000a0513          	mv	a0,s4
    99f8:	04090263          	beqz	s2,9a3c <__sfvwrite_r+0xc8>
    99fc:	00090693          	mv	a3,s2
    9a00:	012af463          	bgeu	s5,s2,9a08 <__sfvwrite_r+0x94>
    9a04:	000a8693          	mv	a3,s5
    9a08:	000780e7          	jalr	a5
    9a0c:	26a05663          	blez	a0,9c78 <__sfvwrite_r+0x304>
    9a10:	008b2783          	lw	a5,8(s6)
    9a14:	00a989b3          	add	s3,s3,a0
    9a18:	40a90933          	sub	s2,s2,a0
    9a1c:	40a787b3          	sub	a5,a5,a0
    9a20:	00fb2423          	sw	a5,8(s6)
    9a24:	20078663          	beqz	a5,9c30 <__sfvwrite_r+0x2bc>
    9a28:	02442783          	lw	a5,36(s0)
    9a2c:	01c42583          	lw	a1,28(s0)
    9a30:	00098613          	mv	a2,s3
    9a34:	000a0513          	mv	a0,s4
    9a38:	fc0912e3          	bnez	s2,99fc <__sfvwrite_r+0x88>
    9a3c:	0004a983          	lw	s3,0(s1)
    9a40:	0044a903          	lw	s2,4(s1)
    9a44:	00848493          	addi	s1,s1,8
    9a48:	fa9ff06f          	j	99f0 <__sfvwrite_r+0x7c>
    9a4c:	00040593          	mv	a1,s0
    9a50:	000a0513          	mv	a0,s4
    9a54:	855ff0ef          	jal	ra,92a8 <__swsetup_r>
    9a58:	22051663          	bnez	a0,9c84 <__sfvwrite_r+0x310>
    9a5c:	00c41683          	lh	a3,12(s0)
    9a60:	000b2483          	lw	s1,0(s6)
    9a64:	0026f793          	andi	a5,a3,2
    9a68:	f60798e3          	bnez	a5,99d8 <__sfvwrite_r+0x64>
    9a6c:	0016f793          	andi	a5,a3,1
    9a70:	12079c63          	bnez	a5,9ba8 <__sfvwrite_r+0x234>
    9a74:	00042783          	lw	a5,0(s0)
    9a78:	00842703          	lw	a4,8(s0)
    9a7c:	80000ab7          	lui	s5,0x80000
    9a80:	00000b93          	li	s7,0
    9a84:	00000993          	li	s3,0
    9a88:	fffaca93          	not	s5,s5
    9a8c:	00078513          	mv	a0,a5
    9a90:	00070c13          	mv	s8,a4
    9a94:	10098263          	beqz	s3,9b98 <__sfvwrite_r+0x224>
    9a98:	2006f613          	andi	a2,a3,512
    9a9c:	24060c63          	beqz	a2,9cf4 <__sfvwrite_r+0x380>
    9aa0:	00070c93          	mv	s9,a4
    9aa4:	2ee9e663          	bltu	s3,a4,9d90 <__sfvwrite_r+0x41c>
    9aa8:	4806f713          	andi	a4,a3,1152
    9aac:	08070a63          	beqz	a4,9b40 <__sfvwrite_r+0x1cc>
    9ab0:	01442603          	lw	a2,20(s0)
    9ab4:	01042583          	lw	a1,16(s0)
    9ab8:	00161713          	slli	a4,a2,0x1
    9abc:	00c70733          	add	a4,a4,a2
    9ac0:	40b78933          	sub	s2,a5,a1
    9ac4:	01f75c13          	srli	s8,a4,0x1f
    9ac8:	00ec0c33          	add	s8,s8,a4
    9acc:	00190793          	addi	a5,s2,1
    9ad0:	401c5c13          	srai	s8,s8,0x1
    9ad4:	013787b3          	add	a5,a5,s3
    9ad8:	000c0613          	mv	a2,s8
    9adc:	00fc7663          	bgeu	s8,a5,9ae8 <__sfvwrite_r+0x174>
    9ae0:	00078c13          	mv	s8,a5
    9ae4:	00078613          	mv	a2,a5
    9ae8:	4006f693          	andi	a3,a3,1024
    9aec:	2c068e63          	beqz	a3,9dc8 <__sfvwrite_r+0x454>
    9af0:	00060593          	mv	a1,a2
    9af4:	000a0513          	mv	a0,s4
    9af8:	ab5fc0ef          	jal	ra,65ac <_malloc_r>
    9afc:	00050c93          	mv	s9,a0
    9b00:	30050263          	beqz	a0,9e04 <__sfvwrite_r+0x490>
    9b04:	01042583          	lw	a1,16(s0)
    9b08:	00090613          	mv	a2,s2
    9b0c:	f0df60ef          	jal	ra,a18 <memcpy>
    9b10:	00c45783          	lhu	a5,12(s0)
    9b14:	b7f7f793          	andi	a5,a5,-1153
    9b18:	0807e793          	ori	a5,a5,128
    9b1c:	00f41623          	sh	a5,12(s0)
    9b20:	012c8533          	add	a0,s9,s2
    9b24:	412c07b3          	sub	a5,s8,s2
    9b28:	01942823          	sw	s9,16(s0)
    9b2c:	01842a23          	sw	s8,20(s0)
    9b30:	00a42023          	sw	a0,0(s0)
    9b34:	00098c13          	mv	s8,s3
    9b38:	00f42423          	sw	a5,8(s0)
    9b3c:	00098c93          	mv	s9,s3
    9b40:	000c8613          	mv	a2,s9
    9b44:	000b8593          	mv	a1,s7
    9b48:	af9fd0ef          	jal	ra,7640 <memmove>
    9b4c:	00842703          	lw	a4,8(s0)
    9b50:	00042783          	lw	a5,0(s0)
    9b54:	00098913          	mv	s2,s3
    9b58:	41870733          	sub	a4,a4,s8
    9b5c:	019787b3          	add	a5,a5,s9
    9b60:	00e42423          	sw	a4,8(s0)
    9b64:	00f42023          	sw	a5,0(s0)
    9b68:	00000993          	li	s3,0
    9b6c:	008b2783          	lw	a5,8(s6)
    9b70:	012b8bb3          	add	s7,s7,s2
    9b74:	412787b3          	sub	a5,a5,s2
    9b78:	00fb2423          	sw	a5,8(s6)
    9b7c:	0a078a63          	beqz	a5,9c30 <__sfvwrite_r+0x2bc>
    9b80:	00042783          	lw	a5,0(s0)
    9b84:	00842703          	lw	a4,8(s0)
    9b88:	00c41683          	lh	a3,12(s0)
    9b8c:	00078513          	mv	a0,a5
    9b90:	00070c13          	mv	s8,a4
    9b94:	f00992e3          	bnez	s3,9a98 <__sfvwrite_r+0x124>
    9b98:	0004ab83          	lw	s7,0(s1)
    9b9c:	0044a983          	lw	s3,4(s1)
    9ba0:	00848493          	addi	s1,s1,8
    9ba4:	ee9ff06f          	j	9a8c <__sfvwrite_r+0x118>
    9ba8:	00000a93          	li	s5,0
    9bac:	00000513          	li	a0,0
    9bb0:	00000c13          	li	s8,0
    9bb4:	00000993          	li	s3,0
    9bb8:	0c098e63          	beqz	s3,9c94 <__sfvwrite_r+0x320>
    9bbc:	0e050663          	beqz	a0,9ca8 <__sfvwrite_r+0x334>
    9bc0:	000a8793          	mv	a5,s5
    9bc4:	00098b93          	mv	s7,s3
    9bc8:	0137f463          	bgeu	a5,s3,9bd0 <__sfvwrite_r+0x25c>
    9bcc:	00078b93          	mv	s7,a5
    9bd0:	00042503          	lw	a0,0(s0)
    9bd4:	01042783          	lw	a5,16(s0)
    9bd8:	00842903          	lw	s2,8(s0)
    9bdc:	01442683          	lw	a3,20(s0)
    9be0:	00a7f663          	bgeu	a5,a0,9bec <__sfvwrite_r+0x278>
    9be4:	00d90933          	add	s2,s2,a3
    9be8:	0f794063          	blt	s2,s7,9cc8 <__sfvwrite_r+0x354>
    9bec:	1adbc863          	blt	s7,a3,9d9c <__sfvwrite_r+0x428>
    9bf0:	02442783          	lw	a5,36(s0)
    9bf4:	01c42583          	lw	a1,28(s0)
    9bf8:	000c0613          	mv	a2,s8
    9bfc:	000a0513          	mv	a0,s4
    9c00:	000780e7          	jalr	a5
    9c04:	00050913          	mv	s2,a0
    9c08:	06a05863          	blez	a0,9c78 <__sfvwrite_r+0x304>
    9c0c:	412a8ab3          	sub	s5,s5,s2
    9c10:	00100513          	li	a0,1
    9c14:	040a8a63          	beqz	s5,9c68 <__sfvwrite_r+0x2f4>
    9c18:	008b2783          	lw	a5,8(s6)
    9c1c:	012c0c33          	add	s8,s8,s2
    9c20:	412989b3          	sub	s3,s3,s2
    9c24:	412787b3          	sub	a5,a5,s2
    9c28:	00fb2423          	sw	a5,8(s6)
    9c2c:	f80796e3          	bnez	a5,9bb8 <__sfvwrite_r+0x244>
    9c30:	00000513          	li	a0,0
    9c34:	02c12083          	lw	ra,44(sp)
    9c38:	02812403          	lw	s0,40(sp)
    9c3c:	02412483          	lw	s1,36(sp)
    9c40:	02012903          	lw	s2,32(sp)
    9c44:	01c12983          	lw	s3,28(sp)
    9c48:	01812a03          	lw	s4,24(sp)
    9c4c:	01412a83          	lw	s5,20(sp)
    9c50:	01012b03          	lw	s6,16(sp)
    9c54:	00c12b83          	lw	s7,12(sp)
    9c58:	00812c03          	lw	s8,8(sp)
    9c5c:	00412c83          	lw	s9,4(sp)
    9c60:	03010113          	addi	sp,sp,48
    9c64:	00008067          	ret
    9c68:	00040593          	mv	a1,s0
    9c6c:	000a0513          	mv	a0,s4
    9c70:	9ddff0ef          	jal	ra,964c <_fflush_r>
    9c74:	fa0502e3          	beqz	a0,9c18 <__sfvwrite_r+0x2a4>
    9c78:	00c41783          	lh	a5,12(s0)
    9c7c:	0407e793          	ori	a5,a5,64
    9c80:	00f41623          	sh	a5,12(s0)
    9c84:	fff00513          	li	a0,-1
    9c88:	fadff06f          	j	9c34 <__sfvwrite_r+0x2c0>
    9c8c:	00000513          	li	a0,0
    9c90:	00008067          	ret
    9c94:	0044a983          	lw	s3,4(s1)
    9c98:	00048793          	mv	a5,s1
    9c9c:	00848493          	addi	s1,s1,8
    9ca0:	fe098ae3          	beqz	s3,9c94 <__sfvwrite_r+0x320>
    9ca4:	0007ac03          	lw	s8,0(a5)
    9ca8:	00098613          	mv	a2,s3
    9cac:	00a00593          	li	a1,10
    9cb0:	000c0513          	mv	a0,s8
    9cb4:	86cfd0ef          	jal	ra,6d20 <memchr>
    9cb8:	14050063          	beqz	a0,9df8 <__sfvwrite_r+0x484>
    9cbc:	00150513          	addi	a0,a0,1
    9cc0:	41850ab3          	sub	s5,a0,s8
    9cc4:	efdff06f          	j	9bc0 <__sfvwrite_r+0x24c>
    9cc8:	000c0593          	mv	a1,s8
    9ccc:	00090613          	mv	a2,s2
    9cd0:	971fd0ef          	jal	ra,7640 <memmove>
    9cd4:	00042783          	lw	a5,0(s0)
    9cd8:	00040593          	mv	a1,s0
    9cdc:	000a0513          	mv	a0,s4
    9ce0:	012787b3          	add	a5,a5,s2
    9ce4:	00f42023          	sw	a5,0(s0)
    9ce8:	965ff0ef          	jal	ra,964c <_fflush_r>
    9cec:	f20500e3          	beqz	a0,9c0c <__sfvwrite_r+0x298>
    9cf0:	f89ff06f          	j	9c78 <__sfvwrite_r+0x304>
    9cf4:	01042683          	lw	a3,16(s0)
    9cf8:	04f6e463          	bltu	a3,a5,9d40 <__sfvwrite_r+0x3cc>
    9cfc:	01442583          	lw	a1,20(s0)
    9d00:	04b9e063          	bltu	s3,a1,9d40 <__sfvwrite_r+0x3cc>
    9d04:	00098913          	mv	s2,s3
    9d08:	013af463          	bgeu	s5,s3,9d10 <__sfvwrite_r+0x39c>
    9d0c:	000a8913          	mv	s2,s5
    9d10:	00090513          	mv	a0,s2
    9d14:	cd5f60ef          	jal	ra,9e8 <__modsi3>
    9d18:	02442783          	lw	a5,36(s0)
    9d1c:	01c42583          	lw	a1,28(s0)
    9d20:	40a906b3          	sub	a3,s2,a0
    9d24:	000b8613          	mv	a2,s7
    9d28:	000a0513          	mv	a0,s4
    9d2c:	000780e7          	jalr	a5
    9d30:	00050913          	mv	s2,a0
    9d34:	f4a052e3          	blez	a0,9c78 <__sfvwrite_r+0x304>
    9d38:	412989b3          	sub	s3,s3,s2
    9d3c:	e31ff06f          	j	9b6c <__sfvwrite_r+0x1f8>
    9d40:	00070913          	mv	s2,a4
    9d44:	00e9f463          	bgeu	s3,a4,9d4c <__sfvwrite_r+0x3d8>
    9d48:	00098913          	mv	s2,s3
    9d4c:	00078513          	mv	a0,a5
    9d50:	00090613          	mv	a2,s2
    9d54:	000b8593          	mv	a1,s7
    9d58:	8e9fd0ef          	jal	ra,7640 <memmove>
    9d5c:	00842703          	lw	a4,8(s0)
    9d60:	00042783          	lw	a5,0(s0)
    9d64:	41270733          	sub	a4,a4,s2
    9d68:	012787b3          	add	a5,a5,s2
    9d6c:	00e42423          	sw	a4,8(s0)
    9d70:	00f42023          	sw	a5,0(s0)
    9d74:	fc0712e3          	bnez	a4,9d38 <__sfvwrite_r+0x3c4>
    9d78:	00040593          	mv	a1,s0
    9d7c:	000a0513          	mv	a0,s4
    9d80:	8cdff0ef          	jal	ra,964c <_fflush_r>
    9d84:	ee051ae3          	bnez	a0,9c78 <__sfvwrite_r+0x304>
    9d88:	412989b3          	sub	s3,s3,s2
    9d8c:	de1ff06f          	j	9b6c <__sfvwrite_r+0x1f8>
    9d90:	00098c13          	mv	s8,s3
    9d94:	00098c93          	mv	s9,s3
    9d98:	da9ff06f          	j	9b40 <__sfvwrite_r+0x1cc>
    9d9c:	000b8613          	mv	a2,s7
    9da0:	000c0593          	mv	a1,s8
    9da4:	89dfd0ef          	jal	ra,7640 <memmove>
    9da8:	00842703          	lw	a4,8(s0)
    9dac:	00042783          	lw	a5,0(s0)
    9db0:	000b8913          	mv	s2,s7
    9db4:	41770733          	sub	a4,a4,s7
    9db8:	017787b3          	add	a5,a5,s7
    9dbc:	00e42423          	sw	a4,8(s0)
    9dc0:	00f42023          	sw	a5,0(s0)
    9dc4:	e49ff06f          	j	9c0c <__sfvwrite_r+0x298>
    9dc8:	000a0513          	mv	a0,s4
    9dcc:	a6dfd0ef          	jal	ra,7838 <_realloc_r>
    9dd0:	00050c93          	mv	s9,a0
    9dd4:	d40516e3          	bnez	a0,9b20 <__sfvwrite_r+0x1ac>
    9dd8:	01042583          	lw	a1,16(s0)
    9ddc:	000a0513          	mv	a0,s4
    9de0:	811f90ef          	jal	ra,35f0 <_free_r>
    9de4:	00c41783          	lh	a5,12(s0)
    9de8:	00c00713          	li	a4,12
    9dec:	00ea2023          	sw	a4,0(s4)
    9df0:	f7f7f793          	andi	a5,a5,-129
    9df4:	e89ff06f          	j	9c7c <__sfvwrite_r+0x308>
    9df8:	00198793          	addi	a5,s3,1
    9dfc:	00078a93          	mv	s5,a5
    9e00:	dc5ff06f          	j	9bc4 <__sfvwrite_r+0x250>
    9e04:	00c00713          	li	a4,12
    9e08:	00c41783          	lh	a5,12(s0)
    9e0c:	00ea2023          	sw	a4,0(s4)
    9e10:	e6dff06f          	j	9c7c <__sfvwrite_r+0x308>

00009e14 <_fwalk_reent>:
    9e14:	fd010113          	addi	sp,sp,-48
    9e18:	03212023          	sw	s2,32(sp)
    9e1c:	01312e23          	sw	s3,28(sp)
    9e20:	01412c23          	sw	s4,24(sp)
    9e24:	01512a23          	sw	s5,20(sp)
    9e28:	01612823          	sw	s6,16(sp)
    9e2c:	01712623          	sw	s7,12(sp)
    9e30:	02112623          	sw	ra,44(sp)
    9e34:	02812423          	sw	s0,40(sp)
    9e38:	02912223          	sw	s1,36(sp)
    9e3c:	00050a93          	mv	s5,a0
    9e40:	00058b93          	mv	s7,a1
    9e44:	2e050b13          	addi	s6,a0,736
    9e48:	00000a13          	li	s4,0
    9e4c:	00100993          	li	s3,1
    9e50:	fff00913          	li	s2,-1
    9e54:	004b2483          	lw	s1,4(s6)
    9e58:	008b2403          	lw	s0,8(s6)
    9e5c:	fff48493          	addi	s1,s1,-1
    9e60:	0204c863          	bltz	s1,9e90 <_fwalk_reent+0x7c>
    9e64:	00c45783          	lhu	a5,12(s0)
    9e68:	fff48493          	addi	s1,s1,-1
    9e6c:	00f9fe63          	bgeu	s3,a5,9e88 <_fwalk_reent+0x74>
    9e70:	00e41783          	lh	a5,14(s0)
    9e74:	00040593          	mv	a1,s0
    9e78:	000a8513          	mv	a0,s5
    9e7c:	01278663          	beq	a5,s2,9e88 <_fwalk_reent+0x74>
    9e80:	000b80e7          	jalr	s7
    9e84:	00aa6a33          	or	s4,s4,a0
    9e88:	06840413          	addi	s0,s0,104
    9e8c:	fd249ce3          	bne	s1,s2,9e64 <_fwalk_reent+0x50>
    9e90:	000b2b03          	lw	s6,0(s6)
    9e94:	fc0b10e3          	bnez	s6,9e54 <_fwalk_reent+0x40>
    9e98:	02c12083          	lw	ra,44(sp)
    9e9c:	02812403          	lw	s0,40(sp)
    9ea0:	02412483          	lw	s1,36(sp)
    9ea4:	02012903          	lw	s2,32(sp)
    9ea8:	01c12983          	lw	s3,28(sp)
    9eac:	01412a83          	lw	s5,20(sp)
    9eb0:	01012b03          	lw	s6,16(sp)
    9eb4:	00c12b83          	lw	s7,12(sp)
    9eb8:	000a0513          	mv	a0,s4
    9ebc:	01812a03          	lw	s4,24(sp)
    9ec0:	03010113          	addi	sp,sp,48
    9ec4:	00008067          	ret

00009ec8 <__smakebuf_r>:
    9ec8:	00c59783          	lh	a5,12(a1)
    9ecc:	f8010113          	addi	sp,sp,-128
    9ed0:	06812c23          	sw	s0,120(sp)
    9ed4:	06112e23          	sw	ra,124(sp)
    9ed8:	06912a23          	sw	s1,116(sp)
    9edc:	07212823          	sw	s2,112(sp)
    9ee0:	07312623          	sw	s3,108(sp)
    9ee4:	07412423          	sw	s4,104(sp)
    9ee8:	0027f713          	andi	a4,a5,2
    9eec:	00058413          	mv	s0,a1
    9ef0:	02070c63          	beqz	a4,9f28 <__smakebuf_r+0x60>
    9ef4:	04358793          	addi	a5,a1,67
    9ef8:	00f5a023          	sw	a5,0(a1)
    9efc:	00f5a823          	sw	a5,16(a1)
    9f00:	00100793          	li	a5,1
    9f04:	00f5aa23          	sw	a5,20(a1)
    9f08:	07c12083          	lw	ra,124(sp)
    9f0c:	07812403          	lw	s0,120(sp)
    9f10:	07412483          	lw	s1,116(sp)
    9f14:	07012903          	lw	s2,112(sp)
    9f18:	06c12983          	lw	s3,108(sp)
    9f1c:	06812a03          	lw	s4,104(sp)
    9f20:	08010113          	addi	sp,sp,128
    9f24:	00008067          	ret
    9f28:	00e59583          	lh	a1,14(a1)
    9f2c:	00050493          	mv	s1,a0
    9f30:	0805cc63          	bltz	a1,9fc8 <__smakebuf_r+0x100>
    9f34:	00810613          	addi	a2,sp,8
    9f38:	768000ef          	jal	ra,a6a0 <_fstat_r>
    9f3c:	08054463          	bltz	a0,9fc4 <__smakebuf_r+0xfc>
    9f40:	00c12783          	lw	a5,12(sp)
    9f44:	0000f937          	lui	s2,0xf
    9f48:	000019b7          	lui	s3,0x1
    9f4c:	00f97933          	and	s2,s2,a5
    9f50:	ffffe7b7          	lui	a5,0xffffe
    9f54:	00f90933          	add	s2,s2,a5
    9f58:	00193913          	seqz	s2,s2
    9f5c:	40000a13          	li	s4,1024
    9f60:	80098993          	addi	s3,s3,-2048 # 800 <neorv32_rte_setup+0x34>
    9f64:	000a0593          	mv	a1,s4
    9f68:	00048513          	mv	a0,s1
    9f6c:	e40fc0ef          	jal	ra,65ac <_malloc_r>
    9f70:	00c41783          	lh	a5,12(s0)
    9f74:	06050e63          	beqz	a0,9ff0 <__smakebuf_r+0x128>
    9f78:	00009737          	lui	a4,0x9
    9f7c:	6ac70713          	addi	a4,a4,1708 # 96ac <_cleanup_r>
    9f80:	02e4ae23          	sw	a4,60(s1)
    9f84:	0807e793          	ori	a5,a5,128
    9f88:	00f41623          	sh	a5,12(s0)
    9f8c:	00a42023          	sw	a0,0(s0)
    9f90:	00a42823          	sw	a0,16(s0)
    9f94:	01442a23          	sw	s4,20(s0)
    9f98:	08091863          	bnez	s2,a028 <__smakebuf_r+0x160>
    9f9c:	0137e7b3          	or	a5,a5,s3
    9fa0:	07c12083          	lw	ra,124(sp)
    9fa4:	00f41623          	sh	a5,12(s0)
    9fa8:	07812403          	lw	s0,120(sp)
    9fac:	07412483          	lw	s1,116(sp)
    9fb0:	07012903          	lw	s2,112(sp)
    9fb4:	06c12983          	lw	s3,108(sp)
    9fb8:	06812a03          	lw	s4,104(sp)
    9fbc:	08010113          	addi	sp,sp,128
    9fc0:	00008067          	ret
    9fc4:	00c41783          	lh	a5,12(s0)
    9fc8:	0807f793          	andi	a5,a5,128
    9fcc:	00000913          	li	s2,0
    9fd0:	04078663          	beqz	a5,a01c <__smakebuf_r+0x154>
    9fd4:	04000a13          	li	s4,64
    9fd8:	000a0593          	mv	a1,s4
    9fdc:	00048513          	mv	a0,s1
    9fe0:	dccfc0ef          	jal	ra,65ac <_malloc_r>
    9fe4:	00c41783          	lh	a5,12(s0)
    9fe8:	00000993          	li	s3,0
    9fec:	f80516e3          	bnez	a0,9f78 <__smakebuf_r+0xb0>
    9ff0:	2007f713          	andi	a4,a5,512
    9ff4:	f0071ae3          	bnez	a4,9f08 <__smakebuf_r+0x40>
    9ff8:	ffc7f793          	andi	a5,a5,-4
    9ffc:	0027e793          	ori	a5,a5,2
    a000:	04340713          	addi	a4,s0,67
    a004:	00f41623          	sh	a5,12(s0)
    a008:	00100793          	li	a5,1
    a00c:	00e42023          	sw	a4,0(s0)
    a010:	00e42823          	sw	a4,16(s0)
    a014:	00f42a23          	sw	a5,20(s0)
    a018:	ef1ff06f          	j	9f08 <__smakebuf_r+0x40>
    a01c:	40000a13          	li	s4,1024
    a020:	00000993          	li	s3,0
    a024:	f41ff06f          	j	9f64 <__smakebuf_r+0x9c>
    a028:	00e41583          	lh	a1,14(s0)
    a02c:	00048513          	mv	a0,s1
    a030:	6d4000ef          	jal	ra,a704 <_isatty_r>
    a034:	00051663          	bnez	a0,a040 <__smakebuf_r+0x178>
    a038:	00c41783          	lh	a5,12(s0)
    a03c:	f61ff06f          	j	9f9c <__smakebuf_r+0xd4>
    a040:	00c45783          	lhu	a5,12(s0)
    a044:	ffc7f793          	andi	a5,a5,-4
    a048:	0017e793          	ori	a5,a5,1
    a04c:	01079793          	slli	a5,a5,0x10
    a050:	4107d793          	srai	a5,a5,0x10
    a054:	f49ff06f          	j	9f9c <__smakebuf_r+0xd4>

0000a058 <raise>:
    a058:	ff010113          	addi	sp,sp,-16
    a05c:	00912223          	sw	s1,4(sp)
    a060:	00112623          	sw	ra,12(sp)
    a064:	00812423          	sw	s0,8(sp)
    a068:	01f00793          	li	a5,31
    a06c:	1a81a483          	lw	s1,424(gp) # 800009a8 <_impure_ptr>
    a070:	08a7ec63          	bltu	a5,a0,a108 <raise+0xb0>
    a074:	2dc4a783          	lw	a5,732(s1)
    a078:	00050413          	mv	s0,a0
    a07c:	04078263          	beqz	a5,a0c0 <raise+0x68>
    a080:	00251713          	slli	a4,a0,0x2
    a084:	00e787b3          	add	a5,a5,a4
    a088:	0007a703          	lw	a4,0(a5) # ffffe000 <__ctr0_io_space_begin+0xffffe200>
    a08c:	02070a63          	beqz	a4,a0c0 <raise+0x68>
    a090:	00100693          	li	a3,1
    a094:	00d70a63          	beq	a4,a3,a0a8 <raise+0x50>
    a098:	fff00693          	li	a3,-1
    a09c:	04d70663          	beq	a4,a3,a0e8 <raise+0x90>
    a0a0:	0007a023          	sw	zero,0(a5)
    a0a4:	000700e7          	jalr	a4
    a0a8:	00000513          	li	a0,0
    a0ac:	00c12083          	lw	ra,12(sp)
    a0b0:	00812403          	lw	s0,8(sp)
    a0b4:	00412483          	lw	s1,4(sp)
    a0b8:	01010113          	addi	sp,sp,16
    a0bc:	00008067          	ret
    a0c0:	00048513          	mv	a0,s1
    a0c4:	0b8000ef          	jal	ra,a17c <_getpid_r>
    a0c8:	00040613          	mv	a2,s0
    a0cc:	00812403          	lw	s0,8(sp)
    a0d0:	00c12083          	lw	ra,12(sp)
    a0d4:	00050593          	mv	a1,a0
    a0d8:	00048513          	mv	a0,s1
    a0dc:	00412483          	lw	s1,4(sp)
    a0e0:	01010113          	addi	sp,sp,16
    a0e4:	0340006f          	j	a118 <_kill_r>
    a0e8:	00c12083          	lw	ra,12(sp)
    a0ec:	00812403          	lw	s0,8(sp)
    a0f0:	01600793          	li	a5,22
    a0f4:	00f4a023          	sw	a5,0(s1)
    a0f8:	00100513          	li	a0,1
    a0fc:	00412483          	lw	s1,4(sp)
    a100:	01010113          	addi	sp,sp,16
    a104:	00008067          	ret
    a108:	01600793          	li	a5,22
    a10c:	00f4a023          	sw	a5,0(s1)
    a110:	fff00513          	li	a0,-1
    a114:	f99ff06f          	j	a0ac <raise+0x54>

0000a118 <_kill_r>:
    a118:	ff010113          	addi	sp,sp,-16
    a11c:	00058713          	mv	a4,a1
    a120:	00812423          	sw	s0,8(sp)
    a124:	00912223          	sw	s1,4(sp)
    a128:	00050413          	mv	s0,a0
    a12c:	00060593          	mv	a1,a2
    a130:	00070513          	mv	a0,a4
    a134:	00112623          	sw	ra,12(sp)
    a138:	1c01a023          	sw	zero,448(gp) # 800009c0 <errno>
    a13c:	011000ef          	jal	ra,a94c <_kill>
    a140:	fff00793          	li	a5,-1
    a144:	00f50c63          	beq	a0,a5,a15c <_kill_r+0x44>
    a148:	00c12083          	lw	ra,12(sp)
    a14c:	00812403          	lw	s0,8(sp)
    a150:	00412483          	lw	s1,4(sp)
    a154:	01010113          	addi	sp,sp,16
    a158:	00008067          	ret
    a15c:	1c01a783          	lw	a5,448(gp) # 800009c0 <errno>
    a160:	fe0784e3          	beqz	a5,a148 <_kill_r+0x30>
    a164:	00c12083          	lw	ra,12(sp)
    a168:	00f42023          	sw	a5,0(s0)
    a16c:	00812403          	lw	s0,8(sp)
    a170:	00412483          	lw	s1,4(sp)
    a174:	01010113          	addi	sp,sp,16
    a178:	00008067          	ret

0000a17c <_getpid_r>:
    a17c:	7880006f          	j	a904 <_getpid>

0000a180 <__sread>:
    a180:	ff010113          	addi	sp,sp,-16
    a184:	00812423          	sw	s0,8(sp)
    a188:	00058413          	mv	s0,a1
    a18c:	00e59583          	lh	a1,14(a1)
    a190:	00112623          	sw	ra,12(sp)
    a194:	634000ef          	jal	ra,a7c8 <_read_r>
    a198:	02054063          	bltz	a0,a1b8 <__sread+0x38>
    a19c:	05042783          	lw	a5,80(s0)
    a1a0:	00c12083          	lw	ra,12(sp)
    a1a4:	00a787b3          	add	a5,a5,a0
    a1a8:	04f42823          	sw	a5,80(s0)
    a1ac:	00812403          	lw	s0,8(sp)
    a1b0:	01010113          	addi	sp,sp,16
    a1b4:	00008067          	ret
    a1b8:	00c45783          	lhu	a5,12(s0)
    a1bc:	fffff737          	lui	a4,0xfffff
    a1c0:	fff70713          	addi	a4,a4,-1 # ffffefff <__ctr0_io_space_begin+0xfffff1ff>
    a1c4:	00e7f7b3          	and	a5,a5,a4
    a1c8:	00c12083          	lw	ra,12(sp)
    a1cc:	00f41623          	sh	a5,12(s0)
    a1d0:	00812403          	lw	s0,8(sp)
    a1d4:	01010113          	addi	sp,sp,16
    a1d8:	00008067          	ret

0000a1dc <__swrite>:
    a1dc:	00c59783          	lh	a5,12(a1)
    a1e0:	fe010113          	addi	sp,sp,-32
    a1e4:	00812c23          	sw	s0,24(sp)
    a1e8:	00912a23          	sw	s1,20(sp)
    a1ec:	01212823          	sw	s2,16(sp)
    a1f0:	01312623          	sw	s3,12(sp)
    a1f4:	00112e23          	sw	ra,28(sp)
    a1f8:	1007f713          	andi	a4,a5,256
    a1fc:	00058413          	mv	s0,a1
    a200:	00050493          	mv	s1,a0
    a204:	00060913          	mv	s2,a2
    a208:	00068993          	mv	s3,a3
    a20c:	04071063          	bnez	a4,a24c <__swrite+0x70>
    a210:	fffff737          	lui	a4,0xfffff
    a214:	fff70713          	addi	a4,a4,-1 # ffffefff <__ctr0_io_space_begin+0xfffff1ff>
    a218:	00e7f7b3          	and	a5,a5,a4
    a21c:	00e41583          	lh	a1,14(s0)
    a220:	00f41623          	sh	a5,12(s0)
    a224:	01812403          	lw	s0,24(sp)
    a228:	01c12083          	lw	ra,28(sp)
    a22c:	00098693          	mv	a3,s3
    a230:	00090613          	mv	a2,s2
    a234:	00c12983          	lw	s3,12(sp)
    a238:	01012903          	lw	s2,16(sp)
    a23c:	00048513          	mv	a0,s1
    a240:	01412483          	lw	s1,20(sp)
    a244:	02010113          	addi	sp,sp,32
    a248:	2840006f          	j	a4cc <_write_r>
    a24c:	00e59583          	lh	a1,14(a1)
    a250:	00200693          	li	a3,2
    a254:	00000613          	li	a2,0
    a258:	508000ef          	jal	ra,a760 <_lseek_r>
    a25c:	00c41783          	lh	a5,12(s0)
    a260:	fb1ff06f          	j	a210 <__swrite+0x34>

0000a264 <__sseek>:
    a264:	ff010113          	addi	sp,sp,-16
    a268:	00812423          	sw	s0,8(sp)
    a26c:	00058413          	mv	s0,a1
    a270:	00e59583          	lh	a1,14(a1)
    a274:	00112623          	sw	ra,12(sp)
    a278:	4e8000ef          	jal	ra,a760 <_lseek_r>
    a27c:	fff00793          	li	a5,-1
    a280:	02f50863          	beq	a0,a5,a2b0 <__sseek+0x4c>
    a284:	00c45783          	lhu	a5,12(s0)
    a288:	00001737          	lui	a4,0x1
    a28c:	00c12083          	lw	ra,12(sp)
    a290:	00e7e7b3          	or	a5,a5,a4
    a294:	01079793          	slli	a5,a5,0x10
    a298:	4107d793          	srai	a5,a5,0x10
    a29c:	04a42823          	sw	a0,80(s0)
    a2a0:	00f41623          	sh	a5,12(s0)
    a2a4:	00812403          	lw	s0,8(sp)
    a2a8:	01010113          	addi	sp,sp,16
    a2ac:	00008067          	ret
    a2b0:	00c45783          	lhu	a5,12(s0)
    a2b4:	fffff737          	lui	a4,0xfffff
    a2b8:	fff70713          	addi	a4,a4,-1 # ffffefff <__ctr0_io_space_begin+0xfffff1ff>
    a2bc:	00e7f7b3          	and	a5,a5,a4
    a2c0:	01079793          	slli	a5,a5,0x10
    a2c4:	4107d793          	srai	a5,a5,0x10
    a2c8:	00c12083          	lw	ra,12(sp)
    a2cc:	00f41623          	sh	a5,12(s0)
    a2d0:	00812403          	lw	s0,8(sp)
    a2d4:	01010113          	addi	sp,sp,16
    a2d8:	00008067          	ret

0000a2dc <__sclose>:
    a2dc:	00e59583          	lh	a1,14(a1)
    a2e0:	2540006f          	j	a534 <_close_r>

0000a2e4 <__swbuf_r>:
    a2e4:	fe010113          	addi	sp,sp,-32
    a2e8:	00812c23          	sw	s0,24(sp)
    a2ec:	00912a23          	sw	s1,20(sp)
    a2f0:	01212823          	sw	s2,16(sp)
    a2f4:	00112e23          	sw	ra,28(sp)
    a2f8:	01312623          	sw	s3,12(sp)
    a2fc:	00050913          	mv	s2,a0
    a300:	00058493          	mv	s1,a1
    a304:	00060413          	mv	s0,a2
    a308:	00050663          	beqz	a0,a314 <__swbuf_r+0x30>
    a30c:	03852783          	lw	a5,56(a0)
    a310:	14078063          	beqz	a5,a450 <__swbuf_r+0x16c>
    a314:	01842783          	lw	a5,24(s0)
    a318:	00c41703          	lh	a4,12(s0)
    a31c:	00f42423          	sw	a5,8(s0)
    a320:	00877793          	andi	a5,a4,8
    a324:	08078263          	beqz	a5,a3a8 <__swbuf_r+0xc4>
    a328:	01042783          	lw	a5,16(s0)
    a32c:	06078e63          	beqz	a5,a3a8 <__swbuf_r+0xc4>
    a330:	01271693          	slli	a3,a4,0x12
    a334:	0ff4f993          	zext.b	s3,s1
    a338:	0ff4f493          	zext.b	s1,s1
    a33c:	0806da63          	bgez	a3,a3d0 <__swbuf_r+0xec>
    a340:	00042703          	lw	a4,0(s0)
    a344:	01442683          	lw	a3,20(s0)
    a348:	40f707b3          	sub	a5,a4,a5
    a34c:	0ad7da63          	bge	a5,a3,a400 <__swbuf_r+0x11c>
    a350:	00842683          	lw	a3,8(s0)
    a354:	00170613          	addi	a2,a4,1
    a358:	00c42023          	sw	a2,0(s0)
    a35c:	fff68693          	addi	a3,a3,-1 # 1fff <_svfprintf_r+0x13cb>
    a360:	00d42423          	sw	a3,8(s0)
    a364:	01370023          	sb	s3,0(a4)
    a368:	01442703          	lw	a4,20(s0)
    a36c:	00178793          	addi	a5,a5,1
    a370:	0cf70463          	beq	a4,a5,a438 <__swbuf_r+0x154>
    a374:	00c45783          	lhu	a5,12(s0)
    a378:	0017f793          	andi	a5,a5,1
    a37c:	00078663          	beqz	a5,a388 <__swbuf_r+0xa4>
    a380:	00a00793          	li	a5,10
    a384:	0af48a63          	beq	s1,a5,a438 <__swbuf_r+0x154>
    a388:	01c12083          	lw	ra,28(sp)
    a38c:	01812403          	lw	s0,24(sp)
    a390:	01012903          	lw	s2,16(sp)
    a394:	00c12983          	lw	s3,12(sp)
    a398:	00048513          	mv	a0,s1
    a39c:	01412483          	lw	s1,20(sp)
    a3a0:	02010113          	addi	sp,sp,32
    a3a4:	00008067          	ret
    a3a8:	00040593          	mv	a1,s0
    a3ac:	00090513          	mv	a0,s2
    a3b0:	ef9fe0ef          	jal	ra,92a8 <__swsetup_r>
    a3b4:	08051a63          	bnez	a0,a448 <__swbuf_r+0x164>
    a3b8:	00c41703          	lh	a4,12(s0)
    a3bc:	0ff4f993          	zext.b	s3,s1
    a3c0:	01042783          	lw	a5,16(s0)
    a3c4:	01271693          	slli	a3,a4,0x12
    a3c8:	0ff4f493          	zext.b	s1,s1
    a3cc:	f606cae3          	bltz	a3,a340 <__swbuf_r+0x5c>
    a3d0:	06442683          	lw	a3,100(s0)
    a3d4:	00002637          	lui	a2,0x2
    a3d8:	00c76733          	or	a4,a4,a2
    a3dc:	ffffe637          	lui	a2,0xffffe
    a3e0:	fff60613          	addi	a2,a2,-1 # ffffdfff <__ctr0_io_space_begin+0xffffe1ff>
    a3e4:	00c6f6b3          	and	a3,a3,a2
    a3e8:	00e41623          	sh	a4,12(s0)
    a3ec:	00042703          	lw	a4,0(s0)
    a3f0:	06d42223          	sw	a3,100(s0)
    a3f4:	01442683          	lw	a3,20(s0)
    a3f8:	40f707b3          	sub	a5,a4,a5
    a3fc:	f4d7cae3          	blt	a5,a3,a350 <__swbuf_r+0x6c>
    a400:	00040593          	mv	a1,s0
    a404:	00090513          	mv	a0,s2
    a408:	a44ff0ef          	jal	ra,964c <_fflush_r>
    a40c:	02051e63          	bnez	a0,a448 <__swbuf_r+0x164>
    a410:	00042703          	lw	a4,0(s0)
    a414:	00842683          	lw	a3,8(s0)
    a418:	00100793          	li	a5,1
    a41c:	00170613          	addi	a2,a4,1
    a420:	fff68693          	addi	a3,a3,-1
    a424:	00c42023          	sw	a2,0(s0)
    a428:	00d42423          	sw	a3,8(s0)
    a42c:	01370023          	sb	s3,0(a4)
    a430:	01442703          	lw	a4,20(s0)
    a434:	f4f710e3          	bne	a4,a5,a374 <__swbuf_r+0x90>
    a438:	00040593          	mv	a1,s0
    a43c:	00090513          	mv	a0,s2
    a440:	a0cff0ef          	jal	ra,964c <_fflush_r>
    a444:	f40502e3          	beqz	a0,a388 <__swbuf_r+0xa4>
    a448:	fff00493          	li	s1,-1
    a44c:	f3dff06f          	j	a388 <__swbuf_r+0xa4>
    a450:	becff0ef          	jal	ra,983c <__sinit>
    a454:	ec1ff06f          	j	a314 <__swbuf_r+0x30>

0000a458 <_wcrtomb_r>:
    a458:	fe010113          	addi	sp,sp,-32
    a45c:	00812c23          	sw	s0,24(sp)
    a460:	00912a23          	sw	s1,20(sp)
    a464:	00112e23          	sw	ra,28(sp)
    a468:	1101a783          	lw	a5,272(gp) # 80000910 <__global_locale+0xe0>
    a46c:	00050413          	mv	s0,a0
    a470:	00068493          	mv	s1,a3
    a474:	02058263          	beqz	a1,a498 <_wcrtomb_r+0x40>
    a478:	000780e7          	jalr	a5
    a47c:	fff00793          	li	a5,-1
    a480:	02f50663          	beq	a0,a5,a4ac <_wcrtomb_r+0x54>
    a484:	01c12083          	lw	ra,28(sp)
    a488:	01812403          	lw	s0,24(sp)
    a48c:	01412483          	lw	s1,20(sp)
    a490:	02010113          	addi	sp,sp,32
    a494:	00008067          	ret
    a498:	00000613          	li	a2,0
    a49c:	00410593          	addi	a1,sp,4
    a4a0:	000780e7          	jalr	a5
    a4a4:	fff00793          	li	a5,-1
    a4a8:	fcf51ee3          	bne	a0,a5,a484 <_wcrtomb_r+0x2c>
    a4ac:	0004a023          	sw	zero,0(s1)
    a4b0:	08a00793          	li	a5,138
    a4b4:	01c12083          	lw	ra,28(sp)
    a4b8:	00f42023          	sw	a5,0(s0)
    a4bc:	01812403          	lw	s0,24(sp)
    a4c0:	01412483          	lw	s1,20(sp)
    a4c4:	02010113          	addi	sp,sp,32
    a4c8:	00008067          	ret

0000a4cc <_write_r>:
    a4cc:	ff010113          	addi	sp,sp,-16
    a4d0:	00058713          	mv	a4,a1
    a4d4:	00812423          	sw	s0,8(sp)
    a4d8:	00912223          	sw	s1,4(sp)
    a4dc:	00060593          	mv	a1,a2
    a4e0:	00050413          	mv	s0,a0
    a4e4:	00068613          	mv	a2,a3
    a4e8:	00070513          	mv	a0,a4
    a4ec:	00112623          	sw	ra,12(sp)
    a4f0:	1c01a023          	sw	zero,448(gp) # 800009c0 <errno>
    a4f4:	57c000ef          	jal	ra,aa70 <_write>
    a4f8:	fff00793          	li	a5,-1
    a4fc:	00f50c63          	beq	a0,a5,a514 <_write_r+0x48>
    a500:	00c12083          	lw	ra,12(sp)
    a504:	00812403          	lw	s0,8(sp)
    a508:	00412483          	lw	s1,4(sp)
    a50c:	01010113          	addi	sp,sp,16
    a510:	00008067          	ret
    a514:	1c01a783          	lw	a5,448(gp) # 800009c0 <errno>
    a518:	fe0784e3          	beqz	a5,a500 <_write_r+0x34>
    a51c:	00c12083          	lw	ra,12(sp)
    a520:	00f42023          	sw	a5,0(s0)
    a524:	00812403          	lw	s0,8(sp)
    a528:	00412483          	lw	s1,4(sp)
    a52c:	01010113          	addi	sp,sp,16
    a530:	00008067          	ret

0000a534 <_close_r>:
    a534:	ff010113          	addi	sp,sp,-16
    a538:	00812423          	sw	s0,8(sp)
    a53c:	00912223          	sw	s1,4(sp)
    a540:	00050413          	mv	s0,a0
    a544:	00058513          	mv	a0,a1
    a548:	00112623          	sw	ra,12(sp)
    a54c:	1c01a023          	sw	zero,448(gp) # 800009c0 <errno>
    a550:	2e0000ef          	jal	ra,a830 <_close>
    a554:	fff00793          	li	a5,-1
    a558:	00f50c63          	beq	a0,a5,a570 <_close_r+0x3c>
    a55c:	00c12083          	lw	ra,12(sp)
    a560:	00812403          	lw	s0,8(sp)
    a564:	00412483          	lw	s1,4(sp)
    a568:	01010113          	addi	sp,sp,16
    a56c:	00008067          	ret
    a570:	1c01a783          	lw	a5,448(gp) # 800009c0 <errno>
    a574:	fe0784e3          	beqz	a5,a55c <_close_r+0x28>
    a578:	00c12083          	lw	ra,12(sp)
    a57c:	00f42023          	sw	a5,0(s0)
    a580:	00812403          	lw	s0,8(sp)
    a584:	00412483          	lw	s1,4(sp)
    a588:	01010113          	addi	sp,sp,16
    a58c:	00008067          	ret

0000a590 <_fclose_r>:
    a590:	ff010113          	addi	sp,sp,-16
    a594:	00112623          	sw	ra,12(sp)
    a598:	00812423          	sw	s0,8(sp)
    a59c:	00912223          	sw	s1,4(sp)
    a5a0:	01212023          	sw	s2,0(sp)
    a5a4:	02058063          	beqz	a1,a5c4 <_fclose_r+0x34>
    a5a8:	00058413          	mv	s0,a1
    a5ac:	00050493          	mv	s1,a0
    a5b0:	00050663          	beqz	a0,a5bc <_fclose_r+0x2c>
    a5b4:	03852783          	lw	a5,56(a0)
    a5b8:	0a078c63          	beqz	a5,a670 <_fclose_r+0xe0>
    a5bc:	00c41783          	lh	a5,12(s0)
    a5c0:	02079263          	bnez	a5,a5e4 <_fclose_r+0x54>
    a5c4:	00c12083          	lw	ra,12(sp)
    a5c8:	00812403          	lw	s0,8(sp)
    a5cc:	00000913          	li	s2,0
    a5d0:	00412483          	lw	s1,4(sp)
    a5d4:	00090513          	mv	a0,s2
    a5d8:	00012903          	lw	s2,0(sp)
    a5dc:	01010113          	addi	sp,sp,16
    a5e0:	00008067          	ret
    a5e4:	00040593          	mv	a1,s0
    a5e8:	00048513          	mv	a0,s1
    a5ec:	e15fe0ef          	jal	ra,9400 <__sflush_r>
    a5f0:	02c42783          	lw	a5,44(s0)
    a5f4:	00050913          	mv	s2,a0
    a5f8:	00078a63          	beqz	a5,a60c <_fclose_r+0x7c>
    a5fc:	01c42583          	lw	a1,28(s0)
    a600:	00048513          	mv	a0,s1
    a604:	000780e7          	jalr	a5
    a608:	06054c63          	bltz	a0,a680 <_fclose_r+0xf0>
    a60c:	00c45783          	lhu	a5,12(s0)
    a610:	0807f793          	andi	a5,a5,128
    a614:	06079e63          	bnez	a5,a690 <_fclose_r+0x100>
    a618:	03042583          	lw	a1,48(s0)
    a61c:	00058c63          	beqz	a1,a634 <_fclose_r+0xa4>
    a620:	04040793          	addi	a5,s0,64
    a624:	00f58663          	beq	a1,a5,a630 <_fclose_r+0xa0>
    a628:	00048513          	mv	a0,s1
    a62c:	fc5f80ef          	jal	ra,35f0 <_free_r>
    a630:	02042823          	sw	zero,48(s0)
    a634:	04442583          	lw	a1,68(s0)
    a638:	00058863          	beqz	a1,a648 <_fclose_r+0xb8>
    a63c:	00048513          	mv	a0,s1
    a640:	fb1f80ef          	jal	ra,35f0 <_free_r>
    a644:	04042223          	sw	zero,68(s0)
    a648:	a04ff0ef          	jal	ra,984c <__sfp_lock_acquire>
    a64c:	00041623          	sh	zero,12(s0)
    a650:	a00ff0ef          	jal	ra,9850 <__sfp_lock_release>
    a654:	00c12083          	lw	ra,12(sp)
    a658:	00812403          	lw	s0,8(sp)
    a65c:	00412483          	lw	s1,4(sp)
    a660:	00090513          	mv	a0,s2
    a664:	00012903          	lw	s2,0(sp)
    a668:	01010113          	addi	sp,sp,16
    a66c:	00008067          	ret
    a670:	9ccff0ef          	jal	ra,983c <__sinit>
    a674:	00c41783          	lh	a5,12(s0)
    a678:	f40786e3          	beqz	a5,a5c4 <_fclose_r+0x34>
    a67c:	f69ff06f          	j	a5e4 <_fclose_r+0x54>
    a680:	00c45783          	lhu	a5,12(s0)
    a684:	fff00913          	li	s2,-1
    a688:	0807f793          	andi	a5,a5,128
    a68c:	f80786e3          	beqz	a5,a618 <_fclose_r+0x88>
    a690:	01042583          	lw	a1,16(s0)
    a694:	00048513          	mv	a0,s1
    a698:	f59f80ef          	jal	ra,35f0 <_free_r>
    a69c:	f7dff06f          	j	a618 <_fclose_r+0x88>

0000a6a0 <_fstat_r>:
    a6a0:	ff010113          	addi	sp,sp,-16
    a6a4:	00058713          	mv	a4,a1
    a6a8:	00812423          	sw	s0,8(sp)
    a6ac:	00912223          	sw	s1,4(sp)
    a6b0:	00050413          	mv	s0,a0
    a6b4:	00060593          	mv	a1,a2
    a6b8:	00070513          	mv	a0,a4
    a6bc:	00112623          	sw	ra,12(sp)
    a6c0:	1c01a023          	sw	zero,448(gp) # 800009c0 <errno>
    a6c4:	1e0000ef          	jal	ra,a8a4 <_fstat>
    a6c8:	fff00793          	li	a5,-1
    a6cc:	00f50c63          	beq	a0,a5,a6e4 <_fstat_r+0x44>
    a6d0:	00c12083          	lw	ra,12(sp)
    a6d4:	00812403          	lw	s0,8(sp)
    a6d8:	00412483          	lw	s1,4(sp)
    a6dc:	01010113          	addi	sp,sp,16
    a6e0:	00008067          	ret
    a6e4:	1c01a783          	lw	a5,448(gp) # 800009c0 <errno>
    a6e8:	fe0784e3          	beqz	a5,a6d0 <_fstat_r+0x30>
    a6ec:	00c12083          	lw	ra,12(sp)
    a6f0:	00f42023          	sw	a5,0(s0)
    a6f4:	00812403          	lw	s0,8(sp)
    a6f8:	00412483          	lw	s1,4(sp)
    a6fc:	01010113          	addi	sp,sp,16
    a700:	00008067          	ret

0000a704 <_isatty_r>:
    a704:	ff010113          	addi	sp,sp,-16
    a708:	00812423          	sw	s0,8(sp)
    a70c:	00912223          	sw	s1,4(sp)
    a710:	00050413          	mv	s0,a0
    a714:	00058513          	mv	a0,a1
    a718:	00112623          	sw	ra,12(sp)
    a71c:	1c01a023          	sw	zero,448(gp) # 800009c0 <errno>
    a720:	1ec000ef          	jal	ra,a90c <_isatty>
    a724:	fff00793          	li	a5,-1
    a728:	00f50c63          	beq	a0,a5,a740 <_isatty_r+0x3c>
    a72c:	00c12083          	lw	ra,12(sp)
    a730:	00812403          	lw	s0,8(sp)
    a734:	00412483          	lw	s1,4(sp)
    a738:	01010113          	addi	sp,sp,16
    a73c:	00008067          	ret
    a740:	1c01a783          	lw	a5,448(gp) # 800009c0 <errno>
    a744:	fe0784e3          	beqz	a5,a72c <_isatty_r+0x28>
    a748:	00c12083          	lw	ra,12(sp)
    a74c:	00f42023          	sw	a5,0(s0)
    a750:	00812403          	lw	s0,8(sp)
    a754:	00412483          	lw	s1,4(sp)
    a758:	01010113          	addi	sp,sp,16
    a75c:	00008067          	ret

0000a760 <_lseek_r>:
    a760:	ff010113          	addi	sp,sp,-16
    a764:	00058713          	mv	a4,a1
    a768:	00812423          	sw	s0,8(sp)
    a76c:	00912223          	sw	s1,4(sp)
    a770:	00060593          	mv	a1,a2
    a774:	00050413          	mv	s0,a0
    a778:	00068613          	mv	a2,a3
    a77c:	00070513          	mv	a0,a4
    a780:	00112623          	sw	ra,12(sp)
    a784:	1c01a023          	sw	zero,448(gp) # 800009c0 <errno>
    a788:	1e8000ef          	jal	ra,a970 <_lseek>
    a78c:	fff00793          	li	a5,-1
    a790:	00f50c63          	beq	a0,a5,a7a8 <_lseek_r+0x48>
    a794:	00c12083          	lw	ra,12(sp)
    a798:	00812403          	lw	s0,8(sp)
    a79c:	00412483          	lw	s1,4(sp)
    a7a0:	01010113          	addi	sp,sp,16
    a7a4:	00008067          	ret
    a7a8:	1c01a783          	lw	a5,448(gp) # 800009c0 <errno>
    a7ac:	fe0784e3          	beqz	a5,a794 <_lseek_r+0x34>
    a7b0:	00c12083          	lw	ra,12(sp)
    a7b4:	00f42023          	sw	a5,0(s0)
    a7b8:	00812403          	lw	s0,8(sp)
    a7bc:	00412483          	lw	s1,4(sp)
    a7c0:	01010113          	addi	sp,sp,16
    a7c4:	00008067          	ret

0000a7c8 <_read_r>:
    a7c8:	ff010113          	addi	sp,sp,-16
    a7cc:	00058713          	mv	a4,a1
    a7d0:	00812423          	sw	s0,8(sp)
    a7d4:	00912223          	sw	s1,4(sp)
    a7d8:	00060593          	mv	a1,a2
    a7dc:	00050413          	mv	s0,a0
    a7e0:	00068613          	mv	a2,a3
    a7e4:	00070513          	mv	a0,a4
    a7e8:	00112623          	sw	ra,12(sp)
    a7ec:	1c01a023          	sw	zero,448(gp) # 800009c0 <errno>
    a7f0:	1c4000ef          	jal	ra,a9b4 <_read>
    a7f4:	fff00793          	li	a5,-1
    a7f8:	00f50c63          	beq	a0,a5,a810 <_read_r+0x48>
    a7fc:	00c12083          	lw	ra,12(sp)
    a800:	00812403          	lw	s0,8(sp)
    a804:	00412483          	lw	s1,4(sp)
    a808:	01010113          	addi	sp,sp,16
    a80c:	00008067          	ret
    a810:	1c01a783          	lw	a5,448(gp) # 800009c0 <errno>
    a814:	fe0784e3          	beqz	a5,a7fc <_read_r+0x34>
    a818:	00c12083          	lw	ra,12(sp)
    a81c:	00f42023          	sw	a5,0(s0)
    a820:	00812403          	lw	s0,8(sp)
    a824:	00412483          	lw	s1,4(sp)
    a828:	01010113          	addi	sp,sp,16
    a82c:	00008067          	ret

0000a830 <_close>:
    a830:	ff010113          	addi	sp,sp,-16
    a834:	00112623          	sw	ra,12(sp)
    a838:	00812423          	sw	s0,8(sp)
    a83c:	03900893          	li	a7,57
    a840:	00000073          	ecall
    a844:	00050413          	mv	s0,a0
    a848:	00054c63          	bltz	a0,a860 <_close+0x30>
    a84c:	00c12083          	lw	ra,12(sp)
    a850:	00040513          	mv	a0,s0
    a854:	00812403          	lw	s0,8(sp)
    a858:	01010113          	addi	sp,sp,16
    a85c:	00008067          	ret
    a860:	40800433          	neg	s0,s0
    a864:	d19fc0ef          	jal	ra,757c <__errno>
    a868:	00852023          	sw	s0,0(a0)
    a86c:	fff00413          	li	s0,-1
    a870:	fddff06f          	j	a84c <_close+0x1c>

0000a874 <_exit>:
    a874:	05d00893          	li	a7,93
    a878:	00000073          	ecall
    a87c:	00054463          	bltz	a0,a884 <_exit+0x10>
    a880:	0000006f          	j	a880 <_exit+0xc>
    a884:	ff010113          	addi	sp,sp,-16
    a888:	00812423          	sw	s0,8(sp)
    a88c:	00050413          	mv	s0,a0
    a890:	00112623          	sw	ra,12(sp)
    a894:	40800433          	neg	s0,s0
    a898:	ce5fc0ef          	jal	ra,757c <__errno>
    a89c:	00852023          	sw	s0,0(a0)
    a8a0:	0000006f          	j	a8a0 <_exit+0x2c>

0000a8a4 <_fstat>:
    a8a4:	f7010113          	addi	sp,sp,-144
    a8a8:	08912223          	sw	s1,132(sp)
    a8ac:	08112623          	sw	ra,140(sp)
    a8b0:	00058493          	mv	s1,a1
    a8b4:	08812423          	sw	s0,136(sp)
    a8b8:	05000893          	li	a7,80
    a8bc:	00010593          	mv	a1,sp
    a8c0:	00000073          	ecall
    a8c4:	00050413          	mv	s0,a0
    a8c8:	02054463          	bltz	a0,a8f0 <_fstat+0x4c>
    a8cc:	00048513          	mv	a0,s1
    a8d0:	00010593          	mv	a1,sp
    a8d4:	1e0000ef          	jal	ra,aab4 <_conv_stat>
    a8d8:	08c12083          	lw	ra,140(sp)
    a8dc:	00040513          	mv	a0,s0
    a8e0:	08812403          	lw	s0,136(sp)
    a8e4:	08412483          	lw	s1,132(sp)
    a8e8:	09010113          	addi	sp,sp,144
    a8ec:	00008067          	ret
    a8f0:	40800433          	neg	s0,s0
    a8f4:	c89fc0ef          	jal	ra,757c <__errno>
    a8f8:	00852023          	sw	s0,0(a0)
    a8fc:	fff00413          	li	s0,-1
    a900:	fcdff06f          	j	a8cc <_fstat+0x28>

0000a904 <_getpid>:
    a904:	00100513          	li	a0,1
    a908:	00008067          	ret

0000a90c <_isatty>:
    a90c:	f9010113          	addi	sp,sp,-112
    a910:	00810593          	addi	a1,sp,8
    a914:	06112623          	sw	ra,108(sp)
    a918:	f8dff0ef          	jal	ra,a8a4 <_fstat>
    a91c:	fff00793          	li	a5,-1
    a920:	00f50e63          	beq	a0,a5,a93c <_isatty+0x30>
    a924:	00c12503          	lw	a0,12(sp)
    a928:	06c12083          	lw	ra,108(sp)
    a92c:	00d55513          	srli	a0,a0,0xd
    a930:	00157513          	andi	a0,a0,1
    a934:	07010113          	addi	sp,sp,112
    a938:	00008067          	ret
    a93c:	06c12083          	lw	ra,108(sp)
    a940:	00000513          	li	a0,0
    a944:	07010113          	addi	sp,sp,112
    a948:	00008067          	ret

0000a94c <_kill>:
    a94c:	ff010113          	addi	sp,sp,-16
    a950:	00112623          	sw	ra,12(sp)
    a954:	c29fc0ef          	jal	ra,757c <__errno>
    a958:	00c12083          	lw	ra,12(sp)
    a95c:	01600793          	li	a5,22
    a960:	00f52023          	sw	a5,0(a0)
    a964:	fff00513          	li	a0,-1
    a968:	01010113          	addi	sp,sp,16
    a96c:	00008067          	ret

0000a970 <_lseek>:
    a970:	ff010113          	addi	sp,sp,-16
    a974:	00112623          	sw	ra,12(sp)
    a978:	00812423          	sw	s0,8(sp)
    a97c:	03e00893          	li	a7,62
    a980:	00000073          	ecall
    a984:	00050413          	mv	s0,a0
    a988:	00054c63          	bltz	a0,a9a0 <_lseek+0x30>
    a98c:	00c12083          	lw	ra,12(sp)
    a990:	00040513          	mv	a0,s0
    a994:	00812403          	lw	s0,8(sp)
    a998:	01010113          	addi	sp,sp,16
    a99c:	00008067          	ret
    a9a0:	40800433          	neg	s0,s0
    a9a4:	bd9fc0ef          	jal	ra,757c <__errno>
    a9a8:	00852023          	sw	s0,0(a0)
    a9ac:	fff00413          	li	s0,-1
    a9b0:	fddff06f          	j	a98c <_lseek+0x1c>

0000a9b4 <_read>:
    a9b4:	ff010113          	addi	sp,sp,-16
    a9b8:	00112623          	sw	ra,12(sp)
    a9bc:	00812423          	sw	s0,8(sp)
    a9c0:	03f00893          	li	a7,63
    a9c4:	00000073          	ecall
    a9c8:	00050413          	mv	s0,a0
    a9cc:	00054c63          	bltz	a0,a9e4 <_read+0x30>
    a9d0:	00c12083          	lw	ra,12(sp)
    a9d4:	00040513          	mv	a0,s0
    a9d8:	00812403          	lw	s0,8(sp)
    a9dc:	01010113          	addi	sp,sp,16
    a9e0:	00008067          	ret
    a9e4:	40800433          	neg	s0,s0
    a9e8:	b95fc0ef          	jal	ra,757c <__errno>
    a9ec:	00852023          	sw	s0,0(a0)
    a9f0:	fff00413          	li	s0,-1
    a9f4:	fddff06f          	j	a9d0 <_read+0x1c>

0000a9f8 <_sbrk>:
    a9f8:	1c41a703          	lw	a4,452(gp) # 800009c4 <heap_end.0>
    a9fc:	ff010113          	addi	sp,sp,-16
    aa00:	00112623          	sw	ra,12(sp)
    aa04:	00050793          	mv	a5,a0
    aa08:	02071063          	bnez	a4,aa28 <_sbrk+0x30>
    aa0c:	0d600893          	li	a7,214
    aa10:	00000513          	li	a0,0
    aa14:	00000073          	ecall
    aa18:	fff00613          	li	a2,-1
    aa1c:	00050713          	mv	a4,a0
    aa20:	02c50a63          	beq	a0,a2,aa54 <_sbrk+0x5c>
    aa24:	1ca1a223          	sw	a0,452(gp) # 800009c4 <heap_end.0>
    aa28:	0d600893          	li	a7,214
    aa2c:	00e78533          	add	a0,a5,a4
    aa30:	00000073          	ecall
    aa34:	1c41a703          	lw	a4,452(gp) # 800009c4 <heap_end.0>
    aa38:	00e787b3          	add	a5,a5,a4
    aa3c:	00f51c63          	bne	a0,a5,aa54 <_sbrk+0x5c>
    aa40:	00c12083          	lw	ra,12(sp)
    aa44:	1ca1a223          	sw	a0,452(gp) # 800009c4 <heap_end.0>
    aa48:	00070513          	mv	a0,a4
    aa4c:	01010113          	addi	sp,sp,16
    aa50:	00008067          	ret
    aa54:	b29fc0ef          	jal	ra,757c <__errno>
    aa58:	00c12083          	lw	ra,12(sp)
    aa5c:	00c00793          	li	a5,12
    aa60:	00f52023          	sw	a5,0(a0)
    aa64:	fff00513          	li	a0,-1
    aa68:	01010113          	addi	sp,sp,16
    aa6c:	00008067          	ret

0000aa70 <_write>:
    aa70:	ff010113          	addi	sp,sp,-16
    aa74:	00112623          	sw	ra,12(sp)
    aa78:	00812423          	sw	s0,8(sp)
    aa7c:	04000893          	li	a7,64
    aa80:	00000073          	ecall
    aa84:	00050413          	mv	s0,a0
    aa88:	00054c63          	bltz	a0,aaa0 <_write+0x30>
    aa8c:	00c12083          	lw	ra,12(sp)
    aa90:	00040513          	mv	a0,s0
    aa94:	00812403          	lw	s0,8(sp)
    aa98:	01010113          	addi	sp,sp,16
    aa9c:	00008067          	ret
    aaa0:	40800433          	neg	s0,s0
    aaa4:	ad9fc0ef          	jal	ra,757c <__errno>
    aaa8:	00852023          	sw	s0,0(a0)
    aaac:	fff00413          	li	s0,-1
    aab0:	fddff06f          	j	aa8c <_write+0x1c>

0000aab4 <_conv_stat>:
    aab4:	0185d703          	lhu	a4,24(a1)
    aab8:	0145d783          	lhu	a5,20(a1)
    aabc:	ff010113          	addi	sp,sp,-16
    aac0:	01c5a283          	lw	t0,28(a1)
    aac4:	0205af83          	lw	t6,32(a1)
    aac8:	0305af03          	lw	t5,48(a1)
    aacc:	0405ae83          	lw	t4,64(a1)
    aad0:	0385ae03          	lw	t3,56(a1)
    aad4:	0485a303          	lw	t1,72(a1)
    aad8:	04c5a383          	lw	t2,76(a1)
    aadc:	0585a803          	lw	a6,88(a1)
    aae0:	05c5a883          	lw	a7,92(a1)
    aae4:	00812623          	sw	s0,12(sp)
    aae8:	00912423          	sw	s1,8(sp)
    aaec:	0105a403          	lw	s0,16(a1)
    aaf0:	0085a483          	lw	s1,8(a1)
    aaf4:	01212223          	sw	s2,4(sp)
    aaf8:	0005a903          	lw	s2,0(a1)
    aafc:	0685a603          	lw	a2,104(a1)
    ab00:	01071713          	slli	a4,a4,0x10
    ab04:	00e7e7b3          	or	a5,a5,a4
    ab08:	06c5a683          	lw	a3,108(a1)
    ab0c:	01251023          	sh	s2,0(a0)
    ab10:	00951123          	sh	s1,2(a0)
    ab14:	00852223          	sw	s0,4(a0)
    ab18:	00f52423          	sw	a5,8(a0)
    ab1c:	00551623          	sh	t0,12(a0)
    ab20:	01f51723          	sh	t6,14(a0)
    ab24:	01e52823          	sw	t5,16(a0)
    ab28:	05d52623          	sw	t4,76(a0)
    ab2c:	05c52423          	sw	t3,72(a0)
    ab30:	00652c23          	sw	t1,24(a0)
    ab34:	00752e23          	sw	t2,28(a0)
    ab38:	03052423          	sw	a6,40(a0)
    ab3c:	03152623          	sw	a7,44(a0)
    ab40:	02c52c23          	sw	a2,56(a0)
    ab44:	00c12403          	lw	s0,12(sp)
    ab48:	02d52e23          	sw	a3,60(a0)
    ab4c:	00812483          	lw	s1,8(sp)
    ab50:	00412903          	lw	s2,4(sp)
    ab54:	01010113          	addi	sp,sp,16
    ab58:	00008067          	ret

0000ab5c <__udivdi3>:
    ab5c:	fd010113          	addi	sp,sp,-48
    ab60:	01412c23          	sw	s4,24(sp)
    ab64:	02112623          	sw	ra,44(sp)
    ab68:	02812423          	sw	s0,40(sp)
    ab6c:	02912223          	sw	s1,36(sp)
    ab70:	03212023          	sw	s2,32(sp)
    ab74:	01312e23          	sw	s3,28(sp)
    ab78:	01512a23          	sw	s5,20(sp)
    ab7c:	01612823          	sw	s6,16(sp)
    ab80:	01712623          	sw	s7,12(sp)
    ab84:	01812423          	sw	s8,8(sp)
    ab88:	01912223          	sw	s9,4(sp)
    ab8c:	00050a13          	mv	s4,a0
    ab90:	38069463          	bnez	a3,af18 <__udivdi3+0x3bc>
    ab94:	000107b7          	lui	a5,0x10
    ab98:	00060993          	mv	s3,a2
    ab9c:	00050493          	mv	s1,a0
    aba0:	c8078793          	addi	a5,a5,-896 # fc80 <__clz_tab>
    aba4:	12c5f863          	bgeu	a1,a2,acd4 <__udivdi3+0x178>
    aba8:	00010737          	lui	a4,0x10
    abac:	00058913          	mv	s2,a1
    abb0:	10e67863          	bgeu	a2,a4,acc0 <__udivdi3+0x164>
    abb4:	10063713          	sltiu	a4,a2,256
    abb8:	00174713          	xori	a4,a4,1
    abbc:	00371713          	slli	a4,a4,0x3
    abc0:	00e656b3          	srl	a3,a2,a4
    abc4:	00d787b3          	add	a5,a5,a3
    abc8:	0007c783          	lbu	a5,0(a5)
    abcc:	02000693          	li	a3,32
    abd0:	00e787b3          	add	a5,a5,a4
    abd4:	40f68733          	sub	a4,a3,a5
    abd8:	00f68c63          	beq	a3,a5,abf0 <__udivdi3+0x94>
    abdc:	00e59933          	sll	s2,a1,a4
    abe0:	00fa57b3          	srl	a5,s4,a5
    abe4:	00e619b3          	sll	s3,a2,a4
    abe8:	0127e933          	or	s2,a5,s2
    abec:	00ea14b3          	sll	s1,s4,a4
    abf0:	0109da93          	srli	s5,s3,0x10
    abf4:	000a8593          	mv	a1,s5
    abf8:	00090513          	mv	a0,s2
    abfc:	01099b13          	slli	s6,s3,0x10
    ac00:	d6df50ef          	jal	ra,96c <__hidden___udivsi3>
    ac04:	010b5b13          	srli	s6,s6,0x10
    ac08:	00050593          	mv	a1,a0
    ac0c:	00050a13          	mv	s4,a0
    ac10:	000b0513          	mv	a0,s6
    ac14:	d2df50ef          	jal	ra,940 <__mulsi3>
    ac18:	00050413          	mv	s0,a0
    ac1c:	000a8593          	mv	a1,s5
    ac20:	00090513          	mv	a0,s2
    ac24:	d91f50ef          	jal	ra,9b4 <__umodsi3>
    ac28:	01051513          	slli	a0,a0,0x10
    ac2c:	0104d713          	srli	a4,s1,0x10
    ac30:	00a76733          	or	a4,a4,a0
    ac34:	000a0913          	mv	s2,s4
    ac38:	00877e63          	bgeu	a4,s0,ac54 <__udivdi3+0xf8>
    ac3c:	00e98733          	add	a4,s3,a4
    ac40:	fffa0913          	addi	s2,s4,-1
    ac44:	01376863          	bltu	a4,s3,ac54 <__udivdi3+0xf8>
    ac48:	00877663          	bgeu	a4,s0,ac54 <__udivdi3+0xf8>
    ac4c:	ffea0913          	addi	s2,s4,-2
    ac50:	01370733          	add	a4,a4,s3
    ac54:	40870433          	sub	s0,a4,s0
    ac58:	000a8593          	mv	a1,s5
    ac5c:	00040513          	mv	a0,s0
    ac60:	d0df50ef          	jal	ra,96c <__hidden___udivsi3>
    ac64:	00050593          	mv	a1,a0
    ac68:	00050a13          	mv	s4,a0
    ac6c:	000b0513          	mv	a0,s6
    ac70:	cd1f50ef          	jal	ra,940 <__mulsi3>
    ac74:	00050b13          	mv	s6,a0
    ac78:	000a8593          	mv	a1,s5
    ac7c:	00040513          	mv	a0,s0
    ac80:	d35f50ef          	jal	ra,9b4 <__umodsi3>
    ac84:	01049493          	slli	s1,s1,0x10
    ac88:	01051513          	slli	a0,a0,0x10
    ac8c:	0104d493          	srli	s1,s1,0x10
    ac90:	00a4e4b3          	or	s1,s1,a0
    ac94:	000a0713          	mv	a4,s4
    ac98:	0164fc63          	bgeu	s1,s6,acb0 <__udivdi3+0x154>
    ac9c:	009984b3          	add	s1,s3,s1
    aca0:	fffa0713          	addi	a4,s4,-1
    aca4:	0134e663          	bltu	s1,s3,acb0 <__udivdi3+0x154>
    aca8:	0164f463          	bgeu	s1,s6,acb0 <__udivdi3+0x154>
    acac:	ffea0713          	addi	a4,s4,-2
    acb0:	01091793          	slli	a5,s2,0x10
    acb4:	00e7e7b3          	or	a5,a5,a4
    acb8:	00000913          	li	s2,0
    acbc:	1200006f          	j	addc <__udivdi3+0x280>
    acc0:	010006b7          	lui	a3,0x1000
    acc4:	01000713          	li	a4,16
    acc8:	eed66ce3          	bltu	a2,a3,abc0 <__udivdi3+0x64>
    accc:	01800713          	li	a4,24
    acd0:	ef1ff06f          	j	abc0 <__udivdi3+0x64>
    acd4:	00000713          	li	a4,0
    acd8:	00060c63          	beqz	a2,acf0 <__udivdi3+0x194>
    acdc:	00010737          	lui	a4,0x10
    ace0:	12e67c63          	bgeu	a2,a4,ae18 <__udivdi3+0x2bc>
    ace4:	10063713          	sltiu	a4,a2,256
    ace8:	00174713          	xori	a4,a4,1
    acec:	00371713          	slli	a4,a4,0x3
    acf0:	00e656b3          	srl	a3,a2,a4
    acf4:	00d787b3          	add	a5,a5,a3
    acf8:	0007c783          	lbu	a5,0(a5)
    acfc:	02000693          	li	a3,32
    ad00:	00e787b3          	add	a5,a5,a4
    ad04:	40f68733          	sub	a4,a3,a5
    ad08:	12f69263          	bne	a3,a5,ae2c <__udivdi3+0x2d0>
    ad0c:	40c58a33          	sub	s4,a1,a2
    ad10:	00100913          	li	s2,1
    ad14:	0109db13          	srli	s6,s3,0x10
    ad18:	000b0593          	mv	a1,s6
    ad1c:	000a0513          	mv	a0,s4
    ad20:	01099b93          	slli	s7,s3,0x10
    ad24:	c49f50ef          	jal	ra,96c <__hidden___udivsi3>
    ad28:	010bdb93          	srli	s7,s7,0x10
    ad2c:	00050593          	mv	a1,a0
    ad30:	00050c13          	mv	s8,a0
    ad34:	000b8513          	mv	a0,s7
    ad38:	c09f50ef          	jal	ra,940 <__mulsi3>
    ad3c:	00050a93          	mv	s5,a0
    ad40:	000b0593          	mv	a1,s6
    ad44:	000a0513          	mv	a0,s4
    ad48:	c6df50ef          	jal	ra,9b4 <__umodsi3>
    ad4c:	01051513          	slli	a0,a0,0x10
    ad50:	0104d713          	srli	a4,s1,0x10
    ad54:	00a76733          	or	a4,a4,a0
    ad58:	000c0a13          	mv	s4,s8
    ad5c:	01577e63          	bgeu	a4,s5,ad78 <__udivdi3+0x21c>
    ad60:	00e98733          	add	a4,s3,a4
    ad64:	fffc0a13          	addi	s4,s8,-1
    ad68:	01376863          	bltu	a4,s3,ad78 <__udivdi3+0x21c>
    ad6c:	01577663          	bgeu	a4,s5,ad78 <__udivdi3+0x21c>
    ad70:	ffec0a13          	addi	s4,s8,-2
    ad74:	01370733          	add	a4,a4,s3
    ad78:	41570433          	sub	s0,a4,s5
    ad7c:	000b0593          	mv	a1,s6
    ad80:	00040513          	mv	a0,s0
    ad84:	be9f50ef          	jal	ra,96c <__hidden___udivsi3>
    ad88:	00050593          	mv	a1,a0
    ad8c:	00050a93          	mv	s5,a0
    ad90:	000b8513          	mv	a0,s7
    ad94:	badf50ef          	jal	ra,940 <__mulsi3>
    ad98:	00050b93          	mv	s7,a0
    ad9c:	000b0593          	mv	a1,s6
    ada0:	00040513          	mv	a0,s0
    ada4:	c11f50ef          	jal	ra,9b4 <__umodsi3>
    ada8:	01049493          	slli	s1,s1,0x10
    adac:	01051513          	slli	a0,a0,0x10
    adb0:	0104d493          	srli	s1,s1,0x10
    adb4:	00a4e4b3          	or	s1,s1,a0
    adb8:	000a8713          	mv	a4,s5
    adbc:	0174fc63          	bgeu	s1,s7,add4 <__udivdi3+0x278>
    adc0:	009984b3          	add	s1,s3,s1
    adc4:	fffa8713          	addi	a4,s5,-1 # 7fffffff <__ctr0_io_space_begin+0x800001ff>
    adc8:	0134e663          	bltu	s1,s3,add4 <__udivdi3+0x278>
    adcc:	0174f463          	bgeu	s1,s7,add4 <__udivdi3+0x278>
    add0:	ffea8713          	addi	a4,s5,-2
    add4:	010a1793          	slli	a5,s4,0x10
    add8:	00e7e7b3          	or	a5,a5,a4
    addc:	02c12083          	lw	ra,44(sp)
    ade0:	02812403          	lw	s0,40(sp)
    ade4:	02412483          	lw	s1,36(sp)
    ade8:	01c12983          	lw	s3,28(sp)
    adec:	01812a03          	lw	s4,24(sp)
    adf0:	01412a83          	lw	s5,20(sp)
    adf4:	01012b03          	lw	s6,16(sp)
    adf8:	00c12b83          	lw	s7,12(sp)
    adfc:	00812c03          	lw	s8,8(sp)
    ae00:	00412c83          	lw	s9,4(sp)
    ae04:	00090593          	mv	a1,s2
    ae08:	00078513          	mv	a0,a5
    ae0c:	02012903          	lw	s2,32(sp)
    ae10:	03010113          	addi	sp,sp,48
    ae14:	00008067          	ret
    ae18:	010006b7          	lui	a3,0x1000
    ae1c:	01000713          	li	a4,16
    ae20:	ecd668e3          	bltu	a2,a3,acf0 <__udivdi3+0x194>
    ae24:	01800713          	li	a4,24
    ae28:	ec9ff06f          	j	acf0 <__udivdi3+0x194>
    ae2c:	00e619b3          	sll	s3,a2,a4
    ae30:	00f5d933          	srl	s2,a1,a5
    ae34:	0109db93          	srli	s7,s3,0x10
    ae38:	00e595b3          	sll	a1,a1,a4
    ae3c:	00fa57b3          	srl	a5,s4,a5
    ae40:	00b7eab3          	or	s5,a5,a1
    ae44:	00ea14b3          	sll	s1,s4,a4
    ae48:	000b8593          	mv	a1,s7
    ae4c:	00090513          	mv	a0,s2
    ae50:	01099a13          	slli	s4,s3,0x10
    ae54:	b19f50ef          	jal	ra,96c <__hidden___udivsi3>
    ae58:	010a5a13          	srli	s4,s4,0x10
    ae5c:	00050593          	mv	a1,a0
    ae60:	00050b13          	mv	s6,a0
    ae64:	000a0513          	mv	a0,s4
    ae68:	ad9f50ef          	jal	ra,940 <__mulsi3>
    ae6c:	00050413          	mv	s0,a0
    ae70:	000b8593          	mv	a1,s7
    ae74:	00090513          	mv	a0,s2
    ae78:	b3df50ef          	jal	ra,9b4 <__umodsi3>
    ae7c:	01051513          	slli	a0,a0,0x10
    ae80:	010ad713          	srli	a4,s5,0x10
    ae84:	00a76733          	or	a4,a4,a0
    ae88:	000b0913          	mv	s2,s6
    ae8c:	00877e63          	bgeu	a4,s0,aea8 <__udivdi3+0x34c>
    ae90:	00e98733          	add	a4,s3,a4
    ae94:	fffb0913          	addi	s2,s6,-1
    ae98:	01376863          	bltu	a4,s3,aea8 <__udivdi3+0x34c>
    ae9c:	00877663          	bgeu	a4,s0,aea8 <__udivdi3+0x34c>
    aea0:	ffeb0913          	addi	s2,s6,-2
    aea4:	01370733          	add	a4,a4,s3
    aea8:	40870433          	sub	s0,a4,s0
    aeac:	000b8593          	mv	a1,s7
    aeb0:	00040513          	mv	a0,s0
    aeb4:	ab9f50ef          	jal	ra,96c <__hidden___udivsi3>
    aeb8:	00050593          	mv	a1,a0
    aebc:	00050b13          	mv	s6,a0
    aec0:	000a0513          	mv	a0,s4
    aec4:	a7df50ef          	jal	ra,940 <__mulsi3>
    aec8:	00050a13          	mv	s4,a0
    aecc:	000b8593          	mv	a1,s7
    aed0:	00040513          	mv	a0,s0
    aed4:	ae1f50ef          	jal	ra,9b4 <__umodsi3>
    aed8:	010a9793          	slli	a5,s5,0x10
    aedc:	01051513          	slli	a0,a0,0x10
    aee0:	0107d793          	srli	a5,a5,0x10
    aee4:	00a7e7b3          	or	a5,a5,a0
    aee8:	000b0713          	mv	a4,s6
    aeec:	0147fe63          	bgeu	a5,s4,af08 <__udivdi3+0x3ac>
    aef0:	00f987b3          	add	a5,s3,a5
    aef4:	fffb0713          	addi	a4,s6,-1
    aef8:	0137e863          	bltu	a5,s3,af08 <__udivdi3+0x3ac>
    aefc:	0147f663          	bgeu	a5,s4,af08 <__udivdi3+0x3ac>
    af00:	ffeb0713          	addi	a4,s6,-2
    af04:	013787b3          	add	a5,a5,s3
    af08:	01091913          	slli	s2,s2,0x10
    af0c:	41478a33          	sub	s4,a5,s4
    af10:	00e96933          	or	s2,s2,a4
    af14:	e01ff06f          	j	ad14 <__udivdi3+0x1b8>
    af18:	1ed5ee63          	bltu	a1,a3,b114 <__udivdi3+0x5b8>
    af1c:	000107b7          	lui	a5,0x10
    af20:	04f6f463          	bgeu	a3,a5,af68 <__udivdi3+0x40c>
    af24:	1006b713          	sltiu	a4,a3,256
    af28:	00174713          	xori	a4,a4,1
    af2c:	00371713          	slli	a4,a4,0x3
    af30:	000107b7          	lui	a5,0x10
    af34:	00e6d533          	srl	a0,a3,a4
    af38:	c8078793          	addi	a5,a5,-896 # fc80 <__clz_tab>
    af3c:	00a787b3          	add	a5,a5,a0
    af40:	0007c803          	lbu	a6,0(a5)
    af44:	02000793          	li	a5,32
    af48:	00e80833          	add	a6,a6,a4
    af4c:	41078933          	sub	s2,a5,a6
    af50:	03079663          	bne	a5,a6,af7c <__udivdi3+0x420>
    af54:	00100793          	li	a5,1
    af58:	e8b6e2e3          	bltu	a3,a1,addc <__udivdi3+0x280>
    af5c:	00ca37b3          	sltu	a5,s4,a2
    af60:	0017c793          	xori	a5,a5,1
    af64:	e79ff06f          	j	addc <__udivdi3+0x280>
    af68:	010007b7          	lui	a5,0x1000
    af6c:	01000713          	li	a4,16
    af70:	fcf6e0e3          	bltu	a3,a5,af30 <__udivdi3+0x3d4>
    af74:	01800713          	li	a4,24
    af78:	fb9ff06f          	j	af30 <__udivdi3+0x3d4>
    af7c:	012696b3          	sll	a3,a3,s2
    af80:	01065b33          	srl	s6,a2,a6
    af84:	00db6b33          	or	s6,s6,a3
    af88:	0105d4b3          	srl	s1,a1,a6
    af8c:	010b5c13          	srli	s8,s6,0x10
    af90:	010a5833          	srl	a6,s4,a6
    af94:	012595b3          	sll	a1,a1,s2
    af98:	00b869b3          	or	s3,a6,a1
    af9c:	00048513          	mv	a0,s1
    afa0:	000c0593          	mv	a1,s8
    afa4:	010b1b93          	slli	s7,s6,0x10
    afa8:	01261433          	sll	s0,a2,s2
    afac:	010bdb93          	srli	s7,s7,0x10
    afb0:	9bdf50ef          	jal	ra,96c <__hidden___udivsi3>
    afb4:	00050593          	mv	a1,a0
    afb8:	00050c93          	mv	s9,a0
    afbc:	000b8513          	mv	a0,s7
    afc0:	981f50ef          	jal	ra,940 <__mulsi3>
    afc4:	00050a93          	mv	s5,a0
    afc8:	000c0593          	mv	a1,s8
    afcc:	00048513          	mv	a0,s1
    afd0:	9e5f50ef          	jal	ra,9b4 <__umodsi3>
    afd4:	01051513          	slli	a0,a0,0x10
    afd8:	0109d693          	srli	a3,s3,0x10
    afdc:	00a6e6b3          	or	a3,a3,a0
    afe0:	000c8493          	mv	s1,s9
    afe4:	0156fe63          	bgeu	a3,s5,b000 <__udivdi3+0x4a4>
    afe8:	00db06b3          	add	a3,s6,a3
    afec:	fffc8493          	addi	s1,s9,-1
    aff0:	0166e863          	bltu	a3,s6,b000 <__udivdi3+0x4a4>
    aff4:	0156f663          	bgeu	a3,s5,b000 <__udivdi3+0x4a4>
    aff8:	ffec8493          	addi	s1,s9,-2
    affc:	016686b3          	add	a3,a3,s6
    b000:	41568ab3          	sub	s5,a3,s5
    b004:	000c0593          	mv	a1,s8
    b008:	000a8513          	mv	a0,s5
    b00c:	961f50ef          	jal	ra,96c <__hidden___udivsi3>
    b010:	00050593          	mv	a1,a0
    b014:	00050c93          	mv	s9,a0
    b018:	000b8513          	mv	a0,s7
    b01c:	925f50ef          	jal	ra,940 <__mulsi3>
    b020:	00050b93          	mv	s7,a0
    b024:	000c0593          	mv	a1,s8
    b028:	000a8513          	mv	a0,s5
    b02c:	989f50ef          	jal	ra,9b4 <__umodsi3>
    b030:	01099713          	slli	a4,s3,0x10
    b034:	01051513          	slli	a0,a0,0x10
    b038:	01075713          	srli	a4,a4,0x10
    b03c:	00a76733          	or	a4,a4,a0
    b040:	000c8693          	mv	a3,s9
    b044:	01777e63          	bgeu	a4,s7,b060 <__udivdi3+0x504>
    b048:	00eb0733          	add	a4,s6,a4
    b04c:	fffc8693          	addi	a3,s9,-1
    b050:	01676863          	bltu	a4,s6,b060 <__udivdi3+0x504>
    b054:	01777663          	bgeu	a4,s7,b060 <__udivdi3+0x504>
    b058:	ffec8693          	addi	a3,s9,-2
    b05c:	01670733          	add	a4,a4,s6
    b060:	01049793          	slli	a5,s1,0x10
    b064:	00010e37          	lui	t3,0x10
    b068:	00d7e7b3          	or	a5,a5,a3
    b06c:	fffe0313          	addi	t1,t3,-1 # ffff <__crt0_copy_data_src_begin+0x27f>
    b070:	0067f8b3          	and	a7,a5,t1
    b074:	00647333          	and	t1,s0,t1
    b078:	41770733          	sub	a4,a4,s7
    b07c:	0107de93          	srli	t4,a5,0x10
    b080:	01045413          	srli	s0,s0,0x10
    b084:	00088513          	mv	a0,a7
    b088:	00030593          	mv	a1,t1
    b08c:	8b5f50ef          	jal	ra,940 <__mulsi3>
    b090:	00050813          	mv	a6,a0
    b094:	00040593          	mv	a1,s0
    b098:	00088513          	mv	a0,a7
    b09c:	8a5f50ef          	jal	ra,940 <__mulsi3>
    b0a0:	00050893          	mv	a7,a0
    b0a4:	00030593          	mv	a1,t1
    b0a8:	000e8513          	mv	a0,t4
    b0ac:	895f50ef          	jal	ra,940 <__mulsi3>
    b0b0:	00050313          	mv	t1,a0
    b0b4:	00040593          	mv	a1,s0
    b0b8:	000e8513          	mv	a0,t4
    b0bc:	885f50ef          	jal	ra,940 <__mulsi3>
    b0c0:	01085693          	srli	a3,a6,0x10
    b0c4:	006888b3          	add	a7,a7,t1
    b0c8:	011686b3          	add	a3,a3,a7
    b0cc:	00050613          	mv	a2,a0
    b0d0:	0066f463          	bgeu	a3,t1,b0d8 <__udivdi3+0x57c>
    b0d4:	01c50633          	add	a2,a0,t3
    b0d8:	0106d593          	srli	a1,a3,0x10
    b0dc:	00c58633          	add	a2,a1,a2
    b0e0:	02c76663          	bltu	a4,a2,b10c <__udivdi3+0x5b0>
    b0e4:	bcc71ae3          	bne	a4,a2,acb8 <__udivdi3+0x15c>
    b0e8:	00010637          	lui	a2,0x10
    b0ec:	fff60613          	addi	a2,a2,-1 # ffff <__crt0_copy_data_src_begin+0x27f>
    b0f0:	00c6f6b3          	and	a3,a3,a2
    b0f4:	01069693          	slli	a3,a3,0x10
    b0f8:	00c87833          	and	a6,a6,a2
    b0fc:	012a1733          	sll	a4,s4,s2
    b100:	010686b3          	add	a3,a3,a6
    b104:	00000913          	li	s2,0
    b108:	ccd77ae3          	bgeu	a4,a3,addc <__udivdi3+0x280>
    b10c:	fff78793          	addi	a5,a5,-1 # ffffff <__crt0_copy_data_src_begin+0xff027f>
    b110:	ba9ff06f          	j	acb8 <__udivdi3+0x15c>
    b114:	00000913          	li	s2,0
    b118:	00000793          	li	a5,0
    b11c:	cc1ff06f          	j	addc <__udivdi3+0x280>

0000b120 <__umoddi3>:
    b120:	fd010113          	addi	sp,sp,-48
    b124:	02812423          	sw	s0,40(sp)
    b128:	02912223          	sw	s1,36(sp)
    b12c:	02112623          	sw	ra,44(sp)
    b130:	03212023          	sw	s2,32(sp)
    b134:	01312e23          	sw	s3,28(sp)
    b138:	01412c23          	sw	s4,24(sp)
    b13c:	01512a23          	sw	s5,20(sp)
    b140:	01612823          	sw	s6,16(sp)
    b144:	01712623          	sw	s7,12(sp)
    b148:	01812423          	sw	s8,8(sp)
    b14c:	01912223          	sw	s9,4(sp)
    b150:	01a12023          	sw	s10,0(sp)
    b154:	00050413          	mv	s0,a0
    b158:	00058493          	mv	s1,a1
    b15c:	24069c63          	bnez	a3,b3b4 <__umoddi3+0x294>
    b160:	000107b7          	lui	a5,0x10
    b164:	00060993          	mv	s3,a2
    b168:	c8078793          	addi	a5,a5,-896 # fc80 <__clz_tab>
    b16c:	12c5fe63          	bgeu	a1,a2,b2a8 <__umoddi3+0x188>
    b170:	00010737          	lui	a4,0x10
    b174:	12e67063          	bgeu	a2,a4,b294 <__umoddi3+0x174>
    b178:	10063713          	sltiu	a4,a2,256
    b17c:	00174713          	xori	a4,a4,1
    b180:	00371713          	slli	a4,a4,0x3
    b184:	00e656b3          	srl	a3,a2,a4
    b188:	00d787b3          	add	a5,a5,a3
    b18c:	0007c783          	lbu	a5,0(a5)
    b190:	00e787b3          	add	a5,a5,a4
    b194:	02000713          	li	a4,32
    b198:	40f70933          	sub	s2,a4,a5
    b19c:	00f70c63          	beq	a4,a5,b1b4 <__umoddi3+0x94>
    b1a0:	012594b3          	sll	s1,a1,s2
    b1a4:	00f557b3          	srl	a5,a0,a5
    b1a8:	012619b3          	sll	s3,a2,s2
    b1ac:	0097e4b3          	or	s1,a5,s1
    b1b0:	01251433          	sll	s0,a0,s2
    b1b4:	0109da93          	srli	s5,s3,0x10
    b1b8:	000a8593          	mv	a1,s5
    b1bc:	01099b13          	slli	s6,s3,0x10
    b1c0:	00048513          	mv	a0,s1
    b1c4:	fa8f50ef          	jal	ra,96c <__hidden___udivsi3>
    b1c8:	010b5b13          	srli	s6,s6,0x10
    b1cc:	000b0593          	mv	a1,s6
    b1d0:	f70f50ef          	jal	ra,940 <__mulsi3>
    b1d4:	00050a13          	mv	s4,a0
    b1d8:	000a8593          	mv	a1,s5
    b1dc:	00048513          	mv	a0,s1
    b1e0:	fd4f50ef          	jal	ra,9b4 <__umodsi3>
    b1e4:	01051513          	slli	a0,a0,0x10
    b1e8:	01045793          	srli	a5,s0,0x10
    b1ec:	00a7e7b3          	or	a5,a5,a0
    b1f0:	0147fa63          	bgeu	a5,s4,b204 <__umoddi3+0xe4>
    b1f4:	00f987b3          	add	a5,s3,a5
    b1f8:	0137e663          	bltu	a5,s3,b204 <__umoddi3+0xe4>
    b1fc:	0147f463          	bgeu	a5,s4,b204 <__umoddi3+0xe4>
    b200:	013787b3          	add	a5,a5,s3
    b204:	414784b3          	sub	s1,a5,s4
    b208:	000a8593          	mv	a1,s5
    b20c:	00048513          	mv	a0,s1
    b210:	f5cf50ef          	jal	ra,96c <__hidden___udivsi3>
    b214:	000b0593          	mv	a1,s6
    b218:	f28f50ef          	jal	ra,940 <__mulsi3>
    b21c:	00050a13          	mv	s4,a0
    b220:	000a8593          	mv	a1,s5
    b224:	00048513          	mv	a0,s1
    b228:	f8cf50ef          	jal	ra,9b4 <__umodsi3>
    b22c:	01041413          	slli	s0,s0,0x10
    b230:	01051513          	slli	a0,a0,0x10
    b234:	01045413          	srli	s0,s0,0x10
    b238:	00a46433          	or	s0,s0,a0
    b23c:	01447a63          	bgeu	s0,s4,b250 <__umoddi3+0x130>
    b240:	00898433          	add	s0,s3,s0
    b244:	01346663          	bltu	s0,s3,b250 <__umoddi3+0x130>
    b248:	01447463          	bgeu	s0,s4,b250 <__umoddi3+0x130>
    b24c:	01340433          	add	s0,s0,s3
    b250:	41440433          	sub	s0,s0,s4
    b254:	01245533          	srl	a0,s0,s2
    b258:	00000593          	li	a1,0
    b25c:	02c12083          	lw	ra,44(sp)
    b260:	02812403          	lw	s0,40(sp)
    b264:	02412483          	lw	s1,36(sp)
    b268:	02012903          	lw	s2,32(sp)
    b26c:	01c12983          	lw	s3,28(sp)
    b270:	01812a03          	lw	s4,24(sp)
    b274:	01412a83          	lw	s5,20(sp)
    b278:	01012b03          	lw	s6,16(sp)
    b27c:	00c12b83          	lw	s7,12(sp)
    b280:	00812c03          	lw	s8,8(sp)
    b284:	00412c83          	lw	s9,4(sp)
    b288:	00012d03          	lw	s10,0(sp)
    b28c:	03010113          	addi	sp,sp,48
    b290:	00008067          	ret
    b294:	010006b7          	lui	a3,0x1000
    b298:	01000713          	li	a4,16
    b29c:	eed664e3          	bltu	a2,a3,b184 <__umoddi3+0x64>
    b2a0:	01800713          	li	a4,24
    b2a4:	ee1ff06f          	j	b184 <__umoddi3+0x64>
    b2a8:	00000713          	li	a4,0
    b2ac:	00060c63          	beqz	a2,b2c4 <__umoddi3+0x1a4>
    b2b0:	00010737          	lui	a4,0x10
    b2b4:	0ee67663          	bgeu	a2,a4,b3a0 <__umoddi3+0x280>
    b2b8:	10063713          	sltiu	a4,a2,256
    b2bc:	00174713          	xori	a4,a4,1
    b2c0:	00371713          	slli	a4,a4,0x3
    b2c4:	00e656b3          	srl	a3,a2,a4
    b2c8:	00d787b3          	add	a5,a5,a3
    b2cc:	0007c783          	lbu	a5,0(a5)
    b2d0:	40c584b3          	sub	s1,a1,a2
    b2d4:	00e787b3          	add	a5,a5,a4
    b2d8:	02000713          	li	a4,32
    b2dc:	40f70933          	sub	s2,a4,a5
    b2e0:	ecf70ae3          	beq	a4,a5,b1b4 <__umoddi3+0x94>
    b2e4:	012619b3          	sll	s3,a2,s2
    b2e8:	00f5dbb3          	srl	s7,a1,a5
    b2ec:	0109db13          	srli	s6,s3,0x10
    b2f0:	00f557b3          	srl	a5,a0,a5
    b2f4:	012595b3          	sll	a1,a1,s2
    b2f8:	00b7ea33          	or	s4,a5,a1
    b2fc:	01251433          	sll	s0,a0,s2
    b300:	000b0593          	mv	a1,s6
    b304:	01099a93          	slli	s5,s3,0x10
    b308:	000b8513          	mv	a0,s7
    b30c:	e60f50ef          	jal	ra,96c <__hidden___udivsi3>
    b310:	010ada93          	srli	s5,s5,0x10
    b314:	000a8593          	mv	a1,s5
    b318:	e28f50ef          	jal	ra,940 <__mulsi3>
    b31c:	00050493          	mv	s1,a0
    b320:	000b0593          	mv	a1,s6
    b324:	000b8513          	mv	a0,s7
    b328:	e8cf50ef          	jal	ra,9b4 <__umodsi3>
    b32c:	01051513          	slli	a0,a0,0x10
    b330:	010a5713          	srli	a4,s4,0x10
    b334:	00a76733          	or	a4,a4,a0
    b338:	00977a63          	bgeu	a4,s1,b34c <__umoddi3+0x22c>
    b33c:	00e98733          	add	a4,s3,a4
    b340:	01376663          	bltu	a4,s3,b34c <__umoddi3+0x22c>
    b344:	00977463          	bgeu	a4,s1,b34c <__umoddi3+0x22c>
    b348:	01370733          	add	a4,a4,s3
    b34c:	409704b3          	sub	s1,a4,s1
    b350:	000b0593          	mv	a1,s6
    b354:	00048513          	mv	a0,s1
    b358:	e14f50ef          	jal	ra,96c <__hidden___udivsi3>
    b35c:	000a8593          	mv	a1,s5
    b360:	de0f50ef          	jal	ra,940 <__mulsi3>
    b364:	00050a93          	mv	s5,a0
    b368:	000b0593          	mv	a1,s6
    b36c:	00048513          	mv	a0,s1
    b370:	e44f50ef          	jal	ra,9b4 <__umodsi3>
    b374:	010a1793          	slli	a5,s4,0x10
    b378:	01051513          	slli	a0,a0,0x10
    b37c:	0107d793          	srli	a5,a5,0x10
    b380:	00a7e7b3          	or	a5,a5,a0
    b384:	0157fa63          	bgeu	a5,s5,b398 <__umoddi3+0x278>
    b388:	00f987b3          	add	a5,s3,a5
    b38c:	0137e663          	bltu	a5,s3,b398 <__umoddi3+0x278>
    b390:	0157f463          	bgeu	a5,s5,b398 <__umoddi3+0x278>
    b394:	013787b3          	add	a5,a5,s3
    b398:	415784b3          	sub	s1,a5,s5
    b39c:	e19ff06f          	j	b1b4 <__umoddi3+0x94>
    b3a0:	010006b7          	lui	a3,0x1000
    b3a4:	01000713          	li	a4,16
    b3a8:	f0d66ee3          	bltu	a2,a3,b2c4 <__umoddi3+0x1a4>
    b3ac:	01800713          	li	a4,24
    b3b0:	f15ff06f          	j	b2c4 <__umoddi3+0x1a4>
    b3b4:	ead5e4e3          	bltu	a1,a3,b25c <__umoddi3+0x13c>
    b3b8:	000107b7          	lui	a5,0x10
    b3bc:	04f6fe63          	bgeu	a3,a5,b418 <__umoddi3+0x2f8>
    b3c0:	1006b793          	sltiu	a5,a3,256
    b3c4:	0017c793          	xori	a5,a5,1
    b3c8:	00379793          	slli	a5,a5,0x3
    b3cc:	00010737          	lui	a4,0x10
    b3d0:	00f6d833          	srl	a6,a3,a5
    b3d4:	c8070713          	addi	a4,a4,-896 # fc80 <__clz_tab>
    b3d8:	01070733          	add	a4,a4,a6
    b3dc:	00074a83          	lbu	s5,0(a4)
    b3e0:	00fa8ab3          	add	s5,s5,a5
    b3e4:	02000793          	li	a5,32
    b3e8:	41578a33          	sub	s4,a5,s5
    b3ec:	05579063          	bne	a5,s5,b42c <__umoddi3+0x30c>
    b3f0:	00b6e463          	bltu	a3,a1,b3f8 <__umoddi3+0x2d8>
    b3f4:	00c56c63          	bltu	a0,a2,b40c <__umoddi3+0x2ec>
    b3f8:	40c50933          	sub	s2,a0,a2
    b3fc:	40d586b3          	sub	a3,a1,a3
    b400:	012534b3          	sltu	s1,a0,s2
    b404:	00090413          	mv	s0,s2
    b408:	409684b3          	sub	s1,a3,s1
    b40c:	00040513          	mv	a0,s0
    b410:	00048593          	mv	a1,s1
    b414:	e49ff06f          	j	b25c <__umoddi3+0x13c>
    b418:	01000737          	lui	a4,0x1000
    b41c:	01000793          	li	a5,16
    b420:	fae6e6e3          	bltu	a3,a4,b3cc <__umoddi3+0x2ac>
    b424:	01800793          	li	a5,24
    b428:	fa5ff06f          	j	b3cc <__umoddi3+0x2ac>
    b42c:	014696b3          	sll	a3,a3,s4
    b430:	01565bb3          	srl	s7,a2,s5
    b434:	00dbebb3          	or	s7,s7,a3
    b438:	0155d9b3          	srl	s3,a1,s5
    b43c:	01555433          	srl	s0,a0,s5
    b440:	014595b3          	sll	a1,a1,s4
    b444:	010bd493          	srli	s1,s7,0x10
    b448:	00b46433          	or	s0,s0,a1
    b44c:	01451b33          	sll	s6,a0,s4
    b450:	00048593          	mv	a1,s1
    b454:	00098513          	mv	a0,s3
    b458:	010b9c13          	slli	s8,s7,0x10
    b45c:	01461933          	sll	s2,a2,s4
    b460:	010c5c13          	srli	s8,s8,0x10
    b464:	d08f50ef          	jal	ra,96c <__hidden___udivsi3>
    b468:	00050593          	mv	a1,a0
    b46c:	00050d13          	mv	s10,a0
    b470:	000c0513          	mv	a0,s8
    b474:	cccf50ef          	jal	ra,940 <__mulsi3>
    b478:	00050c93          	mv	s9,a0
    b47c:	00048593          	mv	a1,s1
    b480:	00098513          	mv	a0,s3
    b484:	d30f50ef          	jal	ra,9b4 <__umodsi3>
    b488:	01051513          	slli	a0,a0,0x10
    b48c:	01045793          	srli	a5,s0,0x10
    b490:	00a7e7b3          	or	a5,a5,a0
    b494:	000d0993          	mv	s3,s10
    b498:	0197fe63          	bgeu	a5,s9,b4b4 <__umoddi3+0x394>
    b49c:	00fb87b3          	add	a5,s7,a5
    b4a0:	fffd0993          	addi	s3,s10,-1
    b4a4:	0177e863          	bltu	a5,s7,b4b4 <__umoddi3+0x394>
    b4a8:	0197f663          	bgeu	a5,s9,b4b4 <__umoddi3+0x394>
    b4ac:	ffed0993          	addi	s3,s10,-2
    b4b0:	017787b3          	add	a5,a5,s7
    b4b4:	41978cb3          	sub	s9,a5,s9
    b4b8:	00048593          	mv	a1,s1
    b4bc:	000c8513          	mv	a0,s9
    b4c0:	cacf50ef          	jal	ra,96c <__hidden___udivsi3>
    b4c4:	00050593          	mv	a1,a0
    b4c8:	00050d13          	mv	s10,a0
    b4cc:	000c0513          	mv	a0,s8
    b4d0:	c70f50ef          	jal	ra,940 <__mulsi3>
    b4d4:	00048593          	mv	a1,s1
    b4d8:	00050c13          	mv	s8,a0
    b4dc:	000c8513          	mv	a0,s9
    b4e0:	cd4f50ef          	jal	ra,9b4 <__umodsi3>
    b4e4:	01041593          	slli	a1,s0,0x10
    b4e8:	01051513          	slli	a0,a0,0x10
    b4ec:	0105d593          	srli	a1,a1,0x10
    b4f0:	00a5e5b3          	or	a1,a1,a0
    b4f4:	000d0793          	mv	a5,s10
    b4f8:	0185fe63          	bgeu	a1,s8,b514 <__umoddi3+0x3f4>
    b4fc:	00bb85b3          	add	a1,s7,a1
    b500:	fffd0793          	addi	a5,s10,-1
    b504:	0175e863          	bltu	a1,s7,b514 <__umoddi3+0x3f4>
    b508:	0185f663          	bgeu	a1,s8,b514 <__umoddi3+0x3f4>
    b50c:	ffed0793          	addi	a5,s10,-2
    b510:	017585b3          	add	a1,a1,s7
    b514:	00010e37          	lui	t3,0x10
    b518:	01099993          	slli	s3,s3,0x10
    b51c:	00f9e9b3          	or	s3,s3,a5
    b520:	fffe0793          	addi	a5,t3,-1 # ffff <__crt0_copy_data_src_begin+0x27f>
    b524:	00f9f733          	and	a4,s3,a5
    b528:	00f977b3          	and	a5,s2,a5
    b52c:	418584b3          	sub	s1,a1,s8
    b530:	0109d993          	srli	s3,s3,0x10
    b534:	01095313          	srli	t1,s2,0x10
    b538:	00070513          	mv	a0,a4
    b53c:	00078593          	mv	a1,a5
    b540:	c00f50ef          	jal	ra,940 <__mulsi3>
    b544:	00050813          	mv	a6,a0
    b548:	00030593          	mv	a1,t1
    b54c:	00070513          	mv	a0,a4
    b550:	bf0f50ef          	jal	ra,940 <__mulsi3>
    b554:	00050713          	mv	a4,a0
    b558:	00078593          	mv	a1,a5
    b55c:	00098513          	mv	a0,s3
    b560:	be0f50ef          	jal	ra,940 <__mulsi3>
    b564:	00050893          	mv	a7,a0
    b568:	00030593          	mv	a1,t1
    b56c:	00098513          	mv	a0,s3
    b570:	bd0f50ef          	jal	ra,940 <__mulsi3>
    b574:	01085793          	srli	a5,a6,0x10
    b578:	01170733          	add	a4,a4,a7
    b57c:	00e787b3          	add	a5,a5,a4
    b580:	00050693          	mv	a3,a0
    b584:	0117f463          	bgeu	a5,a7,b58c <__umoddi3+0x46c>
    b588:	01c506b3          	add	a3,a0,t3
    b58c:	0107d713          	srli	a4,a5,0x10
    b590:	00d70733          	add	a4,a4,a3
    b594:	000106b7          	lui	a3,0x10
    b598:	fff68693          	addi	a3,a3,-1 # ffff <__crt0_copy_data_src_begin+0x27f>
    b59c:	00d7f7b3          	and	a5,a5,a3
    b5a0:	01079793          	slli	a5,a5,0x10
    b5a4:	00d87833          	and	a6,a6,a3
    b5a8:	010787b3          	add	a5,a5,a6
    b5ac:	00e4e663          	bltu	s1,a4,b5b8 <__umoddi3+0x498>
    b5b0:	00e49e63          	bne	s1,a4,b5cc <__umoddi3+0x4ac>
    b5b4:	00fb7c63          	bgeu	s6,a5,b5cc <__umoddi3+0x4ac>
    b5b8:	41278933          	sub	s2,a5,s2
    b5bc:	0127b6b3          	sltu	a3,a5,s2
    b5c0:	017686b3          	add	a3,a3,s7
    b5c4:	00090793          	mv	a5,s2
    b5c8:	40d70733          	sub	a4,a4,a3
    b5cc:	40fb07b3          	sub	a5,s6,a5
    b5d0:	00fb3b33          	sltu	s6,s6,a5
    b5d4:	40e485b3          	sub	a1,s1,a4
    b5d8:	416585b3          	sub	a1,a1,s6
    b5dc:	01559ab3          	sll	s5,a1,s5
    b5e0:	0147d7b3          	srl	a5,a5,s4
    b5e4:	00fae533          	or	a0,s5,a5
    b5e8:	0145d5b3          	srl	a1,a1,s4
    b5ec:	c71ff06f          	j	b25c <__umoddi3+0x13c>

0000b5f0 <__muldf3>:
    b5f0:	fd010113          	addi	sp,sp,-48
    b5f4:	01512a23          	sw	s5,20(sp)
    b5f8:	0145da93          	srli	s5,a1,0x14
    b5fc:	02812423          	sw	s0,40(sp)
    b600:	02912223          	sw	s1,36(sp)
    b604:	03212023          	sw	s2,32(sp)
    b608:	01312e23          	sw	s3,28(sp)
    b60c:	01612823          	sw	s6,16(sp)
    b610:	00c59493          	slli	s1,a1,0xc
    b614:	02112623          	sw	ra,44(sp)
    b618:	01412c23          	sw	s4,24(sp)
    b61c:	01712623          	sw	s7,12(sp)
    b620:	7ffafa93          	andi	s5,s5,2047
    b624:	00050413          	mv	s0,a0
    b628:	00060b13          	mv	s6,a2
    b62c:	00068913          	mv	s2,a3
    b630:	00c4d493          	srli	s1,s1,0xc
    b634:	01f5d993          	srli	s3,a1,0x1f
    b638:	3c0a8063          	beqz	s5,b9f8 <__muldf3+0x408>
    b63c:	7ff00793          	li	a5,2047
    b640:	42fa8263          	beq	s5,a5,ba64 <__muldf3+0x474>
    b644:	00349493          	slli	s1,s1,0x3
    b648:	01d55793          	srli	a5,a0,0x1d
    b64c:	0097e7b3          	or	a5,a5,s1
    b650:	008004b7          	lui	s1,0x800
    b654:	0097e4b3          	or	s1,a5,s1
    b658:	00351a13          	slli	s4,a0,0x3
    b65c:	c01a8a93          	addi	s5,s5,-1023
    b660:	00000b93          	li	s7,0
    b664:	01495713          	srli	a4,s2,0x14
    b668:	00c91413          	slli	s0,s2,0xc
    b66c:	7ff77713          	andi	a4,a4,2047
    b670:	00c45413          	srli	s0,s0,0xc
    b674:	01f95913          	srli	s2,s2,0x1f
    b678:	42070263          	beqz	a4,ba9c <__muldf3+0x4ac>
    b67c:	7ff00793          	li	a5,2047
    b680:	48f70663          	beq	a4,a5,bb0c <__muldf3+0x51c>
    b684:	00341413          	slli	s0,s0,0x3
    b688:	01db5793          	srli	a5,s6,0x1d
    b68c:	0087e7b3          	or	a5,a5,s0
    b690:	00800437          	lui	s0,0x800
    b694:	0087e433          	or	s0,a5,s0
    b698:	c0170693          	addi	a3,a4,-1023 # fffc01 <__crt0_copy_data_src_begin+0xfefe81>
    b69c:	003b1793          	slli	a5,s6,0x3
    b6a0:	00000613          	li	a2,0
    b6a4:	002b9713          	slli	a4,s7,0x2
    b6a8:	00da8ab3          	add	s5,s5,a3
    b6ac:	00c76733          	or	a4,a4,a2
    b6b0:	00a00693          	li	a3,10
    b6b4:	0129c833          	xor	a6,s3,s2
    b6b8:	001a8893          	addi	a7,s5,1
    b6bc:	4ce6c863          	blt	a3,a4,bb8c <__muldf3+0x59c>
    b6c0:	00200693          	li	a3,2
    b6c4:	48e6c063          	blt	a3,a4,bb44 <__muldf3+0x554>
    b6c8:	fff70713          	addi	a4,a4,-1
    b6cc:	00100693          	li	a3,1
    b6d0:	48e6fc63          	bgeu	a3,a4,bb68 <__muldf3+0x578>
    b6d4:	00010937          	lui	s2,0x10
    b6d8:	fff90e13          	addi	t3,s2,-1 # ffff <__crt0_copy_data_src_begin+0x27f>
    b6dc:	010a5293          	srli	t0,s4,0x10
    b6e0:	01c7ffb3          	and	t6,a5,t3
    b6e4:	01ca7a33          	and	s4,s4,t3
    b6e8:	0107df13          	srli	t5,a5,0x10
    b6ec:	000a0513          	mv	a0,s4
    b6f0:	000f8593          	mv	a1,t6
    b6f4:	a4cf50ef          	jal	ra,940 <__mulsi3>
    b6f8:	00050793          	mv	a5,a0
    b6fc:	000f0593          	mv	a1,t5
    b700:	000a0513          	mv	a0,s4
    b704:	a3cf50ef          	jal	ra,940 <__mulsi3>
    b708:	00050e93          	mv	t4,a0
    b70c:	000f8593          	mv	a1,t6
    b710:	00028513          	mv	a0,t0
    b714:	a2cf50ef          	jal	ra,940 <__mulsi3>
    b718:	00050393          	mv	t2,a0
    b71c:	000f0593          	mv	a1,t5
    b720:	00028513          	mv	a0,t0
    b724:	a1cf50ef          	jal	ra,940 <__mulsi3>
    b728:	0107d313          	srli	t1,a5,0x10
    b72c:	007e8eb3          	add	t4,t4,t2
    b730:	01d30333          	add	t1,t1,t4
    b734:	00050713          	mv	a4,a0
    b738:	00737463          	bgeu	t1,t2,b740 <__muldf3+0x150>
    b73c:	01250733          	add	a4,a0,s2
    b740:	01035993          	srli	s3,t1,0x10
    b744:	01c37333          	and	t1,t1,t3
    b748:	01c7f7b3          	and	a5,a5,t3
    b74c:	01031313          	slli	t1,t1,0x10
    b750:	01c47e33          	and	t3,s0,t3
    b754:	00f30333          	add	t1,t1,a5
    b758:	01045913          	srli	s2,s0,0x10
    b75c:	000a0513          	mv	a0,s4
    b760:	000e0593          	mv	a1,t3
    b764:	9dcf50ef          	jal	ra,940 <__mulsi3>
    b768:	00050393          	mv	t2,a0
    b76c:	00090593          	mv	a1,s2
    b770:	000a0513          	mv	a0,s4
    b774:	9ccf50ef          	jal	ra,940 <__mulsi3>
    b778:	00050e93          	mv	t4,a0
    b77c:	000e0593          	mv	a1,t3
    b780:	00028513          	mv	a0,t0
    b784:	9bcf50ef          	jal	ra,940 <__mulsi3>
    b788:	00050413          	mv	s0,a0
    b78c:	00090593          	mv	a1,s2
    b790:	00028513          	mv	a0,t0
    b794:	9acf50ef          	jal	ra,940 <__mulsi3>
    b798:	0103d693          	srli	a3,t2,0x10
    b79c:	008e8eb3          	add	t4,t4,s0
    b7a0:	01d686b3          	add	a3,a3,t4
    b7a4:	00050793          	mv	a5,a0
    b7a8:	0086f663          	bgeu	a3,s0,b7b4 <__muldf3+0x1c4>
    b7ac:	00010637          	lui	a2,0x10
    b7b0:	00c507b3          	add	a5,a0,a2
    b7b4:	00010a37          	lui	s4,0x10
    b7b8:	fffa0e93          	addi	t4,s4,-1 # ffff <__crt0_copy_data_src_begin+0x27f>
    b7bc:	0106d293          	srli	t0,a3,0x10
    b7c0:	00f282b3          	add	t0,t0,a5
    b7c4:	01d6f7b3          	and	a5,a3,t4
    b7c8:	01d3f3b3          	and	t2,t2,t4
    b7cc:	01079793          	slli	a5,a5,0x10
    b7d0:	007787b3          	add	a5,a5,t2
    b7d4:	01d4feb3          	and	t4,s1,t4
    b7d8:	00f98433          	add	s0,s3,a5
    b7dc:	000e8513          	mv	a0,t4
    b7e0:	0104d993          	srli	s3,s1,0x10
    b7e4:	000f8593          	mv	a1,t6
    b7e8:	958f50ef          	jal	ra,940 <__mulsi3>
    b7ec:	00050493          	mv	s1,a0
    b7f0:	000f0593          	mv	a1,t5
    b7f4:	000e8513          	mv	a0,t4
    b7f8:	948f50ef          	jal	ra,940 <__mulsi3>
    b7fc:	00050393          	mv	t2,a0
    b800:	000f8593          	mv	a1,t6
    b804:	00098513          	mv	a0,s3
    b808:	938f50ef          	jal	ra,940 <__mulsi3>
    b80c:	00050f93          	mv	t6,a0
    b810:	000f0593          	mv	a1,t5
    b814:	00098513          	mv	a0,s3
    b818:	928f50ef          	jal	ra,940 <__mulsi3>
    b81c:	0104d693          	srli	a3,s1,0x10
    b820:	01f383b3          	add	t2,t2,t6
    b824:	007686b3          	add	a3,a3,t2
    b828:	00050613          	mv	a2,a0
    b82c:	01f6f463          	bgeu	a3,t6,b834 <__muldf3+0x244>
    b830:	01450633          	add	a2,a0,s4
    b834:	00010a37          	lui	s4,0x10
    b838:	fffa0393          	addi	t2,s4,-1 # ffff <__crt0_copy_data_src_begin+0x27f>
    b83c:	0106df93          	srli	t6,a3,0x10
    b840:	0076f6b3          	and	a3,a3,t2
    b844:	01069693          	slli	a3,a3,0x10
    b848:	0074f4b3          	and	s1,s1,t2
    b84c:	00cf8fb3          	add	t6,t6,a2
    b850:	00968f33          	add	t5,a3,s1
    b854:	000e8513          	mv	a0,t4
    b858:	000e0593          	mv	a1,t3
    b85c:	8e4f50ef          	jal	ra,940 <__mulsi3>
    b860:	00050493          	mv	s1,a0
    b864:	00090593          	mv	a1,s2
    b868:	000e8513          	mv	a0,t4
    b86c:	8d4f50ef          	jal	ra,940 <__mulsi3>
    b870:	00050e93          	mv	t4,a0
    b874:	000e0593          	mv	a1,t3
    b878:	00098513          	mv	a0,s3
    b87c:	8c4f50ef          	jal	ra,940 <__mulsi3>
    b880:	00050e13          	mv	t3,a0
    b884:	00090593          	mv	a1,s2
    b888:	00098513          	mv	a0,s3
    b88c:	8b4f50ef          	jal	ra,940 <__mulsi3>
    b890:	0104d613          	srli	a2,s1,0x10
    b894:	01ce8eb3          	add	t4,t4,t3
    b898:	01d60633          	add	a2,a2,t4
    b89c:	00050593          	mv	a1,a0
    b8a0:	01c67463          	bgeu	a2,t3,b8a8 <__muldf3+0x2b8>
    b8a4:	014505b3          	add	a1,a0,s4
    b8a8:	007676b3          	and	a3,a2,t2
    b8ac:	01069693          	slli	a3,a3,0x10
    b8b0:	0074f4b3          	and	s1,s1,t2
    b8b4:	00870733          	add	a4,a4,s0
    b8b8:	009686b3          	add	a3,a3,s1
    b8bc:	005682b3          	add	t0,a3,t0
    b8c0:	00f737b3          	sltu	a5,a4,a5
    b8c4:	00f287b3          	add	a5,t0,a5
    b8c8:	00d2b6b3          	sltu	a3,t0,a3
    b8cc:	0057b2b3          	sltu	t0,a5,t0
    b8d0:	01065613          	srli	a2,a2,0x10
    b8d4:	0056e6b3          	or	a3,a3,t0
    b8d8:	00c686b3          	add	a3,a3,a2
    b8dc:	01e70633          	add	a2,a4,t5
    b8e0:	01f78fb3          	add	t6,a5,t6
    b8e4:	00e63733          	sltu	a4,a2,a4
    b8e8:	00ef8733          	add	a4,t6,a4
    b8ec:	00ffb433          	sltu	s0,t6,a5
    b8f0:	01f73fb3          	sltu	t6,a4,t6
    b8f4:	01f46433          	or	s0,s0,t6
    b8f8:	00d40433          	add	s0,s0,a3
    b8fc:	00b40433          	add	s0,s0,a1
    b900:	01775793          	srli	a5,a4,0x17
    b904:	00941413          	slli	s0,s0,0x9
    b908:	00f46433          	or	s0,s0,a5
    b90c:	00961793          	slli	a5,a2,0x9
    b910:	0067e7b3          	or	a5,a5,t1
    b914:	00f037b3          	snez	a5,a5
    b918:	01765613          	srli	a2,a2,0x17
    b91c:	00971713          	slli	a4,a4,0x9
    b920:	00c7e7b3          	or	a5,a5,a2
    b924:	00e7e7b3          	or	a5,a5,a4
    b928:	01000737          	lui	a4,0x1000
    b92c:	00e47733          	and	a4,s0,a4
    b930:	28070063          	beqz	a4,bbb0 <__muldf3+0x5c0>
    b934:	0017d713          	srli	a4,a5,0x1
    b938:	0017f793          	andi	a5,a5,1
    b93c:	00f76733          	or	a4,a4,a5
    b940:	01f41793          	slli	a5,s0,0x1f
    b944:	00f767b3          	or	a5,a4,a5
    b948:	00145413          	srli	s0,s0,0x1
    b94c:	3ff88693          	addi	a3,a7,1023
    b950:	26d05463          	blez	a3,bbb8 <__muldf3+0x5c8>
    b954:	0077f713          	andi	a4,a5,7
    b958:	02070063          	beqz	a4,b978 <__muldf3+0x388>
    b95c:	00f7f713          	andi	a4,a5,15
    b960:	00400613          	li	a2,4
    b964:	00c70a63          	beq	a4,a2,b978 <__muldf3+0x388>
    b968:	00478713          	addi	a4,a5,4 # 10004 <__crt0_copy_data_src_begin+0x284>
    b96c:	00f73633          	sltu	a2,a4,a5
    b970:	00c40433          	add	s0,s0,a2
    b974:	00070793          	mv	a5,a4
    b978:	01000737          	lui	a4,0x1000
    b97c:	00e47733          	and	a4,s0,a4
    b980:	00070a63          	beqz	a4,b994 <__muldf3+0x3a4>
    b984:	ff000737          	lui	a4,0xff000
    b988:	fff70713          	addi	a4,a4,-1 # feffffff <__ctr0_io_space_begin+0xff0001ff>
    b98c:	00e47433          	and	s0,s0,a4
    b990:	40088693          	addi	a3,a7,1024
    b994:	7fe00713          	li	a4,2046
    b998:	2ed74a63          	blt	a4,a3,bc8c <__muldf3+0x69c>
    b99c:	01d41713          	slli	a4,s0,0x1d
    b9a0:	0037d793          	srli	a5,a5,0x3
    b9a4:	00f76733          	or	a4,a4,a5
    b9a8:	00345413          	srli	s0,s0,0x3
    b9ac:	00c41413          	slli	s0,s0,0xc
    b9b0:	00c45413          	srli	s0,s0,0xc
    b9b4:	01469693          	slli	a3,a3,0x14
    b9b8:	02c12083          	lw	ra,44(sp)
    b9bc:	0086e6b3          	or	a3,a3,s0
    b9c0:	02812403          	lw	s0,40(sp)
    b9c4:	01f81813          	slli	a6,a6,0x1f
    b9c8:	0106e7b3          	or	a5,a3,a6
    b9cc:	02412483          	lw	s1,36(sp)
    b9d0:	02012903          	lw	s2,32(sp)
    b9d4:	01c12983          	lw	s3,28(sp)
    b9d8:	01812a03          	lw	s4,24(sp)
    b9dc:	01412a83          	lw	s5,20(sp)
    b9e0:	01012b03          	lw	s6,16(sp)
    b9e4:	00c12b83          	lw	s7,12(sp)
    b9e8:	00070513          	mv	a0,a4
    b9ec:	00078593          	mv	a1,a5
    b9f0:	03010113          	addi	sp,sp,48
    b9f4:	00008067          	ret
    b9f8:	00a4ea33          	or	s4,s1,a0
    b9fc:	080a0063          	beqz	s4,ba7c <__muldf3+0x48c>
    ba00:	04048063          	beqz	s1,ba40 <__muldf3+0x450>
    ba04:	00048513          	mv	a0,s1
    ba08:	704030ef          	jal	ra,f10c <__clzsi2>
    ba0c:	ff550713          	addi	a4,a0,-11
    ba10:	01d00793          	li	a5,29
    ba14:	ff850693          	addi	a3,a0,-8
    ba18:	40e787b3          	sub	a5,a5,a4
    ba1c:	00d494b3          	sll	s1,s1,a3
    ba20:	00f457b3          	srl	a5,s0,a5
    ba24:	0097e7b3          	or	a5,a5,s1
    ba28:	00d414b3          	sll	s1,s0,a3
    ba2c:	c0d00a93          	li	s5,-1011
    ba30:	00048a13          	mv	s4,s1
    ba34:	40aa8ab3          	sub	s5,s5,a0
    ba38:	00078493          	mv	s1,a5
    ba3c:	c25ff06f          	j	b660 <__muldf3+0x70>
    ba40:	6cc030ef          	jal	ra,f10c <__clzsi2>
    ba44:	00050793          	mv	a5,a0
    ba48:	01578713          	addi	a4,a5,21
    ba4c:	01c00693          	li	a3,28
    ba50:	02050513          	addi	a0,a0,32
    ba54:	fae6dee3          	bge	a3,a4,ba10 <__muldf3+0x420>
    ba58:	ff878793          	addi	a5,a5,-8
    ba5c:	00f417b3          	sll	a5,s0,a5
    ba60:	fcdff06f          	j	ba2c <__muldf3+0x43c>
    ba64:	00a4ea33          	or	s4,s1,a0
    ba68:	020a0263          	beqz	s4,ba8c <__muldf3+0x49c>
    ba6c:	00050a13          	mv	s4,a0
    ba70:	7ff00a93          	li	s5,2047
    ba74:	00300b93          	li	s7,3
    ba78:	bedff06f          	j	b664 <__muldf3+0x74>
    ba7c:	00000493          	li	s1,0
    ba80:	00000a93          	li	s5,0
    ba84:	00100b93          	li	s7,1
    ba88:	bddff06f          	j	b664 <__muldf3+0x74>
    ba8c:	00000493          	li	s1,0
    ba90:	7ff00a93          	li	s5,2047
    ba94:	00200b93          	li	s7,2
    ba98:	bcdff06f          	j	b664 <__muldf3+0x74>
    ba9c:	016467b3          	or	a5,s0,s6
    baa0:	08078263          	beqz	a5,bb24 <__muldf3+0x534>
    baa4:	04040063          	beqz	s0,bae4 <__muldf3+0x4f4>
    baa8:	00040513          	mv	a0,s0
    baac:	660030ef          	jal	ra,f10c <__clzsi2>
    bab0:	ff550693          	addi	a3,a0,-11
    bab4:	01d00713          	li	a4,29
    bab8:	ff850793          	addi	a5,a0,-8
    babc:	40d70733          	sub	a4,a4,a3
    bac0:	00f41433          	sll	s0,s0,a5
    bac4:	00eb5733          	srl	a4,s6,a4
    bac8:	00876733          	or	a4,a4,s0
    bacc:	00fb1433          	sll	s0,s6,a5
    bad0:	c0d00693          	li	a3,-1011
    bad4:	00040793          	mv	a5,s0
    bad8:	40a686b3          	sub	a3,a3,a0
    badc:	00070413          	mv	s0,a4
    bae0:	bc1ff06f          	j	b6a0 <__muldf3+0xb0>
    bae4:	000b0513          	mv	a0,s6
    bae8:	624030ef          	jal	ra,f10c <__clzsi2>
    baec:	00050793          	mv	a5,a0
    baf0:	01578693          	addi	a3,a5,21
    baf4:	01c00713          	li	a4,28
    baf8:	02050513          	addi	a0,a0,32
    bafc:	fad75ce3          	bge	a4,a3,bab4 <__muldf3+0x4c4>
    bb00:	ff878793          	addi	a5,a5,-8
    bb04:	00fb1733          	sll	a4,s6,a5
    bb08:	fc9ff06f          	j	bad0 <__muldf3+0x4e0>
    bb0c:	016467b3          	or	a5,s0,s6
    bb10:	02078263          	beqz	a5,bb34 <__muldf3+0x544>
    bb14:	000b0793          	mv	a5,s6
    bb18:	7ff00693          	li	a3,2047
    bb1c:	00300613          	li	a2,3
    bb20:	b85ff06f          	j	b6a4 <__muldf3+0xb4>
    bb24:	00000413          	li	s0,0
    bb28:	00000693          	li	a3,0
    bb2c:	00100613          	li	a2,1
    bb30:	b75ff06f          	j	b6a4 <__muldf3+0xb4>
    bb34:	00000413          	li	s0,0
    bb38:	7ff00693          	li	a3,2047
    bb3c:	00200613          	li	a2,2
    bb40:	b65ff06f          	j	b6a4 <__muldf3+0xb4>
    bb44:	00100693          	li	a3,1
    bb48:	00e696b3          	sll	a3,a3,a4
    bb4c:	5306f713          	andi	a4,a3,1328
    bb50:	04071863          	bnez	a4,bba0 <__muldf3+0x5b0>
    bb54:	2406f593          	andi	a1,a3,576
    bb58:	10059c63          	bnez	a1,bc70 <__muldf3+0x680>
    bb5c:	0886f693          	andi	a3,a3,136
    bb60:	b6068ae3          	beqz	a3,b6d4 <__muldf3+0xe4>
    bb64:	00090813          	mv	a6,s2
    bb68:	00200713          	li	a4,2
    bb6c:	12e60063          	beq	a2,a4,bc8c <__muldf3+0x69c>
    bb70:	00300713          	li	a4,3
    bb74:	10e60663          	beq	a2,a4,bc80 <__muldf3+0x690>
    bb78:	00100713          	li	a4,1
    bb7c:	dce618e3          	bne	a2,a4,b94c <__muldf3+0x35c>
    bb80:	00000413          	li	s0,0
    bb84:	00000713          	li	a4,0
    bb88:	0ac0006f          	j	bc34 <__muldf3+0x644>
    bb8c:	00f00693          	li	a3,15
    bb90:	0ed70863          	beq	a4,a3,bc80 <__muldf3+0x690>
    bb94:	00b00693          	li	a3,11
    bb98:	00098813          	mv	a6,s3
    bb9c:	fcd704e3          	beq	a4,a3,bb64 <__muldf3+0x574>
    bba0:	00048413          	mv	s0,s1
    bba4:	000a0793          	mv	a5,s4
    bba8:	000b8613          	mv	a2,s7
    bbac:	fbdff06f          	j	bb68 <__muldf3+0x578>
    bbb0:	000a8893          	mv	a7,s5
    bbb4:	d99ff06f          	j	b94c <__muldf3+0x35c>
    bbb8:	00100613          	li	a2,1
    bbbc:	00068c63          	beqz	a3,bbd4 <__muldf3+0x5e4>
    bbc0:	40d60633          	sub	a2,a2,a3
    bbc4:	03800713          	li	a4,56
    bbc8:	fac74ce3          	blt	a4,a2,bb80 <__muldf3+0x590>
    bbcc:	01f00713          	li	a4,31
    bbd0:	06c74663          	blt	a4,a2,bc3c <__muldf3+0x64c>
    bbd4:	41e88893          	addi	a7,a7,1054
    bbd8:	00c7d733          	srl	a4,a5,a2
    bbdc:	011797b3          	sll	a5,a5,a7
    bbe0:	00f037b3          	snez	a5,a5
    bbe4:	011418b3          	sll	a7,s0,a7
    bbe8:	0117e7b3          	or	a5,a5,a7
    bbec:	00e7e7b3          	or	a5,a5,a4
    bbf0:	00c45433          	srl	s0,s0,a2
    bbf4:	0077f713          	andi	a4,a5,7
    bbf8:	02070063          	beqz	a4,bc18 <__muldf3+0x628>
    bbfc:	00f7f713          	andi	a4,a5,15
    bc00:	00400693          	li	a3,4
    bc04:	00d70a63          	beq	a4,a3,bc18 <__muldf3+0x628>
    bc08:	00478713          	addi	a4,a5,4
    bc0c:	00f736b3          	sltu	a3,a4,a5
    bc10:	00d40433          	add	s0,s0,a3
    bc14:	00070793          	mv	a5,a4
    bc18:	00800737          	lui	a4,0x800
    bc1c:	00e47733          	and	a4,s0,a4
    bc20:	06071e63          	bnez	a4,bc9c <__muldf3+0x6ac>
    bc24:	01d41713          	slli	a4,s0,0x1d
    bc28:	0037d793          	srli	a5,a5,0x3
    bc2c:	00f76733          	or	a4,a4,a5
    bc30:	00345413          	srli	s0,s0,0x3
    bc34:	00000693          	li	a3,0
    bc38:	d75ff06f          	j	b9ac <__muldf3+0x3bc>
    bc3c:	fe100713          	li	a4,-31
    bc40:	40d70733          	sub	a4,a4,a3
    bc44:	02000593          	li	a1,32
    bc48:	00e45733          	srl	a4,s0,a4
    bc4c:	00000693          	li	a3,0
    bc50:	00b60663          	beq	a2,a1,bc5c <__muldf3+0x66c>
    bc54:	43e88893          	addi	a7,a7,1086
    bc58:	011416b3          	sll	a3,s0,a7
    bc5c:	00f6e6b3          	or	a3,a3,a5
    bc60:	00d036b3          	snez	a3,a3
    bc64:	00d767b3          	or	a5,a4,a3
    bc68:	00000413          	li	s0,0
    bc6c:	f89ff06f          	j	bbf4 <__muldf3+0x604>
    bc70:	00080437          	lui	s0,0x80
    bc74:	7ff00693          	li	a3,2047
    bc78:	00000813          	li	a6,0
    bc7c:	d31ff06f          	j	b9ac <__muldf3+0x3bc>
    bc80:	00080437          	lui	s0,0x80
    bc84:	00000713          	li	a4,0
    bc88:	fedff06f          	j	bc74 <__muldf3+0x684>
    bc8c:	00000413          	li	s0,0
    bc90:	00000713          	li	a4,0
    bc94:	7ff00693          	li	a3,2047
    bc98:	d15ff06f          	j	b9ac <__muldf3+0x3bc>
    bc9c:	00000413          	li	s0,0
    bca0:	00000713          	li	a4,0
    bca4:	00100693          	li	a3,1
    bca8:	d05ff06f          	j	b9ac <__muldf3+0x3bc>

0000bcac <__eqtf2>:
    bcac:	00c52703          	lw	a4,12(a0)
    bcb0:	00c5a603          	lw	a2,12(a1)
    bcb4:	0005a283          	lw	t0,0(a1)
    bcb8:	0045af83          	lw	t6,4(a1)
    bcbc:	0085af03          	lw	t5,8(a1)
    bcc0:	000085b7          	lui	a1,0x8
    bcc4:	01075813          	srli	a6,a4,0x10
    bcc8:	fff58593          	addi	a1,a1,-1 # 7fff <_vfiprintf_r+0x17f>
    bccc:	01071893          	slli	a7,a4,0x10
    bcd0:	01061e93          	slli	t4,a2,0x10
    bcd4:	01065693          	srli	a3,a2,0x10
    bcd8:	00b87833          	and	a6,a6,a1
    bcdc:	00052783          	lw	a5,0(a0)
    bce0:	00452e03          	lw	t3,4(a0)
    bce4:	00852303          	lw	t1,8(a0)
    bce8:	ff010113          	addi	sp,sp,-16
    bcec:	0108d893          	srli	a7,a7,0x10
    bcf0:	01f75713          	srli	a4,a4,0x1f
    bcf4:	010ede93          	srli	t4,t4,0x10
    bcf8:	00b6f6b3          	and	a3,a3,a1
    bcfc:	01f65613          	srli	a2,a2,0x1f
    bd00:	00100513          	li	a0,1
    bd04:	00b80863          	beq	a6,a1,bd14 <__eqtf2+0x68>
    bd08:	02b69e63          	bne	a3,a1,bd44 <__eqtf2+0x98>
    bd0c:	01010113          	addi	sp,sp,16
    bd10:	00008067          	ret
    bd14:	ff069ce3          	bne	a3,a6,bd0c <__eqtf2+0x60>
    bd18:	01c7e7b3          	or	a5,a5,t3
    bd1c:	0067e7b3          	or	a5,a5,t1
    bd20:	0117e7b3          	or	a5,a5,a7
    bd24:	0057e7b3          	or	a5,a5,t0
    bd28:	01f7e7b3          	or	a5,a5,t6
    bd2c:	01e7e7b3          	or	a5,a5,t5
    bd30:	01d7e7b3          	or	a5,a5,t4
    bd34:	fc079ce3          	bnez	a5,bd0c <__eqtf2+0x60>
    bd38:	40c70733          	sub	a4,a4,a2
    bd3c:	00e03533          	snez	a0,a4
    bd40:	fcdff06f          	j	bd0c <__eqtf2+0x60>
    bd44:	00100513          	li	a0,1
    bd48:	fd0692e3          	bne	a3,a6,bd0c <__eqtf2+0x60>
    bd4c:	fc5790e3          	bne	a5,t0,bd0c <__eqtf2+0x60>
    bd50:	fbfe1ee3          	bne	t3,t6,bd0c <__eqtf2+0x60>
    bd54:	fbe31ce3          	bne	t1,t5,bd0c <__eqtf2+0x60>
    bd58:	fbd89ae3          	bne	a7,t4,bd0c <__eqtf2+0x60>
    bd5c:	00c70e63          	beq	a4,a2,bd78 <__eqtf2+0xcc>
    bd60:	fa0696e3          	bnez	a3,bd0c <__eqtf2+0x60>
    bd64:	01c7e533          	or	a0,a5,t3
    bd68:	00656533          	or	a0,a0,t1
    bd6c:	01156533          	or	a0,a0,a7
    bd70:	00a03533          	snez	a0,a0
    bd74:	f99ff06f          	j	bd0c <__eqtf2+0x60>
    bd78:	00000513          	li	a0,0
    bd7c:	f91ff06f          	j	bd0c <__eqtf2+0x60>

0000bd80 <__getf2>:
    bd80:	00052883          	lw	a7,0(a0)
    bd84:	00452303          	lw	t1,4(a0)
    bd88:	00852e03          	lw	t3,8(a0)
    bd8c:	00c52503          	lw	a0,12(a0)
    bd90:	00c5a803          	lw	a6,12(a1)
    bd94:	00008737          	lui	a4,0x8
    bd98:	01055693          	srli	a3,a0,0x10
    bd9c:	fff70713          	addi	a4,a4,-1 # 7fff <_vfiprintf_r+0x17f>
    bda0:	01051613          	slli	a2,a0,0x10
    bda4:	01081f13          	slli	t5,a6,0x10
    bda8:	0005a783          	lw	a5,0(a1)
    bdac:	0045af83          	lw	t6,4(a1)
    bdb0:	0085ae83          	lw	t4,8(a1)
    bdb4:	00e6f6b3          	and	a3,a3,a4
    bdb8:	01f55593          	srli	a1,a0,0x1f
    bdbc:	01085513          	srli	a0,a6,0x10
    bdc0:	ff010113          	addi	sp,sp,-16
    bdc4:	01065613          	srli	a2,a2,0x10
    bdc8:	010f5f13          	srli	t5,t5,0x10
    bdcc:	00e57533          	and	a0,a0,a4
    bdd0:	01f85813          	srli	a6,a6,0x1f
    bdd4:	04e69663          	bne	a3,a4,be20 <__getf2+0xa0>
    bdd8:	011368b3          	or	a7,t1,a7
    bddc:	01c8e8b3          	or	a7,a7,t3
    bde0:	00c8e8b3          	or	a7,a7,a2
    bde4:	0e089c63          	bnez	a7,bedc <__getf2+0x15c>
    bde8:	00d50a63          	beq	a0,a3,bdfc <__getf2+0x7c>
    bdec:	00100513          	li	a0,1
    bdf0:	02058463          	beqz	a1,be18 <__getf2+0x98>
    bdf4:	fff00513          	li	a0,-1
    bdf8:	0200006f          	j	be18 <__getf2+0x98>
    bdfc:	01f7e7b3          	or	a5,a5,t6
    be00:	01d7e7b3          	or	a5,a5,t4
    be04:	01e7e7b3          	or	a5,a5,t5
    be08:	ffe00513          	li	a0,-2
    be0c:	00079663          	bnez	a5,be18 <__getf2+0x98>
    be10:	00000513          	li	a0,0
    be14:	fcb81ce3          	bne	a6,a1,bdec <__getf2+0x6c>
    be18:	01010113          	addi	sp,sp,16
    be1c:	00008067          	ret
    be20:	02e51663          	bne	a0,a4,be4c <__getf2+0xcc>
    be24:	01f7e733          	or	a4,a5,t6
    be28:	01d76733          	or	a4,a4,t4
    be2c:	01e76733          	or	a4,a4,t5
    be30:	0a071663          	bnez	a4,bedc <__getf2+0x15c>
    be34:	02068863          	beqz	a3,be64 <__getf2+0xe4>
    be38:	fab81ae3          	bne	a6,a1,bdec <__getf2+0x6c>
    be3c:	fff00513          	li	a0,-1
    be40:	fc058ce3          	beqz	a1,be18 <__getf2+0x98>
    be44:	00058513          	mv	a0,a1
    be48:	fd1ff06f          	j	be18 <__getf2+0x98>
    be4c:	02068c63          	beqz	a3,be84 <__getf2+0x104>
    be50:	f8050ee3          	beqz	a0,bdec <__getf2+0x6c>
    be54:	f8b81ce3          	bne	a6,a1,bdec <__getf2+0x6c>
    be58:	f8d54ae3          	blt	a0,a3,bdec <__getf2+0x6c>
    be5c:	04a6d863          	bge	a3,a0,beac <__getf2+0x12c>
    be60:	fddff06f          	j	be3c <__getf2+0xbc>
    be64:	01136733          	or	a4,t1,a7
    be68:	01c76733          	or	a4,a4,t3
    be6c:	00c76733          	or	a4,a4,a2
    be70:	fe0712e3          	bnez	a4,be54 <__getf2+0xd4>
    be74:	fff00513          	li	a0,-1
    be78:	fa0800e3          	beqz	a6,be18 <__getf2+0x98>
    be7c:	00080513          	mv	a0,a6
    be80:	f99ff06f          	j	be18 <__getf2+0x98>
    be84:	01136733          	or	a4,t1,a7
    be88:	01c76733          	or	a4,a4,t3
    be8c:	00c76733          	or	a4,a4,a2
    be90:	fe0510e3          	bnez	a0,be70 <__getf2+0xf0>
    be94:	01f7e6b3          	or	a3,a5,t6
    be98:	01d6e6b3          	or	a3,a3,t4
    be9c:	01e6e6b3          	or	a3,a3,t5
    bea0:	02068a63          	beqz	a3,bed4 <__getf2+0x154>
    bea4:	fc0708e3          	beqz	a4,be74 <__getf2+0xf4>
    bea8:	f4b812e3          	bne	a6,a1,bdec <__getf2+0x6c>
    beac:	f4cf60e3          	bltu	t5,a2,bdec <__getf2+0x6c>
    beb0:	f9e616e3          	bne	a2,t5,be3c <__getf2+0xbc>
    beb4:	f3ceece3          	bltu	t4,t3,bdec <__getf2+0x6c>
    beb8:	f9de12e3          	bne	t3,t4,be3c <__getf2+0xbc>
    bebc:	f26fe8e3          	bltu	t6,t1,bdec <__getf2+0x6c>
    bec0:	f7f31ee3          	bne	t1,t6,be3c <__getf2+0xbc>
    bec4:	f317e4e3          	bltu	a5,a7,bdec <__getf2+0x6c>
    bec8:	00000513          	li	a0,0
    becc:	f6f8e8e3          	bltu	a7,a5,be3c <__getf2+0xbc>
    bed0:	f49ff06f          	j	be18 <__getf2+0x98>
    bed4:	f40702e3          	beqz	a4,be18 <__getf2+0x98>
    bed8:	f15ff06f          	j	bdec <__getf2+0x6c>
    bedc:	ffe00513          	li	a0,-2
    bee0:	f39ff06f          	j	be18 <__getf2+0x98>

0000bee4 <__letf2>:
    bee4:	00052883          	lw	a7,0(a0)
    bee8:	00452303          	lw	t1,4(a0)
    beec:	00852e03          	lw	t3,8(a0)
    bef0:	00c52503          	lw	a0,12(a0)
    bef4:	00c5a803          	lw	a6,12(a1)
    bef8:	00008737          	lui	a4,0x8
    befc:	01055693          	srli	a3,a0,0x10
    bf00:	fff70713          	addi	a4,a4,-1 # 7fff <_vfiprintf_r+0x17f>
    bf04:	01051613          	slli	a2,a0,0x10
    bf08:	01081f13          	slli	t5,a6,0x10
    bf0c:	0005a783          	lw	a5,0(a1)
    bf10:	0045af83          	lw	t6,4(a1)
    bf14:	0085ae83          	lw	t4,8(a1)
    bf18:	00e6f6b3          	and	a3,a3,a4
    bf1c:	01f55593          	srli	a1,a0,0x1f
    bf20:	01085513          	srli	a0,a6,0x10
    bf24:	ff010113          	addi	sp,sp,-16
    bf28:	01065613          	srli	a2,a2,0x10
    bf2c:	010f5f13          	srli	t5,t5,0x10
    bf30:	00e57533          	and	a0,a0,a4
    bf34:	01f85813          	srli	a6,a6,0x1f
    bf38:	04e69663          	bne	a3,a4,bf84 <__letf2+0xa0>
    bf3c:	011368b3          	or	a7,t1,a7
    bf40:	01c8e8b3          	or	a7,a7,t3
    bf44:	00c8e8b3          	or	a7,a7,a2
    bf48:	0e089c63          	bnez	a7,c040 <__letf2+0x15c>
    bf4c:	00d50a63          	beq	a0,a3,bf60 <__letf2+0x7c>
    bf50:	00100513          	li	a0,1
    bf54:	02058463          	beqz	a1,bf7c <__letf2+0x98>
    bf58:	fff00513          	li	a0,-1
    bf5c:	0200006f          	j	bf7c <__letf2+0x98>
    bf60:	01f7e7b3          	or	a5,a5,t6
    bf64:	01d7e7b3          	or	a5,a5,t4
    bf68:	01e7e7b3          	or	a5,a5,t5
    bf6c:	00200513          	li	a0,2
    bf70:	00079663          	bnez	a5,bf7c <__letf2+0x98>
    bf74:	00000513          	li	a0,0
    bf78:	fcb81ce3          	bne	a6,a1,bf50 <__letf2+0x6c>
    bf7c:	01010113          	addi	sp,sp,16
    bf80:	00008067          	ret
    bf84:	02e51663          	bne	a0,a4,bfb0 <__letf2+0xcc>
    bf88:	01f7e733          	or	a4,a5,t6
    bf8c:	01d76733          	or	a4,a4,t4
    bf90:	01e76733          	or	a4,a4,t5
    bf94:	0a071663          	bnez	a4,c040 <__letf2+0x15c>
    bf98:	02068863          	beqz	a3,bfc8 <__letf2+0xe4>
    bf9c:	fab81ae3          	bne	a6,a1,bf50 <__letf2+0x6c>
    bfa0:	fff00513          	li	a0,-1
    bfa4:	fc058ce3          	beqz	a1,bf7c <__letf2+0x98>
    bfa8:	00058513          	mv	a0,a1
    bfac:	fd1ff06f          	j	bf7c <__letf2+0x98>
    bfb0:	02068c63          	beqz	a3,bfe8 <__letf2+0x104>
    bfb4:	f8050ee3          	beqz	a0,bf50 <__letf2+0x6c>
    bfb8:	f8b81ce3          	bne	a6,a1,bf50 <__letf2+0x6c>
    bfbc:	f8d54ae3          	blt	a0,a3,bf50 <__letf2+0x6c>
    bfc0:	04a6d863          	bge	a3,a0,c010 <__letf2+0x12c>
    bfc4:	fddff06f          	j	bfa0 <__letf2+0xbc>
    bfc8:	01136733          	or	a4,t1,a7
    bfcc:	01c76733          	or	a4,a4,t3
    bfd0:	00c76733          	or	a4,a4,a2
    bfd4:	fe0712e3          	bnez	a4,bfb8 <__letf2+0xd4>
    bfd8:	fff00513          	li	a0,-1
    bfdc:	fa0800e3          	beqz	a6,bf7c <__letf2+0x98>
    bfe0:	00080513          	mv	a0,a6
    bfe4:	f99ff06f          	j	bf7c <__letf2+0x98>
    bfe8:	01136733          	or	a4,t1,a7
    bfec:	01c76733          	or	a4,a4,t3
    bff0:	00c76733          	or	a4,a4,a2
    bff4:	fe0510e3          	bnez	a0,bfd4 <__letf2+0xf0>
    bff8:	01f7e6b3          	or	a3,a5,t6
    bffc:	01d6e6b3          	or	a3,a3,t4
    c000:	01e6e6b3          	or	a3,a3,t5
    c004:	02068a63          	beqz	a3,c038 <__letf2+0x154>
    c008:	fc0708e3          	beqz	a4,bfd8 <__letf2+0xf4>
    c00c:	f4b812e3          	bne	a6,a1,bf50 <__letf2+0x6c>
    c010:	f4cf60e3          	bltu	t5,a2,bf50 <__letf2+0x6c>
    c014:	f9e616e3          	bne	a2,t5,bfa0 <__letf2+0xbc>
    c018:	f3ceece3          	bltu	t4,t3,bf50 <__letf2+0x6c>
    c01c:	f9de12e3          	bne	t3,t4,bfa0 <__letf2+0xbc>
    c020:	f26fe8e3          	bltu	t6,t1,bf50 <__letf2+0x6c>
    c024:	f7f31ee3          	bne	t1,t6,bfa0 <__letf2+0xbc>
    c028:	f317e4e3          	bltu	a5,a7,bf50 <__letf2+0x6c>
    c02c:	00000513          	li	a0,0
    c030:	f6f8e8e3          	bltu	a7,a5,bfa0 <__letf2+0xbc>
    c034:	f49ff06f          	j	bf7c <__letf2+0x98>
    c038:	f40702e3          	beqz	a4,bf7c <__letf2+0x98>
    c03c:	f15ff06f          	j	bf50 <__letf2+0x6c>
    c040:	00200513          	li	a0,2
    c044:	f39ff06f          	j	bf7c <__letf2+0x98>

0000c048 <__multf3>:
    c048:	f6010113          	addi	sp,sp,-160
    c04c:	09312623          	sw	s3,140(sp)
    c050:	00c5a983          	lw	s3,12(a1)
    c054:	0005a783          	lw	a5,0(a1)
    c058:	0085a683          	lw	a3,8(a1)
    c05c:	08812c23          	sw	s0,152(sp)
    c060:	00050413          	mv	s0,a0
    c064:	0045a503          	lw	a0,4(a1)
    c068:	01099713          	slli	a4,s3,0x10
    c06c:	09212823          	sw	s2,144(sp)
    c070:	09412423          	sw	s4,136(sp)
    c074:	00062903          	lw	s2,0(a2) # 10000 <__crt0_copy_data_src_begin+0x280>
    c078:	00c62a03          	lw	s4,12(a2)
    c07c:	09512223          	sw	s5,132(sp)
    c080:	09612023          	sw	s6,128(sp)
    c084:	00862a83          	lw	s5,8(a2)
    c088:	00462b03          	lw	s6,4(a2)
    c08c:	00008637          	lui	a2,0x8
    c090:	08912a23          	sw	s1,148(sp)
    c094:	01075713          	srli	a4,a4,0x10
    c098:	0109d493          	srli	s1,s3,0x10
    c09c:	fff60613          	addi	a2,a2,-1 # 7fff <_vfiprintf_r+0x17f>
    c0a0:	05312623          	sw	s3,76(sp)
    c0a4:	08112e23          	sw	ra,156(sp)
    c0a8:	07712e23          	sw	s7,124(sp)
    c0ac:	07812c23          	sw	s8,120(sp)
    c0b0:	07912a23          	sw	s9,116(sp)
    c0b4:	07a12823          	sw	s10,112(sp)
    c0b8:	07b12623          	sw	s11,108(sp)
    c0bc:	04f12023          	sw	a5,64(sp)
    c0c0:	04a12223          	sw	a0,68(sp)
    c0c4:	04d12423          	sw	a3,72(sp)
    c0c8:	00f12823          	sw	a5,16(sp)
    c0cc:	00a12a23          	sw	a0,20(sp)
    c0d0:	00d12c23          	sw	a3,24(sp)
    c0d4:	00e12e23          	sw	a4,28(sp)
    c0d8:	00c4f4b3          	and	s1,s1,a2
    c0dc:	01f9d993          	srli	s3,s3,0x1f
    c0e0:	58048ce3          	beqz	s1,ce78 <__multf3+0xe30>
    c0e4:	6cc48ee3          	beq	s1,a2,cfc0 <__multf3+0xf78>
    c0e8:	000107b7          	lui	a5,0x10
    c0ec:	00f76733          	or	a4,a4,a5
    c0f0:	00e12e23          	sw	a4,28(sp)
    c0f4:	01010613          	addi	a2,sp,16
    c0f8:	01c10793          	addi	a5,sp,28
    c0fc:	0007a703          	lw	a4,0(a5) # 10000 <__crt0_copy_data_src_begin+0x280>
    c100:	ffc7a683          	lw	a3,-4(a5)
    c104:	ffc78793          	addi	a5,a5,-4
    c108:	00371713          	slli	a4,a4,0x3
    c10c:	01d6d693          	srli	a3,a3,0x1d
    c110:	00d76733          	or	a4,a4,a3
    c114:	00e7a223          	sw	a4,4(a5)
    c118:	fef612e3          	bne	a2,a5,c0fc <__multf3+0xb4>
    c11c:	01012783          	lw	a5,16(sp)
    c120:	00379793          	slli	a5,a5,0x3
    c124:	00f12823          	sw	a5,16(sp)
    c128:	ffffc7b7          	lui	a5,0xffffc
    c12c:	00178793          	addi	a5,a5,1 # ffffc001 <__ctr0_io_space_begin+0xffffc201>
    c130:	00f484b3          	add	s1,s1,a5
    c134:	00000b93          	li	s7,0
    c138:	010a1513          	slli	a0,s4,0x10
    c13c:	000087b7          	lui	a5,0x8
    c140:	010a5813          	srli	a6,s4,0x10
    c144:	01055513          	srli	a0,a0,0x10
    c148:	fff78793          	addi	a5,a5,-1 # 7fff <_vfiprintf_r+0x17f>
    c14c:	05412623          	sw	s4,76(sp)
    c150:	05212023          	sw	s2,64(sp)
    c154:	05612223          	sw	s6,68(sp)
    c158:	05512423          	sw	s5,72(sp)
    c15c:	03212023          	sw	s2,32(sp)
    c160:	03612223          	sw	s6,36(sp)
    c164:	03512423          	sw	s5,40(sp)
    c168:	02a12623          	sw	a0,44(sp)
    c16c:	00f87833          	and	a6,a6,a5
    c170:	01fa5a13          	srli	s4,s4,0x1f
    c174:	66080ae3          	beqz	a6,cfe8 <__multf3+0xfa0>
    c178:	00f81463          	bne	a6,a5,c180 <__multf3+0x138>
    c17c:	7b50006f          	j	d130 <__multf3+0x10e8>
    c180:	000107b7          	lui	a5,0x10
    c184:	00f56533          	or	a0,a0,a5
    c188:	02a12623          	sw	a0,44(sp)
    c18c:	02010613          	addi	a2,sp,32
    c190:	02c10793          	addi	a5,sp,44
    c194:	0007a703          	lw	a4,0(a5) # 10000 <__crt0_copy_data_src_begin+0x280>
    c198:	ffc7a683          	lw	a3,-4(a5)
    c19c:	ffc78793          	addi	a5,a5,-4
    c1a0:	00371713          	slli	a4,a4,0x3
    c1a4:	01d6d693          	srli	a3,a3,0x1d
    c1a8:	00d76733          	or	a4,a4,a3
    c1ac:	00e7a223          	sw	a4,4(a5)
    c1b0:	fef612e3          	bne	a2,a5,c194 <__multf3+0x14c>
    c1b4:	02012783          	lw	a5,32(sp)
    c1b8:	00379793          	slli	a5,a5,0x3
    c1bc:	02f12023          	sw	a5,32(sp)
    c1c0:	ffffc7b7          	lui	a5,0xffffc
    c1c4:	00178793          	addi	a5,a5,1 # ffffc001 <__ctr0_io_space_begin+0xffffc201>
    c1c8:	00f80833          	add	a6,a6,a5
    c1cc:	00000693          	li	a3,0
    c1d0:	002b9793          	slli	a5,s7,0x2
    c1d4:	00980833          	add	a6,a6,s1
    c1d8:	00d7e7b3          	or	a5,a5,a3
    c1dc:	00a00713          	li	a4,10
    c1e0:	0149c933          	xor	s2,s3,s4
    c1e4:	00180c93          	addi	s9,a6,1
    c1e8:	00f75463          	bge	a4,a5,c1f0 <__multf3+0x1a8>
    c1ec:	7b50006f          	j	d1a0 <__multf3+0x1158>
    c1f0:	00200713          	li	a4,2
    c1f4:	00f75463          	bge	a4,a5,c1fc <__multf3+0x1b4>
    c1f8:	7650006f          	j	d15c <__multf3+0x1114>
    c1fc:	fff78793          	addi	a5,a5,-1
    c200:	00100713          	li	a4,1
    c204:	00f76463          	bltu	a4,a5,c20c <__multf3+0x1c4>
    c208:	7fd0006f          	j	d204 <__multf3+0x11bc>
    c20c:	01012e03          	lw	t3,16(sp)
    c210:	02012303          	lw	t1,32(sp)
    c214:	00010fb7          	lui	t6,0x10
    c218:	ffff8793          	addi	a5,t6,-1 # ffff <__crt0_copy_data_src_begin+0x27f>
    c21c:	00fe78b3          	and	a7,t3,a5
    c220:	00f377b3          	and	a5,t1,a5
    c224:	010e5293          	srli	t0,t3,0x10
    c228:	01035713          	srli	a4,t1,0x10
    c22c:	00088513          	mv	a0,a7
    c230:	00078593          	mv	a1,a5
    c234:	f0cf40ef          	jal	ra,940 <__mulsi3>
    c238:	00050e93          	mv	t4,a0
    c23c:	00070593          	mv	a1,a4
    c240:	00088513          	mv	a0,a7
    c244:	efcf40ef          	jal	ra,940 <__mulsi3>
    c248:	00050893          	mv	a7,a0
    c24c:	00078593          	mv	a1,a5
    c250:	00028513          	mv	a0,t0
    c254:	eecf40ef          	jal	ra,940 <__mulsi3>
    c258:	00050f13          	mv	t5,a0
    c25c:	00070593          	mv	a1,a4
    c260:	00028513          	mv	a0,t0
    c264:	edcf40ef          	jal	ra,940 <__mulsi3>
    c268:	010ed713          	srli	a4,t4,0x10
    c26c:	01e888b3          	add	a7,a7,t5
    c270:	01170733          	add	a4,a4,a7
    c274:	00050793          	mv	a5,a0
    c278:	01e77463          	bgeu	a4,t5,c280 <__multf3+0x238>
    c27c:	01f507b3          	add	a5,a0,t6
    c280:	01075693          	srli	a3,a4,0x10
    c284:	00f687b3          	add	a5,a3,a5
    c288:	000102b7          	lui	t0,0x10
    c28c:	02412f03          	lw	t5,36(sp)
    c290:	04f12223          	sw	a5,68(sp)
    c294:	fff28793          	addi	a5,t0,-1 # ffff <__crt0_copy_data_src_begin+0x27f>
    c298:	00f77733          	and	a4,a4,a5
    c29c:	01071713          	slli	a4,a4,0x10
    c2a0:	00fefeb3          	and	t4,t4,a5
    c2a4:	01d70533          	add	a0,a4,t4
    c2a8:	00ff7fb3          	and	t6,t5,a5
    c2ac:	00fe7733          	and	a4,t3,a5
    c2b0:	04a12023          	sw	a0,64(sp)
    c2b4:	010e5893          	srli	a7,t3,0x10
    c2b8:	010f5393          	srli	t2,t5,0x10
    c2bc:	00070513          	mv	a0,a4
    c2c0:	000f8593          	mv	a1,t6
    c2c4:	e7cf40ef          	jal	ra,940 <__mulsi3>
    c2c8:	00050e93          	mv	t4,a0
    c2cc:	00038593          	mv	a1,t2
    c2d0:	00070513          	mv	a0,a4
    c2d4:	e6cf40ef          	jal	ra,940 <__mulsi3>
    c2d8:	00050713          	mv	a4,a0
    c2dc:	000f8593          	mv	a1,t6
    c2e0:	00088513          	mv	a0,a7
    c2e4:	e5cf40ef          	jal	ra,940 <__mulsi3>
    c2e8:	00050f93          	mv	t6,a0
    c2ec:	00038593          	mv	a1,t2
    c2f0:	00088513          	mv	a0,a7
    c2f4:	e4cf40ef          	jal	ra,940 <__mulsi3>
    c2f8:	010ed893          	srli	a7,t4,0x10
    c2fc:	01f70733          	add	a4,a4,t6
    c300:	00e888b3          	add	a7,a7,a4
    c304:	00050b13          	mv	s6,a0
    c308:	01f8f463          	bgeu	a7,t6,c310 <__multf3+0x2c8>
    c30c:	00550b33          	add	s6,a0,t0
    c310:	01412f83          	lw	t6,20(sp)
    c314:	0108d393          	srli	t2,a7,0x10
    c318:	00f8f8b3          	and	a7,a7,a5
    c31c:	00fefeb3          	and	t4,t4,a5
    c320:	00fff2b3          	and	t0,t6,a5
    c324:	01089893          	slli	a7,a7,0x10
    c328:	00f377b3          	and	a5,t1,a5
    c32c:	01d888b3          	add	a7,a7,t4
    c330:	010fd993          	srli	s3,t6,0x10
    c334:	01035713          	srli	a4,t1,0x10
    c338:	00028513          	mv	a0,t0
    c33c:	00078593          	mv	a1,a5
    c340:	e00f40ef          	jal	ra,940 <__mulsi3>
    c344:	00050e93          	mv	t4,a0
    c348:	00070593          	mv	a1,a4
    c34c:	00028513          	mv	a0,t0
    c350:	df0f40ef          	jal	ra,940 <__mulsi3>
    c354:	00050293          	mv	t0,a0
    c358:	00078593          	mv	a1,a5
    c35c:	00098513          	mv	a0,s3
    c360:	de0f40ef          	jal	ra,940 <__mulsi3>
    c364:	00050493          	mv	s1,a0
    c368:	00070593          	mv	a1,a4
    c36c:	00098513          	mv	a0,s3
    c370:	dd0f40ef          	jal	ra,940 <__mulsi3>
    c374:	010ed713          	srli	a4,t4,0x10
    c378:	009282b3          	add	t0,t0,s1
    c37c:	00570733          	add	a4,a4,t0
    c380:	00050793          	mv	a5,a0
    c384:	00977663          	bgeu	a4,s1,c390 <__multf3+0x348>
    c388:	000106b7          	lui	a3,0x10
    c38c:	00d507b3          	add	a5,a0,a3
    c390:	000102b7          	lui	t0,0x10
    c394:	fff28593          	addi	a1,t0,-1 # ffff <__crt0_copy_data_src_begin+0x27f>
    c398:	01075493          	srli	s1,a4,0x10
    c39c:	00b77733          	and	a4,a4,a1
    c3a0:	00befeb3          	and	t4,t4,a1
    c3a4:	00f484b3          	add	s1,s1,a5
    c3a8:	00bf7ab3          	and	s5,t5,a1
    c3ac:	00bff7b3          	and	a5,t6,a1
    c3b0:	01071713          	slli	a4,a4,0x10
    c3b4:	01d70733          	add	a4,a4,t4
    c3b8:	010fda13          	srli	s4,t6,0x10
    c3bc:	010f5993          	srli	s3,t5,0x10
    c3c0:	00078513          	mv	a0,a5
    c3c4:	000a8593          	mv	a1,s5
    c3c8:	d78f40ef          	jal	ra,940 <__mulsi3>
    c3cc:	00050e93          	mv	t4,a0
    c3d0:	00098593          	mv	a1,s3
    c3d4:	00078513          	mv	a0,a5
    c3d8:	d68f40ef          	jal	ra,940 <__mulsi3>
    c3dc:	00050793          	mv	a5,a0
    c3e0:	000a8593          	mv	a1,s5
    c3e4:	000a0513          	mv	a0,s4
    c3e8:	d58f40ef          	jal	ra,940 <__mulsi3>
    c3ec:	00050a93          	mv	s5,a0
    c3f0:	00098593          	mv	a1,s3
    c3f4:	000a0513          	mv	a0,s4
    c3f8:	d48f40ef          	jal	ra,940 <__mulsi3>
    c3fc:	015787b3          	add	a5,a5,s5
    c400:	010ed693          	srli	a3,t4,0x10
    c404:	00d787b3          	add	a5,a5,a3
    c408:	0157f463          	bgeu	a5,s5,c410 <__multf3+0x3c8>
    c40c:	00550533          	add	a0,a0,t0
    c410:	02812983          	lw	s3,40(sp)
    c414:	00010a37          	lui	s4,0x10
    c418:	fffa0593          	addi	a1,s4,-1 # ffff <__crt0_copy_data_src_begin+0x27f>
    c41c:	0107d293          	srli	t0,a5,0x10
    c420:	00b7f7b3          	and	a5,a5,a1
    c424:	00befeb3          	and	t4,t4,a1
    c428:	00be7bb3          	and	s7,t3,a1
    c42c:	00b9fab3          	and	s5,s3,a1
    c430:	01079793          	slli	a5,a5,0x10
    c434:	00a282b3          	add	t0,t0,a0
    c438:	01d787b3          	add	a5,a5,t4
    c43c:	010e5d13          	srli	s10,t3,0x10
    c440:	0109dc13          	srli	s8,s3,0x10
    c444:	000b8513          	mv	a0,s7
    c448:	000a8593          	mv	a1,s5
    c44c:	cf4f40ef          	jal	ra,940 <__mulsi3>
    c450:	00050e93          	mv	t4,a0
    c454:	000c0593          	mv	a1,s8
    c458:	000b8513          	mv	a0,s7
    c45c:	ce4f40ef          	jal	ra,940 <__mulsi3>
    c460:	00050b93          	mv	s7,a0
    c464:	000a8593          	mv	a1,s5
    c468:	000d0513          	mv	a0,s10
    c46c:	cd4f40ef          	jal	ra,940 <__mulsi3>
    c470:	00050a93          	mv	s5,a0
    c474:	000c0593          	mv	a1,s8
    c478:	000d0513          	mv	a0,s10
    c47c:	cc4f40ef          	jal	ra,940 <__mulsi3>
    c480:	010ed693          	srli	a3,t4,0x10
    c484:	015b8633          	add	a2,s7,s5
    c488:	00c686b3          	add	a3,a3,a2
    c48c:	0156f463          	bgeu	a3,s5,c494 <__multf3+0x44c>
    c490:	01450533          	add	a0,a0,s4
    c494:	00010d37          	lui	s10,0x10
    c498:	fffd0a13          	addi	s4,s10,-1 # ffff <__crt0_copy_data_src_begin+0x27f>
    c49c:	0106d613          	srli	a2,a3,0x10
    c4a0:	0146f6b3          	and	a3,a3,s4
    c4a4:	014efeb3          	and	t4,t4,s4
    c4a8:	01069693          	slli	a3,a3,0x10
    c4ac:	01d686b3          	add	a3,a3,t4
    c4b0:	01812e83          	lw	t4,24(sp)
    c4b4:	00a60db3          	add	s11,a2,a0
    c4b8:	00d12623          	sw	a3,12(sp)
    c4bc:	014efbb3          	and	s7,t4,s4
    c4c0:	01437a33          	and	s4,t1,s4
    c4c4:	01035c13          	srli	s8,t1,0x10
    c4c8:	000b8513          	mv	a0,s7
    c4cc:	000a0593          	mv	a1,s4
    c4d0:	c70f40ef          	jal	ra,940 <__mulsi3>
    c4d4:	00050a93          	mv	s5,a0
    c4d8:	000c0593          	mv	a1,s8
    c4dc:	000b8513          	mv	a0,s7
    c4e0:	c60f40ef          	jal	ra,940 <__mulsi3>
    c4e4:	00050b93          	mv	s7,a0
    c4e8:	000a0593          	mv	a1,s4
    c4ec:	010ed513          	srli	a0,t4,0x10
    c4f0:	c50f40ef          	jal	ra,940 <__mulsi3>
    c4f4:	00050a13          	mv	s4,a0
    c4f8:	000c0593          	mv	a1,s8
    c4fc:	010ed513          	srli	a0,t4,0x10
    c500:	c40f40ef          	jal	ra,940 <__mulsi3>
    c504:	010ad693          	srli	a3,s5,0x10
    c508:	014b8bb3          	add	s7,s7,s4
    c50c:	01768bb3          	add	s7,a3,s7
    c510:	014bf463          	bgeu	s7,s4,c518 <__multf3+0x4d0>
    c514:	01a50533          	add	a0,a0,s10
    c518:	04412583          	lw	a1,68(sp)
    c51c:	010bd693          	srli	a3,s7,0x10
    c520:	00010a37          	lui	s4,0x10
    c524:	011588b3          	add	a7,a1,a7
    c528:	00b8b5b3          	sltu	a1,a7,a1
    c52c:	00b383b3          	add	t2,t2,a1
    c530:	016383b3          	add	t2,t2,s6
    c534:	00e88733          	add	a4,a7,a4
    c538:	009384b3          	add	s1,t2,s1
    c53c:	04e12223          	sw	a4,68(sp)
    c540:	01173733          	sltu	a4,a4,a7
    c544:	00e48733          	add	a4,s1,a4
    c548:	0074b633          	sltu	a2,s1,t2
    c54c:	009734b3          	sltu	s1,a4,s1
    c550:	00b3b3b3          	sltu	t2,t2,a1
    c554:	00966633          	or	a2,a2,s1
    c558:	00c12583          	lw	a1,12(sp)
    c55c:	00760633          	add	a2,a2,t2
    c560:	00f707b3          	add	a5,a4,a5
    c564:	00a68533          	add	a0,a3,a0
    c568:	fffa0693          	addi	a3,s4,-1 # ffff <__crt0_copy_data_src_begin+0x27f>
    c56c:	005602b3          	add	t0,a2,t0
    c570:	00dbfbb3          	and	s7,s7,a3
    c574:	00e7b733          	sltu	a4,a5,a4
    c578:	00b788b3          	add	a7,a5,a1
    c57c:	00e28733          	add	a4,t0,a4
    c580:	010b9b93          	slli	s7,s7,0x10
    c584:	00dafab3          	and	s5,s5,a3
    c588:	01b705b3          	add	a1,a4,s11
    c58c:	015b8ab3          	add	s5,s7,s5
    c590:	00f8b7b3          	sltu	a5,a7,a5
    c594:	00f587b3          	add	a5,a1,a5
    c598:	01588ab3          	add	s5,a7,s5
    c59c:	00a78533          	add	a0,a5,a0
    c5a0:	05512423          	sw	s5,72(sp)
    c5a4:	011abab3          	sltu	s5,s5,a7
    c5a8:	01550ab3          	add	s5,a0,s5
    c5ac:	00c2b633          	sltu	a2,t0,a2
    c5b0:	005732b3          	sltu	t0,a4,t0
    c5b4:	00e5b733          	sltu	a4,a1,a4
    c5b8:	00b7b5b3          	sltu	a1,a5,a1
    c5bc:	02c12883          	lw	a7,44(sp)
    c5c0:	00b76733          	or	a4,a4,a1
    c5c4:	00566633          	or	a2,a2,t0
    c5c8:	05512623          	sw	s5,76(sp)
    c5cc:	00f537b3          	sltu	a5,a0,a5
    c5d0:	00aabab3          	sltu	s5,s5,a0
    c5d4:	00e60633          	add	a2,a2,a4
    c5d8:	0157e7b3          	or	a5,a5,s5
    c5dc:	00c787b3          	add	a5,a5,a2
    c5e0:	04f12823          	sw	a5,80(sp)
    c5e4:	010e5493          	srli	s1,t3,0x10
    c5e8:	00d8f7b3          	and	a5,a7,a3
    c5ec:	00de7e33          	and	t3,t3,a3
    c5f0:	0108d713          	srli	a4,a7,0x10
    c5f4:	000e0513          	mv	a0,t3
    c5f8:	00078593          	mv	a1,a5
    c5fc:	b44f40ef          	jal	ra,940 <__mulsi3>
    c600:	00050293          	mv	t0,a0
    c604:	00070593          	mv	a1,a4
    c608:	000e0513          	mv	a0,t3
    c60c:	b34f40ef          	jal	ra,940 <__mulsi3>
    c610:	00050e13          	mv	t3,a0
    c614:	00078593          	mv	a1,a5
    c618:	00048513          	mv	a0,s1
    c61c:	b24f40ef          	jal	ra,940 <__mulsi3>
    c620:	00050393          	mv	t2,a0
    c624:	00070593          	mv	a1,a4
    c628:	00048513          	mv	a0,s1
    c62c:	b14f40ef          	jal	ra,940 <__mulsi3>
    c630:	0102d713          	srli	a4,t0,0x10
    c634:	007e0e33          	add	t3,t3,t2
    c638:	01c70733          	add	a4,a4,t3
    c63c:	00050793          	mv	a5,a0
    c640:	00777463          	bgeu	a4,t2,c648 <__multf3+0x600>
    c644:	014507b3          	add	a5,a0,s4
    c648:	01075493          	srli	s1,a4,0x10
    c64c:	000103b7          	lui	t2,0x10
    c650:	00f484b3          	add	s1,s1,a5
    c654:	fff38793          	addi	a5,t2,-1 # ffff <__crt0_copy_data_src_begin+0x27f>
    c658:	00f77733          	and	a4,a4,a5
    c65c:	00f2f2b3          	and	t0,t0,a5
    c660:	01071713          	slli	a4,a4,0x10
    c664:	00570733          	add	a4,a4,t0
    c668:	01c12283          	lw	t0,28(sp)
    c66c:	01035a93          	srli	s5,t1,0x10
    c670:	00f37333          	and	t1,t1,a5
    c674:	00f2fa33          	and	s4,t0,a5
    c678:	0102db13          	srli	s6,t0,0x10
    c67c:	000a0513          	mv	a0,s4
    c680:	00030593          	mv	a1,t1
    c684:	abcf40ef          	jal	ra,940 <__mulsi3>
    c688:	00050e13          	mv	t3,a0
    c68c:	000a8593          	mv	a1,s5
    c690:	000a0513          	mv	a0,s4
    c694:	aacf40ef          	jal	ra,940 <__mulsi3>
    c698:	00050a13          	mv	s4,a0
    c69c:	00030593          	mv	a1,t1
    c6a0:	000b0513          	mv	a0,s6
    c6a4:	a9cf40ef          	jal	ra,940 <__mulsi3>
    c6a8:	00050313          	mv	t1,a0
    c6ac:	000a8593          	mv	a1,s5
    c6b0:	000b0513          	mv	a0,s6
    c6b4:	a8cf40ef          	jal	ra,940 <__mulsi3>
    c6b8:	010e5793          	srli	a5,t3,0x10
    c6bc:	006a0a33          	add	s4,s4,t1
    c6c0:	014787b3          	add	a5,a5,s4
    c6c4:	00050693          	mv	a3,a0
    c6c8:	0067f463          	bgeu	a5,t1,c6d0 <__multf3+0x688>
    c6cc:	007506b3          	add	a3,a0,t2
    c6d0:	0107d393          	srli	t2,a5,0x10
    c6d4:	00010a37          	lui	s4,0x10
    c6d8:	00d383b3          	add	t2,t2,a3
    c6dc:	fffa0693          	addi	a3,s4,-1 # ffff <__crt0_copy_data_src_begin+0x27f>
    c6e0:	00d7f7b3          	and	a5,a5,a3
    c6e4:	00de7e33          	and	t3,t3,a3
    c6e8:	01079793          	slli	a5,a5,0x10
    c6ec:	01c787b3          	add	a5,a5,t3
    c6f0:	010fda93          	srli	s5,t6,0x10
    c6f4:	0109de13          	srli	t3,s3,0x10
    c6f8:	00dfffb3          	and	t6,t6,a3
    c6fc:	00d9f9b3          	and	s3,s3,a3
    c700:	000f8513          	mv	a0,t6
    c704:	00098593          	mv	a1,s3
    c708:	a38f40ef          	jal	ra,940 <__mulsi3>
    c70c:	00050313          	mv	t1,a0
    c710:	000e0593          	mv	a1,t3
    c714:	000f8513          	mv	a0,t6
    c718:	a28f40ef          	jal	ra,940 <__mulsi3>
    c71c:	00050f93          	mv	t6,a0
    c720:	00098593          	mv	a1,s3
    c724:	000a8513          	mv	a0,s5
    c728:	a18f40ef          	jal	ra,940 <__mulsi3>
    c72c:	00050993          	mv	s3,a0
    c730:	000e0593          	mv	a1,t3
    c734:	000a8513          	mv	a0,s5
    c738:	a08f40ef          	jal	ra,940 <__mulsi3>
    c73c:	01035e13          	srli	t3,t1,0x10
    c740:	013f8fb3          	add	t6,t6,s3
    c744:	01fe0e33          	add	t3,t3,t6
    c748:	00050693          	mv	a3,a0
    c74c:	013e7463          	bgeu	t3,s3,c754 <__multf3+0x70c>
    c750:	014506b3          	add	a3,a0,s4
    c754:	010e5f93          	srli	t6,t3,0x10
    c758:	00010a37          	lui	s4,0x10
    c75c:	00df8fb3          	add	t6,t6,a3
    c760:	fffa0693          	addi	a3,s4,-1 # ffff <__crt0_copy_data_src_begin+0x27f>
    c764:	00de7e33          	and	t3,t3,a3
    c768:	00d37333          	and	t1,t1,a3
    c76c:	010f5b13          	srli	s6,t5,0x10
    c770:	00defab3          	and	s5,t4,a3
    c774:	00df7f33          	and	t5,t5,a3
    c778:	010e1e13          	slli	t3,t3,0x10
    c77c:	006e0e33          	add	t3,t3,t1
    c780:	000a8513          	mv	a0,s5
    c784:	010ed313          	srli	t1,t4,0x10
    c788:	000f0593          	mv	a1,t5
    c78c:	9b4f40ef          	jal	ra,940 <__mulsi3>
    c790:	00050993          	mv	s3,a0
    c794:	000b0593          	mv	a1,s6
    c798:	000a8513          	mv	a0,s5
    c79c:	9a4f40ef          	jal	ra,940 <__mulsi3>
    c7a0:	00050a93          	mv	s5,a0
    c7a4:	000f0593          	mv	a1,t5
    c7a8:	00030513          	mv	a0,t1
    c7ac:	994f40ef          	jal	ra,940 <__mulsi3>
    c7b0:	00050f13          	mv	t5,a0
    c7b4:	000b0593          	mv	a1,s6
    c7b8:	00030513          	mv	a0,t1
    c7bc:	984f40ef          	jal	ra,940 <__mulsi3>
    c7c0:	0109d693          	srli	a3,s3,0x10
    c7c4:	01ea8633          	add	a2,s5,t5
    c7c8:	00c686b3          	add	a3,a3,a2
    c7cc:	01e6f463          	bgeu	a3,t5,c7d4 <__multf3+0x78c>
    c7d0:	01450533          	add	a0,a0,s4
    c7d4:	00010337          	lui	t1,0x10
    c7d8:	fff30593          	addi	a1,t1,-1 # ffff <__crt0_copy_data_src_begin+0x27f>
    c7dc:	0106d613          	srli	a2,a3,0x10
    c7e0:	00b6f6b3          	and	a3,a3,a1
    c7e4:	00b9f9b3          	and	s3,s3,a1
    c7e8:	01069693          	slli	a3,a3,0x10
    c7ec:	00a60633          	add	a2,a2,a0
    c7f0:	01368533          	add	a0,a3,s3
    c7f4:	04c12683          	lw	a3,76(sp)
    c7f8:	05012f03          	lw	t5,80(sp)
    c7fc:	02812983          	lw	s3,40(sp)
    c800:	00e68733          	add	a4,a3,a4
    c804:	009f04b3          	add	s1,t5,s1
    c808:	00d736b3          	sltu	a3,a4,a3
    c80c:	00d486b3          	add	a3,s1,a3
    c810:	00f707b3          	add	a5,a4,a5
    c814:	007683b3          	add	t2,a3,t2
    c818:	00e7b733          	sltu	a4,a5,a4
    c81c:	00e38733          	add	a4,t2,a4
    c820:	01c78e33          	add	t3,a5,t3
    c824:	01e4bf33          	sltu	t5,s1,t5
    c828:	0096b4b3          	sltu	s1,a3,s1
    c82c:	00d3b6b3          	sltu	a3,t2,a3
    c830:	007733b3          	sltu	t2,a4,t2
    c834:	0076e6b3          	or	a3,a3,t2
    c838:	01f70fb3          	add	t6,a4,t6
    c83c:	009f6f33          	or	t5,t5,s1
    c840:	00fe37b3          	sltu	a5,t3,a5
    c844:	00df0f33          	add	t5,t5,a3
    c848:	00ff87b3          	add	a5,t6,a5
    c84c:	00ae06b3          	add	a3,t3,a0
    c850:	00c78633          	add	a2,a5,a2
    c854:	04d12623          	sw	a3,76(sp)
    c858:	01c6b6b3          	sltu	a3,a3,t3
    c85c:	00d606b3          	add	a3,a2,a3
    c860:	00efb733          	sltu	a4,t6,a4
    c864:	01f7bfb3          	sltu	t6,a5,t6
    c868:	01f76733          	or	a4,a4,t6
    c86c:	04d12823          	sw	a3,80(sp)
    c870:	00f637b3          	sltu	a5,a2,a5
    c874:	00c6b6b3          	sltu	a3,a3,a2
    c878:	01e70733          	add	a4,a4,t5
    c87c:	00d7e7b3          	or	a5,a5,a3
    c880:	00e787b3          	add	a5,a5,a4
    c884:	04f12a23          	sw	a5,84(sp)
    c888:	010edf93          	srli	t6,t4,0x10
    c88c:	00b9f7b3          	and	a5,s3,a1
    c890:	00befeb3          	and	t4,t4,a1
    c894:	0109d713          	srli	a4,s3,0x10
    c898:	000e8513          	mv	a0,t4
    c89c:	00078593          	mv	a1,a5
    c8a0:	8a0f40ef          	jal	ra,940 <__mulsi3>
    c8a4:	00050e13          	mv	t3,a0
    c8a8:	00070593          	mv	a1,a4
    c8ac:	000e8513          	mv	a0,t4
    c8b0:	890f40ef          	jal	ra,940 <__mulsi3>
    c8b4:	00050e93          	mv	t4,a0
    c8b8:	00078593          	mv	a1,a5
    c8bc:	000f8513          	mv	a0,t6
    c8c0:	880f40ef          	jal	ra,940 <__mulsi3>
    c8c4:	00050f13          	mv	t5,a0
    c8c8:	00070593          	mv	a1,a4
    c8cc:	000f8513          	mv	a0,t6
    c8d0:	870f40ef          	jal	ra,940 <__mulsi3>
    c8d4:	010e5793          	srli	a5,t3,0x10
    c8d8:	01ee8eb3          	add	t4,t4,t5
    c8dc:	01d787b3          	add	a5,a5,t4
    c8e0:	00050713          	mv	a4,a0
    c8e4:	01e7f463          	bgeu	a5,t5,c8ec <__multf3+0x8a4>
    c8e8:	00650733          	add	a4,a0,t1
    c8ec:	0107d493          	srli	s1,a5,0x10
    c8f0:	00010eb7          	lui	t4,0x10
    c8f4:	00e484b3          	add	s1,s1,a4
    c8f8:	fffe8713          	addi	a4,t4,-1 # ffff <__crt0_copy_data_src_begin+0x27f>
    c8fc:	00e7f7b3          	and	a5,a5,a4
    c900:	00ee7e33          	and	t3,t3,a4
    c904:	01079793          	slli	a5,a5,0x10
    c908:	01c787b3          	add	a5,a5,t3
    c90c:	01412e03          	lw	t3,20(sp)
    c910:	0108df13          	srli	t5,a7,0x10
    c914:	010e5393          	srli	t2,t3,0x10
    c918:	00ee7e33          	and	t3,t3,a4
    c91c:	00e8f733          	and	a4,a7,a4
    c920:	000e0513          	mv	a0,t3
    c924:	00070593          	mv	a1,a4
    c928:	818f40ef          	jal	ra,940 <__mulsi3>
    c92c:	00050313          	mv	t1,a0
    c930:	000f0593          	mv	a1,t5
    c934:	000e0513          	mv	a0,t3
    c938:	808f40ef          	jal	ra,940 <__mulsi3>
    c93c:	00050e13          	mv	t3,a0
    c940:	00070593          	mv	a1,a4
    c944:	00038513          	mv	a0,t2
    c948:	ff9f30ef          	jal	ra,940 <__mulsi3>
    c94c:	00050f93          	mv	t6,a0
    c950:	000f0593          	mv	a1,t5
    c954:	00038513          	mv	a0,t2
    c958:	fe9f30ef          	jal	ra,940 <__mulsi3>
    c95c:	01035f13          	srli	t5,t1,0x10
    c960:	01fe0e33          	add	t3,t3,t6
    c964:	01cf0f33          	add	t5,t5,t3
    c968:	00050713          	mv	a4,a0
    c96c:	01ff7463          	bgeu	t5,t6,c974 <__multf3+0x92c>
    c970:	01d50733          	add	a4,a0,t4
    c974:	010f5393          	srli	t2,t5,0x10
    c978:	00e383b3          	add	t2,t2,a4
    c97c:	00010eb7          	lui	t4,0x10
    c980:	02412703          	lw	a4,36(sp)
    c984:	fffe8693          	addi	a3,t4,-1 # ffff <__crt0_copy_data_src_begin+0x27f>
    c988:	00df7f33          	and	t5,t5,a3
    c98c:	00d37333          	and	t1,t1,a3
    c990:	01075a93          	srli	s5,a4,0x10
    c994:	00d2fe33          	and	t3,t0,a3
    c998:	00d77733          	and	a4,a4,a3
    c99c:	010f1f13          	slli	t5,t5,0x10
    c9a0:	006f0f33          	add	t5,t5,t1
    c9a4:	0102da13          	srli	s4,t0,0x10
    c9a8:	000e0513          	mv	a0,t3
    c9ac:	00070593          	mv	a1,a4
    c9b0:	f91f30ef          	jal	ra,940 <__mulsi3>
    c9b4:	00050313          	mv	t1,a0
    c9b8:	000a8593          	mv	a1,s5
    c9bc:	000e0513          	mv	a0,t3
    c9c0:	f81f30ef          	jal	ra,940 <__mulsi3>
    c9c4:	00050e13          	mv	t3,a0
    c9c8:	00070593          	mv	a1,a4
    c9cc:	000a0513          	mv	a0,s4
    c9d0:	f71f30ef          	jal	ra,940 <__mulsi3>
    c9d4:	00050f93          	mv	t6,a0
    c9d8:	000a8593          	mv	a1,s5
    c9dc:	000a0513          	mv	a0,s4
    c9e0:	f61f30ef          	jal	ra,940 <__mulsi3>
    c9e4:	01035713          	srli	a4,t1,0x10
    c9e8:	01fe0e33          	add	t3,t3,t6
    c9ec:	01c70733          	add	a4,a4,t3
    c9f0:	00050693          	mv	a3,a0
    c9f4:	01f77463          	bgeu	a4,t6,c9fc <__multf3+0x9b4>
    c9f8:	01d506b3          	add	a3,a0,t4
    c9fc:	01075f93          	srli	t6,a4,0x10
    ca00:	00010eb7          	lui	t4,0x10
    ca04:	00df8fb3          	add	t6,t6,a3
    ca08:	fffe8693          	addi	a3,t4,-1 # ffff <__crt0_copy_data_src_begin+0x27f>
    ca0c:	00d77733          	and	a4,a4,a3
    ca10:	00d37333          	and	t1,t1,a3
    ca14:	01071713          	slli	a4,a4,0x10
    ca18:	00670733          	add	a4,a4,t1
    ca1c:	01812303          	lw	t1,24(sp)
    ca20:	0108de13          	srli	t3,a7,0x10
    ca24:	00d8f8b3          	and	a7,a7,a3
    ca28:	01035a93          	srli	s5,t1,0x10
    ca2c:	00d37333          	and	t1,t1,a3
    ca30:	00030513          	mv	a0,t1
    ca34:	00088593          	mv	a1,a7
    ca38:	f09f30ef          	jal	ra,940 <__mulsi3>
    ca3c:	00050a13          	mv	s4,a0
    ca40:	000e0593          	mv	a1,t3
    ca44:	00030513          	mv	a0,t1
    ca48:	ef9f30ef          	jal	ra,940 <__mulsi3>
    ca4c:	00050313          	mv	t1,a0
    ca50:	00088593          	mv	a1,a7
    ca54:	000a8513          	mv	a0,s5
    ca58:	ee9f30ef          	jal	ra,940 <__mulsi3>
    ca5c:	00050893          	mv	a7,a0
    ca60:	000e0593          	mv	a1,t3
    ca64:	000a8513          	mv	a0,s5
    ca68:	ed9f30ef          	jal	ra,940 <__mulsi3>
    ca6c:	010a5e13          	srli	t3,s4,0x10
    ca70:	01130333          	add	t1,t1,a7
    ca74:	006e0e33          	add	t3,t3,t1
    ca78:	00050693          	mv	a3,a0
    ca7c:	011e7463          	bgeu	t3,a7,ca84 <__multf3+0xa3c>
    ca80:	01d506b3          	add	a3,a0,t4
    ca84:	010e5e93          	srli	t4,t3,0x10
    ca88:	00010337          	lui	t1,0x10
    ca8c:	00de8eb3          	add	t4,t4,a3
    ca90:	fff30693          	addi	a3,t1,-1 # ffff <__crt0_copy_data_src_begin+0x27f>
    ca94:	00de7e33          	and	t3,t3,a3
    ca98:	00da7a33          	and	s4,s4,a3
    ca9c:	010e1e13          	slli	t3,t3,0x10
    caa0:	014e0e33          	add	t3,t3,s4
    caa4:	0102db13          	srli	s6,t0,0x10
    caa8:	00d9fa33          	and	s4,s3,a3
    caac:	00d2f2b3          	and	t0,t0,a3
    cab0:	0109da93          	srli	s5,s3,0x10
    cab4:	00028513          	mv	a0,t0
    cab8:	000a0593          	mv	a1,s4
    cabc:	e85f30ef          	jal	ra,940 <__mulsi3>
    cac0:	00050993          	mv	s3,a0
    cac4:	000a8593          	mv	a1,s5
    cac8:	00028513          	mv	a0,t0
    cacc:	e75f30ef          	jal	ra,940 <__mulsi3>
    cad0:	00050893          	mv	a7,a0
    cad4:	000a0593          	mv	a1,s4
    cad8:	000b0513          	mv	a0,s6
    cadc:	e65f30ef          	jal	ra,940 <__mulsi3>
    cae0:	00050293          	mv	t0,a0
    cae4:	000a8593          	mv	a1,s5
    cae8:	000b0513          	mv	a0,s6
    caec:	e55f30ef          	jal	ra,940 <__mulsi3>
    caf0:	005886b3          	add	a3,a7,t0
    caf4:	0109d613          	srli	a2,s3,0x10
    caf8:	00c686b3          	add	a3,a3,a2
    cafc:	0056f463          	bgeu	a3,t0,cb04 <__multf3+0xabc>
    cb00:	00650533          	add	a0,a0,t1
    cb04:	05012583          	lw	a1,80(sp)
    cb08:	0106d613          	srli	a2,a3,0x10
    cb0c:	00a60633          	add	a2,a2,a0
    cb10:	05412503          	lw	a0,84(sp)
    cb14:	00f587b3          	add	a5,a1,a5
    cb18:	00b7b5b3          	sltu	a1,a5,a1
    cb1c:	009504b3          	add	s1,a0,s1
    cb20:	01e78f33          	add	t5,a5,t5
    cb24:	00b485b3          	add	a1,s1,a1
    cb28:	007583b3          	add	t2,a1,t2
    cb2c:	00ff37b3          	sltu	a5,t5,a5
    cb30:	00f387b3          	add	a5,t2,a5
    cb34:	00ef0733          	add	a4,t5,a4
    cb38:	01f78fb3          	add	t6,a5,t6
    cb3c:	04e12823          	sw	a4,80(sp)
    cb40:	01e73733          	sltu	a4,a4,t5
    cb44:	00ef8733          	add	a4,t6,a4
    cb48:	00010337          	lui	t1,0x10
    cb4c:	00a4b533          	sltu	a0,s1,a0
    cb50:	0095b4b3          	sltu	s1,a1,s1
    cb54:	00b3b5b3          	sltu	a1,t2,a1
    cb58:	0077b3b3          	sltu	t2,a5,t2
    cb5c:	fff30893          	addi	a7,t1,-1 # ffff <__crt0_copy_data_src_begin+0x27f>
    cb60:	0075e5b3          	or	a1,a1,t2
    cb64:	00956533          	or	a0,a0,s1
    cb68:	00ffb7b3          	sltu	a5,t6,a5
    cb6c:	01f73fb3          	sltu	t6,a4,t6
    cb70:	00b50533          	add	a0,a0,a1
    cb74:	0116f6b3          	and	a3,a3,a7
    cb78:	01f7e7b3          	or	a5,a5,t6
    cb7c:	01c70e33          	add	t3,a4,t3
    cb80:	00a787b3          	add	a5,a5,a0
    cb84:	0119f9b3          	and	s3,s3,a7
    cb88:	01069693          	slli	a3,a3,0x10
    cb8c:	01d78eb3          	add	t4,a5,t4
    cb90:	013686b3          	add	a3,a3,s3
    cb94:	00ee3733          	sltu	a4,t3,a4
    cb98:	00ee8733          	add	a4,t4,a4
    cb9c:	00de06b3          	add	a3,t3,a3
    cba0:	00c70633          	add	a2,a4,a2
    cba4:	04d12a23          	sw	a3,84(sp)
    cba8:	01c6b6b3          	sltu	a3,a3,t3
    cbac:	00d606b3          	add	a3,a2,a3
    cbb0:	04d12c23          	sw	a3,88(sp)
    cbb4:	00feb7b3          	sltu	a5,t4,a5
    cbb8:	00c6b6b3          	sltu	a3,a3,a2
    cbbc:	01d73eb3          	sltu	t4,a4,t4
    cbc0:	00e63733          	sltu	a4,a2,a4
    cbc4:	00d76733          	or	a4,a4,a3
    cbc8:	01d7e7b3          	or	a5,a5,t4
    cbcc:	00e787b3          	add	a5,a5,a4
    cbd0:	04f12e23          	sw	a5,92(sp)
    cbd4:	01c12703          	lw	a4,28(sp)
    cbd8:	02c12783          	lw	a5,44(sp)
    cbdc:	01075f93          	srli	t6,a4,0x10
    cbe0:	0107df13          	srli	t5,a5,0x10
    cbe4:	01177733          	and	a4,a4,a7
    cbe8:	0117f7b3          	and	a5,a5,a7
    cbec:	00070513          	mv	a0,a4
    cbf0:	00078593          	mv	a1,a5
    cbf4:	d4df30ef          	jal	ra,940 <__mulsi3>
    cbf8:	00050e13          	mv	t3,a0
    cbfc:	000f0593          	mv	a1,t5
    cc00:	00070513          	mv	a0,a4
    cc04:	d3df30ef          	jal	ra,940 <__mulsi3>
    cc08:	00050713          	mv	a4,a0
    cc0c:	00078593          	mv	a1,a5
    cc10:	000f8513          	mv	a0,t6
    cc14:	d2df30ef          	jal	ra,940 <__mulsi3>
    cc18:	00050e93          	mv	t4,a0
    cc1c:	000f0593          	mv	a1,t5
    cc20:	000f8513          	mv	a0,t6
    cc24:	d1df30ef          	jal	ra,940 <__mulsi3>
    cc28:	010e5793          	srli	a5,t3,0x10
    cc2c:	01d70733          	add	a4,a4,t4
    cc30:	00e787b3          	add	a5,a5,a4
    cc34:	00050693          	mv	a3,a0
    cc38:	01d7f463          	bgeu	a5,t4,cc40 <__multf3+0xbf8>
    cc3c:	006506b3          	add	a3,a0,t1
    cc40:	05812603          	lw	a2,88(sp)
    cc44:	0117f733          	and	a4,a5,a7
    cc48:	05c12583          	lw	a1,92(sp)
    cc4c:	01071713          	slli	a4,a4,0x10
    cc50:	011e7e33          	and	t3,t3,a7
    cc54:	01c70733          	add	a4,a4,t3
    cc58:	00e60733          	add	a4,a2,a4
    cc5c:	0107d793          	srli	a5,a5,0x10
    cc60:	00b787b3          	add	a5,a5,a1
    cc64:	00c73633          	sltu	a2,a4,a2
    cc68:	00c787b3          	add	a5,a5,a2
    cc6c:	00d78533          	add	a0,a5,a3
    cc70:	04e12c23          	sw	a4,88(sp)
    cc74:	04012783          	lw	a5,64(sp)
    cc78:	04412703          	lw	a4,68(sp)
    cc7c:	04a12e23          	sw	a0,92(sp)
    cc80:	05010593          	addi	a1,sp,80
    cc84:	00f76733          	or	a4,a4,a5
    cc88:	04812783          	lw	a5,72(sp)
    cc8c:	00f76733          	or	a4,a4,a5
    cc90:	04c12783          	lw	a5,76(sp)
    cc94:	00d79793          	slli	a5,a5,0xd
    cc98:	00e7e7b3          	or	a5,a5,a4
    cc9c:	04010713          	addi	a4,sp,64
    cca0:	00c72683          	lw	a3,12(a4)
    cca4:	01072603          	lw	a2,16(a4)
    cca8:	00470713          	addi	a4,a4,4
    ccac:	0136d693          	srli	a3,a3,0x13
    ccb0:	00d61613          	slli	a2,a2,0xd
    ccb4:	00c6e6b3          	or	a3,a3,a2
    ccb8:	fed72e23          	sw	a3,-4(a4)
    ccbc:	fee592e3          	bne	a1,a4,cca0 <__multf3+0xc58>
    ccc0:	04812683          	lw	a3,72(sp)
    ccc4:	04012703          	lw	a4,64(sp)
    ccc8:	00f037b3          	snez	a5,a5
    cccc:	02d12c23          	sw	a3,56(sp)
    ccd0:	04412683          	lw	a3,68(sp)
    ccd4:	00e7e7b3          	or	a5,a5,a4
    ccd8:	04c12703          	lw	a4,76(sp)
    ccdc:	02d12a23          	sw	a3,52(sp)
    cce0:	001006b7          	lui	a3,0x100
    cce4:	02e12e23          	sw	a4,60(sp)
    cce8:	02f12823          	sw	a5,48(sp)
    ccec:	00d77733          	and	a4,a4,a3
    ccf0:	52070c63          	beqz	a4,d228 <__multf3+0x11e0>
    ccf4:	01f79793          	slli	a5,a5,0x1f
    ccf8:	03010713          	addi	a4,sp,48
    ccfc:	03c10593          	addi	a1,sp,60
    cd00:	00072683          	lw	a3,0(a4)
    cd04:	00472603          	lw	a2,4(a4)
    cd08:	00470713          	addi	a4,a4,4
    cd0c:	0016d693          	srli	a3,a3,0x1
    cd10:	01f61613          	slli	a2,a2,0x1f
    cd14:	00c6e6b3          	or	a3,a3,a2
    cd18:	fed72e23          	sw	a3,-4(a4)
    cd1c:	fee592e3          	bne	a1,a4,cd00 <__multf3+0xcb8>
    cd20:	03c12703          	lw	a4,60(sp)
    cd24:	00f037b3          	snez	a5,a5
    cd28:	00175713          	srli	a4,a4,0x1
    cd2c:	02e12e23          	sw	a4,60(sp)
    cd30:	03012703          	lw	a4,48(sp)
    cd34:	00f767b3          	or	a5,a4,a5
    cd38:	02f12823          	sw	a5,48(sp)
    cd3c:	000047b7          	lui	a5,0x4
    cd40:	fff78793          	addi	a5,a5,-1 # 3fff <ecmp+0xff>
    cd44:	00fc87b3          	add	a5,s9,a5
    cd48:	50f05063          	blez	a5,d248 <__multf3+0x1200>
    cd4c:	03012703          	lw	a4,48(sp)
    cd50:	00777693          	andi	a3,a4,7
    cd54:	04068463          	beqz	a3,cd9c <__multf3+0xd54>
    cd58:	00f77693          	andi	a3,a4,15
    cd5c:	00400613          	li	a2,4
    cd60:	02c68e63          	beq	a3,a2,cd9c <__multf3+0xd54>
    cd64:	00470713          	addi	a4,a4,4
    cd68:	00473693          	sltiu	a3,a4,4
    cd6c:	02e12823          	sw	a4,48(sp)
    cd70:	03412703          	lw	a4,52(sp)
    cd74:	00e68733          	add	a4,a3,a4
    cd78:	02e12a23          	sw	a4,52(sp)
    cd7c:	00d73733          	sltu	a4,a4,a3
    cd80:	03812683          	lw	a3,56(sp)
    cd84:	00e68733          	add	a4,a3,a4
    cd88:	02e12c23          	sw	a4,56(sp)
    cd8c:	00d73733          	sltu	a4,a4,a3
    cd90:	03c12683          	lw	a3,60(sp)
    cd94:	00d70733          	add	a4,a4,a3
    cd98:	02e12e23          	sw	a4,60(sp)
    cd9c:	03c12703          	lw	a4,60(sp)
    cda0:	001006b7          	lui	a3,0x100
    cda4:	00d776b3          	and	a3,a4,a3
    cda8:	00068e63          	beqz	a3,cdc4 <__multf3+0xd7c>
    cdac:	fff007b7          	lui	a5,0xfff00
    cdb0:	fff78793          	addi	a5,a5,-1 # ffefffff <__ctr0_io_space_begin+0xfff001ff>
    cdb4:	00f77733          	and	a4,a4,a5
    cdb8:	000047b7          	lui	a5,0x4
    cdbc:	02e12e23          	sw	a4,60(sp)
    cdc0:	00fc87b3          	add	a5,s9,a5
    cdc4:	03010713          	addi	a4,sp,48
    cdc8:	03c10593          	addi	a1,sp,60
    cdcc:	00072683          	lw	a3,0(a4)
    cdd0:	00472603          	lw	a2,4(a4)
    cdd4:	00470713          	addi	a4,a4,4
    cdd8:	0036d693          	srli	a3,a3,0x3
    cddc:	01d61613          	slli	a2,a2,0x1d
    cde0:	00c6e6b3          	or	a3,a3,a2
    cde4:	fed72e23          	sw	a3,-4(a4)
    cde8:	feb712e3          	bne	a4,a1,cdcc <__multf3+0xd84>
    cdec:	000086b7          	lui	a3,0x8
    cdf0:	ffe68613          	addi	a2,a3,-2 # 7ffe <_vfiprintf_r+0x17e>
    cdf4:	03c12703          	lw	a4,60(sp)
    cdf8:	42f64c63          	blt	a2,a5,d230 <__multf3+0x11e8>
    cdfc:	00375713          	srli	a4,a4,0x3
    ce00:	02e12e23          	sw	a4,60(sp)
    ce04:	00f91913          	slli	s2,s2,0xf
    ce08:	00f96933          	or	s2,s2,a5
    ce0c:	03012783          	lw	a5,48(sp)
    ce10:	03c12703          	lw	a4,60(sp)
    ce14:	05211723          	sh	s2,78(sp)
    ce18:	00f42023          	sw	a5,0(s0) # 80000 <__crt0_copy_data_src_begin+0x70280>
    ce1c:	03412783          	lw	a5,52(sp)
    ce20:	04e11623          	sh	a4,76(sp)
    ce24:	09c12083          	lw	ra,156(sp)
    ce28:	00f42223          	sw	a5,4(s0)
    ce2c:	03812783          	lw	a5,56(sp)
    ce30:	00040513          	mv	a0,s0
    ce34:	09412483          	lw	s1,148(sp)
    ce38:	00f42423          	sw	a5,8(s0)
    ce3c:	04c12783          	lw	a5,76(sp)
    ce40:	09012903          	lw	s2,144(sp)
    ce44:	08c12983          	lw	s3,140(sp)
    ce48:	00f42623          	sw	a5,12(s0)
    ce4c:	09812403          	lw	s0,152(sp)
    ce50:	08812a03          	lw	s4,136(sp)
    ce54:	08412a83          	lw	s5,132(sp)
    ce58:	08012b03          	lw	s6,128(sp)
    ce5c:	07c12b83          	lw	s7,124(sp)
    ce60:	07812c03          	lw	s8,120(sp)
    ce64:	07412c83          	lw	s9,116(sp)
    ce68:	07012d03          	lw	s10,112(sp)
    ce6c:	06c12d83          	lw	s11,108(sp)
    ce70:	0a010113          	addi	sp,sp,160
    ce74:	00008067          	ret
    ce78:	00a7e633          	or	a2,a5,a0
    ce7c:	00d66633          	or	a2,a2,a3
    ce80:	00e66633          	or	a2,a2,a4
    ce84:	14060c63          	beqz	a2,cfdc <__multf3+0xf94>
    ce88:	04070e63          	beqz	a4,cee4 <__multf3+0xe9c>
    ce8c:	00070513          	mv	a0,a4
    ce90:	27c020ef          	jal	ra,f10c <__clzsi2>
    ce94:	ff450693          	addi	a3,a0,-12
    ce98:	02000613          	li	a2,32
    ce9c:	40d60633          	sub	a2,a2,a3
    cea0:	00000793          	li	a5,0
    cea4:	40f005b3          	neg	a1,a5
    cea8:	00259593          	slli	a1,a1,0x2
    ceac:	00c58713          	addi	a4,a1,12
    ceb0:	01010313          	addi	t1,sp,16
    ceb4:	00e30733          	add	a4,t1,a4
    ceb8:	40b005b3          	neg	a1,a1
    cebc:	0ee31063          	bne	t1,a4,cf9c <__multf3+0xf54>
    cec0:	fff78713          	addi	a4,a5,-1 # 3fff <ecmp+0xff>
    cec4:	00279793          	slli	a5,a5,0x2
    cec8:	01010613          	addi	a2,sp,16
    cecc:	05078793          	addi	a5,a5,80
    ced0:	00c787b3          	add	a5,a5,a2
    ced4:	01012603          	lw	a2,16(sp)
    ced8:	00d616b3          	sll	a3,a2,a3
    cedc:	fad7a823          	sw	a3,-80(a5)
    cee0:	07c0006f          	j	cf5c <__multf3+0xf14>
    cee4:	02068663          	beqz	a3,cf10 <__multf3+0xec8>
    cee8:	00068513          	mv	a0,a3
    ceec:	220020ef          	jal	ra,f10c <__clzsi2>
    cef0:	02050513          	addi	a0,a0,32
    cef4:	ff450693          	addi	a3,a0,-12
    cef8:	4056d793          	srai	a5,a3,0x5
    cefc:	01f6f693          	andi	a3,a3,31
    cf00:	02068863          	beqz	a3,cf30 <__multf3+0xee8>
    cf04:	02000613          	li	a2,32
    cf08:	40d60633          	sub	a2,a2,a3
    cf0c:	f99ff06f          	j	cea4 <__multf3+0xe5c>
    cf10:	00050863          	beqz	a0,cf20 <__multf3+0xed8>
    cf14:	1f8020ef          	jal	ra,f10c <__clzsi2>
    cf18:	04050513          	addi	a0,a0,64
    cf1c:	fd9ff06f          	j	cef4 <__multf3+0xeac>
    cf20:	00078513          	mv	a0,a5
    cf24:	1e8020ef          	jal	ra,f10c <__clzsi2>
    cf28:	06050513          	addi	a0,a0,96
    cf2c:	fc9ff06f          	j	cef4 <__multf3+0xeac>
    cf30:	40f00633          	neg	a2,a5
    cf34:	01c10713          	addi	a4,sp,28
    cf38:	00261613          	slli	a2,a2,0x2
    cf3c:	00300693          	li	a3,3
    cf40:	00c705b3          	add	a1,a4,a2
    cf44:	0005a583          	lw	a1,0(a1)
    cf48:	fff68693          	addi	a3,a3,-1
    cf4c:	ffc70713          	addi	a4,a4,-4
    cf50:	00b72223          	sw	a1,4(a4)
    cf54:	fef6d6e3          	bge	a3,a5,cf40 <__multf3+0xef8>
    cf58:	fff78713          	addi	a4,a5,-1
    cf5c:	00170793          	addi	a5,a4,1
    cf60:	00279793          	slli	a5,a5,0x2
    cf64:	00800693          	li	a3,8
    cf68:	01010713          	addi	a4,sp,16
    cf6c:	00d7ea63          	bltu	a5,a3,cf80 <__multf3+0xf38>
    cf70:	00012823          	sw	zero,16(sp)
    cf74:	00072223          	sw	zero,4(a4)
    cf78:	ff878793          	addi	a5,a5,-8
    cf7c:	01810713          	addi	a4,sp,24
    cf80:	00400693          	li	a3,4
    cf84:	00d7e463          	bltu	a5,a3,cf8c <__multf3+0xf44>
    cf88:	00072023          	sw	zero,0(a4)
    cf8c:	ffffc4b7          	lui	s1,0xffffc
    cf90:	01148493          	addi	s1,s1,17 # ffffc011 <__ctr0_io_space_begin+0xffffc211>
    cf94:	40a484b3          	sub	s1,s1,a0
    cf98:	99cff06f          	j	c134 <__multf3+0xec>
    cf9c:	00072803          	lw	a6,0(a4)
    cfa0:	ffc72883          	lw	a7,-4(a4)
    cfa4:	00b70e33          	add	t3,a4,a1
    cfa8:	00d81833          	sll	a6,a6,a3
    cfac:	00c8d8b3          	srl	a7,a7,a2
    cfb0:	01186833          	or	a6,a6,a7
    cfb4:	010e2023          	sw	a6,0(t3)
    cfb8:	ffc70713          	addi	a4,a4,-4
    cfbc:	f01ff06f          	j	cebc <__multf3+0xe74>
    cfc0:	00a7e7b3          	or	a5,a5,a0
    cfc4:	00d7e7b3          	or	a5,a5,a3
    cfc8:	00e7e7b3          	or	a5,a5,a4
    cfcc:	00200b93          	li	s7,2
    cfd0:	96078463          	beqz	a5,c138 <__multf3+0xf0>
    cfd4:	00300b93          	li	s7,3
    cfd8:	960ff06f          	j	c138 <__multf3+0xf0>
    cfdc:	00000493          	li	s1,0
    cfe0:	00100b93          	li	s7,1
    cfe4:	954ff06f          	j	c138 <__multf3+0xf0>
    cfe8:	016967b3          	or	a5,s2,s6
    cfec:	0157e7b3          	or	a5,a5,s5
    cff0:	00a7e7b3          	or	a5,a5,a0
    cff4:	14078e63          	beqz	a5,d150 <__multf3+0x1108>
    cff8:	04050c63          	beqz	a0,d050 <__multf3+0x1008>
    cffc:	110020ef          	jal	ra,f10c <__clzsi2>
    d000:	ff450693          	addi	a3,a0,-12
    d004:	02000593          	li	a1,32
    d008:	40d585b3          	sub	a1,a1,a3
    d00c:	00000793          	li	a5,0
    d010:	40f00633          	neg	a2,a5
    d014:	00261613          	slli	a2,a2,0x2
    d018:	00c60713          	addi	a4,a2,12
    d01c:	02010313          	addi	t1,sp,32
    d020:	00e30733          	add	a4,t1,a4
    d024:	40c00633          	neg	a2,a2
    d028:	0ee31263          	bne	t1,a4,d10c <__multf3+0x10c4>
    d02c:	fff78713          	addi	a4,a5,-1
    d030:	00279793          	slli	a5,a5,0x2
    d034:	01010613          	addi	a2,sp,16
    d038:	05078793          	addi	a5,a5,80
    d03c:	00c787b3          	add	a5,a5,a2
    d040:	02012603          	lw	a2,32(sp)
    d044:	00d616b3          	sll	a3,a2,a3
    d048:	fcd7a023          	sw	a3,-64(a5)
    d04c:	0800006f          	j	d0cc <__multf3+0x1084>
    d050:	020a8663          	beqz	s5,d07c <__multf3+0x1034>
    d054:	000a8513          	mv	a0,s5
    d058:	0b4020ef          	jal	ra,f10c <__clzsi2>
    d05c:	02050513          	addi	a0,a0,32
    d060:	ff450693          	addi	a3,a0,-12
    d064:	4056d793          	srai	a5,a3,0x5
    d068:	01f6f693          	andi	a3,a3,31
    d06c:	02068a63          	beqz	a3,d0a0 <__multf3+0x1058>
    d070:	02000593          	li	a1,32
    d074:	40d585b3          	sub	a1,a1,a3
    d078:	f99ff06f          	j	d010 <__multf3+0xfc8>
    d07c:	000b0a63          	beqz	s6,d090 <__multf3+0x1048>
    d080:	000b0513          	mv	a0,s6
    d084:	088020ef          	jal	ra,f10c <__clzsi2>
    d088:	04050513          	addi	a0,a0,64
    d08c:	fd5ff06f          	j	d060 <__multf3+0x1018>
    d090:	00090513          	mv	a0,s2
    d094:	078020ef          	jal	ra,f10c <__clzsi2>
    d098:	06050513          	addi	a0,a0,96
    d09c:	fc5ff06f          	j	d060 <__multf3+0x1018>
    d0a0:	40f00633          	neg	a2,a5
    d0a4:	02c10713          	addi	a4,sp,44
    d0a8:	00261613          	slli	a2,a2,0x2
    d0ac:	00300693          	li	a3,3
    d0b0:	00c705b3          	add	a1,a4,a2
    d0b4:	0005a583          	lw	a1,0(a1)
    d0b8:	fff68693          	addi	a3,a3,-1
    d0bc:	ffc70713          	addi	a4,a4,-4
    d0c0:	00b72223          	sw	a1,4(a4)
    d0c4:	fef6d6e3          	bge	a3,a5,d0b0 <__multf3+0x1068>
    d0c8:	fff78713          	addi	a4,a5,-1
    d0cc:	00170793          	addi	a5,a4,1
    d0d0:	00279793          	slli	a5,a5,0x2
    d0d4:	00800693          	li	a3,8
    d0d8:	02010713          	addi	a4,sp,32
    d0dc:	00d7ea63          	bltu	a5,a3,d0f0 <__multf3+0x10a8>
    d0e0:	02012023          	sw	zero,32(sp)
    d0e4:	00072223          	sw	zero,4(a4)
    d0e8:	ff878793          	addi	a5,a5,-8
    d0ec:	02810713          	addi	a4,sp,40
    d0f0:	00400693          	li	a3,4
    d0f4:	00d7e463          	bltu	a5,a3,d0fc <__multf3+0x10b4>
    d0f8:	00072023          	sw	zero,0(a4)
    d0fc:	ffffc837          	lui	a6,0xffffc
    d100:	01180813          	addi	a6,a6,17 # ffffc011 <__ctr0_io_space_begin+0xffffc211>
    d104:	40a80833          	sub	a6,a6,a0
    d108:	8c4ff06f          	j	c1cc <__multf3+0x184>
    d10c:	00072803          	lw	a6,0(a4)
    d110:	ffc72883          	lw	a7,-4(a4)
    d114:	00c70e33          	add	t3,a4,a2
    d118:	00d81833          	sll	a6,a6,a3
    d11c:	00b8d8b3          	srl	a7,a7,a1
    d120:	01186833          	or	a6,a6,a7
    d124:	010e2023          	sw	a6,0(t3)
    d128:	ffc70713          	addi	a4,a4,-4
    d12c:	efdff06f          	j	d028 <__multf3+0xfe0>
    d130:	01696933          	or	s2,s2,s6
    d134:	01596933          	or	s2,s2,s5
    d138:	00a96933          	or	s2,s2,a0
    d13c:	00200693          	li	a3,2
    d140:	00091463          	bnez	s2,d148 <__multf3+0x1100>
    d144:	88cff06f          	j	c1d0 <__multf3+0x188>
    d148:	00300693          	li	a3,3
    d14c:	884ff06f          	j	c1d0 <__multf3+0x188>
    d150:	00000813          	li	a6,0
    d154:	00100693          	li	a3,1
    d158:	878ff06f          	j	c1d0 <__multf3+0x188>
    d15c:	00100713          	li	a4,1
    d160:	00f717b3          	sll	a5,a4,a5
    d164:	5307f713          	andi	a4,a5,1328
    d168:	04071663          	bnez	a4,d1b4 <__multf3+0x116c>
    d16c:	0887f713          	andi	a4,a5,136
    d170:	08071863          	bnez	a4,d200 <__multf3+0x11b8>
    d174:	2407f793          	andi	a5,a5,576
    d178:	00079463          	bnez	a5,d180 <__multf3+0x1138>
    d17c:	890ff06f          	j	c20c <__multf3+0x1c4>
    d180:	000087b7          	lui	a5,0x8
    d184:	02f12e23          	sw	a5,60(sp)
    d188:	02012c23          	sw	zero,56(sp)
    d18c:	02012a23          	sw	zero,52(sp)
    d190:	02012823          	sw	zero,48(sp)
    d194:	fff78793          	addi	a5,a5,-1 # 7fff <_vfiprintf_r+0x17f>
    d198:	00000913          	li	s2,0
    d19c:	c69ff06f          	j	ce04 <__multf3+0xdbc>
    d1a0:	00f00713          	li	a4,15
    d1a4:	fce78ee3          	beq	a5,a4,d180 <__multf3+0x1138>
    d1a8:	00b00713          	li	a4,11
    d1ac:	04e78a63          	beq	a5,a4,d200 <__multf3+0x11b8>
    d1b0:	00098913          	mv	s2,s3
    d1b4:	01012783          	lw	a5,16(sp)
    d1b8:	02f12823          	sw	a5,48(sp)
    d1bc:	01412783          	lw	a5,20(sp)
    d1c0:	02f12a23          	sw	a5,52(sp)
    d1c4:	01812783          	lw	a5,24(sp)
    d1c8:	02f12c23          	sw	a5,56(sp)
    d1cc:	01c12783          	lw	a5,28(sp)
    d1d0:	02f12e23          	sw	a5,60(sp)
    d1d4:	00200793          	li	a5,2
    d1d8:	28fb8063          	beq	s7,a5,d458 <__multf3+0x1410>
    d1dc:	00300793          	li	a5,3
    d1e0:	fafb80e3          	beq	s7,a5,d180 <__multf3+0x1138>
    d1e4:	00100793          	li	a5,1
    d1e8:	b4fb9ae3          	bne	s7,a5,cd3c <__multf3+0xcf4>
    d1ec:	02012e23          	sw	zero,60(sp)
    d1f0:	02012c23          	sw	zero,56(sp)
    d1f4:	02012a23          	sw	zero,52(sp)
    d1f8:	02012823          	sw	zero,48(sp)
    d1fc:	2300006f          	j	d42c <__multf3+0x13e4>
    d200:	000a0913          	mv	s2,s4
    d204:	02012783          	lw	a5,32(sp)
    d208:	00068b93          	mv	s7,a3
    d20c:	02f12823          	sw	a5,48(sp)
    d210:	02412783          	lw	a5,36(sp)
    d214:	02f12a23          	sw	a5,52(sp)
    d218:	02812783          	lw	a5,40(sp)
    d21c:	02f12c23          	sw	a5,56(sp)
    d220:	02c12783          	lw	a5,44(sp)
    d224:	fadff06f          	j	d1d0 <__multf3+0x1188>
    d228:	00080c93          	mv	s9,a6
    d22c:	b11ff06f          	j	cd3c <__multf3+0xcf4>
    d230:	02012e23          	sw	zero,60(sp)
    d234:	02012c23          	sw	zero,56(sp)
    d238:	02012a23          	sw	zero,52(sp)
    d23c:	02012823          	sw	zero,48(sp)
    d240:	fff68793          	addi	a5,a3,-1
    d244:	bc1ff06f          	j	ce04 <__multf3+0xdbc>
    d248:	00100693          	li	a3,1
    d24c:	00078863          	beqz	a5,d25c <__multf3+0x1214>
    d250:	40f686b3          	sub	a3,a3,a5
    d254:	07400793          	li	a5,116
    d258:	1cd7ce63          	blt	a5,a3,d434 <__multf3+0x13ec>
    d25c:	03010513          	addi	a0,sp,48
    d260:	4056d713          	srai	a4,a3,0x5
    d264:	00050593          	mv	a1,a0
    d268:	01f6f693          	andi	a3,a3,31
    d26c:	00000793          	li	a5,0
    d270:	00000613          	li	a2,0
    d274:	02e61e63          	bne	a2,a4,d2b0 <__multf3+0x1268>
    d278:	00300613          	li	a2,3
    d27c:	40e60633          	sub	a2,a2,a4
    d280:	00271593          	slli	a1,a4,0x2
    d284:	04069063          	bnez	a3,d2c4 <__multf3+0x127c>
    d288:	00050813          	mv	a6,a0
    d28c:	00b808b3          	add	a7,a6,a1
    d290:	0008a883          	lw	a7,0(a7)
    d294:	00168693          	addi	a3,a3,1
    d298:	00480813          	addi	a6,a6,4
    d29c:	ff182e23          	sw	a7,-4(a6)
    d2a0:	fed656e3          	bge	a2,a3,d28c <__multf3+0x1244>
    d2a4:	00400693          	li	a3,4
    d2a8:	40e68733          	sub	a4,a3,a4
    d2ac:	06c0006f          	j	d318 <__multf3+0x12d0>
    d2b0:	0005a803          	lw	a6,0(a1)
    d2b4:	00160613          	addi	a2,a2,1
    d2b8:	00458593          	addi	a1,a1,4
    d2bc:	0107e7b3          	or	a5,a5,a6
    d2c0:	fb5ff06f          	j	d274 <__multf3+0x122c>
    d2c4:	05058813          	addi	a6,a1,80
    d2c8:	01010313          	addi	t1,sp,16
    d2cc:	00680833          	add	a6,a6,t1
    d2d0:	fd082803          	lw	a6,-48(a6)
    d2d4:	02000893          	li	a7,32
    d2d8:	40d888b3          	sub	a7,a7,a3
    d2dc:	01181833          	sll	a6,a6,a7
    d2e0:	0107e7b3          	or	a5,a5,a6
    d2e4:	00b505b3          	add	a1,a0,a1
    d2e8:	00050e13          	mv	t3,a0
    d2ec:	00000313          	li	t1,0
    d2f0:	0ec34263          	blt	t1,a2,d3d4 <__multf3+0x138c>
    d2f4:	00400593          	li	a1,4
    d2f8:	00261613          	slli	a2,a2,0x2
    d2fc:	40e58733          	sub	a4,a1,a4
    d300:	05060613          	addi	a2,a2,80
    d304:	01010593          	addi	a1,sp,16
    d308:	00b60633          	add	a2,a2,a1
    d30c:	03c12583          	lw	a1,60(sp)
    d310:	00d5d6b3          	srl	a3,a1,a3
    d314:	fcd62823          	sw	a3,-48(a2)
    d318:	00400693          	li	a3,4
    d31c:	40e686b3          	sub	a3,a3,a4
    d320:	00269693          	slli	a3,a3,0x2
    d324:	00271713          	slli	a4,a4,0x2
    d328:	00800613          	li	a2,8
    d32c:	00e50733          	add	a4,a0,a4
    d330:	00c6ea63          	bltu	a3,a2,d344 <__multf3+0x12fc>
    d334:	00072023          	sw	zero,0(a4)
    d338:	00072223          	sw	zero,4(a4)
    d33c:	ff868693          	addi	a3,a3,-8
    d340:	00870713          	addi	a4,a4,8
    d344:	00400613          	li	a2,4
    d348:	00c6e463          	bltu	a3,a2,d350 <__multf3+0x1308>
    d34c:	00072023          	sw	zero,0(a4)
    d350:	03012703          	lw	a4,48(sp)
    d354:	00f037b3          	snez	a5,a5
    d358:	00e7e7b3          	or	a5,a5,a4
    d35c:	02f12823          	sw	a5,48(sp)
    d360:	0077f713          	andi	a4,a5,7
    d364:	04070463          	beqz	a4,d3ac <__multf3+0x1364>
    d368:	00f7f713          	andi	a4,a5,15
    d36c:	00400693          	li	a3,4
    d370:	02d70e63          	beq	a4,a3,d3ac <__multf3+0x1364>
    d374:	03412703          	lw	a4,52(sp)
    d378:	00478793          	addi	a5,a5,4
    d37c:	02f12823          	sw	a5,48(sp)
    d380:	0047b793          	sltiu	a5,a5,4
    d384:	00f707b3          	add	a5,a4,a5
    d388:	02f12a23          	sw	a5,52(sp)
    d38c:	00e7b7b3          	sltu	a5,a5,a4
    d390:	03812703          	lw	a4,56(sp)
    d394:	00f707b3          	add	a5,a4,a5
    d398:	02f12c23          	sw	a5,56(sp)
    d39c:	00e7b7b3          	sltu	a5,a5,a4
    d3a0:	03c12703          	lw	a4,60(sp)
    d3a4:	00e787b3          	add	a5,a5,a4
    d3a8:	02f12e23          	sw	a5,60(sp)
    d3ac:	03c12703          	lw	a4,60(sp)
    d3b0:	000807b7          	lui	a5,0x80
    d3b4:	00e7f7b3          	and	a5,a5,a4
    d3b8:	04078263          	beqz	a5,d3fc <__multf3+0x13b4>
    d3bc:	02012e23          	sw	zero,60(sp)
    d3c0:	02012c23          	sw	zero,56(sp)
    d3c4:	02012a23          	sw	zero,52(sp)
    d3c8:	02012823          	sw	zero,48(sp)
    d3cc:	00100793          	li	a5,1
    d3d0:	a35ff06f          	j	ce04 <__multf3+0xdbc>
    d3d4:	0005a803          	lw	a6,0(a1)
    d3d8:	0045ae83          	lw	t4,4(a1)
    d3dc:	00458593          	addi	a1,a1,4
    d3e0:	00d85833          	srl	a6,a6,a3
    d3e4:	011e9eb3          	sll	t4,t4,a7
    d3e8:	01d86833          	or	a6,a6,t4
    d3ec:	010e2023          	sw	a6,0(t3)
    d3f0:	00130313          	addi	t1,t1,1
    d3f4:	004e0e13          	addi	t3,t3,4
    d3f8:	ef9ff06f          	j	d2f0 <__multf3+0x12a8>
    d3fc:	00c50693          	addi	a3,a0,12
    d400:	00052783          	lw	a5,0(a0)
    d404:	00452703          	lw	a4,4(a0)
    d408:	00450513          	addi	a0,a0,4
    d40c:	0037d793          	srli	a5,a5,0x3
    d410:	01d71713          	slli	a4,a4,0x1d
    d414:	00e7e7b3          	or	a5,a5,a4
    d418:	fef52e23          	sw	a5,-4(a0)
    d41c:	fea692e3          	bne	a3,a0,d400 <__multf3+0x13b8>
    d420:	03c12783          	lw	a5,60(sp)
    d424:	0037d793          	srli	a5,a5,0x3
    d428:	02f12e23          	sw	a5,60(sp)
    d42c:	00000793          	li	a5,0
    d430:	9d5ff06f          	j	ce04 <__multf3+0xdbc>
    d434:	03412703          	lw	a4,52(sp)
    d438:	03012783          	lw	a5,48(sp)
    d43c:	00e7e7b3          	or	a5,a5,a4
    d440:	03812703          	lw	a4,56(sp)
    d444:	00e7e7b3          	or	a5,a5,a4
    d448:	03c12703          	lw	a4,60(sp)
    d44c:	00e7e7b3          	or	a5,a5,a4
    d450:	fc078ee3          	beqz	a5,d42c <__multf3+0x13e4>
    d454:	d99ff06f          	j	d1ec <__multf3+0x11a4>
    d458:	000087b7          	lui	a5,0x8
    d45c:	02012e23          	sw	zero,60(sp)
    d460:	02012c23          	sw	zero,56(sp)
    d464:	02012a23          	sw	zero,52(sp)
    d468:	02012823          	sw	zero,48(sp)
    d46c:	fff78793          	addi	a5,a5,-1 # 7fff <_vfiprintf_r+0x17f>
    d470:	995ff06f          	j	ce04 <__multf3+0xdbc>

0000d474 <__subtf3>:
    d474:	f9010113          	addi	sp,sp,-112
    d478:	0085a783          	lw	a5,8(a1)
    d47c:	05512a23          	sw	s5,84(sp)
    d480:	00c5aa83          	lw	s5,12(a1)
    d484:	0045a703          	lw	a4,4(a1)
    d488:	05412c23          	sw	s4,88(sp)
    d48c:	00050a13          	mv	s4,a0
    d490:	0005a503          	lw	a0,0(a1)
    d494:	02f12c23          	sw	a5,56(sp)
    d498:	00f12c23          	sw	a5,24(sp)
    d49c:	010a9793          	slli	a5,s5,0x10
    d4a0:	06912223          	sw	s1,100(sp)
    d4a4:	0107d793          	srli	a5,a5,0x10
    d4a8:	001a9493          	slli	s1,s5,0x1
    d4ac:	00062803          	lw	a6,0(a2)
    d4b0:	00462583          	lw	a1,4(a2)
    d4b4:	00862683          	lw	a3,8(a2)
    d4b8:	05312e23          	sw	s3,92(sp)
    d4bc:	02a12823          	sw	a0,48(sp)
    d4c0:	00c62983          	lw	s3,12(a2)
    d4c4:	03512e23          	sw	s5,60(sp)
    d4c8:	00a12823          	sw	a0,16(sp)
    d4cc:	06112623          	sw	ra,108(sp)
    d4d0:	06812423          	sw	s0,104(sp)
    d4d4:	07212023          	sw	s2,96(sp)
    d4d8:	05612823          	sw	s6,80(sp)
    d4dc:	05712623          	sw	s7,76(sp)
    d4e0:	05812423          	sw	s8,72(sp)
    d4e4:	02e12a23          	sw	a4,52(sp)
    d4e8:	00e12a23          	sw	a4,20(sp)
    d4ec:	00f12e23          	sw	a5,28(sp)
    d4f0:	0114d493          	srli	s1,s1,0x11
    d4f4:	01fada93          	srli	s5,s5,0x1f
    d4f8:	01010513          	addi	a0,sp,16
    d4fc:	01c10613          	addi	a2,sp,28
    d500:	00062783          	lw	a5,0(a2)
    d504:	ffc62703          	lw	a4,-4(a2)
    d508:	ffc60613          	addi	a2,a2,-4
    d50c:	00379793          	slli	a5,a5,0x3
    d510:	01d75713          	srli	a4,a4,0x1d
    d514:	00e7e7b3          	or	a5,a5,a4
    d518:	00f62223          	sw	a5,4(a2)
    d51c:	fec512e3          	bne	a0,a2,d500 <__subtf3+0x8c>
    d520:	01012783          	lw	a5,16(sp)
    d524:	01099713          	slli	a4,s3,0x10
    d528:	00199b93          	slli	s7,s3,0x1
    d52c:	00379793          	slli	a5,a5,0x3
    d530:	01075713          	srli	a4,a4,0x10
    d534:	03012823          	sw	a6,48(sp)
    d538:	03312e23          	sw	s3,60(sp)
    d53c:	03012023          	sw	a6,32(sp)
    d540:	00f12823          	sw	a5,16(sp)
    d544:	02b12a23          	sw	a1,52(sp)
    d548:	02d12c23          	sw	a3,56(sp)
    d54c:	02b12223          	sw	a1,36(sp)
    d550:	02d12423          	sw	a3,40(sp)
    d554:	02e12623          	sw	a4,44(sp)
    d558:	011bdb93          	srli	s7,s7,0x11
    d55c:	01f9d993          	srli	s3,s3,0x1f
    d560:	02010813          	addi	a6,sp,32
    d564:	02c10893          	addi	a7,sp,44
    d568:	0008a703          	lw	a4,0(a7)
    d56c:	ffc8a683          	lw	a3,-4(a7)
    d570:	ffc88893          	addi	a7,a7,-4
    d574:	00371713          	slli	a4,a4,0x3
    d578:	01d6d693          	srli	a3,a3,0x1d
    d57c:	00d76733          	or	a4,a4,a3
    d580:	00e8a223          	sw	a4,4(a7)
    d584:	ff1812e3          	bne	a6,a7,d568 <__subtf3+0xf4>
    d588:	02012403          	lw	s0,32(sp)
    d58c:	00008e37          	lui	t3,0x8
    d590:	fffe0e13          	addi	t3,t3,-1 # 7fff <_vfiprintf_r+0x17f>
    d594:	00341413          	slli	s0,s0,0x3
    d598:	02812023          	sw	s0,32(sp)
    d59c:	417485b3          	sub	a1,s1,s7
    d5a0:	07cb9e63          	bne	s7,t3,d61c <__subtf3+0x1a8>
    d5a4:	02812683          	lw	a3,40(sp)
    d5a8:	02412703          	lw	a4,36(sp)
    d5ac:	00058313          	mv	t1,a1
    d5b0:	00d76733          	or	a4,a4,a3
    d5b4:	02c12683          	lw	a3,44(sp)
    d5b8:	00d76733          	or	a4,a4,a3
    d5bc:	00876733          	or	a4,a4,s0
    d5c0:	04070a63          	beqz	a4,d614 <__subtf3+0x1a0>
    d5c4:	333a9ce3          	bne	s5,s3,e0fc <__subtf3+0xc88>
    d5c8:	02412903          	lw	s2,36(sp)
    d5cc:	02812983          	lw	s3,40(sp)
    d5d0:	02c12b03          	lw	s6,44(sp)
    d5d4:	6c058663          	beqz	a1,dca0 <__subtf3+0x82c>
    d5d8:	409b85b3          	sub	a1,s7,s1
    d5dc:	50049463          	bnez	s1,dae4 <__subtf3+0x670>
    d5e0:	01412683          	lw	a3,20(sp)
    d5e4:	01812703          	lw	a4,24(sp)
    d5e8:	01c12883          	lw	a7,28(sp)
    d5ec:	00e6e833          	or	a6,a3,a4
    d5f0:	01186833          	or	a6,a6,a7
    d5f4:	00f86833          	or	a6,a6,a5
    d5f8:	46081a63          	bnez	a6,da6c <__subtf3+0x5f8>
    d5fc:	02812823          	sw	s0,48(sp)
    d600:	03212a23          	sw	s2,52(sp)
    d604:	03312c23          	sw	s3,56(sp)
    d608:	03612e23          	sw	s6,60(sp)
    d60c:	00058493          	mv	s1,a1
    d610:	0e00006f          	j	d6f0 <__subtf3+0x27c>
    d614:	0019c993          	xori	s3,s3,1
    d618:	fadff06f          	j	d5c4 <__subtf3+0x150>
    d61c:	0019c993          	xori	s3,s3,1
    d620:	00058313          	mv	t1,a1
    d624:	073a96e3          	bne	s5,s3,de90 <__subtf3+0xa1c>
    d628:	fab050e3          	blez	a1,d5c8 <__subtf3+0x154>
    d62c:	01412903          	lw	s2,20(sp)
    d630:	01812983          	lw	s3,24(sp)
    d634:	01c12b03          	lw	s6,28(sp)
    d638:	0a0b9263          	bnez	s7,d6dc <__subtf3+0x268>
    d63c:	02412683          	lw	a3,36(sp)
    d640:	02812703          	lw	a4,40(sp)
    d644:	02c12503          	lw	a0,44(sp)
    d648:	00e6e633          	or	a2,a3,a4
    d64c:	00a66633          	or	a2,a2,a0
    d650:	00866633          	or	a2,a2,s0
    d654:	00061663          	bnez	a2,d660 <__subtf3+0x1ec>
    d658:	02f12823          	sw	a5,48(sp)
    d65c:	fa5ff06f          	j	d600 <__subtf3+0x18c>
    d660:	fff58613          	addi	a2,a1,-1
    d664:	04061863          	bnez	a2,d6b4 <__subtf3+0x240>
    d668:	00878433          	add	s0,a5,s0
    d66c:	01268933          	add	s2,a3,s2
    d670:	02812823          	sw	s0,48(sp)
    d674:	00f43433          	sltu	s0,s0,a5
    d678:	00890433          	add	s0,s2,s0
    d67c:	02812a23          	sw	s0,52(sp)
    d680:	00d936b3          	sltu	a3,s2,a3
    d684:	01243433          	sltu	s0,s0,s2
    d688:	013709b3          	add	s3,a4,s3
    d68c:	0086e6b3          	or	a3,a3,s0
    d690:	00d986b3          	add	a3,s3,a3
    d694:	02d12c23          	sw	a3,56(sp)
    d698:	00e9b7b3          	sltu	a5,s3,a4
    d69c:	0136b6b3          	sltu	a3,a3,s3
    d6a0:	00d7e7b3          	or	a5,a5,a3
    d6a4:	01650533          	add	a0,a0,s6
    d6a8:	00a787b3          	add	a5,a5,a0
    d6ac:	00100493          	li	s1,1
    d6b0:	3040006f          	j	d9b4 <__subtf3+0x540>
    d6b4:	01c58463          	beq	a1,t3,d6bc <__subtf3+0x248>
    d6b8:	2580106f          	j	e910 <__subtf3+0x149c>
    d6bc:	02f12823          	sw	a5,48(sp)
    d6c0:	40c0006f          	j	dacc <__subtf3+0x658>
    d6c4:	00040793          	mv	a5,s0
    d6c8:	ff5ff06f          	j	d6bc <__subtf3+0x248>
    d6cc:	00068913          	mv	s2,a3
    d6d0:	00070993          	mv	s3,a4
    d6d4:	00060b13          	mv	s6,a2
    d6d8:	fe5ff06f          	j	d6bc <__subtf3+0x248>
    d6dc:	17c49c63          	bne	s1,t3,d854 <__subtf3+0x3e0>
    d6e0:	02f12823          	sw	a5,48(sp)
    d6e4:	03212a23          	sw	s2,52(sp)
    d6e8:	03312c23          	sw	s3,56(sp)
    d6ec:	03612e23          	sw	s6,60(sp)
    d6f0:	03012783          	lw	a5,48(sp)
    d6f4:	0077f713          	andi	a4,a5,7
    d6f8:	04070463          	beqz	a4,d740 <__subtf3+0x2cc>
    d6fc:	00f7f713          	andi	a4,a5,15
    d700:	00400693          	li	a3,4
    d704:	02d70e63          	beq	a4,a3,d740 <__subtf3+0x2cc>
    d708:	03412703          	lw	a4,52(sp)
    d70c:	00478793          	addi	a5,a5,4
    d710:	02f12823          	sw	a5,48(sp)
    d714:	0047b793          	sltiu	a5,a5,4
    d718:	00f707b3          	add	a5,a4,a5
    d71c:	02f12a23          	sw	a5,52(sp)
    d720:	00e7b7b3          	sltu	a5,a5,a4
    d724:	03812703          	lw	a4,56(sp)
    d728:	00f707b3          	add	a5,a4,a5
    d72c:	02f12c23          	sw	a5,56(sp)
    d730:	00e7b7b3          	sltu	a5,a5,a4
    d734:	03c12703          	lw	a4,60(sp)
    d738:	00e787b3          	add	a5,a5,a4
    d73c:	02f12e23          	sw	a5,60(sp)
    d740:	03c12783          	lw	a5,60(sp)
    d744:	00080737          	lui	a4,0x80
    d748:	00e7f733          	and	a4,a5,a4
    d74c:	02070463          	beqz	a4,d774 <__subtf3+0x300>
    d750:	00008737          	lui	a4,0x8
    d754:	00148493          	addi	s1,s1,1
    d758:	fff70713          	addi	a4,a4,-1 # 7fff <_vfiprintf_r+0x17f>
    d75c:	00e49463          	bne	s1,a4,d764 <__subtf3+0x2f0>
    d760:	19c0106f          	j	e8fc <__subtf3+0x1488>
    d764:	fff80737          	lui	a4,0xfff80
    d768:	fff70713          	addi	a4,a4,-1 # fff7ffff <__ctr0_io_space_begin+0xfff801ff>
    d76c:	00e7f7b3          	and	a5,a5,a4
    d770:	02f12e23          	sw	a5,60(sp)
    d774:	03010793          	addi	a5,sp,48
    d778:	03c10613          	addi	a2,sp,60
    d77c:	0007a703          	lw	a4,0(a5)
    d780:	0047a683          	lw	a3,4(a5)
    d784:	00478793          	addi	a5,a5,4
    d788:	00375713          	srli	a4,a4,0x3
    d78c:	01d69693          	slli	a3,a3,0x1d
    d790:	00d76733          	or	a4,a4,a3
    d794:	fee7ae23          	sw	a4,-4(a5)
    d798:	fef612e3          	bne	a2,a5,d77c <__subtf3+0x308>
    d79c:	03c12703          	lw	a4,60(sp)
    d7a0:	000086b7          	lui	a3,0x8
    d7a4:	fff68793          	addi	a5,a3,-1 # 7fff <_vfiprintf_r+0x17f>
    d7a8:	00375713          	srli	a4,a4,0x3
    d7ac:	02e12e23          	sw	a4,60(sp)
    d7b0:	02f49a63          	bne	s1,a5,d7e4 <__subtf3+0x370>
    d7b4:	03412603          	lw	a2,52(sp)
    d7b8:	03012783          	lw	a5,48(sp)
    d7bc:	00c7e7b3          	or	a5,a5,a2
    d7c0:	03812603          	lw	a2,56(sp)
    d7c4:	00c7e7b3          	or	a5,a5,a2
    d7c8:	00e7e7b3          	or	a5,a5,a4
    d7cc:	00078c63          	beqz	a5,d7e4 <__subtf3+0x370>
    d7d0:	02d12e23          	sw	a3,60(sp)
    d7d4:	02012c23          	sw	zero,56(sp)
    d7d8:	02012a23          	sw	zero,52(sp)
    d7dc:	02012823          	sw	zero,48(sp)
    d7e0:	00000a93          	li	s5,0
    d7e4:	03c12783          	lw	a5,60(sp)
    d7e8:	01149493          	slli	s1,s1,0x11
    d7ec:	0114d493          	srli	s1,s1,0x11
    d7f0:	00f11623          	sh	a5,12(sp)
    d7f4:	03012783          	lw	a5,48(sp)
    d7f8:	00fa9a93          	slli	s5,s5,0xf
    d7fc:	009aeab3          	or	s5,s5,s1
    d800:	00fa2023          	sw	a5,0(s4)
    d804:	03412783          	lw	a5,52(sp)
    d808:	01511723          	sh	s5,14(sp)
    d80c:	06c12083          	lw	ra,108(sp)
    d810:	00fa2223          	sw	a5,4(s4)
    d814:	03812783          	lw	a5,56(sp)
    d818:	06812403          	lw	s0,104(sp)
    d81c:	06412483          	lw	s1,100(sp)
    d820:	00fa2423          	sw	a5,8(s4)
    d824:	00c12783          	lw	a5,12(sp)
    d828:	06012903          	lw	s2,96(sp)
    d82c:	05c12983          	lw	s3,92(sp)
    d830:	00fa2623          	sw	a5,12(s4)
    d834:	05412a83          	lw	s5,84(sp)
    d838:	05012b03          	lw	s6,80(sp)
    d83c:	04c12b83          	lw	s7,76(sp)
    d840:	04812c03          	lw	s8,72(sp)
    d844:	000a0513          	mv	a0,s4
    d848:	05812a03          	lw	s4,88(sp)
    d84c:	07010113          	addi	sp,sp,112
    d850:	00008067          	ret
    d854:	02c12703          	lw	a4,44(sp)
    d858:	000806b7          	lui	a3,0x80
    d85c:	00d76733          	or	a4,a4,a3
    d860:	02e12623          	sw	a4,44(sp)
    d864:	07400713          	li	a4,116
    d868:	00b75463          	bge	a4,a1,d870 <__subtf3+0x3fc>
    d86c:	0b00106f          	j	e91c <__subtf3+0x14a8>
    d870:	00058613          	mv	a2,a1
    d874:	40565693          	srai	a3,a2,0x5
    d878:	00088513          	mv	a0,a7
    d87c:	01f67613          	andi	a2,a2,31
    d880:	00000713          	li	a4,0
    d884:	00000593          	li	a1,0
    d888:	02d59c63          	bne	a1,a3,d8c0 <__subtf3+0x44c>
    d88c:	00300593          	li	a1,3
    d890:	40d585b3          	sub	a1,a1,a3
    d894:	00269513          	slli	a0,a3,0x2
    d898:	02061e63          	bnez	a2,d8d4 <__subtf3+0x460>
    d89c:	00a88333          	add	t1,a7,a0
    d8a0:	00032303          	lw	t1,0(t1)
    d8a4:	00160613          	addi	a2,a2,1
    d8a8:	00488893          	addi	a7,a7,4
    d8ac:	fe68ae23          	sw	t1,-4(a7)
    d8b0:	fec5d6e3          	bge	a1,a2,d89c <__subtf3+0x428>
    d8b4:	00400613          	li	a2,4
    d8b8:	40d606b3          	sub	a3,a2,a3
    d8bc:	0600006f          	j	d91c <__subtf3+0x4a8>
    d8c0:	00052303          	lw	t1,0(a0)
    d8c4:	00158593          	addi	a1,a1,1
    d8c8:	00450513          	addi	a0,a0,4
    d8cc:	00676733          	or	a4,a4,t1
    d8d0:	fb9ff06f          	j	d888 <__subtf3+0x414>
    d8d4:	04050313          	addi	t1,a0,64
    d8d8:	00230333          	add	t1,t1,sp
    d8dc:	fe032303          	lw	t1,-32(t1)
    d8e0:	02000e13          	li	t3,32
    d8e4:	40ce0e33          	sub	t3,t3,a2
    d8e8:	01c31333          	sll	t1,t1,t3
    d8ec:	00676733          	or	a4,a4,t1
    d8f0:	00a80533          	add	a0,a6,a0
    d8f4:	00000e93          	li	t4,0
    d8f8:	14bec663          	blt	t4,a1,da44 <__subtf3+0x5d0>
    d8fc:	00400513          	li	a0,4
    d900:	40d506b3          	sub	a3,a0,a3
    d904:	02c12503          	lw	a0,44(sp)
    d908:	00259593          	slli	a1,a1,0x2
    d90c:	04058593          	addi	a1,a1,64
    d910:	002585b3          	add	a1,a1,sp
    d914:	00c55633          	srl	a2,a0,a2
    d918:	fec5a023          	sw	a2,-32(a1)
    d91c:	00400613          	li	a2,4
    d920:	40d60633          	sub	a2,a2,a3
    d924:	00261613          	slli	a2,a2,0x2
    d928:	00269693          	slli	a3,a3,0x2
    d92c:	00800593          	li	a1,8
    d930:	00d806b3          	add	a3,a6,a3
    d934:	00b66a63          	bltu	a2,a1,d948 <__subtf3+0x4d4>
    d938:	0006a023          	sw	zero,0(a3) # 80000 <__crt0_copy_data_src_begin+0x70280>
    d93c:	0006a223          	sw	zero,4(a3)
    d940:	ff860613          	addi	a2,a2,-8
    d944:	00868693          	addi	a3,a3,8
    d948:	00400593          	li	a1,4
    d94c:	00b66463          	bltu	a2,a1,d954 <__subtf3+0x4e0>
    d950:	0006a023          	sw	zero,0(a3)
    d954:	02012683          	lw	a3,32(sp)
    d958:	00e03733          	snez	a4,a4
    d95c:	00d76733          	or	a4,a4,a3
    d960:	02412683          	lw	a3,36(sp)
    d964:	02e12023          	sw	a4,32(sp)
    d968:	00e78733          	add	a4,a5,a4
    d96c:	01268933          	add	s2,a3,s2
    d970:	02e12823          	sw	a4,48(sp)
    d974:	00f73733          	sltu	a4,a4,a5
    d978:	02812783          	lw	a5,40(sp)
    d97c:	00e90733          	add	a4,s2,a4
    d980:	02e12a23          	sw	a4,52(sp)
    d984:	00d936b3          	sltu	a3,s2,a3
    d988:	01273733          	sltu	a4,a4,s2
    d98c:	013789b3          	add	s3,a5,s3
    d990:	00e6e733          	or	a4,a3,a4
    d994:	00e98733          	add	a4,s3,a4
    d998:	02e12c23          	sw	a4,56(sp)
    d99c:	00f9b7b3          	sltu	a5,s3,a5
    d9a0:	01373733          	sltu	a4,a4,s3
    d9a4:	00e7e7b3          	or	a5,a5,a4
    d9a8:	02c12703          	lw	a4,44(sp)
    d9ac:	00eb0733          	add	a4,s6,a4
    d9b0:	00e787b3          	add	a5,a5,a4
    d9b4:	00080737          	lui	a4,0x80
    d9b8:	02f12e23          	sw	a5,60(sp)
    d9bc:	00e7f733          	and	a4,a5,a4
    d9c0:	d20708e3          	beqz	a4,d6f0 <__subtf3+0x27c>
    d9c4:	fff80737          	lui	a4,0xfff80
    d9c8:	fff70713          	addi	a4,a4,-1 # fff7ffff <__ctr0_io_space_begin+0xfff801ff>
    d9cc:	00e7f7b3          	and	a5,a5,a4
    d9d0:	02f12e23          	sw	a5,60(sp)
    d9d4:	03012783          	lw	a5,48(sp)
    d9d8:	00148493          	addi	s1,s1,1
    d9dc:	03c10593          	addi	a1,sp,60
    d9e0:	01f79713          	slli	a4,a5,0x1f
    d9e4:	03010793          	addi	a5,sp,48
    d9e8:	0007a683          	lw	a3,0(a5)
    d9ec:	0047a603          	lw	a2,4(a5)
    d9f0:	00478793          	addi	a5,a5,4
    d9f4:	0016d693          	srli	a3,a3,0x1
    d9f8:	01f61613          	slli	a2,a2,0x1f
    d9fc:	00c6e6b3          	or	a3,a3,a2
    da00:	fed7ae23          	sw	a3,-4(a5)
    da04:	fef592e3          	bne	a1,a5,d9e8 <__subtf3+0x574>
    da08:	03c12783          	lw	a5,60(sp)
    da0c:	0017d793          	srli	a5,a5,0x1
    da10:	02f12e23          	sw	a5,60(sp)
    da14:	00e037b3          	snez	a5,a4
    da18:	03012703          	lw	a4,48(sp)
    da1c:	00f767b3          	or	a5,a4,a5
    da20:	02f12823          	sw	a5,48(sp)
    da24:	000087b7          	lui	a5,0x8
    da28:	fff78793          	addi	a5,a5,-1 # 7fff <_vfiprintf_r+0x17f>
    da2c:	ccf492e3          	bne	s1,a5,d6f0 <__subtf3+0x27c>
    da30:	02012e23          	sw	zero,60(sp)
    da34:	02012c23          	sw	zero,56(sp)
    da38:	02012a23          	sw	zero,52(sp)
    da3c:	02012823          	sw	zero,48(sp)
    da40:	cb1ff06f          	j	d6f0 <__subtf3+0x27c>
    da44:	00052303          	lw	t1,0(a0)
    da48:	00452f03          	lw	t5,4(a0)
    da4c:	00450513          	addi	a0,a0,4
    da50:	00c35333          	srl	t1,t1,a2
    da54:	01cf1f33          	sll	t5,t5,t3
    da58:	01e36333          	or	t1,t1,t5
    da5c:	0068a023          	sw	t1,0(a7)
    da60:	001e8e93          	addi	t4,t4,1
    da64:	00488893          	addi	a7,a7,4
    da68:	e91ff06f          	j	d8f8 <__subtf3+0x484>
    da6c:	fff58813          	addi	a6,a1,-1
    da70:	04081663          	bnez	a6,dabc <__subtf3+0x648>
    da74:	00878433          	add	s0,a5,s0
    da78:	01268933          	add	s2,a3,s2
    da7c:	02812823          	sw	s0,48(sp)
    da80:	00f43433          	sltu	s0,s0,a5
    da84:	00890433          	add	s0,s2,s0
    da88:	02812a23          	sw	s0,52(sp)
    da8c:	00d936b3          	sltu	a3,s2,a3
    da90:	01243433          	sltu	s0,s0,s2
    da94:	013709b3          	add	s3,a4,s3
    da98:	0086e6b3          	or	a3,a3,s0
    da9c:	00d986b3          	add	a3,s3,a3
    daa0:	00e9b7b3          	sltu	a5,s3,a4
    daa4:	02d12c23          	sw	a3,56(sp)
    daa8:	0136b6b3          	sltu	a3,a3,s3
    daac:	00d7e7b3          	or	a5,a5,a3
    dab0:	01688733          	add	a4,a7,s6
    dab4:	00e787b3          	add	a5,a5,a4
    dab8:	bf5ff06f          	j	d6ac <__subtf3+0x238>
    dabc:	000087b7          	lui	a5,0x8
    dac0:	fff78793          	addi	a5,a5,-1 # 7fff <_vfiprintf_r+0x17f>
    dac4:	66f596e3          	bne	a1,a5,e930 <__subtf3+0x14bc>
    dac8:	02812823          	sw	s0,48(sp)
    dacc:	03212a23          	sw	s2,52(sp)
    dad0:	03312c23          	sw	s3,56(sp)
    dad4:	03612e23          	sw	s6,60(sp)
    dad8:	3ac0006f          	j	de84 <__subtf3+0xa10>
    dadc:	00078413          	mv	s0,a5
    dae0:	fe9ff06f          	j	dac8 <__subtf3+0x654>
    dae4:	000087b7          	lui	a5,0x8
    dae8:	fff78793          	addi	a5,a5,-1 # 7fff <_vfiprintf_r+0x17f>
    daec:	fcfb8ee3          	beq	s7,a5,dac8 <__subtf3+0x654>
    daf0:	01c12783          	lw	a5,28(sp)
    daf4:	00080737          	lui	a4,0x80
    daf8:	00e7e7b3          	or	a5,a5,a4
    dafc:	00f12e23          	sw	a5,28(sp)
    db00:	07400793          	li	a5,116
    db04:	62b7cae3          	blt	a5,a1,e938 <__subtf3+0x14c4>
    db08:	00058813          	mv	a6,a1
    db0c:	41f85713          	srai	a4,a6,0x1f
    db10:	01f77713          	andi	a4,a4,31
    db14:	01070733          	add	a4,a4,a6
    db18:	40575713          	srai	a4,a4,0x5
    db1c:	00060693          	mv	a3,a2
    db20:	00000493          	li	s1,0
    db24:	00000793          	li	a5,0
    db28:	02e7ce63          	blt	a5,a4,db64 <__subtf3+0x6f0>
    db2c:	00300793          	li	a5,3
    db30:	01f87893          	andi	a7,a6,31
    db34:	40e78333          	sub	t1,a5,a4
    db38:	00271693          	slli	a3,a4,0x2
    db3c:	02089e63          	bnez	a7,db78 <__subtf3+0x704>
    db40:	00d607b3          	add	a5,a2,a3
    db44:	0007a783          	lw	a5,0(a5)
    db48:	00188893          	addi	a7,a7,1
    db4c:	00460613          	addi	a2,a2,4
    db50:	fef62e23          	sw	a5,-4(a2)
    db54:	ff1356e3          	bge	t1,a7,db40 <__subtf3+0x6cc>
    db58:	00400793          	li	a5,4
    db5c:	40e78733          	sub	a4,a5,a4
    db60:	0900006f          	j	dbf0 <__subtf3+0x77c>
    db64:	0006a583          	lw	a1,0(a3)
    db68:	00178793          	addi	a5,a5,1
    db6c:	00468693          	addi	a3,a3,4
    db70:	00b4e4b3          	or	s1,s1,a1
    db74:	fb5ff06f          	j	db28 <__subtf3+0x6b4>
    db78:	800007b7          	lui	a5,0x80000
    db7c:	01f78793          	addi	a5,a5,31 # 8000001f <__ctr0_io_space_begin+0x8000021f>
    db80:	00f877b3          	and	a5,a6,a5
    db84:	0007d863          	bgez	a5,db94 <__subtf3+0x720>
    db88:	fff78793          	addi	a5,a5,-1
    db8c:	fe07e793          	ori	a5,a5,-32
    db90:	00178793          	addi	a5,a5,1
    db94:	02000813          	li	a6,32
    db98:	40f80833          	sub	a6,a6,a5
    db9c:	00070593          	mv	a1,a4
    dba0:	00075463          	bgez	a4,dba8 <__subtf3+0x734>
    dba4:	00000593          	li	a1,0
    dba8:	00259593          	slli	a1,a1,0x2
    dbac:	04058793          	addi	a5,a1,64
    dbb0:	002785b3          	add	a1,a5,sp
    dbb4:	fd05a783          	lw	a5,-48(a1)
    dbb8:	00d506b3          	add	a3,a0,a3
    dbbc:	010797b3          	sll	a5,a5,a6
    dbc0:	00f4e4b3          	or	s1,s1,a5
    dbc4:	00000793          	li	a5,0
    dbc8:	00468693          	addi	a3,a3,4
    dbcc:	0a67c863          	blt	a5,t1,dc7c <__subtf3+0x808>
    dbd0:	01c12683          	lw	a3,28(sp)
    dbd4:	00400793          	li	a5,4
    dbd8:	40e78733          	sub	a4,a5,a4
    dbdc:	00231793          	slli	a5,t1,0x2
    dbe0:	04078793          	addi	a5,a5,64
    dbe4:	002787b3          	add	a5,a5,sp
    dbe8:	0116d6b3          	srl	a3,a3,a7
    dbec:	fcd7a823          	sw	a3,-48(a5)
    dbf0:	00400793          	li	a5,4
    dbf4:	00000613          	li	a2,0
    dbf8:	00e7c663          	blt	a5,a4,dc04 <__subtf3+0x790>
    dbfc:	40e787b3          	sub	a5,a5,a4
    dc00:	00279613          	slli	a2,a5,0x2
    dc04:	00271713          	slli	a4,a4,0x2
    dc08:	00e50533          	add	a0,a0,a4
    dc0c:	00000593          	li	a1,0
    dc10:	b4df90ef          	jal	ra,775c <memset>
    dc14:	01012703          	lw	a4,16(sp)
    dc18:	009037b3          	snez	a5,s1
    dc1c:	00e7e7b3          	or	a5,a5,a4
    dc20:	01412683          	lw	a3,20(sp)
    dc24:	00f12823          	sw	a5,16(sp)
    dc28:	00f407b3          	add	a5,s0,a5
    dc2c:	01268933          	add	s2,a3,s2
    dc30:	02f12823          	sw	a5,48(sp)
    dc34:	0087b7b3          	sltu	a5,a5,s0
    dc38:	00f90733          	add	a4,s2,a5
    dc3c:	01812783          	lw	a5,24(sp)
    dc40:	02e12a23          	sw	a4,52(sp)
    dc44:	00d936b3          	sltu	a3,s2,a3
    dc48:	01273733          	sltu	a4,a4,s2
    dc4c:	013789b3          	add	s3,a5,s3
    dc50:	00e6e733          	or	a4,a3,a4
    dc54:	00e98733          	add	a4,s3,a4
    dc58:	02e12c23          	sw	a4,56(sp)
    dc5c:	00f9b7b3          	sltu	a5,s3,a5
    dc60:	01373733          	sltu	a4,a4,s3
    dc64:	00e7e7b3          	or	a5,a5,a4
    dc68:	01c12703          	lw	a4,28(sp)
    dc6c:	000b8493          	mv	s1,s7
    dc70:	00eb0733          	add	a4,s6,a4
    dc74:	00e787b3          	add	a5,a5,a4
    dc78:	d3dff06f          	j	d9b4 <__subtf3+0x540>
    dc7c:	ffc6a583          	lw	a1,-4(a3)
    dc80:	0006ae03          	lw	t3,0(a3)
    dc84:	00178793          	addi	a5,a5,1
    dc88:	0115d5b3          	srl	a1,a1,a7
    dc8c:	010e1e33          	sll	t3,t3,a6
    dc90:	01c5e5b3          	or	a1,a1,t3
    dc94:	00b62023          	sw	a1,0(a2)
    dc98:	00460613          	addi	a2,a2,4
    dc9c:	f2dff06f          	j	dbc8 <__subtf3+0x754>
    dca0:	00008337          	lui	t1,0x8
    dca4:	00148813          	addi	a6,s1,1
    dca8:	ffe30893          	addi	a7,t1,-2 # 7ffe <_vfiprintf_r+0x17e>
    dcac:	011878b3          	and	a7,a6,a7
    dcb0:	01412683          	lw	a3,20(sp)
    dcb4:	01812703          	lw	a4,24(sp)
    dcb8:	01c12603          	lw	a2,28(sp)
    dcbc:	03010593          	addi	a1,sp,48
    dcc0:	03c10513          	addi	a0,sp,60
    dcc4:	12089263          	bnez	a7,dde8 <__subtf3+0x974>
    dcc8:	00e6e833          	or	a6,a3,a4
    dccc:	00c86833          	or	a6,a6,a2
    dcd0:	00f86833          	or	a6,a6,a5
    dcd4:	0a049a63          	bnez	s1,dd88 <__subtf3+0x914>
    dcd8:	00081e63          	bnez	a6,dcf4 <__subtf3+0x880>
    dcdc:	02812823          	sw	s0,48(sp)
    dce0:	03212a23          	sw	s2,52(sp)
    dce4:	03312c23          	sw	s3,56(sp)
    dce8:	03612e23          	sw	s6,60(sp)
    dcec:	00000493          	li	s1,0
    dcf0:	a01ff06f          	j	d6f0 <__subtf3+0x27c>
    dcf4:	013965b3          	or	a1,s2,s3
    dcf8:	0165e5b3          	or	a1,a1,s6
    dcfc:	0085e5b3          	or	a1,a1,s0
    dd00:	00059c63          	bnez	a1,dd18 <__subtf3+0x8a4>
    dd04:	02f12823          	sw	a5,48(sp)
    dd08:	02d12a23          	sw	a3,52(sp)
    dd0c:	02e12c23          	sw	a4,56(sp)
    dd10:	02c12e23          	sw	a2,60(sp)
    dd14:	9ddff06f          	j	d6f0 <__subtf3+0x27c>
    dd18:	00878433          	add	s0,a5,s0
    dd1c:	01268933          	add	s2,a3,s2
    dd20:	02812823          	sw	s0,48(sp)
    dd24:	00f43433          	sltu	s0,s0,a5
    dd28:	00890433          	add	s0,s2,s0
    dd2c:	02812a23          	sw	s0,52(sp)
    dd30:	00d936b3          	sltu	a3,s2,a3
    dd34:	01243433          	sltu	s0,s0,s2
    dd38:	013709b3          	add	s3,a4,s3
    dd3c:	0086e6b3          	or	a3,a3,s0
    dd40:	00d986b3          	add	a3,s3,a3
    dd44:	00e9b7b3          	sltu	a5,s3,a4
    dd48:	02d12c23          	sw	a3,56(sp)
    dd4c:	0136b6b3          	sltu	a3,a3,s3
    dd50:	00d7e7b3          	or	a5,a5,a3
    dd54:	01660633          	add	a2,a2,s6
    dd58:	00c787b3          	add	a5,a5,a2
    dd5c:	00080737          	lui	a4,0x80
    dd60:	00e7f733          	and	a4,a5,a4
    dd64:	00071663          	bnez	a4,dd70 <__subtf3+0x8fc>
    dd68:	02f12e23          	sw	a5,60(sp)
    dd6c:	f81ff06f          	j	dcec <__subtf3+0x878>
    dd70:	fff80737          	lui	a4,0xfff80
    dd74:	fff70713          	addi	a4,a4,-1 # fff7ffff <__ctr0_io_space_begin+0xfff801ff>
    dd78:	00e7f7b3          	and	a5,a5,a4
    dd7c:	02f12e23          	sw	a5,60(sp)
    dd80:	00100493          	li	s1,1
    dd84:	96dff06f          	j	d6f0 <__subtf3+0x27c>
    dd88:	92080ee3          	beqz	a6,d6c4 <__subtf3+0x250>
    dd8c:	01396933          	or	s2,s2,s3
    dd90:	01696933          	or	s2,s2,s6
    dd94:	00896933          	or	s2,s2,s0
    dd98:	92090ae3          	beqz	s2,d6cc <__subtf3+0x258>
    dd9c:	02612e23          	sw	t1,60(sp)
    dda0:	02012c23          	sw	zero,56(sp)
    dda4:	02012a23          	sw	zero,52(sp)
    dda8:	02012823          	sw	zero,48(sp)
    ddac:	00050793          	mv	a5,a0
    ddb0:	0007a703          	lw	a4,0(a5)
    ddb4:	ffc7a683          	lw	a3,-4(a5)
    ddb8:	ffc78793          	addi	a5,a5,-4
    ddbc:	00371713          	slli	a4,a4,0x3
    ddc0:	01d6d693          	srli	a3,a3,0x1d
    ddc4:	00d76733          	or	a4,a4,a3
    ddc8:	00e7a223          	sw	a4,4(a5)
    ddcc:	fef592e3          	bne	a1,a5,ddb0 <__subtf3+0x93c>
    ddd0:	03012783          	lw	a5,48(sp)
    ddd4:	000084b7          	lui	s1,0x8
    ddd8:	fff48493          	addi	s1,s1,-1 # 7fff <_vfiprintf_r+0x17f>
    dddc:	00379793          	slli	a5,a5,0x3
    dde0:	02f12823          	sw	a5,48(sp)
    dde4:	60c0006f          	j	e3f0 <__subtf3+0xf7c>
    dde8:	00878433          	add	s0,a5,s0
    ddec:	01268933          	add	s2,a3,s2
    ddf0:	02812823          	sw	s0,48(sp)
    ddf4:	00f43433          	sltu	s0,s0,a5
    ddf8:	00890433          	add	s0,s2,s0
    ddfc:	02812a23          	sw	s0,52(sp)
    de00:	00d937b3          	sltu	a5,s2,a3
    de04:	01243433          	sltu	s0,s0,s2
    de08:	013709b3          	add	s3,a4,s3
    de0c:	0087e7b3          	or	a5,a5,s0
    de10:	00f987b3          	add	a5,s3,a5
    de14:	02f12c23          	sw	a5,56(sp)
    de18:	00e9b733          	sltu	a4,s3,a4
    de1c:	0137b7b3          	sltu	a5,a5,s3
    de20:	00f767b3          	or	a5,a4,a5
    de24:	01660633          	add	a2,a2,s6
    de28:	00c787b3          	add	a5,a5,a2
    de2c:	02f12e23          	sw	a5,60(sp)
    de30:	00058793          	mv	a5,a1
    de34:	0007a703          	lw	a4,0(a5)
    de38:	0047a683          	lw	a3,4(a5)
    de3c:	00478793          	addi	a5,a5,4
    de40:	00175713          	srli	a4,a4,0x1
    de44:	01f69693          	slli	a3,a3,0x1f
    de48:	00d76733          	or	a4,a4,a3
    de4c:	fee7ae23          	sw	a4,-4(a5)
    de50:	fef512e3          	bne	a0,a5,de34 <__subtf3+0x9c0>
    de54:	00008737          	lui	a4,0x8
    de58:	fff70713          	addi	a4,a4,-1 # 7fff <_vfiprintf_r+0x17f>
    de5c:	03c12783          	lw	a5,60(sp)
    de60:	00e80a63          	beq	a6,a4,de74 <__subtf3+0xa00>
    de64:	0017d793          	srli	a5,a5,0x1
    de68:	02f12e23          	sw	a5,60(sp)
    de6c:	00080493          	mv	s1,a6
    de70:	881ff06f          	j	d6f0 <__subtf3+0x27c>
    de74:	02012e23          	sw	zero,60(sp)
    de78:	02012c23          	sw	zero,56(sp)
    de7c:	02012a23          	sw	zero,52(sp)
    de80:	02012823          	sw	zero,48(sp)
    de84:	000084b7          	lui	s1,0x8
    de88:	fff48493          	addi	s1,s1,-1 # 7fff <_vfiprintf_r+0x17f>
    de8c:	865ff06f          	j	d6f0 <__subtf3+0x27c>
    de90:	26b05663          	blez	a1,e0fc <__subtf3+0xc88>
    de94:	01412903          	lw	s2,20(sp)
    de98:	01812983          	lw	s3,24(sp)
    de9c:	01c12b03          	lw	s6,28(sp)
    dea0:	080b9e63          	bnez	s7,df3c <__subtf3+0xac8>
    dea4:	02412e83          	lw	t4,36(sp)
    dea8:	02812303          	lw	t1,40(sp)
    deac:	02c12683          	lw	a3,44(sp)
    deb0:	006ee733          	or	a4,t4,t1
    deb4:	00d76733          	or	a4,a4,a3
    deb8:	00876733          	or	a4,a4,s0
    debc:	f8070e63          	beqz	a4,d658 <__subtf3+0x1e4>
    dec0:	fff58513          	addi	a0,a1,-1
    dec4:	04051c63          	bnez	a0,df1c <__subtf3+0xaa8>
    dec8:	41d90633          	sub	a2,s2,t4
    decc:	40878733          	sub	a4,a5,s0
    ded0:	00c938b3          	sltu	a7,s2,a2
    ded4:	00e7b5b3          	sltu	a1,a5,a4
    ded8:	40b60633          	sub	a2,a2,a1
    dedc:	00088e13          	mv	t3,a7
    dee0:	406985b3          	sub	a1,s3,t1
    dee4:	0069b833          	sltu	a6,s3,t1
    dee8:	00e7fc63          	bgeu	a5,a4,df00 <__subtf3+0xa8c>
    deec:	012e9a63          	bne	t4,s2,df00 <__subtf3+0xa8c>
    def0:	fff58593          	addi	a1,a1,-1
    def4:	41330333          	sub	t1,t1,s3
    def8:	00133513          	seqz	a0,t1
    defc:	00c0006f          	j	df08 <__subtf3+0xa94>
    df00:	41c585b3          	sub	a1,a1,t3
    df04:	fe0898e3          	bnez	a7,def4 <__subtf3+0xa80>
    df08:	40db07b3          	sub	a5,s6,a3
    df0c:	010566b3          	or	a3,a0,a6
    df10:	40d787b3          	sub	a5,a5,a3
    df14:	00100493          	li	s1,1
    df18:	1b80006f          	j	e0d0 <__subtf3+0xc5c>
    df1c:	fbc58063          	beq	a1,t3,d6bc <__subtf3+0x248>
    df20:	07400713          	li	a4,116
    df24:	02a75c63          	bge	a4,a0,df5c <__subtf3+0xae8>
    df28:	02012623          	sw	zero,44(sp)
    df2c:	02012423          	sw	zero,40(sp)
    df30:	02012223          	sw	zero,36(sp)
    df34:	00100713          	li	a4,1
    df38:	1100006f          	j	e048 <__subtf3+0xbd4>
    df3c:	bbc480e3          	beq	s1,t3,dadc <__subtf3+0x668>
    df40:	02c12703          	lw	a4,44(sp)
    df44:	000806b7          	lui	a3,0x80
    df48:	00d76733          	or	a4,a4,a3
    df4c:	02e12623          	sw	a4,44(sp)
    df50:	07400713          	li	a4,116
    df54:	fcb74ae3          	blt	a4,a1,df28 <__subtf3+0xab4>
    df58:	00058513          	mv	a0,a1
    df5c:	40555693          	srai	a3,a0,0x5
    df60:	00088593          	mv	a1,a7
    df64:	01f57513          	andi	a0,a0,31
    df68:	00000713          	li	a4,0
    df6c:	00000613          	li	a2,0
    df70:	02d61c63          	bne	a2,a3,dfa8 <__subtf3+0xb34>
    df74:	00300613          	li	a2,3
    df78:	40d60633          	sub	a2,a2,a3
    df7c:	00269593          	slli	a1,a3,0x2
    df80:	02051e63          	bnez	a0,dfbc <__subtf3+0xb48>
    df84:	00b88333          	add	t1,a7,a1
    df88:	00032303          	lw	t1,0(t1)
    df8c:	00150513          	addi	a0,a0,1
    df90:	00488893          	addi	a7,a7,4
    df94:	fe68ae23          	sw	t1,-4(a7)
    df98:	fea656e3          	bge	a2,a0,df84 <__subtf3+0xb10>
    df9c:	00400613          	li	a2,4
    dfa0:	40d606b3          	sub	a3,a2,a3
    dfa4:	0600006f          	j	e004 <__subtf3+0xb90>
    dfa8:	0005a303          	lw	t1,0(a1)
    dfac:	00160613          	addi	a2,a2,1
    dfb0:	00458593          	addi	a1,a1,4
    dfb4:	00676733          	or	a4,a4,t1
    dfb8:	fb9ff06f          	j	df70 <__subtf3+0xafc>
    dfbc:	04058313          	addi	t1,a1,64
    dfc0:	00230333          	add	t1,t1,sp
    dfc4:	fe032303          	lw	t1,-32(t1)
    dfc8:	02000e13          	li	t3,32
    dfcc:	40ae0e33          	sub	t3,t3,a0
    dfd0:	01c31333          	sll	t1,t1,t3
    dfd4:	00676733          	or	a4,a4,t1
    dfd8:	00b805b3          	add	a1,a6,a1
    dfdc:	00000e93          	li	t4,0
    dfe0:	0acec663          	blt	t4,a2,e08c <__subtf3+0xc18>
    dfe4:	00400593          	li	a1,4
    dfe8:	40d586b3          	sub	a3,a1,a3
    dfec:	02c12583          	lw	a1,44(sp)
    dff0:	00261613          	slli	a2,a2,0x2
    dff4:	04060613          	addi	a2,a2,64
    dff8:	00260633          	add	a2,a2,sp
    dffc:	00a5d5b3          	srl	a1,a1,a0
    e000:	feb62023          	sw	a1,-32(a2)
    e004:	00400613          	li	a2,4
    e008:	40d60633          	sub	a2,a2,a3
    e00c:	00261613          	slli	a2,a2,0x2
    e010:	00269693          	slli	a3,a3,0x2
    e014:	00800593          	li	a1,8
    e018:	00d806b3          	add	a3,a6,a3
    e01c:	00b66a63          	bltu	a2,a1,e030 <__subtf3+0xbbc>
    e020:	0006a023          	sw	zero,0(a3) # 80000 <__crt0_copy_data_src_begin+0x70280>
    e024:	0006a223          	sw	zero,4(a3)
    e028:	ff860613          	addi	a2,a2,-8
    e02c:	00868693          	addi	a3,a3,8
    e030:	00400593          	li	a1,4
    e034:	00b66463          	bltu	a2,a1,e03c <__subtf3+0xbc8>
    e038:	0006a023          	sw	zero,0(a3)
    e03c:	02012683          	lw	a3,32(sp)
    e040:	00e03733          	snez	a4,a4
    e044:	00d76733          	or	a4,a4,a3
    e048:	02412503          	lw	a0,36(sp)
    e04c:	02e12023          	sw	a4,32(sp)
    e050:	40e78733          	sub	a4,a5,a4
    e054:	40a90633          	sub	a2,s2,a0
    e058:	00e7b6b3          	sltu	a3,a5,a4
    e05c:	00c938b3          	sltu	a7,s2,a2
    e060:	40d60633          	sub	a2,a2,a3
    e064:	02812683          	lw	a3,40(sp)
    e068:	00088313          	mv	t1,a7
    e06c:	40d985b3          	sub	a1,s3,a3
    e070:	00d9b833          	sltu	a6,s3,a3
    e074:	04e7f063          	bgeu	a5,a4,e0b4 <__subtf3+0xc40>
    e078:	03251e63          	bne	a0,s2,e0b4 <__subtf3+0xc40>
    e07c:	fff58593          	addi	a1,a1,-1
    e080:	413686b3          	sub	a3,a3,s3
    e084:	0016b513          	seqz	a0,a3
    e088:	0380006f          	j	e0c0 <__subtf3+0xc4c>
    e08c:	0005a303          	lw	t1,0(a1)
    e090:	0045af03          	lw	t5,4(a1)
    e094:	00458593          	addi	a1,a1,4
    e098:	00a35333          	srl	t1,t1,a0
    e09c:	01cf1f33          	sll	t5,t5,t3
    e0a0:	01e36333          	or	t1,t1,t5
    e0a4:	0068a023          	sw	t1,0(a7)
    e0a8:	001e8e93          	addi	t4,t4,1
    e0ac:	00488893          	addi	a7,a7,4
    e0b0:	f31ff06f          	j	dfe0 <__subtf3+0xb6c>
    e0b4:	406585b3          	sub	a1,a1,t1
    e0b8:	00000513          	li	a0,0
    e0bc:	fc0892e3          	bnez	a7,e080 <__subtf3+0xc0c>
    e0c0:	02c12783          	lw	a5,44(sp)
    e0c4:	01056533          	or	a0,a0,a6
    e0c8:	40fb07b3          	sub	a5,s6,a5
    e0cc:	40a787b3          	sub	a5,a5,a0
    e0d0:	02e12823          	sw	a4,48(sp)
    e0d4:	00080737          	lui	a4,0x80
    e0d8:	02f12e23          	sw	a5,60(sp)
    e0dc:	02b12c23          	sw	a1,56(sp)
    e0e0:	02c12a23          	sw	a2,52(sp)
    e0e4:	00e7f6b3          	and	a3,a5,a4
    e0e8:	e0068463          	beqz	a3,d6f0 <__subtf3+0x27c>
    e0ec:	fff70713          	addi	a4,a4,-1 # 7ffff <__crt0_copy_data_src_begin+0x7027f>
    e0f0:	00e7f7b3          	and	a5,a5,a4
    e0f4:	02f12e23          	sw	a5,60(sp)
    e0f8:	5680006f          	j	e660 <__subtf3+0x11ec>
    e0fc:	02412903          	lw	s2,36(sp)
    e100:	02812c03          	lw	s8,40(sp)
    e104:	02c12b03          	lw	s6,44(sp)
    e108:	28058863          	beqz	a1,e398 <__subtf3+0xf24>
    e10c:	409b8733          	sub	a4,s7,s1
    e110:	0a049e63          	bnez	s1,e1cc <__subtf3+0xd58>
    e114:	01412303          	lw	t1,20(sp)
    e118:	01812803          	lw	a6,24(sp)
    e11c:	01c12683          	lw	a3,28(sp)
    e120:	010365b3          	or	a1,t1,a6
    e124:	00d5e5b3          	or	a1,a1,a3
    e128:	00f5e5b3          	or	a1,a1,a5
    e12c:	02059063          	bnez	a1,e14c <__subtf3+0xcd8>
    e130:	02812823          	sw	s0,48(sp)
    e134:	03212a23          	sw	s2,52(sp)
    e138:	03812c23          	sw	s8,56(sp)
    e13c:	03612e23          	sw	s6,60(sp)
    e140:	00070493          	mv	s1,a4
    e144:	00098a93          	mv	s5,s3
    e148:	da8ff06f          	j	d6f0 <__subtf3+0x27c>
    e14c:	fff70893          	addi	a7,a4,-1
    e150:	04089c63          	bnez	a7,e1a8 <__subtf3+0xd34>
    e154:	40f40733          	sub	a4,s0,a5
    e158:	40690633          	sub	a2,s2,t1
    e15c:	00c937b3          	sltu	a5,s2,a2
    e160:	00e435b3          	sltu	a1,s0,a4
    e164:	40b60633          	sub	a2,a2,a1
    e168:	00078e13          	mv	t3,a5
    e16c:	410c05b3          	sub	a1,s8,a6
    e170:	010c3533          	sltu	a0,s8,a6
    e174:	00e47c63          	bgeu	s0,a4,e18c <__subtf3+0xd18>
    e178:	01231a63          	bne	t1,s2,e18c <__subtf3+0xd18>
    e17c:	fff58593          	addi	a1,a1,-1
    e180:	41880833          	sub	a6,a6,s8
    e184:	00183893          	seqz	a7,a6
    e188:	00c0006f          	j	e194 <__subtf3+0xd20>
    e18c:	41c585b3          	sub	a1,a1,t3
    e190:	fe0798e3          	bnez	a5,e180 <__subtf3+0xd0c>
    e194:	40db07b3          	sub	a5,s6,a3
    e198:	00a8e6b3          	or	a3,a7,a0
    e19c:	40d787b3          	sub	a5,a5,a3
    e1a0:	00098a93          	mv	s5,s3
    e1a4:	d71ff06f          	j	df14 <__subtf3+0xaa0>
    e1a8:	000087b7          	lui	a5,0x8
    e1ac:	fff78793          	addi	a5,a5,-1 # 7fff <_vfiprintf_r+0x17f>
    e1b0:	78f71e63          	bne	a4,a5,e94c <__subtf3+0x14d8>
    e1b4:	02812823          	sw	s0,48(sp)
    e1b8:	03212a23          	sw	s2,52(sp)
    e1bc:	03812c23          	sw	s8,56(sp)
    e1c0:	03612e23          	sw	s6,60(sp)
    e1c4:	00098a93          	mv	s5,s3
    e1c8:	cbdff06f          	j	de84 <__subtf3+0xa10>
    e1cc:	000087b7          	lui	a5,0x8
    e1d0:	fff78793          	addi	a5,a5,-1 # 7fff <_vfiprintf_r+0x17f>
    e1d4:	fefb80e3          	beq	s7,a5,e1b4 <__subtf3+0xd40>
    e1d8:	01c12783          	lw	a5,28(sp)
    e1dc:	000806b7          	lui	a3,0x80
    e1e0:	00d7e7b3          	or	a5,a5,a3
    e1e4:	00f12e23          	sw	a5,28(sp)
    e1e8:	07400793          	li	a5,116
    e1ec:	76e7c463          	blt	a5,a4,e954 <__subtf3+0x14e0>
    e1f0:	00070893          	mv	a7,a4
    e1f4:	41f8d793          	srai	a5,a7,0x1f
    e1f8:	01f7f793          	andi	a5,a5,31
    e1fc:	011787b3          	add	a5,a5,a7
    e200:	4057d793          	srai	a5,a5,0x5
    e204:	00060693          	mv	a3,a2
    e208:	00000493          	li	s1,0
    e20c:	00000713          	li	a4,0
    e210:	02f74e63          	blt	a4,a5,e24c <__subtf3+0xdd8>
    e214:	00300693          	li	a3,3
    e218:	01f8f313          	andi	t1,a7,31
    e21c:	40f68e33          	sub	t3,a3,a5
    e220:	00279593          	slli	a1,a5,0x2
    e224:	02031e63          	bnez	t1,e260 <__subtf3+0xdec>
    e228:	00b60733          	add	a4,a2,a1
    e22c:	00072703          	lw	a4,0(a4)
    e230:	00130313          	addi	t1,t1,1
    e234:	00460613          	addi	a2,a2,4
    e238:	fee62e23          	sw	a4,-4(a2)
    e23c:	fe6e56e3          	bge	t3,t1,e228 <__subtf3+0xdb4>
    e240:	00400713          	li	a4,4
    e244:	40f707b3          	sub	a5,a4,a5
    e248:	0900006f          	j	e2d8 <__subtf3+0xe64>
    e24c:	0006a583          	lw	a1,0(a3) # 80000 <__crt0_copy_data_src_begin+0x70280>
    e250:	00170713          	addi	a4,a4,1
    e254:	00468693          	addi	a3,a3,4
    e258:	00b4e4b3          	or	s1,s1,a1
    e25c:	fb5ff06f          	j	e210 <__subtf3+0xd9c>
    e260:	800006b7          	lui	a3,0x80000
    e264:	01f68693          	addi	a3,a3,31 # 8000001f <__ctr0_io_space_begin+0x8000021f>
    e268:	00d8f6b3          	and	a3,a7,a3
    e26c:	0006d863          	bgez	a3,e27c <__subtf3+0xe08>
    e270:	fff68693          	addi	a3,a3,-1
    e274:	fe06e693          	ori	a3,a3,-32
    e278:	00168693          	addi	a3,a3,1
    e27c:	02000893          	li	a7,32
    e280:	40d888b3          	sub	a7,a7,a3
    e284:	00078813          	mv	a6,a5
    e288:	0007d463          	bgez	a5,e290 <__subtf3+0xe1c>
    e28c:	00000813          	li	a6,0
    e290:	00281813          	slli	a6,a6,0x2
    e294:	04080713          	addi	a4,a6,64
    e298:	00270833          	add	a6,a4,sp
    e29c:	fd082703          	lw	a4,-48(a6)
    e2a0:	00b505b3          	add	a1,a0,a1
    e2a4:	00000693          	li	a3,0
    e2a8:	01171733          	sll	a4,a4,a7
    e2ac:	00e4e4b3          	or	s1,s1,a4
    e2b0:	00458593          	addi	a1,a1,4
    e2b4:	09c6cc63          	blt	a3,t3,e34c <__subtf3+0xed8>
    e2b8:	00400713          	li	a4,4
    e2bc:	002e1693          	slli	a3,t3,0x2
    e2c0:	40f707b3          	sub	a5,a4,a5
    e2c4:	04068713          	addi	a4,a3,64
    e2c8:	002706b3          	add	a3,a4,sp
    e2cc:	01c12703          	lw	a4,28(sp)
    e2d0:	00675733          	srl	a4,a4,t1
    e2d4:	fce6a823          	sw	a4,-48(a3)
    e2d8:	00400713          	li	a4,4
    e2dc:	00000613          	li	a2,0
    e2e0:	00f74663          	blt	a4,a5,e2ec <__subtf3+0xe78>
    e2e4:	40f70733          	sub	a4,a4,a5
    e2e8:	00271613          	slli	a2,a4,0x2
    e2ec:	00279793          	slli	a5,a5,0x2
    e2f0:	00f50533          	add	a0,a0,a5
    e2f4:	00000593          	li	a1,0
    e2f8:	c64f90ef          	jal	ra,775c <memset>
    e2fc:	01012783          	lw	a5,16(sp)
    e300:	00903733          	snez	a4,s1
    e304:	00f76733          	or	a4,a4,a5
    e308:	01412683          	lw	a3,20(sp)
    e30c:	00e12823          	sw	a4,16(sp)
    e310:	40e40733          	sub	a4,s0,a4
    e314:	40d90633          	sub	a2,s2,a3
    e318:	00e437b3          	sltu	a5,s0,a4
    e31c:	00c93833          	sltu	a6,s2,a2
    e320:	40f60633          	sub	a2,a2,a5
    e324:	01812783          	lw	a5,24(sp)
    e328:	00080893          	mv	a7,a6
    e32c:	40fc05b3          	sub	a1,s8,a5
    e330:	00fc3533          	sltu	a0,s8,a5
    e334:	02e47e63          	bgeu	s0,a4,e370 <__subtf3+0xefc>
    e338:	03269c63          	bne	a3,s2,e370 <__subtf3+0xefc>
    e33c:	fff58593          	addi	a1,a1,-1
    e340:	418787b3          	sub	a5,a5,s8
    e344:	0017b693          	seqz	a3,a5
    e348:	0340006f          	j	e37c <__subtf3+0xf08>
    e34c:	ffc5a703          	lw	a4,-4(a1)
    e350:	0005a803          	lw	a6,0(a1)
    e354:	00168693          	addi	a3,a3,1
    e358:	00675733          	srl	a4,a4,t1
    e35c:	01181833          	sll	a6,a6,a7
    e360:	01076733          	or	a4,a4,a6
    e364:	00e62023          	sw	a4,0(a2)
    e368:	00460613          	addi	a2,a2,4
    e36c:	f45ff06f          	j	e2b0 <__subtf3+0xe3c>
    e370:	411585b3          	sub	a1,a1,a7
    e374:	00000693          	li	a3,0
    e378:	fc0814e3          	bnez	a6,e340 <__subtf3+0xecc>
    e37c:	01c12783          	lw	a5,28(sp)
    e380:	00a6e6b3          	or	a3,a3,a0
    e384:	000b8493          	mv	s1,s7
    e388:	40fb07b3          	sub	a5,s6,a5
    e38c:	40d787b3          	sub	a5,a5,a3
    e390:	00098a93          	mv	s5,s3
    e394:	d3dff06f          	j	e0d0 <__subtf3+0xc5c>
    e398:	00008837          	lui	a6,0x8
    e39c:	00148613          	addi	a2,s1,1
    e3a0:	ffe80593          	addi	a1,a6,-2 # 7ffe <_vfiprintf_r+0x17e>
    e3a4:	00b67633          	and	a2,a2,a1
    e3a8:	01412503          	lw	a0,20(sp)
    e3ac:	01812703          	lw	a4,24(sp)
    e3b0:	01c12683          	lw	a3,28(sp)
    e3b4:	1e061463          	bnez	a2,e59c <__subtf3+0x1128>
    e3b8:	01896633          	or	a2,s2,s8
    e3bc:	00e565b3          	or	a1,a0,a4
    e3c0:	01666633          	or	a2,a2,s6
    e3c4:	00d5e5b3          	or	a1,a1,a3
    e3c8:	00866633          	or	a2,a2,s0
    e3cc:	00f5e5b3          	or	a1,a1,a5
    e3d0:	10049e63          	bnez	s1,e4ec <__subtf3+0x1078>
    e3d4:	02059263          	bnez	a1,e3f8 <__subtf3+0xf84>
    e3d8:	02812823          	sw	s0,48(sp)
    e3dc:	03212a23          	sw	s2,52(sp)
    e3e0:	03812c23          	sw	s8,56(sp)
    e3e4:	03612e23          	sw	s6,60(sp)
    e3e8:	d4061ee3          	bnez	a2,e144 <__subtf3+0xcd0>
    e3ec:	00000493          	li	s1,0
    e3f0:	00000a93          	li	s5,0
    e3f4:	afcff06f          	j	d6f0 <__subtf3+0x27c>
    e3f8:	00061c63          	bnez	a2,e410 <__subtf3+0xf9c>
    e3fc:	02f12823          	sw	a5,48(sp)
    e400:	02a12a23          	sw	a0,52(sp)
    e404:	02e12c23          	sw	a4,56(sp)
    e408:	02d12e23          	sw	a3,60(sp)
    e40c:	8e1ff06f          	j	dcec <__subtf3+0x878>
    e410:	412505b3          	sub	a1,a0,s2
    e414:	40878633          	sub	a2,a5,s0
    e418:	00b53f33          	sltu	t5,a0,a1
    e41c:	00c7b833          	sltu	a6,a5,a2
    e420:	000f0893          	mv	a7,t5
    e424:	41058833          	sub	a6,a1,a6
    e428:	41870e33          	sub	t3,a4,s8
    e42c:	01873eb3          	sltu	t4,a4,s8
    e430:	00c7fa63          	bgeu	a5,a2,e444 <__subtf3+0xfd0>
    e434:	01251863          	bne	a0,s2,e444 <__subtf3+0xfd0>
    e438:	fffe0893          	addi	a7,t3,-1
    e43c:	001e3313          	seqz	t1,t3
    e440:	0100006f          	j	e450 <__subtf3+0xfdc>
    e444:	411e08b3          	sub	a7,t3,a7
    e448:	00000313          	li	t1,0
    e44c:	fe0f18e3          	bnez	t5,e43c <__subtf3+0xfc8>
    e450:	01d36333          	or	t1,t1,t4
    e454:	416685b3          	sub	a1,a3,s6
    e458:	406585b3          	sub	a1,a1,t1
    e45c:	00080337          	lui	t1,0x80
    e460:	02b12e23          	sw	a1,60(sp)
    e464:	03112c23          	sw	a7,56(sp)
    e468:	03012a23          	sw	a6,52(sp)
    e46c:	02c12823          	sw	a2,48(sp)
    e470:	0065f333          	and	t1,a1,t1
    e474:	06030263          	beqz	t1,e4d8 <__subtf3+0x1064>
    e478:	40a90633          	sub	a2,s2,a0
    e47c:	40f407b3          	sub	a5,s0,a5
    e480:	00c93833          	sltu	a6,s2,a2
    e484:	00f435b3          	sltu	a1,s0,a5
    e488:	40b60633          	sub	a2,a2,a1
    e48c:	00080893          	mv	a7,a6
    e490:	40ec05b3          	sub	a1,s8,a4
    e494:	00ec3733          	sltu	a4,s8,a4
    e498:	00f47a63          	bgeu	s0,a5,e4ac <__subtf3+0x1038>
    e49c:	01251863          	bne	a0,s2,e4ac <__subtf3+0x1038>
    e4a0:	fff58593          	addi	a1,a1,-1
    e4a4:	001e3513          	seqz	a0,t3
    e4a8:	0100006f          	j	e4b8 <__subtf3+0x1044>
    e4ac:	411585b3          	sub	a1,a1,a7
    e4b0:	00000513          	li	a0,0
    e4b4:	fe0818e3          	bnez	a6,e4a4 <__subtf3+0x1030>
    e4b8:	40db06b3          	sub	a3,s6,a3
    e4bc:	00e56533          	or	a0,a0,a4
    e4c0:	40a686b3          	sub	a3,a3,a0
    e4c4:	02d12e23          	sw	a3,60(sp)
    e4c8:	02b12c23          	sw	a1,56(sp)
    e4cc:	02c12a23          	sw	a2,52(sp)
    e4d0:	02f12823          	sw	a5,48(sp)
    e4d4:	c71ff06f          	j	e144 <__subtf3+0xcd0>
    e4d8:	01066633          	or	a2,a2,a6
    e4dc:	01166633          	or	a2,a2,a7
    e4e0:	00b66633          	or	a2,a2,a1
    e4e4:	f00604e3          	beqz	a2,e3ec <__subtf3+0xf78>
    e4e8:	805ff06f          	j	dcec <__subtf3+0x878>
    e4ec:	03010893          	addi	a7,sp,48
    e4f0:	04059e63          	bnez	a1,e54c <__subtf3+0x10d8>
    e4f4:	02061e63          	bnez	a2,e530 <__subtf3+0x10bc>
    e4f8:	03012e23          	sw	a6,60(sp)
    e4fc:	02012c23          	sw	zero,56(sp)
    e500:	02012a23          	sw	zero,52(sp)
    e504:	02012823          	sw	zero,48(sp)
    e508:	03c10793          	addi	a5,sp,60
    e50c:	0007a703          	lw	a4,0(a5)
    e510:	ffc7a683          	lw	a3,-4(a5)
    e514:	ffc78793          	addi	a5,a5,-4
    e518:	00371713          	slli	a4,a4,0x3
    e51c:	01d6d693          	srli	a3,a3,0x1d
    e520:	00d76733          	or	a4,a4,a3
    e524:	00e7a223          	sw	a4,4(a5)
    e528:	fef892e3          	bne	a7,a5,e50c <__subtf3+0x1098>
    e52c:	8a5ff06f          	j	ddd0 <__subtf3+0x95c>
    e530:	02812823          	sw	s0,48(sp)
    e534:	03212a23          	sw	s2,52(sp)
    e538:	03812c23          	sw	s8,56(sp)
    e53c:	03612e23          	sw	s6,60(sp)
    e540:	00098a93          	mv	s5,s3
    e544:	fff80493          	addi	s1,a6,-1
    e548:	9a8ff06f          	j	d6f0 <__subtf3+0x27c>
    e54c:	00061c63          	bnez	a2,e564 <__subtf3+0x10f0>
    e550:	02f12823          	sw	a5,48(sp)
    e554:	02a12a23          	sw	a0,52(sp)
    e558:	02e12c23          	sw	a4,56(sp)
    e55c:	02d12e23          	sw	a3,60(sp)
    e560:	fe5ff06f          	j	e544 <__subtf3+0x10d0>
    e564:	03012e23          	sw	a6,60(sp)
    e568:	02012c23          	sw	zero,56(sp)
    e56c:	02012a23          	sw	zero,52(sp)
    e570:	02012823          	sw	zero,48(sp)
    e574:	03c10793          	addi	a5,sp,60
    e578:	0007a703          	lw	a4,0(a5)
    e57c:	ffc7a683          	lw	a3,-4(a5)
    e580:	ffc78793          	addi	a5,a5,-4
    e584:	00371713          	slli	a4,a4,0x3
    e588:	01d6d693          	srli	a3,a3,0x1d
    e58c:	00d76733          	or	a4,a4,a3
    e590:	00e7a223          	sw	a4,4(a5)
    e594:	fef892e3          	bne	a7,a5,e578 <__subtf3+0x1104>
    e598:	839ff06f          	j	ddd0 <__subtf3+0x95c>
    e59c:	412505b3          	sub	a1,a0,s2
    e5a0:	40878633          	sub	a2,a5,s0
    e5a4:	00b53fb3          	sltu	t6,a0,a1
    e5a8:	00c7b833          	sltu	a6,a5,a2
    e5ac:	000f8893          	mv	a7,t6
    e5b0:	41058833          	sub	a6,a1,a6
    e5b4:	41870e33          	sub	t3,a4,s8
    e5b8:	01873f33          	sltu	t5,a4,s8
    e5bc:	00c7fa63          	bgeu	a5,a2,e5d0 <__subtf3+0x115c>
    e5c0:	01251863          	bne	a0,s2,e5d0 <__subtf3+0x115c>
    e5c4:	fffe0893          	addi	a7,t3,-1
    e5c8:	001e3e93          	seqz	t4,t3
    e5cc:	0100006f          	j	e5dc <__subtf3+0x1168>
    e5d0:	411e08b3          	sub	a7,t3,a7
    e5d4:	00000e93          	li	t4,0
    e5d8:	fe0f98e3          	bnez	t6,e5c8 <__subtf3+0x1154>
    e5dc:	01eeeeb3          	or	t4,t4,t5
    e5e0:	416685b3          	sub	a1,a3,s6
    e5e4:	41d585b3          	sub	a1,a1,t4
    e5e8:	00080eb7          	lui	t4,0x80
    e5ec:	02b12e23          	sw	a1,60(sp)
    e5f0:	03112c23          	sw	a7,56(sp)
    e5f4:	03012a23          	sw	a6,52(sp)
    e5f8:	02c12823          	sw	a2,48(sp)
    e5fc:	01d5feb3          	and	t4,a1,t4
    e600:	160e8a63          	beqz	t4,e774 <__subtf3+0x1300>
    e604:	40a90633          	sub	a2,s2,a0
    e608:	40f407b3          	sub	a5,s0,a5
    e60c:	00c93833          	sltu	a6,s2,a2
    e610:	00f435b3          	sltu	a1,s0,a5
    e614:	40b60633          	sub	a2,a2,a1
    e618:	00080893          	mv	a7,a6
    e61c:	40ec05b3          	sub	a1,s8,a4
    e620:	00ec3733          	sltu	a4,s8,a4
    e624:	00f47a63          	bgeu	s0,a5,e638 <__subtf3+0x11c4>
    e628:	01251863          	bne	a0,s2,e638 <__subtf3+0x11c4>
    e62c:	fff58593          	addi	a1,a1,-1
    e630:	001e3313          	seqz	t1,t3
    e634:	00c0006f          	j	e640 <__subtf3+0x11cc>
    e638:	411585b3          	sub	a1,a1,a7
    e63c:	fe081ae3          	bnez	a6,e630 <__subtf3+0x11bc>
    e640:	40db06b3          	sub	a3,s6,a3
    e644:	00e36333          	or	t1,t1,a4
    e648:	40668733          	sub	a4,a3,t1
    e64c:	02e12e23          	sw	a4,60(sp)
    e650:	02b12c23          	sw	a1,56(sp)
    e654:	02c12a23          	sw	a2,52(sp)
    e658:	02f12823          	sw	a5,48(sp)
    e65c:	00098a93          	mv	s5,s3
    e660:	03c12503          	lw	a0,60(sp)
    e664:	12050263          	beqz	a0,e788 <__subtf3+0x1314>
    e668:	2a5000ef          	jal	ra,f10c <__clzsi2>
    e66c:	ff450513          	addi	a0,a0,-12
    e670:	41f55793          	srai	a5,a0,0x1f
    e674:	01f7f793          	andi	a5,a5,31
    e678:	00a787b3          	add	a5,a5,a0
    e67c:	4057d793          	srai	a5,a5,0x5
    e680:	01f57593          	andi	a1,a0,31
    e684:	40f006b3          	neg	a3,a5
    e688:	12058c63          	beqz	a1,e7c0 <__subtf3+0x134c>
    e68c:	80000737          	lui	a4,0x80000
    e690:	01f70713          	addi	a4,a4,31 # 8000001f <__ctr0_io_space_begin+0x8000021f>
    e694:	00e57733          	and	a4,a0,a4
    e698:	00075863          	bgez	a4,e6a8 <__subtf3+0x1234>
    e69c:	fff70713          	addi	a4,a4,-1
    e6a0:	fe076713          	ori	a4,a4,-32
    e6a4:	00170713          	addi	a4,a4,1
    e6a8:	00269693          	slli	a3,a3,0x2
    e6ac:	02000813          	li	a6,32
    e6b0:	40e80833          	sub	a6,a6,a4
    e6b4:	03010313          	addi	t1,sp,48
    e6b8:	00c68713          	addi	a4,a3,12
    e6bc:	00e30733          	add	a4,t1,a4
    e6c0:	40d006b3          	neg	a3,a3
    e6c4:	12e31463          	bne	t1,a4,e7ec <__subtf3+0x1378>
    e6c8:	03012683          	lw	a3,48(sp)
    e6cc:	fff78713          	addi	a4,a5,-1
    e6d0:	00279793          	slli	a5,a5,0x2
    e6d4:	04078793          	addi	a5,a5,64
    e6d8:	002787b3          	add	a5,a5,sp
    e6dc:	00b696b3          	sll	a3,a3,a1
    e6e0:	fed7a823          	sw	a3,-16(a5)
    e6e4:	00170713          	addi	a4,a4,1
    e6e8:	03010793          	addi	a5,sp,48
    e6ec:	00271713          	slli	a4,a4,0x2
    e6f0:	00800693          	li	a3,8
    e6f4:	00078893          	mv	a7,a5
    e6f8:	00d76a63          	bltu	a4,a3,e70c <__subtf3+0x1298>
    e6fc:	02012823          	sw	zero,48(sp)
    e700:	0007a223          	sw	zero,4(a5)
    e704:	ff870713          	addi	a4,a4,-8
    e708:	03810793          	addi	a5,sp,56
    e70c:	00400693          	li	a3,4
    e710:	00d76463          	bltu	a4,a3,e718 <__subtf3+0x12a4>
    e714:	0007a023          	sw	zero,0(a5)
    e718:	1c954463          	blt	a0,s1,e8e0 <__subtf3+0x146c>
    e71c:	40950533          	sub	a0,a0,s1
    e720:	00150513          	addi	a0,a0,1
    e724:	40555793          	srai	a5,a0,0x5
    e728:	00088613          	mv	a2,a7
    e72c:	01f57513          	andi	a0,a0,31
    e730:	00088693          	mv	a3,a7
    e734:	00000313          	li	t1,0
    e738:	00000713          	li	a4,0
    e73c:	0cf71a63          	bne	a4,a5,e810 <__subtf3+0x139c>
    e740:	00300713          	li	a4,3
    e744:	40f70733          	sub	a4,a4,a5
    e748:	00279693          	slli	a3,a5,0x2
    e74c:	0c051c63          	bnez	a0,e824 <__subtf3+0x13b0>
    e750:	00d605b3          	add	a1,a2,a3
    e754:	0005a583          	lw	a1,0(a1)
    e758:	00150513          	addi	a0,a0,1
    e75c:	00460613          	addi	a2,a2,4
    e760:	feb62e23          	sw	a1,-4(a2)
    e764:	fea756e3          	bge	a4,a0,e750 <__subtf3+0x12dc>
    e768:	00400713          	li	a4,4
    e76c:	40f707b3          	sub	a5,a4,a5
    e770:	1000006f          	j	e870 <__subtf3+0x13fc>
    e774:	01066633          	or	a2,a2,a6
    e778:	01166633          	or	a2,a2,a7
    e77c:	00b66633          	or	a2,a2,a1
    e780:	c60606e3          	beqz	a2,e3ec <__subtf3+0xf78>
    e784:	eddff06f          	j	e660 <__subtf3+0x11ec>
    e788:	03812503          	lw	a0,56(sp)
    e78c:	00050863          	beqz	a0,e79c <__subtf3+0x1328>
    e790:	17d000ef          	jal	ra,f10c <__clzsi2>
    e794:	02050513          	addi	a0,a0,32
    e798:	ed5ff06f          	j	e66c <__subtf3+0x11f8>
    e79c:	03412503          	lw	a0,52(sp)
    e7a0:	00050863          	beqz	a0,e7b0 <__subtf3+0x133c>
    e7a4:	169000ef          	jal	ra,f10c <__clzsi2>
    e7a8:	04050513          	addi	a0,a0,64
    e7ac:	ec1ff06f          	j	e66c <__subtf3+0x11f8>
    e7b0:	03012503          	lw	a0,48(sp)
    e7b4:	159000ef          	jal	ra,f10c <__clzsi2>
    e7b8:	06050513          	addi	a0,a0,96
    e7bc:	eb1ff06f          	j	e66c <__subtf3+0x11f8>
    e7c0:	03c10713          	addi	a4,sp,60
    e7c4:	00269693          	slli	a3,a3,0x2
    e7c8:	00300613          	li	a2,3
    e7cc:	00d705b3          	add	a1,a4,a3
    e7d0:	0005a583          	lw	a1,0(a1)
    e7d4:	fff60613          	addi	a2,a2,-1
    e7d8:	ffc70713          	addi	a4,a4,-4
    e7dc:	00b72223          	sw	a1,4(a4)
    e7e0:	fef656e3          	bge	a2,a5,e7cc <__subtf3+0x1358>
    e7e4:	fff78713          	addi	a4,a5,-1
    e7e8:	efdff06f          	j	e6e4 <__subtf3+0x1270>
    e7ec:	00072603          	lw	a2,0(a4)
    e7f0:	ffc72883          	lw	a7,-4(a4)
    e7f4:	00d70e33          	add	t3,a4,a3
    e7f8:	00b61633          	sll	a2,a2,a1
    e7fc:	0108d8b3          	srl	a7,a7,a6
    e800:	01166633          	or	a2,a2,a7
    e804:	00ce2023          	sw	a2,0(t3)
    e808:	ffc70713          	addi	a4,a4,-4
    e80c:	eb9ff06f          	j	e6c4 <__subtf3+0x1250>
    e810:	0006a583          	lw	a1,0(a3)
    e814:	00170713          	addi	a4,a4,1
    e818:	00468693          	addi	a3,a3,4
    e81c:	00b36333          	or	t1,t1,a1
    e820:	f1dff06f          	j	e73c <__subtf3+0x12c8>
    e824:	04068593          	addi	a1,a3,64
    e828:	002585b3          	add	a1,a1,sp
    e82c:	ff05a583          	lw	a1,-16(a1)
    e830:	02000813          	li	a6,32
    e834:	40a80833          	sub	a6,a6,a0
    e838:	010595b3          	sll	a1,a1,a6
    e83c:	00b36333          	or	t1,t1,a1
    e840:	00d886b3          	add	a3,a7,a3
    e844:	00000e13          	li	t3,0
    e848:	00468693          	addi	a3,a3,4
    e84c:	06ee4863          	blt	t3,a4,e8bc <__subtf3+0x1448>
    e850:	00400693          	li	a3,4
    e854:	40f687b3          	sub	a5,a3,a5
    e858:	03c12683          	lw	a3,60(sp)
    e85c:	00271713          	slli	a4,a4,0x2
    e860:	04070713          	addi	a4,a4,64
    e864:	00270733          	add	a4,a4,sp
    e868:	00a6d533          	srl	a0,a3,a0
    e86c:	fea72823          	sw	a0,-16(a4)
    e870:	00400713          	li	a4,4
    e874:	40f70733          	sub	a4,a4,a5
    e878:	00271713          	slli	a4,a4,0x2
    e87c:	00279793          	slli	a5,a5,0x2
    e880:	00800693          	li	a3,8
    e884:	00f887b3          	add	a5,a7,a5
    e888:	00d76a63          	bltu	a4,a3,e89c <__subtf3+0x1428>
    e88c:	0007a023          	sw	zero,0(a5)
    e890:	0007a223          	sw	zero,4(a5)
    e894:	ff870713          	addi	a4,a4,-8
    e898:	00878793          	addi	a5,a5,8
    e89c:	00400693          	li	a3,4
    e8a0:	00d76463          	bltu	a4,a3,e8a8 <__subtf3+0x1434>
    e8a4:	0007a023          	sw	zero,0(a5)
    e8a8:	03012703          	lw	a4,48(sp)
    e8ac:	006037b3          	snez	a5,t1
    e8b0:	00f767b3          	or	a5,a4,a5
    e8b4:	02f12823          	sw	a5,48(sp)
    e8b8:	c34ff06f          	j	dcec <__subtf3+0x878>
    e8bc:	ffc6a583          	lw	a1,-4(a3)
    e8c0:	0006ae83          	lw	t4,0(a3)
    e8c4:	001e0e13          	addi	t3,t3,1
    e8c8:	00a5d5b3          	srl	a1,a1,a0
    e8cc:	010e9eb3          	sll	t4,t4,a6
    e8d0:	01d5e5b3          	or	a1,a1,t4
    e8d4:	00b62023          	sw	a1,0(a2)
    e8d8:	00460613          	addi	a2,a2,4
    e8dc:	f6dff06f          	j	e848 <__subtf3+0x13d4>
    e8e0:	03c12783          	lw	a5,60(sp)
    e8e4:	fff80737          	lui	a4,0xfff80
    e8e8:	fff70713          	addi	a4,a4,-1 # fff7ffff <__ctr0_io_space_begin+0xfff801ff>
    e8ec:	00e7f7b3          	and	a5,a5,a4
    e8f0:	40a484b3          	sub	s1,s1,a0
    e8f4:	02f12e23          	sw	a5,60(sp)
    e8f8:	df9fe06f          	j	d6f0 <__subtf3+0x27c>
    e8fc:	02012e23          	sw	zero,60(sp)
    e900:	02012c23          	sw	zero,56(sp)
    e904:	02012a23          	sw	zero,52(sp)
    e908:	02012823          	sw	zero,48(sp)
    e90c:	e69fe06f          	j	d774 <__subtf3+0x300>
    e910:	07400713          	li	a4,116
    e914:	00c74463          	blt	a4,a2,e91c <__subtf3+0x14a8>
    e918:	f5dfe06f          	j	d874 <__subtf3+0x400>
    e91c:	02012623          	sw	zero,44(sp)
    e920:	02012423          	sw	zero,40(sp)
    e924:	02012223          	sw	zero,36(sp)
    e928:	00100713          	li	a4,1
    e92c:	834ff06f          	j	d960 <__subtf3+0x4ec>
    e930:	07400793          	li	a5,116
    e934:	9d07dc63          	bge	a5,a6,db0c <__subtf3+0x698>
    e938:	00012e23          	sw	zero,28(sp)
    e93c:	00012c23          	sw	zero,24(sp)
    e940:	00012a23          	sw	zero,20(sp)
    e944:	00100793          	li	a5,1
    e948:	ad8ff06f          	j	dc20 <__subtf3+0x7ac>
    e94c:	07400793          	li	a5,116
    e950:	8b17d2e3          	bge	a5,a7,e1f4 <__subtf3+0xd80>
    e954:	00012e23          	sw	zero,28(sp)
    e958:	00012c23          	sw	zero,24(sp)
    e95c:	00012a23          	sw	zero,20(sp)
    e960:	00100713          	li	a4,1
    e964:	9a5ff06f          	j	e308 <__subtf3+0xe94>

0000e968 <__fixtfsi>:
    e968:	00052783          	lw	a5,0(a0)
    e96c:	00452603          	lw	a2,4(a0)
    e970:	00c52703          	lw	a4,12(a0)
    e974:	00852683          	lw	a3,8(a0)
    e978:	fe010113          	addi	sp,sp,-32
    e97c:	00f12023          	sw	a5,0(sp)
    e980:	00c12223          	sw	a2,4(sp)
    e984:	00f12823          	sw	a5,16(sp)
    e988:	00171613          	slli	a2,a4,0x1
    e98c:	000047b7          	lui	a5,0x4
    e990:	00d12423          	sw	a3,8(sp)
    e994:	00e12623          	sw	a4,12(sp)
    e998:	00d12c23          	sw	a3,24(sp)
    e99c:	01165613          	srli	a2,a2,0x11
    e9a0:	ffe78593          	addi	a1,a5,-2 # 3ffe <ecmp+0xfe>
    e9a4:	00000513          	li	a0,0
    e9a8:	00c5de63          	bge	a1,a2,e9c4 <__fixtfsi+0x5c>
    e9ac:	01d78593          	addi	a1,a5,29
    e9b0:	01f75813          	srli	a6,a4,0x1f
    e9b4:	00c5dc63          	bge	a1,a2,e9cc <__fixtfsi+0x64>
    e9b8:	80000537          	lui	a0,0x80000
    e9bc:	fff54513          	not	a0,a0
    e9c0:	00a80533          	add	a0,a6,a0
    e9c4:	02010113          	addi	sp,sp,32
    e9c8:	00008067          	ret
    e9cc:	01071713          	slli	a4,a4,0x10
    e9d0:	000105b7          	lui	a1,0x10
    e9d4:	01075713          	srli	a4,a4,0x10
    e9d8:	06f78793          	addi	a5,a5,111
    e9dc:	00b76733          	or	a4,a4,a1
    e9e0:	40c787b3          	sub	a5,a5,a2
    e9e4:	4057d613          	srai	a2,a5,0x5
    e9e8:	02000593          	li	a1,32
    e9ec:	01f7f793          	andi	a5,a5,31
    e9f0:	00e12e23          	sw	a4,28(sp)
    e9f4:	40f585b3          	sub	a1,a1,a5
    e9f8:	04079a63          	bnez	a5,ea4c <__fixtfsi+0xe4>
    e9fc:	00261613          	slli	a2,a2,0x2
    ea00:	02060793          	addi	a5,a2,32
    ea04:	00278633          	add	a2,a5,sp
    ea08:	ff062783          	lw	a5,-16(a2)
    ea0c:	00f12823          	sw	a5,16(sp)
    ea10:	01012503          	lw	a0,16(sp)
    ea14:	fa0808e3          	beqz	a6,e9c4 <__fixtfsi+0x5c>
    ea18:	40a00533          	neg	a0,a0
    ea1c:	fa9ff06f          	j	e9c4 <__fixtfsi+0x5c>
    ea20:	00f6d6b3          	srl	a3,a3,a5
    ea24:	00b715b3          	sll	a1,a4,a1
    ea28:	00b6e6b3          	or	a3,a3,a1
    ea2c:	00d12823          	sw	a3,16(sp)
    ea30:	00100693          	li	a3,1
    ea34:	00269693          	slli	a3,a3,0x2
    ea38:	02068693          	addi	a3,a3,32
    ea3c:	002686b3          	add	a3,a3,sp
    ea40:	00f75733          	srl	a4,a4,a5
    ea44:	fee6a823          	sw	a4,-16(a3)
    ea48:	fc9ff06f          	j	ea10 <__fixtfsi+0xa8>
    ea4c:	00200513          	li	a0,2
    ea50:	fca608e3          	beq	a2,a0,ea20 <__fixtfsi+0xb8>
    ea54:	00000693          	li	a3,0
    ea58:	fddff06f          	j	ea34 <__fixtfsi+0xcc>

0000ea5c <__floatsitf>:
    ea5c:	fd010113          	addi	sp,sp,-48
    ea60:	02912223          	sw	s1,36(sp)
    ea64:	02112623          	sw	ra,44(sp)
    ea68:	02812423          	sw	s0,40(sp)
    ea6c:	03212023          	sw	s2,32(sp)
    ea70:	00050493          	mv	s1,a0
    ea74:	12058263          	beqz	a1,eb98 <__floatsitf+0x13c>
    ea78:	41f5d793          	srai	a5,a1,0x1f
    ea7c:	00b7c433          	xor	s0,a5,a1
    ea80:	40f40433          	sub	s0,s0,a5
    ea84:	00040513          	mv	a0,s0
    ea88:	01f5d913          	srli	s2,a1,0x1f
    ea8c:	680000ef          	jal	ra,f10c <__clzsi2>
    ea90:	05150793          	addi	a5,a0,81 # 80000051 <__ctr0_io_space_begin+0x80000251>
    ea94:	00004637          	lui	a2,0x4
    ea98:	01e60613          	addi	a2,a2,30 # 401e <ecmp+0x11e>
    ea9c:	4057d713          	srai	a4,a5,0x5
    eaa0:	00812823          	sw	s0,16(sp)
    eaa4:	00012a23          	sw	zero,20(sp)
    eaa8:	00012c23          	sw	zero,24(sp)
    eaac:	00012e23          	sw	zero,28(sp)
    eab0:	01f7f793          	andi	a5,a5,31
    eab4:	40a60633          	sub	a2,a2,a0
    eab8:	02078c63          	beqz	a5,eaf0 <__floatsitf+0x94>
    eabc:	00200693          	li	a3,2
    eac0:	0cd71863          	bne	a4,a3,eb90 <__floatsitf+0x134>
    eac4:	02000693          	li	a3,32
    eac8:	40f686b3          	sub	a3,a3,a5
    eacc:	00d456b3          	srl	a3,s0,a3
    ead0:	00d12e23          	sw	a3,28(sp)
    ead4:	fff70693          	addi	a3,a4,-1
    ead8:	00271713          	slli	a4,a4,0x2
    eadc:	02070713          	addi	a4,a4,32
    eae0:	00270733          	add	a4,a4,sp
    eae4:	00f41433          	sll	s0,s0,a5
    eae8:	fe872823          	sw	s0,-16(a4)
    eaec:	0340006f          	j	eb20 <__floatsitf+0xc4>
    eaf0:	00300793          	li	a5,3
    eaf4:	40e787b3          	sub	a5,a5,a4
    eaf8:	00279793          	slli	a5,a5,0x2
    eafc:	02078793          	addi	a5,a5,32
    eb00:	002787b3          	add	a5,a5,sp
    eb04:	ff07a783          	lw	a5,-16(a5)
    eb08:	00200693          	li	a3,2
    eb0c:	00f12e23          	sw	a5,28(sp)
    eb10:	00200793          	li	a5,2
    eb14:	00f71663          	bne	a4,a5,eb20 <__floatsitf+0xc4>
    eb18:	00812c23          	sw	s0,24(sp)
    eb1c:	00100693          	li	a3,1
    eb20:	00269693          	slli	a3,a3,0x2
    eb24:	00012823          	sw	zero,16(sp)
    eb28:	00012a23          	sw	zero,20(sp)
    eb2c:	ffc68693          	addi	a3,a3,-4
    eb30:	00400793          	li	a5,4
    eb34:	00f6e463          	bltu	a3,a5,eb3c <__floatsitf+0xe0>
    eb38:	00012c23          	sw	zero,24(sp)
    eb3c:	00090593          	mv	a1,s2
    eb40:	01c12783          	lw	a5,28(sp)
    eb44:	00f59413          	slli	s0,a1,0xf
    eb48:	00c46433          	or	s0,s0,a2
    eb4c:	00f11623          	sh	a5,12(sp)
    eb50:	01012783          	lw	a5,16(sp)
    eb54:	00811723          	sh	s0,14(sp)
    eb58:	02c12083          	lw	ra,44(sp)
    eb5c:	00f4a023          	sw	a5,0(s1)
    eb60:	01412783          	lw	a5,20(sp)
    eb64:	02812403          	lw	s0,40(sp)
    eb68:	02012903          	lw	s2,32(sp)
    eb6c:	00f4a223          	sw	a5,4(s1)
    eb70:	01812783          	lw	a5,24(sp)
    eb74:	00048513          	mv	a0,s1
    eb78:	00f4a423          	sw	a5,8(s1)
    eb7c:	00c12783          	lw	a5,12(sp)
    eb80:	00f4a623          	sw	a5,12(s1)
    eb84:	02412483          	lw	s1,36(sp)
    eb88:	03010113          	addi	sp,sp,48
    eb8c:	00008067          	ret
    eb90:	00300713          	li	a4,3
    eb94:	f41ff06f          	j	ead4 <__floatsitf+0x78>
    eb98:	00012e23          	sw	zero,28(sp)
    eb9c:	00012c23          	sw	zero,24(sp)
    eba0:	00012a23          	sw	zero,20(sp)
    eba4:	00012823          	sw	zero,16(sp)
    eba8:	00000613          	li	a2,0
    ebac:	f95ff06f          	j	eb40 <__floatsitf+0xe4>

0000ebb0 <__extenddftf2>:
    ebb0:	01465713          	srli	a4,a2,0x14
    ebb4:	00c61793          	slli	a5,a2,0xc
    ebb8:	7ff77713          	andi	a4,a4,2047
    ebbc:	fd010113          	addi	sp,sp,-48
    ebc0:	00c7d793          	srli	a5,a5,0xc
    ebc4:	00170693          	addi	a3,a4,1
    ebc8:	02812423          	sw	s0,40(sp)
    ebcc:	02912223          	sw	s1,36(sp)
    ebd0:	03212023          	sw	s2,32(sp)
    ebd4:	02112623          	sw	ra,44(sp)
    ebd8:	00b12823          	sw	a1,16(sp)
    ebdc:	00f12a23          	sw	a5,20(sp)
    ebe0:	00012e23          	sw	zero,28(sp)
    ebe4:	00012c23          	sw	zero,24(sp)
    ebe8:	7fe6f693          	andi	a3,a3,2046
    ebec:	00050913          	mv	s2,a0
    ebf0:	00058413          	mv	s0,a1
    ebf4:	01f65493          	srli	s1,a2,0x1f
    ebf8:	08068263          	beqz	a3,ec7c <__extenddftf2+0xcc>
    ebfc:	000046b7          	lui	a3,0x4
    ec00:	c0068693          	addi	a3,a3,-1024 # 3c00 <enormlz+0xe4>
    ec04:	00d70733          	add	a4,a4,a3
    ec08:	0047d693          	srli	a3,a5,0x4
    ec0c:	00d12e23          	sw	a3,28(sp)
    ec10:	01c79793          	slli	a5,a5,0x1c
    ec14:	0045d693          	srli	a3,a1,0x4
    ec18:	00d7e7b3          	or	a5,a5,a3
    ec1c:	01c59413          	slli	s0,a1,0x1c
    ec20:	00f12c23          	sw	a5,24(sp)
    ec24:	00812a23          	sw	s0,20(sp)
    ec28:	00012823          	sw	zero,16(sp)
    ec2c:	01c12783          	lw	a5,28(sp)
    ec30:	00f49493          	slli	s1,s1,0xf
    ec34:	00e4e4b3          	or	s1,s1,a4
    ec38:	00f11623          	sh	a5,12(sp)
    ec3c:	01012783          	lw	a5,16(sp)
    ec40:	00911723          	sh	s1,14(sp)
    ec44:	02c12083          	lw	ra,44(sp)
    ec48:	00f92023          	sw	a5,0(s2)
    ec4c:	01412783          	lw	a5,20(sp)
    ec50:	02812403          	lw	s0,40(sp)
    ec54:	02412483          	lw	s1,36(sp)
    ec58:	00f92223          	sw	a5,4(s2)
    ec5c:	01812783          	lw	a5,24(sp)
    ec60:	00090513          	mv	a0,s2
    ec64:	00f92423          	sw	a5,8(s2)
    ec68:	00c12783          	lw	a5,12(sp)
    ec6c:	00f92623          	sw	a5,12(s2)
    ec70:	02012903          	lw	s2,32(sp)
    ec74:	03010113          	addi	sp,sp,48
    ec78:	00008067          	ret
    ec7c:	00b7e533          	or	a0,a5,a1
    ec80:	0e071e63          	bnez	a4,ed7c <__extenddftf2+0x1cc>
    ec84:	fa0504e3          	beqz	a0,ec2c <__extenddftf2+0x7c>
    ec88:	04078e63          	beqz	a5,ece4 <__extenddftf2+0x134>
    ec8c:	00078513          	mv	a0,a5
    ec90:	47c000ef          	jal	ra,f10c <__clzsi2>
    ec94:	03150693          	addi	a3,a0,49
    ec98:	4056d713          	srai	a4,a3,0x5
    ec9c:	01f6f693          	andi	a3,a3,31
    eca0:	40e007b3          	neg	a5,a4
    eca4:	04068663          	beqz	a3,ecf0 <__extenddftf2+0x140>
    eca8:	00279793          	slli	a5,a5,0x2
    ecac:	00c78613          	addi	a2,a5,12
    ecb0:	02000813          	li	a6,32
    ecb4:	01010313          	addi	t1,sp,16
    ecb8:	40d80833          	sub	a6,a6,a3
    ecbc:	00c30633          	add	a2,t1,a2
    ecc0:	40f007b3          	neg	a5,a5
    ecc4:	08c31a63          	bne	t1,a2,ed58 <__extenddftf2+0x1a8>
    ecc8:	fff70793          	addi	a5,a4,-1
    eccc:	00271713          	slli	a4,a4,0x2
    ecd0:	02070713          	addi	a4,a4,32
    ecd4:	00270733          	add	a4,a4,sp
    ecd8:	00d416b3          	sll	a3,s0,a3
    ecdc:	fed72823          	sw	a3,-16(a4)
    ece0:	0380006f          	j	ed18 <__extenddftf2+0x168>
    ece4:	428000ef          	jal	ra,f10c <__clzsi2>
    ece8:	02050513          	addi	a0,a0,32
    ecec:	fa9ff06f          	j	ec94 <__extenddftf2+0xe4>
    ecf0:	01c10693          	addi	a3,sp,28
    ecf4:	00279793          	slli	a5,a5,0x2
    ecf8:	00300613          	li	a2,3
    ecfc:	00f685b3          	add	a1,a3,a5
    ed00:	0005a583          	lw	a1,0(a1) # 10000 <__crt0_copy_data_src_begin+0x280>
    ed04:	fff60613          	addi	a2,a2,-1
    ed08:	ffc68693          	addi	a3,a3,-4
    ed0c:	00b6a223          	sw	a1,4(a3)
    ed10:	fee656e3          	bge	a2,a4,ecfc <__extenddftf2+0x14c>
    ed14:	fff70793          	addi	a5,a4,-1
    ed18:	00178793          	addi	a5,a5,1
    ed1c:	00279793          	slli	a5,a5,0x2
    ed20:	00800693          	li	a3,8
    ed24:	01010713          	addi	a4,sp,16
    ed28:	00d7ea63          	bltu	a5,a3,ed3c <__extenddftf2+0x18c>
    ed2c:	00012823          	sw	zero,16(sp)
    ed30:	00072223          	sw	zero,4(a4)
    ed34:	ff878793          	addi	a5,a5,-8
    ed38:	01810713          	addi	a4,sp,24
    ed3c:	00400693          	li	a3,4
    ed40:	00d7e463          	bltu	a5,a3,ed48 <__extenddftf2+0x198>
    ed44:	00072023          	sw	zero,0(a4)
    ed48:	00004737          	lui	a4,0x4
    ed4c:	c0c70713          	addi	a4,a4,-1012 # 3c0c <enormlz+0xf0>
    ed50:	40a70733          	sub	a4,a4,a0
    ed54:	ed9ff06f          	j	ec2c <__extenddftf2+0x7c>
    ed58:	00062583          	lw	a1,0(a2)
    ed5c:	ffc62883          	lw	a7,-4(a2)
    ed60:	00f60e33          	add	t3,a2,a5
    ed64:	00d595b3          	sll	a1,a1,a3
    ed68:	0108d8b3          	srl	a7,a7,a6
    ed6c:	0115e5b3          	or	a1,a1,a7
    ed70:	00be2023          	sw	a1,0(t3)
    ed74:	ffc60613          	addi	a2,a2,-4
    ed78:	f4dff06f          	j	ecc4 <__extenddftf2+0x114>
    ed7c:	02050863          	beqz	a0,edac <__extenddftf2+0x1fc>
    ed80:	01c79713          	slli	a4,a5,0x1c
    ed84:	0045d693          	srli	a3,a1,0x4
    ed88:	00d76733          	or	a4,a4,a3
    ed8c:	00e12c23          	sw	a4,24(sp)
    ed90:	0047d793          	srli	a5,a5,0x4
    ed94:	00008737          	lui	a4,0x8
    ed98:	01c59413          	slli	s0,a1,0x1c
    ed9c:	00e7e7b3          	or	a5,a5,a4
    eda0:	00812a23          	sw	s0,20(sp)
    eda4:	00012823          	sw	zero,16(sp)
    eda8:	00f12e23          	sw	a5,28(sp)
    edac:	00008737          	lui	a4,0x8
    edb0:	fff70713          	addi	a4,a4,-1 # 7fff <_vfiprintf_r+0x17f>
    edb4:	e79ff06f          	j	ec2c <__extenddftf2+0x7c>

0000edb8 <__trunctfdf2>:
    edb8:	00c52583          	lw	a1,12(a0)
    edbc:	00852783          	lw	a5,8(a0)
    edc0:	00052683          	lw	a3,0(a0)
    edc4:	fe010113          	addi	sp,sp,-32
    edc8:	00452703          	lw	a4,4(a0)
    edcc:	00f12423          	sw	a5,8(sp)
    edd0:	00f12c23          	sw	a5,24(sp)
    edd4:	01059793          	slli	a5,a1,0x10
    edd8:	0107d793          	srli	a5,a5,0x10
    eddc:	00d12023          	sw	a3,0(sp)
    ede0:	00d12823          	sw	a3,16(sp)
    ede4:	01010613          	addi	a2,sp,16
    ede8:	00159693          	slli	a3,a1,0x1
    edec:	00b12623          	sw	a1,12(sp)
    edf0:	00f12e23          	sw	a5,28(sp)
    edf4:	00e12223          	sw	a4,4(sp)
    edf8:	00e12a23          	sw	a4,20(sp)
    edfc:	0116d693          	srli	a3,a3,0x11
    ee00:	01f5d593          	srli	a1,a1,0x1f
    ee04:	01c10793          	addi	a5,sp,28
    ee08:	00060e13          	mv	t3,a2
    ee0c:	0007a703          	lw	a4,0(a5)
    ee10:	ffc7a503          	lw	a0,-4(a5)
    ee14:	ffc78793          	addi	a5,a5,-4
    ee18:	00371713          	slli	a4,a4,0x3
    ee1c:	01d55513          	srli	a0,a0,0x1d
    ee20:	00a76733          	or	a4,a4,a0
    ee24:	00e7a223          	sw	a4,4(a5)
    ee28:	fef612e3          	bne	a2,a5,ee0c <__trunctfdf2+0x54>
    ee2c:	01012503          	lw	a0,16(sp)
    ee30:	00008737          	lui	a4,0x8
    ee34:	00168793          	addi	a5,a3,1
    ee38:	00351513          	slli	a0,a0,0x3
    ee3c:	ffe70713          	addi	a4,a4,-2 # 7ffe <_vfiprintf_r+0x17e>
    ee40:	00a12823          	sw	a0,16(sp)
    ee44:	00e7f7b3          	and	a5,a5,a4
    ee48:	20078e63          	beqz	a5,f064 <__trunctfdf2+0x2ac>
    ee4c:	ffffc7b7          	lui	a5,0xffffc
    ee50:	40078793          	addi	a5,a5,1024 # ffffc400 <__ctr0_io_space_begin+0xffffc600>
    ee54:	00f686b3          	add	a3,a3,a5
    ee58:	7fe00793          	li	a5,2046
    ee5c:	28d7ca63          	blt	a5,a3,f0f0 <__trunctfdf2+0x338>
    ee60:	0cd05863          	blez	a3,ef30 <__trunctfdf2+0x178>
    ee64:	01812603          	lw	a2,24(sp)
    ee68:	01c12783          	lw	a5,28(sp)
    ee6c:	01412703          	lw	a4,20(sp)
    ee70:	01c65813          	srli	a6,a2,0x1c
    ee74:	00479793          	slli	a5,a5,0x4
    ee78:	0107e7b3          	or	a5,a5,a6
    ee7c:	00f12a23          	sw	a5,20(sp)
    ee80:	00471793          	slli	a5,a4,0x4
    ee84:	00a7e7b3          	or	a5,a5,a0
    ee88:	01c75713          	srli	a4,a4,0x1c
    ee8c:	00461613          	slli	a2,a2,0x4
    ee90:	00f037b3          	snez	a5,a5
    ee94:	00c76733          	or	a4,a4,a2
    ee98:	00e7e7b3          	or	a5,a5,a4
    ee9c:	01412703          	lw	a4,20(sp)
    eea0:	0077f613          	andi	a2,a5,7
    eea4:	02060063          	beqz	a2,eec4 <__trunctfdf2+0x10c>
    eea8:	00f7f613          	andi	a2,a5,15
    eeac:	00400513          	li	a0,4
    eeb0:	00a60a63          	beq	a2,a0,eec4 <__trunctfdf2+0x10c>
    eeb4:	00478613          	addi	a2,a5,4
    eeb8:	00f63533          	sltu	a0,a2,a5
    eebc:	00a70733          	add	a4,a4,a0
    eec0:	00060793          	mv	a5,a2
    eec4:	00800637          	lui	a2,0x800
    eec8:	00c77633          	and	a2,a4,a2
    eecc:	1e060863          	beqz	a2,f0bc <__trunctfdf2+0x304>
    eed0:	ff800537          	lui	a0,0xff800
    eed4:	fff50513          	addi	a0,a0,-1 # ff7fffff <__ctr0_io_space_begin+0xff8001ff>
    eed8:	00168693          	addi	a3,a3,1
    eedc:	7ff00813          	li	a6,2047
    eee0:	00a77533          	and	a0,a4,a0
    eee4:	00000613          	li	a2,0
    eee8:	00000713          	li	a4,0
    eeec:	01068a63          	beq	a3,a6,ef00 <__trunctfdf2+0x148>
    eef0:	0037d793          	srli	a5,a5,0x3
    eef4:	01d51613          	slli	a2,a0,0x1d
    eef8:	00f66633          	or	a2,a2,a5
    eefc:	00355713          	srli	a4,a0,0x3
    ef00:	7ff007b7          	lui	a5,0x7ff00
    ef04:	01469693          	slli	a3,a3,0x14
    ef08:	00c71713          	slli	a4,a4,0xc
    ef0c:	00f6f6b3          	and	a3,a3,a5
    ef10:	00c75713          	srli	a4,a4,0xc
    ef14:	01f59593          	slli	a1,a1,0x1f
    ef18:	00e6e6b3          	or	a3,a3,a4
    ef1c:	00b6e7b3          	or	a5,a3,a1
    ef20:	00060513          	mv	a0,a2
    ef24:	00078593          	mv	a1,a5
    ef28:	02010113          	addi	sp,sp,32
    ef2c:	00008067          	ret
    ef30:	fcc00793          	li	a5,-52
    ef34:	16f6ce63          	blt	a3,a5,f0b0 <__trunctfdf2+0x2f8>
    ef38:	01c12783          	lw	a5,28(sp)
    ef3c:	00080737          	lui	a4,0x80
    ef40:	00060813          	mv	a6,a2
    ef44:	00f76eb3          	or	t4,a4,a5
    ef48:	03d00793          	li	a5,61
    ef4c:	40d787b3          	sub	a5,a5,a3
    ef50:	4057d693          	srai	a3,a5,0x5
    ef54:	01f7f713          	andi	a4,a5,31
    ef58:	01d12e23          	sw	t4,28(sp)
    ef5c:	00000513          	li	a0,0
    ef60:	00000793          	li	a5,0
    ef64:	00082883          	lw	a7,0(a6)
    ef68:	00150513          	addi	a0,a0,1
    ef6c:	00480813          	addi	a6,a6,4
    ef70:	0117e7b3          	or	a5,a5,a7
    ef74:	fea698e3          	bne	a3,a0,ef64 <__trunctfdf2+0x1ac>
    ef78:	00300513          	li	a0,3
    ef7c:	40d50533          	sub	a0,a0,a3
    ef80:	00269813          	slli	a6,a3,0x2
    ef84:	02071463          	bnez	a4,efac <__trunctfdf2+0x1f4>
    ef88:	010e08b3          	add	a7,t3,a6
    ef8c:	0008a883          	lw	a7,0(a7)
    ef90:	00170713          	addi	a4,a4,1 # 80001 <__crt0_copy_data_src_begin+0x70281>
    ef94:	004e0e13          	addi	t3,t3,4
    ef98:	ff1e2e23          	sw	a7,-4(t3)
    ef9c:	fee556e3          	bge	a0,a4,ef88 <__trunctfdf2+0x1d0>
    efa0:	00400713          	li	a4,4
    efa4:	40d706b3          	sub	a3,a4,a3
    efa8:	0480006f          	j	eff0 <__trunctfdf2+0x238>
    efac:	02080893          	addi	a7,a6,32
    efb0:	002888b3          	add	a7,a7,sp
    efb4:	ff08a883          	lw	a7,-16(a7)
    efb8:	02000313          	li	t1,32
    efbc:	40e30333          	sub	t1,t1,a4
    efc0:	006898b3          	sll	a7,a7,t1
    efc4:	0117e7b3          	or	a5,a5,a7
    efc8:	01060833          	add	a6,a2,a6
    efcc:	00000f13          	li	t5,0
    efd0:	06af4663          	blt	t5,a0,f03c <__trunctfdf2+0x284>
    efd4:	00251513          	slli	a0,a0,0x2
    efd8:	02050513          	addi	a0,a0,32
    efdc:	00400813          	li	a6,4
    efe0:	00250533          	add	a0,a0,sp
    efe4:	00eed733          	srl	a4,t4,a4
    efe8:	40d806b3          	sub	a3,a6,a3
    efec:	fee52823          	sw	a4,-16(a0)
    eff0:	00400513          	li	a0,4
    eff4:	40d50533          	sub	a0,a0,a3
    eff8:	00269693          	slli	a3,a3,0x2
    effc:	00d60733          	add	a4,a2,a3
    f000:	00251693          	slli	a3,a0,0x2
    f004:	00800613          	li	a2,8
    f008:	00c6ea63          	bltu	a3,a2,f01c <__trunctfdf2+0x264>
    f00c:	00072023          	sw	zero,0(a4)
    f010:	00072223          	sw	zero,4(a4)
    f014:	ff868693          	addi	a3,a3,-8
    f018:	00870713          	addi	a4,a4,8
    f01c:	00400613          	li	a2,4
    f020:	00c6e463          	bltu	a3,a2,f028 <__trunctfdf2+0x270>
    f024:	00072023          	sw	zero,0(a4)
    f028:	01012703          	lw	a4,16(sp)
    f02c:	00f037b3          	snez	a5,a5
    f030:	00000693          	li	a3,0
    f034:	00e7e7b3          	or	a5,a5,a4
    f038:	e65ff06f          	j	ee9c <__trunctfdf2+0xe4>
    f03c:	00082883          	lw	a7,0(a6)
    f040:	00482f83          	lw	t6,4(a6)
    f044:	00480813          	addi	a6,a6,4
    f048:	00e8d8b3          	srl	a7,a7,a4
    f04c:	006f9fb3          	sll	t6,t6,t1
    f050:	01f8e8b3          	or	a7,a7,t6
    f054:	011e2023          	sw	a7,0(t3)
    f058:	001f0f13          	addi	t5,t5,1
    f05c:	004e0e13          	addi	t3,t3,4
    f060:	f71ff06f          	j	efd0 <__trunctfdf2+0x218>
    f064:	08068863          	beqz	a3,f0f4 <__trunctfdf2+0x33c>
    f068:	01412783          	lw	a5,20(sp)
    f06c:	01812703          	lw	a4,24(sp)
    f070:	01c12683          	lw	a3,28(sp)
    f074:	00f76633          	or	a2,a4,a5
    f078:	00d66633          	or	a2,a2,a3
    f07c:	00a66633          	or	a2,a2,a0
    f080:	08060063          	beqz	a2,f100 <__trunctfdf2+0x348>
    f084:	00471613          	slli	a2,a4,0x4
    f088:	00469693          	slli	a3,a3,0x4
    f08c:	01c7d793          	srli	a5,a5,0x1c
    f090:	01c75713          	srli	a4,a4,0x1c
    f094:	00d76733          	or	a4,a4,a3
    f098:	00c7e7b3          	or	a5,a5,a2
    f09c:	004006b7          	lui	a3,0x400
    f0a0:	00d76733          	or	a4,a4,a3
    f0a4:	ff87f793          	andi	a5,a5,-8
    f0a8:	7ff00693          	li	a3,2047
    f0ac:	df5ff06f          	j	eea0 <__trunctfdf2+0xe8>
    f0b0:	00000693          	li	a3,0
    f0b4:	00500793          	li	a5,5
    f0b8:	00000713          	li	a4,0
    f0bc:	0037d793          	srli	a5,a5,0x3
    f0c0:	01d71613          	slli	a2,a4,0x1d
    f0c4:	00f66633          	or	a2,a2,a5
    f0c8:	7ff00793          	li	a5,2047
    f0cc:	00375713          	srli	a4,a4,0x3
    f0d0:	e2f698e3          	bne	a3,a5,ef00 <__trunctfdf2+0x148>
    f0d4:	00e66633          	or	a2,a2,a4
    f0d8:	00000713          	li	a4,0
    f0dc:	e20602e3          	beqz	a2,ef00 <__trunctfdf2+0x148>
    f0e0:	00080737          	lui	a4,0x80
    f0e4:	00000613          	li	a2,0
    f0e8:	00000593          	li	a1,0
    f0ec:	e15ff06f          	j	ef00 <__trunctfdf2+0x148>
    f0f0:	7ff00693          	li	a3,2047
    f0f4:	00000713          	li	a4,0
    f0f8:	00000613          	li	a2,0
    f0fc:	e05ff06f          	j	ef00 <__trunctfdf2+0x148>
    f100:	00000713          	li	a4,0
    f104:	7ff00693          	li	a3,2047
    f108:	df9ff06f          	j	ef00 <__trunctfdf2+0x148>

0000f10c <__clzsi2>:
    f10c:	000107b7          	lui	a5,0x10
    f110:	02f57a63          	bgeu	a0,a5,f144 <__clzsi2+0x38>
    f114:	10053793          	sltiu	a5,a0,256
    f118:	0017c793          	xori	a5,a5,1
    f11c:	00379793          	slli	a5,a5,0x3
    f120:	00010737          	lui	a4,0x10
    f124:	02000693          	li	a3,32
    f128:	40f686b3          	sub	a3,a3,a5
    f12c:	00f55533          	srl	a0,a0,a5
    f130:	c8070793          	addi	a5,a4,-896 # fc80 <__clz_tab>
    f134:	00a787b3          	add	a5,a5,a0
    f138:	0007c503          	lbu	a0,0(a5) # 10000 <__crt0_copy_data_src_begin+0x280>
    f13c:	40a68533          	sub	a0,a3,a0
    f140:	00008067          	ret
    f144:	01000737          	lui	a4,0x1000
    f148:	01000793          	li	a5,16
    f14c:	fce56ae3          	bltu	a0,a4,f120 <__clzsi2+0x14>
    f150:	01800793          	li	a5,24
    f154:	fcdff06f          	j	f120 <__clzsi2+0x14>
