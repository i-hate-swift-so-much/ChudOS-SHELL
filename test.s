
bin/shell.elf:     file format elf64-x86-64


Disassembly of section .text:

0000000004001000 <_start>:
 4001000:	5f                   	pop    %rdi
 4001001:	48 89 e6             	mov    %rsp,%rsi
 4001004:	e8 0e 02 00 00       	call   4001217 <main>
 4001009:	50                   	push   %rax
 400100a:	48 c7 c0 00 00 00 00 	mov    $0x0,%rax
 4001011:	5b                   	pop    %rbx
 4001012:	48 c7 c1 00 00 00 00 	mov    $0x0,%rcx
 4001019:	48 c7 c2 00 00 00 00 	mov    $0x0,%rdx
 4001020:	cd 80                	int    $0x80

0000000004001022 <string_size>:
 4001022:	55                   	push   %rbp
 4001023:	48 89 e5             	mov    %rsp,%rbp
 4001026:	48 89 7d e8          	mov    %rdi,-0x18(%rbp)
 400102a:	48 c7 45 f8 00 00 00 	movq   $0x0,-0x8(%rbp)
 4001031:	00 
 4001032:	eb 05                	jmp    4001039 <string_size+0x17>
 4001034:	48 83 45 f8 01       	addq   $0x1,-0x8(%rbp)
 4001039:	48 8b 55 e8          	mov    -0x18(%rbp),%rdx
 400103d:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
 4001041:	48 01 d0             	add    %rdx,%rax
 4001044:	0f b6 00             	movzbl (%rax),%eax
 4001047:	84 c0                	test   %al,%al
 4001049:	74 0a                	je     4001055 <string_size+0x33>
 400104b:	48 81 7d f8 ff 00 00 	cmpq   $0xff,-0x8(%rbp)
 4001052:	00 
 4001053:	76 df                	jbe    4001034 <string_size+0x12>
 4001055:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
 4001059:	5d                   	pop    %rbp
 400105a:	c3                   	ret

000000000400105b <print>:
 400105b:	55                   	push   %rbp
 400105c:	48 89 e5             	mov    %rsp,%rbp
 400105f:	48 83 ec 20          	sub    $0x20,%rsp
 4001063:	48 89 7d e8          	mov    %rdi,-0x18(%rbp)
 4001067:	48 8b 45 e8          	mov    -0x18(%rbp),%rax
 400106b:	48 89 c7             	mov    %rax,%rdi
 400106e:	e8 af ff ff ff       	call   4001022 <string_size>
 4001073:	48 89 45 f8          	mov    %rax,-0x8(%rbp)
 4001077:	48 8b 55 f8          	mov    -0x8(%rbp),%rdx
 400107b:	48 8b 45 e8          	mov    -0x18(%rbp),%rax
 400107f:	48 89 c6             	mov    %rax,%rsi
 4001082:	bf 01 00 00 00       	mov    $0x1,%edi
 4001087:	e8 d7 0a 00 00       	call   4001b63 <write>
 400108c:	90                   	nop
 400108d:	c9                   	leave
 400108e:	c3                   	ret

000000000400108f <print_bytes>:
 400108f:	55                   	push   %rbp
 4001090:	48 89 e5             	mov    %rsp,%rbp
 4001093:	48 83 ec 40          	sub    $0x40,%rsp
 4001097:	48 89 7d c8          	mov    %rdi,-0x38(%rbp)
 400109b:	48 8b 45 c8          	mov    -0x38(%rbp),%rax
 400109f:	48 c1 e8 0a          	shr    $0xa,%rax
 40010a3:	48 89 45 f8          	mov    %rax,-0x8(%rbp)
 40010a7:	48 8b 45 c8          	mov    -0x38(%rbp),%rax
 40010ab:	48 c1 e8 14          	shr    $0x14,%rax
 40010af:	48 89 45 f0          	mov    %rax,-0x10(%rbp)
 40010b3:	48 8b 45 c8          	mov    -0x38(%rbp),%rax
 40010b7:	48 c1 e8 1e          	shr    $0x1e,%rax
 40010bb:	48 89 45 e8          	mov    %rax,-0x18(%rbp)
 40010bf:	48 83 7d e8 00       	cmpq   $0x0,-0x18(%rbp)
 40010c4:	74 34                	je     40010fa <print_bytes+0x6b>
 40010c6:	48 8b 45 e8          	mov    -0x18(%rbp),%rax
 40010ca:	89 c1                	mov    %eax,%ecx
 40010cc:	48 8d 45 d0          	lea    -0x30(%rbp),%rax
 40010d0:	ba 14 00 00 00       	mov    $0x14,%edx
 40010d5:	48 89 c6             	mov    %rax,%rsi
 40010d8:	89 cf                	mov    %ecx,%edi
 40010da:	e8 e4 0a 00 00       	call   4001bc3 <int_to_buffer>
 40010df:	48 8d 45 d0          	lea    -0x30(%rbp),%rax
 40010e3:	48 89 c7             	mov    %rax,%rdi
 40010e6:	e8 70 ff ff ff       	call   400105b <print>
 40010eb:	bf 00 30 00 04       	mov    $0x4003000,%edi
 40010f0:	e8 66 ff ff ff       	call   400105b <print>
 40010f5:	e9 9f 00 00 00       	jmp    4001199 <print_bytes+0x10a>
 40010fa:	48 83 7d f0 00       	cmpq   $0x0,-0x10(%rbp)
 40010ff:	74 31                	je     4001132 <print_bytes+0xa3>
 4001101:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
 4001105:	89 c1                	mov    %eax,%ecx
 4001107:	48 8d 45 d0          	lea    -0x30(%rbp),%rax
 400110b:	ba 14 00 00 00       	mov    $0x14,%edx
 4001110:	48 89 c6             	mov    %rax,%rsi
 4001113:	89 cf                	mov    %ecx,%edi
 4001115:	e8 a9 0a 00 00       	call   4001bc3 <int_to_buffer>
 400111a:	48 8d 45 d0          	lea    -0x30(%rbp),%rax
 400111e:	48 89 c7             	mov    %rax,%rdi
 4001121:	e8 35 ff ff ff       	call   400105b <print>
 4001126:	bf 09 30 00 04       	mov    $0x4003009,%edi
 400112b:	e8 2b ff ff ff       	call   400105b <print>
 4001130:	eb 67                	jmp    4001199 <print_bytes+0x10a>
 4001132:	48 83 7d f8 00       	cmpq   $0x0,-0x8(%rbp)
 4001137:	74 31                	je     400116a <print_bytes+0xdb>
 4001139:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
 400113d:	89 c1                	mov    %eax,%ecx
 400113f:	48 8d 45 d0          	lea    -0x30(%rbp),%rax
 4001143:	ba 14 00 00 00       	mov    $0x14,%edx
 4001148:	48 89 c6             	mov    %rax,%rsi
 400114b:	89 cf                	mov    %ecx,%edi
 400114d:	e8 71 0a 00 00       	call   4001bc3 <int_to_buffer>
 4001152:	48 8d 45 d0          	lea    -0x30(%rbp),%rax
 4001156:	48 89 c7             	mov    %rax,%rdi
 4001159:	e8 fd fe ff ff       	call   400105b <print>
 400115e:	bf 12 30 00 04       	mov    $0x4003012,%edi
 4001163:	e8 f3 fe ff ff       	call   400105b <print>
 4001168:	eb 2f                	jmp    4001199 <print_bytes+0x10a>
 400116a:	48 8b 45 c8          	mov    -0x38(%rbp),%rax
 400116e:	89 c1                	mov    %eax,%ecx
 4001170:	48 8d 45 d0          	lea    -0x30(%rbp),%rax
 4001174:	ba 14 00 00 00       	mov    $0x14,%edx
 4001179:	48 89 c6             	mov    %rax,%rsi
 400117c:	89 cf                	mov    %ecx,%edi
 400117e:	e8 40 0a 00 00       	call   4001bc3 <int_to_buffer>
 4001183:	48 8d 45 d0          	lea    -0x30(%rbp),%rax
 4001187:	48 89 c7             	mov    %rax,%rdi
 400118a:	e8 cc fe ff ff       	call   400105b <print>
 400118f:	bf 1b 30 00 04       	mov    $0x400301b,%edi
 4001194:	e8 c2 fe ff ff       	call   400105b <print>
 4001199:	90                   	nop
 400119a:	c9                   	leave
 400119b:	c3                   	ret

000000000400119c <help>:
 400119c:	55                   	push   %rbp
 400119d:	48 89 e5             	mov    %rsp,%rbp
 40011a0:	bf 25 30 00 04       	mov    $0x4003025,%edi
 40011a5:	e8 b1 fe ff ff       	call   400105b <print>
 40011aa:	bf 38 30 00 04       	mov    $0x4003038,%edi
 40011af:	e8 a7 fe ff ff       	call   400105b <print>
 40011b4:	bf 70 30 00 04       	mov    $0x4003070,%edi
 40011b9:	e8 9d fe ff ff       	call   400105b <print>
 40011be:	bf 98 30 00 04       	mov    $0x4003098,%edi
 40011c3:	e8 93 fe ff ff       	call   400105b <print>
 40011c8:	bf e8 30 00 04       	mov    $0x40030e8,%edi
 40011cd:	e8 89 fe ff ff       	call   400105b <print>
 40011d2:	bf 18 31 00 04       	mov    $0x4003118,%edi
 40011d7:	e8 7f fe ff ff       	call   400105b <print>
 40011dc:	90                   	nop
 40011dd:	5d                   	pop    %rbp
 40011de:	c3                   	ret

00000000040011df <ChildExit>:
 40011df:	55                   	push   %rbp
 40011e0:	48 89 e5             	mov    %rsp,%rbp
 40011e3:	48 83 ec 20          	sub    $0x20,%rsp
 40011e7:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
 40011eb:	48 89 75 f0          	mov    %rsi,-0x10(%rbp)
 40011ef:	48 89 55 e8          	mov    %rdx,-0x18(%rbp)
 40011f3:	48 89 4d e0          	mov    %rcx,-0x20(%rbp)
 40011f7:	48 83 7d f8 00       	cmpq   $0x0,-0x8(%rbp)
 40011fc:	75 11                	jne    400120f <ChildExit+0x30>
 40011fe:	c6 05 fb 3d 00 00 00 	movb   $0x0,0x3dfb(%rip)        # 4005000 <waiting>
 4001205:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
 4001209:	89 05 f5 3d 00 00    	mov    %eax,0x3df5(%rip)        # 4005004 <exit_code>
 400120f:	e8 06 11 00 00       	call   400231a <sigret>
 4001214:	90                   	nop
 4001215:	c9                   	leave
 4001216:	c3                   	ret

