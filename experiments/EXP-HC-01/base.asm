
build/base:     file format elf64-x86-64


Disassembly of section .init:

Disassembly of section .plt:

Disassembly of section .plt.got:

Disassembly of section .plt.sec:

Disassembly of section .text:

0000000000007640 <redisFormatCommandArgv>:
    7640:	f3 0f 1e fa          	endbr64
    7644:	48 85 ff             	test   %rdi,%rdi
    7647:	0f 84 72 03 00 00    	je     79bf <redisFormatCommandArgv+0x37f>
    764d:	55                   	push   %rbp
    764e:	4c 63 ce             	movslq %esi,%r9
    7651:	49 89 f8             	mov    %rdi,%r8
    7654:	48 89 e5             	mov    %rsp,%rbp
    7657:	41 57                	push   %r15
    7659:	49 89 cf             	mov    %rcx,%r15
    765c:	41 56                	push   %r14
    765e:	41 89 f6             	mov    %esi,%r14d
    7661:	41 55                	push   %r13
    7663:	49 89 d5             	mov    %rdx,%r13
    7666:	41 54                	push   %r12
    7668:	53                   	push   %rbx
    7669:	48 83 ec 38          	sub    $0x38,%rsp
    766d:	49 83 f9 09          	cmp    $0x9,%r9
    7671:	0f 86 31 03 00 00    	jbe    79a8 <redisFormatCommandArgv+0x368>
    7677:	4c 89 c9             	mov    %r9,%rcx
    767a:	be 01 00 00 00       	mov    $0x1,%esi
    767f:	48 bf 4b 59 86 38 d6 	movabs $0x346dc5d63886594b,%rdi
    7686:	c5 6d 34 
    7689:	eb 3c                	jmp    76c7 <redisFormatCommandArgv+0x87>
    768b:	0f 1f 44 00 00       	nopl   0x0(%rax,%rax,1)
    7690:	48 81 f9 e7 03 00 00 	cmp    $0x3e7,%rcx
    7697:	0f 86 b8 02 00 00    	jbe    7955 <redisFormatCommandArgv+0x315>
    769d:	48 81 f9 0f 27 00 00 	cmp    $0x270f,%rcx
    76a4:	0f 86 b4 02 00 00    	jbe    795e <redisFormatCommandArgv+0x31e>
    76aa:	48 89 c8             	mov    %rcx,%rax
    76ad:	48 f7 e7             	mul    %rdi
    76b0:	48 81 f9 9f 86 01 00 	cmp    $0x1869f,%rcx
    76b7:	0f 86 aa 02 00 00    	jbe    7967 <redisFormatCommandArgv+0x327>
    76bd:	48 c1 ea 0b          	shr    $0xb,%rdx
    76c1:	83 c6 04             	add    $0x4,%esi
    76c4:	48 89 d1             	mov    %rdx,%rcx
    76c7:	48 83 f9 63          	cmp    $0x63,%rcx
    76cb:	77 c3                	ja     7690 <redisFormatCommandArgv+0x50>
    76cd:	44 8d 66 04          	lea    0x4(%rsi),%r12d
    76d1:	45 85 f6             	test   %r14d,%r14d
    76d4:	44 89 75 c0          	mov    %r14d,-0x40(%rbp)
    76d8:	48 8b 05 41 39 02 00 	mov    0x23941(%rip),%rax        # 2b020 <malloc@GLIBC_2.2.5>
    76df:	4c 89 45 b0          	mov    %r8,-0x50(%rbp)
    76e3:	0f 8e 87 02 00 00    	jle    7970 <redisFormatCommandArgv+0x330>
    76e9:	48 89 45 b8          	mov    %rax,-0x48(%rbp)
    76ed:	4d 89 e8             	mov    %r13,%r8
    76f0:	49 be 4b 59 86 38 d6 	movabs $0x346dc5d63886594b,%r14
    76f7:	c5 6d 34 
    76fa:	45 31 ed             	xor    %r13d,%r13d
    76fd:	4a 8d 1c cd 00 00 00 	lea    0x0(,%r9,8),%rbx
    7704:	00 
    7705:	0f 1f 00             	nopl   (%rax)
    7708:	4d 85 ff             	test   %r15,%r15
    770b:	0f 84 67 01 00 00    	je     7878 <redisFormatCommandArgv+0x238>
    7711:	4b 8b 3c 2f          	mov    (%r15,%r13,1),%rdi
    7715:	48 83 ff 09          	cmp    $0x9,%rdi
    7719:	0f 86 77 01 00 00    	jbe    7896 <redisFormatCommandArgv+0x256>
    771f:	48 89 f9             	mov    %rdi,%rcx
    7722:	be 01 00 00 00       	mov    $0x1,%esi
    7727:	eb 3e                	jmp    7767 <redisFormatCommandArgv+0x127>
    7729:	0f 1f 80 00 00 00 00 	nopl   0x0(%rax)
    7730:	48 81 f9 e7 03 00 00 	cmp    $0x3e7,%rcx
    7737:	0f 86 63 01 00 00    	jbe    78a0 <redisFormatCommandArgv+0x260>
    773d:	48 81 f9 0f 27 00 00 	cmp    $0x270f,%rcx
    7744:	0f 86 66 01 00 00    	jbe    78b0 <redisFormatCommandArgv+0x270>
    774a:	48 89 c8             	mov    %rcx,%rax
    774d:	49 f7 e6             	mul    %r14
    7750:	48 81 f9 9f 86 01 00 	cmp    $0x1869f,%rcx
    7757:	0f 86 63 01 00 00    	jbe    78c0 <redisFormatCommandArgv+0x280>
    775d:	48 c1 ea 0b          	shr    $0xb,%rdx
    7761:	83 c6 04             	add    $0x4,%esi
    7764:	48 89 d1             	mov    %rdx,%rcx
    7767:	48 83 f9 63          	cmp    $0x63,%rcx
    776b:	77 c3                	ja     7730 <redisFormatCommandArgv+0xf0>
    776d:	8d 46 04             	lea    0x4(%rsi),%eax
    7770:	4e 8d 64 27 02       	lea    0x2(%rdi,%r12,1),%r12
    7775:	49 83 c5 08          	add    $0x8,%r13
    7779:	49 01 c4             	add    %rax,%r12
    777c:	49 39 dd             	cmp    %rbx,%r13
    777f:	75 87                	jne    7708 <redisFormatCommandArgv+0xc8>
    7781:	4c 89 eb             	mov    %r13,%rbx
    7784:	49 8d 7c 24 01       	lea    0x1(%r12),%rdi
    7789:	4d 89 c5             	mov    %r8,%r13
    778c:	ff 55 b8             	call   *-0x48(%rbp)
    778f:	48 85 c0             	test   %rax,%rax
    7792:	49 89 c6             	mov    %rax,%r14
    7795:	0f 84 18 02 00 00    	je     79b3 <redisFormatCommandArgv+0x373>
    779b:	44 8b 45 c0          	mov    -0x40(%rbp),%r8d
    779f:	48 89 c7             	mov    %rax,%rdi
    77a2:	31 c0                	xor    %eax,%eax
    77a4:	48 8d 0d 54 b9 01 00 	lea    0x1b954(%rip),%rcx        # 230ff <_IO_stdin_used+0xff>
    77ab:	48 c7 c2 ff ff ff ff 	mov    $0xffffffffffffffff,%rdx
    77b2:	be 02 00 00 00       	mov    $0x2,%esi
    77b7:	e8 64 ad ff ff       	call   2520 <__sprintf_chk@plt>
    77bc:	4d 85 ff             	test   %r15,%r15
    77bf:	4c 63 c8             	movslq %eax,%r9
    77c2:	0f 84 00 01 00 00    	je     78c8 <redisFormatCommandArgv+0x288>
    77c8:	49 8d 04 1f          	lea    (%r15,%rbx,1),%rax
    77cc:	4c 89 65 a8          	mov    %r12,-0x58(%rbp)
    77d0:	4d 89 fc             	mov    %r15,%r12
    77d3:	4d 89 cf             	mov    %r9,%r15
    77d6:	48 89 45 b8          	mov    %rax,-0x48(%rbp)
    77da:	48 8d 05 24 b9 01 00 	lea    0x1b924(%rip),%rax        # 23105 <_IO_stdin_used+0x105>
    77e1:	48 89 45 c0          	mov    %rax,-0x40(%rbp)
    77e5:	0f b7 05 06 c5 01 00 	movzwl 0x1c506(%rip),%eax        # 23cf2 <flags.11+0x7>
    77ec:	66 89 45 c8          	mov    %ax,-0x38(%rbp)
    77f0:	49 8b 1c 24          	mov    (%r12),%rbx
    77f4:	48 8b 4d c0          	mov    -0x40(%rbp),%rcx
    77f8:	4b 8d 3c 3e          	lea    (%r14,%r15,1),%rdi
    77fc:	31 c0                	xor    %eax,%eax
    77fe:	48 c7 c2 ff ff ff ff 	mov    $0xffffffffffffffff,%rdx
    7805:	be 02 00 00 00       	mov    $0x2,%esi
    780a:	49 83 c4 08          	add    $0x8,%r12
    780e:	49 83 c5 08          	add    $0x8,%r13
    7812:	49 89 d8             	mov    %rbx,%r8
    7815:	e8 06 ad ff ff       	call   2520 <__sprintf_chk@plt>
    781a:	49 8b 75 f8          	mov    -0x8(%r13),%rsi
    781e:	48 89 da             	mov    %rbx,%rdx
    7821:	48 63 c8             	movslq %eax,%rcx
    7824:	49 01 cf             	add    %rcx,%r15
    7827:	4b 8d 3c 3e          	lea    (%r14,%r15,1),%rdi
    782b:	4c 01 fb             	add    %r15,%rbx
    782e:	e8 1d ac ff ff       	call   2450 <memcpy@plt>
    7833:	0f b7 45 c8          	movzwl -0x38(%rbp),%eax
    7837:	4c 39 65 b8          	cmp    %r12,-0x48(%rbp)
    783b:	4c 8d 7b 02          	lea    0x2(%rbx),%r15
    783f:	66 41 89 04 1e       	mov    %ax,(%r14,%rbx,1)
    7844:	75 aa                	jne    77f0 <redisFormatCommandArgv+0x1b0>
    7846:	4c 8b 65 a8          	mov    -0x58(%rbp),%r12
    784a:	4d 89 f9             	mov    %r15,%r9
    784d:	4d 39 cc             	cmp    %r9,%r12
    7850:	0f 85 8b af ff ff    	jne    27e1 <redisFormatCommandArgv.cold>
    7856:	48 8b 45 b0          	mov    -0x50(%rbp),%rax
    785a:	43 c6 04 26 00       	movb   $0x0,(%r14,%r12,1)
    785f:	4c 89 30             	mov    %r14,(%rax)
    7862:	4c 89 e0             	mov    %r12,%rax
    7865:	48 83 c4 38          	add    $0x38,%rsp
    7869:	5b                   	pop    %rbx
    786a:	41 5c                	pop    %r12
    786c:	41 5d                	pop    %r13
    786e:	41 5e                	pop    %r14
    7870:	41 5f                	pop    %r15
    7872:	5d                   	pop    %rbp
    7873:	c3                   	ret
    7874:	0f 1f 40 00          	nopl   0x0(%rax)
    7878:	4b 8b 3c 28          	mov    (%r8,%r13,1),%rdi
    787c:	4c 89 45 c8          	mov    %r8,-0x38(%rbp)
    7880:	e8 eb aa ff ff       	call   2370 <strlen@plt>
    7885:	4c 8b 45 c8          	mov    -0x38(%rbp),%r8
    7889:	48 89 c7             	mov    %rax,%rdi
    788c:	48 83 ff 09          	cmp    $0x9,%rdi
    7890:	0f 87 89 fe ff ff    	ja     771f <redisFormatCommandArgv+0xdf>
    7896:	b8 04 00 00 00       	mov    $0x4,%eax
    789b:	e9 d0 fe ff ff       	jmp    7770 <redisFormatCommandArgv+0x130>
    78a0:	8d 46 05             	lea    0x5(%rsi),%eax
    78a3:	e9 c8 fe ff ff       	jmp    7770 <redisFormatCommandArgv+0x130>
    78a8:	0f 1f 84 00 00 00 00 	nopl   0x0(%rax,%rax,1)
    78af:	00 
    78b0:	8d 46 06             	lea    0x6(%rsi),%eax
    78b3:	e9 b8 fe ff ff       	jmp    7770 <redisFormatCommandArgv+0x130>
    78b8:	0f 1f 84 00 00 00 00 	nopl   0x0(%rax,%rax,1)
    78bf:	00 
    78c0:	8d 46 07             	lea    0x7(%rsi),%eax
    78c3:	e9 a8 fe ff ff       	jmp    7770 <redisFormatCommandArgv+0x130>
    78c8:	48 8d 05 36 b8 01 00 	lea    0x1b836(%rip),%rax        # 23105 <_IO_stdin_used+0x105>
    78cf:	4c 89 65 b8          	mov    %r12,-0x48(%rbp)
    78d3:	4d 8d 7c 1d 00       	lea    0x0(%r13,%rbx,1),%r15
    78d8:	4d 89 cc             	mov    %r9,%r12
    78db:	48 89 45 c0          	mov    %rax,-0x40(%rbp)
    78df:	0f b7 05 0c c4 01 00 	movzwl 0x1c40c(%rip),%eax        # 23cf2 <flags.11+0x7>
    78e6:	66 89 45 c8          	mov    %ax,-0x38(%rbp)
    78ea:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
    78f0:	49 8b 7d 00          	mov    0x0(%r13),%rdi
    78f4:	49 83 c5 08          	add    $0x8,%r13
    78f8:	e8 73 aa ff ff       	call   2370 <strlen@plt>
    78fd:	48 8b 4d c0          	mov    -0x40(%rbp),%rcx
    7901:	4b 8d 3c 26          	lea    (%r14,%r12,1),%rdi
    7905:	48 c7 c2 ff ff ff ff 	mov    $0xffffffffffffffff,%rdx
    790c:	48 89 c3             	mov    %rax,%rbx
    790f:	49 89 c0             	mov    %rax,%r8
    7912:	be 02 00 00 00       	mov    $0x2,%esi
    7917:	31 c0                	xor    %eax,%eax
    7919:	e8 02 ac ff ff       	call   2520 <__sprintf_chk@plt>
    791e:	49 8b 75 f8          	mov    -0x8(%r13),%rsi
    7922:	48 89 da             	mov    %rbx,%rdx
    7925:	48 98                	cltq
    7927:	49 01 c4             	add    %rax,%r12
    792a:	4b 8d 3c 26          	lea    (%r14,%r12,1),%rdi
    792e:	e8 1d ab ff ff       	call   2450 <memcpy@plt>
    7933:	49 8d 04 1c          	lea    (%r12,%rbx,1),%rax
    7937:	0f b7 5d c8          	movzwl -0x38(%rbp),%ebx
    793b:	4d 39 ef             	cmp    %r13,%r15
    793e:	4c 8d 60 02          	lea    0x2(%rax),%r12
    7942:	66 41 89 1c 06       	mov    %bx,(%r14,%rax,1)
    7947:	75 a7                	jne    78f0 <redisFormatCommandArgv+0x2b0>
    7949:	4d 89 e1             	mov    %r12,%r9
    794c:	4c 8b 65 b8          	mov    -0x48(%rbp),%r12
    7950:	e9 f8 fe ff ff       	jmp    784d <redisFormatCommandArgv+0x20d>
    7955:	44 8d 66 05          	lea    0x5(%rsi),%r12d
    7959:	e9 73 fd ff ff       	jmp    76d1 <redisFormatCommandArgv+0x91>
    795e:	44 8d 66 06          	lea    0x6(%rsi),%r12d
    7962:	e9 6a fd ff ff       	jmp    76d1 <redisFormatCommandArgv+0x91>
    7967:	44 8d 66 07          	lea    0x7(%rsi),%r12d
    796b:	e9 61 fd ff ff       	jmp    76d1 <redisFormatCommandArgv+0x91>
    7970:	49 8d 7c 24 01       	lea    0x1(%r12),%rdi
    7975:	ff d0                	call   *%rax
    7977:	48 85 c0             	test   %rax,%rax
    797a:	49 89 c6             	mov    %rax,%r14
    797d:	74 34                	je     79b3 <redisFormatCommandArgv+0x373>
    797f:	44 8b 45 c0          	mov    -0x40(%rbp),%r8d
    7983:	48 8d 0d 75 b7 01 00 	lea    0x1b775(%rip),%rcx        # 230ff <_IO_stdin_used+0xff>
    798a:	4c 89 f7             	mov    %r14,%rdi
    798d:	31 c0                	xor    %eax,%eax
    798f:	48 c7 c2 ff ff ff ff 	mov    $0xffffffffffffffff,%rdx
    7996:	be 02 00 00 00       	mov    $0x2,%esi
    799b:	e8 80 ab ff ff       	call   2520 <__sprintf_chk@plt>
    79a0:	4c 63 c8             	movslq %eax,%r9
    79a3:	e9 a5 fe ff ff       	jmp    784d <redisFormatCommandArgv+0x20d>
    79a8:	41 bc 04 00 00 00    	mov    $0x4,%r12d
    79ae:	e9 1e fd ff ff       	jmp    76d1 <redisFormatCommandArgv+0x91>
    79b3:	48 c7 c0 ff ff ff ff 	mov    $0xffffffffffffffff,%rax
    79ba:	e9 a6 fe ff ff       	jmp    7865 <redisFormatCommandArgv+0x225>
    79bf:	48 c7 c0 ff ff ff ff 	mov    $0xffffffffffffffff,%rax
    79c6:	c3                   	ret

Disassembly of section .fini:
