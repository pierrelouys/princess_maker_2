; MMD.COM
; Type: DOS COM executable
; Source: data/MMD.COM
; File size: 4761 bytes
; SHA-256: fff7ca5fff19ae56279f78aa88c446861f520359076dfe17b78d08fde7747b63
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
     10d:	00 ba 44 13          	add    BYTE PTR [bp+si+0x1344],bh
     111:	b4 09                	mov    ah,0x9
     113:	cd 21                	int    0x21
     115:	b4 4c                	mov    ah,0x4c
     117:	b0 00                	mov    al,0x0
     119:	cd 21                	int    0x21
     11b:	eb fe                	jmp    0x11b
     11d:	c7 06 08 01 00 00    	mov    WORD PTR ds:0x108,0x0
     123:	a1 0a 01             	mov    ax,ds:0x10a
     126:	83 f8 00             	cmp    ax,0x0
     129:	74 03                	je     0x12e
     12b:	eb 0f                	jmp    0x13c
     12d:	c3                   	ret
     12e:	0e                   	push   cs
     12f:	e8 5d 11             	call   0x128f
     132:	72 02                	jb     0x136
     134:	eb 06                	jmp    0x13c
     136:	c7 06 08 01 01 00    	mov    WORD PTR ds:0x108,0x1
     13c:	cb                   	retf
     13d:	00 00                	add    BYTE PTR [bx+si],al
     13f:	30 03                	xor    BYTE PTR [bp+di],al
     141:	31 03                	xor    WORD PTR [bp+di],ax
     143:	21 00                	and    WORD PTR [bx+si],ax
     145:	a1 00 fa             	mov    ax,ds:0xfa00
     148:	fc                   	cld
     149:	06                   	push   es
     14a:	53                   	push   bx
     14b:	51                   	push   cx
     14c:	56                   	push   si
     14d:	57                   	push   di
     14e:	8c db                	mov    bx,ds
     150:	2e 89 1e 3b 0b       	mov    WORD PTR cs:0xb3b,bx
     155:	8c cb                	mov    bx,cs
     157:	8e db                	mov    ds,bx
     159:	8e c3                	mov    es,bx
     15b:	a2 37 0b             	mov    ds:0xb37,al
     15e:	88 26 38 0b          	mov    BYTE PTR ds:0xb38,ah
     162:	89 16 39 0b          	mov    WORD PTR ds:0xb39,dx
     166:	02 e4                	add    ah,ah
     168:	8a dc                	mov    bl,ah
     16a:	32 ff                	xor    bh,bh
     16c:	8b b7 8b 01          	mov    si,WORD PTR [bx+0x18b]
     170:	ff d6                	call   si
     172:	5f                   	pop    di
     173:	5e                   	pop    si
     174:	59                   	pop    cx
     175:	5b                   	pop    bx
     176:	07                   	pop    es
     177:	8b 16 39 0b          	mov    dx,WORD PTR ds:0xb39
     17b:	a1 3b 0b             	mov    ax,ds:0xb3b
     17e:	8e d8                	mov    ds,ax
     180:	2e a0 37 0b          	mov    al,cs:0xb37
     184:	2e 8a 26 38 0b       	mov    ah,BYTE PTR cs:0xb38
     189:	fb                   	sti
     18a:	cf                   	iret
     18b:	62 02                	bound  ax,DWORD PTR [bp+si]
     18d:	e4 02                	in     al,0x2
     18f:	cf                   	iret
     190:	01 da                	add    dx,bx
     192:	01 da                	add    dx,bx
     194:	01 da                	add    dx,bx
     196:	01 b7 01 da          	add    WORD PTR [bx-0x25ff],si
     19a:	01 d3                	add    bx,dx
     19c:	01 da                	add    dx,bx
     19e:	01 da                	add    dx,bx
     1a0:	01 da                	add    dx,bx
     1a2:	01 da                	add    dx,bx
     1a4:	01 da                	add    dx,bx
     1a6:	01 da                	add    dx,bx
     1a8:	01 da                	add    dx,bx
     1aa:	01 c3                	add    bx,ax
     1ac:	01 da                	add    dx,bx
     1ae:	01 da                	add    dx,bx
     1b0:	01 da                	add    dx,bx
     1b2:	01 da                	add    dx,bx
     1b4:	01 2d                	add    WORD PTR [di],bp
     1b6:	0a 8c c8 a3          	or     cl,BYTE PTR [si-0x5c38]
     1ba:	3b 0b                	cmp    cx,WORD PTR [bp+di]
     1bc:	b8 8f 12             	mov    ax,0x128f
     1bf:	a3 39 0b             	mov    ds:0xb39,ax
     1c2:	c3                   	ret
     1c3:	8c c8                	mov    ax,cs
     1c5:	a3 3b 0b             	mov    ds:0xb3b,ax
     1c8:	c7 06 39 0b 51 0b    	mov    WORD PTR ds:0xb39,0xb51
     1ce:	c3                   	ret
     1cf:	a2 46 0b             	mov    ds:0xb46,al
     1d2:	c3                   	ret
     1d3:	a0 45 0b             	mov    al,ds:0xb45
     1d6:	a2 37 0b             	mov    ds:0xb37,al
     1d9:	c3                   	ret
     1da:	c3                   	ret
     1db:	8b 16 41 01          	mov    dx,WORD PTR ds:0x141
     1df:	ec                   	in     al,dx
     1e0:	d0 c0                	rol    al,1
     1e2:	72 fb                	jb     0x1df
     1e4:	8b 16 3f 01          	mov    dx,WORD PTR ds:0x13f
     1e8:	ec                   	in     al,dx
     1e9:	c3                   	ret
     1ea:	50                   	push   ax
     1eb:	8b 16 41 01          	mov    dx,WORD PTR ds:0x141
     1ef:	ec                   	in     al,dx
     1f0:	a8 40                	test   al,0x40
     1f2:	75 fb                	jne    0x1ef
     1f4:	58                   	pop    ax
     1f5:	ee                   	out    dx,al
     1f6:	fa                   	cli
     1f7:	e8 e1 ff             	call   0x1db
     1fa:	3c fe                	cmp    al,0xfe
     1fc:	75 f9                	jne    0x1f7
     1fe:	c3                   	ret
     1ff:	50                   	push   ax
     200:	8b 16 41 01          	mov    dx,WORD PTR ds:0x141
     204:	ec                   	in     al,dx
     205:	24 40                	and    al,0x40
     207:	75 fb                	jne    0x204
     209:	58                   	pop    ax
     20a:	8b 16 3f 01          	mov    dx,WORD PTR ds:0x13f
     20e:	ee                   	out    dx,al
     20f:	c3                   	ret
     210:	3c 08                	cmp    al,0x8
     212:	73 07                	jae    0x21b
     214:	2e 8b 16 43 01       	mov    dx,WORD PTR cs:0x143
     219:	eb 0b                	jmp    0x226
     21b:	3c 0f                	cmp    al,0xf
     21d:	73 19                	jae    0x238
     21f:	2c 08                	sub    al,0x8
     221:	2e 8b 16 45 01       	mov    dx,WORD PTR cs:0x145
     226:	8a c8                	mov    cl,al
     228:	b0 01                	mov    al,0x1
     22a:	e3 02                	jcxz   0x22e
     22c:	d2 e0                	shl    al,cl
     22e:	f6 d0                	not    al
     230:	8a d8                	mov    bl,al
     232:	ec                   	in     al,dx
     233:	22 c3                	and    al,bl
     235:	ee                   	out    dx,al
     236:	f8                   	clc
     237:	c3                   	ret
     238:	f9                   	stc
     239:	c3                   	ret
     23a:	3c 08                	cmp    al,0x8
     23c:	73 07                	jae    0x245
     23e:	2e 8b 16 43 01       	mov    dx,WORD PTR cs:0x143
     243:	eb 0b                	jmp    0x250
     245:	3c 0f                	cmp    al,0xf
     247:	73 17                	jae    0x260
     249:	2c 08                	sub    al,0x8
     24b:	2e 8b 16 45 01       	mov    dx,WORD PTR cs:0x145
     250:	8a c8                	mov    cl,al
     252:	b0 01                	mov    al,0x1
     254:	e3 02                	jcxz   0x258
     256:	d2 e0                	shl    al,cl
     258:	8a d8                	mov    bl,al
     25a:	ec                   	in     al,dx
     25b:	0a c3                	or     al,bl
     25d:	ee                   	out    dx,al
     25e:	f8                   	clc
     25f:	c3                   	ret
     260:	f9                   	stc
     261:	c3                   	ret
     262:	fa                   	cli
     263:	fc                   	cld
     264:	e8 b4 08             	call   0xb1b
     267:	c6 06 43 0b 00       	mov    BYTE PTR ds:0xb43,0x0
     26c:	bf 51 0b             	mov    di,0xb51
     26f:	b9 3e 07             	mov    cx,0x73e
     272:	32 c0                	xor    al,al
     274:	f3 aa                	rep stos BYTE PTR es:[di],al
     276:	bf 51 0b             	mov    di,0xb51
     279:	bb 91 12             	mov    bx,0x1291
     27c:	b9 12 00             	mov    cx,0x12
     27f:	8b 07                	mov    ax,WORD PTR [bx]
     281:	05 8f 12             	add    ax,0x128f
     284:	89 05                	mov    WORD PTR [di],ax
     286:	c6 45 04 01          	mov    BYTE PTR [di+0x4],0x1
     28a:	33 c0                	xor    ax,ax
     28c:	89 45 25             	mov    WORD PTR [di+0x25],ax
     28f:	89 45 27             	mov    WORD PTR [di+0x27],ax
     292:	8a 47 03             	mov    al,BYTE PTR [bx+0x3]
     295:	88 45 02             	mov    BYTE PTR [di+0x2],al
     298:	b0 7f                	mov    al,0x7f
     29a:	88 45 29             	mov    BYTE PTR [di+0x29],al
     29d:	c6 45 63 10          	mov    BYTE PTR [di+0x63],0x10
     2a1:	c6 45 64 16          	mov    BYTE PTR [di+0x64],0x16
     2a5:	c6 45 65 10          	mov    BYTE PTR [di+0x65],0x10
     2a9:	c6 45 66 00          	mov    BYTE PTR [di+0x66],0x0
     2ad:	8a 47 02             	mov    al,BYTE PTR [bx+0x2]
     2b0:	a8 80                	test   al,0x80
     2b2:	75 0e                	jne    0x2c2
     2b4:	02 c0                	add    al,al
     2b6:	24 80                	and    al,0x80
     2b8:	0a 47 02             	or     al,BYTE PTR [bx+0x2]
     2bb:	02 06 90 12          	add    al,BYTE PTR ds:0x1290
     2bf:	88 45 03             	mov    BYTE PTR [di+0x3],al
     2c2:	83 c3 04             	add    bx,0x4
     2c5:	83 c7 67             	add    di,0x67
     2c8:	e2 b5                	loop   0x27f
     2ca:	32 c0                	xor    al,al
     2cc:	a2 45 0b             	mov    ds:0xb45,al
     2cf:	a2 46 0b             	mov    ds:0xb46,al
     2d2:	a2 48 0b             	mov    ds:0xb48,al
     2d5:	c6 06 49 0b 40       	mov    BYTE PTR ds:0xb49,0x40
     2da:	e8 77 07             	call   0xa54
     2dd:	c6 06 43 0b 01       	mov    BYTE PTR ds:0xb43,0x1
     2e2:	fb                   	sti
     2e3:	c3                   	ret
     2e4:	fa                   	cli
     2e5:	80 3e 43 0b 01       	cmp    BYTE PTR ds:0xb43,0x1
     2ea:	75 03                	jne    0x2ef
     2ec:	e8 0a 00             	call   0x2f9
     2ef:	c6 06 43 0b 00       	mov    BYTE PTR ds:0xb43,0x0
     2f4:	e8 24 08             	call   0xb1b
     2f7:	fb                   	sti
     2f8:	c3                   	ret
     2f9:	bf 51 0b             	mov    di,0xb51
     2fc:	e8 d4 06             	call   0x9d3
     2ff:	bf b8 0b             	mov    di,0xbb8
     302:	e8 ce 06             	call   0x9d3
     305:	bf 1f 0c             	mov    di,0xc1f
     308:	e8 c8 06             	call   0x9d3
     30b:	bf 86 0c             	mov    di,0xc86
     30e:	e8 c2 06             	call   0x9d3
     311:	bf ed 0c             	mov    di,0xced
     314:	e8 bc 06             	call   0x9d3
     317:	bf 54 0d             	mov    di,0xd54
     31a:	e8 b6 06             	call   0x9d3
     31d:	bf bb 0d             	mov    di,0xdbb
     320:	e8 b0 06             	call   0x9d3
     323:	bf 22 0e             	mov    di,0xe22
     326:	e8 aa 06             	call   0x9d3
     329:	bf 89 0e             	mov    di,0xe89
     32c:	e8 a4 06             	call   0x9d3
     32f:	bf f0 0e             	mov    di,0xef0
     332:	e8 9e 06             	call   0x9d3
     335:	bf 57 0f             	mov    di,0xf57
     338:	e8 98 06             	call   0x9d3
     33b:	bf be 0f             	mov    di,0xfbe
     33e:	e8 92 06             	call   0x9d3
     341:	bf 25 10             	mov    di,0x1025
     344:	e8 8c 06             	call   0x9d3
     347:	bf 8c 10             	mov    di,0x108c
     34a:	e8 86 06             	call   0x9d3
     34d:	bf f3 10             	mov    di,0x10f3
     350:	e8 80 06             	call   0x9d3
     353:	bf 5a 11             	mov    di,0x115a
     356:	e8 7a 06             	call   0x9d3
     359:	bf c1 11             	mov    di,0x11c1
     35c:	e8 74 06             	call   0x9d3
     35f:	bf 28 12             	mov    di,0x1228
     362:	e8 6e 06             	call   0x9d3
     365:	c3                   	ret
     366:	fa                   	cli
     367:	fc                   	cld
     368:	50                   	push   ax
     369:	53                   	push   bx
     36a:	51                   	push   cx
     36b:	52                   	push   dx
     36c:	2e 8b 16 41 01       	mov    dx,WORD PTR cs:0x141
     371:	ec                   	in     al,dx
     372:	d0 e0                	shl    al,1
     374:	72 1c                	jb     0x392
     376:	2e 80 3e 43 0b 00    	cmp    BYTE PTR cs:0xb43,0x0
     37c:	74 25                	je     0x3a3
     37e:	ec                   	in     al,dx
     37f:	24 80                	and    al,0x80
     381:	75 fb                	jne    0x37e
     383:	2e 8b 16 3f 01       	mov    dx,WORD PTR cs:0x13f
     388:	ec                   	in     al,dx
     389:	3c fd                	cmp    al,0xfd
     38b:	75 16                	jne    0x3a3
     38d:	e8 35 00             	call   0x3c5
     390:	eb 11                	jmp    0x3a3
     392:	2e 80 3e 44 0b 01    	cmp    BYTE PTR cs:0xb44,0x1
     398:	75 09                	jne    0x3a3
     39a:	5a                   	pop    dx
     39b:	59                   	pop    cx
     39c:	5b                   	pop    bx
     39d:	58                   	pop    ax
     39e:	2e ff 2e 4d 0b       	jmp    DWORD PTR cs:0xb4d
     3a3:	b0 20                	mov    al,0x20
     3a5:	e6 a0                	out    0xa0,al
     3a7:	eb 00                	jmp    0x3a9
     3a9:	eb 00                	jmp    0x3ab
     3ab:	eb 00                	jmp    0x3ad
     3ad:	eb 00                	jmp    0x3af
     3af:	e6 20                	out    0x20,al
     3b1:	5a                   	pop    dx
     3b2:	59                   	pop    cx
     3b3:	5b                   	pop    bx
     3b4:	58                   	pop    ax
     3b5:	cf                   	iret
     3b6:	b0 20                	mov    al,0x20
     3b8:	e6 a0                	out    0xa0,al
     3ba:	eb 00                	jmp    0x3bc
     3bc:	eb 00                	jmp    0x3be
     3be:	eb 00                	jmp    0x3c0
     3c0:	eb 00                	jmp    0x3c2
     3c2:	e6 20                	out    0x20,al
     3c4:	c3                   	ret
     3c5:	1e                   	push   ds
     3c6:	06                   	push   es
     3c7:	56                   	push   si
     3c8:	57                   	push   di
     3c9:	55                   	push   bp
     3ca:	8c c8                	mov    ax,cs
     3cc:	8e d8                	mov    ds,ax
     3ce:	8e c0                	mov    es,ax
     3d0:	fe 06 47 0b          	inc    BYTE PTR ds:0xb47
     3d4:	bf 51 0b             	mov    di,0xb51
     3d7:	e8 d1 00             	call   0x4ab
     3da:	bf b8 0b             	mov    di,0xbb8
     3dd:	e8 cb 00             	call   0x4ab
     3e0:	bf 1f 0c             	mov    di,0xc1f
     3e3:	e8 c5 00             	call   0x4ab
     3e6:	bf 86 0c             	mov    di,0xc86
     3e9:	e8 bf 00             	call   0x4ab
     3ec:	bf ed 0c             	mov    di,0xced
     3ef:	e8 b9 00             	call   0x4ab
     3f2:	bf 54 0d             	mov    di,0xd54
     3f5:	e8 b3 00             	call   0x4ab
     3f8:	bf bb 0d             	mov    di,0xdbb
     3fb:	e8 ad 00             	call   0x4ab
     3fe:	bf 22 0e             	mov    di,0xe22
     401:	e8 a7 00             	call   0x4ab
     404:	bf 89 0e             	mov    di,0xe89
     407:	e8 a1 00             	call   0x4ab
     40a:	bf f0 0e             	mov    di,0xef0
     40d:	e8 9b 00             	call   0x4ab
     410:	bf 57 0f             	mov    di,0xf57
     413:	e8 95 00             	call   0x4ab
     416:	bf be 0f             	mov    di,0xfbe
     419:	e8 8f 00             	call   0x4ab
     41c:	bf 25 10             	mov    di,0x1025
     41f:	e8 89 00             	call   0x4ab
     422:	bf 8c 10             	mov    di,0x108c
     425:	e8 83 00             	call   0x4ab
     428:	bf f3 10             	mov    di,0x10f3
     42b:	e8 7d 00             	call   0x4ab
     42e:	bf 5a 11             	mov    di,0x115a
     431:	e8 77 00             	call   0x4ab
     434:	bf c1 11             	mov    di,0x11c1
     437:	e8 71 00             	call   0x4ab
     43a:	bf 28 12             	mov    di,0x1228
     43d:	e8 6b 00             	call   0x4ab
     440:	80 3e 46 0b 00       	cmp    BYTE PTR ds:0xb46,0x0
     445:	74 5e                	je     0x4a5
     447:	a0 47 0b             	mov    al,ds:0xb47
     44a:	24 07                	and    al,0x7
     44c:	75 57                	jne    0x4a5
     44e:	a0 45 0b             	mov    al,ds:0xb45
     451:	02 06 46 0b          	add    al,BYTE PTR ds:0xb46
     455:	78 3c                	js     0x493
     457:	a2 45 0b             	mov    ds:0xb45,al
     45a:	8c d8                	mov    ax,ds
     45c:	8e c0                	mov    es,ax
     45e:	b9 12 00             	mov    cx,0x12
     461:	bf 51 0b             	mov    di,0xb51
     464:	8a 45 02             	mov    al,BYTE PTR [di+0x2]
     467:	3c 10                	cmp    al,0x10
     469:	73 21                	jae    0x48c
     46b:	8a e0                	mov    ah,al
     46d:	b0 d0                	mov    al,0xd0
     46f:	e8 78 fd             	call   0x1ea
     472:	8a c4                	mov    al,ah
     474:	04 b0                	add    al,0xb0
     476:	e8 86 fd             	call   0x1ff
     479:	b0 07                	mov    al,0x7
     47b:	e8 81 fd             	call   0x1ff
     47e:	8a 45 29             	mov    al,BYTE PTR [di+0x29]
     481:	2a 06 45 0b          	sub    al,BYTE PTR ds:0xb45
     485:	73 02                	jae    0x489
     487:	32 c0                	xor    al,al
     489:	e8 73 fd             	call   0x1ff
     48c:	83 c7 67             	add    di,0x67
     48f:	e2 d3                	loop   0x464
     491:	eb 12                	jmp    0x4a5
     493:	c6 06 46 0b 00       	mov    BYTE PTR ds:0xb46,0x0
     498:	c6 06 45 0b ff       	mov    BYTE PTR ds:0xb45,0xff
     49d:	c6 06 43 0b 00       	mov    BYTE PTR ds:0xb43,0x0
     4a2:	e8 76 06             	call   0xb1b
     4a5:	5d                   	pop    bp
     4a6:	5f                   	pop    di
     4a7:	5e                   	pop    si
     4a8:	07                   	pop    es
     4a9:	1f                   	pop    ds
     4aa:	c3                   	ret
     4ab:	80 7d 02 10          	cmp    BYTE PTR [di+0x2],0x10
     4af:	72 03                	jb     0x4b4
     4b1:	e9 d7 00             	jmp    0x58b
     4b4:	8b 35                	mov    si,WORD PTR [di]
     4b6:	b9 10 00             	mov    cx,0x10
     4b9:	bb 05 00             	mov    bx,0x5
     4bc:	80 39 00             	cmp    BYTE PTR [bx+di],0x0
     4bf:	74 20                	je     0x4e1
     4c1:	fe 09                	dec    BYTE PTR [bx+di]
     4c3:	75 1c                	jne    0x4e1
     4c5:	b0 d0                	mov    al,0xd0
     4c7:	e8 20 fd             	call   0x1ea
     4ca:	8a 45 02             	mov    al,BYTE PTR [di+0x2]
     4cd:	04 90                	add    al,0x90
     4cf:	e8 2d fd             	call   0x1ff
     4d2:	8a 41 10             	mov    al,BYTE PTR [bx+di+0x10]
     4d5:	e8 27 fd             	call   0x1ff
     4d8:	32 c0                	xor    al,al
     4da:	e8 22 fd             	call   0x1ff
     4dd:	c6 41 10 00          	mov    BYTE PTR [bx+di+0x10],0x0
     4e1:	43                   	inc    bx
     4e2:	e2 d8                	loop   0x4bc
     4e4:	fe 4d 04             	dec    BYTE PTR [di+0x4]
     4e7:	74 03                	je     0x4ec
     4e9:	e9 9f 00             	jmp    0x58b
     4ec:	ac                   	lods   al,BYTE PTR ds:[si]
     4ed:	3c 80                	cmp    al,0x80
     4ef:	72 29                	jb     0x51a
     4f1:	3c fe                	cmp    al,0xfe
     4f3:	75 03                	jne    0x4f8
     4f5:	e9 aa 03             	jmp    0x8a2
     4f8:	3c 90                	cmp    al,0x90
     4fa:	73 1e                	jae    0x51a
     4fc:	d0 c0                	rol    al,1
     4fe:	d0 c0                	rol    al,1
     500:	d0 c0                	rol    al,1
     502:	d0 c0                	rol    al,1
     504:	8b df                	mov    bx,di
     506:	83 c3 25             	add    bx,0x25
     509:	b9 04 00             	mov    cx,0x4
     50c:	d0 c0                	rol    al,1
     50e:	73 05                	jae    0x515
     510:	8a 24                	mov    ah,BYTE PTR [si]
     512:	46                   	inc    si
     513:	88 27                	mov    BYTE PTR [bx],ah
     515:	43                   	inc    bx
     516:	e2 f4                	loop   0x50c
     518:	eb 0b                	jmp    0x525
     51a:	88 45 25             	mov    BYTE PTR [di+0x25],al
     51d:	ad                   	lods   ax,WORD PTR ds:[si]
     51e:	89 45 26             	mov    WORD PTR [di+0x26],ax
     521:	ac                   	lods   al,BYTE PTR ds:[si]
     522:	88 45 28             	mov    BYTE PTR [di+0x28],al
     525:	8a 45 25             	mov    al,BYTE PTR [di+0x25]
     528:	0a c0                	or     al,al
     52a:	78 60                	js     0x58c
     52c:	02 45 03             	add    al,BYTE PTR [di+0x3]
     52f:	80 7d 27 00          	cmp    BYTE PTR [di+0x27],0x0
     533:	74 47                	je     0x57c
     535:	80 7d 28 00          	cmp    BYTE PTR [di+0x28],0x0
     539:	74 41                	je     0x57c
     53b:	bb 15 00             	mov    bx,0x15
     53e:	b9 10 00             	mov    cx,0x10
     541:	33 d2                	xor    dx,dx
     543:	8a 21                	mov    ah,BYTE PTR [bx+di]
     545:	0a e4                	or     ah,ah
     547:	74 0c                	je     0x555
     549:	3a c4                	cmp    al,ah
     54b:	75 0a                	jne    0x557
     54d:	8a 45 27             	mov    al,BYTE PTR [di+0x27]
     550:	88 41 f0             	mov    BYTE PTR [bx+di-0x10],al
     553:	eb 27                	jmp    0x57c
     555:	8b d3                	mov    dx,bx
     557:	43                   	inc    bx
     558:	e2 e9                	loop   0x543
     55a:	8b da                	mov    bx,dx
     55c:	88 01                	mov    BYTE PTR [bx+di],al
     55e:	50                   	push   ax
     55f:	8a 45 27             	mov    al,BYTE PTR [di+0x27]
     562:	88 41 f0             	mov    BYTE PTR [bx+di-0x10],al
     565:	b0 d0                	mov    al,0xd0
     567:	e8 80 fc             	call   0x1ea
     56a:	8a 45 02             	mov    al,BYTE PTR [di+0x2]
     56d:	04 90                	add    al,0x90
     56f:	e8 8d fc             	call   0x1ff
     572:	58                   	pop    ax
     573:	e8 89 fc             	call   0x1ff
     576:	8a 45 28             	mov    al,BYTE PTR [di+0x28]
     579:	e8 83 fc             	call   0x1ff
     57c:	8a 45 26             	mov    al,BYTE PTR [di+0x26]
     57f:	0a c0                	or     al,al
     581:	75 03                	jne    0x586
     583:	e9 66 ff             	jmp    0x4ec
     586:	88 45 04             	mov    BYTE PTR [di+0x4],al
     589:	89 35                	mov    WORD PTR [di],si
     58b:	c3                   	ret
     58c:	3c 98                	cmp    al,0x98
     58e:	73 03                	jae    0x593
     590:	e9 91 00             	jmp    0x624
     593:	3c c0                	cmp    al,0xc0
     595:	72 e5                	jb     0x57c
     597:	f6 d0                	not    al
     599:	98                   	cbw
     59a:	03 c0                	add    ax,ax
     59c:	bb a4 05             	mov    bx,0x5a4
     59f:	03 d8                	add    bx,ax
     5a1:	2e ff 27             	jmp    WORD PTR cs:[bx]
     5a4:	7c 05                	jl     0x5ab
     5a6:	a2 08 ec             	mov    ds:0xec08,al
     5a9:	04 7c                	add    al,0x7c
     5ab:	05 7c 05             	add    ax,0x57c
     5ae:	7c 05                	jl     0x5b5
     5b0:	a6                   	cmps   BYTE PTR ds:[si],BYTE PTR es:[di]
     5b1:	08 c4                	or     ah,al
     5b3:	08 7c 05             	or     BYTE PTR [si+0x5],bh
     5b6:	7c 05                	jl     0x5bd
     5b8:	7c 05                	jl     0x5bf
     5ba:	7c 05                	jl     0x5c1
     5bc:	7c 05                	jl     0x5c3
     5be:	7c 05                	jl     0x5c5
     5c0:	7c 05                	jl     0x5c7
     5c2:	7c 05                	jl     0x5c9
     5c4:	7c 05                	jl     0x5cb
     5c6:	0c 09                	or     al,0x9
     5c8:	28 09                	sub    BYTE PTR [bx+di],cl
     5ca:	44                   	inc    sp
     5cb:	09 5a 09             	or     WORD PTR [bp+si+0x9],bx
     5ce:	91                   	xchg   cx,ax
     5cf:	09 7c 05             	or     WORD PTR [si+0x5],di
     5d2:	7c 05                	jl     0x5d9
     5d4:	a7                   	cmps   WORD PTR ds:[si],WORD PTR es:[di]
     5d5:	09 c7                	or     di,ax
     5d7:	09 7c 05             	or     WORD PTR [si+0x5],di
     5da:	7c 05                	jl     0x5e1
     5dc:	7c 05                	jl     0x5e3
     5de:	7c 05                	jl     0x5e5
     5e0:	7c 05                	jl     0x5e7
     5e2:	7c 05                	jl     0x5e9
     5e4:	33 08                	xor    cx,WORD PTR [bx+si]
     5e6:	51                   	push   cx
     5e7:	08 42 08             	or     BYTE PTR [bp+si+0x8],al
     5ea:	05 08 7c             	add    ax,0x7c08
     5ed:	05 7c 05             	add    ax,0x57c
     5f0:	7c 05                	jl     0x5f7
     5f2:	7c 05                	jl     0x5f9
     5f4:	7c 05                	jl     0x5fb
     5f6:	7c 05                	jl     0x5fd
     5f8:	7c 05                	jl     0x5ff
     5fa:	7c 05                	jl     0x601
     5fc:	7c 05                	jl     0x603
     5fe:	7c 05                	jl     0x605
     600:	7c 05                	jl     0x607
     602:	7c 05                	jl     0x609
     604:	aa                   	stos   BYTE PTR es:[di],al
     605:	07                   	pop    es
     606:	bc 06 b8             	mov    sp,0xb806
     609:	06                   	push   es
     60a:	b4 06                	mov    ah,0x6
     60c:	78 07                	js     0x615
     60e:	74 07                	je     0x617
     610:	b0 06                	mov    al,0x6
     612:	ac                   	lods   al,BYTE PTR ds:[si]
     613:	06                   	push   es
     614:	a8 06                	test   al,0x6
     616:	41                   	inc    cx
     617:	07                   	pop    es
     618:	f9                   	stc
     619:	06                   	push   es
     61a:	7c 05                	jl     0x621
     61c:	a4                   	movs   BYTE PTR es:[di],BYTE PTR ds:[si]
     61d:	06                   	push   es
     61e:	a0 06 9c             	mov    al,ds:0x9c06
     621:	06                   	push   es
     622:	98                   	cbw
     623:	06                   	push   es
     624:	2c 90                	sub    al,0x90
     626:	73 03                	jae    0x62b
     628:	e9 51 ff             	jmp    0x57c
     62b:	32 e4                	xor    ah,ah
     62d:	03 c0                	add    ax,ax
     62f:	56                   	push   si
     630:	be d9 12             	mov    si,0x12d9
     633:	8b 34                	mov    si,WORD PTR [si]
     635:	81 c6 8f 12          	add    si,0x128f
     639:	03 f0                	add    si,ax
     63b:	8b 34                	mov    si,WORD PTR [si]
     63d:	81 c6 8f 12          	add    si,0x128f
     641:	80 3c f7             	cmp    BYTE PTR [si],0xf7
     644:	74 35                	je     0x67b
     646:	b0 df                	mov    al,0xdf
     648:	e8 9f fb             	call   0x1ea
     64b:	b0 f0                	mov    al,0xf0
     64d:	e8 af fb             	call   0x1ff
     650:	32 e4                	xor    ah,ah
     652:	ac                   	lods   al,BYTE PTR ds:[si]
     653:	0a c0                	or     al,al
     655:	78 07                	js     0x65e
     657:	2a e0                	sub    ah,al
     659:	e8 a3 fb             	call   0x1ff
     65c:	eb f4                	jmp    0x652
     65e:	3c f7                	cmp    al,0xf7
     660:	74 16                	je     0x678
     662:	2c 80                	sub    al,0x80
     664:	74 19                	je     0x67f
     666:	fe c8                	dec    al
     668:	74 1a                	je     0x684
     66a:	fe c8                	dec    al
     66c:	74 1b                	je     0x689
     66e:	fe c8                	dec    al
     670:	74 1c                	je     0x68e
     672:	fe c8                	dec    al
     674:	74 1c                	je     0x692
     676:	eb df                	jmp    0x657
     678:	e8 84 fb             	call   0x1ff
     67b:	5e                   	pop    si
     67c:	e9 fd fe             	jmp    0x57c
     67f:	8a 45 27             	mov    al,BYTE PTR [di+0x27]
     682:	eb d3                	jmp    0x657
     684:	8a 45 28             	mov    al,BYTE PTR [di+0x28]
     687:	eb ce                	jmp    0x657
     689:	8a 45 02             	mov    al,BYTE PTR [di+0x2]
     68c:	eb c9                	jmp    0x657
     68e:	32 e4                	xor    ah,ah
     690:	eb c0                	jmp    0x652
     692:	8a c4                	mov    al,ah
     694:	24 7f                	and    al,0x7f
     696:	eb bf                	jmp    0x657
     698:	b1 08                	mov    cl,0x8
     69a:	eb 22                	jmp    0x6be
     69c:	32 c9                	xor    cl,cl
     69e:	eb 1e                	jmp    0x6be
     6a0:	b1 04                	mov    cl,0x4
     6a2:	eb 1a                	jmp    0x6be
     6a4:	b1 11                	mov    cl,0x11
     6a6:	eb 16                	jmp    0x6be
     6a8:	b1 12                	mov    cl,0x12
     6aa:	eb 12                	jmp    0x6be
     6ac:	b1 13                	mov    cl,0x13
     6ae:	eb 0e                	jmp    0x6be
     6b0:	b1 10                	mov    cl,0x10
     6b2:	eb 0a                	jmp    0x6be
     6b4:	b1 1b                	mov    cl,0x1b
     6b6:	eb 06                	jmp    0x6be
     6b8:	b1 18                	mov    cl,0x18
     6ba:	eb 02                	jmp    0x6be
     6bc:	b1 19                	mov    cl,0x19
     6be:	b0 df                	mov    al,0xdf
     6c0:	e8 27 fb             	call   0x1ea
     6c3:	b0 f0                	mov    al,0xf0
     6c5:	e8 37 fb             	call   0x1ff
     6c8:	b0 43                	mov    al,0x43
     6ca:	e8 32 fb             	call   0x1ff
     6cd:	8a 45 02             	mov    al,BYTE PTR [di+0x2]
     6d0:	0c 10                	or     al,0x10
     6d2:	e8 2a fb             	call   0x1ff
     6d5:	8a 45 27             	mov    al,BYTE PTR [di+0x27]
     6d8:	32 e4                	xor    ah,ah
     6da:	d1 e0                	shl    ax,1
     6dc:	d0 e8                	shr    al,1
     6de:	86 c4                	xchg   ah,al
     6e0:	0a c1                	or     al,cl
     6e2:	e8 1a fb             	call   0x1ff
     6e5:	8a 45 27             	mov    al,BYTE PTR [di+0x27]
     6e8:	e8 14 fb             	call   0x1ff
     6eb:	8a 45 28             	mov    al,BYTE PTR [di+0x28]
     6ee:	e8 0e fb             	call   0x1ff
     6f1:	b0 f7                	mov    al,0xf7
     6f3:	e8 09 fb             	call   0x1ff
     6f6:	e9 83 fe             	jmp    0x57c
     6f9:	b0 df                	mov    al,0xdf
     6fb:	e8 ec fa             	call   0x1ea
     6fe:	b0 f0                	mov    al,0xf0
     700:	e8 fc fa             	call   0x1ff
     703:	b0 43                	mov    al,0x43
     705:	e8 f7 fa             	call   0x1ff
     708:	8a 45 02             	mov    al,BYTE PTR [di+0x2]
     70b:	0c 10                	or     al,0x10
     70d:	e8 ef fa             	call   0x1ff
     710:	b0 15                	mov    al,0x15
     712:	e8 ea fa             	call   0x1ff
     715:	8a 45 27             	mov    al,BYTE PTR [di+0x27]
     718:	e8 e4 fa             	call   0x1ff
     71b:	3c 40                	cmp    al,0x40
     71d:	8a 45 28             	mov    al,BYTE PTR [di+0x28]
     720:	73 03                	jae    0x725
     722:	e8 da fa             	call   0x1ff
     725:	50                   	push   ax
     726:	24 0f                	and    al,0xf
     728:	e8 d4 fa             	call   0x1ff
     72b:	58                   	pop    ax
     72c:	d0 e8                	shr    al,1
     72e:	d0 e8                	shr    al,1
     730:	d0 e8                	shr    al,1
     732:	d0 e8                	shr    al,1
     734:	24 7f                	and    al,0x7f
     736:	e8 c6 fa             	call   0x1ff
     739:	b0 f7                	mov    al,0xf7
     73b:	e8 c1 fa             	call   0x1ff
     73e:	e9 3b fe             	jmp    0x57c
     741:	b0 df                	mov    al,0xdf
     743:	e8 a4 fa             	call   0x1ea
     746:	b0 f0                	mov    al,0xf0
     748:	e8 b4 fa             	call   0x1ff
     74b:	b0 43                	mov    al,0x43
     74d:	e8 af fa             	call   0x1ff
     750:	b0 75                	mov    al,0x75
     752:	e8 aa fa             	call   0x1ff
     755:	8a 45 02             	mov    al,BYTE PTR [di+0x2]
     758:	e8 a4 fa             	call   0x1ff
     75b:	b0 10                	mov    al,0x10
     75d:	e8 9f fa             	call   0x1ff
     760:	8a 45 27             	mov    al,BYTE PTR [di+0x27]
     763:	e8 99 fa             	call   0x1ff
     766:	8a 45 28             	mov    al,BYTE PTR [di+0x28]
     769:	e8 93 fa             	call   0x1ff
     76c:	b0 f7                	mov    al,0xf7
     76e:	e8 8e fa             	call   0x1ff
     771:	e9 08 fe             	jmp    0x57c
     774:	b1 7b                	mov    cl,0x7b
     776:	eb 02                	jmp    0x77a
     778:	b1 7c                	mov    cl,0x7c
     77a:	b0 df                	mov    al,0xdf
     77c:	e8 6b fa             	call   0x1ea
     77f:	b0 f0                	mov    al,0xf0
     781:	e8 7b fa             	call   0x1ff
     784:	b0 43                	mov    al,0x43
     786:	e8 76 fa             	call   0x1ff
     789:	8a 45 02             	mov    al,BYTE PTR [di+0x2]
     78c:	0c 10                	or     al,0x10
     78e:	e8 6e fa             	call   0x1ff
     791:	8a c1                	mov    al,cl
     793:	e8 69 fa             	call   0x1ff
     796:	8a 45 27             	mov    al,BYTE PTR [di+0x27]
     799:	e8 63 fa             	call   0x1ff
     79c:	8a 45 28             	mov    al,BYTE PTR [di+0x28]
     79f:	e8 5d fa             	call   0x1ff
     7a2:	b0 f7                	mov    al,0xf7
     7a4:	e8 58 fa             	call   0x1ff
     7a7:	e9 d2 fd             	jmp    0x57c
     7aa:	b1 1a                	mov    cl,0x1a
     7ac:	b0 df                	mov    al,0xdf
     7ae:	e8 39 fa             	call   0x1ea
     7b1:	b0 f0                	mov    al,0xf0
     7b3:	e8 49 fa             	call   0x1ff
     7b6:	b0 43                	mov    al,0x43
     7b8:	e8 44 fa             	call   0x1ff
     7bb:	8a 45 02             	mov    al,BYTE PTR [di+0x2]
     7be:	0c 10                	or     al,0x10
     7c0:	e8 3c fa             	call   0x1ff
     7c3:	8a c1                	mov    al,cl
     7c5:	e8 37 fa             	call   0x1ff
     7c8:	8a 45 27             	mov    al,BYTE PTR [di+0x27]
     7cb:	e8 31 fa             	call   0x1ff
     7ce:	3c 10                	cmp    al,0x10
     7d0:	72 25                	jb     0x7f7
     7d2:	3c 18                	cmp    al,0x18
     7d4:	72 21                	jb     0x7f7
     7d6:	3c 58                	cmp    al,0x58
     7d8:	72 04                	jb     0x7de
     7da:	3c 5f                	cmp    al,0x5f
     7dc:	77 19                	ja     0x7f7
     7de:	8a 45 28             	mov    al,BYTE PTR [di+0x28]
     7e1:	50                   	push   ax
     7e2:	d0 c0                	rol    al,1
     7e4:	24 01                	and    al,0x1
     7e6:	e8 16 fa             	call   0x1ff
     7e9:	58                   	pop    ax
     7ea:	24 7f                	and    al,0x7f
     7ec:	e8 10 fa             	call   0x1ff
     7ef:	b0 f7                	mov    al,0xf7
     7f1:	e8 0b fa             	call   0x1ff
     7f4:	e9 85 fd             	jmp    0x57c
     7f7:	8a 45 28             	mov    al,BYTE PTR [di+0x28]
     7fa:	e8 02 fa             	call   0x1ff
     7fd:	b0 f7                	mov    al,0xf7
     7ff:	e8 fd f9             	call   0x1ff
     802:	e9 77 fd             	jmp    0x57c
     805:	b0 df                	mov    al,0xdf
     807:	e8 e0 f9             	call   0x1ea
     80a:	b0 f0                	mov    al,0xf0
     80c:	e8 f0 f9             	call   0x1ff
     80f:	b0 41                	mov    al,0x41
     811:	e8 eb f9             	call   0x1ff
     814:	b0 32                	mov    al,0x32
     816:	e8 e6 f9             	call   0x1ff
     819:	8a 45 02             	mov    al,BYTE PTR [di+0x2]
     81c:	e8 e0 f9             	call   0x1ff
     81f:	8a 45 27             	mov    al,BYTE PTR [di+0x27]
     822:	e8 da f9             	call   0x1ff
     825:	8a 45 28             	mov    al,BYTE PTR [di+0x28]
     828:	e8 d4 f9             	call   0x1ff
     82b:	b0 f7                	mov    al,0xf7
     82d:	e8 cf f9             	call   0x1ff
     830:	e9 49 fd             	jmp    0x57c
     833:	8a 45 27             	mov    al,BYTE PTR [di+0x27]
     836:	88 45 63             	mov    BYTE PTR [di+0x63],al
     839:	8a 45 28             	mov    al,BYTE PTR [di+0x28]
     83c:	88 45 64             	mov    BYTE PTR [di+0x64],al
     83f:	e9 3a fd             	jmp    0x57c
     842:	8a 45 27             	mov    al,BYTE PTR [di+0x27]
     845:	88 45 65             	mov    BYTE PTR [di+0x65],al
     848:	8a 45 28             	mov    al,BYTE PTR [di+0x28]
     84b:	88 45 66             	mov    BYTE PTR [di+0x66],al
     84e:	e9 2b fd             	jmp    0x57c
     851:	b0 df                	mov    al,0xdf
     853:	e8 94 f9             	call   0x1ea
     856:	b0 f0                	mov    al,0xf0
     858:	e8 a4 f9             	call   0x1ff
     85b:	b0 41                	mov    al,0x41
     85d:	e8 9f f9             	call   0x1ff
     860:	8a 45 63             	mov    al,BYTE PTR [di+0x63]
     863:	e8 99 f9             	call   0x1ff
     866:	8a 45 64             	mov    al,BYTE PTR [di+0x64]
     869:	e8 93 f9             	call   0x1ff
     86c:	b0 12                	mov    al,0x12
     86e:	e8 8e f9             	call   0x1ff
     871:	32 e4                	xor    ah,ah
     873:	8a 45 65             	mov    al,BYTE PTR [di+0x65]
     876:	2a e0                	sub    ah,al
     878:	e8 84 f9             	call   0x1ff
     87b:	8a 45 66             	mov    al,BYTE PTR [di+0x66]
     87e:	2a e0                	sub    ah,al
     880:	e8 7c f9             	call   0x1ff
     883:	8a 45 27             	mov    al,BYTE PTR [di+0x27]
     886:	2a e0                	sub    ah,al
     888:	e8 74 f9             	call   0x1ff
     88b:	8a 45 28             	mov    al,BYTE PTR [di+0x28]
     88e:	2a e0                	sub    ah,al
     890:	e8 6c f9             	call   0x1ff
     893:	8a c4                	mov    al,ah
     895:	24 7f                	and    al,0x7f
     897:	e8 65 f9             	call   0x1ff
     89a:	b0 f7                	mov    al,0xf7
     89c:	e8 60 f9             	call   0x1ff
     89f:	e9 da fc             	jmp    0x57c
     8a2:	4e                   	dec    si
     8a3:	e9 e3 fc             	jmp    0x589
     8a6:	8a 5d 2a             	mov    bl,BYTE PTR [di+0x2a]
     8a9:	32 ff                	xor    bh,bh
     8ab:	03 db                	add    bx,bx
     8ad:	89 71 2b             	mov    WORD PTR [bx+di+0x2b],si
     8b0:	03 db                	add    bx,bx
     8b2:	8b 45 25             	mov    ax,WORD PTR [di+0x25]
     8b5:	89 41 43             	mov    WORD PTR [bx+di+0x43],ax
     8b8:	8b 45 27             	mov    ax,WORD PTR [di+0x27]
     8bb:	89 41 45             	mov    WORD PTR [bx+di+0x45],ax
     8be:	fe 45 2a             	inc    BYTE PTR [di+0x2a]
     8c1:	e9 28 fc             	jmp    0x4ec
     8c4:	32 ff                	xor    bh,bh
     8c6:	8a 5d 2a             	mov    bl,BYTE PTR [di+0x2a]
     8c9:	4b                   	dec    bx
     8ca:	03 db                	add    bx,bx
     8cc:	83 79 2b 00          	cmp    WORD PTR [bx+di+0x2b],0x0
     8d0:	74 37                	je     0x909
     8d2:	8a 45 26             	mov    al,BYTE PTR [di+0x26]
     8d5:	0a c0                	or     al,al
     8d7:	74 12                	je     0x8eb
     8d9:	d1 eb                	shr    bx,1
     8db:	80 79 3b 00          	cmp    BYTE PTR [bx+di+0x3b],0x0
     8df:	75 03                	jne    0x8e4
     8e1:	88 41 3b             	mov    BYTE PTR [bx+di+0x3b],al
     8e4:	fe 49 3b             	dec    BYTE PTR [bx+di+0x3b]
     8e7:	74 16                	je     0x8ff
     8e9:	03 db                	add    bx,bx
     8eb:	8b 71 2b             	mov    si,WORD PTR [bx+di+0x2b]
     8ee:	03 db                	add    bx,bx
     8f0:	8b 41 43             	mov    ax,WORD PTR [bx+di+0x43]
     8f3:	89 45 25             	mov    WORD PTR [di+0x25],ax
     8f6:	8b 41 45             	mov    ax,WORD PTR [bx+di+0x45]
     8f9:	89 45 27             	mov    WORD PTR [di+0x27],ax
     8fc:	e9 ed fb             	jmp    0x4ec
     8ff:	03 db                	add    bx,bx
     901:	c7 41 2b 00 00       	mov    WORD PTR [bx+di+0x2b],0x0
     906:	fe 4d 2a             	dec    BYTE PTR [di+0x2a]
     909:	e9 e0 fb             	jmp    0x4ec
     90c:	b0 d0                	mov    al,0xd0
     90e:	e8 d9 f8             	call   0x1ea
     911:	8a 45 02             	mov    al,BYTE PTR [di+0x2]
     914:	04 e0                	add    al,0xe0
     916:	e8 e6 f8             	call   0x1ff
     919:	8a 45 27             	mov    al,BYTE PTR [di+0x27]
     91c:	e8 e0 f8             	call   0x1ff
     91f:	8a 45 28             	mov    al,BYTE PTR [di+0x28]
     922:	e8 da f8             	call   0x1ff
     925:	e9 54 fc             	jmp    0x57c
     928:	b0 d0                	mov    al,0xd0
     92a:	e8 bd f8             	call   0x1ea
     92d:	8a 45 02             	mov    al,BYTE PTR [di+0x2]
     930:	04 a0                	add    al,0xa0
     932:	e8 ca f8             	call   0x1ff
     935:	8a 45 27             	mov    al,BYTE PTR [di+0x27]
     938:	e8 c4 f8             	call   0x1ff
     93b:	8a 45 28             	mov    al,BYTE PTR [di+0x28]
     93e:	e8 be f8             	call   0x1ff
     941:	e9 38 fc             	jmp    0x57c
     944:	b0 d0                	mov    al,0xd0
     946:	e8 a1 f8             	call   0x1ea
     949:	8a 45 02             	mov    al,BYTE PTR [di+0x2]
     94c:	04 c0                	add    al,0xc0
     94e:	e8 ae f8             	call   0x1ff
     951:	8a 45 27             	mov    al,BYTE PTR [di+0x27]
     954:	e8 a8 f8             	call   0x1ff
     957:	e9 22 fc             	jmp    0x57c
     95a:	b0 d0                	mov    al,0xd0
     95c:	e8 8b f8             	call   0x1ea
     95f:	8a 45 02             	mov    al,BYTE PTR [di+0x2]
     962:	04 b0                	add    al,0xb0
     964:	e8 98 f8             	call   0x1ff
     967:	8a 45 27             	mov    al,BYTE PTR [di+0x27]
     96a:	3c 07                	cmp    al,0x7
     96c:	74 0c                	je     0x97a
     96e:	e8 8e f8             	call   0x1ff
     971:	8a 45 28             	mov    al,BYTE PTR [di+0x28]
     974:	e8 88 f8             	call   0x1ff
     977:	e9 02 fc             	jmp    0x57c
     97a:	e8 82 f8             	call   0x1ff
     97d:	8a 45 28             	mov    al,BYTE PTR [di+0x28]
     980:	88 45 29             	mov    BYTE PTR [di+0x29],al
     983:	2a 06 45 0b          	sub    al,BYTE PTR ds:0xb45
     987:	73 02                	jae    0x98b
     989:	32 c0                	xor    al,al
     98b:	e8 71 f8             	call   0x1ff
     98e:	e9 eb fb             	jmp    0x57c
     991:	b0 d0                	mov    al,0xd0
     993:	e8 54 f8             	call   0x1ea
     996:	8a 45 02             	mov    al,BYTE PTR [di+0x2]
     999:	04 d0                	add    al,0xd0
     99b:	e8 61 f8             	call   0x1ff
     99e:	8a 45 27             	mov    al,BYTE PTR [di+0x27]
     9a1:	e8 5b f8             	call   0x1ff
     9a4:	e9 d5 fb             	jmp    0x57c
     9a7:	b0 e2                	mov    al,0xe2
     9a9:	e8 3e f8             	call   0x1ea
     9ac:	b0 00                	mov    al,0x0
     9ae:	e8 4e f8             	call   0x1ff
     9b1:	b0 e1                	mov    al,0xe1
     9b3:	e8 34 f8             	call   0x1ea
     9b6:	8a 45 27             	mov    al,BYTE PTR [di+0x27]
     9b9:	a2 49 0b             	mov    ds:0xb49,al
     9bc:	c6 06 48 0b 00       	mov    BYTE PTR ds:0xb48,0x0
     9c1:	e8 3b f8             	call   0x1ff
     9c4:	e9 b5 fb             	jmp    0x57c
     9c7:	e8 09 00             	call   0x9d3
     9ca:	8a 45 27             	mov    al,BYTE PTR [di+0x27]
     9cd:	88 45 02             	mov    BYTE PTR [di+0x2],al
     9d0:	e9 a9 fb             	jmp    0x57c
     9d3:	b9 10 00             	mov    cx,0x10
     9d6:	bb 15 00             	mov    bx,0x15
     9d9:	80 39 00             	cmp    BYTE PTR [bx+di],0x0
     9dc:	74 1e                	je     0x9fc
     9de:	b0 d0                	mov    al,0xd0
     9e0:	e8 07 f8             	call   0x1ea
     9e3:	8a 45 02             	mov    al,BYTE PTR [di+0x2]
     9e6:	04 90                	add    al,0x90
     9e8:	e8 14 f8             	call   0x1ff
     9eb:	8a 01                	mov    al,BYTE PTR [bx+di]
     9ed:	e8 0f f8             	call   0x1ff
     9f0:	32 c0                	xor    al,al
     9f2:	e8 0a f8             	call   0x1ff
     9f5:	c6 01 00             	mov    BYTE PTR [bx+di],0x0
     9f8:	c6 41 f0 00          	mov    BYTE PTR [bx+di-0x10],0x0
     9fc:	43                   	inc    bx
     9fd:	e2 da                	loop   0x9d9
     9ff:	c3                   	ret
     a00:	06                   	push   es
     a01:	33 c0                	xor    ax,ax
     a03:	8e c0                	mov    es,ax
     a05:	8b 1e 40 0b          	mov    bx,WORD PTR ds:0xb40
     a09:	26 c4 1f             	les    bx,DWORD PTR es:[bx]
     a0c:	89 1e 4d 0b          	mov    WORD PTR ds:0xb4d,bx
     a10:	8c 06 4f 0b          	mov    WORD PTR ds:0xb4f,es
     a14:	a0 3f 0b             	mov    al,ds:0xb3f
     a17:	e8 f6 f7             	call   0x210
     a1a:	33 c0                	xor    ax,ax
     a1c:	8e c0                	mov    es,ax
     a1e:	8b 1e 40 0b          	mov    bx,WORD PTR ds:0xb40
     a22:	26 c7 07 66 03       	mov    WORD PTR es:[bx],0x366
     a27:	26 8c 4f 02          	mov    WORD PTR es:[bx+0x2],cs
     a2b:	07                   	pop    es
     a2c:	c3                   	ret
     a2d:	06                   	push   es
     a2e:	80 3e 44 0b 01       	cmp    BYTE PTR ds:0xb44,0x1
     a33:	74 06                	je     0xa3b
     a35:	a0 3f 0b             	mov    al,ds:0xb3f
     a38:	e8 ff f7             	call   0x23a
     a3b:	33 c0                	xor    ax,ax
     a3d:	8e c0                	mov    es,ax
     a3f:	8b 0e 4d 0b          	mov    cx,WORD PTR ds:0xb4d
     a43:	8b 16 4f 0b          	mov    dx,WORD PTR ds:0xb4f
     a47:	8b 1e 40 0b          	mov    bx,WORD PTR ds:0xb40
     a4b:	26 89 0f             	mov    WORD PTR es:[bx],cx
     a4e:	26 89 57 02          	mov    WORD PTR es:[bx+0x2],dx
     a52:	07                   	pop    es
     a53:	c3                   	ret
     a54:	80 3e 42 0b 00       	cmp    BYTE PTR ds:0xb42,0x0
     a59:	74 03                	je     0xa5e
     a5b:	e9 bc 00             	jmp    0xb1a
     a5e:	b0 ff                	mov    al,0xff
     a60:	e8 87 f7             	call   0x1ea
     a63:	b0 94                	mov    al,0x94
     a65:	e8 82 f7             	call   0x1ea
     a68:	b0 8e                	mov    al,0x8e
     a6a:	e8 7d f7             	call   0x1ea
     a6d:	b0 e0                	mov    al,0xe0
     a6f:	e8 78 f7             	call   0x1ea
     a72:	a0 8f 12             	mov    al,ds:0x128f
     a75:	a2 4a 0b             	mov    ds:0xb4a,al
     a78:	e8 84 f7             	call   0x1ff
     a7b:	b0 c2                	mov    al,0xc2
     a7d:	e8 6a f7             	call   0x1ea
     a80:	b0 e7                	mov    al,0xe7
     a82:	e8 65 f7             	call   0x1ea
     a85:	b0 04                	mov    al,0x4
     a87:	e8 75 f7             	call   0x1ff
     a8a:	b0 b9                	mov    al,0xb9
     a8c:	e8 5b f7             	call   0x1ea
     a8f:	b9 10 00             	mov    cx,0x10
     a92:	b3 00                	mov    bl,0x0
     a94:	b0 d0                	mov    al,0xd0
     a96:	e8 51 f7             	call   0x1ea
     a99:	b0 e0                	mov    al,0xe0
     a9b:	02 c3                	add    al,bl
     a9d:	e8 5f f7             	call   0x1ff
     aa0:	32 c0                	xor    al,al
     aa2:	e8 5a f7             	call   0x1ff
     aa5:	b0 40                	mov    al,0x40
     aa7:	e8 55 f7             	call   0x1ff
     aaa:	b0 d0                	mov    al,0xd0
     aac:	e8 3b f7             	call   0x1ea
     aaf:	b0 b0                	mov    al,0xb0
     ab1:	02 c3                	add    al,bl
     ab3:	e8 49 f7             	call   0x1ff
     ab6:	b0 40                	mov    al,0x40
     ab8:	e8 44 f7             	call   0x1ff
     abb:	32 c0                	xor    al,al
     abd:	e8 3f f7             	call   0x1ff
     ac0:	b0 d0                	mov    al,0xd0
     ac2:	e8 25 f7             	call   0x1ea
     ac5:	b0 b0                	mov    al,0xb0
     ac7:	02 c3                	add    al,bl
     ac9:	e8 33 f7             	call   0x1ff
     acc:	b0 01                	mov    al,0x1
     ace:	e8 2e f7             	call   0x1ff
     ad1:	32 c0                	xor    al,al
     ad3:	e8 29 f7             	call   0x1ff
     ad6:	b0 d0                	mov    al,0xd0
     ad8:	e8 0f f7             	call   0x1ea
     adb:	b0 b0                	mov    al,0xb0
     add:	02 c3                	add    al,bl
     adf:	e8 1d f7             	call   0x1ff
     ae2:	b0 07                	mov    al,0x7
     ae4:	e8 18 f7             	call   0x1ff
     ae7:	b0 7f                	mov    al,0x7f
     ae9:	e8 13 f7             	call   0x1ff
     aec:	b0 d0                	mov    al,0xd0
     aee:	e8 f9 f6             	call   0x1ea
     af1:	b0 b0                	mov    al,0xb0
     af3:	02 c3                	add    al,bl
     af5:	e8 07 f7             	call   0x1ff
     af8:	b0 0a                	mov    al,0xa
     afa:	e8 02 f7             	call   0x1ff
     afd:	b0 40                	mov    al,0x40
     aff:	e8 fd f6             	call   0x1ff
     b02:	fe c3                	inc    bl
     b04:	e2 8e                	loop   0xa94
     b06:	b0 95                	mov    al,0x95
     b08:	e8 df f6             	call   0x1ea
     b0b:	b0 b8                	mov    al,0xb8
     b0d:	e8 da f6             	call   0x1ea
     b10:	b0 0a                	mov    al,0xa
     b12:	e8 d5 f6             	call   0x1ea
     b15:	c6 06 42 0b 01       	mov    BYTE PTR ds:0xb42,0x1
     b1a:	c3                   	ret
     b1b:	80 3e 42 0b 01       	cmp    BYTE PTR ds:0xb42,0x1
     b20:	75 14                	jne    0xb36
     b22:	b0 94                	mov    al,0x94
     b24:	e8 c3 f6             	call   0x1ea
     b27:	b0 b9                	mov    al,0xb9
     b29:	e8 be f6             	call   0x1ea
     b2c:	b0 05                	mov    al,0x5
     b2e:	e8 b9 f6             	call   0x1ea
     b31:	c6 06 42 0b 00       	mov    BYTE PTR ds:0xb42,0x0
     b36:	c3                   	ret
     b37:	00 00                	add    BYTE PTR [bx+si],al
     b39:	00 00                	add    BYTE PTR [bx+si],al
     b3b:	00 00                	add    BYTE PTR [bx+si],al
     b3d:	00 00                	add    BYTE PTR [bx+si],al
     b3f:	00 00                	add    BYTE PTR [bx+si],al
     b41:	00 00                	add    BYTE PTR [bx+si],al
     b43:	00 00                	add    BYTE PTR [bx+si],al
     b45:	00 00                	add    BYTE PTR [bx+si],al
     b47:	00 00                	add    BYTE PTR [bx+si],al
     b49:	00 00                	add    BYTE PTR [bx+si],al
     b4b:	00 00                	add    BYTE PTR [bx+si],al
     b4d:	00 00                	add    BYTE PTR [bx+si],al
     b4f:	00 00                	add    BYTE PTR [bx+si],al
     b51:	00 00                	add    BYTE PTR [bx+si],al
     b53:	00 00                	add    BYTE PTR [bx+si],al
     b55:	00 00                	add    BYTE PTR [bx+si],al
     b57:	00 00                	add    BYTE PTR [bx+si],al
     b59:	00 00                	add    BYTE PTR [bx+si],al
     b5b:	00 00                	add    BYTE PTR [bx+si],al
     b5d:	00 00                	add    BYTE PTR [bx+si],al
     b5f:	00 00                	add    BYTE PTR [bx+si],al
     b61:	00 00                	add    BYTE PTR [bx+si],al
     b63:	00 00                	add    BYTE PTR [bx+si],al
     b65:	00 00                	add    BYTE PTR [bx+si],al
     b67:	00 00                	add    BYTE PTR [bx+si],al
     b69:	00 00                	add    BYTE PTR [bx+si],al
     b6b:	00 00                	add    BYTE PTR [bx+si],al
     b6d:	00 00                	add    BYTE PTR [bx+si],al
     b6f:	00 00                	add    BYTE PTR [bx+si],al
     b71:	00 00                	add    BYTE PTR [bx+si],al
     b73:	00 00                	add    BYTE PTR [bx+si],al
     b75:	00 00                	add    BYTE PTR [bx+si],al
     b77:	00 00                	add    BYTE PTR [bx+si],al
     b79:	00 00                	add    BYTE PTR [bx+si],al
     b7b:	00 00                	add    BYTE PTR [bx+si],al
     b7d:	00 00                	add    BYTE PTR [bx+si],al
     b7f:	00 00                	add    BYTE PTR [bx+si],al
     b81:	00 00                	add    BYTE PTR [bx+si],al
     b83:	00 00                	add    BYTE PTR [bx+si],al
     b85:	00 00                	add    BYTE PTR [bx+si],al
     b87:	00 00                	add    BYTE PTR [bx+si],al
     b89:	00 00                	add    BYTE PTR [bx+si],al
     b8b:	00 00                	add    BYTE PTR [bx+si],al
     b8d:	00 00                	add    BYTE PTR [bx+si],al
     b8f:	00 00                	add    BYTE PTR [bx+si],al
     b91:	00 00                	add    BYTE PTR [bx+si],al
     b93:	00 00                	add    BYTE PTR [bx+si],al
     b95:	00 00                	add    BYTE PTR [bx+si],al
     b97:	00 00                	add    BYTE PTR [bx+si],al
     b99:	00 00                	add    BYTE PTR [bx+si],al
     b9b:	00 00                	add    BYTE PTR [bx+si],al
     b9d:	00 00                	add    BYTE PTR [bx+si],al
     b9f:	00 00                	add    BYTE PTR [bx+si],al
     ba1:	00 00                	add    BYTE PTR [bx+si],al
     ba3:	00 00                	add    BYTE PTR [bx+si],al
     ba5:	00 00                	add    BYTE PTR [bx+si],al
     ba7:	00 00                	add    BYTE PTR [bx+si],al
     ba9:	00 00                	add    BYTE PTR [bx+si],al
     bab:	00 00                	add    BYTE PTR [bx+si],al
     bad:	00 00                	add    BYTE PTR [bx+si],al
     baf:	00 00                	add    BYTE PTR [bx+si],al
     bb1:	00 00                	add    BYTE PTR [bx+si],al
     bb3:	00 00                	add    BYTE PTR [bx+si],al
     bb5:	00 00                	add    BYTE PTR [bx+si],al
     bb7:	00 00                	add    BYTE PTR [bx+si],al
     bb9:	00 00                	add    BYTE PTR [bx+si],al
     bbb:	00 00                	add    BYTE PTR [bx+si],al
     bbd:	00 00                	add    BYTE PTR [bx+si],al
     bbf:	00 00                	add    BYTE PTR [bx+si],al
     bc1:	00 00                	add    BYTE PTR [bx+si],al
     bc3:	00 00                	add    BYTE PTR [bx+si],al
     bc5:	00 00                	add    BYTE PTR [bx+si],al
     bc7:	00 00                	add    BYTE PTR [bx+si],al
     bc9:	00 00                	add    BYTE PTR [bx+si],al
     bcb:	00 00                	add    BYTE PTR [bx+si],al
     bcd:	00 00                	add    BYTE PTR [bx+si],al
     bcf:	00 00                	add    BYTE PTR [bx+si],al
     bd1:	00 00                	add    BYTE PTR [bx+si],al
     bd3:	00 00                	add    BYTE PTR [bx+si],al
     bd5:	00 00                	add    BYTE PTR [bx+si],al
     bd7:	00 00                	add    BYTE PTR [bx+si],al
     bd9:	00 00                	add    BYTE PTR [bx+si],al
     bdb:	00 00                	add    BYTE PTR [bx+si],al
     bdd:	00 00                	add    BYTE PTR [bx+si],al
     bdf:	00 00                	add    BYTE PTR [bx+si],al
     be1:	00 00                	add    BYTE PTR [bx+si],al
     be3:	00 00                	add    BYTE PTR [bx+si],al
     be5:	00 00                	add    BYTE PTR [bx+si],al
     be7:	00 00                	add    BYTE PTR [bx+si],al
     be9:	00 00                	add    BYTE PTR [bx+si],al
     beb:	00 00                	add    BYTE PTR [bx+si],al
     bed:	00 00                	add    BYTE PTR [bx+si],al
     bef:	00 00                	add    BYTE PTR [bx+si],al
     bf1:	00 00                	add    BYTE PTR [bx+si],al
     bf3:	00 00                	add    BYTE PTR [bx+si],al
     bf5:	00 00                	add    BYTE PTR [bx+si],al
     bf7:	00 00                	add    BYTE PTR [bx+si],al
     bf9:	00 00                	add    BYTE PTR [bx+si],al
     bfb:	00 00                	add    BYTE PTR [bx+si],al
     bfd:	00 00                	add    BYTE PTR [bx+si],al
     bff:	00 00                	add    BYTE PTR [bx+si],al
     c01:	00 00                	add    BYTE PTR [bx+si],al
     c03:	00 00                	add    BYTE PTR [bx+si],al
     c05:	00 00                	add    BYTE PTR [bx+si],al
     c07:	00 00                	add    BYTE PTR [bx+si],al
     c09:	00 00                	add    BYTE PTR [bx+si],al
     c0b:	00 00                	add    BYTE PTR [bx+si],al
     c0d:	00 00                	add    BYTE PTR [bx+si],al
     c0f:	00 00                	add    BYTE PTR [bx+si],al
     c11:	00 00                	add    BYTE PTR [bx+si],al
     c13:	00 00                	add    BYTE PTR [bx+si],al
     c15:	00 00                	add    BYTE PTR [bx+si],al
     c17:	00 00                	add    BYTE PTR [bx+si],al
     c19:	00 00                	add    BYTE PTR [bx+si],al
     c1b:	00 00                	add    BYTE PTR [bx+si],al
     c1d:	00 00                	add    BYTE PTR [bx+si],al
     c1f:	00 00                	add    BYTE PTR [bx+si],al
     c21:	00 00                	add    BYTE PTR [bx+si],al
     c23:	00 00                	add    BYTE PTR [bx+si],al
     c25:	00 00                	add    BYTE PTR [bx+si],al
     c27:	00 00                	add    BYTE PTR [bx+si],al
     c29:	00 00                	add    BYTE PTR [bx+si],al
     c2b:	00 00                	add    BYTE PTR [bx+si],al
     c2d:	00 00                	add    BYTE PTR [bx+si],al
     c2f:	00 00                	add    BYTE PTR [bx+si],al
     c31:	00 00                	add    BYTE PTR [bx+si],al
     c33:	00 00                	add    BYTE PTR [bx+si],al
     c35:	00 00                	add    BYTE PTR [bx+si],al
     c37:	00 00                	add    BYTE PTR [bx+si],al
     c39:	00 00                	add    BYTE PTR [bx+si],al
     c3b:	00 00                	add    BYTE PTR [bx+si],al
     c3d:	00 00                	add    BYTE PTR [bx+si],al
     c3f:	00 00                	add    BYTE PTR [bx+si],al
     c41:	00 00                	add    BYTE PTR [bx+si],al
     c43:	00 00                	add    BYTE PTR [bx+si],al
     c45:	00 00                	add    BYTE PTR [bx+si],al
     c47:	00 00                	add    BYTE PTR [bx+si],al
     c49:	00 00                	add    BYTE PTR [bx+si],al
     c4b:	00 00                	add    BYTE PTR [bx+si],al
     c4d:	00 00                	add    BYTE PTR [bx+si],al
     c4f:	00 00                	add    BYTE PTR [bx+si],al
     c51:	00 00                	add    BYTE PTR [bx+si],al
     c53:	00 00                	add    BYTE PTR [bx+si],al
     c55:	00 00                	add    BYTE PTR [bx+si],al
     c57:	00 00                	add    BYTE PTR [bx+si],al
     c59:	00 00                	add    BYTE PTR [bx+si],al
     c5b:	00 00                	add    BYTE PTR [bx+si],al
     c5d:	00 00                	add    BYTE PTR [bx+si],al
     c5f:	00 00                	add    BYTE PTR [bx+si],al
     c61:	00 00                	add    BYTE PTR [bx+si],al
     c63:	00 00                	add    BYTE PTR [bx+si],al
     c65:	00 00                	add    BYTE PTR [bx+si],al
     c67:	00 00                	add    BYTE PTR [bx+si],al
     c69:	00 00                	add    BYTE PTR [bx+si],al
     c6b:	00 00                	add    BYTE PTR [bx+si],al
     c6d:	00 00                	add    BYTE PTR [bx+si],al
     c6f:	00 00                	add    BYTE PTR [bx+si],al
     c71:	00 00                	add    BYTE PTR [bx+si],al
     c73:	00 00                	add    BYTE PTR [bx+si],al
     c75:	00 00                	add    BYTE PTR [bx+si],al
     c77:	00 00                	add    BYTE PTR [bx+si],al
     c79:	00 00                	add    BYTE PTR [bx+si],al
     c7b:	00 00                	add    BYTE PTR [bx+si],al
     c7d:	00 00                	add    BYTE PTR [bx+si],al
     c7f:	00 00                	add    BYTE PTR [bx+si],al
     c81:	00 00                	add    BYTE PTR [bx+si],al
     c83:	00 00                	add    BYTE PTR [bx+si],al
     c85:	00 00                	add    BYTE PTR [bx+si],al
     c87:	00 00                	add    BYTE PTR [bx+si],al
     c89:	00 00                	add    BYTE PTR [bx+si],al
     c8b:	00 00                	add    BYTE PTR [bx+si],al
     c8d:	00 00                	add    BYTE PTR [bx+si],al
     c8f:	00 00                	add    BYTE PTR [bx+si],al
     c91:	00 00                	add    BYTE PTR [bx+si],al
     c93:	00 00                	add    BYTE PTR [bx+si],al
     c95:	00 00                	add    BYTE PTR [bx+si],al
     c97:	00 00                	add    BYTE PTR [bx+si],al
     c99:	00 00                	add    BYTE PTR [bx+si],al
     c9b:	00 00                	add    BYTE PTR [bx+si],al
     c9d:	00 00                	add    BYTE PTR [bx+si],al
     c9f:	00 00                	add    BYTE PTR [bx+si],al
     ca1:	00 00                	add    BYTE PTR [bx+si],al
     ca3:	00 00                	add    BYTE PTR [bx+si],al
     ca5:	00 00                	add    BYTE PTR [bx+si],al
     ca7:	00 00                	add    BYTE PTR [bx+si],al
     ca9:	00 00                	add    BYTE PTR [bx+si],al
     cab:	00 00                	add    BYTE PTR [bx+si],al
     cad:	00 00                	add    BYTE PTR [bx+si],al
     caf:	00 00                	add    BYTE PTR [bx+si],al
     cb1:	00 00                	add    BYTE PTR [bx+si],al
     cb3:	00 00                	add    BYTE PTR [bx+si],al
     cb5:	00 00                	add    BYTE PTR [bx+si],al
     cb7:	00 00                	add    BYTE PTR [bx+si],al
     cb9:	00 00                	add    BYTE PTR [bx+si],al
     cbb:	00 00                	add    BYTE PTR [bx+si],al
     cbd:	00 00                	add    BYTE PTR [bx+si],al
     cbf:	00 00                	add    BYTE PTR [bx+si],al
     cc1:	00 00                	add    BYTE PTR [bx+si],al
     cc3:	00 00                	add    BYTE PTR [bx+si],al
     cc5:	00 00                	add    BYTE PTR [bx+si],al
     cc7:	00 00                	add    BYTE PTR [bx+si],al
     cc9:	00 00                	add    BYTE PTR [bx+si],al
     ccb:	00 00                	add    BYTE PTR [bx+si],al
     ccd:	00 00                	add    BYTE PTR [bx+si],al
     ccf:	00 00                	add    BYTE PTR [bx+si],al
     cd1:	00 00                	add    BYTE PTR [bx+si],al
     cd3:	00 00                	add    BYTE PTR [bx+si],al
     cd5:	00 00                	add    BYTE PTR [bx+si],al
     cd7:	00 00                	add    BYTE PTR [bx+si],al
     cd9:	00 00                	add    BYTE PTR [bx+si],al
     cdb:	00 00                	add    BYTE PTR [bx+si],al
     cdd:	00 00                	add    BYTE PTR [bx+si],al
     cdf:	00 00                	add    BYTE PTR [bx+si],al
     ce1:	00 00                	add    BYTE PTR [bx+si],al
     ce3:	00 00                	add    BYTE PTR [bx+si],al
     ce5:	00 00                	add    BYTE PTR [bx+si],al
     ce7:	00 00                	add    BYTE PTR [bx+si],al
     ce9:	00 00                	add    BYTE PTR [bx+si],al
     ceb:	00 00                	add    BYTE PTR [bx+si],al
     ced:	00 00                	add    BYTE PTR [bx+si],al
     cef:	00 00                	add    BYTE PTR [bx+si],al
     cf1:	00 00                	add    BYTE PTR [bx+si],al
     cf3:	00 00                	add    BYTE PTR [bx+si],al
     cf5:	00 00                	add    BYTE PTR [bx+si],al
     cf7:	00 00                	add    BYTE PTR [bx+si],al
     cf9:	00 00                	add    BYTE PTR [bx+si],al
     cfb:	00 00                	add    BYTE PTR [bx+si],al
     cfd:	00 00                	add    BYTE PTR [bx+si],al
     cff:	00 00                	add    BYTE PTR [bx+si],al
     d01:	00 00                	add    BYTE PTR [bx+si],al
     d03:	00 00                	add    BYTE PTR [bx+si],al
     d05:	00 00                	add    BYTE PTR [bx+si],al
     d07:	00 00                	add    BYTE PTR [bx+si],al
     d09:	00 00                	add    BYTE PTR [bx+si],al
     d0b:	00 00                	add    BYTE PTR [bx+si],al
     d0d:	00 00                	add    BYTE PTR [bx+si],al
     d0f:	00 00                	add    BYTE PTR [bx+si],al
     d11:	00 00                	add    BYTE PTR [bx+si],al
     d13:	00 00                	add    BYTE PTR [bx+si],al
     d15:	00 00                	add    BYTE PTR [bx+si],al
     d17:	00 00                	add    BYTE PTR [bx+si],al
     d19:	00 00                	add    BYTE PTR [bx+si],al
     d1b:	00 00                	add    BYTE PTR [bx+si],al
     d1d:	00 00                	add    BYTE PTR [bx+si],al
     d1f:	00 00                	add    BYTE PTR [bx+si],al
     d21:	00 00                	add    BYTE PTR [bx+si],al
     d23:	00 00                	add    BYTE PTR [bx+si],al
     d25:	00 00                	add    BYTE PTR [bx+si],al
     d27:	00 00                	add    BYTE PTR [bx+si],al
     d29:	00 00                	add    BYTE PTR [bx+si],al
     d2b:	00 00                	add    BYTE PTR [bx+si],al
     d2d:	00 00                	add    BYTE PTR [bx+si],al
     d2f:	00 00                	add    BYTE PTR [bx+si],al
     d31:	00 00                	add    BYTE PTR [bx+si],al
     d33:	00 00                	add    BYTE PTR [bx+si],al
     d35:	00 00                	add    BYTE PTR [bx+si],al
     d37:	00 00                	add    BYTE PTR [bx+si],al
     d39:	00 00                	add    BYTE PTR [bx+si],al
     d3b:	00 00                	add    BYTE PTR [bx+si],al
     d3d:	00 00                	add    BYTE PTR [bx+si],al
     d3f:	00 00                	add    BYTE PTR [bx+si],al
     d41:	00 00                	add    BYTE PTR [bx+si],al
     d43:	00 00                	add    BYTE PTR [bx+si],al
     d45:	00 00                	add    BYTE PTR [bx+si],al
     d47:	00 00                	add    BYTE PTR [bx+si],al
     d49:	00 00                	add    BYTE PTR [bx+si],al
     d4b:	00 00                	add    BYTE PTR [bx+si],al
     d4d:	00 00                	add    BYTE PTR [bx+si],al
     d4f:	00 00                	add    BYTE PTR [bx+si],al
     d51:	00 00                	add    BYTE PTR [bx+si],al
     d53:	00 00                	add    BYTE PTR [bx+si],al
     d55:	00 00                	add    BYTE PTR [bx+si],al
     d57:	00 00                	add    BYTE PTR [bx+si],al
     d59:	00 00                	add    BYTE PTR [bx+si],al
     d5b:	00 00                	add    BYTE PTR [bx+si],al
     d5d:	00 00                	add    BYTE PTR [bx+si],al
     d5f:	00 00                	add    BYTE PTR [bx+si],al
     d61:	00 00                	add    BYTE PTR [bx+si],al
     d63:	00 00                	add    BYTE PTR [bx+si],al
     d65:	00 00                	add    BYTE PTR [bx+si],al
     d67:	00 00                	add    BYTE PTR [bx+si],al
     d69:	00 00                	add    BYTE PTR [bx+si],al
     d6b:	00 00                	add    BYTE PTR [bx+si],al
     d6d:	00 00                	add    BYTE PTR [bx+si],al
     d6f:	00 00                	add    BYTE PTR [bx+si],al
     d71:	00 00                	add    BYTE PTR [bx+si],al
     d73:	00 00                	add    BYTE PTR [bx+si],al
     d75:	00 00                	add    BYTE PTR [bx+si],al
     d77:	00 00                	add    BYTE PTR [bx+si],al
     d79:	00 00                	add    BYTE PTR [bx+si],al
     d7b:	00 00                	add    BYTE PTR [bx+si],al
     d7d:	00 00                	add    BYTE PTR [bx+si],al
     d7f:	00 00                	add    BYTE PTR [bx+si],al
     d81:	00 00                	add    BYTE PTR [bx+si],al
     d83:	00 00                	add    BYTE PTR [bx+si],al
     d85:	00 00                	add    BYTE PTR [bx+si],al
     d87:	00 00                	add    BYTE PTR [bx+si],al
     d89:	00 00                	add    BYTE PTR [bx+si],al
     d8b:	00 00                	add    BYTE PTR [bx+si],al
     d8d:	00 00                	add    BYTE PTR [bx+si],al
     d8f:	00 00                	add    BYTE PTR [bx+si],al
     d91:	00 00                	add    BYTE PTR [bx+si],al
     d93:	00 00                	add    BYTE PTR [bx+si],al
     d95:	00 00                	add    BYTE PTR [bx+si],al
     d97:	00 00                	add    BYTE PTR [bx+si],al
     d99:	00 00                	add    BYTE PTR [bx+si],al
     d9b:	00 00                	add    BYTE PTR [bx+si],al
     d9d:	00 00                	add    BYTE PTR [bx+si],al
     d9f:	00 00                	add    BYTE PTR [bx+si],al
     da1:	00 00                	add    BYTE PTR [bx+si],al
     da3:	00 00                	add    BYTE PTR [bx+si],al
     da5:	00 00                	add    BYTE PTR [bx+si],al
     da7:	00 00                	add    BYTE PTR [bx+si],al
     da9:	00 00                	add    BYTE PTR [bx+si],al
     dab:	00 00                	add    BYTE PTR [bx+si],al
     dad:	00 00                	add    BYTE PTR [bx+si],al
     daf:	00 00                	add    BYTE PTR [bx+si],al
     db1:	00 00                	add    BYTE PTR [bx+si],al
     db3:	00 00                	add    BYTE PTR [bx+si],al
     db5:	00 00                	add    BYTE PTR [bx+si],al
     db7:	00 00                	add    BYTE PTR [bx+si],al
     db9:	00 00                	add    BYTE PTR [bx+si],al
     dbb:	00 00                	add    BYTE PTR [bx+si],al
     dbd:	00 00                	add    BYTE PTR [bx+si],al
     dbf:	00 00                	add    BYTE PTR [bx+si],al
     dc1:	00 00                	add    BYTE PTR [bx+si],al
     dc3:	00 00                	add    BYTE PTR [bx+si],al
     dc5:	00 00                	add    BYTE PTR [bx+si],al
     dc7:	00 00                	add    BYTE PTR [bx+si],al
     dc9:	00 00                	add    BYTE PTR [bx+si],al
     dcb:	00 00                	add    BYTE PTR [bx+si],al
     dcd:	00 00                	add    BYTE PTR [bx+si],al
     dcf:	00 00                	add    BYTE PTR [bx+si],al
     dd1:	00 00                	add    BYTE PTR [bx+si],al
     dd3:	00 00                	add    BYTE PTR [bx+si],al
     dd5:	00 00                	add    BYTE PTR [bx+si],al
     dd7:	00 00                	add    BYTE PTR [bx+si],al
     dd9:	00 00                	add    BYTE PTR [bx+si],al
     ddb:	00 00                	add    BYTE PTR [bx+si],al
     ddd:	00 00                	add    BYTE PTR [bx+si],al
     ddf:	00 00                	add    BYTE PTR [bx+si],al
     de1:	00 00                	add    BYTE PTR [bx+si],al
     de3:	00 00                	add    BYTE PTR [bx+si],al
     de5:	00 00                	add    BYTE PTR [bx+si],al
     de7:	00 00                	add    BYTE PTR [bx+si],al
     de9:	00 00                	add    BYTE PTR [bx+si],al
     deb:	00 00                	add    BYTE PTR [bx+si],al
     ded:	00 00                	add    BYTE PTR [bx+si],al
     def:	00 00                	add    BYTE PTR [bx+si],al
     df1:	00 00                	add    BYTE PTR [bx+si],al
     df3:	00 00                	add    BYTE PTR [bx+si],al
     df5:	00 00                	add    BYTE PTR [bx+si],al
     df7:	00 00                	add    BYTE PTR [bx+si],al
     df9:	00 00                	add    BYTE PTR [bx+si],al
     dfb:	00 00                	add    BYTE PTR [bx+si],al
     dfd:	00 00                	add    BYTE PTR [bx+si],al
     dff:	00 00                	add    BYTE PTR [bx+si],al
     e01:	00 00                	add    BYTE PTR [bx+si],al
     e03:	00 00                	add    BYTE PTR [bx+si],al
     e05:	00 00                	add    BYTE PTR [bx+si],al
     e07:	00 00                	add    BYTE PTR [bx+si],al
     e09:	00 00                	add    BYTE PTR [bx+si],al
     e0b:	00 00                	add    BYTE PTR [bx+si],al
     e0d:	00 00                	add    BYTE PTR [bx+si],al
     e0f:	00 00                	add    BYTE PTR [bx+si],al
     e11:	00 00                	add    BYTE PTR [bx+si],al
     e13:	00 00                	add    BYTE PTR [bx+si],al
     e15:	00 00                	add    BYTE PTR [bx+si],al
     e17:	00 00                	add    BYTE PTR [bx+si],al
     e19:	00 00                	add    BYTE PTR [bx+si],al
     e1b:	00 00                	add    BYTE PTR [bx+si],al
     e1d:	00 00                	add    BYTE PTR [bx+si],al
     e1f:	00 00                	add    BYTE PTR [bx+si],al
     e21:	00 00                	add    BYTE PTR [bx+si],al
     e23:	00 00                	add    BYTE PTR [bx+si],al
     e25:	00 00                	add    BYTE PTR [bx+si],al
     e27:	00 00                	add    BYTE PTR [bx+si],al
     e29:	00 00                	add    BYTE PTR [bx+si],al
     e2b:	00 00                	add    BYTE PTR [bx+si],al
     e2d:	00 00                	add    BYTE PTR [bx+si],al
     e2f:	00 00                	add    BYTE PTR [bx+si],al
     e31:	00 00                	add    BYTE PTR [bx+si],al
     e33:	00 00                	add    BYTE PTR [bx+si],al
     e35:	00 00                	add    BYTE PTR [bx+si],al
     e37:	00 00                	add    BYTE PTR [bx+si],al
     e39:	00 00                	add    BYTE PTR [bx+si],al
     e3b:	00 00                	add    BYTE PTR [bx+si],al
     e3d:	00 00                	add    BYTE PTR [bx+si],al
     e3f:	00 00                	add    BYTE PTR [bx+si],al
     e41:	00 00                	add    BYTE PTR [bx+si],al
     e43:	00 00                	add    BYTE PTR [bx+si],al
     e45:	00 00                	add    BYTE PTR [bx+si],al
     e47:	00 00                	add    BYTE PTR [bx+si],al
     e49:	00 00                	add    BYTE PTR [bx+si],al
     e4b:	00 00                	add    BYTE PTR [bx+si],al
     e4d:	00 00                	add    BYTE PTR [bx+si],al
     e4f:	00 00                	add    BYTE PTR [bx+si],al
     e51:	00 00                	add    BYTE PTR [bx+si],al
     e53:	00 00                	add    BYTE PTR [bx+si],al
     e55:	00 00                	add    BYTE PTR [bx+si],al
     e57:	00 00                	add    BYTE PTR [bx+si],al
     e59:	00 00                	add    BYTE PTR [bx+si],al
     e5b:	00 00                	add    BYTE PTR [bx+si],al
     e5d:	00 00                	add    BYTE PTR [bx+si],al
     e5f:	00 00                	add    BYTE PTR [bx+si],al
     e61:	00 00                	add    BYTE PTR [bx+si],al
     e63:	00 00                	add    BYTE PTR [bx+si],al
     e65:	00 00                	add    BYTE PTR [bx+si],al
     e67:	00 00                	add    BYTE PTR [bx+si],al
     e69:	00 00                	add    BYTE PTR [bx+si],al
     e6b:	00 00                	add    BYTE PTR [bx+si],al
     e6d:	00 00                	add    BYTE PTR [bx+si],al
     e6f:	00 00                	add    BYTE PTR [bx+si],al
     e71:	00 00                	add    BYTE PTR [bx+si],al
     e73:	00 00                	add    BYTE PTR [bx+si],al
     e75:	00 00                	add    BYTE PTR [bx+si],al
     e77:	00 00                	add    BYTE PTR [bx+si],al
     e79:	00 00                	add    BYTE PTR [bx+si],al
     e7b:	00 00                	add    BYTE PTR [bx+si],al
     e7d:	00 00                	add    BYTE PTR [bx+si],al
     e7f:	00 00                	add    BYTE PTR [bx+si],al
     e81:	00 00                	add    BYTE PTR [bx+si],al
     e83:	00 00                	add    BYTE PTR [bx+si],al
     e85:	00 00                	add    BYTE PTR [bx+si],al
     e87:	00 00                	add    BYTE PTR [bx+si],al
     e89:	00 00                	add    BYTE PTR [bx+si],al
     e8b:	00 00                	add    BYTE PTR [bx+si],al
     e8d:	00 00                	add    BYTE PTR [bx+si],al
     e8f:	00 00                	add    BYTE PTR [bx+si],al
     e91:	00 00                	add    BYTE PTR [bx+si],al
     e93:	00 00                	add    BYTE PTR [bx+si],al
     e95:	00 00                	add    BYTE PTR [bx+si],al
     e97:	00 00                	add    BYTE PTR [bx+si],al
     e99:	00 00                	add    BYTE PTR [bx+si],al
     e9b:	00 00                	add    BYTE PTR [bx+si],al
     e9d:	00 00                	add    BYTE PTR [bx+si],al
     e9f:	00 00                	add    BYTE PTR [bx+si],al
     ea1:	00 00                	add    BYTE PTR [bx+si],al
     ea3:	00 00                	add    BYTE PTR [bx+si],al
     ea5:	00 00                	add    BYTE PTR [bx+si],al
     ea7:	00 00                	add    BYTE PTR [bx+si],al
     ea9:	00 00                	add    BYTE PTR [bx+si],al
     eab:	00 00                	add    BYTE PTR [bx+si],al
     ead:	00 00                	add    BYTE PTR [bx+si],al
     eaf:	00 00                	add    BYTE PTR [bx+si],al
     eb1:	00 00                	add    BYTE PTR [bx+si],al
     eb3:	00 00                	add    BYTE PTR [bx+si],al
     eb5:	00 00                	add    BYTE PTR [bx+si],al
     eb7:	00 00                	add    BYTE PTR [bx+si],al
     eb9:	00 00                	add    BYTE PTR [bx+si],al
     ebb:	00 00                	add    BYTE PTR [bx+si],al
     ebd:	00 00                	add    BYTE PTR [bx+si],al
     ebf:	00 00                	add    BYTE PTR [bx+si],al
     ec1:	00 00                	add    BYTE PTR [bx+si],al
     ec3:	00 00                	add    BYTE PTR [bx+si],al
     ec5:	00 00                	add    BYTE PTR [bx+si],al
     ec7:	00 00                	add    BYTE PTR [bx+si],al
     ec9:	00 00                	add    BYTE PTR [bx+si],al
     ecb:	00 00                	add    BYTE PTR [bx+si],al
     ecd:	00 00                	add    BYTE PTR [bx+si],al
     ecf:	00 00                	add    BYTE PTR [bx+si],al
     ed1:	00 00                	add    BYTE PTR [bx+si],al
     ed3:	00 00                	add    BYTE PTR [bx+si],al
     ed5:	00 00                	add    BYTE PTR [bx+si],al
     ed7:	00 00                	add    BYTE PTR [bx+si],al
     ed9:	00 00                	add    BYTE PTR [bx+si],al
     edb:	00 00                	add    BYTE PTR [bx+si],al
     edd:	00 00                	add    BYTE PTR [bx+si],al
     edf:	00 00                	add    BYTE PTR [bx+si],al
     ee1:	00 00                	add    BYTE PTR [bx+si],al
     ee3:	00 00                	add    BYTE PTR [bx+si],al
     ee5:	00 00                	add    BYTE PTR [bx+si],al
     ee7:	00 00                	add    BYTE PTR [bx+si],al
     ee9:	00 00                	add    BYTE PTR [bx+si],al
     eeb:	00 00                	add    BYTE PTR [bx+si],al
     eed:	00 00                	add    BYTE PTR [bx+si],al
     eef:	00 00                	add    BYTE PTR [bx+si],al
     ef1:	00 00                	add    BYTE PTR [bx+si],al
     ef3:	00 00                	add    BYTE PTR [bx+si],al
     ef5:	00 00                	add    BYTE PTR [bx+si],al
     ef7:	00 00                	add    BYTE PTR [bx+si],al
     ef9:	00 00                	add    BYTE PTR [bx+si],al
     efb:	00 00                	add    BYTE PTR [bx+si],al
     efd:	00 00                	add    BYTE PTR [bx+si],al
     eff:	00 00                	add    BYTE PTR [bx+si],al
     f01:	00 00                	add    BYTE PTR [bx+si],al
     f03:	00 00                	add    BYTE PTR [bx+si],al
     f05:	00 00                	add    BYTE PTR [bx+si],al
     f07:	00 00                	add    BYTE PTR [bx+si],al
     f09:	00 00                	add    BYTE PTR [bx+si],al
     f0b:	00 00                	add    BYTE PTR [bx+si],al
     f0d:	00 00                	add    BYTE PTR [bx+si],al
     f0f:	00 00                	add    BYTE PTR [bx+si],al
     f11:	00 00                	add    BYTE PTR [bx+si],al
     f13:	00 00                	add    BYTE PTR [bx+si],al
     f15:	00 00                	add    BYTE PTR [bx+si],al
     f17:	00 00                	add    BYTE PTR [bx+si],al
     f19:	00 00                	add    BYTE PTR [bx+si],al
     f1b:	00 00                	add    BYTE PTR [bx+si],al
     f1d:	00 00                	add    BYTE PTR [bx+si],al
     f1f:	00 00                	add    BYTE PTR [bx+si],al
     f21:	00 00                	add    BYTE PTR [bx+si],al
     f23:	00 00                	add    BYTE PTR [bx+si],al
     f25:	00 00                	add    BYTE PTR [bx+si],al
     f27:	00 00                	add    BYTE PTR [bx+si],al
     f29:	00 00                	add    BYTE PTR [bx+si],al
     f2b:	00 00                	add    BYTE PTR [bx+si],al
     f2d:	00 00                	add    BYTE PTR [bx+si],al
     f2f:	00 00                	add    BYTE PTR [bx+si],al
     f31:	00 00                	add    BYTE PTR [bx+si],al
     f33:	00 00                	add    BYTE PTR [bx+si],al
     f35:	00 00                	add    BYTE PTR [bx+si],al
     f37:	00 00                	add    BYTE PTR [bx+si],al
     f39:	00 00                	add    BYTE PTR [bx+si],al
     f3b:	00 00                	add    BYTE PTR [bx+si],al
     f3d:	00 00                	add    BYTE PTR [bx+si],al
     f3f:	00 00                	add    BYTE PTR [bx+si],al
     f41:	00 00                	add    BYTE PTR [bx+si],al
     f43:	00 00                	add    BYTE PTR [bx+si],al
     f45:	00 00                	add    BYTE PTR [bx+si],al
     f47:	00 00                	add    BYTE PTR [bx+si],al
     f49:	00 00                	add    BYTE PTR [bx+si],al
     f4b:	00 00                	add    BYTE PTR [bx+si],al
     f4d:	00 00                	add    BYTE PTR [bx+si],al
     f4f:	00 00                	add    BYTE PTR [bx+si],al
     f51:	00 00                	add    BYTE PTR [bx+si],al
     f53:	00 00                	add    BYTE PTR [bx+si],al
     f55:	00 00                	add    BYTE PTR [bx+si],al
     f57:	00 00                	add    BYTE PTR [bx+si],al
     f59:	00 00                	add    BYTE PTR [bx+si],al
     f5b:	00 00                	add    BYTE PTR [bx+si],al
     f5d:	00 00                	add    BYTE PTR [bx+si],al
     f5f:	00 00                	add    BYTE PTR [bx+si],al
     f61:	00 00                	add    BYTE PTR [bx+si],al
     f63:	00 00                	add    BYTE PTR [bx+si],al
     f65:	00 00                	add    BYTE PTR [bx+si],al
     f67:	00 00                	add    BYTE PTR [bx+si],al
     f69:	00 00                	add    BYTE PTR [bx+si],al
     f6b:	00 00                	add    BYTE PTR [bx+si],al
     f6d:	00 00                	add    BYTE PTR [bx+si],al
     f6f:	00 00                	add    BYTE PTR [bx+si],al
     f71:	00 00                	add    BYTE PTR [bx+si],al
     f73:	00 00                	add    BYTE PTR [bx+si],al
     f75:	00 00                	add    BYTE PTR [bx+si],al
     f77:	00 00                	add    BYTE PTR [bx+si],al
     f79:	00 00                	add    BYTE PTR [bx+si],al
     f7b:	00 00                	add    BYTE PTR [bx+si],al
     f7d:	00 00                	add    BYTE PTR [bx+si],al
     f7f:	00 00                	add    BYTE PTR [bx+si],al
     f81:	00 00                	add    BYTE PTR [bx+si],al
     f83:	00 00                	add    BYTE PTR [bx+si],al
     f85:	00 00                	add    BYTE PTR [bx+si],al
     f87:	00 00                	add    BYTE PTR [bx+si],al
     f89:	00 00                	add    BYTE PTR [bx+si],al
     f8b:	00 00                	add    BYTE PTR [bx+si],al
     f8d:	00 00                	add    BYTE PTR [bx+si],al
     f8f:	00 00                	add    BYTE PTR [bx+si],al
     f91:	00 00                	add    BYTE PTR [bx+si],al
     f93:	00 00                	add    BYTE PTR [bx+si],al
     f95:	00 00                	add    BYTE PTR [bx+si],al
     f97:	00 00                	add    BYTE PTR [bx+si],al
     f99:	00 00                	add    BYTE PTR [bx+si],al
     f9b:	00 00                	add    BYTE PTR [bx+si],al
     f9d:	00 00                	add    BYTE PTR [bx+si],al
     f9f:	00 00                	add    BYTE PTR [bx+si],al
     fa1:	00 00                	add    BYTE PTR [bx+si],al
     fa3:	00 00                	add    BYTE PTR [bx+si],al
     fa5:	00 00                	add    BYTE PTR [bx+si],al
     fa7:	00 00                	add    BYTE PTR [bx+si],al
     fa9:	00 00                	add    BYTE PTR [bx+si],al
     fab:	00 00                	add    BYTE PTR [bx+si],al
     fad:	00 00                	add    BYTE PTR [bx+si],al
     faf:	00 00                	add    BYTE PTR [bx+si],al
     fb1:	00 00                	add    BYTE PTR [bx+si],al
     fb3:	00 00                	add    BYTE PTR [bx+si],al
     fb5:	00 00                	add    BYTE PTR [bx+si],al
     fb7:	00 00                	add    BYTE PTR [bx+si],al
     fb9:	00 00                	add    BYTE PTR [bx+si],al
     fbb:	00 00                	add    BYTE PTR [bx+si],al
     fbd:	00 00                	add    BYTE PTR [bx+si],al
     fbf:	00 00                	add    BYTE PTR [bx+si],al
     fc1:	00 00                	add    BYTE PTR [bx+si],al
     fc3:	00 00                	add    BYTE PTR [bx+si],al
     fc5:	00 00                	add    BYTE PTR [bx+si],al
     fc7:	00 00                	add    BYTE PTR [bx+si],al
     fc9:	00 00                	add    BYTE PTR [bx+si],al
     fcb:	00 00                	add    BYTE PTR [bx+si],al
     fcd:	00 00                	add    BYTE PTR [bx+si],al
     fcf:	00 00                	add    BYTE PTR [bx+si],al
     fd1:	00 00                	add    BYTE PTR [bx+si],al
     fd3:	00 00                	add    BYTE PTR [bx+si],al
     fd5:	00 00                	add    BYTE PTR [bx+si],al
     fd7:	00 00                	add    BYTE PTR [bx+si],al
     fd9:	00 00                	add    BYTE PTR [bx+si],al
     fdb:	00 00                	add    BYTE PTR [bx+si],al
     fdd:	00 00                	add    BYTE PTR [bx+si],al
     fdf:	00 00                	add    BYTE PTR [bx+si],al
     fe1:	00 00                	add    BYTE PTR [bx+si],al
     fe3:	00 00                	add    BYTE PTR [bx+si],al
     fe5:	00 00                	add    BYTE PTR [bx+si],al
     fe7:	00 00                	add    BYTE PTR [bx+si],al
     fe9:	00 00                	add    BYTE PTR [bx+si],al
     feb:	00 00                	add    BYTE PTR [bx+si],al
     fed:	00 00                	add    BYTE PTR [bx+si],al
     fef:	00 00                	add    BYTE PTR [bx+si],al
     ff1:	00 00                	add    BYTE PTR [bx+si],al
     ff3:	00 00                	add    BYTE PTR [bx+si],al
     ff5:	00 00                	add    BYTE PTR [bx+si],al
     ff7:	00 00                	add    BYTE PTR [bx+si],al
     ff9:	00 00                	add    BYTE PTR [bx+si],al
     ffb:	00 00                	add    BYTE PTR [bx+si],al
     ffd:	00 00                	add    BYTE PTR [bx+si],al
     fff:	00 00                	add    BYTE PTR [bx+si],al
    1001:	00 00                	add    BYTE PTR [bx+si],al
    1003:	00 00                	add    BYTE PTR [bx+si],al
    1005:	00 00                	add    BYTE PTR [bx+si],al
    1007:	00 00                	add    BYTE PTR [bx+si],al
    1009:	00 00                	add    BYTE PTR [bx+si],al
    100b:	00 00                	add    BYTE PTR [bx+si],al
    100d:	00 00                	add    BYTE PTR [bx+si],al
    100f:	00 00                	add    BYTE PTR [bx+si],al
    1011:	00 00                	add    BYTE PTR [bx+si],al
    1013:	00 00                	add    BYTE PTR [bx+si],al
    1015:	00 00                	add    BYTE PTR [bx+si],al
    1017:	00 00                	add    BYTE PTR [bx+si],al
    1019:	00 00                	add    BYTE PTR [bx+si],al
    101b:	00 00                	add    BYTE PTR [bx+si],al
    101d:	00 00                	add    BYTE PTR [bx+si],al
    101f:	00 00                	add    BYTE PTR [bx+si],al
    1021:	00 00                	add    BYTE PTR [bx+si],al
    1023:	00 00                	add    BYTE PTR [bx+si],al
    1025:	00 00                	add    BYTE PTR [bx+si],al
    1027:	00 00                	add    BYTE PTR [bx+si],al
    1029:	00 00                	add    BYTE PTR [bx+si],al
    102b:	00 00                	add    BYTE PTR [bx+si],al
    102d:	00 00                	add    BYTE PTR [bx+si],al
    102f:	00 00                	add    BYTE PTR [bx+si],al
    1031:	00 00                	add    BYTE PTR [bx+si],al
    1033:	00 00                	add    BYTE PTR [bx+si],al
    1035:	00 00                	add    BYTE PTR [bx+si],al
    1037:	00 00                	add    BYTE PTR [bx+si],al
    1039:	00 00                	add    BYTE PTR [bx+si],al
    103b:	00 00                	add    BYTE PTR [bx+si],al
    103d:	00 00                	add    BYTE PTR [bx+si],al
    103f:	00 00                	add    BYTE PTR [bx+si],al
    1041:	00 00                	add    BYTE PTR [bx+si],al
    1043:	00 00                	add    BYTE PTR [bx+si],al
    1045:	00 00                	add    BYTE PTR [bx+si],al
    1047:	00 00                	add    BYTE PTR [bx+si],al
    1049:	00 00                	add    BYTE PTR [bx+si],al
    104b:	00 00                	add    BYTE PTR [bx+si],al
    104d:	00 00                	add    BYTE PTR [bx+si],al
    104f:	00 00                	add    BYTE PTR [bx+si],al
    1051:	00 00                	add    BYTE PTR [bx+si],al
    1053:	00 00                	add    BYTE PTR [bx+si],al
    1055:	00 00                	add    BYTE PTR [bx+si],al
    1057:	00 00                	add    BYTE PTR [bx+si],al
    1059:	00 00                	add    BYTE PTR [bx+si],al
    105b:	00 00                	add    BYTE PTR [bx+si],al
    105d:	00 00                	add    BYTE PTR [bx+si],al
    105f:	00 00                	add    BYTE PTR [bx+si],al
    1061:	00 00                	add    BYTE PTR [bx+si],al
    1063:	00 00                	add    BYTE PTR [bx+si],al
    1065:	00 00                	add    BYTE PTR [bx+si],al
    1067:	00 00                	add    BYTE PTR [bx+si],al
    1069:	00 00                	add    BYTE PTR [bx+si],al
    106b:	00 00                	add    BYTE PTR [bx+si],al
    106d:	00 00                	add    BYTE PTR [bx+si],al
    106f:	00 00                	add    BYTE PTR [bx+si],al
    1071:	00 00                	add    BYTE PTR [bx+si],al
    1073:	00 00                	add    BYTE PTR [bx+si],al
    1075:	00 00                	add    BYTE PTR [bx+si],al
    1077:	00 00                	add    BYTE PTR [bx+si],al
    1079:	00 00                	add    BYTE PTR [bx+si],al
    107b:	00 00                	add    BYTE PTR [bx+si],al
    107d:	00 00                	add    BYTE PTR [bx+si],al
    107f:	00 00                	add    BYTE PTR [bx+si],al
    1081:	00 00                	add    BYTE PTR [bx+si],al
    1083:	00 00                	add    BYTE PTR [bx+si],al
    1085:	00 00                	add    BYTE PTR [bx+si],al
    1087:	00 00                	add    BYTE PTR [bx+si],al
    1089:	00 00                	add    BYTE PTR [bx+si],al
    108b:	00 00                	add    BYTE PTR [bx+si],al
    108d:	00 00                	add    BYTE PTR [bx+si],al
    108f:	00 00                	add    BYTE PTR [bx+si],al
    1091:	00 00                	add    BYTE PTR [bx+si],al
    1093:	00 00                	add    BYTE PTR [bx+si],al
    1095:	00 00                	add    BYTE PTR [bx+si],al
    1097:	00 00                	add    BYTE PTR [bx+si],al
    1099:	00 00                	add    BYTE PTR [bx+si],al
    109b:	00 00                	add    BYTE PTR [bx+si],al
    109d:	00 00                	add    BYTE PTR [bx+si],al
    109f:	00 00                	add    BYTE PTR [bx+si],al
    10a1:	00 00                	add    BYTE PTR [bx+si],al
    10a3:	00 00                	add    BYTE PTR [bx+si],al
    10a5:	00 00                	add    BYTE PTR [bx+si],al
    10a7:	00 00                	add    BYTE PTR [bx+si],al
    10a9:	00 00                	add    BYTE PTR [bx+si],al
    10ab:	00 00                	add    BYTE PTR [bx+si],al
    10ad:	00 00                	add    BYTE PTR [bx+si],al
    10af:	00 00                	add    BYTE PTR [bx+si],al
    10b1:	00 00                	add    BYTE PTR [bx+si],al
    10b3:	00 00                	add    BYTE PTR [bx+si],al
    10b5:	00 00                	add    BYTE PTR [bx+si],al
    10b7:	00 00                	add    BYTE PTR [bx+si],al
    10b9:	00 00                	add    BYTE PTR [bx+si],al
    10bb:	00 00                	add    BYTE PTR [bx+si],al
    10bd:	00 00                	add    BYTE PTR [bx+si],al
    10bf:	00 00                	add    BYTE PTR [bx+si],al
    10c1:	00 00                	add    BYTE PTR [bx+si],al
    10c3:	00 00                	add    BYTE PTR [bx+si],al
    10c5:	00 00                	add    BYTE PTR [bx+si],al
    10c7:	00 00                	add    BYTE PTR [bx+si],al
    10c9:	00 00                	add    BYTE PTR [bx+si],al
    10cb:	00 00                	add    BYTE PTR [bx+si],al
    10cd:	00 00                	add    BYTE PTR [bx+si],al
    10cf:	00 00                	add    BYTE PTR [bx+si],al
    10d1:	00 00                	add    BYTE PTR [bx+si],al
    10d3:	00 00                	add    BYTE PTR [bx+si],al
    10d5:	00 00                	add    BYTE PTR [bx+si],al
    10d7:	00 00                	add    BYTE PTR [bx+si],al
    10d9:	00 00                	add    BYTE PTR [bx+si],al
    10db:	00 00                	add    BYTE PTR [bx+si],al
    10dd:	00 00                	add    BYTE PTR [bx+si],al
    10df:	00 00                	add    BYTE PTR [bx+si],al
    10e1:	00 00                	add    BYTE PTR [bx+si],al
    10e3:	00 00                	add    BYTE PTR [bx+si],al
    10e5:	00 00                	add    BYTE PTR [bx+si],al
    10e7:	00 00                	add    BYTE PTR [bx+si],al
    10e9:	00 00                	add    BYTE PTR [bx+si],al
    10eb:	00 00                	add    BYTE PTR [bx+si],al
    10ed:	00 00                	add    BYTE PTR [bx+si],al
    10ef:	00 00                	add    BYTE PTR [bx+si],al
    10f1:	00 00                	add    BYTE PTR [bx+si],al
    10f3:	00 00                	add    BYTE PTR [bx+si],al
    10f5:	00 00                	add    BYTE PTR [bx+si],al
    10f7:	00 00                	add    BYTE PTR [bx+si],al
    10f9:	00 00                	add    BYTE PTR [bx+si],al
    10fb:	00 00                	add    BYTE PTR [bx+si],al
    10fd:	00 00                	add    BYTE PTR [bx+si],al
    10ff:	00 00                	add    BYTE PTR [bx+si],al
    1101:	00 00                	add    BYTE PTR [bx+si],al
    1103:	00 00                	add    BYTE PTR [bx+si],al
    1105:	00 00                	add    BYTE PTR [bx+si],al
    1107:	00 00                	add    BYTE PTR [bx+si],al
    1109:	00 00                	add    BYTE PTR [bx+si],al
    110b:	00 00                	add    BYTE PTR [bx+si],al
    110d:	00 00                	add    BYTE PTR [bx+si],al
    110f:	00 00                	add    BYTE PTR [bx+si],al
    1111:	00 00                	add    BYTE PTR [bx+si],al
    1113:	00 00                	add    BYTE PTR [bx+si],al
    1115:	00 00                	add    BYTE PTR [bx+si],al
    1117:	00 00                	add    BYTE PTR [bx+si],al
    1119:	00 00                	add    BYTE PTR [bx+si],al
    111b:	00 00                	add    BYTE PTR [bx+si],al
    111d:	00 00                	add    BYTE PTR [bx+si],al
    111f:	00 00                	add    BYTE PTR [bx+si],al
    1121:	00 00                	add    BYTE PTR [bx+si],al
    1123:	00 00                	add    BYTE PTR [bx+si],al
    1125:	00 00                	add    BYTE PTR [bx+si],al
    1127:	00 00                	add    BYTE PTR [bx+si],al
    1129:	00 00                	add    BYTE PTR [bx+si],al
    112b:	00 00                	add    BYTE PTR [bx+si],al
    112d:	00 00                	add    BYTE PTR [bx+si],al
    112f:	00 00                	add    BYTE PTR [bx+si],al
    1131:	00 00                	add    BYTE PTR [bx+si],al
    1133:	00 00                	add    BYTE PTR [bx+si],al
    1135:	00 00                	add    BYTE PTR [bx+si],al
    1137:	00 00                	add    BYTE PTR [bx+si],al
    1139:	00 00                	add    BYTE PTR [bx+si],al
    113b:	00 00                	add    BYTE PTR [bx+si],al
    113d:	00 00                	add    BYTE PTR [bx+si],al
    113f:	00 00                	add    BYTE PTR [bx+si],al
    1141:	00 00                	add    BYTE PTR [bx+si],al
    1143:	00 00                	add    BYTE PTR [bx+si],al
    1145:	00 00                	add    BYTE PTR [bx+si],al
    1147:	00 00                	add    BYTE PTR [bx+si],al
    1149:	00 00                	add    BYTE PTR [bx+si],al
    114b:	00 00                	add    BYTE PTR [bx+si],al
    114d:	00 00                	add    BYTE PTR [bx+si],al
    114f:	00 00                	add    BYTE PTR [bx+si],al
    1151:	00 00                	add    BYTE PTR [bx+si],al
    1153:	00 00                	add    BYTE PTR [bx+si],al
    1155:	00 00                	add    BYTE PTR [bx+si],al
    1157:	00 00                	add    BYTE PTR [bx+si],al
    1159:	00 00                	add    BYTE PTR [bx+si],al
    115b:	00 00                	add    BYTE PTR [bx+si],al
    115d:	00 00                	add    BYTE PTR [bx+si],al
    115f:	00 00                	add    BYTE PTR [bx+si],al
    1161:	00 00                	add    BYTE PTR [bx+si],al
    1163:	00 00                	add    BYTE PTR [bx+si],al
    1165:	00 00                	add    BYTE PTR [bx+si],al
    1167:	00 00                	add    BYTE PTR [bx+si],al
    1169:	00 00                	add    BYTE PTR [bx+si],al
    116b:	00 00                	add    BYTE PTR [bx+si],al
    116d:	00 00                	add    BYTE PTR [bx+si],al
    116f:	00 00                	add    BYTE PTR [bx+si],al
    1171:	00 00                	add    BYTE PTR [bx+si],al
    1173:	00 00                	add    BYTE PTR [bx+si],al
    1175:	00 00                	add    BYTE PTR [bx+si],al
    1177:	00 00                	add    BYTE PTR [bx+si],al
    1179:	00 00                	add    BYTE PTR [bx+si],al
    117b:	00 00                	add    BYTE PTR [bx+si],al
    117d:	00 00                	add    BYTE PTR [bx+si],al
    117f:	00 00                	add    BYTE PTR [bx+si],al
    1181:	00 00                	add    BYTE PTR [bx+si],al
    1183:	00 00                	add    BYTE PTR [bx+si],al
    1185:	00 00                	add    BYTE PTR [bx+si],al
    1187:	00 00                	add    BYTE PTR [bx+si],al
    1189:	00 00                	add    BYTE PTR [bx+si],al
    118b:	00 00                	add    BYTE PTR [bx+si],al
    118d:	00 00                	add    BYTE PTR [bx+si],al
    118f:	00 00                	add    BYTE PTR [bx+si],al
    1191:	00 00                	add    BYTE PTR [bx+si],al
    1193:	00 00                	add    BYTE PTR [bx+si],al
    1195:	00 00                	add    BYTE PTR [bx+si],al
    1197:	00 00                	add    BYTE PTR [bx+si],al
    1199:	00 00                	add    BYTE PTR [bx+si],al
    119b:	00 00                	add    BYTE PTR [bx+si],al
    119d:	00 00                	add    BYTE PTR [bx+si],al
    119f:	00 00                	add    BYTE PTR [bx+si],al
    11a1:	00 00                	add    BYTE PTR [bx+si],al
    11a3:	00 00                	add    BYTE PTR [bx+si],al
    11a5:	00 00                	add    BYTE PTR [bx+si],al
    11a7:	00 00                	add    BYTE PTR [bx+si],al
    11a9:	00 00                	add    BYTE PTR [bx+si],al
    11ab:	00 00                	add    BYTE PTR [bx+si],al
    11ad:	00 00                	add    BYTE PTR [bx+si],al
    11af:	00 00                	add    BYTE PTR [bx+si],al
    11b1:	00 00                	add    BYTE PTR [bx+si],al
    11b3:	00 00                	add    BYTE PTR [bx+si],al
    11b5:	00 00                	add    BYTE PTR [bx+si],al
    11b7:	00 00                	add    BYTE PTR [bx+si],al
    11b9:	00 00                	add    BYTE PTR [bx+si],al
    11bb:	00 00                	add    BYTE PTR [bx+si],al
    11bd:	00 00                	add    BYTE PTR [bx+si],al
    11bf:	00 00                	add    BYTE PTR [bx+si],al
    11c1:	00 00                	add    BYTE PTR [bx+si],al
    11c3:	00 00                	add    BYTE PTR [bx+si],al
    11c5:	00 00                	add    BYTE PTR [bx+si],al
    11c7:	00 00                	add    BYTE PTR [bx+si],al
    11c9:	00 00                	add    BYTE PTR [bx+si],al
    11cb:	00 00                	add    BYTE PTR [bx+si],al
    11cd:	00 00                	add    BYTE PTR [bx+si],al
    11cf:	00 00                	add    BYTE PTR [bx+si],al
    11d1:	00 00                	add    BYTE PTR [bx+si],al
    11d3:	00 00                	add    BYTE PTR [bx+si],al
    11d5:	00 00                	add    BYTE PTR [bx+si],al
    11d7:	00 00                	add    BYTE PTR [bx+si],al
    11d9:	00 00                	add    BYTE PTR [bx+si],al
    11db:	00 00                	add    BYTE PTR [bx+si],al
    11dd:	00 00                	add    BYTE PTR [bx+si],al
    11df:	00 00                	add    BYTE PTR [bx+si],al
    11e1:	00 00                	add    BYTE PTR [bx+si],al
    11e3:	00 00                	add    BYTE PTR [bx+si],al
    11e5:	00 00                	add    BYTE PTR [bx+si],al
    11e7:	00 00                	add    BYTE PTR [bx+si],al
    11e9:	00 00                	add    BYTE PTR [bx+si],al
    11eb:	00 00                	add    BYTE PTR [bx+si],al
    11ed:	00 00                	add    BYTE PTR [bx+si],al
    11ef:	00 00                	add    BYTE PTR [bx+si],al
    11f1:	00 00                	add    BYTE PTR [bx+si],al
    11f3:	00 00                	add    BYTE PTR [bx+si],al
    11f5:	00 00                	add    BYTE PTR [bx+si],al
    11f7:	00 00                	add    BYTE PTR [bx+si],al
    11f9:	00 00                	add    BYTE PTR [bx+si],al
    11fb:	00 00                	add    BYTE PTR [bx+si],al
    11fd:	00 00                	add    BYTE PTR [bx+si],al
    11ff:	00 00                	add    BYTE PTR [bx+si],al
    1201:	00 00                	add    BYTE PTR [bx+si],al
    1203:	00 00                	add    BYTE PTR [bx+si],al
    1205:	00 00                	add    BYTE PTR [bx+si],al
    1207:	00 00                	add    BYTE PTR [bx+si],al
    1209:	00 00                	add    BYTE PTR [bx+si],al
    120b:	00 00                	add    BYTE PTR [bx+si],al
    120d:	00 00                	add    BYTE PTR [bx+si],al
    120f:	00 00                	add    BYTE PTR [bx+si],al
    1211:	00 00                	add    BYTE PTR [bx+si],al
    1213:	00 00                	add    BYTE PTR [bx+si],al
    1215:	00 00                	add    BYTE PTR [bx+si],al
    1217:	00 00                	add    BYTE PTR [bx+si],al
    1219:	00 00                	add    BYTE PTR [bx+si],al
    121b:	00 00                	add    BYTE PTR [bx+si],al
    121d:	00 00                	add    BYTE PTR [bx+si],al
    121f:	00 00                	add    BYTE PTR [bx+si],al
    1221:	00 00                	add    BYTE PTR [bx+si],al
    1223:	00 00                	add    BYTE PTR [bx+si],al
    1225:	00 00                	add    BYTE PTR [bx+si],al
    1227:	00 00                	add    BYTE PTR [bx+si],al
    1229:	00 00                	add    BYTE PTR [bx+si],al
    122b:	00 00                	add    BYTE PTR [bx+si],al
    122d:	00 00                	add    BYTE PTR [bx+si],al
    122f:	00 00                	add    BYTE PTR [bx+si],al
    1231:	00 00                	add    BYTE PTR [bx+si],al
    1233:	00 00                	add    BYTE PTR [bx+si],al
    1235:	00 00                	add    BYTE PTR [bx+si],al
    1237:	00 00                	add    BYTE PTR [bx+si],al
    1239:	00 00                	add    BYTE PTR [bx+si],al
    123b:	00 00                	add    BYTE PTR [bx+si],al
    123d:	00 00                	add    BYTE PTR [bx+si],al
    123f:	00 00                	add    BYTE PTR [bx+si],al
    1241:	00 00                	add    BYTE PTR [bx+si],al
    1243:	00 00                	add    BYTE PTR [bx+si],al
    1245:	00 00                	add    BYTE PTR [bx+si],al
    1247:	00 00                	add    BYTE PTR [bx+si],al
    1249:	00 00                	add    BYTE PTR [bx+si],al
    124b:	00 00                	add    BYTE PTR [bx+si],al
    124d:	00 00                	add    BYTE PTR [bx+si],al
    124f:	00 00                	add    BYTE PTR [bx+si],al
    1251:	00 00                	add    BYTE PTR [bx+si],al
    1253:	00 00                	add    BYTE PTR [bx+si],al
    1255:	00 00                	add    BYTE PTR [bx+si],al
    1257:	00 00                	add    BYTE PTR [bx+si],al
    1259:	00 00                	add    BYTE PTR [bx+si],al
    125b:	00 00                	add    BYTE PTR [bx+si],al
    125d:	00 00                	add    BYTE PTR [bx+si],al
    125f:	00 00                	add    BYTE PTR [bx+si],al
    1261:	00 00                	add    BYTE PTR [bx+si],al
    1263:	00 00                	add    BYTE PTR [bx+si],al
    1265:	00 00                	add    BYTE PTR [bx+si],al
    1267:	00 00                	add    BYTE PTR [bx+si],al
    1269:	00 00                	add    BYTE PTR [bx+si],al
    126b:	00 00                	add    BYTE PTR [bx+si],al
    126d:	00 00                	add    BYTE PTR [bx+si],al
    126f:	00 00                	add    BYTE PTR [bx+si],al
    1271:	00 00                	add    BYTE PTR [bx+si],al
    1273:	00 00                	add    BYTE PTR [bx+si],al
    1275:	00 00                	add    BYTE PTR [bx+si],al
    1277:	00 00                	add    BYTE PTR [bx+si],al
    1279:	00 00                	add    BYTE PTR [bx+si],al
    127b:	00 00                	add    BYTE PTR [bx+si],al
    127d:	00 00                	add    BYTE PTR [bx+si],al
    127f:	00 00                	add    BYTE PTR [bx+si],al
    1281:	00 00                	add    BYTE PTR [bx+si],al
    1283:	00 00                	add    BYTE PTR [bx+si],al
    1285:	00 00                	add    BYTE PTR [bx+si],al
    1287:	00 00                	add    BYTE PTR [bx+si],al
    1289:	00 00                	add    BYTE PTR [bx+si],al
    128b:	00 00                	add    BYTE PTR [bx+si],al
    128d:	00 00                	add    BYTE PTR [bx+si],al
    128f:	06                   	push   es
    1290:	1e                   	push   ds
    1291:	57                   	push   di
    1292:	56                   	push   si
    1293:	52                   	push   dx
    1294:	51                   	push   cx
    1295:	53                   	push   bx
    1296:	50                   	push   ax
    1297:	8c c8                	mov    ax,cs
    1299:	8e d8                	mov    ds,ax
    129b:	8e c0                	mov    es,ax
    129d:	2e 8b 16 3f 01       	mov    dx,WORD PTR cs:0x13f
    12a2:	ec                   	in     al,dx
    12a3:	8a e0                	mov    ah,al
    12a5:	2e 8b 16 41 01       	mov    dx,WORD PTR cs:0x141
    12aa:	ec                   	in     al,dx
    12ab:	22 c4                	and    al,ah
    12ad:	fe c0                	inc    al
    12af:	74 38                	je     0x12e9
    12b1:	c6 06 3d 0b 00       	mov    BYTE PTR ds:0xb3d,0x0
    12b6:	c6 06 3e 0b ff       	mov    BYTE PTR ds:0xb3e,0xff
    12bb:	32 c0                	xor    al,al
    12bd:	a2 43 0b             	mov    ds:0xb43,al
    12c0:	fe c0                	inc    al
    12c2:	a2 42 0b             	mov    ds:0xb42,al
    12c5:	e8 53 f8             	call   0xb1b
    12c8:	80 3e 3e 0b ff       	cmp    BYTE PTR ds:0xb3e,0xff
    12cd:	75 05                	jne    0x12d4
    12cf:	c6 06 3e 0b 09       	mov    BYTE PTR ds:0xb3e,0x9
    12d4:	fa                   	cli
    12d5:	e8 2e 00             	call   0x1306
    12d8:	e8 25 f7             	call   0xa00
    12db:	fb                   	sti
    12dc:	e8 14 00             	call   0x12f3
    12df:	58                   	pop    ax
    12e0:	5b                   	pop    bx
    12e1:	59                   	pop    cx
    12e2:	5a                   	pop    dx
    12e3:	5e                   	pop    si
    12e4:	5f                   	pop    di
    12e5:	1f                   	pop    ds
    12e6:	07                   	pop    es
    12e7:	f8                   	clc
    12e8:	cb                   	retf
    12e9:	58                   	pop    ax
    12ea:	5b                   	pop    bx
    12eb:	59                   	pop    cx
    12ec:	5a                   	pop    dx
    12ed:	5e                   	pop    si
    12ee:	5f                   	pop    di
    12ef:	1f                   	pop    ds
    12f0:	07                   	pop    es
    12f1:	f9                   	stc
    12f2:	cb                   	retf
    12f3:	06                   	push   es
    12f4:	33 c0                	xor    ax,ax
    12f6:	8e c0                	mov    es,ax
    12f8:	26 c7 06 84 01 47 01 	mov    WORD PTR es:0x184,0x147
    12ff:	26 8c 0e 86 01       	mov    WORD PTR es:0x186,cs
    1304:	07                   	pop    es
    1305:	c3                   	ret
    1306:	8a 1e 3e 0b          	mov    bl,BYTE PTR ds:0xb3e
    130a:	32 ff                	xor    bh,bh
    130c:	03 db                	add    bx,bx
    130e:	81 c3 24 13          	add    bx,0x1324
    1312:	8a 07                	mov    al,BYTE PTR [bx]
    1314:	a2 3f 0b             	mov    ds:0xb3f,al
    1317:	43                   	inc    bx
    1318:	8a 07                	mov    al,BYTE PTR [bx]
    131a:	32 e4                	xor    ah,ah
    131c:	03 c0                	add    ax,ax
    131e:	03 c0                	add    ax,ax
    1320:	a3 40 0b             	mov    ds:0xb40,ax
    1323:	c3                   	ret
    1324:	00 08                	add    BYTE PTR [bx+si],cl
    1326:	01 09                	add    WORD PTR [bx+di],cx
    1328:	02 0a                	add    cl,BYTE PTR [bp+si]
    132a:	03 0b                	add    cx,WORD PTR [bp+di]
    132c:	04 0c                	add    al,0xc
    132e:	05 0d 06             	add    ax,0x60d
    1331:	0e                   	push   cs
    1332:	07                   	pop    es
    1333:	0f 08                	invd
    1335:	70 09                	jo     0x1340
    1337:	71 0a                	jno    0x1343
    1339:	72 0b                	jb     0x1346
    133b:	73 0c                	jae    0x1349
    133d:	74 0d                	je     0x134c
    133f:	75 0e                	jne    0x134f
    1341:	76 0f                	jbe    0x1352
    1343:	77 0d                	ja     0x1352
    1345:	0a 2e 6d 6d          	or     ch,BYTE PTR ds:0x6d6d
    1349:	64 20 70 6c          	and    BYTE PTR fs:[bx+si+0x6c],dh
    134d:	61                   	popa
    134e:	79 65                	jns    0x13b5
    1350:	72 20                	jb     0x1372
    1352:	76 65                	jbe    0x13b9
    1354:	72 2e                	jb     0x1384
    1356:	32 2e 30 0d          	xor    ch,BYTE PTR ds:0xd30
    135a:	0a 43 6f             	or     al,BYTE PTR [bp+di+0x6f]
    135d:	70 79                	jo     0x13d8
    135f:	72 69                	jb     0x13ca
    1361:	67 68 74 20          	addr32 push 0x2074
    1365:	28 43 29             	sub    BYTE PTR [bp+di+0x29],al
    1368:	31 39                	xor    WORD PTR [bx+di],di
    136a:	38 39                	cmp    BYTE PTR [bx+di],bh
    136c:	2c 4f                	sub    al,0x4f
    136e:	63 74 2e             	arpl   WORD PTR [si+0x2e],si
    1371:	31 35                	xor    WORD PTR [di],si
    1373:	74 68                	je     0x13dd
    1375:	20 31                	and    BYTE PTR [bx+di],dh
    1377:	39 39                	cmp    WORD PTR [bx+di],di
    1379:	33 20                	xor    sp,WORD PTR [bx+si]
    137b:	4a                   	dec    dx
    137c:	41                   	inc    cx
    137d:	50                   	push   ax
    137e:	41                   	inc    cx
    137f:	4e                   	dec    si
    1380:	20 20                	and    BYTE PTR [bx+si],ah
    1382:	62 79 20             	bound  di,DWORD PTR [bx+di+0x20]
    1385:	4d                   	dec    bp
    1386:	2e 4b                	cs dec bx
    1388:	61                   	popa
    1389:	6a 69                	push   0x69
    138b:	68 61 72             	push   0x7261
    138e:	61                   	popa
    138f:	28 4b 41             	sub    BYTE PTR [bp+di+0x41],cl
    1392:	4a                   	dec    dx
    1393:	41                   	inc    cx
    1394:	29 2e 0d 0a          	sub    WORD PTR ds:0xa0d,bp
    1398:	24                   	.byte 0x24