0000000004001217 <main>:
 4001217:	55                   	push   %rbp
 4001218:	48 89 e5             	mov    %rsp,%rbp
 400121b:	53                   	push   %rbx
 400121c:	48 81 ec 68 26 00 00 	sub    $0x2668,%rsp
 4001223:	89 bd 9c d9 ff ff    	mov    %edi,-0x2664(%rbp)
 4001229:	48 89 b5 90 d9 ff ff 	mov    %rsi,-0x2670(%rbp)
 4001230:	48 c7 45 e0 7c 31 00 	movq   $0x400317c,-0x20(%rbp)
 4001237:	04 
 4001238:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%rbp)
 400123f:	eb 2d                	jmp    400126e <main+0x57>
 4001241:	48 8b 85 90 d9 ff ff 	mov    -0x2670(%rbp),%rax
 4001248:	8b 55 ec             	mov    -0x14(%rbp),%edx
 400124b:	48 63 d2             	movslq %edx,%rdx
 400124e:	48 c1 e2 03          	shl    $0x3,%rdx
 4001252:	48 01 d0             	add    %rdx,%rax
 4001255:	48 8b 00             	mov    (%rax),%rax
 4001258:	48 89 c7             	mov    %rax,%rdi
 400125b:	e8 fb fd ff ff       	call   400105b <print>
 4001260:	bf 85 31 00 04       	mov    $0x4003185,%edi
 4001265:	e8 f1 fd ff ff       	call   400105b <print>
 400126a:	83 45 ec 01          	addl   $0x1,-0x14(%rbp)
 400126e:	8b 45 ec             	mov    -0x14(%rbp),%eax
 4001271:	3b 85 9c d9 ff ff    	cmp    -0x2664(%rbp),%eax
 4001277:	7c c8                	jl     4001241 <main+0x2a>
 4001279:	bf 87 31 00 04       	mov    $0x4003187,%edi
 400127e:	e8 1d 0b 00 00       	call   4001da0 <open>
 4001283:	89 45 dc             	mov    %eax,-0x24(%rbp)
 4001286:	8b 45 dc             	mov    -0x24(%rbp),%eax
 4001289:	48 98                	cltq
 400128b:	48 8d 4d 80          	lea    -0x80(%rbp),%rcx
 400128f:	ba 40 00 00 00       	mov    $0x40,%edx
 4001294:	48 89 ce             	mov    %rcx,%rsi
 4001297:	48 89 c7             	mov    %rax,%rdi
 400129a:	e8 5c 0b 00 00       	call   4001dfb <read>
 400129f:	8b 45 dc             	mov    -0x24(%rbp),%eax
 40012a2:	89 c7                	mov    %eax,%edi
 40012a4:	e8 28 0b 00 00       	call   4001dd1 <close>
 40012a9:	48 8d 45 80          	lea    -0x80(%rbp),%rax
 40012ad:	ba 40 00 00 00       	mov    $0x40,%edx
 40012b2:	48 89 c6             	mov    %rax,%rsi
 40012b5:	bf 01 00 00 00       	mov    $0x1,%edi
 40012ba:	e8 a4 08 00 00       	call   4001b63 <write>
 40012bf:	ba 01 00 00 00       	mov    $0x1,%edx
 40012c4:	be 85 31 00 04       	mov    $0x4003185,%esi
 40012c9:	bf 01 00 00 00       	mov    $0x1,%edi
 40012ce:	e8 90 08 00 00       	call   4001b63 <write>
 40012d3:	be df 11 00 04       	mov    $0x40011df,%esi
 40012d8:	bf 00 00 00 00       	mov    $0x0,%edi
 40012dd:	e8 0d 10 00 00       	call   40022ef <sigreg>
 40012e2:	c6 45 eb 00          	movb   $0x0,-0x15(%rbp)
 40012e6:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
 40012ea:	ba 08 00 00 00       	mov    $0x8,%edx
 40012ef:	48 89 c6             	mov    %rax,%rsi
 40012f2:	bf 01 00 00 00       	mov    $0x1,%edi
 40012f7:	e8 67 08 00 00       	call   4001b63 <write>
 40012fc:	48 8d 85 a0 d9 ff ff 	lea    -0x2660(%rbp),%rax
 4001303:	ba 00 01 00 00       	mov    $0x100,%edx
 4001308:	be 00 00 00 00       	mov    $0x0,%esi
 400130d:	48 89 c7             	mov    %rax,%rdi
 4001310:	e8 45 0f 00 00       	call   400225a <memset>
 4001315:	48 8d 85 a0 d9 ff ff 	lea    -0x2660(%rbp),%rax
 400131c:	ba 00 01 00 00       	mov    $0x100,%edx
 4001321:	48 89 c6             	mov    %rax,%rsi
 4001324:	bf 00 00 00 00       	mov    $0x0,%edi
 4001329:	e8 cd 0a 00 00       	call   4001dfb <read>
 400132e:	48 8d 85 60 ff ff ff 	lea    -0xa0(%rbp),%rax
 4001335:	48 8d b5 a0 d9 ff ff 	lea    -0x2660(%rbp),%rsi
 400133c:	b9 00 00 00 00       	mov    $0x0,%ecx
 4001341:	ba 00 01 00 00       	mov    $0x100,%edx
 4001346:	48 89 c7             	mov    %rax,%rdi
 4001349:	e8 a4 0c 00 00       	call   4001ff2 <GetBlock>
 400134e:	ba 01 00 00 00       	mov    $0x1,%edx
 4001353:	be 85 31 00 04       	mov    $0x4003185,%esi
 4001358:	bf 01 00 00 00       	mov    $0x1,%edi
 400135d:	e8 01 08 00 00       	call   4001b63 <write>
 4001362:	0f b6 05 97 2c 00 00 	movzbl 0x2c97(%rip),%eax        # 4004000 <echo_relay>
 4001369:	84 c0                	test   %al,%al
 400136b:	74 23                	je     4001390 <main+0x179>
 400136d:	bf 98 31 00 04       	mov    $0x4003198,%edi
 4001372:	e8 e4 fc ff ff       	call   400105b <print>
 4001377:	48 8d 85 a0 d9 ff ff 	lea    -0x2660(%rbp),%rax
 400137e:	48 89 c7             	mov    %rax,%rdi
 4001381:	e8 d5 fc ff ff       	call   400105b <print>
 4001386:	bf 85 31 00 04       	mov    $0x4003185,%edi
 400138b:	e8 cb fc ff ff       	call   400105b <print>
 4001390:	48 8b 85 68 ff ff ff 	mov    -0x98(%rbp),%rax
 4001397:	8b 95 60 ff ff ff    	mov    -0xa0(%rbp),%edx
 400139d:	48 8d 8d a0 d9 ff ff 	lea    -0x2660(%rbp),%rcx
 40013a4:	48 63 d2             	movslq %edx,%rdx
 40013a7:	48 01 ca             	add    %rcx,%rdx
 40013aa:	48 89 c1             	mov    %rax,%rcx
 40013ad:	be 04 00 00 00       	mov    $0x4,%esi
 40013b2:	bf 9b 31 00 04       	mov    $0x400319b,%edi
 40013b7:	e8 c7 0b 00 00       	call   4001f83 <CompareStrings>
 40013bc:	84 c0                	test   %al,%al
 40013be:	0f 84 6c 01 00 00    	je     4001530 <main+0x319>
 40013c4:	48 8d 85 40 ff ff ff 	lea    -0xc0(%rbp),%rax
 40013cb:	48 8d b5 a0 d9 ff ff 	lea    -0x2660(%rbp),%rsi
 40013d2:	b9 01 00 00 00       	mov    $0x1,%ecx
 40013d7:	ba 00 01 00 00       	mov    $0x100,%edx
 40013dc:	48 89 c7             	mov    %rax,%rdi
 40013df:	e8 0e 0c 00 00       	call   4001ff2 <GetBlock>
 40013e4:	8b 85 40 ff ff ff    	mov    -0xc0(%rbp),%eax
 40013ea:	83 f8 ff             	cmp    $0xffffffff,%eax
 40013ed:	0f 84 24 01 00 00    	je     4001517 <main+0x300>
 40013f3:	e8 de 0a 00 00       	call   4001ed6 <fork>
 40013f8:	48 89 85 38 ff ff ff 	mov    %rax,-0xc8(%rbp)
 40013ff:	c6 05 fa 3b 00 00 01 	movb   $0x1,0x3bfa(%rip)        # 4005000 <waiting>
 4001406:	48 8b 85 38 ff ff ff 	mov    -0xc8(%rbp),%rax
 400140d:	48 85 c0             	test   %rax,%rax
 4001410:	0f 85 a2 00 00 00    	jne    40014b8 <main+0x2a1>
 4001416:	bf a0 31 00 04       	mov    $0x40031a0,%edi
 400141b:	e8 3b fc ff ff       	call   400105b <print>
 4001420:	48 8b 95 48 ff ff ff 	mov    -0xb8(%rbp),%rdx
 4001427:	8b 85 40 ff ff ff    	mov    -0xc0(%rbp),%eax
 400142d:	48 8d 8d a0 d9 ff ff 	lea    -0x2660(%rbp),%rcx
 4001434:	48 98                	cltq
 4001436:	48 01 c1             	add    %rax,%rcx
 4001439:	48 8d 85 a0 da ff ff 	lea    -0x2560(%rbp),%rax
 4001440:	48 89 ce             	mov    %rcx,%rsi
 4001443:	48 89 c7             	mov    %rax,%rdi
 4001446:	e8 50 0e 00 00       	call   400229b <memcpy>
 400144b:	48 8d 85 a0 da ff ff 	lea    -0x2560(%rbp),%rax
 4001452:	48 89 c7             	mov    %rax,%rdi
 4001455:	e8 46 09 00 00       	call   4001da0 <open>
 400145a:	89 45 c0             	mov    %eax,-0x40(%rbp)
 400145d:	83 7d c0 ff          	cmpl   $0xffffffff,-0x40(%rbp)
 4001461:	75 2d                	jne    4001490 <main+0x279>
 4001463:	bf b3 31 00 04       	mov    $0x40031b3,%edi
 4001468:	e8 ee fb ff ff       	call   400105b <print>
 400146d:	48 8d 85 a0 da ff ff 	lea    -0x2560(%rbp),%rax
 4001474:	48 89 c7             	mov    %rax,%rdi
 4001477:	e8 df fb ff ff       	call   400105b <print>
 400147c:	bf ca 31 00 04       	mov    $0x40031ca,%edi
 4001481:	e8 d5 fb ff ff       	call   400105b <print>
 4001486:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
 400148b:	e9 b4 06 00 00       	jmp    4001b44 <main+0x92d>
 4001490:	48 8d 95 90 d9 ff ff 	lea    -0x2670(%rbp),%rdx
 4001497:	8b 45 c0             	mov    -0x40(%rbp),%eax
 400149a:	48 89 d6             	mov    %rdx,%rsi
 400149d:	89 c7                	mov    %eax,%edi
 400149f:	e8 51 0a 00 00       	call   4001ef5 <execve>
 40014a4:	bf cd 31 00 04       	mov    $0x40031cd,%edi
 40014a9:	e8 ad fb ff ff       	call   400105b <print>
 40014ae:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
 40014b3:	e9 8c 06 00 00       	jmp    4001b44 <main+0x92d>
 40014b8:	90                   	nop
 40014b9:	0f b6 05 40 3b 00 00 	movzbl 0x3b40(%rip),%eax        # 4005000 <waiting>
 40014c0:	84 c0                	test   %al,%al
 40014c2:	75 f5                	jne    40014b9 <main+0x2a2>
 40014c4:	0f b6 05 36 2b 00 00 	movzbl 0x2b36(%rip),%eax        # 4004001 <return_relay>
 40014cb:	84 c0                	test   %al,%al
 40014cd:	0f 84 13 fe ff ff    	je     40012e6 <main+0xcf>
 40014d3:	8b 05 2b 3b 00 00    	mov    0x3b2b(%rip),%eax        # 4005004 <exit_code>
 40014d9:	48 8d 8d 20 ff ff ff 	lea    -0xe0(%rbp),%rcx
 40014e0:	ba 14 00 00 00       	mov    $0x14,%edx
 40014e5:	48 89 ce             	mov    %rcx,%rsi
 40014e8:	89 c7                	mov    %eax,%edi
 40014ea:	e8 d4 06 00 00       	call   4001bc3 <int_to_buffer>
 40014ef:	bf dc 31 00 04       	mov    $0x40031dc,%edi
 40014f4:	e8 62 fb ff ff       	call   400105b <print>
 40014f9:	48 8d 85 20 ff ff ff 	lea    -0xe0(%rbp),%rax
 4001500:	48 89 c7             	mov    %rax,%rdi
 4001503:	e8 53 fb ff ff       	call   400105b <print>
 4001508:	bf 85 31 00 04       	mov    $0x4003185,%edi
 400150d:	e8 49 fb ff ff       	call   400105b <print>
 4001512:	e9 cf fd ff ff       	jmp    40012e6 <main+0xcf>
 4001517:	ba 35 00 00 00       	mov    $0x35,%edx
 400151c:	be f8 31 00 04       	mov    $0x40031f8,%esi
 4001521:	bf 01 00 00 00       	mov    $0x1,%edi
 4001526:	e8 38 06 00 00       	call   4001b63 <write>
 400152b:	e9 b6 fd ff ff       	jmp    40012e6 <main+0xcf>
 4001530:	48 8b 85 68 ff ff ff 	mov    -0x98(%rbp),%rax
 4001537:	8b 95 60 ff ff ff    	mov    -0xa0(%rbp),%edx
 400153d:	48 8d 8d a0 d9 ff ff 	lea    -0x2660(%rbp),%rcx
 4001544:	48 63 d2             	movslq %edx,%rdx
 4001547:	48 01 ca             	add    %rcx,%rdx
 400154a:	48 89 c1             	mov    %rax,%rcx
 400154d:	be 04 00 00 00       	mov    $0x4,%esi
 4001552:	bf 2e 32 00 04       	mov    $0x400322e,%edi
 4001557:	e8 27 0a 00 00       	call   4001f83 <CompareStrings>
 400155c:	84 c0                	test   %al,%al
 400155e:	0f 84 88 00 00 00    	je     40015ec <main+0x3d5>
 4001564:	48 8d 85 00 ff ff ff 	lea    -0x100(%rbp),%rax
 400156b:	48 8d b5 a0 d9 ff ff 	lea    -0x2660(%rbp),%rsi
 4001572:	b9 01 00 00 00       	mov    $0x1,%ecx
 4001577:	ba 00 01 00 00       	mov    $0x100,%edx
 400157c:	48 89 c7             	mov    %rax,%rdi
 400157f:	e8 6e 0a 00 00       	call   4001ff2 <GetBlock>
 4001584:	0f b6 85 10 ff ff ff 	movzbl -0xf0(%rbp),%eax
 400158b:	84 c0                	test   %al,%al
 400158d:	74 4e                	je     40015dd <main+0x3c6>
 400158f:	8b 85 00 ff ff ff    	mov    -0x100(%rbp),%eax
 4001595:	83 f8 ff             	cmp    $0xffffffff,%eax
 4001598:	74 43                	je     40015dd <main+0x3c6>
 400159a:	48 8b 85 08 ff ff ff 	mov    -0xf8(%rbp),%rax
 40015a1:	8b 95 00 ff ff ff    	mov    -0x100(%rbp),%edx
 40015a7:	48 8d 8d a0 d9 ff ff 	lea    -0x2660(%rbp),%rcx
 40015ae:	48 63 d2             	movslq %edx,%rdx
 40015b1:	48 01 d1             	add    %rdx,%rcx
 40015b4:	48 89 c2             	mov    %rax,%rdx
 40015b7:	48 89 ce             	mov    %rcx,%rsi
 40015ba:	bf 01 00 00 00       	mov    $0x1,%edi
 40015bf:	e8 9f 05 00 00       	call   4001b63 <write>
 40015c4:	ba 01 00 00 00       	mov    $0x1,%edx
 40015c9:	be 85 31 00 04       	mov    $0x4003185,%esi
 40015ce:	bf 01 00 00 00       	mov    $0x1,%edi
 40015d3:	e8 8b 05 00 00       	call   4001b63 <write>
 40015d8:	e9 62 05 00 00       	jmp    4001b3f <main+0x928>
 40015dd:	bf 38 32 00 04       	mov    $0x4003238,%edi
 40015e2:	e8 74 fa ff ff       	call   400105b <print>
 40015e7:	e9 fa fc ff ff       	jmp    40012e6 <main+0xcf>
 40015ec:	48 8b 85 68 ff ff ff 	mov    -0x98(%rbp),%rax
 40015f3:	8b 95 60 ff ff ff    	mov    -0xa0(%rbp),%edx
 40015f9:	48 8d 8d a0 d9 ff ff 	lea    -0x2660(%rbp),%rcx
 4001600:	48 63 d2             	movslq %edx,%rdx
 4001603:	48 01 ca             	add    %rcx,%rdx
 4001606:	48 89 c1             	mov    %rax,%rcx
 4001609:	be 04 00 00 00       	mov    $0x4,%esi
 400160e:	bf 67 32 00 04       	mov    $0x4003267,%edi
 4001613:	e8 6b 09 00 00       	call   4001f83 <CompareStrings>
 4001618:	84 c0                	test   %al,%al
 400161a:	74 0a                	je     4001626 <main+0x40f>
 400161c:	e8 7b fb ff ff       	call   400119c <help>
 4001621:	e9 c0 fc ff ff       	jmp    40012e6 <main+0xcf>
 4001626:	48 8b 85 68 ff ff ff 	mov    -0x98(%rbp),%rax
 400162d:	8b 95 60 ff ff ff    	mov    -0xa0(%rbp),%edx
 4001633:	48 8d 8d a0 d9 ff ff 	lea    -0x2660(%rbp),%rcx
 400163a:	48 63 d2             	movslq %edx,%rdx
 400163d:	48 01 ca             	add    %rcx,%rdx
 4001640:	48 89 c1             	mov    %rax,%rcx
 4001643:	be 03 00 00 00       	mov    $0x3,%esi
 4001648:	bf 6c 32 00 04       	mov    $0x400326c,%edi
 400164d:	e8 31 09 00 00       	call   4001f83 <CompareStrings>
 4001652:	84 c0                	test   %al,%al
 4001654:	0f 84 29 02 00 00    	je     4001883 <main+0x66c>
 400165a:	48 8d 85 e0 fe ff ff 	lea    -0x120(%rbp),%rax
 4001661:	48 8d b5 a0 d9 ff ff 	lea    -0x2660(%rbp),%rsi
 4001668:	b9 01 00 00 00       	mov    $0x1,%ecx
 400166d:	ba 00 01 00 00       	mov    $0x100,%edx
 4001672:	48 89 c7             	mov    %rax,%rdi
 4001675:	e8 78 09 00 00       	call   4001ff2 <GetBlock>
 400167a:	48 8d 85 c0 fe ff ff 	lea    -0x140(%rbp),%rax
 4001681:	48 8d b5 a0 d9 ff ff 	lea    -0x2660(%rbp),%rsi
 4001688:	b9 02 00 00 00       	mov    $0x2,%ecx
 400168d:	ba 00 01 00 00       	mov    $0x100,%edx
 4001692:	48 89 c7             	mov    %rax,%rdi
 4001695:	e8 58 09 00 00       	call   4001ff2 <GetBlock>
 400169a:	c6 45 ea 00          	movb   $0x0,-0x16(%rbp)
 400169e:	8b 85 e0 fe ff ff    	mov    -0x120(%rbp),%eax
 40016a4:	83 f8 ff             	cmp    $0xffffffff,%eax
 40016a7:	0f 84 9e 01 00 00    	je     400184b <main+0x634>
 40016ad:	8b 85 c0 fe ff ff    	mov    -0x140(%rbp),%eax
 40016b3:	83 f8 ff             	cmp    $0xffffffff,%eax
 40016b6:	0f 84 8f 01 00 00    	je     400184b <main+0x634>
 40016bc:	48 8b 85 c8 fe ff ff 	mov    -0x138(%rbp),%rax
 40016c3:	8b 95 c0 fe ff ff    	mov    -0x140(%rbp),%edx
 40016c9:	48 8d 8d a0 d9 ff ff 	lea    -0x2660(%rbp),%rcx
 40016d0:	48 63 d2             	movslq %edx,%rdx
 40016d3:	48 01 ca             	add    %rcx,%rdx
 40016d6:	48 89 c1             	mov    %rax,%rcx
 40016d9:	be 04 00 00 00       	mov    $0x4,%esi
 40016de:	bf 70 32 00 04       	mov    $0x4003270,%edi
 40016e3:	e8 9b 08 00 00       	call   4001f83 <CompareStrings>
 40016e8:	84 c0                	test   %al,%al
 40016ea:	75 30                	jne    400171c <main+0x505>
 40016ec:	48 8b 85 c8 fe ff ff 	mov    -0x138(%rbp),%rax
 40016f3:	8b 95 c0 fe ff ff    	mov    -0x140(%rbp),%edx
 40016f9:	48 8d 8d a0 d9 ff ff 	lea    -0x2660(%rbp),%rcx
 4001700:	48 63 d2             	movslq %edx,%rdx
 4001703:	48 01 ca             	add    %rcx,%rdx
 4001706:	48 89 c1             	mov    %rax,%rcx
 4001709:	be 01 00 00 00       	mov    $0x1,%esi
 400170e:	bf 75 32 00 04       	mov    $0x4003275,%edi
 4001713:	e8 6b 08 00 00       	call   4001f83 <CompareStrings>
 4001718:	84 c0                	test   %al,%al
 400171a:	74 09                	je     4001725 <main+0x50e>
 400171c:	c6 45 ea 01          	movb   $0x1,-0x16(%rbp)
 4001720:	e9 a4 00 00 00       	jmp    40017c9 <main+0x5b2>
 4001725:	48 8b 85 c8 fe ff ff 	mov    -0x138(%rbp),%rax
 400172c:	8b 95 c0 fe ff ff    	mov    -0x140(%rbp),%edx
 4001732:	48 8d 8d a0 d9 ff ff 	lea    -0x2660(%rbp),%rcx
 4001739:	48 63 d2             	movslq %edx,%rdx
 400173c:	48 01 ca             	add    %rcx,%rdx
 400173f:	48 89 c1             	mov    %rax,%rcx
 4001742:	be 05 00 00 00       	mov    $0x5,%esi
 4001747:	bf 77 32 00 04       	mov    $0x4003277,%edi
 400174c:	e8 32 08 00 00       	call   4001f83 <CompareStrings>
 4001751:	84 c0                	test   %al,%al
 4001753:	75 30                	jne    4001785 <main+0x56e>
 4001755:	48 8b 85 c8 fe ff ff 	mov    -0x138(%rbp),%rax
 400175c:	8b 95 c0 fe ff ff    	mov    -0x140(%rbp),%edx
 4001762:	48 8d 8d a0 d9 ff ff 	lea    -0x2660(%rbp),%rcx
 4001769:	48 63 d2             	movslq %edx,%rdx
 400176c:	48 01 ca             	add    %rcx,%rdx
 400176f:	48 89 c1             	mov    %rax,%rcx
 4001772:	be 01 00 00 00       	mov    $0x1,%esi
 4001777:	bf 7d 32 00 04       	mov    $0x400327d,%edi
 400177c:	e8 02 08 00 00       	call   4001f83 <CompareStrings>
 4001781:	84 c0                	test   %al,%al
 4001783:	74 06                	je     400178b <main+0x574>
 4001785:	c6 45 ea 00          	movb   $0x0,-0x16(%rbp)
 4001789:	eb 3e                	jmp    40017c9 <main+0x5b2>
 400178b:	bf 7f 32 00 04       	mov    $0x400327f,%edi
 4001790:	e8 c6 f8 ff ff       	call   400105b <print>
 4001795:	48 8b 85 c8 fe ff ff 	mov    -0x138(%rbp),%rax
 400179c:	8b 95 c0 fe ff ff    	mov    -0x140(%rbp),%edx
 40017a2:	48 8d 8d a0 d9 ff ff 	lea    -0x2660(%rbp),%rcx
 40017a9:	48 63 d2             	movslq %edx,%rdx
 40017ac:	48 01 d1             	add    %rdx,%rcx
 40017af:	48 89 c2             	mov    %rax,%rdx
 40017b2:	48 89 ce             	mov    %rcx,%rsi
 40017b5:	bf 01 00 00 00       	mov    $0x1,%edi
 40017ba:	e8 a4 03 00 00       	call   4001b63 <write>
 40017bf:	bf 98 32 00 04       	mov    $0x4003298,%edi
 40017c4:	e8 92 f8 ff ff       	call   400105b <print>
 40017c9:	48 8b 85 e8 fe ff ff 	mov    -0x118(%rbp),%rax
 40017d0:	8b 95 e0 fe ff ff    	mov    -0x120(%rbp),%edx
 40017d6:	48 8d 8d a0 d9 ff ff 	lea    -0x2660(%rbp),%rcx
 40017dd:	48 63 d2             	movslq %edx,%rdx
 40017e0:	48 01 ca             	add    %rcx,%rdx
 40017e3:	48 89 c1             	mov    %rax,%rcx
 40017e6:	be 04 00 00 00       	mov    $0x4,%esi
 40017eb:	bf 2e 32 00 04       	mov    $0x400322e,%edi
 40017f0:	e8 8e 07 00 00       	call   4001f83 <CompareStrings>
 40017f5:	84 c0                	test   %al,%al
 40017f7:	74 0f                	je     4001808 <main+0x5f1>
 40017f9:	0f b6 45 ea          	movzbl -0x16(%rbp),%eax
 40017fd:	88 05 fd 27 00 00    	mov    %al,0x27fd(%rip)        # 4004000 <echo_relay>
 4001803:	e9 36 03 00 00       	jmp    4001b3e <main+0x927>
 4001808:	48 8b 85 e8 fe ff ff 	mov    -0x118(%rbp),%rax
 400180f:	8b 95 e0 fe ff ff    	mov    -0x120(%rbp),%edx
 4001815:	48 8d 8d a0 d9 ff ff 	lea    -0x2660(%rbp),%rcx
 400181c:	48 63 d2             	movslq %edx,%rdx
 400181f:	48 01 ca             	add    %rcx,%rdx
 4001822:	48 89 c1             	mov    %rax,%rcx
 4001825:	be 05 00 00 00       	mov    $0x5,%esi
 400182a:	bf ba 32 00 04       	mov    $0x40032ba,%edi
 400182f:	e8 4f 07 00 00       	call   4001f83 <CompareStrings>
 4001834:	84 c0                	test   %al,%al
 4001836:	0f 84 02 03 00 00    	je     4001b3e <main+0x927>
 400183c:	0f b6 45 ea          	movzbl -0x16(%rbp),%eax
 4001840:	88 05 bb 27 00 00    	mov    %al,0x27bb(%rip)        # 4004001 <return_relay>
 4001846:	e9 f3 02 00 00       	jmp    4001b3e <main+0x927>
 400184b:	8b 85 e0 fe ff ff    	mov    -0x120(%rbp),%eax
 4001851:	83 f8 ff             	cmp    $0xffffffff,%eax
 4001854:	75 0f                	jne    4001865 <main+0x64e>
 4001856:	bf c0 32 00 04       	mov    $0x40032c0,%edi
 400185b:	e8 fb f7 ff ff       	call   400105b <print>
 4001860:	e9 81 fa ff ff       	jmp    40012e6 <main+0xcf>
 4001865:	8b 85 c0 fe ff ff    	mov    -0x140(%rbp),%eax
 400186b:	83 f8 ff             	cmp    $0xffffffff,%eax
 400186e:	0f 85 72 fa ff ff    	jne    40012e6 <main+0xcf>
 4001874:	bf f8 32 00 04       	mov    $0x40032f8,%edi
 4001879:	e8 dd f7 ff ff       	call   400105b <print>
 400187e:	e9 63 fa ff ff       	jmp    40012e6 <main+0xcf>
 4001883:	48 8b 85 68 ff ff ff 	mov    -0x98(%rbp),%rax
 400188a:	8b 95 60 ff ff ff    	mov    -0xa0(%rbp),%edx
 4001890:	48 8d 8d a0 d9 ff ff 	lea    -0x2660(%rbp),%rcx
 4001897:	48 63 d2             	movslq %edx,%rdx
 400189a:	48 01 ca             	add    %rcx,%rdx
 400189d:	48 89 c1             	mov    %rax,%rcx
 40018a0:	be 03 00 00 00       	mov    $0x3,%esi
 40018a5:	bf 49 33 00 04       	mov    $0x4003349,%edi
 40018aa:	e8 d4 06 00 00       	call   4001f83 <CompareStrings>
 40018af:	84 c0                	test   %al,%al
 40018b1:	74 78                	je     400192b <main+0x714>
 40018b3:	48 8d 85 a0 da ff ff 	lea    -0x2560(%rbp),%rax
 40018ba:	48 89 c7             	mov    %rax,%rdi
 40018bd:	e8 b2 05 00 00       	call   4001e74 <get_sysinfo>
 40018c2:	bf 4d 33 00 04       	mov    $0x400334d,%edi
 40018c7:	e8 8f f7 ff ff       	call   400105b <print>
 40018cc:	48 8b 85 a0 da ff ff 	mov    -0x2560(%rbp),%rax
 40018d3:	48 89 c7             	mov    %rax,%rdi
 40018d6:	e8 b4 f7 ff ff       	call   400108f <print_bytes>
 40018db:	bf 5c 33 00 04       	mov    $0x400335c,%edi
 40018e0:	e8 76 f7 ff ff       	call   400105b <print>
 40018e5:	48 8b 85 a8 da ff ff 	mov    -0x2558(%rbp),%rax
 40018ec:	48 89 c7             	mov    %rax,%rdi
 40018ef:	e8 9b f7 ff ff       	call   400108f <print_bytes>
 40018f4:	bf 6f 33 00 04       	mov    $0x400336f,%edi
 40018f9:	e8 5d f7 ff ff       	call   400105b <print>
 40018fe:	48 8b 85 b0 da ff ff 	mov    -0x2550(%rbp),%rax
 4001905:	48 89 c7             	mov    %rax,%rdi
 4001908:	e8 82 f7 ff ff       	call   400108f <print_bytes>
 400190d:	bf 7d 33 00 04       	mov    $0x400337d,%edi
 4001912:	e8 44 f7 ff ff       	call   400105b <print>
 4001917:	48 8b 85 b8 da ff ff 	mov    -0x2548(%rbp),%rax
 400191e:	48 89 c7             	mov    %rax,%rdi
 4001921:	e8 69 f7 ff ff       	call   400108f <print_bytes>
 4001926:	e9 bb f9 ff ff       	jmp    40012e6 <main+0xcf>
 400192b:	48 8b 85 68 ff ff ff 	mov    -0x98(%rbp),%rax
 4001932:	8b 95 60 ff ff ff    	mov    -0xa0(%rbp),%edx
 4001938:	48 8d 8d a0 d9 ff ff 	lea    -0x2660(%rbp),%rcx
 400193f:	48 63 d2             	movslq %edx,%rdx
 4001942:	48 01 ca             	add    %rcx,%rdx
 4001945:	48 89 c1             	mov    %rax,%rcx
 4001948:	be 04 00 00 00       	mov    $0x4,%esi
 400194d:	bf 8e 33 00 04       	mov    $0x400338e,%edi
 4001952:	e8 2c 06 00 00       	call   4001f83 <CompareStrings>
 4001957:	84 c0                	test   %al,%al
 4001959:	74 2d                	je     4001988 <main+0x771>
 400195b:	80 7d eb 00          	cmpb   $0x0,-0x15(%rbp)
 400195f:	74 14                	je     4001975 <main+0x75e>
 4001961:	bf 98 33 00 04       	mov    $0x4003398,%edi
 4001966:	e8 f0 f6 ff ff       	call   400105b <print>
 400196b:	b8 00 00 00 00       	mov    $0x0,%eax
 4001970:	e9 cf 01 00 00       	jmp    4001b44 <main+0x92d>
 4001975:	c6 45 eb 01          	movb   $0x1,-0x15(%rbp)
 4001979:	bf e8 33 00 04       	mov    $0x40033e8,%edi
 400197e:	e8 d8 f6 ff ff       	call   400105b <print>
 4001983:	e9 5e f9 ff ff       	jmp    40012e6 <main+0xcf>
 4001988:	48 8b 85 68 ff ff ff 	mov    -0x98(%rbp),%rax
 400198f:	8b 95 60 ff ff ff    	mov    -0xa0(%rbp),%edx
 4001995:	48 8d 8d a0 d9 ff ff 	lea    -0x2660(%rbp),%rcx
 400199c:	48 63 d2             	movslq %edx,%rdx
 400199f:	48 01 ca             	add    %rcx,%rdx
 40019a2:	48 89 c1             	mov    %rax,%rcx
 40019a5:	be 03 00 00 00       	mov    $0x3,%esi
 40019aa:	bf 5c 34 00 04       	mov    $0x400345c,%edi
 40019af:	e8 cf 05 00 00       	call   4001f83 <CompareStrings>
 40019b4:	84 c0                	test   %al,%al
 40019b6:	74 0f                	je     40019c7 <main+0x7b0>
 40019b8:	bf 60 34 00 04       	mov    $0x4003460,%edi
 40019bd:	e8 99 f6 ff ff       	call   400105b <print>
 40019c2:	e9 1f f9 ff ff       	jmp    40012e6 <main+0xcf>
 40019c7:	48 8b 85 68 ff ff ff 	mov    -0x98(%rbp),%rax
 40019ce:	8b 95 60 ff ff ff    	mov    -0xa0(%rbp),%edx
 40019d4:	48 8d 8d a0 d9 ff ff 	lea    -0x2660(%rbp),%rcx
 40019db:	48 63 d2             	movslq %edx,%rdx
 40019de:	48 01 ca             	add    %rcx,%rdx
 40019e1:	48 89 c1             	mov    %rax,%rcx
 40019e4:	be 02 00 00 00       	mov    $0x2,%esi
 40019e9:	bf 62 34 00 04       	mov    $0x4003462,%edi
 40019ee:	e8 90 05 00 00       	call   4001f83 <CompareStrings>
 40019f3:	84 c0                	test   %al,%al
 40019f5:	0f 84 ec 00 00 00    	je     4001ae7 <main+0x8d0>
 40019fb:	48 89 e0             	mov    %rsp,%rax
 40019fe:	48 89 c3             	mov    %rax,%rbx
 4001a01:	48 8d 85 a0 fe ff ff 	lea    -0x160(%rbp),%rax
 4001a08:	48 8d b5 a0 d9 ff ff 	lea    -0x2660(%rbp),%rsi
 4001a0f:	b9 01 00 00 00       	mov    $0x1,%ecx
 4001a14:	ba 00 01 00 00       	mov    $0x100,%edx
 4001a19:	48 89 c7             	mov    %rax,%rdi
 4001a1c:	e8 d1 05 00 00       	call   4001ff2 <GetBlock>
 4001a21:	48 8b 85 a8 fe ff ff 	mov    -0x158(%rbp),%rax
 4001a28:	48 89 c2             	mov    %rax,%rdx
 4001a2b:	48 83 ea 01          	sub    $0x1,%rdx
 4001a2f:	48 89 55 d0          	mov    %rdx,-0x30(%rbp)
 4001a33:	ba 10 00 00 00       	mov    $0x10,%edx
 4001a38:	48 83 ea 01          	sub    $0x1,%rdx
 4001a3c:	48 01 d0             	add    %rdx,%rax
 4001a3f:	be 10 00 00 00       	mov    $0x10,%esi
 4001a44:	ba 00 00 00 00       	mov    $0x0,%edx
 4001a49:	48 f7 f6             	div    %rsi
 4001a4c:	48 6b c0 10          	imul   $0x10,%rax,%rax
 4001a50:	48 29 c4             	sub    %rax,%rsp
 4001a53:	48 89 e0             	mov    %rsp,%rax
 4001a56:	48 89 45 c8          	mov    %rax,-0x38(%rbp)
 4001a5a:	48 8b 95 a8 fe ff ff 	mov    -0x158(%rbp),%rdx
 4001a61:	8b 85 a0 fe ff ff    	mov    -0x160(%rbp),%eax
 4001a67:	48 8d 8d a0 d9 ff ff 	lea    -0x2660(%rbp),%rcx
 4001a6e:	48 98                	cltq
 4001a70:	48 01 c1             	add    %rax,%rcx
 4001a73:	48 8b 45 c8          	mov    -0x38(%rbp),%rax
 4001a77:	48 89 ce             	mov    %rcx,%rsi
 4001a7a:	48 89 c7             	mov    %rax,%rdi
 4001a7d:	e8 19 08 00 00       	call   400229b <memcpy>
 4001a82:	48 8b 45 c8          	mov    -0x38(%rbp),%rax
 4001a86:	48 89 c7             	mov    %rax,%rdi
 4001a89:	e8 12 03 00 00       	call   4001da0 <open>
 4001a8e:	89 45 c4             	mov    %eax,-0x3c(%rbp)
 4001a91:	83 7d c4 ff          	cmpl   $0xffffffff,-0x3c(%rbp)
 4001a95:	74 28                	je     4001abf <main+0x8a8>
 4001a97:	8b 55 c4             	mov    -0x3c(%rbp),%edx
 4001a9a:	48 8d 85 a0 da ff ff 	lea    -0x2560(%rbp),%rax
 4001aa1:	be 40 00 00 00       	mov    $0x40,%esi
 4001aa6:	48 89 c7             	mov    %rax,%rdi
 4001aa9:	e8 e5 00 00 00       	call   4001b93 <getdents>
 4001aae:	48 8d 85 a0 da ff ff 	lea    -0x2560(%rbp),%rax
 4001ab5:	48 89 c7             	mov    %rax,%rdi
 4001ab8:	e8 9e f5 ff ff       	call   400105b <print>
 4001abd:	eb 20                	jmp    4001adf <main+0x8c8>
 4001abf:	bf 65 34 00 04       	mov    $0x4003465,%edi
 4001ac4:	e8 92 f5 ff ff       	call   400105b <print>
 4001ac9:	48 8b 45 c8          	mov    -0x38(%rbp),%rax
 4001acd:	48 89 c7             	mov    %rax,%rdi
 4001ad0:	e8 86 f5 ff ff       	call   400105b <print>
 4001ad5:	bf 85 31 00 04       	mov    $0x4003185,%edi
 4001ada:	e8 7c f5 ff ff       	call   400105b <print>
 4001adf:	48 89 dc             	mov    %rbx,%rsp
 4001ae2:	e9 ff f7 ff ff       	jmp    40012e6 <main+0xcf>
 4001ae7:	ba 1e 00 00 00       	mov    $0x1e,%edx
 4001aec:	be 80 34 00 04       	mov    $0x4003480,%esi
 4001af1:	bf 01 00 00 00       	mov    $0x1,%edi
 4001af6:	e8 68 00 00 00       	call   4001b63 <write>
 4001afb:	48 8b 85 68 ff ff ff 	mov    -0x98(%rbp),%rax
 4001b02:	8b 95 60 ff ff ff    	mov    -0xa0(%rbp),%edx
 4001b08:	48 8d 8d a0 d9 ff ff 	lea    -0x2660(%rbp),%rcx
 4001b0f:	48 63 d2             	movslq %edx,%rdx
 4001b12:	48 01 d1             	add    %rdx,%rcx
 4001b15:	48 89 c2             	mov    %rax,%rdx
 4001b18:	48 89 ce             	mov    %rcx,%rsi
 4001b1b:	bf 01 00 00 00       	mov    $0x1,%edi
 4001b20:	e8 3e 00 00 00       	call   4001b63 <write>
 4001b25:	ba 33 00 00 00       	mov    $0x33,%edx
 4001b2a:	be a0 34 00 04       	mov    $0x40034a0,%esi
 4001b2f:	bf 01 00 00 00       	mov    $0x1,%edi
 4001b34:	e8 2a 00 00 00       	call   4001b63 <write>
 4001b39:	e9 a8 f7 ff ff       	jmp    40012e6 <main+0xcf>
 4001b3e:	90                   	nop
 4001b3f:	e9 a2 f7 ff ff       	jmp    40012e6 <main+0xcf>
 4001b44:	48 8b 5d f8          	mov    -0x8(%rbp),%rbx
 4001b48:	c9                   	leave
 4001b49:	c3                   	ret

