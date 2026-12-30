
build/candidate:     file format elf64-x86-64


Disassembly of section .init:

Disassembly of section .plt:

Disassembly of section .plt.got:

Disassembly of section .plt.sec:

Disassembly of section .text:

0000000000007640 <redisFormatCommandArgv>:
    7640:	f3 0f 1e fa          	endbr64
    7644:	48 85 ff             	test   %rdi,%rdi
    7647:	0f 84 6b 04 00 00    	je     7ab8 <redisFormatCommandArgv+0x478>
    764d:	55                   	push   %rbp
    764e:	49 89 f8             	mov    %rdi,%r8
    7651:	48 89 e5             	mov    %rsp,%rbp
    7654:	41 57                	push   %r15
    7656:	4c 63 fe             	movslq %esi,%r15
    7659:	41 56                	push   %r14
    765b:	49 89 d6             	mov    %rdx,%r14
    765e:	41 55                	push   %r13
    7660:	49 89 cd             	mov    %rcx,%r13
    7663:	41 54                	push   %r12
    7665:	53                   	push   %rbx
    7666:	89 f3                	mov    %esi,%ebx
    7668:	48 83 ec 28          	sub    $0x28,%rsp
    766c:	49 83 ff 09          	cmp    $0x9,%r15
    7670:	0f 86 2b 04 00 00    	jbe    7aa1 <redisFormatCommandArgv+0x461>
    7676:	4c 89 f9             	mov    %r15,%rcx
    7679:	be 01 00 00 00       	mov    $0x1,%esi
    767e:	48 bf 4b 59 86 38 d6 	movabs $0x346dc5d63886594b,%rdi
    7685:	c5 6d 34 
    7688:	eb 3d                	jmp    76c7 <redisFormatCommandArgv+0x87>
    768a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
    7690:	48 81 f9 e7 03 00 00 	cmp    $0x3e7,%rcx
    7697:	0f 86 aa 03 00 00    	jbe    7a47 <redisFormatCommandArgv+0x407>
    769d:	48 81 f9 0f 27 00 00 	cmp    $0x270f,%rcx
    76a4:	0f 86 a6 03 00 00    	jbe    7a50 <redisFormatCommandArgv+0x410>
    76aa:	48 89 c8             	mov    %rcx,%rax
    76ad:	48 f7 e7             	mul    %rdi
    76b0:	48 81 f9 9f 86 01 00 	cmp    $0x1869f,%rcx
    76b7:	0f 86 9c 03 00 00    	jbe    7a59 <redisFormatCommandArgv+0x419>
    76bd:	48 c1 ea 0b          	shr    $0xb,%rdx
    76c1:	83 c6 04             	add    $0x4,%esi
    76c4:	48 89 d1             	mov    %rdx,%rcx
    76c7:	48 83 f9 63          	cmp    $0x63,%rcx
    76cb:	77 c3                	ja     7690 <redisFormatCommandArgv+0x50>
    76cd:	44 8d 4e 04          	lea    0x4(%rsi),%r9d
    76d1:	85 db                	test   %ebx,%ebx
    76d3:	89 5d c0             	mov    %ebx,-0x40(%rbp)
    76d6:	48 8b 15 43 39 02 00 	mov    0x23943(%rip),%rdx        # 2b020 <malloc@GLIBC_2.2.5>
    76dd:	4c 89 45 b8          	mov    %r8,-0x48(%rbp)
    76e1:	0f 8e 7b 03 00 00    	jle    7a62 <redisFormatCommandArgv+0x422>
    76e7:	48 89 55 b0          	mov    %rdx,-0x50(%rbp)
    76eb:	4c 89 e8             	mov    %r13,%rax
    76ee:	4d 89 cd             	mov    %r9,%r13
    76f1:	4a 8d 1c fd 00 00 00 	lea    0x0(,%r15,8),%rbx
    76f8:	00 
    76f9:	49 bc 4b 59 86 38 d6 	movabs $0x346dc5d63886594b,%r12
    7700:	c5 6d 34 
    7703:	4d 89 f1             	mov    %r14,%r9
    7706:	49 89 c7             	mov    %rax,%r15
    7709:	45 31 f6             	xor    %r14d,%r14d
    770c:	0f 1f 40 00          	nopl   0x0(%rax)
    7710:	4d 85 ff             	test   %r15,%r15
    7713:	0f 84 b7 01 00 00    	je     78d0 <redisFormatCommandArgv+0x290>
    7719:	4b 8b 3c 37          	mov    (%r15,%r14,1),%rdi
    771d:	48 83 ff 09          	cmp    $0x9,%rdi
    7721:	0f 86 c7 01 00 00    	jbe    78ee <redisFormatCommandArgv+0x2ae>
    7727:	48 89 f9             	mov    %rdi,%rcx
    772a:	be 01 00 00 00       	mov    $0x1,%esi
    772f:	eb 3e                	jmp    776f <redisFormatCommandArgv+0x12f>
    7731:	0f 1f 80 00 00 00 00 	nopl   0x0(%rax)
    7738:	48 81 f9 e7 03 00 00 	cmp    $0x3e7,%rcx
    773f:	0f 86 bb 01 00 00    	jbe    7900 <redisFormatCommandArgv+0x2c0>
    7745:	48 81 f9 0f 27 00 00 	cmp    $0x270f,%rcx
    774c:	0f 86 be 01 00 00    	jbe    7910 <redisFormatCommandArgv+0x2d0>
    7752:	48 89 c8             	mov    %rcx,%rax
    7755:	49 f7 e4             	mul    %r12
    7758:	48 81 f9 9f 86 01 00 	cmp    $0x1869f,%rcx
    775f:	0f 86 bb 01 00 00    	jbe    7920 <redisFormatCommandArgv+0x2e0>
    7765:	48 c1 ea 0b          	shr    $0xb,%rdx
    7769:	83 c6 04             	add    $0x4,%esi
    776c:	48 89 d1             	mov    %rdx,%rcx
    776f:	48 83 f9 63          	cmp    $0x63,%rcx
    7773:	77 c3                	ja     7738 <redisFormatCommandArgv+0xf8>
    7775:	8d 46 04             	lea    0x4(%rsi),%eax
    7778:	4e 8d 6c 2f 02       	lea    0x2(%rdi,%r13,1),%r13
    777d:	49 83 c6 08          	add    $0x8,%r14
    7781:	49 01 c5             	add    %rax,%r13
    7784:	4c 39 f3             	cmp    %r14,%rbx
    7787:	75 87                	jne    7710 <redisFormatCommandArgv+0xd0>
    7789:	4c 89 6d c8          	mov    %r13,-0x38(%rbp)
    778d:	49 8d 7d 01          	lea    0x1(%r13),%rdi
    7791:	48 8b 55 b0          	mov    -0x50(%rbp),%rdx
    7795:	4d 89 ce             	mov    %r9,%r14
    7798:	ff d2                	call   *%rdx
    779a:	4d 89 fd             	mov    %r15,%r13
    779d:	49 89 df             	mov    %rbx,%r15
    77a0:	48 85 c0             	test   %rax,%rax
    77a3:	49 89 c4             	mov    %rax,%r12
    77a6:	0f 84 00 03 00 00    	je     7aac <redisFormatCommandArgv+0x46c>
    77ac:	44 8b 45 c0          	mov    -0x40(%rbp),%r8d
    77b0:	48 89 c7             	mov    %rax,%rdi
    77b3:	31 c0                	xor    %eax,%eax
    77b5:	48 8d 0d 43 b9 01 00 	lea    0x1b943(%rip),%rcx        # 230ff <_IO_stdin_used+0xff>
    77bc:	48 c7 c2 ff ff ff ff 	mov    $0xffffffffffffffff,%rdx
    77c3:	be 02 00 00 00       	mov    $0x2,%esi
    77c8:	e8 53 ad ff ff       	call   2520 <__sprintf_chk@plt>
    77cd:	4d 85 ed             	test   %r13,%r13
    77d0:	4c 8b 4d c8          	mov    -0x38(%rbp),%r9
    77d4:	48 63 d8             	movslq %eax,%rbx
    77d7:	0f 84 7e 01 00 00    	je     795b <redisFormatCommandArgv+0x31b>
    77dd:	4b 8d 44 3d 00       	lea    0x0(%r13,%r15,1),%rax
    77e2:	4c 89 4d b0          	mov    %r9,-0x50(%rbp)
    77e6:	48 89 45 c0          	mov    %rax,-0x40(%rbp)
    77ea:	0f b7 05 01 c5 01 00 	movzwl 0x1c501(%rip),%eax        # 23cf2 <flags.11+0x7>
    77f1:	66 89 45 c8          	mov    %ax,-0x38(%rbp)
    77f5:	4c 89 f0             	mov    %r14,%rax
    77f8:	4d 89 ee             	mov    %r13,%r14
    77fb:	49 89 c5             	mov    %rax,%r13
    77fe:	e9 90 00 00 00       	jmp    7893 <redisFormatCommandArgv+0x253>
    7803:	0f 1f 44 00 00       	nopl   0x0(%rax,%rax,1)
    7808:	41 83 ff 09          	cmp    $0x9,%r15d
    780c:	c6 07 24             	movb   $0x24,(%rdi)
    780f:	48 8d 53 01          	lea    0x1(%rbx),%rdx
    7813:	44 89 f8             	mov    %r15d,%eax
    7816:	76 1a                	jbe    7832 <redisFormatCommandArgv+0x1f2>
    7818:	b9 cd cc cc cc       	mov    $0xcccccccd,%ecx
    781d:	49 8d 34 14          	lea    (%r12,%rdx,1),%rsi
    7821:	48 8d 53 02          	lea    0x2(%rbx),%rdx
    7825:	48 0f af c8          	imul   %rax,%rcx
    7829:	48 c1 e9 23          	shr    $0x23,%rcx
    782d:	83 c1 30             	add    $0x30,%ecx
    7830:	88 0e                	mov    %cl,(%rsi)
    7832:	bb cd cc cc cc       	mov    $0xcccccccd,%ebx
    7837:	41 c6 44 14 01 0d    	movb   $0xd,0x1(%r12,%rdx,1)
    783d:	48 0f af c3          	imul   %rbx,%rax
    7841:	41 c6 44 14 02 0a    	movb   $0xa,0x2(%r12,%rdx,1)
    7847:	48 8d 5a 03          	lea    0x3(%rdx),%rbx
    784b:	48 c1 e8 23          	shr    $0x23,%rax
    784f:	8d 0c 80             	lea    (%rax,%rax,4),%ecx
    7852:	44 89 f8             	mov    %r15d,%eax
    7855:	01 c9                	add    %ecx,%ecx
    7857:	29 c8                	sub    %ecx,%eax
    7859:	83 c0 30             	add    $0x30,%eax
    785c:	41 88 04 14          	mov    %al,(%r12,%rdx,1)
    7860:	49 8b 75 00          	mov    0x0(%r13),%rsi
    7864:	49 8d 3c 1c          	lea    (%r12,%rbx,1),%rdi
    7868:	4c 89 fa             	mov    %r15,%rdx
    786b:	49 83 c6 08          	add    $0x8,%r14
    786f:	49 83 c5 08          	add    $0x8,%r13
    7873:	e8 d8 ab ff ff       	call   2450 <memcpy@plt>
    7878:	0f b7 7d c8          	movzwl -0x38(%rbp),%edi
    787c:	4a 8d 04 3b          	lea    (%rbx,%r15,1),%rax
    7880:	4c 3b 75 c0          	cmp    -0x40(%rbp),%r14
    7884:	48 8d 58 02          	lea    0x2(%rax),%rbx
    7888:	66 41 89 3c 04       	mov    %di,(%r12,%rax,1)
    788d:	0f 84 9d 00 00 00    	je     7930 <redisFormatCommandArgv+0x2f0>
    7893:	4d 8b 3e             	mov    (%r14),%r15
    7896:	49 8d 3c 1c          	lea    (%r12,%rbx,1),%rdi
    789a:	49 83 ff 63          	cmp    $0x63,%r15
    789e:	0f 86 64 ff ff ff    	jbe    7808 <redisFormatCommandArgv+0x1c8>
    78a4:	4d 89 f8             	mov    %r15,%r8
    78a7:	48 8d 0d 57 b8 01 00 	lea    0x1b857(%rip),%rcx        # 23105 <_IO_stdin_used+0x105>
    78ae:	48 c7 c2 ff ff ff ff 	mov    $0xffffffffffffffff,%rdx
    78b5:	31 c0                	xor    %eax,%eax
    78b7:	be 02 00 00 00       	mov    $0x2,%esi
    78bc:	e8 5f ac ff ff       	call   2520 <__sprintf_chk@plt>
    78c1:	48 98                	cltq
    78c3:	48 01 c3             	add    %rax,%rbx
    78c6:	eb 98                	jmp    7860 <redisFormatCommandArgv+0x220>
    78c8:	0f 1f 84 00 00 00 00 	nopl   0x0(%rax,%rax,1)
    78cf:	00 
    78d0:	4b 8b 3c 31          	mov    (%r9,%r14,1),%rdi
    78d4:	4c 89 4d c8          	mov    %r9,-0x38(%rbp)
    78d8:	e8 93 aa ff ff       	call   2370 <strlen@plt>
    78dd:	4c 8b 4d c8          	mov    -0x38(%rbp),%r9
    78e1:	48 89 c7             	mov    %rax,%rdi
    78e4:	48 83 ff 09          	cmp    $0x9,%rdi
    78e8:	0f 87 39 fe ff ff    	ja     7727 <redisFormatCommandArgv+0xe7>
    78ee:	b8 04 00 00 00       	mov    $0x4,%eax
    78f3:	e9 80 fe ff ff       	jmp    7778 <redisFormatCommandArgv+0x138>
    78f8:	0f 1f 84 00 00 00 00 	nopl   0x0(%rax,%rax,1)
    78ff:	00 
    7900:	8d 46 05             	lea    0x5(%rsi),%eax
    7903:	e9 70 fe ff ff       	jmp    7778 <redisFormatCommandArgv+0x138>
    7908:	0f 1f 84 00 00 00 00 	nopl   0x0(%rax,%rax,1)
    790f:	00 
    7910:	8d 46 06             	lea    0x6(%rsi),%eax
    7913:	e9 60 fe ff ff       	jmp    7778 <redisFormatCommandArgv+0x138>
    7918:	0f 1f 84 00 00 00 00 	nopl   0x0(%rax,%rax,1)
    791f:	00 
    7920:	8d 46 07             	lea    0x7(%rsi),%eax
    7923:	e9 50 fe ff ff       	jmp    7778 <redisFormatCommandArgv+0x138>
    7928:	0f 1f 84 00 00 00 00 	nopl   0x0(%rax,%rax,1)
    792f:	00 
    7930:	4c 8b 4d b0          	mov    -0x50(%rbp),%r9
    7934:	49 39 d9             	cmp    %rbx,%r9
    7937:	0f 85 a4 ae ff ff    	jne    27e1 <redisFormatCommandArgv.cold>
    793d:	48 8b 45 b8          	mov    -0x48(%rbp),%rax
    7941:	43 c6 04 0c 00       	movb   $0x0,(%r12,%r9,1)
    7946:	4c 89 20             	mov    %r12,(%rax)
    7949:	4c 89 c8             	mov    %r9,%rax
    794c:	48 83 c4 28          	add    $0x28,%rsp
    7950:	5b                   	pop    %rbx
    7951:	41 5c                	pop    %r12
    7953:	41 5d                	pop    %r13
    7955:	41 5e                	pop    %r14
    7957:	41 5f                	pop    %r15
    7959:	5d                   	pop    %rbp
    795a:	c3                   	ret
    795b:	4b 8d 04 3e          	lea    (%r14,%r15,1),%rax
    795f:	4c 89 4d b0          	mov    %r9,-0x50(%rbp)
    7963:	41 bd cd cc cc cc    	mov    $0xcccccccd,%r13d
    7969:	48 89 45 c0          	mov    %rax,-0x40(%rbp)
    796d:	0f b7 05 7e c3 01 00 	movzwl 0x1c37e(%rip),%eax        # 23cf2 <flags.11+0x7>
    7974:	66 89 45 c8          	mov    %ax,-0x38(%rbp)
    7978:	eb 5f                	jmp    79d9 <redisFormatCommandArgv+0x399>
    797a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
    7980:	89 c0                	mov    %eax,%eax
    7982:	49 0f af c5          	imul   %r13,%rax
    7986:	41 c6 44 14 01 0d    	movb   $0xd,0x1(%r12,%rdx,1)
    798c:	48 8d 5a 03          	lea    0x3(%rdx),%rbx
    7990:	41 c6 44 14 02 0a    	movb   $0xa,0x2(%r12,%rdx,1)
    7996:	48 c1 e8 23          	shr    $0x23,%rax
    799a:	8d 0c 80             	lea    (%rax,%rax,4),%ecx
    799d:	44 89 f8             	mov    %r15d,%eax
    79a0:	01 c9                	add    %ecx,%ecx
    79a2:	29 c8                	sub    %ecx,%eax
    79a4:	83 c0 30             	add    $0x30,%eax
    79a7:	41 88 04 14          	mov    %al,(%r12,%rdx,1)
    79ab:	49 8b 36             	mov    (%r14),%rsi
    79ae:	49 8d 3c 1c          	lea    (%r12,%rbx,1),%rdi
    79b2:	4c 89 fa             	mov    %r15,%rdx
    79b5:	49 83 c6 08          	add    $0x8,%r14
    79b9:	e8 92 aa ff ff       	call   2450 <memcpy@plt>
    79be:	0f b7 7d c8          	movzwl -0x38(%rbp),%edi
    79c2:	4a 8d 04 3b          	lea    (%rbx,%r15,1),%rax
    79c6:	4c 39 75 c0          	cmp    %r14,-0x40(%rbp)
    79ca:	48 8d 58 02          	lea    0x2(%rax),%rbx
    79ce:	66 41 89 3c 04       	mov    %di,(%r12,%rax,1)
    79d3:	0f 84 57 ff ff ff    	je     7930 <redisFormatCommandArgv+0x2f0>
    79d9:	49 8b 3e             	mov    (%r14),%rdi
    79dc:	e8 8f a9 ff ff       	call   2370 <strlen@plt>
    79e1:	49 8d 3c 1c          	lea    (%r12,%rbx,1),%rdi
    79e5:	48 83 f8 63          	cmp    $0x63,%rax
    79e9:	49 89 c7             	mov    %rax,%r15
    79ec:	77 32                	ja     7a20 <redisFormatCommandArgv+0x3e0>
    79ee:	83 f8 09             	cmp    $0x9,%eax
    79f1:	c6 07 24             	movb   $0x24,(%rdi)
    79f4:	48 8d 53 01          	lea    0x1(%rbx),%rdx
    79f8:	76 86                	jbe    7980 <redisFormatCommandArgv+0x340>
    79fa:	89 c0                	mov    %eax,%eax
    79fc:	49 8d 34 14          	lea    (%r12,%rdx,1),%rsi
    7a00:	48 8d 53 02          	lea    0x2(%rbx),%rdx
    7a04:	48 89 c1             	mov    %rax,%rcx
    7a07:	49 0f af cd          	imul   %r13,%rcx
    7a0b:	48 c1 e9 23          	shr    $0x23,%rcx
    7a0f:	83 c1 30             	add    $0x30,%ecx
    7a12:	88 0e                	mov    %cl,(%rsi)
    7a14:	e9 69 ff ff ff       	jmp    7982 <redisFormatCommandArgv+0x342>
    7a19:	0f 1f 80 00 00 00 00 	nopl   0x0(%rax)
    7a20:	49 89 c0             	mov    %rax,%r8
    7a23:	48 8d 0d db b6 01 00 	lea    0x1b6db(%rip),%rcx        # 23105 <_IO_stdin_used+0x105>
    7a2a:	48 c7 c2 ff ff ff ff 	mov    $0xffffffffffffffff,%rdx
    7a31:	31 c0                	xor    %eax,%eax
    7a33:	be 02 00 00 00       	mov    $0x2,%esi
    7a38:	e8 e3 aa ff ff       	call   2520 <__sprintf_chk@plt>
    7a3d:	48 98                	cltq
    7a3f:	48 01 c3             	add    %rax,%rbx
    7a42:	e9 64 ff ff ff       	jmp    79ab <redisFormatCommandArgv+0x36b>
    7a47:	44 8d 4e 05          	lea    0x5(%rsi),%r9d
    7a4b:	e9 81 fc ff ff       	jmp    76d1 <redisFormatCommandArgv+0x91>
    7a50:	44 8d 4e 06          	lea    0x6(%rsi),%r9d
    7a54:	e9 78 fc ff ff       	jmp    76d1 <redisFormatCommandArgv+0x91>
    7a59:	44 8d 4e 07          	lea    0x7(%rsi),%r9d
    7a5d:	e9 6f fc ff ff       	jmp    76d1 <redisFormatCommandArgv+0x91>
    7a62:	4c 89 4d c8          	mov    %r9,-0x38(%rbp)
    7a66:	49 8d 79 01          	lea    0x1(%r9),%rdi
    7a6a:	ff d2                	call   *%rdx
    7a6c:	48 85 c0             	test   %rax,%rax
    7a6f:	49 89 c4             	mov    %rax,%r12
    7a72:	74 38                	je     7aac <redisFormatCommandArgv+0x46c>
    7a74:	44 8b 45 c0          	mov    -0x40(%rbp),%r8d
    7a78:	48 8d 0d 80 b6 01 00 	lea    0x1b680(%rip),%rcx        # 230ff <_IO_stdin_used+0xff>
    7a7f:	4c 89 e7             	mov    %r12,%rdi
    7a82:	31 c0                	xor    %eax,%eax
    7a84:	48 c7 c2 ff ff ff ff 	mov    $0xffffffffffffffff,%rdx
    7a8b:	be 02 00 00 00       	mov    $0x2,%esi
    7a90:	e8 8b aa ff ff       	call   2520 <__sprintf_chk@plt>
    7a95:	4c 8b 4d c8          	mov    -0x38(%rbp),%r9
    7a99:	48 63 d8             	movslq %eax,%rbx
    7a9c:	e9 93 fe ff ff       	jmp    7934 <redisFormatCommandArgv+0x2f4>
    7aa1:	41 b9 04 00 00 00    	mov    $0x4,%r9d
    7aa7:	e9 25 fc ff ff       	jmp    76d1 <redisFormatCommandArgv+0x91>
    7aac:	48 c7 c0 ff ff ff ff 	mov    $0xffffffffffffffff,%rax
    7ab3:	e9 94 fe ff ff       	jmp    794c <redisFormatCommandArgv+0x30c>
    7ab8:	48 c7 c0 ff ff ff ff 	mov    $0xffffffffffffffff,%rax
    7abf:	c3                   	ret

Disassembly of section .fini:
