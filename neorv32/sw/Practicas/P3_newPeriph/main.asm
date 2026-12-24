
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
      e0:	45458593          	addi	a1,a1,1108 # 1530 <__crt0_copy_data_src_begin>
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
     190:	b0050513          	addi	a0,a0,-1280 # 4b00 <__crt0_copy_data_src_begin+0x35d0>
     194:	00112623          	sw	ra,12(sp)
     198:	33d000ef          	jal	ra,cd4 <neorv32_uart0_setup>
     19c:	424000ef          	jal	ra,5c0 <neorv32_gpio_available>
     1a0:	00050c63          	beqz	a0,1b8 <main+0x38>
     1a4:	195000ef          	jal	ra,b38 <neorv32_rte_setup>
     1a8:	00001537          	lui	a0,0x1
     1ac:	22850513          	addi	a0,a0,552 # 1228 <__etext+0x144>
     1b0:	3e9000ef          	jal	ra,d98 <neorv32_uart0_print>
     1b4:	13c000ef          	jal	ra,2f0 <newPeriph_demo>
     1b8:	00001537          	lui	a0,0x1
     1bc:	20450513          	addi	a0,a0,516 # 1204 <__etext+0x120>
     1c0:	3d9000ef          	jal	ra,d98 <neorv32_uart0_print>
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
     1e8:	25878793          	addi	a5,a5,600 # 1258 <CSWTCH.10>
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
     224:	3ac000ef          	jal	ra,5d0 <neorv32_gpio_pin_set>
     228:	00600513          	li	a0,6
     22c:	3a4000ef          	jal	ra,5d0 <neorv32_gpio_pin_set>
     230:	00700513          	li	a0,7
     234:	39c000ef          	jal	ra,5d0 <neorv32_gpio_pin_set>
     238:	00800513          	li	a0,8
     23c:	394000ef          	jal	ra,5d0 <neorv32_gpio_pin_set>
     240:	00000493          	li	s1,0
     244:	80000a37          	lui	s4,0x80000
     248:	800009b7          	lui	s3,0x80000
     24c:	00400a93          	li	s5,4
     250:	00548913          	addi	s2,s1,5
     254:	00090513          	mv	a0,s2
     258:	3a8000ef          	jal	ra,600 <neorv32_gpio_pin_clr>
     25c:	00100513          	li	a0,1
     260:	2a4000ef          	jal	ra,504 <neorv32_cpu_delay_ms>
     264:	00000413          	li	s0,0
     268:	00340513          	addi	a0,s0,3
     26c:	3c8000ef          	jal	ra,634 <neorv32_gpio_pin_get>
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
     2c8:	308000ef          	jal	ra,5d0 <neorv32_gpio_pin_set>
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
     2f4:	02912223          	sw	s1,36(sp)
     2f8:	00100513          	li	a0,1
     2fc:	00000593          	li	a1,0
     300:	900004b7          	lui	s1,0x90000
     304:	02812423          	sw	s0,40(sp)
     308:	03212023          	sw	s2,32(sp)
     30c:	01312e23          	sw	s3,28(sp)
     310:	01412c23          	sw	s4,24(sp)
     314:	01512a23          	sw	s5,20(sp)
     318:	01612823          	sw	s6,16(sp)
     31c:	01712623          	sw	s7,12(sp)
     320:	01812423          	sw	s8,8(sp)
     324:	02112623          	sw	ra,44(sp)
     328:	01912223          	sw	s9,4(sp)
     32c:	01a12023          	sw	s10,0(sp)
     330:	00000413          	li	s0,0
     334:	324000ef          	jal	ra,658 <neorv32_gpio_port_set>
     338:	00001ab7          	lui	s5,0x1
     33c:	00001a37          	lui	s4,0x1
     340:	00001b37          	lui	s6,0x1
     344:	00448b93          	addi	s7,s1,4 # 90000004 <__ctr0_io_space_begin+0x90000204>
     348:	00001c37          	lui	s8,0x1
     34c:	00001937          	lui	s2,0x1
     350:	000019b7          	lui	s3,0x1
     354:	eadff0ef          	jal	ra,200 <leerKeypad>
     358:	00050593          	mv	a1,a0
     35c:	fe050ce3          	beqz	a0,354 <newPeriph_demo+0x64>
     360:	fd050c93          	addi	s9,a0,-48
     364:	0ffcfc93          	zext.b	s9,s9
     368:	00900793          	li	a5,9
     36c:	0397e263          	bltu	a5,s9,390 <newPeriph_demo+0xa0>
     370:	00001537          	lui	a0,0x1
     374:	00040613          	mv	a2,s0
     378:	0e450513          	addi	a0,a0,228 # 10e4 <__etext>
     37c:	275000ef          	jal	ra,df0 <neorv32_uart0_printf>
     380:	00241793          	slli	a5,s0,0x2
     384:	009787b3          	add	a5,a5,s1
     388:	0197a023          	sw	s9,0(a5)
     38c:	fc9ff06f          	j	354 <newPeriph_demo+0x64>
     390:	04600793          	li	a5,70
     394:	02f51463          	bne	a0,a5,3bc <newPeriph_demo+0xcc>
     398:	00040593          	mv	a1,s0
     39c:	10c90513          	addi	a0,s2,268 # 110c <__etext+0x28>
     3a0:	251000ef          	jal	ra,df0 <neorv32_uart0_printf>
     3a4:	00241593          	slli	a1,s0,0x2
     3a8:	009585b3          	add	a1,a1,s1
     3ac:	0005a583          	lw	a1,0(a1)
     3b0:	12498513          	addi	a0,s3,292 # 1124 <__etext+0x40>
     3b4:	23d000ef          	jal	ra,df0 <neorv32_uart0_printf>
     3b8:	f9dff06f          	j	354 <newPeriph_demo+0x64>
     3bc:	04500793          	li	a5,69
     3c0:	04f51063          	bne	a0,a5,400 <newPeriph_demo+0x110>
     3c4:	00140413          	addi	s0,s0,1
     3c8:	00500793          	li	a5,5
     3cc:	00f41463          	bne	s0,a5,3d4 <newPeriph_demo+0xe4>
     3d0:	00000413          	li	s0,0
     3d4:	00001537          	lui	a0,0x1
     3d8:	00040593          	mv	a1,s0
     3dc:	14050513          	addi	a0,a0,320 # 1140 <__etext+0x5c>
     3e0:	211000ef          	jal	ra,df0 <neorv32_uart0_printf>
     3e4:	00140793          	addi	a5,s0,1
     3e8:	00100513          	li	a0,1
     3ec:	00f51533          	sll	a0,a0,a5
     3f0:	fff50513          	addi	a0,a0,-1
     3f4:	41f55593          	srai	a1,a0,0x1f
     3f8:	260000ef          	jal	ra,658 <neorv32_gpio_port_set>
     3fc:	f59ff06f          	j	354 <newPeriph_demo+0x64>
     400:	04400793          	li	a5,68
     404:	00f51c63          	bne	a0,a5,41c <newPeriph_demo+0x12c>
     408:	fff40413          	addi	s0,s0,-1
     40c:	fff00793          	li	a5,-1
     410:	fcf412e3          	bne	s0,a5,3d4 <newPeriph_demo+0xe4>
     414:	00400413          	li	s0,4
     418:	fbdff06f          	j	3d4 <newPeriph_demo+0xe4>
     41c:	04100793          	li	a5,65
     420:	04f51663          	bne	a0,a5,46c <newPeriph_demo+0x17c>
     424:	168c0513          	addi	a0,s8,360 # 1168 <__etext+0x84>
     428:	1c9000ef          	jal	ra,df0 <neorv32_uart0_printf>
     42c:	00000c93          	li	s9,0
     430:	00500d13          	li	s10,5
     434:	000c8593          	mv	a1,s9
     438:	10c90513          	addi	a0,s2,268
     43c:	1b5000ef          	jal	ra,df0 <neorv32_uart0_printf>
     440:	002c9593          	slli	a1,s9,0x2
     444:	009585b3          	add	a1,a1,s1
     448:	0005a583          	lw	a1,0(a1)
     44c:	12498513          	addi	a0,s3,292
     450:	001c8c93          	addi	s9,s9,1
     454:	19d000ef          	jal	ra,df0 <neorv32_uart0_printf>
     458:	fdac9ee3          	bne	s9,s10,434 <newPeriph_demo+0x144>
     45c:	00001537          	lui	a0,0x1
     460:	00040593          	mv	a1,s0
     464:	18850513          	addi	a0,a0,392 # 1188 <__etext+0xa4>
     468:	f4dff06f          	j	3b4 <newPeriph_demo+0xc4>
     46c:	04300793          	li	a5,67
     470:	02f51a63          	bne	a0,a5,4a4 <newPeriph_demo+0x1b4>
     474:	1a8b0513          	addi	a0,s6,424 # 11a8 <__etext+0xc4>
     478:	179000ef          	jal	ra,df0 <neorv32_uart0_printf>
     47c:	00000793          	li	a5,0
     480:	00f4a023          	sw	a5,0(s1)
     484:	00fba023          	sw	a5,0(s7)
     488:	00848713          	addi	a4,s1,8
     48c:	00f72023          	sw	a5,0(a4)
     490:	00c48713          	addi	a4,s1,12
     494:	00f72023          	sw	a5,0(a4)
     498:	01048713          	addi	a4,s1,16
     49c:	00f72023          	sw	a5,0(a4)
     4a0:	eb5ff06f          	j	354 <newPeriph_demo+0x64>
     4a4:	04200793          	li	a5,66
     4a8:	eaf516e3          	bne	a0,a5,354 <newPeriph_demo+0x64>
     4ac:	00241d13          	slli	s10,s0,0x2
     4b0:	009d0d33          	add	s10,s10,s1
     4b4:	000d2c83          	lw	s9,0(s10)
     4b8:	00040593          	mv	a1,s0
     4bc:	1d0a8513          	addi	a0,s5,464 # 11d0 <__etext+0xec>
     4c0:	131000ef          	jal	ra,df0 <neorv32_uart0_printf>
     4c4:	001c8593          	addi	a1,s9,1
     4c8:	0ff5f793          	zext.b	a5,a1
     4cc:	00fd2023          	sw	a5,0(s10)
     4d0:	1f4a0513          	addi	a0,s4,500 # 11f4 <__etext+0x110>
     4d4:	ee1ff06f          	j	3b4 <newPeriph_demo+0xc4>

