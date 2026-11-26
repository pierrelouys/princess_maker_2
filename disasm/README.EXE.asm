; README.EXE
; Type: DOS MZ executable
; Source: data/README.EXE
; File size: 38702 bytes
; SHA-256: d531ebd593d73a351931d9fe3fa498371b4fb9bcaefdaa2f97b843db924e90d9
; Disassembler: GNU objdump (GNU Binutils for Debian) 2.44
; Mode: 16-bit x86 decode (GNU objdump -m i386 -M i8086,intel,addr16,data16)
; Coverage: byte-complete linear decode; code and embedded data are not separated automatically.
; This is static disassembly of the supplied on-disk bytes; no program was executed.
; MZ header: 1536 bytes; MZ-declared file size: 38702 bytes; load-module bytes: 37166.
; Initial entry CS:IP=0540:002A; load-module-relative linear entry offset 0x542A.
; Initial stack SS:SP=0913:0800.
; Relocation table: 265 records at file offset 0x1E; fixups are not applied (see docs/dos-disassembly.md).

Disassembly of section .data:

00000000 <.data>:
       0:	55                   	push   bp
       1:	8b ec                	mov    bp,sp
       3:	b8 10 00             	mov    ax,0x10
       6:	9a b2 02 40 05       	call   0x540:0x2b2
       b:	56                   	push   si
       c:	57                   	push   di
       d:	c7 46 f0 00 00       	mov    WORD PTR [bp-0x10],0x0
      12:	c7 46 f2 00 00       	mov    WORD PTR [bp-0xe],0x0
      17:	c7 46 fa 00 00       	mov    WORD PTR [bp-0x6],0x0
      1c:	c7 46 f4 00 00       	mov    WORD PTR [bp-0xc],0x0
      21:	83 7e 06 01          	cmp    WORD PTR [bp+0x6],0x1
      25:	7f 03                	jg     0x2a
      27:	e9 ce 00             	jmp    0xf8
      2a:	c4 5e 08             	les    bx,DWORD PTR [bp+0x8]
      2d:	26 ff 77 06          	push   WORD PTR es:[bx+0x6]
      31:	26 ff 77 04          	push   WORD PTR es:[bx+0x4]
      35:	b8 42 00             	mov    ax,0x42
      38:	8c da                	mov    dx,ds
      3a:	52                   	push   dx
      3b:	50                   	push   ax
      3c:	9a c8 04 40 05       	call   0x540:0x4c8
      41:	83 c4 08             	add    sp,0x8
      44:	3d 00 00             	cmp    ax,0x0
      47:	74 03                	je     0x4c
      49:	e9 08 00             	jmp    0x54
      4c:	c7 46 f4 01 00       	mov    WORD PTR [bp-0xc],0x1
      51:	e9 82 00             	jmp    0xd6
      54:	b8 44 00             	mov    ax,0x44
      57:	8c da                	mov    dx,ds
      59:	52                   	push   dx
      5a:	50                   	push   ax
      5b:	c4 5e 08             	les    bx,DWORD PTR [bp+0x8]
      5e:	26 ff 77 06          	push   WORD PTR es:[bx+0x6]
      62:	26 ff 77 04          	push   WORD PTR es:[bx+0x4]
      66:	9a d8 03 40 05       	call   0x540:0x3d8
      6b:	83 c4 08             	add    sp,0x8
      6e:	8e 06 f6 05          	mov    es,WORD PTR ds:0x5f6
      72:	26 a3 00 00          	mov    es:0x0,ax
      76:	26 89 16 02 00       	mov    WORD PTR es:0x2,dx
      7b:	8e 06 f6 05          	mov    es,WORD PTR ds:0x5f6
      7f:	26 83 3e 00 00 00    	cmp    WORD PTR es:0x0,0x0
      85:	74 03                	je     0x8a
      87:	e9 4c 00             	jmp    0xd6
      8a:	26 83 3e 02 00 00    	cmp    WORD PTR es:0x2,0x0
      90:	74 03                	je     0x95
      92:	e9 41 00             	jmp    0xd6
      95:	b8 47 00             	mov    ax,0x47
      98:	8c da                	mov    dx,ds
      9a:	52                   	push   dx
      9b:	50                   	push   ax
      9c:	c4 5e 08             	les    bx,DWORD PTR [bp+0x8]
      9f:	26 ff 77 06          	push   WORD PTR es:[bx+0x6]
      a3:	26 ff 77 04          	push   WORD PTR es:[bx+0x4]
      a7:	9a 38 04 40 05       	call   0x540:0x438
      ac:	83 c4 08             	add    sp,0x8
      af:	b8 4c 00             	mov    ax,0x4c
      b2:	8c da                	mov    dx,ds
      b4:	52                   	push   dx
      b5:	50                   	push   ax
      b6:	c4 5e 08             	les    bx,DWORD PTR [bp+0x8]
      b9:	26 ff 77 06          	push   WORD PTR es:[bx+0x6]
      bd:	26 ff 77 04          	push   WORD PTR es:[bx+0x4]
      c1:	9a d8 03 40 05       	call   0x540:0x3d8
      c6:	83 c4 08             	add    sp,0x8
      c9:	8e 06 f6 05          	mov    es,WORD PTR ds:0x5f6
      cd:	26 a3 00 00          	mov    es:0x0,ax
      d1:	26 89 16 02 00       	mov    WORD PTR es:0x2,dx
      d6:	83 7e 06 02          	cmp    WORD PTR [bp+0x6],0x2
      da:	7f 03                	jg     0xdf
      dc:	e9 16 00             	jmp    0xf5
      df:	c4 5e 08             	les    bx,DWORD PTR [bp+0x8]
      e2:	26 ff 77 0a          	push   WORD PTR es:[bx+0xa]
      e6:	26 ff 77 08          	push   WORD PTR es:[bx+0x8]
      ea:	9a f2 04 40 05       	call   0x540:0x4f2
      ef:	83 c4 04             	add    sp,0x4
      f2:	a3 00 01             	mov    ds:0x100,ax
      f5:	e9 27 01             	jmp    0x21f
      f8:	b8 04 00             	mov    ax,0x4
      fb:	50                   	push   ax
      fc:	b8 4f 00             	mov    ax,0x4f
      ff:	8c da                	mov    dx,ds
     101:	52                   	push   dx
     102:	50                   	push   ax
     103:	9a 14 07 40 05       	call   0x540:0x714
     108:	83 c4 06             	add    sp,0x6
     10b:	3d 00 00             	cmp    ax,0x0
     10e:	74 03                	je     0x113
     110:	e9 26 00             	jmp    0x139
     113:	b8 56 00             	mov    ax,0x56
     116:	8c da                	mov    dx,ds
     118:	52                   	push   dx
     119:	50                   	push   ax
     11a:	b8 59 00             	mov    ax,0x59
     11d:	8c da                	mov    dx,ds
     11f:	52                   	push   dx
     120:	50                   	push   ax
     121:	9a d8 03 40 05       	call   0x540:0x3d8
     126:	83 c4 08             	add    sp,0x8
     129:	8e 06 f6 05          	mov    es,WORD PTR ds:0x5f6
     12d:	26 a3 00 00          	mov    es:0x0,ax
     131:	26 89 16 02 00       	mov    WORD PTR es:0x2,dx
     136:	e9 e6 00             	jmp    0x21f
     139:	b8 04 00             	mov    ax,0x4
     13c:	50                   	push   ax
     13d:	b8 60 00             	mov    ax,0x60
     140:	8c da                	mov    dx,ds
     142:	52                   	push   dx
     143:	50                   	push   ax
     144:	9a 14 07 40 05       	call   0x540:0x714
     149:	83 c4 06             	add    sp,0x6
     14c:	3d 00 00             	cmp    ax,0x0
     14f:	74 03                	je     0x154
     151:	e9 26 00             	jmp    0x17a
     154:	b8 6b 00             	mov    ax,0x6b
     157:	8c da                	mov    dx,ds
     159:	52                   	push   dx
     15a:	50                   	push   ax
     15b:	b8 6e 00             	mov    ax,0x6e
     15e:	8c da                	mov    dx,ds
     160:	52                   	push   dx
     161:	50                   	push   ax
     162:	9a d8 03 40 05       	call   0x540:0x3d8
     167:	83 c4 08             	add    sp,0x8
     16a:	8e 06 f6 05          	mov    es,WORD PTR ds:0x5f6
     16e:	26 a3 00 00          	mov    es:0x0,ax
     172:	26 89 16 02 00       	mov    WORD PTR es:0x2,dx
     177:	e9 a5 00             	jmp    0x21f
     17a:	b8 04 00             	mov    ax,0x4
     17d:	50                   	push   ax
     17e:	b8 79 00             	mov    ax,0x79
     181:	8c da                	mov    dx,ds
     183:	52                   	push   dx
     184:	50                   	push   ax
     185:	9a 14 07 40 05       	call   0x540:0x714
     18a:	83 c4 06             	add    sp,0x6
     18d:	3d 00 00             	cmp    ax,0x0
     190:	74 03                	je     0x195
     192:	e9 26 00             	jmp    0x1bb
     195:	b8 84 00             	mov    ax,0x84
     198:	8c da                	mov    dx,ds
     19a:	52                   	push   dx
     19b:	50                   	push   ax
     19c:	b8 87 00             	mov    ax,0x87
     19f:	8c da                	mov    dx,ds
     1a1:	52                   	push   dx
     1a2:	50                   	push   ax
     1a3:	9a d8 03 40 05       	call   0x540:0x3d8
     1a8:	83 c4 08             	add    sp,0x8
     1ab:	8e 06 f6 05          	mov    es,WORD PTR ds:0x5f6
     1af:	26 a3 00 00          	mov    es:0x0,ax
     1b3:	26 89 16 02 00       	mov    WORD PTR es:0x2,dx
     1b8:	e9 64 00             	jmp    0x21f
     1bb:	b8 04 00             	mov    ax,0x4
     1be:	50                   	push   ax
     1bf:	b8 92 00             	mov    ax,0x92
     1c2:	8c da                	mov    dx,ds
     1c4:	52                   	push   dx
     1c5:	50                   	push   ax
     1c6:	9a 14 07 40 05       	call   0x540:0x714
     1cb:	83 c4 06             	add    sp,0x6
     1ce:	3d 00 00             	cmp    ax,0x0
     1d1:	74 03                	je     0x1d6
     1d3:	e9 26 00             	jmp    0x1fc
     1d6:	b8 99 00             	mov    ax,0x99
     1d9:	8c da                	mov    dx,ds
     1db:	52                   	push   dx
     1dc:	50                   	push   ax
     1dd:	b8 9c 00             	mov    ax,0x9c
     1e0:	8c da                	mov    dx,ds
     1e2:	52                   	push   dx
     1e3:	50                   	push   ax
     1e4:	9a d8 03 40 05       	call   0x540:0x3d8
     1e9:	83 c4 08             	add    sp,0x8
     1ec:	8e 06 f6 05          	mov    es,WORD PTR ds:0x5f6
     1f0:	26 a3 00 00          	mov    es:0x0,ax
     1f4:	26 89 16 02 00       	mov    WORD PTR es:0x2,dx
     1f9:	e9 23 00             	jmp    0x21f
     1fc:	b8 a3 00             	mov    ax,0xa3
     1ff:	8c da                	mov    dx,ds
     201:	52                   	push   dx
     202:	50                   	push   ax
     203:	b8 a6 00             	mov    ax,0xa6
     206:	8c da                	mov    dx,ds
     208:	52                   	push   dx
     209:	50                   	push   ax
     20a:	9a d8 03 40 05       	call   0x540:0x3d8
     20f:	83 c4 08             	add    sp,0x8
     212:	8e 06 f6 05          	mov    es,WORD PTR ds:0x5f6
     216:	26 a3 00 00          	mov    es:0x0,ax
     21a:	26 89 16 02 00       	mov    WORD PTR es:0x2,dx
     21f:	8e 06 f6 05          	mov    es,WORD PTR ds:0x5f6
     223:	26 83 3e 00 00 00    	cmp    WORD PTR es:0x0,0x0
     229:	74 03                	je     0x22e
     22b:	e9 26 00             	jmp    0x254
     22e:	26 83 3e 02 00 00    	cmp    WORD PTR es:0x2,0x0
     234:	74 03                	je     0x239
     236:	e9 1b 00             	jmp    0x254
     239:	b8 ac 00             	mov    ax,0xac
     23c:	8c da                	mov    dx,ds
     23e:	52                   	push   dx
     23f:	50                   	push   ax
     240:	9a f4 03 40 05       	call   0x540:0x3f4
     245:	83 c4 04             	add    sp,0x4
     248:	b8 ff ff             	mov    ax,0xffff
     24b:	50                   	push   ax
     24c:	9a ff 01 40 05       	call   0x540:0x1ff
     251:	83 c4 02             	add    sp,0x2
     254:	8e 06 f6 05          	mov    es,WORD PTR ds:0x5f6
     258:	26 ff 36 02 00       	push   WORD PTR es:0x2
     25d:	26 ff 36 00 00       	push   WORD PTR es:0x0
     262:	9a 48 06 40 05       	call   0x540:0x648
     267:	83 c4 04             	add    sp,0x4
     26a:	8e 06 f6 05          	mov    es,WORD PTR ds:0x5f6
     26e:	26 ff 36 02 00       	push   WORD PTR es:0x2
     273:	26 ff 36 00 00       	push   WORD PTR es:0x0
     278:	b8 50 00             	mov    ax,0x50
     27b:	50                   	push   ax
     27c:	b8 50 00             	mov    ax,0x50
     27f:	f7 6e f8             	imul   WORD PTR [bp-0x8]
     282:	b9 4a 00             	mov    cx,0x4a
     285:	ba 38 07             	mov    dx,0x738
     288:	03 c8                	add    cx,ax
     28a:	52                   	push   dx
     28b:	51                   	push   cx
     28c:	9a ce 05 40 05       	call   0x540:0x5ce
     291:	83 c4 0a             	add    sp,0xa
     294:	3d 00 00             	cmp    ax,0x0
     297:	74 03                	je     0x29c
     299:	e9 08 00             	jmp    0x2a4
     29c:	83 fa 00             	cmp    dx,0x0
     29f:	75 03                	jne    0x2a4
     2a1:	e9 0b 00             	jmp    0x2af
     2a4:	83 46 f0 01          	add    WORD PTR [bp-0x10],0x1
     2a8:	83 56 f2 00          	adc    WORD PTR [bp-0xe],0x0
     2ac:	e9 bb ff             	jmp    0x26a
     2af:	8e 06 f6 05          	mov    es,WORD PTR ds:0x5f6
     2b3:	26 ff 36 02 00       	push   WORD PTR es:0x2
     2b8:	26 ff 36 00 00       	push   WORD PTR es:0x0
     2bd:	9a 48 06 40 05       	call   0x540:0x648
     2c2:	83 c4 04             	add    sp,0x4
     2c5:	b8 0c 00             	mov    ax,0xc
     2c8:	ba 38 07             	mov    dx,0x738
     2cb:	52                   	push   dx
     2cc:	50                   	push   ax
     2cd:	9a ba 03 28 01       	call   0x128:0x3ba
     2d2:	83 c4 04             	add    sp,0x4
     2d5:	b8 01 00             	mov    ax,0x1
     2d8:	50                   	push   ax
     2d9:	9a 1b 02 28 01       	call   0x128:0x21b
     2de:	83 c4 02             	add    sp,0x2
     2e1:	9a 54 0e 00 00       	call   0x0:0xe54
     2e6:	8b 46 f0             	mov    ax,WORD PTR [bp-0x10]
     2e9:	8b 56 f2             	mov    dx,WORD PTR [bp-0xe]
     2ec:	8e 06 f8 05          	mov    es,WORD PTR ds:0x5f8
     2f0:	26 a3 a8 14          	mov    es:0x14a8,ax
     2f4:	26 89 16 aa 14       	mov    WORD PTR es:0x14aa,dx
     2f9:	b8 14 00             	mov    ax,0x14
     2fc:	ba 00 00             	mov    dx,0x0
     2ff:	52                   	push   dx
     300:	50                   	push   ax
     301:	ff 76 f2             	push   WORD PTR [bp-0xe]
     304:	ff 76 f0             	push   WORD PTR [bp-0x10]
     307:	9a 68 07 40 05       	call   0x540:0x768
     30c:	b9 14 00             	mov    cx,0x14
     30f:	bb 00 00             	mov    bx,0x0
     312:	2b c8                	sub    cx,ax
     314:	1b da                	sbb    bx,dx
     316:	01 4e f0             	add    WORD PTR [bp-0x10],cx
     319:	11 5e f2             	adc    WORD PTR [bp-0xe],bx
     31c:	8e 06 f8 05          	mov    es,WORD PTR ds:0x5f8
     320:	26 ff 36 aa 14       	push   WORD PTR es:0x14aa
     325:	26 ff 36 a8 14       	push   WORD PTR es:0x14a8
     32a:	9a 10 11 00 00       	call   0x0:0x1110
     32f:	83 c4 04             	add    sp,0x4
     332:	8e 06 fa 05          	mov    es,WORD PTR ds:0x5fa
     336:	26 c7 06 04 00 00 00 	mov    WORD PTR es:0x4,0x0
     33d:	26 c7 06 06 00 00 00 	mov    WORD PTR es:0x6,0x0
     344:	b8 00 00             	mov    ax,0x0
     347:	ba 00 00             	mov    dx,0x0
     34a:	8e 06 fc 05          	mov    es,WORD PTR ds:0x5fc
     34e:	26 a3 ac 14          	mov    es:0x14ac,ax
     352:	26 89 16 ae 14       	mov    WORD PTR es:0x14ae,dx
     357:	8e 06 fa 05          	mov    es,WORD PTR ds:0x5fa
     35b:	26 c7 06 08 00 13 00 	mov    WORD PTR es:0x8,0x13
     362:	26 c7 06 0a 00 00 00 	mov    WORD PTR es:0xa,0x0
     369:	8e 06 fc 05          	mov    es,WORD PTR ds:0x5fc
     36d:	26 c7 06 b0 14 3b 00 	mov    WORD PTR es:0x14b0,0x3b
     374:	26 c7 06 b2 14 00 00 	mov    WORD PTR es:0x14b2,0x0
     37b:	8e 06 fc 05          	mov    es,WORD PTR ds:0x5fc
     37f:	26 ff 36 b2 14       	push   WORD PTR es:0x14b2
     384:	26 ff 36 b0 14       	push   WORD PTR es:0x14b0
     389:	8e 06 fc 05          	mov    es,WORD PTR ds:0x5fc
     38d:	26 ff 36 ae 14       	push   WORD PTR es:0x14ae
     392:	26 ff 36 ac 14       	push   WORD PTR es:0x14ac
     397:	9a 9c 0c 00 00       	call   0x0:0xc9c
     39c:	83 c4 08             	add    sp,0x8
     39f:	9a 7e 11 00 00       	call   0x0:0x117e
     3a4:	9a f6 04 40 05       	call   0x540:0x4f6
     3a9:	3d 00 00             	cmp    ax,0x0
     3ac:	75 03                	jne    0x3b1
     3ae:	e9 08 00             	jmp    0x3b9
     3b1:	9a 1c 05 40 05       	call   0x540:0x51c
     3b6:	e9 eb ff             	jmp    0x3a4
     3b9:	e9 92 08             	jmp    0xc4e
     3bc:	8e 06 fa 05          	mov    es,WORD PTR ds:0x5fa
     3c0:	26 ff 36 06 00       	push   WORD PTR es:0x6
     3c5:	26 ff 36 04 00       	push   WORD PTR es:0x4
     3ca:	9a e8 11 00 00       	call   0x0:0x11e8
     3cf:	83 c4 04             	add    sp,0x4
     3d2:	9a f6 04 40 05       	call   0x540:0x4f6
     3d7:	3d 00 00             	cmp    ax,0x0
     3da:	75 03                	jne    0x3df
     3dc:	e9 08 00             	jmp    0x3e7
     3df:	9a 1c 05 40 05       	call   0x540:0x51c
     3e4:	e9 eb ff             	jmp    0x3d2
     3e7:	83 7e f4 00          	cmp    WORD PTR [bp-0xc],0x0
     3eb:	75 03                	jne    0x3f0
     3ed:	e9 68 01             	jmp    0x558
     3f0:	b8 02 00             	mov    ax,0x2
     3f3:	50                   	push   ax
     3f4:	b8 01 00             	mov    ax,0x1
     3f7:	50                   	push   ax
     3f8:	9a b0 01 28 01       	call   0x128:0x1b0
     3fd:	83 c4 04             	add    sp,0x4
     400:	8e 06 fa 05          	mov    es,WORD PTR ds:0x5fa
     404:	26 a1 04 00          	mov    ax,es:0x4
     408:	26 8b 16 06 00       	mov    dx,WORD PTR es:0x6
     40d:	8e 06 fc 05          	mov    es,WORD PTR ds:0x5fc
     411:	26 2b 06 ac 14       	sub    ax,WORD PTR es:0x14ac
     416:	26 1b 16 ae 14       	sbb    dx,WORD PTR es:0x14ae
     41b:	05 13 00             	add    ax,0x13
     41e:	83 d2 00             	adc    dx,0x0
     421:	52                   	push   dx
     422:	50                   	push   ax
     423:	8e 06 fa 05          	mov    es,WORD PTR ds:0x5fa
     427:	26 a1 04 00          	mov    ax,es:0x4
     42b:	26 8b 16 06 00       	mov    dx,WORD PTR es:0x6
     430:	8e 06 fc 05          	mov    es,WORD PTR ds:0x5fc
     434:	26 2b 06 ac 14       	sub    ax,WORD PTR es:0x14ac
     439:	26 1b 16 ae 14       	sbb    dx,WORD PTR es:0x14ae
     43e:	52                   	push   dx
     43f:	50                   	push   ax
     440:	b8 bb 00             	mov    ax,0xbb
     443:	8c da                	mov    dx,ds
     445:	52                   	push   dx
     446:	50                   	push   ax
     447:	b8 30 00             	mov    ax,0x30
     44a:	ba 38 07             	mov    dx,0x738
     44d:	52                   	push   dx
     44e:	50                   	push   ax
     44f:	9a 8a 06 40 05       	call   0x540:0x68a
     454:	83 c4 10             	add    sp,0x10
     457:	b8 30 00             	mov    ax,0x30
     45a:	ba 38 07             	mov    dx,0x738
     45d:	52                   	push   dx
     45e:	50                   	push   ax
     45f:	9a 0a 00 28 01       	call   0x128:0xa
     464:	83 c4 04             	add    sp,0x4
     467:	b8 02 00             	mov    ax,0x2
     46a:	50                   	push   ax
     46b:	b8 19 00             	mov    ax,0x19
     46e:	50                   	push   ax
     46f:	9a b0 01 28 01       	call   0x128:0x1b0
     474:	83 c4 04             	add    sp,0x4
     477:	8e 06 fa 05          	mov    es,WORD PTR ds:0x5fa
     47b:	26 ff 36 0a 00       	push   WORD PTR es:0xa
     480:	26 ff 36 08 00       	push   WORD PTR es:0x8
     485:	8e 06 fa 05          	mov    es,WORD PTR ds:0x5fa
     489:	26 ff 36 06 00       	push   WORD PTR es:0x6
     48e:	26 ff 36 04 00       	push   WORD PTR es:0x4
     493:	b8 c7 00             	mov    ax,0xc7
     496:	8c da                	mov    dx,ds
     498:	52                   	push   dx
     499:	50                   	push   ax
     49a:	b8 30 00             	mov    ax,0x30
     49d:	ba 38 07             	mov    dx,0x738
     4a0:	52                   	push   dx
     4a1:	50                   	push   ax
     4a2:	9a 8a 06 40 05       	call   0x540:0x68a
     4a7:	83 c4 10             	add    sp,0x10
     4aa:	b8 30 00             	mov    ax,0x30
     4ad:	ba 38 07             	mov    dx,0x738
     4b0:	52                   	push   dx
     4b1:	50                   	push   ax
     4b2:	9a 0a 00 28 01       	call   0x128:0xa
     4b7:	83 c4 04             	add    sp,0x4
     4ba:	b8 3c 00             	mov    ax,0x3c
     4bd:	50                   	push   ax
     4be:	b8 01 00             	mov    ax,0x1
     4c1:	50                   	push   ax
     4c2:	9a b0 01 28 01       	call   0x128:0x1b0
     4c7:	83 c4 04             	add    sp,0x4
     4ca:	ff 76 f2             	push   WORD PTR [bp-0xe]
     4cd:	ff 76 f0             	push   WORD PTR [bp-0x10]
     4d0:	8e 06 f8 05          	mov    es,WORD PTR ds:0x5f8
     4d4:	26 ff 36 aa 14       	push   WORD PTR es:0x14aa
     4d9:	26 ff 36 a8 14       	push   WORD PTR es:0x14a8
     4de:	b8 dc 00             	mov    ax,0xdc
     4e1:	8c da                	mov    dx,ds
     4e3:	52                   	push   dx
     4e4:	50                   	push   ax
     4e5:	b8 30 00             	mov    ax,0x30
     4e8:	ba 38 07             	mov    dx,0x738
     4eb:	52                   	push   dx
     4ec:	50                   	push   ax
     4ed:	9a 8a 06 40 05       	call   0x540:0x68a
     4f2:	83 c4 10             	add    sp,0x10
     4f5:	b8 30 00             	mov    ax,0x30
     4f8:	ba 38 07             	mov    dx,0x738
     4fb:	52                   	push   dx
     4fc:	50                   	push   ax
     4fd:	9a 0a 00 28 01       	call   0x128:0xa
     502:	83 c4 04             	add    sp,0x4
     505:	b8 37 00             	mov    ax,0x37
     508:	50                   	push   ax
     509:	b8 19 00             	mov    ax,0x19
     50c:	50                   	push   ax
     50d:	9a b0 01 28 01       	call   0x128:0x1b0
     512:	83 c4 04             	add    sp,0x4
     515:	8e 06 fc 05          	mov    es,WORD PTR ds:0x5fc
     519:	26 ff 36 b2 14       	push   WORD PTR es:0x14b2
     51e:	26 ff 36 b0 14       	push   WORD PTR es:0x14b0
     523:	8e 06 fc 05          	mov    es,WORD PTR ds:0x5fc
     527:	26 ff 36 ae 14       	push   WORD PTR es:0x14ae
     52c:	26 ff 36 ac 14       	push   WORD PTR es:0x14ac
     531:	b8 ec 00             	mov    ax,0xec
     534:	8c da                	mov    dx,ds
     536:	52                   	push   dx
     537:	50                   	push   ax
     538:	b8 30 00             	mov    ax,0x30
     53b:	ba 38 07             	mov    dx,0x738
     53e:	52                   	push   dx
     53f:	50                   	push   ax
     540:	9a 8a 06 40 05       	call   0x540:0x68a
     545:	83 c4 10             	add    sp,0x10
     548:	b8 30 00             	mov    ax,0x30
     54b:	ba 38 07             	mov    dx,0x738
     54e:	52                   	push   dx
     54f:	50                   	push   ax
     550:	9a 0a 00 28 01       	call   0x128:0xa
     555:	83 c4 04             	add    sp,0x4
     558:	c7 46 fc ff ff       	mov    WORD PTR [bp-0x4],0xffff
     55d:	9a 1c 05 40 05       	call   0x540:0x51c
     562:	89 46 fc             	mov    WORD PTR [bp-0x4],ax
     565:	83 7e fc 00          	cmp    WORD PTR [bp-0x4],0x0
     569:	74 03                	je     0x56e
     56b:	e9 0b 00             	jmp    0x579
     56e:	9a 1c 05 40 05       	call   0x540:0x51c
     573:	05 f4 01             	add    ax,0x1f4
     576:	89 46 fc             	mov    WORD PTR [bp-0x4],ax
     579:	8b 46 fc             	mov    ax,WORD PTR [bp-0x4]
     57c:	e9 a4 06             	jmp    0xc23
     57f:	c7 46 fa 01 00       	mov    WORD PTR [bp-0x6],0x1
     584:	e9 c7 06             	jmp    0xc4e
     587:	8e 06 fa 05          	mov    es,WORD PTR ds:0x5fa
     58b:	26 83 3e 04 00 00    	cmp    WORD PTR es:0x4,0x0
     591:	74 03                	je     0x596
     593:	e9 0e 00             	jmp    0x5a4
     596:	26 83 3e 06 00 00    	cmp    WORD PTR es:0x6,0x0
     59c:	74 03                	je     0x5a1
     59e:	e9 03 00             	jmp    0x5a4
     5a1:	e9 aa 06             	jmp    0xc4e
     5a4:	8e 06 fa 05          	mov    es,WORD PTR ds:0x5fa
     5a8:	26 83 2e 04 00 01    	sub    WORD PTR es:0x4,0x1
     5ae:	26 83 1e 06 00 00    	sbb    WORD PTR es:0x6,0x0
     5b4:	8e 06 fa 05          	mov    es,WORD PTR ds:0x5fa
     5b8:	26 83 2e 08 00 01    	sub    WORD PTR es:0x8,0x1
     5be:	26 83 1e 0a 00 00    	sbb    WORD PTR es:0xa,0x0
     5c4:	8e 06 fc 05          	mov    es,WORD PTR ds:0x5fc
     5c8:	26 a1 ac 14          	mov    ax,es:0x14ac
     5cc:	26 8b 16 ae 14       	mov    dx,WORD PTR es:0x14ae
     5d1:	8e 06 fa 05          	mov    es,WORD PTR ds:0x5fa
     5d5:	26 39 06 04 00       	cmp    WORD PTR es:0x4,ax
     5da:	74 03                	je     0x5df
     5dc:	e9 ab 00             	jmp    0x68a
     5df:	26 39 16 06 00       	cmp    WORD PTR es:0x6,dx
     5e4:	74 03                	je     0x5e9
     5e6:	e9 a1 00             	jmp    0x68a
     5e9:	8e 06 fc 05          	mov    es,WORD PTR ds:0x5fc
     5ed:	26 83 3e ac 14 00    	cmp    WORD PTR es:0x14ac,0x0
     5f3:	74 03                	je     0x5f8
     5f5:	e9 0b 00             	jmp    0x603
     5f8:	26 83 3e ae 14 00    	cmp    WORD PTR es:0x14ae,0x0
     5fe:	75 03                	jne    0x603
     600:	e9 87 00             	jmp    0x68a
     603:	8e 06 fc 05          	mov    es,WORD PTR ds:0x5fc
     607:	26 83 2e b0 14 14    	sub    WORD PTR es:0x14b0,0x14
     60d:	26 83 1e b2 14 00    	sbb    WORD PTR es:0x14b2,0x0
     613:	8e 06 fc 05          	mov    es,WORD PTR ds:0x5fc
     617:	26 83 2e ac 14 14    	sub    WORD PTR es:0x14ac,0x14
     61d:	26 83 1e ae 14 00    	sbb    WORD PTR es:0x14ae,0x0
     623:	8e 06 fc 05          	mov    es,WORD PTR ds:0x5fc
     627:	26 83 3e ae 14 00    	cmp    WORD PTR es:0x14ae,0x0
     62d:	7e 03                	jle    0x632
     62f:	e9 34 00             	jmp    0x666
     632:	7d 03                	jge    0x637
     634:	e9 0b 00             	jmp    0x642
     637:	26 83 3e ac 14 00    	cmp    WORD PTR es:0x14ac,0x0
     63d:	72 03                	jb     0x642
     63f:	e9 24 00             	jmp    0x666
     642:	8e 06 fc 05          	mov    es,WORD PTR ds:0x5fc
     646:	26 c7 06 ac 14 00 00 	mov    WORD PTR es:0x14ac,0x0
     64d:	26 c7 06 ae 14 00 00 	mov    WORD PTR es:0x14ae,0x0
     654:	8e 06 fc 05          	mov    es,WORD PTR ds:0x5fc
     658:	26 c7 06 b0 14 3b 00 	mov    WORD PTR es:0x14b0,0x3b
     65f:	26 c7 06 b2 14 00 00 	mov    WORD PTR es:0x14b2,0x0
     666:	8e 06 fc 05          	mov    es,WORD PTR ds:0x5fc
     66a:	26 ff 36 b2 14       	push   WORD PTR es:0x14b2
     66f:	26 ff 36 b0 14       	push   WORD PTR es:0x14b0
     674:	8e 06 fc 05          	mov    es,WORD PTR ds:0x5fc
     678:	26 ff 36 ae 14       	push   WORD PTR es:0x14ae
     67d:	26 ff 36 ac 14       	push   WORD PTR es:0x14ac
     682:	9a 9c 0c 00 00       	call   0x0:0xc9c
     687:	83 c4 08             	add    sp,0x8
     68a:	b8 50 00             	mov    ax,0x50
     68d:	50                   	push   ax
     68e:	b8 17 00             	mov    ax,0x17
     691:	50                   	push   ax
     692:	b8 01 00             	mov    ax,0x1
     695:	50                   	push   ax
     696:	b8 03 00             	mov    ax,0x3
     699:	50                   	push   ax
     69a:	9a d6 04 28 01       	call   0x128:0x4d6
     69f:	83 c4 08             	add    sp,0x8
     6a2:	b8 ff ff             	mov    ax,0xffff
     6a5:	50                   	push   ax
     6a6:	9a 60 05 28 01       	call   0x128:0x560
     6ab:	83 c4 02             	add    sp,0x2
     6ae:	b8 50 00             	mov    ax,0x50
     6b1:	50                   	push   ax
     6b2:	b8 19 00             	mov    ax,0x19
     6b5:	50                   	push   ax
     6b6:	b8 01 00             	mov    ax,0x1
     6b9:	50                   	push   ax
     6ba:	b8 01 00             	mov    ax,0x1
     6bd:	50                   	push   ax
     6be:	9a d6 04 28 01       	call   0x128:0x4d6
     6c3:	83 c4 08             	add    sp,0x8
     6c6:	b8 01 00             	mov    ax,0x1
     6c9:	50                   	push   ax
     6ca:	b8 03 00             	mov    ax,0x3
     6cd:	50                   	push   ax
     6ce:	9a b0 01 28 01       	call   0x128:0x1b0
     6d3:	83 c4 04             	add    sp,0x4
     6d6:	b8 50 00             	mov    ax,0x50
     6d9:	ba 00 00             	mov    dx,0x0
     6dc:	52                   	push   dx
     6dd:	50                   	push   ax
     6de:	8e 06 fa 05          	mov    es,WORD PTR ds:0x5fa
     6e2:	26 a1 04 00          	mov    ax,es:0x4
     6e6:	26 8b 16 06 00       	mov    dx,WORD PTR es:0x6
     6eb:	8e 06 fc 05          	mov    es,WORD PTR ds:0x5fc
     6ef:	26 2b 06 ac 14       	sub    ax,WORD PTR es:0x14ac
     6f4:	26 1b 16 ae 14       	sbb    dx,WORD PTR es:0x14ae
     6f9:	52                   	push   dx
     6fa:	50                   	push   ax
     6fb:	9a 36 07 40 05       	call   0x540:0x736
     700:	b9 4a 00             	mov    cx,0x4a
     703:	ba 38 07             	mov    dx,0x738
     706:	03 c8                	add    cx,ax
     708:	52                   	push   dx
     709:	51                   	push   cx
     70a:	9a 0a 00 28 01       	call   0x128:0xa
     70f:	83 c4 04             	add    sp,0x4
     712:	e9 39 05             	jmp    0xc4e
     715:	8b 46 f0             	mov    ax,WORD PTR [bp-0x10]
     718:	8b 56 f2             	mov    dx,WORD PTR [bp-0xe]
     71b:	8e 06 fa 05          	mov    es,WORD PTR ds:0x5fa
     71f:	26 39 06 08 00       	cmp    WORD PTR es:0x8,ax
     724:	74 03                	je     0x729
     726:	e9 0d 00             	jmp    0x736
     729:	26 39 16 0a 00       	cmp    WORD PTR es:0xa,dx
     72e:	74 03                	je     0x733
     730:	e9 03 00             	jmp    0x736
     733:	e9 18 05             	jmp    0xc4e
     736:	8e 06 fa 05          	mov    es,WORD PTR ds:0x5fa
     73a:	26 83 06 04 00 01    	add    WORD PTR es:0x4,0x1
     740:	26 83 16 06 00 00    	adc    WORD PTR es:0x6,0x0
     746:	8e 06 fa 05          	mov    es,WORD PTR ds:0x5fa
     74a:	26 83 06 08 00 01    	add    WORD PTR es:0x8,0x1
     750:	26 83 16 0a 00 00    	adc    WORD PTR es:0xa,0x0
     756:	8e 06 fc 05          	mov    es,WORD PTR ds:0x5fc
     75a:	26 a1 b0 14          	mov    ax,es:0x14b0
     75e:	26 8b 16 b2 14       	mov    dx,WORD PTR es:0x14b2
     763:	8e 06 fa 05          	mov    es,WORD PTR ds:0x5fa
     767:	26 39 06 08 00       	cmp    WORD PTR es:0x8,ax
     76c:	74 03                	je     0x771
     76e:	e9 bb 00             	jmp    0x82c
     771:	26 39 16 0a 00       	cmp    WORD PTR es:0xa,dx
     776:	74 03                	je     0x77b
     778:	e9 b1 00             	jmp    0x82c
     77b:	8b 46 f0             	mov    ax,WORD PTR [bp-0x10]
     77e:	8b 56 f2             	mov    dx,WORD PTR [bp-0xe]
     781:	8e 06 fc 05          	mov    es,WORD PTR ds:0x5fc
     785:	26 39 06 b0 14       	cmp    WORD PTR es:0x14b0,ax
     78a:	74 03                	je     0x78f
     78c:	e9 0a 00             	jmp    0x799
     78f:	26 39 16 b2 14       	cmp    WORD PTR es:0x14b2,dx
     794:	75 03                	jne    0x799
     796:	e9 93 00             	jmp    0x82c
     799:	8e 06 fc 05          	mov    es,WORD PTR ds:0x5fc
     79d:	26 83 06 b0 14 14    	add    WORD PTR es:0x14b0,0x14
     7a3:	26 83 16 b2 14 00    	adc    WORD PTR es:0x14b2,0x0
     7a9:	8e 06 fc 05          	mov    es,WORD PTR ds:0x5fc
     7ad:	26 83 06 ac 14 14    	add    WORD PTR es:0x14ac,0x14
     7b3:	26 83 16 ae 14 00    	adc    WORD PTR es:0x14ae,0x0
     7b9:	8b 46 f0             	mov    ax,WORD PTR [bp-0x10]
     7bc:	8b 56 f2             	mov    dx,WORD PTR [bp-0xe]
     7bf:	8e 06 fc 05          	mov    es,WORD PTR ds:0x5fc
     7c3:	26 39 16 b2 14       	cmp    WORD PTR es:0x14b2,dx
     7c8:	7d 03                	jge    0x7cd
     7ca:	e9 3b 00             	jmp    0x808
     7cd:	7e 03                	jle    0x7d2
     7cf:	e9 0a 00             	jmp    0x7dc
     7d2:	26 39 06 b0 14       	cmp    WORD PTR es:0x14b0,ax
     7d7:	77 03                	ja     0x7dc
     7d9:	e9 2c 00             	jmp    0x808
     7dc:	8b 46 f0             	mov    ax,WORD PTR [bp-0x10]
     7df:	8b 56 f2             	mov    dx,WORD PTR [bp-0xe]
     7e2:	8e 06 fc 05          	mov    es,WORD PTR ds:0x5fc
     7e6:	26 a3 b0 14          	mov    es:0x14b0,ax
     7ea:	26 89 16 b2 14       	mov    WORD PTR es:0x14b2,dx
     7ef:	8b 46 f0             	mov    ax,WORD PTR [bp-0x10]
     7f2:	8b 56 f2             	mov    dx,WORD PTR [bp-0xe]
     7f5:	05 c5 ff             	add    ax,0xffc5
     7f8:	83 d2 ff             	adc    dx,0xffff
     7fb:	8e 06 fc 05          	mov    es,WORD PTR ds:0x5fc
     7ff:	26 a3 ac 14          	mov    es:0x14ac,ax
     803:	26 89 16 ae 14       	mov    WORD PTR es:0x14ae,dx
     808:	8e 06 fc 05          	mov    es,WORD PTR ds:0x5fc
     80c:	26 ff 36 b2 14       	push   WORD PTR es:0x14b2
     811:	26 ff 36 b0 14       	push   WORD PTR es:0x14b0
     816:	8e 06 fc 05          	mov    es,WORD PTR ds:0x5fc
     81a:	26 ff 36 ae 14       	push   WORD PTR es:0x14ae
     81f:	26 ff 36 ac 14       	push   WORD PTR es:0x14ac
     824:	9a 9c 0c 00 00       	call   0x0:0xc9c
     829:	83 c4 08             	add    sp,0x8
     82c:	b8 50 00             	mov    ax,0x50
     82f:	50                   	push   ax
     830:	b8 17 00             	mov    ax,0x17
     833:	50                   	push   ax
     834:	b8 01 00             	mov    ax,0x1
     837:	50                   	push   ax
     838:	b8 03 00             	mov    ax,0x3
     83b:	50                   	push   ax
     83c:	9a d6 04 28 01       	call   0x128:0x4d6
     841:	83 c4 08             	add    sp,0x8
     844:	b8 01 00             	mov    ax,0x1
     847:	50                   	push   ax
     848:	9a 60 05 28 01       	call   0x128:0x560
     84d:	83 c4 02             	add    sp,0x2
     850:	b8 50 00             	mov    ax,0x50
     853:	50                   	push   ax
     854:	b8 19 00             	mov    ax,0x19
     857:	50                   	push   ax
     858:	b8 01 00             	mov    ax,0x1
     85b:	50                   	push   ax
     85c:	b8 01 00             	mov    ax,0x1
     85f:	50                   	push   ax
     860:	9a d6 04 28 01       	call   0x128:0x4d6
     865:	83 c4 08             	add    sp,0x8
     868:	b8 01 00             	mov    ax,0x1
     86b:	50                   	push   ax
     86c:	b8 17 00             	mov    ax,0x17
     86f:	50                   	push   ax
     870:	9a b0 01 28 01       	call   0x128:0x1b0
     875:	83 c4 04             	add    sp,0x4
     878:	b8 50 00             	mov    ax,0x50
     87b:	ba 00 00             	mov    dx,0x0
     87e:	52                   	push   dx
     87f:	50                   	push   ax
     880:	8e 06 fa 05          	mov    es,WORD PTR ds:0x5fa
     884:	26 a1 04 00          	mov    ax,es:0x4
     888:	26 8b 16 06 00       	mov    dx,WORD PTR es:0x6
     88d:	8e 06 fc 05          	mov    es,WORD PTR ds:0x5fc
     891:	26 2b 06 ac 14       	sub    ax,WORD PTR es:0x14ac
     896:	26 1b 16 ae 14       	sbb    dx,WORD PTR es:0x14ae
     89b:	05 14 00             	add    ax,0x14
     89e:	83 d2 00             	adc    dx,0x0
     8a1:	52                   	push   dx
     8a2:	50                   	push   ax
     8a3:	9a 36 07 40 05       	call   0x540:0x736
     8a8:	b9 4a 00             	mov    cx,0x4a
     8ab:	ba 38 07             	mov    dx,0x738
     8ae:	03 c8                	add    cx,ax
     8b0:	52                   	push   dx
     8b1:	51                   	push   cx
     8b2:	9a 0a 00 28 01       	call   0x128:0xa
     8b7:	83 c4 04             	add    sp,0x4
     8ba:	e9 91 03             	jmp    0xc4e
     8bd:	c7 46 f8 00 00       	mov    WORD PTR [bp-0x8],0x0
     8c2:	e9 8f 01             	jmp    0xa54
     8c5:	8e 06 fa 05          	mov    es,WORD PTR ds:0x5fa
     8c9:	26 83 3e 04 00 00    	cmp    WORD PTR es:0x4,0x0
     8cf:	74 03                	je     0x8d4
     8d1:	e9 0e 00             	jmp    0x8e2
     8d4:	26 83 3e 06 00 00    	cmp    WORD PTR es:0x6,0x0
     8da:	74 03                	je     0x8df
     8dc:	e9 03 00             	jmp    0x8e2
     8df:	e9 7b 01             	jmp    0xa5d
     8e2:	8e 06 fa 05          	mov    es,WORD PTR ds:0x5fa
     8e6:	26 83 2e 04 00 01    	sub    WORD PTR es:0x4,0x1
     8ec:	26 83 1e 06 00 00    	sbb    WORD PTR es:0x6,0x0
     8f2:	8e 06 fa 05          	mov    es,WORD PTR ds:0x5fa
     8f6:	26 83 2e 08 00 01    	sub    WORD PTR es:0x8,0x1
     8fc:	26 83 1e 0a 00 00    	sbb    WORD PTR es:0xa,0x0
     902:	8e 06 fc 05          	mov    es,WORD PTR ds:0x5fc
     906:	26 a1 ac 14          	mov    ax,es:0x14ac
     90a:	26 8b 16 ae 14       	mov    dx,WORD PTR es:0x14ae
     90f:	8e 06 fa 05          	mov    es,WORD PTR ds:0x5fa
     913:	26 39 06 04 00       	cmp    WORD PTR es:0x4,ax
     918:	74 03                	je     0x91d
     91a:	e9 ab 00             	jmp    0x9c8
     91d:	26 39 16 06 00       	cmp    WORD PTR es:0x6,dx
     922:	74 03                	je     0x927
     924:	e9 a1 00             	jmp    0x9c8
     927:	8e 06 fc 05          	mov    es,WORD PTR ds:0x5fc
     92b:	26 83 3e ac 14 00    	cmp    WORD PTR es:0x14ac,0x0
     931:	74 03                	je     0x936
     933:	e9 0b 00             	jmp    0x941
     936:	26 83 3e ae 14 00    	cmp    WORD PTR es:0x14ae,0x0
     93c:	75 03                	jne    0x941
     93e:	e9 87 00             	jmp    0x9c8
     941:	8e 06 fc 05          	mov    es,WORD PTR ds:0x5fc
     945:	26 83 2e b0 14 14    	sub    WORD PTR es:0x14b0,0x14
     94b:	26 83 1e b2 14 00    	sbb    WORD PTR es:0x14b2,0x0
     951:	8e 06 fc 05          	mov    es,WORD PTR ds:0x5fc
     955:	26 83 2e ac 14 14    	sub    WORD PTR es:0x14ac,0x14
     95b:	26 83 1e ae 14 00    	sbb    WORD PTR es:0x14ae,0x0
     961:	8e 06 fc 05          	mov    es,WORD PTR ds:0x5fc
     965:	26 83 3e ae 14 00    	cmp    WORD PTR es:0x14ae,0x0
     96b:	7e 03                	jle    0x970
     96d:	e9 34 00             	jmp    0x9a4
     970:	7d 03                	jge    0x975
     972:	e9 0b 00             	jmp    0x980
     975:	26 83 3e ac 14 00    	cmp    WORD PTR es:0x14ac,0x0
     97b:	72 03                	jb     0x980
     97d:	e9 24 00             	jmp    0x9a4
     980:	8e 06 fc 05          	mov    es,WORD PTR ds:0x5fc
     984:	26 c7 06 ac 14 00 00 	mov    WORD PTR es:0x14ac,0x0
     98b:	26 c7 06 ae 14 00 00 	mov    WORD PTR es:0x14ae,0x0
     992:	8e 06 fc 05          	mov    es,WORD PTR ds:0x5fc
     996:	26 c7 06 b0 14 3b 00 	mov    WORD PTR es:0x14b0,0x3b
     99d:	26 c7 06 b2 14 00 00 	mov    WORD PTR es:0x14b2,0x0
     9a4:	8e 06 fc 05          	mov    es,WORD PTR ds:0x5fc
     9a8:	26 ff 36 b2 14       	push   WORD PTR es:0x14b2
     9ad:	26 ff 36 b0 14       	push   WORD PTR es:0x14b0
     9b2:	8e 06 fc 05          	mov    es,WORD PTR ds:0x5fc
     9b6:	26 ff 36 ae 14       	push   WORD PTR es:0x14ae
     9bb:	26 ff 36 ac 14       	push   WORD PTR es:0x14ac
     9c0:	9a 9c 0c 00 00       	call   0x0:0xc9c
     9c5:	83 c4 08             	add    sp,0x8
     9c8:	b8 50 00             	mov    ax,0x50
     9cb:	50                   	push   ax
     9cc:	b8 17 00             	mov    ax,0x17
     9cf:	50                   	push   ax
     9d0:	b8 01 00             	mov    ax,0x1
     9d3:	50                   	push   ax
     9d4:	b8 03 00             	mov    ax,0x3
     9d7:	50                   	push   ax
     9d8:	9a d6 04 28 01       	call   0x128:0x4d6
     9dd:	83 c4 08             	add    sp,0x8
     9e0:	b8 ff ff             	mov    ax,0xffff
     9e3:	50                   	push   ax
     9e4:	9a 60 05 28 01       	call   0x128:0x560
     9e9:	83 c4 02             	add    sp,0x2
     9ec:	b8 50 00             	mov    ax,0x50
     9ef:	50                   	push   ax
     9f0:	b8 19 00             	mov    ax,0x19
     9f3:	50                   	push   ax
     9f4:	b8 01 00             	mov    ax,0x1
     9f7:	50                   	push   ax
     9f8:	b8 01 00             	mov    ax,0x1
     9fb:	50                   	push   ax
     9fc:	9a d6 04 28 01       	call   0x128:0x4d6
     a01:	83 c4 08             	add    sp,0x8
     a04:	b8 01 00             	mov    ax,0x1
     a07:	50                   	push   ax
     a08:	b8 03 00             	mov    ax,0x3
     a0b:	50                   	push   ax
     a0c:	9a b0 01 28 01       	call   0x128:0x1b0
     a11:	83 c4 04             	add    sp,0x4
     a14:	b8 50 00             	mov    ax,0x50
     a17:	ba 00 00             	mov    dx,0x0
     a1a:	52                   	push   dx
     a1b:	50                   	push   ax
     a1c:	8e 06 fa 05          	mov    es,WORD PTR ds:0x5fa
     a20:	26 a1 04 00          	mov    ax,es:0x4
     a24:	26 8b 16 06 00       	mov    dx,WORD PTR es:0x6
     a29:	8e 06 fc 05          	mov    es,WORD PTR ds:0x5fc
     a2d:	26 2b 06 ac 14       	sub    ax,WORD PTR es:0x14ac
     a32:	26 1b 16 ae 14       	sbb    dx,WORD PTR es:0x14ae
     a37:	52                   	push   dx
     a38:	50                   	push   ax
     a39:	9a 36 07 40 05       	call   0x540:0x736
     a3e:	b9 4a 00             	mov    cx,0x4a
     a41:	ba 38 07             	mov    dx,0x738
     a44:	03 c8                	add    cx,ax
     a46:	52                   	push   dx
     a47:	51                   	push   cx
     a48:	9a 0a 00 28 01       	call   0x128:0xa
     a4d:	83 c4 04             	add    sp,0x4
     a50:	83 46 f8 01          	add    WORD PTR [bp-0x8],0x1
     a54:	83 7e f8 14          	cmp    WORD PTR [bp-0x8],0x14
     a58:	7d 03                	jge    0xa5d
     a5a:	e9 68 fe             	jmp    0x8c5
     a5d:	e9 ee 01             	jmp    0xc4e
     a60:	c7 46 f8 00 00       	mov    WORD PTR [bp-0x8],0x0
     a65:	e9 a9 01             	jmp    0xc11
     a68:	8b 46 f0             	mov    ax,WORD PTR [bp-0x10]
     a6b:	8b 56 f2             	mov    dx,WORD PTR [bp-0xe]
     a6e:	8e 06 fa 05          	mov    es,WORD PTR ds:0x5fa
     a72:	26 39 06 08 00       	cmp    WORD PTR es:0x8,ax
     a77:	74 03                	je     0xa7c
     a79:	e9 0d 00             	jmp    0xa89
     a7c:	26 39 16 0a 00       	cmp    WORD PTR es:0xa,dx
     a81:	74 03                	je     0xa86
     a83:	e9 03 00             	jmp    0xa89
     a86:	e9 91 01             	jmp    0xc1a
     a89:	8e 06 fa 05          	mov    es,WORD PTR ds:0x5fa
     a8d:	26 83 06 04 00 01    	add    WORD PTR es:0x4,0x1
     a93:	26 83 16 06 00 00    	adc    WORD PTR es:0x6,0x0
     a99:	8e 06 fa 05          	mov    es,WORD PTR ds:0x5fa
     a9d:	26 83 06 08 00 01    	add    WORD PTR es:0x8,0x1
     aa3:	26 83 16 0a 00 00    	adc    WORD PTR es:0xa,0x0
     aa9:	8e 06 fc 05          	mov    es,WORD PTR ds:0x5fc
     aad:	26 a1 b0 14          	mov    ax,es:0x14b0
     ab1:	26 8b 16 b2 14       	mov    dx,WORD PTR es:0x14b2
     ab6:	8e 06 fa 05          	mov    es,WORD PTR ds:0x5fa
     aba:	26 39 06 08 00       	cmp    WORD PTR es:0x8,ax
     abf:	74 03                	je     0xac4
     ac1:	e9 bb 00             	jmp    0xb7f
     ac4:	26 39 16 0a 00       	cmp    WORD PTR es:0xa,dx
     ac9:	74 03                	je     0xace
     acb:	e9 b1 00             	jmp    0xb7f
     ace:	8b 46 f0             	mov    ax,WORD PTR [bp-0x10]
     ad1:	8b 56 f2             	mov    dx,WORD PTR [bp-0xe]
     ad4:	8e 06 fc 05          	mov    es,WORD PTR ds:0x5fc
     ad8:	26 39 06 b0 14       	cmp    WORD PTR es:0x14b0,ax
     add:	74 03                	je     0xae2
     adf:	e9 0a 00             	jmp    0xaec
     ae2:	26 39 16 b2 14       	cmp    WORD PTR es:0x14b2,dx
     ae7:	75 03                	jne    0xaec
     ae9:	e9 93 00             	jmp    0xb7f
     aec:	8e 06 fc 05          	mov    es,WORD PTR ds:0x5fc
     af0:	26 83 06 b0 14 14    	add    WORD PTR es:0x14b0,0x14
     af6:	26 83 16 b2 14 00    	adc    WORD PTR es:0x14b2,0x0
     afc:	8e 06 fc 05          	mov    es,WORD PTR ds:0x5fc
     b00:	26 83 06 ac 14 14    	add    WORD PTR es:0x14ac,0x14
     b06:	26 83 16 ae 14 00    	adc    WORD PTR es:0x14ae,0x0
     b0c:	8b 46 f0             	mov    ax,WORD PTR [bp-0x10]
     b0f:	8b 56 f2             	mov    dx,WORD PTR [bp-0xe]
     b12:	8e 06 fc 05          	mov    es,WORD PTR ds:0x5fc
     b16:	26 39 16 b2 14       	cmp    WORD PTR es:0x14b2,dx
     b1b:	7d 03                	jge    0xb20
     b1d:	e9 3b 00             	jmp    0xb5b
     b20:	7e 03                	jle    0xb25
     b22:	e9 0a 00             	jmp    0xb2f
     b25:	26 39 06 b0 14       	cmp    WORD PTR es:0x14b0,ax
     b2a:	77 03                	ja     0xb2f
     b2c:	e9 2c 00             	jmp    0xb5b
     b2f:	8b 46 f0             	mov    ax,WORD PTR [bp-0x10]
     b32:	8b 56 f2             	mov    dx,WORD PTR [bp-0xe]
     b35:	8e 06 fc 05          	mov    es,WORD PTR ds:0x5fc
     b39:	26 a3 b0 14          	mov    es:0x14b0,ax
     b3d:	26 89 16 b2 14       	mov    WORD PTR es:0x14b2,dx
     b42:	8b 46 f0             	mov    ax,WORD PTR [bp-0x10]
     b45:	8b 56 f2             	mov    dx,WORD PTR [bp-0xe]
     b48:	05 c5 ff             	add    ax,0xffc5
     b4b:	83 d2 ff             	adc    dx,0xffff
     b4e:	8e 06 fc 05          	mov    es,WORD PTR ds:0x5fc
     b52:	26 a3 ac 14          	mov    es:0x14ac,ax
     b56:	26 89 16 ae 14       	mov    WORD PTR es:0x14ae,dx
     b5b:	8e 06 fc 05          	mov    es,WORD PTR ds:0x5fc
     b5f:	26 ff 36 b2 14       	push   WORD PTR es:0x14b2
     b64:	26 ff 36 b0 14       	push   WORD PTR es:0x14b0
     b69:	8e 06 fc 05          	mov    es,WORD PTR ds:0x5fc
     b6d:	26 ff 36 ae 14       	push   WORD PTR es:0x14ae
     b72:	26 ff 36 ac 14       	push   WORD PTR es:0x14ac
     b77:	9a 9c 0c 00 00       	call   0x0:0xc9c
     b7c:	83 c4 08             	add    sp,0x8
     b7f:	b8 50 00             	mov    ax,0x50
     b82:	50                   	push   ax
     b83:	b8 17 00             	mov    ax,0x17
     b86:	50                   	push   ax
     b87:	b8 01 00             	mov    ax,0x1
     b8a:	50                   	push   ax
     b8b:	b8 03 00             	mov    ax,0x3
     b8e:	50                   	push   ax
     b8f:	9a d6 04 28 01       	call   0x128:0x4d6
     b94:	83 c4 08             	add    sp,0x8
     b97:	b8 01 00             	mov    ax,0x1
     b9a:	50                   	push   ax
     b9b:	9a 60 05 28 01       	call   0x128:0x560
     ba0:	83 c4 02             	add    sp,0x2
     ba3:	b8 50 00             	mov    ax,0x50
     ba6:	50                   	push   ax
     ba7:	b8 19 00             	mov    ax,0x19
     baa:	50                   	push   ax
     bab:	b8 01 00             	mov    ax,0x1
     bae:	50                   	push   ax
     baf:	b8 01 00             	mov    ax,0x1
     bb2:	50                   	push   ax
     bb3:	9a d6 04 28 01       	call   0x128:0x4d6
     bb8:	83 c4 08             	add    sp,0x8
     bbb:	b8 01 00             	mov    ax,0x1
     bbe:	50                   	push   ax
     bbf:	b8 17 00             	mov    ax,0x17
     bc2:	50                   	push   ax
     bc3:	9a b0 01 28 01       	call   0x128:0x1b0
     bc8:	83 c4 04             	add    sp,0x4
     bcb:	b8 50 00             	mov    ax,0x50
     bce:	ba 00 00             	mov    dx,0x0
     bd1:	52                   	push   dx
     bd2:	50                   	push   ax
     bd3:	8e 06 fa 05          	mov    es,WORD PTR ds:0x5fa
     bd7:	26 a1 04 00          	mov    ax,es:0x4
     bdb:	26 8b 16 06 00       	mov    dx,WORD PTR es:0x6
     be0:	8e 06 fc 05          	mov    es,WORD PTR ds:0x5fc
     be4:	26 2b 06 ac 14       	sub    ax,WORD PTR es:0x14ac
     be9:	26 1b 16 ae 14       	sbb    dx,WORD PTR es:0x14ae
     bee:	05 14 00             	add    ax,0x14
     bf1:	83 d2 00             	adc    dx,0x0
     bf4:	52                   	push   dx
     bf5:	50                   	push   ax
     bf6:	9a 36 07 40 05       	call   0x540:0x736
     bfb:	b9 4a 00             	mov    cx,0x4a
     bfe:	ba 38 07             	mov    dx,0x738
     c01:	03 c8                	add    cx,ax
     c03:	52                   	push   dx
     c04:	51                   	push   cx
     c05:	9a 0a 00 28 01       	call   0x128:0xa
     c0a:	83 c4 04             	add    sp,0x4
     c0d:	83 46 f8 01          	add    WORD PTR [bp-0x8],0x1
     c11:	83 7e f8 14          	cmp    WORD PTR [bp-0x8],0x14
     c15:	7d 03                	jge    0xc1a
     c17:	e9 4e fe             	jmp    0xa68
     c1a:	e9 31 00             	jmp    0xc4e
     c1d:	e9 2e 00             	jmp    0xc4e
     c20:	e9 2b 00             	jmp    0xc4e
     c23:	3d 1b 00             	cmp    ax,0x1b
     c26:	75 03                	jne    0xc2b
     c28:	e9 54 f9             	jmp    0x57f
     c2b:	3d 3c 02             	cmp    ax,0x23c
     c2e:	75 03                	jne    0xc33
     c30:	e9 54 f9             	jmp    0x587
     c33:	3d 3d 02             	cmp    ax,0x23d
     c36:	75 03                	jne    0xc3b
     c38:	e9 82 fc             	jmp    0x8bd
     c3b:	3d 44 02             	cmp    ax,0x244
     c3e:	75 03                	jne    0xc43
     c40:	e9 d2 fa             	jmp    0x715
     c43:	3d 45 02             	cmp    ax,0x245
     c46:	75 03                	jne    0xc4b
     c48:	e9 15 fe             	jmp    0xa60
     c4b:	e9 cf ff             	jmp    0xc1d
     c4e:	83 7e fa 00          	cmp    WORD PTR [bp-0x6],0x0
     c52:	75 03                	jne    0xc57
     c54:	e9 65 f7             	jmp    0x3bc
     c57:	8e 06 f6 05          	mov    es,WORD PTR ds:0x5f6
     c5b:	26 ff 36 02 00       	push   WORD PTR es:0x2
     c60:	26 ff 36 00 00       	push   WORD PTR es:0x0
     c65:	9a d6 02 40 05       	call   0x540:0x2d6
     c6a:	83 c4 04             	add    sp,0x4
     c6d:	b8 00 00             	mov    ax,0x0
     c70:	50                   	push   ax
     c71:	9a 08 0e 00 00       	call   0x0:0xe08
     c76:	83 c4 02             	add    sp,0x2
     c79:	8e 06 fe 05          	mov    es,WORD PTR ds:0x5fe
     c7d:	26 ff 36 1a 00       	push   WORD PTR es:0x1a
     c82:	9a 1b 02 28 01       	call   0x128:0x21b
     c87:	83 c4 02             	add    sp,0x2
     c8a:	b8 07 07             	mov    ax,0x707
     c8d:	50                   	push   ax
     c8e:	9a cd 05 28 01       	call   0x128:0x5cd
     c93:	83 c4 02             	add    sp,0x2
     c96:	5f                   	pop    di
     c97:	5e                   	pop    si
     c98:	8b e5                	mov    sp,bp
     c9a:	5d                   	pop    bp
     c9b:	cb                   	retf
     c9c:	55                   	push   bp
     c9d:	8b ec                	mov    bp,sp
     c9f:	b8 08 00             	mov    ax,0x8
     ca2:	9a b2 02 40 05       	call   0x540:0x2b2
     ca7:	56                   	push   si
     ca8:	57                   	push   di
     ca9:	8e 06 f6 05          	mov    es,WORD PTR ds:0x5f6
     cad:	26 ff 36 02 00       	push   WORD PTR es:0x2
     cb2:	26 ff 36 00 00       	push   WORD PTR es:0x0
     cb7:	9a 48 06 40 05       	call   0x540:0x648
     cbc:	83 c4 04             	add    sp,0x4
     cbf:	c7 46 fa 00 00       	mov    WORD PTR [bp-0x6],0x0
     cc4:	c7 46 fc 00 00       	mov    WORD PTR [bp-0x4],0x0
     cc9:	e9 2a 00             	jmp    0xcf6
     ccc:	8e 06 f6 05          	mov    es,WORD PTR ds:0x5f6
     cd0:	26 ff 36 02 00       	push   WORD PTR es:0x2
     cd5:	26 ff 36 00 00       	push   WORD PTR es:0x0
     cda:	b8 50 00             	mov    ax,0x50
     cdd:	50                   	push   ax
     cde:	b8 4a 00             	mov    ax,0x4a
     ce1:	ba 38 07             	mov    dx,0x738
     ce4:	52                   	push   dx
     ce5:	50                   	push   ax
     ce6:	9a ce 05 40 05       	call   0x540:0x5ce
     ceb:	83 c4 0a             	add    sp,0xa
     cee:	83 46 fa 01          	add    WORD PTR [bp-0x6],0x1
     cf2:	83 56 fc 00          	adc    WORD PTR [bp-0x4],0x0
     cf6:	8b 46 06             	mov    ax,WORD PTR [bp+0x6]
     cf9:	8b 56 08             	mov    dx,WORD PTR [bp+0x8]
     cfc:	39 56 fc             	cmp    WORD PTR [bp-0x4],dx
     cff:	7d 03                	jge    0xd04
     d01:	e9 c8 ff             	jmp    0xccc
     d04:	7e 03                	jle    0xd09
     d06:	e9 08 00             	jmp    0xd11
     d09:	39 46 fa             	cmp    WORD PTR [bp-0x6],ax
     d0c:	73 03                	jae    0xd11
     d0e:	e9 bb ff             	jmp    0xccc
     d11:	c7 46 fa 00 00       	mov    WORD PTR [bp-0x6],0x0
     d16:	c7 46 fc 00 00       	mov    WORD PTR [bp-0x4],0x0
     d1b:	e9 34 00             	jmp    0xd52
     d1e:	b8 08 01             	mov    ax,0x108
     d21:	8c da                	mov    dx,ds
     d23:	52                   	push   dx
     d24:	50                   	push   ax
     d25:	b8 50 00             	mov    ax,0x50
     d28:	ba 00 00             	mov    dx,0x0
     d2b:	52                   	push   dx
     d2c:	50                   	push   ax
     d2d:	ff 76 fc             	push   WORD PTR [bp-0x4]
     d30:	ff 76 fa             	push   WORD PTR [bp-0x6]
     d33:	9a 36 07 40 05       	call   0x540:0x736
     d38:	b9 4a 00             	mov    cx,0x4a
     d3b:	ba 38 07             	mov    dx,0x738
     d3e:	03 c8                	add    cx,ax
     d40:	52                   	push   dx
     d41:	51                   	push   cx
     d42:	9a 8c 04 40 05       	call   0x540:0x48c
     d47:	83 c4 08             	add    sp,0x8
     d4a:	83 46 fa 01          	add    WORD PTR [bp-0x6],0x1
     d4e:	83 56 fc 00          	adc    WORD PTR [bp-0x4],0x0
     d52:	83 7e fc 00          	cmp    WORD PTR [bp-0x4],0x0
     d56:	7d 03                	jge    0xd5b
     d58:	e9 c3 ff             	jmp    0xd1e
     d5b:	7e 03                	jle    0xd60
     d5d:	e9 09 00             	jmp    0xd69
     d60:	83 7e fa 3c          	cmp    WORD PTR [bp-0x6],0x3c
     d64:	73 03                	jae    0xd69
     d66:	e9 b5 ff             	jmp    0xd1e
     d69:	c7 46 f8 00 00       	mov    WORD PTR [bp-0x8],0x0
     d6e:	8b 46 06             	mov    ax,WORD PTR [bp+0x6]
     d71:	8b 56 08             	mov    dx,WORD PTR [bp+0x8]
     d74:	89 46 fa             	mov    WORD PTR [bp-0x6],ax
     d77:	89 56 fc             	mov    WORD PTR [bp-0x4],dx
     d7a:	e9 08 00             	jmp    0xd85
     d7d:	83 46 fa 01          	add    WORD PTR [bp-0x6],0x1
     d81:	83 56 fc 00          	adc    WORD PTR [bp-0x4],0x0
     d85:	8b 46 0a             	mov    ax,WORD PTR [bp+0xa]
     d88:	8b 56 0c             	mov    dx,WORD PTR [bp+0xc]
     d8b:	05 01 00             	add    ax,0x1
     d8e:	83 d2 00             	adc    dx,0x0
     d91:	39 56 fc             	cmp    WORD PTR [bp-0x4],dx
     d94:	7e 03                	jle    0xd99
     d96:	e9 62 00             	jmp    0xdfb
     d99:	7d 03                	jge    0xd9e
     d9b:	e9 08 00             	jmp    0xda6
     d9e:	39 46 fa             	cmp    WORD PTR [bp-0x6],ax
     da1:	72 03                	jb     0xda6
     da3:	e9 55 00             	jmp    0xdfb
     da6:	8e 06 00 06          	mov    es,WORD PTR ds:0x600
     daa:	26 a1 a8 14          	mov    ax,es:0x14a8
     dae:	26 8b 16 aa 14       	mov    dx,WORD PTR es:0x14aa
     db3:	39 56 fc             	cmp    WORD PTR [bp-0x4],dx
     db6:	7e 03                	jle    0xdbb
     db8:	e9 3d 00             	jmp    0xdf8
     dbb:	7d 03                	jge    0xdc0
     dbd:	e9 08 00             	jmp    0xdc8
     dc0:	39 46 fa             	cmp    WORD PTR [bp-0x6],ax
     dc3:	76 03                	jbe    0xdc8
     dc5:	e9 30 00             	jmp    0xdf8
     dc8:	8e 06 f6 05          	mov    es,WORD PTR ds:0x5f6
     dcc:	26 ff 36 02 00       	push   WORD PTR es:0x2
     dd1:	26 ff 36 00 00       	push   WORD PTR es:0x0
     dd6:	b8 50 00             	mov    ax,0x50
     dd9:	50                   	push   ax
     dda:	8b 46 f8             	mov    ax,WORD PTR [bp-0x8]
     ddd:	83 46 f8 01          	add    WORD PTR [bp-0x8],0x1
     de1:	b9 50 00             	mov    cx,0x50
     de4:	f7 e9                	imul   cx
     de6:	b9 4a 00             	mov    cx,0x4a
     de9:	ba 38 07             	mov    dx,0x738
     dec:	03 c8                	add    cx,ax
     dee:	52                   	push   dx
     def:	51                   	push   cx
     df0:	9a ce 05 40 05       	call   0x540:0x5ce
     df5:	83 c4 0a             	add    sp,0xa
     df8:	e9 82 ff             	jmp    0xd7d
     dfb:	b8 00 00             	mov    ax,0x0
     dfe:	e9 00 00             	jmp    0xe01
     e01:	5f                   	pop    di
     e02:	5e                   	pop    si
     e03:	8b e5                	mov    sp,bp
     e05:	5d                   	pop    bp
     e06:	cb                   	retf
     e07:	90                   	nop
     e08:	55                   	push   bp
     e09:	8b ec                	mov    bp,sp
     e0b:	b8 02 00             	mov    ax,0x2
     e0e:	9a b2 02 40 05       	call   0x540:0x2b2
     e13:	56                   	push   si
     e14:	57                   	push   di
     e15:	8e 06 02 06          	mov    es,WORD PTR ds:0x602
     e19:	26 c7 06 22 00 01 10 	mov    WORD PTR es:0x22,0x1001
     e20:	8b 46 06             	mov    ax,WORD PTR [bp+0x6]
     e23:	8e 06 02 06          	mov    es,WORD PTR ds:0x602
     e27:	26 a2 25 00          	mov    es:0x25,al
     e2b:	b8 9a 14             	mov    ax,0x149a
     e2e:	ba 38 07             	mov    dx,0x738
     e31:	52                   	push   dx
     e32:	50                   	push   ax
     e33:	b8 22 00             	mov    ax,0x22
     e36:	ba 38 07             	mov    dx,0x738
     e39:	52                   	push   dx
     e3a:	50                   	push   ax
     e3b:	b8 10 00             	mov    ax,0x10
     e3e:	50                   	push   ax
     e3f:	9a 44 05 40 05       	call   0x540:0x544
     e44:	83 c4 0a             	add    sp,0xa
     e47:	b8 00 00             	mov    ax,0x0
     e4a:	e9 00 00             	jmp    0xe4d
     e4d:	5f                   	pop    di
     e4e:	5e                   	pop    si
     e4f:	8b e5                	mov    sp,bp
     e51:	5d                   	pop    bp
     e52:	cb                   	retf
     e53:	90                   	nop
     e54:	55                   	push   bp
     e55:	8b ec                	mov    bp,sp
     e57:	b8 04 00             	mov    ax,0x4
     e5a:	9a b2 02 40 05       	call   0x540:0x2b2
     e5f:	56                   	push   si
     e60:	57                   	push   di
     e61:	b8 03 00             	mov    ax,0x3
     e64:	50                   	push   ax
     e65:	9a 1b 02 28 01       	call   0x128:0x21b
     e6a:	83 c4 02             	add    sp,0x2
     e6d:	a1 00 01             	mov    ax,ds:0x100
     e70:	99                   	cwd
     e71:	52                   	push   dx
     e72:	50                   	push   ax
     e73:	9a 32 04 28 01       	call   0x128:0x432
     e78:	83 c4 04             	add    sp,0x4
     e7b:	b8 00 00             	mov    ax,0x0
     e7e:	50                   	push   ax
     e7f:	9a 52 04 28 01       	call   0x128:0x452
     e84:	83 c4 02             	add    sp,0x2
     e87:	b8 00 20             	mov    ax,0x2000
     e8a:	50                   	push   ax
     e8b:	9a cd 05 28 01       	call   0x128:0x5cd
     e90:	83 c4 02             	add    sp,0x2
     e93:	ff 36 02 01          	push   WORD PTR ds:0x102
     e97:	9a 08 0e 00 00       	call   0x0:0xe08
     e9c:	83 c4 02             	add    sp,0x2
     e9f:	ff 36 02 01          	push   WORD PTR ds:0x102
     ea3:	9a 18 04 28 01       	call   0x128:0x418
     ea8:	83 c4 02             	add    sp,0x2
     eab:	c7 46 fc 01 00       	mov    WORD PTR [bp-0x4],0x1
     eb0:	e9 5e 00             	jmp    0xf11
     eb3:	ff 76 fc             	push   WORD PTR [bp-0x4]
     eb6:	b8 01 00             	mov    ax,0x1
     eb9:	50                   	push   ax
     eba:	9a b0 01 28 01       	call   0x128:0x1b0
     ebf:	83 c4 04             	add    sp,0x4
     ec2:	b8 22 01             	mov    ax,0x122
     ec5:	8c da                	mov    dx,ds
     ec7:	52                   	push   dx
     ec8:	50                   	push   ax
     ec9:	9a 0a 00 28 01       	call   0x128:0xa
     ece:	83 c4 04             	add    sp,0x4
     ed1:	ff 76 fc             	push   WORD PTR [bp-0x4]
     ed4:	b8 02 00             	mov    ax,0x2
     ed7:	50                   	push   ax
     ed8:	9a b0 01 28 01       	call   0x128:0x1b0
     edd:	83 c4 04             	add    sp,0x4
     ee0:	b8 24 01             	mov    ax,0x124
     ee3:	8c da                	mov    dx,ds
     ee5:	52                   	push   dx
     ee6:	50                   	push   ax
     ee7:	9a 0a 00 28 01       	call   0x128:0xa
     eec:	83 c4 04             	add    sp,0x4
     eef:	ff 76 fc             	push   WORD PTR [bp-0x4]
     ef2:	b8 18 00             	mov    ax,0x18
     ef5:	50                   	push   ax
     ef6:	9a b0 01 28 01       	call   0x128:0x1b0
     efb:	83 c4 04             	add    sp,0x4
     efe:	b8 26 01             	mov    ax,0x126
     f01:	8c da                	mov    dx,ds
     f03:	52                   	push   dx
     f04:	50                   	push   ax
     f05:	9a 0a 00 28 01       	call   0x128:0xa
     f0a:	83 c4 04             	add    sp,0x4
     f0d:	83 46 fc 01          	add    WORD PTR [bp-0x4],0x1
     f11:	83 7e fc 51          	cmp    WORD PTR [bp-0x4],0x51
     f15:	7d 03                	jge    0xf1a
     f17:	e9 99 ff             	jmp    0xeb3
     f1a:	b8 10 00             	mov    ax,0x10
     f1d:	50                   	push   ax
     f1e:	b8 01 00             	mov    ax,0x1
     f21:	50                   	push   ax
     f22:	9a b0 01 28 01       	call   0x128:0x1b0
     f27:	83 c4 04             	add    sp,0x4
     f2a:	a1 02 01             	mov    ax,ds:0x102
     f2d:	99                   	cwd
     f2e:	52                   	push   dx
     f2f:	50                   	push   ax
     f30:	9a 32 04 28 01       	call   0x128:0x432
     f35:	83 c4 04             	add    sp,0x4
     f38:	b8 0f 00             	mov    ax,0xf
     f3b:	50                   	push   ax
     f3c:	9a 18 04 28 01       	call   0x128:0x418
     f41:	83 c4 02             	add    sp,0x2
     f44:	b8 28 01             	mov    ax,0x128
     f47:	8c da                	mov    dx,ds
     f49:	52                   	push   dx
     f4a:	50                   	push   ax
     f4b:	9a 0a 00 28 01       	call   0x128:0xa
     f50:	83 c4 04             	add    sp,0x4
     f53:	b8 01 00             	mov    ax,0x1
     f56:	50                   	push   ax
     f57:	b8 02 00             	mov    ax,0x2
     f5a:	50                   	push   ax
     f5b:	9a b0 01 28 01       	call   0x128:0x1b0
     f60:	83 c4 04             	add    sp,0x4
     f63:	b8 03 00             	mov    ax,0x3
     f66:	50                   	push   ax
     f67:	9a 18 04 28 01       	call   0x128:0x418
     f6c:	83 c4 02             	add    sp,0x2
     f6f:	b8 59 01             	mov    ax,0x159
     f72:	8c da                	mov    dx,ds
     f74:	52                   	push   dx
     f75:	50                   	push   ax
     f76:	9a 0a 00 28 01       	call   0x128:0xa
     f7b:	83 c4 04             	add    sp,0x4
     f7e:	b8 43 00             	mov    ax,0x43
     f81:	50                   	push   ax
     f82:	b8 02 00             	mov    ax,0x2
     f85:	50                   	push   ax
     f86:	9a b0 01 28 01       	call   0x128:0x1b0
     f8b:	83 c4 04             	add    sp,0x4
     f8e:	b8 6b 01             	mov    ax,0x16b
     f91:	8c da                	mov    dx,ds
     f93:	52                   	push   dx
     f94:	50                   	push   ax
     f95:	9a 0a 00 28 01       	call   0x128:0xa
     f9a:	83 c4 04             	add    sp,0x4
     f9d:	ff 36 02 01          	push   WORD PTR ds:0x102
     fa1:	9a 18 04 28 01       	call   0x128:0x418
     fa6:	83 c4 02             	add    sp,0x2
     fa9:	b8 01 00             	mov    ax,0x1
     fac:	50                   	push   ax
     fad:	b8 19 00             	mov    ax,0x19
     fb0:	50                   	push   ax
     fb1:	9a b0 01 28 01       	call   0x128:0x1b0
     fb6:	83 c4 04             	add    sp,0x4
     fb9:	a1 00 01             	mov    ax,ds:0x100
     fbc:	99                   	cwd
     fbd:	52                   	push   dx
     fbe:	50                   	push   ax
     fbf:	9a 32 04 28 01       	call   0x128:0x432
     fc4:	83 c4 04             	add    sp,0x4
     fc7:	b8 7a 01             	mov    ax,0x17a
     fca:	8c da                	mov    dx,ds
     fcc:	52                   	push   dx
     fcd:	50                   	push   ax
     fce:	9a 0a 00 28 01       	call   0x128:0xa
     fd3:	83 c4 04             	add    sp,0x4
     fd6:	b8 0b 00             	mov    ax,0xb
     fd9:	50                   	push   ax
     fda:	9a 18 04 28 01       	call   0x128:0x418
     fdf:	83 c4 02             	add    sp,0x2
     fe2:	b8 07 00             	mov    ax,0x7
     fe5:	50                   	push   ax
     fe6:	b8 19 00             	mov    ax,0x19
     fe9:	50                   	push   ax
     fea:	9a b0 01 28 01       	call   0x128:0x1b0
     fef:	83 c4 04             	add    sp,0x4
     ff2:	b8 c9 01             	mov    ax,0x1c9
     ff5:	8c da                	mov    dx,ds
     ff7:	52                   	push   dx
     ff8:	50                   	push   ax
     ff9:	9a 0a 00 28 01       	call   0x128:0xa
     ffe:	83 c4 04             	add    sp,0x4
    1001:	b8 10 00             	mov    ax,0x10
    1004:	50                   	push   ax
    1005:	b8 19 00             	mov    ax,0x19
    1008:	50                   	push   ax
    1009:	9a b0 01 28 01       	call   0x128:0x1b0
    100e:	83 c4 04             	add    sp,0x4
    1011:	b8 cb 01             	mov    ax,0x1cb
    1014:	8c da                	mov    dx,ds
    1016:	52                   	push   dx
    1017:	50                   	push   ax
    1018:	9a 0a 00 28 01       	call   0x128:0xa
    101d:	83 c4 04             	add    sp,0x4
    1020:	b8 27 00             	mov    ax,0x27
    1023:	50                   	push   ax
    1024:	b8 19 00             	mov    ax,0x19
    1027:	50                   	push   ax
    1028:	9a b0 01 28 01       	call   0x128:0x1b0
    102d:	83 c4 04             	add    sp,0x4
    1030:	b8 cd 01             	mov    ax,0x1cd
    1033:	8c da                	mov    dx,ds
    1035:	52                   	push   dx
    1036:	50                   	push   ax
    1037:	9a 0a 00 28 01       	call   0x128:0xa
    103c:	83 c4 04             	add    sp,0x4
    103f:	b8 46 00             	mov    ax,0x46
    1042:	50                   	push   ax
    1043:	b8 19 00             	mov    ax,0x19
    1046:	50                   	push   ax
    1047:	9a b0 01 28 01       	call   0x128:0x1b0
    104c:	83 c4 04             	add    sp,0x4
    104f:	b8 cf 01             	mov    ax,0x1cf
    1052:	8c da                	mov    dx,ds
    1054:	52                   	push   dx
    1055:	50                   	push   ax
    1056:	9a 0a 00 28 01       	call   0x128:0xa
    105b:	83 c4 04             	add    sp,0x4
    105e:	b8 4e 00             	mov    ax,0x4e
    1061:	50                   	push   ax
    1062:	b8 19 00             	mov    ax,0x19
    1065:	50                   	push   ax
    1066:	9a b0 01 28 01       	call   0x128:0x1b0
    106b:	83 c4 04             	add    sp,0x4
    106e:	b8 d1 01             	mov    ax,0x1d1
    1071:	8c da                	mov    dx,ds
    1073:	52                   	push   dx
    1074:	50                   	push   ax
    1075:	9a 0a 00 28 01       	call   0x128:0xa
    107a:	83 c4 04             	add    sp,0x4
    107d:	ff 36 04 01          	push   WORD PTR ds:0x104
    1081:	9a 18 04 28 01       	call   0x128:0x418
    1086:	83 c4 02             	add    sp,0x2
    1089:	b8 00 00             	mov    ax,0x0
    108c:	e9 00 00             	jmp    0x108f
    108f:	5f                   	pop    di
    1090:	5e                   	pop    si
    1091:	8b e5                	mov    sp,bp
    1093:	5d                   	pop    bp
    1094:	cb                   	retf
    1095:	90                   	nop
    1096:	55                   	push   bp
    1097:	8b ec                	mov    bp,sp
    1099:	b8 02 00             	mov    ax,0x2
    109c:	9a b2 02 40 05       	call   0x540:0x2b2
    10a1:	56                   	push   si
    10a2:	57                   	push   di
    10a3:	8e 06 02 06          	mov    es,WORD PTR ds:0x602
    10a7:	26 c7 06 22 00 09 00 	mov    WORD PTR es:0x22,0x9
    10ae:	8a 46 06             	mov    al,BYTE PTR [bp+0x6]
    10b1:	8e 06 02 06          	mov    es,WORD PTR ds:0x602
    10b5:	26 a2 22 00          	mov    es:0x22,al
    10b9:	8e 06 02 06          	mov    es,WORD PTR ds:0x602
    10bd:	26 c6 06 25 00 00    	mov    BYTE PTR es:0x25,0x0
    10c3:	8b 46 08             	mov    ax,WORD PTR [bp+0x8]
    10c6:	d1 e0                	shl    ax,1
    10c8:	d1 e0                	shl    ax,1
    10ca:	d1 e0                	shl    ax,1
    10cc:	d1 e0                	shl    ax,1
    10ce:	0b 46 0a             	or     ax,WORD PTR [bp+0xa]
    10d1:	0d 80 00             	or     ax,0x80
    10d4:	8e 06 02 06          	mov    es,WORD PTR ds:0x602
    10d8:	26 a2 24 00          	mov    es:0x24,al
    10dc:	8e 06 02 06          	mov    es,WORD PTR ds:0x602
    10e0:	26 c7 06 26 00 01 00 	mov    WORD PTR es:0x26,0x1
    10e7:	b8 9a 14             	mov    ax,0x149a
    10ea:	ba 38 07             	mov    dx,0x738
    10ed:	52                   	push   dx
    10ee:	50                   	push   ax
    10ef:	b8 22 00             	mov    ax,0x22
    10f2:	ba 38 07             	mov    dx,0x738
    10f5:	52                   	push   dx
    10f6:	50                   	push   ax
    10f7:	b8 10 00             	mov    ax,0x10
    10fa:	50                   	push   ax
    10fb:	9a 44 05 40 05       	call   0x540:0x544
    1100:	83 c4 0a             	add    sp,0xa
    1103:	b8 00 00             	mov    ax,0x0
    1106:	e9 00 00             	jmp    0x1109
    1109:	5f                   	pop    di
    110a:	5e                   	pop    si
    110b:	8b e5                	mov    sp,bp
    110d:	5d                   	pop    bp
    110e:	cb                   	retf
    110f:	90                   	nop
    1110:	55                   	push   bp
    1111:	8b ec                	mov    bp,sp
    1113:	b8 02 00             	mov    ax,0x2
    1116:	9a b2 02 40 05       	call   0x540:0x2b2
    111b:	56                   	push   si
    111c:	57                   	push   di
    111d:	ff 36 06 01          	push   WORD PTR ds:0x106
    1121:	9a 18 04 28 01       	call   0x128:0x418
    1126:	83 c4 02             	add    sp,0x2
    1129:	b8 3c 00             	mov    ax,0x3c
    112c:	50                   	push   ax
    112d:	b8 19 00             	mov    ax,0x19
    1130:	50                   	push   ax
    1131:	9a b0 01 28 01       	call   0x128:0x1b0
    1136:	83 c4 04             	add    sp,0x4
    1139:	ff 76 08             	push   WORD PTR [bp+0x8]
    113c:	ff 76 06             	push   WORD PTR [bp+0x6]
    113f:	b8 d3 01             	mov    ax,0x1d3
    1142:	8c da                	mov    dx,ds
    1144:	52                   	push   dx
    1145:	50                   	push   ax
    1146:	b8 30 00             	mov    ax,0x30
    1149:	ba 38 07             	mov    dx,0x738
    114c:	52                   	push   dx
    114d:	50                   	push   ax
    114e:	9a 8a 06 40 05       	call   0x540:0x68a
    1153:	83 c4 0c             	add    sp,0xc
    1156:	b8 30 00             	mov    ax,0x30
    1159:	ba 38 07             	mov    dx,0x738
    115c:	52                   	push   dx
    115d:	50                   	push   ax
    115e:	9a 0a 00 28 01       	call   0x128:0xa
    1163:	83 c4 04             	add    sp,0x4
    1166:	ff 36 04 01          	push   WORD PTR ds:0x104
    116a:	9a 18 04 28 01       	call   0x128:0x418
    116f:	83 c4 02             	add    sp,0x2
    1172:	b8 00 00             	mov    ax,0x0
    1175:	e9 00 00             	jmp    0x1178
    1178:	5f                   	pop    di
    1179:	5e                   	pop    si
    117a:	8b e5                	mov    sp,bp
    117c:	5d                   	pop    bp
    117d:	cb                   	retf
    117e:	55                   	push   bp
    117f:	8b ec                	mov    bp,sp
    1181:	b8 04 00             	mov    ax,0x4
    1184:	9a b2 02 40 05       	call   0x540:0x2b2
    1189:	56                   	push   si
    118a:	57                   	push   di
    118b:	8e 06 f6 05          	mov    es,WORD PTR ds:0x5f6
    118f:	26 ff 36 02 00       	push   WORD PTR es:0x2
    1194:	26 ff 36 00 00       	push   WORD PTR es:0x0
    1199:	9a 48 06 40 05       	call   0x540:0x648
    119e:	83 c4 04             	add    sp,0x4
    11a1:	c7 46 fc 00 00       	mov    WORD PTR [bp-0x4],0x0
    11a6:	e9 2f 00             	jmp    0x11d8
    11a9:	b8 01 00             	mov    ax,0x1
    11ac:	50                   	push   ax
    11ad:	8b 46 fc             	mov    ax,WORD PTR [bp-0x4]
    11b0:	05 03 00             	add    ax,0x3
    11b3:	50                   	push   ax
    11b4:	9a b0 01 28 01       	call   0x128:0x1b0
    11b9:	83 c4 04             	add    sp,0x4
    11bc:	b8 50 00             	mov    ax,0x50
    11bf:	f7 6e fc             	imul   WORD PTR [bp-0x4]
    11c2:	b9 4a 00             	mov    cx,0x4a
    11c5:	ba 38 07             	mov    dx,0x738
    11c8:	03 c8                	add    cx,ax
    11ca:	52                   	push   dx
    11cb:	51                   	push   cx
    11cc:	9a 0a 00 28 01       	call   0x128:0xa
    11d1:	83 c4 04             	add    sp,0x4
    11d4:	83 46 fc 01          	add    WORD PTR [bp-0x4],0x1
    11d8:	83 7e fc 15          	cmp    WORD PTR [bp-0x4],0x15
    11dc:	7d 03                	jge    0x11e1
    11de:	e9 c8 ff             	jmp    0x11a9
    11e1:	5f                   	pop    di
    11e2:	5e                   	pop    si
    11e3:	8b e5                	mov    sp,bp
    11e5:	5d                   	pop    bp
    11e6:	cb                   	retf
    11e7:	90                   	nop
    11e8:	55                   	push   bp
    11e9:	8b ec                	mov    bp,sp
    11eb:	b8 02 00             	mov    ax,0x2
    11ee:	9a b2 02 40 05       	call   0x540:0x2b2
    11f3:	56                   	push   si
    11f4:	57                   	push   di
    11f5:	ff 36 06 01          	push   WORD PTR ds:0x106
    11f9:	9a 18 04 28 01       	call   0x128:0x418
    11fe:	83 c4 02             	add    sp,0x2
    1201:	b8 1a 00             	mov    ax,0x1a
    1204:	50                   	push   ax
    1205:	b8 19 00             	mov    ax,0x19
    1208:	50                   	push   ax
    1209:	9a b0 01 28 01       	call   0x128:0x1b0
    120e:	83 c4 04             	add    sp,0x4
    1211:	ff 76 08             	push   WORD PTR [bp+0x8]
    1214:	ff 76 06             	push   WORD PTR [bp+0x6]
    1217:	b8 d7 01             	mov    ax,0x1d7
    121a:	8c da                	mov    dx,ds
    121c:	52                   	push   dx
    121d:	50                   	push   ax
    121e:	b8 30 00             	mov    ax,0x30
    1221:	ba 38 07             	mov    dx,0x738
    1224:	52                   	push   dx
    1225:	50                   	push   ax
    1226:	9a 8a 06 40 05       	call   0x540:0x68a
    122b:	83 c4 0c             	add    sp,0xc
    122e:	b8 30 00             	mov    ax,0x30
    1231:	ba 38 07             	mov    dx,0x738
    1234:	52                   	push   dx
    1235:	50                   	push   ax
    1236:	9a 0a 00 28 01       	call   0x128:0xa
    123b:	83 c4 04             	add    sp,0x4
    123e:	ff 36 04 01          	push   WORD PTR ds:0x104
    1242:	9a 18 04 28 01       	call   0x128:0x418
    1247:	83 c4 02             	add    sp,0x2
    124a:	b8 00 00             	mov    ax,0x0
    124d:	e9 00 00             	jmp    0x1250
    1250:	5f                   	pop    di
    1251:	5e                   	pop    si
    1252:	8b e5                	mov    sp,bp
    1254:	5d                   	pop    bp
    1255:	cb                   	retf
    1256:	55                   	push   bp
    1257:	8b ec                	mov    bp,sp
    1259:	b8 02 00             	mov    ax,0x2
    125c:	9a b2 02 40 05       	call   0x540:0x2b2
    1261:	56                   	push   si
    1262:	57                   	push   di
    1263:	b8 07 00             	mov    ax,0x7
    1266:	50                   	push   ax
    1267:	9a f6 06 40 05       	call   0x540:0x6f6
    126c:	83 c4 02             	add    sp,0x2
    126f:	ff 76 08             	push   WORD PTR [bp+0x8]
    1272:	ff 76 06             	push   WORD PTR [bp+0x6]
    1275:	9a f4 03 40 05       	call   0x540:0x3f4
    127a:	83 c4 04             	add    sp,0x4
    127d:	b8 00 00             	mov    ax,0x0
    1280:	e9 00 00             	jmp    0x1283
    1283:	5f                   	pop    di
    1284:	5e                   	pop    si
    1285:	8b e5                	mov    sp,bp
    1287:	5d                   	pop    bp
    1288:	cb                   	retf
    1289:	00 55 8b             	add    BYTE PTR [di-0x75],dl
    128c:	ec                   	in     al,dx
    128d:	56                   	push   si
    128e:	57                   	push   di
    128f:	e8 ea 07             	call   0x1a7c
    1292:	8a 1e b3 07          	mov    bl,BYTE PTR ds:0x7b3
    1296:	e8 d4 08             	call   0x1b6d
    1299:	1e                   	push   ds
    129a:	c5 76 06             	lds    si,DWORD PTR [bp+0x6]
    129d:	8b fe                	mov    di,si
    129f:	8c d8                	mov    ax,ds
    12a1:	8e c0                	mov    es,ax
    12a3:	b0 0d                	mov    al,0xd
    12a5:	ae                   	scas   al,BYTE PTR es:[di]
    12a6:	72 fd                	jb     0x12a5
    12a8:	74 0c                	je     0x12b6
    12aa:	26 8a 45 ff          	mov    al,BYTE PTR es:[di-0x1]
    12ae:	3c 0a                	cmp    al,0xa
    12b0:	74 04                	je     0x12b6
    12b2:	0a c0                	or     al,al
    12b4:	75 ed                	jne    0x12a3
    12b6:	8b cf                	mov    cx,di
    12b8:	2b ce                	sub    cx,si
    12ba:	49                   	dec    cx
    12bb:	e8 61 00             	call   0x131f
    12be:	ac                   	lods   al,BYTE PTR ds:[si]
    12bf:	0a c0                	or     al,al
    12c1:	74 29                	je     0x12ec
    12c3:	8b fe                	mov    di,si
    12c5:	3c 0d                	cmp    al,0xd
    12c7:	74 05                	je     0x12ce
    12c9:	e8 a5 00             	call   0x1371
    12cc:	eb d1                	jmp    0x129f
    12ce:	e8 b7 00             	call   0x1388
    12d1:	eb cc                	jmp    0x129f
    12d3:	55                   	push   bp
    12d4:	8b ec                	mov    bp,sp
    12d6:	56                   	push   si
    12d7:	57                   	push   di
    12d8:	e8 a1 07             	call   0x1a7c
    12db:	8a 1e b3 07          	mov    bl,BYTE PTR ds:0x7b3
    12df:	e8 8b 08             	call   0x1b6d
    12e2:	8b 4e 0a             	mov    cx,WORD PTR [bp+0xa]
    12e5:	1e                   	push   ds
    12e6:	c5 76 06             	lds    si,DWORD PTR [bp+0x6]
    12e9:	e8 33 00             	call   0x131f
    12ec:	1f                   	pop    ds
    12ed:	55                   	push   bp
    12ee:	56                   	push   si
    12ef:	57                   	push   di
    12f0:	b4 02                	mov    ah,0x2
    12f2:	cd 10                	int    0x10
    12f4:	5f                   	pop    di
    12f5:	5e                   	pop    si
    12f6:	5d                   	pop    bp
    12f7:	2a 16 d7 07          	sub    dl,BYTE PTR ds:0x7d7
    12fb:	2a 36 d5 07          	sub    dh,BYTE PTR ds:0x7d5
    12ff:	88 16 d3 07          	mov    BYTE PTR ds:0x7d3,dl
    1303:	88 36 d1 07          	mov    BYTE PTR ds:0x7d1,dh
    1307:	e8 99 07             	call   0x1aa3
    130a:	5f                   	pop    di
    130b:	5e                   	pop    si
    130c:	5d                   	pop    bp
    130d:	cb                   	retf
    130e:	e8 6b 07             	call   0x1a7c
    1311:	b4 08                	mov    ah,0x8
    1313:	cd 21                	int    0x21
    1315:	b4 00                	mov    ah,0x0
    1317:	88 26 f4 06          	mov    BYTE PTR ds:0x6f4,ah
    131b:	e8 85 07             	call   0x1aa3
    131e:	cb                   	retf
    131f:	b8 84 08             	mov    ax,0x884
    1322:	8e c0                	mov    es,ax
    1324:	e3 19                	jcxz   0x133f
    1326:	36 80 3e dd 07 00    	cmp    BYTE PTR ss:0x7dd,0x0
    132c:	75 3f                	jne    0x136d
    132e:	53                   	push   bx
    132f:	8a c2                	mov    al,dl
    1331:	98                   	cbw
    1332:	03 c1                	add    ax,cx
    1334:	36 2b 06 db 07       	sub    ax,WORD PTR ss:0x7db
    1339:	77 05                	ja     0x1340
    133b:	e8 70 21             	call   0x34ae
    133e:	5b                   	pop    bx
    133f:	c3                   	ret
    1340:	48                   	dec    ax
    1341:	2b c8                	sub    cx,ax
    1343:	50                   	push   ax
    1344:	76 03                	jbe    0x1349
    1346:	e8 65 21             	call   0x34ae
    1349:	59                   	pop    cx
    134a:	5b                   	pop    bx
    134b:	36 80 3e de 07 00    	cmp    BYTE PTR ss:0x7de,0x0
    1351:	74 09                	je     0x135c
    1353:	51                   	push   cx
    1354:	e8 1a 00             	call   0x1371
    1357:	59                   	pop    cx
    1358:	e3 e5                	jcxz   0x133f
    135a:	eb d2                	jmp    0x132e
    135c:	36 c6 06 dd 07 01    	mov    BYTE PTR ss:0x7dd,0x1
    1362:	4a                   	dec    dx
    1363:	55                   	push   bp
    1364:	56                   	push   si
    1365:	57                   	push   di
    1366:	b4 02                	mov    ah,0x2
    1368:	cd 10                	int    0x10
    136a:	5f                   	pop    di
    136b:	5e                   	pop    si
    136c:	5d                   	pop    bp
    136d:	03 f1                	add    si,cx
    136f:	eb ce                	jmp    0x133f
    1371:	fe c6                	inc    dh
    1373:	36 3a 36 d9 07       	cmp    dh,BYTE PTR ss:0x7d9
    1378:	76 0e                	jbe    0x1388
    137a:	53                   	push   bx
    137b:	1e                   	push   ds
    137c:	8c c0                	mov    ax,es
    137e:	8e d8                	mov    ds,ax
    1380:	b8 01 06             	mov    ax,0x601
    1383:	e8 18 00             	call   0x139e
    1386:	1f                   	pop    ds
    1387:	5b                   	pop    bx
    1388:	36 8a 16 d7 07       	mov    dl,BYTE PTR ss:0x7d7
    138d:	55                   	push   bp
    138e:	56                   	push   si
    138f:	57                   	push   di
    1390:	b4 02                	mov    ah,0x2
    1392:	cd 10                	int    0x10
    1394:	5f                   	pop    di
    1395:	5e                   	pop    si
    1396:	5d                   	pop    bp
    1397:	36 c6 06 dd 07 00    	mov    BYTE PTR ss:0x7dd,0x0
    139d:	c3                   	ret
    139e:	b7 00                	mov    bh,0x0
    13a0:	38 3e 34 02          	cmp    BYTE PTR ds:0x234,bh
    13a4:	75 04                	jne    0x13aa
    13a6:	8a 3e b3 07          	mov    bh,BYTE PTR ds:0x7b3
    13aa:	8a 36 d9 07          	mov    dh,BYTE PTR ds:0x7d9
    13ae:	8a de                	mov    bl,dh
    13b0:	2a 1e d5 07          	sub    bl,BYTE PTR ds:0x7d5
    13b4:	43                   	inc    bx
    13b5:	3a c3                	cmp    al,bl
    13b7:	76 02                	jbe    0x13bb
    13b9:	8a c3                	mov    al,bl
    13bb:	8a 2e d5 07          	mov    ch,BYTE PTR ds:0x7d5
    13bf:	8a 0e d7 07          	mov    cl,BYTE PTR ds:0x7d7
    13c3:	8a 16 db 07          	mov    dl,BYTE PTR ds:0x7db
    13c7:	e8 48 0a             	call   0x1e12
    13ca:	c3                   	ret
    13cb:	8b 1e db 07          	mov    bx,WORD PTR ds:0x7db
    13cf:	2b 1e d7 07          	sub    bx,WORD PTR ds:0x7d7
    13d3:	83 3e d3 07 00       	cmp    WORD PTR ds:0x7d3,0x0
    13d8:	7d 08                	jge    0x13e2
    13da:	c7 06 d3 07 00 00    	mov    WORD PTR ds:0x7d3,0x0
    13e0:	eb 22                	jmp    0x1404
    13e2:	39 1e d3 07          	cmp    WORD PTR ds:0x7d3,bx
    13e6:	7e 1c                	jle    0x1404
    13e8:	80 3e de 07 00       	cmp    BYTE PTR ds:0x7de,0x0
    13ed:	74 0c                	je     0x13fb
    13ef:	c7 06 d3 07 00 00    	mov    WORD PTR ds:0x7d3,0x0
    13f5:	ff 06 d1 07          	inc    WORD PTR ds:0x7d1
    13f9:	eb 09                	jmp    0x1404
    13fb:	89 1e d3 07          	mov    WORD PTR ds:0x7d3,bx
    13ff:	c6 06 dd 07 01       	mov    BYTE PTR ds:0x7dd,0x1
    1404:	8b 1e d9 07          	mov    bx,WORD PTR ds:0x7d9
    1408:	2b 1e d5 07          	sub    bx,WORD PTR ds:0x7d5
    140c:	83 3e d1 07 00       	cmp    WORD PTR ds:0x7d1,0x0
    1411:	7d 08                	jge    0x141b
    1413:	c7 06 d1 07 00 00    	mov    WORD PTR ds:0x7d1,0x0
    1419:	eb 10                	jmp    0x142b
    141b:	39 1e d1 07          	cmp    WORD PTR ds:0x7d1,bx
    141f:	7e 0a                	jle    0x142b
    1421:	89 1e d1 07          	mov    WORD PTR ds:0x7d1,bx
    1425:	b8 01 06             	mov    ax,0x601
    1428:	e8 73 ff             	call   0x139e
    142b:	e8 3f 07             	call   0x1b6d
    142e:	c3                   	ret
    142f:	00 55 8b             	add    BYTE PTR [di-0x75],dl
    1432:	ec                   	in     al,dx
    1433:	e8 46 06             	call   0x1a7c
    1436:	a1 d1 07             	mov    ax,ds:0x7d1
    1439:	40                   	inc    ax
    143a:	8b 16 d3 07          	mov    dx,WORD PTR ds:0x7d3
    143e:	42                   	inc    dx
    143f:	50                   	push   ax
    1440:	52                   	push   dx
    1441:	8b 46 06             	mov    ax,WORD PTR [bp+0x6]
    1444:	48                   	dec    ax
    1445:	8b 5e 08             	mov    bx,WORD PTR [bp+0x8]
    1448:	4b                   	dec    bx
    1449:	e8 1a 00             	call   0x1466
    144c:	5a                   	pop    dx
    144d:	58                   	pop    ax
    144e:	e8 52 06             	call   0x1aa3
    1451:	5d                   	pop    bp
    1452:	cb                   	retf
    1453:	e8 26 06             	call   0x1a7c
    1456:	e8 72 ff             	call   0x13cb
    1459:	a1 d1 07             	mov    ax,ds:0x7d1
    145c:	40                   	inc    ax
    145d:	8b 16 d3 07          	mov    dx,WORD PTR ds:0x7d3
    1461:	42                   	inc    dx
    1462:	e8 3e 06             	call   0x1aa3
    1465:	cb                   	retf
    1466:	53                   	push   bx
    1467:	8b 1e d9 07          	mov    bx,WORD PTR ds:0x7d9
    146b:	2b 1e d5 07          	sub    bx,WORD PTR ds:0x7d5
    146f:	43                   	inc    bx
    1470:	e8 e5 08             	call   0x1d58
    1473:	a3 d1 07             	mov    ds:0x7d1,ax
    1476:	58                   	pop    ax
    1477:	8b 1e db 07          	mov    bx,WORD PTR ds:0x7db
    147b:	2b 1e d7 07          	sub    bx,WORD PTR ds:0x7d7
    147f:	43                   	inc    bx
    1480:	e8 d5 08             	call   0x1d58
    1483:	a3 d3 07             	mov    ds:0x7d3,ax
    1486:	c6 06 dd 07 00       	mov    BYTE PTR ds:0x7dd,0x0
    148b:	e8 3d ff             	call   0x13cb
    148e:	c3                   	ret
    148f:	00 55 8b             	add    BYTE PTR [di-0x75],dl
    1492:	ec                   	in     al,dx
    1493:	8b 46 08             	mov    ax,WORD PTR [bp+0x8]
    1496:	a2 17 02             	mov    ds:0x217,al
    1499:	eb 03                	jmp    0x149e
    149b:	55                   	push   bp
    149c:	8b ec                	mov    bp,sp
    149e:	e8 db 05             	call   0x1a7c
    14a1:	c6 06 dc 01 ff       	mov    BYTE PTR ds:0x1dc,0xff
    14a6:	75 09                	jne    0x14b1
    14a8:	a1 38 02             	mov    ax,ds:0x238
    14ab:	a0 36 02             	mov    al,ds:0x236
    14ae:	a3 e0 07             	mov    ds:0x7e0,ax
    14b1:	8b 46 06             	mov    ax,WORD PTR [bp+0x6]
    14b4:	83 f8 ff             	cmp    ax,0xffff
    14b7:	74 24                	je     0x14dd
    14b9:	7f 38                	jg     0x14f3
    14bb:	83 f8 fd             	cmp    ax,0xfffd
    14be:	7c 16                	jl     0x14d6
    14c0:	a1 f2 06             	mov    ax,ds:0x6f2
    14c3:	74 03                	je     0x14c8
    14c5:	a1 f0 06             	mov    ax,ds:0x6f0
    14c8:	0b c0                	or     ax,ax
    14ca:	75 27                	jne    0x14f3
    14cc:	c6 06 f4 06 fe       	mov    BYTE PTR ds:0x6f4,0xfe
    14d1:	33 c0                	xor    ax,ax
    14d3:	e9 9a 00             	jmp    0x1570
    14d6:	c6 06 f4 06 fc       	mov    BYTE PTR ds:0x6f4,0xfc
    14db:	eb f4                	jmp    0x14d1
    14dd:	33 c0                	xor    ax,ax
    14df:	38 06 17 02          	cmp    BYTE PTR ds:0x217,al
    14e3:	75 06                	jne    0x14eb
    14e5:	a0 2f 02             	mov    al,ds:0x22f
    14e8:	a2 17 02             	mov    ds:0x217,al
    14eb:	a0 2c 02             	mov    al,ds:0x22c
    14ee:	c6 06 9c 02 01       	mov    BYTE PTR ds:0x29c,0x1
    14f3:	3d 13 00             	cmp    ax,0x13
    14f6:	76 27                	jbe    0x151f
    14f8:	f6 06 04 07 80       	test   BYTE PTR ds:0x704,0x80
    14fd:	74 05                	je     0x1504
    14ff:	e8 37 18             	call   0x2d39
    1502:	eb 23                	jmp    0x1527
    1504:	83 f8 6a             	cmp    ax,0x6a
    1507:	75 0c                	jne    0x1515
    1509:	f6 06 04 07 08       	test   BYTE PTR ds:0x704,0x8
    150e:	74 bc                	je     0x14cc
    1510:	e8 15 12             	call   0x2728
    1513:	eb 12                	jmp    0x1527
    1515:	83 f8 40             	cmp    ax,0x40
    1518:	75 b2                	jne    0x14cc
    151a:	e8 e2 1e             	call   0x33ff
    151d:	eb 08                	jmp    0x1527
    151f:	8b d8                	mov    bx,ax
    1521:	d1 e3                	shl    bx,1
    1523:	ff 97 de 01          	call   WORD PTR [bx+0x1de]
    1527:	72 a3                	jb     0x14cc
    1529:	e8 51 03             	call   0x187d
    152c:	e8 81 03             	call   0x18b0
    152f:	e8 29 0b             	call   0x205b
    1532:	ff 16 50 02          	call   WORD PTR ds:0x250
    1536:	e8 04 0b             	call   0x203d
    1539:	72 3a                	jb     0x1575
    153b:	e8 3f 03             	call   0x187d
    153e:	e8 c9 03             	call   0x190a
    1541:	ff 16 54 02          	call   WORD PTR ds:0x254
    1545:	e8 1c 06             	call   0x1b64
    1548:	a3 d5 07             	mov    ds:0x7d5,ax
    154b:	a3 d7 07             	mov    ds:0x7d7,ax
    154e:	ff 16 52 02          	call   WORD PTR ds:0x252
    1552:	e8 55 0b             	call   0x20aa
    1555:	75 12                	jne    0x1569
    1557:	83 7e 06 ff          	cmp    WORD PTR [bp+0x6],0xffff
    155b:	75 09                	jne    0x1566
    155d:	a1 2a 02             	mov    ax,ds:0x22a
    1560:	a3 28 02             	mov    ds:0x228,ax
    1563:	e8 2a 08             	call   0x1d90
    1566:	e8 07 08             	call   0x1d70
    1569:	e8 ce 03             	call   0x193a
    156c:	22 06 dc 01          	and    al,BYTE PTR ds:0x1dc
    1570:	e8 30 05             	call   0x1aa3
    1573:	5d                   	pop    bp
    1574:	cb                   	retf
    1575:	c6 06 f4 06 ff       	mov    BYTE PTR ds:0x6f4,0xff
    157a:	fe 06 dc 01          	inc    BYTE PTR ds:0x1dc
    157e:	75 f0                	jne    0x1570
    1580:	8b 1e e0 07          	mov    bx,WORD PTR ds:0x7e0
    1584:	86 3e 17 02          	xchg   BYTE PTR ds:0x217,bh
    1588:	e9 68 ff             	jmp    0x14f3
    158b:	55                   	push   bp
    158c:	8b ec                	mov    bp,sp
    158e:	8b 56 06             	mov    dx,WORD PTR [bp+0x6]
    1591:	83 fa ff             	cmp    dx,0xffff
    1594:	74 0b                	je     0x15a1
    1596:	c6 06 f4 06 fc       	mov    BYTE PTR ds:0x6f4,0xfc
    159b:	0a f6                	or     dh,dh
    159d:	75 36                	jne    0x15d5
    159f:	8a f2                	mov    dh,dl
    15a1:	86 36 39 02          	xchg   BYTE PTR ds:0x239,dh
    15a5:	3a d6                	cmp    dl,dh
    15a7:	74 27                	je     0x15d0
    15a9:	e8 04 03             	call   0x18b0
    15ac:	88 36 39 02          	mov    BYTE PTR ds:0x239,dh
    15b0:	80 fa ff             	cmp    dl,0xff
    15b3:	74 09                	je     0x15be
    15b5:	c6 06 f4 06 03       	mov    BYTE PTR ds:0x6f4,0x3
    15ba:	3a d0                	cmp    dl,al
    15bc:	75 17                	jne    0x15d5
    15be:	32 e4                	xor    ah,ah
    15c0:	8b d0                	mov    dx,ax
    15c2:	a1 36 02             	mov    ax,ds:0x236
    15c5:	52                   	push   dx
    15c6:	50                   	push   ax
    15c7:	0e                   	push   cs
    15c8:	e8 c5 fe             	call   0x1490
    15cb:	83 c4 04             	add    sp,0x4
    15ce:	eb 09                	jmp    0x15d9
    15d0:	c6 06 f4 06 00       	mov    BYTE PTR ds:0x6f4,0x0
    15d5:	a0 39 02             	mov    al,ds:0x239
    15d8:	98                   	cbw
    15d9:	5d                   	pop    bp
    15da:	cb                   	retf
    15db:	a1 04 07             	mov    ax,ds:0x704
    15de:	33 db                	xor    bx,bx
    15e0:	3c 01                	cmp    al,0x1
    15e2:	74 40                	je     0x1624
    15e4:	bb 13 12             	mov    bx,0x1213
    15e7:	a8 08                	test   al,0x8
    15e9:	74 05                	je     0x15f0
    15eb:	f6 c4 10             	test   ah,0x10
    15ee:	75 34                	jne    0x1624
    15f0:	b7 11                	mov    bh,0x11
    15f2:	a8 10                	test   al,0x10
    15f4:	75 2e                	jne    0x1624
    15f6:	b3 08                	mov    bl,0x8
    15f8:	a8 20                	test   al,0x20
    15fa:	75 26                	jne    0x1622
    15fc:	bb 04 06             	mov    bx,0x604
    15ff:	a8 02                	test   al,0x2
    1601:	75 18                	jne    0x161b
    1603:	b3 0f                	mov    bl,0xf
    1605:	f6 c4 09             	test   ah,0x9
    1608:	75 18                	jne    0x1622
    160a:	4b                   	dec    bx
    160b:	f6 c4 02             	test   ah,0x2
    160e:	75 12                	jne    0x1622
    1610:	b7 10                	mov    bh,0x10
    1612:	83 3e 06 07 40       	cmp    WORD PTR ds:0x706,0x40
    1617:	76 02                	jbe    0x161b
    1619:	8a df                	mov    bl,bh
    161b:	a8 40                	test   al,0x40
    161d:	74 05                	je     0x1624
    161f:	b7 40                	mov    bh,0x40
    1621:	3d 8a fb             	cmp    ax,0xfb8a
    1624:	8a c7                	mov    al,bh
    1626:	98                   	cbw
    1627:	93                   	xchg   bx,ax
    1628:	98                   	cbw
    1629:	e8 b9 18             	call   0x2ee5
    162c:	3a c4                	cmp    al,ah
    162e:	75 02                	jne    0x1632
    1630:	8b d8                	mov    bx,ax
    1632:	a3 f0 06             	mov    ds:0x6f0,ax
    1635:	89 1e f2 06          	mov    WORD PTR ds:0x6f2,bx
    1639:	c3                   	ret
    163a:	55                   	push   bp
    163b:	8b ec                	mov    bp,sp
    163d:	57                   	push   di
    163e:	c4 7e 06             	les    di,DWORD PTR [bp+0x6]
    1641:	fc                   	cld
    1642:	33 c0                	xor    ax,ax
    1644:	8b d8                	mov    bx,ax
    1646:	8b d0                	mov    dx,ax
    1648:	b9 20 00             	mov    cx,0x20
    164b:	a2 f4 06             	mov    ds:0x6f4,al
    164e:	38 06 34 02          	cmp    BYTE PTR ds:0x234,al
    1652:	74 14                	je     0x1668
    1654:	a0 5c 02             	mov    al,ds:0x25c
    1657:	f6 26 5d 02          	mul    BYTE PTR ds:0x25d
    165b:	92                   	xchg   dx,ax
    165c:	a1 3a 02             	mov    ax,ds:0x23a
    165f:	8b 1e 3c 02          	mov    bx,WORD PTR ds:0x23c
    1663:	8a 0e 40 02          	mov    cl,BYTE PTR ds:0x240
    1667:	41                   	inc    cx
    1668:	ab                   	stos   WORD PTR es:[di],ax
    1669:	93                   	xchg   bx,ax
    166a:	ab                   	stos   WORD PTR es:[di],ax
    166b:	33 c0                	xor    ax,ax
    166d:	a0 38 02             	mov    al,ds:0x238
    1670:	ab                   	stos   WORD PTR es:[di],ax
    1671:	a0 39 02             	mov    al,ds:0x239
    1674:	ab                   	stos   WORD PTR es:[di],ax
    1675:	91                   	xchg   cx,ax
    1676:	ab                   	stos   WORD PTR es:[di],ax
    1677:	92                   	xchg   dx,ax
    1678:	ab                   	stos   WORD PTR es:[di],ax
    1679:	a0 45 02             	mov    al,ds:0x245
    167c:	40                   	inc    ax
    167d:	ab                   	stos   WORD PTR es:[di],ax
    167e:	a1 36 02             	mov    ax,ds:0x236
    1681:	ab                   	stos   WORD PTR es:[di],ax
    1682:	33 c0                	xor    ax,ax
    1684:	a0 04 07             	mov    al,ds:0x704
    1687:	ab                   	stos   WORD PTR es:[di],ax
    1688:	a0 05 07             	mov    al,ds:0x705
    168b:	ab                   	stos   WORD PTR es:[di],ax
    168c:	a1 06 07             	mov    ax,ds:0x706
    168f:	ab                   	stos   WORD PTR es:[di],ax
    1690:	8b 46 06             	mov    ax,WORD PTR [bp+0x6]
    1693:	8c c2                	mov    dx,es
    1695:	5f                   	pop    di
    1696:	5d                   	pop    bp
    1697:	cb                   	retf
    1698:	55                   	push   bp
    1699:	8b ec                	mov    bp,sp
    169b:	e8 de 03             	call   0x1a7c
    169e:	8b 46 06             	mov    ax,WORD PTR [bp+0x6]
    16a1:	e8 a6 05             	call   0x1c4a
    16a4:	e8 fc 03             	call   0x1aa3
    16a7:	5d                   	pop    bp
    16a8:	cb                   	retf
    16a9:	33 c0                	xor    ax,ax
    16ab:	a2 f4 06             	mov    ds:0x6f4,al
    16ae:	a0 b2 07             	mov    al,ds:0x7b2
    16b1:	cb                   	retf
    16b2:	55                   	push   bp
    16b3:	8b ec                	mov    bp,sp
    16b5:	c6 06 f4 06 00       	mov    BYTE PTR ds:0x6f4,0x0
    16ba:	8b 46 06             	mov    ax,WORD PTR [bp+0x6]
    16bd:	8b 56 08             	mov    dx,WORD PTR [bp+0x8]
    16c0:	e8 ed 04             	call   0x1bb0
    16c3:	5d                   	pop    bp
    16c4:	cb                   	retf
    16c5:	c6 06 f4 06 00       	mov    BYTE PTR ds:0x6f4,0x0
    16ca:	a1 ae 07             	mov    ax,ds:0x7ae
    16cd:	8b 16 b0 07          	mov    dx,WORD PTR ds:0x7b0
    16d1:	cb                   	retf
    16d2:	55                   	push   bp
    16d3:	8b ec                	mov    bp,sp
    16d5:	e8 a4 03             	call   0x1a7c
    16d8:	8b 46 06             	mov    ax,WORD PTR [bp+0x6]
    16db:	83 f8 02             	cmp    ax,0x2
    16de:	77 6f                	ja     0x174f
    16e0:	3c 01                	cmp    al,0x1
    16e2:	74 51                	je     0x1735
    16e4:	0a c0                	or     al,al
    16e6:	b8 00 06             	mov    ax,0x600
    16e9:	75 3f                	jne    0x172a
    16eb:	32 ff                	xor    bh,bh
    16ed:	38 3e 34 02          	cmp    BYTE PTR ds:0x234,bh
    16f1:	74 23                	je     0x1716
    16f3:	81 3e 36 02 13 00    	cmp    WORD PTR ds:0x236,0x13
    16f9:	76 1f                	jbe    0x171a
    16fb:	a1 96 07             	mov    ax,ds:0x796
    16fe:	a3 6a 08             	mov    ds:0x86a,ax
    1701:	a1 98 07             	mov    ax,ds:0x798
    1704:	a3 6c 08             	mov    ds:0x86c,ax
    1707:	33 c9                	xor    cx,cx
    1709:	33 d2                	xor    dx,dx
    170b:	33 c0                	xor    ax,ax
    170d:	ff 16 77 02          	call   WORD PTR ds:0x277
    1711:	e8 55 1e             	call   0x3569
    1714:	eb 17                	jmp    0x172d
    1716:	8a 3e b3 07          	mov    bh,BYTE PTR ds:0x7b3
    171a:	33 c9                	xor    cx,cx
    171c:	8a 16 38 02          	mov    dl,BYTE PTR ds:0x238
    1720:	4a                   	dec    dx
    1721:	8a 36 39 02          	mov    dh,BYTE PTR ds:0x239
    1725:	e8 ea 06             	call   0x1e12
    1728:	eb 03                	jmp    0x172d
    172a:	e8 71 fc             	call   0x139e
    172d:	e8 34 04             	call   0x1b64
    1730:	e8 3a 04             	call   0x1b6d
    1733:	eb 15                	jmp    0x174a
    1735:	33 c0                	xor    ax,ax
    1737:	38 06 34 02          	cmp    BYTE PTR ds:0x234,al
    173b:	75 07                	jne    0x1744
    173d:	c6 06 f4 06 fd       	mov    BYTE PTR ds:0x6f4,0xfd
    1742:	eb 06                	jmp    0x174a
    1744:	a2 f5 06             	mov    ds:0x6f5,al
    1747:	e8 ee 1d             	call   0x3538
    174a:	e8 56 03             	call   0x1aa3
    174d:	5d                   	pop    bp
    174e:	cb                   	retf
    174f:	c6 06 f4 06 fc       	mov    BYTE PTR ds:0x6f4,0xfc
    1754:	eb f4                	jmp    0x174a
    1756:	55                   	push   bp
    1757:	8b ec                	mov    bp,sp
    1759:	e8 20 03             	call   0x1a7c
    175c:	8b 46 06             	mov    ax,WORD PTR [bp+0x6]
    175f:	48                   	dec    ax
    1760:	8b 4e 0a             	mov    cx,WORD PTR [bp+0xa]
    1763:	49                   	dec    cx
    1764:	3b c1                	cmp    ax,cx
    1766:	7e 06                	jle    0x176e
    1768:	91                   	xchg   cx,ax
    1769:	c6 06 f4 06 03       	mov    BYTE PTR ds:0x6f4,0x3
    176e:	33 db                	xor    bx,bx
    1770:	8a 1e 39 02          	mov    bl,BYTE PTR ds:0x239
    1774:	e8 e1 05             	call   0x1d58
    1777:	a3 d5 07             	mov    ds:0x7d5,ax
    177a:	8b c1                	mov    ax,cx
    177c:	e8 d9 05             	call   0x1d58
    177f:	a3 d9 07             	mov    ds:0x7d9,ax
    1782:	8b 46 08             	mov    ax,WORD PTR [bp+0x8]
    1785:	48                   	dec    ax
    1786:	8b 4e 0c             	mov    cx,WORD PTR [bp+0xc]
    1789:	49                   	dec    cx
    178a:	3b c1                	cmp    ax,cx
    178c:	7e 06                	jle    0x1794
    178e:	91                   	xchg   cx,ax
    178f:	c6 06 f4 06 03       	mov    BYTE PTR ds:0x6f4,0x3
    1794:	33 db                	xor    bx,bx
    1796:	8a 1e 38 02          	mov    bl,BYTE PTR ds:0x238
    179a:	e8 bb 05             	call   0x1d58
    179d:	a3 d7 07             	mov    ds:0x7d7,ax
    17a0:	8b c1                	mov    ax,cx
    17a2:	e8 b3 05             	call   0x1d58
    17a5:	a3 db 07             	mov    ds:0x7db,ax
    17a8:	2b c0                	sub    ax,ax
    17aa:	8b d8                	mov    bx,ax
    17ac:	e8 b7 fc             	call   0x1466
    17af:	e8 f1 02             	call   0x1aa3
    17b2:	5d                   	pop    bp
    17b3:	cb                   	retf
    17b4:	55                   	push   bp
    17b5:	8b ec                	mov    bp,sp
    17b7:	57                   	push   di
    17b8:	c6 06 f4 06 00       	mov    BYTE PTR ds:0x6f4,0x0
    17bd:	c4 7e 06             	les    di,DWORD PTR [bp+0x6]
    17c0:	a1 d5 07             	mov    ax,ds:0x7d5
    17c3:	40                   	inc    ax
    17c4:	ab                   	stos   WORD PTR es:[di],ax
    17c5:	c4 7e 0a             	les    di,DWORD PTR [bp+0xa]
    17c8:	a1 d7 07             	mov    ax,ds:0x7d7
    17cb:	40                   	inc    ax
    17cc:	ab                   	stos   WORD PTR es:[di],ax
    17cd:	c4 7e 0e             	les    di,DWORD PTR [bp+0xe]
    17d0:	a1 d9 07             	mov    ax,ds:0x7d9
    17d3:	40                   	inc    ax
    17d4:	ab                   	stos   WORD PTR es:[di],ax
    17d5:	c4 7e 12             	les    di,DWORD PTR [bp+0x12]
    17d8:	a1 db 07             	mov    ax,ds:0x7db
    17db:	40                   	inc    ax
    17dc:	ab                   	stos   WORD PTR es:[di],ax
    17dd:	5f                   	pop    di
    17de:	5d                   	pop    bp
    17df:	cb                   	retf
    17e0:	55                   	push   bp
    17e1:	8b ec                	mov    bp,sp
    17e3:	e8 96 02             	call   0x1a7c
    17e6:	8b 46 06             	mov    ax,WORD PTR [bp+0x6]
    17e9:	0b c0                	or     ax,ax
    17eb:	74 17                	je     0x1804
    17ed:	9c                   	pushf
    17ee:	79 02                	jns    0x17f2
    17f0:	f7 d8                	neg    ax
    17f2:	b4 06                	mov    ah,0x6
    17f4:	9d                   	popf
    17f5:	79 02                	jns    0x17f9
    17f7:	b4 07                	mov    ah,0x7
    17f9:	e8 a2 fb             	call   0x139e
    17fc:	e8 6e 03             	call   0x1b6d
    17ff:	e8 a1 02             	call   0x1aa3
    1802:	5d                   	pop    bp
    1803:	cb                   	retf
    1804:	c6 06 f4 06 01       	mov    BYTE PTR ds:0x6f4,0x1
    1809:	eb f4                	jmp    0x17ff
    180b:	00 55 8b             	add    BYTE PTR [di-0x75],dl
    180e:	ec                   	in     al,dx
    180f:	e8 6a 02             	call   0x1a7c
    1812:	9c                   	pushf
    1813:	33 c0                	xor    ax,ax
    1815:	a0 9c 02             	mov    al,ds:0x29c
    1818:	8b 5e 06             	mov    bx,WORD PTR [bp+0x6]
    181b:	0a df                	or     bl,bh
    181d:	74 02                	je     0x1821
    181f:	b3 ff                	mov    bl,0xff
    1821:	88 1e 9c 02          	mov    BYTE PTR ds:0x29c,bl
    1825:	9d                   	popf
    1826:	75 06                	jne    0x182e
    1828:	50                   	push   ax
    1829:	e8 44 05             	call   0x1d70
    182c:	58                   	pop    ax
    182d:	3d d0 e8             	cmp    ax,0xe8d0
    1830:	24 01                	and    al,0x1
    1832:	e8 6e 02             	call   0x1aa3
    1835:	5d                   	pop    bp
    1836:	cb                   	retf
    1837:	e8 42 02             	call   0x1a7c
    183a:	75 07                	jne    0x1843
    183c:	a1 30 02             	mov    ax,ds:0x230
    183f:	e8 61 02             	call   0x1aa3
    1842:	cb                   	retf
    1843:	c6 06 f4 06 fd       	mov    BYTE PTR ds:0x6f4,0xfd
    1848:	b8 ff ff             	mov    ax,0xffff
    184b:	eb f2                	jmp    0x183f
    184d:	55                   	push   bp
    184e:	8b ec                	mov    bp,sp
    1850:	e8 29 02             	call   0x1a7c
    1853:	75 19                	jne    0x186e
    1855:	ff 36 30 02          	push   WORD PTR ds:0x230
    1859:	8b 46 06             	mov    ax,WORD PTR [bp+0x6]
    185c:	e8 56 05             	call   0x1db5
    185f:	a3 28 02             	mov    ds:0x228,ax
    1862:	e8 2b 05             	call   0x1d90
    1865:	e8 08 05             	call   0x1d70
    1868:	58                   	pop    ax
    1869:	e8 37 02             	call   0x1aa3
    186c:	5d                   	pop    bp
    186d:	cb                   	retf
    186e:	c6 06 f4 06 fd       	mov    BYTE PTR ds:0x6f4,0xfd
    1873:	b8 ff ff             	mov    ax,0xffff
    1876:	eb f1                	jmp    0x1869
    1878:	a0 f4 06             	mov    al,ds:0x6f4
    187b:	98                   	cbw
    187c:	cb                   	retf
    187d:	33 d2                	xor    dx,dx
    187f:	86 16 17 02          	xchg   BYTE PTR ds:0x217,dl
    1883:	0a d2                	or     dl,dl
    1885:	74 12                	je     0x1899
    1887:	88 16 39 02          	mov    BYTE PTR ds:0x239,dl
    188b:	e8 22 00             	call   0x18b0
    188e:	80 fa ff             	cmp    dl,0xff
    1891:	75 02                	jne    0x1895
    1893:	8a d0                	mov    dl,al
    1895:	3a d0                	cmp    dl,al
    1897:	74 12                	je     0x18ab
    1899:	b2 18                	mov    dl,0x18
    189b:	33 c9                	xor    cx,cx
    189d:	33 db                	xor    bx,bx
    189f:	b8 30 11             	mov    ax,0x1130
    18a2:	06                   	push   es
    18a3:	e8 f0 07             	call   0x2096
    18a6:	07                   	pop    es
    18a7:	42                   	inc    dx
    18a8:	91                   	xchg   cx,ax
    18a9:	f6 e2                	mul    dl
    18ab:	88 16 39 02          	mov    BYTE PTR ds:0x239,dl
    18af:	c3                   	ret
    18b0:	8b 0e 04 07          	mov    cx,WORD PTR ds:0x704
    18b4:	f6 c1 1c             	test   cl,0x1c
    18b7:	74 4b                	je     0x1904
    18b9:	a1 36 02             	mov    ax,ds:0x236
    18bc:	83 f8 10             	cmp    ax,0x10
    18bf:	76 10                	jbe    0x18d1
    18c1:	f6 c1 40             	test   cl,0x40
    18c4:	74 05                	je     0x18cb
    18c6:	83 f8 40             	cmp    ax,0x40
    18c9:	74 39                	je     0x1904
    18cb:	a0 39 02             	mov    al,ds:0x239
    18ce:	e9 84 0e             	jmp    0x2755
    18d1:	bb 06 02             	mov    bx,0x206
    18d4:	d7                   	xlat   BYTE PTR ds:[bx]
    18d5:	f6 c1 08             	test   cl,0x8
    18d8:	75 07                	jne    0x18e1
    18da:	f6 c1 10             	test   cl,0x10
    18dd:	75 25                	jne    0x1904
    18df:	24 05                	and    al,0x5
    18e1:	93                   	xchg   bx,ax
    18e2:	a0 39 02             	mov    al,ds:0x239
    18e5:	3c ff                	cmp    al,0xff
    18e7:	75 02                	jne    0x18eb
    18e9:	b0 32                	mov    al,0x32
    18eb:	3c 32                	cmp    al,0x32
    18ed:	75 07                	jne    0x18f6
    18ef:	f6 c3 08             	test   bl,0x8
    18f2:	75 12                	jne    0x1906
    18f4:	b0 2b                	mov    al,0x2b
    18f6:	3c 2b                	cmp    al,0x2b
    18f8:	75 0a                	jne    0x1904
    18fa:	f6 c3 04             	test   bl,0x4
    18fd:	74 05                	je     0x1904
    18ff:	f6 c5 02             	test   ch,0x2
    1902:	74 02                	je     0x1906
    1904:	b0 19                	mov    al,0x19
    1906:	a2 39 02             	mov    ds:0x239,al
    1909:	c3                   	ret
    190a:	e8 9d 07             	call   0x20aa
    190d:	75 2a                	jne    0x1939
    190f:	a0 39 02             	mov    al,ds:0x239
    1912:	3c 19                	cmp    al,0x19
    1914:	74 20                	je     0x1936
    1916:	24 01                	and    al,0x1
    1918:	0c 06                	or     al,0x6
    191a:	80 3e 38 02 28       	cmp    BYTE PTR ds:0x238,0x28
    191f:	74 02                	je     0x1923
    1921:	d0 e8                	shr    al,1
    1923:	f6 06 04 07 04       	test   BYTE PTR ds:0x704,0x4
    1928:	74 09                	je     0x1933
    192a:	83 3e 06 07 40       	cmp    WORD PTR ds:0x706,0x40
    192f:	77 02                	ja     0x1933
    1931:	d0 e8                	shr    al,1
    1933:	a2 45 02             	mov    ds:0x245,al
    1936:	e8 ef 1e             	call   0x3828
    1939:	c3                   	ret
    193a:	e8 6d 07             	call   0x20aa
    193d:	74 27                	je     0x1966
    193f:	e8 57 1d             	call   0x3699
    1942:	a1 62 08             	mov    ax,ds:0x862
    1945:	a3 aa 07             	mov    ds:0x7aa,ax
    1948:	a1 64 08             	mov    ax,ds:0x864
    194b:	a3 ac 07             	mov    ds:0x7ac,ax
    194e:	c7 06 b4 07 ff ff    	mov    WORD PTR ds:0x7b4,0xffff
    1954:	c6 06 fe 06 03       	mov    BYTE PTR ds:0x6fe,0x3
    1959:	80 3e 34 02 01       	cmp    BYTE PTR ds:0x234,0x1
    195e:	75 06                	jne    0x1966
    1960:	b8 03 00             	mov    ax,0x3
    1963:	e8 47 03             	call   0x1cad
    1966:	33 c0                	xor    ax,ax
    1968:	a3 ae 07             	mov    ds:0x7ae,ax
    196b:	a3 b0 07             	mov    ds:0x7b0,ax
    196e:	a0 46 02             	mov    al,ds:0x246
    1971:	e8 d6 02             	call   0x1c4a
    1974:	33 c0                	xor    ax,ax
    1976:	a3 d7 07             	mov    ds:0x7d7,ax
    1979:	a3 d5 07             	mov    ds:0x7d5,ax
    197c:	a2 dd 07             	mov    ds:0x7dd,al
    197f:	a2 df 07             	mov    ds:0x7df,al
    1982:	a2 be 07             	mov    ds:0x7be,al
    1985:	a2 f5 06             	mov    ds:0x6f5,al
    1988:	40                   	inc    ax
    1989:	a2 de 07             	mov    ds:0x7de,al
    198c:	a0 38 02             	mov    al,ds:0x238
    198f:	48                   	dec    ax
    1990:	a3 db 07             	mov    ds:0x7db,ax
    1993:	a0 39 02             	mov    al,ds:0x239
    1996:	48                   	dec    ax
    1997:	a3 d9 07             	mov    ds:0x7d9,ax
    199a:	40                   	inc    ax
    199b:	c3                   	ret
    199c:	e8 6b 1d             	call   0x370a
    199f:	33 c0                	xor    ax,ax
    19a1:	38 06 e4 02          	cmp    BYTE PTR ds:0x2e4,al
    19a5:	75 0b                	jne    0x19b2
    19a7:	8e c0                	mov    es,ax
    19a9:	40                   	inc    ax
    19aa:	26 22 06 87 04       	and    al,BYTE PTR es:0x487
    19af:	a2 f6 06             	mov    ds:0x6f6,al
    19b2:	e8 7f 04             	call   0x1e34
    19b5:	b4 03                	mov    ah,0x3
    19b7:	e8 dc 06             	call   0x2096
    19ba:	33 c0                	xor    ax,ax
    19bc:	86 f0                	xchg   al,dh
    19be:	89 16 d3 07          	mov    WORD PTR ds:0x7d3,dx
    19c2:	a3 d1 07             	mov    ds:0x7d1,ax
    19c5:	a1 36 02             	mov    ax,ds:0x236
    19c8:	3d 13 00             	cmp    ax,0x13
    19cb:	76 1f                	jbe    0x19ec
    19cd:	f6 06 04 07 50       	test   BYTE PTR ds:0x704,0x50
    19d2:	74 05                	je     0x19d9
    19d4:	e8 62 13             	call   0x2d39
    19d7:	eb 1b                	jmp    0x19f4
    19d9:	83 f8 6a             	cmp    ax,0x6a
    19dc:	75 05                	jne    0x19e3
    19de:	e8 47 0d             	call   0x2728
    19e1:	eb 11                	jmp    0x19f4
    19e3:	3c 40                	cmp    al,0x40
    19e5:	75 05                	jne    0x19ec
    19e7:	e8 15 1a             	call   0x33ff
    19ea:	eb 08                	jmp    0x19f4
    19ec:	8b d8                	mov    bx,ax
    19ee:	d1 e3                	shl    bx,1
    19f0:	ff 97 de 01          	call   WORD PTR [bx+0x1de]
    19f4:	e8 86 fe             	call   0x187d
    19f7:	e8 b0 06             	call   0x20aa
    19fa:	75 0d                	jne    0x1a09
    19fc:	0b c0                	or     ax,ax
    19fe:	74 03                	je     0x1a03
    1a00:	a3 3c 02             	mov    ds:0x23c,ax
    1a03:	a1 28 02             	mov    ax,ds:0x228
    1a06:	e8 87 03             	call   0x1d90
    1a09:	e8 fe fe             	call   0x190a
    1a0c:	a1 32 02             	mov    ax,ds:0x232
    1a0f:	ff 16 52 02          	call   WORD PTR ds:0x252
    1a13:	e8 c5 fb             	call   0x15db
    1a16:	e8 21 ff             	call   0x193a
    1a19:	cb                   	retf
    1a1a:	80 3e e4 02 00       	cmp    BYTE PTR ds:0x2e4,0x0
    1a1f:	75 19                	jne    0x1a3a
    1a21:	f6 06 04 07 0c       	test   BYTE PTR ds:0x704,0xc
    1a26:	74 12                	je     0x1a3a
    1a28:	33 c0                	xor    ax,ax
    1a2a:	8e c0                	mov    es,ax
    1a2c:	a0 f6 06             	mov    al,ds:0x6f6
    1a2f:	26 80 26 87 04 fe    	and    BYTE PTR es:0x487,0xfe
    1a35:	26 08 06 87 04       	or     BYTE PTR es:0x487,al
    1a3a:	cb                   	retf
    1a3b:	00 ff                	add    bh,bh
    1a3d:	ff                   	(bad)
    1a3e:	ff                   	(bad)
    1a3f:	ff 00                	inc    WORD PTR [bx+si]
    1a41:	2a 00                	sub    al,BYTE PTR [bx+si]
    1a43:	00 2a                	add    BYTE PTR [bp+si],ch
    1a45:	00 00                	add    BYTE PTR [bx+si],al
    1a47:	00 2a                	add    BYTE PTR [bp+si],ch
    1a49:	15 00 00             	adc    ax,0x0
    1a4c:	ff                   	(bad)
    1a4d:	ff                   	(bad)
    1a4e:	ff                   	(bad)
    1a4f:	ff 00                	inc    WORD PTR [bx+si]
    1a51:	2a 2a                	sub    ch,BYTE PTR [bp+si]
    1a53:	00 2a                	add    BYTE PTR [bp+si],ch
    1a55:	00 2a                	add    BYTE PTR [bp+si],ch
    1a57:	00 2a                	add    BYTE PTR [bp+si],ch
    1a59:	2a 2a                	sub    ch,BYTE PTR [bp+si]
    1a5b:	00 ff                	add    bh,bh
    1a5d:	ff                   	(bad)
    1a5e:	ff                   	(bad)
    1a5f:	ff 15                	call   WORD PTR [di]
    1a61:	3f                   	aas
    1a62:	15 00 3f             	adc    ax,0x3f00
    1a65:	15 15 00             	adc    ax,0x15
    1a68:	3f                   	aas
    1a69:	3f                   	aas
    1a6a:	15 00 ff             	adc    ax,0xff00
    1a6d:	ff                   	(bad)
    1a6e:	ff                   	(bad)
    1a6f:	ff 15                	call   WORD PTR [di]
    1a71:	3f                   	aas
    1a72:	3f                   	aas
    1a73:	00 3f                	add    BYTE PTR [bx],bh
    1a75:	15 3f 00             	adc    ax,0x3f
    1a78:	3f                   	aas
    1a79:	3f                   	aas
    1a7a:	3f                   	aas
    1a7b:	00 e8                	add    al,ch
    1a7d:	6b 39 80             	imul   di,WORD PTR [bx+di],0xff80
    1a80:	3e 34 02             	ds xor al,0x2
    1a83:	00 74 17             	add    BYTE PTR [si+0x17],dh
    1a86:	c7 06 18 02 ff ff    	mov    WORD PTR ds:0x218,0xffff
    1a8c:	80 3e df 07 00       	cmp    BYTE PTR ds:0x7df,0x0
    1a91:	74 08                	je     0x1a9b
    1a93:	e8 38 00             	call   0x1ace
    1a96:	c6 06 df 07 00       	mov    BYTE PTR ds:0x7df,0x0
    1a9b:	0b e4                	or     sp,sp
    1a9d:	c6 06 f4 06 00       	mov    BYTE PTR ds:0x6f4,0x0
    1aa2:	c3                   	ret
    1aa3:	80 3e 34 02 00       	cmp    BYTE PTR ds:0x234,0x0
    1aa8:	74 20                	je     0x1aca
    1aaa:	80 3e 9c 02 00       	cmp    BYTE PTR ds:0x29c,0x0
    1aaf:	7d 12                	jge    0x1ac3
    1ab1:	80 3e df 07 00       	cmp    BYTE PTR ds:0x7df,0x0
    1ab6:	75 0b                	jne    0x1ac3
    1ab8:	50                   	push   ax
    1ab9:	52                   	push   dx
    1aba:	e8 11 00             	call   0x1ace
    1abd:	5a                   	pop    dx
    1abe:	58                   	pop    ax
    1abf:	fe 06 df 07          	inc    BYTE PTR ds:0x7df
    1ac3:	83 3e 18 02 ff       	cmp    WORD PTR ds:0x218,0xffff
    1ac8:	75 01                	jne    0x1acb
    1aca:	c3                   	ret
    1acb:	e9 c2 14             	jmp    0x2f90
    1ace:	e8 9c 00             	call   0x1b6d
    1ad1:	80 3e 34 02 02       	cmp    BYTE PTR ds:0x234,0x2
    1ad6:	77 1d                	ja     0x1af5
    1ad8:	33 db                	xor    bx,bx
    1ada:	8e c3                	mov    es,bx
    1adc:	bb 7c 00             	mov    bx,0x7c
    1adf:	26 ff 77 02          	push   WORD PTR es:[bx+0x2]
    1ae3:	26 ff 37             	push   WORD PTR es:[bx]
    1ae6:	06                   	push   es
    1ae7:	53                   	push   bx
    1ae8:	26 c7 07 1a 02       	mov    WORD PTR es:[bx],0x21a
    1aed:	26 8c 5f 02          	mov    WORD PTR es:[bx+0x2],ds
    1af1:	b0 80                	mov    al,0x80
    1af3:	eb 09                	jmp    0x1afe
    1af5:	83 3e 36 02 13       	cmp    WORD PTR ds:0x236,0x13
    1afa:	74 2b                	je     0x1b27
    1afc:	b0 db                	mov    al,0xdb
    1afe:	8a 1e b3 07          	mov    bl,BYTE PTR ds:0x7b3
    1b02:	80 cb 80             	or     bl,0x80
    1b05:	8a 3e 32 02          	mov    bh,BYTE PTR ds:0x232
    1b09:	b9 01 00             	mov    cx,0x1
    1b0c:	55                   	push   bp
    1b0d:	56                   	push   si
    1b0e:	57                   	push   di
    1b0f:	b4 09                	mov    ah,0x9
    1b11:	cd 10                	int    0x10
    1b13:	5f                   	pop    di
    1b14:	5e                   	pop    si
    1b15:	5d                   	pop    bp
    1b16:	80 3e 34 02 02       	cmp    BYTE PTR ds:0x234,0x2
    1b1b:	77 09                	ja     0x1b26
    1b1d:	5b                   	pop    bx
    1b1e:	07                   	pop    es
    1b1f:	26 8f 07             	pop    WORD PTR es:[bx]
    1b22:	26 8f 47 02          	pop    WORD PTR es:[bx+0x2]
    1b26:	c3                   	ret
    1b27:	a1 d5 07             	mov    ax,ds:0x7d5
    1b2a:	03 06 d1 07          	add    ax,WORD PTR ds:0x7d1
    1b2e:	8b 16 d7 07          	mov    dx,WORD PTR ds:0x7d7
    1b32:	03 16 d3 07          	add    dx,WORD PTR ds:0x7d3
    1b36:	b1 03                	mov    cl,0x3
    1b38:	d3 e0                	shl    ax,cl
    1b3a:	d3 e2                	shl    dx,cl
    1b3c:	8b ca                	mov    cx,dx
    1b3e:	8b d0                	mov    dx,ax
    1b40:	ff 16 6b 02          	call   WORD PTR ds:0x26b
    1b44:	a0 b3 07             	mov    al,ds:0x7b3
    1b47:	8a e0                	mov    ah,al
    1b49:	c4 1e 0a 07          	les    bx,DWORD PTR ds:0x70a
    1b4d:	b9 08 00             	mov    cx,0x8
    1b50:	51                   	push   cx
    1b51:	b9 04 00             	mov    cx,0x4
    1b54:	26 31 07             	xor    WORD PTR es:[bx],ax
    1b57:	43                   	inc    bx
    1b58:	43                   	inc    bx
    1b59:	e2 f9                	loop   0x1b54
    1b5b:	59                   	pop    cx
    1b5c:	81 c3 38 01          	add    bx,0x138
    1b60:	e2 ee                	loop   0x1b50
    1b62:	eb c2                	jmp    0x1b26
    1b64:	33 c0                	xor    ax,ax
    1b66:	a3 d3 07             	mov    ds:0x7d3,ax
    1b69:	a3 d1 07             	mov    ds:0x7d1,ax
    1b6c:	c3                   	ret
    1b6d:	8a 36 d5 07          	mov    dh,BYTE PTR ds:0x7d5
    1b71:	02 36 d1 07          	add    dh,BYTE PTR ds:0x7d1
    1b75:	8a 16 d7 07          	mov    dl,BYTE PTR ds:0x7d7
    1b79:	02 16 d3 07          	add    dl,BYTE PTR ds:0x7d3
    1b7d:	8a 3e 32 02          	mov    bh,BYTE PTR ds:0x232
    1b81:	55                   	push   bp
    1b82:	56                   	push   si
    1b83:	57                   	push   di
    1b84:	b4 02                	mov    ah,0x2
    1b86:	cd 10                	int    0x10
    1b88:	5f                   	pop    di
    1b89:	5e                   	pop    si
    1b8a:	5d                   	pop    bp
    1b8b:	c3                   	ret
    1b8c:	8a 1e 40 02          	mov    bl,BYTE PTR ds:0x240
    1b90:	0a e4                	or     ah,ah
    1b92:	75 04                	jne    0x1b98
    1b94:	3a c3                	cmp    al,bl
    1b96:	76 09                	jbe    0x1ba1
    1b98:	8a c3                	mov    al,bl
    1b9a:	32 e4                	xor    ah,ah
    1b9c:	c6 06 f4 06 03       	mov    BYTE PTR ds:0x6f4,0x3
    1ba1:	86 06 46 02          	xchg   BYTE PTR ds:0x246,al
    1ba5:	c3                   	ret
    1ba6:	83 e0 07             	and    ax,0x7
    1ba9:	c6 06 f4 06 03       	mov    BYTE PTR ds:0x6f4,0x3
    1bae:	eb 22                	jmp    0x1bd2
    1bb0:	56                   	push   si
    1bb1:	57                   	push   di
    1bb2:	8b 36 ae 07          	mov    si,WORD PTR ds:0x7ae
    1bb6:	8b 3e b0 07          	mov    di,WORD PTR ds:0x7b0
    1bba:	3b d7                	cmp    dx,di
    1bbc:	75 04                	jne    0x1bc2
    1bbe:	3b c6                	cmp    ax,si
    1bc0:	74 7a                	je     0x1c3c
    1bc2:	80 3e 34 02 00       	cmp    BYTE PTR ds:0x234,0x0
    1bc7:	75 17                	jne    0x1be0
    1bc9:	0b d2                	or     dx,dx
    1bcb:	75 d9                	jne    0x1ba6
    1bcd:	83 f8 07             	cmp    ax,0x7
    1bd0:	77 d4                	ja     0x1ba6
    1bd2:	a3 ae 07             	mov    ds:0x7ae,ax
    1bd5:	c7 06 b0 07 00 00    	mov    WORD PTR ds:0x7b0,0x0
    1bdb:	e8 95 00             	call   0x1c73
    1bde:	eb 58                	jmp    0x1c38
    1be0:	83 3e 36 02 06       	cmp    WORD PTR ds:0x236,0x6
    1be5:	74 58                	je     0x1c3f
    1be7:	f6 06 04 07 40       	test   BYTE PTR ds:0x704,0x40
    1bec:	74 07                	je     0x1bf5
    1bee:	83 3e 36 02 40       	cmp    WORD PTR ds:0x236,0x40
    1bf3:	74 4a                	je     0x1c3f
    1bf5:	e8 f2 37             	call   0x53ea
    1bf8:	50                   	push   ax
    1bf9:	52                   	push   dx
    1bfa:	80 3e 34 02 01       	cmp    BYTE PTR ds:0x234,0x1
    1bff:	75 26                	jne    0x1c27
    1c01:	f6 06 04 07 1c       	test   BYTE PTR ds:0x704,0x1c
    1c06:	75 1f                	jne    0x1c27
    1c08:	33 db                	xor    bx,bx
    1c0a:	ff 16 58 02          	call   WORD PTR ds:0x258
    1c0e:	8a d8                	mov    bl,al
    1c10:	72 1b                	jb     0x1c2d
    1c12:	d0 e0                	shl    al,1
    1c14:	24 10                	and    al,0x10
    1c16:	0a d8                	or     bl,al
    1c18:	32 ff                	xor    bh,bh
    1c1a:	55                   	push   bp
    1c1b:	56                   	push   si
    1c1c:	57                   	push   di
    1c1d:	b4 0b                	mov    ah,0xb
    1c1f:	cd 10                	int    0x10
    1c21:	5f                   	pop    di
    1c22:	5e                   	pop    si
    1c23:	5d                   	pop    bp
    1c24:	f8                   	clc
    1c25:	eb 06                	jmp    0x1c2d
    1c27:	32 db                	xor    bl,bl
    1c29:	ff 16 56 02          	call   WORD PTR ds:0x256
    1c2d:	5a                   	pop    dx
    1c2e:	58                   	pop    ax
    1c2f:	72 0e                	jb     0x1c3f
    1c31:	a3 ae 07             	mov    ds:0x7ae,ax
    1c34:	89 16 b0 07          	mov    WORD PTR ds:0x7b0,dx
    1c38:	8b c6                	mov    ax,si
    1c3a:	8b d7                	mov    dx,di
    1c3c:	5f                   	pop    di
    1c3d:	5e                   	pop    si
    1c3e:	c3                   	ret
    1c3f:	c6 06 f4 06 fc       	mov    BYTE PTR ds:0x6f4,0xfc
    1c44:	b8 ff ff             	mov    ax,0xffff
    1c47:	99                   	cwd
    1c48:	eb f2                	jmp    0x1c3c
    1c4a:	8a 3e 40 02          	mov    bh,BYTE PTR ds:0x240
    1c4e:	0a e4                	or     ah,ah
    1c50:	75 0e                	jne    0x1c60
    1c52:	8a df                	mov    bl,bh
    1c54:	38 26 34 02          	cmp    BYTE PTR ds:0x234,ah
    1c58:	75 02                	jne    0x1c5c
    1c5a:	b3 1f                	mov    bl,0x1f
    1c5c:	3a c3                	cmp    al,bl
    1c5e:	76 09                	jbe    0x1c69
    1c60:	8a c7                	mov    al,bh
    1c62:	32 e4                	xor    ah,ah
    1c64:	c6 06 f4 06 03       	mov    BYTE PTR ds:0x6f4,0x3
    1c69:	86 06 b2 07          	xchg   BYTE PTR ds:0x7b2,al
    1c6d:	50                   	push   ax
    1c6e:	e8 02 00             	call   0x1c73
    1c71:	58                   	pop    ax
    1c72:	c3                   	ret
    1c73:	a0 b2 07             	mov    al,ds:0x7b2
    1c76:	80 3e 34 02 00       	cmp    BYTE PTR ds:0x234,0x0
    1c7b:	75 1e                	jne    0x1c9b
    1c7d:	24 0f                	and    al,0xf
    1c7f:	8a 1e b2 07          	mov    bl,BYTE PTR ds:0x7b2
    1c83:	80 e3 10             	and    bl,0x10
    1c86:	b1 03                	mov    cl,0x3
    1c88:	d2 e3                	shl    bl,cl
    1c8a:	0a c3                	or     al,bl
    1c8c:	8a 1e ae 07          	mov    bl,BYTE PTR ds:0x7ae
    1c90:	b1 04                	mov    cl,0x4
    1c92:	d2 e3                	shl    bl,cl
    1c94:	80 e3 70             	and    bl,0x70
    1c97:	0a c3                	or     al,bl
    1c99:	eb 0e                	jmp    0x1ca9
    1c9b:	80 3e 5d 02 02       	cmp    BYTE PTR ds:0x25d,0x2
    1ca0:	75 07                	jne    0x1ca9
    1ca2:	ff 16 77 02          	call   WORD PTR ds:0x277
    1ca6:	a0 09 07             	mov    al,ds:0x709
    1ca9:	a2 b3 07             	mov    ds:0x7b3,al
    1cac:	c3                   	ret
    1cad:	56                   	push   si
    1cae:	80 3e 34 02 04       	cmp    BYTE PTR ds:0x234,0x4
    1cb3:	75 20                	jne    0x1cd5
    1cb5:	83 f8 0f             	cmp    ax,0xf
    1cb8:	77 27                	ja     0x1ce1
    1cba:	33 db                	xor    bx,bx
    1cbc:	8e c3                	mov    es,bx
    1cbe:	26 8a 1e 66 04       	mov    bl,BYTE PTR es:0x466
    1cc3:	80 e3 0f             	and    bl,0xf
    1cc6:	93                   	xchg   bx,ax
    1cc7:	50                   	push   ax
    1cc8:	55                   	push   bp
    1cc9:	56                   	push   si
    1cca:	57                   	push   di
    1ccb:	b4 0b                	mov    ah,0xb
    1ccd:	cd 10                	int    0x10
    1ccf:	5f                   	pop    di
    1cd0:	5e                   	pop    si
    1cd1:	5d                   	pop    bp
    1cd2:	58                   	pop    ax
    1cd3:	eb 17                	jmp    0x1cec
    1cd5:	80 3e 34 02 01       	cmp    BYTE PTR ds:0x234,0x1
    1cda:	75 08                	jne    0x1ce4
    1cdc:	83 f8 03             	cmp    ax,0x3
    1cdf:	76 0d                	jbe    0x1cee
    1ce1:	b0 fc                	mov    al,0xfc
    1ce3:	3d b0 fd             	cmp    ax,0xfdb0
    1ce6:	a2 f4 06             	mov    ds:0x6f4,al
    1ce9:	b8 ff ff             	mov    ax,0xffff
    1cec:	eb 68                	jmp    0x1d56
    1cee:	f6 06 04 07 1c       	test   BYTE PTR ds:0x704,0x1c
    1cf3:	74 18                	je     0x1d0d
    1cf5:	50                   	push   ax
    1cf6:	8b d8                	mov    bx,ax
    1cf8:	b1 04                	mov    cl,0x4
    1cfa:	d3 e3                	shl    bx,cl
    1cfc:	8d b7 bc 07          	lea    si,[bx+0x7bc]
    1d00:	0e                   	push   cs
    1d01:	07                   	pop    es
    1d02:	ff 16 5a 02          	call   WORD PTR ds:0x25a
    1d06:	58                   	pop    ax
    1d07:	86 06 f8 06          	xchg   BYTE PTR ds:0x6f8,al
    1d0b:	eb 49                	jmp    0x1d56
    1d0d:	2b db                	sub    bx,bx
    1d0f:	8e c3                	mov    es,bx
    1d11:	26 8a 26 66 04       	mov    ah,BYTE PTR es:0x466
    1d16:	50                   	push   ax
    1d17:	b7 01                	mov    bh,0x1
    1d19:	8a d8                	mov    bl,al
    1d1b:	80 e3 01             	and    bl,0x1
    1d1e:	55                   	push   bp
    1d1f:	56                   	push   si
    1d20:	57                   	push   di
    1d21:	b4 0b                	mov    ah,0xb
    1d23:	cd 10                	int    0x10
    1d25:	5f                   	pop    di
    1d26:	5e                   	pop    si
    1d27:	5d                   	pop    bp
    1d28:	58                   	pop    ax
    1d29:	50                   	push   ax
    1d2a:	24 02                	and    al,0x2
    1d2c:	b1 03                	mov    cl,0x3
    1d2e:	d2 e0                	shl    al,cl
    1d30:	8a d8                	mov    bl,al
    1d32:	80 e4 0f             	and    ah,0xf
    1d35:	0a dc                	or     bl,ah
    1d37:	b7 00                	mov    bh,0x0
    1d39:	55                   	push   bp
    1d3a:	56                   	push   si
    1d3b:	57                   	push   di
    1d3c:	b4 0b                	mov    ah,0xb
    1d3e:	cd 10                	int    0x10
    1d40:	5f                   	pop    di
    1d41:	5e                   	pop    si
    1d42:	5d                   	pop    bp
    1d43:	58                   	pop    ax
    1d44:	b1 04                	mov    cl,0x4
    1d46:	d2 fc                	sar    ah,cl
    1d48:	8a c4                	mov    al,ah
    1d4a:	24 01                	and    al,0x1
    1d4c:	d0 e0                	shl    al,1
    1d4e:	80 e4 02             	and    ah,0x2
    1d51:	d0 ec                	shr    ah,1
    1d53:	0a c4                	or     al,ah
    1d55:	98                   	cbw
    1d56:	5e                   	pop    si
    1d57:	c3                   	ret
    1d58:	0b c0                	or     ax,ax
    1d5a:	7d 07                	jge    0x1d63
    1d5c:	2b c0                	sub    ax,ax
    1d5e:	c6 06 f4 06 03       	mov    BYTE PTR ds:0x6f4,0x3
    1d63:	3b c3                	cmp    ax,bx
    1d65:	7c 08                	jl     0x1d6f
    1d67:	8b c3                	mov    ax,bx
    1d69:	48                   	dec    ax
    1d6a:	c6 06 f4 06 03       	mov    BYTE PTR ds:0x6f4,0x3
    1d6f:	c3                   	ret
    1d70:	8b 16 d5 07          	mov    dx,WORD PTR ds:0x7d5
    1d74:	03 16 d1 07          	add    dx,WORD PTR ds:0x7d1
    1d78:	42                   	inc    dx
    1d79:	8a 36 d7 07          	mov    dh,BYTE PTR ds:0x7d7
    1d7d:	02 36 d3 07          	add    dh,BYTE PTR ds:0x7d3
    1d81:	fe c6                	inc    dh
    1d83:	80 3e 9c 02 00       	cmp    BYTE PTR ds:0x29c,0x0
    1d88:	74 03                	je     0x1d8d
    1d8a:	e9 8f 03             	jmp    0x211c
    1d8d:	e9 91 03             	jmp    0x2121
    1d90:	8b 1e 3c 02          	mov    bx,WORD PTR ds:0x23c
    1d94:	d1 eb                	shr    bx,1
    1d96:	b7 64                	mov    bh,0x64
    1d98:	e8 29 00             	call   0x1dc4
    1d9b:	b9 07 20             	mov    cx,0x2007
    1d9e:	22 ec                	and    ch,ah
    1da0:	80 e4 1f             	and    ah,0x1f
    1da3:	3a c1                	cmp    al,cl
    1da5:	72 02                	jb     0x1da9
    1da7:	8a c1                	mov    al,cl
    1da9:	3a e1                	cmp    ah,cl
    1dab:	72 02                	jb     0x1daf
    1dad:	8a e1                	mov    ah,cl
    1daf:	0a e5                	or     ah,ch
    1db1:	a3 30 02             	mov    ds:0x230,ax
    1db4:	c3                   	ret
    1db5:	a9 f8 d8             	test   ax,0xd8f8
    1db8:	75 54                	jne    0x1e0e
    1dba:	8b 1e 3c 02          	mov    bx,WORD PTR ds:0x23c
    1dbe:	d1 eb                	shr    bx,1
    1dc0:	b7 64                	mov    bh,0x64
    1dc2:	86 df                	xchg   bh,bl
    1dc4:	80 3e 39 02 19       	cmp    BYTE PTR ds:0x239,0x19
    1dc9:	75 43                	jne    0x1e0e
    1dcb:	81 3e 3c 02 c8 00    	cmp    WORD PTR ds:0x23c,0xc8
    1dd1:	74 3b                	je     0x1e0e
    1dd3:	83 3e 36 02 07       	cmp    WORD PTR ds:0x236,0x7
    1dd8:	74 13                	je     0x1ded
    1dda:	f6 06 04 07 0c       	test   BYTE PTR ds:0x704,0xc
    1ddf:	74 0c                	je     0x1ded
    1de1:	33 c9                	xor    cx,cx
    1de3:	8e c1                	mov    es,cx
    1de5:	26 f6 06 87 04 01    	test   BYTE PTR es:0x487,0x1
    1deb:	74 21                	je     0x1e0e
    1ded:	8a cc                	mov    cl,ah
    1def:	8a e9                	mov    ch,cl
    1df1:	81 e1 1f 20          	and    cx,0x201f
    1df5:	83 e0 1f             	and    ax,0x1f
    1df8:	99                   	cwd
    1df9:	8a d3                	mov    dl,bl
    1dfb:	d0 ea                	shr    dl,1
    1dfd:	f6 e7                	mul    bh
    1dff:	03 c2                	add    ax,dx
    1e01:	f6 f3                	div    bl
    1e03:	86 c1                	xchg   cl,al
    1e05:	f6 e7                	mul    bh
    1e07:	03 c2                	add    ax,dx
    1e09:	f6 f3                	div    bl
    1e0b:	0a e8                	or     ch,al
    1e0d:	91                   	xchg   cx,ax
    1e0e:	25 1f 3f             	and    ax,0x3f1f
    1e11:	c3                   	ret
    1e12:	83 3e 18 02 ff       	cmp    WORD PTR ds:0x218,0xffff
    1e17:	75 11                	jne    0x1e2a
    1e19:	50                   	push   ax
    1e1a:	e8 98 02             	call   0x20b5
    1e1d:	58                   	pop    ax
    1e1e:	e8 75 02             	call   0x2096
    1e21:	e8 8c 02             	call   0x20b0
    1e24:	c6 06 f5 06 00       	mov    BYTE PTR ds:0x6f5,0x0
    1e29:	c3                   	ret
    1e2a:	53                   	push   bx
    1e2b:	52                   	push   dx
    1e2c:	e8 61 11             	call   0x2f90
    1e2f:	5a                   	pop    dx
    1e30:	5b                   	pop    bx
    1e31:	eb e6                	jmp    0x1e19
    1e33:	00 33                	add    BYTE PTR [bp+di],dh
    1e35:	db 8e c3 26          	fisttp DWORD PTR [bp+0x26c3]
    1e39:	a0 10 04             	mov    al,ds:0x410
    1e3c:	8a e0                	mov    ah,al
    1e3e:	a3 00 07             	mov    ds:0x700,ax
    1e41:	b4 0f                	mov    ah,0xf
    1e43:	e8 50 02             	call   0x2096
    1e46:	8a d7                	mov    dl,bh
    1e48:	8a f7                	mov    dh,bh
    1e4a:	a2 2c 02             	mov    ds:0x22c,al
    1e4d:	8a cc                	mov    cl,ah
    1e4f:	a2 36 02             	mov    ds:0x236,al
    1e52:	89 16 32 02          	mov    WORD PTR ds:0x232,dx
    1e56:	52                   	push   dx
    1e57:	51                   	push   cx
    1e58:	e8 3c 00             	call   0x1e97
    1e5b:	b0 30                	mov    al,0x30
    1e5d:	33 db                	xor    bx,bx
    1e5f:	33 c9                	xor    cx,cx
    1e61:	ba 18 00             	mov    dx,0x18
    1e64:	b4 11                	mov    ah,0x11
    1e66:	e8 2d 02             	call   0x2096
    1e69:	42                   	inc    dx
    1e6a:	f6 06 04 07 80       	test   BYTE PTR ds:0x704,0x80
    1e6f:	74 0f                	je     0x1e80
    1e71:	b8 03 4f             	mov    ax,0x4f03
    1e74:	e8 1f 02             	call   0x2096
    1e77:	83 f8 4f             	cmp    ax,0x4f
    1e7a:	75 04                	jne    0x1e80
    1e7c:	89 1e 36 02          	mov    WORD PTR ds:0x236,bx
    1e80:	59                   	pop    cx
    1e81:	8a ea                	mov    ch,dl
    1e83:	5a                   	pop    dx
    1e84:	91                   	xchg   cx,ax
    1e85:	a3 38 02             	mov    ds:0x238,ax
    1e88:	a3 2e 02             	mov    ds:0x22e,ax
    1e8b:	e8 49 02             	call   0x20d7
    1e8e:	89 0e 2a 02          	mov    WORD PTR ds:0x22a,cx
    1e92:	89 0e 28 02          	mov    WORD PTR ds:0x228,cx
    1e96:	c3                   	ret
    1e97:	50                   	push   ax
    1e98:	53                   	push   bx
    1e99:	51                   	push   cx
    1e9a:	57                   	push   di
    1e9b:	b8 02 00             	mov    ax,0x2
    1e9e:	a2 04 07             	mov    ds:0x704,al
    1ea1:	c7 06 06 07 10 00    	mov    WORD PTR ds:0x706,0x10
    1ea7:	a2 05 07             	mov    ds:0x705,al
    1eaa:	88 26 ff 06          	mov    BYTE PTR ds:0x6ff,ah
    1eae:	e8 2f 0e             	call   0x2ce0
    1eb1:	1e                   	push   ds
    1eb2:	07                   	pop    es
    1eb3:	bf e2 07             	mov    di,0x7e2
    1eb6:	33 db                	xor    bx,bx
    1eb8:	b4 1b                	mov    ah,0x1b
    1eba:	e8 d9 01             	call   0x2096
    1ebd:	3c 1b                	cmp    al,0x1b
    1ebf:	75 43                	jne    0x1f04
    1ec1:	8a 5d 31             	mov    bl,BYTE PTR [di+0x31]
    1ec4:	8a 45 2d             	mov    al,BYTE PTR [di+0x2d]
    1ec7:	a2 02 07             	mov    ds:0x702,al
    1eca:	c4 3d                	les    di,DWORD PTR [di]
    1ecc:	26 8b 05             	mov    ax,WORD PTR es:[di]
    1ecf:	a3 fb 06             	mov    ds:0x6fb,ax
    1ed2:	26 8a 45 02          	mov    al,BYTE PTR es:[di+0x2]
    1ed6:	a2 fd 06             	mov    ds:0x6fd,al
    1ed9:	f6 06 04 07 80       	test   BYTE PTR ds:0x704,0x80
    1ede:	77 18                	ja     0x1ef8
    1ee0:	c6 06 04 07 10       	mov    BYTE PTR ds:0x704,0x10
    1ee5:	c6 06 05 07 10       	mov    BYTE PTR ds:0x705,0x10
    1eea:	a8 04                	test   al,0x4
    1eec:	74 56                	je     0x1f44
    1eee:	c6 06 04 07 08       	mov    BYTE PTR ds:0x704,0x8
    1ef3:	c6 06 05 07 18       	mov    BYTE PTR ds:0x705,0x18
    1ef8:	e8 e2 00             	call   0x1fdd
    1efb:	72 55                	jb     0x1f52
    1efd:	c6 06 ff 06 01       	mov    BYTE PTR ds:0x6ff,0x1
    1f02:	eb 40                	jmp    0x1f44
    1f04:	b3 10                	mov    bl,0x10
    1f06:	b4 12                	mov    ah,0x12
    1f08:	e8 8b 01             	call   0x2096
    1f0b:	f6 c3 fc             	test   bl,0xfc
    1f0e:	75 42                	jne    0x1f52
    1f10:	a0 01 07             	mov    al,ds:0x701
    1f13:	83 e0 30             	and    ax,0x30
    1f16:	3c 30                	cmp    al,0x30
    1f18:	75 02                	jne    0x1f1c
    1f1a:	fe c4                	inc    ah
    1f1c:	3a e7                	cmp    ah,bh
    1f1e:	75 32                	jne    0x1f52
    1f20:	c6 06 04 07 04       	mov    BYTE PTR ds:0x704,0x4
    1f25:	c6 06 ff 06 01       	mov    BYTE PTR ds:0x6ff,0x1
    1f2a:	80 e1 0f             	and    cl,0xf
    1f2d:	80 f9 05             	cmp    cl,0x5
    1f30:	77 03                	ja     0x1f35
    1f32:	80 c1 06             	add    cl,0x6
    1f35:	80 e9 09             	sub    cl,0x9
    1f38:	72 0a                	jb     0x1f44
    1f3a:	b5 04                	mov    ch,0x4
    1f3c:	74 02                	je     0x1f40
    1f3e:	b5 01                	mov    ch,0x1
    1f40:	88 2e 05 07          	mov    BYTE PTR ds:0x705,ch
    1f44:	fe c3                	inc    bl
    1f46:	32 ff                	xor    bh,bh
    1f48:	b1 06                	mov    cl,0x6
    1f4a:	d3 e3                	shl    bx,cl
    1f4c:	89 1e 06 07          	mov    WORD PTR ds:0x706,bx
    1f50:	eb 17                	jmp    0x1f69
    1f52:	a0 01 07             	mov    al,ds:0x701
    1f55:	24 30                	and    al,0x30
    1f57:	3c 30                	cmp    al,0x30
    1f59:	75 0e                	jne    0x1f69
    1f5b:	fe 0e 05 07          	dec    BYTE PTR ds:0x705
    1f5f:	fe 0e 04 07          	dec    BYTE PTR ds:0x704
    1f63:	c7 06 06 07 04 00    	mov    WORD PTR ds:0x706,0x4
    1f69:	f6 06 04 07 0e       	test   BYTE PTR ds:0x704,0xe
    1f6e:	74 18                	je     0x1f88
    1f70:	33 c0                	xor    ax,ax
    1f72:	e8 cf 14             	call   0x3444
    1f75:	74 11                	je     0x1f88
    1f77:	08 06 04 07          	or     BYTE PTR ds:0x704,al
    1f7b:	83 3e 06 07 20       	cmp    WORD PTR ds:0x706,0x20
    1f80:	77 06                	ja     0x1f88
    1f82:	c7 06 06 07 20 00    	mov    WORD PTR ds:0x706,0x20
    1f88:	ba ff ff             	mov    dx,0xffff
    1f8b:	b4 ef                	mov    ah,0xef
    1f8d:	e8 06 01             	call   0x2096
    1f90:	80 fa ff             	cmp    dl,0xff
    1f93:	74 20                	je     0x1fb5
    1f95:	f6 06 04 07 01       	test   BYTE PTR ds:0x704,0x1
    1f9a:	74 13                	je     0x1faf
    1f9c:	c6 06 04 07 20       	mov    BYTE PTR ds:0x704,0x20
    1fa1:	c7 06 06 07 40 00    	mov    WORD PTR ds:0x706,0x40
    1fa7:	0a f6                	or     dh,dh
    1fa9:	75 0a                	jne    0x1fb5
    1fab:	d1 2e 06 07          	shr    WORD PTR ds:0x706,1
    1faf:	ba bf 03             	mov    dx,0x3bf
    1fb2:	b0 01                	mov    al,0x1
    1fb4:	ee                   	out    dx,al
    1fb5:	80 3e 04 07 02       	cmp    BYTE PTR ds:0x704,0x2
    1fba:	75 1c                	jne    0x1fd8
    1fbc:	33 c9                	xor    cx,cx
    1fbe:	c6 06 03 07 01       	mov    BYTE PTR ds:0x703,0x1
    1fc3:	ba da 03             	mov    dx,0x3da
    1fc6:	ec                   	in     al,dx
    1fc7:	24 01                	and    al,0x1
    1fc9:	8a e0                	mov    ah,al
    1fcb:	ec                   	in     al,dx
    1fcc:	24 01                	and    al,0x1
    1fce:	3a c4                	cmp    al,ah
    1fd0:	e1 f9                	loope  0x1fcb
    1fd2:	75 04                	jne    0x1fd8
    1fd4:	88 0e 03 07          	mov    BYTE PTR ds:0x703,cl
    1fd8:	5f                   	pop    di
    1fd9:	59                   	pop    cx
    1fda:	5b                   	pop    bx
    1fdb:	58                   	pop    ax
    1fdc:	c3                   	ret
    1fdd:	33 c0                	xor    ax,ax
    1fdf:	8e c0                	mov    es,ax
    1fe1:	26 a1 88 04          	mov    ax,es:0x488
    1fe5:	f6 c4 01             	test   ah,0x1
    1fe8:	75 52                	jne    0x203c
    1fea:	a8 08                	test   al,0x8
    1fec:	75 02                	jne    0x1ff0
    1fee:	34 02                	xor    al,0x2
    1ff0:	26 8a 26 10 04       	mov    ah,BYTE PTR es:0x410
    1ff5:	88 26 01 07          	mov    BYTE PTR ds:0x701,ah
    1ff9:	80 e4 30             	and    ah,0x30
    1ffc:	80 fc 30             	cmp    ah,0x30
    1fff:	74 02                	je     0x2003
    2001:	34 02                	xor    al,0x2
    2003:	a8 02                	test   al,0x2
    2005:	74 24                	je     0x202b
    2007:	80 fc 30             	cmp    ah,0x30
    200a:	74 0d                	je     0x2019
    200c:	81 26 fb 06 ff fe    	and    WORD PTR ds:0x6fb,0xfeff
    2012:	80 26 05 07 f7       	and    BYTE PTR ds:0x705,0xf7
    2017:	eb 23                	jmp    0x203c
    2019:	c6 06 fd 06 00       	mov    BYTE PTR ds:0x6fd,0x0
    201e:	81 26 fb 06 00 01    	and    WORD PTR ds:0x6fb,0x100
    2024:	80 26 05 07 ef       	and    BYTE PTR ds:0x705,0xef
    2029:	eb 11                	jmp    0x203c
    202b:	33 c0                	xor    ax,ax
    202d:	a2 fd 06             	mov    ds:0x6fd,al
    2030:	a3 fb 06             	mov    ds:0x6fb,ax
    2033:	b0 02                	mov    al,0x2
    2035:	a2 04 07             	mov    ds:0x704,al
    2038:	a2 05 07             	mov    ds:0x705,al
    203b:	f9                   	stc
    203c:	c3                   	ret
    203d:	f6 06 04 07 80       	test   BYTE PTR ds:0x704,0x80
    2042:	75 10                	jne    0x2054
    2044:	b4 0f                	mov    ah,0xf
    2046:	e8 4d 00             	call   0x2096
    2049:	3a 06 36 02          	cmp    al,BYTE PTR ds:0x236
    204d:	b8 00 00             	mov    ax,0x0
    2050:	74 01                	je     0x2053
    2052:	f9                   	stc
    2053:	c3                   	ret
    2054:	80 3e fa 06 00       	cmp    BYTE PTR ds:0x6fa,0x0
    2059:	eb f2                	jmp    0x204d
    205b:	80 3e 04 07 08       	cmp    BYTE PTR ds:0x704,0x8
    2060:	75 33                	jne    0x2095
    2062:	06                   	push   es
    2063:	33 c0                	xor    ax,ax
    2065:	8e c0                	mov    es,ax
    2067:	26 8a 26 10 04       	mov    ah,BYTE PTR es:0x410
    206c:	80 cc 30             	or     ah,0x30
    206f:	a0 36 02             	mov    al,ds:0x236
    2072:	24 07                	and    al,0x7
    2074:	2c 07                	sub    al,0x7
    2076:	74 05                	je     0x207d
    2078:	80 e4 ef             	and    ah,0xef
    207b:	b0 01                	mov    al,0x1
    207d:	88 26 01 07          	mov    BYTE PTR ds:0x701,ah
    2081:	26 88 26 10 04       	mov    BYTE PTR es:0x410,ah
    2086:	07                   	pop    es
    2087:	f6 06 02 07 04       	test   BYTE PTR ds:0x702,0x4
    208c:	75 07                	jne    0x2095
    208e:	b3 33                	mov    bl,0x33
    2090:	b4 12                	mov    ah,0x12
    2092:	e8 01 00             	call   0x2096
    2095:	c3                   	ret
    2096:	55                   	push   bp
    2097:	56                   	push   si
    2098:	57                   	push   di
    2099:	cd 10                	int    0x10
    209b:	5f                   	pop    di
    209c:	5e                   	pop    si
    209d:	5d                   	pop    bp
    209e:	c3                   	ret
    209f:	8b 0e 3a 02          	mov    cx,WORD PTR ds:0x23a
    20a3:	49                   	dec    cx
    20a4:	8b 16 3c 02          	mov    dx,WORD PTR ds:0x23c
    20a8:	4a                   	dec    dx
    20a9:	c3                   	ret
    20aa:	80 3e 34 02 00       	cmp    BYTE PTR ds:0x234,0x0
    20af:	c3                   	ret
    20b0:	a0 33 02             	mov    al,ds:0x233
    20b3:	eb 03                	jmp    0x20b8
    20b5:	a0 32 02             	mov    al,ds:0x232
    20b8:	52                   	push   dx
    20b9:	8b 16 43 02          	mov    dx,WORD PTR ds:0x243
    20bd:	d1 e2                	shl    dx,1
    20bf:	d1 e2                	shl    dx,1
    20c1:	d1 e2                	shl    dx,1
    20c3:	d1 e2                	shl    dx,1
    20c5:	32 e4                	xor    ah,ah
    20c7:	1e                   	push   ds
    20c8:	50                   	push   ax
    20c9:	f7 e2                	mul    dx
    20cb:	8e da                	mov    ds,dx
    20cd:	a3 4e 04             	mov    ds:0x44e,ax
    20d0:	58                   	pop    ax
    20d1:	a2 62 04             	mov    ds:0x462,al
    20d4:	1f                   	pop    ds
    20d5:	5a                   	pop    dx
    20d6:	c3                   	ret
    20d7:	50                   	push   ax
    20d8:	53                   	push   bx
    20d9:	8a 3e 32 02          	mov    bh,BYTE PTR ds:0x232
    20dd:	b4 03                	mov    ah,0x3
    20df:	e8 b4 ff             	call   0x2096
    20e2:	42                   	inc    dx
    20e3:	86 f2                	xchg   dl,dh
    20e5:	42                   	inc    dx
    20e6:	f6 06 04 07 0c       	test   BYTE PTR ds:0x704,0xc
    20eb:	74 2c                	je     0x2119
    20ed:	33 c0                	xor    ax,ax
    20ef:	38 06 e4 02          	cmp    BYTE PTR ds:0x2e4,al
    20f3:	75 24                	jne    0x2119
    20f5:	8e c0                	mov    es,ax
    20f7:	26 f6 06 87 04 01    	test   BYTE PTR es:0x487,0x1
    20fd:	74 1a                	je     0x2119
    20ff:	52                   	push   dx
    2100:	26 8b 16 63 04       	mov    dx,WORD PTR es:0x463
    2105:	b8 0a 0b             	mov    ax,0xb0a
    2108:	ee                   	out    dx,al
    2109:	eb 00                	jmp    0x210b
    210b:	42                   	inc    dx
    210c:	ec                   	in     al,dx
    210d:	eb 00                	jmp    0x210f
    210f:	86 c4                	xchg   ah,al
    2111:	4a                   	dec    dx
    2112:	ee                   	out    dx,al
    2113:	eb 00                	jmp    0x2115
    2115:	42                   	inc    dx
    2116:	ec                   	in     al,dx
    2117:	91                   	xchg   cx,ax
    2118:	5a                   	pop    dx
    2119:	5b                   	pop    bx
    211a:	58                   	pop    ax
    211b:	c3                   	ret
    211c:	a1 28 02             	mov    ax,ds:0x228
    211f:	eb 03                	jmp    0x2124
    2121:	b8 07 27             	mov    ax,0x2707
    2124:	53                   	push   bx
    2125:	51                   	push   cx
    2126:	50                   	push   ax
    2127:	52                   	push   dx
    2128:	4a                   	dec    dx
    2129:	86 f2                	xchg   dl,dh
    212b:	4a                   	dec    dx
    212c:	8a 3e 32 02          	mov    bh,BYTE PTR ds:0x232
    2130:	50                   	push   ax
    2131:	b4 02                	mov    ah,0x2
    2133:	e8 60 ff             	call   0x2096
    2136:	59                   	pop    cx
    2137:	b4 01                	mov    ah,0x1
    2139:	e8 5a ff             	call   0x2096
    213c:	f6 c5 20             	test   ch,0x20
    213f:	75 1d                	jne    0x215e
    2141:	f6 06 04 07 04       	test   BYTE PTR ds:0x704,0x4
    2146:	74 16                	je     0x215e
    2148:	80 3e 39 02 19       	cmp    BYTE PTR ds:0x239,0x19
    214d:	74 0f                	je     0x215e
    214f:	33 c0                	xor    ax,ax
    2151:	8e c0                	mov    es,ax
    2153:	26 8b 16 63 04       	mov    dx,WORD PTR es:0x463
    2158:	91                   	xchg   cx,ax
    2159:	b0 0a                	mov    al,0xa
    215b:	e8 dc 00             	call   0x223a
    215e:	5a                   	pop    dx
    215f:	58                   	pop    ax
    2160:	59                   	pop    cx
    2161:	5b                   	pop    bx
    2162:	c3                   	ret
    2163:	f9                   	stc
    2164:	c3                   	ret
    2165:	00 56 57             	add    BYTE PTR [bp+0x57],dl
    2168:	06                   	push   es
    2169:	1e                   	push   ds
    216a:	1e                   	push   ds
    216b:	07                   	pop    es
    216c:	81 f9 28 00          	cmp    cx,0x28
    2170:	75 0d                	jne    0x217f
    2172:	51                   	push   cx
    2173:	bf 6b 02             	mov    di,0x26b
    2176:	b9 17 00             	mov    cx,0x17
    2179:	b8 e3 0e             	mov    ax,0xee3
    217c:	f3 ab                	rep stos WORD PTR es:[di],ax
    217e:	59                   	pop    cx
    217f:	bf 34 02             	mov    di,0x234
    2182:	0e                   	push   cs
    2183:	1f                   	pop    ds
    2184:	8b f3                	mov    si,bx
    2186:	fc                   	cld
    2187:	f3 a4                	rep movs BYTE PTR es:[di],BYTE PTR ds:[si]
    2189:	06                   	push   es
    218a:	1f                   	pop    ds
    218b:	a0 46 02             	mov    al,ds:0x246
    218e:	ff 16 77 02          	call   WORD PTR ds:0x277
    2192:	c6 06 3a 07 00       	mov    BYTE PTR ds:0x73a,0x0
    2197:	c7 06 0e 07 00 00    	mov    WORD PTR ds:0x70e,0x0
    219d:	c7 06 12 07 99 07    	mov    WORD PTR ds:0x712,0x799
    21a3:	c7 06 14 07 28 01    	mov    WORD PTR ds:0x714,0x128
    21a9:	1f                   	pop    ds
    21aa:	07                   	pop    es
    21ab:	5f                   	pop    di
    21ac:	5e                   	pop    si
    21ad:	c3                   	ret
    21ae:	ff 36 0e 07          	push   WORD PTR ds:0x70e
    21b2:	ff 36 0a 07          	push   WORD PTR ds:0x70a
    21b6:	ff 36 08 07          	push   WORD PTR ds:0x708
    21ba:	53                   	push   bx
    21bb:	50                   	push   ax
    21bc:	51                   	push   cx
    21bd:	33 c9                	xor    cx,cx
    21bf:	ff 16 6b 02          	call   WORD PTR ds:0x26b
    21c3:	a1 0a 07             	mov    ax,ds:0x70a
    21c6:	a3 28 07             	mov    ds:0x728,ax
    21c9:	a1 0e 07             	mov    ax,ds:0x70e
    21cc:	a3 2a 07             	mov    ds:0x72a,ax
    21cf:	5a                   	pop    dx
    21d0:	33 c9                	xor    cx,cx
    21d2:	ff 16 6b 02          	call   WORD PTR ds:0x26b
    21d6:	a1 0a 07             	mov    ax,ds:0x70a
    21d9:	03 06 5e 02          	add    ax,WORD PTR ds:0x25e
    21dd:	a3 24 07             	mov    ds:0x724,ax
    21e0:	a1 0e 07             	mov    ax,ds:0x70e
    21e3:	83 d0 00             	adc    ax,0x0
    21e6:	a3 26 07             	mov    ds:0x726,ax
    21e9:	59                   	pop    cx
    21ea:	33 d2                	xor    dx,dx
    21ec:	ff 16 6b 02          	call   WORD PTR ds:0x26b
    21f0:	a1 0a 07             	mov    ax,ds:0x70a
    21f3:	a3 34 07             	mov    ds:0x734,ax
    21f6:	a0 08 07             	mov    al,ds:0x708
    21f9:	a2 38 07             	mov    ds:0x738,al
    21fc:	59                   	pop    cx
    21fd:	33 d2                	xor    dx,dx
    21ff:	ff 16 6b 02          	call   WORD PTR ds:0x26b
    2203:	a1 0a 07             	mov    ax,ds:0x70a
    2206:	a3 36 07             	mov    ds:0x736,ax
    2209:	a0 08 07             	mov    al,ds:0x708
    220c:	a2 39 07             	mov    ds:0x739,al
    220f:	58                   	pop    ax
    2210:	a2 08 07             	mov    ds:0x708,al
    2213:	8f 06 0a 07          	pop    WORD PTR ds:0x70a
    2217:	8f 06 0e 07          	pop    WORD PTR ds:0x70e
    221b:	c3                   	ret
    221c:	50                   	push   ax
    221d:	8c d8                	mov    ax,ds
    221f:	80 c4 10             	add    ah,0x10
    2222:	8e d8                	mov    ds,ax
    2224:	58                   	pop    ax
    2225:	c3                   	ret
    2226:	50                   	push   ax
    2227:	8c c0                	mov    ax,es
    2229:	80 c4 10             	add    ah,0x10
    222c:	8e c0                	mov    es,ax
    222e:	58                   	pop    ax
    222f:	c3                   	ret
    2230:	50                   	push   ax
    2231:	8c d8                	mov    ax,ds
    2233:	80 ec 10             	sub    ah,0x10
    2236:	8e d8                	mov    ds,ax
    2238:	58                   	pop    ax
    2239:	c3                   	ret
    223a:	ee                   	out    dx,al
    223b:	86 c4                	xchg   ah,al
    223d:	42                   	inc    dx
    223e:	ee                   	out    dx,al
    223f:	4a                   	dec    dx
    2240:	c3                   	ret
    2241:	50                   	push   ax
    2242:	52                   	push   dx
    2243:	ba c4 03             	mov    dx,0x3c4
    2246:	b0 02                	mov    al,0x2
    2248:	ee                   	out    dx,al
    2249:	42                   	inc    dx
    224a:	b0 0f                	mov    al,0xf
    224c:	ee                   	out    dx,al
    224d:	ba ce 03             	mov    dx,0x3ce
    2250:	b0 01                	mov    al,0x1
    2252:	ee                   	out    dx,al
    2253:	42                   	inc    dx
    2254:	32 c0                	xor    al,al
    2256:	ee                   	out    dx,al
    2257:	4a                   	dec    dx
    2258:	b0 02                	mov    al,0x2
    225a:	ee                   	out    dx,al
    225b:	42                   	inc    dx
    225c:	32 c0                	xor    al,al
    225e:	ee                   	out    dx,al
    225f:	4a                   	dec    dx
    2260:	b8 03 00             	mov    ax,0x3
    2263:	ee                   	out    dx,al
    2264:	42                   	inc    dx
    2265:	32 c0                	xor    al,al
    2267:	ee                   	out    dx,al
    2268:	4a                   	dec    dx
    2269:	b0 08                	mov    al,0x8
    226b:	ee                   	out    dx,al
    226c:	42                   	inc    dx
    226d:	b0 ff                	mov    al,0xff
    226f:	ee                   	out    dx,al
    2270:	4a                   	dec    dx
    2271:	b0 07                	mov    al,0x7
    2273:	ee                   	out    dx,al
    2274:	42                   	inc    dx
    2275:	b0 0f                	mov    al,0xf
    2277:	ee                   	out    dx,al
    2278:	4a                   	dec    dx
    2279:	b0 05                	mov    al,0x5
    227b:	ee                   	out    dx,al
    227c:	42                   	inc    dx
    227d:	a0 47 02             	mov    al,ds:0x247
    2280:	24 10                	and    al,0x10
    2282:	ee                   	out    dx,al
    2283:	5a                   	pop    dx
    2284:	58                   	pop    ax
    2285:	c3                   	ret
    2286:	0b 00                	or     ax,WORD PTR [bx+si]
    2288:	11 00                	adc    WORD PTR [bx+si],ax
    228a:	50                   	push   ax
    228b:	1e                   	push   ds
    228c:	80 02 e0             	add    BYTE PTR [bp+si],0xe0
    228f:	01 00                	add    WORD PTR [bx+si],ax
    2291:	a0 01 ff             	mov    al,ds:0xff01
    2294:	40                   	inc    ax
    2295:	00 00                	add    BYTE PTR [bx+si],al
    2297:	00 01                	add    BYTE PTR [bx+di],al
    2299:	00 57 11             	add    BYTE PTR [bx+0x11],dl
    229c:	28 01                	sub    BYTE PTR [bx+di],al
    229e:	57                   	push   di
    229f:	11 28                	adc    WORD PTR [bx+si],bp
    22a1:	01 07                	add    WORD PTR [bx],ax
    22a3:	15 25 15             	adc    ax,0x1525
    22a6:	37                   	aaa
    22a7:	15 7c 15             	adc    ax,0x157c
    22aa:	a1 15 a3             	mov    ax,ds:0xa315
    22ad:	3f                   	aas
    22ae:	01 01                	add    WORD PTR [bx+di],ax
    22b0:	50                   	push   ax
    22b1:	00 80 01 08          	add    BYTE PTR [bx+si+0x801],al
    22b5:	00 03                	add    BYTE PTR [bp+di],al
    22b7:	07                   	pop    es
    22b8:	00 00                	add    BYTE PTR [bx+si],al
    22ba:	01 00                	add    WORD PTR [bx+si],ax
    22bc:	01 6c 35             	add    WORD PTR [si+0x35],bp
    22bf:	96                   	xchg   si,ax
    22c0:	35 a2 35             	xor    ax,0x35a2
    22c3:	ad                   	lods   ax,WORD PTR ds:[si]
    22c4:	35 b6 35             	xor    ax,0x35b6
    22c7:	c1 35 e4             	shl    WORD PTR [di],0xe4
    22ca:	2f                   	das
    22cb:	2f                   	das
    22cc:	30 4a 30             	xor    BYTE PTR [bp+si+0x30],cl
    22cf:	5b                   	pop    bx
    22d0:	30 71 30             	xor    BYTE PTR [bx+di+0x30],dh
    22d3:	75 30                	jne    0x2305
    22d5:	10 34                	adc    BYTE PTR [si],dh
    22d7:	a5                   	movs   WORD PTR es:[di],WORD PTR ds:[si]
    22d8:	34 f9                	xor    al,0xf9
    22da:	34 8a                	xor    al,0x8a
    22dc:	30 bf 30 e5          	xor    BYTE PTR [bx-0x1ad0],bh
    22e0:	30 47 31             	xor    BYTE PTR [bx+0x31],al
    22e3:	87 39                	xchg   WORD PTR [bx+di],di
    22e5:	05 32 62             	add    ax,0x6232
    22e8:	32 f6                	xor    dh,dh
    22ea:	32 0c                	xor    cl,BYTE PTR [si]
    22ec:	00 12                	add    BYTE PTR [bp+si],dl
    22ee:	00 50 1e             	add    BYTE PTR [bx+si+0x1e],dl
    22f1:	80 02 e0             	add    BYTE PTR [bp+si],0xe0
    22f4:	01 00                	add    WORD PTR [bx+si],ax
    22f6:	a0 0f ff             	mov    al,ds:0xff0f
    22f9:	ff 00                	inc    WORD PTR [bx+si]
    22fb:	00 00                	add    BYTE PTR [bx+si],al
    22fd:	0f 02 57 11          	lar    dx,WORD PTR [bx+0x11]
    2301:	28 01                	sub    BYTE PTR [bx+di],al
    2303:	57                   	push   di
    2304:	11 28                	adc    WORD PTR [bx+si],bp
    2306:	01 07                	add    WORD PTR [bx],ax
    2308:	15 25 15             	adc    ax,0x1525
    230b:	37                   	aaa
    230c:	15 7c 15             	adc    ax,0x157c
    230f:	ad                   	lods   ax,WORD PTR ds:[si]
    2310:	15 a3 3f             	adc    ax,0x3fa3
    2313:	01 04                	add    WORD PTR [si],ax
    2315:	50                   	push   ax
    2316:	00 80 01 08          	add    BYTE PTR [bx+si+0x801],al
    231a:	00 03                	add    BYTE PTR [bp+di],al
    231c:	07                   	pop    es
    231d:	00 00                	add    BYTE PTR [bx+si],al
    231f:	01 00                	add    WORD PTR [bx+si],ax
    2321:	01 6c 35             	add    WORD PTR [si+0x35],bp
    2324:	96                   	xchg   si,ax
    2325:	35 a2 35             	xor    ax,0x35a2
    2328:	ad                   	lods   ax,WORD PTR ds:[si]
    2329:	35 b6 35             	xor    ax,0x35b6
    232c:	c1 35 ca             	shl    WORD PTR [di],0xca
    232f:	35 da 35             	xor    ax,0x35da
    2332:	2a 36 56 36          	sub    dh,BYTE PTR ds:0x3656
    2336:	6a 36                	push   0x36
    2338:	c1 0f 7e             	ror    WORD PTR [bx],0x7e
    233b:	36 e1 36             	ss loope 0x2374
    233e:	31 37                	xor    WORD PTR [bx],si
    2340:	76 37                	jbe    0x2379
    2342:	9e                   	sahf
    2343:	37                   	aaa
    2344:	e3 37                	jcxz   0x237d
    2346:	79 38                	jns    0x2380
    2348:	40                   	inc    ax
    2349:	39 a7 39 fc          	cmp    WORD PTR [bx-0x3c7],sp
    234d:	3c d8                	cmp    al,0xd8
    234f:	3d 0d 00             	cmp    ax,0xd
    2352:	13 00                	adc    ax,WORD PTR [bx+si]
    2354:	28 19                	sub    BYTE PTR [bx+di],bl
    2356:	40                   	inc    ax
    2357:	01 c8                	add    ax,cx
    2359:	00 00                	add    BYTE PTR [bx+si],al
    235b:	a0 ff ff             	mov    al,ds:0xffff
    235e:	40                   	inc    ax
    235f:	00 00                	add    BYTE PTR [bx+si],al
    2361:	00 0f                	add    BYTE PTR [bx],cl
    2363:	02 57 11             	add    dl,BYTE PTR [bx+0x11]
    2366:	28 01                	sub    BYTE PTR [bx+di],al
    2368:	57                   	push   di
    2369:	11 28                	adc    WORD PTR [bx+si],bp
    236b:	01 07                	add    WORD PTR [bx],ax
    236d:	15 25 15             	adc    ax,0x1525
    2370:	2f                   	das
    2371:	15 7c 15             	adc    ax,0x157c
    2374:	b2 15                	mov    dl,0x15
    2376:	a3 3f 08             	mov    ds:0x83f,ax
    2379:	01 40 01             	add    WORD PTR [bx+si+0x1],ax
    237c:	ff                   	(bad)
    237d:	ff 01                	inc    WORD PTR [bx+di]
    237f:	00 00                	add    BYTE PTR [bx+si],al
    2381:	00 00                	add    BYTE PTR [bx+si],al
    2383:	d5 00                	aad    0x0
    2385:	33 01                	xor    ax,WORD PTR [bx+di]
    2387:	bb 15 9d             	mov    bx,0x9d15
    238a:	35 a2 35             	xor    ax,0x35a2
    238d:	ad                   	lods   ax,WORD PTR ds:[si]
    238e:	35 b6 35             	xor    ax,0x35b6
    2391:	c1 35 d4             	shl    WORD PTR [di],0xd4
    2394:	15 d9 15             	adc    ax,0x15d9
    2397:	e2 15                	loop   0x23ae
    2399:	ee                   	out    dx,al
    239a:	15 71 30             	adc    ax,0x3071
    239d:	75 30                	jne    0x23cf
    239f:	fe                   	(bad)
    23a0:	15 7b 16             	adc    ax,0x167b
    23a3:	04 17                	add    al,0x17
    23a5:	98                   	cbw
    23a6:	17                   	pop    ss
    23a7:	af                   	scas   ax,WORD PTR es:[di]
    23a8:	17                   	pop    ss
    23a9:	d3 17                	rcl    WORD PTR [bx],cl
    23ab:	0a 18                	or     bl,BYTE PTR [bx+si]
    23ad:	87 39                	xchg   WORD PTR [bx+di],di
    23af:	05 32 49             	add    ax,0x4932
    23b2:	18 aa 18 00          	sbb    BYTE PTR [bp+si+0x18],ch
    23b6:	0f                   	(bad)
    23b7:	0f                   	(bad)
    23b8:	0f                   	(bad)
    23b9:	0f                   	(bad)
    23ba:	0f                   	(bad)
    23bb:	0f                   	(bad)
    23bc:	0f                   	(bad)
    23bd:	0f                   	(bad)
    23be:	0f                   	(bad)
    23bf:	0f                   	(bad)
    23c0:	0f                   	(bad)
    23c1:	0f                   	(bad)
    23c2:	0f                   	(bad)
    23c3:	0f                   	(bad)
    23c4:	0f 00 00             	sldt   WORD PTR [bx+si]
    23c7:	01 02                	add    WORD PTR [bp+si],ax
    23c9:	03 04                	add    ax,WORD PTR [si]
    23cb:	05 06 07             	add    ax,0x706
    23ce:	08 09                	or     BYTE PTR [bx+di],cl
    23d0:	0a 0b                	or     cl,BYTE PTR [bp+di]
    23d2:	0c 0d                	or     al,0xd
    23d4:	0e                   	push   cs
    23d5:	0f 10 00             	movups xmm0,XMMWORD PTR [bx+si]
    23d8:	00 00                	add    BYTE PTR [bx+si],al
    23da:	00 00                	add    BYTE PTR [bx+si],al
    23dc:	2a 00                	sub    al,BYTE PTR [bx+si]
    23de:	2a 00                	sub    al,BYTE PTR [bx+si]
    23e0:	00 2a                	add    BYTE PTR [bp+si],ch
    23e2:	2a 2a                	sub    ch,BYTE PTR [bp+si]
    23e4:	00 00                	add    BYTE PTR [bx+si],al
    23e6:	2a 00                	sub    al,BYTE PTR [bx+si]
    23e8:	2a 2a                	sub    ch,BYTE PTR [bp+si]
    23ea:	15 00 2a             	adc    ax,0x2a00
    23ed:	2a 2a                	sub    ch,BYTE PTR [bp+si]
    23ef:	15 15 15             	adc    ax,0x1515
    23f2:	15 15 3f             	adc    ax,0x3f15
    23f5:	15 3f 15             	adc    ax,0x153f
    23f8:	15 3f 3f             	adc    ax,0x3f3f
    23fb:	3f                   	aas
    23fc:	15 15 3f             	adc    ax,0x3f15
    23ff:	15 3f 3f             	adc    ax,0x3f3f
    2402:	3f                   	aas
    2403:	15 3f 3f             	adc    ax,0x3f3f
    2406:	3f                   	aas
    2407:	00 00                	add    BYTE PTR [bx+si],al
    2409:	00 05                	add    BYTE PTR [di],al
    240b:	05 05 08             	add    ax,0x805
    240e:	08 08                	or     BYTE PTR [bx+si],cl
    2410:	0b 0b                	or     cx,WORD PTR [bp+di]
    2412:	0b 0e 0e 0e          	or     cx,WORD PTR ds:0xe0e
    2416:	11 11                	adc    WORD PTR [bx+di],dx
    2418:	11 14                	adc    WORD PTR [si],dx
    241a:	14 14                	adc    al,0x14
    241c:	18 18                	sbb    BYTE PTR [bx+si],bl
    241e:	18 1c                	sbb    BYTE PTR [si],bl
    2420:	1c 1c                	sbb    al,0x1c
    2422:	20 20                	and    BYTE PTR [bx+si],ah
    2424:	20 24                	and    BYTE PTR [si],ah
    2426:	24 24                	and    al,0x24
    2428:	28 28                	sub    BYTE PTR [bx+si],ch
    242a:	28 2d                	sub    BYTE PTR [di],ch
    242c:	2d 2d 32             	sub    ax,0x322d
    242f:	32 32                	xor    dh,BYTE PTR [bp+si]
    2431:	38 38                	cmp    BYTE PTR [bx+si],bh
    2433:	38 3f                	cmp    BYTE PTR [bx],bh
    2435:	3f                   	aas
    2436:	3f                   	aas
    2437:	00 00                	add    BYTE PTR [bx+si],al
    2439:	3f                   	aas
    243a:	10 00                	adc    BYTE PTR [bx+si],al
    243c:	3f                   	aas
    243d:	1f                   	pop    ds
    243e:	00 3f                	add    BYTE PTR [bx],bh
    2440:	2f                   	das
    2441:	00 3f                	add    BYTE PTR [bx],bh
    2443:	3f                   	aas
    2444:	00 3f                	add    BYTE PTR [bx],bh
    2446:	3f                   	aas
    2447:	00 2f                	add    BYTE PTR [bx],ch
    2449:	3f                   	aas
    244a:	00 1f                	add    BYTE PTR [bx],bl
    244c:	3f                   	aas
    244d:	00 10                	add    BYTE PTR [bx+si],dl
    244f:	3f                   	aas
    2450:	00 00                	add    BYTE PTR [bx+si],al
    2452:	3f                   	aas
    2453:	10 00                	adc    BYTE PTR [bx+si],al
    2455:	3f                   	aas
    2456:	1f                   	pop    ds
    2457:	00 3f                	add    BYTE PTR [bx],bh
    2459:	2f                   	das
    245a:	00 3f                	add    BYTE PTR [bx],bh
    245c:	3f                   	aas
    245d:	00 2f                	add    BYTE PTR [bx],ch
    245f:	3f                   	aas
    2460:	00 1f                	add    BYTE PTR [bx],bl
    2462:	3f                   	aas
    2463:	00 10                	add    BYTE PTR [bx+si],dl
    2465:	3f                   	aas
    2466:	00 00                	add    BYTE PTR [bx+si],al
    2468:	3f                   	aas
    2469:	00 00                	add    BYTE PTR [bx+si],al
    246b:	3f                   	aas
    246c:	10 00                	adc    BYTE PTR [bx+si],al
    246e:	3f                   	aas
    246f:	1f                   	pop    ds
    2470:	00 3f                	add    BYTE PTR [bx],bh
    2472:	2f                   	das
    2473:	00 3f                	add    BYTE PTR [bx],bh
    2475:	3f                   	aas
    2476:	00 2f                	add    BYTE PTR [bx],ch
    2478:	3f                   	aas
    2479:	00 1f                	add    BYTE PTR [bx],bl
    247b:	3f                   	aas
    247c:	00 10                	add    BYTE PTR [bx+si],dl
    247e:	3f                   	aas
    247f:	1f                   	pop    ds
    2480:	1f                   	pop    ds
    2481:	3f                   	aas
    2482:	27                   	daa
    2483:	1f                   	pop    ds
    2484:	3f                   	aas
    2485:	2f                   	das
    2486:	1f                   	pop    ds
    2487:	3f                   	aas
    2488:	37                   	aaa
    2489:	1f                   	pop    ds
    248a:	3f                   	aas
    248b:	3f                   	aas
    248c:	1f                   	pop    ds
    248d:	3f                   	aas
    248e:	3f                   	aas
    248f:	1f                   	pop    ds
    2490:	37                   	aaa
    2491:	3f                   	aas
    2492:	1f                   	pop    ds
    2493:	2f                   	das
    2494:	3f                   	aas
    2495:	1f                   	pop    ds
    2496:	27                   	daa
    2497:	3f                   	aas
    2498:	1f                   	pop    ds
    2499:	1f                   	pop    ds
    249a:	3f                   	aas
    249b:	27                   	daa
    249c:	1f                   	pop    ds
    249d:	3f                   	aas
    249e:	2f                   	das
    249f:	1f                   	pop    ds
    24a0:	3f                   	aas
    24a1:	37                   	aaa
    24a2:	1f                   	pop    ds
    24a3:	3f                   	aas
    24a4:	3f                   	aas
    24a5:	1f                   	pop    ds
    24a6:	37                   	aaa
    24a7:	3f                   	aas
    24a8:	1f                   	pop    ds
    24a9:	2f                   	das
    24aa:	3f                   	aas
    24ab:	1f                   	pop    ds
    24ac:	27                   	daa
    24ad:	3f                   	aas
    24ae:	1f                   	pop    ds
    24af:	1f                   	pop    ds
    24b0:	3f                   	aas
    24b1:	1f                   	pop    ds
    24b2:	1f                   	pop    ds
    24b3:	3f                   	aas
    24b4:	27                   	daa
    24b5:	1f                   	pop    ds
    24b6:	3f                   	aas
    24b7:	2f                   	das
    24b8:	1f                   	pop    ds
    24b9:	3f                   	aas
    24ba:	37                   	aaa
    24bb:	1f                   	pop    ds
    24bc:	3f                   	aas
    24bd:	3f                   	aas
    24be:	1f                   	pop    ds
    24bf:	37                   	aaa
    24c0:	3f                   	aas
    24c1:	1f                   	pop    ds
    24c2:	2f                   	das
    24c3:	3f                   	aas
    24c4:	1f                   	pop    ds
    24c5:	27                   	daa
    24c6:	3f                   	aas
    24c7:	2d 2d 3f             	sub    ax,0x3f2d
    24ca:	31 2d                	xor    WORD PTR [di],bp
    24cc:	3f                   	aas
    24cd:	36 2d 3f 3a          	ss sub ax,0x3a3f
    24d1:	2d 3f 3f             	sub    ax,0x3f3f
    24d4:	2d 3f 3f             	sub    ax,0x3f3f
    24d7:	2d 3a 3f             	sub    ax,0x3f3a
    24da:	2d 36 3f             	sub    ax,0x3f36
    24dd:	2d 31 3f             	sub    ax,0x3f31
    24e0:	2d 2d 3f             	sub    ax,0x3f2d
    24e3:	31 2d                	xor    WORD PTR [di],bp
    24e5:	3f                   	aas
    24e6:	36 2d 3f 3a          	ss sub ax,0x3a3f
    24ea:	2d 3f 3f             	sub    ax,0x3f3f
    24ed:	2d 3a 3f             	sub    ax,0x3f3a
    24f0:	2d 36 3f             	sub    ax,0x3f36
    24f3:	2d 31 3f             	sub    ax,0x3f31
    24f6:	2d 2d 3f             	sub    ax,0x3f2d
    24f9:	2d 2d 3f             	sub    ax,0x3f2d
    24fc:	31 2d                	xor    WORD PTR [di],bp
    24fe:	3f                   	aas
    24ff:	36 2d 3f 3a          	ss sub ax,0x3a3f
    2503:	2d 3f 3f             	sub    ax,0x3f3f
    2506:	2d 3a 3f             	sub    ax,0x3f3a
    2509:	2d 36 3f             	sub    ax,0x3f36
    250c:	2d 31 3f             	sub    ax,0x3f31
    250f:	00 00                	add    BYTE PTR [bx+si],al
    2511:	1c 07                	sbb    al,0x7
    2513:	00 1c                	add    BYTE PTR [si],bl
    2515:	0e                   	push   cs
    2516:	00 1c                	add    BYTE PTR [si],bl
    2518:	15 00 1c             	adc    ax,0x1c00
    251b:	1c 00                	sbb    al,0x0
    251d:	1c 1c                	sbb    al,0x1c
    251f:	00 15                	add    BYTE PTR [di],dl
    2521:	1c 00                	sbb    al,0x0
    2523:	0e                   	push   cs
    2524:	1c 00                	sbb    al,0x0
    2526:	07                   	pop    es
    2527:	1c 00                	sbb    al,0x0
    2529:	00 1c                	add    BYTE PTR [si],bl
    252b:	07                   	pop    es
    252c:	00 1c                	add    BYTE PTR [si],bl
    252e:	0e                   	push   cs
    252f:	00 1c                	add    BYTE PTR [si],bl
    2531:	15 00 1c             	adc    ax,0x1c00
    2534:	1c 00                	sbb    al,0x0
    2536:	15 1c 00             	adc    ax,0x1c
    2539:	0e                   	push   cs
    253a:	1c 00                	sbb    al,0x0
    253c:	07                   	pop    es
    253d:	1c 00                	sbb    al,0x0
    253f:	00 1c                	add    BYTE PTR [si],bl
    2541:	00 00                	add    BYTE PTR [bx+si],al
    2543:	1c 07                	sbb    al,0x7
    2545:	00 1c                	add    BYTE PTR [si],bl
    2547:	0e                   	push   cs
    2548:	00 1c                	add    BYTE PTR [si],bl
    254a:	15 00 1c             	adc    ax,0x1c00
    254d:	1c 00                	sbb    al,0x0
    254f:	15 1c 00             	adc    ax,0x1c
    2552:	0e                   	push   cs
    2553:	1c 00                	sbb    al,0x0
    2555:	07                   	pop    es
    2556:	1c 0e                	sbb    al,0xe
    2558:	0e                   	push   cs
    2559:	1c 11                	sbb    al,0x11
    255b:	0e                   	push   cs
    255c:	1c 15                	sbb    al,0x15
    255e:	0e                   	push   cs
    255f:	1c 18                	sbb    al,0x18
    2561:	0e                   	push   cs
    2562:	1c 1c                	sbb    al,0x1c
    2564:	0e                   	push   cs
    2565:	1c 1c                	sbb    al,0x1c
    2567:	0e                   	push   cs
    2568:	18 1c                	sbb    BYTE PTR [si],bl
    256a:	0e                   	push   cs
    256b:	15 1c 0e             	adc    ax,0xe1c
    256e:	11 1c                	adc    WORD PTR [si],bx
    2570:	0e                   	push   cs
    2571:	0e                   	push   cs
    2572:	1c 11                	sbb    al,0x11
    2574:	0e                   	push   cs
    2575:	1c 15                	sbb    al,0x15
    2577:	0e                   	push   cs
    2578:	1c 18                	sbb    al,0x18
    257a:	0e                   	push   cs
    257b:	1c 1c                	sbb    al,0x1c
    257d:	0e                   	push   cs
    257e:	18 1c                	sbb    BYTE PTR [si],bl
    2580:	0e                   	push   cs
    2581:	15 1c 0e             	adc    ax,0xe1c
    2584:	11 1c                	adc    WORD PTR [si],bx
    2586:	0e                   	push   cs
    2587:	0e                   	push   cs
    2588:	1c 0e                	sbb    al,0xe
    258a:	0e                   	push   cs
    258b:	1c 11                	sbb    al,0x11
    258d:	0e                   	push   cs
    258e:	1c 15                	sbb    al,0x15
    2590:	0e                   	push   cs
    2591:	1c 18                	sbb    al,0x18
    2593:	0e                   	push   cs
    2594:	1c 1c                	sbb    al,0x1c
    2596:	0e                   	push   cs
    2597:	18 1c                	sbb    BYTE PTR [si],bl
    2599:	0e                   	push   cs
    259a:	15 1c 0e             	adc    ax,0xe1c
    259d:	11 1c                	adc    WORD PTR [si],bx
    259f:	14 14                	adc    al,0x14
    25a1:	1c 16                	sbb    al,0x16
    25a3:	14 1c                	adc    al,0x1c
    25a5:	18 14                	sbb    BYTE PTR [si],dl
    25a7:	1c 1a                	sbb    al,0x1a
    25a9:	14 1c                	adc    al,0x1c
    25ab:	1c 14                	sbb    al,0x14
    25ad:	1c 1c                	sbb    al,0x1c
    25af:	14 1a                	adc    al,0x1a
    25b1:	1c 14                	sbb    al,0x14
    25b3:	18 1c                	sbb    BYTE PTR [si],bl
    25b5:	14 16                	adc    al,0x16
    25b7:	1c 14                	sbb    al,0x14
    25b9:	14 1c                	adc    al,0x1c
    25bb:	16                   	push   ss
    25bc:	14 1c                	adc    al,0x1c
    25be:	18 14                	sbb    BYTE PTR [si],dl
    25c0:	1c 1a                	sbb    al,0x1a
    25c2:	14 1c                	adc    al,0x1c
    25c4:	1c 14                	sbb    al,0x14
    25c6:	1a 1c                	sbb    bl,BYTE PTR [si]
    25c8:	14 18                	adc    al,0x18
    25ca:	1c 14                	sbb    al,0x14
    25cc:	16                   	push   ss
    25cd:	1c 14                	sbb    al,0x14
    25cf:	14 1c                	adc    al,0x1c
    25d1:	14 14                	adc    al,0x14
    25d3:	1c 16                	sbb    al,0x16
    25d5:	14 1c                	adc    al,0x1c
    25d7:	18 14                	sbb    BYTE PTR [si],dl
    25d9:	1c 1a                	sbb    al,0x1a
    25db:	14 1c                	adc    al,0x1c
    25dd:	1c 14                	sbb    al,0x14
    25df:	1a 1c                	sbb    bl,BYTE PTR [si]
    25e1:	14 18                	adc    al,0x18
    25e3:	1c 14                	sbb    al,0x14
    25e5:	16                   	push   ss
    25e6:	1c 00                	sbb    al,0x0
    25e8:	00 10                	add    BYTE PTR [bx+si],dl
    25ea:	04 00                	add    al,0x0
    25ec:	10 08                	adc    BYTE PTR [bx+si],cl
    25ee:	00 10                	add    BYTE PTR [bx+si],dl
    25f0:	0c 00                	or     al,0x0
    25f2:	10 10                	adc    BYTE PTR [bx+si],dl
    25f4:	00 10                	add    BYTE PTR [bx+si],dl
    25f6:	10 00                	adc    BYTE PTR [bx+si],al
    25f8:	0c 10                	or     al,0x10
    25fa:	00 08                	add    BYTE PTR [bx+si],cl
    25fc:	10 00                	adc    BYTE PTR [bx+si],al
    25fe:	04 10                	add    al,0x10
    2600:	00 00                	add    BYTE PTR [bx+si],al
    2602:	10 04                	adc    BYTE PTR [si],al
    2604:	00 10                	add    BYTE PTR [bx+si],dl
    2606:	08 00                	or     BYTE PTR [bx+si],al
    2608:	10 0c                	adc    BYTE PTR [si],cl
    260a:	00 10                	add    BYTE PTR [bx+si],dl
    260c:	10 00                	adc    BYTE PTR [bx+si],al
    260e:	0c 10                	or     al,0x10
    2610:	00 08                	add    BYTE PTR [bx+si],cl
    2612:	10 00                	adc    BYTE PTR [bx+si],al
    2614:	04 10                	add    al,0x10
    2616:	00 00                	add    BYTE PTR [bx+si],al
    2618:	10 00                	adc    BYTE PTR [bx+si],al
    261a:	00 10                	add    BYTE PTR [bx+si],dl
    261c:	04 00                	add    al,0x0
    261e:	10 08                	adc    BYTE PTR [bx+si],cl
    2620:	00 10                	add    BYTE PTR [bx+si],dl
    2622:	0c 00                	or     al,0x0
    2624:	10 10                	adc    BYTE PTR [bx+si],dl
    2626:	00 0c                	add    BYTE PTR [si],cl
    2628:	10 00                	adc    BYTE PTR [bx+si],al
    262a:	08 10                	or     BYTE PTR [bx+si],dl
    262c:	00 04                	add    BYTE PTR [si],al
    262e:	10 08                	adc    BYTE PTR [bx+si],cl
    2630:	08 10                	or     BYTE PTR [bx+si],dl
    2632:	0a 08                	or     cl,BYTE PTR [bx+si]
    2634:	10 0c                	adc    BYTE PTR [si],cl
    2636:	08 10                	or     BYTE PTR [bx+si],dl
    2638:	0e                   	push   cs
    2639:	08 10                	or     BYTE PTR [bx+si],dl
    263b:	10 08                	adc    BYTE PTR [bx+si],cl
    263d:	10 10                	adc    BYTE PTR [bx+si],dl
    263f:	08 0e 10 08          	or     BYTE PTR ds:0x810,cl
    2643:	0c 10                	or     al,0x10
    2645:	08 0a                	or     BYTE PTR [bp+si],cl
    2647:	10 08                	adc    BYTE PTR [bx+si],cl
    2649:	08 10                	or     BYTE PTR [bx+si],dl
    264b:	0a 08                	or     cl,BYTE PTR [bx+si]
    264d:	10 0c                	adc    BYTE PTR [si],cl
    264f:	08 10                	or     BYTE PTR [bx+si],dl
    2651:	0e                   	push   cs
    2652:	08 10                	or     BYTE PTR [bx+si],dl
    2654:	10 08                	adc    BYTE PTR [bx+si],cl
    2656:	0e                   	push   cs
    2657:	10 08                	adc    BYTE PTR [bx+si],cl
    2659:	0c 10                	or     al,0x10
    265b:	08 0a                	or     BYTE PTR [bp+si],cl
    265d:	10 08                	adc    BYTE PTR [bx+si],cl
    265f:	08 10                	or     BYTE PTR [bx+si],dl
    2661:	08 08                	or     BYTE PTR [bx+si],cl
    2663:	10 0a                	adc    BYTE PTR [bp+si],cl
    2665:	08 10                	or     BYTE PTR [bx+si],dl
    2667:	0c 08                	or     al,0x8
    2669:	10 0e 08 10          	adc    BYTE PTR ds:0x1008,cl
    266d:	10 08                	adc    BYTE PTR [bx+si],cl
    266f:	0e                   	push   cs
    2670:	10 08                	adc    BYTE PTR [bx+si],cl
    2672:	0c 10                	or     al,0x10
    2674:	08 0a                	or     BYTE PTR [bp+si],cl
    2676:	10 0b                	adc    BYTE PTR [bp+di],cl
    2678:	0b 10                	or     dx,WORD PTR [bx+si]
    267a:	0c 0b                	or     al,0xb
    267c:	10 0d                	adc    BYTE PTR [di],cl
    267e:	0b 10                	or     dx,WORD PTR [bx+si]
    2680:	0f 0b                	ud2
    2682:	10 10                	adc    BYTE PTR [bx+si],dl
    2684:	0b 10                	or     dx,WORD PTR [bx+si]
    2686:	10 0b                	adc    BYTE PTR [bp+di],cl
    2688:	0f 10 0b             	movups xmm1,XMMWORD PTR [bp+di]
    268b:	0d 10 0b             	or     ax,0xb10
    268e:	0c 10                	or     al,0x10
    2690:	0b 0b                	or     cx,WORD PTR [bp+di]
    2692:	10 0c                	adc    BYTE PTR [si],cl
    2694:	0b 10                	or     dx,WORD PTR [bx+si]
    2696:	0d 0b 10             	or     ax,0x100b
    2699:	0f 0b                	ud2
    269b:	10 10                	adc    BYTE PTR [bx+si],dl
    269d:	0b 0f                	or     cx,WORD PTR [bx]
    269f:	10 0b                	adc    BYTE PTR [bp+di],cl
    26a1:	0d 10 0b             	or     ax,0xb10
    26a4:	0c 10                	or     al,0x10
    26a6:	0b 0b                	or     cx,WORD PTR [bp+di]
    26a8:	10 0b                	adc    BYTE PTR [bp+di],cl
    26aa:	0b 10                	or     dx,WORD PTR [bx+si]
    26ac:	0c 0b                	or     al,0xb
    26ae:	10 0d                	adc    BYTE PTR [di],cl
    26b0:	0b 10                	or     dx,WORD PTR [bx+si]
    26b2:	0f 0b                	ud2
    26b4:	10 10                	adc    BYTE PTR [bx+si],dl
    26b6:	0b 0f                	or     cx,WORD PTR [bx]
    26b8:	10 0b                	adc    BYTE PTR [bp+di],cl
    26ba:	0d 10 0b             	or     ax,0xb10
    26bd:	0c 10                	or     al,0x10
    26bf:	00 00                	add    BYTE PTR [bx+si],al
    26c1:	00 00                	add    BYTE PTR [bx+si],al
    26c3:	00 00                	add    BYTE PTR [bx+si],al
    26c5:	00 00                	add    BYTE PTR [bx+si],al
    26c7:	00 00                	add    BYTE PTR [bx+si],al
    26c9:	00 00                	add    BYTE PTR [bx+si],al
    26cb:	00 00                	add    BYTE PTR [bx+si],al
    26cd:	00 00                	add    BYTE PTR [bx+si],al
    26cf:	00 00                	add    BYTE PTR [bx+si],al
    26d1:	00 00                	add    BYTE PTR [bx+si],al
    26d3:	00 00                	add    BYTE PTR [bx+si],al
    26d5:	00 00                	add    BYTE PTR [bx+si],al
    26d7:	bb 06 10             	mov    bx,0x1006
    26da:	f6 06 05 07 10       	test   BYTE PTR ds:0x705,0x10
    26df:	74 45                	je     0x2726
    26e1:	f6 06 fd 06 02       	test   BYTE PTR ds:0x6fd,0x2
    26e6:	74 3e                	je     0x2726
    26e8:	c7 06 a4 08 50 00    	mov    WORD PTR ds:0x8a4,0x50
    26ee:	c7 06 a6 08 b0 ff    	mov    WORD PTR ds:0x8a6,0xffb0
    26f4:	c7 06 a8 08 00 00    	mov    WORD PTR ds:0x8a8,0x0
    26fa:	eb 11                	jmp    0x270d
    26fc:	bb 6b 10             	mov    bx,0x106b
    26ff:	f6 06 05 07 10       	test   BYTE PTR ds:0x705,0x10
    2704:	74 20                	je     0x2726
    2706:	f6 06 fd 06 04       	test   BYTE PTR ds:0x6fd,0x4
    270b:	74 19                	je     0x2726
    270d:	b9 65 00             	mov    cx,0x65
    2710:	e8 53 fa             	call   0x2166
    2713:	f8                   	clc
    2714:	c3                   	ret
    2715:	bb d0 10             	mov    bx,0x10d0
    2718:	f6 06 05 07 10       	test   BYTE PTR ds:0x705,0x10
    271d:	74 07                	je     0x2726
    271f:	f6 06 fd 06 08       	test   BYTE PTR ds:0x6fd,0x8
    2724:	75 e7                	jne    0x270d
    2726:	f9                   	stc
    2727:	c3                   	ret
    2728:	50                   	push   ax
    2729:	e8 d0 ff             	call   0x26fc
    272c:	72 26                	jb     0x2754
    272e:	8f 06 36 02          	pop    WORD PTR ds:0x236
    2732:	c6 06 34 02 66       	mov    BYTE PTR ds:0x234,0x66
    2737:	c7 06 3a 02 20 03    	mov    WORD PTR ds:0x23a,0x320
    273d:	c7 06 3c 02 58 02    	mov    WORD PTR ds:0x23c,0x258
    2743:	c7 06 5e 02 64 00    	mov    WORD PTR ds:0x25e,0x64
    2749:	c6 06 38 02 64       	mov    BYTE PTR ds:0x238,0x64
    274e:	c7 06 6b 02 50 35    	mov    WORD PTR ds:0x26b,0x3550
    2754:	c3                   	ret
    2755:	91                   	xchg   cx,ax
    2756:	a1 3c 02             	mov    ax,ds:0x23c
    2759:	8b d8                	mov    bx,ax
    275b:	d1 eb                	shr    bx,1
    275d:	d1 eb                	shr    bx,1
    275f:	d1 eb                	shr    bx,1
    2761:	8a fb                	mov    bh,bl
    2763:	d0 eb                	shr    bl,1
    2765:	b5 0e                	mov    ch,0xe
    2767:	f6 f5                	div    ch
    2769:	8a e1                	mov    ah,cl
    276b:	33 c9                	xor    cx,cx
    276d:	3a e7                	cmp    ah,bh
    276f:	72 04                	jb     0x2775
    2771:	8a c7                	mov    al,bh
    2773:	eb 0d                	jmp    0x2782
    2775:	f6 06 04 07 10       	test   BYTE PTR ds:0x704,0x10
    277a:	75 04                	jne    0x2780
    277c:	3a e0                	cmp    ah,al
    277e:	73 03                	jae    0x2783
    2780:	93                   	xchg   bx,ax
    2781:	41                   	inc    cx
    2782:	41                   	inc    cx
    2783:	a2 39 02             	mov    ds:0x239,al
    2786:	c3                   	ret
    2787:	a1 36 02             	mov    ax,ds:0x236
    278a:	b4 00                	mov    ah,0x0
    278c:	e8 07 f9             	call   0x2096
    278f:	8a 16 39 02          	mov    dl,BYTE PTR ds:0x239
    2793:	91                   	xchg   cx,ax
    2794:	05 22 11             	add    ax,0x1122
    2797:	33 db                	xor    bx,bx
    2799:	89 1e 2e 07          	mov    WORD PTR ds:0x72e,bx
    279d:	89 1e 0e 07          	mov    WORD PTR ds:0x70e,bx
    27a1:	e8 f2 f8             	call   0x2096
    27a4:	c3                   	ret
    27a5:	a3 32 02             	mov    ds:0x232,ax
    27a8:	a1 3e 02             	mov    ax,ds:0x23e
    27ab:	a3 0c 07             	mov    ds:0x70c,ax
    27ae:	c3                   	ret
    27af:	06                   	push   es
    27b0:	0e                   	push   cs
    27b1:	07                   	pop    es
    27b2:	b9 00 01             	mov    cx,0x100
    27b5:	eb 36                	jmp    0x27ed
    27b7:	06                   	push   es
    27b8:	0e                   	push   cs
    27b9:	07                   	pop    es
    27ba:	80 3e ff 06 00       	cmp    BYTE PTR ds:0x6ff,0x0
    27bf:	74 29                	je     0x27ea
    27c1:	b0 10                	mov    al,0x10
    27c3:	bb 10 00             	mov    bx,0x10
    27c6:	33 d2                	xor    dx,dx
    27c8:	33 c9                	xor    cx,cx
    27ca:	b4 10                	mov    ah,0x10
    27cc:	e8 c7 f8             	call   0x2096
    27cf:	ba 35 11             	mov    dx,0x1135
    27d2:	83 3e 36 02 11       	cmp    WORD PTR ds:0x236,0x11
    27d7:	72 07                	jb     0x27e0
    27d9:	80 3e 40 02 01       	cmp    BYTE PTR ds:0x240,0x1
    27de:	74 03                	je     0x27e3
    27e0:	ba 46 11             	mov    dx,0x1146
    27e3:	b0 02                	mov    al,0x2
    27e5:	b4 10                	mov    ah,0x10
    27e7:	e8 ac f8             	call   0x2096
    27ea:	b9 10 00             	mov    cx,0x10
    27ed:	33 db                	xor    bx,bx
    27ef:	c4 16 4c 02          	les    dx,DWORD PTR ds:0x24c
    27f3:	b0 12                	mov    al,0x12
    27f5:	b4 10                	mov    ah,0x10
    27f7:	e8 9c f8             	call   0x2096
    27fa:	07                   	pop    es
    27fb:	c3                   	ret
    27fc:	83 f8 ff             	cmp    ax,0xffff
    27ff:	75 04                	jne    0x2805
    2801:	3b d0                	cmp    dx,ax
    2803:	74 1b                	je     0x2820
    2805:	ff 16 58 02          	call   WORD PTR ds:0x258
    2809:	72 15                	jb     0x2820
    280b:	8a fe                	mov    bh,dh
    280d:	86 f0                	xchg   al,dh
    280f:	86 ec                	xchg   ah,ch
    2811:	86 ca                	xchg   dl,cl
    2813:	b0 10                	mov    al,0x10
    2815:	55                   	push   bp
    2816:	56                   	push   si
    2817:	57                   	push   di
    2818:	b4 10                	mov    ah,0x10
    281a:	cd 10                	int    0x10
    281c:	5f                   	pop    di
    281d:	5e                   	pop    si
    281e:	5d                   	pop    bp
    281f:	f8                   	clc
    2820:	c3                   	ret
    2821:	80 fb 01             	cmp    bl,0x1
    2824:	77 13                	ja     0x2839
    2826:	f6 db                	neg    bl
    2828:	80 e3 0f             	and    bl,0xf
    282b:	eb 05                	jmp    0x2832
    282d:	80 fb 0f             	cmp    bl,0xf
    2830:	77 07                	ja     0x2839
    2832:	83 e2 3f             	and    dx,0x3f
    2835:	25 3f 3f             	and    ax,0x3f3f
    2838:	c3                   	ret
    2839:	f9                   	stc
    283a:	c3                   	ret
    283b:	8b c1                	mov    ax,cx
    283d:	8b da                	mov    bx,dx
    283f:	d1 e2                	shl    dx,1
    2841:	d1 e2                	shl    dx,1
    2843:	03 d3                	add    dx,bx
    2845:	b1 06                	mov    cl,0x6
    2847:	d3 e2                	shl    dx,cl
    2849:	03 c2                	add    ax,dx
    284b:	a3 0a 07             	mov    ds:0x70a,ax
    284e:	c6 06 08 07 ff       	mov    BYTE PTR ds:0x708,0xff
    2853:	c3                   	ret
    2854:	a2 09 07             	mov    ds:0x709,al
    2857:	f8                   	clc
    2858:	c3                   	ret
    2859:	1e                   	push   ds
    285a:	c5 1e 0a 07          	lds    bx,DWORD PTR ds:0x70a
    285e:	8a 07                	mov    al,BYTE PTR [bx]
    2860:	1f                   	pop    ds
    2861:	c3                   	ret
    2862:	1e                   	push   ds
    2863:	a0 09 07             	mov    al,ds:0x709
    2866:	c5 1e 0a 07          	lds    bx,DWORD PTR ds:0x70a
    286a:	88 07                	mov    BYTE PTR [bx],al
    286c:	1f                   	pop    ds
    286d:	c3                   	ret
    286e:	c6 06 cf 07 01       	mov    BYTE PTR ds:0x7cf,0x1
    2873:	a0 09 07             	mov    al,ds:0x709
    2876:	8b 1e 0a 07          	mov    bx,WORD PTR ds:0x70a
    287a:	26 88 07             	mov    BYTE PTR es:[bx],al
    287d:	c3                   	ret
    287e:	93                   	xchg   bx,ax
    287f:	92                   	xchg   dx,ax
    2880:	99                   	cwd
    2881:	92                   	xchg   dx,ax
    2882:	a2 b0 08             	mov    ds:0x8b0,al
    2885:	93                   	xchg   bx,ax
    2886:	b0 00                	mov    al,0x0
    2888:	8b 1e 1c 07          	mov    bx,WORD PTR ds:0x71c
    288c:	42                   	inc    dx
    288d:	f6 06 fe 06 02       	test   BYTE PTR ds:0x6fe,0x2
    2892:	74 33                	je     0x28c7
    2894:	d1 c5                	rol    bp,1
    2896:	73 03                	jae    0x289b
    2898:	26 88 25             	mov    BYTE PTR es:[di],ah
    289b:	0b f6                	or     si,si
    289d:	79 19                	jns    0x28b8
    289f:	03 f3                	add    si,bx
    28a1:	47                   	inc    di
    28a2:	74 05                	je     0x28a9
    28a4:	e2 ee                	loop   0x2894
    28a6:	c3                   	ret
    28a7:	b0 00                	mov    al,0x0
    28a9:	e2 01                	loop   0x28ac
    28ab:	c3                   	ret
    28ac:	78 05                	js     0x28b3
    28ae:	e8 24 08             	call   0x30d5
    28b1:	eb e1                	jmp    0x2894
    28b3:	e8 17 08             	call   0x30cd
    28b6:	eb dc                	jmp    0x2894
    28b8:	03 36 1e 07          	add    si,WORD PTR ds:0x71e
    28bc:	03 fa                	add    di,dx
    28be:	12 06 b0 08          	adc    al,BYTE PTR ds:0x8b0
    28c2:	75 e3                	jne    0x28a7
    28c4:	e2 ce                	loop   0x2894
    28c6:	c3                   	ret
    28c7:	d1 c5                	rol    bp,1
    28c9:	73 04                	jae    0x28cf
    28cb:	ff 16 3c 07          	call   WORD PTR ds:0x73c
    28cf:	0b f6                	or     si,si
    28d1:	79 19                	jns    0x28ec
    28d3:	03 f3                	add    si,bx
    28d5:	47                   	inc    di
    28d6:	74 05                	je     0x28dd
    28d8:	e2 ed                	loop   0x28c7
    28da:	c3                   	ret
    28db:	b0 00                	mov    al,0x0
    28dd:	e2 01                	loop   0x28e0
    28df:	c3                   	ret
    28e0:	78 d1                	js     0x28b3
    28e2:	e8 f0 07             	call   0x30d5
    28e5:	eb e0                	jmp    0x28c7
    28e7:	e8 e3 07             	call   0x30cd
    28ea:	eb db                	jmp    0x28c7
    28ec:	03 36 1e 07          	add    si,WORD PTR ds:0x71e
    28f0:	03 fa                	add    di,dx
    28f2:	12 06 b0 08          	adc    al,BYTE PTR ds:0x8b0
    28f6:	75 e3                	jne    0x28db
    28f8:	e2 cd                	loop   0x28c7
    28fa:	c3                   	ret
    28fb:	93                   	xchg   bx,ax
    28fc:	8b c2                	mov    ax,dx
    28fe:	99                   	cwd
    28ff:	92                   	xchg   dx,ax
    2900:	a2 b0 08             	mov    ds:0x8b0,al
    2903:	93                   	xchg   bx,ax
    2904:	b0 00                	mov    al,0x0
    2906:	8b 1e 1c 07          	mov    bx,WORD PTR ds:0x71c
    290a:	f6 06 fe 06 02       	test   BYTE PTR ds:0x6fe,0x2
    290f:	74 39                	je     0x294a
    2911:	d1 c5                	rol    bp,1
    2913:	73 03                	jae    0x2918
    2915:	26 88 25             	mov    BYTE PTR es:[di],ah
    2918:	0b f6                	or     si,si
    291a:	79 1e                	jns    0x293a
    291c:	03 f3                	add    si,bx
    291e:	03 fa                	add    di,dx
    2920:	12 06 b0 08          	adc    al,BYTE PTR ds:0x8b0
    2924:	75 03                	jne    0x2929
    2926:	e2 e9                	loop   0x2911
    2928:	c3                   	ret
    2929:	e2 01                	loop   0x292c
    292b:	c3                   	ret
    292c:	b0 00                	mov    al,0x0
    292e:	78 05                	js     0x2935
    2930:	e8 a2 07             	call   0x30d5
    2933:	eb dc                	jmp    0x2911
    2935:	e8 95 07             	call   0x30cd
    2938:	eb d7                	jmp    0x2911
    293a:	03 36 1e 07          	add    si,WORD PTR ds:0x71e
    293e:	f9                   	stc
    293f:	13 fa                	adc    di,dx
    2941:	12 06 b0 08          	adc    al,BYTE PTR ds:0x8b0
    2945:	75 e2                	jne    0x2929
    2947:	e2 c8                	loop   0x2911
    2949:	c3                   	ret
    294a:	d1 c5                	rol    bp,1
    294c:	73 04                	jae    0x2952
    294e:	ff 16 3c 07          	call   WORD PTR ds:0x73c
    2952:	0b f6                	or     si,si
    2954:	79 1e                	jns    0x2974
    2956:	03 f3                	add    si,bx
    2958:	03 fa                	add    di,dx
    295a:	12 06 b0 08          	adc    al,BYTE PTR ds:0x8b0
    295e:	75 03                	jne    0x2963
    2960:	e2 e8                	loop   0x294a
    2962:	c3                   	ret
    2963:	e2 01                	loop   0x2966
    2965:	c3                   	ret
    2966:	b0 00                	mov    al,0x0
    2968:	78 05                	js     0x296f
    296a:	e8 68 07             	call   0x30d5
    296d:	eb db                	jmp    0x294a
    296f:	e8 5b 07             	call   0x30cd
    2972:	eb d6                	jmp    0x294a
    2974:	03 36 1e 07          	add    si,WORD PTR ds:0x71e
    2978:	f9                   	stc
    2979:	13 fa                	adc    di,dx
    297b:	12 06 b0 08          	adc    al,BYTE PTR ds:0x8b0
    297f:	75 e2                	jne    0x2963
    2981:	e2 c7                	loop   0x294a
    2983:	c3                   	ret
    2984:	96                   	xchg   si,ax
    2985:	92                   	xchg   dx,ax
    2986:	99                   	cwd
    2987:	96                   	xchg   si,ax
    2988:	b0 00                	mov    al,0x0
    298a:	f6 06 fe 06 02       	test   BYTE PTR ds:0x6fe,0x2
    298f:	74 43                	je     0x29d4
    2991:	83 fd ff             	cmp    bp,0xffff
    2994:	75 1d                	jne    0x29b3
    2996:	26 88 25             	mov    BYTE PTR es:[di],ah
    2999:	03 fe                	add    di,si
    299b:	12 c2                	adc    al,dl
    299d:	75 03                	jne    0x29a2
    299f:	e2 f5                	loop   0x2996
    29a1:	c3                   	ret
    29a2:	e2 01                	loop   0x29a5
    29a4:	c3                   	ret
    29a5:	b0 00                	mov    al,0x0
    29a7:	78 05                	js     0x29ae
    29a9:	e8 29 07             	call   0x30d5
    29ac:	eb e8                	jmp    0x2996
    29ae:	e8 1c 07             	call   0x30cd
    29b1:	eb e3                	jmp    0x2996
    29b3:	d1 c5                	rol    bp,1
    29b5:	73 03                	jae    0x29ba
    29b7:	26 88 25             	mov    BYTE PTR es:[di],ah
    29ba:	03 fe                	add    di,si
    29bc:	12 c2                	adc    al,dl
    29be:	75 03                	jne    0x29c3
    29c0:	e2 f1                	loop   0x29b3
    29c2:	c3                   	ret
    29c3:	e2 01                	loop   0x29c6
    29c5:	c3                   	ret
    29c6:	b0 00                	mov    al,0x0
    29c8:	78 05                	js     0x29cf
    29ca:	e8 08 07             	call   0x30d5
    29cd:	eb e4                	jmp    0x29b3
    29cf:	e8 fb 06             	call   0x30cd
    29d2:	eb df                	jmp    0x29b3
    29d4:	8b 1e 3c 07          	mov    bx,WORD PTR ds:0x73c
    29d8:	d1 c5                	rol    bp,1
    29da:	73 02                	jae    0x29de
    29dc:	ff d3                	call   bx
    29de:	03 fe                	add    di,si
    29e0:	12 c2                	adc    al,dl
    29e2:	75 03                	jne    0x29e7
    29e4:	e2 f2                	loop   0x29d8
    29e6:	c3                   	ret
    29e7:	e2 01                	loop   0x29ea
    29e9:	c3                   	ret
    29ea:	b0 00                	mov    al,0x0
    29ec:	78 05                	js     0x29f3
    29ee:	e8 e4 06             	call   0x30d5
    29f1:	eb e5                	jmp    0x29d8
    29f3:	e8 d7 06             	call   0x30cd
    29f6:	eb e0                	jmp    0x29d8
    29f8:	26 08 25             	or     BYTE PTR es:[di],ah
    29fb:	c3                   	ret
    29fc:	26 20 25             	and    BYTE PTR es:[di],ah
    29ff:	c3                   	ret
    2a00:	26 30 25             	xor    BYTE PTR es:[di],ah
    2a03:	c3                   	ret
    2a04:	78 17                	js     0x2a1d
    2a06:	7c 17                	jl     0x2a1f
    2a08:	00 00                	add    BYTE PTR [bx+si],al
    2a0a:	00 00                	add    BYTE PTR [bx+si],al
    2a0c:	80 17 f4             	adc    BYTE PTR [bx],0xf4
    2a0f:	17                   	pop    ss
    2a10:	ef                   	out    dx,ax
    2a11:	17                   	pop    ss
    2a12:	f9                   	stc
    2a13:	17                   	pop    ss
    2a14:	9c                   	pushf
    2a15:	0f fe 17             	paddd  mm2,QWORD PTR [bx]
    2a18:	32 e4                	xor    ah,ah
    2a1a:	d1 e0                	shl    ax,1
    2a1c:	8b d8                	mov    bx,ax
    2a1e:	2e 8b 87 8e 17       	mov    ax,WORD PTR cs:[bx+0x178e]
    2a23:	a3 99 02             	mov    ds:0x299,ax
    2a26:	2e 8b 87 84 17       	mov    ax,WORD PTR cs:[bx+0x1784]
    2a2b:	a3 3c 07             	mov    ds:0x73c,ax
    2a2e:	c3                   	ret
    2a2f:	8b cd                	mov    cx,bp
    2a31:	d1 e9                	shr    cx,1
    2a33:	d1 e9                	shr    cx,1
    2a35:	d1 e9                	shr    cx,1
    2a37:	bb a6 0f             	mov    bx,0xfa6
    2a3a:	8b d7                	mov    dx,di
    2a3c:	f7 da                	neg    dx
    2a3e:	74 04                	je     0x2a44
    2a40:	3b ca                	cmp    cx,dx
    2a42:	77 03                	ja     0x2a47
    2a44:	f3 a4                	rep movs BYTE PTR es:[di],BYTE PTR ds:[si]
    2a46:	c3                   	ret
    2a47:	2b ca                	sub    cx,dx
    2a49:	87 ca                	xchg   dx,cx
    2a4b:	f3 a4                	rep movs BYTE PTR es:[di],BYTE PTR ds:[si]
    2a4d:	87 ca                	xchg   dx,cx
    2a4f:	ff d3                	call   bx
    2a51:	eb f1                	jmp    0x2a44
    2a53:	36 8b 1e 99 02       	mov    bx,WORD PTR ss:0x299
    2a58:	8b d6                	mov    dx,si
    2a5a:	8b cd                	mov    cx,bp
    2a5c:	d1 e9                	shr    cx,1
    2a5e:	d1 e9                	shr    cx,1
    2a60:	d1 e9                	shr    cx,1
    2a62:	81 fb 9c 0f          	cmp    bx,0xf9c
    2a66:	74 d4                	je     0x2a3c
    2a68:	ac                   	lods   al,BYTE PTR ds:[si]
    2a69:	0b f6                	or     si,si
    2a6b:	74 18                	je     0x2a85
    2a6d:	ff e3                	jmp    bx
    2a6f:	26 20 05             	and    BYTE PTR es:[di],al
    2a72:	eb 0d                	jmp    0x2a81
    2a74:	26 08 05             	or     BYTE PTR es:[di],al
    2a77:	eb 08                	jmp    0x2a81
    2a79:	f6 d0                	not    al
    2a7b:	aa                   	stos   BYTE PTR es:[di],al
    2a7c:	eb 04                	jmp    0x2a82
    2a7e:	26 30 05             	xor    BYTE PTR es:[di],al
    2a81:	47                   	inc    di
    2a82:	e2 e4                	loop   0x2a68
    2a84:	c3                   	ret
    2a85:	e8 94 f7             	call   0x221c
    2a88:	ff e3                	jmp    bx
    2a8a:	57                   	push   di
    2a8b:	06                   	push   es
    2a8c:	c6 06 cf 07 01       	mov    BYTE PTR ds:0x7cf,0x1
    2a91:	c4 3e 0a 07          	les    di,DWORD PTR ds:0x70a
    2a95:	a0 09 07             	mov    al,ds:0x709
    2a98:	80 3e 17 07 00       	cmp    BYTE PTR ds:0x717,0x0
    2a9d:	74 23                	je     0x2ac2
    2a9f:	8b cf                	mov    cx,di
    2aa1:	83 e1 07             	and    cx,0x7
    2aa4:	b4 01                	mov    ah,0x1
    2aa6:	d2 cc                	ror    ah,cl
    2aa8:	87 cb                	xchg   bx,cx
    2aaa:	8a 1e 87 08          	mov    bl,BYTE PTR ds:0x887
    2aae:	8a 97 bf 07          	mov    dl,BYTE PTR [bx+0x7bf]
    2ab2:	d0 cc                	ror    ah,1
    2ab4:	84 e2                	test   dl,ah
    2ab6:	74 05                	je     0x2abd
    2ab8:	aa                   	stos   BYTE PTR es:[di],al
    2ab9:	e2 f7                	loop   0x2ab2
    2abb:	eb 09                	jmp    0x2ac6
    2abd:	47                   	inc    di
    2abe:	e2 f2                	loop   0x2ab2
    2ac0:	eb 04                	jmp    0x2ac6
    2ac2:	8b cb                	mov    cx,bx
    2ac4:	f3 aa                	rep stos BYTE PTR es:[di],al
    2ac6:	07                   	pop    es
    2ac7:	5f                   	pop    di
    2ac8:	c3                   	ret
    2ac9:	52                   	push   dx
    2aca:	57                   	push   di
    2acb:	06                   	push   es
    2acc:	e8 b7 04             	call   0x2f86
    2acf:	c4 3e 0a 07          	les    di,DWORD PTR ds:0x70a
    2ad3:	8a 16 16 07          	mov    dl,BYTE PTR ds:0x716
    2ad7:	8a 36 09 07          	mov    dh,BYTE PTR ds:0x709
    2adb:	33 c9                	xor    cx,cx
    2add:	33 db                	xor    bx,bx
    2adf:	b4 ff                	mov    ah,0xff
    2ae1:	84 26 17 07          	test   BYTE PTR ds:0x717,ah
    2ae5:	74 05                	je     0x2aec
    2ae7:	e8 b3 00             	call   0x2b9d
    2aea:	d0 c4                	rol    ah,1
    2aec:	3b 3e 2c 07          	cmp    di,WORD PTR ds:0x72c
    2af0:	74 24                	je     0x2b16
    2af2:	83 ef 01             	sub    di,0x1
    2af5:	72 12                	jb     0x2b09
    2af7:	26 8a 05             	mov    al,BYTE PTR es:[di]
    2afa:	3a c2                	cmp    al,dl
    2afc:	74 15                	je     0x2b13
    2afe:	32 c6                	xor    al,dh
    2b00:	d0 cc                	ror    ah,1
    2b02:	73 02                	jae    0x2b06
    2b04:	0a c8                	or     cl,al
    2b06:	43                   	inc    bx
    2b07:	eb e3                	jmp    0x2aec
    2b09:	e8 e1 04             	call   0x2fed
    2b0c:	eb e9                	jmp    0x2af7
    2b0e:	e8 e8 04             	call   0x2ff9
    2b11:	eb 03                	jmp    0x2b16
    2b13:	47                   	inc    di
    2b14:	74 f8                	je     0x2b0e
    2b16:	89 3e 0a 07          	mov    WORD PTR ds:0x70a,di
    2b1a:	0b db                	or     bx,bx
    2b1c:	74 08                	je     0x2b26
    2b1e:	53                   	push   bx
    2b1f:	51                   	push   cx
    2b20:	ff 16 8f 02          	call   WORD PTR ds:0x28f
    2b24:	59                   	pop    cx
    2b25:	5b                   	pop    bx
    2b26:	07                   	pop    es
    2b27:	5f                   	pop    di
    2b28:	5a                   	pop    dx
    2b29:	c3                   	ret
    2b2a:	06                   	push   es
    2b2b:	55                   	push   bp
    2b2c:	8b da                	mov    bx,dx
    2b2e:	c4 3e 0a 07          	les    di,DWORD PTR ds:0x70a
    2b32:	8a 16 16 07          	mov    dl,BYTE PTR ds:0x716
    2b36:	8a 36 09 07          	mov    dh,BYTE PTR ds:0x709
    2b3a:	33 c9                	xor    cx,cx
    2b3c:	26 8a 05             	mov    al,BYTE PTR es:[di]
    2b3f:	3a c2                	cmp    al,dl
    2b41:	75 11                	jne    0x2b54
    2b43:	4b                   	dec    bx
    2b44:	74 0a                	je     0x2b50
    2b46:	47                   	inc    di
    2b47:	3b 3e 30 07          	cmp    di,WORD PTR ds:0x730
    2b4b:	76 ef                	jbe    0x2b3c
    2b4d:	4f                   	dec    di
    2b4e:	33 db                	xor    bx,bx
    2b50:	8b d3                	mov    dx,bx
    2b52:	eb 3c                	jmp    0x2b90
    2b54:	89 3e 18 07          	mov    WORD PTR ds:0x718,di
    2b58:	89 3e 0a 07          	mov    WORD PTR ds:0x70a,di
    2b5c:	53                   	push   bx
    2b5d:	33 db                	xor    bx,bx
    2b5f:	b4 ff                	mov    ah,0xff
    2b61:	84 26 17 07          	test   BYTE PTR ds:0x717,ah
    2b65:	74 03                	je     0x2b6a
    2b67:	e8 33 00             	call   0x2b9d
    2b6a:	3b 3e 30 07          	cmp    di,WORD PTR ds:0x730
    2b6e:	77 13                	ja     0x2b83
    2b70:	26 8a 05             	mov    al,BYTE PTR es:[di]
    2b73:	3a c2                	cmp    al,dl
    2b75:	74 0d                	je     0x2b84
    2b77:	32 c6                	xor    al,dh
    2b79:	d0 c4                	rol    ah,1
    2b7b:	73 02                	jae    0x2b7f
    2b7d:	0a c8                	or     cl,al
    2b7f:	43                   	inc    bx
    2b80:	47                   	inc    di
    2b81:	eb e7                	jmp    0x2b6a
    2b83:	4f                   	dec    di
    2b84:	0b db                	or     bx,bx
    2b86:	74 07                	je     0x2b8f
    2b88:	53                   	push   bx
    2b89:	51                   	push   cx
    2b8a:	e8 fd fe             	call   0x2a8a
    2b8d:	59                   	pop    cx
    2b8e:	5b                   	pop    bx
    2b8f:	5a                   	pop    dx
    2b90:	89 3e 0a 07          	mov    WORD PTR ds:0x70a,di
    2b94:	33 ff                	xor    di,di
    2b96:	8b 36 18 07          	mov    si,WORD PTR ds:0x718
    2b9a:	5d                   	pop    bp
    2b9b:	07                   	pop    es
    2b9c:	c3                   	ret
    2b9d:	8a 1e 87 08          	mov    bl,BYTE PTR ds:0x887
    2ba1:	8a a7 bf 07          	mov    ah,BYTE PTR [bx+0x7bf]
    2ba5:	8a df                	mov    bl,bh
    2ba7:	8b cf                	mov    cx,di
    2ba9:	80 e1 07             	and    cl,0x7
    2bac:	d2 c4                	rol    ah,cl
    2bae:	33 c9                	xor    cx,cx
    2bb0:	c3                   	ret
    2bb1:	00 64 00             	add    BYTE PTR [si+0x0],ah
    2bb4:	00 01                	add    BYTE PTR [bx+di],al
    2bb6:	50                   	push   ax
    2bb7:	19 80 02 90          	sbb    WORD PTR [bx+si-0x6ffe],ax
    2bbb:	01 00                	add    WORD PTR [bx+si],ax
    2bbd:	a0 ff ff             	mov    al,ds:0xffff
    2bc0:	ff 00                	inc    WORD PTR [bx+si]
    2bc2:	00 00                	add    BYTE PTR [bx+si],al
    2bc4:	0f 02 57 11          	lar    dx,WORD PTR [bx+0x11]
    2bc8:	28 01                	sub    BYTE PTR [bx+di],al
    2bca:	57                   	push   di
    2bcb:	11 28                	adc    WORD PTR [bx+si],bp
    2bcd:	01 6e 1c             	add    WORD PTR [bp+0x1c],bp
    2bd0:	25 15 2f             	and    ax,0x2f15
    2bd3:	15 7c 15             	adc    ax,0x157c
    2bd6:	b2 15                	mov    dl,0x15
    2bd8:	a3 3f 08             	mov    ds:0x83f,ax
    2bdb:	01 80 02 ff          	add    WORD PTR [bx+si-0xfe],ax
    2bdf:	ff 01                	inc    WORD PTR [bx+di]
    2be1:	00 00                	add    BYTE PTR [bx+si],al
    2be3:	00 00                	add    BYTE PTR [bx+si],al
    2be5:	d5 00                	aad    0x0
    2be7:	33 01                	xor    ax,WORD PTR [bx+di]
    2be9:	e3 1c                	jcxz   0x2c07
    2beb:	65 1d 8a 1d          	gs sbb ax,0x1d8a
    2bef:	a5                   	movs   WORD PTR es:[di],WORD PTR ds:[si]
    2bf0:	1d af 1d             	sbb    ax,0x1daf
    2bf3:	cb                   	retf
    2bf4:	1d d4 15             	sbb    ax,0x15d4
    2bf7:	d5 1d                	aad    0x1d
    2bf9:	fa                   	cli
    2bfa:	1d 22 1e             	sbb    ax,0x1e22
    2bfd:	71 30                	jno    0x2c2f
    2bff:	75 30                	jne    0x2c31
    2c01:	fe                   	(bad)
    2c02:	15 7b 16             	adc    ax,0x167b
    2c05:	04 17                	add    al,0x17
    2c07:	13 1f                	adc    bx,WORD PTR [bx]
    2c09:	62 1e c6 1e          	bound  bx,DWORD PTR ds:0x1ec6
    2c0d:	43                   	inc    bx
    2c0e:	1f                   	pop    ds
    2c0f:	b4 1f                	mov    ah,0x1f
    2c11:	05 32 49             	add    ax,0x4932
    2c14:	18 fd                	sbb    ch,bh
    2c16:	1f                   	pop    ds
    2c17:	66 00 02             	data32 add BYTE PTR [bp+si],al
    2c1a:	01 50 19             	add    WORD PTR [bx+si+0x19],dx
    2c1d:	20 03                	and    BYTE PTR [bp+di],al
    2c1f:	58                   	pop    ax
    2c20:	02 00                	add    al,BYTE PTR [bx+si]
    2c22:	a0 0f ff             	mov    al,ds:0xff0f
    2c25:	ff 00                	inc    WORD PTR [bx+si]
    2c27:	00 00                	add    BYTE PTR [bx+si],al
    2c29:	0f 02 57 11          	lar    dx,WORD PTR [bx+0x11]
    2c2d:	28 01                	sub    BYTE PTR [bx+di],al
    2c2f:	57                   	push   di
    2c30:	11 28                	adc    WORD PTR [bx+si],bp
    2c32:	01 6e 1c             	add    WORD PTR [bp+0x1c],bp
    2c35:	25 15 37             	and    ax,0x3715
    2c38:	15 7c 15             	adc    ax,0x157c
    2c3b:	ad                   	lods   ax,WORD PTR ds:[si]
    2c3c:	15 a3 3f             	adc    ax,0x3fa3
    2c3f:	01 04                	add    WORD PTR [si],ax
    2c41:	64 00 80 01 08       	add    BYTE PTR fs:[bx+si+0x801],al
    2c46:	00 03                	add    BYTE PTR [bp+di],al
    2c48:	07                   	pop    es
    2c49:	00 00                	add    BYTE PTR [bx+si],al
    2c4b:	01 00                	add    WORD PTR [bx+si],ax
    2c4d:	01 9c 1c 5e          	add    WORD PTR [si+0x5e1c],bx
    2c51:	1d 8a 1d             	sbb    ax,0x1d8a
    2c54:	a5                   	movs   WORD PTR es:[di],WORD PTR ds:[si]
    2c55:	1d af 1d             	sbb    ax,0x1daf
    2c58:	cb                   	retf
    2c59:	1d ca 35             	sbb    ax,0x35ca
    2c5c:	ea 1d 12 1e 3e       	jmp    0x3e1e:0x121d
    2c61:	1e                   	push   ds
    2c62:	6a 36                	push   0x36
    2c64:	c1 0f 7e             	ror    WORD PTR [bx],0x7e
    2c67:	36 e1 36             	ss loope 0x2ca0
    2c6a:	31 37                	xor    WORD PTR [bx],si
    2c6c:	76 37                	jbe    0x2ca5
    2c6e:	9e                   	sahf
    2c6f:	37                   	aaa
    2c70:	e3 37                	jcxz   0x2ca9
    2c72:	79 38                	jns    0x2cac
    2c74:	f7 1f                	neg    WORD PTR [bx]
    2c76:	a7                   	cmps   WORD PTR ds:[si],WORD PTR es:[di]
    2c77:	39 fc                	cmp    sp,di
    2c79:	3c d8                	cmp    al,0xd8
    2c7b:	3d 97 19             	cmp    ax,0x1997
    2c7e:	32 19                	xor    bl,BYTE PTR [bx+di]
    2c80:	80 02 90             	add    BYTE PTR [bp+si],0x90
    2c83:	01 08                	add    WORD PTR [bx+si],cx
    2c85:	10 01                	adc    BYTE PTR [bx+di],al
    2c87:	08 01                	or     BYTE PTR [bx+di],al
    2c89:	04 00                	add    al,0x0
    2c8b:	00 80 02 e0          	add    BYTE PTR [bx+si-0x1ffe],al
    2c8f:	01 08                	add    WORD PTR [bx+si],cx
    2c91:	10 01                	adc    BYTE PTR [bx+di],al
    2c93:	08 01                	or     BYTE PTR [bx+di],al
    2c95:	04 00                	add    al,0x0
    2c97:	00 20                	add    BYTE PTR [bx+si],ah
    2c99:	03 58 02             	add    bx,WORD PTR [bx+si+0x2]
    2c9c:	08 08                	or     BYTE PTR [bx+si],cl
    2c9e:	04 04                	add    al,0x4
    2ca0:	01 03                	add    WORD PTR [bp+di],ax
    2ca2:	00 00                	add    BYTE PTR [bx+si],al
    2ca4:	80 02 90             	add    BYTE PTR [bp+si],0x90
    2ca7:	01 08                	add    WORD PTR [bx+si],cx
    2ca9:	08 01                	or     BYTE PTR [bx+di],al
    2cab:	08 01                	or     BYTE PTR [bx+di],al
    2cad:	04 00                	add    al,0x0
    2caf:	00 00                	add    BYTE PTR [bx+si],al
    2cb1:	04 00                	add    al,0x0
    2cb3:	03 08                	add    cx,WORD PTR [bx+si]
    2cb5:	08 04                	or     BYTE PTR [si],al
    2cb7:	04 01                	add    al,0x1
    2cb9:	03 00                	add    ax,WORD PTR [bx+si]
    2cbb:	00 00                	add    BYTE PTR [bx+si],al
    2cbd:	04 00                	add    al,0x0
    2cbf:	03 08                	add    cx,WORD PTR [bx+si]
    2cc1:	08 01                	or     BYTE PTR [bx+di],al
    2cc3:	08 01                	or     BYTE PTR [bx+di],al
    2cc5:	04 00                	add    al,0x0
    2cc7:	00 00                	add    BYTE PTR [bx+si],al
    2cc9:	05 00 04             	add    ax,0x400
    2ccc:	08 08                	or     BYTE PTR [bx+si],cl
    2cce:	04 04                	add    al,0x4
    2cd0:	01 03                	add    WORD PTR [bp+di],ax
    2cd2:	00 00                	add    BYTE PTR [bx+si],al
    2cd4:	00 05                	add    BYTE PTR [di],al
    2cd6:	00 04                	add    BYTE PTR [si],al
    2cd8:	08 08                	or     BYTE PTR [bx+si],cl
    2cda:	01 08                	add    WORD PTR [bx+si],cx
    2cdc:	01 04                	add    WORD PTR [si],ax
    2cde:	00 00                	add    BYTE PTR [bx+si],al
    2ce0:	55                   	push   bp
    2ce1:	8b ec                	mov    bp,sp
    2ce3:	81 ec 00 01          	sub    sp,0x100
    2ce7:	c7 06 8c 07 13 00    	mov    WORD PTR ds:0x78c,0x13
    2ced:	16                   	push   ss
    2cee:	07                   	pop    es
    2cef:	8d be 00 ff          	lea    di,[bp-0x100]
    2cf3:	b8 00 4f             	mov    ax,0x4f00
    2cf6:	e8 9d f3             	call   0x2096
    2cf9:	83 f8 4f             	cmp    ax,0x4f
    2cfc:	75 37                	jne    0x2d35
    2cfe:	26 81 3d 56 45       	cmp    WORD PTR es:[di],0x4556
    2d03:	75 30                	jne    0x2d35
    2d05:	26 81 7d 02 53 41    	cmp    WORD PTR es:[di+0x2],0x4153
    2d0b:	75 28                	jne    0x2d35
    2d0d:	c6 06 04 07 88       	mov    BYTE PTR ds:0x704,0x88
    2d12:	c6 06 05 07 98       	mov    BYTE PTR ds:0x705,0x98
    2d17:	26 c4 7d 0e          	les    di,DWORD PTR es:[di+0xe]
    2d1b:	26 8b 05             	mov    ax,WORD PTR es:[di]
    2d1e:	83 c7 02             	add    di,0x2
    2d21:	3d 00 01             	cmp    ax,0x100
    2d24:	72 f5                	jb     0x2d1b
    2d26:	83 f8 ff             	cmp    ax,0xffff
    2d29:	74 0a                	je     0x2d35
    2d2b:	3d 01 01             	cmp    ax,0x101
    2d2e:	77 eb                	ja     0x2d1b
    2d30:	a3 8c 07             	mov    ds:0x78c,ax
    2d33:	75 e6                	jne    0x2d1b
    2d35:	8b e5                	mov    sp,bp
    2d37:	5d                   	pop    bp
    2d38:	c3                   	ret
    2d39:	55                   	push   bp
    2d3a:	8b ec                	mov    bp,sp
    2d3c:	81 ec 02 01          	sub    sp,0x102
    2d40:	57                   	push   di
    2d41:	f6 06 05 07 10       	test   BYTE PTR ds:0x705,0x10
    2d46:	74 52                	je     0x2d9a
    2d48:	89 46 fe             	mov    WORD PTR [bp-0x2],ax
    2d4b:	16                   	push   ss
    2d4c:	07                   	pop    es
    2d4d:	8d be fe fe          	lea    di,[bp-0x102]
    2d51:	b9 80 00             	mov    cx,0x80
    2d54:	33 c0                	xor    ax,ax
    2d56:	f3 ab                	rep stos WORD PTR es:[di],ax
    2d58:	81 ef 00 01          	sub    di,0x100
    2d5c:	a3 88 07             	mov    ds:0x788,ax
    2d5f:	a3 8a 07             	mov    ds:0x78a,ax
    2d62:	a3 86 07             	mov    ds:0x786,ax
    2d65:	8b 4e fe             	mov    cx,WORD PTR [bp-0x2]
    2d68:	b8 01 4f             	mov    ax,0x4f01
    2d6b:	e8 28 f3             	call   0x2096
    2d6e:	83 f8 4f             	cmp    ax,0x4f
    2d71:	75 27                	jne    0x2d9a
    2d73:	26 8b 05             	mov    ax,WORD PTR es:[di]
    2d76:	a8 01                	test   al,0x1
    2d78:	74 20                	je     0x2d9a
    2d7a:	a8 04                	test   al,0x4
    2d7c:	75 05                	jne    0x2d83
    2d7e:	c6 06 f4 06 04       	mov    BYTE PTR ds:0x6f4,0x4
    2d83:	91                   	xchg   cx,ax
    2d84:	83 f8 6a             	cmp    ax,0x6a
    2d87:	74 05                	je     0x2d8e
    2d89:	3d 02 01             	cmp    ax,0x102
    2d8c:	75 0f                	jne    0x2d9d
    2d8e:	e8 97 f9             	call   0x2728
    2d91:	c7 06 50 02 6e 1c    	mov    WORD PTR ds:0x250,0x1c6e
    2d97:	e9 16 01             	jmp    0x2eb0
    2d9a:	e9 12 01             	jmp    0x2eaf
    2d9d:	f6 c1 02             	test   cl,0x2
    2da0:	75 24                	jne    0x2dc6
    2da2:	80 ec 01             	sub    ah,0x1
    2da5:	75 f3                	jne    0x2d9a
    2da7:	3c 07                	cmp    al,0x7
    2da9:	77 ef                	ja     0x2d9a
    2dab:	b9 0c 00             	mov    cx,0xc
    2dae:	d1 e0                	shl    ax,1
    2db0:	d1 e0                	shl    ax,1
    2db2:	8b d8                	mov    bx,ax
    2db4:	d1 e0                	shl    ax,1
    2db6:	03 d8                	add    bx,ax
    2db8:	2e 8b 87 00 1a       	mov    ax,WORD PTR cs:[bx+0x1a00]
    2dbd:	26 89 41 12          	mov    WORD PTR es:[bx+di+0x12],ax
    2dc1:	83 c3 02             	add    bx,0x2
    2dc4:	e2 f2                	loop   0x2db8
    2dc6:	26 8b 5d 02          	mov    bx,WORD PTR es:[di+0x2]
    2dca:	81 e3 07 07          	and    bx,0x707
    2dce:	26 8b 45 06          	mov    ax,WORD PTR es:[di+0x6]
    2dd2:	83 f8 20             	cmp    ax,0x20
    2dd5:	75 03                	jne    0x2dda
    2dd7:	e9 db 00             	jmp    0x2eb5
    2dda:	83 f8 40             	cmp    ax,0x40
    2ddd:	75 bb                	jne    0x2d9a
    2ddf:	80 fb 07             	cmp    bl,0x7
    2de2:	74 0b                	je     0x2def
    2de4:	0a df                	or     bl,bh
    2de6:	80 fb 07             	cmp    bl,0x7
    2de9:	75 af                	jne    0x2d9a
    2deb:	ff 06 86 07          	inc    WORD PTR ds:0x786
    2def:	26 8b 45 08          	mov    ax,WORD PTR es:[di+0x8]
    2df3:	a3 3e 02             	mov    ds:0x23e,ax
    2df6:	74 06                	je     0x2dfe
    2df8:	26 3b 45 0a          	cmp    ax,WORD PTR es:[di+0xa]
    2dfc:	75 9c                	jne    0x2d9a
    2dfe:	26 8a 5d 1b          	mov    bl,BYTE PTR es:[di+0x1b]
    2e02:	80 fb 04             	cmp    bl,0x4
    2e05:	77 93                	ja     0x2d9a
    2e07:	80 eb 03             	sub    bl,0x3
    2e0a:	72 8e                	jb     0x2d9a
    2e0c:	b7 00                	mov    bh,0x0
    2e0e:	d1 e3                	shl    bx,1
    2e10:	56                   	push   si
    2e11:	be 40 07             	mov    si,0x740
    2e14:	b9 84 08             	mov    cx,0x884
    2e17:	8e c1                	mov    es,cx
    2e19:	87 f7                	xchg   di,si
    2e1b:	b9 0f 00             	mov    cx,0xf
    2e1e:	f3 36 a5             	rep movs WORD PTR es:[di],WORD PTR ss:[si]
    2e21:	5e                   	pop    si
    2e22:	2e 8b 9f fc 19       	mov    bx,WORD PTR cs:[bx+0x19fc]
    2e27:	b9 65 00             	mov    cx,0x65
    2e2a:	ff 36 3e 02          	push   WORD PTR ds:0x23e
    2e2e:	e8 35 f3             	call   0x2166
    2e31:	8f 06 3e 02          	pop    WORD PTR ds:0x23e
    2e35:	8b 46 fe             	mov    ax,WORD PTR [bp-0x2]
    2e38:	a3 36 02             	mov    ds:0x236,ax
    2e3b:	bb 64 00             	mov    bx,0x64
    2e3e:	93                   	xchg   bx,ax
    2e3f:	f6 e7                	mul    bh
    2e41:	02 c3                	add    al,bl
    2e43:	a2 34 02             	mov    ds:0x234,al
    2e46:	a1 4c 07             	mov    ax,ds:0x74c
    2e49:	a3 12 07             	mov    ds:0x712,ax
    2e4c:	a1 4e 07             	mov    ax,ds:0x74e
    2e4f:	a3 14 07             	mov    ds:0x714,ax
    2e52:	a1 52 07             	mov    ax,ds:0x752
    2e55:	a3 3a 02             	mov    ds:0x23a,ax
    2e58:	8a 3e 56 07          	mov    bh,BYTE PTR ds:0x756
    2e5c:	0a ff                	or     bh,bh
    2e5e:	75 02                	jne    0x2e62
    2e60:	b7 08                	mov    bh,0x8
    2e62:	f6 f7                	div    bh
    2e64:	a2 38 02             	mov    ds:0x238,al
    2e67:	a1 54 07             	mov    ax,ds:0x754
    2e6a:	a3 3c 02             	mov    ds:0x23c,ax
    2e6d:	a0 58 07             	mov    al,ds:0x758
    2e70:	a2 5d 02             	mov    ds:0x25d,al
    2e73:	a1 50 07             	mov    ax,ds:0x750
    2e76:	a3 5e 02             	mov    ds:0x25e,ax
    2e79:	33 c0                	xor    ax,ax
    2e7b:	99                   	cwd
    2e7c:	42                   	inc    dx
    2e7d:	f7 36 5e 02          	div    WORD PTR ds:0x25e
    2e81:	83 ea 01             	sub    dx,0x1
    2e84:	1b d2                	sbb    dx,dx
    2e86:	88 16 82 07          	mov    BYTE PTR ds:0x782,dl
    2e8a:	b8 40 00             	mov    ax,0x40
    2e8d:	f6 36 44 07          	div    BYTE PTR ds:0x744
    2e91:	98                   	cbw
    2e92:	a3 84 07             	mov    ds:0x784,ax
    2e95:	33 c9                	xor    cx,cx
    2e97:	d0 e8                	shr    al,1
    2e99:	74 0d                	je     0x2ea8
    2e9b:	21 06 88 07          	and    WORD PTR ds:0x788,ax
    2e9f:	21 06 8a 07          	and    WORD PTR ds:0x78a,ax
    2ea3:	41                   	inc    cx
    2ea4:	d0 e8                	shr    al,1
    2ea6:	75 fb                	jne    0x2ea3
    2ea8:	88 0e 83 07          	mov    BYTE PTR ds:0x783,cl
    2eac:	f8                   	clc
    2ead:	eb 01                	jmp    0x2eb0
    2eaf:	f9                   	stc
    2eb0:	5f                   	pop    di
    2eb1:	8b e5                	mov    sp,bp
    2eb3:	5d                   	pop    bp
    2eb4:	c3                   	ret
    2eb5:	81 fb 07 07          	cmp    bx,0x707
    2eb9:	75 f4                	jne    0x2eaf
    2ebb:	ff 06 86 07          	inc    WORD PTR ds:0x786
    2ebf:	26 8b 45 08          	mov    ax,WORD PTR es:[di+0x8]
    2ec3:	a3 3e 02             	mov    ds:0x23e,ax
    2ec6:	26 2b 45 0a          	sub    ax,WORD PTR es:[di+0xa]
    2eca:	83 1e 8a 07 00       	sbb    WORD PTR ds:0x78a,0x0
    2ecf:	72 0a                	jb     0x2edb
    2ed1:	ff 0e 88 07          	dec    WORD PTR ds:0x788
    2ed5:	29 06 3e 02          	sub    WORD PTR ds:0x23e,ax
    2ed9:	f7 d8                	neg    ax
    2edb:	3d 00 f8             	cmp    ax,0xf800
    2ede:	75 03                	jne    0x2ee3
    2ee0:	e9 1b ff             	jmp    0x2dfe
    2ee3:	eb ca                	jmp    0x2eaf
    2ee5:	83 f8 13             	cmp    ax,0x13
    2ee8:	75 03                	jne    0x2eed
    2eea:	a1 8c 07             	mov    ax,ds:0x78c
    2eed:	c3                   	ret
    2eee:	8b 1e 36 02          	mov    bx,WORD PTR ds:0x236
    2ef2:	b8 02 4f             	mov    ax,0x4f02
    2ef5:	e8 9e f1             	call   0x2096
    2ef8:	83 e8 4f             	sub    ax,0x4f
    2efb:	0a c4                	or     al,ah
    2efd:	a2 fa 06             	mov    ds:0x6fa,al
    2f00:	8a 16 39 02          	mov    dl,BYTE PTR ds:0x239
    2f04:	91                   	xchg   cx,ax
    2f05:	05 22 11             	add    ax,0x1122
    2f08:	33 db                	xor    bx,bx
    2f0a:	89 1e 2e 07          	mov    WORD PTR ds:0x72e,bx
    2f0e:	89 1e 80 07          	mov    WORD PTR ds:0x780,bx
    2f12:	e8 81 f1             	call   0x2096
    2f15:	c7 06 18 02 ff ff    	mov    WORD PTR ds:0x218,0xffff
    2f1b:	c3                   	ret
    2f1c:	8b c1                	mov    ax,cx
    2f1e:	80 e1 07             	and    cl,0x7
    2f21:	b5 80                	mov    ch,0x80
    2f23:	d2 ed                	shr    ch,cl
    2f25:	88 2e 08 07          	mov    BYTE PTR ds:0x708,ch
    2f29:	d1 e8                	shr    ax,1
    2f2b:	d1 e8                	shr    ax,1
    2f2d:	d1 e8                	shr    ax,1
    2f2f:	91                   	xchg   cx,ax
    2f30:	eb 36                	jmp    0x2f68
    2f32:	52                   	push   dx
    2f33:	33 d2                	xor    dx,dx
    2f35:	bb 00 01             	mov    bx,0x100
    2f38:	ff 1e 12 07          	call   DWORD PTR ds:0x712
    2f3c:	89 16 80 07          	mov    WORD PTR ds:0x780,dx
    2f40:	89 16 18 02          	mov    WORD PTR ds:0x218,dx
    2f44:	8b 1e 86 07          	mov    bx,WORD PTR ds:0x786
    2f48:	0b db                	or     bx,bx
    2f4a:	74 14                	je     0x2f60
    2f4c:	b7 01                	mov    bh,0x1
    2f4e:	ff 1e 12 07          	call   DWORD PTR ds:0x712
    2f52:	89 16 3e 07          	mov    WORD PTR ds:0x73e,dx
    2f56:	a1 80 07             	mov    ax,ds:0x780
    2f59:	2b 06 88 07          	sub    ax,WORD PTR ds:0x788
    2f5d:	e8 5d 00             	call   0x2fbd
    2f60:	5a                   	pop    dx
    2f61:	eb 0c                	jmp    0x2f6f
    2f63:	c6 06 08 07 ff       	mov    BYTE PTR ds:0x708,0xff
    2f68:	83 3e 18 02 ff       	cmp    WORD PTR ds:0x218,0xffff
    2f6d:	74 c3                	je     0x2f32
    2f6f:	a1 5e 02             	mov    ax,ds:0x25e
    2f72:	f7 e2                	mul    dx
    2f74:	03 c1                	add    ax,cx
    2f76:	83 d2 00             	adc    dx,0x0
    2f79:	a3 0a 07             	mov    ds:0x70a,ax
    2f7c:	8a 0e 83 07          	mov    cl,BYTE PTR ds:0x783
    2f80:	d3 e2                	shl    dx,cl
    2f82:	89 16 0e 07          	mov    WORD PTR ds:0x70e,dx
    2f86:	a1 0e 07             	mov    ax,ds:0x70e
    2f89:	3b 06 80 07          	cmp    ax,WORD PTR ds:0x780
    2f8d:	75 2e                	jne    0x2fbd
    2f8f:	c3                   	ret
    2f90:	50                   	push   ax
    2f91:	b8 ff ff             	mov    ax,0xffff
    2f94:	87 06 18 02          	xchg   WORD PTR ds:0x218,ax
    2f98:	2b 06 88 07          	sub    ax,WORD PTR ds:0x788
    2f9c:	c7 06 0e 07 00 00    	mov    WORD PTR ds:0x70e,0x0
    2fa2:	e8 18 00             	call   0x2fbd
    2fa5:	8b 1e 86 07          	mov    bx,WORD PTR ds:0x786
    2fa9:	c7 06 80 07 00 00    	mov    WORD PTR ds:0x780,0x0
    2faf:	0b db                	or     bx,bx
    2fb1:	74 08                	je     0x2fbb
    2fb3:	8b 16 3e 07          	mov    dx,WORD PTR ds:0x73e
    2fb7:	ff 1e 12 07          	call   DWORD PTR ds:0x712
    2fbb:	58                   	pop    ax
    2fbc:	c3                   	ret
    2fbd:	53                   	push   bx
    2fbe:	52                   	push   dx
    2fbf:	a3 80 07             	mov    ds:0x780,ax
    2fc2:	8b 1e 86 07          	mov    bx,WORD PTR ds:0x786
    2fc6:	8b 16 8a 07          	mov    dx,WORD PTR ds:0x78a
    2fca:	03 16 80 07          	add    dx,WORD PTR ds:0x780
    2fce:	53                   	push   bx
    2fcf:	ff 1e 12 07          	call   DWORD PTR ds:0x712
    2fd3:	5b                   	pop    bx
    2fd4:	8b 16 88 07          	mov    dx,WORD PTR ds:0x788
    2fd8:	4b                   	dec    bx
    2fd9:	74 ef                	je     0x2fca
    2fdb:	5a                   	pop    dx
    2fdc:	5b                   	pop    bx
    2fdd:	c3                   	ret
    2fde:	d0 06 08 07          	rol    BYTE PTR ds:0x708,1
    2fe2:	72 01                	jb     0x2fe5
    2fe4:	c3                   	ret
    2fe5:	83 2e 0a 07 01       	sub    WORD PTR ds:0x70a,0x1
    2fea:	72 01                	jb     0x2fed
    2fec:	c3                   	ret
    2fed:	50                   	push   ax
    2fee:	a1 84 07             	mov    ax,ds:0x784
    2ff1:	29 06 0e 07          	sub    WORD PTR ds:0x70e,ax
    2ff5:	73 0a                	jae    0x3001
    2ff7:	58                   	pop    ax
    2ff8:	c3                   	ret
    2ff9:	50                   	push   ax
    2ffa:	a1 84 07             	mov    ax,ds:0x784
    2ffd:	01 06 0e 07          	add    WORD PTR ds:0x70e,ax
    3001:	a1 0e 07             	mov    ax,ds:0x70e
    3004:	e8 b6 ff             	call   0x2fbd
    3007:	f8                   	clc
    3008:	58                   	pop    ax
    3009:	c3                   	ret
    300a:	a1 0e 07             	mov    ax,ds:0x70e
    300d:	8a 0e 83 07          	mov    cl,BYTE PTR ds:0x783
    3011:	d3 e8                	shr    ax,cl
    3013:	3b 06 26 07          	cmp    ax,WORD PTR ds:0x726
    3017:	77 0c                	ja     0x3025
    3019:	72 09                	jb     0x3024
    301b:	a1 0a 07             	mov    ax,ds:0x70a
    301e:	3b 06 24 07          	cmp    ax,WORD PTR ds:0x724
    3022:	73 01                	jae    0x3025
    3024:	c3                   	ret
    3025:	a1 5e 02             	mov    ax,ds:0x25e
    3028:	29 06 0a 07          	sub    WORD PTR ds:0x70a,ax
    302c:	72 bf                	jb     0x2fed
    302e:	c3                   	ret
    302f:	a1 0e 07             	mov    ax,ds:0x70e
    3032:	8a 0e 83 07          	mov    cl,BYTE PTR ds:0x783
    3036:	d3 e8                	shr    ax,cl
    3038:	3b 06 2a 07          	cmp    ax,WORD PTR ds:0x72a
    303c:	72 0d                	jb     0x304b
    303e:	77 09                	ja     0x3049
    3040:	a1 0a 07             	mov    ax,ds:0x70a
    3043:	3b 06 28 07          	cmp    ax,WORD PTR ds:0x728
    3047:	72 02                	jb     0x304b
    3049:	f9                   	stc
    304a:	c3                   	ret
    304b:	a1 5e 02             	mov    ax,ds:0x25e
    304e:	01 06 0a 07          	add    WORD PTR ds:0x70a,ax
    3052:	72 a5                	jb     0x2ff9
    3054:	c3                   	ret
    3055:	1e                   	push   ds
    3056:	a1 0e 07             	mov    ax,ds:0x70e
    3059:	3b 06 80 07          	cmp    ax,WORD PTR ds:0x780
    305d:	74 03                	je     0x3062
    305f:	e8 5b ff             	call   0x2fbd
    3062:	c5 1e 0a 07          	lds    bx,DWORD PTR ds:0x70a
    3066:	8a 07                	mov    al,BYTE PTR [bx]
    3068:	1f                   	pop    ds
    3069:	c3                   	ret
    306a:	a1 0e 07             	mov    ax,ds:0x70e
    306d:	3b 06 80 07          	cmp    ax,WORD PTR ds:0x780
    3071:	74 03                	je     0x3076
    3073:	e8 47 ff             	call   0x2fbd
    3076:	e9 e1 17             	jmp    0x485a
    3079:	c3                   	ret
    307a:	1e                   	push   ds
    307b:	a1 0e 07             	mov    ax,ds:0x70e
    307e:	3b 06 80 07          	cmp    ax,WORD PTR ds:0x780
    3082:	74 03                	je     0x3087
    3084:	e8 36 ff             	call   0x2fbd
    3087:	a0 09 07             	mov    al,ds:0x709
    308a:	c5 1e 0a 07          	lds    bx,DWORD PTR ds:0x70a
    308e:	88 07                	mov    BYTE PTR [bx],al
    3090:	1f                   	pop    ds
    3091:	c3                   	ret
    3092:	a1 0e 07             	mov    ax,ds:0x70e
    3095:	3b 06 80 07          	cmp    ax,WORD PTR ds:0x780
    3099:	74 03                	je     0x309e
    309b:	e8 1f ff             	call   0x2fbd
    309e:	e9 09 18             	jmp    0x48aa
    30a1:	c3                   	ret
    30a2:	a1 0e 07             	mov    ax,ds:0x70e
    30a5:	3b 06 80 07          	cmp    ax,WORD PTR ds:0x780
    30a9:	74 03                	je     0x30ae
    30ab:	e8 0f ff             	call   0x2fbd
    30ae:	c6 06 cf 07 01       	mov    BYTE PTR ds:0x7cf,0x1
    30b3:	a0 09 07             	mov    al,ds:0x709
    30b6:	8b 1e 0a 07          	mov    bx,WORD PTR ds:0x70a
    30ba:	26 88 07             	mov    BYTE PTR es:[bx],al
    30bd:	c3                   	ret
    30be:	a1 0e 07             	mov    ax,ds:0x70e
    30c1:	3b 06 80 07          	cmp    ax,WORD PTR ds:0x780
    30c5:	74 03                	je     0x30ca
    30c7:	e8 f3 fe             	call   0x2fbd
    30ca:	e9 09 18             	jmp    0x48d6
    30cd:	50                   	push   ax
    30ce:	a1 84 07             	mov    ax,ds:0x784
    30d1:	f7 d8                	neg    ax
    30d3:	eb 04                	jmp    0x30d9
    30d5:	50                   	push   ax
    30d6:	a1 84 07             	mov    ax,ds:0x784
    30d9:	03 06 80 07          	add    ax,WORD PTR ds:0x780
    30dd:	e8 dd fe             	call   0x2fbd
    30e0:	58                   	pop    ax
    30e1:	c3                   	ret
    30e2:	b8 76 1e             	mov    ax,0x1e76
    30e5:	36 80 3e 82 07 00    	cmp    BYTE PTR ss:0x782,0x0
    30eb:	74 03                	je     0x30f0
    30ed:	b8 af 17             	mov    ax,0x17af
    30f0:	36 a3 8b 02          	mov    ss:0x28b,ax
    30f4:	ff e0                	jmp    ax
    30f6:	8b cd                	mov    cx,bp
    30f8:	d1 e9                	shr    cx,1
    30fa:	d1 e9                	shr    cx,1
    30fc:	d1 e9                	shr    cx,1
    30fe:	bb a6 0f             	mov    bx,0xfa6
    3101:	8b c6                	mov    ax,si
    3103:	8b d7                	mov    dx,di
    3105:	3b c2                	cmp    ax,dx
    3107:	77 20                	ja     0x3129
    3109:	e8 06 00             	call   0x3112
    310c:	e8 23 00             	call   0x3132
    310f:	f3 a4                	rep movs BYTE PTR es:[di],BYTE PTR ds:[si]
    3111:	c3                   	ret
    3112:	f7 da                	neg    dx
    3114:	74 04                	je     0x311a
    3116:	3b ca                	cmp    cx,dx
    3118:	77 01                	ja     0x311b
    311a:	c3                   	ret
    311b:	2b ca                	sub    cx,dx
    311d:	03 c2                	add    ax,dx
    311f:	87 ca                	xchg   dx,cx
    3121:	50                   	push   ax
    3122:	f3 a4                	rep movs BYTE PTR es:[di],BYTE PTR ds:[si]
    3124:	58                   	pop    ax
    3125:	8b ca                	mov    cx,dx
    3127:	ff e3                	jmp    bx
    3129:	e8 06 00             	call   0x3132
    312c:	e8 e3 ff             	call   0x3112
    312f:	f3 a4                	rep movs BYTE PTR es:[di],BYTE PTR ds:[si]
    3131:	c3                   	ret
    3132:	f7 d8                	neg    ax
    3134:	74 04                	je     0x313a
    3136:	3b c8                	cmp    cx,ax
    3138:	77 01                	ja     0x313b
    313a:	c3                   	ret
    313b:	2b c8                	sub    cx,ax
    313d:	03 d0                	add    dx,ax
    313f:	91                   	xchg   cx,ax
    3140:	50                   	push   ax
    3141:	f3 a4                	rep movs BYTE PTR es:[di],BYTE PTR ds:[si]
    3143:	59                   	pop    cx
    3144:	eb 8f                	jmp    0x30d5
    3146:	36 8b 1e 99 02       	mov    bx,WORD PTR ss:0x299
    314b:	8b d6                	mov    dx,si
    314d:	8b c7                	mov    ax,di
    314f:	8b cd                	mov    cx,bp
    3151:	d1 e9                	shr    cx,1
    3153:	d1 e9                	shr    cx,1
    3155:	d1 e9                	shr    cx,1
    3157:	81 fb 9c 0f          	cmp    bx,0xf9c
    315b:	74 a8                	je     0x3105
    315d:	3d 74 07             	cmp    ax,0x774
    3160:	ac                   	lods   al,BYTE PTR ds:[si]
    3161:	0b f6                	or     si,si
    3163:	74 1f                	je     0x3184
    3165:	ff e3                	jmp    bx
    3167:	e8 6b ff             	call   0x30d5
    316a:	eb f4                	jmp    0x3160
    316c:	26 20 05             	and    BYTE PTR es:[di],al
    316f:	eb 0d                	jmp    0x317e
    3171:	26 08 05             	or     BYTE PTR es:[di],al
    3174:	eb 08                	jmp    0x317e
    3176:	f6 d0                	not    al
    3178:	aa                   	stos   BYTE PTR es:[di],al
    3179:	eb 04                	jmp    0x317f
    317b:	26 30 05             	xor    BYTE PTR es:[di],al
    317e:	47                   	inc    di
    317f:	0b ff                	or     di,di
    3181:	e2 db                	loop   0x315e
    3183:	c3                   	ret
    3184:	e8 95 f0             	call   0x221c
    3187:	ff e3                	jmp    bx
    3189:	f1                   	int1
    318a:	1e                   	push   ds
    318b:	ec                   	in     al,dx
    318c:	1e                   	push   ds
    318d:	f6 1e 9c 0f          	neg    BYTE PTR ds:0xf9c
    3191:	fb                   	sti
    3192:	1e                   	push   ds
    3193:	c7 06 8d 02 c6 1e    	mov    WORD PTR ds:0x28d,0x1ec6
    3199:	bb 32 1f             	mov    bx,0x1f32
    319c:	80 3e 82 07 00       	cmp    BYTE PTR ds:0x782,0x0
    31a1:	74 09                	je     0x31ac
    31a3:	bb 98 17             	mov    bx,0x1798
    31a6:	c7 06 8d 02 d3 17    	mov    WORD PTR ds:0x28d,0x17d3
    31ac:	89 1e 89 02          	mov    WORD PTR ds:0x289,bx
    31b0:	ff e3                	jmp    bx
    31b2:	32 e4                	xor    ah,ah
    31b4:	d1 e0                	shl    ax,1
    31b6:	8b d8                	mov    bx,ax
    31b8:	2e 8b 87 09 1f       	mov    ax,WORD PTR cs:[bx+0x1f09]
    31bd:	a3 99 02             	mov    ds:0x299,ax
    31c0:	e9 63 f8             	jmp    0x2a26
    31c3:	b8 55 1f             	mov    ax,0x1f55
    31c6:	80 3e 82 07 00       	cmp    BYTE PTR ds:0x782,0x0
    31cb:	74 03                	je     0x31d0
    31cd:	b8 0a 18             	mov    ax,0x180a
    31d0:	a3 8f 02             	mov    ds:0x28f,ax
    31d3:	ff e0                	jmp    ax
    31d5:	57                   	push   di
    31d6:	06                   	push   es
    31d7:	c6 06 cf 07 01       	mov    BYTE PTR ds:0x7cf,0x1
    31dc:	c4 3e 0a 07          	les    di,DWORD PTR ds:0x70a
    31e0:	a0 09 07             	mov    al,ds:0x709
    31e3:	80 3e 17 07 00       	cmp    BYTE PTR ds:0x717,0x0
    31e8:	74 30                	je     0x321a
    31ea:	8b cf                	mov    cx,di
    31ec:	83 e1 07             	and    cx,0x7
    31ef:	b4 01                	mov    ah,0x1
    31f1:	d2 cc                	ror    ah,cl
    31f3:	87 cb                	xchg   bx,cx
    31f5:	8a 1e 87 08          	mov    bl,BYTE PTR ds:0x887
    31f9:	8a 97 bf 07          	mov    dl,BYTE PTR [bx+0x7bf]
    31fd:	d0 cc                	ror    ah,1
    31ff:	84 e2                	test   dl,ah
    3201:	74 09                	je     0x320c
    3203:	aa                   	stos   BYTE PTR es:[di],al
    3204:	0b ff                	or     di,di
    3206:	74 0b                	je     0x3213
    3208:	e2 f3                	loop   0x31fd
    320a:	eb 1c                	jmp    0x3228
    320c:	47                   	inc    di
    320d:	74 04                	je     0x3213
    320f:	e2 ec                	loop   0x31fd
    3211:	eb 15                	jmp    0x3228
    3213:	e8 bf fe             	call   0x30d5
    3216:	e2 e5                	loop   0x31fd
    3218:	eb 0e                	jmp    0x3228
    321a:	8b cf                	mov    cx,di
    321c:	f7 d9                	neg    cx
    321e:	74 04                	je     0x3224
    3220:	3b d9                	cmp    bx,cx
    3222:	77 07                	ja     0x322b
    3224:	8b cb                	mov    cx,bx
    3226:	f3 aa                	rep stos BYTE PTR es:[di],al
    3228:	07                   	pop    es
    3229:	5f                   	pop    di
    322a:	c3                   	ret
    322b:	2b d9                	sub    bx,cx
    322d:	f3 aa                	rep stos BYTE PTR es:[di],al
    322f:	e8 a3 fe             	call   0x30d5
    3232:	eb f0                	jmp    0x3224
    3234:	a1 0a 07             	mov    ax,ds:0x70a
    3237:	8b 16 0e 07          	mov    dx,WORD PTR ds:0x70e
    323b:	8a 0e 83 07          	mov    cl,BYTE PTR ds:0x783
    323f:	d3 ea                	shr    dx,cl
    3241:	8b da                	mov    bx,dx
    3243:	f7 36 5e 02          	div    WORD PTR ds:0x25e
    3247:	a1 0a 07             	mov    ax,ds:0x70a
    324a:	33 c9                	xor    cx,cx
    324c:	2b c2                	sub    ax,dx
    324e:	1b d9                	sbb    bx,cx
    3250:	8b d0                	mov    dx,ax
    3252:	03 06 34 07          	add    ax,WORD PTR ds:0x734
    3256:	13 cb                	adc    cx,bx
    3258:	a3 2c 07             	mov    ds:0x72c,ax
    325b:	91                   	xchg   cx,ax
    325c:	8a 0e 83 07          	mov    cl,BYTE PTR ds:0x783
    3260:	d3 e0                	shl    ax,cl
    3262:	a3 2e 07             	mov    ds:0x72e,ax
    3265:	03 16 36 07          	add    dx,WORD PTR ds:0x736
    3269:	83 d3 00             	adc    bx,0x0
    326c:	89 16 30 07          	mov    WORD PTR ds:0x730,dx
    3270:	d3 e3                	shl    bx,cl
    3272:	89 1e 32 07          	mov    WORD PTR ds:0x732,bx
    3276:	c3                   	ret
    3277:	e8 ba ff             	call   0x3234
    327a:	e9 46 19             	jmp    0x4bc3
    327d:	06                   	push   es
    327e:	55                   	push   bp
    327f:	e8 04 fd             	call   0x2f86
    3282:	8b da                	mov    bx,dx
    3284:	8b 36 32 07          	mov    si,WORD PTR ds:0x732
    3288:	c4 3e 0a 07          	les    di,DWORD PTR ds:0x70a
    328c:	8a 16 16 07          	mov    dl,BYTE PTR ds:0x716
    3290:	8a 36 09 07          	mov    dh,BYTE PTR ds:0x709
    3294:	33 c9                	xor    cx,cx
    3296:	26 8a 05             	mov    al,BYTE PTR es:[di]
    3299:	3a c2                	cmp    al,dl
    329b:	75 27                	jne    0x32c4
    329d:	4b                   	dec    bx
    329e:	74 1b                	je     0x32bb
    32a0:	47                   	inc    di
    32a1:	74 1c                	je     0x32bf
    32a3:	39 36 0e 07          	cmp    WORD PTR ds:0x70e,si
    32a7:	72 ed                	jb     0x3296
    32a9:	77 06                	ja     0x32b1
    32ab:	3b 3e 30 07          	cmp    di,WORD PTR ds:0x730
    32af:	76 e5                	jbe    0x3296
    32b1:	33 db                	xor    bx,bx
    32b3:	83 ef 01             	sub    di,0x1
    32b6:	73 03                	jae    0x32bb
    32b8:	e8 32 fd             	call   0x2fed
    32bb:	8b d3                	mov    dx,bx
    32bd:	eb 6d                	jmp    0x332c
    32bf:	e8 37 fd             	call   0x2ff9
    32c2:	eb df                	jmp    0x32a3
    32c4:	a1 0e 07             	mov    ax,ds:0x70e
    32c7:	a3 10 07             	mov    ds:0x710,ax
    32ca:	89 3e 18 07          	mov    WORD PTR ds:0x718,di
    32ce:	89 3e 0a 07          	mov    WORD PTR ds:0x70a,di
    32d2:	53                   	push   bx
    32d3:	33 db                	xor    bx,bx
    32d5:	b4 ff                	mov    ah,0xff
    32d7:	84 26 17 07          	test   BYTE PTR ds:0x717,ah
    32db:	74 03                	je     0x32e0
    32dd:	e8 bd f8             	call   0x2b9d
    32e0:	39 36 0e 07          	cmp    WORD PTR ds:0x70e,si
    32e4:	72 08                	jb     0x32ee
    32e6:	77 1e                	ja     0x3306
    32e8:	3b 3e 30 07          	cmp    di,WORD PTR ds:0x730
    32ec:	77 18                	ja     0x3306
    32ee:	26 8a 05             	mov    al,BYTE PTR es:[di]
    32f1:	3a c2                	cmp    al,dl
    32f3:	74 19                	je     0x330e
    32f5:	32 c6                	xor    al,dh
    32f7:	d0 c4                	rol    ah,1
    32f9:	73 02                	jae    0x32fd
    32fb:	0a c8                	or     cl,al
    32fd:	43                   	inc    bx
    32fe:	47                   	inc    di
    32ff:	75 df                	jne    0x32e0
    3301:	e8 f5 fc             	call   0x2ff9
    3304:	eb da                	jmp    0x32e0
    3306:	83 ef 01             	sub    di,0x1
    3309:	73 03                	jae    0x330e
    330b:	e8 df fc             	call   0x2fed
    330e:	0b db                	or     bx,bx
    3310:	74 19                	je     0x332b
    3312:	53                   	push   bx
    3313:	51                   	push   cx
    3314:	ff 36 0e 07          	push   WORD PTR ds:0x70e
    3318:	a1 10 07             	mov    ax,ds:0x710
    331b:	a3 0e 07             	mov    ds:0x70e,ax
    331e:	e8 65 fc             	call   0x2f86
    3321:	ff 16 8f 02          	call   WORD PTR ds:0x28f
    3325:	8f 06 0e 07          	pop    WORD PTR ds:0x70e
    3329:	59                   	pop    cx
    332a:	5b                   	pop    bx
    332b:	5a                   	pop    dx
    332c:	89 3e 0a 07          	mov    WORD PTR ds:0x70a,di
    3330:	8b 36 18 07          	mov    si,WORD PTR ds:0x718
    3334:	8b 3e 10 07          	mov    di,WORD PTR ds:0x710
    3338:	5d                   	pop    bp
    3339:	07                   	pop    es
    333a:	c3                   	ret
    333b:	e8 48 fc             	call   0x2f86
    333e:	56                   	push   si
    333f:	33 f6                	xor    si,si
    3341:	f9                   	stc
    3342:	1b ef                	sbb    bp,di
    3344:	55                   	push   bp
    3345:	53                   	push   bx
    3346:	8b ef                	mov    bp,di
    3348:	32 ff                	xor    bh,bh
    334a:	e8 21 19             	call   0x4c6e
    334d:	e8 fa 19             	call   0x4d4a
    3350:	8b d3                	mov    dx,bx
    3352:	33 c9                	xor    cx,cx
    3354:	49                   	dec    cx
    3355:	5b                   	pop    bx
    3356:	8a d9                	mov    bl,cl
    3358:	5d                   	pop    bp
    3359:	5e                   	pop    si
    335a:	8b f9                	mov    di,cx
    335c:	3b e9                	cmp    bp,cx
    335e:	75 05                	jne    0x3365
    3360:	8a df                	mov    bl,bh
    3362:	32 ff                	xor    bh,bh
    3364:	45                   	inc    bp
    3365:	e8 85 fc             	call   0x2fed
    3368:	c3                   	ret
    3369:	e8 1a fc             	call   0x2f86
    336c:	56                   	push   si
    336d:	be ff ff             	mov    si,0xffff
    3370:	03 ef                	add    bp,di
    3372:	55                   	push   bp
    3373:	53                   	push   bx
    3374:	8b ef                	mov    bp,di
    3376:	f7 d5                	not    bp
    3378:	32 ff                	xor    bh,bh
    337a:	e8 f1 18             	call   0x4c6e
    337d:	e8 ca 19             	call   0x4d4a
    3380:	8b d3                	mov    dx,bx
    3382:	33 c9                	xor    cx,cx
    3384:	5b                   	pop    bx
    3385:	b3 ff                	mov    bl,0xff
    3387:	5d                   	pop    bp
    3388:	5e                   	pop    si
    3389:	8b f9                	mov    di,cx
    338b:	83 fd ff             	cmp    bp,0xffff
    338e:	75 05                	jne    0x3395
    3390:	8a df                	mov    bl,bh
    3392:	32 ff                	xor    bh,bh
    3394:	45                   	inc    bp
    3395:	e8 61 fc             	call   0x2ff9
    3398:	c3                   	ret
    3399:	00 04                	add    BYTE PTR [si],al
    339b:	00 40 00             	add    BYTE PTR [bx+si+0x0],al
    339e:	50                   	push   ax
    339f:	19 80 02 90          	sbb    WORD PTR [bx+si-0x6ffe],ax
    33a3:	01 00                	add    WORD PTR [bx+si],ax
    33a5:	b8 01 0f             	mov    ax,0xf01
    33a8:	20 00                	and    BYTE PTR [bx+si],al
    33aa:	08 00                	or     BYTE PTR [bx+si],al
    33ac:	01 00                	add    WORD PTR [bx+si],ax
    33ae:	dc 2f                	fsubr  QWORD PTR [bx]
    33b0:	28 01                	sub    BYTE PTR [bx+di],al
    33b2:	de 2f                	fisubr WORD PTR [bx]
    33b4:	28 01                	sub    BYTE PTR [bx+di],al
    33b6:	a4                   	movs   BYTE PTR es:[di],BYTE PTR ds:[si]
    33b7:	21 ef                	and    di,bp
    33b9:	2f                   	das
    33ba:	e3 0e                	jcxz   0x33ca
    33bc:	e3 0e                	jcxz   0x33cc
    33be:	e3 0e                	jcxz   0x33ce
    33c0:	e3 0e                	jcxz   0x33d0
    33c2:	01 01                	add    WORD PTR [bx+di],ax
    33c4:	50                   	push   ax
    33c5:	00 80 01 08          	add    BYTE PTR [bx+si+0x801],al
    33c9:	00 03                	add    BYTE PTR [bp+di],al
    33cb:	07                   	pop    es
    33cc:	00 d5                	add    ch,dl
    33ce:	00 33                	add    BYTE PTR [bp+di],dh
    33d0:	01 ac 21 f0          	add    WORD PTR [si-0xfdf],bp
    33d4:	3f                   	aas
    33d5:	fd                   	std
    33d6:	3f                   	aas
    33d7:	14 40                	adc    al,0x40
    33d9:	26 40                	es inc ax
    33db:	3d 40 e4             	cmp    ax,0xe440
    33de:	2f                   	das
    33df:	2f                   	das
    33e0:	30 4a 30             	xor    BYTE PTR [bp+si+0x30],cl
    33e3:	5b                   	pop    bx
    33e4:	30 71 30             	xor    BYTE PTR [bx+di+0x30],dh
    33e7:	75 30                	jne    0x3419
    33e9:	10 34                	adc    BYTE PTR [si],dh
    33eb:	a5                   	movs   WORD PTR es:[di],WORD PTR ds:[si]
    33ec:	34 f9                	xor    al,0xf9
    33ee:	34 8a                	xor    al,0x8a
    33f0:	30 bf 30 e5          	xor    BYTE PTR [bx-0x1ad0],bh
    33f4:	30 47 31             	xor    BYTE PTR [bx+0x31],al
    33f7:	4f                   	dec    di
    33f8:	40                   	inc    ax
    33f9:	05 32 62             	add    ax,0x6232
    33fc:	32 f6                	xor    dh,dh
    33fe:	32 f6                	xor    dh,dh
    3400:	06                   	push   es
    3401:	04 07                	add    al,0x7
    3403:	40                   	inc    ax
    3404:	f9                   	stc
    3405:	74 1c                	je     0x3423
    3407:	bb 1a 21             	mov    bx,0x211a
    340a:	b9 65 00             	mov    cx,0x65
    340d:	e8 56 ed             	call   0x2166
    3410:	c7 06 a4 08 00 20    	mov    WORD PTR ds:0x8a4,0x2000
    3416:	c7 06 a6 08 b0 5f    	mov    WORD PTR ds:0x8a6,0x5fb0
    341c:	c7 06 a8 08 b0 7f    	mov    WORD PTR ds:0x8a8,0x7fb0
    3422:	f8                   	clc
    3423:	c3                   	ret
    3424:	b0 40                	mov    al,0x40
    3426:	b4 00                	mov    ah,0x0
    3428:	e8 6b ec             	call   0x2096
    342b:	c3                   	ret
    342c:	b8 03 00             	mov    ax,0x3
    342f:	23 c2                	and    ax,dx
    3431:	33 d0                	xor    dx,ax
    3433:	d1 c8                	ror    ax,1
    3435:	d1 c8                	ror    ax,1
    3437:	d1 e8                	shr    ax,1
    3439:	8b da                	mov    bx,dx
    343b:	d1 e2                	shl    dx,1
    343d:	d1 e2                	shl    dx,1
    343f:	03 d3                	add    dx,bx
    3441:	e9 4b 0e             	jmp    0x428f
    3444:	1e                   	push   ds
    3445:	b8 00 fc             	mov    ax,0xfc00
    3448:	8e d8                	mov    ds,ax
    344a:	81 3e 50 00 4f 4c    	cmp    WORD PTR ds:0x50,0x4c4f
    3450:	75 58                	jne    0x34aa
    3452:	81 3e 52 00 49 56    	cmp    WORD PTR ds:0x52,0x5649
    3458:	75 50                	jne    0x34aa
    345a:	b4 f0                	mov    ah,0xf0
    345c:	8e d8                	mov    ds,ax
    345e:	a1 fd ff             	mov    ax,ds:0xfffd
    3461:	3d 46 ff             	cmp    ax,0xff46
    3464:	74 44                	je     0x34aa
    3466:	3d 00 fe             	cmp    ax,0xfe00
    3469:	74 3f                	je     0x34aa
    346b:	b8 00 c0             	mov    ax,0xc000
    346e:	8e d8                	mov    ds,ax
    3470:	81 3e 00 00 55 aa    	cmp    WORD PTR ds:0x0,0xaa55
    3476:	75 2c                	jne    0x34a4
    3478:	81 3e 3c 00 50 41    	cmp    WORD PTR ds:0x3c,0x4150
    347e:	74 24                	je     0x34a4
    3480:	81 3e 10 00 4f 4c    	cmp    WORD PTR ds:0x10,0x4c4f
    3486:	75 22                	jne    0x34aa
    3488:	a1 22 00             	mov    ax,ds:0x22
    348b:	3d 56 47             	cmp    ax,0x4756
    348e:	74 14                	je     0x34a4
    3490:	3d 45 47             	cmp    ax,0x4745
    3493:	75 15                	jne    0x34aa
    3495:	33 c0                	xor    ax,ax
    3497:	8e d8                	mov    ds,ax
    3499:	a1 88 04             	mov    ax,ds:0x488
    349c:	25 a0 00             	and    ax,0xa0
    349f:	3d a0 00             	cmp    ax,0xa0
    34a2:	74 06                	je     0x34aa
    34a4:	b0 3f                	mov    al,0x3f
    34a6:	fe c0                	inc    al
    34a8:	eb 02                	jmp    0x34ac
    34aa:	32 c0                	xor    al,al
    34ac:	1f                   	pop    ds
    34ad:	c3                   	ret
    34ae:	06                   	push   es
    34af:	1e                   	push   ds
    34b0:	b8 84 08             	mov    ax,0x884
    34b3:	8e d8                	mov    ds,ax
    34b5:	80 3e 34 02 00       	cmp    BYTE PTR ds:0x234,0x0
    34ba:	75 3d                	jne    0x34f9
    34bc:	e8 4f 00             	call   0x350e
    34bf:	8a e3                	mov    ah,bl
    34c1:	f6 06 04 07 02       	test   BYTE PTR ds:0x704,0x2
    34c6:	74 2a                	je     0x34f2
    34c8:	f6 06 03 07 01       	test   BYTE PTR ds:0x703,0x1
    34cd:	74 23                	je     0x34f2
    34cf:	1f                   	pop    ds
    34d0:	52                   	push   dx
    34d1:	ba da 03             	mov    dx,0x3da
    34d4:	fb                   	sti
    34d5:	90                   	nop
    34d6:	fa                   	cli
    34d7:	ec                   	in     al,dx
    34d8:	a8 08                	test   al,0x8
    34da:	75 13                	jne    0x34ef
    34dc:	a8 01                	test   al,0x1
    34de:	75 f4                	jne    0x34d4
    34e0:	ac                   	lods   al,BYTE PTR ds:[si]
    34e1:	93                   	xchg   bx,ax
    34e2:	ec                   	in     al,dx
    34e3:	a8 01                	test   al,0x1
    34e5:	74 fb                	je     0x34e2
    34e7:	93                   	xchg   bx,ax
    34e8:	ab                   	stos   WORD PTR es:[di],ax
    34e9:	e2 e9                	loop   0x34d4
    34eb:	fb                   	sti
    34ec:	5a                   	pop    dx
    34ed:	07                   	pop    es
    34ee:	c3                   	ret
    34ef:	fb                   	sti
    34f0:	5a                   	pop    dx
    34f1:	3c 1f                	cmp    al,0x1f
    34f3:	ac                   	lods   al,BYTE PTR ds:[si]
    34f4:	ab                   	stos   WORD PTR es:[di],ax
    34f5:	e2 fc                	loop   0x34f3
    34f7:	07                   	pop    es
    34f8:	c3                   	ret
    34f9:	1f                   	pop    ds
    34fa:	8b f9                	mov    di,cx
    34fc:	b9 01 00             	mov    cx,0x1
    34ff:	ac                   	lods   al,BYTE PTR ds:[si]
    3500:	b4 09                	mov    ah,0x9
    3502:	cd 10                	int    0x10
    3504:	42                   	inc    dx
    3505:	b4 02                	mov    ah,0x2
    3507:	cd 10                	int    0x10
    3509:	4f                   	dec    di
    350a:	75 f3                	jne    0x34ff
    350c:	07                   	pop    es
    350d:	c3                   	ret
    350e:	33 c0                	xor    ax,ax
    3510:	8e c0                	mov    es,ax
    3512:	8a c7                	mov    al,bh
    3514:	97                   	xchg   di,ax
    3515:	d1 e7                	shl    di,1
    3517:	8b c2                	mov    ax,dx
    3519:	02 c1                	add    al,cl
    351b:	26 89 85 50 04       	mov    WORD PTR es:[di+0x450],ax
    3520:	a0 38 02             	mov    al,ds:0x238
    3523:	f6 e4                	mul    ah
    3525:	02 c2                	add    al,dl
    3527:	80 d4 00             	adc    ah,0x0
    352a:	d1 e0                	shl    ax,1
    352c:	03 85 90 08          	add    ax,WORD PTR [di+0x890]
    3530:	97                   	xchg   di,ax
    3531:	8e 06 3e 02          	mov    es,WORD PTR ds:0x23e
    3535:	02 d1                	add    dl,cl
    3537:	c3                   	ret
    3538:	ff 16 77 02          	call   WORD PTR ds:0x277
    353c:	a1 9c 07             	mov    ax,ds:0x79c
    353f:	a3 6a 08             	mov    ds:0x86a,ax
    3542:	a1 a0 07             	mov    ax,ds:0x7a0
    3545:	a3 6c 08             	mov    ds:0x86c,ax
    3548:	8b 0e 9a 07          	mov    cx,WORD PTR ds:0x79a
    354c:	8b 16 9e 07          	mov    dx,WORD PTR ds:0x79e
    3550:	e8 03 00             	call   0x3556
    3553:	e9 8b 01             	jmp    0x36e1
    3556:	e8 53 00             	call   0x35ac
    3559:	72 4a                	jb     0x35a5
    355b:	e8 c0 00             	call   0x361e
    355e:	87 0e 6a 08          	xchg   WORD PTR ds:0x86a,cx
    3562:	87 16 6c 08          	xchg   WORD PTR ds:0x86c,dx
    3566:	e8 b5 00             	call   0x361e
    3569:	e8 f5 00             	call   0x3661
    356c:	73 04                	jae    0x3572
    356e:	87 16 6c 08          	xchg   WORD PTR ds:0x86c,dx
    3572:	43                   	inc    bx
    3573:	55                   	push   bp
    3574:	53                   	push   bx
    3575:	e8 de 00             	call   0x3656
    3578:	73 04                	jae    0x357e
    357a:	87 0e 6a 08          	xchg   WORD PTR ds:0x86a,cx
    357e:	8a c2                	mov    al,dl
    3580:	24 07                	and    al,0x7
    3582:	a2 87 08             	mov    ds:0x887,al
    3585:	43                   	inc    bx
    3586:	53                   	push   bx
    3587:	ff 16 6b 02          	call   WORD PTR ds:0x26b
    358b:	5b                   	pop    bx
    358c:	59                   	pop    cx
    358d:	51                   	push   cx
    358e:	53                   	push   bx
    358f:	ff 16 8f 02          	call   WORD PTR ds:0x28f
    3593:	ff 16 75 02          	call   WORD PTR ds:0x275
    3597:	5b                   	pop    bx
    3598:	59                   	pop    cx
    3599:	fe 06 87 08          	inc    BYTE PTR ds:0x887
    359d:	80 26 87 08 07       	and    BYTE PTR ds:0x887,0x7
    35a2:	e2 e9                	loop   0x358d
    35a4:	5d                   	pop    bp
    35a5:	c7 06 76 08 ff ff    	mov    WORD PTR ds:0x876,0xffff
    35ab:	c3                   	ret
    35ac:	52                   	push   dx
    35ad:	a1 6a 08             	mov    ax,ds:0x86a
    35b0:	8b d1                	mov    dx,cx
    35b2:	3b c2                	cmp    ax,dx
    35b4:	7d 01                	jge    0x35b7
    35b6:	92                   	xchg   dx,ax
    35b7:	a3 8e 07             	mov    ds:0x78e,ax
    35ba:	89 16 90 07          	mov    WORD PTR ds:0x790,dx
    35be:	5a                   	pop    dx
    35bf:	52                   	push   dx
    35c0:	a1 6c 08             	mov    ax,ds:0x86c
    35c3:	3b c2                	cmp    ax,dx
    35c5:	7d 01                	jge    0x35c8
    35c7:	92                   	xchg   dx,ax
    35c8:	a3 92 07             	mov    ds:0x792,ax
    35cb:	89 16 94 07          	mov    WORD PTR ds:0x794,dx
    35cf:	e8 02 00             	call   0x35d4
    35d2:	5a                   	pop    dx
    35d3:	c3                   	ret
    35d4:	a1 8e 07             	mov    ax,ds:0x78e
    35d7:	3b 06 9a 07          	cmp    ax,WORD PTR ds:0x79a
    35db:	7c 1d                	jl     0x35fa
    35dd:	a1 9c 07             	mov    ax,ds:0x79c
    35e0:	3b 06 90 07          	cmp    ax,WORD PTR ds:0x790
    35e4:	7c 14                	jl     0x35fa
    35e6:	a1 92 07             	mov    ax,ds:0x792
    35e9:	3b 06 9e 07          	cmp    ax,WORD PTR ds:0x79e
    35ed:	7c 0b                	jl     0x35fa
    35ef:	a1 a0 07             	mov    ax,ds:0x7a0
    35f2:	3b 06 94 07          	cmp    ax,WORD PTR ds:0x794
    35f6:	7c 02                	jl     0x35fa
    35f8:	f8                   	clc
    35f9:	c3                   	ret
    35fa:	f9                   	stc
    35fb:	c3                   	ret
    35fc:	32 c0                	xor    al,al
    35fe:	39 0e 9a 07          	cmp    WORD PTR ds:0x79a,cx
    3602:	7e 01                	jle    0x3605
    3604:	40                   	inc    ax
    3605:	39 0e 9c 07          	cmp    WORD PTR ds:0x79c,cx
    3609:	7d 02                	jge    0x360d
    360b:	0c 02                	or     al,0x2
    360d:	39 16 9e 07          	cmp    WORD PTR ds:0x79e,dx
    3611:	7e 02                	jle    0x3615
    3613:	0c 04                	or     al,0x4
    3615:	39 16 a0 07          	cmp    WORD PTR ds:0x7a0,dx
    3619:	7d 02                	jge    0x361d
    361b:	0c 08                	or     al,0x8
    361d:	c3                   	ret
    361e:	e8 db ff             	call   0x35fc
    3621:	0a c0                	or     al,al
    3623:	74 2c                	je     0x3651
    3625:	c6 06 f4 06 02       	mov    BYTE PTR ds:0x6f4,0x2
    362a:	8b 1e 9a 07          	mov    bx,WORD PTR ds:0x79a
    362e:	a8 01                	test   al,0x1
    3630:	75 08                	jne    0x363a
    3632:	8b 1e 9c 07          	mov    bx,WORD PTR ds:0x79c
    3636:	a8 02                	test   al,0x2
    3638:	74 02                	je     0x363c
    363a:	8b cb                	mov    cx,bx
    363c:	9f                   	lahf
    363d:	8b 1e 9e 07          	mov    bx,WORD PTR ds:0x79e
    3641:	a8 04                	test   al,0x4
    3643:	75 08                	jne    0x364d
    3645:	8b 1e a0 07          	mov    bx,WORD PTR ds:0x7a0
    3649:	a8 08                	test   al,0x8
    364b:	74 03                	je     0x3650
    364d:	9f                   	lahf
    364e:	8b d3                	mov    dx,bx
    3650:	9e                   	sahf
    3651:	f9                   	stc
    3652:	74 01                	je     0x3655
    3654:	f5                   	cmc
    3655:	c3                   	ret
    3656:	8b 1e 6a 08          	mov    bx,WORD PTR ds:0x86a
    365a:	2b d9                	sub    bx,cx
    365c:	73 02                	jae    0x3660
    365e:	f7 db                	neg    bx
    3660:	c3                   	ret
    3661:	8b 1e 6c 08          	mov    bx,WORD PTR ds:0x86c
    3665:	2b da                	sub    bx,dx
    3667:	eb f3                	jmp    0x365c
    3669:	00 50 51             	add    BYTE PTR [bx+si+0x51],dl
    366c:	8b 0e 9a 07          	mov    cx,WORD PTR ds:0x79a
    3670:	a1 9c 07             	mov    ax,ds:0x79c
    3673:	2b c1                	sub    ax,cx
    3675:	a3 a6 07             	mov    ds:0x7a6,ax
    3678:	40                   	inc    ax
    3679:	d1 e8                	shr    ax,1
    367b:	03 c8                	add    cx,ax
    367d:	89 0e 62 08          	mov    WORD PTR ds:0x862,cx
    3681:	8b 0e 9e 07          	mov    cx,WORD PTR ds:0x79e
    3685:	a1 a0 07             	mov    ax,ds:0x7a0
    3688:	2b c1                	sub    ax,cx
    368a:	a3 a8 07             	mov    ds:0x7a8,ax
    368d:	40                   	inc    ax
    368e:	d1 e8                	shr    ax,1
    3690:	03 c8                	add    cx,ax
    3692:	89 0e 64 08          	mov    WORD PTR ds:0x864,cx
    3696:	59                   	pop    cx
    3697:	58                   	pop    ax
    3698:	c3                   	ret
    3699:	53                   	push   bx
    369a:	50                   	push   ax
    369b:	51                   	push   cx
    369c:	52                   	push   dx
    369d:	56                   	push   si
    369e:	57                   	push   di
    369f:	c7 06 76 08 ff ff    	mov    WORD PTR ds:0x876,0xffff
    36a5:	e8 0d 00             	call   0x36b5
    36a8:	c7 06 8c 08 00 00    	mov    WORD PTR ds:0x88c,0x0
    36ae:	5f                   	pop    di
    36af:	5e                   	pop    si
    36b0:	5a                   	pop    dx
    36b1:	59                   	pop    cx
    36b2:	58                   	pop    ax
    36b3:	5b                   	pop    bx
    36b4:	c3                   	ret
    36b5:	c6 06 8e 08 00       	mov    BYTE PTR ds:0x88e,0x0
    36ba:	e8 ed e9             	call   0x20aa
    36bd:	75 01                	jne    0x36c0
    36bf:	c3                   	ret
    36c0:	e8 dc e9             	call   0x209f
    36c3:	89 0e 96 07          	mov    WORD PTR ds:0x796,cx
    36c7:	89 16 98 07          	mov    WORD PTR ds:0x798,dx
    36cb:	33 c0                	xor    ax,ax
    36cd:	a3 9a 07             	mov    ds:0x79a,ax
    36d0:	a3 9e 07             	mov    ds:0x79e,ax
    36d3:	a3 a2 07             	mov    ds:0x7a2,ax
    36d6:	a3 a4 07             	mov    ds:0x7a4,ax
    36d9:	89 0e 9c 07          	mov    WORD PTR ds:0x79c,cx
    36dd:	89 16 a0 07          	mov    WORD PTR ds:0x7a0,dx
    36e1:	a1 9a 07             	mov    ax,ds:0x79a
    36e4:	8b 1e 9c 07          	mov    bx,WORD PTR ds:0x79c
    36e8:	8b 0e 9e 07          	mov    cx,WORD PTR ds:0x79e
    36ec:	8b 16 a0 07          	mov    dx,WORD PTR ds:0x7a0
    36f0:	55                   	push   bp
    36f1:	e8 ba ea             	call   0x21ae
    36f4:	e8 73 ff             	call   0x366a
    36f7:	8b 0e 62 08          	mov    cx,WORD PTR ds:0x862
    36fb:	8b 16 64 08          	mov    dx,WORD PTR ds:0x864
    36ff:	ff 16 6b 02          	call   WORD PTR ds:0x26b
    3703:	5d                   	pop    bp
    3704:	9a 11 00 40 05       	call   0x540:0x11
    3709:	c3                   	ret
    370a:	9c                   	pushf
    370b:	50                   	push   ax
    370c:	53                   	push   bx
    370d:	33 c0                	xor    ax,ax
    370f:	c7 06 8c 08 00 00    	mov    WORD PTR ds:0x88c,0x0
    3715:	e8 81 ff             	call   0x3699
    3718:	f9                   	stc
    3719:	5b                   	pop    bx
    371a:	58                   	pop    ax
    371b:	9d                   	popf
    371c:	c3                   	ret
    371d:	00 00                	add    BYTE PTR [bx+si],al
    371f:	00 00                	add    BYTE PTR [bx+si],al
    3721:	00 28                	add    BYTE PTR [bx+si],ch
    3723:	19 40 01             	sbb    WORD PTR [bx+si+0x1],ax
    3726:	c8 00 00 b8          	enter  0x0,0xb8
    372a:	0f 3f                	(bad)
    372c:	02 80 00 07          	add    al,BYTE PTR [bx+si+0x700]
    3730:	07                   	pop    es
    3731:	00 b6 3e 28          	add    BYTE PTR [bp+0x283e],dh
    3735:	01 57 11             	add    WORD PTR [bx+0x11],dx
    3738:	28 01                	sub    BYTE PTR [bx+di],al
    373a:	d8 25                	fsub   DWORD PTR [di]
    373c:	48                   	dec    ax
    373d:	26 dc 3e 13 3f       	fdivr  QWORD PTR es:0x3f13
    3742:	48                   	dec    ax
    3743:	3f                   	aas
    3744:	a3 3f 00             	mov    ds:0x3f,ax
    3747:	00 02                	add    BYTE PTR [bp+si],al
    3749:	00 50 19             	add    BYTE PTR [bx+si+0x19],dl
    374c:	80 02 c8             	add    BYTE PTR [bp+si],0xc8
    374f:	00 00                	add    BYTE PTR [bx+si],al
    3751:	b8 0f 3f             	mov    ax,0x3f0f
    3754:	04 00                	add    al,0x0
    3756:	01 03                	add    WORD PTR [bp+di],ax
    3758:	07                   	pop    es
    3759:	00 b6 3e 28          	add    BYTE PTR [bp+0x283e],dh
    375d:	01 57 11             	add    WORD PTR [bx+0x11],dx
    3760:	28 01                	sub    BYTE PTR [bx+di],al
    3762:	d8 25                	fsub   DWORD PTR [di]
    3764:	48                   	dec    ax
    3765:	26 dc 3e 13 3f       	fdivr  QWORD PTR es:0x3f13
    376a:	48                   	dec    ax
    376b:	3f                   	aas
    376c:	a3 3f 00             	mov    ds:0x3f,ax
    376f:	00 07                	add    BYTE PTR [bx],al
    3771:	00 50 19             	add    BYTE PTR [bx+si+0x19],dl
    3774:	d0 02                	rol    BYTE PTR [bp+si],1
    3776:	5e                   	pop    si
    3777:	01 00                	add    WORD PTR [bx+si],ax
    3779:	b0 0f                	mov    al,0xf
    377b:	02 04                	add    al,BYTE PTR [si]
    377d:	00 01                	add    BYTE PTR [bx+di],al
    377f:	00 07                	add    BYTE PTR [bx],al
    3781:	00 16 25 28          	add    BYTE PTR ds:0x2825,dl
    3785:	01 00                	add    WORD PTR [bx+si],ax
    3787:	00 00                	add    BYTE PTR [bx+si],al
    3789:	00 d8                	add    al,bl
    378b:	25 48 26             	and    ax,0x2648
    378e:	e3 3e                	jcxz   0x37ce
    3790:	1a 3f                	sbb    bh,BYTE PTR [bx]
    3792:	58                   	pop    ax
    3793:	26 a3 3f 00          	mov    es:0x3f,ax
    3797:	08 08                	or     BYTE PTR [bx+si],cl
    3799:	08 08                	or     BYTE PTR [bx+si],cl
    379b:	08 08                	or     BYTE PTR [bx+si],cl
    379d:	08 00                	or     BYTE PTR [bx+si],al
    379f:	18 18                	sbb    BYTE PTR [bx+si],bl
    37a1:	18 18                	sbb    BYTE PTR [bx+si],bl
    37a3:	18 18                	sbb    BYTE PTR [bx+si],bl
    37a5:	18 b9 28 00          	sbb    BYTE PTR [bx+di+0x28],bh
    37a9:	50                   	push   ax
    37aa:	e8 b9 e9             	call   0x2166
    37ad:	58                   	pop    ax
    37ae:	88 26 35 02          	mov    BYTE PTR ds:0x235,ah
    37b2:	98                   	cbw
    37b3:	a3 36 02             	mov    ds:0x236,ax
    37b6:	f6 06 04 07 23       	test   BYTE PTR ds:0x704,0x23
    37bb:	75 26                	jne    0x37e3
    37bd:	b4 07                	mov    ah,0x7
    37bf:	f6 06 04 07 04       	test   BYTE PTR ds:0x704,0x4
    37c4:	74 0d                	je     0x37d3
    37c6:	83 3e 06 07 40       	cmp    WORD PTR ds:0x706,0x40
    37cb:	77 06                	ja     0x37d3
    37cd:	3c 01                	cmp    al,0x1
    37cf:	76 02                	jbe    0x37d3
    37d1:	d0 ec                	shr    ah,1
    37d3:	88 26 45 02          	mov    BYTE PTR ds:0x245,ah
    37d7:	f6 06 05 07 02       	test   BYTE PTR ds:0x705,0x2
    37dc:	74 05                	je     0x37e3
    37de:	c6 06 41 02 0f       	mov    BYTE PTR ds:0x241,0xf
    37e3:	3c 07                	cmp    al,0x7
    37e5:	74 0d                	je     0x37f4
    37e7:	f6 06 05 07 1c       	test   BYTE PTR ds:0x705,0x1c
    37ec:	74 06                	je     0x37f4
    37ee:	c7 06 48 02 c6 3e    	mov    WORD PTR ds:0x248,0x3ec6
    37f4:	f8                   	clc
    37f5:	c3                   	ret
    37f6:	33 c0                	xor    ax,ax
    37f8:	bb 9e 24             	mov    bx,0x249e
    37fb:	f6 06 05 07 16       	test   BYTE PTR ds:0x705,0x16
    3800:	74 02                	je     0x3804
    3802:	eb a2                	jmp    0x37a6
    3804:	f9                   	stc
    3805:	c3                   	ret
    3806:	b8 01 01             	mov    ax,0x101
    3809:	eb ed                	jmp    0x37f8
    380b:	b8 02 00             	mov    ax,0x2
    380e:	bb c6 24             	mov    bx,0x24c6
    3811:	eb e8                	jmp    0x37fb
    3813:	b8 03 01             	mov    ax,0x103
    3816:	eb f6                	jmp    0x380e
    3818:	f6 06 05 07 09       	test   BYTE PTR ds:0x705,0x9
    381d:	74 e5                	je     0x3804
    381f:	b8 07 00             	mov    ax,0x7
    3822:	bb ee 24             	mov    bx,0x24ee
    3825:	e9 7e ff             	jmp    0x37a6
    3828:	57                   	push   di
    3829:	33 c0                	xor    ax,ax
    382b:	80 3e 39 02 19       	cmp    BYTE PTR ds:0x239,0x19
    3830:	74 0d                	je     0x383f
    3832:	8e c0                	mov    es,ax
    3834:	26 a1 4c 04          	mov    ax,es:0x44c
    3838:	b1 04                	mov    cl,0x4
    383a:	d3 e8                	shr    ax,cl
    383c:	a3 43 02             	mov    ds:0x243,ax
    383f:	bf 90 08             	mov    di,0x890
    3842:	8b 1e 43 02          	mov    bx,WORD PTR ds:0x243
    3846:	b1 04                	mov    cl,0x4
    3848:	d3 e3                	shl    bx,cl
    384a:	33 c0                	xor    ax,ax
    384c:	b9 08 00             	mov    cx,0x8
    384f:	1e                   	push   ds
    3850:	07                   	pop    es
    3851:	ab                   	stos   WORD PTR es:[di],ax
    3852:	03 c3                	add    ax,bx
    3854:	e2 fb                	loop   0x3851
    3856:	5f                   	pop    di
    3857:	c3                   	ret
    3858:	f6 06 04 07 58       	test   BYTE PTR ds:0x704,0x58
    385d:	74 2a                	je     0x3889
    385f:	c7 06 3c 02 90 01    	mov    WORD PTR ds:0x23c,0x190
    3865:	f6 06 04 07 18       	test   BYTE PTR ds:0x704,0x18
    386a:	74 1d                	je     0x3889
    386c:	b8 02 12             	mov    ax,0x1202
    386f:	80 3e 39 02 2b       	cmp    BYTE PTR ds:0x239,0x2b
    3874:	75 09                	jne    0x387f
    3876:	b8 01 12             	mov    ax,0x1201
    3879:	c7 06 3c 02 5e 01    	mov    WORD PTR ds:0x23c,0x15e
    387f:	b3 30                	mov    bl,0x30
    3881:	55                   	push   bp
    3882:	56                   	push   si
    3883:	57                   	push   di
    3884:	cd 10                	int    0x10
    3886:	5f                   	pop    di
    3887:	5e                   	pop    si
    3888:	5d                   	pop    bp
    3889:	a1 36 02             	mov    ax,ds:0x236
    388c:	55                   	push   bp
    388d:	56                   	push   si
    388e:	57                   	push   di
    388f:	b4 00                	mov    ah,0x0
    3891:	cd 10                	int    0x10
    3893:	5f                   	pop    di
    3894:	5e                   	pop    si
    3895:	5d                   	pop    bp
    3896:	80 3e 39 02 32       	cmp    BYTE PTR ds:0x239,0x32
    389b:	74 14                	je     0x38b1
    389d:	f6 06 05 07 05       	test   BYTE PTR ds:0x705,0x5
    38a2:	74 06                	je     0x38aa
    38a4:	c7 06 3c 02 5e 01    	mov    WORD PTR ds:0x23c,0x15e
    38aa:	80 3e 39 02 2b       	cmp    BYTE PTR ds:0x239,0x2b
    38af:	75 0d                	jne    0x38be
    38b1:	b8 12 11             	mov    ax,0x1112
    38b4:	32 db                	xor    bl,bl
    38b6:	55                   	push   bp
    38b7:	56                   	push   si
    38b8:	57                   	push   di
    38b9:	cd 10                	int    0x10
    38bb:	5f                   	pop    di
    38bc:	5e                   	pop    si
    38bd:	5d                   	pop    bp
    38be:	a1 30 02             	mov    ax,ds:0x230
    38c1:	e8 f1 e4             	call   0x1db5
    38c4:	a3 28 02             	mov    ds:0x228,ax
    38c7:	c3                   	ret
    38c8:	a3 32 02             	mov    ds:0x232,ax
    38cb:	8a c4                	mov    al,ah
    38cd:	55                   	push   bp
    38ce:	56                   	push   si
    38cf:	57                   	push   di
    38d0:	b4 05                	mov    ah,0x5
    38d2:	cd 10                	int    0x10
    38d4:	5f                   	pop    di
    38d5:	5e                   	pop    si
    38d6:	5d                   	pop    bp
    38d7:	c3                   	ret
    38d8:	3a 1e 40 02          	cmp    bl,BYTE PTR ds:0x240
    38dc:	77 18                	ja     0x38f6
    38de:	0a f2                	or     dh,dl
    38e0:	0a f4                	or     dh,ah
    38e2:	75 10                	jne    0x38f4
    38e4:	3a 06 41 02          	cmp    al,BYTE PTR ds:0x241
    38e8:	77 0c                	ja     0x38f6
    38ea:	3c 01                	cmp    al,0x1
    38ec:	72 06                	jb     0x38f4
    38ee:	b0 08                	mov    al,0x8
    38f0:	74 02                	je     0x38f4
    38f2:	b0 18                	mov    al,0x18
    38f4:	f8                   	clc
    38f5:	c3                   	ret
    38f6:	f9                   	stc
    38f7:	c3                   	ret
    38f8:	01 00                	add    WORD PTR [bx+si],ax
    38fa:	04 00                	add    al,0x0
    38fc:	28 19                	sub    BYTE PTR [bx+di],bl
    38fe:	40                   	inc    ax
    38ff:	01 c8                	add    ax,cx
    3901:	00 00                	add    BYTE PTR [bx+si],al
    3903:	b8 03 0f             	mov    ax,0xf03
    3906:	10 00                	adc    BYTE PTR [bx+si],al
    3908:	04 00                	add    al,0x0
    390a:	03 00                	add    ax,WORD PTR [bx+si]
    390c:	42                   	inc    dx
    390d:	27                   	daa
    390e:	28 01                	sub    BYTE PTR [bx+di],al
    3910:	46                   	inc    si
    3911:	27                   	daa
    3912:	28 01                	sub    BYTE PTR [bx+di],al
    3914:	d4 27                	aam    0x27
    3916:	ef                   	out    dx,ax
    3917:	2f                   	das
    3918:	dc 3e f2 27          	fdivr  QWORD PTR ds:0x27f2
    391c:	48                   	dec    ax
    391d:	3f                   	aas
    391e:	a3 3f 02             	mov    ds:0x23f,ax
    3921:	01 50 00             	add    WORD PTR [bx+si+0x0],dx
    3924:	c0 03 04             	rol    BYTE PTR [bp+di],0x4
    3927:	00 02                	add    BYTE PTR [bp+si],al
    3929:	03 00                	add    ax,WORD PTR [bx+si]
    392b:	d5 00                	aad    0x0
    392d:	33 01                	xor    ax,WORD PTR [bx+di]
    392f:	5b                   	pop    bx
    3930:	28 ec                	sub    ah,ch
    3932:	3f                   	aas
    3933:	fd                   	std
    3934:	3f                   	aas
    3935:	14 40                	adc    al,0x40
    3937:	26 40                	es inc ax
    3939:	3d 40 91             	cmp    ax,0x9140
    393c:	28 2f                	sub    BYTE PTR [bx],ch
    393e:	30 4a 30             	xor    BYTE PTR [bp+si+0x30],cl
    3941:	5b                   	pop    bx
    3942:	30 71 30             	xor    BYTE PTR [bx+di+0x30],dh
    3945:	75 30                	jne    0x3977
    3947:	10 34                	adc    BYTE PTR [si],dh
    3949:	a5                   	movs   WORD PTR es:[di],WORD PTR ds:[si]
    394a:	34 f9                	xor    al,0xf9
    394c:	34 8a                	xor    al,0x8a
    394e:	30 bf 30 e5          	xor    BYTE PTR [bx-0x1ad0],bh
    3952:	30 47 31             	xor    BYTE PTR [bx+0x31],al
    3955:	4f                   	dec    di
    3956:	40                   	inc    ax
    3957:	05 32 62             	add    ax,0x6232
    395a:	32 f6                	xor    dh,dh
    395c:	32 02                	xor    al,BYTE PTR [bp+si]
    395e:	00 06 00 50          	add    BYTE PTR ds:0x5000,al
    3962:	19 80 02 c8          	sbb    WORD PTR [bx+si-0x37fe],ax
    3966:	00 00                	add    BYTE PTR [bx+si],al
    3968:	b8 01 0f             	mov    ax,0xf01
    396b:	10 00                	adc    BYTE PTR [bx+si],al
    396d:	04 00                	add    al,0x0
    396f:	01 00                	add    WORD PTR [bx+si],ax
    3971:	dc 2f                	fsubr  QWORD PTR [bx]
    3973:	28 01                	sub    BYTE PTR [bx+di],al
    3975:	de 2f                	fisubr WORD PTR [bx]
    3977:	28 01                	sub    BYTE PTR [bx+di],al
    3979:	d4 27                	aam    0x27
    397b:	ef                   	out    dx,ax
    397c:	2f                   	das
    397d:	dc 3e 13 3f          	fdivr  QWORD PTR ds:0x3f13
    3981:	48                   	dec    ax
    3982:	3f                   	aas
    3983:	a3 3f 01             	mov    ds:0x13f,ax
    3986:	01 50 00             	add    WORD PTR [bx+si+0x0],dx
    3989:	80 01 08             	add    BYTE PTR [bx+di],0x8
    398c:	00 03                	add    BYTE PTR [bp+di],al
    398e:	07                   	pop    es
    398f:	00 6b 00             	add    BYTE PTR [bp+di+0x0],ch
    3992:	66 02 f9             	data32 add bh,cl
    3995:	2f                   	das
    3996:	f0 3f                	lock aas
    3998:	fd                   	std
    3999:	3f                   	aas
    399a:	14 40                	adc    al,0x40
    399c:	26 40                	es inc ax
    399e:	3d 40 e4             	cmp    ax,0xe440
    39a1:	2f                   	das
    39a2:	2f                   	das
    39a3:	30 4a 30             	xor    BYTE PTR [bp+si+0x30],cl
    39a6:	5b                   	pop    bx
    39a7:	30 71 30             	xor    BYTE PTR [bx+di+0x30],dh
    39aa:	75 30                	jne    0x39dc
    39ac:	10 34                	adc    BYTE PTR [si],dh
    39ae:	a5                   	movs   WORD PTR es:[di],WORD PTR ds:[si]
    39af:	34 f9                	xor    al,0xf9
    39b1:	34 8a                	xor    al,0x8a
    39b3:	30 bf 30 e5          	xor    BYTE PTR [bx-0x1ad0],bh
    39b7:	30 47 31             	xor    BYTE PTR [bx+0x31],al
    39ba:	4f                   	dec    di
    39bb:	40                   	inc    ax
    39bc:	05 32 62             	add    ax,0x6232
    39bf:	32 f6                	xor    dh,dh
    39c1:	32 00                	xor    al,BYTE PTR [bx+si]
    39c3:	3b 3d                	cmp    di,WORD PTR [di]
    39c5:	3f                   	aas
    39c6:	00 00                	add    BYTE PTR [bx+si],al
    39c8:	00 15                	add    BYTE PTR [di],dl
    39ca:	3f                   	aas
    39cb:	3f                   	aas
    39cc:	3f                   	aas
    39cd:	15 3f 3f             	adc    ax,0x3f3f
    39d0:	3f                   	aas
    39d1:	3f                   	aas
    39d2:	b8 01 01             	mov    ax,0x101
    39d5:	eb 03                	jmp    0x39da
    39d7:	b8 01 00             	mov    ax,0x1
    39da:	f6 06 04 07 1e       	test   BYTE PTR ds:0x704,0x1e
    39df:	74 33                	je     0x3a14
    39e1:	f6 06 05 07 16       	test   BYTE PTR ds:0x705,0x16
    39e6:	74 2c                	je     0x3a14
    39e8:	8a c4                	mov    al,ah
    39ea:	04 04                	add    al,0x4
    39ec:	bb 78 26             	mov    bx,0x2678
    39ef:	b9 65 00             	mov    cx,0x65
    39f2:	50                   	push   ax
    39f3:	e8 70 e7             	call   0x2166
    39f6:	58                   	pop    ax
    39f7:	88 26 35 02          	mov    BYTE PTR ds:0x235,ah
    39fb:	98                   	cbw
    39fc:	a3 36 02             	mov    ds:0x236,ax
    39ff:	f6 06 04 07 10       	test   BYTE PTR ds:0x704,0x10
    3a04:	74 0c                	je     0x3a12
    3a06:	c7 06 4c 02 57 11    	mov    WORD PTR ds:0x24c,0x1157
    3a0c:	c7 06 58 02 40 28    	mov    WORD PTR ds:0x258,0x2840
    3a12:	eb 2c                	jmp    0x3a40
    3a14:	f9                   	stc
    3a15:	c3                   	ret
    3a16:	f6 06 04 07 1e       	test   BYTE PTR ds:0x704,0x1e
    3a1b:	74 f7                	je     0x3a14
    3a1d:	f6 06 05 07 16       	test   BYTE PTR ds:0x705,0x16
    3a22:	74 f0                	je     0x3a14
    3a24:	bb dd 26             	mov    bx,0x26dd
    3a27:	b9 65 00             	mov    cx,0x65
    3a2a:	e8 39 e7             	call   0x2166
    3a2d:	f6 06 04 07 10       	test   BYTE PTR ds:0x704,0x10
    3a32:	74 0c                	je     0x3a40
    3a34:	c7 06 4c 02 57 11    	mov    WORD PTR ds:0x24c,0x1157
    3a3a:	c7 06 58 02 a1 15    	mov    WORD PTR ds:0x258,0x15a1
    3a40:	c7 06 a4 08 00 20    	mov    WORD PTR ds:0x8a4,0x2000
    3a46:	c7 06 a6 08 b0 1f    	mov    WORD PTR ds:0x8a6,0x1fb0
    3a4c:	c7 06 a8 08 b0 3f    	mov    WORD PTR ds:0x8a8,0x3fb0
    3a52:	f8                   	clc
    3a53:	c3                   	ret
    3a54:	a0 36 02             	mov    al,ds:0x236
    3a57:	b4 00                	mov    ah,0x0
    3a59:	e8 3a e6             	call   0x2096
    3a5c:	80 3e 34 02 01       	cmp    BYTE PTR ds:0x234,0x1
    3a61:	75 0e                	jne    0x3a71
    3a63:	f6 06 04 07 0c       	test   BYTE PTR ds:0x704,0xc
    3a68:	74 07                	je     0x3a71
    3a6a:	33 db                	xor    bx,bx
    3a6c:	b4 0b                	mov    ah,0xb
    3a6e:	e8 25 e6             	call   0x2096
    3a71:	c3                   	ret
    3a72:	83 f8 ff             	cmp    ax,0xffff
    3a75:	75 04                	jne    0x3a7b
    3a77:	3b d0                	cmp    dx,ax
    3a79:	74 44                	je     0x3abf
    3a7b:	50                   	push   ax
    3a7c:	52                   	push   dx
    3a7d:	53                   	push   bx
    3a7e:	e8 12 17             	call   0x5193
    3a81:	5b                   	pop    bx
    3a82:	5a                   	pop    dx
    3a83:	58                   	pop    ax
    3a84:	72 39                	jb     0x3abf
    3a86:	0a db                	or     bl,bl
    3a88:	75 35                	jne    0x3abf
    3a8a:	e8 3b 17             	call   0x51c8
    3a8d:	f6 06 04 07 18       	test   BYTE PTR ds:0x704,0x18
    3a92:	74 16                	je     0x3aaa
    3a94:	b3 10                	mov    bl,0x10
    3a96:	86 f0                	xchg   al,dh
    3a98:	86 ec                	xchg   ah,ch
    3a9a:	86 ca                	xchg   dl,cl
    3a9c:	b0 10                	mov    al,0x10
    3a9e:	55                   	push   bp
    3a9f:	56                   	push   si
    3aa0:	57                   	push   di
    3aa1:	b4 10                	mov    ah,0x10
    3aa3:	cd 10                	int    0x10
    3aa5:	5f                   	pop    di
    3aa6:	5e                   	pop    si
    3aa7:	5d                   	pop    bp
    3aa8:	eb 15                	jmp    0x3abf
    3aaa:	80 3e ff 06 00       	cmp    BYTE PTR ds:0x6ff,0x0
    3aaf:	74 0e                	je     0x3abf
    3ab1:	8a f8                	mov    bh,al
    3ab3:	b0 01                	mov    al,0x1
    3ab5:	55                   	push   bp
    3ab6:	56                   	push   si
    3ab7:	57                   	push   di
    3ab8:	b4 10                	mov    ah,0x10
    3aba:	cd 10                	int    0x10
    3abc:	5f                   	pop    di
    3abd:	5e                   	pop    si
    3abe:	5d                   	pop    bp
    3abf:	c3                   	ret
    3ac0:	80 fb 03             	cmp    bl,0x3
    3ac3:	77 14                	ja     0x3ad9
    3ac5:	d0 e3                	shl    bl,1
    3ac7:	74 03                	je     0x3acc
    3ac9:	80 c3 09             	add    bl,0x9
    3acc:	f7 c2 c0 ff          	test   dx,0xffc0
    3ad0:	75 07                	jne    0x3ad9
    3ad2:	a9 c0 c0             	test   ax,0xc0c0
    3ad5:	75 02                	jne    0x3ad9
    3ad7:	f8                   	clc
    3ad8:	c3                   	ret
    3ad9:	f9                   	stc
    3ada:	c3                   	ret
    3adb:	33 c0                	xor    ax,ax
    3add:	d1 ea                	shr    dx,1
    3adf:	d1 d8                	rcr    ax,1
    3ae1:	d1 e8                	shr    ax,1
    3ae3:	d1 e8                	shr    ax,1
    3ae5:	8b da                	mov    bx,dx
    3ae7:	d1 e2                	shl    dx,1
    3ae9:	d1 e2                	shl    dx,1
    3aeb:	03 d3                	add    dx,bx
    3aed:	d1 e2                	shl    dx,1
    3aef:	d1 e2                	shl    dx,1
    3af1:	d1 e2                	shl    dx,1
    3af3:	d1 e2                	shl    dx,1
    3af5:	03 d0                	add    dx,ax
    3af7:	8b c1                	mov    ax,cx
    3af9:	d1 e8                	shr    ax,1
    3afb:	d1 e8                	shr    ax,1
    3afd:	03 d0                	add    dx,ax
    3aff:	89 16 0a 07          	mov    WORD PTR ds:0x70a,dx
    3b03:	80 e1 03             	and    cl,0x3
    3b06:	d0 e1                	shl    cl,1
    3b08:	b5 c0                	mov    ch,0xc0
    3b0a:	d2 ed                	shr    ch,cl
    3b0c:	88 2e 08 07          	mov    BYTE PTR ds:0x708,ch
    3b10:	c3                   	ret
    3b11:	50                   	push   ax
    3b12:	a8 fc                	test   al,0xfc
    3b14:	74 02                	je     0x3b18
    3b16:	b0 03                	mov    al,0x3
    3b18:	98                   	cbw
    3b19:	93                   	xchg   bx,ax
    3b1a:	2e 8a 9f a5 28       	mov    bl,BYTE PTR cs:[bx+0x28a5]
    3b1f:	93                   	xchg   bx,ax
    3b20:	a2 09 07             	mov    ds:0x709,al
    3b23:	58                   	pop    ax
    3b24:	c3                   	ret
    3b25:	00 55 aa             	add    BYTE PTR [di-0x56],dl
    3b28:	ff 00                	inc    WORD PTR [bx+si]
    3b2a:	07                   	pop    es
    3b2b:	00 0d                	add    BYTE PTR [di],cl
    3b2d:	00 28                	add    BYTE PTR [bx+si],ch
    3b2f:	19 40 01             	sbb    WORD PTR [bx+si+0x1],ax
    3b32:	c8 00 00 a0          	enter  0x0,0xa0
    3b36:	0f                   	(bad)
    3b37:	0f 20 00             	mov    eax,cr0
    3b3a:	02 00                	add    al,BYTE PTR [bx+si]
    3b3c:	0f 02 b6 3e 28       	lar    si,WORD PTR [bp+0x283e]
    3b41:	01 57 11             	add    WORD PTR [bx+0x11],dx
    3b44:	28 01                	sub    BYTE PTR [bx+di],al
    3b46:	a0 2b cf             	mov    al,ds:0xcf2b
    3b49:	2b dc                	sub    bx,sp
    3b4b:	3e 13 3f             	adc    di,WORD PTR ds:[bx]
    3b4e:	48                   	dec    ax
    3b4f:	3f                   	aas
    3b50:	a3 3f 01             	mov    ds:0x13f,ax
    3b53:	04 28                	add    al,0x28
    3b55:	00 80 01 08          	add    BYTE PTR [bx+si+0x801],al
    3b59:	00 03                	add    BYTE PTR [bp+di],al
    3b5b:	07                   	pop    es
    3b5c:	00 d5                	add    ch,dl
    3b5e:	00 33                	add    BYTE PTR [bp+di],dh
    3b60:	01 62 35             	add    WORD PTR [bp+si+0x35],sp
    3b63:	96                   	xchg   si,ax
    3b64:	35 a2 35             	xor    ax,0x35a2
    3b67:	ad                   	lods   ax,WORD PTR ds:[si]
    3b68:	35 b6 35             	xor    ax,0x35b6
    3b6b:	c1 35 ca             	shl    WORD PTR [di],0xca
    3b6e:	35 da 35             	xor    ax,0x35da
    3b71:	2a 36 56 36          	sub    dh,BYTE PTR ds:0x3656
    3b75:	6a 36                	push   0x36
    3b77:	c1 0f 7e             	ror    WORD PTR [bx],0x7e
    3b7a:	36 e1 36             	ss loope 0x3bb3
    3b7d:	31 37                	xor    WORD PTR [bx],si
    3b7f:	76 37                	jbe    0x3bb8
    3b81:	9e                   	sahf
    3b82:	37                   	aaa
    3b83:	e3 37                	jcxz   0x3bbc
    3b85:	79 38                	jns    0x3bbf
    3b87:	40                   	inc    ax
    3b88:	39 a7 39 fc          	cmp    WORD PTR [bx-0x3c7],sp
    3b8c:	3c d8                	cmp    al,0xd8
    3b8e:	3d 08 00             	cmp    ax,0x8
    3b91:	0e                   	push   cs
    3b92:	00 50 19             	add    BYTE PTR [bx+si+0x19],dl
    3b95:	80 02 c8             	add    BYTE PTR [bp+si],0xc8
    3b98:	00 00                	add    BYTE PTR [bx+si],al
    3b9a:	a0 0f 0f             	mov    al,ds:0xf0f
    3b9d:	40                   	inc    ax
    3b9e:	00 04                	add    BYTE PTR [si],al
    3ba0:	00 0f                	add    BYTE PTR [bx],cl
    3ba2:	02 b6 3e 28          	add    dh,BYTE PTR [bp+0x283e]
    3ba6:	01 57 11             	add    WORD PTR [bx+0x11],dx
    3ba9:	28 01                	sub    BYTE PTR [bx+di],al
    3bab:	a0 2b cf             	mov    al,ds:0xcf2b
    3bae:	2b dc                	sub    bx,sp
    3bb0:	3e 13 3f             	adc    di,WORD PTR ds:[bx]
    3bb3:	48                   	dec    ax
    3bb4:	3f                   	aas
    3bb5:	a3 3f 01             	mov    ds:0x13f,ax
    3bb8:	04 50                	add    al,0x50
    3bba:	00 80 01 08          	add    BYTE PTR [bx+si+0x801],al
    3bbe:	00 03                	add    BYTE PTR [bp+di],al
    3bc0:	07                   	pop    es
    3bc1:	00 6b 00             	add    BYTE PTR [bp+di+0x0],ch
    3bc4:	66 02 6c 35          	data32 add ch,BYTE PTR [si+0x35]
    3bc8:	96                   	xchg   si,ax
    3bc9:	35 a2 35             	xor    ax,0x35a2
    3bcc:	ad                   	lods   ax,WORD PTR ds:[si]
    3bcd:	35 b6 35             	xor    ax,0x35b6
    3bd0:	c1 35 ca             	shl    WORD PTR [di],0xca
    3bd3:	35 da 35             	xor    ax,0x35da
    3bd6:	2a 36 56 36          	sub    dh,BYTE PTR ds:0x3656
    3bda:	6a 36                	push   0x36
    3bdc:	c1 0f 7e             	ror    WORD PTR [bx],0x7e
    3bdf:	36 e1 36             	ss loope 0x3c18
    3be2:	31 37                	xor    WORD PTR [bx],si
    3be4:	76 37                	jbe    0x3c1d
    3be6:	9e                   	sahf
    3be7:	37                   	aaa
    3be8:	e3 37                	jcxz   0x3c21
    3bea:	79 38                	jns    0x3c24
    3bec:	40                   	inc    ax
    3bed:	39 a7 39 fc          	cmp    WORD PTR [bx-0x3c7],sp
    3bf1:	3c d8                	cmp    al,0xd8
    3bf3:	3d 0a 00             	cmp    ax,0xa
    3bf6:	0f 00 50 19          	lldt   WORD PTR [bx+si+0x19]
    3bfa:	80 02 5e             	add    BYTE PTR [bp+si],0x5e
    3bfd:	01 00                	add    WORD PTR [bx+si],ax
    3bff:	a0 03 08             	mov    al,ds:0x803
    3c02:	40                   	inc    ax
    3c03:	00 08                	add    BYTE PTR [bx+si],cl
    3c05:	00 03                	add    BYTE PTR [bp+di],al
    3c07:	02 08                	add    cl,BYTE PTR [bx+si]
    3c09:	2b 28                	sub    bp,WORD PTR [bx+si]
    3c0b:	01 00                	add    WORD PTR [bx+si],ax
    3c0d:	00 00                	add    BYTE PTR [bx+si],al
    3c0f:	00 a0 2b cf          	add    BYTE PTR [bx+si-0x30d5],ah
    3c13:	2b e3                	sub    sp,bx
    3c15:	3e ed                	ds in  ax,dx
    3c17:	2b 3a                	sub    di,WORD PTR [bp+si]
    3c19:	2c a3                	sub    al,0xa3
    3c1b:	3f                   	aas
    3c1c:	01 02                	add    WORD PTR [bp+si],ax
    3c1e:	50                   	push   ax
    3c1f:	00 80 01 08          	add    BYTE PTR [bx+si+0x801],al
    3c23:	00 03                	add    BYTE PTR [bp+di],al
    3c25:	07                   	pop    es
    3c26:	00 bb 00 5f          	add    BYTE PTR [bp+di+0x5f00],bh
    3c2a:	01 6c 35             	add    WORD PTR [si+0x35],bp
    3c2d:	96                   	xchg   si,ax
    3c2e:	35 a2 35             	xor    ax,0x35a2
    3c31:	ad                   	lods   ax,WORD PTR ds:[si]
    3c32:	35 b6 35             	xor    ax,0x35b6
    3c35:	c1 35 79             	shl    WORD PTR [di],0x79
    3c38:	2c 0e                	sub    al,0xe
    3c3a:	36 2a 36 56 36       	sub    dh,BYTE PTR ss:0x3656
    3c3f:	6a 36                	push   0x36
    3c41:	c1 0f 7e             	ror    WORD PTR [bx],0x7e
    3c44:	36 e1 36             	ss loope 0x3c7d
    3c47:	31 37                	xor    WORD PTR [bx],si
    3c49:	73 37                	jae    0x3c82
    3c4b:	9c                   	pushf
    3c4c:	37                   	aaa
    3c4d:	de 37                	fidiv  WORD PTR [bx]
    3c4f:	79 38                	jns    0x3c89
    3c51:	40                   	inc    ax
    3c52:	39 a7 39 16          	cmp    WORD PTR [bx+0x1639],sp
    3c56:	2d 02 2e             	sub    ax,0x2e02
    3c59:	0a 00                	or     al,BYTE PTR [bx+si]
    3c5b:	0f 00 50 19          	lldt   WORD PTR [bx+si+0x19]
    3c5f:	80 02 5e             	add    BYTE PTR [bp+si],0x5e
    3c62:	01 00                	add    WORD PTR [bx+si],ax
    3c64:	a0 03 08             	mov    al,ds:0x803
    3c67:	40                   	inc    ax
    3c68:	00 08                	add    BYTE PTR [bx+si],cl
    3c6a:	00 03                	add    BYTE PTR [bp+di],al
    3c6c:	12 08                	adc    cl,BYTE PTR [bx+si]
    3c6e:	2b 28                	sub    bp,WORD PTR [bx+si]
    3c70:	01 00                	add    WORD PTR [bx+si],ax
    3c72:	00 00                	add    BYTE PTR [bx+si],al
    3c74:	00 a0 2b cf          	add    BYTE PTR [bx+si-0x30d5],ah
    3c78:	2b e3                	sub    sp,bx
    3c7a:	3e ed                	ds in  ax,dx
    3c7c:	2b 3a                	sub    di,WORD PTR [bp+si]
    3c7e:	2c a3                	sub    al,0xa3
    3c80:	3f                   	aas
    3c81:	01 02                	add    WORD PTR [bp+si],ax
    3c83:	50                   	push   ax
    3c84:	00 80 01 08          	add    BYTE PTR [bx+si+0x801],al
    3c88:	00 03                	add    BYTE PTR [bp+di],al
    3c8a:	07                   	pop    es
    3c8b:	00 bb 00 5f          	add    BYTE PTR [bp+di+0x5f00],bh
    3c8f:	01 6c 35             	add    WORD PTR [si+0x35],bp
    3c92:	96                   	xchg   si,ax
    3c93:	35 a2 35             	xor    ax,0x35a2
    3c96:	ad                   	lods   ax,WORD PTR ds:[si]
    3c97:	35 b6 35             	xor    ax,0x35b6
    3c9a:	c1 35 79             	shl    WORD PTR [di],0x79
    3c9d:	2c 19                	sub    al,0x19
    3c9f:	36 2a 36 56 36       	sub    dh,BYTE PTR ss:0x3656
    3ca4:	6a 36                	push   0x36
    3ca6:	c1 0f 7e             	ror    WORD PTR [bx],0x7e
    3ca9:	36 e1 36             	ss loope 0x3ce2
    3cac:	31 37                	xor    WORD PTR [bx],si
    3cae:	70 37                	jo     0x3ce7
    3cb0:	f1                   	int1
    3cb1:	2e 5c                	cs pop sp
    3cb3:	2f                   	das
    3cb4:	79 38                	jns    0x3cee
    3cb6:	40                   	inc    ax
    3cb7:	39 a7 39 16          	cmp    WORD PTR [bx+0x1639],sp
    3cbb:	2d 02 2e             	sub    ax,0x2e02
    3cbe:	09 00                	or     WORD PTR [bx+si],ax
    3cc0:	10 00                	adc    BYTE PTR [bx+si],al
    3cc2:	50                   	push   ax
    3cc3:	19 80 02 5e          	sbb    WORD PTR [bx+si+0x5e02],ax
    3cc7:	01 00                	add    WORD PTR [bx+si],ax
    3cc9:	a0 0f 3f             	mov    al,ds:0x3f0f
    3ccc:	80 00 08             	add    BYTE PTR [bx+si],0x8
    3ccf:	00 0f                	add    BYTE PTR [bx],cl
    3cd1:	02 c6                	add    al,dh
    3cd3:	3e 28 01             	sub    BYTE PTR ds:[bx+di],al
    3cd6:	57                   	push   di
    3cd7:	11 28                	adc    WORD PTR [bx+si],bp
    3cd9:	01 a0 2b cf          	add    WORD PTR [bx+si-0x30d5],sp
    3cdd:	2b dc                	sub    bx,sp
    3cdf:	3e 13 3f             	adc    di,WORD PTR ds:[bx]
    3ce2:	48                   	dec    ax
    3ce3:	3f                   	aas
    3ce4:	a3 3f 01             	mov    ds:0x13f,ax
    3ce7:	04 50                	add    al,0x50
    3ce9:	00 80 01 08          	add    BYTE PTR [bx+si+0x801],al
    3ced:	00 03                	add    BYTE PTR [bp+di],al
    3cef:	07                   	pop    es
    3cf0:	00 bb 00 5f          	add    BYTE PTR [bp+di+0x5f00],bh
    3cf4:	01 6c 35             	add    WORD PTR [si+0x35],bp
    3cf7:	96                   	xchg   si,ax
    3cf8:	35 a2 35             	xor    ax,0x35a2
    3cfb:	ad                   	lods   ax,WORD PTR ds:[si]
    3cfc:	35 b6 35             	xor    ax,0x35b6
    3cff:	c1 35 ca             	shl    WORD PTR [di],0xca
    3d02:	35 da 35             	xor    ax,0x35da
    3d05:	2a 36 56 36          	sub    dh,BYTE PTR ds:0x3656
    3d09:	6a 36                	push   0x36
    3d0b:	c1 0f 7e             	ror    WORD PTR [bx],0x7e
    3d0e:	36 e1 36             	ss loope 0x3d47
    3d11:	31 37                	xor    WORD PTR [bx],si
    3d13:	76 37                	jbe    0x3d4c
    3d15:	9e                   	sahf
    3d16:	37                   	aaa
    3d17:	e3 37                	jcxz   0x3d50
    3d19:	79 38                	jns    0x3d53
    3d1b:	40                   	inc    ax
    3d1c:	39 a7 39 fc          	cmp    WORD PTR [bx-0x3c7],sp
    3d20:	3c d8                	cmp    al,0xd8
    3d22:	3d 09 00             	cmp    ax,0x9
    3d25:	10 00                	adc    BYTE PTR [bx+si],al
    3d27:	50                   	push   ax
    3d28:	19 80 02 5e          	sbb    WORD PTR [bx+si+0x5e02],ax
    3d2c:	01 00                	add    WORD PTR [bx+si],ax
    3d2e:	a0 03 3f             	mov    al,ds:0x3f03
    3d31:	40                   	inc    ax
    3d32:	00 08                	add    BYTE PTR [bx+si],cl
    3d34:	00 03                	add    BYTE PTR [bp+di],al
    3d36:	12 18                	adc    bl,BYTE PTR [bx+si]
    3d38:	2b 28                	sub    bp,WORD PTR [bx+si]
    3d3a:	01 1e 2b 28          	add    WORD PTR ds:0x282b,bx
    3d3e:	01 a0 2b cf          	add    WORD PTR [bx+si-0x30d5],sp
    3d42:	2b dc                	sub    bx,sp
    3d44:	3e 13 3f             	adc    di,WORD PTR ds:[bx]
    3d47:	64 2c a3             	fs sub al,0xa3
    3d4a:	3f                   	aas
    3d4b:	01 02                	add    WORD PTR [bp+si],ax
    3d4d:	50                   	push   ax
    3d4e:	00 80 01 08          	add    BYTE PTR [bx+si+0x801],al
    3d52:	00 03                	add    BYTE PTR [bp+di],al
    3d54:	07                   	pop    es
    3d55:	00 bb 00 5f          	add    BYTE PTR [bp+di+0x5f00],bh
    3d59:	01 6c 35             	add    WORD PTR [si+0x35],bp
    3d5c:	96                   	xchg   si,ax
    3d5d:	35 a2 35             	xor    ax,0x35a2
    3d60:	ad                   	lods   ax,WORD PTR ds:[si]
    3d61:	35 b6 35             	xor    ax,0x35b6
    3d64:	c1 35 79             	shl    WORD PTR [di],0x79
    3d67:	2c 19                	sub    al,0x19
    3d69:	36 2a 36 56 36       	sub    dh,BYTE PTR ss:0x3656
    3d6e:	6a 36                	push   0x36
    3d70:	c1 0f 7e             	ror    WORD PTR [bx],0x7e
    3d73:	36 e1 36             	ss loope 0x3dac
    3d76:	31 37                	xor    WORD PTR [bx],si
    3d78:	70 37                	jo     0x3db1
    3d7a:	f1                   	int1
    3d7b:	2e 5c                	cs pop sp
    3d7d:	2f                   	das
    3d7e:	79 38                	jns    0x3db8
    3d80:	40                   	inc    ax
    3d81:	39 a7 39 16          	cmp    WORD PTR [bx+0x1639],sp
    3d85:	2d 02 2e             	sub    ax,0x2e02
    3d88:	00 08                	add    BYTE PTR [bx+si],cl
    3d8a:	00 00                	add    BYTE PTR [bx+si],al
    3d8c:	18 18                	sbb    BYTE PTR [bx+si],bl
    3d8e:	00 00                	add    BYTE PTR [bx+si],al
    3d90:	00 08                	add    BYTE PTR [bx+si],cl
    3d92:	00 00                	add    BYTE PTR [bx+si],al
    3d94:	00 18                	add    BYTE PTR [bx+si],bl
    3d96:	00 00                	add    BYTE PTR [bx+si],al
    3d98:	00 3b                	add    BYTE PTR [bp+di],bh
    3d9a:	00 00                	add    BYTE PTR [bx+si],al
    3d9c:	3d 3f 00             	cmp    ax,0x3f
    3d9f:	00 00                	add    BYTE PTR [bx+si],al
    3da1:	15 3f 3f             	adc    ax,0x3f3f
    3da4:	3f                   	aas
    3da5:	15 3f 3f             	adc    ax,0x3f3f
    3da8:	3f                   	aas
    3da9:	3f                   	aas
    3daa:	bb aa 28             	mov    bx,0x28aa
    3dad:	eb 03                	jmp    0x3db2
    3daf:	bb 0f 29             	mov    bx,0x290f
    3db2:	f6 06 05 07 16       	test   BYTE PTR ds:0x705,0x16
    3db7:	74 65                	je     0x3e1e
    3db9:	eb 14                	jmp    0x3dcf
    3dbb:	f6 06 05 07 14       	test   BYTE PTR ds:0x705,0x14
    3dc0:	74 5c                	je     0x3e1e
    3dc2:	bb 3e 2a             	mov    bx,0x2a3e
    3dc5:	83 3e 06 07 40       	cmp    WORD PTR ds:0x706,0x40
    3dca:	77 03                	ja     0x3dcf
    3dcc:	bb a3 2a             	mov    bx,0x2aa3
    3dcf:	f6 06 04 07 0c       	test   BYTE PTR ds:0x704,0xc
    3dd4:	74 48                	je     0x3e1e
    3dd6:	b9 65 00             	mov    cx,0x65
    3dd9:	e8 8a e3             	call   0x2166
    3ddc:	a1 06 07             	mov    ax,ds:0x706
    3ddf:	f6 36 42 02          	div    BYTE PTR ds:0x242
    3de3:	fe c8                	dec    al
    3de5:	a2 45 02             	mov    ds:0x245,al
    3de8:	f8                   	clc
    3de9:	c3                   	ret
    3dea:	f6 06 05 07 09       	test   BYTE PTR ds:0x705,0x9
    3def:	74 2d                	je     0x3e1e
    3df1:	bb 74 29             	mov    bx,0x2974
    3df4:	83 3e 06 07 40       	cmp    WORD PTR ds:0x706,0x40
    3df9:	77 03                	ja     0x3dfe
    3dfb:	bb d9 29             	mov    bx,0x29d9
    3dfe:	f6 06 04 07 0c       	test   BYTE PTR ds:0x704,0xc
    3e03:	74 19                	je     0x3e1e
    3e05:	b9 65 00             	mov    cx,0x65
    3e08:	e8 5b e3             	call   0x2166
    3e0b:	a1 06 07             	mov    ax,ds:0x706
    3e0e:	d1 e8                	shr    ax,1
    3e10:	f6 36 42 02          	div    BYTE PTR ds:0x242
    3e14:	2c 01                	sub    al,0x1
    3e16:	14 00                	adc    al,0x0
    3e18:	a2 45 02             	mov    ds:0x245,al
    3e1b:	f8                   	clc
    3e1c:	eb 01                	jmp    0x3e1f
    3e1e:	f9                   	stc
    3e1f:	c3                   	ret
    3e20:	a0 36 02             	mov    al,ds:0x236
    3e23:	55                   	push   bp
    3e24:	56                   	push   si
    3e25:	57                   	push   di
    3e26:	b4 00                	mov    ah,0x0
    3e28:	cd 10                	int    0x10
    3e2a:	5f                   	pop    di
    3e2b:	5e                   	pop    si
    3e2c:	5d                   	pop    bp
    3e2d:	80 3e 39 02 2b       	cmp    BYTE PTR ds:0x239,0x2b
    3e32:	75 17                	jne    0x3e4b
    3e34:	b2 2b                	mov    dl,0x2b
    3e36:	b8 23 11             	mov    ax,0x1123
    3e39:	33 db                	xor    bx,bx
    3e3b:	89 1e 2e 07          	mov    WORD PTR ds:0x72e,bx
    3e3f:	89 1e 0e 07          	mov    WORD PTR ds:0x70e,bx
    3e43:	55                   	push   bp
    3e44:	56                   	push   si
    3e45:	57                   	push   di
    3e46:	cd 10                	int    0x10
    3e48:	5f                   	pop    di
    3e49:	5e                   	pop    si
    3e4a:	5d                   	pop    bp
    3e4b:	e8 f3 e3             	call   0x2241
    3e4e:	c3                   	ret
    3e4f:	a3 32 02             	mov    ds:0x232,ax
    3e52:	50                   	push   ax
    3e53:	8a c4                	mov    al,ah
    3e55:	55                   	push   bp
    3e56:	56                   	push   si
    3e57:	57                   	push   di
    3e58:	b4 05                	mov    ah,0x5
    3e5a:	cd 10                	int    0x10
    3e5c:	5f                   	pop    di
    3e5d:	5e                   	pop    si
    3e5e:	5d                   	pop    bp
    3e5f:	58                   	pop    ax
    3e60:	98                   	cbw
    3e61:	f7 26 43 02          	mul    WORD PTR ds:0x243
    3e65:	03 06 3e 02          	add    ax,WORD PTR ds:0x23e
    3e69:	a3 0c 07             	mov    ds:0x70c,ax
    3e6c:	c3                   	ret
    3e6d:	83 f8 ff             	cmp    ax,0xffff
    3e70:	75 04                	jne    0x3e76
    3e72:	3b d0                	cmp    dx,ax
    3e74:	74 31                	je     0x3ea7
    3e76:	e8 41 00             	call   0x3eba
    3e79:	72 2c                	jb     0x3ea7
    3e7b:	32 ff                	xor    bh,bh
    3e7d:	88 87 d0 08          	mov    BYTE PTR [bx+0x8d0],al
    3e81:	88 a7 d8 08          	mov    BYTE PTR [bx+0x8d8],ah
    3e85:	8a f8                	mov    bh,al
    3e87:	8a c3                	mov    al,bl
    3e89:	04 08                	add    al,0x8
    3e8b:	50                   	push   ax
    3e8c:	32 c0                	xor    al,al
    3e8e:	55                   	push   bp
    3e8f:	56                   	push   si
    3e90:	57                   	push   di
    3e91:	b4 10                	mov    ah,0x10
    3e93:	cd 10                	int    0x10
    3e95:	5f                   	pop    di
    3e96:	5e                   	pop    si
    3e97:	5d                   	pop    bp
    3e98:	58                   	pop    ax
    3e99:	93                   	xchg   bx,ax
    3e9a:	32 c0                	xor    al,al
    3e9c:	55                   	push   bp
    3e9d:	56                   	push   si
    3e9e:	57                   	push   di
    3e9f:	b4 10                	mov    ah,0x10
    3ea1:	cd 10                	int    0x10
    3ea3:	5f                   	pop    di
    3ea4:	5e                   	pop    si
    3ea5:	5d                   	pop    bp
    3ea6:	f8                   	clc
    3ea7:	c3                   	ret
    3ea8:	00 00                	add    BYTE PTR [bx+si],al
    3eaa:	00 08                	add    BYTE PTR [bx+si],cl
    3eac:	00 18                	add    BYTE PTR [bx+si],bl
    3eae:	08 00                	or     BYTE PTR [bx+si],al
    3eb0:	08 08                	or     BYTE PTR [bx+si],cl
    3eb2:	08 18                	or     BYTE PTR [bx+si],bl
    3eb4:	18 00                	sbb    BYTE PTR [bx+si],al
    3eb6:	18 08                	sbb    BYTE PTR [bx+si],cl
    3eb8:	18 18                	sbb    BYTE PTR [bx+si],bl
    3eba:	3a 1e 40 02          	cmp    bl,BYTE PTR ds:0x240
    3ebe:	77 33                	ja     0x3ef3
    3ec0:	0a f2                	or     dh,dl
    3ec2:	0a f4                	or     dh,ah
    3ec4:	75 2d                	jne    0x3ef3
    3ec6:	3a 06 41 02          	cmp    al,BYTE PTR ds:0x241
    3eca:	77 27                	ja     0x3ef3
    3ecc:	80 fb 02             	cmp    bl,0x2
    3ecf:	72 03                	jb     0x3ed4
    3ed1:	80 c3 02             	add    bl,0x2
    3ed4:	57                   	push   di
    3ed5:	bf 28 2c             	mov    di,0x2c28
    3ed8:	32 e4                	xor    ah,ah
    3eda:	d0 e0                	shl    al,1
    3edc:	03 f8                	add    di,ax
    3ede:	2e 8b 05             	mov    ax,WORD PTR cs:[di]
    3ee1:	5f                   	pop    di
    3ee2:	f8                   	clc
    3ee3:	c3                   	ret
    3ee4:	e8 e1 12             	call   0x51c8
    3ee7:	72 0a                	jb     0x3ef3
    3ee9:	80 fb 02             	cmp    bl,0x2
    3eec:	72 03                	jb     0x3ef1
    3eee:	80 c3 02             	add    bl,0x2
    3ef1:	f8                   	clc
    3ef2:	c3                   	ret
    3ef3:	f9                   	stc
    3ef4:	c3                   	ret
    3ef5:	00 03                	add    BYTE PTR [bp+di],al
    3ef7:	0c 0f                	or     al,0xf
    3ef9:	50                   	push   ax
    3efa:	53                   	push   bx
    3efb:	3a 06 40 02          	cmp    al,BYTE PTR ds:0x240
    3eff:	76 03                	jbe    0x3f04
    3f01:	a0 40 02             	mov    al,ds:0x240
    3f04:	bb 75 2c             	mov    bx,0x2c75
    3f07:	2e d7                	xlat   BYTE PTR cs:[bx]
    3f09:	a2 09 07             	mov    ds:0x709,al
    3f0c:	f8                   	clc
    3f0d:	5b                   	pop    bx
    3f0e:	58                   	pop    ax
    3f0f:	c3                   	ret
    3f10:	52                   	push   dx
    3f11:	ba ce 03             	mov    dx,0x3ce
    3f14:	b0 07                	mov    al,0x7
    3f16:	ee                   	out    dx,al
    3f17:	42                   	inc    dx
    3f18:	b0 aa                	mov    al,0xaa
    3f1a:	f7 c6 01 00          	test   si,0x1
    3f1e:	75 02                	jne    0x3f22
    3f20:	d0 c8                	ror    al,1
    3f22:	ee                   	out    dx,al
    3f23:	26 8a 0c             	mov    cl,BYTE PTR es:[si]
    3f26:	22 cb                	and    cl,bl
    3f28:	32 cb                	xor    cl,bl
    3f2a:	75 27                	jne    0x3f53
    3f2c:	0a ff                	or     bh,bh
    3f2e:	74 21                	je     0x3f51
    3f30:	0b ff                	or     di,di
    3f32:	74 10                	je     0x3f44
    3f34:	4e                   	dec    si
    3f35:	d0 c8                	ror    al,1
    3f37:	ee                   	out    dx,al
    3f38:	26 8a 0c             	mov    cl,BYTE PTR es:[si]
    3f3b:	f6 d1                	not    cl
    3f3d:	0a c9                	or     cl,cl
    3f3f:	75 12                	jne    0x3f53
    3f41:	4f                   	dec    di
    3f42:	75 f0                	jne    0x3f34
    3f44:	4e                   	dec    si
    3f45:	d0 c8                	ror    al,1
    3f47:	ee                   	out    dx,al
    3f48:	26 8a 0c             	mov    cl,BYTE PTR es:[si]
    3f4b:	22 cf                	and    cl,bh
    3f4d:	32 cf                	xor    cl,bh
    3f4f:	75 02                	jne    0x3f53
    3f51:	32 c9                	xor    cl,cl
    3f53:	5a                   	pop    dx
    3f54:	c3                   	ret
    3f55:	52                   	push   dx
    3f56:	ba ce 03             	mov    dx,0x3ce
    3f59:	b0 07                	mov    al,0x7
    3f5b:	ee                   	out    dx,al
    3f5c:	42                   	inc    dx
    3f5d:	b0 aa                	mov    al,0xaa
    3f5f:	f7 c6 01 00          	test   si,0x1
    3f63:	75 02                	jne    0x3f67
    3f65:	d0 c8                	ror    al,1
    3f67:	ee                   	out    dx,al
    3f68:	26 8a 0c             	mov    cl,BYTE PTR es:[si]
    3f6b:	22 cb                	and    cl,bl
    3f6d:	32 cb                	xor    cl,bl
    3f6f:	75 23                	jne    0x3f94
    3f71:	0b ff                	or     di,di
    3f73:	74 10                	je     0x3f85
    3f75:	46                   	inc    si
    3f76:	d0 c8                	ror    al,1
    3f78:	ee                   	out    dx,al
    3f79:	26 8a 0c             	mov    cl,BYTE PTR es:[si]
    3f7c:	f6 d1                	not    cl
    3f7e:	0a c9                	or     cl,cl
    3f80:	75 12                	jne    0x3f94
    3f82:	4f                   	dec    di
    3f83:	75 f0                	jne    0x3f75
    3f85:	46                   	inc    si
    3f86:	d0 c8                	ror    al,1
    3f88:	ee                   	out    dx,al
    3f89:	26 8a 0c             	mov    cl,BYTE PTR es:[si]
    3f8c:	22 cf                	and    cl,bh
    3f8e:	32 cf                	xor    cl,bh
    3f90:	75 02                	jne    0x3f94
    3f92:	32 c9                	xor    cl,cl
    3f94:	5a                   	pop    dx
    3f95:	c3                   	ret
    3f96:	06                   	push   es
    3f97:	e8 af 0c             	call   0x4c49
    3f9a:	d0 c5                	rol    ch,1
    3f9c:	73 03                	jae    0x3fa1
    3f9e:	4e                   	dec    si
    3f9f:	78 06                	js     0x3fa7
    3fa1:	3b 36 2c 07          	cmp    si,WORD PTR ds:0x72c
    3fa5:	73 03                	jae    0x3faa
    3fa7:	e9 d3 00             	jmp    0x407d
    3faa:	75 09                	jne    0x3fb5
    3fac:	3a 2e 38 07          	cmp    ch,BYTE PTR ds:0x738
    3fb0:	76 03                	jbe    0x3fb5
    3fb2:	e9 c8 00             	jmp    0x407d
    3fb5:	8b fe                	mov    di,si
    3fb7:	8a dd                	mov    bl,ch
    3fb9:	bd ff ff             	mov    bp,0xffff
    3fbc:	32 e4                	xor    ah,ah
    3fbe:	b1 aa                	mov    cl,0xaa
    3fc0:	f7 c6 01 00          	test   si,0x1
    3fc4:	75 02                	jne    0x3fc8
    3fc6:	d0 c9                	ror    cl,1
    3fc8:	ba ce 03             	mov    dx,0x3ce
    3fcb:	b0 07                	mov    al,0x7
    3fcd:	ee                   	out    dx,al
    3fce:	42                   	inc    dx
    3fcf:	8a c1                	mov    al,cl
    3fd1:	ee                   	out    dx,al
    3fd2:	26 8a 05             	mov    al,BYTE PTR es:[di]
    3fd5:	84 c5                	test   ch,al
    3fd7:	74 07                	je     0x3fe0
    3fd9:	32 c9                	xor    cl,cl
    3fdb:	8a d9                	mov    bl,cl
    3fdd:	e9 9d 00             	jmp    0x407d
    3fe0:	3b 3e 2c 07          	cmp    di,WORD PTR ds:0x72c
    3fe4:	75 04                	jne    0x3fea
    3fe6:	8a 26 38 07          	mov    ah,BYTE PTR ds:0x738
    3fea:	84 c5                	test   ch,al
    3fec:	75 14                	jne    0x4002
    3fee:	84 e5                	test   ch,ah
    3ff0:	75 10                	jne    0x4002
    3ff2:	d0 c5                	rol    ch,1
    3ff4:	73 f4                	jae    0x3fea
    3ff6:	4f                   	dec    di
    3ff7:	45                   	inc    bp
    3ff8:	d0 c9                	ror    cl,1
    3ffa:	8a c1                	mov    al,cl
    3ffc:	ee                   	out    dx,al
    3ffd:	26 8a 05             	mov    al,BYTE PTR es:[di]
    4000:	eb de                	jmp    0x3fe0
    4002:	3b 36 2c 07          	cmp    si,WORD PTR ds:0x72c
    4006:	74 02                	je     0x400a
    4008:	32 e4                	xor    ah,ah
    400a:	8a eb                	mov    ch,bl
    400c:	b1 aa                	mov    cl,0xaa
    400e:	f7 c6 01 00          	test   si,0x1
    4012:	75 02                	jne    0x4016
    4014:	d0 c9                	ror    cl,1
    4016:	8a c1                	mov    al,cl
    4018:	ee                   	out    dx,al
    4019:	26 8a 04             	mov    al,BYTE PTR es:[si]
    401c:	33 d2                	xor    dx,dx
    401e:	e8 66 0d             	call   0x4d87
    4021:	8a df                	mov    bl,bh
    4023:	32 ff                	xor    bh,bh
    4025:	56                   	push   si
    4026:	45                   	inc    bp
    4027:	74 25                	je     0x404e
    4029:	4d                   	dec    bp
    402a:	52                   	push   dx
    402b:	ba cf 03             	mov    dx,0x3cf
    402e:	b1 aa                	mov    cl,0xaa
    4030:	f7 c7 01 00          	test   di,0x1
    4034:	75 02                	jne    0x4038
    4036:	d0 c9                	ror    cl,1
    4038:	8a c1                	mov    al,cl
    403a:	ee                   	out    dx,al
    403b:	5a                   	pop    dx
    403c:	26 8a 05             	mov    al,BYTE PTR es:[di]
    403f:	b5 01                	mov    ch,0x1
    4041:	3b 3e 2c 07          	cmp    di,WORD PTR ds:0x72c
    4045:	75 04                	jne    0x404b
    4047:	8a 26 38 07          	mov    ah,BYTE PTR ds:0x738
    404b:	e8 39 0d             	call   0x4d87
    404e:	89 3e 0a 07          	mov    WORD PTR ds:0x70a,di
    4052:	88 2e 08 07          	mov    BYTE PTR ds:0x708,ch
    4056:	57                   	push   di
    4057:	8b fd                	mov    di,bp
    4059:	80 3e 17 07 00       	cmp    BYTE PTR ds:0x717,0x0
    405e:	74 05                	je     0x4065
    4060:	e8 2d 0e             	call   0x4e90
    4063:	eb 06                	jmp    0x406b
    4065:	e8 ed 0c             	call   0x4d55
    4068:	e8 a5 fe             	call   0x3f10
    406b:	5e                   	pop    si
    406c:	5f                   	pop    di
    406d:	0a c9                	or     cl,cl
    406f:	74 09                	je     0x407a
    4071:	32 ed                	xor    ch,ch
    4073:	f6 d5                	not    ch
    4075:	fd                   	std
    4076:	e8 f5 0b             	call   0x4c6e
    4079:	fc                   	cld
    407a:	e8 cd 0c             	call   0x4d4a
    407d:	e8 c1 e1             	call   0x2241
    4080:	07                   	pop    es
    4081:	c3                   	ret
    4082:	06                   	push   es
    4083:	e8 c3 0b             	call   0x4c49
    4086:	8b da                	mov    bx,dx
    4088:	b1 aa                	mov    cl,0xaa
    408a:	f7 c6 01 00          	test   si,0x1
    408e:	75 02                	jne    0x4092
    4090:	d0 c9                	ror    cl,1
    4092:	ba ce 03             	mov    dx,0x3ce
    4095:	b0 07                	mov    al,0x7
    4097:	ee                   	out    dx,al
    4098:	42                   	inc    dx
    4099:	8a c1                	mov    al,cl
    409b:	ee                   	out    dx,al
    409c:	26 8a 04             	mov    al,BYTE PTR es:[si]
    409f:	32 e4                	xor    ah,ah
    40a1:	3b 36 30 07          	cmp    si,WORD PTR ds:0x730
    40a5:	75 04                	jne    0x40ab
    40a7:	8a 26 39 07          	mov    ah,BYTE PTR ds:0x739
    40ab:	84 c5                	test   ch,al
    40ad:	74 18                	je     0x40c7
    40af:	84 e5                	test   ch,ah
    40b1:	75 14                	jne    0x40c7
    40b3:	4b                   	dec    bx
    40b4:	74 11                	je     0x40c7
    40b6:	d0 cd                	ror    ch,1
    40b8:	73 f1                	jae    0x40ab
    40ba:	46                   	inc    si
    40bb:	d0 c9                	ror    cl,1
    40bd:	8a c1                	mov    al,cl
    40bf:	ee                   	out    dx,al
    40c0:	26 8a 04             	mov    al,BYTE PTR es:[si]
    40c3:	b5 80                	mov    ch,0x80
    40c5:	eb da                	jmp    0x40a1
    40c7:	8b d3                	mov    dx,bx
    40c9:	84 c5                	test   ch,al
    40cb:	74 08                	je     0x40d5
    40cd:	33 d2                	xor    dx,dx
    40cf:	8b da                	mov    bx,dx
    40d1:	32 c9                	xor    cl,cl
    40d3:	eb 7b                	jmp    0x4150
    40d5:	52                   	push   dx
    40d6:	33 d2                	xor    dx,dx
    40d8:	89 36 18 07          	mov    WORD PTR ds:0x718,si
    40dc:	56                   	push   si
    40dd:	88 2e 1a 07          	mov    BYTE PTR ds:0x71a,ch
    40e1:	e8 89 0c             	call   0x4d6d
    40e4:	8a df                	mov    bl,bh
    40e6:	32 ff                	xor    bh,bh
    40e8:	33 ed                	xor    bp,bp
    40ea:	8b 3e 30 07          	mov    di,WORD PTR ds:0x730
    40ee:	2b fe                	sub    di,si
    40f0:	f6 c3 01             	test   bl,0x1
    40f3:	74 2a                	je     0x411f
    40f5:	0b ff                	or     di,di
    40f7:	74 26                	je     0x411f
    40f9:	4d                   	dec    bp
    40fa:	b5 80                	mov    ch,0x80
    40fc:	52                   	push   dx
    40fd:	ba cf 03             	mov    dx,0x3cf
    4100:	45                   	inc    bp
    4101:	46                   	inc    si
    4102:	d0 c9                	ror    cl,1
    4104:	8a c1                	mov    al,cl
    4106:	ee                   	out    dx,al
    4107:	26 8a 04             	mov    al,BYTE PTR es:[si]
    410a:	0a c0                	or     al,al
    410c:	75 03                	jne    0x4111
    410e:	4f                   	dec    di
    410f:	75 ef                	jne    0x4100
    4111:	3b 36 30 07          	cmp    si,WORD PTR ds:0x730
    4115:	75 04                	jne    0x411b
    4117:	8a 26 39 07          	mov    ah,BYTE PTR ds:0x739
    411b:	5a                   	pop    dx
    411c:	e8 4e 0c             	call   0x4d6d
    411f:	89 36 0a 07          	mov    WORD PTR ds:0x70a,si
    4123:	88 2e 08 07          	mov    BYTE PTR ds:0x708,ch
    4127:	5f                   	pop    di
    4128:	57                   	push   di
    4129:	56                   	push   si
    412a:	8b f7                	mov    si,di
    412c:	8b fd                	mov    di,bp
    412e:	80 3e 17 07 00       	cmp    BYTE PTR ds:0x717,0x0
    4133:	74 05                	je     0x413a
    4135:	e8 a4 0c             	call   0x4ddc
    4138:	eb 06                	jmp    0x4140
    413a:	e8 18 0c             	call   0x4d55
    413d:	e8 15 fe             	call   0x3f55
    4140:	5e                   	pop    si
    4141:	5f                   	pop    di
    4142:	0a c9                	or     cl,cl
    4144:	74 06                	je     0x414c
    4146:	32 ed                	xor    ch,ch
    4148:	fc                   	cld
    4149:	e8 22 0b             	call   0x4c6e
    414c:	e8 fb 0b             	call   0x4d4a
    414f:	5a                   	pop    dx
    4150:	e8 ee e0             	call   0x2241
    4153:	33 ff                	xor    di,di
    4155:	8b 36 18 07          	mov    si,WORD PTR ds:0x718
    4159:	a0 1a 07             	mov    al,ds:0x71a
    415c:	07                   	pop    es
    415d:	c3                   	ret
    415e:	b0 04                	mov    al,0x4
    4160:	ee                   	out    dx,al
    4161:	42                   	inc    dx
    4162:	32 c0                	xor    al,al
    4164:	d1 cf                	ror    di,1
    4166:	36 12 06 a3 08       	adc    al,BYTE PTR ss:0x8a3
    416b:	d1 c7                	rol    di,1
    416d:	ee                   	out    dx,al
    416e:	4a                   	dec    dx
    416f:	ac                   	lods   al,BYTE PTR ds:[si]
    4170:	c3                   	ret
    4171:	ba ce 03             	mov    dx,0x3ce
    4174:	d0 e7                	shl    bh,1
    4176:	36 88 3e a3 08       	mov    BYTE PTR ss:0x8a3,bh
    417b:	e8 e0 ff             	call   0x415e
    417e:	8a e0                	mov    ah,al
    4180:	e8 db ff             	call   0x415e
    4183:	8a f8                	mov    bh,al
    4185:	d3 c0                	rol    ax,cl
    4187:	83 ed 08             	sub    bp,0x8
    418a:	76 0d                	jbe    0x4199
    418c:	26 88 25             	mov    BYTE PTR es:[di],ah
    418f:	47                   	inc    di
    4190:	8a e7                	mov    ah,bh
    4192:	75 ec                	jne    0x4180
    4194:	e8 8f e0             	call   0x2226
    4197:	eb e7                	jmp    0x4180
    4199:	22 e5                	and    ah,ch
    419b:	26 88 25             	mov    BYTE PTR es:[di],ah
    419e:	47                   	inc    di
    419f:	75 03                	jne    0x41a4
    41a1:	e8 82 e0             	call   0x2226
    41a4:	c3                   	ret
    41a5:	50                   	push   ax
    41a6:	52                   	push   dx
    41a7:	50                   	push   ax
    41a8:	ba ce 03             	mov    dx,0x3ce
    41ab:	b0 04                	mov    al,0x4
    41ad:	ee                   	out    dx,al
    41ae:	42                   	inc    dx
    41af:	32 c0                	xor    al,al
    41b1:	d1 cf                	ror    di,1
    41b3:	36 12 06 a3 08       	adc    al,BYTE PTR ss:0x8a3
    41b8:	d1 c7                	rol    di,1
    41ba:	ee                   	out    dx,al
    41bb:	ba c4 03             	mov    dx,0x3c4
    41be:	b0 02                	mov    al,0x2
    41c0:	ee                   	out    dx,al
    41c1:	42                   	inc    dx
    41c2:	36 a0 1b 07          	mov    al,ss:0x71b
    41c6:	36 22 06 a2 08       	and    al,BYTE PTR ss:0x8a2
    41cb:	24 0f                	and    al,0xf
    41cd:	ee                   	out    dx,al
    41ce:	36 d0 06 a2 08       	rol    BYTE PTR ss:0x8a2,1
    41d3:	58                   	pop    ax
    41d4:	36 ff 16 99 02       	call   WORD PTR ss:0x299
    41d9:	5a                   	pop    dx
    41da:	58                   	pop    ax
    41db:	c3                   	ret
    41dc:	36 d0 06 1b 07       	rol    BYTE PTR ss:0x71b,1
    41e1:	36 d0 06 1b 07       	rol    BYTE PTR ss:0x71b,1
    41e6:	36 c6 06 a2 08 55    	mov    BYTE PTR ss:0x8a2,0x55
    41ec:	f7 c7 01 00          	test   di,0x1
    41f0:	74 05                	je     0x41f7
    41f2:	36 d0 06 a2 08       	rol    BYTE PTR ss:0x8a2,1
    41f7:	d0 e7                	shl    bh,1
    41f9:	36 88 3e a3 08       	mov    BYTE PTR ss:0x8a3,bh
    41fe:	52                   	push   dx
    41ff:	8a e6                	mov    ah,dh
    4201:	ba ce 03             	mov    dx,0x3ce
    4204:	b0 08                	mov    al,0x8
    4206:	e8 31 e0             	call   0x223a
    4209:	5a                   	pop    dx
    420a:	8a 24                	mov    ah,BYTE PTR [si]
    420c:	46                   	inc    si
    420d:	75 03                	jne    0x4212
    420f:	e8 0a e0             	call   0x221c
    4212:	d3 c8                	ror    ax,cl
    4214:	03 e9                	add    bp,cx
    4216:	83 ed 08             	sub    bp,0x8
    4219:	76 2f                	jbe    0x424a
    421b:	e8 87 ff             	call   0x41a5
    421e:	b6 ff                	mov    dh,0xff
    4220:	50                   	push   ax
    4221:	52                   	push   dx
    4222:	8a e6                	mov    ah,dh
    4224:	ba ce 03             	mov    dx,0x3ce
    4227:	b0 08                	mov    al,0x8
    4229:	e8 0e e0             	call   0x223a
    422c:	5a                   	pop    dx
    422d:	58                   	pop    ax
    422e:	eb 03                	jmp    0x4233
    4230:	e8 72 ff             	call   0x41a5
    4233:	d3 c0                	rol    ax,cl
    4235:	86 e0                	xchg   al,ah
    4237:	3b cd                	cmp    cx,bp
    4239:	73 08                	jae    0x4243
    423b:	8a 24                	mov    ah,BYTE PTR [si]
    423d:	46                   	inc    si
    423e:	75 03                	jne    0x4243
    4240:	e8 d9 df             	call   0x221c
    4243:	d3 c8                	ror    ax,cl
    4245:	83 ed 08             	sub    bp,0x8
    4248:	77 e6                	ja     0x4230
    424a:	50                   	push   ax
    424b:	22 f2                	and    dh,dl
    424d:	8a e6                	mov    ah,dh
    424f:	ba ce 03             	mov    dx,0x3ce
    4252:	b0 08                	mov    al,0x8
    4254:	e8 e3 df             	call   0x223a
    4257:	58                   	pop    ax
    4258:	e8 4a ff             	call   0x41a5
    425b:	c3                   	ret
    425c:	00 3f                	add    BYTE PTR [bx],bh
    425e:	00 00                	add    BYTE PTR [bx+si],al
    4260:	00 3f                	add    BYTE PTR [bx],bh
    4262:	3f                   	aas
    4263:	3f                   	aas
    4264:	50                   	push   ax
    4265:	f6 d8                	neg    al
    4267:	1a c0                	sbb    al,al
    4269:	a2 09 07             	mov    ds:0x709,al
    426c:	f8                   	clc
    426d:	58                   	pop    ax
    426e:	c3                   	ret
    426f:	a3 32 02             	mov    ds:0x232,ax
    4272:	a1 3e 02             	mov    ax,ds:0x23e
    4275:	a3 0c 07             	mov    ds:0x70c,ax
    4278:	c3                   	ret
    4279:	33 c0                	xor    ax,ax
    427b:	d1 ea                	shr    dx,1
    427d:	d1 d8                	rcr    ax,1
    427f:	d1 e8                	shr    ax,1
    4281:	d1 e8                	shr    ax,1
    4283:	8b da                	mov    bx,dx
    4285:	d1 e2                	shl    dx,1
    4287:	d1 e2                	shl    dx,1
    4289:	03 d3                	add    dx,bx
    428b:	d1 e2                	shl    dx,1
    428d:	d1 e2                	shl    dx,1
    428f:	d1 e2                	shl    dx,1
    4291:	d1 e2                	shl    dx,1
    4293:	03 d0                	add    dx,ax
    4295:	8b c1                	mov    ax,cx
    4297:	d1 e8                	shr    ax,1
    4299:	d1 e8                	shr    ax,1
    429b:	d1 e8                	shr    ax,1
    429d:	03 d0                	add    dx,ax
    429f:	89 16 0a 07          	mov    WORD PTR ds:0x70a,dx
    42a3:	80 e1 07             	and    cl,0x7
    42a6:	b5 80                	mov    ch,0x80
    42a8:	d2 ed                	shr    ch,cl
    42aa:	88 2e 08 07          	mov    BYTE PTR ds:0x708,ch
    42ae:	c3                   	ret
    42af:	06                   	push   es
    42b0:	a0 08 07             	mov    al,ds:0x708
    42b3:	c4 1e 0a 07          	les    bx,DWORD PTR ds:0x70a
    42b7:	8a 0e 5c 02          	mov    cl,BYTE PTR ds:0x25c
    42bb:	26 8a 27             	mov    ah,BYTE PTR es:[bx]
    42be:	22 e0                	and    ah,al
    42c0:	d3 e8                	shr    ax,cl
    42c2:	73 fc                	jae    0x42c0
    42c4:	d3 e0                	shl    ax,cl
    42c6:	8a c4                	mov    al,ah
    42c8:	07                   	pop    es
    42c9:	c3                   	ret
    42ca:	1e                   	push   ds
    42cb:	8b 0e 08 07          	mov    cx,WORD PTR ds:0x708
    42cf:	c5 1e 0a 07          	lds    bx,DWORD PTR ds:0x70a
    42d3:	32 2f                	xor    ch,BYTE PTR [bx]
    42d5:	22 e9                	and    ch,cl
    42d7:	30 2f                	xor    BYTE PTR [bx],ch
    42d9:	1f                   	pop    ds
    42da:	c3                   	ret
    42db:	c6 06 cf 07 01       	mov    BYTE PTR ds:0x7cf,0x1
    42e0:	8b 0e 08 07          	mov    cx,WORD PTR ds:0x708
    42e4:	8b 1e 0a 07          	mov    bx,WORD PTR ds:0x70a
    42e8:	26 32 2f             	xor    ch,BYTE PTR es:[bx]
    42eb:	22 e9                	and    ch,cl
    42ed:	26 30 2f             	xor    BYTE PTR es:[bx],ch
    42f0:	c3                   	ret
    42f1:	8e 06 0c 07          	mov    es,WORD PTR ds:0x70c
    42f5:	c3                   	ret
    42f6:	ac                   	lods   al,BYTE PTR ds:[si]
    42f7:	30 a1 30 b3          	xor    BYTE PTR [bx+di-0x4cd0],ah
    42fb:	30 b5 30 b8          	xor    BYTE PTR [di-0x47d0],dh
    42ff:	30 0b                	xor    BYTE PTR [bp+di],cl
    4301:	31 06 31 10          	xor    WORD PTR ds:0x1031,ax
    4305:	31 12                	xor    WORD PTR [bp+si],dx
    4307:	31 17                	xor    WORD PTR [bx],dx
    4309:	31 32                	xor    WORD PTR [bp+si],si
    430b:	e4 d1                	in     al,0xd1
    430d:	e0 8b                	loopne 0x429a
    430f:	d8 2e 8b 87          	fsubr  DWORD PTR ds:0x878b
    4313:	76 30                	jbe    0x4345
    4315:	a3 99 02             	mov    ds:0x299,ax
    4318:	2e 8b 87 80 30       	mov    ax,WORD PTR cs:[bx+0x3080]
    431d:	a3 ad 08             	mov    ds:0x8ad,ax
    4320:	c3                   	ret
    4321:	f6 d6                	not    dh
    4323:	0a e6                	or     ah,dh
    4325:	f6 d6                	not    dh
    4327:	26 20 25             	and    BYTE PTR es:[di],ah
    432a:	47                   	inc    di
    432b:	c3                   	ret
    432c:	22 e6                	and    ah,dh
    432e:	26 08 25             	or     BYTE PTR es:[di],ah
    4331:	47                   	inc    di
    4332:	c3                   	ret
    4333:	f6 d4                	not    ah
    4335:	26 32 25             	xor    ah,BYTE PTR es:[di]
    4338:	22 e6                	and    ah,dh
    433a:	26 30 25             	xor    BYTE PTR es:[di],ah
    433d:	47                   	inc    di
    433e:	c3                   	ret
    433f:	8a 24                	mov    ah,BYTE PTR [si]
    4341:	46                   	inc    si
    4342:	ac                   	lods   al,BYTE PTR ds:[si]
    4343:	8a f8                	mov    bh,al
    4345:	d3 c0                	rol    ax,cl
    4347:	83 ed 08             	sub    bp,0x8
    434a:	76 0d                	jbe    0x4359
    434c:	26 88 25             	mov    BYTE PTR es:[di],ah
    434f:	47                   	inc    di
    4350:	8a e7                	mov    ah,bh
    4352:	75 ee                	jne    0x4342
    4354:	e8 cf de             	call   0x2226
    4357:	eb e9                	jmp    0x4342
    4359:	22 e5                	and    ah,ch
    435b:	26 88 25             	mov    BYTE PTR es:[di],ah
    435e:	47                   	inc    di
    435f:	75 03                	jne    0x4364
    4361:	e8 c2 de             	call   0x2226
    4364:	c3                   	ret
    4365:	8a 24                	mov    ah,BYTE PTR [si]
    4367:	46                   	inc    si
    4368:	75 03                	jne    0x436d
    436a:	e8 af de             	call   0x221c
    436d:	d3 c8                	ror    ax,cl
    436f:	03 e9                	add    bp,cx
    4371:	83 ed 08             	sub    bp,0x8
    4374:	76 44                	jbe    0x43ba
    4376:	36 ff 16 99 02       	call   WORD PTR ss:0x299
    437b:	b6 ff                	mov    dh,0xff
    437d:	36 8b 1e ad 08       	mov    bx,WORD PTR ss:0x8ad
    4382:	eb 17                	jmp    0x439b
    4384:	ff e3                	jmp    bx
    4386:	26 20 25             	and    BYTE PTR es:[di],ah
    4389:	eb 0f                	jmp    0x439a
    438b:	26 08 25             	or     BYTE PTR es:[di],ah
    438e:	eb 0a                	jmp    0x439a
    4390:	f6 d4                	not    ah
    4392:	26 88 25             	mov    BYTE PTR es:[di],ah
    4395:	eb 03                	jmp    0x439a
    4397:	26 30 25             	xor    BYTE PTR es:[di],ah
    439a:	47                   	inc    di
    439b:	d3 c0                	rol    ax,cl
    439d:	ac                   	lods   al,BYTE PTR ds:[si]
    439e:	0b f6                	or     si,si
    43a0:	74 20                	je     0x43c2
    43a2:	86 e0                	xchg   al,ah
    43a4:	d3 c8                	ror    ax,cl
    43a6:	83 ed 08             	sub    bp,0x8
    43a9:	77 d9                	ja     0x4384
    43ab:	83 c5 08             	add    bp,0x8
    43ae:	3b cd                	cmp    cx,bp
    43b0:	72 08                	jb     0x43ba
    43b2:	0b f6                	or     si,si
    43b4:	75 03                	jne    0x43b9
    43b6:	e8 77 de             	call   0x2230
    43b9:	4e                   	dec    si
    43ba:	22 f2                	and    dh,dl
    43bc:	36 ff 16 99 02       	call   WORD PTR ss:0x299
    43c1:	c3                   	ret
    43c2:	e8 57 de             	call   0x221c
    43c5:	eb db                	jmp    0x43a2
    43c7:	57                   	push   di
    43c8:	06                   	push   es
    43c9:	c6 06 cf 07 01       	mov    BYTE PTR ds:0x7cf,0x1
    43ce:	c4 3e 0a 07          	les    di,DWORD PTR ds:0x70a
    43d2:	8b 16 08 07          	mov    dx,WORD PTR ds:0x708
    43d6:	0a d2                	or     dl,dl
    43d8:	78 24                	js     0x43fe
    43da:	32 e4                	xor    ah,ah
    43dc:	8a 0e 5c 02          	mov    cl,BYTE PTR ds:0x25c
    43e0:	0a e2                	or     ah,dl
    43e2:	4b                   	dec    bx
    43e3:	74 71                	je     0x4456
    43e5:	d2 ca                	ror    dl,cl
    43e7:	73 f7                	jae    0x43e0
    43e9:	80 3e 17 07 00       	cmp    BYTE PTR ds:0x717,0x0
    43ee:	74 03                	je     0x43f3
    43f0:	e8 78 00             	call   0x446b
    43f3:	8a c6                	mov    al,dh
    43f5:	26 32 05             	xor    al,BYTE PTR es:[di]
    43f8:	22 c4                	and    al,ah
    43fa:	26 30 05             	xor    BYTE PTR es:[di],al
    43fd:	47                   	inc    di
    43fe:	8b c3                	mov    ax,bx
    4400:	8a 0e 64 02          	mov    cl,BYTE PTR ds:0x264
    4404:	d3 e8                	shr    ax,cl
    4406:	74 46                	je     0x444e
    4408:	91                   	xchg   cx,ax
    4409:	80 3e 17 07 00       	cmp    BYTE PTR ds:0x717,0x0
    440e:	74 3a                	je     0x444a
    4410:	53                   	push   bx
    4411:	32 ff                	xor    bh,bh
    4413:	8a 1e 87 08          	mov    bl,BYTE PTR ds:0x887
    4417:	80 3e 5c 02 02       	cmp    BYTE PTR ds:0x25c,0x2
    441c:	75 1a                	jne    0x4438
    441e:	8b c7                	mov    ax,di
    4420:	d1 c8                	ror    ax,1
    4422:	d1 d3                	rcl    bx,1
    4424:	8a c6                	mov    al,dh
    4426:	26 32 05             	xor    al,BYTE PTR es:[di]
    4429:	22 87 bf 07          	and    al,BYTE PTR [bx+0x7bf]
    442d:	26 30 05             	xor    BYTE PTR es:[di],al
    4430:	47                   	inc    di
    4431:	d1 cb                	ror    bx,1
    4433:	e2 e9                	loop   0x441e
    4435:	5b                   	pop    bx
    4436:	eb 16                	jmp    0x444e
    4438:	8a c6                	mov    al,dh
    443a:	26 32 05             	xor    al,BYTE PTR es:[di]
    443d:	22 87 bf 07          	and    al,BYTE PTR [bx+0x7bf]
    4441:	26 30 05             	xor    BYTE PTR es:[di],al
    4444:	47                   	inc    di
    4445:	e2 f1                	loop   0x4438
    4447:	5b                   	pop    bx
    4448:	eb 04                	jmp    0x444e
    444a:	8a c6                	mov    al,dh
    444c:	f3 aa                	rep stos BYTE PTR es:[di],al
    444e:	23 1e 65 02          	and    bx,WORD PTR ds:0x265
    4452:	74 14                	je     0x4468
    4454:	eb 84                	jmp    0x43da
    4456:	80 3e 17 07 00       	cmp    BYTE PTR ds:0x717,0x0
    445b:	74 03                	je     0x4460
    445d:	e8 0b 00             	call   0x446b
    4460:	26 32 35             	xor    dh,BYTE PTR es:[di]
    4463:	22 f4                	and    dh,ah
    4465:	26 30 35             	xor    BYTE PTR es:[di],dh
    4468:	07                   	pop    es
    4469:	5f                   	pop    di
    446a:	c3                   	ret
    446b:	53                   	push   bx
    446c:	32 ff                	xor    bh,bh
    446e:	8a 1e 87 08          	mov    bl,BYTE PTR ds:0x887
    4472:	80 3e 5c 02 02       	cmp    BYTE PTR ds:0x25c,0x2
    4477:	75 06                	jne    0x447f
    4479:	57                   	push   di
    447a:	d1 cf                	ror    di,1
    447c:	d1 d3                	rcl    bx,1
    447e:	5f                   	pop    di
    447f:	22 a7 bf 07          	and    ah,BYTE PTR [bx+0x7bf]
    4483:	5b                   	pop    bx
    4484:	c3                   	ret
    4485:	88 1e 09 07          	mov    BYTE PTR ds:0x709,bl
    4489:	c3                   	ret
    448a:	c4 3e 0a 07          	les    di,DWORD PTR ds:0x70a
    448e:	8a 0e 5c 02          	mov    cl,BYTE PTR ds:0x25c
    4492:	8a 2e 08 07          	mov    ch,BYTE PTR ds:0x708
    4496:	8a 16 16 07          	mov    dl,BYTE PTR ds:0x716
    449a:	8a 36 09 07          	mov    dh,BYTE PTR ds:0x709
    449e:	b4 ff                	mov    ah,0xff
    44a0:	8a fc                	mov    bh,ah
    44a2:	84 26 17 07          	test   BYTE PTR ds:0x717,ah
    44a6:	74 20                	je     0x44c8
    44a8:	32 ff                	xor    bh,bh
    44aa:	33 f6                	xor    si,si
    44ac:	8a 1e 87 08          	mov    bl,BYTE PTR ds:0x887
    44b0:	80 3e 5c 02 02       	cmp    BYTE PTR ds:0x25c,0x2
    44b5:	75 03                	jne    0x44ba
    44b7:	46                   	inc    si
    44b8:	d1 e3                	shl    bx,1
    44ba:	8a a7 bf 07          	mov    ah,BYTE PTR [bx+0x7bf]
    44be:	8a b8 bf 07          	mov    bh,BYTE PTR [bx+si+0x7bf]
    44c2:	85 fe                	test   si,di
    44c4:	74 02                	je     0x44c8
    44c6:	86 e7                	xchg   bh,ah
    44c8:	26 8a 1d             	mov    bl,BYTE PTR es:[di]
    44cb:	33 f6                	xor    si,si
    44cd:	c3                   	ret
    44ce:	8a c3                	mov    al,bl
    44d0:	32 c2                	xor    al,dl
    44d2:	22 c5                	and    al,ch
    44d4:	74 0b                	je     0x44e1
    44d6:	8a c3                	mov    al,bl
    44d8:	32 c6                	xor    al,dh
    44da:	22 c5                	and    al,ch
    44dc:	22 c4                	and    al,ah
    44de:	0b f0                	or     si,ax
    44e0:	45                   	inc    bp
    44e1:	c3                   	ret
    44e2:	52                   	push   dx
    44e3:	56                   	push   si
    44e4:	57                   	push   di
    44e5:	06                   	push   es
    44e6:	55                   	push   bp
    44e7:	e8 a0 ff             	call   0x448a
    44ea:	8b ee                	mov    bp,si
    44ec:	3b 3e 2c 07          	cmp    di,WORD PTR ds:0x72c
    44f0:	74 5d                	je     0x454f
    44f2:	d2 c5                	rol    ch,cl
    44f4:	72 09                	jb     0x44ff
    44f6:	e8 d5 ff             	call   0x44ce
    44f9:	74 2e                	je     0x4529
    44fb:	d2 c5                	rol    ch,cl
    44fd:	eb f5                	jmp    0x44f4
    44ff:	83 ef 01             	sub    di,0x1
    4502:	72 2b                	jb     0x452f
    4504:	86 e7                	xchg   bh,ah
    4506:	26 8a 1d             	mov    bl,BYTE PTR es:[di]
    4509:	3b 3e 2c 07          	cmp    di,WORD PTR ds:0x72c
    450d:	74 27                	je     0x4536
    450f:	8a c3                	mov    al,bl
    4511:	32 c2                	xor    al,dl
    4513:	84 c5                	test   ch,al
    4515:	74 1f                	je     0x4536
    4517:	d2 c5                	rol    ch,cl
    4519:	73 f8                	jae    0x4513
    451b:	8a c3                	mov    al,bl
    451d:	32 c6                	xor    al,dh
    451f:	22 c4                	and    al,ah
    4521:	0b f0                	or     si,ax
    4523:	03 2e 62 02          	add    bp,WORD PTR ds:0x262
    4527:	eb d6                	jmp    0x44ff
    4529:	d2 cd                	ror    ch,cl
    452b:	73 2e                	jae    0x455b
    452d:	eb 04                	jmp    0x4533
    452f:	8a 2e 60 02          	mov    ch,BYTE PTR ds:0x260
    4533:	47                   	inc    di
    4534:	eb 25                	jmp    0x455b
    4536:	8a 0e 5c 02          	mov    cl,BYTE PTR ds:0x25c
    453a:	8a 2e 61 02          	mov    ch,BYTE PTR ds:0x261
    453e:	e8 8d ff             	call   0x44ce
    4541:	74 e6                	je     0x4529
    4543:	d2 c5                	rol    ch,cl
    4545:	72 12                	jb     0x4559
    4547:	3a 2e 38 07          	cmp    ch,BYTE PTR ds:0x738
    454b:	77 dc                	ja     0x4529
    454d:	eb ef                	jmp    0x453e
    454f:	d2 c5                	rol    ch,cl
    4551:	72 06                	jb     0x4559
    4553:	3a 2e 38 07          	cmp    ch,BYTE PTR ds:0x738
    4557:	76 e5                	jbe    0x453e
    4559:	d2 cd                	ror    ch,cl
    455b:	8b dd                	mov    bx,bp
    455d:	0b db                	or     bx,bx
    455f:	74 0b                	je     0x456c
    4561:	89 3e 0a 07          	mov    WORD PTR ds:0x70a,di
    4565:	88 2e 08 07          	mov    BYTE PTR ds:0x708,ch
    4569:	e8 5b fe             	call   0x43c7
    456c:	8b dd                	mov    bx,bp
    456e:	8b ce                	mov    cx,si
    4570:	5d                   	pop    bp
    4571:	07                   	pop    es
    4572:	5f                   	pop    di
    4573:	5e                   	pop    si
    4574:	5a                   	pop    dx
    4575:	c3                   	ret
    4576:	06                   	push   es
    4577:	55                   	push   bp
    4578:	8b ea                	mov    bp,dx
    457a:	e8 0d ff             	call   0x448a
    457d:	8a c3                	mov    al,bl
    457f:	32 c2                	xor    al,dl
    4581:	84 c5                	test   ch,al
    4583:	75 1e                	jne    0x45a3
    4585:	4d                   	dec    bp
    4586:	74 18                	je     0x45a0
    4588:	d2 cd                	ror    ch,cl
    458a:	73 f5                	jae    0x4581
    458c:	47                   	inc    di
    458d:	86 e7                	xchg   bh,ah
    458f:	26 8a 1d             	mov    bl,BYTE PTR es:[di]
    4592:	3b 3e 30 07          	cmp    di,WORD PTR ds:0x730
    4596:	75 e5                	jne    0x457d
    4598:	3a 2e 39 07          	cmp    ch,BYTE PTR ds:0x739
    459c:	73 df                	jae    0x457d
    459e:	33 ed                	xor    bp,bp
    45a0:	e9 c6 00             	jmp    0x4669
    45a3:	89 3e aa 08          	mov    WORD PTR ds:0x8aa,di
    45a7:	88 2e ac 08          	mov    BYTE PTR ds:0x8ac,ch
    45ab:	89 3e 0a 07          	mov    WORD PTR ds:0x70a,di
    45af:	88 2e 08 07          	mov    BYTE PTR ds:0x708,ch
    45b3:	55                   	push   bp
    45b4:	33 ed                	xor    bp,bp
    45b6:	f6 c5 80             	test   ch,0x80
    45b9:	75 1c                	jne    0x45d7
    45bb:	e8 10 ff             	call   0x44ce
    45be:	74 70                	je     0x4630
    45c0:	3b 3e 30 07          	cmp    di,WORD PTR ds:0x730
    45c4:	75 0c                	jne    0x45d2
    45c6:	3a 2e 39 07          	cmp    ch,BYTE PTR ds:0x739
    45ca:	74 64                	je     0x4630
    45cc:	77 04                	ja     0x45d2
    45ce:	33 ed                	xor    bp,bp
    45d0:	eb 5e                	jmp    0x4630
    45d2:	d2 cd                	ror    ch,cl
    45d4:	73 e5                	jae    0x45bb
    45d6:	47                   	inc    di
    45d7:	80 3e 5c 02 02       	cmp    BYTE PTR ds:0x25c,0x2
    45dc:	74 1d                	je     0x45fb
    45de:	26 8a 1d             	mov    bl,BYTE PTR es:[di]
    45e1:	39 3e 30 07          	cmp    WORD PTR ds:0x730,di
    45e5:	76 40                	jbe    0x4627
    45e7:	8a c3                	mov    al,bl
    45e9:	f6 d0                	not    al
    45eb:	32 c2                	xor    al,dl
    45ed:	75 cc                	jne    0x45bb
    45ef:	32 de                	xor    bl,dh
    45f1:	22 dc                	and    bl,ah
    45f3:	0b f3                	or     si,bx
    45f5:	83 c5 08             	add    bp,0x8
    45f8:	47                   	inc    di
    45f9:	eb e3                	jmp    0x45de
    45fb:	86 e7                	xchg   bh,ah
    45fd:	26 8a 1d             	mov    bl,BYTE PTR es:[di]
    4600:	39 3e 30 07          	cmp    WORD PTR ds:0x730,di
    4604:	76 21                	jbe    0x4627
    4606:	8a c3                	mov    al,bl
    4608:	f6 d0                	not    al
    460a:	32 c2                	xor    al,dl
    460c:	53                   	push   bx
    460d:	8a f8                	mov    bh,al
    460f:	d0 ef                	shr    bh,1
    4611:	80 e7 55             	and    bh,0x55
    4614:	22 f8                	and    bh,al
    4616:	5b                   	pop    bx
    4617:	75 a2                	jne    0x45bb
    4619:	32 de                	xor    bl,dh
    461b:	22 dc                	and    bl,ah
    461d:	86 e7                	xchg   bh,ah
    461f:	0b f3                	or     si,bx
    4621:	83 c5 04             	add    bp,0x4
    4624:	47                   	inc    di
    4625:	eb d6                	jmp    0x45fd
    4627:	74 09                	je     0x4632
    4629:	8a 0e 5c 02          	mov    cl,BYTE PTR ds:0x25c
    462d:	d2 c5                	rol    ch,cl
    462f:	47                   	inc    di
    4630:	eb 1d                	jmp    0x464f
    4632:	8a 2e 60 02          	mov    ch,BYTE PTR ds:0x260
    4636:	e8 95 fe             	call   0x44ce
    4639:	74 14                	je     0x464f
    463b:	d2 cd                	ror    ch,cl
    463d:	72 0e                	jb     0x464d
    463f:	3b 3e 30 07          	cmp    di,WORD PTR ds:0x730
    4643:	75 f1                	jne    0x4636
    4645:	3a 2e 39 07          	cmp    ch,BYTE PTR ds:0x739
    4649:	72 02                	jb     0x464d
    464b:	eb e9                	jmp    0x4636
    464d:	d2 c5                	rol    ch,cl
    464f:	51                   	push   cx
    4650:	8b dd                	mov    bx,bp
    4652:	0b db                	or     bx,bx
    4654:	74 03                	je     0x4659
    4656:	e8 6e fd             	call   0x43c7
    4659:	8b dd                	mov    bx,bp
    465b:	59                   	pop    cx
    465c:	89 3e 0a 07          	mov    WORD PTR ds:0x70a,di
    4660:	88 2e 08 07          	mov    BYTE PTR ds:0x708,ch
    4664:	5a                   	pop    dx
    4665:	8b ce                	mov    cx,si
    4667:	eb 0e                	jmp    0x4677
    4669:	8b dd                	mov    bx,bp
    466b:	8b d5                	mov    dx,bp
    466d:	8a cb                	mov    cl,bl
    466f:	89 3e 0a 07          	mov    WORD PTR ds:0x70a,di
    4673:	88 2e 08 07          	mov    BYTE PTR ds:0x708,ch
    4677:	33 ff                	xor    di,di
    4679:	8b 36 aa 08          	mov    si,WORD PTR ds:0x8aa
    467d:	a0 ac 08             	mov    al,ds:0x8ac
    4680:	5d                   	pop    bp
    4681:	07                   	pop    es
    4682:	c3                   	ret
    4683:	0b d2                	or     dx,dx
    4685:	8b 16 a4 08          	mov    dx,WORD PTR ds:0x8a4
    4689:	78 04                	js     0x468f
    468b:	8b 16 a6 08          	mov    dx,WORD PTR ds:0x8a6
    468f:	c3                   	ret
    4690:	e8 f0 ff             	call   0x4683
    4693:	87 d9                	xchg   cx,bx
    4695:	8a 0e 5c 02          	mov    cl,BYTE PTR ds:0x25c
    4699:	d1 c5                	rol    bp,1
    469b:	73 02                	jae    0x469f
    469d:	0a c5                	or     al,ch
    469f:	0b f6                	or     si,si
    46a1:	79 49                	jns    0x46ec
    46a3:	03 36 1c 07          	add    si,WORD PTR ds:0x71c
    46a7:	d2 cd                	ror    ch,cl
    46a9:	72 19                	jb     0x46c4
    46ab:	4b                   	dec    bx
    46ac:	75 eb                	jne    0x4699
    46ae:	f6 06 fe 06 02       	test   BYTE PTR ds:0x6fe,0x2
    46b3:	74 09                	je     0x46be
    46b5:	26 32 25             	xor    ah,BYTE PTR es:[di]
    46b8:	22 e0                	and    ah,al
    46ba:	26 30 25             	xor    BYTE PTR es:[di],ah
    46bd:	c3                   	ret
    46be:	8a f0                	mov    dh,al
    46c0:	ff 26 99 02          	jmp    WORD PTR ds:0x299
    46c4:	f6 06 fe 06 02       	test   BYTE PTR ds:0x6fe,0x2
    46c9:	74 15                	je     0x46e0
    46cb:	8a cc                	mov    cl,ah
    46cd:	26 32 0d             	xor    cl,BYTE PTR es:[di]
    46d0:	22 c8                	and    cl,al
    46d2:	26 30 0d             	xor    BYTE PTR es:[di],cl
    46d5:	47                   	inc    di
    46d6:	32 c0                	xor    al,al
    46d8:	8a 0e 5c 02          	mov    cl,BYTE PTR ds:0x25c
    46dc:	4b                   	dec    bx
    46dd:	75 ba                	jne    0x4699
    46df:	c3                   	ret
    46e0:	50                   	push   ax
    46e1:	86 f0                	xchg   al,dh
    46e3:	ff 16 99 02          	call   WORD PTR ds:0x299
    46e7:	8a f0                	mov    dh,al
    46e9:	58                   	pop    ax
    46ea:	eb ea                	jmp    0x46d6
    46ec:	03 36 1e 07          	add    si,WORD PTR ds:0x71e
    46f0:	f6 06 fe 06 02       	test   BYTE PTR ds:0x6fe,0x2
    46f5:	74 21                	je     0x4718
    46f7:	8a cc                	mov    cl,ah
    46f9:	26 32 0d             	xor    cl,BYTE PTR es:[di]
    46fc:	22 c8                	and    cl,al
    46fe:	26 30 0d             	xor    BYTE PTR es:[di],cl
    4701:	32 c0                	xor    al,al
    4703:	8a 0e 5c 02          	mov    cl,BYTE PTR ds:0x25c
    4707:	d2 cd                	ror    ch,cl
    4709:	83 d7 00             	adc    di,0x0
    470c:	2b fa                	sub    di,dx
    470e:	73 04                	jae    0x4714
    4710:	03 3e a8 08          	add    di,WORD PTR ds:0x8a8
    4714:	4b                   	dec    bx
    4715:	75 82                	jne    0x4699
    4717:	c3                   	ret
    4718:	50                   	push   ax
    4719:	86 f0                	xchg   al,dh
    471b:	ff 16 99 02          	call   WORD PTR ds:0x299
    471f:	8a f0                	mov    dh,al
    4721:	58                   	pop    ax
    4722:	4f                   	dec    di
    4723:	eb dc                	jmp    0x4701
    4725:	e8 5b ff             	call   0x4683
    4728:	87 d9                	xchg   cx,bx
    472a:	8a 0e 5c 02          	mov    cl,BYTE PTR ds:0x25c
    472e:	d1 c5                	rol    bp,1
    4730:	73 11                	jae    0x4743
    4732:	f6 06 fe 06 02       	test   BYTE PTR ds:0x6fe,0x2
    4737:	74 1e                	je     0x4757
    4739:	8a ec                	mov    ch,ah
    473b:	26 32 2d             	xor    ch,BYTE PTR es:[di]
    473e:	22 e8                	and    ch,al
    4740:	26 30 2d             	xor    BYTE PTR es:[di],ch
    4743:	0b f6                	or     si,si
    4745:	79 1d                	jns    0x4764
    4747:	03 36 1c 07          	add    si,WORD PTR ds:0x71c
    474b:	2b fa                	sub    di,dx
    474d:	73 04                	jae    0x4753
    474f:	03 3e a8 08          	add    di,WORD PTR ds:0x8a8
    4753:	4b                   	dec    bx
    4754:	75 d8                	jne    0x472e
    4756:	c3                   	ret
    4757:	50                   	push   ax
    4758:	86 f0                	xchg   al,dh
    475a:	ff 16 99 02          	call   WORD PTR ds:0x299
    475e:	8a f0                	mov    dh,al
    4760:	58                   	pop    ax
    4761:	4f                   	dec    di
    4762:	eb df                	jmp    0x4743
    4764:	03 36 1e 07          	add    si,WORD PTR ds:0x71e
    4768:	d2 c8                	ror    al,cl
    476a:	83 d7 00             	adc    di,0x0
    476d:	2b fa                	sub    di,dx
    476f:	73 04                	jae    0x4775
    4771:	03 3e a8 08          	add    di,WORD PTR ds:0x8a8
    4775:	4b                   	dec    bx
    4776:	75 b6                	jne    0x472e
    4778:	c3                   	ret
    4779:	e8 07 ff             	call   0x4683
    477c:	8b 36 a8 08          	mov    si,WORD PTR ds:0x8a8
    4780:	f6 06 fe 06 02       	test   BYTE PTR ds:0x6fe,0x2
    4785:	74 2f                	je     0x47b6
    4787:	83 fd ff             	cmp    bp,0xffff
    478a:	75 13                	jne    0x479f
    478c:	8a fc                	mov    bh,ah
    478e:	26 32 3d             	xor    bh,BYTE PTR es:[di]
    4791:	22 f8                	and    bh,al
    4793:	26 30 3d             	xor    BYTE PTR es:[di],bh
    4796:	2b fa                	sub    di,dx
    4798:	73 02                	jae    0x479c
    479a:	03 fe                	add    di,si
    479c:	e2 ee                	loop   0x478c
    479e:	c3                   	ret
    479f:	d1 c5                	rol    bp,1
    47a1:	73 0a                	jae    0x47ad
    47a3:	8a fc                	mov    bh,ah
    47a5:	26 32 3d             	xor    bh,BYTE PTR es:[di]
    47a8:	22 f8                	and    bh,al
    47aa:	26 30 3d             	xor    BYTE PTR es:[di],bh
    47ad:	2b fa                	sub    di,dx
    47af:	73 02                	jae    0x47b3
    47b1:	03 fe                	add    di,si
    47b3:	e2 ea                	loop   0x479f
    47b5:	c3                   	ret
    47b6:	8b da                	mov    bx,dx
    47b8:	8a f0                	mov    dh,al
    47ba:	8a c4                	mov    al,ah
    47bc:	d1 c5                	rol    bp,1
    47be:	73 07                	jae    0x47c7
    47c0:	ff 16 99 02          	call   WORD PTR ds:0x299
    47c4:	8a e0                	mov    ah,al
    47c6:	4f                   	dec    di
    47c7:	2b fb                	sub    di,bx
    47c9:	73 02                	jae    0x47cd
    47cb:	03 fe                	add    di,si
    47cd:	e2 ed                	loop   0x47bc
    47cf:	c3                   	ret
    47d0:	8b da                	mov    bx,dx
    47d2:	d1 e2                	shl    dx,1
    47d4:	d1 e2                	shl    dx,1
    47d6:	03 d3                	add    dx,bx
    47d8:	8b da                	mov    bx,dx
    47da:	d1 e2                	shl    dx,1
    47dc:	d1 e2                	shl    dx,1
    47de:	03 d3                	add    dx,bx
    47e0:	eb 16                	jmp    0x47f8
    47e2:	8b da                	mov    bx,dx
    47e4:	d1 e2                	shl    dx,1
    47e6:	d1 e2                	shl    dx,1
    47e8:	03 d3                	add    dx,bx
    47ea:	eb 0a                	jmp    0x47f6
    47ec:	8b da                	mov    bx,dx
    47ee:	d1 e2                	shl    dx,1
    47f0:	d1 e2                	shl    dx,1
    47f2:	03 d3                	add    dx,bx
    47f4:	d1 e2                	shl    dx,1
    47f6:	d1 e2                	shl    dx,1
    47f8:	d1 e2                	shl    dx,1
    47fa:	d1 e2                	shl    dx,1
    47fc:	8b c1                	mov    ax,cx
    47fe:	d1 e8                	shr    ax,1
    4800:	d1 e8                	shr    ax,1
    4802:	d1 e8                	shr    ax,1
    4804:	03 d0                	add    dx,ax
    4806:	89 16 0a 07          	mov    WORD PTR ds:0x70a,dx
    480a:	80 e1 07             	and    cl,0x7
    480d:	b5 80                	mov    ch,0x80
    480f:	d2 ed                	shr    ch,cl
    4811:	88 2e 08 07          	mov    BYTE PTR ds:0x708,ch
    4815:	c3                   	ret
    4816:	d0 06 08 07          	rol    BYTE PTR ds:0x708,1
    481a:	72 01                	jb     0x481d
    481c:	c3                   	ret
    481d:	ff 0e 0a 07          	dec    WORD PTR ds:0x70a
    4821:	c3                   	ret
    4822:	a1 0a 07             	mov    ax,ds:0x70a
    4825:	3b 06 24 07          	cmp    ax,WORD PTR ds:0x724
    4829:	73 02                	jae    0x482d
    482b:	f9                   	stc
    482c:	c3                   	ret
    482d:	a1 5e 02             	mov    ax,ds:0x25e
    4830:	29 06 0a 07          	sub    WORD PTR ds:0x70a,ax
    4834:	f8                   	clc
    4835:	c3                   	ret
    4836:	a1 0a 07             	mov    ax,ds:0x70a
    4839:	3b 06 28 07          	cmp    ax,WORD PTR ds:0x728
    483d:	72 02                	jb     0x4841
    483f:	f9                   	stc
    4840:	c3                   	ret
    4841:	a1 5e 02             	mov    ax,ds:0x25e
    4844:	01 06 0a 07          	add    WORD PTR ds:0x70a,ax
    4848:	f8                   	clc
    4849:	c3                   	ret
    484a:	50                   	push   ax
    484b:	3a 06 40 02          	cmp    al,BYTE PTR ds:0x240
    484f:	76 03                	jbe    0x4854
    4851:	a0 40 02             	mov    al,ds:0x240
    4854:	a2 09 07             	mov    ds:0x709,al
    4857:	f8                   	clc
    4858:	58                   	pop    ax
    4859:	c3                   	ret
    485a:	56                   	push   si
    485b:	06                   	push   es
    485c:	c4 36 0a 07          	les    si,DWORD PTR ds:0x70a
    4860:	bb 03 01             	mov    bx,0x103
    4863:	ba ce 03             	mov    dx,0x3ce
    4866:	b8 05 00             	mov    ax,0x5
    4869:	e8 ce d9             	call   0x223a
    486c:	b0 04                	mov    al,0x4
    486e:	ee                   	out    dx,al
    486f:	42                   	inc    dx
    4870:	8a c3                	mov    al,bl
    4872:	32 e4                	xor    ah,ah
    4874:	8a 0e 08 07          	mov    cl,BYTE PTR ds:0x708
    4878:	ee                   	out    dx,al
    4879:	26 8a 2c             	mov    ch,BYTE PTR es:[si]
    487c:	22 e9                	and    ch,cl
    487e:	f6 dd                	neg    ch
    4880:	d0 d4                	rcl    ah,1
    4882:	2a c7                	sub    al,bh
    4884:	73 f2                	jae    0x4878
    4886:	86 e0                	xchg   al,ah
    4888:	e8 b6 d9             	call   0x2241
    488b:	07                   	pop    es
    488c:	5e                   	pop    si
    488d:	c3                   	ret
    488e:	56                   	push   si
    488f:	06                   	push   es
    4890:	c4 36 0a 07          	les    si,DWORD PTR ds:0x70a
    4894:	bb 02 02             	mov    bx,0x202
    4897:	eb ca                	jmp    0x4863
    4899:	56                   	push   si
    489a:	06                   	push   es
    489b:	c4 36 0a 07          	les    si,DWORD PTR ds:0x70a
    489f:	8b de                	mov    bx,si
    48a1:	b7 02                	mov    bh,0x2
    48a3:	80 e3 01             	and    bl,0x1
    48a6:	02 df                	add    bl,bh
    48a8:	eb b9                	jmp    0x4863
    48aa:	06                   	push   es
    48ab:	ba ce 03             	mov    dx,0x3ce
    48ae:	b0 05                	mov    al,0x5
    48b0:	ee                   	out    dx,al
    48b1:	a0 47 02             	mov    al,ds:0x247
    48b4:	42                   	inc    dx
    48b5:	ee                   	out    dx,al
    48b6:	b0 08                	mov    al,0x8
    48b8:	4a                   	dec    dx
    48b9:	ee                   	out    dx,al
    48ba:	a1 08 07             	mov    ax,ds:0x708
    48bd:	42                   	inc    dx
    48be:	ee                   	out    dx,al
    48bf:	c4 1e 0a 07          	les    bx,DWORD PTR ds:0x70a
    48c3:	26 86 27             	xchg   BYTE PTR es:[bx],ah
    48c6:	b0 ff                	mov    al,0xff
    48c8:	ee                   	out    dx,al
    48c9:	b0 05                	mov    al,0x5
    48cb:	4a                   	dec    dx
    48cc:	ee                   	out    dx,al
    48cd:	a0 47 02             	mov    al,ds:0x247
    48d0:	24 10                	and    al,0x10
    48d2:	42                   	inc    dx
    48d3:	ee                   	out    dx,al
    48d4:	07                   	pop    es
    48d5:	c3                   	ret
    48d6:	c6 06 cf 07 01       	mov    BYTE PTR ds:0x7cf,0x1
    48db:	ba cf 03             	mov    dx,0x3cf
    48de:	a1 08 07             	mov    ax,ds:0x708
    48e1:	ee                   	out    dx,al
    48e2:	8b 1e 0a 07          	mov    bx,WORD PTR ds:0x70a
    48e6:	26 86 27             	xchg   BYTE PTR es:[bx],ah
    48e9:	c3                   	ret
    48ea:	8e 06 0c 07          	mov    es,WORD PTR ds:0x70c
    48ee:	ba ce 03             	mov    dx,0x3ce
    48f1:	b0 05                	mov    al,0x5
    48f3:	ee                   	out    dx,al
    48f4:	a0 47 02             	mov    al,ds:0x247
    48f7:	42                   	inc    dx
    48f8:	ee                   	out    dx,al
    48f9:	b0 08                	mov    al,0x8
    48fb:	4a                   	dec    dx
    48fc:	ee                   	out    dx,al
    48fd:	c3                   	ret
    48fe:	50                   	push   ax
    48ff:	92                   	xchg   dx,ax
    4900:	99                   	cwd
    4901:	58                   	pop    ax
    4902:	88 16 b0 08          	mov    BYTE PTR ds:0x8b0,dl
    4906:	b3 00                	mov    bl,0x0
    4908:	ba cf 03             	mov    dx,0x3cf
    490b:	d1 c5                	rol    bp,1
    490d:	73 02                	jae    0x4911
    490f:	0a c7                	or     al,bh
    4911:	0b f6                	or     si,si
    4913:	79 2d                	jns    0x4942
    4915:	03 36 1c 07          	add    si,WORD PTR ds:0x71c
    4919:	d0 cf                	ror    bh,1
    491b:	72 04                	jb     0x4921
    491d:	e2 ec                	loop   0x490b
    491f:	eb 3b                	jmp    0x495c
    4921:	ee                   	out    dx,al
    4922:	8a c4                	mov    al,ah
    4924:	26 86 05             	xchg   BYTE PTR es:[di],al
    4927:	32 c0                	xor    al,al
    4929:	47                   	inc    di
    492a:	74 06                	je     0x4932
    492c:	e2 dd                	loop   0x490b
    492e:	eb 2c                	jmp    0x495c
    4930:	b3 00                	mov    bl,0x0
    4932:	e2 02                	loop   0x4936
    4934:	eb 26                	jmp    0x495c
    4936:	78 05                	js     0x493d
    4938:	e8 9a e7             	call   0x30d5
    493b:	eb ce                	jmp    0x490b
    493d:	e8 8d e7             	call   0x30cd
    4940:	eb c9                	jmp    0x490b
    4942:	03 36 1e 07          	add    si,WORD PTR ds:0x71e
    4946:	ee                   	out    dx,al
    4947:	8a c4                	mov    al,ah
    4949:	26 86 05             	xchg   BYTE PTR es:[di],al
    494c:	32 c0                	xor    al,al
    494e:	d0 cf                	ror    bh,1
    4950:	13 3e 20 07          	adc    di,WORD PTR ds:0x720
    4954:	12 1e b0 08          	adc    bl,BYTE PTR ds:0x8b0
    4958:	75 d6                	jne    0x4930
    495a:	e2 af                	loop   0x490b
    495c:	ee                   	out    dx,al
    495d:	26 86 25             	xchg   BYTE PTR es:[di],ah
    4960:	c3                   	ret
    4961:	50                   	push   ax
    4962:	92                   	xchg   dx,ax
    4963:	99                   	cwd
    4964:	58                   	pop    ax
    4965:	88 16 b0 08          	mov    BYTE PTR ds:0x8b0,dl
    4969:	b3 00                	mov    bl,0x0
    496b:	ba cf 03             	mov    dx,0x3cf
    496e:	d1 c5                	rol    bp,1
    4970:	73 06                	jae    0x4978
    4972:	ee                   	out    dx,al
    4973:	8a fc                	mov    bh,ah
    4975:	26 86 3d             	xchg   BYTE PTR es:[di],bh
    4978:	0b f6                	or     si,si
    497a:	79 22                	jns    0x499e
    497c:	03 36 1c 07          	add    si,WORD PTR ds:0x71c
    4980:	03 3e 20 07          	add    di,WORD PTR ds:0x720
    4984:	12 1e b0 08          	adc    bl,BYTE PTR ds:0x8b0
    4988:	75 03                	jne    0x498d
    498a:	e2 e2                	loop   0x496e
    498c:	c3                   	ret
    498d:	e2 01                	loop   0x4990
    498f:	c3                   	ret
    4990:	b3 00                	mov    bl,0x0
    4992:	78 05                	js     0x4999
    4994:	e8 3e e7             	call   0x30d5
    4997:	eb d5                	jmp    0x496e
    4999:	e8 31 e7             	call   0x30cd
    499c:	eb d0                	jmp    0x496e
    499e:	03 36 1e 07          	add    si,WORD PTR ds:0x71e
    49a2:	d0 c8                	ror    al,1
    49a4:	13 3e 20 07          	adc    di,WORD PTR ds:0x720
    49a8:	12 1e b0 08          	adc    bl,BYTE PTR ds:0x8b0
    49ac:	75 df                	jne    0x498d
    49ae:	e2 be                	loop   0x496e
    49b0:	c3                   	ret
    49b1:	8b da                	mov    bx,dx
    49b3:	ba cf 03             	mov    dx,0x3cf
    49b6:	ee                   	out    dx,al
    49b7:	93                   	xchg   bx,ax
    49b8:	99                   	cwd
    49b9:	93                   	xchg   bx,ax
    49ba:	b6 00                	mov    dh,0x0
    49bc:	d1 c5                	rol    bp,1
    49be:	73 05                	jae    0x49c5
    49c0:	8a c4                	mov    al,ah
    49c2:	26 86 05             	xchg   BYTE PTR es:[di],al
    49c5:	03 fb                	add    di,bx
    49c7:	12 f2                	adc    dh,dl
    49c9:	75 03                	jne    0x49ce
    49cb:	e2 ef                	loop   0x49bc
    49cd:	c3                   	ret
    49ce:	e2 01                	loop   0x49d1
    49d0:	c3                   	ret
    49d1:	b6 00                	mov    dh,0x0
    49d3:	78 05                	js     0x49da
    49d5:	e8 fd e6             	call   0x30d5
    49d8:	eb e2                	jmp    0x49bc
    49da:	e8 f0 e6             	call   0x30cd
    49dd:	eb dd                	jmp    0x49bc
    49df:	f6 d4                	not    ah
    49e1:	26 86 25             	xchg   BYTE PTR es:[di],ah
    49e4:	47                   	inc    di
    49e5:	74 01                	je     0x49e8
    49e7:	c3                   	ret
    49e8:	e9 ea e6             	jmp    0x30d5
    49eb:	10 08                	adc    BYTE PTR [bx+si],cl
    49ed:	00 00                	add    BYTE PTR [bx+si],al
    49ef:	18 b3 cc 3d          	sbb    BYTE PTR [bp+di+0x3dcc],dh
    49f3:	b3 44                	mov    bl,0x44
    49f5:	3d b3 88             	cmp    ax,0x88b3
    49f8:	88 1e 1b 07          	mov    BYTE PTR ds:0x71b,bl
    49fc:	bb 5f 37             	mov    bx,0x375f
    49ff:	3c 02                	cmp    al,0x2
    4a01:	74 03                	je     0x4a06
    4a03:	bb 61 37             	mov    bx,0x3761
    4a06:	89 1e 99 02          	mov    WORD PTR ds:0x299,bx
    4a0a:	bb 6b 37             	mov    bx,0x376b
    4a0d:	2e d7                	xlat   BYTE PTR cs:[bx]
    4a0f:	52                   	push   dx
    4a10:	8a e0                	mov    ah,al
    4a12:	ba ce 03             	mov    dx,0x3ce
    4a15:	b0 03                	mov    al,0x3
    4a17:	e8 20 d8             	call   0x223a
    4a1a:	5a                   	pop    dx
    4a1b:	c3                   	ret
    4a1c:	d0 e7                	shl    bh,1
    4a1e:	ba ce 03             	mov    dx,0x3ce
    4a21:	b0 04                	mov    al,0x4
    4a23:	ee                   	out    dx,al
    4a24:	8a c7                	mov    al,bh
    4a26:	42                   	inc    dx
    4a27:	ee                   	out    dx,al
    4a28:	8a 24                	mov    ah,BYTE PTR [si]
    4a2a:	46                   	inc    si
    4a2b:	74 1b                	je     0x4a48
    4a2d:	ac                   	lods   al,BYTE PTR ds:[si]
    4a2e:	8a f8                	mov    bh,al
    4a30:	d3 c0                	rol    ax,cl
    4a32:	83 ed 08             	sub    bp,0x8
    4a35:	76 1b                	jbe    0x4a52
    4a37:	0b f6                	or     si,si
    4a39:	74 12                	je     0x4a4d
    4a3b:	26 88 25             	mov    BYTE PTR es:[di],ah
    4a3e:	47                   	inc    di
    4a3f:	8a e7                	mov    ah,bh
    4a41:	75 ea                	jne    0x4a2d
    4a43:	e8 e0 d7             	call   0x2226
    4a46:	eb e5                	jmp    0x4a2d
    4a48:	e8 8a e6             	call   0x30d5
    4a4b:	eb e0                	jmp    0x4a2d
    4a4d:	e8 85 e6             	call   0x30d5
    4a50:	eb e9                	jmp    0x4a3b
    4a52:	22 e5                	and    ah,ch
    4a54:	26 88 25             	mov    BYTE PTR es:[di],ah
    4a57:	47                   	inc    di
    4a58:	75 03                	jne    0x4a5d
    4a5a:	e8 c9 d7             	call   0x2226
    4a5d:	c3                   	ret
    4a5e:	36 d0 06 1b 07       	rol    BYTE PTR ss:0x71b,1
    4a63:	36 d0 06 1b 07       	rol    BYTE PTR ss:0x71b,1
    4a68:	52                   	push   dx
    4a69:	8a de                	mov    bl,dh
    4a6b:	ba ce 03             	mov    dx,0x3ce
    4a6e:	b0 08                	mov    al,0x8
    4a70:	ee                   	out    dx,al
    4a71:	93                   	xchg   bx,ax
    4a72:	42                   	inc    dx
    4a73:	ee                   	out    dx,al
    4a74:	4a                   	dec    dx
    4a75:	b0 05                	mov    al,0x5
    4a77:	ee                   	out    dx,al
    4a78:	32 c0                	xor    al,al
    4a7a:	42                   	inc    dx
    4a7b:	ee                   	out    dx,al
    4a7c:	4a                   	dec    dx
    4a7d:	b0 04                	mov    al,0x4
    4a7f:	ee                   	out    dx,al
    4a80:	8a c4                	mov    al,ah
    4a82:	42                   	inc    dx
    4a83:	ee                   	out    dx,al
    4a84:	ba c4 03             	mov    dx,0x3c4
    4a87:	b0 02                	mov    al,0x2
    4a89:	ee                   	out    dx,al
    4a8a:	36 a0 1b 07          	mov    al,ss:0x71b
    4a8e:	24 0f                	and    al,0xf
    4a90:	42                   	inc    dx
    4a91:	ee                   	out    dx,al
    4a92:	5a                   	pop    dx
    4a93:	8a 24                	mov    ah,BYTE PTR [si]
    4a95:	46                   	inc    si
    4a96:	75 03                	jne    0x4a9b
    4a98:	e8 81 d7             	call   0x221c
    4a9b:	36 8b 1e 99 02       	mov    bx,WORD PTR ss:0x299
    4aa0:	d3 c8                	ror    ax,cl
    4aa2:	03 e9                	add    bp,cx
    4aa4:	83 ed 08             	sub    bp,0x8
    4aa7:	76 37                	jbe    0x4ae0
    4aa9:	ff d3                	call   bx
    4aab:	b6 ff                	mov    dh,0xff
    4aad:	50                   	push   ax
    4aae:	52                   	push   dx
    4aaf:	8a e6                	mov    ah,dh
    4ab1:	ba ce 03             	mov    dx,0x3ce
    4ab4:	b0 08                	mov    al,0x8
    4ab6:	ee                   	out    dx,al
    4ab7:	86 c4                	xchg   ah,al
    4ab9:	42                   	inc    dx
    4aba:	ee                   	out    dx,al
    4abb:	5a                   	pop    dx
    4abc:	58                   	pop    ax
    4abd:	eb 02                	jmp    0x4ac1
    4abf:	ff d3                	call   bx
    4ac1:	d3 c0                	rol    ax,cl
    4ac3:	ac                   	lods   al,BYTE PTR ds:[si]
    4ac4:	0b f6                	or     si,si
    4ac6:	74 2c                	je     0x4af4
    4ac8:	86 e0                	xchg   al,ah
    4aca:	d3 c8                	ror    ax,cl
    4acc:	83 ed 08             	sub    bp,0x8
    4acf:	77 ee                	ja     0x4abf
    4ad1:	83 c5 08             	add    bp,0x8
    4ad4:	3b cd                	cmp    cx,bp
    4ad6:	72 08                	jb     0x4ae0
    4ad8:	0b f6                	or     si,si
    4ada:	75 03                	jne    0x4adf
    4adc:	e8 51 d7             	call   0x2230
    4adf:	4e                   	dec    si
    4ae0:	50                   	push   ax
    4ae1:	22 f2                	and    dh,dl
    4ae3:	8a e6                	mov    ah,dh
    4ae5:	ba ce 03             	mov    dx,0x3ce
    4ae8:	b0 08                	mov    al,0x8
    4aea:	ee                   	out    dx,al
    4aeb:	86 c4                	xchg   ah,al
    4aed:	42                   	inc    dx
    4aee:	ee                   	out    dx,al
    4aef:	4a                   	dec    dx
    4af0:	58                   	pop    ax
    4af1:	ff d3                	call   bx
    4af3:	c3                   	ret
    4af4:	e8 25 d7             	call   0x221c
    4af7:	eb cf                	jmp    0x4ac8
    4af9:	57                   	push   di
    4afa:	06                   	push   es
    4afb:	c6 06 cf 07 01       	mov    BYTE PTR ds:0x7cf,0x1
    4b00:	e8 83 e4             	call   0x2f86
    4b03:	ba ce 03             	mov    dx,0x3ce
    4b06:	b0 05                	mov    al,0x5
    4b08:	ee                   	out    dx,al
    4b09:	a0 47 02             	mov    al,ds:0x247
    4b0c:	42                   	inc    dx
    4b0d:	ee                   	out    dx,al
    4b0e:	4a                   	dec    dx
    4b0f:	b0 08                	mov    al,0x8
    4b11:	ee                   	out    dx,al
    4b12:	42                   	inc    dx
    4b13:	c4 3e 0a 07          	les    di,DWORD PTR ds:0x70a
    4b17:	8b 0e 08 07          	mov    cx,WORD PTR ds:0x708
    4b1b:	0a c9                	or     cl,cl
    4b1d:	78 23                	js     0x4b42
    4b1f:	32 e4                	xor    ah,ah
    4b21:	0a e1                	or     ah,cl
    4b23:	4b                   	dec    bx
    4b24:	74 77                	je     0x4b9d
    4b26:	d0 c9                	ror    cl,1
    4b28:	73 f7                	jae    0x4b21
    4b2a:	80 3e 17 07 00       	cmp    BYTE PTR ds:0x717,0x0
    4b2f:	74 03                	je     0x4b34
    4b31:	e8 7f 00             	call   0x4bb3
    4b34:	8a c4                	mov    al,ah
    4b36:	ee                   	out    dx,al
    4b37:	8a c5                	mov    al,ch
    4b39:	26 86 05             	xchg   BYTE PTR es:[di],al
    4b3c:	47                   	inc    di
    4b3d:	75 03                	jne    0x4b42
    4b3f:	e8 93 e5             	call   0x30d5
    4b42:	51                   	push   cx
    4b43:	b0 ff                	mov    al,0xff
    4b45:	ee                   	out    dx,al
    4b46:	8b c3                	mov    ax,bx
    4b48:	8a 0e 64 02          	mov    cl,BYTE PTR ds:0x264
    4b4c:	d3 e8                	shr    ax,cl
    4b4e:	74 39                	je     0x4b89
    4b50:	91                   	xchg   cx,ax
    4b51:	8a c4                	mov    al,ah
    4b53:	53                   	push   bx
    4b54:	8b df                	mov    bx,di
    4b56:	80 3e 17 07 00       	cmp    BYTE PTR ds:0x717,0x0
    4b5b:	74 25                	je     0x4b82
    4b5d:	50                   	push   ax
    4b5e:	b4 ff                	mov    ah,0xff
    4b60:	e8 50 00             	call   0x4bb3
    4b63:	8a c4                	mov    al,ah
    4b65:	ee                   	out    dx,al
    4b66:	58                   	pop    ax
    4b67:	03 d9                	add    bx,cx
    4b69:	72 08                	jb     0x4b73
    4b6b:	26 8a 25             	mov    ah,BYTE PTR es:[di]
    4b6e:	aa                   	stos   BYTE PTR es:[di],al
    4b6f:	e2 fa                	loop   0x4b6b
    4b71:	eb 15                	jmp    0x4b88
    4b73:	2b cb                	sub    cx,bx
    4b75:	26 8a 25             	mov    ah,BYTE PTR es:[di]
    4b78:	aa                   	stos   BYTE PTR es:[di],al
    4b79:	e2 fa                	loop   0x4b75
    4b7b:	e8 57 e5             	call   0x30d5
    4b7e:	8b cb                	mov    cx,bx
    4b80:	eb e9                	jmp    0x4b6b
    4b82:	03 d9                	add    bx,cx
    4b84:	72 0c                	jb     0x4b92
    4b86:	f3 aa                	rep stos BYTE PTR es:[di],al
    4b88:	5b                   	pop    bx
    4b89:	59                   	pop    cx
    4b8a:	23 1e 65 02          	and    bx,WORD PTR ds:0x265
    4b8e:	75 8f                	jne    0x4b1f
    4b90:	eb 1b                	jmp    0x4bad
    4b92:	2b cb                	sub    cx,bx
    4b94:	f3 aa                	rep stos BYTE PTR es:[di],al
    4b96:	e8 3c e5             	call   0x30d5
    4b99:	8b cb                	mov    cx,bx
    4b9b:	eb e9                	jmp    0x4b86
    4b9d:	80 3e 17 07 00       	cmp    BYTE PTR ds:0x717,0x0
    4ba2:	74 03                	je     0x4ba7
    4ba4:	e8 0c 00             	call   0x4bb3
    4ba7:	8a c4                	mov    al,ah
    4ba9:	ee                   	out    dx,al
    4baa:	26 86 2d             	xchg   BYTE PTR es:[di],ch
    4bad:	e8 91 d6             	call   0x2241
    4bb0:	07                   	pop    es
    4bb1:	5f                   	pop    di
    4bb2:	c3                   	ret
    4bb3:	53                   	push   bx
    4bb4:	32 ff                	xor    bh,bh
    4bb6:	8a 1e 87 08          	mov    bl,BYTE PTR ds:0x887
    4bba:	22 a7 bf 07          	and    ah,BYTE PTR [bx+0x7bf]
    4bbe:	5b                   	pop    bx
    4bbf:	c3                   	ret
    4bc0:	e8 44 00             	call   0x4c07
    4bc3:	57                   	push   di
    4bc4:	56                   	push   si
    4bc5:	53                   	push   bx
    4bc6:	be 07 00             	mov    si,0x7
    4bc9:	bf 03 00             	mov    di,0x3
    4bcc:	32 ff                	xor    bh,bh
    4bce:	d0 8d b1 08          	ror    BYTE PTR [di+0x8b1],1
    4bd2:	d0 d7                	rcl    bh,1
    4bd4:	4f                   	dec    di
    4bd5:	f6 06 5d 02 02       	test   BYTE PTR ds:0x25d,0x2
    4bda:	74 09                	je     0x4be5
    4bdc:	4f                   	dec    di
    4bdd:	d0 8d b1 08          	ror    BYTE PTR [di+0x8b1],1
    4be1:	d0 d7                	rcl    bh,1
    4be3:	eb 14                	jmp    0x4bf9
    4be5:	d0 8d b1 08          	ror    BYTE PTR [di+0x8b1],1
    4be9:	d0 d7                	rcl    bh,1
    4beb:	4f                   	dec    di
    4bec:	d0 8d b1 08          	ror    BYTE PTR [di+0x8b1],1
    4bf0:	d0 d7                	rcl    bh,1
    4bf2:	4f                   	dec    di
    4bf3:	d0 8d b1 08          	ror    BYTE PTR [di+0x8b1],1
    4bf7:	d0 d7                	rcl    bh,1
    4bf9:	88 bc b5 08          	mov    BYTE PTR [si+0x8b5],bh
    4bfd:	bf 03 00             	mov    di,0x3
    4c00:	4e                   	dec    si
    4c01:	79 c9                	jns    0x4bcc
    4c03:	5b                   	pop    bx
    4c04:	5e                   	pop    si
    4c05:	5f                   	pop    di
    4c06:	c3                   	ret
    4c07:	a1 0a 07             	mov    ax,ds:0x70a
    4c0a:	33 d2                	xor    dx,dx
    4c0c:	f7 36 5e 02          	div    WORD PTR ds:0x25e
    4c10:	f7 da                	neg    dx
    4c12:	03 16 0a 07          	add    dx,WORD PTR ds:0x70a
    4c16:	a1 34 07             	mov    ax,ds:0x734
    4c19:	03 c2                	add    ax,dx
    4c1b:	a3 2c 07             	mov    ds:0x72c,ax
    4c1e:	03 16 36 07          	add    dx,WORD PTR ds:0x736
    4c22:	89 16 30 07          	mov    WORD PTR ds:0x730,dx
    4c26:	c3                   	ret
    4c27:	50                   	push   ax
    4c28:	57                   	push   di
    4c29:	8a c7                	mov    al,bh
    4c2b:	32 e4                	xor    ah,ah
    4c2d:	8b f8                	mov    di,ax
    4c2f:	80 3e 5d 02 02       	cmp    BYTE PTR ds:0x25d,0x2
    4c34:	77 07                	ja     0x4c3d
    4c36:	d1 e7                	shl    di,1
    4c38:	4f                   	dec    di
    4c39:	88 9d b1 08          	mov    BYTE PTR [di+0x8b1],bl
    4c3d:	4f                   	dec    di
    4c3e:	88 9d b1 08          	mov    BYTE PTR [di+0x8b1],bl
    4c42:	88 1e 09 07          	mov    BYTE PTR ds:0x709,bl
    4c46:	5f                   	pop    di
    4c47:	58                   	pop    ax
    4c48:	c3                   	ret
    4c49:	52                   	push   dx
    4c4a:	e8 39 e3             	call   0x2f86
    4c4d:	c4 36 0a 07          	les    si,DWORD PTR ds:0x70a
    4c51:	8a 2e 08 07          	mov    ch,BYTE PTR ds:0x708
    4c55:	ba ce 03             	mov    dx,0x3ce
    4c58:	b0 05                	mov    al,0x5
    4c5a:	ee                   	out    dx,al
    4c5b:	b0 08                	mov    al,0x8
    4c5d:	42                   	inc    dx
    4c5e:	ee                   	out    dx,al
    4c5f:	4a                   	dec    dx
    4c60:	b0 02                	mov    al,0x2
    4c62:	ee                   	out    dx,al
    4c63:	a0 16 07             	mov    al,ds:0x716
    4c66:	42                   	inc    dx
    4c67:	ee                   	out    dx,al
    4c68:	32 c9                	xor    cl,cl
    4c6a:	33 db                	xor    bx,bx
    4c6c:	5a                   	pop    dx
    4c6d:	c3                   	ret
    4c6e:	52                   	push   dx
    4c6f:	ba ce 03             	mov    dx,0x3ce
    4c72:	8a 26 47 02          	mov    ah,BYTE PTR ds:0x247
    4c76:	80 3e 17 07 00       	cmp    BYTE PTR ds:0x717,0x0
    4c7b:	74 03                	je     0x4c80
    4c7d:	80 e4 10             	and    ah,0x10
    4c80:	b0 05                	mov    al,0x5
    4c82:	ee                   	out    dx,al
    4c83:	86 c4                	xchg   ah,al
    4c85:	42                   	inc    dx
    4c86:	ee                   	out    dx,al
    4c87:	4a                   	dec    dx
    4c88:	b0 08                	mov    al,0x8
    4c8a:	ee                   	out    dx,al
    4c8b:	8a c3                	mov    al,bl
    4c8d:	80 3e 17 07 00       	cmp    BYTE PTR ds:0x717,0x0
    4c92:	74 07                	je     0x4c9b
    4c94:	8a e0                	mov    ah,al
    4c96:	e8 1a ff             	call   0x4bb3
    4c99:	8a c4                	mov    al,ah
    4c9b:	42                   	inc    dx
    4c9c:	ee                   	out    dx,al
    4c9d:	4a                   	dec    dx
    4c9e:	26 8a 05             	mov    al,BYTE PTR es:[di]
    4ca1:	80 3e 17 07 00       	cmp    BYTE PTR ds:0x717,0x0
    4ca6:	74 05                	je     0x4cad
    4ca8:	e8 74 00             	call   0x4d1f
    4cab:	eb 07                	jmp    0x4cb4
    4cad:	8a 1e 09 07          	mov    bl,BYTE PTR ds:0x709
    4cb1:	26 88 1d             	mov    BYTE PTR es:[di],bl
    4cb4:	0a ff                	or     bh,bh
    4cb6:	74 2c                	je     0x4ce4
    4cb8:	b0 08                	mov    al,0x8
    4cba:	ee                   	out    dx,al
    4cbb:	8a c7                	mov    al,bh
    4cbd:	80 3e 17 07 00       	cmp    BYTE PTR ds:0x717,0x0
    4cc2:	74 07                	je     0x4ccb
    4cc4:	8a e0                	mov    ah,al
    4cc6:	e8 ea fe             	call   0x4bb3
    4cc9:	8a c4                	mov    al,ah
    4ccb:	42                   	inc    dx
    4ccc:	ee                   	out    dx,al
    4ccd:	4a                   	dec    dx
    4cce:	26 8a 04             	mov    al,BYTE PTR es:[si]
    4cd1:	80 3e 17 07 00       	cmp    BYTE PTR ds:0x717,0x0
    4cd6:	74 09                	je     0x4ce1
    4cd8:	87 fe                	xchg   si,di
    4cda:	e8 42 00             	call   0x4d1f
    4cdd:	87 fe                	xchg   si,di
    4cdf:	eb 03                	jmp    0x4ce4
    4ce1:	26 88 1c             	mov    BYTE PTR es:[si],bl
    4ce4:	e8 7c 00             	call   0x4d63
    4ce7:	0b ed                	or     bp,bp
    4ce9:	74 16                	je     0x4d01
    4ceb:	8a c5                	mov    al,ch
    4ced:	0c 01                	or     al,0x1
    4cef:	98                   	cbw
    4cf0:	03 f8                	add    di,ax
    4cf2:	8a f8                	mov    bh,al
    4cf4:	8b cd                	mov    cx,bp
    4cf6:	8a c3                	mov    al,bl
    4cf8:	80 3e 17 07 00       	cmp    BYTE PTR ds:0x717,0x0
    4cfd:	75 06                	jne    0x4d05
    4cff:	f3 aa                	rep stos BYTE PTR es:[di],al
    4d01:	b1 01                	mov    cl,0x1
    4d03:	5a                   	pop    dx
    4d04:	c3                   	ret
    4d05:	8a c7                	mov    al,bh
    4d07:	98                   	cbw
    4d08:	93                   	xchg   bx,ax
    4d09:	b4 ff                	mov    ah,0xff
    4d0b:	e8 a5 fe             	call   0x4bb3
    4d0e:	b0 08                	mov    al,0x8
    4d10:	e8 27 d5             	call   0x223a
    4d13:	26 8a 05             	mov    al,BYTE PTR es:[di]
    4d16:	e8 06 00             	call   0x4d1f
    4d19:	03 fb                	add    di,bx
    4d1b:	e2 f6                	loop   0x4d13
    4d1d:	eb e2                	jmp    0x4d01
    4d1f:	52                   	push   dx
    4d20:	53                   	push   bx
    4d21:	ba c4 03             	mov    dx,0x3c4
    4d24:	b0 02                	mov    al,0x2
    4d26:	ee                   	out    dx,al
    4d27:	42                   	inc    dx
    4d28:	b0 08                	mov    al,0x8
    4d2a:	bb 03 00             	mov    bx,0x3
    4d2d:	ee                   	out    dx,al
    4d2e:	8a a7 b1 08          	mov    ah,BYTE PTR [bx+0x8b1]
    4d32:	26 88 25             	mov    BYTE PTR es:[di],ah
    4d35:	26 8a 25             	mov    ah,BYTE PTR es:[di]
    4d38:	4b                   	dec    bx
    4d39:	d0 e8                	shr    al,1
    4d3b:	73 f0                	jae    0x4d2d
    4d3d:	4a                   	dec    dx
    4d3e:	b0 02                	mov    al,0x2
    4d40:	ee                   	out    dx,al
    4d41:	86 c4                	xchg   ah,al
    4d43:	b0 0f                	mov    al,0xf
    4d45:	42                   	inc    dx
    4d46:	ee                   	out    dx,al
    4d47:	5b                   	pop    bx
    4d48:	5a                   	pop    dx
    4d49:	c3                   	ret
    4d4a:	d1 e5                	shl    bp,1
    4d4c:	d1 e5                	shl    bp,1
    4d4e:	d1 e5                	shl    bp,1
    4d50:	03 d5                	add    dx,bp
    4d52:	8b da                	mov    bx,dx
    4d54:	c3                   	ret
    4d55:	52                   	push   dx
    4d56:	ba ce 03             	mov    dx,0x3ce
    4d59:	b0 02                	mov    al,0x2
    4d5b:	ee                   	out    dx,al
    4d5c:	a0 09 07             	mov    al,ds:0x709
    4d5f:	42                   	inc    dx
    4d60:	ee                   	out    dx,al
    4d61:	5a                   	pop    dx
    4d62:	c3                   	ret
    4d63:	b8 08 ff             	mov    ax,0xff08
    4d66:	ee                   	out    dx,al
    4d67:	86 c4                	xchg   ah,al
    4d69:	42                   	inc    dx
    4d6a:	ee                   	out    dx,al
    4d6b:	4a                   	dec    dx
    4d6c:	c3                   	ret
    4d6d:	8a fd                	mov    bh,ch
    4d6f:	84 e8                	test   al,ch
    4d71:	75 0d                	jne    0x4d80
    4d73:	0a fd                	or     bh,ch
    4d75:	84 fc                	test   ah,bh
    4d77:	75 0c                	jne    0x4d85
    4d79:	42                   	inc    dx
    4d7a:	d0 cd                	ror    ch,1
    4d7c:	73 f1                	jae    0x4d6f
    4d7e:	d0 c5                	rol    ch,1
    4d80:	f6 d0                	not    al
    4d82:	22 f8                	and    bh,al
    4d84:	c3                   	ret
    4d85:	42                   	inc    dx
    4d86:	c3                   	ret
    4d87:	84 c5                	test   ch,al
    4d89:	74 03                	je     0x4d8e
    4d8b:	47                   	inc    di
    4d8c:	eb 15                	jmp    0x4da3
    4d8e:	8a fd                	mov    bh,ch
    4d90:	84 fc                	test   ah,bh
    4d92:	75 16                	jne    0x4daa
    4d94:	84 e8                	test   al,ch
    4d96:	75 0b                	jne    0x4da3
    4d98:	0a fd                	or     bh,ch
    4d9a:	84 fc                	test   ah,bh
    4d9c:	75 0c                	jne    0x4daa
    4d9e:	42                   	inc    dx
    4d9f:	d0 c5                	rol    ch,1
    4da1:	73 f1                	jae    0x4d94
    4da3:	d0 cd                	ror    ch,1
    4da5:	f6 d0                	not    al
    4da7:	22 f8                	and    bh,al
    4da9:	c3                   	ret
    4daa:	42                   	inc    dx
    4dab:	c3                   	ret
    4dac:	26 8a 04             	mov    al,BYTE PTR es:[si]
    4daf:	22 c3                	and    al,bl
    4db1:	32 c3                	xor    al,bl
    4db3:	75 1a                	jne    0x4dcf
    4db5:	e3 0e                	jcxz   0x4dc5
    4db7:	46                   	inc    si
    4db8:	74 18                	je     0x4dd2
    4dba:	26 8a 04             	mov    al,BYTE PTR es:[si]
    4dbd:	f6 d0                	not    al
    4dbf:	0a c0                	or     al,al
    4dc1:	75 0c                	jne    0x4dcf
    4dc3:	e2 f2                	loop   0x4db7
    4dc5:	46                   	inc    si
    4dc6:	74 0f                	je     0x4dd7
    4dc8:	26 8a 04             	mov    al,BYTE PTR es:[si]
    4dcb:	22 c7                	and    al,bh
    4dcd:	32 c7                	xor    al,bh
    4dcf:	8a c8                	mov    cl,al
    4dd1:	c3                   	ret
    4dd2:	e8 24 e2             	call   0x2ff9
    4dd5:	eb e3                	jmp    0x4dba
    4dd7:	e8 1f e2             	call   0x2ff9
    4dda:	eb ec                	jmp    0x4dc8
    4ddc:	52                   	push   dx
    4ddd:	55                   	push   bp
    4dde:	ff 36 0a 07          	push   WORD PTR ds:0x70a
    4de2:	ff 36 08 07          	push   WORD PTR ds:0x708
    4de6:	53                   	push   bx
    4de7:	89 0e bd 08          	mov    WORD PTR ds:0x8bd,cx
    4deb:	8a c3                	mov    al,bl
    4ded:	b4 ff                	mov    ah,0xff
    4def:	e8 c1 fd             	call   0x4bb3
    4df2:	0a c0                	or     al,al
    4df4:	74 05                	je     0x4dfb
    4df6:	e8 4d 01             	call   0x4f46
    4df9:	75 4a                	jne    0x4e45
    4dfb:	83 3e bd 08 00       	cmp    WORD PTR ds:0x8bd,0x0
    4e00:	74 2e                	je     0x4e30
    4e02:	46                   	inc    si
    4e03:	89 36 0a 07          	mov    WORD PTR ds:0x70a,si
    4e07:	74 4a                	je     0x4e53
    4e09:	c6 06 08 07 80       	mov    BYTE PTR ds:0x708,0x80
    4e0e:	33 ed                	xor    bp,bp
    4e10:	84 26 08 07          	test   BYTE PTR ds:0x708,ah
    4e14:	74 0d                	je     0x4e23
    4e16:	50                   	push   ax
    4e17:	ff 16 79 02          	call   WORD PTR ds:0x279
    4e1b:	3e 3a 86 b5 08       	cmp    al,BYTE PTR ds:[bp+0x8b5]
    4e20:	58                   	pop    ax
    4e21:	75 22                	jne    0x4e45
    4e23:	45                   	inc    bp
    4e24:	d0 2e 08 07          	shr    BYTE PTR ds:0x708,1
    4e28:	73 e6                	jae    0x4e10
    4e2a:	ff 0e bd 08          	dec    WORD PTR ds:0x8bd
    4e2e:	75 d2                	jne    0x4e02
    4e30:	5b                   	pop    bx
    4e31:	0a ff                	or     bh,bh
    4e33:	53                   	push   bx
    4e34:	74 0d                	je     0x4e43
    4e36:	8a c7                	mov    al,bh
    4e38:	46                   	inc    si
    4e39:	75 03                	jne    0x4e3e
    4e3b:	e8 bb e1             	call   0x2ff9
    4e3e:	e8 d0 00             	call   0x4f11
    4e41:	75 02                	jne    0x4e45
    4e43:	b1 ff                	mov    cl,0xff
    4e45:	fe c1                	inc    cl
    4e47:	5b                   	pop    bx
    4e48:	8f 06 08 07          	pop    WORD PTR ds:0x708
    4e4c:	8f 06 0a 07          	pop    WORD PTR ds:0x70a
    4e50:	5d                   	pop    bp
    4e51:	5a                   	pop    dx
    4e52:	c3                   	ret
    4e53:	e8 97 e1             	call   0x2fed
    4e56:	eb b1                	jmp    0x4e09
    4e58:	26 8a 04             	mov    al,BYTE PTR es:[si]
    4e5b:	22 c3                	and    al,bl
    4e5d:	32 c3                	xor    al,bl
    4e5f:	75 22                	jne    0x4e83
    4e61:	0a ff                	or     bh,bh
    4e63:	74 1e                	je     0x4e83
    4e65:	e3 10                	jcxz   0x4e77
    4e67:	83 ee 01             	sub    si,0x1
    4e6a:	72 1a                	jb     0x4e86
    4e6c:	26 8a 04             	mov    al,BYTE PTR es:[si]
    4e6f:	f6 d0                	not    al
    4e71:	0a c0                	or     al,al
    4e73:	75 0e                	jne    0x4e83
    4e75:	e2 f0                	loop   0x4e67
    4e77:	83 ee 01             	sub    si,0x1
    4e7a:	72 0f                	jb     0x4e8b
    4e7c:	26 8a 04             	mov    al,BYTE PTR es:[si]
    4e7f:	22 c7                	and    al,bh
    4e81:	32 c7                	xor    al,bh
    4e83:	8a c8                	mov    cl,al
    4e85:	c3                   	ret
    4e86:	e8 64 e1             	call   0x2fed
    4e89:	eb e1                	jmp    0x4e6c
    4e8b:	e8 5f e1             	call   0x2fed
    4e8e:	eb ec                	jmp    0x4e7c
    4e90:	52                   	push   dx
    4e91:	55                   	push   bp
    4e92:	ff 36 0a 07          	push   WORD PTR ds:0x70a
    4e96:	ff 36 08 07          	push   WORD PTR ds:0x708
    4e9a:	53                   	push   bx
    4e9b:	8a c3                	mov    al,bl
    4e9d:	89 0e bd 08          	mov    WORD PTR ds:0x8bd,cx
    4ea1:	b4 ff                	mov    ah,0xff
    4ea3:	e8 0d fd             	call   0x4bb3
    4ea6:	0a c0                	or     al,al
    4ea8:	74 05                	je     0x4eaf
    4eaa:	e8 64 00             	call   0x4f11
    4ead:	75 4f                	jne    0x4efe
    4eaf:	83 3e bd 08 00       	cmp    WORD PTR ds:0x8bd,0x0
    4eb4:	74 31                	je     0x4ee7
    4eb6:	83 ee 01             	sub    si,0x1
    4eb9:	72 51                	jb     0x4f0c
    4ebb:	89 36 0a 07          	mov    WORD PTR ds:0x70a,si
    4ebf:	c6 06 08 07 01       	mov    BYTE PTR ds:0x708,0x1
    4ec4:	bd 07 00             	mov    bp,0x7
    4ec7:	84 26 08 07          	test   BYTE PTR ds:0x708,ah
    4ecb:	74 0d                	je     0x4eda
    4ecd:	50                   	push   ax
    4ece:	ff 16 79 02          	call   WORD PTR ds:0x279
    4ed2:	3e 3a 86 b5 08       	cmp    al,BYTE PTR ds:[bp+0x8b5]
    4ed7:	58                   	pop    ax
    4ed8:	75 24                	jne    0x4efe
    4eda:	4d                   	dec    bp
    4edb:	d0 26 08 07          	shl    BYTE PTR ds:0x708,1
    4edf:	73 e6                	jae    0x4ec7
    4ee1:	ff 0e bd 08          	dec    WORD PTR ds:0x8bd
    4ee5:	75 cf                	jne    0x4eb6
    4ee7:	5b                   	pop    bx
    4ee8:	0a ff                	or     bh,bh
    4eea:	53                   	push   bx
    4eeb:	74 0f                	je     0x4efc
    4eed:	8a c7                	mov    al,bh
    4eef:	83 ee 01             	sub    si,0x1
    4ef2:	73 03                	jae    0x4ef7
    4ef4:	e8 f6 e0             	call   0x2fed
    4ef7:	e8 4c 00             	call   0x4f46
    4efa:	75 02                	jne    0x4efe
    4efc:	b1 ff                	mov    cl,0xff
    4efe:	fe c1                	inc    cl
    4f00:	5b                   	pop    bx
    4f01:	8f 06 08 07          	pop    WORD PTR ds:0x708
    4f05:	8f 06 0a 07          	pop    WORD PTR ds:0x70a
    4f09:	5d                   	pop    bp
    4f0a:	5a                   	pop    dx
    4f0b:	c3                   	ret
    4f0c:	e8 de e0             	call   0x2fed
    4f0f:	eb aa                	jmp    0x4ebb
    4f11:	b5 80                	mov    ch,0x80
    4f13:	bd 08 00             	mov    bp,0x8
    4f16:	d0 c5                	rol    ch,1
    4f18:	4d                   	dec    bp
    4f19:	d0 c8                	ror    al,1
    4f1b:	73 f9                	jae    0x4f16
    4f1d:	88 2e 08 07          	mov    BYTE PTR ds:0x708,ch
    4f21:	84 26 08 07          	test   BYTE PTR ds:0x708,ah
    4f25:	74 11                	je     0x4f38
    4f27:	50                   	push   ax
    4f28:	89 36 0a 07          	mov    WORD PTR ds:0x70a,si
    4f2c:	ff 16 79 02          	call   WORD PTR ds:0x279
    4f30:	3e 38 86 b5 08       	cmp    BYTE PTR ds:[bp+0x8b5],al
    4f35:	58                   	pop    ax
    4f36:	75 0d                	jne    0x4f45
    4f38:	4d                   	dec    bp
    4f39:	d0 c8                	ror    al,1
    4f3b:	73 06                	jae    0x4f43
    4f3d:	d0 26 08 07          	shl    BYTE PTR ds:0x708,1
    4f41:	73 de                	jae    0x4f21
    4f43:	33 ed                	xor    bp,bp
    4f45:	c3                   	ret
    4f46:	b5 01                	mov    ch,0x1
    4f48:	33 ed                	xor    bp,bp
    4f4a:	f7 d5                	not    bp
    4f4c:	d0 cd                	ror    ch,1
    4f4e:	45                   	inc    bp
    4f4f:	d0 c0                	rol    al,1
    4f51:	73 f9                	jae    0x4f4c
    4f53:	89 36 0a 07          	mov    WORD PTR ds:0x70a,si
    4f57:	88 2e 08 07          	mov    BYTE PTR ds:0x708,ch
    4f5b:	84 26 08 07          	test   BYTE PTR ds:0x708,ah
    4f5f:	74 0d                	je     0x4f6e
    4f61:	50                   	push   ax
    4f62:	ff 16 79 02          	call   WORD PTR ds:0x279
    4f66:	3e 38 86 b5 08       	cmp    BYTE PTR ds:[bp+0x8b5],al
    4f6b:	58                   	pop    ax
    4f6c:	75 0d                	jne    0x4f7b
    4f6e:	d0 c0                	rol    al,1
    4f70:	73 07                	jae    0x4f79
    4f72:	45                   	inc    bp
    4f73:	d0 2e 08 07          	shr    BYTE PTR ds:0x708,1
    4f77:	73 e2                	jae    0x4f5b
    4f79:	33 ed                	xor    bp,bp
    4f7b:	c3                   	ret
    4f7c:	06                   	push   es
    4f7d:	e8 c9 fc             	call   0x4c49
    4f80:	d0 c5                	rol    ch,1
    4f82:	73 0f                	jae    0x4f93
    4f84:	83 ee 01             	sub    si,0x1
    4f87:	73 0a                	jae    0x4f93
    4f89:	83 3e 0e 07 00       	cmp    WORD PTR ds:0x70e,0x0
    4f8e:	74 2f                	je     0x4fbf
    4f90:	e8 5a e0             	call   0x2fed
    4f93:	a1 0e 07             	mov    ax,ds:0x70e
    4f96:	3b 06 2e 07          	cmp    ax,WORD PTR ds:0x72e
    4f9a:	77 10                	ja     0x4fac
    4f9c:	72 21                	jb     0x4fbf
    4f9e:	3b 36 2c 07          	cmp    si,WORD PTR ds:0x72c
    4fa2:	77 08                	ja     0x4fac
    4fa4:	72 19                	jb     0x4fbf
    4fa6:	3a 2e 38 07          	cmp    ch,BYTE PTR ds:0x738
    4faa:	77 13                	ja     0x4fbf
    4fac:	8b fe                	mov    di,si
    4fae:	8a cd                	mov    cl,ch
    4fb0:	bd ff ff             	mov    bp,0xffff
    4fb3:	32 e4                	xor    ah,ah
    4fb5:	99                   	cwd
    4fb6:	26 8a 05             	mov    al,BYTE PTR es:[di]
    4fb9:	84 c5                	test   ch,al
    4fbb:	74 05                	je     0x4fc2
    4fbd:	32 c9                	xor    cl,cl
    4fbf:	e9 91 00             	jmp    0x5053
    4fc2:	51                   	push   cx
    4fc3:	3b 3e 2c 07          	cmp    di,WORD PTR ds:0x72c
    4fc7:	75 04                	jne    0x4fcd
    4fc9:	8a 26 38 07          	mov    ah,BYTE PTR ds:0x738
    4fcd:	85 c1                	test   cx,ax
    4fcf:	75 14                	jne    0x4fe5
    4fd1:	d1 c1                	rol    cx,1
    4fd3:	73 f8                	jae    0x4fcd
    4fd5:	83 ef 01             	sub    di,0x1
    4fd8:	72 06                	jb     0x4fe0
    4fda:	45                   	inc    bp
    4fdb:	26 8a 05             	mov    al,BYTE PTR es:[di]
    4fde:	eb e3                	jmp    0x4fc3
    4fe0:	e8 0a e0             	call   0x2fed
    4fe3:	eb f5                	jmp    0x4fda
    4fe5:	59                   	pop    cx
    4fe6:	3b 36 2c 07          	cmp    si,WORD PTR ds:0x72c
    4fea:	74 02                	je     0x4fee
    4fec:	32 e4                	xor    ah,ah
    4fee:	26 8a 04             	mov    al,BYTE PTR es:[si]
    4ff1:	e8 93 fd             	call   0x4d87
    4ff4:	8a df                	mov    bl,bh
    4ff6:	32 ff                	xor    bh,bh
    4ff8:	56                   	push   si
    4ff9:	45                   	inc    bp
    4ffa:	74 13                	je     0x500f
    4ffc:	4d                   	dec    bp
    4ffd:	b5 01                	mov    ch,0x1
    4fff:	26 8a 05             	mov    al,BYTE PTR es:[di]
    5002:	3b 3e 2c 07          	cmp    di,WORD PTR ds:0x72c
    5006:	75 04                	jne    0x500c
    5008:	8a 26 38 07          	mov    ah,BYTE PTR ds:0x738
    500c:	e8 78 fd             	call   0x4d87
    500f:	89 3e 0a 07          	mov    WORD PTR ds:0x70a,di
    5013:	88 2e 08 07          	mov    BYTE PTR ds:0x708,ch
    5017:	3b fe                	cmp    di,si
    5019:	76 03                	jbe    0x501e
    501b:	e8 db df             	call   0x2ff9
    501e:	ff 36 0e 07          	push   WORD PTR ds:0x70e
    5022:	57                   	push   di
    5023:	8b fd                	mov    di,bp
    5025:	80 3e 17 07 00       	cmp    BYTE PTR ds:0x717,0x0
    502a:	74 05                	je     0x5031
    502c:	e8 61 fe             	call   0x4e90
    502f:	eb 06                	jmp    0x5037
    5031:	e8 21 fd             	call   0x4d55
    5034:	e8 21 fe             	call   0x4e58
    5037:	5e                   	pop    si
    5038:	8f 06 0e 07          	pop    WORD PTR ds:0x70e
    503c:	5f                   	pop    di
    503d:	0a c9                	or     cl,cl
    503f:	74 0f                	je     0x5050
    5041:	33 c9                	xor    cx,cx
    5043:	49                   	dec    cx
    5044:	fd                   	std
    5045:	3b f7                	cmp    si,di
    5047:	76 03                	jbe    0x504c
    5049:	e8 ef e2             	call   0x333b
    504c:	e8 1f fc             	call   0x4c6e
    504f:	fc                   	cld
    5050:	e8 f7 fc             	call   0x4d4a
    5053:	e8 eb d1             	call   0x2241
    5056:	07                   	pop    es
    5057:	c3                   	ret
    5058:	06                   	push   es
    5059:	e8 ed fb             	call   0x4c49
    505c:	26 8a 04             	mov    al,BYTE PTR es:[si]
    505f:	32 e4                	xor    ah,ah
    5061:	3b 36 30 07          	cmp    si,WORD PTR ds:0x730
    5065:	75 04                	jne    0x506b
    5067:	8a 26 39 07          	mov    ah,BYTE PTR ds:0x739
    506b:	84 c5                	test   ch,al
    506d:	74 26                	je     0x5095
    506f:	84 e5                	test   ch,ah
    5071:	75 19                	jne    0x508c
    5073:	4a                   	dec    dx
    5074:	74 16                	je     0x508c
    5076:	d0 cd                	ror    ch,1
    5078:	73 f1                	jae    0x506b
    507a:	46                   	inc    si
    507b:	74 05                	je     0x5082
    507d:	26 8a 04             	mov    al,BYTE PTR es:[si]
    5080:	eb df                	jmp    0x5061
    5082:	e8 74 df             	call   0x2ff9
    5085:	eb f6                	jmp    0x507d
    5087:	e8 6f df             	call   0x2ff9
    508a:	eb 3c                	jmp    0x50c8
    508c:	84 c5                	test   ch,al
    508e:	74 05                	je     0x5095
    5090:	33 d2                	xor    dx,dx
    5092:	e9 91 00             	jmp    0x5126
    5095:	52                   	push   dx
    5096:	8b 16 0e 07          	mov    dx,WORD PTR ds:0x70e
    509a:	89 16 10 07          	mov    WORD PTR ds:0x710,dx
    509e:	33 d2                	xor    dx,dx
    50a0:	89 36 18 07          	mov    WORD PTR ds:0x718,si
    50a4:	56                   	push   si
    50a5:	88 2e 1a 07          	mov    BYTE PTR ds:0x71a,ch
    50a9:	e8 c1 fc             	call   0x4d6d
    50ac:	8a df                	mov    bl,bh
    50ae:	32 ff                	xor    bh,bh
    50b0:	33 ed                	xor    bp,bp
    50b2:	8b 3e 30 07          	mov    di,WORD PTR ds:0x730
    50b6:	2b fe                	sub    di,si
    50b8:	f6 c3 01             	test   bl,0x1
    50bb:	74 22                	je     0x50df
    50bd:	0b ff                	or     di,di
    50bf:	74 1e                	je     0x50df
    50c1:	4d                   	dec    bp
    50c2:	b5 80                	mov    ch,0x80
    50c4:	45                   	inc    bp
    50c5:	46                   	inc    si
    50c6:	74 bf                	je     0x5087
    50c8:	26 8a 04             	mov    al,BYTE PTR es:[si]
    50cb:	0a c0                	or     al,al
    50cd:	75 03                	jne    0x50d2
    50cf:	4f                   	dec    di
    50d0:	75 f2                	jne    0x50c4
    50d2:	3b 36 30 07          	cmp    si,WORD PTR ds:0x730
    50d6:	75 04                	jne    0x50dc
    50d8:	8a 26 39 07          	mov    ah,BYTE PTR ds:0x739
    50dc:	e8 8e fc             	call   0x4d6d
    50df:	89 36 0a 07          	mov    WORD PTR ds:0x70a,si
    50e3:	88 2e 08 07          	mov    BYTE PTR ds:0x708,ch
    50e7:	5f                   	pop    di
    50e8:	57                   	push   di
    50e9:	3b fe                	cmp    di,si
    50eb:	76 03                	jbe    0x50f0
    50ed:	e8 fd de             	call   0x2fed
    50f0:	ff 36 0e 07          	push   WORD PTR ds:0x70e
    50f4:	56                   	push   si
    50f5:	8b f7                	mov    si,di
    50f7:	8b cd                	mov    cx,bp
    50f9:	80 3e 17 07 00       	cmp    BYTE PTR ds:0x717,0x0
    50fe:	74 05                	je     0x5105
    5100:	e8 d9 fc             	call   0x4ddc
    5103:	eb 06                	jmp    0x510b
    5105:	e8 4d fc             	call   0x4d55
    5108:	e8 a1 fc             	call   0x4dac
    510b:	5e                   	pop    si
    510c:	8f 06 0e 07          	pop    WORD PTR ds:0x70e
    5110:	5f                   	pop    di
    5111:	0a c9                	or     cl,cl
    5113:	74 0d                	je     0x5122
    5115:	32 ed                	xor    ch,ch
    5117:	fc                   	cld
    5118:	3b fe                	cmp    di,si
    511a:	76 03                	jbe    0x511f
    511c:	e8 4a e2             	call   0x3369
    511f:	e8 4c fb             	call   0x4c6e
    5122:	e8 25 fc             	call   0x4d4a
    5125:	5a                   	pop    dx
    5126:	e8 18 d1             	call   0x2241
    5129:	8b 3e 10 07          	mov    di,WORD PTR ds:0x710
    512d:	8b 36 18 07          	mov    si,WORD PTR ds:0x718
    5131:	a0 1a 07             	mov    al,ds:0x71a
    5134:	07                   	pop    es
    5135:	c3                   	ret
    5136:	00 01                	add    BYTE PTR [bx+di],al
    5138:	02 03                	add    al,BYTE PTR [bp+di]
    513a:	04 05                	add    al,0x5
    513c:	06                   	push   es
    513d:	07                   	pop    es
    513e:	10 11                	adc    BYTE PTR [bx+di],dl
    5140:	12 13                	adc    dl,BYTE PTR [bp+di]
    5142:	14 15                	adc    al,0x15
    5144:	16                   	push   ss
    5145:	17                   	pop    ss
    5146:	00 01                	add    BYTE PTR [bx+di],al
    5148:	02 03                	add    al,BYTE PTR [bp+di]
    514a:	04 05                	add    al,0x5
    514c:	14 07                	adc    al,0x7
    514e:	38 39                	cmp    BYTE PTR [bx+di],bh
    5150:	3a 3b                	cmp    bh,BYTE PTR [bp+di]
    5152:	3c 3d                	cmp    al,0x3d
    5154:	3e 3f                	ds aas
    5156:	e9 5e d6             	jmp    0x27b7
    5159:	e9 a0 d6             	jmp    0x27fc
    515c:	f6 06 04 07 18       	test   BYTE PTR ds:0x704,0x18
    5161:	75 f3                	jne    0x5156
    5163:	80 3e ff 06 00       	cmp    BYTE PTR ds:0x6ff,0x0
    5168:	74 28                	je     0x5192
    516a:	a0 3a 07             	mov    al,ds:0x73a
    516d:	56                   	push   si
    516e:	57                   	push   di
    516f:	06                   	push   es
    5170:	1e                   	push   ds
    5171:	1e                   	push   ds
    5172:	07                   	pop    es
    5173:	bf d0 08             	mov    di,0x8d0
    5176:	57                   	push   di
    5177:	c5 36 48 02          	lds    si,DWORD PTR ds:0x248
    517b:	b9 10 00             	mov    cx,0x10
    517e:	f3 a4                	rep movs BYTE PTR es:[di],BYTE PTR ds:[si]
    5180:	aa                   	stos   BYTE PTR es:[di],al
    5181:	5a                   	pop    dx
    5182:	1f                   	pop    ds
    5183:	b0 02                	mov    al,0x2
    5185:	55                   	push   bp
    5186:	56                   	push   si
    5187:	57                   	push   di
    5188:	b4 10                	mov    ah,0x10
    518a:	cd 10                	int    0x10
    518c:	5f                   	pop    di
    518d:	5e                   	pop    si
    518e:	5d                   	pop    bp
    518f:	07                   	pop    es
    5190:	5f                   	pop    di
    5191:	5e                   	pop    si
    5192:	c3                   	ret
    5193:	f6 06 04 07 18       	test   BYTE PTR ds:0x704,0x18
    5198:	75 bf                	jne    0x5159
    519a:	80 3e ff 06 00       	cmp    BYTE PTR ds:0x6ff,0x0
    519f:	74 25                	je     0x51c6
    51a1:	83 f8 ff             	cmp    ax,0xffff
    51a4:	75 04                	jne    0x51aa
    51a6:	3b d0                	cmp    dx,ax
    51a8:	74 1d                	je     0x51c7
    51aa:	ff 16 58 02          	call   WORD PTR ds:0x258
    51ae:	72 16                	jb     0x51c6
    51b0:	32 ff                	xor    bh,bh
    51b2:	88 87 d0 08          	mov    BYTE PTR [bx+0x8d0],al
    51b6:	86 f8                	xchg   al,bh
    51b8:	b0 00                	mov    al,0x0
    51ba:	55                   	push   bp
    51bb:	56                   	push   si
    51bc:	57                   	push   di
    51bd:	b4 10                	mov    ah,0x10
    51bf:	cd 10                	int    0x10
    51c1:	5f                   	pop    di
    51c2:	5e                   	pop    si
    51c3:	5d                   	pop    bp
    51c4:	f8                   	clc
    51c5:	c3                   	ret
    51c6:	f9                   	stc
    51c7:	c3                   	ret
    51c8:	3a 1e 40 02          	cmp    bl,BYTE PTR ds:0x240
    51cc:	77 f8                	ja     0x51c6
    51ce:	83 e2 3f             	and    dx,0x3f
    51d1:	25 3f 3f             	and    ax,0x3f3f
    51d4:	f6 06 04 07 18       	test   BYTE PTR ds:0x704,0x18
    51d9:	75 46                	jne    0x5221
    51db:	b9 04 00             	mov    cx,0x4
    51de:	d3 e8                	shr    ax,cl
    51e0:	d3 ea                	shr    dx,cl
    51e2:	d0 e8                	shr    al,1
    51e4:	d0 d5                	rcl    ch,1
    51e6:	d0 ec                	shr    ah,1
    51e8:	d0 d5                	rcl    ch,1
    51ea:	d0 ea                	shr    dl,1
    51ec:	d0 d5                	rcl    ch,1
    51ee:	d0 e8                	shr    al,1
    51f0:	d0 d5                	rcl    ch,1
    51f2:	d0 ec                	shr    ah,1
    51f4:	d0 d5                	rcl    ch,1
    51f6:	d0 ea                	shr    dl,1
    51f8:	d0 d5                	rcl    ch,1
    51fa:	8a c5                	mov    al,ch
    51fc:	80 3e 41 02 0f       	cmp    BYTE PTR ds:0x241,0xf
    5201:	75 1e                	jne    0x5221
    5203:	24 07                	and    al,0x7
    5205:	80 e5 38             	and    ch,0x38
    5208:	d0 ed                	shr    ch,1
    520a:	d0 ed                	shr    ch,1
    520c:	d0 ed                	shr    ch,1
    520e:	84 c5                	test   ch,al
    5210:	75 0d                	jne    0x521f
    5212:	0a c5                	or     al,ch
    5214:	3c 07                	cmp    al,0x7
    5216:	75 09                	jne    0x5221
    5218:	f6 c5 02             	test   ch,0x2
    521b:	74 04                	je     0x5221
    521d:	32 c0                	xor    al,al
    521f:	0c 10                	or     al,0x10
    5221:	f8                   	clc
    5222:	c3                   	ret
    5223:	57                   	push   di
    5224:	fc                   	cld
    5225:	33 c9                	xor    cx,cx
    5227:	8a 0e 40 02          	mov    cl,BYTE PTR ds:0x240
    522b:	41                   	inc    cx
    522c:	26 ad                	lods   ax,WORD PTR es:[si]
    522e:	92                   	xchg   dx,ax
    522f:	26 ad                	lods   ax,WORD PTR es:[si]
    5231:	92                   	xchg   dx,ax
    5232:	83 fa ff             	cmp    dx,0xffff
    5235:	75 04                	jne    0x523b
    5237:	3b d0                	cmp    dx,ax
    5239:	74 0a                	je     0x5245
    523b:	33 db                	xor    bx,bx
    523d:	51                   	push   cx
    523e:	ff 16 58 02          	call   WORD PTR ds:0x258
    5242:	59                   	pop    cx
    5243:	72 22                	jb     0x5267
    5245:	e2 e5                	loop   0x522c
    5247:	8a 0e 40 02          	mov    cl,BYTE PTR ds:0x240
    524b:	41                   	inc    cx
    524c:	8b d9                	mov    bx,cx
    524e:	4e                   	dec    si
    524f:	4e                   	dec    si
    5250:	fd                   	std
    5251:	4b                   	dec    bx
    5252:	26 ad                	lods   ax,WORD PTR es:[si]
    5254:	99                   	cwd
    5255:	92                   	xchg   dx,ax
    5256:	26 ad                	lods   ax,WORD PTR es:[si]
    5258:	53                   	push   bx
    5259:	51                   	push   cx
    525a:	ff 16 56 02          	call   WORD PTR ds:0x256
    525e:	59                   	pop    cx
    525f:	5b                   	pop    bx
    5260:	72 05                	jb     0x5267
    5262:	e2 ed                	loop   0x5251
    5264:	f8                   	clc
    5265:	eb 01                	jmp    0x5268
    5267:	f9                   	stc
    5268:	fc                   	cld
    5269:	5f                   	pop    di
    526a:	c3                   	ret
    526b:	00 d0                	add    al,dl
    526d:	06                   	push   es
    526e:	08 07                	or     BYTE PTR [bx],al
    5270:	d0 06 08 07          	rol    BYTE PTR ds:0x708,1
    5274:	72 01                	jb     0x5277
    5276:	c3                   	ret
    5277:	ff 0e 0a 07          	dec    WORD PTR ds:0x70a
    527b:	c3                   	ret
    527c:	c3                   	ret
    527d:	a1 0a 07             	mov    ax,ds:0x70a
    5280:	33 06 24 07          	xor    ax,WORD PTR ds:0x724
    5284:	80 e4 60             	and    ah,0x60
    5287:	75 0b                	jne    0x5294
    5289:	a1 0a 07             	mov    ax,ds:0x70a
    528c:	3b 06 24 07          	cmp    ax,WORD PTR ds:0x724
    5290:	73 02                	jae    0x5294
    5292:	f9                   	stc
    5293:	c3                   	ret
    5294:	a1 0a 07             	mov    ax,ds:0x70a
    5297:	2b 06 a4 08          	sub    ax,WORD PTR ds:0x8a4
    529b:	73 05                	jae    0x52a2
    529d:	03 06 a8 08          	add    ax,WORD PTR ds:0x8a8
    52a1:	f8                   	clc
    52a2:	a3 0a 07             	mov    ds:0x70a,ax
    52a5:	c3                   	ret
    52a6:	a1 0a 07             	mov    ax,ds:0x70a
    52a9:	33 06 28 07          	xor    ax,WORD PTR ds:0x728
    52ad:	80 e4 60             	and    ah,0x60
    52b0:	75 0b                	jne    0x52bd
    52b2:	a1 0a 07             	mov    ax,ds:0x70a
    52b5:	3b 06 28 07          	cmp    ax,WORD PTR ds:0x728
    52b9:	72 02                	jb     0x52bd
    52bb:	f9                   	stc
    52bc:	c3                   	ret
    52bd:	a1 0a 07             	mov    ax,ds:0x70a
    52c0:	2b 06 a6 08          	sub    ax,WORD PTR ds:0x8a6
    52c4:	73 05                	jae    0x52cb
    52c6:	03 06 a8 08          	add    ax,WORD PTR ds:0x8a8
    52ca:	f8                   	clc
    52cb:	a3 0a 07             	mov    ds:0x70a,ax
    52ce:	c3                   	ret
    52cf:	a1 0a 07             	mov    ax,ds:0x70a
    52d2:	80 e4 1f             	and    ah,0x1f
    52d5:	99                   	cwd
    52d6:	f7 36 5e 02          	div    WORD PTR ds:0x25e
    52da:	f7 da                	neg    dx
    52dc:	03 16 0a 07          	add    dx,WORD PTR ds:0x70a
    52e0:	a1 34 07             	mov    ax,ds:0x734
    52e3:	03 c2                	add    ax,dx
    52e5:	a3 2c 07             	mov    ds:0x72c,ax
    52e8:	a1 36 07             	mov    ax,ds:0x736
    52eb:	03 c2                	add    ax,dx
    52ed:	a3 30 07             	mov    ds:0x730,ax
    52f0:	c3                   	ret
    52f1:	00 03                	add    BYTE PTR [bp+di],al
    52f3:	00 08                	add    BYTE PTR [bx+si],cl
    52f5:	00 50 19             	add    BYTE PTR [bx+si+0x19],dl
    52f8:	d0 02                	rol    BYTE PTR [bp+si],1
    52fa:	5c                   	pop    sp
    52fb:	01 00                	add    WORD PTR [bx+si],ax
    52fd:	b0 01                	mov    al,0x1
    52ff:	ff 20                	jmp    WORD PTR [bx+si]
    5301:	00 08                	add    BYTE PTR [bx+si],cl
    5303:	01 01                	add    WORD PTR [bx+di],ax
    5305:	00 00                	add    BYTE PTR [bx+si],al
    5307:	00 00                	add    BYTE PTR [bx+si],al
    5309:	00 00                	add    BYTE PTR [bx+si],al
    530b:	00 00                	add    BYTE PTR [bx+si],al
    530d:	00 06 41 0f          	add    BYTE PTR ds:0xf41,al
    5311:	41                   	inc    cx
    5312:	e3 0e                	jcxz   0x5322
    5314:	e3 0e                	jcxz   0x5324
    5316:	e3 0e                	jcxz   0x5326
    5318:	e3 0e                	jcxz   0x5328
    531a:	01 01                	add    WORD PTR [bx+di],ax
    531c:	5a                   	pop    dx
    531d:	00 80 01 08          	add    BYTE PTR [bx+si+0x801],al
    5321:	00 03                	add    BYTE PTR [bp+di],al
    5323:	07                   	pop    es
    5324:	00 a5 00 8d          	add    BYTE PTR [di-0x7300],ah
    5328:	01 2d                	add    WORD PTR [di],bp
    532a:	41                   	inc    cx
    532b:	f0 3f                	lock aas
    532d:	fd                   	std
    532e:	3f                   	aas
    532f:	14 40                	adc    al,0x40
    5331:	26 40                	es inc ax
    5333:	3d 40 e4             	cmp    ax,0xe440
    5336:	2f                   	das
    5337:	2f                   	das
    5338:	30 4a 30             	xor    BYTE PTR [bp+si+0x30],cl
    533b:	5b                   	pop    bx
    533c:	30 71 30             	xor    BYTE PTR [bx+di+0x30],dh
    533f:	75 30                	jne    0x5371
    5341:	10 34                	adc    BYTE PTR [si],dh
    5343:	a5                   	movs   WORD PTR es:[di],WORD PTR ds:[si]
    5344:	34 f9                	xor    al,0xf9
    5346:	34 8a                	xor    al,0x8a
    5348:	30 bf 30 e5          	xor    BYTE PTR [bx-0x1ad0],bh
    534c:	30 47 31             	xor    BYTE PTR [bx+0x31],al
    534f:	4f                   	dec    di
    5350:	40                   	inc    ax
    5351:	05 32 62             	add    ax,0x6232
    5354:	32 f6                	xor    dh,dh
    5356:	32 f6                	xor    dh,dh
    5358:	06                   	push   es
    5359:	04 07                	add    al,0x7
    535b:	20 f9                	and    cl,bh
    535d:	74 26                	je     0x5385
    535f:	bb 72 40             	mov    bx,0x4072
    5362:	b9 65 00             	mov    cx,0x65
    5365:	e8 fe cd             	call   0x2166
    5368:	c7 06 a4 08 00 20    	mov    WORD PTR ds:0x8a4,0x2000
    536e:	c7 06 a6 08 a6 5f    	mov    WORD PTR ds:0x8a6,0x5fa6
    5374:	c7 06 a8 08 a6 7f    	mov    WORD PTR ds:0x8a8,0x7fa6
    537a:	a1 06 07             	mov    ax,ds:0x706
    537d:	d0 c0                	rol    al,1
    537f:	d0 c0                	rol    al,1
    5381:	20 06 45 02          	and    BYTE PTR ds:0x245,al
    5385:	c3                   	ret
    5386:	a0 36 02             	mov    al,ds:0x236
    5389:	b4 00                	mov    ah,0x0
    538b:	e8 08 cd             	call   0x2096
    538e:	c3                   	ret
    538f:	a3 32 02             	mov    ds:0x232,ax
    5392:	50                   	push   ax
    5393:	8a c4                	mov    al,ah
    5395:	55                   	push   bp
    5396:	56                   	push   si
    5397:	57                   	push   di
    5398:	b4 05                	mov    ah,0x5
    539a:	cd 10                	int    0x10
    539c:	5f                   	pop    di
    539d:	5e                   	pop    si
    539e:	5d                   	pop    bp
    539f:	58                   	pop    ax
    53a0:	98                   	cbw
    53a1:	f7 26 43 02          	mul    WORD PTR ds:0x243
    53a5:	03 06 3e 02          	add    ax,WORD PTR ds:0x23e
    53a9:	a3 0c 07             	mov    ds:0x70c,ax
    53ac:	c3                   	ret
    53ad:	33 c0                	xor    ax,ax
    53af:	d1 ea                	shr    dx,1
    53b1:	d1 d8                	rcr    ax,1
    53b3:	d1 ea                	shr    dx,1
    53b5:	d1 d8                	rcr    ax,1
    53b7:	d1 e8                	shr    ax,1
    53b9:	8b da                	mov    bx,dx
    53bb:	d1 e2                	shl    dx,1
    53bd:	d1 e2                	shl    dx,1
    53bf:	03 d3                	add    dx,bx
    53c1:	d1 e2                	shl    dx,1
    53c3:	8b da                	mov    bx,dx
    53c5:	d1 e2                	shl    dx,1
    53c7:	d1 e2                	shl    dx,1
    53c9:	d1 e2                	shl    dx,1
    53cb:	03 d3                	add    dx,bx
    53cd:	03 d0                	add    dx,ax
    53cf:	8b c1                	mov    ax,cx
    53d1:	d1 e8                	shr    ax,1
    53d3:	d1 e8                	shr    ax,1
    53d5:	d1 e8                	shr    ax,1
    53d7:	03 d0                	add    dx,ax
    53d9:	89 16 0a 07          	mov    WORD PTR ds:0x70a,dx
    53dd:	80 e1 07             	and    cl,0x7
    53e0:	b5 80                	mov    ch,0x80
    53e2:	d2 ed                	shr    ch,cl
    53e4:	88 2e 08 07          	mov    BYTE PTR ds:0x708,ch
    53e8:	c3                   	ret
    53e9:	00 81 3e d6          	add    BYTE PTR [bx+di-0x29c2],al
    53ed:	05 d6 d6             	add    ax,0xd6d6
    53f0:	75 05                	jne    0x53f7
    53f2:	9a 20 00 40 05       	call   0x540:0x20
    53f7:	c3                   	ret
    53f8:	00 00                	add    BYTE PTR [bx+si],al
    53fa:	00 00                	add    BYTE PTR [bx+si],al
    53fc:	00 00                	add    BYTE PTR [bx+si],al
    53fe:	00 00                	add    BYTE PTR [bx+si],al
    5400:	00 00                	add    BYTE PTR [bx+si],al
    5402:	00 00                	add    BYTE PTR [bx+si],al
    5404:	00 00                	add    BYTE PTR [bx+si],al
    5406:	00 00                	add    BYTE PTR [bx+si],al
    5408:	00 00                	add    BYTE PTR [bx+si],al
    540a:	00 00                	add    BYTE PTR [bx+si],al
    540c:	00 00                	add    BYTE PTR [bx+si],al
    540e:	00 00                	add    BYTE PTR [bx+si],al
    5410:	c3                   	ret
    5411:	e8 fc ff             	call   0x5410
    5414:	cb                   	retf
    5415:	00 00                	add    BYTE PTR [bx+si],al
    5417:	00 00                	add    BYTE PTR [bx+si],al
    5419:	00 00                	add    BYTE PTR [bx+si],al
    541b:	00 00                	add    BYTE PTR [bx+si],al
    541d:	00 00                	add    BYTE PTR [bx+si],al
    541f:	00 53 bb             	add    BYTE PTR [bp+di-0x45],dl
    5422:	ff                   	(bad)
    5423:	ff                   	(bad)
    5424:	ff 16 d8 05          	call   WORD PTR ds:0x5d8
    5428:	5b                   	pop    bx
    5429:	cb                   	retf
    542a:	b4 30                	mov    ah,0x30
    542c:	cd 21                	int    0x21
    542e:	3c 02                	cmp    al,0x2
    5430:	73 05                	jae    0x5437
    5432:	33 c0                	xor    ax,ax
    5434:	06                   	push   es
    5435:	50                   	push   ax
    5436:	cb                   	retf
    5437:	bf 84 08             	mov    di,0x884
    543a:	8b 36 02 00          	mov    si,WORD PTR ds:0x2
    543e:	2b f7                	sub    si,di
    5440:	81 fe 00 10          	cmp    si,0x1000
    5444:	72 03                	jb     0x5449
    5446:	be 00 10             	mov    si,0x1000
    5449:	fa                   	cli
    544a:	8e d7                	mov    ss,di
    544c:	81 c4 ee 08          	add    sp,0x8ee
    5450:	fb                   	sti
    5451:	73 12                	jae    0x5465
    5453:	16                   	push   ss
    5454:	1f                   	pop    ds
    5455:	0e                   	push   cs
    5456:	e8 af 07             	call   0x5c08
    5459:	33 c0                	xor    ax,ax
    545b:	50                   	push   ax
    545c:	0e                   	push   cs
    545d:	e8 67 0a             	call   0x5ec7
    5460:	b8 ff 4c             	mov    ax,0x4cff
    5463:	cd 21                	int    0x21
    5465:	36 a3 e2 02          	mov    ss:0x2e2,ax
    5469:	8b c6                	mov    ax,si
    546b:	b1 04                	mov    cl,0x4
    546d:	d3 e0                	shl    ax,cl
    546f:	48                   	dec    ax
    5470:	36 a3 a2 02          	mov    ss:0x2a2,ax
    5474:	bb a4 02             	mov    bx,0x2a4
    5477:	36 8c 17             	mov    WORD PTR ss:[bx],ss
    547a:	83 e4 fe             	and    sp,0xfffe
    547d:	36 89 67 04          	mov    WORD PTR ss:[bx+0x4],sp
    5481:	b8 fe ff             	mov    ax,0xfffe
    5484:	50                   	push   ax
    5485:	36 89 67 0a          	mov    WORD PTR ss:[bx+0xa],sp
    5489:	f7 d0                	not    ax
    548b:	50                   	push   ax
    548c:	36 89 67 06          	mov    WORD PTR ss:[bx+0x6],sp
    5490:	36 89 67 08          	mov    WORD PTR ss:[bx+0x8],sp
    5494:	36 89 26 9e 02       	mov    WORD PTR ss:0x29e,sp
    5499:	03 f7                	add    si,di
    549b:	89 36 02 00          	mov    WORD PTR ds:0x2,si
    549f:	8c c3                	mov    bx,es
    54a1:	2b de                	sub    bx,si
    54a3:	f7 db                	neg    bx
    54a5:	b4 4a                	mov    ah,0x4a
    54a7:	cd 21                	int    0x21
    54a9:	36 8c 1e e0 02       	mov    WORD PTR ss:0x2e0,ds
    54ae:	16                   	push   ss
    54af:	07                   	pop    es
    54b0:	fc                   	cld
    54b1:	bf f0 06             	mov    di,0x6f0
    54b4:	b9 f0 08             	mov    cx,0x8f0
    54b7:	2b cf                	sub    cx,di
    54b9:	33 c0                	xor    ax,ax
    54bb:	f3 aa                	rep stos BYTE PTR es:[di],al
    54bd:	16                   	push   ss
    54be:	1f                   	pop    ds
    54bf:	8b 0e e2 05          	mov    cx,WORD PTR ds:0x5e2
    54c3:	e3 02                	jcxz   0x54c7
    54c5:	ff d1                	call   cx
    54c7:	9a fc 09 40 05       	call   0x540:0x9fc
    54cc:	9a 54 08 40 05       	call   0x540:0x854
    54d1:	33 ed                	xor    bp,bp
    54d3:	9a 36 01 40 05       	call   0x540:0x136
    54d8:	16                   	push   ss
    54d9:	1f                   	pop    ds
    54da:	ff 36 06 03          	push   WORD PTR ds:0x306
    54de:	ff 36 04 03          	push   WORD PTR ds:0x304
    54e2:	ff 36 02 03          	push   WORD PTR ds:0x302
    54e6:	ff 36 00 03          	push   WORD PTR ds:0x300
    54ea:	ff 36 fe 02          	push   WORD PTR ds:0x2fe
    54ee:	9a 00 00 00 00       	call   0x0:0x0
    54f3:	50                   	push   ax
    54f4:	0e                   	push   cs
    54f5:	e8 07 01             	call   0x55ff
    54f8:	c3                   	ret
    54f9:	2e a1 34 01          	mov    ax,cs:0x134
    54fd:	8e d8                	mov    ds,ax
    54ff:	b8 03 00             	mov    ax,0x3
    5502:	c7 06 a0 02 ff 01    	mov    WORD PTR ds:0x2a0,0x1ff
    5508:	50                   	push   ax
    5509:	2e 8b 1e 34 01       	mov    bx,WORD PTR cs:0x134
    550e:	8e db                	mov    ds,bx
    5510:	9a 54 0b 40 05       	call   0x540:0xb54
    5515:	0e                   	push   cs
    5516:	e8 ef 06             	call   0x5c08
    5519:	0e                   	push   cs
    551a:	e8 aa 09             	call   0x5ec7
    551d:	81 3e d6 05 d6 d6    	cmp    WORD PTR ds:0x5d6,0xd6d6
    5523:	75 06                	jne    0x552b
    5525:	58                   	pop    ax
    5526:	50                   	push   ax
    5527:	ff 16 da 05          	call   WORD PTR ds:0x5da
    552b:	b8 ff 00             	mov    ax,0xff
    552e:	50                   	push   ax
    552f:	0e                   	push   cs
    5530:	ff 16 a0 02          	call   WORD PTR ds:0x2a0
    5534:	84 08                	test   BYTE PTR [bx+si],cl
    5536:	b8 00 35             	mov    ax,0x3500
    5539:	cd 21                	int    0x21
    553b:	89 1e cc 02          	mov    WORD PTR ds:0x2cc,bx
    553f:	8c 06 ce 02          	mov    WORD PTR ds:0x2ce,es
    5543:	0e                   	push   cs
    5544:	1f                   	pop    ds
    5545:	b8 00 25             	mov    ax,0x2500
    5548:	ba f9 00             	mov    dx,0xf9
    554b:	cd 21                	int    0x21
    554d:	16                   	push   ss
    554e:	1f                   	pop    ds
    554f:	8b 0e e8 05          	mov    cx,WORD PTR ds:0x5e8
    5553:	e3 29                	jcxz   0x557e
    5555:	8e 06 e0 02          	mov    es,WORD PTR ds:0x2e0
    5559:	26 8b 36 2c 00       	mov    si,WORD PTR es:0x2c
    555e:	a1 ea 05             	mov    ax,ds:0x5ea
    5561:	8b 16 ec 05          	mov    dx,WORD PTR ds:0x5ec
    5565:	33 db                	xor    bx,bx
    5567:	ff 1e e6 05          	call   DWORD PTR ds:0x5e6
    556b:	73 03                	jae    0x5570
    556d:	e9 ba 06             	jmp    0x5c2a
    5570:	a1 ee 05             	mov    ax,ds:0x5ee
    5573:	8b 16 f0 05          	mov    dx,WORD PTR ds:0x5f0
    5577:	bb 03 00             	mov    bx,0x3
    557a:	ff 1e e6 05          	call   DWORD PTR ds:0x5e6
    557e:	8e 06 e0 02          	mov    es,WORD PTR ds:0x2e0
    5582:	26 8b 0e 2c 00       	mov    cx,WORD PTR es:0x2c
    5587:	e3 3e                	jcxz   0x55c7
    5589:	8e c1                	mov    es,cx
    558b:	33 ff                	xor    di,di
    558d:	26 80 3d 00          	cmp    BYTE PTR es:[di],0x0
    5591:	74 34                	je     0x55c7
    5593:	b9 0d 00             	mov    cx,0xd
    5596:	be be 02             	mov    si,0x2be
    5599:	f3 a6                	repz cmps BYTE PTR ds:[si],BYTE PTR es:[di]
    559b:	74 0b                	je     0x55a8
    559d:	b9 ff 7f             	mov    cx,0x7fff
    55a0:	33 c0                	xor    ax,ax
    55a2:	f2 ae                	repnz scas al,BYTE PTR es:[di]
    55a4:	75 21                	jne    0x55c7
    55a6:	eb e5                	jmp    0x558d
    55a8:	06                   	push   es
    55a9:	1e                   	push   ds
    55aa:	07                   	pop    es
    55ab:	1f                   	pop    ds
    55ac:	8b f7                	mov    si,di
    55ae:	bf ea 02             	mov    di,0x2ea
    55b1:	b1 04                	mov    cl,0x4
    55b3:	ac                   	lods   al,BYTE PTR ds:[si]
    55b4:	2c 41                	sub    al,0x41
    55b6:	72 0d                	jb     0x55c5
    55b8:	d2 e0                	shl    al,cl
    55ba:	92                   	xchg   dx,ax
    55bb:	ac                   	lods   al,BYTE PTR ds:[si]
    55bc:	2c 41                	sub    al,0x41
    55be:	72 05                	jb     0x55c5
    55c0:	0a c2                	or     al,dl
    55c2:	aa                   	stos   BYTE PTR es:[di],al
    55c3:	eb ee                	jmp    0x55b3
    55c5:	16                   	push   ss
    55c6:	1f                   	pop    ds
    55c7:	bb 04 00             	mov    bx,0x4
    55ca:	80 a7 ea 02 bf       	and    BYTE PTR [bx+0x2ea],0xbf
    55cf:	b8 00 44             	mov    ax,0x4400
    55d2:	cd 21                	int    0x21
    55d4:	72 0a                	jb     0x55e0
    55d6:	f6 c2 80             	test   dl,0x80
    55d9:	74 05                	je     0x55e0
    55db:	80 8f ea 02 40       	or     BYTE PTR [bx+0x2ea],0x40
    55e0:	4b                   	dec    bx
    55e1:	79 e7                	jns    0x55ca
    55e3:	be ce 05             	mov    si,0x5ce
    55e6:	bf d2 05             	mov    di,0x5d2
    55e9:	e8 b3 00             	call   0x569f
    55ec:	be f2 05             	mov    si,0x5f2
    55ef:	bf f2 05             	mov    di,0x5f2
    55f2:	e8 aa 00             	call   0x569f
    55f5:	be f6 05             	mov    si,0x5f6
    55f8:	bf f6 05             	mov    di,0x5f6
    55fb:	e8 a1 00             	call   0x569f
    55fe:	cb                   	retf
    55ff:	55                   	push   bp
    5600:	8b ec                	mov    bp,sp
    5602:	33 c9                	xor    cx,cx
    5604:	eb 1a                	jmp    0x5620
    5606:	55                   	push   bp
    5607:	8b ec                	mov    bp,sp
    5609:	b9 01 00             	mov    cx,0x1
    560c:	eb 12                	jmp    0x5620
    560e:	55                   	push   bp
    560f:	8b ec                	mov    bp,sp
    5611:	56                   	push   si
    5612:	57                   	push   di
    5613:	b9 00 01             	mov    cx,0x100
    5616:	eb 08                	jmp    0x5620
    5618:	55                   	push   bp
    5619:	8b ec                	mov    bp,sp
    561b:	56                   	push   si
    561c:	57                   	push   di
    561d:	b9 01 01             	mov    cx,0x101
    5620:	88 2e 15 03          	mov    BYTE PTR ds:0x315,ch
    5624:	51                   	push   cx
    5625:	0a c9                	or     cl,cl
    5627:	75 1e                	jne    0x5647
    5629:	be ee 08             	mov    si,0x8ee
    562c:	bf ee 08             	mov    di,0x8ee
    562f:	e8 6d 00             	call   0x569f
    5632:	be f2 05             	mov    si,0x5f2
    5635:	bf f6 05             	mov    di,0x5f6
    5638:	e8 64 00             	call   0x569f
    563b:	81 3e d6 05 d6 d6    	cmp    WORD PTR ds:0x5d6,0xd6d6
    5641:	75 04                	jne    0x5647
    5643:	ff 16 dc 05          	call   WORD PTR ds:0x5dc
    5647:	be f6 05             	mov    si,0x5f6
    564a:	bf f6 05             	mov    di,0x5f6
    564d:	e8 4f 00             	call   0x569f
    5650:	be d2 05             	mov    si,0x5d2
    5653:	bf d6 05             	mov    di,0x5d6
    5656:	e8 46 00             	call   0x569f
    5659:	9a 30 08 40 05       	call   0x540:0x830
    565e:	0b c0                	or     ax,ax
    5660:	74 11                	je     0x5673
    5662:	58                   	pop    ax
    5663:	0a e4                	or     ah,ah
    5665:	50                   	push   ax
    5666:	75 0b                	jne    0x5673
    5668:	83 7e 06 00          	cmp    WORD PTR [bp+0x6],0x0
    566c:	75 05                	jne    0x5673
    566e:	c7 46 06 ff 00       	mov    WORD PTR [bp+0x6],0xff
    5673:	e8 10 00             	call   0x5686
    5676:	58                   	pop    ax
    5677:	0a e4                	or     ah,ah
    5679:	75 07                	jne    0x5682
    567b:	8b 46 06             	mov    ax,WORD PTR [bp+0x6]
    567e:	b4 4c                	mov    ah,0x4c
    5680:	cd 21                	int    0x21
    5682:	5f                   	pop    di
    5683:	5e                   	pop    si
    5684:	5d                   	pop    bp
    5685:	cb                   	retf
    5686:	8b 0e e8 05          	mov    cx,WORD PTR ds:0x5e8
    568a:	e3 07                	jcxz   0x5693
    568c:	bb 02 00             	mov    bx,0x2
    568f:	ff 1e e6 05          	call   DWORD PTR ds:0x5e6
    5693:	1e                   	push   ds
    5694:	c5 16 cc 02          	lds    dx,DWORD PTR ds:0x2cc
    5698:	b8 00 25             	mov    ax,0x2500
    569b:	cd 21                	int    0x21
    569d:	1f                   	pop    ds
    569e:	c3                   	ret
    569f:	3b f7                	cmp    si,di
    56a1:	73 0e                	jae    0x56b1
    56a3:	83 ef 04             	sub    di,0x4
    56a6:	8b 05                	mov    ax,WORD PTR [di]
    56a8:	0b 45 02             	or     ax,WORD PTR [di+0x2]
    56ab:	74 f2                	je     0x569f
    56ad:	ff 1d                	call   DWORD PTR [di]
    56af:	eb ee                	jmp    0x569f
    56b1:	c3                   	ret
    56b2:	59                   	pop    cx
    56b3:	5a                   	pop    dx
    56b4:	8b dc                	mov    bx,sp
    56b6:	2b d8                	sub    bx,ax
    56b8:	72 0b                	jb     0x56c5
    56ba:	3b 1e 1a 03          	cmp    bx,WORD PTR ds:0x31a
    56be:	72 05                	jb     0x56c5
    56c0:	8b e3                	mov    sp,bx
    56c2:	52                   	push   dx
    56c3:	51                   	push   cx
    56c4:	cb                   	retf
    56c5:	52                   	push   dx
    56c6:	51                   	push   cx
    56c7:	a1 16 03             	mov    ax,ds:0x316
    56ca:	40                   	inc    ax
    56cb:	75 05                	jne    0x56d2
    56cd:	33 c0                	xor    ax,ax
    56cf:	e9 36 fe             	jmp    0x5508
    56d2:	ff 2e 16 03          	jmp    DWORD PTR ds:0x316
    56d6:	55                   	push   bp
    56d7:	8b ec                	mov    bp,sp
    56d9:	83 ec 10             	sub    sp,0x10
    56dc:	57                   	push   di
    56dd:	56                   	push   si
    56de:	bf ff ff             	mov    di,0xffff
    56e1:	8b 46 06             	mov    ax,WORD PTR [bp+0x6]
    56e4:	8b f0                	mov    si,ax
    56e6:	8b d8                	mov    bx,ax
    56e8:	f6 47 0a 40          	test   BYTE PTR [bx+0xa],0x40
    56ec:	74 08                	je     0x56f6
    56ee:	c6 47 0a 00          	mov    BYTE PTR [bx+0xa],0x0
    56f2:	e9 a7 00             	jmp    0x579c
    56f5:	90                   	nop
    56f6:	f6 44 0a 83          	test   BYTE PTR [si+0xa],0x83
    56fa:	75 03                	jne    0x56ff
    56fc:	e9 99 00             	jmp    0x5798
    56ff:	1e                   	push   ds
    5700:	56                   	push   si
    5701:	e8 6e 0c             	call   0x6372
    5704:	83 c4 04             	add    sp,0x4
    5707:	8b f8                	mov    di,ax
    5709:	8b de                	mov    bx,si
    570b:	81 eb 3e 03          	sub    bx,0x33e
    570f:	8b 87 32 04          	mov    ax,WORD PTR [bx+0x432]
    5713:	89 46 fe             	mov    WORD PTR [bp-0x2],ax
    5716:	1e                   	push   ds
    5717:	56                   	push   si
    5718:	e8 c3 09             	call   0x60de
    571b:	83 c4 04             	add    sp,0x4
    571e:	8a 44 0b             	mov    al,BYTE PTR [si+0xb]
    5721:	2a e4                	sub    ah,ah
    5723:	50                   	push   ax
    5724:	9a ae 15 40 05       	call   0x540:0x15ae
    5729:	83 c4 02             	add    sp,0x2
    572c:	0b c0                	or     ax,ax
    572e:	7c 65                	jl     0x5795
    5730:	83 7e fe 00          	cmp    WORD PTR [bp-0x2],0x0
    5734:	74 62                	je     0x5798
    5736:	b8 1c 03             	mov    ax,0x31c
    5739:	1e                   	push   ds
    573a:	50                   	push   ax
    573b:	8d 4e f4             	lea    cx,[bp-0xc]
    573e:	16                   	push   ss
    573f:	51                   	push   cx
    5740:	9a 8c 04 40 05       	call   0x540:0x48c
    5745:	83 c4 08             	add    sp,0x8
    5748:	8d 46 f6             	lea    ax,[bp-0xa]
    574b:	89 46 f0             	mov    WORD PTR [bp-0x10],ax
    574e:	8c 56 f2             	mov    WORD PTR [bp-0xe],ss
    5751:	80 7e f4 5c          	cmp    BYTE PTR [bp-0xc],0x5c
    5755:	74 15                	je     0x576c
    5757:	b8 1e 03             	mov    ax,0x31e
    575a:	1e                   	push   ds
    575b:	50                   	push   ax
    575c:	8d 46 f4             	lea    ax,[bp-0xc]
    575f:	16                   	push   ss
    5760:	50                   	push   ax
    5761:	9a 38 04 40 05       	call   0x540:0x438
    5766:	83 c4 08             	add    sp,0x8
    5769:	eb 04                	jmp    0x576f
    576b:	90                   	nop
    576c:	ff 4e f0             	dec    WORD PTR [bp-0x10]
    576f:	b8 0a 00             	mov    ax,0xa
    5772:	50                   	push   ax
    5773:	ff 76 f2             	push   WORD PTR [bp-0xe]
    5776:	ff 76 f0             	push   WORD PTR [bp-0x10]
    5779:	ff 76 fe             	push   WORD PTR [bp-0x2]
    577c:	9a a6 16 40 05       	call   0x540:0x16a6
    5781:	83 c4 08             	add    sp,0x8
    5784:	8d 46 f4             	lea    ax,[bp-0xc]
    5787:	16                   	push   ss
    5788:	50                   	push   ax
    5789:	9a c2 16 40 05       	call   0x540:0x16c2
    578e:	83 c4 04             	add    sp,0x4
    5791:	0b c0                	or     ax,ax
    5793:	74 03                	je     0x5798
    5795:	bf ff ff             	mov    di,0xffff
    5798:	c6 44 0a 00          	mov    BYTE PTR [si+0xa],0x0
    579c:	8b c7                	mov    ax,di
    579e:	5e                   	pop    si
    579f:	5f                   	pop    di
    57a0:	8b e5                	mov    sp,bp
    57a2:	5d                   	pop    bp
    57a3:	cb                   	retf
    57a4:	55                   	push   bp
    57a5:	8b ec                	mov    bp,sp
    57a7:	83 ec 08             	sub    sp,0x8
    57aa:	9a 60 15 40 05       	call   0x540:0x1560
    57af:	89 56 fe             	mov    WORD PTR [bp-0x2],dx
    57b2:	0b d0                	or     dx,ax
    57b4:	75 06                	jne    0x57bc
    57b6:	33 c0                	xor    ax,ax
    57b8:	99                   	cwd
    57b9:	eb 19                	jmp    0x57d4
    57bb:	90                   	nop
    57bc:	ff 76 fe             	push   WORD PTR [bp-0x2]
    57bf:	50                   	push   ax
    57c0:	ff 76 0e             	push   WORD PTR [bp+0xe]
    57c3:	ff 76 0c             	push   WORD PTR [bp+0xc]
    57c6:	ff 76 0a             	push   WORD PTR [bp+0xa]
    57c9:	ff 76 08             	push   WORD PTR [bp+0x8]
    57cc:	ff 76 06             	push   WORD PTR [bp+0x6]
    57cf:	9a 16 0d 40 05       	call   0x540:0xd16
    57d4:	8b e5                	mov    sp,bp
    57d6:	5d                   	pop    bp
    57d7:	cb                   	retf
    57d8:	55                   	push   bp
    57d9:	8b ec                	mov    bp,sp
    57db:	33 c0                	xor    ax,ax
    57dd:	50                   	push   ax
    57de:	ff 76 0c             	push   WORD PTR [bp+0xc]
    57e1:	ff 76 0a             	push   WORD PTR [bp+0xa]
    57e4:	ff 76 08             	push   WORD PTR [bp+0x8]
    57e7:	ff 76 06             	push   WORD PTR [bp+0x6]
    57ea:	9a a4 03 40 05       	call   0x540:0x3a4
    57ef:	8b e5                	mov    sp,bp
    57f1:	5d                   	pop    bp
    57f2:	cb                   	retf
    57f3:	90                   	nop
    57f4:	55                   	push   bp
    57f5:	8b ec                	mov    bp,sp
    57f7:	83 ec 06             	sub    sp,0x6
    57fa:	57                   	push   di
    57fb:	b9 4a 03             	mov    cx,0x34a
    57fe:	1e                   	push   ds
    57ff:	51                   	push   cx
    5800:	e8 4f 0a             	call   0x6252
    5803:	83 c4 04             	add    sp,0x4
    5806:	8b f8                	mov    di,ax
    5808:	8d 46 0a             	lea    ax,[bp+0xa]
    580b:	16                   	push   ss
    580c:	50                   	push   ax
    580d:	ff 76 08             	push   WORD PTR [bp+0x8]
    5810:	ff 76 06             	push   WORD PTR [bp+0x6]
    5813:	b8 4a 03             	mov    ax,0x34a
    5816:	1e                   	push   ds
    5817:	50                   	push   ax
    5818:	9a 76 10 40 05       	call   0x540:0x1076
    581d:	83 c4 0c             	add    sp,0xc
    5820:	89 46 fa             	mov    WORD PTR [bp-0x6],ax
    5823:	b8 4a 03             	mov    ax,0x34a
    5826:	1e                   	push   ds
    5827:	50                   	push   ax
    5828:	57                   	push   di
    5829:	e8 a7 0a             	call   0x62d3
    582c:	83 c4 06             	add    sp,0x6
    582f:	8b 46 fa             	mov    ax,WORD PTR [bp-0x6]
    5832:	5f                   	pop    di
    5833:	8b e5                	mov    sp,bp
    5835:	5d                   	pop    bp
    5836:	cb                   	retf
    5837:	90                   	nop
    5838:	55                   	push   bp
    5839:	8b ec                	mov    bp,sp
    583b:	8b d7                	mov    dx,di
    583d:	8b de                	mov    bx,si
    583f:	1e                   	push   ds
    5840:	c4 7e 06             	les    di,DWORD PTR [bp+0x6]
    5843:	33 c0                	xor    ax,ax
    5845:	b9 ff ff             	mov    cx,0xffff
    5848:	f2 ae                	repnz scas al,BYTE PTR es:[di]
    584a:	8d 75 ff             	lea    si,[di-0x1]
    584d:	c4 7e 0a             	les    di,DWORD PTR [bp+0xa]
    5850:	b9 ff ff             	mov    cx,0xffff
    5853:	f2 ae                	repnz scas al,BYTE PTR es:[di]
    5855:	f7 d1                	not    cx
    5857:	74 03                	je     0x585c
    5859:	2b f9                	sub    di,cx
    585b:	41                   	inc    cx
    585c:	2b f9                	sub    di,cx
    585e:	8c c0                	mov    ax,es
    5860:	8e d8                	mov    ds,ax
    5862:	8e 46 08             	mov    es,WORD PTR [bp+0x8]
    5865:	87 fe                	xchg   si,di
    5867:	8b 46 06             	mov    ax,WORD PTR [bp+0x6]
    586a:	0b c9                	or     cx,cx
    586c:	75 05                	jne    0x5873
    586e:	a5                   	movs   WORD PTR es:[di],WORD PTR ds:[si]
    586f:	49                   	dec    cx
    5870:	49                   	dec    cx
    5871:	eb 08                	jmp    0x587b
    5873:	f7 c6 01 00          	test   si,0x1
    5877:	74 02                	je     0x587b
    5879:	a4                   	movs   BYTE PTR es:[di],BYTE PTR ds:[si]
    587a:	49                   	dec    cx
    587b:	d1 e9                	shr    cx,1
    587d:	f3 a5                	rep movs WORD PTR es:[di],WORD PTR ds:[si]
    587f:	13 c9                	adc    cx,cx
    5881:	f3 a4                	rep movs BYTE PTR es:[di],BYTE PTR ds:[si]
    5883:	8b f3                	mov    si,bx
    5885:	8b fa                	mov    di,dx
    5887:	1f                   	pop    ds
    5888:	8c c2                	mov    dx,es
    588a:	5d                   	pop    bp
    588b:	cb                   	retf
    588c:	55                   	push   bp
    588d:	8b ec                	mov    bp,sp
    588f:	8b d7                	mov    dx,di
    5891:	8b de                	mov    bx,si
    5893:	1e                   	push   ds
    5894:	c5 76 0a             	lds    si,DWORD PTR [bp+0xa]
    5897:	8b fe                	mov    di,si
    5899:	8c d8                	mov    ax,ds
    589b:	8e c0                	mov    es,ax
    589d:	33 c0                	xor    ax,ax
    589f:	b9 ff ff             	mov    cx,0xffff
    58a2:	f2 ae                	repnz scas al,BYTE PTR es:[di]
    58a4:	f7 d1                	not    cx
    58a6:	c4 7e 06             	les    di,DWORD PTR [bp+0x6]
    58a9:	8b c7                	mov    ax,di
    58ab:	74 04                	je     0x58b1
    58ad:	a5                   	movs   WORD PTR es:[di],WORD PTR ds:[si]
    58ae:	49                   	dec    cx
    58af:	eb 06                	jmp    0x58b7
    58b1:	a8 01                	test   al,0x1
    58b3:	74 02                	je     0x58b7
    58b5:	a4                   	movs   BYTE PTR es:[di],BYTE PTR ds:[si]
    58b6:	49                   	dec    cx
    58b7:	d1 e9                	shr    cx,1
    58b9:	f3 a5                	rep movs WORD PTR es:[di],WORD PTR ds:[si]
    58bb:	13 c9                	adc    cx,cx
    58bd:	f3 a4                	rep movs BYTE PTR es:[di],BYTE PTR ds:[si]
    58bf:	8b f3                	mov    si,bx
    58c1:	8b fa                	mov    di,dx
    58c3:	1f                   	pop    ds
    58c4:	8c c2                	mov    dx,es
    58c6:	5d                   	pop    bp
    58c7:	cb                   	retf
    58c8:	55                   	push   bp
    58c9:	8b ec                	mov    bp,sp
    58cb:	8b d7                	mov    dx,di
    58cd:	8b de                	mov    bx,si
    58cf:	1e                   	push   ds
    58d0:	c5 76 06             	lds    si,DWORD PTR [bp+0x6]
    58d3:	c4 7e 0a             	les    di,DWORD PTR [bp+0xa]
    58d6:	33 c0                	xor    ax,ax
    58d8:	b9 ff ff             	mov    cx,0xffff
    58db:	f2 ae                	repnz scas al,BYTE PTR es:[di]
    58dd:	f7 d1                	not    cx
    58df:	2b f9                	sub    di,cx
    58e1:	f3 a6                	repz cmps BYTE PTR ds:[si],BYTE PTR es:[di]
    58e3:	74 05                	je     0x58ea
    58e5:	1b c0                	sbb    ax,ax
    58e7:	83 d8 ff             	sbb    ax,0xffff
    58ea:	1f                   	pop    ds
    58eb:	8b f3                	mov    si,bx
    58ed:	8b fa                	mov    di,dx
    58ef:	5d                   	pop    bp
    58f0:	cb                   	retf
    58f1:	00 e9                	add    cl,ch
    58f3:	5b                   	pop    bx
    58f4:	11 00                	adc    WORD PTR [bx+si],ax
    58f6:	a1 20 03             	mov    ax,ds:0x320
    58f9:	0a e4                	or     ah,ah
    58fb:	b0 ff                	mov    al,0xff
    58fd:	74 17                	je     0x5916
    58ff:	81 3e d6 05 d6 d6    	cmp    WORD PTR ds:0x5d6,0xd6d6
    5905:	75 09                	jne    0x5910
    5907:	53                   	push   bx
    5908:	bb ff ff             	mov    bx,0xffff
    590b:	ff 16 d8 05          	call   WORD PTR ds:0x5d8
    590f:	5b                   	pop    bx
    5910:	b4 0b                	mov    ah,0xb
    5912:	cd 21                	int    0x21
    5914:	b4 00                	mov    ah,0x0
    5916:	cb                   	retf
    5917:	00 b6 01 eb          	add    BYTE PTR [bp-0x14ff],dh
    591b:	02 b6 08 a1          	add    dh,BYTE PTR [bp-0x5ef8]
    591f:	20 03                	and    BYTE PTR [bp+di],al
    5921:	0a e4                	or     ah,ah
    5923:	75 08                	jne    0x592d
    5925:	c7 06 20 03 ff ff    	mov    WORD PTR ds:0x320,0xffff
    592b:	eb 16                	jmp    0x5943
    592d:	81 3e d6 05 d6 d6    	cmp    WORD PTR ds:0x5d6,0xd6d6
    5933:	75 09                	jne    0x593e
    5935:	53                   	push   bx
    5936:	bb ff ff             	mov    bx,0xffff
    5939:	ff 16 d8 05          	call   WORD PTR ds:0x5d8
    593d:	5b                   	pop    bx
    593e:	92                   	xchg   dx,ax
    593f:	cd 21                	int    0x21
    5941:	b4 00                	mov    ah,0x0
    5943:	cb                   	retf
    5944:	55                   	push   bp
    5945:	8b ec                	mov    bp,sp
    5947:	56                   	push   si
    5948:	57                   	push   di
    5949:	83 ec 0a             	sub    sp,0xa
    594c:	c6 46 f6 cd          	mov    BYTE PTR [bp-0xa],0xcd
    5950:	8b 46 06             	mov    ax,WORD PTR [bp+0x6]
    5953:	88 46 f7             	mov    BYTE PTR [bp-0x9],al
    5956:	3c 25                	cmp    al,0x25
    5958:	74 0a                	je     0x5964
    595a:	3c 26                	cmp    al,0x26
    595c:	74 06                	je     0x5964
    595e:	c6 46 f8 cb          	mov    BYTE PTR [bp-0x8],0xcb
    5962:	eb 0c                	jmp    0x5970
    5964:	c6 46 fa cb          	mov    BYTE PTR [bp-0x6],0xcb
    5968:	c6 46 f9 44          	mov    BYTE PTR [bp-0x7],0x44
    596c:	c6 46 f8 44          	mov    BYTE PTR [bp-0x8],0x44
    5970:	8c 56 f4             	mov    WORD PTR [bp-0xc],ss
    5973:	8d 46 f6             	lea    ax,[bp-0xa]
    5976:	89 46 f2             	mov    WORD PTR [bp-0xe],ax
    5979:	1e                   	push   ds
    597a:	c5 7e 08             	lds    di,DWORD PTR [bp+0x8]
    597d:	8b 05                	mov    ax,WORD PTR [di]
    597f:	8b 5d 02             	mov    bx,WORD PTR [di+0x2]
    5982:	8b 4d 04             	mov    cx,WORD PTR [di+0x4]
    5985:	8b 55 06             	mov    dx,WORD PTR [di+0x6]
    5988:	8b 75 08             	mov    si,WORD PTR [di+0x8]
    598b:	8b 7d 0a             	mov    di,WORD PTR [di+0xa]
    598e:	1f                   	pop    ds
    598f:	55                   	push   bp
    5990:	f8                   	clc
    5991:	ff 5e f2             	call   DWORD PTR [bp-0xe]
    5994:	5d                   	pop    bp
    5995:	fc                   	cld
    5996:	1e                   	push   ds
    5997:	57                   	push   di
    5998:	c5 7e 0c             	lds    di,DWORD PTR [bp+0xc]
    599b:	89 05                	mov    WORD PTR [di],ax
    599d:	89 5d 02             	mov    WORD PTR [di+0x2],bx
    59a0:	89 4d 04             	mov    WORD PTR [di+0x4],cx
    59a3:	89 55 06             	mov    WORD PTR [di+0x6],dx
    59a6:	89 75 08             	mov    WORD PTR [di+0x8],si
    59a9:	8f 45 0a             	pop    WORD PTR [di+0xa]
    59ac:	72 04                	jb     0x59b2
    59ae:	33 f6                	xor    si,si
    59b0:	eb 0f                	jmp    0x59c1
    59b2:	59                   	pop    cx
    59b3:	51                   	push   cx
    59b4:	1e                   	push   ds
    59b5:	8e d9                	mov    ds,cx
    59b7:	0e                   	push   cs
    59b8:	e8 65 05             	call   0x5f20
    59bb:	1f                   	pop    ds
    59bc:	be 01 00             	mov    si,0x1
    59bf:	8b 05                	mov    ax,WORD PTR [di]
    59c1:	89 75 0c             	mov    WORD PTR [di+0xc],si
    59c4:	1f                   	pop    ds
    59c5:	83 c4 0a             	add    sp,0xa
    59c8:	5f                   	pop    di
    59c9:	5e                   	pop    si
    59ca:	8b e5                	mov    sp,bp
    59cc:	5d                   	pop    bp
    59cd:	cb                   	retf
    59ce:	55                   	push   bp
    59cf:	8b ec                	mov    bp,sp
    59d1:	56                   	push   si
    59d2:	57                   	push   di
    59d3:	8b 56 0a             	mov    dx,WORD PTR [bp+0xa]
    59d6:	0b d2                	or     dx,dx
    59d8:	7e 56                	jle    0x5a30
    59da:	4a                   	dec    dx
    59db:	8b 5e 0c             	mov    bx,WORD PTR [bp+0xc]
    59de:	c4 7e 06             	les    di,DWORD PTR [bp+0x6]
    59e1:	0b d2                	or     dx,dx
    59e3:	74 55                	je     0x5a3a
    59e5:	8b 4f 04             	mov    cx,WORD PTR [bx+0x4]
    59e8:	e3 1f                	jcxz   0x5a09
    59ea:	3b ca                	cmp    cx,dx
    59ec:	76 02                	jbe    0x59f0
    59ee:	8b ca                	mov    cx,dx
    59f0:	1e                   	push   ds
    59f1:	c5 37                	lds    si,DWORD PTR [bx]
    59f3:	b4 0a                	mov    ah,0xa
    59f5:	51                   	push   cx
    59f6:	ac                   	lods   al,BYTE PTR ds:[si]
    59f7:	aa                   	stos   BYTE PTR es:[di],al
    59f8:	3a c4                	cmp    al,ah
    59fa:	e0 fa                	loopne 0x59f6
    59fc:	58                   	pop    ax
    59fd:	1f                   	pop    ds
    59fe:	89 37                	mov    WORD PTR [bx],si
    5a00:	74 33                	je     0x5a35
    5a02:	29 47 04             	sub    WORD PTR [bx+0x4],ax
    5a05:	2b d0                	sub    dx,ax
    5a07:	eb d8                	jmp    0x59e1
    5a09:	06                   	push   es
    5a0a:	53                   	push   bx
    5a0b:	52                   	push   dx
    5a0c:	1e                   	push   ds
    5a0d:	53                   	push   bx
    5a0e:	0e                   	push   cs
    5a0f:	e8 44 05             	call   0x5f56
    5a12:	83 c4 04             	add    sp,0x4
    5a15:	5a                   	pop    dx
    5a16:	5b                   	pop    bx
    5a17:	07                   	pop    es
    5a18:	83 f8 ff             	cmp    ax,0xffff
    5a1b:	74 08                	je     0x5a25
    5a1d:	aa                   	stos   BYTE PTR es:[di],al
    5a1e:	3c 0a                	cmp    al,0xa
    5a20:	74 18                	je     0x5a3a
    5a22:	4a                   	dec    dx
    5a23:	eb bc                	jmp    0x59e1
    5a25:	3b 7e 06             	cmp    di,WORD PTR [bp+0x6]
    5a28:	74 06                	je     0x5a30
    5a2a:	f6 47 0a 20          	test   BYTE PTR [bx+0xa],0x20
    5a2e:	74 0a                	je     0x5a3a
    5a30:	33 c0                	xor    ax,ax
    5a32:	99                   	cwd
    5a33:	eb 0e                	jmp    0x5a43
    5a35:	2b c1                	sub    ax,cx
    5a37:	29 47 04             	sub    WORD PTR [bx+0x4],ax
    5a3a:	33 c0                	xor    ax,ax
    5a3c:	aa                   	stos   BYTE PTR es:[di],al
    5a3d:	8b 46 06             	mov    ax,WORD PTR [bp+0x6]
    5a40:	8b 56 08             	mov    dx,WORD PTR [bp+0x8]
    5a43:	5f                   	pop    di
    5a44:	5e                   	pop    si
    5a45:	5d                   	pop    bp
    5a46:	cb                   	retf
    5a47:	00 55 8b             	add    BYTE PTR [di-0x75],dl
    5a4a:	ec                   	in     al,dx
    5a4b:	57                   	push   di
    5a4c:	56                   	push   si
    5a4d:	8b 76 06             	mov    si,WORD PTR [bp+0x6]
    5a50:	8a 44 0b             	mov    al,BYTE PTR [si+0xb]
    5a53:	2a e4                	sub    ah,ah
    5a55:	8b f8                	mov    di,ax
    5a57:	1e                   	push   ds
    5a58:	56                   	push   si
    5a59:	e8 16 09             	call   0x6372
    5a5c:	83 c4 04             	add    sp,0x4
    5a5f:	80 a5 ea 02 fd       	and    BYTE PTR [di+0x2ea],0xfd
    5a64:	80 64 0a cf          	and    BYTE PTR [si+0xa],0xcf
    5a68:	f6 44 0a 80          	test   BYTE PTR [si+0xa],0x80
    5a6c:	74 08                	je     0x5a76
    5a6e:	8a 44 0a             	mov    al,BYTE PTR [si+0xa]
    5a71:	24 fc                	and    al,0xfc
    5a73:	88 44 0a             	mov    BYTE PTR [si+0xa],al
    5a76:	33 c0                	xor    ax,ax
    5a78:	50                   	push   ax
    5a79:	50                   	push   ax
    5a7a:	50                   	push   ax
    5a7b:	57                   	push   di
    5a7c:	9a ce 15 40 05       	call   0x540:0x15ce
    5a81:	83 c4 08             	add    sp,0x8
    5a84:	5e                   	pop    si
    5a85:	5f                   	pop    di
    5a86:	8b e5                	mov    sp,bp
    5a88:	5d                   	pop    bp
    5a89:	cb                   	retf
    5a8a:	55                   	push   bp
    5a8b:	8b ec                	mov    bp,sp
    5a8d:	83 ec 04             	sub    sp,0x4
    5a90:	57                   	push   di
    5a91:	56                   	push   si
    5a92:	8d 46 0e             	lea    ax,[bp+0xe]
    5a95:	c6 06 ec 08 42       	mov    BYTE PTR ds:0x8ec,0x42
    5a9a:	8b 4e 06             	mov    cx,WORD PTR [bp+0x6]
    5a9d:	8b 56 08             	mov    dx,WORD PTR [bp+0x8]
    5aa0:	89 0e e8 08          	mov    WORD PTR ds:0x8e8,cx
    5aa4:	89 16 ea 08          	mov    WORD PTR ds:0x8ea,dx
    5aa8:	be e2 08             	mov    si,0x8e2
    5aab:	89 0c                	mov    WORD PTR [si],cx
    5aad:	89 54 02             	mov    WORD PTR [si+0x2],dx
    5ab0:	c7 06 e6 08 ff 7f    	mov    WORD PTR ds:0x8e6,0x7fff
    5ab6:	16                   	push   ss
    5ab7:	50                   	push   ax
    5ab8:	ff 76 0c             	push   WORD PTR [bp+0xc]
    5abb:	ff 76 0a             	push   WORD PTR [bp+0xa]
    5abe:	8b c6                	mov    ax,si
    5ac0:	1e                   	push   ds
    5ac1:	50                   	push   ax
    5ac2:	9a 76 10 40 05       	call   0x540:0x1076
    5ac7:	83 c4 0c             	add    sp,0xc
    5aca:	8b f8                	mov    di,ax
    5acc:	ff 0e e6 08          	dec    WORD PTR ds:0x8e6
    5ad0:	78 0e                	js     0x5ae0
    5ad2:	c4 1e e2 08          	les    bx,DWORD PTR ds:0x8e2
    5ad6:	ff 06 e2 08          	inc    WORD PTR ds:0x8e2
    5ada:	26 c6 07 00          	mov    BYTE PTR es:[bx],0x0
    5ade:	eb 0d                	jmp    0x5aed
    5ae0:	1e                   	push   ds
    5ae1:	56                   	push   si
    5ae2:	33 c0                	xor    ax,ax
    5ae4:	50                   	push   ax
    5ae5:	9a f2 0b 40 05       	call   0x540:0xbf2
    5aea:	83 c4 06             	add    sp,0x6
    5aed:	8b c7                	mov    ax,di
    5aef:	5e                   	pop    si
    5af0:	5f                   	pop    di
    5af1:	8b e5                	mov    sp,bp
    5af3:	5d                   	pop    bp
    5af4:	cb                   	retf
    5af5:	90                   	nop
    5af6:	55                   	push   bp
    5af7:	8b ec                	mov    bp,sp
    5af9:	8a 56 06             	mov    dl,BYTE PTR [bp+0x6]
    5afc:	b4 06                	mov    ah,0x6
    5afe:	81 3e d6 05 d6 d6    	cmp    WORD PTR ds:0x5d6,0xd6d6
    5b04:	75 07                	jne    0x5b0d
    5b06:	bb ff ff             	mov    bx,0xffff
    5b09:	ff 16 d8 05          	call   WORD PTR ds:0x5d8
    5b0d:	cd 21                	int    0x21
    5b0f:	92                   	xchg   dx,ax
    5b10:	b4 00                	mov    ah,0x0
    5b12:	5d                   	pop    bp
    5b13:	cb                   	retf
    5b14:	55                   	push   bp
    5b15:	8b ec                	mov    bp,sp
    5b17:	1e                   	push   ds
    5b18:	c5 56 06             	lds    dx,DWORD PTR [bp+0x6]
    5b1b:	b8 00 43             	mov    ax,0x4300
    5b1e:	cd 21                	int    0x21
    5b20:	1f                   	pop    ds
    5b21:	72 0f                	jb     0x5b32
    5b23:	f6 46 0a 02          	test   BYTE PTR [bp+0xa],0x2
    5b27:	74 09                	je     0x5b32
    5b29:	f6 c1 01             	test   cl,0x1
    5b2c:	74 04                	je     0x5b32
    5b2e:	b8 00 0d             	mov    ax,0xd00
    5b31:	f9                   	stc
    5b32:	e9 c9 03             	jmp    0x5efe
    5b35:	00 55 8b             	add    BYTE PTR [di-0x75],dl
    5b38:	ec                   	in     al,dx
    5b39:	8b 46 08             	mov    ax,WORD PTR [bp+0x8]
    5b3c:	8b 4e 0c             	mov    cx,WORD PTR [bp+0xc]
    5b3f:	0b c8                	or     cx,ax
    5b41:	8b 4e 0a             	mov    cx,WORD PTR [bp+0xa]
    5b44:	75 09                	jne    0x5b4f
    5b46:	8b 46 06             	mov    ax,WORD PTR [bp+0x6]
    5b49:	f7 e1                	mul    cx
    5b4b:	5d                   	pop    bp
    5b4c:	ca 08 00             	retf   0x8
    5b4f:	53                   	push   bx
    5b50:	f7 e1                	mul    cx
    5b52:	8b d8                	mov    bx,ax
    5b54:	8b 46 06             	mov    ax,WORD PTR [bp+0x6]
    5b57:	f7 66 0c             	mul    WORD PTR [bp+0xc]
    5b5a:	03 d8                	add    bx,ax
    5b5c:	8b 46 06             	mov    ax,WORD PTR [bp+0x6]
    5b5f:	f7 e1                	mul    cx
    5b61:	03 d3                	add    dx,bx
    5b63:	5b                   	pop    bx
    5b64:	5d                   	pop    bp
    5b65:	ca 08 00             	retf   0x8
    5b68:	55                   	push   bp
    5b69:	8b ec                	mov    bp,sp
    5b6b:	53                   	push   bx
    5b6c:	57                   	push   di
    5b6d:	33 ff                	xor    di,di
    5b6f:	8b 46 08             	mov    ax,WORD PTR [bp+0x8]
    5b72:	0b c0                	or     ax,ax
    5b74:	7d 11                	jge    0x5b87
    5b76:	47                   	inc    di
    5b77:	8b 56 06             	mov    dx,WORD PTR [bp+0x6]
    5b7a:	f7 d8                	neg    ax
    5b7c:	f7 da                	neg    dx
    5b7e:	83 d8 00             	sbb    ax,0x0
    5b81:	89 46 08             	mov    WORD PTR [bp+0x8],ax
    5b84:	89 56 06             	mov    WORD PTR [bp+0x6],dx
    5b87:	8b 46 0c             	mov    ax,WORD PTR [bp+0xc]
    5b8a:	0b c0                	or     ax,ax
    5b8c:	7d 10                	jge    0x5b9e
    5b8e:	8b 56 0a             	mov    dx,WORD PTR [bp+0xa]
    5b91:	f7 d8                	neg    ax
    5b93:	f7 da                	neg    dx
    5b95:	83 d8 00             	sbb    ax,0x0
    5b98:	89 46 0c             	mov    WORD PTR [bp+0xc],ax
    5b9b:	89 56 0a             	mov    WORD PTR [bp+0xa],dx
    5b9e:	0b c0                	or     ax,ax
    5ba0:	75 18                	jne    0x5bba
    5ba2:	8b 4e 0a             	mov    cx,WORD PTR [bp+0xa]
    5ba5:	8b 46 08             	mov    ax,WORD PTR [bp+0x8]
    5ba8:	33 d2                	xor    dx,dx
    5baa:	f7 f1                	div    cx
    5bac:	8b 46 06             	mov    ax,WORD PTR [bp+0x6]
    5baf:	f7 f1                	div    cx
    5bb1:	8b c2                	mov    ax,dx
    5bb3:	33 d2                	xor    dx,dx
    5bb5:	4f                   	dec    di
    5bb6:	79 43                	jns    0x5bfb
    5bb8:	eb 48                	jmp    0x5c02
    5bba:	8b d8                	mov    bx,ax
    5bbc:	8b 4e 0a             	mov    cx,WORD PTR [bp+0xa]
    5bbf:	8b 56 08             	mov    dx,WORD PTR [bp+0x8]
    5bc2:	8b 46 06             	mov    ax,WORD PTR [bp+0x6]
    5bc5:	d1 eb                	shr    bx,1
    5bc7:	d1 d9                	rcr    cx,1
    5bc9:	d1 ea                	shr    dx,1
    5bcb:	d1 d8                	rcr    ax,1
    5bcd:	0b db                	or     bx,bx
    5bcf:	75 f4                	jne    0x5bc5
    5bd1:	f7 f1                	div    cx
    5bd3:	8b c8                	mov    cx,ax
    5bd5:	f7 66 0c             	mul    WORD PTR [bp+0xc]
    5bd8:	91                   	xchg   cx,ax
    5bd9:	f7 66 0a             	mul    WORD PTR [bp+0xa]
    5bdc:	03 d1                	add    dx,cx
    5bde:	72 0c                	jb     0x5bec
    5be0:	3b 56 08             	cmp    dx,WORD PTR [bp+0x8]
    5be3:	77 07                	ja     0x5bec
    5be5:	72 0b                	jb     0x5bf2
    5be7:	3b 46 06             	cmp    ax,WORD PTR [bp+0x6]
    5bea:	76 06                	jbe    0x5bf2
    5bec:	2b 46 0a             	sub    ax,WORD PTR [bp+0xa]
    5bef:	1b 56 0c             	sbb    dx,WORD PTR [bp+0xc]
    5bf2:	2b 46 06             	sub    ax,WORD PTR [bp+0x6]
    5bf5:	1b 56 08             	sbb    dx,WORD PTR [bp+0x8]
    5bf8:	4f                   	dec    di
    5bf9:	79 07                	jns    0x5c02
    5bfb:	f7 da                	neg    dx
    5bfd:	f7 d8                	neg    ax
    5bff:	83 da 00             	sbb    dx,0x0
    5c02:	5f                   	pop    di
    5c03:	5b                   	pop    bx
    5c04:	5d                   	pop    bp
    5c05:	ca 08 00             	retf   0x8
    5c08:	55                   	push   bp
    5c09:	8b ec                	mov    bp,sp
    5c0b:	b8 fc 00             	mov    ax,0xfc
    5c0e:	50                   	push   ax
    5c0f:	0e                   	push   cs
    5c10:	e8 b4 02             	call   0x5ec7
    5c13:	83 3e 24 03 00       	cmp    WORD PTR ds:0x324,0x0
    5c18:	74 04                	je     0x5c1e
    5c1a:	ff 1e 22 03          	call   DWORD PTR ds:0x322
    5c1e:	b8 ff 00             	mov    ax,0xff
    5c21:	50                   	push   ax
    5c22:	0e                   	push   cs
    5c23:	e8 a1 02             	call   0x5ec7
    5c26:	8b e5                	mov    sp,bp
    5c28:	5d                   	pop    bp
    5c29:	cb                   	retf
    5c2a:	b8 02 00             	mov    ax,0x2
    5c2d:	e9 d8 f8             	jmp    0x5508
    5c30:	56                   	push   si
    5c31:	33 f6                	xor    si,si
    5c33:	b9 42 00             	mov    cx,0x42
    5c36:	32 e4                	xor    ah,ah
    5c38:	fc                   	cld
    5c39:	ac                   	lods   al,BYTE PTR ds:[si]
    5c3a:	32 e0                	xor    ah,al
    5c3c:	e2 fb                	loop   0x5c39
    5c3e:	80 f4 55             	xor    ah,0x55
    5c41:	74 0f                	je     0x5c52
    5c43:	0e                   	push   cs
    5c44:	e8 c1 ff             	call   0x5c08
    5c47:	b8 01 00             	mov    ax,0x1
    5c4a:	50                   	push   ax
    5c4b:	0e                   	push   cs
    5c4c:	e8 78 02             	call   0x5ec7
    5c4f:	b8 01 00             	mov    ax,0x1
    5c52:	5e                   	pop    si
    5c53:	cb                   	retf
    5c54:	8f 06 26 03          	pop    WORD PTR ds:0x326
    5c58:	8f 06 28 03          	pop    WORD PTR ds:0x328
    5c5c:	a1 e2 02             	mov    ax,ds:0x2e2
    5c5f:	ba 01 00             	mov    dx,0x1
    5c62:	3c 02                	cmp    al,0x2
    5c64:	74 29                	je     0x5c8f
    5c66:	8e 06 e0 02          	mov    es,WORD PTR ds:0x2e0
    5c6a:	26 8e 06 2c 00       	mov    es,WORD PTR es:0x2c
    5c6f:	8c 06 0a 03          	mov    WORD PTR ds:0x30a,es
    5c73:	33 c0                	xor    ax,ax
    5c75:	99                   	cwd
    5c76:	b9 00 80             	mov    cx,0x8000
    5c79:	33 ff                	xor    di,di
    5c7b:	f2 ae                	repnz scas al,BYTE PTR es:[di]
    5c7d:	ae                   	scas   al,BYTE PTR es:[di]
    5c7e:	75 fb                	jne    0x5c7b
    5c80:	47                   	inc    di
    5c81:	47                   	inc    di
    5c82:	89 3e 08 03          	mov    WORD PTR ds:0x308,di
    5c86:	b9 ff ff             	mov    cx,0xffff
    5c89:	f2 ae                	repnz scas al,BYTE PTR es:[di]
    5c8b:	f7 d1                	not    cx
    5c8d:	8b d1                	mov    dx,cx
    5c8f:	bf 01 00             	mov    di,0x1
    5c92:	be 81 00             	mov    si,0x81
    5c95:	8e 1e e0 02          	mov    ds,WORD PTR ds:0x2e0
    5c99:	ac                   	lods   al,BYTE PTR ds:[si]
    5c9a:	3c 20                	cmp    al,0x20
    5c9c:	74 fb                	je     0x5c99
    5c9e:	3c 09                	cmp    al,0x9
    5ca0:	74 f7                	je     0x5c99
    5ca2:	3c 0d                	cmp    al,0xd
    5ca4:	74 6f                	je     0x5d15
    5ca6:	0a c0                	or     al,al
    5ca8:	74 6b                	je     0x5d15
    5caa:	47                   	inc    di
    5cab:	4e                   	dec    si
    5cac:	ac                   	lods   al,BYTE PTR ds:[si]
    5cad:	3c 20                	cmp    al,0x20
    5caf:	74 e8                	je     0x5c99
    5cb1:	3c 09                	cmp    al,0x9
    5cb3:	74 e4                	je     0x5c99
    5cb5:	3c 0d                	cmp    al,0xd
    5cb7:	74 5c                	je     0x5d15
    5cb9:	0a c0                	or     al,al
    5cbb:	74 58                	je     0x5d15
    5cbd:	3c 22                	cmp    al,0x22
    5cbf:	74 24                	je     0x5ce5
    5cc1:	3c 5c                	cmp    al,0x5c
    5cc3:	74 03                	je     0x5cc8
    5cc5:	42                   	inc    dx
    5cc6:	eb e4                	jmp    0x5cac
    5cc8:	33 c9                	xor    cx,cx
    5cca:	41                   	inc    cx
    5ccb:	ac                   	lods   al,BYTE PTR ds:[si]
    5ccc:	3c 5c                	cmp    al,0x5c
    5cce:	74 fa                	je     0x5cca
    5cd0:	3c 22                	cmp    al,0x22
    5cd2:	74 04                	je     0x5cd8
    5cd4:	03 d1                	add    dx,cx
    5cd6:	eb d3                	jmp    0x5cab
    5cd8:	8b c1                	mov    ax,cx
    5cda:	d1 e9                	shr    cx,1
    5cdc:	13 d1                	adc    dx,cx
    5cde:	a8 01                	test   al,0x1
    5ce0:	75 ca                	jne    0x5cac
    5ce2:	eb 01                	jmp    0x5ce5
    5ce4:	4e                   	dec    si
    5ce5:	ac                   	lods   al,BYTE PTR ds:[si]
    5ce6:	3c 0d                	cmp    al,0xd
    5ce8:	74 2b                	je     0x5d15
    5cea:	0a c0                	or     al,al
    5cec:	74 27                	je     0x5d15
    5cee:	3c 22                	cmp    al,0x22
    5cf0:	74 ba                	je     0x5cac
    5cf2:	3c 5c                	cmp    al,0x5c
    5cf4:	74 03                	je     0x5cf9
    5cf6:	42                   	inc    dx
    5cf7:	eb ec                	jmp    0x5ce5
    5cf9:	33 c9                	xor    cx,cx
    5cfb:	41                   	inc    cx
    5cfc:	ac                   	lods   al,BYTE PTR ds:[si]
    5cfd:	3c 5c                	cmp    al,0x5c
    5cff:	74 fa                	je     0x5cfb
    5d01:	3c 22                	cmp    al,0x22
    5d03:	74 04                	je     0x5d09
    5d05:	03 d1                	add    dx,cx
    5d07:	eb db                	jmp    0x5ce4
    5d09:	8b c1                	mov    ax,cx
    5d0b:	d1 e9                	shr    cx,1
    5d0d:	13 d1                	adc    dx,cx
    5d0f:	a8 01                	test   al,0x1
    5d11:	75 d2                	jne    0x5ce5
    5d13:	eb 97                	jmp    0x5cac
    5d15:	16                   	push   ss
    5d16:	1f                   	pop    ds
    5d17:	89 3e fe 02          	mov    WORD PTR ds:0x2fe,di
    5d1b:	03 d7                	add    dx,di
    5d1d:	47                   	inc    di
    5d1e:	d1 e7                	shl    di,1
    5d20:	d1 e7                	shl    di,1
    5d22:	03 d7                	add    dx,di
    5d24:	42                   	inc    dx
    5d25:	80 e2 fe             	and    dl,0xfe
    5d28:	2b e2                	sub    sp,dx
    5d2a:	8b c4                	mov    ax,sp
    5d2c:	a3 00 03             	mov    ds:0x300,ax
    5d2f:	8c 16 02 03          	mov    WORD PTR ds:0x302,ss
    5d33:	8b d8                	mov    bx,ax
    5d35:	03 fb                	add    di,bx
    5d37:	16                   	push   ss
    5d38:	07                   	pop    es
    5d39:	36 89 3f             	mov    WORD PTR ss:[bx],di
    5d3c:	36 8c 57 02          	mov    WORD PTR ss:[bx+0x2],ss
    5d40:	83 c3 04             	add    bx,0x4
    5d43:	c5 36 08 03          	lds    si,DWORD PTR ds:0x308
    5d47:	ac                   	lods   al,BYTE PTR ds:[si]
    5d48:	aa                   	stos   BYTE PTR es:[di],al
    5d49:	0a c0                	or     al,al
    5d4b:	75 fa                	jne    0x5d47
    5d4d:	36 8e 1e e0 02       	mov    ds,WORD PTR ss:0x2e0
    5d52:	be 81 00             	mov    si,0x81
    5d55:	eb 03                	jmp    0x5d5a
    5d57:	33 c0                	xor    ax,ax
    5d59:	aa                   	stos   BYTE PTR es:[di],al
    5d5a:	ac                   	lods   al,BYTE PTR ds:[si]
    5d5b:	3c 20                	cmp    al,0x20
    5d5d:	74 fb                	je     0x5d5a
    5d5f:	3c 09                	cmp    al,0x9
    5d61:	74 f7                	je     0x5d5a
    5d63:	3c 0d                	cmp    al,0xd
    5d65:	75 03                	jne    0x5d6a
    5d67:	e9 83 00             	jmp    0x5ded
    5d6a:	0a c0                	or     al,al
    5d6c:	75 02                	jne    0x5d70
    5d6e:	eb 7d                	jmp    0x5ded
    5d70:	36 89 3f             	mov    WORD PTR ss:[bx],di
    5d73:	36 8c 57 02          	mov    WORD PTR ss:[bx+0x2],ss
    5d77:	83 c3 04             	add    bx,0x4
    5d7a:	4e                   	dec    si
    5d7b:	ac                   	lods   al,BYTE PTR ds:[si]
    5d7c:	3c 20                	cmp    al,0x20
    5d7e:	74 d7                	je     0x5d57
    5d80:	3c 09                	cmp    al,0x9
    5d82:	74 d3                	je     0x5d57
    5d84:	3c 0d                	cmp    al,0xd
    5d86:	74 62                	je     0x5dea
    5d88:	0a c0                	or     al,al
    5d8a:	74 5e                	je     0x5dea
    5d8c:	3c 22                	cmp    al,0x22
    5d8e:	74 27                	je     0x5db7
    5d90:	3c 5c                	cmp    al,0x5c
    5d92:	74 03                	je     0x5d97
    5d94:	aa                   	stos   BYTE PTR es:[di],al
    5d95:	eb e4                	jmp    0x5d7b
    5d97:	33 c9                	xor    cx,cx
    5d99:	41                   	inc    cx
    5d9a:	ac                   	lods   al,BYTE PTR ds:[si]
    5d9b:	3c 5c                	cmp    al,0x5c
    5d9d:	74 fa                	je     0x5d99
    5d9f:	3c 22                	cmp    al,0x22
    5da1:	74 06                	je     0x5da9
    5da3:	b0 5c                	mov    al,0x5c
    5da5:	f3 aa                	rep stos BYTE PTR es:[di],al
    5da7:	eb d1                	jmp    0x5d7a
    5da9:	b0 5c                	mov    al,0x5c
    5dab:	d1 e9                	shr    cx,1
    5dad:	f3 aa                	rep stos BYTE PTR es:[di],al
    5daf:	73 06                	jae    0x5db7
    5db1:	b0 22                	mov    al,0x22
    5db3:	aa                   	stos   BYTE PTR es:[di],al
    5db4:	eb c5                	jmp    0x5d7b
    5db6:	4e                   	dec    si
    5db7:	ac                   	lods   al,BYTE PTR ds:[si]
    5db8:	3c 0d                	cmp    al,0xd
    5dba:	74 2e                	je     0x5dea
    5dbc:	0a c0                	or     al,al
    5dbe:	74 2a                	je     0x5dea
    5dc0:	3c 22                	cmp    al,0x22
    5dc2:	74 b7                	je     0x5d7b
    5dc4:	3c 5c                	cmp    al,0x5c
    5dc6:	74 03                	je     0x5dcb
    5dc8:	aa                   	stos   BYTE PTR es:[di],al
    5dc9:	eb ec                	jmp    0x5db7
    5dcb:	33 c9                	xor    cx,cx
    5dcd:	41                   	inc    cx
    5dce:	ac                   	lods   al,BYTE PTR ds:[si]
    5dcf:	3c 5c                	cmp    al,0x5c
    5dd1:	74 fa                	je     0x5dcd
    5dd3:	3c 22                	cmp    al,0x22
    5dd5:	74 06                	je     0x5ddd
    5dd7:	b0 5c                	mov    al,0x5c
    5dd9:	f3 aa                	rep stos BYTE PTR es:[di],al
    5ddb:	eb d9                	jmp    0x5db6
    5ddd:	b0 5c                	mov    al,0x5c
    5ddf:	d1 e9                	shr    cx,1
    5de1:	f3 aa                	rep stos BYTE PTR es:[di],al
    5de3:	73 96                	jae    0x5d7b
    5de5:	b0 22                	mov    al,0x22
    5de7:	aa                   	stos   BYTE PTR es:[di],al
    5de8:	eb cd                	jmp    0x5db7
    5dea:	33 c0                	xor    ax,ax
    5dec:	aa                   	stos   BYTE PTR es:[di],al
    5ded:	16                   	push   ss
    5dee:	1f                   	pop    ds
    5def:	c7 07 00 00          	mov    WORD PTR [bx],0x0
    5df3:	c7 47 02 00 00       	mov    WORD PTR [bx+0x2],0x0
    5df8:	ff 2e 26 03          	jmp    DWORD PTR ds:0x326
    5dfc:	55                   	push   bp
    5dfd:	8b ec                	mov    bp,sp
    5dff:	83 ec 04             	sub    sp,0x4
    5e02:	1e                   	push   ds
    5e03:	8e 06 e0 02          	mov    es,WORD PTR ds:0x2e0
    5e07:	26 8b 1e 2c 00       	mov    bx,WORD PTR es:0x2c
    5e0c:	8e c3                	mov    es,bx
    5e0e:	8c 46 fe             	mov    WORD PTR [bp-0x2],es
    5e11:	33 c0                	xor    ax,ax
    5e13:	33 f6                	xor    si,si
    5e15:	33 ff                	xor    di,di
    5e17:	b9 ff ff             	mov    cx,0xffff
    5e1a:	0b db                	or     bx,bx
    5e1c:	74 0e                	je     0x5e2c
    5e1e:	26 80 3e 00 00 00    	cmp    BYTE PTR es:0x0,0x0
    5e24:	74 06                	je     0x5e2c
    5e26:	f2 ae                	repnz scas al,BYTE PTR es:[di]
    5e28:	46                   	inc    si
    5e29:	ae                   	scas   al,BYTE PTR es:[di]
    5e2a:	75 fa                	jne    0x5e26
    5e2c:	8b c7                	mov    ax,di
    5e2e:	40                   	inc    ax
    5e2f:	24 fe                	and    al,0xfe
    5e31:	46                   	inc    si
    5e32:	8b fe                	mov    di,si
    5e34:	d1 e6                	shl    si,1
    5e36:	d1 e6                	shl    si,1
    5e38:	b9 09 00             	mov    cx,0x9
    5e3b:	e8 94 0c             	call   0x6ad2
    5e3e:	52                   	push   dx
    5e3f:	50                   	push   ax
    5e40:	8b c6                	mov    ax,si
    5e42:	e8 8d 0c             	call   0x6ad2
    5e45:	a3 04 03             	mov    ds:0x304,ax
    5e48:	89 16 06 03          	mov    WORD PTR ds:0x306,dx
    5e4c:	89 56 fc             	mov    WORD PTR [bp-0x4],dx
    5e4f:	06                   	push   es
    5e50:	1f                   	pop    ds
    5e51:	8b cf                	mov    cx,di
    5e53:	8b d8                	mov    bx,ax
    5e55:	33 f6                	xor    si,si
    5e57:	5f                   	pop    di
    5e58:	07                   	pop    es
    5e59:	49                   	dec    cx
    5e5a:	e3 33                	jcxz   0x5e8f
    5e5c:	8b 04                	mov    ax,WORD PTR [si]
    5e5e:	36 3b 06 be 02       	cmp    ax,WORD PTR ss:0x2be
    5e63:	75 14                	jne    0x5e79
    5e65:	51                   	push   cx
    5e66:	56                   	push   si
    5e67:	57                   	push   di
    5e68:	06                   	push   es
    5e69:	16                   	push   ss
    5e6a:	07                   	pop    es
    5e6b:	bf be 02             	mov    di,0x2be
    5e6e:	b9 06 00             	mov    cx,0x6
    5e71:	f3 a7                	repz cmps WORD PTR ds:[si],WORD PTR es:[di]
    5e73:	07                   	pop    es
    5e74:	5f                   	pop    di
    5e75:	5e                   	pop    si
    5e76:	59                   	pop    cx
    5e77:	74 0b                	je     0x5e84
    5e79:	8e 5e fc             	mov    ds,WORD PTR [bp-0x4]
    5e7c:	89 3f                	mov    WORD PTR [bx],di
    5e7e:	8c 47 02             	mov    WORD PTR [bx+0x2],es
    5e81:	83 c3 04             	add    bx,0x4
    5e84:	8e 5e fe             	mov    ds,WORD PTR [bp-0x2]
    5e87:	ac                   	lods   al,BYTE PTR ds:[si]
    5e88:	aa                   	stos   BYTE PTR es:[di],al
    5e89:	0a c0                	or     al,al
    5e8b:	75 fa                	jne    0x5e87
    5e8d:	e2 cd                	loop   0x5e5c
    5e8f:	8e 5e fc             	mov    ds,WORD PTR [bp-0x4]
    5e92:	89 0f                	mov    WORD PTR [bx],cx
    5e94:	89 4f 02             	mov    WORD PTR [bx+0x2],cx
    5e97:	1f                   	pop    ds
    5e98:	8b e5                	mov    sp,bp
    5e9a:	5d                   	pop    bp
    5e9b:	cb                   	retf
    5e9c:	55                   	push   bp
    5e9d:	8b ec                	mov    bp,sp
    5e9f:	56                   	push   si
    5ea0:	57                   	push   di
    5ea1:	1e                   	push   ds
    5ea2:	07                   	pop    es
    5ea3:	8b 56 06             	mov    dx,WORD PTR [bp+0x6]
    5ea6:	be 16 06             	mov    si,0x616
    5ea9:	ad                   	lods   ax,WORD PTR ds:[si]
    5eaa:	3b c2                	cmp    ax,dx
    5eac:	74 10                	je     0x5ebe
    5eae:	40                   	inc    ax
    5eaf:	96                   	xchg   si,ax
    5eb0:	74 0c                	je     0x5ebe
    5eb2:	97                   	xchg   di,ax
    5eb3:	33 c0                	xor    ax,ax
    5eb5:	b9 ff ff             	mov    cx,0xffff
    5eb8:	f2 ae                	repnz scas al,BYTE PTR es:[di]
    5eba:	8b f7                	mov    si,di
    5ebc:	eb eb                	jmp    0x5ea9
    5ebe:	96                   	xchg   si,ax
    5ebf:	5f                   	pop    di
    5ec0:	5e                   	pop    si
    5ec1:	8b e5                	mov    sp,bp
    5ec3:	5d                   	pop    bp
    5ec4:	ca 02 00             	retf   0x2
    5ec7:	55                   	push   bp
    5ec8:	8b ec                	mov    bp,sp
    5eca:	57                   	push   di
    5ecb:	ff 76 06             	push   WORD PTR [bp+0x6]
    5ece:	0e                   	push   cs
    5ecf:	e8 ca ff             	call   0x5e9c
    5ed2:	0b c0                	or     ax,ax
    5ed4:	74 20                	je     0x5ef6
    5ed6:	92                   	xchg   dx,ax
    5ed7:	8b fa                	mov    di,dx
    5ed9:	33 c0                	xor    ax,ax
    5edb:	b9 ff ff             	mov    cx,0xffff
    5ede:	f2 ae                	repnz scas al,BYTE PTR es:[di]
    5ee0:	f7 d1                	not    cx
    5ee2:	49                   	dec    cx
    5ee3:	bb 02 00             	mov    bx,0x2
    5ee6:	81 3e d6 05 d6 d6    	cmp    WORD PTR ds:0x5d6,0xd6d6
    5eec:	75 04                	jne    0x5ef2
    5eee:	ff 16 d8 05          	call   WORD PTR ds:0x5d8
    5ef2:	b4 40                	mov    ah,0x40
    5ef4:	cd 21                	int    0x21
    5ef6:	5f                   	pop    di
    5ef7:	8b e5                	mov    sp,bp
    5ef9:	5d                   	pop    bp
    5efa:	ca 02 00             	retf   0x2
    5efd:	00 72 15             	add    BYTE PTR [bp+si+0x15],dh
    5f00:	33 c0                	xor    ax,ax
    5f02:	8b e5                	mov    sp,bp
    5f04:	5d                   	pop    bp
    5f05:	cb                   	retf
    5f06:	73 f8                	jae    0x5f00
    5f08:	50                   	push   ax
    5f09:	e8 1a 00             	call   0x5f26
    5f0c:	58                   	pop    ax
    5f0d:	32 e4                	xor    ah,ah
    5f0f:	8b e5                	mov    sp,bp
    5f11:	5d                   	pop    bp
    5f12:	cb                   	retf
    5f13:	73 07                	jae    0x5f1c
    5f15:	e8 0e 00             	call   0x5f26
    5f18:	b8 ff ff             	mov    ax,0xffff
    5f1b:	99                   	cwd
    5f1c:	8b e5                	mov    sp,bp
    5f1e:	5d                   	pop    bp
    5f1f:	cb                   	retf
    5f20:	32 e4                	xor    ah,ah
    5f22:	e8 01 00             	call   0x5f26
    5f25:	cb                   	retf
    5f26:	a2 e6 02             	mov    ds:0x2e6,al
    5f29:	0a e4                	or     ah,ah
    5f2b:	75 22                	jne    0x5f4f
    5f2d:	80 3e e2 02 03       	cmp    BYTE PTR ds:0x2e2,0x3
    5f32:	72 0c                	jb     0x5f40
    5f34:	3c 22                	cmp    al,0x22
    5f36:	73 0c                	jae    0x5f44
    5f38:	3c 20                	cmp    al,0x20
    5f3a:	72 04                	jb     0x5f40
    5f3c:	b0 05                	mov    al,0x5
    5f3e:	eb 06                	jmp    0x5f46
    5f40:	3c 13                	cmp    al,0x13
    5f42:	76 02                	jbe    0x5f46
    5f44:	b0 13                	mov    al,0x13
    5f46:	bb 2a 03             	mov    bx,0x32a
    5f49:	d7                   	xlat   BYTE PTR ds:[bx]
    5f4a:	98                   	cbw
    5f4b:	a3 da 02             	mov    ds:0x2da,ax
    5f4e:	c3                   	ret
    5f4f:	8a c4                	mov    al,ah
    5f51:	eb f7                	jmp    0x5f4a
    5f53:	00 cb                	add    bl,cl
    5f55:	00 55 8b             	add    BYTE PTR [di-0x75],dl
    5f58:	ec                   	in     al,dx
    5f59:	56                   	push   si
    5f5a:	57                   	push   di
    5f5b:	8b 76 06             	mov    si,WORD PTR [bp+0x6]
    5f5e:	8a 44 0a             	mov    al,BYTE PTR [si+0xa]
    5f61:	a8 83                	test   al,0x83
    5f63:	74 5f                	je     0x5fc4
    5f65:	a8 40                	test   al,0x40
    5f67:	75 5b                	jne    0x5fc4
    5f69:	a8 02                	test   al,0x2
    5f6b:	75 48                	jne    0x5fb5
    5f6d:	0c 01                	or     al,0x1
    5f6f:	88 44 0a             	mov    BYTE PTR [si+0xa],al
    5f72:	8b fe                	mov    di,si
    5f74:	81 ef 3e 03          	sub    di,0x33e
    5f78:	81 c7 2e 04          	add    di,0x42e
    5f7c:	a8 0c                	test   al,0xc
    5f7e:	75 0d                	jne    0x5f8d
    5f80:	f6 05 01             	test   BYTE PTR [di],0x1
    5f83:	75 08                	jne    0x5f8d
    5f85:	1e                   	push   ds
    5f86:	56                   	push   si
    5f87:	e8 84 0b             	call   0x6b0e
    5f8a:	83 c4 04             	add    sp,0x4
    5f8d:	8b 44 06             	mov    ax,WORD PTR [si+0x6]
    5f90:	89 04                	mov    WORD PTR [si],ax
    5f92:	ff 75 02             	push   WORD PTR [di+0x2]
    5f95:	ff 74 08             	push   WORD PTR [si+0x8]
    5f98:	50                   	push   ax
    5f99:	33 db                	xor    bx,bx
    5f9b:	8a 5c 0b             	mov    bl,BYTE PTR [si+0xb]
    5f9e:	53                   	push   bx
    5f9f:	0e                   	push   cs
    5fa0:	e8 83 0d             	call   0x6d26
    5fa3:	83 c4 08             	add    sp,0x8
    5fa6:	0b c0                	or     ax,ax
    5fa8:	74 11                	je     0x5fbb
    5faa:	83 f8 ff             	cmp    ax,0xffff
    5fad:	75 1a                	jne    0x5fc9
    5faf:	80 4c 0a 20          	or     BYTE PTR [si+0xa],0x20
    5fb3:	eb 0a                	jmp    0x5fbf
    5fb5:	80 4c 0a 20          	or     BYTE PTR [si+0xa],0x20
    5fb9:	eb 09                	jmp    0x5fc4
    5fbb:	80 4c 0a 10          	or     BYTE PTR [si+0xa],0x10
    5fbf:	c7 44 04 00 00       	mov    WORD PTR [si+0x4],0x0
    5fc4:	b8 ff ff             	mov    ax,0xffff
    5fc7:	eb 25                	jmp    0x5fee
    5fc9:	8a bf ea 02          	mov    bh,BYTE PTR [bx+0x2ea]
    5fcd:	80 e7 82             	and    bh,0x82
    5fd0:	80 ff 82             	cmp    bh,0x82
    5fd3:	75 0b                	jne    0x5fe0
    5fd5:	8a 7c 0a             	mov    bh,BYTE PTR [si+0xa]
    5fd8:	f6 c7 82             	test   bh,0x82
    5fdb:	75 03                	jne    0x5fe0
    5fdd:	80 0d 20             	or     BYTE PTR [di],0x20
    5fe0:	48                   	dec    ax
    5fe1:	89 44 04             	mov    WORD PTR [si+0x4],ax
    5fe4:	c4 1c                	les    bx,DWORD PTR [si]
    5fe6:	33 c0                	xor    ax,ax
    5fe8:	26 8a 07             	mov    al,BYTE PTR es:[bx]
    5feb:	43                   	inc    bx
    5fec:	89 1c                	mov    WORD PTR [si],bx
    5fee:	5f                   	pop    di
    5fef:	5e                   	pop    si
    5ff0:	5d                   	pop    bp
    5ff1:	cb                   	retf
    5ff2:	55                   	push   bp
    5ff3:	8b ec                	mov    bp,sp
    5ff5:	56                   	push   si
    5ff6:	57                   	push   di
    5ff7:	8b 76 08             	mov    si,WORD PTR [bp+0x8]
    5ffa:	8a 44 0a             	mov    al,BYTE PTR [si+0xa]
    5ffd:	a8 82                	test   al,0x82
    5fff:	74 6a                	je     0x606b
    6001:	a8 40                	test   al,0x40
    6003:	75 66                	jne    0x606b
    6005:	c7 44 04 00 00       	mov    WORD PTR [si+0x4],0x0
    600a:	a8 01                	test   al,0x1
    600c:	74 0b                	je     0x6019
    600e:	a8 10                	test   al,0x10
    6010:	74 59                	je     0x606b
    6012:	8b 4c 06             	mov    cx,WORD PTR [si+0x6]
    6015:	89 0c                	mov    WORD PTR [si],cx
    6017:	24 fe                	and    al,0xfe
    6019:	0c 02                	or     al,0x2
    601b:	24 ef                	and    al,0xef
    601d:	88 44 0a             	mov    BYTE PTR [si+0xa],al
    6020:	8b fe                	mov    di,si
    6022:	81 ef 3e 03          	sub    di,0x33e
    6026:	81 c7 2e 04          	add    di,0x42e
    602a:	33 db                	xor    bx,bx
    602c:	8a 5c 0b             	mov    bl,BYTE PTR [si+0xb]
    602f:	a8 08                	test   al,0x8
    6031:	75 51                	jne    0x6084
    6033:	a8 04                	test   al,0x4
    6035:	75 1e                	jne    0x6055
    6037:	f6 05 01             	test   BYTE PTR [di],0x1
    603a:	75 48                	jne    0x6084
    603c:	81 fe 4a 03          	cmp    si,0x34a
    6040:	74 0c                	je     0x604e
    6042:	81 fe 56 03          	cmp    si,0x356
    6046:	74 06                	je     0x604e
    6048:	81 fe 6e 03          	cmp    si,0x36e
    604c:	75 26                	jne    0x6074
    604e:	f6 87 ea 02 40       	test   BYTE PTR [bx+0x2ea],0x40
    6053:	74 1f                	je     0x6074
    6055:	b9 01 00             	mov    cx,0x1
    6058:	8d 7e 06             	lea    di,[bp+0x6]
    605b:	51                   	push   cx
    605c:	16                   	push   ss
    605d:	57                   	push   di
    605e:	53                   	push   bx
    605f:	0e                   	push   cs
    6060:	e8 c1 0d             	call   0x6e24
    6063:	83 c4 08             	add    sp,0x8
    6066:	b9 01 00             	mov    cx,0x1
    6069:	eb 46                	jmp    0x60b1
    606b:	b8 ff ff             	mov    ax,0xffff
    606e:	80 4c 0a 20          	or     BYTE PTR [si+0xa],0x20
    6072:	eb 65                	jmp    0x60d9
    6074:	53                   	push   bx
    6075:	1e                   	push   ds
    6076:	56                   	push   si
    6077:	e8 94 0a             	call   0x6b0e
    607a:	83 c4 04             	add    sp,0x4
    607d:	5b                   	pop    bx
    607e:	f6 44 0a 08          	test   BYTE PTR [si+0xa],0x8
    6082:	74 d1                	je     0x6055
    6084:	8b 0c                	mov    cx,WORD PTR [si]
    6086:	8b 54 06             	mov    dx,WORD PTR [si+0x6]
    6089:	2b ca                	sub    cx,dx
    608b:	42                   	inc    dx
    608c:	89 14                	mov    WORD PTR [si],dx
    608e:	8b 55 02             	mov    dx,WORD PTR [di+0x2]
    6091:	4a                   	dec    dx
    6092:	89 54 04             	mov    WORD PTR [si+0x4],dx
    6095:	e3 25                	jcxz   0x60bc
    6097:	51                   	push   cx
    6098:	51                   	push   cx
    6099:	ff 74 08             	push   WORD PTR [si+0x8]
    609c:	ff 74 06             	push   WORD PTR [si+0x6]
    609f:	53                   	push   bx
    60a0:	0e                   	push   cs
    60a1:	e8 80 0d             	call   0x6e24
    60a4:	83 c4 08             	add    sp,0x8
    60a7:	59                   	pop    cx
    60a8:	c4 7c 06             	les    di,DWORD PTR [si+0x6]
    60ab:	8b 56 06             	mov    dx,WORD PTR [bp+0x6]
    60ae:	26 88 15             	mov    BYTE PTR es:[di],dl
    60b1:	3b c1                	cmp    ax,cx
    60b3:	75 b6                	jne    0x606b
    60b5:	33 c0                	xor    ax,ax
    60b7:	8a 46 06             	mov    al,BYTE PTR [bp+0x6]
    60ba:	eb 1d                	jmp    0x60d9
    60bc:	33 c0                	xor    ax,ax
    60be:	f6 87 ea 02 20       	test   BYTE PTR [bx+0x2ea],0x20
    60c3:	74 e3                	je     0x60a8
    60c5:	b9 02 00             	mov    cx,0x2
    60c8:	51                   	push   cx
    60c9:	50                   	push   ax
    60ca:	50                   	push   ax
    60cb:	53                   	push   bx
    60cc:	0e                   	push   cs
    60cd:	e8 fe 08             	call   0x69ce
    60d0:	83 c4 08             	add    sp,0x8
    60d3:	33 c0                	xor    ax,ax
    60d5:	8b c8                	mov    cx,ax
    60d7:	eb cf                	jmp    0x60a8
    60d9:	5f                   	pop    di
    60da:	5e                   	pop    si
    60db:	5d                   	pop    bp
    60dc:	cb                   	retf
    60dd:	00 55 8b             	add    BYTE PTR [di-0x75],dl
    60e0:	ec                   	in     al,dx
    60e1:	56                   	push   si
    60e2:	8b 76 04             	mov    si,WORD PTR [bp+0x4]
    60e5:	8a 44 0a             	mov    al,BYTE PTR [si+0xa]
    60e8:	a8 83                	test   al,0x83
    60ea:	74 26                	je     0x6112
    60ec:	a8 08                	test   al,0x8
    60ee:	74 22                	je     0x6112
    60f0:	ff 74 08             	push   WORD PTR [si+0x8]
    60f3:	ff 74 06             	push   WORD PTR [si+0x6]
    60f6:	9a 58 1c 40 05       	call   0x540:0x1c58
    60fb:	83 c4 04             	add    sp,0x4
    60fe:	80 64 0a f7          	and    BYTE PTR [si+0xa],0xf7
    6102:	33 c0                	xor    ax,ax
    6104:	89 44 06             	mov    WORD PTR [si+0x6],ax
    6107:	89 44 08             	mov    WORD PTR [si+0x8],ax
    610a:	89 04                	mov    WORD PTR [si],ax
    610c:	89 44 02             	mov    WORD PTR [si+0x2],ax
    610f:	89 44 04             	mov    WORD PTR [si+0x4],ax
    6112:	5e                   	pop    si
    6113:	5d                   	pop    bp
    6114:	c3                   	ret
    6115:	00 55 8b             	add    BYTE PTR [di-0x75],dl
    6118:	ec                   	in     al,dx
    6119:	83 ec 0c             	sub    sp,0xc
    611c:	57                   	push   di
    611d:	56                   	push   si
    611e:	a0 92 05             	mov    al,ds:0x592
    6121:	88 46 fc             	mov    BYTE PTR [bp-0x4],al
    6124:	c7 46 fa 00 00       	mov    WORD PTR [bp-0x6],0x0
    6129:	c4 5e 0a             	les    bx,DWORD PTR [bp+0xa]
    612c:	26 8a 07             	mov    al,BYTE PTR es:[bx]
    612f:	98                   	cbw
    6130:	3d 77 00             	cmp    ax,0x77
    6133:	74 57                	je     0x618c
    6135:	77 08                	ja     0x613f
    6137:	2c 61                	sub    al,0x61
    6139:	74 5b                	je     0x6196
    613b:	2c 11                	sub    al,0x11
    613d:	74 07                	je     0x6146
    613f:	33 c0                	xor    ax,ax
    6141:	99                   	cwd
    6142:	e9 06 01             	jmp    0x624b
    6145:	90                   	nop
    6146:	33 f6                	xor    si,si
    6148:	c6 46 fe 01          	mov    BYTE PTR [bp-0x2],0x1
    614c:	c7 46 f8 01 00       	mov    WORD PTR [bp-0x8],0x1
    6151:	ff 46 0a             	inc    WORD PTR [bp+0xa]
    6154:	c4 5e 0a             	les    bx,DWORD PTR [bp+0xa]
    6157:	26 80 3f 00          	cmp    BYTE PTR es:[bx],0x0
    615b:	75 03                	jne    0x6160
    615d:	e9 8a 00             	jmp    0x61ea
    6160:	83 7e f8 00          	cmp    WORD PTR [bp-0x8],0x0
    6164:	75 03                	jne    0x6169
    6166:	e9 81 00             	jmp    0x61ea
    6169:	26 8a 07             	mov    al,BYTE PTR es:[bx]
    616c:	98                   	cbw
    616d:	3d 74 00             	cmp    ax,0x74
    6170:	74 3c                	je     0x61ae
    6172:	77 10                	ja     0x6184
    6174:	2c 2b                	sub    al,0x2b
    6176:	74 24                	je     0x619c
    6178:	2c 37                	sub    al,0x37
    617a:	74 3e                	je     0x61ba
    617c:	fe c8                	dec    al
    617e:	74 46                	je     0x61c6
    6180:	2c 0b                	sub    al,0xb
    6182:	74 54                	je     0x61d8
    6184:	c7 46 f8 00 00       	mov    WORD PTR [bp-0x8],0x0
    6189:	eb c6                	jmp    0x6151
    618b:	90                   	nop
    618c:	be 01 03             	mov    si,0x301
    618f:	c6 46 fe 02          	mov    BYTE PTR [bp-0x2],0x2
    6193:	eb b7                	jmp    0x614c
    6195:	90                   	nop
    6196:	be 09 01             	mov    si,0x109
    6199:	eb f4                	jmp    0x618f
    619b:	90                   	nop
    619c:	f7 c6 02 00          	test   si,0x2
    61a0:	75 e2                	jne    0x6184
    61a2:	83 ce 02             	or     si,0x2
    61a5:	83 e6 fe             	and    si,0xfffe
    61a8:	c6 46 fe 80          	mov    BYTE PTR [bp-0x2],0x80
    61ac:	eb a3                	jmp    0x6151
    61ae:	f7 c6 00 c0          	test   si,0xc000
    61b2:	75 d0                	jne    0x6184
    61b4:	81 ce 00 40          	or     si,0x4000
    61b8:	eb 97                	jmp    0x6151
    61ba:	f7 c6 00 c0          	test   si,0xc000
    61be:	75 c4                	jne    0x6184
    61c0:	81 ce 00 80          	or     si,0x8000
    61c4:	eb 8b                	jmp    0x6151
    61c6:	83 7e fa 00          	cmp    WORD PTR [bp-0x6],0x0
    61ca:	75 b8                	jne    0x6184
    61cc:	c7 46 fa 01 00       	mov    WORD PTR [bp-0x6],0x1
    61d1:	80 4e fc 40          	or     BYTE PTR [bp-0x4],0x40
    61d5:	e9 79 ff             	jmp    0x6151
    61d8:	83 7e fa 00          	cmp    WORD PTR [bp-0x6],0x0
    61dc:	75 a6                	jne    0x6184
    61de:	c7 46 fa 01 00       	mov    WORD PTR [bp-0x6],0x1
    61e3:	80 66 fc bf          	and    BYTE PTR [bp-0x4],0xbf
    61e7:	e9 67 ff             	jmp    0x6151
    61ea:	b8 a4 01             	mov    ax,0x1a4
    61ed:	50                   	push   ax
    61ee:	ff 76 0e             	push   WORD PTR [bp+0xe]
    61f1:	56                   	push   si
    61f2:	ff 76 08             	push   WORD PTR [bp+0x8]
    61f5:	ff 76 06             	push   WORD PTR [bp+0x6]
    61f8:	9a 5a 17 40 05       	call   0x540:0x175a
    61fd:	83 c4 0a             	add    sp,0xa
    6200:	89 46 f6             	mov    WORD PTR [bp-0xa],ax
    6203:	0b c0                	or     ax,ax
    6205:	7d 03                	jge    0x620a
    6207:	e9 35 ff             	jmp    0x613f
    620a:	ff 06 90 05          	inc    WORD PTR ds:0x590
    620e:	8b 46 10             	mov    ax,WORD PTR [bp+0x10]
    6211:	8b f8                	mov    di,ax
    6213:	2d 3e 03             	sub    ax,0x33e
    6216:	05 2e 04             	add    ax,0x42e
    6219:	89 46 f4             	mov    WORD PTR [bp-0xc],ax
    621c:	8a 46 fe             	mov    al,BYTE PTR [bp-0x2]
    621f:	8b df                	mov    bx,di
    6221:	88 47 0a             	mov    BYTE PTR [bx+0xa],al
    6224:	2b c0                	sub    ax,ax
    6226:	89 45 02             	mov    WORD PTR [di+0x2],ax
    6229:	89 05                	mov    WORD PTR [di],ax
    622b:	89 45 08             	mov    WORD PTR [di+0x8],ax
    622e:	89 45 06             	mov    WORD PTR [di+0x6],ax
    6231:	8a 46 f6             	mov    al,BYTE PTR [bp-0xa]
    6234:	88 45 0b             	mov    BYTE PTR [di+0xb],al
    6237:	8a 46 fc             	mov    al,BYTE PTR [bp-0x4]
    623a:	8b 5e f4             	mov    bx,WORD PTR [bp-0xc]
    623d:	88 07                	mov    BYTE PTR [bx],al
    623f:	33 c0                	xor    ax,ax
    6241:	89 45 04             	mov    WORD PTR [di+0x4],ax
    6244:	89 47 04             	mov    WORD PTR [bx+0x4],ax
    6247:	8b c7                	mov    ax,di
    6249:	8c da                	mov    dx,ds
    624b:	5e                   	pop    si
    624c:	5f                   	pop    di
    624d:	8b e5                	mov    sp,bp
    624f:	5d                   	pop    bp
    6250:	cb                   	retf
    6251:	90                   	nop
    6252:	55                   	push   bp
    6253:	8b ec                	mov    bp,sp
    6255:	56                   	push   si
    6256:	57                   	push   di
    6257:	8b 76 04             	mov    si,WORD PTR [bp+0x4]
    625a:	bb 22 05             	mov    bx,0x522
    625d:	81 fe 4a 03          	cmp    si,0x34a
    6261:	74 12                	je     0x6275
    6263:	bb 26 05             	mov    bx,0x526
    6266:	81 fe 56 03          	cmp    si,0x356
    626a:	74 09                	je     0x6275
    626c:	bb 2a 05             	mov    bx,0x52a
    626f:	81 fe 6e 03          	cmp    si,0x36e
    6273:	75 58                	jne    0x62cd
    6275:	8b fe                	mov    di,si
    6277:	81 ef 3e 03          	sub    di,0x33e
    627b:	81 c7 2e 04          	add    di,0x42e
    627f:	f6 44 0a 0c          	test   BYTE PTR [si+0xa],0xc
    6283:	75 48                	jne    0x62cd
    6285:	f6 05 01             	test   BYTE PTR [di],0x1
    6288:	75 43                	jne    0x62cd
    628a:	8b 07                	mov    ax,WORD PTR [bx]
    628c:	8b 57 02             	mov    dx,WORD PTR [bx+0x2]
    628f:	8b c8                	mov    cx,ax
    6291:	0b ca                	or     cx,dx
    6293:	74 21                	je     0x62b6
    6295:	89 44 06             	mov    WORD PTR [si+0x6],ax
    6298:	89 54 08             	mov    WORD PTR [si+0x8],dx
    629b:	89 04                	mov    WORD PTR [si],ax
    629d:	89 54 02             	mov    WORD PTR [si+0x2],dx
    62a0:	c7 44 04 00 02       	mov    WORD PTR [si+0x4],0x200
    62a5:	c7 45 02 00 02       	mov    WORD PTR [di+0x2],0x200
    62aa:	80 4c 0a 02          	or     BYTE PTR [si+0xa],0x2
    62ae:	c6 05 11             	mov    BYTE PTR [di],0x11
    62b1:	b8 01 00             	mov    ax,0x1
    62b4:	eb 19                	jmp    0x62cf
    62b6:	53                   	push   bx
    62b7:	b8 00 02             	mov    ax,0x200
    62ba:	50                   	push   ax
    62bb:	9a 6b 1c 40 05       	call   0x540:0x1c6b
    62c0:	5b                   	pop    bx
    62c1:	5b                   	pop    bx
    62c2:	0b d2                	or     dx,dx
    62c4:	74 07                	je     0x62cd
    62c6:	89 07                	mov    WORD PTR [bx],ax
    62c8:	89 57 02             	mov    WORD PTR [bx+0x2],dx
    62cb:	eb c8                	jmp    0x6295
    62cd:	33 c0                	xor    ax,ax
    62cf:	5f                   	pop    di
    62d0:	5e                   	pop    si
    62d1:	5d                   	pop    bp
    62d2:	c3                   	ret
    62d3:	55                   	push   bp
    62d4:	8b ec                	mov    bp,sp
    62d6:	56                   	push   si
    62d7:	57                   	push   di
    62d8:	8b 76 06             	mov    si,WORD PTR [bp+0x6]
    62db:	8b fe                	mov    di,si
    62dd:	81 ef 3e 03          	sub    di,0x33e
    62e1:	81 c7 2e 04          	add    di,0x42e
    62e5:	f6 05 10             	test   BYTE PTR [di],0x10
    62e8:	74 2c                	je     0x6316
    62ea:	33 db                	xor    bx,bx
    62ec:	8a 5c 0b             	mov    bl,BYTE PTR [si+0xb]
    62ef:	f6 87 ea 02 40       	test   BYTE PTR [bx+0x2ea],0x40
    62f4:	74 20                	je     0x6316
    62f6:	1e                   	push   ds
    62f7:	56                   	push   si
    62f8:	e8 77 00             	call   0x6372
    62fb:	83 c4 04             	add    sp,0x4
    62fe:	83 7e 04 00          	cmp    WORD PTR [bp+0x4],0x0
    6302:	74 12                	je     0x6316
    6304:	33 c0                	xor    ax,ax
    6306:	88 05                	mov    BYTE PTR [di],al
    6308:	89 45 02             	mov    WORD PTR [di+0x2],ax
    630b:	89 04                	mov    WORD PTR [si],ax
    630d:	89 44 02             	mov    WORD PTR [si+0x2],ax
    6310:	89 44 06             	mov    WORD PTR [si+0x6],ax
    6313:	89 44 08             	mov    WORD PTR [si+0x8],ax
    6316:	5f                   	pop    di
    6317:	5e                   	pop    si
    6318:	5d                   	pop    bp
    6319:	c3                   	ret
    631a:	55                   	push   bp
    631b:	8b ec                	mov    bp,sp
    631d:	56                   	push   si
    631e:	8b 46 08             	mov    ax,WORD PTR [bp+0x8]
    6321:	0b 46 06             	or     ax,WORD PTR [bp+0x6]
    6324:	75 08                	jne    0x632e
    6326:	33 c0                	xor    ax,ax
    6328:	50                   	push   ax
    6329:	e8 ce 00             	call   0x63fa
    632c:	eb 3e                	jmp    0x636c
    632e:	ff 76 08             	push   WORD PTR [bp+0x8]
    6331:	ff 76 06             	push   WORD PTR [bp+0x6]
    6334:	e8 3b 00             	call   0x6372
    6337:	83 c4 04             	add    sp,0x4
    633a:	0b c0                	or     ax,ax
    633c:	74 06                	je     0x6344
    633e:	b8 ff ff             	mov    ax,0xffff
    6341:	eb 29                	jmp    0x636c
    6343:	90                   	nop
    6344:	8b 76 06             	mov    si,WORD PTR [bp+0x6]
    6347:	81 ee 3e 03          	sub    si,0x33e
    634b:	81 c6 2e 04          	add    si,0x42e
    634f:	f6 04 40             	test   BYTE PTR [si],0x40
    6352:	74 18                	je     0x636c
    6354:	c4 5e 06             	les    bx,DWORD PTR [bp+0x6]
    6357:	26 8a 47 0b          	mov    al,BYTE PTR es:[bx+0xb]
    635b:	2a e4                	sub    ah,ah
    635d:	50                   	push   ax
    635e:	9a 84 1b 40 05       	call   0x540:0x1b84
    6363:	83 c4 02             	add    sp,0x2
    6366:	3d 01 00             	cmp    ax,0x1
    6369:	f5                   	cmc
    636a:	1b c0                	sbb    ax,ax
    636c:	5e                   	pop    si
    636d:	8b e5                	mov    sp,bp
    636f:	5d                   	pop    bp
    6370:	cb                   	retf
    6371:	90                   	nop
    6372:	55                   	push   bp
    6373:	8b ec                	mov    bp,sp
    6375:	83 ec 02             	sub    sp,0x2
    6378:	57                   	push   di
    6379:	56                   	push   si
    637a:	33 ff                	xor    di,di
    637c:	8b 46 04             	mov    ax,WORD PTR [bp+0x4]
    637f:	8b f0                	mov    si,ax
    6381:	8b d8                	mov    bx,ax
    6383:	8a 4f 0a             	mov    cl,BYTE PTR [bx+0xa]
    6386:	8b d1                	mov    dx,cx
    6388:	80 e1 03             	and    cl,0x3
    638b:	80 f9 02             	cmp    cl,0x2
    638e:	75 49                	jne    0x63d9
    6390:	f6 c2 08             	test   dl,0x8
    6393:	75 0b                	jne    0x63a0
    6395:	81 eb 3e 03          	sub    bx,0x33e
    6399:	f6 87 2e 04 01       	test   BYTE PTR [bx+0x42e],0x1
    639e:	74 39                	je     0x63d9
    63a0:	8b 04                	mov    ax,WORD PTR [si]
    63a2:	2b 44 06             	sub    ax,WORD PTR [si+0x6]
    63a5:	89 46 fe             	mov    WORD PTR [bp-0x2],ax
    63a8:	0b c0                	or     ax,ax
    63aa:	7e 2d                	jle    0x63d9
    63ac:	50                   	push   ax
    63ad:	ff 74 08             	push   WORD PTR [si+0x8]
    63b0:	ff 74 06             	push   WORD PTR [si+0x6]
    63b3:	8a 44 0b             	mov    al,BYTE PTR [si+0xb]
    63b6:	2a e4                	sub    ah,ah
    63b8:	50                   	push   ax
    63b9:	9a 24 1a 40 05       	call   0x540:0x1a24
    63be:	83 c4 08             	add    sp,0x8
    63c1:	3b 46 fe             	cmp    ax,WORD PTR [bp-0x2]
    63c4:	75 0c                	jne    0x63d2
    63c6:	f6 44 0a 80          	test   BYTE PTR [si+0xa],0x80
    63ca:	74 0d                	je     0x63d9
    63cc:	80 64 0a fd          	and    BYTE PTR [si+0xa],0xfd
    63d0:	eb 07                	jmp    0x63d9
    63d2:	80 4c 0a 20          	or     BYTE PTR [si+0xa],0x20
    63d6:	bf ff ff             	mov    di,0xffff
    63d9:	8b 44 06             	mov    ax,WORD PTR [si+0x6]
    63dc:	8b 54 08             	mov    dx,WORD PTR [si+0x8]
    63df:	89 04                	mov    WORD PTR [si],ax
    63e1:	89 54 02             	mov    WORD PTR [si+0x2],dx
    63e4:	c7 44 04 00 00       	mov    WORD PTR [si+0x4],0x0
    63e9:	8b c7                	mov    ax,di
    63eb:	5e                   	pop    si
    63ec:	5f                   	pop    di
    63ed:	8b e5                	mov    sp,bp
    63ef:	5d                   	pop    bp
    63f0:	c3                   	ret
    63f1:	90                   	nop
    63f2:	b8 01 00             	mov    ax,0x1
    63f5:	50                   	push   ax
    63f6:	e8 01 00             	call   0x63fa
    63f9:	cb                   	retf
    63fa:	55                   	push   bp
    63fb:	8b ec                	mov    bp,sp
    63fd:	83 ec 02             	sub    sp,0x2
    6400:	57                   	push   di
    6401:	56                   	push   si
    6402:	be 3e 03             	mov    si,0x33e
    6405:	33 ff                	xor    di,di
    6407:	89 7e fe             	mov    WORD PTR [bp-0x2],di
    640a:	eb 21                	jmp    0x642d
    640c:	83 7e 04 00          	cmp    WORD PTR [bp+0x4],0x0
    6410:	75 18                	jne    0x642a
    6412:	f6 44 0a 02          	test   BYTE PTR [si+0xa],0x2
    6416:	74 12                	je     0x642a
    6418:	1e                   	push   ds
    6419:	56                   	push   si
    641a:	9a 1a 0f 40 05       	call   0x540:0xf1a
    641f:	83 c4 04             	add    sp,0x4
    6422:	40                   	inc    ax
    6423:	75 05                	jne    0x642a
    6425:	c7 46 fe ff ff       	mov    WORD PTR [bp-0x2],0xffff
    642a:	83 c6 0c             	add    si,0xc
    642d:	39 36 1e 05          	cmp    WORD PTR ds:0x51e,si
    6431:	72 1d                	jb     0x6450
    6433:	83 7e 04 01          	cmp    WORD PTR [bp+0x4],0x1
    6437:	75 d3                	jne    0x640c
    6439:	f6 44 0a 83          	test   BYTE PTR [si+0xa],0x83
    643d:	74 cd                	je     0x640c
    643f:	1e                   	push   ds
    6440:	56                   	push   si
    6441:	9a 1a 0f 40 05       	call   0x540:0xf1a
    6446:	83 c4 04             	add    sp,0x4
    6449:	40                   	inc    ax
    644a:	74 de                	je     0x642a
    644c:	47                   	inc    di
    644d:	eb db                	jmp    0x642a
    644f:	90                   	nop
    6450:	83 7e 04 01          	cmp    WORD PTR [bp+0x4],0x1
    6454:	75 04                	jne    0x645a
    6456:	8b c7                	mov    ax,di
    6458:	eb 03                	jmp    0x645d
    645a:	8b 46 fe             	mov    ax,WORD PTR [bp-0x2]
    645d:	5e                   	pop    si
    645e:	5f                   	pop    di
    645f:	8b e5                	mov    sp,bp
    6461:	5d                   	pop    bp
    6462:	c2 02 00             	ret    0x2
    6465:	90                   	nop
    6466:	ce                   	into
    6467:	10 d9                	adc    cl,bl
    6469:	10 ef                	adc    bh,ch
    646b:	10 23                	adc    BYTE PTR [bp+di],ah
    646d:	11 4f 11             	adc    WORD PTR [bx+0x11],cx
    6470:	57                   	push   di
    6471:	11 80 11 b2          	adc    WORD PTR [bx+si-0x4def],ax
    6475:	11 55 8b             	adc    WORD PTR [di-0x75],dx
    6478:	ec                   	in     al,dx
    6479:	b8 14 02             	mov    ax,0x214
    647c:	0e                   	push   cs
    647d:	e8 32 f2             	call   0x56b2
    6480:	56                   	push   si
    6481:	57                   	push   di
    6482:	33 c0                	xor    ax,ax
    6484:	89 46 f8             	mov    WORD PTR [bp-0x8],ax
    6487:	88 46 fb             	mov    BYTE PTR [bp-0x5],al
    648a:	c4 76 0a             	les    si,DWORD PTR [bp+0xa]
    648d:	26 ac                	lods   al,BYTE PTR es:[si]
    648f:	89 76 0a             	mov    WORD PTR [bp+0xa],si
    6492:	88 46 fe             	mov    BYTE PTR [bp-0x2],al
    6495:	0a c0                	or     al,al
    6497:	74 06                	je     0x649f
    6499:	83 7e f8 00          	cmp    WORD PTR [bp-0x8],0x0
    649d:	7d 06                	jge    0x64a5
    649f:	8b 46 f8             	mov    ax,WORD PTR [bp-0x8]
    64a2:	e9 b5 04             	jmp    0x695a
    64a5:	bb 2e 05             	mov    bx,0x52e
    64a8:	2c 20                	sub    al,0x20
    64aa:	3c 58                	cmp    al,0x58
    64ac:	77 05                	ja     0x64b3
    64ae:	d7                   	xlat   BYTE PTR ds:[bx]
    64af:	24 0f                	and    al,0xf
    64b1:	eb 02                	jmp    0x64b5
    64b3:	b0 00                	mov    al,0x0
    64b5:	b1 03                	mov    cl,0x3
    64b7:	d2 e0                	shl    al,cl
    64b9:	02 46 fb             	add    al,BYTE PTR [bp-0x5]
    64bc:	d7                   	xlat   BYTE PTR ds:[bx]
    64bd:	fe c1                	inc    cl
    64bf:	d2 e8                	shr    al,cl
    64c1:	88 46 fb             	mov    BYTE PTR [bp-0x5],al
    64c4:	98                   	cbw
    64c5:	8b d8                	mov    bx,ax
    64c7:	d1 e3                	shl    bx,1
    64c9:	2e ff a7 66 10       	jmp    WORD PTR cs:[bx+0x1066]
    64ce:	8a 56 fe             	mov    dl,BYTE PTR [bp-0x2]
    64d1:	b9 01 00             	mov    cx,0x1
    64d4:	e8 36 04             	call   0x690d
    64d7:	eb b1                	jmp    0x648a
    64d9:	33 c0                	xor    ax,ax
    64db:	89 46 f0             	mov    WORD PTR [bp-0x10],ax
    64de:	89 46 f6             	mov    WORD PTR [bp-0xa],ax
    64e1:	89 46 ee             	mov    WORD PTR [bp-0x12],ax
    64e4:	c7 46 fc 20 00       	mov    WORD PTR [bp-0x4],0x20
    64e9:	48                   	dec    ax
    64ea:	89 46 f4             	mov    WORD PTR [bp-0xc],ax
    64ed:	eb 9b                	jmp    0x648a
    64ef:	8a 46 fe             	mov    al,BYTE PTR [bp-0x2]
    64f2:	3c 2d                	cmp    al,0x2d
    64f4:	75 06                	jne    0x64fc
    64f6:	80 4e fc 04          	or     BYTE PTR [bp-0x4],0x4
    64fa:	eb 8e                	jmp    0x648a
    64fc:	3c 2b                	cmp    al,0x2b
    64fe:	75 06                	jne    0x6506
    6500:	80 4e fc 01          	or     BYTE PTR [bp-0x4],0x1
    6504:	eb 84                	jmp    0x648a
    6506:	3c 20                	cmp    al,0x20
    6508:	75 07                	jne    0x6511
    650a:	80 4e fc 02          	or     BYTE PTR [bp-0x4],0x2
    650e:	e9 79 ff             	jmp    0x648a
    6511:	3c 23                	cmp    al,0x23
    6513:	75 07                	jne    0x651c
    6515:	80 4e fc 80          	or     BYTE PTR [bp-0x4],0x80
    6519:	e9 6e ff             	jmp    0x648a
    651c:	80 4e fc 08          	or     BYTE PTR [bp-0x4],0x8
    6520:	e9 67 ff             	jmp    0x648a
    6523:	8a 4e fe             	mov    cl,BYTE PTR [bp-0x2]
    6526:	80 f9 2a             	cmp    cl,0x2a
    6529:	75 0f                	jne    0x653a
    652b:	e8 5c 03             	call   0x688a
    652e:	0b c0                	or     ax,ax
    6530:	79 17                	jns    0x6549
    6532:	f7 d8                	neg    ax
    6534:	80 4e fc 04          	or     BYTE PTR [bp-0x4],0x4
    6538:	eb 0f                	jmp    0x6549
    653a:	80 e9 30             	sub    cl,0x30
    653d:	32 ed                	xor    ch,ch
    653f:	8b 46 f6             	mov    ax,WORD PTR [bp-0xa]
    6542:	bb 0a 00             	mov    bx,0xa
    6545:	f7 e3                	mul    bx
    6547:	03 c1                	add    ax,cx
    6549:	89 46 f6             	mov    WORD PTR [bp-0xa],ax
    654c:	e9 3b ff             	jmp    0x648a
    654f:	c7 46 f4 00 00       	mov    WORD PTR [bp-0xc],0x0
    6554:	e9 33 ff             	jmp    0x648a
    6557:	8a 4e fe             	mov    cl,BYTE PTR [bp-0x2]
    655a:	80 f9 2a             	cmp    cl,0x2a
    655d:	75 0c                	jne    0x656b
    655f:	e8 28 03             	call   0x688a
    6562:	0b c0                	or     ax,ax
    6564:	79 14                	jns    0x657a
    6566:	b8 ff ff             	mov    ax,0xffff
    6569:	eb 0f                	jmp    0x657a
    656b:	80 e9 30             	sub    cl,0x30
    656e:	32 ed                	xor    ch,ch
    6570:	8b 46 f4             	mov    ax,WORD PTR [bp-0xc]
    6573:	bb 0a 00             	mov    bx,0xa
    6576:	f7 e3                	mul    bx
    6578:	03 c1                	add    ax,cx
    657a:	89 46 f4             	mov    WORD PTR [bp-0xc],ax
    657d:	e9 0a ff             	jmp    0x648a
    6580:	8a 46 fe             	mov    al,BYTE PTR [bp-0x2]
    6583:	3c 6c                	cmp    al,0x6c
    6585:	75 06                	jne    0x658d
    6587:	80 4e fc 10          	or     BYTE PTR [bp-0x4],0x10
    658b:	eb 22                	jmp    0x65af
    658d:	3c 46                	cmp    al,0x46
    658f:	75 06                	jne    0x6597
    6591:	80 4e fc 20          	or     BYTE PTR [bp-0x4],0x20
    6595:	eb 18                	jmp    0x65af
    6597:	3c 4e                	cmp    al,0x4e
    6599:	75 06                	jne    0x65a1
    659b:	80 4e fd 10          	or     BYTE PTR [bp-0x3],0x10
    659f:	eb 0e                	jmp    0x65af
    65a1:	3c 4c                	cmp    al,0x4c
    65a3:	75 06                	jne    0x65ab
    65a5:	80 4e fd 04          	or     BYTE PTR [bp-0x3],0x4
    65a9:	eb 04                	jmp    0x65af
    65ab:	80 4e fd 08          	or     BYTE PTR [bp-0x3],0x8
    65af:	e9 d8 fe             	jmp    0x648a
    65b2:	8a 46 fe             	mov    al,BYTE PTR [bp-0x2]
    65b5:	3c 64                	cmp    al,0x64
    65b7:	75 03                	jne    0x65bc
    65b9:	e9 94 01             	jmp    0x6750
    65bc:	3c 69                	cmp    al,0x69
    65be:	75 03                	jne    0x65c3
    65c0:	e9 8d 01             	jmp    0x6750
    65c3:	3c 75                	cmp    al,0x75
    65c5:	75 03                	jne    0x65ca
    65c7:	e9 8a 01             	jmp    0x6754
    65ca:	3c 58                	cmp    al,0x58
    65cc:	75 03                	jne    0x65d1
    65ce:	e9 89 01             	jmp    0x675a
    65d1:	3c 78                	cmp    al,0x78
    65d3:	75 03                	jne    0x65d8
    65d5:	e9 88 01             	jmp    0x6760
    65d8:	3c 6f                	cmp    al,0x6f
    65da:	75 03                	jne    0x65df
    65dc:	e9 a2 01             	jmp    0x6781
    65df:	3c 63                	cmp    al,0x63
    65e1:	74 1a                	je     0x65fd
    65e3:	3c 73                	cmp    al,0x73
    65e5:	74 27                	je     0x660e
    65e7:	3c 6e                	cmp    al,0x6e
    65e9:	74 51                	je     0x663c
    65eb:	3c 70                	cmp    al,0x70
    65ed:	74 60                	je     0x664f
    65ef:	3c 45                	cmp    al,0x45
    65f1:	74 07                	je     0x65fa
    65f3:	3c 47                	cmp    al,0x47
    65f5:	74 03                	je     0x65fa
    65f7:	e9 bb 00             	jmp    0x66b5
    65fa:	e9 b5 00             	jmp    0x66b2
    65fd:	e8 8a 02             	call   0x688a
    6600:	8d be ec fd          	lea    di,[bp-0x214]
    6604:	16                   	push   ss
    6605:	07                   	pop    es
    6606:	aa                   	stos   BYTE PTR es:[di],al
    6607:	4f                   	dec    di
    6608:	b9 01 00             	mov    cx,0x1
    660b:	e9 f1 01             	jmp    0x67ff
    660e:	e8 90 02             	call   0x68a1
    6611:	0b ff                	or     di,di
    6613:	75 12                	jne    0x6627
    6615:	8c c0                	mov    ax,es
    6617:	0b c0                	or     ax,ax
    6619:	75 0c                	jne    0x6627
    661b:	1e                   	push   ds
    661c:	07                   	pop    es
    661d:	bf 87 05             	mov    di,0x587
    6620:	8b 0e 8d 05          	mov    cx,WORD PTR ds:0x58d
    6624:	e9 d8 01             	jmp    0x67ff
    6627:	57                   	push   di
    6628:	8b 4e f4             	mov    cx,WORD PTR [bp-0xc]
    662b:	e3 07                	jcxz   0x6634
    662d:	32 c0                	xor    al,al
    662f:	f2 ae                	repnz scas al,BYTE PTR es:[di]
    6631:	75 01                	jne    0x6634
    6633:	4f                   	dec    di
    6634:	59                   	pop    cx
    6635:	2b f9                	sub    di,cx
    6637:	87 cf                	xchg   di,cx
    6639:	e9 c3 01             	jmp    0x67ff
    663c:	e8 62 02             	call   0x68a1
    663f:	8b 46 f8             	mov    ax,WORD PTR [bp-0x8]
    6642:	ab                   	stos   WORD PTR es:[di],ax
    6643:	f6 46 fc 10          	test   BYTE PTR [bp-0x4],0x10
    6647:	74 03                	je     0x664c
    6649:	33 c0                	xor    ax,ax
    664b:	ab                   	stos   WORD PTR es:[di],ax
    664c:	e9 3b fe             	jmp    0x648a
    664f:	f6 46 fc 30          	test   BYTE PTR [bp-0x4],0x30
    6653:	75 05                	jne    0x665a
    6655:	e8 32 02             	call   0x688a
    6658:	eb 39                	jmp    0x6693
    665a:	e8 36 02             	call   0x6893
    665d:	f6 46 fd 18          	test   BYTE PTR [bp-0x3],0x18
    6661:	75 30                	jne    0x6693
    6663:	c6 46 ff 07          	mov    BYTE PTR [bp-0x1],0x7
    6667:	b9 10 00             	mov    cx,0x10
    666a:	16                   	push   ss
    666b:	07                   	pop    es
    666c:	52                   	push   dx
    666d:	33 d2                	xor    dx,dx
    666f:	8d be f4 fd          	lea    di,[bp-0x20c]
    6673:	be 04 00             	mov    si,0x4
    6676:	e8 b0 02             	call   0x6929
    6679:	b9 10 00             	mov    cx,0x10
    667c:	8d be ef fd          	lea    di,[bp-0x211]
    6680:	58                   	pop    ax
    6681:	33 d2                	xor    dx,dx
    6683:	be 04 00             	mov    si,0x4
    6686:	e8 a0 02             	call   0x6929
    6689:	c6 86 f0 fd 3a       	mov    BYTE PTR [bp-0x210],0x3a
    668e:	b9 09 00             	mov    cx,0x9
    6691:	eb 18                	jmp    0x66ab
    6693:	c6 46 ff 07          	mov    BYTE PTR [bp-0x1],0x7
    6697:	b9 10 00             	mov    cx,0x10
    669a:	16                   	push   ss
    669b:	07                   	pop    es
    669c:	33 d2                	xor    dx,dx
    669e:	8d be ef fd          	lea    di,[bp-0x211]
    66a2:	be 04 00             	mov    si,0x4
    66a5:	e8 81 02             	call   0x6929
    66a8:	b9 04 00             	mov    cx,0x4
    66ab:	8d be ec fd          	lea    di,[bp-0x214]
    66af:	e9 4d 01             	jmp    0x67ff
    66b2:	ff 46 ee             	inc    WORD PTR [bp-0x12]
    66b5:	80 4e fc 40          	or     BYTE PTR [bp-0x4],0x40
    66b9:	8a 46 fe             	mov    al,BYTE PTR [bp-0x2]
    66bc:	0c 20                	or     al,0x20
    66be:	98                   	cbw
    66bf:	8b f0                	mov    si,ax
    66c1:	83 7e f4 00          	cmp    WORD PTR [bp-0xc],0x0
    66c5:	7f 13                	jg     0x66da
    66c7:	74 07                	je     0x66d0
    66c9:	c7 46 f4 06 00       	mov    WORD PTR [bp-0xc],0x6
    66ce:	eb 0a                	jmp    0x66da
    66d0:	83 f8 67             	cmp    ax,0x67
    66d3:	75 05                	jne    0x66da
    66d5:	c7 46 f4 01 00       	mov    WORD PTR [bp-0xc],0x1
    66da:	8d be ec fd          	lea    di,[bp-0x214]
    66de:	ff 76 ee             	push   WORD PTR [bp-0x12]
    66e1:	ff 76 f4             	push   WORD PTR [bp-0xc]
    66e4:	56                   	push   si
    66e5:	16                   	push   ss
    66e6:	57                   	push   di
    66e7:	ff 76 10             	push   WORD PTR [bp+0x10]
    66ea:	ff 76 0e             	push   WORD PTR [bp+0xe]
    66ed:	f6 46 fd 04          	test   BYTE PTR [bp-0x3],0x4
    66f1:	74 0a                	je     0x66fd
    66f3:	ff 1e aa 05          	call   DWORD PTR ds:0x5aa
    66f7:	83 46 0e 0a          	add    WORD PTR [bp+0xe],0xa
    66fb:	eb 08                	jmp    0x6705
    66fd:	ff 1e 96 05          	call   DWORD PTR ds:0x596
    6701:	83 46 0e 08          	add    WORD PTR [bp+0xe],0x8
    6705:	83 c4 0e             	add    sp,0xe
    6708:	f6 46 fc 80          	test   BYTE PTR [bp-0x4],0x80
    670c:	74 0f                	je     0x671d
    670e:	83 7e f4 00          	cmp    WORD PTR [bp-0xc],0x0
    6712:	75 09                	jne    0x671d
    6714:	16                   	push   ss
    6715:	57                   	push   di
    6716:	ff 1e a2 05          	call   DWORD PTR ds:0x5a2
    671a:	83 c4 04             	add    sp,0x4
    671d:	83 fe 67             	cmp    si,0x67
    6720:	75 10                	jne    0x6732
    6722:	f7 46 fc 80 00       	test   WORD PTR [bp-0x4],0x80
    6727:	75 09                	jne    0x6732
    6729:	16                   	push   ss
    672a:	57                   	push   di
    672b:	ff 1e 9e 05          	call   DWORD PTR ds:0x59e
    672f:	83 c4 04             	add    sp,0x4
    6732:	16                   	push   ss
    6733:	07                   	pop    es
    6734:	26 80 3d 2d          	cmp    BYTE PTR es:[di],0x2d
    6738:	75 05                	jne    0x673f
    673a:	47                   	inc    di
    673b:	80 4e fd 01          	or     BYTE PTR [bp-0x3],0x1
    673f:	b9 ff ff             	mov    cx,0xffff
    6742:	57                   	push   di
    6743:	b0 00                	mov    al,0x0
    6745:	f2 ae                	repnz scas al,BYTE PTR es:[di]
    6747:	4f                   	dec    di
    6748:	59                   	pop    cx
    6749:	2b f9                	sub    di,cx
    674b:	87 cf                	xchg   di,cx
    674d:	e9 af 00             	jmp    0x67ff
    6750:	80 4e fc 40          	or     BYTE PTR [bp-0x4],0x40
    6754:	c6 46 fa 0a          	mov    BYTE PTR [bp-0x6],0xa
    6758:	eb 35                	jmp    0x678f
    675a:	c6 46 ff 07          	mov    BYTE PTR [bp-0x1],0x7
    675e:	eb 04                	jmp    0x6764
    6760:	c6 46 ff 27          	mov    BYTE PTR [bp-0x1],0x27
    6764:	f6 46 fc 80          	test   BYTE PTR [bp-0x4],0x80
    6768:	74 11                	je     0x677b
    676a:	c7 46 f0 02 00       	mov    WORD PTR [bp-0x10],0x2
    676f:	c6 46 f2 30          	mov    BYTE PTR [bp-0xe],0x30
    6773:	b2 51                	mov    dl,0x51
    6775:	02 56 ff             	add    dl,BYTE PTR [bp-0x1]
    6778:	88 56 f3             	mov    BYTE PTR [bp-0xd],dl
    677b:	c6 46 fa 10          	mov    BYTE PTR [bp-0x6],0x10
    677f:	eb 0e                	jmp    0x678f
    6781:	f6 46 fc 80          	test   BYTE PTR [bp-0x4],0x80
    6785:	74 04                	je     0x678b
    6787:	80 4e fd 02          	or     BYTE PTR [bp-0x3],0x2
    678b:	c6 46 fa 08          	mov    BYTE PTR [bp-0x6],0x8
    678f:	f6 46 fc 10          	test   BYTE PTR [bp-0x4],0x10
    6793:	74 05                	je     0x679a
    6795:	e8 fb 00             	call   0x6893
    6798:	eb 0e                	jmp    0x67a8
    679a:	e8 ed 00             	call   0x688a
    679d:	f6 46 fc 40          	test   BYTE PTR [bp-0x4],0x40
    67a1:	74 03                	je     0x67a6
    67a3:	99                   	cwd
    67a4:	eb 02                	jmp    0x67a8
    67a6:	33 d2                	xor    dx,dx
    67a8:	f6 46 fc 40          	test   BYTE PTR [bp-0x4],0x40
    67ac:	74 0f                	je     0x67bd
    67ae:	0b d2                	or     dx,dx
    67b0:	7d 0b                	jge    0x67bd
    67b2:	80 4e fd 01          	or     BYTE PTR [bp-0x3],0x1
    67b6:	f7 d8                	neg    ax
    67b8:	83 d2 00             	adc    dx,0x0
    67bb:	f7 da                	neg    dx
    67bd:	83 7e f4 00          	cmp    WORD PTR [bp-0xc],0x0
    67c1:	7d 07                	jge    0x67ca
    67c3:	c7 46 f4 01 00       	mov    WORD PTR [bp-0xc],0x1
    67c8:	eb 04                	jmp    0x67ce
    67ca:	80 66 fc f7          	and    BYTE PTR [bp-0x4],0xf7
    67ce:	8b d8                	mov    bx,ax
    67d0:	0b da                	or     bx,dx
    67d2:	75 05                	jne    0x67d9
    67d4:	c7 46 f0 00 00       	mov    WORD PTR [bp-0x10],0x0
    67d9:	8d 7e eb             	lea    di,[bp-0x15]
    67dc:	16                   	push   ss
    67dd:	07                   	pop    es
    67de:	8a 4e fa             	mov    cl,BYTE PTR [bp-0x6]
    67e1:	32 ed                	xor    ch,ch
    67e3:	8b 76 f4             	mov    si,WORD PTR [bp-0xc]
    67e6:	e8 40 01             	call   0x6929
    67e9:	f6 46 fd 02          	test   BYTE PTR [bp-0x3],0x2
    67ed:	74 0e                	je     0x67fd
    67ef:	e3 06                	jcxz   0x67f7
    67f1:	26 80 3d 30          	cmp    BYTE PTR es:[di],0x30
    67f5:	74 06                	je     0x67fd
    67f7:	4f                   	dec    di
    67f8:	26 c6 05 30          	mov    BYTE PTR es:[di],0x30
    67fc:	41                   	inc    cx
    67fd:	eb 00                	jmp    0x67ff
    67ff:	f6 46 fc 40          	test   BYTE PTR [bp-0x4],0x40
    6803:	74 31                	je     0x6836
    6805:	f6 46 fd 01          	test   BYTE PTR [bp-0x3],0x1
    6809:	74 0b                	je     0x6816
    680b:	c6 46 f2 2d          	mov    BYTE PTR [bp-0xe],0x2d
    680f:	c7 46 f0 01 00       	mov    WORD PTR [bp-0x10],0x1
    6814:	eb 20                	jmp    0x6836
    6816:	f6 46 fc 01          	test   BYTE PTR [bp-0x4],0x1
    681a:	74 0b                	je     0x6827
    681c:	c6 46 f2 2b          	mov    BYTE PTR [bp-0xe],0x2b
    6820:	c7 46 f0 01 00       	mov    WORD PTR [bp-0x10],0x1
    6825:	eb 0f                	jmp    0x6836
    6827:	f6 46 fc 02          	test   BYTE PTR [bp-0x4],0x2
    682b:	74 09                	je     0x6836
    682d:	c6 46 f2 20          	mov    BYTE PTR [bp-0xe],0x20
    6831:	c7 46 f0 01 00       	mov    WORD PTR [bp-0x10],0x1
    6836:	8b 46 f6             	mov    ax,WORD PTR [bp-0xa]
    6839:	2b c1                	sub    ax,cx
    683b:	2b 46 f0             	sub    ax,WORD PTR [bp-0x10]
    683e:	7d 02                	jge    0x6842
    6840:	33 c0                	xor    ax,ax
    6842:	06                   	push   es
    6843:	57                   	push   di
    6844:	51                   	push   cx
    6845:	f6 46 fc 0c          	test   BYTE PTR [bp-0x4],0xc
    6849:	75 07                	jne    0x6852
    684b:	8b c8                	mov    cx,ax
    684d:	b2 20                	mov    dl,0x20
    684f:	e8 bb 00             	call   0x690d
    6852:	50                   	push   ax
    6853:	16                   	push   ss
    6854:	07                   	pop    es
    6855:	8d 7e f2             	lea    di,[bp-0xe]
    6858:	8b 4e f0             	mov    cx,WORD PTR [bp-0x10]
    685b:	e8 91 00             	call   0x68ef
    685e:	58                   	pop    ax
    685f:	f6 46 fc 08          	test   BYTE PTR [bp-0x4],0x8
    6863:	74 0d                	je     0x6872
    6865:	f6 46 fc 04          	test   BYTE PTR [bp-0x4],0x4
    6869:	75 07                	jne    0x6872
    686b:	8b c8                	mov    cx,ax
    686d:	b2 30                	mov    dl,0x30
    686f:	e8 9b 00             	call   0x690d
    6872:	59                   	pop    cx
    6873:	5f                   	pop    di
    6874:	07                   	pop    es
    6875:	50                   	push   ax
    6876:	e8 76 00             	call   0x68ef
    6879:	58                   	pop    ax
    687a:	f6 46 fc 04          	test   BYTE PTR [bp-0x4],0x4
    687e:	74 07                	je     0x6887
    6880:	8b c8                	mov    cx,ax
    6882:	b2 20                	mov    dl,0x20
    6884:	e8 86 00             	call   0x690d
    6887:	e9 00 fc             	jmp    0x648a
    688a:	c4 76 0e             	les    si,DWORD PTR [bp+0xe]
    688d:	26 ad                	lods   ax,WORD PTR es:[si]
    688f:	89 76 0e             	mov    WORD PTR [bp+0xe],si
    6892:	c3                   	ret
    6893:	c4 76 0e             	les    si,DWORD PTR [bp+0xe]
    6896:	26 ad                	lods   ax,WORD PTR es:[si]
    6898:	8b d0                	mov    dx,ax
    689a:	26 ad                	lods   ax,WORD PTR es:[si]
    689c:	92                   	xchg   dx,ax
    689d:	89 76 0e             	mov    WORD PTR [bp+0xe],si
    68a0:	c3                   	ret
    68a1:	f6 46 fc 20          	test   BYTE PTR [bp-0x4],0x20
    68a5:	74 08                	je     0x68af
    68a7:	e8 e9 ff             	call   0x6893
    68aa:	8e c2                	mov    es,dx
    68ac:	8b f8                	mov    di,ax
    68ae:	c3                   	ret
    68af:	e8 d8 ff             	call   0x688a
    68b2:	8b f8                	mov    di,ax
    68b4:	0b c0                	or     ax,ax
    68b6:	75 03                	jne    0x68bb
    68b8:	8e c0                	mov    es,ax
    68ba:	c3                   	ret
    68bb:	1e                   	push   ds
    68bc:	07                   	pop    es
    68bd:	c3                   	ret
    68be:	98                   	cbw
    68bf:	06                   	push   es
    68c0:	57                   	push   di
    68c1:	c4 5e 06             	les    bx,DWORD PTR [bp+0x6]
    68c4:	26 ff 4f 04          	dec    WORD PTR es:[bx+0x4]
    68c8:	78 10                	js     0x68da
    68ca:	26 8b 3f             	mov    di,WORD PTR es:[bx]
    68cd:	26 ff 07             	inc    WORD PTR es:[bx]
    68d0:	26 8e 47 02          	mov    es,WORD PTR es:[bx+0x2]
    68d4:	aa                   	stos   BYTE PTR es:[di],al
    68d5:	33 c0                	xor    ax,ax
    68d7:	5f                   	pop    di
    68d8:	07                   	pop    es
    68d9:	c3                   	ret
    68da:	51                   	push   cx
    68db:	52                   	push   dx
    68dc:	06                   	push   es
    68dd:	53                   	push   bx
    68de:	50                   	push   ax
    68df:	0e                   	push   cs
    68e0:	e8 0f f7             	call   0x5ff2
    68e3:	83 c4 06             	add    sp,0x6
    68e6:	5a                   	pop    dx
    68e7:	59                   	pop    cx
    68e8:	83 f8 ff             	cmp    ax,0xffff
    68eb:	75 e8                	jne    0x68d5
    68ed:	eb e8                	jmp    0x68d7
    68ef:	e3 1b                	jcxz   0x690c
    68f1:	8b f7                	mov    si,di
    68f3:	01 4e f8             	add    WORD PTR [bp-0x8],cx
    68f6:	57                   	push   di
    68f7:	33 ff                	xor    di,di
    68f9:	26 ac                	lods   al,BYTE PTR es:[si]
    68fb:	e8 c0 ff             	call   0x68be
    68fe:	0b f8                	or     di,ax
    6900:	e2 f7                	loop   0x68f9
    6902:	0b ff                	or     di,di
    6904:	5f                   	pop    di
    6905:	74 05                	je     0x690c
    6907:	c7 46 f8 ff ff       	mov    WORD PTR [bp-0x8],0xffff
    690c:	c3                   	ret
    690d:	e3 19                	jcxz   0x6928
    690f:	01 4e f8             	add    WORD PTR [bp-0x8],cx
    6912:	57                   	push   di
    6913:	33 ff                	xor    di,di
    6915:	8a c2                	mov    al,dl
    6917:	e8 a4 ff             	call   0x68be
    691a:	0b f8                	or     di,ax
    691c:	e2 f7                	loop   0x6915
    691e:	0b ff                	or     di,di
    6920:	5f                   	pop    di
    6921:	74 05                	je     0x6928
    6923:	c7 46 f8 ff ff       	mov    WORD PTR [bp-0x8],0xffff
    6928:	c3                   	ret
    6929:	fd                   	std
    692a:	57                   	push   di
    692b:	93                   	xchg   bx,ax
    692c:	0b f6                	or     si,si
    692e:	7f 0a                	jg     0x693a
    6930:	0b db                	or     bx,bx
    6932:	75 06                	jne    0x693a
    6934:	0b d2                	or     dx,dx
    6936:	75 02                	jne    0x693a
    6938:	eb 1a                	jmp    0x6954
    693a:	92                   	xchg   dx,ax
    693b:	33 d2                	xor    dx,dx
    693d:	f7 f1                	div    cx
    693f:	93                   	xchg   bx,ax
    6940:	f7 f1                	div    cx
    6942:	92                   	xchg   dx,ax
    6943:	87 d3                	xchg   bx,dx
    6945:	04 30                	add    al,0x30
    6947:	3c 39                	cmp    al,0x39
    6949:	76 03                	jbe    0x694e
    694b:	02 46 ff             	add    al,BYTE PTR [bp-0x1]
    694e:	aa                   	stos   BYTE PTR es:[di],al
    694f:	8b c2                	mov    ax,dx
    6951:	4e                   	dec    si
    6952:	eb d8                	jmp    0x692c
    6954:	59                   	pop    cx
    6955:	2b cf                	sub    cx,di
    6957:	47                   	inc    di
    6958:	fc                   	cld
    6959:	c3                   	ret
    695a:	5f                   	pop    di
    695b:	5e                   	pop    si
    695c:	8b e5                	mov    sp,bp
    695e:	5d                   	pop    bp
    695f:	cb                   	retf
    6960:	55                   	push   bp
    6961:	8b ec                	mov    bp,sp
    6963:	83 ec 04             	sub    sp,0x4
    6966:	56                   	push   si
    6967:	be 3e 03             	mov    si,0x33e
    696a:	2b c0                	sub    ax,ax
    696c:	89 46 fe             	mov    WORD PTR [bp-0x2],ax
    696f:	89 46 fc             	mov    WORD PTR [bp-0x4],ax
    6972:	eb 03                	jmp    0x6977
    6974:	83 c6 0c             	add    si,0xc
    6977:	39 36 1e 05          	cmp    WORD PTR ds:0x51e,si
    697b:	72 26                	jb     0x69a3
    697d:	f6 44 0a 83          	test   BYTE PTR [si+0xa],0x83
    6981:	75 f1                	jne    0x6974
    6983:	c6 44 0a 00          	mov    BYTE PTR [si+0xa],0x0
    6987:	c7 44 04 00 00       	mov    WORD PTR [si+0x4],0x0
    698c:	2b c0                	sub    ax,ax
    698e:	89 44 08             	mov    WORD PTR [si+0x8],ax
    6991:	89 44 06             	mov    WORD PTR [si+0x6],ax
    6994:	89 44 02             	mov    WORD PTR [si+0x2],ax
    6997:	89 04                	mov    WORD PTR [si],ax
    6999:	c6 44 0b ff          	mov    BYTE PTR [si+0xb],0xff
    699d:	89 76 fc             	mov    WORD PTR [bp-0x4],si
    69a0:	8c 5e fe             	mov    WORD PTR [bp-0x2],ds
    69a3:	8b 46 fc             	mov    ax,WORD PTR [bp-0x4]
    69a6:	8b 56 fe             	mov    dx,WORD PTR [bp-0x2]
    69a9:	5e                   	pop    si
    69aa:	8b e5                	mov    sp,bp
    69ac:	5d                   	pop    bp
    69ad:	cb                   	retf
    69ae:	55                   	push   bp
    69af:	8b ec                	mov    bp,sp
    69b1:	8b 5e 06             	mov    bx,WORD PTR [bp+0x6]
    69b4:	3b 1e e8 02          	cmp    bx,WORD PTR ds:0x2e8
    69b8:	72 06                	jb     0x69c0
    69ba:	b8 00 09             	mov    ax,0x900
    69bd:	f9                   	stc
    69be:	eb 0b                	jmp    0x69cb
    69c0:	b4 3e                	mov    ah,0x3e
    69c2:	cd 21                	int    0x21
    69c4:	72 05                	jb     0x69cb
    69c6:	c6 87 ea 02 00       	mov    BYTE PTR [bx+0x2ea],0x0
    69cb:	e9 30 f5             	jmp    0x5efe
    69ce:	55                   	push   bp
    69cf:	8b ec                	mov    bp,sp
    69d1:	83 ec 04             	sub    sp,0x4
    69d4:	8b 5e 06             	mov    bx,WORD PTR [bp+0x6]
    69d7:	3b 1e e8 02          	cmp    bx,WORD PTR ds:0x2e8
    69db:	72 05                	jb     0x69e2
    69dd:	b8 00 09             	mov    ax,0x900
    69e0:	eb 31                	jmp    0x6a13
    69e2:	83 3e 94 05 00       	cmp    WORD PTR ds:0x594,0x0
    69e7:	74 4f                	je     0x6a38
    69e9:	f7 46 0a 00 80       	test   WORD PTR [bp+0xa],0x8000
    69ee:	74 48                	je     0x6a38
    69f0:	83 7e 0c 00          	cmp    WORD PTR [bp+0xc],0x0
    69f4:	74 1a                	je     0x6a10
    69f6:	33 c9                	xor    cx,cx
    69f8:	8b d1                	mov    dx,cx
    69fa:	b8 01 42             	mov    ax,0x4201
    69fd:	cd 21                	int    0x21
    69ff:	72 4b                	jb     0x6a4c
    6a01:	f7 46 0c 02 00       	test   WORD PTR [bp+0xc],0x2
    6a06:	75 0e                	jne    0x6a16
    6a08:	03 46 08             	add    ax,WORD PTR [bp+0x8]
    6a0b:	13 56 0a             	adc    dx,WORD PTR [bp+0xa]
    6a0e:	79 28                	jns    0x6a38
    6a10:	b8 00 16             	mov    ax,0x1600
    6a13:	f9                   	stc
    6a14:	eb 36                	jmp    0x6a4c
    6a16:	89 56 fe             	mov    WORD PTR [bp-0x2],dx
    6a19:	89 46 fc             	mov    WORD PTR [bp-0x4],ax
    6a1c:	8b d1                	mov    dx,cx
    6a1e:	b8 02 42             	mov    ax,0x4202
    6a21:	cd 21                	int    0x21
    6a23:	03 46 08             	add    ax,WORD PTR [bp+0x8]
    6a26:	13 56 0a             	adc    dx,WORD PTR [bp+0xa]
    6a29:	79 0d                	jns    0x6a38
    6a2b:	8b 4e fe             	mov    cx,WORD PTR [bp-0x2]
    6a2e:	8b 56 fc             	mov    dx,WORD PTR [bp-0x4]
    6a31:	b8 00 42             	mov    ax,0x4200
    6a34:	cd 21                	int    0x21
    6a36:	eb d8                	jmp    0x6a10
    6a38:	8b 56 08             	mov    dx,WORD PTR [bp+0x8]
    6a3b:	8b 4e 0a             	mov    cx,WORD PTR [bp+0xa]
    6a3e:	8a 46 0c             	mov    al,BYTE PTR [bp+0xc]
    6a41:	b4 42                	mov    ah,0x42
    6a43:	cd 21                	int    0x21
    6a45:	72 05                	jb     0x6a4c
    6a47:	80 a7 ea 02 fd       	and    BYTE PTR [bx+0x2ea],0xfd
    6a4c:	e9 c4 f4             	jmp    0x5f13
    6a4f:	00 55 8b             	add    BYTE PTR [di-0x75],dl
    6a52:	ec                   	in     al,dx
    6a53:	57                   	push   di
    6a54:	56                   	push   si
    6a55:	1e                   	push   ds
    6a56:	c5 76 06             	lds    si,DWORD PTR [bp+0x6]
    6a59:	33 c0                	xor    ax,ax
    6a5b:	99                   	cwd
    6a5c:	33 db                	xor    bx,bx
    6a5e:	ac                   	lods   al,BYTE PTR ds:[si]
    6a5f:	3c 20                	cmp    al,0x20
    6a61:	74 fb                	je     0x6a5e
    6a63:	3c 09                	cmp    al,0x9
    6a65:	74 f7                	je     0x6a5e
    6a67:	50                   	push   ax
    6a68:	3c 2d                	cmp    al,0x2d
    6a6a:	74 04                	je     0x6a70
    6a6c:	3c 2b                	cmp    al,0x2b
    6a6e:	75 01                	jne    0x6a71
    6a70:	ac                   	lods   al,BYTE PTR ds:[si]
    6a71:	3c 39                	cmp    al,0x39
    6a73:	77 1f                	ja     0x6a94
    6a75:	2c 30                	sub    al,0x30
    6a77:	72 1b                	jb     0x6a94
    6a79:	d1 e3                	shl    bx,1
    6a7b:	d1 d2                	rcl    dx,1
    6a7d:	8b cb                	mov    cx,bx
    6a7f:	8b fa                	mov    di,dx
    6a81:	d1 e3                	shl    bx,1
    6a83:	d1 d2                	rcl    dx,1
    6a85:	d1 e3                	shl    bx,1
    6a87:	d1 d2                	rcl    dx,1
    6a89:	03 d9                	add    bx,cx
    6a8b:	13 d7                	adc    dx,di
    6a8d:	03 d8                	add    bx,ax
    6a8f:	83 d2 00             	adc    dx,0x0
    6a92:	eb dc                	jmp    0x6a70
    6a94:	58                   	pop    ax
    6a95:	3c 2d                	cmp    al,0x2d
    6a97:	93                   	xchg   bx,ax
    6a98:	75 07                	jne    0x6aa1
    6a9a:	f7 d8                	neg    ax
    6a9c:	83 d2 00             	adc    dx,0x0
    6a9f:	f7 da                	neg    dx
    6aa1:	1f                   	pop    ds
    6aa2:	5e                   	pop    si
    6aa3:	5f                   	pop    di
    6aa4:	5d                   	pop    bp
    6aa5:	cb                   	retf
    6aa6:	55                   	push   bp
    6aa7:	8b ec                	mov    bp,sp
    6aa9:	56                   	push   si
    6aaa:	57                   	push   di
    6aab:	b3 01                	mov    bl,0x1
    6aad:	8b 4e 0c             	mov    cx,WORD PTR [bp+0xc]
    6ab0:	8b 46 06             	mov    ax,WORD PTR [bp+0x6]
    6ab3:	33 d2                	xor    dx,dx
    6ab5:	83 f9 0a             	cmp    cx,0xa
    6ab8:	75 01                	jne    0x6abb
    6aba:	99                   	cwd
    6abb:	1e                   	push   ds
    6abc:	c5 7e 08             	lds    di,DWORD PTR [bp+0x8]
    6abf:	e9 2b 05             	jmp    0x6fed
    6ac2:	55                   	push   bp
    6ac3:	8b ec                	mov    bp,sp
    6ac5:	1e                   	push   ds
    6ac6:	c5 56 06             	lds    dx,DWORD PTR [bp+0x6]
    6ac9:	b4 41                	mov    ah,0x41
    6acb:	cd 21                	int    0x21
    6acd:	1f                   	pop    ds
    6ace:	e9 2d f4             	jmp    0x5efe
    6ad1:	00 53 06             	add    BYTE PTR [bp+di+0x6],dl
    6ad4:	51                   	push   cx
    6ad5:	b9 00 04             	mov    cx,0x400
    6ad8:	87 0e be 05          	xchg   WORD PTR ds:0x5be,cx
    6adc:	51                   	push   cx
    6add:	50                   	push   ax
    6ade:	9a 6b 1c 40 05       	call   0x540:0x1c6b
    6ae3:	5b                   	pop    bx
    6ae4:	8f 06 be 05          	pop    WORD PTR ds:0x5be
    6ae8:	59                   	pop    cx
    6ae9:	8b da                	mov    bx,dx
    6aeb:	0b d8                	or     bx,ax
    6aed:	74 03                	je     0x6af2
    6aef:	07                   	pop    es
    6af0:	5b                   	pop    bx
    6af1:	c3                   	ret
    6af2:	8b c1                	mov    ax,cx
    6af4:	e9 11 ea             	jmp    0x5508
    6af7:	00 55 8b             	add    BYTE PTR [di-0x75],dl
    6afa:	ec                   	in     al,dx
    6afb:	9a f2 0f 40 05       	call   0x540:0xff2
    6b00:	a0 15 03             	mov    al,ds:0x315
    6b03:	0a c0                	or     al,al
    6b05:	74 05                	je     0x6b0c
    6b07:	9a 04 1e 40 05       	call   0x540:0x1e04
    6b0c:	5d                   	pop    bp
    6b0d:	cb                   	retf
    6b0e:	55                   	push   bp
    6b0f:	8b ec                	mov    bp,sp
    6b11:	56                   	push   si
    6b12:	8b 76 04             	mov    si,WORD PTR [bp+0x4]
    6b15:	b8 00 02             	mov    ax,0x200
    6b18:	50                   	push   ax
    6b19:	9a 6b 1c 40 05       	call   0x540:0x1c6b
    6b1e:	59                   	pop    cx
    6b1f:	8b de                	mov    bx,si
    6b21:	81 eb 3e 03          	sub    bx,0x33e
    6b25:	81 c3 2e 04          	add    bx,0x42e
    6b29:	0b d2                	or     dx,dx
    6b2b:	74 0b                	je     0x6b38
    6b2d:	80 4c 0a 08          	or     BYTE PTR [si+0xa],0x8
    6b31:	c7 47 02 00 02       	mov    WORD PTR [bx+0x2],0x200
    6b36:	eb 0e                	jmp    0x6b46
    6b38:	80 4c 0a 04          	or     BYTE PTR [si+0xa],0x4
    6b3c:	c7 47 02 01 00       	mov    WORD PTR [bx+0x2],0x1
    6b41:	8c da                	mov    dx,ds
    6b43:	8d 47 01             	lea    ax,[bx+0x1]
    6b46:	89 54 02             	mov    WORD PTR [si+0x2],dx
    6b49:	89 04                	mov    WORD PTR [si],ax
    6b4b:	89 54 08             	mov    WORD PTR [si+0x8],dx
    6b4e:	89 44 06             	mov    WORD PTR [si+0x6],ax
    6b51:	c7 44 04 00 00       	mov    WORD PTR [si+0x4],0x0
    6b56:	5e                   	pop    si
    6b57:	5d                   	pop    bp
    6b58:	c3                   	ret
    6b59:	00 55 8b             	add    BYTE PTR [di-0x75],dl
    6b5c:	ec                   	in     al,dx
    6b5d:	83 ec 04             	sub    sp,0x4
    6b60:	32 ff                	xor    bh,bh
    6b62:	80 3e e2 02 03       	cmp    BYTE PTR ds:0x2e2,0x3
    6b67:	72 03                	jb     0x6b6c
    6b69:	8a 7e 0c             	mov    bh,BYTE PTR [bp+0xc]
    6b6c:	8b 46 0e             	mov    ax,WORD PTR [bp+0xe]
    6b6f:	89 46 0c             	mov    WORD PTR [bp+0xc],ax
    6b72:	eb 08                	jmp    0x6b7c
    6b74:	55                   	push   bp
    6b75:	8b ec                	mov    bp,sp
    6b77:	83 ec 04             	sub    sp,0x4
    6b7a:	32 ff                	xor    bh,bh
    6b7c:	88 7e fe             	mov    BYTE PTR [bp-0x2],bh
    6b7f:	8b 46 0a             	mov    ax,WORD PTR [bp+0xa]
    6b82:	8b c8                	mov    cx,ax
    6b84:	c6 46 fc 00          	mov    BYTE PTR [bp-0x4],0x0
    6b88:	a9 00 80             	test   ax,0x8000
    6b8b:	75 10                	jne    0x6b9d
    6b8d:	a9 00 40             	test   ax,0x4000
    6b90:	75 07                	jne    0x6b99
    6b92:	f6 06 b9 05 80       	test   BYTE PTR ds:0x5b9,0x80
    6b97:	75 04                	jne    0x6b9d
    6b99:	c6 46 fc 80          	mov    BYTE PTR [bp-0x4],0x80
    6b9d:	1e                   	push   ds
    6b9e:	c5 56 06             	lds    dx,DWORD PTR [bp+0x6]
    6ba1:	24 03                	and    al,0x3
    6ba3:	0a c7                	or     al,bh
    6ba5:	b4 3d                	mov    ah,0x3d
    6ba7:	cd 21                	int    0x21
    6ba9:	1f                   	pop    ds
    6baa:	73 12                	jae    0x6bbe
    6bac:	83 f8 02             	cmp    ax,0x2
    6baf:	75 09                	jne    0x6bba
    6bb1:	f7 c1 00 01          	test   cx,0x100
    6bb5:	74 03                	je     0x6bba
    6bb7:	e9 a5 00             	jmp    0x6c5f
    6bba:	f9                   	stc
    6bbb:	e9 55 f3             	jmp    0x5f13
    6bbe:	93                   	xchg   bx,ax
    6bbf:	8b c1                	mov    ax,cx
    6bc1:	25 00 05             	and    ax,0x500
    6bc4:	3d 00 05             	cmp    ax,0x500
    6bc7:	75 09                	jne    0x6bd2
    6bc9:	b4 3e                	mov    ah,0x3e
    6bcb:	cd 21                	int    0x21
    6bcd:	b8 00 11             	mov    ax,0x1100
    6bd0:	eb e8                	jmp    0x6bba
    6bd2:	c6 46 fd 01          	mov    BYTE PTR [bp-0x3],0x1
    6bd6:	b8 00 44             	mov    ax,0x4400
    6bd9:	cd 21                	int    0x21
    6bdb:	f6 c2 80             	test   dl,0x80
    6bde:	74 04                	je     0x6be4
    6be0:	80 4e fc 40          	or     BYTE PTR [bp-0x4],0x40
    6be4:	f6 46 fc 40          	test   BYTE PTR [bp-0x4],0x40
    6be8:	74 03                	je     0x6bed
    6bea:	e9 df 00             	jmp    0x6ccc
    6bed:	8b 46 0a             	mov    ax,WORD PTR [bp+0xa]
    6bf0:	a9 00 02             	test   ax,0x200
    6bf3:	74 1e                	je     0x6c13
    6bf5:	a9 03 00             	test   ax,0x3
    6bf8:	74 09                	je     0x6c03
    6bfa:	33 c9                	xor    cx,cx
    6bfc:	b4 40                	mov    ah,0x40
    6bfe:	cd 21                	int    0x21
    6c00:	e9 c9 00             	jmp    0x6ccc
    6c03:	b4 3e                	mov    ah,0x3e
    6c05:	cd 21                	int    0x21
    6c07:	1e                   	push   ds
    6c08:	c5 56 06             	lds    dx,DWORD PTR [bp+0x6]
    6c0b:	b8 00 43             	mov    ax,0x4300
    6c0e:	cd 21                	int    0x21
    6c10:	1f                   	pop    ds
    6c11:	eb 69                	jmp    0x6c7c
    6c13:	f6 46 fc 80          	test   BYTE PTR [bp-0x4],0x80
    6c17:	75 03                	jne    0x6c1c
    6c19:	e9 b0 00             	jmp    0x6ccc
    6c1c:	a9 02 00             	test   ax,0x2
    6c1f:	75 03                	jne    0x6c24
    6c21:	e9 a8 00             	jmp    0x6ccc
    6c24:	b9 ff ff             	mov    cx,0xffff
    6c27:	8b d1                	mov    dx,cx
    6c29:	b8 02 42             	mov    ax,0x4202
    6c2c:	cd 21                	int    0x21
    6c2e:	f7 d9                	neg    cx
    6c30:	1e                   	push   ds
    6c31:	16                   	push   ss
    6c32:	1f                   	pop    ds
    6c33:	8d 56 ff             	lea    dx,[bp-0x1]
    6c36:	b4 3f                	mov    ah,0x3f
    6c38:	cd 21                	int    0x21
    6c3a:	1f                   	pop    ds
    6c3b:	0b c0                	or     ax,ax
    6c3d:	74 15                	je     0x6c54
    6c3f:	80 7e ff 1a          	cmp    BYTE PTR [bp-0x1],0x1a
    6c43:	75 0f                	jne    0x6c54
    6c45:	f7 d9                	neg    cx
    6c47:	8b d1                	mov    dx,cx
    6c49:	b8 02 42             	mov    ax,0x4202
    6c4c:	cd 21                	int    0x21
    6c4e:	33 c9                	xor    cx,cx
    6c50:	b4 40                	mov    ah,0x40
    6c52:	cd 21                	int    0x21
    6c54:	33 c9                	xor    cx,cx
    6c56:	8b d1                	mov    dx,cx
    6c58:	b8 00 42             	mov    ax,0x4200
    6c5b:	cd 21                	int    0x21
    6c5d:	eb 6d                	jmp    0x6ccc
    6c5f:	c6 46 fd 00          	mov    BYTE PTR [bp-0x3],0x0
    6c63:	8b 4e 0c             	mov    cx,WORD PTR [bp+0xc]
    6c66:	e8 ac 00             	call   0x6d15
    6c69:	89 4e 0c             	mov    WORD PTR [bp+0xc],cx
    6c6c:	f6 46 fe ff          	test   BYTE PTR [bp-0x2],0xff
    6c70:	75 07                	jne    0x6c79
    6c72:	f7 46 0a 02 00       	test   WORD PTR [bp+0xa],0x2
    6c77:	75 03                	jne    0x6c7c
    6c79:	80 e1 fe             	and    cl,0xfe
    6c7c:	1e                   	push   ds
    6c7d:	c5 56 06             	lds    dx,DWORD PTR [bp+0x6]
    6c80:	b4 3c                	mov    ah,0x3c
    6c82:	cd 21                	int    0x21
    6c84:	1f                   	pop    ds
    6c85:	73 03                	jae    0x6c8a
    6c87:	e9 89 f2             	jmp    0x5f13
    6c8a:	93                   	xchg   bx,ax
    6c8b:	f6 46 fe ff          	test   BYTE PTR [bp-0x2],0xff
    6c8f:	75 07                	jne    0x6c98
    6c91:	f7 46 0a 02 00       	test   WORD PTR [bp+0xa],0x2
    6c96:	75 34                	jne    0x6ccc
    6c98:	b4 3e                	mov    ah,0x3e
    6c9a:	cd 21                	int    0x21
    6c9c:	8a 46 0a             	mov    al,BYTE PTR [bp+0xa]
    6c9f:	24 03                	and    al,0x3
    6ca1:	0a 46 fe             	or     al,BYTE PTR [bp-0x2]
    6ca4:	1e                   	push   ds
    6ca5:	c5 56 06             	lds    dx,DWORD PTR [bp+0x6]
    6ca8:	b4 3d                	mov    ah,0x3d
    6caa:	cd 21                	int    0x21
    6cac:	1f                   	pop    ds
    6cad:	72 d8                	jb     0x6c87
    6caf:	93                   	xchg   bx,ax
    6cb0:	f6 46 fd 01          	test   BYTE PTR [bp-0x3],0x1
    6cb4:	75 16                	jne    0x6ccc
    6cb6:	f7 46 0c 01 00       	test   WORD PTR [bp+0xc],0x1
    6cbb:	74 0f                	je     0x6ccc
    6cbd:	80 c9 01             	or     cl,0x1
    6cc0:	1e                   	push   ds
    6cc1:	c5 56 06             	lds    dx,DWORD PTR [bp+0x6]
    6cc4:	b8 01 43             	mov    ax,0x4301
    6cc7:	cd 21                	int    0x21
    6cc9:	1f                   	pop    ds
    6cca:	72 bb                	jb     0x6c87
    6ccc:	f6 46 fc 40          	test   BYTE PTR [bp-0x4],0x40
    6cd0:	75 3f                	jne    0x6d11
    6cd2:	1e                   	push   ds
    6cd3:	c5 56 06             	lds    dx,DWORD PTR [bp+0x6]
    6cd6:	b8 00 43             	mov    ax,0x4300
    6cd9:	cd 21                	int    0x21
    6cdb:	1f                   	pop    ds
    6cdc:	8b c1                	mov    ax,cx
    6cde:	32 c9                	xor    cl,cl
    6ce0:	83 e0 01             	and    ax,0x1
    6ce3:	74 02                	je     0x6ce7
    6ce5:	b1 10                	mov    cl,0x10
    6ce7:	f7 46 0a 08 00       	test   WORD PTR [bp+0xa],0x8
    6cec:	74 03                	je     0x6cf1
    6cee:	80 c9 20             	or     cl,0x20
    6cf1:	3b 1e e8 02          	cmp    bx,WORD PTR ds:0x2e8
    6cf5:	72 0a                	jb     0x6d01
    6cf7:	b4 3e                	mov    ah,0x3e
    6cf9:	cd 21                	int    0x21
    6cfb:	b8 00 18             	mov    ax,0x1800
    6cfe:	e9 b9 fe             	jmp    0x6bba
    6d01:	0a 4e fc             	or     cl,BYTE PTR [bp-0x4]
    6d04:	80 c9 01             	or     cl,0x1
    6d07:	88 8f ea 02          	mov    BYTE PTR [bx+0x2ea],cl
    6d0b:	8b c3                	mov    ax,bx
    6d0d:	8b e5                	mov    sp,bp
    6d0f:	5d                   	pop    bp
    6d10:	cb                   	retf
    6d11:	32 c9                	xor    cl,cl
    6d13:	eb dc                	jmp    0x6cf1
    6d15:	a1 dc 02             	mov    ax,ds:0x2dc
    6d18:	f7 d0                	not    ax
    6d1a:	23 c1                	and    ax,cx
    6d1c:	33 c9                	xor    cx,cx
    6d1e:	a8 80                	test   al,0x80
    6d20:	75 03                	jne    0x6d25
    6d22:	80 c9 01             	or     cl,0x1
    6d25:	c3                   	ret
    6d26:	55                   	push   bp
    6d27:	8b ec                	mov    bp,sp
    6d29:	83 ec 02             	sub    sp,0x2
    6d2c:	8b 5e 06             	mov    bx,WORD PTR [bp+0x6]
    6d2f:	3b 1e e8 02          	cmp    bx,WORD PTR ds:0x2e8
    6d33:	72 06                	jb     0x6d3b
    6d35:	f9                   	stc
    6d36:	b8 00 09             	mov    ax,0x900
    6d39:	eb 73                	jmp    0x6dae
    6d3b:	33 c0                	xor    ax,ax
    6d3d:	8b 4e 0c             	mov    cx,WORD PTR [bp+0xc]
    6d40:	e3 6c                	jcxz   0x6dae
    6d42:	f6 87 ea 02 02       	test   BYTE PTR [bx+0x2ea],0x2
    6d47:	75 65                	jne    0x6dae
    6d49:	81 3e d6 05 d6 d6    	cmp    WORD PTR ds:0x5d6,0xd6d6
    6d4f:	75 04                	jne    0x6d55
    6d51:	ff 16 d8 05          	call   WORD PTR ds:0x5d8
    6d55:	8b 4e 0c             	mov    cx,WORD PTR [bp+0xc]
    6d58:	1e                   	push   ds
    6d59:	c5 56 08             	lds    dx,DWORD PTR [bp+0x8]
    6d5c:	b4 3f                	mov    ah,0x3f
    6d5e:	cd 21                	int    0x21
    6d60:	1f                   	pop    ds
    6d61:	73 04                	jae    0x6d67
    6d63:	b4 09                	mov    ah,0x9
    6d65:	eb 47                	jmp    0x6dae
    6d67:	f6 87 ea 02 80       	test   BYTE PTR [bx+0x2ea],0x80
    6d6c:	74 40                	je     0x6dae
    6d6e:	80 a7 ea 02 fb       	and    BYTE PTR [bx+0x2ea],0xfb
    6d73:	56                   	push   si
    6d74:	57                   	push   di
    6d75:	1e                   	push   ds
    6d76:	07                   	pop    es
    6d77:	8e 5e 0a             	mov    ds,WORD PTR [bp+0xa]
    6d7a:	fc                   	cld
    6d7b:	8b f2                	mov    si,dx
    6d7d:	8b fa                	mov    di,dx
    6d7f:	8b c8                	mov    cx,ax
    6d81:	e3 27                	jcxz   0x6daa
    6d83:	b4 0d                	mov    ah,0xd
    6d85:	80 3c 0a             	cmp    BYTE PTR [si],0xa
    6d88:	75 06                	jne    0x6d90
    6d8a:	26 80 8f ea 02 04    	or     BYTE PTR es:[bx+0x2ea],0x4
    6d90:	ac                   	lods   al,BYTE PTR ds:[si]
    6d91:	3a c4                	cmp    al,ah
    6d93:	74 1c                	je     0x6db1
    6d95:	3c 1a                	cmp    al,0x1a
    6d97:	75 08                	jne    0x6da1
    6d99:	26 80 8f ea 02 02    	or     BYTE PTR es:[bx+0x2ea],0x2
    6d9f:	eb 05                	jmp    0x6da6
    6da1:	88 05                	mov    BYTE PTR [di],al
    6da3:	47                   	inc    di
    6da4:	e2 ea                	loop   0x6d90
    6da6:	8b c7                	mov    ax,di
    6da8:	2b c2                	sub    ax,dx
    6daa:	06                   	push   es
    6dab:	1f                   	pop    ds
    6dac:	5f                   	pop    di
    6dad:	5e                   	pop    si
    6dae:	e9 62 f1             	jmp    0x5f13
    6db1:	83 f9 01             	cmp    cx,0x1
    6db4:	74 07                	je     0x6dbd
    6db6:	80 3c 0a             	cmp    BYTE PTR [si],0xa
    6db9:	74 e9                	je     0x6da4
    6dbb:	eb e4                	jmp    0x6da1
    6dbd:	06                   	push   es
    6dbe:	1f                   	pop    ds
    6dbf:	f6 87 ea 02 40       	test   BYTE PTR [bx+0x2ea],0x40
    6dc4:	74 1c                	je     0x6de2
    6dc6:	b8 00 44             	mov    ax,0x4400
    6dc9:	cd 21                	int    0x21
    6dcb:	f7 c2 20 00          	test   dx,0x20
    6dcf:	75 0d                	jne    0x6dde
    6dd1:	1e                   	push   ds
    6dd2:	16                   	push   ss
    6dd3:	1f                   	pop    ds
    6dd4:	8d 56 ff             	lea    dx,[bp-0x1]
    6dd7:	b4 3f                	mov    ah,0x3f
    6dd9:	cd 21                	int    0x21
    6ddb:	1f                   	pop    ds
    6ddc:	72 ce                	jb     0x6dac
    6dde:	b0 0a                	mov    al,0xa
    6de0:	eb 30                	jmp    0x6e12
    6de2:	1e                   	push   ds
    6de3:	16                   	push   ss
    6de4:	1f                   	pop    ds
    6de5:	c6 46 ff 00          	mov    BYTE PTR [bp-0x1],0x0
    6de9:	8d 56 ff             	lea    dx,[bp-0x1]
    6dec:	b4 3f                	mov    ah,0x3f
    6dee:	cd 21                	int    0x21
    6df0:	1f                   	pop    ds
    6df1:	72 b9                	jb     0x6dac
    6df3:	0b c0                	or     ax,ax
    6df5:	74 19                	je     0x6e10
    6df7:	83 7e 0c 01          	cmp    WORD PTR [bp+0xc],0x1
    6dfb:	74 1f                	je     0x6e1c
    6dfd:	b9 ff ff             	mov    cx,0xffff
    6e00:	8b d1                	mov    dx,cx
    6e02:	b8 01 42             	mov    ax,0x4201
    6e05:	cd 21                	int    0x21
    6e07:	b9 01 00             	mov    cx,0x1
    6e0a:	80 7e ff 0a          	cmp    BYTE PTR [bp-0x1],0xa
    6e0e:	74 07                	je     0x6e17
    6e10:	b0 0d                	mov    al,0xd
    6e12:	c5 56 08             	lds    dx,DWORD PTR [bp+0x8]
    6e15:	eb 8a                	jmp    0x6da1
    6e17:	c5 56 08             	lds    dx,DWORD PTR [bp+0x8]
    6e1a:	eb 88                	jmp    0x6da4
    6e1c:	80 7e ff 0a          	cmp    BYTE PTR [bp-0x1],0xa
    6e20:	75 db                	jne    0x6dfd
    6e22:	eb ba                	jmp    0x6dde
    6e24:	55                   	push   bp
    6e25:	8b ec                	mov    bp,sp
    6e27:	83 ec 08             	sub    sp,0x8
    6e2a:	8b 5e 06             	mov    bx,WORD PTR [bp+0x6]
    6e2d:	3b 1e e8 02          	cmp    bx,WORD PTR ds:0x2e8
    6e31:	72 07                	jb     0x6e3a
    6e33:	b8 00 09             	mov    ax,0x900
    6e36:	f9                   	stc
    6e37:	e9 d9 f0             	jmp    0x5f13
    6e3a:	81 3e d6 05 d6 d6    	cmp    WORD PTR ds:0x5d6,0xd6d6
    6e40:	75 04                	jne    0x6e46
    6e42:	ff 16 d8 05          	call   WORD PTR ds:0x5d8
    6e46:	f6 87 ea 02 20       	test   BYTE PTR [bx+0x2ea],0x20
    6e4b:	74 0b                	je     0x6e58
    6e4d:	b8 02 42             	mov    ax,0x4202
    6e50:	33 c9                	xor    cx,cx
    6e52:	8b d1                	mov    dx,cx
    6e54:	cd 21                	int    0x21
    6e56:	72 df                	jb     0x6e37
    6e58:	f6 87 ea 02 80       	test   BYTE PTR [bx+0x2ea],0x80
    6e5d:	74 7c                	je     0x6edb
    6e5f:	8c 5e fa             	mov    WORD PTR [bp-0x6],ds
    6e62:	8e 46 0a             	mov    es,WORD PTR [bp+0xa]
    6e65:	c5 56 08             	lds    dx,DWORD PTR [bp+0x8]
    6e68:	33 c0                	xor    ax,ax
    6e6a:	89 46 fe             	mov    WORD PTR [bp-0x2],ax
    6e6d:	89 46 fc             	mov    WORD PTR [bp-0x4],ax
    6e70:	fc                   	cld
    6e71:	57                   	push   di
    6e72:	56                   	push   si
    6e73:	8b fa                	mov    di,dx
    6e75:	8b f2                	mov    si,dx
    6e77:	89 66 f8             	mov    WORD PTR [bp-0x8],sp
    6e7a:	8b 4e 0c             	mov    cx,WORD PTR [bp+0xc]
    6e7d:	e3 3f                	jcxz   0x6ebe
    6e7f:	b0 0a                	mov    al,0xa
    6e81:	f2 ae                	repnz scas al,BYTE PTR es:[di]
    6e83:	75 51                	jne    0x6ed6
    6e85:	1e                   	push   ds
    6e86:	8e 5e fa             	mov    ds,WORD PTR [bp-0x6]
    6e89:	9a 44 1c 40 05       	call   0x540:0x1c44
    6e8e:	3d a8 00             	cmp    ax,0xa8
    6e91:	76 4a                	jbe    0x6edd
    6e93:	1f                   	pop    ds
    6e94:	83 ec 02             	sub    sp,0x2
    6e97:	8b dc                	mov    bx,sp
    6e99:	ba 00 02             	mov    dx,0x200
    6e9c:	3d 28 02             	cmp    ax,0x228
    6e9f:	73 03                	jae    0x6ea4
    6ea1:	ba 80 00             	mov    dx,0x80
    6ea4:	2b e2                	sub    sp,dx
    6ea6:	8b d4                	mov    dx,sp
    6ea8:	8b fa                	mov    di,dx
    6eaa:	16                   	push   ss
    6eab:	07                   	pop    es
    6eac:	8b 4e 0c             	mov    cx,WORD PTR [bp+0xc]
    6eaf:	ac                   	lods   al,BYTE PTR ds:[si]
    6eb0:	3c 0a                	cmp    al,0xa
    6eb2:	74 0c                	je     0x6ec0
    6eb4:	3b fb                	cmp    di,bx
    6eb6:	74 19                	je     0x6ed1
    6eb8:	aa                   	stos   BYTE PTR es:[di],al
    6eb9:	e2 f4                	loop   0x6eaf
    6ebb:	e8 26 00             	call   0x6ee4
    6ebe:	eb 79                	jmp    0x6f39
    6ec0:	b0 0d                	mov    al,0xd
    6ec2:	3b fb                	cmp    di,bx
    6ec4:	75 03                	jne    0x6ec9
    6ec6:	e8 1b 00             	call   0x6ee4
    6ec9:	aa                   	stos   BYTE PTR es:[di],al
    6eca:	b0 0a                	mov    al,0xa
    6ecc:	ff 46 fc             	inc    WORD PTR [bp-0x4]
    6ecf:	eb e3                	jmp    0x6eb4
    6ed1:	e8 10 00             	call   0x6ee4
    6ed4:	eb e2                	jmp    0x6eb8
    6ed6:	5e                   	pop    si
    6ed7:	5f                   	pop    di
    6ed8:	8e 5e fa             	mov    ds,WORD PTR [bp-0x6]
    6edb:	eb 6d                	jmp    0x6f4a
    6edd:	b8 fc ff             	mov    ax,0xfffc
    6ee0:	0e                   	push   cs
    6ee1:	e8 ce e7             	call   0x56b2
    6ee4:	50                   	push   ax
    6ee5:	53                   	push   bx
    6ee6:	51                   	push   cx
    6ee7:	1e                   	push   ds
    6ee8:	06                   	push   es
    6ee9:	1f                   	pop    ds
    6eea:	8b cf                	mov    cx,di
    6eec:	2b ca                	sub    cx,dx
    6eee:	e3 12                	jcxz   0x6f02
    6ef0:	51                   	push   cx
    6ef1:	8b 5e 06             	mov    bx,WORD PTR [bp+0x6]
    6ef4:	b4 40                	mov    ah,0x40
    6ef6:	cd 21                	int    0x21
    6ef8:	59                   	pop    cx
    6ef9:	72 0e                	jb     0x6f09
    6efb:	01 46 fe             	add    WORD PTR [bp-0x2],ax
    6efe:	3b c8                	cmp    cx,ax
    6f00:	77 07                	ja     0x6f09
    6f02:	1f                   	pop    ds
    6f03:	59                   	pop    cx
    6f04:	5b                   	pop    bx
    6f05:	58                   	pop    ax
    6f06:	8b fa                	mov    di,dx
    6f08:	c3                   	ret
    6f09:	9f                   	lahf
    6f0a:	1f                   	pop    ds
    6f0b:	83 c4 08             	add    sp,0x8
    6f0e:	83 7e fe 00          	cmp    WORD PTR [bp-0x2],0x0
    6f12:	75 25                	jne    0x6f39
    6f14:	9e                   	sahf
    6f15:	73 04                	jae    0x6f1b
    6f17:	b4 09                	mov    ah,0x9
    6f19:	eb 24                	jmp    0x6f3f
    6f1b:	8e 5e fa             	mov    ds,WORD PTR [bp-0x6]
    6f1e:	f6 87 ea 02 40       	test   BYTE PTR [bx+0x2ea],0x40
    6f23:	74 0e                	je     0x6f33
    6f25:	8e 5e 0a             	mov    ds,WORD PTR [bp+0xa]
    6f28:	8b 5e 08             	mov    bx,WORD PTR [bp+0x8]
    6f2b:	80 3f 1a             	cmp    BYTE PTR [bx],0x1a
    6f2e:	75 03                	jne    0x6f33
    6f30:	f8                   	clc
    6f31:	eb 0c                	jmp    0x6f3f
    6f33:	f9                   	stc
    6f34:	b8 00 1c             	mov    ax,0x1c00
    6f37:	eb 06                	jmp    0x6f3f
    6f39:	8b 46 fe             	mov    ax,WORD PTR [bp-0x2]
    6f3c:	2b 46 fc             	sub    ax,WORD PTR [bp-0x4]
    6f3f:	8b 66 f8             	mov    sp,WORD PTR [bp-0x8]
    6f42:	5e                   	pop    si
    6f43:	5f                   	pop    di
    6f44:	8e 5e fa             	mov    ds,WORD PTR [bp-0x6]
    6f47:	e9 c9 ef             	jmp    0x5f13
    6f4a:	8b 4e 0c             	mov    cx,WORD PTR [bp+0xc]
    6f4d:	0b c9                	or     cx,cx
    6f4f:	75 05                	jne    0x6f56
    6f51:	8b c1                	mov    ax,cx
    6f53:	e9 bd ef             	jmp    0x5f13
    6f56:	1e                   	push   ds
    6f57:	c5 56 08             	lds    dx,DWORD PTR [bp+0x8]
    6f5a:	b4 40                	mov    ah,0x40
    6f5c:	cd 21                	int    0x21
    6f5e:	1e                   	push   ds
    6f5f:	07                   	pop    es
    6f60:	1f                   	pop    ds
    6f61:	73 04                	jae    0x6f67
    6f63:	b4 09                	mov    ah,0x9
    6f65:	eb e0                	jmp    0x6f47
    6f67:	0b c0                	or     ax,ax
    6f69:	75 dc                	jne    0x6f47
    6f6b:	f6 87 ea 02 40       	test   BYTE PTR [bx+0x2ea],0x40
    6f70:	74 0b                	je     0x6f7d
    6f72:	8b da                	mov    bx,dx
    6f74:	26 80 3f 1a          	cmp    BYTE PTR es:[bx],0x1a
    6f78:	75 03                	jne    0x6f7d
    6f7a:	f8                   	clc
    6f7b:	eb ca                	jmp    0x6f47
    6f7d:	f9                   	stc
    6f7e:	b8 00 1c             	mov    ax,0x1c00
    6f81:	eb c4                	jmp    0x6f47
    6f83:	00 55 8b             	add    BYTE PTR [di-0x75],dl
    6f86:	ec                   	in     al,dx
    6f87:	57                   	push   di
    6f88:	56                   	push   si
    6f89:	8b 76 06             	mov    si,WORD PTR [bp+0x6]
    6f8c:	0b f6                	or     si,si
    6f8e:	7c 06                	jl     0x6f96
    6f90:	39 36 e8 02          	cmp    WORD PTR ds:0x2e8,si
    6f94:	7f 0c                	jg     0x6fa2
    6f96:	c7 06 da 02 09 00    	mov    WORD PTR ds:0x2da,0x9
    6f9c:	b8 ff ff             	mov    ax,0xffff
    6f9f:	eb 38                	jmp    0x6fd9
    6fa1:	90                   	nop
    6fa2:	80 3e e2 02 03       	cmp    BYTE PTR ds:0x2e2,0x3
    6fa7:	77 0b                	ja     0x6fb4
    6fa9:	80 3e e3 02 1e       	cmp    BYTE PTR ds:0x2e3,0x1e
    6fae:	73 04                	jae    0x6fb4
    6fb0:	33 c0                	xor    ax,ax
    6fb2:	eb 25                	jmp    0x6fd9
    6fb4:	f6 84 ea 02 01       	test   BYTE PTR [si+0x2ea],0x1
    6fb9:	74 13                	je     0x6fce
    6fbb:	56                   	push   si
    6fbc:	9a 2a 1e 40 05       	call   0x540:0x1e2a
    6fc1:	83 c4 02             	add    sp,0x2
    6fc4:	8b f8                	mov    di,ax
    6fc6:	0b ff                	or     di,di
    6fc8:	74 0d                	je     0x6fd7
    6fca:	89 3e e6 02          	mov    WORD PTR ds:0x2e6,di
    6fce:	c7 06 da 02 09 00    	mov    WORD PTR ds:0x2da,0x9
    6fd4:	bf ff ff             	mov    di,0xffff
    6fd7:	8b c7                	mov    ax,di
    6fd9:	5e                   	pop    si
    6fda:	5f                   	pop    di
    6fdb:	8b e5                	mov    sp,bp
    6fdd:	5d                   	pop    bp
    6fde:	cb                   	retf
    6fdf:	90                   	nop
    6fe0:	8b 4e 0e             	mov    cx,WORD PTR [bp+0xe]
    6fe3:	8b 46 06             	mov    ax,WORD PTR [bp+0x6]
    6fe6:	8b 56 08             	mov    dx,WORD PTR [bp+0x8]
    6fe9:	1e                   	push   ds
    6fea:	c5 7e 0a             	lds    di,DWORD PTR [bp+0xa]
    6fed:	57                   	push   di
    6fee:	1e                   	push   ds
    6fef:	07                   	pop    es
    6ff0:	fc                   	cld
    6ff1:	93                   	xchg   bx,ax
    6ff2:	0a c0                	or     al,al
    6ff4:	74 13                	je     0x7009
    6ff6:	83 f9 0a             	cmp    cx,0xa
    6ff9:	75 0e                	jne    0x7009
    6ffb:	0b d2                	or     dx,dx
    6ffd:	79 0a                	jns    0x7009
    6fff:	b0 2d                	mov    al,0x2d
    7001:	aa                   	stos   BYTE PTR es:[di],al
    7002:	f7 db                	neg    bx
    7004:	83 d2 00             	adc    dx,0x0
    7007:	f7 da                	neg    dx
    7009:	8b f7                	mov    si,di
    700b:	92                   	xchg   dx,ax
    700c:	33 d2                	xor    dx,dx
    700e:	0b c0                	or     ax,ax
    7010:	74 02                	je     0x7014
    7012:	f7 f1                	div    cx
    7014:	93                   	xchg   bx,ax
    7015:	f7 f1                	div    cx
    7017:	92                   	xchg   dx,ax
    7018:	87 d3                	xchg   bx,dx
    701a:	04 30                	add    al,0x30
    701c:	3c 39                	cmp    al,0x39
    701e:	76 02                	jbe    0x7022
    7020:	04 27                	add    al,0x27
    7022:	aa                   	stos   BYTE PTR es:[di],al
    7023:	8b c2                	mov    ax,dx
    7025:	0b c3                	or     ax,bx
    7027:	75 e2                	jne    0x700b
    7029:	88 05                	mov    BYTE PTR [di],al
    702b:	4f                   	dec    di
    702c:	ac                   	lods   al,BYTE PTR ds:[si]
    702d:	86 05                	xchg   BYTE PTR [di],al
    702f:	88 44 ff             	mov    BYTE PTR [si-0x1],al
    7032:	8d 44 01             	lea    ax,[si+0x1]
    7035:	3b c7                	cmp    ax,di
    7037:	72 f2                	jb     0x702b
    7039:	8c da                	mov    dx,ds
    703b:	58                   	pop    ax
    703c:	1f                   	pop    ds
    703d:	5f                   	pop    di
    703e:	5e                   	pop    si
    703f:	8b e5                	mov    sp,bp
    7041:	5d                   	pop    bp
    7042:	cb                   	retf
    7043:	00 59 5a             	add    BYTE PTR [bx+di+0x5a],bl
    7046:	a1 1a 03             	mov    ax,ds:0x31a
    7049:	3b c4                	cmp    ax,sp
    704b:	73 07                	jae    0x7054
    704d:	2b c4                	sub    ax,sp
    704f:	f7 d8                	neg    ax
    7051:	52                   	push   dx
    7052:	51                   	push   cx
    7053:	cb                   	retf
    7054:	33 c0                	xor    ax,ax
    7056:	eb f9                	jmp    0x7051
    7058:	55                   	push   bp
    7059:	8b ec                	mov    bp,sp
    705b:	56                   	push   si
    705c:	c4 76 06             	les    si,DWORD PTR [bp+0x6]
    705f:	8c c1                	mov    cx,es
    7061:	e3 05                	jcxz   0x7068
    7063:	26 80 4c fe 01       	or     BYTE PTR es:[si-0x2],0x1
    7068:	5e                   	pop    si
    7069:	5d                   	pop    bp
    706a:	cb                   	retf
    706b:	55                   	push   bp
    706c:	8b ec                	mov    bp,sp
    706e:	56                   	push   si
    706f:	57                   	push   di
    7070:	8b 4e 06             	mov    cx,WORD PTR [bp+0x6]
    7073:	83 f9 e8             	cmp    cx,0xffe8
    7076:	77 69                	ja     0x70e1
    7078:	1e                   	push   ds
    7079:	a1 c2 05             	mov    ax,ds:0x5c2
    707c:	0b c0                	or     ax,ax
    707e:	74 48                	je     0x70c8
    7080:	bf 38 1e             	mov    di,0x1e38
    7083:	8b 36 ca 05          	mov    si,WORD PTR ds:0x5ca
    7087:	c5 1e c4 05          	lds    bx,DWORD PTR ds:0x5c4
    708b:	1e                   	push   ds
    708c:	56                   	push   si
    708d:	57                   	push   di
    708e:	ff d7                	call   di
    7090:	5f                   	pop    di
    7091:	5e                   	pop    si
    7092:	73 2b                	jae    0x70bf
    7094:	8c da                	mov    dx,ds
    7096:	c5 5f 0c             	lds    bx,DWORD PTR [bx+0xc]
    7099:	3b d6                	cmp    dx,si
    709b:	75 ef                	jne    0x708c
    709d:	58                   	pop    ax
    709e:	1f                   	pop    ds
    709f:	1e                   	push   ds
    70a0:	c4 36 c4 05          	les    si,DWORD PTR ds:0x5c4
    70a4:	26 8b 74 12          	mov    si,WORD PTR es:[si+0x12]
    70a8:	c5 1e c0 05          	lds    bx,DWORD PTR ds:0x5c0
    70ac:	8c da                	mov    dx,ds
    70ae:	3b d0                	cmp    dx,ax
    70b0:	75 d9                	jne    0x708b
    70b2:	1f                   	pop    ds
    70b3:	1e                   	push   ds
    70b4:	81 ff 04 1d          	cmp    di,0x1d04
    70b8:	74 0e                	je     0x70c8
    70ba:	bf 04 1d             	mov    di,0x1d04
    70bd:	eb c4                	jmp    0x7083
    70bf:	5e                   	pop    si
    70c0:	81 ff 38 1e          	cmp    di,0x1e38
    70c4:	74 0f                	je     0x70d5
    70c6:	eb 0a                	jmp    0x70d2
    70c8:	07                   	pop    es
    70c9:	06                   	push   es
    70ca:	bf c0 05             	mov    di,0x5c0
    70cd:	e8 e4 01             	call   0x72b4
    70d0:	72 0e                	jb     0x70e0
    70d2:	e8 63 01             	call   0x7238
    70d5:	1f                   	pop    ds
    70d6:	89 16 c6 05          	mov    WORD PTR ds:0x5c6,dx
    70da:	89 1e c4 05          	mov    WORD PTR ds:0x5c4,bx
    70de:	eb 20                	jmp    0x7100
    70e0:	1f                   	pop    ds
    70e1:	33 c0                	xor    ax,ax
    70e3:	99                   	cwd
    70e4:	8b 0e bc 05          	mov    cx,WORD PTR ds:0x5bc
    70e8:	0b 0e ba 05          	or     cx,WORD PTR ds:0x5ba
    70ec:	74 12                	je     0x7100
    70ee:	ff 76 06             	push   WORD PTR [bp+0x6]
    70f1:	ff 1e ba 05          	call   DWORD PTR ds:0x5ba
    70f5:	83 c4 02             	add    sp,0x2
    70f8:	99                   	cwd
    70f9:	0b c0                	or     ax,ax
    70fb:	74 03                	je     0x7100
    70fd:	e9 70 ff             	jmp    0x7070
    7100:	5f                   	pop    di
    7101:	5e                   	pop    si
    7102:	5d                   	pop    bp
    7103:	cb                   	retf
    7104:	51                   	push   cx
    7105:	57                   	push   di
    7106:	f6 47 02 01          	test   BYTE PTR [bx+0x2],0x1
    710a:	74 66                	je     0x7172
    710c:	e8 d5 00             	call   0x71e4
    710f:	8b fe                	mov    di,si
    7111:	8b 04                	mov    ax,WORD PTR [si]
    7113:	a8 01                	test   al,0x1
    7115:	74 03                	je     0x711a
    7117:	2b c8                	sub    cx,ax
    7119:	49                   	dec    cx
    711a:	41                   	inc    cx
    711b:	41                   	inc    cx
    711c:	8b 77 04             	mov    si,WORD PTR [bx+0x4]
    711f:	0b f6                	or     si,si
    7121:	74 4f                	je     0x7172
    7123:	03 ce                	add    cx,si
    7125:	73 09                	jae    0x7130
    7127:	33 c0                	xor    ax,ax
    7129:	ba f0 ff             	mov    dx,0xfff0
    712c:	e3 33                	jcxz   0x7161
    712e:	eb 42                	jmp    0x7172
    7130:	b8 84 08             	mov    ax,0x884
    7133:	8e c0                	mov    es,ax
    7135:	26 a1 be 05          	mov    ax,es:0x5be
    7139:	3d 00 20             	cmp    ax,0x2000
    713c:	74 16                	je     0x7154
    713e:	ba 00 80             	mov    dx,0x8000
    7141:	3b d0                	cmp    dx,ax
    7143:	72 06                	jb     0x714b
    7145:	d1 ea                	shr    dx,1
    7147:	75 f8                	jne    0x7141
    7149:	eb 22                	jmp    0x716d
    714b:	83 fa 08             	cmp    dx,0x8
    714e:	72 1d                	jb     0x716d
    7150:	d1 e2                	shl    dx,1
    7152:	8b c2                	mov    ax,dx
    7154:	48                   	dec    ax
    7155:	8b d0                	mov    dx,ax
    7157:	03 c1                	add    ax,cx
    7159:	73 02                	jae    0x715d
    715b:	33 c0                	xor    ax,ax
    715d:	f7 d2                	not    dx
    715f:	23 c2                	and    ax,dx
    7161:	52                   	push   dx
    7162:	e8 2e 00             	call   0x7193
    7165:	5a                   	pop    dx
    7166:	73 0d                	jae    0x7175
    7168:	83 fa f0             	cmp    dx,0xfff0
    716b:	74 05                	je     0x7172
    716d:	b8 10 00             	mov    ax,0x10
    7170:	eb e2                	jmp    0x7154
    7172:	f9                   	stc
    7173:	eb 1b                	jmp    0x7190
    7175:	8b d0                	mov    dx,ax
    7177:	2b 57 04             	sub    dx,WORD PTR [bx+0x4]
    717a:	89 47 04             	mov    WORD PTR [bx+0x4],ax
    717d:	89 7f 08             	mov    WORD PTR [bx+0x8],di
    7180:	8b 77 0a             	mov    si,WORD PTR [bx+0xa]
    7183:	4a                   	dec    dx
    7184:	89 14                	mov    WORD PTR [si],dx
    7186:	42                   	inc    dx
    7187:	03 f2                	add    si,dx
    7189:	c7 04 fe ff          	mov    WORD PTR [si],0xfffe
    718d:	89 77 0a             	mov    WORD PTR [bx+0xa],si
    7190:	5f                   	pop    di
    7191:	59                   	pop    cx
    7192:	c3                   	ret
    7193:	8b d0                	mov    dx,ax
    7195:	f6 47 02 04          	test   BYTE PTR [bx+0x2],0x4
    7199:	74 0f                	je     0x71aa
    719b:	4a                   	dec    dx
    719c:	8b 77 04             	mov    si,WORD PTR [bx+0x4]
    719f:	4e                   	dec    si
    71a0:	3b d6                	cmp    dx,si
    71a2:	76 05                	jbe    0x71a9
    71a4:	39 57 fe             	cmp    WORD PTR [bx-0x2],dx
    71a7:	73 36                	jae    0x71df
    71a9:	42                   	inc    dx
    71aa:	53                   	push   bx
    71ab:	51                   	push   cx
    71ac:	8c de                	mov    si,ds
    71ae:	8e c6                	mov    es,si
    71b0:	b1 04                	mov    cl,0x4
    71b2:	d3 e8                	shr    ax,cl
    71b4:	75 03                	jne    0x71b9
    71b6:	b8 00 10             	mov    ax,0x1000
    71b9:	f6 47 02 04          	test   BYTE PTR [bx+0x2],0x4
    71bd:	74 0a                	je     0x71c9
    71bf:	03 c6                	add    ax,si
    71c1:	8b 1e e0 02          	mov    bx,WORD PTR ds:0x2e0
    71c5:	2b c3                	sub    ax,bx
    71c7:	8e c3                	mov    es,bx
    71c9:	8b d8                	mov    bx,ax
    71cb:	b4 4a                	mov    ah,0x4a
    71cd:	cd 21                	int    0x21
    71cf:	59                   	pop    cx
    71d0:	5b                   	pop    bx
    71d1:	72 10                	jb     0x71e3
    71d3:	8b c2                	mov    ax,dx
    71d5:	f6 47 02 04          	test   BYTE PTR [bx+0x2],0x4
    71d9:	74 04                	je     0x71df
    71db:	4a                   	dec    dx
    71dc:	89 57 fe             	mov    WORD PTR [bx-0x2],dx
    71df:	f8                   	clc
    71e0:	eb 01                	jmp    0x71e3
    71e2:	f9                   	stc
    71e3:	c3                   	ret
    71e4:	57                   	push   di
    71e5:	8b 77 08             	mov    si,WORD PTR [bx+0x8]
    71e8:	3b 77 0a             	cmp    si,WORD PTR [bx+0xa]
    71eb:	75 03                	jne    0x71f0
    71ed:	8b 77 06             	mov    si,WORD PTR [bx+0x6]
    71f0:	ad                   	lods   ax,WORD PTR ds:[si]
    71f1:	83 f8 fe             	cmp    ax,0xfffe
    71f4:	74 08                	je     0x71fe
    71f6:	8b fe                	mov    di,si
    71f8:	24 fe                	and    al,0xfe
    71fa:	03 f0                	add    si,ax
    71fc:	eb f2                	jmp    0x71f0
    71fe:	4f                   	dec    di
    71ff:	4f                   	dec    di
    7200:	8b f7                	mov    si,di
    7202:	5f                   	pop    di
    7203:	c3                   	ret
    7204:	57                   	push   di
    7205:	56                   	push   si
    7206:	be 7a 03             	mov    si,0x37a
    7209:	33 ff                	xor    di,di
    720b:	eb 12                	jmp    0x721f
    720d:	90                   	nop
    720e:	1e                   	push   ds
    720f:	56                   	push   si
    7210:	9a d6 02 40 05       	call   0x540:0x2d6
    7215:	83 c4 04             	add    sp,0x4
    7218:	40                   	inc    ax
    7219:	74 01                	je     0x721c
    721b:	47                   	inc    di
    721c:	83 c6 0c             	add    si,0xc
    721f:	39 36 1e 05          	cmp    WORD PTR ds:0x51e,si
    7223:	73 e9                	jae    0x720e
    7225:	8b c7                	mov    ax,di
    7227:	5e                   	pop    si
    7228:	5f                   	pop    di
    7229:	cb                   	retf
    722a:	55                   	push   bp
    722b:	8b ec                	mov    bp,sp
    722d:	8b 5e 06             	mov    bx,WORD PTR [bp+0x6]
    7230:	b4 68                	mov    ah,0x68
    7232:	cd 21                	int    0x21
    7234:	e9 cf ec             	jmp    0x5f06
    7237:	00 41 80             	add    BYTE PTR [bx+di-0x80],al
    723a:	e1 fe                	loope  0x723a
    723c:	53                   	push   bx
    723d:	fc                   	cld
    723e:	8b 77 08             	mov    si,WORD PTR [bx+0x8]
    7241:	8b 5f 0a             	mov    bx,WORD PTR [bx+0xa]
    7244:	33 ff                	xor    di,di
    7246:	eb 23                	jmp    0x726b
    7248:	8b c3                	mov    ax,bx
    724a:	5b                   	pop    bx
    724b:	a8 01                	test   al,0x1
    724d:	75 42                	jne    0x7291
    724f:	53                   	push   bx
    7250:	8b 77 06             	mov    si,WORD PTR [bx+0x6]
    7253:	8b 5f 08             	mov    bx,WORD PTR [bx+0x8]
    7256:	3b de                	cmp    bx,si
    7258:	74 36                	je     0x7290
    725a:	4b                   	dec    bx
    725b:	33 ff                	xor    di,di
    725d:	eb 0c                	jmp    0x726b
    725f:	90                   	nop
    7260:	8d 54 fe             	lea    dx,[si-0x2]
    7263:	3b d3                	cmp    dx,bx
    7265:	73 e1                	jae    0x7248
    7267:	03 f0                	add    si,ax
    7269:	72 23                	jb     0x728e
    726b:	ad                   	lods   ax,WORD PTR ds:[si]
    726c:	a8 01                	test   al,0x1
    726e:	74 f0                	je     0x7260
    7270:	8b fe                	mov    di,si
    7272:	48                   	dec    ax
    7273:	3b c1                	cmp    ax,cx
    7275:	73 23                	jae    0x729a
    7277:	03 f0                	add    si,ax
    7279:	72 13                	jb     0x728e
    727b:	8b d0                	mov    dx,ax
    727d:	ad                   	lods   ax,WORD PTR ds:[si]
    727e:	a8 01                	test   al,0x1
    7280:	74 de                	je     0x7260
    7282:	03 c2                	add    ax,dx
    7284:	83 c0 02             	add    ax,0x2
    7287:	8b f7                	mov    si,di
    7289:	89 44 fe             	mov    WORD PTR [si-0x2],ax
    728c:	eb e4                	jmp    0x7272
    728e:	8b c0                	mov    ax,ax
    7290:	5b                   	pop    bx
    7291:	8b 47 06             	mov    ax,WORD PTR [bx+0x6]
    7294:	89 47 08             	mov    WORD PTR [bx+0x8],ax
    7297:	f9                   	stc
    7298:	eb 19                	jmp    0x72b3
    729a:	5b                   	pop    bx
    729b:	89 4c fe             	mov    WORD PTR [si-0x2],cx
    729e:	74 09                	je     0x72a9
    72a0:	03 f9                	add    di,cx
    72a2:	2b c1                	sub    ax,cx
    72a4:	48                   	dec    ax
    72a5:	89 05                	mov    WORD PTR [di],ax
    72a7:	2b f9                	sub    di,cx
    72a9:	03 f9                	add    di,cx
    72ab:	89 7f 08             	mov    WORD PTR [bx+0x8],di
    72ae:	8b c6                	mov    ax,si
    72b0:	8c da                	mov    dx,ds
    72b2:	f8                   	clc
    72b3:	c3                   	ret
    72b4:	8b d1                	mov    dx,cx
    72b6:	83 c2 27             	add    dx,0x27
    72b9:	80 e2 f0             	and    dl,0xf0
    72bc:	8b da                	mov    bx,dx
    72be:	f7 db                	neg    bx
    72c0:	f7 db                	neg    bx
    72c2:	f5                   	cmc
    72c3:	d1 db                	rcr    bx,1
    72c5:	d1 eb                	shr    bx,1
    72c7:	d1 eb                	shr    bx,1
    72c9:	d1 eb                	shr    bx,1
    72cb:	b4 48                	mov    ah,0x48
    72cd:	cd 21                	int    0x21
    72cf:	72 26                	jb     0x72f7
    72d1:	3b 06 ba 02          	cmp    ax,WORD PTR ds:0x2ba
    72d5:	76 f4                	jbe    0x72cb
    72d7:	3b 06 b8 02          	cmp    ax,WORD PTR ds:0x2b8
    72db:	76 03                	jbe    0x72e0
    72dd:	a3 b8 02             	mov    ds:0x2b8,ax
    72e0:	8e d8                	mov    ds,ax
    72e2:	33 db                	xor    bx,bx
    72e4:	26 8b 45 0c          	mov    ax,WORD PTR es:[di+0xc]
    72e8:	89 47 02             	mov    WORD PTR [bx+0x2],ax
    72eb:	8b c2                	mov    ax,dx
    72ed:	e8 08 00             	call   0x72f8
    72f0:	e8 39 00             	call   0x732c
    72f3:	f8                   	clc
    72f4:	eb 01                	jmp    0x72f7
    72f6:	f9                   	stc
    72f7:	c3                   	ret
    72f8:	06                   	push   es
    72f9:	57                   	push   di
    72fa:	8b f8                	mov    di,ax
    72fc:	03 fb                	add    di,bx
    72fe:	89 7f 04             	mov    WORD PTR [bx+0x4],di
    7301:	4f                   	dec    di
    7302:	4f                   	dec    di
    7303:	83 e8 16             	sub    ax,0x16
    7306:	8d 77 14             	lea    si,[bx+0x14]
    7309:	c7 05 fe ff          	mov    WORD PTR [di],0xfffe
    730d:	89 7f 0a             	mov    WORD PTR [bx+0xa],di
    7310:	48                   	dec    ax
    7311:	89 04                	mov    WORD PTR [si],ax
    7313:	8c 1f                	mov    WORD PTR [bx],ds
    7315:	8b c6                	mov    ax,si
    7317:	8c da                	mov    dx,ds
    7319:	8e c2                	mov    es,dx
    731b:	8d 7f 06             	lea    di,[bx+0x6]
    731e:	fc                   	cld
    731f:	ab                   	stos   WORD PTR es:[di],ax
    7320:	ab                   	stos   WORD PTR es:[di],ax
    7321:	47                   	inc    di
    7322:	47                   	inc    di
    7323:	33 c0                	xor    ax,ax
    7325:	ab                   	stos   WORD PTR es:[di],ax
    7326:	ab                   	stos   WORD PTR es:[di],ax
    7327:	ab                   	stos   WORD PTR es:[di],ax
    7328:	ab                   	stos   WORD PTR es:[di],ax
    7329:	5f                   	pop    di
    732a:	07                   	pop    es
    732b:	c3                   	ret
    732c:	26 8b 45 02          	mov    ax,WORD PTR es:[di+0x2]
    7330:	0b c0                	or     ax,ax
    7332:	75 09                	jne    0x733d
    7334:	26 8c 5d 02          	mov    WORD PTR es:[di+0x2],ds
    7338:	26 89 1d             	mov    WORD PTR es:[di],bx
    733b:	eb 14                	jmp    0x7351
    733d:	06                   	push   es
    733e:	26 c4 75 08          	les    si,DWORD PTR es:[di+0x8]
    7342:	26 8c 5c 0e          	mov    WORD PTR es:[si+0xe],ds
    7346:	26 89 5c 0c          	mov    WORD PTR es:[si+0xc],bx
    734a:	8c 47 12             	mov    WORD PTR [bx+0x12],es
    734d:	89 77 10             	mov    WORD PTR [bx+0x10],si
    7350:	07                   	pop    es
    7351:	26 8c 5d 0a          	mov    WORD PTR es:[di+0xa],ds
    7355:	26 89 5d 08          	mov    WORD PTR es:[di+0x8],bx
    7359:	26 8c 5d 06          	mov    WORD PTR es:[di+0x6],ds
    735d:	26 89 5d 04          	mov    WORD PTR es:[di+0x4],bx
    7361:	c3                   	ret
    7362:	00 00                	add    BYTE PTR [bx+si],al
    7364:	00 00                	add    BYTE PTR [bx+si],al
    7366:	00 00                	add    BYTE PTR [bx+si],al
    7368:	00 00                	add    BYTE PTR [bx+si],al
    736a:	00 00                	add    BYTE PTR [bx+si],al
    736c:	00 00                	add    BYTE PTR [bx+si],al
    736e:	00 00                	add    BYTE PTR [bx+si],al
    7370:	38 07                	cmp    BYTE PTR [bx],al
    7372:	00 00                	add    BYTE PTR [bx+si],al
    7374:	00 00                	add    BYTE PTR [bx+si],al
    7376:	00 00                	add    BYTE PTR [bx+si],al
    7378:	00 00                	add    BYTE PTR [bx+si],al
    737a:	00 00                	add    BYTE PTR [bx+si],al
    737c:	00 00                	add    BYTE PTR [bx+si],al
    737e:	00 00                	add    BYTE PTR [bx+si],al
    7380:	00 00                	add    BYTE PTR [bx+si],al
    7382:	00 00                	add    BYTE PTR [bx+si],al
    7384:	00 00                	add    BYTE PTR [bx+si],al
    7386:	00 00                	add    BYTE PTR [bx+si],al
    7388:	00 00                	add    BYTE PTR [bx+si],al
    738a:	00 00                	add    BYTE PTR [bx+si],al
    738c:	00 00                	add    BYTE PTR [bx+si],al
    738e:	00 00                	add    BYTE PTR [bx+si],al
    7390:	00 00                	add    BYTE PTR [bx+si],al
    7392:	00 00                	add    BYTE PTR [bx+si],al
    7394:	00 00                	add    BYTE PTR [bx+si],al
    7396:	00 00                	add    BYTE PTR [bx+si],al
    7398:	00 00                	add    BYTE PTR [bx+si],al
    739a:	00 00                	add    BYTE PTR [bx+si],al
    739c:	00 00                	add    BYTE PTR [bx+si],al
    739e:	00 00                	add    BYTE PTR [bx+si],al
    73a0:	00 00                	add    BYTE PTR [bx+si],al
    73a2:	00 00                	add    BYTE PTR [bx+si],al
    73a4:	00 00                	add    BYTE PTR [bx+si],al
    73a6:	00 00                	add    BYTE PTR [bx+si],al
    73a8:	00 00                	add    BYTE PTR [bx+si],al
    73aa:	00 00                	add    BYTE PTR [bx+si],al
    73ac:	00 00                	add    BYTE PTR [bx+si],al
    73ae:	00 00                	add    BYTE PTR [bx+si],al
    73b0:	00 00                	add    BYTE PTR [bx+si],al
    73b2:	00 00                	add    BYTE PTR [bx+si],al
    73b4:	00 00                	add    BYTE PTR [bx+si],al
    73b6:	00 00                	add    BYTE PTR [bx+si],al
    73b8:	00 00                	add    BYTE PTR [bx+si],al
    73ba:	00 00                	add    BYTE PTR [bx+si],al
    73bc:	00 00                	add    BYTE PTR [bx+si],al
    73be:	00 00                	add    BYTE PTR [bx+si],al
    73c0:	00 00                	add    BYTE PTR [bx+si],al
    73c2:	00 00                	add    BYTE PTR [bx+si],al
    73c4:	00 00                	add    BYTE PTR [bx+si],al
    73c6:	00 00                	add    BYTE PTR [bx+si],al
    73c8:	00 00                	add    BYTE PTR [bx+si],al
    73ca:	00 00                	add    BYTE PTR [bx+si],al
    73cc:	00 00                	add    BYTE PTR [bx+si],al
    73ce:	00 00                	add    BYTE PTR [bx+si],al
    73d0:	00 00                	add    BYTE PTR [bx+si],al
    73d2:	00 00                	add    BYTE PTR [bx+si],al
    73d4:	00 00                	add    BYTE PTR [bx+si],al
    73d6:	00 00                	add    BYTE PTR [bx+si],al
    73d8:	00 00                	add    BYTE PTR [bx+si],al
    73da:	00 00                	add    BYTE PTR [bx+si],al
    73dc:	00 00                	add    BYTE PTR [bx+si],al
    73de:	00 00                	add    BYTE PTR [bx+si],al
    73e0:	00 00                	add    BYTE PTR [bx+si],al
    73e2:	00 00                	add    BYTE PTR [bx+si],al
    73e4:	00 00                	add    BYTE PTR [bx+si],al
    73e6:	00 00                	add    BYTE PTR [bx+si],al
    73e8:	00 00                	add    BYTE PTR [bx+si],al
    73ea:	00 00                	add    BYTE PTR [bx+si],al
    73ec:	00 00                	add    BYTE PTR [bx+si],al
    73ee:	00 00                	add    BYTE PTR [bx+si],al
    73f0:	00 00                	add    BYTE PTR [bx+si],al
    73f2:	00 00                	add    BYTE PTR [bx+si],al
    73f4:	00 00                	add    BYTE PTR [bx+si],al
    73f6:	00 00                	add    BYTE PTR [bx+si],al
    73f8:	00 00                	add    BYTE PTR [bx+si],al
    73fa:	00 00                	add    BYTE PTR [bx+si],al
    73fc:	00 00                	add    BYTE PTR [bx+si],al
    73fe:	00 00                	add    BYTE PTR [bx+si],al
    7400:	00 00                	add    BYTE PTR [bx+si],al
    7402:	00 00                	add    BYTE PTR [bx+si],al
    7404:	00 00                	add    BYTE PTR [bx+si],al
    7406:	00 00                	add    BYTE PTR [bx+si],al
    7408:	00 00                	add    BYTE PTR [bx+si],al
    740a:	00 00                	add    BYTE PTR [bx+si],al
    740c:	00 00                	add    BYTE PTR [bx+si],al
    740e:	00 00                	add    BYTE PTR [bx+si],al
    7410:	00 00                	add    BYTE PTR [bx+si],al
    7412:	00 00                	add    BYTE PTR [bx+si],al
    7414:	00 00                	add    BYTE PTR [bx+si],al
    7416:	00 00                	add    BYTE PTR [bx+si],al
    7418:	00 00                	add    BYTE PTR [bx+si],al
    741a:	00 00                	add    BYTE PTR [bx+si],al
    741c:	00 00                	add    BYTE PTR [bx+si],al
    741e:	00 00                	add    BYTE PTR [bx+si],al
    7420:	00 00                	add    BYTE PTR [bx+si],al
    7422:	00 00                	add    BYTE PTR [bx+si],al
    7424:	00 00                	add    BYTE PTR [bx+si],al
    7426:	00 00                	add    BYTE PTR [bx+si],al
    7428:	00 00                	add    BYTE PTR [bx+si],al
    742a:	00 00                	add    BYTE PTR [bx+si],al
    742c:	00 00                	add    BYTE PTR [bx+si],al
    742e:	00 00                	add    BYTE PTR [bx+si],al
    7430:	00 00                	add    BYTE PTR [bx+si],al
    7432:	00 00                	add    BYTE PTR [bx+si],al
    7434:	00 00                	add    BYTE PTR [bx+si],al
    7436:	00 00                	add    BYTE PTR [bx+si],al
    7438:	00 00                	add    BYTE PTR [bx+si],al
    743a:	00 00                	add    BYTE PTR [bx+si],al
    743c:	00 00                	add    BYTE PTR [bx+si],al
    743e:	00 00                	add    BYTE PTR [bx+si],al
    7440:	00 00                	add    BYTE PTR [bx+si],al
    7442:	00 00                	add    BYTE PTR [bx+si],al
    7444:	00 00                	add    BYTE PTR [bx+si],al
    7446:	00 00                	add    BYTE PTR [bx+si],al
    7448:	00 00                	add    BYTE PTR [bx+si],al
    744a:	00 00                	add    BYTE PTR [bx+si],al
    744c:	00 00                	add    BYTE PTR [bx+si],al
    744e:	00 00                	add    BYTE PTR [bx+si],al
    7450:	00 00                	add    BYTE PTR [bx+si],al
    7452:	00 00                	add    BYTE PTR [bx+si],al
    7454:	00 00                	add    BYTE PTR [bx+si],al
    7456:	00 00                	add    BYTE PTR [bx+si],al
    7458:	00 00                	add    BYTE PTR [bx+si],al
    745a:	00 00                	add    BYTE PTR [bx+si],al
    745c:	00 00                	add    BYTE PTR [bx+si],al
    745e:	00 00                	add    BYTE PTR [bx+si],al
    7460:	00 00                	add    BYTE PTR [bx+si],al
    7462:	00 00                	add    BYTE PTR [bx+si],al
    7464:	00 00                	add    BYTE PTR [bx+si],al
    7466:	00 00                	add    BYTE PTR [bx+si],al
    7468:	00 00                	add    BYTE PTR [bx+si],al
    746a:	00 00                	add    BYTE PTR [bx+si],al
    746c:	00 00                	add    BYTE PTR [bx+si],al
    746e:	00 00                	add    BYTE PTR [bx+si],al
    7470:	00 00                	add    BYTE PTR [bx+si],al
    7472:	00 00                	add    BYTE PTR [bx+si],al
    7474:	00 00                	add    BYTE PTR [bx+si],al
    7476:	00 00                	add    BYTE PTR [bx+si],al
    7478:	00 00                	add    BYTE PTR [bx+si],al
    747a:	00 00                	add    BYTE PTR [bx+si],al
    747c:	00 00                	add    BYTE PTR [bx+si],al
    747e:	00 00                	add    BYTE PTR [bx+si],al
    7480:	00 00                	add    BYTE PTR [bx+si],al
    7482:	00 00                	add    BYTE PTR [bx+si],al
    7484:	00 00                	add    BYTE PTR [bx+si],al
    7486:	00 00                	add    BYTE PTR [bx+si],al
    7488:	00 00                	add    BYTE PTR [bx+si],al
    748a:	00 00                	add    BYTE PTR [bx+si],al
    748c:	00 00                	add    BYTE PTR [bx+si],al
    748e:	00 00                	add    BYTE PTR [bx+si],al
    7490:	00 00                	add    BYTE PTR [bx+si],al
    7492:	00 00                	add    BYTE PTR [bx+si],al
    7494:	00 00                	add    BYTE PTR [bx+si],al
    7496:	00 00                	add    BYTE PTR [bx+si],al
    7498:	00 00                	add    BYTE PTR [bx+si],al
    749a:	00 00                	add    BYTE PTR [bx+si],al
    749c:	00 00                	add    BYTE PTR [bx+si],al
    749e:	00 00                	add    BYTE PTR [bx+si],al
    74a0:	00 00                	add    BYTE PTR [bx+si],al
    74a2:	00 00                	add    BYTE PTR [bx+si],al
    74a4:	00 00                	add    BYTE PTR [bx+si],al
    74a6:	00 00                	add    BYTE PTR [bx+si],al
    74a8:	00 00                	add    BYTE PTR [bx+si],al
    74aa:	00 00                	add    BYTE PTR [bx+si],al
    74ac:	00 00                	add    BYTE PTR [bx+si],al
    74ae:	00 00                	add    BYTE PTR [bx+si],al
    74b0:	00 00                	add    BYTE PTR [bx+si],al
    74b2:	00 00                	add    BYTE PTR [bx+si],al
    74b4:	00 00                	add    BYTE PTR [bx+si],al
    74b6:	00 00                	add    BYTE PTR [bx+si],al
    74b8:	00 00                	add    BYTE PTR [bx+si],al
    74ba:	00 00                	add    BYTE PTR [bx+si],al
    74bc:	00 00                	add    BYTE PTR [bx+si],al
    74be:	00 00                	add    BYTE PTR [bx+si],al
    74c0:	00 00                	add    BYTE PTR [bx+si],al
    74c2:	00 00                	add    BYTE PTR [bx+si],al
    74c4:	00 00                	add    BYTE PTR [bx+si],al
    74c6:	00 00                	add    BYTE PTR [bx+si],al
    74c8:	00 00                	add    BYTE PTR [bx+si],al
    74ca:	00 00                	add    BYTE PTR [bx+si],al
    74cc:	00 00                	add    BYTE PTR [bx+si],al
    74ce:	00 00                	add    BYTE PTR [bx+si],al
    74d0:	00 00                	add    BYTE PTR [bx+si],al
    74d2:	00 00                	add    BYTE PTR [bx+si],al
    74d4:	00 00                	add    BYTE PTR [bx+si],al
    74d6:	00 00                	add    BYTE PTR [bx+si],al
    74d8:	00 00                	add    BYTE PTR [bx+si],al
    74da:	00 00                	add    BYTE PTR [bx+si],al
    74dc:	00 00                	add    BYTE PTR [bx+si],al
    74de:	00 00                	add    BYTE PTR [bx+si],al
    74e0:	00 00                	add    BYTE PTR [bx+si],al
    74e2:	00 00                	add    BYTE PTR [bx+si],al
    74e4:	00 00                	add    BYTE PTR [bx+si],al
    74e6:	00 00                	add    BYTE PTR [bx+si],al
    74e8:	00 00                	add    BYTE PTR [bx+si],al
    74ea:	00 00                	add    BYTE PTR [bx+si],al
    74ec:	00 00                	add    BYTE PTR [bx+si],al
    74ee:	00 00                	add    BYTE PTR [bx+si],al
    74f0:	00 00                	add    BYTE PTR [bx+si],al
    74f2:	00 00                	add    BYTE PTR [bx+si],al
    74f4:	00 00                	add    BYTE PTR [bx+si],al
    74f6:	00 00                	add    BYTE PTR [bx+si],al
    74f8:	00 00                	add    BYTE PTR [bx+si],al
    74fa:	00 00                	add    BYTE PTR [bx+si],al
    74fc:	00 00                	add    BYTE PTR [bx+si],al
    74fe:	00 00                	add    BYTE PTR [bx+si],al
    7500:	00 00                	add    BYTE PTR [bx+si],al
    7502:	00 00                	add    BYTE PTR [bx+si],al
    7504:	00 00                	add    BYTE PTR [bx+si],al
    7506:	00 00                	add    BYTE PTR [bx+si],al
    7508:	00 00                	add    BYTE PTR [bx+si],al
    750a:	00 00                	add    BYTE PTR [bx+si],al
    750c:	00 00                	add    BYTE PTR [bx+si],al
    750e:	00 00                	add    BYTE PTR [bx+si],al
    7510:	00 00                	add    BYTE PTR [bx+si],al
    7512:	00 00                	add    BYTE PTR [bx+si],al
    7514:	00 00                	add    BYTE PTR [bx+si],al
    7516:	00 00                	add    BYTE PTR [bx+si],al
    7518:	00 00                	add    BYTE PTR [bx+si],al
    751a:	00 00                	add    BYTE PTR [bx+si],al
    751c:	00 00                	add    BYTE PTR [bx+si],al
    751e:	00 00                	add    BYTE PTR [bx+si],al
    7520:	00 00                	add    BYTE PTR [bx+si],al
    7522:	00 00                	add    BYTE PTR [bx+si],al
    7524:	00 00                	add    BYTE PTR [bx+si],al
    7526:	00 00                	add    BYTE PTR [bx+si],al
    7528:	00 00                	add    BYTE PTR [bx+si],al
    752a:	00 00                	add    BYTE PTR [bx+si],al
    752c:	00 00                	add    BYTE PTR [bx+si],al
    752e:	00 00                	add    BYTE PTR [bx+si],al
    7530:	00 00                	add    BYTE PTR [bx+si],al
    7532:	00 00                	add    BYTE PTR [bx+si],al
    7534:	00 00                	add    BYTE PTR [bx+si],al
    7536:	00 00                	add    BYTE PTR [bx+si],al
    7538:	00 00                	add    BYTE PTR [bx+si],al
    753a:	00 00                	add    BYTE PTR [bx+si],al
    753c:	00 00                	add    BYTE PTR [bx+si],al
    753e:	00 00                	add    BYTE PTR [bx+si],al
    7540:	00 00                	add    BYTE PTR [bx+si],al
    7542:	00 00                	add    BYTE PTR [bx+si],al
    7544:	00 00                	add    BYTE PTR [bx+si],al
    7546:	00 00                	add    BYTE PTR [bx+si],al
    7548:	00 00                	add    BYTE PTR [bx+si],al
    754a:	00 00                	add    BYTE PTR [bx+si],al
    754c:	00 00                	add    BYTE PTR [bx+si],al
    754e:	00 00                	add    BYTE PTR [bx+si],al
    7550:	00 00                	add    BYTE PTR [bx+si],al
    7552:	00 00                	add    BYTE PTR [bx+si],al
    7554:	00 00                	add    BYTE PTR [bx+si],al
    7556:	00 00                	add    BYTE PTR [bx+si],al
    7558:	00 00                	add    BYTE PTR [bx+si],al
    755a:	00 00                	add    BYTE PTR [bx+si],al
    755c:	00 00                	add    BYTE PTR [bx+si],al
    755e:	00 00                	add    BYTE PTR [bx+si],al
    7560:	00 00                	add    BYTE PTR [bx+si],al
    7562:	00 00                	add    BYTE PTR [bx+si],al
    7564:	00 00                	add    BYTE PTR [bx+si],al
    7566:	00 00                	add    BYTE PTR [bx+si],al
    7568:	00 00                	add    BYTE PTR [bx+si],al
    756a:	00 00                	add    BYTE PTR [bx+si],al
    756c:	00 00                	add    BYTE PTR [bx+si],al
    756e:	00 00                	add    BYTE PTR [bx+si],al
    7570:	00 00                	add    BYTE PTR [bx+si],al
    7572:	00 00                	add    BYTE PTR [bx+si],al
    7574:	00 00                	add    BYTE PTR [bx+si],al
    7576:	00 00                	add    BYTE PTR [bx+si],al
    7578:	00 00                	add    BYTE PTR [bx+si],al
    757a:	00 00                	add    BYTE PTR [bx+si],al
    757c:	00 00                	add    BYTE PTR [bx+si],al
    757e:	00 00                	add    BYTE PTR [bx+si],al
    7580:	00 00                	add    BYTE PTR [bx+si],al
    7582:	00 00                	add    BYTE PTR [bx+si],al
    7584:	00 00                	add    BYTE PTR [bx+si],al
    7586:	00 00                	add    BYTE PTR [bx+si],al
    7588:	00 00                	add    BYTE PTR [bx+si],al
    758a:	00 00                	add    BYTE PTR [bx+si],al
    758c:	00 00                	add    BYTE PTR [bx+si],al
    758e:	00 00                	add    BYTE PTR [bx+si],al
    7590:	00 00                	add    BYTE PTR [bx+si],al
    7592:	00 00                	add    BYTE PTR [bx+si],al
    7594:	00 00                	add    BYTE PTR [bx+si],al
    7596:	00 00                	add    BYTE PTR [bx+si],al
    7598:	00 00                	add    BYTE PTR [bx+si],al
    759a:	00 00                	add    BYTE PTR [bx+si],al
    759c:	00 00                	add    BYTE PTR [bx+si],al
    759e:	00 00                	add    BYTE PTR [bx+si],al
    75a0:	00 00                	add    BYTE PTR [bx+si],al
    75a2:	00 00                	add    BYTE PTR [bx+si],al
    75a4:	00 00                	add    BYTE PTR [bx+si],al
    75a6:	00 00                	add    BYTE PTR [bx+si],al
    75a8:	00 00                	add    BYTE PTR [bx+si],al
    75aa:	00 00                	add    BYTE PTR [bx+si],al
    75ac:	00 00                	add    BYTE PTR [bx+si],al
    75ae:	00 00                	add    BYTE PTR [bx+si],al
    75b0:	00 00                	add    BYTE PTR [bx+si],al
    75b2:	00 00                	add    BYTE PTR [bx+si],al
    75b4:	00 00                	add    BYTE PTR [bx+si],al
    75b6:	00 00                	add    BYTE PTR [bx+si],al
    75b8:	00 00                	add    BYTE PTR [bx+si],al
    75ba:	00 00                	add    BYTE PTR [bx+si],al
    75bc:	00 00                	add    BYTE PTR [bx+si],al
    75be:	00 00                	add    BYTE PTR [bx+si],al
    75c0:	00 00                	add    BYTE PTR [bx+si],al
    75c2:	00 00                	add    BYTE PTR [bx+si],al
    75c4:	00 00                	add    BYTE PTR [bx+si],al
    75c6:	00 00                	add    BYTE PTR [bx+si],al
    75c8:	00 00                	add    BYTE PTR [bx+si],al
    75ca:	00 00                	add    BYTE PTR [bx+si],al
    75cc:	00 00                	add    BYTE PTR [bx+si],al
    75ce:	00 00                	add    BYTE PTR [bx+si],al
    75d0:	00 00                	add    BYTE PTR [bx+si],al
    75d2:	00 00                	add    BYTE PTR [bx+si],al
    75d4:	00 00                	add    BYTE PTR [bx+si],al
    75d6:	00 00                	add    BYTE PTR [bx+si],al
    75d8:	00 00                	add    BYTE PTR [bx+si],al
    75da:	00 00                	add    BYTE PTR [bx+si],al
    75dc:	00 00                	add    BYTE PTR [bx+si],al
    75de:	00 00                	add    BYTE PTR [bx+si],al
    75e0:	00 00                	add    BYTE PTR [bx+si],al
    75e2:	00 00                	add    BYTE PTR [bx+si],al
    75e4:	00 00                	add    BYTE PTR [bx+si],al
    75e6:	00 00                	add    BYTE PTR [bx+si],al
    75e8:	00 00                	add    BYTE PTR [bx+si],al
    75ea:	00 00                	add    BYTE PTR [bx+si],al
    75ec:	00 00                	add    BYTE PTR [bx+si],al
    75ee:	00 00                	add    BYTE PTR [bx+si],al
    75f0:	00 00                	add    BYTE PTR [bx+si],al
    75f2:	00 00                	add    BYTE PTR [bx+si],al
    75f4:	00 00                	add    BYTE PTR [bx+si],al
    75f6:	00 00                	add    BYTE PTR [bx+si],al
    75f8:	00 00                	add    BYTE PTR [bx+si],al
    75fa:	00 00                	add    BYTE PTR [bx+si],al
    75fc:	00 00                	add    BYTE PTR [bx+si],al
    75fe:	00 00                	add    BYTE PTR [bx+si],al
    7600:	00 00                	add    BYTE PTR [bx+si],al
    7602:	00 00                	add    BYTE PTR [bx+si],al
    7604:	00 00                	add    BYTE PTR [bx+si],al
    7606:	00 00                	add    BYTE PTR [bx+si],al
    7608:	00 00                	add    BYTE PTR [bx+si],al
    760a:	00 00                	add    BYTE PTR [bx+si],al
    760c:	00 00                	add    BYTE PTR [bx+si],al
    760e:	00 00                	add    BYTE PTR [bx+si],al
    7610:	00 00                	add    BYTE PTR [bx+si],al
    7612:	00 00                	add    BYTE PTR [bx+si],al
    7614:	00 00                	add    BYTE PTR [bx+si],al
    7616:	00 00                	add    BYTE PTR [bx+si],al
    7618:	00 00                	add    BYTE PTR [bx+si],al
    761a:	00 00                	add    BYTE PTR [bx+si],al
    761c:	00 00                	add    BYTE PTR [bx+si],al
    761e:	00 00                	add    BYTE PTR [bx+si],al
    7620:	00 00                	add    BYTE PTR [bx+si],al
    7622:	00 00                	add    BYTE PTR [bx+si],al
    7624:	00 00                	add    BYTE PTR [bx+si],al
    7626:	00 00                	add    BYTE PTR [bx+si],al
    7628:	00 00                	add    BYTE PTR [bx+si],al
    762a:	00 00                	add    BYTE PTR [bx+si],al
    762c:	00 00                	add    BYTE PTR [bx+si],al
    762e:	00 00                	add    BYTE PTR [bx+si],al
    7630:	00 00                	add    BYTE PTR [bx+si],al
    7632:	00 00                	add    BYTE PTR [bx+si],al
    7634:	00 00                	add    BYTE PTR [bx+si],al
    7636:	00 00                	add    BYTE PTR [bx+si],al
    7638:	00 00                	add    BYTE PTR [bx+si],al
    763a:	00 00                	add    BYTE PTR [bx+si],al
    763c:	00 00                	add    BYTE PTR [bx+si],al
    763e:	00 00                	add    BYTE PTR [bx+si],al
    7640:	00 00                	add    BYTE PTR [bx+si],al
    7642:	00 00                	add    BYTE PTR [bx+si],al
    7644:	00 00                	add    BYTE PTR [bx+si],al
    7646:	00 00                	add    BYTE PTR [bx+si],al
    7648:	00 00                	add    BYTE PTR [bx+si],al
    764a:	00 00                	add    BYTE PTR [bx+si],al
    764c:	00 00                	add    BYTE PTR [bx+si],al
    764e:	00 00                	add    BYTE PTR [bx+si],al
    7650:	00 00                	add    BYTE PTR [bx+si],al
    7652:	00 00                	add    BYTE PTR [bx+si],al
    7654:	00 00                	add    BYTE PTR [bx+si],al
    7656:	00 00                	add    BYTE PTR [bx+si],al
    7658:	00 00                	add    BYTE PTR [bx+si],al
    765a:	00 00                	add    BYTE PTR [bx+si],al
    765c:	00 00                	add    BYTE PTR [bx+si],al
    765e:	00 00                	add    BYTE PTR [bx+si],al
    7660:	00 00                	add    BYTE PTR [bx+si],al
    7662:	00 00                	add    BYTE PTR [bx+si],al
    7664:	00 00                	add    BYTE PTR [bx+si],al
    7666:	00 00                	add    BYTE PTR [bx+si],al
    7668:	00 00                	add    BYTE PTR [bx+si],al
    766a:	00 00                	add    BYTE PTR [bx+si],al
    766c:	00 00                	add    BYTE PTR [bx+si],al
    766e:	00 00                	add    BYTE PTR [bx+si],al
    7670:	00 00                	add    BYTE PTR [bx+si],al
    7672:	00 00                	add    BYTE PTR [bx+si],al
    7674:	00 00                	add    BYTE PTR [bx+si],al
    7676:	00 00                	add    BYTE PTR [bx+si],al
    7678:	00 00                	add    BYTE PTR [bx+si],al
    767a:	00 00                	add    BYTE PTR [bx+si],al
    767c:	00 00                	add    BYTE PTR [bx+si],al
    767e:	00 00                	add    BYTE PTR [bx+si],al
    7680:	00 00                	add    BYTE PTR [bx+si],al
    7682:	00 00                	add    BYTE PTR [bx+si],al
    7684:	00 00                	add    BYTE PTR [bx+si],al
    7686:	00 00                	add    BYTE PTR [bx+si],al
    7688:	00 00                	add    BYTE PTR [bx+si],al
    768a:	00 00                	add    BYTE PTR [bx+si],al
    768c:	00 00                	add    BYTE PTR [bx+si],al
    768e:	00 00                	add    BYTE PTR [bx+si],al
    7690:	00 00                	add    BYTE PTR [bx+si],al
    7692:	00 00                	add    BYTE PTR [bx+si],al
    7694:	00 00                	add    BYTE PTR [bx+si],al
    7696:	00 00                	add    BYTE PTR [bx+si],al
    7698:	00 00                	add    BYTE PTR [bx+si],al
    769a:	00 00                	add    BYTE PTR [bx+si],al
    769c:	00 00                	add    BYTE PTR [bx+si],al
    769e:	00 00                	add    BYTE PTR [bx+si],al
    76a0:	00 00                	add    BYTE PTR [bx+si],al
    76a2:	00 00                	add    BYTE PTR [bx+si],al
    76a4:	00 00                	add    BYTE PTR [bx+si],al
    76a6:	00 00                	add    BYTE PTR [bx+si],al
    76a8:	00 00                	add    BYTE PTR [bx+si],al
    76aa:	00 00                	add    BYTE PTR [bx+si],al
    76ac:	00 00                	add    BYTE PTR [bx+si],al
    76ae:	00 00                	add    BYTE PTR [bx+si],al
    76b0:	00 00                	add    BYTE PTR [bx+si],al
    76b2:	00 00                	add    BYTE PTR [bx+si],al
    76b4:	00 00                	add    BYTE PTR [bx+si],al
    76b6:	00 00                	add    BYTE PTR [bx+si],al
    76b8:	00 00                	add    BYTE PTR [bx+si],al
    76ba:	00 00                	add    BYTE PTR [bx+si],al
    76bc:	00 00                	add    BYTE PTR [bx+si],al
    76be:	00 00                	add    BYTE PTR [bx+si],al
    76c0:	00 00                	add    BYTE PTR [bx+si],al
    76c2:	00 00                	add    BYTE PTR [bx+si],al
    76c4:	00 00                	add    BYTE PTR [bx+si],al
    76c6:	00 00                	add    BYTE PTR [bx+si],al
    76c8:	00 00                	add    BYTE PTR [bx+si],al
    76ca:	00 00                	add    BYTE PTR [bx+si],al
    76cc:	00 00                	add    BYTE PTR [bx+si],al
    76ce:	00 00                	add    BYTE PTR [bx+si],al
    76d0:	00 00                	add    BYTE PTR [bx+si],al
    76d2:	00 00                	add    BYTE PTR [bx+si],al
    76d4:	00 00                	add    BYTE PTR [bx+si],al
    76d6:	00 00                	add    BYTE PTR [bx+si],al
    76d8:	00 00                	add    BYTE PTR [bx+si],al
    76da:	00 00                	add    BYTE PTR [bx+si],al
    76dc:	00 00                	add    BYTE PTR [bx+si],al
    76de:	00 00                	add    BYTE PTR [bx+si],al
    76e0:	00 00                	add    BYTE PTR [bx+si],al
    76e2:	00 00                	add    BYTE PTR [bx+si],al
    76e4:	00 00                	add    BYTE PTR [bx+si],al
    76e6:	00 00                	add    BYTE PTR [bx+si],al
    76e8:	00 00                	add    BYTE PTR [bx+si],al
    76ea:	00 00                	add    BYTE PTR [bx+si],al
    76ec:	00 00                	add    BYTE PTR [bx+si],al
    76ee:	00 00                	add    BYTE PTR [bx+si],al
    76f0:	00 00                	add    BYTE PTR [bx+si],al
    76f2:	00 00                	add    BYTE PTR [bx+si],al
    76f4:	00 00                	add    BYTE PTR [bx+si],al
    76f6:	00 00                	add    BYTE PTR [bx+si],al
    76f8:	00 00                	add    BYTE PTR [bx+si],al
    76fa:	00 00                	add    BYTE PTR [bx+si],al
    76fc:	00 00                	add    BYTE PTR [bx+si],al
    76fe:	00 00                	add    BYTE PTR [bx+si],al
    7700:	00 00                	add    BYTE PTR [bx+si],al
    7702:	00 00                	add    BYTE PTR [bx+si],al
    7704:	00 00                	add    BYTE PTR [bx+si],al
    7706:	00 00                	add    BYTE PTR [bx+si],al
    7708:	00 00                	add    BYTE PTR [bx+si],al
    770a:	00 00                	add    BYTE PTR [bx+si],al
    770c:	00 00                	add    BYTE PTR [bx+si],al
    770e:	00 00                	add    BYTE PTR [bx+si],al
    7710:	00 00                	add    BYTE PTR [bx+si],al
    7712:	00 00                	add    BYTE PTR [bx+si],al
    7714:	00 00                	add    BYTE PTR [bx+si],al
    7716:	00 00                	add    BYTE PTR [bx+si],al
    7718:	00 00                	add    BYTE PTR [bx+si],al
    771a:	00 00                	add    BYTE PTR [bx+si],al
    771c:	00 00                	add    BYTE PTR [bx+si],al
    771e:	00 00                	add    BYTE PTR [bx+si],al
    7720:	00 00                	add    BYTE PTR [bx+si],al
    7722:	00 00                	add    BYTE PTR [bx+si],al
    7724:	00 00                	add    BYTE PTR [bx+si],al
    7726:	00 00                	add    BYTE PTR [bx+si],al
    7728:	00 00                	add    BYTE PTR [bx+si],al
    772a:	00 00                	add    BYTE PTR [bx+si],al
    772c:	00 00                	add    BYTE PTR [bx+si],al
    772e:	00 00                	add    BYTE PTR [bx+si],al
    7730:	00 00                	add    BYTE PTR [bx+si],al
    7732:	00 00                	add    BYTE PTR [bx+si],al
    7734:	00 00                	add    BYTE PTR [bx+si],al
    7736:	00 00                	add    BYTE PTR [bx+si],al
    7738:	00 00                	add    BYTE PTR [bx+si],al
    773a:	00 00                	add    BYTE PTR [bx+si],al
    773c:	00 00                	add    BYTE PTR [bx+si],al
    773e:	00 00                	add    BYTE PTR [bx+si],al
    7740:	00 00                	add    BYTE PTR [bx+si],al
    7742:	00 00                	add    BYTE PTR [bx+si],al
    7744:	00 00                	add    BYTE PTR [bx+si],al
    7746:	00 00                	add    BYTE PTR [bx+si],al
    7748:	00 00                	add    BYTE PTR [bx+si],al
    774a:	00 00                	add    BYTE PTR [bx+si],al
    774c:	00 00                	add    BYTE PTR [bx+si],al
    774e:	00 00                	add    BYTE PTR [bx+si],al
    7750:	00 00                	add    BYTE PTR [bx+si],al
    7752:	00 00                	add    BYTE PTR [bx+si],al
    7754:	00 00                	add    BYTE PTR [bx+si],al
    7756:	00 00                	add    BYTE PTR [bx+si],al
    7758:	00 00                	add    BYTE PTR [bx+si],al
    775a:	00 00                	add    BYTE PTR [bx+si],al
    775c:	00 00                	add    BYTE PTR [bx+si],al
    775e:	00 00                	add    BYTE PTR [bx+si],al
    7760:	00 00                	add    BYTE PTR [bx+si],al
    7762:	00 00                	add    BYTE PTR [bx+si],al
    7764:	00 00                	add    BYTE PTR [bx+si],al
    7766:	00 00                	add    BYTE PTR [bx+si],al
    7768:	00 00                	add    BYTE PTR [bx+si],al
    776a:	00 00                	add    BYTE PTR [bx+si],al
    776c:	00 00                	add    BYTE PTR [bx+si],al
    776e:	00 00                	add    BYTE PTR [bx+si],al
    7770:	00 00                	add    BYTE PTR [bx+si],al
    7772:	00 00                	add    BYTE PTR [bx+si],al
    7774:	00 00                	add    BYTE PTR [bx+si],al
    7776:	00 00                	add    BYTE PTR [bx+si],al
    7778:	00 00                	add    BYTE PTR [bx+si],al
    777a:	00 00                	add    BYTE PTR [bx+si],al
    777c:	00 00                	add    BYTE PTR [bx+si],al
    777e:	00 00                	add    BYTE PTR [bx+si],al
    7780:	00 00                	add    BYTE PTR [bx+si],al
    7782:	00 00                	add    BYTE PTR [bx+si],al
    7784:	00 00                	add    BYTE PTR [bx+si],al
    7786:	00 00                	add    BYTE PTR [bx+si],al
    7788:	00 00                	add    BYTE PTR [bx+si],al
    778a:	00 00                	add    BYTE PTR [bx+si],al
    778c:	00 00                	add    BYTE PTR [bx+si],al
    778e:	00 00                	add    BYTE PTR [bx+si],al
    7790:	00 00                	add    BYTE PTR [bx+si],al
    7792:	00 00                	add    BYTE PTR [bx+si],al
    7794:	00 00                	add    BYTE PTR [bx+si],al
    7796:	00 00                	add    BYTE PTR [bx+si],al
    7798:	00 00                	add    BYTE PTR [bx+si],al
    779a:	00 00                	add    BYTE PTR [bx+si],al
    779c:	00 00                	add    BYTE PTR [bx+si],al
    779e:	00 00                	add    BYTE PTR [bx+si],al
    77a0:	00 00                	add    BYTE PTR [bx+si],al
    77a2:	00 00                	add    BYTE PTR [bx+si],al
    77a4:	00 00                	add    BYTE PTR [bx+si],al
    77a6:	00 00                	add    BYTE PTR [bx+si],al
    77a8:	00 00                	add    BYTE PTR [bx+si],al
    77aa:	00 00                	add    BYTE PTR [bx+si],al
    77ac:	00 00                	add    BYTE PTR [bx+si],al
    77ae:	00 00                	add    BYTE PTR [bx+si],al
    77b0:	00 00                	add    BYTE PTR [bx+si],al
    77b2:	00 00                	add    BYTE PTR [bx+si],al
    77b4:	00 00                	add    BYTE PTR [bx+si],al
    77b6:	00 00                	add    BYTE PTR [bx+si],al
    77b8:	00 00                	add    BYTE PTR [bx+si],al
    77ba:	00 00                	add    BYTE PTR [bx+si],al
    77bc:	00 00                	add    BYTE PTR [bx+si],al
    77be:	00 00                	add    BYTE PTR [bx+si],al
    77c0:	00 00                	add    BYTE PTR [bx+si],al
    77c2:	00 00                	add    BYTE PTR [bx+si],al
    77c4:	00 00                	add    BYTE PTR [bx+si],al
    77c6:	00 00                	add    BYTE PTR [bx+si],al
    77c8:	00 00                	add    BYTE PTR [bx+si],al
    77ca:	00 00                	add    BYTE PTR [bx+si],al
    77cc:	00 00                	add    BYTE PTR [bx+si],al
    77ce:	00 00                	add    BYTE PTR [bx+si],al
    77d0:	00 00                	add    BYTE PTR [bx+si],al
    77d2:	00 00                	add    BYTE PTR [bx+si],al
    77d4:	00 00                	add    BYTE PTR [bx+si],al
    77d6:	00 00                	add    BYTE PTR [bx+si],al
    77d8:	00 00                	add    BYTE PTR [bx+si],al
    77da:	00 00                	add    BYTE PTR [bx+si],al
    77dc:	00 00                	add    BYTE PTR [bx+si],al
    77de:	00 00                	add    BYTE PTR [bx+si],al
    77e0:	00 00                	add    BYTE PTR [bx+si],al
    77e2:	00 00                	add    BYTE PTR [bx+si],al
    77e4:	00 00                	add    BYTE PTR [bx+si],al
    77e6:	00 00                	add    BYTE PTR [bx+si],al
    77e8:	00 00                	add    BYTE PTR [bx+si],al
    77ea:	00 00                	add    BYTE PTR [bx+si],al
    77ec:	00 00                	add    BYTE PTR [bx+si],al
    77ee:	00 00                	add    BYTE PTR [bx+si],al
    77f0:	00 00                	add    BYTE PTR [bx+si],al
    77f2:	00 00                	add    BYTE PTR [bx+si],al
    77f4:	00 00                	add    BYTE PTR [bx+si],al
    77f6:	00 00                	add    BYTE PTR [bx+si],al
    77f8:	00 00                	add    BYTE PTR [bx+si],al
    77fa:	00 00                	add    BYTE PTR [bx+si],al
    77fc:	00 00                	add    BYTE PTR [bx+si],al
    77fe:	00 00                	add    BYTE PTR [bx+si],al
    7800:	00 00                	add    BYTE PTR [bx+si],al
    7802:	00 00                	add    BYTE PTR [bx+si],al
    7804:	00 00                	add    BYTE PTR [bx+si],al
    7806:	00 00                	add    BYTE PTR [bx+si],al
    7808:	00 00                	add    BYTE PTR [bx+si],al
    780a:	00 00                	add    BYTE PTR [bx+si],al
    780c:	00 00                	add    BYTE PTR [bx+si],al
    780e:	00 00                	add    BYTE PTR [bx+si],al
    7810:	00 00                	add    BYTE PTR [bx+si],al
    7812:	00 00                	add    BYTE PTR [bx+si],al
    7814:	00 00                	add    BYTE PTR [bx+si],al
    7816:	00 00                	add    BYTE PTR [bx+si],al
    7818:	00 00                	add    BYTE PTR [bx+si],al
    781a:	00 00                	add    BYTE PTR [bx+si],al
    781c:	00 00                	add    BYTE PTR [bx+si],al
    781e:	00 00                	add    BYTE PTR [bx+si],al
    7820:	00 00                	add    BYTE PTR [bx+si],al
    7822:	00 00                	add    BYTE PTR [bx+si],al
    7824:	00 00                	add    BYTE PTR [bx+si],al
    7826:	00 00                	add    BYTE PTR [bx+si],al
    7828:	00 00                	add    BYTE PTR [bx+si],al
    782a:	00 00                	add    BYTE PTR [bx+si],al
    782c:	00 00                	add    BYTE PTR [bx+si],al
    782e:	00 00                	add    BYTE PTR [bx+si],al
    7830:	00 00                	add    BYTE PTR [bx+si],al
    7832:	00 00                	add    BYTE PTR [bx+si],al
    7834:	00 00                	add    BYTE PTR [bx+si],al
    7836:	00 00                	add    BYTE PTR [bx+si],al
    7838:	00 00                	add    BYTE PTR [bx+si],al
    783a:	00 00                	add    BYTE PTR [bx+si],al
    783c:	00 00                	add    BYTE PTR [bx+si],al
    783e:	00 00                	add    BYTE PTR [bx+si],al
    7840:	00 00                	add    BYTE PTR [bx+si],al
    7842:	00 00                	add    BYTE PTR [bx+si],al
    7844:	00 00                	add    BYTE PTR [bx+si],al
    7846:	00 00                	add    BYTE PTR [bx+si],al
    7848:	00 00                	add    BYTE PTR [bx+si],al
    784a:	00 00                	add    BYTE PTR [bx+si],al
    784c:	00 00                	add    BYTE PTR [bx+si],al
    784e:	00 00                	add    BYTE PTR [bx+si],al
    7850:	00 00                	add    BYTE PTR [bx+si],al
    7852:	00 00                	add    BYTE PTR [bx+si],al
    7854:	00 00                	add    BYTE PTR [bx+si],al
    7856:	00 00                	add    BYTE PTR [bx+si],al
    7858:	00 00                	add    BYTE PTR [bx+si],al
    785a:	00 00                	add    BYTE PTR [bx+si],al
    785c:	00 00                	add    BYTE PTR [bx+si],al
    785e:	00 00                	add    BYTE PTR [bx+si],al
    7860:	00 00                	add    BYTE PTR [bx+si],al
    7862:	00 00                	add    BYTE PTR [bx+si],al
    7864:	00 00                	add    BYTE PTR [bx+si],al
    7866:	00 00                	add    BYTE PTR [bx+si],al
    7868:	00 00                	add    BYTE PTR [bx+si],al
    786a:	00 00                	add    BYTE PTR [bx+si],al
    786c:	00 00                	add    BYTE PTR [bx+si],al
    786e:	00 00                	add    BYTE PTR [bx+si],al
    7870:	00 00                	add    BYTE PTR [bx+si],al
    7872:	00 00                	add    BYTE PTR [bx+si],al
    7874:	00 00                	add    BYTE PTR [bx+si],al
    7876:	00 00                	add    BYTE PTR [bx+si],al
    7878:	00 00                	add    BYTE PTR [bx+si],al
    787a:	00 00                	add    BYTE PTR [bx+si],al
    787c:	00 00                	add    BYTE PTR [bx+si],al
    787e:	00 00                	add    BYTE PTR [bx+si],al
    7880:	00 00                	add    BYTE PTR [bx+si],al
    7882:	00 00                	add    BYTE PTR [bx+si],al
    7884:	00 00                	add    BYTE PTR [bx+si],al
    7886:	00 00                	add    BYTE PTR [bx+si],al
    7888:	00 00                	add    BYTE PTR [bx+si],al
    788a:	00 00                	add    BYTE PTR [bx+si],al
    788c:	00 00                	add    BYTE PTR [bx+si],al
    788e:	00 00                	add    BYTE PTR [bx+si],al
    7890:	00 00                	add    BYTE PTR [bx+si],al
    7892:	00 00                	add    BYTE PTR [bx+si],al
    7894:	00 00                	add    BYTE PTR [bx+si],al
    7896:	00 00                	add    BYTE PTR [bx+si],al
    7898:	00 00                	add    BYTE PTR [bx+si],al
    789a:	00 00                	add    BYTE PTR [bx+si],al
    789c:	00 00                	add    BYTE PTR [bx+si],al
    789e:	00 00                	add    BYTE PTR [bx+si],al
    78a0:	00 00                	add    BYTE PTR [bx+si],al
    78a2:	00 00                	add    BYTE PTR [bx+si],al
    78a4:	00 00                	add    BYTE PTR [bx+si],al
    78a6:	00 00                	add    BYTE PTR [bx+si],al
    78a8:	00 00                	add    BYTE PTR [bx+si],al
    78aa:	00 00                	add    BYTE PTR [bx+si],al
    78ac:	00 00                	add    BYTE PTR [bx+si],al
    78ae:	00 00                	add    BYTE PTR [bx+si],al
    78b0:	00 00                	add    BYTE PTR [bx+si],al
    78b2:	00 00                	add    BYTE PTR [bx+si],al
    78b4:	00 00                	add    BYTE PTR [bx+si],al
    78b6:	00 00                	add    BYTE PTR [bx+si],al
    78b8:	00 00                	add    BYTE PTR [bx+si],al
    78ba:	00 00                	add    BYTE PTR [bx+si],al
    78bc:	00 00                	add    BYTE PTR [bx+si],al
    78be:	00 00                	add    BYTE PTR [bx+si],al
    78c0:	00 00                	add    BYTE PTR [bx+si],al
    78c2:	00 00                	add    BYTE PTR [bx+si],al
    78c4:	00 00                	add    BYTE PTR [bx+si],al
    78c6:	00 00                	add    BYTE PTR [bx+si],al
    78c8:	00 00                	add    BYTE PTR [bx+si],al
    78ca:	00 00                	add    BYTE PTR [bx+si],al
    78cc:	00 00                	add    BYTE PTR [bx+si],al
    78ce:	00 00                	add    BYTE PTR [bx+si],al
    78d0:	00 00                	add    BYTE PTR [bx+si],al
    78d2:	00 00                	add    BYTE PTR [bx+si],al
    78d4:	00 00                	add    BYTE PTR [bx+si],al
    78d6:	00 00                	add    BYTE PTR [bx+si],al
    78d8:	00 00                	add    BYTE PTR [bx+si],al
    78da:	00 00                	add    BYTE PTR [bx+si],al
    78dc:	00 00                	add    BYTE PTR [bx+si],al
    78de:	00 00                	add    BYTE PTR [bx+si],al
    78e0:	00 00                	add    BYTE PTR [bx+si],al
    78e2:	00 00                	add    BYTE PTR [bx+si],al
    78e4:	00 00                	add    BYTE PTR [bx+si],al
    78e6:	00 00                	add    BYTE PTR [bx+si],al
    78e8:	00 00                	add    BYTE PTR [bx+si],al
    78ea:	00 00                	add    BYTE PTR [bx+si],al
    78ec:	00 00                	add    BYTE PTR [bx+si],al
    78ee:	00 00                	add    BYTE PTR [bx+si],al
    78f0:	00 00                	add    BYTE PTR [bx+si],al
    78f2:	00 00                	add    BYTE PTR [bx+si],al
    78f4:	00 00                	add    BYTE PTR [bx+si],al
    78f6:	00 00                	add    BYTE PTR [bx+si],al
    78f8:	00 00                	add    BYTE PTR [bx+si],al
    78fa:	00 00                	add    BYTE PTR [bx+si],al
    78fc:	00 00                	add    BYTE PTR [bx+si],al
    78fe:	00 00                	add    BYTE PTR [bx+si],al
    7900:	00 00                	add    BYTE PTR [bx+si],al
    7902:	00 00                	add    BYTE PTR [bx+si],al
    7904:	00 00                	add    BYTE PTR [bx+si],al
    7906:	00 00                	add    BYTE PTR [bx+si],al
    7908:	00 00                	add    BYTE PTR [bx+si],al
    790a:	00 00                	add    BYTE PTR [bx+si],al
    790c:	00 00                	add    BYTE PTR [bx+si],al
    790e:	00 00                	add    BYTE PTR [bx+si],al
    7910:	00 00                	add    BYTE PTR [bx+si],al
    7912:	00 00                	add    BYTE PTR [bx+si],al
    7914:	00 00                	add    BYTE PTR [bx+si],al
    7916:	00 00                	add    BYTE PTR [bx+si],al
    7918:	00 00                	add    BYTE PTR [bx+si],al
    791a:	00 00                	add    BYTE PTR [bx+si],al
    791c:	00 00                	add    BYTE PTR [bx+si],al
    791e:	00 00                	add    BYTE PTR [bx+si],al
    7920:	00 00                	add    BYTE PTR [bx+si],al
    7922:	00 00                	add    BYTE PTR [bx+si],al
    7924:	00 00                	add    BYTE PTR [bx+si],al
    7926:	00 00                	add    BYTE PTR [bx+si],al
    7928:	00 00                	add    BYTE PTR [bx+si],al
    792a:	00 00                	add    BYTE PTR [bx+si],al
    792c:	00 00                	add    BYTE PTR [bx+si],al
    792e:	00 00                	add    BYTE PTR [bx+si],al
    7930:	00 00                	add    BYTE PTR [bx+si],al
    7932:	00 00                	add    BYTE PTR [bx+si],al
    7934:	00 00                	add    BYTE PTR [bx+si],al
    7936:	00 00                	add    BYTE PTR [bx+si],al
    7938:	00 00                	add    BYTE PTR [bx+si],al
    793a:	00 00                	add    BYTE PTR [bx+si],al
    793c:	00 00                	add    BYTE PTR [bx+si],al
    793e:	00 00                	add    BYTE PTR [bx+si],al
    7940:	00 00                	add    BYTE PTR [bx+si],al
    7942:	00 00                	add    BYTE PTR [bx+si],al
    7944:	00 00                	add    BYTE PTR [bx+si],al
    7946:	00 00                	add    BYTE PTR [bx+si],al
    7948:	00 00                	add    BYTE PTR [bx+si],al
    794a:	00 00                	add    BYTE PTR [bx+si],al
    794c:	00 00                	add    BYTE PTR [bx+si],al
    794e:	00 00                	add    BYTE PTR [bx+si],al
    7950:	00 00                	add    BYTE PTR [bx+si],al
    7952:	00 00                	add    BYTE PTR [bx+si],al
    7954:	00 00                	add    BYTE PTR [bx+si],al
    7956:	00 00                	add    BYTE PTR [bx+si],al
    7958:	00 00                	add    BYTE PTR [bx+si],al
    795a:	00 00                	add    BYTE PTR [bx+si],al
    795c:	00 00                	add    BYTE PTR [bx+si],al
    795e:	00 00                	add    BYTE PTR [bx+si],al
    7960:	00 00                	add    BYTE PTR [bx+si],al
    7962:	00 00                	add    BYTE PTR [bx+si],al
    7964:	00 00                	add    BYTE PTR [bx+si],al
    7966:	00 00                	add    BYTE PTR [bx+si],al
    7968:	00 00                	add    BYTE PTR [bx+si],al
    796a:	00 00                	add    BYTE PTR [bx+si],al
    796c:	00 00                	add    BYTE PTR [bx+si],al
    796e:	00 00                	add    BYTE PTR [bx+si],al
    7970:	00 00                	add    BYTE PTR [bx+si],al
    7972:	00 00                	add    BYTE PTR [bx+si],al
    7974:	00 00                	add    BYTE PTR [bx+si],al
    7976:	00 00                	add    BYTE PTR [bx+si],al
    7978:	00 00                	add    BYTE PTR [bx+si],al
    797a:	00 00                	add    BYTE PTR [bx+si],al
    797c:	00 00                	add    BYTE PTR [bx+si],al
    797e:	00 00                	add    BYTE PTR [bx+si],al
    7980:	00 00                	add    BYTE PTR [bx+si],al
    7982:	00 00                	add    BYTE PTR [bx+si],al
    7984:	00 00                	add    BYTE PTR [bx+si],al
    7986:	00 00                	add    BYTE PTR [bx+si],al
    7988:	00 00                	add    BYTE PTR [bx+si],al
    798a:	00 00                	add    BYTE PTR [bx+si],al
    798c:	00 00                	add    BYTE PTR [bx+si],al
    798e:	00 00                	add    BYTE PTR [bx+si],al
    7990:	00 00                	add    BYTE PTR [bx+si],al
    7992:	00 00                	add    BYTE PTR [bx+si],al
    7994:	00 00                	add    BYTE PTR [bx+si],al
    7996:	00 00                	add    BYTE PTR [bx+si],al
    7998:	00 00                	add    BYTE PTR [bx+si],al
    799a:	00 00                	add    BYTE PTR [bx+si],al
    799c:	00 00                	add    BYTE PTR [bx+si],al
    799e:	00 00                	add    BYTE PTR [bx+si],al
    79a0:	00 00                	add    BYTE PTR [bx+si],al
    79a2:	00 00                	add    BYTE PTR [bx+si],al
    79a4:	00 00                	add    BYTE PTR [bx+si],al
    79a6:	00 00                	add    BYTE PTR [bx+si],al
    79a8:	00 00                	add    BYTE PTR [bx+si],al
    79aa:	00 00                	add    BYTE PTR [bx+si],al
    79ac:	00 00                	add    BYTE PTR [bx+si],al
    79ae:	00 00                	add    BYTE PTR [bx+si],al
    79b0:	00 00                	add    BYTE PTR [bx+si],al
    79b2:	00 00                	add    BYTE PTR [bx+si],al
    79b4:	00 00                	add    BYTE PTR [bx+si],al
    79b6:	00 00                	add    BYTE PTR [bx+si],al
    79b8:	00 00                	add    BYTE PTR [bx+si],al
    79ba:	00 00                	add    BYTE PTR [bx+si],al
    79bc:	00 00                	add    BYTE PTR [bx+si],al
    79be:	00 00                	add    BYTE PTR [bx+si],al
    79c0:	00 00                	add    BYTE PTR [bx+si],al
    79c2:	00 00                	add    BYTE PTR [bx+si],al
    79c4:	00 00                	add    BYTE PTR [bx+si],al
    79c6:	00 00                	add    BYTE PTR [bx+si],al
    79c8:	00 00                	add    BYTE PTR [bx+si],al
    79ca:	00 00                	add    BYTE PTR [bx+si],al
    79cc:	00 00                	add    BYTE PTR [bx+si],al
    79ce:	00 00                	add    BYTE PTR [bx+si],al
    79d0:	00 00                	add    BYTE PTR [bx+si],al
    79d2:	00 00                	add    BYTE PTR [bx+si],al
    79d4:	00 00                	add    BYTE PTR [bx+si],al
    79d6:	00 00                	add    BYTE PTR [bx+si],al
    79d8:	00 00                	add    BYTE PTR [bx+si],al
    79da:	00 00                	add    BYTE PTR [bx+si],al
    79dc:	00 00                	add    BYTE PTR [bx+si],al
    79de:	00 00                	add    BYTE PTR [bx+si],al
    79e0:	00 00                	add    BYTE PTR [bx+si],al
    79e2:	00 00                	add    BYTE PTR [bx+si],al
    79e4:	00 00                	add    BYTE PTR [bx+si],al
    79e6:	00 00                	add    BYTE PTR [bx+si],al
    79e8:	00 00                	add    BYTE PTR [bx+si],al
    79ea:	00 00                	add    BYTE PTR [bx+si],al
    79ec:	00 00                	add    BYTE PTR [bx+si],al
    79ee:	00 00                	add    BYTE PTR [bx+si],al
    79f0:	00 00                	add    BYTE PTR [bx+si],al
    79f2:	00 00                	add    BYTE PTR [bx+si],al
    79f4:	00 00                	add    BYTE PTR [bx+si],al
    79f6:	00 00                	add    BYTE PTR [bx+si],al
    79f8:	00 00                	add    BYTE PTR [bx+si],al
    79fa:	00 00                	add    BYTE PTR [bx+si],al
    79fc:	00 00                	add    BYTE PTR [bx+si],al
    79fe:	00 00                	add    BYTE PTR [bx+si],al
    7a00:	00 00                	add    BYTE PTR [bx+si],al
    7a02:	00 00                	add    BYTE PTR [bx+si],al
    7a04:	00 00                	add    BYTE PTR [bx+si],al
    7a06:	00 00                	add    BYTE PTR [bx+si],al
    7a08:	00 00                	add    BYTE PTR [bx+si],al
    7a0a:	00 00                	add    BYTE PTR [bx+si],al
    7a0c:	00 00                	add    BYTE PTR [bx+si],al
    7a0e:	00 00                	add    BYTE PTR [bx+si],al
    7a10:	00 00                	add    BYTE PTR [bx+si],al
    7a12:	00 00                	add    BYTE PTR [bx+si],al
    7a14:	00 00                	add    BYTE PTR [bx+si],al
    7a16:	00 00                	add    BYTE PTR [bx+si],al
    7a18:	00 00                	add    BYTE PTR [bx+si],al
    7a1a:	00 00                	add    BYTE PTR [bx+si],al
    7a1c:	00 00                	add    BYTE PTR [bx+si],al
    7a1e:	00 00                	add    BYTE PTR [bx+si],al
    7a20:	00 00                	add    BYTE PTR [bx+si],al
    7a22:	00 00                	add    BYTE PTR [bx+si],al
    7a24:	00 00                	add    BYTE PTR [bx+si],al
    7a26:	00 00                	add    BYTE PTR [bx+si],al
    7a28:	00 00                	add    BYTE PTR [bx+si],al
    7a2a:	00 00                	add    BYTE PTR [bx+si],al
    7a2c:	00 00                	add    BYTE PTR [bx+si],al
    7a2e:	00 00                	add    BYTE PTR [bx+si],al
    7a30:	00 00                	add    BYTE PTR [bx+si],al
    7a32:	00 00                	add    BYTE PTR [bx+si],al
    7a34:	00 00                	add    BYTE PTR [bx+si],al
    7a36:	00 00                	add    BYTE PTR [bx+si],al
    7a38:	00 00                	add    BYTE PTR [bx+si],al
    7a3a:	00 00                	add    BYTE PTR [bx+si],al
    7a3c:	00 00                	add    BYTE PTR [bx+si],al
    7a3e:	00 00                	add    BYTE PTR [bx+si],al
    7a40:	00 00                	add    BYTE PTR [bx+si],al
    7a42:	00 00                	add    BYTE PTR [bx+si],al
    7a44:	00 00                	add    BYTE PTR [bx+si],al
    7a46:	00 00                	add    BYTE PTR [bx+si],al
    7a48:	00 00                	add    BYTE PTR [bx+si],al
    7a4a:	00 00                	add    BYTE PTR [bx+si],al
    7a4c:	00 00                	add    BYTE PTR [bx+si],al
    7a4e:	00 00                	add    BYTE PTR [bx+si],al
    7a50:	00 00                	add    BYTE PTR [bx+si],al
    7a52:	00 00                	add    BYTE PTR [bx+si],al
    7a54:	00 00                	add    BYTE PTR [bx+si],al
    7a56:	00 00                	add    BYTE PTR [bx+si],al
    7a58:	00 00                	add    BYTE PTR [bx+si],al
    7a5a:	00 00                	add    BYTE PTR [bx+si],al
    7a5c:	00 00                	add    BYTE PTR [bx+si],al
    7a5e:	00 00                	add    BYTE PTR [bx+si],al
    7a60:	00 00                	add    BYTE PTR [bx+si],al
    7a62:	00 00                	add    BYTE PTR [bx+si],al
    7a64:	00 00                	add    BYTE PTR [bx+si],al
    7a66:	00 00                	add    BYTE PTR [bx+si],al
    7a68:	00 00                	add    BYTE PTR [bx+si],al
    7a6a:	00 00                	add    BYTE PTR [bx+si],al
    7a6c:	00 00                	add    BYTE PTR [bx+si],al
    7a6e:	00 00                	add    BYTE PTR [bx+si],al
    7a70:	00 00                	add    BYTE PTR [bx+si],al
    7a72:	00 00                	add    BYTE PTR [bx+si],al
    7a74:	00 00                	add    BYTE PTR [bx+si],al
    7a76:	00 00                	add    BYTE PTR [bx+si],al
    7a78:	00 00                	add    BYTE PTR [bx+si],al
    7a7a:	00 00                	add    BYTE PTR [bx+si],al
    7a7c:	00 00                	add    BYTE PTR [bx+si],al
    7a7e:	00 00                	add    BYTE PTR [bx+si],al
    7a80:	00 00                	add    BYTE PTR [bx+si],al
    7a82:	00 00                	add    BYTE PTR [bx+si],al
    7a84:	00 00                	add    BYTE PTR [bx+si],al
    7a86:	00 00                	add    BYTE PTR [bx+si],al
    7a88:	00 00                	add    BYTE PTR [bx+si],al
    7a8a:	00 00                	add    BYTE PTR [bx+si],al
    7a8c:	00 00                	add    BYTE PTR [bx+si],al
    7a8e:	00 00                	add    BYTE PTR [bx+si],al
    7a90:	00 00                	add    BYTE PTR [bx+si],al
    7a92:	00 00                	add    BYTE PTR [bx+si],al
    7a94:	00 00                	add    BYTE PTR [bx+si],al
    7a96:	00 00                	add    BYTE PTR [bx+si],al
    7a98:	00 00                	add    BYTE PTR [bx+si],al
    7a9a:	00 00                	add    BYTE PTR [bx+si],al
    7a9c:	00 00                	add    BYTE PTR [bx+si],al
    7a9e:	00 00                	add    BYTE PTR [bx+si],al
    7aa0:	00 00                	add    BYTE PTR [bx+si],al
    7aa2:	00 00                	add    BYTE PTR [bx+si],al
    7aa4:	00 00                	add    BYTE PTR [bx+si],al
    7aa6:	00 00                	add    BYTE PTR [bx+si],al
    7aa8:	00 00                	add    BYTE PTR [bx+si],al
    7aaa:	00 00                	add    BYTE PTR [bx+si],al
    7aac:	00 00                	add    BYTE PTR [bx+si],al
    7aae:	00 00                	add    BYTE PTR [bx+si],al
    7ab0:	00 00                	add    BYTE PTR [bx+si],al
    7ab2:	00 00                	add    BYTE PTR [bx+si],al
    7ab4:	00 00                	add    BYTE PTR [bx+si],al
    7ab6:	00 00                	add    BYTE PTR [bx+si],al
    7ab8:	00 00                	add    BYTE PTR [bx+si],al
    7aba:	00 00                	add    BYTE PTR [bx+si],al
    7abc:	00 00                	add    BYTE PTR [bx+si],al
    7abe:	00 00                	add    BYTE PTR [bx+si],al
    7ac0:	00 00                	add    BYTE PTR [bx+si],al
    7ac2:	00 00                	add    BYTE PTR [bx+si],al
    7ac4:	00 00                	add    BYTE PTR [bx+si],al
    7ac6:	00 00                	add    BYTE PTR [bx+si],al
    7ac8:	00 00                	add    BYTE PTR [bx+si],al
    7aca:	00 00                	add    BYTE PTR [bx+si],al
    7acc:	00 00                	add    BYTE PTR [bx+si],al
    7ace:	00 00                	add    BYTE PTR [bx+si],al
    7ad0:	00 00                	add    BYTE PTR [bx+si],al
    7ad2:	00 00                	add    BYTE PTR [bx+si],al
    7ad4:	00 00                	add    BYTE PTR [bx+si],al
    7ad6:	00 00                	add    BYTE PTR [bx+si],al
    7ad8:	00 00                	add    BYTE PTR [bx+si],al
    7ada:	00 00                	add    BYTE PTR [bx+si],al
    7adc:	00 00                	add    BYTE PTR [bx+si],al
    7ade:	00 00                	add    BYTE PTR [bx+si],al
    7ae0:	00 00                	add    BYTE PTR [bx+si],al
    7ae2:	00 00                	add    BYTE PTR [bx+si],al
    7ae4:	00 00                	add    BYTE PTR [bx+si],al
    7ae6:	00 00                	add    BYTE PTR [bx+si],al
    7ae8:	00 00                	add    BYTE PTR [bx+si],al
    7aea:	00 00                	add    BYTE PTR [bx+si],al
    7aec:	00 00                	add    BYTE PTR [bx+si],al
    7aee:	00 00                	add    BYTE PTR [bx+si],al
    7af0:	00 00                	add    BYTE PTR [bx+si],al
    7af2:	00 00                	add    BYTE PTR [bx+si],al
    7af4:	00 00                	add    BYTE PTR [bx+si],al
    7af6:	00 00                	add    BYTE PTR [bx+si],al
    7af8:	00 00                	add    BYTE PTR [bx+si],al
    7afa:	00 00                	add    BYTE PTR [bx+si],al
    7afc:	00 00                	add    BYTE PTR [bx+si],al
    7afe:	00 00                	add    BYTE PTR [bx+si],al
    7b00:	00 00                	add    BYTE PTR [bx+si],al
    7b02:	00 00                	add    BYTE PTR [bx+si],al
    7b04:	00 00                	add    BYTE PTR [bx+si],al
    7b06:	00 00                	add    BYTE PTR [bx+si],al
    7b08:	00 00                	add    BYTE PTR [bx+si],al
    7b0a:	00 00                	add    BYTE PTR [bx+si],al
    7b0c:	00 00                	add    BYTE PTR [bx+si],al
    7b0e:	00 00                	add    BYTE PTR [bx+si],al
    7b10:	00 00                	add    BYTE PTR [bx+si],al
    7b12:	00 00                	add    BYTE PTR [bx+si],al
    7b14:	00 00                	add    BYTE PTR [bx+si],al
    7b16:	00 00                	add    BYTE PTR [bx+si],al
    7b18:	00 00                	add    BYTE PTR [bx+si],al
    7b1a:	00 00                	add    BYTE PTR [bx+si],al
    7b1c:	00 00                	add    BYTE PTR [bx+si],al
    7b1e:	00 00                	add    BYTE PTR [bx+si],al
    7b20:	00 00                	add    BYTE PTR [bx+si],al
    7b22:	00 00                	add    BYTE PTR [bx+si],al
    7b24:	00 00                	add    BYTE PTR [bx+si],al
    7b26:	00 00                	add    BYTE PTR [bx+si],al
    7b28:	00 00                	add    BYTE PTR [bx+si],al
    7b2a:	00 00                	add    BYTE PTR [bx+si],al
    7b2c:	00 00                	add    BYTE PTR [bx+si],al
    7b2e:	00 00                	add    BYTE PTR [bx+si],al
    7b30:	00 00                	add    BYTE PTR [bx+si],al
    7b32:	00 00                	add    BYTE PTR [bx+si],al
    7b34:	00 00                	add    BYTE PTR [bx+si],al
    7b36:	00 00                	add    BYTE PTR [bx+si],al
    7b38:	00 00                	add    BYTE PTR [bx+si],al
    7b3a:	00 00                	add    BYTE PTR [bx+si],al
    7b3c:	00 00                	add    BYTE PTR [bx+si],al
    7b3e:	00 00                	add    BYTE PTR [bx+si],al
    7b40:	00 00                	add    BYTE PTR [bx+si],al
    7b42:	00 00                	add    BYTE PTR [bx+si],al
    7b44:	00 00                	add    BYTE PTR [bx+si],al
    7b46:	00 00                	add    BYTE PTR [bx+si],al
    7b48:	00 00                	add    BYTE PTR [bx+si],al
    7b4a:	00 00                	add    BYTE PTR [bx+si],al
    7b4c:	00 00                	add    BYTE PTR [bx+si],al
    7b4e:	00 00                	add    BYTE PTR [bx+si],al
    7b50:	00 00                	add    BYTE PTR [bx+si],al
    7b52:	00 00                	add    BYTE PTR [bx+si],al
    7b54:	00 00                	add    BYTE PTR [bx+si],al
    7b56:	00 00                	add    BYTE PTR [bx+si],al
    7b58:	00 00                	add    BYTE PTR [bx+si],al
    7b5a:	00 00                	add    BYTE PTR [bx+si],al
    7b5c:	00 00                	add    BYTE PTR [bx+si],al
    7b5e:	00 00                	add    BYTE PTR [bx+si],al
    7b60:	00 00                	add    BYTE PTR [bx+si],al
    7b62:	00 00                	add    BYTE PTR [bx+si],al
    7b64:	00 00                	add    BYTE PTR [bx+si],al
    7b66:	00 00                	add    BYTE PTR [bx+si],al
    7b68:	00 00                	add    BYTE PTR [bx+si],al
    7b6a:	00 00                	add    BYTE PTR [bx+si],al
    7b6c:	00 00                	add    BYTE PTR [bx+si],al
    7b6e:	00 00                	add    BYTE PTR [bx+si],al
    7b70:	00 00                	add    BYTE PTR [bx+si],al
    7b72:	00 00                	add    BYTE PTR [bx+si],al
    7b74:	00 00                	add    BYTE PTR [bx+si],al
    7b76:	00 00                	add    BYTE PTR [bx+si],al
    7b78:	00 00                	add    BYTE PTR [bx+si],al
    7b7a:	00 00                	add    BYTE PTR [bx+si],al
    7b7c:	00 00                	add    BYTE PTR [bx+si],al
    7b7e:	00 00                	add    BYTE PTR [bx+si],al
    7b80:	00 00                	add    BYTE PTR [bx+si],al
    7b82:	00 00                	add    BYTE PTR [bx+si],al
    7b84:	00 00                	add    BYTE PTR [bx+si],al
    7b86:	00 00                	add    BYTE PTR [bx+si],al
    7b88:	00 00                	add    BYTE PTR [bx+si],al
    7b8a:	00 00                	add    BYTE PTR [bx+si],al
    7b8c:	00 00                	add    BYTE PTR [bx+si],al
    7b8e:	00 00                	add    BYTE PTR [bx+si],al
    7b90:	00 00                	add    BYTE PTR [bx+si],al
    7b92:	00 00                	add    BYTE PTR [bx+si],al
    7b94:	00 00                	add    BYTE PTR [bx+si],al
    7b96:	00 00                	add    BYTE PTR [bx+si],al
    7b98:	00 00                	add    BYTE PTR [bx+si],al
    7b9a:	00 00                	add    BYTE PTR [bx+si],al
    7b9c:	00 00                	add    BYTE PTR [bx+si],al
    7b9e:	00 00                	add    BYTE PTR [bx+si],al
    7ba0:	00 00                	add    BYTE PTR [bx+si],al
    7ba2:	00 00                	add    BYTE PTR [bx+si],al
    7ba4:	00 00                	add    BYTE PTR [bx+si],al
    7ba6:	00 00                	add    BYTE PTR [bx+si],al
    7ba8:	00 00                	add    BYTE PTR [bx+si],al
    7baa:	00 00                	add    BYTE PTR [bx+si],al
    7bac:	00 00                	add    BYTE PTR [bx+si],al
    7bae:	00 00                	add    BYTE PTR [bx+si],al
    7bb0:	00 00                	add    BYTE PTR [bx+si],al
    7bb2:	00 00                	add    BYTE PTR [bx+si],al
    7bb4:	00 00                	add    BYTE PTR [bx+si],al
    7bb6:	00 00                	add    BYTE PTR [bx+si],al
    7bb8:	00 00                	add    BYTE PTR [bx+si],al
    7bba:	00 00                	add    BYTE PTR [bx+si],al
    7bbc:	00 00                	add    BYTE PTR [bx+si],al
    7bbe:	00 00                	add    BYTE PTR [bx+si],al
    7bc0:	00 00                	add    BYTE PTR [bx+si],al
    7bc2:	00 00                	add    BYTE PTR [bx+si],al
    7bc4:	00 00                	add    BYTE PTR [bx+si],al
    7bc6:	00 00                	add    BYTE PTR [bx+si],al
    7bc8:	00 00                	add    BYTE PTR [bx+si],al
    7bca:	00 00                	add    BYTE PTR [bx+si],al
    7bcc:	00 00                	add    BYTE PTR [bx+si],al
    7bce:	00 00                	add    BYTE PTR [bx+si],al
    7bd0:	00 00                	add    BYTE PTR [bx+si],al
    7bd2:	00 00                	add    BYTE PTR [bx+si],al
    7bd4:	00 00                	add    BYTE PTR [bx+si],al
    7bd6:	00 00                	add    BYTE PTR [bx+si],al
    7bd8:	00 00                	add    BYTE PTR [bx+si],al
    7bda:	00 00                	add    BYTE PTR [bx+si],al
    7bdc:	00 00                	add    BYTE PTR [bx+si],al
    7bde:	00 00                	add    BYTE PTR [bx+si],al
    7be0:	00 00                	add    BYTE PTR [bx+si],al
    7be2:	00 00                	add    BYTE PTR [bx+si],al
    7be4:	00 00                	add    BYTE PTR [bx+si],al
    7be6:	00 00                	add    BYTE PTR [bx+si],al
    7be8:	00 00                	add    BYTE PTR [bx+si],al
    7bea:	00 00                	add    BYTE PTR [bx+si],al
    7bec:	00 00                	add    BYTE PTR [bx+si],al
    7bee:	00 00                	add    BYTE PTR [bx+si],al
    7bf0:	00 00                	add    BYTE PTR [bx+si],al
    7bf2:	00 00                	add    BYTE PTR [bx+si],al
    7bf4:	00 00                	add    BYTE PTR [bx+si],al
    7bf6:	00 00                	add    BYTE PTR [bx+si],al
    7bf8:	00 00                	add    BYTE PTR [bx+si],al
    7bfa:	00 00                	add    BYTE PTR [bx+si],al
    7bfc:	00 00                	add    BYTE PTR [bx+si],al
    7bfe:	00 00                	add    BYTE PTR [bx+si],al
    7c00:	00 00                	add    BYTE PTR [bx+si],al
    7c02:	00 00                	add    BYTE PTR [bx+si],al
    7c04:	00 00                	add    BYTE PTR [bx+si],al
    7c06:	00 00                	add    BYTE PTR [bx+si],al
    7c08:	00 00                	add    BYTE PTR [bx+si],al
    7c0a:	00 00                	add    BYTE PTR [bx+si],al
    7c0c:	00 00                	add    BYTE PTR [bx+si],al
    7c0e:	00 00                	add    BYTE PTR [bx+si],al
    7c10:	00 00                	add    BYTE PTR [bx+si],al
    7c12:	00 00                	add    BYTE PTR [bx+si],al
    7c14:	00 00                	add    BYTE PTR [bx+si],al
    7c16:	00 00                	add    BYTE PTR [bx+si],al
    7c18:	00 00                	add    BYTE PTR [bx+si],al
    7c1a:	00 00                	add    BYTE PTR [bx+si],al
    7c1c:	00 00                	add    BYTE PTR [bx+si],al
    7c1e:	00 00                	add    BYTE PTR [bx+si],al
    7c20:	00 00                	add    BYTE PTR [bx+si],al
    7c22:	00 00                	add    BYTE PTR [bx+si],al
    7c24:	00 00                	add    BYTE PTR [bx+si],al
    7c26:	00 00                	add    BYTE PTR [bx+si],al
    7c28:	00 00                	add    BYTE PTR [bx+si],al
    7c2a:	00 00                	add    BYTE PTR [bx+si],al
    7c2c:	00 00                	add    BYTE PTR [bx+si],al
    7c2e:	00 00                	add    BYTE PTR [bx+si],al
    7c30:	00 00                	add    BYTE PTR [bx+si],al
    7c32:	00 00                	add    BYTE PTR [bx+si],al
    7c34:	00 00                	add    BYTE PTR [bx+si],al
    7c36:	00 00                	add    BYTE PTR [bx+si],al
    7c38:	00 00                	add    BYTE PTR [bx+si],al
    7c3a:	00 00                	add    BYTE PTR [bx+si],al
    7c3c:	00 00                	add    BYTE PTR [bx+si],al
    7c3e:	00 00                	add    BYTE PTR [bx+si],al
    7c40:	00 00                	add    BYTE PTR [bx+si],al
    7c42:	00 00                	add    BYTE PTR [bx+si],al
    7c44:	00 00                	add    BYTE PTR [bx+si],al
    7c46:	00 00                	add    BYTE PTR [bx+si],al
    7c48:	00 00                	add    BYTE PTR [bx+si],al
    7c4a:	00 00                	add    BYTE PTR [bx+si],al
    7c4c:	00 00                	add    BYTE PTR [bx+si],al
    7c4e:	00 00                	add    BYTE PTR [bx+si],al
    7c50:	00 00                	add    BYTE PTR [bx+si],al
    7c52:	00 00                	add    BYTE PTR [bx+si],al
    7c54:	00 00                	add    BYTE PTR [bx+si],al
    7c56:	00 00                	add    BYTE PTR [bx+si],al
    7c58:	00 00                	add    BYTE PTR [bx+si],al
    7c5a:	00 00                	add    BYTE PTR [bx+si],al
    7c5c:	00 00                	add    BYTE PTR [bx+si],al
    7c5e:	00 00                	add    BYTE PTR [bx+si],al
    7c60:	00 00                	add    BYTE PTR [bx+si],al
    7c62:	00 00                	add    BYTE PTR [bx+si],al
    7c64:	00 00                	add    BYTE PTR [bx+si],al
    7c66:	00 00                	add    BYTE PTR [bx+si],al
    7c68:	00 00                	add    BYTE PTR [bx+si],al
    7c6a:	00 00                	add    BYTE PTR [bx+si],al
    7c6c:	00 00                	add    BYTE PTR [bx+si],al
    7c6e:	00 00                	add    BYTE PTR [bx+si],al
    7c70:	00 00                	add    BYTE PTR [bx+si],al
    7c72:	00 00                	add    BYTE PTR [bx+si],al
    7c74:	00 00                	add    BYTE PTR [bx+si],al
    7c76:	00 00                	add    BYTE PTR [bx+si],al
    7c78:	00 00                	add    BYTE PTR [bx+si],al
    7c7a:	00 00                	add    BYTE PTR [bx+si],al
    7c7c:	00 00                	add    BYTE PTR [bx+si],al
    7c7e:	00 00                	add    BYTE PTR [bx+si],al
    7c80:	00 00                	add    BYTE PTR [bx+si],al
    7c82:	00 00                	add    BYTE PTR [bx+si],al
    7c84:	00 00                	add    BYTE PTR [bx+si],al
    7c86:	00 00                	add    BYTE PTR [bx+si],al
    7c88:	00 00                	add    BYTE PTR [bx+si],al
    7c8a:	00 00                	add    BYTE PTR [bx+si],al
    7c8c:	00 00                	add    BYTE PTR [bx+si],al
    7c8e:	00 00                	add    BYTE PTR [bx+si],al
    7c90:	00 00                	add    BYTE PTR [bx+si],al
    7c92:	00 00                	add    BYTE PTR [bx+si],al
    7c94:	00 00                	add    BYTE PTR [bx+si],al
    7c96:	00 00                	add    BYTE PTR [bx+si],al
    7c98:	00 00                	add    BYTE PTR [bx+si],al
    7c9a:	00 00                	add    BYTE PTR [bx+si],al
    7c9c:	00 00                	add    BYTE PTR [bx+si],al
    7c9e:	00 00                	add    BYTE PTR [bx+si],al
    7ca0:	00 00                	add    BYTE PTR [bx+si],al
    7ca2:	00 00                	add    BYTE PTR [bx+si],al
    7ca4:	00 00                	add    BYTE PTR [bx+si],al
    7ca6:	00 00                	add    BYTE PTR [bx+si],al
    7ca8:	00 00                	add    BYTE PTR [bx+si],al
    7caa:	00 00                	add    BYTE PTR [bx+si],al
    7cac:	00 00                	add    BYTE PTR [bx+si],al
    7cae:	00 00                	add    BYTE PTR [bx+si],al
    7cb0:	00 00                	add    BYTE PTR [bx+si],al
    7cb2:	00 00                	add    BYTE PTR [bx+si],al
    7cb4:	00 00                	add    BYTE PTR [bx+si],al
    7cb6:	00 00                	add    BYTE PTR [bx+si],al
    7cb8:	00 00                	add    BYTE PTR [bx+si],al
    7cba:	00 00                	add    BYTE PTR [bx+si],al
    7cbc:	00 00                	add    BYTE PTR [bx+si],al
    7cbe:	00 00                	add    BYTE PTR [bx+si],al
    7cc0:	00 00                	add    BYTE PTR [bx+si],al
    7cc2:	00 00                	add    BYTE PTR [bx+si],al
    7cc4:	00 00                	add    BYTE PTR [bx+si],al
    7cc6:	00 00                	add    BYTE PTR [bx+si],al
    7cc8:	00 00                	add    BYTE PTR [bx+si],al
    7cca:	00 00                	add    BYTE PTR [bx+si],al
    7ccc:	00 00                	add    BYTE PTR [bx+si],al
    7cce:	00 00                	add    BYTE PTR [bx+si],al
    7cd0:	00 00                	add    BYTE PTR [bx+si],al
    7cd2:	00 00                	add    BYTE PTR [bx+si],al
    7cd4:	00 00                	add    BYTE PTR [bx+si],al
    7cd6:	00 00                	add    BYTE PTR [bx+si],al
    7cd8:	00 00                	add    BYTE PTR [bx+si],al
    7cda:	00 00                	add    BYTE PTR [bx+si],al
    7cdc:	00 00                	add    BYTE PTR [bx+si],al
    7cde:	00 00                	add    BYTE PTR [bx+si],al
    7ce0:	00 00                	add    BYTE PTR [bx+si],al
    7ce2:	00 00                	add    BYTE PTR [bx+si],al
    7ce4:	00 00                	add    BYTE PTR [bx+si],al
    7ce6:	00 00                	add    BYTE PTR [bx+si],al
    7ce8:	00 00                	add    BYTE PTR [bx+si],al
    7cea:	00 00                	add    BYTE PTR [bx+si],al
    7cec:	00 00                	add    BYTE PTR [bx+si],al
    7cee:	00 00                	add    BYTE PTR [bx+si],al
    7cf0:	00 00                	add    BYTE PTR [bx+si],al
    7cf2:	00 00                	add    BYTE PTR [bx+si],al
    7cf4:	00 00                	add    BYTE PTR [bx+si],al
    7cf6:	00 00                	add    BYTE PTR [bx+si],al
    7cf8:	00 00                	add    BYTE PTR [bx+si],al
    7cfa:	00 00                	add    BYTE PTR [bx+si],al
    7cfc:	00 00                	add    BYTE PTR [bx+si],al
    7cfe:	00 00                	add    BYTE PTR [bx+si],al
    7d00:	00 00                	add    BYTE PTR [bx+si],al
    7d02:	00 00                	add    BYTE PTR [bx+si],al
    7d04:	00 00                	add    BYTE PTR [bx+si],al
    7d06:	00 00                	add    BYTE PTR [bx+si],al
    7d08:	00 00                	add    BYTE PTR [bx+si],al
    7d0a:	00 00                	add    BYTE PTR [bx+si],al
    7d0c:	00 00                	add    BYTE PTR [bx+si],al
    7d0e:	00 00                	add    BYTE PTR [bx+si],al
    7d10:	00 00                	add    BYTE PTR [bx+si],al
    7d12:	00 00                	add    BYTE PTR [bx+si],al
    7d14:	00 00                	add    BYTE PTR [bx+si],al
    7d16:	00 00                	add    BYTE PTR [bx+si],al
    7d18:	00 00                	add    BYTE PTR [bx+si],al
    7d1a:	00 00                	add    BYTE PTR [bx+si],al
    7d1c:	00 00                	add    BYTE PTR [bx+si],al
    7d1e:	00 00                	add    BYTE PTR [bx+si],al
    7d20:	00 00                	add    BYTE PTR [bx+si],al
    7d22:	00 00                	add    BYTE PTR [bx+si],al
    7d24:	00 00                	add    BYTE PTR [bx+si],al
    7d26:	00 00                	add    BYTE PTR [bx+si],al
    7d28:	00 00                	add    BYTE PTR [bx+si],al
    7d2a:	00 00                	add    BYTE PTR [bx+si],al
    7d2c:	00 00                	add    BYTE PTR [bx+si],al
    7d2e:	00 00                	add    BYTE PTR [bx+si],al
    7d30:	00 00                	add    BYTE PTR [bx+si],al
    7d32:	00 00                	add    BYTE PTR [bx+si],al
    7d34:	00 00                	add    BYTE PTR [bx+si],al
    7d36:	00 00                	add    BYTE PTR [bx+si],al
    7d38:	00 00                	add    BYTE PTR [bx+si],al
    7d3a:	00 00                	add    BYTE PTR [bx+si],al
    7d3c:	00 00                	add    BYTE PTR [bx+si],al
    7d3e:	00 00                	add    BYTE PTR [bx+si],al
    7d40:	00 00                	add    BYTE PTR [bx+si],al
    7d42:	00 00                	add    BYTE PTR [bx+si],al
    7d44:	00 00                	add    BYTE PTR [bx+si],al
    7d46:	00 00                	add    BYTE PTR [bx+si],al
    7d48:	00 00                	add    BYTE PTR [bx+si],al
    7d4a:	00 00                	add    BYTE PTR [bx+si],al
    7d4c:	00 00                	add    BYTE PTR [bx+si],al
    7d4e:	00 00                	add    BYTE PTR [bx+si],al
    7d50:	00 00                	add    BYTE PTR [bx+si],al
    7d52:	00 00                	add    BYTE PTR [bx+si],al
    7d54:	00 00                	add    BYTE PTR [bx+si],al
    7d56:	00 00                	add    BYTE PTR [bx+si],al
    7d58:	00 00                	add    BYTE PTR [bx+si],al
    7d5a:	00 00                	add    BYTE PTR [bx+si],al
    7d5c:	00 00                	add    BYTE PTR [bx+si],al
    7d5e:	00 00                	add    BYTE PTR [bx+si],al
    7d60:	00 00                	add    BYTE PTR [bx+si],al
    7d62:	00 00                	add    BYTE PTR [bx+si],al
    7d64:	00 00                	add    BYTE PTR [bx+si],al
    7d66:	00 00                	add    BYTE PTR [bx+si],al
    7d68:	00 00                	add    BYTE PTR [bx+si],al
    7d6a:	00 00                	add    BYTE PTR [bx+si],al
    7d6c:	00 00                	add    BYTE PTR [bx+si],al
    7d6e:	00 00                	add    BYTE PTR [bx+si],al
    7d70:	00 00                	add    BYTE PTR [bx+si],al
    7d72:	00 00                	add    BYTE PTR [bx+si],al
    7d74:	00 00                	add    BYTE PTR [bx+si],al
    7d76:	00 00                	add    BYTE PTR [bx+si],al
    7d78:	00 00                	add    BYTE PTR [bx+si],al
    7d7a:	00 00                	add    BYTE PTR [bx+si],al
    7d7c:	00 00                	add    BYTE PTR [bx+si],al
    7d7e:	00 00                	add    BYTE PTR [bx+si],al
    7d80:	00 00                	add    BYTE PTR [bx+si],al
    7d82:	00 00                	add    BYTE PTR [bx+si],al
    7d84:	00 00                	add    BYTE PTR [bx+si],al
    7d86:	00 00                	add    BYTE PTR [bx+si],al
    7d88:	00 00                	add    BYTE PTR [bx+si],al
    7d8a:	00 00                	add    BYTE PTR [bx+si],al
    7d8c:	00 00                	add    BYTE PTR [bx+si],al
    7d8e:	00 00                	add    BYTE PTR [bx+si],al
    7d90:	00 00                	add    BYTE PTR [bx+si],al
    7d92:	00 00                	add    BYTE PTR [bx+si],al
    7d94:	00 00                	add    BYTE PTR [bx+si],al
    7d96:	00 00                	add    BYTE PTR [bx+si],al
    7d98:	00 00                	add    BYTE PTR [bx+si],al
    7d9a:	00 00                	add    BYTE PTR [bx+si],al
    7d9c:	00 00                	add    BYTE PTR [bx+si],al
    7d9e:	00 00                	add    BYTE PTR [bx+si],al
    7da0:	00 00                	add    BYTE PTR [bx+si],al
    7da2:	00 00                	add    BYTE PTR [bx+si],al
    7da4:	00 00                	add    BYTE PTR [bx+si],al
    7da6:	00 00                	add    BYTE PTR [bx+si],al
    7da8:	00 00                	add    BYTE PTR [bx+si],al
    7daa:	00 00                	add    BYTE PTR [bx+si],al
    7dac:	00 00                	add    BYTE PTR [bx+si],al
    7dae:	00 00                	add    BYTE PTR [bx+si],al
    7db0:	00 00                	add    BYTE PTR [bx+si],al
    7db2:	00 00                	add    BYTE PTR [bx+si],al
    7db4:	00 00                	add    BYTE PTR [bx+si],al
    7db6:	00 00                	add    BYTE PTR [bx+si],al
    7db8:	00 00                	add    BYTE PTR [bx+si],al
    7dba:	00 00                	add    BYTE PTR [bx+si],al
    7dbc:	00 00                	add    BYTE PTR [bx+si],al
    7dbe:	00 00                	add    BYTE PTR [bx+si],al
    7dc0:	00 00                	add    BYTE PTR [bx+si],al
    7dc2:	00 00                	add    BYTE PTR [bx+si],al
    7dc4:	00 00                	add    BYTE PTR [bx+si],al
    7dc6:	00 00                	add    BYTE PTR [bx+si],al
    7dc8:	00 00                	add    BYTE PTR [bx+si],al
    7dca:	00 00                	add    BYTE PTR [bx+si],al
    7dcc:	00 00                	add    BYTE PTR [bx+si],al
    7dce:	00 00                	add    BYTE PTR [bx+si],al
    7dd0:	00 00                	add    BYTE PTR [bx+si],al
    7dd2:	00 00                	add    BYTE PTR [bx+si],al
    7dd4:	00 00                	add    BYTE PTR [bx+si],al
    7dd6:	00 00                	add    BYTE PTR [bx+si],al
    7dd8:	00 00                	add    BYTE PTR [bx+si],al
    7dda:	00 00                	add    BYTE PTR [bx+si],al
    7ddc:	00 00                	add    BYTE PTR [bx+si],al
    7dde:	00 00                	add    BYTE PTR [bx+si],al
    7de0:	00 00                	add    BYTE PTR [bx+si],al
    7de2:	00 00                	add    BYTE PTR [bx+si],al
    7de4:	00 00                	add    BYTE PTR [bx+si],al
    7de6:	00 00                	add    BYTE PTR [bx+si],al
    7de8:	00 00                	add    BYTE PTR [bx+si],al
    7dea:	00 00                	add    BYTE PTR [bx+si],al
    7dec:	00 00                	add    BYTE PTR [bx+si],al
    7dee:	00 00                	add    BYTE PTR [bx+si],al
    7df0:	00 00                	add    BYTE PTR [bx+si],al
    7df2:	00 00                	add    BYTE PTR [bx+si],al
    7df4:	00 00                	add    BYTE PTR [bx+si],al
    7df6:	00 00                	add    BYTE PTR [bx+si],al
    7df8:	00 00                	add    BYTE PTR [bx+si],al
    7dfa:	00 00                	add    BYTE PTR [bx+si],al
    7dfc:	00 00                	add    BYTE PTR [bx+si],al
    7dfe:	00 00                	add    BYTE PTR [bx+si],al
    7e00:	00 00                	add    BYTE PTR [bx+si],al
    7e02:	00 00                	add    BYTE PTR [bx+si],al
    7e04:	00 00                	add    BYTE PTR [bx+si],al
    7e06:	00 00                	add    BYTE PTR [bx+si],al
    7e08:	00 00                	add    BYTE PTR [bx+si],al
    7e0a:	00 00                	add    BYTE PTR [bx+si],al
    7e0c:	00 00                	add    BYTE PTR [bx+si],al
    7e0e:	00 00                	add    BYTE PTR [bx+si],al
    7e10:	00 00                	add    BYTE PTR [bx+si],al
    7e12:	00 00                	add    BYTE PTR [bx+si],al
    7e14:	00 00                	add    BYTE PTR [bx+si],al
    7e16:	00 00                	add    BYTE PTR [bx+si],al
    7e18:	00 00                	add    BYTE PTR [bx+si],al
    7e1a:	00 00                	add    BYTE PTR [bx+si],al
    7e1c:	00 00                	add    BYTE PTR [bx+si],al
    7e1e:	00 00                	add    BYTE PTR [bx+si],al
    7e20:	00 00                	add    BYTE PTR [bx+si],al
    7e22:	00 00                	add    BYTE PTR [bx+si],al
    7e24:	00 00                	add    BYTE PTR [bx+si],al
    7e26:	00 00                	add    BYTE PTR [bx+si],al
    7e28:	00 00                	add    BYTE PTR [bx+si],al
    7e2a:	00 00                	add    BYTE PTR [bx+si],al
    7e2c:	00 00                	add    BYTE PTR [bx+si],al
    7e2e:	00 00                	add    BYTE PTR [bx+si],al
    7e30:	00 00                	add    BYTE PTR [bx+si],al
    7e32:	00 00                	add    BYTE PTR [bx+si],al
    7e34:	00 00                	add    BYTE PTR [bx+si],al
    7e36:	00 00                	add    BYTE PTR [bx+si],al
    7e38:	00 00                	add    BYTE PTR [bx+si],al
    7e3a:	00 00                	add    BYTE PTR [bx+si],al
    7e3c:	00 00                	add    BYTE PTR [bx+si],al
    7e3e:	00 00                	add    BYTE PTR [bx+si],al
    7e40:	00 00                	add    BYTE PTR [bx+si],al
    7e42:	00 00                	add    BYTE PTR [bx+si],al
    7e44:	00 00                	add    BYTE PTR [bx+si],al
    7e46:	00 00                	add    BYTE PTR [bx+si],al
    7e48:	00 00                	add    BYTE PTR [bx+si],al
    7e4a:	00 00                	add    BYTE PTR [bx+si],al
    7e4c:	00 00                	add    BYTE PTR [bx+si],al
    7e4e:	00 00                	add    BYTE PTR [bx+si],al
    7e50:	00 00                	add    BYTE PTR [bx+si],al
    7e52:	00 00                	add    BYTE PTR [bx+si],al
    7e54:	00 00                	add    BYTE PTR [bx+si],al
    7e56:	00 00                	add    BYTE PTR [bx+si],al
    7e58:	00 00                	add    BYTE PTR [bx+si],al
    7e5a:	00 00                	add    BYTE PTR [bx+si],al
    7e5c:	00 00                	add    BYTE PTR [bx+si],al
    7e5e:	00 00                	add    BYTE PTR [bx+si],al
    7e60:	00 00                	add    BYTE PTR [bx+si],al
    7e62:	00 00                	add    BYTE PTR [bx+si],al
    7e64:	00 00                	add    BYTE PTR [bx+si],al
    7e66:	00 00                	add    BYTE PTR [bx+si],al
    7e68:	00 00                	add    BYTE PTR [bx+si],al
    7e6a:	00 00                	add    BYTE PTR [bx+si],al
    7e6c:	00 00                	add    BYTE PTR [bx+si],al
    7e6e:	00 00                	add    BYTE PTR [bx+si],al
    7e70:	00 00                	add    BYTE PTR [bx+si],al
    7e72:	00 00                	add    BYTE PTR [bx+si],al
    7e74:	00 00                	add    BYTE PTR [bx+si],al
    7e76:	00 00                	add    BYTE PTR [bx+si],al
    7e78:	00 00                	add    BYTE PTR [bx+si],al
    7e7a:	00 00                	add    BYTE PTR [bx+si],al
    7e7c:	00 00                	add    BYTE PTR [bx+si],al
    7e7e:	00 00                	add    BYTE PTR [bx+si],al
    7e80:	00 00                	add    BYTE PTR [bx+si],al
    7e82:	00 00                	add    BYTE PTR [bx+si],al
    7e84:	00 00                	add    BYTE PTR [bx+si],al
    7e86:	00 00                	add    BYTE PTR [bx+si],al
    7e88:	00 00                	add    BYTE PTR [bx+si],al
    7e8a:	00 00                	add    BYTE PTR [bx+si],al
    7e8c:	00 00                	add    BYTE PTR [bx+si],al
    7e8e:	00 00                	add    BYTE PTR [bx+si],al
    7e90:	00 00                	add    BYTE PTR [bx+si],al
    7e92:	00 00                	add    BYTE PTR [bx+si],al
    7e94:	00 00                	add    BYTE PTR [bx+si],al
    7e96:	00 00                	add    BYTE PTR [bx+si],al
    7e98:	00 00                	add    BYTE PTR [bx+si],al
    7e9a:	00 00                	add    BYTE PTR [bx+si],al
    7e9c:	00 00                	add    BYTE PTR [bx+si],al
    7e9e:	00 00                	add    BYTE PTR [bx+si],al
    7ea0:	00 00                	add    BYTE PTR [bx+si],al
    7ea2:	00 00                	add    BYTE PTR [bx+si],al
    7ea4:	00 00                	add    BYTE PTR [bx+si],al
    7ea6:	00 00                	add    BYTE PTR [bx+si],al
    7ea8:	00 00                	add    BYTE PTR [bx+si],al
    7eaa:	00 00                	add    BYTE PTR [bx+si],al
    7eac:	00 00                	add    BYTE PTR [bx+si],al
    7eae:	00 00                	add    BYTE PTR [bx+si],al
    7eb0:	00 00                	add    BYTE PTR [bx+si],al
    7eb2:	00 00                	add    BYTE PTR [bx+si],al
    7eb4:	00 00                	add    BYTE PTR [bx+si],al
    7eb6:	00 00                	add    BYTE PTR [bx+si],al
    7eb8:	00 00                	add    BYTE PTR [bx+si],al
    7eba:	00 00                	add    BYTE PTR [bx+si],al
    7ebc:	00 00                	add    BYTE PTR [bx+si],al
    7ebe:	00 00                	add    BYTE PTR [bx+si],al
    7ec0:	00 00                	add    BYTE PTR [bx+si],al
    7ec2:	00 00                	add    BYTE PTR [bx+si],al
    7ec4:	00 00                	add    BYTE PTR [bx+si],al
    7ec6:	00 00                	add    BYTE PTR [bx+si],al
    7ec8:	00 00                	add    BYTE PTR [bx+si],al
    7eca:	00 00                	add    BYTE PTR [bx+si],al
    7ecc:	00 00                	add    BYTE PTR [bx+si],al
    7ece:	00 00                	add    BYTE PTR [bx+si],al
    7ed0:	00 00                	add    BYTE PTR [bx+si],al
    7ed2:	00 00                	add    BYTE PTR [bx+si],al
    7ed4:	00 00                	add    BYTE PTR [bx+si],al
    7ed6:	00 00                	add    BYTE PTR [bx+si],al
    7ed8:	00 00                	add    BYTE PTR [bx+si],al
    7eda:	00 00                	add    BYTE PTR [bx+si],al
    7edc:	00 00                	add    BYTE PTR [bx+si],al
    7ede:	00 00                	add    BYTE PTR [bx+si],al
    7ee0:	00 00                	add    BYTE PTR [bx+si],al
    7ee2:	00 00                	add    BYTE PTR [bx+si],al
    7ee4:	00 00                	add    BYTE PTR [bx+si],al
    7ee6:	00 00                	add    BYTE PTR [bx+si],al
    7ee8:	00 00                	add    BYTE PTR [bx+si],al
    7eea:	00 00                	add    BYTE PTR [bx+si],al
    7eec:	00 00                	add    BYTE PTR [bx+si],al
    7eee:	00 00                	add    BYTE PTR [bx+si],al
    7ef0:	00 00                	add    BYTE PTR [bx+si],al
    7ef2:	00 00                	add    BYTE PTR [bx+si],al
    7ef4:	00 00                	add    BYTE PTR [bx+si],al
    7ef6:	00 00                	add    BYTE PTR [bx+si],al
    7ef8:	00 00                	add    BYTE PTR [bx+si],al
    7efa:	00 00                	add    BYTE PTR [bx+si],al
    7efc:	00 00                	add    BYTE PTR [bx+si],al
    7efe:	00 00                	add    BYTE PTR [bx+si],al
    7f00:	00 00                	add    BYTE PTR [bx+si],al
    7f02:	00 00                	add    BYTE PTR [bx+si],al
    7f04:	00 00                	add    BYTE PTR [bx+si],al
    7f06:	00 00                	add    BYTE PTR [bx+si],al
    7f08:	00 00                	add    BYTE PTR [bx+si],al
    7f0a:	00 00                	add    BYTE PTR [bx+si],al
    7f0c:	00 00                	add    BYTE PTR [bx+si],al
    7f0e:	00 00                	add    BYTE PTR [bx+si],al
    7f10:	00 00                	add    BYTE PTR [bx+si],al
    7f12:	00 00                	add    BYTE PTR [bx+si],al
    7f14:	00 00                	add    BYTE PTR [bx+si],al
    7f16:	00 00                	add    BYTE PTR [bx+si],al
    7f18:	00 00                	add    BYTE PTR [bx+si],al
    7f1a:	00 00                	add    BYTE PTR [bx+si],al
    7f1c:	00 00                	add    BYTE PTR [bx+si],al
    7f1e:	00 00                	add    BYTE PTR [bx+si],al
    7f20:	00 00                	add    BYTE PTR [bx+si],al
    7f22:	00 00                	add    BYTE PTR [bx+si],al
    7f24:	00 00                	add    BYTE PTR [bx+si],al
    7f26:	00 00                	add    BYTE PTR [bx+si],al
    7f28:	00 00                	add    BYTE PTR [bx+si],al
    7f2a:	00 00                	add    BYTE PTR [bx+si],al
    7f2c:	00 00                	add    BYTE PTR [bx+si],al
    7f2e:	00 00                	add    BYTE PTR [bx+si],al
    7f30:	00 00                	add    BYTE PTR [bx+si],al
    7f32:	00 00                	add    BYTE PTR [bx+si],al
    7f34:	00 00                	add    BYTE PTR [bx+si],al
    7f36:	00 00                	add    BYTE PTR [bx+si],al
    7f38:	00 00                	add    BYTE PTR [bx+si],al
    7f3a:	00 00                	add    BYTE PTR [bx+si],al
    7f3c:	00 00                	add    BYTE PTR [bx+si],al
    7f3e:	00 00                	add    BYTE PTR [bx+si],al
    7f40:	00 00                	add    BYTE PTR [bx+si],al
    7f42:	00 00                	add    BYTE PTR [bx+si],al
    7f44:	00 00                	add    BYTE PTR [bx+si],al
    7f46:	00 00                	add    BYTE PTR [bx+si],al
    7f48:	00 00                	add    BYTE PTR [bx+si],al
    7f4a:	00 00                	add    BYTE PTR [bx+si],al
    7f4c:	00 00                	add    BYTE PTR [bx+si],al
    7f4e:	00 00                	add    BYTE PTR [bx+si],al
    7f50:	00 00                	add    BYTE PTR [bx+si],al
    7f52:	00 00                	add    BYTE PTR [bx+si],al
    7f54:	00 00                	add    BYTE PTR [bx+si],al
    7f56:	00 00                	add    BYTE PTR [bx+si],al
    7f58:	00 00                	add    BYTE PTR [bx+si],al
    7f5a:	00 00                	add    BYTE PTR [bx+si],al
    7f5c:	00 00                	add    BYTE PTR [bx+si],al
    7f5e:	00 00                	add    BYTE PTR [bx+si],al
    7f60:	00 00                	add    BYTE PTR [bx+si],al
    7f62:	00 00                	add    BYTE PTR [bx+si],al
    7f64:	00 00                	add    BYTE PTR [bx+si],al
    7f66:	00 00                	add    BYTE PTR [bx+si],al
    7f68:	00 00                	add    BYTE PTR [bx+si],al
    7f6a:	00 00                	add    BYTE PTR [bx+si],al
    7f6c:	00 00                	add    BYTE PTR [bx+si],al
    7f6e:	00 00                	add    BYTE PTR [bx+si],al
    7f70:	00 00                	add    BYTE PTR [bx+si],al
    7f72:	00 00                	add    BYTE PTR [bx+si],al
    7f74:	00 00                	add    BYTE PTR [bx+si],al
    7f76:	00 00                	add    BYTE PTR [bx+si],al
    7f78:	00 00                	add    BYTE PTR [bx+si],al
    7f7a:	00 00                	add    BYTE PTR [bx+si],al
    7f7c:	00 00                	add    BYTE PTR [bx+si],al
    7f7e:	00 00                	add    BYTE PTR [bx+si],al
    7f80:	00 00                	add    BYTE PTR [bx+si],al
    7f82:	00 00                	add    BYTE PTR [bx+si],al
    7f84:	00 00                	add    BYTE PTR [bx+si],al
    7f86:	00 00                	add    BYTE PTR [bx+si],al
    7f88:	00 00                	add    BYTE PTR [bx+si],al
    7f8a:	00 00                	add    BYTE PTR [bx+si],al
    7f8c:	00 00                	add    BYTE PTR [bx+si],al
    7f8e:	00 00                	add    BYTE PTR [bx+si],al
    7f90:	00 00                	add    BYTE PTR [bx+si],al
    7f92:	00 00                	add    BYTE PTR [bx+si],al
    7f94:	00 00                	add    BYTE PTR [bx+si],al
    7f96:	00 00                	add    BYTE PTR [bx+si],al
    7f98:	00 00                	add    BYTE PTR [bx+si],al
    7f9a:	00 00                	add    BYTE PTR [bx+si],al
    7f9c:	00 00                	add    BYTE PTR [bx+si],al
    7f9e:	00 00                	add    BYTE PTR [bx+si],al
    7fa0:	00 00                	add    BYTE PTR [bx+si],al
    7fa2:	00 00                	add    BYTE PTR [bx+si],al
    7fa4:	00 00                	add    BYTE PTR [bx+si],al
    7fa6:	00 00                	add    BYTE PTR [bx+si],al
    7fa8:	00 00                	add    BYTE PTR [bx+si],al
    7faa:	00 00                	add    BYTE PTR [bx+si],al
    7fac:	00 00                	add    BYTE PTR [bx+si],al
    7fae:	00 00                	add    BYTE PTR [bx+si],al
    7fb0:	00 00                	add    BYTE PTR [bx+si],al
    7fb2:	00 00                	add    BYTE PTR [bx+si],al
    7fb4:	00 00                	add    BYTE PTR [bx+si],al
    7fb6:	00 00                	add    BYTE PTR [bx+si],al
    7fb8:	00 00                	add    BYTE PTR [bx+si],al
    7fba:	00 00                	add    BYTE PTR [bx+si],al
    7fbc:	00 00                	add    BYTE PTR [bx+si],al
    7fbe:	00 00                	add    BYTE PTR [bx+si],al
    7fc0:	00 00                	add    BYTE PTR [bx+si],al
    7fc2:	00 00                	add    BYTE PTR [bx+si],al
    7fc4:	00 00                	add    BYTE PTR [bx+si],al
    7fc6:	00 00                	add    BYTE PTR [bx+si],al
    7fc8:	00 00                	add    BYTE PTR [bx+si],al
    7fca:	00 00                	add    BYTE PTR [bx+si],al
    7fcc:	00 00                	add    BYTE PTR [bx+si],al
    7fce:	00 00                	add    BYTE PTR [bx+si],al
    7fd0:	00 00                	add    BYTE PTR [bx+si],al
    7fd2:	00 00                	add    BYTE PTR [bx+si],al
    7fd4:	00 00                	add    BYTE PTR [bx+si],al
    7fd6:	00 00                	add    BYTE PTR [bx+si],al
    7fd8:	00 00                	add    BYTE PTR [bx+si],al
    7fda:	00 00                	add    BYTE PTR [bx+si],al
    7fdc:	00 00                	add    BYTE PTR [bx+si],al
    7fde:	00 00                	add    BYTE PTR [bx+si],al
    7fe0:	00 00                	add    BYTE PTR [bx+si],al
    7fe2:	00 00                	add    BYTE PTR [bx+si],al
    7fe4:	00 00                	add    BYTE PTR [bx+si],al
    7fe6:	00 00                	add    BYTE PTR [bx+si],al
    7fe8:	00 00                	add    BYTE PTR [bx+si],al
    7fea:	00 00                	add    BYTE PTR [bx+si],al
    7fec:	00 00                	add    BYTE PTR [bx+si],al
    7fee:	00 00                	add    BYTE PTR [bx+si],al
    7ff0:	00 00                	add    BYTE PTR [bx+si],al
    7ff2:	00 00                	add    BYTE PTR [bx+si],al
    7ff4:	00 00                	add    BYTE PTR [bx+si],al
    7ff6:	00 00                	add    BYTE PTR [bx+si],al
    7ff8:	00 00                	add    BYTE PTR [bx+si],al
    7ffa:	00 00                	add    BYTE PTR [bx+si],al
    7ffc:	00 00                	add    BYTE PTR [bx+si],al
    7ffe:	00 00                	add    BYTE PTR [bx+si],al
    8000:	00 00                	add    BYTE PTR [bx+si],al
    8002:	00 00                	add    BYTE PTR [bx+si],al
    8004:	00 00                	add    BYTE PTR [bx+si],al
    8006:	00 00                	add    BYTE PTR [bx+si],al
    8008:	00 00                	add    BYTE PTR [bx+si],al
    800a:	00 00                	add    BYTE PTR [bx+si],al
    800c:	00 00                	add    BYTE PTR [bx+si],al
    800e:	00 00                	add    BYTE PTR [bx+si],al
    8010:	00 00                	add    BYTE PTR [bx+si],al
    8012:	00 00                	add    BYTE PTR [bx+si],al
    8014:	00 00                	add    BYTE PTR [bx+si],al
    8016:	00 00                	add    BYTE PTR [bx+si],al
    8018:	00 00                	add    BYTE PTR [bx+si],al
    801a:	00 00                	add    BYTE PTR [bx+si],al
    801c:	00 00                	add    BYTE PTR [bx+si],al
    801e:	00 00                	add    BYTE PTR [bx+si],al
    8020:	00 00                	add    BYTE PTR [bx+si],al
    8022:	00 00                	add    BYTE PTR [bx+si],al
    8024:	00 00                	add    BYTE PTR [bx+si],al
    8026:	00 00                	add    BYTE PTR [bx+si],al
    8028:	00 00                	add    BYTE PTR [bx+si],al
    802a:	00 00                	add    BYTE PTR [bx+si],al
    802c:	00 00                	add    BYTE PTR [bx+si],al
    802e:	00 00                	add    BYTE PTR [bx+si],al
    8030:	00 00                	add    BYTE PTR [bx+si],al
    8032:	00 00                	add    BYTE PTR [bx+si],al
    8034:	00 00                	add    BYTE PTR [bx+si],al
    8036:	00 00                	add    BYTE PTR [bx+si],al
    8038:	00 00                	add    BYTE PTR [bx+si],al
    803a:	00 00                	add    BYTE PTR [bx+si],al
    803c:	00 00                	add    BYTE PTR [bx+si],al
    803e:	00 00                	add    BYTE PTR [bx+si],al
    8040:	00 00                	add    BYTE PTR [bx+si],al
    8042:	00 00                	add    BYTE PTR [bx+si],al
    8044:	00 00                	add    BYTE PTR [bx+si],al
    8046:	00 00                	add    BYTE PTR [bx+si],al
    8048:	00 00                	add    BYTE PTR [bx+si],al
    804a:	00 00                	add    BYTE PTR [bx+si],al
    804c:	00 00                	add    BYTE PTR [bx+si],al
    804e:	00 00                	add    BYTE PTR [bx+si],al
    8050:	00 00                	add    BYTE PTR [bx+si],al
    8052:	00 00                	add    BYTE PTR [bx+si],al
    8054:	00 00                	add    BYTE PTR [bx+si],al
    8056:	00 00                	add    BYTE PTR [bx+si],al
    8058:	00 00                	add    BYTE PTR [bx+si],al
    805a:	00 00                	add    BYTE PTR [bx+si],al
    805c:	00 00                	add    BYTE PTR [bx+si],al
    805e:	00 00                	add    BYTE PTR [bx+si],al
    8060:	00 00                	add    BYTE PTR [bx+si],al
    8062:	00 00                	add    BYTE PTR [bx+si],al
    8064:	00 00                	add    BYTE PTR [bx+si],al
    8066:	00 00                	add    BYTE PTR [bx+si],al
    8068:	00 00                	add    BYTE PTR [bx+si],al
    806a:	00 00                	add    BYTE PTR [bx+si],al
    806c:	00 00                	add    BYTE PTR [bx+si],al
    806e:	00 00                	add    BYTE PTR [bx+si],al
    8070:	00 00                	add    BYTE PTR [bx+si],al
    8072:	00 00                	add    BYTE PTR [bx+si],al
    8074:	00 00                	add    BYTE PTR [bx+si],al
    8076:	00 00                	add    BYTE PTR [bx+si],al
    8078:	00 00                	add    BYTE PTR [bx+si],al
    807a:	00 00                	add    BYTE PTR [bx+si],al
    807c:	00 00                	add    BYTE PTR [bx+si],al
    807e:	00 00                	add    BYTE PTR [bx+si],al
    8080:	00 00                	add    BYTE PTR [bx+si],al
    8082:	00 00                	add    BYTE PTR [bx+si],al
    8084:	00 00                	add    BYTE PTR [bx+si],al
    8086:	00 00                	add    BYTE PTR [bx+si],al
    8088:	00 00                	add    BYTE PTR [bx+si],al
    808a:	00 00                	add    BYTE PTR [bx+si],al
    808c:	00 00                	add    BYTE PTR [bx+si],al
    808e:	00 00                	add    BYTE PTR [bx+si],al
    8090:	00 00                	add    BYTE PTR [bx+si],al
    8092:	00 00                	add    BYTE PTR [bx+si],al
    8094:	00 00                	add    BYTE PTR [bx+si],al
    8096:	00 00                	add    BYTE PTR [bx+si],al
    8098:	00 00                	add    BYTE PTR [bx+si],al
    809a:	00 00                	add    BYTE PTR [bx+si],al
    809c:	00 00                	add    BYTE PTR [bx+si],al
    809e:	00 00                	add    BYTE PTR [bx+si],al
    80a0:	00 00                	add    BYTE PTR [bx+si],al
    80a2:	00 00                	add    BYTE PTR [bx+si],al
    80a4:	00 00                	add    BYTE PTR [bx+si],al
    80a6:	00 00                	add    BYTE PTR [bx+si],al
    80a8:	00 00                	add    BYTE PTR [bx+si],al
    80aa:	00 00                	add    BYTE PTR [bx+si],al
    80ac:	00 00                	add    BYTE PTR [bx+si],al
    80ae:	00 00                	add    BYTE PTR [bx+si],al
    80b0:	00 00                	add    BYTE PTR [bx+si],al
    80b2:	00 00                	add    BYTE PTR [bx+si],al
    80b4:	00 00                	add    BYTE PTR [bx+si],al
    80b6:	00 00                	add    BYTE PTR [bx+si],al
    80b8:	00 00                	add    BYTE PTR [bx+si],al
    80ba:	00 00                	add    BYTE PTR [bx+si],al
    80bc:	00 00                	add    BYTE PTR [bx+si],al
    80be:	00 00                	add    BYTE PTR [bx+si],al
    80c0:	00 00                	add    BYTE PTR [bx+si],al
    80c2:	00 00                	add    BYTE PTR [bx+si],al
    80c4:	00 00                	add    BYTE PTR [bx+si],al
    80c6:	00 00                	add    BYTE PTR [bx+si],al
    80c8:	00 00                	add    BYTE PTR [bx+si],al
    80ca:	00 00                	add    BYTE PTR [bx+si],al
    80cc:	00 00                	add    BYTE PTR [bx+si],al
    80ce:	00 00                	add    BYTE PTR [bx+si],al
    80d0:	00 00                	add    BYTE PTR [bx+si],al
    80d2:	00 00                	add    BYTE PTR [bx+si],al
    80d4:	00 00                	add    BYTE PTR [bx+si],al
    80d6:	00 00                	add    BYTE PTR [bx+si],al
    80d8:	00 00                	add    BYTE PTR [bx+si],al
    80da:	00 00                	add    BYTE PTR [bx+si],al
    80dc:	00 00                	add    BYTE PTR [bx+si],al
    80de:	00 00                	add    BYTE PTR [bx+si],al
    80e0:	00 00                	add    BYTE PTR [bx+si],al
    80e2:	00 00                	add    BYTE PTR [bx+si],al
    80e4:	00 00                	add    BYTE PTR [bx+si],al
    80e6:	00 00                	add    BYTE PTR [bx+si],al
    80e8:	00 00                	add    BYTE PTR [bx+si],al
    80ea:	00 00                	add    BYTE PTR [bx+si],al
    80ec:	00 00                	add    BYTE PTR [bx+si],al
    80ee:	00 00                	add    BYTE PTR [bx+si],al
    80f0:	00 00                	add    BYTE PTR [bx+si],al
    80f2:	00 00                	add    BYTE PTR [bx+si],al
    80f4:	00 00                	add    BYTE PTR [bx+si],al
    80f6:	00 00                	add    BYTE PTR [bx+si],al
    80f8:	00 00                	add    BYTE PTR [bx+si],al
    80fa:	00 00                	add    BYTE PTR [bx+si],al
    80fc:	00 00                	add    BYTE PTR [bx+si],al
    80fe:	00 00                	add    BYTE PTR [bx+si],al
    8100:	00 00                	add    BYTE PTR [bx+si],al
    8102:	00 00                	add    BYTE PTR [bx+si],al
    8104:	00 00                	add    BYTE PTR [bx+si],al
    8106:	00 00                	add    BYTE PTR [bx+si],al
    8108:	00 00                	add    BYTE PTR [bx+si],al
    810a:	00 00                	add    BYTE PTR [bx+si],al
    810c:	00 00                	add    BYTE PTR [bx+si],al
    810e:	00 00                	add    BYTE PTR [bx+si],al
    8110:	00 00                	add    BYTE PTR [bx+si],al
    8112:	00 00                	add    BYTE PTR [bx+si],al
    8114:	00 00                	add    BYTE PTR [bx+si],al
    8116:	00 00                	add    BYTE PTR [bx+si],al
    8118:	00 00                	add    BYTE PTR [bx+si],al
    811a:	00 00                	add    BYTE PTR [bx+si],al
    811c:	00 00                	add    BYTE PTR [bx+si],al
    811e:	00 00                	add    BYTE PTR [bx+si],al
    8120:	00 00                	add    BYTE PTR [bx+si],al
    8122:	00 00                	add    BYTE PTR [bx+si],al
    8124:	00 00                	add    BYTE PTR [bx+si],al
    8126:	00 00                	add    BYTE PTR [bx+si],al
    8128:	00 00                	add    BYTE PTR [bx+si],al
    812a:	00 00                	add    BYTE PTR [bx+si],al
    812c:	00 00                	add    BYTE PTR [bx+si],al
    812e:	00 00                	add    BYTE PTR [bx+si],al
    8130:	00 00                	add    BYTE PTR [bx+si],al
    8132:	00 00                	add    BYTE PTR [bx+si],al
    8134:	00 00                	add    BYTE PTR [bx+si],al
    8136:	00 00                	add    BYTE PTR [bx+si],al
    8138:	00 00                	add    BYTE PTR [bx+si],al
    813a:	00 00                	add    BYTE PTR [bx+si],al
    813c:	00 00                	add    BYTE PTR [bx+si],al
    813e:	00 00                	add    BYTE PTR [bx+si],al
    8140:	00 00                	add    BYTE PTR [bx+si],al
    8142:	00 00                	add    BYTE PTR [bx+si],al
    8144:	00 00                	add    BYTE PTR [bx+si],al
    8146:	00 00                	add    BYTE PTR [bx+si],al
    8148:	00 00                	add    BYTE PTR [bx+si],al
    814a:	00 00                	add    BYTE PTR [bx+si],al
    814c:	00 00                	add    BYTE PTR [bx+si],al
    814e:	00 00                	add    BYTE PTR [bx+si],al
    8150:	00 00                	add    BYTE PTR [bx+si],al
    8152:	00 00                	add    BYTE PTR [bx+si],al
    8154:	00 00                	add    BYTE PTR [bx+si],al
    8156:	00 00                	add    BYTE PTR [bx+si],al
    8158:	00 00                	add    BYTE PTR [bx+si],al
    815a:	00 00                	add    BYTE PTR [bx+si],al
    815c:	00 00                	add    BYTE PTR [bx+si],al
    815e:	00 00                	add    BYTE PTR [bx+si],al
    8160:	00 00                	add    BYTE PTR [bx+si],al
    8162:	00 00                	add    BYTE PTR [bx+si],al
    8164:	00 00                	add    BYTE PTR [bx+si],al
    8166:	00 00                	add    BYTE PTR [bx+si],al
    8168:	00 00                	add    BYTE PTR [bx+si],al
    816a:	00 00                	add    BYTE PTR [bx+si],al
    816c:	00 00                	add    BYTE PTR [bx+si],al
    816e:	00 00                	add    BYTE PTR [bx+si],al
    8170:	00 00                	add    BYTE PTR [bx+si],al
    8172:	00 00                	add    BYTE PTR [bx+si],al
    8174:	00 00                	add    BYTE PTR [bx+si],al
    8176:	00 00                	add    BYTE PTR [bx+si],al
    8178:	00 00                	add    BYTE PTR [bx+si],al
    817a:	00 00                	add    BYTE PTR [bx+si],al
    817c:	00 00                	add    BYTE PTR [bx+si],al
    817e:	00 00                	add    BYTE PTR [bx+si],al
    8180:	00 00                	add    BYTE PTR [bx+si],al
    8182:	00 00                	add    BYTE PTR [bx+si],al
    8184:	00 00                	add    BYTE PTR [bx+si],al
    8186:	00 00                	add    BYTE PTR [bx+si],al
    8188:	00 00                	add    BYTE PTR [bx+si],al
    818a:	00 00                	add    BYTE PTR [bx+si],al
    818c:	00 00                	add    BYTE PTR [bx+si],al
    818e:	00 00                	add    BYTE PTR [bx+si],al
    8190:	00 00                	add    BYTE PTR [bx+si],al
    8192:	00 00                	add    BYTE PTR [bx+si],al
    8194:	00 00                	add    BYTE PTR [bx+si],al
    8196:	00 00                	add    BYTE PTR [bx+si],al
    8198:	00 00                	add    BYTE PTR [bx+si],al
    819a:	00 00                	add    BYTE PTR [bx+si],al
    819c:	00 00                	add    BYTE PTR [bx+si],al
    819e:	00 00                	add    BYTE PTR [bx+si],al
    81a0:	00 00                	add    BYTE PTR [bx+si],al
    81a2:	00 00                	add    BYTE PTR [bx+si],al
    81a4:	00 00                	add    BYTE PTR [bx+si],al
    81a6:	00 00                	add    BYTE PTR [bx+si],al
    81a8:	00 00                	add    BYTE PTR [bx+si],al
    81aa:	00 00                	add    BYTE PTR [bx+si],al
    81ac:	00 00                	add    BYTE PTR [bx+si],al
    81ae:	00 00                	add    BYTE PTR [bx+si],al
    81b0:	00 00                	add    BYTE PTR [bx+si],al
    81b2:	00 00                	add    BYTE PTR [bx+si],al
    81b4:	00 00                	add    BYTE PTR [bx+si],al
    81b6:	00 00                	add    BYTE PTR [bx+si],al
    81b8:	00 00                	add    BYTE PTR [bx+si],al
    81ba:	00 00                	add    BYTE PTR [bx+si],al
    81bc:	00 00                	add    BYTE PTR [bx+si],al
    81be:	00 00                	add    BYTE PTR [bx+si],al
    81c0:	00 00                	add    BYTE PTR [bx+si],al
    81c2:	00 00                	add    BYTE PTR [bx+si],al
    81c4:	00 00                	add    BYTE PTR [bx+si],al
    81c6:	00 00                	add    BYTE PTR [bx+si],al
    81c8:	00 00                	add    BYTE PTR [bx+si],al
    81ca:	00 00                	add    BYTE PTR [bx+si],al
    81cc:	00 00                	add    BYTE PTR [bx+si],al
    81ce:	00 00                	add    BYTE PTR [bx+si],al
    81d0:	00 00                	add    BYTE PTR [bx+si],al
    81d2:	00 00                	add    BYTE PTR [bx+si],al
    81d4:	00 00                	add    BYTE PTR [bx+si],al
    81d6:	00 00                	add    BYTE PTR [bx+si],al
    81d8:	00 00                	add    BYTE PTR [bx+si],al
    81da:	00 00                	add    BYTE PTR [bx+si],al
    81dc:	00 00                	add    BYTE PTR [bx+si],al
    81de:	00 00                	add    BYTE PTR [bx+si],al
    81e0:	00 00                	add    BYTE PTR [bx+si],al
    81e2:	00 00                	add    BYTE PTR [bx+si],al
    81e4:	00 00                	add    BYTE PTR [bx+si],al
    81e6:	00 00                	add    BYTE PTR [bx+si],al
    81e8:	00 00                	add    BYTE PTR [bx+si],al
    81ea:	00 00                	add    BYTE PTR [bx+si],al
    81ec:	00 00                	add    BYTE PTR [bx+si],al
    81ee:	00 00                	add    BYTE PTR [bx+si],al
    81f0:	00 00                	add    BYTE PTR [bx+si],al
    81f2:	00 00                	add    BYTE PTR [bx+si],al
    81f4:	00 00                	add    BYTE PTR [bx+si],al
    81f6:	00 00                	add    BYTE PTR [bx+si],al
    81f8:	00 00                	add    BYTE PTR [bx+si],al
    81fa:	00 00                	add    BYTE PTR [bx+si],al
    81fc:	00 00                	add    BYTE PTR [bx+si],al
    81fe:	00 00                	add    BYTE PTR [bx+si],al
    8200:	00 00                	add    BYTE PTR [bx+si],al
    8202:	00 00                	add    BYTE PTR [bx+si],al
    8204:	00 00                	add    BYTE PTR [bx+si],al
    8206:	00 00                	add    BYTE PTR [bx+si],al
    8208:	00 00                	add    BYTE PTR [bx+si],al
    820a:	00 00                	add    BYTE PTR [bx+si],al
    820c:	00 00                	add    BYTE PTR [bx+si],al
    820e:	00 00                	add    BYTE PTR [bx+si],al
    8210:	00 00                	add    BYTE PTR [bx+si],al
    8212:	00 00                	add    BYTE PTR [bx+si],al
    8214:	00 00                	add    BYTE PTR [bx+si],al
    8216:	00 00                	add    BYTE PTR [bx+si],al
    8218:	00 00                	add    BYTE PTR [bx+si],al
    821a:	00 00                	add    BYTE PTR [bx+si],al
    821c:	00 00                	add    BYTE PTR [bx+si],al
    821e:	00 00                	add    BYTE PTR [bx+si],al
    8220:	00 00                	add    BYTE PTR [bx+si],al
    8222:	00 00                	add    BYTE PTR [bx+si],al
    8224:	00 00                	add    BYTE PTR [bx+si],al
    8226:	00 00                	add    BYTE PTR [bx+si],al
    8228:	00 00                	add    BYTE PTR [bx+si],al
    822a:	00 00                	add    BYTE PTR [bx+si],al
    822c:	00 00                	add    BYTE PTR [bx+si],al
    822e:	00 00                	add    BYTE PTR [bx+si],al
    8230:	00 00                	add    BYTE PTR [bx+si],al
    8232:	00 00                	add    BYTE PTR [bx+si],al
    8234:	00 00                	add    BYTE PTR [bx+si],al
    8236:	00 00                	add    BYTE PTR [bx+si],al
    8238:	00 00                	add    BYTE PTR [bx+si],al
    823a:	00 00                	add    BYTE PTR [bx+si],al
    823c:	00 00                	add    BYTE PTR [bx+si],al
    823e:	00 00                	add    BYTE PTR [bx+si],al
    8240:	00 00                	add    BYTE PTR [bx+si],al
    8242:	00 00                	add    BYTE PTR [bx+si],al
    8244:	00 00                	add    BYTE PTR [bx+si],al
    8246:	00 00                	add    BYTE PTR [bx+si],al
    8248:	00 00                	add    BYTE PTR [bx+si],al
    824a:	00 00                	add    BYTE PTR [bx+si],al
    824c:	00 00                	add    BYTE PTR [bx+si],al
    824e:	00 00                	add    BYTE PTR [bx+si],al
    8250:	00 00                	add    BYTE PTR [bx+si],al
    8252:	00 00                	add    BYTE PTR [bx+si],al
    8254:	00 00                	add    BYTE PTR [bx+si],al
    8256:	00 00                	add    BYTE PTR [bx+si],al
    8258:	00 00                	add    BYTE PTR [bx+si],al
    825a:	00 00                	add    BYTE PTR [bx+si],al
    825c:	00 00                	add    BYTE PTR [bx+si],al
    825e:	00 00                	add    BYTE PTR [bx+si],al
    8260:	00 00                	add    BYTE PTR [bx+si],al
    8262:	00 00                	add    BYTE PTR [bx+si],al
    8264:	00 00                	add    BYTE PTR [bx+si],al
    8266:	00 00                	add    BYTE PTR [bx+si],al
    8268:	00 00                	add    BYTE PTR [bx+si],al
    826a:	00 00                	add    BYTE PTR [bx+si],al
    826c:	00 00                	add    BYTE PTR [bx+si],al
    826e:	00 00                	add    BYTE PTR [bx+si],al
    8270:	00 00                	add    BYTE PTR [bx+si],al
    8272:	00 00                	add    BYTE PTR [bx+si],al
    8274:	00 00                	add    BYTE PTR [bx+si],al
    8276:	00 00                	add    BYTE PTR [bx+si],al
    8278:	00 00                	add    BYTE PTR [bx+si],al
    827a:	00 00                	add    BYTE PTR [bx+si],al
    827c:	00 00                	add    BYTE PTR [bx+si],al
    827e:	00 00                	add    BYTE PTR [bx+si],al
    8280:	00 00                	add    BYTE PTR [bx+si],al
    8282:	00 00                	add    BYTE PTR [bx+si],al
    8284:	00 00                	add    BYTE PTR [bx+si],al
    8286:	00 00                	add    BYTE PTR [bx+si],al
    8288:	00 00                	add    BYTE PTR [bx+si],al
    828a:	00 00                	add    BYTE PTR [bx+si],al
    828c:	00 00                	add    BYTE PTR [bx+si],al
    828e:	00 00                	add    BYTE PTR [bx+si],al
    8290:	00 00                	add    BYTE PTR [bx+si],al
    8292:	00 00                	add    BYTE PTR [bx+si],al
    8294:	00 00                	add    BYTE PTR [bx+si],al
    8296:	00 00                	add    BYTE PTR [bx+si],al
    8298:	00 00                	add    BYTE PTR [bx+si],al
    829a:	00 00                	add    BYTE PTR [bx+si],al
    829c:	00 00                	add    BYTE PTR [bx+si],al
    829e:	00 00                	add    BYTE PTR [bx+si],al
    82a0:	00 00                	add    BYTE PTR [bx+si],al
    82a2:	00 00                	add    BYTE PTR [bx+si],al
    82a4:	00 00                	add    BYTE PTR [bx+si],al
    82a6:	00 00                	add    BYTE PTR [bx+si],al
    82a8:	00 00                	add    BYTE PTR [bx+si],al
    82aa:	00 00                	add    BYTE PTR [bx+si],al
    82ac:	00 00                	add    BYTE PTR [bx+si],al
    82ae:	00 00                	add    BYTE PTR [bx+si],al
    82b0:	00 00                	add    BYTE PTR [bx+si],al
    82b2:	00 00                	add    BYTE PTR [bx+si],al
    82b4:	00 00                	add    BYTE PTR [bx+si],al
    82b6:	00 00                	add    BYTE PTR [bx+si],al
    82b8:	00 00                	add    BYTE PTR [bx+si],al
    82ba:	00 00                	add    BYTE PTR [bx+si],al
    82bc:	00 00                	add    BYTE PTR [bx+si],al
    82be:	00 00                	add    BYTE PTR [bx+si],al
    82c0:	00 00                	add    BYTE PTR [bx+si],al
    82c2:	00 00                	add    BYTE PTR [bx+si],al
    82c4:	00 00                	add    BYTE PTR [bx+si],al
    82c6:	00 00                	add    BYTE PTR [bx+si],al
    82c8:	00 00                	add    BYTE PTR [bx+si],al
    82ca:	00 00                	add    BYTE PTR [bx+si],al
    82cc:	00 00                	add    BYTE PTR [bx+si],al
    82ce:	00 00                	add    BYTE PTR [bx+si],al
    82d0:	00 00                	add    BYTE PTR [bx+si],al
    82d2:	00 00                	add    BYTE PTR [bx+si],al
    82d4:	00 00                	add    BYTE PTR [bx+si],al
    82d6:	00 00                	add    BYTE PTR [bx+si],al
    82d8:	00 00                	add    BYTE PTR [bx+si],al
    82da:	00 00                	add    BYTE PTR [bx+si],al
    82dc:	00 00                	add    BYTE PTR [bx+si],al
    82de:	00 00                	add    BYTE PTR [bx+si],al
    82e0:	00 00                	add    BYTE PTR [bx+si],al
    82e2:	00 00                	add    BYTE PTR [bx+si],al
    82e4:	00 00                	add    BYTE PTR [bx+si],al
    82e6:	00 00                	add    BYTE PTR [bx+si],al
    82e8:	00 00                	add    BYTE PTR [bx+si],al
    82ea:	00 00                	add    BYTE PTR [bx+si],al
    82ec:	00 00                	add    BYTE PTR [bx+si],al
    82ee:	00 00                	add    BYTE PTR [bx+si],al
    82f0:	00 00                	add    BYTE PTR [bx+si],al
    82f2:	00 00                	add    BYTE PTR [bx+si],al
    82f4:	00 00                	add    BYTE PTR [bx+si],al
    82f6:	00 00                	add    BYTE PTR [bx+si],al
    82f8:	00 00                	add    BYTE PTR [bx+si],al
    82fa:	00 00                	add    BYTE PTR [bx+si],al
    82fc:	00 00                	add    BYTE PTR [bx+si],al
    82fe:	00 00                	add    BYTE PTR [bx+si],al
    8300:	00 00                	add    BYTE PTR [bx+si],al
    8302:	00 00                	add    BYTE PTR [bx+si],al
    8304:	00 00                	add    BYTE PTR [bx+si],al
    8306:	00 00                	add    BYTE PTR [bx+si],al
    8308:	00 00                	add    BYTE PTR [bx+si],al
    830a:	00 00                	add    BYTE PTR [bx+si],al
    830c:	00 00                	add    BYTE PTR [bx+si],al
    830e:	00 00                	add    BYTE PTR [bx+si],al
    8310:	00 00                	add    BYTE PTR [bx+si],al
    8312:	00 00                	add    BYTE PTR [bx+si],al
    8314:	00 00                	add    BYTE PTR [bx+si],al
    8316:	00 00                	add    BYTE PTR [bx+si],al
    8318:	00 00                	add    BYTE PTR [bx+si],al
    831a:	00 00                	add    BYTE PTR [bx+si],al
    831c:	00 00                	add    BYTE PTR [bx+si],al
    831e:	00 00                	add    BYTE PTR [bx+si],al
    8320:	00 00                	add    BYTE PTR [bx+si],al
    8322:	00 00                	add    BYTE PTR [bx+si],al
    8324:	00 00                	add    BYTE PTR [bx+si],al
    8326:	00 00                	add    BYTE PTR [bx+si],al
    8328:	00 00                	add    BYTE PTR [bx+si],al
    832a:	00 00                	add    BYTE PTR [bx+si],al
    832c:	00 00                	add    BYTE PTR [bx+si],al
    832e:	00 00                	add    BYTE PTR [bx+si],al
    8330:	00 00                	add    BYTE PTR [bx+si],al
    8332:	00 00                	add    BYTE PTR [bx+si],al
    8334:	00 00                	add    BYTE PTR [bx+si],al
    8336:	00 00                	add    BYTE PTR [bx+si],al
    8338:	00 00                	add    BYTE PTR [bx+si],al
    833a:	00 00                	add    BYTE PTR [bx+si],al
    833c:	00 00                	add    BYTE PTR [bx+si],al
    833e:	00 00                	add    BYTE PTR [bx+si],al
    8340:	00 00                	add    BYTE PTR [bx+si],al
    8342:	00 00                	add    BYTE PTR [bx+si],al
    8344:	00 00                	add    BYTE PTR [bx+si],al
    8346:	00 00                	add    BYTE PTR [bx+si],al
    8348:	00 00                	add    BYTE PTR [bx+si],al
    834a:	00 00                	add    BYTE PTR [bx+si],al
    834c:	00 00                	add    BYTE PTR [bx+si],al
    834e:	00 00                	add    BYTE PTR [bx+si],al
    8350:	00 00                	add    BYTE PTR [bx+si],al
    8352:	00 00                	add    BYTE PTR [bx+si],al
    8354:	00 00                	add    BYTE PTR [bx+si],al
    8356:	00 00                	add    BYTE PTR [bx+si],al
    8358:	00 00                	add    BYTE PTR [bx+si],al
    835a:	00 00                	add    BYTE PTR [bx+si],al
    835c:	00 00                	add    BYTE PTR [bx+si],al
    835e:	00 00                	add    BYTE PTR [bx+si],al
    8360:	00 00                	add    BYTE PTR [bx+si],al
    8362:	00 00                	add    BYTE PTR [bx+si],al
    8364:	00 00                	add    BYTE PTR [bx+si],al
    8366:	00 00                	add    BYTE PTR [bx+si],al
    8368:	00 00                	add    BYTE PTR [bx+si],al
    836a:	00 00                	add    BYTE PTR [bx+si],al
    836c:	00 00                	add    BYTE PTR [bx+si],al
    836e:	00 00                	add    BYTE PTR [bx+si],al
    8370:	00 00                	add    BYTE PTR [bx+si],al
    8372:	00 00                	add    BYTE PTR [bx+si],al
    8374:	00 00                	add    BYTE PTR [bx+si],al
    8376:	00 00                	add    BYTE PTR [bx+si],al
    8378:	00 00                	add    BYTE PTR [bx+si],al
    837a:	00 00                	add    BYTE PTR [bx+si],al
    837c:	00 00                	add    BYTE PTR [bx+si],al
    837e:	00 00                	add    BYTE PTR [bx+si],al
    8380:	00 00                	add    BYTE PTR [bx+si],al
    8382:	00 00                	add    BYTE PTR [bx+si],al
    8384:	00 00                	add    BYTE PTR [bx+si],al
    8386:	00 00                	add    BYTE PTR [bx+si],al
    8388:	00 00                	add    BYTE PTR [bx+si],al
    838a:	00 00                	add    BYTE PTR [bx+si],al
    838c:	00 00                	add    BYTE PTR [bx+si],al
    838e:	00 00                	add    BYTE PTR [bx+si],al
    8390:	00 00                	add    BYTE PTR [bx+si],al
    8392:	00 00                	add    BYTE PTR [bx+si],al
    8394:	00 00                	add    BYTE PTR [bx+si],al
    8396:	00 00                	add    BYTE PTR [bx+si],al
    8398:	00 00                	add    BYTE PTR [bx+si],al
    839a:	00 00                	add    BYTE PTR [bx+si],al
    839c:	00 00                	add    BYTE PTR [bx+si],al
    839e:	00 00                	add    BYTE PTR [bx+si],al
    83a0:	00 00                	add    BYTE PTR [bx+si],al
    83a2:	00 00                	add    BYTE PTR [bx+si],al
    83a4:	00 00                	add    BYTE PTR [bx+si],al
    83a6:	00 00                	add    BYTE PTR [bx+si],al
    83a8:	00 00                	add    BYTE PTR [bx+si],al
    83aa:	00 00                	add    BYTE PTR [bx+si],al
    83ac:	00 00                	add    BYTE PTR [bx+si],al
    83ae:	00 00                	add    BYTE PTR [bx+si],al
    83b0:	00 00                	add    BYTE PTR [bx+si],al
    83b2:	00 00                	add    BYTE PTR [bx+si],al
    83b4:	00 00                	add    BYTE PTR [bx+si],al
    83b6:	00 00                	add    BYTE PTR [bx+si],al
    83b8:	00 00                	add    BYTE PTR [bx+si],al
    83ba:	00 00                	add    BYTE PTR [bx+si],al
    83bc:	00 00                	add    BYTE PTR [bx+si],al
    83be:	00 00                	add    BYTE PTR [bx+si],al
    83c0:	00 00                	add    BYTE PTR [bx+si],al
    83c2:	00 00                	add    BYTE PTR [bx+si],al
    83c4:	00 00                	add    BYTE PTR [bx+si],al
    83c6:	00 00                	add    BYTE PTR [bx+si],al
    83c8:	00 00                	add    BYTE PTR [bx+si],al
    83ca:	00 00                	add    BYTE PTR [bx+si],al
    83cc:	00 00                	add    BYTE PTR [bx+si],al
    83ce:	00 00                	add    BYTE PTR [bx+si],al
    83d0:	00 00                	add    BYTE PTR [bx+si],al
    83d2:	00 00                	add    BYTE PTR [bx+si],al
    83d4:	00 00                	add    BYTE PTR [bx+si],al
    83d6:	00 00                	add    BYTE PTR [bx+si],al
    83d8:	00 00                	add    BYTE PTR [bx+si],al
    83da:	00 00                	add    BYTE PTR [bx+si],al
    83dc:	00 00                	add    BYTE PTR [bx+si],al
    83de:	00 00                	add    BYTE PTR [bx+si],al
    83e0:	00 00                	add    BYTE PTR [bx+si],al
    83e2:	00 00                	add    BYTE PTR [bx+si],al
    83e4:	00 00                	add    BYTE PTR [bx+si],al
    83e6:	00 00                	add    BYTE PTR [bx+si],al
    83e8:	00 00                	add    BYTE PTR [bx+si],al
    83ea:	00 00                	add    BYTE PTR [bx+si],al
    83ec:	00 00                	add    BYTE PTR [bx+si],al
    83ee:	00 00                	add    BYTE PTR [bx+si],al
    83f0:	00 00                	add    BYTE PTR [bx+si],al
    83f2:	00 00                	add    BYTE PTR [bx+si],al
    83f4:	00 00                	add    BYTE PTR [bx+si],al
    83f6:	00 00                	add    BYTE PTR [bx+si],al
    83f8:	00 00                	add    BYTE PTR [bx+si],al
    83fa:	00 00                	add    BYTE PTR [bx+si],al
    83fc:	00 00                	add    BYTE PTR [bx+si],al
    83fe:	00 00                	add    BYTE PTR [bx+si],al
    8400:	00 00                	add    BYTE PTR [bx+si],al
    8402:	00 00                	add    BYTE PTR [bx+si],al
    8404:	00 00                	add    BYTE PTR [bx+si],al
    8406:	00 00                	add    BYTE PTR [bx+si],al
    8408:	00 00                	add    BYTE PTR [bx+si],al
    840a:	00 00                	add    BYTE PTR [bx+si],al
    840c:	00 00                	add    BYTE PTR [bx+si],al
    840e:	00 00                	add    BYTE PTR [bx+si],al
    8410:	00 00                	add    BYTE PTR [bx+si],al
    8412:	00 00                	add    BYTE PTR [bx+si],al
    8414:	00 00                	add    BYTE PTR [bx+si],al
    8416:	00 00                	add    BYTE PTR [bx+si],al
    8418:	00 00                	add    BYTE PTR [bx+si],al
    841a:	00 00                	add    BYTE PTR [bx+si],al
    841c:	00 00                	add    BYTE PTR [bx+si],al
    841e:	00 00                	add    BYTE PTR [bx+si],al
    8420:	00 00                	add    BYTE PTR [bx+si],al
    8422:	00 00                	add    BYTE PTR [bx+si],al
    8424:	00 00                	add    BYTE PTR [bx+si],al
    8426:	00 00                	add    BYTE PTR [bx+si],al
    8428:	00 00                	add    BYTE PTR [bx+si],al
    842a:	00 00                	add    BYTE PTR [bx+si],al
    842c:	00 00                	add    BYTE PTR [bx+si],al
    842e:	00 00                	add    BYTE PTR [bx+si],al
    8430:	00 00                	add    BYTE PTR [bx+si],al
    8432:	00 00                	add    BYTE PTR [bx+si],al
    8434:	00 00                	add    BYTE PTR [bx+si],al
    8436:	00 00                	add    BYTE PTR [bx+si],al
    8438:	00 00                	add    BYTE PTR [bx+si],al
    843a:	00 00                	add    BYTE PTR [bx+si],al
    843c:	00 00                	add    BYTE PTR [bx+si],al
    843e:	00 00                	add    BYTE PTR [bx+si],al
    8440:	00 00                	add    BYTE PTR [bx+si],al
    8442:	00 00                	add    BYTE PTR [bx+si],al
    8444:	00 00                	add    BYTE PTR [bx+si],al
    8446:	00 00                	add    BYTE PTR [bx+si],al
    8448:	00 00                	add    BYTE PTR [bx+si],al
    844a:	00 00                	add    BYTE PTR [bx+si],al
    844c:	00 00                	add    BYTE PTR [bx+si],al
    844e:	00 00                	add    BYTE PTR [bx+si],al
    8450:	00 00                	add    BYTE PTR [bx+si],al
    8452:	00 00                	add    BYTE PTR [bx+si],al
    8454:	00 00                	add    BYTE PTR [bx+si],al
    8456:	00 00                	add    BYTE PTR [bx+si],al
    8458:	00 00                	add    BYTE PTR [bx+si],al
    845a:	00 00                	add    BYTE PTR [bx+si],al
    845c:	00 00                	add    BYTE PTR [bx+si],al
    845e:	00 00                	add    BYTE PTR [bx+si],al
    8460:	00 00                	add    BYTE PTR [bx+si],al
    8462:	00 00                	add    BYTE PTR [bx+si],al
    8464:	00 00                	add    BYTE PTR [bx+si],al
    8466:	00 00                	add    BYTE PTR [bx+si],al
    8468:	00 00                	add    BYTE PTR [bx+si],al
    846a:	00 00                	add    BYTE PTR [bx+si],al
    846c:	00 00                	add    BYTE PTR [bx+si],al
    846e:	00 00                	add    BYTE PTR [bx+si],al
    8470:	00 00                	add    BYTE PTR [bx+si],al
    8472:	00 00                	add    BYTE PTR [bx+si],al
    8474:	00 00                	add    BYTE PTR [bx+si],al
    8476:	00 00                	add    BYTE PTR [bx+si],al
    8478:	00 00                	add    BYTE PTR [bx+si],al
    847a:	00 00                	add    BYTE PTR [bx+si],al
    847c:	00 00                	add    BYTE PTR [bx+si],al
    847e:	00 00                	add    BYTE PTR [bx+si],al
    8480:	00 00                	add    BYTE PTR [bx+si],al
    8482:	00 00                	add    BYTE PTR [bx+si],al
    8484:	00 00                	add    BYTE PTR [bx+si],al
    8486:	00 00                	add    BYTE PTR [bx+si],al
    8488:	00 00                	add    BYTE PTR [bx+si],al
    848a:	00 00                	add    BYTE PTR [bx+si],al
    848c:	00 00                	add    BYTE PTR [bx+si],al
    848e:	00 00                	add    BYTE PTR [bx+si],al
    8490:	00 00                	add    BYTE PTR [bx+si],al
    8492:	00 00                	add    BYTE PTR [bx+si],al
    8494:	00 00                	add    BYTE PTR [bx+si],al
    8496:	00 00                	add    BYTE PTR [bx+si],al
    8498:	00 00                	add    BYTE PTR [bx+si],al
    849a:	00 00                	add    BYTE PTR [bx+si],al
    849c:	00 00                	add    BYTE PTR [bx+si],al
    849e:	00 00                	add    BYTE PTR [bx+si],al
    84a0:	00 00                	add    BYTE PTR [bx+si],al
    84a2:	00 00                	add    BYTE PTR [bx+si],al
    84a4:	00 00                	add    BYTE PTR [bx+si],al
    84a6:	00 00                	add    BYTE PTR [bx+si],al
    84a8:	00 00                	add    BYTE PTR [bx+si],al
    84aa:	00 00                	add    BYTE PTR [bx+si],al
    84ac:	00 00                	add    BYTE PTR [bx+si],al
    84ae:	00 00                	add    BYTE PTR [bx+si],al
    84b0:	00 00                	add    BYTE PTR [bx+si],al
    84b2:	00 00                	add    BYTE PTR [bx+si],al
    84b4:	00 00                	add    BYTE PTR [bx+si],al
    84b6:	00 00                	add    BYTE PTR [bx+si],al
    84b8:	00 00                	add    BYTE PTR [bx+si],al
    84ba:	00 00                	add    BYTE PTR [bx+si],al
    84bc:	00 00                	add    BYTE PTR [bx+si],al
    84be:	00 00                	add    BYTE PTR [bx+si],al
    84c0:	00 00                	add    BYTE PTR [bx+si],al
    84c2:	00 00                	add    BYTE PTR [bx+si],al
    84c4:	00 00                	add    BYTE PTR [bx+si],al
    84c6:	00 00                	add    BYTE PTR [bx+si],al
    84c8:	00 00                	add    BYTE PTR [bx+si],al
    84ca:	00 00                	add    BYTE PTR [bx+si],al
    84cc:	00 00                	add    BYTE PTR [bx+si],al
    84ce:	00 00                	add    BYTE PTR [bx+si],al
    84d0:	00 00                	add    BYTE PTR [bx+si],al
    84d2:	00 00                	add    BYTE PTR [bx+si],al
    84d4:	00 00                	add    BYTE PTR [bx+si],al
    84d6:	00 00                	add    BYTE PTR [bx+si],al
    84d8:	00 00                	add    BYTE PTR [bx+si],al
    84da:	00 00                	add    BYTE PTR [bx+si],al
    84dc:	00 00                	add    BYTE PTR [bx+si],al
    84de:	00 00                	add    BYTE PTR [bx+si],al
    84e0:	00 00                	add    BYTE PTR [bx+si],al
    84e2:	00 00                	add    BYTE PTR [bx+si],al
    84e4:	00 00                	add    BYTE PTR [bx+si],al
    84e6:	00 00                	add    BYTE PTR [bx+si],al
    84e8:	00 00                	add    BYTE PTR [bx+si],al
    84ea:	00 00                	add    BYTE PTR [bx+si],al
    84ec:	00 00                	add    BYTE PTR [bx+si],al
    84ee:	00 00                	add    BYTE PTR [bx+si],al
    84f0:	00 00                	add    BYTE PTR [bx+si],al
    84f2:	00 00                	add    BYTE PTR [bx+si],al
    84f4:	00 00                	add    BYTE PTR [bx+si],al
    84f6:	00 00                	add    BYTE PTR [bx+si],al
    84f8:	00 00                	add    BYTE PTR [bx+si],al
    84fa:	00 00                	add    BYTE PTR [bx+si],al
    84fc:	00 00                	add    BYTE PTR [bx+si],al
    84fe:	00 00                	add    BYTE PTR [bx+si],al
    8500:	00 00                	add    BYTE PTR [bx+si],al
    8502:	00 00                	add    BYTE PTR [bx+si],al
    8504:	00 00                	add    BYTE PTR [bx+si],al
    8506:	00 00                	add    BYTE PTR [bx+si],al
    8508:	00 00                	add    BYTE PTR [bx+si],al
    850a:	00 00                	add    BYTE PTR [bx+si],al
    850c:	00 00                	add    BYTE PTR [bx+si],al
    850e:	00 00                	add    BYTE PTR [bx+si],al
    8510:	00 00                	add    BYTE PTR [bx+si],al
    8512:	00 00                	add    BYTE PTR [bx+si],al
    8514:	00 00                	add    BYTE PTR [bx+si],al
    8516:	00 00                	add    BYTE PTR [bx+si],al
    8518:	00 00                	add    BYTE PTR [bx+si],al
    851a:	00 00                	add    BYTE PTR [bx+si],al
    851c:	00 00                	add    BYTE PTR [bx+si],al
    851e:	00 00                	add    BYTE PTR [bx+si],al
    8520:	00 00                	add    BYTE PTR [bx+si],al
    8522:	00 00                	add    BYTE PTR [bx+si],al
    8524:	00 00                	add    BYTE PTR [bx+si],al
    8526:	00 00                	add    BYTE PTR [bx+si],al
    8528:	00 00                	add    BYTE PTR [bx+si],al
    852a:	00 00                	add    BYTE PTR [bx+si],al
    852c:	00 00                	add    BYTE PTR [bx+si],al
    852e:	00 00                	add    BYTE PTR [bx+si],al
    8530:	00 00                	add    BYTE PTR [bx+si],al
    8532:	00 00                	add    BYTE PTR [bx+si],al
    8534:	00 00                	add    BYTE PTR [bx+si],al
    8536:	00 00                	add    BYTE PTR [bx+si],al
    8538:	00 00                	add    BYTE PTR [bx+si],al
    853a:	00 00                	add    BYTE PTR [bx+si],al
    853c:	00 00                	add    BYTE PTR [bx+si],al
    853e:	00 00                	add    BYTE PTR [bx+si],al
    8540:	00 00                	add    BYTE PTR [bx+si],al
    8542:	00 00                	add    BYTE PTR [bx+si],al
    8544:	00 00                	add    BYTE PTR [bx+si],al
    8546:	00 00                	add    BYTE PTR [bx+si],al
    8548:	00 00                	add    BYTE PTR [bx+si],al
    854a:	00 00                	add    BYTE PTR [bx+si],al
    854c:	00 00                	add    BYTE PTR [bx+si],al
    854e:	00 00                	add    BYTE PTR [bx+si],al
    8550:	00 00                	add    BYTE PTR [bx+si],al
    8552:	00 00                	add    BYTE PTR [bx+si],al
    8554:	00 00                	add    BYTE PTR [bx+si],al
    8556:	00 00                	add    BYTE PTR [bx+si],al
    8558:	00 00                	add    BYTE PTR [bx+si],al
    855a:	00 00                	add    BYTE PTR [bx+si],al
    855c:	00 00                	add    BYTE PTR [bx+si],al
    855e:	00 00                	add    BYTE PTR [bx+si],al
    8560:	00 00                	add    BYTE PTR [bx+si],al
    8562:	00 00                	add    BYTE PTR [bx+si],al
    8564:	00 00                	add    BYTE PTR [bx+si],al
    8566:	00 00                	add    BYTE PTR [bx+si],al
    8568:	00 00                	add    BYTE PTR [bx+si],al
    856a:	00 00                	add    BYTE PTR [bx+si],al
    856c:	00 00                	add    BYTE PTR [bx+si],al
    856e:	00 00                	add    BYTE PTR [bx+si],al
    8570:	00 00                	add    BYTE PTR [bx+si],al
    8572:	00 00                	add    BYTE PTR [bx+si],al
    8574:	00 00                	add    BYTE PTR [bx+si],al
    8576:	00 00                	add    BYTE PTR [bx+si],al
    8578:	00 00                	add    BYTE PTR [bx+si],al
    857a:	00 00                	add    BYTE PTR [bx+si],al
    857c:	00 00                	add    BYTE PTR [bx+si],al
    857e:	00 00                	add    BYTE PTR [bx+si],al
    8580:	00 00                	add    BYTE PTR [bx+si],al
    8582:	00 00                	add    BYTE PTR [bx+si],al
    8584:	00 00                	add    BYTE PTR [bx+si],al
    8586:	00 00                	add    BYTE PTR [bx+si],al
    8588:	00 00                	add    BYTE PTR [bx+si],al
    858a:	00 00                	add    BYTE PTR [bx+si],al
    858c:	00 00                	add    BYTE PTR [bx+si],al
    858e:	00 00                	add    BYTE PTR [bx+si],al
    8590:	00 00                	add    BYTE PTR [bx+si],al
    8592:	00 00                	add    BYTE PTR [bx+si],al
    8594:	00 00                	add    BYTE PTR [bx+si],al
    8596:	00 00                	add    BYTE PTR [bx+si],al
    8598:	00 00                	add    BYTE PTR [bx+si],al
    859a:	00 00                	add    BYTE PTR [bx+si],al
    859c:	00 00                	add    BYTE PTR [bx+si],al
    859e:	00 00                	add    BYTE PTR [bx+si],al
    85a0:	00 00                	add    BYTE PTR [bx+si],al
    85a2:	00 00                	add    BYTE PTR [bx+si],al
    85a4:	00 00                	add    BYTE PTR [bx+si],al
    85a6:	00 00                	add    BYTE PTR [bx+si],al
    85a8:	00 00                	add    BYTE PTR [bx+si],al
    85aa:	00 00                	add    BYTE PTR [bx+si],al
    85ac:	00 00                	add    BYTE PTR [bx+si],al
    85ae:	00 00                	add    BYTE PTR [bx+si],al
    85b0:	00 00                	add    BYTE PTR [bx+si],al
    85b2:	00 00                	add    BYTE PTR [bx+si],al
    85b4:	00 00                	add    BYTE PTR [bx+si],al
    85b6:	00 00                	add    BYTE PTR [bx+si],al
    85b8:	00 00                	add    BYTE PTR [bx+si],al
    85ba:	00 00                	add    BYTE PTR [bx+si],al
    85bc:	00 00                	add    BYTE PTR [bx+si],al
    85be:	00 00                	add    BYTE PTR [bx+si],al
    85c0:	00 00                	add    BYTE PTR [bx+si],al
    85c2:	00 00                	add    BYTE PTR [bx+si],al
    85c4:	00 00                	add    BYTE PTR [bx+si],al
    85c6:	00 00                	add    BYTE PTR [bx+si],al
    85c8:	00 00                	add    BYTE PTR [bx+si],al
    85ca:	00 00                	add    BYTE PTR [bx+si],al
    85cc:	00 00                	add    BYTE PTR [bx+si],al
    85ce:	00 00                	add    BYTE PTR [bx+si],al
    85d0:	00 00                	add    BYTE PTR [bx+si],al
    85d2:	00 00                	add    BYTE PTR [bx+si],al
    85d4:	00 00                	add    BYTE PTR [bx+si],al
    85d6:	00 00                	add    BYTE PTR [bx+si],al
    85d8:	00 00                	add    BYTE PTR [bx+si],al
    85da:	00 00                	add    BYTE PTR [bx+si],al
    85dc:	00 00                	add    BYTE PTR [bx+si],al
    85de:	00 00                	add    BYTE PTR [bx+si],al
    85e0:	00 00                	add    BYTE PTR [bx+si],al
    85e2:	00 00                	add    BYTE PTR [bx+si],al
    85e4:	00 00                	add    BYTE PTR [bx+si],al
    85e6:	00 00                	add    BYTE PTR [bx+si],al
    85e8:	00 00                	add    BYTE PTR [bx+si],al
    85ea:	00 00                	add    BYTE PTR [bx+si],al
    85ec:	00 00                	add    BYTE PTR [bx+si],al
    85ee:	00 00                	add    BYTE PTR [bx+si],al
    85f0:	00 00                	add    BYTE PTR [bx+si],al
    85f2:	00 00                	add    BYTE PTR [bx+si],al
    85f4:	00 00                	add    BYTE PTR [bx+si],al
    85f6:	00 00                	add    BYTE PTR [bx+si],al
    85f8:	00 00                	add    BYTE PTR [bx+si],al
    85fa:	00 00                	add    BYTE PTR [bx+si],al
    85fc:	00 00                	add    BYTE PTR [bx+si],al
    85fe:	00 00                	add    BYTE PTR [bx+si],al
    8600:	00 00                	add    BYTE PTR [bx+si],al
    8602:	00 00                	add    BYTE PTR [bx+si],al
    8604:	00 00                	add    BYTE PTR [bx+si],al
    8606:	00 00                	add    BYTE PTR [bx+si],al
    8608:	00 00                	add    BYTE PTR [bx+si],al
    860a:	00 00                	add    BYTE PTR [bx+si],al
    860c:	00 00                	add    BYTE PTR [bx+si],al
    860e:	00 00                	add    BYTE PTR [bx+si],al
    8610:	00 00                	add    BYTE PTR [bx+si],al
    8612:	00 00                	add    BYTE PTR [bx+si],al
    8614:	00 00                	add    BYTE PTR [bx+si],al
    8616:	00 00                	add    BYTE PTR [bx+si],al
    8618:	00 00                	add    BYTE PTR [bx+si],al
    861a:	00 00                	add    BYTE PTR [bx+si],al
    861c:	00 00                	add    BYTE PTR [bx+si],al
    861e:	00 00                	add    BYTE PTR [bx+si],al
    8620:	00 00                	add    BYTE PTR [bx+si],al
    8622:	00 00                	add    BYTE PTR [bx+si],al
    8624:	00 00                	add    BYTE PTR [bx+si],al
    8626:	00 00                	add    BYTE PTR [bx+si],al
    8628:	00 00                	add    BYTE PTR [bx+si],al
    862a:	00 00                	add    BYTE PTR [bx+si],al
    862c:	00 00                	add    BYTE PTR [bx+si],al
    862e:	00 00                	add    BYTE PTR [bx+si],al
    8630:	00 00                	add    BYTE PTR [bx+si],al
    8632:	00 00                	add    BYTE PTR [bx+si],al
    8634:	00 00                	add    BYTE PTR [bx+si],al
    8636:	00 00                	add    BYTE PTR [bx+si],al
    8638:	00 00                	add    BYTE PTR [bx+si],al
    863a:	00 00                	add    BYTE PTR [bx+si],al
    863c:	00 00                	add    BYTE PTR [bx+si],al
    863e:	00 00                	add    BYTE PTR [bx+si],al
    8640:	00 00                	add    BYTE PTR [bx+si],al
    8642:	00 00                	add    BYTE PTR [bx+si],al
    8644:	00 00                	add    BYTE PTR [bx+si],al
    8646:	00 00                	add    BYTE PTR [bx+si],al
    8648:	00 00                	add    BYTE PTR [bx+si],al
    864a:	00 00                	add    BYTE PTR [bx+si],al
    864c:	00 00                	add    BYTE PTR [bx+si],al
    864e:	00 00                	add    BYTE PTR [bx+si],al
    8650:	00 00                	add    BYTE PTR [bx+si],al
    8652:	00 00                	add    BYTE PTR [bx+si],al
    8654:	00 00                	add    BYTE PTR [bx+si],al
    8656:	00 00                	add    BYTE PTR [bx+si],al
    8658:	00 00                	add    BYTE PTR [bx+si],al
    865a:	00 00                	add    BYTE PTR [bx+si],al
    865c:	00 00                	add    BYTE PTR [bx+si],al
    865e:	00 00                	add    BYTE PTR [bx+si],al
    8660:	00 00                	add    BYTE PTR [bx+si],al
    8662:	00 00                	add    BYTE PTR [bx+si],al
    8664:	00 00                	add    BYTE PTR [bx+si],al
    8666:	00 00                	add    BYTE PTR [bx+si],al
    8668:	00 00                	add    BYTE PTR [bx+si],al
    866a:	00 00                	add    BYTE PTR [bx+si],al
    866c:	00 00                	add    BYTE PTR [bx+si],al
    866e:	00 00                	add    BYTE PTR [bx+si],al
    8670:	00 00                	add    BYTE PTR [bx+si],al
    8672:	00 00                	add    BYTE PTR [bx+si],al
    8674:	00 00                	add    BYTE PTR [bx+si],al
    8676:	00 00                	add    BYTE PTR [bx+si],al
    8678:	00 00                	add    BYTE PTR [bx+si],al
    867a:	00 00                	add    BYTE PTR [bx+si],al
    867c:	00 00                	add    BYTE PTR [bx+si],al
    867e:	00 00                	add    BYTE PTR [bx+si],al
    8680:	00 00                	add    BYTE PTR [bx+si],al
    8682:	00 00                	add    BYTE PTR [bx+si],al
    8684:	00 00                	add    BYTE PTR [bx+si],al
    8686:	00 00                	add    BYTE PTR [bx+si],al
    8688:	00 00                	add    BYTE PTR [bx+si],al
    868a:	00 00                	add    BYTE PTR [bx+si],al
    868c:	00 00                	add    BYTE PTR [bx+si],al
    868e:	00 00                	add    BYTE PTR [bx+si],al
    8690:	00 00                	add    BYTE PTR [bx+si],al
    8692:	00 00                	add    BYTE PTR [bx+si],al
    8694:	00 00                	add    BYTE PTR [bx+si],al
    8696:	00 00                	add    BYTE PTR [bx+si],al
    8698:	00 00                	add    BYTE PTR [bx+si],al
    869a:	00 00                	add    BYTE PTR [bx+si],al
    869c:	00 00                	add    BYTE PTR [bx+si],al
    869e:	00 00                	add    BYTE PTR [bx+si],al
    86a0:	00 00                	add    BYTE PTR [bx+si],al
    86a2:	00 00                	add    BYTE PTR [bx+si],al
    86a4:	00 00                	add    BYTE PTR [bx+si],al
    86a6:	00 00                	add    BYTE PTR [bx+si],al
    86a8:	00 00                	add    BYTE PTR [bx+si],al
    86aa:	00 00                	add    BYTE PTR [bx+si],al
    86ac:	00 00                	add    BYTE PTR [bx+si],al
    86ae:	00 00                	add    BYTE PTR [bx+si],al
    86b0:	00 00                	add    BYTE PTR [bx+si],al
    86b2:	00 00                	add    BYTE PTR [bx+si],al
    86b4:	00 00                	add    BYTE PTR [bx+si],al
    86b6:	00 00                	add    BYTE PTR [bx+si],al
    86b8:	00 00                	add    BYTE PTR [bx+si],al
    86ba:	00 00                	add    BYTE PTR [bx+si],al
    86bc:	00 00                	add    BYTE PTR [bx+si],al
    86be:	00 00                	add    BYTE PTR [bx+si],al
    86c0:	00 00                	add    BYTE PTR [bx+si],al
    86c2:	00 00                	add    BYTE PTR [bx+si],al
    86c4:	00 00                	add    BYTE PTR [bx+si],al
    86c6:	00 00                	add    BYTE PTR [bx+si],al
    86c8:	00 00                	add    BYTE PTR [bx+si],al
    86ca:	00 00                	add    BYTE PTR [bx+si],al
    86cc:	00 00                	add    BYTE PTR [bx+si],al
    86ce:	00 00                	add    BYTE PTR [bx+si],al
    86d0:	00 00                	add    BYTE PTR [bx+si],al
    86d2:	00 00                	add    BYTE PTR [bx+si],al
    86d4:	00 00                	add    BYTE PTR [bx+si],al
    86d6:	00 00                	add    BYTE PTR [bx+si],al
    86d8:	00 00                	add    BYTE PTR [bx+si],al
    86da:	00 00                	add    BYTE PTR [bx+si],al
    86dc:	00 00                	add    BYTE PTR [bx+si],al
    86de:	00 00                	add    BYTE PTR [bx+si],al
    86e0:	00 00                	add    BYTE PTR [bx+si],al
    86e2:	00 00                	add    BYTE PTR [bx+si],al
    86e4:	00 00                	add    BYTE PTR [bx+si],al
    86e6:	00 00                	add    BYTE PTR [bx+si],al
    86e8:	00 00                	add    BYTE PTR [bx+si],al
    86ea:	00 00                	add    BYTE PTR [bx+si],al
    86ec:	00 00                	add    BYTE PTR [bx+si],al
    86ee:	00 00                	add    BYTE PTR [bx+si],al
    86f0:	00 00                	add    BYTE PTR [bx+si],al
    86f2:	00 00                	add    BYTE PTR [bx+si],al
    86f4:	00 00                	add    BYTE PTR [bx+si],al
    86f6:	00 00                	add    BYTE PTR [bx+si],al
    86f8:	00 00                	add    BYTE PTR [bx+si],al
    86fa:	00 00                	add    BYTE PTR [bx+si],al
    86fc:	00 00                	add    BYTE PTR [bx+si],al
    86fe:	00 00                	add    BYTE PTR [bx+si],al
    8700:	00 00                	add    BYTE PTR [bx+si],al
    8702:	00 00                	add    BYTE PTR [bx+si],al
    8704:	00 00                	add    BYTE PTR [bx+si],al
    8706:	00 00                	add    BYTE PTR [bx+si],al
    8708:	00 00                	add    BYTE PTR [bx+si],al
    870a:	00 00                	add    BYTE PTR [bx+si],al
    870c:	00 00                	add    BYTE PTR [bx+si],al
    870e:	00 00                	add    BYTE PTR [bx+si],al
    8710:	00 00                	add    BYTE PTR [bx+si],al
    8712:	00 00                	add    BYTE PTR [bx+si],al
    8714:	00 00                	add    BYTE PTR [bx+si],al
    8716:	00 00                	add    BYTE PTR [bx+si],al
    8718:	00 00                	add    BYTE PTR [bx+si],al
    871a:	00 00                	add    BYTE PTR [bx+si],al
    871c:	00 00                	add    BYTE PTR [bx+si],al
    871e:	00 00                	add    BYTE PTR [bx+si],al
    8720:	00 00                	add    BYTE PTR [bx+si],al
    8722:	00 00                	add    BYTE PTR [bx+si],al
    8724:	00 00                	add    BYTE PTR [bx+si],al
    8726:	00 00                	add    BYTE PTR [bx+si],al
    8728:	00 00                	add    BYTE PTR [bx+si],al
    872a:	00 00                	add    BYTE PTR [bx+si],al
    872c:	00 00                	add    BYTE PTR [bx+si],al
    872e:	00 00                	add    BYTE PTR [bx+si],al
    8730:	00 00                	add    BYTE PTR [bx+si],al
    8732:	00 00                	add    BYTE PTR [bx+si],al
    8734:	00 00                	add    BYTE PTR [bx+si],al
    8736:	00 00                	add    BYTE PTR [bx+si],al
    8738:	00 00                	add    BYTE PTR [bx+si],al
    873a:	00 00                	add    BYTE PTR [bx+si],al
    873c:	00 00                	add    BYTE PTR [bx+si],al
    873e:	00 00                	add    BYTE PTR [bx+si],al
    8740:	00 00                	add    BYTE PTR [bx+si],al
    8742:	00 00                	add    BYTE PTR [bx+si],al
    8744:	00 00                	add    BYTE PTR [bx+si],al
    8746:	00 00                	add    BYTE PTR [bx+si],al
    8748:	00 00                	add    BYTE PTR [bx+si],al
    874a:	00 00                	add    BYTE PTR [bx+si],al
    874c:	00 00                	add    BYTE PTR [bx+si],al
    874e:	00 00                	add    BYTE PTR [bx+si],al
    8750:	00 00                	add    BYTE PTR [bx+si],al
    8752:	00 00                	add    BYTE PTR [bx+si],al
    8754:	00 00                	add    BYTE PTR [bx+si],al
    8756:	00 00                	add    BYTE PTR [bx+si],al
    8758:	00 00                	add    BYTE PTR [bx+si],al
    875a:	00 00                	add    BYTE PTR [bx+si],al
    875c:	00 00                	add    BYTE PTR [bx+si],al
    875e:	00 00                	add    BYTE PTR [bx+si],al
    8760:	00 00                	add    BYTE PTR [bx+si],al
    8762:	00 00                	add    BYTE PTR [bx+si],al
    8764:	00 00                	add    BYTE PTR [bx+si],al
    8766:	00 00                	add    BYTE PTR [bx+si],al
    8768:	00 00                	add    BYTE PTR [bx+si],al
    876a:	00 00                	add    BYTE PTR [bx+si],al
    876c:	00 00                	add    BYTE PTR [bx+si],al
    876e:	00 00                	add    BYTE PTR [bx+si],al
    8770:	00 00                	add    BYTE PTR [bx+si],al
    8772:	00 00                	add    BYTE PTR [bx+si],al
    8774:	00 00                	add    BYTE PTR [bx+si],al
    8776:	00 00                	add    BYTE PTR [bx+si],al
    8778:	00 00                	add    BYTE PTR [bx+si],al
    877a:	00 00                	add    BYTE PTR [bx+si],al
    877c:	00 00                	add    BYTE PTR [bx+si],al
    877e:	00 00                	add    BYTE PTR [bx+si],al
    8780:	00 00                	add    BYTE PTR [bx+si],al
    8782:	00 00                	add    BYTE PTR [bx+si],al
    8784:	00 00                	add    BYTE PTR [bx+si],al
    8786:	00 00                	add    BYTE PTR [bx+si],al
    8788:	00 00                	add    BYTE PTR [bx+si],al
    878a:	00 00                	add    BYTE PTR [bx+si],al
    878c:	00 00                	add    BYTE PTR [bx+si],al
    878e:	00 00                	add    BYTE PTR [bx+si],al
    8790:	00 00                	add    BYTE PTR [bx+si],al
    8792:	00 00                	add    BYTE PTR [bx+si],al
    8794:	00 00                	add    BYTE PTR [bx+si],al
    8796:	00 00                	add    BYTE PTR [bx+si],al
    8798:	00 00                	add    BYTE PTR [bx+si],al
    879a:	00 00                	add    BYTE PTR [bx+si],al
    879c:	00 00                	add    BYTE PTR [bx+si],al
    879e:	00 00                	add    BYTE PTR [bx+si],al
    87a0:	00 00                	add    BYTE PTR [bx+si],al
    87a2:	00 00                	add    BYTE PTR [bx+si],al
    87a4:	00 00                	add    BYTE PTR [bx+si],al
    87a6:	00 00                	add    BYTE PTR [bx+si],al
    87a8:	00 00                	add    BYTE PTR [bx+si],al
    87aa:	00 00                	add    BYTE PTR [bx+si],al
    87ac:	00 00                	add    BYTE PTR [bx+si],al
    87ae:	00 00                	add    BYTE PTR [bx+si],al
    87b0:	00 00                	add    BYTE PTR [bx+si],al
    87b2:	00 00                	add    BYTE PTR [bx+si],al
    87b4:	00 00                	add    BYTE PTR [bx+si],al
    87b6:	00 00                	add    BYTE PTR [bx+si],al
    87b8:	00 00                	add    BYTE PTR [bx+si],al
    87ba:	00 00                	add    BYTE PTR [bx+si],al
    87bc:	00 00                	add    BYTE PTR [bx+si],al
    87be:	00 00                	add    BYTE PTR [bx+si],al
    87c0:	00 00                	add    BYTE PTR [bx+si],al
    87c2:	00 00                	add    BYTE PTR [bx+si],al
    87c4:	00 00                	add    BYTE PTR [bx+si],al
    87c6:	00 00                	add    BYTE PTR [bx+si],al
    87c8:	00 00                	add    BYTE PTR [bx+si],al
    87ca:	00 00                	add    BYTE PTR [bx+si],al
    87cc:	00 00                	add    BYTE PTR [bx+si],al
    87ce:	00 00                	add    BYTE PTR [bx+si],al
    87d0:	00 00                	add    BYTE PTR [bx+si],al
    87d2:	00 00                	add    BYTE PTR [bx+si],al
    87d4:	00 00                	add    BYTE PTR [bx+si],al
    87d6:	00 00                	add    BYTE PTR [bx+si],al
    87d8:	00 00                	add    BYTE PTR [bx+si],al
    87da:	00 00                	add    BYTE PTR [bx+si],al
    87dc:	00 00                	add    BYTE PTR [bx+si],al
    87de:	00 00                	add    BYTE PTR [bx+si],al
    87e0:	00 00                	add    BYTE PTR [bx+si],al
    87e2:	00 00                	add    BYTE PTR [bx+si],al
    87e4:	00 00                	add    BYTE PTR [bx+si],al
    87e6:	00 00                	add    BYTE PTR [bx+si],al
    87e8:	00 00                	add    BYTE PTR [bx+si],al
    87ea:	00 00                	add    BYTE PTR [bx+si],al
    87ec:	00 00                	add    BYTE PTR [bx+si],al
    87ee:	00 00                	add    BYTE PTR [bx+si],al
    87f0:	00 00                	add    BYTE PTR [bx+si],al
    87f2:	00 00                	add    BYTE PTR [bx+si],al
    87f4:	00 00                	add    BYTE PTR [bx+si],al
    87f6:	00 00                	add    BYTE PTR [bx+si],al
    87f8:	00 00                	add    BYTE PTR [bx+si],al
    87fa:	00 00                	add    BYTE PTR [bx+si],al
    87fc:	00 00                	add    BYTE PTR [bx+si],al
    87fe:	00 00                	add    BYTE PTR [bx+si],al
    8800:	00 00                	add    BYTE PTR [bx+si],al
    8802:	00 00                	add    BYTE PTR [bx+si],al
    8804:	00 00                	add    BYTE PTR [bx+si],al
    8806:	00 00                	add    BYTE PTR [bx+si],al
    8808:	00 00                	add    BYTE PTR [bx+si],al
    880a:	00 00                	add    BYTE PTR [bx+si],al
    880c:	00 00                	add    BYTE PTR [bx+si],al
    880e:	00 00                	add    BYTE PTR [bx+si],al
    8810:	00 00                	add    BYTE PTR [bx+si],al
    8812:	00 00                	add    BYTE PTR [bx+si],al
    8814:	00 00                	add    BYTE PTR [bx+si],al
    8816:	00 00                	add    BYTE PTR [bx+si],al
    8818:	00 00                	add    BYTE PTR [bx+si],al
    881a:	00 00                	add    BYTE PTR [bx+si],al
    881c:	00 00                	add    BYTE PTR [bx+si],al
    881e:	00 00                	add    BYTE PTR [bx+si],al
    8820:	00 00                	add    BYTE PTR [bx+si],al
    8822:	00 00                	add    BYTE PTR [bx+si],al
    8824:	00 00                	add    BYTE PTR [bx+si],al
    8826:	00 00                	add    BYTE PTR [bx+si],al
    8828:	00 00                	add    BYTE PTR [bx+si],al
    882a:	00 00                	add    BYTE PTR [bx+si],al
    882c:	00 00                	add    BYTE PTR [bx+si],al
    882e:	00 00                	add    BYTE PTR [bx+si],al
    8830:	00 00                	add    BYTE PTR [bx+si],al
    8832:	00 00                	add    BYTE PTR [bx+si],al
    8834:	00 00                	add    BYTE PTR [bx+si],al
    8836:	00 00                	add    BYTE PTR [bx+si],al
    8838:	00 00                	add    BYTE PTR [bx+si],al
    883a:	00 00                	add    BYTE PTR [bx+si],al
    883c:	00 00                	add    BYTE PTR [bx+si],al
    883e:	00 00                	add    BYTE PTR [bx+si],al
    8840:	00 00                	add    BYTE PTR [bx+si],al
    8842:	00 00                	add    BYTE PTR [bx+si],al
    8844:	00 00                	add    BYTE PTR [bx+si],al
    8846:	00 00                	add    BYTE PTR [bx+si],al
    8848:	4d                   	dec    bp
    8849:	53                   	push   bx
    884a:	20 52 75             	and    BYTE PTR [bp+si+0x75],dl
    884d:	6e                   	outs   dx,BYTE PTR ds:[si]
    884e:	2d 54 69             	sub    ax,0x6954
    8851:	6d                   	ins    WORD PTR es:[di],dx
    8852:	65 20 4c 69          	and    BYTE PTR gs:[si+0x69],cl
    8856:	62 72 61             	bound  si,DWORD PTR [bp+si+0x61]
    8859:	72 79                	jb     0x88d4
    885b:	20 2d                	and    BYTE PTR [di],ch
    885d:	20 43 6f             	and    BYTE PTR [bp+di+0x6f],al
    8860:	70 79                	jo     0x88db
    8862:	72 69                	jb     0x88cd
    8864:	67 68 74 20          	addr32 push 0x2074
    8868:	28 63 29             	sub    BYTE PTR [bp+di+0x29],ah
    886b:	20 31                	and    BYTE PTR [bx+di],dh
    886d:	39 39                	cmp    WORD PTR [bx+di],di
    886f:	32 2c                	xor    ch,BYTE PTR [si]
    8871:	20 4d 69             	and    BYTE PTR [di+0x69],cl
    8874:	63 72 6f             	arpl   WORD PTR [bp+si+0x6f],si
    8877:	73 6f                	jae    0x88e8
    8879:	66 74 20             	data32 je 0x889c
    887c:	43                   	inc    bx
    887d:	6f                   	outs   dx,WORD PTR ds:[si]
    887e:	72 70                	jb     0x88f0
    8880:	1a 00                	sbb    al,BYTE PTR [bx+si]
    8882:	64 00 72 74          	add    BYTE PTR fs:[bp+si+0x74],dh
    8886:	00 2e 74 78          	add    BYTE PTR ds:0x7874,ch
    888a:	74 00                	je     0x888c
    888c:	72 74                	jb     0x8902
    888e:	00 72 65             	add    BYTE PTR [bp+si+0x65],dh
    8891:	61                   	popa
    8892:	64 6d                	fs ins WORD PTR es:[di],dx
    8894:	65 00 72 74          	add    BYTE PTR gs:[bp+si+0x74],dh
    8898:	00 72 65             	add    BYTE PTR [bp+si+0x65],dh
    889b:	61                   	popa
    889c:	64 6d                	fs ins WORD PTR es:[di],dx
    889e:	65 00 72 65          	add    BYTE PTR gs:[bp+si+0x65],dh
    88a2:	61                   	popa
    88a3:	64 6d                	fs ins WORD PTR es:[di],dx
    88a5:	65 2e 74 78          	gs cs je 0x8921
    88a9:	74 00                	je     0x88ab
    88ab:	72 74                	jb     0x8921
    88ad:	00 72 65             	add    BYTE PTR [bp+si+0x65],dh
    88b0:	61                   	popa
    88b1:	64 6d                	fs ins WORD PTR es:[di],dx
    88b3:	65 2e 74 78          	gs cs je 0x892f
    88b7:	74 00                	je     0x88b9
    88b9:	6d                   	ins    WORD PTR es:[di],dx
    88ba:	61                   	popa
    88bb:	6e                   	outs   dx,BYTE PTR ds:[si]
    88bc:	75 61                	jne    0x891f
    88be:	6c                   	ins    BYTE PTR es:[di],dx
    88bf:	2e 74 78             	cs je  0x893a
    88c2:	74 00                	je     0x88c4
    88c4:	72 74                	jb     0x893a
    88c6:	00 6d 61             	add    BYTE PTR [di+0x61],ch
    88c9:	6e                   	outs   dx,BYTE PTR ds:[si]
    88ca:	75 61                	jne    0x892d
    88cc:	6c                   	ins    BYTE PTR es:[di],dx
    88cd:	2e 74 78             	cs je  0x8948
    88d0:	74 00                	je     0x88d2
    88d2:	6d                   	ins    WORD PTR es:[di],dx
    88d3:	61                   	popa
    88d4:	6e                   	outs   dx,BYTE PTR ds:[si]
    88d5:	75 61                	jne    0x8938
    88d7:	6c                   	ins    BYTE PTR es:[di],dx
    88d8:	00 72 74             	add    BYTE PTR [bp+si+0x74],dh
    88db:	00 6d 61             	add    BYTE PTR [di+0x61],ch
    88de:	6e                   	outs   dx,BYTE PTR ds:[si]
    88df:	75 61                	jne    0x8942
    88e1:	6c                   	ins    BYTE PTR es:[di],dx
    88e2:	00 72 74             	add    BYTE PTR [bp+si+0x74],dh
    88e5:	00 6e 6f             	add    BYTE PTR [bp+0x6f],ch
    88e8:	74 65                	je     0x894f
    88ea:	73 00                	jae    0x88ec
    88ec:	4e                   	dec    si
    88ed:	6f                   	outs   dx,WORD PTR ds:[si]
    88ee:	20 66 69             	and    BYTE PTR [bp+0x69],ah
    88f1:	6c                   	ins    BYTE PTR es:[di],dx
    88f2:	65 20 66 6f          	and    BYTE PTR gs:[bp+0x6f],ah
    88f6:	75 6e                	jne    0x8966
    88f8:	64 0a 00             	or     al,BYTE PTR fs:[bx+si]
    88fb:	25 32 6c             	and    ax,0x6c32
    88fe:	64 20 2c             	and    BYTE PTR fs:[si],ch
    8901:	20 25                	and    BYTE PTR [di],ah
    8903:	32 6c 64             	xor    ch,BYTE PTR [si+0x64]
    8906:	00 53 63             	add    BYTE PTR [bp+di+0x63],dl
    8909:	72 65                	jb     0x8970
    890b:	65 6e                	outs   dx,BYTE PTR gs:[si]
    890d:	20 25                	and    BYTE PTR [di],ah
    890f:	34 6c                	xor    al,0x6c
    8911:	64 20 2d             	and    BYTE PTR fs:[di],ch
    8914:	3e 20 25             	and    BYTE PTR ds:[di],ah
    8917:	34 6c                	xor    al,0x6c
    8919:	64 20 00             	and    BYTE PTR fs:[bx+si],al
    891c:	41                   	inc    cx
    891d:	63 74 20             	arpl   WORD PTR [si+0x20],si
    8920:	25 6c 64             	and    ax,0x646c
    8923:	20 4e 4c             	and    BYTE PTR [bp+0x4c],cl
    8926:	20 25                	and    BYTE PTR [di],ah
    8928:	6c                   	ins    BYTE PTR es:[di],dx
    8929:	64 20 00             	and    BYTE PTR fs:[bx+si],al
    892c:	50                   	push   ax
    892d:	61                   	popa
    892e:	67 65 20 25 34 6c 64 	addr32 and BYTE PTR gs:0x20646c34,ah
    8935:	20 
    8936:	2d 3e 20             	sub    ax,0x203e
    8939:	25 34 6c             	and    ax,0x6c34
    893c:	64 20 00             	and    BYTE PTR fs:[bx+si],al
    893f:	00 07                	add    BYTE PTR [bx],al
    8941:	00 01                	add    BYTE PTR [bx+di],al
    8943:	00 00                	add    BYTE PTR [bx+si],al
    8945:	00 0f                	add    BYTE PTR [bx],cl
    8947:	00 20                	add    BYTE PTR [bx+si],ah
    8949:	20 20                	and    BYTE PTR [bx+si],ah
    894b:	20 20                	and    BYTE PTR [bx+si],ah
    894d:	20 20                	and    BYTE PTR [bx+si],ah
    894f:	20 20                	and    BYTE PTR [bx+si],ah
    8951:	20 20                	and    BYTE PTR [bx+si],ah
    8953:	20 20                	and    BYTE PTR [bx+si],ah
    8955:	20 20                	and    BYTE PTR [bx+si],ah
    8957:	20 20                	and    BYTE PTR [bx+si],ah
    8959:	20 20                	and    BYTE PTR [bx+si],ah
    895b:	20 20                	and    BYTE PTR [bx+si],ah
    895d:	20 20                	and    BYTE PTR [bx+si],ah
    895f:	20 00                	and    BYTE PTR [bx+si],al
    8961:	00 db                	add    bl,bl
    8963:	00 db                	add    bl,bl
    8965:	00 db                	add    bl,bl
    8967:	00 04                	add    BYTE PTR [si],al
    8969:	20 04                	and    BYTE PTR [si],al
    896b:	20 04                	and    BYTE PTR [si],al
    896d:	20 04                	and    BYTE PTR [si],al
    896f:	20 04                	and    BYTE PTR [si],al
    8971:	20 20                	and    BYTE PTR [bx+si],ah
    8973:	20 20                	and    BYTE PTR [bx+si],ah
    8975:	20 20                	and    BYTE PTR [bx+si],ah
    8977:	20 54 45             	and    BYTE PTR [si+0x45],dl
    897a:	58                   	pop    ax
    897b:	54                   	push   sp
    897c:	20 46 49             	and    BYTE PTR [bp+0x49],al
    897f:	4c                   	dec    sp
    8980:	45                   	inc    bp
    8981:	20 52 45             	and    BYTE PTR [bp+si+0x45],dl
    8984:	41                   	inc    cx
    8985:	44                   	inc    sp
    8986:	45                   	inc    bp
    8987:	52                   	push   dx
    8988:	20 20                	and    BYTE PTR [bx+si],ah
    898a:	20 20                	and    BYTE PTR [bx+si],ah
    898c:	20 20                	and    BYTE PTR [bx+si],ah
    898e:	20 04                	and    BYTE PTR [si],al
    8990:	20 04                	and    BYTE PTR [si],al
    8992:	20 04                	and    BYTE PTR [si],al
    8994:	20 04                	and    BYTE PTR [si],al
    8996:	20 04                	and    BYTE PTR [si],al
    8998:	00 43 61             	add    BYTE PTR [bp+di+0x61],al
    899b:	70 73                	jo     0x8a10
    899d:	74 6f                	je     0x8a0e
    899f:	6e                   	outs   dx,BYTE PTR ds:[si]
    89a0:	65 20 53 6f          	and    BYTE PTR gs:[bp+di+0x6f],dl
    89a4:	66 74 77             	data32 je 0x8a1e
    89a7:	61                   	popa
    89a8:	72 65                	jb     0x8a0f
    89aa:	00 20                	add    BYTE PTR [bx+si],ah
    89ac:	20 20                	and    BYTE PTR [bx+si],ah
    89ae:	20 20                	and    BYTE PTR [bx+si],ah
    89b0:	20 20                	and    BYTE PTR [bx+si],ah
    89b2:	20 20                	and    BYTE PTR [bx+si],ah
    89b4:	20 31                	and    BYTE PTR [bx+di],dh
    89b6:	39 39                	cmp    WORD PTR [bx+di],di
    89b8:	34 00                	xor    al,0x0
    89ba:	20 50 47             	and    BYTE PTR [bx+si+0x47],dl
    89bd:	55                   	push   bp
    89be:	50                   	push   ax
    89bf:	20 1e 20 20          	and    BYTE PTR ds:0x2020,bl
    89c3:	20 50 47             	and    BYTE PTR [bx+si+0x47],dl
    89c6:	44                   	inc    sp
    89c7:	4e                   	dec    si
    89c8:	20 1f                	and    BYTE PTR [bx],bl
    89ca:	20 20                	and    BYTE PTR [bx+si],ah
    89cc:	20 20                	and    BYTE PTR [bx+si],ah
    89ce:	4c                   	dec    sp
    89cf:	69 6e 65 23 20       	imul   bp,WORD PTR [bp+0x65],0x2023
    89d4:	20 20                	and    BYTE PTR [bx+si],ah
    89d6:	20 20                	and    BYTE PTR [bx+si],ah
    89d8:	20 20                	and    BYTE PTR [bx+si],ah
    89da:	20 20                	and    BYTE PTR [bx+si],ah
    89dc:	45                   	inc    bp
    89dd:	53                   	push   bx
    89de:	43                   	inc    bx
    89df:	20 e4                	and    ah,ah
    89e1:	20 20                	and    BYTE PTR [bx+si],ah
    89e3:	20 20                	and    BYTE PTR [bx+si],ah
    89e5:	20 20                	and    BYTE PTR [bx+si],ah
    89e7:	20 54 6f             	and    BYTE PTR [si+0x6f],dl
    89ea:	74 61                	je     0x8a4d
    89ec:	6c                   	ins    BYTE PTR es:[di],dx
    89ed:	20 4c 69             	and    BYTE PTR [si+0x69],cl
    89f0:	6e                   	outs   dx,BYTE PTR ds:[si]
    89f1:	65 73 20             	gs jae 0x8a14
    89f4:	20 20                	and    BYTE PTR [bx+si],ah
    89f6:	20 20                	and    BYTE PTR [bx+si],ah
    89f8:	20 20                	and    BYTE PTR [bx+si],ah
    89fa:	20 20                	and    BYTE PTR [bx+si],ah
    89fc:	55                   	push   bp
    89fd:	50                   	push   ax
    89fe:	20 18                	and    BYTE PTR [bx+si],bl
    8a00:	20 20                	and    BYTE PTR [bx+si],ah
    8a02:	44                   	inc    sp
    8a03:	4f                   	dec    di
    8a04:	57                   	push   di
    8a05:	4e                   	dec    si
    8a06:	20 19                	and    BYTE PTR [bx+di],bl
    8a08:	00 1e 00 1f          	add    BYTE PTR ds:0x1f00,bl
    8a0c:	00 e4                	add    ah,ah
    8a0e:	00 18                	add    BYTE PTR [bx+si],bl
    8a10:	00 19                	add    BYTE PTR [bx+di],bl
    8a12:	00 25                	add    BYTE PTR [di],ah
    8a14:	34 64                	xor    al,0x64
    8a16:	00 25                	add    BYTE PTR [di],ah
    8a18:	34 64                	xor    al,0x64
    8a1a:	00 00                	add    BYTE PTR [bx+si],al
    8a1c:	ff 00                	inc    WORD PTR [bx+si]
    8a1e:	76 25                	jbe    0x8a45
    8a20:	86 25                	xchg   BYTE PTR [di],ah
    8a22:	8b 25                	mov    sp,WORD PTR [di]
    8a24:	93                   	xchg   bx,ax
    8a25:	25 57 27             	and    ax,0x2757
    8a28:	52                   	push   dx
    8a29:	27                   	daa
    8a2a:	96                   	xchg   si,ax
    8a2b:	27                   	daa
    8a2c:	98                   	cbw
    8a2d:	25 d7 40             	and    ax,0x40d7
    8a30:	e3 0e                	jcxz   0x8a40
    8a32:	e3 0e                	jcxz   0x8a42
    8a34:	e3 0e                	jcxz   0x8a44
    8a36:	e3 0e                	jcxz   0x8a46
    8a38:	2a 2b                	sub    ch,BYTE PTR [bp+di]
    8a3a:	2f                   	das
    8a3b:	2b 6a 2b             	sub    bp,WORD PTR [bp+si+0x2b]
    8a3e:	3b 2b                	cmp    bp,WORD PTR [bp+di]
    8a40:	57                   	push   di
    8a41:	14 7c                	adc    al,0x7c
    8a43:	14 95                	adc    al,0x95
    8a45:	14 8d                	adc    al,0x8d
    8a47:	8d 8d 8d 01          	lea    cx,[di+0x18d]
    8a4b:	01 01                	add    WORD PTR [bx+di],ax
    8a4d:	8d 01                	lea    ax,[bx+di]
    8a4f:	00 00                	add    BYTE PTR [bx+si],al
    8a51:	00 00                	add    BYTE PTR [bx+si],al
    8a53:	01 01                	add    WORD PTR [bx+di],ax
    8a55:	05 05 00             	add    ax,0x5
    8a58:	ff                   	(bad)
    8a59:	ff                   	(bad)
    8a5a:	ff                   	(bad)
    8a5b:	ff                   	(bad)
    8a5c:	ff                   	(bad)
    8a5d:	ff                   	(bad)
    8a5e:	ff                   	(bad)
    8a5f:	ff                   	(bad)
    8a60:	ff                   	(bad)
    8a61:	ff                   	(bad)
    8a62:	ff                   	(bad)
    8a63:	ff                   	(bad)
    8a64:	ff                   	(bad)
    8a65:	ff                   	(bad)
    8a66:	ff                   	(bad)
    8a67:	ff 07                	inc    WORD PTR [bx]
    8a69:	07                   	pop    es
    8a6a:	00 00                	add    BYTE PTR [bx+si],al
    8a6c:	00 00                	add    BYTE PTR [bx+si],al
    8a6e:	00 19                	add    BYTE PTR [bx+di],bl
    8a70:	07                   	pop    es
    8a71:	07                   	pop    es
    8a72:	00 00                	add    BYTE PTR [bx+si],al
    8a74:	00 00                	add    BYTE PTR [bx+si],al
    8a76:	00 00                	add    BYTE PTR [bx+si],al
    8a78:	28 19                	sub    BYTE PTR [bx+di],bl
    8a7a:	40                   	inc    ax
    8a7b:	01 c8                	add    ax,cx
    8a7d:	00 00                	add    BYTE PTR [bx+si],al
    8a7f:	b8 0f 00             	mov    ax,0xf
    8a82:	02 80 00 00          	add    al,BYTE PTR [bx+si+0x0]
    8a86:	07                   	pop    es
    8a87:	00 00                	add    BYTE PTR [bx+si],al
    8a89:	00 00                	add    BYTE PTR [bx+si],al
    8a8b:	00 00                	add    BYTE PTR [bx+si],al
    8a8d:	00 00                	add    BYTE PTR [bx+si],al
    8a8f:	00 e3                	add    bl,ah
    8a91:	0e                   	push   cs
    8a92:	e3 0e                	jcxz   0x8aa2
    8a94:	e3 0e                	jcxz   0x8aa4
    8a96:	e3 0e                	jcxz   0x8aa6
    8a98:	e3 0e                	jcxz   0x8aa8
    8a9a:	e3 0e                	jcxz   0x8aaa
    8a9c:	01 01                	add    WORD PTR [bx+di],ax
    8a9e:	28 00                	sub    BYTE PTR [bx+si],al
    8aa0:	80 01 08             	add    BYTE PTR [bx+di],0x8
    8aa3:	00 03                	add    BYTE PTR [bp+di],al
    8aa5:	07                   	pop    es
    8aa6:	00 d5                	add    ch,dl
    8aa8:	00 33                	add    BYTE PTR [bp+di],dh
    8aaa:	01 e3                	add    bx,sp
    8aac:	0e                   	push   cs
    8aad:	e3 0e                	jcxz   0x8abd
    8aaf:	e3 0e                	jcxz   0x8abf
    8ab1:	e3 0e                	jcxz   0x8ac1
    8ab3:	e3 0e                	jcxz   0x8ac3
    8ab5:	e3 0e                	jcxz   0x8ac5
    8ab7:	e3 0e                	jcxz   0x8ac7
    8ab9:	e3 0e                	jcxz   0x8ac9
    8abb:	e3 0e                	jcxz   0x8acb
    8abd:	e3 0e                	jcxz   0x8acd
    8abf:	e3 0e                	jcxz   0x8acf
    8ac1:	e3 0e                	jcxz   0x8ad1
    8ac3:	e3 0e                	jcxz   0x8ad3
    8ac5:	e3 0e                	jcxz   0x8ad5
    8ac7:	e3 0e                	jcxz   0x8ad7
    8ac9:	e3 0e                	jcxz   0x8ad9
    8acb:	e3 0e                	jcxz   0x8adb
    8acd:	e3 0e                	jcxz   0x8add
    8acf:	e3 0e                	jcxz   0x8adf
    8ad1:	e3 0e                	jcxz   0x8ae1
    8ad3:	e3 0e                	jcxz   0x8ae3
    8ad5:	e3 0e                	jcxz   0x8ae5
    8ad7:	e3 0e                	jcxz   0x8ae7
    8ad9:	e3 0e                	jcxz   0x8ae9
    8adb:	00 01                	add    BYTE PTR [bx+di],al
    8add:	00 00                	add    BYTE PTR [bx+si],al
    8adf:	00 06 02 00          	add    BYTE PTR ds:0x2,al
    8ae3:	00 00                	add    BYTE PTR [bx+si],al
    8ae5:	00 05                	add    BYTE PTR [di],al
    8ae7:	00 00                	add    BYTE PTR [bx+si],al
    8ae9:	00 00                	add    BYTE PTR [bx+si],al
    8aeb:	00 00                	add    BYTE PTR [bx+si],al
    8aed:	00 00                	add    BYTE PTR [bx+si],al
    8aef:	00 00                	add    BYTE PTR [bx+si],al
    8af1:	00 00                	add    BYTE PTR [bx+si],al
    8af3:	00 00                	add    BYTE PTR [bx+si],al
    8af5:	00 00                	add    BYTE PTR [bx+si],al
    8af7:	00 00                	add    BYTE PTR [bx+si],al
    8af9:	00 00                	add    BYTE PTR [bx+si],al
    8afb:	00 00                	add    BYTE PTR [bx+si],al
    8afd:	00 5f 43             	add    BYTE PTR [bx+0x43],bl
    8b00:	5f                   	pop    di
    8b01:	46                   	inc    si
    8b02:	49                   	dec    cx
    8b03:	4c                   	dec    sp
    8b04:	45                   	inc    bp
    8b05:	5f                   	pop    di
    8b06:	49                   	dec    cx
    8b07:	4e                   	dec    si
    8b08:	46                   	inc    si
    8b09:	4f                   	dec    di
    8b0a:	3d 00 00             	cmp    ax,0x0
    8b0d:	00 00                	add    BYTE PTR [bx+si],al
    8b0f:	00 00                	add    BYTE PTR [bx+si],al
    8b11:	00 00                	add    BYTE PTR [bx+si],al
    8b13:	00 00                	add    BYTE PTR [bx+si],al
    8b15:	00 00                	add    BYTE PTR [bx+si],al
    8b17:	00 00                	add    BYTE PTR [bx+si],al
    8b19:	00 00                	add    BYTE PTR [bx+si],al
    8b1b:	00 00                	add    BYTE PTR [bx+si],al
    8b1d:	00 00                	add    BYTE PTR [bx+si],al
    8b1f:	00 00                	add    BYTE PTR [bx+si],al
    8b21:	00 00                	add    BYTE PTR [bx+si],al
    8b23:	00 00                	add    BYTE PTR [bx+si],al
    8b25:	00 00                	add    BYTE PTR [bx+si],al
    8b27:	00 14                	add    BYTE PTR [si],dl
    8b29:	00 81 81 81          	add    BYTE PTR [bx+di-0x7e7f],al
    8b2d:	01 01                	add    WORD PTR [bx+di],ax
    8b2f:	00 00                	add    BYTE PTR [bx+si],al
    8b31:	00 00                	add    BYTE PTR [bx+si],al
    8b33:	00 00                	add    BYTE PTR [bx+si],al
    8b35:	00 00                	add    BYTE PTR [bx+si],al
    8b37:	00 00                	add    BYTE PTR [bx+si],al
    8b39:	00 00                	add    BYTE PTR [bx+si],al
    8b3b:	00 00                	add    BYTE PTR [bx+si],al
    8b3d:	00 00                	add    BYTE PTR [bx+si],al
    8b3f:	00 00                	add    BYTE PTR [bx+si],al
    8b41:	00 00                	add    BYTE PTR [bx+si],al
    8b43:	00 00                	add    BYTE PTR [bx+si],al
    8b45:	00 00                	add    BYTE PTR [bx+si],al
    8b47:	00 0c                	add    BYTE PTR [si],cl
    8b49:	03 84 08 00          	add    ax,WORD PTR [si+0x8]
    8b4d:	00 00                	add    BYTE PTR [bx+si],al
    8b4f:	00 00                	add    BYTE PTR [bx+si],al
    8b51:	00 00                	add    BYTE PTR [bx+si],al
    8b53:	00 00                	add    BYTE PTR [bx+si],al
    8b55:	00 ff                	add    bh,bh
    8b57:	ff                   	(bad)
    8b58:	ff                   	(bad)
    8b59:	ff f0                	push   ax
    8b5b:	09 5c 00             	or     WORD PTR [si+0x0],bx
    8b5e:	5c                   	pop    sp
    8b5f:	00 ff                	add    bh,bh
    8b61:	ff 00                	inc    WORD PTR [bx+si]
    8b63:	00 00                	add    BYTE PTR [bx+si],al
    8b65:	00 00                	add    BYTE PTR [bx+si],al
    8b67:	00 00                	add    BYTE PTR [bx+si],al
    8b69:	00 00                	add    BYTE PTR [bx+si],al
    8b6b:	16                   	push   ss
    8b6c:	02 02                	add    al,BYTE PTR [bp+si]
    8b6e:	18 0d                	sbb    BYTE PTR [di],cl
    8b70:	09 0c                	or     WORD PTR [si],cx
    8b72:	0c 0c                	or     al,0xc
    8b74:	07                   	pop    es
    8b75:	08 16 16 ff          	or     BYTE PTR ds:0xff16,dl
    8b79:	02 0d                	add    cl,BYTE PTR [di]
    8b7b:	12 02                	adc    al,BYTE PTR [bp+si]
    8b7d:	ff 00                	inc    WORD PTR [bx+si]
    8b7f:	00 00                	add    BYTE PTR [bx+si],al
    8b81:	00 00                	add    BYTE PTR [bx+si],al
    8b83:	00 00                	add    BYTE PTR [bx+si],al
    8b85:	00 00                	add    BYTE PTR [bx+si],al
    8b87:	00 01                	add    BYTE PTR [bx+di],al
    8b89:	00 00                	add    BYTE PTR [bx+si],al
    8b8b:	00 00                	add    BYTE PTR [bx+si],al
    8b8d:	00 00                	add    BYTE PTR [bx+si],al
    8b8f:	00 00                	add    BYTE PTR [bx+si],al
    8b91:	00 00                	add    BYTE PTR [bx+si],al
    8b93:	00 02                	add    BYTE PTR [bp+si],al
    8b95:	01 00                	add    WORD PTR [bx+si],ax
    8b97:	00 00                	add    BYTE PTR [bx+si],al
    8b99:	00 00                	add    BYTE PTR [bx+si],al
    8b9b:	00 00                	add    BYTE PTR [bx+si],al
    8b9d:	00 00                	add    BYTE PTR [bx+si],al
    8b9f:	00 02                	add    BYTE PTR [bp+si],al
    8ba1:	02 53 04             	add    dl,BYTE PTR [bp+di+0x4]
    8ba4:	84 08                	test   BYTE PTR [bx+si],cl
    8ba6:	00 00                	add    BYTE PTR [bx+si],al
    8ba8:	53                   	push   bx
    8ba9:	04 84                	add    al,0x84
    8bab:	08 84 03 00          	or     BYTE PTR [si+0x3],al
    8baf:	00 00                	add    BYTE PTR [bx+si],al
    8bb1:	00 00                	add    BYTE PTR [bx+si],al
    8bb3:	00 00                	add    BYTE PTR [bx+si],al
    8bb5:	00 00                	add    BYTE PTR [bx+si],al
    8bb7:	00 02                	add    BYTE PTR [bp+si],al
    8bb9:	04 00                	add    al,0x0
    8bbb:	00 00                	add    BYTE PTR [bx+si],al
    8bbd:	00 00                	add    BYTE PTR [bx+si],al
    8bbf:	00 00                	add    BYTE PTR [bx+si],al
    8bc1:	00 00                	add    BYTE PTR [bx+si],al
    8bc3:	00 00                	add    BYTE PTR [bx+si],al
    8bc5:	00 00                	add    BYTE PTR [bx+si],al
    8bc7:	00 00                	add    BYTE PTR [bx+si],al
    8bc9:	00 00                	add    BYTE PTR [bx+si],al
    8bcb:	00 00                	add    BYTE PTR [bx+si],al
    8bcd:	00 00                	add    BYTE PTR [bx+si],al
    8bcf:	00 00                	add    BYTE PTR [bx+si],al
    8bd1:	00 00                	add    BYTE PTR [bx+si],al
    8bd3:	00 00                	add    BYTE PTR [bx+si],al
    8bd5:	00 00                	add    BYTE PTR [bx+si],al
    8bd7:	00 00                	add    BYTE PTR [bx+si],al
    8bd9:	00 00                	add    BYTE PTR [bx+si],al
    8bdb:	00 00                	add    BYTE PTR [bx+si],al
    8bdd:	00 00                	add    BYTE PTR [bx+si],al
    8bdf:	00 00                	add    BYTE PTR [bx+si],al
    8be1:	00 00                	add    BYTE PTR [bx+si],al
    8be3:	00 00                	add    BYTE PTR [bx+si],al
    8be5:	00 00                	add    BYTE PTR [bx+si],al
    8be7:	00 00                	add    BYTE PTR [bx+si],al
    8be9:	00 00                	add    BYTE PTR [bx+si],al
    8beb:	00 00                	add    BYTE PTR [bx+si],al
    8bed:	00 00                	add    BYTE PTR [bx+si],al
    8bef:	00 00                	add    BYTE PTR [bx+si],al
    8bf1:	00 00                	add    BYTE PTR [bx+si],al
    8bf3:	00 00                	add    BYTE PTR [bx+si],al
    8bf5:	00 00                	add    BYTE PTR [bx+si],al
    8bf7:	00 00                	add    BYTE PTR [bx+si],al
    8bf9:	00 00                	add    BYTE PTR [bx+si],al
    8bfb:	00 00                	add    BYTE PTR [bx+si],al
    8bfd:	00 00                	add    BYTE PTR [bx+si],al
    8bff:	00 00                	add    BYTE PTR [bx+si],al
    8c01:	00 00                	add    BYTE PTR [bx+si],al
    8c03:	00 00                	add    BYTE PTR [bx+si],al
    8c05:	00 00                	add    BYTE PTR [bx+si],al
    8c07:	00 00                	add    BYTE PTR [bx+si],al
    8c09:	00 00                	add    BYTE PTR [bx+si],al
    8c0b:	00 00                	add    BYTE PTR [bx+si],al
    8c0d:	00 00                	add    BYTE PTR [bx+si],al
    8c0f:	00 00                	add    BYTE PTR [bx+si],al
    8c11:	00 00                	add    BYTE PTR [bx+si],al
    8c13:	00 00                	add    BYTE PTR [bx+si],al
    8c15:	00 00                	add    BYTE PTR [bx+si],al
    8c17:	00 00                	add    BYTE PTR [bx+si],al
    8c19:	00 00                	add    BYTE PTR [bx+si],al
    8c1b:	00 00                	add    BYTE PTR [bx+si],al
    8c1d:	00 00                	add    BYTE PTR [bx+si],al
    8c1f:	00 00                	add    BYTE PTR [bx+si],al
    8c21:	00 00                	add    BYTE PTR [bx+si],al
    8c23:	00 00                	add    BYTE PTR [bx+si],al
    8c25:	00 00                	add    BYTE PTR [bx+si],al
    8c27:	00 00                	add    BYTE PTR [bx+si],al
    8c29:	00 00                	add    BYTE PTR [bx+si],al
    8c2b:	00 00                	add    BYTE PTR [bx+si],al
    8c2d:	00 00                	add    BYTE PTR [bx+si],al
    8c2f:	00 00                	add    BYTE PTR [bx+si],al
    8c31:	00 00                	add    BYTE PTR [bx+si],al
    8c33:	00 00                	add    BYTE PTR [bx+si],al
    8c35:	00 00                	add    BYTE PTR [bx+si],al
    8c37:	00 00                	add    BYTE PTR [bx+si],al
    8c39:	00 00                	add    BYTE PTR [bx+si],al
    8c3b:	00 00                	add    BYTE PTR [bx+si],al
    8c3d:	00 00                	add    BYTE PTR [bx+si],al
    8c3f:	00 00                	add    BYTE PTR [bx+si],al
    8c41:	00 00                	add    BYTE PTR [bx+si],al
    8c43:	00 00                	add    BYTE PTR [bx+si],al
    8c45:	00 00                	add    BYTE PTR [bx+si],al
    8c47:	00 00                	add    BYTE PTR [bx+si],al
    8c49:	00 00                	add    BYTE PTR [bx+si],al
    8c4b:	00 00                	add    BYTE PTR [bx+si],al
    8c4d:	00 00                	add    BYTE PTR [bx+si],al
    8c4f:	00 00                	add    BYTE PTR [bx+si],al
    8c51:	00 00                	add    BYTE PTR [bx+si],al
    8c53:	00 00                	add    BYTE PTR [bx+si],al
    8c55:	00 00                	add    BYTE PTR [bx+si],al
    8c57:	00 00                	add    BYTE PTR [bx+si],al
    8c59:	00 00                	add    BYTE PTR [bx+si],al
    8c5b:	00 00                	add    BYTE PTR [bx+si],al
    8c5d:	00 00                	add    BYTE PTR [bx+si],al
    8c5f:	00 00                	add    BYTE PTR [bx+si],al
    8c61:	00 00                	add    BYTE PTR [bx+si],al
    8c63:	00 00                	add    BYTE PTR [bx+si],al
    8c65:	00 00                	add    BYTE PTR [bx+si],al
    8c67:	00 00                	add    BYTE PTR [bx+si],al
    8c69:	00 00                	add    BYTE PTR [bx+si],al
    8c6b:	00 00                	add    BYTE PTR [bx+si],al
    8c6d:	00 00                	add    BYTE PTR [bx+si],al
    8c6f:	00 00                	add    BYTE PTR [bx+si],al
    8c71:	00 00                	add    BYTE PTR [bx+si],al
    8c73:	00 00                	add    BYTE PTR [bx+si],al
    8c75:	00 00                	add    BYTE PTR [bx+si],al
    8c77:	00 00                	add    BYTE PTR [bx+si],al
    8c79:	00 00                	add    BYTE PTR [bx+si],al
    8c7b:	00 00                	add    BYTE PTR [bx+si],al
    8c7d:	00 00                	add    BYTE PTR [bx+si],al
    8c7f:	00 00                	add    BYTE PTR [bx+si],al
    8c81:	00 00                	add    BYTE PTR [bx+si],al
    8c83:	00 00                	add    BYTE PTR [bx+si],al
    8c85:	00 00                	add    BYTE PTR [bx+si],al
    8c87:	00 00                	add    BYTE PTR [bx+si],al
    8c89:	00 00                	add    BYTE PTR [bx+si],al
    8c8b:	00 00                	add    BYTE PTR [bx+si],al
    8c8d:	00 00                	add    BYTE PTR [bx+si],al
    8c8f:	00 00                	add    BYTE PTR [bx+si],al
    8c91:	00 00                	add    BYTE PTR [bx+si],al
    8c93:	00 01                	add    BYTE PTR [bx+di],al
    8c95:	00 00                	add    BYTE PTR [bx+si],al
    8c97:	00 00                	add    BYTE PTR [bx+si],al
    8c99:	00 00                	add    BYTE PTR [bx+si],al
    8c9b:	00 00                	add    BYTE PTR [bx+si],al
    8c9d:	00 00                	add    BYTE PTR [bx+si],al
    8c9f:	00 00                	add    BYTE PTR [bx+si],al
    8ca1:	00 00                	add    BYTE PTR [bx+si],al
    8ca3:	00 00                	add    BYTE PTR [bx+si],al
    8ca5:	00 00                	add    BYTE PTR [bx+si],al
    8ca7:	00 00                	add    BYTE PTR [bx+si],al
    8ca9:	00 00                	add    BYTE PTR [bx+si],al
    8cab:	00 00                	add    BYTE PTR [bx+si],al
    8cad:	00 00                	add    BYTE PTR [bx+si],al
    8caf:	00 00                	add    BYTE PTR [bx+si],al
    8cb1:	00 00                	add    BYTE PTR [bx+si],al
    8cb3:	00 00                	add    BYTE PTR [bx+si],al
    8cb5:	00 00                	add    BYTE PTR [bx+si],al
    8cb7:	00 00                	add    BYTE PTR [bx+si],al
    8cb9:	00 00                	add    BYTE PTR [bx+si],al
    8cbb:	00 00                	add    BYTE PTR [bx+si],al
    8cbd:	00 00                	add    BYTE PTR [bx+si],al
    8cbf:	00 00                	add    BYTE PTR [bx+si],al
    8cc1:	00 00                	add    BYTE PTR [bx+si],al
    8cc3:	00 00                	add    BYTE PTR [bx+si],al
    8cc5:	00 00                	add    BYTE PTR [bx+si],al
    8cc7:	00 00                	add    BYTE PTR [bx+si],al
    8cc9:	00 00                	add    BYTE PTR [bx+si],al
    8ccb:	00 00                	add    BYTE PTR [bx+si],al
    8ccd:	00 00                	add    BYTE PTR [bx+si],al
    8ccf:	00 00                	add    BYTE PTR [bx+si],al
    8cd1:	00 00                	add    BYTE PTR [bx+si],al
    8cd3:	00 00                	add    BYTE PTR [bx+si],al
    8cd5:	00 00                	add    BYTE PTR [bx+si],al
    8cd7:	00 00                	add    BYTE PTR [bx+si],al
    8cd9:	00 00                	add    BYTE PTR [bx+si],al
    8cdb:	00 00                	add    BYTE PTR [bx+si],al
    8cdd:	00 00                	add    BYTE PTR [bx+si],al
    8cdf:	00 00                	add    BYTE PTR [bx+si],al
    8ce1:	00 00                	add    BYTE PTR [bx+si],al
    8ce3:	00 00                	add    BYTE PTR [bx+si],al
    8ce5:	00 00                	add    BYTE PTR [bx+si],al
    8ce7:	00 00                	add    BYTE PTR [bx+si],al
    8ce9:	00 00                	add    BYTE PTR [bx+si],al
    8ceb:	00 00                	add    BYTE PTR [bx+si],al
    8ced:	00 00                	add    BYTE PTR [bx+si],al
    8cef:	00 00                	add    BYTE PTR [bx+si],al
    8cf1:	00 00                	add    BYTE PTR [bx+si],al
    8cf3:	00 00                	add    BYTE PTR [bx+si],al
    8cf5:	00 00                	add    BYTE PTR [bx+si],al
    8cf7:	00 00                	add    BYTE PTR [bx+si],al
    8cf9:	00 00                	add    BYTE PTR [bx+si],al
    8cfb:	00 00                	add    BYTE PTR [bx+si],al
    8cfd:	00 00                	add    BYTE PTR [bx+si],al
    8cff:	00 00                	add    BYTE PTR [bx+si],al
    8d01:	00 00                	add    BYTE PTR [bx+si],al
    8d03:	00 00                	add    BYTE PTR [bx+si],al
    8d05:	00 00                	add    BYTE PTR [bx+si],al
    8d07:	00 00                	add    BYTE PTR [bx+si],al
    8d09:	00 00                	add    BYTE PTR [bx+si],al
    8d0b:	00 00                	add    BYTE PTR [bx+si],al
    8d0d:	00 00                	add    BYTE PTR [bx+si],al
    8d0f:	00 00                	add    BYTE PTR [bx+si],al
    8d11:	00 00                	add    BYTE PTR [bx+si],al
    8d13:	00 00                	add    BYTE PTR [bx+si],al
    8d15:	00 00                	add    BYTE PTR [bx+si],al
    8d17:	00 00                	add    BYTE PTR [bx+si],al
    8d19:	00 00                	add    BYTE PTR [bx+si],al
    8d1b:	00 00                	add    BYTE PTR [bx+si],al
    8d1d:	00 00                	add    BYTE PTR [bx+si],al
    8d1f:	00 00                	add    BYTE PTR [bx+si],al
    8d21:	00 00                	add    BYTE PTR [bx+si],al
    8d23:	00 00                	add    BYTE PTR [bx+si],al
    8d25:	00 00                	add    BYTE PTR [bx+si],al
    8d27:	00 00                	add    BYTE PTR [bx+si],al
    8d29:	00 00                	add    BYTE PTR [bx+si],al
    8d2b:	00 00                	add    BYTE PTR [bx+si],al
    8d2d:	00 00                	add    BYTE PTR [bx+si],al
    8d2f:	00 00                	add    BYTE PTR [bx+si],al
    8d31:	00 00                	add    BYTE PTR [bx+si],al
    8d33:	00 00                	add    BYTE PTR [bx+si],al
    8d35:	00 00                	add    BYTE PTR [bx+si],al
    8d37:	00 00                	add    BYTE PTR [bx+si],al
    8d39:	00 00                	add    BYTE PTR [bx+si],al
    8d3b:	00 00                	add    BYTE PTR [bx+si],al
    8d3d:	00 00                	add    BYTE PTR [bx+si],al
    8d3f:	00 00                	add    BYTE PTR [bx+si],al
    8d41:	00 00                	add    BYTE PTR [bx+si],al
    8d43:	00 00                	add    BYTE PTR [bx+si],al
    8d45:	00 00                	add    BYTE PTR [bx+si],al
    8d47:	00 00                	add    BYTE PTR [bx+si],al
    8d49:	00 00                	add    BYTE PTR [bx+si],al
    8d4b:	00 00                	add    BYTE PTR [bx+si],al
    8d4d:	00 00                	add    BYTE PTR [bx+si],al
    8d4f:	00 00                	add    BYTE PTR [bx+si],al
    8d51:	00 00                	add    BYTE PTR [bx+si],al
    8d53:	00 00                	add    BYTE PTR [bx+si],al
    8d55:	00 00                	add    BYTE PTR [bx+si],al
    8d57:	00 00                	add    BYTE PTR [bx+si],al
    8d59:	00 00                	add    BYTE PTR [bx+si],al
    8d5b:	00 00                	add    BYTE PTR [bx+si],al
    8d5d:	00 22                	add    BYTE PTR [bp+si],ah
    8d5f:	04 84                	add    al,0x84
    8d61:	08 00                	or     BYTE PTR [bx+si],al
    8d63:	00 00                	add    BYTE PTR [bx+si],al
    8d65:	00 00                	add    BYTE PTR [bx+si],al
    8d67:	00 00                	add    BYTE PTR [bx+si],al
    8d69:	00 00                	add    BYTE PTR [bx+si],al
    8d6b:	00 00                	add    BYTE PTR [bx+si],al
    8d6d:	00 06 00 00          	add    BYTE PTR ds:0x0,al
    8d71:	06                   	push   es
    8d72:	00 01                	add    BYTE PTR [bx+di],al
    8d74:	00 00                	add    BYTE PTR [bx+si],al
    8d76:	10 00                	adc    BYTE PTR [bx+si],al
    8d78:	03 06 00 06          	add    ax,WORD PTR ds:0x600
    8d7c:	02 10                	add    dl,BYTE PTR [bx+si]
    8d7e:	04 45                	add    al,0x45
    8d80:	45                   	inc    bp
    8d81:	45                   	inc    bp
    8d82:	05 05 05             	add    ax,0x505
    8d85:	05 05 35             	add    ax,0x3505
    8d88:	30 00                	xor    BYTE PTR [bx+si],al
    8d8a:	50                   	push   ax
    8d8b:	00 00                	add    BYTE PTR [bx+si],al
    8d8d:	00 00                	add    BYTE PTR [bx+si],al
    8d8f:	20 20                	and    BYTE PTR [bx+si],ah
    8d91:	30 50 58             	xor    BYTE PTR [bx+si+0x58],dl
    8d94:	07                   	pop    es
    8d95:	08 00                	or     BYTE PTR [bx+si],al
    8d97:	30 30                	xor    BYTE PTR [bx+si],dh
    8d99:	30 57 50             	xor    BYTE PTR [bx+0x50],dl
    8d9c:	07                   	pop    es
    8d9d:	00 00                	add    BYTE PTR [bx+si],al
    8d9f:	20 20                	and    BYTE PTR [bx+si],ah
    8da1:	00 00                	add    BYTE PTR [bx+si],al
    8da3:	00 00                	add    BYTE PTR [bx+si],al
    8da5:	00 08                	add    BYTE PTR [bx+si],cl
    8da7:	60                   	pusha
    8da8:	60                   	pusha
    8da9:	60                   	pusha
    8daa:	60                   	pusha
    8dab:	60                   	pusha
    8dac:	60                   	pusha
    8dad:	00 00                	add    BYTE PTR [bx+si],al
    8daf:	70 70                	jo     0x8e21
    8db1:	78 78                	js     0x8e2b
    8db3:	78 78                	js     0x8e2d
    8db5:	08 07                	or     BYTE PTR [bx],al
    8db7:	08 00                	or     BYTE PTR [bx+si],al
    8db9:	00 07                	add    BYTE PTR [bx],al
    8dbb:	00 08                	add    BYTE PTR [bx+si],cl
    8dbd:	08 08                	or     BYTE PTR [bx+si],cl
    8dbf:	00 00                	add    BYTE PTR [bx+si],al
    8dc1:	08 00                	or     BYTE PTR [bx+si],al
    8dc3:	08 00                	or     BYTE PTR [bx+si],al
    8dc5:	00 08                	add    BYTE PTR [bx+si],cl
    8dc7:	28 6e 75             	sub    BYTE PTR [bp+0x75],ch
    8dca:	6c                   	ins    BYTE PTR es:[di],dx
    8dcb:	6c                   	ins    BYTE PTR es:[di],dx
    8dcc:	29 06 00 00          	sub    WORD PTR ds:0x0,ax
    8dd0:	00 00                	add    BYTE PTR [bx+si],al
    8dd2:	00 00                	add    BYTE PTR [bx+si],al
    8dd4:	00 00                	add    BYTE PTR [bx+si],al
    8dd6:	2a 08                	sub    cl,BYTE PTR [bx+si]
    8dd8:	40                   	inc    ax
    8dd9:	05 2a 08             	add    ax,0x82a
    8ddc:	40                   	inc    ax
    8ddd:	05 2a 08             	add    ax,0x82a
    8de0:	40                   	inc    ax
    8de1:	05 2a 08             	add    ax,0x82a
    8de4:	40                   	inc    ax
    8de5:	05 2a 08             	add    ax,0x82a
    8de8:	40                   	inc    ax
    8de9:	05 2a 08             	add    ax,0x82a
    8dec:	40                   	inc    ax
    8ded:	05 2a 08             	add    ax,0x82a
    8df0:	40                   	inc    ax
    8df1:	05 00 00             	add    ax,0x0
    8df4:	00 00                	add    BYTE PTR [bx+si],al
    8df6:	01 01                	add    WORD PTR [bx+di],ax
    8df8:	00 00                	add    BYTE PTR [bx+si],al
    8dfa:	00 00                	add    BYTE PTR [bx+si],al
    8dfc:	00 00                	add    BYTE PTR [bx+si],al
    8dfe:	00 20                	add    BYTE PTR [bx+si],ah
    8e00:	00 00                	add    BYTE PTR [bx+si],al
    8e02:	00 00                	add    BYTE PTR [bx+si],al
    8e04:	00 00                	add    BYTE PTR [bx+si],al
    8e06:	00 00                	add    BYTE PTR [bx+si],al
    8e08:	00 00                	add    BYTE PTR [bx+si],al
    8e0a:	00 00                	add    BYTE PTR [bx+si],al
    8e0c:	03 00                	add    ax,WORD PTR [bx+si]
    8e0e:	1c 07                	sbb    al,0x7
    8e10:	28 01                	sub    BYTE PTR [bx+di],al
    8e12:	9a 07 28 01 00       	call   0x1:0x2807
    8e17:	00 f8                	add    al,bh
    8e19:	00 f8                	add    al,bh
    8e1b:	00 f8                	add    al,bh
    8e1d:	00 00                	add    BYTE PTR [bx+si],al
    8e1f:	00 00                	add    BYTE PTR [bx+si],al
    8e21:	00 00                	add    BYTE PTR [bx+si],al
    8e23:	00 00                	add    BYTE PTR [bx+si],al
    8e25:	00 00                	add    BYTE PTR [bx+si],al
    8e27:	00 00                	add    BYTE PTR [bx+si],al
    8e29:	00 00                	add    BYTE PTR [bx+si],al
    8e2b:	00 00                	add    BYTE PTR [bx+si],al
    8e2d:	00 00                	add    BYTE PTR [bx+si],al
    8e2f:	00 00                	add    BYTE PTR [bx+si],al
    8e31:	00 f8                	add    al,bh
    8e33:	16                   	push   ss
    8e34:	40                   	inc    ax
    8e35:	05 38 07             	add    ax,0x738
    8e38:	38 07                	cmp    BYTE PTR [bx],al
    8e3a:	38 07                	cmp    BYTE PTR [bx],al
    8e3c:	38 07                	cmp    BYTE PTR [bx],al
    8e3e:	38 07                	cmp    BYTE PTR [bx],al
    8e40:	38 07                	cmp    BYTE PTR [bx],al
    8e42:	38 07                	cmp    BYTE PTR [bx],al
    8e44:	00 00                	add    BYTE PTR [bx+si],al
    8e46:	80 3f 00             	cmp    BYTE PTR [bx],0x0
    8e49:	00 80 43 00          	add    BYTE PTR [bx+si+0x43],al
    8e4d:	00 3c                	add    BYTE PTR [si],bh
    8e4f:	3c 4e                	cmp    al,0x4e
    8e51:	4d                   	dec    bp
    8e52:	53                   	push   bx
    8e53:	47                   	inc    di
    8e54:	3e 3e 00 00          	ds add BYTE PTR ds:[bx+si],al
    8e58:	52                   	push   dx
    8e59:	36 30 30             	xor    BYTE PTR ss:[bx+si],dh
    8e5c:	30 0d                	xor    BYTE PTR [di],cl
    8e5e:	0a 2d                	or     ch,BYTE PTR [di]
    8e60:	20 73 74             	and    BYTE PTR [bp+di+0x74],dh
    8e63:	61                   	popa
    8e64:	63 6b 20             	arpl   WORD PTR [bp+di+0x20],bp
    8e67:	6f                   	outs   dx,WORD PTR ds:[si]
    8e68:	76 65                	jbe    0x8ecf
    8e6a:	72 66                	jb     0x8ed2
    8e6c:	6c                   	ins    BYTE PTR es:[di],dx
    8e6d:	6f                   	outs   dx,WORD PTR ds:[si]
    8e6e:	77 0d                	ja     0x8e7d
    8e70:	0a 00                	or     al,BYTE PTR [bx+si]
    8e72:	03 00                	add    ax,WORD PTR [bx+si]
    8e74:	52                   	push   dx
    8e75:	36 30 30             	xor    BYTE PTR ss:[bx+si],dh
    8e78:	33 0d                	xor    cx,WORD PTR [di]
    8e7a:	0a 2d                	or     ch,BYTE PTR [di]
    8e7c:	20 69 6e             	and    BYTE PTR [bx+di+0x6e],ch
    8e7f:	74 65                	je     0x8ee6
    8e81:	67 65 72 20          	addr32 gs jb 0x8ea5
    8e85:	64 69 76 69 64 65    	imul   si,WORD PTR fs:[bp+0x69],0x6564
    8e8b:	20 62 79             	and    BYTE PTR [bp+si+0x79],ah
    8e8e:	20 30                	and    BYTE PTR [bx+si],dh
    8e90:	0d 0a 00             	or     ax,0xa
    8e93:	09 00                	or     WORD PTR [bx+si],ax
    8e95:	52                   	push   dx
    8e96:	36 30 30             	xor    BYTE PTR ss:[bx+si],dh
    8e99:	39 0d                	cmp    WORD PTR [di],cx
    8e9b:	0a 2d                	or     ch,BYTE PTR [di]
    8e9d:	20 6e 6f             	and    BYTE PTR [bp+0x6f],ch
    8ea0:	74 20                	je     0x8ec2
    8ea2:	65 6e                	outs   dx,BYTE PTR gs:[si]
    8ea4:	6f                   	outs   dx,WORD PTR ds:[si]
    8ea5:	75 67                	jne    0x8f0e
    8ea7:	68 20 73             	push   0x7320
    8eaa:	70 61                	jo     0x8f0d
    8eac:	63 65 20             	arpl   WORD PTR [di+0x20],sp
    8eaf:	66 6f                	outs   dx,DWORD PTR ds:[si]
    8eb1:	72 20                	jb     0x8ed3
    8eb3:	65 6e                	outs   dx,BYTE PTR gs:[si]
    8eb5:	76 69                	jbe    0x8f20
    8eb7:	72 6f                	jb     0x8f28
    8eb9:	6e                   	outs   dx,BYTE PTR ds:[si]
    8eba:	6d                   	ins    WORD PTR es:[di],dx
    8ebb:	65 6e                	outs   dx,BYTE PTR gs:[si]
    8ebd:	74 0d                	je     0x8ecc
    8ebf:	0a 00                	or     al,BYTE PTR [bx+si]
    8ec1:	fc                   	cld
    8ec2:	00 0d                	add    BYTE PTR [di],cl
    8ec4:	0a 00                	or     al,BYTE PTR [bx+si]
    8ec6:	ff 00                	inc    WORD PTR [bx+si]
    8ec8:	72 75                	jb     0x8f3f
    8eca:	6e                   	outs   dx,BYTE PTR ds:[si]
    8ecb:	2d 74 69             	sub    ax,0x6974
    8ece:	6d                   	ins    WORD PTR es:[di],dx
    8ecf:	65 20 65 72          	and    BYTE PTR gs:[di+0x72],ah
    8ed3:	72 6f                	jb     0x8f44
    8ed5:	72 20                	jb     0x8ef7
    8ed7:	00 02                	add    BYTE PTR [bp+si],al
    8ed9:	00 52 36             	add    BYTE PTR [bp+si+0x36],dl
    8edc:	30 30                	xor    BYTE PTR [bx+si],dh
    8ede:	32 0d                	xor    cl,BYTE PTR [di]
    8ee0:	0a 2d                	or     ch,BYTE PTR [di]
    8ee2:	20 66 6c             	and    BYTE PTR [bp+0x6c],ah
    8ee5:	6f                   	outs   dx,WORD PTR ds:[si]
    8ee6:	61                   	popa
    8ee7:	74 69                	je     0x8f52
    8ee9:	6e                   	outs   dx,BYTE PTR ds:[si]
    8eea:	67 2d 70 6f          	addr32 sub ax,0x6f70
    8eee:	69 6e 74 20 73       	imul   bp,WORD PTR [bp+0x74],0x7320
    8ef3:	75 70                	jne    0x8f65
    8ef5:	70 6f                	jo     0x8f66
    8ef7:	72 74                	jb     0x8f6d
    8ef9:	20 6e 6f             	and    BYTE PTR [bp+0x6f],ch
    8efc:	74 20                	je     0x8f1e
    8efe:	6c                   	ins    BYTE PTR es:[di],dx
    8eff:	6f                   	outs   dx,WORD PTR ds:[si]
    8f00:	61                   	popa
    8f01:	64 65 64 0d 0a 00    	fs gs fs or ax,0xa
    8f07:	01 00                	add    WORD PTR [bx+si],ax
    8f09:	52                   	push   dx
    8f0a:	36 30 30             	xor    BYTE PTR ss:[bx+si],dh
    8f0d:	31 0d                	xor    WORD PTR [di],cx
    8f0f:	0a 2d                	or     ch,BYTE PTR [di]
    8f11:	20 6e 75             	and    BYTE PTR [bp+0x75],ch
    8f14:	6c                   	ins    BYTE PTR es:[di],dx
    8f15:	6c                   	ins    BYTE PTR es:[di],dx
    8f16:	20 70 6f             	and    BYTE PTR [bx+si+0x6f],dh
    8f19:	69 6e 74 65 72       	imul   bp,WORD PTR [bp+0x74],0x7265
    8f1e:	20 61 73             	and    BYTE PTR [bx+di+0x73],ah
    8f21:	73 69                	jae    0x8f8c
    8f23:	67 6e                	outs   dx,BYTE PTR ds:[esi]
    8f25:	6d                   	ins    WORD PTR es:[di],dx
    8f26:	65 6e                	outs   dx,BYTE PTR gs:[si]
    8f28:	74 0d                	je     0x8f37
    8f2a:	0a 00                	or     al,BYTE PTR [bx+si]
    8f2c:	ff                   	(bad)
    8f2d:	ff                   	(bad)
    8f2e:	ff 00                	inc    WORD PTR [bx+si]
    8f30:	00 00                	add    BYTE PTR [bx+si],al
    8f32:	00 00                	add    BYTE PTR [bx+si],al
    8f34:	00 00                	add    BYTE PTR [bx+si],al
    8f36:	00 00                	add    BYTE PTR [bx+si],al
    8f38:	00 00                	add    BYTE PTR [bx+si],al
    8f3a:	00 00                	add    BYTE PTR [bx+si],al
    8f3c:	00 00                	add    BYTE PTR [bx+si],al
    8f3e:	00 00                	add    BYTE PTR [bx+si],al
    8f40:	00 00                	add    BYTE PTR [bx+si],al
    8f42:	00 00                	add    BYTE PTR [bx+si],al
    8f44:	00 00                	add    BYTE PTR [bx+si],al
    8f46:	00 00                	add    BYTE PTR [bx+si],al
    8f48:	00 00                	add    BYTE PTR [bx+si],al
    8f4a:	00 00                	add    BYTE PTR [bx+si],al
    8f4c:	00 00                	add    BYTE PTR [bx+si],al
    8f4e:	00 00                	add    BYTE PTR [bx+si],al
    8f50:	00 00                	add    BYTE PTR [bx+si],al
    8f52:	00 00                	add    BYTE PTR [bx+si],al
    8f54:	00 00                	add    BYTE PTR [bx+si],al
    8f56:	00 00                	add    BYTE PTR [bx+si],al
    8f58:	00 00                	add    BYTE PTR [bx+si],al
    8f5a:	00 00                	add    BYTE PTR [bx+si],al
    8f5c:	00 00                	add    BYTE PTR [bx+si],al
    8f5e:	00 00                	add    BYTE PTR [bx+si],al
    8f60:	00 00                	add    BYTE PTR [bx+si],al
    8f62:	00 00                	add    BYTE PTR [bx+si],al
    8f64:	00 00                	add    BYTE PTR [bx+si],al
    8f66:	00 00                	add    BYTE PTR [bx+si],al
    8f68:	00 00                	add    BYTE PTR [bx+si],al
    8f6a:	00 00                	add    BYTE PTR [bx+si],al
    8f6c:	00 00                	add    BYTE PTR [bx+si],al
    8f6e:	00 00                	add    BYTE PTR [bx+si],al
    8f70:	00 00                	add    BYTE PTR [bx+si],al
    8f72:	00 00                	add    BYTE PTR [bx+si],al
    8f74:	00 00                	add    BYTE PTR [bx+si],al
    8f76:	00 00                	add    BYTE PTR [bx+si],al
    8f78:	00 00                	add    BYTE PTR [bx+si],al
    8f7a:	00 00                	add    BYTE PTR [bx+si],al
    8f7c:	00 00                	add    BYTE PTR [bx+si],al
    8f7e:	00 00                	add    BYTE PTR [bx+si],al
    8f80:	00 00                	add    BYTE PTR [bx+si],al
    8f82:	00 00                	add    BYTE PTR [bx+si],al
    8f84:	00 00                	add    BYTE PTR [bx+si],al
    8f86:	00 00                	add    BYTE PTR [bx+si],al
    8f88:	00 00                	add    BYTE PTR [bx+si],al
    8f8a:	00 00                	add    BYTE PTR [bx+si],al
    8f8c:	00 00                	add    BYTE PTR [bx+si],al
    8f8e:	00 00                	add    BYTE PTR [bx+si],al
    8f90:	00 00                	add    BYTE PTR [bx+si],al
    8f92:	00 00                	add    BYTE PTR [bx+si],al
    8f94:	00 00                	add    BYTE PTR [bx+si],al
    8f96:	00 00                	add    BYTE PTR [bx+si],al
    8f98:	00 00                	add    BYTE PTR [bx+si],al
    8f9a:	00 00                	add    BYTE PTR [bx+si],al
    8f9c:	00 00                	add    BYTE PTR [bx+si],al
    8f9e:	00 00                	add    BYTE PTR [bx+si],al
    8fa0:	00 00                	add    BYTE PTR [bx+si],al
    8fa2:	00 00                	add    BYTE PTR [bx+si],al
    8fa4:	00 00                	add    BYTE PTR [bx+si],al
    8fa6:	00 00                	add    BYTE PTR [bx+si],al
    8fa8:	00 00                	add    BYTE PTR [bx+si],al
    8faa:	00 00                	add    BYTE PTR [bx+si],al
    8fac:	00 00                	add    BYTE PTR [bx+si],al
    8fae:	00 00                	add    BYTE PTR [bx+si],al
    8fb0:	00 00                	add    BYTE PTR [bx+si],al
    8fb2:	00 00                	add    BYTE PTR [bx+si],al
    8fb4:	00 00                	add    BYTE PTR [bx+si],al
    8fb6:	00 00                	add    BYTE PTR [bx+si],al
    8fb8:	00 00                	add    BYTE PTR [bx+si],al
    8fba:	00 00                	add    BYTE PTR [bx+si],al
    8fbc:	00 00                	add    BYTE PTR [bx+si],al
    8fbe:	00 00                	add    BYTE PTR [bx+si],al
    8fc0:	00 00                	add    BYTE PTR [bx+si],al
    8fc2:	00 00                	add    BYTE PTR [bx+si],al
    8fc4:	00 00                	add    BYTE PTR [bx+si],al
    8fc6:	00 00                	add    BYTE PTR [bx+si],al
    8fc8:	00 00                	add    BYTE PTR [bx+si],al
    8fca:	00 00                	add    BYTE PTR [bx+si],al
    8fcc:	00 00                	add    BYTE PTR [bx+si],al
    8fce:	00 00                	add    BYTE PTR [bx+si],al
    8fd0:	00 00                	add    BYTE PTR [bx+si],al
    8fd2:	00 00                	add    BYTE PTR [bx+si],al
    8fd4:	00 00                	add    BYTE PTR [bx+si],al
    8fd6:	00 00                	add    BYTE PTR [bx+si],al
    8fd8:	00 00                	add    BYTE PTR [bx+si],al
    8fda:	00 00                	add    BYTE PTR [bx+si],al
    8fdc:	00 00                	add    BYTE PTR [bx+si],al
    8fde:	00 00                	add    BYTE PTR [bx+si],al
    8fe0:	00 00                	add    BYTE PTR [bx+si],al
    8fe2:	00 00                	add    BYTE PTR [bx+si],al
    8fe4:	00 00                	add    BYTE PTR [bx+si],al
    8fe6:	00 00                	add    BYTE PTR [bx+si],al
    8fe8:	00 00                	add    BYTE PTR [bx+si],al
    8fea:	00 00                	add    BYTE PTR [bx+si],al
    8fec:	00 00                	add    BYTE PTR [bx+si],al
    8fee:	00 00                	add    BYTE PTR [bx+si],al
    8ff0:	00 00                	add    BYTE PTR [bx+si],al
    8ff2:	00 00                	add    BYTE PTR [bx+si],al
    8ff4:	00 00                	add    BYTE PTR [bx+si],al
    8ff6:	00 00                	add    BYTE PTR [bx+si],al
    8ff8:	00 00                	add    BYTE PTR [bx+si],al
    8ffa:	00 00                	add    BYTE PTR [bx+si],al
    8ffc:	00 00                	add    BYTE PTR [bx+si],al
    8ffe:	00 00                	add    BYTE PTR [bx+si],al
    9000:	00 00                	add    BYTE PTR [bx+si],al
    9002:	00 00                	add    BYTE PTR [bx+si],al
    9004:	00 00                	add    BYTE PTR [bx+si],al
    9006:	00 00                	add    BYTE PTR [bx+si],al
    9008:	00 00                	add    BYTE PTR [bx+si],al
    900a:	00 00                	add    BYTE PTR [bx+si],al
    900c:	00 00                	add    BYTE PTR [bx+si],al
    900e:	00 00                	add    BYTE PTR [bx+si],al
    9010:	00 00                	add    BYTE PTR [bx+si],al
    9012:	00 00                	add    BYTE PTR [bx+si],al
    9014:	00 00                	add    BYTE PTR [bx+si],al
    9016:	00 00                	add    BYTE PTR [bx+si],al
    9018:	00 00                	add    BYTE PTR [bx+si],al
    901a:	00 00                	add    BYTE PTR [bx+si],al
    901c:	00 00                	add    BYTE PTR [bx+si],al
    901e:	00 00                	add    BYTE PTR [bx+si],al
    9020:	00 00                	add    BYTE PTR [bx+si],al
    9022:	00 00                	add    BYTE PTR [bx+si],al
    9024:	00 00                	add    BYTE PTR [bx+si],al
    9026:	00 00                	add    BYTE PTR [bx+si],al
    9028:	00 00                	add    BYTE PTR [bx+si],al
    902a:	00 00                	add    BYTE PTR [bx+si],al
    902c:	00 00                	add    BYTE PTR [bx+si],al
    902e:	00 00                	add    BYTE PTR [bx+si],al
    9030:	00 00                	add    BYTE PTR [bx+si],al
    9032:	00 00                	add    BYTE PTR [bx+si],al
    9034:	00 00                	add    BYTE PTR [bx+si],al
    9036:	00 00                	add    BYTE PTR [bx+si],al
    9038:	00 00                	add    BYTE PTR [bx+si],al
    903a:	00 00                	add    BYTE PTR [bx+si],al
    903c:	00 00                	add    BYTE PTR [bx+si],al
    903e:	00 00                	add    BYTE PTR [bx+si],al
    9040:	00 00                	add    BYTE PTR [bx+si],al
    9042:	00 00                	add    BYTE PTR [bx+si],al
    9044:	00 00                	add    BYTE PTR [bx+si],al
    9046:	00 00                	add    BYTE PTR [bx+si],al
    9048:	00 00                	add    BYTE PTR [bx+si],al
    904a:	00 00                	add    BYTE PTR [bx+si],al
    904c:	00 00                	add    BYTE PTR [bx+si],al
    904e:	00 00                	add    BYTE PTR [bx+si],al
    9050:	00 00                	add    BYTE PTR [bx+si],al
    9052:	00 00                	add    BYTE PTR [bx+si],al
    9054:	00 00                	add    BYTE PTR [bx+si],al
    9056:	00 00                	add    BYTE PTR [bx+si],al
    9058:	00 00                	add    BYTE PTR [bx+si],al
    905a:	00 00                	add    BYTE PTR [bx+si],al
    905c:	00 00                	add    BYTE PTR [bx+si],al
    905e:	00 00                	add    BYTE PTR [bx+si],al
    9060:	00 00                	add    BYTE PTR [bx+si],al
    9062:	00 00                	add    BYTE PTR [bx+si],al
    9064:	00 00                	add    BYTE PTR [bx+si],al
    9066:	00 00                	add    BYTE PTR [bx+si],al
    9068:	00 00                	add    BYTE PTR [bx+si],al
    906a:	00 00                	add    BYTE PTR [bx+si],al
    906c:	00 00                	add    BYTE PTR [bx+si],al
    906e:	00 00                	add    BYTE PTR [bx+si],al
    9070:	00 00                	add    BYTE PTR [bx+si],al
    9072:	00 00                	add    BYTE PTR [bx+si],al
    9074:	00 00                	add    BYTE PTR [bx+si],al
    9076:	00 00                	add    BYTE PTR [bx+si],al
    9078:	00 00                	add    BYTE PTR [bx+si],al
    907a:	00 00                	add    BYTE PTR [bx+si],al
    907c:	00 00                	add    BYTE PTR [bx+si],al
    907e:	00 00                	add    BYTE PTR [bx+si],al
    9080:	00 00                	add    BYTE PTR [bx+si],al
    9082:	00 00                	add    BYTE PTR [bx+si],al
    9084:	00 00                	add    BYTE PTR [bx+si],al
    9086:	00 00                	add    BYTE PTR [bx+si],al
    9088:	00 00                	add    BYTE PTR [bx+si],al
    908a:	00 00                	add    BYTE PTR [bx+si],al
    908c:	00 00                	add    BYTE PTR [bx+si],al
    908e:	00 00                	add    BYTE PTR [bx+si],al
    9090:	00 00                	add    BYTE PTR [bx+si],al
    9092:	00 00                	add    BYTE PTR [bx+si],al
    9094:	00 00                	add    BYTE PTR [bx+si],al
    9096:	00 00                	add    BYTE PTR [bx+si],al
    9098:	00 00                	add    BYTE PTR [bx+si],al
    909a:	00 00                	add    BYTE PTR [bx+si],al
    909c:	00 00                	add    BYTE PTR [bx+si],al
    909e:	00 00                	add    BYTE PTR [bx+si],al
    90a0:	00 00                	add    BYTE PTR [bx+si],al
    90a2:	00 00                	add    BYTE PTR [bx+si],al
    90a4:	00 00                	add    BYTE PTR [bx+si],al
    90a6:	00 00                	add    BYTE PTR [bx+si],al
    90a8:	00 00                	add    BYTE PTR [bx+si],al
    90aa:	00 00                	add    BYTE PTR [bx+si],al
    90ac:	00 00                	add    BYTE PTR [bx+si],al
    90ae:	00 00                	add    BYTE PTR [bx+si],al
    90b0:	00 00                	add    BYTE PTR [bx+si],al
    90b2:	00 00                	add    BYTE PTR [bx+si],al
    90b4:	00 00                	add    BYTE PTR [bx+si],al
    90b6:	00 00                	add    BYTE PTR [bx+si],al
    90b8:	00 00                	add    BYTE PTR [bx+si],al
    90ba:	00 00                	add    BYTE PTR [bx+si],al
    90bc:	00 00                	add    BYTE PTR [bx+si],al
    90be:	00 00                	add    BYTE PTR [bx+si],al
    90c0:	00 00                	add    BYTE PTR [bx+si],al
    90c2:	00 00                	add    BYTE PTR [bx+si],al
    90c4:	00 00                	add    BYTE PTR [bx+si],al
    90c6:	00 00                	add    BYTE PTR [bx+si],al
    90c8:	00 00                	add    BYTE PTR [bx+si],al
    90ca:	00 00                	add    BYTE PTR [bx+si],al
    90cc:	00 00                	add    BYTE PTR [bx+si],al
    90ce:	00 00                	add    BYTE PTR [bx+si],al
    90d0:	00 00                	add    BYTE PTR [bx+si],al
    90d2:	00 00                	add    BYTE PTR [bx+si],al
    90d4:	00 00                	add    BYTE PTR [bx+si],al
    90d6:	00 00                	add    BYTE PTR [bx+si],al
    90d8:	00 00                	add    BYTE PTR [bx+si],al
    90da:	00 00                	add    BYTE PTR [bx+si],al
    90dc:	00 00                	add    BYTE PTR [bx+si],al
    90de:	00 00                	add    BYTE PTR [bx+si],al
    90e0:	00 00                	add    BYTE PTR [bx+si],al
    90e2:	00 00                	add    BYTE PTR [bx+si],al
    90e4:	00 00                	add    BYTE PTR [bx+si],al
    90e6:	00 00                	add    BYTE PTR [bx+si],al
    90e8:	00 00                	add    BYTE PTR [bx+si],al
    90ea:	00 00                	add    BYTE PTR [bx+si],al
    90ec:	00 00                	add    BYTE PTR [bx+si],al
    90ee:	00 00                	add    BYTE PTR [bx+si],al
    90f0:	00 00                	add    BYTE PTR [bx+si],al
    90f2:	00 00                	add    BYTE PTR [bx+si],al
    90f4:	00 00                	add    BYTE PTR [bx+si],al
    90f6:	00 00                	add    BYTE PTR [bx+si],al
    90f8:	00 00                	add    BYTE PTR [bx+si],al
    90fa:	00 00                	add    BYTE PTR [bx+si],al
    90fc:	00 00                	add    BYTE PTR [bx+si],al
    90fe:	00 00                	add    BYTE PTR [bx+si],al
    9100:	00 00                	add    BYTE PTR [bx+si],al
    9102:	00 00                	add    BYTE PTR [bx+si],al
    9104:	00 00                	add    BYTE PTR [bx+si],al
    9106:	00 00                	add    BYTE PTR [bx+si],al
    9108:	00 00                	add    BYTE PTR [bx+si],al
    910a:	00 00                	add    BYTE PTR [bx+si],al
    910c:	00 00                	add    BYTE PTR [bx+si],al
    910e:	00 00                	add    BYTE PTR [bx+si],al
    9110:	00 00                	add    BYTE PTR [bx+si],al
    9112:	00 00                	add    BYTE PTR [bx+si],al
    9114:	00 00                	add    BYTE PTR [bx+si],al
    9116:	00 00                	add    BYTE PTR [bx+si],al
    9118:	00 00                	add    BYTE PTR [bx+si],al
    911a:	00 00                	add    BYTE PTR [bx+si],al
    911c:	00 00                	add    BYTE PTR [bx+si],al
    911e:	00 00                	add    BYTE PTR [bx+si],al
    9120:	00 00                	add    BYTE PTR [bx+si],al
    9122:	00 00                	add    BYTE PTR [bx+si],al
    9124:	00 00                	add    BYTE PTR [bx+si],al
    9126:	00 00                	add    BYTE PTR [bx+si],al
    9128:	00 00                	add    BYTE PTR [bx+si],al
    912a:	00 00                	add    BYTE PTR [bx+si],al
    912c:	00 00                	add    BYTE PTR [bx+si],al