0000000004001b4a <abs>:
 4001b4a:	55                   	push   %rbp
 4001b4b:	48 89 e5             	mov    %rsp,%rbp
 4001b4e:	89 7d fc             	mov    %edi,-0x4(%rbp)
 4001b51:	83 7d fc 00          	cmpl   $0x0,-0x4(%rbp)
 4001b55:	79 07                	jns    4001b5e <abs+0x14>
 4001b57:	8b 45 fc             	mov    -0x4(%rbp),%eax
 4001b5a:	f7 d8                	neg    %eax
 4001b5c:	eb 03                	jmp    4001b61 <abs+0x17>
 4001b5e:	8b 45 fc             	mov    -0x4(%rbp),%eax
 4001b61:	5d                   	pop    %rbp
 4001b62:	c3                   	ret

0000000004001b63 <write>:
 4001b63:	55                   	push   %rbp
 4001b64:	48 89 e5             	mov    %rsp,%rbp
 4001b67:	48 83 ec 20          	sub    $0x20,%rsp
 4001b6b:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
 4001b6f:	48 89 75 f0          	mov    %rsi,-0x10(%rbp)
 4001b73:	48 89 55 e8          	mov    %rdx,-0x18(%rbp)
 4001b77:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
 4001b7b:	48 8b 4d f8          	mov    -0x8(%rbp),%rcx
 4001b7f:	48 8b 55 e8          	mov    -0x18(%rbp),%rdx
 4001b83:	48 89 c6             	mov    %rax,%rsi
 4001b86:	bf 02 00 00 00       	mov    $0x2,%edi
 4001b8b:	e8 0e 03 00 00       	call   4001e9e <syscall_send>
 4001b90:	90                   	nop
 4001b91:	c9                   	leave
 4001b92:	c3                   	ret