000004d8 <neorv32_cpu_get_systime>:
     4d8:	ff010113          	addi	sp,sp,-16
     4dc:	c81026f3          	rdtimeh	a3
     4e0:	c0102773          	rdtime	a4
     4e4:	c81027f3          	rdtimeh	a5
     4e8:	fed79ae3          	bne	a5,a3,4dc <neorv32_cpu_get_systime+0x4>
     4ec:	00e12023          	sw	a4,0(sp)
     4f0:	00f12223          	sw	a5,4(sp)
     4f4:	00012503          	lw	a0,0(sp)
     4f8:	00412583          	lw	a1,4(sp)
     4fc:	01010113          	addi	sp,sp,16
     500:	00008067          	ret

00000504 <neorv32_cpu_delay_ms>:
     504:	fd010113          	addi	sp,sp,-48
     508:	00a12623          	sw	a0,12(sp)
     50c:	fe002503          	lw	a0,-32(zero) # ffffffe0 <__ctr0_io_space_begin+0x1e0>
     510:	3e800593          	li	a1,1000
     514:	02112623          	sw	ra,44(sp)
     518:	02812423          	sw	s0,40(sp)
     51c:	02912223          	sw	s1,36(sp)
     520:	03212023          	sw	s2,32(sp)
     524:	01312e23          	sw	s3,28(sp)
     528:	311000ef          	jal	ra,1038 <__hidden___udivsi3>
     52c:	00c12603          	lw	a2,12(sp)
     530:	00000693          	li	a3,0
     534:	00000593          	li	a1,0
     538:	26d000ef          	jal	ra,fa4 <__muldi3>
     53c:	00050413          	mv	s0,a0
     540:	00058993          	mv	s3,a1
     544:	f95ff0ef          	jal	ra,4d8 <neorv32_cpu_get_systime>
     548:	00058913          	mv	s2,a1
     54c:	00050493          	mv	s1,a0
     550:	f89ff0ef          	jal	ra,4d8 <neorv32_cpu_get_systime>
     554:	00b96663          	bltu	s2,a1,560 <neorv32_cpu_delay_ms+0x5c>
     558:	05259263          	bne	a1,s2,59c <neorv32_cpu_delay_ms+0x98>
     55c:	04a4f063          	bgeu	s1,a0,59c <neorv32_cpu_delay_ms+0x98>
     560:	008484b3          	add	s1,s1,s0
     564:	0084b433          	sltu	s0,s1,s0
     568:	01390933          	add	s2,s2,s3
     56c:	01240433          	add	s0,s0,s2
     570:	f69ff0ef          	jal	ra,4d8 <neorv32_cpu_get_systime>
     574:	fe85eee3          	bltu	a1,s0,570 <neorv32_cpu_delay_ms+0x6c>
     578:	00b41463          	bne	s0,a1,580 <neorv32_cpu_delay_ms+0x7c>
     57c:	fe956ae3          	bltu	a0,s1,570 <neorv32_cpu_delay_ms+0x6c>
     580:	02c12083          	lw	ra,44(sp)
     584:	02812403          	lw	s0,40(sp)
     588:	02412483          	lw	s1,36(sp)
     58c:	02012903          	lw	s2,32(sp)
     590:	01c12983          	lw	s3,28(sp)
     594:	03010113          	addi	sp,sp,48
     598:	00008067          	ret
     59c:	01c99993          	slli	s3,s3,0x1c
     5a0:	00445413          	srli	s0,s0,0x4
     5a4:	0089e433          	or	s0,s3,s0

000005a8 <__neorv32_cpu_delay_ms_start>:
     5a8:	00040a63          	beqz	s0,5bc <__neorv32_cpu_delay_ms_end>
     5ac:	00040863          	beqz	s0,5bc <__neorv32_cpu_delay_ms_end>
     5b0:	fff40413          	addi	s0,s0,-1
     5b4:	00000013          	nop
     5b8:	ff1ff06f          	j	5a8 <__neorv32_cpu_delay_ms_start>

000005bc <__neorv32_cpu_delay_ms_end>:
     5bc:	fc5ff06f          	j	580 <neorv32_cpu_delay_ms+0x7c>

000005c0 <neorv32_gpio_available>:
     5c0:	fe802503          	lw	a0,-24(zero) # ffffffe8 <__ctr0_io_space_begin+0x1e8>
     5c4:	01055513          	srli	a0,a0,0x10
     5c8:	00157513          	andi	a0,a0,1
     5cc:	00008067          	ret

000005d0 <neorv32_gpio_pin_set>:
     5d0:	00100793          	li	a5,1
     5d4:	01f00713          	li	a4,31
     5d8:	00a797b3          	sll	a5,a5,a0
     5dc:	00a74a63          	blt	a4,a0,5f0 <neorv32_gpio_pin_set+0x20>
     5e0:	fc802703          	lw	a4,-56(zero) # ffffffc8 <__ctr0_io_space_begin+0x1c8>
     5e4:	00f767b3          	or	a5,a4,a5
     5e8:	fcf02423          	sw	a5,-56(zero) # ffffffc8 <__ctr0_io_space_begin+0x1c8>
     5ec:	00008067          	ret
     5f0:	fcc02703          	lw	a4,-52(zero) # ffffffcc <__ctr0_io_space_begin+0x1cc>
     5f4:	00f767b3          	or	a5,a4,a5
     5f8:	fcf02623          	sw	a5,-52(zero) # ffffffcc <__ctr0_io_space_begin+0x1cc>
     5fc:	00008067          	ret

