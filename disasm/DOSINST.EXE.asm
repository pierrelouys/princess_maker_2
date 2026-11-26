; DOSINST.EXE
; Type: DOS MZ executable
; Source: data/DOSINST.EXE
; File size: 46748 bytes
; SHA-256: b8b7be9a9584647b13ac11d1b19677f3031d6522a4c9361329167866d288316e
; Disassembler: GNU objdump (GNU Binutils for Debian) 2.44
; Mode: 16-bit x86 decode (GNU objdump -m i386 -M i8086,intel,addr16,data16)
; Coverage: byte-complete linear decode; code and embedded data are not separated automatically.
; This is static disassembly of the supplied on-disk bytes; no program was executed.
; MZ header: 3072 bytes; MZ-declared file size: 34720 bytes; load-module bytes: 31648.
; Initial entry CS:IP=0000:0000; load-module-relative linear entry offset 0x0.
; Initial stack SS:SP=07B2:0080.
; Relocation table: 618 records at file offset 0x3E; fixups are not applied (see docs/dos-disassembly.md).
; Trailing overlay: 12028 bytes at file offset 0x87A0; retained in original data/DOSINST.EXE, not decoded as MZ load-module code.

Disassembly of section .data:

00000000 <.data>:
       0:	ba 55 07             	mov    dx,0x755
       3:	2e 89 16 84 02       	mov    WORD PTR cs:0x284,dx
       8:	b4 30                	mov    ah,0x30
       a:	cd 21                	int    0x21
       c:	8b 2e 02 00          	mov    bp,WORD PTR ds:0x2
      10:	8b 1e 2c 00          	mov    bx,WORD PTR ds:0x2c
      14:	8e da                	mov    ds,dx
      16:	a3 7d 00             	mov    ds:0x7d,ax
      19:	8c 06 7b 00          	mov    WORD PTR ds:0x7b,es
      1d:	89 1e 77 00          	mov    WORD PTR ds:0x77,bx
      21:	89 2e 8f 00          	mov    WORD PTR ds:0x8f,bp
      25:	e8 43 01             	call   0x16b
      28:	a1 77 00             	mov    ax,ds:0x77
      2b:	8e c0                	mov    es,ax
      2d:	33 c0                	xor    ax,ax
      2f:	8b d8                	mov    bx,ax
      31:	8b f8                	mov    di,ax
      33:	b9 ff 7f             	mov    cx,0x7fff
      36:	fc                   	cld
      37:	f2 ae                	repnz scas al,BYTE PTR es:[di]
      39:	e3 43                	jcxz   0x7e
      3b:	43                   	inc    bx
      3c:	26 38 05             	cmp    BYTE PTR es:[di],al
      3f:	75 f6                	jne    0x37
      41:	80 cd 80             	or     ch,0x80
      44:	f7 d9                	neg    cx
      46:	89 0e 75 00          	mov    WORD PTR ds:0x75,cx
      4a:	b9 02 00             	mov    cx,0x2
      4d:	d3 e3                	shl    bx,cl
      4f:	83 c3 10             	add    bx,0x10
      52:	83 e3 f0             	and    bx,0xfff0
      55:	89 1e 79 00          	mov    WORD PTR ds:0x79,bx
      59:	8c d2                	mov    dx,ss
      5b:	2b ea                	sub    bp,dx
      5d:	bf 55 07             	mov    di,0x755
      60:	8e c7                	mov    es,di
      62:	26 8b 3e d2 04       	mov    di,WORD PTR es:0x4d2
      67:	81 ff 00 02          	cmp    di,0x200
      6b:	73 08                	jae    0x75
      6d:	bf 00 02             	mov    di,0x200
      70:	26 89 3e d2 04       	mov    WORD PTR es:0x4d2,di
      75:	b1 04                	mov    cl,0x4
      77:	d3 ef                	shr    di,cl
      79:	47                   	inc    di
      7a:	3b ef                	cmp    bp,di
      7c:	73 03                	jae    0x81
      7e:	e9 ec 01             	jmp    0x26d
      81:	8b df                	mov    bx,di
      83:	03 da                	add    bx,dx
      85:	89 1e 87 00          	mov    WORD PTR ds:0x87,bx
      89:	89 1e 8b 00          	mov    WORD PTR ds:0x8b,bx
      8d:	a1 7b 00             	mov    ax,ds:0x7b
      90:	2b d8                	sub    bx,ax
      92:	8e c0                	mov    es,ax
      94:	b4 4a                	mov    ah,0x4a
      96:	57                   	push   di
      97:	cd 21                	int    0x21
      99:	5f                   	pop    di
      9a:	d3 e7                	shl    di,cl
      9c:	fa                   	cli
      9d:	8e d2                	mov    ss,dx
      9f:	8b e7                	mov    sp,di
      a1:	fb                   	sti
      a2:	b8 55 07             	mov    ax,0x755
      a5:	8e c0                	mov    es,ax
      a7:	26 89 3e d2 04       	mov    WORD PTR es:0x4d2,di
      ac:	83 3e b2 03 14       	cmp    WORD PTR ds:0x3b2,0x14
      b1:	76 47                	jbe    0xfa
      b3:	80 3e 7d 00 03       	cmp    BYTE PTR ds:0x7d,0x3
      b8:	72 40                	jb     0xfa
      ba:	77 07                	ja     0xc3
      bc:	80 3e 7e 00 1e       	cmp    BYTE PTR ds:0x7e,0x1e
      c1:	72 37                	jb     0xfa
      c3:	b8 01 58             	mov    ax,0x5801
      c6:	bb 02 00             	mov    bx,0x2
      c9:	cd 21                	int    0x21
      cb:	72 2a                	jb     0xf7
      cd:	b4 67                	mov    ah,0x67
      cf:	8b 1e b2 03          	mov    bx,WORD PTR ds:0x3b2
      d3:	cd 21                	int    0x21
      d5:	72 20                	jb     0xf7
      d7:	b4 48                	mov    ah,0x48
      d9:	bb 01 00             	mov    bx,0x1
      dc:	cd 21                	int    0x21
      de:	72 17                	jb     0xf7
      e0:	40                   	inc    ax
      e1:	a3 8f 00             	mov    ds:0x8f,ax
      e4:	48                   	dec    ax
      e5:	8e c0                	mov    es,ax
      e7:	b4 49                	mov    ah,0x49
      e9:	cd 21                	int    0x21
      eb:	72 0a                	jb     0xf7
      ed:	b8 01 58             	mov    ax,0x5801
      f0:	bb 00 00             	mov    bx,0x0
      f3:	cd 21                	int    0x21
      f5:	73 03                	jae    0xfa
      f7:	e9 73 01             	jmp    0x26d
      fa:	b4 00                	mov    ah,0x0
      fc:	cd 1a                	int    0x1a
      fe:	89 16 81 00          	mov    WORD PTR ds:0x81,dx
     102:	89 0e 83 00          	mov    WORD PTR ds:0x83,cx
     106:	0a c0                	or     al,al
     108:	74 0c                	je     0x116
     10a:	b8 40 00             	mov    ax,0x40
     10d:	8e c0                	mov    es,ax
     10f:	bb 70 00             	mov    bx,0x70
     112:	26 c6 07 01          	mov    BYTE PTR es:[bx],0x1
     116:	33 ed                	xor    bp,bp
     118:	2e 8e 06 84 02       	mov    es,WORD PTR cs:0x284
     11d:	be b0 05             	mov    si,0x5b0
     120:	bf c8 05             	mov    di,0x5c8
     123:	e8 ba 00             	call   0x1e0
     126:	ff 36 73 00          	push   WORD PTR ds:0x73
     12a:	ff 36 71 00          	push   WORD PTR ds:0x71
     12e:	ff 36 6f 00          	push   WORD PTR ds:0x6f
     132:	ff 36 6d 00          	push   WORD PTR ds:0x6d
     136:	ff 36 6b 00          	push   WORD PTR ds:0x6b
     13a:	9a 96 11 96 04       	call   0x496:0x1196
     13f:	50                   	push   ax
     140:	90                   	nop
     141:	0e                   	push   cs
     142:	e8 ec 02             	call   0x431
     145:	2e 8e 06 84 02       	mov    es,WORD PTR cs:0x284
     14a:	56                   	push   si
     14b:	57                   	push   di
     14c:	be c8 05             	mov    si,0x5c8
     14f:	bf c8 05             	mov    di,0x5c8
     152:	e8 cf 00             	call   0x224
     155:	5f                   	pop    di
     156:	5e                   	pop    si
     157:	cb                   	retf
     158:	cb                   	retf
     159:	8b ec                	mov    bp,sp
     15b:	b4 4c                	mov    ah,0x4c
     15d:	8a 46 04             	mov    al,BYTE PTR [bp+0x4]
     160:	cd 21                	int    0x21
     162:	b9 0e 00             	mov    cx,0xe
     165:	ba 2f 00             	mov    dx,0x2f
     168:	e9 08 01             	jmp    0x273
     16b:	1e                   	push   ds
     16c:	b8 00 35             	mov    ax,0x3500
     16f:	cd 21                	int    0x21
     171:	89 1e 5b 00          	mov    WORD PTR ds:0x5b,bx
     175:	8c 06 5d 00          	mov    WORD PTR ds:0x5d,es
     179:	b8 04 35             	mov    ax,0x3504
     17c:	cd 21                	int    0x21
     17e:	89 1e 5f 00          	mov    WORD PTR ds:0x5f,bx
     182:	8c 06 61 00          	mov    WORD PTR ds:0x61,es
     186:	b8 05 35             	mov    ax,0x3505
     189:	cd 21                	int    0x21
     18b:	89 1e 63 00          	mov    WORD PTR ds:0x63,bx
     18f:	8c 06 65 00          	mov    WORD PTR ds:0x65,es
     193:	b8 06 35             	mov    ax,0x3506
     196:	cd 21                	int    0x21
     198:	89 1e 67 00          	mov    WORD PTR ds:0x67,bx
     19c:	8c 06 69 00          	mov    WORD PTR ds:0x69,es
     1a0:	b8 00 25             	mov    ax,0x2500
     1a3:	8c ca                	mov    dx,cs
     1a5:	8e da                	mov    ds,dx
     1a7:	ba 62 01             	mov    dx,0x162
     1aa:	cd 21                	int    0x21
     1ac:	1f                   	pop    ds
     1ad:	c3                   	ret
     1ae:	1e                   	push   ds
     1af:	2e 8e 1e 84 02       	mov    ds,WORD PTR cs:0x284
     1b4:	1e                   	push   ds
     1b5:	b8 00 25             	mov    ax,0x2500
     1b8:	c5 16 5b 00          	lds    dx,DWORD PTR ds:0x5b
     1bc:	cd 21                	int    0x21
     1be:	1f                   	pop    ds
     1bf:	1e                   	push   ds
     1c0:	b8 04 25             	mov    ax,0x2504
     1c3:	c5 16 5f 00          	lds    dx,DWORD PTR ds:0x5f
     1c7:	cd 21                	int    0x21
     1c9:	1f                   	pop    ds
     1ca:	1e                   	push   ds
     1cb:	b8 05 25             	mov    ax,0x2505
     1ce:	c5 16 63 00          	lds    dx,DWORD PTR ds:0x63
     1d2:	cd 21                	int    0x21
     1d4:	1f                   	pop    ds
     1d5:	b8 06 25             	mov    ax,0x2506
     1d8:	c5 16 67 00          	lds    dx,DWORD PTR ds:0x67
     1dc:	cd 21                	int    0x21
     1de:	1f                   	pop    ds
     1df:	cb                   	retf
     1e0:	b8 00 01             	mov    ax,0x100
     1e3:	8b d7                	mov    dx,di
     1e5:	8b de                	mov    bx,si
     1e7:	3b df                	cmp    bx,di
     1e9:	74 19                	je     0x204
     1eb:	26 80 3f ff          	cmp    BYTE PTR es:[bx],0xff
     1ef:	74 0e                	je     0x1ff
     1f1:	26 8a 4f 01          	mov    cl,BYTE PTR es:[bx+0x1]
     1f5:	32 ed                	xor    ch,ch
     1f7:	3b c8                	cmp    cx,ax
     1f9:	73 04                	jae    0x1ff
     1fb:	8b c1                	mov    ax,cx
     1fd:	8b d3                	mov    dx,bx
     1ff:	83 c3 06             	add    bx,0x6
     202:	eb e3                	jmp    0x1e7
     204:	3b d7                	cmp    dx,di
     206:	74 1b                	je     0x223
     208:	8b da                	mov    bx,dx
     20a:	26 80 3f 00          	cmp    BYTE PTR es:[bx],0x0
     20e:	26 c6 07 ff          	mov    BYTE PTR es:[bx],0xff
     212:	06                   	push   es
     213:	74 07                	je     0x21c
     215:	26 ff 5f 02          	call   DWORD PTR es:[bx+0x2]
     219:	07                   	pop    es
     21a:	eb c4                	jmp    0x1e0
     21c:	26 ff 57 02          	call   WORD PTR es:[bx+0x2]
     220:	07                   	pop    es
     221:	eb bd                	jmp    0x1e0
     223:	c3                   	ret
     224:	b4 00                	mov    ah,0x0
     226:	8b d7                	mov    dx,di
     228:	8b de                	mov    bx,si
     22a:	3b df                	cmp    bx,di
     22c:	74 17                	je     0x245
     22e:	26 80 3f ff          	cmp    BYTE PTR es:[bx],0xff
     232:	74 0c                	je     0x240
     234:	26 38 67 01          	cmp    BYTE PTR es:[bx+0x1],ah
     238:	72 06                	jb     0x240
     23a:	26 8a 67 01          	mov    ah,BYTE PTR es:[bx+0x1]
     23e:	8b d3                	mov    dx,bx
     240:	83 c3 06             	add    bx,0x6
     243:	eb e5                	jmp    0x22a
     245:	3b d7                	cmp    dx,di
     247:	74 1b                	je     0x264
     249:	8b da                	mov    bx,dx
     24b:	26 80 3f 00          	cmp    BYTE PTR es:[bx],0x0
     24f:	26 c6 07 ff          	mov    BYTE PTR es:[bx],0xff
     253:	06                   	push   es
     254:	74 07                	je     0x25d
     256:	26 ff 5f 02          	call   DWORD PTR es:[bx+0x2]
     25a:	07                   	pop    es
     25b:	eb c7                	jmp    0x224
     25d:	26 ff 57 02          	call   WORD PTR es:[bx+0x2]
     261:	07                   	pop    es
     262:	eb c0                	jmp    0x224
     264:	c3                   	ret
     265:	b4 40                	mov    ah,0x40
     267:	bb 02 00             	mov    bx,0x2
     26a:	cd 21                	int    0x21
     26c:	c3                   	ret
     26d:	b9 1e 00             	mov    cx,0x1e
     270:	ba 3d 00             	mov    dx,0x3d
     273:	2e 8e 1e 84 02       	mov    ds,WORD PTR cs:0x284
     278:	e8 ea ff             	call   0x265
     27b:	b8 03 00             	mov    ax,0x3
     27e:	50                   	push   ax
     27f:	90                   	nop
     280:	0e                   	push   cs
     281:	e8 c3 01             	call   0x447
     284:	00 00                	add    BYTE PTR [bx+si],al
     286:	05 c0 55             	add    ax,0x55c0
     289:	8b ec                	mov    bp,sp
     28b:	1e                   	push   ds
     28c:	b8 55 07             	mov    ax,0x755
     28f:	8e d8                	mov    ds,ax
     291:	83 3e 92 00 20       	cmp    WORD PTR ds:0x92,0x20
     296:	75 05                	jne    0x29d
     298:	b8 01 00             	mov    ax,0x1
     29b:	eb 1c                	jmp    0x2b9
     29d:	8b 1e 92 00          	mov    bx,WORD PTR ds:0x92
     2a1:	b1 02                	mov    cl,0x2
     2a3:	d3 e3                	shl    bx,cl
     2a5:	8b 46 08             	mov    ax,WORD PTR [bp+0x8]
     2a8:	8b 56 06             	mov    dx,WORD PTR [bp+0x6]
     2ab:	89 87 96 00          	mov    WORD PTR [bx+0x96],ax
     2af:	89 97 94 00          	mov    WORD PTR [bx+0x94],dx
     2b3:	ff 06 92 00          	inc    WORD PTR ds:0x92
     2b7:	33 c0                	xor    ax,ax
     2b9:	1f                   	pop    ds
     2ba:	5d                   	pop    bp
     2bb:	cb                   	retf
     2bc:	55                   	push   bp
     2bd:	8b ec                	mov    bp,sp
     2bf:	1e                   	push   ds
     2c0:	b8 55 07             	mov    ax,0x755
     2c3:	8e d8                	mov    ds,ax
     2c5:	1e                   	push   ds
     2c6:	b4 3b                	mov    ah,0x3b
     2c8:	c5 56 06             	lds    dx,DWORD PTR [bp+0x6]
     2cb:	cd 21                	int    0x21
     2cd:	1f                   	pop    ds
     2ce:	72 04                	jb     0x2d4
     2d0:	33 c0                	xor    ax,ax
     2d2:	eb 04                	jmp    0x2d8
     2d4:	50                   	push   ax
     2d5:	e8 4c 03             	call   0x624
     2d8:	1f                   	pop    ds
     2d9:	5d                   	pop    bp
     2da:	cb                   	retf
     2db:	55                   	push   bp
     2dc:	8b ec                	mov    bp,sp
     2de:	83 ec 02             	sub    sp,0x2
     2e1:	56                   	push   si
     2e2:	1e                   	push   ds
     2e3:	b8 55 07             	mov    ax,0x755
     2e6:	8e d8                	mov    ds,ax
     2e8:	8b 76 06             	mov    si,WORD PTR [bp+0x6]
     2eb:	16                   	push   ss
     2ec:	8d 46 fe             	lea    ax,[bp-0x2]
     2ef:	50                   	push   ax
     2f0:	56                   	push   si
     2f1:	90                   	nop
     2f2:	0e                   	push   cs
     2f3:	e8 a5 00             	call   0x39b
     2f6:	83 c4 06             	add    sp,0x6
     2f9:	16                   	push   ss
     2fa:	8d 46 fe             	lea    ax,[bp-0x2]
     2fd:	50                   	push   ax
     2fe:	90                   	nop
     2ff:	0e                   	push   cs
     300:	e8 7f 00             	call   0x382
     303:	59                   	pop    cx
     304:	59                   	pop    cx
     305:	39 76 fe             	cmp    WORD PTR [bp-0x2],si
     308:	75 04                	jne    0x30e
     30a:	33 c0                	xor    ax,ax
     30c:	eb 03                	jmp    0x311
     30e:	b8 ff ff             	mov    ax,0xffff
     311:	1f                   	pop    ds
     312:	5e                   	pop    si
     313:	8b e5                	mov    sp,bp
     315:	5d                   	pop    bp
     316:	cb                   	retf
     317:	55                   	push   bp
     318:	8b ec                	mov    bp,sp
     31a:	83 ec 02             	sub    sp,0x2
     31d:	1e                   	push   ds
     31e:	b8 55 07             	mov    ax,0x755
     321:	8e d8                	mov    ds,ax
     323:	16                   	push   ss
     324:	8d 46 fe             	lea    ax,[bp-0x2]
     327:	50                   	push   ax
     328:	90                   	nop
     329:	0e                   	push   cs
     32a:	e8 55 00             	call   0x382
     32d:	59                   	pop    cx
     32e:	59                   	pop    cx
     32f:	8b 46 fe             	mov    ax,WORD PTR [bp-0x2]
     332:	1f                   	pop    ds
     333:	8b e5                	mov    sp,bp
     335:	5d                   	pop    bp
     336:	cb                   	retf
     337:	55                   	push   bp
     338:	8b ec                	mov    bp,sp
     33a:	1e                   	push   ds
     33b:	b8 55 07             	mov    ax,0x755
     33e:	8e d8                	mov    ds,ax
     340:	1e                   	push   ds
     341:	b4 43                	mov    ah,0x43
     343:	32 c0                	xor    al,al
     345:	c5 56 06             	lds    dx,DWORD PTR [bp+0x6]
     348:	cd 21                	int    0x21
     34a:	1f                   	pop    ds
     34b:	72 0a                	jb     0x357
     34d:	c4 5e 0a             	les    bx,DWORD PTR [bp+0xa]
     350:	26 89 0f             	mov    WORD PTR es:[bx],cx
     353:	33 c0                	xor    ax,ax
     355:	eb 04                	jmp    0x35b
     357:	50                   	push   ax
     358:	e8 0f 03             	call   0x66a
     35b:	1f                   	pop    ds
     35c:	5d                   	pop    bp
     35d:	cb                   	retf
     35e:	55                   	push   bp
     35f:	8b ec                	mov    bp,sp
     361:	1e                   	push   ds
     362:	b8 55 07             	mov    ax,0x755
     365:	8e d8                	mov    ds,ax
     367:	1e                   	push   ds
     368:	b4 43                	mov    ah,0x43
     36a:	b0 01                	mov    al,0x1
     36c:	c5 56 06             	lds    dx,DWORD PTR [bp+0x6]
     36f:	8b 4e 0a             	mov    cx,WORD PTR [bp+0xa]
     372:	cd 21                	int    0x21
     374:	1f                   	pop    ds
     375:	72 04                	jb     0x37b
     377:	33 c0                	xor    ax,ax
     379:	eb 04                	jmp    0x37f
     37b:	50                   	push   ax
     37c:	e8 eb 02             	call   0x66a
     37f:	1f                   	pop    ds
     380:	5d                   	pop    bp
     381:	cb                   	retf
     382:	55                   	push   bp
     383:	8b ec                	mov    bp,sp
     385:	1e                   	push   ds
     386:	b8 55 07             	mov    ax,0x755
     389:	8e d8                	mov    ds,ax
     38b:	b4 19                	mov    ah,0x19
     38d:	cd 21                	int    0x21
     38f:	b4 00                	mov    ah,0x0
     391:	40                   	inc    ax
     392:	c4 5e 06             	les    bx,DWORD PTR [bp+0x6]
     395:	26 89 07             	mov    WORD PTR es:[bx],ax
     398:	1f                   	pop    ds
     399:	5d                   	pop    bp
     39a:	cb                   	retf
     39b:	55                   	push   bp
     39c:	8b ec                	mov    bp,sp
     39e:	1e                   	push   ds
     39f:	b8 55 07             	mov    ax,0x755
     3a2:	8e d8                	mov    ds,ax
     3a4:	8a 56 06             	mov    dl,BYTE PTR [bp+0x6]
     3a7:	fe ca                	dec    dl
     3a9:	b4 0e                	mov    ah,0xe
     3ab:	cd 21                	int    0x21
     3ad:	b4 00                	mov    ah,0x0
     3af:	c4 5e 08             	les    bx,DWORD PTR [bp+0x8]
     3b2:	26 89 07             	mov    WORD PTR es:[bx],ax
     3b5:	1f                   	pop    ds
     3b6:	5d                   	pop    bp
     3b7:	cb                   	retf
     3b8:	1e                   	push   ds
     3b9:	b8 55 07             	mov    ax,0x755
     3bc:	8e d8                	mov    ds,ax
     3be:	1f                   	pop    ds
     3bf:	cb                   	retf
     3c0:	55                   	push   bp
     3c1:	8b ec                	mov    bp,sp
     3c3:	56                   	push   si
     3c4:	1e                   	push   ds
     3c5:	b8 55 07             	mov    ax,0x755
     3c8:	8e d8                	mov    ds,ax
     3ca:	8b 76 08             	mov    si,WORD PTR [bp+0x8]
     3cd:	0b f6                	or     si,si
     3cf:	75 35                	jne    0x406
     3d1:	eb 1d                	jmp    0x3f0
     3d3:	b8 55 07             	mov    ax,0x755
     3d6:	8e c0                	mov    es,ax
     3d8:	26 ff 0e 92 00       	dec    WORD PTR es:0x92
     3dd:	26 8b 1e 92 00       	mov    bx,WORD PTR es:0x92
     3e2:	b1 02                	mov    cl,0x2
     3e4:	d3 e3                	shl    bx,cl
     3e6:	b8 55 07             	mov    ax,0x755
     3e9:	8e c0                	mov    es,ax
     3eb:	26 ff 9f 94 00       	call   DWORD PTR es:[bx+0x94]
     3f0:	b8 55 07             	mov    ax,0x755
     3f3:	8e c0                	mov    es,ax
     3f5:	26 83 3e 92 00 00    	cmp    WORD PTR es:0x92,0x0
     3fb:	75 d6                	jne    0x3d3
     3fd:	90                   	nop
     3fe:	0e                   	push   cs
     3ff:	e8 43 fd             	call   0x145
     402:	ff 1e 16 02          	call   DWORD PTR ds:0x216
     406:	90                   	nop
     407:	0e                   	push   cs
     408:	e8 a3 fd             	call   0x1ae
     40b:	90                   	nop
     40c:	0e                   	push   cs
     40d:	e8 48 fd             	call   0x158
     410:	83 7e 06 00          	cmp    WORD PTR [bp+0x6],0x0
     414:	75 15                	jne    0x42b
     416:	0b f6                	or     si,si
     418:	75 08                	jne    0x422
     41a:	ff 1e 1a 02          	call   DWORD PTR ds:0x21a
     41e:	ff 1e 1e 02          	call   DWORD PTR ds:0x21e
     422:	ff 76 04             	push   WORD PTR [bp+0x4]
     425:	90                   	nop
     426:	0e                   	push   cs
     427:	e8 2f fd             	call   0x159
     42a:	59                   	pop    cx
     42b:	1f                   	pop    ds
     42c:	5e                   	pop    si
     42d:	5d                   	pop    bp
     42e:	c2 06 00             	ret    0x6
     431:	55                   	push   bp
     432:	8b ec                	mov    bp,sp
     434:	1e                   	push   ds
     435:	b8 55 07             	mov    ax,0x755
     438:	8e d8                	mov    ds,ax
     43a:	33 c0                	xor    ax,ax
     43c:	50                   	push   ax
     43d:	50                   	push   ax
     43e:	ff 76 06             	push   WORD PTR [bp+0x6]
     441:	e8 7c ff             	call   0x3c0
     444:	1f                   	pop    ds
     445:	5d                   	pop    bp
     446:	cb                   	retf
     447:	55                   	push   bp
     448:	8b ec                	mov    bp,sp
     44a:	1e                   	push   ds
     44b:	b8 55 07             	mov    ax,0x755
     44e:	8e d8                	mov    ds,ax
     450:	b8 01 00             	mov    ax,0x1
     453:	50                   	push   ax
     454:	33 c0                	xor    ax,ax
     456:	50                   	push   ax
     457:	ff 76 06             	push   WORD PTR [bp+0x6]
     45a:	e8 63 ff             	call   0x3c0
     45d:	1f                   	pop    ds
     45e:	5d                   	pop    bp
     45f:	cb                   	retf
     460:	1e                   	push   ds
     461:	b8 55 07             	mov    ax,0x755
     464:	8e d8                	mov    ds,ax
     466:	33 c0                	xor    ax,ax
     468:	50                   	push   ax
     469:	b8 01 00             	mov    ax,0x1
     46c:	50                   	push   ax
     46d:	33 c0                	xor    ax,ax
     46f:	50                   	push   ax
     470:	e8 4d ff             	call   0x3c0
     473:	1f                   	pop    ds
     474:	cb                   	retf
     475:	1e                   	push   ds
     476:	b8 55 07             	mov    ax,0x755
     479:	8e d8                	mov    ds,ax
     47b:	b8 01 00             	mov    ax,0x1
     47e:	50                   	push   ax
     47f:	50                   	push   ax
     480:	33 c0                	xor    ax,ax
     482:	50                   	push   ax
     483:	e8 3a ff             	call   0x3c0
     486:	1f                   	pop    ds
     487:	cb                   	retf
     488:	55                   	push   bp
     489:	8b ec                	mov    bp,sp
     48b:	56                   	push   si
     48c:	1e                   	push   ds
     48d:	b8 55 07             	mov    ax,0x755
     490:	8e d8                	mov    ds,ax
     492:	1e                   	push   ds
     493:	b4 47                	mov    ah,0x47
     495:	8a 56 06             	mov    dl,BYTE PTR [bp+0x6]
     498:	c5 76 08             	lds    si,DWORD PTR [bp+0x8]
     49b:	cd 21                	int    0x21
     49d:	1f                   	pop    ds
     49e:	72 04                	jb     0x4a4
     4a0:	33 c0                	xor    ax,ax
     4a2:	eb 04                	jmp    0x4a8
     4a4:	50                   	push   ax
     4a5:	e8 7c 01             	call   0x624
     4a8:	1f                   	pop    ds
     4a9:	5e                   	pop    si
     4aa:	5d                   	pop    bp
     4ab:	cb                   	retf
     4ac:	55                   	push   bp
     4ad:	8b ec                	mov    bp,sp
     4af:	83 ec 02             	sub    sp,0x2
     4b2:	1e                   	push   ds
     4b3:	b8 55 07             	mov    ax,0x755
     4b6:	8e d8                	mov    ds,ax
     4b8:	16                   	push   ss
     4b9:	8d 46 fe             	lea    ax,[bp-0x2]
     4bc:	50                   	push   ax
     4bd:	90                   	nop
     4be:	0e                   	push   cs
     4bf:	e8 c0 fe             	call   0x382
     4c2:	59                   	pop    cx
     4c3:	59                   	pop    cx
     4c4:	8b 46 fe             	mov    ax,WORD PTR [bp-0x2]
     4c7:	48                   	dec    ax
     4c8:	1f                   	pop    ds
     4c9:	8b e5                	mov    sp,bp
     4cb:	5d                   	pop    bp
     4cc:	cb                   	retf
     4cd:	55                   	push   bp
     4ce:	8b ec                	mov    bp,sp
     4d0:	83 ec 02             	sub    sp,0x2
     4d3:	1e                   	push   ds
     4d4:	b8 55 07             	mov    ax,0x755
     4d7:	8e d8                	mov    ds,ax
     4d9:	16                   	push   ss
     4da:	8d 46 fe             	lea    ax,[bp-0x2]
     4dd:	50                   	push   ax
     4de:	8b 46 06             	mov    ax,WORD PTR [bp+0x6]
     4e1:	40                   	inc    ax
     4e2:	50                   	push   ax
     4e3:	90                   	nop
     4e4:	0e                   	push   cs
     4e5:	e8 b3 fe             	call   0x39b
     4e8:	83 c4 06             	add    sp,0x6
     4eb:	8b 46 fe             	mov    ax,WORD PTR [bp-0x2]
     4ee:	1f                   	pop    ds
     4ef:	8b e5                	mov    sp,bp
     4f1:	5d                   	pop    bp
     4f2:	cb                   	retf
     4f3:	5b                   	pop    bx
     4f4:	0e                   	push   cs
     4f5:	53                   	push   bx
     4f6:	80 f9 10             	cmp    cl,0x10
     4f9:	73 10                	jae    0x50b
     4fb:	8b d8                	mov    bx,ax
     4fd:	d3 e0                	shl    ax,cl
     4ff:	d3 e2                	shl    dx,cl
     501:	f6 d9                	neg    cl
     503:	80 c1 10             	add    cl,0x10
     506:	d3 eb                	shr    bx,cl
     508:	0b d3                	or     dx,bx
     50a:	cb                   	retf
     50b:	80 e9 10             	sub    cl,0x10
     50e:	92                   	xchg   dx,ax
     50f:	33 c0                	xor    ax,ax
     511:	d3 e2                	shl    dx,cl
     513:	cb                   	retf
     514:	07                   	pop    es
     515:	0e                   	push   cs
     516:	06                   	push   es
     517:	8e c2                	mov    es,dx
     519:	93                   	xchg   bx,ax
     51a:	26 8b 57 02          	mov    dx,WORD PTR es:[bx+0x2]
     51e:	53                   	push   bx
     51f:	26 8b 1f             	mov    bx,WORD PTR es:[bx]
     522:	0b c9                	or     cx,cx
     524:	7d 0c                	jge    0x532
     526:	f7 d0                	not    ax
     528:	f7 d1                	not    cx
     52a:	05 01 00             	add    ax,0x1
     52d:	83 d1 00             	adc    cx,0x0
     530:	eb 44                	jmp    0x576
     532:	03 d8                	add    bx,ax
     534:	73 04                	jae    0x53a
     536:	81 c2 00 10          	add    dx,0x1000
     53a:	8a e1                	mov    ah,cl
     53c:	b1 04                	mov    cl,0x4
     53e:	d2 e4                	shl    ah,cl
     540:	32 c0                	xor    al,al
     542:	03 d0                	add    dx,ax
     544:	8a eb                	mov    ch,bl
     546:	d3 eb                	shr    bx,cl
     548:	03 d3                	add    dx,bx
     54a:	8a c5                	mov    al,ch
     54c:	25 0f 00             	and    ax,0xf
     54f:	5b                   	pop    bx
     550:	26 89 07             	mov    WORD PTR es:[bx],ax
     553:	26 89 57 02          	mov    WORD PTR es:[bx+0x2],dx
     557:	cb                   	retf
     558:	07                   	pop    es
     559:	0e                   	push   cs
     55a:	06                   	push   es
     55b:	8e c2                	mov    es,dx
     55d:	93                   	xchg   bx,ax
     55e:	26 8b 57 02          	mov    dx,WORD PTR es:[bx+0x2]
     562:	53                   	push   bx
     563:	26 8b 1f             	mov    bx,WORD PTR es:[bx]
     566:	0b c9                	or     cx,cx
     568:	7d 0c                	jge    0x576
     56a:	f7 d0                	not    ax
     56c:	f7 d1                	not    cx
     56e:	05 01 00             	add    ax,0x1
     571:	83 d1 00             	adc    cx,0x0
     574:	eb bc                	jmp    0x532
     576:	2b d8                	sub    bx,ax
     578:	73 04                	jae    0x57e
     57a:	81 ea 00 10          	sub    dx,0x1000
     57e:	8a e1                	mov    ah,cl
     580:	b1 04                	mov    cl,0x4
     582:	d2 e4                	shl    ah,cl
     584:	32 c0                	xor    al,al
     586:	2b d0                	sub    dx,ax
     588:	8a eb                	mov    ch,bl
     58a:	d3 eb                	shr    bx,cl
     58c:	03 d3                	add    dx,bx
     58e:	8a c5                	mov    al,ch
     590:	25 0f 00             	and    ax,0xf
     593:	5b                   	pop    bx
     594:	26 89 07             	mov    WORD PTR es:[bx],ax
     597:	26 89 57 02          	mov    WORD PTR es:[bx+0x2],dx
     59b:	cb                   	retf
     59c:	07                   	pop    es
     59d:	0e                   	push   cs
     59e:	06                   	push   es
     59f:	0b c9                	or     cx,cx
     5a1:	7d 0c                	jge    0x5af
     5a3:	f7 d3                	not    bx
     5a5:	f7 d1                	not    cx
     5a7:	83 c3 01             	add    bx,0x1
     5aa:	83 d1 00             	adc    cx,0x0
     5ad:	eb 2f                	jmp    0x5de
     5af:	03 c3                	add    ax,bx
     5b1:	73 04                	jae    0x5b7
     5b3:	81 c2 00 10          	add    dx,0x1000
     5b7:	8a e9                	mov    ch,cl
     5b9:	b1 04                	mov    cl,0x4
     5bb:	d2 e5                	shl    ch,cl
     5bd:	02 f5                	add    dh,ch
     5bf:	8a e8                	mov    ch,al
     5c1:	d3 e8                	shr    ax,cl
     5c3:	03 d0                	add    dx,ax
     5c5:	8a c5                	mov    al,ch
     5c7:	25 0f 00             	and    ax,0xf
     5ca:	cb                   	retf
     5cb:	07                   	pop    es
     5cc:	0e                   	push   cs
     5cd:	06                   	push   es
     5ce:	0b c9                	or     cx,cx
     5d0:	7d 0c                	jge    0x5de
     5d2:	f7 d3                	not    bx
     5d4:	f7 d1                	not    cx
     5d6:	83 c3 01             	add    bx,0x1
     5d9:	83 d1 00             	adc    cx,0x0
     5dc:	eb d1                	jmp    0x5af
     5de:	2b c3                	sub    ax,bx
     5e0:	73 04                	jae    0x5e6
     5e2:	81 ea 00 10          	sub    dx,0x1000
     5e6:	8a f9                	mov    bh,cl
     5e8:	b1 04                	mov    cl,0x4
     5ea:	d2 e7                	shl    bh,cl
     5ec:	32 db                	xor    bl,bl
     5ee:	2b d3                	sub    dx,bx
     5f0:	8a e8                	mov    ch,al
     5f2:	d3 e8                	shr    ax,cl
     5f4:	03 d0                	add    dx,ax
     5f6:	8a c5                	mov    al,ch
     5f8:	25 0f 00             	and    ax,0xf
     5fb:	cb                   	retf
     5fc:	07                   	pop    es
     5fd:	0e                   	push   cs
     5fe:	06                   	push   es
     5ff:	57                   	push   di
     600:	8b f9                	mov    di,cx
     602:	8a ee                	mov    ch,dh
     604:	b1 04                	mov    cl,0x4
     606:	d3 e2                	shl    dx,cl
     608:	d2 ed                	shr    ch,cl
     60a:	03 d0                	add    dx,ax
     60c:	80 d5 00             	adc    ch,0x0
     60f:	8b c7                	mov    ax,di
     611:	d3 e7                	shl    di,cl
     613:	d2 ec                	shr    ah,cl
     615:	03 df                	add    bx,di
     617:	80 d4 00             	adc    ah,0x0
     61a:	2b d3                	sub    dx,bx
     61c:	1a ec                	sbb    ch,ah
     61e:	8a c5                	mov    al,ch
     620:	98                   	cbw
     621:	92                   	xchg   dx,ax
     622:	5f                   	pop    di
     623:	cb                   	retf
     624:	55                   	push   bp
     625:	8b ec                	mov    bp,sp
     627:	56                   	push   si
     628:	1e                   	push   ds
     629:	b8 55 07             	mov    ax,0x755
     62c:	8e d8                	mov    ds,ax
     62e:	8b 76 04             	mov    si,WORD PTR [bp+0x4]
     631:	0b f6                	or     si,si
     633:	7c 15                	jl     0x64a
     635:	83 fe 58             	cmp    si,0x58
     638:	7e 03                	jle    0x63d
     63a:	be 57 00             	mov    si,0x57
     63d:	89 36 e0 03          	mov    WORD PTR ds:0x3e0,si
     641:	8a 84 e2 03          	mov    al,BYTE PTR [si+0x3e2]
     645:	98                   	cbw
     646:	8b f0                	mov    si,ax
     648:	eb 0d                	jmp    0x657
     64a:	f7 de                	neg    si
     64c:	83 fe 30             	cmp    si,0x30
     64f:	7f e9                	jg     0x63a
     651:	c7 06 e0 03 ff ff    	mov    WORD PTR ds:0x3e0,0xffff
     657:	b8 55 07             	mov    ax,0x755
     65a:	8e c0                	mov    es,ax
     65c:	26 89 36 7f 00       	mov    WORD PTR es:0x7f,si
     661:	b8 ff ff             	mov    ax,0xffff
     664:	1f                   	pop    ds
     665:	5e                   	pop    si
     666:	5d                   	pop    bp
     667:	c2 02 00             	ret    0x2
     66a:	55                   	push   bp
     66b:	8b ec                	mov    bp,sp
     66d:	56                   	push   si
     66e:	1e                   	push   ds
     66f:	b8 55 07             	mov    ax,0x755
     672:	8e d8                	mov    ds,ax
     674:	8b 76 04             	mov    si,WORD PTR [bp+0x4]
     677:	56                   	push   si
     678:	e8 a9 ff             	call   0x624
     67b:	8b c6                	mov    ax,si
     67d:	1f                   	pop    ds
     67e:	5e                   	pop    si
     67f:	5d                   	pop    bp
     680:	c2 02 00             	ret    0x2
     683:	55                   	push   bp
     684:	8b ec                	mov    bp,sp
     686:	1e                   	push   ds
     687:	b8 55 07             	mov    ax,0x755
     68a:	8e d8                	mov    ds,ax
     68c:	b8 00 44             	mov    ax,0x4400
     68f:	8b 5e 06             	mov    bx,WORD PTR [bp+0x6]
     692:	cd 21                	int    0x21
     694:	92                   	xchg   dx,ax
     695:	25 80 00             	and    ax,0x80
     698:	1f                   	pop    ds
     699:	5d                   	pop    bp
     69a:	cb                   	retf
     69b:	55                   	push   bp
     69c:	8b ec                	mov    bp,sp
     69e:	83 ec 22             	sub    sp,0x22
     6a1:	56                   	push   si
     6a2:	57                   	push   di
     6a3:	1e                   	push   ds
     6a4:	b8 55 07             	mov    ax,0x755
     6a7:	8e d8                	mov    ds,ax
     6a9:	06                   	push   es
     6aa:	c4 7e 0a             	les    di,DWORD PTR [bp+0xa]
     6ad:	8b 5e 08             	mov    bx,WORD PTR [bp+0x8]
     6b0:	83 fb 24             	cmp    bx,0x24
     6b3:	77 5c                	ja     0x711
     6b5:	80 fb 02             	cmp    bl,0x2
     6b8:	72 57                	jb     0x711
     6ba:	8b 46 0e             	mov    ax,WORD PTR [bp+0xe]
     6bd:	8b 4e 10             	mov    cx,WORD PTR [bp+0x10]
     6c0:	0b c9                	or     cx,cx
     6c2:	7d 12                	jge    0x6d6
     6c4:	80 7e 06 00          	cmp    BYTE PTR [bp+0x6],0x0
     6c8:	74 0c                	je     0x6d6
     6ca:	26 c6 05 2d          	mov    BYTE PTR es:[di],0x2d
     6ce:	47                   	inc    di
     6cf:	f7 d9                	neg    cx
     6d1:	f7 d8                	neg    ax
     6d3:	83 d9 00             	sbb    cx,0x0
     6d6:	8d 76 de             	lea    si,[bp-0x22]
     6d9:	e3 10                	jcxz   0x6eb
     6db:	91                   	xchg   cx,ax
     6dc:	2b d2                	sub    dx,dx
     6de:	f7 f3                	div    bx
     6e0:	91                   	xchg   cx,ax
     6e1:	f7 f3                	div    bx
     6e3:	36 88 14             	mov    BYTE PTR ss:[si],dl
     6e6:	46                   	inc    si
     6e7:	e3 0a                	jcxz   0x6f3
     6e9:	eb f0                	jmp    0x6db
     6eb:	2b d2                	sub    dx,dx
     6ed:	f7 f3                	div    bx
     6ef:	36 88 14             	mov    BYTE PTR ss:[si],dl
     6f2:	46                   	inc    si
     6f3:	0b c0                	or     ax,ax
     6f5:	75 f4                	jne    0x6eb
     6f7:	8d 4e de             	lea    cx,[bp-0x22]
     6fa:	f7 d9                	neg    cx
     6fc:	03 ce                	add    cx,si
     6fe:	fc                   	cld
     6ff:	4e                   	dec    si
     700:	36 8a 04             	mov    al,BYTE PTR ss:[si]
     703:	2c 0a                	sub    al,0xa
     705:	73 04                	jae    0x70b
     707:	04 3a                	add    al,0x3a
     709:	eb 03                	jmp    0x70e
     70b:	02 46 04             	add    al,BYTE PTR [bp+0x4]
     70e:	aa                   	stos   BYTE PTR es:[di],al
     70f:	e2 ee                	loop   0x6ff
     711:	b0 00                	mov    al,0x0
     713:	aa                   	stos   BYTE PTR es:[di],al
     714:	07                   	pop    es
     715:	8b 56 0c             	mov    dx,WORD PTR [bp+0xc]
     718:	8b 46 0a             	mov    ax,WORD PTR [bp+0xa]
     71b:	1f                   	pop    ds
     71c:	5f                   	pop    di
     71d:	5e                   	pop    si
     71e:	8b e5                	mov    sp,bp
     720:	5d                   	pop    bp
     721:	c2 0e 00             	ret    0xe
     724:	55                   	push   bp
     725:	8b ec                	mov    bp,sp
     727:	1e                   	push   ds
     728:	b8 55 07             	mov    ax,0x755
     72b:	8e d8                	mov    ds,ax
     72d:	33 c0                	xor    ax,ax
     72f:	50                   	push   ax
     730:	ff 76 08             	push   WORD PTR [bp+0x8]
     733:	ff 76 06             	push   WORD PTR [bp+0x6]
     736:	ff 76 04             	push   WORD PTR [bp+0x4]
     739:	b8 0a 00             	mov    ax,0xa
     73c:	50                   	push   ax
     73d:	b0 00                	mov    al,0x0
     73f:	50                   	push   ax
     740:	b0 61                	mov    al,0x61
     742:	50                   	push   ax
     743:	e8 55 ff             	call   0x69b
     746:	1f                   	pop    ds
     747:	5d                   	pop    bp
     748:	c2 06 00             	ret    0x6
     74b:	55                   	push   bp
     74c:	8b ec                	mov    bp,sp
     74e:	1e                   	push   ds
     74f:	b8 55 07             	mov    ax,0x755
     752:	8e d8                	mov    ds,ax
     754:	8b 5e 06             	mov    bx,WORD PTR [bp+0x6]
     757:	d1 e3                	shl    bx,1
     759:	b8 55 07             	mov    ax,0x755
     75c:	8e c0                	mov    es,ax
     75e:	26 81 a7 b4 03 ff fd 	and    WORD PTR es:[bx+0x3b4],0xfdff
     765:	b4 42                	mov    ah,0x42
     767:	8a 46 0c             	mov    al,BYTE PTR [bp+0xc]
     76a:	8b 5e 06             	mov    bx,WORD PTR [bp+0x6]
     76d:	8b 4e 0a             	mov    cx,WORD PTR [bp+0xa]
     770:	8b 56 08             	mov    dx,WORD PTR [bp+0x8]
     773:	cd 21                	int    0x21
     775:	72 02                	jb     0x779
     777:	eb 05                	jmp    0x77e
     779:	50                   	push   ax
     77a:	e8 a7 fe             	call   0x624
     77d:	99                   	cwd
     77e:	1f                   	pop    ds
     77f:	5d                   	pop    bp
     780:	cb                   	retf
     781:	55                   	push   bp
     782:	8b ec                	mov    bp,sp
     784:	1e                   	push   ds
     785:	b8 55 07             	mov    ax,0x755
     788:	8e d8                	mov    ds,ax
     78a:	1e                   	push   ds
     78b:	b4 39                	mov    ah,0x39
     78d:	c5 56 06             	lds    dx,DWORD PTR [bp+0x6]
     790:	cd 21                	int    0x21
     792:	1f                   	pop    ds
     793:	72 04                	jb     0x799
     795:	33 c0                	xor    ax,ax
     797:	eb 04                	jmp    0x79d
     799:	50                   	push   ax
     79a:	e8 87 fe             	call   0x624
     79d:	1f                   	pop    ds
     79e:	5d                   	pop    bp
     79f:	cb                   	retf
     7a0:	55                   	push   bp
     7a1:	8b ec                	mov    bp,sp
     7a3:	1e                   	push   ds
     7a4:	b8 55 07             	mov    ax,0x755
     7a7:	8e d8                	mov    ds,ax
     7a9:	8b 46 0a             	mov    ax,WORD PTR [bp+0xa]
     7ac:	0b 46 0c             	or     ax,WORD PTR [bp+0xc]
     7af:	75 08                	jne    0x7b9
     7b1:	8c 5e 0c             	mov    WORD PTR [bp+0xc],ds
     7b4:	c7 46 0a 3c 04       	mov    WORD PTR [bp+0xa],0x43c
     7b9:	ff 76 04             	push   WORD PTR [bp+0x4]
     7bc:	8b 46 06             	mov    ax,WORD PTR [bp+0x6]
     7bf:	0b 46 08             	or     ax,WORD PTR [bp+0x8]
     7c2:	75 07                	jne    0x7cb
     7c4:	8c da                	mov    dx,ds
     7c6:	b8 49 04             	mov    ax,0x449
     7c9:	eb 06                	jmp    0x7d1
     7cb:	8b 56 08             	mov    dx,WORD PTR [bp+0x8]
     7ce:	8b 46 06             	mov    ax,WORD PTR [bp+0x6]
     7d1:	52                   	push   dx
     7d2:	50                   	push   ax
     7d3:	ff 76 0c             	push   WORD PTR [bp+0xc]
     7d6:	ff 76 0a             	push   WORD PTR [bp+0xa]
     7d9:	90                   	nop
     7da:	0e                   	push   cs
     7db:	e8 14 0f             	call   0x16f2
     7de:	83 c4 08             	add    sp,0x8
     7e1:	52                   	push   dx
     7e2:	50                   	push   ax
     7e3:	e8 3e ff             	call   0x724
     7e6:	1e                   	push   ds
     7e7:	b8 4d 04             	mov    ax,0x44d
     7ea:	50                   	push   ax
     7eb:	ff 76 0c             	push   WORD PTR [bp+0xc]
     7ee:	ff 76 0a             	push   WORD PTR [bp+0xa]
     7f1:	90                   	nop
     7f2:	0e                   	push   cs
     7f3:	e8 f0 3c             	call   0x44e6
     7f6:	83 c4 08             	add    sp,0x8
     7f9:	8b 56 0c             	mov    dx,WORD PTR [bp+0xc]
     7fc:	8b 46 0a             	mov    ax,WORD PTR [bp+0xa]
     7ff:	1f                   	pop    ds
     800:	5d                   	pop    bp
     801:	c2 0a 00             	ret    0xa
     804:	55                   	push   bp
     805:	8b ec                	mov    bp,sp
     807:	83 ec 02             	sub    sp,0x2
     80a:	1e                   	push   ds
     80b:	b8 55 07             	mov    ax,0x755
     80e:	8e d8                	mov    ds,ax
     810:	ff 76 0a             	push   WORD PTR [bp+0xa]
     813:	ff 76 08             	push   WORD PTR [bp+0x8]
     816:	33 c0                	xor    ax,ax
     818:	33 d2                	xor    dx,dx
     81a:	50                   	push   ax
     81b:	52                   	push   dx
     81c:	c4 5e 04             	les    bx,DWORD PTR [bp+0x4]
     81f:	26 83 3f ff          	cmp    WORD PTR es:[bx],0xffff
     823:	75 05                	jne    0x82a
     825:	b8 02 00             	mov    ax,0x2
     828:	eb 03                	jmp    0x82d
     82a:	b8 01 00             	mov    ax,0x1
     82d:	c4 5e 04             	les    bx,DWORD PTR [bp+0x4]
     830:	26 01 07             	add    WORD PTR es:[bx],ax
     833:	26 8b 07             	mov    ax,WORD PTR es:[bx]
     836:	50                   	push   ax
     837:	e8 66 ff             	call   0x7a0
     83a:	89 56 0a             	mov    WORD PTR [bp+0xa],dx
     83d:	89 46 08             	mov    WORD PTR [bp+0x8],ax
     840:	16                   	push   ss
     841:	8d 46 fe             	lea    ax,[bp-0x2]
     844:	50                   	push   ax
     845:	ff 76 0a             	push   WORD PTR [bp+0xa]
     848:	ff 76 08             	push   WORD PTR [bp+0x8]
     84b:	90                   	nop
     84c:	0e                   	push   cs
     84d:	e8 e7 fa             	call   0x337
     850:	83 c4 08             	add    sp,0x8
     853:	0b c0                	or     ax,ax
     855:	74 b9                	je     0x810
     857:	8b 56 0a             	mov    dx,WORD PTR [bp+0xa]
     85a:	8b 46 08             	mov    ax,WORD PTR [bp+0x8]
     85d:	1f                   	pop    ds
     85e:	8b e5                	mov    sp,bp
     860:	5d                   	pop    bp
     861:	c2 08 00             	ret    0x8
     864:	56                   	push   si
     865:	96                   	xchg   si,ax
     866:	92                   	xchg   dx,ax
     867:	85 c0                	test   ax,ax
     869:	74 02                	je     0x86d
     86b:	f7 e3                	mul    bx
     86d:	e3 05                	jcxz   0x874
     86f:	91                   	xchg   cx,ax
     870:	f7 e6                	mul    si
     872:	03 c1                	add    ax,cx
     874:	96                   	xchg   si,ax
     875:	f7 e3                	mul    bx
     877:	03 d6                	add    dx,si
     879:	5e                   	pop    si
     87a:	c3                   	ret
     87b:	51                   	push   cx
     87c:	8a e8                	mov    ch,al
     87e:	b1 04                	mov    cl,0x4
     880:	d3 e8                	shr    ax,cl
     882:	03 d0                	add    dx,ax
     884:	8a c5                	mov    al,ch
     886:	8a e3                	mov    ah,bl
     888:	d3 eb                	shr    bx,cl
     88a:	59                   	pop    cx
     88b:	03 cb                	add    cx,bx
     88d:	8a dc                	mov    bl,ah
     88f:	25 0f 00             	and    ax,0xf
     892:	83 e3 0f             	and    bx,0xf
     895:	3b d1                	cmp    dx,cx
     897:	75 02                	jne    0x89b
     899:	3b c3                	cmp    ax,bx
     89b:	c3                   	ret
     89c:	55                   	push   bp
     89d:	8b ec                	mov    bp,sp
     89f:	56                   	push   si
     8a0:	57                   	push   di
     8a1:	1e                   	push   ds
     8a2:	c5 76 04             	lds    si,DWORD PTR [bp+0x4]
     8a5:	c4 7e 08             	les    di,DWORD PTR [bp+0x8]
     8a8:	fc                   	cld
     8a9:	d1 e9                	shr    cx,1
     8ab:	f3 a5                	rep movs WORD PTR es:[di],WORD PTR ds:[si]
     8ad:	13 c9                	adc    cx,cx
     8af:	f3 a4                	rep movs BYTE PTR es:[di],BYTE PTR ds:[si]
     8b1:	1f                   	pop    ds
     8b2:	5f                   	pop    di
     8b3:	5e                   	pop    si
     8b4:	5d                   	pop    bp
     8b5:	c2 08 00             	ret    0x8
     8b8:	55                   	push   bp
     8b9:	8b ec                	mov    bp,sp
     8bb:	1e                   	push   ds
     8bc:	b8 55 07             	mov    ax,0x755
     8bf:	8e d8                	mov    ds,ax
     8c1:	8b 5e 06             	mov    bx,WORD PTR [bp+0x6]
     8c4:	d1 e3                	shl    bx,1
     8c6:	b8 55 07             	mov    ax,0x755
     8c9:	8e c0                	mov    es,ax
     8cb:	26 f7 87 b4 03 02 00 	test   WORD PTR es:[bx+0x3b4],0x2
     8d2:	74 06                	je     0x8da
     8d4:	b8 05 00             	mov    ax,0x5
     8d7:	50                   	push   ax
     8d8:	eb 14                	jmp    0x8ee
     8da:	1e                   	push   ds
     8db:	b4 3f                	mov    ah,0x3f
     8dd:	8b 5e 06             	mov    bx,WORD PTR [bp+0x6]
     8e0:	8b 4e 0c             	mov    cx,WORD PTR [bp+0xc]
     8e3:	c5 56 08             	lds    dx,DWORD PTR [bp+0x8]
     8e6:	cd 21                	int    0x21
     8e8:	1f                   	pop    ds
     8e9:	72 02                	jb     0x8ed
     8eb:	eb 04                	jmp    0x8f1
     8ed:	50                   	push   ax
     8ee:	e8 33 fd             	call   0x624
     8f1:	1f                   	pop    ds
     8f2:	5d                   	pop    bp
     8f3:	cb                   	retf
     8f4:	55                   	push   bp
     8f5:	8b ec                	mov    bp,sp
     8f7:	1e                   	push   ds
     8f8:	b8 55 07             	mov    ax,0x755
     8fb:	8e d8                	mov    ds,ax
     8fd:	1e                   	push   ds
     8fe:	b4 41                	mov    ah,0x41
     900:	c5 56 06             	lds    dx,DWORD PTR [bp+0x6]
     903:	cd 21                	int    0x21
     905:	1f                   	pop    ds
     906:	72 04                	jb     0x90c
     908:	33 c0                	xor    ax,ax
     90a:	eb 04                	jmp    0x910
     90c:	50                   	push   ax
     90d:	e8 14 fd             	call   0x624
     910:	1f                   	pop    ds
     911:	5d                   	pop    bp
     912:	cb                   	retf
     913:	55                   	push   bp
     914:	8b ec                	mov    bp,sp
     916:	83 ec 2a             	sub    sp,0x2a
     919:	56                   	push   si
     91a:	57                   	push   di
     91b:	1e                   	push   ds
     91c:	b8 55 07             	mov    ax,0x755
     91f:	8e d8                	mov    ds,ax
     921:	c7 46 fc 00 00       	mov    WORD PTR [bp-0x4],0x0
     926:	c7 46 fa 00 00       	mov    WORD PTR [bp-0x6],0x0
     92b:	eb 14                	jmp    0x941
     92d:	c4 7e 10             	les    di,DWORD PTR [bp+0x10]
     930:	f6 46 ff 20          	test   BYTE PTR [bp-0x1],0x20
     934:	74 09                	je     0x93f
     936:	26 c4 3d             	les    di,DWORD PTR es:[di]
     939:	83 46 10 04          	add    WORD PTR [bp+0x10],0x4
     93d:	f8                   	clc
     93e:	c3                   	ret
     93f:	f9                   	stc
     940:	c3                   	ret
     941:	06                   	push   es
     942:	fc                   	cld
     943:	8b 76 0c             	mov    si,WORD PTR [bp+0xc]
     946:	8e 46 0e             	mov    es,WORD PTR [bp+0xe]
     949:	26 ac                	lods   al,BYTE PTR es:[si]
     94b:	0a c0                	or     al,al
     94d:	74 6e                	je     0x9bd
     94f:	3c 25                	cmp    al,0x25
     951:	74 6d                	je     0x9c0
     953:	98                   	cbw
     954:	97                   	xchg   di,ax
     955:	ff 46 fa             	inc    WORD PTR [bp-0x6]
     958:	ff 76 0a             	push   WORD PTR [bp+0xa]
     95b:	ff 76 08             	push   WORD PTR [bp+0x8]
     95e:	ff 56 04             	call   WORD PTR [bp+0x4]
     961:	59                   	pop    cx
     962:	59                   	pop    cx
     963:	0b c0                	or     ax,ax
     965:	7c 2a                	jl     0x991
     967:	98                   	cbw
     968:	0b ff                	or     di,di
     96a:	78 3a                	js     0x9a6
     96c:	80 bd 52 04 01       	cmp    BYTE PTR [di+0x452],0x1
     971:	75 33                	jne    0x9a6
     973:	93                   	xchg   bx,ax
     974:	0a db                	or     bl,bl
     976:	78 1c                	js     0x994
     978:	80 bf 52 04 01       	cmp    BYTE PTR [bx+0x452],0x1
     97d:	75 15                	jne    0x994
     97f:	ff 46 fa             	inc    WORD PTR [bp-0x6]
     982:	ff 76 0a             	push   WORD PTR [bp+0xa]
     985:	ff 76 08             	push   WORD PTR [bp+0x8]
     988:	ff 56 04             	call   WORD PTR [bp+0x4]
     98b:	59                   	pop    cx
     98c:	59                   	pop    cx
     98d:	0b c0                	or     ax,ax
     98f:	7f e2                	jg     0x973
     991:	e9 b2 03             	jmp    0xd46
     994:	ff 76 0a             	push   WORD PTR [bp+0xa]
     997:	ff 76 08             	push   WORD PTR [bp+0x8]
     99a:	53                   	push   bx
     99b:	ff 56 06             	call   WORD PTR [bp+0x6]
     99e:	83 c4 06             	add    sp,0x6
     9a1:	ff 4e fa             	dec    WORD PTR [bp-0x6]
     9a4:	eb a0                	jmp    0x946
     9a6:	3b c7                	cmp    ax,di
     9a8:	74 9c                	je     0x946
     9aa:	ff 76 0a             	push   WORD PTR [bp+0xa]
     9ad:	ff 76 08             	push   WORD PTR [bp+0x8]
     9b0:	50                   	push   ax
     9b1:	ff 56 06             	call   WORD PTR [bp+0x6]
     9b4:	83 c4 06             	add    sp,0x6
     9b7:	ff 4e fa             	dec    WORD PTR [bp-0x6]
     9ba:	e9 a1 03             	jmp    0xd5e
     9bd:	e9 9e 03             	jmp    0xd5e
     9c0:	c7 46 f6 ff ff       	mov    WORD PTR [bp-0xa],0xffff
     9c5:	8e 46 0e             	mov    es,WORD PTR [bp+0xe]
     9c8:	c6 46 ff 20          	mov    BYTE PTR [bp-0x1],0x20
     9cc:	26 ac                	lods   al,BYTE PTR es:[si]
     9ce:	98                   	cbw
     9cf:	89 76 0c             	mov    WORD PTR [bp+0xc],si
     9d2:	97                   	xchg   di,ax
     9d3:	0b ff                	or     di,di
     9d5:	7c 19                	jl     0x9f0
     9d7:	8a 9d 52 04          	mov    bl,BYTE PTR [di+0x452]
     9db:	32 ff                	xor    bh,bh
     9dd:	83 fb 15             	cmp    bx,0x15
     9e0:	76 03                	jbe    0x9e5
     9e2:	e9 61 03             	jmp    0xd46
     9e5:	d1 e3                	shl    bx,1
     9e7:	2e ff a7 fa 0d       	jmp    WORD PTR cs:[bx+0xdfa]
     9ec:	97                   	xchg   di,ax
     9ed:	e9 63 ff             	jmp    0x953
     9f0:	e9 6b 03             	jmp    0xd5e
     9f3:	80 4e ff 01          	or     BYTE PTR [bp-0x1],0x1
     9f7:	eb d3                	jmp    0x9cc
     9f9:	83 ef 30             	sub    di,0x30
     9fc:	87 7e f6             	xchg   WORD PTR [bp-0xa],di
     9ff:	0b ff                	or     di,di
     a01:	7c c9                	jl     0x9cc
     a03:	b8 0a 00             	mov    ax,0xa
     a06:	f7 e7                	mul    di
     a08:	01 46 f6             	add    WORD PTR [bp-0xa],ax
     a0b:	eb bf                	jmp    0x9cc
     a0d:	80 4e ff 08          	or     BYTE PTR [bp-0x1],0x8
     a11:	eb b9                	jmp    0x9cc
     a13:	80 4e ff 04          	or     BYTE PTR [bp-0x1],0x4
     a17:	eb b3                	jmp    0x9cc
     a19:	80 4e ff 02          	or     BYTE PTR [bp-0x1],0x2
     a1d:	eb ad                	jmp    0x9cc
     a1f:	80 66 ff df          	and    BYTE PTR [bp-0x1],0xdf
     a23:	eb a7                	jmp    0x9cc
     a25:	80 4e ff 20          	or     BYTE PTR [bp-0x1],0x20
     a29:	eb a1                	jmp    0x9cc
     a2b:	8b 46 fa             	mov    ax,WORD PTR [bp-0x6]
     a2e:	2b d2                	sub    dx,dx
     a30:	f6 46 ff 01          	test   BYTE PTR [bp-0x1],0x1
     a34:	74 55                	je     0xa8b
     a36:	eb 94                	jmp    0x9cc
     a38:	be 08 00             	mov    si,0x8
     a3b:	eb 0c                	jmp    0xa49
     a3d:	be 0a 00             	mov    si,0xa
     a40:	eb 07                	jmp    0xa49
     a42:	be 10 00             	mov    si,0x10
     a45:	eb 02                	jmp    0xa49
     a47:	33 f6                	xor    si,si
     a49:	f7 c7 20 00          	test   di,0x20
     a4d:	75 09                	jne    0xa58
     a4f:	83 ff 58             	cmp    di,0x58
     a52:	74 04                	je     0xa58
     a54:	80 4e ff 04          	or     BYTE PTR [bp-0x1],0x4
     a58:	16                   	push   ss
     a59:	8d 46 f8             	lea    ax,[bp-0x8]
     a5c:	50                   	push   ax
     a5d:	16                   	push   ss
     a5e:	8d 46 fa             	lea    ax,[bp-0x6]
     a61:	50                   	push   ax
     a62:	8b 46 f6             	mov    ax,WORD PTR [bp-0xa]
     a65:	25 ff 7f             	and    ax,0x7fff
     a68:	50                   	push   ax
     a69:	56                   	push   si
     a6a:	ff 76 0a             	push   WORD PTR [bp+0xa]
     a6d:	ff 76 08             	push   WORD PTR [bp+0x8]
     a70:	ff 76 06             	push   WORD PTR [bp+0x6]
     a73:	ff 76 04             	push   WORD PTR [bp+0x4]
     a76:	e8 df 03             	call   0xe58
     a79:	83 c4 14             	add    sp,0x14
     a7c:	83 7e f8 00          	cmp    WORD PTR [bp-0x8],0x0
     a80:	7e 1d                	jle    0xa9f
     a82:	f6 46 ff 01          	test   BYTE PTR [bp-0x1],0x1
     a86:	75 14                	jne    0xa9c
     a88:	ff 46 fc             	inc    WORD PTR [bp-0x4]
     a8b:	e8 9f fe             	call   0x92d
     a8e:	73 03                	jae    0xa93
     a90:	e9 cb 02             	jmp    0xd5e
     a93:	ab                   	stos   WORD PTR es:[di],ax
     a94:	f6 46 ff 04          	test   BYTE PTR [bp-0x1],0x4
     a98:	74 02                	je     0xa9c
     a9a:	92                   	xchg   dx,ax
     a9b:	ab                   	stos   WORD PTR es:[di],ax
     a9c:	e9 a4 fe             	jmp    0x943
     a9f:	7c 03                	jl     0xaa4
     aa1:	e9 ba 02             	jmp    0xd5e
     aa4:	e9 9f 02             	jmp    0xd46
     aa7:	e8 00 00             	call   0xaaa
     aaa:	e9 b8 02             	jmp    0xd65
     aad:	ff 76 0a             	push   WORD PTR [bp+0xa]
     ab0:	ff 76 08             	push   WORD PTR [bp+0x8]
     ab3:	50                   	push   ax
     ab4:	ff 56 06             	call   WORD PTR [bp+0x6]
     ab7:	83 c4 06             	add    sp,0x6
     aba:	ff 4e fa             	dec    WORD PTR [bp-0x6]
     abd:	81 66 f6 ff 7f       	and    WORD PTR [bp-0xa],0x7fff
     ac2:	e8 00 00             	call   0xac5
     ac5:	e9 c7 02             	jmp    0xd8f
     ac8:	52                   	push   dx
     ac9:	3c 3a                	cmp    al,0x3a
     acb:	74 17                	je     0xae4
     acd:	0b c0                	or     ax,ax
     acf:	7e 10                	jle    0xae1
     ad1:	ff 76 0a             	push   WORD PTR [bp+0xa]
     ad4:	ff 76 08             	push   WORD PTR [bp+0x8]
     ad7:	50                   	push   ax
     ad8:	ff 56 06             	call   WORD PTR [bp+0x6]
     adb:	83 c4 06             	add    sp,0x6
     ade:	ff 4e fa             	dec    WORD PTR [bp-0x6]
     ae1:	5a                   	pop    dx
     ae2:	eb 3d                	jmp    0xb21
     ae4:	e8 00 00             	call   0xae7
     ae7:	e9 a5 02             	jmp    0xd8f
     aea:	5b                   	pop    bx
     aeb:	0b c0                	or     ax,ax
     aed:	7e 14                	jle    0xb03
     aef:	52                   	push   dx
     af0:	53                   	push   bx
     af1:	ff 76 0a             	push   WORD PTR [bp+0xa]
     af4:	ff 76 08             	push   WORD PTR [bp+0x8]
     af7:	50                   	push   ax
     af8:	ff 56 06             	call   WORD PTR [bp+0x6]
     afb:	83 c4 06             	add    sp,0x6
     afe:	ff 4e fa             	dec    WORD PTR [bp-0x6]
     b01:	5b                   	pop    bx
     b02:	5a                   	pop    dx
     b03:	f6 46 ff 01          	test   BYTE PTR [bp-0x1],0x1
     b07:	75 15                	jne    0xb1e
     b09:	e8 21 fe             	call   0x92d
     b0c:	73 03                	jae    0xb11
     b0e:	e9 4d 02             	jmp    0xd5e
     b11:	ff 46 fc             	inc    WORD PTR [bp-0x4]
     b14:	92                   	xchg   dx,ax
     b15:	ab                   	stos   WORD PTR es:[di],ax
     b16:	f6 46 ff 20          	test   BYTE PTR [bp-0x1],0x20
     b1a:	74 02                	je     0xb1e
     b1c:	93                   	xchg   bx,ax
     b1d:	ab                   	stos   WORD PTR es:[di],ax
     b1e:	e9 22 fe             	jmp    0x943
     b21:	e9 3a 02             	jmp    0xd5e
     b24:	e9 1f 02             	jmp    0xd46
     b27:	16                   	push   ss
     b28:	8d 46 f8             	lea    ax,[bp-0x8]
     b2b:	50                   	push   ax
     b2c:	16                   	push   ss
     b2d:	8d 46 fa             	lea    ax,[bp-0x6]
     b30:	50                   	push   ax
     b31:	b8 ff 7f             	mov    ax,0x7fff
     b34:	23 46 f6             	and    ax,WORD PTR [bp-0xa]
     b37:	50                   	push   ax
     b38:	ff 76 0a             	push   WORD PTR [bp+0xa]
     b3b:	ff 76 08             	push   WORD PTR [bp+0x8]
     b3e:	ff 76 06             	push   WORD PTR [bp+0x6]
     b41:	ff 76 04             	push   WORD PTR [bp+0x4]
     b44:	e8 3d 1b             	call   0x2684
     b47:	83 c4 12             	add    sp,0x12
     b4a:	83 7e f8 00          	cmp    WORD PTR [bp-0x8],0x0
     b4e:	7e 3e                	jle    0xb8e
     b50:	8a 46 ff             	mov    al,BYTE PTR [bp-0x1]
     b53:	98                   	cbw
     b54:	a9 01 00             	test   ax,0x1
     b57:	75 2f                	jne    0xb88
     b59:	e8 d1 fd             	call   0x92d
     b5c:	73 03                	jae    0xb61
     b5e:	e9 fd 01             	jmp    0xd5e
     b61:	ff 46 fc             	inc    WORD PTR [bp-0x4]
     b64:	f6 46 ff 04          	test   BYTE PTR [bp-0x1],0x4
     b68:	74 05                	je     0xb6f
     b6a:	b8 04 00             	mov    ax,0x4
     b6d:	eb 0d                	jmp    0xb7c
     b6f:	f6 46 ff 08          	test   BYTE PTR [bp-0x1],0x8
     b73:	74 05                	je     0xb7a
     b75:	b8 08 00             	mov    ax,0x8
     b78:	eb 02                	jmp    0xb7c
     b7a:	33 c0                	xor    ax,ax
     b7c:	50                   	push   ax
     b7d:	06                   	push   es
     b7e:	57                   	push   di
     b7f:	e8 0c 1b             	call   0x268e
     b82:	83 c4 06             	add    sp,0x6
     b85:	e9 bb fd             	jmp    0x943
     b88:	e8 0d 1b             	call   0x2698
     b8b:	e9 b5 fd             	jmp    0x943
     b8e:	e8 07 1b             	call   0x2698
     b91:	7c 91                	jl     0xb24
     b93:	e9 c8 01             	jmp    0xd5e
     b96:	e8 00 00             	call   0xb99
     b99:	e9 c9 01             	jmp    0xd65
     b9c:	f6 46 ff 01          	test   BYTE PTR [bp-0x1],0x1
     ba0:	75 0b                	jne    0xbad
     ba2:	e8 88 fd             	call   0x92d
     ba5:	73 03                	jae    0xbaa
     ba7:	e9 b4 01             	jmp    0xd5e
     baa:	ff 46 fc             	inc    WORD PTR [bp-0x4]
     bad:	81 66 f6 ff 7f       	and    WORD PTR [bp-0xa],0x7fff
     bb2:	74 2d                	je     0xbe1
     bb4:	f6 46 ff 01          	test   BYTE PTR [bp-0x1],0x1
     bb8:	75 01                	jne    0xbbb
     bba:	aa                   	stos   BYTE PTR es:[di],al
     bbb:	ff 46 fa             	inc    WORD PTR [bp-0x6]
     bbe:	06                   	push   es
     bbf:	ff 76 0a             	push   WORD PTR [bp+0xa]
     bc2:	ff 76 08             	push   WORD PTR [bp+0x8]
     bc5:	ff 56 04             	call   WORD PTR [bp+0x4]
     bc8:	59                   	pop    cx
     bc9:	59                   	pop    cx
     bca:	07                   	pop    es
     bcb:	0b c0                	or     ax,ax
     bcd:	7e 12                	jle    0xbe1
     bcf:	0a c0                	or     al,al
     bd1:	78 09                	js     0xbdc
     bd3:	93                   	xchg   bx,ax
     bd4:	80 bf 52 04 01       	cmp    BYTE PTR [bx+0x452],0x1
     bd9:	93                   	xchg   bx,ax
     bda:	7e 05                	jle    0xbe1
     bdc:	ff 4e f6             	dec    WORD PTR [bp-0xa]
     bdf:	7f d3                	jg     0xbb4
     be1:	06                   	push   es
     be2:	ff 76 0a             	push   WORD PTR [bp+0xa]
     be5:	ff 76 08             	push   WORD PTR [bp+0x8]
     be8:	50                   	push   ax
     be9:	ff 56 06             	call   WORD PTR [bp+0x6]
     bec:	83 c4 06             	add    sp,0x6
     bef:	07                   	pop    es
     bf0:	ff 4e fa             	dec    WORD PTR [bp-0x6]
     bf3:	f6 46 ff 01          	test   BYTE PTR [bp-0x1],0x1
     bf7:	75 03                	jne    0xbfc
     bf9:	b0 00                	mov    al,0x0
     bfb:	aa                   	stos   BYTE PTR es:[di],al
     bfc:	e9 44 fd             	jmp    0x943
     bff:	f6 46 ff 01          	test   BYTE PTR [bp-0x1],0x1
     c03:	75 08                	jne    0xc0d
     c05:	e8 25 fd             	call   0x92d
     c08:	73 03                	jae    0xc0d
     c0a:	e9 51 01             	jmp    0xd5e
     c0d:	8b 76 f6             	mov    si,WORD PTR [bp-0xa]
     c10:	0b f6                	or     si,si
     c12:	7d 03                	jge    0xc17
     c14:	be 01 00             	mov    si,0x1
     c17:	74 1e                	je     0xc37
     c19:	ff 46 fa             	inc    WORD PTR [bp-0x6]
     c1c:	06                   	push   es
     c1d:	ff 76 0a             	push   WORD PTR [bp+0xa]
     c20:	ff 76 08             	push   WORD PTR [bp+0x8]
     c23:	ff 56 04             	call   WORD PTR [bp+0x4]
     c26:	59                   	pop    cx
     c27:	59                   	pop    cx
     c28:	07                   	pop    es
     c29:	0b c0                	or     ax,ax
     c2b:	7c 16                	jl     0xc43
     c2d:	f6 46 ff 01          	test   BYTE PTR [bp-0x1],0x1
     c31:	75 01                	jne    0xc34
     c33:	aa                   	stos   BYTE PTR es:[di],al
     c34:	4e                   	dec    si
     c35:	7f e2                	jg     0xc19
     c37:	f6 46 ff 01          	test   BYTE PTR [bp-0x1],0x1
     c3b:	75 03                	jne    0xc40
     c3d:	ff 46 fc             	inc    WORD PTR [bp-0x4]
     c40:	e9 00 fd             	jmp    0x943
     c43:	e9 00 01             	jmp    0xd46
     c46:	06                   	push   es
     c47:	2b c0                	sub    ax,ax
     c49:	fc                   	cld
     c4a:	16                   	push   ss
     c4b:	07                   	pop    es
     c4c:	8d 7e d6             	lea    di,[bp-0x2a]
     c4f:	b9 10 00             	mov    cx,0x10
     c52:	f3 ab                	rep stos WORD PTR es:[di],ax
     c54:	07                   	pop    es
     c55:	26 ac                	lods   al,BYTE PTR es:[si]
     c57:	80 66 ff ef          	and    BYTE PTR [bp-0x1],0xef
     c5b:	3c 5e                	cmp    al,0x5e
     c5d:	75 06                	jne    0xc65
     c5f:	80 4e ff 10          	or     BYTE PTR [bp-0x1],0x10
     c63:	26 ac                	lods   al,BYTE PTR es:[si]
     c65:	b4 00                	mov    ah,0x0
     c67:	8a d0                	mov    dl,al
     c69:	8b f8                	mov    di,ax
     c6b:	b1 03                	mov    cl,0x3
     c6d:	d3 ef                	shr    di,cl
     c6f:	b9 07 01             	mov    cx,0x107
     c72:	22 ca                	and    cl,dl
     c74:	d2 e5                	shl    ch,cl
     c76:	08 6b d6             	or     BYTE PTR [bp+di-0x2a],ch
     c79:	26 ac                	lods   al,BYTE PTR es:[si]
     c7b:	3c 00                	cmp    al,0x0
     c7d:	74 29                	je     0xca8
     c7f:	3c 5d                	cmp    al,0x5d
     c81:	74 28                	je     0xcab
     c83:	3c 2d                	cmp    al,0x2d
     c85:	75 e0                	jne    0xc67
     c87:	26 3a 14             	cmp    dl,BYTE PTR es:[si]
     c8a:	77 db                	ja     0xc67
     c8c:	26 80 3c 5d          	cmp    BYTE PTR es:[si],0x5d
     c90:	74 d5                	je     0xc67
     c92:	26 ac                	lods   al,BYTE PTR es:[si]
     c94:	2a c2                	sub    al,dl
     c96:	74 e1                	je     0xc79
     c98:	02 d0                	add    dl,al
     c9a:	d0 c5                	rol    ch,1
     c9c:	83 d7 00             	adc    di,0x0
     c9f:	08 6b d6             	or     BYTE PTR [bp+di-0x2a],ch
     ca2:	fe c8                	dec    al
     ca4:	75 f4                	jne    0xc9a
     ca6:	eb d1                	jmp    0xc79
     ca8:	e9 b3 00             	jmp    0xd5e
     cab:	89 76 0c             	mov    WORD PTR [bp+0xc],si
     cae:	81 66 f6 ff 7f       	and    WORD PTR [bp-0xa],0x7fff
     cb3:	8b 76 f6             	mov    si,WORD PTR [bp-0xa]
     cb6:	f6 46 ff 01          	test   BYTE PTR [bp-0x1],0x1
     cba:	75 08                	jne    0xcc4
     cbc:	e8 6e fc             	call   0x92d
     cbf:	73 03                	jae    0xcc4
     cc1:	e9 9a 00             	jmp    0xd5e
     cc4:	4e                   	dec    si
     cc5:	7c 58                	jl     0xd1f
     cc7:	ff 46 fa             	inc    WORD PTR [bp-0x6]
     cca:	06                   	push   es
     ccb:	ff 76 0a             	push   WORD PTR [bp+0xa]
     cce:	ff 76 08             	push   WORD PTR [bp+0x8]
     cd1:	ff 56 04             	call   WORD PTR [bp+0x4]
     cd4:	59                   	pop    cx
     cd5:	59                   	pop    cx
     cd6:	07                   	pop    es
     cd7:	0b c0                	or     ax,ax
     cd9:	7c 59                	jl     0xd34
     cdb:	96                   	xchg   si,ax
     cdc:	8b de                	mov    bx,si
     cde:	b1 03                	mov    cl,0x3
     ce0:	d3 ee                	shr    si,cl
     ce2:	b9 07 01             	mov    cx,0x107
     ce5:	22 cb                	and    cl,bl
     ce7:	d2 e5                	shl    ch,cl
     ce9:	84 6a d6             	test   BYTE PTR [bp+si-0x2a],ch
     cec:	96                   	xchg   si,ax
     ced:	93                   	xchg   bx,ax
     cee:	74 08                	je     0xcf8
     cf0:	f6 46 ff 10          	test   BYTE PTR [bp-0x1],0x10
     cf4:	74 08                	je     0xcfe
     cf6:	eb 0f                	jmp    0xd07
     cf8:	f6 46 ff 10          	test   BYTE PTR [bp-0x1],0x10
     cfc:	74 09                	je     0xd07
     cfe:	f6 46 ff 01          	test   BYTE PTR [bp-0x1],0x1
     d02:	75 c0                	jne    0xcc4
     d04:	aa                   	stos   BYTE PTR es:[di],al
     d05:	eb bd                	jmp    0xcc4
     d07:	06                   	push   es
     d08:	ff 76 0a             	push   WORD PTR [bp+0xa]
     d0b:	ff 76 08             	push   WORD PTR [bp+0x8]
     d0e:	50                   	push   ax
     d0f:	ff 56 06             	call   WORD PTR [bp+0x6]
     d12:	83 c4 06             	add    sp,0x6
     d15:	07                   	pop    es
     d16:	ff 4e fa             	dec    WORD PTR [bp-0x6]
     d19:	46                   	inc    si
     d1a:	3b 76 f6             	cmp    si,WORD PTR [bp-0xa]
     d1d:	7d 09                	jge    0xd28
     d1f:	f6 46 ff 01          	test   BYTE PTR [bp-0x1],0x1
     d23:	75 0c                	jne    0xd31
     d25:	ff 46 fc             	inc    WORD PTR [bp-0x4]
     d28:	f6 46 ff 01          	test   BYTE PTR [bp-0x1],0x1
     d2c:	75 03                	jne    0xd31
     d2e:	b0 00                	mov    al,0x0
     d30:	aa                   	stos   BYTE PTR es:[di],al
     d31:	e9 0f fc             	jmp    0x943
     d34:	46                   	inc    si
     d35:	3b 76 f6             	cmp    si,WORD PTR [bp-0xa]
     d38:	7d 0c                	jge    0xd46
     d3a:	f6 46 ff 01          	test   BYTE PTR [bp-0x1],0x1
     d3e:	75 06                	jne    0xd46
     d40:	b0 00                	mov    al,0x0
     d42:	aa                   	stos   BYTE PTR es:[di],al
     d43:	ff 46 fc             	inc    WORD PTR [bp-0x4]
     d46:	ff 76 0a             	push   WORD PTR [bp+0xa]
     d49:	ff 76 08             	push   WORD PTR [bp+0x8]
     d4c:	b8 ff ff             	mov    ax,0xffff
     d4f:	50                   	push   ax
     d50:	ff 56 06             	call   WORD PTR [bp+0x6]
     d53:	83 c4 06             	add    sp,0x6
     d56:	83 7e fc 01          	cmp    WORD PTR [bp-0x4],0x1
     d5a:	83 5e fc 00          	sbb    WORD PTR [bp-0x4],0x0
     d5e:	07                   	pop    es
     d5f:	8b 46 fc             	mov    ax,WORD PTR [bp-0x4]
     d62:	e9 8e 00             	jmp    0xdf3
     d65:	ff 46 fa             	inc    WORD PTR [bp-0x6]
     d68:	ff 76 0a             	push   WORD PTR [bp+0xa]
     d6b:	ff 76 08             	push   WORD PTR [bp+0x8]
     d6e:	ff 56 04             	call   WORD PTR [bp+0x4]
     d71:	59                   	pop    cx
     d72:	59                   	pop    cx
     d73:	0b c0                	or     ax,ax
     d75:	7e 13                	jle    0xd8a
     d77:	0a c0                	or     al,al
     d79:	78 09                	js     0xd84
     d7b:	93                   	xchg   bx,ax
     d7c:	80 bf 52 04 01       	cmp    BYTE PTR [bx+0x452],0x1
     d81:	93                   	xchg   bx,ax
     d82:	74 e1                	je     0xd65
     d84:	59                   	pop    cx
     d85:	83 c1 03             	add    cx,0x3
     d88:	ff e1                	jmp    cx
     d8a:	74 f8                	je     0xd84
     d8c:	59                   	pop    cx
     d8d:	eb b7                	jmp    0xd46
     d8f:	2b d2                	sub    dx,dx
     d91:	b9 04 00             	mov    cx,0x4
     d94:	ff 4e f6             	dec    WORD PTR [bp-0xa]
     d97:	7c 49                	jl     0xde2
     d99:	52                   	push   dx
     d9a:	51                   	push   cx
     d9b:	ff 46 fa             	inc    WORD PTR [bp-0x6]
     d9e:	ff 76 0a             	push   WORD PTR [bp+0xa]
     da1:	ff 76 08             	push   WORD PTR [bp+0x8]
     da4:	ff 56 04             	call   WORD PTR [bp+0x4]
     da7:	59                   	pop    cx
     da8:	59                   	pop    cx
     da9:	59                   	pop    cx
     daa:	5a                   	pop    dx
     dab:	0b c0                	or     ax,ax
     dad:	7e 35                	jle    0xde4
     daf:	fe c9                	dec    cl
     db1:	7c 31                	jl     0xde4
     db3:	8a e8                	mov    ch,al
     db5:	80 ed 30             	sub    ch,0x30
     db8:	72 2a                	jb     0xde4
     dba:	80 fd 0a             	cmp    ch,0xa
     dbd:	72 17                	jb     0xdd6
     dbf:	80 ed 11             	sub    ch,0x11
     dc2:	72 20                	jb     0xde4
     dc4:	80 fd 06             	cmp    ch,0x6
     dc7:	72 0a                	jb     0xdd3
     dc9:	80 ed 20             	sub    ch,0x20
     dcc:	72 16                	jb     0xde4
     dce:	80 fd 06             	cmp    ch,0x6
     dd1:	73 11                	jae    0xde4
     dd3:	80 c5 0a             	add    ch,0xa
     dd6:	d1 e2                	shl    dx,1
     dd8:	d1 e2                	shl    dx,1
     dda:	d1 e2                	shl    dx,1
     ddc:	d1 e2                	shl    dx,1
     dde:	02 d5                	add    dl,ch
     de0:	eb b2                	jmp    0xd94
     de2:	2b c0                	sub    ax,ax
     de4:	80 f9 04             	cmp    cl,0x4
     de7:	74 06                	je     0xdef
     de9:	59                   	pop    cx
     dea:	83 c1 03             	add    cx,0x3
     ded:	ff e1                	jmp    cx
     def:	59                   	pop    cx
     df0:	e9 53 ff             	jmp    0xd46
     df3:	1f                   	pop    ds
     df4:	5f                   	pop    di
     df5:	5e                   	pop    si
     df6:	8b e5                	mov    sp,bp
     df8:	5d                   	pop    bp
     df9:	c3                   	ret
     dfa:	5e                   	pop    si
     dfb:	0d 5e 0d             	or     ax,0xd5e
     dfe:	5e                   	pop    si
     dff:	0d ec 09             	or     ax,0x9ec
     e02:	f3 09 f9             	repz or cx,di
     e05:	09 ff                	or     di,di
     e07:	0b 3d                	or     di,WORD PTR [di]
     e09:	0a 3d                	or     bh,BYTE PTR [di]
     e0b:	0a 47 0a             	or     al,BYTE PTR [bx+0xa]
     e0e:	27                   	daa
     e0f:	0b 0d                	or     cx,WORD PTR [di]
     e11:	0a 19                	or     bl,BYTE PTR [bx+di]
     e13:	0a 13                	or     dl,BYTE PTR [bp+di]
     e15:	0a 38                	or     bh,BYTE PTR [bx+si]
     e17:	0a 96 0b 46          	or     dl,BYTE PTR [bp+0x460b]
     e1b:	0c 2b                	or     al,0x2b
     e1d:	0a 42 0a             	or     al,BYTE PTR [bp+si+0xa]
     e20:	a7                   	cmps   WORD PTR ds:[si],WORD PTR es:[di]
     e21:	0a 1f                	or     bl,BYTE PTR [bx]
     e23:	0a 25                	or     ah,BYTE PTR [di]
     e25:	0a 1e b8 55          	or     bl,BYTE PTR ds:0x55b8
     e29:	07                   	pop    es
     e2a:	8e d8                	mov    ds,ax
     e2c:	53                   	push   bx
     e2d:	80 eb 30             	sub    bl,0x30
     e30:	72 22                	jb     0xe54
     e32:	80 fb 09             	cmp    bl,0x9
     e35:	76 12                	jbe    0xe49
     e37:	80 fb 2a             	cmp    bl,0x2a
     e3a:	77 05                	ja     0xe41
     e3c:	80 eb 07             	sub    bl,0x7
     e3f:	eb 03                	jmp    0xe44
     e41:	80 eb 27             	sub    bl,0x27
     e44:	80 fb 09             	cmp    bl,0x9
     e47:	76 0b                	jbe    0xe54
     e49:	3a d9                	cmp    bl,cl
     e4b:	73 07                	jae    0xe54
     e4d:	44                   	inc    sp
     e4e:	44                   	inc    sp
     e4f:	f8                   	clc
     e50:	b7 00                	mov    bh,0x0
     e52:	eb 02                	jmp    0xe56
     e54:	5b                   	pop    bx
     e55:	f9                   	stc
     e56:	1f                   	pop    ds
     e57:	c3                   	ret
     e58:	55                   	push   bp
     e59:	8b ec                	mov    bp,sp
     e5b:	83 ec 06             	sub    sp,0x6
     e5e:	56                   	push   si
     e5f:	57                   	push   di
     e60:	1e                   	push   ds
     e61:	b8 55 07             	mov    ax,0x755
     e64:	8e d8                	mov    ds,ax
     e66:	c6 46 ff 00          	mov    BYTE PTR [bp-0x1],0x0
     e6a:	c7 46 fc 00 00       	mov    WORD PTR [bp-0x4],0x0
     e6f:	c7 46 fa 01 00       	mov    WORD PTR [bp-0x6],0x1
     e74:	ff 46 fc             	inc    WORD PTR [bp-0x4]
     e77:	ff 76 0a             	push   WORD PTR [bp+0xa]
     e7a:	ff 76 08             	push   WORD PTR [bp+0x8]
     e7d:	ff 56 04             	call   WORD PTR [bp+0x4]
     e80:	59                   	pop    cx
     e81:	59                   	pop    cx
     e82:	0b c0                	or     ax,ax
     e84:	7c 76                	jl     0xefc
     e86:	98                   	cbw
     e87:	93                   	xchg   bx,ax
     e88:	f6 c3 80             	test   bl,0x80
     e8b:	75 0d                	jne    0xe9a
     e8d:	b8 55 07             	mov    ax,0x755
     e90:	8e d8                	mov    ds,ax
     e92:	bf 15 01             	mov    di,0x115
     e95:	f6 01 01             	test   BYTE PTR [bx+di],0x1
     e98:	75 da                	jne    0xe74
     e9a:	93                   	xchg   bx,ax
     e9b:	ff 4e 0e             	dec    WORD PTR [bp+0xe]
     e9e:	7c 63                	jl     0xf03
     ea0:	3c 2b                	cmp    al,0x2b
     ea2:	74 07                	je     0xeab
     ea4:	3c 2d                	cmp    al,0x2d
     ea6:	75 1a                	jne    0xec2
     ea8:	fe 46 ff             	inc    BYTE PTR [bp-0x1]
     eab:	ff 4e 0e             	dec    WORD PTR [bp+0xe]
     eae:	7c 53                	jl     0xf03
     eb0:	ff 46 fc             	inc    WORD PTR [bp-0x4]
     eb3:	ff 76 0a             	push   WORD PTR [bp+0xa]
     eb6:	ff 76 08             	push   WORD PTR [bp+0x8]
     eb9:	ff 56 04             	call   WORD PTR [bp+0x4]
     ebc:	59                   	pop    cx
     ebd:	59                   	pop    cx
     ebe:	0b c0                	or     ax,ax
     ec0:	7c 3a                	jl     0xefc
     ec2:	2b f6                	sub    si,si
     ec4:	8b fe                	mov    di,si
     ec6:	8b 4e 0c             	mov    cx,WORD PTR [bp+0xc]
     ec9:	e3 56                	jcxz   0xf21
     ecb:	83 f9 24             	cmp    cx,0x24
     ece:	77 33                	ja     0xf03
     ed0:	80 f9 02             	cmp    cl,0x2
     ed3:	72 2e                	jb     0xf03
     ed5:	3c 30                	cmp    al,0x30
     ed7:	75 78                	jne    0xf51
     ed9:	80 f9 10             	cmp    cl,0x10
     edc:	75 71                	jne    0xf4f
     ede:	ff 4e 0e             	dec    WORD PTR [bp+0xe]
     ee1:	7c 3b                	jl     0xf1e
     ee3:	ff 46 fc             	inc    WORD PTR [bp-0x4]
     ee6:	ff 76 0a             	push   WORD PTR [bp+0xa]
     ee9:	ff 76 08             	push   WORD PTR [bp+0x8]
     eec:	ff 56 04             	call   WORD PTR [bp+0x4]
     eef:	59                   	pop    cx
     ef0:	59                   	pop    cx
     ef1:	3c 78                	cmp    al,0x78
     ef3:	74 5a                	je     0xf4f
     ef5:	3c 58                	cmp    al,0x58
     ef7:	74 56                	je     0xf4f
     ef9:	e9 7f 00             	jmp    0xf7b
     efc:	c7 46 fa ff ff       	mov    WORD PTR [bp-0x6],0xffff
     f01:	eb 05                	jmp    0xf08
     f03:	c7 46 fa 00 00       	mov    WORD PTR [bp-0x6],0x0
     f08:	ff 76 0a             	push   WORD PTR [bp+0xa]
     f0b:	ff 76 08             	push   WORD PTR [bp+0x8]
     f0e:	50                   	push   ax
     f0f:	ff 56 06             	call   WORD PTR [bp+0x6]
     f12:	83 c4 06             	add    sp,0x6
     f15:	ff 4e fc             	dec    WORD PTR [bp-0x4]
     f18:	2b c0                	sub    ax,ax
     f1a:	99                   	cwd
     f1b:	e9 b7 00             	jmp    0xfd5
     f1e:	e9 a4 00             	jmp    0xfc5
     f21:	3c 30                	cmp    al,0x30
     f23:	c7 46 0c 0a 00       	mov    WORD PTR [bp+0xc],0xa
     f28:	75 27                	jne    0xf51
     f2a:	ff 4e 0e             	dec    WORD PTR [bp+0xe]
     f2d:	7c ef                	jl     0xf1e
     f2f:	ff 46 fc             	inc    WORD PTR [bp-0x4]
     f32:	ff 76 0a             	push   WORD PTR [bp+0xa]
     f35:	ff 76 08             	push   WORD PTR [bp+0x8]
     f38:	ff 56 04             	call   WORD PTR [bp+0x4]
     f3b:	59                   	pop    cx
     f3c:	59                   	pop    cx
     f3d:	c7 46 0c 08 00       	mov    WORD PTR [bp+0xc],0x8
     f42:	3c 78                	cmp    al,0x78
     f44:	74 04                	je     0xf4a
     f46:	3c 58                	cmp    al,0x58
     f48:	75 31                	jne    0xf7b
     f4a:	c7 46 0c 10 00       	mov    WORD PTR [bp+0xc],0x10
     f4f:	eb 17                	jmp    0xf68
     f51:	8b 4e 0c             	mov    cx,WORD PTR [bp+0xc]
     f54:	93                   	xchg   bx,ax
     f55:	e8 ce fe             	call   0xe26
     f58:	93                   	xchg   bx,ax
     f59:	72 a8                	jb     0xf03
     f5b:	96                   	xchg   si,ax
     f5c:	eb 0a                	jmp    0xf68
     f5e:	96                   	xchg   si,ax
     f5f:	f7 66 0c             	mul    WORD PTR [bp+0xc]
     f62:	03 f0                	add    si,ax
     f64:	13 fa                	adc    di,dx
     f66:	75 30                	jne    0xf98
     f68:	ff 4e 0e             	dec    WORD PTR [bp+0xe]
     f6b:	7c 58                	jl     0xfc5
     f6d:	ff 46 fc             	inc    WORD PTR [bp-0x4]
     f70:	ff 76 0a             	push   WORD PTR [bp+0xa]
     f73:	ff 76 08             	push   WORD PTR [bp+0x8]
     f76:	ff 56 04             	call   WORD PTR [bp+0x4]
     f79:	59                   	pop    cx
     f7a:	59                   	pop    cx
     f7b:	8b 4e 0c             	mov    cx,WORD PTR [bp+0xc]
     f7e:	93                   	xchg   bx,ax
     f7f:	e8 a4 fe             	call   0xe26
     f82:	93                   	xchg   bx,ax
     f83:	73 d9                	jae    0xf5e
     f85:	eb 2e                	jmp    0xfb5
     f87:	96                   	xchg   si,ax
     f88:	f7 e1                	mul    cx
     f8a:	97                   	xchg   di,ax
     f8b:	87 ca                	xchg   dx,cx
     f8d:	f7 e2                	mul    dx
     f8f:	03 f7                	add    si,di
     f91:	13 c1                	adc    ax,cx
     f93:	97                   	xchg   di,ax
     f94:	12 d6                	adc    dl,dh
     f96:	75 51                	jne    0xfe9
     f98:	ff 4e 0e             	dec    WORD PTR [bp+0xe]
     f9b:	7c 28                	jl     0xfc5
     f9d:	ff 46 fc             	inc    WORD PTR [bp-0x4]
     fa0:	ff 76 0a             	push   WORD PTR [bp+0xa]
     fa3:	ff 76 08             	push   WORD PTR [bp+0x8]
     fa6:	ff 56 04             	call   WORD PTR [bp+0x4]
     fa9:	59                   	pop    cx
     faa:	59                   	pop    cx
     fab:	8b 4e 0c             	mov    cx,WORD PTR [bp+0xc]
     fae:	93                   	xchg   bx,ax
     faf:	e8 74 fe             	call   0xe26
     fb2:	93                   	xchg   bx,ax
     fb3:	73 d2                	jae    0xf87
     fb5:	ff 76 0a             	push   WORD PTR [bp+0xa]
     fb8:	ff 76 08             	push   WORD PTR [bp+0x8]
     fbb:	50                   	push   ax
     fbc:	ff 56 06             	call   WORD PTR [bp+0x6]
     fbf:	83 c4 06             	add    sp,0x6
     fc2:	ff 4e fc             	dec    WORD PTR [bp-0x4]
     fc5:	8b d7                	mov    dx,di
     fc7:	96                   	xchg   si,ax
     fc8:	80 7e ff 00          	cmp    BYTE PTR [bp-0x1],0x0
     fcc:	74 07                	je     0xfd5
     fce:	f7 da                	neg    dx
     fd0:	f7 d8                	neg    ax
     fd2:	83 da 00             	sbb    dx,0x0
     fd5:	c4 7e 10             	les    di,DWORD PTR [bp+0x10]
     fd8:	8b 5e fc             	mov    bx,WORD PTR [bp-0x4]
     fdb:	26 01 1d             	add    WORD PTR es:[di],bx
     fde:	c4 7e 14             	les    di,DWORD PTR [bp+0x14]
     fe1:	8b 5e fa             	mov    bx,WORD PTR [bp-0x6]
     fe4:	26 89 1d             	mov    WORD PTR es:[di],bx
     fe7:	eb 16                	jmp    0xfff
     fe9:	b8 ff ff             	mov    ax,0xffff
     fec:	ba ff 7f             	mov    dx,0x7fff
     fef:	02 46 ff             	add    al,BYTE PTR [bp-0x1]
     ff2:	80 d4 00             	adc    ah,0x0
     ff5:	83 d2 00             	adc    dx,0x0
     ff8:	c7 46 fa 02 00       	mov    WORD PTR [bp-0x6],0x2
     ffd:	eb d6                	jmp    0xfd5
     fff:	1f                   	pop    ds
    1000:	5f                   	pop    di
    1001:	5e                   	pop    si
    1002:	8b e5                	mov    sp,bp
    1004:	5d                   	pop    bp
    1005:	c3                   	ret
    1006:	1e                   	push   ds
    1007:	b8 55 07             	mov    ax,0x755
    100a:	8e d8                	mov    ds,ax
    100c:	b9 05 00             	mov    cx,0x5
    100f:	eb 44                	jmp    0x1055
    1011:	8b d9                	mov    bx,cx
    1013:	d1 e3                	shl    bx,1
    1015:	b8 55 07             	mov    ax,0x755
    1018:	8e c0                	mov    es,ax
    101a:	26 c7 87 b4 03 00 00 	mov    WORD PTR es:[bx+0x3b4],0x0
    1021:	8b c1                	mov    ax,cx
    1023:	ba 14 00             	mov    dx,0x14
    1026:	f7 ea                	imul   dx
    1028:	ba 55 07             	mov    dx,0x755
    102b:	8b d8                	mov    bx,ax
    102d:	8e c2                	mov    es,dx
    102f:	26 c6 87 26 02 ff    	mov    BYTE PTR es:[bx+0x226],0xff
    1035:	8b c1                	mov    ax,cx
    1037:	ba 14 00             	mov    dx,0x14
    103a:	f7 ea                	imul   dx
    103c:	05 22 02             	add    ax,0x222
    103f:	50                   	push   ax
    1040:	8b c1                	mov    ax,cx
    1042:	ba 14 00             	mov    dx,0x14
    1045:	f7 ea                	imul   dx
    1047:	ba 55 07             	mov    dx,0x755
    104a:	8b d8                	mov    bx,ax
    104c:	8e c2                	mov    es,dx
    104e:	58                   	pop    ax
    104f:	26 89 87 34 02       	mov    WORD PTR es:[bx+0x234],ax
    1054:	41                   	inc    cx
    1055:	b8 55 07             	mov    ax,0x755
    1058:	8e c0                	mov    es,ax
    105a:	26 39 0e b2 03       	cmp    WORD PTR es:0x3b2,cx
    105f:	77 b0                	ja     0x1011
    1061:	b8 55 07             	mov    ax,0x755
    1064:	8e c0                	mov    es,ax
    1066:	26 a0 26 02          	mov    al,es:0x226
    106a:	98                   	cbw
    106b:	50                   	push   ax
    106c:	90                   	nop
    106d:	0e                   	push   cs
    106e:	e8 12 f6             	call   0x683
    1071:	59                   	pop    cx
    1072:	0b c0                	or     ax,ax
    1074:	75 0c                	jne    0x1082
    1076:	b8 55 07             	mov    ax,0x755
    1079:	8e c0                	mov    es,ax
    107b:	26 81 26 24 02 ff fd 	and    WORD PTR es:0x224,0xfdff
    1082:	b8 00 02             	mov    ax,0x200
    1085:	50                   	push   ax
    1086:	b8 55 07             	mov    ax,0x755
    1089:	8e c0                	mov    es,ax
    108b:	26 f7 06 24 02 00 02 	test   WORD PTR es:0x224,0x200
    1092:	74 05                	je     0x1099
    1094:	b8 01 00             	mov    ax,0x1
    1097:	eb 02                	jmp    0x109b
    1099:	33 c0                	xor    ax,ax
    109b:	50                   	push   ax
    109c:	33 c0                	xor    ax,ax
    109e:	33 d2                	xor    dx,dx
    10a0:	50                   	push   ax
    10a1:	52                   	push   dx
    10a2:	b8 55 07             	mov    ax,0x755
    10a5:	50                   	push   ax
    10a6:	b8 22 02             	mov    ax,0x222
    10a9:	50                   	push   ax
    10aa:	90                   	nop
    10ab:	0e                   	push   cs
    10ac:	e8 de 31             	call   0x428d
    10af:	83 c4 0c             	add    sp,0xc
    10b2:	b8 55 07             	mov    ax,0x755
    10b5:	8e c0                	mov    es,ax
    10b7:	26 a0 3a 02          	mov    al,es:0x23a
    10bb:	98                   	cbw
    10bc:	50                   	push   ax
    10bd:	90                   	nop
    10be:	0e                   	push   cs
    10bf:	e8 c1 f5             	call   0x683
    10c2:	59                   	pop    cx
    10c3:	0b c0                	or     ax,ax
    10c5:	75 0c                	jne    0x10d3
    10c7:	b8 55 07             	mov    ax,0x755
    10ca:	8e c0                	mov    es,ax
    10cc:	26 81 26 38 02 ff fd 	and    WORD PTR es:0x238,0xfdff
    10d3:	b8 00 02             	mov    ax,0x200
    10d6:	50                   	push   ax
    10d7:	b8 55 07             	mov    ax,0x755
    10da:	8e c0                	mov    es,ax
    10dc:	26 f7 06 38 02 00 02 	test   WORD PTR es:0x238,0x200
    10e3:	74 05                	je     0x10ea
    10e5:	b8 02 00             	mov    ax,0x2
    10e8:	eb 02                	jmp    0x10ec
    10ea:	33 c0                	xor    ax,ax
    10ec:	50                   	push   ax
    10ed:	33 c0                	xor    ax,ax
    10ef:	33 d2                	xor    dx,dx
    10f1:	50                   	push   ax
    10f2:	52                   	push   dx
    10f3:	b8 55 07             	mov    ax,0x755
    10f6:	50                   	push   ax
    10f7:	b8 36 02             	mov    ax,0x236
    10fa:	50                   	push   ax
    10fb:	90                   	nop
    10fc:	0e                   	push   cs
    10fd:	e8 8d 31             	call   0x428d
    1100:	83 c4 0c             	add    sp,0xc
    1103:	1f                   	pop    ds
    1104:	c3                   	ret
    1105:	55                   	push   bp
    1106:	8b ec                	mov    bp,sp
    1108:	1e                   	push   ds
    1109:	b8 55 07             	mov    ax,0x755
    110c:	8e d8                	mov    ds,ax
    110e:	8b 4e 06             	mov    cx,WORD PTR [bp+0x6]
    1111:	83 f9 ff             	cmp    cx,0xffff
    1114:	75 05                	jne    0x111b
    1116:	b8 ff ff             	mov    ax,0xffff
    1119:	eb 20                	jmp    0x113b
    111b:	8a c1                	mov    al,cl
    111d:	b4 00                	mov    ah,0x0
    111f:	ba 55 07             	mov    dx,0x755
    1122:	8b d8                	mov    bx,ax
    1124:	8e c2                	mov    es,dx
    1126:	26 f6 87 15 01 08    	test   BYTE PTR es:[bx+0x115],0x8
    112c:	74 09                	je     0x1137
    112e:	8a c1                	mov    al,cl
    1130:	b4 00                	mov    ah,0x0
    1132:	05 e0 ff             	add    ax,0xffe0
    1135:	eb 04                	jmp    0x113b
    1137:	8a c1                	mov    al,cl
    1139:	b4 00                	mov    ah,0x0
    113b:	1f                   	pop    ds
    113c:	5d                   	pop    bp
    113d:	cb                   	retf
    113e:	55                   	push   bp
    113f:	8b ec                	mov    bp,sp
    1141:	1e                   	push   ds
    1142:	b8 55 07             	mov    ax,0x755
    1145:	8e d8                	mov    ds,ax
    1147:	1e                   	push   ds
    1148:	b4 41                	mov    ah,0x41
    114a:	c5 56 06             	lds    dx,DWORD PTR [bp+0x6]
    114d:	cd 21                	int    0x21
    114f:	1f                   	pop    ds
    1150:	72 04                	jb     0x1156
    1152:	33 c0                	xor    ax,ax
    1154:	eb 04                	jmp    0x115a
    1156:	50                   	push   ax
    1157:	e8 ca f4             	call   0x624
    115a:	1f                   	pop    ds
    115b:	5d                   	pop    bp
    115c:	cb                   	retf
    115d:	8a c6                	mov    al,dh
    115f:	e8 02 00             	call   0x1164
    1162:	8a c2                	mov    al,dl
    1164:	d4 10                	aam    0x10
    1166:	86 e0                	xchg   al,ah
    1168:	e8 02 00             	call   0x116d
    116b:	86 e0                	xchg   al,ah
    116d:	04 90                	add    al,0x90
    116f:	27                   	daa
    1170:	14 40                	adc    al,0x40
    1172:	27                   	daa
    1173:	aa                   	stos   BYTE PTR es:[di],al
    1174:	c3                   	ret
    1175:	55                   	push   bp
    1176:	8b ec                	mov    bp,sp
    1178:	81 ec 96 00          	sub    sp,0x96
    117c:	56                   	push   si
    117d:	57                   	push   di
    117e:	1e                   	push   ds
    117f:	b8 55 07             	mov    ax,0x755
    1182:	8e d8                	mov    ds,ax
    1184:	c7 46 ee 00 00       	mov    WORD PTR [bp-0x12],0x0
    1189:	c7 46 ec 50 00       	mov    WORD PTR [bp-0x14],0x50
    118e:	c7 46 ea 00 00       	mov    WORD PTR [bp-0x16],0x0
    1193:	eb 4a                	jmp    0x11df
    1195:	57                   	push   di
    1196:	b9 ff ff             	mov    cx,0xffff
    1199:	32 c0                	xor    al,al
    119b:	f2 ae                	repnz scas al,BYTE PTR es:[di]
    119d:	f7 d1                	not    cx
    119f:	49                   	dec    cx
    11a0:	5f                   	pop    di
    11a1:	c3                   	ret
    11a2:	36 88 05             	mov    BYTE PTR ss:[di],al
    11a5:	47                   	inc    di
    11a6:	fe 4e ec             	dec    BYTE PTR [bp-0x14]
    11a9:	75 33                	jne    0x11de
    11ab:	53                   	push   bx
    11ac:	51                   	push   cx
    11ad:	52                   	push   dx
    11ae:	06                   	push   es
    11af:	8d 86 6a ff          	lea    ax,[bp-0x96]
    11b3:	2b f8                	sub    di,ax
    11b5:	16                   	push   ss
    11b6:	8d 86 6a ff          	lea    ax,[bp-0x96]
    11ba:	50                   	push   ax
    11bb:	57                   	push   di
    11bc:	ff 76 0c             	push   WORD PTR [bp+0xc]
    11bf:	ff 76 0a             	push   WORD PTR [bp+0xa]
    11c2:	ff 56 0e             	call   WORD PTR [bp+0xe]
    11c5:	0b c0                	or     ax,ax
    11c7:	75 05                	jne    0x11ce
    11c9:	c7 46 ea 01 00       	mov    WORD PTR [bp-0x16],0x1
    11ce:	c7 46 ec 50 00       	mov    WORD PTR [bp-0x14],0x50
    11d3:	01 7e ee             	add    WORD PTR [bp-0x12],di
    11d6:	8d be 6a ff          	lea    di,[bp-0x96]
    11da:	07                   	pop    es
    11db:	5a                   	pop    dx
    11dc:	59                   	pop    cx
    11dd:	5b                   	pop    bx
    11de:	c3                   	ret
    11df:	06                   	push   es
    11e0:	fc                   	cld
    11e1:	8d be 6a ff          	lea    di,[bp-0x96]
    11e5:	89 7e fc             	mov    WORD PTR [bp-0x4],di
    11e8:	8b 7e fc             	mov    di,WORD PTR [bp-0x4]
    11eb:	c4 76 06             	les    si,DWORD PTR [bp+0x6]
    11ee:	26 ac                	lods   al,BYTE PTR es:[si]
    11f0:	0a c0                	or     al,al
    11f2:	74 12                	je     0x1206
    11f4:	3c 25                	cmp    al,0x25
    11f6:	74 11                	je     0x1209
    11f8:	36 88 05             	mov    BYTE PTR ss:[di],al
    11fb:	47                   	inc    di
    11fc:	fe 4e ec             	dec    BYTE PTR [bp-0x14]
    11ff:	7f ed                	jg     0x11ee
    1201:	e8 a7 ff             	call   0x11ab
    1204:	eb e8                	jmp    0x11ee
    1206:	e9 d3 03             	jmp    0x15dc
    1209:	89 76 f0             	mov    WORD PTR [bp-0x10],si
    120c:	26 ac                	lods   al,BYTE PTR es:[si]
    120e:	3c 25                	cmp    al,0x25
    1210:	74 e6                	je     0x11f8
    1212:	89 7e fc             	mov    WORD PTR [bp-0x4],di
    1215:	33 c9                	xor    cx,cx
    1217:	89 4e f2             	mov    WORD PTR [bp-0xe],cx
    121a:	c7 46 fe 20 00       	mov    WORD PTR [bp-0x2],0x20
    121f:	88 4e f5             	mov    BYTE PTR [bp-0xb],cl
    1222:	c7 46 f8 ff ff       	mov    WORD PTR [bp-0x8],0xffff
    1227:	c7 46 f6 ff ff       	mov    WORD PTR [bp-0xa],0xffff
    122c:	eb 02                	jmp    0x1230
    122e:	26 ac                	lods   al,BYTE PTR es:[si]
    1230:	32 e4                	xor    ah,ah
    1232:	8b d0                	mov    dx,ax
    1234:	8b d8                	mov    bx,ax
    1236:	80 eb 20             	sub    bl,0x20
    1239:	80 fb 60             	cmp    bl,0x60
    123c:	73 13                	jae    0x1251
    123e:	8a 9f db 04          	mov    bl,BYTE PTR [bx+0x4db]
    1242:	83 fb 17             	cmp    bx,0x17
    1245:	76 03                	jbe    0x124a
    1247:	e9 7e 03             	jmp    0x15c8
    124a:	d1 e3                	shl    bx,1
    124c:	2e ff a7 fd 15       	jmp    WORD PTR cs:[bx+0x15fd]
    1251:	e9 74 03             	jmp    0x15c8
    1254:	80 fd 00             	cmp    ch,0x0
    1257:	77 f8                	ja     0x1251
    1259:	83 4e fe 01          	or     WORD PTR [bp-0x2],0x1
    125d:	eb cf                	jmp    0x122e
    125f:	80 fd 00             	cmp    ch,0x0
    1262:	77 ed                	ja     0x1251
    1264:	83 4e fe 02          	or     WORD PTR [bp-0x2],0x2
    1268:	eb c4                	jmp    0x122e
    126a:	80 fd 00             	cmp    ch,0x0
    126d:	77 e2                	ja     0x1251
    126f:	80 7e f5 2b          	cmp    BYTE PTR [bp-0xb],0x2b
    1273:	74 03                	je     0x1278
    1275:	88 56 f5             	mov    BYTE PTR [bp-0xb],dl
    1278:	eb b4                	jmp    0x122e
    127a:	83 66 fe df          	and    WORD PTR [bp-0x2],0xffdf
    127e:	eb 04                	jmp    0x1284
    1280:	83 4e fe 20          	or     WORD PTR [bp-0x2],0x20
    1284:	b5 05                	mov    ch,0x5
    1286:	eb a6                	jmp    0x122e
    1288:	80 fd 00             	cmp    ch,0x0
    128b:	77 4d                	ja     0x12da
    128d:	f7 46 fe 02 00       	test   WORD PTR [bp-0x2],0x2
    1292:	75 29                	jne    0x12bd
    1294:	83 4e fe 08          	or     WORD PTR [bp-0x2],0x8
    1298:	b5 01                	mov    ch,0x1
    129a:	eb 92                	jmp    0x122e
    129c:	e9 29 03             	jmp    0x15c8
    129f:	8b 7e 04             	mov    di,WORD PTR [bp+0x4]
    12a2:	36 8b 05             	mov    ax,WORD PTR ss:[di]
    12a5:	83 46 04 02          	add    WORD PTR [bp+0x4],0x2
    12a9:	80 fd 02             	cmp    ch,0x2
    12ac:	73 12                	jae    0x12c0
    12ae:	0b c0                	or     ax,ax
    12b0:	79 06                	jns    0x12b8
    12b2:	f7 d8                	neg    ax
    12b4:	83 4e fe 02          	or     WORD PTR [bp-0x2],0x2
    12b8:	89 46 f8             	mov    WORD PTR [bp-0x8],ax
    12bb:	b5 03                	mov    ch,0x3
    12bd:	e9 6e ff             	jmp    0x122e
    12c0:	80 fd 04             	cmp    ch,0x4
    12c3:	75 d7                	jne    0x129c
    12c5:	89 46 f6             	mov    WORD PTR [bp-0xa],ax
    12c8:	fe c5                	inc    ch
    12ca:	e9 61 ff             	jmp    0x122e
    12cd:	80 fd 04             	cmp    ch,0x4
    12d0:	73 ca                	jae    0x129c
    12d2:	b5 04                	mov    ch,0x4
    12d4:	ff 46 f6             	inc    WORD PTR [bp-0xa]
    12d7:	e9 54 ff             	jmp    0x122e
    12da:	92                   	xchg   dx,ax
    12db:	2c 30                	sub    al,0x30
    12dd:	98                   	cbw
    12de:	80 fd 02             	cmp    ch,0x2
    12e1:	77 19                	ja     0x12fc
    12e3:	b5 02                	mov    ch,0x2
    12e5:	87 46 f8             	xchg   WORD PTR [bp-0x8],ax
    12e8:	0b c0                	or     ax,ax
    12ea:	7c d1                	jl     0x12bd
    12ec:	d1 e0                	shl    ax,1
    12ee:	8b d0                	mov    dx,ax
    12f0:	d1 e0                	shl    ax,1
    12f2:	d1 e0                	shl    ax,1
    12f4:	03 c2                	add    ax,dx
    12f6:	01 46 f8             	add    WORD PTR [bp-0x8],ax
    12f9:	e9 32 ff             	jmp    0x122e
    12fc:	80 fd 04             	cmp    ch,0x4
    12ff:	75 9b                	jne    0x129c
    1301:	87 46 f6             	xchg   WORD PTR [bp-0xa],ax
    1304:	0b c0                	or     ax,ax
    1306:	74 b5                	je     0x12bd
    1308:	d1 e0                	shl    ax,1
    130a:	8b d0                	mov    dx,ax
    130c:	d1 e0                	shl    ax,1
    130e:	d1 e0                	shl    ax,1
    1310:	03 c2                	add    ax,dx
    1312:	01 46 f6             	add    WORD PTR [bp-0xa],ax
    1315:	e9 16 ff             	jmp    0x122e
    1318:	83 4e fe 10          	or     WORD PTR [bp-0x2],0x10
    131c:	e9 65 ff             	jmp    0x1284
    131f:	81 4e fe 00 01       	or     WORD PTR [bp-0x2],0x100
    1324:	83 66 fe ef          	and    WORD PTR [bp-0x2],0xffef
    1328:	e9 59 ff             	jmp    0x1284
    132b:	b7 08                	mov    bh,0x8
    132d:	eb 0a                	jmp    0x1339
    132f:	b7 0a                	mov    bh,0xa
    1331:	eb 0a                	jmp    0x133d
    1333:	b7 10                	mov    bh,0x10
    1335:	b3 e9                	mov    bl,0xe9
    1337:	02 da                	add    bl,dl
    1339:	c6 46 f5 00          	mov    BYTE PTR [bp-0xb],0x0
    133d:	88 56 fb             	mov    BYTE PTR [bp-0x5],dl
    1340:	33 d2                	xor    dx,dx
    1342:	88 56 fa             	mov    BYTE PTR [bp-0x6],dl
    1345:	8b 7e 04             	mov    di,WORD PTR [bp+0x4]
    1348:	36 8b 05             	mov    ax,WORD PTR ss:[di]
    134b:	eb 10                	jmp    0x135d
    134d:	b7 0a                	mov    bh,0xa
    134f:	c6 46 fa 01          	mov    BYTE PTR [bp-0x6],0x1
    1353:	88 56 fb             	mov    BYTE PTR [bp-0x5],dl
    1356:	8b 7e 04             	mov    di,WORD PTR [bp+0x4]
    1359:	36 8b 05             	mov    ax,WORD PTR ss:[di]
    135c:	99                   	cwd
    135d:	47                   	inc    di
    135e:	47                   	inc    di
    135f:	89 76 06             	mov    WORD PTR [bp+0x6],si
    1362:	f7 46 fe 10 00       	test   WORD PTR [bp-0x2],0x10
    1367:	74 05                	je     0x136e
    1369:	36 8b 15             	mov    dx,WORD PTR ss:[di]
    136c:	47                   	inc    di
    136d:	47                   	inc    di
    136e:	89 7e 04             	mov    WORD PTR [bp+0x4],di
    1371:	8d 7e bb             	lea    di,[bp-0x45]
    1374:	0b c0                	or     ax,ax
    1376:	75 12                	jne    0x138a
    1378:	0b d2                	or     dx,dx
    137a:	75 0e                	jne    0x138a
    137c:	83 7e f6 00          	cmp    WORD PTR [bp-0xa],0x0
    1380:	75 0c                	jne    0x138e
    1382:	36 c6 05 00          	mov    BYTE PTR ss:[di],0x0
    1386:	8b c7                	mov    ax,di
    1388:	eb 14                	jmp    0x139e
    138a:	83 4e fe 04          	or     WORD PTR [bp-0x2],0x4
    138e:	52                   	push   dx
    138f:	50                   	push   ax
    1390:	16                   	push   ss
    1391:	57                   	push   di
    1392:	8a c7                	mov    al,bh
    1394:	98                   	cbw
    1395:	50                   	push   ax
    1396:	8a 46 fa             	mov    al,BYTE PTR [bp-0x6]
    1399:	50                   	push   ax
    139a:	53                   	push   bx
    139b:	e8 fd f2             	call   0x69b
    139e:	16                   	push   ss
    139f:	07                   	pop    es
    13a0:	8b 56 f6             	mov    dx,WORD PTR [bp-0xa]
    13a3:	0b d2                	or     dx,dx
    13a5:	7d 03                	jge    0x13aa
    13a7:	e9 ea 00             	jmp    0x1494
    13aa:	e9 f5 00             	jmp    0x14a2
    13ad:	88 56 fb             	mov    BYTE PTR [bp-0x5],dl
    13b0:	89 76 06             	mov    WORD PTR [bp+0x6],si
    13b3:	8d 7e ba             	lea    di,[bp-0x46]
    13b6:	8b 5e 04             	mov    bx,WORD PTR [bp+0x4]
    13b9:	36 ff 37             	push   WORD PTR ss:[bx]
    13bc:	43                   	inc    bx
    13bd:	43                   	inc    bx
    13be:	89 5e 04             	mov    WORD PTR [bp+0x4],bx
    13c1:	f7 46 fe 20 00       	test   WORD PTR [bp-0x2],0x20
    13c6:	74 10                	je     0x13d8
    13c8:	36 8b 17             	mov    dx,WORD PTR ss:[bx]
    13cb:	43                   	inc    bx
    13cc:	43                   	inc    bx
    13cd:	89 5e 04             	mov    WORD PTR [bp+0x4],bx
    13d0:	16                   	push   ss
    13d1:	07                   	pop    es
    13d2:	e8 88 fd             	call   0x115d
    13d5:	b0 3a                	mov    al,0x3a
    13d7:	aa                   	stos   BYTE PTR es:[di],al
    13d8:	16                   	push   ss
    13d9:	07                   	pop    es
    13da:	5a                   	pop    dx
    13db:	e8 7f fd             	call   0x115d
    13de:	36 c6 05 00          	mov    BYTE PTR ss:[di],0x0
    13e2:	c6 46 fa 00          	mov    BYTE PTR [bp-0x6],0x0
    13e6:	83 66 fe fb          	and    WORD PTR [bp-0x2],0xfffb
    13ea:	8d 4e ba             	lea    cx,[bp-0x46]
    13ed:	2b f9                	sub    di,cx
    13ef:	87 cf                	xchg   di,cx
    13f1:	8b 56 f6             	mov    dx,WORD PTR [bp-0xa]
    13f4:	3b d1                	cmp    dx,cx
    13f6:	7f 02                	jg     0x13fa
    13f8:	8b d1                	mov    dx,cx
    13fa:	e9 97 00             	jmp    0x1494
    13fd:	89 76 06             	mov    WORD PTR [bp+0x6],si
    1400:	88 56 fb             	mov    BYTE PTR [bp-0x5],dl
    1403:	8b 7e 04             	mov    di,WORD PTR [bp+0x4]
    1406:	36 8b 05             	mov    ax,WORD PTR ss:[di]
    1409:	83 46 04 02          	add    WORD PTR [bp+0x4],0x2
    140d:	16                   	push   ss
    140e:	07                   	pop    es
    140f:	8d 7e bb             	lea    di,[bp-0x45]
    1412:	32 e4                	xor    ah,ah
    1414:	36 89 05             	mov    WORD PTR ss:[di],ax
    1417:	b9 01 00             	mov    cx,0x1
    141a:	e9 ba 00             	jmp    0x14d7
    141d:	89 76 06             	mov    WORD PTR [bp+0x6],si
    1420:	88 56 fb             	mov    BYTE PTR [bp-0x5],dl
    1423:	8b 7e 04             	mov    di,WORD PTR [bp+0x4]
    1426:	f7 46 fe 20 00       	test   WORD PTR [bp-0x2],0x20
    142b:	75 03                	jne    0x1430
    142d:	e9 6c fe             	jmp    0x129c
    1430:	36 c4 3d             	les    di,DWORD PTR ss:[di]
    1433:	83 46 04 04          	add    WORD PTR [bp+0x4],0x4
    1437:	8c c0                	mov    ax,es
    1439:	0b c7                	or     ax,di
    143b:	75 05                	jne    0x1442
    143d:	1e                   	push   ds
    143e:	07                   	pop    es
    143f:	bf d4 04             	mov    di,0x4d4
    1442:	e8 50 fd             	call   0x1195
    1445:	3b 4e f6             	cmp    cx,WORD PTR [bp-0xa]
    1448:	76 03                	jbe    0x144d
    144a:	8b 4e f6             	mov    cx,WORD PTR [bp-0xa]
    144d:	e9 87 00             	jmp    0x14d7
    1450:	89 76 06             	mov    WORD PTR [bp+0x6],si
    1453:	88 56 fb             	mov    BYTE PTR [bp-0x5],dl
    1456:	8b 7e 04             	mov    di,WORD PTR [bp+0x4]
    1459:	8b 4e f6             	mov    cx,WORD PTR [bp-0xa]
    145c:	0b c9                	or     cx,cx
    145e:	7d 03                	jge    0x1463
    1460:	b9 06 00             	mov    cx,0x6
    1463:	16                   	push   ss
    1464:	57                   	push   di
    1465:	51                   	push   cx
    1466:	16                   	push   ss
    1467:	8d 5e bb             	lea    bx,[bp-0x45]
    146a:	53                   	push   bx
    146b:	52                   	push   dx
    146c:	b8 01 00             	mov    ax,0x1
    146f:	23 46 fe             	and    ax,WORD PTR [bp-0x2]
    1472:	50                   	push   ax
    1473:	8b 46 fe             	mov    ax,WORD PTR [bp-0x2]
    1476:	a9 00 01             	test   ax,0x100
    1479:	74 09                	je     0x1484
    147b:	b8 08 00             	mov    ax,0x8
    147e:	83 46 04 0a          	add    WORD PTR [bp+0x4],0xa
    1482:	eb 07                	jmp    0x148b
    1484:	83 46 04 08          	add    WORD PTR [bp+0x4],0x8
    1488:	b8 06 00             	mov    ax,0x6
    148b:	50                   	push   ax
    148c:	e8 eb 11             	call   0x267a
    148f:	16                   	push   ss
    1490:	07                   	pop    es
    1491:	8d 7e bb             	lea    di,[bp-0x45]
    1494:	f7 46 fe 08 00       	test   WORD PTR [bp-0x2],0x8
    1499:	74 18                	je     0x14b3
    149b:	8b 56 f8             	mov    dx,WORD PTR [bp-0x8]
    149e:	0b d2                	or     dx,dx
    14a0:	7e 11                	jle    0x14b3
    14a2:	e8 f0 fc             	call   0x1195
    14a5:	26 80 3d 2d          	cmp    BYTE PTR es:[di],0x2d
    14a9:	75 01                	jne    0x14ac
    14ab:	49                   	dec    cx
    14ac:	2b d1                	sub    dx,cx
    14ae:	7e 03                	jle    0x14b3
    14b0:	89 56 f2             	mov    WORD PTR [bp-0xe],dx
    14b3:	26 80 3d 2d          	cmp    BYTE PTR es:[di],0x2d
    14b7:	74 0b                	je     0x14c4
    14b9:	8a 46 f5             	mov    al,BYTE PTR [bp-0xb]
    14bc:	0a c0                	or     al,al
    14be:	74 14                	je     0x14d4
    14c0:	4f                   	dec    di
    14c1:	26 88 05             	mov    BYTE PTR es:[di],al
    14c4:	83 7e f2 00          	cmp    WORD PTR [bp-0xe],0x0
    14c8:	7e 0a                	jle    0x14d4
    14ca:	8b 4e f6             	mov    cx,WORD PTR [bp-0xa]
    14cd:	0b c9                	or     cx,cx
    14cf:	7d 03                	jge    0x14d4
    14d1:	ff 4e f2             	dec    WORD PTR [bp-0xe]
    14d4:	e8 be fc             	call   0x1195
    14d7:	8b f7                	mov    si,di
    14d9:	8b 7e fc             	mov    di,WORD PTR [bp-0x4]
    14dc:	8b 5e f8             	mov    bx,WORD PTR [bp-0x8]
    14df:	b8 05 00             	mov    ax,0x5
    14e2:	23 46 fe             	and    ax,WORD PTR [bp-0x2]
    14e5:	3d 05 00             	cmp    ax,0x5
    14e8:	75 13                	jne    0x14fd
    14ea:	8a 66 fb             	mov    ah,BYTE PTR [bp-0x5]
    14ed:	80 fc 6f             	cmp    ah,0x6f
    14f0:	75 0d                	jne    0x14ff
    14f2:	83 7e f2 00          	cmp    WORD PTR [bp-0xe],0x0
    14f6:	7f 05                	jg     0x14fd
    14f8:	c7 46 f2 01 00       	mov    WORD PTR [bp-0xe],0x1
    14fd:	eb 1b                	jmp    0x151a
    14ff:	80 fc 78             	cmp    ah,0x78
    1502:	74 05                	je     0x1509
    1504:	80 fc 58             	cmp    ah,0x58
    1507:	75 11                	jne    0x151a
    1509:	83 4e fe 40          	or     WORD PTR [bp-0x2],0x40
    150d:	4b                   	dec    bx
    150e:	4b                   	dec    bx
    150f:	83 6e f2 02          	sub    WORD PTR [bp-0xe],0x2
    1513:	7d 05                	jge    0x151a
    1515:	c7 46 f2 00 00       	mov    WORD PTR [bp-0xe],0x0
    151a:	03 4e f2             	add    cx,WORD PTR [bp-0xe]
    151d:	f7 46 fe 02 00       	test   WORD PTR [bp-0x2],0x2
    1522:	75 0c                	jne    0x1530
    1524:	eb 06                	jmp    0x152c
    1526:	b0 20                	mov    al,0x20
    1528:	e8 77 fc             	call   0x11a2
    152b:	4b                   	dec    bx
    152c:	3b d9                	cmp    bx,cx
    152e:	7f f6                	jg     0x1526
    1530:	f7 46 fe 40 00       	test   WORD PTR [bp-0x2],0x40
    1535:	74 0b                	je     0x1542
    1537:	b0 30                	mov    al,0x30
    1539:	e8 66 fc             	call   0x11a2
    153c:	8a 46 fb             	mov    al,BYTE PTR [bp-0x5]
    153f:	e8 60 fc             	call   0x11a2
    1542:	8b 56 f2             	mov    dx,WORD PTR [bp-0xe]
    1545:	0b d2                	or     dx,dx
    1547:	7e 27                	jle    0x1570
    1549:	2b ca                	sub    cx,dx
    154b:	2b da                	sub    bx,dx
    154d:	26 8a 04             	mov    al,BYTE PTR es:[si]
    1550:	3c 2d                	cmp    al,0x2d
    1552:	74 08                	je     0x155c
    1554:	3c 20                	cmp    al,0x20
    1556:	74 04                	je     0x155c
    1558:	3c 2b                	cmp    al,0x2b
    155a:	75 07                	jne    0x1563
    155c:	26 ac                	lods   al,BYTE PTR es:[si]
    155e:	e8 41 fc             	call   0x11a2
    1561:	49                   	dec    cx
    1562:	4b                   	dec    bx
    1563:	87 ca                	xchg   dx,cx
    1565:	e3 07                	jcxz   0x156e
    1567:	b0 30                	mov    al,0x30
    1569:	e8 36 fc             	call   0x11a2
    156c:	e2 f9                	loop   0x1567
    156e:	87 ca                	xchg   dx,cx
    1570:	e3 12                	jcxz   0x1584
    1572:	2b d9                	sub    bx,cx
    1574:	26 ac                	lods   al,BYTE PTR es:[si]
    1576:	36 88 05             	mov    BYTE PTR ss:[di],al
    1579:	47                   	inc    di
    157a:	fe 4e ec             	dec    BYTE PTR [bp-0x14]
    157d:	7f 03                	jg     0x1582
    157f:	e8 29 fc             	call   0x11ab
    1582:	e2 f0                	loop   0x1574
    1584:	0b db                	or     bx,bx
    1586:	7e 09                	jle    0x1591
    1588:	8b cb                	mov    cx,bx
    158a:	b0 20                	mov    al,0x20
    158c:	e8 13 fc             	call   0x11a2
    158f:	e2 f9                	loop   0x158a
    1591:	e9 57 fc             	jmp    0x11eb
    1594:	89 76 06             	mov    WORD PTR [bp+0x6],si
    1597:	8b 7e 04             	mov    di,WORD PTR [bp+0x4]
    159a:	f7 46 fe 20 00       	test   WORD PTR [bp-0x2],0x20
    159f:	75 03                	jne    0x15a4
    15a1:	e9 f8 fc             	jmp    0x129c
    15a4:	36 c4 3d             	les    di,DWORD PTR ss:[di]
    15a7:	83 46 04 04          	add    WORD PTR [bp+0x4],0x4
    15ab:	b8 50 00             	mov    ax,0x50
    15ae:	2a 46 ec             	sub    al,BYTE PTR [bp-0x14]
    15b1:	03 46 ee             	add    ax,WORD PTR [bp-0x12]
    15b4:	26 89 05             	mov    WORD PTR es:[di],ax
    15b7:	f7 46 fe 10 00       	test   WORD PTR [bp-0x2],0x10
    15bc:	74 07                	je     0x15c5
    15be:	47                   	inc    di
    15bf:	47                   	inc    di
    15c0:	26 c7 05 00 00       	mov    WORD PTR es:[di],0x0
    15c5:	e9 20 fc             	jmp    0x11e8
    15c8:	8b 76 f0             	mov    si,WORD PTR [bp-0x10]
    15cb:	8e 46 08             	mov    es,WORD PTR [bp+0x8]
    15ce:	8b 7e fc             	mov    di,WORD PTR [bp-0x4]
    15d1:	b0 25                	mov    al,0x25
    15d3:	e8 cc fb             	call   0x11a2
    15d6:	26 ac                	lods   al,BYTE PTR es:[si]
    15d8:	0a c0                	or     al,al
    15da:	75 f7                	jne    0x15d3
    15dc:	80 7e ec 50          	cmp    BYTE PTR [bp-0x14],0x50
    15e0:	7d 03                	jge    0x15e5
    15e2:	e8 c6 fb             	call   0x11ab
    15e5:	07                   	pop    es
    15e6:	83 7e ea 00          	cmp    WORD PTR [bp-0x16],0x0
    15ea:	74 05                	je     0x15f1
    15ec:	b8 ff ff             	mov    ax,0xffff
    15ef:	eb 03                	jmp    0x15f4
    15f1:	8b 46 ee             	mov    ax,WORD PTR [bp-0x12]
    15f4:	1f                   	pop    ds
    15f5:	5f                   	pop    di
    15f6:	5e                   	pop    si
    15f7:	8b e5                	mov    sp,bp
    15f9:	5d                   	pop    bp
    15fa:	c2 0c 00             	ret    0xc
    15fd:	6a 12                	push   0x12
    15ff:	54                   	push   sp
    1600:	12 9f 12 5f          	adc    bl,BYTE PTR [bx+0x5f12]
    1604:	12 cd                	adc    cl,ch
    1606:	12 da                	adc    bl,dl
    1608:	12 18                	adc    bl,BYTE PTR [bx+si]
    160a:	13 1f                	adc    bx,WORD PTR [bx]
    160c:	13 24                	adc    sp,WORD PTR [si]
    160e:	13 88 12 4d          	adc    cx,WORD PTR [bx+si+0x4d12]
    1612:	13 2b                	adc    bp,WORD PTR [bp+di]
    1614:	13 2f                	adc    bp,WORD PTR [bx]
    1616:	13 33                	adc    si,WORD PTR [bp+di]
    1618:	13 ad 13 50          	adc    bp,WORD PTR [di+0x5013]
    161c:	14 fd                	adc    al,0xfd
    161e:	13 1d                	adc    bx,WORD PTR [di]
    1620:	14 94                	adc    al,0x94
    1622:	15 c8 15             	adc    ax,0x15c8
    1625:	c8 15 c8 15          	enter  0xc815,0x15
    1629:	7a 12                	jp     0x163d
    162b:	80 12 55             	adc    BYTE PTR [bp+si],0x55
    162e:	8b ec                	mov    bp,sp
    1630:	1e                   	push   ds
    1631:	b8 55 07             	mov    ax,0x755
    1634:	8e d8                	mov    ds,ax
    1636:	b8 55 07             	mov    ax,0x755
    1639:	8e c0                	mov    es,ax
    163b:	26 a0 46 05          	mov    al,es:0x546
    163f:	b4 00                	mov    ah,0x0
    1641:	8b 56 04             	mov    dx,WORD PTR [bp+0x4]
    1644:	4a                   	dec    dx
    1645:	f7 ea                	imul   dx
    1647:	ba 55 07             	mov    dx,0x755
    164a:	8e c2                	mov    es,dx
    164c:	50                   	push   ax
    164d:	26 a1 49 05          	mov    ax,es:0x549
    1651:	5a                   	pop    dx
    1652:	03 c2                	add    ax,dx
    1654:	8b 56 06             	mov    dx,WORD PTR [bp+0x6]
    1657:	4a                   	dec    dx
    1658:	03 c2                	add    ax,dx
    165a:	d1 e0                	shl    ax,1
    165c:	ba 55 07             	mov    dx,0x755
    165f:	8e c2                	mov    es,dx
    1661:	26 8b 16 4b 05       	mov    dx,WORD PTR es:0x54b
    1666:	1f                   	pop    ds
    1667:	5d                   	pop    bp
    1668:	c2 04 00             	ret    0x4
    166b:	55                   	push   bp
    166c:	8b ec                	mov    bp,sp
    166e:	83 ec 02             	sub    sp,0x2
    1671:	56                   	push   si
    1672:	57                   	push   di
    1673:	1e                   	push   ds
    1674:	b8 55 07             	mov    ax,0x755
    1677:	8e d8                	mov    ds,ax
    1679:	b8 55 07             	mov    ax,0x755
    167c:	8e c0                	mov    es,ax
    167e:	26 a0 48 05          	mov    al,es:0x548
    1682:	b4 00                	mov    ah,0x0
    1684:	89 46 fe             	mov    WORD PTR [bp-0x2],ax
    1687:	1e                   	push   ds
    1688:	8b 4e 04             	mov    cx,WORD PTR [bp+0x4]
    168b:	e3 5a                	jcxz   0x16e7
    168d:	c4 7e 0a             	les    di,DWORD PTR [bp+0xa]
    1690:	c5 76 06             	lds    si,DWORD PTR [bp+0x6]
    1693:	fc                   	cld
    1694:	3b f7                	cmp    si,di
    1696:	73 0a                	jae    0x16a2
    1698:	8b c1                	mov    ax,cx
    169a:	48                   	dec    ax
    169b:	d1 e0                	shl    ax,1
    169d:	03 f0                	add    si,ax
    169f:	03 f8                	add    di,ax
    16a1:	fd                   	std
    16a2:	83 7e fe 00          	cmp    WORD PTR [bp-0x2],0x0
    16a6:	75 04                	jne    0x16ac
    16a8:	f3 a5                	rep movs WORD PTR es:[di],WORD PTR ds:[si]
    16aa:	eb 3b                	jmp    0x16e7
    16ac:	ba da 03             	mov    dx,0x3da
    16af:	8c c0                	mov    ax,es
    16b1:	8c db                	mov    bx,ds
    16b3:	3b c3                	cmp    ax,bx
    16b5:	74 11                	je     0x16c8
    16b7:	fa                   	cli
    16b8:	ec                   	in     al,dx
    16b9:	d0 c8                	ror    al,1
    16bb:	72 fb                	jb     0x16b8
    16bd:	ec                   	in     al,dx
    16be:	d0 c8                	ror    al,1
    16c0:	73 fb                	jae    0x16bd
    16c2:	a5                   	movs   WORD PTR es:[di],WORD PTR ds:[si]
    16c3:	fb                   	sti
    16c4:	e2 f1                	loop   0x16b7
    16c6:	eb 1f                	jmp    0x16e7
    16c8:	fa                   	cli
    16c9:	ec                   	in     al,dx
    16ca:	d0 c8                	ror    al,1
    16cc:	72 fb                	jb     0x16c9
    16ce:	ec                   	in     al,dx
    16cf:	d0 c8                	ror    al,1
    16d1:	73 fb                	jae    0x16ce
    16d3:	ad                   	lods   ax,WORD PTR ds:[si]
    16d4:	fb                   	sti
    16d5:	8b d8                	mov    bx,ax
    16d7:	ec                   	in     al,dx
    16d8:	d0 c8                	ror    al,1
    16da:	72 fb                	jb     0x16d7
    16dc:	ec                   	in     al,dx
    16dd:	d0 c8                	ror    al,1
    16df:	73 fb                	jae    0x16dc
    16e1:	8b c3                	mov    ax,bx
    16e3:	ab                   	stos   WORD PTR es:[di],ax
    16e4:	fb                   	sti
    16e5:	e2 e1                	loop   0x16c8
    16e7:	fc                   	cld
    16e8:	1f                   	pop    ds
    16e9:	1f                   	pop    ds
    16ea:	5f                   	pop    di
    16eb:	5e                   	pop    si
    16ec:	8b e5                	mov    sp,bp
    16ee:	5d                   	pop    bp
    16ef:	c2 0a 00             	ret    0xa
    16f2:	55                   	push   bp
    16f3:	8b ec                	mov    bp,sp
    16f5:	56                   	push   si
    16f6:	1e                   	push   ds
    16f7:	b8 55 07             	mov    ax,0x755
    16fa:	8e d8                	mov    ds,ax
    16fc:	ff 76 0c             	push   WORD PTR [bp+0xc]
    16ff:	ff 76 0a             	push   WORD PTR [bp+0xa]
    1702:	90                   	nop
    1703:	0e                   	push   cs
    1704:	e8 92 2e             	call   0x4599
    1707:	59                   	pop    cx
    1708:	59                   	pop    cx
    1709:	8b f0                	mov    si,ax
    170b:	40                   	inc    ax
    170c:	50                   	push   ax
    170d:	ff 76 0c             	push   WORD PTR [bp+0xc]
    1710:	ff 76 0a             	push   WORD PTR [bp+0xa]
    1713:	ff 76 08             	push   WORD PTR [bp+0x8]
    1716:	ff 76 06             	push   WORD PTR [bp+0x6]
    1719:	90                   	nop
    171a:	0e                   	push   cs
    171b:	e8 c2 23             	call   0x3ae0
    171e:	83 c4 0a             	add    sp,0xa
    1721:	8b 56 08             	mov    dx,WORD PTR [bp+0x8]
    1724:	8b 46 06             	mov    ax,WORD PTR [bp+0x6]
    1727:	03 c6                	add    ax,si
    1729:	1f                   	pop    ds
    172a:	5e                   	pop    si
    172b:	5d                   	pop    bp
    172c:	cb                   	retf
    172d:	1e                   	push   ds
    172e:	b8 55 07             	mov    ax,0x755
    1731:	8e d8                	mov    ds,ax
    1733:	b0 06                	mov    al,0x6
    1735:	50                   	push   ax
    1736:	b8 55 07             	mov    ax,0x755
    1739:	8e c0                	mov    es,ax
    173b:	26 a0 3e 05          	mov    al,es:0x53e
    173f:	50                   	push   ax
    1740:	b8 55 07             	mov    ax,0x755
    1743:	8e c0                	mov    es,ax
    1745:	26 a0 3f 05          	mov    al,es:0x53f
    1749:	50                   	push   ax
    174a:	b8 55 07             	mov    ax,0x755
    174d:	8e c0                	mov    es,ax
    174f:	26 a0 40 05          	mov    al,es:0x540
    1753:	50                   	push   ax
    1754:	b8 55 07             	mov    ax,0x755
    1757:	8e c0                	mov    es,ax
    1759:	26 a0 41 05          	mov    al,es:0x541
    175d:	50                   	push   ax
    175e:	b0 00                	mov    al,0x0
    1760:	50                   	push   ax
    1761:	e8 8b 11             	call   0x28ef
    1764:	b8 55 07             	mov    ax,0x755
    1767:	8e c0                	mov    es,ax
    1769:	26 8a 16 3e 05       	mov    dl,BYTE PTR es:0x53e
    176e:	8e c0                	mov    es,ax
    1770:	26 8a 36 3f 05       	mov    dh,BYTE PTR es:0x53f
    1775:	b4 02                	mov    ah,0x2
    1777:	b7 00                	mov    bh,0x0
    1779:	e8 e3 02             	call   0x1a5f
    177c:	1f                   	pop    ds
    177d:	cb                   	retf
    177e:	55                   	push   bp
    177f:	8b ec                	mov    bp,sp
    1781:	1e                   	push   ds
    1782:	b8 55 07             	mov    ax,0x755
    1785:	8e d8                	mov    ds,ax
    1787:	b8 55 07             	mov    ax,0x755
    178a:	8e c0                	mov    es,ax
    178c:	26 a0 42 05          	mov    al,es:0x542
    1790:	24 70                	and    al,0x70
    1792:	8a 56 06             	mov    dl,BYTE PTR [bp+0x6]
    1795:	80 e2 8f             	and    dl,0x8f
    1798:	0a c2                	or     al,dl
    179a:	ba 55 07             	mov    dx,0x755
    179d:	8e c2                	mov    es,dx
    179f:	26 a2 42 05          	mov    es:0x542,al
    17a3:	1f                   	pop    ds
    17a4:	5d                   	pop    bp
    17a5:	cb                   	retf
    17a6:	55                   	push   bp
    17a7:	8b ec                	mov    bp,sp
    17a9:	1e                   	push   ds
    17aa:	b8 55 07             	mov    ax,0x755
    17ad:	8e d8                	mov    ds,ax
    17af:	b8 55 07             	mov    ax,0x755
    17b2:	8e c0                	mov    es,ax
    17b4:	26 a0 42 05          	mov    al,es:0x542
    17b8:	24 8f                	and    al,0x8f
    17ba:	8a 56 06             	mov    dl,BYTE PTR [bp+0x6]
    17bd:	b1 04                	mov    cl,0x4
    17bf:	d2 e2                	shl    dl,cl
    17c1:	80 e2 7f             	and    dl,0x7f
    17c4:	0a c2                	or     al,dl
    17c6:	ba 55 07             	mov    dx,0x755
    17c9:	8e c2                	mov    es,dx
    17cb:	26 a2 42 05          	mov    es:0x542,al
    17cf:	1f                   	pop    ds
    17d0:	5d                   	pop    bp
    17d1:	cb                   	retf
    17d2:	55                   	push   bp
    17d3:	8b ec                	mov    bp,sp
    17d5:	1e                   	push   ds
    17d6:	b8 55 07             	mov    ax,0x755
    17d9:	8e d8                	mov    ds,ax
    17db:	b8 55 07             	mov    ax,0x755
    17de:	8a 56 06             	mov    dl,BYTE PTR [bp+0x6]
    17e1:	8e c0                	mov    es,ax
    17e3:	26 88 16 42 05       	mov    BYTE PTR es:0x542,dl
    17e8:	1f                   	pop    ds
    17e9:	5d                   	pop    bp
    17ea:	cb                   	retf
    17eb:	1e                   	push   ds
    17ec:	b8 55 07             	mov    ax,0x755
    17ef:	8e d8                	mov    ds,ax
    17f1:	b8 55 07             	mov    ax,0x755
    17f4:	8e c0                	mov    es,ax
    17f6:	26 80 0e 42 05 08    	or     BYTE PTR es:0x542,0x8
    17fc:	1f                   	pop    ds
    17fd:	cb                   	retf
    17fe:	1e                   	push   ds
    17ff:	b8 55 07             	mov    ax,0x755
    1802:	8e d8                	mov    ds,ax
    1804:	b8 55 07             	mov    ax,0x755
    1807:	8e c0                	mov    es,ax
    1809:	26 80 26 42 05 f7    	and    BYTE PTR es:0x542,0xf7
    180f:	1f                   	pop    ds
    1810:	cb                   	retf
    1811:	1e                   	push   ds
    1812:	b8 55 07             	mov    ax,0x755
    1815:	8e d8                	mov    ds,ax
    1817:	b8 55 07             	mov    ax,0x755
    181a:	8e c0                	mov    es,ax
    181c:	26 a0 43 05          	mov    al,es:0x543
    1820:	ba 55 07             	mov    dx,0x755
    1823:	8e c2                	mov    es,dx
    1825:	26 a2 42 05          	mov    es:0x542,al
    1829:	1f                   	pop    ds
    182a:	cb                   	retf
    182b:	1e                   	push   ds
    182c:	b8 55 07             	mov    ax,0x755
    182f:	8e d8                	mov    ds,ax
    1831:	90                   	nop
    1832:	0e                   	push   cs
    1833:	e8 0a 0b             	call   0x2340
    1836:	1f                   	pop    ds
    1837:	cb                   	retf
    1838:	55                   	push   bp
    1839:	8b ec                	mov    bp,sp
    183b:	83 ec 08             	sub    sp,0x8
    183e:	56                   	push   si
    183f:	1e                   	push   ds
    1840:	b8 55 07             	mov    ax,0x755
    1843:	8e d8                	mov    ds,ax
    1845:	8b 76 08             	mov    si,WORD PTR [bp+0x8]
    1848:	c6 46 fb 00          	mov    BYTE PTR [bp-0x5],0x0
    184c:	e8 0c 14             	call   0x2c5b
    184f:	b4 00                	mov    ah,0x0
    1851:	89 46 fe             	mov    WORD PTR [bp-0x2],ax
    1854:	e8 04 14             	call   0x2c5b
    1857:	b1 08                	mov    cl,0x8
    1859:	d3 e8                	shr    ax,cl
    185b:	b4 00                	mov    ah,0x0
    185d:	89 46 fc             	mov    WORD PTR [bp-0x4],ax
    1860:	e9 35 01             	jmp    0x1998
    1863:	c4 5e 0a             	les    bx,DWORD PTR [bp+0xa]
    1866:	ff 46 0a             	inc    WORD PTR [bp+0xa]
    1869:	26 8a 07             	mov    al,BYTE PTR es:[bx]
    186c:	88 46 fb             	mov    BYTE PTR [bp-0x5],al
    186f:	b4 00                	mov    ah,0x0
    1871:	2d 07 00             	sub    ax,0x7
    1874:	8b d8                	mov    bx,ax
    1876:	83 fb 06             	cmp    bx,0x6
    1879:	77 3f                	ja     0x18ba
    187b:	d1 e3                	shl    bx,1
    187d:	2e ff a7 bc 19       	jmp    WORD PTR cs:[bx+0x19bc]
    1882:	b4 0e                	mov    ah,0xe
    1884:	b0 07                	mov    al,0x7
    1886:	e8 d6 01             	call   0x1a5f
    1889:	e9 9e 00             	jmp    0x192a
    188c:	b8 55 07             	mov    ax,0x755
    188f:	8e c0                	mov    es,ax
    1891:	26 a0 3e 05          	mov    al,es:0x53e
    1895:	b4 00                	mov    ah,0x0
    1897:	3b 46 fe             	cmp    ax,WORD PTR [bp-0x2]
    189a:	7c 03                	jl     0x189f
    189c:	e9 8b 00             	jmp    0x192a
    189f:	ff 4e fe             	dec    WORD PTR [bp-0x2]
    18a2:	e9 85 00             	jmp    0x192a
    18a5:	b8 55 07             	mov    ax,0x755
    18a8:	8e c0                	mov    es,ax
    18aa:	26 a0 3e 05          	mov    al,es:0x53e
    18ae:	b4 00                	mov    ah,0x0
    18b0:	89 46 fe             	mov    WORD PTR [bp-0x2],ax
    18b3:	eb 75                	jmp    0x192a
    18b5:	ff 46 fc             	inc    WORD PTR [bp-0x4]
    18b8:	eb 70                	jmp    0x192a
    18ba:	b8 55 07             	mov    ax,0x755
    18bd:	8e c0                	mov    es,ax
    18bf:	26 a0 47 05          	mov    al,es:0x547
    18c3:	b4 00                	mov    ah,0x0
    18c5:	0b c0                	or     ax,ax
    18c7:	75 3a                	jne    0x1903
    18c9:	b8 55 07             	mov    ax,0x755
    18cc:	8e c0                	mov    es,ax
    18ce:	26 83 3e 4d 05 00    	cmp    WORD PTR es:0x54d,0x0
    18d4:	74 2d                	je     0x1903
    18d6:	b8 55 07             	mov    ax,0x755
    18d9:	8e c0                	mov    es,ax
    18db:	26 8a 26 42 05       	mov    ah,BYTE PTR es:0x542
    18e0:	8a 46 fb             	mov    al,BYTE PTR [bp-0x5]
    18e3:	89 46 f8             	mov    WORD PTR [bp-0x8],ax
    18e6:	8b 46 fe             	mov    ax,WORD PTR [bp-0x2]
    18e9:	40                   	inc    ax
    18ea:	50                   	push   ax
    18eb:	8b 46 fc             	mov    ax,WORD PTR [bp-0x4]
    18ee:	40                   	inc    ax
    18ef:	50                   	push   ax
    18f0:	e8 3a fd             	call   0x162d
    18f3:	52                   	push   dx
    18f4:	50                   	push   ax
    18f5:	16                   	push   ss
    18f6:	8d 46 f8             	lea    ax,[bp-0x8]
    18f9:	50                   	push   ax
    18fa:	b8 01 00             	mov    ax,0x1
    18fd:	50                   	push   ax
    18fe:	e8 6a fd             	call   0x166b
    1901:	eb 24                	jmp    0x1927
    1903:	8a 56 fe             	mov    dl,BYTE PTR [bp-0x2]
    1906:	8a 76 fc             	mov    dh,BYTE PTR [bp-0x4]
    1909:	b4 02                	mov    ah,0x2
    190b:	b7 00                	mov    bh,0x0
    190d:	e8 4f 01             	call   0x1a5f
    1910:	b8 55 07             	mov    ax,0x755
    1913:	8e c0                	mov    es,ax
    1915:	26 8a 1e 42 05       	mov    bl,BYTE PTR es:0x542
    191a:	8a 46 fb             	mov    al,BYTE PTR [bp-0x5]
    191d:	b4 09                	mov    ah,0x9
    191f:	b7 00                	mov    bh,0x0
    1921:	b9 01 00             	mov    cx,0x1
    1924:	e8 38 01             	call   0x1a5f
    1927:	ff 46 fe             	inc    WORD PTR [bp-0x2]
    192a:	b8 55 07             	mov    ax,0x755
    192d:	8e c0                	mov    es,ax
    192f:	26 a0 40 05          	mov    al,es:0x540
    1933:	b4 00                	mov    ah,0x0
    1935:	3b 46 fe             	cmp    ax,WORD PTR [bp-0x2]
    1938:	7d 1a                	jge    0x1954
    193a:	b8 55 07             	mov    ax,0x755
    193d:	8e c0                	mov    es,ax
    193f:	26 a0 3e 05          	mov    al,es:0x53e
    1943:	b4 00                	mov    ah,0x0
    1945:	89 46 fe             	mov    WORD PTR [bp-0x2],ax
    1948:	b8 55 07             	mov    ax,0x755
    194b:	8e c0                	mov    es,ax
    194d:	26 a1 3c 05          	mov    ax,es:0x53c
    1951:	01 46 fc             	add    WORD PTR [bp-0x4],ax
    1954:	b8 55 07             	mov    ax,0x755
    1957:	8e c0                	mov    es,ax
    1959:	26 a0 41 05          	mov    al,es:0x541
    195d:	b4 00                	mov    ah,0x0
    195f:	3b 46 fc             	cmp    ax,WORD PTR [bp-0x4]
    1962:	7d 34                	jge    0x1998
    1964:	b0 06                	mov    al,0x6
    1966:	50                   	push   ax
    1967:	b8 55 07             	mov    ax,0x755
    196a:	8e c0                	mov    es,ax
    196c:	26 a0 3e 05          	mov    al,es:0x53e
    1970:	50                   	push   ax
    1971:	b8 55 07             	mov    ax,0x755
    1974:	8e c0                	mov    es,ax
    1976:	26 a0 3f 05          	mov    al,es:0x53f
    197a:	50                   	push   ax
    197b:	b8 55 07             	mov    ax,0x755
    197e:	8e c0                	mov    es,ax
    1980:	26 a0 40 05          	mov    al,es:0x540
    1984:	50                   	push   ax
    1985:	b8 55 07             	mov    ax,0x755
    1988:	8e c0                	mov    es,ax
    198a:	26 a0 41 05          	mov    al,es:0x541
    198e:	50                   	push   ax
    198f:	b0 01                	mov    al,0x1
    1991:	50                   	push   ax
    1992:	e8 5a 0f             	call   0x28ef
    1995:	ff 4e fc             	dec    WORD PTR [bp-0x4]
    1998:	8b c6                	mov    ax,si
    199a:	4e                   	dec    si
    199b:	0b c0                	or     ax,ax
    199d:	74 03                	je     0x19a2
    199f:	e9 c1 fe             	jmp    0x1863
    19a2:	8a 56 fe             	mov    dl,BYTE PTR [bp-0x2]
    19a5:	8a 76 fc             	mov    dh,BYTE PTR [bp-0x4]
    19a8:	b4 02                	mov    ah,0x2
    19aa:	b7 00                	mov    bh,0x0
    19ac:	e8 b0 00             	call   0x1a5f
    19af:	8a 46 fb             	mov    al,BYTE PTR [bp-0x5]
    19b2:	b4 00                	mov    ah,0x0
    19b4:	1f                   	pop    ds
    19b5:	5e                   	pop    si
    19b6:	8b e5                	mov    sp,bp
    19b8:	5d                   	pop    bp
    19b9:	c2 0a 00             	ret    0xa
    19bc:	82 18 8c             	sbb    BYTE PTR [bx+si],0x8c
    19bf:	18 ba 18 b5          	sbb    BYTE PTR [bp+si-0x4ae8],bh
    19c3:	18 ba 18 ba          	sbb    BYTE PTR [bp+si-0x45e8],bh
    19c7:	18 a5 18 55          	sbb    BYTE PTR [di+0x5518],ah
    19cb:	8b ec                	mov    bp,sp
    19cd:	1e                   	push   ds
    19ce:	b8 55 07             	mov    ax,0x755
    19d1:	8e d8                	mov    ds,ax
    19d3:	b8 38 18             	mov    ax,0x1838
    19d6:	50                   	push   ax
    19d7:	33 c0                	xor    ax,ax
    19d9:	33 d2                	xor    dx,dx
    19db:	50                   	push   ax
    19dc:	52                   	push   dx
    19dd:	ff 76 08             	push   WORD PTR [bp+0x8]
    19e0:	ff 76 06             	push   WORD PTR [bp+0x6]
    19e3:	8d 46 0a             	lea    ax,[bp+0xa]
    19e6:	50                   	push   ax
    19e7:	e8 8b f7             	call   0x1175
    19ea:	1f                   	pop    ds
    19eb:	5d                   	pop    bp
    19ec:	cb                   	retf
    19ed:	55                   	push   bp
    19ee:	8b ec                	mov    bp,sp
    19f0:	1e                   	push   ds
    19f1:	b8 55 07             	mov    ax,0x755
    19f4:	8e d8                	mov    ds,ax
    19f6:	ff 76 08             	push   WORD PTR [bp+0x8]
    19f9:	ff 76 06             	push   WORD PTR [bp+0x6]
    19fc:	ff 76 08             	push   WORD PTR [bp+0x8]
    19ff:	ff 76 06             	push   WORD PTR [bp+0x6]
    1a02:	90                   	nop
    1a03:	0e                   	push   cs
    1a04:	e8 92 2b             	call   0x4599
    1a07:	59                   	pop    cx
    1a08:	59                   	pop    cx
    1a09:	50                   	push   ax
    1a0a:	33 c0                	xor    ax,ax
    1a0c:	33 d2                	xor    dx,dx
    1a0e:	50                   	push   ax
    1a0f:	52                   	push   dx
    1a10:	e8 25 fe             	call   0x1838
    1a13:	1f                   	pop    ds
    1a14:	5d                   	pop    bp
    1a15:	cb                   	retf
    1a16:	55                   	push   bp
    1a17:	8b ec                	mov    bp,sp
    1a19:	1e                   	push   ds
    1a1a:	b8 55 07             	mov    ax,0x755
    1a1d:	8e d8                	mov    ds,ax
    1a1f:	eb 18                	jmp    0x1a39
    1a21:	c4 5e 04             	les    bx,DWORD PTR [bp+0x4]
    1a24:	ff 46 04             	inc    WORD PTR [bp+0x4]
    1a27:	26 8a 07             	mov    al,BYTE PTR es:[bx]
    1a2a:	c4 5e 08             	les    bx,DWORD PTR [bp+0x8]
    1a2d:	ff 46 08             	inc    WORD PTR [bp+0x8]
    1a30:	26 3a 07             	cmp    al,BYTE PTR es:[bx]
    1a33:	74 04                	je     0x1a39
    1a35:	33 c0                	xor    ax,ax
    1a37:	eb 0c                	jmp    0x1a45
    1a39:	c4 5e 04             	les    bx,DWORD PTR [bp+0x4]
    1a3c:	26 80 3f 00          	cmp    BYTE PTR es:[bx],0x0
    1a40:	75 df                	jne    0x1a21
    1a42:	b8 01 00             	mov    ax,0x1
    1a45:	1f                   	pop    ds
    1a46:	5d                   	pop    bp
    1a47:	c2 08 00             	ret    0x8
    1a4a:	1e                   	push   ds
    1a4b:	b8 55 07             	mov    ax,0x755
    1a4e:	8e d8                	mov    ds,ax
    1a50:	b4 12                	mov    ah,0x12
    1a52:	b3 10                	mov    bl,0x10
    1a54:	e8 08 00             	call   0x1a5f
    1a57:	8a c3                	mov    al,bl
    1a59:	04 f0                	add    al,0xf0
    1a5b:	b4 00                	mov    ah,0x0
    1a5d:	1f                   	pop    ds
    1a5e:	c3                   	ret
    1a5f:	1e                   	push   ds
    1a60:	50                   	push   ax
    1a61:	b8 55 07             	mov    ax,0x755
    1a64:	8e d8                	mov    ds,ax
    1a66:	58                   	pop    ax
    1a67:	55                   	push   bp
    1a68:	1e                   	push   ds
    1a69:	51                   	push   cx
    1a6a:	b9 40 00             	mov    cx,0x40
    1a6d:	8e d9                	mov    ds,cx
    1a6f:	59                   	pop    cx
    1a70:	80 fc 00             	cmp    ah,0x0
    1a73:	74 09                	je     0x1a7e
    1a75:	80 fc 0f             	cmp    ah,0xf
    1a78:	74 59                	je     0x1ad3
    1a7a:	cd 10                	int    0x10
    1a7c:	eb 71                	jmp    0x1aef
    1a7e:	3c 02                	cmp    al,0x2
    1a80:	74 04                	je     0x1a86
    1a82:	3c 03                	cmp    al,0x3
    1a84:	75 19                	jne    0x1a9f
    1a86:	50                   	push   ax
    1a87:	b8 00 1a             	mov    ax,0x1a00
    1a8a:	cd 10                	int    0x10
    1a8c:	3c 1a                	cmp    al,0x1a
    1a8e:	74 05                	je     0x1a95
    1a90:	80 26 87 00 fe       	and    BYTE PTR ds:0x87,0xfe
    1a95:	b4 01                	mov    ah,0x1
    1a97:	b9 07 06             	mov    cx,0x607
    1a9a:	cd 10                	int    0x10
    1a9c:	58                   	pop    ax
    1a9d:	eb db                	jmp    0x1a7a
    1a9f:	3c 40                	cmp    al,0x40
    1aa1:	75 d7                	jne    0x1a7a
    1aa3:	b3 10                	mov    bl,0x10
    1aa5:	b4 12                	mov    ah,0x12
    1aa7:	cd 10                	int    0x10
    1aa9:	80 fb 10             	cmp    bl,0x10
    1aac:	74 41                	je     0x1aef
    1aae:	b8 12 11             	mov    ax,0x1112
    1ab1:	32 db                	xor    bl,bl
    1ab3:	cd 10                	int    0x10
    1ab5:	b8 00 12             	mov    ax,0x1200
    1ab8:	b3 20                	mov    bl,0x20
    1aba:	cd 10                	int    0x10
    1abc:	b8 00 1a             	mov    ax,0x1a00
    1abf:	cd 10                	int    0x10
    1ac1:	3c 1a                	cmp    al,0x1a
    1ac3:	74 2a                	je     0x1aef
    1ac5:	80 0e 87 00 01       	or     BYTE PTR ds:0x87,0x1
    1aca:	b4 01                	mov    ah,0x1
    1acc:	b9 00 06             	mov    cx,0x600
    1acf:	cd 10                	int    0x10
    1ad1:	eb 1c                	jmp    0x1aef
    1ad3:	cd 10                	int    0x10
    1ad5:	3c 02                	cmp    al,0x2
    1ad7:	74 04                	je     0x1add
    1ad9:	3c 03                	cmp    al,0x3
    1adb:	75 12                	jne    0x1aef
    1add:	50                   	push   ax
    1ade:	e8 69 ff             	call   0x1a4a
    1ae1:	0a c0                	or     al,al
    1ae3:	58                   	pop    ax
    1ae4:	74 09                	je     0x1aef
    1ae6:	80 3e 84 00 18       	cmp    BYTE PTR ds:0x84,0x18
    1aeb:	74 02                	je     0x1aef
    1aed:	b0 40                	mov    al,0x40
    1aef:	1f                   	pop    ds
    1af0:	5d                   	pop    bp
    1af1:	1f                   	pop    ds
    1af2:	c3                   	ret
    1af3:	1e                   	push   ds
    1af4:	b8 55 07             	mov    ax,0x755
    1af7:	8e d8                	mov    ds,ax
    1af9:	b4 0f                	mov    ah,0xf
    1afb:	e8 61 ff             	call   0x1a5f
    1afe:	50                   	push   ax
    1aff:	e8 15 00             	call   0x1b17
    1b02:	59                   	pop    cx
    1b03:	b4 08                	mov    ah,0x8
    1b05:	b7 00                	mov    bh,0x0
    1b07:	e8 55 ff             	call   0x1a5f
    1b0a:	80 e4 7f             	and    ah,0x7f
    1b0d:	88 26 43 05          	mov    BYTE PTR ds:0x543,ah
    1b11:	88 26 42 05          	mov    BYTE PTR ds:0x542,ah
    1b15:	1f                   	pop    ds
    1b16:	c3                   	ret
    1b17:	55                   	push   bp
    1b18:	8b ec                	mov    bp,sp
    1b1a:	1e                   	push   ds
    1b1b:	b8 55 07             	mov    ax,0x755
    1b1e:	8e d8                	mov    ds,ax
    1b20:	8a 46 04             	mov    al,BYTE PTR [bp+0x4]
    1b23:	a2 44 05             	mov    ds:0x544,al
    1b26:	b4 0f                	mov    ah,0xf
    1b28:	e8 34 ff             	call   0x1a5f
    1b2b:	88 26 46 05          	mov    BYTE PTR ds:0x546,ah
    1b2f:	3a 06 44 05          	cmp    al,BYTE PTR ds:0x544
    1b33:	74 14                	je     0x1b49
    1b35:	a0 44 05             	mov    al,ds:0x544
    1b38:	b4 00                	mov    ah,0x0
    1b3a:	e8 22 ff             	call   0x1a5f
    1b3d:	b4 0f                	mov    ah,0xf
    1b3f:	e8 1d ff             	call   0x1a5f
    1b42:	a2 44 05             	mov    ds:0x544,al
    1b45:	88 26 46 05          	mov    BYTE PTR ds:0x546,ah
    1b49:	80 3e 44 05 03       	cmp    BYTE PTR ds:0x544,0x3
    1b4e:	76 13                	jbe    0x1b63
    1b50:	80 3e 44 05 40       	cmp    BYTE PTR ds:0x544,0x40
    1b55:	73 0c                	jae    0x1b63
    1b57:	80 3e 44 05 07       	cmp    BYTE PTR ds:0x544,0x7
    1b5c:	74 05                	je     0x1b63
    1b5e:	b8 01 00             	mov    ax,0x1
    1b61:	eb 02                	jmp    0x1b65
    1b63:	33 c0                	xor    ax,ax
    1b65:	a2 47 05             	mov    ds:0x547,al
    1b68:	80 3e 44 05 40       	cmp    BYTE PTR ds:0x544,0x40
    1b6d:	74 04                	je     0x1b73
    1b6f:	b0 19                	mov    al,0x19
    1b71:	eb 0b                	jmp    0x1b7e
    1b73:	b8 40 00             	mov    ax,0x40
    1b76:	8e c0                	mov    es,ax
    1b78:	26 a0 84 00          	mov    al,es:0x84
    1b7c:	fe c0                	inc    al
    1b7e:	a2 45 05             	mov    ds:0x545,al
    1b81:	80 3e 44 05 07       	cmp    BYTE PTR ds:0x544,0x7
    1b86:	74 20                	je     0x1ba8
    1b88:	b8 00 f0             	mov    ax,0xf000
    1b8b:	ba ea ff             	mov    dx,0xffea
    1b8e:	50                   	push   ax
    1b8f:	52                   	push   dx
    1b90:	1e                   	push   ds
    1b91:	b8 4f 05             	mov    ax,0x54f
    1b94:	50                   	push   ax
    1b95:	e8 7e fe             	call   0x1a16
    1b98:	0b c0                	or     ax,ax
    1b9a:	75 0c                	jne    0x1ba8
    1b9c:	e8 ab fe             	call   0x1a4a
    1b9f:	0b c0                	or     ax,ax
    1ba1:	75 05                	jne    0x1ba8
    1ba3:	b8 01 00             	mov    ax,0x1
    1ba6:	eb 02                	jmp    0x1baa
    1ba8:	33 c0                	xor    ax,ax
    1baa:	a2 48 05             	mov    ds:0x548,al
    1bad:	80 3e 44 05 07       	cmp    BYTE PTR ds:0x544,0x7
    1bb2:	75 05                	jne    0x1bb9
    1bb4:	b8 00 b0             	mov    ax,0xb000
    1bb7:	eb 03                	jmp    0x1bbc
    1bb9:	b8 00 b8             	mov    ax,0xb800
    1bbc:	a3 4b 05             	mov    ds:0x54b,ax
    1bbf:	c7 06 49 05 00 00    	mov    WORD PTR ds:0x549,0x0
    1bc5:	b0 00                	mov    al,0x0
    1bc7:	a2 3f 05             	mov    ds:0x53f,al
    1bca:	a2 3e 05             	mov    ds:0x53e,al
    1bcd:	a0 46 05             	mov    al,ds:0x546
    1bd0:	04 ff                	add    al,0xff
    1bd2:	a2 40 05             	mov    ds:0x540,al
    1bd5:	a0 45 05             	mov    al,ds:0x545
    1bd8:	04 ff                	add    al,0xff
    1bda:	a2 41 05             	mov    ds:0x541,al
    1bdd:	1f                   	pop    ds
    1bde:	5d                   	pop    bp
    1bdf:	c3                   	ret
    1be0:	55                   	push   bp
    1be1:	8b ec                	mov    bp,sp
    1be3:	83 ec 10             	sub    sp,0x10
    1be6:	1e                   	push   ds
    1be7:	b8 55 07             	mov    ax,0x755
    1bea:	8e d8                	mov    ds,ax
    1bec:	16                   	push   ss
    1bed:	8d 46 f0             	lea    ax,[bp-0x10]
    1bf0:	50                   	push   ax
    1bf1:	90                   	nop
    1bf2:	0e                   	push   cs
    1bf3:	e8 04 10             	call   0x2bfa
    1bf6:	59                   	pop    cx
    1bf7:	59                   	pop    cx
    1bf8:	8b 46 06             	mov    ax,WORD PTR [bp+0x6]
    1bfb:	0b c0                	or     ax,ax
    1bfd:	74 0c                	je     0x1c0b
    1bff:	3d 01 00             	cmp    ax,0x1
    1c02:	74 13                	je     0x1c17
    1c04:	3d 02 00             	cmp    ax,0x2
    1c07:	74 32                	je     0x1c3b
    1c09:	eb 57                	jmp    0x1c62
    1c0b:	c7 46 fe 20 00       	mov    WORD PTR [bp-0x2],0x20
    1c10:	c7 46 fc 00 00       	mov    WORD PTR [bp-0x4],0x0
    1c15:	eb 4b                	jmp    0x1c62
    1c17:	80 7e f7 2b          	cmp    BYTE PTR [bp-0x9],0x2b
    1c1b:	75 0c                	jne    0x1c29
    1c1d:	c7 46 fe 00 00       	mov    WORD PTR [bp-0x2],0x0
    1c22:	c7 46 fc 08 00       	mov    WORD PTR [bp-0x4],0x8
    1c27:	eb 39                	jmp    0x1c62
    1c29:	c7 46 fe 00 00       	mov    WORD PTR [bp-0x2],0x0
    1c2e:	80 7e f6 07          	cmp    BYTE PTR [bp-0xa],0x7
    1c32:	75 28                	jne    0x1c5c
    1c34:	b8 0c 00             	mov    ax,0xc
    1c37:	eb 26                	jmp    0x1c5f
    1c39:	eb 21                	jmp    0x1c5c
    1c3b:	80 7e f6 07          	cmp    BYTE PTR [bp-0xa],0x7
    1c3f:	75 0c                	jne    0x1c4d
    1c41:	c7 46 fe 0b 00       	mov    WORD PTR [bp-0x2],0xb
    1c46:	c7 46 fc 0c 00       	mov    WORD PTR [bp-0x4],0xc
    1c4b:	eb 15                	jmp    0x1c62
    1c4d:	c7 46 fe 06 00       	mov    WORD PTR [bp-0x2],0x6
    1c52:	80 7e f7 2b          	cmp    BYTE PTR [bp-0x9],0x2b
    1c56:	75 04                	jne    0x1c5c
    1c58:	33 c0                	xor    ax,ax
    1c5a:	eb db                	jmp    0x1c37
    1c5c:	b8 07 00             	mov    ax,0x7
    1c5f:	89 46 fc             	mov    WORD PTR [bp-0x4],ax
    1c62:	8a 6e fe             	mov    ch,BYTE PTR [bp-0x2]
    1c65:	8a 4e fc             	mov    cl,BYTE PTR [bp-0x4]
    1c68:	b4 01                	mov    ah,0x1
    1c6a:	e8 f2 fd             	call   0x1a5f
    1c6d:	1f                   	pop    ds
    1c6e:	8b e5                	mov    sp,bp
    1c70:	5d                   	pop    bp
    1c71:	cb                   	retf
    1c72:	ba 56 05             	mov    dx,0x556
    1c75:	eb 03                	jmp    0x1c7a
    1c77:	ba 5b 05             	mov    dx,0x55b
    1c7a:	2e 8e 1e 84 02       	mov    ds,WORD PTR cs:0x284
    1c7f:	b9 05 00             	mov    cx,0x5
    1c82:	b4 40                	mov    ah,0x40
    1c84:	bb 02 00             	mov    bx,0x2
    1c87:	cd 21                	int    0x21
    1c89:	b9 27 00             	mov    cx,0x27
    1c8c:	ba 60 05             	mov    dx,0x560
    1c8f:	b4 40                	mov    ah,0x40
    1c91:	cd 21                	int    0x21
    1c93:	e9 d7 e5             	jmp    0x26d
    1c96:	1e                   	push   ds
    1c97:	b8 55 07             	mov    ax,0x755
    1c9a:	8e d8                	mov    ds,ax
    1c9c:	1f                   	pop    ds
    1c9d:	c3                   	ret
    1c9e:	1e                   	push   ds
    1c9f:	b8 55 07             	mov    ax,0x755
    1ca2:	8e d8                	mov    ds,ax
    1ca4:	9c                   	pushf
    1ca5:	fa                   	cli
    1ca6:	b0 00                	mov    al,0x0
    1ca8:	e6 43                	out    0x43,al
    1caa:	e8 e9 ff             	call   0x1c96
    1cad:	e4 40                	in     al,0x40
    1caf:	8a d8                	mov    bl,al
    1cb1:	e8 e2 ff             	call   0x1c96
    1cb4:	e4 40                	in     al,0x40
    1cb6:	8a f8                	mov    bh,al
    1cb8:	f7 d3                	not    bx
    1cba:	9d                   	popf
    1cbb:	8b c3                	mov    ax,bx
    1cbd:	1f                   	pop    ds
    1cbe:	c3                   	ret
    1cbf:	56                   	push   si
    1cc0:	1e                   	push   ds
    1cc1:	b8 55 07             	mov    ax,0x755
    1cc4:	8e d8                	mov    ds,ax
    1cc6:	33 f6                	xor    si,si
    1cc8:	e8 d3 ff             	call   0x1c9e
    1ccb:	a9 01 00             	test   ax,0x1
    1cce:	75 0e                	jne    0x1cde
    1cd0:	c7 06 8a 05 00 00    	mov    WORD PTR ds:0x58a,0x0
    1cd6:	c7 06 88 05 a9 04    	mov    WORD PTR ds:0x588,0x4a9
    1cdc:	eb 06                	jmp    0x1ce4
    1cde:	46                   	inc    si
    1cdf:	83 fe 64             	cmp    si,0x64
    1ce2:	7c e4                	jl     0x1cc8
    1ce4:	1f                   	pop    ds
    1ce5:	5e                   	pop    si
    1ce6:	cb                   	retf
    1ce7:	55                   	push   bp
    1ce8:	8b ec                	mov    bp,sp
    1cea:	83 ec 04             	sub    sp,0x4
    1ced:	56                   	push   si
    1cee:	1e                   	push   ds
    1cef:	b8 55 07             	mov    ax,0x755
    1cf2:	8e d8                	mov    ds,ax
    1cf4:	e8 a7 ff             	call   0x1c9e
    1cf7:	8b f0                	mov    si,ax
    1cf9:	33 d2                	xor    dx,dx
    1cfb:	8b 5e 06             	mov    bx,WORD PTR [bp+0x6]
    1cfe:	33 c9                	xor    cx,cx
    1d00:	50                   	push   ax
    1d01:	52                   	push   dx
    1d02:	8b 16 8a 05          	mov    dx,WORD PTR ds:0x58a
    1d06:	a1 88 05             	mov    ax,ds:0x588
    1d09:	e8 58 eb             	call   0x864
    1d0c:	5b                   	pop    bx
    1d0d:	59                   	pop    cx
    1d0e:	03 c8                	add    cx,ax
    1d10:	13 da                	adc    bx,dx
    1d12:	89 5e fe             	mov    WORD PTR [bp-0x2],bx
    1d15:	89 4e fc             	mov    WORD PTR [bp-0x4],cx
    1d18:	eb 1c                	jmp    0x1d36
    1d1a:	3b de                	cmp    bx,si
    1d1c:	73 16                	jae    0x1d34
    1d1e:	83 7e fe 01          	cmp    WORD PTR [bp-0x2],0x1
    1d22:	77 08                	ja     0x1d2c
    1d24:	72 23                	jb     0x1d49
    1d26:	83 7e fc 00          	cmp    WORD PTR [bp-0x4],0x0
    1d2a:	72 1d                	jb     0x1d49
    1d2c:	83 6e fc 00          	sub    WORD PTR [bp-0x4],0x0
    1d30:	83 5e fe 01          	sbb    WORD PTR [bp-0x2],0x1
    1d34:	8b f3                	mov    si,bx
    1d36:	e8 65 ff             	call   0x1c9e
    1d39:	8b d8                	mov    bx,ax
    1d3b:	33 d2                	xor    dx,dx
    1d3d:	3b 56 fe             	cmp    dx,WORD PTR [bp-0x2]
    1d40:	72 d8                	jb     0x1d1a
    1d42:	75 05                	jne    0x1d49
    1d44:	3b 46 fc             	cmp    ax,WORD PTR [bp-0x4]
    1d47:	72 d1                	jb     0x1d1a
    1d49:	1f                   	pop    ds
    1d4a:	5e                   	pop    si
    1d4b:	8b e5                	mov    sp,bp
    1d4d:	5d                   	pop    bp
    1d4e:	cb                   	retf
    1d4f:	00 00                	add    BYTE PTR [bx+si],al
    1d51:	00 00                	add    BYTE PTR [bx+si],al
    1d53:	00 00                	add    BYTE PTR [bx+si],al
    1d55:	00 00                	add    BYTE PTR [bx+si],al
    1d57:	00 00                	add    BYTE PTR [bx+si],al
    1d59:	00 00                	add    BYTE PTR [bx+si],al
    1d5b:	2e 3b 16 4f 1d       	cmp    dx,WORD PTR cs:0x1d4f
    1d60:	74 37                	je     0x1d99
    1d62:	8e da                	mov    ds,dx
    1d64:	8e 1e 02 00          	mov    ds,WORD PTR ds:0x2
    1d68:	83 3e 02 00 00       	cmp    WORD PTR ds:0x2,0x0
    1d6d:	74 07                	je     0x1d76
    1d6f:	2e 8c 1e 51 1d       	mov    WORD PTR cs:0x1d51,ds
    1d74:	eb 38                	jmp    0x1dae
    1d76:	8c d8                	mov    ax,ds
    1d78:	2e 3b 06 4f 1d       	cmp    ax,WORD PTR cs:0x1d4f
    1d7d:	74 15                	je     0x1d94
    1d7f:	a1 08 00             	mov    ax,ds:0x8
    1d82:	2e a3 51 1d          	mov    cs:0x1d51,ax
    1d86:	1e                   	push   ds
    1d87:	33 c0                	xor    ax,ax
    1d89:	50                   	push   ax
    1d8a:	e8 a2 00             	call   0x1e2f
    1d8d:	2e 8e 1e 55 1d       	mov    ds,WORD PTR cs:0x1d55
    1d92:	eb 23                	jmp    0x1db7
    1d94:	2e 8b 16 4f 1d       	mov    dx,WORD PTR cs:0x1d4f
    1d99:	2e c7 06 4f 1d 00 00 	mov    WORD PTR cs:0x1d4f,0x0
    1da0:	2e c7 06 51 1d 00 00 	mov    WORD PTR cs:0x1d51,0x0
    1da7:	2e c7 06 53 1d 00 00 	mov    WORD PTR cs:0x1d53,0x0
    1dae:	2e 8e 1e 55 1d       	mov    ds,WORD PTR cs:0x1d55
    1db3:	52                   	push   dx
    1db4:	33 c0                	xor    ax,ax
    1db6:	50                   	push   ax
    1db7:	e8 76 04             	call   0x2230
    1dba:	83 c4 04             	add    sp,0x4
    1dbd:	c3                   	ret
    1dbe:	8e da                	mov    ds,dx
    1dc0:	1e                   	push   ds
    1dc1:	8e 06 02 00          	mov    es,WORD PTR ds:0x2
    1dc5:	c7 06 02 00 00 00    	mov    WORD PTR ds:0x2,0x0
    1dcb:	8c 06 08 00          	mov    WORD PTR ds:0x8,es
    1dcf:	2e 3b 16 4f 1d       	cmp    dx,WORD PTR cs:0x1d4f
    1dd4:	74 2e                	je     0x1e04
    1dd6:	26 83 3e 02 00 00    	cmp    WORD PTR es:0x2,0x0
    1ddc:	75 26                	jne    0x1e04
    1dde:	a1 00 00             	mov    ax,ds:0x0
    1de1:	5b                   	pop    bx
    1de2:	06                   	push   es
    1de3:	26 01 06 00 00       	add    WORD PTR es:0x0,ax
    1de8:	8c c1                	mov    cx,es
    1dea:	03 d0                	add    dx,ax
    1dec:	8e c2                	mov    es,dx
    1dee:	26 83 3e 02 00 00    	cmp    WORD PTR es:0x2,0x0
    1df4:	75 07                	jne    0x1dfd
    1df6:	26 89 0e 08 00       	mov    WORD PTR es:0x8,cx
    1dfb:	eb 0a                	jmp    0x1e07
    1dfd:	26 89 0e 02 00       	mov    WORD PTR es:0x2,cx
    1e02:	eb 03                	jmp    0x1e07
    1e04:	e8 51 00             	call   0x1e58
    1e07:	07                   	pop    es
    1e08:	8c c0                	mov    ax,es
    1e0a:	26 03 06 00 00       	add    ax,WORD PTR es:0x0
    1e0f:	8e d8                	mov    ds,ax
    1e11:	83 3e 02 00 00       	cmp    WORD PTR ds:0x2,0x0
    1e16:	74 01                	je     0x1e19
    1e18:	c3                   	ret
    1e19:	a1 00 00             	mov    ax,ds:0x0
    1e1c:	26 01 06 00 00       	add    WORD PTR es:0x0,ax
    1e21:	8c c0                	mov    ax,es
    1e23:	8c db                	mov    bx,ds
    1e25:	03 1e 00 00          	add    bx,WORD PTR ds:0x0
    1e29:	8e c3                	mov    es,bx
    1e2b:	26 a3 02 00          	mov    es:0x2,ax
    1e2f:	8c db                	mov    bx,ds
    1e31:	3b 1e 06 00          	cmp    bx,WORD PTR ds:0x6
    1e35:	74 19                	je     0x1e50
    1e37:	8e 06 06 00          	mov    es,WORD PTR ds:0x6
    1e3b:	8e 1e 04 00          	mov    ds,WORD PTR ds:0x4
    1e3f:	8c 06 06 00          	mov    WORD PTR ds:0x6,es
    1e43:	26 8c 1e 04 00       	mov    WORD PTR es:0x4,ds
    1e48:	2e 8c 1e 53 1d       	mov    WORD PTR cs:0x1d53,ds
    1e4d:	8e db                	mov    ds,bx
    1e4f:	c3                   	ret
    1e50:	2e c7 06 53 1d 00 00 	mov    WORD PTR cs:0x1d53,0x0
    1e57:	c3                   	ret
    1e58:	2e a1 53 1d          	mov    ax,cs:0x1d53
    1e5c:	0b c0                	or     ax,ax
    1e5e:	74 21                	je     0x1e81
    1e60:	8c d3                	mov    bx,ss
    1e62:	9c                   	pushf
    1e63:	fa                   	cli
    1e64:	8e d0                	mov    ss,ax
    1e66:	36 8e 06 06 00       	mov    es,WORD PTR ss:0x6
    1e6b:	36 8c 1e 06 00       	mov    WORD PTR ss:0x6,ds
    1e70:	8c 16 04 00          	mov    WORD PTR ds:0x4,ss
    1e74:	8e d3                	mov    ss,bx
    1e76:	9d                   	popf
    1e77:	26 8c 1e 04 00       	mov    WORD PTR es:0x4,ds
    1e7c:	8c 06 06 00          	mov    WORD PTR ds:0x6,es
    1e80:	c3                   	ret
    1e81:	2e 8c 1e 53 1d       	mov    WORD PTR cs:0x1d53,ds
    1e86:	8c 1e 04 00          	mov    WORD PTR ds:0x4,ds
    1e8a:	8c 1e 06 00          	mov    WORD PTR ds:0x6,ds
    1e8e:	c3                   	ret
    1e8f:	55                   	push   bp
    1e90:	8b ec                	mov    bp,sp
    1e92:	56                   	push   si
    1e93:	57                   	push   di
    1e94:	2e 8c 1e 55 1d       	mov    WORD PTR cs:0x1d55,ds
    1e99:	8b 56 08             	mov    dx,WORD PTR [bp+0x8]
    1e9c:	0b d2                	or     dx,dx
    1e9e:	74 0f                	je     0x1eaf
    1ea0:	2e 3b 16 51 1d       	cmp    dx,WORD PTR cs:0x1d51
    1ea5:	75 05                	jne    0x1eac
    1ea7:	e8 b1 fe             	call   0x1d5b
    1eaa:	eb 03                	jmp    0x1eaf
    1eac:	e8 0f ff             	call   0x1dbe
    1eaf:	2e 8e 1e 55 1d       	mov    ds,WORD PTR cs:0x1d55
    1eb4:	5f                   	pop    di
    1eb5:	5e                   	pop    si
    1eb6:	5d                   	pop    bp
    1eb7:	cb                   	retf
    1eb8:	50                   	push   ax
    1eb9:	2e 8e 1e 55 1d       	mov    ds,WORD PTR cs:0x1d55
    1ebe:	33 c0                	xor    ax,ax
    1ec0:	50                   	push   ax
    1ec1:	50                   	push   ax
    1ec2:	e8 bd 03             	call   0x2282
    1ec5:	83 c4 04             	add    sp,0x4
    1ec8:	25 0f 00             	and    ax,0xf
    1ecb:	74 14                	je     0x1ee1
    1ecd:	ba 10 00             	mov    dx,0x10
    1ed0:	2b d0                	sub    dx,ax
    1ed2:	33 c0                	xor    ax,ax
    1ed4:	2e 8e 1e 55 1d       	mov    ds,WORD PTR cs:0x1d55
    1ed9:	50                   	push   ax
    1eda:	52                   	push   dx
    1edb:	e8 a4 03             	call   0x2282
    1ede:	83 c4 04             	add    sp,0x4
    1ee1:	58                   	pop    ax
    1ee2:	50                   	push   ax
    1ee3:	33 db                	xor    bx,bx
    1ee5:	8a dc                	mov    bl,ah
    1ee7:	b1 04                	mov    cl,0x4
    1ee9:	d3 eb                	shr    bx,cl
    1eeb:	d3 e0                	shl    ax,cl
    1eed:	2e 8e 1e 55 1d       	mov    ds,WORD PTR cs:0x1d55
    1ef2:	53                   	push   bx
    1ef3:	50                   	push   ax
    1ef4:	e8 8b 03             	call   0x2282
    1ef7:	83 c4 04             	add    sp,0x4
    1efa:	5b                   	pop    bx
    1efb:	3d ff ff             	cmp    ax,0xffff
    1efe:	74 18                	je     0x1f18
    1f00:	2e 89 16 4f 1d       	mov    WORD PTR cs:0x1d4f,dx
    1f05:	2e 89 16 51 1d       	mov    WORD PTR cs:0x1d51,dx
    1f0a:	8e da                	mov    ds,dx
    1f0c:	89 1e 00 00          	mov    WORD PTR ds:0x0,bx
    1f10:	89 16 02 00          	mov    WORD PTR ds:0x2,dx
    1f14:	b8 04 00             	mov    ax,0x4
    1f17:	c3                   	ret
    1f18:	33 c0                	xor    ax,ax
    1f1a:	99                   	cwd
    1f1b:	c3                   	ret
    1f1c:	50                   	push   ax
    1f1d:	33 db                	xor    bx,bx
    1f1f:	8a dc                	mov    bl,ah
    1f21:	b1 04                	mov    cl,0x4
    1f23:	d3 eb                	shr    bx,cl
    1f25:	d3 e0                	shl    ax,cl
    1f27:	2e 8e 1e 55 1d       	mov    ds,WORD PTR cs:0x1d55
    1f2c:	53                   	push   bx
    1f2d:	50                   	push   ax
    1f2e:	e8 51 03             	call   0x2282
    1f31:	83 c4 04             	add    sp,0x4
    1f34:	5b                   	pop    bx
    1f35:	3d ff ff             	cmp    ax,0xffff
    1f38:	74 38                	je     0x1f72
    1f3a:	25 0f 00             	and    ax,0xf
    1f3d:	75 18                	jne    0x1f57
    1f3f:	2e 8b 0e 51 1d       	mov    cx,WORD PTR cs:0x1d51
    1f44:	2e 89 16 51 1d       	mov    WORD PTR cs:0x1d51,dx
    1f49:	8e da                	mov    ds,dx
    1f4b:	89 1e 00 00          	mov    WORD PTR ds:0x0,bx
    1f4f:	89 0e 02 00          	mov    WORD PTR ds:0x2,cx
    1f53:	b8 04 00             	mov    ax,0x4
    1f56:	c3                   	ret
    1f57:	53                   	push   bx
    1f58:	52                   	push   dx
    1f59:	f7 d8                	neg    ax
    1f5b:	05 10 00             	add    ax,0x10
    1f5e:	33 db                	xor    bx,bx
    1f60:	53                   	push   bx
    1f61:	50                   	push   ax
    1f62:	e8 1d 03             	call   0x2282
    1f65:	83 c4 04             	add    sp,0x4
    1f68:	5a                   	pop    dx
    1f69:	5b                   	pop    bx
    1f6a:	3d ff ff             	cmp    ax,0xffff
    1f6d:	74 03                	je     0x1f72
    1f6f:	42                   	inc    dx
    1f70:	eb cd                	jmp    0x1f3f
    1f72:	33 c0                	xor    ax,ax
    1f74:	99                   	cwd
    1f75:	c3                   	ret
    1f76:	8b da                	mov    bx,dx
    1f78:	29 06 00 00          	sub    WORD PTR ds:0x0,ax
    1f7c:	03 16 00 00          	add    dx,WORD PTR ds:0x0
    1f80:	8e da                	mov    ds,dx
    1f82:	a3 00 00             	mov    ds:0x0,ax
    1f85:	89 1e 02 00          	mov    WORD PTR ds:0x2,bx
    1f89:	8b da                	mov    bx,dx
    1f8b:	03 1e 00 00          	add    bx,WORD PTR ds:0x0
    1f8f:	8e db                	mov    ds,bx
    1f91:	89 16 02 00          	mov    WORD PTR ds:0x2,dx
    1f95:	b8 04 00             	mov    ax,0x4
    1f98:	c3                   	ret
    1f99:	55                   	push   bp
    1f9a:	8b ec                	mov    bp,sp
    1f9c:	33 d2                	xor    dx,dx
    1f9e:	8b 46 06             	mov    ax,WORD PTR [bp+0x6]
    1fa1:	eb 09                	jmp    0x1fac
    1fa3:	55                   	push   bp
    1fa4:	8b ec                	mov    bp,sp
    1fa6:	8b 56 08             	mov    dx,WORD PTR [bp+0x8]
    1fa9:	8b 46 06             	mov    ax,WORD PTR [bp+0x6]
    1fac:	8b c8                	mov    cx,ax
    1fae:	0b ca                	or     cx,dx
    1fb0:	56                   	push   si
    1fb1:	57                   	push   di
    1fb2:	2e 8c 1e 55 1d       	mov    WORD PTR cs:0x1d55,ds
    1fb7:	74 5e                	je     0x2017
    1fb9:	05 13 00             	add    ax,0x13
    1fbc:	83 d2 00             	adc    dx,0x0
    1fbf:	72 41                	jb     0x2002
    1fc1:	f7 c2 f0 ff          	test   dx,0xfff0
    1fc5:	75 3b                	jne    0x2002
    1fc7:	b1 04                	mov    cl,0x4
    1fc9:	d3 e8                	shr    ax,cl
    1fcb:	d3 e2                	shl    dx,cl
    1fcd:	0a e2                	or     ah,dl
    1fcf:	2e 8b 16 4f 1d       	mov    dx,WORD PTR cs:0x1d4f
    1fd4:	0b d2                	or     dx,dx
    1fd6:	74 20                	je     0x1ff8
    1fd8:	2e 8b 16 53 1d       	mov    dx,WORD PTR cs:0x1d53
    1fdd:	0b d2                	or     dx,dx
    1fdf:	74 12                	je     0x1ff3
    1fe1:	8b da                	mov    bx,dx
    1fe3:	8e da                	mov    ds,dx
    1fe5:	39 06 00 00          	cmp    WORD PTR ds:0x0,ax
    1fe9:	73 1c                	jae    0x2007
    1feb:	8b 16 06 00          	mov    dx,WORD PTR ds:0x6
    1fef:	3b d3                	cmp    dx,bx
    1ff1:	75 f0                	jne    0x1fe3
    1ff3:	e8 26 ff             	call   0x1f1c
    1ff6:	eb 1f                	jmp    0x2017
    1ff8:	e8 bd fe             	call   0x1eb8
    1ffb:	eb 1a                	jmp    0x2017
    1ffd:	e8 76 ff             	call   0x1f76
    2000:	eb 15                	jmp    0x2017
    2002:	33 c0                	xor    ax,ax
    2004:	99                   	cwd
    2005:	eb 10                	jmp    0x2017
    2007:	77 f4                	ja     0x1ffd
    2009:	e8 23 fe             	call   0x1e2f
    200c:	8b 1e 08 00          	mov    bx,WORD PTR ds:0x8
    2010:	89 1e 02 00          	mov    WORD PTR ds:0x2,bx
    2014:	b8 04 00             	mov    ax,0x4
    2017:	2e 8e 1e 55 1d       	mov    ds,WORD PTR cs:0x1d55
    201c:	5f                   	pop    di
    201d:	5e                   	pop    si
    201e:	5d                   	pop    bp
    201f:	cb                   	retf
    2020:	53                   	push   bx
    2021:	2e 8b 36 57 1d       	mov    si,WORD PTR cs:0x1d57
    2026:	56                   	push   si
    2027:	2e 8b 36 59 1d       	mov    si,WORD PTR cs:0x1d59
    202c:	56                   	push   si
    202d:	0e                   	push   cs
    202e:	e8 72 ff             	call   0x1fa3
    2031:	83 c4 04             	add    sp,0x4
    2034:	0b d2                	or     dx,dx
    2036:	75 02                	jne    0x203a
    2038:	5b                   	pop    bx
    2039:	c3                   	ret
    203a:	1f                   	pop    ds
    203b:	8e c2                	mov    es,dx
    203d:	06                   	push   es
    203e:	1e                   	push   ds
    203f:	53                   	push   bx
    2040:	8b 16 00 00          	mov    dx,WORD PTR ds:0x0
    2044:	fc                   	cld
    2045:	4a                   	dec    dx
    2046:	bf 04 00             	mov    di,0x4
    2049:	8b f7                	mov    si,di
    204b:	b9 06 00             	mov    cx,0x6
    204e:	f3 a5                	rep movs WORD PTR es:[di],WORD PTR ds:[si]
    2050:	0b d2                	or     dx,dx
    2052:	74 37                	je     0x208b
    2054:	8c c0                	mov    ax,es
    2056:	40                   	inc    ax
    2057:	8e c0                	mov    es,ax
    2059:	8c d8                	mov    ax,ds
    205b:	40                   	inc    ax
    205c:	8e d8                	mov    ds,ax
    205e:	33 ff                	xor    di,di
    2060:	8b f7                	mov    si,di
    2062:	8b ca                	mov    cx,dx
    2064:	81 f9 00 10          	cmp    cx,0x1000
    2068:	76 03                	jbe    0x206d
    206a:	b9 00 10             	mov    cx,0x1000
    206d:	d1 e1                	shl    cx,1
    206f:	d1 e1                	shl    cx,1
    2071:	d1 e1                	shl    cx,1
    2073:	f3 a5                	rep movs WORD PTR es:[di],WORD PTR ds:[si]
    2075:	81 ea 00 10          	sub    dx,0x1000
    2079:	76 10                	jbe    0x208b
    207b:	8c c0                	mov    ax,es
    207d:	05 00 10             	add    ax,0x1000
    2080:	8e c0                	mov    es,ax
    2082:	8c d8                	mov    ax,ds
    2084:	05 00 10             	add    ax,0x1000
    2087:	8e d8                	mov    ds,ax
    2089:	eb d3                	jmp    0x205e
    208b:	2e 8e 1e 55 1d       	mov    ds,WORD PTR cs:0x1d55
    2090:	0e                   	push   cs
    2091:	e8 fb fd             	call   0x1e8f
    2094:	83 c4 04             	add    sp,0x4
    2097:	5a                   	pop    dx
    2098:	b8 04 00             	mov    ax,0x4
    209b:	c3                   	ret
    209c:	2e 3b 1e 51 1d       	cmp    bx,WORD PTR cs:0x1d51
    20a1:	74 45                	je     0x20e8
    20a3:	8b fb                	mov    di,bx
    20a5:	03 f8                	add    di,ax
    20a7:	8e c7                	mov    es,di
    20a9:	8b f1                	mov    si,cx
    20ab:	2b f0                	sub    si,ax
    20ad:	26 89 36 00 00       	mov    WORD PTR es:0x0,si
    20b2:	26 89 1e 02 00       	mov    WORD PTR es:0x2,bx
    20b7:	06                   	push   es
    20b8:	50                   	push   ax
    20b9:	8e c3                	mov    es,bx
    20bb:	26 a3 00 00          	mov    es:0x0,ax
    20bf:	8b d3                	mov    dx,bx
    20c1:	03 d1                	add    dx,cx
    20c3:	8e c2                	mov    es,dx
    20c5:	26 83 3e 02 00 00    	cmp    WORD PTR es:0x2,0x0
    20cb:	74 07                	je     0x20d4
    20cd:	26 89 3e 02 00       	mov    WORD PTR es:0x2,di
    20d2:	eb 05                	jmp    0x20d9
    20d4:	26 89 3e 08 00       	mov    WORD PTR es:0x8,di
    20d9:	8b f3                	mov    si,bx
    20db:	0e                   	push   cs
    20dc:	e8 b0 fd             	call   0x1e8f
    20df:	83 c4 04             	add    sp,0x4
    20e2:	8b d6                	mov    dx,si
    20e4:	b8 04 00             	mov    ax,0x4
    20e7:	c3                   	ret
    20e8:	53                   	push   bx
    20e9:	8e c3                	mov    es,bx
    20eb:	26 a3 00 00          	mov    es:0x0,ax
    20ef:	03 d8                	add    bx,ax
    20f1:	53                   	push   bx
    20f2:	33 c0                	xor    ax,ax
    20f4:	50                   	push   ax
    20f5:	e8 38 01             	call   0x2230
    20f8:	83 c4 04             	add    sp,0x4
    20fb:	5a                   	pop    dx
    20fc:	b8 04 00             	mov    ax,0x4
    20ff:	c3                   	ret
    2100:	55                   	push   bp
    2101:	8b ec                	mov    bp,sp
    2103:	33 d2                	xor    dx,dx
    2105:	eb 06                	jmp    0x210d
    2107:	55                   	push   bp
    2108:	8b ec                	mov    bp,sp
    210a:	8b 56 0c             	mov    dx,WORD PTR [bp+0xc]
    210d:	8b 46 0a             	mov    ax,WORD PTR [bp+0xa]
    2110:	8b 5e 08             	mov    bx,WORD PTR [bp+0x8]
    2113:	56                   	push   si
    2114:	57                   	push   di
    2115:	2e 8c 1e 55 1d       	mov    WORD PTR cs:0x1d55,ds
    211a:	2e 89 16 57 1d       	mov    WORD PTR cs:0x1d57,dx
    211f:	2e a3 59 1d          	mov    cs:0x1d59,ax
    2123:	0b db                	or     bx,bx
    2125:	74 3a                	je     0x2161
    2127:	8b c8                	mov    cx,ax
    2129:	0b ca                	or     cx,dx
    212b:	74 3f                	je     0x216c
    212d:	05 13 00             	add    ax,0x13
    2130:	83 d2 00             	adc    dx,0x0
    2133:	72 40                	jb     0x2175
    2135:	f7 c2 f0 ff          	test   dx,0xfff0
    2139:	75 3a                	jne    0x2175
    213b:	b1 04                	mov    cl,0x4
    213d:	d3 e8                	shr    ax,cl
    213f:	d3 e2                	shl    dx,cl
    2141:	0a e2                	or     ah,dl
    2143:	8e c3                	mov    es,bx
    2145:	26 8b 0e 00 00       	mov    cx,WORD PTR es:0x0
    214a:	3b c8                	cmp    cx,ax
    214c:	72 0e                	jb     0x215c
    214e:	77 07                	ja     0x2157
    2150:	8b d3                	mov    dx,bx
    2152:	b8 04 00             	mov    ax,0x4
    2155:	eb 21                	jmp    0x2178
    2157:	e8 42 ff             	call   0x209c
    215a:	eb 1c                	jmp    0x2178
    215c:	e8 c1 fe             	call   0x2020
    215f:	eb 17                	jmp    0x2178
    2161:	52                   	push   dx
    2162:	50                   	push   ax
    2163:	0e                   	push   cs
    2164:	e8 3c fe             	call   0x1fa3
    2167:	83 c4 04             	add    sp,0x4
    216a:	eb 0c                	jmp    0x2178
    216c:	53                   	push   bx
    216d:	50                   	push   ax
    216e:	0e                   	push   cs
    216f:	e8 1d fd             	call   0x1e8f
    2172:	83 c4 04             	add    sp,0x4
    2175:	33 c0                	xor    ax,ax
    2177:	99                   	cwd
    2178:	2e 8e 1e 55 1d       	mov    ds,WORD PTR cs:0x1d55
    217d:	5f                   	pop    di
    217e:	5e                   	pop    si
    217f:	5d                   	pop    bp
    2180:	cb                   	retf
    2181:	55                   	push   bp
    2182:	8b ec                	mov    bp,sp
    2184:	56                   	push   si
    2185:	1e                   	push   ds
    2186:	b8 55 07             	mov    ax,0x755
    2189:	8e d8                	mov    ds,ax
    218b:	8b 76 06             	mov    si,WORD PTR [bp+0x6]
    218e:	46                   	inc    si
    218f:	b8 55 07             	mov    ax,0x755
    2192:	8e c0                	mov    es,ax
    2194:	26 2b 36 7b 00       	sub    si,WORD PTR es:0x7b
    2199:	83 c6 3f             	add    si,0x3f
    219c:	b1 06                	mov    cl,0x6
    219e:	d3 ee                	shr    si,cl
    21a0:	3b 36 8c 05          	cmp    si,WORD PTR ds:0x58c
    21a4:	75 1a                	jne    0x21c0
    21a6:	b8 55 07             	mov    ax,0x755
    21a9:	8b 56 06             	mov    dx,WORD PTR [bp+0x6]
    21ac:	8b 5e 04             	mov    bx,WORD PTR [bp+0x4]
    21af:	8e c0                	mov    es,ax
    21b1:	26 89 16 8b 00       	mov    WORD PTR es:0x8b,dx
    21b6:	26 89 1e 89 00       	mov    WORD PTR es:0x89,bx
    21bb:	b8 01 00             	mov    ax,0x1
    21be:	eb 6a                	jmp    0x222a
    21c0:	b1 06                	mov    cl,0x6
    21c2:	d3 e6                	shl    si,cl
    21c4:	b8 55 07             	mov    ax,0x755
    21c7:	8e c0                	mov    es,ax
    21c9:	26 8b 1e 8f 00       	mov    bx,WORD PTR es:0x8f
    21ce:	b8 55 07             	mov    ax,0x755
    21d1:	8b d6                	mov    dx,si
    21d3:	8e c0                	mov    es,ax
    21d5:	26 03 16 7b 00       	add    dx,WORD PTR es:0x7b
    21da:	3b d3                	cmp    dx,bx
    21dc:	76 0b                	jbe    0x21e9
    21de:	8b d3                	mov    dx,bx
    21e0:	8e c0                	mov    es,ax
    21e2:	26 2b 16 7b 00       	sub    dx,WORD PTR es:0x7b
    21e7:	8b f2                	mov    si,dx
    21e9:	56                   	push   si
    21ea:	b8 55 07             	mov    ax,0x755
    21ed:	8e c0                	mov    es,ax
    21ef:	26 ff 36 7b 00       	push   WORD PTR es:0x7b
    21f4:	90                   	nop
    21f5:	0e                   	push   cs
    21f6:	e8 a6 09             	call   0x2b9f
    21f9:	59                   	pop    cx
    21fa:	59                   	pop    cx
    21fb:	8b d8                	mov    bx,ax
    21fd:	83 fb ff             	cmp    bx,0xffff
    2200:	75 0b                	jne    0x220d
    2202:	8b c6                	mov    ax,si
    2204:	b1 06                	mov    cl,0x6
    2206:	d3 e8                	shr    ax,cl
    2208:	a3 8c 05             	mov    ds:0x58c,ax
    220b:	eb 99                	jmp    0x21a6
    220d:	b8 55 07             	mov    ax,0x755
    2210:	8e c0                	mov    es,ax
    2212:	26 a1 7b 00          	mov    ax,es:0x7b
    2216:	03 c3                	add    ax,bx
    2218:	ba 55 07             	mov    dx,0x755
    221b:	8e c2                	mov    es,dx
    221d:	26 a3 8f 00          	mov    es:0x8f,ax
    2221:	26 c7 06 8d 00 00 00 	mov    WORD PTR es:0x8d,0x0
    2228:	33 c0                	xor    ax,ax
    222a:	1f                   	pop    ds
    222b:	5e                   	pop    si
    222c:	5d                   	pop    bp
    222d:	c2 04 00             	ret    0x4
    2230:	55                   	push   bp
    2231:	8b ec                	mov    bp,sp
    2233:	1e                   	push   ds
    2234:	b8 55 07             	mov    ax,0x755
    2237:	8e d8                	mov    ds,ax
    2239:	b8 55 07             	mov    ax,0x755
    223c:	8e c0                	mov    es,ax
    223e:	26 8b 16 87 00       	mov    dx,WORD PTR es:0x87
    2243:	26 a1 85 00          	mov    ax,es:0x85
    2247:	8b 4e 06             	mov    cx,WORD PTR [bp+0x6]
    224a:	8b 5e 04             	mov    bx,WORD PTR [bp+0x4]
    224d:	e8 2b e6             	call   0x87b
    2250:	77 26                	ja     0x2278
    2252:	b8 55 07             	mov    ax,0x755
    2255:	8e c0                	mov    es,ax
    2257:	26 8b 16 8f 00       	mov    dx,WORD PTR es:0x8f
    225c:	26 a1 8d 00          	mov    ax,es:0x8d
    2260:	8b 4e 06             	mov    cx,WORD PTR [bp+0x6]
    2263:	8b 5e 04             	mov    bx,WORD PTR [bp+0x4]
    2266:	e8 12 e6             	call   0x87b
    2269:	72 0d                	jb     0x2278
    226b:	ff 76 06             	push   WORD PTR [bp+0x6]
    226e:	ff 76 04             	push   WORD PTR [bp+0x4]
    2271:	e8 0d ff             	call   0x2181
    2274:	0b c0                	or     ax,ax
    2276:	75 05                	jne    0x227d
    2278:	b8 ff ff             	mov    ax,0xffff
    227b:	eb 02                	jmp    0x227f
    227d:	33 c0                	xor    ax,ax
    227f:	1f                   	pop    ds
    2280:	5d                   	pop    bp
    2281:	c3                   	ret
    2282:	55                   	push   bp
    2283:	8b ec                	mov    bp,sp
    2285:	83 ec 08             	sub    sp,0x8
    2288:	1e                   	push   ds
    2289:	b8 55 07             	mov    ax,0x755
    228c:	8e d8                	mov    ds,ax
    228e:	b8 55 07             	mov    ax,0x755
    2291:	8e c0                	mov    es,ax
    2293:	26 a1 8b 00          	mov    ax,es:0x8b
    2297:	33 d2                	xor    dx,dx
    2299:	b1 04                	mov    cl,0x4
    229b:	e8 55 e2             	call   0x4f3
    229e:	bb 55 07             	mov    bx,0x755
    22a1:	8e c3                	mov    es,bx
    22a3:	26 03 06 89 00       	add    ax,WORD PTR es:0x89
    22a8:	83 d2 00             	adc    dx,0x0
    22ab:	03 46 04             	add    ax,WORD PTR [bp+0x4]
    22ae:	13 56 06             	adc    dx,WORD PTR [bp+0x6]
    22b1:	83 fa 0f             	cmp    dx,0xf
    22b4:	7c 0f                	jl     0x22c5
    22b6:	7f 05                	jg     0x22bd
    22b8:	3d ff ff             	cmp    ax,0xffff
    22bb:	76 08                	jbe    0x22c5
    22bd:	ba ff ff             	mov    dx,0xffff
    22c0:	b8 ff ff             	mov    ax,0xffff
    22c3:	eb 76                	jmp    0x233b
    22c5:	b8 55 07             	mov    ax,0x755
    22c8:	8e c0                	mov    es,ax
    22ca:	26 8b 16 8b 00       	mov    dx,WORD PTR es:0x8b
    22cf:	26 a1 89 00          	mov    ax,es:0x89
    22d3:	8b 4e 06             	mov    cx,WORD PTR [bp+0x6]
    22d6:	8b 5e 04             	mov    bx,WORD PTR [bp+0x4]
    22d9:	e8 c0 e2             	call   0x59c
    22dc:	89 56 fe             	mov    WORD PTR [bp-0x2],dx
    22df:	89 46 fc             	mov    WORD PTR [bp-0x4],ax
    22e2:	b8 55 07             	mov    ax,0x755
    22e5:	8e c0                	mov    es,ax
    22e7:	26 8b 16 87 00       	mov    dx,WORD PTR es:0x87
    22ec:	26 a1 85 00          	mov    ax,es:0x85
    22f0:	8b 4e fe             	mov    cx,WORD PTR [bp-0x2]
    22f3:	8b 5e fc             	mov    bx,WORD PTR [bp-0x4]
    22f6:	e8 82 e5             	call   0x87b
    22f9:	77 c2                	ja     0x22bd
    22fb:	b8 55 07             	mov    ax,0x755
    22fe:	8e c0                	mov    es,ax
    2300:	26 8b 16 8f 00       	mov    dx,WORD PTR es:0x8f
    2305:	26 a1 8d 00          	mov    ax,es:0x8d
    2309:	8b 4e fe             	mov    cx,WORD PTR [bp-0x2]
    230c:	8b 5e fc             	mov    bx,WORD PTR [bp-0x4]
    230f:	e8 69 e5             	call   0x87b
    2312:	72 a9                	jb     0x22bd
    2314:	b8 55 07             	mov    ax,0x755
    2317:	8e c0                	mov    es,ax
    2319:	26 a1 8b 00          	mov    ax,es:0x8b
    231d:	26 8b 16 89 00       	mov    dx,WORD PTR es:0x89
    2322:	89 46 fa             	mov    WORD PTR [bp-0x6],ax
    2325:	89 56 f8             	mov    WORD PTR [bp-0x8],dx
    2328:	ff 76 fe             	push   WORD PTR [bp-0x2]
    232b:	ff 76 fc             	push   WORD PTR [bp-0x4]
    232e:	e8 50 fe             	call   0x2181
    2331:	0b c0                	or     ax,ax
    2333:	74 88                	je     0x22bd
    2335:	8b 56 fa             	mov    dx,WORD PTR [bp-0x6]
    2338:	8b 46 f8             	mov    ax,WORD PTR [bp-0x8]
    233b:	1f                   	pop    ds
    233c:	8b e5                	mov    sp,bp
    233e:	5d                   	pop    bp
    233f:	c3                   	ret
    2340:	55                   	push   bp
    2341:	8b ec                	mov    bp,sp
    2343:	83 ec 04             	sub    sp,0x4
    2346:	1e                   	push   ds
    2347:	b8 55 07             	mov    ax,0x755
    234a:	8e d8                	mov    ds,ax
    234c:	c7 46 fe 00 00       	mov    WORD PTR [bp-0x2],0x0
    2351:	c7 46 fc 00 00       	mov    WORD PTR [bp-0x4],0x0
    2356:	b8 55 07             	mov    ax,0x755
    2359:	8e c0                	mov    es,ax
    235b:	26 8b 16 8f 00       	mov    dx,WORD PTR es:0x8f
    2360:	26 a1 8d 00          	mov    ax,es:0x8d
    2364:	bb 55 07             	mov    bx,0x755
    2367:	8e c3                	mov    es,bx
    2369:	26 8b 0e 8b 00       	mov    cx,WORD PTR es:0x8b
    236e:	26 8b 1e 89 00       	mov    bx,WORD PTR es:0x89
    2373:	e8 86 e2             	call   0x5fc
    2376:	89 56 fe             	mov    WORD PTR [bp-0x2],dx
    2379:	89 46 fc             	mov    WORD PTR [bp-0x4],ax
    237c:	83 7e fe 00          	cmp    WORD PTR [bp-0x2],0x0
    2380:	72 10                	jb     0x2392
    2382:	77 06                	ja     0x238a
    2384:	83 7e fc 10          	cmp    WORD PTR [bp-0x4],0x10
    2388:	76 08                	jbe    0x2392
    238a:	83 6e fc 10          	sub    WORD PTR [bp-0x4],0x10
    238e:	83 5e fe 00          	sbb    WORD PTR [bp-0x2],0x0
    2392:	83 66 fc f0          	and    WORD PTR [bp-0x4],0xfff0
    2396:	83 66 fe ff          	and    WORD PTR [bp-0x2],0xffff
    239a:	8b 56 fe             	mov    dx,WORD PTR [bp-0x2]
    239d:	8b 46 fc             	mov    ax,WORD PTR [bp-0x4]
    23a0:	1f                   	pop    ds
    23a1:	8b e5                	mov    sp,bp
    23a3:	5d                   	pop    bp
    23a4:	cb                   	retf
    23a5:	1e                   	push   ds
    23a6:	b8 55 07             	mov    ax,0x755
    23a9:	8e d8                	mov    ds,ax
    23ab:	b8 55 07             	mov    ax,0x755
    23ae:	8e c0                	mov    es,ax
    23b0:	26 80 3e 8e 05 00    	cmp    BYTE PTR es:0x58e,0x0
    23b6:	74 13                	je     0x23cb
    23b8:	8e c0                	mov    es,ax
    23ba:	26 c6 06 8e 05 00    	mov    BYTE PTR es:0x58e,0x0
    23c0:	b8 55 07             	mov    ax,0x755
    23c3:	8e c0                	mov    es,ax
    23c5:	26 a0 8f 05          	mov    al,es:0x58f
    23c9:	eb 05                	jmp    0x23d0
    23cb:	b8 00 07             	mov    ax,0x700
    23ce:	cd 21                	int    0x21
    23d0:	b4 00                	mov    ah,0x0
    23d2:	1f                   	pop    ds
    23d3:	cb                   	retf
    23d4:	58                   	pop    ax
    23d5:	0e                   	push   cs
    23d6:	50                   	push   ax
    23d7:	56                   	push   si
    23d8:	1e                   	push   ds
    23d9:	b8 55 07             	mov    ax,0x755
    23dc:	8e d8                	mov    ds,ax
    23de:	b8 55 07             	mov    ax,0x755
    23e1:	8e c0                	mov    es,ax
    23e3:	26 80 3e 8e 05 00    	cmp    BYTE PTR es:0x58e,0x0
    23e9:	74 08                	je     0x23f3
    23eb:	0e                   	push   cs
    23ec:	e8 b6 ff             	call   0x23a5
    23ef:	8b f0                	mov    si,ax
    23f1:	eb 0d                	jmp    0x2400
    23f3:	0e                   	push   cs
    23f4:	e8 ae ff             	call   0x23a5
    23f7:	8b f0                	mov    si,ax
    23f9:	50                   	push   ax
    23fa:	90                   	nop
    23fb:	0e                   	push   cs
    23fc:	e8 5d 02             	call   0x265c
    23ff:	59                   	pop    cx
    2400:	8b c6                	mov    ax,si
    2402:	1f                   	pop    ds
    2403:	5e                   	pop    si
    2404:	cb                   	retf
    2405:	58                   	pop    ax
    2406:	0e                   	push   cs
    2407:	50                   	push   ax
    2408:	55                   	push   bp
    2409:	8b ec                	mov    bp,sp
    240b:	1e                   	push   ds
    240c:	b8 55 07             	mov    ax,0x755
    240f:	8e d8                	mov    ds,ax
    2411:	b8 55 07             	mov    ax,0x755
    2414:	8e c0                	mov    es,ax
    2416:	26 80 3e 8e 05 00    	cmp    BYTE PTR es:0x58e,0x0
    241c:	74 05                	je     0x2423
    241e:	b8 ff ff             	mov    ax,0xffff
    2421:	eb 20                	jmp    0x2443
    2423:	b8 55 07             	mov    ax,0x755
    2426:	8e c0                	mov    es,ax
    2428:	26 c6 06 8e 05 01    	mov    BYTE PTR es:0x58e,0x1
    242e:	b8 55 07             	mov    ax,0x755
    2431:	8a 56 06             	mov    dl,BYTE PTR [bp+0x6]
    2434:	8e c0                	mov    es,ax
    2436:	26 88 16 8f 05       	mov    BYTE PTR es:0x58f,dl
    243b:	8e c0                	mov    es,ax
    243d:	26 a0 8f 05          	mov    al,es:0x58f
    2441:	b4 00                	mov    ah,0x0
    2443:	1f                   	pop    ds
    2444:	5d                   	pop    bp
    2445:	cb                   	retf
    2446:	55                   	push   bp
    2447:	8b ec                	mov    bp,sp
    2449:	83 ec 02             	sub    sp,0x2
    244c:	1e                   	push   ds
    244d:	b8 55 07             	mov    ax,0x755
    2450:	8e d8                	mov    ds,ax
    2452:	8a 4e 08             	mov    cl,BYTE PTR [bp+0x8]
    2455:	80 c1 ff             	add    cl,0xff
    2458:	b8 55 07             	mov    ax,0x755
    245b:	8e c0                	mov    es,ax
    245d:	26 02 0e 3f 05       	add    cl,BYTE PTR es:0x53f
    2462:	8a 46 06             	mov    al,BYTE PTR [bp+0x6]
    2465:	04 ff                	add    al,0xff
    2467:	88 46 ff             	mov    BYTE PTR [bp-0x1],al
    246a:	b8 55 07             	mov    ax,0x755
    246d:	8e c0                	mov    es,ax
    246f:	26 a0 3e 05          	mov    al,es:0x53e
    2473:	00 46 ff             	add    BYTE PTR [bp-0x1],al
    2476:	b8 55 07             	mov    ax,0x755
    2479:	8e c0                	mov    es,ax
    247b:	26 38 0e 3f 05       	cmp    BYTE PTR es:0x53f,cl
    2480:	77 2e                	ja     0x24b0
    2482:	8e c0                	mov    es,ax
    2484:	26 38 0e 41 05       	cmp    BYTE PTR es:0x541,cl
    2489:	72 25                	jb     0x24b0
    248b:	8e c0                	mov    es,ax
    248d:	26 a0 3e 05          	mov    al,es:0x53e
    2491:	3a 46 ff             	cmp    al,BYTE PTR [bp-0x1]
    2494:	77 1a                	ja     0x24b0
    2496:	b8 55 07             	mov    ax,0x755
    2499:	8e c0                	mov    es,ax
    249b:	26 a0 40 05          	mov    al,es:0x540
    249f:	3a 46 ff             	cmp    al,BYTE PTR [bp-0x1]
    24a2:	72 0c                	jb     0x24b0
    24a4:	8a 56 ff             	mov    dl,BYTE PTR [bp-0x1]
    24a7:	8a f1                	mov    dh,cl
    24a9:	b4 02                	mov    ah,0x2
    24ab:	b7 00                	mov    bh,0x0
    24ad:	e8 af f5             	call   0x1a5f
    24b0:	1f                   	pop    ds
    24b1:	8b e5                	mov    sp,bp
    24b3:	5d                   	pop    bp
    24b4:	cb                   	retf
    24b5:	55                   	push   bp
    24b6:	8b ec                	mov    bp,sp
    24b8:	83 ec 02             	sub    sp,0x2
    24bb:	56                   	push   si
    24bc:	57                   	push   di
    24bd:	1e                   	push   ds
    24be:	b8 55 07             	mov    ax,0x755
    24c1:	8e d8                	mov    ds,ax
    24c3:	8b 7e 06             	mov    di,WORD PTR [bp+0x6]
    24c6:	8b 76 08             	mov    si,WORD PTR [bp+0x8]
    24c9:	57                   	push   di
    24ca:	56                   	push   si
    24cb:	ff 76 0a             	push   WORD PTR [bp+0xa]
    24ce:	ff 76 0c             	push   WORD PTR [bp+0xc]
    24d1:	e8 84 03             	call   0x2858
    24d4:	0b c0                	or     ax,ax
    24d6:	75 04                	jne    0x24dc
    24d8:	33 c0                	xor    ax,ax
    24da:	eb 2f                	jmp    0x250b
    24dc:	8b 46 0a             	mov    ax,WORD PTR [bp+0xa]
    24df:	2b c7                	sub    ax,di
    24e1:	40                   	inc    ax
    24e2:	89 46 fe             	mov    WORD PTR [bp-0x2],ax
    24e5:	eb 1c                	jmp    0x2503
    24e7:	ff 76 10             	push   WORD PTR [bp+0x10]
    24ea:	ff 76 0e             	push   WORD PTR [bp+0xe]
    24ed:	57                   	push   di
    24ee:	56                   	push   si
    24ef:	e8 3b f1             	call   0x162d
    24f2:	52                   	push   dx
    24f3:	50                   	push   ax
    24f4:	ff 76 fe             	push   WORD PTR [bp-0x2]
    24f7:	e8 0f 03             	call   0x2809
    24fa:	8b 46 fe             	mov    ax,WORD PTR [bp-0x2]
    24fd:	d1 e0                	shl    ax,1
    24ff:	01 46 0e             	add    WORD PTR [bp+0xe],ax
    2502:	46                   	inc    si
    2503:	3b 76 0c             	cmp    si,WORD PTR [bp+0xc]
    2506:	7e df                	jle    0x24e7
    2508:	b8 01 00             	mov    ax,0x1
    250b:	1f                   	pop    ds
    250c:	5f                   	pop    di
    250d:	5e                   	pop    si
    250e:	8b e5                	mov    sp,bp
    2510:	5d                   	pop    bp
    2511:	cb                   	retf
    2512:	55                   	push   bp
    2513:	8b ec                	mov    bp,sp
    2515:	83 ec 02             	sub    sp,0x2
    2518:	56                   	push   si
    2519:	57                   	push   di
    251a:	1e                   	push   ds
    251b:	b8 55 07             	mov    ax,0x755
    251e:	8e d8                	mov    ds,ax
    2520:	8b 7e 06             	mov    di,WORD PTR [bp+0x6]
    2523:	8b 76 08             	mov    si,WORD PTR [bp+0x8]
    2526:	57                   	push   di
    2527:	56                   	push   si
    2528:	ff 76 0a             	push   WORD PTR [bp+0xa]
    252b:	ff 76 0c             	push   WORD PTR [bp+0xc]
    252e:	e8 27 03             	call   0x2858
    2531:	0b c0                	or     ax,ax
    2533:	75 04                	jne    0x2539
    2535:	33 c0                	xor    ax,ax
    2537:	eb 2f                	jmp    0x2568
    2539:	8b 46 0a             	mov    ax,WORD PTR [bp+0xa]
    253c:	2b c7                	sub    ax,di
    253e:	40                   	inc    ax
    253f:	89 46 fe             	mov    WORD PTR [bp-0x2],ax
    2542:	eb 1c                	jmp    0x2560
    2544:	57                   	push   di
    2545:	56                   	push   si
    2546:	e8 e4 f0             	call   0x162d
    2549:	52                   	push   dx
    254a:	50                   	push   ax
    254b:	ff 76 10             	push   WORD PTR [bp+0x10]
    254e:	ff 76 0e             	push   WORD PTR [bp+0xe]
    2551:	ff 76 fe             	push   WORD PTR [bp-0x2]
    2554:	e8 b2 02             	call   0x2809
    2557:	8b 46 fe             	mov    ax,WORD PTR [bp-0x2]
    255a:	d1 e0                	shl    ax,1
    255c:	01 46 0e             	add    WORD PTR [bp+0xe],ax
    255f:	46                   	inc    si
    2560:	3b 76 0c             	cmp    si,WORD PTR [bp+0xc]
    2563:	7e df                	jle    0x2544
    2565:	b8 01 00             	mov    ax,0x1
    2568:	1f                   	pop    ds
    2569:	5f                   	pop    di
    256a:	5e                   	pop    si
    256b:	8b e5                	mov    sp,bp
    256d:	5d                   	pop    bp
    256e:	cb                   	retf
    256f:	55                   	push   bp
    2570:	8b ec                	mov    bp,sp
    2572:	1e                   	push   ds
    2573:	b8 55 07             	mov    ax,0x755
    2576:	8e d8                	mov    ds,ax
    2578:	1e                   	push   ds
    2579:	c5 56 0a             	lds    dx,DWORD PTR [bp+0xa]
    257c:	b4 44                	mov    ah,0x44
    257e:	8a 46 08             	mov    al,BYTE PTR [bp+0x8]
    2581:	8b 5e 06             	mov    bx,WORD PTR [bp+0x6]
    2584:	8b 4e 0e             	mov    cx,WORD PTR [bp+0xe]
    2587:	cd 21                	int    0x21
    2589:	1f                   	pop    ds
    258a:	72 0c                	jb     0x2598
    258c:	83 7e 08 00          	cmp    WORD PTR [bp+0x8],0x0
    2590:	75 04                	jne    0x2596
    2592:	8b c2                	mov    ax,dx
    2594:	eb 06                	jmp    0x259c
    2596:	eb 04                	jmp    0x259c
    2598:	50                   	push   ax
    2599:	e8 88 e0             	call   0x624
    259c:	1f                   	pop    ds
    259d:	5d                   	pop    bp
    259e:	cb                   	retf
    259f:	1e                   	push   ds
    25a0:	b8 55 07             	mov    ax,0x755
    25a3:	8e d8                	mov    ds,ax
    25a5:	80 3e 8e 05 00       	cmp    BYTE PTR ds:0x58e,0x0
    25aa:	74 05                	je     0x25b1
    25ac:	b8 01 00             	mov    ax,0x1
    25af:	eb 05                	jmp    0x25b6
    25b1:	b4 0b                	mov    ah,0xb
    25b3:	cd 21                	int    0x21
    25b5:	98                   	cbw
    25b6:	1f                   	pop    ds
    25b7:	cb                   	retf
    25b8:	55                   	push   bp
    25b9:	8b ec                	mov    bp,sp
    25bb:	83 ec 04             	sub    sp,0x4
    25be:	56                   	push   si
    25bf:	57                   	push   di
    25c0:	1e                   	push   ds
    25c1:	b8 55 07             	mov    ax,0x755
    25c4:	8e d8                	mov    ds,ax
    25c6:	8b 76 08             	mov    si,WORD PTR [bp+0x8]
    25c9:	8b 7e 0c             	mov    di,WORD PTR [bp+0xc]
    25cc:	ff 76 06             	push   WORD PTR [bp+0x6]
    25cf:	56                   	push   si
    25d0:	ff 76 0a             	push   WORD PTR [bp+0xa]
    25d3:	57                   	push   di
    25d4:	e8 81 02             	call   0x2858
    25d7:	0b c0                	or     ax,ax
    25d9:	74 23                	je     0x25fe
    25db:	ff 76 0e             	push   WORD PTR [bp+0xe]
    25de:	ff 76 10             	push   WORD PTR [bp+0x10]
    25e1:	8b 46 0a             	mov    ax,WORD PTR [bp+0xa]
    25e4:	2b 46 06             	sub    ax,WORD PTR [bp+0x6]
    25e7:	8b 56 0e             	mov    dx,WORD PTR [bp+0xe]
    25ea:	03 d0                	add    dx,ax
    25ec:	52                   	push   dx
    25ed:	8b c7                	mov    ax,di
    25ef:	2b c6                	sub    ax,si
    25f1:	8b 56 10             	mov    dx,WORD PTR [bp+0x10]
    25f4:	03 d0                	add    dx,ax
    25f6:	52                   	push   dx
    25f7:	e8 5e 02             	call   0x2858
    25fa:	0b c0                	or     ax,ax
    25fc:	75 04                	jne    0x2602
    25fe:	33 c0                	xor    ax,ax
    2600:	eb 53                	jmp    0x2655
    2602:	8b d6                	mov    dx,si
    2604:	89 7e fe             	mov    WORD PTR [bp-0x2],di
    2607:	c7 46 fc 01 00       	mov    WORD PTR [bp-0x4],0x1
    260c:	3b 76 10             	cmp    si,WORD PTR [bp+0x10]
    260f:	7d 0a                	jge    0x261b
    2611:	8b d7                	mov    dx,di
    2613:	89 76 fe             	mov    WORD PTR [bp-0x2],si
    2616:	c7 46 fc ff ff       	mov    WORD PTR [bp-0x4],0xffff
    261b:	8b fa                	mov    di,dx
    261d:	eb 29                	jmp    0x2648
    261f:	ff 76 0e             	push   WORD PTR [bp+0xe]
    2622:	8b c7                	mov    ax,di
    2624:	2b c6                	sub    ax,si
    2626:	8b 56 10             	mov    dx,WORD PTR [bp+0x10]
    2629:	03 d0                	add    dx,ax
    262b:	52                   	push   dx
    262c:	e8 fe ef             	call   0x162d
    262f:	52                   	push   dx
    2630:	50                   	push   ax
    2631:	ff 76 06             	push   WORD PTR [bp+0x6]
    2634:	57                   	push   di
    2635:	e8 f5 ef             	call   0x162d
    2638:	52                   	push   dx
    2639:	50                   	push   ax
    263a:	8b 46 0a             	mov    ax,WORD PTR [bp+0xa]
    263d:	2b 46 06             	sub    ax,WORD PTR [bp+0x6]
    2640:	40                   	inc    ax
    2641:	50                   	push   ax
    2642:	e8 c4 01             	call   0x2809
    2645:	03 7e fc             	add    di,WORD PTR [bp-0x4]
    2648:	8b 46 fe             	mov    ax,WORD PTR [bp-0x2]
    264b:	03 46 fc             	add    ax,WORD PTR [bp-0x4]
    264e:	3b c7                	cmp    ax,di
    2650:	75 cd                	jne    0x261f
    2652:	b8 01 00             	mov    ax,0x1
    2655:	1f                   	pop    ds
    2656:	5f                   	pop    di
    2657:	5e                   	pop    si
    2658:	8b e5                	mov    sp,bp
    265a:	5d                   	pop    bp
    265b:	cb                   	retf
    265c:	55                   	push   bp
    265d:	8b ec                	mov    bp,sp
    265f:	1e                   	push   ds
    2660:	b8 55 07             	mov    ax,0x755
    2663:	8e d8                	mov    ds,ax
    2665:	16                   	push   ss
    2666:	8d 46 06             	lea    ax,[bp+0x6]
    2669:	50                   	push   ax
    266a:	b8 01 00             	mov    ax,0x1
    266d:	50                   	push   ax
    266e:	33 c0                	xor    ax,ax
    2670:	33 d2                	xor    dx,dx
    2672:	50                   	push   ax
    2673:	52                   	push   dx
    2674:	e8 c1 f1             	call   0x1838
    2677:	1f                   	pop    ds
    2678:	5d                   	pop    bp
    2679:	cb                   	retf
    267a:	2e 8e 06 84 02       	mov    es,WORD PTR cs:0x284
    267f:	26 ff 26 a8 05       	jmp    WORD PTR es:0x5a8
    2684:	2e 8e 06 84 02       	mov    es,WORD PTR cs:0x284
    2689:	26 ff 26 aa 05       	jmp    WORD PTR es:0x5aa
    268e:	2e 8e 06 84 02       	mov    es,WORD PTR cs:0x284
    2693:	26 ff 26 ac 05       	jmp    WORD PTR es:0x5ac
    2698:	2e 8e 06 84 02       	mov    es,WORD PTR cs:0x284
    269d:	26 ff 26 ae 05       	jmp    WORD PTR es:0x5ae
    26a2:	55                   	push   bp
    26a3:	8b ec                	mov    bp,sp
    26a5:	83 ec 02             	sub    sp,0x2
    26a8:	1e                   	push   ds
    26a9:	b8 55 07             	mov    ax,0x755
    26ac:	8e d8                	mov    ds,ax
    26ae:	8b 46 04             	mov    ax,WORD PTR [bp+0x4]
    26b1:	d1 e8                	shr    ax,1
    26b3:	8b c8                	mov    cx,ax
    26b5:	b8 55 07             	mov    ax,0x755
    26b8:	8e c0                	mov    es,ax
    26ba:	26 a0 46 05          	mov    al,es:0x546
    26be:	b4 00                	mov    ah,0x0
    26c0:	50                   	push   ax
    26c1:	8b c1                	mov    ax,cx
    26c3:	33 d2                	xor    dx,dx
    26c5:	5b                   	pop    bx
    26c6:	f7 f3                	div    bx
    26c8:	8a d8                	mov    bl,al
    26ca:	b4 00                	mov    ah,0x0
    26cc:	ba 55 07             	mov    dx,0x755
    26cf:	8e c2                	mov    es,dx
    26d1:	26 8a 16 46 05       	mov    dl,BYTE PTR es:0x546
    26d6:	b6 00                	mov    dh,0x0
    26d8:	f7 ea                	imul   dx
    26da:	8a d1                	mov    dl,cl
    26dc:	2a d0                	sub    dl,al
    26de:	88 56 ff             	mov    BYTE PTR [bp-0x1],dl
    26e1:	8a e3                	mov    ah,bl
    26e3:	8a 46 ff             	mov    al,BYTE PTR [bp-0x1]
    26e6:	1f                   	pop    ds
    26e7:	8b e5                	mov    sp,bp
    26e9:	5d                   	pop    bp
    26ea:	c2 04 00             	ret    0x4
    26ed:	55                   	push   bp
    26ee:	8b ec                	mov    bp,sp
    26f0:	1e                   	push   ds
    26f1:	b8 55 07             	mov    ax,0x755
    26f4:	8e d8                	mov    ds,ax
    26f6:	c4 5e 08             	les    bx,DWORD PTR [bp+0x8]
    26f9:	26 8b 17             	mov    dx,WORD PTR es:[bx]
    26fc:	c4 5e 04             	les    bx,DWORD PTR [bp+0x4]
    26ff:	26 3b 17             	cmp    dx,WORD PTR es:[bx]
    2702:	74 0d                	je     0x2711
    2704:	b7 00                	mov    bh,0x0
    2706:	b4 02                	mov    ah,0x2
    2708:	e8 54 f3             	call   0x1a5f
    270b:	c4 5e 04             	les    bx,DWORD PTR [bp+0x4]
    270e:	26 89 17             	mov    WORD PTR es:[bx],dx
    2711:	fe c2                	inc    dl
    2713:	b8 55 07             	mov    ax,0x755
    2716:	8e c0                	mov    es,ax
    2718:	26 3a 16 46 05       	cmp    dl,BYTE PTR es:0x546
    271d:	72 04                	jb     0x2723
    271f:	fe c6                	inc    dh
    2721:	b2 00                	mov    dl,0x0
    2723:	c4 5e 08             	les    bx,DWORD PTR [bp+0x8]
    2726:	26 89 17             	mov    WORD PTR es:[bx],dx
    2729:	1f                   	pop    ds
    272a:	5d                   	pop    bp
    272b:	c2 08 00             	ret    0x8
    272e:	55                   	push   bp
    272f:	8b ec                	mov    bp,sp
    2731:	83 ec 0c             	sub    sp,0xc
    2734:	56                   	push   si
    2735:	57                   	push   di
    2736:	1e                   	push   ds
    2737:	b8 55 07             	mov    ax,0x755
    273a:	8e d8                	mov    ds,ax
    273c:	8b 7e 04             	mov    di,WORD PTR [bp+0x4]
    273f:	e8 19 05             	call   0x2c5b
    2742:	89 46 f8             	mov    WORD PTR [bp-0x8],ax
    2745:	89 46 fa             	mov    WORD PTR [bp-0x6],ax
    2748:	b8 55 07             	mov    ax,0x755
    274b:	8e c0                	mov    es,ax
    274d:	26 a1 4b 05          	mov    ax,es:0x54b
    2751:	3b 46 0c             	cmp    ax,WORD PTR [bp+0xc]
    2754:	75 05                	jne    0x275b
    2756:	b8 01 00             	mov    ax,0x1
    2759:	eb 02                	jmp    0x275d
    275b:	33 c0                	xor    ax,ax
    275d:	89 46 f6             	mov    WORD PTR [bp-0xa],ax
    2760:	0b c0                	or     ax,ax
    2762:	74 0c                	je     0x2770
    2764:	ff 76 0c             	push   WORD PTR [bp+0xc]
    2767:	ff 76 0a             	push   WORD PTR [bp+0xa]
    276a:	e8 35 ff             	call   0x26a2
    276d:	89 46 fe             	mov    WORD PTR [bp-0x2],ax
    2770:	b8 55 07             	mov    ax,0x755
    2773:	8e c0                	mov    es,ax
    2775:	26 a1 4b 05          	mov    ax,es:0x54b
    2779:	3b 46 08             	cmp    ax,WORD PTR [bp+0x8]
    277c:	75 05                	jne    0x2783
    277e:	b8 01 00             	mov    ax,0x1
    2781:	eb 02                	jmp    0x2785
    2783:	33 c0                	xor    ax,ax
    2785:	89 46 f4             	mov    WORD PTR [bp-0xc],ax
    2788:	0b c0                	or     ax,ax
    278a:	74 63                	je     0x27ef
    278c:	ff 76 08             	push   WORD PTR [bp+0x8]
    278f:	ff 76 06             	push   WORD PTR [bp+0x6]
    2792:	e8 0d ff             	call   0x26a2
    2795:	89 46 fc             	mov    WORD PTR [bp-0x4],ax
    2798:	eb 55                	jmp    0x27ef
    279a:	83 7e f4 00          	cmp    WORD PTR [bp-0xc],0x0
    279e:	74 18                	je     0x27b8
    27a0:	16                   	push   ss
    27a1:	8d 46 fc             	lea    ax,[bp-0x4]
    27a4:	50                   	push   ax
    27a5:	16                   	push   ss
    27a6:	8d 46 fa             	lea    ax,[bp-0x6]
    27a9:	50                   	push   ax
    27aa:	e8 40 ff             	call   0x26ed
    27ad:	b7 00                	mov    bh,0x0
    27af:	b4 08                	mov    ah,0x8
    27b1:	e8 ab f2             	call   0x1a5f
    27b4:	8b f0                	mov    si,ax
    27b6:	eb 0a                	jmp    0x27c2
    27b8:	c4 5e 06             	les    bx,DWORD PTR [bp+0x6]
    27bb:	26 8b 37             	mov    si,WORD PTR es:[bx]
    27be:	83 46 06 02          	add    WORD PTR [bp+0x6],0x2
    27c2:	83 7e f6 00          	cmp    WORD PTR [bp-0xa],0x0
    27c6:	74 1d                	je     0x27e5
    27c8:	16                   	push   ss
    27c9:	8d 46 fe             	lea    ax,[bp-0x2]
    27cc:	50                   	push   ax
    27cd:	16                   	push   ss
    27ce:	8d 46 fa             	lea    ax,[bp-0x6]
    27d1:	50                   	push   ax
    27d2:	e8 18 ff             	call   0x26ed
    27d5:	8b c6                	mov    ax,si
    27d7:	8a dc                	mov    bl,ah
    27d9:	b9 01 00             	mov    cx,0x1
    27dc:	b7 00                	mov    bh,0x0
    27de:	b4 09                	mov    ah,0x9
    27e0:	e8 7c f2             	call   0x1a5f
    27e3:	eb 0a                	jmp    0x27ef
    27e5:	c4 5e 0a             	les    bx,DWORD PTR [bp+0xa]
    27e8:	26 89 37             	mov    WORD PTR es:[bx],si
    27eb:	83 46 0a 02          	add    WORD PTR [bp+0xa],0x2
    27ef:	8b c7                	mov    ax,di
    27f1:	4f                   	dec    di
    27f2:	0b c0                	or     ax,ax
    27f4:	75 a4                	jne    0x279a
    27f6:	8b 56 f8             	mov    dx,WORD PTR [bp-0x8]
    27f9:	b7 00                	mov    bh,0x0
    27fb:	b4 02                	mov    ah,0x2
    27fd:	e8 5f f2             	call   0x1a5f
    2800:	1f                   	pop    ds
    2801:	5f                   	pop    di
    2802:	5e                   	pop    si
    2803:	8b e5                	mov    sp,bp
    2805:	5d                   	pop    bp
    2806:	c2 0a 00             	ret    0xa
    2809:	55                   	push   bp
    280a:	8b ec                	mov    bp,sp
    280c:	1e                   	push   ds
    280d:	b8 55 07             	mov    ax,0x755
    2810:	8e d8                	mov    ds,ax
    2812:	8b 56 04             	mov    dx,WORD PTR [bp+0x4]
    2815:	b8 55 07             	mov    ax,0x755
    2818:	8e c0                	mov    es,ax
    281a:	26 a0 47 05          	mov    al,es:0x547
    281e:	b4 00                	mov    ah,0x0
    2820:	0b c0                	or     ax,ax
    2822:	75 1f                	jne    0x2843
    2824:	b8 55 07             	mov    ax,0x755
    2827:	8e c0                	mov    es,ax
    2829:	26 83 3e 4d 05 00    	cmp    WORD PTR es:0x54d,0x0
    282f:	74 12                	je     0x2843
    2831:	ff 76 0c             	push   WORD PTR [bp+0xc]
    2834:	ff 76 0a             	push   WORD PTR [bp+0xa]
    2837:	ff 76 08             	push   WORD PTR [bp+0x8]
    283a:	ff 76 06             	push   WORD PTR [bp+0x6]
    283d:	52                   	push   dx
    283e:	e8 2a ee             	call   0x166b
    2841:	eb 10                	jmp    0x2853
    2843:	ff 76 0c             	push   WORD PTR [bp+0xc]
    2846:	ff 76 0a             	push   WORD PTR [bp+0xa]
    2849:	ff 76 08             	push   WORD PTR [bp+0x8]
    284c:	ff 76 06             	push   WORD PTR [bp+0x6]
    284f:	52                   	push   dx
    2850:	e8 db fe             	call   0x272e
    2853:	1f                   	pop    ds
    2854:	5d                   	pop    bp
    2855:	c2 0a 00             	ret    0xa
    2858:	55                   	push   bp
    2859:	8b ec                	mov    bp,sp
    285b:	56                   	push   si
    285c:	57                   	push   di
    285d:	1e                   	push   ds
    285e:	b8 55 07             	mov    ax,0x755
    2861:	8e d8                	mov    ds,ax
    2863:	8b 5e 0a             	mov    bx,WORD PTR [bp+0xa]
    2866:	8b 76 08             	mov    si,WORD PTR [bp+0x8]
    2869:	8b 7e 06             	mov    di,WORD PTR [bp+0x6]
    286c:	b8 55 07             	mov    ax,0x755
    286f:	8e c0                	mov    es,ax
    2871:	26 a0 46 05          	mov    al,es:0x546
    2875:	b4 00                	mov    ah,0x0
    2877:	8b c8                	mov    cx,ax
    2879:	b8 55 07             	mov    ax,0x755
    287c:	8e c0                	mov    es,ax
    287e:	26 a0 45 05          	mov    al,es:0x545
    2882:	b4 00                	mov    ah,0x0
    2884:	8b d0                	mov    dx,ax
    2886:	3b d9                	cmp    bx,cx
    2888:	77 2d                	ja     0x28b7
    288a:	3b f9                	cmp    di,cx
    288c:	77 29                	ja     0x28b7
    288e:	3b df                	cmp    bx,di
    2890:	7f 25                	jg     0x28b7
    2892:	3b f2                	cmp    si,dx
    2894:	77 21                	ja     0x28b7
    2896:	39 56 04             	cmp    WORD PTR [bp+0x4],dx
    2899:	77 1c                	ja     0x28b7
    289b:	3b 76 04             	cmp    si,WORD PTR [bp+0x4]
    289e:	7f 17                	jg     0x28b7
    28a0:	0b db                	or     bx,bx
    28a2:	7e 13                	jle    0x28b7
    28a4:	0b ff                	or     di,di
    28a6:	7e 0f                	jle    0x28b7
    28a8:	0b f6                	or     si,si
    28aa:	7e 0b                	jle    0x28b7
    28ac:	83 7e 04 00          	cmp    WORD PTR [bp+0x4],0x0
    28b0:	7e 05                	jle    0x28b7
    28b2:	b8 01 00             	mov    ax,0x1
    28b5:	eb 02                	jmp    0x28b9
    28b7:	33 c0                	xor    ax,ax
    28b9:	1f                   	pop    ds
    28ba:	5f                   	pop    di
    28bb:	5e                   	pop    si
    28bc:	5d                   	pop    bp
    28bd:	c2 08 00             	ret    0x8
    28c0:	55                   	push   bp
    28c1:	8b ec                	mov    bp,sp
    28c3:	1e                   	push   ds
    28c4:	b8 55 07             	mov    ax,0x755
    28c7:	8e d8                	mov    ds,ax
    28c9:	8b 56 06             	mov    dx,WORD PTR [bp+0x6]
    28cc:	b8 55 07             	mov    ax,0x755
    28cf:	8e c0                	mov    es,ax
    28d1:	26 8a 2e 42 05       	mov    ch,BYTE PTR es:0x542
    28d6:	b1 20                	mov    cl,0x20
    28d8:	eb 0b                	jmp    0x28e5
    28da:	c4 5e 08             	les    bx,DWORD PTR [bp+0x8]
    28dd:	26 89 0f             	mov    WORD PTR es:[bx],cx
    28e0:	83 46 08 02          	add    WORD PTR [bp+0x8],0x2
    28e4:	42                   	inc    dx
    28e5:	3b 56 04             	cmp    dx,WORD PTR [bp+0x4]
    28e8:	7e f0                	jle    0x28da
    28ea:	1f                   	pop    ds
    28eb:	5d                   	pop    bp
    28ec:	c2 08 00             	ret    0x8
    28ef:	55                   	push   bp
    28f0:	8b ec                	mov    bp,sp
    28f2:	81 ec a0 00          	sub    sp,0xa0
    28f6:	1e                   	push   ds
    28f7:	b8 55 07             	mov    ax,0x755
    28fa:	8e d8                	mov    ds,ax
    28fc:	b8 55 07             	mov    ax,0x755
    28ff:	8e c0                	mov    es,ax
    2901:	26 a0 47 05          	mov    al,es:0x547
    2905:	b4 00                	mov    ah,0x0
    2907:	0b c0                	or     ax,ax
    2909:	74 03                	je     0x290e
    290b:	e9 40 01             	jmp    0x2a4e
    290e:	b8 55 07             	mov    ax,0x755
    2911:	8e c0                	mov    es,ax
    2913:	26 83 3e 4d 05 00    	cmp    WORD PTR es:0x54d,0x0
    2919:	75 03                	jne    0x291e
    291b:	e9 30 01             	jmp    0x2a4e
    291e:	80 7e 04 01          	cmp    BYTE PTR [bp+0x4],0x1
    2922:	74 03                	je     0x2927
    2924:	e9 27 01             	jmp    0x2a4e
    2927:	fe 46 0c             	inc    BYTE PTR [bp+0xc]
    292a:	fe 46 0a             	inc    BYTE PTR [bp+0xa]
    292d:	fe 46 08             	inc    BYTE PTR [bp+0x8]
    2930:	fe 46 06             	inc    BYTE PTR [bp+0x6]
    2933:	80 7e 0e 06          	cmp    BYTE PTR [bp+0xe],0x6
    2937:	74 03                	je     0x293c
    2939:	e9 91 00             	jmp    0x29cd
    293c:	8a 46 0a             	mov    al,BYTE PTR [bp+0xa]
    293f:	b4 00                	mov    ah,0x0
    2941:	50                   	push   ax
    2942:	8a 46 0c             	mov    al,BYTE PTR [bp+0xc]
    2945:	b4 00                	mov    ah,0x0
    2947:	50                   	push   ax
    2948:	8a 46 06             	mov    al,BYTE PTR [bp+0x6]
    294b:	b4 00                	mov    ah,0x0
    294d:	50                   	push   ax
    294e:	8a 46 08             	mov    al,BYTE PTR [bp+0x8]
    2951:	b4 00                	mov    ah,0x0
    2953:	50                   	push   ax
    2954:	8a 46 0a             	mov    al,BYTE PTR [bp+0xa]
    2957:	b4 00                	mov    ah,0x0
    2959:	40                   	inc    ax
    295a:	50                   	push   ax
    295b:	8a 46 0c             	mov    al,BYTE PTR [bp+0xc]
    295e:	b4 00                	mov    ah,0x0
    2960:	50                   	push   ax
    2961:	90                   	nop
    2962:	0e                   	push   cs
    2963:	e8 52 fc             	call   0x25b8
    2966:	83 c4 0c             	add    sp,0xc
    2969:	16                   	push   ss
    296a:	8d 86 60 ff          	lea    ax,[bp-0xa0]
    296e:	50                   	push   ax
    296f:	8a 46 06             	mov    al,BYTE PTR [bp+0x6]
    2972:	b4 00                	mov    ah,0x0
    2974:	50                   	push   ax
    2975:	8a 46 0c             	mov    al,BYTE PTR [bp+0xc]
    2978:	b4 00                	mov    ah,0x0
    297a:	50                   	push   ax
    297b:	8a 46 06             	mov    al,BYTE PTR [bp+0x6]
    297e:	b4 00                	mov    ah,0x0
    2980:	50                   	push   ax
    2981:	8a 46 0c             	mov    al,BYTE PTR [bp+0xc]
    2984:	b4 00                	mov    ah,0x0
    2986:	50                   	push   ax
    2987:	90                   	nop
    2988:	0e                   	push   cs
    2989:	e8 29 fb             	call   0x24b5
    298c:	83 c4 0c             	add    sp,0xc
    298f:	16                   	push   ss
    2990:	8d 86 60 ff          	lea    ax,[bp-0xa0]
    2994:	50                   	push   ax
    2995:	8a 46 0c             	mov    al,BYTE PTR [bp+0xc]
    2998:	b4 00                	mov    ah,0x0
    299a:	50                   	push   ax
    299b:	8a 46 08             	mov    al,BYTE PTR [bp+0x8]
    299e:	b4 00                	mov    ah,0x0
    29a0:	50                   	push   ax
    29a1:	e8 1c ff             	call   0x28c0
    29a4:	16                   	push   ss
    29a5:	8d 86 60 ff          	lea    ax,[bp-0xa0]
    29a9:	50                   	push   ax
    29aa:	8a 46 06             	mov    al,BYTE PTR [bp+0x6]
    29ad:	b4 00                	mov    ah,0x0
    29af:	50                   	push   ax
    29b0:	8a 46 08             	mov    al,BYTE PTR [bp+0x8]
    29b3:	b4 00                	mov    ah,0x0
    29b5:	50                   	push   ax
    29b6:	8a 46 06             	mov    al,BYTE PTR [bp+0x6]
    29b9:	b4 00                	mov    ah,0x0
    29bb:	50                   	push   ax
    29bc:	8a 46 0c             	mov    al,BYTE PTR [bp+0xc]
    29bf:	b4 00                	mov    ah,0x0
    29c1:	50                   	push   ax
    29c2:	90                   	nop
    29c3:	0e                   	push   cs
    29c4:	e8 4b fb             	call   0x2512
    29c7:	83 c4 0c             	add    sp,0xc
    29ca:	e9 a0 00             	jmp    0x2a6d
    29cd:	8a 46 0a             	mov    al,BYTE PTR [bp+0xa]
    29d0:	b4 00                	mov    ah,0x0
    29d2:	40                   	inc    ax
    29d3:	50                   	push   ax
    29d4:	8a 46 0c             	mov    al,BYTE PTR [bp+0xc]
    29d7:	b4 00                	mov    ah,0x0
    29d9:	50                   	push   ax
    29da:	8a 46 06             	mov    al,BYTE PTR [bp+0x6]
    29dd:	b4 00                	mov    ah,0x0
    29df:	48                   	dec    ax
    29e0:	50                   	push   ax
    29e1:	8a 46 08             	mov    al,BYTE PTR [bp+0x8]
    29e4:	b4 00                	mov    ah,0x0
    29e6:	50                   	push   ax
    29e7:	8a 46 0a             	mov    al,BYTE PTR [bp+0xa]
    29ea:	b4 00                	mov    ah,0x0
    29ec:	50                   	push   ax
    29ed:	8a 46 0c             	mov    al,BYTE PTR [bp+0xc]
    29f0:	b4 00                	mov    ah,0x0
    29f2:	50                   	push   ax
    29f3:	90                   	nop
    29f4:	0e                   	push   cs
    29f5:	e8 c0 fb             	call   0x25b8
    29f8:	83 c4 0c             	add    sp,0xc
    29fb:	16                   	push   ss
    29fc:	8d 86 60 ff          	lea    ax,[bp-0xa0]
    2a00:	50                   	push   ax
    2a01:	8a 46 0a             	mov    al,BYTE PTR [bp+0xa]
    2a04:	b4 00                	mov    ah,0x0
    2a06:	50                   	push   ax
    2a07:	8a 46 0c             	mov    al,BYTE PTR [bp+0xc]
    2a0a:	b4 00                	mov    ah,0x0
    2a0c:	50                   	push   ax
    2a0d:	8a 46 0a             	mov    al,BYTE PTR [bp+0xa]
    2a10:	b4 00                	mov    ah,0x0
    2a12:	50                   	push   ax
    2a13:	8a 46 0c             	mov    al,BYTE PTR [bp+0xc]
    2a16:	b4 00                	mov    ah,0x0
    2a18:	50                   	push   ax
    2a19:	90                   	nop
    2a1a:	0e                   	push   cs
    2a1b:	e8 97 fa             	call   0x24b5
    2a1e:	83 c4 0c             	add    sp,0xc
    2a21:	16                   	push   ss
    2a22:	8d 86 60 ff          	lea    ax,[bp-0xa0]
    2a26:	50                   	push   ax
    2a27:	8a 46 0c             	mov    al,BYTE PTR [bp+0xc]
    2a2a:	b4 00                	mov    ah,0x0
    2a2c:	50                   	push   ax
    2a2d:	8a 46 08             	mov    al,BYTE PTR [bp+0x8]
    2a30:	b4 00                	mov    ah,0x0
    2a32:	50                   	push   ax
    2a33:	e8 8a fe             	call   0x28c0
    2a36:	16                   	push   ss
    2a37:	8d 86 60 ff          	lea    ax,[bp-0xa0]
    2a3b:	50                   	push   ax
    2a3c:	8a 46 0a             	mov    al,BYTE PTR [bp+0xa]
    2a3f:	b4 00                	mov    ah,0x0
    2a41:	50                   	push   ax
    2a42:	8a 46 08             	mov    al,BYTE PTR [bp+0x8]
    2a45:	b4 00                	mov    ah,0x0
    2a47:	50                   	push   ax
    2a48:	8a 46 0a             	mov    al,BYTE PTR [bp+0xa]
    2a4b:	e9 6b ff             	jmp    0x29b9
    2a4e:	b8 55 07             	mov    ax,0x755
    2a51:	8e c0                	mov    es,ax
    2a53:	26 8a 3e 42 05       	mov    bh,BYTE PTR es:0x542
    2a58:	8a 66 0e             	mov    ah,BYTE PTR [bp+0xe]
    2a5b:	8a 46 04             	mov    al,BYTE PTR [bp+0x4]
    2a5e:	8a 6e 0a             	mov    ch,BYTE PTR [bp+0xa]
    2a61:	8a 4e 0c             	mov    cl,BYTE PTR [bp+0xc]
    2a64:	8a 76 06             	mov    dh,BYTE PTR [bp+0x6]
    2a67:	8a 56 08             	mov    dl,BYTE PTR [bp+0x8]
    2a6a:	e8 f2 ef             	call   0x1a5f
    2a6d:	1f                   	pop    ds
    2a6e:	8b e5                	mov    sp,bp
    2a70:	5d                   	pop    bp
    2a71:	c2 0c 00             	ret    0xc
    2a74:	00 00                	add    BYTE PTR [bx+si],al
    2a76:	8f 06 96 05          	pop    WORD PTR ds:0x596
    2a7a:	8f 06 98 05          	pop    WORD PTR ds:0x598
    2a7e:	8f 06 9a 05          	pop    WORD PTR ds:0x59a
    2a82:	2e 8c 1e 74 2a       	mov    WORD PTR cs:0x2a74,ds
    2a87:	89 36 9c 05          	mov    WORD PTR ds:0x59c,si
    2a8b:	89 3e 9e 05          	mov    WORD PTR ds:0x59e,di
    2a8f:	fc                   	cld
    2a90:	8e 06 7b 00          	mov    es,WORD PTR ds:0x7b
    2a94:	be 80 00             	mov    si,0x80
    2a97:	32 e4                	xor    ah,ah
    2a99:	26 ac                	lods   al,BYTE PTR es:[si]
    2a9b:	40                   	inc    ax
    2a9c:	8c c5                	mov    bp,es
    2a9e:	87 d6                	xchg   si,dx
    2aa0:	93                   	xchg   bx,ax
    2aa1:	8b 36 75 00          	mov    si,WORD PTR ds:0x75
    2aa5:	46                   	inc    si
    2aa6:	46                   	inc    si
    2aa7:	b9 01 00             	mov    cx,0x1
    2aaa:	80 3e 7d 00 03       	cmp    BYTE PTR ds:0x7d,0x3
    2aaf:	72 11                	jb     0x2ac2
    2ab1:	8e 06 77 00          	mov    es,WORD PTR ds:0x77
    2ab5:	8b fe                	mov    di,si
    2ab7:	b1 7f                	mov    cl,0x7f
    2ab9:	32 c0                	xor    al,al
    2abb:	f2 ae                	repnz scas al,BYTE PTR es:[di]
    2abd:	e3 72                	jcxz   0x2b31
    2abf:	80 f1 7f             	xor    cl,0x7f
    2ac2:	50                   	push   ax
    2ac3:	8b c1                	mov    ax,cx
    2ac5:	03 c3                	add    ax,bx
    2ac7:	40                   	inc    ax
    2ac8:	25 fe ff             	and    ax,0xfffe
    2acb:	8b fc                	mov    di,sp
    2acd:	2b f8                	sub    di,ax
    2acf:	72 60                	jb     0x2b31
    2ad1:	8b e7                	mov    sp,di
    2ad3:	06                   	push   es
    2ad4:	1f                   	pop    ds
    2ad5:	16                   	push   ss
    2ad6:	07                   	pop    es
    2ad7:	51                   	push   cx
    2ad8:	49                   	dec    cx
    2ad9:	f3 a4                	rep movs BYTE PTR es:[di],BYTE PTR ds:[si]
    2adb:	32 c0                	xor    al,al
    2add:	aa                   	stos   BYTE PTR es:[di],al
    2ade:	8e dd                	mov    ds,bp
    2ae0:	87 f2                	xchg   dx,si
    2ae2:	87 d9                	xchg   cx,bx
    2ae4:	8b c3                	mov    ax,bx
    2ae6:	8b d0                	mov    dx,ax
    2ae8:	43                   	inc    bx
    2ae9:	e8 1d 00             	call   0x2b09
    2aec:	77 0b                	ja     0x2af9
    2aee:	72 46                	jb     0x2b36
    2af0:	3c 0d                	cmp    al,0xd
    2af2:	74 11                	je     0x2b05
    2af4:	e8 12 00             	call   0x2b09
    2af7:	77 f5                	ja     0x2aee
    2af9:	3c 20                	cmp    al,0x20
    2afb:	74 08                	je     0x2b05
    2afd:	3c 0d                	cmp    al,0xd
    2aff:	74 04                	je     0x2b05
    2b01:	3c 09                	cmp    al,0x9
    2b03:	75 e4                	jne    0x2ae9
    2b05:	32 c0                	xor    al,al
    2b07:	eb e0                	jmp    0x2ae9
    2b09:	0b c0                	or     ax,ax
    2b0b:	74 07                	je     0x2b14
    2b0d:	42                   	inc    dx
    2b0e:	aa                   	stos   BYTE PTR es:[di],al
    2b0f:	0a c0                	or     al,al
    2b11:	75 01                	jne    0x2b14
    2b13:	43                   	inc    bx
    2b14:	86 e0                	xchg   al,ah
    2b16:	32 c0                	xor    al,al
    2b18:	f9                   	stc
    2b19:	e3 15                	jcxz   0x2b30
    2b1b:	ac                   	lods   al,BYTE PTR ds:[si]
    2b1c:	49                   	dec    cx
    2b1d:	2c 22                	sub    al,0x22
    2b1f:	74 0f                	je     0x2b30
    2b21:	04 22                	add    al,0x22
    2b23:	3c 5c                	cmp    al,0x5c
    2b25:	75 07                	jne    0x2b2e
    2b27:	80 3c 22             	cmp    BYTE PTR [si],0x22
    2b2a:	75 02                	jne    0x2b2e
    2b2c:	ac                   	lods   al,BYTE PTR ds:[si]
    2b2d:	49                   	dec    cx
    2b2e:	0b f6                	or     si,si
    2b30:	c3                   	ret
    2b31:	90                   	nop
    2b32:	90                   	nop
    2b33:	e9 37 d7             	jmp    0x26d
    2b36:	59                   	pop    cx
    2b37:	03 ca                	add    cx,dx
    2b39:	2e 8e 1e 74 2a       	mov    ds,WORD PTR cs:0x2a74
    2b3e:	89 1e 90 05          	mov    WORD PTR ds:0x590,bx
    2b42:	43                   	inc    bx
    2b43:	03 db                	add    bx,bx
    2b45:	03 db                	add    bx,bx
    2b47:	8b f4                	mov    si,sp
    2b49:	8b ec                	mov    bp,sp
    2b4b:	2b eb                	sub    bp,bx
    2b4d:	72 e2                	jb     0x2b31
    2b4f:	8b e5                	mov    sp,bp
    2b51:	89 2e 92 05          	mov    WORD PTR ds:0x592,bp
    2b55:	8c 16 94 05          	mov    WORD PTR ds:0x594,ss
    2b59:	e3 11                	jcxz   0x2b6c
    2b5b:	89 76 00             	mov    WORD PTR [bp+0x0],si
    2b5e:	8c 56 02             	mov    WORD PTR [bp+0x2],ss
    2b61:	83 c5 04             	add    bp,0x4
    2b64:	36 ac                	lods   al,BYTE PTR ss:[si]
    2b66:	0a c0                	or     al,al
    2b68:	e0 fa                	loopne 0x2b64
    2b6a:	74 ed                	je     0x2b59
    2b6c:	33 c0                	xor    ax,ax
    2b6e:	89 46 00             	mov    WORD PTR [bp+0x0],ax
    2b71:	89 46 02             	mov    WORD PTR [bp+0x2],ax
    2b74:	2e 8e 1e 74 2a       	mov    ds,WORD PTR cs:0x2a74
    2b79:	8b 36 9c 05          	mov    si,WORD PTR ds:0x59c
    2b7d:	8b 3e 9e 05          	mov    di,WORD PTR ds:0x59e
    2b81:	ff 36 9a 05          	push   WORD PTR ds:0x59a
    2b85:	ff 36 98 05          	push   WORD PTR ds:0x598
    2b89:	a1 90 05             	mov    ax,ds:0x590
    2b8c:	a3 6b 00             	mov    ds:0x6b,ax
    2b8f:	a1 94 05             	mov    ax,ds:0x594
    2b92:	a3 6f 00             	mov    ds:0x6f,ax
    2b95:	a1 92 05             	mov    ax,ds:0x592
    2b98:	a3 6d 00             	mov    ds:0x6d,ax
    2b9b:	ff 26 96 05          	jmp    WORD PTR ds:0x596
    2b9f:	55                   	push   bp
    2ba0:	8b ec                	mov    bp,sp
    2ba2:	1e                   	push   ds
    2ba3:	b8 55 07             	mov    ax,0x755
    2ba6:	8e d8                	mov    ds,ax
    2ba8:	b4 4a                	mov    ah,0x4a
    2baa:	8b 5e 08             	mov    bx,WORD PTR [bp+0x8]
    2bad:	8e 46 06             	mov    es,WORD PTR [bp+0x6]
    2bb0:	cd 21                	int    0x21
    2bb2:	72 05                	jb     0x2bb9
    2bb4:	b8 ff ff             	mov    ax,0xffff
    2bb7:	eb 06                	jmp    0x2bbf
    2bb9:	53                   	push   bx
    2bba:	50                   	push   ax
    2bbb:	e8 66 da             	call   0x624
    2bbe:	58                   	pop    ax
    2bbf:	1f                   	pop    ds
    2bc0:	5d                   	pop    bp
    2bc1:	cb                   	retf
    2bc2:	55                   	push   bp
    2bc3:	8b ec                	mov    bp,sp
    2bc5:	1e                   	push   ds
    2bc6:	b8 55 07             	mov    ax,0x755
    2bc9:	8e d8                	mov    ds,ax
    2bcb:	8b 56 06             	mov    dx,WORD PTR [bp+0x6]
    2bce:	83 fa ff             	cmp    dx,0xffff
    2bd1:	75 0d                	jne    0x2be0
    2bd3:	b8 55 07             	mov    ax,0x755
    2bd6:	8e c0                	mov    es,ax
    2bd8:	26 a0 44 05          	mov    al,es:0x544
    2bdc:	b4 00                	mov    ah,0x0
    2bde:	8b d0                	mov    dx,ax
    2be0:	52                   	push   dx
    2be1:	e8 33 ef             	call   0x1b17
    2be4:	59                   	pop    cx
    2be5:	b8 55 07             	mov    ax,0x755
    2be8:	8e c0                	mov    es,ax
    2bea:	26 a0 43 05          	mov    al,es:0x543
    2bee:	ba 55 07             	mov    dx,0x755
    2bf1:	8e c2                	mov    es,dx
    2bf3:	26 a2 42 05          	mov    es:0x542,al
    2bf7:	1f                   	pop    ds
    2bf8:	5d                   	pop    bp
    2bf9:	cb                   	retf
    2bfa:	55                   	push   bp
    2bfb:	8b ec                	mov    bp,sp
    2bfd:	1e                   	push   ds
    2bfe:	b8 55 07             	mov    ax,0x755
    2c01:	8e d8                	mov    ds,ax
    2c03:	ff 76 08             	push   WORD PTR [bp+0x8]
    2c06:	ff 76 06             	push   WORD PTR [bp+0x6]
    2c09:	b8 3e 05             	mov    ax,0x53e
    2c0c:	ba 55 07             	mov    dx,0x755
    2c0f:	52                   	push   dx
    2c10:	50                   	push   ax
    2c11:	b9 0b 00             	mov    cx,0xb
    2c14:	e8 85 dc             	call   0x89c
    2c17:	c4 5e 06             	les    bx,DWORD PTR [bp+0x6]
    2c1a:	26 8a 07             	mov    al,BYTE PTR es:[bx]
    2c1d:	fe c0                	inc    al
    2c1f:	26 88 07             	mov    BYTE PTR es:[bx],al
    2c22:	26 8a 47 01          	mov    al,BYTE PTR es:[bx+0x1]
    2c26:	fe c0                	inc    al
    2c28:	26 88 47 01          	mov    BYTE PTR es:[bx+0x1],al
    2c2c:	26 8a 47 02          	mov    al,BYTE PTR es:[bx+0x2]
    2c30:	fe c0                	inc    al
    2c32:	26 88 47 02          	mov    BYTE PTR es:[bx+0x2],al
    2c36:	26 8a 47 03          	mov    al,BYTE PTR es:[bx+0x3]
    2c3a:	fe c0                	inc    al
    2c3c:	26 88 47 03          	mov    BYTE PTR es:[bx+0x3],al
    2c40:	90                   	nop
    2c41:	0e                   	push   cs
    2c42:	e8 27 00             	call   0x2c6c
    2c45:	c4 5e 06             	les    bx,DWORD PTR [bp+0x6]
    2c48:	26 88 47 09          	mov    BYTE PTR es:[bx+0x9],al
    2c4c:	90                   	nop
    2c4d:	0e                   	push   cs
    2c4e:	e8 37 00             	call   0x2c88
    2c51:	c4 5e 06             	les    bx,DWORD PTR [bp+0x6]
    2c54:	26 88 47 0a          	mov    BYTE PTR es:[bx+0xa],al
    2c58:	1f                   	pop    ds
    2c59:	5d                   	pop    bp
    2c5a:	cb                   	retf
    2c5b:	1e                   	push   ds
    2c5c:	b8 55 07             	mov    ax,0x755
    2c5f:	8e d8                	mov    ds,ax
    2c61:	b4 03                	mov    ah,0x3
    2c63:	b7 00                	mov    bh,0x0
    2c65:	e8 f7 ed             	call   0x1a5f
    2c68:	8b c2                	mov    ax,dx
    2c6a:	1f                   	pop    ds
    2c6b:	c3                   	ret
    2c6c:	1e                   	push   ds
    2c6d:	b8 55 07             	mov    ax,0x755
    2c70:	8e d8                	mov    ds,ax
    2c72:	e8 e6 ff             	call   0x2c5b
    2c75:	b4 00                	mov    ah,0x0
    2c77:	ba 55 07             	mov    dx,0x755
    2c7a:	8e c2                	mov    es,dx
    2c7c:	26 8a 16 3e 05       	mov    dl,BYTE PTR es:0x53e
    2c81:	b6 00                	mov    dh,0x0
    2c83:	2b c2                	sub    ax,dx
    2c85:	40                   	inc    ax
    2c86:	1f                   	pop    ds
    2c87:	cb                   	retf
    2c88:	1e                   	push   ds
    2c89:	b8 55 07             	mov    ax,0x755
    2c8c:	8e d8                	mov    ds,ax
    2c8e:	e8 ca ff             	call   0x2c5b
    2c91:	b1 08                	mov    cl,0x8
    2c93:	d3 e8                	shr    ax,cl
    2c95:	b4 00                	mov    ah,0x0
    2c97:	ba 55 07             	mov    dx,0x755
    2c9a:	8e c2                	mov    es,dx
    2c9c:	26 8a 16 3f 05       	mov    dl,BYTE PTR es:0x53f
    2ca1:	b6 00                	mov    dh,0x0
    2ca3:	2b c2                	sub    ax,dx
    2ca5:	40                   	inc    ax
    2ca6:	1f                   	pop    ds
    2ca7:	cb                   	retf
    2ca8:	55                   	push   bp
    2ca9:	8b ec                	mov    bp,sp
    2cab:	1e                   	push   ds
    2cac:	b8 55 07             	mov    ax,0x755
    2caf:	8e d8                	mov    ds,ax
    2cb1:	8b 4e 06             	mov    cx,WORD PTR [bp+0x6]
    2cb4:	49                   	dec    cx
    2cb5:	ff 4e 0a             	dec    WORD PTR [bp+0xa]
    2cb8:	ff 4e 08             	dec    WORD PTR [bp+0x8]
    2cbb:	ff 4e 0c             	dec    WORD PTR [bp+0xc]
    2cbe:	0b c9                	or     cx,cx
    2cc0:	7c 69                	jl     0x2d2b
    2cc2:	b8 55 07             	mov    ax,0x755
    2cc5:	8e c0                	mov    es,ax
    2cc7:	26 a0 46 05          	mov    al,es:0x546
    2ccb:	b4 00                	mov    ah,0x0
    2ccd:	3b 46 0a             	cmp    ax,WORD PTR [bp+0xa]
    2cd0:	7e 59                	jle    0x2d2b
    2cd2:	83 7e 08 00          	cmp    WORD PTR [bp+0x8],0x0
    2cd6:	7c 53                	jl     0x2d2b
    2cd8:	b8 55 07             	mov    ax,0x755
    2cdb:	8e c0                	mov    es,ax
    2cdd:	26 a0 45 05          	mov    al,es:0x545
    2ce1:	b4 00                	mov    ah,0x0
    2ce3:	3b 46 0c             	cmp    ax,WORD PTR [bp+0xc]
    2ce6:	7e 43                	jle    0x2d2b
    2ce8:	8b 46 0a             	mov    ax,WORD PTR [bp+0xa]
    2ceb:	2b c1                	sub    ax,cx
    2ced:	7c 3c                	jl     0x2d2b
    2cef:	8b 46 0c             	mov    ax,WORD PTR [bp+0xc]
    2cf2:	2b 46 08             	sub    ax,WORD PTR [bp+0x8]
    2cf5:	7c 34                	jl     0x2d2b
    2cf7:	b8 55 07             	mov    ax,0x755
    2cfa:	8e c0                	mov    es,ax
    2cfc:	26 88 0e 3e 05       	mov    BYTE PTR es:0x53e,cl
    2d01:	8a 56 0a             	mov    dl,BYTE PTR [bp+0xa]
    2d04:	8e c0                	mov    es,ax
    2d06:	26 88 16 40 05       	mov    BYTE PTR es:0x540,dl
    2d0b:	8a 56 08             	mov    dl,BYTE PTR [bp+0x8]
    2d0e:	8e c0                	mov    es,ax
    2d10:	26 88 16 3f 05       	mov    BYTE PTR es:0x53f,dl
    2d15:	8a 56 0c             	mov    dl,BYTE PTR [bp+0xc]
    2d18:	8e c0                	mov    es,ax
    2d1a:	26 88 16 41 05       	mov    BYTE PTR es:0x541,dl
    2d1f:	8a d1                	mov    dl,cl
    2d21:	8a 76 08             	mov    dh,BYTE PTR [bp+0x8]
    2d24:	b4 02                	mov    ah,0x2
    2d26:	b7 00                	mov    bh,0x0
    2d28:	e8 34 ed             	call   0x1a5f
    2d2b:	1f                   	pop    ds
    2d2c:	5d                   	pop    bp
    2d2d:	cb                   	retf
    2d2e:	55                   	push   bp
    2d2f:	8b ec                	mov    bp,sp
    2d31:	56                   	push   si
    2d32:	57                   	push   di
    2d33:	1e                   	push   ds
    2d34:	b8 55 07             	mov    ax,0x755
    2d37:	8e d8                	mov    ds,ax
    2d39:	06                   	push   es
    2d3a:	55                   	push   bp
    2d3b:	c4 76 06             	les    si,DWORD PTR [bp+0x6]
    2d3e:	b8 55 07             	mov    ax,0x755
    2d41:	8e d8                	mov    ds,ax
    2d43:	fc                   	cld
    2d44:	2b c0                	sub    ax,ax
    2d46:	99                   	cwd
    2d47:	b9 0a 00             	mov    cx,0xa
    2d4a:	b7 00                	mov    bh,0x0
    2d4c:	bf 15 01             	mov    di,0x115
    2d4f:	26 8a 1c             	mov    bl,BYTE PTR es:[si]
    2d52:	46                   	inc    si
    2d53:	f6 01 01             	test   BYTE PTR [bx+di],0x1
    2d56:	75 f7                	jne    0x2d4f
    2d58:	bd 00 00             	mov    bp,0x0
    2d5b:	80 fb 2b             	cmp    bl,0x2b
    2d5e:	74 06                	je     0x2d66
    2d60:	80 fb 2d             	cmp    bl,0x2d
    2d63:	75 05                	jne    0x2d6a
    2d65:	45                   	inc    bp
    2d66:	26 8a 1c             	mov    bl,BYTE PTR es:[si]
    2d69:	46                   	inc    si
    2d6a:	80 fb 39             	cmp    bl,0x39
    2d6d:	77 2f                	ja     0x2d9e
    2d6f:	80 eb 30             	sub    bl,0x30
    2d72:	72 2a                	jb     0x2d9e
    2d74:	f7 e1                	mul    cx
    2d76:	03 c3                	add    ax,bx
    2d78:	12 d6                	adc    dl,dh
    2d7a:	74 ea                	je     0x2d66
    2d7c:	eb 12                	jmp    0x2d90
    2d7e:	8b fa                	mov    di,dx
    2d80:	b9 0a 00             	mov    cx,0xa
    2d83:	f7 e1                	mul    cx
    2d85:	97                   	xchg   di,ax
    2d86:	87 d1                	xchg   cx,dx
    2d88:	f7 e2                	mul    dx
    2d8a:	92                   	xchg   dx,ax
    2d8b:	97                   	xchg   di,ax
    2d8c:	03 c3                	add    ax,bx
    2d8e:	13 d1                	adc    dx,cx
    2d90:	26 8a 1c             	mov    bl,BYTE PTR es:[si]
    2d93:	46                   	inc    si
    2d94:	80 fb 39             	cmp    bl,0x39
    2d97:	77 05                	ja     0x2d9e
    2d99:	80 eb 30             	sub    bl,0x30
    2d9c:	73 e0                	jae    0x2d7e
    2d9e:	4d                   	dec    bp
    2d9f:	7c 07                	jl     0x2da8
    2da1:	f7 da                	neg    dx
    2da3:	f7 d8                	neg    ax
    2da5:	83 da 00             	sbb    dx,0x0
    2da8:	5d                   	pop    bp
    2da9:	07                   	pop    es
    2daa:	1f                   	pop    ds
    2dab:	5f                   	pop    di
    2dac:	5e                   	pop    si
    2dad:	5d                   	pop    bp
    2dae:	cb                   	retf
    2daf:	55                   	push   bp
    2db0:	8b ec                	mov    bp,sp
    2db2:	1e                   	push   ds
    2db3:	b8 55 07             	mov    ax,0x755
    2db6:	8e d8                	mov    ds,ax
    2db8:	ff 76 08             	push   WORD PTR [bp+0x8]
    2dbb:	ff 76 06             	push   WORD PTR [bp+0x6]
    2dbe:	0e                   	push   cs
    2dbf:	e8 6c ff             	call   0x2d2e
    2dc2:	59                   	pop    cx
    2dc3:	59                   	pop    cx
    2dc4:	1f                   	pop    ds
    2dc5:	5d                   	pop    bp
    2dc6:	cb                   	retf
    2dc7:	55                   	push   bp
    2dc8:	8b ec                	mov    bp,sp
    2dca:	1e                   	push   ds
    2dcb:	b8 55 07             	mov    ax,0x755
    2dce:	8e d8                	mov    ds,ax
    2dd0:	1e                   	push   ds
    2dd1:	8b 4e 0c             	mov    cx,WORD PTR [bp+0xc]
    2dd4:	b4 43                	mov    ah,0x43
    2dd6:	8a 46 0a             	mov    al,BYTE PTR [bp+0xa]
    2dd9:	c5 56 06             	lds    dx,DWORD PTR [bp+0x6]
    2ddc:	cd 21                	int    0x21
    2dde:	1f                   	pop    ds
    2ddf:	72 03                	jb     0x2de4
    2de1:	91                   	xchg   cx,ax
    2de2:	eb 04                	jmp    0x2de8
    2de4:	50                   	push   ax
    2de5:	e8 3c d8             	call   0x624
    2de8:	1f                   	pop    ds
    2de9:	5d                   	pop    bp
    2dea:	cb                   	retf
    2deb:	55                   	push   bp
    2dec:	8b ec                	mov    bp,sp
    2dee:	1e                   	push   ds
    2def:	b8 55 07             	mov    ax,0x755
    2df2:	8e d8                	mov    ds,ax
    2df4:	8b 56 06             	mov    dx,WORD PTR [bp+0x6]
    2df7:	b8 55 07             	mov    ax,0x755
    2dfa:	8e c0                	mov    es,ax
    2dfc:	26 39 16 b2 03       	cmp    WORD PTR es:0x3b2,dx
    2e01:	77 09                	ja     0x2e0c
    2e03:	b8 06 00             	mov    ax,0x6
    2e06:	50                   	push   ax
    2e07:	e8 1a d8             	call   0x624
    2e0a:	eb 17                	jmp    0x2e23
    2e0c:	8b da                	mov    bx,dx
    2e0e:	d1 e3                	shl    bx,1
    2e10:	b8 55 07             	mov    ax,0x755
    2e13:	8e c0                	mov    es,ax
    2e15:	26 c7 87 b4 03 00 00 	mov    WORD PTR es:[bx+0x3b4],0x0
    2e1c:	52                   	push   dx
    2e1d:	90                   	nop
    2e1e:	0e                   	push   cs
    2e1f:	e8 04 00             	call   0x2e26
    2e22:	59                   	pop    cx
    2e23:	1f                   	pop    ds
    2e24:	5d                   	pop    bp
    2e25:	cb                   	retf
    2e26:	55                   	push   bp
    2e27:	8b ec                	mov    bp,sp
    2e29:	1e                   	push   ds
    2e2a:	b8 55 07             	mov    ax,0x755
    2e2d:	8e d8                	mov    ds,ax
    2e2f:	b4 3e                	mov    ah,0x3e
    2e31:	8b 5e 06             	mov    bx,WORD PTR [bp+0x6]
    2e34:	cd 21                	int    0x21
    2e36:	72 12                	jb     0x2e4a
    2e38:	d1 e3                	shl    bx,1
    2e3a:	b8 55 07             	mov    ax,0x755
    2e3d:	8e c0                	mov    es,ax
    2e3f:	26 c7 87 b4 03 00 00 	mov    WORD PTR es:[bx+0x3b4],0x0
    2e46:	33 c0                	xor    ax,ax
    2e48:	eb 04                	jmp    0x2e4e
    2e4a:	50                   	push   ax
    2e4b:	e8 d6 d7             	call   0x624
    2e4e:	1f                   	pop    ds
    2e4f:	5d                   	pop    bp
    2e50:	cb                   	retf
    2e51:	55                   	push   bp
    2e52:	8b ec                	mov    bp,sp
    2e54:	83 ec 04             	sub    sp,0x4
    2e57:	1e                   	push   ds
    2e58:	b8 55 07             	mov    ax,0x755
    2e5b:	8e d8                	mov    ds,ax
    2e5d:	b8 55 07             	mov    ax,0x755
    2e60:	8e c0                	mov    es,ax
    2e62:	26 a1 b2 03          	mov    ax,es:0x3b2
    2e66:	3b 46 06             	cmp    ax,WORD PTR [bp+0x6]
    2e69:	77 06                	ja     0x2e71
    2e6b:	b8 06 00             	mov    ax,0x6
    2e6e:	50                   	push   ax
    2e6f:	eb 61                	jmp    0x2ed2
    2e71:	8b 5e 06             	mov    bx,WORD PTR [bp+0x6]
    2e74:	d1 e3                	shl    bx,1
    2e76:	b8 55 07             	mov    ax,0x755
    2e79:	8e c0                	mov    es,ax
    2e7b:	26 f7 87 b4 03 00 02 	test   WORD PTR es:[bx+0x3b4],0x200
    2e82:	74 05                	je     0x2e89
    2e84:	b8 01 00             	mov    ax,0x1
    2e87:	eb 4c                	jmp    0x2ed5
    2e89:	b8 00 44             	mov    ax,0x4400
    2e8c:	8b 5e 06             	mov    bx,WORD PTR [bp+0x6]
    2e8f:	cd 21                	int    0x21
    2e91:	72 3e                	jb     0x2ed1
    2e93:	f6 c2 80             	test   dl,0x80
    2e96:	75 35                	jne    0x2ecd
    2e98:	b8 01 42             	mov    ax,0x4201
    2e9b:	33 c9                	xor    cx,cx
    2e9d:	8b d1                	mov    dx,cx
    2e9f:	cd 21                	int    0x21
    2ea1:	72 2e                	jb     0x2ed1
    2ea3:	52                   	push   dx
    2ea4:	50                   	push   ax
    2ea5:	b8 02 42             	mov    ax,0x4202
    2ea8:	33 c9                	xor    cx,cx
    2eaa:	8b d1                	mov    dx,cx
    2eac:	cd 21                	int    0x21
    2eae:	89 46 fc             	mov    WORD PTR [bp-0x4],ax
    2eb1:	89 56 fe             	mov    WORD PTR [bp-0x2],dx
    2eb4:	5a                   	pop    dx
    2eb5:	59                   	pop    cx
    2eb6:	72 19                	jb     0x2ed1
    2eb8:	b8 00 42             	mov    ax,0x4200
    2ebb:	cd 21                	int    0x21
    2ebd:	72 12                	jb     0x2ed1
    2ebf:	3b 56 fe             	cmp    dx,WORD PTR [bp-0x2]
    2ec2:	72 09                	jb     0x2ecd
    2ec4:	77 05                	ja     0x2ecb
    2ec6:	3b 46 fc             	cmp    ax,WORD PTR [bp-0x4]
    2ec9:	72 02                	jb     0x2ecd
    2ecb:	eb b7                	jmp    0x2e84
    2ecd:	33 c0                	xor    ax,ax
    2ecf:	eb 04                	jmp    0x2ed5
    2ed1:	50                   	push   ax
    2ed2:	e8 4f d7             	call   0x624
    2ed5:	1f                   	pop    ds
    2ed6:	8b e5                	mov    sp,bp
    2ed8:	5d                   	pop    bp
    2ed9:	cb                   	retf
    2eda:	55                   	push   bp
    2edb:	8b ec                	mov    bp,sp
    2edd:	56                   	push   si
    2ede:	1e                   	push   ds
    2edf:	b8 55 07             	mov    ax,0x755
    2ee2:	8e d8                	mov    ds,ax
    2ee4:	be ff ff             	mov    si,0xffff
    2ee7:	8b 46 06             	mov    ax,WORD PTR [bp+0x6]
    2eea:	0b 46 08             	or     ax,WORD PTR [bp+0x8]
    2eed:	75 03                	jne    0x2ef2
    2eef:	e9 a1 00             	jmp    0x2f93
    2ef2:	c4 5e 06             	les    bx,DWORD PTR [bp+0x6]
    2ef5:	26 8b 47 12          	mov    ax,WORD PTR es:[bx+0x12]
    2ef9:	3b 46 06             	cmp    ax,WORD PTR [bp+0x6]
    2efc:	74 03                	je     0x2f01
    2efe:	e9 92 00             	jmp    0x2f93
    2f01:	c4 5e 06             	les    bx,DWORD PTR [bp+0x6]
    2f04:	26 83 7f 06 00       	cmp    WORD PTR es:[bx+0x6],0x0
    2f09:	74 2f                	je     0x2f3a
    2f0b:	26 83 3f 00          	cmp    WORD PTR es:[bx],0x0
    2f0f:	7d 0f                	jge    0x2f20
    2f11:	ff 76 08             	push   WORD PTR [bp+0x8]
    2f14:	53                   	push   bx
    2f15:	90                   	nop
    2f16:	0e                   	push   cs
    2f17:	e8 7f 00             	call   0x2f99
    2f1a:	59                   	pop    cx
    2f1b:	59                   	pop    cx
    2f1c:	0b c0                	or     ax,ax
    2f1e:	75 73                	jne    0x2f93
    2f20:	c4 5e 06             	les    bx,DWORD PTR [bp+0x6]
    2f23:	26 f7 47 02 04 00    	test   WORD PTR es:[bx+0x2],0x4
    2f29:	74 0f                	je     0x2f3a
    2f2b:	26 ff 77 0a          	push   WORD PTR es:[bx+0xa]
    2f2f:	26 ff 77 08          	push   WORD PTR es:[bx+0x8]
    2f33:	90                   	nop
    2f34:	0e                   	push   cs
    2f35:	e8 57 ef             	call   0x1e8f
    2f38:	59                   	pop    cx
    2f39:	59                   	pop    cx
    2f3a:	c4 5e 06             	les    bx,DWORD PTR [bp+0x6]
    2f3d:	26 80 7f 04 00       	cmp    BYTE PTR es:[bx+0x4],0x0
    2f42:	7c 0e                	jl     0x2f52
    2f44:	26 8a 47 04          	mov    al,BYTE PTR es:[bx+0x4]
    2f48:	98                   	cbw
    2f49:	50                   	push   ax
    2f4a:	90                   	nop
    2f4b:	0e                   	push   cs
    2f4c:	e8 9c fe             	call   0x2deb
    2f4f:	59                   	pop    cx
    2f50:	8b f0                	mov    si,ax
    2f52:	c4 5e 06             	les    bx,DWORD PTR [bp+0x6]
    2f55:	26 c7 47 02 00 00    	mov    WORD PTR es:[bx+0x2],0x0
    2f5b:	26 c7 47 06 00 00    	mov    WORD PTR es:[bx+0x6],0x0
    2f61:	26 c7 07 00 00       	mov    WORD PTR es:[bx],0x0
    2f66:	26 c6 47 04 ff       	mov    BYTE PTR es:[bx+0x4],0xff
    2f6b:	26 83 7f 10 00       	cmp    WORD PTR es:[bx+0x10],0x0
    2f70:	74 21                	je     0x2f93
    2f72:	33 c0                	xor    ax,ax
    2f74:	33 d2                	xor    dx,dx
    2f76:	50                   	push   ax
    2f77:	52                   	push   dx
    2f78:	50                   	push   ax
    2f79:	52                   	push   dx
    2f7a:	26 ff 77 10          	push   WORD PTR es:[bx+0x10]
    2f7e:	e8 1f d8             	call   0x7a0
    2f81:	52                   	push   dx
    2f82:	50                   	push   ax
    2f83:	90                   	nop
    2f84:	0e                   	push   cs
    2f85:	e8 b6 e1             	call   0x113e
    2f88:	59                   	pop    cx
    2f89:	59                   	pop    cx
    2f8a:	c4 5e 06             	les    bx,DWORD PTR [bp+0x6]
    2f8d:	26 c7 47 10 00 00    	mov    WORD PTR es:[bx+0x10],0x0
    2f93:	8b c6                	mov    ax,si
    2f95:	1f                   	pop    ds
    2f96:	5e                   	pop    si
    2f97:	5d                   	pop    bp
    2f98:	cb                   	retf
    2f99:	55                   	push   bp
    2f9a:	8b ec                	mov    bp,sp
    2f9c:	56                   	push   si
    2f9d:	1e                   	push   ds
    2f9e:	b8 55 07             	mov    ax,0x755
    2fa1:	8e d8                	mov    ds,ax
    2fa3:	8b 46 06             	mov    ax,WORD PTR [bp+0x6]
    2fa6:	0b 46 08             	or     ax,WORD PTR [bp+0x8]
    2fa9:	75 08                	jne    0x2fb3
    2fab:	90                   	nop
    2fac:	0e                   	push   cs
    2fad:	e8 ce 01             	call   0x317e
    2fb0:	e9 b4 00             	jmp    0x3067
    2fb3:	c4 5e 06             	les    bx,DWORD PTR [bp+0x6]
    2fb6:	26 8b 47 12          	mov    ax,WORD PTR es:[bx+0x12]
    2fba:	3b 46 06             	cmp    ax,WORD PTR [bp+0x6]
    2fbd:	74 06                	je     0x2fc5
    2fbf:	b8 ff ff             	mov    ax,0xffff
    2fc2:	e9 a4 00             	jmp    0x3069
    2fc5:	c4 5e 06             	les    bx,DWORD PTR [bp+0x6]
    2fc8:	26 83 3f 00          	cmp    WORD PTR es:[bx],0x0
    2fcc:	7c 51                	jl     0x301f
    2fce:	26 f7 47 02 08 00    	test   WORD PTR es:[bx+0x2],0x8
    2fd4:	75 18                	jne    0x2fee
    2fd6:	26 8b 47 0e          	mov    ax,WORD PTR es:[bx+0xe]
    2fda:	8b 56 06             	mov    dx,WORD PTR [bp+0x6]
    2fdd:	83 c2 05             	add    dx,0x5
    2fe0:	3b 46 08             	cmp    ax,WORD PTR [bp+0x8]
    2fe3:	74 03                	je     0x2fe8
    2fe5:	e9 7f 00             	jmp    0x3067
    2fe8:	26 39 57 0c          	cmp    WORD PTR es:[bx+0xc],dx
    2fec:	75 79                	jne    0x3067
    2fee:	c4 5e 06             	les    bx,DWORD PTR [bp+0x6]
    2ff1:	26 c7 07 00 00       	mov    WORD PTR es:[bx],0x0
    2ff6:	26 8b 47 0e          	mov    ax,WORD PTR es:[bx+0xe]
    2ffa:	8b 56 06             	mov    dx,WORD PTR [bp+0x6]
    2ffd:	83 c2 05             	add    dx,0x5
    3000:	3b 46 08             	cmp    ax,WORD PTR [bp+0x8]
    3003:	75 62                	jne    0x3067
    3005:	26 39 57 0c          	cmp    WORD PTR es:[bx+0xc],dx
    3009:	75 5c                	jne    0x3067
    300b:	26 8b 47 0a          	mov    ax,WORD PTR es:[bx+0xa]
    300f:	26 8b 57 08          	mov    dx,WORD PTR es:[bx+0x8]
    3013:	26 89 47 0e          	mov    WORD PTR es:[bx+0xe],ax
    3017:	26 89 57 0c          	mov    WORD PTR es:[bx+0xc],dx
    301b:	eb 4a                	jmp    0x3067
    301d:	eb 48                	jmp    0x3067
    301f:	c4 5e 06             	les    bx,DWORD PTR [bp+0x6]
    3022:	26 8b 47 06          	mov    ax,WORD PTR es:[bx+0x6]
    3026:	26 03 07             	add    ax,WORD PTR es:[bx]
    3029:	40                   	inc    ax
    302a:	8b f0                	mov    si,ax
    302c:	26 29 37             	sub    WORD PTR es:[bx],si
    302f:	50                   	push   ax
    3030:	26 8b 47 0a          	mov    ax,WORD PTR es:[bx+0xa]
    3034:	26 8b 57 08          	mov    dx,WORD PTR es:[bx+0x8]
    3038:	26 89 47 0e          	mov    WORD PTR es:[bx+0xe],ax
    303c:	26 89 57 0c          	mov    WORD PTR es:[bx+0xc],dx
    3040:	50                   	push   ax
    3041:	52                   	push   dx
    3042:	26 8a 47 04          	mov    al,BYTE PTR es:[bx+0x4]
    3046:	98                   	cbw
    3047:	50                   	push   ax
    3048:	90                   	nop
    3049:	0e                   	push   cs
    304a:	e8 d5 16             	call   0x4722
    304d:	83 c4 08             	add    sp,0x8
    3050:	3b c6                	cmp    ax,si
    3052:	74 13                	je     0x3067
    3054:	c4 5e 06             	les    bx,DWORD PTR [bp+0x6]
    3057:	26 f7 47 02 00 02    	test   WORD PTR es:[bx+0x2],0x200
    305d:	75 08                	jne    0x3067
    305f:	26 83 4f 02 10       	or     WORD PTR es:[bx+0x2],0x10
    3064:	e9 58 ff             	jmp    0x2fbf
    3067:	33 c0                	xor    ax,ax
    3069:	1f                   	pop    ds
    306a:	5e                   	pop    si
    306b:	5d                   	pop    bp
    306c:	cb                   	retf
    306d:	55                   	push   bp
    306e:	8b ec                	mov    bp,sp
    3070:	83 ec 04             	sub    sp,0x4
    3073:	56                   	push   si
    3074:	57                   	push   di
    3075:	1e                   	push   ds
    3076:	b8 55 07             	mov    ax,0x755
    3079:	8e d8                	mov    ds,ax
    307b:	8b 7e 0a             	mov    di,WORD PTR [bp+0xa]
    307e:	33 c9                	xor    cx,cx
    3080:	8b 46 08             	mov    ax,WORD PTR [bp+0x8]
    3083:	8b 56 06             	mov    dx,WORD PTR [bp+0x6]
    3086:	89 46 fe             	mov    WORD PTR [bp-0x2],ax
    3089:	89 56 fc             	mov    WORD PTR [bp-0x4],dx
    308c:	eb 09                	jmp    0x3097
    308e:	c4 5e fc             	les    bx,DWORD PTR [bp-0x4]
    3091:	26 88 0f             	mov    BYTE PTR es:[bx],cl
    3094:	ff 46 fc             	inc    WORD PTR [bp-0x4]
    3097:	83 f9 0a             	cmp    cx,0xa
    309a:	74 34                	je     0x30d0
    309c:	4f                   	dec    di
    309d:	7e 31                	jle    0x30d0
    309f:	c4 5e 0c             	les    bx,DWORD PTR [bp+0xc]
    30a2:	26 ff 0f             	dec    WORD PTR es:[bx]
    30a5:	7c 15                	jl     0x30bc
    30a7:	26 8b 47 0e          	mov    ax,WORD PTR es:[bx+0xe]
    30ab:	26 8b 77 0c          	mov    si,WORD PTR es:[bx+0xc]
    30af:	26 ff 47 0c          	inc    WORD PTR es:[bx+0xc]
    30b3:	8e c0                	mov    es,ax
    30b5:	26 8a 04             	mov    al,BYTE PTR es:[si]
    30b8:	b4 00                	mov    ah,0x0
    30ba:	eb 0d                	jmp    0x30c9
    30bc:	ff 76 0e             	push   WORD PTR [bp+0xe]
    30bf:	ff 76 0c             	push   WORD PTR [bp+0xc]
    30c2:	90                   	nop
    30c3:	0e                   	push   cs
    30c4:	e8 4e 08             	call   0x3915
    30c7:	59                   	pop    cx
    30c8:	59                   	pop    cx
    30c9:	8b c8                	mov    cx,ax
    30cb:	3d ff ff             	cmp    ax,0xffff
    30ce:	75 be                	jne    0x308e
    30d0:	83 f9 ff             	cmp    cx,0xffff
    30d3:	75 16                	jne    0x30eb
    30d5:	8b 46 fe             	mov    ax,WORD PTR [bp-0x2]
    30d8:	8b 56 fc             	mov    dx,WORD PTR [bp-0x4]
    30db:	3b 46 08             	cmp    ax,WORD PTR [bp+0x8]
    30de:	75 0b                	jne    0x30eb
    30e0:	3b 56 06             	cmp    dx,WORD PTR [bp+0x6]
    30e3:	75 06                	jne    0x30eb
    30e5:	33 d2                	xor    dx,dx
    30e7:	33 c0                	xor    ax,ax
    30e9:	eb 1e                	jmp    0x3109
    30eb:	c4 5e fc             	les    bx,DWORD PTR [bp-0x4]
    30ee:	26 c6 07 00          	mov    BYTE PTR es:[bx],0x0
    30f2:	c4 5e 0c             	les    bx,DWORD PTR [bp+0xc]
    30f5:	26 f7 47 02 10 00    	test   WORD PTR es:[bx+0x2],0x10
    30fb:	74 06                	je     0x3103
    30fd:	33 d2                	xor    dx,dx
    30ff:	33 c0                	xor    ax,ax
    3101:	eb 06                	jmp    0x3109
    3103:	8b 56 08             	mov    dx,WORD PTR [bp+0x8]
    3106:	8b 46 06             	mov    ax,WORD PTR [bp+0x6]
    3109:	1f                   	pop    ds
    310a:	5f                   	pop    di
    310b:	5e                   	pop    si
    310c:	8b e5                	mov    sp,bp
    310e:	5d                   	pop    bp
    310f:	cb                   	retf
    3110:	55                   	push   bp
    3111:	8b ec                	mov    bp,sp
    3113:	1e                   	push   ds
    3114:	b8 55 07             	mov    ax,0x755
    3117:	8e d8                	mov    ds,ax
    3119:	1e                   	push   ds
    311a:	b4 2f                	mov    ah,0x2f
    311c:	cd 21                	int    0x21
    311e:	06                   	push   es
    311f:	53                   	push   bx
    3120:	b4 1a                	mov    ah,0x1a
    3122:	c5 56 0a             	lds    dx,DWORD PTR [bp+0xa]
    3125:	cd 21                	int    0x21
    3127:	b4 4e                	mov    ah,0x4e
    3129:	8b 4e 0e             	mov    cx,WORD PTR [bp+0xe]
    312c:	c5 56 06             	lds    dx,DWORD PTR [bp+0x6]
    312f:	cd 21                	int    0x21
    3131:	9c                   	pushf
    3132:	59                   	pop    cx
    3133:	93                   	xchg   bx,ax
    3134:	b4 1a                	mov    ah,0x1a
    3136:	5a                   	pop    dx
    3137:	1f                   	pop    ds
    3138:	cd 21                	int    0x21
    313a:	51                   	push   cx
    313b:	9d                   	popf
    313c:	1f                   	pop    ds
    313d:	72 04                	jb     0x3143
    313f:	33 c0                	xor    ax,ax
    3141:	eb 04                	jmp    0x3147
    3143:	53                   	push   bx
    3144:	e8 dd d4             	call   0x624
    3147:	1f                   	pop    ds
    3148:	5d                   	pop    bp
    3149:	cb                   	retf
    314a:	55                   	push   bp
    314b:	8b ec                	mov    bp,sp
    314d:	1e                   	push   ds
    314e:	b8 55 07             	mov    ax,0x755
    3151:	8e d8                	mov    ds,ax
    3153:	1e                   	push   ds
    3154:	b4 2f                	mov    ah,0x2f
    3156:	cd 21                	int    0x21
    3158:	06                   	push   es
    3159:	53                   	push   bx
    315a:	b4 1a                	mov    ah,0x1a
    315c:	c5 56 06             	lds    dx,DWORD PTR [bp+0x6]
    315f:	cd 21                	int    0x21
    3161:	b4 4f                	mov    ah,0x4f
    3163:	cd 21                	int    0x21
    3165:	9c                   	pushf
    3166:	59                   	pop    cx
    3167:	93                   	xchg   bx,ax
    3168:	b4 1a                	mov    ah,0x1a
    316a:	5a                   	pop    dx
    316b:	1f                   	pop    ds
    316c:	cd 21                	int    0x21
    316e:	51                   	push   cx
    316f:	9d                   	popf
    3170:	1f                   	pop    ds
    3171:	72 04                	jb     0x3177
    3173:	33 c0                	xor    ax,ax
    3175:	eb 04                	jmp    0x317b
    3177:	53                   	push   bx
    3178:	e8 a9 d4             	call   0x624
    317b:	1f                   	pop    ds
    317c:	5d                   	pop    bp
    317d:	cb                   	retf
    317e:	55                   	push   bp
    317f:	8b ec                	mov    bp,sp
    3181:	83 ec 04             	sub    sp,0x4
    3184:	56                   	push   si
    3185:	57                   	push   di
    3186:	1e                   	push   ds
    3187:	b8 55 07             	mov    ax,0x755
    318a:	8e d8                	mov    ds,ax
    318c:	33 ff                	xor    di,di
    318e:	b8 55 07             	mov    ax,0x755
    3191:	8e c0                	mov    es,ax
    3193:	26 8b 36 b2 03       	mov    si,WORD PTR es:0x3b2
    3198:	c7 46 fe 55 07       	mov    WORD PTR [bp-0x2],0x755
    319d:	c7 46 fc 22 02       	mov    WORD PTR [bp-0x4],0x222
    31a2:	eb 1b                	jmp    0x31bf
    31a4:	c4 5e fc             	les    bx,DWORD PTR [bp-0x4]
    31a7:	26 f7 47 02 03 00    	test   WORD PTR es:[bx+0x2],0x3
    31ad:	74 0c                	je     0x31bb
    31af:	ff 76 fe             	push   WORD PTR [bp-0x2]
    31b2:	53                   	push   bx
    31b3:	90                   	nop
    31b4:	0e                   	push   cs
    31b5:	e8 e1 fd             	call   0x2f99
    31b8:	59                   	pop    cx
    31b9:	59                   	pop    cx
    31ba:	47                   	inc    di
    31bb:	83 46 fc 14          	add    WORD PTR [bp-0x4],0x14
    31bf:	8b c6                	mov    ax,si
    31c1:	4e                   	dec    si
    31c2:	0b c0                	or     ax,ax
    31c4:	75 de                	jne    0x31a4
    31c6:	8b c7                	mov    ax,di
    31c8:	1f                   	pop    ds
    31c9:	5f                   	pop    di
    31ca:	5e                   	pop    si
    31cb:	8b e5                	mov    sp,bp
    31cd:	5d                   	pop    bp
    31ce:	cb                   	retf
    31cf:	55                   	push   bp
    31d0:	8b ec                	mov    bp,sp
    31d2:	56                   	push   si
    31d3:	57                   	push   di
    31d4:	1e                   	push   ds
    31d5:	b8 55 07             	mov    ax,0x755
    31d8:	8e d8                	mov    ds,ax
    31da:	33 ff                	xor    di,di
    31dc:	c4 5e 0c             	les    bx,DWORD PTR [bp+0xc]
    31df:	ff 46 0c             	inc    WORD PTR [bp+0xc]
    31e2:	26 8a 0f             	mov    cl,BYTE PTR es:[bx]
    31e5:	8a c1                	mov    al,cl
    31e7:	3c 72                	cmp    al,0x72
    31e9:	75 08                	jne    0x31f3
    31eb:	ba 01 00             	mov    dx,0x1
    31ee:	be 01 00             	mov    si,0x1
    31f1:	eb 1f                	jmp    0x3212
    31f3:	80 f9 77             	cmp    cl,0x77
    31f6:	75 05                	jne    0x31fd
    31f8:	ba 02 03             	mov    dx,0x302
    31fb:	eb 08                	jmp    0x3205
    31fd:	80 f9 61             	cmp    cl,0x61
    3200:	75 0b                	jne    0x320d
    3202:	ba 02 09             	mov    dx,0x902
    3205:	bf 80 00             	mov    di,0x80
    3208:	be 02 00             	mov    si,0x2
    320b:	eb 05                	jmp    0x3212
    320d:	33 c0                	xor    ax,ax
    320f:	e9 87 00             	jmp    0x3299
    3212:	c4 5e 0c             	les    bx,DWORD PTR [bp+0xc]
    3215:	26 8a 0f             	mov    cl,BYTE PTR es:[bx]
    3218:	ff 46 0c             	inc    WORD PTR [bp+0xc]
    321b:	80 f9 2b             	cmp    cl,0x2b
    321e:	74 13                	je     0x3233
    3220:	c4 5e 0c             	les    bx,DWORD PTR [bp+0xc]
    3223:	26 80 3f 2b          	cmp    BYTE PTR es:[bx],0x2b
    3227:	75 21                	jne    0x324a
    3229:	80 f9 74             	cmp    cl,0x74
    322c:	74 05                	je     0x3233
    322e:	80 f9 62             	cmp    cl,0x62
    3231:	75 17                	jne    0x324a
    3233:	80 f9 2b             	cmp    cl,0x2b
    3236:	75 06                	jne    0x323e
    3238:	c4 5e 0c             	les    bx,DWORD PTR [bp+0xc]
    323b:	26 8a 0f             	mov    cl,BYTE PTR es:[bx]
    323e:	83 e2 fc             	and    dx,0xfffc
    3241:	83 ca 04             	or     dx,0x4
    3244:	bf 80 01             	mov    di,0x180
    3247:	be 03 00             	mov    si,0x3
    324a:	80 f9 74             	cmp    cl,0x74
    324d:	75 06                	jne    0x3255
    324f:	81 ca 00 40          	or     dx,0x4000
    3253:	eb 23                	jmp    0x3278
    3255:	80 f9 62             	cmp    cl,0x62
    3258:	75 06                	jne    0x3260
    325a:	81 ca 00 80          	or     dx,0x8000
    325e:	eb 15                	jmp    0x3275
    3260:	b8 55 07             	mov    ax,0x755
    3263:	8e c0                	mov    es,ax
    3265:	26 a1 dc 03          	mov    ax,es:0x3dc
    3269:	25 00 c0             	and    ax,0xc000
    326c:	0b d0                	or     dx,ax
    326e:	8b c2                	mov    ax,dx
    3270:	a9 00 80             	test   ax,0x8000
    3273:	74 03                	je     0x3278
    3275:	83 ce 40             	or     si,0x40
    3278:	b8 55 07             	mov    ax,0x755
    327b:	8e c0                	mov    es,ax
    327d:	26 c7 06 1c 02 00 00 	mov    WORD PTR es:0x21c,0x0
    3284:	26 c7 06 1a 02 e1 48 	mov    WORD PTR es:0x21a,0x48e1
    328b:	c4 5e 08             	les    bx,DWORD PTR [bp+0x8]
    328e:	26 89 17             	mov    WORD PTR es:[bx],dx
    3291:	c4 5e 04             	les    bx,DWORD PTR [bp+0x4]
    3294:	26 89 3f             	mov    WORD PTR es:[bx],di
    3297:	8b c6                	mov    ax,si
    3299:	1f                   	pop    ds
    329a:	5f                   	pop    di
    329b:	5e                   	pop    si
    329c:	5d                   	pop    bp
    329d:	c2 0c 00             	ret    0xc
    32a0:	55                   	push   bp
    32a1:	8b ec                	mov    bp,sp
    32a3:	83 ec 04             	sub    sp,0x4
    32a6:	1e                   	push   ds
    32a7:	b8 55 07             	mov    ax,0x755
    32aa:	8e d8                	mov    ds,ax
    32ac:	ff 76 08             	push   WORD PTR [bp+0x8]
    32af:	ff 76 06             	push   WORD PTR [bp+0x6]
    32b2:	16                   	push   ss
    32b3:	8d 46 fe             	lea    ax,[bp-0x2]
    32b6:	50                   	push   ax
    32b7:	16                   	push   ss
    32b8:	8d 46 fc             	lea    ax,[bp-0x4]
    32bb:	50                   	push   ax
    32bc:	e8 10 ff             	call   0x31cf
    32bf:	c4 5e 0e             	les    bx,DWORD PTR [bp+0xe]
    32c2:	26 89 47 02          	mov    WORD PTR es:[bx+0x2],ax
    32c6:	0b c0                	or     ax,ax
    32c8:	74 2a                	je     0x32f4
    32ca:	26 80 7f 04 00       	cmp    BYTE PTR es:[bx+0x4],0x0
    32cf:	7d 37                	jge    0x3308
    32d1:	ff 76 fc             	push   WORD PTR [bp-0x4]
    32d4:	8b 46 fe             	mov    ax,WORD PTR [bp-0x2]
    32d7:	0b 46 04             	or     ax,WORD PTR [bp+0x4]
    32da:	50                   	push   ax
    32db:	ff 76 0c             	push   WORD PTR [bp+0xc]
    32de:	ff 76 0a             	push   WORD PTR [bp+0xa]
    32e1:	90                   	nop
    32e2:	0e                   	push   cs
    32e3:	e8 ad 08             	call   0x3b93
    32e6:	83 c4 08             	add    sp,0x8
    32e9:	c4 5e 0e             	les    bx,DWORD PTR [bp+0xe]
    32ec:	26 88 47 04          	mov    BYTE PTR es:[bx+0x4],al
    32f0:	0a c0                	or     al,al
    32f2:	7d 14                	jge    0x3308
    32f4:	c4 5e 0e             	les    bx,DWORD PTR [bp+0xe]
    32f7:	26 c6 47 04 ff       	mov    BYTE PTR es:[bx+0x4],0xff
    32fc:	26 c7 47 02 00 00    	mov    WORD PTR es:[bx+0x2],0x0
    3302:	33 d2                	xor    dx,dx
    3304:	33 c0                	xor    ax,ax
    3306:	eb 69                	jmp    0x3371
    3308:	c4 5e 0e             	les    bx,DWORD PTR [bp+0xe]
    330b:	26 8a 47 04          	mov    al,BYTE PTR es:[bx+0x4]
    330f:	98                   	cbw
    3310:	50                   	push   ax
    3311:	90                   	nop
    3312:	0e                   	push   cs
    3313:	e8 6d d3             	call   0x683
    3316:	59                   	pop    cx
    3317:	0b c0                	or     ax,ax
    3319:	74 09                	je     0x3324
    331b:	c4 5e 0e             	les    bx,DWORD PTR [bp+0xe]
    331e:	26 81 4f 02 00 02    	or     WORD PTR es:[bx+0x2],0x200
    3324:	b8 00 02             	mov    ax,0x200
    3327:	50                   	push   ax
    3328:	c4 5e 0e             	les    bx,DWORD PTR [bp+0xe]
    332b:	26 f7 47 02 00 02    	test   WORD PTR es:[bx+0x2],0x200
    3331:	74 05                	je     0x3338
    3333:	b8 01 00             	mov    ax,0x1
    3336:	eb 02                	jmp    0x333a
    3338:	33 c0                	xor    ax,ax
    333a:	50                   	push   ax
    333b:	33 c0                	xor    ax,ax
    333d:	33 d2                	xor    dx,dx
    333f:	50                   	push   ax
    3340:	52                   	push   dx
    3341:	ff 76 10             	push   WORD PTR [bp+0x10]
    3344:	ff 76 0e             	push   WORD PTR [bp+0xe]
    3347:	90                   	nop
    3348:	0e                   	push   cs
    3349:	e8 41 0f             	call   0x428d
    334c:	83 c4 0c             	add    sp,0xc
    334f:	0b c0                	or     ax,ax
    3351:	74 0f                	je     0x3362
    3353:	ff 76 10             	push   WORD PTR [bp+0x10]
    3356:	ff 76 0e             	push   WORD PTR [bp+0xe]
    3359:	90                   	nop
    335a:	0e                   	push   cs
    335b:	e8 7c fb             	call   0x2eda
    335e:	59                   	pop    cx
    335f:	59                   	pop    cx
    3360:	eb a0                	jmp    0x3302
    3362:	c4 5e 0e             	les    bx,DWORD PTR [bp+0xe]
    3365:	26 c7 47 10 00 00    	mov    WORD PTR es:[bx+0x10],0x0
    336b:	8b 56 10             	mov    dx,WORD PTR [bp+0x10]
    336e:	8b 46 0e             	mov    ax,WORD PTR [bp+0xe]
    3371:	1f                   	pop    ds
    3372:	8b e5                	mov    sp,bp
    3374:	5d                   	pop    bp
    3375:	c2 0e 00             	ret    0xe
    3378:	55                   	push   bp
    3379:	8b ec                	mov    bp,sp
    337b:	83 ec 04             	sub    sp,0x4
    337e:	1e                   	push   ds
    337f:	b8 55 07             	mov    ax,0x755
    3382:	8e d8                	mov    ds,ax
    3384:	c7 46 fe 55 07       	mov    WORD PTR [bp-0x2],0x755
    3389:	c7 46 fc 22 02       	mov    WORD PTR [bp-0x4],0x222
    338e:	c4 5e fc             	les    bx,DWORD PTR [bp-0x4]
    3391:	26 80 7f 04 00       	cmp    BYTE PTR es:[bx+0x4],0x0
    3396:	7c 1e                	jl     0x33b6
    3398:	8b 46 fc             	mov    ax,WORD PTR [bp-0x4]
    339b:	83 46 fc 14          	add    WORD PTR [bp-0x4],0x14
    339f:	ba 55 07             	mov    dx,0x755
    33a2:	8e c2                	mov    es,dx
    33a4:	50                   	push   ax
    33a5:	26 a1 b2 03          	mov    ax,es:0x3b2
    33a9:	ba 14 00             	mov    dx,0x14
    33ac:	f7 ea                	imul   dx
    33ae:	05 22 02             	add    ax,0x222
    33b1:	5a                   	pop    dx
    33b2:	3b d0                	cmp    dx,ax
    33b4:	72 d8                	jb     0x338e
    33b6:	c4 5e fc             	les    bx,DWORD PTR [bp-0x4]
    33b9:	26 80 7f 04 00       	cmp    BYTE PTR es:[bx+0x4],0x0
    33be:	7c 06                	jl     0x33c6
    33c0:	33 d2                	xor    dx,dx
    33c2:	33 c0                	xor    ax,ax
    33c4:	eb 06                	jmp    0x33cc
    33c6:	8b 56 fe             	mov    dx,WORD PTR [bp-0x2]
    33c9:	8b 46 fc             	mov    ax,WORD PTR [bp-0x4]
    33cc:	1f                   	pop    ds
    33cd:	8b e5                	mov    sp,bp
    33cf:	5d                   	pop    bp
    33d0:	c3                   	ret
    33d1:	55                   	push   bp
    33d2:	8b ec                	mov    bp,sp
    33d4:	83 ec 04             	sub    sp,0x4
    33d7:	1e                   	push   ds
    33d8:	b8 55 07             	mov    ax,0x755
    33db:	8e d8                	mov    ds,ax
    33dd:	e8 98 ff             	call   0x3378
    33e0:	89 56 fe             	mov    WORD PTR [bp-0x2],dx
    33e3:	89 46 fc             	mov    WORD PTR [bp-0x4],ax
    33e6:	0b c2                	or     ax,dx
    33e8:	75 06                	jne    0x33f0
    33ea:	33 d2                	xor    dx,dx
    33ec:	33 c0                	xor    ax,ax
    33ee:	eb 18                	jmp    0x3408
    33f0:	ff 76 fe             	push   WORD PTR [bp-0x2]
    33f3:	ff 76 fc             	push   WORD PTR [bp-0x4]
    33f6:	ff 76 08             	push   WORD PTR [bp+0x8]
    33f9:	ff 76 06             	push   WORD PTR [bp+0x6]
    33fc:	ff 76 0c             	push   WORD PTR [bp+0xc]
    33ff:	ff 76 0a             	push   WORD PTR [bp+0xa]
    3402:	33 c0                	xor    ax,ax
    3404:	50                   	push   ax
    3405:	e8 98 fe             	call   0x32a0
    3408:	1f                   	pop    ds
    3409:	8b e5                	mov    sp,bp
    340b:	5d                   	pop    bp
    340c:	cb                   	retf
    340d:	55                   	push   bp
    340e:	8b ec                	mov    bp,sp
    3410:	1e                   	push   ds
    3411:	b8 55 07             	mov    ax,0x755
    3414:	8e d8                	mov    ds,ax
    3416:	b8 88 3f             	mov    ax,0x3f88
    3419:	50                   	push   ax
    341a:	ff 76 08             	push   WORD PTR [bp+0x8]
    341d:	ff 76 06             	push   WORD PTR [bp+0x6]
    3420:	ff 76 0c             	push   WORD PTR [bp+0xc]
    3423:	ff 76 0a             	push   WORD PTR [bp+0xa]
    3426:	8d 46 0e             	lea    ax,[bp+0xe]
    3429:	50                   	push   ax
    342a:	e8 48 dd             	call   0x1175
    342d:	1f                   	pop    ds
    342e:	5d                   	pop    bp
    342f:	cb                   	retf
    3430:	55                   	push   bp
    3431:	8b ec                	mov    bp,sp
    3433:	56                   	push   si
    3434:	57                   	push   di
    3435:	1e                   	push   ds
    3436:	b8 55 07             	mov    ax,0x755
    3439:	8e d8                	mov    ds,ax
    343b:	e9 da 00             	jmp    0x3518
    343e:	ff 46 08             	inc    WORD PTR [bp+0x8]
    3441:	c4 5e 04             	les    bx,DWORD PTR [bp+0x4]
    3444:	26 8b 47 06          	mov    ax,WORD PTR es:[bx+0x6]
    3448:	3b 46 08             	cmp    ax,WORD PTR [bp+0x8]
    344b:	76 05                	jbe    0x3452
    344d:	8b 46 08             	mov    ax,WORD PTR [bp+0x8]
    3450:	eb 07                	jmp    0x3459
    3452:	c4 5e 04             	les    bx,DWORD PTR [bp+0x4]
    3455:	26 8b 47 06          	mov    ax,WORD PTR es:[bx+0x6]
    3459:	8b f8                	mov    di,ax
    345b:	c4 5e 04             	les    bx,DWORD PTR [bp+0x4]
    345e:	26 f7 47 02 40 00    	test   WORD PTR es:[bx+0x2],0x40
    3464:	74 6f                	je     0x34d5
    3466:	26 83 7f 06 00       	cmp    WORD PTR es:[bx+0x6],0x0
    346b:	74 68                	je     0x34d5
    346d:	26 8b 47 06          	mov    ax,WORD PTR es:[bx+0x6]
    3471:	3b 46 08             	cmp    ax,WORD PTR [bp+0x8]
    3474:	73 5f                	jae    0x34d5
    3476:	26 83 3f 00          	cmp    WORD PTR es:[bx],0x0
    347a:	75 59                	jne    0x34d5
    347c:	ff 4e 08             	dec    WORD PTR [bp+0x8]
    347f:	33 ff                	xor    di,di
    3481:	eb 0e                	jmp    0x3491
    3483:	c4 5e 04             	les    bx,DWORD PTR [bp+0x4]
    3486:	26 03 7f 06          	add    di,WORD PTR es:[bx+0x6]
    348a:	26 8b 47 06          	mov    ax,WORD PTR es:[bx+0x6]
    348e:	29 46 08             	sub    WORD PTR [bp+0x8],ax
    3491:	c4 5e 04             	les    bx,DWORD PTR [bp+0x4]
    3494:	26 8b 47 06          	mov    ax,WORD PTR es:[bx+0x6]
    3498:	3b 46 08             	cmp    ax,WORD PTR [bp+0x8]
    349b:	76 e6                	jbe    0x3483
    349d:	57                   	push   di
    349e:	ff 76 0c             	push   WORD PTR [bp+0xc]
    34a1:	ff 76 0a             	push   WORD PTR [bp+0xa]
    34a4:	26 8a 47 04          	mov    al,BYTE PTR es:[bx+0x4]
    34a8:	98                   	cbw
    34a9:	50                   	push   ax
    34aa:	90                   	nop
    34ab:	0e                   	push   cs
    34ac:	e8 09 d4             	call   0x8b8
    34af:	83 c4 08             	add    sp,0x8
    34b2:	8b d0                	mov    dx,ax
    34b4:	01 56 0a             	add    WORD PTR [bp+0xa],dx
    34b7:	3b d7                	cmp    dx,di
    34b9:	74 5d                	je     0x3518
    34bb:	8b c7                	mov    ax,di
    34bd:	2b c2                	sub    ax,dx
    34bf:	01 46 08             	add    WORD PTR [bp+0x8],ax
    34c2:	c4 5e 04             	les    bx,DWORD PTR [bp+0x4]
    34c5:	26 83 4f 02 20       	or     WORD PTR es:[bx+0x2],0x20
    34ca:	eb 55                	jmp    0x3521
    34cc:	c4 5e 0a             	les    bx,DWORD PTR [bp+0xa]
    34cf:	26 88 17             	mov    BYTE PTR es:[bx],dl
    34d2:	ff 46 0a             	inc    WORD PTR [bp+0xa]
    34d5:	ff 4e 08             	dec    WORD PTR [bp+0x8]
    34d8:	8b 46 08             	mov    ax,WORD PTR [bp+0x8]
    34db:	0b c0                	or     ax,ax
    34dd:	74 34                	je     0x3513
    34df:	4f                   	dec    di
    34e0:	74 31                	je     0x3513
    34e2:	c4 5e 04             	les    bx,DWORD PTR [bp+0x4]
    34e5:	26 ff 0f             	dec    WORD PTR es:[bx]
    34e8:	7c 15                	jl     0x34ff
    34ea:	26 8b 47 0e          	mov    ax,WORD PTR es:[bx+0xe]
    34ee:	26 8b 77 0c          	mov    si,WORD PTR es:[bx+0xc]
    34f2:	26 ff 47 0c          	inc    WORD PTR es:[bx+0xc]
    34f6:	8e c0                	mov    es,ax
    34f8:	26 8a 04             	mov    al,BYTE PTR es:[si]
    34fb:	b4 00                	mov    ah,0x0
    34fd:	eb 0d                	jmp    0x350c
    34ff:	ff 76 06             	push   WORD PTR [bp+0x6]
    3502:	ff 76 04             	push   WORD PTR [bp+0x4]
    3505:	90                   	nop
    3506:	0e                   	push   cs
    3507:	e8 0b 04             	call   0x3915
    350a:	59                   	pop    cx
    350b:	59                   	pop    cx
    350c:	8b d0                	mov    dx,ax
    350e:	3d ff ff             	cmp    ax,0xffff
    3511:	75 b9                	jne    0x34cc
    3513:	83 fa ff             	cmp    dx,0xffff
    3516:	74 aa                	je     0x34c2
    3518:	83 7e 08 00          	cmp    WORD PTR [bp+0x8],0x0
    351c:	74 03                	je     0x3521
    351e:	e9 1d ff             	jmp    0x343e
    3521:	8b 46 08             	mov    ax,WORD PTR [bp+0x8]
    3524:	1f                   	pop    ds
    3525:	5f                   	pop    di
    3526:	5e                   	pop    si
    3527:	5d                   	pop    bp
    3528:	c2 0a 00             	ret    0xa
    352b:	55                   	push   bp
    352c:	8b ec                	mov    bp,sp
    352e:	83 ec 04             	sub    sp,0x4
    3531:	56                   	push   si
    3532:	57                   	push   di
    3533:	1e                   	push   ds
    3534:	b8 55 07             	mov    ax,0x755
    3537:	8e d8                	mov    ds,ax
    3539:	8b 7e 0a             	mov    di,WORD PTR [bp+0xa]
    353c:	0b ff                	or     di,di
    353e:	75 04                	jne    0x3544
    3540:	33 c0                	xor    ax,ax
    3542:	eb 75                	jmp    0x35b9
    3544:	8b df                	mov    bx,di
    3546:	33 c9                	xor    cx,cx
    3548:	8b 46 0c             	mov    ax,WORD PTR [bp+0xc]
    354b:	33 d2                	xor    dx,dx
    354d:	e8 14 d3             	call   0x864
    3550:	89 56 fe             	mov    WORD PTR [bp-0x2],dx
    3553:	89 46 fc             	mov    WORD PTR [bp-0x4],ax
    3556:	83 fa 01             	cmp    dx,0x1
    3559:	77 25                	ja     0x3580
    355b:	72 04                	jb     0x3561
    355d:	0b c0                	or     ax,ax
    355f:	73 1f                	jae    0x3580
    3561:	ff 76 08             	push   WORD PTR [bp+0x8]
    3564:	ff 76 06             	push   WORD PTR [bp+0x6]
    3567:	ff 76 fc             	push   WORD PTR [bp-0x4]
    356a:	ff 76 10             	push   WORD PTR [bp+0x10]
    356d:	ff 76 0e             	push   WORD PTR [bp+0xe]
    3570:	e8 bd fe             	call   0x3430
    3573:	8b 56 fc             	mov    dx,WORD PTR [bp-0x4]
    3576:	2b d0                	sub    dx,ax
    3578:	52                   	push   dx
    3579:	33 d2                	xor    dx,dx
    357b:	58                   	pop    ax
    357c:	f7 f7                	div    di
    357e:	eb 39                	jmp    0x35b9
    3580:	8b 76 0c             	mov    si,WORD PTR [bp+0xc]
    3583:	46                   	inc    si
    3584:	eb 13                	jmp    0x3599
    3586:	8b df                	mov    bx,di
    3588:	33 c9                	xor    cx,cx
    358a:	8b 56 08             	mov    dx,WORD PTR [bp+0x8]
    358d:	8b 46 06             	mov    ax,WORD PTR [bp+0x6]
    3590:	e8 09 d0             	call   0x59c
    3593:	89 56 08             	mov    WORD PTR [bp+0x8],dx
    3596:	89 46 06             	mov    WORD PTR [bp+0x6],ax
    3599:	4e                   	dec    si
    359a:	8b c6                	mov    ax,si
    359c:	0b c0                	or     ax,ax
    359e:	74 14                	je     0x35b4
    35a0:	ff 76 08             	push   WORD PTR [bp+0x8]
    35a3:	ff 76 06             	push   WORD PTR [bp+0x6]
    35a6:	57                   	push   di
    35a7:	ff 76 10             	push   WORD PTR [bp+0x10]
    35aa:	ff 76 0e             	push   WORD PTR [bp+0xe]
    35ad:	e8 80 fe             	call   0x3430
    35b0:	0b c0                	or     ax,ax
    35b2:	74 d2                	je     0x3586
    35b4:	8b 46 0c             	mov    ax,WORD PTR [bp+0xc]
    35b7:	2b c6                	sub    ax,si
    35b9:	1f                   	pop    ds
    35ba:	5f                   	pop    di
    35bb:	5e                   	pop    si
    35bc:	8b e5                	mov    sp,bp
    35be:	5d                   	pop    bp
    35bf:	cb                   	retf
    35c0:	55                   	push   bp
    35c1:	8b ec                	mov    bp,sp
    35c3:	83 ec 04             	sub    sp,0x4
    35c6:	56                   	push   si
    35c7:	1e                   	push   ds
    35c8:	b8 55 07             	mov    ax,0x755
    35cb:	8e d8                	mov    ds,ax
    35cd:	c4 5e 04             	les    bx,DWORD PTR [bp+0x4]
    35d0:	26 83 3f 00          	cmp    WORD PTR es:[bx],0x0
    35d4:	7d 0c                	jge    0x35e2
    35d6:	26 8b 4f 06          	mov    cx,WORD PTR es:[bx+0x6]
    35da:	26 03 0f             	add    cx,WORD PTR es:[bx]
    35dd:	41                   	inc    cx
    35de:	8b f1                	mov    si,cx
    35e0:	eb 0f                	jmp    0x35f1
    35e2:	c4 5e 04             	les    bx,DWORD PTR [bp+0x4]
    35e5:	26 8b 07             	mov    ax,WORD PTR es:[bx]
    35e8:	99                   	cwd
    35e9:	33 c2                	xor    ax,dx
    35eb:	2b c2                	sub    ax,dx
    35ed:	8b c8                	mov    cx,ax
    35ef:	8b f0                	mov    si,ax
    35f1:	c4 5e 04             	les    bx,DWORD PTR [bp+0x4]
    35f4:	26 f7 47 02 40 00    	test   WORD PTR es:[bx+0x2],0x40
    35fa:	75 43                	jne    0x363f
    35fc:	c4 5e 04             	les    bx,DWORD PTR [bp+0x4]
    35ff:	26 8b 47 0e          	mov    ax,WORD PTR es:[bx+0xe]
    3603:	26 8b 57 0c          	mov    dx,WORD PTR es:[bx+0xc]
    3607:	89 46 fe             	mov    WORD PTR [bp-0x2],ax
    360a:	89 56 fc             	mov    WORD PTR [bp-0x4],dx
    360d:	26 83 3f 00          	cmp    WORD PTR es:[bx],0x0
    3611:	7d 25                	jge    0x3638
    3613:	eb 0d                	jmp    0x3622
    3615:	ff 4e fc             	dec    WORD PTR [bp-0x4]
    3618:	c4 5e fc             	les    bx,DWORD PTR [bp-0x4]
    361b:	26 80 3f 0a          	cmp    BYTE PTR es:[bx],0xa
    361f:	75 01                	jne    0x3622
    3621:	46                   	inc    si
    3622:	8b c1                	mov    ax,cx
    3624:	49                   	dec    cx
    3625:	0b c0                	or     ax,ax
    3627:	75 ec                	jne    0x3615
    3629:	eb 14                	jmp    0x363f
    362b:	c4 5e fc             	les    bx,DWORD PTR [bp-0x4]
    362e:	ff 46 fc             	inc    WORD PTR [bp-0x4]
    3631:	26 80 3f 0a          	cmp    BYTE PTR es:[bx],0xa
    3635:	75 01                	jne    0x3638
    3637:	46                   	inc    si
    3638:	8b c1                	mov    ax,cx
    363a:	49                   	dec    cx
    363b:	0b c0                	or     ax,ax
    363d:	75 ec                	jne    0x362b
    363f:	8b c6                	mov    ax,si
    3641:	1f                   	pop    ds
    3642:	5e                   	pop    si
    3643:	8b e5                	mov    sp,bp
    3645:	5d                   	pop    bp
    3646:	c2 04 00             	ret    0x4
    3649:	55                   	push   bp
    364a:	8b ec                	mov    bp,sp
    364c:	56                   	push   si
    364d:	1e                   	push   ds
    364e:	b8 55 07             	mov    ax,0x755
    3651:	8e d8                	mov    ds,ax
    3653:	8b 76 0e             	mov    si,WORD PTR [bp+0xe]
    3656:	ff 76 08             	push   WORD PTR [bp+0x8]
    3659:	ff 76 06             	push   WORD PTR [bp+0x6]
    365c:	90                   	nop
    365d:	0e                   	push   cs
    365e:	e8 38 f9             	call   0x2f99
    3661:	59                   	pop    cx
    3662:	59                   	pop    cx
    3663:	0b c0                	or     ax,ax
    3665:	74 05                	je     0x366c
    3667:	b8 ff ff             	mov    ax,0xffff
    366a:	eb 60                	jmp    0x36cc
    366c:	83 fe 01             	cmp    si,0x1
    366f:	75 17                	jne    0x3688
    3671:	c4 5e 06             	les    bx,DWORD PTR [bp+0x6]
    3674:	26 83 3f 00          	cmp    WORD PTR es:[bx],0x0
    3678:	7e 0e                	jle    0x3688
    367a:	ff 76 08             	push   WORD PTR [bp+0x8]
    367d:	53                   	push   bx
    367e:	e8 3f ff             	call   0x35c0
    3681:	99                   	cwd
    3682:	29 46 0a             	sub    WORD PTR [bp+0xa],ax
    3685:	19 56 0c             	sbb    WORD PTR [bp+0xc],dx
    3688:	c4 5e 06             	les    bx,DWORD PTR [bp+0x6]
    368b:	26 81 67 02 5f fe    	and    WORD PTR es:[bx+0x2],0xfe5f
    3691:	26 c7 07 00 00       	mov    WORD PTR es:[bx],0x0
    3696:	26 8b 47 0a          	mov    ax,WORD PTR es:[bx+0xa]
    369a:	26 8b 57 08          	mov    dx,WORD PTR es:[bx+0x8]
    369e:	26 89 47 0e          	mov    WORD PTR es:[bx+0xe],ax
    36a2:	26 89 57 0c          	mov    WORD PTR es:[bx+0xc],dx
    36a6:	56                   	push   si
    36a7:	ff 76 0c             	push   WORD PTR [bp+0xc]
    36aa:	ff 76 0a             	push   WORD PTR [bp+0xa]
    36ad:	26 8a 47 04          	mov    al,BYTE PTR es:[bx+0x4]
    36b1:	98                   	cbw
    36b2:	50                   	push   ax
    36b3:	90                   	nop
    36b4:	0e                   	push   cs
    36b5:	e8 93 d0             	call   0x74b
    36b8:	83 c4 08             	add    sp,0x8
    36bb:	83 fa ff             	cmp    dx,0xffff
    36be:	75 0a                	jne    0x36ca
    36c0:	3d ff ff             	cmp    ax,0xffff
    36c3:	75 05                	jne    0x36ca
    36c5:	b8 ff ff             	mov    ax,0xffff
    36c8:	eb 02                	jmp    0x36cc
    36ca:	33 c0                	xor    ax,ax
    36cc:	1f                   	pop    ds
    36cd:	5e                   	pop    si
    36ce:	5d                   	pop    bp
    36cf:	cb                   	retf
    36d0:	55                   	push   bp
    36d1:	8b ec                	mov    bp,sp
    36d3:	83 ec 08             	sub    sp,0x8
    36d6:	1e                   	push   ds
    36d7:	b8 55 07             	mov    ax,0x755
    36da:	8e d8                	mov    ds,ax
    36dc:	b8 01 00             	mov    ax,0x1
    36df:	50                   	push   ax
    36e0:	33 c0                	xor    ax,ax
    36e2:	33 d2                	xor    dx,dx
    36e4:	50                   	push   ax
    36e5:	52                   	push   dx
    36e6:	c4 5e 06             	les    bx,DWORD PTR [bp+0x6]
    36e9:	26 8a 47 04          	mov    al,BYTE PTR es:[bx+0x4]
    36ed:	98                   	cbw
    36ee:	50                   	push   ax
    36ef:	90                   	nop
    36f0:	0e                   	push   cs
    36f1:	e8 57 d0             	call   0x74b
    36f4:	83 c4 08             	add    sp,0x8
    36f7:	89 56 fe             	mov    WORD PTR [bp-0x2],dx
    36fa:	89 46 fc             	mov    WORD PTR [bp-0x4],ax
    36fd:	83 fa ff             	cmp    dx,0xffff
    3700:	75 08                	jne    0x370a
    3702:	3d ff ff             	cmp    ax,0xffff
    3705:	75 03                	jne    0x370a
    3707:	e9 a8 00             	jmp    0x37b2
    370a:	c4 5e 06             	les    bx,DWORD PTR [bp+0x6]
    370d:	26 83 3f 00          	cmp    WORD PTR es:[bx],0x0
    3711:	7c 03                	jl     0x3716
    3713:	e9 8c 00             	jmp    0x37a2
    3716:	26 8a 47 04          	mov    al,BYTE PTR es:[bx+0x4]
    371a:	98                   	cbw
    371b:	d1 e0                	shl    ax,1
    371d:	ba 55 07             	mov    dx,0x755
    3720:	8b d8                	mov    bx,ax
    3722:	8e c2                	mov    es,dx
    3724:	26 f7 87 b4 03 00 08 	test   WORD PTR es:[bx+0x3b4],0x800
    372b:	74 63                	je     0x3790
    372d:	b8 02 00             	mov    ax,0x2
    3730:	50                   	push   ax
    3731:	33 c0                	xor    ax,ax
    3733:	33 d2                	xor    dx,dx
    3735:	50                   	push   ax
    3736:	52                   	push   dx
    3737:	c4 5e 06             	les    bx,DWORD PTR [bp+0x6]
    373a:	26 8a 47 04          	mov    al,BYTE PTR es:[bx+0x4]
    373e:	98                   	cbw
    373f:	50                   	push   ax
    3740:	90                   	nop
    3741:	0e                   	push   cs
    3742:	e8 06 d0             	call   0x74b
    3745:	83 c4 08             	add    sp,0x8
    3748:	89 56 fa             	mov    WORD PTR [bp-0x6],dx
    374b:	89 46 f8             	mov    WORD PTR [bp-0x8],ax
    374e:	83 fa ff             	cmp    dx,0xffff
    3751:	75 05                	jne    0x3758
    3753:	3d ff ff             	cmp    ax,0xffff
    3756:	74 60                	je     0x37b8
    3758:	33 c0                	xor    ax,ax
    375a:	50                   	push   ax
    375b:	ff 76 fe             	push   WORD PTR [bp-0x2]
    375e:	ff 76 fc             	push   WORD PTR [bp-0x4]
    3761:	c4 5e 06             	les    bx,DWORD PTR [bp+0x6]
    3764:	26 8a 47 04          	mov    al,BYTE PTR es:[bx+0x4]
    3768:	98                   	cbw
    3769:	50                   	push   ax
    376a:	90                   	nop
    376b:	0e                   	push   cs
    376c:	e8 dc cf             	call   0x74b
    376f:	83 c4 08             	add    sp,0x8
    3772:	83 fa ff             	cmp    dx,0xffff
    3775:	75 0d                	jne    0x3784
    3777:	3d ff ff             	cmp    ax,0xffff
    377a:	75 08                	jne    0x3784
    377c:	ba ff ff             	mov    dx,0xffff
    377f:	b8 ff ff             	mov    ax,0xffff
    3782:	eb 34                	jmp    0x37b8
    3784:	8b 46 fa             	mov    ax,WORD PTR [bp-0x6]
    3787:	8b 56 f8             	mov    dx,WORD PTR [bp-0x8]
    378a:	89 46 fe             	mov    WORD PTR [bp-0x2],ax
    378d:	89 56 fc             	mov    WORD PTR [bp-0x4],dx
    3790:	ff 76 08             	push   WORD PTR [bp+0x8]
    3793:	ff 76 06             	push   WORD PTR [bp+0x6]
    3796:	e8 27 fe             	call   0x35c0
    3799:	99                   	cwd
    379a:	01 46 fc             	add    WORD PTR [bp-0x4],ax
    379d:	11 56 fe             	adc    WORD PTR [bp-0x2],dx
    37a0:	eb 10                	jmp    0x37b2
    37a2:	ff 76 08             	push   WORD PTR [bp+0x8]
    37a5:	ff 76 06             	push   WORD PTR [bp+0x6]
    37a8:	e8 15 fe             	call   0x35c0
    37ab:	99                   	cwd
    37ac:	29 46 fc             	sub    WORD PTR [bp-0x4],ax
    37af:	19 56 fe             	sbb    WORD PTR [bp-0x2],dx
    37b2:	8b 56 fe             	mov    dx,WORD PTR [bp-0x2]
    37b5:	8b 46 fc             	mov    ax,WORD PTR [bp-0x4]
    37b8:	1f                   	pop    ds
    37b9:	8b e5                	mov    sp,bp
    37bb:	5d                   	pop    bp
    37bc:	cb                   	retf
    37bd:	55                   	push   bp
    37be:	8b ec                	mov    bp,sp
    37c0:	83 ec 04             	sub    sp,0x4
    37c3:	56                   	push   si
    37c4:	57                   	push   di
    37c5:	1e                   	push   ds
    37c6:	b8 55 07             	mov    ax,0x755
    37c9:	8e d8                	mov    ds,ax
    37cb:	8b 7e 0a             	mov    di,WORD PTR [bp+0xa]
    37ce:	0b ff                	or     di,di
    37d0:	74 73                	je     0x3845
    37d2:	8b df                	mov    bx,di
    37d4:	33 c9                	xor    cx,cx
    37d6:	8b 46 0c             	mov    ax,WORD PTR [bp+0xc]
    37d9:	33 d2                	xor    dx,dx
    37db:	e8 86 d0             	call   0x864
    37de:	89 56 fe             	mov    WORD PTR [bp-0x2],dx
    37e1:	89 46 fc             	mov    WORD PTR [bp-0x4],ax
    37e4:	83 fa 01             	cmp    dx,0x1
    37e7:	77 1e                	ja     0x3807
    37e9:	72 04                	jb     0x37ef
    37eb:	0b c0                	or     ax,ax
    37ed:	73 18                	jae    0x3807
    37ef:	ff 76 08             	push   WORD PTR [bp+0x8]
    37f2:	ff 76 06             	push   WORD PTR [bp+0x6]
    37f5:	ff 76 fc             	push   WORD PTR [bp-0x4]
    37f8:	ff 76 10             	push   WORD PTR [bp+0x10]
    37fb:	ff 76 0e             	push   WORD PTR [bp+0xe]
    37fe:	e8 87 07             	call   0x3f88
    3801:	33 d2                	xor    dx,dx
    3803:	f7 f7                	div    di
    3805:	eb 41                	jmp    0x3848
    3807:	33 f6                	xor    si,si
    3809:	3b 76 0c             	cmp    si,WORD PTR [bp+0xc]
    380c:	73 37                	jae    0x3845
    380e:	ff 76 08             	push   WORD PTR [bp+0x8]
    3811:	ff 76 06             	push   WORD PTR [bp+0x6]
    3814:	57                   	push   di
    3815:	ff 76 10             	push   WORD PTR [bp+0x10]
    3818:	ff 76 0e             	push   WORD PTR [bp+0xe]
    381b:	e8 6a 07             	call   0x3f88
    381e:	33 d2                	xor    dx,dx
    3820:	0b d2                	or     dx,dx
    3822:	75 04                	jne    0x3828
    3824:	3b c7                	cmp    ax,di
    3826:	74 04                	je     0x382c
    3828:	8b c6                	mov    ax,si
    382a:	eb 1c                	jmp    0x3848
    382c:	8b df                	mov    bx,di
    382e:	33 c9                	xor    cx,cx
    3830:	8b 56 08             	mov    dx,WORD PTR [bp+0x8]
    3833:	8b 46 06             	mov    ax,WORD PTR [bp+0x6]
    3836:	e8 63 cd             	call   0x59c
    3839:	89 56 08             	mov    WORD PTR [bp+0x8],dx
    383c:	89 46 06             	mov    WORD PTR [bp+0x6],ax
    383f:	46                   	inc    si
    3840:	3b 76 0c             	cmp    si,WORD PTR [bp+0xc]
    3843:	72 c9                	jb     0x380e
    3845:	8b 46 0c             	mov    ax,WORD PTR [bp+0xc]
    3848:	1f                   	pop    ds
    3849:	5f                   	pop    di
    384a:	5e                   	pop    si
    384b:	8b e5                	mov    sp,bp
    384d:	5d                   	pop    bp
    384e:	cb                   	retf
    384f:	55                   	push   bp
    3850:	8b ec                	mov    bp,sp
    3852:	83 ec 04             	sub    sp,0x4
    3855:	56                   	push   si
    3856:	1e                   	push   ds
    3857:	b8 55 07             	mov    ax,0x755
    385a:	8e d8                	mov    ds,ax
    385c:	be 14 00             	mov    si,0x14
    385f:	c7 46 fe 55 07       	mov    WORD PTR [bp-0x2],0x755
    3864:	c7 46 fc 22 02       	mov    WORD PTR [bp-0x4],0x222
    3869:	eb 1e                	jmp    0x3889
    386b:	c4 5e fc             	les    bx,DWORD PTR [bp-0x4]
    386e:	26 8b 47 02          	mov    ax,WORD PTR es:[bx+0x2]
    3872:	25 00 03             	and    ax,0x300
    3875:	3d 00 03             	cmp    ax,0x300
    3878:	75 0b                	jne    0x3885
    387a:	ff 76 fe             	push   WORD PTR [bp-0x2]
    387d:	53                   	push   bx
    387e:	90                   	nop
    387f:	0e                   	push   cs
    3880:	e8 16 f7             	call   0x2f99
    3883:	59                   	pop    cx
    3884:	59                   	pop    cx
    3885:	83 46 fc 14          	add    WORD PTR [bp-0x4],0x14
    3889:	8b c6                	mov    ax,si
    388b:	4e                   	dec    si
    388c:	0b c0                	or     ax,ax
    388e:	75 db                	jne    0x386b
    3890:	1f                   	pop    ds
    3891:	5e                   	pop    si
    3892:	8b e5                	mov    sp,bp
    3894:	5d                   	pop    bp
    3895:	c3                   	ret
    3896:	55                   	push   bp
    3897:	8b ec                	mov    bp,sp
    3899:	1e                   	push   ds
    389a:	b8 55 07             	mov    ax,0x755
    389d:	8e d8                	mov    ds,ax
    389f:	c4 5e 04             	les    bx,DWORD PTR [bp+0x4]
    38a2:	26 f7 47 02 00 02    	test   WORD PTR es:[bx+0x2],0x200
    38a8:	74 03                	je     0x38ad
    38aa:	e8 a2 ff             	call   0x384f
    38ad:	c4 5e 04             	les    bx,DWORD PTR [bp+0x4]
    38b0:	26 ff 77 06          	push   WORD PTR es:[bx+0x6]
    38b4:	26 8b 47 0a          	mov    ax,WORD PTR es:[bx+0xa]
    38b8:	26 8b 57 08          	mov    dx,WORD PTR es:[bx+0x8]
    38bc:	26 89 47 0e          	mov    WORD PTR es:[bx+0xe],ax
    38c0:	26 89 57 0c          	mov    WORD PTR es:[bx+0xc],dx
    38c4:	50                   	push   ax
    38c5:	52                   	push   dx
    38c6:	26 8a 47 04          	mov    al,BYTE PTR es:[bx+0x4]
    38ca:	98                   	cbw
    38cb:	50                   	push   ax
    38cc:	90                   	nop
    38cd:	0e                   	push   cs
    38ce:	e8 cd 08             	call   0x419e
    38d1:	83 c4 08             	add    sp,0x8
    38d4:	c4 5e 04             	les    bx,DWORD PTR [bp+0x4]
    38d7:	26 89 07             	mov    WORD PTR es:[bx],ax
    38da:	0b c0                	or     ax,ax
    38dc:	7e 09                	jle    0x38e7
    38de:	26 83 67 02 df       	and    WORD PTR es:[bx+0x2],0xffdf
    38e3:	33 c0                	xor    ax,ax
    38e5:	eb 29                	jmp    0x3910
    38e7:	c4 5e 04             	les    bx,DWORD PTR [bp+0x4]
    38ea:	26 83 3f 00          	cmp    WORD PTR es:[bx],0x0
    38ee:	75 10                	jne    0x3900
    38f0:	26 8b 47 02          	mov    ax,WORD PTR es:[bx+0x2]
    38f4:	25 7f fe             	and    ax,0xfe7f
    38f7:	0d 20 00             	or     ax,0x20
    38fa:	26 89 47 02          	mov    WORD PTR es:[bx+0x2],ax
    38fe:	eb 0d                	jmp    0x390d
    3900:	c4 5e 04             	les    bx,DWORD PTR [bp+0x4]
    3903:	26 c7 07 00 00       	mov    WORD PTR es:[bx],0x0
    3908:	26 83 4f 02 10       	or     WORD PTR es:[bx+0x2],0x10
    390d:	b8 ff ff             	mov    ax,0xffff
    3910:	1f                   	pop    ds
    3911:	5d                   	pop    bp
    3912:	c2 04 00             	ret    0x4
    3915:	55                   	push   bp
    3916:	8b ec                	mov    bp,sp
    3918:	1e                   	push   ds
    3919:	b8 55 07             	mov    ax,0x755
    391c:	8e d8                	mov    ds,ax
    391e:	c4 5e 06             	les    bx,DWORD PTR [bp+0x6]
    3921:	26 ff 07             	inc    WORD PTR es:[bx]
    3924:	ff 76 08             	push   WORD PTR [bp+0x8]
    3927:	53                   	push   bx
    3928:	0e                   	push   cs
    3929:	e8 08 00             	call   0x3934
    392c:	59                   	pop    cx
    392d:	59                   	pop    cx
    392e:	1f                   	pop    ds
    392f:	5d                   	pop    bp
    3930:	cb                   	retf
    3931:	58                   	pop    ax
    3932:	0e                   	push   cs
    3933:	50                   	push   ax
    3934:	55                   	push   bp
    3935:	8b ec                	mov    bp,sp
    3937:	56                   	push   si
    3938:	1e                   	push   ds
    3939:	b8 55 07             	mov    ax,0x755
    393c:	8e d8                	mov    ds,ax
    393e:	8b 46 06             	mov    ax,WORD PTR [bp+0x6]
    3941:	0b 46 08             	or     ax,WORD PTR [bp+0x8]
    3944:	75 06                	jne    0x394c
    3946:	b8 ff ff             	mov    ax,0xffff
    3949:	e9 d9 00             	jmp    0x3a25
    394c:	c4 5e 06             	les    bx,DWORD PTR [bp+0x6]
    394f:	26 83 3f 00          	cmp    WORD PTR es:[bx],0x0
    3953:	7e 1a                	jle    0x396f
    3955:	c4 5e 06             	les    bx,DWORD PTR [bp+0x6]
    3958:	26 ff 0f             	dec    WORD PTR es:[bx]
    395b:	26 8b 47 0e          	mov    ax,WORD PTR es:[bx+0xe]
    395f:	26 8b 77 0c          	mov    si,WORD PTR es:[bx+0xc]
    3963:	26 ff 47 0c          	inc    WORD PTR es:[bx+0xc]
    3967:	8e c0                	mov    es,ax
    3969:	26 8a 04             	mov    al,BYTE PTR es:[si]
    396c:	e9 b4 00             	jmp    0x3a23
    396f:	c4 5e 06             	les    bx,DWORD PTR [bp+0x6]
    3972:	26 83 3f 00          	cmp    WORD PTR es:[bx],0x0
    3976:	7c 6f                	jl     0x39e7
    3978:	26 f7 47 02 10 01    	test   WORD PTR es:[bx+0x2],0x110
    397e:	75 67                	jne    0x39e7
    3980:	26 f7 47 02 01 00    	test   WORD PTR es:[bx+0x2],0x1
    3986:	74 5f                	je     0x39e7
    3988:	c4 5e 06             	les    bx,DWORD PTR [bp+0x6]
    398b:	26 81 4f 02 80 00    	or     WORD PTR es:[bx+0x2],0x80
    3991:	26 83 7f 06 00       	cmp    WORD PTR es:[bx+0x6],0x0
    3996:	74 0f                	je     0x39a7
    3998:	ff 76 08             	push   WORD PTR [bp+0x8]
    399b:	53                   	push   bx
    399c:	e8 f7 fe             	call   0x3896
    399f:	0b c0                	or     ax,ax
    39a1:	74 b2                	je     0x3955
    39a3:	eb a1                	jmp    0x3946
    39a5:	eb ae                	jmp    0x3955
    39a7:	c4 5e 06             	les    bx,DWORD PTR [bp+0x6]
    39aa:	26 f7 47 02 00 02    	test   WORD PTR es:[bx+0x2],0x200
    39b0:	74 03                	je     0x39b5
    39b2:	e8 9a fe             	call   0x384f
    39b5:	b8 01 00             	mov    ax,0x1
    39b8:	50                   	push   ax
    39b9:	1e                   	push   ds
    39ba:	b8 ca 05             	mov    ax,0x5ca
    39bd:	50                   	push   ax
    39be:	c4 5e 06             	les    bx,DWORD PTR [bp+0x6]
    39c1:	26 8a 47 04          	mov    al,BYTE PTR es:[bx+0x4]
    39c5:	98                   	cbw
    39c6:	50                   	push   ax
    39c7:	90                   	nop
    39c8:	0e                   	push   cs
    39c9:	e8 d2 07             	call   0x419e
    39cc:	83 c4 08             	add    sp,0x8
    39cf:	0b c0                	or     ax,ax
    39d1:	75 33                	jne    0x3a06
    39d3:	c4 5e 06             	les    bx,DWORD PTR [bp+0x6]
    39d6:	26 8a 47 04          	mov    al,BYTE PTR es:[bx+0x4]
    39da:	98                   	cbw
    39db:	50                   	push   ax
    39dc:	90                   	nop
    39dd:	0e                   	push   cs
    39de:	e8 70 f4             	call   0x2e51
    39e1:	59                   	pop    cx
    39e2:	3d 01 00             	cmp    ax,0x1
    39e5:	74 0b                	je     0x39f2
    39e7:	c4 5e 06             	les    bx,DWORD PTR [bp+0x6]
    39ea:	26 83 4f 02 10       	or     WORD PTR es:[bx+0x2],0x10
    39ef:	e9 54 ff             	jmp    0x3946
    39f2:	c4 5e 06             	les    bx,DWORD PTR [bp+0x6]
    39f5:	26 8b 47 02          	mov    ax,WORD PTR es:[bx+0x2]
    39f9:	25 7f fe             	and    ax,0xfe7f
    39fc:	0d 20 00             	or     ax,0x20
    39ff:	26 89 47 02          	mov    WORD PTR es:[bx+0x2],ax
    3a03:	e9 40 ff             	jmp    0x3946
    3a06:	80 3e ca 05 0d       	cmp    BYTE PTR ds:0x5ca,0xd
    3a0b:	75 0b                	jne    0x3a18
    3a0d:	c4 5e 06             	les    bx,DWORD PTR [bp+0x6]
    3a10:	26 f7 47 02 40 00    	test   WORD PTR es:[bx+0x2],0x40
    3a16:	74 8f                	je     0x39a7
    3a18:	c4 5e 06             	les    bx,DWORD PTR [bp+0x6]
    3a1b:	26 83 67 02 df       	and    WORD PTR es:[bx+0x2],0xffdf
    3a20:	a0 ca 05             	mov    al,ds:0x5ca
    3a23:	b4 00                	mov    ah,0x0
    3a25:	1f                   	pop    ds
    3a26:	5e                   	pop    si
    3a27:	5d                   	pop    bp
    3a28:	cb                   	retf
    3a29:	1e                   	push   ds
    3a2a:	b8 55 07             	mov    ax,0x755
    3a2d:	8e d8                	mov    ds,ax
    3a2f:	b8 55 07             	mov    ax,0x755
    3a32:	50                   	push   ax
    3a33:	b8 22 02             	mov    ax,0x222
    3a36:	50                   	push   ax
    3a37:	0e                   	push   cs
    3a38:	e8 f9 fe             	call   0x3934
    3a3b:	59                   	pop    cx
    3a3c:	59                   	pop    cx
    3a3d:	1f                   	pop    ds
    3a3e:	cb                   	retf
    3a3f:	55                   	push   bp
    3a40:	8b ec                	mov    bp,sp
    3a42:	83 ec 44             	sub    sp,0x44
    3a45:	56                   	push   si
    3a46:	1e                   	push   ds
    3a47:	b8 55 07             	mov    ax,0x755
    3a4a:	8e d8                	mov    ds,ax
    3a4c:	8b 76 0a             	mov    si,WORD PTR [bp+0xa]
    3a4f:	90                   	nop
    3a50:	0e                   	push   cs
    3a51:	e8 58 ca             	call   0x4ac
    3a54:	04 41                	add    al,0x41
    3a56:	88 46 bc             	mov    BYTE PTR [bp-0x44],al
    3a59:	c6 46 bd 3a          	mov    BYTE PTR [bp-0x43],0x3a
    3a5d:	c6 46 be 5c          	mov    BYTE PTR [bp-0x42],0x5c
    3a61:	16                   	push   ss
    3a62:	8d 46 bf             	lea    ax,[bp-0x41]
    3a65:	50                   	push   ax
    3a66:	33 c0                	xor    ax,ax
    3a68:	50                   	push   ax
    3a69:	90                   	nop
    3a6a:	0e                   	push   cs
    3a6b:	e8 1a ca             	call   0x488
    3a6e:	83 c4 06             	add    sp,0x6
    3a71:	3d ff ff             	cmp    ax,0xffff
    3a74:	75 06                	jne    0x3a7c
    3a76:	33 d2                	xor    dx,dx
    3a78:	33 c0                	xor    ax,ax
    3a7a:	eb 5e                	jmp    0x3ada
    3a7c:	16                   	push   ss
    3a7d:	8d 46 bc             	lea    ax,[bp-0x44]
    3a80:	50                   	push   ax
    3a81:	90                   	nop
    3a82:	0e                   	push   cs
    3a83:	e8 13 0b             	call   0x4599
    3a86:	59                   	pop    cx
    3a87:	59                   	pop    cx
    3a88:	3b c6                	cmp    ax,si
    3a8a:	72 0e                	jb     0x3a9a
    3a8c:	b8 55 07             	mov    ax,0x755
    3a8f:	8e c0                	mov    es,ax
    3a91:	26 c7 06 7f 00 22 00 	mov    WORD PTR es:0x7f,0x22
    3a98:	eb dc                	jmp    0x3a76
    3a9a:	8b 46 06             	mov    ax,WORD PTR [bp+0x6]
    3a9d:	0b 46 08             	or     ax,WORD PTR [bp+0x8]
    3aa0:	75 1f                	jne    0x3ac1
    3aa2:	56                   	push   si
    3aa3:	90                   	nop
    3aa4:	0e                   	push   cs
    3aa5:	e8 f1 e4             	call   0x1f99
    3aa8:	59                   	pop    cx
    3aa9:	89 56 08             	mov    WORD PTR [bp+0x8],dx
    3aac:	89 46 06             	mov    WORD PTR [bp+0x6],ax
    3aaf:	0b c2                	or     ax,dx
    3ab1:	75 0e                	jne    0x3ac1
    3ab3:	b8 55 07             	mov    ax,0x755
    3ab6:	8e c0                	mov    es,ax
    3ab8:	26 c7 06 7f 00 08 00 	mov    WORD PTR es:0x7f,0x8
    3abf:	eb b5                	jmp    0x3a76
    3ac1:	16                   	push   ss
    3ac2:	8d 46 bc             	lea    ax,[bp-0x44]
    3ac5:	50                   	push   ax
    3ac6:	ff 76 08             	push   WORD PTR [bp+0x8]
    3ac9:	ff 76 06             	push   WORD PTR [bp+0x6]
    3acc:	90                   	nop
    3acd:	0e                   	push   cs
    3ace:	e8 9a 0a             	call   0x456b
    3ad1:	83 c4 08             	add    sp,0x8
    3ad4:	8b 56 08             	mov    dx,WORD PTR [bp+0x8]
    3ad7:	8b 46 06             	mov    ax,WORD PTR [bp+0x6]
    3ada:	1f                   	pop    ds
    3adb:	5e                   	pop    si
    3adc:	8b e5                	mov    sp,bp
    3ade:	5d                   	pop    bp
    3adf:	cb                   	retf
    3ae0:	55                   	push   bp
    3ae1:	8b ec                	mov    bp,sp
    3ae3:	56                   	push   si
    3ae4:	57                   	push   di
    3ae5:	1e                   	push   ds
    3ae6:	b8 55 07             	mov    ax,0x755
    3ae9:	8e d8                	mov    ds,ax
    3aeb:	c4 7e 06             	les    di,DWORD PTR [bp+0x6]
    3aee:	c5 76 0a             	lds    si,DWORD PTR [bp+0xa]
    3af1:	8b 4e 0e             	mov    cx,WORD PTR [bp+0xe]
    3af4:	d1 e9                	shr    cx,1
    3af6:	fc                   	cld
    3af7:	f3 a5                	rep movs WORD PTR es:[di],WORD PTR ds:[si]
    3af9:	73 01                	jae    0x3afc
    3afb:	a4                   	movs   BYTE PTR es:[di],BYTE PTR ds:[si]
    3afc:	8b 56 08             	mov    dx,WORD PTR [bp+0x8]
    3aff:	8b 46 06             	mov    ax,WORD PTR [bp+0x6]
    3b02:	1f                   	pop    ds
    3b03:	5f                   	pop    di
    3b04:	5e                   	pop    si
    3b05:	5d                   	pop    bp
    3b06:	cb                   	retf
    3b07:	55                   	push   bp
    3b08:	8b ec                	mov    bp,sp
    3b0a:	57                   	push   di
    3b0b:	1e                   	push   ds
    3b0c:	b8 55 07             	mov    ax,0x755
    3b0f:	8e d8                	mov    ds,ax
    3b11:	c4 7e 06             	les    di,DWORD PTR [bp+0x6]
    3b14:	8b 4e 0a             	mov    cx,WORD PTR [bp+0xa]
    3b17:	8a 46 0c             	mov    al,BYTE PTR [bp+0xc]
    3b1a:	8a e0                	mov    ah,al
    3b1c:	fc                   	cld
    3b1d:	f7 c7 01 00          	test   di,0x1
    3b21:	74 04                	je     0x3b27
    3b23:	e3 09                	jcxz   0x3b2e
    3b25:	aa                   	stos   BYTE PTR es:[di],al
    3b26:	49                   	dec    cx
    3b27:	d1 e9                	shr    cx,1
    3b29:	f3 ab                	rep stos WORD PTR es:[di],ax
    3b2b:	73 01                	jae    0x3b2e
    3b2d:	aa                   	stos   BYTE PTR es:[di],al
    3b2e:	1f                   	pop    ds
    3b2f:	5f                   	pop    di
    3b30:	5d                   	pop    bp
    3b31:	cb                   	retf
    3b32:	55                   	push   bp
    3b33:	8b ec                	mov    bp,sp
    3b35:	1e                   	push   ds
    3b36:	b8 55 07             	mov    ax,0x755
    3b39:	8e d8                	mov    ds,ax
    3b3b:	8a 46 0a             	mov    al,BYTE PTR [bp+0xa]
    3b3e:	50                   	push   ax
    3b3f:	ff 76 0c             	push   WORD PTR [bp+0xc]
    3b42:	ff 76 08             	push   WORD PTR [bp+0x8]
    3b45:	ff 76 06             	push   WORD PTR [bp+0x6]
    3b48:	0e                   	push   cs
    3b49:	e8 bb ff             	call   0x3b07
    3b4c:	83 c4 08             	add    sp,0x8
    3b4f:	8b 56 08             	mov    dx,WORD PTR [bp+0x8]
    3b52:	8b 46 06             	mov    ax,WORD PTR [bp+0x6]
    3b55:	1f                   	pop    ds
    3b56:	5d                   	pop    bp
    3b57:	cb                   	retf
    3b58:	55                   	push   bp
    3b59:	8b ec                	mov    bp,sp
    3b5b:	1e                   	push   ds
    3b5c:	b8 55 07             	mov    ax,0x755
    3b5f:	8e d8                	mov    ds,ax
    3b61:	1e                   	push   ds
    3b62:	8b 4e 04             	mov    cx,WORD PTR [bp+0x4]
    3b65:	b4 3c                	mov    ah,0x3c
    3b67:	c5 56 06             	lds    dx,DWORD PTR [bp+0x6]
    3b6a:	cd 21                	int    0x21
    3b6c:	1f                   	pop    ds
    3b6d:	72 02                	jb     0x3b71
    3b6f:	eb 04                	jmp    0x3b75
    3b71:	50                   	push   ax
    3b72:	e8 af ca             	call   0x624
    3b75:	1f                   	pop    ds
    3b76:	5d                   	pop    bp
    3b77:	c2 06 00             	ret    0x6
    3b7a:	55                   	push   bp
    3b7b:	8b ec                	mov    bp,sp
    3b7d:	1e                   	push   ds
    3b7e:	b8 55 07             	mov    ax,0x755
    3b81:	8e d8                	mov    ds,ax
    3b83:	8b 5e 04             	mov    bx,WORD PTR [bp+0x4]
    3b86:	2b c9                	sub    cx,cx
    3b88:	2b d2                	sub    dx,dx
    3b8a:	b4 40                	mov    ah,0x40
    3b8c:	cd 21                	int    0x21
    3b8e:	1f                   	pop    ds
    3b8f:	5d                   	pop    bp
    3b90:	c2 02 00             	ret    0x2
    3b93:	55                   	push   bp
    3b94:	8b ec                	mov    bp,sp
    3b96:	83 ec 04             	sub    sp,0x4
    3b99:	56                   	push   si
    3b9a:	57                   	push   di
    3b9b:	1e                   	push   ds
    3b9c:	b8 55 07             	mov    ax,0x755
    3b9f:	8e d8                	mov    ds,ax
    3ba1:	8b 76 0a             	mov    si,WORD PTR [bp+0xa]
    3ba4:	8b 7e 0c             	mov    di,WORD PTR [bp+0xc]
    3ba7:	f7 c6 00 c0          	test   si,0xc000
    3bab:	75 0e                	jne    0x3bbb
    3bad:	b8 55 07             	mov    ax,0x755
    3bb0:	8e c0                	mov    es,ax
    3bb2:	26 a1 dc 03          	mov    ax,es:0x3dc
    3bb6:	25 00 c0             	and    ax,0xc000
    3bb9:	0b f0                	or     si,ax
    3bbb:	33 c0                	xor    ax,ax
    3bbd:	50                   	push   ax
    3bbe:	ff 76 08             	push   WORD PTR [bp+0x8]
    3bc1:	ff 76 06             	push   WORD PTR [bp+0x6]
    3bc4:	90                   	nop
    3bc5:	0e                   	push   cs
    3bc6:	e8 fe f1             	call   0x2dc7
    3bc9:	83 c4 06             	add    sp,0x6
    3bcc:	89 46 fe             	mov    WORD PTR [bp-0x2],ax
    3bcf:	f7 c6 00 01          	test   si,0x100
    3bd3:	75 03                	jne    0x3bd8
    3bd5:	e9 8f 00             	jmp    0x3c67
    3bd8:	b8 55 07             	mov    ax,0x755
    3bdb:	8e c0                	mov    es,ax
    3bdd:	26 23 3e de 03       	and    di,WORD PTR es:0x3de
    3be2:	8b c7                	mov    ax,di
    3be4:	a9 80 01             	test   ax,0x180
    3be7:	75 07                	jne    0x3bf0
    3be9:	b8 01 00             	mov    ax,0x1
    3bec:	50                   	push   ax
    3bed:	e8 34 ca             	call   0x624
    3bf0:	83 7e fe ff          	cmp    WORD PTR [bp-0x2],0xffff
    3bf4:	75 2c                	jne    0x3c22
    3bf6:	b8 55 07             	mov    ax,0x755
    3bf9:	8e c0                	mov    es,ax
    3bfb:	26 83 3e e0 03 02    	cmp    WORD PTR es:0x3e0,0x2
    3c01:	74 0d                	je     0x3c10
    3c03:	8e c0                	mov    es,ax
    3c05:	26 ff 36 e0 03       	push   WORD PTR es:0x3e0
    3c0a:	e8 17 ca             	call   0x624
    3c0d:	e9 0d 01             	jmp    0x3d1d
    3c10:	f7 c7 80 00          	test   di,0x80
    3c14:	74 04                	je     0x3c1a
    3c16:	33 c0                	xor    ax,ax
    3c18:	eb 03                	jmp    0x3c1d
    3c1a:	b8 01 00             	mov    ax,0x1
    3c1d:	89 46 fe             	mov    WORD PTR [bp-0x2],ax
    3c20:	eb 0c                	jmp    0x3c2e
    3c22:	f7 c6 00 04          	test   si,0x400
    3c26:	74 3f                	je     0x3c67
    3c28:	b8 50 00             	mov    ax,0x50
    3c2b:	50                   	push   ax
    3c2c:	eb dc                	jmp    0x3c0a
    3c2e:	f7 c6 f0 00          	test   si,0xf0
    3c32:	74 1e                	je     0x3c52
    3c34:	ff 76 08             	push   WORD PTR [bp+0x8]
    3c37:	ff 76 06             	push   WORD PTR [bp+0x6]
    3c3a:	33 c0                	xor    ax,ax
    3c3c:	50                   	push   ax
    3c3d:	e8 18 ff             	call   0x3b58
    3c40:	8b f8                	mov    di,ax
    3c42:	0b c0                	or     ax,ax
    3c44:	7d 03                	jge    0x3c49
    3c46:	e9 d2 00             	jmp    0x3d1b
    3c49:	57                   	push   di
    3c4a:	90                   	nop
    3c4b:	0e                   	push   cs
    3c4c:	e8 d7 f1             	call   0x2e26
    3c4f:	59                   	pop    cx
    3c50:	eb 15                	jmp    0x3c67
    3c52:	ff 76 08             	push   WORD PTR [bp+0x8]
    3c55:	ff 76 06             	push   WORD PTR [bp+0x6]
    3c58:	ff 76 fe             	push   WORD PTR [bp-0x2]
    3c5b:	e8 fa fe             	call   0x3b58
    3c5e:	8b f8                	mov    di,ax
    3c60:	0b c0                	or     ax,ax
    3c62:	7d 7e                	jge    0x3ce2
    3c64:	e9 b4 00             	jmp    0x3d1b
    3c67:	56                   	push   si
    3c68:	ff 76 08             	push   WORD PTR [bp+0x8]
    3c6b:	ff 76 06             	push   WORD PTR [bp+0x6]
    3c6e:	90                   	nop
    3c6f:	0e                   	push   cs
    3c70:	e8 b1 00             	call   0x3d24
    3c73:	83 c4 06             	add    sp,0x6
    3c76:	8b f8                	mov    di,ax
    3c78:	0b c0                	or     ax,ax
    3c7a:	7c 66                	jl     0x3ce2
    3c7c:	33 c0                	xor    ax,ax
    3c7e:	50                   	push   ax
    3c7f:	57                   	push   di
    3c80:	90                   	nop
    3c81:	0e                   	push   cs
    3c82:	e8 ea e8             	call   0x256f
    3c85:	59                   	pop    cx
    3c86:	59                   	pop    cx
    3c87:	89 46 fc             	mov    WORD PTR [bp-0x4],ax
    3c8a:	a9 80 00             	test   ax,0x80
    3c8d:	74 23                	je     0x3cb2
    3c8f:	81 ce 00 20          	or     si,0x2000
    3c93:	f7 c6 00 80          	test   si,0x8000
    3c97:	74 23                	je     0x3cbc
    3c99:	25 ff 00             	and    ax,0xff
    3c9c:	0d 20 00             	or     ax,0x20
    3c9f:	33 d2                	xor    dx,dx
    3ca1:	52                   	push   dx
    3ca2:	50                   	push   ax
    3ca3:	b8 01 00             	mov    ax,0x1
    3ca6:	50                   	push   ax
    3ca7:	57                   	push   di
    3ca8:	90                   	nop
    3ca9:	0e                   	push   cs
    3caa:	e8 c2 e8             	call   0x256f
    3cad:	83 c4 08             	add    sp,0x8
    3cb0:	eb 0a                	jmp    0x3cbc
    3cb2:	f7 c6 00 02          	test   si,0x200
    3cb6:	74 04                	je     0x3cbc
    3cb8:	57                   	push   di
    3cb9:	e8 be fe             	call   0x3b7a
    3cbc:	f7 46 fe 01 00       	test   WORD PTR [bp-0x2],0x1
    3cc1:	74 1f                	je     0x3ce2
    3cc3:	f7 c6 00 01          	test   si,0x100
    3cc7:	74 19                	je     0x3ce2
    3cc9:	f7 c6 f0 00          	test   si,0xf0
    3ccd:	74 13                	je     0x3ce2
    3ccf:	b8 01 00             	mov    ax,0x1
    3cd2:	50                   	push   ax
    3cd3:	50                   	push   ax
    3cd4:	ff 76 08             	push   WORD PTR [bp+0x8]
    3cd7:	ff 76 06             	push   WORD PTR [bp+0x6]
    3cda:	90                   	nop
    3cdb:	0e                   	push   cs
    3cdc:	e8 e8 f0             	call   0x2dc7
    3cdf:	83 c4 08             	add    sp,0x8
    3ce2:	0b ff                	or     di,di
    3ce4:	7c 35                	jl     0x3d1b
    3ce6:	f7 c6 00 03          	test   si,0x300
    3cea:	74 05                	je     0x3cf1
    3cec:	b8 00 10             	mov    ax,0x1000
    3cef:	eb 02                	jmp    0x3cf3
    3cf1:	33 c0                	xor    ax,ax
    3cf3:	8b d6                	mov    dx,si
    3cf5:	81 e2 ff f8          	and    dx,0xf8ff
    3cf9:	0b d0                	or     dx,ax
    3cfb:	52                   	push   dx
    3cfc:	f7 46 fe 01 00       	test   WORD PTR [bp-0x2],0x1
    3d01:	74 04                	je     0x3d07
    3d03:	33 c0                	xor    ax,ax
    3d05:	eb 03                	jmp    0x3d0a
    3d07:	b8 00 01             	mov    ax,0x100
    3d0a:	5a                   	pop    dx
    3d0b:	0b d0                	or     dx,ax
    3d0d:	8b df                	mov    bx,di
    3d0f:	d1 e3                	shl    bx,1
    3d11:	b8 55 07             	mov    ax,0x755
    3d14:	8e c0                	mov    es,ax
    3d16:	26 89 97 b4 03       	mov    WORD PTR es:[bx+0x3b4],dx
    3d1b:	8b c7                	mov    ax,di
    3d1d:	1f                   	pop    ds
    3d1e:	5f                   	pop    di
    3d1f:	5e                   	pop    si
    3d20:	8b e5                	mov    sp,bp
    3d22:	5d                   	pop    bp
    3d23:	cb                   	retf
    3d24:	55                   	push   bp
    3d25:	8b ec                	mov    bp,sp
    3d27:	83 ec 02             	sub    sp,0x2
    3d2a:	1e                   	push   ds
    3d2b:	b8 55 07             	mov    ax,0x755
    3d2e:	8e d8                	mov    ds,ax
    3d30:	b0 01                	mov    al,0x1
    3d32:	8b 4e 0a             	mov    cx,WORD PTR [bp+0xa]
    3d35:	f7 c1 02 00          	test   cx,0x2
    3d39:	75 0a                	jne    0x3d45
    3d3b:	b0 02                	mov    al,0x2
    3d3d:	f7 c1 04 00          	test   cx,0x4
    3d41:	75 02                	jne    0x3d45
    3d43:	b0 00                	mov    al,0x0
    3d45:	1e                   	push   ds
    3d46:	c5 56 06             	lds    dx,DWORD PTR [bp+0x6]
    3d49:	b1 f0                	mov    cl,0xf0
    3d4b:	22 4e 0a             	and    cl,BYTE PTR [bp+0xa]
    3d4e:	0a c1                	or     al,cl
    3d50:	b4 3d                	mov    ah,0x3d
    3d52:	cd 21                	int    0x21
    3d54:	1f                   	pop    ds
    3d55:	72 20                	jb     0x3d77
    3d57:	89 46 fe             	mov    WORD PTR [bp-0x2],ax
    3d5a:	8b 46 0a             	mov    ax,WORD PTR [bp+0xa]
    3d5d:	25 ff b8             	and    ax,0xb8ff
    3d60:	0d 00 80             	or     ax,0x8000
    3d63:	8b 5e fe             	mov    bx,WORD PTR [bp-0x2]
    3d66:	d1 e3                	shl    bx,1
    3d68:	ba 55 07             	mov    dx,0x755
    3d6b:	8e c2                	mov    es,dx
    3d6d:	26 89 87 b4 03       	mov    WORD PTR es:[bx+0x3b4],ax
    3d72:	8b 46 fe             	mov    ax,WORD PTR [bp-0x2]
    3d75:	eb 04                	jmp    0x3d7b
    3d77:	50                   	push   ax
    3d78:	e8 a9 c8             	call   0x624
    3d7b:	1f                   	pop    ds
    3d7c:	8b e5                	mov    sp,bp
    3d7e:	5d                   	pop    bp
    3d7f:	cb                   	retf
    3d80:	55                   	push   bp
    3d81:	8b ec                	mov    bp,sp
    3d83:	1e                   	push   ds
    3d84:	b8 55 07             	mov    ax,0x755
    3d87:	8e d8                	mov    ds,ax
    3d89:	b8 88 3f             	mov    ax,0x3f88
    3d8c:	50                   	push   ax
    3d8d:	b8 55 07             	mov    ax,0x755
    3d90:	50                   	push   ax
    3d91:	b8 36 02             	mov    ax,0x236
    3d94:	50                   	push   ax
    3d95:	ff 76 08             	push   WORD PTR [bp+0x8]
    3d98:	ff 76 06             	push   WORD PTR [bp+0x6]
    3d9b:	8d 46 0a             	lea    ax,[bp+0xa]
    3d9e:	50                   	push   ax
    3d9f:	e8 d3 d3             	call   0x1175
    3da2:	1f                   	pop    ds
    3da3:	5d                   	pop    bp
    3da4:	cb                   	retf
    3da5:	55                   	push   bp
    3da6:	8b ec                	mov    bp,sp
    3da8:	1e                   	push   ds
    3da9:	b8 55 07             	mov    ax,0x755
    3dac:	8e d8                	mov    ds,ax
    3dae:	c4 5e 08             	les    bx,DWORD PTR [bp+0x8]
    3db1:	26 ff 0f             	dec    WORD PTR es:[bx]
    3db4:	ff 76 0a             	push   WORD PTR [bp+0xa]
    3db7:	53                   	push   bx
    3db8:	8a 46 06             	mov    al,BYTE PTR [bp+0x6]
    3dbb:	98                   	cbw
    3dbc:	50                   	push   ax
    3dbd:	90                   	nop
    3dbe:	0e                   	push   cs
    3dbf:	e8 06 00             	call   0x3dc8
    3dc2:	83 c4 06             	add    sp,0x6
    3dc5:	1f                   	pop    ds
    3dc6:	5d                   	pop    bp
    3dc7:	cb                   	retf
    3dc8:	55                   	push   bp
    3dc9:	8b ec                	mov    bp,sp
    3dcb:	56                   	push   si
    3dcc:	1e                   	push   ds
    3dcd:	b8 55 07             	mov    ax,0x755
    3dd0:	8e d8                	mov    ds,ax
    3dd2:	8a 46 06             	mov    al,BYTE PTR [bp+0x6]
    3dd5:	a2 a3 05             	mov    ds:0x5a3,al
    3dd8:	c4 5e 08             	les    bx,DWORD PTR [bp+0x8]
    3ddb:	26 83 3f ff          	cmp    WORD PTR es:[bx],0xffff
    3ddf:	7d 54                	jge    0x3e35
    3de1:	26 ff 07             	inc    WORD PTR es:[bx]
    3de4:	26 8b 47 0e          	mov    ax,WORD PTR es:[bx+0xe]
    3de8:	26 8b 77 0c          	mov    si,WORD PTR es:[bx+0xc]
    3dec:	26 ff 47 0c          	inc    WORD PTR es:[bx+0xc]
    3df0:	8a 16 a3 05          	mov    dl,BYTE PTR ds:0x5a3
    3df4:	8e c0                	mov    es,ax
    3df6:	26 88 14             	mov    BYTE PTR es:[si],dl
    3df9:	8e 46 0a             	mov    es,WORD PTR [bp+0xa]
    3dfc:	26 f7 47 02 08 00    	test   WORD PTR es:[bx+0x2],0x8
    3e02:	75 03                	jne    0x3e07
    3e04:	e9 5a 01             	jmp    0x3f61
    3e07:	80 3e a3 05 0a       	cmp    BYTE PTR ds:0x5a3,0xa
    3e0c:	74 0a                	je     0x3e18
    3e0e:	80 3e a3 05 0d       	cmp    BYTE PTR ds:0x5a3,0xd
    3e13:	74 03                	je     0x3e18
    3e15:	e9 49 01             	jmp    0x3f61
    3e18:	ff 76 0a             	push   WORD PTR [bp+0xa]
    3e1b:	ff 76 08             	push   WORD PTR [bp+0x8]
    3e1e:	90                   	nop
    3e1f:	0e                   	push   cs
    3e20:	e8 76 f1             	call   0x2f99
    3e23:	59                   	pop    cx
    3e24:	59                   	pop    cx
    3e25:	0b c0                	or     ax,ax
    3e27:	75 03                	jne    0x3e2c
    3e29:	e9 35 01             	jmp    0x3f61
    3e2c:	b8 ff ff             	mov    ax,0xffff
    3e2f:	e9 34 01             	jmp    0x3f66
    3e32:	e9 2c 01             	jmp    0x3f61
    3e35:	c4 5e 08             	les    bx,DWORD PTR [bp+0x8]
    3e38:	26 f7 47 02 90 00    	test   WORD PTR es:[bx+0x2],0x90
    3e3e:	75 08                	jne    0x3e48
    3e40:	26 f7 47 02 02 00    	test   WORD PTR es:[bx+0x2],0x2
    3e46:	75 0a                	jne    0x3e52
    3e48:	c4 5e 08             	les    bx,DWORD PTR [bp+0x8]
    3e4b:	26 83 4f 02 10       	or     WORD PTR es:[bx+0x2],0x10
    3e50:	eb da                	jmp    0x3e2c
    3e52:	c4 5e 08             	les    bx,DWORD PTR [bp+0x8]
    3e55:	26 81 4f 02 00 01    	or     WORD PTR es:[bx+0x2],0x100
    3e5b:	26 83 7f 06 00       	cmp    WORD PTR es:[bx+0x6],0x0
    3e60:	74 6f                	je     0x3ed1
    3e62:	26 83 3f 00          	cmp    WORD PTR es:[bx],0x0
    3e66:	74 0f                	je     0x3e77
    3e68:	ff 76 0a             	push   WORD PTR [bp+0xa]
    3e6b:	53                   	push   bx
    3e6c:	90                   	nop
    3e6d:	0e                   	push   cs
    3e6e:	e8 28 f1             	call   0x2f99
    3e71:	59                   	pop    cx
    3e72:	59                   	pop    cx
    3e73:	0b c0                	or     ax,ax
    3e75:	75 b5                	jne    0x3e2c
    3e77:	c4 5e 08             	les    bx,DWORD PTR [bp+0x8]
    3e7a:	26 8b 47 06          	mov    ax,WORD PTR es:[bx+0x6]
    3e7e:	f7 d8                	neg    ax
    3e80:	26 89 07             	mov    WORD PTR es:[bx],ax
    3e83:	26 8b 47 0e          	mov    ax,WORD PTR es:[bx+0xe]
    3e87:	26 8b 77 0c          	mov    si,WORD PTR es:[bx+0xc]
    3e8b:	26 ff 47 0c          	inc    WORD PTR es:[bx+0xc]
    3e8f:	8a 16 a3 05          	mov    dl,BYTE PTR ds:0x5a3
    3e93:	8e c0                	mov    es,ax
    3e95:	26 88 14             	mov    BYTE PTR es:[si],dl
    3e98:	8e 46 0a             	mov    es,WORD PTR [bp+0xa]
    3e9b:	26 f7 47 02 08 00    	test   WORD PTR es:[bx+0x2],0x8
    3ea1:	75 03                	jne    0x3ea6
    3ea3:	e9 bb 00             	jmp    0x3f61
    3ea6:	80 3e a3 05 0a       	cmp    BYTE PTR ds:0x5a3,0xa
    3eab:	74 0a                	je     0x3eb7
    3ead:	80 3e a3 05 0d       	cmp    BYTE PTR ds:0x5a3,0xd
    3eb2:	74 03                	je     0x3eb7
    3eb4:	e9 aa 00             	jmp    0x3f61
    3eb7:	ff 76 0a             	push   WORD PTR [bp+0xa]
    3eba:	ff 76 08             	push   WORD PTR [bp+0x8]
    3ebd:	90                   	nop
    3ebe:	0e                   	push   cs
    3ebf:	e8 d7 f0             	call   0x2f99
    3ec2:	59                   	pop    cx
    3ec3:	59                   	pop    cx
    3ec4:	0b c0                	or     ax,ax
    3ec6:	75 03                	jne    0x3ecb
    3ec8:	e9 96 00             	jmp    0x3f61
    3ecb:	e9 5e ff             	jmp    0x3e2c
    3ece:	e9 90 00             	jmp    0x3f61
    3ed1:	c4 5e 08             	les    bx,DWORD PTR [bp+0x8]
    3ed4:	26 8a 47 04          	mov    al,BYTE PTR es:[bx+0x4]
    3ed8:	98                   	cbw
    3ed9:	d1 e0                	shl    ax,1
    3edb:	ba 55 07             	mov    dx,0x755
    3ede:	8b d8                	mov    bx,ax
    3ee0:	8e c2                	mov    es,dx
    3ee2:	26 f7 87 b4 03 00 08 	test   WORD PTR es:[bx+0x3b4],0x800
    3ee9:	74 1b                	je     0x3f06
    3eeb:	b8 02 00             	mov    ax,0x2
    3eee:	50                   	push   ax
    3eef:	33 c0                	xor    ax,ax
    3ef1:	33 d2                	xor    dx,dx
    3ef3:	50                   	push   ax
    3ef4:	52                   	push   dx
    3ef5:	c4 5e 08             	les    bx,DWORD PTR [bp+0x8]
    3ef8:	26 8a 47 04          	mov    al,BYTE PTR es:[bx+0x4]
    3efc:	98                   	cbw
    3efd:	50                   	push   ax
    3efe:	90                   	nop
    3eff:	0e                   	push   cs
    3f00:	e8 48 c8             	call   0x74b
    3f03:	83 c4 08             	add    sp,0x8
    3f06:	80 3e a3 05 0a       	cmp    BYTE PTR ds:0x5a3,0xa
    3f0b:	75 27                	jne    0x3f34
    3f0d:	c4 5e 08             	les    bx,DWORD PTR [bp+0x8]
    3f10:	26 f7 47 02 40 00    	test   WORD PTR es:[bx+0x2],0x40
    3f16:	75 1c                	jne    0x3f34
    3f18:	b8 01 00             	mov    ax,0x1
    3f1b:	50                   	push   ax
    3f1c:	1e                   	push   ds
    3f1d:	b8 a2 05             	mov    ax,0x5a2
    3f20:	50                   	push   ax
    3f21:	26 8a 47 04          	mov    al,BYTE PTR es:[bx+0x4]
    3f25:	98                   	cbw
    3f26:	50                   	push   ax
    3f27:	90                   	nop
    3f28:	0e                   	push   cs
    3f29:	e8 66 09             	call   0x4892
    3f2c:	83 c4 08             	add    sp,0x8
    3f2f:	3d 01 00             	cmp    ax,0x1
    3f32:	75 1f                	jne    0x3f53
    3f34:	b8 01 00             	mov    ax,0x1
    3f37:	50                   	push   ax
    3f38:	1e                   	push   ds
    3f39:	b8 a3 05             	mov    ax,0x5a3
    3f3c:	50                   	push   ax
    3f3d:	c4 5e 08             	les    bx,DWORD PTR [bp+0x8]
    3f40:	26 8a 47 04          	mov    al,BYTE PTR es:[bx+0x4]
    3f44:	98                   	cbw
    3f45:	50                   	push   ax
    3f46:	90                   	nop
    3f47:	0e                   	push   cs
    3f48:	e8 47 09             	call   0x4892
    3f4b:	83 c4 08             	add    sp,0x8
    3f4e:	3d 01 00             	cmp    ax,0x1
    3f51:	74 0e                	je     0x3f61
    3f53:	c4 5e 08             	les    bx,DWORD PTR [bp+0x8]
    3f56:	26 f7 47 02 00 02    	test   WORD PTR es:[bx+0x2],0x200
    3f5c:	75 03                	jne    0x3f61
    3f5e:	e9 e7 fe             	jmp    0x3e48
    3f61:	a0 a3 05             	mov    al,ds:0x5a3
    3f64:	b4 00                	mov    ah,0x0
    3f66:	1f                   	pop    ds
    3f67:	5e                   	pop    si
    3f68:	5d                   	pop    bp
    3f69:	cb                   	retf
    3f6a:	55                   	push   bp
    3f6b:	8b ec                	mov    bp,sp
    3f6d:	1e                   	push   ds
    3f6e:	b8 55 07             	mov    ax,0x755
    3f71:	8e d8                	mov    ds,ax
    3f73:	b8 55 07             	mov    ax,0x755
    3f76:	50                   	push   ax
    3f77:	b8 36 02             	mov    ax,0x236
    3f7a:	50                   	push   ax
    3f7b:	ff 76 06             	push   WORD PTR [bp+0x6]
    3f7e:	0e                   	push   cs
    3f7f:	e8 46 fe             	call   0x3dc8
    3f82:	83 c4 06             	add    sp,0x6
    3f85:	1f                   	pop    ds
    3f86:	5d                   	pop    bp
    3f87:	cb                   	retf
    3f88:	55                   	push   bp
    3f89:	8b ec                	mov    bp,sp
    3f8b:	83 ec 02             	sub    sp,0x2
    3f8e:	56                   	push   si
    3f8f:	57                   	push   di
    3f90:	1e                   	push   ds
    3f91:	b8 55 07             	mov    ax,0x755
    3f94:	8e d8                	mov    ds,ax
    3f96:	8b 7e 08             	mov    di,WORD PTR [bp+0x8]
    3f99:	89 7e fe             	mov    WORD PTR [bp-0x2],di
    3f9c:	c4 5e 04             	les    bx,DWORD PTR [bp+0x4]
    3f9f:	26 f7 47 02 08 00    	test   WORD PTR es:[bx+0x2],0x8
    3fa5:	74 2e                	je     0x3fd5
    3fa7:	eb 22                	jmp    0x3fcb
    3fa9:	ff 76 06             	push   WORD PTR [bp+0x6]
    3fac:	ff 76 04             	push   WORD PTR [bp+0x4]
    3faf:	c4 5e 0a             	les    bx,DWORD PTR [bp+0xa]
    3fb2:	ff 46 0a             	inc    WORD PTR [bp+0xa]
    3fb5:	26 8a 07             	mov    al,BYTE PTR es:[bx]
    3fb8:	98                   	cbw
    3fb9:	50                   	push   ax
    3fba:	0e                   	push   cs
    3fbb:	e8 0a fe             	call   0x3dc8
    3fbe:	83 c4 06             	add    sp,0x6
    3fc1:	3d ff ff             	cmp    ax,0xffff
    3fc4:	75 05                	jne    0x3fcb
    3fc6:	33 c0                	xor    ax,ax
    3fc8:	e9 ca 01             	jmp    0x4195
    3fcb:	8b c7                	mov    ax,di
    3fcd:	4f                   	dec    di
    3fce:	0b c0                	or     ax,ax
    3fd0:	75 d7                	jne    0x3fa9
    3fd2:	e9 bd 01             	jmp    0x4192
    3fd5:	c4 5e 04             	les    bx,DWORD PTR [bp+0x4]
    3fd8:	26 f7 47 02 40 00    	test   WORD PTR es:[bx+0x2],0x40
    3fde:	75 03                	jne    0x3fe3
    3fe0:	e9 34 01             	jmp    0x4117
    3fe3:	26 83 7f 06 00       	cmp    WORD PTR es:[bx+0x6],0x0
    3fe8:	75 03                	jne    0x3fed
    3fea:	e9 d1 00             	jmp    0x40be
    3fed:	26 39 7f 06          	cmp    WORD PTR es:[bx+0x6],di
    3ff1:	73 6f                	jae    0x4062
    3ff3:	26 83 3f 00          	cmp    WORD PTR es:[bx],0x0
    3ff7:	74 0f                	je     0x4008
    3ff9:	ff 76 06             	push   WORD PTR [bp+0x6]
    3ffc:	53                   	push   bx
    3ffd:	90                   	nop
    3ffe:	0e                   	push   cs
    3fff:	e8 97 ef             	call   0x2f99
    4002:	59                   	pop    cx
    4003:	59                   	pop    cx
    4004:	0b c0                	or     ax,ax
    4006:	75 be                	jne    0x3fc6
    4008:	c4 5e 04             	les    bx,DWORD PTR [bp+0x4]
    400b:	26 8a 47 04          	mov    al,BYTE PTR es:[bx+0x4]
    400f:	98                   	cbw
    4010:	d1 e0                	shl    ax,1
    4012:	ba 55 07             	mov    dx,0x755
    4015:	8b d8                	mov    bx,ax
    4017:	8e c2                	mov    es,dx
    4019:	26 f7 87 b4 03 00 08 	test   WORD PTR es:[bx+0x3b4],0x800
    4020:	74 1b                	je     0x403d
    4022:	b8 02 00             	mov    ax,0x2
    4025:	50                   	push   ax
    4026:	33 c0                	xor    ax,ax
    4028:	33 d2                	xor    dx,dx
    402a:	50                   	push   ax
    402b:	52                   	push   dx
    402c:	c4 5e 04             	les    bx,DWORD PTR [bp+0x4]
    402f:	26 8a 47 04          	mov    al,BYTE PTR es:[bx+0x4]
    4033:	98                   	cbw
    4034:	50                   	push   ax
    4035:	90                   	nop
    4036:	0e                   	push   cs
    4037:	e8 11 c7             	call   0x74b
    403a:	83 c4 08             	add    sp,0x8
    403d:	57                   	push   di
    403e:	ff 76 0c             	push   WORD PTR [bp+0xc]
    4041:	ff 76 0a             	push   WORD PTR [bp+0xa]
    4044:	c4 5e 04             	les    bx,DWORD PTR [bp+0x4]
    4047:	26 8a 47 04          	mov    al,BYTE PTR es:[bx+0x4]
    404b:	98                   	cbw
    404c:	50                   	push   ax
    404d:	90                   	nop
    404e:	0e                   	push   cs
    404f:	e8 40 08             	call   0x4892
    4052:	83 c4 08             	add    sp,0x8
    4055:	3b c7                	cmp    ax,di
    4057:	75 03                	jne    0x405c
    4059:	e9 36 01             	jmp    0x4192
    405c:	e9 67 ff             	jmp    0x3fc6
    405f:	e9 30 01             	jmp    0x4192
    4062:	c4 5e 04             	les    bx,DWORD PTR [bp+0x4]
    4065:	26 8b 07             	mov    ax,WORD PTR es:[bx]
    4068:	03 c7                	add    ax,di
    406a:	7c 26                	jl     0x4092
    406c:	26 83 3f 00          	cmp    WORD PTR es:[bx],0x0
    4070:	75 0c                	jne    0x407e
    4072:	b8 ff ff             	mov    ax,0xffff
    4075:	26 2b 47 06          	sub    ax,WORD PTR es:[bx+0x6]
    4079:	26 89 07             	mov    WORD PTR es:[bx],ax
    407c:	eb 14                	jmp    0x4092
    407e:	ff 76 06             	push   WORD PTR [bp+0x6]
    4081:	ff 76 04             	push   WORD PTR [bp+0x4]
    4084:	90                   	nop
    4085:	0e                   	push   cs
    4086:	e8 10 ef             	call   0x2f99
    4089:	59                   	pop    cx
    408a:	59                   	pop    cx
    408b:	0b c0                	or     ax,ax
    408d:	74 03                	je     0x4092
    408f:	e9 34 ff             	jmp    0x3fc6
    4092:	57                   	push   di
    4093:	ff 76 0c             	push   WORD PTR [bp+0xc]
    4096:	ff 76 0a             	push   WORD PTR [bp+0xa]
    4099:	c4 5e 04             	les    bx,DWORD PTR [bp+0x4]
    409c:	26 ff 77 0e          	push   WORD PTR es:[bx+0xe]
    40a0:	26 ff 77 0c          	push   WORD PTR es:[bx+0xc]
    40a4:	90                   	nop
    40a5:	0e                   	push   cs
    40a6:	e8 37 fa             	call   0x3ae0
    40a9:	83 c4 0a             	add    sp,0xa
    40ac:	c4 5e 04             	les    bx,DWORD PTR [bp+0x4]
    40af:	26 8b 07             	mov    ax,WORD PTR es:[bx]
    40b2:	03 c7                	add    ax,di
    40b4:	26 89 07             	mov    WORD PTR es:[bx],ax
    40b7:	26 01 7f 0c          	add    WORD PTR es:[bx+0xc],di
    40bb:	e9 d4 00             	jmp    0x4192
    40be:	c4 5e 04             	les    bx,DWORD PTR [bp+0x4]
    40c1:	26 8a 47 04          	mov    al,BYTE PTR es:[bx+0x4]
    40c5:	98                   	cbw
    40c6:	d1 e0                	shl    ax,1
    40c8:	ba 55 07             	mov    dx,0x755
    40cb:	8b d8                	mov    bx,ax
    40cd:	8e c2                	mov    es,dx
    40cf:	26 f7 87 b4 03 00 08 	test   WORD PTR es:[bx+0x3b4],0x800
    40d6:	74 1b                	je     0x40f3
    40d8:	b8 02 00             	mov    ax,0x2
    40db:	50                   	push   ax
    40dc:	33 c0                	xor    ax,ax
    40de:	33 d2                	xor    dx,dx
    40e0:	50                   	push   ax
    40e1:	52                   	push   dx
    40e2:	c4 5e 04             	les    bx,DWORD PTR [bp+0x4]
    40e5:	26 8a 47 04          	mov    al,BYTE PTR es:[bx+0x4]
    40e9:	98                   	cbw
    40ea:	50                   	push   ax
    40eb:	90                   	nop
    40ec:	0e                   	push   cs
    40ed:	e8 5b c6             	call   0x74b
    40f0:	83 c4 08             	add    sp,0x8
    40f3:	57                   	push   di
    40f4:	ff 76 0c             	push   WORD PTR [bp+0xc]
    40f7:	ff 76 0a             	push   WORD PTR [bp+0xa]
    40fa:	c4 5e 04             	les    bx,DWORD PTR [bp+0x4]
    40fd:	26 8a 47 04          	mov    al,BYTE PTR es:[bx+0x4]
    4101:	98                   	cbw
    4102:	50                   	push   ax
    4103:	90                   	nop
    4104:	0e                   	push   cs
    4105:	e8 8a 07             	call   0x4892
    4108:	83 c4 08             	add    sp,0x8
    410b:	3b c7                	cmp    ax,di
    410d:	75 03                	jne    0x4112
    410f:	e9 80 00             	jmp    0x4192
    4112:	e9 b1 fe             	jmp    0x3fc6
    4115:	eb 7b                	jmp    0x4192
    4117:	c4 5e 04             	les    bx,DWORD PTR [bp+0x4]
    411a:	26 83 7f 06 00       	cmp    WORD PTR es:[bx+0x6],0x0
    411f:	74 52                	je     0x4173
    4121:	eb 47                	jmp    0x416a
    4123:	c4 5e 04             	les    bx,DWORD PTR [bp+0x4]
    4126:	26 ff 07             	inc    WORD PTR es:[bx]
    4129:	7d 20                	jge    0x414b
    412b:	26 8b 47 0e          	mov    ax,WORD PTR es:[bx+0xe]
    412f:	26 8b 77 0c          	mov    si,WORD PTR es:[bx+0xc]
    4133:	26 ff 47 0c          	inc    WORD PTR es:[bx+0xc]
    4137:	c4 5e 0a             	les    bx,DWORD PTR [bp+0xa]
    413a:	ff 46 0a             	inc    WORD PTR [bp+0xa]
    413d:	26 8a 17             	mov    dl,BYTE PTR es:[bx]
    4140:	8e c0                	mov    es,ax
    4142:	26 88 14             	mov    BYTE PTR es:[si],dl
    4145:	8a c2                	mov    al,dl
    4147:	b4 00                	mov    ah,0x0
    4149:	eb 17                	jmp    0x4162
    414b:	ff 76 06             	push   WORD PTR [bp+0x6]
    414e:	ff 76 04             	push   WORD PTR [bp+0x4]
    4151:	c4 5e 0a             	les    bx,DWORD PTR [bp+0xa]
    4154:	ff 46 0a             	inc    WORD PTR [bp+0xa]
    4157:	26 8a 07             	mov    al,BYTE PTR es:[bx]
    415a:	50                   	push   ax
    415b:	0e                   	push   cs
    415c:	e8 46 fc             	call   0x3da5
    415f:	83 c4 06             	add    sp,0x6
    4162:	3d ff ff             	cmp    ax,0xffff
    4165:	75 03                	jne    0x416a
    4167:	e9 5c fe             	jmp    0x3fc6
    416a:	8b c7                	mov    ax,di
    416c:	4f                   	dec    di
    416d:	0b c0                	or     ax,ax
    416f:	75 b2                	jne    0x4123
    4171:	eb 1f                	jmp    0x4192
    4173:	57                   	push   di
    4174:	ff 76 0c             	push   WORD PTR [bp+0xc]
    4177:	ff 76 0a             	push   WORD PTR [bp+0xa]
    417a:	c4 5e 04             	les    bx,DWORD PTR [bp+0x4]
    417d:	26 8a 47 04          	mov    al,BYTE PTR es:[bx+0x4]
    4181:	98                   	cbw
    4182:	50                   	push   ax
    4183:	90                   	nop
    4184:	0e                   	push   cs
    4185:	e8 9a 05             	call   0x4722
    4188:	83 c4 08             	add    sp,0x8
    418b:	3b c7                	cmp    ax,di
    418d:	74 03                	je     0x4192
    418f:	e9 34 fe             	jmp    0x3fc6
    4192:	8b 46 fe             	mov    ax,WORD PTR [bp-0x2]
    4195:	1f                   	pop    ds
    4196:	5f                   	pop    di
    4197:	5e                   	pop    si
    4198:	8b e5                	mov    sp,bp
    419a:	5d                   	pop    bp
    419b:	c2 0a 00             	ret    0xa
    419e:	55                   	push   bp
    419f:	8b ec                	mov    bp,sp
    41a1:	83 ec 04             	sub    sp,0x4
    41a4:	56                   	push   si
    41a5:	57                   	push   di
    41a6:	1e                   	push   ds
    41a7:	b8 55 07             	mov    ax,0x755
    41aa:	8e d8                	mov    ds,ax
    41ac:	b8 55 07             	mov    ax,0x755
    41af:	8e c0                	mov    es,ax
    41b1:	26 a1 b2 03          	mov    ax,es:0x3b2
    41b5:	3b 46 06             	cmp    ax,WORD PTR [bp+0x6]
    41b8:	77 0a                	ja     0x41c4
    41ba:	b8 06 00             	mov    ax,0x6
    41bd:	50                   	push   ax
    41be:	e8 63 c4             	call   0x624
    41c1:	e9 c2 00             	jmp    0x4286
    41c4:	8b 46 0c             	mov    ax,WORD PTR [bp+0xc]
    41c7:	40                   	inc    ax
    41c8:	3d 02 00             	cmp    ax,0x2
    41cb:	72 13                	jb     0x41e0
    41cd:	8b 5e 06             	mov    bx,WORD PTR [bp+0x6]
    41d0:	d1 e3                	shl    bx,1
    41d2:	b8 55 07             	mov    ax,0x755
    41d5:	8e c0                	mov    es,ax
    41d7:	26 f7 87 b4 03 00 02 	test   WORD PTR es:[bx+0x3b4],0x200
    41de:	74 05                	je     0x41e5
    41e0:	33 c0                	xor    ax,ax
    41e2:	e9 a1 00             	jmp    0x4286
    41e5:	ff 76 0c             	push   WORD PTR [bp+0xc]
    41e8:	ff 76 0a             	push   WORD PTR [bp+0xa]
    41eb:	ff 76 08             	push   WORD PTR [bp+0x8]
    41ee:	ff 76 06             	push   WORD PTR [bp+0x6]
    41f1:	90                   	nop
    41f2:	0e                   	push   cs
    41f3:	e8 c2 c6             	call   0x8b8
    41f6:	83 c4 08             	add    sp,0x8
    41f9:	89 46 fe             	mov    WORD PTR [bp-0x2],ax
    41fc:	40                   	inc    ax
    41fd:	3d 02 00             	cmp    ax,0x2
    4200:	72 13                	jb     0x4215
    4202:	8b 5e 06             	mov    bx,WORD PTR [bp+0x6]
    4205:	d1 e3                	shl    bx,1
    4207:	b8 55 07             	mov    ax,0x755
    420a:	8e c0                	mov    es,ax
    420c:	26 f7 87 b4 03 00 40 	test   WORD PTR es:[bx+0x3b4],0x4000
    4213:	75 05                	jne    0x421a
    4215:	8b 46 fe             	mov    ax,WORD PTR [bp-0x2]
    4218:	eb 6c                	jmp    0x4286
    421a:	8b 4e fe             	mov    cx,WORD PTR [bp-0x2]
    421d:	c4 76 08             	les    si,DWORD PTR [bp+0x8]
    4220:	8b fe                	mov    di,si
    4222:	8b de                	mov    bx,si
    4224:	fc                   	cld
    4225:	26 ac                	lods   al,BYTE PTR es:[si]
    4227:	3c 1a                	cmp    al,0x1a
    4229:	74 30                	je     0x425b
    422b:	3c 0d                	cmp    al,0xd
    422d:	74 05                	je     0x4234
    422f:	aa                   	stos   BYTE PTR es:[di],al
    4230:	e2 f3                	loop   0x4225
    4232:	eb 1f                	jmp    0x4253
    4234:	e2 ef                	loop   0x4225
    4236:	06                   	push   es
    4237:	53                   	push   bx
    4238:	b8 01 00             	mov    ax,0x1
    423b:	50                   	push   ax
    423c:	8d 46 fd             	lea    ax,[bp-0x3]
    423f:	16                   	push   ss
    4240:	50                   	push   ax
    4241:	ff 76 06             	push   WORD PTR [bp+0x6]
    4244:	90                   	nop
    4245:	0e                   	push   cs
    4246:	e8 6f c6             	call   0x8b8
    4249:	83 c4 08             	add    sp,0x8
    424c:	5b                   	pop    bx
    424d:	07                   	pop    es
    424e:	fc                   	cld
    424f:	8a 46 fd             	mov    al,BYTE PTR [bp-0x3]
    4252:	aa                   	stos   BYTE PTR es:[di],al
    4253:	3b fb                	cmp    di,bx
    4255:	75 02                	jne    0x4259
    4257:	eb 8c                	jmp    0x41e5
    4259:	eb 28                	jmp    0x4283
    425b:	53                   	push   bx
    425c:	b8 01 00             	mov    ax,0x1
    425f:	50                   	push   ax
    4260:	f7 d9                	neg    cx
    4262:	1b c0                	sbb    ax,ax
    4264:	50                   	push   ax
    4265:	51                   	push   cx
    4266:	ff 76 06             	push   WORD PTR [bp+0x6]
    4269:	90                   	nop
    426a:	0e                   	push   cs
    426b:	e8 dd c4             	call   0x74b
    426e:	83 c4 08             	add    sp,0x8
    4271:	8b 5e 06             	mov    bx,WORD PTR [bp+0x6]
    4274:	d1 e3                	shl    bx,1
    4276:	b8 55 07             	mov    ax,0x755
    4279:	8e c0                	mov    es,ax
    427b:	26 81 8f b4 03 00 02 	or     WORD PTR es:[bx+0x3b4],0x200
    4282:	5b                   	pop    bx
    4283:	2b fb                	sub    di,bx
    4285:	97                   	xchg   di,ax
    4286:	1f                   	pop    ds
    4287:	5f                   	pop    di
    4288:	5e                   	pop    si
    4289:	8b e5                	mov    sp,bp
    428b:	5d                   	pop    bp
    428c:	cb                   	retf
    428d:	55                   	push   bp
    428e:	8b ec                	mov    bp,sp
    4290:	56                   	push   si
    4291:	57                   	push   di
    4292:	1e                   	push   ds
    4293:	b8 55 07             	mov    ax,0x755
    4296:	8e d8                	mov    ds,ax
    4298:	8b 7e 0e             	mov    di,WORD PTR [bp+0xe]
    429b:	8b 76 10             	mov    si,WORD PTR [bp+0x10]
    429e:	c4 5e 06             	les    bx,DWORD PTR [bp+0x6]
    42a1:	26 8b 47 12          	mov    ax,WORD PTR es:[bx+0x12]
    42a5:	3b 46 06             	cmp    ax,WORD PTR [bp+0x6]
    42a8:	75 0b                	jne    0x42b5
    42aa:	83 ff 02             	cmp    di,0x2
    42ad:	7f 06                	jg     0x42b5
    42af:	81 fe ff 7f          	cmp    si,0x7fff
    42b3:	76 06                	jbe    0x42bb
    42b5:	b8 ff ff             	mov    ax,0xffff
    42b8:	e9 f8 00             	jmp    0x43b3
    42bb:	83 3e a6 05 00       	cmp    WORD PTR ds:0x5a6,0x0
    42c0:	75 0f                	jne    0x42d1
    42c2:	81 7e 06 36 02       	cmp    WORD PTR [bp+0x6],0x236
    42c7:	75 08                	jne    0x42d1
    42c9:	c7 06 a6 05 01 00    	mov    WORD PTR ds:0x5a6,0x1
    42cf:	eb 14                	jmp    0x42e5
    42d1:	83 3e a4 05 00       	cmp    WORD PTR ds:0x5a4,0x0
    42d6:	75 0d                	jne    0x42e5
    42d8:	81 7e 06 22 02       	cmp    WORD PTR [bp+0x6],0x222
    42dd:	75 06                	jne    0x42e5
    42df:	c7 06 a4 05 01 00    	mov    WORD PTR ds:0x5a4,0x1
    42e5:	c4 5e 06             	les    bx,DWORD PTR [bp+0x6]
    42e8:	26 83 3f 00          	cmp    WORD PTR es:[bx],0x0
    42ec:	74 16                	je     0x4304
    42ee:	b8 01 00             	mov    ax,0x1
    42f1:	50                   	push   ax
    42f2:	33 c0                	xor    ax,ax
    42f4:	33 d2                	xor    dx,dx
    42f6:	50                   	push   ax
    42f7:	52                   	push   dx
    42f8:	ff 76 08             	push   WORD PTR [bp+0x8]
    42fb:	53                   	push   bx
    42fc:	90                   	nop
    42fd:	0e                   	push   cs
    42fe:	e8 48 f3             	call   0x3649
    4301:	83 c4 0a             	add    sp,0xa
    4304:	c4 5e 06             	les    bx,DWORD PTR [bp+0x6]
    4307:	26 f7 47 02 04 00    	test   WORD PTR es:[bx+0x2],0x4
    430d:	74 0f                	je     0x431e
    430f:	26 ff 77 0a          	push   WORD PTR es:[bx+0xa]
    4313:	26 ff 77 08          	push   WORD PTR es:[bx+0x8]
    4317:	90                   	nop
    4318:	0e                   	push   cs
    4319:	e8 73 db             	call   0x1e8f
    431c:	59                   	pop    cx
    431d:	59                   	pop    cx
    431e:	c4 5e 06             	les    bx,DWORD PTR [bp+0x6]
    4321:	26 83 67 02 f3       	and    WORD PTR es:[bx+0x2],0xfff3
    4326:	26 c7 47 06 00 00    	mov    WORD PTR es:[bx+0x6],0x0
    432c:	8b 46 08             	mov    ax,WORD PTR [bp+0x8]
    432f:	8b 56 06             	mov    dx,WORD PTR [bp+0x6]
    4332:	83 c2 05             	add    dx,0x5
    4335:	26 89 47 0a          	mov    WORD PTR es:[bx+0xa],ax
    4339:	26 89 57 08          	mov    WORD PTR es:[bx+0x8],dx
    433d:	26 89 47 0e          	mov    WORD PTR es:[bx+0xe],ax
    4341:	26 89 57 0c          	mov    WORD PTR es:[bx+0xc],dx
    4345:	83 ff 02             	cmp    di,0x2
    4348:	74 67                	je     0x43b1
    434a:	0b f6                	or     si,si
    434c:	76 63                	jbe    0x43b1
    434e:	b8 55 07             	mov    ax,0x755
    4351:	8e c0                	mov    es,ax
    4353:	26 c7 06 18 02 00 00 	mov    WORD PTR es:0x218,0x0
    435a:	26 c7 06 16 02 29 49 	mov    WORD PTR es:0x216,0x4929
    4361:	8b 46 0a             	mov    ax,WORD PTR [bp+0xa]
    4364:	0b 46 0c             	or     ax,WORD PTR [bp+0xc]
    4367:	75 21                	jne    0x438a
    4369:	56                   	push   si
    436a:	90                   	nop
    436b:	0e                   	push   cs
    436c:	e8 2a dc             	call   0x1f99
    436f:	59                   	pop    cx
    4370:	89 56 0c             	mov    WORD PTR [bp+0xc],dx
    4373:	89 46 0a             	mov    WORD PTR [bp+0xa],ax
    4376:	0b c2                	or     ax,dx
    4378:	75 03                	jne    0x437d
    437a:	e9 38 ff             	jmp    0x42b5
    437d:	c4 5e 06             	les    bx,DWORD PTR [bp+0x6]
    4380:	26 83 4f 02 04       	or     WORD PTR es:[bx+0x2],0x4
    4385:	eb 03                	jmp    0x438a
    4387:	e9 2b ff             	jmp    0x42b5
    438a:	c4 5e 06             	les    bx,DWORD PTR [bp+0x6]
    438d:	8b 46 0c             	mov    ax,WORD PTR [bp+0xc]
    4390:	8b 56 0a             	mov    dx,WORD PTR [bp+0xa]
    4393:	26 89 47 0e          	mov    WORD PTR es:[bx+0xe],ax
    4397:	26 89 57 0c          	mov    WORD PTR es:[bx+0xc],dx
    439b:	26 89 47 0a          	mov    WORD PTR es:[bx+0xa],ax
    439f:	26 89 57 08          	mov    WORD PTR es:[bx+0x8],dx
    43a3:	26 89 77 06          	mov    WORD PTR es:[bx+0x6],si
    43a7:	83 ff 01             	cmp    di,0x1
    43aa:	75 05                	jne    0x43b1
    43ac:	26 83 4f 02 08       	or     WORD PTR es:[bx+0x2],0x8
    43b1:	33 c0                	xor    ax,ax
    43b3:	1f                   	pop    ds
    43b4:	5f                   	pop    di
    43b5:	5e                   	pop    si
    43b6:	5d                   	pop    bp
    43b7:	cb                   	retf
    43b8:	55                   	push   bp
    43b9:	8b ec                	mov    bp,sp
    43bb:	56                   	push   si
    43bc:	1e                   	push   ds
    43bd:	b8 55 07             	mov    ax,0x755
    43c0:	8e d8                	mov    ds,ax
    43c2:	8b 76 08             	mov    si,WORD PTR [bp+0x8]
    43c5:	56                   	push   si
    43c6:	ff 76 0c             	push   WORD PTR [bp+0xc]
    43c9:	ff 76 0a             	push   WORD PTR [bp+0xa]
    43cc:	c4 5e 04             	les    bx,DWORD PTR [bp+0x4]
    43cf:	26 ff 77 02          	push   WORD PTR es:[bx+0x2]
    43d3:	26 ff 37             	push   WORD PTR es:[bx]
    43d6:	90                   	nop
    43d7:	0e                   	push   cs
    43d8:	e8 05 f7             	call   0x3ae0
    43db:	83 c4 0a             	add    sp,0xa
    43de:	c4 5e 04             	les    bx,DWORD PTR [bp+0x4]
    43e1:	26 01 37             	add    WORD PTR es:[bx],si
    43e4:	53                   	push   bx
    43e5:	06                   	push   es
    43e6:	26 8e 47 02          	mov    es,WORD PTR es:[bx+0x2]
    43ea:	8c c0                	mov    ax,es
    43ec:	07                   	pop    es
    43ed:	5b                   	pop    bx
    43ee:	26 8b 1f             	mov    bx,WORD PTR es:[bx]
    43f1:	8e c0                	mov    es,ax
    43f3:	26 c6 07 00          	mov    BYTE PTR es:[bx],0x0
    43f7:	8b c6                	mov    ax,si
    43f9:	1f                   	pop    ds
    43fa:	5e                   	pop    si
    43fb:	5d                   	pop    bp
    43fc:	c2 0a 00             	ret    0xa
    43ff:	55                   	push   bp
    4400:	8b ec                	mov    bp,sp
    4402:	1e                   	push   ds
    4403:	b8 55 07             	mov    ax,0x755
    4406:	8e d8                	mov    ds,ax
    4408:	c4 5e 06             	les    bx,DWORD PTR [bp+0x6]
    440b:	26 c6 07 00          	mov    BYTE PTR es:[bx],0x0
    440f:	b8 b8 43             	mov    ax,0x43b8
    4412:	50                   	push   ax
    4413:	16                   	push   ss
    4414:	8d 46 06             	lea    ax,[bp+0x6]
    4417:	50                   	push   ax
    4418:	ff 76 0c             	push   WORD PTR [bp+0xc]
    441b:	ff 76 0a             	push   WORD PTR [bp+0xa]
    441e:	8d 46 0e             	lea    ax,[bp+0xe]
    4421:	50                   	push   ax
    4422:	e8 50 cd             	call   0x1175
    4425:	1f                   	pop    ds
    4426:	5d                   	pop    bp
    4427:	cb                   	retf
    4428:	55                   	push   bp
    4429:	8b ec                	mov    bp,sp
    442b:	1e                   	push   ds
    442c:	b8 55 07             	mov    ax,0x755
    442f:	8e d8                	mov    ds,ax
    4431:	c4 5e 06             	les    bx,DWORD PTR [bp+0x6]
    4434:	26 c6 07 00          	mov    BYTE PTR es:[bx],0x0
    4438:	b8 b8 43             	mov    ax,0x43b8
    443b:	50                   	push   ax
    443c:	16                   	push   ss
    443d:	8d 46 06             	lea    ax,[bp+0x6]
    4440:	50                   	push   ax
    4441:	ff 76 0c             	push   WORD PTR [bp+0xc]
    4444:	ff 76 0a             	push   WORD PTR [bp+0xa]
    4447:	ff 76 0e             	push   WORD PTR [bp+0xe]
    444a:	e8 28 cd             	call   0x1175
    444d:	1f                   	pop    ds
    444e:	5d                   	pop    bp
    444f:	cb                   	retf
    4450:	55                   	push   bp
    4451:	8b ec                	mov    bp,sp
    4453:	56                   	push   si
    4454:	1e                   	push   ds
    4455:	b8 55 07             	mov    ax,0x755
    4458:	8e d8                	mov    ds,ax
    445a:	c4 5e 04             	les    bx,DWORD PTR [bp+0x4]
    445d:	26 8b 47 02          	mov    ax,WORD PTR es:[bx+0x2]
    4461:	26 8b 37             	mov    si,WORD PTR es:[bx]
    4464:	26 ff 07             	inc    WORD PTR es:[bx]
    4467:	8e c0                	mov    es,ax
    4469:	26 8a 14             	mov    dl,BYTE PTR es:[si]
    446c:	8a c2                	mov    al,dl
    446e:	0a c0                	or     al,al
    4470:	75 05                	jne    0x4477
    4472:	b8 ff ff             	mov    ax,0xffff
    4475:	eb 04                	jmp    0x447b
    4477:	8a c2                	mov    al,dl
    4479:	b4 00                	mov    ah,0x0
    447b:	1f                   	pop    ds
    447c:	5e                   	pop    si
    447d:	5d                   	pop    bp
    447e:	c3                   	ret
    447f:	55                   	push   bp
    4480:	8b ec                	mov    bp,sp
    4482:	1e                   	push   ds
    4483:	b8 55 07             	mov    ax,0x755
    4486:	8e d8                	mov    ds,ax
    4488:	c4 5e 06             	les    bx,DWORD PTR [bp+0x6]
    448b:	26 ff 0f             	dec    WORD PTR es:[bx]
    448e:	1f                   	pop    ds
    448f:	5d                   	pop    bp
    4490:	c3                   	ret
    4491:	55                   	push   bp
    4492:	8b ec                	mov    bp,sp
    4494:	1e                   	push   ds
    4495:	b8 55 07             	mov    ax,0x755
    4498:	8e d8                	mov    ds,ax
    449a:	16                   	push   ss
    449b:	8d 46 0e             	lea    ax,[bp+0xe]
    449e:	50                   	push   ax
    449f:	ff 76 0c             	push   WORD PTR [bp+0xc]
    44a2:	ff 76 0a             	push   WORD PTR [bp+0xa]
    44a5:	16                   	push   ss
    44a6:	8d 46 06             	lea    ax,[bp+0x6]
    44a9:	50                   	push   ax
    44aa:	b8 7f 44             	mov    ax,0x447f
    44ad:	50                   	push   ax
    44ae:	b8 50 44             	mov    ax,0x4450
    44b1:	50                   	push   ax
    44b2:	e8 5e c4             	call   0x913
    44b5:	83 c4 10             	add    sp,0x10
    44b8:	1f                   	pop    ds
    44b9:	5d                   	pop    bp
    44ba:	cb                   	retf
    44bb:	55                   	push   bp
    44bc:	8b ec                	mov    bp,sp
    44be:	1e                   	push   ds
    44bf:	b8 55 07             	mov    ax,0x755
    44c2:	8e d8                	mov    ds,ax
    44c4:	ff 76 10             	push   WORD PTR [bp+0x10]
    44c7:	ff 76 0e             	push   WORD PTR [bp+0xe]
    44ca:	ff 76 0c             	push   WORD PTR [bp+0xc]
    44cd:	ff 76 0a             	push   WORD PTR [bp+0xa]
    44d0:	16                   	push   ss
    44d1:	8d 46 06             	lea    ax,[bp+0x6]
    44d4:	50                   	push   ax
    44d5:	b8 7f 44             	mov    ax,0x447f
    44d8:	50                   	push   ax
    44d9:	b8 50 44             	mov    ax,0x4450
    44dc:	50                   	push   ax
    44dd:	e8 33 c4             	call   0x913
    44e0:	83 c4 10             	add    sp,0x10
    44e3:	1f                   	pop    ds
    44e4:	5d                   	pop    bp
    44e5:	cb                   	retf
    44e6:	55                   	push   bp
    44e7:	8b ec                	mov    bp,sp
    44e9:	56                   	push   si
    44ea:	57                   	push   di
    44eb:	1e                   	push   ds
    44ec:	b8 55 07             	mov    ax,0x755
    44ef:	8e d8                	mov    ds,ax
    44f1:	fc                   	cld
    44f2:	c4 7e 06             	les    di,DWORD PTR [bp+0x6]
    44f5:	8b d7                	mov    dx,di
    44f7:	32 c0                	xor    al,al
    44f9:	b9 ff ff             	mov    cx,0xffff
    44fc:	f2 ae                	repnz scas al,BYTE PTR es:[di]
    44fe:	06                   	push   es
    44ff:	8d 75 ff             	lea    si,[di-0x1]
    4502:	c4 7e 0a             	les    di,DWORD PTR [bp+0xa]
    4505:	b9 ff ff             	mov    cx,0xffff
    4508:	f2 ae                	repnz scas al,BYTE PTR es:[di]
    450a:	f7 d1                	not    cx
    450c:	2b f9                	sub    di,cx
    450e:	06                   	push   es
    450f:	1f                   	pop    ds
    4510:	07                   	pop    es
    4511:	87 f7                	xchg   di,si
    4513:	f7 c6 01 00          	test   si,0x1
    4517:	74 02                	je     0x451b
    4519:	a4                   	movs   BYTE PTR es:[di],BYTE PTR ds:[si]
    451a:	49                   	dec    cx
    451b:	d1 e9                	shr    cx,1
    451d:	f3 a5                	rep movs WORD PTR es:[di],WORD PTR ds:[si]
    451f:	73 01                	jae    0x4522
    4521:	a4                   	movs   BYTE PTR es:[di],BYTE PTR ds:[si]
    4522:	92                   	xchg   dx,ax
    4523:	8c c2                	mov    dx,es
    4525:	1f                   	pop    ds
    4526:	5f                   	pop    di
    4527:	5e                   	pop    si
    4528:	5d                   	pop    bp
    4529:	cb                   	retf
    452a:	55                   	push   bp
    452b:	8b ec                	mov    bp,sp
    452d:	56                   	push   si
    452e:	1e                   	push   ds
    452f:	b8 55 07             	mov    ax,0x755
    4532:	8e d8                	mov    ds,ax
    4534:	fc                   	cld
    4535:	c5 76 06             	lds    si,DWORD PTR [bp+0x6]
    4538:	8a 5e 0a             	mov    bl,BYTE PTR [bp+0xa]
    453b:	f7 c6 01 00          	test   si,0x1
    453f:	74 09                	je     0x454a
    4541:	ac                   	lods   al,BYTE PTR ds:[si]
    4542:	3a c3                	cmp    al,bl
    4544:	74 1b                	je     0x4561
    4546:	22 c0                	and    al,al
    4548:	74 11                	je     0x455b
    454a:	ad                   	lods   ax,WORD PTR ds:[si]
    454b:	3a c3                	cmp    al,bl
    454d:	74 13                	je     0x4562
    454f:	22 c0                	and    al,al
    4551:	74 08                	je     0x455b
    4553:	3a e3                	cmp    ah,bl
    4555:	74 0a                	je     0x4561
    4557:	22 e4                	and    ah,ah
    4559:	75 ef                	jne    0x454a
    455b:	33 d2                	xor    dx,dx
    455d:	33 c0                	xor    ax,ax
    455f:	eb 06                	jmp    0x4567
    4561:	46                   	inc    si
    4562:	8d 44 fe             	lea    ax,[si-0x2]
    4565:	8c da                	mov    dx,ds
    4567:	1f                   	pop    ds
    4568:	5e                   	pop    si
    4569:	5d                   	pop    bp
    456a:	cb                   	retf
    456b:	55                   	push   bp
    456c:	8b ec                	mov    bp,sp
    456e:	56                   	push   si
    456f:	57                   	push   di
    4570:	1e                   	push   ds
    4571:	b8 55 07             	mov    ax,0x755
    4574:	8e d8                	mov    ds,ax
    4576:	fc                   	cld
    4577:	c4 7e 0a             	les    di,DWORD PTR [bp+0xa]
    457a:	8b f7                	mov    si,di
    457c:	32 c0                	xor    al,al
    457e:	b9 ff ff             	mov    cx,0xffff
    4581:	f2 ae                	repnz scas al,BYTE PTR es:[di]
    4583:	f7 d1                	not    cx
    4585:	8c c0                	mov    ax,es
    4587:	8e d8                	mov    ds,ax
    4589:	c4 7e 06             	les    di,DWORD PTR [bp+0x6]
    458c:	f3 a4                	rep movs BYTE PTR es:[di],BYTE PTR ds:[si]
    458e:	8b 56 08             	mov    dx,WORD PTR [bp+0x8]
    4591:	8b 46 06             	mov    ax,WORD PTR [bp+0x6]
    4594:	1f                   	pop    ds
    4595:	5f                   	pop    di
    4596:	5e                   	pop    si
    4597:	5d                   	pop    bp
    4598:	cb                   	retf
    4599:	55                   	push   bp
    459a:	8b ec                	mov    bp,sp
    459c:	57                   	push   di
    459d:	1e                   	push   ds
    459e:	b8 55 07             	mov    ax,0x755
    45a1:	8e d8                	mov    ds,ax
    45a3:	c4 7e 06             	les    di,DWORD PTR [bp+0x6]
    45a6:	33 c0                	xor    ax,ax
    45a8:	3b 46 08             	cmp    ax,WORD PTR [bp+0x8]
    45ab:	75 04                	jne    0x45b1
    45ad:	3b c7                	cmp    ax,di
    45af:	74 0a                	je     0x45bb
    45b1:	fc                   	cld
    45b2:	b9 ff ff             	mov    cx,0xffff
    45b5:	f2 ae                	repnz scas al,BYTE PTR es:[di]
    45b7:	91                   	xchg   cx,ax
    45b8:	f7 d0                	not    ax
    45ba:	48                   	dec    ax
    45bb:	1f                   	pop    ds
    45bc:	5f                   	pop    di
    45bd:	5d                   	pop    bp
    45be:	cb                   	retf
    45bf:	55                   	push   bp
    45c0:	8b ec                	mov    bp,sp
    45c2:	56                   	push   si
    45c3:	57                   	push   di
    45c4:	1e                   	push   ds
    45c5:	b8 55 07             	mov    ax,0x755
    45c8:	8e d8                	mov    ds,ax
    45ca:	fc                   	cld
    45cb:	c4 7e 0a             	les    di,DWORD PTR [bp+0xa]
    45ce:	8b f7                	mov    si,di
    45d0:	32 c0                	xor    al,al
    45d2:	8b 5e 0e             	mov    bx,WORD PTR [bp+0xe]
    45d5:	8b cb                	mov    cx,bx
    45d7:	f2 ae                	repnz scas al,BYTE PTR es:[di]
    45d9:	2b d9                	sub    bx,cx
    45db:	8c c7                	mov    di,es
    45dd:	8e df                	mov    ds,di
    45df:	c4 7e 06             	les    di,DWORD PTR [bp+0x6]
    45e2:	87 cb                	xchg   bx,cx
    45e4:	f3 a4                	rep movs BYTE PTR es:[di],BYTE PTR ds:[si]
    45e6:	8b cb                	mov    cx,bx
    45e8:	f3 aa                	rep stos BYTE PTR es:[di],al
    45ea:	8b 56 08             	mov    dx,WORD PTR [bp+0x8]
    45ed:	8b 46 06             	mov    ax,WORD PTR [bp+0x6]
    45f0:	1f                   	pop    ds
    45f1:	5f                   	pop    di
    45f2:	5e                   	pop    si
    45f3:	5d                   	pop    bp
    45f4:	cb                   	retf
    45f5:	55                   	push   bp
    45f6:	8b ec                	mov    bp,sp
    45f8:	56                   	push   si
    45f9:	1e                   	push   ds
    45fa:	b8 55 07             	mov    ax,0x755
    45fd:	8e d8                	mov    ds,ax
    45ff:	8b 76 0c             	mov    si,WORD PTR [bp+0xc]
    4602:	ff 76 08             	push   WORD PTR [bp+0x8]
    4605:	ff 76 06             	push   WORD PTR [bp+0x6]
    4608:	90                   	nop
    4609:	0e                   	push   cs
    460a:	e8 8c ff             	call   0x4599
    460d:	59                   	pop    cx
    460e:	59                   	pop    cx
    460f:	8b d0                	mov    dx,ax
    4611:	3b d6                	cmp    dx,si
    4613:	73 02                	jae    0x4617
    4615:	8b f2                	mov    si,dx
    4617:	8a 46 0a             	mov    al,BYTE PTR [bp+0xa]
    461a:	50                   	push   ax
    461b:	56                   	push   si
    461c:	ff 76 08             	push   WORD PTR [bp+0x8]
    461f:	ff 76 06             	push   WORD PTR [bp+0x6]
    4622:	90                   	nop
    4623:	0e                   	push   cs
    4624:	e8 e0 f4             	call   0x3b07
    4627:	83 c4 08             	add    sp,0x8
    462a:	8b 56 08             	mov    dx,WORD PTR [bp+0x8]
    462d:	8b 46 06             	mov    ax,WORD PTR [bp+0x6]
    4630:	1f                   	pop    ds
    4631:	5e                   	pop    si
    4632:	5d                   	pop    bp
    4633:	cb                   	retf
    4634:	55                   	push   bp
    4635:	8b ec                	mov    bp,sp
    4637:	83 ec 04             	sub    sp,0x4
    463a:	1e                   	push   ds
    463b:	b8 55 07             	mov    ax,0x755
    463e:	8e d8                	mov    ds,ax
    4640:	ff 76 08             	push   WORD PTR [bp+0x8]
    4643:	ff 76 06             	push   WORD PTR [bp+0x6]
    4646:	90                   	nop
    4647:	0e                   	push   cs
    4648:	e8 4e ff             	call   0x4599
    464b:	59                   	pop    cx
    464c:	59                   	pop    cx
    464d:	40                   	inc    ax
    464e:	8b c8                	mov    cx,ax
    4650:	8b 46 08             	mov    ax,WORD PTR [bp+0x8]
    4653:	8b 56 06             	mov    dx,WORD PTR [bp+0x6]
    4656:	03 d1                	add    dx,cx
    4658:	89 46 fe             	mov    WORD PTR [bp-0x2],ax
    465b:	89 56 fc             	mov    WORD PTR [bp-0x4],dx
    465e:	eb 17                	jmp    0x4677
    4660:	ff 4e fc             	dec    WORD PTR [bp-0x4]
    4663:	c4 5e fc             	les    bx,DWORD PTR [bp-0x4]
    4666:	26 8a 07             	mov    al,BYTE PTR es:[bx]
    4669:	3a 46 0a             	cmp    al,BYTE PTR [bp+0xa]
    466c:	75 08                	jne    0x4676
    466e:	8b 56 fe             	mov    dx,WORD PTR [bp-0x2]
    4671:	8b 46 fc             	mov    ax,WORD PTR [bp-0x4]
    4674:	eb 09                	jmp    0x467f
    4676:	49                   	dec    cx
    4677:	0b c9                	or     cx,cx
    4679:	75 e5                	jne    0x4660
    467b:	33 d2                	xor    dx,dx
    467d:	33 c0                	xor    ax,ax
    467f:	1f                   	pop    ds
    4680:	8b e5                	mov    sp,bp
    4682:	5d                   	pop    bp
    4683:	cb                   	retf
    4684:	55                   	push   bp
    4685:	8b ec                	mov    bp,sp
    4687:	56                   	push   si
    4688:	57                   	push   di
    4689:	1e                   	push   ds
    468a:	b8 55 07             	mov    ax,0x755
    468d:	8e d8                	mov    ds,ax
    468f:	c4 5e 0a             	les    bx,DWORD PTR [bp+0xa]
    4692:	26 8a 07             	mov    al,BYTE PTR es:[bx]
    4695:	98                   	cbw
    4696:	0b c0                	or     ax,ax
    4698:	75 08                	jne    0x46a2
    469a:	8b 56 08             	mov    dx,WORD PTR [bp+0x8]
    469d:	8b 46 06             	mov    ax,WORD PTR [bp+0x6]
    46a0:	eb 52                	jmp    0x46f4
    46a2:	1e                   	push   ds
    46a3:	fc                   	cld
    46a4:	c4 7e 06             	les    di,DWORD PTR [bp+0x6]
    46a7:	06                   	push   es
    46a8:	8b df                	mov    bx,di
    46aa:	33 c0                	xor    ax,ax
    46ac:	b9 ff ff             	mov    cx,0xffff
    46af:	f2 ae                	repnz scas al,BYTE PTR es:[di]
    46b1:	f7 d1                	not    cx
    46b3:	87 ca                	xchg   dx,cx
    46b5:	c4 7e 0a             	les    di,DWORD PTR [bp+0xa]
    46b8:	06                   	push   es
    46b9:	8b ef                	mov    bp,di
    46bb:	33 c0                	xor    ax,ax
    46bd:	b9 ff ff             	mov    cx,0xffff
    46c0:	f2 ae                	repnz scas al,BYTE PTR es:[di]
    46c2:	41                   	inc    cx
    46c3:	f7 d1                	not    cx
    46c5:	1f                   	pop    ds
    46c6:	07                   	pop    es
    46c7:	8b f5                	mov    si,bp
    46c9:	ac                   	lods   al,BYTE PTR ds:[si]
    46ca:	87 fb                	xchg   bx,di
    46cc:	87 ca                	xchg   dx,cx
    46ce:	f2 ae                	repnz scas al,BYTE PTR es:[di]
    46d0:	8b df                	mov    bx,di
    46d2:	75 04                	jne    0x46d8
    46d4:	3b ca                	cmp    cx,dx
    46d6:	73 09                	jae    0x46e1
    46d8:	33 db                	xor    bx,bx
    46da:	8e c3                	mov    es,bx
    46dc:	bb 01 00             	mov    bx,0x1
    46df:	eb 0d                	jmp    0x46ee
    46e1:	87 ca                	xchg   dx,cx
    46e3:	e3 09                	jcxz   0x46ee
    46e5:	8b c1                	mov    ax,cx
    46e7:	49                   	dec    cx
    46e8:	f3 a6                	repz cmps BYTE PTR ds:[si],BYTE PTR es:[di]
    46ea:	8b c8                	mov    cx,ax
    46ec:	75 d9                	jne    0x46c7
    46ee:	1f                   	pop    ds
    46ef:	8b c3                	mov    ax,bx
    46f1:	48                   	dec    ax
    46f2:	8c c2                	mov    dx,es
    46f4:	1f                   	pop    ds
    46f5:	5f                   	pop    di
    46f6:	5e                   	pop    si
    46f7:	5d                   	pop    bp
    46f8:	cb                   	retf
    46f9:	55                   	push   bp
    46fa:	8b ec                	mov    bp,sp
    46fc:	56                   	push   si
    46fd:	1e                   	push   ds
    46fe:	b8 55 07             	mov    ax,0x755
    4701:	8e d8                	mov    ds,ax
    4703:	fc                   	cld
    4704:	c5 76 06             	lds    si,DWORD PTR [bp+0x6]
    4707:	8b d6                	mov    dx,si
    4709:	eb 0b                	jmp    0x4716
    470b:	2c 61                	sub    al,0x61
    470d:	3c 19                	cmp    al,0x19
    470f:	77 05                	ja     0x4716
    4711:	04 41                	add    al,0x41
    4713:	88 44 ff             	mov    BYTE PTR [si-0x1],al
    4716:	ac                   	lods   al,BYTE PTR ds:[si]
    4717:	22 c0                	and    al,al
    4719:	75 f0                	jne    0x470b
    471b:	92                   	xchg   dx,ax
    471c:	8c da                	mov    dx,ds
    471e:	1f                   	pop    ds
    471f:	5e                   	pop    si
    4720:	5d                   	pop    bp
    4721:	cb                   	retf
    4722:	55                   	push   bp
    4723:	8b ec                	mov    bp,sp
    4725:	81 ec 8e 00          	sub    sp,0x8e
    4729:	56                   	push   si
    472a:	57                   	push   di
    472b:	1e                   	push   ds
    472c:	b8 55 07             	mov    ax,0x755
    472f:	8e d8                	mov    ds,ax
    4731:	8b 7e 06             	mov    di,WORD PTR [bp+0x6]
    4734:	b8 55 07             	mov    ax,0x755
    4737:	8e c0                	mov    es,ax
    4739:	26 39 3e b2 03       	cmp    WORD PTR es:0x3b2,di
    473e:	77 0a                	ja     0x474a
    4740:	b8 06 00             	mov    ax,0x6
    4743:	50                   	push   ax
    4744:	e8 dd be             	call   0x624
    4747:	e9 41 01             	jmp    0x488b
    474a:	8b 46 0c             	mov    ax,WORD PTR [bp+0xc]
    474d:	40                   	inc    ax
    474e:	3d 02 00             	cmp    ax,0x2
    4751:	73 05                	jae    0x4758
    4753:	33 c0                	xor    ax,ax
    4755:	e9 33 01             	jmp    0x488b
    4758:	8b df                	mov    bx,di
    475a:	d1 e3                	shl    bx,1
    475c:	b8 55 07             	mov    ax,0x755
    475f:	8e c0                	mov    es,ax
    4761:	26 f7 87 b4 03 00 08 	test   WORD PTR es:[bx+0x3b4],0x800
    4768:	74 13                	je     0x477d
    476a:	b8 02 00             	mov    ax,0x2
    476d:	50                   	push   ax
    476e:	33 c0                	xor    ax,ax
    4770:	33 d2                	xor    dx,dx
    4772:	50                   	push   ax
    4773:	52                   	push   dx
    4774:	57                   	push   di
    4775:	90                   	nop
    4776:	0e                   	push   cs
    4777:	e8 d1 bf             	call   0x74b
    477a:	83 c4 08             	add    sp,0x8
    477d:	8b df                	mov    bx,di
    477f:	d1 e3                	shl    bx,1
    4781:	b8 55 07             	mov    ax,0x755
    4784:	8e c0                	mov    es,ax
    4786:	26 f7 87 b4 03 00 40 	test   WORD PTR es:[bx+0x3b4],0x4000
    478d:	75 15                	jne    0x47a4
    478f:	ff 76 0c             	push   WORD PTR [bp+0xc]
    4792:	ff 76 0a             	push   WORD PTR [bp+0xa]
    4795:	ff 76 08             	push   WORD PTR [bp+0x8]
    4798:	57                   	push   di
    4799:	90                   	nop
    479a:	0e                   	push   cs
    479b:	e8 f4 00             	call   0x4892
    479e:	83 c4 08             	add    sp,0x8
    47a1:	e9 e7 00             	jmp    0x488b
    47a4:	8b df                	mov    bx,di
    47a6:	d1 e3                	shl    bx,1
    47a8:	b8 55 07             	mov    ax,0x755
    47ab:	8e c0                	mov    es,ax
    47ad:	26 81 a7 b4 03 ff fd 	and    WORD PTR es:[bx+0x3b4],0xfdff
    47b4:	8b 46 0a             	mov    ax,WORD PTR [bp+0xa]
    47b7:	8b 56 08             	mov    dx,WORD PTR [bp+0x8]
    47ba:	89 46 f6             	mov    WORD PTR [bp-0xa],ax
    47bd:	89 56 f4             	mov    WORD PTR [bp-0xc],dx
    47c0:	8b 46 0c             	mov    ax,WORD PTR [bp+0xc]
    47c3:	89 46 fa             	mov    WORD PTR [bp-0x6],ax
    47c6:	eb 75                	jmp    0x483d
    47c8:	ff 4e fa             	dec    WORD PTR [bp-0x6]
    47cb:	c4 5e f4             	les    bx,DWORD PTR [bp-0xc]
    47ce:	ff 46 f4             	inc    WORD PTR [bp-0xc]
    47d1:	26 8a 07             	mov    al,BYTE PTR es:[bx]
    47d4:	88 46 f9             	mov    BYTE PTR [bp-0x7],al
    47d7:	3c 0a                	cmp    al,0xa
    47d9:	75 0a                	jne    0x47e5
    47db:	c4 5e fc             	les    bx,DWORD PTR [bp-0x4]
    47de:	26 c6 07 0d          	mov    BYTE PTR es:[bx],0xd
    47e2:	ff 46 fc             	inc    WORD PTR [bp-0x4]
    47e5:	c4 5e fc             	les    bx,DWORD PTR [bp-0x4]
    47e8:	8a 46 f9             	mov    al,BYTE PTR [bp-0x7]
    47eb:	26 88 07             	mov    BYTE PTR es:[bx],al
    47ee:	ff 46 fc             	inc    WORD PTR [bp-0x4]
    47f1:	8d 86 72 ff          	lea    ax,[bp-0x8e]
    47f5:	8b 56 fc             	mov    dx,WORD PTR [bp-0x4]
    47f8:	33 db                	xor    bx,bx
    47fa:	2b d0                	sub    dx,ax
    47fc:	83 db 00             	sbb    bx,0x0
    47ff:	0b db                	or     bx,bx
    4801:	7c 44                	jl     0x4847
    4803:	75 06                	jne    0x480b
    4805:	81 fa 80 00          	cmp    dx,0x80
    4809:	72 3c                	jb     0x4847
    480b:	8d 86 72 ff          	lea    ax,[bp-0x8e]
    480f:	8b 76 fc             	mov    si,WORD PTR [bp-0x4]
    4812:	33 d2                	xor    dx,dx
    4814:	2b f0                	sub    si,ax
    4816:	83 da 00             	sbb    dx,0x0
    4819:	56                   	push   si
    481a:	16                   	push   ss
    481b:	50                   	push   ax
    481c:	57                   	push   di
    481d:	90                   	nop
    481e:	0e                   	push   cs
    481f:	e8 70 00             	call   0x4892
    4822:	83 c4 08             	add    sp,0x8
    4825:	8b d0                	mov    dx,ax
    4827:	3b c6                	cmp    ax,si
    4829:	74 12                	je     0x483d
    482b:	83 fa ff             	cmp    dx,0xffff
    482e:	75 05                	jne    0x4835
    4830:	b8 ff ff             	mov    ax,0xffff
    4833:	eb 51                	jmp    0x4886
    4835:	8b 46 0c             	mov    ax,WORD PTR [bp+0xc]
    4838:	2b 46 fa             	sub    ax,WORD PTR [bp-0x6]
    483b:	eb 45                	jmp    0x4882
    483d:	8d 86 72 ff          	lea    ax,[bp-0x8e]
    4841:	8c 56 fe             	mov    WORD PTR [bp-0x2],ss
    4844:	89 46 fc             	mov    WORD PTR [bp-0x4],ax
    4847:	83 7e fa 00          	cmp    WORD PTR [bp-0x6],0x0
    484b:	74 03                	je     0x4850
    484d:	e9 78 ff             	jmp    0x47c8
    4850:	8d 86 72 ff          	lea    ax,[bp-0x8e]
    4854:	8b 76 fc             	mov    si,WORD PTR [bp-0x4]
    4857:	33 d2                	xor    dx,dx
    4859:	2b f0                	sub    si,ax
    485b:	83 da 00             	sbb    dx,0x0
    485e:	8b c6                	mov    ax,si
    4860:	0b c0                	or     ax,ax
    4862:	76 24                	jbe    0x4888
    4864:	56                   	push   si
    4865:	16                   	push   ss
    4866:	8d 86 72 ff          	lea    ax,[bp-0x8e]
    486a:	50                   	push   ax
    486b:	57                   	push   di
    486c:	90                   	nop
    486d:	0e                   	push   cs
    486e:	e8 21 00             	call   0x4892
    4871:	83 c4 08             	add    sp,0x8
    4874:	8b d0                	mov    dx,ax
    4876:	3b c6                	cmp    ax,si
    4878:	74 0e                	je     0x4888
    487a:	83 fa ff             	cmp    dx,0xffff
    487d:	74 b1                	je     0x4830
    487f:	8b 46 0c             	mov    ax,WORD PTR [bp+0xc]
    4882:	03 c2                	add    ax,dx
    4884:	2b c6                	sub    ax,si
    4886:	eb 03                	jmp    0x488b
    4888:	8b 46 0c             	mov    ax,WORD PTR [bp+0xc]
    488b:	1f                   	pop    ds
    488c:	5f                   	pop    di
    488d:	5e                   	pop    si
    488e:	8b e5                	mov    sp,bp
    4890:	5d                   	pop    bp
    4891:	cb                   	retf
    4892:	55                   	push   bp
    4893:	8b ec                	mov    bp,sp
    4895:	1e                   	push   ds
    4896:	b8 55 07             	mov    ax,0x755
    4899:	8e d8                	mov    ds,ax
    489b:	8b 5e 06             	mov    bx,WORD PTR [bp+0x6]
    489e:	d1 e3                	shl    bx,1
    48a0:	b8 55 07             	mov    ax,0x755
    48a3:	8e c0                	mov    es,ax
    48a5:	26 f7 87 b4 03 01 00 	test   WORD PTR es:[bx+0x3b4],0x1
    48ac:	74 06                	je     0x48b4
    48ae:	b8 05 00             	mov    ax,0x5
    48b1:	50                   	push   ax
    48b2:	eb 27                	jmp    0x48db
    48b4:	1e                   	push   ds
    48b5:	b4 40                	mov    ah,0x40
    48b7:	8b 5e 06             	mov    bx,WORD PTR [bp+0x6]
    48ba:	8b 4e 0c             	mov    cx,WORD PTR [bp+0xc]
    48bd:	c5 56 08             	lds    dx,DWORD PTR [bp+0x8]
    48c0:	cd 21                	int    0x21
    48c2:	1f                   	pop    ds
    48c3:	72 15                	jb     0x48da
    48c5:	50                   	push   ax
    48c6:	8b 5e 06             	mov    bx,WORD PTR [bp+0x6]
    48c9:	d1 e3                	shl    bx,1
    48cb:	b8 55 07             	mov    ax,0x755
    48ce:	8e c0                	mov    es,ax
    48d0:	26 81 8f b4 03 00 10 	or     WORD PTR es:[bx+0x3b4],0x1000
    48d7:	58                   	pop    ax
    48d8:	eb 04                	jmp    0x48de
    48da:	50                   	push   ax
    48db:	e8 46 bd             	call   0x624
    48de:	1f                   	pop    ds
    48df:	5d                   	pop    bp
    48e0:	cb                   	retf
    48e1:	55                   	push   bp
    48e2:	8b ec                	mov    bp,sp
    48e4:	83 ec 04             	sub    sp,0x4
    48e7:	56                   	push   si
    48e8:	1e                   	push   ds
    48e9:	b8 55 07             	mov    ax,0x755
    48ec:	8e d8                	mov    ds,ax
    48ee:	33 f6                	xor    si,si
    48f0:	c7 46 fe 55 07       	mov    WORD PTR [bp-0x2],0x755
    48f5:	c7 46 fc 22 02       	mov    WORD PTR [bp-0x4],0x222
    48fa:	eb 1b                	jmp    0x4917
    48fc:	c4 5e fc             	les    bx,DWORD PTR [bp-0x4]
    48ff:	26 f7 47 02 03 00    	test   WORD PTR es:[bx+0x2],0x3
    4905:	74 0b                	je     0x4912
    4907:	ff 76 fe             	push   WORD PTR [bp-0x2]
    490a:	53                   	push   bx
    490b:	90                   	nop
    490c:	0e                   	push   cs
    490d:	e8 ca e5             	call   0x2eda
    4910:	59                   	pop    cx
    4911:	59                   	pop    cx
    4912:	83 46 fc 14          	add    WORD PTR [bp-0x4],0x14
    4916:	46                   	inc    si
    4917:	b8 55 07             	mov    ax,0x755
    491a:	8e c0                	mov    es,ax
    491c:	26 39 36 b2 03       	cmp    WORD PTR es:0x3b2,si
    4921:	77 d9                	ja     0x48fc
    4923:	1f                   	pop    ds
    4924:	5e                   	pop    si
    4925:	8b e5                	mov    sp,bp
    4927:	5d                   	pop    bp
    4928:	cb                   	retf
    4929:	55                   	push   bp
    492a:	8b ec                	mov    bp,sp
    492c:	83 ec 04             	sub    sp,0x4
    492f:	56                   	push   si
    4930:	1e                   	push   ds
    4931:	b8 55 07             	mov    ax,0x755
    4934:	8e d8                	mov    ds,ax
    4936:	be 04 00             	mov    si,0x4
    4939:	c7 46 fe 55 07       	mov    WORD PTR [bp-0x2],0x755
    493e:	c7 46 fc 22 02       	mov    WORD PTR [bp-0x4],0x222
    4943:	eb 1b                	jmp    0x4960
    4945:	c4 5e fc             	les    bx,DWORD PTR [bp-0x4]
    4948:	26 f7 47 02 03 00    	test   WORD PTR es:[bx+0x2],0x3
    494e:	74 0b                	je     0x495b
    4950:	ff 76 fe             	push   WORD PTR [bp-0x2]
    4953:	53                   	push   bx
    4954:	90                   	nop
    4955:	0e                   	push   cs
    4956:	e8 40 e6             	call   0x2f99
    4959:	59                   	pop    cx
    495a:	59                   	pop    cx
    495b:	4e                   	dec    si
    495c:	83 46 fc 14          	add    WORD PTR [bp-0x4],0x14
    4960:	0b f6                	or     si,si
    4962:	75 e1                	jne    0x4945
    4964:	1f                   	pop    ds
    4965:	5e                   	pop    si
    4966:	8b e5                	mov    sp,bp
    4968:	5d                   	pop    bp
    4969:	cb                   	retf
    496a:	55                   	push   bp
    496b:	8b ec                	mov    bp,sp
    496d:	83 ec 14             	sub    sp,0x14
    4970:	56                   	push   si
    4971:	57                   	push   di
    4972:	1e                   	push   ds
    4973:	b8 86 06             	mov    ax,0x686
    4976:	8e d8                	mov    ds,ax
    4978:	8b 7e 0a             	mov    di,WORD PTR [bp+0xa]
    497b:	16                   	push   ss
    497c:	8d 46 ec             	lea    ax,[bp-0x14]
    497f:	50                   	push   ax
    4980:	9a fa 2b 00 00       	call   0x0:0x2bfa
    4985:	59                   	pop    cx
    4986:	59                   	pop    cx
    4987:	39 7e 06             	cmp    WORD PTR [bp+0x6],di
    498a:	74 08                	je     0x4994
    498c:	8b 46 08             	mov    ax,WORD PTR [bp+0x8]
    498f:	3b 46 0c             	cmp    ax,WORD PTR [bp+0xc]
    4992:	75 03                	jne    0x4997
    4994:	e9 53 01             	jmp    0x4aea
    4997:	83 7e 0e 00          	cmp    WORD PTR [bp+0xe],0x0
    499b:	7c 0e                	jl     0x49ab
    499d:	81 66 0e ff 00       	and    WORD PTR [bp+0xe],0xff
    49a2:	ff 76 0e             	push   WORD PTR [bp+0xe]
    49a5:	9a 7e 17 00 00       	call   0x0:0x177e
    49aa:	59                   	pop    cx
    49ab:	0b ff                	or     di,di
    49ad:	7c 1d                	jl     0x49cc
    49af:	39 7e 06             	cmp    WORD PTR [bp+0x6],di
    49b2:	7d 05                	jge    0x49b9
    49b4:	8b 46 06             	mov    ax,WORD PTR [bp+0x6]
    49b7:	eb 02                	jmp    0x49bb
    49b9:	8b c7                	mov    ax,di
    49bb:	89 46 fe             	mov    WORD PTR [bp-0x2],ax
    49be:	39 7e 06             	cmp    WORD PTR [bp+0x6],di
    49c1:	7e 05                	jle    0x49c8
    49c3:	8b 46 06             	mov    ax,WORD PTR [bp+0x6]
    49c6:	eb 02                	jmp    0x49ca
    49c8:	8b c7                	mov    ax,di
    49ca:	eb 0c                	jmp    0x49d8
    49cc:	8b 46 06             	mov    ax,WORD PTR [bp+0x6]
    49cf:	89 46 fe             	mov    WORD PTR [bp-0x2],ax
    49d2:	8b 46 fe             	mov    ax,WORD PTR [bp-0x2]
    49d5:	2b c7                	sub    ax,di
    49d7:	48                   	dec    ax
    49d8:	89 46 fa             	mov    WORD PTR [bp-0x6],ax
    49db:	83 7e 0c 00          	cmp    WORD PTR [bp+0xc],0x0
    49df:	7c 21                	jl     0x4a02
    49e1:	8b 46 08             	mov    ax,WORD PTR [bp+0x8]
    49e4:	3b 46 0c             	cmp    ax,WORD PTR [bp+0xc]
    49e7:	7d 05                	jge    0x49ee
    49e9:	8b 46 08             	mov    ax,WORD PTR [bp+0x8]
    49ec:	eb 03                	jmp    0x49f1
    49ee:	8b 46 0c             	mov    ax,WORD PTR [bp+0xc]
    49f1:	89 46 fc             	mov    WORD PTR [bp-0x4],ax
    49f4:	39 7e 06             	cmp    WORD PTR [bp+0x6],di
    49f7:	7e 05                	jle    0x49fe
    49f9:	8b 46 06             	mov    ax,WORD PTR [bp+0x6]
    49fc:	eb 02                	jmp    0x4a00
    49fe:	8b c7                	mov    ax,di
    4a00:	eb 0d                	jmp    0x4a0f
    4a02:	8b 46 08             	mov    ax,WORD PTR [bp+0x8]
    4a05:	89 46 fc             	mov    WORD PTR [bp-0x4],ax
    4a08:	8b 46 fc             	mov    ax,WORD PTR [bp-0x4]
    4a0b:	2b 46 0c             	sub    ax,WORD PTR [bp+0xc]
    4a0e:	48                   	dec    ax
    4a0f:	89 46 f8             	mov    WORD PTR [bp-0x8],ax
    4a12:	ff 76 fc             	push   WORD PTR [bp-0x4]
    4a15:	ff 76 fe             	push   WORD PTR [bp-0x2]
    4a18:	9a 46 24 00 00       	call   0x0:0x2446
    4a1d:	59                   	pop    cx
    4a1e:	59                   	pop    cx
    4a1f:	b8 da ff             	mov    ax,0xffda
    4a22:	50                   	push   ax
    4a23:	9a 5c 26 00 00       	call   0x0:0x265c
    4a28:	59                   	pop    cx
    4a29:	ff 76 fc             	push   WORD PTR [bp-0x4]
    4a2c:	ff 76 fa             	push   WORD PTR [bp-0x6]
    4a2f:	9a 46 24 00 00       	call   0x0:0x2446
    4a34:	59                   	pop    cx
    4a35:	59                   	pop    cx
    4a36:	b8 bf ff             	mov    ax,0xffbf
    4a39:	50                   	push   ax
    4a3a:	9a 5c 26 00 00       	call   0x0:0x265c
    4a3f:	59                   	pop    cx
    4a40:	ff 76 f8             	push   WORD PTR [bp-0x8]
    4a43:	ff 76 fa             	push   WORD PTR [bp-0x6]
    4a46:	9a 46 24 00 00       	call   0x0:0x2446
    4a4b:	59                   	pop    cx
    4a4c:	59                   	pop    cx
    4a4d:	b8 d9 ff             	mov    ax,0xffd9
    4a50:	50                   	push   ax
    4a51:	9a 5c 26 00 00       	call   0x0:0x265c
    4a56:	59                   	pop    cx
    4a57:	ff 76 f8             	push   WORD PTR [bp-0x8]
    4a5a:	ff 76 fe             	push   WORD PTR [bp-0x2]
    4a5d:	9a 46 24 00 00       	call   0x0:0x2446
    4a62:	59                   	pop    cx
    4a63:	59                   	pop    cx
    4a64:	b8 c0 ff             	mov    ax,0xffc0
    4a67:	50                   	push   ax
    4a68:	9a 5c 26 00 00       	call   0x0:0x265c
    4a6d:	59                   	pop    cx
    4a6e:	8b 46 fe             	mov    ax,WORD PTR [bp-0x2]
    4a71:	40                   	inc    ax
    4a72:	8b f0                	mov    si,ax
    4a74:	eb 2b                	jmp    0x4aa1
    4a76:	ff 76 fc             	push   WORD PTR [bp-0x4]
    4a79:	56                   	push   si
    4a7a:	9a 46 24 00 00       	call   0x0:0x2446
    4a7f:	59                   	pop    cx
    4a80:	59                   	pop    cx
    4a81:	b8 c4 ff             	mov    ax,0xffc4
    4a84:	50                   	push   ax
    4a85:	9a 5c 26 00 00       	call   0x0:0x265c
    4a8a:	59                   	pop    cx
    4a8b:	ff 76 f8             	push   WORD PTR [bp-0x8]
    4a8e:	56                   	push   si
    4a8f:	9a 46 24 00 00       	call   0x0:0x2446
    4a94:	59                   	pop    cx
    4a95:	59                   	pop    cx
    4a96:	b8 c4 ff             	mov    ax,0xffc4
    4a99:	50                   	push   ax
    4a9a:	9a 5c 26 00 00       	call   0x0:0x265c
    4a9f:	59                   	pop    cx
    4aa0:	46                   	inc    si
    4aa1:	3b 76 fa             	cmp    si,WORD PTR [bp-0x6]
    4aa4:	7c d0                	jl     0x4a76
    4aa6:	8b 46 fc             	mov    ax,WORD PTR [bp-0x4]
    4aa9:	40                   	inc    ax
    4aaa:	8b f0                	mov    si,ax
    4aac:	eb 2b                	jmp    0x4ad9
    4aae:	56                   	push   si
    4aaf:	ff 76 fe             	push   WORD PTR [bp-0x2]
    4ab2:	9a 46 24 00 00       	call   0x0:0x2446
    4ab7:	59                   	pop    cx
    4ab8:	59                   	pop    cx
    4ab9:	b8 b3 ff             	mov    ax,0xffb3
    4abc:	50                   	push   ax
    4abd:	9a 5c 26 00 00       	call   0x0:0x265c
    4ac2:	59                   	pop    cx
    4ac3:	56                   	push   si
    4ac4:	ff 76 fa             	push   WORD PTR [bp-0x6]
    4ac7:	9a 46 24 00 00       	call   0x0:0x2446
    4acc:	59                   	pop    cx
    4acd:	59                   	pop    cx
    4ace:	b8 b3 ff             	mov    ax,0xffb3
    4ad1:	50                   	push   ax
    4ad2:	9a 5c 26 00 00       	call   0x0:0x265c
    4ad7:	59                   	pop    cx
    4ad8:	46                   	inc    si
    4ad9:	3b 76 f8             	cmp    si,WORD PTR [bp-0x8]
    4adc:	7c d0                	jl     0x4aae
    4ade:	8a 46 f0             	mov    al,BYTE PTR [bp-0x10]
    4ae1:	b4 00                	mov    ah,0x0
    4ae3:	50                   	push   ax
    4ae4:	9a d2 17 00 00       	call   0x0:0x17d2
    4ae9:	59                   	pop    cx
    4aea:	1f                   	pop    ds
    4aeb:	5f                   	pop    di
    4aec:	5e                   	pop    si
    4aed:	8b e5                	mov    sp,bp
    4aef:	5d                   	pop    bp
    4af0:	cb                   	retf
    4af1:	55                   	push   bp
    4af2:	8b ec                	mov    bp,sp
    4af4:	1e                   	push   ds
    4af5:	b8 86 06             	mov    ax,0x686
    4af8:	8e d8                	mov    ds,ax
    4afa:	8b 46 08             	mov    ax,WORD PTR [bp+0x8]
    4afd:	b1 04                	mov    cl,0x4
    4aff:	d3 e0                	shl    ax,cl
    4b01:	0b 46 06             	or     ax,WORD PTR [bp+0x6]
    4b04:	50                   	push   ax
    4b05:	9a d2 17 00 00       	call   0x0:0x17d2
    4b0a:	59                   	pop    cx
    4b0b:	1f                   	pop    ds
    4b0c:	5d                   	pop    bp
    4b0d:	cb                   	retf
    4b0e:	55                   	push   bp
    4b0f:	8b ec                	mov    bp,sp
    4b11:	56                   	push   si
    4b12:	57                   	push   di
    4b13:	1e                   	push   ds
    4b14:	b8 86 06             	mov    ax,0x686
    4b17:	8e d8                	mov    ds,ax
    4b19:	8b 76 0e             	mov    si,WORD PTR [bp+0xe]
    4b1c:	56                   	push   si
    4b1d:	ff 76 08             	push   WORD PTR [bp+0x8]
    4b20:	ff 76 06             	push   WORD PTR [bp+0x6]
    4b23:	ff 76 0c             	push   WORD PTR [bp+0xc]
    4b26:	ff 76 0a             	push   WORD PTR [bp+0xa]
    4b29:	9a bf 45 00 00       	call   0x0:0x45bf
    4b2e:	83 c4 0a             	add    sp,0xa
    4b31:	c4 5e 0a             	les    bx,DWORD PTR [bp+0xa]
    4b34:	03 de                	add    bx,si
    4b36:	26 c6 07 00          	mov    BYTE PTR es:[bx],0x0
    4b3a:	ff 76 0c             	push   WORD PTR [bp+0xc]
    4b3d:	ff 76 0a             	push   WORD PTR [bp+0xa]
    4b40:	9a 99 45 00 00       	call   0x0:0x4599
    4b45:	59                   	pop    cx
    4b46:	59                   	pop    cx
    4b47:	8b f8                	mov    di,ax
    4b49:	3b fe                	cmp    di,si
    4b4b:	7f 1a                	jg     0x4b67
    4b4d:	8b c6                	mov    ax,si
    4b4f:	2b c7                	sub    ax,di
    4b51:	50                   	push   ax
    4b52:	b8 20 00             	mov    ax,0x20
    4b55:	50                   	push   ax
    4b56:	8b 46 0a             	mov    ax,WORD PTR [bp+0xa]
    4b59:	03 c7                	add    ax,di
    4b5b:	ff 76 0c             	push   WORD PTR [bp+0xc]
    4b5e:	50                   	push   ax
    4b5f:	9a 32 3b 00 00       	call   0x0:0x3b32
    4b64:	83 c4 08             	add    sp,0x8
    4b67:	1f                   	pop    ds
    4b68:	5f                   	pop    di
    4b69:	5e                   	pop    si
    4b6a:	5d                   	pop    bp
    4b6b:	cb                   	retf
    4b6c:	55                   	push   bp
    4b6d:	8b ec                	mov    bp,sp
    4b6f:	83 ec 04             	sub    sp,0x4
    4b72:	56                   	push   si
    4b73:	1e                   	push   ds
    4b74:	b8 86 06             	mov    ax,0x686
    4b77:	8e d8                	mov    ds,ax
    4b79:	c7 46 fe 00 00       	mov    WORD PTR [bp-0x2],0x0
    4b7e:	c7 46 fc 00 00       	mov    WORD PTR [bp-0x4],0x0
    4b83:	eb 49                	jmp    0x4bce
    4b85:	ff 76 10             	push   WORD PTR [bp+0x10]
    4b88:	ff 76 0e             	push   WORD PTR [bp+0xe]
    4b8b:	b8 ff 7f             	mov    ax,0x7fff
    4b8e:	50                   	push   ax
    4b8f:	b8 01 00             	mov    ax,0x1
    4b92:	50                   	push   ax
    4b93:	ff 76 08             	push   WORD PTR [bp+0x8]
    4b96:	ff 76 06             	push   WORD PTR [bp+0x6]
    4b99:	9a 2b 35 00 00       	call   0x0:0x352b
    4b9e:	83 c4 0c             	add    sp,0xc
    4ba1:	8b f0                	mov    si,ax
    4ba3:	01 76 fc             	add    WORD PTR [bp-0x4],si
    4ba6:	83 56 fe 00          	adc    WORD PTR [bp-0x2],0x0
    4baa:	81 fe ff 7f          	cmp    si,0x7fff
    4bae:	73 08                	jae    0x4bb8
    4bb0:	8b 56 fe             	mov    dx,WORD PTR [bp-0x2]
    4bb3:	8b 46 fc             	mov    ax,WORD PTR [bp-0x4]
    4bb6:	eb 49                	jmp    0x4c01
    4bb8:	33 c9                	xor    cx,cx
    4bba:	bb ff 7f             	mov    bx,0x7fff
    4bbd:	8c d2                	mov    dx,ss
    4bbf:	8d 46 06             	lea    ax,[bp+0x6]
    4bc2:	9a 17 05 00 00       	call   0x0:0x517
    4bc7:	29 76 0a             	sub    WORD PTR [bp+0xa],si
    4bca:	83 5e 0c 00          	sbb    WORD PTR [bp+0xc],0x0
    4bce:	83 7e 0c 00          	cmp    WORD PTR [bp+0xc],0x0
    4bd2:	7f b1                	jg     0x4b85
    4bd4:	75 07                	jne    0x4bdd
    4bd6:	81 7e 0a ff 7f       	cmp    WORD PTR [bp+0xa],0x7fff
    4bdb:	77 a8                	ja     0x4b85
    4bdd:	ff 76 10             	push   WORD PTR [bp+0x10]
    4be0:	ff 76 0e             	push   WORD PTR [bp+0xe]
    4be3:	ff 76 0a             	push   WORD PTR [bp+0xa]
    4be6:	b8 01 00             	mov    ax,0x1
    4be9:	50                   	push   ax
    4bea:	ff 76 08             	push   WORD PTR [bp+0x8]
    4bed:	ff 76 06             	push   WORD PTR [bp+0x6]
    4bf0:	9a 2b 35 00 00       	call   0x0:0x352b
    4bf5:	83 c4 0c             	add    sp,0xc
    4bf8:	01 46 fc             	add    WORD PTR [bp-0x4],ax
    4bfb:	83 56 fe 00          	adc    WORD PTR [bp-0x2],0x0
    4bff:	eb af                	jmp    0x4bb0
    4c01:	1f                   	pop    ds
    4c02:	5e                   	pop    si
    4c03:	8b e5                	mov    sp,bp
    4c05:	5d                   	pop    bp
    4c06:	cb                   	retf
    4c07:	55                   	push   bp
    4c08:	8b ec                	mov    bp,sp
    4c0a:	83 ec 04             	sub    sp,0x4
    4c0d:	56                   	push   si
    4c0e:	1e                   	push   ds
    4c0f:	b8 86 06             	mov    ax,0x686
    4c12:	8e d8                	mov    ds,ax
    4c14:	c7 46 fe 00 00       	mov    WORD PTR [bp-0x2],0x0
    4c19:	c7 46 fc 00 00       	mov    WORD PTR [bp-0x4],0x0
    4c1e:	eb 49                	jmp    0x4c69
    4c20:	ff 76 10             	push   WORD PTR [bp+0x10]
    4c23:	ff 76 0e             	push   WORD PTR [bp+0xe]
    4c26:	b8 ff 7f             	mov    ax,0x7fff
    4c29:	50                   	push   ax
    4c2a:	b8 01 00             	mov    ax,0x1
    4c2d:	50                   	push   ax
    4c2e:	ff 76 08             	push   WORD PTR [bp+0x8]
    4c31:	ff 76 06             	push   WORD PTR [bp+0x6]
    4c34:	9a bd 37 00 00       	call   0x0:0x37bd
    4c39:	83 c4 0c             	add    sp,0xc
    4c3c:	8b f0                	mov    si,ax
    4c3e:	01 76 fc             	add    WORD PTR [bp-0x4],si
    4c41:	83 56 fe 00          	adc    WORD PTR [bp-0x2],0x0
    4c45:	81 fe ff 7f          	cmp    si,0x7fff
    4c49:	73 08                	jae    0x4c53
    4c4b:	8b 56 fe             	mov    dx,WORD PTR [bp-0x2]
    4c4e:	8b 46 fc             	mov    ax,WORD PTR [bp-0x4]
    4c51:	eb 49                	jmp    0x4c9c
    4c53:	33 c9                	xor    cx,cx
    4c55:	bb ff 7f             	mov    bx,0x7fff
    4c58:	8c d2                	mov    dx,ss
    4c5a:	8d 46 06             	lea    ax,[bp+0x6]
    4c5d:	9a 17 05 00 00       	call   0x0:0x517
    4c62:	29 76 0a             	sub    WORD PTR [bp+0xa],si
    4c65:	83 5e 0c 00          	sbb    WORD PTR [bp+0xc],0x0
    4c69:	83 7e 0c 00          	cmp    WORD PTR [bp+0xc],0x0
    4c6d:	7f b1                	jg     0x4c20
    4c6f:	75 07                	jne    0x4c78
    4c71:	81 7e 0a ff 7f       	cmp    WORD PTR [bp+0xa],0x7fff
    4c76:	77 a8                	ja     0x4c20
    4c78:	ff 76 10             	push   WORD PTR [bp+0x10]
    4c7b:	ff 76 0e             	push   WORD PTR [bp+0xe]
    4c7e:	ff 76 0a             	push   WORD PTR [bp+0xa]
    4c81:	b8 01 00             	mov    ax,0x1
    4c84:	50                   	push   ax
    4c85:	ff 76 08             	push   WORD PTR [bp+0x8]
    4c88:	ff 76 06             	push   WORD PTR [bp+0x6]
    4c8b:	9a bd 37 00 00       	call   0x0:0x37bd
    4c90:	83 c4 0c             	add    sp,0xc
    4c93:	01 46 fc             	add    WORD PTR [bp-0x4],ax
    4c96:	83 56 fe 00          	adc    WORD PTR [bp-0x2],0x0
    4c9a:	eb af                	jmp    0x4c4b
    4c9c:	1f                   	pop    ds
    4c9d:	5e                   	pop    si
    4c9e:	8b e5                	mov    sp,bp
    4ca0:	5d                   	pop    bp
    4ca1:	cb                   	retf
    4ca2:	55                   	push   bp
    4ca3:	8b ec                	mov    bp,sp
    4ca5:	83 ec 4a             	sub    sp,0x4a
    4ca8:	56                   	push   si
    4ca9:	1e                   	push   ds
    4caa:	b8 86 06             	mov    ax,0x686
    4cad:	8e d8                	mov    ds,ax
    4caf:	c7 46 fe 00 00       	mov    WORD PTR [bp-0x2],0x0
    4cb4:	c7 46 fc 00 00       	mov    WORD PTR [bp-0x4],0x0
    4cb9:	c7 46 fa 00 00       	mov    WORD PTR [bp-0x6],0x0
    4cbe:	c7 46 f8 00 00       	mov    WORD PTR [bp-0x8],0x0
    4cc3:	c7 46 f6 00 00       	mov    WORD PTR [bp-0xa],0x0
    4cc8:	c7 46 f4 00 00       	mov    WORD PTR [bp-0xc],0x0
    4ccd:	c7 46 f2 00 00       	mov    WORD PTR [bp-0xe],0x0
    4cd2:	c7 46 f0 00 00       	mov    WORD PTR [bp-0x10],0x0
    4cd7:	c7 46 ee 00 00       	mov    WORD PTR [bp-0x12],0x0
    4cdc:	c7 46 ec 00 00       	mov    WORD PTR [bp-0x14],0x0
    4ce1:	c7 46 ea 00 00       	mov    WORD PTR [bp-0x16],0x0
    4ce6:	c7 46 e8 00 00       	mov    WORD PTR [bp-0x18],0x0
    4ceb:	c7 46 e6 00 00       	mov    WORD PTR [bp-0x1a],0x0
    4cf0:	c7 46 e4 00 00       	mov    WORD PTR [bp-0x1c],0x0
    4cf5:	33 f6                	xor    si,si
    4cf7:	9a 2b 18 00 00       	call   0x0:0x182b
    4cfc:	89 56 f2             	mov    WORD PTR [bp-0xe],dx
    4cff:	89 46 f0             	mov    WORD PTR [bp-0x10],ax
    4d02:	33 c0                	xor    ax,ax
    4d04:	50                   	push   ax
    4d05:	16                   	push   ss
    4d06:	8d 46 b6             	lea    ax,[bp-0x4a]
    4d09:	50                   	push   ax
    4d0a:	ff 76 08             	push   WORD PTR [bp+0x8]
    4d0d:	ff 76 06             	push   WORD PTR [bp+0x6]
    4d10:	9a 10 31 00 00       	call   0x0:0x3110
    4d15:	83 c4 0a             	add    sp,0xa
    4d18:	8b f0                	mov    si,ax
    4d1a:	0b f6                	or     si,si
    4d1c:	74 09                	je     0x4d27
    4d1e:	b8 ff ff             	mov    ax,0xffff
    4d21:	e9 c2 02             	jmp    0x4fe6
    4d24:	e9 bf 02             	jmp    0x4fe6
    4d27:	83 7e f2 00          	cmp    WORD PTR [bp-0xe],0x0
    4d2b:	7f 15                	jg     0x4d42
    4d2d:	7c 07                	jl     0x4d36
    4d2f:	81 7e f0 00 20       	cmp    WORD PTR [bp-0x10],0x2000
    4d34:	73 0c                	jae    0x4d42
    4d36:	c7 46 f6 00 00       	mov    WORD PTR [bp-0xa],0x0
    4d3b:	c7 46 f4 00 00       	mov    WORD PTR [bp-0xc],0x0
    4d40:	eb 46                	jmp    0x4d88
    4d42:	8b 46 f2             	mov    ax,WORD PTR [bp-0xe]
    4d45:	8b 56 f0             	mov    dx,WORD PTR [bp-0x10]
    4d48:	81 c2 00 f0          	add    dx,0xf000
    4d4c:	15 ff ff             	adc    ax,0xffff
    4d4f:	3b 46 d2             	cmp    ax,WORD PTR [bp-0x2e]
    4d52:	7f 15                	jg     0x4d69
    4d54:	7c 05                	jl     0x4d5b
    4d56:	3b 56 d0             	cmp    dx,WORD PTR [bp-0x30]
    4d59:	73 0e                	jae    0x4d69
    4d5b:	8b 56 f2             	mov    dx,WORD PTR [bp-0xe]
    4d5e:	8b 46 f0             	mov    ax,WORD PTR [bp-0x10]
    4d61:	05 00 f0             	add    ax,0xf000
    4d64:	83 d2 ff             	adc    dx,0xffff
    4d67:	eb 06                	jmp    0x4d6f
    4d69:	8b 56 d2             	mov    dx,WORD PTR [bp-0x2e]
    4d6c:	8b 46 d0             	mov    ax,WORD PTR [bp-0x30]
    4d6f:	89 56 ee             	mov    WORD PTR [bp-0x12],dx
    4d72:	89 46 ec             	mov    WORD PTR [bp-0x14],ax
    4d75:	ff 76 ee             	push   WORD PTR [bp-0x12]
    4d78:	ff 76 ec             	push   WORD PTR [bp-0x14]
    4d7b:	9a a3 1f 00 00       	call   0x0:0x1fa3
    4d80:	59                   	pop    cx
    4d81:	59                   	pop    cx
    4d82:	89 56 f6             	mov    WORD PTR [bp-0xa],dx
    4d85:	89 46 f4             	mov    WORD PTR [bp-0xc],ax
    4d88:	1e                   	push   ds
    4d89:	b8 0d 02             	mov    ax,0x20d
    4d8c:	50                   	push   ax
    4d8d:	ff 76 08             	push   WORD PTR [bp+0x8]
    4d90:	ff 76 06             	push   WORD PTR [bp+0x6]
    4d93:	9a d1 33 00 00       	call   0x0:0x33d1
    4d98:	83 c4 08             	add    sp,0x8
    4d9b:	89 56 fe             	mov    WORD PTR [bp-0x2],dx
    4d9e:	89 46 fc             	mov    WORD PTR [bp-0x4],ax
    4da1:	8b 46 fc             	mov    ax,WORD PTR [bp-0x4]
    4da4:	0b 46 fe             	or     ax,WORD PTR [bp-0x2]
    4da7:	75 1b                	jne    0x4dc4
    4da9:	8b 46 f4             	mov    ax,WORD PTR [bp-0xc]
    4dac:	0b 46 f6             	or     ax,WORD PTR [bp-0xa]
    4daf:	74 0d                	je     0x4dbe
    4db1:	ff 76 f6             	push   WORD PTR [bp-0xa]
    4db4:	ff 76 f4             	push   WORD PTR [bp-0xc]
    4db7:	9a 8f 1e 00 00       	call   0x0:0x1e8f
    4dbc:	59                   	pop    cx
    4dbd:	59                   	pop    cx
    4dbe:	b8 fc ff             	mov    ax,0xfffc
    4dc1:	e9 5d ff             	jmp    0x4d21
    4dc4:	1e                   	push   ds
    4dc5:	b8 10 02             	mov    ax,0x210
    4dc8:	50                   	push   ax
    4dc9:	ff 76 0c             	push   WORD PTR [bp+0xc]
    4dcc:	ff 76 0a             	push   WORD PTR [bp+0xa]
    4dcf:	9a d1 33 00 00       	call   0x0:0x33d1
    4dd4:	83 c4 08             	add    sp,0x8
    4dd7:	89 56 fa             	mov    WORD PTR [bp-0x6],dx
    4dda:	89 46 f8             	mov    WORD PTR [bp-0x8],ax
    4ddd:	8b 46 f8             	mov    ax,WORD PTR [bp-0x8]
    4de0:	0b 46 fa             	or     ax,WORD PTR [bp-0x6]
    4de3:	75 28                	jne    0x4e0d
    4de5:	ff 76 fe             	push   WORD PTR [bp-0x2]
    4de8:	ff 76 fc             	push   WORD PTR [bp-0x4]
    4deb:	9a da 2e 00 00       	call   0x0:0x2eda
    4df0:	59                   	pop    cx
    4df1:	59                   	pop    cx
    4df2:	8b 46 f4             	mov    ax,WORD PTR [bp-0xc]
    4df5:	0b 46 f6             	or     ax,WORD PTR [bp-0xa]
    4df8:	74 0d                	je     0x4e07
    4dfa:	ff 76 f6             	push   WORD PTR [bp-0xa]
    4dfd:	ff 76 f4             	push   WORD PTR [bp-0xc]
    4e00:	9a 8f 1e 00 00       	call   0x0:0x1e8f
    4e05:	59                   	pop    cx
    4e06:	59                   	pop    cx
    4e07:	b8 fb ff             	mov    ax,0xfffb
    4e0a:	e9 14 ff             	jmp    0x4d21
    4e0d:	8b 46 f4             	mov    ax,WORD PTR [bp-0xc]
    4e10:	0b 46 f6             	or     ax,WORD PTR [bp-0xa]
    4e13:	75 03                	jne    0x4e18
    4e15:	e9 13 01             	jmp    0x4f2b
    4e18:	ff 76 fe             	push   WORD PTR [bp-0x2]
    4e1b:	ff 76 fc             	push   WORD PTR [bp-0x4]
    4e1e:	ff 76 ee             	push   WORD PTR [bp-0x12]
    4e21:	ff 76 ec             	push   WORD PTR [bp-0x14]
    4e24:	ff 76 f6             	push   WORD PTR [bp-0xa]
    4e27:	ff 76 f4             	push   WORD PTR [bp-0xc]
    4e2a:	0e                   	push   cs
    4e2b:	e8 3e fd             	call   0x4b6c
    4e2e:	83 c4 0c             	add    sp,0xc
    4e31:	89 56 ea             	mov    WORD PTR [bp-0x16],dx
    4e34:	89 46 e8             	mov    WORD PTR [bp-0x18],ax
    4e37:	c4 5e fc             	les    bx,DWORD PTR [bp-0x4]
    4e3a:	26 f7 47 02 10 00    	test   WORD PTR es:[bx+0x2],0x10
    4e40:	74 3c                	je     0x4e7e
    4e42:	ff 76 fe             	push   WORD PTR [bp-0x2]
    4e45:	ff 76 fc             	push   WORD PTR [bp-0x4]
    4e48:	9a da 2e 00 00       	call   0x0:0x2eda
    4e4d:	59                   	pop    cx
    4e4e:	59                   	pop    cx
    4e4f:	ff 76 fa             	push   WORD PTR [bp-0x6]
    4e52:	ff 76 f8             	push   WORD PTR [bp-0x8]
    4e55:	9a da 2e 00 00       	call   0x0:0x2eda
    4e5a:	59                   	pop    cx
    4e5b:	59                   	pop    cx
    4e5c:	ff 76 f6             	push   WORD PTR [bp-0xa]
    4e5f:	ff 76 f4             	push   WORD PTR [bp-0xc]
    4e62:	9a 8f 1e 00 00       	call   0x0:0x1e8f
    4e67:	59                   	pop    cx
    4e68:	59                   	pop    cx
    4e69:	ff 76 0c             	push   WORD PTR [bp+0xc]
    4e6c:	ff 76 0a             	push   WORD PTR [bp+0xa]
    4e6f:	9a f4 08 00 00       	call   0x0:0x8f4
    4e74:	59                   	pop    cx
    4e75:	59                   	pop    cx
    4e76:	b8 01 00             	mov    ax,0x1
    4e79:	e9 a5 fe             	jmp    0x4d21
    4e7c:	eb 0a                	jmp    0x4e88
    4e7e:	8b 46 e8             	mov    ax,WORD PTR [bp-0x18]
    4e81:	0b 46 ea             	or     ax,WORD PTR [bp-0x16]
    4e84:	75 02                	jne    0x4e88
    4e86:	eb 7b                	jmp    0x4f03
    4e88:	ff 76 fa             	push   WORD PTR [bp-0x6]
    4e8b:	ff 76 f8             	push   WORD PTR [bp-0x8]
    4e8e:	ff 76 ea             	push   WORD PTR [bp-0x16]
    4e91:	ff 76 e8             	push   WORD PTR [bp-0x18]
    4e94:	ff 76 f6             	push   WORD PTR [bp-0xa]
    4e97:	ff 76 f4             	push   WORD PTR [bp-0xc]
    4e9a:	0e                   	push   cs
    4e9b:	e8 69 fd             	call   0x4c07
    4e9e:	83 c4 0c             	add    sp,0xc
    4ea1:	89 56 e6             	mov    WORD PTR [bp-0x1a],dx
    4ea4:	89 46 e4             	mov    WORD PTR [bp-0x1c],ax
    4ea7:	c4 5e f8             	les    bx,DWORD PTR [bp-0x8]
    4eaa:	26 f7 47 02 10 00    	test   WORD PTR es:[bx+0x2],0x10
    4eb0:	74 3a                	je     0x4eec
    4eb2:	ff 76 fe             	push   WORD PTR [bp-0x2]
    4eb5:	ff 76 fc             	push   WORD PTR [bp-0x4]
    4eb8:	9a da 2e 00 00       	call   0x0:0x2eda
    4ebd:	59                   	pop    cx
    4ebe:	59                   	pop    cx
    4ebf:	ff 76 fa             	push   WORD PTR [bp-0x6]
    4ec2:	ff 76 f8             	push   WORD PTR [bp-0x8]
    4ec5:	9a da 2e 00 00       	call   0x0:0x2eda
    4eca:	59                   	pop    cx
    4ecb:	59                   	pop    cx
    4ecc:	ff 76 f6             	push   WORD PTR [bp-0xa]
    4ecf:	ff 76 f4             	push   WORD PTR [bp-0xc]
    4ed2:	9a 8f 1e 00 00       	call   0x0:0x1e8f
    4ed7:	59                   	pop    cx
    4ed8:	59                   	pop    cx
    4ed9:	ff 76 0c             	push   WORD PTR [bp+0xc]
    4edc:	ff 76 0a             	push   WORD PTR [bp+0xa]
    4edf:	9a f4 08 00 00       	call   0x0:0x8f4
    4ee4:	59                   	pop    cx
    4ee5:	59                   	pop    cx
    4ee6:	b8 fa ff             	mov    ax,0xfffa
    4ee9:	e9 35 fe             	jmp    0x4d21
    4eec:	8b 46 ea             	mov    ax,WORD PTR [bp-0x16]
    4eef:	8b 56 e8             	mov    dx,WORD PTR [bp-0x18]
    4ef2:	3b 46 ee             	cmp    ax,WORD PTR [bp-0x12]
    4ef5:	7f 09                	jg     0x4f00
    4ef7:	7c 05                	jl     0x4efe
    4ef9:	3b 56 ec             	cmp    dx,WORD PTR [bp-0x14]
    4efc:	73 02                	jae    0x4f00
    4efe:	eb 03                	jmp    0x4f03
    4f00:	e9 15 ff             	jmp    0x4e18
    4f03:	ff 76 fe             	push   WORD PTR [bp-0x2]
    4f06:	ff 76 fc             	push   WORD PTR [bp-0x4]
    4f09:	9a da 2e 00 00       	call   0x0:0x2eda
    4f0e:	59                   	pop    cx
    4f0f:	59                   	pop    cx
    4f10:	ff 76 fa             	push   WORD PTR [bp-0x6]
    4f13:	ff 76 f8             	push   WORD PTR [bp-0x8]
    4f16:	9a da 2e 00 00       	call   0x0:0x2eda
    4f1b:	59                   	pop    cx
    4f1c:	59                   	pop    cx
    4f1d:	ff 76 f6             	push   WORD PTR [bp-0xa]
    4f20:	ff 76 f4             	push   WORD PTR [bp-0xc]
    4f23:	9a 8f 1e 00 00       	call   0x0:0x1e8f
    4f28:	e9 b4 00             	jmp    0x4fdf
    4f2b:	e9 81 00             	jmp    0x4faf
    4f2e:	c4 5e fc             	les    bx,DWORD PTR [bp-0x4]
    4f31:	26 f7 47 02 10 00    	test   WORD PTR es:[bx+0x2],0x10
    4f37:	74 2d                	je     0x4f66
    4f39:	ff 76 fe             	push   WORD PTR [bp-0x2]
    4f3c:	ff 76 fc             	push   WORD PTR [bp-0x4]
    4f3f:	9a da 2e 00 00       	call   0x0:0x2eda
    4f44:	59                   	pop    cx
    4f45:	59                   	pop    cx
    4f46:	ff 76 fa             	push   WORD PTR [bp-0x6]
    4f49:	ff 76 f8             	push   WORD PTR [bp-0x8]
    4f4c:	9a da 2e 00 00       	call   0x0:0x2eda
    4f51:	59                   	pop    cx
    4f52:	59                   	pop    cx
    4f53:	ff 76 0c             	push   WORD PTR [bp+0xc]
    4f56:	ff 76 0a             	push   WORD PTR [bp+0xa]
    4f59:	9a f4 08 00 00       	call   0x0:0x8f4
    4f5e:	59                   	pop    cx
    4f5f:	59                   	pop    cx
    4f60:	b8 f9 ff             	mov    ax,0xfff9
    4f63:	e9 bb fd             	jmp    0x4d21
    4f66:	ff 76 fa             	push   WORD PTR [bp-0x6]
    4f69:	ff 76 f8             	push   WORD PTR [bp-0x8]
    4f6c:	ff 76 e2             	push   WORD PTR [bp-0x1e]
    4f6f:	9a c8 3d 00 00       	call   0x0:0x3dc8
    4f74:	83 c4 06             	add    sp,0x6
    4f77:	c4 5e f8             	les    bx,DWORD PTR [bp-0x8]
    4f7a:	26 f7 47 02 10 00    	test   WORD PTR es:[bx+0x2],0x10
    4f80:	74 2d                	je     0x4faf
    4f82:	ff 76 fe             	push   WORD PTR [bp-0x2]
    4f85:	ff 76 fc             	push   WORD PTR [bp-0x4]
    4f88:	9a da 2e 00 00       	call   0x0:0x2eda
    4f8d:	59                   	pop    cx
    4f8e:	59                   	pop    cx
    4f8f:	ff 76 fa             	push   WORD PTR [bp-0x6]
    4f92:	ff 76 f8             	push   WORD PTR [bp-0x8]
    4f95:	9a da 2e 00 00       	call   0x0:0x2eda
    4f9a:	59                   	pop    cx
    4f9b:	59                   	pop    cx
    4f9c:	ff 76 0c             	push   WORD PTR [bp+0xc]
    4f9f:	ff 76 0a             	push   WORD PTR [bp+0xa]
    4fa2:	9a f4 08 00 00       	call   0x0:0x8f4
    4fa7:	59                   	pop    cx
    4fa8:	59                   	pop    cx
    4fa9:	b8 f8 ff             	mov    ax,0xfff8
    4fac:	e9 72 fd             	jmp    0x4d21
    4faf:	ff 76 fe             	push   WORD PTR [bp-0x2]
    4fb2:	ff 76 fc             	push   WORD PTR [bp-0x4]
    4fb5:	9a 34 39 00 00       	call   0x0:0x3934
    4fba:	59                   	pop    cx
    4fbb:	59                   	pop    cx
    4fbc:	89 46 e2             	mov    WORD PTR [bp-0x1e],ax
    4fbf:	3d ff ff             	cmp    ax,0xffff
    4fc2:	74 03                	je     0x4fc7
    4fc4:	e9 67 ff             	jmp    0x4f2e
    4fc7:	ff 76 fe             	push   WORD PTR [bp-0x2]
    4fca:	ff 76 fc             	push   WORD PTR [bp-0x4]
    4fcd:	9a da 2e 00 00       	call   0x0:0x2eda
    4fd2:	59                   	pop    cx
    4fd3:	59                   	pop    cx
    4fd4:	ff 76 fa             	push   WORD PTR [bp-0x6]
    4fd7:	ff 76 f8             	push   WORD PTR [bp-0x8]
    4fda:	9a da 2e 00 00       	call   0x0:0x2eda
    4fdf:	59                   	pop    cx
    4fe0:	59                   	pop    cx
    4fe1:	33 c0                	xor    ax,ax
    4fe3:	e9 3b fd             	jmp    0x4d21
    4fe6:	1f                   	pop    ds
    4fe7:	5e                   	pop    si
    4fe8:	8b e5                	mov    sp,bp
    4fea:	5d                   	pop    bp
    4feb:	cb                   	retf
    4fec:	55                   	push   bp
    4fed:	8b ec                	mov    bp,sp
    4fef:	83 ec 2c             	sub    sp,0x2c
    4ff2:	56                   	push   si
    4ff3:	57                   	push   di
    4ff4:	1e                   	push   ds
    4ff5:	b8 86 06             	mov    ax,0x686
    4ff8:	8e d8                	mov    ds,ax
    4ffa:	33 f6                	xor    si,si
    4ffc:	33 ff                	xor    di,di
    4ffe:	33 c0                	xor    ax,ax
    5000:	50                   	push   ax
    5001:	16                   	push   ss
    5002:	8d 46 d4             	lea    ax,[bp-0x2c]
    5005:	50                   	push   ax
    5006:	ff 76 08             	push   WORD PTR [bp+0x8]
    5009:	ff 76 06             	push   WORD PTR [bp+0x6]
    500c:	9a 10 31 00 00       	call   0x0:0x3110
    5011:	83 c4 0a             	add    sp,0xa
    5014:	eb 0d                	jmp    0x5023
    5016:	47                   	inc    di
    5017:	16                   	push   ss
    5018:	8d 46 d4             	lea    ax,[bp-0x2c]
    501b:	50                   	push   ax
    501c:	9a 4a 31 00 00       	call   0x0:0x314a
    5021:	59                   	pop    cx
    5022:	59                   	pop    cx
    5023:	8b f0                	mov    si,ax
    5025:	0b f6                	or     si,si
    5027:	74 ed                	je     0x5016
    5029:	8b c7                	mov    ax,di
    502b:	eb 00                	jmp    0x502d
    502d:	1f                   	pop    ds
    502e:	5f                   	pop    di
    502f:	5e                   	pop    si
    5030:	8b e5                	mov    sp,bp
    5032:	5d                   	pop    bp
    5033:	cb                   	retf
    5034:	55                   	push   bp
    5035:	8b ec                	mov    bp,sp
    5037:	83 ec 5e             	sub    sp,0x5e
    503a:	56                   	push   si
    503b:	57                   	push   di
    503c:	1e                   	push   ds
    503d:	b8 86 06             	mov    ax,0x686
    5040:	8e d8                	mov    ds,ax
    5042:	bf fd ff             	mov    di,0xfffd
    5045:	16                   	push   ss
    5046:	8d 46 a2             	lea    ax,[bp-0x5e]
    5049:	50                   	push   ax
    504a:	9a fa 2b 00 00       	call   0x0:0x2bfa
    504f:	59                   	pop    cx
    5050:	59                   	pop    cx
    5051:	ff 76 12             	push   WORD PTR [bp+0x12]
    5054:	b8 fe ff             	mov    ax,0xfffe
    5057:	2b 46 0c             	sub    ax,WORD PTR [bp+0xc]
    505a:	50                   	push   ax
    505b:	b8 fe ff             	mov    ax,0xfffe
    505e:	2b 46 0a             	sub    ax,WORD PTR [bp+0xa]
    5061:	50                   	push   ax
    5062:	ff 76 08             	push   WORD PTR [bp+0x8]
    5065:	ff 76 06             	push   WORD PTR [bp+0x6]
    5068:	0e                   	push   cs
    5069:	e8 fe f8             	call   0x496a
    506c:	83 c4 0a             	add    sp,0xa
    506f:	ff 76 14             	push   WORD PTR [bp+0x14]
    5072:	9a d2 17 00 00       	call   0x0:0x17d2
    5077:	59                   	pop    cx
    5078:	be 01 00             	mov    si,0x1
    507b:	eb 41                	jmp    0x50be
    507d:	ff 76 0a             	push   WORD PTR [bp+0xa]
    5080:	16                   	push   ss
    5081:	8d 46 ae             	lea    ax,[bp-0x52]
    5084:	50                   	push   ax
    5085:	8b c6                	mov    ax,si
    5087:	b1 02                	mov    cl,0x2
    5089:	d3 e0                	shl    ax,cl
    508b:	c4 5e 0e             	les    bx,DWORD PTR [bp+0xe]
    508e:	03 d8                	add    bx,ax
    5090:	26 ff 77 02          	push   WORD PTR es:[bx+0x2]
    5094:	26 ff 37             	push   WORD PTR es:[bx]
    5097:	0e                   	push   cs
    5098:	e8 73 fa             	call   0x4b0e
    509b:	83 c4 0a             	add    sp,0xa
    509e:	8b 46 08             	mov    ax,WORD PTR [bp+0x8]
    50a1:	03 c6                	add    ax,si
    50a3:	40                   	inc    ax
    50a4:	50                   	push   ax
    50a5:	8b 46 06             	mov    ax,WORD PTR [bp+0x6]
    50a8:	40                   	inc    ax
    50a9:	50                   	push   ax
    50aa:	9a 46 24 00 00       	call   0x0:0x2446
    50af:	59                   	pop    cx
    50b0:	59                   	pop    cx
    50b1:	16                   	push   ss
    50b2:	8d 46 ae             	lea    ax,[bp-0x52]
    50b5:	50                   	push   ax
    50b6:	9a ed 19 00 00       	call   0x0:0x19ed
    50bb:	59                   	pop    cx
    50bc:	59                   	pop    cx
    50bd:	46                   	inc    si
    50be:	3b 76 0c             	cmp    si,WORD PTR [bp+0xc]
    50c1:	7c ba                	jl     0x507d
    50c3:	33 f6                	xor    si,si
    50c5:	ff 76 16             	push   WORD PTR [bp+0x16]
    50c8:	9a d2 17 00 00       	call   0x0:0x17d2
    50cd:	59                   	pop    cx
    50ce:	ff 76 0a             	push   WORD PTR [bp+0xa]
    50d1:	16                   	push   ss
    50d2:	8d 46 ae             	lea    ax,[bp-0x52]
    50d5:	50                   	push   ax
    50d6:	8b c6                	mov    ax,si
    50d8:	b1 02                	mov    cl,0x2
    50da:	d3 e0                	shl    ax,cl
    50dc:	c4 5e 0e             	les    bx,DWORD PTR [bp+0xe]
    50df:	03 d8                	add    bx,ax
    50e1:	26 ff 77 02          	push   WORD PTR es:[bx+0x2]
    50e5:	26 ff 37             	push   WORD PTR es:[bx]
    50e8:	0e                   	push   cs
    50e9:	e8 22 fa             	call   0x4b0e
    50ec:	83 c4 0a             	add    sp,0xa
    50ef:	8b 46 08             	mov    ax,WORD PTR [bp+0x8]
    50f2:	03 c6                	add    ax,si
    50f4:	40                   	inc    ax
    50f5:	50                   	push   ax
    50f6:	8b 46 06             	mov    ax,WORD PTR [bp+0x6]
    50f9:	40                   	inc    ax
    50fa:	50                   	push   ax
    50fb:	9a 46 24 00 00       	call   0x0:0x2446
    5100:	59                   	pop    cx
    5101:	59                   	pop    cx
    5102:	16                   	push   ss
    5103:	8d 46 ae             	lea    ax,[bp-0x52]
    5106:	50                   	push   ax
    5107:	9a ed 19 00 00       	call   0x0:0x19ed
    510c:	59                   	pop    cx
    510d:	59                   	pop    cx
    510e:	9a a5 23 00 00       	call   0x0:0x23a5
    5113:	89 46 fe             	mov    WORD PTR [bp-0x2],ax
    5116:	83 7e fe 00          	cmp    WORD PTR [bp-0x2],0x0
    511a:	74 03                	je     0x511f
    511c:	e9 cb 00             	jmp    0x51ea
    511f:	9a a5 23 00 00       	call   0x0:0x23a5
    5124:	89 46 fe             	mov    WORD PTR [bp-0x2],ax
    5127:	8b 46 fe             	mov    ax,WORD PTR [bp-0x2]
    512a:	3d 3d 00             	cmp    ax,0x3d
    512d:	75 03                	jne    0x5132
    512f:	e9 b1 00             	jmp    0x51e3
    5132:	3d 48 00             	cmp    ax,0x48
    5135:	74 08                	je     0x513f
    5137:	3d 50 00             	cmp    ax,0x50
    513a:	74 53                	je     0x518f
    513c:	e9 a9 00             	jmp    0x51e8
    513f:	0b f6                	or     si,si
    5141:	7e 4a                	jle    0x518d
    5143:	ff 76 14             	push   WORD PTR [bp+0x14]
    5146:	9a d2 17 00 00       	call   0x0:0x17d2
    514b:	59                   	pop    cx
    514c:	ff 76 0a             	push   WORD PTR [bp+0xa]
    514f:	16                   	push   ss
    5150:	8d 46 ae             	lea    ax,[bp-0x52]
    5153:	50                   	push   ax
    5154:	8b c6                	mov    ax,si
    5156:	b1 02                	mov    cl,0x2
    5158:	d3 e0                	shl    ax,cl
    515a:	c4 5e 0e             	les    bx,DWORD PTR [bp+0xe]
    515d:	03 d8                	add    bx,ax
    515f:	26 ff 77 02          	push   WORD PTR es:[bx+0x2]
    5163:	26 ff 37             	push   WORD PTR es:[bx]
    5166:	0e                   	push   cs
    5167:	e8 a4 f9             	call   0x4b0e
    516a:	83 c4 0a             	add    sp,0xa
    516d:	8b 46 08             	mov    ax,WORD PTR [bp+0x8]
    5170:	03 c6                	add    ax,si
    5172:	40                   	inc    ax
    5173:	50                   	push   ax
    5174:	8b 46 06             	mov    ax,WORD PTR [bp+0x6]
    5177:	40                   	inc    ax
    5178:	50                   	push   ax
    5179:	9a 46 24 00 00       	call   0x0:0x2446
    517e:	59                   	pop    cx
    517f:	59                   	pop    cx
    5180:	16                   	push   ss
    5181:	8d 46 ae             	lea    ax,[bp-0x52]
    5184:	50                   	push   ax
    5185:	9a ed 19 00 00       	call   0x0:0x19ed
    518a:	59                   	pop    cx
    518b:	59                   	pop    cx
    518c:	4e                   	dec    si
    518d:	eb 59                	jmp    0x51e8
    518f:	8b 46 0c             	mov    ax,WORD PTR [bp+0xc]
    5192:	48                   	dec    ax
    5193:	3b c6                	cmp    ax,si
    5195:	7e 4a                	jle    0x51e1
    5197:	ff 76 14             	push   WORD PTR [bp+0x14]
    519a:	9a d2 17 00 00       	call   0x0:0x17d2
    519f:	59                   	pop    cx
    51a0:	ff 76 0a             	push   WORD PTR [bp+0xa]
    51a3:	16                   	push   ss
    51a4:	8d 46 ae             	lea    ax,[bp-0x52]
    51a7:	50                   	push   ax
    51a8:	8b c6                	mov    ax,si
    51aa:	b1 02                	mov    cl,0x2
    51ac:	d3 e0                	shl    ax,cl
    51ae:	c4 5e 0e             	les    bx,DWORD PTR [bp+0xe]
    51b1:	03 d8                	add    bx,ax
    51b3:	26 ff 77 02          	push   WORD PTR es:[bx+0x2]
    51b7:	26 ff 37             	push   WORD PTR es:[bx]
    51ba:	0e                   	push   cs
    51bb:	e8 50 f9             	call   0x4b0e
    51be:	83 c4 0a             	add    sp,0xa
    51c1:	8b 46 08             	mov    ax,WORD PTR [bp+0x8]
    51c4:	03 c6                	add    ax,si
    51c6:	40                   	inc    ax
    51c7:	50                   	push   ax
    51c8:	8b 46 06             	mov    ax,WORD PTR [bp+0x6]
    51cb:	40                   	inc    ax
    51cc:	50                   	push   ax
    51cd:	9a 46 24 00 00       	call   0x0:0x2446
    51d2:	59                   	pop    cx
    51d3:	59                   	pop    cx
    51d4:	16                   	push   ss
    51d5:	8d 46 ae             	lea    ax,[bp-0x52]
    51d8:	50                   	push   ax
    51d9:	9a ed 19 00 00       	call   0x0:0x19ed
    51de:	59                   	pop    cx
    51df:	59                   	pop    cx
    51e0:	46                   	inc    si
    51e1:	eb 05                	jmp    0x51e8
    51e3:	bf ff ff             	mov    di,0xffff
    51e6:	eb 00                	jmp    0x51e8
    51e8:	eb 13                	jmp    0x51fd
    51ea:	83 7e fe 0d          	cmp    WORD PTR [bp-0x2],0xd
    51ee:	75 04                	jne    0x51f4
    51f0:	8b fe                	mov    di,si
    51f2:	eb 09                	jmp    0x51fd
    51f4:	83 7e fe 1b          	cmp    WORD PTR [bp-0x2],0x1b
    51f8:	75 03                	jne    0x51fd
    51fa:	bf fe ff             	mov    di,0xfffe
    51fd:	83 ff fd             	cmp    di,0xfffd
    5200:	75 03                	jne    0x5205
    5202:	e9 c0 fe             	jmp    0x50c5
    5205:	0b ff                	or     di,di
    5207:	7c 6e                	jl     0x5277
    5209:	33 f6                	xor    si,si
    520b:	eb 65                	jmp    0x5272
    520d:	ff 76 14             	push   WORD PTR [bp+0x14]
    5210:	9a d2 17 00 00       	call   0x0:0x17d2
    5215:	59                   	pop    cx
    5216:	8b 46 08             	mov    ax,WORD PTR [bp+0x8]
    5219:	03 c7                	add    ax,di
    521b:	40                   	inc    ax
    521c:	50                   	push   ax
    521d:	8b 46 06             	mov    ax,WORD PTR [bp+0x6]
    5220:	40                   	inc    ax
    5221:	50                   	push   ax
    5222:	9a 46 24 00 00       	call   0x0:0x2446
    5227:	59                   	pop    cx
    5228:	59                   	pop    cx
    5229:	16                   	push   ss
    522a:	8d 46 ae             	lea    ax,[bp-0x52]
    522d:	50                   	push   ax
    522e:	9a ed 19 00 00       	call   0x0:0x19ed
    5233:	59                   	pop    cx
    5234:	59                   	pop    cx
    5235:	b8 1e 00             	mov    ax,0x1e
    5238:	50                   	push   ax
    5239:	9a e7 1c 00 00       	call   0x0:0x1ce7
    523e:	59                   	pop    cx
    523f:	ff 76 16             	push   WORD PTR [bp+0x16]
    5242:	9a d2 17 00 00       	call   0x0:0x17d2
    5247:	59                   	pop    cx
    5248:	8b 46 08             	mov    ax,WORD PTR [bp+0x8]
    524b:	03 c7                	add    ax,di
    524d:	40                   	inc    ax
    524e:	50                   	push   ax
    524f:	8b 46 06             	mov    ax,WORD PTR [bp+0x6]
    5252:	40                   	inc    ax
    5253:	50                   	push   ax
    5254:	9a 46 24 00 00       	call   0x0:0x2446
    5259:	59                   	pop    cx
    525a:	59                   	pop    cx
    525b:	16                   	push   ss
    525c:	8d 46 ae             	lea    ax,[bp-0x52]
    525f:	50                   	push   ax
    5260:	9a ed 19 00 00       	call   0x0:0x19ed
    5265:	59                   	pop    cx
    5266:	59                   	pop    cx
    5267:	b8 1e 00             	mov    ax,0x1e
    526a:	50                   	push   ax
    526b:	9a e7 1c 00 00       	call   0x0:0x1ce7
    5270:	59                   	pop    cx
    5271:	46                   	inc    si
    5272:	83 fe 03             	cmp    si,0x3
    5275:	7c 96                	jl     0x520d
    5277:	8a 46 a6             	mov    al,BYTE PTR [bp-0x5a]
    527a:	b4 00                	mov    ah,0x0
    527c:	50                   	push   ax
    527d:	9a d2 17 00 00       	call   0x0:0x17d2
    5282:	59                   	pop    cx
    5283:	8b c7                	mov    ax,di
    5285:	eb 00                	jmp    0x5287
    5287:	1f                   	pop    ds
    5288:	5f                   	pop    di
    5289:	5e                   	pop    si
    528a:	8b e5                	mov    sp,bp
    528c:	5d                   	pop    bp
    528d:	cb                   	retf
    528e:	55                   	push   bp
    528f:	8b ec                	mov    bp,sp
    5291:	81 ec 0e 01          	sub    sp,0x10e
    5295:	56                   	push   si
    5296:	1e                   	push   ds
    5297:	b8 86 06             	mov    ax,0x686
    529a:	8e d8                	mov    ds,ax
    529c:	8b 76 0a             	mov    si,WORD PTR [bp+0xa]
    529f:	16                   	push   ss
    52a0:	8d 86 f2 fe          	lea    ax,[bp-0x10e]
    52a4:	50                   	push   ax
    52a5:	9a fa 2b 00 00       	call   0x0:0x2bfa
    52aa:	59                   	pop    cx
    52ab:	59                   	pop    cx
    52ac:	56                   	push   si
    52ad:	b8 20 00             	mov    ax,0x20
    52b0:	50                   	push   ax
    52b1:	16                   	push   ss
    52b2:	8d 86 fe fe          	lea    ax,[bp-0x102]
    52b6:	50                   	push   ax
    52b7:	9a 32 3b 00 00       	call   0x0:0x3b32
    52bc:	83 c4 08             	add    sp,0x8
    52bf:	8a 82 fe fe          	mov    al,BYTE PTR [bp+si-0x102]
    52c3:	88 46 ff             	mov    BYTE PTR [bp-0x1],al
    52c6:	c6 82 fe fe 00       	mov    BYTE PTR [bp+si-0x102],0x0
    52cb:	ff 76 10             	push   WORD PTR [bp+0x10]
    52ce:	ff 76 0e             	push   WORD PTR [bp+0xe]
    52d1:	16                   	push   ss
    52d2:	8d 86 fe fe          	lea    ax,[bp-0x102]
    52d6:	50                   	push   ax
    52d7:	9a 6b 45 00 00       	call   0x0:0x456b
    52dc:	83 c4 08             	add    sp,0x8
    52df:	ff 76 08             	push   WORD PTR [bp+0x8]
    52e2:	ff 76 06             	push   WORD PTR [bp+0x6]
    52e5:	9a 46 24 00 00       	call   0x0:0x2446
    52ea:	59                   	pop    cx
    52eb:	59                   	pop    cx
    52ec:	ff 76 0c             	push   WORD PTR [bp+0xc]
    52ef:	9a d2 17 00 00       	call   0x0:0x17d2
    52f4:	59                   	pop    cx
    52f5:	16                   	push   ss
    52f6:	8d 86 fe fe          	lea    ax,[bp-0x102]
    52fa:	50                   	push   ax
    52fb:	9a ed 19 00 00       	call   0x0:0x19ed
    5300:	59                   	pop    cx
    5301:	59                   	pop    cx
    5302:	8a 86 f6 fe          	mov    al,BYTE PTR [bp-0x10a]
    5306:	b4 00                	mov    ah,0x0
    5308:	50                   	push   ax
    5309:	9a d2 17 00 00       	call   0x0:0x17d2
    530e:	59                   	pop    cx
    530f:	8a 46 ff             	mov    al,BYTE PTR [bp-0x1]
    5312:	88 82 fe fe          	mov    BYTE PTR [bp+si-0x102],al
    5316:	1f                   	pop    ds
    5317:	5e                   	pop    si
    5318:	8b e5                	mov    sp,bp
    531a:	5d                   	pop    bp
    531b:	cb                   	retf
    531c:	55                   	push   bp
    531d:	8b ec                	mov    bp,sp
    531f:	81 ec 1c 01          	sub    sp,0x11c
    5323:	56                   	push   si
    5324:	57                   	push   di
    5325:	1e                   	push   ds
    5326:	b8 86 06             	mov    ax,0x686
    5329:	8e d8                	mov    ds,ax
    532b:	c6 46 ff 00          	mov    BYTE PTR [bp-0x1],0x0
    532f:	c6 46 fe 00          	mov    BYTE PTR [bp-0x2],0x0
    5333:	c6 46 fd 00          	mov    BYTE PTR [bp-0x3],0x0
    5337:	c6 46 fc 00          	mov    BYTE PTR [bp-0x4],0x0
    533b:	c7 46 f8 ff ff       	mov    WORD PTR [bp-0x8],0xffff
    5340:	c7 46 f2 00 00       	mov    WORD PTR [bp-0xe],0x0
    5345:	c7 46 f0 00 00       	mov    WORD PTR [bp-0x10],0x0
    534a:	b8 fe 00             	mov    ax,0xfe
    534d:	50                   	push   ax
    534e:	b8 20 00             	mov    ax,0x20
    5351:	50                   	push   ax
    5352:	16                   	push   ss
    5353:	8d 86 f0 fe          	lea    ax,[bp-0x110]
    5357:	50                   	push   ax
    5358:	9a f5 45 00 00       	call   0x0:0x45f5
    535d:	83 c4 08             	add    sp,0x8
    5360:	c6 86 f0 fe 00       	mov    BYTE PTR [bp-0x110],0x0
    5365:	16                   	push   ss
    5366:	8d 86 e4 fe          	lea    ax,[bp-0x11c]
    536a:	50                   	push   ax
    536b:	9a fa 2b 00 00       	call   0x0:0x2bfa
    5370:	59                   	pop    cx
    5371:	59                   	pop    cx
    5372:	8b 46 0c             	mov    ax,WORD PTR [bp+0xc]
    5375:	b1 04                	mov    cl,0x4
    5377:	d3 f8                	sar    ax,cl
    5379:	89 46 f6             	mov    WORD PTR [bp-0xa],ax
    537c:	ff 76 10             	push   WORD PTR [bp+0x10]
    537f:	ff 76 0e             	push   WORD PTR [bp+0xe]
    5382:	9a 99 45 00 00       	call   0x0:0x4599
    5387:	59                   	pop    cx
    5388:	59                   	pop    cx
    5389:	8b f0                	mov    si,ax
    538b:	ff 76 0a             	push   WORD PTR [bp+0xa]
    538e:	b8 20 00             	mov    ax,0x20
    5391:	50                   	push   ax
    5392:	16                   	push   ss
    5393:	8d 86 f0 fe          	lea    ax,[bp-0x110]
    5397:	50                   	push   ax
    5398:	9a 32 3b 00 00       	call   0x0:0x3b32
    539d:	83 c4 08             	add    sp,0x8
    53a0:	8d 86 f0 fe          	lea    ax,[bp-0x110]
    53a4:	8b 5e 0a             	mov    bx,WORD PTR [bp+0xa]
    53a7:	03 d8                	add    bx,ax
    53a9:	36 c6 07 00          	mov    BYTE PTR ss:[bx],0x0
    53ad:	ff 76 10             	push   WORD PTR [bp+0x10]
    53b0:	ff 76 0e             	push   WORD PTR [bp+0xe]
    53b3:	16                   	push   ss
    53b4:	8d 86 f0 fe          	lea    ax,[bp-0x110]
    53b8:	50                   	push   ax
    53b9:	9a 6b 45 00 00       	call   0x0:0x456b
    53be:	83 c4 08             	add    sp,0x8
    53c1:	8b 46 0a             	mov    ax,WORD PTR [bp+0xa]
    53c4:	48                   	dec    ax
    53c5:	3b c6                	cmp    ax,si
    53c7:	7e 04                	jle    0x53cd
    53c9:	8b c6                	mov    ax,si
    53cb:	eb 04                	jmp    0x53d1
    53cd:	8b 46 0a             	mov    ax,WORD PTR [bp+0xa]
    53d0:	48                   	dec    ax
    53d1:	8b f0                	mov    si,ax
    53d3:	80 ba f0 fe 00       	cmp    BYTE PTR [bp+si-0x110],0x0
    53d8:	75 05                	jne    0x53df
    53da:	c6 82 f0 fe 20       	mov    BYTE PTR [bp+si-0x110],0x20
    53df:	8a 82 f0 fe          	mov    al,BYTE PTR [bp+si-0x110]
    53e3:	88 46 fb             	mov    BYTE PTR [bp-0x5],al
    53e6:	ff 76 08             	push   WORD PTR [bp+0x8]
    53e9:	ff 76 06             	push   WORD PTR [bp+0x6]
    53ec:	9a 46 24 00 00       	call   0x0:0x2446
    53f1:	59                   	pop    cx
    53f2:	59                   	pop    cx
    53f3:	ff 76 0c             	push   WORD PTR [bp+0xc]
    53f6:	9a d2 17 00 00       	call   0x0:0x17d2
    53fb:	59                   	pop    cx
    53fc:	c6 82 f0 fe 00       	mov    BYTE PTR [bp+si-0x110],0x0
    5401:	16                   	push   ss
    5402:	8d 86 f0 fe          	lea    ax,[bp-0x110]
    5406:	50                   	push   ax
    5407:	9a ed 19 00 00       	call   0x0:0x19ed
    540c:	59                   	pop    cx
    540d:	59                   	pop    cx
    540e:	ff 76 f6             	push   WORD PTR [bp-0xa]
    5411:	9a d2 17 00 00       	call   0x0:0x17d2
    5416:	59                   	pop    cx
    5417:	8a 46 fb             	mov    al,BYTE PTR [bp-0x5]
    541a:	98                   	cbw
    541b:	50                   	push   ax
    541c:	1e                   	push   ds
    541d:	b8 13 02             	mov    ax,0x213
    5420:	50                   	push   ax
    5421:	9a ca 19 00 00       	call   0x0:0x19ca
    5426:	83 c4 06             	add    sp,0x6
    5429:	ff 76 0c             	push   WORD PTR [bp+0xc]
    542c:	9a d2 17 00 00       	call   0x0:0x17d2
    5431:	59                   	pop    cx
    5432:	8a 46 fb             	mov    al,BYTE PTR [bp-0x5]
    5435:	88 82 f0 fe          	mov    BYTE PTR [bp+si-0x110],al
    5439:	16                   	push   ss
    543a:	8d 86 f1 fe          	lea    ax,[bp-0x10f]
    543e:	8b d6                	mov    dx,si
    5440:	03 d0                	add    dx,ax
    5442:	52                   	push   dx
    5443:	9a ed 19 00 00       	call   0x0:0x19ed
    5448:	59                   	pop    cx
    5449:	59                   	pop    cx
    544a:	9a a5 23 00 00       	call   0x0:0x23a5
    544f:	8b f8                	mov    di,ax
    5451:	0b ff                	or     di,di
    5453:	74 03                	je     0x5458
    5455:	e9 87 00             	jmp    0x54df
    5458:	9a a5 23 00 00       	call   0x0:0x23a5
    545d:	8b f8                	mov    di,ax
    545f:	8b df                	mov    bx,di
    5461:	83 eb 3d             	sub    bx,0x3d
    5464:	83 fb 13             	cmp    bx,0x13
    5467:	77 73                	ja     0x54dc
    5469:	d1 e3                	shl    bx,1
    546b:	2e ff a7 42 0d       	jmp    WORD PTR cs:[bx+0xd42]
    5470:	c7 46 f8 01 00       	mov    WORD PTR [bp-0x8],0x1
    5475:	eb 65                	jmp    0x54dc
    5477:	0b f6                	or     si,si
    5479:	7e 01                	jle    0x547c
    547b:	4e                   	dec    si
    547c:	eb 5e                	jmp    0x54dc
    547e:	8b 46 0a             	mov    ax,WORD PTR [bp+0xa]
    5481:	48                   	dec    ax
    5482:	3b c6                	cmp    ax,si
    5484:	7e 08                	jle    0x548e
    5486:	80 ba f0 fe 20       	cmp    BYTE PTR [bp+si-0x110],0x20
    548b:	74 01                	je     0x548e
    548d:	46                   	inc    si
    548e:	eb 4c                	jmp    0x54dc
    5490:	c7 46 f8 fd ff       	mov    WORD PTR [bp-0x8],0xfffd
    5495:	eb 45                	jmp    0x54dc
    5497:	33 f6                	xor    si,si
    5499:	eb 41                	jmp    0x54dc
    549b:	b8 20 00             	mov    ax,0x20
    549e:	50                   	push   ax
    549f:	16                   	push   ss
    54a0:	8d 86 f0 fe          	lea    ax,[bp-0x110]
    54a4:	50                   	push   ax
    54a5:	9a 2a 45 00 00       	call   0x0:0x452a
    54aa:	83 c4 06             	add    sp,0x6
    54ad:	89 56 f2             	mov    WORD PTR [bp-0xe],dx
    54b0:	89 46 f0             	mov    WORD PTR [bp-0x10],ax
    54b3:	8b 46 f0             	mov    ax,WORD PTR [bp-0x10]
    54b6:	0b 46 f2             	or     ax,WORD PTR [bp-0xe]
    54b9:	75 08                	jne    0x54c3
    54bb:	8b 46 0a             	mov    ax,WORD PTR [bp+0xa]
    54be:	48                   	dec    ax
    54bf:	8b f0                	mov    si,ax
    54c1:	eb 10                	jmp    0x54d3
    54c3:	8d 86 f0 fe          	lea    ax,[bp-0x110]
    54c7:	8b 56 f0             	mov    dx,WORD PTR [bp-0x10]
    54ca:	33 db                	xor    bx,bx
    54cc:	2b d0                	sub    dx,ax
    54ce:	83 db 00             	sbb    bx,0x0
    54d1:	8b f2                	mov    si,dx
    54d3:	eb 07                	jmp    0x54dc
    54d5:	c7 46 f8 02 00       	mov    WORD PTR [bp-0x8],0x2
    54da:	eb 00                	jmp    0x54dc
    54dc:	e9 14 01             	jmp    0x55f3
    54df:	83 ff 0d             	cmp    di,0xd
    54e2:	75 08                	jne    0x54ec
    54e4:	c7 46 f8 01 00       	mov    WORD PTR [bp-0x8],0x1
    54e9:	e9 07 01             	jmp    0x55f3
    54ec:	83 ff 1b             	cmp    di,0x1b
    54ef:	75 08                	jne    0x54f9
    54f1:	c7 46 f8 fe ff       	mov    WORD PTR [bp-0x8],0xfffe
    54f6:	e9 fa 00             	jmp    0x55f3
    54f9:	83 ff 08             	cmp    di,0x8
    54fc:	75 4a                	jne    0x5548
    54fe:	89 76 f4             	mov    WORD PTR [bp-0xc],si
    5501:	eb 1b                	jmp    0x551e
    5503:	8d 86 f0 fe          	lea    ax,[bp-0x110]
    5507:	8b 5e f4             	mov    bx,WORD PTR [bp-0xc]
    550a:	03 d8                	add    bx,ax
    550c:	36 8a 07             	mov    al,BYTE PTR ss:[bx]
    550f:	8d 96 ef fe          	lea    dx,[bp-0x111]
    5513:	8b 5e f4             	mov    bx,WORD PTR [bp-0xc]
    5516:	03 da                	add    bx,dx
    5518:	36 88 07             	mov    BYTE PTR ss:[bx],al
    551b:	ff 46 f4             	inc    WORD PTR [bp-0xc]
    551e:	8b 46 f4             	mov    ax,WORD PTR [bp-0xc]
    5521:	3b 46 0a             	cmp    ax,WORD PTR [bp+0xa]
    5524:	7c dd                	jl     0x5503
    5526:	8d 86 ef fe          	lea    ax,[bp-0x111]
    552a:	8b 5e 0a             	mov    bx,WORD PTR [bp+0xa]
    552d:	03 d8                	add    bx,ax
    552f:	36 c6 07 20          	mov    BYTE PTR ss:[bx],0x20
    5533:	8d 86 f0 fe          	lea    ax,[bp-0x110]
    5537:	8b 5e 0a             	mov    bx,WORD PTR [bp+0xa]
    553a:	03 d8                	add    bx,ax
    553c:	36 c6 07 00          	mov    BYTE PTR ss:[bx],0x0
    5540:	0b f6                	or     si,si
    5542:	7e 01                	jle    0x5545
    5544:	4e                   	dec    si
    5545:	e9 ab 00             	jmp    0x55f3
    5548:	83 7e 12 00          	cmp    WORD PTR [bp+0x12],0x0
    554c:	74 5b                	je     0x55a9
    554e:	f7 46 12 01 00       	test   WORD PTR [bp+0x12],0x1
    5553:	74 0d                	je     0x5562
    5555:	b8 55 07             	mov    ax,0x755
    5558:	8e c0                	mov    es,ax
    555a:	26 f6 85 15 01 0c    	test   BYTE PTR es:[di+0x115],0xc
    5560:	75 47                	jne    0x55a9
    5562:	f7 46 12 02 00       	test   WORD PTR [bp+0x12],0x2
    5567:	74 0d                	je     0x5576
    5569:	b8 55 07             	mov    ax,0x755
    556c:	8e c0                	mov    es,ax
    556e:	26 f6 85 15 01 02    	test   BYTE PTR es:[di+0x115],0x2
    5574:	75 33                	jne    0x55a9
    5576:	f7 46 12 04 00       	test   WORD PTR [bp+0x12],0x4
    557b:	74 14                	je     0x5591
    557d:	83 ff 2d             	cmp    di,0x2d
    5580:	74 27                	je     0x55a9
    5582:	83 ff 5f             	cmp    di,0x5f
    5585:	74 22                	je     0x55a9
    5587:	83 ff 24             	cmp    di,0x24
    558a:	74 1d                	je     0x55a9
    558c:	83 ff 7e             	cmp    di,0x7e
    558f:	74 18                	je     0x55a9
    5591:	f7 46 12 10 00       	test   WORD PTR [bp+0x12],0x10
    5596:	74 05                	je     0x559d
    5598:	83 ff 3a             	cmp    di,0x3a
    559b:	74 0c                	je     0x55a9
    559d:	f7 46 12 08 00       	test   WORD PTR [bp+0x12],0x8
    55a2:	74 4f                	je     0x55f3
    55a4:	83 ff 5c             	cmp    di,0x5c
    55a7:	75 4a                	jne    0x55f3
    55a9:	8b 46 0a             	mov    ax,WORD PTR [bp+0xa]
    55ac:	48                   	dec    ax
    55ad:	89 46 f4             	mov    WORD PTR [bp-0xc],ax
    55b0:	eb 1b                	jmp    0x55cd
    55b2:	8d 86 f0 fe          	lea    ax,[bp-0x110]
    55b6:	8b 5e f4             	mov    bx,WORD PTR [bp-0xc]
    55b9:	03 d8                	add    bx,ax
    55bb:	36 8a 07             	mov    al,BYTE PTR ss:[bx]
    55be:	8d 96 f1 fe          	lea    dx,[bp-0x10f]
    55c2:	8b 5e f4             	mov    bx,WORD PTR [bp-0xc]
    55c5:	03 da                	add    bx,dx
    55c7:	36 88 07             	mov    BYTE PTR ss:[bx],al
    55ca:	ff 4e f4             	dec    WORD PTR [bp-0xc]
    55cd:	39 76 f4             	cmp    WORD PTR [bp-0xc],si
    55d0:	7d e0                	jge    0x55b2
    55d2:	8d 86 f0 fe          	lea    ax,[bp-0x110]
    55d6:	8b 5e 0a             	mov    bx,WORD PTR [bp+0xa]
    55d9:	03 d8                	add    bx,ax
    55db:	36 c6 07 00          	mov    BYTE PTR ss:[bx],0x0
    55df:	57                   	push   di
    55e0:	9a 05 11 00 00       	call   0x0:0x1105
    55e5:	59                   	pop    cx
    55e6:	88 82 f0 fe          	mov    BYTE PTR [bp+si-0x110],al
    55ea:	8b 46 0a             	mov    ax,WORD PTR [bp+0xa]
    55ed:	48                   	dec    ax
    55ee:	3b c6                	cmp    ax,si
    55f0:	7e 01                	jle    0x55f3
    55f2:	46                   	inc    si
    55f3:	83 7e f8 ff          	cmp    WORD PTR [bp-0x8],0xffff
    55f7:	75 03                	jne    0x55fc
    55f9:	e9 e3 fd             	jmp    0x53df
    55fc:	83 7e f8 00          	cmp    WORD PTR [bp-0x8],0x0
    5600:	7e 2e                	jle    0x5630
    5602:	16                   	push   ss
    5603:	8d 86 f0 fe          	lea    ax,[bp-0x110]
    5607:	50                   	push   ax
    5608:	ff 76 10             	push   WORD PTR [bp+0x10]
    560b:	ff 76 0e             	push   WORD PTR [bp+0xe]
    560e:	9a 6b 45 00 00       	call   0x0:0x456b
    5613:	83 c4 08             	add    sp,0x8
    5616:	b8 20 00             	mov    ax,0x20
    5619:	50                   	push   ax
    561a:	ff 76 10             	push   WORD PTR [bp+0x10]
    561d:	ff 76 0e             	push   WORD PTR [bp+0xe]
    5620:	9a 2a 45 00 00       	call   0x0:0x452a
    5625:	83 c4 06             	add    sp,0x6
    5628:	8b d8                	mov    bx,ax
    562a:	8e c2                	mov    es,dx
    562c:	26 c6 07 00          	mov    BYTE PTR es:[bx],0x0
    5630:	8a 82 f0 fe          	mov    al,BYTE PTR [bp+si-0x110]
    5634:	88 46 fb             	mov    BYTE PTR [bp-0x5],al
    5637:	ff 76 08             	push   WORD PTR [bp+0x8]
    563a:	ff 76 06             	push   WORD PTR [bp+0x6]
    563d:	9a 46 24 00 00       	call   0x0:0x2446
    5642:	59                   	pop    cx
    5643:	59                   	pop    cx
    5644:	ff 76 0c             	push   WORD PTR [bp+0xc]
    5647:	9a d2 17 00 00       	call   0x0:0x17d2
    564c:	59                   	pop    cx
    564d:	c6 82 f0 fe 00       	mov    BYTE PTR [bp+si-0x110],0x0
    5652:	16                   	push   ss
    5653:	8d 86 f0 fe          	lea    ax,[bp-0x110]
    5657:	50                   	push   ax
    5658:	9a ed 19 00 00       	call   0x0:0x19ed
    565d:	59                   	pop    cx
    565e:	59                   	pop    cx
    565f:	8a 46 fb             	mov    al,BYTE PTR [bp-0x5]
    5662:	98                   	cbw
    5663:	50                   	push   ax
    5664:	1e                   	push   ds
    5665:	b8 16 02             	mov    ax,0x216
    5668:	50                   	push   ax
    5669:	9a ca 19 00 00       	call   0x0:0x19ca
    566e:	83 c4 06             	add    sp,0x6
    5671:	8a 46 fb             	mov    al,BYTE PTR [bp-0x5]
    5674:	88 82 f0 fe          	mov    BYTE PTR [bp+si-0x110],al
    5678:	16                   	push   ss
    5679:	8d 86 f1 fe          	lea    ax,[bp-0x10f]
    567d:	8b d6                	mov    dx,si
    567f:	03 d0                	add    dx,ax
    5681:	52                   	push   dx
    5682:	9a ed 19 00 00       	call   0x0:0x19ed
    5687:	59                   	pop    cx
    5688:	59                   	pop    cx
    5689:	8a 86 e8 fe          	mov    al,BYTE PTR [bp-0x118]
    568d:	b4 00                	mov    ah,0x0
    568f:	50                   	push   ax
    5690:	9a d2 17 00 00       	call   0x0:0x17d2
    5695:	59                   	pop    cx
    5696:	8b 46 f8             	mov    ax,WORD PTR [bp-0x8]
    5699:	eb 00                	jmp    0x569b
    569b:	1f                   	pop    ds
    569c:	5f                   	pop    di
    569d:	5e                   	pop    si
    569e:	8b e5                	mov    sp,bp
    56a0:	5d                   	pop    bp
    56a1:	cb                   	retf
    56a2:	30 0b                	xor    BYTE PTR [bp+di],cl
    56a4:	7c 0b                	jl     0x56b1
    56a6:	7c 0b                	jl     0x56b3
    56a8:	7c 0b                	jl     0x56b5
    56aa:	7c 0b                	jl     0x56b7
    56ac:	7c 0b                	jl     0x56b9
    56ae:	7c 0b                	jl     0x56bb
    56b0:	75 0b                	jne    0x56bd
    56b2:	7c 0b                	jl     0x56bf
    56b4:	7c 0b                	jl     0x56c1
    56b6:	37                   	aaa
    56b7:	0b 10                	or     dx,WORD PTR [bx+si]
    56b9:	0b 7c 0b             	or     di,WORD PTR [si+0xb]
    56bc:	7c 0b                	jl     0x56c9
    56be:	17                   	pop    ss
    56bf:	0b 7c 0b             	or     di,WORD PTR [si+0xb]
    56c2:	1e                   	push   ds
    56c3:	0b 7c 0b             	or     di,WORD PTR [si+0xb]
    56c6:	3b 0b                	cmp    cx,WORD PTR [bp+di]
    56c8:	10 0b                	adc    BYTE PTR [bp+di],cl
    56ca:	55                   	push   bp
    56cb:	8b ec                	mov    bp,sp
    56cd:	83 ec 04             	sub    sp,0x4
    56d0:	1e                   	push   ds
    56d1:	b8 86 06             	mov    ax,0x686
    56d4:	8e d8                	mov    ds,ax
    56d6:	c7 46 fe 00 00       	mov    WORD PTR [bp-0x2],0x0
    56db:	c7 46 fc 00 00       	mov    WORD PTR [bp-0x4],0x0
    56e0:	1e                   	push   ds
    56e1:	b8 19 02             	mov    ax,0x219
    56e4:	50                   	push   ax
    56e5:	ff 76 08             	push   WORD PTR [bp+0x8]
    56e8:	ff 76 06             	push   WORD PTR [bp+0x6]
    56eb:	9a d1 33 00 00       	call   0x0:0x33d1
    56f0:	83 c4 08             	add    sp,0x8
    56f3:	89 56 fe             	mov    WORD PTR [bp-0x2],dx
    56f6:	89 46 fc             	mov    WORD PTR [bp-0x4],ax
    56f9:	8b 46 fc             	mov    ax,WORD PTR [bp-0x4]
    56fc:	0b 46 fe             	or     ax,WORD PTR [bp-0x2]
    56ff:	74 12                	je     0x5713
    5701:	ff 76 fe             	push   WORD PTR [bp-0x2]
    5704:	ff 76 fc             	push   WORD PTR [bp-0x4]
    5707:	9a da 2e 00 00       	call   0x0:0x2eda
    570c:	59                   	pop    cx
    570d:	59                   	pop    cx
    570e:	b8 01 00             	mov    ax,0x1
    5711:	eb 04                	jmp    0x5717
    5713:	33 c0                	xor    ax,ax
    5715:	eb fa                	jmp    0x5711
    5717:	1f                   	pop    ds
    5718:	8b e5                	mov    sp,bp
    571a:	5d                   	pop    bp
    571b:	cb                   	retf
    571c:	55                   	push   bp
    571d:	8b ec                	mov    bp,sp
    571f:	81 ec 04 01          	sub    sp,0x104
    5723:	1e                   	push   ds
    5724:	b8 86 06             	mov    ax,0x686
    5727:	8e d8                	mov    ds,ax
    5729:	c7 46 fe 00 00       	mov    WORD PTR [bp-0x2],0x0
    572e:	c7 46 fc 00 00       	mov    WORD PTR [bp-0x4],0x0
    5733:	ff 76 0a             	push   WORD PTR [bp+0xa]
    5736:	ff 76 08             	push   WORD PTR [bp+0x8]
    5739:	16                   	push   ss
    573a:	8d 86 fc fe          	lea    ax,[bp-0x104]
    573e:	50                   	push   ax
    573f:	9a 6b 45 00 00       	call   0x0:0x456b
    5744:	83 c4 08             	add    sp,0x8
    5747:	1e                   	push   ds
    5748:	b8 1c 02             	mov    ax,0x21c
    574b:	50                   	push   ax
    574c:	16                   	push   ss
    574d:	8d 86 fc fe          	lea    ax,[bp-0x104]
    5751:	50                   	push   ax
    5752:	9a e6 44 00 00       	call   0x0:0x44e6
    5757:	83 c4 08             	add    sp,0x8
    575a:	1e                   	push   ds
    575b:	b8 25 02             	mov    ax,0x225
    575e:	50                   	push   ax
    575f:	16                   	push   ss
    5760:	8d 86 fc fe          	lea    ax,[bp-0x104]
    5764:	50                   	push   ax
    5765:	9a d1 33 00 00       	call   0x0:0x33d1
    576a:	83 c4 08             	add    sp,0x8
    576d:	89 56 fe             	mov    WORD PTR [bp-0x2],dx
    5770:	89 46 fc             	mov    WORD PTR [bp-0x4],ax
    5773:	8b 46 fc             	mov    ax,WORD PTR [bp-0x4]
    5776:	0b 46 fe             	or     ax,WORD PTR [bp-0x2]
    5779:	74 35                	je     0x57b0
    577b:	ff 76 0a             	push   WORD PTR [bp+0xa]
    577e:	ff 76 08             	push   WORD PTR [bp+0x8]
    5781:	8a 46 06             	mov    al,BYTE PTR [bp+0x6]
    5784:	98                   	cbw
    5785:	50                   	push   ax
    5786:	8a 46 06             	mov    al,BYTE PTR [bp+0x6]
    5789:	98                   	cbw
    578a:	50                   	push   ax
    578b:	1e                   	push   ds
    578c:	b8 27 02             	mov    ax,0x227
    578f:	50                   	push   ax
    5790:	ff 76 fe             	push   WORD PTR [bp-0x2]
    5793:	ff 76 fc             	push   WORD PTR [bp-0x4]
    5796:	9a 0d 34 00 00       	call   0x0:0x340d
    579b:	83 c4 10             	add    sp,0x10
    579e:	ff 76 fe             	push   WORD PTR [bp-0x2]
    57a1:	ff 76 fc             	push   WORD PTR [bp-0x4]
    57a4:	9a da 2e 00 00       	call   0x0:0x2eda
    57a9:	59                   	pop    cx
    57aa:	59                   	pop    cx
    57ab:	b8 01 00             	mov    ax,0x1
    57ae:	eb 04                	jmp    0x57b4
    57b0:	33 c0                	xor    ax,ax
    57b2:	eb fa                	jmp    0x57ae
    57b4:	1f                   	pop    ds
    57b5:	8b e5                	mov    sp,bp
    57b7:	5d                   	pop    bp
    57b8:	cb                   	retf
    57b9:	55                   	push   bp
    57ba:	8b ec                	mov    bp,sp
    57bc:	81 ec 04 01          	sub    sp,0x104
    57c0:	56                   	push   si
    57c1:	57                   	push   di
    57c2:	1e                   	push   ds
    57c3:	b8 86 06             	mov    ax,0x686
    57c6:	8e d8                	mov    ds,ax
    57c8:	8b 76 0a             	mov    si,WORD PTR [bp+0xa]
    57cb:	8b 7e 0c             	mov    di,WORD PTR [bp+0xc]
    57ce:	c7 46 fe 00 00       	mov    WORD PTR [bp-0x2],0x0
    57d3:	c7 46 fc 00 00       	mov    WORD PTR [bp-0x4],0x0
    57d8:	ff 76 08             	push   WORD PTR [bp+0x8]
    57db:	ff 76 06             	push   WORD PTR [bp+0x6]
    57de:	16                   	push   ss
    57df:	8d 86 fc fe          	lea    ax,[bp-0x104]
    57e3:	50                   	push   ax
    57e4:	9a 6b 45 00 00       	call   0x0:0x456b
    57e9:	83 c4 08             	add    sp,0x8
    57ec:	1e                   	push   ds
    57ed:	b8 3b 02             	mov    ax,0x23b
    57f0:	50                   	push   ax
    57f1:	16                   	push   ss
    57f2:	8d 86 fc fe          	lea    ax,[bp-0x104]
    57f6:	50                   	push   ax
    57f7:	9a e6 44 00 00       	call   0x0:0x44e6
    57fc:	83 c4 08             	add    sp,0x8
    57ff:	1e                   	push   ds
    5800:	b8 44 02             	mov    ax,0x244
    5803:	50                   	push   ax
    5804:	16                   	push   ss
    5805:	8d 86 fc fe          	lea    ax,[bp-0x104]
    5809:	50                   	push   ax
    580a:	9a d1 33 00 00       	call   0x0:0x33d1
    580f:	83 c4 08             	add    sp,0x8
    5812:	89 56 fe             	mov    WORD PTR [bp-0x2],dx
    5815:	89 46 fc             	mov    WORD PTR [bp-0x4],ax
    5818:	8b 46 fc             	mov    ax,WORD PTR [bp-0x4]
    581b:	0b 46 fe             	or     ax,WORD PTR [bp-0x2]
    581e:	74 7b                	je     0x589b
    5820:	1e                   	push   ds
    5821:	b8 46 02             	mov    ax,0x246
    5824:	50                   	push   ax
    5825:	ff 76 fe             	push   WORD PTR [bp-0x2]
    5828:	ff 76 fc             	push   WORD PTR [bp-0x4]
    582b:	9a 0d 34 00 00       	call   0x0:0x340d
    5830:	83 c4 08             	add    sp,0x8
    5833:	1e                   	push   ds
    5834:	b8 60 02             	mov    ax,0x260
    5837:	50                   	push   ax
    5838:	ff 76 fe             	push   WORD PTR [bp-0x2]
    583b:	ff 76 fc             	push   WORD PTR [bp-0x4]
    583e:	9a 0d 34 00 00       	call   0x0:0x340d
    5843:	83 c4 08             	add    sp,0x8
    5846:	1e                   	push   ds
    5847:	b8 88 02             	mov    ax,0x288
    584a:	50                   	push   ax
    584b:	ff 76 fe             	push   WORD PTR [bp-0x2]
    584e:	ff 76 fc             	push   WORD PTR [bp-0x4]
    5851:	9a 0d 34 00 00       	call   0x0:0x340d
    5856:	83 c4 08             	add    sp,0x8
    5859:	0b f6                	or     si,si
    585b:	7e 14                	jle    0x5871
    585d:	56                   	push   si
    585e:	1e                   	push   ds
    585f:	b8 9b 02             	mov    ax,0x29b
    5862:	50                   	push   ax
    5863:	ff 76 fe             	push   WORD PTR [bp-0x2]
    5866:	ff 76 fc             	push   WORD PTR [bp-0x4]
    5869:	9a 0d 34 00 00       	call   0x0:0x340d
    586e:	83 c4 0a             	add    sp,0xa
    5871:	0b ff                	or     di,di
    5873:	7e 14                	jle    0x5889
    5875:	57                   	push   di
    5876:	1e                   	push   ds
    5877:	b8 a7 02             	mov    ax,0x2a7
    587a:	50                   	push   ax
    587b:	ff 76 fe             	push   WORD PTR [bp-0x2]
    587e:	ff 76 fc             	push   WORD PTR [bp-0x4]
    5881:	9a 0d 34 00 00       	call   0x0:0x340d
    5886:	83 c4 0a             	add    sp,0xa
    5889:	ff 76 fe             	push   WORD PTR [bp-0x2]
    588c:	ff 76 fc             	push   WORD PTR [bp-0x4]
    588f:	9a da 2e 00 00       	call   0x0:0x2eda
    5894:	59                   	pop    cx
    5895:	59                   	pop    cx
    5896:	b8 01 00             	mov    ax,0x1
    5899:	eb 04                	jmp    0x589f
    589b:	33 c0                	xor    ax,ax
    589d:	eb fa                	jmp    0x5899
    589f:	1f                   	pop    ds
    58a0:	5f                   	pop    di
    58a1:	5e                   	pop    si
    58a2:	8b e5                	mov    sp,bp
    58a4:	5d                   	pop    bp
    58a5:	cb                   	retf
    58a6:	55                   	push   bp
    58a7:	8b ec                	mov    bp,sp
    58a9:	81 ec 08 02          	sub    sp,0x208
    58ad:	1e                   	push   ds
    58ae:	b8 86 06             	mov    ax,0x686
    58b1:	8e d8                	mov    ds,ax
    58b3:	c7 46 fe 00 00       	mov    WORD PTR [bp-0x2],0x0
    58b8:	c7 46 fc 00 00       	mov    WORD PTR [bp-0x4],0x0
    58bd:	c7 46 fa 00 00       	mov    WORD PTR [bp-0x6],0x0
    58c2:	c7 46 f8 00 00       	mov    WORD PTR [bp-0x8],0x0
    58c7:	ff 76 08             	push   WORD PTR [bp+0x8]
    58ca:	ff 76 06             	push   WORD PTR [bp+0x6]
    58cd:	16                   	push   ss
    58ce:	8d 86 f8 fe          	lea    ax,[bp-0x108]
    58d2:	50                   	push   ax
    58d3:	9a 6b 45 00 00       	call   0x0:0x456b
    58d8:	83 c4 08             	add    sp,0x8
    58db:	1e                   	push   ds
    58dc:	b8 b1 02             	mov    ax,0x2b1
    58df:	50                   	push   ax
    58e0:	16                   	push   ss
    58e1:	8d 86 f8 fe          	lea    ax,[bp-0x108]
    58e5:	50                   	push   ax
    58e6:	9a e6 44 00 00       	call   0x0:0x44e6
    58eb:	83 c4 08             	add    sp,0x8
    58ee:	c4 5e 0a             	les    bx,DWORD PTR [bp+0xa]
    58f1:	26 c7 07 00 00       	mov    WORD PTR es:[bx],0x0
    58f6:	c4 5e 0e             	les    bx,DWORD PTR [bp+0xe]
    58f9:	26 c7 07 00 00       	mov    WORD PTR es:[bx],0x0
    58fe:	1e                   	push   ds
    58ff:	b8 ba 02             	mov    ax,0x2ba
    5902:	50                   	push   ax
    5903:	16                   	push   ss
    5904:	8d 86 f8 fe          	lea    ax,[bp-0x108]
    5908:	50                   	push   ax
    5909:	9a d1 33 00 00       	call   0x0:0x33d1
    590e:	83 c4 08             	add    sp,0x8
    5911:	89 56 fe             	mov    WORD PTR [bp-0x2],dx
    5914:	89 46 fc             	mov    WORD PTR [bp-0x4],ax
    5917:	8b 46 fc             	mov    ax,WORD PTR [bp-0x4]
    591a:	0b 46 fe             	or     ax,WORD PTR [bp-0x2]
    591d:	75 03                	jne    0x5922
    591f:	e9 e6 00             	jmp    0x5a08
    5922:	e9 c3 00             	jmp    0x59e8
    5925:	ff 76 fe             	push   WORD PTR [bp-0x2]
    5928:	ff 76 fc             	push   WORD PTR [bp-0x4]
    592b:	b8 fe 00             	mov    ax,0xfe
    592e:	50                   	push   ax
    592f:	16                   	push   ss
    5930:	8d 86 f8 fd          	lea    ax,[bp-0x208]
    5934:	50                   	push   ax
    5935:	9a 6d 30 00 00       	call   0x0:0x306d
    593a:	83 c4 0a             	add    sp,0xa
    593d:	80 be f8 fd 23       	cmp    BYTE PTR [bp-0x208],0x23
    5942:	75 06                	jne    0x594a
    5944:	e9 a1 00             	jmp    0x59e8
    5947:	e9 9e 00             	jmp    0x59e8
    594a:	1e                   	push   ds
    594b:	b8 bc 02             	mov    ax,0x2bc
    594e:	50                   	push   ax
    594f:	16                   	push   ss
    5950:	8d 86 f8 fd          	lea    ax,[bp-0x208]
    5954:	50                   	push   ax
    5955:	9a 84 46 00 00       	call   0x0:0x4684
    595a:	83 c4 08             	add    sp,0x8
    595d:	0b c2                	or     ax,dx
    595f:	74 39                	je     0x599a
    5961:	1e                   	push   ds
    5962:	b8 c0 02             	mov    ax,0x2c0
    5965:	50                   	push   ax
    5966:	16                   	push   ss
    5967:	8d 86 f8 fd          	lea    ax,[bp-0x208]
    596b:	50                   	push   ax
    596c:	9a 84 46 00 00       	call   0x0:0x4684
    5971:	83 c4 08             	add    sp,0x8
    5974:	89 56 fa             	mov    WORD PTR [bp-0x6],dx
    5977:	89 46 f8             	mov    WORD PTR [bp-0x8],ax
    597a:	8b 46 f8             	mov    ax,WORD PTR [bp-0x8]
    597d:	0b 46 fa             	or     ax,WORD PTR [bp-0x6]
    5980:	74 16                	je     0x5998
    5982:	ff 46 f8             	inc    WORD PTR [bp-0x8]
    5985:	ff 76 fa             	push   WORD PTR [bp-0x6]
    5988:	ff 76 f8             	push   WORD PTR [bp-0x8]
    598b:	9a 2e 2d 00 00       	call   0x0:0x2d2e
    5990:	59                   	pop    cx
    5991:	59                   	pop    cx
    5992:	c4 5e 0e             	les    bx,DWORD PTR [bp+0xe]
    5995:	26 89 07             	mov    WORD PTR es:[bx],ax
    5998:	eb 4e                	jmp    0x59e8
    599a:	1e                   	push   ds
    599b:	b8 c2 02             	mov    ax,0x2c2
    599e:	50                   	push   ax
    599f:	16                   	push   ss
    59a0:	8d 86 f8 fd          	lea    ax,[bp-0x208]
    59a4:	50                   	push   ax
    59a5:	9a 84 46 00 00       	call   0x0:0x4684
    59aa:	83 c4 08             	add    sp,0x8
    59ad:	0b c2                	or     ax,dx
    59af:	74 37                	je     0x59e8
    59b1:	1e                   	push   ds
    59b2:	b8 c8 02             	mov    ax,0x2c8
    59b5:	50                   	push   ax
    59b6:	16                   	push   ss
    59b7:	8d 86 f8 fd          	lea    ax,[bp-0x208]
    59bb:	50                   	push   ax
    59bc:	9a 84 46 00 00       	call   0x0:0x4684
    59c1:	83 c4 08             	add    sp,0x8
    59c4:	89 56 fa             	mov    WORD PTR [bp-0x6],dx
    59c7:	89 46 f8             	mov    WORD PTR [bp-0x8],ax
    59ca:	8b 46 f8             	mov    ax,WORD PTR [bp-0x8]
    59cd:	0b 46 fa             	or     ax,WORD PTR [bp-0x6]
    59d0:	74 16                	je     0x59e8
    59d2:	ff 46 f8             	inc    WORD PTR [bp-0x8]
    59d5:	ff 76 fa             	push   WORD PTR [bp-0x6]
    59d8:	ff 76 f8             	push   WORD PTR [bp-0x8]
    59db:	9a 2e 2d 00 00       	call   0x0:0x2d2e
    59e0:	59                   	pop    cx
    59e1:	59                   	pop    cx
    59e2:	c4 5e 0a             	les    bx,DWORD PTR [bp+0xa]
    59e5:	26 89 07             	mov    WORD PTR es:[bx],ax
    59e8:	c4 5e fc             	les    bx,DWORD PTR [bp-0x4]
    59eb:	26 f7 47 02 20 00    	test   WORD PTR es:[bx+0x2],0x20
    59f1:	75 03                	jne    0x59f6
    59f3:	e9 2f ff             	jmp    0x5925
    59f6:	ff 76 fe             	push   WORD PTR [bp-0x2]
    59f9:	ff 76 fc             	push   WORD PTR [bp-0x4]
    59fc:	9a da 2e 00 00       	call   0x0:0x2eda
    5a01:	59                   	pop    cx
    5a02:	59                   	pop    cx
    5a03:	b8 01 00             	mov    ax,0x1
    5a06:	eb 04                	jmp    0x5a0c
    5a08:	33 c0                	xor    ax,ax
    5a0a:	eb fa                	jmp    0x5a06
    5a0c:	1f                   	pop    ds
    5a0d:	8b e5                	mov    sp,bp
    5a0f:	5d                   	pop    bp
    5a10:	cb                   	retf
    5a11:	55                   	push   bp
    5a12:	8b ec                	mov    bp,sp
    5a14:	81 ec 04 05          	sub    sp,0x504
    5a18:	1e                   	push   ds
    5a19:	b8 86 06             	mov    ax,0x686
    5a1c:	8e d8                	mov    ds,ax
    5a1e:	c7 46 fe 00 00       	mov    WORD PTR [bp-0x2],0x0
    5a23:	c7 46 fc 00 00       	mov    WORD PTR [bp-0x4],0x0
    5a28:	ff 76 08             	push   WORD PTR [bp+0x8]
    5a2b:	ff 76 06             	push   WORD PTR [bp+0x6]
    5a2e:	16                   	push   ss
    5a2f:	8d 86 fc fe          	lea    ax,[bp-0x104]
    5a33:	50                   	push   ax
    5a34:	9a 6b 45 00 00       	call   0x0:0x456b
    5a39:	83 c4 08             	add    sp,0x8
    5a3c:	1e                   	push   ds
    5a3d:	b8 ca 02             	mov    ax,0x2ca
    5a40:	50                   	push   ax
    5a41:	16                   	push   ss
    5a42:	8d 86 fc fe          	lea    ax,[bp-0x104]
    5a46:	50                   	push   ax
    5a47:	9a e6 44 00 00       	call   0x0:0x44e6
    5a4c:	83 c4 08             	add    sp,0x8
    5a4f:	1e                   	push   ds
    5a50:	b8 d3 02             	mov    ax,0x2d3
    5a53:	50                   	push   ax
    5a54:	16                   	push   ss
    5a55:	8d 86 fc fe          	lea    ax,[bp-0x104]
    5a59:	50                   	push   ax
    5a5a:	9a d1 33 00 00       	call   0x0:0x33d1
    5a5f:	83 c4 08             	add    sp,0x8
    5a62:	89 56 fe             	mov    WORD PTR [bp-0x2],dx
    5a65:	89 46 fc             	mov    WORD PTR [bp-0x4],ax
    5a68:	8b 46 fc             	mov    ax,WORD PTR [bp-0x4]
    5a6b:	0b 46 fe             	or     ax,WORD PTR [bp-0x2]
    5a6e:	74 7d                	je     0x5aed
    5a70:	ff 76 fe             	push   WORD PTR [bp-0x2]
    5a73:	ff 76 fc             	push   WORD PTR [bp-0x4]
    5a76:	b8 fe 00             	mov    ax,0xfe
    5a79:	50                   	push   ax
    5a7a:	16                   	push   ss
    5a7b:	8d 86 fc fd          	lea    ax,[bp-0x204]
    5a7f:	50                   	push   ax
    5a80:	9a 6d 30 00 00       	call   0x0:0x306d
    5a85:	83 c4 0a             	add    sp,0xa
    5a88:	16                   	push   ss
    5a89:	8d 86 fc fb          	lea    ax,[bp-0x404]
    5a8d:	50                   	push   ax
    5a8e:	16                   	push   ss
    5a8f:	8d 86 fc fc          	lea    ax,[bp-0x304]
    5a93:	50                   	push   ax
    5a94:	16                   	push   ss
    5a95:	8d 86 fc fa          	lea    ax,[bp-0x504]
    5a99:	50                   	push   ax
    5a9a:	1e                   	push   ds
    5a9b:	b8 d5 02             	mov    ax,0x2d5
    5a9e:	50                   	push   ax
    5a9f:	16                   	push   ss
    5aa0:	8d 86 fc fd          	lea    ax,[bp-0x204]
    5aa4:	50                   	push   ax
    5aa5:	9a 91 44 00 00       	call   0x0:0x4491
    5aaa:	83 c4 14             	add    sp,0x14
    5aad:	8b 46 0a             	mov    ax,WORD PTR [bp+0xa]
    5ab0:	0b 46 0c             	or     ax,WORD PTR [bp+0xc]
    5ab3:	74 0a                	je     0x5abf
    5ab5:	c4 5e 0a             	les    bx,DWORD PTR [bp+0xa]
    5ab8:	8a 86 fc fc          	mov    al,BYTE PTR [bp-0x304]
    5abc:	26 88 07             	mov    BYTE PTR es:[bx],al
    5abf:	8b 46 0e             	mov    ax,WORD PTR [bp+0xe]
    5ac2:	0b 46 10             	or     ax,WORD PTR [bp+0x10]
    5ac5:	74 14                	je     0x5adb
    5ac7:	16                   	push   ss
    5ac8:	8d 86 fc fb          	lea    ax,[bp-0x404]
    5acc:	50                   	push   ax
    5acd:	ff 76 10             	push   WORD PTR [bp+0x10]
    5ad0:	ff 76 0e             	push   WORD PTR [bp+0xe]
    5ad3:	9a 6b 45 00 00       	call   0x0:0x456b
    5ad8:	83 c4 08             	add    sp,0x8
    5adb:	ff 76 fe             	push   WORD PTR [bp-0x2]
    5ade:	ff 76 fc             	push   WORD PTR [bp-0x4]
    5ae1:	9a da 2e 00 00       	call   0x0:0x2eda
    5ae6:	59                   	pop    cx
    5ae7:	59                   	pop    cx
    5ae8:	b8 01 00             	mov    ax,0x1
    5aeb:	eb 04                	jmp    0x5af1
    5aed:	33 c0                	xor    ax,ax
    5aef:	eb fa                	jmp    0x5aeb
    5af1:	1f                   	pop    ds
    5af2:	8b e5                	mov    sp,bp
    5af4:	5d                   	pop    bp
    5af5:	cb                   	retf
    5af6:	55                   	push   bp
    5af7:	8b ec                	mov    bp,sp
    5af9:	81 ec 4a 06          	sub    sp,0x64a
    5afd:	56                   	push   si
    5afe:	57                   	push   di
    5aff:	1e                   	push   ds
    5b00:	b8 86 06             	mov    ax,0x686
    5b03:	8e d8                	mov    ds,ax
    5b05:	c7 46 fc 00 00       	mov    WORD PTR [bp-0x4],0x0
    5b0a:	c7 46 fa 00 00       	mov    WORD PTR [bp-0x6],0x0
    5b0f:	c7 46 f2 00 00       	mov    WORD PTR [bp-0xe],0x0
    5b14:	c7 46 f0 00 00       	mov    WORD PTR [bp-0x10],0x0
    5b19:	c7 46 ee 00 00       	mov    WORD PTR [bp-0x12],0x0
    5b1e:	c7 46 ec 00 00       	mov    WORD PTR [bp-0x14],0x0
    5b23:	c7 46 ea 00 00       	mov    WORD PTR [bp-0x16],0x0
    5b28:	c7 46 e8 00 00       	mov    WORD PTR [bp-0x18],0x0
    5b2d:	c7 46 e6 00 00       	mov    WORD PTR [bp-0x1a],0x0
    5b32:	9a ac 04 00 00       	call   0x0:0x4ac
    5b37:	89 46 f6             	mov    WORD PTR [bp-0xa],ax
    5b3a:	b8 fe 00             	mov    ax,0xfe
    5b3d:	50                   	push   ax
    5b3e:	16                   	push   ss
    5b3f:	8d 86 e2 fa          	lea    ax,[bp-0x51e]
    5b43:	50                   	push   ax
    5b44:	9a 3f 3a 00 00       	call   0x0:0x3a3f
    5b49:	83 c4 06             	add    sp,0x6
    5b4c:	c6 86 e2 f9 00       	mov    BYTE PTR [bp-0x61e],0x0
    5b51:	c6 46 f9 44          	mov    BYTE PTR [bp-0x7],0x44
    5b55:	1e                   	push   ds
    5b56:	b8 df 02             	mov    ax,0x2df
    5b59:	50                   	push   ax
    5b5a:	16                   	push   ss
    5b5b:	8d 86 e2 fe          	lea    ax,[bp-0x11e]
    5b5f:	50                   	push   ax
    5b60:	9a 6b 45 00 00       	call   0x0:0x456b
    5b65:	83 c4 08             	add    sp,0x8
    5b68:	c4 5e 08             	les    bx,DWORD PTR [bp+0x8]
    5b6b:	26 8b 07             	mov    ax,WORD PTR es:[bx]
    5b6e:	26 0b 47 02          	or     ax,WORD PTR es:[bx+0x2]
    5b72:	74 7d                	je     0x5bf1
    5b74:	c4 5e 08             	les    bx,DWORD PTR [bp+0x8]
    5b77:	26 ff 77 02          	push   WORD PTR es:[bx+0x2]
    5b7b:	26 ff 37             	push   WORD PTR es:[bx]
    5b7e:	16                   	push   ss
    5b7f:	8d 86 e2 f9          	lea    ax,[bp-0x61e]
    5b83:	50                   	push   ax
    5b84:	9a 6b 45 00 00       	call   0x0:0x456b
    5b89:	83 c4 08             	add    sp,0x8
    5b8c:	16                   	push   ss
    5b8d:	8d 86 e2 f9          	lea    ax,[bp-0x61e]
    5b91:	50                   	push   ax
    5b92:	9a f9 46 00 00       	call   0x0:0x46f9
    5b97:	59                   	pop    cx
    5b98:	59                   	pop    cx
    5b99:	80 be e3 f9 3a       	cmp    BYTE PTR [bp-0x61d],0x3a
    5b9e:	75 16                	jne    0x5bb6
    5ba0:	8a 86 e2 f9          	mov    al,BYTE PTR [bp-0x61e]
    5ba4:	98                   	cbw
    5ba5:	05 bf ff             	add    ax,0xffbf
    5ba8:	50                   	push   ax
    5ba9:	9a cd 04 00 00       	call   0x0:0x4cd
    5bae:	59                   	pop    cx
    5baf:	8a 86 e2 f9          	mov    al,BYTE PTR [bp-0x61e]
    5bb3:	88 46 f9             	mov    BYTE PTR [bp-0x7],al
    5bb6:	b8 5c 00             	mov    ax,0x5c
    5bb9:	50                   	push   ax
    5bba:	16                   	push   ss
    5bbb:	8d 86 e2 f9          	lea    ax,[bp-0x61e]
    5bbf:	50                   	push   ax
    5bc0:	9a 34 46 00 00       	call   0x0:0x4634
    5bc5:	83 c4 06             	add    sp,0x6
    5bc8:	89 56 f2             	mov    WORD PTR [bp-0xe],dx
    5bcb:	89 46 f0             	mov    WORD PTR [bp-0x10],ax
    5bce:	8b 46 f0             	mov    ax,WORD PTR [bp-0x10]
    5bd1:	0b 46 f2             	or     ax,WORD PTR [bp-0xe]
    5bd4:	74 07                	je     0x5bdd
    5bd6:	c4 5e f0             	les    bx,DWORD PTR [bp-0x10]
    5bd9:	26 c6 07 00          	mov    BYTE PTR es:[bx],0x0
    5bdd:	16                   	push   ss
    5bde:	8d 86 e2 f9          	lea    ax,[bp-0x61e]
    5be2:	50                   	push   ax
    5be3:	9a bc 02 00 00       	call   0x0:0x2bc
    5be8:	59                   	pop    cx
    5be9:	59                   	pop    cx
    5bea:	16                   	push   ss
    5beb:	8d 86 e2 f9          	lea    ax,[bp-0x61e]
    5bef:	eb 0d                	jmp    0x5bfe
    5bf1:	8a 46 f6             	mov    al,BYTE PTR [bp-0xa]
    5bf4:	04 42                	add    al,0x42
    5bf6:	88 46 f9             	mov    BYTE PTR [bp-0x7],al
    5bf9:	16                   	push   ss
    5bfa:	8d 86 e2 fa          	lea    ax,[bp-0x51e]
    5bfe:	50                   	push   ax
    5bff:	16                   	push   ss
    5c00:	8d 86 e2 fe          	lea    ax,[bp-0x11e]
    5c04:	50                   	push   ax
    5c05:	9a 6b 45 00 00       	call   0x0:0x456b
    5c0a:	83 c4 08             	add    sp,0x8
    5c0d:	1e                   	push   ds
    5c0e:	b8 e6 02             	mov    ax,0x2e6
    5c11:	50                   	push   ax
    5c12:	0e                   	push   cs
    5c13:	e8 b4 fa             	call   0x56ca
    5c16:	59                   	pop    cx
    5c17:	59                   	pop    cx
    5c18:	89 46 ee             	mov    WORD PTR [bp-0x12],ax
    5c1b:	1e                   	push   ds
    5c1c:	b8 ee 02             	mov    ax,0x2ee
    5c1f:	50                   	push   ax
    5c20:	0e                   	push   cs
    5c21:	e8 a6 fa             	call   0x56ca
    5c24:	59                   	pop    cx
    5c25:	59                   	pop    cx
    5c26:	89 46 ec             	mov    WORD PTR [bp-0x14],ax
    5c29:	1e                   	push   ds
    5c2a:	b8 f6 02             	mov    ax,0x2f6
    5c2d:	50                   	push   ax
    5c2e:	0e                   	push   cs
    5c2f:	e8 98 fa             	call   0x56ca
    5c32:	59                   	pop    cx
    5c33:	59                   	pop    cx
    5c34:	89 46 ea             	mov    WORD PTR [bp-0x16],ax
    5c37:	83 7e ee 00          	cmp    WORD PTR [bp-0x12],0x0
    5c3b:	75 1b                	jne    0x5c58
    5c3d:	83 7e ea 00          	cmp    WORD PTR [bp-0x16],0x0
    5c41:	75 15                	jne    0x5c58
    5c43:	1e                   	push   ds
    5c44:	b8 fe 02             	mov    ax,0x2fe
    5c47:	50                   	push   ax
    5c48:	16                   	push   ss
    5c49:	8d 86 e2 fe          	lea    ax,[bp-0x11e]
    5c4d:	50                   	push   ax
    5c4e:	9a 6b 45 00 00       	call   0x0:0x456b
    5c53:	83 c4 08             	add    sp,0x8
    5c56:	eb 03                	jmp    0x5c5b
    5c58:	fe 46 f9             	inc    BYTE PTR [bp-0x7]
    5c5b:	83 7e ee 00          	cmp    WORD PTR [bp-0x12],0x0
    5c5f:	74 19                	je     0x5c7a
    5c61:	16                   	push   ss
    5c62:	8d 46 fa             	lea    ax,[bp-0x6]
    5c65:	50                   	push   ax
    5c66:	16                   	push   ss
    5c67:	8d 46 fc             	lea    ax,[bp-0x4]
    5c6a:	50                   	push   ax
    5c6b:	1e                   	push   ds
    5c6c:	b8 05 03             	mov    ax,0x305
    5c6f:	50                   	push   ax
    5c70:	0e                   	push   cs
    5c71:	e8 32 fc             	call   0x58a6
    5c74:	83 c4 0c             	add    sp,0xc
    5c77:	89 46 ee             	mov    WORD PTR [bp-0x12],ax
    5c7a:	83 7e ea 00          	cmp    WORD PTR [bp-0x16],0x0
    5c7e:	74 1a                	je     0x5c9a
    5c80:	16                   	push   ss
    5c81:	8d 86 e2 fe          	lea    ax,[bp-0x11e]
    5c85:	50                   	push   ax
    5c86:	16                   	push   ss
    5c87:	8d 46 f9             	lea    ax,[bp-0x7]
    5c8a:	50                   	push   ax
    5c8b:	1e                   	push   ds
    5c8c:	b8 07 03             	mov    ax,0x307
    5c8f:	50                   	push   ax
    5c90:	0e                   	push   cs
    5c91:	e8 7d fd             	call   0x5a11
    5c94:	83 c4 0c             	add    sp,0xc
    5c97:	89 46 ea             	mov    WORD PTR [bp-0x16],ax
    5c9a:	b8 19 00             	mov    ax,0x19
    5c9d:	50                   	push   ax
    5c9e:	b8 50 00             	mov    ax,0x50
    5ca1:	50                   	push   ax
    5ca2:	b8 01 00             	mov    ax,0x1
    5ca5:	50                   	push   ax
    5ca6:	b8 01 00             	mov    ax,0x1
    5ca9:	50                   	push   ax
    5caa:	9a a8 2c 00 00       	call   0x0:0x2ca8
    5caf:	83 c4 08             	add    sp,0x8
    5cb2:	b8 03 00             	mov    ax,0x3
    5cb5:	50                   	push   ax
    5cb6:	9a c2 2b 00 00       	call   0x0:0x2bc2
    5cbb:	59                   	pop    cx
    5cbc:	b8 01 00             	mov    ax,0x1
    5cbf:	50                   	push   ax
    5cc0:	9a a6 17 00 00       	call   0x0:0x17a6
    5cc5:	59                   	pop    cx
    5cc6:	b8 0f 00             	mov    ax,0xf
    5cc9:	50                   	push   ax
    5cca:	9a 7e 17 00 00       	call   0x0:0x177e
    5ccf:	59                   	pop    cx
    5cd0:	33 c0                	xor    ax,ax
    5cd2:	50                   	push   ax
    5cd3:	9a e0 1b 00 00       	call   0x0:0x1be0
    5cd8:	59                   	pop    cx
    5cd9:	9a 2d 17 00 00       	call   0x0:0x172d
    5cde:	b8 01 00             	mov    ax,0x1
    5ce1:	50                   	push   ax
    5ce2:	b8 01 00             	mov    ax,0x1
    5ce5:	50                   	push   ax
    5ce6:	9a 46 24 00 00       	call   0x0:0x2446
    5ceb:	59                   	pop    cx
    5cec:	59                   	pop    cx
    5ced:	1e                   	push   ds
    5cee:	b8 09 03             	mov    ax,0x309
    5cf1:	50                   	push   ax
    5cf2:	9a ed 19 00 00       	call   0x0:0x19ed
    5cf7:	59                   	pop    cx
    5cf8:	59                   	pop    cx
    5cf9:	b8 0b 00             	mov    ax,0xb
    5cfc:	50                   	push   ax
    5cfd:	9a 7e 17 00 00       	call   0x0:0x177e
    5d02:	59                   	pop    cx
    5d03:	b8 02 00             	mov    ax,0x2
    5d06:	50                   	push   ax
    5d07:	b8 01 00             	mov    ax,0x1
    5d0a:	50                   	push   ax
    5d0b:	9a 46 24 00 00       	call   0x0:0x2446
    5d10:	59                   	pop    cx
    5d11:	59                   	pop    cx
    5d12:	1e                   	push   ds
    5d13:	b8 39 03             	mov    ax,0x339
    5d16:	50                   	push   ax
    5d17:	9a ed 19 00 00       	call   0x0:0x19ed
    5d1c:	59                   	pop    cx
    5d1d:	59                   	pop    cx
    5d1e:	b8 18 00             	mov    ax,0x18
    5d21:	50                   	push   ax
    5d22:	b8 01 00             	mov    ax,0x1
    5d25:	50                   	push   ax
    5d26:	9a 46 24 00 00       	call   0x0:0x2446
    5d2b:	59                   	pop    cx
    5d2c:	59                   	pop    cx
    5d2d:	1e                   	push   ds
    5d2e:	b8 8a 03             	mov    ax,0x38a
    5d31:	50                   	push   ax
    5d32:	9a ed 19 00 00       	call   0x0:0x19ed
    5d37:	59                   	pop    cx
    5d38:	59                   	pop    cx
    5d39:	b8 0f 00             	mov    ax,0xf
    5d3c:	50                   	push   ax
    5d3d:	9a 7e 17 00 00       	call   0x0:0x177e
    5d42:	59                   	pop    cx
    5d43:	83 7e ee 01          	cmp    WORD PTR [bp-0x12],0x1
    5d47:	74 03                	je     0x5d4c
    5d49:	e9 99 00             	jmp    0x5de5
    5d4c:	83 7e ea 01          	cmp    WORD PTR [bp-0x16],0x1
    5d50:	74 03                	je     0x5d55
    5d52:	e9 90 00             	jmp    0x5de5
    5d55:	b8 16 00             	mov    ax,0x16
    5d58:	50                   	push   ax
    5d59:	b8 4b 00             	mov    ax,0x4b
    5d5c:	50                   	push   ax
    5d5d:	b8 05 00             	mov    ax,0x5
    5d60:	50                   	push   ax
    5d61:	b8 04 00             	mov    ax,0x4
    5d64:	50                   	push   ax
    5d65:	9a a8 2c 00 00       	call   0x0:0x2ca8
    5d6a:	83 c4 08             	add    sp,0x8
    5d6d:	b8 01 00             	mov    ax,0x1
    5d70:	50                   	push   ax
    5d71:	b8 0f 00             	mov    ax,0xf
    5d74:	50                   	push   ax
    5d75:	0e                   	push   cs
    5d76:	e8 78 ed             	call   0x4af1
    5d79:	59                   	pop    cx
    5d7a:	59                   	pop    cx
    5d7b:	1e                   	push   ds
    5d7c:	b8 db 03             	mov    ax,0x3db
    5d7f:	50                   	push   ax
    5d80:	9a ed 19 00 00       	call   0x0:0x19ed
    5d85:	59                   	pop    cx
    5d86:	59                   	pop    cx
    5d87:	1e                   	push   ds
    5d88:	b8 1d 04             	mov    ax,0x41d
    5d8b:	50                   	push   ax
    5d8c:	9a ed 19 00 00       	call   0x0:0x19ed
    5d91:	59                   	pop    cx
    5d92:	59                   	pop    cx
    5d93:	1e                   	push   ds
    5d94:	b8 27 04             	mov    ax,0x427
    5d97:	50                   	push   ax
    5d98:	9a ed 19 00 00       	call   0x0:0x19ed
    5d9d:	59                   	pop    cx
    5d9e:	59                   	pop    cx
    5d9f:	1e                   	push   ds
    5da0:	b8 67 04             	mov    ax,0x467
    5da3:	50                   	push   ax
    5da4:	9a ed 19 00 00       	call   0x0:0x19ed
    5da9:	59                   	pop    cx
    5daa:	59                   	pop    cx
    5dab:	1e                   	push   ds
    5dac:	b8 a0 04             	mov    ax,0x4a0
    5daf:	50                   	push   ax
    5db0:	9a ed 19 00 00       	call   0x0:0x19ed
    5db5:	59                   	pop    cx
    5db6:	59                   	pop    cx
    5db7:	b8 0e 00             	mov    ax,0xe
    5dba:	50                   	push   ax
    5dbb:	b8 1f 00             	mov    ax,0x1f
    5dbe:	50                   	push   ax
    5dbf:	b8 0f 00             	mov    ax,0xf
    5dc2:	50                   	push   ax
    5dc3:	1e                   	push   ds
    5dc4:	b8 0c 00             	mov    ax,0xc
    5dc7:	50                   	push   ax
    5dc8:	b8 03 00             	mov    ax,0x3
    5dcb:	50                   	push   ax
    5dcc:	b8 32 00             	mov    ax,0x32
    5dcf:	50                   	push   ax
    5dd0:	b8 0d 00             	mov    ax,0xd
    5dd3:	50                   	push   ax
    5dd4:	b8 14 00             	mov    ax,0x14
    5dd7:	50                   	push   ax
    5dd8:	0e                   	push   cs
    5dd9:	e8 58 f2             	call   0x5034
    5ddc:	83 c4 12             	add    sp,0x12
    5ddf:	89 46 fe             	mov    WORD PTR [bp-0x2],ax
    5de2:	e9 f5 00             	jmp    0x5eda
    5de5:	83 7e ee 01          	cmp    WORD PTR [bp-0x12],0x1
    5de9:	75 62                	jne    0x5e4d
    5deb:	83 7e ec 01          	cmp    WORD PTR [bp-0x14],0x1
    5def:	75 5c                	jne    0x5e4d
    5df1:	b8 16 00             	mov    ax,0x16
    5df4:	50                   	push   ax
    5df5:	b8 4b 00             	mov    ax,0x4b
    5df8:	50                   	push   ax
    5df9:	b8 05 00             	mov    ax,0x5
    5dfc:	50                   	push   ax
    5dfd:	b8 04 00             	mov    ax,0x4
    5e00:	50                   	push   ax
    5e01:	9a a8 2c 00 00       	call   0x0:0x2ca8
    5e06:	83 c4 08             	add    sp,0x8
    5e09:	b8 01 00             	mov    ax,0x1
    5e0c:	50                   	push   ax
    5e0d:	b8 0f 00             	mov    ax,0xf
    5e10:	50                   	push   ax
    5e11:	0e                   	push   cs
    5e12:	e8 dc ec             	call   0x4af1
    5e15:	59                   	pop    cx
    5e16:	59                   	pop    cx
    5e17:	1e                   	push   ds
    5e18:	b8 dc 04             	mov    ax,0x4dc
    5e1b:	50                   	push   ax
    5e1c:	9a ed 19 00 00       	call   0x0:0x19ed
    5e21:	59                   	pop    cx
    5e22:	59                   	pop    cx
    5e23:	1e                   	push   ds
    5e24:	b8 21 05             	mov    ax,0x521
    5e27:	50                   	push   ax
    5e28:	9a ed 19 00 00       	call   0x0:0x19ed
    5e2d:	59                   	pop    cx
    5e2e:	59                   	pop    cx
    5e2f:	1e                   	push   ds
    5e30:	b8 2b 05             	mov    ax,0x52b
    5e33:	50                   	push   ax
    5e34:	9a ed 19 00 00       	call   0x0:0x19ed
    5e39:	59                   	pop    cx
    5e3a:	59                   	pop    cx
    5e3b:	b8 0e 00             	mov    ax,0xe
    5e3e:	50                   	push   ax
    5e3f:	b8 1f 00             	mov    ax,0x1f
    5e42:	50                   	push   ax
    5e43:	b8 0f 00             	mov    ax,0xf
    5e46:	50                   	push   ax
    5e47:	1e                   	push   ds
    5e48:	b8 18 00             	mov    ax,0x18
    5e4b:	eb 72                	jmp    0x5ebf
    5e4d:	b8 16 00             	mov    ax,0x16
    5e50:	50                   	push   ax
    5e51:	b8 4b 00             	mov    ax,0x4b
    5e54:	50                   	push   ax
    5e55:	b8 05 00             	mov    ax,0x5
    5e58:	50                   	push   ax
    5e59:	b8 04 00             	mov    ax,0x4
    5e5c:	50                   	push   ax
    5e5d:	9a a8 2c 00 00       	call   0x0:0x2ca8
    5e62:	83 c4 08             	add    sp,0x8
    5e65:	b8 01 00             	mov    ax,0x1
    5e68:	50                   	push   ax
    5e69:	b8 0f 00             	mov    ax,0xf
    5e6c:	50                   	push   ax
    5e6d:	0e                   	push   cs
    5e6e:	e8 80 ec             	call   0x4af1
    5e71:	59                   	pop    cx
    5e72:	59                   	pop    cx
    5e73:	1e                   	push   ds
    5e74:	b8 5c 05             	mov    ax,0x55c
    5e77:	50                   	push   ax
    5e78:	9a ed 19 00 00       	call   0x0:0x19ed
    5e7d:	59                   	pop    cx
    5e7e:	59                   	pop    cx
    5e7f:	1e                   	push   ds
    5e80:	b8 98 05             	mov    ax,0x598
    5e83:	50                   	push   ax
    5e84:	9a ed 19 00 00       	call   0x0:0x19ed
    5e89:	59                   	pop    cx
    5e8a:	59                   	pop    cx
    5e8b:	1e                   	push   ds
    5e8c:	b8 c9 05             	mov    ax,0x5c9
    5e8f:	50                   	push   ax
    5e90:	9a ed 19 00 00       	call   0x0:0x19ed
    5e95:	59                   	pop    cx
    5e96:	59                   	pop    cx
    5e97:	1e                   	push   ds
    5e98:	b8 09 06             	mov    ax,0x609
    5e9b:	50                   	push   ax
    5e9c:	9a ed 19 00 00       	call   0x0:0x19ed
    5ea1:	59                   	pop    cx
    5ea2:	59                   	pop    cx
    5ea3:	1e                   	push   ds
    5ea4:	b8 4e 06             	mov    ax,0x64e
    5ea7:	50                   	push   ax
    5ea8:	9a ed 19 00 00       	call   0x0:0x19ed
    5ead:	59                   	pop    cx
    5eae:	59                   	pop    cx
    5eaf:	b8 0e 00             	mov    ax,0xe
    5eb2:	50                   	push   ax
    5eb3:	b8 1f 00             	mov    ax,0x1f
    5eb6:	50                   	push   ax
    5eb7:	b8 0f 00             	mov    ax,0xf
    5eba:	50                   	push   ax
    5ebb:	1e                   	push   ds
    5ebc:	b8 00 00             	mov    ax,0x0
    5ebf:	50                   	push   ax
    5ec0:	b8 03 00             	mov    ax,0x3
    5ec3:	50                   	push   ax
    5ec4:	b8 32 00             	mov    ax,0x32
    5ec7:	50                   	push   ax
    5ec8:	b8 0d 00             	mov    ax,0xd
    5ecb:	50                   	push   ax
    5ecc:	b8 14 00             	mov    ax,0x14
    5ecf:	50                   	push   ax
    5ed0:	0e                   	push   cs
    5ed1:	e8 60 f1             	call   0x5034
    5ed4:	83 c4 12             	add    sp,0x12
    5ed7:	89 46 fe             	mov    WORD PTR [bp-0x2],ax
    5eda:	83 7e fe 00          	cmp    WORD PTR [bp-0x2],0x0
    5ede:	7f 3b                	jg     0x5f1b
    5ee0:	b8 19 00             	mov    ax,0x19
    5ee3:	50                   	push   ax
    5ee4:	b8 50 00             	mov    ax,0x50
    5ee7:	50                   	push   ax
    5ee8:	b8 01 00             	mov    ax,0x1
    5eeb:	50                   	push   ax
    5eec:	b8 01 00             	mov    ax,0x1
    5eef:	50                   	push   ax
    5ef0:	9a a8 2c 00 00       	call   0x0:0x2ca8
    5ef5:	83 c4 08             	add    sp,0x8
    5ef8:	33 c0                	xor    ax,ax
    5efa:	50                   	push   ax
    5efb:	9a a6 17 00 00       	call   0x0:0x17a6
    5f00:	59                   	pop    cx
    5f01:	9a 2d 17 00 00       	call   0x0:0x172d
    5f06:	1e                   	push   ds
    5f07:	b8 7c 06             	mov    ax,0x67c
    5f0a:	50                   	push   ax
    5f0b:	9a 80 3d 00 00       	call   0x0:0x3d80
    5f10:	59                   	pop    cx
    5f11:	59                   	pop    cx
    5f12:	b8 01 00             	mov    ax,0x1
    5f15:	e9 36 09             	jmp    0x684e
    5f18:	e9 78 05             	jmp    0x6493
    5f1b:	83 7e fe 01          	cmp    WORD PTR [bp-0x2],0x1
    5f1f:	74 03                	je     0x5f24
    5f21:	e9 d2 03             	jmp    0x62f6
    5f24:	83 7e ee 01          	cmp    WORD PTR [bp-0x12],0x1
    5f28:	75 09                	jne    0x5f33
    5f2a:	83 7e ec 01          	cmp    WORD PTR [bp-0x14],0x1
    5f2e:	75 03                	jne    0x5f33
    5f30:	e9 c3 03             	jmp    0x62f6
    5f33:	9a 2d 17 00 00       	call   0x0:0x172d
    5f38:	b8 01 00             	mov    ax,0x1
    5f3b:	50                   	push   ax
    5f3c:	b8 0f 00             	mov    ax,0xf
    5f3f:	50                   	push   ax
    5f40:	0e                   	push   cs
    5f41:	e8 ad eb             	call   0x4af1
    5f44:	59                   	pop    cx
    5f45:	59                   	pop    cx
    5f46:	1e                   	push   ds
    5f47:	b8 9e 06             	mov    ax,0x69e
    5f4a:	50                   	push   ax
    5f4b:	9a ed 19 00 00       	call   0x0:0x19ed
    5f50:	59                   	pop    cx
    5f51:	59                   	pop    cx
    5f52:	1e                   	push   ds
    5f53:	b8 e8 06             	mov    ax,0x6e8
    5f56:	50                   	push   ax
    5f57:	9a ed 19 00 00       	call   0x0:0x19ed
    5f5c:	59                   	pop    cx
    5f5d:	59                   	pop    cx
    5f5e:	1e                   	push   ds
    5f5f:	b8 1a 07             	mov    ax,0x71a
    5f62:	50                   	push   ax
    5f63:	9a ed 19 00 00       	call   0x0:0x19ed
    5f68:	59                   	pop    cx
    5f69:	59                   	pop    cx
    5f6a:	1e                   	push   ds
    5f6b:	b8 55 07             	mov    ax,0x755
    5f6e:	50                   	push   ax
    5f6f:	9a ed 19 00 00       	call   0x0:0x19ed
    5f74:	59                   	pop    cx
    5f75:	59                   	pop    cx
    5f76:	1e                   	push   ds
    5f77:	b8 83 07             	mov    ax,0x783
    5f7a:	50                   	push   ax
    5f7b:	9a ed 19 00 00       	call   0x0:0x19ed
    5f80:	59                   	pop    cx
    5f81:	59                   	pop    cx
    5f82:	1e                   	push   ds
    5f83:	b8 c1 07             	mov    ax,0x7c1
    5f86:	50                   	push   ax
    5f87:	9a ed 19 00 00       	call   0x0:0x19ed
    5f8c:	59                   	pop    cx
    5f8d:	59                   	pop    cx
    5f8e:	16                   	push   ss
    5f8f:	8d 86 e2 fe          	lea    ax,[bp-0x11e]
    5f93:	50                   	push   ax
    5f94:	b8 70 00             	mov    ax,0x70
    5f97:	50                   	push   ax
    5f98:	b8 46 00             	mov    ax,0x46
    5f9b:	50                   	push   ax
    5f9c:	b8 05 00             	mov    ax,0x5
    5f9f:	50                   	push   ax
    5fa0:	b8 01 00             	mov    ax,0x1
    5fa3:	50                   	push   ax
    5fa4:	0e                   	push   cs
    5fa5:	e8 e6 f2             	call   0x528e
    5fa8:	83 c4 0c             	add    sp,0xc
    5fab:	8a 46 f9             	mov    al,BYTE PTR [bp-0x7]
    5fae:	98                   	cbw
    5faf:	50                   	push   ax
    5fb0:	1e                   	push   ds
    5fb1:	b8 e9 07             	mov    ax,0x7e9
    5fb4:	50                   	push   ax
    5fb5:	16                   	push   ss
    5fb6:	8d 86 e2 fd          	lea    ax,[bp-0x21e]
    5fba:	50                   	push   ax
    5fbb:	9a ff 43 00 00       	call   0x0:0x43ff
    5fc0:	83 c4 0a             	add    sp,0xa
    5fc3:	16                   	push   ss
    5fc4:	8d 86 e2 fd          	lea    ax,[bp-0x21e]
    5fc8:	50                   	push   ax
    5fc9:	b8 70 00             	mov    ax,0x70
    5fcc:	50                   	push   ax
    5fcd:	b8 03 00             	mov    ax,0x3
    5fd0:	50                   	push   ax
    5fd1:	b8 09 00             	mov    ax,0x9
    5fd4:	50                   	push   ax
    5fd5:	b8 01 00             	mov    ax,0x1
    5fd8:	50                   	push   ax
    5fd9:	0e                   	push   cs
    5fda:	e8 b1 f2             	call   0x528e
    5fdd:	83 c4 0c             	add    sp,0xc
    5fe0:	33 ff                	xor    di,di
    5fe2:	be 01 00             	mov    si,0x1
    5fe5:	eb 5d                	jmp    0x6044
    5fe7:	0b ff                	or     di,di
    5fe9:	75 28                	jne    0x6013
    5feb:	b8 1f 00             	mov    ax,0x1f
    5fee:	50                   	push   ax
    5fef:	16                   	push   ss
    5ff0:	8d 86 e2 fe          	lea    ax,[bp-0x11e]
    5ff4:	50                   	push   ax
    5ff5:	b8 70 00             	mov    ax,0x70
    5ff8:	50                   	push   ax
    5ff9:	b8 46 00             	mov    ax,0x46
    5ffc:	50                   	push   ax
    5ffd:	b8 05 00             	mov    ax,0x5
    6000:	50                   	push   ax
    6001:	b8 01 00             	mov    ax,0x1
    6004:	50                   	push   ax
    6005:	0e                   	push   cs
    6006:	e8 13 f3             	call   0x531c
    6009:	83 c4 0e             	add    sp,0xe
    600c:	8b f0                	mov    si,ax
    600e:	bf 01 00             	mov    di,0x1
    6011:	eb 31                	jmp    0x6044
    6013:	83 ff 01             	cmp    di,0x1
    6016:	75 2c                	jne    0x6044
    6018:	b8 01 00             	mov    ax,0x1
    601b:	50                   	push   ax
    601c:	16                   	push   ss
    601d:	8d 86 e2 fd          	lea    ax,[bp-0x21e]
    6021:	50                   	push   ax
    6022:	b8 70 00             	mov    ax,0x70
    6025:	50                   	push   ax
    6026:	b8 01 00             	mov    ax,0x1
    6029:	50                   	push   ax
    602a:	b8 09 00             	mov    ax,0x9
    602d:	50                   	push   ax
    602e:	b8 01 00             	mov    ax,0x1
    6031:	50                   	push   ax
    6032:	0e                   	push   cs
    6033:	e8 e6 f2             	call   0x531c
    6036:	83 c4 0e             	add    sp,0xe
    6039:	8b f0                	mov    si,ax
    603b:	8a 86 e2 fd          	mov    al,BYTE PTR [bp-0x21e]
    603f:	88 46 f9             	mov    BYTE PTR [bp-0x7],al
    6042:	33 ff                	xor    di,di
    6044:	83 fe 01             	cmp    si,0x1
    6047:	74 9e                	je     0x5fe7
    6049:	83 fe 02             	cmp    si,0x2
    604c:	74 03                	je     0x6051
    604e:	e9 a2 02             	jmp    0x62f3
    6051:	c7 46 e4 00 00       	mov    WORD PTR [bp-0x1c],0x0
    6056:	c7 46 e2 00 00       	mov    WORD PTR [bp-0x1e],0x0
    605b:	16                   	push   ss
    605c:	8d 86 e2 fe          	lea    ax,[bp-0x11e]
    6060:	50                   	push   ax
    6061:	9a 81 07 00 00       	call   0x0:0x781
    6066:	59                   	pop    cx
    6067:	59                   	pop    cx
    6068:	b8 01 00             	mov    ax,0x1
    606b:	50                   	push   ax
    606c:	b8 0f 00             	mov    ax,0xf
    606f:	50                   	push   ax
    6070:	0e                   	push   cs
    6071:	e8 7d ea             	call   0x4af1
    6074:	59                   	pop    cx
    6075:	59                   	pop    cx
    6076:	9a 2d 17 00 00       	call   0x0:0x172d
    607b:	1e                   	push   ds
    607c:	b8 ee 07             	mov    ax,0x7ee
    607f:	50                   	push   ax
    6080:	9a ca 19 00 00       	call   0x0:0x19ca
    6085:	59                   	pop    cx
    6086:	59                   	pop    cx
    6087:	8a 46 f9             	mov    al,BYTE PTR [bp-0x7]
    608a:	98                   	cbw
    608b:	50                   	push   ax
    608c:	1e                   	push   ds
    608d:	b8 24 08             	mov    ax,0x824
    6090:	50                   	push   ax
    6091:	9a ca 19 00 00       	call   0x0:0x19ca
    6096:	83 c4 06             	add    sp,0x6
    6099:	16                   	push   ss
    609a:	8d 86 e2 fe          	lea    ax,[bp-0x11e]
    609e:	50                   	push   ax
    609f:	1e                   	push   ds
    60a0:	b8 3c 08             	mov    ax,0x83c
    60a3:	50                   	push   ax
    60a4:	9a ca 19 00 00       	call   0x0:0x19ca
    60a9:	83 c4 08             	add    sp,0x8
    60ac:	8a 46 f9             	mov    al,BYTE PTR [bp-0x7]
    60af:	98                   	cbw
    60b0:	50                   	push   ax
    60b1:	1e                   	push   ds
    60b2:	b8 56 08             	mov    ax,0x856
    60b5:	50                   	push   ax
    60b6:	16                   	push   ss
    60b7:	8d 86 e2 fc          	lea    ax,[bp-0x31e]
    60bb:	50                   	push   ax
    60bc:	9a ff 43 00 00       	call   0x0:0x43ff
    60c1:	83 c4 0a             	add    sp,0xa
    60c4:	b8 46 00             	mov    ax,0x46
    60c7:	50                   	push   ax
    60c8:	b8 20 00             	mov    ax,0x20
    60cb:	50                   	push   ax
    60cc:	16                   	push   ss
    60cd:	8d 86 e2 fd          	lea    ax,[bp-0x21e]
    60d1:	50                   	push   ax
    60d2:	9a 32 3b 00 00       	call   0x0:0x3b32
    60d7:	83 c4 08             	add    sp,0x8
    60da:	c6 86 28 fe 00       	mov    BYTE PTR [bp-0x1d8],0x0
    60df:	33 c0                	xor    ax,ax
    60e1:	50                   	push   ax
    60e2:	b8 0e 00             	mov    ax,0xe
    60e5:	50                   	push   ax
    60e6:	0e                   	push   cs
    60e7:	e8 07 ea             	call   0x4af1
    60ea:	59                   	pop    cx
    60eb:	59                   	pop    cx
    60ec:	16                   	push   ss
    60ed:	8d 86 e2 fc          	lea    ax,[bp-0x31e]
    60f1:	50                   	push   ax
    60f2:	0e                   	push   cs
    60f3:	e8 f6 ee             	call   0x4fec
    60f6:	59                   	pop    cx
    60f7:	59                   	pop    cx
    60f8:	89 46 e8             	mov    WORD PTR [bp-0x18],ax
    60fb:	b8 07 00             	mov    ax,0x7
    60fe:	50                   	push   ax
    60ff:	b8 01 00             	mov    ax,0x1
    6102:	50                   	push   ax
    6103:	9a 46 24 00 00       	call   0x0:0x2446
    6108:	59                   	pop    cx
    6109:	59                   	pop    cx
    610a:	16                   	push   ss
    610b:	8d 86 e2 fd          	lea    ax,[bp-0x21e]
    610f:	50                   	push   ax
    6110:	9a ca 19 00 00       	call   0x0:0x19ca
    6115:	59                   	pop    cx
    6116:	59                   	pop    cx
    6117:	b8 0c 00             	mov    ax,0xc
    611a:	50                   	push   ax
    611b:	b8 01 00             	mov    ax,0x1
    611e:	50                   	push   ax
    611f:	9a 46 24 00 00       	call   0x0:0x2446
    6124:	59                   	pop    cx
    6125:	59                   	pop    cx
    6126:	b8 01 00             	mov    ax,0x1
    6129:	50                   	push   ax
    612a:	b8 0f 00             	mov    ax,0xf
    612d:	50                   	push   ax
    612e:	0e                   	push   cs
    612f:	e8 bf e9             	call   0x4af1
    6132:	59                   	pop    cx
    6133:	59                   	pop    cx
    6134:	83 7e e8 00          	cmp    WORD PTR [bp-0x18],0x0
    6138:	75 03                	jne    0x613d
    613a:	e9 7b 01             	jmp    0x62b8
    613d:	33 c0                	xor    ax,ax
    613f:	50                   	push   ax
    6140:	16                   	push   ss
    6141:	8d 86 b6 f9          	lea    ax,[bp-0x64a]
    6145:	50                   	push   ax
    6146:	16                   	push   ss
    6147:	8d 86 e2 fc          	lea    ax,[bp-0x31e]
    614b:	50                   	push   ax
    614c:	9a 10 31 00 00       	call   0x0:0x3110
    6151:	83 c4 0a             	add    sp,0xa
    6154:	e9 4d 01             	jmp    0x62a4
    6157:	16                   	push   ss
    6158:	8d 86 d4 f9          	lea    ax,[bp-0x62c]
    615c:	50                   	push   ax
    615d:	8a 46 f9             	mov    al,BYTE PTR [bp-0x7]
    6160:	98                   	cbw
    6161:	50                   	push   ax
    6162:	1e                   	push   ds
    6163:	b8 5e 08             	mov    ax,0x85e
    6166:	50                   	push   ax
    6167:	16                   	push   ss
    6168:	8d 86 e2 fd          	lea    ax,[bp-0x21e]
    616c:	50                   	push   ax
    616d:	9a ff 43 00 00       	call   0x0:0x43ff
    6172:	83 c4 0e             	add    sp,0xe
    6175:	16                   	push   ss
    6176:	8d 86 d4 f9          	lea    ax,[bp-0x62c]
    617a:	50                   	push   ax
    617b:	16                   	push   ss
    617c:	8d 86 e2 fe          	lea    ax,[bp-0x11e]
    6180:	50                   	push   ax
    6181:	1e                   	push   ds
    6182:	b8 65 08             	mov    ax,0x865
    6185:	50                   	push   ax
    6186:	16                   	push   ss
    6187:	8d 86 e2 fb          	lea    ax,[bp-0x41e]
    618b:	50                   	push   ax
    618c:	9a ff 43 00 00       	call   0x0:0x43ff
    6191:	83 c4 10             	add    sp,0x10
    6194:	b8 09 00             	mov    ax,0x9
    6197:	50                   	push   ax
    6198:	b8 01 00             	mov    ax,0x1
    619b:	50                   	push   ax
    619c:	9a 46 24 00 00       	call   0x0:0x2446
    61a1:	59                   	pop    cx
    61a2:	59                   	pop    cx
    61a3:	8b 46 e6             	mov    ax,WORD PTR [bp-0x1a]
    61a6:	ba 64 00             	mov    dx,0x64
    61a9:	f7 ea                	imul   dx
    61ab:	99                   	cwd
    61ac:	f7 7e e8             	idiv   WORD PTR [bp-0x18]
    61af:	50                   	push   ax
    61b0:	ff 76 e8             	push   WORD PTR [bp-0x18]
    61b3:	ff 76 e6             	push   WORD PTR [bp-0x1a]
    61b6:	1e                   	push   ds
    61b7:	b8 6b 08             	mov    ax,0x86b
    61ba:	50                   	push   ax
    61bb:	9a ca 19 00 00       	call   0x0:0x19ca
    61c0:	83 c4 0a             	add    sp,0xa
    61c3:	ff b6 d2 f9          	push   WORD PTR [bp-0x62e]
    61c7:	ff b6 d0 f9          	push   WORD PTR [bp-0x630]
    61cb:	16                   	push   ss
    61cc:	8d 86 d4 f9          	lea    ax,[bp-0x62c]
    61d0:	50                   	push   ax
    61d1:	1e                   	push   ds
    61d2:	b8 96 08             	mov    ax,0x896
    61d5:	50                   	push   ax
    61d6:	9a ca 19 00 00       	call   0x0:0x19ca
    61db:	83 c4 0c             	add    sp,0xc
    61de:	16                   	push   ss
    61df:	8d 86 e2 fb          	lea    ax,[bp-0x41e]
    61e3:	50                   	push   ax
    61e4:	16                   	push   ss
    61e5:	8d 86 e2 fd          	lea    ax,[bp-0x21e]
    61e9:	50                   	push   ax
    61ea:	0e                   	push   cs
    61eb:	e8 b4 ea             	call   0x4ca2
    61ee:	83 c4 08             	add    sp,0x8
    61f1:	8b f0                	mov    si,ax
    61f3:	b8 46 00             	mov    ax,0x46
    61f6:	50                   	push   ax
    61f7:	b8 20 00             	mov    ax,0x20
    61fa:	50                   	push   ax
    61fb:	16                   	push   ss
    61fc:	8d 86 e2 fd          	lea    ax,[bp-0x21e]
    6200:	50                   	push   ax
    6201:	9a 32 3b 00 00       	call   0x0:0x3b32
    6206:	83 c4 08             	add    sp,0x8
    6209:	c6 86 28 fe 00       	mov    BYTE PTR [bp-0x1d8],0x0
    620e:	ff 46 e6             	inc    WORD PTR [bp-0x1a]
    6211:	33 c0                	xor    ax,ax
    6213:	50                   	push   ax
    6214:	b8 0e 00             	mov    ax,0xe
    6217:	50                   	push   ax
    6218:	0e                   	push   cs
    6219:	e8 d5 e8             	call   0x4af1
    621c:	59                   	pop    cx
    621d:	59                   	pop    cx
    621e:	83 7e e6 00          	cmp    WORD PTR [bp-0x1a],0x0
    6222:	7e 25                	jle    0x6249
    6224:	83 7e e8 00          	cmp    WORD PTR [bp-0x18],0x0
    6228:	74 1f                	je     0x6249
    622a:	8b 46 e6             	mov    ax,WORD PTR [bp-0x1a]
    622d:	ba 46 00             	mov    dx,0x46
    6230:	f7 ea                	imul   dx
    6232:	99                   	cwd
    6233:	f7 7e e8             	idiv   WORD PTR [bp-0x18]
    6236:	50                   	push   ax
    6237:	b8 db ff             	mov    ax,0xffdb
    623a:	50                   	push   ax
    623b:	16                   	push   ss
    623c:	8d 86 e2 fd          	lea    ax,[bp-0x21e]
    6240:	50                   	push   ax
    6241:	9a 32 3b 00 00       	call   0x0:0x3b32
    6246:	83 c4 08             	add    sp,0x8
    6249:	b8 07 00             	mov    ax,0x7
    624c:	50                   	push   ax
    624d:	b8 01 00             	mov    ax,0x1
    6250:	50                   	push   ax
    6251:	9a 46 24 00 00       	call   0x0:0x2446
    6256:	59                   	pop    cx
    6257:	59                   	pop    cx
    6258:	16                   	push   ss
    6259:	8d 86 e2 fd          	lea    ax,[bp-0x21e]
    625d:	50                   	push   ax
    625e:	9a ca 19 00 00       	call   0x0:0x19ca
    6263:	59                   	pop    cx
    6264:	59                   	pop    cx
    6265:	b8 0c 00             	mov    ax,0xc
    6268:	50                   	push   ax
    6269:	b8 01 00             	mov    ax,0x1
    626c:	50                   	push   ax
    626d:	9a 46 24 00 00       	call   0x0:0x2446
    6272:	59                   	pop    cx
    6273:	59                   	pop    cx
    6274:	b8 01 00             	mov    ax,0x1
    6277:	50                   	push   ax
    6278:	b8 0f 00             	mov    ax,0xf
    627b:	50                   	push   ax
    627c:	0e                   	push   cs
    627d:	e8 71 e8             	call   0x4af1
    6280:	59                   	pop    cx
    6281:	59                   	pop    cx
    6282:	0b f6                	or     si,si
    6284:	74 11                	je     0x6297
    6286:	56                   	push   si
    6287:	1e                   	push   ds
    6288:	b8 c2 08             	mov    ax,0x8c2
    628b:	50                   	push   ax
    628c:	9a ca 19 00 00       	call   0x0:0x19ca
    6291:	83 c4 06             	add    sp,0x6
    6294:	ff 46 e2             	inc    WORD PTR [bp-0x1e]
    6297:	16                   	push   ss
    6298:	8d 86 b6 f9          	lea    ax,[bp-0x64a]
    629c:	50                   	push   ax
    629d:	9a 4a 31 00 00       	call   0x0:0x314a
    62a2:	59                   	pop    cx
    62a3:	59                   	pop    cx
    62a4:	89 46 e4             	mov    WORD PTR [bp-0x1c],ax
    62a7:	8b 46 e8             	mov    ax,WORD PTR [bp-0x18]
    62aa:	3b 46 e6             	cmp    ax,WORD PTR [bp-0x1a]
    62ad:	7e 09                	jle    0x62b8
    62af:	83 7e e4 00          	cmp    WORD PTR [bp-0x1c],0x0
    62b3:	75 03                	jne    0x62b8
    62b5:	e9 9f fe             	jmp    0x6157
    62b8:	1e                   	push   ds
    62b9:	b8 ee 08             	mov    ax,0x8ee
    62bc:	50                   	push   ax
    62bd:	9a ca 19 00 00       	call   0x0:0x19ca
    62c2:	59                   	pop    cx
    62c3:	59                   	pop    cx
    62c4:	83 7e e2 00          	cmp    WORD PTR [bp-0x1e],0x0
    62c8:	74 18                	je     0x62e2
    62ca:	1e                   	push   ds
    62cb:	b8 0d 09             	mov    ax,0x90d
    62ce:	50                   	push   ax
    62cf:	9a ca 19 00 00       	call   0x0:0x19ca
    62d4:	59                   	pop    cx
    62d5:	59                   	pop    cx
    62d6:	1e                   	push   ds
    62d7:	b8 45 09             	mov    ax,0x945
    62da:	50                   	push   ax
    62db:	9a ca 19 00 00       	call   0x0:0x19ca
    62e0:	59                   	pop    cx
    62e1:	59                   	pop    cx
    62e2:	1e                   	push   ds
    62e3:	b8 71 09             	mov    ax,0x971
    62e6:	50                   	push   ax
    62e7:	9a ca 19 00 00       	call   0x0:0x19ca
    62ec:	59                   	pop    cx
    62ed:	59                   	pop    cx
    62ee:	9a a5 23 00 00       	call   0x0:0x23a5
    62f3:	e9 9d 01             	jmp    0x6493
    62f6:	83 7e fe 02          	cmp    WORD PTR [bp-0x2],0x2
    62fa:	74 03                	je     0x62ff
    62fc:	e9 94 01             	jmp    0x6493
    62ff:	83 7e ea 00          	cmp    WORD PTR [bp-0x16],0x0
    6303:	74 09                	je     0x630e
    6305:	83 7e ee 00          	cmp    WORD PTR [bp-0x12],0x0
    6309:	74 03                	je     0x630e
    630b:	e9 85 01             	jmp    0x6493
    630e:	9a 2d 17 00 00       	call   0x0:0x172d
    6313:	1e                   	push   ds
    6314:	b8 8e 09             	mov    ax,0x98e
    6317:	50                   	push   ax
    6318:	9a ed 19 00 00       	call   0x0:0x19ed
    631d:	59                   	pop    cx
    631e:	59                   	pop    cx
    631f:	1e                   	push   ds
    6320:	b8 ce 09             	mov    ax,0x9ce
    6323:	50                   	push   ax
    6324:	9a ed 19 00 00       	call   0x0:0x19ed
    6329:	59                   	pop    cx
    632a:	59                   	pop    cx
    632b:	1e                   	push   ds
    632c:	b8 03 0a             	mov    ax,0xa03
    632f:	50                   	push   ax
    6330:	9a ed 19 00 00       	call   0x0:0x19ed
    6335:	59                   	pop    cx
    6336:	59                   	pop    cx
    6337:	1e                   	push   ds
    6338:	b8 35 0a             	mov    ax,0xa35
    633b:	50                   	push   ax
    633c:	9a ed 19 00 00       	call   0x0:0x19ed
    6341:	59                   	pop    cx
    6342:	59                   	pop    cx
    6343:	1e                   	push   ds
    6344:	b8 70 0a             	mov    ax,0xa70
    6347:	50                   	push   ax
    6348:	9a ed 19 00 00       	call   0x0:0x19ed
    634d:	59                   	pop    cx
    634e:	59                   	pop    cx
    634f:	1e                   	push   ds
    6350:	b8 9e 0a             	mov    ax,0xa9e
    6353:	50                   	push   ax
    6354:	9a ed 19 00 00       	call   0x0:0x19ed
    6359:	59                   	pop    cx
    635a:	59                   	pop    cx
    635b:	1e                   	push   ds
    635c:	b8 dc 0a             	mov    ax,0xadc
    635f:	50                   	push   ax
    6360:	9a ed 19 00 00       	call   0x0:0x19ed
    6365:	59                   	pop    cx
    6366:	59                   	pop    cx
    6367:	16                   	push   ss
    6368:	8d 86 e2 fe          	lea    ax,[bp-0x11e]
    636c:	50                   	push   ax
    636d:	b8 70 00             	mov    ax,0x70
    6370:	50                   	push   ax
    6371:	b8 46 00             	mov    ax,0x46
    6374:	50                   	push   ax
    6375:	b8 06 00             	mov    ax,0x6
    6378:	50                   	push   ax
    6379:	b8 01 00             	mov    ax,0x1
    637c:	50                   	push   ax
    637d:	0e                   	push   cs
    637e:	e8 0d ef             	call   0x528e
    6381:	83 c4 0c             	add    sp,0xc
    6384:	8a 46 f9             	mov    al,BYTE PTR [bp-0x7]
    6387:	98                   	cbw
    6388:	50                   	push   ax
    6389:	1e                   	push   ds
    638a:	b8 04 0b             	mov    ax,0xb04
    638d:	50                   	push   ax
    638e:	16                   	push   ss
    638f:	8d 86 e2 fd          	lea    ax,[bp-0x21e]
    6393:	50                   	push   ax
    6394:	9a ff 43 00 00       	call   0x0:0x43ff
    6399:	83 c4 0a             	add    sp,0xa
    639c:	16                   	push   ss
    639d:	8d 86 e2 fd          	lea    ax,[bp-0x21e]
    63a1:	50                   	push   ax
    63a2:	b8 70 00             	mov    ax,0x70
    63a5:	50                   	push   ax
    63a6:	b8 03 00             	mov    ax,0x3
    63a9:	50                   	push   ax
    63aa:	b8 0a 00             	mov    ax,0xa
    63ad:	50                   	push   ax
    63ae:	b8 01 00             	mov    ax,0x1
    63b1:	50                   	push   ax
    63b2:	0e                   	push   cs
    63b3:	e8 d8 ee             	call   0x528e
    63b6:	83 c4 0c             	add    sp,0xc
    63b9:	33 ff                	xor    di,di
    63bb:	be 01 00             	mov    si,0x1
    63be:	eb 5d                	jmp    0x641d
    63c0:	0b ff                	or     di,di
    63c2:	75 28                	jne    0x63ec
    63c4:	b8 1f 00             	mov    ax,0x1f
    63c7:	50                   	push   ax
    63c8:	16                   	push   ss
    63c9:	8d 86 e2 fe          	lea    ax,[bp-0x11e]
    63cd:	50                   	push   ax
    63ce:	b8 70 00             	mov    ax,0x70
    63d1:	50                   	push   ax
    63d2:	b8 46 00             	mov    ax,0x46
    63d5:	50                   	push   ax
    63d6:	b8 06 00             	mov    ax,0x6
    63d9:	50                   	push   ax
    63da:	b8 01 00             	mov    ax,0x1
    63dd:	50                   	push   ax
    63de:	0e                   	push   cs
    63df:	e8 3a ef             	call   0x531c
    63e2:	83 c4 0e             	add    sp,0xe
    63e5:	8b f0                	mov    si,ax
    63e7:	bf 01 00             	mov    di,0x1
    63ea:	eb 31                	jmp    0x641d
    63ec:	83 ff 01             	cmp    di,0x1
    63ef:	75 2c                	jne    0x641d
    63f1:	b8 01 00             	mov    ax,0x1
    63f4:	50                   	push   ax
    63f5:	16                   	push   ss
    63f6:	8d 86 e2 fd          	lea    ax,[bp-0x21e]
    63fa:	50                   	push   ax
    63fb:	b8 70 00             	mov    ax,0x70
    63fe:	50                   	push   ax
    63ff:	b8 01 00             	mov    ax,0x1
    6402:	50                   	push   ax
    6403:	b8 0a 00             	mov    ax,0xa
    6406:	50                   	push   ax
    6407:	b8 01 00             	mov    ax,0x1
    640a:	50                   	push   ax
    640b:	0e                   	push   cs
    640c:	e8 0d ef             	call   0x531c
    640f:	83 c4 0e             	add    sp,0xe
    6412:	8b f0                	mov    si,ax
    6414:	8a 86 e2 fd          	mov    al,BYTE PTR [bp-0x21e]
    6418:	88 46 f9             	mov    BYTE PTR [bp-0x7],al
    641b:	33 ff                	xor    di,di
    641d:	83 fe 01             	cmp    si,0x1
    6420:	74 9e                	je     0x63c0
    6422:	83 fe 02             	cmp    si,0x2
    6425:	75 6c                	jne    0x6493
    6427:	16                   	push   ss
    6428:	8d 86 e2 fe          	lea    ax,[bp-0x11e]
    642c:	50                   	push   ax
    642d:	9a 81 07 00 00       	call   0x0:0x781
    6432:	59                   	pop    cx
    6433:	59                   	pop    cx
    6434:	1e                   	push   ds
    6435:	b8 10 0b             	mov    ax,0xb10
    6438:	50                   	push   ax
    6439:	8a 46 f9             	mov    al,BYTE PTR [bp-0x7]
    643c:	98                   	cbw
    643d:	50                   	push   ax
    643e:	1e                   	push   ds
    643f:	b8 09 0b             	mov    ax,0xb09
    6442:	50                   	push   ax
    6443:	16                   	push   ss
    6444:	8d 86 e2 fd          	lea    ax,[bp-0x21e]
    6448:	50                   	push   ax
    6449:	9a ff 43 00 00       	call   0x0:0x43ff
    644e:	83 c4 0e             	add    sp,0xe
    6451:	1e                   	push   ds
    6452:	b8 22 0b             	mov    ax,0xb22
    6455:	50                   	push   ax
    6456:	16                   	push   ss
    6457:	8d 86 e2 fe          	lea    ax,[bp-0x11e]
    645b:	50                   	push   ax
    645c:	1e                   	push   ds
    645d:	b8 1c 0b             	mov    ax,0xb1c
    6460:	50                   	push   ax
    6461:	16                   	push   ss
    6462:	8d 86 e2 fc          	lea    ax,[bp-0x31e]
    6466:	50                   	push   ax
    6467:	9a ff 43 00 00       	call   0x0:0x43ff
    646c:	83 c4 10             	add    sp,0x10
    646f:	16                   	push   ss
    6470:	8d 86 e2 fc          	lea    ax,[bp-0x31e]
    6474:	50                   	push   ax
    6475:	16                   	push   ss
    6476:	8d 86 e2 fd          	lea    ax,[bp-0x21e]
    647a:	50                   	push   ax
    647b:	0e                   	push   cs
    647c:	e8 23 e8             	call   0x4ca2
    647f:	83 c4 08             	add    sp,0x8
    6482:	16                   	push   ss
    6483:	8d 86 e2 fe          	lea    ax,[bp-0x11e]
    6487:	50                   	push   ax
    6488:	8a 46 f9             	mov    al,BYTE PTR [bp-0x7]
    648b:	50                   	push   ax
    648c:	0e                   	push   cs
    648d:	e8 8c f2             	call   0x571c
    6490:	83 c4 06             	add    sp,0x6
    6493:	b8 01 00             	mov    ax,0x1
    6496:	50                   	push   ax
    6497:	9a a6 17 00 00       	call   0x0:0x17a6
    649c:	59                   	pop    cx
    649d:	b8 0f 00             	mov    ax,0xf
    64a0:	50                   	push   ax
    64a1:	9a 7e 17 00 00       	call   0x0:0x177e
    64a6:	59                   	pop    cx
    64a7:	9a 2d 17 00 00       	call   0x0:0x172d
    64ac:	b8 0b 00             	mov    ax,0xb
    64af:	50                   	push   ax
    64b0:	b8 f7 ff             	mov    ax,0xfff7
    64b3:	50                   	push   ax
    64b4:	b8 dd ff             	mov    ax,0xffdd
    64b7:	50                   	push   ax
    64b8:	b8 01 00             	mov    ax,0x1
    64bb:	50                   	push   ax
    64bc:	b8 01 00             	mov    ax,0x1
    64bf:	50                   	push   ax
    64c0:	0e                   	push   cs
    64c1:	e8 a6 e4             	call   0x496a
    64c4:	83 c4 0a             	add    sp,0xa
    64c7:	b8 01 00             	mov    ax,0x1
    64ca:	50                   	push   ax
    64cb:	b8 0f 00             	mov    ax,0xf
    64ce:	50                   	push   ax
    64cf:	0e                   	push   cs
    64d0:	e8 1e e6             	call   0x4af1
    64d3:	59                   	pop    cx
    64d4:	59                   	pop    cx
    64d5:	b8 03 00             	mov    ax,0x3
    64d8:	50                   	push   ax
    64d9:	b8 03 00             	mov    ax,0x3
    64dc:	50                   	push   ax
    64dd:	9a 46 24 00 00       	call   0x0:0x2446
    64e2:	59                   	pop    cx
    64e3:	59                   	pop    cx
    64e4:	1e                   	push   ds
    64e5:	b8 2e 0b             	mov    ax,0xb2e
    64e8:	50                   	push   ax
    64e9:	9a ed 19 00 00       	call   0x0:0x19ed
    64ee:	59                   	pop    cx
    64ef:	59                   	pop    cx
    64f0:	b8 06 00             	mov    ax,0x6
    64f3:	50                   	push   ax
    64f4:	b8 03 00             	mov    ax,0x3
    64f7:	50                   	push   ax
    64f8:	9a 46 24 00 00       	call   0x0:0x2446
    64fd:	59                   	pop    cx
    64fe:	59                   	pop    cx
    64ff:	1e                   	push   ds
    6500:	b8 42 0b             	mov    ax,0xb42
    6503:	50                   	push   ax
    6504:	9a ed 19 00 00       	call   0x0:0x19ed
    6509:	59                   	pop    cx
    650a:	59                   	pop    cx
    650b:	b8 07 00             	mov    ax,0x7
    650e:	50                   	push   ax
    650f:	b8 03 00             	mov    ax,0x3
    6512:	50                   	push   ax
    6513:	9a 46 24 00 00       	call   0x0:0x2446
    6518:	59                   	pop    cx
    6519:	59                   	pop    cx
    651a:	b8 16 00             	mov    ax,0x16
    651d:	50                   	push   ax
    651e:	b8 4b 00             	mov    ax,0x4b
    6521:	50                   	push   ax
    6522:	b8 10 00             	mov    ax,0x10
    6525:	50                   	push   ax
    6526:	b8 08 00             	mov    ax,0x8
    6529:	50                   	push   ax
    652a:	9a a8 2c 00 00       	call   0x0:0x2ca8
    652f:	83 c4 08             	add    sp,0x8
    6532:	1e                   	push   ds
    6533:	b8 53 0b             	mov    ax,0xb53
    6536:	50                   	push   ax
    6537:	9a ed 19 00 00       	call   0x0:0x19ed
    653c:	59                   	pop    cx
    653d:	59                   	pop    cx
    653e:	1e                   	push   ds
    653f:	b8 94 0b             	mov    ax,0xb94
    6542:	50                   	push   ax
    6543:	9a ed 19 00 00       	call   0x0:0x19ed
    6548:	59                   	pop    cx
    6549:	59                   	pop    cx
    654a:	1e                   	push   ds
    654b:	b8 d8 0b             	mov    ax,0xbd8
    654e:	50                   	push   ax
    654f:	9a ed 19 00 00       	call   0x0:0x19ed
    6554:	59                   	pop    cx
    6555:	59                   	pop    cx
    6556:	1e                   	push   ds
    6557:	b8 f1 0b             	mov    ax,0xbf1
    655a:	50                   	push   ax
    655b:	9a ed 19 00 00       	call   0x0:0x19ed
    6560:	59                   	pop    cx
    6561:	59                   	pop    cx
    6562:	b8 16 00             	mov    ax,0x16
    6565:	50                   	push   ax
    6566:	b8 4b 00             	mov    ax,0x4b
    6569:	50                   	push   ax
    656a:	b8 05 00             	mov    ax,0x5
    656d:	50                   	push   ax
    656e:	b8 04 00             	mov    ax,0x4
    6571:	50                   	push   ax
    6572:	9a a8 2c 00 00       	call   0x0:0x2ca8
    6577:	83 c4 08             	add    sp,0x8
    657a:	33 c0                	xor    ax,ax
    657c:	50                   	push   ax
    657d:	b8 0e 00             	mov    ax,0xe
    6580:	50                   	push   ax
    6581:	0e                   	push   cs
    6582:	e8 6c e5             	call   0x4af1
    6585:	59                   	pop    cx
    6586:	59                   	pop    cx
    6587:	b8 07 00             	mov    ax,0x7
    658a:	50                   	push   ax
    658b:	b8 03 00             	mov    ax,0x3
    658e:	50                   	push   ax
    658f:	9a 46 24 00 00       	call   0x0:0x2446
    6594:	59                   	pop    cx
    6595:	59                   	pop    cx
    6596:	8b 5e fa             	mov    bx,WORD PTR [bp-0x6]
    6599:	b1 02                	mov    cl,0x2
    659b:	d3 e3                	shl    bx,cl
    659d:	ff b7 46 00          	push   WORD PTR [bx+0x46]
    65a1:	ff b7 44 00          	push   WORD PTR [bx+0x44]
    65a5:	9a ed 19 00 00       	call   0x0:0x19ed
    65aa:	59                   	pop    cx
    65ab:	59                   	pop    cx
    65ac:	b8 04 00             	mov    ax,0x4
    65af:	50                   	push   ax
    65b0:	b8 03 00             	mov    ax,0x3
    65b3:	50                   	push   ax
    65b4:	9a 46 24 00 00       	call   0x0:0x2446
    65b9:	59                   	pop    cx
    65ba:	59                   	pop    cx
    65bb:	8b 5e fc             	mov    bx,WORD PTR [bp-0x4]
    65be:	b1 02                	mov    cl,0x2
    65c0:	d3 e3                	shl    bx,cl
    65c2:	ff b7 2e 00          	push   WORD PTR [bx+0x2e]
    65c6:	ff b7 2c 00          	push   WORD PTR [bx+0x2c]
    65ca:	9a ed 19 00 00       	call   0x0:0x19ed
    65cf:	59                   	pop    cx
    65d0:	59                   	pop    cx
    65d1:	b8 01 00             	mov    ax,0x1
    65d4:	50                   	push   ax
    65d5:	b8 0f 00             	mov    ax,0xf
    65d8:	50                   	push   ax
    65d9:	0e                   	push   cs
    65da:	e8 14 e5             	call   0x4af1
    65dd:	59                   	pop    cx
    65de:	59                   	pop    cx
    65df:	b8 0e 00             	mov    ax,0xe
    65e2:	50                   	push   ax
    65e3:	b8 1f 00             	mov    ax,0x1f
    65e6:	50                   	push   ax
    65e7:	b8 03 00             	mov    ax,0x3
    65ea:	50                   	push   ax
    65eb:	1e                   	push   ds
    65ec:	b8 20 00             	mov    ax,0x20
    65ef:	50                   	push   ax
    65f0:	b8 03 00             	mov    ax,0x3
    65f3:	50                   	push   ax
    65f4:	b8 15 00             	mov    ax,0x15
    65f7:	50                   	push   ax
    65f8:	b8 02 00             	mov    ax,0x2
    65fb:	50                   	push   ax
    65fc:	b8 28 00             	mov    ax,0x28
    65ff:	50                   	push   ax
    6600:	0e                   	push   cs
    6601:	e8 30 ea             	call   0x5034
    6604:	83 c4 12             	add    sp,0x12
    6607:	8b f0                	mov    si,ax
    6609:	b8 0d 00             	mov    ax,0xd
    660c:	50                   	push   ax
    660d:	b8 4b 00             	mov    ax,0x4b
    6610:	50                   	push   ax
    6611:	b8 05 00             	mov    ax,0x5
    6614:	50                   	push   ax
    6615:	b8 2b 00             	mov    ax,0x2b
    6618:	50                   	push   ax
    6619:	9a a8 2c 00 00       	call   0x0:0x2ca8
    661e:	83 c4 08             	add    sp,0x8
    6621:	b8 01 00             	mov    ax,0x1
    6624:	50                   	push   ax
    6625:	b8 0f 00             	mov    ax,0xf
    6628:	50                   	push   ax
    6629:	0e                   	push   cs
    662a:	e8 c4 e4             	call   0x4af1
    662d:	59                   	pop    cx
    662e:	59                   	pop    cx
    662f:	9a 2d 17 00 00       	call   0x0:0x172d
    6634:	b8 16 00             	mov    ax,0x16
    6637:	50                   	push   ax
    6638:	b8 4b 00             	mov    ax,0x4b
    663b:	50                   	push   ax
    663c:	b8 05 00             	mov    ax,0x5
    663f:	50                   	push   ax
    6640:	b8 04 00             	mov    ax,0x4
    6643:	50                   	push   ax
    6644:	9a a8 2c 00 00       	call   0x0:0x2ca8
    6649:	83 c4 08             	add    sp,0x8
    664c:	83 7e fc ff          	cmp    WORD PTR [bp-0x4],0xffff
    6650:	74 0b                	je     0x665d
    6652:	83 fe ff             	cmp    si,0xffff
    6655:	74 06                	je     0x665d
    6657:	83 7e fa ff          	cmp    WORD PTR [bp-0x6],0xffff
    665b:	75 2d                	jne    0x668a
    665d:	b8 19 00             	mov    ax,0x19
    6660:	50                   	push   ax
    6661:	b8 50 00             	mov    ax,0x50
    6664:	50                   	push   ax
    6665:	b8 01 00             	mov    ax,0x1
    6668:	50                   	push   ax
    6669:	b8 01 00             	mov    ax,0x1
    666c:	50                   	push   ax
    666d:	9a a8 2c 00 00       	call   0x0:0x2ca8
    6672:	83 c4 08             	add    sp,0x8
    6675:	33 c0                	xor    ax,ax
    6677:	50                   	push   ax
    6678:	9a a6 17 00 00       	call   0x0:0x17a6
    667d:	59                   	pop    cx
    667e:	9a 2d 17 00 00       	call   0x0:0x172d
    6683:	1e                   	push   ds
    6684:	b8 21 0c             	mov    ax,0xc21
    6687:	e9 80 f8             	jmp    0x5f0a
    668a:	83 fe 01             	cmp    si,0x1
    668d:	75 2d                	jne    0x66bc
    668f:	b8 0e 00             	mov    ax,0xe
    6692:	50                   	push   ax
    6693:	b8 1f 00             	mov    ax,0x1f
    6696:	50                   	push   ax
    6697:	b8 03 00             	mov    ax,0x3
    669a:	50                   	push   ax
    669b:	1e                   	push   ds
    669c:	b8 2c 00             	mov    ax,0x2c
    669f:	50                   	push   ax
    66a0:	b8 06 00             	mov    ax,0x6
    66a3:	50                   	push   ax
    66a4:	b8 16 00             	mov    ax,0x16
    66a7:	50                   	push   ax
    66a8:	b8 02 00             	mov    ax,0x2
    66ab:	50                   	push   ax
    66ac:	b8 28 00             	mov    ax,0x28
    66af:	50                   	push   ax
    66b0:	0e                   	push   cs
    66b1:	e8 80 e9             	call   0x5034
    66b4:	83 c4 12             	add    sp,0x12
    66b7:	89 46 fc             	mov    WORD PTR [bp-0x4],ax
    66ba:	eb 30                	jmp    0x66ec
    66bc:	83 fe 02             	cmp    si,0x2
    66bf:	75 2b                	jne    0x66ec
    66c1:	b8 0e 00             	mov    ax,0xe
    66c4:	50                   	push   ax
    66c5:	b8 1f 00             	mov    ax,0x1f
    66c8:	50                   	push   ax
    66c9:	b8 03 00             	mov    ax,0x3
    66cc:	50                   	push   ax
    66cd:	1e                   	push   ds
    66ce:	b8 44 00             	mov    ax,0x44
    66d1:	50                   	push   ax
    66d2:	b8 02 00             	mov    ax,0x2
    66d5:	50                   	push   ax
    66d6:	b8 1b 00             	mov    ax,0x1b
    66d9:	50                   	push   ax
    66da:	b8 02 00             	mov    ax,0x2
    66dd:	50                   	push   ax
    66de:	b8 28 00             	mov    ax,0x28
    66e1:	50                   	push   ax
    66e2:	0e                   	push   cs
    66e3:	e8 4e e9             	call   0x5034
    66e6:	83 c4 12             	add    sp,0x12
    66e9:	89 46 fa             	mov    WORD PTR [bp-0x6],ax
    66ec:	b8 0d 00             	mov    ax,0xd
    66ef:	50                   	push   ax
    66f0:	b8 4b 00             	mov    ax,0x4b
    66f3:	50                   	push   ax
    66f4:	b8 05 00             	mov    ax,0x5
    66f7:	50                   	push   ax
    66f8:	b8 2b 00             	mov    ax,0x2b
    66fb:	50                   	push   ax
    66fc:	9a a8 2c 00 00       	call   0x0:0x2ca8
    6701:	83 c4 08             	add    sp,0x8
    6704:	b8 01 00             	mov    ax,0x1
    6707:	50                   	push   ax
    6708:	b8 0f 00             	mov    ax,0xf
    670b:	50                   	push   ax
    670c:	0e                   	push   cs
    670d:	e8 e1 e3             	call   0x4af1
    6710:	59                   	pop    cx
    6711:	59                   	pop    cx
    6712:	9a 2d 17 00 00       	call   0x0:0x172d
    6717:	b8 16 00             	mov    ax,0x16
    671a:	50                   	push   ax
    671b:	b8 4b 00             	mov    ax,0x4b
    671e:	50                   	push   ax
    671f:	b8 05 00             	mov    ax,0x5
    6722:	50                   	push   ax
    6723:	b8 04 00             	mov    ax,0x4
    6726:	50                   	push   ax
    6727:	9a a8 2c 00 00       	call   0x0:0x2ca8
    672c:	83 c4 08             	add    sp,0x8
    672f:	0b f6                	or     si,si
    6731:	74 03                	je     0x6736
    6733:	e9 44 fe             	jmp    0x657a
    6736:	ff 76 fa             	push   WORD PTR [bp-0x6]
    6739:	ff 76 fc             	push   WORD PTR [bp-0x4]
    673c:	16                   	push   ss
    673d:	8d 86 e2 fe          	lea    ax,[bp-0x11e]
    6741:	50                   	push   ax
    6742:	0e                   	push   cs
    6743:	e8 73 f0             	call   0x57b9
    6746:	83 c4 08             	add    sp,0x8
    6749:	b8 19 00             	mov    ax,0x19
    674c:	50                   	push   ax
    674d:	b8 50 00             	mov    ax,0x50
    6750:	50                   	push   ax
    6751:	b8 01 00             	mov    ax,0x1
    6754:	50                   	push   ax
    6755:	b8 01 00             	mov    ax,0x1
    6758:	50                   	push   ax
    6759:	9a a8 2c 00 00       	call   0x0:0x2ca8
    675e:	83 c4 08             	add    sp,0x8
    6761:	33 c0                	xor    ax,ax
    6763:	50                   	push   ax
    6764:	b8 0f 00             	mov    ax,0xf
    6767:	50                   	push   ax
    6768:	0e                   	push   cs
    6769:	e8 85 e3             	call   0x4af1
    676c:	59                   	pop    cx
    676d:	59                   	pop    cx
    676e:	9a 2d 17 00 00       	call   0x0:0x172d
    6773:	83 7e ee 00          	cmp    WORD PTR [bp-0x12],0x0
    6777:	74 03                	je     0x677c
    6779:	e9 cd 00             	jmp    0x6849
    677c:	83 7e ea 00          	cmp    WORD PTR [bp-0x16],0x0
    6780:	74 03                	je     0x6785
    6782:	e9 c4 00             	jmp    0x6849
    6785:	1e                   	push   ds
    6786:	b8 43 0c             	mov    ax,0xc43
    6789:	50                   	push   ax
    678a:	9a ed 19 00 00       	call   0x0:0x19ed
    678f:	59                   	pop    cx
    6790:	59                   	pop    cx
    6791:	be 01 00             	mov    si,0x1
    6794:	80 be e2 fe 00       	cmp    BYTE PTR [bp-0x11e],0x0
    6799:	74 1c                	je     0x67b7
    679b:	80 be e3 fe 3a       	cmp    BYTE PTR [bp-0x11d],0x3a
    67a0:	75 15                	jne    0x67b7
    67a2:	8a 86 e2 fe          	mov    al,BYTE PTR [bp-0x11e]
    67a6:	98                   	cbw
    67a7:	05 c0 ff             	add    ax,0xffc0
    67aa:	50                   	push   ax
    67ab:	9a db 02 00 00       	call   0x0:0x2db
    67b0:	59                   	pop    cx
    67b1:	0b c0                	or     ax,ax
    67b3:	74 02                	je     0x67b7
    67b5:	33 f6                	xor    si,si
    67b7:	16                   	push   ss
    67b8:	8d 86 e2 fe          	lea    ax,[bp-0x11e]
    67bc:	50                   	push   ax
    67bd:	9a bc 02 00 00       	call   0x0:0x2bc
    67c2:	59                   	pop    cx
    67c3:	59                   	pop    cx
    67c4:	0b c0                	or     ax,ax
    67c6:	74 02                	je     0x67ca
    67c8:	33 f6                	xor    si,si
    67ca:	0b f6                	or     si,si
    67cc:	74 1e                	je     0x67ec
    67ce:	1e                   	push   ds
    67cf:	b8 4a 0c             	mov    ax,0xc4a
    67d2:	50                   	push   ax
    67d3:	9a ed 19 00 00       	call   0x0:0x19ed
    67d8:	59                   	pop    cx
    67d9:	59                   	pop    cx
    67da:	1e                   	push   ds
    67db:	b8 70 0c             	mov    ax,0xc70
    67de:	50                   	push   ax
    67df:	9a ed 19 00 00       	call   0x0:0x19ed
    67e4:	59                   	pop    cx
    67e5:	59                   	pop    cx
    67e6:	1e                   	push   ds
    67e7:	b8 7a 0c             	mov    ax,0xc7a
    67ea:	eb 04                	jmp    0x67f0
    67ec:	1e                   	push   ds
    67ed:	b8 aa 0c             	mov    ax,0xcaa
    67f0:	50                   	push   ax
    67f1:	9a ed 19 00 00       	call   0x0:0x19ed
    67f6:	59                   	pop    cx
    67f7:	59                   	pop    cx
    67f8:	80 be e2 fe 00       	cmp    BYTE PTR [bp-0x11e],0x0
    67fd:	74 21                	je     0x6820
    67ff:	80 be e3 fe 3a       	cmp    BYTE PTR [bp-0x11d],0x3a
    6804:	75 1a                	jne    0x6820
    6806:	8a 86 e2 fe          	mov    al,BYTE PTR [bp-0x11e]
    680a:	98                   	cbw
    680b:	50                   	push   ax
    680c:	1e                   	push   ds
    680d:	b8 cc 0c             	mov    ax,0xccc
    6810:	50                   	push   ax
    6811:	9a ca 19 00 00       	call   0x0:0x19ca
    6816:	83 c4 06             	add    sp,0x6
    6819:	c7 46 f4 02 00       	mov    WORD PTR [bp-0xc],0x2
    681e:	eb 05                	jmp    0x6825
    6820:	c7 46 f4 00 00       	mov    WORD PTR [bp-0xc],0x0
    6825:	8d 86 e2 fe          	lea    ax,[bp-0x11e]
    6829:	8b 56 f4             	mov    dx,WORD PTR [bp-0xc]
    682c:	03 d0                	add    dx,ax
    682e:	16                   	push   ss
    682f:	52                   	push   dx
    6830:	1e                   	push   ds
    6831:	b8 d5 0c             	mov    ax,0xcd5
    6834:	50                   	push   ax
    6835:	9a ca 19 00 00       	call   0x0:0x19ca
    683a:	83 c4 08             	add    sp,0x8
    683d:	1e                   	push   ds
    683e:	b8 e0 0c             	mov    ax,0xce0
    6841:	50                   	push   ax
    6842:	9a ed 19 00 00       	call   0x0:0x19ed
    6847:	59                   	pop    cx
    6848:	59                   	pop    cx
    6849:	33 c0                	xor    ax,ax
    684b:	e9 c7 f6             	jmp    0x5f15
    684e:	1f                   	pop    ds
    684f:	5f                   	pop    di
    6850:	5e                   	pop    si
    6851:	8b e5                	mov    sp,bp
    6853:	5d                   	pop    bp
    6854:	cb                   	retf
    6855:	00 00                	add    BYTE PTR [bx+si],al
    6857:	00 00                	add    BYTE PTR [bx+si],al
    6859:	00 00                	add    BYTE PTR [bx+si],al
    685b:	00 00                	add    BYTE PTR [bx+si],al
    685d:	00 00                	add    BYTE PTR [bx+si],al
    685f:	00 4c 00             	add    BYTE PTR [si+0x0],cl
    6862:	86 06 52 00          	xchg   BYTE PTR ds:0x52,al
    6866:	86 06 69 00          	xchg   BYTE PTR ds:0x69,al
    686a:	86 06 87 00          	xchg   BYTE PTR ds:0x87,al
    686e:	86 06 8d 00          	xchg   BYTE PTR ds:0x8d,al
    6872:	86 06 ab 00          	xchg   BYTE PTR ds:0xab,al
    6876:	86 06 c7 00          	xchg   BYTE PTR ds:0xc7,al
    687a:	86 06 cd 00          	xchg   BYTE PTR ds:0xcd,al
    687e:	86 06 e4 00          	xchg   BYTE PTR ds:0xe4,al
    6882:	86 06 ff 00          	xchg   BYTE PTR ds:0xff,al
    6886:	86 06 1a 01          	xchg   BYTE PTR ds:0x11a,al
    688a:	86 06 35 01          	xchg   BYTE PTR ds:0x135,al
    688e:	86 06 50 01          	xchg   BYTE PTR ds:0x150,al
    6892:	86 06 6b 01          	xchg   BYTE PTR ds:0x16b,al
    6896:	86 06 86 01          	xchg   BYTE PTR ds:0x186,al
    689a:	86 06 a1 01          	xchg   BYTE PTR ds:0x1a1,al
    689e:	86 06 bc 01          	xchg   BYTE PTR ds:0x1bc,al
    68a2:	86 06 d7 01          	xchg   BYTE PTR ds:0x1d7,al
    68a6:	86 06 f2 01          	xchg   BYTE PTR ds:0x1f2,al
    68aa:	86 06 20 51          	xchg   BYTE PTR ds:0x5120,al
    68ae:	75 69                	jne    0x6919
    68b0:	74 00                	je     0x68b2
    68b2:	20 49 6e             	and    BYTE PTR [bx+di+0x6e],cl
    68b5:	73 74                	jae    0x692b
    68b7:	61                   	popa
    68b8:	6c                   	ins    BYTE PTR es:[di],dx
    68b9:	6c                   	ins    BYTE PTR es:[di],dx
    68ba:	20 74 6f             	and    BYTE PTR [si+0x6f],dh
    68bd:	20 48 61             	and    BYTE PTR [bx+si+0x61],cl
    68c0:	72 64                	jb     0x6926
    68c2:	20 44 69             	and    BYTE PTR [si+0x69],al
    68c5:	73 6b                	jae    0x6932
    68c7:	20 00                	and    BYTE PTR [bx+si],al
    68c9:	20 49 6e             	and    BYTE PTR [bx+di+0x6e],cl
    68cc:	73 74                	jae    0x6942
    68ce:	61                   	popa
    68cf:	6c                   	ins    BYTE PTR es:[di],dx
    68d0:	6c                   	ins    BYTE PTR es:[di],dx
    68d1:	20 74 6f             	and    BYTE PTR [si+0x6f],dh
    68d4:	20 52 75             	and    BYTE PTR [bp+si+0x75],dl
    68d7:	6e                   	outs   dx,BYTE PTR ds:[si]
    68d8:	20 47 61             	and    BYTE PTR [bx+0x61],al
    68db:	6d                   	ins    WORD PTR es:[di],dx
    68dc:	65 20 66 72          	and    BYTE PTR gs:[bp+0x72],ah
    68e0:	6f                   	outs   dx,WORD PTR ds:[si]
    68e1:	6d                   	ins    WORD PTR es:[di],dx
    68e2:	20 43 44             	and    BYTE PTR [bp+di+0x44],al
    68e5:	20 00                	and    BYTE PTR [bx+si],al
    68e7:	20 51 75             	and    BYTE PTR [bx+di+0x75],dl
    68ea:	69 74 00 20 49       	imul   si,WORD PTR [si+0x0],0x4920
    68ef:	6e                   	outs   dx,BYTE PTR ds:[si]
    68f0:	73 74                	jae    0x6966
    68f2:	61                   	popa
    68f3:	6c                   	ins    BYTE PTR es:[di],dx
    68f4:	6c                   	ins    BYTE PTR es:[di],dx
    68f5:	20 74 6f             	and    BYTE PTR [si+0x6f],dh
    68f8:	20 48 61             	and    BYTE PTR [bx+si+0x61],cl
    68fb:	72 64                	jb     0x6961
    68fd:	20 44 69             	and    BYTE PTR [si+0x69],al
    6900:	73 6b                	jae    0x696d
    6902:	20 49 6e             	and    BYTE PTR [bx+di+0x6e],cl
    6905:	73 74                	jae    0x697b
    6907:	65 61                	gs popa
    6909:	64 00 20             	add    BYTE PTR fs:[bx+si],ah
    690c:	4a                   	dec    dx
    690d:	75 73                	jne    0x6982
    690f:	74 20                	je     0x6931
    6911:	63 68 61             	arpl   WORD PTR [bx+si+0x61],bp
    6914:	6e                   	outs   dx,BYTE PTR ds:[si]
    6915:	67 65 20 73 65       	and    BYTE PTR gs:[ebx+0x65],dh
    691a:	74 75                	je     0x6991
    691c:	70 20                	jo     0x693e
    691e:	6f                   	outs   dx,WORD PTR ds:[si]
    691f:	70 74                	jo     0x6995
    6921:	69 6f 6e 73 20       	imul   bp,WORD PTR [bx+0x6e],0x2073
    6926:	00 20                	add    BYTE PTR [bx+si],ah
    6928:	51                   	push   cx
    6929:	75 69                	jne    0x6994
    692b:	74 00                	je     0x692d
    692d:	20 43 68             	and    BYTE PTR [bp+di+0x68],al
    6930:	61                   	popa
    6931:	6e                   	outs   dx,BYTE PTR ds:[si]
    6932:	67 65 20 73 65       	and    BYTE PTR gs:[ebx+0x65],dh
    6937:	74 75                	je     0x69ae
    6939:	70 20                	jo     0x695b
    693b:	6f                   	outs   dx,WORD PTR ds:[si]
    693c:	70 74                	jo     0x69b2
    693e:	69 6f 6e 73 20       	imul   bp,WORD PTR [bx+0x6e],0x2073
    6943:	00 20                	add    BYTE PTR [bx+si],ah
    6945:	51                   	push   cx
    6946:	75 69                	jne    0x69b1
    6948:	74 20                	je     0x696a
    694a:	20 20                	and    BYTE PTR [bx+si],ah
    694c:	20 20                	and    BYTE PTR [bx+si],ah
    694e:	20 20                	and    BYTE PTR [bx+si],ah
    6950:	20 20                	and    BYTE PTR [bx+si],ah
    6952:	20 20                	and    BYTE PTR [bx+si],ah
    6954:	20 20                	and    BYTE PTR [bx+si],ah
    6956:	20 20                	and    BYTE PTR [bx+si],ah
    6958:	20 20                	and    BYTE PTR [bx+si],ah
    695a:	20 20                	and    BYTE PTR [bx+si],ah
    695c:	20 20                	and    BYTE PTR [bx+si],ah
    695e:	00 20                	add    BYTE PTR [bx+si],ah
    6960:	43                   	inc    bx
    6961:	68 61 6e             	push   0x6e61
    6964:	67 65 20 73 6f       	and    BYTE PTR gs:[ebx+0x6f],dh
    6969:	75 6e                	jne    0x69d9
    696b:	64 20 64 72          	and    BYTE PTR fs:[si+0x72],ah
    696f:	69 76 65 72 20       	imul   si,WORD PTR [bp+0x65],0x2072
    6974:	20 20                	and    BYTE PTR [bx+si],ah
    6976:	20 20                	and    BYTE PTR [bx+si],ah
    6978:	20 00                	and    BYTE PTR [bx+si],al
    697a:	20 43 68             	and    BYTE PTR [bp+di+0x68],al
    697d:	61                   	popa
    697e:	6e                   	outs   dx,BYTE PTR ds:[si]
    697f:	67 65 20 45 4d       	and    BYTE PTR gs:[ebp+0x4d],al
    6984:	53                   	push   bx
    6985:	20 73 65             	and    BYTE PTR [bp+di+0x65],dh
    6988:	74 75                	je     0x69ff
    698a:	70 20                	jo     0x69ac
    698c:	20 20                	and    BYTE PTR [bx+si],ah
    698e:	20 20                	and    BYTE PTR [bx+si],ah
    6990:	20 20                	and    BYTE PTR [bx+si],ah
    6992:	20 20                	and    BYTE PTR [bx+si],ah
    6994:	00 20                	add    BYTE PTR [bx+si],ah
    6996:	4e                   	dec    si
    6997:	6f                   	outs   dx,WORD PTR ds:[si]
    6998:	6e                   	outs   dx,BYTE PTR ds:[si]
    6999:	65 20 20             	and    BYTE PTR gs:[bx+si],ah
    699c:	20 20                	and    BYTE PTR [bx+si],ah
    699e:	20 20                	and    BYTE PTR [bx+si],ah
    69a0:	20 20                	and    BYTE PTR [bx+si],ah
    69a2:	20 20                	and    BYTE PTR [bx+si],ah
    69a4:	20 20                	and    BYTE PTR [bx+si],ah
    69a6:	20 20                	and    BYTE PTR [bx+si],ah
    69a8:	20 20                	and    BYTE PTR [bx+si],ah
    69aa:	20 20                	and    BYTE PTR [bx+si],ah
    69ac:	20 20                	and    BYTE PTR [bx+si],ah
    69ae:	20 00                	and    BYTE PTR [bx+si],al
    69b0:	20 53 6f             	and    BYTE PTR [bp+di+0x6f],dl
    69b3:	75 6e                	jne    0x6a23
    69b5:	64 20 42 6c          	and    BYTE PTR fs:[bp+si+0x6c],al
    69b9:	61                   	popa
    69ba:	73 74                	jae    0x6a30
    69bc:	65 72 20             	gs jb  0x69df
    69bf:	20 20                	and    BYTE PTR [bx+si],ah
    69c1:	20 20                	and    BYTE PTR [bx+si],ah
    69c3:	20 20                	and    BYTE PTR [bx+si],ah
    69c5:	20 20                	and    BYTE PTR [bx+si],ah
    69c7:	20 20                	and    BYTE PTR [bx+si],ah
    69c9:	20 00                	and    BYTE PTR [bx+si],al
    69cb:	20 4d 49             	and    BYTE PTR [di+0x49],cl
    69ce:	44                   	inc    sp
    69cf:	49                   	dec    cx
    69d0:	20 28                	and    BYTE PTR [bx+si],ch
    69d2:	4d                   	dec    bp
    69d3:	54                   	push   sp
    69d4:	2d 33 32             	sub    ax,0x3233
    69d7:	29 20                	sub    WORD PTR [bx+si],sp
    69d9:	20 20                	and    BYTE PTR [bx+si],ah
    69db:	20 20                	and    BYTE PTR [bx+si],ah
    69dd:	20 20                	and    BYTE PTR [bx+si],ah
    69df:	20 20                	and    BYTE PTR [bx+si],ah
    69e1:	20 20                	and    BYTE PTR [bx+si],ah
    69e3:	20 20                	and    BYTE PTR [bx+si],ah
    69e5:	00 20                	add    BYTE PTR [bx+si],ah
    69e7:	47                   	inc    di
    69e8:	45                   	inc    bp
    69e9:	4e                   	dec    si
    69ea:	45                   	inc    bp
    69eb:	52                   	push   dx
    69ec:	41                   	inc    cx
    69ed:	4c                   	dec    sp
    69ee:	20 4d 49             	and    BYTE PTR [di+0x49],cl
    69f1:	44                   	inc    sp
    69f2:	49                   	dec    cx
    69f3:	20 28                	and    BYTE PTR [bx+si],ch
    69f5:	47                   	inc    di
    69f6:	4d                   	dec    bp
    69f7:	29 20                	sub    WORD PTR [bx+si],sp
    69f9:	20 20                	and    BYTE PTR [bx+si],ah
    69fb:	20 20                	and    BYTE PTR [bx+si],ah
    69fd:	20 20                	and    BYTE PTR [bx+si],ah
    69ff:	20 00                	and    BYTE PTR [bx+si],al
    6a01:	20 4d 49             	and    BYTE PTR [di+0x49],cl
    6a04:	44                   	inc    sp
    6a05:	49                   	dec    cx
    6a06:	20 2b                	and    BYTE PTR [bp+di],ch
    6a08:	20 53 6f             	and    BYTE PTR [bp+di+0x6f],dl
    6a0b:	75 6e                	jne    0x6a7b
    6a0d:	64 20 42 6c          	and    BYTE PTR fs:[bp+si+0x6c],al
    6a11:	61                   	popa
    6a12:	73 74                	jae    0x6a88
    6a14:	65 72 20             	gs jb  0x6a37
    6a17:	20 20                	and    BYTE PTR [bx+si],ah
    6a19:	20 20                	and    BYTE PTR [bx+si],ah
    6a1b:	00 20                	add    BYTE PTR [bx+si],ah
    6a1d:	47                   	inc    di
    6a1e:	4d                   	dec    bp
    6a1f:	20 2b                	and    BYTE PTR [bp+di],ch
    6a21:	20 53 6f             	and    BYTE PTR [bp+di+0x6f],dl
    6a24:	75 6e                	jne    0x6a94
    6a26:	64 20 42 6c          	and    BYTE PTR fs:[bp+si+0x6c],al
    6a2a:	61                   	popa
    6a2b:	73 74                	jae    0x6aa1
    6a2d:	65 72 20             	gs jb  0x6a50
    6a30:	20 20                	and    BYTE PTR [bx+si],ah
    6a32:	20 20                	and    BYTE PTR [bx+si],ah
    6a34:	20 20                	and    BYTE PTR [bx+si],ah
    6a36:	00 20                	add    BYTE PTR [bx+si],ah
    6a38:	44                   	inc    sp
    6a39:	6f                   	outs   dx,WORD PTR ds:[si]
    6a3a:	20 6e 6f             	and    BYTE PTR [bp+0x6f],ch
    6a3d:	74 20                	je     0x6a5f
    6a3f:	75 73                	jne    0x6ab4
    6a41:	65 20 45 4d          	and    BYTE PTR gs:[di+0x4d],al
    6a45:	53                   	push   bx
    6a46:	20 6d 65             	and    BYTE PTR [di+0x65],ch
    6a49:	6d                   	ins    WORD PTR es:[di],dx
    6a4a:	6f                   	outs   dx,WORD PTR ds:[si]
    6a4b:	72 79                	jb     0x6ac6
    6a4d:	20 20                	and    BYTE PTR [bx+si],ah
    6a4f:	20 20                	and    BYTE PTR [bx+si],ah
    6a51:	00 20                	add    BYTE PTR [bx+si],ah
    6a53:	55                   	push   bp
    6a54:	73 65                	jae    0x6abb
    6a56:	20 61 76             	and    BYTE PTR [bx+di+0x76],ah
    6a59:	61                   	popa
    6a5a:	69 6c 61 62 6c       	imul   bp,WORD PTR [si+0x61],0x6c62
    6a5f:	65 20 45 4d          	and    BYTE PTR gs:[di+0x4d],al
    6a63:	53                   	push   bx
    6a64:	20 6d 65             	and    BYTE PTR [di+0x65],ch
    6a67:	6d                   	ins    WORD PTR es:[di],dx
    6a68:	6f                   	outs   dx,WORD PTR ds:[si]
    6a69:	72 79                	jb     0x6ae4
    6a6b:	20 00                	and    BYTE PTR [bx+si],al
    6a6d:	72 62                	jb     0x6ad1
    6a6f:	00 77 62             	add    BYTE PTR [bx+0x62],dh
    6a72:	00 25                	add    BYTE PTR [di],ah
    6a74:	63 00                	arpl   WORD PTR [bx+si],ax
    6a76:	25 63 00             	and    ax,0x63
    6a79:	72 62                	jb     0x6add
    6a7b:	00 5c 70             	add    BYTE PTR [si+0x70],bl
    6a7e:	6d                   	ins    WORD PTR es:[di],dx
    6a7f:	32 2e 62 61          	xor    ch,BYTE PTR ds:0x6162
    6a83:	74 00                	je     0x6a85
    6a85:	77 00                	ja     0x6a87
    6a87:	25 63 3a             	and    ax,0x3a63
    6a8a:	5c                   	pop    sp
    6a8b:	70 6d                	jo     0x6afa
    6a8d:	32 2e 65 78          	xor    ch,BYTE PTR ds:0x7865
    6a91:	65 20 25             	and    BYTE PTR gs:[di],ah
    6a94:	63 3a                	arpl   WORD PTR [bp+si],di
    6a96:	20 25                	and    BYTE PTR [di],ah
    6a98:	73 0a                	jae    0x6aa4
    6a9a:	00 5c 70             	add    BYTE PTR [si+0x70],bl
    6a9d:	6d                   	ins    WORD PTR es:[di],dx
    6a9e:	32 2e 63 6e          	xor    ch,BYTE PTR ds:0x6e63
    6aa2:	66 00 77 00          	data32 add BYTE PTR [bx+0x0],dh
    6aa6:	23 20                	and    sp,WORD PTR [bx+si]
    6aa8:	50                   	push   ax
    6aa9:	4d                   	dec    bp
    6aaa:	32 20                	xor    ah,BYTE PTR [bx+si]
    6aac:	63 6f 6e             	arpl   WORD PTR [bx+0x6e],bp
    6aaf:	66 69 67 72 61 74 69 	imul   esp,DWORD PTR [bx+0x72],0x6f697461
    6ab6:	6f 
    6ab7:	6e                   	outs   dx,BYTE PTR ds:[si]
    6ab8:	20 66 69             	and    BYTE PTR [bp+0x69],ah
    6abb:	6c                   	ins    BYTE PTR es:[di],dx
    6abc:	65 2e 0a 00          	gs or  al,BYTE PTR cs:[bx+si]
    6ac0:	23 20                	and    sp,WORD PTR [bx+si]
    6ac2:	31 3d                	xor    WORD PTR [di],di
    6ac4:	53                   	push   bx
    6ac5:	42                   	inc    dx
    6ac6:	20 32                	and    BYTE PTR [bp+si],dh
    6ac8:	3d 4d 54             	cmp    ax,0x544d
    6acb:	2d 33 32             	sub    ax,0x3233
    6ace:	20 33                	and    BYTE PTR [bp+di],dh
    6ad0:	3d 47 4d             	cmp    ax,0x4d47
    6ad3:	20 34                	and    BYTE PTR [si],dh
    6ad5:	3d 4d 54             	cmp    ax,0x544d
    6ad8:	2d 33 32             	sub    ax,0x3233
    6adb:	2b 53 42             	sub    dx,WORD PTR [bp+di+0x42]
    6ade:	20 35                	and    BYTE PTR [di],dh
    6ae0:	3d 47 4d             	cmp    ax,0x4d47
    6ae3:	2b 53 42             	sub    dx,WORD PTR [bp+di+0x42]
    6ae6:	0a 00                	or     al,BYTE PTR [bx+si]
    6ae8:	23 20                	and    sp,WORD PTR [bx+si]
    6aea:	31 3d                	xor    WORD PTR [di],di
    6aec:	65 6d                	gs ins WORD PTR es:[di],dx
    6aee:	73 20                	jae    0x6b10
    6af0:	61                   	popa
    6af1:	6c                   	ins    BYTE PTR es:[di],dx
    6af2:	6c                   	ins    BYTE PTR es:[di],dx
    6af3:	20 6c 6f             	and    BYTE PTR [si+0x6f],ch
    6af6:	61                   	popa
    6af7:	64 0a 0a             	or     cl,BYTE PTR fs:[bp+si]
    6afa:	00 4d 55             	add    BYTE PTR [di+0x55],cl
    6afd:	53                   	push   bx
    6afe:	49                   	dec    cx
    6aff:	43                   	inc    bx
    6b00:	20 3d                	and    BYTE PTR [di],bh
    6b02:	20 25                	and    BYTE PTR [di],ah
    6b04:	64 0a 00             	or     al,BYTE PTR fs:[bx+si]
    6b07:	45                   	inc    bp
    6b08:	4d                   	dec    bp
    6b09:	53                   	push   bx
    6b0a:	20 3d                	and    BYTE PTR [di],bh
    6b0c:	20 25                	and    BYTE PTR [di],ah
    6b0e:	64 0a 00             	or     al,BYTE PTR fs:[bx+si]
    6b11:	5c                   	pop    sp
    6b12:	70 6d                	jo     0x6b81
    6b14:	32 2e 63 6e          	xor    ch,BYTE PTR ds:0x6e63
    6b18:	66 00 72 00          	data32 add BYTE PTR [bp+si+0x0],dh
    6b1c:	45                   	inc    bp
    6b1d:	4d                   	dec    bp
    6b1e:	53                   	push   bx
    6b1f:	00 3d                	add    BYTE PTR [di],bh
    6b21:	00 4d 55             	add    BYTE PTR [di+0x55],cl
    6b24:	53                   	push   bx
    6b25:	49                   	dec    cx
    6b26:	43                   	inc    bx
    6b27:	00 3d                	add    BYTE PTR [di],bh
    6b29:	00 5c 70             	add    BYTE PTR [si+0x70],bl
    6b2c:	6d                   	ins    WORD PTR es:[di],dx
    6b2d:	32 2e 62 61          	xor    ch,BYTE PTR ds:0x6162
    6b31:	74 00                	je     0x6b33
    6b33:	72 00                	jb     0x6b35
    6b35:	25 73 20             	and    ax,0x2073
    6b38:	25 73 20             	and    ax,0x2073
    6b3b:	25 73 0a             	and    ax,0xa73
    6b3e:	00 43 3a             	add    BYTE PTR [bp+di+0x3a],al
    6b41:	5c                   	pop    sp
    6b42:	50                   	push   ax
    6b43:	4d                   	dec    bp
    6b44:	32 00                	xor    al,BYTE PTR [bx+si]
    6b46:	70 6d                	jo     0x6bb5
    6b48:	32 2e 63 6e          	xor    ch,BYTE PTR ds:0x6e63
    6b4c:	66 00 70 6d          	data32 add BYTE PTR [bx+si+0x6d],dh
    6b50:	32 2e 65 78          	xor    ch,BYTE PTR ds:0x7865
    6b54:	65 00 70 6d          	add    BYTE PTR gs:[bx+si+0x6d],dh
    6b58:	32 2e 62 61          	xor    ch,BYTE PTR ds:0x6162
    6b5c:	74 00                	je     0x6b5e
    6b5e:	43                   	inc    bx
    6b5f:	3a 5c 50             	cmp    bl,BYTE PTR [si+0x50]
    6b62:	4d                   	dec    bp
    6b63:	32 00                	xor    al,BYTE PTR [bx+si]
    6b65:	2e 00 2e 00 50       	add    BYTE PTR cs:0x5000,ch
    6b6a:	72 69                	jb     0x6bd5
    6b6c:	6e                   	outs   dx,BYTE PTR ds:[si]
    6b6d:	63 65 73             	arpl   WORD PTR [di+0x73],sp
    6b70:	73 20                	jae    0x6b92
    6b72:	4d                   	dec    bp
    6b73:	61                   	popa
    6b74:	6b 65 72 20          	imul   sp,WORD PTR [di+0x72],0x20
    6b78:	32 20                	xor    ah,BYTE PTR [bx+si]
    6b7a:	49                   	dec    cx
    6b7b:	6e                   	outs   dx,BYTE PTR ds:[si]
    6b7c:	73 74                	jae    0x6bf2
    6b7e:	61                   	popa
    6b7f:	6c                   	ins    BYTE PTR es:[di],dx
    6b80:	6c                   	ins    BYTE PTR es:[di],dx
    6b81:	20 50 72             	and    BYTE PTR [bx+si+0x72],dl
    6b84:	6f                   	outs   dx,WORD PTR ds:[si]
    6b85:	67 72 61             	addr32 jb 0x6be9
    6b88:	6d                   	ins    WORD PTR es:[di],dx
    6b89:	20 66 6f             	and    BYTE PTR [bp+0x6f],ah
    6b8c:	72 20                	jb     0x6bae
    6b8e:	44                   	inc    sp
    6b8f:	4f                   	dec    di
    6b90:	53                   	push   bx
    6b91:	20 43 44             	and    BYTE PTR [bp+di+0x44],al
    6b94:	2d 52 4f             	sub    ax,0x4f52
    6b97:	4d                   	dec    bp
    6b98:	00 c4                	add    ah,al
    6b9a:	c4                   	(bad)
    6b9b:	c4                   	(bad)
    6b9c:	c4                   	(bad)
    6b9d:	c4                   	(bad)
    6b9e:	c4                   	(bad)
    6b9f:	c4                   	(bad)
    6ba0:	c4                   	(bad)
    6ba1:	c4                   	(bad)
    6ba2:	c4                   	(bad)
    6ba3:	c4                   	(bad)
    6ba4:	c4                   	(bad)
    6ba5:	c4                   	(bad)
    6ba6:	c4                   	(bad)
    6ba7:	c4                   	(bad)
    6ba8:	c4                   	(bad)
    6ba9:	c4                   	(bad)
    6baa:	c4                   	(bad)
    6bab:	c4                   	(bad)
    6bac:	c4                   	(bad)
    6bad:	c4                   	(bad)
    6bae:	c4                   	(bad)
    6baf:	c4                   	(bad)
    6bb0:	c4                   	(bad)
    6bb1:	c4                   	(bad)
    6bb2:	c4                   	(bad)
    6bb3:	c4                   	(bad)
    6bb4:	c4                   	(bad)
    6bb5:	c4                   	(bad)
    6bb6:	c4                   	(bad)
    6bb7:	c4                   	(bad)
    6bb8:	c4                   	(bad)
    6bb9:	c4                   	(bad)
    6bba:	c4                   	(bad)
    6bbb:	c4                   	(bad)
    6bbc:	c4                   	(bad)
    6bbd:	c4                   	(bad)
    6bbe:	c4                   	(bad)
    6bbf:	c4                   	(bad)
    6bc0:	c4                   	(bad)
    6bc1:	c4                   	(bad)
    6bc2:	c4                   	(bad)
    6bc3:	c4                   	(bad)
    6bc4:	c4                   	(bad)
    6bc5:	c4                   	(bad)
    6bc6:	c4                   	(bad)
    6bc7:	c4 20                	les    sp,DWORD PTR [bx+si]
    6bc9:	43                   	inc    bx
    6bca:	6f                   	outs   dx,WORD PTR ds:[si]
    6bcb:	70 79                	jo     0x6c46
    6bcd:	72 69                	jb     0x6c38
    6bcf:	67 68 74 20          	addr32 push 0x2074
    6bd3:	28 43 29             	sub    BYTE PTR [bp+di+0x29],al
    6bd6:	20 31                	and    BYTE PTR [bx+di],dh
    6bd8:	39 39                	cmp    WORD PTR [bx+di],di
    6bda:	35 20 53             	xor    ax,0x5320
    6bdd:	6f                   	outs   dx,WORD PTR ds:[si]
    6bde:	66 74 45             	data32 je 0x6c26
    6be1:	67 67 20 c4          	addr32 addr32 and ah,al
    6be5:	c4                   	(bad)
    6be6:	c4                   	(bad)
    6be7:	c4                   	(bad)
    6be8:	c4 00                	les    ax,DWORD PTR [bx+si]
    6bea:	c4                   	(bad)
    6beb:	c4                   	(bad)
    6bec:	c4                   	(bad)
    6bed:	c4                   	(bad)
    6bee:	c4                   	(bad)
    6bef:	c4                   	(bad)
    6bf0:	c4                   	(bad)
    6bf1:	c4                   	(bad)
    6bf2:	c4                   	(bad)
    6bf3:	c4                   	(bad)
    6bf4:	c4                   	(bad)
    6bf5:	c4                   	(bad)
    6bf6:	c4                   	(bad)
    6bf7:	c4                   	(bad)
    6bf8:	c4                   	(bad)
    6bf9:	c4                   	(bad)
    6bfa:	c4                   	(bad)
    6bfb:	c4                   	(bad)
    6bfc:	c4                   	(bad)
    6bfd:	c4                   	(bad)
    6bfe:	c4                   	(bad)
    6bff:	c4                   	(bad)
    6c00:	c4                   	(bad)
    6c01:	c4                   	(bad)
    6c02:	c4                   	(bad)
    6c03:	c4                   	(bad)
    6c04:	c4                   	(bad)
    6c05:	c4                   	(bad)
    6c06:	c4                   	(bad)
    6c07:	c4                   	(bad)
    6c08:	c4                   	(bad)
    6c09:	c4                   	(bad)
    6c0a:	c4                   	(bad)
    6c0b:	c4                   	(bad)
    6c0c:	c4                   	(bad)
    6c0d:	c4                   	(bad)
    6c0e:	c4                   	(bad)
    6c0f:	c4                   	(bad)
    6c10:	c4                   	(bad)
    6c11:	c4                   	(bad)
    6c12:	c4                   	(bad)
    6c13:	c4                   	(bad)
    6c14:	c4 20                	les    sp,DWORD PTR [bx+si]
    6c16:	61                   	popa
    6c17:	75 74                	jne    0x6c8d
    6c19:	6f                   	outs   dx,WORD PTR ds:[si]
    6c1a:	6d                   	ins    WORD PTR es:[di],dx
    6c1b:	61                   	popa
    6c1c:	74 69                	je     0x6c87
    6c1e:	63 20                	arpl   WORD PTR [bx+si],sp
    6c20:	69 6e 73 74 61       	imul   bp,WORD PTR [bp+0x73],0x6174
    6c25:	6c                   	ins    BYTE PTR es:[di],dx
    6c26:	6c                   	ins    BYTE PTR es:[di],dx
    6c27:	61                   	popa
    6c28:	74 69                	je     0x6c93
    6c2a:	6f                   	outs   dx,WORD PTR ds:[si]
    6c2b:	6e                   	outs   dx,BYTE PTR ds:[si]
    6c2c:	20 70 72             	and    BYTE PTR [bx+si+0x72],dh
    6c2f:	6f                   	outs   dx,WORD PTR ds:[si]
    6c30:	67 72 61             	addr32 jb 0x6c94
    6c33:	6d                   	ins    WORD PTR es:[di],dx
    6c34:	20 c4                	and    ah,al
    6c36:	c4                   	(bad)
    6c37:	c4                   	(bad)
    6c38:	c4                   	(bad)
    6c39:	c4 00                	les    ax,DWORD PTR [bx+si]
    6c3b:	50                   	push   ax
    6c3c:	72 69                	jb     0x6ca7
    6c3e:	6e                   	outs   dx,BYTE PTR ds:[si]
    6c3f:	63 65 73             	arpl   WORD PTR [di+0x73],sp
    6c42:	73 20                	jae    0x6c64
    6c44:	4d                   	dec    bp
    6c45:	61                   	popa
    6c46:	6b 65 72 20          	imul   sp,WORD PTR [di+0x72],0x20
    6c4a:	32 20                	xor    ah,BYTE PTR [bx+si]
    6c4c:	69 73 20 61 6c       	imul   si,WORD PTR [bp+di+0x20],0x6c61
    6c51:	72 65                	jb     0x6cb8
    6c53:	61                   	popa
    6c54:	64 79 20             	fs jns 0x6c77
    6c57:	63 6f 6e             	arpl   WORD PTR [bx+0x6e],bp
    6c5a:	66 69 67 75 72 65 64 	imul   esp,DWORD PTR [bx+0x75],0x20646572
    6c61:	20 
    6c62:	74 6f                	je     0x6cd3
    6c64:	20 72 75             	and    BYTE PTR [bp+si+0x75],dh
    6c67:	6e                   	outs   dx,BYTE PTR ds:[si]
    6c68:	20 6f 66             	and    BYTE PTR [bx+0x66],ch
    6c6b:	66 20 6f 66          	data32 and BYTE PTR [bx+0x66],ch
    6c6f:	20 74 68             	and    BYTE PTR [si+0x68],dh
    6c72:	65 20 43 44          	and    BYTE PTR gs:[bp+di+0x44],al
    6c76:	2d 52 4f             	sub    ax,0x4f52
    6c79:	4d                   	dec    bp
    6c7a:	0d 0a 00             	or     ax,0xa
    6c7d:	64 72 69             	fs jb  0x6ce9
    6c80:	76 65                	jbe    0x6ce7
    6c82:	2e 0d 0a 0a          	cs or  ax,0xa0a
    6c86:	00 59 6f             	add    BYTE PTR [bx+di+0x6f],bl
    6c89:	75 20                	jne    0x6cab
    6c8b:	6d                   	ins    WORD PTR es:[di],dx
    6c8c:	61                   	popa
    6c8d:	79 20                	jns    0x6caf
    6c8f:	69 6e 73 74 61       	imul   bp,WORD PTR [bp+0x73],0x6174
    6c94:	6c                   	ins    BYTE PTR es:[di],dx
    6c95:	6c                   	ins    BYTE PTR es:[di],dx
    6c96:	20 74 68             	and    BYTE PTR [si+0x68],dh
    6c99:	65 20 67 61          	and    BYTE PTR gs:[bx+0x61],ah
    6c9d:	6d                   	ins    WORD PTR es:[di],dx
    6c9e:	65 20 63 6f          	and    BYTE PTR gs:[bp+di+0x6f],ah
    6ca2:	6d                   	ins    WORD PTR es:[di],dx
    6ca3:	70 6c                	jo     0x6d11
    6ca5:	65 74 65             	gs je  0x6d0d
    6ca8:	6c                   	ins    BYTE PTR es:[di],dx
    6ca9:	79 20                	jns    0x6ccb
    6cab:	6f                   	outs   dx,WORD PTR ds:[si]
    6cac:	6e                   	outs   dx,BYTE PTR ds:[si]
    6cad:	20 79 6f             	and    BYTE PTR [bx+di+0x6f],bh
    6cb0:	75 72                	jne    0x6d24
    6cb2:	20 68 61             	and    BYTE PTR [bx+si+0x61],ch
    6cb5:	72 64                	jb     0x6d1b
    6cb7:	20 64 69             	and    BYTE PTR [si+0x69],ah
    6cba:	73 6b                	jae    0x6d27
    6cbc:	20 66 6f             	and    BYTE PTR [bp+0x6f],ah
    6cbf:	72 20                	jb     0x6ce1
    6cc1:	74 68                	je     0x6d2b
    6cc3:	65 0d 0a 00          	gs or  ax,0xa
    6cc7:	66 61                	popad
    6cc9:	73 74                	jae    0x6d3f
    6ccb:	65 73 74             	gs jae 0x6d42
    6cce:	20 6f 70             	and    BYTE PTR [bx+0x70],ch
    6cd1:	65 72 61             	gs jb  0x6d35
    6cd4:	74 69                	je     0x6d3f
    6cd6:	6f                   	outs   dx,WORD PTR ds:[si]
    6cd7:	6e                   	outs   dx,BYTE PTR ds:[si]
    6cd8:	2c 20                	sub    al,0x20
    6cda:	6f                   	outs   dx,WORD PTR ds:[si]
    6cdb:	72 20                	jb     0x6cfd
    6cdd:	79 6f                	jns    0x6d4e
    6cdf:	75 20                	jne    0x6d01
    6ce1:	6d                   	ins    WORD PTR es:[di],dx
    6ce2:	61                   	popa
    6ce3:	79 20                	jns    0x6d05
    6ce5:	63 68 61             	arpl   WORD PTR [bx+si+0x61],bp
    6ce8:	6e                   	outs   dx,BYTE PTR ds:[si]
    6ce9:	67 65 20 74 68 65    	and    BYTE PTR gs:[eax+ebp*2+0x65],dh
    6cef:	20 63 6f             	and    BYTE PTR [bp+di+0x6f],ah
    6cf2:	6e                   	outs   dx,BYTE PTR ds:[si]
    6cf3:	66 69 67 75 72 61 74 	imul   esp,DWORD PTR [bx+0x75],0x69746172
    6cfa:	69 
    6cfb:	6f                   	outs   dx,WORD PTR ds:[si]
    6cfc:	6e                   	outs   dx,BYTE PTR ds:[si]
    6cfd:	0d 0a 00             	or     ax,0xa
    6d00:	64 61                	fs popa
    6d02:	74 61                	je     0x6d65
    6d04:	20 6f 6e             	and    BYTE PTR [bx+0x6e],ch
    6d07:	6c                   	ins    BYTE PTR es:[di],dx
    6d08:	79 20                	jns    0x6d2a
    6d0a:	61                   	popa
    6d0b:	6e                   	outs   dx,BYTE PTR ds:[si]
    6d0c:	64 20 63 6f          	and    BYTE PTR fs:[bp+di+0x6f],ah
    6d10:	6e                   	outs   dx,BYTE PTR ds:[si]
    6d11:	74 69                	je     0x6d7c
    6d13:	6e                   	outs   dx,BYTE PTR ds:[si]
    6d14:	75 65                	jne    0x6d7b
    6d16:	20 74 6f             	and    BYTE PTR [si+0x6f],dh
    6d19:	20 72 75             	and    BYTE PTR [bp+si+0x75],dh
    6d1c:	6e                   	outs   dx,BYTE PTR ds:[si]
    6d1d:	20 74 68             	and    BYTE PTR [si+0x68],dh
    6d20:	65 20 67 61          	and    BYTE PTR gs:[bx+0x61],ah
    6d24:	6d                   	ins    WORD PTR es:[di],dx
    6d25:	65 20 6f 66          	and    BYTE PTR gs:[bx+0x66],ch
    6d29:	66 20 6f 66          	data32 and BYTE PTR [bx+0x66],ch
    6d2d:	20 74 68             	and    BYTE PTR [si+0x68],dh
    6d30:	65 20 43 44          	and    BYTE PTR gs:[bp+di+0x44],al
    6d34:	2d 52 4f             	sub    ax,0x4f52
    6d37:	4d                   	dec    bp
    6d38:	2e 0d 0a 00          	cs or  ax,0xa
    6d3c:	50                   	push   ax
    6d3d:	72 69                	jb     0x6da8
    6d3f:	6e                   	outs   dx,BYTE PTR ds:[si]
    6d40:	63 65 73             	arpl   WORD PTR [di+0x73],sp
    6d43:	73 20                	jae    0x6d65
    6d45:	4d                   	dec    bp
    6d46:	61                   	popa
    6d47:	6b 65 72 20          	imul   sp,WORD PTR [di+0x72],0x20
    6d4b:	32 20                	xor    ah,BYTE PTR [bx+si]
    6d4d:	69 73 20 61 6c       	imul   si,WORD PTR [bp+di+0x20],0x6c61
    6d52:	72 65                	jb     0x6db9
    6d54:	61                   	popa
    6d55:	64 79 20             	fs jns 0x6d78
    6d58:	63 6f 6e             	arpl   WORD PTR [bx+0x6e],bp
    6d5b:	66 69 67 75 72 65 64 	imul   esp,DWORD PTR [bx+0x75],0x20646572
    6d62:	20 
    6d63:	74 6f                	je     0x6dd4
    6d65:	20 72 75             	and    BYTE PTR [bp+si+0x75],dh
    6d68:	6e                   	outs   dx,BYTE PTR ds:[si]
    6d69:	20 6f 66             	and    BYTE PTR [bx+0x66],ch
    6d6c:	66 20 6f 66          	data32 and BYTE PTR [bx+0x66],ch
    6d70:	20 74 68             	and    BYTE PTR [si+0x68],dh
    6d73:	65 20 48 61          	and    BYTE PTR gs:[bx+si+0x61],cl
    6d77:	72 64                	jb     0x6ddd
    6d79:	2d 64 69             	sub    ax,0x6964
    6d7c:	73 6b                	jae    0x6de9
    6d7e:	0d 0a 00             	or     ax,0xa
    6d81:	64 72 69             	fs jb  0x6ded
    6d84:	76 65                	jbe    0x6deb
    6d86:	2e 0d 0a 0a          	cs or  ax,0xa0a
    6d8a:	00 59 6f             	add    BYTE PTR [bx+di+0x6f],bl
    6d8d:	75 20                	jne    0x6daf
    6d8f:	6d                   	ins    WORD PTR es:[di],dx
    6d90:	61                   	popa
    6d91:	79 20                	jns    0x6db3
    6d93:	63 68 61             	arpl   WORD PTR [bx+si+0x61],bp
    6d96:	6e                   	outs   dx,BYTE PTR ds:[si]
    6d97:	67 65 20 74 68 65    	and    BYTE PTR gs:[eax+ebp*2+0x65],dh
    6d9d:	20 63 6f             	and    BYTE PTR [bp+di+0x6f],ah
    6da0:	6e                   	outs   dx,BYTE PTR ds:[si]
    6da1:	66 69 67 75 72 61 74 	imul   esp,DWORD PTR [bx+0x75],0x69746172
    6da8:	69 
    6da9:	6f                   	outs   dx,WORD PTR ds:[si]
    6daa:	6e                   	outs   dx,BYTE PTR ds:[si]
    6dab:	20 64 61             	and    BYTE PTR [si+0x61],ah
    6dae:	74 61                	je     0x6e11
    6db0:	20 6f 72             	and    BYTE PTR [bx+0x72],ch
    6db3:	20 71 75             	and    BYTE PTR [bx+di+0x75],dh
    6db6:	69 74 2e 0d 0a       	imul   si,WORD PTR [si+0x2e],0xa0d
    6dbb:	00 54 68             	add    BYTE PTR [si+0x68],dl
    6dbe:	69 73 20 70 72       	imul   si,WORD PTR [bp+di+0x20],0x7270
    6dc3:	6f                   	outs   dx,WORD PTR ds:[si]
    6dc4:	67 72 61             	addr32 jb 0x6e28
    6dc7:	6d                   	ins    WORD PTR es:[di],dx
    6dc8:	20 77 69             	and    BYTE PTR [bx+0x69],dh
    6dcb:	6c                   	ins    BYTE PTR es:[di],dx
    6dcc:	6c                   	ins    BYTE PTR es:[di],dx
    6dcd:	20 73 65             	and    BYTE PTR [bp+di+0x65],dh
    6dd0:	74 20                	je     0x6df2
    6dd2:	75 70                	jne    0x6e44
    6dd4:	20 50 72             	and    BYTE PTR [bx+si+0x72],dl
    6dd7:	69 6e 63 65 73       	imul   bp,WORD PTR [bp+0x63],0x7365
    6ddc:	73 20                	jae    0x6dfe
    6dde:	4d                   	dec    bp
    6ddf:	61                   	popa
    6de0:	6b 65 72 20          	imul   sp,WORD PTR [di+0x72],0x20
    6de4:	32 20                	xor    ah,BYTE PTR [bx+si]
    6de6:	77 69                	ja     0x6e51
    6de8:	74 68                	je     0x6e52
    6dea:	20 74 68             	and    BYTE PTR [si+0x68],dh
    6ded:	65 20 70 72          	and    BYTE PTR gs:[bx+si+0x72],dh
    6df1:	6f                   	outs   dx,WORD PTR ds:[si]
    6df2:	70 65                	jo     0x6e59
    6df4:	72 0d                	jb     0x6e03
    6df6:	0a 00                	or     al,BYTE PTR [bx+si]
    6df8:	64 69 72 65 63 74    	imul   si,WORD PTR fs:[bp+si+0x65],0x7463
    6dfe:	6f                   	outs   dx,WORD PTR ds:[si]
    6dff:	72 69                	jb     0x6e6a
    6e01:	65 73 20             	gs jae 0x6e24
    6e04:	61                   	popa
    6e05:	6e                   	outs   dx,BYTE PTR ds:[si]
    6e06:	64 20 66 69          	and    BYTE PTR fs:[bp+0x69],ah
    6e0a:	6c                   	ins    BYTE PTR es:[di],dx
    6e0b:	65 73 20             	gs jae 0x6e2e
    6e0e:	74 6f                	je     0x6e7f
    6e10:	20 72 75             	and    BYTE PTR [bp+si+0x75],dh
    6e13:	6e                   	outs   dx,BYTE PTR ds:[si]
    6e14:	20 6f 6e             	and    BYTE PTR [bx+0x6e],ch
    6e17:	20 79 6f             	and    BYTE PTR [bx+di+0x6f],bh
    6e1a:	75 72                	jne    0x6e8e
    6e1c:	20 6d 61             	and    BYTE PTR [di+0x61],ch
    6e1f:	63 68 69             	arpl   WORD PTR [bx+si+0x69],bp
    6e22:	6e                   	outs   dx,BYTE PTR ds:[si]
    6e23:	65 2e 0d 0a 0a       	gs cs or ax,0xa0a
    6e28:	00 59 6f             	add    BYTE PTR [bx+di+0x6f],bl
    6e2b:	75 20                	jne    0x6e4d
    6e2d:	6d                   	ins    WORD PTR es:[di],dx
    6e2e:	61                   	popa
    6e2f:	79 20                	jns    0x6e51
    6e31:	69 6e 73 74 61       	imul   bp,WORD PTR [bp+0x73],0x6174
    6e36:	6c                   	ins    BYTE PTR es:[di],dx
    6e37:	6c                   	ins    BYTE PTR es:[di],dx
    6e38:	20 74 68             	and    BYTE PTR [si+0x68],dh
    6e3b:	65 20 67 61          	and    BYTE PTR gs:[bx+0x61],ah
    6e3f:	6d                   	ins    WORD PTR es:[di],dx
    6e40:	65 20 63 6f          	and    BYTE PTR gs:[bp+di+0x6f],ah
    6e44:	6d                   	ins    WORD PTR es:[di],dx
    6e45:	70 6c                	jo     0x6eb3
    6e47:	65 74 65             	gs je  0x6eaf
    6e4a:	6c                   	ins    BYTE PTR es:[di],dx
    6e4b:	79 20                	jns    0x6e6d
    6e4d:	6f                   	outs   dx,WORD PTR ds:[si]
    6e4e:	6e                   	outs   dx,BYTE PTR ds:[si]
    6e4f:	20 79 6f             	and    BYTE PTR [bx+di+0x6f],bh
    6e52:	75 72                	jne    0x6ec6
    6e54:	20 68 61             	and    BYTE PTR [bx+si+0x61],ch
    6e57:	72 64                	jb     0x6ebd
    6e59:	20 64 69             	and    BYTE PTR [si+0x69],ah
    6e5c:	73 6b                	jae    0x6ec9
    6e5e:	20 66 6f             	and    BYTE PTR [bp+0x6f],ah
    6e61:	72 20                	jb     0x6e83
    6e63:	74 68                	je     0x6ecd
    6e65:	65 0d 0a 00          	gs or  ax,0xa
    6e69:	66 61                	popad
    6e6b:	73 74                	jae    0x6ee1
    6e6d:	65 73 74             	gs jae 0x6ee4
    6e70:	20 6f 70             	and    BYTE PTR [bx+0x70],ch
    6e73:	65 72 61             	gs jb  0x6ed7
    6e76:	74 69                	je     0x6ee1
    6e78:	6f                   	outs   dx,WORD PTR ds:[si]
    6e79:	6e                   	outs   dx,BYTE PTR ds:[si]
    6e7a:	2c 20                	sub    al,0x20
    6e7c:	6f                   	outs   dx,WORD PTR ds:[si]
    6e7d:	72 20                	jb     0x6e9f
    6e7f:	79 6f                	jns    0x6ef0
    6e81:	75 20                	jne    0x6ea3
    6e83:	6d                   	ins    WORD PTR es:[di],dx
    6e84:	61                   	popa
    6e85:	79 20                	jns    0x6ea7
    6e87:	69 6e 73 74 61       	imul   bp,WORD PTR [bp+0x73],0x6174
    6e8c:	6c                   	ins    BYTE PTR es:[di],dx
    6e8d:	6c                   	ins    BYTE PTR es:[di],dx
    6e8e:	20 6f 6e             	and    BYTE PTR [bx+0x6e],ch
    6e91:	6c                   	ins    BYTE PTR es:[di],dx
    6e92:	79 20                	jns    0x6eb4
    6e94:	74 68                	je     0x6efe
    6e96:	65 20 6d 69          	and    BYTE PTR gs:[di+0x69],ch
    6e9a:	6e                   	outs   dx,BYTE PTR ds:[si]
    6e9b:	69 6d 61 6c 20       	imul   bp,WORD PTR [di+0x61],0x206c
    6ea0:	64 61                	fs popa
    6ea2:	74 61                	je     0x6f05
    6ea4:	20 6f 6e             	and    BYTE PTR [bx+0x6e],ch
    6ea7:	20 74 68             	and    BYTE PTR [si+0x68],dh
    6eaa:	65 0d 0a 00          	gs or  ax,0xa
    6eae:	68 61 72             	push   0x7261
    6eb1:	64 20 64 69          	and    BYTE PTR fs:[si+0x69],ah
    6eb5:	73 6b                	jae    0x6f22
    6eb7:	20 61 6e             	and    BYTE PTR [bx+di+0x6e],ah
    6eba:	64 20 72 75          	and    BYTE PTR fs:[bp+si+0x75],dh
    6ebe:	6e                   	outs   dx,BYTE PTR ds:[si]
    6ebf:	20 74 68             	and    BYTE PTR [si+0x68],dh
    6ec2:	65 20 67 61          	and    BYTE PTR gs:[bx+0x61],ah
    6ec6:	6d                   	ins    WORD PTR es:[di],dx
    6ec7:	65 20 66 72          	and    BYTE PTR gs:[bp+0x72],ah
    6ecb:	6f                   	outs   dx,WORD PTR ds:[si]
    6ecc:	6d                   	ins    WORD PTR es:[di],dx
    6ecd:	20 74 68             	and    BYTE PTR [si+0x68],dh
    6ed0:	65 20 43 44          	and    BYTE PTR gs:[bp+di+0x44],al
    6ed4:	2d 52 4f             	sub    ax,0x4f52
    6ed7:	4d                   	dec    bp
    6ed8:	2e 0d 0a 00          	cs or  ax,0xa
    6edc:	49                   	dec    cx
    6edd:	6e                   	outs   dx,BYTE PTR ds:[si]
    6ede:	73 74                	jae    0x6f54
    6ee0:	61                   	popa
    6ee1:	6c                   	ins    BYTE PTR es:[di],dx
    6ee2:	6c                   	ins    BYTE PTR es:[di],dx
    6ee3:	61                   	popa
    6ee4:	74 69                	je     0x6f4f
    6ee6:	6f                   	outs   dx,WORD PTR ds:[si]
    6ee7:	6e                   	outs   dx,BYTE PTR ds:[si]
    6ee8:	20 61 6e             	and    BYTE PTR [bx+di+0x6e],ah
    6eeb:	64 20 73 65          	and    BYTE PTR fs:[bp+di+0x65],dh
    6eef:	74 75                	je     0x6f66
    6ef1:	70 20                	jo     0x6f13
    6ef3:	61                   	popa
    6ef4:	62 6f 72             	bound  bp,DWORD PTR [bx+0x72]
    6ef7:	74 65                	je     0x6f5e
    6ef9:	64 2e 0d 0a 00       	fs cs or ax,0xa
    6efe:	54                   	push   sp
    6eff:	68 65 20             	push   0x2065
    6f02:	49                   	dec    cx
    6f03:	4e                   	dec    si
    6f04:	53                   	push   bx
    6f05:	54                   	push   sp
    6f06:	41                   	inc    cx
    6f07:	4c                   	dec    sp
    6f08:	4c                   	dec    sp
    6f09:	20 70 72             	and    BYTE PTR [bx+si+0x72],dh
    6f0c:	6f                   	outs   dx,WORD PTR ds:[si]
    6f0d:	67 72 61             	addr32 jb 0x6f71
    6f10:	6d                   	ins    WORD PTR es:[di],dx
    6f11:	20 77 69             	and    BYTE PTR [bx+0x69],dh
    6f14:	6c                   	ins    BYTE PTR es:[di],dx
    6f15:	6c                   	ins    BYTE PTR es:[di],dx
    6f16:	20 6e 6f             	and    BYTE PTR [bp+0x6f],ch
    6f19:	77 20                	ja     0x6f3b
    6f1b:	63 6f 70             	arpl   WORD PTR [bx+0x70],bp
    6f1e:	79 20                	jns    0x6f40
    6f20:	74 68                	je     0x6f8a
    6f22:	65 20 67 61          	and    BYTE PTR gs:[bx+0x61],ah
    6f26:	6d                   	ins    WORD PTR es:[di],dx
    6f27:	65 20 66 69          	and    BYTE PTR gs:[bp+0x69],ah
    6f2b:	6c                   	ins    BYTE PTR es:[di],dx
    6f2c:	65 73 20             	gs jae 0x6f4f
    6f2f:	6f                   	outs   dx,WORD PTR ds:[si]
    6f30:	6e                   	outs   dx,BYTE PTR ds:[si]
    6f31:	74 6f                	je     0x6fa2
    6f33:	20 79 6f             	and    BYTE PTR [bx+di+0x6f],bh
    6f36:	75 72                	jne    0x6faa
    6f38:	20 68 61             	and    BYTE PTR [bx+si+0x61],ch
    6f3b:	72 64                	jb     0x6fa1
    6f3d:	20 64 69             	and    BYTE PTR [si+0x69],ah
    6f40:	73 6b                	jae    0x6fad
    6f42:	2e 0d 0a 0a          	cs or  ax,0xa0a
    6f46:	0a 00                	or     al,BYTE PTR [bx+si]
    6f48:	45                   	inc    bp
    6f49:	6e                   	outs   dx,BYTE PTR ds:[si]
    6f4a:	74 65                	je     0x6fb1
    6f4c:	72 20                	jb     0x6f6e
    6f4e:	74 68                	je     0x6fb8
    6f50:	65 20 6e 61          	and    BYTE PTR gs:[bp+0x61],ch
    6f54:	6d                   	ins    WORD PTR es:[di],dx
    6f55:	65 20 6f 66          	and    BYTE PTR gs:[bx+0x66],ch
    6f59:	20 74 68             	and    BYTE PTR [si+0x68],dh
    6f5c:	65 20 64 65          	and    BYTE PTR gs:[si+0x65],ah
    6f60:	73 74                	jae    0x6fd6
    6f62:	69 6e 61 74 69       	imul   bp,WORD PTR [bp+0x61],0x6974
    6f67:	6f                   	outs   dx,WORD PTR ds:[si]
    6f68:	6e                   	outs   dx,BYTE PTR ds:[si]
    6f69:	20 64 69             	and    BYTE PTR [si+0x69],ah
    6f6c:	72 65                	jb     0x6fd3
    6f6e:	63 74 6f             	arpl   WORD PTR [si+0x6f],si
    6f71:	72 79                	jb     0x6fec
    6f73:	3a 0d                	cmp    cl,BYTE PTR [di]
    6f75:	0a 0a                	or     cl,BYTE PTR [bp+si]
    6f77:	0a 0a                	or     cl,BYTE PTR [bp+si]
    6f79:	00 45 6e             	add    BYTE PTR [di+0x6e],al
    6f7c:	74 65                	je     0x6fe3
    6f7e:	72 20                	jb     0x6fa0
    6f80:	74 68                	je     0x6fea
    6f82:	65 20 6c 65          	and    BYTE PTR gs:[si+0x65],ch
    6f86:	74 74                	je     0x6ffc
    6f88:	65 72 20             	gs jb  0x6fab
    6f8b:	6f                   	outs   dx,WORD PTR ds:[si]
    6f8c:	66 20 74 68          	data32 and BYTE PTR [si+0x68],dh
    6f90:	65 20 43 44          	and    BYTE PTR gs:[bp+di+0x44],al
    6f94:	2d 52 4f             	sub    ax,0x4f52
    6f97:	4d                   	dec    bp
    6f98:	20 64 72             	and    BYTE PTR [si+0x72],ah
    6f9b:	69 76 65 20 74       	imul   si,WORD PTR [bp+0x65],0x7420
    6fa0:	6f                   	outs   dx,WORD PTR ds:[si]
    6fa1:	20 69 6e             	and    BYTE PTR [bx+di+0x6e],ch
    6fa4:	73 74                	jae    0x701a
    6fa6:	61                   	popa
    6fa7:	6c                   	ins    BYTE PTR es:[di],dx
    6fa8:	6c                   	ins    BYTE PTR es:[di],dx
    6fa9:	20 66 72             	and    BYTE PTR [bp+0x72],ah
    6fac:	6f                   	outs   dx,WORD PTR ds:[si]
    6fad:	6d                   	ins    WORD PTR es:[di],dx
    6fae:	3a 0d                	cmp    cl,BYTE PTR [di]
    6fb0:	0a 0a                	or     cl,BYTE PTR [bp+si]
    6fb2:	0a 0a                	or     cl,BYTE PTR [bp+si]
    6fb4:	00 54 6f             	add    BYTE PTR [si+0x6f],dl
    6fb7:	20 69 6e             	and    BYTE PTR [bx+di+0x6e],ch
    6fba:	73 74                	jae    0x7030
    6fbc:	61                   	popa
    6fbd:	6c                   	ins    BYTE PTR es:[di],dx
    6fbe:	6c                   	ins    BYTE PTR es:[di],dx
    6fbf:	20 75 73             	and    BYTE PTR [di+0x73],dh
    6fc2:	69 6e 67 20 74       	imul   bp,WORD PTR [bp+0x67],0x7420
    6fc7:	68 65 73             	push   0x7365
    6fca:	65 20 73 65          	and    BYTE PTR gs:[bp+di+0x65],dh
    6fce:	74 74                	je     0x7044
    6fd0:	69 6e 67 73 2c       	imul   bp,WORD PTR [bp+0x67],0x2c73
    6fd5:	20 70 72             	and    BYTE PTR [bx+si+0x72],dh
    6fd8:	65 73 73             	gs jae 0x704e
    6fdb:	20 46 31             	and    BYTE PTR [bp+0x31],al
    6fde:	30 2e 0d 0a          	xor    BYTE PTR ds:0xa0d,ch
    6fe2:	00 54 6f             	add    BYTE PTR [si+0x6f],dl
    6fe5:	20 73 65             	and    BYTE PTR [bp+di+0x65],dh
    6fe8:	6c                   	ins    BYTE PTR es:[di],dx
    6fe9:	65 63 74 20          	arpl   WORD PTR gs:[si+0x20],si
    6fed:	74 68                	je     0x7057
    6fef:	65 20 73 65          	and    BYTE PTR gs:[bp+di+0x65],dh
    6ff3:	74 74                	je     0x7069
    6ff5:	69 6e 67 20 74       	imul   bp,WORD PTR [bp+0x67],0x7420
    6ffa:	6f                   	outs   dx,WORD PTR ds:[si]
    6ffb:	20 63 68             	and    BYTE PTR [bp+di+0x68],ah
    6ffe:	61                   	popa
    6fff:	6e                   	outs   dx,BYTE PTR ds:[si]
    7000:	67 65 2c 20          	addr32 gs sub al,0x20
    7004:	75 73                	jne    0x7079
    7006:	65 20 74 68          	and    BYTE PTR gs:[si+0x68],dh
    700a:	65 20 75 70          	and    BYTE PTR gs:[di+0x70],dh
    700e:	20 61 6e             	and    BYTE PTR [bx+di+0x6e],ah
    7011:	64 20 64 6f          	and    BYTE PTR fs:[si+0x6f],ah
    7015:	77 6e                	ja     0x7085
    7017:	20 61 72             	and    BYTE PTR [bx+di+0x72],ah
    701a:	72 6f                	jb     0x708b
    701c:	77 73                	ja     0x7091
    701e:	0d 0a 00             	or     ax,0xa
    7021:	54                   	push   sp
    7022:	6f                   	outs   dx,WORD PTR ds:[si]
    7023:	20 71 75             	and    BYTE PTR [bx+di+0x75],dh
    7026:	69 74 20 77 69       	imul   si,WORD PTR [si+0x20],0x6977
    702b:	74 68                	je     0x7095
    702d:	6f                   	outs   dx,WORD PTR ds:[si]
    702e:	75 74                	jne    0x70a4
    7030:	20 69 6e             	and    BYTE PTR [bx+di+0x6e],ch
    7033:	73 74                	jae    0x70a9
    7035:	61                   	popa
    7036:	6c                   	ins    BYTE PTR es:[di],dx
    7037:	6c                   	ins    BYTE PTR es:[di],dx
    7038:	69 6e 67 2c 20       	imul   bp,WORD PTR [bp+0x67],0x202c
    703d:	70 72                	jo     0x70b1
    703f:	65 73 73             	gs jae 0x70b5
    7042:	20 46 33             	and    BYTE PTR [bp+0x33],al
    7045:	2e 0d 0a 00          	cs or  ax,0xa
    7049:	25 63 3a             	and    ax,0x3a63
    704c:	20 00                	and    BYTE PTR [bx+si],al
    704e:	43                   	inc    bx
    704f:	6f                   	outs   dx,WORD PTR ds:[si]
    7050:	70 79                	jo     0x70cb
    7052:	69 6e 67 20 69       	imul   bp,WORD PTR [bp+0x67],0x6920
    7057:	6e                   	outs   dx,BYTE PTR ds:[si]
    7058:	66 6f                	outs   dx,DWORD PTR ds:[si]
    705a:	72 6d                	jb     0x70c9
    705c:	61                   	popa
    705d:	74 69                	je     0x70c8
    705f:	6f                   	outs   dx,WORD PTR ds:[si]
    7060:	6e                   	outs   dx,BYTE PTR ds:[si]
    7061:	20 66 72             	and    BYTE PTR [bp+0x72],ah
    7064:	6f                   	outs   dx,WORD PTR ds:[si]
    7065:	6d                   	ins    WORD PTR es:[di],dx
    7066:	20 43 44             	and    BYTE PTR [bp+di+0x44],al
    7069:	2d 52 4f             	sub    ax,0x4f52
    706c:	4d                   	dec    bp
    706d:	20 74 6f             	and    BYTE PTR [si+0x6f],dh
    7070:	20 79 6f             	and    BYTE PTR [bx+di+0x6f],bh
    7073:	75 72                	jne    0x70e7
    7075:	20 68 61             	and    BYTE PTR [bx+si+0x61],ch
    7078:	72 64                	jb     0x70de
    707a:	2d 64 69             	sub    ax,0x6964
    707d:	73 6b                	jae    0x70ea
    707f:	2e 0d 0a 0a          	cs or  ax,0xa0a
    7083:	00 43 44             	add    BYTE PTR [bp+di+0x44],al
    7086:	2d 52 4f             	sub    ax,0x4f52
    7089:	4d                   	dec    bp
    708a:	20 64 72             	and    BYTE PTR [si+0x72],ah
    708d:	69 76 65 20 69       	imul   si,WORD PTR [bp+0x65],0x6920
    7092:	73 20                	jae    0x70b4
    7094:	25 63 3a             	and    ax,0x3a63
    7097:	20 2e 0d 0a          	and    BYTE PTR ds:0xa0d,ch
    709b:	00 48 61             	add    BYTE PTR [bx+si+0x61],cl
    709e:	72 64                	jb     0x7104
    70a0:	2d 64 69             	sub    ax,0x6964
    70a3:	73 6b                	jae    0x7110
    70a5:	20 70 61             	and    BYTE PTR [bx+si+0x61],dh
    70a8:	74 68                	je     0x7112
    70aa:	20 69 73             	and    BYTE PTR [bx+di+0x73],ch
    70ad:	20 25                	and    BYTE PTR [di],ah
    70af:	73 20                	jae    0x70d1
    70b1:	2e 0d 0a 0a          	cs or  ax,0xa0a
    70b5:	00 25                	add    BYTE PTR [di],ah
    70b7:	63 3a                	arpl   WORD PTR [bp+si],di
    70b9:	5c                   	pop    sp
    70ba:	2a 2e 2a 00          	sub    ch,BYTE PTR ds:0x2a
    70be:	25 63 3a             	and    ax,0x3a63
    70c1:	5c                   	pop    sp
    70c2:	25 73 00             	and    ax,0x73
    70c5:	25 73 5c             	and    ax,0x5c73
    70c8:	25 73 00             	and    ax,0x73
    70cb:	20 20                	and    BYTE PTR [bx+si],ah
    70cd:	43                   	inc    bx
    70ce:	6f                   	outs   dx,WORD PTR ds:[si]
    70cf:	70 69                	jo     0x713a
    70d1:	65 64 20 25          	gs and BYTE PTR fs:[di],ah
    70d5:	64 20 66 69          	and    BYTE PTR fs:[bp+0x69],ah
    70d9:	6c                   	ins    BYTE PTR es:[di],dx
    70da:	65 73 20             	gs jae 0x70fd
    70dd:	6f                   	outs   dx,WORD PTR ds:[si]
    70de:	66 20 25             	data32 and BYTE PTR [di],ah
    70e1:	64 2e 20 25          	fs and BYTE PTR cs:[di],ah
    70e5:	25 25 64             	and    ax,0x6425
    70e8:	20 64 6f             	and    BYTE PTR [si+0x6f],ah
    70eb:	6e                   	outs   dx,BYTE PTR ds:[si]
    70ec:	65 2e 20 20          	gs and BYTE PTR cs:[bx+si],ah
    70f0:	20 20                	and    BYTE PTR [bx+si],ah
    70f2:	20 0d                	and    BYTE PTR [di],cl
    70f4:	0a 00                	or     al,BYTE PTR [bx+si]
    70f6:	20 20                	and    BYTE PTR [bx+si],ah
    70f8:	43                   	inc    bx
    70f9:	6f                   	outs   dx,WORD PTR ds:[si]
    70fa:	70 79                	jo     0x7175
    70fc:	69 6e 67 20 66       	imul   bp,WORD PTR [bp+0x67],0x6620
    7101:	69 6c 65 20 25       	imul   bp,WORD PTR [si+0x65],0x2520
    7106:	73 2c                	jae    0x7134
    7108:	20 73 69             	and    BYTE PTR [bp+di+0x69],dh
    710b:	7a 65                	jp     0x7172
    710d:	20 25                	and    BYTE PTR [di],ah
    710f:	6c                   	ins    BYTE PTR es:[di],dx
    7110:	64 20 2e 20 20       	and    BYTE PTR fs:0x2020,ch
    7115:	20 20                	and    BYTE PTR [bx+si],ah
    7117:	20 20                	and    BYTE PTR [bx+si],ah
    7119:	20 20                	and    BYTE PTR [bx+si],ah
    711b:	20 20                	and    BYTE PTR [bx+si],ah
    711d:	20 0d                	and    BYTE PTR [di],cl
    711f:	0a 0a                	or     cl,BYTE PTR [bp+si]
    7121:	00 20                	add    BYTE PTR [bx+si],ah
    7123:	20 45 52             	and    BYTE PTR [di+0x52],al
    7126:	52                   	push   dx
    7127:	4f                   	dec    di
    7128:	52                   	push   dx
    7129:	20 63 6f             	and    BYTE PTR [bp+di+0x6f],ah
    712c:	70 79                	jo     0x71a7
    712e:	69 6e 67 20 66       	imul   bp,WORD PTR [bp+0x67],0x6620
    7133:	69 6c 65 21 20       	imul   bp,WORD PTR [si+0x65],0x2021
    7138:	28 69 6e             	sub    BYTE PTR [bx+di+0x6e],ch
    713b:	74 65                	je     0x71a2
    713d:	72 6e                	jb     0x71ad
    713f:	61                   	popa
    7140:	6c                   	ins    BYTE PTR es:[di],dx
    7141:	20 65 72             	and    BYTE PTR [di+0x72],ah
    7144:	72 6f                	jb     0x71b5
    7146:	72 20                	jb     0x7168
    7148:	25 64 29             	and    ax,0x2964
    714b:	0d 0a 00             	or     ax,0xa
    714e:	0d 0a 0a             	or     ax,0xa0a
    7151:	0a 20                	or     ah,BYTE PTR [bx+si]
    7153:	49                   	dec    cx
    7154:	6e                   	outs   dx,BYTE PTR ds:[si]
    7155:	73 74                	jae    0x71cb
    7157:	61                   	popa
    7158:	6c                   	ins    BYTE PTR es:[di],dx
    7159:	6c                   	ins    BYTE PTR es:[di],dx
    715a:	61                   	popa
    715b:	74 69                	je     0x71c6
    715d:	6f                   	outs   dx,WORD PTR ds:[si]
    715e:	6e                   	outs   dx,BYTE PTR ds:[si]
    715f:	20 63 6f             	and    BYTE PTR [bp+di+0x6f],ah
    7162:	6d                   	ins    WORD PTR es:[di],dx
    7163:	70 6c                	jo     0x71d1
    7165:	65 74 65             	gs je  0x71cd
    7168:	64 0d 0a 0a          	fs or  ax,0xa0a
    716c:	00 57 41             	add    BYTE PTR [bx+0x41],dl
    716f:	52                   	push   dx
    7170:	4e                   	dec    si
    7171:	49                   	dec    cx
    7172:	4e                   	dec    si
    7173:	47                   	inc    di
    7174:	21 20                	and    WORD PTR [bx+si],sp
    7176:	25 64 20             	and    ax,0x2064
    7179:	65 72 72             	gs jb  0x71ee
    717c:	6f                   	outs   dx,WORD PTR ds:[si]
    717d:	72 73                	jb     0x71f2
    717f:	20 68 61             	and    BYTE PTR [bx+si+0x61],ch
    7182:	76 65                	jbe    0x71e9
    7184:	20 6f 63             	and    BYTE PTR [bx+0x63],ch
    7187:	63 75 72             	arpl   WORD PTR [di+0x72],si
    718a:	72 65                	jb     0x71f1
    718c:	64 20 64 75          	and    BYTE PTR fs:[si+0x75],ah
    7190:	72 69                	jb     0x71fb
    7192:	6e                   	outs   dx,BYTE PTR ds:[si]
    7193:	67 20 69 6e          	and    BYTE PTR [ecx+0x6e],ch
    7197:	73 74                	jae    0x720d
    7199:	61                   	popa
    719a:	6c                   	ins    BYTE PTR es:[di],dx
    719b:	6c                   	ins    BYTE PTR es:[di],dx
    719c:	61                   	popa
    719d:	74 69                	je     0x7208
    719f:	6f                   	outs   dx,WORD PTR ds:[si]
    71a0:	6e                   	outs   dx,BYTE PTR ds:[si]
    71a1:	21 0d                	and    WORD PTR [di],cx
    71a3:	0a 00                	or     al,BYTE PTR [bx+si]
    71a5:	59                   	pop    cx
    71a6:	6f                   	outs   dx,WORD PTR ds:[si]
    71a7:	75 20                	jne    0x71c9
    71a9:	6d                   	ins    WORD PTR es:[di],dx
    71aa:	61                   	popa
    71ab:	79 20                	jns    0x71cd
    71ad:	68 61 76             	push   0x7661
    71b0:	65 20 64 69          	and    BYTE PTR gs:[si+0x69],ah
    71b4:	66 66 69 63 75 6c 74 	data32 imul esp,DWORD PTR [bp+di+0x75],0x2079746c
    71bb:	79 20 
    71bd:	72 75                	jb     0x7234
    71bf:	6e                   	outs   dx,BYTE PTR ds:[si]
    71c0:	6e                   	outs   dx,BYTE PTR ds:[si]
    71c1:	69 6e 67 20 74       	imul   bp,WORD PTR [bp+0x67],0x7420
    71c6:	68 65 20             	push   0x2065
    71c9:	67 61                	addr32 popa
    71cb:	6d                   	ins    WORD PTR es:[di],dx
    71cc:	65 21 0d             	and    WORD PTR gs:[di],cx
    71cf:	0a 00                	or     al,BYTE PTR [bx+si]
    71d1:	0d 0a 50             	or     ax,0x500a
    71d4:	72 65                	jb     0x723b
    71d6:	73 73                	jae    0x724b
    71d8:	20 61 6e             	and    BYTE PTR [bx+di+0x6e],ah
    71db:	79 20                	jns    0x71fd
    71dd:	6b 65 79 20          	imul   sp,WORD PTR [di+0x79],0x20
    71e1:	74 6f                	je     0x7252
    71e3:	20 63 6f             	and    BYTE PTR [bp+di+0x6f],ah
    71e6:	6e                   	outs   dx,BYTE PTR ds:[si]
    71e7:	74 69                	je     0x7252
    71e9:	6e                   	outs   dx,BYTE PTR ds:[si]
    71ea:	75 65                	jne    0x7251
    71ec:	2e 00 54 68          	add    BYTE PTR cs:[si+0x68],dl
    71f0:	65 20 49 4e          	and    BYTE PTR gs:[bx+di+0x4e],cl
    71f4:	53                   	push   bx
    71f5:	54                   	push   sp
    71f6:	41                   	inc    cx
    71f7:	4c                   	dec    sp
    71f8:	4c                   	dec    sp
    71f9:	20 70 72             	and    BYTE PTR [bx+si+0x72],dh
    71fc:	6f                   	outs   dx,WORD PTR ds:[si]
    71fd:	67 72 61             	addr32 jb 0x7261
    7200:	6d                   	ins    WORD PTR es:[di],dx
    7201:	20 77 69             	and    BYTE PTR [bx+0x69],dh
    7204:	6c                   	ins    BYTE PTR es:[di],dx
    7205:	6c                   	ins    BYTE PTR es:[di],dx
    7206:	20 6e 6f             	and    BYTE PTR [bp+0x6f],ch
    7209:	77 20                	ja     0x722b
    720b:	63 72 65             	arpl   WORD PTR [bp+si+0x65],si
    720e:	61                   	popa
    720f:	74 65                	je     0x7276
    7211:	20 74 68             	and    BYTE PTR [si+0x68],dh
    7214:	65 20 6e 65          	and    BYTE PTR gs:[bp+0x65],ch
    7218:	63 65 73             	arpl   WORD PTR [di+0x73],sp
    721b:	73 61                	jae    0x727e
    721d:	72 79                	jb     0x7298
    721f:	20 64 69             	and    BYTE PTR [si+0x69],ah
    7222:	72 65                	jb     0x7289
    7224:	63 74 6f             	arpl   WORD PTR [si+0x6f],si
    7227:	72 69                	jb     0x7292
    7229:	65 73 0d             	gs jae 0x7239
    722c:	0a 00                	or     al,BYTE PTR [bx+si]
    722e:	61                   	popa
    722f:	6e                   	outs   dx,BYTE PTR ds:[si]
    7230:	64 20 63 6f          	and    BYTE PTR fs:[bp+di+0x6f],ah
    7234:	6e                   	outs   dx,BYTE PTR ds:[si]
    7235:	66 69 67 75 72 61 74 	imul   esp,DWORD PTR [bx+0x75],0x69746172
    723c:	69 
    723d:	6f                   	outs   dx,WORD PTR ds:[si]
    723e:	6e                   	outs   dx,BYTE PTR ds:[si]
    723f:	20 69 6e             	and    BYTE PTR [bx+di+0x6e],ch
    7242:	66 6f                	outs   dx,DWORD PTR ds:[si]
    7244:	72 6d                	jb     0x72b3
    7246:	61                   	popa
    7247:	74 69                	je     0x72b2
    7249:	6f                   	outs   dx,WORD PTR ds:[si]
    724a:	6e                   	outs   dx,BYTE PTR ds:[si]
    724b:	20 6f 6e             	and    BYTE PTR [bx+0x6e],ch
    724e:	20 79 6f             	and    BYTE PTR [bx+di+0x6f],bh
    7251:	75 72                	jne    0x72c5
    7253:	20 68 61             	and    BYTE PTR [bx+si+0x61],ch
    7256:	72 64                	jb     0x72bc
    7258:	20 64 69             	and    BYTE PTR [si+0x69],ah
    725b:	73 6b                	jae    0x72c8
    725d:	2e 0d 0a 0a          	cs or  ax,0xa0a
    7261:	0a 00                	or     al,BYTE PTR [bx+si]
    7263:	45                   	inc    bp
    7264:	6e                   	outs   dx,BYTE PTR ds:[si]
    7265:	74 65                	je     0x72cc
    7267:	72 20                	jb     0x7289
    7269:	74 68                	je     0x72d3
    726b:	65 20 6e 61          	and    BYTE PTR gs:[bp+0x61],ch
    726f:	6d                   	ins    WORD PTR es:[di],dx
    7270:	65 20 6f 66          	and    BYTE PTR gs:[bx+0x66],ch
    7274:	20 74 68             	and    BYTE PTR [si+0x68],dh
    7277:	65 20 64 65          	and    BYTE PTR gs:[si+0x65],ah
    727b:	73 74                	jae    0x72f1
    727d:	69 6e 61 74 69       	imul   bp,WORD PTR [bp+0x61],0x6974
    7282:	6f                   	outs   dx,WORD PTR ds:[si]
    7283:	6e                   	outs   dx,BYTE PTR ds:[si]
    7284:	20 64 69             	and    BYTE PTR [si+0x69],ah
    7287:	72 65                	jb     0x72ee
    7289:	63 74 6f             	arpl   WORD PTR [si+0x6f],si
    728c:	72 79                	jb     0x7307
    728e:	3a 0d                	cmp    cl,BYTE PTR [di]
    7290:	0a 0a                	or     cl,BYTE PTR [bp+si]
    7292:	0a 0a                	or     cl,BYTE PTR [bp+si]
    7294:	00 45 6e             	add    BYTE PTR [di+0x6e],al
    7297:	74 65                	je     0x72fe
    7299:	72 20                	jb     0x72bb
    729b:	74 68                	je     0x7305
    729d:	65 20 6c 65          	and    BYTE PTR gs:[si+0x65],ch
    72a1:	74 74                	je     0x7317
    72a3:	65 72 20             	gs jb  0x72c6
    72a6:	6f                   	outs   dx,WORD PTR ds:[si]
    72a7:	66 20 74 68          	data32 and BYTE PTR [si+0x68],dh
    72ab:	65 20 43 44          	and    BYTE PTR gs:[bp+di+0x44],al
    72af:	2d 52 4f             	sub    ax,0x4f52
    72b2:	4d                   	dec    bp
    72b3:	20 64 72             	and    BYTE PTR [si+0x72],ah
    72b6:	69 76 65 20 74       	imul   si,WORD PTR [bp+0x65],0x7420
    72bb:	6f                   	outs   dx,WORD PTR ds:[si]
    72bc:	20 69 6e             	and    BYTE PTR [bx+di+0x6e],ch
    72bf:	73 74                	jae    0x7335
    72c1:	61                   	popa
    72c2:	6c                   	ins    BYTE PTR es:[di],dx
    72c3:	6c                   	ins    BYTE PTR es:[di],dx
    72c4:	20 66 72             	and    BYTE PTR [bp+0x72],ah
    72c7:	6f                   	outs   dx,WORD PTR ds:[si]
    72c8:	6d                   	ins    WORD PTR es:[di],dx
    72c9:	3a 0d                	cmp    cl,BYTE PTR [di]
    72cb:	0a 0a                	or     cl,BYTE PTR [bp+si]
    72cd:	0a 0a                	or     cl,BYTE PTR [bp+si]
    72cf:	00 54 6f             	add    BYTE PTR [si+0x6f],dl
    72d2:	20 69 6e             	and    BYTE PTR [bx+di+0x6e],ch
    72d5:	73 74                	jae    0x734b
    72d7:	61                   	popa
    72d8:	6c                   	ins    BYTE PTR es:[di],dx
    72d9:	6c                   	ins    BYTE PTR es:[di],dx
    72da:	20 75 73             	and    BYTE PTR [di+0x73],dh
    72dd:	69 6e 67 20 74       	imul   bp,WORD PTR [bp+0x67],0x7420
    72e2:	68 65 73             	push   0x7365
    72e5:	65 20 73 65          	and    BYTE PTR gs:[bp+di+0x65],dh
    72e9:	74 74                	je     0x735f
    72eb:	69 6e 67 73 2c       	imul   bp,WORD PTR [bp+0x67],0x2c73
    72f0:	20 70 72             	and    BYTE PTR [bx+si+0x72],dh
    72f3:	65 73 73             	gs jae 0x7369
    72f6:	20 46 31             	and    BYTE PTR [bp+0x31],al
    72f9:	30 2e 0d 0a          	xor    BYTE PTR ds:0xa0d,ch
    72fd:	00 54 6f             	add    BYTE PTR [si+0x6f],dl
    7300:	20 73 65             	and    BYTE PTR [bp+di+0x65],dh
    7303:	6c                   	ins    BYTE PTR es:[di],dx
    7304:	65 63 74 20          	arpl   WORD PTR gs:[si+0x20],si
    7308:	74 68                	je     0x7372
    730a:	65 20 73 65          	and    BYTE PTR gs:[bp+di+0x65],dh
    730e:	74 74                	je     0x7384
    7310:	69 6e 67 20 74       	imul   bp,WORD PTR [bp+0x67],0x7420
    7315:	6f                   	outs   dx,WORD PTR ds:[si]
    7316:	20 63 68             	and    BYTE PTR [bp+di+0x68],ah
    7319:	61                   	popa
    731a:	6e                   	outs   dx,BYTE PTR ds:[si]
    731b:	67 65 2c 20          	addr32 gs sub al,0x20
    731f:	75 73                	jne    0x7394
    7321:	65 20 74 68          	and    BYTE PTR gs:[si+0x68],dh
    7325:	65 20 75 70          	and    BYTE PTR gs:[di+0x70],dh
    7329:	20 61 6e             	and    BYTE PTR [bx+di+0x6e],ah
    732c:	64 20 64 6f          	and    BYTE PTR fs:[si+0x6f],ah
    7330:	77 6e                	ja     0x73a0
    7332:	20 61 72             	and    BYTE PTR [bx+di+0x72],ah
    7335:	72 6f                	jb     0x73a6
    7337:	77 73                	ja     0x73ac
    7339:	0d 0a 00             	or     ax,0xa
    733c:	54                   	push   sp
    733d:	6f                   	outs   dx,WORD PTR ds:[si]
    733e:	20 71 75             	and    BYTE PTR [bx+di+0x75],dh
    7341:	69 74 20 77 69       	imul   si,WORD PTR [si+0x20],0x6977
    7346:	74 68                	je     0x73b0
    7348:	6f                   	outs   dx,WORD PTR ds:[si]
    7349:	75 74                	jne    0x73bf
    734b:	20 69 6e             	and    BYTE PTR [bx+di+0x6e],ch
    734e:	73 74                	jae    0x73c4
    7350:	61                   	popa
    7351:	6c                   	ins    BYTE PTR es:[di],dx
    7352:	6c                   	ins    BYTE PTR es:[di],dx
    7353:	69 6e 67 2c 20       	imul   bp,WORD PTR [bp+0x67],0x202c
    7358:	70 72                	jo     0x73cc
    735a:	65 73 73             	gs jae 0x73d0
    735d:	20 46 33             	and    BYTE PTR [bp+0x33],al
    7360:	2e 0d 0a 00          	cs or  ax,0xa
    7364:	25 63 3a             	and    ax,0x3a63
    7367:	20 00                	and    BYTE PTR [bx+si],al
    7369:	25 63 3a             	and    ax,0x3a63
    736c:	5c                   	pop    sp
    736d:	25 73 00             	and    ax,0x73
    7370:	44                   	inc    sp
    7371:	4f                   	dec    di
    7372:	53                   	push   bx
    7373:	49                   	dec    cx
    7374:	4e                   	dec    si
    7375:	53                   	push   bx
    7376:	54                   	push   sp
    7377:	2e 45                	cs inc bp
    7379:	58                   	pop    ax
    737a:	45                   	inc    bp
    737b:	00 25                	add    BYTE PTR [di],ah
    737d:	73 5c                	jae    0x73db
    737f:	25 73 00             	and    ax,0x73
    7382:	44                   	inc    sp
    7383:	4f                   	dec    di
    7384:	53                   	push   bx
    7385:	49                   	dec    cx
    7386:	4e                   	dec    si
    7387:	53                   	push   bx
    7388:	54                   	push   sp
    7389:	2e 45                	cs inc bp
    738b:	58                   	pop    ax
    738c:	45                   	inc    bp
    738d:	00 43 68             	add    BYTE PTR [bp+di+0x68],al
    7390:	61                   	popa
    7391:	6e                   	outs   dx,BYTE PTR ds:[si]
    7392:	67 65 20 53 6f       	and    BYTE PTR gs:[ebx+0x6f],dl
    7397:	75 6e                	jne    0x7407
    7399:	64 20 44 72          	and    BYTE PTR fs:[si+0x72],al
    739d:	69 76 65 72 00       	imul   si,WORD PTR [bp+0x65],0x72
    73a2:	43                   	inc    bx
    73a3:	68 61 6e             	push   0x6e61
    73a6:	67 65 20 45 4d       	and    BYTE PTR gs:[ebp+0x4d],al
    73ab:	53                   	push   bx
    73ac:	20 53 65             	and    BYTE PTR [bp+di+0x65],dl
    73af:	74 75                	je     0x7426
    73b1:	70 00                	jo     0x73b3
    73b3:	49                   	dec    cx
    73b4:	66 20 74 68          	data32 and BYTE PTR [si+0x68],dh
    73b8:	69 73 20 73 65       	imul   si,WORD PTR [bp+di+0x20],0x6573
    73bd:	74 75                	je     0x7434
    73bf:	70 20                	jo     0x73e1
    73c1:	69 73 20 63 6f       	imul   si,WORD PTR [bp+di+0x20],0x6f63
    73c6:	72 72                	jb     0x743a
    73c8:	65 63 74 2c          	arpl   WORD PTR gs:[si+0x2c],si
    73cc:	20 73 65             	and    BYTE PTR [bp+di+0x65],dh
    73cf:	6c                   	ins    BYTE PTR es:[di],dx
    73d0:	65 63 74 20          	arpl   WORD PTR gs:[si+0x20],si
    73d4:	51                   	push   cx
    73d5:	75 69                	jne    0x7440
    73d7:	74 20                	je     0x73f9
    73d9:	61                   	popa
    73da:	6e                   	outs   dx,BYTE PTR ds:[si]
    73db:	64 20 70 72          	and    BYTE PTR fs:[bx+si+0x72],dh
    73df:	73 73                	jae    0x7454
    73e1:	20 74 68             	and    BYTE PTR [si+0x68],dh
    73e4:	65 20 45 6e          	and    BYTE PTR gs:[di+0x6e],al
    73e8:	74 65                	je     0x744f
    73ea:	72 20                	jb     0x740c
    73ec:	6b 65 79 2e          	imul   sp,WORD PTR [di+0x79],0x2e
    73f0:	0d 0a 0a             	or     ax,0xa0a
    73f3:	00 49 66             	add    BYTE PTR [bx+di+0x66],cl
    73f6:	20 79 6f             	and    BYTE PTR [bx+di+0x6f],bh
    73f9:	75 20                	jne    0x741b
    73fb:	77 69                	ja     0x7466
    73fd:	73 68                	jae    0x7467
    73ff:	20 74 6f             	and    BYTE PTR [si+0x6f],dh
    7402:	20 63 68             	and    BYTE PTR [bp+di+0x68],ah
    7405:	61                   	popa
    7406:	6e                   	outs   dx,BYTE PTR ds:[si]
    7407:	67 65 20 74 68 69    	and    BYTE PTR gs:[eax+ebp*2+0x69],dh
    740d:	73 20                	jae    0x742f
    740f:	73 65                	jae    0x7476
    7411:	74 75                	je     0x7488
    7413:	70 2c                	jo     0x7441
    7415:	20 63 68             	and    BYTE PTR [bp+di+0x68],ah
    7418:	6f                   	outs   dx,WORD PTR ds:[si]
    7419:	6f                   	outs   dx,WORD PTR ds:[si]
    741a:	73 65                	jae    0x7481
    741c:	20 61 6e             	and    BYTE PTR [bx+di+0x6e],ah
    741f:	20 6f 70             	and    BYTE PTR [bx+0x70],ch
    7422:	74 69                	je     0x748d
    7424:	6f                   	outs   dx,WORD PTR ds:[si]
    7425:	6e                   	outs   dx,BYTE PTR ds:[si]
    7426:	20 77 69             	and    BYTE PTR [bx+0x69],dh
    7429:	74 68                	je     0x7493
    742b:	20 74 68             	and    BYTE PTR [si+0x68],dh
    742e:	65 20 61 72          	and    BYTE PTR gs:[bx+di+0x72],ah
    7432:	72 6f                	jb     0x74a3
    7434:	77 0d                	ja     0x7443
    7436:	0a 00                	or     al,BYTE PTR [bx+si]
    7438:	6b 65 79 73          	imul   sp,WORD PTR [di+0x79],0x73
    743c:	20 61 6e             	and    BYTE PTR [bx+di+0x6e],ah
    743f:	64 20 70 72          	and    BYTE PTR fs:[bx+si+0x72],dh
    7443:	65 73 73             	gs jae 0x74b9
    7446:	20 45 6e             	and    BYTE PTR [di+0x6e],al
    7449:	74 65                	je     0x74b0
    744b:	72 2e                	jb     0x747b
    744d:	0d 0a 0a             	or     ax,0xa0a
    7450:	00 54 6f             	add    BYTE PTR [si+0x6f],dl
    7453:	20 65 78             	and    BYTE PTR [di+0x78],ah
    7456:	69 74 20 77 69       	imul   si,WORD PTR [si+0x20],0x6977
    745b:	74 68                	je     0x74c5
    745d:	6f                   	outs   dx,WORD PTR ds:[si]
    745e:	75 74                	jne    0x74d4
    7460:	20 63 68             	and    BYTE PTR [bp+di+0x68],ah
    7463:	61                   	popa
    7464:	6e                   	outs   dx,BYTE PTR ds:[si]
    7465:	67 69 6e 67 20 74    	imul   bp,WORD PTR [esi+0x67],0x7420
    746b:	68 65 20             	push   0x2065
    746e:	73 65                	jae    0x74d5
    7470:	74 75                	je     0x74e7
    7472:	70 2c                	jo     0x74a0
    7474:	20 70 72             	and    BYTE PTR [bx+si+0x72],dh
    7477:	65 73 73             	gs jae 0x74ed
    747a:	20 46 33             	and    BYTE PTR [bp+0x33],al
    747d:	2e 0d 0a 00          	cs or  ax,0xa
    7481:	49                   	dec    cx
    7482:	6e                   	outs   dx,BYTE PTR ds:[si]
    7483:	73 74                	jae    0x74f9
    7485:	61                   	popa
    7486:	6c                   	ins    BYTE PTR es:[di],dx
    7487:	6c                   	ins    BYTE PTR es:[di],dx
    7488:	61                   	popa
    7489:	74 69                	je     0x74f4
    748b:	6f                   	outs   dx,WORD PTR ds:[si]
    748c:	6e                   	outs   dx,BYTE PTR ds:[si]
    748d:	20 61 6e             	and    BYTE PTR [bx+di+0x6e],ah
    7490:	64 20 73 65          	and    BYTE PTR fs:[bp+di+0x65],dh
    7494:	74 75                	je     0x750b
    7496:	70 20                	jo     0x74b8
    7498:	61                   	popa
    7499:	62 6f 72             	bound  bp,DWORD PTR [bx+0x72]
    749c:	74 65                	je     0x7503
    749e:	64 2e 0d 0a 00       	fs cs or ax,0xa
    74a3:	0d 0a 0a             	or     ax,0xa0a
    74a6:	0a 0a                	or     cl,BYTE PTR [bp+si]
    74a8:	0a 00                	or     al,BYTE PTR [bx+si]
    74aa:	54                   	push   sp
    74ab:	6f                   	outs   dx,WORD PTR ds:[si]
    74ac:	20 72 75             	and    BYTE PTR [bp+si+0x75],dh
    74af:	6e                   	outs   dx,BYTE PTR ds:[si]
    74b0:	20 50 72             	and    BYTE PTR [bx+si+0x72],dl
    74b3:	69 6e 63 65 73       	imul   bp,WORD PTR [bp+0x63],0x7365
    74b8:	73 20                	jae    0x74da
    74ba:	4d                   	dec    bp
    74bb:	61                   	popa
    74bc:	6b 65 72 20          	imul   sp,WORD PTR [di+0x72],0x20
    74c0:	32 20                	xor    ah,BYTE PTR [bx+si]
    74c2:	6e                   	outs   dx,BYTE PTR ds:[si]
    74c3:	6f                   	outs   dx,WORD PTR ds:[si]
    74c4:	77 2c                	ja     0x74f2
    74c6:	20 74 79             	and    BYTE PTR [si+0x79],dh
    74c9:	70 65                	jo     0x7530
    74cb:	3a 0d                	cmp    cl,BYTE PTR [di]
    74cd:	0a 0a                	or     cl,BYTE PTR [bp+si]
    74cf:	00 20                	add    BYTE PTR [bx+si],ah
    74d1:	20 20                	and    BYTE PTR [bx+si],ah
    74d3:	50                   	push   ax
    74d4:	4d                   	dec    bp
    74d5:	32 0d                	xor    cl,BYTE PTR [di]
    74d7:	0a 0a                	or     cl,BYTE PTR [bp+si]
    74d9:	00 54 6f             	add    BYTE PTR [si+0x6f],dl
    74dc:	20 72 75             	and    BYTE PTR [bp+si+0x75],dh
    74df:	6e                   	outs   dx,BYTE PTR ds:[si]
    74e0:	20 50 72             	and    BYTE PTR [bx+si+0x72],dl
    74e3:	69 6e 63 65 73       	imul   bp,WORD PTR [bp+0x63],0x7365
    74e8:	73 20                	jae    0x750a
    74ea:	4d                   	dec    bp
    74eb:	61                   	popa
    74ec:	6b 65 72 20          	imul   sp,WORD PTR [di+0x72],0x20
    74f0:	32 20                	xor    ah,BYTE PTR [bx+si]
    74f2:	69 6e 20 74 68       	imul   bp,WORD PTR [bp+0x20],0x6874
    74f7:	65 20 66 75          	and    BYTE PTR gs:[bp+0x75],ah
    74fb:	74 75                	je     0x7572
    74fd:	72 65                	jb     0x7564
    74ff:	2c 20                	sub    al,0x20
    7501:	74 79                	je     0x757c
    7503:	70 65                	jo     0x756a
    7505:	3a 0d                	cmp    cl,BYTE PTR [di]
    7507:	0a 0a                	or     cl,BYTE PTR [bp+si]
    7509:	00 54 6f             	add    BYTE PTR [si+0x6f],dl
    750c:	20 72 75             	and    BYTE PTR [bp+si+0x75],dh
    750f:	6e                   	outs   dx,BYTE PTR ds:[si]
    7510:	20 50 72             	and    BYTE PTR [bx+si+0x72],dl
    7513:	69 6e 63 65 73       	imul   bp,WORD PTR [bp+0x63],0x7365
    7518:	73 20                	jae    0x753a
    751a:	4d                   	dec    bp
    751b:	61                   	popa
    751c:	6b 65 72 20          	imul   sp,WORD PTR [di+0x72],0x20
    7520:	32 2c                	xor    ch,BYTE PTR [si]
    7522:	20 74 79             	and    BYTE PTR [si+0x79],dh
    7525:	70 65                	jo     0x758c
    7527:	3a 0d                	cmp    cl,BYTE PTR [di]
    7529:	0a 0a                	or     cl,BYTE PTR [bp+si]
    752b:	00 20                	add    BYTE PTR [bx+si],ah
    752d:	20 20                	and    BYTE PTR [bx+si],ah
    752f:	25 63 3a             	and    ax,0x3a63
    7532:	0d 0a 00             	or     ax,0xa
    7535:	20 20                	and    BYTE PTR [bx+si],ah
    7537:	20 43 44             	and    BYTE PTR [bp+di+0x44],al
    753a:	20 25                	and    BYTE PTR [di],ah
    753c:	73 0d                	jae    0x754b
    753e:	0a 00                	or     al,BYTE PTR [bx+si]
    7540:	20 20                	and    BYTE PTR [bx+si],ah
    7542:	20 50 4d             	and    BYTE PTR [bx+si+0x4d],dl
    7545:	32 0d                	xor    cl,BYTE PTR [di]
    7547:	0a 0a                	or     cl,BYTE PTR [bp+si]
    7549:	00 00                	add    BYTE PTR [bx+si],al
    754b:	00 00                	add    BYTE PTR [bx+si],al
    754d:	00 00                	add    BYTE PTR [bx+si],al
    754f:	00 00                	add    BYTE PTR [bx+si],al
    7551:	00 00                	add    BYTE PTR [bx+si],al
    7553:	00 42 6f             	add    BYTE PTR [bp+si+0x6f],al
    7556:	72 6c                	jb     0x75c4
    7558:	61                   	popa
    7559:	6e                   	outs   dx,BYTE PTR ds:[si]
    755a:	64 20 43 2b          	and    BYTE PTR fs:[bp+di+0x2b],al
    755e:	2b 20                	sub    sp,WORD PTR [bx+si]
    7560:	2d 20 43             	sub    ax,0x4320
    7563:	6f                   	outs   dx,WORD PTR ds:[si]
    7564:	70 79                	jo     0x75df
    7566:	72 69                	jb     0x75d1
    7568:	67 68 74 20          	addr32 push 0x2074
    756c:	31 39                	xor    WORD PTR [bx+di],di
    756e:	39 31                	cmp    WORD PTR [bx+di],si
    7570:	20 42 6f             	and    BYTE PTR [bp+si+0x6f],al
    7573:	72 6c                	jb     0x75e1
    7575:	61                   	popa
    7576:	6e                   	outs   dx,BYTE PTR ds:[si]
    7577:	64 20 49 6e          	and    BYTE PTR fs:[bx+di+0x6e],cl
    757b:	74 6c                	je     0x75e9
    757d:	2e 00 44 69          	add    BYTE PTR cs:[si+0x69],al
    7581:	76 69                	jbe    0x75ec
    7583:	64 65 20 65 72       	fs and BYTE PTR gs:[di+0x72],ah
    7588:	72 6f                	jb     0x75f9
    758a:	72 0d                	jb     0x7599
    758c:	0a 41 62             	or     al,BYTE PTR [bx+di+0x62]
    758f:	6e                   	outs   dx,BYTE PTR ds:[si]
    7590:	6f                   	outs   dx,WORD PTR ds:[si]
    7591:	72 6d                	jb     0x7600
    7593:	61                   	popa
    7594:	6c                   	ins    BYTE PTR es:[di],dx
    7595:	20 70 72             	and    BYTE PTR [bx+si+0x72],dh
    7598:	6f                   	outs   dx,WORD PTR ds:[si]
    7599:	67 72 61             	addr32 jb 0x75fd
    759c:	6d                   	ins    WORD PTR es:[di],dx
    759d:	20 74 65             	and    BYTE PTR [si+0x65],dh
    75a0:	72 6d                	jb     0x760f
    75a2:	69 6e 61 74 69       	imul   bp,WORD PTR [bp+0x61],0x6974
    75a7:	6f                   	outs   dx,WORD PTR ds:[si]
    75a8:	6e                   	outs   dx,BYTE PTR ds:[si]
    75a9:	0d 0a 00             	or     ax,0xa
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
    7664:	00 20                	add    BYTE PTR [bx+si],ah
    7666:	20 20                	and    BYTE PTR [bx+si],ah
    7668:	20 20                	and    BYTE PTR [bx+si],ah
    766a:	20 20                	and    BYTE PTR [bx+si],ah
    766c:	20 20                	and    BYTE PTR [bx+si],ah
    766e:	21 21                	and    WORD PTR [bx+di],sp
    7670:	21 21                	and    WORD PTR [bx+di],sp
    7672:	21 20                	and    WORD PTR [bx+si],sp
    7674:	20 20                	and    BYTE PTR [bx+si],ah
    7676:	20 20                	and    BYTE PTR [bx+si],ah
    7678:	20 20                	and    BYTE PTR [bx+si],ah
    767a:	20 20                	and    BYTE PTR [bx+si],ah
    767c:	20 20                	and    BYTE PTR [bx+si],ah
    767e:	20 20                	and    BYTE PTR [bx+si],ah
    7680:	20 20                	and    BYTE PTR [bx+si],ah
    7682:	20 20                	and    BYTE PTR [bx+si],ah
    7684:	20 01                	and    BYTE PTR [bx+di],al
    7686:	40                   	inc    ax
    7687:	40                   	inc    ax
    7688:	40                   	inc    ax
    7689:	40                   	inc    ax
    768a:	40                   	inc    ax
    768b:	40                   	inc    ax
    768c:	40                   	inc    ax
    768d:	40                   	inc    ax
    768e:	40                   	inc    ax
    768f:	40                   	inc    ax
    7690:	40                   	inc    ax
    7691:	40                   	inc    ax
    7692:	40                   	inc    ax
    7693:	40                   	inc    ax
    7694:	40                   	inc    ax
    7695:	02 02                	add    al,BYTE PTR [bp+si]
    7697:	02 02                	add    al,BYTE PTR [bp+si]
    7699:	02 02                	add    al,BYTE PTR [bp+si]
    769b:	02 02                	add    al,BYTE PTR [bp+si]
    769d:	02 02                	add    al,BYTE PTR [bp+si]
    769f:	40                   	inc    ax
    76a0:	40                   	inc    ax
    76a1:	40                   	inc    ax
    76a2:	40                   	inc    ax
    76a3:	40                   	inc    ax
    76a4:	40                   	inc    ax
    76a5:	40                   	inc    ax
    76a6:	14 14                	adc    al,0x14
    76a8:	14 14                	adc    al,0x14
    76aa:	14 14                	adc    al,0x14
    76ac:	04 04                	add    al,0x4
    76ae:	04 04                	add    al,0x4
    76b0:	04 04                	add    al,0x4
    76b2:	04 04                	add    al,0x4
    76b4:	04 04                	add    al,0x4
    76b6:	04 04                	add    al,0x4
    76b8:	04 04                	add    al,0x4
    76ba:	04 04                	add    al,0x4
    76bc:	04 04                	add    al,0x4
    76be:	04 04                	add    al,0x4
    76c0:	40                   	inc    ax
    76c1:	40                   	inc    ax
    76c2:	40                   	inc    ax
    76c3:	40                   	inc    ax
    76c4:	40                   	inc    ax
    76c5:	40                   	inc    ax
    76c6:	18 18                	sbb    BYTE PTR [bx+si],bl
    76c8:	18 18                	sbb    BYTE PTR [bx+si],bl
    76ca:	18 18                	sbb    BYTE PTR [bx+si],bl
    76cc:	08 08                	or     BYTE PTR [bx+si],cl
    76ce:	08 08                	or     BYTE PTR [bx+si],cl
    76d0:	08 08                	or     BYTE PTR [bx+si],cl
    76d2:	08 08                	or     BYTE PTR [bx+si],cl
    76d4:	08 08                	or     BYTE PTR [bx+si],cl
    76d6:	08 08                	or     BYTE PTR [bx+si],cl
    76d8:	08 08                	or     BYTE PTR [bx+si],cl
    76da:	08 08                	or     BYTE PTR [bx+si],cl
    76dc:	08 08                	or     BYTE PTR [bx+si],cl
    76de:	08 08                	or     BYTE PTR [bx+si],cl
    76e0:	40                   	inc    ax
    76e1:	40                   	inc    ax
    76e2:	40                   	inc    ax
    76e3:	40                   	inc    ax
    76e4:	20 00                	and    BYTE PTR [bx+si],al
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
    7766:	b8 03 00             	mov    ax,0x3
    7769:	00 b8 03 00          	add    BYTE PTR [bx+si+0x3],bh
    776d:	00 b8 03 00          	add    BYTE PTR [bx+si+0x3],bh
    7771:	00 00                	add    BYTE PTR [bx+si],al
    7773:	00 09                	add    BYTE PTR [bx+di],cl
    7775:	02 00                	add    al,BYTE PTR [bx+si]
    7777:	00 00                	add    BYTE PTR [bx+si],al
    7779:	00 00                	add    BYTE PTR [bx+si],al
    777b:	00 00                	add    BYTE PTR [bx+si],al
    777d:	00 00                	add    BYTE PTR [bx+si],al
    777f:	00 00                	add    BYTE PTR [bx+si],al
    7781:	00 00                	add    BYTE PTR [bx+si],al
    7783:	00 22                	add    BYTE PTR [bp+si],ah
    7785:	02 00                	add    al,BYTE PTR [bx+si]
    7787:	00 0a                	add    BYTE PTR [bp+si],cl
    7789:	02 01                	add    al,BYTE PTR [bx+di]
    778b:	00 00                	add    BYTE PTR [bx+si],al
    778d:	00 00                	add    BYTE PTR [bx+si],al
    778f:	00 00                	add    BYTE PTR [bx+si],al
    7791:	00 00                	add    BYTE PTR [bx+si],al
    7793:	00 00                	add    BYTE PTR [bx+si],al
    7795:	00 00                	add    BYTE PTR [bx+si],al
    7797:	00 36 02 00          	add    BYTE PTR ds:0x2,dh
    779b:	00 02                	add    BYTE PTR [bp+si],al
    779d:	02 02                	add    al,BYTE PTR [bp+si]
    779f:	00 00                	add    BYTE PTR [bx+si],al
    77a1:	00 00                	add    BYTE PTR [bx+si],al
    77a3:	00 00                	add    BYTE PTR [bx+si],al
    77a5:	00 00                	add    BYTE PTR [bx+si],al
    77a7:	00 00                	add    BYTE PTR [bx+si],al
    77a9:	00 00                	add    BYTE PTR [bx+si],al
    77ab:	00 4a 02             	add    BYTE PTR [bp+si+0x2],cl
    77ae:	00 00                	add    BYTE PTR [bx+si],al
    77b0:	43                   	inc    bx
    77b1:	02 03                	add    al,BYTE PTR [bp+di]
    77b3:	00 00                	add    BYTE PTR [bx+si],al
    77b5:	00 00                	add    BYTE PTR [bx+si],al
    77b7:	00 00                	add    BYTE PTR [bx+si],al
    77b9:	00 00                	add    BYTE PTR [bx+si],al
    77bb:	00 00                	add    BYTE PTR [bx+si],al
    77bd:	00 00                	add    BYTE PTR [bx+si],al
    77bf:	00 5e 02             	add    BYTE PTR [bp+0x2],bl
    77c2:	00 00                	add    BYTE PTR [bx+si],al
    77c4:	42                   	inc    dx
    77c5:	02 04                	add    al,BYTE PTR [si]
    77c7:	00 00                	add    BYTE PTR [bx+si],al
    77c9:	00 00                	add    BYTE PTR [bx+si],al
    77cb:	00 00                	add    BYTE PTR [bx+si],al
    77cd:	00 00                	add    BYTE PTR [bx+si],al
    77cf:	00 00                	add    BYTE PTR [bx+si],al
    77d1:	00 00                	add    BYTE PTR [bx+si],al
    77d3:	00 72 02             	add    BYTE PTR [bp+si+0x2],dh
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
    7902:	14 00                	adc    al,0x0
    7904:	01 60 02             	add    WORD PTR [bx+si+0x2],sp
    7907:	60                   	pusha
    7908:	02 60 04             	add    ah,BYTE PTR [bx+si+0x4]
    790b:	a0 02 a0             	mov    al,ds:0xa002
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
    792c:	00 40 ff             	add    BYTE PTR [bx+si-0x1],al
    792f:	ff 00                	inc    WORD PTR [bx+si]
    7931:	00 00                	add    BYTE PTR [bx+si],al
    7933:	13 02                	adc    ax,WORD PTR [bp+si]
    7935:	02 04                	add    al,BYTE PTR [si]
    7937:	05 06 08             	add    ax,0x806
    793a:	08 08                	or     BYTE PTR [bx+si],cl
    793c:	14 15                	adc    al,0x15
    793e:	05 13 0e             	add    ax,0xe13
    7941:	16                   	push   ss
    7942:	05 11 02             	add    ax,0x211
    7945:	1e                   	push   ds
    7946:	29 2c                	sub    WORD PTR [si],bp
    7948:	28 28                	sub    BYTE PTR [bx+si],ch
    794a:	28 28                	sub    BYTE PTR [bx+si],ch
    794c:	28 29                	sub    BYTE PTR [bx+di],ch
    794e:	2c 28                	sub    al,0x28
    7950:	28 28                	sub    BYTE PTR [bx+si],ch
    7952:	05 05 29             	add    ax,0x2905
    7955:	17                   	pop    ss
    7956:	17                   	pop    ss
    7957:	0e                   	push   cs
    7958:	0e                   	push   cs
    7959:	0e                   	push   cs
    795a:	0e                   	push   cs
    795b:	0e                   	push   cs
    795c:	0e                   	push   cs
    795d:	0e                   	push   cs
    795e:	0e                   	push   cs
    795f:	0e                   	push   cs
    7960:	0e                   	push   cs
    7961:	0e                   	push   cs
    7962:	0e                   	push   cs
    7963:	0e                   	push   cs
    7964:	0f 2c 23             	cvttps2pi mm4,QWORD PTR [bp+di]
    7967:	02 2c                	add    ch,BYTE PTR [si]
    7969:	0f 2a 28             	cvtpi2ps xmm5,QWORD PTR [bx+si]
    796c:	28 28                	sub    BYTE PTR [bx+si],ch
    796e:	13 1b                	adc    bx,WORD PTR [bp+di]
    7970:	1c 02                	sbb    al,0x2
    7972:	02 05                	add    al,BYTE PTR [di]
    7974:	0f 02 17             	lar    dx,WORD PTR [bx]
    7977:	28 2a                	sub    BYTE PTR [bp+si],ch
    7979:	13 2a                	adc    bp,WORD PTR [bp+si]
    797b:	0e                   	push   cs
    797c:	0e                   	push   cs
    797d:	0e                   	push   cs
    797e:	0e                   	push   cs
    797f:	0e                   	push   cs
    7980:	0e                   	push   cs
    7981:	0e                   	push   cs
    7982:	23 0e 1c 28          	and    cx,WORD PTR ds:0x281c
    7986:	17                   	pop    ss
    7987:	23 25                	and    sp,WORD PTR [di]
    7989:	13 28                	adc    bp,WORD PTR [bx+si]
    798b:	00 00                	add    BYTE PTR [bx+si],al
    798d:	00 00                	add    BYTE PTR [bx+si],al
    798f:	00 00                	add    BYTE PTR [bx+si],al
    7991:	00 00                	add    BYTE PTR [bx+si],al
    7993:	00 00                	add    BYTE PTR [bx+si],al
    7995:	00 00                	add    BYTE PTR [bx+si],al
    7997:	00 00                	add    BYTE PTR [bx+si],al
    7999:	54                   	push   sp
    799a:	4d                   	dec    bp
    799b:	50                   	push   ax
    799c:	00 2e 24 24          	add    BYTE PTR ds:0x2424,ch
    79a0:	24 00                	and    al,0x0
    79a2:	00 02                	add    BYTE PTR [bp+si],al
    79a4:	02 02                	add    al,BYTE PTR [bp+si]
    79a6:	02 02                	add    al,BYTE PTR [bp+si]
    79a8:	02 02                	add    al,BYTE PTR [bp+si]
    79aa:	02 01                	add    al,BYTE PTR [bx+di]
    79ac:	01 01                	add    WORD PTR [bx+di],ax
    79ae:	01 01                	add    WORD PTR [bx+di],ax
    79b0:	02 02                	add    al,BYTE PTR [bp+si]
    79b2:	02 02                	add    al,BYTE PTR [bp+si]
    79b4:	02 02                	add    al,BYTE PTR [bp+si]
    79b6:	02 02                	add    al,BYTE PTR [bp+si]
    79b8:	02 02                	add    al,BYTE PTR [bp+si]
    79ba:	02 02                	add    al,BYTE PTR [bp+si]
    79bc:	02 02                	add    al,BYTE PTR [bp+si]
    79be:	02 02                	add    al,BYTE PTR [bp+si]
    79c0:	02 02                	add    al,BYTE PTR [bp+si]
    79c2:	01 02                	add    WORD PTR [bp+si],ax
    79c4:	02 02                	add    al,BYTE PTR [bp+si]
    79c6:	02 03                	add    al,BYTE PTR [bp+di]
    79c8:	02 02                	add    al,BYTE PTR [bp+si]
    79ca:	02 02                	add    al,BYTE PTR [bp+si]
    79cc:	04 02                	add    al,0x2
    79ce:	02 02                	add    al,BYTE PTR [bp+si]
    79d0:	02 02                	add    al,BYTE PTR [bp+si]
    79d2:	05 05 05             	add    ax,0x505
    79d5:	05 05 05             	add    ax,0x505
    79d8:	05 05 05             	add    ax,0x505
    79db:	05 02 02             	add    ax,0x202
    79de:	02 02                	add    al,BYTE PTR [bp+si]
    79e0:	02 02                	add    al,BYTE PTR [bp+si]
    79e2:	02 02                	add    al,BYTE PTR [bp+si]
    79e4:	02 02                	add    al,BYTE PTR [bp+si]
    79e6:	07                   	pop    es
    79e7:	0a 15                	or     dl,BYTE PTR [di]
    79e9:	0a 0c                	or     cl,BYTE PTR [si]
    79eb:	09 02                	or     WORD PTR [bp+si],ax
    79ed:	02 0b                	add    cl,BYTE PTR [bp+di]
    79ef:	02 14                	add    dl,BYTE PTR [si]
    79f1:	0e                   	push   cs
    79f2:	02 02                	add    al,BYTE PTR [bp+si]
    79f4:	02 02                	add    al,BYTE PTR [bp+si]
    79f6:	02 08                	add    cl,BYTE PTR [bx+si]
    79f8:	02 02                	add    al,BYTE PTR [bp+si]
    79fa:	12 02                	adc    al,BYTE PTR [bp+si]
    79fc:	02 10                	add    dl,BYTE PTR [bx+si]
    79fe:	02 10                	add    dl,BYTE PTR [bx+si]
    7a00:	02 02                	add    al,BYTE PTR [bp+si]
    7a02:	02 02                	add    al,BYTE PTR [bp+si]
    7a04:	02 06 07 0a          	add    al,BYTE PTR ds:0xa07
    7a08:	0a 0a                	or     cl,BYTE PTR [bp+si]
    7a0a:	0c 09                	or     al,0x9
    7a0c:	02 02                	add    al,BYTE PTR [bp+si]
    7a0e:	0d 02 11             	or     ax,0x1102
    7a11:	0e                   	push   cs
    7a12:	13 02                	adc    ax,WORD PTR [bp+si]
    7a14:	02 0f                	add    cl,BYTE PTR [bx]
    7a16:	02 08                	add    cl,BYTE PTR [bx+si]
    7a18:	02 02                	add    al,BYTE PTR [bp+si]
    7a1a:	12 02                	adc    al,BYTE PTR [bp+si]
    7a1c:	02 02                	add    al,BYTE PTR [bp+si]
    7a1e:	02 02                	add    al,BYTE PTR [bp+si]
    7a20:	02 02                	add    al,BYTE PTR [bp+si]
    7a22:	00 10                	add    BYTE PTR [bx+si],dl
    7a24:	28 6e 75             	sub    BYTE PTR [bp+0x75],ch
    7a27:	6c                   	ins    BYTE PTR es:[di],dx
    7a28:	6c                   	ins    BYTE PTR es:[di],dx
    7a29:	29 00                	sub    WORD PTR [bx+si],ax
    7a2b:	00 14                	add    BYTE PTR [si],dl
    7a2d:	14 01                	adc    al,0x1
    7a2f:	14 15                	adc    al,0x15
    7a31:	14 14                	adc    al,0x14
    7a33:	14 14                	adc    al,0x14
    7a35:	02 00                	add    al,BYTE PTR [bx+si]
    7a37:	14 03                	adc    al,0x3
    7a39:	04 14                	add    al,0x14
    7a3b:	09 05                	or     WORD PTR [di],ax
    7a3d:	05 05 05             	add    ax,0x505
    7a40:	05 05 05             	add    ax,0x505
    7a43:	05 05 14             	add    ax,0x1405
    7a46:	14 14                	adc    al,0x14
    7a48:	14 14                	adc    al,0x14
    7a4a:	14 14                	adc    al,0x14
    7a4c:	14 14                	adc    al,0x14
    7a4e:	14 14                	adc    al,0x14
    7a50:	0f 17 0f             	movhps QWORD PTR [bx],xmm1
    7a53:	08 14                	or     BYTE PTR [si],dl
    7a55:	14 14                	adc    al,0x14
    7a57:	07                   	pop    es
    7a58:	14 16                	adc    al,0x16
    7a5a:	14 14                	adc    al,0x14
    7a5c:	14 14                	adc    al,0x14
    7a5e:	14 14                	adc    al,0x14
    7a60:	14 14                	adc    al,0x14
    7a62:	14 0d                	adc    al,0xd
    7a64:	14 14                	adc    al,0x14
    7a66:	14 14                	adc    al,0x14
    7a68:	14 14                	adc    al,0x14
    7a6a:	14 14                	adc    al,0x14
    7a6c:	14 14                	adc    al,0x14
    7a6e:	10 0a                	adc    BYTE PTR [bp+si],cl
    7a70:	0f                   	(bad)
    7a71:	0f                   	(bad)
    7a72:	0f 08                	invd
    7a74:	0a 14                	or     dl,BYTE PTR [si]
    7a76:	14 06                	adc    al,0x6
    7a78:	14 12                	adc    al,0x12
    7a7a:	0b 0e 14 14          	or     cx,WORD PTR ds:0x1414
    7a7e:	11 14                	adc    WORD PTR [si],dx
    7a80:	0c 14                	or     al,0x14
    7a82:	14 0d                	adc    al,0xd
    7a84:	14 14                	adc    al,0x14
    7a86:	14 14                	adc    al,0x14
    7a88:	14 14                	adc    al,0x14
    7a8a:	14 00                	adc    al,0x0
    7a8c:	01 00                	add    WORD PTR [bx+si],ax
    7a8e:	00 00                	add    BYTE PTR [bx+si],al
    7a90:	00 00                	add    BYTE PTR [bx+si],al
    7a92:	00 00                	add    BYTE PTR [bx+si],al
    7a94:	00 00                	add    BYTE PTR [bx+si],al
    7a96:	00 00                	add    BYTE PTR [bx+si],al
    7a98:	00 00                	add    BYTE PTR [bx+si],al
    7a9a:	00 00                	add    BYTE PTR [bx+si],al
    7a9c:	00 01                	add    BYTE PTR [bx+di],al
    7a9e:	00 43 4f             	add    BYTE PTR [bp+di+0x4f],al
    7aa1:	4d                   	dec    bp
    7aa2:	50                   	push   ax
    7aa3:	41                   	inc    cx
    7aa4:	51                   	push   cx
    7aa5:	00 70 72             	add    BYTE PTR [bx+si+0x72],dh
    7aa8:	69 6e 74 20 73       	imul   bp,WORD PTR [bp+0x74],0x7320
    7aad:	63 61 6e             	arpl   WORD PTR [bx+di+0x6e],sp
    7ab0:	66 20 3a             	data32 and BYTE PTR [bp+si],bh
    7ab3:	20 66 6c             	and    BYTE PTR [bp+0x6c],ah
    7ab6:	6f                   	outs   dx,WORD PTR ds:[si]
    7ab7:	61                   	popa
    7ab8:	74 69                	je     0x7b23
    7aba:	6e                   	outs   dx,BYTE PTR ds:[si]
    7abb:	67 20 70 6f          	and    BYTE PTR [eax+0x6f],dh
    7abf:	69 6e 74 20 66       	imul   bp,WORD PTR [bp+0x74],0x6620
    7ac4:	6f                   	outs   dx,WORD PTR ds:[si]
    7ac5:	72 6d                	jb     0x7b34
    7ac7:	61                   	popa
    7ac8:	74 73                	je     0x7b3d
    7aca:	20 6e 6f             	and    BYTE PTR [bp+0x6f],ch
    7acd:	74 20                	je     0x7aef
    7acf:	6c                   	ins    BYTE PTR es:[di],dx
    7ad0:	69 6e 6b 65 64       	imul   bp,WORD PTR [bp+0x6b],0x6465
    7ad5:	0d 0a 00             	or     ax,0xa
    7ad8:	52                   	push   dx
    7ad9:	09 00                	or     WORD PTR [bx+si],ax
    7adb:	00 00                	add    BYTE PTR [bx+si],al
    7add:	00 00                	add    BYTE PTR [bx+si],al
    7adf:	00 00                	add    BYTE PTR [bx+si],al
    7ae1:	00 00                	add    BYTE PTR [bx+si],al
    7ae3:	00 00                	add    BYTE PTR [bx+si],al
    7ae5:	00 00                	add    BYTE PTR [bx+si],al
    7ae7:	00 00                	add    BYTE PTR [bx+si],al
    7ae9:	00 00                	add    BYTE PTR [bx+si],al
    7aeb:	00 00                	add    BYTE PTR [bx+si],al
    7aed:	00 00                	add    BYTE PTR [bx+si],al
    7aef:	00 00                	add    BYTE PTR [bx+si],al
    7af1:	00 0d                	add    BYTE PTR [di],cl
    7af3:	00 00                	add    BYTE PTR [bx+si],al
    7af5:	00 00                	add    BYTE PTR [bx+si],al
    7af7:	00 72 1c             	add    BYTE PTR [bp+si+0x1c],dh
    7afa:	77 1c                	ja     0x7b18
    7afc:	77 1c                	ja     0x7b1a
    7afe:	77 1c                	ja     0x7b1c
    7b00:	00 02                	add    BYTE PTR [bp+si],al
    7b02:	06                   	push   es
    7b03:	10 00                	adc    BYTE PTR [bx+si],al
    7b05:	00 00                	add    BYTE PTR [bx+si],al
    7b07:	10 f3                	adc    bl,dh
    7b09:	1a 00                	sbb    al,BYTE PTR [bx+si]
    7b0b:	00 01                	add    BYTE PTR [bx+di],al
    7b0d:	10 bf 1c 00          	adc    BYTE PTR [bx+0x1c],bh
    7b11:	00 00                	add    BYTE PTR [bx+si],al
    7b13:	10 76 2a             	adc    BYTE PTR [bp+0x2a],dh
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