0000000004001b93 <getdents>:
 4001b93:	55                   	push   %rbp
 4001b94:	48 89 e5             	mov    %rsp,%rbp
 4001b97:	48 83 ec 20          	sub    $0x20,%rsp
 4001b9b:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
 4001b9f:	48 89 75 f0          	mov    %rsi,-0x10(%rbp)
 4001ba3:	89 55 ec             	mov    %edx,-0x14(%rbp)
 4001ba6:	8b 45 ec             	mov    -0x14(%rbp),%eax
 4001ba9:	48 63 c8             	movslq %eax,%rcx
 4001bac:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
 4001bb0:	48 8b 55 f0          	mov    -0x10(%rbp),%rdx
 4001bb4:	48 89 c6             	mov    %rax,%rsi
 4001bb7:	bf 0c 00 00 00       	mov    $0xc,%edi
 4001bbc:	e8 dd 02 00 00       	call   4001e9e <syscall_send>
 4001bc1:	c9                   	leave
 4001bc2:	c3                   	ret

0000000004001bc3 <int_to_buffer>:
 4001bc3:	55                   	push   %rbp
 4001bc4:	48 89 e5             	mov    %rsp,%rbp
 4001bc7:	48 83 ec 38          	sub    $0x38,%rsp
 4001bcb:	89 7d dc             	mov    %edi,-0x24(%rbp)
 4001bce:	48 89 75 d0          	mov    %rsi,-0x30(%rbp)
 4001bd2:	48 89 55 c8          	mov    %rdx,-0x38(%rbp)
 4001bd6:	83 7d dc 00          	cmpl   $0x0,-0x24(%rbp)
 4001bda:	0f 9f c0             	setg   %al
 4001bdd:	88 45 e7             	mov    %al,-0x19(%rbp)
 4001be0:	8b 45 dc             	mov    -0x24(%rbp),%eax
 4001be3:	89 c7                	mov    %eax,%edi
 4001be5:	e8 60 ff ff ff       	call   4001b4a <abs>
 4001bea:	89 45 dc             	mov    %eax,-0x24(%rbp)
 4001bed:	8b 45 dc             	mov    -0x24(%rbp),%eax
 4001bf0:	89 45 fc             	mov    %eax,-0x4(%rbp)
 4001bf3:	48 c7 45 f0 00 00 00 	movq   $0x0,-0x10(%rbp)
 4001bfa:	00 
 4001bfb:	eb 23                	jmp    4001c20 <int_to_buffer+0x5d>
 4001bfd:	48 83 45 f0 01       	addq   $0x1,-0x10(%rbp)
 4001c02:	8b 45 fc             	mov    -0x4(%rbp),%eax
 4001c05:	48 63 d0             	movslq %eax,%rdx
 4001c08:	48 69 d2 67 66 66 66 	imul   $0x66666667,%rdx,%rdx
 4001c0f:	48 c1 ea 20          	shr    $0x20,%rdx
 4001c13:	89 d1                	mov    %edx,%ecx
 4001c15:	c1 f9 02             	sar    $0x2,%ecx
 4001c18:	99                   	cltd
 4001c19:	89 c8                	mov    %ecx,%eax
 4001c1b:	29 d0                	sub    %edx,%eax
 4001c1d:	89 45 fc             	mov    %eax,-0x4(%rbp)
 4001c20:	83 7d fc 00          	cmpl   $0x0,-0x4(%rbp)
 4001c24:	7f d7                	jg     4001bfd <int_to_buffer+0x3a>
 4001c26:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
 4001c2a:	48 83 c0 01          	add    $0x1,%rax
 4001c2e:	48 39 45 c8          	cmp    %rax,-0x38(%rbp)
 4001c32:	0f 82 65 01 00 00    	jb     4001d9d <int_to_buffer+0x1da>
 4001c38:	83 7d dc 00          	cmpl   $0x0,-0x24(%rbp)
 4001c3c:	75 17                	jne    4001c55 <int_to_buffer+0x92>
 4001c3e:	48 8b 45 d0          	mov    -0x30(%rbp),%rax
 4001c42:	c6 00 30             	movb   $0x30,(%rax)
 4001c45:	48 8b 45 d0          	mov    -0x30(%rbp),%rax
 4001c49:	48 83 c0 01          	add    $0x1,%rax
 4001c4d:	c6 00 00             	movb   $0x0,(%rax)
 4001c50:	e9 49 01 00 00       	jmp    4001d9e <int_to_buffer+0x1db>
 4001c55:	80 7d e7 00          	cmpb   $0x0,-0x19(%rbp)
 4001c59:	0f 84 87 00 00 00    	je     4001ce6 <int_to_buffer+0x123>
 4001c5f:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
 4001c63:	83 e8 01             	sub    $0x1,%eax
 4001c66:	89 45 ec             	mov    %eax,-0x14(%rbp)
 4001c69:	eb 62                	jmp    4001ccd <int_to_buffer+0x10a>
 4001c6b:	8b 55 dc             	mov    -0x24(%rbp),%edx
 4001c6e:	48 63 c2             	movslq %edx,%rax
 4001c71:	48 69 c0 67 66 66 66 	imul   $0x66666667,%rax,%rax
 4001c78:	48 c1 e8 20          	shr    $0x20,%rax
 4001c7c:	89 c1                	mov    %eax,%ecx
 4001c7e:	c1 f9 02             	sar    $0x2,%ecx
 4001c81:	89 d0                	mov    %edx,%eax
 4001c83:	c1 f8 1f             	sar    $0x1f,%eax
 4001c86:	29 c1                	sub    %eax,%ecx
 4001c88:	89 c8                	mov    %ecx,%eax
 4001c8a:	c1 e0 02             	shl    $0x2,%eax
 4001c8d:	01 c8                	add    %ecx,%eax
 4001c8f:	01 c0                	add    %eax,%eax
 4001c91:	89 d1                	mov    %edx,%ecx
 4001c93:	29 c1                	sub    %eax,%ecx
 4001c95:	89 c8                	mov    %ecx,%eax
 4001c97:	8d 48 30             	lea    0x30(%rax),%ecx
 4001c9a:	8b 45 ec             	mov    -0x14(%rbp),%eax
 4001c9d:	48 63 d0             	movslq %eax,%rdx
 4001ca0:	48 8b 45 d0          	mov    -0x30(%rbp),%rax
 4001ca4:	48 01 d0             	add    %rdx,%rax
 4001ca7:	89 ca                	mov    %ecx,%edx
 4001ca9:	88 10                	mov    %dl,(%rax)
 4001cab:	8b 45 dc             	mov    -0x24(%rbp),%eax
 4001cae:	48 63 d0             	movslq %eax,%rdx
 4001cb1:	48 69 d2 67 66 66 66 	imul   $0x66666667,%rdx,%rdx
 4001cb8:	48 c1 ea 20          	shr    $0x20,%rdx
 4001cbc:	89 d1                	mov    %edx,%ecx
 4001cbe:	c1 f9 02             	sar    $0x2,%ecx
 4001cc1:	99                   	cltd
 4001cc2:	89 c8                	mov    %ecx,%eax
 4001cc4:	29 d0                	sub    %edx,%eax
 4001cc6:	89 45 dc             	mov    %eax,-0x24(%rbp)
 4001cc9:	83 6d ec 01          	subl   $0x1,-0x14(%rbp)
 4001ccd:	83 7d ec 00          	cmpl   $0x0,-0x14(%rbp)
 4001cd1:	79 98                	jns    4001c6b <int_to_buffer+0xa8>
 4001cd3:	48 8b 55 d0          	mov    -0x30(%rbp),%rdx
 4001cd7:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
 4001cdb:	48 01 d0             	add    %rdx,%rax
 4001cde:	c6 00 00             	movb   $0x0,(%rax)
 4001ce1:	e9 b8 00 00 00       	jmp    4001d9e <int_to_buffer+0x1db>
 4001ce6:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
 4001cea:	48 83 c0 02          	add    $0x2,%rax
 4001cee:	48 39 45 c8          	cmp    %rax,-0x38(%rbp)
 4001cf2:	73 17                	jae    4001d0b <int_to_buffer+0x148>
 4001cf4:	48 8b 45 d0          	mov    -0x30(%rbp),%rax
 4001cf8:	c6 00 3f             	movb   $0x3f,(%rax)
 4001cfb:	48 8b 45 d0          	mov    -0x30(%rbp),%rax
 4001cff:	48 83 c0 01          	add    $0x1,%rax
 4001d03:	c6 00 00             	movb   $0x0,(%rax)
 4001d06:	e9 93 00 00 00       	jmp    4001d9e <int_to_buffer+0x1db>
 4001d0b:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
 4001d0f:	83 e8 01             	sub    $0x1,%eax
 4001d12:	89 45 e8             	mov    %eax,-0x18(%rbp)
 4001d15:	eb 65                	jmp    4001d7c <int_to_buffer+0x1b9>
 4001d17:	8b 55 dc             	mov    -0x24(%rbp),%edx
 4001d1a:	48 63 c2             	movslq %edx,%rax
 4001d1d:	48 69 c0 67 66 66 66 	imul   $0x66666667,%rax,%rax
 4001d24:	48 c1 e8 20          	shr    $0x20,%rax
 4001d28:	89 c1                	mov    %eax,%ecx
 4001d2a:	c1 f9 02             	sar    $0x2,%ecx
 4001d2d:	89 d0                	mov    %edx,%eax
 4001d2f:	c1 f8 1f             	sar    $0x1f,%eax
 4001d32:	29 c1                	sub    %eax,%ecx
 4001d34:	89 c8                	mov    %ecx,%eax
 4001d36:	c1 e0 02             	shl    $0x2,%eax
 4001d39:	01 c8                	add    %ecx,%eax
 4001d3b:	01 c0                	add    %eax,%eax
 4001d3d:	89 d1                	mov    %edx,%ecx
 4001d3f:	29 c1                	sub    %eax,%ecx
 4001d41:	89 c8                	mov    %ecx,%eax
 4001d43:	8d 48 30             	lea    0x30(%rax),%ecx
 4001d46:	8b 45 e8             	mov    -0x18(%rbp),%eax
 4001d49:	48 98                	cltq
 4001d4b:	48 8d 50 01          	lea    0x1(%rax),%rdx
 4001d4f:	48 8b 45 d0          	mov    -0x30(%rbp),%rax
 4001d53:	48 01 d0             	add    %rdx,%rax
 4001d56:	89 ca                	mov    %ecx,%edx
 4001d58:	88 10                	mov    %dl,(%rax)
 4001d5a:	8b 45 dc             	mov    -0x24(%rbp),%eax
 4001d5d:	48 63 d0             	movslq %eax,%rdx
 4001d60:	48 69 d2 67 66 66 66 	imul   $0x66666667,%rdx,%rdx
 4001d67:	48 c1 ea 20          	shr    $0x20,%rdx
 4001d6b:	89 d1                	mov    %edx,%ecx
 4001d6d:	c1 f9 02             	sar    $0x2,%ecx
 4001d70:	99                   	cltd
 4001d71:	89 c8                	mov    %ecx,%eax
 4001d73:	29 d0                	sub    %edx,%eax
 4001d75:	89 45 dc             	mov    %eax,-0x24(%rbp)
 4001d78:	83 6d e8 01          	subl   $0x1,-0x18(%rbp)
 4001d7c:	83 7d e8 00          	cmpl   $0x0,-0x18(%rbp)
 4001d80:	79 95                	jns    4001d17 <int_to_buffer+0x154>
 4001d82:	48 8b 45 d0          	mov    -0x30(%rbp),%rax
 4001d86:	c6 00 2d             	movb   $0x2d,(%rax)
 4001d89:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
 4001d8d:	48 8d 50 01          	lea    0x1(%rax),%rdx
 4001d91:	48 8b 45 d0          	mov    -0x30(%rbp),%rax
 4001d95:	48 01 d0             	add    %rdx,%rax
 4001d98:	c6 00 00             	movb   $0x0,(%rax)
 4001d9b:	eb 01                	jmp    4001d9e <int_to_buffer+0x1db>
 4001d9d:	90                   	nop
 4001d9e:	c9                   	leave
 4001d9f:	c3                   	ret