00000600 <neorv32_gpio_pin_clr>:
     600:	00100793          	li	a5,1
     604:	00a797b3          	sll	a5,a5,a0
     608:	01f00713          	li	a4,31
     60c:	fff7c793          	not	a5,a5
     610:	00a74a63          	blt	a4,a0,624 <neorv32_gpio_pin_clr+0x24>
     614:	fc802703          	lw	a4,-56(zero) # ffffffc8 <__ctr0_io_space_begin+0x1c8>
     618:	00f777b3          	and	a5,a4,a5
     61c:	fcf02423          	sw	a5,-56(zero) # ffffffc8 <__ctr0_io_space_begin+0x1c8>
     620:	00008067          	ret
     624:	fcc02703          	lw	a4,-52(zero) # ffffffcc <__ctr0_io_space_begin+0x1cc>
     628:	00f777b3          	and	a5,a4,a5
     62c:	fcf02623          	sw	a5,-52(zero) # ffffffcc <__ctr0_io_space_begin+0x1cc>
     630:	00008067          	ret

00000634 <neorv32_gpio_pin_get>:
     634:	00100793          	li	a5,1
     638:	01f00713          	li	a4,31
     63c:	00a797b3          	sll	a5,a5,a0
     640:	00a74863          	blt	a4,a0,650 <neorv32_gpio_pin_get+0x1c>
     644:	fc002703          	lw	a4,-64(zero) # ffffffc0 <__ctr0_io_space_begin+0x1c0>
     648:	00f77533          	and	a0,a4,a5
     64c:	00008067          	ret
     650:	fc402703          	lw	a4,-60(zero) # ffffffc4 <__ctr0_io_space_begin+0x1c4>
     654:	ff5ff06f          	j	648 <neorv32_gpio_pin_get+0x14>

00000658 <neorv32_gpio_port_set>:
     658:	fc000793          	li	a5,-64
     65c:	00a7a423          	sw	a0,8(a5)
     660:	00b7a623          	sw	a1,12(a5)
     664:	00008067          	ret
     668:	0000                	.2byte	0x0
     66a:	0000                	.2byte	0x0
     66c:	0000                	.2byte	0x0
     66e:	0000                	.2byte	0x0

00000670 <__neorv32_rte_core>:
     670:	fc010113          	addi	sp,sp,-64
     674:	02112e23          	sw	ra,60(sp)
     678:	02512c23          	sw	t0,56(sp)
     67c:	02612a23          	sw	t1,52(sp)
     680:	02712823          	sw	t2,48(sp)
     684:	02a12623          	sw	a0,44(sp)
     688:	02b12423          	sw	a1,40(sp)
     68c:	02c12223          	sw	a2,36(sp)
     690:	02d12023          	sw	a3,32(sp)
     694:	00e12e23          	sw	a4,28(sp)
     698:	00f12c23          	sw	a5,24(sp)
     69c:	01012a23          	sw	a6,20(sp)
     6a0:	01112823          	sw	a7,16(sp)
     6a4:	01c12623          	sw	t3,12(sp)
     6a8:	01d12423          	sw	t4,8(sp)
     6ac:	01e12223          	sw	t5,4(sp)
     6b0:	01f12023          	sw	t6,0(sp)
     6b4:	34102773          	csrr	a4,mepc
     6b8:	34071073          	csrw	mscratch,a4
     6bc:	342027f3          	csrr	a5,mcause
     6c0:	0807ca63          	bltz	a5,754 <__neorv32_rte_core+0xe4>
     6c4:	00071683          	lh	a3,0(a4)
     6c8:	00300593          	li	a1,3
     6cc:	0036f693          	andi	a3,a3,3
     6d0:	00270613          	addi	a2,a4,2
     6d4:	00b69463          	bne	a3,a1,6dc <__neorv32_rte_core+0x6c>
     6d8:	00470613          	addi	a2,a4,4
     6dc:	34161073          	csrw	mepc,a2
     6e0:	00b00713          	li	a4,11
     6e4:	04f77c63          	bgeu	a4,a5,73c <__neorv32_rte_core+0xcc>
     6e8:	000017b7          	lui	a5,0x1
     6ec:	92078793          	addi	a5,a5,-1760 # 920 <__neorv32_rte_debug_exc_handler>
     6f0:	000780e7          	jalr	a5
     6f4:	03c12083          	lw	ra,60(sp)
     6f8:	03812283          	lw	t0,56(sp)
     6fc:	03412303          	lw	t1,52(sp)
     700:	03012383          	lw	t2,48(sp)
     704:	02c12503          	lw	a0,44(sp)
     708:	02812583          	lw	a1,40(sp)
     70c:	02412603          	lw	a2,36(sp)
     710:	02012683          	lw	a3,32(sp)
     714:	01c12703          	lw	a4,28(sp)
     718:	01812783          	lw	a5,24(sp)
     71c:	01412803          	lw	a6,20(sp)
     720:	01012883          	lw	a7,16(sp)
     724:	00c12e03          	lw	t3,12(sp)
     728:	00812e83          	lw	t4,8(sp)
     72c:	00412f03          	lw	t5,4(sp)
     730:	00012f83          	lw	t6,0(sp)
     734:	04010113          	addi	sp,sp,64
     738:	30200073          	mret
     73c:	00001737          	lui	a4,0x1
     740:	00279793          	slli	a5,a5,0x2
     744:	26870713          	addi	a4,a4,616 # 1268 <CSWTCH.10+0x10>
     748:	00e787b3          	add	a5,a5,a4
     74c:	0007a783          	lw	a5,0(a5)
     750:	00078067          	jr	a5
     754:	80000737          	lui	a4,0x80000
     758:	ffd74713          	xori	a4,a4,-3
     75c:	00e787b3          	add	a5,a5,a4
     760:	01c00713          	li	a4,28
     764:	f8f762e3          	bltu	a4,a5,6e8 <__neorv32_rte_core+0x78>
     768:	00001737          	lui	a4,0x1
     76c:	00279793          	slli	a5,a5,0x2
     770:	29870713          	addi	a4,a4,664 # 1298 <CSWTCH.10+0x40>
     774:	00e787b3          	add	a5,a5,a4
     778:	0007a783          	lw	a5,0(a5)
     77c:	00078067          	jr	a5
     780:	800007b7          	lui	a5,0x80000
     784:	0047a783          	lw	a5,4(a5) # 80000004 <__ctr0_io_space_begin+0x80000204>
     788:	f69ff06f          	j	6f0 <__neorv32_rte_core+0x80>
     78c:	800007b7          	lui	a5,0x80000
     790:	0087a783          	lw	a5,8(a5) # 80000008 <__ctr0_io_space_begin+0x80000208>
     794:	f5dff06f          	j	6f0 <__neorv32_rte_core+0x80>
     798:	800007b7          	lui	a5,0x80000
     79c:	00c7a783          	lw	a5,12(a5) # 8000000c <__ctr0_io_space_begin+0x8000020c>
     7a0:	f51ff06f          	j	6f0 <__neorv32_rte_core+0x80>
     7a4:	800007b7          	lui	a5,0x80000
     7a8:	0107a783          	lw	a5,16(a5) # 80000010 <__ctr0_io_space_begin+0x80000210>
     7ac:	f45ff06f          	j	6f0 <__neorv32_rte_core+0x80>
     7b0:	800007b7          	lui	a5,0x80000
     7b4:	0147a783          	lw	a5,20(a5) # 80000014 <__ctr0_io_space_begin+0x80000214>
     7b8:	f39ff06f          	j	6f0 <__neorv32_rte_core+0x80>
     7bc:	800007b7          	lui	a5,0x80000
     7c0:	0187a783          	lw	a5,24(a5) # 80000018 <__ctr0_io_space_begin+0x80000218>
     7c4:	f2dff06f          	j	6f0 <__neorv32_rte_core+0x80>
     7c8:	800007b7          	lui	a5,0x80000
     7cc:	01c7a783          	lw	a5,28(a5) # 8000001c <__ctr0_io_space_begin+0x8000021c>
     7d0:	f21ff06f          	j	6f0 <__neorv32_rte_core+0x80>
     7d4:	800007b7          	lui	a5,0x80000
     7d8:	0207a783          	lw	a5,32(a5) # 80000020 <__ctr0_io_space_begin+0x80000220>
     7dc:	f15ff06f          	j	6f0 <__neorv32_rte_core+0x80>
     7e0:	800007b7          	lui	a5,0x80000
     7e4:	0247a783          	lw	a5,36(a5) # 80000024 <__ctr0_io_space_begin+0x80000224>
     7e8:	f09ff06f          	j	6f0 <__neorv32_rte_core+0x80>
     7ec:	800007b7          	lui	a5,0x80000
     7f0:	0287a783          	lw	a5,40(a5) # 80000028 <__ctr0_io_space_begin+0x80000228>
     7f4:	efdff06f          	j	6f0 <__neorv32_rte_core+0x80>
     7f8:	800007b7          	lui	a5,0x80000
     7fc:	02c7a783          	lw	a5,44(a5) # 8000002c <__ctr0_io_space_begin+0x8000022c>
     800:	ef1ff06f          	j	6f0 <__neorv32_rte_core+0x80>
     804:	800007b7          	lui	a5,0x80000
     808:	0307a783          	lw	a5,48(a5) # 80000030 <__ctr0_io_space_begin+0x80000230>
     80c:	ee5ff06f          	j	6f0 <__neorv32_rte_core+0x80>
     810:	800007b7          	lui	a5,0x80000
     814:	0347a783          	lw	a5,52(a5) # 80000034 <__ctr0_io_space_begin+0x80000234>
     818:	ed9ff06f          	j	6f0 <__neorv32_rte_core+0x80>
     81c:	800007b7          	lui	a5,0x80000
     820:	0387a783          	lw	a5,56(a5) # 80000038 <__ctr0_io_space_begin+0x80000238>
     824:	ecdff06f          	j	6f0 <__neorv32_rte_core+0x80>
     828:	800007b7          	lui	a5,0x80000
     82c:	03c7a783          	lw	a5,60(a5) # 8000003c <__ctr0_io_space_begin+0x8000023c>
     830:	ec1ff06f          	j	6f0 <__neorv32_rte_core+0x80>
     834:	800007b7          	lui	a5,0x80000
     838:	0407a783          	lw	a5,64(a5) # 80000040 <__ctr0_io_space_begin+0x80000240>
     83c:	eb5ff06f          	j	6f0 <__neorv32_rte_core+0x80>
     840:	8441a783          	lw	a5,-1980(gp) # 80000044 <__neorv32_rte_vector_lut+0x40>
     844:	eadff06f          	j	6f0 <__neorv32_rte_core+0x80>
     848:	8481a783          	lw	a5,-1976(gp) # 80000048 <__neorv32_rte_vector_lut+0x44>
     84c:	ea5ff06f          	j	6f0 <__neorv32_rte_core+0x80>
     850:	84c1a783          	lw	a5,-1972(gp) # 8000004c <__neorv32_rte_vector_lut+0x48>
     854:	e9dff06f          	j	6f0 <__neorv32_rte_core+0x80>
     858:	8501a783          	lw	a5,-1968(gp) # 80000050 <__neorv32_rte_vector_lut+0x4c>
     85c:	e95ff06f          	j	6f0 <__neorv32_rte_core+0x80>
     860:	8541a783          	lw	a5,-1964(gp) # 80000054 <__neorv32_rte_vector_lut+0x50>
     864:	e8dff06f          	j	6f0 <__neorv32_rte_core+0x80>
     868:	8581a783          	lw	a5,-1960(gp) # 80000058 <__neorv32_rte_vector_lut+0x54>
     86c:	e85ff06f          	j	6f0 <__neorv32_rte_core+0x80>
     870:	85c1a783          	lw	a5,-1956(gp) # 8000005c <__neorv32_rte_vector_lut+0x58>
     874:	e7dff06f          	j	6f0 <__neorv32_rte_core+0x80>
     878:	8601a783          	lw	a5,-1952(gp) # 80000060 <__neorv32_rte_vector_lut+0x5c>
     87c:	e75ff06f          	j	6f0 <__neorv32_rte_core+0x80>
     880:	8641a783          	lw	a5,-1948(gp) # 80000064 <__neorv32_rte_vector_lut+0x60>
     884:	e6dff06f          	j	6f0 <__neorv32_rte_core+0x80>
     888:	8681a783          	lw	a5,-1944(gp) # 80000068 <__neorv32_rte_vector_lut+0x64>
     88c:	e65ff06f          	j	6f0 <__neorv32_rte_core+0x80>
     890:	86c1a783          	lw	a5,-1940(gp) # 8000006c <__neorv32_rte_vector_lut+0x68>
     894:	e5dff06f          	j	6f0 <__neorv32_rte_core+0x80>
     898:	8701a783          	lw	a5,-1936(gp) # 80000070 <__neorv32_rte_vector_lut+0x6c>
     89c:	e55ff06f          	j	6f0 <__neorv32_rte_core+0x80>
     8a0:	8741a783          	lw	a5,-1932(gp) # 80000074 <__neorv32_rte_vector_lut+0x70>
     8a4:	e4dff06f          	j	6f0 <__neorv32_rte_core+0x80>
     8a8:	0000                	.2byte	0x0
     8aa:	0000                	.2byte	0x0
     8ac:	0000                	.2byte	0x0
     8ae:	0000                	.2byte	0x0

