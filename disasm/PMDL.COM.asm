; PMDL.COM
; Type: DOS COM executable
; Source: data/PMDL.COM
; File size: 7715 bytes
; SHA-256: 9661a205011205b3106c0cbfa46ad6ed4d60753db106adae017eafbca2363620
; Disassembler: GNU objdump (GNU Binutils for Debian) 2.44
; Mode: 16-bit x86 decode (GNU objdump -m i386 -M i8086,intel,addr16,data16)
; Coverage: byte-complete linear decode; code and embedded data are not separated automatically.
; This is static disassembly of the supplied on-disk bytes; no program was executed.
; COM image is loaded at offset 0x0100 in the PSP segment; addresses in this listing use that runtime origin.
; COM files have no header or relocation table; this is a linear decode of the complete file.

Disassembly of section .data:

00000100 <.data>:
     100:	eb 0c                	jmp    0x10e
     102:	1d 01 00             	sbb    ax,0x1
     105:	00 00                	add    BYTE PTR [bx+si],al
     107:	00 00                	add    BYTE PTR [bx+si],al
     109:	00 00                	add    BYTE PTR [bx+si],al
     10b:	00 00                	add    BYTE PTR [bx+si],al
     10d:	00 ba b3 1e          	add    BYTE PTR [bp+si+0x1eb3],bh
     111:	b4 09                	mov    ah,0x9
     113:	cd 21                	int    0x21
     115:	b4 4c                	mov    ah,0x4c
     117:	b0 00                	mov    al,0x0
     119:	cd 21                	int    0x21
     11b:	eb fe                	jmp    0x11b
     11d:	c7 06 08 01 00 00    	mov    WORD PTR ds:0x108,0x0
     123:	a1 0a 01             	mov    ax,ds:0x10a
     126:	83 f8 00             	cmp    ax,0x0
     129:	74 0d                	je     0x138
     12b:	83 f8 01             	cmp    ax,0x1
     12e:	74 16                	je     0x146
     130:	83 f8 02             	cmp    ax,0x2
     133:	74 1b                	je     0x150
     135:	eb 3b                	jmp    0x172
     137:	c3                   	ret
     138:	1e                   	push   ds
     139:	e8 cd 1a             	call   0x1c09
     13c:	1f                   	pop    ds
     13d:	80 3e e5 14 00       	cmp    BYTE PTR ds:0x14e5,0x0
     142:	74 28                	je     0x16c
     144:	eb 2c                	jmp    0x172
     146:	e8 72 12             	call   0x13bb
     149:	83 f8 00             	cmp    ax,0x0
     14c:	75 1e                	jne    0x16c
     14e:	eb 22                	jmp    0x172
     150:	b8 cd 1b             	mov    ax,0x1bcd
     153:	a3 ca 14             	mov    ds:0x14ca,ax
     156:	80 3e b2 1e 00       	cmp    BYTE PTR ds:0x1eb2,0x0
     15b:	74 0d                	je     0x16a
     15d:	8b f8                	mov    di,ax
     15f:	b8 00 01             	mov    ax,0x100
     162:	b9 80 00             	mov    cx,0x80
     165:	f3 ab                	rep stos WORD PTR es:[di],ax
     167:	c6 05 80             	mov    BYTE PTR [di],0x80
     16a:	eb 06                	jmp    0x172
     16c:	c7 06 08 01 01 00    	mov    WORD PTR ds:0x108,0x1
     172:	cb                   	retf
     173:	90                   	nop
     174:	eb 12                	jmp    0x188
     176:	00 00                	add    BYTE PTR [bx+si],al
     178:	00 00                	add    BYTE PTR [bx+si],al
     17a:	00 00                	add    BYTE PTR [bx+si],al
     17c:	00 00                	add    BYTE PTR [bx+si],al
     17e:	00 00                	add    BYTE PTR [bx+si],al
     180:	00 00                	add    BYTE PTR [bx+si],al
     182:	00 00                	add    BYTE PTR [bx+si],al
     184:	00 00                	add    BYTE PTR [bx+si],al
     186:	00 00                	add    BYTE PTR [bx+si],al
     188:	2e fe 06 1e 15       	inc    BYTE PTR cs:0x151e
     18d:	80 fc 21             	cmp    ah,0x21
     190:	73 1b                	jae    0x1ad
     192:	2e 80 3e e5 14 00    	cmp    BYTE PTR cs:0x14e5,0x0
     198:	74 03                	je     0x19d
     19a:	e9 33 0c             	jmp    0xdd0
     19d:	e9 58 0f             	jmp    0x10f8
     1a0:	fa                   	cli
     1a1:	2e fe 0e 1e 15       	dec    BYTE PTR cs:0x151e
     1a6:	2e c6 06 1f 15 00    	mov    BYTE PTR cs:0x151f,0x0
     1ac:	cf                   	iret
     1ad:	fa                   	cli
     1ae:	2e fe 0e 1e 15       	dec    BYTE PTR cs:0x151e
     1b3:	2e c6 06 1f 15 ff    	mov    BYTE PTR cs:0x151f,0xff
     1b9:	cf                   	iret
     1ba:	2e a0 f2 14          	mov    al,cs:0x14f2
     1be:	c3                   	ret
     1bf:	2e 8a 26 ed 14       	mov    ah,BYTE PTR cs:0x14ed
     1c4:	2e a0 ee 14          	mov    al,cs:0x14ee
     1c8:	c3                   	ret
     1c9:	2e a2 f0 14          	mov    cs:0x14f0,al
     1cd:	c3                   	ret
     1ce:	8b 1e ca 14          	mov    bx,WORD PTR ds:0x14ca
     1d2:	8b 87 fe 00          	mov    ax,WORD PTR [bx+0xfe]
     1d6:	03 c3                	add    ax,bx
     1d8:	a3 ad 14             	mov    ds:0x14ad,ax
     1db:	bf 8c 17             	mov    di,0x178c
     1de:	a0 a9 14             	mov    al,ds:0x14a9
     1e1:	50                   	push   ax
     1e2:	c6 06 a9 14 09       	mov    BYTE PTR ds:0x14a9,0x9
     1e7:	e8 d7 01             	call   0x3c1
     1ea:	58                   	pop    ax
     1eb:	a2 a9 14             	mov    ds:0x14a9,al
     1ee:	80 3c 80             	cmp    BYTE PTR [si],0x80
     1f1:	75 09                	jne    0x1fc
     1f3:	80 7d 04 00          	cmp    BYTE PTR [di+0x4],0x0
     1f7:	75 03                	jne    0x1fc
     1f9:	e8 ff 0f             	call   0x11fb
     1fc:	c3                   	ret
     1fd:	80 3e 1d 15 00       	cmp    BYTE PTR ds:0x151d,0x0
     202:	74 0b                	je     0x20f
     204:	80 0e b0 14 01       	or     BYTE PTR ds:0x14b0,0x1
     209:	c6 06 a7 14 ff       	mov    BYTE PTR ds:0x14a7,0xff
     20e:	c3                   	ret
     20f:	9c                   	pushf
     210:	fa                   	cli
     211:	80 26 b0 14 fe       	and    BYTE PTR ds:0x14b0,0xfe
     216:	a2 fa 14             	mov    ds:0x14fa,al
     219:	fe c8                	dec    al
     21b:	a2 f9 14             	mov    ds:0x14f9,al
     21e:	e8 dd 00             	call   0x2fe
     221:	9d                   	popf
     222:	e8 62 00             	call   0x287
     225:	c6 06 f1 14 00       	mov    BYTE PTR ds:0x14f1,0x0
     22a:	8b 36 c6 14          	mov    si,WORD PTR ds:0x14c6
     22e:	8a 44 ff             	mov    al,BYTE PTR [si-0x1]
     231:	a2 c4 14             	mov    ds:0x14c4,al
     234:	83 3c 18             	cmp    WORD PTR [si],0x18
     237:	74 10                	je     0x249
     239:	8b 5c 18             	mov    bx,WORD PTR [si+0x18]
     23c:	03 de                	add    bx,si
     23e:	89 1e de 14          	mov    WORD PTR ds:0x14de,bx
     242:	c6 06 eb 14 01       	mov    BYTE PTR ds:0x14eb,0x1
     247:	eb 05                	jmp    0x24e
     249:	c6 06 eb 14 00       	mov    BYTE PTR ds:0x14eb,0x0
     24e:	b9 0a 00             	mov    cx,0xa
     251:	32 d2                	xor    dl,dl
     253:	bb 38 15             	mov    bx,0x1538
     256:	8b 3f                	mov    di,WORD PTR [bx]
     258:	43                   	inc    bx
     259:	43                   	inc    bx
     25a:	ad                   	lods   ax,WORD PTR ds:[si]
     25b:	03 06 c6 14          	add    ax,WORD PTR ds:0x14c6
     25f:	93                   	xchg   bx,ax
     260:	80 3f 80             	cmp    BYTE PTR [bx],0x80
     263:	75 02                	jne    0x267
     265:	33 db                	xor    bx,bx
     267:	93                   	xchg   bx,ax
     268:	89 05                	mov    WORD PTR [di],ax
     26a:	c6 45 04 01          	mov    BYTE PTR [di+0x4],0x1
     26e:	c6 45 3c ff          	mov    BYTE PTR [di+0x3c],0xff
     272:	c6 45 12 2c          	mov    BYTE PTR [di+0x12],0x2c
     276:	fe c2                	inc    dl
     278:	e2 dc                	loop   0x256
     27a:	ad                   	lods   ax,WORD PTR ds:[si]
     27b:	e8 39 00             	call   0x2b7
     27e:	e8 bb 0a             	call   0xd3c
     281:	c6 06 18 15 01       	mov    BYTE PTR ds:0x1518,0x1
     286:	c3                   	ret
     287:	bf 4c 15             	mov    di,0x154c
     28a:	b9 80 02             	mov    cx,0x280
     28d:	33 c0                	xor    ax,ax
     28f:	f3 aa                	rep stos BYTE PTR es:[di],al
     291:	a2 f1 14             	mov    ds:0x14f1,al
     294:	a2 f0 14             	mov    ds:0x14f0,al
     297:	a2 33 15             	mov    ds:0x1533,al
     29a:	a2 aa 14             	mov    ds:0x14aa,al
     29d:	a2 ed 14             	mov    ds:0x14ed,al
     2a0:	a2 ee 14             	mov    ds:0x14ee,al
     2a3:	a2 f2 14             	mov    ds:0x14f2,al
     2a6:	a2 f4 14             	mov    ds:0x14f4,al
     2a9:	a2 fa 14             	mov    ds:0x14fa,al
     2ac:	fe c8                	dec    al
     2ae:	a2 f9 14             	mov    ds:0x14f9,al
     2b1:	c6 06 f3 14 60       	mov    BYTE PTR ds:0x14f3,0x60
     2b6:	c3                   	ret
     2b7:	ba 80 04             	mov    dx,0x480
     2ba:	e8 eb 0a             	call   0xda8
     2bd:	ba 00 08             	mov    dx,0x800
     2c0:	e8 e5 0a             	call   0xda8
     2c3:	ba 00 bd             	mov    dx,0xbd00
     2c6:	e8 df 0a             	call   0xda8
     2c9:	be 38 15             	mov    si,0x1538
     2cc:	b9 09 00             	mov    cx,0x9
     2cf:	b2 01                	mov    dl,0x1
     2d1:	ad                   	lods   ax,WORD PTR ds:[si]
     2d2:	8b f8                	mov    di,ax
     2d4:	88 16 a9 14          	mov    BYTE PTR ds:0x14a9,dl
     2d8:	bb 96 14             	mov    bx,0x1496
     2db:	51                   	push   cx
     2dc:	52                   	push   dx
     2dd:	e8 af 07             	call   0xa8f
     2e0:	5a                   	pop    dx
     2e1:	59                   	pop    cx
     2e2:	fe c2                	inc    dl
     2e4:	e2 eb                	loop   0x2d1
     2e6:	c3                   	ret
     2e7:	c6 06 33 15 00       	mov    BYTE PTR ds:0x1533,0x0
     2ec:	80 3e 1d 15 00       	cmp    BYTE PTR ds:0x151d,0x0
     2f1:	74 0b                	je     0x2fe
     2f3:	80 0e b0 14 02       	or     BYTE PTR ds:0x14b0,0x2
     2f8:	c6 06 a7 14 ff       	mov    BYTE PTR ds:0x14a7,0xff
     2fd:	c3                   	ret
     2fe:	9c                   	pushf
     2ff:	fa                   	cli
     300:	80 26 b0 14 fd       	and    BYTE PTR ds:0x14b0,0xfd
     305:	32 c0                	xor    al,al
     307:	a2 18 15             	mov    ds:0x1518,al
     30a:	a2 19 15             	mov    ds:0x1519,al
     30d:	a2 f0 14             	mov    ds:0x14f0,al
     310:	fe c8                	dec    al
     312:	a2 ee 14             	mov    ds:0x14ee,al
     315:	a2 f1 14             	mov    ds:0x14f1,al
     318:	9d                   	popf
     319:	e8 39 0a             	call   0xd55
     31c:	c3                   	ret
     31d:	c6 06 ac 14 03       	mov    BYTE PTR ds:0x14ac,0x3
     322:	bf 4c 15             	mov    di,0x154c
     325:	c6 06 a9 14 01       	mov    BYTE PTR ds:0x14a9,0x1
     32a:	e8 94 00             	call   0x3c1
     32d:	bf 8c 15             	mov    di,0x158c
     330:	c6 06 a9 14 02       	mov    BYTE PTR ds:0x14a9,0x2
     335:	e8 89 00             	call   0x3c1
     338:	bf cc 15             	mov    di,0x15cc
     33b:	c6 06 a9 14 03       	mov    BYTE PTR ds:0x14a9,0x3
     340:	e8 7e 00             	call   0x3c1
     343:	bf 0c 16             	mov    di,0x160c
     346:	c6 06 a9 14 04       	mov    BYTE PTR ds:0x14a9,0x4
     34b:	e8 73 00             	call   0x3c1
     34e:	bf 4c 16             	mov    di,0x164c
     351:	c6 06 a9 14 05       	mov    BYTE PTR ds:0x14a9,0x5
     356:	e8 68 00             	call   0x3c1
     359:	bf 8c 16             	mov    di,0x168c
     35c:	c6 06 a9 14 06       	mov    BYTE PTR ds:0x14a9,0x6
     361:	e8 5d 00             	call   0x3c1
     364:	bf cc 16             	mov    di,0x16cc
     367:	c6 06 a9 14 07       	mov    BYTE PTR ds:0x14a9,0x7
     36c:	e8 52 00             	call   0x3c1
     36f:	bf 0c 17             	mov    di,0x170c
     372:	c6 06 a9 14 08       	mov    BYTE PTR ds:0x14a9,0x8
     377:	e8 47 00             	call   0x3c1
     37a:	bf 4c 17             	mov    di,0x174c
     37d:	c6 06 a9 14 09       	mov    BYTE PTR ds:0x14a9,0x9
     382:	e8 3c 00             	call   0x3c1
     385:	80 3e ac 14 00       	cmp    BYTE PTR ds:0x14ac,0x0
     38a:	75 01                	jne    0x38d
     38c:	c3                   	ret
     38d:	b9 0a 00             	mov    cx,0xa
     390:	bb 38 15             	mov    bx,0x1538
     393:	8b 3f                	mov    di,WORD PTR [bx]
     395:	43                   	inc    bx
     396:	43                   	inc    bx
     397:	80 7d 32 03          	cmp    BYTE PTR [di+0x32],0x3
     39b:	74 04                	je     0x3a1
     39d:	c6 45 32 00          	mov    BYTE PTR [di+0x32],0x0
     3a1:	e2 f0                	loop   0x393
     3a3:	80 3e ac 14 03       	cmp    BYTE PTR ds:0x14ac,0x3
     3a8:	74 11                	je     0x3bb
     3aa:	fe 06 ee 14          	inc    BYTE PTR ds:0x14ee
     3ae:	80 3e ee 14 ff       	cmp    BYTE PTR ds:0x14ee,0xff
     3b3:	75 05                	jne    0x3ba
     3b5:	c6 06 ee 14 01       	mov    BYTE PTR ds:0x14ee,0x1
     3ba:	c3                   	ret
     3bb:	c6 06 ee 14 ff       	mov    BYTE PTR ds:0x14ee,0xff
     3c0:	c3                   	ret
     3c1:	8b 35                	mov    si,WORD PTR [di]
     3c3:	0b f6                	or     si,si
     3c5:	75 01                	jne    0x3c8
     3c7:	c3                   	ret
     3c8:	80 7d 3b 00          	cmp    BYTE PTR [di+0x3b],0x0
     3cc:	74 03                	je     0x3d1
     3ce:	e9 d9 00             	jmp    0x4aa
     3d1:	fe 4d 04             	dec    BYTE PTR [di+0x4]
     3d4:	8a 45 04             	mov    al,BYTE PTR [di+0x4]
     3d7:	f6 45 3c 01          	test   BYTE PTR [di+0x3c],0x1
     3db:	75 13                	jne    0x3f0
     3dd:	3a 45 05             	cmp    al,BYTE PTR [di+0x5]
     3e0:	72 02                	jb     0x3e4
     3e2:	75 0c                	jne    0x3f0
     3e4:	80 3c fb             	cmp    BYTE PTR [si],0xfb
     3e7:	74 07                	je     0x3f0
     3e9:	e8 87 06             	call   0xa73
     3ec:	c6 45 3c ff          	mov    BYTE PTR [di+0x3c],0xff
     3f0:	0a c0                	or     al,al
     3f2:	75 5d                	jne    0x451
     3f4:	80 65 1c f7          	and    BYTE PTR [di+0x1c],0xf7
     3f8:	ac                   	lods   al,BYTE PTR ds:[si]
     3f9:	3c 80                	cmp    al,0x80
     3fb:	72 1b                	jb     0x418
     3fd:	75 14                	jne    0x413
     3ff:	4e                   	dec    si
     400:	c6 45 32 03          	mov    BYTE PTR [di+0x32],0x3
     404:	8b 5d 02             	mov    bx,WORD PTR [di+0x2]
     407:	0b db                	or     bx,bx
     409:	74 46                	je     0x451
     40b:	8b f3                	mov    si,bx
     40d:	c6 45 32 01          	mov    BYTE PTR [di+0x32],0x1
     411:	eb e5                	jmp    0x3f8
     413:	e8 f8 00             	call   0x50e
     416:	eb e0                	jmp    0x3f8
     418:	e8 88 08             	call   0xca3
     41b:	e8 95 04             	call   0x8b3
     41e:	e8 e7 04             	call   0x908
     421:	ac                   	lods   al,BYTE PTR ds:[si]
     422:	88 45 04             	mov    BYTE PTR [di+0x4],al
     425:	e8 65 00             	call   0x48d
     428:	e8 87 05             	call   0x9b2
     42b:	c6 45 3c 00          	mov    BYTE PTR [di+0x3c],0x0
     42f:	e8 02 05             	call   0x934
     432:	83 7d 06 00          	cmp    WORD PTR [di+0x6],0x0
     436:	74 44                	je     0x47c
     438:	80 7d 1d 00          	cmp    BYTE PTR [di+0x1d],0x0
     43c:	74 3e                	je     0x47c
     43e:	fe 0e ab 14          	dec    BYTE PTR ds:0x14ab
     442:	74 38                	je     0x47c
     444:	fe 06 ab 14          	inc    BYTE PTR ds:0x14ab
     448:	c6 45 1d 00          	mov    BYTE PTR [di+0x1d],0x0
     44c:	e8 63 05             	call   0x9b2
     44f:	eb 2b                	jmp    0x47c
     451:	8a 4d 1c             	mov    cl,BYTE PTR [di+0x1c]
     454:	f6 c1 03             	test   cl,0x3
     457:	74 03                	je     0x45c
     459:	e8 3c 07             	call   0xb98
     45c:	f6 c1 09             	test   cl,0x9
     45f:	74 0b                	je     0x46c
     461:	f6 c1 08             	test   cl,0x8
     464:	74 03                	je     0x469
     466:	e8 af 01             	call   0x618
     469:	e8 c8 04             	call   0x934
     46c:	80 3e f0 14 00       	cmp    BYTE PTR ds:0x14f0,0x0
     471:	75 06                	jne    0x479
     473:	f6 45 1c 02          	test   BYTE PTR [di+0x1c],0x2
     477:	74 03                	je     0x47c
     479:	e8 36 05             	call   0x9b2
     47c:	89 35                	mov    WORD PTR [di],si
     47e:	a0 ac 14             	mov    al,ds:0x14ac
     481:	22 45 32             	and    al,BYTE PTR [di+0x32]
     484:	a2 ac 14             	mov    ds:0x14ac,al
     487:	c6 06 ab 14 00       	mov    BYTE PTR ds:0x14ab,0x0
     48c:	c3                   	ret
     48d:	50                   	push   ax
     48e:	80 7d 3f 00          	cmp    BYTE PTR [di+0x3f],0x0
     492:	74 0e                	je     0x4a2
     494:	8a 45 04             	mov    al,BYTE PTR [di+0x4]
     497:	f6 65 3f             	mul    BYTE PTR [di+0x3f]
     49a:	02 65 3e             	add    ah,BYTE PTR [di+0x3e]
     49d:	88 65 05             	mov    BYTE PTR [di+0x5],ah
     4a0:	58                   	pop    ax
     4a1:	c3                   	ret
     4a2:	8a 45 3e             	mov    al,BYTE PTR [di+0x3e]
     4a5:	88 45 05             	mov    BYTE PTR [di+0x5],al
     4a8:	58                   	pop    ax
     4a9:	c3                   	ret
     4aa:	fe 4d 04             	dec    BYTE PTR [di+0x4]
     4ad:	75 55                	jne    0x504
     4af:	f6 45 3b 02          	test   BYTE PTR [di+0x3b],0x2
     4b3:	74 10                	je     0x4c5
     4b5:	80 3e fa 14 00       	cmp    BYTE PTR ds:0x14fa,0x0
     4ba:	75 09                	jne    0x4c5
     4bc:	80 65 3b fd          	and    BYTE PTR [di+0x3b],0xfd
     4c0:	75 03                	jne    0x4c5
     4c2:	e9 2f ff             	jmp    0x3f4
     4c5:	ac                   	lods   al,BYTE PTR ds:[si]
     4c6:	3c 80                	cmp    al,0x80
     4c8:	75 14                	jne    0x4de
     4ca:	4e                   	dec    si
     4cb:	c6 45 32 03          	mov    BYTE PTR [di+0x32],0x3
     4cf:	8b 5d 02             	mov    bx,WORD PTR [di+0x2]
     4d2:	0b db                	or     bx,bx
     4d4:	74 18                	je     0x4ee
     4d6:	8b f3                	mov    si,bx
     4d8:	c6 45 32 01          	mov    BYTE PTR [di+0x32],0x1
     4dc:	eb e7                	jmp    0x4c5
     4de:	72 05                	jb     0x4e5
     4e0:	e8 2b 00             	call   0x50e
     4e3:	eb e0                	jmp    0x4c5
     4e5:	c7 45 06 00 00       	mov    WORD PTR [di+0x6],0x0
     4ea:	ac                   	lods   al,BYTE PTR ds:[si]
     4eb:	88 45 04             	mov    BYTE PTR [di+0x4],al
     4ee:	89 35                	mov    WORD PTR [di],si
     4f0:	a0 ac 14             	mov    al,ds:0x14ac
     4f3:	22 45 32             	and    al,BYTE PTR [di+0x32]
     4f6:	a2 ac 14             	mov    ds:0x14ac,al
     4f9:	c6 06 aa 14 00       	mov    BYTE PTR ds:0x14aa,0x0
     4fe:	c6 06 ab 14 00       	mov    BYTE PTR ds:0x14ab,0x0
     503:	c3                   	ret
     504:	a0 ac 14             	mov    al,ds:0x14ac
     507:	22 45 32             	and    al,BYTE PTR [di+0x32]
     50a:	a2 ac 14             	mov    ds:0x14ac,al
     50d:	c3                   	ret
     50e:	bb 20 05             	mov    bx,0x520
     511:	f6 d0                	not    al
     513:	02 c0                	add    al,al
     515:	32 e4                	xor    ah,ah
     517:	03 d8                	add    bx,ax
     519:	2e 8b 07             	mov    ax,WORD PTR cs:[bx]
     51c:	ff d0                	call   ax
     51e:	c3                   	ret
     51f:	90                   	nop
     520:	05 07 15             	add    ax,0x1507
     523:	07                   	pop    es
     524:	1f                   	pop    ds
     525:	07                   	pop    es
     526:	42                   	inc    dx
     527:	07                   	pop    es
     528:	57                   	push   di
     529:	07                   	pop    es
     52a:	5d                   	pop    bp
     52b:	07                   	pop    es
     52c:	99                   	cwd
     52d:	07                   	pop    es
     52e:	af                   	scas   ax,WORD PTR es:[di]
     52f:	07                   	pop    es
     530:	db 07                	fild   DWORD PTR [bx]
     532:	fc                   	cld
     533:	07                   	pop    es
     534:	00 08                	add    BYTE PTR [bx+si],cl
     536:	0d 08 34             	or     ax,0x3408
     539:	08 5f 08             	or     BYTE PTR [bx+0x8],bl
     53c:	97                   	xchg   di,ax
     53d:	08 9c 05 aa          	or     BYTE PTR [si-0x55fb],bl
     541:	08 9f 05 9f          	or     BYTE PTR [bx-0x60fb],bl
     545:	05 9f 05             	add    ax,0x59f
     548:	9f                   	lahf
     549:	05 9f 05             	add    ax,0x59f
     54c:	9f                   	lahf
     54d:	05 9f 05             	add    ax,0x59f
     550:	05 08 9f             	add    ax,0x9f08
     553:	05 9e 05             	add    ax,0x59e
     556:	9f                   	lahf
     557:	05 1c 08             	add    ax,0x81c
     55a:	3f                   	aas
     55b:	08 9f 05 f2          	or     BYTE PTR [bx-0xdfb],bl
     55f:	06                   	push   es
     560:	00 07                	add    BYTE PTR [bx],al
     562:	ab                   	stos   WORD PTR es:[di],ax
     563:	06                   	push   es
     564:	d2 06 9d 06          	rol    BYTE PTR ds:0x69d,cl
     568:	a2 06 34             	mov    ds:0x3406,al
     56b:	06                   	push   es
     56c:	9f                   	lahf
     56d:	05 9f 05             	add    ax,0x59f
     570:	9f                   	lahf
     571:	05 fa 05             	add    ax,0x5fa
     574:	7b 07                	jnp    0x57d
     576:	9f                   	lahf
     577:	05 c9 05             	add    ax,0x5c9
     57a:	f0 05 9f 05          	lock add ax,0x59f
     57e:	9f                   	lahf
     57f:	05 9f 05             	add    ax,0x59f
     582:	9a 05 9b 05 9f       	call   0x9f05:0x9b05
     587:	05 c4 05             	add    ax,0x5c4
     58a:	b7 05                	mov    bh,0x5
     58c:	9f                   	lahf
     58d:	05 9d 05             	add    ax,0x59d
     590:	9d                   	popf
     591:	05 9a 05             	add    ax,0x59a
     594:	a1 05 1a             	mov    ax,ds:0x1a05
     597:	07                   	pop    es
     598:	9e                   	sahf
     599:	05 46 46             	add    ax,0x4646
     59c:	46                   	inc    si
     59d:	46                   	inc    si
     59e:	46                   	inc    si
     59f:	46                   	inc    si
     5a0:	c3                   	ret
     5a1:	ac                   	lods   al,BYTE PTR ds:[si]
     5a2:	24 03                	and    al,0x3
     5a4:	74 0a                	je     0x5b0
     5a6:	d0 c8                	ror    al,1
     5a8:	d0 c8                	ror    al,1
     5aa:	0c 0f                	or     al,0xf
     5ac:	88 45 3d             	mov    BYTE PTR [di+0x3d],al
     5af:	c3                   	ret
     5b0:	8a 45 33             	mov    al,BYTE PTR [di+0x33]
     5b3:	88 45 3d             	mov    BYTE PTR [di+0x3d],al
     5b6:	c3                   	ret
     5b7:	ac                   	lods   al,BYTE PTR ds:[si]
     5b8:	24 01                	and    al,0x1
     5ba:	d0 c0                	rol    al,1
     5bc:	80 65 2e fd          	and    BYTE PTR [di+0x2e],0xfd
     5c0:	08 45 2e             	or     BYTE PTR [di+0x2e],al
     5c3:	c3                   	ret
     5c4:	ac                   	lods   al,BYTE PTR ds:[si]
     5c5:	88 45 3a             	mov    BYTE PTR [di+0x3a],al
     5c8:	c3                   	ret
     5c9:	ac                   	lods   al,BYTE PTR ds:[si]
     5ca:	0a c0                	or     al,al
     5cc:	74 11                	je     0x5df
     5ce:	8a 1e a9 14          	mov    bl,BYTE PTR ds:0x14a9
     5d2:	53                   	push   bx
     5d3:	56                   	push   si
     5d4:	57                   	push   di
     5d5:	e8 d6 0b             	call   0x11ae
     5d8:	5f                   	pop    di
     5d9:	5e                   	pop    si
     5da:	58                   	pop    ax
     5db:	a2 a9 14             	mov    ds:0x14a9,al
     5de:	c3                   	ret
     5df:	8a 1e a9 14          	mov    bl,BYTE PTR ds:0x14a9
     5e3:	53                   	push   bx
     5e4:	56                   	push   si
     5e5:	57                   	push   di
     5e6:	e8 12 0c             	call   0x11fb
     5e9:	5f                   	pop    di
     5ea:	5e                   	pop    si
     5eb:	58                   	pop    ax
     5ec:	a2 a9 14             	mov    ds:0x14a9,al
     5ef:	c3                   	ret
     5f0:	c6 06 33 15 01       	mov    BYTE PTR ds:0x1533,0x1
     5f5:	ac                   	lods   al,BYTE PTR ds:[si]
     5f6:	e8 d0 fb             	call   0x1c9
     5f9:	c3                   	ret
     5fa:	ac                   	lods   al,BYTE PTR ds:[si]
     5fb:	88 45 1f             	mov    BYTE PTR [di+0x1f],al
     5fe:	88 45 20             	mov    BYTE PTR [di+0x20],al
     601:	ac                   	lods   al,BYTE PTR ds:[si]
     602:	80 3e c4 14 00       	cmp    BYTE PTR ds:0x14c4,0x0
     607:	75 0b                	jne    0x614
     609:	80 3e a9 14 07       	cmp    BYTE PTR ds:0x14a9,0x7
     60e:	72 04                	jb     0x614
     610:	d0 f8                	sar    al,1
     612:	d0 f8                	sar    al,1
     614:	88 45 1e             	mov    BYTE PTR [di+0x1e],al
     617:	c3                   	ret
     618:	8b 45 0e             	mov    ax,WORD PTR [di+0xe]
     61b:	01 45 0c             	add    WORD PTR [di+0xc],ax
     61e:	83 7d 10 00          	cmp    WORD PTR [di+0x10],0x0
     622:	74 0f                	je     0x633
     624:	78 07                	js     0x62d
     626:	ff 4d 10             	dec    WORD PTR [di+0x10]
     629:	ff 45 0c             	inc    WORD PTR [di+0xc]
     62c:	c3                   	ret
     62d:	ff 45 10             	inc    WORD PTR [di+0x10]
     630:	ff 4d 0c             	dec    WORD PTR [di+0xc]
     633:	c3                   	ret
     634:	80 7d 3b 00          	cmp    BYTE PTR [di+0x3b],0x0
     638:	75 61                	jne    0x69b
     63a:	ac                   	lods   al,BYTE PTR ds:[si]
     63b:	e8 65 06             	call   0xca3
     63e:	e8 72 02             	call   0x8b3
     641:	e8 c4 02             	call   0x908
     644:	8b 45 06             	mov    ax,WORD PTR [di+0x6]
     647:	50                   	push   ax
     648:	ac                   	lods   al,BYTE PTR ds:[si]
     649:	e8 67 02             	call   0x8b3
     64c:	e8 b9 02             	call   0x908
     64f:	8b 5d 06             	mov    bx,WORD PTR [di+0x6]
     652:	59                   	pop    cx
     653:	89 4d 06             	mov    WORD PTR [di+0x6],cx
     656:	33 c0                	xor    ax,ax
     658:	51                   	push   cx
     659:	53                   	push   bx
     65a:	80 e5 1c             	and    ch,0x1c
     65d:	80 e7 1c             	and    bh,0x1c
     660:	2a fd                	sub    bh,ch
     662:	74 0c                	je     0x670
     664:	d0 ff                	sar    bh,1
     666:	d0 ff                	sar    bh,1
     668:	8a c7                	mov    al,bh
     66a:	98                   	cbw
     66b:	bb 59 01             	mov    bx,0x159
     66e:	f7 eb                	imul   bx
     670:	5b                   	pop    bx
     671:	59                   	pop    cx
     672:	81 e1 ff 03          	and    cx,0x3ff
     676:	81 e3 ff 03          	and    bx,0x3ff
     67a:	2b d9                	sub    bx,cx
     67c:	03 c3                	add    ax,bx
     67e:	8a 1c                	mov    bl,BYTE PTR [si]
     680:	46                   	inc    si
     681:	88 5d 04             	mov    BYTE PTR [di+0x4],bl
     684:	e8 06 fe             	call   0x48d
     687:	32 ff                	xor    bh,bh
     689:	99                   	cwd
     68a:	f7 fb                	idiv   bx
     68c:	89 45 0e             	mov    WORD PTR [di+0xe],ax
     68f:	89 55 10             	mov    WORD PTR [di+0x10],dx
     692:	80 4d 1c 08          	or     BYTE PTR [di+0x1c],0x8
     696:	58                   	pop    ax
     697:	58                   	pop    ax
     698:	e9 8d fd             	jmp    0x428
     69b:	ac                   	lods   al,BYTE PTR ds:[si]
     69c:	c3                   	ret
     69d:	ac                   	lods   al,BYTE PTR ds:[si]
     69e:	a2 ed 14             	mov    ds:0x14ed,al
     6a1:	c3                   	ret
     6a2:	ac                   	lods   al,BYTE PTR ds:[si]
     6a3:	bb ed 14             	mov    bx,0x14ed
     6a6:	02 07                	add    al,BYTE PTR [bx]
     6a8:	88 07                	mov    BYTE PTR [bx],al
     6aa:	c3                   	ret
     6ab:	ac                   	lods   al,BYTE PTR ds:[si]
     6ac:	80 3e c4 14 00       	cmp    BYTE PTR ds:0x14c4,0x0
     6b1:	75 0b                	jne    0x6be
     6b3:	80 3e a9 14 07       	cmp    BYTE PTR ds:0x14a9,0x7
     6b8:	72 04                	jb     0x6be
     6ba:	02 c0                	add    al,al
     6bc:	02 c0                	add    al,al
     6be:	02 45 12             	add    al,BYTE PTR [di+0x12]
     6c1:	3c 40                	cmp    al,0x40
     6c3:	72 02                	jb     0x6c7
     6c5:	b0 3f                	mov    al,0x3f
     6c7:	fe c0                	inc    al
     6c9:	88 45 1d             	mov    BYTE PTR [di+0x1d],al
     6cc:	c6 06 ab 14 01       	mov    BYTE PTR ds:0x14ab,0x1
     6d1:	c3                   	ret
     6d2:	ac                   	lods   al,BYTE PTR ds:[si]
     6d3:	80 3e c4 14 00       	cmp    BYTE PTR ds:0x14c4,0x0
     6d8:	75 0b                	jne    0x6e5
     6da:	80 3e a9 14 07       	cmp    BYTE PTR ds:0x14a9,0x7
     6df:	72 04                	jb     0x6e5
     6e1:	02 c0                	add    al,al
     6e3:	02 c0                	add    al,al
     6e5:	8a e0                	mov    ah,al
     6e7:	8a 45 12             	mov    al,BYTE PTR [di+0x12]
     6ea:	2a c4                	sub    al,ah
     6ec:	73 d9                	jae    0x6c7
     6ee:	32 c0                	xor    al,al
     6f0:	eb d5                	jmp    0x6c7
     6f2:	ac                   	lods   al,BYTE PTR ds:[si]
     6f3:	24 03                	and    al,0x3
     6f5:	d0 c8                	ror    al,1
     6f7:	d0 c8                	ror    al,1
     6f9:	8a d0                	mov    dl,al
     6fb:	b6 bd                	mov    dh,0xbd
     6fd:	e9 a8 06             	jmp    0xda8
     700:	ac                   	lods   al,BYTE PTR ds:[si]
     701:	a2 f3 14             	mov    ds:0x14f3,al
     704:	c3                   	ret
     705:	ac                   	lods   al,BYTE PTR ds:[si]
     706:	88 45 31             	mov    BYTE PTR [di+0x31],al
     709:	8a d0                	mov    dl,al
     70b:	80 7d 3b 00          	cmp    BYTE PTR [di+0x3b],0x0
     70f:	75 03                	jne    0x714
     711:	e9 75 03             	jmp    0xa89
     714:	c3                   	ret
     715:	ac                   	lods   al,BYTE PTR ds:[si]
     716:	88 45 3e             	mov    BYTE PTR [di+0x3e],al
     719:	c3                   	ret
     71a:	ac                   	lods   al,BYTE PTR ds:[si]
     71b:	88 45 3f             	mov    BYTE PTR [di+0x3f],al
     71e:	c3                   	ret
     71f:	ac                   	lods   al,BYTE PTR ds:[si]
     720:	80 3e c4 14 00       	cmp    BYTE PTR ds:0x14c4,0x0
     725:	75 11                	jne    0x738
     727:	80 3e a9 14 07       	cmp    BYTE PTR ds:0x14a9,0x7
     72c:	72 0a                	jb     0x738
     72e:	32 ff                	xor    bh,bh
     730:	8a d8                	mov    bl,al
     732:	81 c3 85 14          	add    bx,0x1485
     736:	8a 07                	mov    al,BYTE PTR [bx]
     738:	2c 40                	sub    al,0x40
     73a:	73 02                	jae    0x73e
     73c:	32 c0                	xor    al,al
     73e:	88 45 12             	mov    BYTE PTR [di+0x12],al
     741:	c3                   	ret
     742:	ac                   	lods   al,BYTE PTR ds:[si]
     743:	8a d8                	mov    bl,al
     745:	a1 bc 14             	mov    ax,ds:0x14bc
     748:	f6 db                	neg    bl
     74a:	32 ff                	xor    bh,bh
     74c:	f7 e3                	mul    bx
     74e:	73 03                	jae    0x753
     750:	b8 ff ff             	mov    ax,0xffff
     753:	a3 cc 14             	mov    ds:0x14cc,ax
     756:	c3                   	ret
     757:	c6 06 aa 14 01       	mov    BYTE PTR ds:0x14aa,0x1
     75c:	c3                   	ret
     75d:	ad                   	lods   ax,WORD PTR ds:[si]
     75e:	80 3e c4 14 00       	cmp    BYTE PTR ds:0x14c4,0x0
     763:	75 09                	jne    0x76e
     765:	80 3e a9 14 07       	cmp    BYTE PTR ds:0x14a9,0x7
     76a:	72 02                	jb     0x76e
     76c:	d1 f8                	sar    ax,1
     76e:	80 3e c4 14 02       	cmp    BYTE PTR ds:0x14c4,0x2
     773:	74 02                	je     0x777
     775:	d1 f8                	sar    ax,1
     777:	89 45 08             	mov    WORD PTR [di+0x8],ax
     77a:	c3                   	ret
     77b:	ad                   	lods   ax,WORD PTR ds:[si]
     77c:	80 3e c4 14 00       	cmp    BYTE PTR ds:0x14c4,0x0
     781:	75 09                	jne    0x78c
     783:	80 3e a9 14 07       	cmp    BYTE PTR ds:0x14a9,0x7
     788:	72 02                	jb     0x78c
     78a:	d1 f8                	sar    ax,1
     78c:	80 3e c4 14 02       	cmp    BYTE PTR ds:0x14c4,0x2
     791:	74 02                	je     0x795
     793:	d1 f8                	sar    ax,1
     795:	01 45 08             	add    WORD PTR [di+0x8],ax
     798:	c3                   	ret
     799:	ad                   	lods   ax,WORD PTR ds:[si]
     79a:	8b d8                	mov    bx,ax
     79c:	a1 c6 14             	mov    ax,ds:0x14c6
     79f:	81 ff 8c 17          	cmp    di,0x178c
     7a3:	75 03                	jne    0x7a8
     7a5:	a1 ca 14             	mov    ax,ds:0x14ca
     7a8:	03 d8                	add    bx,ax
     7aa:	43                   	inc    bx
     7ab:	c6 07 00             	mov    BYTE PTR [bx],0x0
     7ae:	c3                   	ret
     7af:	ac                   	lods   al,BYTE PTR ds:[si]
     7b0:	0a c0                	or     al,al
     7b2:	74 0c                	je     0x7c0
     7b4:	8a e0                	mov    ah,al
     7b6:	fe 04                	inc    BYTE PTR [si]
     7b8:	ac                   	lods   al,BYTE PTR ds:[si]
     7b9:	3a e0                	cmp    ah,al
     7bb:	75 08                	jne    0x7c5
     7bd:	46                   	inc    si
     7be:	46                   	inc    si
     7bf:	c3                   	ret
     7c0:	46                   	inc    si
     7c1:	c6 45 32 01          	mov    BYTE PTR [di+0x32],0x1
     7c5:	ad                   	lods   ax,WORD PTR ds:[si]
     7c6:	40                   	inc    ax
     7c7:	40                   	inc    ax
     7c8:	8b 1e c6 14          	mov    bx,WORD PTR ds:0x14c6
     7cc:	81 ff 8c 17          	cmp    di,0x178c
     7d0:	75 04                	jne    0x7d6
     7d2:	8b 1e ca 14          	mov    bx,WORD PTR ds:0x14ca
     7d6:	03 c3                	add    ax,bx
     7d8:	8b f0                	mov    si,ax
     7da:	c3                   	ret
     7db:	ad                   	lods   ax,WORD PTR ds:[si]
     7dc:	8b d8                	mov    bx,ax
     7de:	a1 c6 14             	mov    ax,ds:0x14c6
     7e1:	81 ff 8c 17          	cmp    di,0x178c
     7e5:	75 03                	jne    0x7ea
     7e7:	a1 ca 14             	mov    ax,ds:0x14ca
     7ea:	03 d8                	add    bx,ax
     7ec:	8a 17                	mov    dl,BYTE PTR [bx]
     7ee:	fe ca                	dec    dl
     7f0:	43                   	inc    bx
     7f1:	3a 17                	cmp    dl,BYTE PTR [bx]
     7f3:	74 01                	je     0x7f6
     7f5:	c3                   	ret
     7f6:	83 c3 03             	add    bx,0x3
     7f9:	8b f3                	mov    si,bx
     7fb:	c3                   	ret
     7fc:	89 75 02             	mov    WORD PTR [di+0x2],si
     7ff:	c3                   	ret
     800:	ac                   	lods   al,BYTE PTR ds:[si]
     801:	88 45 13             	mov    BYTE PTR [di+0x13],al
     804:	c3                   	ret
     805:	ac                   	lods   al,BYTE PTR ds:[si]
     806:	02 45 13             	add    al,BYTE PTR [di+0x13]
     809:	88 45 13             	mov    BYTE PTR [di+0x13],al
     80c:	c3                   	ret
     80d:	8a 45 12             	mov    al,BYTE PTR [di+0x12]
     810:	04 04                	add    al,0x4
     812:	3c 40                	cmp    al,0x40
     814:	72 02                	jb     0x818
     816:	b0 3f                	mov    al,0x3f
     818:	88 45 12             	mov    BYTE PTR [di+0x12],al
     81b:	c3                   	ret
     81c:	ac                   	lods   al,BYTE PTR ds:[si]
     81d:	80 3e c4 14 00       	cmp    BYTE PTR ds:0x14c4,0x0
     822:	75 0b                	jne    0x82f
     824:	80 3e a9 14 07       	cmp    BYTE PTR ds:0x14a9,0x7
     829:	72 04                	jb     0x82f
     82b:	02 c0                	add    al,al
     82d:	02 c0                	add    al,al
     82f:	02 45 12             	add    al,BYTE PTR [di+0x12]
     832:	eb de                	jmp    0x812
     834:	8a 45 12             	mov    al,BYTE PTR [di+0x12]
     837:	2c 04                	sub    al,0x4
     839:	73 dd                	jae    0x818
     83b:	32 c0                	xor    al,al
     83d:	eb d9                	jmp    0x818
     83f:	ac                   	lods   al,BYTE PTR ds:[si]
     840:	8a e0                	mov    ah,al
     842:	8a 45 12             	mov    al,BYTE PTR [di+0x12]
     845:	80 3e c4 14 00       	cmp    BYTE PTR ds:0x14c4,0x0
     84a:	75 0b                	jne    0x857
     84c:	80 3e a9 14 07       	cmp    BYTE PTR ds:0x14a9,0x7
     851:	72 04                	jb     0x857
     853:	02 e4                	add    ah,ah
     855:	02 e4                	add    ah,ah
     857:	2a c4                	sub    al,ah
     859:	73 bd                	jae    0x818
     85b:	32 c0                	xor    al,al
     85d:	eb b9                	jmp    0x818
     85f:	ac                   	lods   al,BYTE PTR ds:[si]
     860:	88 45 14             	mov    BYTE PTR [di+0x14],al
     863:	88 45 18             	mov    BYTE PTR [di+0x18],al
     866:	ac                   	lods   al,BYTE PTR ds:[si]
     867:	88 45 15             	mov    BYTE PTR [di+0x15],al
     86a:	88 45 19             	mov    BYTE PTR [di+0x19],al
     86d:	ac                   	lods   al,BYTE PTR ds:[si]
     86e:	80 3e c4 14 00       	cmp    BYTE PTR ds:0x14c4,0x0
     873:	75 09                	jne    0x87e
     875:	80 3e a9 14 07       	cmp    BYTE PTR ds:0x14a9,0x7
     87a:	72 02                	jb     0x87e
     87c:	d0 f8                	sar    al,1
     87e:	80 3e c4 14 02       	cmp    BYTE PTR ds:0x14c4,0x2
     883:	74 02                	je     0x887
     885:	d0 f8                	sar    al,1
     887:	88 45 16             	mov    BYTE PTR [di+0x16],al
     88a:	88 45 1a             	mov    BYTE PTR [di+0x1a],al
     88d:	ac                   	lods   al,BYTE PTR ds:[si]
     88e:	88 45 17             	mov    BYTE PTR [di+0x17],al
     891:	88 45 1b             	mov    BYTE PTR [di+0x1b],al
     894:	e9 3a 04             	jmp    0xcd1
     897:	ac                   	lods   al,BYTE PTR ds:[si]
     898:	a8 f8                	test   al,0xf8
     89a:	74 02                	je     0x89e
     89c:	b0 01                	mov    al,0x1
     89e:	24 07                	and    al,0x7
     8a0:	80 65 1c f8          	and    BYTE PTR [di+0x1c],0xf8
     8a4:	08 45 1c             	or     BYTE PTR [di+0x1c],al
     8a7:	e9 27 04             	jmp    0xcd1
     8aa:	ad                   	lods   ax,WORD PTR ds:[si]
     8ab:	8a f0                	mov    dh,al
     8ad:	8a d4                	mov    dl,ah
     8af:	e8 f6 04             	call   0xda8
     8b2:	c3                   	ret
     8b3:	3c 0f                	cmp    al,0xf
     8b5:	75 01                	jne    0x8b8
     8b7:	c3                   	ret
     8b8:	8a 55 13             	mov    dl,BYTE PTR [di+0x13]
     8bb:	0a d2                	or     dl,dl
     8bd:	74 f8                	je     0x8b7
     8bf:	8a d8                	mov    bl,al
     8c1:	80 e3 0f             	and    bl,0xf
     8c4:	24 f0                	and    al,0xf0
     8c6:	d0 c8                	ror    al,1
     8c8:	d0 c8                	ror    al,1
     8ca:	d0 c8                	ror    al,1
     8cc:	d0 c8                	ror    al,1
     8ce:	8a f8                	mov    bh,al
     8d0:	f6 c2 80             	test   dl,0x80
     8d3:	74 18                	je     0x8ed
     8d5:	02 da                	add    bl,dl
     8d7:	72 07                	jb     0x8e0
     8d9:	fe cf                	dec    bh
     8db:	80 c3 0c             	add    bl,0xc
     8de:	73 f9                	jae    0x8d9
     8e0:	8a c7                	mov    al,bh
     8e2:	d0 c8                	ror    al,1
     8e4:	d0 c8                	ror    al,1
     8e6:	d0 c8                	ror    al,1
     8e8:	d0 c8                	ror    al,1
     8ea:	0a c3                	or     al,bl
     8ec:	c3                   	ret
     8ed:	02 da                	add    bl,dl
     8ef:	80 fb 0c             	cmp    bl,0xc
     8f2:	72 07                	jb     0x8fb
     8f4:	fe c7                	inc    bh
     8f6:	80 eb 0c             	sub    bl,0xc
     8f9:	eb f4                	jmp    0x8ef
     8fb:	8a c7                	mov    al,bh
     8fd:	d0 c8                	ror    al,1
     8ff:	d0 c8                	ror    al,1
     901:	d0 c8                	ror    al,1
     903:	d0 c8                	ror    al,1
     905:	0a c3                	or     al,bl
     907:	c3                   	ret
     908:	8a e0                	mov    ah,al
     90a:	80 e4 0f             	and    ah,0xf
     90d:	80 fc 0f             	cmp    ah,0xf
     910:	74 1c                	je     0x92e
     912:	8a e8                	mov    ch,al
     914:	d0 cd                	ror    ch,1
     916:	d0 cd                	ror    ch,1
     918:	80 e5 1c             	and    ch,0x1c
     91b:	8a d8                	mov    bl,al
     91d:	80 e3 0f             	and    bl,0xf
     920:	b7 00                	mov    bh,0x0
     922:	03 db                	add    bx,bx
     924:	8b 87 64 14          	mov    ax,WORD PTR [bx+0x1464]
     928:	0a e5                	or     ah,ch
     92a:	89 45 06             	mov    WORD PTR [di+0x6],ax
     92d:	c3                   	ret
     92e:	c7 45 06 00 00       	mov    WORD PTR [di+0x6],0x0
     933:	c3                   	ret
     934:	8b 45 06             	mov    ax,WORD PTR [di+0x6]
     937:	0b c0                	or     ax,ax
     939:	75 01                	jne    0x93c
     93b:	c3                   	ret
     93c:	8b c8                	mov    cx,ax
     93e:	81 e1 00 1c          	and    cx,0x1c00
     942:	80 e4 03             	and    ah,0x3
     945:	03 45 0c             	add    ax,WORD PTR [di+0xc]
     948:	f6 45 1c 01          	test   BYTE PTR [di+0x1c],0x1
     94c:	74 03                	je     0x951
     94e:	03 45 0a             	add    ax,WORD PTR [di+0xa]
     951:	03 45 08             	add    ax,WORD PTR [di+0x8]
     954:	e8 26 00             	call   0x97d
     957:	8a 36 a9 14          	mov    dh,BYTE PTR ds:0x14a9
     95b:	0b c1                	or     ax,cx
     95d:	80 7d 3c 00          	cmp    BYTE PTR [di+0x3c],0x0
     961:	75 03                	jne    0x966
     963:	80 cc 20             	or     ah,0x20
     966:	80 c6 9f             	add    dh,0x9f
     969:	8a d0                	mov    dl,al
     96b:	9c                   	pushf
     96c:	fa                   	cli
     96d:	e8 38 04             	call   0xda8
     970:	80 c6 10             	add    dh,0x10
     973:	8a d4                	mov    dl,ah
     975:	88 55 39             	mov    BYTE PTR [di+0x39],dl
     978:	e8 2d 04             	call   0xda8
     97b:	9d                   	popf
     97c:	c3                   	ret
     97d:	0b c0                	or     ax,ax
     97f:	78 20                	js     0x9a1
     981:	3d 59 01             	cmp    ax,0x159
     984:	72 1b                	jb     0x9a1
     986:	3d b2 02             	cmp    ax,0x2b2
     989:	72 26                	jb     0x9b1
     98b:	81 c1 00 04          	add    cx,0x400
     98f:	81 f9 00 20          	cmp    cx,0x2000
     993:	74 05                	je     0x99a
     995:	2d 59 01             	sub    ax,0x159
     998:	eb e3                	jmp    0x97d
     99a:	b9 00 1c             	mov    cx,0x1c00
     99d:	b8 b2 02             	mov    ax,0x2b2
     9a0:	c3                   	ret
     9a1:	81 e9 00 04          	sub    cx,0x400
     9a5:	72 05                	jb     0x9ac
     9a7:	05 59 01             	add    ax,0x159
     9aa:	eb d1                	jmp    0x97d
     9ac:	33 c9                	xor    cx,cx
     9ae:	b8 59 01             	mov    ax,0x159
     9b1:	c3                   	ret
     9b2:	8a 45 1d             	mov    al,BYTE PTR [di+0x1d]
     9b5:	0a c0                	or     al,al
     9b7:	74 04                	je     0x9bd
     9b9:	fe c8                	dec    al
     9bb:	eb 03                	jmp    0x9c0
     9bd:	8a 45 12             	mov    al,BYTE PTR [di+0x12]
     9c0:	8a c8                	mov    cl,al
     9c2:	81 ff 8c 17          	cmp    di,0x178c
     9c6:	74 1a                	je     0x9e2
     9c8:	a0 e7 14             	mov    al,ds:0x14e7
     9cb:	0a c0                	or     al,al
     9cd:	74 06                	je     0x9d5
     9cf:	f6 d8                	neg    al
     9d1:	f6 e1                	mul    cl
     9d3:	8a cc                	mov    cl,ah
     9d5:	a0 f1 14             	mov    al,ds:0x14f1
     9d8:	3c 02                	cmp    al,0x2
     9da:	72 06                	jb     0x9e2
     9dc:	f6 d8                	neg    al
     9de:	f6 e1                	mul    cl
     9e0:	8a cc                	mov    cl,ah
     9e2:	32 ff                	xor    bh,bh
     9e4:	b3 ff                	mov    bl,0xff
     9e6:	33 c0                	xor    ax,ax
     9e8:	0a c9                	or     cl,cl
     9ea:	74 0e                	je     0x9fa
     9ec:	f6 45 1c 02          	test   BYTE PTR [di+0x1c],0x2
     9f0:	74 08                	je     0x9fa
     9f2:	8a 7d 3d             	mov    bh,BYTE PTR [di+0x3d]
     9f5:	22 fb                	and    bh,bl
     9f7:	8b 45 0a             	mov    ax,WORD PTR [di+0xa]
     9fa:	f6 d1                	not    cl
     9fc:	80 e1 3f             	and    cl,0x3f
     9ff:	22 5d 33             	and    bl,BYTE PTR [di+0x33]
     a02:	53                   	push   bx
     a03:	33 db                	xor    bx,bx
     a05:	8a 1e a9 14          	mov    bl,BYTE PTR ds:0x14a9
     a09:	81 c3 7b 14          	add    bx,0x147b
     a0d:	8a 37                	mov    dh,BYTE PTR [bx]
     a0f:	80 c6 40             	add    dh,0x40
     a12:	5b                   	pop    bx
     a13:	8a 55 34             	mov    dl,BYTE PTR [di+0x34]
     a16:	e8 0a 00             	call   0xa23
     a19:	80 c6 03             	add    dh,0x3
     a1c:	8a 55 35             	mov    dl,BYTE PTR [di+0x35]
     a1f:	e8 01 00             	call   0xa23
     a22:	c3                   	ret
     a23:	8a ea                	mov    ch,dl
     a25:	80 e5 c0             	and    ch,0xc0
     a28:	80 e2 3f             	and    dl,0x3f
     a2b:	d0 c7                	rol    bh,1
     a2d:	72 13                	jb     0xa42
     a2f:	d0 c3                	rol    bl,1
     a31:	72 01                	jb     0xa34
     a33:	c3                   	ret
     a34:	02 d1                	add    dl,cl
     a36:	80 fa 40             	cmp    dl,0x40
     a39:	72 02                	jb     0xa3d
     a3b:	b2 3f                	mov    dl,0x3f
     a3d:	0a d5                	or     dl,ch
     a3f:	e9 66 03             	jmp    0xda8
     a42:	d0 c3                	rol    bl,1
     a44:	73 0e                	jae    0xa54
     a46:	02 d1                	add    dl,cl
     a48:	80 fa 40             	cmp    dl,0x40
     a4b:	72 07                	jb     0xa54
     a4d:	b2 3f                	mov    dl,0x3f
     a4f:	0a d5                	or     dl,ch
     a51:	e9 54 03             	jmp    0xda8
     a54:	8a ee                	mov    ch,dh
     a56:	32 f6                	xor    dh,dh
     a58:	2b d0                	sub    dx,ax
     a5a:	79 09                	jns    0xa65
     a5c:	8a f5                	mov    dh,ch
     a5e:	32 d2                	xor    dl,dl
     a60:	0a d5                	or     dl,ch
     a62:	e9 43 03             	jmp    0xda8
     a65:	83 fa 40             	cmp    dx,0x40
     a68:	8a f5                	mov    dh,ch
     a6a:	72 02                	jb     0xa6e
     a6c:	b2 3f                	mov    dl,0x3f
     a6e:	0a d5                	or     dl,ch
     a70:	e9 35 03             	jmp    0xda8
     a73:	83 7d 06 00          	cmp    WORD PTR [di+0x6],0x0
     a77:	75 01                	jne    0xa7a
     a79:	c3                   	ret
     a7a:	b6 af                	mov    dh,0xaf
     a7c:	02 36 a9 14          	add    dh,BYTE PTR ds:0x14a9
     a80:	8a 55 39             	mov    dl,BYTE PTR [di+0x39]
     a83:	80 e2 1f             	and    dl,0x1f
     a86:	e9 1f 03             	jmp    0xda8
     a89:	e8 d0 00             	call   0xb5c
     a8c:	e8 8d 00             	call   0xb1c
     a8f:	b6 bf                	mov    dh,0xbf
     a91:	02 36 a9 14          	add    dh,BYTE PTR ds:0x14a9
     a95:	8a 57 08             	mov    dl,BYTE PTR [bx+0x8]
     a98:	e8 0d 03             	call   0xda8
     a9b:	80 e2 01             	and    dl,0x1
     a9e:	8a c2                	mov    al,dl
     aa0:	02 c0                	add    al,al
     aa2:	fe c0                	inc    al
     aa4:	d0 c8                	ror    al,1
     aa6:	d0 c8                	ror    al,1
     aa8:	f6 45 3d 0f          	test   BYTE PTR [di+0x3d],0xf
     aac:	75 03                	jne    0xab1
     aae:	88 45 3d             	mov    BYTE PTR [di+0x3d],al
     ab1:	88 45 33             	mov    BYTE PTR [di+0x33],al
     ab4:	8a e0                	mov    ah,al
     ab6:	f6 d4                	not    ah
     ab8:	53                   	push   bx
     ab9:	32 ff                	xor    bh,bh
     abb:	8a 1e a9 14          	mov    bl,BYTE PTR ds:0x14a9
     abf:	81 c3 7b 14          	add    bx,0x147b
     ac3:	8a 37                	mov    dh,BYTE PTR [bx]
     ac5:	80 c6 20             	add    dh,0x20
     ac8:	5b                   	pop    bx
     ac9:	8a 17                	mov    dl,BYTE PTR [bx]
     acb:	43                   	inc    bx
     acc:	e8 d9 02             	call   0xda8
     acf:	80 c6 03             	add    dh,0x3
     ad2:	8a 17                	mov    dl,BYTE PTR [bx]
     ad4:	43                   	inc    bx
     ad5:	e8 d0 02             	call   0xda8
     ad8:	80 c6 1d             	add    dh,0x1d
     adb:	8a 17                	mov    dl,BYTE PTR [bx]
     add:	43                   	inc    bx
     ade:	d0 c4                	rol    ah,1
     ae0:	73 03                	jae    0xae5
     ae2:	e8 c3 02             	call   0xda8
     ae5:	80 c6 03             	add    dh,0x3
     ae8:	8a 17                	mov    dl,BYTE PTR [bx]
     aea:	43                   	inc    bx
     aeb:	d0 c4                	rol    ah,1
     aed:	73 03                	jae    0xaf2
     aef:	e8 b6 02             	call   0xda8
     af2:	80 c6 1d             	add    dh,0x1d
     af5:	8a 17                	mov    dl,BYTE PTR [bx]
     af7:	43                   	inc    bx
     af8:	e8 ad 02             	call   0xda8
     afb:	80 c6 03             	add    dh,0x3
     afe:	8a 17                	mov    dl,BYTE PTR [bx]
     b00:	43                   	inc    bx
     b01:	e8 a4 02             	call   0xda8
     b04:	80 c6 1d             	add    dh,0x1d
     b07:	8a 17                	mov    dl,BYTE PTR [bx]
     b09:	43                   	inc    bx
     b0a:	e8 9b 02             	call   0xda8
     b0d:	80 c6 03             	add    dh,0x3
     b10:	8a 17                	mov    dl,BYTE PTR [bx]
     b12:	e8 93 02             	call   0xda8
     b15:	8b 47 fb             	mov    ax,WORD PTR [bx-0x5]
     b18:	89 45 34             	mov    WORD PTR [di+0x34],ax
     b1b:	c3                   	ret
     b1c:	81 ff 8c 17          	cmp    di,0x178c
     b20:	74 25                	je     0xb47
     b22:	80 3e c4 14 02       	cmp    BYTE PTR ds:0x14c4,0x2
     b27:	74 04                	je     0xb2d
     b29:	bb 96 14             	mov    bx,0x1496
     b2c:	c3                   	ret
     b2d:	80 3e eb 14 00       	cmp    BYTE PTR ds:0x14eb,0x0
     b32:	75 19                	jne    0xb4d
     b34:	8b 1e c8 14          	mov    bx,WORD PTR ds:0x14c8
     b38:	8a c2                	mov    al,dl
     b3a:	32 e4                	xor    ah,ah
     b3c:	03 c0                	add    ax,ax
     b3e:	03 c0                	add    ax,ax
     b40:	03 c0                	add    ax,ax
     b42:	03 c0                	add    ax,ax
     b44:	03 d8                	add    bx,ax
     b46:	c3                   	ret
     b47:	8b 1e ad 14          	mov    bx,WORD PTR ds:0x14ad
     b4b:	eb 04                	jmp    0xb51
     b4d:	8b 1e de 14          	mov    bx,WORD PTR ds:0x14de
     b51:	38 17                	cmp    BYTE PTR [bx],dl
     b53:	74 05                	je     0xb5a
     b55:	83 c3 0a             	add    bx,0xa
     b58:	eb f7                	jmp    0xb51
     b5a:	43                   	inc    bx
     b5b:	c3                   	ret
     b5c:	52                   	push   dx
     b5d:	53                   	push   bx
     b5e:	32 ff                	xor    bh,bh
     b60:	8a 1e a9 14          	mov    bl,BYTE PTR ds:0x14a9
     b64:	81 c3 7b 14          	add    bx,0x147b
     b68:	8a 37                	mov    dh,BYTE PTR [bx]
     b6a:	80 c6 40             	add    dh,0x40
     b6d:	5b                   	pop    bx
     b6e:	b2 3f                	mov    dl,0x3f
     b70:	e8 35 02             	call   0xda8
     b73:	80 c6 03             	add    dh,0x3
     b76:	e8 2f 02             	call   0xda8
     b79:	80 c6 1d             	add    dh,0x1d
     b7c:	b2 0f                	mov    dl,0xf
     b7e:	e8 27 02             	call   0xda8
     b81:	80 c6 03             	add    dh,0x3
     b84:	e8 21 02             	call   0xda8
     b87:	80 c6 1d             	add    dh,0x1d
     b8a:	e8 1b 02             	call   0xda8
     b8d:	80 c6 03             	add    dh,0x3
     b90:	e8 15 02             	call   0xda8
     b93:	e8 e4 fe             	call   0xa7a
     b96:	5a                   	pop    dx
     b97:	c3                   	ret
     b98:	80 7d 14 00          	cmp    BYTE PTR [di+0x14],0x0
     b9c:	74 04                	je     0xba2
     b9e:	fe 4d 14             	dec    BYTE PTR [di+0x14]
     ba1:	c3                   	ret
     ba2:	f6 45 2e 02          	test   BYTE PTR [di+0x2e],0x2
     ba6:	74 12                	je     0xbba
     ba8:	8a 2e f5 14          	mov    ch,BYTE PTR ds:0x14f5
     bac:	2a 2e af 14          	sub    ch,BYTE PTR ds:0x14af
     bb0:	74 ef                	je     0xba1
     bb2:	e8 05 00             	call   0xbba
     bb5:	fe cd                	dec    ch
     bb7:	75 f9                	jne    0xbb2
     bb9:	c3                   	ret
     bba:	80 7d 3a 02          	cmp    BYTE PTR [di+0x3a],0x2
     bbe:	74 69                	je     0xc29
     bc0:	80 7d 15 01          	cmp    BYTE PTR [di+0x15],0x1
     bc4:	74 04                	je     0xbca
     bc6:	fe 4d 15             	dec    BYTE PTR [di+0x15]
     bc9:	c3                   	ret
     bca:	8a 45 19             	mov    al,BYTE PTR [di+0x19]
     bcd:	88 45 15             	mov    BYTE PTR [di+0x15],al
     bd0:	80 7d 3a 00          	cmp    BYTE PTR [di+0x3a],0x0
     bd4:	75 2c                	jne    0xc02
     bd6:	8a 45 16             	mov    al,BYTE PTR [di+0x16]
     bd9:	98                   	cbw
     bda:	01 45 0a             	add    WORD PTR [di+0xa],ax
     bdd:	75 03                	jne    0xbe2
     bdf:	e8 81 00             	call   0xc63
     be2:	8a 45 17             	mov    al,BYTE PTR [di+0x17]
     be5:	3c ff                	cmp    al,0xff
     be7:	74 15                	je     0xbfe
     be9:	fe c8                	dec    al
     beb:	75 11                	jne    0xbfe
     bed:	8a 45 1b             	mov    al,BYTE PTR [di+0x1b]
     bf0:	02 c0                	add    al,al
     bf2:	88 45 17             	mov    BYTE PTR [di+0x17],al
     bf5:	8a 45 16             	mov    al,BYTE PTR [di+0x16]
     bf8:	f6 d8                	neg    al
     bfa:	88 45 16             	mov    BYTE PTR [di+0x16],al
     bfd:	c3                   	ret
     bfe:	88 45 17             	mov    BYTE PTR [di+0x17],al
     c01:	c3                   	ret
     c02:	80 7d 3a 01          	cmp    BYTE PTR [di+0x3a],0x1
     c06:	75 41                	jne    0xc49
     c08:	8a 45 16             	mov    al,BYTE PTR [di+0x16]
     c0b:	98                   	cbw
     c0c:	01 45 0a             	add    WORD PTR [di+0xa],ax
     c0f:	8a 45 17             	mov    al,BYTE PTR [di+0x17]
     c12:	3c ff                	cmp    al,0xff
     c14:	74 0f                	je     0xc25
     c16:	fe c8                	dec    al
     c18:	75 0b                	jne    0xc25
     c1a:	f7 5d 0a             	neg    WORD PTR [di+0xa]
     c1d:	e8 43 00             	call   0xc63
     c20:	8a 45 1b             	mov    al,BYTE PTR [di+0x1b]
     c23:	02 c0                	add    al,al
     c25:	88 45 17             	mov    BYTE PTR [di+0x17],al
     c28:	c3                   	ret
     c29:	8a 45 16             	mov    al,BYTE PTR [di+0x16]
     c2c:	f6 6d 17             	imul   BYTE PTR [di+0x17]
     c2f:	89 45 0a             	mov    WORD PTR [di+0xa],ax
     c32:	80 7d 15 01          	cmp    BYTE PTR [di+0x15],0x1
     c36:	74 04                	je     0xc3c
     c38:	fe 4d 15             	dec    BYTE PTR [di+0x15]
     c3b:	c3                   	ret
     c3c:	8a 45 19             	mov    al,BYTE PTR [di+0x19]
     c3f:	88 45 15             	mov    BYTE PTR [di+0x15],al
     c42:	e8 1e 00             	call   0xc63
     c45:	f6 5d 16             	neg    BYTE PTR [di+0x16]
     c48:	c3                   	ret
     c49:	8a 45 16             	mov    al,BYTE PTR [di+0x16]
     c4c:	0a c0                	or     al,al
     c4e:	79 02                	jns    0xc52
     c50:	f6 d8                	neg    al
     c52:	f6 65 17             	mul    BYTE PTR [di+0x17]
     c55:	50                   	push   ax
     c56:	51                   	push   cx
     c57:	03 c0                	add    ax,ax
     c59:	e8 2b 00             	call   0xc87
     c5c:	59                   	pop    cx
     c5d:	5b                   	pop    bx
     c5e:	2b c3                	sub    ax,bx
     c60:	89 45 0a             	mov    WORD PTR [di+0xa],ax
     c63:	fe 4d 1f             	dec    BYTE PTR [di+0x1f]
     c66:	75 1e                	jne    0xc86
     c68:	8a 45 20             	mov    al,BYTE PTR [di+0x20]
     c6b:	88 45 1f             	mov    BYTE PTR [di+0x1f],al
     c6e:	8a 45 16             	mov    al,BYTE PTR [di+0x16]
     c71:	0a c0                	or     al,al
     c73:	79 05                	jns    0xc7a
     c75:	2a 45 1e             	sub    al,BYTE PTR [di+0x1e]
     c78:	eb 03                	jmp    0xc7d
     c7a:	02 45 1e             	add    al,BYTE PTR [di+0x1e]
     c7d:	70 07                	jo     0xc86
     c7f:	3c 80                	cmp    al,0x80
     c81:	74 03                	je     0xc86
     c83:	88 45 16             	mov    BYTE PTR [di+0x16],al
     c86:	c3                   	ret
     c87:	8b c8                	mov    cx,ax
     c89:	b8 03 01             	mov    ax,0x103
     c8c:	f7 26 a1 0c          	mul    WORD PTR ds:0xca1
     c90:	83 c0 03             	add    ax,0x3
     c93:	25 ff 7f             	and    ax,0x7fff
     c96:	a3 a1 0c             	mov    ds:0xca1,ax
     c99:	f7 e1                	mul    cx
     c9b:	bb ff 7f             	mov    bx,0x7fff
     c9e:	f7 f3                	div    bx
     ca0:	c3                   	ret
     ca1:	00 00                	add    BYTE PTR [bx+si],al
     ca3:	8a e0                	mov    ah,al
     ca5:	80 e4 0f             	and    ah,0xf
     ca8:	80 fc 0f             	cmp    ah,0xf
     cab:	75 06                	jne    0xcb3
     cad:	c6 06 aa 14 00       	mov    BYTE PTR ds:0x14aa,0x0
     cb2:	c3                   	ret
     cb3:	c7 45 0c 00 00       	mov    WORD PTR [di+0xc],0x0
     cb8:	80 3e aa 14 01       	cmp    BYTE PTR ds:0x14aa,0x1
     cbd:	75 06                	jne    0xcc5
     cbf:	c6 06 aa 14 00       	mov    BYTE PTR ds:0x14aa,0x0
     cc4:	c3                   	ret
     cc5:	f6 45 1c 03          	test   BYTE PTR [di+0x1c],0x3
     cc9:	74 2a                	je     0xcf5
     ccb:	f6 45 1c 04          	test   BYTE PTR [di+0x1c],0x4
     ccf:	75 24                	jne    0xcf5
     cd1:	c7 45 0a 00 00       	mov    WORD PTR [di+0xa],0x0
     cd6:	57                   	push   di
     cd7:	56                   	push   si
     cd8:	be 18 00             	mov    si,0x18
     cdb:	03 f7                	add    si,di
     cdd:	83 c7 14             	add    di,0x14
     ce0:	a5                   	movs   WORD PTR es:[di],WORD PTR ds:[si]
     ce1:	a5                   	movs   WORD PTR es:[di],WORD PTR ds:[si]
     ce2:	5e                   	pop    si
     ce3:	5f                   	pop    di
     ce4:	80 7d 3a 02          	cmp    BYTE PTR [di+0x3a],0x2
     ce8:	75 0b                	jne    0xcf5
     cea:	80 7d 14 00          	cmp    BYTE PTR [di+0x14],0x0
     cee:	75 05                	jne    0xcf5
     cf0:	50                   	push   ax
     cf1:	e8 a4 fe             	call   0xb98
     cf4:	58                   	pop    ax
     cf5:	c3                   	ret
     cf6:	80 3e 19 15 01       	cmp    BYTE PTR ds:0x1519,0x1
     cfb:	74 29                	je     0xd26
     cfd:	a0 f0 14             	mov    al,ds:0x14f0
     d00:	0a c0                	or     al,al
     d02:	74 22                	je     0xd26
     d04:	78 21                	js     0xd27
     d06:	02 06 f1 14          	add    al,BYTE PTR ds:0x14f1
     d0a:	72 04                	jb     0xd10
     d0c:	a2 f1 14             	mov    ds:0x14f1,al
     d0f:	c3                   	ret
     d10:	c6 06 f1 14 ff       	mov    BYTE PTR ds:0x14f1,0xff
     d15:	c6 06 f0 14 00       	mov    BYTE PTR ds:0x14f0,0x0
     d1a:	80 3e 1a 15 01       	cmp    BYTE PTR ds:0x151a,0x1
     d1f:	75 05                	jne    0xd26
     d21:	80 0e b0 14 02       	or     BYTE PTR ds:0x14b0,0x2
     d26:	c3                   	ret
     d27:	02 06 f1 14          	add    al,BYTE PTR ds:0x14f1
     d2b:	73 04                	jae    0xd31
     d2d:	a2 f1 14             	mov    ds:0x14f1,al
     d30:	c3                   	ret
     d31:	c6 06 f1 14 00       	mov    BYTE PTR ds:0x14f1,0x0
     d36:	c6 06 f0 14 00       	mov    BYTE PTR ds:0x14f0,0x0
     d3b:	c3                   	ret
     d3c:	9c                   	pushf
     d3d:	fa                   	cli
     d3e:	b3 c8                	mov    bl,0xc8
     d40:	e8 02 fa             	call   0x745
     d43:	e8 50 06             	call   0x1396
     d46:	9d                   	popf
     d47:	32 c0                	xor    al,al
     d49:	a2 f4 14             	mov    ds:0x14f4,al
     d4c:	a2 f2 14             	mov    ds:0x14f2,al
     d4f:	c6 06 f3 14 60       	mov    BYTE PTR ds:0x14f3,0x60
     d54:	c3                   	ret
     d55:	ba 0f 60             	mov    dx,0x600f
     d58:	b9 16 00             	mov    cx,0x16
     d5b:	80 3e fa 14 01       	cmp    BYTE PTR ds:0x14fa,0x1
     d60:	75 03                	jne    0xd65
     d62:	b9 12 00             	mov    cx,0x12
     d65:	e8 40 00             	call   0xda8
     d68:	80 c6 20             	add    dh,0x20
     d6b:	e8 3a 00             	call   0xda8
     d6e:	80 ee 1f             	sub    dh,0x1f
     d71:	e2 f2                	loop   0xd65
     d73:	80 3e fa 14 01       	cmp    BYTE PTR ds:0x14fa,0x1
     d78:	75 18                	jne    0xd92
     d7a:	ba 0f 73             	mov    dx,0x730f
     d7d:	e8 28 00             	call   0xda8
     d80:	ba 0f 74             	mov    dx,0x740f
     d83:	e8 22 00             	call   0xda8
     d86:	ba 0f 93             	mov    dx,0x930f
     d89:	e8 1c 00             	call   0xda8
     d8c:	ba 0f 94             	mov    dx,0x940f
     d8f:	e8 16 00             	call   0xda8
     d92:	ba 00 b0             	mov    dx,0xb000
     d95:	b9 09 00             	mov    cx,0x9
     d98:	80 3e fa 14 01       	cmp    BYTE PTR ds:0x14fa,0x1
     d9d:	75 01                	jne    0xda0
     d9f:	49                   	dec    cx
     da0:	e8 05 00             	call   0xda8
     da3:	fe c6                	inc    dh
     da5:	e2 f9                	loop   0xda0
     da7:	c3                   	ret
     da8:	50                   	push   ax
     da9:	53                   	push   bx
     daa:	51                   	push   cx
     dab:	52                   	push   dx
     dac:	8b da                	mov    bx,dx
     dae:	8b 16 9f 14          	mov    dx,WORD PTR ds:0x149f
     db2:	9c                   	pushf
     db3:	fa                   	cli
     db4:	8b 0e 30 15          	mov    cx,WORD PTR ds:0x1530
     db8:	e2 fe                	loop   0xdb8
     dba:	8a c7                	mov    al,bh
     dbc:	ee                   	out    dx,al
     dbd:	8b 0e 2c 15          	mov    cx,WORD PTR ds:0x152c
     dc1:	e2 fe                	loop   0xdc1
     dc3:	8b 16 a1 14          	mov    dx,WORD PTR ds:0x14a1
     dc7:	8a c3                	mov    al,bl
     dc9:	ee                   	out    dx,al
     dca:	9d                   	popf
     dcb:	5a                   	pop    dx
     dcc:	59                   	pop    cx
     dcd:	5b                   	pop    bx
     dce:	58                   	pop    ax
     dcf:	c3                   	ret
     dd0:	fc                   	cld
     dd1:	06                   	push   es
     dd2:	53                   	push   bx
     dd3:	51                   	push   cx
     dd4:	56                   	push   si
     dd5:	57                   	push   di
     dd6:	8c de                	mov    si,ds
     dd8:	2e ff 36 a3 14       	push   WORD PTR cs:0x14a3
     ddd:	2e 89 36 a3 14       	mov    WORD PTR cs:0x14a3,si
     de2:	8c ce                	mov    si,cs
     de4:	8e de                	mov    ds,si
     de6:	8e c6                	mov    es,si
     de8:	ff 36 a7 14          	push   WORD PTR ds:0x14a7
     dec:	a2 a8 14             	mov    ds:0x14a8,al
     def:	88 26 a7 14          	mov    BYTE PTR ds:0x14a7,ah
     df3:	ff 36 a5 14          	push   WORD PTR ds:0x14a5
     df7:	89 16 a5 14          	mov    WORD PTR ds:0x14a5,dx
     dfb:	8a dc                	mov    bl,ah
     dfd:	32 ff                	xor    bh,bh
     dff:	8a 9f 85 0e          	mov    bl,BYTE PTR [bx+0xe85]
     e03:	d0 cb                	ror    bl,1
     e05:	73 07                	jae    0xe0e
     e07:	80 3e 1d 15 00       	cmp    BYTE PTR ds:0x151d,0x0
     e0c:	75 46                	jne    0xe54
     e0e:	d0 cb                	ror    bl,1
     e10:	73 07                	jae    0xe19
     e12:	80 3e 1e 15 01       	cmp    BYTE PTR ds:0x151e,0x1
     e17:	75 3b                	jne    0xe54
     e19:	80 3e fb 14 01       	cmp    BYTE PTR ds:0x14fb,0x1
     e1e:	74 01                	je     0xe21
     e20:	fb                   	sti
     e21:	02 e4                	add    ah,ah
     e23:	8a dc                	mov    bl,ah
     e25:	8b b7 a6 0e          	mov    si,WORD PTR [bx+0xea6]
     e29:	ff d6                	call   si
     e2b:	8b 16 a5 14          	mov    dx,WORD PTR ds:0x14a5
     e2f:	a1 a3 14             	mov    ax,ds:0x14a3
     e32:	8e d8                	mov    ds,ax
     e34:	2e a0 a8 14          	mov    al,cs:0x14a8
     e38:	2e 8a 26 a7 14       	mov    ah,BYTE PTR cs:0x14a7
     e3d:	2e 8f 06 a5 14       	pop    WORD PTR cs:0x14a5
     e42:	2e 8f 06 a7 14       	pop    WORD PTR cs:0x14a7
     e47:	2e 8f 06 a3 14       	pop    WORD PTR cs:0x14a3
     e4c:	5f                   	pop    di
     e4d:	5e                   	pop    si
     e4e:	59                   	pop    cx
     e4f:	5b                   	pop    bx
     e50:	07                   	pop    es
     e51:	e9 4c f3             	jmp    0x1a0
     e54:	80 3e fb 14 01       	cmp    BYTE PTR ds:0x14fb,0x1
     e59:	74 01                	je     0xe5c
     e5b:	fb                   	sti
     e5c:	8b 16 a5 14          	mov    dx,WORD PTR ds:0x14a5
     e60:	a1 a3 14             	mov    ax,ds:0x14a3
     e63:	8e d8                	mov    ds,ax
     e65:	2e a0 a8 14          	mov    al,cs:0x14a8
     e69:	2e 8a 26 a7 14       	mov    ah,BYTE PTR cs:0x14a7
     e6e:	2e 8f 06 a5 14       	pop    WORD PTR cs:0x14a5
     e73:	2e 8f 06 a7 14       	pop    WORD PTR cs:0x14a7
     e78:	2e 8f 06 a3 14       	pop    WORD PTR cs:0x14a3
     e7d:	5f                   	pop    di
     e7e:	5e                   	pop    si
     e7f:	59                   	pop    cx
     e80:	5b                   	pop    bx
     e81:	07                   	pop    es
     e82:	e9 28 f3             	jmp    0x1ad
     e85:	02 02                	add    al,BYTE PTR [bp+si]
     e87:	00 03                	add    BYTE PTR [bp+di],al
     e89:	03 00                	add    ax,WORD PTR [bx+si]
     e8b:	00 00                	add    BYTE PTR [bx+si],al
     e8d:	00 00                	add    BYTE PTR [bx+si],al
     e8f:	00 00                	add    BYTE PTR [bx+si],al
     e91:	03 03                	add    ax,WORD PTR [bp+di]
     e93:	00 03                	add    BYTE PTR [bp+di],al
     e95:	00 00                	add    BYTE PTR [bx+si],al
     e97:	00 00                	add    BYTE PTR [bx+si],al
     e99:	00 00                	add    BYTE PTR [bx+si],al
     e9b:	00 00                	add    BYTE PTR [bx+si],al
     e9d:	03 00                	add    ax,WORD PTR [bx+si]
     e9f:	03 03                	add    ax,WORD PTR [bp+di]
     ea1:	03 00                	add    ax,WORD PTR [bx+si]
     ea3:	03 00                	add    ax,WORD PTR [bx+si]
     ea5:	00 fd                	add    ch,bh
     ea7:	01 e7                	add    di,sp
     ea9:	02 c9                	add    cl,cl
     eab:	01 9f 11 9f          	add    WORD PTR [bx-0x60ef],bx
     eaf:	11 e8                	adc    ax,bp
     eb1:	0e                   	push   cs
     eb2:	ef                   	out    dx,ax
     eb3:	0e                   	push   cs
     eb4:	fc                   	cld
     eb5:	0e                   	push   cs
     eb6:	14 0f                	adc    al,0xf
     eb8:	21 0f                	and    WORD PTR [bx],cx
     eba:	2c 0f                	sub    al,0xf
     ebc:	08 0f                	or     BYTE PTR [bx],cl
     ebe:	ae                   	scas   al,BYTE PTR es:[di]
     ebf:	11 fb                	adc    bx,di
     ec1:	11 9f 11 9f          	adc    WORD PTR [bx-0x60ef],bx
     ec5:	11 37                	adc    WORD PTR [bx],si
     ec7:	0f 43 0f             	cmovae cx,WORD PTR [bx]
     eca:	9a 11 4a 0f 67       	call   0x670f:0x4a11
     ecf:	0f 9a 11             	setp   BYTE PTR [bx+di]
     ed2:	a0 11 9a             	mov    al,ds:0x9a11
     ed5:	11 9f 11 1c          	adc    WORD PTR [bx+0x1c11],bx
     ed9:	0f 9e 0f             	setle  BYTE PTR [bx]
     edc:	b3 0f                	mov    bl,0xf
     ede:	44                   	inc    sp
     edf:	10 e7                	adc    bh,ah
     ee1:	0f 84 10 84          	je     0x92f5
     ee5:	0f 91 0f             	setno  BYTE PTR [bx]
     ee8:	e8 cf f2             	call   0x1ba
     eeb:	a2 a8 14             	mov    ds:0x14a8,al
     eee:	c3                   	ret
     eef:	8c c8                	mov    ax,cs
     ef1:	a3 a3 14             	mov    ds:0x14a3,ax
     ef4:	a1 c6 14             	mov    ax,ds:0x14c6
     ef7:	48                   	dec    ax
     ef8:	a3 a5 14             	mov    ds:0x14a5,ax
     efb:	c3                   	ret
     efc:	8c c8                	mov    ax,cs
     efe:	a3 a3 14             	mov    ds:0x14a3,ax
     f01:	a1 c8 14             	mov    ax,ds:0x14c8
     f04:	a3 a5 14             	mov    ds:0x14a5,ax
     f07:	c3                   	ret
     f08:	8c c8                	mov    ax,cs
     f0a:	a3 a3 14             	mov    ds:0x14a3,ax
     f0d:	a1 ca 14             	mov    ax,ds:0x14ca
     f10:	a3 a5 14             	mov    ds:0x14a5,ax
     f13:	c3                   	ret
     f14:	2e a0 f1 14          	mov    al,cs:0x14f1
     f18:	a2 a8 14             	mov    ds:0x14a8,al
     f1b:	c3                   	ret
     f1c:	2e a2 f1 14          	mov    cs:0x14f1,al
     f20:	c3                   	ret
     f21:	c6 06 a8 14 03       	mov    BYTE PTR ds:0x14a8,0x3
     f26:	c6 06 a7 14 45       	mov    BYTE PTR ds:0x14a7,0x45
     f2b:	c3                   	ret
     f2c:	e8 90 f2             	call   0x1bf
     f2f:	a2 a8 14             	mov    ds:0x14a8,al
     f32:	88 26 a7 14          	mov    BYTE PTR ds:0x14a7,ah
     f36:	c3                   	ret
     f37:	8c c8                	mov    ax,cs
     f39:	a3 a3 14             	mov    ds:0x14a3,ax
     f3c:	c7 06 a5 14 38 15    	mov    WORD PTR ds:0x14a5,0x1538
     f42:	c3                   	ret
     f43:	a0 f9 14             	mov    al,ds:0x14f9
     f46:	a2 a8 14             	mov    ds:0x14a8,al
     f49:	c3                   	ret
     f4a:	a1 a3 14             	mov    ax,ds:0x14a3
     f4d:	a3 d8 14             	mov    ds:0x14d8,ax
     f50:	8b 1e a5 14          	mov    bx,WORD PTR ds:0x14a5
     f54:	89 1e d6 14          	mov    WORD PTR ds:0x14d6,bx
     f58:	80 0e 23 15 80       	or     BYTE PTR ds:0x1523,0x80
     f5d:	0b c3                	or     ax,bx
     f5f:	75 05                	jne    0xf66
     f61:	80 26 23 15 7f       	and    BYTE PTR ds:0x1523,0x7f
     f66:	c3                   	ret
     f67:	a1 a3 14             	mov    ax,ds:0x14a3
     f6a:	a3 dc 14             	mov    ds:0x14dc,ax
     f6d:	8b 1e a5 14          	mov    bx,WORD PTR ds:0x14a5
     f71:	89 1e da 14          	mov    WORD PTR ds:0x14da,bx
     f75:	80 0e 23 15 40       	or     BYTE PTR ds:0x1523,0x40
     f7a:	0b c3                	or     ax,bx
     f7c:	75 05                	jne    0xf83
     f7e:	80 26 23 15 bf       	and    BYTE PTR ds:0x1523,0xbf
     f83:	c3                   	ret
     f84:	a1 d8 14             	mov    ax,ds:0x14d8
     f87:	a3 a3 14             	mov    ds:0x14a3,ax
     f8a:	a1 d6 14             	mov    ax,ds:0x14d6
     f8d:	a3 a5 14             	mov    ds:0x14a5,ax
     f90:	c3                   	ret
     f91:	a1 dc 14             	mov    ax,ds:0x14dc
     f94:	a3 a3 14             	mov    ds:0x14a3,ax
     f97:	a1 da 14             	mov    ax,ds:0x14da
     f9a:	a3 a5 14             	mov    ds:0x14a5,ax
     f9d:	c3                   	ret
     f9e:	80 3e 18 15 01       	cmp    BYTE PTR ds:0x1518,0x1
     fa3:	75 0d                	jne    0xfb2
     fa5:	c6 06 18 15 00       	mov    BYTE PTR ds:0x1518,0x0
     faa:	c6 06 19 15 01       	mov    BYTE PTR ds:0x1519,0x1
     faf:	e8 a3 fd             	call   0xd55
     fb2:	c3                   	ret
     fb3:	80 3e 18 15 00       	cmp    BYTE PTR ds:0x1518,0x0
     fb8:	75 2c                	jne    0xfe6
     fba:	80 3e 19 15 01       	cmp    BYTE PTR ds:0x1519,0x1
     fbf:	75 25                	jne    0xfe6
     fc1:	b9 09 00             	mov    cx,0x9
     fc4:	bb 48 15             	mov    bx,0x1548
     fc7:	51                   	push   cx
     fc8:	53                   	push   bx
     fc9:	8b 3f                	mov    di,WORD PTR [bx]
     fcb:	8a 55 31             	mov    dl,BYTE PTR [di+0x31]
     fce:	88 0e a9 14          	mov    BYTE PTR ds:0x14a9,cl
     fd2:	e8 b4 fa             	call   0xa89
     fd5:	5b                   	pop    bx
     fd6:	59                   	pop    cx
     fd7:	83 eb 02             	sub    bx,0x2
     fda:	e2 eb                	loop   0xfc7
     fdc:	c6 06 19 15 00       	mov    BYTE PTR ds:0x1519,0x0
     fe1:	c6 06 18 15 01       	mov    BYTE PTR ds:0x1518,0x1
     fe6:	c3                   	ret
     fe7:	8b 36 c6 14          	mov    si,WORD PTR ds:0x14c6
     feb:	83 3c 1a             	cmp    WORD PTR [si],0x1a
     fee:	75 47                	jne    0x1037
     ff0:	83 c6 18             	add    si,0x18
     ff3:	8b 34                	mov    si,WORD PTR [si]
     ff5:	03 36 c6 14          	add    si,WORD PTR ds:0x14c6
     ff9:	83 ee 04             	sub    si,0x4
     ffc:	83 7c 02 40          	cmp    WORD PTR [si+0x2],0x40
    1000:	74 0c                	je     0x100e
    1002:	80 7c 03 fe          	cmp    BYTE PTR [si+0x3],0xfe
    1006:	75 2f                	jne    0x1037
    1008:	80 7c 02 41          	cmp    BYTE PTR [si+0x2],0x41
    100c:	72 29                	jb     0x1037
    100e:	80 7c 02 42          	cmp    BYTE PTR [si+0x2],0x42
    1012:	72 02                	jb     0x1016
    1014:	fe c0                	inc    al
    1016:	8b 34                	mov    si,WORD PTR [si]
    1018:	03 36 c6 14          	add    si,WORD PTR ds:0x14c6
    101c:	fe c0                	inc    al
    101e:	8b 14                	mov    dx,WORD PTR [si]
    1020:	0b d2                	or     dx,dx
    1022:	74 13                	je     0x1037
    1024:	46                   	inc    si
    1025:	46                   	inc    si
    1026:	fe c8                	dec    al
    1028:	75 f4                	jne    0x101e
    102a:	03 16 c6 14          	add    dx,WORD PTR ds:0x14c6
    102e:	8c 0e a3 14          	mov    WORD PTR ds:0x14a3,cs
    1032:	89 16 a5 14          	mov    WORD PTR ds:0x14a5,dx
    1036:	c3                   	ret
    1037:	c7 06 a3 14 00 00    	mov    WORD PTR ds:0x14a3,0x0
    103d:	c7 06 a5 14 00 00    	mov    WORD PTR ds:0x14a5,0x0
    1043:	c3                   	ret
    1044:	80 3e ee 14 ff       	cmp    BYTE PTR ds:0x14ee,0xff
    1049:	74 33                	je     0x107e
    104b:	3a 06 f2 14          	cmp    al,BYTE PTR ds:0x14f2
    104f:	76 29                	jbe    0x107a
    1051:	8a 26 f1 14          	mov    ah,BYTE PTR ds:0x14f1
    1055:	c6 06 f1 14 ff       	mov    BYTE PTR ds:0x14f1,0xff
    105a:	50                   	push   ax
    105b:	9c                   	pushf
    105c:	fa                   	cli
    105d:	e8 bd f2             	call   0x31d
    1060:	e8 1e 03             	call   0x1381
    1063:	9d                   	popf
    1064:	58                   	pop    ax
    1065:	80 3e ee 14 ff       	cmp    BYTE PTR ds:0x14ee,0xff
    106a:	74 12                	je     0x107e
    106c:	3a 06 f2 14          	cmp    al,BYTE PTR ds:0x14f2
    1070:	77 e8                	ja     0x105a
    1072:	88 26 f1 14          	mov    BYTE PTR ds:0x14f1,ah
    1076:	32 c0                	xor    al,al
    1078:	eb 06                	jmp    0x1080
    107a:	b0 01                	mov    al,0x1
    107c:	eb 02                	jmp    0x1080
    107e:	b0 02                	mov    al,0x2
    1080:	a2 a8 14             	mov    ds:0x14a8,al
    1083:	c3                   	ret
    1084:	8a e0                	mov    ah,al
    1086:	80 e4 7f             	and    ah,0x7f
    1089:	80 fc 0a             	cmp    ah,0xa
    108c:	73 33                	jae    0x10c1
    108e:	0a c0                	or     al,al
    1090:	78 30                	js     0x10c2
    1092:	32 ff                	xor    bh,bh
    1094:	8a d8                	mov    bl,al
    1096:	03 db                	add    bx,bx
    1098:	81 c3 38 15          	add    bx,0x1538
    109c:	8b 3f                	mov    di,WORD PTR [bx]
    109e:	8a 55 3b             	mov    dl,BYTE PTR [di+0x3b]
    10a1:	80 4d 3b 01          	or     BYTE PTR [di+0x3b],0x1
    10a5:	0a d2                	or     dl,dl
    10a7:	75 18                	jne    0x10c1
    10a9:	80 3e 18 15 00       	cmp    BYTE PTR ds:0x1518,0x0
    10ae:	74 11                	je     0x10c1
    10b0:	fe c0                	inc    al
    10b2:	3c 0a                	cmp    al,0xa
    10b4:	75 02                	jne    0x10b8
    10b6:	fe c8                	dec    al
    10b8:	9c                   	pushf
    10b9:	fa                   	cli
    10ba:	a2 a9 14             	mov    ds:0x14a9,al
    10bd:	e8 9c fa             	call   0xb5c
    10c0:	9d                   	popf
    10c1:	c3                   	ret
    10c2:	8a c4                	mov    al,ah
    10c4:	32 ff                	xor    bh,bh
    10c6:	8a d8                	mov    bl,al
    10c8:	03 db                	add    bx,bx
    10ca:	81 c3 38 15          	add    bx,0x1538
    10ce:	8b 3f                	mov    di,WORD PTR [bx]
    10d0:	80 7d 3b 00          	cmp    BYTE PTR [di+0x3b],0x0
    10d4:	74 21                	je     0x10f7
    10d6:	80 65 3b fe          	and    BYTE PTR [di+0x3b],0xfe
    10da:	75 1b                	jne    0x10f7
    10dc:	80 3e 18 15 00       	cmp    BYTE PTR ds:0x1518,0x0
    10e1:	74 14                	je     0x10f7
    10e3:	fe c0                	inc    al
    10e5:	3c 0a                	cmp    al,0xa
    10e7:	75 02                	jne    0x10eb
    10e9:	fe c8                	dec    al
    10eb:	8a 55 31             	mov    dl,BYTE PTR [di+0x31]
    10ee:	9c                   	pushf
    10ef:	fa                   	cli
    10f0:	a2 a9 14             	mov    ds:0x14a9,al
    10f3:	e8 93 f9             	call   0xa89
    10f6:	9d                   	popf
    10f7:	c3                   	ret
    10f8:	fc                   	cld
    10f9:	06                   	push   es
    10fa:	53                   	push   bx
    10fb:	51                   	push   cx
    10fc:	56                   	push   si
    10fd:	57                   	push   di
    10fe:	8c db                	mov    bx,ds
    1100:	2e ff 36 a3 14       	push   WORD PTR cs:0x14a3
    1105:	2e 89 1e a3 14       	mov    WORD PTR cs:0x14a3,bx
    110a:	8c cb                	mov    bx,cs
    110c:	8e db                	mov    ds,bx
    110e:	8e c3                	mov    es,bx
    1110:	ff 36 a7 14          	push   WORD PTR ds:0x14a7
    1114:	a2 a8 14             	mov    ds:0x14a8,al
    1117:	88 26 a7 14          	mov    BYTE PTR ds:0x14a7,ah
    111b:	ff 36 a5 14          	push   WORD PTR ds:0x14a5
    111f:	89 16 a5 14          	mov    WORD PTR ds:0x14a5,dx
    1123:	02 e4                	add    ah,ah
    1125:	8a dc                	mov    bl,ah
    1127:	32 ff                	xor    bh,bh
    1129:	8b b7 58 11          	mov    si,WORD PTR [bx+0x1158]
    112d:	ff d6                	call   si
    112f:	8b 16 a5 14          	mov    dx,WORD PTR ds:0x14a5
    1133:	a1 a3 14             	mov    ax,ds:0x14a3
    1136:	8e d8                	mov    ds,ax
    1138:	2e a0 a8 14          	mov    al,cs:0x14a8
    113c:	2e 8a 26 a7 14       	mov    ah,BYTE PTR cs:0x14a7
    1141:	2e 8f 06 a5 14       	pop    WORD PTR cs:0x14a5
    1146:	2e 8f 06 a7 14       	pop    WORD PTR cs:0x14a7
    114b:	2e 8f 06 a3 14       	pop    WORD PTR cs:0x14a3
    1150:	5f                   	pop    di
    1151:	5e                   	pop    si
    1152:	59                   	pop    cx
    1153:	5b                   	pop    bx
    1154:	07                   	pop    es
    1155:	e9 48 f0             	jmp    0x1a0
    1158:	9f                   	lahf
    1159:	11 9f 11 9f          	adc    WORD PTR [bx-0x60ef],bx
    115d:	11 9f 11 9f          	adc    WORD PTR [bx-0x60ef],bx
    1161:	11 9a 11 ef          	adc    WORD PTR [bp+si-0x10ef],bx
    1165:	0e                   	push   cs
    1166:	fc                   	cld
    1167:	0e                   	push   cs
    1168:	9a 11 a7 11 a0       	call   0xa011:0xa711
    116d:	11 08                	adc    WORD PTR [bx+si],cx
    116f:	0f 9f 11             	setg   BYTE PTR [bx+di]
    1172:	9f                   	lahf
    1173:	11 9f 11 9f          	adc    WORD PTR [bx-0x60ef],bx
    1177:	11 37                	adc    WORD PTR [bx],si
    1179:	0f 9a 11             	setp   BYTE PTR [bx+di]
    117c:	9a 11 9f 11 9f       	call   0x9f11:0x9f11
    1181:	11 a0 11 9a          	adc    WORD PTR [bx+si-0x65ef],sp
    1185:	11 9a 11 9f          	adc    WORD PTR [bp+si-0x60ef],bx
    1189:	11 9f 11 9f          	adc    WORD PTR [bx-0x60ef],bx
    118d:	11 9f 11 9f          	adc    WORD PTR [bx-0x60ef],bx
    1191:	11 e7                	adc    di,sp
    1193:	0f 9f 11             	setg   BYTE PTR [bx+di]
    1196:	84 0f                	test   BYTE PTR [bx],cl
    1198:	91                   	xchg   cx,ax
    1199:	0f c6 06 a8 14 ff    	shufps xmm0,XMMWORD PTR ds:0x14a8,0xff
    119f:	c3                   	ret
    11a0:	c6 06 a7 14 ff       	mov    BYTE PTR ds:0x14a7,0xff
    11a5:	eb f3                	jmp    0x119a
    11a7:	c6 06 a7 14 45       	mov    BYTE PTR ds:0x14a7,0x45
    11ac:	eb ec                	jmp    0x119a
    11ae:	9c                   	pushf
    11af:	fa                   	cli
    11b0:	80 3e fa 14 00       	cmp    BYTE PTR ds:0x14fa,0x0
    11b5:	74 05                	je     0x11bc
    11b7:	50                   	push   ax
    11b8:	e8 40 00             	call   0x11fb
    11bb:	58                   	pop    ax
    11bc:	a2 f9 14             	mov    ds:0x14f9,al
    11bf:	c6 06 fa 14 01       	mov    BYTE PTR ds:0x14fa,0x1
    11c4:	bf 4c 17             	mov    di,0x174c
    11c7:	c6 06 a9 14 09       	mov    BYTE PTR ds:0x14a9,0x9
    11cc:	80 4d 3b 02          	or     BYTE PTR [di+0x3b],0x2
    11d0:	32 ff                	xor    bh,bh
    11d2:	8a 1e f9 14          	mov    bl,BYTE PTR ds:0x14f9
    11d6:	bf 8c 17             	mov    di,0x178c
    11d9:	b9 40 00             	mov    cx,0x40
    11dc:	32 c0                	xor    al,al
    11de:	f3 aa                	rep stos BYTE PTR es:[di],al
    11e0:	03 db                	add    bx,bx
    11e2:	03 1e ca 14          	add    bx,WORD PTR ds:0x14ca
    11e6:	8b 07                	mov    ax,WORD PTR [bx]
    11e8:	03 06 ca 14          	add    ax,WORD PTR ds:0x14ca
    11ec:	bf 8c 17             	mov    di,0x178c
    11ef:	89 05                	mov    WORD PTR [di],ax
    11f1:	c6 45 04 01          	mov    BYTE PTR [di+0x4],0x1
    11f5:	c6 45 12 2c          	mov    BYTE PTR [di+0x12],0x2c
    11f9:	9d                   	popf
    11fa:	c3                   	ret
    11fb:	9c                   	pushf
    11fc:	fa                   	cli
    11fd:	c6 06 f9 14 ff       	mov    BYTE PTR ds:0x14f9,0xff
    1202:	c6 06 fa 14 00       	mov    BYTE PTR ds:0x14fa,0x0
    1207:	bf 4c 17             	mov    di,0x174c
    120a:	8a 55 31             	mov    dl,BYTE PTR [di+0x31]
    120d:	c6 06 a9 14 09       	mov    BYTE PTR ds:0x14a9,0x9
    1212:	e8 74 f8             	call   0xa89
    1215:	32 d2                	xor    dl,dl
    1217:	e8 c8 f7             	call   0x9e2
    121a:	9d                   	popf
    121b:	c3                   	ret
    121c:	fa                   	cli
    121d:	fc                   	cld
    121e:	50                   	push   ax
    121f:	2e 8c 16 b8 14       	mov    WORD PTR cs:0x14b8,ss
    1224:	2e 89 26 ba 14       	mov    WORD PTR cs:0x14ba,sp
    1229:	8c c8                	mov    ax,cs
    122b:	8e d0                	mov    ss,ax
    122d:	bc ca 1b             	mov    sp,0x1bca
    1230:	52                   	push   dx
    1231:	1e                   	push   ds
    1232:	8e d8                	mov    ds,ax
    1234:	8b 16 b4 14          	mov    dx,WORD PTR ds:0x14b4
    1238:	ec                   	in     al,dx
    1239:	eb 00                	jmp    0x123b
    123b:	0a 06 b6 14          	or     al,BYTE PTR ds:0x14b6
    123f:	ee                   	out    dx,al
    1240:	8b 16 b1 14          	mov    dx,WORD PTR ds:0x14b1
    1244:	a0 b3 14             	mov    al,ds:0x14b3
    1247:	ee                   	out    dx,al
    1248:	ff 06 84 01          	inc    WORD PTR ds:0x184
    124c:	83 3e 84 01 02       	cmp    WORD PTR ds:0x184,0x2
    1251:	72 09                	jb     0x125c
    1253:	c7 06 84 01 00 00    	mov    WORD PTR ds:0x184,0x0
    1259:	e8 3c 00             	call   0x1298
    125c:	8b 16 b4 14          	mov    dx,WORD PTR ds:0x14b4
    1260:	ec                   	in     al,dx
    1261:	eb 00                	jmp    0x1263
    1263:	22 06 b7 14          	and    al,BYTE PTR ds:0x14b7
    1267:	ee                   	out    dx,al
    1268:	1f                   	pop    ds
    1269:	5a                   	pop    dx
    126a:	2e 8e 16 b8 14       	mov    ss,WORD PTR cs:0x14b8
    126f:	2e 8b 26 ba 14       	mov    sp,WORD PTR cs:0x14ba
    1274:	58                   	pop    ax
    1275:	2e 80 3e 7e 01 00    	cmp    BYTE PTR cs:0x17e,0x0
    127b:	74 01                	je     0x127e
    127d:	cf                   	iret
    127e:	50                   	push   ax
    127f:	2e a1 d0 14          	mov    ax,cs:0x14d0
    1283:	2e 03 06 be 14       	add    ax,WORD PTR cs:0x14be
    1288:	2e a3 be 14          	mov    cs:0x14be,ax
    128c:	3d 78 69             	cmp    ax,0x6978
    128f:	58                   	pop    ax
    1290:	72 05                	jb     0x1297
    1292:	2e ff 2e 7a 01       	jmp    DWORD PTR cs:0x17a
    1297:	cf                   	iret
    1298:	80 3e fb 14 01       	cmp    BYTE PTR ds:0x14fb,0x1
    129d:	74 01                	je     0x12a0
    129f:	fb                   	sti
    12a0:	51                   	push   cx
    12a1:	53                   	push   bx
    12a2:	56                   	push   si
    12a3:	57                   	push   di
    12a4:	06                   	push   es
    12a5:	8c cb                	mov    bx,cs
    12a7:	8e c3                	mov    es,bx
    12a9:	e8 23 00             	call   0x12cf
    12ac:	a1 ce 14             	mov    ax,ds:0x14ce
    12af:	03 06 c2 14          	add    ax,WORD PTR ds:0x14c2
    12b3:	a3 c2 14             	mov    ds:0x14c2,ax
    12b6:	72 06                	jb     0x12be
    12b8:	3b 06 c0 14          	cmp    ax,WORD PTR ds:0x14c0
    12bc:	72 0a                	jb     0x12c8
    12be:	a1 c0 14             	mov    ax,ds:0x14c0
    12c1:	29 06 c2 14          	sub    WORD PTR ds:0x14c2,ax
    12c5:	e8 50 00             	call   0x1318
    12c8:	07                   	pop    es
    12c9:	5f                   	pop    di
    12ca:	5e                   	pop    si
    12cb:	5b                   	pop    bx
    12cc:	59                   	pop    cx
    12cd:	fa                   	cli
    12ce:	c3                   	ret
    12cf:	c6 06 1d 15 01       	mov    BYTE PTR ds:0x151d,0x1
    12d4:	80 3e b0 14 00       	cmp    BYTE PTR ds:0x14b0,0x0
    12d9:	74 14                	je     0x12ef
    12db:	f6 06 b0 14 01       	test   BYTE PTR ds:0x14b0,0x1
    12e0:	74 03                	je     0x12e5
    12e2:	e8 2a ef             	call   0x20f
    12e5:	f6 06 b0 14 02       	test   BYTE PTR ds:0x14b0,0x2
    12ea:	74 03                	je     0x12ef
    12ec:	e8 0f f0             	call   0x2fe
    12ef:	80 3e 18 15 01       	cmp    BYTE PTR ds:0x1518,0x1
    12f4:	75 0f                	jne    0x1305
    12f6:	e8 24 f0             	call   0x31d
    12f9:	e8 9a 00             	call   0x1396
    12fc:	e8 82 00             	call   0x1381
    12ff:	a0 f5 14             	mov    al,ds:0x14f5
    1302:	a2 af 14             	mov    ds:0x14af,al
    1305:	c6 06 1d 15 00       	mov    BYTE PTR ds:0x151d,0x0
    130a:	a1 d8 14             	mov    ax,ds:0x14d8
    130d:	0b 06 d6 14          	or     ax,WORD PTR ds:0x14d6
    1311:	74 04                	je     0x1317
    1313:	ff 1e d6 14          	call   DWORD PTR ds:0x14d6
    1317:	c3                   	ret
    1318:	c6 06 1d 15 01       	mov    BYTE PTR ds:0x151d,0x1
    131d:	fe 06 f5 14          	inc    BYTE PTR ds:0x14f5
    1321:	a0 f5 14             	mov    al,ds:0x14f5
    1324:	24 07                	and    al,0x7
    1326:	75 03                	jne    0x132b
    1328:	e8 cb f9             	call   0xcf6
    132b:	80 3e fa 14 00       	cmp    BYTE PTR ds:0x14fa,0x0
    1330:	74 03                	je     0x1335
    1332:	e8 99 ee             	call   0x1ce
    1335:	c6 06 1d 15 00       	mov    BYTE PTR ds:0x151d,0x0
    133a:	a1 dc 14             	mov    ax,ds:0x14dc
    133d:	0b 06 da 14          	or     ax,WORD PTR ds:0x14da
    1341:	74 04                	je     0x1347
    1343:	ff 1e da 14          	call   DWORD PTR ds:0x14da
    1347:	c3                   	ret
    1348:	b8 40 00             	mov    ax,0x40
    134b:	8e c0                	mov    es,ax
    134d:	26 8b 1e 1a 00       	mov    bx,WORD PTR es:0x1a
    1352:	26 a1 1c 00          	mov    ax,es:0x1c
    1356:	26 8b 0e 80 00       	mov    cx,WORD PTR es:0x80
    135b:	26 8b 16 82 00       	mov    dx,WORD PTR es:0x82
    1360:	3b d9                	cmp    bx,cx
    1362:	74 02                	je     0x1366
    1364:	8b da                	mov    bx,dx
    1366:	4b                   	dec    bx
    1367:	4b                   	dec    bx
    1368:	3b da                	cmp    bx,dx
    136a:	75 02                	jne    0x136e
    136c:	8b d9                	mov    bx,cx
    136e:	3b d8                	cmp    bx,ax
    1370:	74 0b                	je     0x137d
    1372:	26 80 7f 01 01       	cmp    BYTE PTR es:[bx+0x1],0x1
    1377:	74 06                	je     0x137f
    1379:	43                   	inc    bx
    137a:	43                   	inc    bx
    137b:	eb eb                	jmp    0x1368
    137d:	f8                   	clc
    137e:	c3                   	ret
    137f:	f9                   	stc
    1380:	c3                   	ret
    1381:	bb f4 14             	mov    bx,0x14f4
    1384:	fe 07                	inc    BYTE PTR [bx]
    1386:	a0 f3 14             	mov    al,ds:0x14f3
    1389:	3a 07                	cmp    al,BYTE PTR [bx]
    138b:	75 08                	jne    0x1395
    138d:	32 c0                	xor    al,al
    138f:	88 07                	mov    BYTE PTR [bx],al
    1391:	fe 06 f2 14          	inc    BYTE PTR ds:0x14f2
    1395:	c3                   	ret
    1396:	8b 1e cc 14          	mov    bx,WORD PTR ds:0x14cc
    139a:	89 1e d0 14          	mov    WORD PTR ds:0x14d0,bx
    139e:	d1 eb                	shr    bx,1
    13a0:	89 1e ce 14          	mov    WORD PTR ds:0x14ce,bx
    13a4:	ba 43 00             	mov    dx,0x43
    13a7:	b0 36                	mov    al,0x36
    13a9:	9c                   	pushf
    13aa:	fa                   	cli
    13ab:	ee                   	out    dx,al
    13ac:	ba 40 00             	mov    dx,0x40
    13af:	8a c3                	mov    al,bl
    13b1:	ee                   	out    dx,al
    13b2:	eb 00                	jmp    0x13b4
    13b4:	eb 00                	jmp    0x13b6
    13b6:	8a c7                	mov    al,bh
    13b8:	ee                   	out    dx,al
    13b9:	9d                   	popf
    13ba:	c3                   	ret
    13bb:	b8 00 00             	mov    ax,0x0
    13be:	c3                   	ret
    13bf:	80 3e 23 15 00       	cmp    BYTE PTR ds:0x1523,0x0
    13c4:	74 04                	je     0x13ca
    13c6:	b8 01 00             	mov    ax,0x1
    13c9:	c3                   	ret
    13ca:	fa                   	cli
    13cb:	1e                   	push   ds
    13cc:	b4 11                	mov    ah,0x11
    13ce:	cd 60                	int    0x60
    13d0:	fe c0                	inc    al
    13d2:	74 04                	je     0x13d8
    13d4:	b4 0d                	mov    ah,0xd
    13d6:	cd 60                	int    0x60
    13d8:	b4 01                	mov    ah,0x1
    13da:	cd 60                	int    0x60
    13dc:	1f                   	pop    ds
    13dd:	fb                   	sti
    13de:	b8 00 00             	mov    ax,0x0
    13e1:	c3                   	ret
    13e2:	80 3e e5 14 00       	cmp    BYTE PTR ds:0x14e5,0x0
    13e7:	74 1a                	je     0x1403
    13e9:	33 c0                	xor    ax,ax
    13eb:	8e c0                	mov    es,ax
    13ed:	8b 0e 7a 01          	mov    cx,WORD PTR ds:0x17a
    13f1:	8b 16 7c 01          	mov    dx,WORD PTR ds:0x17c
    13f5:	8b 1e 80 01          	mov    bx,WORD PTR ds:0x180
    13f9:	26 89 0e 20 00       	mov    WORD PTR es:0x20,cx
    13fe:	26 89 16 22 00       	mov    WORD PTR es:0x22,dx
    1403:	33 c0                	xor    ax,ax
    1405:	8e c0                	mov    es,ax
    1407:	8b 0e 76 01          	mov    cx,WORD PTR ds:0x176
    140b:	8b 16 78 01          	mov    dx,WORD PTR ds:0x178
    140f:	26 89 0e 80 01       	mov    WORD PTR es:0x180,cx
    1414:	26 89 16 82 01       	mov    WORD PTR es:0x182,dx
    1419:	c3                   	ret
    141a:	8a c8                	mov    cl,al
    141c:	ba 21 00             	mov    dx,0x21
    141f:	80 f9 08             	cmp    cl,0x8
    1422:	72 0c                	jb     0x1430
    1424:	80 e9 08             	sub    cl,0x8
    1427:	ec                   	in     al,dx
    1428:	eb 00                	jmp    0x142a
    142a:	24 7f                	and    al,0x7f
    142c:	ee                   	out    dx,al
    142d:	ba a1 00             	mov    dx,0xa1
    1430:	fe c1                	inc    cl
    1432:	32 c0                	xor    al,al
    1434:	f9                   	stc
    1435:	d2 d0                	rcl    al,cl
    1437:	f6 d0                	not    al
    1439:	8a d8                	mov    bl,al
    143b:	ec                   	in     al,dx
    143c:	8a e0                	mov    ah,al
    143e:	22 c3                	and    al,bl
    1440:	ee                   	out    dx,al
    1441:	f6 d3                	not    bl
    1443:	22 e3                	and    ah,bl
    1445:	2e 88 26 7e 01       	mov    BYTE PTR cs:0x17e,ah
    144a:	c3                   	ret
    144b:	ba 21 00             	mov    dx,0x21
    144e:	3c 08                	cmp    al,0x8
    1450:	72 05                	jb     0x1457
    1452:	2c 08                	sub    al,0x8
    1454:	ba a1 00             	mov    dx,0xa1
    1457:	ec                   	in     al,dx
    1458:	8a 0e 7e 01          	mov    cl,BYTE PTR ds:0x17e
    145c:	0a c1                	or     al,cl
    145e:	eb 00                	jmp    0x1460
    1460:	eb 00                	jmp    0x1462
    1462:	ee                   	out    dx,al
    1463:	c3                   	ret
    1464:	59                   	pop    cx
    1465:	01 6d 01             	add    WORD PTR [di+0x1],bp
    1468:	83 01 9a             	add    WORD PTR [bx+di],0xff9a
    146b:	01 b2 01 cc          	add    WORD PTR [bp+si-0x33ff],si
    146f:	01 e8                	add    ax,bp
    1471:	01 05                	add    WORD PTR [di],ax
    1473:	02 23                	add    ah,BYTE PTR [bp+di]
    1475:	02 44 02             	add    al,BYTE PTR [si+0x2]
    1478:	67 02 8b 02 00 01 02 	add    cl,BYTE PTR [ebx+0x2010002]
    147f:	08 09                	or     BYTE PTR [bx+di],cl
    1481:	0a 10                	or     dl,BYTE PTR [bx+si]
    1483:	11 12                	adc    WORD PTR [bp+si],dx
    1485:	00 55 57             	add    BYTE PTR [di+0x57],dl
    1488:	5a                   	pop    dx
    1489:	5d                   	pop    bp
    148a:	5f                   	pop    di
    148b:	62 65 67             	bound  sp,DWORD PTR [di+0x67]
    148e:	6a 6d                	push   0x6d
    1490:	6f                   	outs   dx,WORD PTR ds:[si]
    1491:	72 75                	jb     0x1508
    1493:	77 7a                	ja     0x150f
    1495:	7d 22                	jge    0x14b9
    1497:	21 1b                	and    WORD PTR [bp+di],bx
    1499:	00 f0                	add    al,dh
    149b:	f0 0f                	lock (bad)
    149d:	0f 0e                	femms
    149f:	00 00                	add    BYTE PTR [bx+si],al
    14a1:	00 00                	add    BYTE PTR [bx+si],al
    14a3:	00 00                	add    BYTE PTR [bx+si],al
    14a5:	00 00                	add    BYTE PTR [bx+si],al
    14a7:	00 00                	add    BYTE PTR [bx+si],al
    14a9:	00 00                	add    BYTE PTR [bx+si],al
    14ab:	00 00                	add    BYTE PTR [bx+si],al
    14ad:	00 00                	add    BYTE PTR [bx+si],al
    14af:	00 00                	add    BYTE PTR [bx+si],al
    14b1:	00 00                	add    BYTE PTR [bx+si],al
    14b3:	00 00                	add    BYTE PTR [bx+si],al
    14b5:	00 00                	add    BYTE PTR [bx+si],al
    14b7:	00 00                	add    BYTE PTR [bx+si],al
    14b9:	00 00                	add    BYTE PTR [bx+si],al
    14bb:	00 00                	add    BYTE PTR [bx+si],al
    14bd:	00 00                	add    BYTE PTR [bx+si],al
    14bf:	00 00                	add    BYTE PTR [bx+si],al
    14c1:	00 00                	add    BYTE PTR [bx+si],al
    14c3:	00 00                	add    BYTE PTR [bx+si],al
    14c5:	90                   	nop
    14c6:	00 00                	add    BYTE PTR [bx+si],al
    14c8:	00 00                	add    BYTE PTR [bx+si],al
    14ca:	00 00                	add    BYTE PTR [bx+si],al
    14cc:	00 00                	add    BYTE PTR [bx+si],al
    14ce:	00 00                	add    BYTE PTR [bx+si],al
    14d0:	00 00                	add    BYTE PTR [bx+si],al
    14d2:	00 00                	add    BYTE PTR [bx+si],al
    14d4:	00 00                	add    BYTE PTR [bx+si],al
    14d6:	00 00                	add    BYTE PTR [bx+si],al
    14d8:	00 00                	add    BYTE PTR [bx+si],al
    14da:	00 00                	add    BYTE PTR [bx+si],al
    14dc:	00 00                	add    BYTE PTR [bx+si],al
    14de:	00 00                	add    BYTE PTR [bx+si],al
    14e0:	00 00                	add    BYTE PTR [bx+si],al
    14e2:	00 00                	add    BYTE PTR [bx+si],al
    14e4:	00 00                	add    BYTE PTR [bx+si],al
    14e6:	00 00                	add    BYTE PTR [bx+si],al
    14e8:	00 00                	add    BYTE PTR [bx+si],al
    14ea:	00 00                	add    BYTE PTR [bx+si],al
    14ec:	00 00                	add    BYTE PTR [bx+si],al
    14ee:	00 00                	add    BYTE PTR [bx+si],al
    14f0:	00 00                	add    BYTE PTR [bx+si],al
    14f2:	00 00                	add    BYTE PTR [bx+si],al
    14f4:	00 00                	add    BYTE PTR [bx+si],al
    14f6:	00 00                	add    BYTE PTR [bx+si],al
    14f8:	00 00                	add    BYTE PTR [bx+si],al
    14fa:	00 00                	add    BYTE PTR [bx+si],al
    14fc:	00 00                	add    BYTE PTR [bx+si],al
    14fe:	00 00                	add    BYTE PTR [bx+si],al
    1500:	00 00                	add    BYTE PTR [bx+si],al
    1502:	00 00                	add    BYTE PTR [bx+si],al
    1504:	00 00                	add    BYTE PTR [bx+si],al
    1506:	00 00                	add    BYTE PTR [bx+si],al
    1508:	00 00                	add    BYTE PTR [bx+si],al
    150a:	00 00                	add    BYTE PTR [bx+si],al
    150c:	00 00                	add    BYTE PTR [bx+si],al
    150e:	00 00                	add    BYTE PTR [bx+si],al
    1510:	00 00                	add    BYTE PTR [bx+si],al
    1512:	00 00                	add    BYTE PTR [bx+si],al
    1514:	00 00                	add    BYTE PTR [bx+si],al
    1516:	00 00                	add    BYTE PTR [bx+si],al
    1518:	00 00                	add    BYTE PTR [bx+si],al
    151a:	00 00                	add    BYTE PTR [bx+si],al
    151c:	00 00                	add    BYTE PTR [bx+si],al
    151e:	00 00                	add    BYTE PTR [bx+si],al
    1520:	00 00                	add    BYTE PTR [bx+si],al
    1522:	00 00                	add    BYTE PTR [bx+si],al
    1524:	00 00                	add    BYTE PTR [bx+si],al
    1526:	00 00                	add    BYTE PTR [bx+si],al
    1528:	00 00                	add    BYTE PTR [bx+si],al
    152a:	00 00                	add    BYTE PTR [bx+si],al
    152c:	00 00                	add    BYTE PTR [bx+si],al
    152e:	00 00                	add    BYTE PTR [bx+si],al
    1530:	00 00                	add    BYTE PTR [bx+si],al
    1532:	00 00                	add    BYTE PTR [bx+si],al
    1534:	00 00                	add    BYTE PTR [bx+si],al
    1536:	c6                   	(bad)
    1537:	14 4c                	adc    al,0x4c
    1539:	15 8c 15             	adc    ax,0x158c
    153c:	cc                   	int3
    153d:	15 0c 16             	adc    ax,0x160c
    1540:	4c                   	dec    sp
    1541:	16                   	push   ss
    1542:	8c 16 cc 16          	mov    WORD PTR ds:0x16cc,ss
    1546:	0c 17                	or     al,0x17
    1548:	4c                   	dec    sp
    1549:	17                   	pop    ss
    154a:	8c 17                	mov    WORD PTR [bx],ss
    154c:	00 00                	add    BYTE PTR [bx+si],al
    154e:	00 00                	add    BYTE PTR [bx+si],al
    1550:	00 00                	add    BYTE PTR [bx+si],al
    1552:	00 00                	add    BYTE PTR [bx+si],al
    1554:	00 00                	add    BYTE PTR [bx+si],al
    1556:	00 00                	add    BYTE PTR [bx+si],al
    1558:	00 00                	add    BYTE PTR [bx+si],al
    155a:	00 00                	add    BYTE PTR [bx+si],al
    155c:	00 00                	add    BYTE PTR [bx+si],al
    155e:	00 00                	add    BYTE PTR [bx+si],al
    1560:	00 00                	add    BYTE PTR [bx+si],al
    1562:	00 00                	add    BYTE PTR [bx+si],al
    1564:	00 00                	add    BYTE PTR [bx+si],al
    1566:	00 00                	add    BYTE PTR [bx+si],al
    1568:	00 00                	add    BYTE PTR [bx+si],al
    156a:	00 00                	add    BYTE PTR [bx+si],al
    156c:	00 00                	add    BYTE PTR [bx+si],al
    156e:	00 00                	add    BYTE PTR [bx+si],al
    1570:	00 00                	add    BYTE PTR [bx+si],al
    1572:	00 00                	add    BYTE PTR [bx+si],al
    1574:	00 00                	add    BYTE PTR [bx+si],al
    1576:	00 00                	add    BYTE PTR [bx+si],al
    1578:	00 00                	add    BYTE PTR [bx+si],al
    157a:	00 00                	add    BYTE PTR [bx+si],al
    157c:	00 00                	add    BYTE PTR [bx+si],al
    157e:	00 00                	add    BYTE PTR [bx+si],al
    1580:	00 00                	add    BYTE PTR [bx+si],al
    1582:	00 00                	add    BYTE PTR [bx+si],al
    1584:	00 00                	add    BYTE PTR [bx+si],al
    1586:	00 00                	add    BYTE PTR [bx+si],al
    1588:	00 00                	add    BYTE PTR [bx+si],al
    158a:	00 00                	add    BYTE PTR [bx+si],al
    158c:	00 00                	add    BYTE PTR [bx+si],al
    158e:	00 00                	add    BYTE PTR [bx+si],al
    1590:	00 00                	add    BYTE PTR [bx+si],al
    1592:	00 00                	add    BYTE PTR [bx+si],al
    1594:	00 00                	add    BYTE PTR [bx+si],al
    1596:	00 00                	add    BYTE PTR [bx+si],al
    1598:	00 00                	add    BYTE PTR [bx+si],al
    159a:	00 00                	add    BYTE PTR [bx+si],al
    159c:	00 00                	add    BYTE PTR [bx+si],al
    159e:	00 00                	add    BYTE PTR [bx+si],al
    15a0:	00 00                	add    BYTE PTR [bx+si],al
    15a2:	00 00                	add    BYTE PTR [bx+si],al
    15a4:	00 00                	add    BYTE PTR [bx+si],al
    15a6:	00 00                	add    BYTE PTR [bx+si],al
    15a8:	00 00                	add    BYTE PTR [bx+si],al
    15aa:	00 00                	add    BYTE PTR [bx+si],al
    15ac:	00 00                	add    BYTE PTR [bx+si],al
    15ae:	00 00                	add    BYTE PTR [bx+si],al
    15b0:	00 00                	add    BYTE PTR [bx+si],al
    15b2:	00 00                	add    BYTE PTR [bx+si],al
    15b4:	00 00                	add    BYTE PTR [bx+si],al
    15b6:	00 00                	add    BYTE PTR [bx+si],al
    15b8:	00 00                	add    BYTE PTR [bx+si],al
    15ba:	00 00                	add    BYTE PTR [bx+si],al
    15bc:	00 00                	add    BYTE PTR [bx+si],al
    15be:	00 00                	add    BYTE PTR [bx+si],al
    15c0:	00 00                	add    BYTE PTR [bx+si],al
    15c2:	00 00                	add    BYTE PTR [bx+si],al
    15c4:	00 00                	add    BYTE PTR [bx+si],al
    15c6:	00 00                	add    BYTE PTR [bx+si],al
    15c8:	00 00                	add    BYTE PTR [bx+si],al
    15ca:	00 00                	add    BYTE PTR [bx+si],al
    15cc:	00 00                	add    BYTE PTR [bx+si],al
    15ce:	00 00                	add    BYTE PTR [bx+si],al
    15d0:	00 00                	add    BYTE PTR [bx+si],al
    15d2:	00 00                	add    BYTE PTR [bx+si],al
    15d4:	00 00                	add    BYTE PTR [bx+si],al
    15d6:	00 00                	add    BYTE PTR [bx+si],al
    15d8:	00 00                	add    BYTE PTR [bx+si],al
    15da:	00 00                	add    BYTE PTR [bx+si],al
    15dc:	00 00                	add    BYTE PTR [bx+si],al
    15de:	00 00                	add    BYTE PTR [bx+si],al
    15e0:	00 00                	add    BYTE PTR [bx+si],al
    15e2:	00 00                	add    BYTE PTR [bx+si],al
    15e4:	00 00                	add    BYTE PTR [bx+si],al
    15e6:	00 00                	add    BYTE PTR [bx+si],al
    15e8:	00 00                	add    BYTE PTR [bx+si],al
    15ea:	00 00                	add    BYTE PTR [bx+si],al
    15ec:	00 00                	add    BYTE PTR [bx+si],al
    15ee:	00 00                	add    BYTE PTR [bx+si],al
    15f0:	00 00                	add    BYTE PTR [bx+si],al
    15f2:	00 00                	add    BYTE PTR [bx+si],al
    15f4:	00 00                	add    BYTE PTR [bx+si],al
    15f6:	00 00                	add    BYTE PTR [bx+si],al
    15f8:	00 00                	add    BYTE PTR [bx+si],al
    15fa:	00 00                	add    BYTE PTR [bx+si],al
    15fc:	00 00                	add    BYTE PTR [bx+si],al
    15fe:	00 00                	add    BYTE PTR [bx+si],al
    1600:	00 00                	add    BYTE PTR [bx+si],al
    1602:	00 00                	add    BYTE PTR [bx+si],al
    1604:	00 00                	add    BYTE PTR [bx+si],al
    1606:	00 00                	add    BYTE PTR [bx+si],al
    1608:	00 00                	add    BYTE PTR [bx+si],al
    160a:	00 00                	add    BYTE PTR [bx+si],al
    160c:	00 00                	add    BYTE PTR [bx+si],al
    160e:	00 00                	add    BYTE PTR [bx+si],al
    1610:	00 00                	add    BYTE PTR [bx+si],al
    1612:	00 00                	add    BYTE PTR [bx+si],al
    1614:	00 00                	add    BYTE PTR [bx+si],al
    1616:	00 00                	add    BYTE PTR [bx+si],al
    1618:	00 00                	add    BYTE PTR [bx+si],al
    161a:	00 00                	add    BYTE PTR [bx+si],al
    161c:	00 00                	add    BYTE PTR [bx+si],al
    161e:	00 00                	add    BYTE PTR [bx+si],al
    1620:	00 00                	add    BYTE PTR [bx+si],al
    1622:	00 00                	add    BYTE PTR [bx+si],al
    1624:	00 00                	add    BYTE PTR [bx+si],al
    1626:	00 00                	add    BYTE PTR [bx+si],al
    1628:	00 00                	add    BYTE PTR [bx+si],al
    162a:	00 00                	add    BYTE PTR [bx+si],al
    162c:	00 00                	add    BYTE PTR [bx+si],al
    162e:	00 00                	add    BYTE PTR [bx+si],al
    1630:	00 00                	add    BYTE PTR [bx+si],al
    1632:	00 00                	add    BYTE PTR [bx+si],al
    1634:	00 00                	add    BYTE PTR [bx+si],al
    1636:	00 00                	add    BYTE PTR [bx+si],al
    1638:	00 00                	add    BYTE PTR [bx+si],al
    163a:	00 00                	add    BYTE PTR [bx+si],al
    163c:	00 00                	add    BYTE PTR [bx+si],al
    163e:	00 00                	add    BYTE PTR [bx+si],al
    1640:	00 00                	add    BYTE PTR [bx+si],al
    1642:	00 00                	add    BYTE PTR [bx+si],al
    1644:	00 00                	add    BYTE PTR [bx+si],al
    1646:	00 00                	add    BYTE PTR [bx+si],al
    1648:	00 00                	add    BYTE PTR [bx+si],al
    164a:	00 00                	add    BYTE PTR [bx+si],al
    164c:	00 00                	add    BYTE PTR [bx+si],al
    164e:	00 00                	add    BYTE PTR [bx+si],al
    1650:	00 00                	add    BYTE PTR [bx+si],al
    1652:	00 00                	add    BYTE PTR [bx+si],al
    1654:	00 00                	add    BYTE PTR [bx+si],al
    1656:	00 00                	add    BYTE PTR [bx+si],al
    1658:	00 00                	add    BYTE PTR [bx+si],al
    165a:	00 00                	add    BYTE PTR [bx+si],al
    165c:	00 00                	add    BYTE PTR [bx+si],al
    165e:	00 00                	add    BYTE PTR [bx+si],al
    1660:	00 00                	add    BYTE PTR [bx+si],al
    1662:	00 00                	add    BYTE PTR [bx+si],al
    1664:	00 00                	add    BYTE PTR [bx+si],al
    1666:	00 00                	add    BYTE PTR [bx+si],al
    1668:	00 00                	add    BYTE PTR [bx+si],al
    166a:	00 00                	add    BYTE PTR [bx+si],al
    166c:	00 00                	add    BYTE PTR [bx+si],al
    166e:	00 00                	add    BYTE PTR [bx+si],al
    1670:	00 00                	add    BYTE PTR [bx+si],al
    1672:	00 00                	add    BYTE PTR [bx+si],al
    1674:	00 00                	add    BYTE PTR [bx+si],al
    1676:	00 00                	add    BYTE PTR [bx+si],al
    1678:	00 00                	add    BYTE PTR [bx+si],al
    167a:	00 00                	add    BYTE PTR [bx+si],al
    167c:	00 00                	add    BYTE PTR [bx+si],al
    167e:	00 00                	add    BYTE PTR [bx+si],al
    1680:	00 00                	add    BYTE PTR [bx+si],al
    1682:	00 00                	add    BYTE PTR [bx+si],al
    1684:	00 00                	add    BYTE PTR [bx+si],al
    1686:	00 00                	add    BYTE PTR [bx+si],al
    1688:	00 00                	add    BYTE PTR [bx+si],al
    168a:	00 00                	add    BYTE PTR [bx+si],al
    168c:	00 00                	add    BYTE PTR [bx+si],al
    168e:	00 00                	add    BYTE PTR [bx+si],al
    1690:	00 00                	add    BYTE PTR [bx+si],al
    1692:	00 00                	add    BYTE PTR [bx+si],al
    1694:	00 00                	add    BYTE PTR [bx+si],al
    1696:	00 00                	add    BYTE PTR [bx+si],al
    1698:	00 00                	add    BYTE PTR [bx+si],al
    169a:	00 00                	add    BYTE PTR [bx+si],al
    169c:	00 00                	add    BYTE PTR [bx+si],al
    169e:	00 00                	add    BYTE PTR [bx+si],al
    16a0:	00 00                	add    BYTE PTR [bx+si],al
    16a2:	00 00                	add    BYTE PTR [bx+si],al
    16a4:	00 00                	add    BYTE PTR [bx+si],al
    16a6:	00 00                	add    BYTE PTR [bx+si],al
    16a8:	00 00                	add    BYTE PTR [bx+si],al
    16aa:	00 00                	add    BYTE PTR [bx+si],al
    16ac:	00 00                	add    BYTE PTR [bx+si],al
    16ae:	00 00                	add    BYTE PTR [bx+si],al
    16b0:	00 00                	add    BYTE PTR [bx+si],al
    16b2:	00 00                	add    BYTE PTR [bx+si],al
    16b4:	00 00                	add    BYTE PTR [bx+si],al
    16b6:	00 00                	add    BYTE PTR [bx+si],al
    16b8:	00 00                	add    BYTE PTR [bx+si],al
    16ba:	00 00                	add    BYTE PTR [bx+si],al
    16bc:	00 00                	add    BYTE PTR [bx+si],al
    16be:	00 00                	add    BYTE PTR [bx+si],al
    16c0:	00 00                	add    BYTE PTR [bx+si],al
    16c2:	00 00                	add    BYTE PTR [bx+si],al
    16c4:	00 00                	add    BYTE PTR [bx+si],al
    16c6:	00 00                	add    BYTE PTR [bx+si],al
    16c8:	00 00                	add    BYTE PTR [bx+si],al
    16ca:	00 00                	add    BYTE PTR [bx+si],al
    16cc:	00 00                	add    BYTE PTR [bx+si],al
    16ce:	00 00                	add    BYTE PTR [bx+si],al
    16d0:	00 00                	add    BYTE PTR [bx+si],al
    16d2:	00 00                	add    BYTE PTR [bx+si],al
    16d4:	00 00                	add    BYTE PTR [bx+si],al
    16d6:	00 00                	add    BYTE PTR [bx+si],al
    16d8:	00 00                	add    BYTE PTR [bx+si],al
    16da:	00 00                	add    BYTE PTR [bx+si],al
    16dc:	00 00                	add    BYTE PTR [bx+si],al
    16de:	00 00                	add    BYTE PTR [bx+si],al
    16e0:	00 00                	add    BYTE PTR [bx+si],al
    16e2:	00 00                	add    BYTE PTR [bx+si],al
    16e4:	00 00                	add    BYTE PTR [bx+si],al
    16e6:	00 00                	add    BYTE PTR [bx+si],al
    16e8:	00 00                	add    BYTE PTR [bx+si],al
    16ea:	00 00                	add    BYTE PTR [bx+si],al
    16ec:	00 00                	add    BYTE PTR [bx+si],al
    16ee:	00 00                	add    BYTE PTR [bx+si],al
    16f0:	00 00                	add    BYTE PTR [bx+si],al
    16f2:	00 00                	add    BYTE PTR [bx+si],al
    16f4:	00 00                	add    BYTE PTR [bx+si],al
    16f6:	00 00                	add    BYTE PTR [bx+si],al
    16f8:	00 00                	add    BYTE PTR [bx+si],al
    16fa:	00 00                	add    BYTE PTR [bx+si],al
    16fc:	00 00                	add    BYTE PTR [bx+si],al
    16fe:	00 00                	add    BYTE PTR [bx+si],al
    1700:	00 00                	add    BYTE PTR [bx+si],al
    1702:	00 00                	add    BYTE PTR [bx+si],al
    1704:	00 00                	add    BYTE PTR [bx+si],al
    1706:	00 00                	add    BYTE PTR [bx+si],al
    1708:	00 00                	add    BYTE PTR [bx+si],al
    170a:	00 00                	add    BYTE PTR [bx+si],al
    170c:	00 00                	add    BYTE PTR [bx+si],al
    170e:	00 00                	add    BYTE PTR [bx+si],al
    1710:	00 00                	add    BYTE PTR [bx+si],al
    1712:	00 00                	add    BYTE PTR [bx+si],al
    1714:	00 00                	add    BYTE PTR [bx+si],al
    1716:	00 00                	add    BYTE PTR [bx+si],al
    1718:	00 00                	add    BYTE PTR [bx+si],al
    171a:	00 00                	add    BYTE PTR [bx+si],al
    171c:	00 00                	add    BYTE PTR [bx+si],al
    171e:	00 00                	add    BYTE PTR [bx+si],al
    1720:	00 00                	add    BYTE PTR [bx+si],al
    1722:	00 00                	add    BYTE PTR [bx+si],al
    1724:	00 00                	add    BYTE PTR [bx+si],al
    1726:	00 00                	add    BYTE PTR [bx+si],al
    1728:	00 00                	add    BYTE PTR [bx+si],al
    172a:	00 00                	add    BYTE PTR [bx+si],al
    172c:	00 00                	add    BYTE PTR [bx+si],al
    172e:	00 00                	add    BYTE PTR [bx+si],al
    1730:	00 00                	add    BYTE PTR [bx+si],al
    1732:	00 00                	add    BYTE PTR [bx+si],al
    1734:	00 00                	add    BYTE PTR [bx+si],al
    1736:	00 00                	add    BYTE PTR [bx+si],al
    1738:	00 00                	add    BYTE PTR [bx+si],al
    173a:	00 00                	add    BYTE PTR [bx+si],al
    173c:	00 00                	add    BYTE PTR [bx+si],al
    173e:	00 00                	add    BYTE PTR [bx+si],al
    1740:	00 00                	add    BYTE PTR [bx+si],al
    1742:	00 00                	add    BYTE PTR [bx+si],al
    1744:	00 00                	add    BYTE PTR [bx+si],al
    1746:	00 00                	add    BYTE PTR [bx+si],al
    1748:	00 00                	add    BYTE PTR [bx+si],al
    174a:	00 00                	add    BYTE PTR [bx+si],al
    174c:	00 00                	add    BYTE PTR [bx+si],al
    174e:	00 00                	add    BYTE PTR [bx+si],al
    1750:	00 00                	add    BYTE PTR [bx+si],al
    1752:	00 00                	add    BYTE PTR [bx+si],al
    1754:	00 00                	add    BYTE PTR [bx+si],al
    1756:	00 00                	add    BYTE PTR [bx+si],al
    1758:	00 00                	add    BYTE PTR [bx+si],al
    175a:	00 00                	add    BYTE PTR [bx+si],al
    175c:	00 00                	add    BYTE PTR [bx+si],al
    175e:	00 00                	add    BYTE PTR [bx+si],al
    1760:	00 00                	add    BYTE PTR [bx+si],al
    1762:	00 00                	add    BYTE PTR [bx+si],al
    1764:	00 00                	add    BYTE PTR [bx+si],al
    1766:	00 00                	add    BYTE PTR [bx+si],al
    1768:	00 00                	add    BYTE PTR [bx+si],al
    176a:	00 00                	add    BYTE PTR [bx+si],al
    176c:	00 00                	add    BYTE PTR [bx+si],al
    176e:	00 00                	add    BYTE PTR [bx+si],al
    1770:	00 00                	add    BYTE PTR [bx+si],al
    1772:	00 00                	add    BYTE PTR [bx+si],al
    1774:	00 00                	add    BYTE PTR [bx+si],al
    1776:	00 00                	add    BYTE PTR [bx+si],al
    1778:	00 00                	add    BYTE PTR [bx+si],al
    177a:	00 00                	add    BYTE PTR [bx+si],al
    177c:	00 00                	add    BYTE PTR [bx+si],al
    177e:	00 00                	add    BYTE PTR [bx+si],al
    1780:	00 00                	add    BYTE PTR [bx+si],al
    1782:	00 00                	add    BYTE PTR [bx+si],al
    1784:	00 00                	add    BYTE PTR [bx+si],al
    1786:	00 00                	add    BYTE PTR [bx+si],al
    1788:	00 00                	add    BYTE PTR [bx+si],al
    178a:	00 00                	add    BYTE PTR [bx+si],al
    178c:	00 00                	add    BYTE PTR [bx+si],al
    178e:	00 00                	add    BYTE PTR [bx+si],al
    1790:	00 00                	add    BYTE PTR [bx+si],al
    1792:	00 00                	add    BYTE PTR [bx+si],al
    1794:	00 00                	add    BYTE PTR [bx+si],al
    1796:	00 00                	add    BYTE PTR [bx+si],al
    1798:	00 00                	add    BYTE PTR [bx+si],al
    179a:	00 00                	add    BYTE PTR [bx+si],al
    179c:	00 00                	add    BYTE PTR [bx+si],al
    179e:	00 00                	add    BYTE PTR [bx+si],al
    17a0:	00 00                	add    BYTE PTR [bx+si],al
    17a2:	00 00                	add    BYTE PTR [bx+si],al
    17a4:	00 00                	add    BYTE PTR [bx+si],al
    17a6:	00 00                	add    BYTE PTR [bx+si],al
    17a8:	00 00                	add    BYTE PTR [bx+si],al
    17aa:	00 00                	add    BYTE PTR [bx+si],al
    17ac:	00 00                	add    BYTE PTR [bx+si],al
    17ae:	00 00                	add    BYTE PTR [bx+si],al
    17b0:	00 00                	add    BYTE PTR [bx+si],al
    17b2:	00 00                	add    BYTE PTR [bx+si],al
    17b4:	00 00                	add    BYTE PTR [bx+si],al
    17b6:	00 00                	add    BYTE PTR [bx+si],al
    17b8:	00 00                	add    BYTE PTR [bx+si],al
    17ba:	00 00                	add    BYTE PTR [bx+si],al
    17bc:	00 00                	add    BYTE PTR [bx+si],al
    17be:	00 00                	add    BYTE PTR [bx+si],al
    17c0:	00 00                	add    BYTE PTR [bx+si],al
    17c2:	00 00                	add    BYTE PTR [bx+si],al
    17c4:	00 00                	add    BYTE PTR [bx+si],al
    17c6:	00 00                	add    BYTE PTR [bx+si],al
    17c8:	00 00                	add    BYTE PTR [bx+si],al
    17ca:	00 00                	add    BYTE PTR [bx+si],al
    17cc:	00 00                	add    BYTE PTR [bx+si],al
    17ce:	00 00                	add    BYTE PTR [bx+si],al
    17d0:	00 00                	add    BYTE PTR [bx+si],al
    17d2:	00 00                	add    BYTE PTR [bx+si],al
    17d4:	00 00                	add    BYTE PTR [bx+si],al
    17d6:	00 00                	add    BYTE PTR [bx+si],al
    17d8:	00 00                	add    BYTE PTR [bx+si],al
    17da:	00 00                	add    BYTE PTR [bx+si],al
    17dc:	00 00                	add    BYTE PTR [bx+si],al
    17de:	00 00                	add    BYTE PTR [bx+si],al
    17e0:	00 00                	add    BYTE PTR [bx+si],al
    17e2:	00 00                	add    BYTE PTR [bx+si],al
    17e4:	00 00                	add    BYTE PTR [bx+si],al
    17e6:	00 00                	add    BYTE PTR [bx+si],al
    17e8:	00 00                	add    BYTE PTR [bx+si],al
    17ea:	00 00                	add    BYTE PTR [bx+si],al
    17ec:	00 00                	add    BYTE PTR [bx+si],al
    17ee:	00 00                	add    BYTE PTR [bx+si],al
    17f0:	00 00                	add    BYTE PTR [bx+si],al
    17f2:	00 00                	add    BYTE PTR [bx+si],al
    17f4:	00 00                	add    BYTE PTR [bx+si],al
    17f6:	00 00                	add    BYTE PTR [bx+si],al
    17f8:	00 00                	add    BYTE PTR [bx+si],al
    17fa:	00 00                	add    BYTE PTR [bx+si],al
    17fc:	00 00                	add    BYTE PTR [bx+si],al
    17fe:	00 00                	add    BYTE PTR [bx+si],al
    1800:	00 00                	add    BYTE PTR [bx+si],al
    1802:	00 00                	add    BYTE PTR [bx+si],al
    1804:	00 00                	add    BYTE PTR [bx+si],al
    1806:	00 00                	add    BYTE PTR [bx+si],al
    1808:	00 00                	add    BYTE PTR [bx+si],al
    180a:	00 00                	add    BYTE PTR [bx+si],al
    180c:	00 00                	add    BYTE PTR [bx+si],al
    180e:	00 00                	add    BYTE PTR [bx+si],al
    1810:	00 00                	add    BYTE PTR [bx+si],al
    1812:	00 00                	add    BYTE PTR [bx+si],al
    1814:	00 00                	add    BYTE PTR [bx+si],al
    1816:	00 00                	add    BYTE PTR [bx+si],al
    1818:	00 00                	add    BYTE PTR [bx+si],al
    181a:	00 00                	add    BYTE PTR [bx+si],al
    181c:	00 00                	add    BYTE PTR [bx+si],al
    181e:	00 00                	add    BYTE PTR [bx+si],al
    1820:	00 00                	add    BYTE PTR [bx+si],al
    1822:	00 00                	add    BYTE PTR [bx+si],al
    1824:	00 00                	add    BYTE PTR [bx+si],al
    1826:	00 00                	add    BYTE PTR [bx+si],al
    1828:	00 00                	add    BYTE PTR [bx+si],al
    182a:	00 00                	add    BYTE PTR [bx+si],al
    182c:	00 00                	add    BYTE PTR [bx+si],al
    182e:	00 00                	add    BYTE PTR [bx+si],al
    1830:	00 00                	add    BYTE PTR [bx+si],al
    1832:	00 00                	add    BYTE PTR [bx+si],al
    1834:	00 00                	add    BYTE PTR [bx+si],al
    1836:	00 00                	add    BYTE PTR [bx+si],al
    1838:	00 00                	add    BYTE PTR [bx+si],al
    183a:	00 00                	add    BYTE PTR [bx+si],al
    183c:	00 00                	add    BYTE PTR [bx+si],al
    183e:	00 00                	add    BYTE PTR [bx+si],al
    1840:	00 00                	add    BYTE PTR [bx+si],al
    1842:	00 00                	add    BYTE PTR [bx+si],al
    1844:	00 00                	add    BYTE PTR [bx+si],al
    1846:	00 00                	add    BYTE PTR [bx+si],al
    1848:	00 00                	add    BYTE PTR [bx+si],al
    184a:	00 00                	add    BYTE PTR [bx+si],al
    184c:	00 00                	add    BYTE PTR [bx+si],al
    184e:	00 00                	add    BYTE PTR [bx+si],al
    1850:	00 00                	add    BYTE PTR [bx+si],al
    1852:	00 00                	add    BYTE PTR [bx+si],al
    1854:	00 00                	add    BYTE PTR [bx+si],al
    1856:	00 00                	add    BYTE PTR [bx+si],al
    1858:	00 00                	add    BYTE PTR [bx+si],al
    185a:	00 00                	add    BYTE PTR [bx+si],al
    185c:	00 00                	add    BYTE PTR [bx+si],al
    185e:	00 00                	add    BYTE PTR [bx+si],al
    1860:	00 00                	add    BYTE PTR [bx+si],al
    1862:	00 00                	add    BYTE PTR [bx+si],al
    1864:	00 00                	add    BYTE PTR [bx+si],al
    1866:	00 00                	add    BYTE PTR [bx+si],al
    1868:	00 00                	add    BYTE PTR [bx+si],al
    186a:	00 00                	add    BYTE PTR [bx+si],al
    186c:	00 00                	add    BYTE PTR [bx+si],al
    186e:	00 00                	add    BYTE PTR [bx+si],al
    1870:	00 00                	add    BYTE PTR [bx+si],al
    1872:	00 00                	add    BYTE PTR [bx+si],al
    1874:	00 00                	add    BYTE PTR [bx+si],al
    1876:	00 00                	add    BYTE PTR [bx+si],al
    1878:	00 00                	add    BYTE PTR [bx+si],al
    187a:	00 00                	add    BYTE PTR [bx+si],al
    187c:	00 00                	add    BYTE PTR [bx+si],al
    187e:	00 00                	add    BYTE PTR [bx+si],al
    1880:	00 00                	add    BYTE PTR [bx+si],al
    1882:	00 00                	add    BYTE PTR [bx+si],al
    1884:	00 00                	add    BYTE PTR [bx+si],al
    1886:	00 00                	add    BYTE PTR [bx+si],al
    1888:	00 00                	add    BYTE PTR [bx+si],al
    188a:	00 00                	add    BYTE PTR [bx+si],al
    188c:	00 00                	add    BYTE PTR [bx+si],al
    188e:	00 00                	add    BYTE PTR [bx+si],al
    1890:	00 00                	add    BYTE PTR [bx+si],al
    1892:	00 00                	add    BYTE PTR [bx+si],al
    1894:	00 00                	add    BYTE PTR [bx+si],al
    1896:	00 00                	add    BYTE PTR [bx+si],al
    1898:	00 00                	add    BYTE PTR [bx+si],al
    189a:	00 00                	add    BYTE PTR [bx+si],al
    189c:	00 00                	add    BYTE PTR [bx+si],al
    189e:	00 00                	add    BYTE PTR [bx+si],al
    18a0:	00 00                	add    BYTE PTR [bx+si],al
    18a2:	00 00                	add    BYTE PTR [bx+si],al
    18a4:	00 00                	add    BYTE PTR [bx+si],al
    18a6:	00 00                	add    BYTE PTR [bx+si],al
    18a8:	00 00                	add    BYTE PTR [bx+si],al
    18aa:	00 00                	add    BYTE PTR [bx+si],al
    18ac:	00 00                	add    BYTE PTR [bx+si],al
    18ae:	00 00                	add    BYTE PTR [bx+si],al
    18b0:	00 00                	add    BYTE PTR [bx+si],al
    18b2:	00 00                	add    BYTE PTR [bx+si],al
    18b4:	00 00                	add    BYTE PTR [bx+si],al
    18b6:	00 00                	add    BYTE PTR [bx+si],al
    18b8:	00 00                	add    BYTE PTR [bx+si],al
    18ba:	00 00                	add    BYTE PTR [bx+si],al
    18bc:	00 00                	add    BYTE PTR [bx+si],al
    18be:	00 00                	add    BYTE PTR [bx+si],al
    18c0:	00 00                	add    BYTE PTR [bx+si],al
    18c2:	00 00                	add    BYTE PTR [bx+si],al
    18c4:	00 00                	add    BYTE PTR [bx+si],al
    18c6:	00 00                	add    BYTE PTR [bx+si],al
    18c8:	00 00                	add    BYTE PTR [bx+si],al
    18ca:	00 00                	add    BYTE PTR [bx+si],al
    18cc:	00 00                	add    BYTE PTR [bx+si],al
    18ce:	00 00                	add    BYTE PTR [bx+si],al
    18d0:	00 00                	add    BYTE PTR [bx+si],al
    18d2:	00 00                	add    BYTE PTR [bx+si],al
    18d4:	00 00                	add    BYTE PTR [bx+si],al
    18d6:	00 00                	add    BYTE PTR [bx+si],al
    18d8:	00 00                	add    BYTE PTR [bx+si],al
    18da:	00 00                	add    BYTE PTR [bx+si],al
    18dc:	00 00                	add    BYTE PTR [bx+si],al
    18de:	00 00                	add    BYTE PTR [bx+si],al
    18e0:	00 00                	add    BYTE PTR [bx+si],al
    18e2:	00 00                	add    BYTE PTR [bx+si],al
    18e4:	00 00                	add    BYTE PTR [bx+si],al
    18e6:	00 00                	add    BYTE PTR [bx+si],al
    18e8:	00 00                	add    BYTE PTR [bx+si],al
    18ea:	00 00                	add    BYTE PTR [bx+si],al
    18ec:	00 00                	add    BYTE PTR [bx+si],al
    18ee:	00 00                	add    BYTE PTR [bx+si],al
    18f0:	00 00                	add    BYTE PTR [bx+si],al
    18f2:	00 00                	add    BYTE PTR [bx+si],al
    18f4:	00 00                	add    BYTE PTR [bx+si],al
    18f6:	00 00                	add    BYTE PTR [bx+si],al
    18f8:	00 00                	add    BYTE PTR [bx+si],al
    18fa:	00 00                	add    BYTE PTR [bx+si],al
    18fc:	00 00                	add    BYTE PTR [bx+si],al
    18fe:	00 00                	add    BYTE PTR [bx+si],al
    1900:	00 00                	add    BYTE PTR [bx+si],al
    1902:	00 00                	add    BYTE PTR [bx+si],al
    1904:	00 00                	add    BYTE PTR [bx+si],al
    1906:	00 00                	add    BYTE PTR [bx+si],al
    1908:	00 00                	add    BYTE PTR [bx+si],al
    190a:	00 00                	add    BYTE PTR [bx+si],al
    190c:	00 00                	add    BYTE PTR [bx+si],al
    190e:	00 00                	add    BYTE PTR [bx+si],al
    1910:	00 00                	add    BYTE PTR [bx+si],al
    1912:	00 00                	add    BYTE PTR [bx+si],al
    1914:	00 00                	add    BYTE PTR [bx+si],al
    1916:	00 00                	add    BYTE PTR [bx+si],al
    1918:	00 00                	add    BYTE PTR [bx+si],al
    191a:	00 00                	add    BYTE PTR [bx+si],al
    191c:	00 00                	add    BYTE PTR [bx+si],al
    191e:	00 00                	add    BYTE PTR [bx+si],al
    1920:	00 00                	add    BYTE PTR [bx+si],al
    1922:	00 00                	add    BYTE PTR [bx+si],al
    1924:	00 00                	add    BYTE PTR [bx+si],al
    1926:	00 00                	add    BYTE PTR [bx+si],al
    1928:	00 00                	add    BYTE PTR [bx+si],al
    192a:	00 00                	add    BYTE PTR [bx+si],al
    192c:	00 00                	add    BYTE PTR [bx+si],al
    192e:	00 00                	add    BYTE PTR [bx+si],al
    1930:	00 00                	add    BYTE PTR [bx+si],al
    1932:	00 00                	add    BYTE PTR [bx+si],al
    1934:	00 00                	add    BYTE PTR [bx+si],al
    1936:	00 00                	add    BYTE PTR [bx+si],al
    1938:	00 00                	add    BYTE PTR [bx+si],al
    193a:	00 00                	add    BYTE PTR [bx+si],al
    193c:	00 00                	add    BYTE PTR [bx+si],al
    193e:	00 00                	add    BYTE PTR [bx+si],al
    1940:	00 00                	add    BYTE PTR [bx+si],al
    1942:	00 00                	add    BYTE PTR [bx+si],al
    1944:	00 00                	add    BYTE PTR [bx+si],al
    1946:	00 00                	add    BYTE PTR [bx+si],al
    1948:	00 00                	add    BYTE PTR [bx+si],al
    194a:	00 00                	add    BYTE PTR [bx+si],al
    194c:	00 00                	add    BYTE PTR [bx+si],al
    194e:	00 00                	add    BYTE PTR [bx+si],al
    1950:	00 00                	add    BYTE PTR [bx+si],al
    1952:	00 00                	add    BYTE PTR [bx+si],al
    1954:	00 00                	add    BYTE PTR [bx+si],al
    1956:	00 00                	add    BYTE PTR [bx+si],al
    1958:	00 00                	add    BYTE PTR [bx+si],al
    195a:	00 00                	add    BYTE PTR [bx+si],al
    195c:	00 00                	add    BYTE PTR [bx+si],al
    195e:	00 00                	add    BYTE PTR [bx+si],al
    1960:	00 00                	add    BYTE PTR [bx+si],al
    1962:	00 00                	add    BYTE PTR [bx+si],al
    1964:	00 00                	add    BYTE PTR [bx+si],al
    1966:	00 00                	add    BYTE PTR [bx+si],al
    1968:	00 00                	add    BYTE PTR [bx+si],al
    196a:	00 00                	add    BYTE PTR [bx+si],al
    196c:	00 00                	add    BYTE PTR [bx+si],al
    196e:	00 00                	add    BYTE PTR [bx+si],al
    1970:	00 00                	add    BYTE PTR [bx+si],al
    1972:	00 00                	add    BYTE PTR [bx+si],al
    1974:	00 00                	add    BYTE PTR [bx+si],al
    1976:	00 00                	add    BYTE PTR [bx+si],al
    1978:	00 00                	add    BYTE PTR [bx+si],al
    197a:	00 00                	add    BYTE PTR [bx+si],al
    197c:	00 00                	add    BYTE PTR [bx+si],al
    197e:	00 00                	add    BYTE PTR [bx+si],al
    1980:	00 00                	add    BYTE PTR [bx+si],al
    1982:	00 00                	add    BYTE PTR [bx+si],al
    1984:	00 00                	add    BYTE PTR [bx+si],al
    1986:	00 00                	add    BYTE PTR [bx+si],al
    1988:	00 00                	add    BYTE PTR [bx+si],al
    198a:	00 00                	add    BYTE PTR [bx+si],al
    198c:	00 00                	add    BYTE PTR [bx+si],al
    198e:	00 00                	add    BYTE PTR [bx+si],al
    1990:	00 00                	add    BYTE PTR [bx+si],al
    1992:	00 00                	add    BYTE PTR [bx+si],al
    1994:	00 00                	add    BYTE PTR [bx+si],al
    1996:	00 00                	add    BYTE PTR [bx+si],al
    1998:	00 00                	add    BYTE PTR [bx+si],al
    199a:	00 00                	add    BYTE PTR [bx+si],al
    199c:	00 00                	add    BYTE PTR [bx+si],al
    199e:	00 00                	add    BYTE PTR [bx+si],al
    19a0:	00 00                	add    BYTE PTR [bx+si],al
    19a2:	00 00                	add    BYTE PTR [bx+si],al
    19a4:	00 00                	add    BYTE PTR [bx+si],al
    19a6:	00 00                	add    BYTE PTR [bx+si],al
    19a8:	00 00                	add    BYTE PTR [bx+si],al
    19aa:	00 00                	add    BYTE PTR [bx+si],al
    19ac:	00 00                	add    BYTE PTR [bx+si],al
    19ae:	00 00                	add    BYTE PTR [bx+si],al
    19b0:	00 00                	add    BYTE PTR [bx+si],al
    19b2:	00 00                	add    BYTE PTR [bx+si],al
    19b4:	00 00                	add    BYTE PTR [bx+si],al
    19b6:	00 00                	add    BYTE PTR [bx+si],al
    19b8:	00 00                	add    BYTE PTR [bx+si],al
    19ba:	00 00                	add    BYTE PTR [bx+si],al
    19bc:	00 00                	add    BYTE PTR [bx+si],al
    19be:	00 00                	add    BYTE PTR [bx+si],al
    19c0:	00 00                	add    BYTE PTR [bx+si],al
    19c2:	00 00                	add    BYTE PTR [bx+si],al
    19c4:	00 00                	add    BYTE PTR [bx+si],al
    19c6:	00 00                	add    BYTE PTR [bx+si],al
    19c8:	00 00                	add    BYTE PTR [bx+si],al
    19ca:	00 00                	add    BYTE PTR [bx+si],al
    19cc:	00 00                	add    BYTE PTR [bx+si],al
    19ce:	00 00                	add    BYTE PTR [bx+si],al
    19d0:	00 00                	add    BYTE PTR [bx+si],al
    19d2:	00 00                	add    BYTE PTR [bx+si],al
    19d4:	00 00                	add    BYTE PTR [bx+si],al
    19d6:	00 00                	add    BYTE PTR [bx+si],al
    19d8:	00 00                	add    BYTE PTR [bx+si],al
    19da:	00 00                	add    BYTE PTR [bx+si],al
    19dc:	00 00                	add    BYTE PTR [bx+si],al
    19de:	00 00                	add    BYTE PTR [bx+si],al
    19e0:	00 00                	add    BYTE PTR [bx+si],al
    19e2:	00 00                	add    BYTE PTR [bx+si],al
    19e4:	00 00                	add    BYTE PTR [bx+si],al
    19e6:	00 00                	add    BYTE PTR [bx+si],al
    19e8:	00 00                	add    BYTE PTR [bx+si],al
    19ea:	00 00                	add    BYTE PTR [bx+si],al
    19ec:	00 00                	add    BYTE PTR [bx+si],al
    19ee:	00 00                	add    BYTE PTR [bx+si],al
    19f0:	00 00                	add    BYTE PTR [bx+si],al
    19f2:	00 00                	add    BYTE PTR [bx+si],al
    19f4:	00 00                	add    BYTE PTR [bx+si],al
    19f6:	00 00                	add    BYTE PTR [bx+si],al
    19f8:	00 00                	add    BYTE PTR [bx+si],al
    19fa:	00 00                	add    BYTE PTR [bx+si],al
    19fc:	00 00                	add    BYTE PTR [bx+si],al
    19fe:	00 00                	add    BYTE PTR [bx+si],al
    1a00:	00 00                	add    BYTE PTR [bx+si],al
    1a02:	00 00                	add    BYTE PTR [bx+si],al
    1a04:	00 00                	add    BYTE PTR [bx+si],al
    1a06:	00 00                	add    BYTE PTR [bx+si],al
    1a08:	00 00                	add    BYTE PTR [bx+si],al
    1a0a:	00 00                	add    BYTE PTR [bx+si],al
    1a0c:	00 00                	add    BYTE PTR [bx+si],al
    1a0e:	00 00                	add    BYTE PTR [bx+si],al
    1a10:	00 00                	add    BYTE PTR [bx+si],al
    1a12:	00 00                	add    BYTE PTR [bx+si],al
    1a14:	00 00                	add    BYTE PTR [bx+si],al
    1a16:	00 00                	add    BYTE PTR [bx+si],al
    1a18:	00 00                	add    BYTE PTR [bx+si],al
    1a1a:	00 00                	add    BYTE PTR [bx+si],al
    1a1c:	00 00                	add    BYTE PTR [bx+si],al
    1a1e:	00 00                	add    BYTE PTR [bx+si],al
    1a20:	00 00                	add    BYTE PTR [bx+si],al
    1a22:	00 00                	add    BYTE PTR [bx+si],al
    1a24:	00 00                	add    BYTE PTR [bx+si],al
    1a26:	00 00                	add    BYTE PTR [bx+si],al
    1a28:	00 00                	add    BYTE PTR [bx+si],al
    1a2a:	00 00                	add    BYTE PTR [bx+si],al
    1a2c:	00 00                	add    BYTE PTR [bx+si],al
    1a2e:	00 00                	add    BYTE PTR [bx+si],al
    1a30:	00 00                	add    BYTE PTR [bx+si],al
    1a32:	00 00                	add    BYTE PTR [bx+si],al
    1a34:	00 00                	add    BYTE PTR [bx+si],al
    1a36:	00 00                	add    BYTE PTR [bx+si],al
    1a38:	00 00                	add    BYTE PTR [bx+si],al
    1a3a:	00 00                	add    BYTE PTR [bx+si],al
    1a3c:	00 00                	add    BYTE PTR [bx+si],al
    1a3e:	00 00                	add    BYTE PTR [bx+si],al
    1a40:	00 00                	add    BYTE PTR [bx+si],al
    1a42:	00 00                	add    BYTE PTR [bx+si],al
    1a44:	00 00                	add    BYTE PTR [bx+si],al
    1a46:	00 00                	add    BYTE PTR [bx+si],al
    1a48:	00 00                	add    BYTE PTR [bx+si],al
    1a4a:	00 00                	add    BYTE PTR [bx+si],al
    1a4c:	00 00                	add    BYTE PTR [bx+si],al
    1a4e:	00 00                	add    BYTE PTR [bx+si],al
    1a50:	00 00                	add    BYTE PTR [bx+si],al
    1a52:	00 00                	add    BYTE PTR [bx+si],al
    1a54:	00 00                	add    BYTE PTR [bx+si],al
    1a56:	00 00                	add    BYTE PTR [bx+si],al
    1a58:	00 00                	add    BYTE PTR [bx+si],al
    1a5a:	00 00                	add    BYTE PTR [bx+si],al
    1a5c:	00 00                	add    BYTE PTR [bx+si],al
    1a5e:	00 00                	add    BYTE PTR [bx+si],al
    1a60:	00 00                	add    BYTE PTR [bx+si],al
    1a62:	00 00                	add    BYTE PTR [bx+si],al
    1a64:	00 00                	add    BYTE PTR [bx+si],al
    1a66:	00 00                	add    BYTE PTR [bx+si],al
    1a68:	00 00                	add    BYTE PTR [bx+si],al
    1a6a:	00 00                	add    BYTE PTR [bx+si],al
    1a6c:	00 00                	add    BYTE PTR [bx+si],al
    1a6e:	00 00                	add    BYTE PTR [bx+si],al
    1a70:	00 00                	add    BYTE PTR [bx+si],al
    1a72:	00 00                	add    BYTE PTR [bx+si],al
    1a74:	00 00                	add    BYTE PTR [bx+si],al
    1a76:	00 00                	add    BYTE PTR [bx+si],al
    1a78:	00 00                	add    BYTE PTR [bx+si],al
    1a7a:	00 00                	add    BYTE PTR [bx+si],al
    1a7c:	00 00                	add    BYTE PTR [bx+si],al
    1a7e:	00 00                	add    BYTE PTR [bx+si],al
    1a80:	00 00                	add    BYTE PTR [bx+si],al
    1a82:	00 00                	add    BYTE PTR [bx+si],al
    1a84:	00 00                	add    BYTE PTR [bx+si],al
    1a86:	00 00                	add    BYTE PTR [bx+si],al
    1a88:	00 00                	add    BYTE PTR [bx+si],al
    1a8a:	00 00                	add    BYTE PTR [bx+si],al
    1a8c:	00 00                	add    BYTE PTR [bx+si],al
    1a8e:	00 00                	add    BYTE PTR [bx+si],al
    1a90:	00 00                	add    BYTE PTR [bx+si],al
    1a92:	00 00                	add    BYTE PTR [bx+si],al
    1a94:	00 00                	add    BYTE PTR [bx+si],al
    1a96:	00 00                	add    BYTE PTR [bx+si],al
    1a98:	00 00                	add    BYTE PTR [bx+si],al
    1a9a:	00 00                	add    BYTE PTR [bx+si],al
    1a9c:	00 00                	add    BYTE PTR [bx+si],al
    1a9e:	00 00                	add    BYTE PTR [bx+si],al
    1aa0:	00 00                	add    BYTE PTR [bx+si],al
    1aa2:	00 00                	add    BYTE PTR [bx+si],al
    1aa4:	00 00                	add    BYTE PTR [bx+si],al
    1aa6:	00 00                	add    BYTE PTR [bx+si],al
    1aa8:	00 00                	add    BYTE PTR [bx+si],al
    1aaa:	00 00                	add    BYTE PTR [bx+si],al
    1aac:	00 00                	add    BYTE PTR [bx+si],al
    1aae:	00 00                	add    BYTE PTR [bx+si],al
    1ab0:	00 00                	add    BYTE PTR [bx+si],al
    1ab2:	00 00                	add    BYTE PTR [bx+si],al
    1ab4:	00 00                	add    BYTE PTR [bx+si],al
    1ab6:	00 00                	add    BYTE PTR [bx+si],al
    1ab8:	00 00                	add    BYTE PTR [bx+si],al
    1aba:	00 00                	add    BYTE PTR [bx+si],al
    1abc:	00 00                	add    BYTE PTR [bx+si],al
    1abe:	00 00                	add    BYTE PTR [bx+si],al
    1ac0:	00 00                	add    BYTE PTR [bx+si],al
    1ac2:	00 00                	add    BYTE PTR [bx+si],al
    1ac4:	00 00                	add    BYTE PTR [bx+si],al
    1ac6:	00 00                	add    BYTE PTR [bx+si],al
    1ac8:	00 00                	add    BYTE PTR [bx+si],al
    1aca:	00 00                	add    BYTE PTR [bx+si],al
    1acc:	00 00                	add    BYTE PTR [bx+si],al
    1ace:	00 00                	add    BYTE PTR [bx+si],al
    1ad0:	00 00                	add    BYTE PTR [bx+si],al
    1ad2:	00 00                	add    BYTE PTR [bx+si],al
    1ad4:	00 00                	add    BYTE PTR [bx+si],al
    1ad6:	00 00                	add    BYTE PTR [bx+si],al
    1ad8:	00 00                	add    BYTE PTR [bx+si],al
    1ada:	00 00                	add    BYTE PTR [bx+si],al
    1adc:	00 00                	add    BYTE PTR [bx+si],al
    1ade:	00 00                	add    BYTE PTR [bx+si],al
    1ae0:	00 00                	add    BYTE PTR [bx+si],al
    1ae2:	00 00                	add    BYTE PTR [bx+si],al
    1ae4:	00 00                	add    BYTE PTR [bx+si],al
    1ae6:	00 00                	add    BYTE PTR [bx+si],al
    1ae8:	00 00                	add    BYTE PTR [bx+si],al
    1aea:	00 00                	add    BYTE PTR [bx+si],al
    1aec:	00 00                	add    BYTE PTR [bx+si],al
    1aee:	00 00                	add    BYTE PTR [bx+si],al
    1af0:	00 00                	add    BYTE PTR [bx+si],al
    1af2:	00 00                	add    BYTE PTR [bx+si],al
    1af4:	00 00                	add    BYTE PTR [bx+si],al
    1af6:	00 00                	add    BYTE PTR [bx+si],al
    1af8:	00 00                	add    BYTE PTR [bx+si],al
    1afa:	00 00                	add    BYTE PTR [bx+si],al
    1afc:	00 00                	add    BYTE PTR [bx+si],al
    1afe:	00 00                	add    BYTE PTR [bx+si],al
    1b00:	00 00                	add    BYTE PTR [bx+si],al
    1b02:	00 00                	add    BYTE PTR [bx+si],al
    1b04:	00 00                	add    BYTE PTR [bx+si],al
    1b06:	00 00                	add    BYTE PTR [bx+si],al
    1b08:	00 00                	add    BYTE PTR [bx+si],al
    1b0a:	00 00                	add    BYTE PTR [bx+si],al
    1b0c:	00 00                	add    BYTE PTR [bx+si],al
    1b0e:	00 00                	add    BYTE PTR [bx+si],al
    1b10:	00 00                	add    BYTE PTR [bx+si],al
    1b12:	00 00                	add    BYTE PTR [bx+si],al
    1b14:	00 00                	add    BYTE PTR [bx+si],al
    1b16:	00 00                	add    BYTE PTR [bx+si],al
    1b18:	00 00                	add    BYTE PTR [bx+si],al
    1b1a:	00 00                	add    BYTE PTR [bx+si],al
    1b1c:	00 00                	add    BYTE PTR [bx+si],al
    1b1e:	00 00                	add    BYTE PTR [bx+si],al
    1b20:	00 00                	add    BYTE PTR [bx+si],al
    1b22:	00 00                	add    BYTE PTR [bx+si],al
    1b24:	00 00                	add    BYTE PTR [bx+si],al
    1b26:	00 00                	add    BYTE PTR [bx+si],al
    1b28:	00 00                	add    BYTE PTR [bx+si],al
    1b2a:	00 00                	add    BYTE PTR [bx+si],al
    1b2c:	00 00                	add    BYTE PTR [bx+si],al
    1b2e:	00 00                	add    BYTE PTR [bx+si],al
    1b30:	00 00                	add    BYTE PTR [bx+si],al
    1b32:	00 00                	add    BYTE PTR [bx+si],al
    1b34:	00 00                	add    BYTE PTR [bx+si],al
    1b36:	00 00                	add    BYTE PTR [bx+si],al
    1b38:	00 00                	add    BYTE PTR [bx+si],al
    1b3a:	00 00                	add    BYTE PTR [bx+si],al
    1b3c:	00 00                	add    BYTE PTR [bx+si],al
    1b3e:	00 00                	add    BYTE PTR [bx+si],al
    1b40:	00 00                	add    BYTE PTR [bx+si],al
    1b42:	00 00                	add    BYTE PTR [bx+si],al
    1b44:	00 00                	add    BYTE PTR [bx+si],al
    1b46:	00 00                	add    BYTE PTR [bx+si],al
    1b48:	00 00                	add    BYTE PTR [bx+si],al
    1b4a:	00 00                	add    BYTE PTR [bx+si],al
    1b4c:	00 00                	add    BYTE PTR [bx+si],al
    1b4e:	00 00                	add    BYTE PTR [bx+si],al
    1b50:	00 00                	add    BYTE PTR [bx+si],al
    1b52:	00 00                	add    BYTE PTR [bx+si],al
    1b54:	00 00                	add    BYTE PTR [bx+si],al
    1b56:	00 00                	add    BYTE PTR [bx+si],al
    1b58:	00 00                	add    BYTE PTR [bx+si],al
    1b5a:	00 00                	add    BYTE PTR [bx+si],al
    1b5c:	00 00                	add    BYTE PTR [bx+si],al
    1b5e:	00 00                	add    BYTE PTR [bx+si],al
    1b60:	00 00                	add    BYTE PTR [bx+si],al
    1b62:	00 00                	add    BYTE PTR [bx+si],al
    1b64:	00 00                	add    BYTE PTR [bx+si],al
    1b66:	00 00                	add    BYTE PTR [bx+si],al
    1b68:	00 00                	add    BYTE PTR [bx+si],al
    1b6a:	00 00                	add    BYTE PTR [bx+si],al
    1b6c:	00 00                	add    BYTE PTR [bx+si],al
    1b6e:	00 00                	add    BYTE PTR [bx+si],al
    1b70:	00 00                	add    BYTE PTR [bx+si],al
    1b72:	00 00                	add    BYTE PTR [bx+si],al
    1b74:	00 00                	add    BYTE PTR [bx+si],al
    1b76:	00 00                	add    BYTE PTR [bx+si],al
    1b78:	00 00                	add    BYTE PTR [bx+si],al
    1b7a:	00 00                	add    BYTE PTR [bx+si],al
    1b7c:	00 00                	add    BYTE PTR [bx+si],al
    1b7e:	00 00                	add    BYTE PTR [bx+si],al
    1b80:	00 00                	add    BYTE PTR [bx+si],al
    1b82:	00 00                	add    BYTE PTR [bx+si],al
    1b84:	00 00                	add    BYTE PTR [bx+si],al
    1b86:	00 00                	add    BYTE PTR [bx+si],al
    1b88:	00 00                	add    BYTE PTR [bx+si],al
    1b8a:	00 00                	add    BYTE PTR [bx+si],al
    1b8c:	00 00                	add    BYTE PTR [bx+si],al
    1b8e:	00 00                	add    BYTE PTR [bx+si],al
    1b90:	00 00                	add    BYTE PTR [bx+si],al
    1b92:	00 00                	add    BYTE PTR [bx+si],al
    1b94:	00 00                	add    BYTE PTR [bx+si],al
    1b96:	00 00                	add    BYTE PTR [bx+si],al
    1b98:	00 00                	add    BYTE PTR [bx+si],al
    1b9a:	00 00                	add    BYTE PTR [bx+si],al
    1b9c:	00 00                	add    BYTE PTR [bx+si],al
    1b9e:	00 00                	add    BYTE PTR [bx+si],al
    1ba0:	00 00                	add    BYTE PTR [bx+si],al
    1ba2:	00 00                	add    BYTE PTR [bx+si],al
    1ba4:	00 00                	add    BYTE PTR [bx+si],al
    1ba6:	00 00                	add    BYTE PTR [bx+si],al
    1ba8:	00 00                	add    BYTE PTR [bx+si],al
    1baa:	00 00                	add    BYTE PTR [bx+si],al
    1bac:	00 00                	add    BYTE PTR [bx+si],al
    1bae:	00 00                	add    BYTE PTR [bx+si],al
    1bb0:	00 00                	add    BYTE PTR [bx+si],al
    1bb2:	00 00                	add    BYTE PTR [bx+si],al
    1bb4:	00 00                	add    BYTE PTR [bx+si],al
    1bb6:	00 00                	add    BYTE PTR [bx+si],al
    1bb8:	00 00                	add    BYTE PTR [bx+si],al
    1bba:	00 00                	add    BYTE PTR [bx+si],al
    1bbc:	00 00                	add    BYTE PTR [bx+si],al
    1bbe:	00 00                	add    BYTE PTR [bx+si],al
    1bc0:	00 00                	add    BYTE PTR [bx+si],al
    1bc2:	00 00                	add    BYTE PTR [bx+si],al
    1bc4:	00 00                	add    BYTE PTR [bx+si],al
    1bc6:	00 00                	add    BYTE PTR [bx+si],al
    1bc8:	00 00                	add    BYTE PTR [bx+si],al
    1bca:	00 00                	add    BYTE PTR [bx+si],al
    1bcc:	02 1a                	add    bl,BYTE PTR [bp+si]
    1bce:	00 1b                	add    BYTE PTR [bp+di],bl
    1bd0:	00 1c                	add    BYTE PTR [si],bl
    1bd2:	00 1d                	add    BYTE PTR [di],bl
    1bd4:	00 1e 00 1f          	add    BYTE PTR ds:0x1f00,bl
    1bd8:	00 20                	add    BYTE PTR [bx+si],ah
    1bda:	00 21                	add    BYTE PTR [bx+di],ah
    1bdc:	00 22                	add    BYTE PTR [bp+si],ah
    1bde:	00 23                	add    BYTE PTR [bp+di],ah
    1be0:	00 24                	add    BYTE PTR [si],ah
    1be2:	00 25                	add    BYTE PTR [di],ah
    1be4:	00 29                	add    BYTE PTR [bx+di],ch
    1be6:	00 80 80 80          	add    BYTE PTR [bx+si-0x7f80],al
    1bea:	80 80 80 80 80       	add    BYTE PTR [bx+si-0x7f80],0x80
    1bef:	80 80 80 30 00       	add    BYTE PTR [bx+si+0x3080],0x0
    1bf4:	45                   	inc    bp
    1bf5:	fe 00                	inc    BYTE PTR [bx+si]
    1bf7:	ff 00                	inc    WORD PTR [bx+si]
    1bf9:	00 00                	add    BYTE PTR [bx+si],al
    1bfb:	00 00                	add    BYTE PTR [bx+si],al
    1bfd:	2b 00                	sub    ax,WORD PTR [bx+si]
    1bff:	2c 00                	sub    al,0x0
    1c01:	2d 00 2e             	sub    ax,0x2e00
    1c04:	00 2f                	add    BYTE PTR [bx],ch
    1c06:	00 00                	add    BYTE PTR [bx+si],al
    1c08:	00 8c c8 8e          	add    BYTE PTR [si-0x7138],cl
    1c0c:	d8 c6                	fadd   st,st(6)
    1c0e:	06                   	push   es
    1c0f:	b0 1e                	mov    al,0x1e
    1c11:	09 c6                	or     si,ax
    1c13:	06                   	push   es
    1c14:	b1 1e                	mov    cl,0x1e
    1c16:	00 c6                	add    dh,al
    1c18:	06                   	push   es
    1c19:	b2 1e                	mov    dl,0x1e
    1c1b:	04 c6                	add    al,0xc6
    1c1d:	06                   	push   es
    1c1e:	e6 14                	out    0x14,al
    1c20:	00 c6                	add    dh,al
    1c22:	06                   	push   es
    1c23:	e7 14                	out    0x14,ax
    1c25:	00 c6                	add    dh,al
    1c27:	06                   	push   es
    1c28:	fb                   	sti
    1c29:	14 00                	adc    al,0x0
    1c2b:	c6 06 23 15 00       	mov    BYTE PTR ds:0x1523,0x0
    1c30:	c6 06 1a 15 01       	mov    BYTE PTR ds:0x151a,0x1
    1c35:	c6 06 22 15 04       	mov    BYTE PTR ds:0x1522,0x4
    1c3a:	c6 06 21 15 04       	mov    BYTE PTR ds:0x1521,0x4
    1c3f:	c7 06 d2 14 00 0e    	mov    WORD PTR ds:0x14d2,0xe00
    1c45:	c6 06 b0 14 00       	mov    BYTE PTR ds:0x14b0,0x0
    1c4a:	c7 06 bc 14 58 01    	mov    WORD PTR ds:0x14bc,0x158
    1c50:	c7 06 c0 14 3b 53    	mov    WORD PTR ds:0x14c0,0x533b
    1c56:	e8 40 01             	call   0x1d99
    1c59:	8c c8                	mov    ax,cs
    1c5b:	8e c0                	mov    es,ax
    1c5d:	33 c0                	xor    ax,ax
    1c5f:	a3 d8 14             	mov    ds:0x14d8,ax
    1c62:	a3 d6 14             	mov    ds:0x14d6,ax
    1c65:	a3 dc 14             	mov    ds:0x14dc,ax
    1c68:	a3 da 14             	mov    ds:0x14da,ax
    1c6b:	a2 fa 14             	mov    ds:0x14fa,al
    1c6e:	fe c8                	dec    al
    1c70:	a2 f9 14             	mov    ds:0x14f9,al
    1c73:	b8 cd 1b             	mov    ax,0x1bcd
    1c76:	a3 c6 14             	mov    ds:0x14c6,ax
    1c79:	48                   	dec    ax
    1c7a:	8b d8                	mov    bx,ax
    1c7c:	8a 26 b0 1e          	mov    ah,BYTE PTR ds:0x1eb0
    1c80:	32 c0                	xor    al,al
    1c82:	d1 e0                	shl    ax,1
    1c84:	d1 e0                	shl    ax,1
    1c86:	03 c3                	add    ax,bx
    1c88:	a3 c8 14             	mov    ds:0x14c8,ax
    1c8b:	8b d8                	mov    bx,ax
    1c8d:	80 3e b1 1e 00       	cmp    BYTE PTR ds:0x1eb1,0x0
    1c92:	74 0e                	je     0x1ca2
    1c94:	8b f8                	mov    di,ax
    1c96:	32 c9                	xor    cl,cl
    1c98:	8a 2e b1 1e          	mov    ch,BYTE PTR ds:0x1eb1
    1c9c:	d1 e1                	shl    cx,1
    1c9e:	33 c0                	xor    ax,ax
    1ca0:	f3 ab                	rep stos WORD PTR es:[di],ax
    1ca2:	8a 26 b1 1e          	mov    ah,BYTE PTR ds:0x1eb1
    1ca6:	32 c0                	xor    al,al
    1ca8:	d1 e0                	shl    ax,1
    1caa:	d1 e0                	shl    ax,1
    1cac:	03 c3                	add    ax,bx
    1cae:	a3 ca 14             	mov    ds:0x14ca,ax
    1cb1:	80 3e b2 1e 00       	cmp    BYTE PTR ds:0x1eb2,0x0
    1cb6:	74 0d                	je     0x1cc5
    1cb8:	8b f8                	mov    di,ax
    1cba:	b8 00 01             	mov    ax,0x100
    1cbd:	b9 80 00             	mov    cx,0x80
    1cc0:	f3 ab                	rep stos WORD PTR es:[di],ax
    1cc2:	c6 05 80             	mov    BYTE PTR [di],0x80
    1cc5:	fa                   	cli
    1cc6:	e8 4f 00             	call   0x1d18
    1cc9:	33 c0                	xor    ax,ax
    1ccb:	8e c0                	mov    es,ax
    1ccd:	80 3e e5 14 00       	cmp    BYTE PTR ds:0x14e5,0x0
    1cd2:	74 1e                	je     0x1cf2
    1cd4:	8b 1e 80 01          	mov    bx,WORD PTR ds:0x180
    1cd8:	26 c4 1f             	les    bx,DWORD PTR es:[bx]
    1cdb:	89 1e 7a 01          	mov    WORD PTR ds:0x17a,bx
    1cdf:	8c 06 7c 01          	mov    WORD PTR ds:0x17c,es
    1ce3:	8e c0                	mov    es,ax
    1ce5:	8b 1e 80 01          	mov    bx,WORD PTR ds:0x180
    1ce9:	26 c7 07 1c 12       	mov    WORD PTR es:[bx],0x121c
    1cee:	26 8c 4f 02          	mov    WORD PTR es:[bx+0x2],cs
    1cf2:	8e c0                	mov    es,ax
    1cf4:	26 c4 1e 80 01       	les    bx,DWORD PTR es:0x180
    1cf9:	89 1e 76 01          	mov    WORD PTR ds:0x176,bx
    1cfd:	8c 06 78 01          	mov    WORD PTR ds:0x178,es
    1d01:	8e c0                	mov    es,ax
    1d03:	26 c7 06 80 01 74 01 	mov    WORD PTR es:0x180,0x174
    1d0a:	26 8c 0e 82 01       	mov    WORD PTR es:0x182,cs
    1d0f:	e8 41 00             	call   0x1d53
    1d12:	fb                   	sti
    1d13:	fb                   	sti
    1d14:	e8 f8 e4             	call   0x20f
    1d17:	c3                   	ret
    1d18:	e8 56 00             	call   0x1d71
    1d1b:	72 30                	jb     0x1d4d
    1d1d:	c6 06 82 01 00       	mov    BYTE PTR ds:0x182,0x0
    1d22:	c7 06 80 01 20 00    	mov    WORD PTR ds:0x180,0x20
    1d28:	c7 06 b4 14 21 00    	mov    WORD PTR ds:0x14b4,0x21
    1d2e:	c6 06 b6 14 01       	mov    BYTE PTR ds:0x14b6,0x1
    1d33:	c6 06 b7 14 fe       	mov    BYTE PTR ds:0x14b7,0xfe
    1d38:	c7 06 b1 14 20 00    	mov    WORD PTR ds:0x14b1,0x20
    1d3e:	c6 06 b3 14 20       	mov    BYTE PTR ds:0x14b3,0x20
    1d43:	8c c8                	mov    ax,cs
    1d45:	8e c0                	mov    es,ax
    1d47:	c6 06 e5 14 01       	mov    BYTE PTR ds:0x14e5,0x1
    1d4c:	c3                   	ret
    1d4d:	c6 06 e5 14 00       	mov    BYTE PTR ds:0x14e5,0x0
    1d52:	c3                   	ret
    1d53:	80 3e e5 14 00       	cmp    BYTE PTR ds:0x14e5,0x0
    1d58:	74 16                	je     0x1d70
    1d5a:	8c c8                	mov    ax,cs
    1d5c:	8e c0                	mov    es,ax
    1d5e:	e8 26 e5             	call   0x287
    1d61:	e8 53 e5             	call   0x2b7
    1d64:	e8 97 e5             	call   0x2fe
    1d67:	e8 d2 ef             	call   0xd3c
    1d6a:	a0 82 01             	mov    al,ds:0x182
    1d6d:	e8 aa f6             	call   0x141a
    1d70:	c3                   	ret
    1d71:	ba 88 03             	mov    dx,0x388
    1d74:	ec                   	in     al,dx
    1d75:	8a e0                	mov    ah,al
    1d77:	42                   	inc    dx
    1d78:	ec                   	in     al,dx
    1d79:	22 c4                	and    al,ah
    1d7b:	fe c0                	inc    al
    1d7d:	74 13                	je     0x1d92
    1d7f:	c7 06 9f 14 88 03    	mov    WORD PTR ds:0x149f,0x388
    1d85:	c7 06 a1 14 89 03    	mov    WORD PTR ds:0x14a1,0x389
    1d8b:	c6 06 e5 14 01       	mov    BYTE PTR ds:0x14e5,0x1
    1d90:	f8                   	clc
    1d91:	c3                   	ret
    1d92:	c6 06 e5 14 00       	mov    BYTE PTR ds:0x14e5,0x0
    1d97:	f9                   	stc
    1d98:	c3                   	ret
    1d99:	e8 2a 00             	call   0x1dc6
    1d9c:	1e                   	push   ds
    1d9d:	8c cb                	mov    bx,cs
    1d9f:	8e db                	mov    ds,bx
    1da1:	a3 2e 15             	mov    ds:0x152e,ax
    1da4:	33 c9                	xor    cx,cx
    1da6:	33 d2                	xor    dx,dx
    1da8:	bb 74 11             	mov    bx,0x1174
    1dab:	41                   	inc    cx
    1dac:	03 d0                	add    dx,ax
    1dae:	3b d3                	cmp    dx,bx
    1db0:	72 f9                	jb     0x1dab
    1db2:	89 0e 2c 15          	mov    WORD PTR ds:0x152c,cx
    1db6:	bb 38 7a             	mov    bx,0x7a38
    1db9:	41                   	inc    cx
    1dba:	03 d0                	add    dx,ax
    1dbc:	3b d3                	cmp    dx,bx
    1dbe:	72 f9                	jb     0x1db9
    1dc0:	89 0e 30 15          	mov    WORD PTR ds:0x1530,cx
    1dc4:	1f                   	pop    ds
    1dc5:	c3                   	ret
    1dc6:	53                   	push   bx
    1dc7:	51                   	push   cx
    1dc8:	52                   	push   dx
    1dc9:	1e                   	push   ds
    1dca:	06                   	push   es
    1dcb:	fa                   	cli
    1dcc:	33 c0                	xor    ax,ax
    1dce:	8e c0                	mov    es,ax
    1dd0:	8c c8                	mov    ax,cs
    1dd2:	8e d8                	mov    ds,ax
    1dd4:	26 a1 20 00          	mov    ax,es:0x20
    1dd8:	a3 a4 1e             	mov    ds:0x1ea4,ax
    1ddb:	26 a1 22 00          	mov    ax,es:0x22
    1ddf:	a3 a6 1e             	mov    ds:0x1ea6,ax
    1de2:	e4 21                	in     al,0x21
    1de4:	a2 a8 1e             	mov    ds:0x1ea8,al
    1de7:	b0 fe                	mov    al,0xfe
    1de9:	e6 21                	out    0x21,al
    1deb:	bb a6 04             	mov    bx,0x4a6
    1dee:	b0 36                	mov    al,0x36
    1df0:	e6 43                	out    0x43,al
    1df2:	b9 0a 00             	mov    cx,0xa
    1df5:	e2 fe                	loop   0x1df5
    1df7:	8a c3                	mov    al,bl
    1df9:	e6 40                	out    0x40,al
    1dfb:	b9 0a 00             	mov    cx,0xa
    1dfe:	e2 fe                	loop   0x1dfe
    1e00:	8a c7                	mov    al,bh
    1e02:	e6 40                	out    0x40,al
    1e04:	26 c7 06 20 00 93 1e 	mov    WORD PTR es:0x20,0x1e93
    1e0b:	26 8c 0e 22 00       	mov    WORD PTR es:0x22,cs
    1e10:	fb                   	sti
    1e11:	c7 06 aa 1e 00 00    	mov    WORD PTR ds:0x1eaa,0x0
    1e17:	83 3e aa 1e 06       	cmp    WORD PTR ds:0x1eaa,0x6
    1e1c:	72 f9                	jb     0x1e17
    1e1e:	c7 06 aa 1e 00 00    	mov    WORD PTR ds:0x1eaa,0x0
    1e24:	ba 00 00             	mov    dx,0x0
    1e27:	b8 00 00             	mov    ax,0x0
    1e2a:	83 c0 01             	add    ax,0x1
    1e2d:	83 d2 00             	adc    dx,0x0
    1e30:	83 3e aa 1e 06       	cmp    WORD PTR ds:0x1eaa,0x6
    1e35:	72 f3                	jb     0x1e2a
    1e37:	a3 ac 1e             	mov    ds:0x1eac,ax
    1e3a:	89 16 ae 1e          	mov    WORD PTR ds:0x1eae,dx
    1e3e:	fa                   	cli
    1e3f:	b0 36                	mov    al,0x36
    1e41:	e6 43                	out    0x43,al
    1e43:	b9 0a 00             	mov    cx,0xa
    1e46:	e2 fe                	loop   0x1e46
    1e48:	b0 ff                	mov    al,0xff
    1e4a:	e6 40                	out    0x40,al
    1e4c:	b9 0a 00             	mov    cx,0xa
    1e4f:	e2 fe                	loop   0x1e4f
    1e51:	e6 40                	out    0x40,al
    1e53:	a0 a8 1e             	mov    al,ds:0x1ea8
    1e56:	e6 21                	out    0x21,al
    1e58:	a1 a4 1e             	mov    ax,ds:0x1ea4
    1e5b:	26 a3 20 00          	mov    es:0x20,ax
    1e5f:	a1 a6 1e             	mov    ax,ds:0x1ea6
    1e62:	26 a3 22 00          	mov    es:0x22,ax
    1e66:	fb                   	sti
    1e67:	8b 16 ae 1e          	mov    dx,WORD PTR ds:0x1eae
    1e6b:	a1 ac 1e             	mov    ax,ds:0x1eac
    1e6e:	83 fa 63             	cmp    dx,0x63
    1e71:	72 03                	jb     0x1e76
    1e73:	ba 63 00             	mov    dx,0x63
    1e76:	bb 64 00             	mov    bx,0x64
    1e79:	f7 f3                	div    bx
    1e7b:	8b d8                	mov    bx,ax
    1e7d:	ba 00 00             	mov    dx,0x0
    1e80:	b8 50 c3             	mov    ax,0xc350
    1e83:	f7 f3                	div    bx
    1e85:	83 f8 00             	cmp    ax,0x0
    1e88:	75 03                	jne    0x1e8d
    1e8a:	b8 01 00             	mov    ax,0x1
    1e8d:	07                   	pop    es
    1e8e:	1f                   	pop    ds
    1e8f:	5a                   	pop    dx
    1e90:	59                   	pop    cx
    1e91:	5b                   	pop    bx
    1e92:	c3                   	ret
    1e93:	1e                   	push   ds
    1e94:	50                   	push   ax
    1e95:	8c c8                	mov    ax,cs
    1e97:	8e d8                	mov    ds,ax
    1e99:	ff 06 aa 1e          	inc    WORD PTR ds:0x1eaa
    1e9d:	b0 20                	mov    al,0x20
    1e9f:	e6 20                	out    0x20,al
    1ea1:	58                   	pop    ax
    1ea2:	1f                   	pop    ds
    1ea3:	cf                   	iret
    1ea4:	00 00                	add    BYTE PTR [bx+si],al
    1ea6:	00 00                	add    BYTE PTR [bx+si],al
    1ea8:	00 00                	add    BYTE PTR [bx+si],al
    1eaa:	00 00                	add    BYTE PTR [bx+si],al
    1eac:	00 00                	add    BYTE PTR [bx+si],al
    1eae:	00 00                	add    BYTE PTR [bx+si],al
    1eb0:	00 00                	add    BYTE PTR [bx+si],al
    1eb2:	00 0d                	add    BYTE PTR [di],cl
    1eb4:	0a 4d 75             	or     cl,BYTE PTR [di+0x75]
    1eb7:	73 69                	jae    0x1f22
    1eb9:	63 20                	arpl   WORD PTR [bx+si],sp
    1ebb:	44                   	inc    sp
    1ebc:	72 69                	jb     0x1f27
    1ebe:	76 65                	jbe    0x1f25
    1ec0:	72 20                	jb     0x1ee2
    1ec2:	50                   	push   ax
    1ec3:	2e 4d                	cs dec bp
    1ec5:	2e 44                	cs inc sp
    1ec7:	2e 20 66 6f          	and    BYTE PTR cs:[bp+0x6f],ah
    1ecb:	72 20                	jb     0x1eed
    1ecd:	49                   	dec    cx
    1ece:	42                   	inc    dx
    1ecf:	4d                   	dec    bp
    1ed0:	50                   	push   ax
    1ed1:	43                   	inc    bx
    1ed2:	2f                   	das
    1ed3:	4f                   	dec    di
    1ed4:	50                   	push   ax
    1ed5:	4c                   	dec    sp
    1ed6:	20 56 65             	and    BYTE PTR [bp+0x65],dl
    1ed9:	72 73                	jb     0x1f4e
    1edb:	69 6f 6e 20 34       	imul   bp,WORD PTR [bx+0x6e],0x3420
    1ee0:	2e 35 65 0d          	cs xor ax,0xd65
    1ee4:	0a 43 6f             	or     al,BYTE PTR [bp+di+0x6f]
    1ee7:	70 79                	jo     0x1f62
    1ee9:	72 69                	jb     0x1f54
    1eeb:	67 68 74 20          	addr32 push 0x2074
    1eef:	28 43 29             	sub    BYTE PTR [bp+di+0x29],al
    1ef2:	31 39                	xor    WORD PTR [bx+di],di
    1ef4:	38 39                	cmp    BYTE PTR [bx+di],bh
    1ef6:	2c 4f                	sub    al,0x4f
    1ef8:	63 74 2e             	arpl   WORD PTR [si+0x2e],si
    1efb:	31 35                	xor    WORD PTR [di],si
    1efd:	74 68                	je     0x1f67
    1eff:	20 31                	and    BYTE PTR [bx+di],dh
    1f01:	39 39                	cmp    WORD PTR [bx+di],di
    1f03:	33 20                	xor    sp,WORD PTR [bx+si]
    1f05:	4a                   	dec    dx
    1f06:	41                   	inc    cx
    1f07:	50                   	push   ax
    1f08:	41                   	inc    cx
    1f09:	4e                   	dec    si
    1f0a:	20 20                	and    BYTE PTR [bx+si],ah
    1f0c:	62 79 20             	bound  di,DWORD PTR [bx+di+0x20]
    1f0f:	4d                   	dec    bp
    1f10:	2e 4b                	cs dec bx
    1f12:	61                   	popa
    1f13:	6a 69                	push   0x69
    1f15:	68 61 72             	push   0x7261
    1f18:	61                   	popa
    1f19:	28 4b 41             	sub    BYTE PTR [bp+di+0x41],cl
    1f1c:	4a                   	dec    dx
    1f1d:	41                   	inc    cx
    1f1e:	29 2e 0d 0a          	sub    WORD PTR ds:0xa0d,bp
    1f22:	24                   	.byte 0x24