0000000004001da0 <open>:
 4001da0:	55                   	push   %rbp
 4001da1:	48 89 e5             	mov    %rsp,%rbp
 4001da4:	48 83 ec 20          	sub    $0x20,%rsp
 4001da8:	48 89 7d e8          	mov    %rdi,-0x18(%rbp)
 4001dac:	48 8b 45 e8          	mov    -0x18(%rbp),%rax
 4001db0:	b9 00 00 00 00       	mov    $0x0,%ecx
 4001db5:	ba 00 00 00 00       	mov    $0x0,%edx
 4001dba:	48 89 c6             	mov    %rax,%rsi
 4001dbd:	bf 01 00 00 00       	mov    $0x1,%edi
 4001dc2:	e8 d7 00 00 00       	call   4001e9e <syscall_send>
 4001dc7:	48 89 45 f8          	mov    %rax,-0x8(%rbp)
 4001dcb:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
 4001dcf:	c9                   	leave
 4001dd0:	c3                   	ret

0000000004001dd1 <close>:
 4001dd1:	55                   	push   %rbp
 4001dd2:	48 89 e5             	mov    %rsp,%rbp
 4001dd5:	48 83 ec 10          	sub    $0x10,%rsp
 4001dd9:	89 7d fc             	mov    %edi,-0x4(%rbp)
 4001ddc:	8b 45 fc             	mov    -0x4(%rbp),%eax
 4001ddf:	48 98                	cltq
 4001de1:	48 89 c1             	mov    %rax,%rcx
 4001de4:	ba 00 00 00 00       	mov    $0x0,%edx
 4001de9:	be 00 00 00 00       	mov    $0x0,%esi
 4001dee:	bf 07 00 00 00       	mov    $0x7,%edi
 4001df3:	e8 a6 00 00 00       	call   4001e9e <syscall_send>
 4001df8:	90                   	nop
 4001df9:	c9                   	leave
 4001dfa:	c3                   	ret