000008b0 <__neorv32_rte_print_hex_word>:
     8b0:	fe010113          	addi	sp,sp,-32
     8b4:	01212823          	sw	s2,16(sp)
     8b8:	00050913          	mv	s2,a0
     8bc:	00001537          	lui	a0,0x1
     8c0:	00912a23          	sw	s1,20(sp)
     8c4:	30c50513          	addi	a0,a0,780 # 130c <CSWTCH.10+0xb4>
     8c8:	000014b7          	lui	s1,0x1
     8cc:	00812c23          	sw	s0,24(sp)
     8d0:	01312623          	sw	s3,12(sp)
     8d4:	00112e23          	sw	ra,28(sp)
     8d8:	01c00413          	li	s0,28
     8dc:	4bc000ef          	jal	ra,d98 <neorv32_uart0_print>
     8e0:	50048493          	addi	s1,s1,1280 # 1500 <hex_symbols.0>
     8e4:	ffc00993          	li	s3,-4
     8e8:	008957b3          	srl	a5,s2,s0
     8ec:	00f7f793          	andi	a5,a5,15
     8f0:	00f487b3          	add	a5,s1,a5
     8f4:	0007c503          	lbu	a0,0(a5)
     8f8:	ffc40413          	addi	s0,s0,-4
     8fc:	484000ef          	jal	ra,d80 <neorv32_uart0_putc>
     900:	ff3414e3          	bne	s0,s3,8e8 <__neorv32_rte_print_hex_word+0x38>
     904:	01c12083          	lw	ra,28(sp)
     908:	01812403          	lw	s0,24(sp)
     90c:	01412483          	lw	s1,20(sp)
     910:	01012903          	lw	s2,16(sp)
     914:	00c12983          	lw	s3,12(sp)
     918:	02010113          	addi	sp,sp,32
     91c:	00008067          	ret

00000920 <__neorv32_rte_debug_exc_handler>:
     920:	ff010113          	addi	sp,sp,-16
     924:	00112623          	sw	ra,12(sp)
     928:	00812423          	sw	s0,8(sp)
     92c:	00912223          	sw	s1,4(sp)
     930:	394000ef          	jal	ra,cc4 <neorv32_uart0_available>
     934:	1a050e63          	beqz	a0,af0 <__neorv32_rte_debug_exc_handler+0x1d0>
     938:	00001537          	lui	a0,0x1
     93c:	31050513          	addi	a0,a0,784 # 1310 <CSWTCH.10+0xb8>
     940:	458000ef          	jal	ra,d98 <neorv32_uart0_print>
     944:	34202473          	csrr	s0,mcause
     948:	00900713          	li	a4,9
     94c:	00f47793          	andi	a5,s0,15
     950:	03078493          	addi	s1,a5,48
     954:	00f77463          	bgeu	a4,a5,95c <__neorv32_rte_debug_exc_handler+0x3c>
     958:	05778493          	addi	s1,a5,87
     95c:	00b00793          	li	a5,11
     960:	0087ee63          	bltu	a5,s0,97c <__neorv32_rte_debug_exc_handler+0x5c>
     964:	00001737          	lui	a4,0x1
     968:	00241793          	slli	a5,s0,0x2
     96c:	4d070713          	addi	a4,a4,1232 # 14d0 <CSWTCH.10+0x278>
     970:	00e787b3          	add	a5,a5,a4
     974:	0007a783          	lw	a5,0(a5)
     978:	00078067          	jr	a5
     97c:	800007b7          	lui	a5,0x80000
     980:	00b78713          	addi	a4,a5,11 # 8000000b <__ctr0_io_space_begin+0x8000020b>
     984:	14e40463          	beq	s0,a4,acc <__neorv32_rte_debug_exc_handler+0x1ac>
     988:	02876663          	bltu	a4,s0,9b4 <__neorv32_rte_debug_exc_handler+0x94>
     98c:	00378713          	addi	a4,a5,3
     990:	12e40263          	beq	s0,a4,ab4 <__neorv32_rte_debug_exc_handler+0x194>
     994:	00778793          	addi	a5,a5,7
     998:	12f40463          	beq	s0,a5,ac0 <__neorv32_rte_debug_exc_handler+0x1a0>
     99c:	00001537          	lui	a0,0x1
     9a0:	47050513          	addi	a0,a0,1136 # 1470 <CSWTCH.10+0x218>
     9a4:	3f4000ef          	jal	ra,d98 <neorv32_uart0_print>
     9a8:	00040513          	mv	a0,s0
     9ac:	f05ff0ef          	jal	ra,8b0 <__neorv32_rte_print_hex_word>
     9b0:	0280006f          	j	9d8 <__neorv32_rte_debug_exc_handler+0xb8>
     9b4:	ff07c793          	xori	a5,a5,-16
     9b8:	00f407b3          	add	a5,s0,a5
     9bc:	00f00713          	li	a4,15
     9c0:	fcf76ee3          	bltu	a4,a5,99c <__neorv32_rte_debug_exc_handler+0x7c>
     9c4:	00001537          	lui	a0,0x1
     9c8:	46050513          	addi	a0,a0,1120 # 1460 <CSWTCH.10+0x208>
     9cc:	3cc000ef          	jal	ra,d98 <neorv32_uart0_print>
     9d0:	00048513          	mv	a0,s1
     9d4:	3ac000ef          	jal	ra,d80 <neorv32_uart0_putc>
     9d8:	00001537          	lui	a0,0x1
     9dc:	4b450513          	addi	a0,a0,1204 # 14b4 <CSWTCH.10+0x25c>
     9e0:	3b8000ef          	jal	ra,d98 <neorv32_uart0_print>
     9e4:	34002573          	csrr	a0,mscratch
     9e8:	ec9ff0ef          	jal	ra,8b0 <__neorv32_rte_print_hex_word>
     9ec:	00001537          	lui	a0,0x1
     9f0:	4bc50513          	addi	a0,a0,1212 # 14bc <CSWTCH.10+0x264>
     9f4:	3a4000ef          	jal	ra,d98 <neorv32_uart0_print>
     9f8:	34302573          	csrr	a0,mtval
     9fc:	eb5ff0ef          	jal	ra,8b0 <__neorv32_rte_print_hex_word>
     a00:	00812403          	lw	s0,8(sp)
     a04:	00c12083          	lw	ra,12(sp)
     a08:	00412483          	lw	s1,4(sp)
     a0c:	00001537          	lui	a0,0x1
     a10:	4c850513          	addi	a0,a0,1224 # 14c8 <CSWTCH.10+0x270>
     a14:	01010113          	addi	sp,sp,16
     a18:	3800006f          	j	d98 <neorv32_uart0_print>
     a1c:	00001537          	lui	a0,0x1
     a20:	31850513          	addi	a0,a0,792 # 1318 <CSWTCH.10+0xc0>
     a24:	374000ef          	jal	ra,d98 <neorv32_uart0_print>
     a28:	fb1ff06f          	j	9d8 <__neorv32_rte_debug_exc_handler+0xb8>
     a2c:	00001537          	lui	a0,0x1
     a30:	33850513          	addi	a0,a0,824 # 1338 <CSWTCH.10+0xe0>
     a34:	364000ef          	jal	ra,d98 <neorv32_uart0_print>
     a38:	f7c02783          	lw	a5,-132(zero) # ffffff7c <__ctr0_io_space_begin+0x17c>
     a3c:	0a07d463          	bgez	a5,ae4 <__neorv32_rte_debug_exc_handler+0x1c4>
     a40:	0017f793          	andi	a5,a5,1
     a44:	08078a63          	beqz	a5,ad8 <__neorv32_rte_debug_exc_handler+0x1b8>
     a48:	00001537          	lui	a0,0x1
     a4c:	48850513          	addi	a0,a0,1160 # 1488 <CSWTCH.10+0x230>
     a50:	fd5ff06f          	j	a24 <__neorv32_rte_debug_exc_handler+0x104>
     a54:	00001537          	lui	a0,0x1
     a58:	35450513          	addi	a0,a0,852 # 1354 <CSWTCH.10+0xfc>
     a5c:	fc9ff06f          	j	a24 <__neorv32_rte_debug_exc_handler+0x104>
     a60:	00001537          	lui	a0,0x1
     a64:	36850513          	addi	a0,a0,872 # 1368 <CSWTCH.10+0x110>
     a68:	fbdff06f          	j	a24 <__neorv32_rte_debug_exc_handler+0x104>
     a6c:	00001537          	lui	a0,0x1
     a70:	37450513          	addi	a0,a0,884 # 1374 <CSWTCH.10+0x11c>
     a74:	fb1ff06f          	j	a24 <__neorv32_rte_debug_exc_handler+0x104>
     a78:	00001537          	lui	a0,0x1
     a7c:	38c50513          	addi	a0,a0,908 # 138c <CSWTCH.10+0x134>
     a80:	fb5ff06f          	j	a34 <__neorv32_rte_debug_exc_handler+0x114>
     a84:	00001537          	lui	a0,0x1
     a88:	3a050513          	addi	a0,a0,928 # 13a0 <CSWTCH.10+0x148>
     a8c:	f99ff06f          	j	a24 <__neorv32_rte_debug_exc_handler+0x104>
     a90:	00001537          	lui	a0,0x1
     a94:	3bc50513          	addi	a0,a0,956 # 13bc <CSWTCH.10+0x164>
     a98:	f9dff06f          	j	a34 <__neorv32_rte_debug_exc_handler+0x114>
     a9c:	00001537          	lui	a0,0x1
     aa0:	3d050513          	addi	a0,a0,976 # 13d0 <CSWTCH.10+0x178>
     aa4:	f81ff06f          	j	a24 <__neorv32_rte_debug_exc_handler+0x104>
     aa8:	00001537          	lui	a0,0x1
     aac:	3f050513          	addi	a0,a0,1008 # 13f0 <CSWTCH.10+0x198>
     ab0:	f75ff06f          	j	a24 <__neorv32_rte_debug_exc_handler+0x104>
     ab4:	00001537          	lui	a0,0x1
     ab8:	41050513          	addi	a0,a0,1040 # 1410 <CSWTCH.10+0x1b8>
     abc:	f69ff06f          	j	a24 <__neorv32_rte_debug_exc_handler+0x104>
     ac0:	00001537          	lui	a0,0x1
     ac4:	42c50513          	addi	a0,a0,1068 # 142c <CSWTCH.10+0x1d4>
     ac8:	f5dff06f          	j	a24 <__neorv32_rte_debug_exc_handler+0x104>
     acc:	00001537          	lui	a0,0x1
     ad0:	44450513          	addi	a0,a0,1092 # 1444 <CSWTCH.10+0x1ec>
     ad4:	f51ff06f          	j	a24 <__neorv32_rte_debug_exc_handler+0x104>
     ad8:	00001537          	lui	a0,0x1
     adc:	49850513          	addi	a0,a0,1176 # 1498 <CSWTCH.10+0x240>
     ae0:	f45ff06f          	j	a24 <__neorv32_rte_debug_exc_handler+0x104>
     ae4:	00001537          	lui	a0,0x1
     ae8:	4a850513          	addi	a0,a0,1192 # 14a8 <CSWTCH.10+0x250>
     aec:	f39ff06f          	j	a24 <__neorv32_rte_debug_exc_handler+0x104>
     af0:	00c12083          	lw	ra,12(sp)
     af4:	00812403          	lw	s0,8(sp)
     af8:	00412483          	lw	s1,4(sp)
     afc:	01010113          	addi	sp,sp,16
     b00:	00008067          	ret

00000b04 <neorv32_rte_exception_uninstall>:
     b04:	01f00793          	li	a5,31
     b08:	02a7e463          	bltu	a5,a0,b30 <neorv32_rte_exception_uninstall+0x2c>
     b0c:	800007b7          	lui	a5,0x80000
     b10:	00251513          	slli	a0,a0,0x2
     b14:	00478793          	addi	a5,a5,4 # 80000004 <__ctr0_io_space_begin+0x80000204>
     b18:	00001737          	lui	a4,0x1
     b1c:	00a787b3          	add	a5,a5,a0
     b20:	92070713          	addi	a4,a4,-1760 # 920 <__neorv32_rte_debug_exc_handler>
     b24:	00e7a023          	sw	a4,0(a5)
     b28:	00000513          	li	a0,0
     b2c:	00008067          	ret
     b30:	00100513          	li	a0,1
     b34:	00008067          	ret

00000b38 <neorv32_rte_setup>:
     b38:	ff010113          	addi	sp,sp,-16
     b3c:	00112623          	sw	ra,12(sp)
     b40:	00812423          	sw	s0,8(sp)
     b44:	00912223          	sw	s1,4(sp)
     b48:	67000793          	li	a5,1648
     b4c:	30579073          	csrw	mtvec,a5
     b50:	00000413          	li	s0,0
     b54:	01d00493          	li	s1,29
     b58:	00040513          	mv	a0,s0
     b5c:	00140413          	addi	s0,s0,1
     b60:	0ff47413          	zext.b	s0,s0
     b64:	fa1ff0ef          	jal	ra,b04 <neorv32_rte_exception_uninstall>
     b68:	fe9418e3          	bne	s0,s1,b58 <neorv32_rte_setup+0x20>
     b6c:	00c12083          	lw	ra,12(sp)
     b70:	00812403          	lw	s0,8(sp)
     b74:	00412483          	lw	s1,4(sp)
     b78:	01010113          	addi	sp,sp,16
     b7c:	00008067          	ret

00000b80 <__neorv32_uart_itoa>:
     b80:	fd010113          	addi	sp,sp,-48
     b84:	02812423          	sw	s0,40(sp)
     b88:	02912223          	sw	s1,36(sp)
     b8c:	03212023          	sw	s2,32(sp)
     b90:	01312e23          	sw	s3,28(sp)
     b94:	01412c23          	sw	s4,24(sp)
     b98:	02112623          	sw	ra,44(sp)
     b9c:	01512a23          	sw	s5,20(sp)
     ba0:	00001a37          	lui	s4,0x1
     ba4:	00050493          	mv	s1,a0
     ba8:	00058413          	mv	s0,a1
     bac:	00058523          	sb	zero,10(a1)
     bb0:	00000993          	li	s3,0
     bb4:	00410913          	addi	s2,sp,4
     bb8:	524a0a13          	addi	s4,s4,1316 # 1524 <numbers.1>
     bbc:	00a00593          	li	a1,10
     bc0:	00048513          	mv	a0,s1
     bc4:	4bc000ef          	jal	ra,1080 <__umodsi3>
     bc8:	00aa0533          	add	a0,s4,a0
     bcc:	00054783          	lbu	a5,0(a0)
     bd0:	01390ab3          	add	s5,s2,s3
     bd4:	00048513          	mv	a0,s1
     bd8:	00fa8023          	sb	a5,0(s5)
     bdc:	00a00593          	li	a1,10
     be0:	458000ef          	jal	ra,1038 <__hidden___udivsi3>
     be4:	00198993          	addi	s3,s3,1
     be8:	00a00793          	li	a5,10
     bec:	00050493          	mv	s1,a0
     bf0:	fcf996e3          	bne	s3,a5,bbc <__neorv32_uart_itoa+0x3c>
     bf4:	00090693          	mv	a3,s2
     bf8:	00900713          	li	a4,9
     bfc:	03000613          	li	a2,48
     c00:	0096c583          	lbu	a1,9(a3)
     c04:	00070793          	mv	a5,a4
     c08:	fff70713          	addi	a4,a4,-1
     c0c:	01071713          	slli	a4,a4,0x10
     c10:	01075713          	srli	a4,a4,0x10
     c14:	00c59a63          	bne	a1,a2,c28 <__neorv32_uart_itoa+0xa8>
     c18:	000684a3          	sb	zero,9(a3)
     c1c:	fff68693          	addi	a3,a3,-1
     c20:	fe0710e3          	bnez	a4,c00 <__neorv32_uart_itoa+0x80>
     c24:	00000793          	li	a5,0
     c28:	00f907b3          	add	a5,s2,a5
     c2c:	00000713          	li	a4,0
     c30:	0007c683          	lbu	a3,0(a5)
     c34:	00068c63          	beqz	a3,c4c <__neorv32_uart_itoa+0xcc>
     c38:	00170613          	addi	a2,a4,1
     c3c:	00e40733          	add	a4,s0,a4
     c40:	00d70023          	sb	a3,0(a4)
     c44:	01061713          	slli	a4,a2,0x10
     c48:	01075713          	srli	a4,a4,0x10
     c4c:	fff78693          	addi	a3,a5,-1
     c50:	02f91863          	bne	s2,a5,c80 <__neorv32_uart_itoa+0x100>
     c54:	00e40433          	add	s0,s0,a4
     c58:	00040023          	sb	zero,0(s0)
     c5c:	02c12083          	lw	ra,44(sp)
     c60:	02812403          	lw	s0,40(sp)
     c64:	02412483          	lw	s1,36(sp)
     c68:	02012903          	lw	s2,32(sp)
     c6c:	01c12983          	lw	s3,28(sp)
     c70:	01812a03          	lw	s4,24(sp)
     c74:	01412a83          	lw	s5,20(sp)
     c78:	03010113          	addi	sp,sp,48
     c7c:	00008067          	ret
     c80:	00068793          	mv	a5,a3
     c84:	fadff06f          	j	c30 <__neorv32_uart_itoa+0xb0>

00000c88 <__neorv32_uart_tohex>:
     c88:	00001637          	lui	a2,0x1
     c8c:	00758693          	addi	a3,a1,7
     c90:	00000713          	li	a4,0
     c94:	51060613          	addi	a2,a2,1296 # 1510 <symbols.0>
     c98:	02000813          	li	a6,32
     c9c:	00e557b3          	srl	a5,a0,a4
     ca0:	00f7f793          	andi	a5,a5,15
     ca4:	00f607b3          	add	a5,a2,a5
     ca8:	0007c783          	lbu	a5,0(a5)
     cac:	00470713          	addi	a4,a4,4
     cb0:	fff68693          	addi	a3,a3,-1
     cb4:	00f680a3          	sb	a5,1(a3)
     cb8:	ff0712e3          	bne	a4,a6,c9c <__neorv32_uart_tohex+0x14>
     cbc:	00058423          	sb	zero,8(a1)
     cc0:	00008067          	ret

00000cc4 <neorv32_uart0_available>:
     cc4:	fe802503          	lw	a0,-24(zero) # ffffffe8 <__ctr0_io_space_begin+0x1e8>
     cc8:	01255513          	srli	a0,a0,0x12
     ccc:	00157513          	andi	a0,a0,1
     cd0:	00008067          	ret

00000cd4 <neorv32_uart0_setup>:
     cd4:	ff010113          	addi	sp,sp,-16
     cd8:	00812423          	sw	s0,8(sp)
     cdc:	00912223          	sw	s1,4(sp)
     ce0:	00112623          	sw	ra,12(sp)
     ce4:	fa002023          	sw	zero,-96(zero) # ffffffa0 <__ctr0_io_space_begin+0x1a0>
     ce8:	fe002783          	lw	a5,-32(zero) # ffffffe0 <__ctr0_io_space_begin+0x1e0>
     cec:	00058413          	mv	s0,a1
     cf0:	00151593          	slli	a1,a0,0x1
     cf4:	00078513          	mv	a0,a5
     cf8:	00060493          	mv	s1,a2
     cfc:	33c000ef          	jal	ra,1038 <__hidden___udivsi3>
     d00:	01051513          	slli	a0,a0,0x10
     d04:	000017b7          	lui	a5,0x1
     d08:	01055513          	srli	a0,a0,0x10
     d0c:	00000713          	li	a4,0
     d10:	ffe78793          	addi	a5,a5,-2 # ffe <__muldi3+0x5a>
     d14:	04a7e463          	bltu	a5,a0,d5c <neorv32_uart0_setup+0x88>
     d18:	0034f493          	andi	s1,s1,3
     d1c:	01449493          	slli	s1,s1,0x14
     d20:	00347413          	andi	s0,s0,3
     d24:	fff50793          	addi	a5,a0,-1
     d28:	0097e7b3          	or	a5,a5,s1
     d2c:	01641413          	slli	s0,s0,0x16
     d30:	0087e7b3          	or	a5,a5,s0
     d34:	01871713          	slli	a4,a4,0x18
     d38:	00c12083          	lw	ra,12(sp)
     d3c:	00812403          	lw	s0,8(sp)
     d40:	00e7e7b3          	or	a5,a5,a4
     d44:	10000737          	lui	a4,0x10000
     d48:	00e7e7b3          	or	a5,a5,a4
     d4c:	faf02023          	sw	a5,-96(zero) # ffffffa0 <__ctr0_io_space_begin+0x1a0>
     d50:	00412483          	lw	s1,4(sp)
     d54:	01010113          	addi	sp,sp,16
     d58:	00008067          	ret
     d5c:	ffe70693          	addi	a3,a4,-2 # ffffffe <__crt0_copy_data_src_begin+0xfffeace>
     d60:	0fd6f693          	andi	a3,a3,253
     d64:	00069a63          	bnez	a3,d78 <neorv32_uart0_setup+0xa4>
     d68:	00355513          	srli	a0,a0,0x3
     d6c:	00170713          	addi	a4,a4,1
     d70:	0ff77713          	zext.b	a4,a4
     d74:	fa1ff06f          	j	d14 <neorv32_uart0_setup+0x40>
     d78:	00155513          	srli	a0,a0,0x1
     d7c:	ff1ff06f          	j	d6c <neorv32_uart0_setup+0x98>

00000d80 <neorv32_uart0_putc>:
     d80:	00040737          	lui	a4,0x40
     d84:	fa002783          	lw	a5,-96(zero) # ffffffa0 <__ctr0_io_space_begin+0x1a0>
     d88:	00e7f7b3          	and	a5,a5,a4
     d8c:	fe079ce3          	bnez	a5,d84 <neorv32_uart0_putc+0x4>
     d90:	faa02223          	sw	a0,-92(zero) # ffffffa4 <__ctr0_io_space_begin+0x1a4>
     d94:	00008067          	ret

00000d98 <neorv32_uart0_print>:
     d98:	ff010113          	addi	sp,sp,-16
     d9c:	00812423          	sw	s0,8(sp)
     da0:	01212023          	sw	s2,0(sp)
     da4:	00112623          	sw	ra,12(sp)
     da8:	00912223          	sw	s1,4(sp)
     dac:	00050413          	mv	s0,a0
     db0:	00a00913          	li	s2,10
     db4:	00044483          	lbu	s1,0(s0)
     db8:	00140413          	addi	s0,s0,1
     dbc:	00049e63          	bnez	s1,dd8 <neorv32_uart0_print+0x40>
     dc0:	00c12083          	lw	ra,12(sp)
     dc4:	00812403          	lw	s0,8(sp)
     dc8:	00412483          	lw	s1,4(sp)
     dcc:	00012903          	lw	s2,0(sp)
     dd0:	01010113          	addi	sp,sp,16
     dd4:	00008067          	ret
     dd8:	01249663          	bne	s1,s2,de4 <neorv32_uart0_print+0x4c>
     ddc:	00d00513          	li	a0,13
     de0:	fa1ff0ef          	jal	ra,d80 <neorv32_uart0_putc>
     de4:	00048513          	mv	a0,s1
     de8:	f99ff0ef          	jal	ra,d80 <neorv32_uart0_putc>
     dec:	fc9ff06f          	j	db4 <neorv32_uart0_print+0x1c>

00000df0 <neorv32_uart0_printf>:
     df0:	fa010113          	addi	sp,sp,-96
     df4:	04f12a23          	sw	a5,84(sp)
     df8:	04410793          	addi	a5,sp,68
     dfc:	02812c23          	sw	s0,56(sp)
     e00:	03212823          	sw	s2,48(sp)
     e04:	03312623          	sw	s3,44(sp)
     e08:	03412423          	sw	s4,40(sp)
     e0c:	03512223          	sw	s5,36(sp)
     e10:	03612023          	sw	s6,32(sp)
     e14:	01712e23          	sw	s7,28(sp)
     e18:	01812c23          	sw	s8,24(sp)
     e1c:	02112e23          	sw	ra,60(sp)
     e20:	02912a23          	sw	s1,52(sp)
     e24:	00050413          	mv	s0,a0
     e28:	04b12223          	sw	a1,68(sp)
     e2c:	04c12423          	sw	a2,72(sp)
     e30:	04d12623          	sw	a3,76(sp)
     e34:	04e12823          	sw	a4,80(sp)
     e38:	05012c23          	sw	a6,88(sp)
     e3c:	05112e23          	sw	a7,92(sp)
     e40:	00f12023          	sw	a5,0(sp)
     e44:	02500993          	li	s3,37
     e48:	00a00a13          	li	s4,10
     e4c:	07300913          	li	s2,115
     e50:	07500a93          	li	s5,117
     e54:	07800b13          	li	s6,120
     e58:	06300b93          	li	s7,99
     e5c:	06900c13          	li	s8,105
     e60:	00044483          	lbu	s1,0(s0)
     e64:	02049a63          	bnez	s1,e98 <neorv32_uart0_printf+0xa8>
     e68:	03c12083          	lw	ra,60(sp)
     e6c:	03812403          	lw	s0,56(sp)
     e70:	03412483          	lw	s1,52(sp)
     e74:	03012903          	lw	s2,48(sp)
     e78:	02c12983          	lw	s3,44(sp)
     e7c:	02812a03          	lw	s4,40(sp)
     e80:	02412a83          	lw	s5,36(sp)
     e84:	02012b03          	lw	s6,32(sp)
     e88:	01c12b83          	lw	s7,28(sp)
     e8c:	01812c03          	lw	s8,24(sp)
     e90:	06010113          	addi	sp,sp,96
     e94:	00008067          	ret
     e98:	0d349663          	bne	s1,s3,f64 <neorv32_uart0_printf+0x174>
     e9c:	00144483          	lbu	s1,1(s0)
     ea0:	05248263          	beq	s1,s2,ee4 <neorv32_uart0_printf+0xf4>
     ea4:	00996e63          	bltu	s2,s1,ec0 <neorv32_uart0_printf+0xd0>
     ea8:	05748c63          	beq	s1,s7,f00 <neorv32_uart0_printf+0x110>
     eac:	07848663          	beq	s1,s8,f18 <neorv32_uart0_printf+0x128>
     eb0:	02500513          	li	a0,37
     eb4:	ecdff0ef          	jal	ra,d80 <neorv32_uart0_putc>
     eb8:	00048513          	mv	a0,s1
     ebc:	0540006f          	j	f10 <neorv32_uart0_printf+0x120>
     ec0:	09548663          	beq	s1,s5,f4c <neorv32_uart0_printf+0x15c>
     ec4:	ff6496e3          	bne	s1,s6,eb0 <neorv32_uart0_printf+0xc0>
     ec8:	00012783          	lw	a5,0(sp)
     ecc:	00410593          	addi	a1,sp,4
     ed0:	0007a503          	lw	a0,0(a5)
     ed4:	00478713          	addi	a4,a5,4
     ed8:	00e12023          	sw	a4,0(sp)
     edc:	dadff0ef          	jal	ra,c88 <__neorv32_uart_tohex>
     ee0:	0640006f          	j	f44 <neorv32_uart0_printf+0x154>
     ee4:	00012783          	lw	a5,0(sp)
     ee8:	0007a503          	lw	a0,0(a5)
     eec:	00478713          	addi	a4,a5,4
     ef0:	00e12023          	sw	a4,0(sp)
     ef4:	ea5ff0ef          	jal	ra,d98 <neorv32_uart0_print>
     ef8:	00240413          	addi	s0,s0,2
     efc:	f65ff06f          	j	e60 <neorv32_uart0_printf+0x70>
     f00:	00012783          	lw	a5,0(sp)
     f04:	0007c503          	lbu	a0,0(a5)
     f08:	00478713          	addi	a4,a5,4
     f0c:	00e12023          	sw	a4,0(sp)
     f10:	e71ff0ef          	jal	ra,d80 <neorv32_uart0_putc>
     f14:	fe5ff06f          	j	ef8 <neorv32_uart0_printf+0x108>
     f18:	00012783          	lw	a5,0(sp)
     f1c:	0007a483          	lw	s1,0(a5)
     f20:	00478713          	addi	a4,a5,4
     f24:	00e12023          	sw	a4,0(sp)
     f28:	0004d863          	bgez	s1,f38 <neorv32_uart0_printf+0x148>
     f2c:	02d00513          	li	a0,45
     f30:	409004b3          	neg	s1,s1
     f34:	e4dff0ef          	jal	ra,d80 <neorv32_uart0_putc>
     f38:	00410593          	addi	a1,sp,4
     f3c:	00048513          	mv	a0,s1
     f40:	c41ff0ef          	jal	ra,b80 <__neorv32_uart_itoa>
     f44:	00410513          	addi	a0,sp,4
     f48:	fadff06f          	j	ef4 <neorv32_uart0_printf+0x104>
     f4c:	00012783          	lw	a5,0(sp)
     f50:	00410593          	addi	a1,sp,4
     f54:	00478713          	addi	a4,a5,4
     f58:	0007a503          	lw	a0,0(a5)
     f5c:	00e12023          	sw	a4,0(sp)
     f60:	fe1ff06f          	j	f40 <neorv32_uart0_printf+0x150>
     f64:	01449663          	bne	s1,s4,f70 <neorv32_uart0_printf+0x180>
     f68:	00d00513          	li	a0,13
     f6c:	e15ff0ef          	jal	ra,d80 <neorv32_uart0_putc>
     f70:	00048513          	mv	a0,s1
     f74:	00140413          	addi	s0,s0,1
     f78:	e09ff0ef          	jal	ra,d80 <neorv32_uart0_putc>
     f7c:	ee5ff06f          	j	e60 <neorv32_uart0_printf+0x70>