0000000004001dfb <read>:
 4001dfb:	55                   	push   %rbp
 4001dfc:	48 89 e5             	mov    %rsp,%rbp
 4001dff:	48 83 ec 20          	sub    $0x20,%rsp
 4001e03:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
 4001e07:	48 89 75 f0          	mov    %rsi,-0x10(%rbp)
 4001e0b:	48 89 55 e8          	mov    %rdx,-0x18(%rbp)
 4001e0f:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
 4001e13:	48 8b 4d f8          	mov    -0x8(%rbp),%rcx
 4001e17:	48 8b 55 e8          	mov    -0x18(%rbp),%rdx
 4001e1b:	48 89 c6             	mov    %rax,%rsi
 4001e1e:	bf 03 00 00 00       	mov    $0x3,%edi
 4001e23:	e8 76 00 00 00       	call   4001e9e <syscall_send>
 4001e28:	90                   	nop
 4001e29:	c9                   	leave
 4001e2a:	c3                   	ret

0000000004001e2b <setwfd>:
 4001e2b:	55                   	push   %rbp
 4001e2c:	48 89 e5             	mov    %rsp,%rbp
 4001e2f:	48 83 ec 10          	sub    $0x10,%rsp
 4001e33:	89 7d fc             	mov    %edi,-0x4(%rbp)
 4001e36:	8b 45 fc             	mov    -0x4(%rbp),%eax
 4001e39:	48 98                	cltq
 4001e3b:	48 89 c1             	mov    %rax,%rcx
 4001e3e:	ba 00 00 00 00       	mov    $0x0,%edx
 4001e43:	be 00 00 00 00       	mov    $0x0,%esi
 4001e48:	bf 0a 00 00 00       	mov    $0xa,%edi
 4001e4d:	e8 4c 00 00 00       	call   4001e9e <syscall_send>
 4001e52:	90                   	nop
 4001e53:	c9                   	leave
 4001e54:	c3                   	ret

0000000004001e55 <getwfd>:
 4001e55:	55                   	push   %rbp
 4001e56:	48 89 e5             	mov    %rsp,%rbp
 4001e59:	b9 00 00 00 00       	mov    $0x0,%ecx
 4001e5e:	ba 00 00 00 00       	mov    $0x0,%edx
 4001e63:	be 00 00 00 00       	mov    $0x0,%esi
 4001e68:	bf 0b 00 00 00       	mov    $0xb,%edi
 4001e6d:	e8 2c 00 00 00       	call   4001e9e <syscall_send>
 4001e72:	5d                   	pop    %rbp
 4001e73:	c3                   	ret

0000000004001e74 <get_sysinfo>:
 4001e74:	55                   	push   %rbp
 4001e75:	48 89 e5             	mov    %rsp,%rbp
 4001e78:	48 83 ec 10          	sub    $0x10,%rsp
 4001e7c:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
 4001e80:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
 4001e84:	b9 00 00 00 00       	mov    $0x0,%ecx
 4001e89:	ba 00 00 00 00       	mov    $0x0,%edx
 4001e8e:	48 89 c6             	mov    %rax,%rsi
 4001e91:	bf 0d 00 00 00       	mov    $0xd,%edi
 4001e96:	e8 03 00 00 00       	call   4001e9e <syscall_send>
 4001e9b:	90                   	nop
 4001e9c:	c9                   	leave
 4001e9d:	c3                   	ret

0000000004001e9e <syscall_send>:
 4001e9e:	55                   	push   %rbp
 4001e9f:	48 89 e5             	mov    %rsp,%rbp
 4001ea2:	53                   	push   %rbx
 4001ea3:	48 89 7d e0          	mov    %rdi,-0x20(%rbp)
 4001ea7:	48 89 75 d8          	mov    %rsi,-0x28(%rbp)
 4001eab:	48 89 55 d0          	mov    %rdx,-0x30(%rbp)
 4001eaf:	48 89 4d c8          	mov    %rcx,-0x38(%rbp)
 4001eb3:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
 4001eb7:	48 8b 75 d8          	mov    -0x28(%rbp),%rsi
 4001ebb:	48 8b 4d d0          	mov    -0x30(%rbp),%rcx
 4001ebf:	48 8b 55 c8          	mov    -0x38(%rbp),%rdx
 4001ec3:	48 89 f3             	mov    %rsi,%rbx
 4001ec6:	cd 80                	int    $0x80
 4001ec8:	48 89 45 f0          	mov    %rax,-0x10(%rbp)
 4001ecc:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
 4001ed0:	48 8b 5d f8          	mov    -0x8(%rbp),%rbx
 4001ed4:	c9                   	leave
 4001ed5:	c3                   	ret

0000000004001ed6 <fork>:
 4001ed6:	55                   	push   %rbp
 4001ed7:	48 89 e5             	mov    %rsp,%rbp
 4001eda:	b9 00 00 00 00       	mov    $0x0,%ecx
 4001edf:	ba 00 00 00 00       	mov    $0x0,%edx
 4001ee4:	be 00 00 00 00       	mov    $0x0,%esi
 4001ee9:	bf 04 00 00 00       	mov    $0x4,%edi
 4001eee:	e8 ab ff ff ff       	call   4001e9e <syscall_send>
 4001ef3:	5d                   	pop    %rbp
 4001ef4:	c3                   	ret