00000f80 <__mulsi3>:
     f80:	00050613          	mv	a2,a0
     f84:	00000513          	li	a0,0
     f88:	0015f693          	andi	a3,a1,1
     f8c:	00068463          	beqz	a3,f94 <__mulsi3+0x14>
     f90:	00c50533          	add	a0,a0,a2
     f94:	0015d593          	srli	a1,a1,0x1
     f98:	00161613          	slli	a2,a2,0x1
     f9c:	fe0596e3          	bnez	a1,f88 <__mulsi3+0x8>
     fa0:	00008067          	ret

00000fa4 <__muldi3>:
     fa4:	00050e13          	mv	t3,a0
     fa8:	ff010113          	addi	sp,sp,-16
     fac:	00068313          	mv	t1,a3
     fb0:	00112623          	sw	ra,12(sp)
     fb4:	00060513          	mv	a0,a2
     fb8:	000e0893          	mv	a7,t3
     fbc:	00060693          	mv	a3,a2
     fc0:	00000713          	li	a4,0
     fc4:	00000793          	li	a5,0
     fc8:	00000813          	li	a6,0
     fcc:	0016fe93          	andi	t4,a3,1
     fd0:	00171613          	slli	a2,a4,0x1
     fd4:	000e8a63          	beqz	t4,fe8 <__muldi3+0x44>
     fd8:	01088833          	add	a6,a7,a6
     fdc:	00e787b3          	add	a5,a5,a4
     fe0:	01183733          	sltu	a4,a6,a7
     fe4:	00f707b3          	add	a5,a4,a5
     fe8:	01f8d713          	srli	a4,a7,0x1f
     fec:	0016d693          	srli	a3,a3,0x1
     ff0:	00e66733          	or	a4,a2,a4
     ff4:	00189893          	slli	a7,a7,0x1
     ff8:	fc069ae3          	bnez	a3,fcc <__muldi3+0x28>
     ffc:	00058663          	beqz	a1,1008 <__muldi3+0x64>
    1000:	f81ff0ef          	jal	ra,f80 <__mulsi3>
    1004:	00a787b3          	add	a5,a5,a0
    1008:	00030a63          	beqz	t1,101c <__muldi3+0x78>
    100c:	000e0513          	mv	a0,t3
    1010:	00030593          	mv	a1,t1
    1014:	f6dff0ef          	jal	ra,f80 <__mulsi3>
    1018:	00f507b3          	add	a5,a0,a5
    101c:	00c12083          	lw	ra,12(sp)
    1020:	00080513          	mv	a0,a6
    1024:	00078593          	mv	a1,a5
    1028:	01010113          	addi	sp,sp,16
    102c:	00008067          	ret

00001030 <__divsi3>:
    1030:	06054063          	bltz	a0,1090 <__umodsi3+0x10>
    1034:	0605c663          	bltz	a1,10a0 <__umodsi3+0x20>

00001038 <__hidden___udivsi3>:
    1038:	00058613          	mv	a2,a1
    103c:	00050593          	mv	a1,a0
    1040:	fff00513          	li	a0,-1
    1044:	02060c63          	beqz	a2,107c <__hidden___udivsi3+0x44>
    1048:	00100693          	li	a3,1
    104c:	00b67a63          	bgeu	a2,a1,1060 <__hidden___udivsi3+0x28>
    1050:	00c05863          	blez	a2,1060 <__hidden___udivsi3+0x28>
    1054:	00161613          	slli	a2,a2,0x1
    1058:	00169693          	slli	a3,a3,0x1
    105c:	feb66ae3          	bltu	a2,a1,1050 <__hidden___udivsi3+0x18>
    1060:	00000513          	li	a0,0
    1064:	00c5e663          	bltu	a1,a2,1070 <__hidden___udivsi3+0x38>
    1068:	40c585b3          	sub	a1,a1,a2
    106c:	00d56533          	or	a0,a0,a3
    1070:	0016d693          	srli	a3,a3,0x1
    1074:	00165613          	srli	a2,a2,0x1
    1078:	fe0696e3          	bnez	a3,1064 <__hidden___udivsi3+0x2c>
    107c:	00008067          	ret

00001080 <__umodsi3>:
    1080:	00008293          	mv	t0,ra
    1084:	fb5ff0ef          	jal	ra,1038 <__hidden___udivsi3>
    1088:	00058513          	mv	a0,a1
    108c:	00028067          	jr	t0
    1090:	40a00533          	neg	a0,a0
    1094:	00b04863          	bgtz	a1,10a4 <__umodsi3+0x24>
    1098:	40b005b3          	neg	a1,a1
    109c:	f9dff06f          	j	1038 <__hidden___udivsi3>
    10a0:	40b005b3          	neg	a1,a1
    10a4:	00008293          	mv	t0,ra
    10a8:	f91ff0ef          	jal	ra,1038 <__hidden___udivsi3>
    10ac:	40a00533          	neg	a0,a0
    10b0:	00028067          	jr	t0

000010b4 <__modsi3>:
    10b4:	00008293          	mv	t0,ra
    10b8:	0005ca63          	bltz	a1,10cc <__modsi3+0x18>
    10bc:	00054c63          	bltz	a0,10d4 <__modsi3+0x20>
    10c0:	f79ff0ef          	jal	ra,1038 <__hidden___udivsi3>
    10c4:	00058513          	mv	a0,a1
    10c8:	00028067          	jr	t0
    10cc:	40b005b3          	neg	a1,a1
    10d0:	fe0558e3          	bgez	a0,10c0 <__modsi3+0xc>
    10d4:	40a00533          	neg	a0,a0
    10d8:	f61ff0ef          	jal	ra,1038 <__hidden___udivsi3>
    10dc:	40b00533          	neg	a0,a1
    10e0:	00028067          	jr	t0