0000000004001ef5 <execve>:
 4001ef5:	55                   	push   %rbp
 4001ef6:	48 89 e5             	mov    %rsp,%rbp
 4001ef9:	48 83 ec 10          	sub    $0x10,%rsp
 4001efd:	89 7d fc             	mov    %edi,-0x4(%rbp)
 4001f00:	48 89 75 f0          	mov    %rsi,-0x10(%rbp)
 4001f04:	8b 45 fc             	mov    -0x4(%rbp),%eax
 4001f07:	48 63 d0             	movslq %eax,%rdx
 4001f0a:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
 4001f0e:	48 89 d1             	mov    %rdx,%rcx
 4001f11:	ba 00 00 00 00       	mov    $0x0,%edx
 4001f16:	48 89 c6             	mov    %rax,%rsi
 4001f19:	bf 05 00 00 00       	mov    $0x5,%edi
 4001f1e:	e8 7b ff ff ff       	call   4001e9e <syscall_send>
 4001f23:	90                   	nop
 4001f24:	c9                   	leave
 4001f25:	c3                   	ret

0000000004001f26 <wait>:
 4001f26:	55                   	push   %rbp
 4001f27:	48 89 e5             	mov    %rsp,%rbp
 4001f2a:	48 83 ec 20          	sub    $0x20,%rsp
 4001f2e:	48 89 7d e8          	mov    %rdi,-0x18(%rbp)
 4001f32:	89 75 e4             	mov    %esi,-0x1c(%rbp)
 4001f35:	8b 55 e4             	mov    -0x1c(%rbp),%edx
 4001f38:	48 8b 45 e8          	mov    -0x18(%rbp),%rax
 4001f3c:	48 89 d1             	mov    %rdx,%rcx
 4001f3f:	ba 00 00 00 00       	mov    $0x0,%edx
 4001f44:	48 89 c6             	mov    %rax,%rsi
 4001f47:	bf 06 00 00 00       	mov    $0x6,%edi
 4001f4c:	e8 4d ff ff ff       	call   4001e9e <syscall_send>
 4001f51:	89 45 fc             	mov    %eax,-0x4(%rbp)
 4001f54:	8b 45 fc             	mov    -0x4(%rbp),%eax
 4001f57:	c9                   	leave
 4001f58:	c3                   	ret

0000000004001f59 <exit>:
 4001f59:	55                   	push   %rbp
 4001f5a:	48 89 e5             	mov    %rsp,%rbp
 4001f5d:	48 83 ec 10          	sub    $0x10,%rsp
 4001f61:	89 7d fc             	mov    %edi,-0x4(%rbp)
 4001f64:	8b 45 fc             	mov    -0x4(%rbp),%eax
 4001f67:	48 98                	cltq
 4001f69:	b9 00 00 00 00       	mov    $0x0,%ecx
 4001f6e:	ba 00 00 00 00       	mov    $0x0,%edx
 4001f73:	48 89 c6             	mov    %rax,%rsi
 4001f76:	bf 00 00 00 00       	mov    $0x0,%edi
 4001f7b:	e8 1e ff ff ff       	call   4001e9e <syscall_send>
 4001f80:	90                   	nop
 4001f81:	c9                   	leave
 4001f82:	c3                   	ret

0000000004001f83 <CompareStrings>:
 4001f83:	55                   	push   %rbp
 4001f84:	48 89 e5             	mov    %rsp,%rbp
 4001f87:	48 89 7d e8          	mov    %rdi,-0x18(%rbp)
 4001f8b:	48 89 75 e0          	mov    %rsi,-0x20(%rbp)
 4001f8f:	48 89 55 d8          	mov    %rdx,-0x28(%rbp)
 4001f93:	48 89 4d d0          	mov    %rcx,-0x30(%rbp)
 4001f97:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
 4001f9b:	48 3b 45 d0          	cmp    -0x30(%rbp),%rax
 4001f9f:	74 07                	je     4001fa8 <CompareStrings+0x25>
 4001fa1:	b8 00 00 00 00       	mov    $0x0,%eax
 4001fa6:	eb 48                	jmp    4001ff0 <CompareStrings+0x6d>
 4001fa8:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%rbp)
 4001faf:	eb 2f                	jmp    4001fe0 <CompareStrings+0x5d>
 4001fb1:	8b 45 fc             	mov    -0x4(%rbp),%eax
 4001fb4:	48 63 d0             	movslq %eax,%rdx
 4001fb7:	48 8b 45 e8          	mov    -0x18(%rbp),%rax
 4001fbb:	48 01 d0             	add    %rdx,%rax
 4001fbe:	0f b6 10             	movzbl (%rax),%edx
 4001fc1:	8b 45 fc             	mov    -0x4(%rbp),%eax
 4001fc4:	48 63 c8             	movslq %eax,%rcx
 4001fc7:	48 8b 45 d8          	mov    -0x28(%rbp),%rax
 4001fcb:	48 01 c8             	add    %rcx,%rax
 4001fce:	0f b6 00             	movzbl (%rax),%eax
 4001fd1:	38 c2                	cmp    %al,%dl
 4001fd3:	74 07                	je     4001fdc <CompareStrings+0x59>
 4001fd5:	b8 00 00 00 00       	mov    $0x0,%eax
 4001fda:	eb 14                	jmp    4001ff0 <CompareStrings+0x6d>
 4001fdc:	83 45 fc 01          	addl   $0x1,-0x4(%rbp)
 4001fe0:	8b 45 fc             	mov    -0x4(%rbp),%eax
 4001fe3:	48 98                	cltq
 4001fe5:	48 3b 45 e0          	cmp    -0x20(%rbp),%rax
 4001fe9:	72 c6                	jb     4001fb1 <CompareStrings+0x2e>
 4001feb:	b8 01 00 00 00       	mov    $0x1,%eax
 4001ff0:	5d                   	pop    %rbp
 4001ff1:	c3                   	ret

0000000004001ff2 <GetBlock>:
 4001ff2:	55                   	push   %rbp
 4001ff3:	48 89 e5             	mov    %rsp,%rbp
 4001ff6:	48 83 ec 50          	sub    $0x50,%rsp
 4001ffa:	48 89 7d c8          	mov    %rdi,-0x38(%rbp)
 4001ffe:	48 89 75 c0          	mov    %rsi,-0x40(%rbp)
 4002002:	48 89 55 b8          	mov    %rdx,-0x48(%rbp)
 4002006:	89 4d b4             	mov    %ecx,-0x4c(%rbp)
 4002009:	83 7d b4 00          	cmpl   $0x0,-0x4c(%rbp)
 400200d:	0f 85 8a 00 00 00    	jne    400209d <GetBlock+0xab>
 4002013:	c7 45 d0 00 00 00 00 	movl   $0x0,-0x30(%rbp)
 400201a:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%rbp)
 4002021:	eb 6f                	jmp    4002092 <GetBlock+0xa0>
 4002023:	8b 45 fc             	mov    -0x4(%rbp),%eax
 4002026:	48 63 d0             	movslq %eax,%rdx
 4002029:	48 8b 45 c0          	mov    -0x40(%rbp),%rax
 400202d:	48 01 d0             	add    %rdx,%rax
 4002030:	0f b6 00             	movzbl (%rax),%eax
 4002033:	3c 20                	cmp    $0x20,%al
 4002035:	74 2e                	je     4002065 <GetBlock+0x73>
 4002037:	8b 45 fc             	mov    -0x4(%rbp),%eax
 400203a:	48 63 d0             	movslq %eax,%rdx
 400203d:	48 8b 45 c0          	mov    -0x40(%rbp),%rax
 4002041:	48 01 d0             	add    %rdx,%rax
 4002044:	0f b6 00             	movzbl (%rax),%eax
 4002047:	84 c0                	test   %al,%al
 4002049:	74 1a                	je     4002065 <GetBlock+0x73>
 400204b:	8b 45 fc             	mov    -0x4(%rbp),%eax
 400204e:	48 63 d0             	movslq %eax,%rdx
 4002051:	48 8b 45 c0          	mov    -0x40(%rbp),%rax
 4002055:	48 01 d0             	add    %rdx,%rax
 4002058:	0f b6 00             	movzbl (%rax),%eax
 400205b:	48 0f be c0          	movsbq %al,%rax
 400205f:	48 39 45 b8          	cmp    %rax,-0x48(%rbp)
 4002063:	75 29                	jne    400208e <GetBlock+0x9c>
 4002065:	8b 45 fc             	mov    -0x4(%rbp),%eax
 4002068:	48 98                	cltq
 400206a:	48 89 45 d8          	mov    %rax,-0x28(%rbp)
 400206e:	48 8b 4d c8          	mov    -0x38(%rbp),%rcx
 4002072:	48 8b 45 d0          	mov    -0x30(%rbp),%rax
 4002076:	48 8b 55 d8          	mov    -0x28(%rbp),%rdx
 400207a:	48 89 01             	mov    %rax,(%rcx)
 400207d:	48 89 51 08          	mov    %rdx,0x8(%rcx)
 4002081:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
 4002085:	48 89 41 10          	mov    %rax,0x10(%rcx)
 4002089:	e9 c6 01 00 00       	jmp    4002254 <GetBlock+0x262>
 400208e:	83 45 fc 01          	addl   $0x1,-0x4(%rbp)
 4002092:	8b 45 fc             	mov    -0x4(%rbp),%eax
 4002095:	48 98                	cltq
 4002097:	48 3b 45 b8          	cmp    -0x48(%rbp),%rax
 400209b:	72 86                	jb     4002023 <GetBlock+0x31>
 400209d:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%rbp)
 40020a4:	c6 45 f7 00          	movb   $0x0,-0x9(%rbp)
 40020a8:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%rbp)
 40020af:	e9 63 01 00 00       	jmp    4002217 <GetBlock+0x225>
 40020b4:	8b 45 f0             	mov    -0x10(%rbp),%eax
 40020b7:	48 63 d0             	movslq %eax,%rdx
 40020ba:	48 8b 45 c0          	mov    -0x40(%rbp),%rax
 40020be:	48 01 d0             	add    %rdx,%rax
 40020c1:	0f b6 00             	movzbl (%rax),%eax
 40020c4:	3c 22                	cmp    $0x22,%al
 40020c6:	75 16                	jne    40020de <GetBlock+0xec>
 40020c8:	0f b6 45 f7          	movzbl -0x9(%rbp),%eax
 40020cc:	85 c0                	test   %eax,%eax
 40020ce:	0f 95 c0             	setne  %al
 40020d1:	83 f0 01             	xor    $0x1,%eax
 40020d4:	0f b6 c0             	movzbl %al,%eax
 40020d7:	88 45 f7             	mov    %al,-0x9(%rbp)
 40020da:	80 65 f7 01          	andb   $0x1,-0x9(%rbp)
 40020de:	8b 45 f0             	mov    -0x10(%rbp),%eax
 40020e1:	48 63 d0             	movslq %eax,%rdx
 40020e4:	48 8b 45 c0          	mov    -0x40(%rbp),%rax
 40020e8:	48 01 d0             	add    %rdx,%rax
 40020eb:	0f b6 00             	movzbl (%rax),%eax
 40020ee:	3c 20                	cmp    $0x20,%al
 40020f0:	0f 85 1d 01 00 00    	jne    4002213 <GetBlock+0x221>
 40020f6:	0f b6 45 f7          	movzbl -0x9(%rbp),%eax
 40020fa:	83 f0 01             	xor    $0x1,%eax
 40020fd:	84 c0                	test   %al,%al
 40020ff:	0f 84 0e 01 00 00    	je     4002213 <GetBlock+0x221>
 4002105:	83 45 f8 01          	addl   $0x1,-0x8(%rbp)
 4002109:	8b 45 f8             	mov    -0x8(%rbp),%eax
 400210c:	3b 45 b4             	cmp    -0x4c(%rbp),%eax
 400210f:	0f 85 fe 00 00 00    	jne    4002213 <GetBlock+0x221>
 4002115:	83 45 f0 01          	addl   $0x1,-0x10(%rbp)
 4002119:	8b 45 f0             	mov    -0x10(%rbp),%eax
 400211c:	48 63 d0             	movslq %eax,%rdx
 400211f:	48 8b 45 c0          	mov    -0x40(%rbp),%rax
 4002123:	48 01 d0             	add    %rdx,%rax
 4002126:	0f b6 00             	movzbl (%rax),%eax
 4002129:	3c 22                	cmp    $0x22,%al
 400212b:	75 0c                	jne    4002139 <GetBlock+0x147>
 400212d:	c6 45 f7 01          	movb   $0x1,-0x9(%rbp)
 4002131:	c6 45 e0 01          	movb   $0x1,-0x20(%rbp)
 4002135:	83 45 f0 01          	addl   $0x1,-0x10(%rbp)
 4002139:	8b 45 f0             	mov    -0x10(%rbp),%eax
 400213c:	89 45 d0             	mov    %eax,-0x30(%rbp)
 400213f:	8b 45 f0             	mov    -0x10(%rbp),%eax
 4002142:	89 45 ec             	mov    %eax,-0x14(%rbp)
 4002145:	e9 a6 00 00 00       	jmp    40021f0 <GetBlock+0x1fe>
 400214a:	80 7d f7 00          	cmpb   $0x0,-0x9(%rbp)
 400214e:	74 40                	je     4002190 <GetBlock+0x19e>
 4002150:	8b 45 ec             	mov    -0x14(%rbp),%eax
 4002153:	48 63 d0             	movslq %eax,%rdx
 4002156:	48 8b 45 c0          	mov    -0x40(%rbp),%rax
 400215a:	48 01 d0             	add    %rdx,%rax
 400215d:	0f b6 00             	movzbl (%rax),%eax
 4002160:	3c 22                	cmp    $0x22,%al
 4002162:	75 2c                	jne    4002190 <GetBlock+0x19e>
 4002164:	8b 45 ec             	mov    -0x14(%rbp),%eax
 4002167:	2b 45 f0             	sub    -0x10(%rbp),%eax
 400216a:	48 98                	cltq
 400216c:	48 89 45 d8          	mov    %rax,-0x28(%rbp)
 4002170:	48 8b 4d c8          	mov    -0x38(%rbp),%rcx
 4002174:	48 8b 45 d0          	mov    -0x30(%rbp),%rax
 4002178:	48 8b 55 d8          	mov    -0x28(%rbp),%rdx
 400217c:	48 89 01             	mov    %rax,(%rcx)
 400217f:	48 89 51 08          	mov    %rdx,0x8(%rcx)
 4002183:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
 4002187:	48 89 41 10          	mov    %rax,0x10(%rcx)
 400218b:	e9 c4 00 00 00       	jmp    4002254 <GetBlock+0x262>
 4002190:	8b 45 ec             	mov    -0x14(%rbp),%eax
 4002193:	48 63 d0             	movslq %eax,%rdx
 4002196:	48 8b 45 c0          	mov    -0x40(%rbp),%rax
 400219a:	48 01 d0             	add    %rdx,%rax
 400219d:	0f b6 00             	movzbl (%rax),%eax
 40021a0:	3c 20                	cmp    $0x20,%al
 40021a2:	74 14                	je     40021b8 <GetBlock+0x1c6>
 40021a4:	8b 45 ec             	mov    -0x14(%rbp),%eax
 40021a7:	48 63 d0             	movslq %eax,%rdx
 40021aa:	48 8b 45 c0          	mov    -0x40(%rbp),%rax
 40021ae:	48 01 d0             	add    %rdx,%rax
 40021b1:	0f b6 00             	movzbl (%rax),%eax
 40021b4:	84 c0                	test   %al,%al
 40021b6:	75 34                	jne    40021ec <GetBlock+0x1fa>
 40021b8:	0f b6 45 f7          	movzbl -0x9(%rbp),%eax
 40021bc:	83 f0 01             	xor    $0x1,%eax
 40021bf:	84 c0                	test   %al,%al
 40021c1:	74 29                	je     40021ec <GetBlock+0x1fa>
 40021c3:	8b 45 ec             	mov    -0x14(%rbp),%eax
 40021c6:	2b 45 f0             	sub    -0x10(%rbp),%eax
 40021c9:	48 98                	cltq
 40021cb:	48 89 45 d8          	mov    %rax,-0x28(%rbp)
 40021cf:	48 8b 4d c8          	mov    -0x38(%rbp),%rcx
 40021d3:	48 8b 45 d0          	mov    -0x30(%rbp),%rax
 40021d7:	48 8b 55 d8          	mov    -0x28(%rbp),%rdx
 40021db:	48 89 01             	mov    %rax,(%rcx)
 40021de:	48 89 51 08          	mov    %rdx,0x8(%rcx)
 40021e2:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
 40021e6:	48 89 41 10          	mov    %rax,0x10(%rcx)
 40021ea:	eb 68                	jmp    4002254 <GetBlock+0x262>
 40021ec:	83 45 ec 01          	addl   $0x1,-0x14(%rbp)
 40021f0:	8b 45 ec             	mov    -0x14(%rbp),%eax
 40021f3:	48 98                	cltq
 40021f5:	48 3b 45 b8          	cmp    -0x48(%rbp),%rax
 40021f9:	0f 82 4b ff ff ff    	jb     400214a <GetBlock+0x158>
 40021ff:	ba 34 00 00 00       	mov    $0x34,%edx
 4002204:	be d8 34 00 04       	mov    $0x40034d8,%esi
 4002209:	bf 01 00 00 00       	mov    $0x1,%edi
 400220e:	e8 50 f9 ff ff       	call   4001b63 <write>
 4002213:	83 45 f0 01          	addl   $0x1,-0x10(%rbp)
 4002217:	8b 45 f0             	mov    -0x10(%rbp),%eax
 400221a:	48 98                	cltq
 400221c:	48 3b 45 b8          	cmp    -0x48(%rbp),%rax
 4002220:	0f 82 8e fe ff ff    	jb     40020b4 <GetBlock+0xc2>
 4002226:	c6 45 e0 00          	movb   $0x0,-0x20(%rbp)
 400222a:	c7 45 d0 ff ff ff ff 	movl   $0xffffffff,-0x30(%rbp)
 4002231:	48 c7 45 d8 00 00 00 	movq   $0x0,-0x28(%rbp)
 4002238:	00 
 4002239:	48 8b 4d c8          	mov    -0x38(%rbp),%rcx
 400223d:	48 8b 45 d0          	mov    -0x30(%rbp),%rax
 4002241:	48 8b 55 d8          	mov    -0x28(%rbp),%rdx
 4002245:	48 89 01             	mov    %rax,(%rcx)
 4002248:	48 89 51 08          	mov    %rdx,0x8(%rcx)
 400224c:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
 4002250:	48 89 41 10          	mov    %rax,0x10(%rcx)
 4002254:	48 8b 45 c8          	mov    -0x38(%rbp),%rax
 4002258:	c9                   	leave
 4002259:	c3                   	ret

000000000400225a <memset>:
 400225a:	55                   	push   %rbp
 400225b:	48 89 e5             	mov    %rsp,%rbp
 400225e:	48 89 7d e8          	mov    %rdi,-0x18(%rbp)
 4002262:	89 f0                	mov    %esi,%eax
 4002264:	48 89 55 d8          	mov    %rdx,-0x28(%rbp)
 4002268:	88 45 e4             	mov    %al,-0x1c(%rbp)
 400226b:	48 8b 45 e8          	mov    -0x18(%rbp),%rax
 400226f:	48 89 45 f8          	mov    %rax,-0x8(%rbp)
 4002273:	eb 11                	jmp    4002286 <memset+0x2c>
 4002275:	48 8b 55 f8          	mov    -0x8(%rbp),%rdx
 4002279:	48 8b 45 d8          	mov    -0x28(%rbp),%rax
 400227d:	48 01 c2             	add    %rax,%rdx
 4002280:	0f b6 45 e4          	movzbl -0x1c(%rbp),%eax
 4002284:	88 02                	mov    %al,(%rdx)
 4002286:	48 8b 45 d8          	mov    -0x28(%rbp),%rax
 400228a:	48 8d 50 ff          	lea    -0x1(%rax),%rdx
 400228e:	48 89 55 d8          	mov    %rdx,-0x28(%rbp)
 4002292:	48 85 c0             	test   %rax,%rax
 4002295:	75 de                	jne    4002275 <memset+0x1b>
 4002297:	90                   	nop
 4002298:	90                   	nop
 4002299:	5d                   	pop    %rbp
 400229a:	c3                   	ret

000000000400229b <memcpy>:
 400229b:	55                   	push   %rbp
 400229c:	48 89 e5             	mov    %rsp,%rbp
 400229f:	48 89 7d e8          	mov    %rdi,-0x18(%rbp)
 40022a3:	48 89 75 e0          	mov    %rsi,-0x20(%rbp)
 40022a7:	48 89 55 d8          	mov    %rdx,-0x28(%rbp)
 40022ab:	48 8b 45 e8          	mov    -0x18(%rbp),%rax
 40022af:	48 89 45 f8          	mov    %rax,-0x8(%rbp)
 40022b3:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
 40022b7:	48 89 45 f0          	mov    %rax,-0x10(%rbp)
 40022bb:	eb 1d                	jmp    40022da <memcpy+0x3f>
 40022bd:	48 8b 55 f0          	mov    -0x10(%rbp),%rdx
 40022c1:	48 8d 42 01          	lea    0x1(%rdx),%rax
 40022c5:	48 89 45 f0          	mov    %rax,-0x10(%rbp)
 40022c9:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
 40022cd:	48 8d 48 01          	lea    0x1(%rax),%rcx
 40022d1:	48 89 4d f8          	mov    %rcx,-0x8(%rbp)
 40022d5:	0f b6 12             	movzbl (%rdx),%edx
 40022d8:	88 10                	mov    %dl,(%rax)
 40022da:	48 8b 45 d8          	mov    -0x28(%rbp),%rax
 40022de:	48 8d 50 ff          	lea    -0x1(%rax),%rdx
 40022e2:	48 89 55 d8          	mov    %rdx,-0x28(%rbp)
 40022e6:	48 85 c0             	test   %rax,%rax
 40022e9:	75 d2                	jne    40022bd <memcpy+0x22>
 40022eb:	90                   	nop
 40022ec:	90                   	nop
 40022ed:	5d                   	pop    %rbp
 40022ee:	c3                   	ret

00000000040022ef <sigreg>:
 40022ef:	55                   	push   %rbp
 40022f0:	48 89 e5             	mov    %rsp,%rbp
 40022f3:	48 83 ec 10          	sub    $0x10,%rsp
 40022f7:	89 7d fc             	mov    %edi,-0x4(%rbp)
 40022fa:	48 89 75 f0          	mov    %rsi,-0x10(%rbp)
 40022fe:	48 8b 55 f0          	mov    -0x10(%rbp),%rdx
 4002302:	8b 45 fc             	mov    -0x4(%rbp),%eax
 4002305:	b9 00 00 00 00       	mov    $0x0,%ecx
 400230a:	48 89 c6             	mov    %rax,%rsi
 400230d:	bf 0e 00 00 00       	mov    $0xe,%edi
 4002312:	e8 87 fb ff ff       	call   4001e9e <syscall_send>
 4002317:	90                   	nop
 4002318:	c9                   	leave
 4002319:	c3                   	ret

000000000400231a <sigret>:
 400231a:	55                   	push   %rbp
 400231b:	48 89 e5             	mov    %rsp,%rbp
 400231e:	b9 00 00 00 00       	mov    $0x0,%ecx
 4002323:	ba 00 00 00 00       	mov    $0x0,%edx
 4002328:	be 00 00 00 00       	mov    $0x0,%esi
 400232d:	bf 0f 00 00 00       	mov    $0xf,%edi
 4002332:	e8 67 fb ff ff       	call   4001e9e <syscall_send>
 4002337:	90                   	nop
 4002338:	5d                   	pop    %rbp
 4002339:	c3                   	ret
