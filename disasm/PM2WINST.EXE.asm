; PM2WINST.EXE
; Type: MZ DOS stub + NE (Windows 16-bit) segmented executable
; Source: data/PM2WINST.EXE
; File size: 146227 bytes
; SHA-256: dd3ef1e682cf7dbf00138314eaecd0de524e995838327f2c64d0f4578bfbf7c0
; Disassembler: GNU objdump (GNU Binutils for Debian) 2.44
; Mode: 16-bit x86 decode (GNU objdump -m i386 -M i8086,intel,addr16,data16)
; Coverage: byte-complete linear decode; code and embedded data are not separated automatically.
; This is static disassembly of the supplied on-disk bytes; no program was executed.
; MZ header: 512 bytes; MZ-declared file size: 2303 bytes; physical file size: 146227 bytes.
; DOS stub image: file offsets 0x200..0x600 (1024 bytes); MZ entry CS:IP=0000:0000 (stub-relative linear 0x0).
; NE header: file offset 0x600; NE code segments are disassembled separately below.
; The MZ DOS stub region is linearly decoded; NE metadata and resource/data segments are not decoded as instructions.
; MZ relocation records are listed in docs/dos-disassembly.md; relocation fixups are not applied.

; ===== DOS MZ COMPATIBILITY STUB =====
Disassembly of section .data:

00000000 <.data>:
   0:	8c d8                	mov    ax,ds
   2:	33 db                	xor    bx,bx
   4:	8e d0                	mov    ss,ax
   6:	8b e3                	mov    sp,bx
   8:	53                   	push   bx
   9:	50                   	push   ax
   a:	b8 0f 01             	mov    ax,0x10f
   d:	50                   	push   ax
   e:	cb                   	retf
   f:	b1 20                	mov    cl,0x20
  11:	b8 01 00             	mov    ax,0x1
  14:	d3 d8                	rcr    ax,cl
  16:	83 f8 01             	cmp    ax,0x1
  19:	74 0d                	je     0x28
  1b:	ba 1e 03             	mov    dx,0x31e
  1e:	b4 09                	mov    ah,0x9
  20:	cd 21                	int    0x21
  22:	b0 01                	mov    al,0x1
  24:	b4 4c                	mov    ah,0x4c
  26:	cd 21                	int    0x21
  28:	b4 30                	mov    ah,0x30
  2a:	cd 21                	int    0x21
  2c:	3c 03                	cmp    al,0x3
  2e:	73 05                	jae    0x35
  30:	ba 1e 03             	mov    dx,0x31e
  33:	eb e9                	jmp    0x1e
  35:	8e 06 2c 00          	mov    es,WORD PTR ds:0x2c
  39:	33 c0                	xor    ax,ax
  3b:	8b f8                	mov    di,ax
  3d:	b9 ff ff             	mov    cx,0xffff
  40:	26 81 3d 50 41       	cmp    WORD PTR es:[di],0x4150
  45:	75 16                	jne    0x5d
  47:	26 81 7d 02 54 48    	cmp    WORD PTR es:[di+0x2],0x4854
  4d:	75 0e                	jne    0x5d
  4f:	26 80 7d 04 3d       	cmp    BYTE PTR es:[di+0x4],0x3d
  54:	75 07                	jne    0x5d
  56:	8d 75 05             	lea    si,[di+0x5]
  59:	89 36 9b 03          	mov    WORD PTR ds:0x39b,si
  5d:	26 81 3d 77 69       	cmp    WORD PTR es:[di],0x6977
  62:	75 1c                	jne    0x80
  64:	26 81 7d 02 6e 64    	cmp    WORD PTR es:[di+0x2],0x646e
  6a:	75 14                	jne    0x80
  6c:	26 81 7d 04 69 72    	cmp    WORD PTR es:[di+0x4],0x7269
  72:	75 0c                	jne    0x80
  74:	26 80 7d 06 3d       	cmp    BYTE PTR es:[di+0x6],0x3d
  79:	75 05                	jne    0x80
  7b:	ba 49 03             	mov    dx,0x349
  7e:	eb 9e                	jmp    0x1e
  80:	f2 ae                	repnz scas al,BYTE PTR es:[di]
  82:	26 38 05             	cmp    BYTE PTR es:[di],al
  85:	75 b9                	jne    0x40
  87:	8d 7d 03             	lea    di,[di+0x3]
  8a:	89 3e 9d 03          	mov    WORD PTR ds:0x39d,di
  8e:	b4 19                	mov    ah,0x19
  90:	cd 21                	int    0x21
  92:	04 41                	add    al,0x41
  94:	be d8 02             	mov    si,0x2d8
  97:	88 04                	mov    BYTE PTR [si],al
  99:	46                   	inc    si
  9a:	c6 04 3a             	mov    BYTE PTR [si],0x3a
  9d:	46                   	inc    si
  9e:	c6 04 5c             	mov    BYTE PTR [si],0x5c
  a1:	46                   	inc    si
  a2:	b4 47                	mov    ah,0x47
  a4:	b2 00                	mov    dl,0x0
  a6:	cd 21                	int    0x21
  a8:	8c d8                	mov    ax,ds
  aa:	8e c0                	mov    es,ax
  ac:	bf d8 02             	mov    di,0x2d8
  af:	32 c0                	xor    al,al
  b1:	b9 46 00             	mov    cx,0x46
  b4:	f2 ae                	repnz scas al,BYTE PTR es:[di]
  b6:	4f                   	dec    di
  b7:	80 7d ff 5c          	cmp    BYTE PTR [di-0x1],0x5c
  bb:	74 04                	je     0xc1
  bd:	c6 05 5c             	mov    BYTE PTR [di],0x5c
  c0:	47                   	inc    di
  c1:	be d0 02             	mov    si,0x2d0
  c4:	8b 0e ce 02          	mov    cx,WORD PTR ds:0x2ce
  c8:	f3 a4                	rep movs BYTE PTR es:[di],BYTE PTR ds:[si]
  ca:	ba d8 02             	mov    dx,0x2d8
  cd:	b8 00 3d             	mov    ax,0x3d00
  d0:	cd 21                	int    0x21
  d2:	72 0f                	jb     0xe3
  d4:	a3 9f 03             	mov    ds:0x39f,ax
  d7:	eb 48                	jmp    0x121
  d9:	8c d0                	mov    ax,ss
  db:	8e d8                	mov    ds,ax
  dd:	ba 1e 03             	mov    dx,0x31e
  e0:	e9 3b ff             	jmp    0x1e
  e3:	8b 36 9b 03          	mov    si,WORD PTR ds:0x39b
  e7:	83 fe ff             	cmp    si,0xffff
  ea:	74 ed                	je     0xd9
  ec:	8e 1e 2c 00          	mov    ds,WORD PTR ds:0x2c
  f0:	8b fe                	mov    di,si
  f2:	80 3c 00             	cmp    BYTE PTR [si],0x0
  f5:	74 e2                	je     0xd9
  f7:	ac                   	lods   al,BYTE PTR ds:[si]
  f8:	3c 3b                	cmp    al,0x3b
  fa:	74 04                	je     0x100
  fc:	0a c0                	or     al,al
  fe:	75 f7                	jne    0xf7
 100:	8b ce                	mov    cx,si
 102:	2b cf                	sub    cx,di
 104:	83 f9 01             	cmp    cx,0x1
 107:	74 e7                	je     0xf0
 109:	8b f7                	mov    si,di
 10b:	bf d8 02             	mov    di,0x2d8
 10e:	f3 a4                	rep movs BYTE PTR es:[di],BYTE PTR ds:[si]
 110:	4f                   	dec    di
 111:	8c d0                	mov    ax,ss
 113:	8e d8                	mov    ds,ax
 115:	89 36 9b 03          	mov    WORD PTR ds:0x39b,si
 119:	eb 9c                	jmp    0xb7
 11b:	ba 76 03             	mov    dx,0x376
 11e:	e9 fd fe             	jmp    0x1e
 121:	8e 06 2c 00          	mov    es,WORD PTR ds:0x2c
 125:	8b 3e 9d 03          	mov    di,WORD PTR ds:0x39d
 129:	32 c0                	xor    al,al
 12b:	b9 ff ff             	mov    cx,0xffff
 12e:	f2 ae                	repnz scas al,BYTE PTR es:[di]
 130:	f7 d1                	not    cx
 132:	8b d9                	mov    bx,cx
 134:	8b d1                	mov    dx,cx
 136:	8c d8                	mov    ax,ds
 138:	8e c0                	mov    es,ax
 13a:	be 81 00             	mov    si,0x81
 13d:	26 8a 4c ff          	mov    cl,BYTE PTR es:[si-0x1]
 141:	8a c1                	mov    al,cl
 143:	02 c3                	add    al,bl
 145:	3c 7e                	cmp    al,0x7e
 147:	77 d2                	ja     0x11b
 149:	26 88 44 ff          	mov    BYTE PTR es:[si-0x1],al
 14d:	32 ed                	xor    ch,ch
 14f:	03 f1                	add    si,cx
 151:	8d 38                	lea    di,[bx+si]
 153:	41                   	inc    cx
 154:	fd                   	std
 155:	f3 a4                	rep movs BYTE PTR es:[di],BYTE PTR ds:[si]
 157:	fc                   	cld
 158:	bf 81 00             	mov    di,0x81
 15b:	26 c6 05 20          	mov    BYTE PTR es:[di],0x20
 15f:	47                   	inc    di
 160:	8b 36 9d 03          	mov    si,WORD PTR ds:0x39d
 164:	8e 1e 2c 00          	mov    ds,WORD PTR ds:0x2c
 168:	8b cb                	mov    cx,bx
 16a:	49                   	dec    cx
 16b:	f3 a4                	rep movs BYTE PTR es:[di],BYTE PTR ds:[si]
 16d:	bf d8 02             	mov    di,0x2d8
 170:	32 c0                	xor    al,al
 172:	b9 ff ff             	mov    cx,0xffff
 175:	f2 ae                	repnz scas al,BYTE PTR es:[di]
 177:	f7 d1                	not    cx
 179:	8c d8                	mov    ax,ds
 17b:	8e c0                	mov    es,ax
 17d:	8c d0                	mov    ax,ss
 17f:	8e d8                	mov    ds,ax
 181:	a1 9d 03             	mov    ax,ds:0x39d
 184:	03 c2                	add    ax,dx
 186:	2b d1                	sub    dx,cx
 188:	73 08                	jae    0x192
 18a:	24 0f                	and    al,0xf
 18c:	04 f1                	add    al,0xf1
 18e:	38 c2                	cmp    dl,al
 190:	72 89                	jb     0x11b
 192:	8b 3e 9d 03          	mov    di,WORD PTR ds:0x39d
 196:	be d8 02             	mov    si,0x2d8
 199:	f3 a4                	rep movs BYTE PTR es:[di],BYTE PTR ds:[si]
 19b:	8c d8                	mov    ax,ds
 19d:	8e c0                	mov    es,ax
 19f:	8b 1e 9f 03          	mov    bx,WORD PTR ds:0x39f
 1a3:	be 5c 00             	mov    si,0x5c
 1a6:	c7 04 bc fe          	mov    WORD PTR [si],0xfebc
 1aa:	c7 44 02 ff cd       	mov    WORD PTR [si+0x2],0xcdff
 1af:	c7 44 04 21 b4       	mov    WORD PTR [si+0x4],0xb421
 1b4:	c7 44 06 3e cd       	mov    WORD PTR [si+0x6],0xcd3e
 1b9:	c7 44 08 21 e9       	mov    WORD PTR [si+0x8],0xe921
 1be:	c7 44 0a 98 00       	mov    WORD PTR [si+0xa],0x98
 1c3:	b4 3f                	mov    ah,0x3f
 1c5:	b9 ff ff             	mov    cx,0xffff
 1c8:	ba 00 01             	mov    dx,0x100
 1cb:	1e                   	push   ds
 1cc:	56                   	push   si
 1cd:	cb                   	retf
 1ce:	08 00                	or     BYTE PTR [bx+si],al
 1d0:	77 69                	ja     0x23b
 1d2:	6e                   	outs   dx,BYTE PTR ds:[si]
 1d3:	2e 63 6f 6d          	arpl   WORD PTR cs:[bx+0x6d],bp
 1d7:	00 00                	add    BYTE PTR [bx+si],al
 1d9:	00 00                	add    BYTE PTR [bx+si],al
 1db:	00 00                	add    BYTE PTR [bx+si],al
 1dd:	00 00                	add    BYTE PTR [bx+si],al
 1df:	00 00                	add    BYTE PTR [bx+si],al
 1e1:	00 00                	add    BYTE PTR [bx+si],al
 1e3:	00 00                	add    BYTE PTR [bx+si],al
 1e5:	00 00                	add    BYTE PTR [bx+si],al
 1e7:	00 00                	add    BYTE PTR [bx+si],al
 1e9:	00 00                	add    BYTE PTR [bx+si],al
 1eb:	00 00                	add    BYTE PTR [bx+si],al
 1ed:	00 00                	add    BYTE PTR [bx+si],al
 1ef:	00 00                	add    BYTE PTR [bx+si],al
 1f1:	00 00                	add    BYTE PTR [bx+si],al
 1f3:	00 00                	add    BYTE PTR [bx+si],al
 1f5:	00 00                	add    BYTE PTR [bx+si],al
 1f7:	00 00                	add    BYTE PTR [bx+si],al
 1f9:	00 00                	add    BYTE PTR [bx+si],al
 1fb:	00 00                	add    BYTE PTR [bx+si],al
 1fd:	00 00                	add    BYTE PTR [bx+si],al
 1ff:	00 00                	add    BYTE PTR [bx+si],al
 201:	00 00                	add    BYTE PTR [bx+si],al
 203:	00 00                	add    BYTE PTR [bx+si],al
 205:	00 00                	add    BYTE PTR [bx+si],al
 207:	00 00                	add    BYTE PTR [bx+si],al
 209:	00 00                	add    BYTE PTR [bx+si],al
 20b:	00 00                	add    BYTE PTR [bx+si],al
 20d:	00 00                	add    BYTE PTR [bx+si],al
 20f:	00 00                	add    BYTE PTR [bx+si],al
 211:	00 00                	add    BYTE PTR [bx+si],al
 213:	00 00                	add    BYTE PTR [bx+si],al
 215:	00 00                	add    BYTE PTR [bx+si],al
 217:	00 00                	add    BYTE PTR [bx+si],al
 219:	00 00                	add    BYTE PTR [bx+si],al
 21b:	00 00                	add    BYTE PTR [bx+si],al
 21d:	00 54 68             	add    BYTE PTR [si+0x68],dl
 220:	69 73 20 70 72       	imul   si,WORD PTR [bp+di+0x20],0x7270
 225:	6f                   	outs   dx,WORD PTR ds:[si]
 226:	67 72 61             	addr32 jb 0x28a
 229:	6d                   	ins    WORD PTR es:[di],dx
 22a:	20 72 65             	and    BYTE PTR [bp+si+0x65],dh
 22d:	71 75                	jno    0x2a4
 22f:	69 72 65 73 20       	imul   si,WORD PTR [bp+si+0x65],0x2073
 234:	4d                   	dec    bp
 235:	69 63 72 6f 73       	imul   sp,WORD PTR [bp+di+0x72],0x736f
 23a:	6f                   	outs   dx,WORD PTR ds:[si]
 23b:	66 74 20             	data32 je 0x25e
 23e:	57                   	push   di
 23f:	69 6e 64 6f 77       	imul   bp,WORD PTR [bp+0x64],0x776f
 244:	73 2e                	jae    0x274
 246:	0d 0a 24             	or     ax,0x240a
 249:	59                   	pop    cx
 24a:	6f                   	outs   dx,WORD PTR ds:[si]
 24b:	75 20                	jne    0x26d
 24d:	61                   	popa
 24e:	72 65                	jb     0x2b5
 250:	20 61 6c             	and    BYTE PTR [bx+di+0x6c],ah
 253:	72 65                	jb     0x2ba
 255:	61                   	popa
 256:	64 79 20             	fs jns 0x279
 259:	72 75                	jb     0x2d0
 25b:	6e                   	outs   dx,BYTE PTR ds:[si]
 25c:	6e                   	outs   dx,BYTE PTR ds:[si]
 25d:	69 6e 67 20 4d       	imul   bp,WORD PTR [bp+0x67],0x4d20
 262:	69 63 72 6f 73       	imul   sp,WORD PTR [bp+di+0x72],0x736f
 267:	6f                   	outs   dx,WORD PTR ds:[si]
 268:	66 74 20             	data32 je 0x28b
 26b:	57                   	push   di
 26c:	69 6e 64 6f 77       	imul   bp,WORD PTR [bp+0x64],0x776f
 271:	73 2e                	jae    0x2a1
 273:	0d 0a 24             	or     ax,0x240a
 276:	55                   	push   bp
 277:	6e                   	outs   dx,BYTE PTR ds:[si]
 278:	61                   	popa
 279:	62 6c 65             	bound  bp,DWORD PTR [si+0x65]
 27c:	20 74 6f             	and    BYTE PTR [si+0x6f],dh
 27f:	20 73 74             	and    BYTE PTR [bp+di+0x74],dh
 282:	61                   	popa
 283:	72 74                	jb     0x2f9
 285:	20 4d 69             	and    BYTE PTR [di+0x69],cl
 288:	63 72 6f             	arpl   WORD PTR [bp+si+0x6f],si
 28b:	73 6f                	jae    0x2fc
 28d:	66 74 20             	data32 je 0x2b0
 290:	57                   	push   di
 291:	69 6e 64 6f 77       	imul   bp,WORD PTR [bp+0x64],0x776f
 296:	73 2e                	jae    0x2c6
 298:	0d 0a 24             	or     ax,0x240a
 29b:	ff                   	(bad)
 29c:	ff 00                	inc    WORD PTR [bx+si]
 29e:	00 00                	add    BYTE PTR [bx+si],al
 2a0:	00 00                	add    BYTE PTR [bx+si],al
 2a2:	00 00                	add    BYTE PTR [bx+si],al
 2a4:	00 00                	add    BYTE PTR [bx+si],al
 2a6:	00 00                	add    BYTE PTR [bx+si],al
 2a8:	00 00                	add    BYTE PTR [bx+si],al
 2aa:	00 00                	add    BYTE PTR [bx+si],al
 2ac:	00 00                	add    BYTE PTR [bx+si],al
 2ae:	00 00                	add    BYTE PTR [bx+si],al
 2b0:	00 00                	add    BYTE PTR [bx+si],al
 2b2:	00 00                	add    BYTE PTR [bx+si],al
 2b4:	00 00                	add    BYTE PTR [bx+si],al
 2b6:	00 00                	add    BYTE PTR [bx+si],al
 2b8:	00 00                	add    BYTE PTR [bx+si],al
 2ba:	00 00                	add    BYTE PTR [bx+si],al
 2bc:	00 00                	add    BYTE PTR [bx+si],al
 2be:	00 00                	add    BYTE PTR [bx+si],al
 2c0:	00 00                	add    BYTE PTR [bx+si],al
 2c2:	00 00                	add    BYTE PTR [bx+si],al
 2c4:	00 00                	add    BYTE PTR [bx+si],al
 2c6:	00 00                	add    BYTE PTR [bx+si],al
 2c8:	00 00                	add    BYTE PTR [bx+si],al
 2ca:	00 00                	add    BYTE PTR [bx+si],al
 2cc:	00 00                	add    BYTE PTR [bx+si],al
 2ce:	00 00                	add    BYTE PTR [bx+si],al
 2d0:	00 00                	add    BYTE PTR [bx+si],al
 2d2:	00 00                	add    BYTE PTR [bx+si],al
 2d4:	00 00                	add    BYTE PTR [bx+si],al
 2d6:	00 00                	add    BYTE PTR [bx+si],al
 2d8:	00 00                	add    BYTE PTR [bx+si],al
 2da:	00 00                	add    BYTE PTR [bx+si],al
 2dc:	00 00                	add    BYTE PTR [bx+si],al
 2de:	00 00                	add    BYTE PTR [bx+si],al
 2e0:	00 00                	add    BYTE PTR [bx+si],al
 2e2:	00 00                	add    BYTE PTR [bx+si],al
 2e4:	00 00                	add    BYTE PTR [bx+si],al
 2e6:	00 00                	add    BYTE PTR [bx+si],al
 2e8:	00 00                	add    BYTE PTR [bx+si],al
 2ea:	00 00                	add    BYTE PTR [bx+si],al
 2ec:	00 00                	add    BYTE PTR [bx+si],al
 2ee:	00 00                	add    BYTE PTR [bx+si],al
 2f0:	00 00                	add    BYTE PTR [bx+si],al
 2f2:	00 00                	add    BYTE PTR [bx+si],al
 2f4:	00 00                	add    BYTE PTR [bx+si],al
 2f6:	00 00                	add    BYTE PTR [bx+si],al
 2f8:	00 00                	add    BYTE PTR [bx+si],al
 2fa:	00 00                	add    BYTE PTR [bx+si],al
 2fc:	00 00                	add    BYTE PTR [bx+si],al
 2fe:	00 00                	add    BYTE PTR [bx+si],al
 300:	00 00                	add    BYTE PTR [bx+si],al
 302:	00 00                	add    BYTE PTR [bx+si],al
 304:	00 00                	add    BYTE PTR [bx+si],al
 306:	00 00                	add    BYTE PTR [bx+si],al
 308:	00 00                	add    BYTE PTR [bx+si],al
 30a:	00 00                	add    BYTE PTR [bx+si],al
 30c:	00 00                	add    BYTE PTR [bx+si],al
 30e:	00 00                	add    BYTE PTR [bx+si],al
 310:	00 00                	add    BYTE PTR [bx+si],al
 312:	00 00                	add    BYTE PTR [bx+si],al
 314:	00 00                	add    BYTE PTR [bx+si],al
 316:	00 00                	add    BYTE PTR [bx+si],al
 318:	00 00                	add    BYTE PTR [bx+si],al
 31a:	00 00                	add    BYTE PTR [bx+si],al
 31c:	00 00                	add    BYTE PTR [bx+si],al
 31e:	00 00                	add    BYTE PTR [bx+si],al
 320:	00 00                	add    BYTE PTR [bx+si],al
 322:	00 00                	add    BYTE PTR [bx+si],al
 324:	00 00                	add    BYTE PTR [bx+si],al
 326:	00 00                	add    BYTE PTR [bx+si],al
 328:	00 00                	add    BYTE PTR [bx+si],al
 32a:	00 00                	add    BYTE PTR [bx+si],al
 32c:	00 00                	add    BYTE PTR [bx+si],al
 32e:	00 00                	add    BYTE PTR [bx+si],al
 330:	00 00                	add    BYTE PTR [bx+si],al
 332:	00 00                	add    BYTE PTR [bx+si],al
 334:	00 00                	add    BYTE PTR [bx+si],al
 336:	00 00                	add    BYTE PTR [bx+si],al
 338:	00 00                	add    BYTE PTR [bx+si],al
 33a:	00 00                	add    BYTE PTR [bx+si],al
 33c:	00 00                	add    BYTE PTR [bx+si],al
 33e:	00 00                	add    BYTE PTR [bx+si],al
 340:	00 00                	add    BYTE PTR [bx+si],al
 342:	00 00                	add    BYTE PTR [bx+si],al
 344:	00 00                	add    BYTE PTR [bx+si],al
 346:	00 00                	add    BYTE PTR [bx+si],al
 348:	00 00                	add    BYTE PTR [bx+si],al
 34a:	00 00                	add    BYTE PTR [bx+si],al
 34c:	00 00                	add    BYTE PTR [bx+si],al
 34e:	00 00                	add    BYTE PTR [bx+si],al
 350:	00 00                	add    BYTE PTR [bx+si],al
 352:	00 00                	add    BYTE PTR [bx+si],al
 354:	00 00                	add    BYTE PTR [bx+si],al
 356:	00 00                	add    BYTE PTR [bx+si],al
 358:	00 00                	add    BYTE PTR [bx+si],al
 35a:	00 00                	add    BYTE PTR [bx+si],al
 35c:	00 00                	add    BYTE PTR [bx+si],al
 35e:	00 00                	add    BYTE PTR [bx+si],al
 360:	00 00                	add    BYTE PTR [bx+si],al
 362:	00 00                	add    BYTE PTR [bx+si],al
 364:	00 00                	add    BYTE PTR [bx+si],al
 366:	00 00                	add    BYTE PTR [bx+si],al
 368:	00 00                	add    BYTE PTR [bx+si],al
 36a:	00 00                	add    BYTE PTR [bx+si],al
 36c:	00 00                	add    BYTE PTR [bx+si],al
 36e:	00 00                	add    BYTE PTR [bx+si],al
 370:	00 00                	add    BYTE PTR [bx+si],al
 372:	00 00                	add    BYTE PTR [bx+si],al
 374:	00 00                	add    BYTE PTR [bx+si],al
 376:	00 00                	add    BYTE PTR [bx+si],al
 378:	00 00                	add    BYTE PTR [bx+si],al
 37a:	00 00                	add    BYTE PTR [bx+si],al
 37c:	00 00                	add    BYTE PTR [bx+si],al
 37e:	00 00                	add    BYTE PTR [bx+si],al
 380:	00 00                	add    BYTE PTR [bx+si],al
 382:	00 00                	add    BYTE PTR [bx+si],al
 384:	00 00                	add    BYTE PTR [bx+si],al
 386:	00 00                	add    BYTE PTR [bx+si],al
 388:	00 00                	add    BYTE PTR [bx+si],al
 38a:	00 00                	add    BYTE PTR [bx+si],al
 38c:	00 00                	add    BYTE PTR [bx+si],al
 38e:	00 00                	add    BYTE PTR [bx+si],al
 390:	00 00                	add    BYTE PTR [bx+si],al
 392:	00 00                	add    BYTE PTR [bx+si],al
 394:	00 00                	add    BYTE PTR [bx+si],al
 396:	00 00                	add    BYTE PTR [bx+si],al
 398:	00 00                	add    BYTE PTR [bx+si],al
 39a:	00 00                	add    BYTE PTR [bx+si],al
 39c:	00 00                	add    BYTE PTR [bx+si],al
 39e:	00 00                	add    BYTE PTR [bx+si],al
 3a0:	00 00                	add    BYTE PTR [bx+si],al
 3a2:	00 00                	add    BYTE PTR [bx+si],al
 3a4:	00 00                	add    BYTE PTR [bx+si],al
 3a6:	00 00                	add    BYTE PTR [bx+si],al
 3a8:	00 00                	add    BYTE PTR [bx+si],al
 3aa:	00 00                	add    BYTE PTR [bx+si],al
 3ac:	00 00                	add    BYTE PTR [bx+si],al
 3ae:	00 00                	add    BYTE PTR [bx+si],al
 3b0:	00 00                	add    BYTE PTR [bx+si],al
 3b2:	00 00                	add    BYTE PTR [bx+si],al
 3b4:	00 00                	add    BYTE PTR [bx+si],al
 3b6:	00 00                	add    BYTE PTR [bx+si],al
 3b8:	00 00                	add    BYTE PTR [bx+si],al
 3ba:	00 00                	add    BYTE PTR [bx+si],al
 3bc:	00 00                	add    BYTE PTR [bx+si],al
 3be:	00 00                	add    BYTE PTR [bx+si],al
 3c0:	00 00                	add    BYTE PTR [bx+si],al
 3c2:	00 00                	add    BYTE PTR [bx+si],al
 3c4:	00 00                	add    BYTE PTR [bx+si],al
 3c6:	00 00                	add    BYTE PTR [bx+si],al
 3c8:	00 00                	add    BYTE PTR [bx+si],al
 3ca:	00 00                	add    BYTE PTR [bx+si],al
 3cc:	00 00                	add    BYTE PTR [bx+si],al
 3ce:	00 00                	add    BYTE PTR [bx+si],al
 3d0:	00 00                	add    BYTE PTR [bx+si],al
 3d2:	00 00                	add    BYTE PTR [bx+si],al
 3d4:	00 00                	add    BYTE PTR [bx+si],al
 3d6:	00 00                	add    BYTE PTR [bx+si],al
 3d8:	00 00                	add    BYTE PTR [bx+si],al
 3da:	00 00                	add    BYTE PTR [bx+si],al
 3dc:	00 00                	add    BYTE PTR [bx+si],al
 3de:	00 00                	add    BYTE PTR [bx+si],al
 3e0:	00 00                	add    BYTE PTR [bx+si],al
 3e2:	00 00                	add    BYTE PTR [bx+si],al
 3e4:	00 00                	add    BYTE PTR [bx+si],al
 3e6:	00 00                	add    BYTE PTR [bx+si],al
 3e8:	00 00                	add    BYTE PTR [bx+si],al
 3ea:	00 00                	add    BYTE PTR [bx+si],al
 3ec:	00 00                	add    BYTE PTR [bx+si],al
 3ee:	00 00                	add    BYTE PTR [bx+si],al
 3f0:	00 00                	add    BYTE PTR [bx+si],al
 3f2:	00 00                	add    BYTE PTR [bx+si],al
 3f4:	00 00                	add    BYTE PTR [bx+si],al
 3f6:	00 00                	add    BYTE PTR [bx+si],al
 3f8:	00 00                	add    BYTE PTR [bx+si],al
 3fa:	00 00                	add    BYTE PTR [bx+si],al
 3fc:	00 00                	add    BYTE PTR [bx+si],al
 3fe:	00 00                	add    BYTE PTR [bx+si],al

; ===== WINDOWS NE HEADER SUMMARY =====
; NE entry CS:IP=0001:0010; segment count=13; segment-table offset=0x40; sector shift=8.

; ===== NE CODE SEGMENT 01 [NE ENTRY] =====
; File offset 0x800; length 0x19; flags 0x1D50; allocation 0x19; segment-relative entry offset 0x10 if this is the entry segment.
Disassembly of section .data:

00000000 <.data>:
   0:	00 00                	add    BYTE PTR [bx+si],al
   2:	00 00                	add    BYTE PTR [bx+si],al
   4:	00 00                	add    BYTE PTR [bx+si],al
   6:	00 00                	add    BYTE PTR [bx+si],al
   8:	00 00                	add    BYTE PTR [bx+si],al
   a:	00 00                	add    BYTE PTR [bx+si],al
   c:	00 00                	add    BYTE PTR [bx+si],al
   e:	00 00                	add    BYTE PTR [bx+si],al
  10:	9a ff ff 00 00       	call   0x0:0xffff
  15:	01 00                	add    WORD PTR [bx+si],ax
  17:	ff                   	(bad)
  18:	ff                   	.byte 0xff
; NE segment 02: DATA, file sector=0x0, file offset=0x0, length=0x10000, flags=0x0C11, alloc=0x2 (not decoded).

; ===== NE CODE SEGMENT 03 =====
; File offset 0x4A00; length 0x1098; flags 0x1D10; allocation 0x1098; segment-relative entry offset 0x10 if this is the entry segment.
Disassembly of section .data:

00000000 <.data>:
       0:	00 00                	add    BYTE PTR [bx+si],al
       2:	19 00                	sbb    WORD PTR [bx+si],ax
       4:	00 00                	add    BYTE PTR [bx+si],al
       6:	00 00                	add    BYTE PTR [bx+si],al
       8:	16                   	push   ss
       9:	00 00                	add    BYTE PTR [bx+si],al
       b:	00 01                	add    BYTE PTR [bx+di],al
       d:	00 00                	add    BYTE PTR [bx+si],al
       f:	00 00                	add    BYTE PTR [bx+si],al
      11:	00 66 01             	add    BYTE PTR [bp+0x1],ah
      14:	7f 1c                	jg     0x32
      16:	18 00                	sbb    BYTE PTR [bx+si],al
      18:	02 01                	add    al,BYTE PTR [bx+di]
      1a:	ef                   	out    dx,ax
      1b:	25 12 00             	and    ax,0x12
      1e:	80 10 00             	adc    BYTE PTR [bx+si],0x0
      21:	00 00                	add    BYTE PTR [bx+si],al
      23:	00 00                	add    BYTE PTR [bx+si],al
      25:	00 88 00 ff          	add    BYTE PTR [bx+si-0x100],cl
      29:	ff                   	(bad)
      2a:	ba 06 0f             	mov    dx,0xf06
      2d:	26 6c                	es ins BYTE PTR es:[di],dx
      2f:	00 08                	add    BYTE PTR [bx+si],cl
      31:	00 a7 24 02          	add    BYTE PTR [bx+0x224],ah
      35:	00 ff                	add    bh,bh
      37:	ff                   	(bad)
      38:	ff                   	(bad)
      39:	ff                   	(bad)
      3a:	ff                   	(bad)
      3b:	ff                   	(bad)
      3c:	ff                   	(bad)
      3d:	ff 00                	inc    WORD PTR [bx+si]
      3f:	00 04                	add    BYTE PTR [si],al
      41:	00 00                	add    BYTE PTR [bx+si],al
      43:	01 ff                	add    di,di
      45:	ff                   	(bad)
      46:	ff                   	(bad)
      47:	ff 16 00 00          	call   WORD PTR ds:0x0
      4b:	00 5a 00             	add    BYTE PTR [bp+si+0x0],bl
      4e:	00 00                	add    BYTE PTR [bx+si],al
      50:	00 00                	add    BYTE PTR [bx+si],al
      52:	52                   	push   dx
      53:	01 8f 25 16          	add    WORD PTR [bx+0x1625],cx
      57:	00 74 00             	add    BYTE PTR [si+0x0],dh
      5a:	5f                   	pop    di
      5b:	1f                   	pop    ds
      5c:	08 00                	or     BYTE PTR [bx+si],al
      5e:	80 10 40             	adc    BYTE PTR [bx+si],0x40
      61:	00 03                	add    BYTE PTR [bp+di],al
      63:	00 00                	add    BYTE PTR [bx+si],al
      65:	00 70 01             	add    BYTE PTR [bx+si+0x1],dh
      68:	00 00                	add    BYTE PTR [bx+si],al
      6a:	79 03                	jns    0x6f
      6c:	3f                   	aas
      6d:	27                   	daa
      6e:	38 00                	cmp    BYTE PTR [bx+si],al
      70:	00 00                	add    BYTE PTR [bx+si],al
      72:	fd                   	std
      73:	ff                   	(bad)
      74:	fe 0f                	dec    BYTE PTR [bx]
      76:	ff                   	(bad)
      77:	ff                   	(bad)
      78:	ff                   	(bad)
      79:	ff                   	(bad)
      7a:	ff                   	(bad)
      7b:	ff                   	(bad)
      7c:	ff                   	(bad)
      7d:	ff 07                	inc    WORD PTR [bx]
      7f:	00 00                	add    BYTE PTR [bx+si],al
      81:	00 00                	add    BYTE PTR [bx+si],al
      83:	01 ff                	add    di,di
      85:	ff                   	(bad)
      86:	ff                   	(bad)
      87:	ff 16 00 00          	call   WORD PTR ds:0x0
      8b:	00 05                	add    BYTE PTR [di],al
      8d:	00 00                	add    BYTE PTR [bx+si],al
      8f:	00 00                	add    BYTE PTR [bx+si],al
      91:	00 2a                	add    BYTE PTR [bp+si],ch
      93:	00 a7 28 04          	add    BYTE PTR [bx+0x428],ah
      97:	00 06 00 ff          	add    BYTE PTR ds:0xff00,al
      9b:	1c 02                	sbb    al,0x2
      9d:	00 80 10 00          	add    BYTE PTR [bx+si+0x10],al
      a1:	00 00                	add    BYTE PTR [bx+si],al
      a3:	00 00                	add    BYTE PTR [bx+si],al
      a5:	00 48 00             	add    BYTE PTR [bx+si+0x0],cl
      a8:	00 00                	add    BYTE PTR [bx+si],al
      aa:	5d                   	pop    bp
      ab:	01 a7 1a 16          	add    WORD PTR [bx+0x161a],sp
      af:	00 00                	add    BYTE PTR [bx+si],al
      b1:	00 fd                	add    ch,bh
      b3:	ff                   	(bad)
      b4:	fe 0f                	dec    BYTE PTR [bx]
      b6:	ff                   	(bad)
      b7:	ff                   	(bad)
      b8:	ff                   	(bad)
      b9:	ff                   	(bad)
      ba:	ff                   	(bad)
      bb:	ff                   	(bad)
      bc:	ff                   	(bad)
      bd:	ff 00                	inc    WORD PTR [bx+si]
      bf:	00 00                	add    BYTE PTR [bx+si],al
      c1:	00 00                	add    BYTE PTR [bx+si],al
      c3:	01 ff                	add    di,di
      c5:	ff                   	(bad)
      c6:	ff                   	(bad)
      c7:	ff 46 00             	inc    WORD PTR [bp+0x0]
      ca:	00 00                	add    BYTE PTR [bx+si],al
      cc:	6f                   	outs   dx,WORD PTR ds:[si]
      cd:	00 00                	add    BYTE PTR [bx+si],al
      cf:	00 08                	add    BYTE PTR [bx+si],cl
      d1:	00 04                	add    BYTE PTR [si],al
      d3:	00 01                	add    BYTE PTR [bx+di],al
      d5:	00 34                	add    BYTE PTR [si],dh
      d7:	04 00                	add    al,0x0
      d9:	00 70 00             	add    BYTE PTR [bx+si+0x0],dh
      dc:	48                   	dec    ax
      dd:	00 c9                	add    cl,cl
      df:	00 00                	add    BYTE PTR [bx+si],al
      e1:	00 00                	add    BYTE PTR [bx+si],al
      e3:	01 6e 02             	add    WORD PTR [bp+0x2],bp
      e6:	ff                   	(bad)
      e7:	ff                   	(bad)
      e8:	ff                   	(bad)
      e9:	ff                   	(bad)
      ea:	ff                   	(bad)
      eb:	ff 74 02             	push   WORD PTR [si+0x2]
      ee:	26 01 fe             	es add si,di
      f1:	0f ff ff             	ud0    di,di
      f4:	ff                   	(bad)
      f5:	ff                   	(bad)
      f6:	ff                   	(bad)
      f7:	ff                   	(bad)
      f8:	ff                   	(bad)
      f9:	ff 1d                	call   DWORD PTR [di]
      fb:	00 00                	add    BYTE PTR [bx+si],al
      fd:	00 00                	add    BYTE PTR [bx+si],al
      ff:	00 16 00 00          	add    BYTE PTR ds:0x0,dl
     103:	00 7d 00             	add    BYTE PTR [di+0x0],bh
     106:	00 00                	add    BYTE PTR [bx+si],al
     108:	00 00                	add    BYTE PTR [bx+si],al
     10a:	01 00                	add    WORD PTR [bx+si],ax
     10c:	01 00                	add    WORD PTR [bx+si],ax
     10e:	34 04                	xor    al,0x4
     110:	00 00                	add    BYTE PTR [bx+si],al
     112:	ce                   	into
     113:	00 48 00             	add    BYTE PTR [bx+si+0x0],cl
     116:	01 01                	add    WORD PTR [bx+di],ax
     118:	74 02                	je     0x11c
     11a:	38 01                	cmp    BYTE PTR [bx+di],al
     11c:	84 03                	test   BYTE PTR [bp+di],al
     11e:	ff                   	(bad)
     11f:	ff                   	(bad)
     120:	ff                   	(bad)
     121:	ff                   	(bad)
     122:	ff                   	(bad)
     123:	ff 8a 03 5e          	dec    WORD PTR [bp+si+0x5e03]
     127:	01 fe                	add    si,di
     129:	0f 7e 03             	movd   DWORD PTR [bp+di],mm0
     12c:	ff                   	(bad)
     12d:	ff                   	(bad)
     12e:	ff                   	(bad)
     12f:	ff                   	(bad)
     130:	ff                   	(bad)
     131:	ff 0e 00 74          	dec    WORD PTR ds:0x7400
     135:	02 00                	add    al,BYTE PTR [bx+si]
     137:	00 26 00 00          	add    BYTE PTR ds:0x0,ah
     13b:	00 8a 00 00          	add    BYTE PTR [bp+si+0x0],cl
     13f:	00 08                	add    BYTE PTR [bx+si],cl
     141:	00 03                	add    BYTE PTR [bp+di],al
     143:	00 01                	add    BYTE PTR [bx+di],al
     145:	00 34                	add    BYTE PTR [si],dh
     147:	00 00                	add    BYTE PTR [bx+si],al
     149:	00 fe                	add    dh,bh
     14b:	00 48 00             	add    BYTE PTR [bx+si+0x0],cl
     14e:	39 01                	cmp    WORD PTR [bx+di],ax
     150:	8a 03                	mov    al,BYTE PTR [bp+di]
     152:	f8                   	clc
     153:	04 04                	add    al,0x4
     155:	07                   	pop    es
     156:	ff                   	(bad)
     157:	ff                   	(bad)
     158:	ff                   	(bad)
     159:	ff                   	(bad)
     15a:	ff                   	(bad)
     15b:	ff 0c                	dec    WORD PTR [si]
     15d:	07                   	pop    es
     15e:	ff                   	(bad)
     15f:	ff                   	(bad)
     160:	fe 0f                	dec    BYTE PTR [bx]
     162:	20 04                	and    BYTE PTR [si],al
     164:	ff                   	(bad)
     165:	ff                   	(bad)
     166:	ff                   	(bad)
     167:	ff                   	(bad)
     168:	ff                   	(bad)
     169:	ff 4a 00             	dec    WORD PTR [bp+si+0x0]
     16c:	8a 03                	mov    al,BYTE PTR [bp+di]
     16e:	00 00                	add    BYTE PTR [bx+si],al
     170:	16                   	push   ss
     171:	00 00                	add    BYTE PTR [bx+si],al
     173:	00 92 00 00          	add    BYTE PTR [bp+si+0x0],dl
     177:	00 00                	add    BYTE PTR [bx+si],al
     179:	00 fa                	add    dl,bh
     17b:	07                   	pop    es
     17c:	af                   	scas   ax,WORD PTR es:[di]
     17d:	26 80 00 c2          	add    BYTE PTR es:[bx+si],0xc2
     181:	02 1f                	add    bl,BYTE PTR [bx]
     183:	1a 2e 00 80          	sbb    ch,BYTE PTR ds:0x8000
     187:	b0 40                	mov    al,0x40
     189:	00 13                	add    BYTE PTR [bp+di],dl
     18b:	00 00                	add    BYTE PTR [bx+si],al
     18d:	00 20                	add    BYTE PTR [bx+si],ah
     18f:	09 00                	or     WORD PTR [bx+si],ax
     191:	00 c3                	add    bl,al
     193:	0b 27                	or     sp,WORD PTR [bx]
     195:	25 be 00             	and    ax,0xbe
     198:	00 00                	add    BYTE PTR [bx+si],al
     19a:	fd                   	std
     19b:	ff                   	(bad)
     19c:	fe 0f                	dec    BYTE PTR [bx]
     19e:	ff                   	(bad)
     19f:	ff 04                	inc    WORD PTR [si]
     1a1:	00 d0                	add    al,dl
     1a3:	02 ff                	add    bh,bh
     1a5:	ff 23                	jmp    WORD PTR [bp+di]
     1a7:	00 00                	add    BYTE PTR [bx+si],al
     1a9:	00 00                	add    BYTE PTR [bx+si],al
     1ab:	01 ff                	add    di,di
     1ad:	ff                   	(bad)
     1ae:	ff                   	(bad)
     1af:	ff 16 00 00          	call   WORD PTR ds:0x0
     1b3:	00 b6 00 00          	add    BYTE PTR [bp+0x0],dh
     1b7:	00 00                	add    BYTE PTR [bx+si],al
     1b9:	00 00                	add    BYTE PTR [bx+si],al
     1bb:	00 02                	add    BYTE PTR [bp+si],al
     1bd:	01 0c                	add    WORD PTR [si],cx
     1bf:	00 00                	add    BYTE PTR [bx+si],al
     1c1:	00 ff                	add    bh,bh
     1c3:	ff 70 01             	push   WORD PTR [bx+si+0x1]
     1c6:	70 01                	jo     0x1c9
     1c8:	38 00                	cmp    BYTE PTR [bx+si],al
     1ca:	08 08                	or     BYTE PTR [bx+si],cl
     1cc:	ff                   	(bad)
     1cd:	ff                   	(bad)
     1ce:	ff                   	(bad)
     1cf:	ff                   	(bad)
     1d0:	ff                   	(bad)
     1d1:	ff                   	(bad)
     1d2:	ff                   	(bad)
     1d3:	ff 00                	inc    WORD PTR [bx+si]
     1d5:	00 ff                	add    bh,bh
     1d7:	ff d5                	call   bp
     1d9:	00 00                	add    BYTE PTR [bx+si],al
     1db:	00 00                	add    BYTE PTR [bx+si],al
     1dd:	00 1f                	add    BYTE PTR [bx],bl
     1df:	01 00                	add    WORD PTR [bx+si],ax
     1e1:	00 00                	add    BYTE PTR [bx+si],al
     1e3:	00 00                	add    BYTE PTR [bx+si],al
     1e5:	00 00                	add    BYTE PTR [bx+si],al
     1e7:	01 16 00 00          	add    WORD PTR ds:0x0,dx
     1eb:	00 cd                	add    ch,cl
     1ed:	00 00                	add    BYTE PTR [bx+si],al
     1ef:	00 00                	add    BYTE PTR [bx+si],al
     1f1:	00 00                	add    BYTE PTR [bx+si],al
     1f3:	00 02                	add    BYTE PTR [bp+si],al
     1f5:	01 0c                	add    WORD PTR [si],cx
     1f7:	00 00                	add    BYTE PTR [bx+si],al
     1f9:	00 ff                	add    bh,bh
     1fb:	ff 70 01             	push   WORD PTR [bx+si+0x1]
     1fe:	70 01                	jo     0x201
     200:	5c                   	pop    sp
     201:	00 58 02             	add    BYTE PTR [bx+si+0x2],bl
     204:	ff                   	(bad)
     205:	ff                   	(bad)
     206:	ff                   	(bad)
     207:	ff                   	(bad)
     208:	ff                   	(bad)
     209:	ff                   	(bad)
     20a:	ff                   	(bad)
     20b:	ff 00                	inc    WORD PTR [bx+si]
     20d:	00 ff                	add    bh,bh
     20f:	ff d5                	call   bp
     211:	00 00                	add    BYTE PTR [bx+si],al
     213:	00 00                	add    BYTE PTR [bx+si],al
     215:	00 fb                	add    bl,bh
     217:	00 00                	add    BYTE PTR [bx+si],al
     219:	00 00                	add    BYTE PTR [bx+si],al
     21b:	00 00                	add    BYTE PTR [bx+si],al
     21d:	00 00                	add    BYTE PTR [bx+si],al
     21f:	01 16 00 00          	add    WORD PTR ds:0x0,dx
     223:	00 e3                	add    bl,ah
     225:	00 00                	add    BYTE PTR [bx+si],al
     227:	00 00                	add    BYTE PTR [bx+si],al
     229:	00 00                	add    BYTE PTR [bx+si],al
     22b:	00 02                	add    BYTE PTR [bp+si],al
     22d:	01 0c                	add    WORD PTR [si],cx
     22f:	00 00                	add    BYTE PTR [bx+si],al
     231:	00 ff                	add    bh,bh
     233:	ff 70 01             	push   WORD PTR [bx+si+0x1]
     236:	70 01                	jo     0x239
     238:	80 00 30             	add    BYTE PTR [bx+si],0x30
     23b:	05 ff ff             	add    ax,0xffff
     23e:	ff                   	(bad)
     23f:	ff                   	(bad)
     240:	ff                   	(bad)
     241:	ff                   	(bad)
     242:	ff                   	(bad)
     243:	ff 00                	inc    WORD PTR [bx+si]
     245:	00 ff                	add    bh,bh
     247:	ff 77 00             	push   WORD PTR [bx+0x0]
     24a:	00 00                	add    BYTE PTR [bx+si],al
     24c:	00 00                	add    BYTE PTR [bx+si],al
     24e:	7f 00                	jg     0x250
     250:	00 00                	add    BYTE PTR [bx+si],al
     252:	00 00                	add    BYTE PTR [bx+si],al
     254:	00 00                	add    BYTE PTR [bx+si],al
     256:	00 01                	add    BYTE PTR [bx+di],al
     258:	16                   	push   ss
     259:	00 00                	add    BYTE PTR [bx+si],al
     25b:	00 ed                	add    ch,ch
     25d:	00 00                	add    BYTE PTR [bx+si],al
     25f:	00 00                	add    BYTE PTR [bx+si],al
     261:	00 00                	add    BYTE PTR [bx+si],al
     263:	00 02                	add    BYTE PTR [bp+si],al
     265:	02 0c                	add    cl,BYTE PTR [si]
     267:	00 00                	add    BYTE PTR [bx+si],al
     269:	00 ff                	add    bh,bh
     26b:	ff 70 01             	push   WORD PTR [bx+si+0x1]
     26e:	70 01                	jo     0x271
     270:	d8 00                	fadd   DWORD PTR [bx+si]
     272:	d0 07                	rol    BYTE PTR [bx],1
     274:	ff                   	(bad)
     275:	ff                   	(bad)
     276:	ff                   	(bad)
     277:	ff                   	(bad)
     278:	ff                   	(bad)
     279:	ff                   	(bad)
     27a:	ff                   	(bad)
     27b:	ff 00                	inc    WORD PTR [bx+si]
     27d:	00 ff                	add    bh,bh
     27f:	ff d5                	call   bp
     281:	00 00                	add    BYTE PTR [bx+si],al
     283:	00 00                	add    BYTE PTR [bx+si],al
     285:	00 11                	add    BYTE PTR [bx+di],dl
     287:	01 00                	add    WORD PTR [bx+si],ax
     289:	00 00                	add    BYTE PTR [bx+si],al
     28b:	00 00                	add    BYTE PTR [bx+si],al
     28d:	00 00                	add    BYTE PTR [bx+si],al
     28f:	01 16 00 00          	add    WORD PTR ds:0x0,dx
     293:	00 fb                	add    bl,bh
     295:	00 00                	add    BYTE PTR [bx+si],al
     297:	00 00                	add    BYTE PTR [bx+si],al
     299:	00 00                	add    BYTE PTR [bx+si],al
     29b:	00 02                	add    BYTE PTR [bp+si],al
     29d:	02 0c                	add    cl,BYTE PTR [si]
     29f:	00 00                	add    BYTE PTR [bx+si],al
     2a1:	00 ff                	add    bh,bh
     2a3:	ff 70 01             	push   WORD PTR [bx+si+0x1]
     2a6:	70 01                	jo     0x2a9
     2a8:	ec                   	in     al,dx
     2a9:	00 b8 06 ff          	add    BYTE PTR [bx+si-0xfa],bh
     2ad:	ff                   	(bad)
     2ae:	ff                   	(bad)
     2af:	ff                   	(bad)
     2b0:	ff                   	(bad)
     2b1:	ff                   	(bad)
     2b2:	ff                   	(bad)
     2b3:	ff 00                	inc    WORD PTR [bx+si]
     2b5:	00 ff                	add    bh,bh
     2b7:	ff 5a 00             	call   DWORD PTR [bp+si+0x0]
     2ba:	00 00                	add    BYTE PTR [bx+si],al
     2bc:	00 00                	add    BYTE PTR [bx+si],al
     2be:	89 00                	mov    WORD PTR [bx+si],ax
     2c0:	00 00                	add    BYTE PTR [bx+si],al
     2c2:	00 00                	add    BYTE PTR [bx+si],al
     2c4:	00 00                	add    BYTE PTR [bx+si],al
     2c6:	00 01                	add    BYTE PTR [bx+di],al
     2c8:	16                   	push   ss
     2c9:	00 00                	add    BYTE PTR [bx+si],al
     2cb:	00 0c                	add    BYTE PTR [si],cl
     2cd:	01 00                	add    WORD PTR [bx+si],ax
     2cf:	00 00                	add    BYTE PTR [bx+si],al
     2d1:	00 00                	add    BYTE PTR [bx+si],al
     2d3:	00 02                	add    BYTE PTR [bp+si],al
     2d5:	02 0c                	add    cl,BYTE PTR [si]
     2d7:	00 00                	add    BYTE PTR [bx+si],al
     2d9:	00 ff                	add    bh,bh
     2db:	ff 70 01             	push   WORD PTR [bx+si+0x1]
     2de:	70 01                	jo     0x2e1
     2e0:	06                   	push   es
     2e1:	01 20                	add    WORD PTR [bx+si],sp
     2e3:	02 ff                	add    bh,bh
     2e5:	ff                   	(bad)
     2e6:	ff                   	(bad)
     2e7:	ff                   	(bad)
     2e8:	ff                   	(bad)
     2e9:	ff                   	(bad)
     2ea:	ff                   	(bad)
     2eb:	ff 00                	inc    WORD PTR [bx+si]
     2ed:	00 ff                	add    bh,bh
     2ef:	ff 5a 00             	call   DWORD PTR [bp+si+0x0]
     2f2:	00 00                	add    BYTE PTR [bx+si],al
     2f4:	00 00                	add    BYTE PTR [bx+si],al
     2f6:	6a 00                	push   0x0
     2f8:	00 00                	add    BYTE PTR [bx+si],al
     2fa:	00 00                	add    BYTE PTR [bx+si],al
     2fc:	00 00                	add    BYTE PTR [bx+si],al
     2fe:	00 01                	add    BYTE PTR [bx+di],al
     300:	16                   	push   ss
     301:	00 00                	add    BYTE PTR [bx+si],al
     303:	00 19                	add    BYTE PTR [bx+di],bl
     305:	01 00                	add    WORD PTR [bx+si],ax
     307:	00 00                	add    BYTE PTR [bx+si],al
     309:	00 00                	add    BYTE PTR [bx+si],al
     30b:	00 02                	add    BYTE PTR [bp+si],al
     30d:	01 0c                	add    WORD PTR [si],cx
     30f:	00 00                	add    BYTE PTR [bx+si],al
     311:	00 ff                	add    bh,bh
     313:	ff 70 01             	push   WORD PTR [bx+si+0x1]
     316:	70 01                	jo     0x319
     318:	20 01                	and    BYTE PTR [bx+di],al
     31a:	d8 05                	fadd   DWORD PTR [di]
     31c:	ff                   	(bad)
     31d:	ff                   	(bad)
     31e:	ff                   	(bad)
     31f:	ff                   	(bad)
     320:	ff                   	(bad)
     321:	ff                   	(bad)
     322:	ff                   	(bad)
     323:	ff 00                	inc    WORD PTR [bx+si]
     325:	00 ff                	add    bh,bh
     327:	ff 5a 00             	call   DWORD PTR [bp+si+0x0]
     32a:	00 00                	add    BYTE PTR [bx+si],al
     32c:	00 00                	add    BYTE PTR [bx+si],al
     32e:	4e                   	dec    si
     32f:	01 00                	add    WORD PTR [bx+si],ax
     331:	00 00                	add    BYTE PTR [bx+si],al
     333:	00 00                	add    BYTE PTR [bx+si],al
     335:	00 00                	add    BYTE PTR [bx+si],al
     337:	01 16 00 00          	add    WORD PTR ds:0x0,dx
     33b:	00 24                	add    BYTE PTR [si],ah
     33d:	01 00                	add    WORD PTR [bx+si],ax
     33f:	00 00                	add    BYTE PTR [bx+si],al
     341:	00 00                	add    BYTE PTR [bx+si],al
     343:	00 02                	add    BYTE PTR [bp+si],al
     345:	02 0c                	add    cl,BYTE PTR [si]
     347:	00 00                	add    BYTE PTR [bx+si],al
     349:	00 ff                	add    bh,bh
     34b:	ff 70 01             	push   WORD PTR [bx+si+0x1]
     34e:	70 01                	jo     0x351
     350:	4a                   	dec    dx
     351:	01 e0                	add    ax,sp
     353:	03 ff                	add    di,di
     355:	ff                   	(bad)
     356:	ff                   	(bad)
     357:	ff                   	(bad)
     358:	ff                   	(bad)
     359:	ff                   	(bad)
     35a:	ff                   	(bad)
     35b:	ff 00                	inc    WORD PTR [bx+si]
     35d:	00 ff                	add    bh,bh
     35f:	ff 9a 00 00          	call   DWORD PTR [bp+si+0x0]
     363:	00 00                	add    BYTE PTR [bx+si],al
     365:	00 59 01             	add    BYTE PTR [bx+di+0x1],bl
     368:	00 00                	add    BYTE PTR [bx+si],al
     36a:	00 00                	add    BYTE PTR [bx+si],al
     36c:	00 00                	add    BYTE PTR [bx+si],al
     36e:	00 01                	add    BYTE PTR [bx+di],al
     370:	16                   	push   ss
     371:	00 00                	add    BYTE PTR [bx+si],al
     373:	00 36 01 00          	add    BYTE PTR ds:0x1,dh
     377:	00 00                	add    BYTE PTR [bx+si],al
     379:	00 00                	add    BYTE PTR [bx+si],al
     37b:	00 02                	add    BYTE PTR [bp+si],al
     37d:	02 0c                	add    cl,BYTE PTR [si]
     37f:	00 00                	add    BYTE PTR [bx+si],al
     381:	00 ff                	add    bh,bh
     383:	ff 70 01             	push   WORD PTR [bx+si+0x1]
     386:	70 01                	jo     0x389
     388:	9e                   	sahf
     389:	01 88 04 ff          	add    WORD PTR [bx+si-0xfc],cx
     38d:	ff                   	(bad)
     38e:	ff                   	(bad)
     38f:	ff                   	(bad)
     390:	ff                   	(bad)
     391:	ff                   	(bad)
     392:	ff                   	(bad)
     393:	ff 00                	inc    WORD PTR [bx+si]
     395:	00 ff                	add    bh,bh
     397:	ff 9a 00 00          	call   DWORD PTR [bp+si+0x0]
     39b:	00 00                	add    BYTE PTR [bx+si],al
     39d:	00 bb 00 00          	add    BYTE PTR [bp+di+0x0],bh
     3a1:	00 00                	add    BYTE PTR [bx+si],al
     3a3:	00 00                	add    BYTE PTR [bx+si],al
     3a5:	00 00                	add    BYTE PTR [bx+si],al
     3a7:	01 16 00 00          	add    WORD PTR ds:0x0,dx
     3ab:	00 50 01             	add    BYTE PTR [bx+si+0x1],dl
     3ae:	00 00                	add    BYTE PTR [bx+si],al
     3b0:	00 00                	add    BYTE PTR [bx+si],al
     3b2:	00 00                	add    BYTE PTR [bx+si],al
     3b4:	02 01                	add    al,BYTE PTR [bx+di]
     3b6:	0c 00                	or     al,0x0
     3b8:	00 00                	add    BYTE PTR [bx+si],al
     3ba:	ff                   	(bad)
     3bb:	ff 70 01             	push   WORD PTR [bx+si+0x1]
     3be:	70 01                	jo     0x3c1
     3c0:	c2 01 70             	ret    0x7001
     3c3:	03 ff                	add    di,di
     3c5:	ff                   	(bad)
     3c6:	ff                   	(bad)
     3c7:	ff                   	(bad)
     3c8:	ff                   	(bad)
     3c9:	ff                   	(bad)
     3ca:	ff                   	(bad)
     3cb:	ff 00                	inc    WORD PTR [bx+si]
     3cd:	00 ff                	add    bh,bh
     3cf:	ff 9a 00 00          	call   DWORD PTR [bp+si+0x0]
     3d3:	00 00                	add    BYTE PTR [bx+si],al
     3d5:	00 a5 00 00          	add    BYTE PTR [di+0x0],ah
     3d9:	00 00                	add    BYTE PTR [bx+si],al
     3db:	00 00                	add    BYTE PTR [bx+si],al
     3dd:	00 00                	add    BYTE PTR [bx+si],al
     3df:	01 16 00 00          	add    WORD PTR ds:0x0,dx
     3e3:	00 66 01             	add    BYTE PTR [bp+0x1],ah
     3e6:	00 00                	add    BYTE PTR [bx+si],al
     3e8:	00 00                	add    BYTE PTR [bx+si],al
     3ea:	00 00                	add    BYTE PTR [bx+si],al
     3ec:	02 01                	add    al,BYTE PTR [bx+di]
     3ee:	0c 00                	or     al,0x0
     3f0:	00 00                	add    BYTE PTR [bx+si],al
     3f2:	ff                   	(bad)
     3f3:	ff 70 01             	push   WORD PTR [bx+si+0x1]
     3f6:	70 01                	jo     0x3f9
     3f8:	f6 01 50             	test   BYTE PTR [bx+di],0x50
     3fb:	04 ff                	add    al,0xff
     3fd:	ff                   	(bad)
     3fe:	ff                   	(bad)
     3ff:	ff                   	(bad)
     400:	ff                   	(bad)
     401:	ff                   	(bad)
     402:	ff                   	(bad)
     403:	ff 00                	inc    WORD PTR [bx+si]
     405:	00 ff                	add    bh,bh
     407:	ff 9a 00 00          	call   DWORD PTR [bp+si+0x0]
     40b:	00 00                	add    BYTE PTR [bx+si],al
     40d:	00 6b 01             	add    BYTE PTR [bp+di+0x1],ch
     410:	00 00                	add    BYTE PTR [bx+si],al
     412:	00 00                	add    BYTE PTR [bx+si],al
     414:	00 00                	add    BYTE PTR [bx+si],al
     416:	00 01                	add    BYTE PTR [bx+di],al
     418:	16                   	push   ss
     419:	00 00                	add    BYTE PTR [bx+si],al
     41b:	00 77 01             	add    BYTE PTR [bx+0x1],dh
     41e:	00 00                	add    BYTE PTR [bx+si],al
     420:	00 00                	add    BYTE PTR [bx+si],al
     422:	00 00                	add    BYTE PTR [bx+si],al
     424:	02 02                	add    al,BYTE PTR [bp+si]
     426:	0c 00                	or     al,0x0
     428:	00 00                	add    BYTE PTR [bx+si],al
     42a:	ff                   	(bad)
     42b:	ff 70 01             	push   WORD PTR [bx+si+0x1]
     42e:	70 01                	jo     0x431
     430:	2a 02                	sub    al,BYTE PTR [bp+si]
     432:	c0 04 ff             	rol    BYTE PTR [si],0xff
     435:	ff                   	(bad)
     436:	ff                   	(bad)
     437:	ff                   	(bad)
     438:	ff                   	(bad)
     439:	ff                   	(bad)
     43a:	ff                   	(bad)
     43b:	ff 00                	inc    WORD PTR [bx+si]
     43d:	00 ff                	add    bh,bh
     43f:	ff d5                	call   bp
     441:	00 00                	add    BYTE PTR [bx+si],al
     443:	00 00                	add    BYTE PTR [bx+si],al
     445:	00 36 01 00          	add    BYTE PTR ds:0x1,dh
     449:	00 00                	add    BYTE PTR [bx+si],al
     44b:	00 00                	add    BYTE PTR [bx+si],al
     44d:	00 00                	add    BYTE PTR [bx+si],al
     44f:	01 16 00 00          	add    WORD PTR ds:0x0,dx
     453:	00 83 01 00          	add    BYTE PTR [bp+di+0x1],al
     457:	00 00                	add    BYTE PTR [bx+si],al
     459:	00 00                	add    BYTE PTR [bx+si],al
     45b:	00 02                	add    BYTE PTR [bp+si],al
     45d:	01 0c                	add    WORD PTR [si],cx
     45f:	00 00                	add    BYTE PTR [bx+si],al
     461:	00 ff                	add    bh,bh
     463:	ff 70 01             	push   WORD PTR [bx+si+0x1]
     466:	70 01                	jo     0x469
     468:	56                   	push   si
     469:	02 60 09             	add    ah,BYTE PTR [bx+si+0x9]
     46c:	ff                   	(bad)
     46d:	ff                   	(bad)
     46e:	ff                   	(bad)
     46f:	ff                   	(bad)
     470:	ff                   	(bad)
     471:	ff                   	(bad)
     472:	ff                   	(bad)
     473:	ff 00                	inc    WORD PTR [bx+si]
     475:	00 ff                	add    bh,bh
     477:	ff d5                	call   bp
     479:	00 00                	add    BYTE PTR [bx+si],al
     47b:	00 00                	add    BYTE PTR [bx+si],al
     47d:	00 7c 01             	add    BYTE PTR [si+0x1],bh
     480:	00 00                	add    BYTE PTR [bx+si],al
     482:	00 00                	add    BYTE PTR [bx+si],al
     484:	00 00                	add    BYTE PTR [bx+si],al
     486:	00 01                	add    BYTE PTR [bx+di],al
     488:	16                   	push   ss
     489:	00 00                	add    BYTE PTR [bx+si],al
     48b:	00 a0 01 00          	add    BYTE PTR [bx+si+0x1],ah
     48f:	00 00                	add    BYTE PTR [bx+si],al
     491:	00 00                	add    BYTE PTR [bx+si],al
     493:	00 02                	add    BYTE PTR [bp+si],al
     495:	01 0c                	add    WORD PTR [si],cx
     497:	00 00                	add    BYTE PTR [bx+si],al
     499:	00 ff                	add    bh,bh
     49b:	ff 70 01             	push   WORD PTR [bx+si+0x1]
     49e:	70 01                	jo     0x4a1
     4a0:	8a 02                	mov    al,BYTE PTR [bp+si]
     4a2:	e8 01 ff             	call   0x3a6
     4a5:	ff                   	(bad)
     4a6:	ff                   	(bad)
     4a7:	ff                   	(bad)
     4a8:	ff                   	(bad)
     4a9:	ff                   	(bad)
     4aa:	ff                   	(bad)
     4ab:	ff 00                	inc    WORD PTR [bx+si]
     4ad:	00 ff                	add    bh,bh
     4af:	ff d5                	call   bp
     4b1:	00 00                	add    BYTE PTR [bx+si],al
     4b3:	00 00                	add    BYTE PTR [bx+si],al
     4b5:	00 e0                	add    al,ah
     4b7:	00 00                	add    BYTE PTR [bx+si],al
     4b9:	00 00                	add    BYTE PTR [bx+si],al
     4bb:	00 00                	add    BYTE PTR [bx+si],al
     4bd:	00 00                	add    BYTE PTR [bx+si],al
     4bf:	01 16 00 00          	add    WORD PTR ds:0x0,dx
     4c3:	00 bb 01 00          	add    BYTE PTR [bp+di+0x1],bh
     4c7:	00 00                	add    BYTE PTR [bx+si],al
     4c9:	00 00                	add    BYTE PTR [bx+si],al
     4cb:	00 02                	add    BYTE PTR [bp+si],al
     4cd:	01 0c                	add    WORD PTR [si],cx
     4cf:	00 00                	add    BYTE PTR [bx+si],al
     4d1:	00 ff                	add    bh,bh
     4d3:	ff 70 01             	push   WORD PTR [bx+si+0x1]
     4d6:	70 01                	jo     0x4d9
     4d8:	20 03                	and    BYTE PTR [bp+di],al
     4da:	78 08                	js     0x4e4
     4dc:	ff                   	(bad)
     4dd:	ff                   	(bad)
     4de:	ff                   	(bad)
     4df:	ff                   	(bad)
     4e0:	ff                   	(bad)
     4e1:	ff                   	(bad)
     4e2:	ff                   	(bad)
     4e3:	ff 00                	inc    WORD PTR [bx+si]
     4e5:	00 ff                	add    bh,bh
     4e7:	ff d5                	call   bp
     4e9:	00 00                	add    BYTE PTR [bx+si],al
     4eb:	00 00                	add    BYTE PTR [bx+si],al
     4ed:	00 42 01             	add    BYTE PTR [bp+si+0x1],al
     4f0:	00 00                	add    BYTE PTR [bx+si],al
     4f2:	00 00                	add    BYTE PTR [bx+si],al
     4f4:	00 00                	add    BYTE PTR [bx+si],al
     4f6:	00 01                	add    BYTE PTR [bx+di],al
     4f8:	1c 00                	sbb    al,0x0
     4fa:	00 00                	add    BYTE PTR [bx+si],al
     4fc:	c7 01 00 00          	mov    WORD PTR [bx+di],0x0
     500:	00 00                	add    BYTE PTR [bx+si],al
     502:	01 00                	add    WORD PTR [bx+si],ax
     504:	01 00                	add    WORD PTR [bx+si],ax
     506:	34 04                	xor    al,0x4
     508:	00 00                	add    BYTE PTR [bx+si],al
     50a:	60                   	pusha
     50b:	01 70 01             	add    WORD PTR [bx+si+0x1],si
     50e:	f9                   	stc
     50f:	04 00                	add    al,0x0
     511:	00 c8                	add    al,cl
     513:	02 6a 01             	add    ch,BYTE PTR [bp+si+0x1]
     516:	ff                   	(bad)
     517:	ff                   	(bad)
     518:	ff                   	(bad)
     519:	ff                   	(bad)
     51a:	ff                   	(bad)
     51b:	ff 70 01             	push   WORD PTR [bx+si+0x1]
     51e:	56                   	push   si
     51f:	05 fe 0f             	add    ax,0xffe
     522:	4c                   	dec    sp
     523:	01 ff                	add    di,di
     525:	ff                   	(bad)
     526:	ff                   	(bad)
     527:	ff                   	(bad)
     528:	ff                   	(bad)
     529:	ff 19                	call   DWORD PTR [bx+di]
     52b:	00 00                	add    BYTE PTR [bx+si],al
     52d:	00 00                	add    BYTE PTR [bx+si],al
     52f:	00 16 00 00          	add    BYTE PTR ds:0x0,dl
     533:	00 db                	add    bl,bl
     535:	01 00                	add    WORD PTR [bx+si],ax
     537:	00 00                	add    BYTE PTR [bx+si],al
     539:	00 00                	add    BYTE PTR [bx+si],al
     53b:	00 01                	add    BYTE PTR [bx+di],al
     53d:	00 34                	add    BYTE PTR [si],dh
     53f:	02 00                	add    al,BYTE PTR [bx+si]
     541:	00 ac 01 70          	add    BYTE PTR [si+0x7001],ch
     545:	01 31                	add    WORD PTR [bx+di],si
     547:	05 70 01             	add    ax,0x170
     54a:	68 05 f0             	push   0xf005
     54d:	01 ff                	add    di,di
     54f:	ff                   	(bad)
     550:	ff                   	(bad)
     551:	ff                   	(bad)
     552:	ff                   	(bad)
     553:	ff f6                	push   si
     555:	01 8e 05 fe          	add    WORD PTR [bp-0x1fb],cx
     559:	0f ff ff             	ud0    di,di
     55c:	ff                   	(bad)
     55d:	ff                   	(bad)
     55e:	ff                   	(bad)
     55f:	ff                   	(bad)
     560:	ff                   	(bad)
     561:	ff 0b                	dec    WORD PTR [bp+di]
     563:	00 70 01             	add    BYTE PTR [bx+si+0x1],dh
     566:	00 00                	add    BYTE PTR [bx+si],al
     568:	36 00 16 00 e9       	add    BYTE PTR ss:0xe900,dl
     56d:	01 00                	add    WORD PTR [bx+si],ax
     56f:	00 00                	add    BYTE PTR [bx+si],al
     571:	00 02                	add    BYTE PTR [bp+si],al
     573:	00 01                	add    BYTE PTR [bx+di],al
     575:	00 34                	add    BYTE PTR [si],dh
     577:	04 00                	add    al,0x0
     579:	00 d4                	add    ah,dl
     57b:	01 70 01             	add    WORD PTR [bx+si+0x1],si
     57e:	69 05 f6 01          	imul   ax,WORD PTR [di],0x1f6
     582:	a0 05 d8             	mov    al,ds:0xd805
     585:	03 ff                	add    di,di
     587:	ff                   	(bad)
     588:	ff                   	(bad)
     589:	ff                   	(bad)
     58a:	ff                   	(bad)
     58b:	ff                   	call   (bad)
     58c:	de 03                	fiadd  WORD PTR [bp+di]
     58e:	c6 05 fe             	mov    BYTE PTR [di],0xfe
     591:	0f ff ff             	ud0    di,di
     594:	ff                   	(bad)
     595:	ff                   	(bad)
     596:	ff                   	(bad)
     597:	ff                   	(bad)
     598:	ff                   	(bad)
     599:	ff 26 00 f6          	jmp    WORD PTR ds:0xf600
     59d:	01 00                	add    WORD PTR [bx+si],ax
     59f:	00 ac 00 16          	add    BYTE PTR [si+0x1600],ch
     5a3:	00 fd                	add    ch,bh
     5a5:	01 01                	add    WORD PTR [bx+di],ax
     5a7:	00 00                	add    BYTE PTR [bx+si],al
     5a9:	00 05                	add    BYTE PTR [di],al
     5ab:	00 02                	add    BYTE PTR [bp+si],al
     5ad:	01 34                	add    WORD PTR [si],si
     5af:	08 00                	or     BYTE PTR [bx+si],al
     5b1:	00 66 02             	add    BYTE PTR [bp+0x2],ah
     5b4:	70 01                	jo     0x5b7
     5b6:	a1 05 de             	mov    ax,ds:0xde05
     5b9:	03 10                	add    dx,WORD PTR [bx+si]
     5bb:	06                   	push   es
     5bc:	62 0a                	bound  cx,DWORD PTR [bp+si]
     5be:	ff                   	(bad)
     5bf:	ff                   	(bad)
     5c0:	ff                   	(bad)
     5c1:	ff                   	(bad)
     5c2:	ff                   	(bad)
     5c3:	ff 68 0a             	jmp    DWORD PTR [bx+si+0xa]
     5c6:	36 06                	ss push es
     5c8:	fe 0f                	dec    BYTE PTR [bx]
     5ca:	64 04 ff             	fs add al,0xff
     5cd:	ff                   	(bad)
     5ce:	ff                   	(bad)
     5cf:	ff                   	(bad)
     5d0:	ff                   	(bad)
     5d1:	ff a8 00 de          	jmp    DWORD PTR [bx+si-0x2200]
     5d5:	03 00                	add    ax,WORD PTR [bx+si]
     5d7:	00 1a                	add    BYTE PTR [bp+si],bl
     5d9:	00 00                	add    BYTE PTR [bx+si],al
     5db:	00 09                	add    BYTE PTR [bx+di],cl
     5dd:	02 00                	add    al,BYTE PTR [bx+si]
     5df:	00 00                	add    BYTE PTR [bx+si],al
     5e1:	00 01                	add    BYTE PTR [bx+di],al
     5e3:	00 01                	add    BYTE PTR [bx+di],al
     5e5:	00 34                	add    BYTE PTR [si],dh
     5e7:	02 00                	add    al,BYTE PTR [bx+si]
     5e9:	00 c2                	add    dl,al
     5eb:	07                   	pop    es
     5ec:	70 01                	jo     0x5ef
     5ee:	d9 05                	fld    DWORD PTR [di]
     5f0:	58                   	pop    ax
     5f1:	1d 38 03             	sbb    ax,0x338
     5f4:	de 1d                	ficomp WORD PTR [di]
     5f6:	ff                   	(bad)
     5f7:	ff                   	(bad)
     5f8:	ff                   	(bad)
     5f9:	ff                   	(bad)
     5fa:	ff                   	(bad)
     5fb:	ff e4                	jmp    sp
     5fd:	1d ff ff             	sbb    ax,0xffff
     600:	fe 0f                	dec    BYTE PTR [bx]
     602:	ff                   	(bad)
     603:	ff                   	(bad)
     604:	ff                   	(bad)
     605:	ff                   	(bad)
     606:	ff                   	(bad)
     607:	ff                   	(bad)
     608:	ff                   	(bad)
     609:	ff 1b                	call   DWORD PTR [bp+di]
     60b:	00 58 1d             	add    BYTE PTR [bx+si+0x1d],bl
     60e:	00 00                	add    BYTE PTR [bx+si],al
     610:	1c 00                	sbb    al,0x0
     612:	00 00                	add    BYTE PTR [bx+si],al
     614:	19 02                	sbb    WORD PTR [bp+si],ax
     616:	00 00                	add    BYTE PTR [bx+si],al
     618:	00 00                	add    BYTE PTR [bx+si],al
     61a:	01 00                	add    WORD PTR [bx+si],ax
     61c:	02 01                	add    al,BYTE PTR [bx+di]
     61e:	34 02                	xor    al,0x2
     620:	00 00                	add    BYTE PTR [bx+si],al
     622:	0e                   	push   cs
     623:	04 70                	add    al,0x70
     625:	01 11                	add    WORD PTR [bx+di],dx
     627:	06                   	push   es
     628:	68 0a 48             	push   0x480a
     62b:	06                   	push   es
     62c:	50                   	push   ax
     62d:	0c ff                	or     al,0xff
     62f:	ff                   	(bad)
     630:	ff                   	(bad)
     631:	ff                   	(bad)
     632:	ff                   	(bad)
     633:	ff 56 0c             	call   WORD PTR [bp+0xc]
     636:	6e                   	outs   dx,BYTE PTR ds:[si]
     637:	06                   	push   es
     638:	fe 0f                	dec    BYTE PTR [bx]
     63a:	d2 0b                	ror    BYTE PTR [bp+di],cl
     63c:	ff                   	(bad)
     63d:	ff                   	(bad)
     63e:	ff                   	(bad)
     63f:	ff                   	(bad)
     640:	ff                   	(bad)
     641:	ff 36 00 68          	push   WORD PTR ds:0x6800
     645:	0a 00                	or     al,BYTE PTR [bx+si]
     647:	00 1c                	add    BYTE PTR [si],bl
     649:	00 00                	add    BYTE PTR [bx+si],al
     64b:	00 27                	add    BYTE PTR [bx],ah
     64d:	02 00                	add    al,BYTE PTR [bx+si]
     64f:	00 08                	add    BYTE PTR [bx+si],cl
     651:	00 00                	add    BYTE PTR [bx+si],al
     653:	00 01                	add    BYTE PTR [bx+di],al
     655:	00 34                	add    BYTE PTR [si],dh
     657:	06                   	push   es
     658:	00 00                	add    BYTE PTR [bx+si],al
     65a:	50                   	push   ax
     65b:	04 70                	add    al,0x70
     65d:	01 49 06             	add    WORD PTR [bx+di+0x6],cx
     660:	56                   	push   si
     661:	0c 80                	or     al,0x80
     663:	06                   	push   es
     664:	6e                   	outs   dx,BYTE PTR ds:[si]
     665:	0d ff ff             	or     ax,0xffff
     668:	ff                   	(bad)
     669:	ff                   	(bad)
     66a:	ff                   	(bad)
     66b:	ff 74 0d             	push   WORD PTR [si+0xd]
     66e:	a6                   	cmps   BYTE PTR ds:[si],BYTE PTR es:[di]
     66f:	06                   	push   es
     670:	fe 0f                	dec    BYTE PTR [bx]
     672:	ff                   	(bad)
     673:	ff                   	(bad)
     674:	ff                   	(bad)
     675:	ff                   	(bad)
     676:	ff                   	(bad)
     677:	ff                   	(bad)
     678:	ff                   	(bad)
     679:	ff 2b                	jmp    DWORD PTR [bp+di]
     67b:	00 56 0c             	add    BYTE PTR [bp+0xc],dl
     67e:	00 00                	add    BYTE PTR [bx+si],al
     680:	1c 00                	sbb    al,0x0
     682:	00 00                	add    BYTE PTR [bx+si],al
     684:	3d 02 00             	cmp    ax,0x2
     687:	00 08                	add    BYTE PTR [bx+si],cl
     689:	00 00                	add    BYTE PTR [bx+si],al
     68b:	00 01                	add    BYTE PTR [bx+di],al
     68d:	00 34                	add    BYTE PTR [si],dh
     68f:	08 00                	or     BYTE PTR [bx+si],al
     691:	00 94 04 70          	add    BYTE PTR [si+0x7004],dl
     695:	01 81 06 74          	add    WORD PTR [bx+di+0x7406],ax
     699:	0d 90 02             	or     ax,0x290
     69c:	36 0f ff ff          	ss ud0 di,di
     6a0:	ff                   	(bad)
     6a1:	ff                   	(bad)
     6a2:	ff                   	(bad)
     6a3:	ff                   	(bad)
     6a4:	3c 0f                	cmp    al,0xf
     6a6:	de 06 fe 0f          	fiadd  WORD PTR ds:0xffe
     6aa:	ff                   	(bad)
     6ab:	ff                   	(bad)
     6ac:	ff                   	(bad)
     6ad:	ff                   	(bad)
     6ae:	ff                   	(bad)
     6af:	ff                   	(bad)
     6b0:	ff                   	(bad)
     6b1:	ff 36 00 74          	push   WORD PTR ds:0x7400
     6b5:	0d 00 00             	or     ax,0x0
     6b8:	1a 00                	sbb    al,BYTE PTR [bx+si]
     6ba:	00 00                	add    BYTE PTR [bx+si],al
     6bc:	52                   	push   dx
     6bd:	02 00                	add    al,BYTE PTR [bx+si]
     6bf:	00 00                	add    BYTE PTR [bx+si],al
     6c1:	00 00                	add    BYTE PTR [bx+si],al
     6c3:	00 02                	add    BYTE PTR [bp+si],al
     6c5:	01 34                	add    WORD PTR [si],si
     6c7:	02 00                	add    al,BYTE PTR [bx+si]
     6c9:	00 e2                	add    dl,ah
     6cb:	04 70                	add    al,0x70
     6cd:	01 b9 06 3c          	add    WORD PTR [bx+di+0x3c06],di
     6d1:	0f f0                	(bad)
     6d3:	06                   	push   es
     6d4:	8a 0f                	mov    cl,BYTE PTR [bx]
     6d6:	ff                   	(bad)
     6d7:	ff                   	(bad)
     6d8:	ff                   	(bad)
     6d9:	ff                   	(bad)
     6da:	ff                   	(bad)
     6db:	ff 90 0f 16          	call   WORD PTR [bx+si+0x160f]
     6df:	07                   	pop    es
     6e0:	fe 0f                	dec    BYTE PTR [bx]
     6e2:	ff                   	(bad)
     6e3:	ff                   	(bad)
     6e4:	ff                   	(bad)
     6e5:	ff                   	(bad)
     6e6:	ff                   	(bad)
     6e7:	ff                   	(bad)
     6e8:	ff                   	(bad)
     6e9:	ff 11                	call   WORD PTR [bx+di]
     6eb:	00 3c                	add    BYTE PTR [si],bh
     6ed:	0f 00 00             	sldt   WORD PTR [bx+si]
     6f0:	1a 00                	sbb    al,BYTE PTR [bx+si]
     6f2:	16                   	push   ss
     6f3:	00 60 02             	add    BYTE PTR [bx+si+0x2],ah
     6f6:	00 00                	add    BYTE PTR [bx+si],al
     6f8:	00 00                	add    BYTE PTR [bx+si],al
     6fa:	00 00                	add    BYTE PTR [bx+si],al
     6fc:	02 02                	add    al,BYTE PTR [bp+si]
     6fe:	34 02                	xor    al,0x2
     700:	00 00                	add    BYTE PTR [bx+si],al
     702:	10 05                	adc    BYTE PTR [di],al
     704:	70 01                	jo     0x707
     706:	f1                   	int1
     707:	06                   	push   es
     708:	90                   	nop
     709:	0f 28 07             	movaps xmm0,XMMWORD PTR [bx]
     70c:	ac                   	lods   al,BYTE PTR ds:[si]
     70d:	0f ff ff             	ud0    di,di
     710:	ff                   	(bad)
     711:	ff                   	(bad)
     712:	ff                   	(bad)
     713:	ff b2 0f 4e          	push   WORD PTR [bp+si+0x4e0f]
     717:	07                   	pop    es
     718:	fe 0f                	dec    BYTE PTR [bx]
     71a:	ff                   	(bad)
     71b:	ff                   	(bad)
     71c:	ff                   	(bad)
     71d:	ff                   	(bad)
     71e:	ff                   	(bad)
     71f:	ff                   	(bad)
     720:	ff                   	(bad)
     721:	ff 07                	inc    WORD PTR [bx]
     723:	00 90 0f 00          	add    BYTE PTR [bx+si+0xf],dl
     727:	00 1a                	add    BYTE PTR [bp+si],bl
     729:	00 16 00 74          	add    BYTE PTR ds:0x7400,dl
     72d:	02 00                	add    al,BYTE PTR [bx+si]
     72f:	00 00                	add    BYTE PTR [bx+si],al
     731:	00 00                	add    BYTE PTR [bx+si],al
     733:	00 02                	add    BYTE PTR [bp+si],al
     735:	02 34                	add    dh,BYTE PTR [si]
     737:	02 00                	add    al,BYTE PTR [bx+si]
     739:	00 34                	add    BYTE PTR [si],dh
     73b:	05 70 01             	add    ax,0x170
     73e:	29 07                	sub    WORD PTR [bx],ax
     740:	b2 0f                	mov    dl,0xf
     742:	60                   	pusha
     743:	07                   	pop    es
     744:	ce                   	into
     745:	0f ff ff             	ud0    di,di
     748:	ff                   	(bad)
     749:	ff                   	(bad)
     74a:	ff                   	(bad)
     74b:	ff d4                	call   sp
     74d:	0f 86 07 fe          	jbe    0x558
     751:	0f ff ff             	ud0    di,di
     754:	ff                   	(bad)
     755:	ff                   	(bad)
     756:	ff                   	(bad)
     757:	ff                   	(bad)
     758:	ff                   	(bad)
     759:	ff 07                	inc    WORD PTR [bx]
     75b:	00 b2 0f 00          	add    BYTE PTR [bp+si+0xf],dh
     75f:	00 1c                	add    BYTE PTR [si],bl
     761:	00 00                	add    BYTE PTR [bx+si],al
     763:	00 8a 02 00          	add    BYTE PTR [bp+si+0x2],cl
     767:	00 00                	add    BYTE PTR [bx+si],al
     769:	00 00                	add    BYTE PTR [bx+si],al
     76b:	00 02                	add    BYTE PTR [bp+si],al
     76d:	02 34                	add    dh,BYTE PTR [si]
     76f:	02 00                	add    al,BYTE PTR [bx+si]
     771:	00 58 05             	add    BYTE PTR [bx+si+0x5],bl
     774:	70 01                	jo     0x777
     776:	61                   	popa
     777:	07                   	pop    es
     778:	d4 0f                	aam    0xf
     77a:	98                   	cbw
     77b:	07                   	pop    es
     77c:	02 10                	add    dl,BYTE PTR [bx+si]
     77e:	ff                   	(bad)
     77f:	ff                   	(bad)
     780:	ff                   	(bad)
     781:	ff                   	(bad)
     782:	ff                   	(bad)
     783:	ff 08                	dec    WORD PTR [bx+si]
     785:	10 be 07 fe          	adc    BYTE PTR [bp-0x1f9],bh
     789:	0f ff ff             	ud0    di,di
     78c:	ff                   	(bad)
     78d:	ff                   	(bad)
     78e:	ff                   	(bad)
     78f:	ff                   	(bad)
     790:	ff                   	(bad)
     791:	ff 09                	dec    WORD PTR [bx+di]
     793:	00 d4                	add    ah,dl
     795:	0f 00 00             	sldt   WORD PTR [bx+si]
     798:	3a 00                	cmp    al,BYTE PTR [bx+si]
     79a:	16                   	push   ss
     79b:	00 99 02 01          	add    BYTE PTR [bx+di+0x102],bl
     79f:	00 00                	add    BYTE PTR [bx+si],al
     7a1:	00 07                	add    BYTE PTR [bx],al
     7a3:	00 02                	add    BYTE PTR [bp+si],al
     7a5:	07                   	pop    es
     7a6:	34 02                	xor    al,0x2
     7a8:	00 00                	add    BYTE PTR [bx+si],al
     7aa:	86 05                	xchg   BYTE PTR [di],al
     7ac:	70 01                	jo     0x7af
     7ae:	99                   	cwd
     7af:	07                   	pop    es
     7b0:	08 10                	or     BYTE PTR [bx+si],dl
     7b2:	a8 03                	test   al,0x3
     7b4:	5e                   	pop    si
     7b5:	15 ff ff             	adc    ax,0xffff
     7b8:	ff                   	(bad)
     7b9:	ff                   	(bad)
     7ba:	ff                   	(bad)
     7bb:	ff 64 15             	jmp    WORD PTR [si+0x15]
     7be:	f6 07 fe             	test   BYTE PTR [bx],0xfe
     7c1:	0f 72                	psrld  (bad),0x72
     7c3:	14 ff                	adc    al,0xff
     7c5:	ff                   	(bad)
     7c6:	ff                   	(bad)
     7c7:	ff                   	(bad)
     7c8:	ff                   	(bad)
     7c9:	ff                   	(bad)
     7ca:	3f                   	aas
     7cb:	00 08                	add    BYTE PTR [bx+si],cl
     7cd:	10 00                	adc    BYTE PTR [bx+si],al
     7cf:	00 18                	add    BYTE PTR [bx+si],bl
     7d1:	00 16 00 ab          	add    BYTE PTR ds:0xab00,dl
     7d5:	02 00                	add    al,BYTE PTR [bx+si]
     7d7:	00 00                	add    BYTE PTR [bx+si],al
     7d9:	00 02                	add    BYTE PTR [bp+si],al
     7db:	00 02                	add    BYTE PTR [bp+si],al
     7dd:	07                   	pop    es
     7de:	34 00                	xor    al,0x0
     7e0:	00 00                	add    BYTE PTR [bx+si],al
     7e2:	4a                   	dec    dx
     7e3:	06                   	push   es
     7e4:	70 01                	jo     0x7e7
     7e6:	d1 07                	rol    WORD PTR [bx],1
     7e8:	64 15 b0 01          	fs adc ax,0x1b0
     7ec:	ee                   	out    dx,al
     7ed:	15 ff ff             	adc    ax,0xffff
     7f0:	ff                   	(bad)
     7f1:	ff                   	(bad)
     7f2:	ff                   	(bad)
     7f3:	ff f4                	push   sp
     7f5:	15 2e 08             	adc    ax,0x82e
     7f8:	fe 0f                	dec    BYTE PTR [bx]
     7fa:	ff                   	(bad)
     7fb:	ff                   	(bad)
     7fc:	ff                   	(bad)
     7fd:	ff                   	(bad)
     7fe:	ff                   	(bad)
     7ff:	ff                   	(bad)
     800:	ff                   	(bad)
     801:	ff 0e 00 64          	dec    WORD PTR ds:0x6400
     805:	15 00 00             	adc    ax,0x0
     808:	18 00                	sbb    BYTE PTR [bx+si],al
     80a:	16                   	push   ss
     80b:	00 bc 02 00          	add    BYTE PTR [si+0x2],bh
     80f:	00 00                	add    BYTE PTR [bx+si],al
     811:	00 02                	add    BYTE PTR [bp+si],al
     813:	00 02                	add    BYTE PTR [bp+si],al
     815:	07                   	pop    es
     816:	34 00                	xor    al,0x0
     818:	00 00                	add    BYTE PTR [bx+si],al
     81a:	78 06                	js     0x822
     81c:	70 01                	jo     0x81f
     81e:	09 08                	or     WORD PTR [bx+si],cx
     820:	f4                   	hlt
     821:	15 40 08             	adc    ax,0x840
     824:	7e 16                	jle    0x83c
     826:	ff                   	(bad)
     827:	ff                   	(bad)
     828:	ff                   	(bad)
     829:	ff                   	(bad)
     82a:	ff                   	(bad)
     82b:	ff 84 16 66          	inc    WORD PTR [si+0x6616]
     82f:	08 fe                	or     dh,bh
     831:	0f ff ff             	ud0    di,di
     834:	ff                   	(bad)
     835:	ff                   	(bad)
     836:	ff                   	(bad)
     837:	ff                   	(bad)
     838:	ff                   	(bad)
     839:	ff 0e 00 f4          	dec    WORD PTR ds:0xf400
     83d:	15 00 00             	adc    ax,0x0
     840:	24 00                	and    al,0x0
     842:	00 00                	add    BYTE PTR [bx+si],al
     844:	d0 02                	rol    BYTE PTR [bp+si],1
     846:	00 00                	add    BYTE PTR [bx+si],al
     848:	00 00                	add    BYTE PTR [bx+si],al
     84a:	04 00                	add    al,0x0
     84c:	02 01                	add    al,BYTE PTR [bx+di]
     84e:	34 04                	xor    al,0x4
     850:	00 00                	add    BYTE PTR [bx+si],al
     852:	a6                   	cmps   BYTE PTR ds:[si],BYTE PTR es:[di]
     853:	06                   	push   es
     854:	70 01                	jo     0x857
     856:	41                   	inc    cx
     857:	08 84 16 18          	or     BYTE PTR [si+0x1816],al
     85b:	04 ac                	add    al,0xac
     85d:	1b ff                	sbb    di,di
     85f:	ff                   	(bad)
     860:	ff                   	(bad)
     861:	ff                   	(bad)
     862:	ff                   	(bad)
     863:	ff b2 1b 9e          	push   WORD PTR [bp+si-0x61e5]
     867:	08 fe                	or     dh,bh
     869:	0f 88 1b ff          	js     0x788
     86d:	ff                   	(bad)
     86e:	ff                   	(bad)
     86f:	ff                   	(bad)
     870:	ff                   	(bad)
     871:	ff 8d 00 84          	dec    WORD PTR [di-0x7c00]
     875:	16                   	push   ss
     876:	00 00                	add    BYTE PTR [bx+si],al
     878:	1c 00                	sbb    al,0x0
     87a:	00 00                	add    BYTE PTR [bx+si],al
     87c:	df 02                	fild   WORD PTR [bp+si]
     87e:	00 00                	add    BYTE PTR [bx+si],al
     880:	00 00                	add    BYTE PTR [bx+si],al
     882:	01 00                	add    WORD PTR [bx+si],ax
     884:	02 01                	add    al,BYTE PTR [bx+di]
     886:	34 04                	xor    al,0x4
     888:	00 00                	add    BYTE PTR [bx+si],al
     88a:	2e 07                	cs pop es
     88c:	70 01                	jo     0x88f
     88e:	79 08                	jns    0x898
     890:	b2 1b                	mov    dl,0x1b
     892:	b0 08                	mov    al,0x8
     894:	ca 1c ff             	retf   0xff1c
     897:	ff                   	(bad)
     898:	ff                   	(bad)
     899:	ff                   	(bad)
     89a:	ff                   	(bad)
     89b:	ff d0                	call   ax
     89d:	1c d6                	sbb    al,0xd6
     89f:	08 fe                	or     dh,bh
     8a1:	0f c4 1c ff          	pinsrw mm3,WORD PTR [si],0xff
     8a5:	ff                   	(bad)
     8a6:	ff                   	(bad)
     8a7:	ff                   	(bad)
     8a8:	ff                   	(bad)
     8a9:	ff 33                	push   WORD PTR [bp+di]
     8ab:	00 b2 1b 00          	add    BYTE PTR [bp+si+0x1b],dh
     8af:	00 16 00 00          	add    BYTE PTR ds:0x0,dl
     8b3:	00 f4                	add    ah,dh
     8b5:	02 00                	add    al,BYTE PTR [bx+si]
     8b7:	00 00                	add    BYTE PTR [bx+si],al
     8b9:	00 00                	add    BYTE PTR [bx+si],al
     8bb:	00 01                	add    BYTE PTR [bx+di],al
     8bd:	00 34                	add    BYTE PTR [si],dh
     8bf:	00 00                	add    BYTE PTR [bx+si],al
     8c1:	00 7a 07             	add    BYTE PTR [bp+si+0x7],bh
     8c4:	70 01                	jo     0x8c7
     8c6:	b1 08                	mov    cl,0x8
     8c8:	d0 1c                	rcr    BYTE PTR [si],1
     8ca:	e8 08 1a             	call   0x22d5
     8cd:	1d ff ff             	sbb    ax,0xffff
     8d0:	ff                   	(bad)
     8d1:	ff                   	(bad)
     8d2:	ff                   	(bad)
     8d3:	ff 20                	jmp    WORD PTR [bx+si]
     8d5:	1d 0e 09             	sbb    ax,0x90e
     8d8:	fe 0f                	dec    BYTE PTR [bx]
     8da:	0e                   	push   cs
     8db:	1d ff ff             	sbb    ax,0xffff
     8de:	ff                   	(bad)
     8df:	ff                   	(bad)
     8e0:	ff                   	(bad)
     8e1:	ff 07                	inc    WORD PTR [bx]
     8e3:	00 d0                	add    al,dl
     8e5:	1c 00                	sbb    al,0x0
     8e7:	00 1a                	add    BYTE PTR [bp+si],bl
     8e9:	00 16 00 06          	add    BYTE PTR ds:0x600,dl
     8ed:	03 00                	add    ax,WORD PTR [bx+si]
     8ef:	00 00                	add    BYTE PTR [bx+si],al
     8f1:	00 00                	add    BYTE PTR [bx+si],al
     8f3:	00 02                	add    BYTE PTR [bp+si],al
     8f5:	01 34                	add    WORD PTR [si],si
     8f7:	04 00                	add    al,0x0
     8f9:	00 8a 07 70          	add    BYTE PTR [bp+si+0x7007],cl
     8fd:	01 e9                	add    cx,bp
     8ff:	08 20                	or     BYTE PTR [bx+si],ah
     901:	1d 00 03             	sbb    ax,0x300
     904:	52                   	push   dx
     905:	1d ff ff             	sbb    ax,0xffff
     908:	ff                   	(bad)
     909:	ff                   	(bad)
     90a:	ff                   	(bad)
     90b:	ff 58 1d             	call   DWORD PTR [bx+si+0x1d]
     90e:	fe 05                	inc    BYTE PTR [di]
     910:	fe 0f                	dec    BYTE PTR [bx]
     912:	ff                   	(bad)
     913:	ff                   	(bad)
     914:	ff                   	(bad)
     915:	ff                   	(bad)
     916:	ff                   	(bad)
     917:	ff                   	(bad)
     918:	ff                   	(bad)
     919:	ff 07                	inc    WORD PTR [bx]
     91b:	00 20                	add    BYTE PTR [bx+si],ah
     91d:	1d 00 00             	sbb    ax,0x0
     920:	16                   	push   ss
     921:	00 00                	add    BYTE PTR [bx+si],al
     923:	00 19                	add    BYTE PTR [bx+di],bl
     925:	03 00                	add    ax,WORD PTR [bx+si]
     927:	00 00                	add    BYTE PTR [bx+si],al
     929:	00 80 00 3f          	add    BYTE PTR [bx+si+0x3f00],al
     92d:	26 08 00             	or     BYTE PTR es:[bx+si],al
     930:	2c 00                	sub    al,0x0
     932:	7f 26                	jg     0x95a
     934:	04 00                	add    al,0x0
     936:	80 50 40 00          	adc    BYTE PTR [bx+si+0x40],0x0
     93a:	03 00                	add    ax,WORD PTR [bx+si]
     93c:	00 00                	add    BYTE PTR [bx+si],al
     93e:	08 0a                	or     BYTE PTR [bp+si],cl
     940:	00 00                	add    BYTE PTR [bx+si],al
     942:	03 02                	add    ax,WORD PTR [bp+si]
     944:	ff 24                	jmp    WORD PTR [si]
     946:	22 00                	and    al,BYTE PTR [bx+si]
     948:	00 00                	add    BYTE PTR [bx+si],al
     94a:	fd                   	std
     94b:	ff                   	(bad)
     94c:	fe 0f                	dec    BYTE PTR [bx]
     94e:	ff                   	(bad)
     94f:	ff                   	(bad)
     950:	ff                   	(bad)
     951:	ff                   	(bad)
     952:	ff                   	(bad)
     953:	ff                   	(bad)
     954:	ff                   	(bad)
     955:	ff 00                	inc    WORD PTR [bx+si]
     957:	00 00                	add    BYTE PTR [bx+si],al
     959:	00 00                	add    BYTE PTR [bx+si],al
     95b:	01 ff                	add    di,di
     95d:	ff                   	(bad)
     95e:	ff                   	(bad)
     95f:	ff 16 00 00          	call   WORD PTR ds:0x0
     963:	00 2c                	add    BYTE PTR [si],ch
     965:	03 00                	add    ax,WORD PTR [bx+si]
     967:	00 08                	add    BYTE PTR [bx+si],cl
     969:	00 00                	add    BYTE PTR [bx+si],al
     96b:	00 01                	add    BYTE PTR [bx+di],al
     96d:	00 34                	add    BYTE PTR [si],dh
     96f:	00 00                	add    BYTE PTR [bx+si],al
     971:	00 2c                	add    BYTE PTR [si],ch
     973:	00 20                	add    BYTE PTR [bx+si],ah
     975:	09 61 09             	or     WORD PTR [bx+di+0x9],sp
     978:	00 00                	add    BYTE PTR [bx+si],al
     97a:	98                   	cbw
     97b:	09 38                	or     WORD PTR [bx+si],di
     97d:	00 ff                	add    bh,bh
     97f:	ff                   	(bad)
     980:	ff                   	(bad)
     981:	ff                   	(bad)
     982:	ff                   	(bad)
     983:	ff                   	(bad)
     984:	3e 00 be 09 fe       	add    BYTE PTR ds:[bp-0x1f7],bh
     989:	0f ff ff             	ud0    di,di
     98c:	ff                   	(bad)
     98d:	ff                   	(bad)
     98e:	ff                   	(bad)
     98f:	ff                   	(bad)
     990:	ff                   	(bad)
     991:	ff 04                	inc    WORD PTR [si]
     993:	00 00                	add    BYTE PTR [bx+si],al
     995:	00 00                	add    BYTE PTR [bx+si],al
     997:	00 16 00 00          	add    BYTE PTR ds:0x0,dl
     99b:	00 3d                	add    BYTE PTR [di],bh
     99d:	03 00                	add    ax,WORD PTR [bx+si]
     99f:	00 08                	add    BYTE PTR [bx+si],cl
     9a1:	00 00                	add    BYTE PTR [bx+si],al
     9a3:	00 01                	add    BYTE PTR [bx+di],al
     9a5:	00 34                	add    BYTE PTR [si],dh
     9a7:	00 00                	add    BYTE PTR [bx+si],al
     9a9:	00 48 00             	add    BYTE PTR [bx+si+0x0],cl
     9ac:	20 09                	and    BYTE PTR [bx+di],cl
     9ae:	99                   	cwd
     9af:	09 3e 00 d0          	or     WORD PTR ds:0xd000,di
     9b3:	09 76 00             	or     WORD PTR [bp+0x0],si
     9b6:	ff                   	(bad)
     9b7:	ff                   	(bad)
     9b8:	ff                   	(bad)
     9b9:	ff                   	(bad)
     9ba:	ff                   	(bad)
     9bb:	ff                   	(bad)
     9bc:	7c 00                	jl     0x9be
     9be:	f6 09 fe             	test   BYTE PTR [bx+di],0xfe
     9c1:	0f ff ff             	ud0    di,di
     9c4:	ff                   	(bad)
     9c5:	ff                   	(bad)
     9c6:	ff                   	(bad)
     9c7:	ff                   	(bad)
     9c8:	ff                   	(bad)
     9c9:	ff 04                	inc    WORD PTR [si]
     9cb:	00 3e 00 00          	add    BYTE PTR ds:0x0,bh
     9cf:	00 16 00 00          	add    BYTE PTR ds:0x0,dl
     9d3:	00 4e 03             	add    BYTE PTR [bp+0x3],cl
     9d6:	00 00                	add    BYTE PTR [bx+si],al
     9d8:	08 00                	or     BYTE PTR [bx+si],al
     9da:	00 00                	add    BYTE PTR [bx+si],al
     9dc:	01 00                	add    WORD PTR [bx+si],ax
     9de:	34 00                	xor    al,0x0
     9e0:	00 00                	add    BYTE PTR [bx+si],al
     9e2:	64 00 20             	add    BYTE PTR fs:[bx+si],ah
     9e5:	09 d1                	or     cx,dx
     9e7:	09 7c 00             	or     WORD PTR [si+0x0],di
     9ea:	48                   	dec    ax
     9eb:	0a 9e 00 ff          	or     bl,BYTE PTR [bp-0x100]
     9ef:	ff                   	(bad)
     9f0:	ff                   	(bad)
     9f1:	ff                   	(bad)
     9f2:	ff                   	(bad)
     9f3:	ff a4 00 ff          	jmp    WORD PTR [si-0x100]
     9f7:	ff                   	(bad)
     9f8:	fe 0f                	dec    BYTE PTR [bx]
     9fa:	ff                   	(bad)
     9fb:	ff                   	(bad)
     9fc:	ff                   	(bad)
     9fd:	ff                   	(bad)
     9fe:	ff                   	(bad)
     9ff:	ff                   	(bad)
     a00:	ff                   	(bad)
     a01:	ff 03                	inc    WORD PTR [bp+di]
     a03:	00 7c 00             	add    BYTE PTR [si+0x0],bh
     a06:	00 00                	add    BYTE PTR [bx+si],al
     a08:	16                   	push   ss
     a09:	00 00                	add    BYTE PTR [bx+si],al
     a0b:	00 5d 03             	add    BYTE PTR [di+0x3],bl
     a0e:	00 00                	add    BYTE PTR [bx+si],al
     a10:	00 00                	add    BYTE PTR [bx+si],al
     a12:	80 00 0f             	add    BYTE PTR [bx+si],0xf
     a15:	22 08                	and    cl,BYTE PTR [bx+si]
     a17:	00 2c                	add    BYTE PTR [si],ch
     a19:	00 bf 25 04          	add    BYTE PTR [bx+0x425],bh
     a1d:	00 80 50 40          	add    BYTE PTR [bx+si+0x4050],al
     a21:	00 03                	add    BYTE PTR [bp+di],al
     a23:	00 00                	add    BYTE PTR [bx+si],al
     a25:	00 f0                	add    al,dh
     a27:	0a 00                	or     al,BYTE PTR [bx+si]
     a29:	00 e2                	add    dl,ah
     a2b:	01 df                	add    di,bx
     a2d:	24 20                	and    al,0x20
     a2f:	00 00                	add    BYTE PTR [bx+si],al
     a31:	00 fd                	add    ch,bh
     a33:	ff                   	(bad)
     a34:	fe 0f                	dec    BYTE PTR [bx]
     a36:	ff                   	(bad)
     a37:	ff                   	(bad)
     a38:	ff                   	(bad)
     a39:	ff                   	(bad)
     a3a:	ff                   	(bad)
     a3b:	ff                   	(bad)
     a3c:	ff                   	(bad)
     a3d:	ff 00                	inc    WORD PTR [bx+si]
     a3f:	00 00                	add    BYTE PTR [bx+si],al
     a41:	00 00                	add    BYTE PTR [bx+si],al
     a43:	01 ff                	add    di,di
     a45:	ff                   	(bad)
     a46:	ff                   	(bad)
     a47:	ff 16 00 00          	call   WORD PTR ds:0x0
     a4b:	00 72 03             	add    BYTE PTR [bp+si+0x3],dh
     a4e:	00 00                	add    BYTE PTR [bx+si],al
     a50:	08 00                	or     BYTE PTR [bx+si],al
     a52:	00 00                	add    BYTE PTR [bx+si],al
     a54:	01 00                	add    WORD PTR [bx+si],ax
     a56:	34 00                	xor    al,0x0
     a58:	00 00                	add    BYTE PTR [bx+si],al
     a5a:	2c 00                	sub    al,0x0
     a5c:	08 0a                	or     BYTE PTR [bp+si],cl
     a5e:	49                   	dec    cx
     a5f:	0a 00                	or     al,BYTE PTR [bx+si]
     a61:	00 80 0a 38          	add    BYTE PTR [bx+si+0x380a],al
     a65:	00 ff                	add    bh,bh
     a67:	ff                   	(bad)
     a68:	ff                   	(bad)
     a69:	ff                   	(bad)
     a6a:	ff                   	(bad)
     a6b:	ff                   	(bad)
     a6c:	3e 00 a6 0a fe       	add    BYTE PTR ds:[bp-0x1f6],ah
     a71:	0f ff ff             	ud0    di,di
     a74:	ff                   	(bad)
     a75:	ff                   	(bad)
     a76:	ff                   	(bad)
     a77:	ff                   	(bad)
     a78:	ff                   	(bad)
     a79:	ff 04                	inc    WORD PTR [si]
     a7b:	00 00                	add    BYTE PTR [bx+si],al
     a7d:	00 00                	add    BYTE PTR [bx+si],al
     a7f:	00 16 00 00          	add    BYTE PTR ds:0x0,dl
     a83:	00 3d                	add    BYTE PTR [di],bh
     a85:	03 00                	add    ax,WORD PTR [bx+si]
     a87:	00 08                	add    BYTE PTR [bx+si],cl
     a89:	00 00                	add    BYTE PTR [bx+si],al
     a8b:	00 01                	add    BYTE PTR [bx+di],al
     a8d:	00 34                	add    BYTE PTR [si],dh
     a8f:	00 00                	add    BYTE PTR [bx+si],al
     a91:	00 48 00             	add    BYTE PTR [bx+si+0x0],cl
     a94:	08 0a                	or     BYTE PTR [bp+si],cl
     a96:	81 0a 3e 00          	or     WORD PTR [bp+si],0x3e
     a9a:	b8 0a 76             	mov    ax,0x760a
     a9d:	00 ff                	add    bh,bh
     a9f:	ff                   	(bad)
     aa0:	ff                   	(bad)
     aa1:	ff                   	(bad)
     aa2:	ff                   	(bad)
     aa3:	ff                   	(bad)
     aa4:	7c 00                	jl     0xaa6
     aa6:	de 0a                	fimul  WORD PTR [bp+si]
     aa8:	fe 0f                	dec    BYTE PTR [bx]
     aaa:	ff                   	(bad)
     aab:	ff                   	(bad)
     aac:	ff                   	(bad)
     aad:	ff                   	(bad)
     aae:	ff                   	(bad)
     aaf:	ff                   	(bad)
     ab0:	ff                   	(bad)
     ab1:	ff 04                	inc    WORD PTR [si]
     ab3:	00 3e 00 00          	add    BYTE PTR ds:0x0,bh
     ab7:	00 16 00 00          	add    BYTE PTR ds:0x0,dl
     abb:	00 4e 03             	add    BYTE PTR [bp+0x3],cl
     abe:	00 00                	add    BYTE PTR [bx+si],al
     ac0:	08 00                	or     BYTE PTR [bx+si],al
     ac2:	00 00                	add    BYTE PTR [bx+si],al
     ac4:	01 00                	add    WORD PTR [bx+si],ax
     ac6:	34 00                	xor    al,0x0
     ac8:	00 00                	add    BYTE PTR [bx+si],al
     aca:	64 00 08             	add    BYTE PTR fs:[bx+si],cl
     acd:	0a b9 0a 7c          	or     bh,BYTE PTR [bx+di+0x7c0a]
     ad1:	00 30                	add    BYTE PTR [bx+si],dh
     ad3:	0b 9e 00 ff          	or     bx,WORD PTR [bp-0x100]
     ad7:	ff                   	(bad)
     ad8:	ff                   	(bad)
     ad9:	ff                   	(bad)
     ada:	ff                   	(bad)
     adb:	ff a4 00 ff          	jmp    WORD PTR [si-0x100]
     adf:	ff                   	(bad)
     ae0:	fe 0f                	dec    BYTE PTR [bx]
     ae2:	ff                   	(bad)
     ae3:	ff                   	(bad)
     ae4:	ff                   	(bad)
     ae5:	ff                   	(bad)
     ae6:	ff                   	(bad)
     ae7:	ff                   	(bad)
     ae8:	ff                   	(bad)
     ae9:	ff 03                	inc    WORD PTR [bp+di]
     aeb:	00 7c 00             	add    BYTE PTR [si+0x0],bh
     aee:	00 00                	add    BYTE PTR [bx+si],al
     af0:	16                   	push   ss
     af1:	00 00                	add    BYTE PTR [bx+si],al
     af3:	00 83 03 00          	add    BYTE PTR [bp+di+0x3],al
     af7:	00 00                	add    BYTE PTR [bx+si],al
     af9:	00 64 00             	add    BYTE PTR [si+0x0],ah
     afc:	a7                   	cmps   WORD PTR ds:[si],WORD PTR es:[di]
     afd:	25 08 00             	and    ax,0x8
     b00:	26 00 4f 26          	add    BYTE PTR es:[bx+0x26],cl
     b04:	04 00                	add    al,0x0
     b06:	80 50 00 00          	adc    BYTE PTR [bx+si+0x0],0x0
     b0a:	02 00                	add    al,BYTE PTR [bx+si]
     b0c:	00 00                	add    BYTE PTR [bx+si],al
     b0e:	a0 0b 00             	mov    al,ds:0xb
     b11:	00 a1 01 d7          	add    BYTE PTR [bx+di-0x28ff],ah
     b15:	23 1c                	and    bx,WORD PTR [si]
     b17:	00 00                	add    BYTE PTR [bx+si],al
     b19:	00 fd                	add    ch,bh
     b1b:	ff                   	(bad)
     b1c:	fe 0f                	dec    BYTE PTR [bx]
     b1e:	ff                   	(bad)
     b1f:	ff                   	(bad)
     b20:	ff                   	(bad)
     b21:	ff                   	(bad)
     b22:	ff                   	(bad)
     b23:	ff                   	(bad)
     b24:	ff                   	(bad)
     b25:	ff 00                	inc    WORD PTR [bx+si]
     b27:	00 00                	add    BYTE PTR [bx+si],al
     b29:	00 00                	add    BYTE PTR [bx+si],al
     b2b:	01 ff                	add    di,di
     b2d:	ff                   	(bad)
     b2e:	ff                   	(bad)
     b2f:	ff 16 00 00          	call   WORD PTR ds:0x0
     b33:	00 4e 03             	add    BYTE PTR [bp+0x3],cl
     b36:	00 00                	add    BYTE PTR [bx+si],al
     b38:	08 00                	or     BYTE PTR [bx+si],al
     b3a:	00 00                	add    BYTE PTR [bx+si],al
     b3c:	01 00                	add    WORD PTR [bx+si],ax
     b3e:	34 00                	xor    al,0x0
     b40:	00 00                	add    BYTE PTR [bx+si],al
     b42:	2c 00                	sub    al,0x0
     b44:	f0 0a 31             	lock or dh,BYTE PTR [bx+di]
     b47:	0b 00                	or     ax,WORD PTR [bx+si]
     b49:	00 68 0b             	add    BYTE PTR [bx+si+0xb],ch
     b4c:	24 00                	and    al,0x0
     b4e:	ff                   	(bad)
     b4f:	ff                   	(bad)
     b50:	ff                   	(bad)
     b51:	ff                   	(bad)
     b52:	ff                   	(bad)
     b53:	ff 2a                	jmp    DWORD PTR [bp+si]
     b55:	00 8e 0b fe          	add    BYTE PTR [bp-0x1f5],cl
     b59:	0f ff ff             	ud0    di,di
     b5c:	ff                   	(bad)
     b5d:	ff                   	(bad)
     b5e:	ff                   	(bad)
     b5f:	ff                   	(bad)
     b60:	ff                   	(bad)
     b61:	ff 03                	inc    WORD PTR [bp+di]
     b63:	00 00                	add    BYTE PTR [bx+si],al
     b65:	00 00                	add    BYTE PTR [bx+si],al
     b67:	00 16 00 00          	add    BYTE PTR ds:0x0,dl
     b6b:	00 98 03 00          	add    BYTE PTR [bx+si+0x3],bl
     b6f:	00 08                	add    BYTE PTR [bx+si],cl
     b71:	00 00                	add    BYTE PTR [bx+si],al
     b73:	00 01                	add    BYTE PTR [bx+di],al
     b75:	00 34                	add    BYTE PTR [si],dh
     b77:	00 00                	add    BYTE PTR [bx+si],al
     b79:	00 48 00             	add    BYTE PTR [bx+si+0x0],cl
     b7c:	f0 0a 69 0b          	lock or ch,BYTE PTR [bx+di+0xb]
     b80:	2a 00                	sub    al,BYTE PTR [bx+si]
     b82:	e0 0b                	loopne 0xb8f
     b84:	62 00                	bound  ax,DWORD PTR [bx+si]
     b86:	ff                   	(bad)
     b87:	ff                   	(bad)
     b88:	ff                   	(bad)
     b89:	ff                   	(bad)
     b8a:	ff                   	(bad)
     b8b:	ff 68 00             	jmp    DWORD PTR [bx+si+0x0]
     b8e:	ff                   	(bad)
     b8f:	ff                   	(bad)
     b90:	fe 0f                	dec    BYTE PTR [bx]
     b92:	ff                   	(bad)
     b93:	ff                   	(bad)
     b94:	ff                   	(bad)
     b95:	ff                   	(bad)
     b96:	ff                   	(bad)
     b97:	ff                   	(bad)
     b98:	ff                   	(bad)
     b99:	ff 04                	inc    WORD PTR [si]
     b9b:	00 2a                	add    BYTE PTR [bp+si],ch
     b9d:	00 00                	add    BYTE PTR [bx+si],al
     b9f:	00 16 00 00          	add    BYTE PTR ds:0x0,dl
     ba3:	00 ab 03 00          	add    BYTE PTR [bp+di+0x3],ch
     ba7:	00 00                	add    BYTE PTR [bx+si],al
     ba9:	00 0e 01 f7          	add    BYTE PTR ds:0xf701,cl
     bad:	2d 12 00             	sub    ax,0x12
     bb0:	64 00 b7 2d 08       	add    BYTE PTR fs:[bx+0x82d],dh
     bb5:	00 80 51 00          	add    BYTE PTR [bx+si+0x51],al
     bb9:	00 05                	add    BYTE PTR [di],al
     bbb:	00 00                	add    BYTE PTR [bx+si],al
     bbd:	00 f8                	add    al,bh
     bbf:	0c 00                	or     al,0x0
     bc1:	00 f5                	add    ch,dh
     bc3:	03 3f                	add    di,WORD PTR [bx]
     bc5:	2e 40                	cs inc ax
     bc7:	00 00                	add    BYTE PTR [bx+si],al
     bc9:	00 fd                	add    ch,bh
     bcb:	ff                   	(bad)
     bcc:	fe 0f                	dec    BYTE PTR [bx]
     bce:	ff                   	(bad)
     bcf:	ff                   	(bad)
     bd0:	ff                   	(bad)
     bd1:	ff                   	(bad)
     bd2:	ff                   	(bad)
     bd3:	ff                   	(bad)
     bd4:	ff                   	(bad)
     bd5:	ff 00                	inc    WORD PTR [bx+si]
     bd7:	00 00                	add    BYTE PTR [bx+si],al
     bd9:	00 00                	add    BYTE PTR [bx+si],al
     bdb:	01 ff                	add    di,di
     bdd:	ff                   	(bad)
     bde:	ff                   	(bad)
     bdf:	ff 16 00 00          	call   WORD PTR ds:0x0
     be3:	00 c1                	add    cl,al
     be5:	03 00                	add    ax,WORD PTR [bx+si]
     be7:	00 00                	add    BYTE PTR [bx+si],al
     be9:	00 00                	add    BYTE PTR [bx+si],al
     beb:	00 01                	add    BYTE PTR [bx+di],al
     bed:	00 34                	add    BYTE PTR [si],dh
     bef:	00 00                	add    BYTE PTR [bx+si],al
     bf1:	00 2c                	add    BYTE PTR [si],ch
     bf3:	00 a0 0b e1          	add    BYTE PTR [bx+si-0x1ef5],ah
     bf7:	0b 00                	or     ax,WORD PTR [bx+si]
     bf9:	00 18                	add    BYTE PTR [bx+si],bl
     bfb:	0c 14                	or     al,0x14
     bfd:	00 ff                	add    bh,bh
     bff:	ff                   	(bad)
     c00:	ff                   	(bad)
     c01:	ff                   	(bad)
     c02:	ff                   	(bad)
     c03:	ff 1a                	call   DWORD PTR [bp+si]
     c05:	00 3e 0c fe          	add    BYTE PTR ds:0xfe0c,bh
     c09:	0f ff ff             	ud0    di,di
     c0c:	ff                   	(bad)
     c0d:	ff                   	(bad)
     c0e:	ff                   	(bad)
     c0f:	ff                   	(bad)
     c10:	ff                   	(bad)
     c11:	ff 03                	inc    WORD PTR [bp+di]
     c13:	00 00                	add    BYTE PTR [bx+si],al
     c15:	00 00                	add    BYTE PTR [bx+si],al
     c17:	00 46 00             	add    BYTE PTR [bp+0x0],al
     c1a:	00 00                	add    BYTE PTR [bx+si],al
     c1c:	d8 03                	fadd   DWORD PTR [bp+di]
     c1e:	03 00                	add    ax,WORD PTR [bx+si]
     c20:	08 00                	or     BYTE PTR [bx+si],al
     c22:	04 00                	add    al,0x0
     c24:	01 00                	add    WORD PTR [bx+si],ax
     c26:	34 00                	xor    al,0x0
     c28:	00 00                	add    BYTE PTR [bx+si],al
     c2a:	58                   	pop    ax
     c2b:	00 a0 0b 19          	add    BYTE PTR [bx+si+0x190b],ah
     c2f:	0c 1a                	or     al,0x1a
     c31:	00 50 0c             	add    BYTE PTR [bx+si+0xc],dl
     c34:	66 03 ff             	add    edi,edi
     c37:	ff                   	(bad)
     c38:	ff                   	(bad)
     c39:	ff                   	(bad)
     c3a:	ff                   	(bad)
     c3b:	ff 6e 03             	jmp    DWORD PTR [bp+0x3]
     c3e:	76 0c                	jbe    0xc4c
     c40:	fe 0f                	dec    BYTE PTR [bx]
     c42:	60                   	pusha
     c43:	03 ff                	add    di,di
     c45:	ff                   	(bad)
     c46:	ff                   	(bad)
     c47:	ff                   	(bad)
     c48:	ff                   	(bad)
     c49:	ff 21                	jmp    WORD PTR [bx+di]
     c4b:	00 1a                	add    BYTE PTR [bp+si],bl
     c4d:	00 00                	add    BYTE PTR [bx+si],al
     c4f:	00 16 00 00          	add    BYTE PTR ds:0x0,dl
     c53:	00 e9                	add    cl,ch
     c55:	03 00                	add    ax,WORD PTR [bx+si]
     c57:	00 00                	add    BYTE PTR [bx+si],al
     c59:	00 00                	add    BYTE PTR [bx+si],al
     c5b:	00 01                	add    BYTE PTR [bx+di],al
     c5d:	00 34                	add    BYTE PTR [si],dh
     c5f:	00 00                	add    BYTE PTR [bx+si],al
     c61:	00 c4                	add    ah,al
     c63:	00 a0 0b 51          	add    BYTE PTR [bx+si+0x510b],ah
     c67:	0c 6e                	or     al,0x6e
     c69:	03 88 0c 94          	add    cx,WORD PTR [bx+si-0x6bf4]
     c6d:	03 ff                	add    di,di
     c6f:	ff                   	(bad)
     c70:	ff                   	(bad)
     c71:	ff                   	(bad)
     c72:	ff                   	(bad)
     c73:	ff 9a 03 ae          	call   DWORD PTR [bp+si-0x51fd]
     c77:	0c fe                	or     al,0xfe
     c79:	0f ff ff             	ud0    di,di
     c7c:	ff                   	(bad)
     c7d:	ff                   	(bad)
     c7e:	ff                   	(bad)
     c7f:	ff                   	(bad)
     c80:	ff                   	(bad)
     c81:	ff 04                	inc    WORD PTR [si]
     c83:	00 6e 03             	add    BYTE PTR [bp+0x3],ch
     c86:	00 00                	add    BYTE PTR [bx+si],al
     c88:	16                   	push   ss
     c89:	00 00                	add    BYTE PTR [bx+si],al
     c8b:	00 fa                	add    dl,bh
     c8d:	03 00                	add    ax,WORD PTR [bx+si]
     c8f:	00 00                	add    BYTE PTR [bx+si],al
     c91:	00 00                	add    BYTE PTR [bx+si],al
     c93:	00 01                	add    BYTE PTR [bx+di],al
     c95:	00 34                	add    BYTE PTR [si],dh
     c97:	00 00                	add    BYTE PTR [bx+si],al
     c99:	00 e2                	add    dl,ah
     c9b:	00 a0 0b 89          	add    BYTE PTR [bx+si-0x76f5],ah
     c9f:	0c 9a                	or     al,0x9a
     ca1:	03 c0                	add    ax,ax
     ca3:	0c de                	or     al,0xde
     ca5:	03 ff                	add    di,di
     ca7:	ff                   	(bad)
     ca8:	ff                   	(bad)
     ca9:	ff                   	(bad)
     caa:	ff                   	(bad)
     cab:	ff e4                	jmp    sp
     cad:	03 e6                	add    sp,si
     caf:	0c fe                	or     al,0xfe
     cb1:	0f ff ff             	ud0    di,di
     cb4:	ff                   	(bad)
     cb5:	ff                   	(bad)
     cb6:	ff                   	(bad)
     cb7:	ff                   	(bad)
     cb8:	ff                   	(bad)
     cb9:	ff 06 00 9a          	inc    WORD PTR ds:0x9a00
     cbd:	03 00                	add    ax,WORD PTR [bx+si]
     cbf:	00 16 00 00          	add    BYTE PTR ds:0x0,dl
     cc3:	00 4e 03             	add    BYTE PTR [bp+0x3],cl
     cc6:	00 00                	add    BYTE PTR [bx+si],al
     cc8:	08 00                	or     BYTE PTR [bx+si],al
     cca:	00 00                	add    BYTE PTR [bx+si],al
     ccc:	01 00                	add    WORD PTR [bx+si],ax
     cce:	34 00                	xor    al,0x0
     cd0:	00 00                	add    BYTE PTR [bx+si],al
     cd2:	f2 00 a0 0b c1       	repnz add BYTE PTR [bx+si-0x3ef5],ah
     cd7:	0c e4                	or     al,0xe4
     cd9:	03 38                	add    di,WORD PTR [bx+si]
     cdb:	0d 06 04             	or     ax,0x406
     cde:	ff                   	(bad)
     cdf:	ff                   	(bad)
     ce0:	ff                   	(bad)
     ce1:	ff                   	(bad)
     ce2:	ff                   	(bad)
     ce3:	ff 0c                	dec    WORD PTR [si]
     ce5:	04 ff                	add    al,0xff
     ce7:	ff                   	(bad)
     ce8:	fe 0f                	dec    BYTE PTR [bx]
     cea:	ff                   	(bad)
     ceb:	ff                   	(bad)
     cec:	ff                   	(bad)
     ced:	ff                   	(bad)
     cee:	ff                   	(bad)
     cef:	ff                   	(bad)
     cf0:	ff                   	(bad)
     cf1:	ff 03                	inc    WORD PTR [bp+di]
     cf3:	00 e4                	add    ah,ah
     cf5:	03 00                	add    ax,WORD PTR [bx+si]
     cf7:	00 16 00 00          	add    BYTE PTR ds:0x0,dl
     cfb:	00 07                	add    BYTE PTR [bx],al
     cfd:	04 00                	add    al,0x0
     cff:	00 00                	add    BYTE PTR [bx+si],al
     d01:	00 82 00 27          	add    BYTE PTR [bp+si+0x2700],al
     d05:	2e 0a 00             	or     al,BYTE PTR cs:[bx+si]
     d08:	38 00                	cmp    BYTE PTR [bx+si],al
     d0a:	df 30                	fbstp  TBYTE PTR [bx+si]
     d0c:	04 00                	add    al,0x0
     d0e:	80 d0 00             	adc    al,0x0
     d11:	00 02                	add    BYTE PTR [bp+si],al
     d13:	00 00                	add    BYTE PTR [bx+si],al
     d15:	00 a8 0d 00          	add    BYTE PTR [bx+si+0xd],ch
     d19:	00 88 02 bf          	add    BYTE PTR [bx+si-0x40fe],cl
     d1d:	2e 2a 00             	sub    al,BYTE PTR cs:[bx+si]
     d20:	00 00                	add    BYTE PTR [bx+si],al
     d22:	fd                   	std
     d23:	ff                   	(bad)
     d24:	fe 0f                	dec    BYTE PTR [bx]
     d26:	ff                   	(bad)
     d27:	ff                   	(bad)
     d28:	ff                   	(bad)
     d29:	ff                   	(bad)
     d2a:	ff                   	(bad)
     d2b:	ff                   	(bad)
     d2c:	ff                   	(bad)
     d2d:	ff 00                	inc    WORD PTR [bx+si]
     d2f:	00 00                	add    BYTE PTR [bx+si],al
     d31:	00 00                	add    BYTE PTR [bx+si],al
     d33:	01 ff                	add    di,di
     d35:	ff                   	(bad)
     d36:	ff                   	(bad)
     d37:	ff 16 00 00          	call   WORD PTR ds:0x0
     d3b:	00 fa                	add    dl,bh
     d3d:	03 00                	add    ax,WORD PTR [bx+si]
     d3f:	00 00                	add    BYTE PTR [bx+si],al
     d41:	00 00                	add    BYTE PTR [bx+si],al
     d43:	00 01                	add    BYTE PTR [bx+di],al
     d45:	00 34                	add    BYTE PTR [si],dh
     d47:	00 00                	add    BYTE PTR [bx+si],al
     d49:	00 2c                	add    BYTE PTR [si],ch
     d4b:	00 f8                	add    al,bh
     d4d:	0c 39                	or     al,0x39
     d4f:	0d 00 00             	or     ax,0x0
     d52:	70 0d                	jo     0xd61
     d54:	48                   	dec    ax
     d55:	00 ff                	add    bh,bh
     d57:	ff                   	(bad)
     d58:	ff                   	(bad)
     d59:	ff                   	(bad)
     d5a:	ff                   	(bad)
     d5b:	ff 4e 00             	dec    WORD PTR [bp+0x0]
     d5e:	96                   	xchg   si,ax
     d5f:	0d fe 0f             	or     ax,0xffe
     d62:	ff                   	(bad)
     d63:	ff                   	(bad)
     d64:	ff                   	(bad)
     d65:	ff                   	(bad)
     d66:	ff                   	(bad)
     d67:	ff                   	(bad)
     d68:	ff                   	(bad)
     d69:	ff 05                	inc    WORD PTR [di]
     d6b:	00 00                	add    BYTE PTR [bx+si],al
     d6d:	00 00                	add    BYTE PTR [bx+si],al
     d6f:	00 16 00 00          	add    BYTE PTR ds:0x0,dl
     d73:	00 4e 03             	add    BYTE PTR [bp+0x3],cl
     d76:	00 00                	add    BYTE PTR [bx+si],al
     d78:	08 00                	or     BYTE PTR [bx+si],al
     d7a:	00 00                	add    BYTE PTR [bx+si],al
     d7c:	01 00                	add    WORD PTR [bx+si],ax
     d7e:	34 00                	xor    al,0x0
     d80:	00 00                	add    BYTE PTR [bx+si],al
     d82:	66 00 f8             	data32 add al,bh
     d85:	0c 71                	or     al,0x71
     d87:	0d 4e 00             	or     ax,0x4e
     d8a:	e8 0d 70             	call   0x7d9a
     d8d:	00 ff                	add    bh,bh
     d8f:	ff                   	(bad)
     d90:	ff                   	(bad)
     d91:	ff                   	(bad)
     d92:	ff                   	(bad)
     d93:	ff 76 00             	push   WORD PTR [bp+0x0]
     d96:	ff                   	(bad)
     d97:	ff                   	(bad)
     d98:	fe 0f                	dec    BYTE PTR [bx]
     d9a:	ff                   	(bad)
     d9b:	ff                   	(bad)
     d9c:	ff                   	(bad)
     d9d:	ff                   	(bad)
     d9e:	ff                   	(bad)
     d9f:	ff                   	(bad)
     da0:	ff                   	(bad)
     da1:	ff 03                	inc    WORD PTR [bp+di]
     da3:	00 4e 00             	add    BYTE PTR [bp+0x0],cl
     da6:	00 00                	add    BYTE PTR [bx+si],al
     da8:	16                   	push   ss
     da9:	00 00                	add    BYTE PTR [bx+si],al
     dab:	00 1d                	add    BYTE PTR [di],bl
     dad:	04 00                	add    al,0x0
     daf:	00 00                	add    BYTE PTR [bx+si],al
     db1:	00 26 01 9f          	add    BYTE PTR ds:0x9f01,ah
     db5:	2e 14 00             	cs adc al,0x0
     db8:	70 00                	jo     0xdba
     dba:	a7                   	cmps   WORD PTR ds:[si],WORD PTR es:[di]
     dbb:	2e 08 00             	or     BYTE PTR cs:[bx+si],al
     dbe:	80 50 00 00          	adc    BYTE PTR [bx+si+0x0],0x0
     dc2:	05 00 00             	add    ax,0x0
     dc5:	00 00                	add    BYTE PTR [bx+si],al
     dc7:	0f 00 00             	sldt   WORD PTR [bx+si]
     dca:	b4 03                	mov    ah,0x3
     dcc:	87 09                	xchg   WORD PTR [bx+di],cx
     dce:	3c 00                	cmp    al,0x0
     dd0:	00 00                	add    BYTE PTR [bx+si],al
     dd2:	fd                   	std
     dd3:	ff                   	(bad)
     dd4:	fe 0f                	dec    BYTE PTR [bx]
     dd6:	ff                   	(bad)
     dd7:	ff                   	(bad)
     dd8:	ff                   	(bad)
     dd9:	ff                   	(bad)
     dda:	ff                   	(bad)
     ddb:	ff                   	(bad)
     ddc:	ff                   	(bad)
     ddd:	ff 00                	inc    WORD PTR [bx+si]
     ddf:	00 00                	add    BYTE PTR [bx+si],al
     de1:	00 00                	add    BYTE PTR [bx+si],al
     de3:	01 ff                	add    di,di
     de5:	ff                   	(bad)
     de6:	ff                   	(bad)
     de7:	ff 16 00 00          	call   WORD PTR ds:0x0
     deb:	00 c1                	add    cl,al
     ded:	03 00                	add    ax,WORD PTR [bx+si]
     def:	00 00                	add    BYTE PTR [bx+si],al
     df1:	00 00                	add    BYTE PTR [bx+si],al
     df3:	00 01                	add    BYTE PTR [bx+di],al
     df5:	00 34                	add    BYTE PTR [si],dh
     df7:	00 00                	add    BYTE PTR [bx+si],al
     df9:	00 2c                	add    BYTE PTR [si],ch
     dfb:	00 a8 0d e9          	add    BYTE PTR [bx+si-0x16f3],ch
     dff:	0d 00 00             	or     ax,0x0
     e02:	20 0e 14 00          	and    BYTE PTR ds:0x14,cl
     e06:	ff                   	(bad)
     e07:	ff                   	(bad)
     e08:	ff                   	(bad)
     e09:	ff                   	(bad)
     e0a:	ff                   	(bad)
     e0b:	ff 1a                	call   DWORD PTR [bp+si]
     e0d:	00 46 0e             	add    BYTE PTR [bp+0xe],al
     e10:	fe 0f                	dec    BYTE PTR [bx]
     e12:	ff                   	(bad)
     e13:	ff                   	(bad)
     e14:	ff                   	(bad)
     e15:	ff                   	(bad)
     e16:	ff                   	(bad)
     e17:	ff                   	(bad)
     e18:	ff                   	(bad)
     e19:	ff 03                	inc    WORD PTR [bp+di]
     e1b:	00 00                	add    BYTE PTR [bx+si],al
     e1d:	00 00                	add    BYTE PTR [bx+si],al
     e1f:	00 56 00             	add    BYTE PTR [bp+0x0],dl
     e22:	00 00                	add    BYTE PTR [bx+si],al
     e24:	d8 03                	fadd   DWORD PTR [bp+di]
     e26:	03 00                	add    ax,WORD PTR [bx+si]
     e28:	08 00                	or     BYTE PTR [bx+si],al
     e2a:	05 00 01             	add    ax,0x100
     e2d:	00 34                	add    BYTE PTR [si],dh
     e2f:	00 00                	add    BYTE PTR [bx+si],al
     e31:	00 58 00             	add    BYTE PTR [bx+si+0x0],bl
     e34:	a8 0d                	test   al,0xd
     e36:	21 0e 1a 00          	and    WORD PTR ds:0x1a,cx
     e3a:	58                   	pop    ax
     e3b:	0e                   	push   cs
     e3c:	90                   	nop
     e3d:	0a ff                	or     bh,bh
     e3f:	ff                   	(bad)
     e40:	ff                   	(bad)
     e41:	ff                   	(bad)
     e42:	ff                   	(bad)
     e43:	ff 96 0a 7e          	call   WORD PTR [bp+0x7e0a]
     e47:	0e                   	push   cs
     e48:	fe 0f                	dec    BYTE PTR [bx]
     e4a:	8a 0a                	mov    cl,BYTE PTR [bp+si]
     e4c:	ff                   	(bad)
     e4d:	ff                   	(bad)
     e4e:	ff                   	(bad)
     e4f:	ff                   	(bad)
     e50:	ff                   	(bad)
     e51:	ff 57 00             	call   WORD PTR [bx+0x0]
     e54:	1a 00                	sbb    al,BYTE PTR [bx+si]
     e56:	00 00                	add    BYTE PTR [bx+si],al
     e58:	16                   	push   ss
     e59:	00 00                	add    BYTE PTR [bx+si],al
     e5b:	00 e9                	add    cl,ch
     e5d:	03 00                	add    ax,WORD PTR [bx+si]
     e5f:	00 00                	add    BYTE PTR [bx+si],al
     e61:	00 00                	add    BYTE PTR [bx+si],al
     e63:	00 01                	add    BYTE PTR [bx+di],al
     e65:	00 34                	add    BYTE PTR [si],dh
     e67:	00 00                	add    BYTE PTR [bx+si],al
     e69:	00 d2                	add    dl,dl
     e6b:	00 a8 0d 59          	add    BYTE PTR [bx+si+0x590d],ch
     e6f:	0e                   	push   cs
     e70:	96                   	xchg   si,ax
     e71:	0a 90 0e bc          	or     dl,BYTE PTR [bx+si-0x43f2]
     e75:	0a ff                	or     bh,bh
     e77:	ff                   	(bad)
     e78:	ff                   	(bad)
     e79:	ff                   	(bad)
     e7a:	ff                   	(bad)
     e7b:	ff c2                	inc    dx
     e7d:	0a b6 0e fe          	or     dh,BYTE PTR [bp-0x1f2]
     e81:	0f ff ff             	ud0    di,di
     e84:	ff                   	(bad)
     e85:	ff                   	(bad)
     e86:	ff                   	(bad)
     e87:	ff                   	(bad)
     e88:	ff                   	(bad)
     e89:	ff 04                	inc    WORD PTR [si]
     e8b:	00 96 0a 00          	add    BYTE PTR [bp+0xa],dl
     e8f:	00 16 00 00          	add    BYTE PTR ds:0x0,dl
     e93:	00 fa                	add    dl,bh
     e95:	03 00                	add    ax,WORD PTR [bx+si]
     e97:	00 00                	add    BYTE PTR [bx+si],al
     e99:	00 00                	add    BYTE PTR [bx+si],al
     e9b:	00 01                	add    BYTE PTR [bx+di],al
     e9d:	00 34                	add    BYTE PTR [si],dh
     e9f:	00 00                	add    BYTE PTR [bx+si],al
     ea1:	00 f0                	add    al,dh
     ea3:	00 a8 0d 91          	add    BYTE PTR [bx+si-0x6ef3],ch
     ea7:	0e                   	push   cs
     ea8:	c2 0a c8             	ret    0xc80a
     eab:	0e                   	push   cs
     eac:	02 0b                	add    cl,BYTE PTR [bp+di]
     eae:	ff                   	(bad)
     eaf:	ff                   	(bad)
     eb0:	ff                   	(bad)
     eb1:	ff                   	(bad)
     eb2:	ff                   	(bad)
     eb3:	ff 08                	dec    WORD PTR [bx+si]
     eb5:	0b ee                	or     bp,si
     eb7:	0e                   	push   cs
     eb8:	fe 0f                	dec    BYTE PTR [bx]
     eba:	ff                   	(bad)
     ebb:	ff                   	(bad)
     ebc:	ff                   	(bad)
     ebd:	ff                   	(bad)
     ebe:	ff                   	(bad)
     ebf:	ff                   	(bad)
     ec0:	ff                   	(bad)
     ec1:	ff 06 00 c2          	inc    WORD PTR ds:0xc200
     ec5:	0a 00                	or     al,BYTE PTR [bx+si]
     ec7:	00 16 00 00          	add    BYTE PTR ds:0x0,dl
     ecb:	00 4e 03             	add    BYTE PTR [bp+0x3],cl
     ece:	00 00                	add    BYTE PTR [bx+si],al
     ed0:	08 00                	or     BYTE PTR [bx+si],al
     ed2:	00 00                	add    BYTE PTR [bx+si],al
     ed4:	01 00                	add    WORD PTR [bx+si],ax
     ed6:	34 00                	xor    al,0x0
     ed8:	00 00                	add    BYTE PTR [bx+si],al
     eda:	0a 01                	or     al,BYTE PTR [bx+di]
     edc:	a8 0d                	test   al,0xd
     ede:	c9                   	leave
     edf:	0e                   	push   cs
     ee0:	08 0b                	or     BYTE PTR [bp+di],cl
     ee2:	40                   	inc    ax
     ee3:	0f 2a 0b             	cvtpi2ps xmm1,QWORD PTR [bp+di]
     ee6:	ff                   	(bad)
     ee7:	ff                   	(bad)
     ee8:	ff                   	(bad)
     ee9:	ff                   	(bad)
     eea:	ff                   	(bad)
     eeb:	ff 30                	push   WORD PTR [bx+si]
     eed:	0b ff                	or     di,di
     eef:	ff                   	(bad)
     ef0:	fe 0f                	dec    BYTE PTR [bx]
     ef2:	ff                   	(bad)
     ef3:	ff                   	(bad)
     ef4:	ff                   	(bad)
     ef5:	ff                   	(bad)
     ef6:	ff                   	(bad)
     ef7:	ff                   	(bad)
     ef8:	ff                   	(bad)
     ef9:	ff 03                	inc    WORD PTR [bp+di]
     efb:	00 08                	add    BYTE PTR [bx+si],cl
     efd:	0b 00                	or     ax,WORD PTR [bx+si]
     eff:	00 16 00 00          	add    BYTE PTR ds:0x0,dl
     f03:	00 33                	add    BYTE PTR [bp+di],dh
     f05:	04 00                	add    al,0x0
     f07:	00 00                	add    BYTE PTR [bx+si],al
     f09:	00 26 01 47          	add    BYTE PTR ds:0x4701,ah
     f0d:	24 14                	and    al,0x14
     f0f:	00 84 00 9f          	add    BYTE PTR [si-0x6100],al
     f13:	21 0a                	and    WORD PTR [bp+si],cx
     f15:	00 80 50 00          	add    BYTE PTR [bx+si+0x50],al
     f19:	00 03                	add    BYTE PTR [bp+di],al
     f1b:	00 4f 1c             	add    BYTE PTR [bx+0x1c],cl
     f1e:	e8 0f 00             	call   0xf30
     f21:	00 a3 04 87          	add    BYTE PTR [bp+di-0x78fc],ah
     f25:	21 4c 00             	and    WORD PTR [si+0x0],cx
     f28:	00 00                	add    BYTE PTR [bx+si],al
     f2a:	fd                   	std
     f2b:	ff                   	(bad)
     f2c:	fe 0f                	dec    BYTE PTR [bx]
     f2e:	ff                   	(bad)
     f2f:	ff                   	(bad)
     f30:	ff                   	(bad)
     f31:	ff                   	(bad)
     f32:	ff                   	(bad)
     f33:	ff                   	(bad)
     f34:	ff                   	(bad)
     f35:	ff 00                	inc    WORD PTR [bx+si]
     f37:	00 00                	add    BYTE PTR [bx+si],al
     f39:	00 00                	add    BYTE PTR [bx+si],al
     f3b:	01 ff                	add    di,di
     f3d:	ff                   	(bad)
     f3e:	ff                   	(bad)
     f3f:	ff 16 00 00          	call   WORD PTR ds:0x0
     f43:	00 fa                	add    dl,bh
     f45:	03 00                	add    ax,WORD PTR [bx+si]
     f47:	00 00                	add    BYTE PTR [bx+si],al
     f49:	00 00                	add    BYTE PTR [bx+si],al
     f4b:	00 01                	add    BYTE PTR [bx+di],al
     f4d:	00 34                	add    BYTE PTR [si],dh
     f4f:	00 00                	add    BYTE PTR [bx+si],al
     f51:	00 2c                	add    BYTE PTR [si],ch
     f53:	00 00                	add    BYTE PTR [bx+si],al
     f55:	0f 41 0f             	cmovno cx,WORD PTR [bx]
     f58:	00 00                	add    BYTE PTR [bx+si],al
     f5a:	78 0f                	js     0xf6b
     f5c:	b2 00                	mov    dl,0x0
     f5e:	ff                   	(bad)
     f5f:	ff                   	(bad)
     f60:	ff                   	(bad)
     f61:	ff                   	(bad)
     f62:	ff                   	(bad)
     f63:	ff                   	(bad)
     f64:	b8 00 9e             	mov    ax,0x9e00
     f67:	0f fe 0f             	paddd  mm1,QWORD PTR [bx]
     f6a:	ff                   	(bad)
     f6b:	ff                   	(bad)
     f6c:	ff                   	(bad)
     f6d:	ff                   	(bad)
     f6e:	ff                   	(bad)
     f6f:	ff                   	(bad)
     f70:	ff                   	(bad)
     f71:	ff 0c                	dec    WORD PTR [si]
     f73:	00 00                	add    BYTE PTR [bx+si],al
     f75:	00 00                	add    BYTE PTR [bx+si],al
     f77:	00 16 00 00          	add    BYTE PTR ds:0x0,dl
     f7b:	00 4e 03             	add    BYTE PTR [bp+0x3],cl
     f7e:	00 00                	add    BYTE PTR [bx+si],al
     f80:	08 00                	or     BYTE PTR [bx+si],al
     f82:	00 00                	add    BYTE PTR [bx+si],al
     f84:	01 00                	add    WORD PTR [bx+si],ax
     f86:	34 00                	xor    al,0x0
     f88:	00 00                	add    BYTE PTR [bx+si],al
     f8a:	c0 00 00             	rol    BYTE PTR [bx+si],0x0
     f8d:	0f 79 0f             	vmwrite ecx,DWORD PTR [bx]
     f90:	b8 00 b0             	mov    ax,0xb000
     f93:	0f da 00             	pminub mm0,QWORD PTR [bx+si]
     f96:	ff                   	(bad)
     f97:	ff                   	(bad)
     f98:	ff                   	(bad)
     f99:	ff                   	(bad)
     f9a:	ff                   	(bad)
     f9b:	ff e0                	jmp    ax
     f9d:	00 d6                	add    dh,dl
     f9f:	0f fe 0f             	paddd  mm1,QWORD PTR [bx]
     fa2:	ff                   	(bad)
     fa3:	ff                   	(bad)
     fa4:	ff                   	(bad)
     fa5:	ff                   	(bad)
     fa6:	ff                   	(bad)
     fa7:	ff                   	(bad)
     fa8:	ff                   	(bad)
     fa9:	ff 03                	inc    WORD PTR [bp+di]
     fab:	00 b8 00 00          	add    BYTE PTR [bx+si+0x0],bh
     faf:	00 56 00             	add    BYTE PTR [bp+0x0],dl
     fb2:	00 00                	add    BYTE PTR [bx+si],al
     fb4:	47                   	inc    di
     fb5:	04 00                	add    al,0x0
     fb7:	00 00                	add    BYTE PTR [bx+si],al
     fb9:	00 04                	add    BYTE PTR [si],al
     fbb:	00 01                	add    BYTE PTR [bx+di],al
     fbd:	00 34                	add    BYTE PTR [si],dh
     fbf:	00 00                	add    BYTE PTR [bx+si],al
     fc1:	00 dc                	add    ah,bl
     fc3:	00 00                	add    BYTE PTR [bx+si],al
     fc5:	0f b1 0f             	cmpxchg WORD PTR [bx],cx
     fc8:	e0 00                	loopne 0xfca
     fca:	28 10                	sub    BYTE PTR [bx+si],dl
     fcc:	da 04                	fiadd  DWORD PTR [si]
     fce:	ff                   	(bad)
     fcf:	ff                   	(bad)
     fd0:	ff                   	(bad)
     fd1:	ff                   	(bad)
     fd2:	ff                   	(bad)
     fd3:	ff e0                	jmp    ax
     fd5:	04 ff                	add    al,0xff
     fd7:	ff                   	(bad)
     fd8:	fe 0f                	dec    BYTE PTR [bx]
     fda:	ff                   	(bad)
     fdb:	ff                   	(bad)
     fdc:	ff                   	(bad)
     fdd:	ff                   	(bad)
     fde:	ff                   	(bad)
     fdf:	ff                   	(bad)
     fe0:	ff                   	(bad)
     fe1:	ff 2b                	jmp    DWORD PTR [bp+di]
     fe3:	00 e0                	add    al,ah
     fe5:	00 00                	add    BYTE PTR [bx+si],al
     fe7:	00 16 00 00          	add    BYTE PTR ds:0x0,dl
     feb:	00 5a 04             	add    BYTE PTR [bp+si+0x4],bl
     fee:	00 00                	add    BYTE PTR [bx+si],al
     ff0:	00 00                	add    BYTE PTR [bx+si],al
     ff2:	4c                   	dec    sp
     ff3:	00 6f 22             	add    BYTE PTR [bx+0x22],ch
     ff6:	06                   	push   es
     ff7:	00 1a                	add    BYTE PTR [bp+si],bl
     ff9:	00 a7 21 02          	add    BYTE PTR [bx+0x221],ah
     ffd:	00 80 50 20          	add    BYTE PTR [bx+si+0x2050],al
    1001:	00 02                	add    BYTE PTR [bp+si],al
    1003:	00 00                	add    BYTE PTR [bx+si],al
    1005:	00 ff                	add    bh,bh
    1007:	ff 00                	inc    WORD PTR [bx+si]
    1009:	00 a1 01 17          	add    BYTE PTR [bx+di+0x1701],ah
    100d:	23 1c                	and    bx,WORD PTR [si]
    100f:	00 00                	add    BYTE PTR [bx+si],al
    1011:	00 fd                	add    ch,bh
    1013:	ff                   	(bad)
    1014:	fe 0f                	dec    BYTE PTR [bx]
    1016:	ff                   	(bad)
    1017:	ff                   	(bad)
    1018:	ff                   	(bad)
    1019:	ff                   	(bad)
    101a:	ff                   	(bad)
    101b:	ff                   	(bad)
    101c:	ff                   	(bad)
    101d:	ff 00                	inc    WORD PTR [bx+si]
    101f:	00 00                	add    BYTE PTR [bx+si],al
    1021:	00 00                	add    BYTE PTR [bx+si],al
    1023:	01 ff                	add    di,di
    1025:	ff                   	(bad)
    1026:	ff                   	(bad)
    1027:	ff 16 00 00          	call   WORD PTR ds:0x0
    102b:	00 6c 04             	add    BYTE PTR [si+0x4],ch
    102e:	00 00                	add    BYTE PTR [bx+si],al
    1030:	00 00                	add    BYTE PTR [bx+si],al
    1032:	00 00                	add    BYTE PTR [bx+si],al
    1034:	01 00                	add    WORD PTR [bx+si],ax
    1036:	34 00                	xor    al,0x0
    1038:	00 00                	add    BYTE PTR [bx+si],al
    103a:	2c 00                	sub    al,0x0
    103c:	e8 0f 29             	call   0x394e
    103f:	10 00                	adc    BYTE PTR [bx+si],al
    1041:	00 60 10             	add    BYTE PTR [bx+si+0x10],ah
    1044:	06                   	push   es
    1045:	00 ff                	add    bh,bh
    1047:	ff                   	(bad)
    1048:	ff                   	(bad)
    1049:	ff                   	(bad)
    104a:	ff                   	(bad)
    104b:	ff 0c                	dec    WORD PTR [si]
    104d:	00 86 10 fe          	add    BYTE PTR [bp-0x1f0],al
    1051:	0f ff ff             	ud0    di,di
    1054:	ff                   	(bad)
    1055:	ff                   	(bad)
    1056:	ff                   	(bad)
    1057:	ff                   	(bad)
    1058:	ff                   	(bad)
    1059:	ff 03                	inc    WORD PTR [bp+di]
    105b:	00 00                	add    BYTE PTR [bx+si],al
    105d:	00 00                	add    BYTE PTR [bx+si],al
    105f:	00 16 00 00          	add    BYTE PTR ds:0x0,dl
    1063:	00 7e 04             	add    BYTE PTR [bp+0x4],bh
    1066:	00 00                	add    BYTE PTR [bx+si],al
    1068:	00 00                	add    BYTE PTR [bx+si],al
    106a:	00 00                	add    BYTE PTR [bx+si],al
    106c:	01 00                	add    WORD PTR [bx+si],ax
    106e:	34 00                	xor    al,0x0
    1070:	00 00                	add    BYTE PTR [bx+si],al
    1072:	3c 00                	cmp    al,0x0
    1074:	e8 0f 61             	call   0x7186
    1077:	10 0c                	adc    BYTE PTR [si],cl
    1079:	00 ff                	add    bh,bh
    107b:	ff 22                	jmp    WORD PTR [bp+si]
    107d:	00 ff                	add    bh,bh
    107f:	ff                   	(bad)
    1080:	ff                   	(bad)
    1081:	ff                   	(bad)
    1082:	ff                   	(bad)
    1083:	ff 28                	jmp    DWORD PTR [bx+si]
    1085:	00 ff                	add    bh,bh
    1087:	ff                   	(bad)
    1088:	fe 0f                	dec    BYTE PTR [bx]
    108a:	ff                   	(bad)
    108b:	ff                   	(bad)
    108c:	ff                   	(bad)
    108d:	ff                   	(bad)
    108e:	ff                   	(bad)
    108f:	ff                   	(bad)
    1090:	ff                   	(bad)
    1091:	ff 03                	inc    WORD PTR [bp+di]
    1093:	00 0c                	add    BYTE PTR [si],cl
    1095:	00 00                	add    BYTE PTR [bx+si],al
    1097:	00                   	.byte 0

; ===== NE CODE SEGMENT 04 =====
; File offset 0x900; length 0x70C; flags 0x1C10; allocation 0x70C; segment-relative entry offset 0x10 if this is the entry segment.
Disassembly of section .data:

00000000 <.data>:
   0:	35 49 b1             	xor    ax,0xb149
   3:	67 a7                	cmps   WORD PTR ds:[esi],WORD PTR es:[edi]
   5:	4a                   	dec    dx
   6:	1a 00                	sbb    al,BYTE PTR [bx+si]
   8:	c3                   	ret
   9:	4f                   	dec    di
   a:	67 37                	addr32 aaa
   c:	19 68 fe             	sbb    WORD PTR [bx+si-0x2],bp
   f:	ff 61 4b             	jmp    WORD PTR [bx+di+0x4b]
  12:	78 00                	js     0x14
  14:	02 00                	add    al,BYTE PTR [bx+si]
  16:	58                   	pop    ax
  17:	4b                   	dec    bx
  18:	0f 00 00             	sldt   WORD PTR [bx+si]
  1b:	00 fc                	add    ah,bh
  1d:	4f                   	dec    di
  1e:	01 00                	add    WORD PTR [bx+si],ax
  20:	6a 37                	push   0x37
  22:	35 49 b1             	xor    ax,0xb149
  25:	67 a7                	cmps   WORD PTR ds:[esi],WORD PTR es:[edi]
  27:	4a                   	dec    dx
  28:	1a 00                	sbb    al,BYTE PTR [bx+si]
  2a:	c3                   	ret
  2b:	4f                   	dec    di
  2c:	67 37                	addr32 aaa
  2e:	61                   	popa
  2f:	4b                   	dec    bx
  30:	4c                   	dec    sp
  31:	00 00                	add    BYTE PTR [bx+si],al
  33:	00 58 4b             	add    BYTE PTR [bx+si+0x4b],bl
  36:	04 00                	add    al,0x0
  38:	00 00                	add    BYTE PTR [bx+si],al
  3a:	fc                   	cld
  3b:	4f                   	dec    di
  3c:	01 00                	add    WORD PTR [bx+si],ax
  3e:	6a 37                	push   0x37
  40:	35 49 e5             	xor    ax,0xe549
  43:	37                   	aaa
  44:	b0 0e                	mov    al,0xe
  46:	d4 2f                	aam    0x2f
  48:	1c 00                	sbb    al,0x0
  4a:	35 49 b8             	xor    ax,0xb849
  4d:	2c 14                	sub    al,0x14
  4f:	00 9a 38 0a          	add    BYTE PTR [bp+si+0xa38],bl
  53:	00 56 00             	add    BYTE PTR [bp+0x0],dl
  56:	04 00                	add    al,0x0
  58:	5c                   	pop    sp
  59:	2a 2e 2a 00          	sub    ch,BYTE PTR ds:0x2a
  5d:	00 47 3d             	add    BYTE PTR [bx+0x3d],al
  60:	21 2d                	and    WORD PTR [di],bp
  62:	20 00                	and    BYTE PTR [bx+si],al
  64:	50                   	push   ax
  65:	10 d1                	adc    cl,dl
  67:	53                   	push   bx
  68:	9a 2f 24 00 35       	call   0x3500:0x242f
  6d:	49                   	dec    cx
  6e:	34 32                	xor    al,0x32
  70:	24 00                	and    al,0x0
  72:	9a 38 06 00 78       	call   0x7800:0x638
  77:	00 00                	add    BYTE PTR [bx+si],al
  79:	00 00                	add    BYTE PTR [bx+si],al
  7b:	00 ff                	add    bh,bh
  7d:	3d fa 34             	cmp    ax,0x34fa
  80:	a0 00 1f             	mov    al,ds:0x1f00
  83:	49                   	dec    cx
  84:	21 2d                	and    WORD PTR [di],bp
  86:	1c 00                	sbb    al,0x0
  88:	ed                   	in     ax,dx
  89:	37                   	aaa
  8a:	b0 0e                	mov    al,0xe
  8c:	df 40 d4             	fild   WORD PTR [bx+si-0x2c]
  8f:	2f                   	das
  90:	1c 00                	sbb    al,0x0
  92:	1f                   	pop    ds
  93:	49                   	dec    cx
  94:	c6                   	(bad)
  95:	53                   	push   bx
  96:	9a 2f 24 00 35       	call   0x3500:0x242f
  9b:	49                   	dec    cx
  9c:	f8                   	clc
  9d:	35 6e 00             	xor    ax,0x6e
  a0:	35 49 e5             	xor    ax,0xe549
  a3:	37                   	aaa
  a4:	b0 0e                	mov    al,0xe
  a6:	d4 2f                	aam    0x2f
  a8:	26 00 35             	add    BYTE PTR es:[di],dh
  ab:	49                   	dec    cx
  ac:	b8 2c 14             	mov    ax,0x142c
  af:	00 9a 38 0a          	add    BYTE PTR [bp+si+0xa38],bl
  b3:	00 b6 00 04          	add    BYTE PTR [bp+0x400],dh
  b7:	00 5c 2a             	add    BYTE PTR [si+0x2a],bl
  ba:	2e 2a 00             	sub    al,BYTE PTR cs:[bx+si]
  bd:	00 47 3d             	add    BYTE PTR [bx+0x3d],al
  c0:	21 2d                	and    WORD PTR [di],bp
  c2:	20 00                	and    BYTE PTR [bx+si],al
  c4:	50                   	push   ax
  c5:	10 d1                	adc    cl,dl
  c7:	53                   	push   bx
  c8:	9a 2f 24 00 35       	call   0x3500:0x242f
  cd:	49                   	dec    cx
  ce:	34 32                	xor    al,0x32
  d0:	24 00                	and    al,0x0
  d2:	9a 38 06 00 d8       	call   0xd800:0x638
  d7:	00 00                	add    BYTE PTR [bx+si],al
  d9:	00 00                	add    BYTE PTR [bx+si],al
  db:	00 ff                	add    bh,bh
  dd:	3d fa 34             	cmp    ax,0x34fa
  e0:	4e                   	dec    si
  e1:	02 1f                	add    bl,BYTE PTR [bx]
  e3:	49                   	dec    cx
  e4:	34 32                	xor    al,0x32
  e6:	24 00                	and    al,0x0
  e8:	c3                   	ret
  e9:	11 a7 4a 1a          	adc    WORD PTR [bx+0x1a4a],sp
  ed:	00 63 4a             	add    BYTE PTR [bp+di+0x4a],ah
  f0:	05 80 72             	add    ax,0x7280
  f3:	4c                   	dec    sp
  f4:	00 c0                	add    al,al
  f6:	1f                   	pop    ds
  f7:	49                   	dec    cx
  f8:	b8 2c 14             	mov    ax,0x142c
  fb:	00 9a 38 06          	add    BYTE PTR [bp+si+0x638],bl
  ff:	00 02                	add    BYTE PTR [bp+si],al
 101:	01 01                	add    WORD PTR [bx+di],ax
 103:	00 5c 00             	add    BYTE PTR [si+0x0],bl
 106:	47                   	inc    di
 107:	3d 34 32             	cmp    ax,0x3234
 10a:	24 00                	and    al,0x0
 10c:	47                   	inc    di
 10d:	3d e3 53             	cmp    ax,0x53e3
 110:	10 76 c3             	adc    BYTE PTR [bp-0x3d],dh
 113:	11 a7 4a 1a          	adc    WORD PTR [bx+0x1a4a],sp
 117:	00 63 4a             	add    BYTE PTR [bp+di+0x4a],ah
 11a:	07                   	pop    es
 11b:	80 72 4c 00          	xor    BYTE PTR [bp+si+0x4c],0x0
 11f:	c0 1f 49             	rcr    BYTE PTR [bx],0x49
 122:	34 38                	xor    al,0x38
 124:	64 00 b0 0e 21       	add    BYTE PTR fs:[bx+si+0x210e],dh
 129:	2d 26 00             	sub    ax,0x26
 12c:	60                   	pusha
 12d:	41                   	inc    cx
 12e:	21 2d                	and    WORD PTR [di],bp
 130:	1c 00                	sbb    al,0x0
 132:	41                   	inc    cx
 133:	42                   	inc    dx
 134:	38 47 77             	cmp    BYTE PTR [bx+0x77],al
 137:	76 9a                	jbe    0xd3
 139:	38 06 00 3e          	cmp    BYTE PTR ds:0x3e00,al
 13d:	01 01                	add    WORD PTR [bx+di],ax
 13f:	00 25                	add    BYTE PTR [di],ah
 141:	00 47 3d             	add    BYTE PTR [bx+0x3d],al
 144:	c3                   	ret
 145:	11 a7 4a 1a          	adc    WORD PTR [bx+0x1a4a],sp
 149:	00 63 4a             	add    BYTE PTR [bp+di+0x4a],ah
 14c:	10 80 72 4c          	adc    BYTE PTR [bx+si+0x4c72],al
 150:	00 c0                	add    al,al
 152:	1f                   	pop    ds
 153:	49                   	dec    cx
 154:	b8 2c 14             	mov    ax,0x142c
 157:	00 9a 38 06          	add    BYTE PTR [bp+si+0x638],bl
 15b:	00 5e 01             	add    BYTE PTR [bp+0x1],bl
 15e:	01 00                	add    WORD PTR [bx+si],ax
 160:	5c                   	pop    sp
 161:	00 47 3d             	add    BYTE PTR [bx+0x3d],al
 164:	34 32                	xor    al,0x32
 166:	24 00                	and    al,0x0
 168:	47                   	inc    di
 169:	3d b8 2c             	cmp    ax,0x2cb8
 16c:	16                   	push   ss
 16d:	00 9a 38 06          	add    BYTE PTR [bp+si+0x638],bl
 171:	00 74 01             	add    BYTE PTR [si+0x1],dh
 174:	01 00                	add    WORD PTR [bx+si],ax
 176:	5c                   	pop    sp
 177:	00 47 3d             	add    BYTE PTR [bx+0x3d],al
 17a:	34 32                	xor    al,0x32
 17c:	24 00                	and    al,0x0
 17e:	47                   	inc    di
 17f:	3d d7 53             	cmp    ax,0x53d7
 182:	1f                   	pop    ds
 183:	49                   	dec    cx
 184:	c6                   	(bad)
 185:	53                   	push   bx
 186:	9a 2f 24 00 1f       	call   0x1f00:0x242f
 18b:	49                   	dec    cx
 18c:	ed                   	in     ax,dx
 18d:	37                   	aaa
 18e:	b0 0e                	mov    al,0xe
 190:	34 38                	xor    al,0x38
 192:	ec                   	in     al,dx
 193:	13 b0 0e 21          	adc    si,WORD PTR [bx+si+0x210e]
 197:	2d 26 00             	sub    ax,0x26
 19a:	60                   	pusha
 19b:	41                   	inc    cx
 19c:	21 2d                	and    WORD PTR [di],bp
 19e:	1c 00                	sbb    al,0x0
 1a0:	41                   	inc    cx
 1a1:	42                   	inc    dx
 1a2:	df 40 a7             	fild   WORD PTR [bx+si-0x59]
 1a5:	4a                   	dec    dx
 1a6:	1a 00                	sbb    al,BYTE PTR [bx+si]
 1a8:	63 4a 0f             	arpl   WORD PTR [bp+si+0xf],cx
 1ab:	80 72 4c 06          	xor    BYTE PTR [bp+si+0x4c],0x6
 1af:	c0 1f 49             	rcr    BYTE PTR [bx],0x49
 1b2:	b1 67                	mov    cl,0x67
 1b4:	a7                   	cmps   WORD PTR ds:[si],WORD PTR es:[di]
 1b5:	4a                   	dec    dx
 1b6:	1a 00                	sbb    al,BYTE PTR [bx+si]
 1b8:	63 4a 05             	arpl   WORD PTR [bp+si+0x5],cx
 1bb:	80 c3 4f             	add    bl,0x4f
 1be:	67 37                	addr32 aaa
 1c0:	61                   	popa
 1c1:	4b                   	dec    bx
 1c2:	4c                   	dec    sp
 1c3:	00 00                	add    BYTE PTR [bx+si],al
 1c5:	00 58 4b             	add    BYTE PTR [bx+si+0x4b],bl
 1c8:	04 00                	add    al,0x0
 1ca:	00 00                	add    BYTE PTR [bx+si],al
 1cc:	fc                   	cld
 1cd:	4f                   	dec    di
 1ce:	01 00                	add    WORD PTR [bx+si],ax
 1d0:	6a 37                	push   0x37
 1d2:	1f                   	pop    ds
 1d3:	49                   	dec    cx
 1d4:	b1 67                	mov    cl,0x67
 1d6:	a7                   	cmps   WORD PTR ds:[si],WORD PTR es:[di]
 1d7:	4a                   	dec    dx
 1d8:	1a 00                	sbb    al,BYTE PTR [bx+si]
 1da:	63 4a 07             	arpl   WORD PTR [bp+si+0x7],cx
 1dd:	80 c3 4f             	add    bl,0x4f
 1e0:	67 37                	addr32 aaa
 1e2:	61                   	popa
 1e3:	4b                   	dec    bx
 1e4:	4c                   	dec    sp
 1e5:	00 00                	add    BYTE PTR [bx+si],al
 1e7:	00 58 4b             	add    BYTE PTR [bx+si+0x4b],bl
 1ea:	04 00                	add    al,0x0
 1ec:	00 00                	add    BYTE PTR [bx+si],al
 1ee:	fc                   	cld
 1ef:	4f                   	dec    di
 1f0:	01 00                	add    WORD PTR [bx+si],ax
 1f2:	6a 37                	push   0x37
 1f4:	1f                   	pop    ds
 1f5:	49                   	dec    cx
 1f6:	b1 67                	mov    cl,0x67
 1f8:	a7                   	cmps   WORD PTR ds:[si],WORD PTR es:[di]
 1f9:	4a                   	dec    dx
 1fa:	1a 00                	sbb    al,BYTE PTR [bx+si]
 1fc:	63 4a 0f             	arpl   WORD PTR [bp+si+0xf],cx
 1ff:	80 c3 4f             	add    bl,0x4f
 202:	67 37                	addr32 aaa
 204:	61                   	popa
 205:	4b                   	dec    bx
 206:	4c                   	dec    sp
 207:	00 00                	add    BYTE PTR [bx+si],al
 209:	00 58 4b             	add    BYTE PTR [bx+si+0x4b],bl
 20c:	04 00                	add    al,0x0
 20e:	00 00                	add    BYTE PTR [bx+si],al
 210:	fc                   	cld
 211:	4f                   	dec    di
 212:	01 00                	add    WORD PTR [bx+si],ax
 214:	6a 37                	push   0x37
 216:	1f                   	pop    ds
 217:	49                   	dec    cx
 218:	b1 67                	mov    cl,0x67
 21a:	a7                   	cmps   WORD PTR ds:[si],WORD PTR es:[di]
 21b:	4a                   	dec    dx
 21c:	1a 00                	sbb    al,BYTE PTR [bx+si]
 21e:	63 4a 10             	arpl   WORD PTR [bp+si+0x10],cx
 221:	80 c3 4f             	add    bl,0x4f
 224:	67 37                	addr32 aaa
 226:	61                   	popa
 227:	4b                   	dec    bx
 228:	4c                   	dec    sp
 229:	00 00                	add    BYTE PTR [bx+si],al
 22b:	00 58 4b             	add    BYTE PTR [bx+si+0x4b],bl
 22e:	04 00                	add    al,0x0
 230:	00 00                	add    BYTE PTR [bx+si],al
 232:	fc                   	cld
 233:	4f                   	dec    di
 234:	01 00                	add    WORD PTR [bx+si],ax
 236:	6a 37                	push   0x37
 238:	1f                   	pop    ds
 239:	49                   	dec    cx
 23a:	21 2d                	and    WORD PTR [di],bp
 23c:	26 00 ed             	es add ch,ch
 23f:	37                   	aaa
 240:	b0 0e                	mov    al,0xe
 242:	df 40 d4             	fild   WORD PTR [bx+si-0x2c]
 245:	2f                   	das
 246:	26 00 35             	add    BYTE PTR es:[di],dh
 249:	49                   	dec    cx
 24a:	f8                   	clc
 24b:	35 ce 00             	xor    ax,0xce
 24e:	35 49 b1             	xor    ax,0xb149
 251:	67 a7                	cmps   WORD PTR ds:[esi],WORD PTR es:[edi]
 253:	4a                   	dec    dx
 254:	1a 00                	sbb    al,BYTE PTR [bx+si]
 256:	c3                   	ret
 257:	4f                   	dec    di
 258:	67 37                	addr32 aaa
 25a:	61                   	popa
 25b:	4b                   	dec    bx
 25c:	7c 00                	jl     0x25e
 25e:	00 00                	add    BYTE PTR [bx+si],al
 260:	58                   	pop    ax
 261:	4b                   	dec    bx
 262:	10 00                	adc    BYTE PTR [bx+si],al
 264:	00 00                	add    BYTE PTR [bx+si],al
 266:	fc                   	cld
 267:	4f                   	dec    di
 268:	01 00                	add    WORD PTR [bx+si],ax
 26a:	6a 37                	push   0x37
 26c:	4b                   	dec    bx
 26d:	49                   	dec    cx
 26e:	d9 65 5e             	fldenv [di+0x5e]
 271:	0e                   	push   cs
 272:	5b                   	pop    bx
 273:	0e                   	push   cs
 274:	4b                   	dec    bx
 275:	49                   	dec    cx
 276:	9a 38 06 00 7c       	call   0x7c00:0x638
 27b:	02 00                	add    al,BYTE PTR [bx+si]
 27d:	00 00                	add    BYTE PTR [bx+si],al
 27f:	00 36 31 2e          	add    BYTE PTR ds:0x2e31,dh
 283:	00 35                	add    BYTE PTR [di],dh
 285:	49                   	dec    cx
 286:	b6 7e                	mov    dh,0x7e
 288:	fe                   	(bad)
 289:	ff 35                	push   WORD PTR [di]
 28b:	49                   	dec    cx
 28c:	e9 35 1f             	jmp    0x21c4
 28f:	49                   	dec    cx
 290:	ed                   	in     ax,dx
 291:	37                   	aaa
 292:	7b 0e                	jnp    0x2a2
 294:	80 2c 2a             	sub    BYTE PTR [si],0x2a
 297:	00 50 10             	add    BYTE PTR [bx+si+0x10],dl
 29a:	6d                   	ins    WORD PTR es:[di],dx
 29b:	37                   	aaa
 29c:	19 36 bb 11          	sbb    WORD PTR ds:0x11bb,si
 2a0:	a3 10 9a             	mov    ds:0x9a10,ax
 2a3:	2f                   	das
 2a4:	30 00                	xor    BYTE PTR [bx+si],al
 2a6:	1f                   	pop    ds
 2a7:	49                   	dec    cx
 2a8:	ce                   	into
 2a9:	19 e5                	sbb    bp,sp
 2ab:	37                   	aaa
 2ac:	b9 39 ce             	mov    cx,0xce39
 2af:	49                   	dec    cx
 2b0:	15 35 7c             	adc    ax,0x7c35
 2b3:	03 35                	add    si,WORD PTR [di]
 2b5:	49                   	dec    cx
 2b6:	34 32                	xor    al,0x32
 2b8:	30 00                	xor    BYTE PTR [bx+si],al
 2ba:	9a 38 06 00 c0       	call   0xc000:0x638
 2bf:	02 01                	add    al,BYTE PTR [bx+di]
 2c1:	00 20                	add    BYTE PTR [bx+si],ah
 2c3:	00 f6                	add    dh,dh
 2c5:	3d ce 49             	cmp    ax,0x49ce
 2c8:	34 32                	xor    al,0x32
 2ca:	30 00                	xor    BYTE PTR [bx+si],al
 2cc:	22 38                	and    bh,BYTE PTR [bx+si]
 2ce:	c9                   	leave
 2cf:	74 f6                	je     0x2c7
 2d1:	3d ce 49             	cmp    ax,0x49ce
 2d4:	f2 39 34             	repnz cmp WORD PTR [si],si
 2d7:	32 30                	xor    dh,BYTE PTR [bx+si]
 2d9:	00 34                	add    BYTE PTR [si],dh
 2db:	38 0d                	cmp    BYTE PTR [di],cl
 2dd:	00 c9                	add    cl,cl
 2df:	74 f6                	je     0x2d7
 2e1:	3d ce 49             	cmp    ax,0x49ce
 2e4:	f2 39 34             	repnz cmp WORD PTR [si],si
 2e7:	32 30                	xor    dh,BYTE PTR [bx+si]
 2e9:	00 28                	add    BYTE PTR [bx+si],ch
 2eb:	38 c9                	cmp    cl,cl
 2ed:	74 f6                	je     0x2e5
 2ef:	3d ce 49             	cmp    ax,0x49ce
 2f2:	f2 39 ce             	repnz cmp si,cx
 2f5:	49                   	dec    cx
 2f6:	dc 39                	fdivr  QWORD PTR [bx+di]
 2f8:	f7 34                	div    WORD PTR [si]
 2fa:	8e 02                	mov    es,WORD PTR [bp+si]
 2fc:	35 49 e9             	xor    ax,0xe949
 2ff:	35 1f 49             	xor    ax,0x491f
 302:	b8 2c 2e             	mov    ax,0x2e2c
 305:	00 34                	add    BYTE PTR [si],dh
 307:	32 30                	xor    dh,BYTE PTR [bx+si]
 309:	00 47 3d             	add    BYTE PTR [bx+0x3d],al
 30c:	36 31 2e 00 1f       	xor    WORD PTR ss:0x1f00,bp
 311:	49                   	dec    cx
 312:	ed                   	in     ax,dx
 313:	37                   	aaa
 314:	7b 0e                	jnp    0x324
 316:	80 2c 2a             	sub    BYTE PTR [si],0x2a
 319:	00 50 10             	add    BYTE PTR [bx+si+0x10],dl
 31c:	6d                   	ins    WORD PTR es:[di],dx
 31d:	37                   	aaa
 31e:	19 36 bb 11          	sbb    WORD PTR ds:0x11bb,si
 322:	a3 10 9a             	mov    ds:0x9a10,ax
 325:	2f                   	das
 326:	30 00                	xor    BYTE PTR [bx+si],al
 328:	1f                   	pop    ds
 329:	49                   	dec    cx
 32a:	ce                   	into
 32b:	19 e5                	sbb    bp,sp
 32d:	37                   	aaa
 32e:	b9 39 ce             	mov    cx,0xce39
 331:	49                   	dec    cx
 332:	15 35 7c             	adc    ax,0x7c35
 335:	03 35                	add    si,WORD PTR [di]
 337:	49                   	dec    cx
 338:	34 32                	xor    al,0x32
 33a:	30 00                	xor    BYTE PTR [bx+si],al
 33c:	9a 38 06 00 42       	call   0x4200:0x638
 341:	03 01                	add    ax,WORD PTR [bx+di]
 343:	00 20                	add    BYTE PTR [bx+si],ah
 345:	00 f6                	add    dh,dh
 347:	3d ce 49             	cmp    ax,0x49ce
 34a:	34 32                	xor    al,0x32
 34c:	30 00                	xor    BYTE PTR [bx+si],al
 34e:	34 38                	xor    al,0x38
 350:	0d 00 c9             	or     ax,0xc900
 353:	74 f6                	je     0x34b
 355:	3d ce 49             	cmp    ax,0x49ce
 358:	f2 39 34             	repnz cmp WORD PTR [si],si
 35b:	32 30                	xor    dh,BYTE PTR [bx+si]
 35d:	00 22                	add    BYTE PTR [bp+si],ah
 35f:	38 c9                	cmp    cl,cl
 361:	74 f6                	je     0x359
 363:	3d ce 49             	cmp    ax,0x49ce
 366:	f2 39 34             	repnz cmp WORD PTR [si],si
 369:	32 30                	xor    dh,BYTE PTR [bx+si]
 36b:	00 28                	add    BYTE PTR [bx+si],ch
 36d:	38 c9                	cmp    cl,cl
 36f:	74 f6                	je     0x367
 371:	3d ce 49             	cmp    ax,0x49ce
 374:	f2 39 ce             	repnz cmp si,cx
 377:	49                   	dec    cx
 378:	f7 34                	div    WORD PTR [si]
 37a:	00 03                	add    BYTE PTR [bp+di],al
 37c:	65 49                	gs dec cx
 37e:	ff                   	(bad)
 37f:	ff                   	(bad)
 380:	ff                   	(bad)
 381:	ff 4b 49             	dec    WORD PTR [bp+di+0x49]
 384:	d9 65 5e             	fldenv [di+0x5e]
 387:	0e                   	push   cs
 388:	5b                   	pop    bx
 389:	0e                   	push   cs
 38a:	35 49 87             	xor    ax,0x8749
 38d:	53                   	push   bx
 38e:	9a 2f 32 00 35       	call   0x3500:0x322f
 393:	49                   	dec    cx
 394:	87 53 f8             	xchg   WORD PTR [bp+di-0x8],dx
 397:	2d 06 00             	sub    ax,0x6
 39a:	35 49 87             	xor    ax,0x8749
 39d:	53                   	push   bx
 39e:	f8                   	clc
 39f:	2d 08 00             	sub    ax,0x8
 3a2:	35 49 13             	xor    ax,0x1349
 3a5:	36 b0 0e             	ss mov al,0xe
 3a8:	d4 2f                	aam    0x2f
 3aa:	34 00                	xor    al,0x0
 3ac:	35 49 e5             	xor    ax,0xe549
 3af:	37                   	aaa
 3b0:	b0 0e                	mov    al,0xe
 3b2:	25 2e 0a             	and    ax,0xa2e
 3b5:	00 35                	add    BYTE PTR [di],dh
 3b7:	49                   	dec    cx
 3b8:	e5 37                	in     ax,0x37
 3ba:	b0 0e                	mov    al,0xe
 3bc:	25 2e 10             	and    ax,0x102e
 3bf:	00 35                	add    BYTE PTR [di],dh
 3c1:	49                   	dec    cx
 3c2:	e5 37                	in     ax,0x37
 3c4:	b0 0e                	mov    al,0xe
 3c6:	25 2e 12             	and    ax,0x122e
 3c9:	00 35                	add    BYTE PTR [di],dh
 3cb:	49                   	dec    cx
 3cc:	b6 7e                	mov    dh,0x7e
 3ce:	fe                   	(bad)
 3cf:	ff 35                	push   WORD PTR [di]
 3d1:	49                   	dec    cx
 3d2:	9a 38 0c 00 d8       	call   0xd800:0xc38
 3d7:	03 07                	add    ax,WORD PTR [bx]
 3d9:	00 70 6d             	add    BYTE PTR [bx+si+0x6d],dh
 3dc:	32 2e 63 6e          	xor    ch,BYTE PTR ds:0x6e63
 3e0:	66 00 21             	data32 add BYTE PTR [bx+di],ah
 3e3:	2d 34 00             	sub    ax,0x34
 3e6:	50                   	push   ax
 3e7:	10 3b                	adc    BYTE PTR [bp+di],bh
 3e9:	37                   	aaa
 3ea:	01 00                	add    WORD PTR [bx+si],ax
 3ec:	35 49 ce             	xor    ax,0xce49
 3ef:	19 e5                	sbb    bp,sp
 3f1:	37                   	aaa
 3f2:	b9 39 ce             	mov    cx,0xce39
 3f5:	49                   	dec    cx
 3f6:	15 35 56             	adc    ax,0x5635
 3f9:	05 35 49             	add    ax,0x4935
 3fc:	ed                   	in     ax,dx
 3fd:	37                   	aaa
 3fe:	b0 0e                	mov    al,0xe
 400:	25 2e 0a             	and    ax,0xa2e
 403:	00 35                	add    BYTE PTR [di],dh
 405:	49                   	dec    cx
 406:	e5 37                	in     ax,0x37
 408:	d7                   	xlat   BYTE PTR ds:[bx]
 409:	19 35                	sbb    WORD PTR [di],si
 40b:	49                   	dec    cx
 40c:	b6 7e                	mov    dh,0x7e
 40e:	fe                   	(bad)
 40f:	ff 35                	push   WORD PTR [di]
 411:	49                   	dec    cx
 412:	ce                   	into
 413:	19 e5                	sbb    bp,sp
 415:	37                   	aaa
 416:	b9 39 ce             	mov    cx,0xce39
 419:	49                   	dec    cx
 41a:	15 35 44             	adc    ax,0x4435
 41d:	05 be 48             	add    ax,0x48be
 420:	46                   	inc    si
 421:	05 ff ff             	add    ax,0xffff
 424:	04 00                	add    al,0x0
 426:	4b                   	dec    bx
 427:	49                   	dec    cx
 428:	ce                   	into
 429:	19 e5                	sbb    bp,sp
 42b:	37                   	aaa
 42c:	b9 39 ce             	mov    cx,0xce39
 42f:	49                   	dec    cx
 430:	15 35 44             	adc    ax,0x4435
 433:	05 35 49             	add    ax,0x4935
 436:	0f 32                	rdmsr
 438:	34 00                	xor    al,0x0
 43a:	34 32                	xor    al,0x32
 43c:	38 00                	cmp    BYTE PTR [bx+si],al
 43e:	e0 62                	loopne 0x4a2
 440:	02 00                	add    al,BYTE PTR [bx+si]
 442:	00 01                	add    BYTE PTR [bx+di],al
 444:	35 49 34             	xor    ax,0x3449
 447:	32 38                	xor    bh,BYTE PTR [bx+si]
 449:	00 ed                	add    ch,ch
 44b:	37                   	aaa
 44c:	7b 0e                	jnp    0x45c
 44e:	ed                   	in     ax,dx
 44f:	37                   	aaa
 450:	7b 0e                	jnp    0x460
 452:	bc 75 9a             	mov    sp,0x9a75
 455:	38 06 00 5a          	cmp    BYTE PTR ds:0x5a00,al
 459:	04 01                	add    al,0x1
 45b:	00 23                	add    BYTE PTR [bp+di],ah
 45d:	00 f6                	add    dh,dh
 45f:	3d 00 35             	cmp    ax,0x3500
 462:	7e 04                	jle    0x468
 464:	1f                   	pop    ds
 465:	49                   	dec    cx
 466:	21 2d                	and    WORD PTR [di],bp
 468:	34 00                	xor    al,0x0
 46a:	50                   	push   ax
 46b:	10 6d 37             	adc    BYTE PTR [di+0x37],ch
 46e:	92                   	xchg   dx,ax
 46f:	36 34 32             	ss xor al,0x32
 472:	38 00                	cmp    BYTE PTR [bx+si],al
 474:	b6 36                	mov    dh,0x36
 476:	8c 36 35 49          	mov    WORD PTR ds:0x4935,?
 47a:	fe                   	(bad)
 47b:	35 3e 05             	xor    ax,0x53e
 47e:	1f                   	pop    ds
 47f:	49                   	dec    cx
 480:	34 32                	xor    al,0x32
 482:	38 00                	cmp    BYTE PTR [bx+si],al
 484:	ed                   	in     ax,dx
 485:	37                   	aaa
 486:	7b 0e                	jnp    0x496
 488:	0a 38                	or     bh,BYTE PTR [bx+si]
 48a:	7b 0e                	jnp    0x49a
 48c:	bc 75 9a             	mov    sp,0x9a75
 48f:	38 0a                	cmp    BYTE PTR [bp+si],cl
 491:	00 94 04 05          	add    BYTE PTR [si+0x504],dl
 495:	00 4d 55             	add    BYTE PTR [di+0x55],cl
 498:	53                   	push   bx
 499:	49                   	dec    cx
 49a:	43                   	inc    bx
 49b:	00 f6                	add    dh,dh
 49d:	3d 00 35             	cmp    ax,0x3500
 4a0:	d6                   	(bad)
 4a1:	04 06                	add    al,0x6
 4a3:	49                   	dec    cx
 4a4:	0f 32                	rdmsr
 4a6:	34 00                	xor    al,0x0
 4a8:	34 32                	xor    al,0x32
 4aa:	38 00                	cmp    BYTE PTR [bx+si],al
 4ac:	e0 62                	loopne 0x510
 4ae:	02 00                	add    al,BYTE PTR [bx+si]
 4b0:	00 01                	add    BYTE PTR [bx+di],al
 4b2:	06                   	push   es
 4b3:	49                   	dec    cx
 4b4:	0f 32                	rdmsr
 4b6:	34 00                	xor    al,0x0
 4b8:	34 32                	xor    al,0x32
 4ba:	38 00                	cmp    BYTE PTR [bx+si],al
 4bc:	e0 62                	loopne 0x520
 4be:	02 00                	add    al,BYTE PTR [bx+si]
 4c0:	00 01                	add    BYTE PTR [bx+di],al
 4c2:	06                   	push   es
 4c3:	49                   	dec    cx
 4c4:	34 32                	xor    al,0x32
 4c6:	38 00                	cmp    BYTE PTR [bx+si],al
 4c8:	a2 76 02             	mov    ds:0x276,al
 4cb:	11 25                	adc    WORD PTR [di],sp
 4cd:	2e 10 00             	adc    BYTE PTR cs:[bx+si],al
 4d0:	1f                   	pop    ds
 4d1:	49                   	dec    cx
 4d2:	3e 1f                	ds pop ds
 4d4:	3a 05                	cmp    al,BYTE PTR [di]
 4d6:	34 32                	xor    al,0x32
 4d8:	38 00                	cmp    BYTE PTR [bx+si],al
 4da:	ed                   	in     ax,dx
 4db:	37                   	aaa
 4dc:	7b 0e                	jnp    0x4ec
 4de:	fe                   	(bad)
 4df:	37                   	aaa
 4e0:	7b 0e                	jnp    0x4f0
 4e2:	bc 75 9a             	mov    sp,0x9a75
 4e5:	38 08                	cmp    BYTE PTR [bx+si],cl
 4e7:	00 ea                	add    dl,ch
 4e9:	04 03                	add    al,0x3
 4eb:	00 45 4d             	add    BYTE PTR [di+0x4d],al
 4ee:	53                   	push   bx
 4ef:	00 f6                	add    dh,dh
 4f1:	3d fd 34             	cmp    ax,0x34fd
 4f4:	3a 05                	cmp    al,BYTE PTR [di]
 4f6:	06                   	push   es
 4f7:	49                   	dec    cx
 4f8:	0f 32                	rdmsr
 4fa:	34 00                	xor    al,0x0
 4fc:	34 32                	xor    al,0x32
 4fe:	38 00                	cmp    BYTE PTR [bx+si],al
 500:	e0 62                	loopne 0x564
 502:	02 00                	add    al,BYTE PTR [bx+si]
 504:	00 01                	add    BYTE PTR [bx+di],al
 506:	06                   	push   es
 507:	49                   	dec    cx
 508:	0f 32                	rdmsr
 50a:	34 00                	xor    al,0x0
 50c:	34 32                	xor    al,0x32
 50e:	38 00                	cmp    BYTE PTR [bx+si],al
 510:	e0 62                	loopne 0x574
 512:	02 00                	add    al,BYTE PTR [bx+si]
 514:	00 01                	add    BYTE PTR [bx+di],al
 516:	06                   	push   es
 517:	49                   	dec    cx
 518:	34 32                	xor    al,0x32
 51a:	38 00                	cmp    BYTE PTR [bx+si],al
 51c:	a2 76 49             	mov    ds:0x4976,al
 51f:	0f 88 37 3d          	js     0x425a
 523:	3c 00                	cmp    al,0x0
 525:	35 36 05             	xor    ax,0x536
 528:	f0 48                	lock dec ax
 52a:	ed                   	in     ax,dx
 52b:	37                   	aaa
 52c:	b0 0e                	mov    al,0xe
 52e:	25 2e 12             	and    ax,0x122e
 531:	00 06 49 ec          	add    BYTE PTR ds:0xec49,al
 535:	35 1f 49             	xor    ax,0x491f
 538:	ec                   	in     al,dx
 539:	35 35 49             	xor    ax,0x4935
 53c:	ec                   	in     al,dx
 53d:	35 35 49             	xor    ax,0x4935
 540:	41                   	inc    cx
 541:	1f                   	pop    ds
 542:	1e                   	push   ds
 543:	04 65                	add    al,0x65
 545:	49                   	dec    cx
 546:	58                   	pop    ax
 547:	05 ff ff             	add    ax,0xffff
 54a:	35 49 21             	xor    ax,0x2149
 54d:	2d 34 00             	sub    ax,0x34
 550:	50                   	push   ax
 551:	10 31                	adc    BYTE PTR [bx+di],dh
 553:	36 01 00             	add    WORD PTR ss:[bx+si],ax
 556:	65 49                	gs dec cx
 558:	e8 05 ff             	call   0x460
 55b:	ff 35                	push   WORD PTR [di]
 55d:	49                   	dec    cx
 55e:	b6 7e                	mov    dh,0x7e
 560:	ff                   	(bad)
 561:	ff 35                	push   WORD PTR [di]
 563:	49                   	dec    cx
 564:	13 36 b0 0e          	adc    si,WORD PTR ds:0xeb0
 568:	d4 2f                	aam    0x2f
 56a:	34 00                	xor    al,0x0
 56c:	35 49 e5             	xor    ax,0xe549
 56f:	37                   	aaa
 570:	b0 0e                	mov    al,0xe
 572:	25 2e 0c             	and    ax,0xc2e
 575:	00 35                	add    BYTE PTR [di],dh
 577:	49                   	dec    cx
 578:	b6 7e                	mov    dh,0x7e
 57a:	fe                   	(bad)
 57b:	ff 35                	push   WORD PTR [di]
 57d:	49                   	dec    cx
 57e:	9a 38 0c 00 84       	call   0x8400:0xc38
 583:	05 07 00             	add    ax,0x7
 586:	70 6d                	jo     0x5f5
 588:	32 2e 62 61          	xor    ch,BYTE PTR ds:0x6162
 58c:	74 00                	je     0x58e
 58e:	21 2d                	and    WORD PTR [di],bp
 590:	34 00                	xor    al,0x0
 592:	50                   	push   ax
 593:	10 3b                	adc    BYTE PTR [bp+di],bh
 595:	37                   	aaa
 596:	01 00                	add    WORD PTR [bx+si],ax
 598:	35 49 ce             	xor    ax,0xce49
 59b:	19 e5                	sbb    bp,sp
 59d:	37                   	aaa
 59e:	b9 39 ce             	mov    cx,0xce39
 5a1:	49                   	dec    cx
 5a2:	15 35 fa             	adc    ax,0xfa35
 5a5:	05 35 49             	add    ax,0x4935
 5a8:	ed                   	in     ax,dx
 5a9:	37                   	aaa
 5aa:	b0 0e                	mov    al,0xe
 5ac:	25 2e 0c             	and    ax,0xc2e
 5af:	00 35                	add    BYTE PTR [di],dh
 5b1:	49                   	dec    cx
 5b2:	b6 7e                	mov    dh,0x7e
 5b4:	fe                   	(bad)
 5b5:	ff 35                	push   WORD PTR [di]
 5b7:	49                   	dec    cx
 5b8:	0f 32                	rdmsr
 5ba:	34 00                	xor    al,0x0
 5bc:	34 32                	xor    al,0x32
 5be:	38 00                	cmp    BYTE PTR [bx+si],al
 5c0:	e0 62                	loopne 0x624
 5c2:	02 00                	add    al,BYTE PTR [bx+si]
 5c4:	00 01                	add    BYTE PTR [bx+di],al
 5c6:	35 49 0f             	xor    ax,0xf49
 5c9:	32 34                	xor    dh,BYTE PTR [si]
 5cb:	00 7d 31             	add    BYTE PTR [di+0x31],bh
 5ce:	06                   	push   es
 5cf:	00 e0                	add    al,ah
 5d1:	62 02                	bound  ax,DWORD PTR [bp+si]
 5d3:	00 00                	add    BYTE PTR [bx+si],al
 5d5:	01 35                	add    WORD PTR [di],si
 5d7:	49                   	dec    cx
 5d8:	0f 32                	rdmsr
 5da:	34 00                	xor    al,0x0
 5dc:	7d 31                	jge    0x60f
 5de:	08 00                	or     BYTE PTR [bx+si],al
 5e0:	e0 62                	loopne 0x644
 5e2:	02 00                	add    al,BYTE PTR [bx+si]
 5e4:	00 01                	add    BYTE PTR [bx+di],al
 5e6:	65 49                	gs dec cx
 5e8:	fc                   	cld
 5e9:	05 ff ff             	add    ax,0xffff
 5ec:	35 49 21             	xor    ax,0x2149
 5ef:	2d 34 00             	sub    ax,0x34
 5f2:	50                   	push   ax
 5f3:	10 6d 37             	adc    BYTE PTR [di+0x37],ch
 5f6:	31 36 01 00          	xor    WORD PTR ds:0x1,si
 5fa:	65 49                	gs dec cx
 5fc:	64 06                	fs push es
 5fe:	ff                   	(bad)
 5ff:	ff 35                	push   WORD PTR [di]
 601:	49                   	dec    cx
 602:	b6 7e                	mov    dh,0x7e
 604:	ff                   	(bad)
 605:	ff 35                	push   WORD PTR [di]
 607:	49                   	dec    cx
 608:	e5 37                	in     ax,0x37
 60a:	b0 0e                	mov    al,0xe
 60c:	25 2e 0e             	and    ax,0xe2e
 60f:	00 35                	add    BYTE PTR [di],dh
 611:	49                   	dec    cx
 612:	13 36 b0 0e          	adc    si,WORD PTR ds:0xeb0
 616:	d4 2f                	aam    0x2f
 618:	34 00                	xor    al,0x0
 61a:	35 49 b6             	xor    ax,0xb649
 61d:	7e fe                	jle    0x61d
 61f:	ff 35                	push   WORD PTR [di]
 621:	49                   	dec    cx
 622:	9a 38 0c 00 28       	call   0x2800:0xc38
 627:	06                   	push   es
 628:	07                   	pop    es
 629:	00 70 6d             	add    BYTE PTR [bx+si+0x6d],dh
 62c:	32 2e 65 78          	xor    ch,BYTE PTR ds:0x7865
 630:	65 00 21             	add    BYTE PTR gs:[bx+di],ah
 633:	2d 34 00             	sub    ax,0x34
 636:	50                   	push   ax
 637:	10 3b                	adc    BYTE PTR [bp+di],bh
 639:	37                   	aaa
 63a:	01 00                	add    WORD PTR [bx+si],ax
 63c:	35 49 ce             	xor    ax,0xce49
 63f:	19 e5                	sbb    bp,sp
 641:	37                   	aaa
 642:	b9 39 ce             	mov    cx,0xce39
 645:	49                   	dec    cx
 646:	15 35 62             	adc    ax,0x6235
 649:	06                   	push   es
 64a:	35 49 ed             	xor    ax,0xed49
 64d:	37                   	aaa
 64e:	b0 0e                	mov    al,0xe
 650:	25 2e 0e             	and    ax,0xe2e
 653:	00 35                	add    BYTE PTR [di],dh
 655:	49                   	dec    cx
 656:	21 2d                	and    WORD PTR [di],bp
 658:	34 00                	xor    al,0x0
 65a:	50                   	push   ax
 65b:	10 6d 37             	adc    BYTE PTR [di+0x37],ch
 65e:	31 36 01 00          	xor    WORD PTR ds:0x1,si
 662:	65 49                	gs dec cx
 664:	ff                   	(bad)
 665:	ff                   	(bad)
 666:	ff                   	(bad)
 667:	ff 35                	push   WORD PTR [di]
 669:	49                   	dec    cx
 66a:	b6 7e                	mov    dh,0x7e
 66c:	ff                   	(bad)
 66d:	ff 35                	push   WORD PTR [di]
 66f:	49                   	dec    cx
 670:	15 2b 0a             	adc    ax,0xa2b
 673:	00 15                	add    BYTE PTR [di],dl
 675:	2b 0e 00 fd          	sub    cx,WORD PTR ds:0xfd00
 679:	42                   	inc    dx
 67a:	b7 34                	mov    bh,0x34
 67c:	a6                   	cmps   BYTE PTR ds:[si],BYTE PTR es:[di]
 67d:	06                   	push   es
 67e:	1f                   	pop    ds
 67f:	49                   	dec    cx
 680:	b1 67                	mov    cl,0x67
 682:	a7                   	cmps   WORD PTR ds:[si],WORD PTR es:[di]
 683:	4a                   	dec    dx
 684:	3c 00                	cmp    al,0x0
 686:	c3                   	ret
 687:	4f                   	dec    di
 688:	67 37                	addr32 aaa
 68a:	19 68 fe             	sbb    WORD PTR [bx+si-0x2],bp
 68d:	ff 61 4b             	jmp    WORD PTR [bx+di+0x4b]
 690:	78 00                	js     0x692
 692:	02 00                	add    al,BYTE PTR [bx+si]
 694:	58                   	pop    ax
 695:	4b                   	dec    bx
 696:	0f 00 00             	sldt   WORD PTR [bx+si]
 699:	00 fc                	add    ah,bh
 69b:	4f                   	dec    di
 69c:	01 00                	add    WORD PTR [bx+si],ax
 69e:	6a 37                	push   0x37
 6a0:	35 49 3e             	xor    ax,0x3e49
 6a3:	1f                   	pop    ds
 6a4:	02 07                	add    al,BYTE PTR [bx]
 6a6:	15 2b 0a             	adc    ax,0xa2b
 6a9:	00 15                	add    BYTE PTR [di],dl
 6ab:	2b 0c                	sub    cx,WORD PTR [si]
 6ad:	00 fd                	add    ch,bh
 6af:	42                   	inc    dx
 6b0:	b1 34                	mov    cl,0x34
 6b2:	dc 06 1f 49          	fadd   QWORD PTR ds:0x491f
 6b6:	b1 67                	mov    cl,0x67
 6b8:	a7                   	cmps   WORD PTR ds:[si],WORD PTR es:[di]
 6b9:	4a                   	dec    dx
 6ba:	40                   	inc    ax
 6bb:	00 c3                	add    bl,al
 6bd:	4f                   	dec    di
 6be:	67 37                	addr32 aaa
 6c0:	19 68 fe             	sbb    WORD PTR [bx+si-0x2],bp
 6c3:	ff 61 4b             	jmp    WORD PTR [bx+di+0x4b]
 6c6:	78 00                	js     0x6c8
 6c8:	02 00                	add    al,BYTE PTR [bx+si]
 6ca:	58                   	pop    ax
 6cb:	4b                   	dec    bx
 6cc:	0f 00 00             	sldt   WORD PTR [bx+si]
 6cf:	00 fc                	add    ah,bh
 6d1:	4f                   	dec    di
 6d2:	01 00                	add    WORD PTR [bx+si],ax
 6d4:	6a 37                	push   0x37
 6d6:	35 49 fe             	xor    ax,0xfe49
 6d9:	35 02 07             	xor    ax,0x702
 6dc:	1f                   	pop    ds
 6dd:	49                   	dec    cx
 6de:	b1 67                	mov    cl,0x67
 6e0:	a7                   	cmps   WORD PTR ds:[si],WORD PTR es:[di]
 6e1:	4a                   	dec    dx
 6e2:	44                   	inc    sp
 6e3:	00 c3                	add    bl,al
 6e5:	4f                   	dec    di
 6e6:	67 37                	addr32 aaa
 6e8:	19 68 fe             	sbb    WORD PTR [bx+si-0x2],bp
 6eb:	ff 61 4b             	jmp    WORD PTR [bx+di+0x4b]
 6ee:	78 00                	js     0x6f0
 6f0:	02 00                	add    al,BYTE PTR [bx+si]
 6f2:	58                   	pop    ax
 6f3:	4b                   	dec    bx
 6f4:	0f 00 00             	sldt   WORD PTR [bx+si]
 6f7:	00 fc                	add    ah,bh
 6f9:	4f                   	dec    di
 6fa:	01 00                	add    WORD PTR [bx+si],ax
 6fc:	6a 37                	push   0x37
 6fe:	35 49 ec             	xor    ax,0xec49
 701:	35 4b 49             	xor    ax,0x494b
 704:	d9 65 e4             	fldenv [di-0x1c]
 707:	48                   	dec    ax
 708:	5e                   	pop    si
 709:	0e                   	push   cs
 70a:	5b                   	pop    bx
 70b:	0e                   	push   cs

; ===== NE CODE SEGMENT 05 =====
; File offset 0x1100; length 0x1DE4; flags 0x1C10; allocation 0x1DE4; segment-relative entry offset 0x10 if this is the entry segment.
Disassembly of section .data:

00000000 <.data>:
       0:	35 49 b6             	xor    ax,0xb649
       3:	7e 4a                	jle    0x4f
       5:	01 35                	add    WORD PTR [di],si
       7:	49                   	dec    cx
       8:	13 36 38 2f          	adc    si,WORD PTR ds:0x2f38
       c:	48                   	dec    ax
       d:	00 35                	add    BYTE PTR [di],dh
       f:	49                   	dec    cx
      10:	9a 38 14 00 16       	call   0x1600:0x1438
      15:	00 0f                	add    BYTE PTR [bx],cl
      17:	00 43 3a             	add    BYTE PTR [bp+di+0x3a],al
      1a:	5c                   	pop    sp
      1b:	41                   	inc    cx
      1c:	55                   	push   bp
      1d:	54                   	push   sp
      1e:	4f                   	dec    di
      1f:	45                   	inc    bp
      20:	58                   	pop    ax
      21:	45                   	inc    bp
      22:	43                   	inc    bx
      23:	2e 42                	cs inc dx
      25:	41                   	inc    cx
      26:	54                   	push   sp
      27:	00 a2 2c 48          	add    BYTE PTR [bp+si+0x482c],ah
      2b:	00 3b                	add    BYTE PTR [bp+di],bh
      2d:	37                   	aaa
      2e:	01 00                	add    WORD PTR [bx+si],ax
      30:	35 49 e5             	xor    ax,0xe549
      33:	37                   	aaa
      34:	38 2f                	cmp    BYTE PTR [bx],ch
      36:	4a                   	dec    dx
      37:	00 35                	add    BYTE PTR [di],dh
      39:	49                   	dec    cx
      3a:	a2 2c 4a             	mov    ds:0x4a2c,al
      3d:	00 dc                	add    ah,bl
      3f:	39 a2 2c 48          	cmp    WORD PTR [bp+si+0x482c],sp
      43:	00 07                	add    BYTE PTR [bx],al
      45:	36 dc 39             	fdivr  QWORD PTR ss:[bx+di]
      48:	e7 39                	out    0x39,ax
      4a:	f4                   	hlt
      4b:	34 e0                	xor    al,0xe0
      4d:	00 1f                	add    BYTE PTR [bx],bl
      4f:	49                   	dec    cx
      50:	a2 2c 48             	mov    ds:0x482c,al
      53:	00 6d 37             	add    BYTE PTR [di+0x37],ch
      56:	92                   	xchg   dx,ax
      57:	36 34 32             	ss xor al,0x32
      5a:	4c                   	dec    sp
      5b:	00 02                	add    BYTE PTR [bp+si],al
      5d:	37                   	aaa
      5e:	00 00                	add    BYTE PTR [bx+si],al
      60:	1f                   	pop    ds
      61:	49                   	dec    cx
      62:	ed                   	in     ax,dx
      63:	37                   	aaa
      64:	7b 0e                	jnp    0x74
      66:	34 32                	xor    al,0x32
      68:	4c                   	dec    sp
      69:	00 9c 76 c3          	add    BYTE PTR [si-0x3c8a],bl
      6d:	11 9a 38 08          	adc    WORD PTR [bp+si+0x838],bx
      71:	00 74 00             	add    BYTE PTR [si+0x0],dh
      74:	03 00                	add    ax,WORD PTR [bx+si]
      76:	52                   	push   dx
      77:	45                   	inc    bp
      78:	4d                   	dec    bp
      79:	00 c3                	add    bl,al
      7b:	11 35                	adc    WORD PTR [di],si
      7d:	75 e5                	jne    0x64
      7f:	37                   	aaa
      80:	b0 0e                	mov    al,0xe
      82:	68 44 ed             	push   0xed44
      85:	37                   	aaa
      86:	7b 0e                	jnp    0x96
      88:	34 32                	xor    al,0x32
      8a:	4c                   	dec    sp
      8b:	00 c3                	add    bl,al
      8d:	11 9a 38 06          	adc    WORD PTR [bp+si+0x638],bx
      91:	00 94 00 01          	add    BYTE PTR [si+0x100],dl
      95:	00 3b                	add    BYTE PTR [bp+di],bh
      97:	00 c3                	add    bl,al
      99:	11 35                	adc    WORD PTR [di],si
      9b:	75 e5                	jne    0x82
      9d:	37                   	aaa
      9e:	b0 0e                	mov    al,0xe
      a0:	68 44 fd             	push   0xfd44
      a3:	42                   	inc    dx
      a4:	ed                   	in     ax,dx
      a5:	37                   	aaa
      a6:	7b 0e                	jnp    0xb6
      a8:	34 32                	xor    al,0x32
      aa:	4c                   	dec    sp
      ab:	00 9c 76 c3          	add    BYTE PTR [si-0x3c8a],bl
      af:	11 9a 38 0a          	adc    WORD PTR [bp+si+0xa38],bx
      b3:	00 b6 00 05          	add    BYTE PTR [bp+0x500],dh
      b7:	00 53 48             	add    BYTE PTR [bp+di+0x48],dl
      ba:	41                   	inc    cx
      bb:	52                   	push   dx
      bc:	45                   	inc    bp
      bd:	00 c3                	add    bl,al
      bf:	11 35                	adc    WORD PTR [di],si
      c1:	75 e5                	jne    0xa8
      c3:	37                   	aaa
      c4:	b0 0e                	mov    al,0xe
      c6:	c2 44 fd             	ret    0xfd44
      c9:	42                   	inc    dx
      ca:	b7 34                	mov    bh,0x34
      cc:	da 00                	fiadd  DWORD PTR [bx+si]
      ce:	16                   	push   ss
      cf:	49                   	dec    cx
      d0:	3d 38 38             	cmp    ax,0x3838
      d3:	2f                   	das
      d4:	4a                   	dec    dx
      d5:	00 1f                	add    BYTE PTR [bx],bl
      d7:	49                   	dec    cx
      d8:	ec                   	in     al,dx
      d9:	35 35 49             	xor    ax,0x4935
      dc:	f5                   	cmc
      dd:	35 3a 00             	xor    ax,0x3a
      e0:	35 49 a2             	xor    ax,0xa249
      e3:	2c 48                	sub    al,0x48
      e5:	00 6d 37             	add    BYTE PTR [di+0x37],ch
      e8:	31 36 01 00          	xor    WORD PTR ds:0x1,si
      ec:	35 49 a2             	xor    ax,0xa249
      ef:	2c 4a                	sub    al,0x4a
      f1:	00 dc                	add    ah,bl
      f3:	39 00                	cmp    WORD PTR [bx+si],ax
      f5:	35 44 01             	xor    ax,0x144
      f8:	1f                   	pop    ds
      f9:	49                   	dec    cx
      fa:	9a 38 3c 00 00       	call   0x0:0x3c38
      ff:	01 36 00 50          	add    WORD PTR ds:0x5000,si
     103:	6c                   	ins    BYTE PTR es:[di],dx
     104:	65 61                	gs popa
     106:	73 65                	jae    0x16d
     108:	20 61 64             	and    BYTE PTR [bx+di+0x64],ah
     10b:	64 20 3c             	and    BYTE PTR fs:[si],bh
     10e:	50                   	push   ax
     10f:	41                   	inc    cx
     110:	54                   	push   sp
     111:	48                   	dec    ax
     112:	3e 53                	ds push bx
     114:	48                   	dec    ax
     115:	41                   	inc    cx
     116:	52                   	push   dx
     117:	45                   	inc    bp
     118:	2e 45                	cs inc bp
     11a:	58                   	pop    ax
     11b:	45                   	inc    bp
     11c:	20 2f                	and    BYTE PTR [bx],ch
     11e:	4c                   	dec    sp
     11f:	3a 35                	cmp    dh,BYTE PTR [di]
     121:	30 30                	xor    BYTE PTR [bx+si],dh
     123:	20 74 6f             	and    BYTE PTR [si+0x6f],dh
     126:	20 79 6f             	and    BYTE PTR [bx+di+0x6f],bh
     129:	75 72                	jne    0x19d
     12b:	20 41 55             	and    BYTE PTR [bx+di+0x55],al
     12e:	54                   	push   sp
     12f:	4f                   	dec    di
     130:	45                   	inc    bp
     131:	58                   	pop    ax
     132:	45                   	inc    bp
     133:	43                   	inc    bx
     134:	2e 42                	cs inc dx
     136:	41                   	inc    cx
     137:	54                   	push   sp
     138:	00 00                	add    BYTE PTR [bx+si],al
     13a:	df 37                	fbstp  TBYTE PTR [bx]
     13c:	44                   	inc    sp
     13d:	38 f4                	cmp    ah,dh
     13f:	52                   	push   dx
     140:	35 49 ec             	xor    ax,0xec49
     143:	35 35 49             	xor    ax,0x4935
     146:	4a                   	dec    dx
     147:	1f                   	pop    ds
     148:	6a 01                	push   0x1
     14a:	65 49                	gs dec cx
     14c:	ff                   	(bad)
     14d:	ff                   	(bad)
     14e:	ff                   	(bad)
     14f:	ff 35                	push   WORD PTR [di]
     151:	49                   	dec    cx
     152:	a2 2c 48             	mov    ds:0x482c,al
     155:	00 6d 37             	add    BYTE PTR [di+0x37],ch
     158:	a2 2c 4e             	mov    ds:0x4e2c,al
     15b:	00 6d 37             	add    BYTE PTR [di+0x37],ch
     15e:	31 36 02 00          	xor    WORD PTR ds:0x2,si
     162:	35 49 4a             	xor    ax,0x4a49
     165:	1f                   	pop    ds
     166:	6a 01                	push   0x1
     168:	4b                   	dec    bx
     169:	49                   	dec    cx
     16a:	d9 65 5e             	fldenv [di+0x5e]
     16d:	0e                   	push   cs
     16e:	5b                   	pop    bx
     16f:	0e                   	push   cs
     170:	35 49 34             	xor    ax,0x3449
     173:	38 0b                	cmp    BYTE PTR [bp+di],cl
     175:	00 b0 0e a7          	add    BYTE PTR [bx+si-0x58f2],dh
     179:	4a                   	dec    dx
     17a:	56                   	push   si
     17b:	00 72 4c             	add    BYTE PTR [bp+si+0x4c],dh
     17e:	08 c0                	or     al,al
     180:	35 49 a7             	xor    ax,0xa749
     183:	4a                   	dec    dx
     184:	56                   	push   si
     185:	00 09                	add    BYTE PTR [bx+di],cl
     187:	4c                   	dec    sp
     188:	03 c0                	add    ax,ax
     18a:	7a 38                	jp     0x1c4
     18c:	33 33                	xor    si,WORD PTR [bp+di]
     18e:	33 33                	xor    si,WORD PTR [bp+di]
     190:	33 33                	xor    si,WORD PTR [bp+di]
     192:	eb 3f                	jmp    0x1d3
     194:	02 11                	add    dl,BYTE PTR [bx+di]
     196:	60                   	pusha
     197:	41                   	inc    cx
     198:	ce                   	into
     199:	49                   	dec    cx
     19a:	f8                   	clc
     19b:	37                   	aaa
     19c:	b0 0e                	mov    al,0xe
     19e:	41                   	inc    cx
     19f:	42                   	inc    dx
     1a0:	7f 4a                	jg     0x1ec
     1a2:	52                   	push   dx
     1a3:	00 09                	add    BYTE PTR [bx+di],cl
     1a5:	4c                   	dec    sp
     1a6:	08 c0                	or     al,al
     1a8:	f8                   	clc
     1a9:	37                   	aaa
     1aa:	b0 0e                	mov    al,0xe
     1ac:	41                   	inc    cx
     1ad:	42                   	inc    dx
     1ae:	6a 41                	push   0x41
     1b0:	7f 4a                	jg     0x1fc
     1b2:	52                   	push   dx
     1b3:	00 72 4c             	add    BYTE PTR [bp+si+0x4c],dh
     1b6:	06                   	push   es
     1b7:	c0 35 49             	shl    BYTE PTR [di],0x49
     1ba:	a7                   	cmps   WORD PTR ds:[si],WORD PTR es:[di]
     1bb:	4a                   	dec    dx
     1bc:	56                   	push   si
     1bd:	00 09                	add    BYTE PTR [bx+di],cl
     1bf:	4c                   	dec    sp
     1c0:	02 c0                	add    al,al
     1c2:	f8                   	clc
     1c3:	37                   	aaa
     1c4:	b0 0e                	mov    al,0xe
     1c6:	41                   	inc    cx
     1c7:	42                   	inc    dx
     1c8:	7f 4a                	jg     0x214
     1ca:	52                   	push   dx
     1cb:	00 09                	add    BYTE PTR [bx+di],cl
     1cd:	4c                   	dec    sp
     1ce:	07                   	pop    es
     1cf:	c0 f8 37             	sar    al,0x37
     1d2:	b0 0e                	mov    al,0xe
     1d4:	41                   	inc    cx
     1d5:	42                   	inc    dx
     1d6:	6a 41                	push   0x41
     1d8:	7f 4a                	jg     0x224
     1da:	52                   	push   dx
     1db:	00 72 4c             	add    BYTE PTR [bp+si+0x4c],dh
     1de:	05 c0 35             	add    ax,0x35c0
     1e1:	49                   	dec    cx
     1e2:	e5 37                	in     ax,0x37
     1e4:	b0 0e                	mov    al,0xe
     1e6:	a7                   	cmps   WORD PTR ds:[si],WORD PTR es:[di]
     1e7:	4a                   	dec    dx
     1e8:	56                   	push   si
     1e9:	00 72 4c             	add    BYTE PTR [bp+si+0x4c],dh
     1ec:	08 c0                	or     al,al
     1ee:	4b                   	dec    bx
     1ef:	49                   	dec    cx
     1f0:	d9 65 5e             	fldenv [di+0x5e]
     1f3:	0e                   	push   cs
     1f4:	5b                   	pop    bx
     1f5:	0e                   	push   cs
     1f6:	35 49 fd             	xor    ax,0xfd49
     1f9:	31 5c 00             	xor    WORD PTR [si+0x0],bx
     1fc:	f8                   	clc
     1fd:	37                   	aaa
     1fe:	f0 2b 5a 00          	lock sub bx,WORD PTR [bp+si+0x0]
     202:	7e 1a                	jle    0x21e
     204:	ca ff 8c             	retf   0x8cff
     207:	03 1f                	add    bx,WORD PTR [bx]
     209:	49                   	dec    cx
     20a:	13 36 38 2f          	adc    si,WORD PTR ds:0x2f38
     20e:	5e                   	pop    si
     20f:	00 1f                	add    BYTE PTR [bx],bl
     211:	49                   	dec    cx
     212:	b8 2c 58             	mov    ax,0x582c
     215:	00 b8 2c 58          	add    BYTE PTR [bx+si+0x582c],bh
     219:	00 94 75 07          	add    BYTE PTR [si+0x775],dl
     21d:	0a ed                	or     ch,ch
     21f:	37                   	aaa
     220:	b0 0e                	mov    al,0xe
     222:	6a 41                	push   0x41
     224:	60                   	pusha
     225:	10 6a 75             	adc    BYTE PTR [bp+si+0x75],ch
     228:	ed                   	in     ax,dx
     229:	37                   	aaa
     22a:	b0 0e                	mov    al,0xe
     22c:	5f                   	pop    di
     22d:	77 47                	ja     0x276
     22f:	3d a2 2c             	cmp    ax,0x2ca2
     232:	5e                   	pop    si
     233:	00 3b                	add    BYTE PTR [bp+di],bh
     235:	37                   	aaa
     236:	20 00                	and    BYTE PTR [bx+si],al
     238:	1f                   	pop    ds
     239:	49                   	dec    cx
     23a:	13 36 38 2f          	adc    si,WORD PTR ds:0x2f38
     23e:	60                   	pusha
     23f:	00 1f                	add    BYTE PTR [bx],bl
     241:	49                   	dec    cx
     242:	b8 2c 58             	mov    ax,0x582c
     245:	00 b8 2c 58          	add    BYTE PTR [bx+si+0x582c],bh
     249:	00 94 75 07          	add    BYTE PTR [si+0x775],dl
     24d:	0a ed                	or     ch,ch
     24f:	37                   	aaa
     250:	b0 0e                	mov    al,0xe
     252:	6a 41                	push   0x41
     254:	60                   	pusha
     255:	10 6a 75             	adc    BYTE PTR [bp+si+0x75],ch
     258:	a2 2c 5c             	mov    ds:0x5c2c,al
     25b:	00 b0 0e 5f          	add    BYTE PTR [bx+si+0x5f0e],dh
     25f:	77 47                	ja     0x2a8
     261:	3d 9a 2f             	cmp    ax,0x2f9a
     264:	62 00                	bound  ax,DWORD PTR [bx+si]
     266:	1f                   	pop    ds
     267:	49                   	dec    cx
     268:	34 32                	xor    al,0x32
     26a:	62 00                	bound  ax,DWORD PTR [bx+si]
     26c:	a2 2c 60             	mov    ds:0x602c,al
     26f:	00 3b                	add    BYTE PTR [bp+di],bh
     271:	37                   	aaa
     272:	20 00                	and    BYTE PTR [bx+si],al
     274:	1f                   	pop    ds
     275:	49                   	dec    cx
     276:	a2 2c 5e             	mov    ds:0x5e2c,al
     279:	00 6d 37             	add    BYTE PTR [di+0x37],ch
     27c:	a2 2c 5e             	mov    ds:0x5e2c,al
     27f:	00 25                	add    BYTE PTR [di],ah
     281:	36 ed                	ss in  ax,dx
     283:	37                   	aaa
     284:	7b 0e                	jnp    0x294
     286:	3a 3a                	cmp    bh,BYTE PTR [bp+si]
     288:	4f                   	dec    di
     289:	37                   	aaa
     28a:	1f                   	pop    ds
     28b:	49                   	dec    cx
     28c:	a2 2c 60             	mov    ds:0x602c,al
     28f:	00 25                	add    BYTE PTR [di],ah
     291:	36 48                	ss dec ax
     293:	2f                   	das
     294:	64 00 1f             	add    BYTE PTR fs:[bx],bl
     297:	49                   	dec    cx
     298:	c1 2c 64             	shr    WORD PTR [si],0x64
     29b:	00 28                	add    BYTE PTR [bx+si],ch
     29d:	38 7b 0e             	cmp    BYTE PTR [bp+di+0xe],bh
     2a0:	24 39                	and    al,0x39
     2a2:	48                   	dec    ax
     2a3:	2f                   	das
     2a4:	66 00 1f             	data32 add BYTE PTR [bx],bl
     2a7:	49                   	dec    cx
     2a8:	c1 2c 64             	shr    WORD PTR [si],0x64
     2ab:	00 c1                	add    cl,al
     2ad:	2c 66                	sub    al,0x66
     2af:	00 4d 3a             	add    BYTE PTR [di+0x3a],cl
     2b2:	d9 0e ce 49          	(bad) ds:0x49ce
     2b6:	d8 37                	fdiv   DWORD PTR [bx]
     2b8:	89 3b                	mov    WORD PTR [bp+di],di
     2ba:	87 2f                	xchg   WORD PTR [bx],bp
     2bc:	68 00 1f             	push   0x1f00
     2bf:	49                   	dec    cx
     2c0:	c1 2c 66             	shr    WORD PTR [si],0x66
     2c3:	00 34                	add    BYTE PTR [si],dh
     2c5:	38 20                	cmp    BYTE PTR [bx+si],ah
     2c7:	00 90 76 9a          	add    BYTE PTR [bx+si-0x658a],dl
     2cb:	2f                   	das
     2cc:	6a 00                	push   0x0
     2ce:	1f                   	pop    ds
     2cf:	49                   	dec    cx
     2d0:	a2 2c 60             	mov    ds:0x602c,al
     2d3:	00 6d 37             	add    BYTE PTR [di+0x37],ch
     2d6:	34 32                	xor    al,0x32
     2d8:	6a 00                	push   0x0
     2da:	54                   	push   sp
     2db:	36 00 00             	add    BYTE PTR ss:[bx+si],al
     2de:	1f                   	pop    ds
     2df:	49                   	dec    cx
     2e0:	a2 2c 5e             	mov    ds:0x5e2c,al
     2e3:	00 6d 37             	add    BYTE PTR [di+0x37],ch
     2e6:	34 32                	xor    al,0x32
     2e8:	6a 00                	push   0x0
     2ea:	70 36                	jo     0x322
     2ec:	00 00                	add    BYTE PTR [bx+si],al
     2ee:	1f                   	pop    ds
     2ef:	49                   	dec    cx
     2f0:	fe                   	(bad)
     2f1:	2c 68                	sub    al,0x68
     2f3:	00 7b 0f             	add    BYTE PTR [bp+di+0xf],bh
     2f6:	34 38                	xor    al,0x38
     2f8:	20 00                	and    BYTE PTR [bx+si],al
     2fa:	90                   	nop
     2fb:	76 9a                	jbe    0x297
     2fd:	2f                   	das
     2fe:	6a 00                	push   0x0
     300:	1f                   	pop    ds
     301:	49                   	dec    cx
     302:	28 38                	sub    BYTE PTR [bx+si],bh
     304:	38 2f                	cmp    BYTE PTR [bx],ch
     306:	6c                   	ins    BYTE PTR es:[di],dx
     307:	00 1f                	add    BYTE PTR [bx],bl
     309:	49                   	dec    cx
     30a:	fd                   	std
     30b:	31 6e 00             	xor    WORD PTR [bp+0x0],bp
     30e:	ed                   	in     ax,dx
     30f:	37                   	aaa
     310:	a2 2c 6c             	mov    ds:0x6c2c,al
     313:	00 7e 1a             	add    BYTE PTR [bp+0x1a],bh
     316:	cc                   	int3
     317:	ff 44 03             	inc    WORD PTR [si+0x3]
     31a:	06                   	push   es
     31b:	49                   	dec    cx
     31c:	a2 2c 60             	mov    ds:0x602c,al
     31f:	00 6d 37             	add    BYTE PTR [di+0x37],ch
     322:	34 32                	xor    al,0x32
     324:	6a 00                	push   0x0
     326:	54                   	push   sp
     327:	36 00 00             	add    BYTE PTR ss:[bx+si],al
     32a:	06                   	push   es
     32b:	49                   	dec    cx
     32c:	a2 2c 5e             	mov    ds:0x5e2c,al
     32f:	00 6d 37             	add    BYTE PTR [di+0x37],ch
     332:	34 32                	xor    al,0x32
     334:	6a 00                	push   0x0
     336:	70 36                	jo     0x36e
     338:	00 00                	add    BYTE PTR [bx+si],al
     33a:	1f                   	pop    ds
     33b:	49                   	dec    cx
     33c:	fd                   	std
     33d:	31 6e 00             	xor    WORD PTR [bp+0x0],bp
     340:	8a 1c                	mov    bl,BYTE PTR [si]
     342:	cc                   	int3
     343:	ff 1a                	call   DWORD PTR [bp+si]
     345:	03 1f                	add    bx,WORD PTR [bx]
     347:	49                   	dec    cx
     348:	a2 2c 5e             	mov    ds:0x5e2c,al
     34b:	00 a2 2c 60          	add    BYTE PTR [bp+si+0x602c],ah
     34f:	00 31                	add    BYTE PTR [bx+di],dh
     351:	36 02 00             	add    al,BYTE PTR ss:[bx+si]
     354:	1f                   	pop    ds
     355:	49                   	dec    cx
     356:	b1 67                	mov    cl,0x67
     358:	34 32                	xor    al,0x32
     35a:	62 00                	bound  ax,DWORD PTR [bx+si]
     35c:	72 19                	jb     0x377
     35e:	b8 2c 58             	mov    ax,0x582c
     361:	00 72 19             	add    BYTE PTR [bp+si+0x19],dh
     364:	ea 67 08 00 9d       	jmp    0x9d00:0x867
     369:	19 04                	sbb    WORD PTR [si],ax
     36b:	00 9d 19 00          	add    BYTE PTR [di+0x19],bl
     36f:	00 a7 62 02          	add    BYTE PTR [bx+0x262],ah
     373:	00 34                	add    BYTE PTR [si],dh
     375:	00 38                	add    BYTE PTR [bx+si],bh
     377:	2f                   	das
     378:	70 00                	jo     0x37a
     37a:	1f                   	pop    ds
     37b:	49                   	dec    cx
     37c:	34 32                	xor    al,0x32
     37e:	62 00                	bound  ax,DWORD PTR [bx+si]
     380:	fb                   	sti
     381:	53                   	push   bx
     382:	35 49 fd             	xor    ax,0xfd49
     385:	31 5c 00             	xor    WORD PTR [si+0x0],bx
     388:	8a 1c                	mov    bl,BYTE PTR [si]
     38a:	ca ff 08             	retf   0x8ff
     38d:	02 35                	add    dh,BYTE PTR [di]
     38f:	49                   	dec    cx
     390:	b8 2c 58             	mov    ax,0x582c
     393:	00 b8 2c 58          	add    BYTE PTR [bx+si+0x582c],bh
     397:	00 94 75 07          	add    BYTE PTR [si+0x775],dl
     39b:	0a ed                	or     ch,ch
     39d:	37                   	aaa
     39e:	b0 0e                	mov    al,0xe
     3a0:	6a 41                	push   0x41
     3a2:	60                   	pusha
     3a3:	10 6a 75             	adc    BYTE PTR [bp+si+0x75],ch
     3a6:	ed                   	in     ax,dx
     3a7:	37                   	aaa
     3a8:	b0 0e                	mov    al,0xe
     3aa:	5f                   	pop    di
     3ab:	77 47                	ja     0x3f4
     3ad:	3d b8 2c             	cmp    ax,0x2cb8
     3b0:	58                   	pop    ax
     3b1:	00 d7                	add    bh,dl
     3b3:	53                   	push   bx
     3b4:	35 49 b8             	xor    ax,0xb849
     3b7:	2c 58                	sub    al,0x58
     3b9:	00 b8 2c 58          	add    BYTE PTR [bx+si+0x582c],bh
     3bd:	00 94 75 07          	add    BYTE PTR [si+0x775],dl
     3c1:	0a ed                	or     ch,ch
     3c3:	37                   	aaa
     3c4:	b0 0e                	mov    al,0xe
     3c6:	6a 41                	push   0x41
     3c8:	60                   	pusha
     3c9:	10 6a 75             	adc    BYTE PTR [bp+si+0x75],ch
     3cc:	ed                   	in     ax,dx
     3cd:	37                   	aaa
     3ce:	b0 0e                	mov    al,0xe
     3d0:	5f                   	pop    di
     3d1:	77 47                	ja     0x41a
     3d3:	3d fb 53             	cmp    ax,0x53fb
     3d6:	4b                   	dec    bx
     3d7:	49                   	dec    cx
     3d8:	d9 65 5e             	fldenv [di+0x5e]
     3db:	0e                   	push   cs
     3dc:	5b                   	pop    bx
     3dd:	0e                   	push   cs
     3de:	35 49 b6             	xor    ax,0xb649
     3e1:	7e 3e                	jle    0x421
     3e3:	0a 35                	or     dh,BYTE PTR [di]
     3e5:	49                   	dec    cx
     3e6:	34 38                	xor    al,0x38
     3e8:	0b 00                	or     ax,WORD PTR [bx+si]
     3ea:	b0 0e                	mov    al,0xe
     3ec:	a7                   	cmps   WORD PTR ds:[si],WORD PTR es:[di]
     3ed:	4a                   	dec    dx
     3ee:	56                   	push   si
     3ef:	00 72 4c             	add    BYTE PTR [bp+si+0x4c],dh
     3f2:	08 c0                	or     al,al
     3f4:	35 49 b8             	xor    ax,0xb849
     3f7:	2c 74                	sub    al,0x74
     3f9:	00 ed                	add    ch,ch
     3fb:	37                   	aaa
     3fc:	7b 0e                	jnp    0x40c
     3fe:	ef                   	out    dx,ax
     3ff:	75 9a                	jne    0x39b
     401:	38 06 00 06          	cmp    BYTE PTR ds:0x600,al
     405:	04 01                	add    al,0x1
     407:	00 5c 00             	add    BYTE PTR [si+0x0],bl
     40a:	ff                   	(bad)
     40b:	3d 00 35             	cmp    ax,0x3500
     40e:	2a 04                	sub    al,BYTE PTR [si]
     410:	1f                   	pop    ds
     411:	49                   	dec    cx
     412:	b8 2c 74             	mov    ax,0x742c
     415:	00 9a 38 06          	add    BYTE PTR [bp+si+0x638],bl
     419:	00 1c                	add    BYTE PTR [si],bl
     41b:	04 01                	add    al,0x1
     41d:	00 5c 00             	add    BYTE PTR [si+0x0],bl
     420:	47                   	inc    di
     421:	3d 36 31             	cmp    ax,0x3136
     424:	74 00                	je     0x426
     426:	35 49 ec             	xor    ax,0xec49
     429:	35 35 49             	xor    ax,0x4935
     42c:	b8 2c 76             	mov    ax,0x762c
     42f:	00 ed                	add    ch,ch
     431:	37                   	aaa
     432:	7b 0e                	jnp    0x442
     434:	ef                   	out    dx,ax
     435:	75 9a                	jne    0x3d1
     437:	38 06 00 3c          	cmp    BYTE PTR ds:0x3c00,al
     43b:	04 01                	add    al,0x1
     43d:	00 5c 00             	add    BYTE PTR [si+0x0],bl
     440:	ff                   	(bad)
     441:	3d 00 35             	cmp    ax,0x3500
     444:	60                   	pusha
     445:	04 1f                	add    al,0x1f
     447:	49                   	dec    cx
     448:	b8 2c 76             	mov    ax,0x762c
     44b:	00 9a 38 06          	add    BYTE PTR [bp+si+0x638],bl
     44f:	00 52 04             	add    BYTE PTR [bp+si+0x4],dl
     452:	01 00                	add    WORD PTR [bx+si],ax
     454:	5c                   	pop    sp
     455:	00 47 3d             	add    BYTE PTR [bx+0x3d],al
     458:	36 31 76 00          	xor    WORD PTR ss:[bp+0x0],si
     45c:	35 49 ec             	xor    ax,0xec49
     45f:	35 35 49             	xor    ax,0x4935
     462:	65 49                	gs dec cx
     464:	82 05 ff             	add    BYTE PTR [di],0xff
     467:	ff 35                	push   WORD PTR [di]
     469:	49                   	dec    cx
     46a:	b1 67                	mov    cl,0x67
     46c:	b8 2c 74             	mov    ax,0x742c
     46f:	00 b8 2c 78          	add    BYTE PTR [bx+si+0x782c],bh
     473:	00 47 3d             	add    BYTE PTR [bx+0x3d],al
     476:	63 6a 00             	arpl   WORD PTR [bp+si+0x0],bp
     479:	00 a7 62 01          	add    BYTE PTR [bx+0x162],ah
     47d:	00 10                	add    BYTE PTR [bx+si],dl
     47f:	00 72 6a             	add    BYTE PTR [bp+si+0x6a],dh
     482:	01 00                	add    WORD PTR [bx+si],ax
     484:	00 00                	add    BYTE PTR [bx+si],al
     486:	dc 39                	fdivr  QWORD PTR [bx+di]
     488:	00 35                	add    BYTE PTR [di],dh
     48a:	7e 05                	jle    0x491
     48c:	1f                   	pop    ds
     48d:	49                   	dec    cx
     48e:	e5 37                	in     ax,0x37
     490:	b0 0e                	mov    al,0xe
     492:	a7                   	cmps   WORD PTR ds:[si],WORD PTR es:[di]
     493:	4a                   	dec    dx
     494:	56                   	push   si
     495:	00 72 4c             	add    BYTE PTR [bp+si+0x4c],dh
     498:	08 c0                	or     al,al
     49a:	1f                   	pop    ds
     49b:	49                   	dec    cx
     49c:	b1 67                	mov    cl,0x67
     49e:	9a 38 4c 00 a4       	call   0xa400:0x4c38
     4a3:	04 47                	add    al,0x47
     4a5:	00 45 72             	add    BYTE PTR [di+0x72],al
     4a8:	72 6f                	jb     0x519
     4aa:	72 20                	jb     0x4cc
     4ac:	6f                   	outs   dx,WORD PTR ds:[si]
     4ad:	63 63 75             	arpl   WORD PTR [bp+di+0x75],sp
     4b0:	72 72                	jb     0x524
     4b2:	65 64 20 77 68       	gs and BYTE PTR fs:[bx+0x68],dh
     4b7:	69 6c 65 20 61       	imul   bp,WORD PTR [si+0x65],0x6120
     4bc:	74 74                	je     0x532
     4be:	65 6d                	gs ins WORD PTR es:[di],dx
     4c0:	70 74                	jo     0x536
     4c2:	69 6e 67 20 74       	imul   bp,WORD PTR [bp+0x67],0x7420
     4c7:	6f                   	outs   dx,WORD PTR ds:[si]
     4c8:	20 63 6f             	and    BYTE PTR [bp+di+0x6f],ah
     4cb:	70 79                	jo     0x546
     4cd:	20 66 69             	and    BYTE PTR [bp+0x69],ah
     4d0:	6c                   	ins    BYTE PTR es:[di],dx
     4d1:	65 2e 20 20          	gs and BYTE PTR cs:[bx+si],ah
     4d5:	43                   	inc    bx
     4d6:	6f                   	outs   dx,WORD PTR ds:[si]
     4d7:	75 6c                	jne    0x545
     4d9:	64 20 6e 6f          	and    BYTE PTR fs:[bp+0x6f],ch
     4dd:	74 20                	je     0x4ff
     4df:	6c                   	ins    BYTE PTR es:[di],dx
     4e0:	6f                   	outs   dx,WORD PTR ds:[si]
     4e1:	63 61 74             	arpl   WORD PTR [bx+di+0x74],sp
     4e4:	65 20 66 69          	and    BYTE PTR gs:[bp+0x69],ah
     4e8:	6c                   	ins    BYTE PTR es:[di],dx
     4e9:	65 3a 20             	cmp    ah,BYTE PTR gs:[bx+si]
     4ec:	22 00                	and    al,BYTE PTR [bx+si]
     4ee:	b8 2c 74             	mov    ax,0x742c
     4f1:	00 47 3d             	add    BYTE PTR [bx+0x3d],al
     4f4:	b8 2c 78             	mov    ax,0x782c
     4f7:	00 47 3d             	add    BYTE PTR [bx+0x3d],al
     4fa:	9a 38 06 00 00       	call   0x0:0x638
     4ff:	05 01 00             	add    ax,0x1
     502:	22 00                	and    al,BYTE PTR [bx+si]
     504:	47                   	inc    di
     505:	3d 34 38             	cmp    ax,0x3834
     508:	22 00                	and    al,BYTE PTR [bx+si]
     50a:	9a 38 0a 00 10       	call   0x1000:0xa38
     50f:	05 05 00             	add    ax,0x5
     512:	53                   	push   bx
     513:	45                   	inc    bp
     514:	54                   	push   sp
     515:	55                   	push   bp
     516:	50                   	push   ax
     517:	00 08                	add    BYTE PTR [bx+si],cl
     519:	53                   	push   bx
     51a:	38 2f                	cmp    BYTE PTR [bx],ch
     51c:	c6 00 1f             	mov    BYTE PTR [bx+si],0x1f
     51f:	49                   	dec    cx
     520:	34 38                	xor    al,0x38
     522:	0b 00                	or     ax,WORD PTR [bx+si]
     524:	b0 0e                	mov    al,0xe
     526:	a7                   	cmps   WORD PTR ds:[si],WORD PTR es:[di]
     527:	4a                   	dec    dx
     528:	56                   	push   si
     529:	00 72 4c             	add    BYTE PTR [bp+si+0x4c],dh
     52c:	08 c0                	or     al,al
     52e:	1f                   	pop    ds
     52f:	49                   	dec    cx
     530:	a2 2c c6             	mov    ds:0xc62c,al
     533:	00 fe                	add    dh,bh
     535:	37                   	aaa
     536:	6d                   	ins    WORD PTR es:[di],dx
     537:	39 00                	cmp    WORD PTR [bx+si],ax
     539:	35 4a 05             	xor    ax,0x54a
     53c:	06                   	push   es
     53d:	49                   	dec    cx
     53e:	e2 37                	loop   0x577
     540:	3b 2f                	cmp    bp,WORD PTR [bx]
     542:	72 00                	jb     0x544
     544:	1f                   	pop    ds
     545:	49                   	dec    cx
     546:	3e 1f                	ds pop ds
     548:	78 05                	js     0x54f
     54a:	a2 2c c6             	mov    ds:0xc62c,al
     54d:	00 04                	add    BYTE PTR [si],al
     54f:	38 6d 39             	cmp    BYTE PTR [di+0x39],ch
     552:	fd                   	std
     553:	34 62                	xor    al,0x62
     555:	05 06 49             	add    ax,0x4906
     558:	41                   	inc    cx
     559:	1f                   	pop    ds
     55a:	62 04                	bound  ax,DWORD PTR [si]
     55c:	1f                   	pop    ds
     55d:	49                   	dec    cx
     55e:	3e 1f                	ds pop ds
     560:	78 05                	js     0x567
     562:	a2 2c c6             	mov    ds:0xc62c,al
     565:	00 0a                	add    BYTE PTR [bp+si],cl
     567:	38 6d 39             	cmp    BYTE PTR [di+0x39],ch
     56a:	fd                   	std
     56b:	34 78                	xor    al,0x78
     56d:	05 06 49             	add    ax,0x4906
     570:	41                   	inc    cx
     571:	1f                   	pop    ds
     572:	32 0a                	xor    cl,BYTE PTR [bp+si]
     574:	1f                   	pop    ds
     575:	49                   	dec    cx
     576:	ec                   	in     al,dx
     577:	35 35 49             	xor    ax,0x4935
     57a:	fe                   	(bad)
     57b:	35 30 0a             	xor    ax,0xa30
     57e:	1f                   	pop    ds
     57f:	49                   	dec    cx
     580:	65 49                	gs dec cx
     582:	34 0a                	xor    al,0xa
     584:	ff                   	(bad)
     585:	ff 1f                	call   DWORD PTR [bx]
     587:	49                   	dec    cx
     588:	34 38                	xor    al,0x38
     58a:	ff 00                	inc    WORD PTR [bx+si]
     58c:	7b 0e                	jnp    0x59c
     58e:	e5 37                	in     ax,0x37
     590:	90                   	nop
     591:	76 9a                	jbe    0x52d
     593:	2f                   	das
     594:	c8 00 1f 49          	enter  0x1f00,0x49
     598:	34 38                	xor    al,0x38
     59a:	ff 00                	inc    WORD PTR [bx+si]
     59c:	7b 0e                	jnp    0x5ac
     59e:	e5 37                	in     ax,0x37
     5a0:	90                   	nop
     5a1:	76 9a                	jbe    0x53d
     5a3:	2f                   	das
     5a4:	ca 00 1f             	retf   0x1f00
     5a7:	49                   	dec    cx
     5a8:	34 38                	xor    al,0x38
     5aa:	ff 00                	inc    WORD PTR [bx+si]
     5ac:	38 2f                	cmp    BYTE PTR [bx],ch
     5ae:	cc                   	int3
     5af:	00 1f                	add    BYTE PTR [bx],bl
     5b1:	49                   	dec    cx
     5b2:	b1 67                	mov    cl,0x67
     5b4:	b8 2c 74             	mov    ax,0x742c
     5b7:	00 b8 2c 78          	add    BYTE PTR [bx+si+0x782c],bh
     5bb:	00 47 3d             	add    BYTE PTR [bx+0x3d],al
     5be:	63 6a 00             	arpl   WORD PTR [bp+si+0x0],bp
     5c1:	00 a7 62 01          	add    BYTE PTR [bx+0x162],ah
     5c5:	00 18                	add    BYTE PTR [bx+si],bl
     5c7:	00 72 6a             	add    BYTE PTR [bp+si+0x6a],dh
     5ca:	01 00                	add    WORD PTR [bx+si],ax
     5cc:	00 00                	add    BYTE PTR [bx+si],al
     5ce:	9a 2f ce 00 1f       	call   0x1f00:0xce2f
     5d3:	49                   	dec    cx
     5d4:	b1 67                	mov    cl,0x67
     5d6:	b8 2c 76             	mov    ax,0x762c
     5d9:	00 b8 2c 7a          	add    BYTE PTR [bx+si+0x7a2c],bh
     5dd:	00 47 3d             	add    BYTE PTR [bx+0x3d],al
     5e0:	63 6a 00             	arpl   WORD PTR [bp+si+0x0],bp
     5e3:	00 a7 62 01          	add    BYTE PTR [bx+0x162],ah
     5e7:	00 18                	add    BYTE PTR [bx+si],bl
     5e9:	00 72 6a             	add    BYTE PTR [bp+si+0x6a],dh
     5ec:	01 00                	add    WORD PTR [bx+si],ax
     5ee:	00 00                	add    BYTE PTR [bx+si],al
     5f0:	9a 2f d0 00 1f       	call   0x1f00:0xd02f
     5f5:	49                   	dec    cx
     5f6:	34 32                	xor    al,0x32
     5f8:	ce                   	into
     5f9:	00 94 75 07          	add    BYTE PTR [si+0x775],dl
     5fd:	0a e5                	or     ah,ch
     5ff:	37                   	aaa
     600:	b0 0e                	mov    al,0xe
     602:	7a 44                	jp     0x648
     604:	34 32                	xor    al,0x32
     606:	d0 00                	rol    BYTE PTR [bx+si],1
     608:	94                   	xchg   sp,ax
     609:	75 07                	jne    0x612
     60b:	0a e5                	or     ah,ch
     60d:	37                   	aaa
     60e:	b0 0e                	mov    al,0xe
     610:	7a 44                	jp     0x656
     612:	fd                   	std
     613:	42                   	inc    dx
     614:	b7 34                	mov    bh,0x34
     616:	66 06                	pushd  es
     618:	06                   	push   es
     619:	49                   	dec    cx
     61a:	34 32                	xor    al,0x32
     61c:	ce                   	into
     61d:	00 34                	add    BYTE PTR [si],dh
     61f:	32 d0                	xor    dl,al
     621:	00 ed                	add    ch,ch
     623:	3d 00 35             	cmp    ax,0x3500
     626:	62 06 f0 48          	bound  ax,DWORD PTR ds:0x48f0
     62a:	b1 67                	mov    cl,0x67
     62c:	b8 2c 74             	mov    ax,0x742c
     62f:	00 b8 2c 78          	add    BYTE PTR [bx+si+0x782c],bh
     633:	00 47 3d             	add    BYTE PTR [bx+0x3d],al
     636:	63 6a 00             	arpl   WORD PTR [bp+si+0x0],bp
     639:	00 a7 62 01          	add    BYTE PTR [bx+0x162],ah
     63d:	00 16 00 72          	add    BYTE PTR ds:0x7200,dl
     641:	6a 01                	push   0x1
     643:	00 00                	add    BYTE PTR [bx+si],al
     645:	00 c5                	add    ch,al
     647:	6a fc                	push   0xfffc
     649:	ff                   	call   (bad)
     64a:	dd 62 01             	frstor [bp+si+0x1]
     64d:	00 d8                	add    al,bl
     64f:	05 f0 48             	add    ax,0x48f0
     652:	3d 38 3b             	cmp    ax,0x3b38
     655:	2f                   	das
     656:	72 00                	jb     0x658
     658:	f0 48                	lock dec ax
     65a:	4a                   	dec    dx
     65b:	1f                   	pop    ds
     65c:	62 0a                	bound  cx,DWORD PTR [bp+si]
     65e:	06                   	push   es
     65f:	49                   	dec    cx
     660:	ec                   	in     al,dx
     661:	35 1f 49             	xor    ax,0x491f
     664:	ec                   	in     al,dx
     665:	35 1f 49             	xor    ax,0x491f
     668:	b1 67                	mov    cl,0x67
     66a:	e5 37                	in     ax,0x37
     66c:	b8 2c 78             	mov    ax,0x782c
     66f:	00 72 19             	add    BYTE PTR [bp+si+0x19],dh
     672:	b8 2c 7a             	mov    ax,0x7a2c
     675:	00 72 19             	add    BYTE PTR [bp+si+0x19],dh
     678:	b8 2c 74             	mov    ax,0x742c
     67b:	00 72 19             	add    BYTE PTR [bp+si+0x19],dh
     67e:	b8 2c 76             	mov    ax,0x762c
     681:	00 72 19             	add    BYTE PTR [bp+si+0x19],dh
     684:	34 32                	xor    al,0x32
     686:	c8 00 72 19          	enter  0x7200,0x19
     68a:	34 32                	xor    al,0x32
     68c:	ca 00 72             	retf   0x7200
     68f:	19 fd                	sbb    bp,di
     691:	31 cc                	xor    sp,cx
     693:	00 ea                	add    dl,ch
     695:	67 1e                	addr32 push ds
     697:	00 9d 19 18          	add    BYTE PTR [di+0x1819],bl
     69b:	00 9d 19 14          	add    BYTE PTR [di+0x1419],bl
     69f:	00 9d 19 10          	add    BYTE PTR [di+0x1019],bl
     6a3:	00 9d 19 0c          	add    BYTE PTR [di+0xc19],bl
     6a7:	00 9d 19 08          	add    BYTE PTR [di+0x819],bl
     6ab:	00 9d 19 04          	add    BYTE PTR [di+0x419],bl
     6af:	00 9b 62 08          	add    BYTE PTR [bp+di+0x862],bl
     6b3:	00 36 00 48          	add    BYTE PTR ds:0x4800,dh
     6b7:	2f                   	das
     6b8:	d2 00                	rol    BYTE PTR [bx+si],cl
     6ba:	1f                   	pop    ds
     6bb:	49                   	dec    cx
     6bc:	b8 2c 76             	mov    ax,0x762c
     6bf:	00 9a 2f d4          	add    BYTE PTR [bp+si-0x2bd1],bl
     6c3:	00 1f                	add    BYTE PTR [bx],bl
     6c5:	49                   	dec    cx
     6c6:	34 32                	xor    al,0x32
     6c8:	d4 00                	aam    0x0
     6ca:	ed                   	in     ax,dx
     6cb:	37                   	aaa
     6cc:	7b 0e                	jnp    0x6dc
     6ce:	ef                   	out    dx,ax
     6cf:	75 9a                	jne    0x66b
     6d1:	38 06 00 d6          	cmp    BYTE PTR ds:0xd600,al
     6d5:	06                   	push   es
     6d6:	01 00                	add    WORD PTR [bx+si],ax
     6d8:	5c                   	pop    sp
     6d9:	00 ff                	add    bh,bh
     6db:	3d 03 35             	cmp    ax,0x3503
     6de:	f4                   	hlt
     6df:	06                   	push   es
     6e0:	34 32                	xor    al,0x32
     6e2:	d4 00                	aam    0x0
     6e4:	9a 38 06 00 ea       	call   0xea00:0x638
     6e9:	06                   	push   es
     6ea:	01 00                	add    WORD PTR [bx+si],ax
     6ec:	5c                   	pop    sp
     6ed:	00 47 3d             	add    BYTE PTR [bx+0x3d],al
     6f0:	9a 2f d4 00 1f       	call   0x1f00:0xd42f
     6f5:	49                   	dec    cx
     6f6:	34 32                	xor    al,0x32
     6f8:	d4 00                	aam    0x0
     6fa:	b8 2c 7a             	mov    ax,0x7a2c
     6fd:	00 47 3d             	add    BYTE PTR [bx+0x3d],al
     700:	9a 2f d4 00 1f       	call   0x1f00:0xd42f
     705:	49                   	dec    cx
     706:	a2 2c d6             	mov    ds:0xd62c,al
     709:	00 dc                	add    ah,bl
     70b:	39 03                	cmp    WORD PTR [bp+di],ax
     70d:	35 26 07             	xor    ax,0x726
     710:	b1 67                	mov    cl,0x67
     712:	34 32                	xor    al,0x32
     714:	d4 00                	aam    0x0
     716:	a7                   	cmps   WORD PTR ds:[si],WORD PTR es:[di]
     717:	62 01                	bound  ax,DWORD PTR [bx+di]
     719:	00 16 00 c5          	add    BYTE PTR ds:0xc500,dl
     71d:	6a fc                	push   0xfffc
     71f:	ff                   	call   (bad)
     720:	dd 62 01             	frstor [bp+si+0x1]
     723:	00 d8                	add    al,bl
     725:	05 1f 49             	add    ax,0x491f
     728:	c1 2c d2             	shr    WORD PTR [si],0xd2
     72b:	00 e5                	add    ch,ah
     72d:	37                   	aaa
     72e:	7b 0e                	jnp    0x73e
     730:	51                   	push   cx
     731:	3b c1                	cmp    ax,cx
     733:	2c d2                	sub    al,0xd2
     735:	00 66 2b             	add    BYTE PTR [bp+0x2b],ah
     738:	8a 00                	mov    al,BYTE PTR [bx+si]
     73a:	b5 3a                	mov    ch,0x3a
     73c:	ce                   	into
     73d:	49                   	dec    cx
     73e:	66 2b 8a 00 51       	sub    ecx,DWORD PTR [bp+si+0x5100]
     743:	3b f2                	cmp    si,dx
     745:	39 00                	cmp    WORD PTR [bx+si],ax
     747:	35 58 07             	xor    ax,0x758
     74a:	06                   	push   es
     74b:	49                   	dec    cx
     74c:	3d 38 3b             	cmp    ax,0x3b38
     74f:	2f                   	das
     750:	72 00                	jb     0x752
     752:	1f                   	pop    ds
     753:	49                   	dec    cx
     754:	3e 1f                	ds pop ds
     756:	de 09                	fimul  WORD PTR [bx+di]
     758:	c1 2c d2             	shr    WORD PTR [si],0xd2
     75b:	00 66 2b             	add    BYTE PTR [bp+0x2b],ah
     75e:	8e 00                	mov    es,WORD PTR [bx+si]
     760:	b5 3a                	mov    ch,0x3a
     762:	ce                   	into
     763:	49                   	dec    cx
     764:	66 2b 8e 00 51       	sub    ecx,DWORD PTR [bp+0x5100]
     769:	3b fd                	cmp    di,bp
     76b:	34 d2                	xor    al,0xd2
     76d:	07                   	pop    es
     76e:	06                   	push   es
     76f:	49                   	dec    cx
     770:	b1 67                	mov    cl,0x67
     772:	5b                   	pop    bx
     773:	2b 7c 00             	sub    di,WORD PTR [si+0x0]
     776:	b8 2c 78             	mov    ax,0x782c
     779:	00 72 19             	add    BYTE PTR [bp+si+0x19],dh
     77c:	b8 2c 7a             	mov    ax,0x7a2c
     77f:	00 72 19             	add    BYTE PTR [bp+si+0x19],dh
     782:	b8 2c 74             	mov    ax,0x742c
     785:	00 72 19             	add    BYTE PTR [bp+si+0x19],dh
     788:	b8 2c 76             	mov    ax,0x762c
     78b:	00 72 19             	add    BYTE PTR [bp+si+0x19],dh
     78e:	34 32                	xor    al,0x32
     790:	c8 00 72 19          	enter  0x7200,0x19
     794:	34 32                	xor    al,0x32
     796:	ca 00 72             	retf   0x7200
     799:	19 fd                	sbb    bp,di
     79b:	31 cc                	xor    sp,cx
     79d:	00 ea                	add    dl,ch
     79f:	67 1e                	addr32 push ds
     7a1:	00 9d 19 18          	add    BYTE PTR [di+0x1819],bl
     7a5:	00 9d 19 14          	add    BYTE PTR [di+0x1419],bl
     7a9:	00 9d 19 10          	add    BYTE PTR [di+0x1019],bl
     7ad:	00 9d 19 0c          	add    BYTE PTR [di+0xc19],bl
     7b1:	00 9d 19 08          	add    BYTE PTR [di+0x819],bl
     7b5:	00 9d 19 04          	add    BYTE PTR [di+0x419],bl
     7b9:	00 9b 62 08          	add    BYTE PTR [bp+di+0x862],bl
     7bd:	00 36 00 48          	add    BYTE PTR ds:0x4800,dh
     7c1:	2f                   	das
     7c2:	d2 00                	rol    BYTE PTR [bx+si],cl
     7c4:	06                   	push   es
     7c5:	49                   	dec    cx
     7c6:	3d 38 3b             	cmp    ax,0x3b38
     7c9:	2f                   	das
     7ca:	72 00                	jb     0x7cc
     7cc:	1f                   	pop    ds
     7cd:	49                   	dec    cx
     7ce:	3e 1f                	ds pop ds
     7d0:	de 09                	fimul  WORD PTR [bx+di]
     7d2:	c1 2c d2             	shr    WORD PTR [si],0xd2
     7d5:	00 66 2b             	add    BYTE PTR [bp+0x2b],ah
     7d8:	9a 00 b5 3a ce       	call   0xce3a:0xb500
     7dd:	49                   	dec    cx
     7de:	66 2b 9a 00 51       	sub    ebx,DWORD PTR [bp+si+0x5100]
     7e3:	3b fd                	cmp    di,bp
     7e5:	34 62                	xor    al,0x62
     7e7:	08 06 49 b1          	or     BYTE PTR ds:0xb149,al
     7eb:	67 5b                	addr32 pop bx
     7ed:	2b 7c 00             	sub    di,WORD PTR [si+0x0]
     7f0:	b8 2c 78             	mov    ax,0x782c
     7f3:	00 72 19             	add    BYTE PTR [bp+si+0x19],dh
     7f6:	b8 2c 7a             	mov    ax,0x7a2c
     7f9:	00 72 19             	add    BYTE PTR [bp+si+0x19],dh
     7fc:	b8 2c 74             	mov    ax,0x742c
     7ff:	00 72 19             	add    BYTE PTR [bp+si+0x19],dh
     802:	9d                   	popf
     803:	2a 3e 00 9a          	sub    bh,BYTE PTR ds:0x9a00
     807:	38 06 00 0c          	cmp    BYTE PTR ds:0xc00,al
     80b:	08 01                	or     BYTE PTR [bx+di],al
     80d:	00 5c 00             	add    BYTE PTR [si+0x0],bl
     810:	47                   	inc    di
     811:	3d 63 6a             	cmp    ax,0x6a63
     814:	00 00                	add    BYTE PTR [bx+si],al
     816:	72 19                	jb     0x831
     818:	34 32                	xor    al,0x32
     81a:	c8 00 72 19          	enter  0x7200,0x19
     81e:	34 32                	xor    al,0x32
     820:	ca 00 72             	retf   0x7200
     823:	19 fd                	sbb    bp,di
     825:	31 cc                	xor    sp,cx
     827:	00 ea                	add    dl,ch
     829:	67 1e                	addr32 push ds
     82b:	00 9d 19 18          	add    BYTE PTR [di+0x1819],bl
     82f:	00 9d 19 14          	add    BYTE PTR [di+0x1419],bl
     833:	00 9d 19 10          	add    BYTE PTR [di+0x1019],bl
     837:	00 9d 19 0c          	add    BYTE PTR [di+0xc19],bl
     83b:	00 9d 19 08          	add    BYTE PTR [di+0x819],bl
     83f:	00 9d 19 04          	add    BYTE PTR [di+0x419],bl
     843:	00 9b 62 08          	add    BYTE PTR [bp+di+0x862],bl
     847:	00 36 00 72          	add    BYTE PTR ds:0x7200,dh
     84b:	6a 01                	push   0x1
     84d:	00 00                	add    BYTE PTR [bx+si],al
     84f:	00 48 2f             	add    BYTE PTR [bx+si+0x2f],cl
     852:	d2 00                	rol    BYTE PTR [bx+si],cl
     854:	06                   	push   es
     855:	49                   	dec    cx
     856:	3d 38 3b             	cmp    ax,0x3b38
     859:	2f                   	das
     85a:	72 00                	jb     0x85c
     85c:	1f                   	pop    ds
     85d:	49                   	dec    cx
     85e:	3e 1f                	ds pop ds
     860:	de 09                	fimul  WORD PTR [bx+di]
     862:	c1 2c d2             	shr    WORD PTR [si],0xd2
     865:	00 6c 2b             	add    BYTE PTR [si+0x2b],ch
     868:	b6 00                	mov    dh,0x0
     86a:	b5 3a                	mov    ch,0x3a
     86c:	ce                   	into
     86d:	49                   	dec    cx
     86e:	6c                   	ins    BYTE PTR es:[di],dx
     86f:	2b b6 00 51          	sub    si,WORD PTR [bp+0x5100]
     873:	3b fd                	cmp    di,bp
     875:	34 9e                	xor    al,0x9e
     877:	08 06 49 b8          	or     BYTE PTR ds:0xb849,al
     87b:	2c 74                	sub    al,0x74
     87d:	00 b8 2c 78          	add    BYTE PTR [bx+si+0x782c],bh
     881:	00 47 3d             	add    BYTE PTR [bx+0x3d],al
     884:	b8 2c 76             	mov    ax,0x762c
     887:	00 b8 2c 7a          	add    BYTE PTR [bx+si+0x7a2c],bh
     88b:	00 47 3d             	add    BYTE PTR [bx+0x3d],al
     88e:	d7                   	xlat   BYTE PTR ds:[bx]
     88f:	53                   	push   bx
     890:	06                   	push   es
     891:	49                   	dec    cx
     892:	3d 38 3b             	cmp    ax,0x3b38
     895:	2f                   	das
     896:	72 00                	jb     0x898
     898:	1f                   	pop    ds
     899:	49                   	dec    cx
     89a:	fe                   	(bad)
     89b:	35 de 09             	xor    ax,0x9de
     89e:	06                   	push   es
     89f:	49                   	dec    cx
     8a0:	e5 37                	in     ax,0x37
     8a2:	b0 0e                	mov    al,0xe
     8a4:	a7                   	cmps   WORD PTR ds:[si],WORD PTR es:[di]
     8a5:	4a                   	dec    dx
     8a6:	56                   	push   si
     8a7:	00 72 4c             	add    BYTE PTR [bp+si+0x4c],dh
     8aa:	08 c0                	or     al,al
     8ac:	06                   	push   es
     8ad:	49                   	dec    cx
     8ae:	c1 2c d2             	shr    WORD PTR [si],0xd2
     8b1:	00 66 2b             	add    BYTE PTR [bp+0x2b],ah
     8b4:	9e                   	sahf
     8b5:	00 b5 3a ce          	add    BYTE PTR [di-0x31c6],dh
     8b9:	49                   	dec    cx
     8ba:	66 2b 9e 00 51       	sub    ebx,DWORD PTR [bp+0x5100]
     8bf:	3b 00                	cmp    ax,WORD PTR [bx+si]
     8c1:	35 88 09             	xor    ax,0x988
     8c4:	f0 48                	lock dec ax
     8c6:	b1 67                	mov    cl,0x67
     8c8:	b8 2c 7a             	mov    ax,0x7a2c
     8cb:	00 c3                	add    bl,al
     8cd:	11 9a 38 44          	adc    WORD PTR [bp+si+0x4438],bx
     8d1:	00 d4                	add    ah,dl
     8d3:	08 3f                	or     BYTE PTR [bx],bh
     8d5:	00 20                	add    BYTE PTR [bx+si],ah
     8d7:	69 73 20 69 6e       	imul   si,WORD PTR [bp+di+0x20],0x6e69
     8dc:	20 75 73             	and    BYTE PTR [di+0x73],dh
     8df:	65 2e 20 50 6c       	gs and BYTE PTR cs:[bx+si+0x6c],dl
     8e4:	65 61                	gs popa
     8e6:	73 65                	jae    0x94d
     8e8:	20 63 6c             	and    BYTE PTR [bp+di+0x6c],ah
     8eb:	6f                   	outs   dx,WORD PTR ds:[si]
     8ec:	73 65                	jae    0x953
     8ee:	20 61 6c             	and    BYTE PTR [bx+di+0x6c],ah
     8f1:	6c                   	ins    BYTE PTR es:[di],dx
     8f2:	20 61 70             	and    BYTE PTR [bx+di+0x70],ah
     8f5:	70 6c                	jo     0x963
     8f7:	69 63 61 74 69       	imul   sp,WORD PTR [bp+di+0x61],0x6974
     8fc:	6f                   	outs   dx,WORD PTR ds:[si]
     8fd:	6e                   	outs   dx,BYTE PTR ds:[si]
     8fe:	73 20                	jae    0x920
     900:	61                   	popa
     901:	6e                   	outs   dx,BYTE PTR ds:[si]
     902:	64 20 72 65          	and    BYTE PTR fs:[bp+si+0x65],dh
     906:	2d 61 74             	sub    ax,0x7461
     909:	74 65                	je     0x970
     90b:	6d                   	ins    WORD PTR es:[di],dx
     90c:	70 74                	jo     0x982
     90e:	20 53 65             	and    BYTE PTR [bp+di+0x65],dl
     911:	74 75                	je     0x988
     913:	70 2e                	jo     0x943
     915:	00 c3                	add    bl,al
     917:	11 b8 77 a3          	adc    WORD PTR [bx+si-0x5c89],di
     91b:	10 34                	adc    BYTE PTR [si],dh
     91d:	38 22                	cmp    BYTE PTR [bp+si],ah
     91f:	00 44 38             	add    BYTE PTR [si+0x38],al
     922:	08 53 38             	or     BYTE PTR [bp+di+0x38],dl
     925:	2f                   	das
     926:	c6 00 f0             	mov    BYTE PTR [bx+si],0xf0
     929:	48                   	dec    ax
     92a:	a2 2c c6             	mov    ds:0xc62c,al
     92d:	00 fe                	add    dh,bh
     92f:	37                   	aaa
     930:	6d                   	ins    WORD PTR es:[di],dx
     931:	39 00                	cmp    WORD PTR [bx+si],ax
     933:	35 44 09             	xor    ax,0x944
     936:	d7                   	xlat   BYTE PTR ds:[bx]
     937:	48                   	dec    ax
     938:	e2 37                	loop   0x971
     93a:	3b 2f                	cmp    bp,WORD PTR [bx]
     93c:	72 00                	jb     0x93e
     93e:	f0 48                	lock dec ax
     940:	3e 1f                	ds pop ds
     942:	82 09 a2             	or     BYTE PTR [bx+di],0xa2
     945:	2c c6                	sub    al,0xc6
     947:	00 04                	add    BYTE PTR [si],al
     949:	38 6d 39             	cmp    BYTE PTR [di+0x39],ch
     94c:	fd                   	std
     94d:	34 64                	xor    al,0x64
     94f:	09 d7                	or     di,dx
     951:	48                   	dec    ax
     952:	3d 38 38             	cmp    ax,0x3838
     955:	2f                   	das
     956:	d6                   	(bad)
     957:	00 d7                	add    bh,dl
     959:	48                   	dec    ax
     95a:	41                   	inc    cx
     95b:	1f                   	pop    ds
     95c:	80 05 f0             	add    BYTE PTR [di],0xf0
     95f:	48                   	dec    ax
     960:	3e 1f                	ds pop ds
     962:	82 09 a2             	or     BYTE PTR [bx+di],0xa2
     965:	2c c6                	sub    al,0xc6
     967:	00 0a                	add    BYTE PTR [bp+si],cl
     969:	38 6d 39             	cmp    BYTE PTR [di+0x39],ch
     96c:	fd                   	std
     96d:	34 82                	xor    al,0x82
     96f:	09 d7                	or     di,dx
     971:	48                   	dec    ax
     972:	3d 38 3b             	cmp    ax,0x3b38
     975:	2f                   	das
     976:	72 00                	jb     0x978
     978:	d7                   	xlat   BYTE PTR ds:[bx]
     979:	48                   	dec    ax
     97a:	41                   	inc    cx
     97b:	1f                   	pop    ds
     97c:	32 0a                	xor    cl,BYTE PTR [bp+si]
     97e:	f0 48                	lock dec ax
     980:	ec                   	in     al,dx
     981:	35 06 49             	xor    ax,0x4906
     984:	fe                   	(bad)
     985:	35 ca 09             	xor    ax,0x9ca
     988:	f0 48                	lock dec ax
     98a:	b8 2c 7a             	mov    ax,0x7a2c
     98d:	00 c3                	add    bl,al
     98f:	11 9a 38 1e          	adc    WORD PTR [bp+si+0x1e38],bx
     993:	00 96 09 18          	add    BYTE PTR [bp+0x1809],dl
     997:	00 20                	add    BYTE PTR [bx+si],ah
     999:	63 6f 75             	arpl   WORD PTR [bx+0x75],bp
     99c:	6c                   	ins    BYTE PTR es:[di],dx
     99d:	64 20 6e 6f          	and    BYTE PTR fs:[bp+0x6f],ch
     9a1:	74 20                	je     0x9c3
     9a3:	62 65 20             	bound  sp,DWORD PTR [di+0x20]
     9a6:	69 6e 73 74 61       	imul   bp,WORD PTR [bp+0x73],0x6174
     9ab:	6c                   	ins    BYTE PTR es:[di],dx
     9ac:	6c                   	ins    BYTE PTR es:[di],dx
     9ad:	65 64 2e 00 00       	gs fs add BYTE PTR cs:[bx+si],al
     9b2:	c3                   	ret
     9b3:	11 b8 77 a3          	adc    WORD PTR [bx+si-0x5c89],di
     9b7:	10 df                	adc    bh,bl
     9b9:	37                   	aaa
     9ba:	44                   	inc    sp
     9bb:	38 f4                	cmp    ah,dh
     9bd:	52                   	push   dx
     9be:	f0 48                	lock dec ax
     9c0:	e2 37                	loop   0x9f9
     9c2:	3b 2f                	cmp    bp,WORD PTR [bx]
     9c4:	72 00                	jb     0x9c6
     9c6:	06                   	push   es
     9c7:	49                   	dec    cx
     9c8:	ec                   	in     al,dx
     9c9:	35 06 49             	xor    ax,0x4906
     9cc:	34 38                	xor    al,0x38
     9ce:	0b 00                	or     ax,WORD PTR [bx+si]
     9d0:	b0 0e                	mov    al,0xe
     9d2:	a7                   	cmps   WORD PTR ds:[si],WORD PTR es:[di]
     9d3:	4a                   	dec    dx
     9d4:	56                   	push   si
     9d5:	00 72 4c             	add    BYTE PTR [bp+si+0x4c],dh
     9d8:	08 c0                	or     al,al
     9da:	1f                   	pop    ds
     9db:	49                   	dec    cx
     9dc:	ec                   	in     al,dx
     9dd:	35 35 49             	xor    ax,0x4935
     9e0:	c1 2c d2             	shr    WORD PTR [si],0xd2
     9e3:	00 66 2b             	add    BYTE PTR [bp+0x2b],ah
     9e6:	82 00 b5             	add    BYTE PTR [bx+si],0xb5
     9e9:	3a ce                	cmp    cl,dh
     9eb:	49                   	dec    cx
     9ec:	66 2b 82 00 51       	sub    eax,DWORD PTR [bp+si+0x5100]
     9f1:	3b 03                	cmp    ax,WORD PTR [bp+di]
     9f3:	35 18 0a             	xor    ax,0xa18
     9f6:	b1 67                	mov    cl,0x67
     9f8:	34 32                	xor    al,0x32
     9fa:	ca 00 72             	retf   0x7200
     9fd:	19 ee                	sbb    si,bp
     9ff:	31 c4                	xor    sp,ax
     a01:	00 5b 2b             	add    BYTE PTR [bp+di+0x2b],bl
     a04:	80 00 ea             	add    BYTE PTR [bx+si],0xea
     a07:	67 0a 00             	or     al,BYTE PTR [eax]
     a0a:	9d                   	popf
     a0b:	19 06 00 a7          	sbb    WORD PTR ds:0xa700,ax
     a0f:	62 03                	bound  ax,DWORD PTR [bp+di]
     a11:	00 2e 00 38          	add    BYTE PTR ds:0x3800,ch
     a15:	2f                   	das
     a16:	d8 00                	fadd   DWORD PTR [bx+si]
     a18:	2c 49                	sub    al,0x49
     a1a:	e5 37                	in     ax,0x37
     a1c:	b0 0e                	mov    al,0xe
     a1e:	a7                   	cmps   WORD PTR ds:[si],WORD PTR es:[di]
     a1f:	4a                   	dec    dx
     a20:	56                   	push   si
     a21:	00 72 4c             	add    BYTE PTR [bp+si+0x4c],dh
     a24:	08 c0                	or     al,al
     a26:	2c 49                	sub    al,0x49
     a28:	4a                   	dec    dx
     a29:	1f                   	pop    ds
     a2a:	62 0a                	bound  cx,DWORD PTR [bp+si]
     a2c:	35 49 ec             	xor    ax,0xec49
     a2f:	35 4b 49             	xor    ax,0x494b
     a32:	65 49                	gs dec cx
     a34:	40                   	inc    ax
     a35:	0a ff                	or     bh,bh
     a37:	ff 2c                	jmp    DWORD PTR [si]
     a39:	49                   	dec    cx
     a3a:	4a                   	dec    dx
     a3b:	1f                   	pop    ds
     a3c:	62 0a                	bound  cx,DWORD PTR [bp+si]
     a3e:	65 49                	gs dec cx
     a40:	ff                   	(bad)
     a41:	ff                   	(bad)
     a42:	ff                   	(bad)
     a43:	ff 35                	push   WORD PTR [di]
     a45:	49                   	dec    cx
     a46:	e2 37                	loop   0xa7f
     a48:	3b 2f                	cmp    bp,WORD PTR [bx]
     a4a:	72 00                	jb     0xa4c
     a4c:	35 49 e5             	xor    ax,0xe549
     a4f:	37                   	aaa
     a50:	b0 0e                	mov    al,0xe
     a52:	a7                   	cmps   WORD PTR ds:[si],WORD PTR es:[di]
     a53:	4a                   	dec    dx
     a54:	56                   	push   si
     a55:	00 72 4c             	add    BYTE PTR [bp+si+0x4c],dh
     a58:	08 c0                	or     al,al
     a5a:	35 49 4a             	xor    ax,0x4a49
     a5d:	1f                   	pop    ds
     a5e:	62 0a                	bound  cx,DWORD PTR [bp+si]
     a60:	4b                   	dec    bx
     a61:	49                   	dec    cx
     a62:	d9 65 5e             	fldenv [di+0x5e]
     a65:	0e                   	push   cs
     a66:	5b                   	pop    bx
     a67:	0e                   	push   cs
     a68:	35 49 34             	xor    ax,0x3449
     a6b:	38 0b                	cmp    BYTE PTR [bp+di],cl
     a6d:	00 b0 0e a7          	add    BYTE PTR [bx+si-0x58f2],dh
     a71:	4a                   	dec    dx
     a72:	56                   	push   si
     a73:	00 72 4c             	add    BYTE PTR [bp+si+0x4c],dh
     a76:	08 c0                	or     al,al
     a78:	35 49 b8             	xor    ax,0xb849
     a7b:	2c dc                	sub    al,0xdc
     a7d:	00 ed                	add    ch,ch
     a7f:	37                   	aaa
     a80:	7b 0e                	jnp    0xa90
     a82:	ef                   	out    dx,ax
     a83:	75 9a                	jne    0xa1f
     a85:	38 06 00 8a          	cmp    BYTE PTR ds:0x8a00,al
     a89:	0a 01                	or     al,BYTE PTR [bx+di]
     a8b:	00 5c 00             	add    BYTE PTR [si+0x0],bl
     a8e:	ff                   	(bad)
     a8f:	3d 00 35             	cmp    ax,0x3500
     a92:	ae                   	scas   al,BYTE PTR es:[di]
     a93:	0a 1f                	or     bl,BYTE PTR [bx]
     a95:	49                   	dec    cx
     a96:	b8 2c dc             	mov    ax,0xdc2c
     a99:	00 9a 38 06          	add    BYTE PTR [bp+si+0x638],bl
     a9d:	00 a0 0a 01          	add    BYTE PTR [bx+si+0x10a],ah
     aa1:	00 5c 00             	add    BYTE PTR [si+0x0],bl
     aa4:	47                   	inc    di
     aa5:	3d 36 31             	cmp    ax,0x3136
     aa8:	dc 00                	fadd   QWORD PTR [bx+si]
     aaa:	35 49 ec             	xor    ax,0xec49
     aad:	35 35 49             	xor    ax,0x4935
     ab0:	b6 7e                	mov    dh,0x7e
     ab2:	fe                   	(bad)
     ab3:	ff 35                	push   WORD PTR [di]
     ab5:	49                   	dec    cx
     ab6:	b8 2c dc             	mov    ax,0xdc2c
     ab9:	00 81 53 35          	add    BYTE PTR [bx+di+0x3553],al
     abd:	49                   	dec    cx
     abe:	ce                   	into
     abf:	19 e5                	sbb    bp,sp
     ac1:	37                   	aaa
     ac2:	80 39 03             	cmp    BYTE PTR [bx+di],0x3
     ac5:	35 cc 0a             	xor    ax,0xacc
     ac8:	41                   	inc    cx
     ac9:	1f                   	pop    ds
     aca:	d0 0b                	ror    BYTE PTR [bp+di],1
     acc:	35 49 9a             	xor    ax,0x9a49
     acf:	38 06 00 d4          	cmp    BYTE PTR ds:0xd400,al
     ad3:	0a 01                	or     al,BYTE PTR [bx+di]
     ad5:	00 5c 00             	add    BYTE PTR [si+0x0],bl
     ad8:	7b 53                	jnp    0xb2d
     ada:	35 49 fe             	xor    ax,0xfe49
     add:	37                   	aaa
     ade:	3b 2f                	cmp    bp,WORD PTR [bx]
     ae0:	de 00                	fiadd  WORD PTR [bx+si]
     ae2:	35 49 04             	xor    ax,0x449
     ae5:	38 7b 0e             	cmp    BYTE PTR [bp+di+0xe],bh
     ae8:	b8 2c dc             	mov    ax,0xdc2c
     aeb:	00 c3                	add    bl,al
     aed:	11 9a 38 06          	adc    WORD PTR [bp+si+0x638],bx
     af1:	00 f4                	add    ah,dh
     af3:	0a 01                	or     al,BYTE PTR [bx+di]
     af5:	00 5c 00             	add    BYTE PTR [si+0x0],bl
     af8:	c3                   	ret
     af9:	11 35                	adc    WORD PTR [di],si
     afb:	75 50                	jne    0xb4d
     afd:	10 3b                	adc    BYTE PTR [bp+di],bh
     aff:	2f                   	das
     b00:	e0 00                	loopne 0xb02
     b02:	35 49 a5             	xor    ax,0xa549
     b05:	2c e0                	sub    al,0xe0
     b07:	00 e5                	add    ch,ah
     b09:	37                   	aaa
     b0a:	80 39 fa             	cmp    BYTE PTR [bx+di],0xfa
     b0d:	34 b2                	xor    al,0xb2
     b0f:	0b 1f                	or     bx,WORD PTR [bx]
     b11:	49                   	dec    cx
     b12:	b8 2c dc             	mov    ax,0xdc2c
     b15:	00 a5 2c de          	add    BYTE PTR [di-0x21d4],ah
     b19:	00 ed                	add    ch,ch
     b1b:	37                   	aaa
     b1c:	d3 38                	sar    WORD PTR [bx+si],cl
     b1e:	7b 0e                	jnp    0xb2e
     b20:	a5                   	movs   WORD PTR es:[di],WORD PTR ds:[si]
     b21:	2c e0                	sub    al,0xe0
     b23:	00 a5 2c de          	add    BYTE PTR [di-0x21d4],ah
     b27:	00 e1                	add    cl,ah
     b29:	38 ed                	cmp    ch,ch
     b2b:	37                   	aaa
     b2c:	e1 38                	loope  0xb66
     b2e:	7b 0e                	jnp    0xb3e
     b30:	bc 75 9a             	mov    sp,0x9a75
     b33:	2f                   	das
     b34:	e2 00                	loop   0xb36
     b36:	1f                   	pop    ds
     b37:	49                   	dec    cx
     b38:	e5 37                	in     ax,0x37
     b3a:	d7                   	xlat   BYTE PTR ds:[bx]
     b3b:	19 1f                	sbb    WORD PTR [bx],bx
     b3d:	49                   	dec    cx
     b3e:	34 32                	xor    al,0x32
     b40:	e2 00                	loop   0xb42
     b42:	01 54 1f             	add    WORD PTR [si+0x1f],dx
     b45:	49                   	dec    cx
     b46:	ce                   	into
     b47:	19 e5                	sbb    bp,sp
     b49:	37                   	aaa
     b4a:	80 39 ce             	cmp    BYTE PTR [bx+di],0xce
     b4d:	19 34                	sbb    WORD PTR [si],si
     b4f:	38 4b 00             	cmp    BYTE PTR [bp+di+0x0],cl
     b52:	80 39 e7             	cmp    BYTE PTR [bx+di],0xe7
     b55:	39 03                	cmp    WORD PTR [bp+di],ax
     b57:	35 5e 0b             	xor    ax,0xb5e
     b5a:	41                   	inc    cx
     b5b:	1f                   	pop    ds
     b5c:	d0 0b                	ror    BYTE PTR [bp+di],1
     b5e:	1f                   	pop    ds
     b5f:	49                   	dec    cx
     b60:	e5 37                	in     ax,0x37
     b62:	d7                   	xlat   BYTE PTR ds:[bx]
     b63:	19 1f                	sbb    WORD PTR [bx],bx
     b65:	49                   	dec    cx
     b66:	34 32                	xor    al,0x32
     b68:	e2 00                	loop   0xb6a
     b6a:	7b 53                	jnp    0xbbf
     b6c:	1f                   	pop    ds
     b6d:	49                   	dec    cx
     b6e:	ce                   	into
     b6f:	19 e5                	sbb    bp,sp
     b71:	37                   	aaa
     b72:	80 39 03             	cmp    BYTE PTR [bx+di],0x3
     b75:	35 7c 0b             	xor    ax,0xb7c
     b78:	41                   	inc    cx
     b79:	1f                   	pop    ds
     b7a:	d0 0b                	ror    BYTE PTR [bp+di],1
     b7c:	1f                   	pop    ds
     b7d:	49                   	dec    cx
     b7e:	a5                   	movs   WORD PTR es:[di],WORD PTR ds:[si]
     b7f:	2c e0                	sub    al,0xe0
     b81:	00 3b                	add    BYTE PTR [bp+di],bh
     b83:	2f                   	das
     b84:	de 00                	fiadd  WORD PTR [bx+si]
     b86:	1f                   	pop    ds
     b87:	49                   	dec    cx
     b88:	a5                   	movs   WORD PTR es:[di],WORD PTR ds:[si]
     b89:	2c de                	sub    al,0xde
     b8b:	00 ed                	add    ch,ch
     b8d:	37                   	aaa
     b8e:	d3 38                	sar    WORD PTR [bx+si],cl
     b90:	7b 0e                	jnp    0xba0
     b92:	b8 2c dc             	mov    ax,0xdc2c
     b95:	00 c3                	add    bl,al
     b97:	11 9a 38 06          	adc    WORD PTR [bp+si+0x638],bx
     b9b:	00 9e 0b 01          	add    BYTE PTR [bp+0x10b],bl
     b9f:	00 5c 00             	add    BYTE PTR [si+0x0],bl
     ba2:	c3                   	ret
     ba3:	11 35                	adc    WORD PTR [di],si
     ba5:	75 50                	jne    0xbf7
     ba7:	10 3b                	adc    BYTE PTR [bp+di],bh
     ba9:	2f                   	das
     baa:	e0 00                	loopne 0xbac
     bac:	35 49 f8             	xor    ax,0xf849
     baf:	35 04 0b             	xor    ax,0xb04
     bb2:	35 49 3d             	xor    ax,0x3d49
     bb5:	38 3b                	cmp    BYTE PTR [bp+di],bh
     bb7:	2f                   	das
     bb8:	da 00                	fiadd  DWORD PTR [bx+si]
     bba:	35 49 e5             	xor    ax,0xe549
     bbd:	37                   	aaa
     bbe:	b0 0e                	mov    al,0xe
     bc0:	a7                   	cmps   WORD PTR ds:[si],WORD PTR es:[di]
     bc1:	4a                   	dec    dx
     bc2:	56                   	push   si
     bc3:	00 72 4c             	add    BYTE PTR [bp+si+0x4c],dh
     bc6:	08 c0                	or     al,al
     bc8:	35 49 4a             	xor    ax,0x4a49
     bcb:	1f                   	pop    ds
     bcc:	50                   	push   ax
     bcd:	0c ea                	or     al,0xea
     bcf:	48                   	dec    ax
     bd0:	65 49                	gs dec cx
     bd2:	ff                   	(bad)
     bd3:	ff                   	(bad)
     bd4:	ff                   	(bad)
     bd5:	ff 35                	push   WORD PTR [di]
     bd7:	49                   	dec    cx
     bd8:	9a 38 48 00 de       	call   0xde00:0x4838
     bdd:	0b 42 00             	or     ax,WORD PTR [bp+si+0x0]
     be0:	45                   	inc    bp
     be1:	72 72                	jb     0xc55
     be3:	6f                   	outs   dx,WORD PTR ds:[si]
     be4:	72 20                	jb     0xc06
     be6:	57                   	push   di
     be7:	68 69 6c             	push   0x6c69
     bea:	65 20 41 74          	and    BYTE PTR gs:[bx+di+0x74],al
     bee:	74 65                	je     0xc55
     bf0:	6d                   	ins    WORD PTR es:[di],dx
     bf1:	70 74                	jo     0xc67
     bf3:	69 6e 67 20 74       	imul   bp,WORD PTR [bp+0x67],0x7420
     bf8:	6f                   	outs   dx,WORD PTR ds:[si]
     bf9:	20 43 72             	and    BYTE PTR [bp+di+0x72],al
     bfc:	65 61                	gs popa
     bfe:	74 65                	je     0xc65
     c00:	20 44 69             	and    BYTE PTR [si+0x69],al
     c03:	72 65                	jb     0xc6a
     c05:	63 74 6f             	arpl   WORD PTR [si+0x6f],si
     c08:	72 69                	jb     0xc73
     c0a:	65 73 20             	gs jae 0xc2d
     c0d:	6f                   	outs   dx,WORD PTR ds:[si]
     c0e:	6e                   	outs   dx,BYTE PTR ds:[si]
     c0f:	20 44 65             	and    BYTE PTR [si+0x65],al
     c12:	73 74                	jae    0xc88
     c14:	69 6e 61 74 69       	imul   bp,WORD PTR [bp+0x61],0x6974
     c19:	6f                   	outs   dx,WORD PTR ds:[si]
     c1a:	6e                   	outs   dx,BYTE PTR ds:[si]
     c1b:	20 44 72             	and    BYTE PTR [si+0x72],al
     c1e:	69 76 65 2e 00       	imul   si,WORD PTR [bp+0x65],0x2e
     c23:	00 34                	add    BYTE PTR [si],dh
     c25:	38 30                	cmp    BYTE PTR [bx+si],dh
     c27:	00 9a 38 0a          	add    BYTE PTR [bp+si+0xa38],bl
     c2b:	00 2e 0c 05          	add    BYTE PTR ds:0x50c,ch
     c2f:	00 53 45             	add    BYTE PTR [bp+di+0x45],dl
     c32:	54                   	push   sp
     c33:	55                   	push   bp
     c34:	50                   	push   ax
     c35:	00 f4                	add    ah,dh
     c37:	52                   	push   dx
     c38:	35 49 e2             	xor    ax,0xe249
     c3b:	37                   	aaa
     c3c:	3b 2f                	cmp    bp,WORD PTR [bx]
     c3e:	da 00                	fiadd  DWORD PTR [bx+si]
     c40:	35 49 e5             	xor    ax,0xe549
     c43:	37                   	aaa
     c44:	b0 0e                	mov    al,0xe
     c46:	a7                   	cmps   WORD PTR ds:[si],WORD PTR es:[di]
     c47:	4a                   	dec    dx
     c48:	56                   	push   si
     c49:	00 72 4c             	add    BYTE PTR [bp+si+0x4c],dh
     c4c:	08 c0                	or     al,al
     c4e:	4b                   	dec    bx
     c4f:	49                   	dec    cx
     c50:	d9 65 5e             	fldenv [di+0x5e]
     c53:	0e                   	push   cs
     c54:	5b                   	pop    bx
     c55:	0e                   	push   cs
     c56:	35 49 34             	xor    ax,0x3449
     c59:	38 0b                	cmp    BYTE PTR [bp+di],cl
     c5b:	00 b0 0e a7          	add    BYTE PTR [bx+si-0x58f2],dh
     c5f:	4a                   	dec    dx
     c60:	56                   	push   si
     c61:	00 72 4c             	add    BYTE PTR [bp+si+0x4c],dh
     c64:	08 c0                	or     al,al
     c66:	35 49 b6             	xor    ax,0xb649
     c69:	7e fe                	jle    0xc69
     c6b:	ff 35                	push   WORD PTR [di]
     c6d:	49                   	dec    cx
     c6e:	9a 38 14 00 74       	call   0x7400:0x1438
     c73:	0c 0f                	or     al,0xf
     c75:	00 50 72             	add    BYTE PTR [bx+si+0x72],dl
     c78:	6f                   	outs   dx,WORD PTR ds:[si]
     c79:	67 4d                	addr32 dec bp
     c7b:	61                   	popa
     c7c:	6e                   	outs   dx,BYTE PTR ds:[si]
     c7d:	7c 50                	jl     0xccf
     c7f:	72 6f                	jb     0xcf0
     c81:	67 6d                	ins    WORD PTR es:[edi],dx
     c83:	61                   	popa
     c84:	6e                   	outs   dx,BYTE PTR ds:[si]
     c85:	00 c3                	add    bl,al
     c87:	11 7f 4a             	adc    WORD PTR [bx+0x4a],di
     c8a:	e6 00                	out    0x0,al
     c8c:	63 4a 01             	arpl   WORD PTR [bp+si+0x1],cx
     c8f:	00 72 4c             	add    BYTE PTR [bp+si+0x4c],dh
     c92:	02 00                	add    al,BYTE PTR [bx+si]
     c94:	35 49 f8             	xor    ax,0xf849
     c97:	37                   	aaa
     c98:	b0 0e                	mov    al,0xe
     c9a:	7f 4a                	jg     0xce6
     c9c:	e6 00                	out    0x0,al
     c9e:	63 4a 01             	arpl   WORD PTR [bp+si+0x1],cx
     ca1:	00 72 4c             	add    BYTE PTR [bp+si+0x4c],dh
     ca4:	03 00                	add    ax,WORD PTR [bx+si]
     ca6:	35 49 fd             	xor    ax,0xfd49
     ca9:	31 ec                	xor    sp,bp
     cab:	00 ed                	add    ch,ch
     cad:	37                   	aaa
     cae:	28 38                	sub    BYTE PTR [bx+si],bh
     cb0:	7e 1a                	jle    0xccc
     cb2:	e4 ff                	in     al,0xff
     cb4:	c8 0c 2f 49          	enter  0x2f0c,0x49
     cb8:	14 53                	adc    al,0x53
     cba:	38 2f                	cmp    BYTE PTR [bx],ch
     cbc:	ee                   	out    dx,al
     cbd:	00 35                	add    BYTE PTR [di],dh
     cbf:	49                   	dec    cx
     cc0:	fd                   	std
     cc1:	31 ec                	xor    sp,bp
     cc3:	00 87 1c e4          	add    BYTE PTR [bx-0x1be4],al
     cc7:	ff b6 0c 35          	push   WORD PTR [bp+0x350c]
     ccb:	49                   	dec    cx
     ccc:	34 38                	xor    al,0x38
     cce:	64 00 b0 0e 7f       	add    BYTE PTR fs:[bx+si+0x7f0e],dh
     cd3:	4a                   	dec    dx
     cd4:	e6 00                	out    0x0,al
     cd6:	63 4a 01             	arpl   WORD PTR [bp+si+0x1],cx
     cd9:	00 72 4c             	add    BYTE PTR [bp+si+0x4c],dh
     cdc:	04 00                	add    al,0x0
     cde:	35 49 b1             	xor    ax,0xb149
     ce1:	67 7f 4a             	addr32 jg 0xd2e
     ce4:	e6 00                	out    0x0,al
     ce6:	63 4a 01             	arpl   WORD PTR [bp+si+0x1],cx
     ce9:	00 c3                	add    bl,al
     ceb:	4f                   	dec    di
     cec:	67 37                	addr32 aaa
     cee:	9a 38 12 00 f4       	call   0xf400:0x1238
     cf3:	0c 0d                	or     al,0xd
     cf5:	00 5b 43             	add    BYTE PTR [bp+di+0x43],bl
     cf8:	72 65                	jb     0xd5f
     cfa:	61                   	popa
     cfb:	74 65                	je     0xd62
     cfd:	47                   	inc    di
     cfe:	72 6f                	jb     0xd6f
     d00:	75 70                	jne    0xd72
     d02:	28 00                	sub    BYTE PTR [bx+si],al
     d04:	b8 2c e8             	mov    ax,0xe82c
     d07:	00 47 3d             	add    BYTE PTR [bx+0x3d],al
     d0a:	34 38                	xor    al,0x38
     d0c:	2c 00                	sub    al,0x0
     d0e:	c9                   	leave
     d0f:	74 47                	je     0xd58
     d11:	3d b8 2c             	cmp    ax,0x2cb8
     d14:	ea 00 47 3d 9a       	jmp    0x9a3d:0x4700
     d19:	38 08                	cmp    BYTE PTR [bx+si],cl
     d1b:	00 1e 0d 02          	add    BYTE PTR ds:0x20d,bl
     d1f:	00 29                	add    BYTE PTR [bx+di],ch
     d21:	5d                   	pop    bp
     d22:	00 00                	add    BYTE PTR [bx+si],al
     d24:	47                   	inc    di
     d25:	3d 61 4b             	cmp    ax,0x4b61
     d28:	58                   	pop    ax
     d29:	00 04                	add    BYTE PTR [si],al
     d2b:	00 58 4b             	add    BYTE PTR [bx+si+0x4b],bl
     d2e:	07                   	pop    es
     d2f:	00 01                	add    BYTE PTR [bx+di],al
     d31:	00 fc                	add    ah,bh
     d33:	4f                   	dec    di
     d34:	01 00                	add    WORD PTR [bx+si],ax
     d36:	6a 37                	push   0x37
     d38:	35 49 34             	xor    ax,0x3449
     d3b:	38 32                	cmp    BYTE PTR [bp+si],dh
     d3d:	00 b0 0e 7f          	add    BYTE PTR [bx+si+0x7f0e],dh
     d41:	4a                   	dec    dx
     d42:	e6 00                	out    0x0,al
     d44:	63 4a 01             	arpl   WORD PTR [bp+si+0x1],cx
     d47:	00 72 4c             	add    BYTE PTR [bp+si+0x4c],dh
     d4a:	04 00                	add    al,0x0
     d4c:	35 49 e5             	xor    ax,0xe549
     d4f:	37                   	aaa
     d50:	b0 0e                	mov    al,0xe
     d52:	7f 4a                	jg     0xd9e
     d54:	e6 00                	out    0x0,al
     d56:	63 4a 01             	arpl   WORD PTR [bp+si+0x1],cx
     d59:	00 72 4c             	add    BYTE PTR [bp+si+0x4c],dh
     d5c:	03 00                	add    ax,WORD PTR [bx+si]
     d5e:	35 49 e5             	xor    ax,0xe549
     d61:	37                   	aaa
     d62:	b0 0e                	mov    al,0xe
     d64:	a7                   	cmps   WORD PTR ds:[si],WORD PTR es:[di]
     d65:	4a                   	dec    dx
     d66:	56                   	push   si
     d67:	00 72 4c             	add    BYTE PTR [bp+si+0x4c],dh
     d6a:	08 c0                	or     al,al
     d6c:	4b                   	dec    bx
     d6d:	49                   	dec    cx
     d6e:	d9 65 5e             	fldenv [di+0x5e]
     d71:	0e                   	push   cs
     d72:	5b                   	pop    bx
     d73:	0e                   	push   cs
     d74:	35 49 34             	xor    ax,0x3449
     d77:	38 0b                	cmp    BYTE PTR [bp+di],cl
     d79:	00 b0 0e a7          	add    BYTE PTR [bx+si-0x58f2],dh
     d7d:	4a                   	dec    dx
     d7e:	56                   	push   si
     d7f:	00 72 4c             	add    BYTE PTR [bp+si+0x4c],dh
     d82:	08 c0                	or     al,al
     d84:	35 49 b6             	xor    ax,0xb649
     d87:	7e fe                	jle    0xd87
     d89:	ff 35                	push   WORD PTR [di]
     d8b:	49                   	dec    cx
     d8c:	9a 38 14 00 92       	call   0x9200:0x1438
     d91:	0d 0f 00             	or     ax,0xf
     d94:	50                   	push   ax
     d95:	72 6f                	jb     0xe06
     d97:	67 4d                	addr32 dec bp
     d99:	61                   	popa
     d9a:	6e                   	outs   dx,BYTE PTR ds:[si]
     d9b:	7c 50                	jl     0xded
     d9d:	72 6f                	jb     0xe0e
     d9f:	67 6d                	ins    WORD PTR es:[edi],dx
     da1:	61                   	popa
     da2:	6e                   	outs   dx,BYTE PTR ds:[si]
     da3:	00 c3                	add    bl,al
     da5:	11 7f 4a             	adc    WORD PTR [bx+0x4a],di
     da8:	f2 00 63 4a          	repnz add BYTE PTR [bp+di+0x4a],ah
     dac:	01 00                	add    WORD PTR [bx+si],ax
     dae:	72 4c                	jb     0xdfc
     db0:	02 00                	add    al,BYTE PTR [bx+si]
     db2:	35 49 f8             	xor    ax,0xf849
     db5:	37                   	aaa
     db6:	b0 0e                	mov    al,0xe
     db8:	7f 4a                	jg     0xe04
     dba:	f2 00 63 4a          	repnz add BYTE PTR [bp+di+0x4a],ah
     dbe:	01 00                	add    WORD PTR [bx+si],ax
     dc0:	72 4c                	jb     0xe0e
     dc2:	03 00                	add    ax,WORD PTR [bx+si]
     dc4:	35 49 fd             	xor    ax,0xfd49
     dc7:	31 fa                	xor    dx,di
     dc9:	00 ed                	add    ch,ch
     dcb:	37                   	aaa
     dcc:	28 38                	sub    BYTE PTR [bx+si],bh
     dce:	7e 1a                	jle    0xdea
     dd0:	e4 ff                	in     al,0xff
     dd2:	e6 0d                	out    0xd,al
     dd4:	2f                   	das
     dd5:	49                   	dec    cx
     dd6:	14 53                	adc    al,0x53
     dd8:	38 2f                	cmp    BYTE PTR [bx],ch
     dda:	fc                   	cld
     ddb:	00 35                	add    BYTE PTR [di],dh
     ddd:	49                   	dec    cx
     dde:	fd                   	std
     ddf:	31 fa                	xor    dx,di
     de1:	00 87 1c e4          	add    BYTE PTR [bx-0x1be4],al
     de5:	ff d4                	call   sp
     de7:	0d 35 49             	or     ax,0x4935
     dea:	34 38                	xor    al,0x38
     dec:	64 00 b0 0e 7f       	add    BYTE PTR fs:[bx+si+0x7f0e],dh
     df1:	4a                   	dec    dx
     df2:	f2 00 63 4a          	repnz add BYTE PTR [bp+di+0x4a],ah
     df6:	01 00                	add    WORD PTR [bx+si],ax
     df8:	72 4c                	jb     0xe46
     dfa:	04 00                	add    al,0x0
     dfc:	35 49 83             	xor    ax,0x8349
     dff:	2a 42 00             	sub    al,BYTE PTR [bp+si+0x0]
     e02:	00 35                	add    BYTE PTR [di],dh
     e04:	56                   	push   si
     e05:	0e                   	push   cs
     e06:	1f                   	pop    ds
     e07:	49                   	dec    cx
     e08:	b1 67                	mov    cl,0x67
     e0a:	7f 4a                	jg     0xe56
     e0c:	f2 00 63 4a          	repnz add BYTE PTR [bp+di+0x4a],ah
     e10:	01 00                	add    WORD PTR [bx+si],ax
     e12:	c3                   	ret
     e13:	4f                   	dec    di
     e14:	67 37                	addr32 aaa
     e16:	9a 38 12 00 1c       	call   0x1c00:0x1238
     e1b:	0e                   	push   cs
     e1c:	0d 00 5b             	or     ax,0x5b00
     e1f:	52                   	push   dx
     e20:	65 70 6c             	gs jo  0xe8f
     e23:	61                   	popa
     e24:	63 65 49             	arpl   WORD PTR [di+0x49],sp
     e27:	74 65                	je     0xe8e
     e29:	6d                   	ins    WORD PTR es:[di],dx
     e2a:	28 00                	sub    BYTE PTR [bx+si],al
     e2c:	b8 2c f6             	mov    ax,0xf62c
     e2f:	00 47 3d             	add    BYTE PTR [bx+0x3d],al
     e32:	9a 38 08 00 38       	call   0x3800:0x838
     e37:	0e                   	push   cs
     e38:	02 00                	add    al,BYTE PTR [bx+si]
     e3a:	29 5d 00             	sub    WORD PTR [di+0x0],bx
     e3d:	00 47 3d             	add    BYTE PTR [bx+0x3d],al
     e40:	61                   	popa
     e41:	4b                   	dec    bx
     e42:	58                   	pop    ax
     e43:	00 04                	add    BYTE PTR [si],al
     e45:	00 58 4b             	add    BYTE PTR [bx+si+0x4b],bl
     e48:	07                   	pop    es
     e49:	00 01                	add    BYTE PTR [bx+di],al
     e4b:	00 fc                	add    ah,bh
     e4d:	4f                   	dec    di
     e4e:	01 00                	add    WORD PTR [bx+si],ax
     e50:	6a 37                	push   0x37
     e52:	35 49 ec             	xor    ax,0xec49
     e55:	35 35 49             	xor    ax,0x4935
     e58:	b1 67                	mov    cl,0x67
     e5a:	7f 4a                	jg     0xea6
     e5c:	f2 00 63 4a          	repnz add BYTE PTR [bp+di+0x4a],ah
     e60:	01 00                	add    WORD PTR [bx+si],ax
     e62:	c3                   	ret
     e63:	4f                   	dec    di
     e64:	67 37                	addr32 aaa
     e66:	9a 38 0e 00 6c       	call   0x6c00:0xe38
     e6b:	0e                   	push   cs
     e6c:	09 00                	or     WORD PTR [bx+si],ax
     e6e:	5b                   	pop    bx
     e6f:	41                   	inc    cx
     e70:	64 64 49             	fs fs dec cx
     e73:	74 65                	je     0xeda
     e75:	6d                   	ins    WORD PTR es:[di],dx
     e76:	28 00                	sub    BYTE PTR [bx+si],al
     e78:	b8 2c f4             	mov    ax,0xf42c
     e7b:	00 47 3d             	add    BYTE PTR [bx+0x3d],al
     e7e:	34 38                	xor    al,0x38
     e80:	2c 00                	sub    al,0x0
     e82:	c9                   	leave
     e83:	74 47                	je     0xecc
     e85:	3d b8 2c             	cmp    ax,0x2cb8
     e88:	f6 00 47             	test   BYTE PTR [bx+si],0x47
     e8b:	3d 34 38             	cmp    ax,0x3834
     e8e:	2c 00                	sub    al,0x0
     e90:	c9                   	leave
     e91:	74 47                	je     0xeda
     e93:	3d b8 2c             	cmp    ax,0x2cb8
     e96:	f8                   	clc
     e97:	00 47 3d             	add    BYTE PTR [bx+0x3d],al
     e9a:	9a 38 0a 00 a0       	call   0xa000:0xa38
     e9f:	0e                   	push   cs
     ea0:	04 00                	add    al,0x0
     ea2:	2c 2c                	sub    al,0x2c
     ea4:	29 5d 00             	sub    WORD PTR [di+0x0],bx
     ea7:	00 47 3d             	add    BYTE PTR [bx+0x3d],al
     eaa:	61                   	popa
     eab:	4b                   	dec    bx
     eac:	58                   	pop    ax
     ead:	00 04                	add    BYTE PTR [si],al
     eaf:	00 58 4b             	add    BYTE PTR [bx+si+0x4b],bl
     eb2:	07                   	pop    es
     eb3:	00 01                	add    BYTE PTR [bx+di],al
     eb5:	00 fc                	add    ah,bh
     eb7:	4f                   	dec    di
     eb8:	01 00                	add    WORD PTR [bx+si],ax
     eba:	6a 37                	push   0x37
     ebc:	35 49 b1             	xor    ax,0xb149
     ebf:	67 7f 4a             	addr32 jg 0xf0c
     ec2:	f2 00 63 4a          	repnz add BYTE PTR [bp+di+0x4a],ah
     ec6:	01 00                	add    WORD PTR [bx+si],ax
     ec8:	c3                   	ret
     ec9:	4f                   	dec    di
     eca:	67 37                	addr32 aaa
     ecc:	9a 38 1e 00 d2       	call   0xd200:0x1e38
     ed1:	0e                   	push   cs
     ed2:	19 00                	sbb    WORD PTR [bx+si],ax
     ed4:	5b                   	pop    bx
     ed5:	53                   	push   bx
     ed6:	68 6f 77             	push   0x776f
     ed9:	47                   	inc    di
     eda:	72 6f                	jb     0xf4b
     edc:	75 70                	jne    0xf4e
     ede:	28 67 72             	sub    BYTE PTR [bx+0x72],ah
     ee1:	6f                   	outs   dx,WORD PTR ds:[si]
     ee2:	75 70                	jne    0xf54
     ee4:	6e                   	outs   dx,BYTE PTR ds:[si]
     ee5:	61                   	popa
     ee6:	6d                   	ins    WORD PTR es:[di],dx
     ee7:	65 2c 20             	gs sub al,0x20
     eea:	31 29                	xor    WORD PTR [bx+di],bp
     eec:	5d                   	pop    bp
     eed:	00 61 4b             	add    BYTE PTR [bx+di+0x4b],ah
     ef0:	58                   	pop    ax
     ef1:	00 04                	add    BYTE PTR [si],al
     ef3:	00 58 4b             	add    BYTE PTR [bx+si+0x4b],bl
     ef6:	07                   	pop    es
     ef7:	00 01                	add    BYTE PTR [bx+di],al
     ef9:	00 fc                	add    ah,bh
     efb:	4f                   	dec    di
     efc:	01 00                	add    WORD PTR [bx+si],ax
     efe:	6a 37                	push   0x37
     f00:	35 49 34             	xor    ax,0x3449
     f03:	38 32                	cmp    BYTE PTR [bp+si],dh
     f05:	00 b0 0e 7f          	add    BYTE PTR [bx+si+0x7f0e],dh
     f09:	4a                   	dec    dx
     f0a:	f2 00 63 4a          	repnz add BYTE PTR [bp+di+0x4a],ah
     f0e:	01 00                	add    WORD PTR [bx+si],ax
     f10:	72 4c                	jb     0xf5e
     f12:	04 00                	add    al,0x0
     f14:	35 49 e5             	xor    ax,0xe549
     f17:	37                   	aaa
     f18:	b0 0e                	mov    al,0xe
     f1a:	7f 4a                	jg     0xf66
     f1c:	f2 00 63 4a          	repnz add BYTE PTR [bp+di+0x4a],ah
     f20:	01 00                	add    WORD PTR [bx+si],ax
     f22:	72 4c                	jb     0xf70
     f24:	03 00                	add    ax,WORD PTR [bx+si]
     f26:	35 49 e5             	xor    ax,0xe549
     f29:	37                   	aaa
     f2a:	b0 0e                	mov    al,0xe
     f2c:	a7                   	cmps   WORD PTR ds:[si],WORD PTR es:[di]
     f2d:	4a                   	dec    dx
     f2e:	56                   	push   si
     f2f:	00 72 4c             	add    BYTE PTR [bp+si+0x4c],dh
     f32:	08 c0                	or     al,al
     f34:	4b                   	dec    bx
     f35:	49                   	dec    cx
     f36:	d9 65 5e             	fldenv [di+0x5e]
     f39:	0e                   	push   cs
     f3a:	5b                   	pop    bx
     f3b:	0e                   	push   cs
     f3c:	35 49 13             	xor    ax,0x1349
     f3f:	36 3b 2f             	cmp    bp,WORD PTR ss:[bx]
     f42:	02 01                	add    al,BYTE PTR [bx+di]
     f44:	35 49 b6             	xor    ax,0xb649
     f47:	7e fe                	jle    0xf47
     f49:	ff 35                	push   WORD PTR [di]
     f4b:	49                   	dec    cx
     f4c:	b8 2c 00             	mov    ax,0x2c
     f4f:	01 a5 2c 02          	add    WORD PTR [di+0x22c],sp
     f53:	01 3b                	add    WORD PTR [bp+di],di
     f55:	37                   	aaa
     f56:	01 00                	add    WORD PTR [bx+si],ax
     f58:	35 49 ce             	xor    ax,0xce49
     f5b:	19 e5                	sbb    bp,sp
     f5d:	37                   	aaa
     f5e:	6d                   	ins    WORD PTR es:[di],dx
     f5f:	39 00                	cmp    WORD PTR [bx+si],ax
     f61:	35 72 0f             	xor    ax,0xf72
     f64:	1f                   	pop    ds
     f65:	49                   	dec    cx
     f66:	3d 38 3b             	cmp    ax,0x3b38
     f69:	2f                   	das
     f6a:	fe 00                	inc    BYTE PTR [bx+si]
     f6c:	35 49 fe             	xor    ax,0xfe49
     f6f:	35 7e 0f             	xor    ax,0xf7e
     f72:	1f                   	pop    ds
     f73:	49                   	dec    cx
     f74:	e2 37                	loop   0xfad
     f76:	3b 2f                	cmp    bp,WORD PTR [bx]
     f78:	fe 00                	inc    BYTE PTR [bx+si]
     f7a:	35 49 ec             	xor    ax,0xec49
     f7d:	35 35 49             	xor    ax,0x4935
     f80:	a5                   	movs   WORD PTR es:[di],WORD PTR ds:[si]
     f81:	2c 02                	sub    al,0x2
     f83:	01 31                	add    WORD PTR [bx+di],si
     f85:	36 01 00             	add    WORD PTR ss:[bx+si],ax
     f88:	4b                   	dec    bx
     f89:	49                   	dec    cx
     f8a:	d9 65 5e             	fldenv [di+0x5e]
     f8d:	0e                   	push   cs
     f8e:	5b                   	pop    bx
     f8f:	0e                   	push   cs
     f90:	35 49 c4             	xor    ax,0xc449
     f93:	2c 06                	sub    al,0x6
     f95:	01 81 53 35          	add    WORD PTR [bx+di+0x3553],ax
     f99:	49                   	dec    cx
     f9a:	b1 67                	mov    cl,0x67
     f9c:	ea 67 00 00 a7       	jmp    0xa700:0x67
     fa1:	62 00                	bound  ax,DWORD PTR [bx+si]
     fa3:	00 0e 00 4b          	add    BYTE PTR ds:0x4b00,cl
     fa7:	2f                   	das
     fa8:	04 01                	add    al,0x1
     faa:	4b                   	dec    bx
     fab:	49                   	dec    cx
     fac:	d9 65 5e             	fldenv [di+0x5e]
     faf:	0e                   	push   cs
     fb0:	5b                   	pop    bx
     fb1:	0e                   	push   cs
     fb2:	35 49 c4             	xor    ax,0xc449
     fb5:	2c 0a                	sub    al,0xa
     fb7:	01 81 53 35          	add    WORD PTR [bx+di+0x3553],ax
     fbb:	49                   	dec    cx
     fbc:	b1 67                	mov    cl,0x67
     fbe:	ea 67 00 00 a7       	jmp    0xa700:0x67
     fc3:	62 00                	bound  ax,DWORD PTR [bx+si]
     fc5:	00 06 00 4b          	add    BYTE PTR ds:0x4b00,al
     fc9:	2f                   	das
     fca:	08 01                	or     BYTE PTR [bx+di],al
     fcc:	4b                   	dec    bx
     fcd:	49                   	dec    cx
     fce:	d9 65 5e             	fldenv [di+0x5e]
     fd1:	0e                   	push   cs
     fd2:	5b                   	pop    bx
     fd3:	0e                   	push   cs
     fd4:	35 49 13             	xor    ax,0x1349
     fd7:	36 3b 2f             	cmp    bp,WORD PTR ss:[bx]
     fda:	10 01                	adc    BYTE PTR [bx+di],al
     fdc:	35 49 b8             	xor    ax,0xb849
     fdf:	2c 0e                	sub    al,0xe
     fe1:	01 a5 2c 10          	add    WORD PTR [di+0x102c],sp
     fe5:	01 3b                	add    WORD PTR [bp+di],di
     fe7:	37                   	aaa
     fe8:	20 01                	and    BYTE PTR [bx+di],al
     fea:	35 49 a5             	xor    ax,0xa549
     fed:	2c 10                	sub    al,0x10
     fef:	01 25                	add    WORD PTR [di],sp
     ff1:	36 4b                	ss dec bx
     ff3:	2f                   	das
     ff4:	0c 01                	or     al,0x1
     ff6:	35 49 a5             	xor    ax,0xa549
     ff9:	2c 10                	sub    al,0x10
     ffb:	01 31                	add    WORD PTR [bx+di],si
     ffd:	36 01 00             	add    WORD PTR ss:[bx+si],ax
    1000:	4b                   	dec    bx
    1001:	49                   	dec    cx
    1002:	d9 65 5e             	fldenv [di+0x5e]
    1005:	0e                   	push   cs
    1006:	5b                   	pop    bx
    1007:	0e                   	push   cs
    1008:	35 49 b6             	xor    ax,0xb649
    100b:	7e fe                	jle    0x100b
    100d:	ff 35                	push   WORD PTR [di]
    100f:	49                   	dec    cx
    1010:	b1 67                	mov    cl,0x67
    1012:	c4 2c                	les    bp,DWORD PTR [si]
    1014:	14 01                	adc    al,0x1
    1016:	72 19                	jb     0x1031
    1018:	f7 31                	div    WORD PTR [bx+di]
    101a:	16                   	push   ss
    101b:	01 ea                	add    dx,bp
    101d:	67 08 00             	or     BYTE PTR [eax],al
    1020:	9d                   	popf
    1021:	19 04                	sbb    WORD PTR [si],ax
    1023:	00 a7 62 02          	add    BYTE PTR [bx+0x262],ah
    1027:	00 1c                	add    BYTE PTR [si],bl
    1029:	00 48 2f             	add    BYTE PTR [bx+si+0x2f],cl
    102c:	18 01                	sbb    BYTE PTR [bx+di],al
    102e:	35 49 c1             	xor    ax,0xc149
    1031:	2c 18                	sub    al,0x18
    1033:	01 e5                	add    bp,sp
    1035:	37                   	aaa
    1036:	7b 0e                	jnp    0x1046
    1038:	51                   	push   cx
    1039:	3b 00                	cmp    ax,WORD PTR [bx+si]
    103b:	35 58 10             	xor    ax,0x1058
    103e:	1f                   	pop    ds
    103f:	49                   	dec    cx
    1040:	9a 38 06 00 46       	call   0x4600:0x638
    1045:	10 00                	adc    BYTE PTR [bx+si],al
    1047:	00 00                	add    BYTE PTR [bx+si],al
    1049:	00 9d 2f 12          	add    BYTE PTR [di+0x122f],bl
    104d:	01 1f                	add    WORD PTR [bx],bx
    104f:	49                   	dec    cx
    1050:	4a                   	dec    dx
    1051:	1f                   	pop    ds
    1052:	5e                   	pop    si
    1053:	15 35 49             	adc    ax,0x4935
    1056:	ec                   	in     al,dx
    1057:	35 35 49             	xor    ax,0x4935
    105a:	c1 2c 18             	shr    WORD PTR [si],0x18
    105d:	01 e5                	add    bp,sp
    105f:	37                   	aaa
    1060:	c9                   	leave
    1061:	74 96                	je     0xff9
    1063:	76 bb                	jbe    0x1020
    1065:	11 a3 10 9a          	adc    WORD PTR [bp+di-0x65f0],sp
    1069:	2f                   	das
    106a:	1a 01                	sbb    al,BYTE PTR [bx+di]
    106c:	35 49 b1             	xor    ax,0xb149
    106f:	67 c4 2c 14          	les    bp,DWORD PTR [esp+edx*1]
    1073:	01 72 19             	add    WORD PTR [bp+si+0x19],si
    1076:	c1 2c 16             	shr    WORD PTR [si],0x16
    1079:	01 c1                	add    cx,ax
    107b:	2c 18                	sub    al,0x18
    107d:	01 34                	add    WORD PTR [si],si
    107f:	32 1a                	xor    bl,BYTE PTR [bp+si]
    1081:	01 72 19             	add    WORD PTR [bp+si+0x19],si
    1084:	ea 67 10 00 9d       	jmp    0x9d00:0x1067
    1089:	19 0c                	sbb    WORD PTR [si],cx
    108b:	00 9d 19 00          	add    BYTE PTR [di+0x19],bl
    108f:	00 a7 62 04          	add    BYTE PTR [bx+0x462],ah
    1093:	00 1a                	add    BYTE PTR [bp+si],bl
    1095:	00 38                	add    BYTE PTR [bx+si],bh
    1097:	2f                   	das
    1098:	1c 01                	sbb    al,0x1
    109a:	35 49 b1             	xor    ax,0xb149
    109d:	67 34 32             	addr32 xor al,0x32
    10a0:	1a 01                	sbb    al,BYTE PTR [bx+di]
    10a2:	72 19                	jb     0x10bd
    10a4:	9a 38 12 00 aa       	call   0xaa00:0x1238
    10a9:	10 0c                	adc    BYTE PTR [si],cl
    10ab:	00 5c 46             	add    BYTE PTR [si+0x46],bl
    10ae:	49                   	dec    cx
    10af:	4c                   	dec    sp
    10b0:	45                   	inc    bp
    10b1:	56                   	push   si
    10b2:	45                   	inc    bp
    10b3:	52                   	push   dx
    10b4:	53                   	push   bx
    10b5:	49                   	dec    cx
    10b6:	4f                   	dec    di
    10b7:	4e                   	dec    si
    10b8:	00 00                	add    BYTE PTR [bx+si],al
    10ba:	63 6a 00             	arpl   WORD PTR [bp+si+0x0],bp
    10bd:	00 72 19             	add    BYTE PTR [bp+si+0x19],dh
    10c0:	f7 31                	div    WORD PTR [bx+di]
    10c2:	1e                   	push   ds
    10c3:	01 fd                	add    bp,di
    10c5:	31 20                	xor    WORD PTR [bx+si],sp
    10c7:	01 ea                	add    dx,bp
    10c9:	67 10 00             	adc    BYTE PTR [eax],al
    10cc:	9d                   	popf
    10cd:	19 0c                	sbb    WORD PTR [si],cx
    10cf:	00 9d 19 08          	add    BYTE PTR [di+0x819],bl
    10d3:	00 a7 62 04          	add    BYTE PTR [bx+0x462],ah
    10d7:	00 38                	add    BYTE PTR [bx+si],bh
    10d9:	00 72 6a             	add    BYTE PTR [bp+si+0x6a],dh
    10dc:	01 00                	add    WORD PTR [bx+si],ax
    10de:	00 00                	add    BYTE PTR [bx+si],al
    10e0:	38 2f                	cmp    BYTE PTR [bx],ch
    10e2:	22 01                	and    al,BYTE PTR [bx+di]
    10e4:	35 49 a2             	xor    ax,0xa249
    10e7:	2c 22                	sub    al,0x22
    10e9:	01 e5                	add    bp,sp
    10eb:	37                   	aaa
    10ec:	6d                   	ins    WORD PTR es:[di],dx
    10ed:	39 00                	cmp    WORD PTR [bx+si],ax
    10ef:	35 3a 13             	xor    ax,0x133a
    10f2:	1f                   	pop    ds
    10f3:	49                   	dec    cx
    10f4:	9a 38 0e 00 fa       	call   0xfa00:0xe38
    10f9:	10 08                	adc    BYTE PTR [bx+si],cl
    10fb:	00 30                	add    BYTE PTR [bx+si],dh
    10fd:	34 30                	xor    al,0x30
    10ff:	39 30                	cmp    WORD PTR [bx+si],si
    1101:	34 45                	xor    al,0x45
    1103:	34 00                	xor    al,0x0
    1105:	00 9a 2f 24          	add    BYTE PTR [bp+si+0x242f],bl
    1109:	01 1f                	add    WORD PTR [bx],bx
    110b:	49                   	dec    cx
    110c:	b1 67                	mov    cl,0x67
    110e:	34 32                	xor    al,0x32
    1110:	1a 01                	sbb    al,BYTE PTR [bx+di]
    1112:	72 19                	jb     0x112d
    1114:	9a 38 16 00 1a       	call   0x1a00:0x1638
    1119:	11 10                	adc    WORD PTR [bx+si],dx
    111b:	00 5c 53             	add    BYTE PTR [si+0x53],bl
    111e:	74 72                	je     0x1192
    1120:	69 6e 67 46 69       	imul   bp,WORD PTR [bp+0x67],0x6946
    1125:	6c                   	ins    BYTE PTR es:[di],dx
    1126:	65 49                	gs dec cx
    1128:	6e                   	outs   dx,BYTE PTR ds:[si]
    1129:	66 6f                	outs   dx,DWORD PTR ds:[si]
    112b:	5c                   	pop    sp
    112c:	00 00                	add    BYTE PTR [bx+si],al
    112e:	c3                   	ret
    112f:	11 34                	adc    WORD PTR [si],si
    1131:	32 24                	xor    ah,BYTE PTR [si]
    1133:	01 c3                	add    bx,ax
    1135:	11 b8 77 9a          	adc    WORD PTR [bx+si-0x6589],di
    1139:	38 12                	cmp    BYTE PTR [bp+si],dl
    113b:	00 3e 11 0c          	add    BYTE PTR ds:0xc11,bh
    113f:	00 5c 43             	add    BYTE PTR [si+0x43],bl
    1142:	6f                   	outs   dx,WORD PTR ds:[si]
    1143:	6d                   	ins    WORD PTR es:[di],dx
    1144:	70 61                	jo     0x11a7
    1146:	6e                   	outs   dx,BYTE PTR ds:[si]
    1147:	79 4e                	jns    0x1197
    1149:	61                   	popa
    114a:	6d                   	ins    WORD PTR es:[di],dx
    114b:	65 00 00             	add    BYTE PTR gs:[bx+si],al
    114e:	c3                   	ret
    114f:	11 b8 77 a3          	adc    WORD PTR [bx+si-0x5c89],di
    1153:	10 63 6a             	adc    BYTE PTR [bp+di+0x6a],ah
    1156:	00 00                	add    BYTE PTR [bx+si],al
    1158:	72 19                	jb     0x1173
    115a:	f7 31                	div    WORD PTR [bx+di]
    115c:	1e                   	push   ds
    115d:	01 fd                	add    bp,di
    115f:	31 20                	xor    WORD PTR [bx+si],sp
    1161:	01 ea                	add    dx,bp
    1163:	67 10 00             	adc    BYTE PTR [eax],al
    1166:	9d                   	popf
    1167:	19 0c                	sbb    WORD PTR [si],cx
    1169:	00 9d 19 08          	add    BYTE PTR [di+0x819],bl
    116d:	00 a7 62 04          	add    BYTE PTR [bx+0x462],ah
    1171:	00 38                	add    BYTE PTR [bx+si],bh
    1173:	00 72 6a             	add    BYTE PTR [bp+si+0x6a],dh
    1176:	01 00                	add    WORD PTR [bx+si],ax
    1178:	00 00                	add    BYTE PTR [bx+si],al
    117a:	38 2f                	cmp    BYTE PTR [bx],ch
    117c:	26 01 1f             	add    WORD PTR es:[bx],bx
    117f:	49                   	dec    cx
    1180:	a2 2c 26             	mov    ds:0x262c,al
    1183:	01 e5                	add    bp,sp
    1185:	37                   	aaa
    1186:	80 39 03             	cmp    BYTE PTR [bx+di],0x3
    1189:	35 90 11             	xor    ax,0x1190
    118c:	41                   	inc    cx
    118d:	1f                   	pop    ds
    118e:	70 14                	jo     0x11a4
    1190:	1f                   	pop    ds
    1191:	49                   	dec    cx
    1192:	b1 67                	mov    cl,0x67
    1194:	34 32                	xor    al,0x32
    1196:	1a 01                	sbb    al,BYTE PTR [bx+di]
    1198:	72 19                	jb     0x11b3
    119a:	9a 38 06 00 a0       	call   0xa000:0x638
    119f:	11 01                	adc    WORD PTR [bx+di],ax
    11a1:	00 5c 00             	add    BYTE PTR [si+0x0],bl
    11a4:	63 6a 00             	arpl   WORD PTR [bp+si+0x0],bp
    11a7:	00 72 19             	add    BYTE PTR [bp+si+0x19],dh
    11aa:	f7 31                	div    WORD PTR [bx+di]
    11ac:	1e                   	push   ds
    11ad:	01 fd                	add    bp,di
    11af:	31 20                	xor    WORD PTR [bx+si],sp
    11b1:	01 ea                	add    dx,bp
    11b3:	67 10 00             	adc    BYTE PTR [eax],al
    11b6:	9d                   	popf
    11b7:	19 0c                	sbb    WORD PTR [si],cx
    11b9:	00 9d 19 08          	add    BYTE PTR [di+0x819],bl
    11bd:	00 a7 62 04          	add    BYTE PTR [bx+0x462],ah
    11c1:	00 38                	add    BYTE PTR [bx+si],bh
    11c3:	00 72 6a             	add    BYTE PTR [bp+si+0x6a],dh
    11c6:	01 00                	add    WORD PTR [bx+si],ax
    11c8:	00 00                	add    BYTE PTR [bx+si],al
    11ca:	38 2f                	cmp    BYTE PTR [bx],ch
    11cc:	22 01                	and    al,BYTE PTR [bx+di]
    11ce:	1f                   	pop    ds
    11cf:	49                   	dec    cx
    11d0:	a2 2c 22             	mov    ds:0x222c,al
    11d3:	01 e5                	add    bp,sp
    11d5:	37                   	aaa
    11d6:	6d                   	ins    WORD PTR es:[di],dx
    11d7:	39 00                	cmp    WORD PTR [bx+si],ax
    11d9:	35 f8 11             	xor    ax,0x11f8
    11dc:	06                   	push   es
    11dd:	49                   	dec    cx
    11de:	9a 38 06 00 e4       	call   0xe400:0x638
    11e3:	11 00                	adc    WORD PTR [bx+si],ax
    11e5:	00 00                	add    BYTE PTR [bx+si],al
    11e7:	00 9d 2f 12          	add    BYTE PTR [di+0x122f],bl
    11eb:	01 06 49 4a          	add    WORD PTR ds:0x4a49,ax
    11ef:	1f                   	pop    ds
    11f0:	5e                   	pop    si
    11f1:	15 1f 49             	adc    ax,0x491f
    11f4:	fe                   	(bad)
    11f5:	35 36 13             	xor    ax,0x1336
    11f8:	06                   	push   es
    11f9:	49                   	dec    cx
    11fa:	9a 38 06 00 00       	call   0x0:0x638
    11ff:	12 00                	adc    al,BYTE PTR [bx+si]
    1201:	00 00                	add    BYTE PTR [bx+si],al
    1203:	00 9a 2f 24          	add    BYTE PTR [bp+si+0x242f],bl
    1207:	01 06 49 a2          	add    WORD PTR ds:0xa249,ax
    120b:	2c 20                	sub    al,0x20
    120d:	01 ed                	add    bp,bp
    120f:	37                   	aaa
    1210:	d3 38                	sar    WORD PTR [bx+si],cl
    1212:	7b 0e                	jnp    0x1222
    1214:	e5 37                	in     ax,0x37
    1216:	c9                   	leave
    1217:	74 bb                	je     0x11d4
    1219:	11 84 76 bb          	adc    WORD PTR [si-0x448a],ax
    121d:	11 a3 10 9a          	adc    WORD PTR [bp+di-0x65f0],sp
    1221:	2f                   	das
    1222:	28 01                	sub    BYTE PTR [bx+di],al
    1224:	06                   	push   es
    1225:	49                   	dec    cx
    1226:	b1 67                	mov    cl,0x67
    1228:	34 32                	xor    al,0x32
    122a:	28 01                	sub    BYTE PTR [bx+di],al
    122c:	72 19                	jb     0x1247
    122e:	c1 2c 1e             	shr    WORD PTR [si],0x1e
    1231:	01 a2 2c 20          	add    WORD PTR [bp+si+0x202c],sp
    1235:	01 ed                	add    bp,bp
    1237:	37                   	aaa
    1238:	d3 38                	sar    WORD PTR [bx+si],cl
    123a:	ea 67 0a 00 9d       	jmp    0x9d00:0xa67
    123f:	19 06 00 a7          	sbb    WORD PTR ds:0xa700,ax
    1243:	62 03                	bound  ax,DWORD PTR [bp+di]
    1245:	00 2c                	add    BYTE PTR [si],ch
    1247:	00 48 2f             	add    BYTE PTR [bx+si+0x2f],cl
    124a:	2a 01                	sub    al,BYTE PTR [bx+di]
    124c:	06                   	push   es
    124d:	49                   	dec    cx
    124e:	00 32                	add    BYTE PTR [bp+si],dh
    1250:	2c 01                	sub    al,0x1
    1252:	a2 2c 20             	mov    ds:0x202c,al
    1255:	01 ed                	add    bp,bp
    1257:	37                   	aaa
    1258:	ed                   	in     ax,dx
    1259:	37                   	aaa
    125a:	0b 39                	or     di,WORD PTR [bx+di]
    125c:	8f                   	(bad)
    125d:	1a c8                	sbb    cl,al
    125f:	ff 30                	push   WORD PTR [bx+si]
    1261:	13 f0                	adc    si,ax
    1263:	48                   	dec    ax
    1264:	34 32                	xor    al,0x32
    1266:	28 01                	sub    BYTE PTR [bx+di],al
    1268:	a5                   	movs   WORD PTR es:[di],WORD PTR ds:[si]
    1269:	2c 2c                	sub    al,0x2c
    126b:	01 7b 0e             	add    WORD PTR [bp+di+0xe],di
    126e:	ed                   	in     ax,dx
    126f:	37                   	aaa
    1270:	7b 0e                	jnp    0x1280
    1272:	bc 75 bb             	mov    sp,0xbb75
    1275:	11 a3 10 c3          	adc    WORD PTR [bp+di-0x3cf0],sp
    1279:	74 ee                	je     0x1269
    127b:	74 bb                	je     0x1238
    127d:	11 a3 10 9a          	adc    WORD PTR [bp+di-0x65f0],sp
    1281:	2f                   	das
    1282:	2e 01 f0             	cs add ax,si
    1285:	48                   	dec    ax
    1286:	34 32                	xor    al,0x32
    1288:	2e 01 94 75 07       	add    WORD PTR cs:[si+0x775],dx
    128d:	0a ed                	or     ch,ch
    128f:	37                   	aaa
    1290:	b0 0e                	mov    al,0xe
    1292:	68 44 b7             	push   0xb744
    1295:	34 b2                	xor    al,0xb2
    1297:	12 d7                	adc    dl,bh
    1299:	48                   	dec    ax
    129a:	9a 38 06 00 a0       	call   0xa000:0x638
    129f:	12 01                	adc    al,BYTE PTR [bx+di]
    12a1:	00 30                	add    BYTE PTR [bx+si],dh
    12a3:	00 34                	add    BYTE PTR [si],dh
    12a5:	32 2e 01 47          	xor    ch,BYTE PTR ds:0x4701
    12a9:	3d 9a 2f             	cmp    ax,0x2f9a
    12ac:	2e 01 f0             	cs add ax,si
    12af:	48                   	dec    ax
    12b0:	ec                   	in     al,dx
    12b1:	35 f0 48             	xor    ax,0x48f0
    12b4:	34 32                	xor    al,0x32
    12b6:	24 01                	and    al,0x1
    12b8:	34 32                	xor    al,0x32
    12ba:	2e 01 47 3d          	add    WORD PTR cs:[bx+0x3d],ax
    12be:	9a 2f 24 01 f0       	call   0xf001:0x242f
    12c3:	48                   	dec    ax
    12c4:	34 32                	xor    al,0x32
    12c6:	24 01                	and    al,0x1
    12c8:	c3                   	ret
    12c9:	11 34                	adc    WORD PTR [si],si
    12cb:	32 30                	xor    dh,BYTE PTR [bx+si]
    12cd:	01 c3                	add    bx,ax
    12cf:	11 b8 77 82          	adc    WORD PTR [bx+si-0x7d89],di
    12d3:	75 01                	jne    0x12d6
    12d5:	00 1c                	add    BYTE PTR [si],bl
    12d7:	38 b0 0e b1          	cmp    BYTE PTR [bx+si-0x4ef2],dh
    12db:	42                   	inc    dx
    12dc:	e5 37                	in     ax,0x37
    12de:	b0 0e                	mov    al,0xe
    12e0:	68 44 b7             	push   0xb744
    12e3:	34 26                	xor    al,0x26
    12e5:	13 d7                	adc    dx,di
    12e7:	48                   	dec    ax
    12e8:	9a 38 08 00 ee       	call   0xee00:0x838
    12ed:	12 02                	adc    al,BYTE PTR [bp+si]
    12ef:	00 26 48 00          	add    BYTE PTR ds:0x48,ah
    12f3:	00 c3                	add    bl,al
    12f5:	11 34                	adc    WORD PTR [si],si
    12f7:	32 24                	xor    ah,BYTE PTR [si]
    12f9:	01 c3                	add    bx,ax
    12fb:	11 b8 77 a3          	adc    WORD PTR [bx+si-0x5c89],di
    12ff:	10 9a 2f 24          	adc    BYTE PTR [bp+si+0x242f],bl
    1303:	01 d7                	add    di,dx
    1305:	48                   	dec    ax
    1306:	34 32                	xor    al,0x32
    1308:	24 01                	and    al,0x1
    130a:	a2 76 7b             	mov    ds:0x7b76,al
    130d:	0f 48 2f             	cmovs  bp,WORD PTR [bx]
    1310:	32 01                	xor    al,BYTE PTR [bx+di]
    1312:	d7                   	xlat   BYTE PTR ds:[bx]
    1313:	48                   	dec    ax
    1314:	9a 38 06 00 1a       	call   0x1a00:0x638
    1319:	13 00                	adc    ax,WORD PTR [bx+si]
    131b:	00 00                	add    BYTE PTR [bx+si],al
    131d:	00 9a 2f 24          	add    BYTE PTR [bp+si+0x242f],bl
    1321:	01 f0                	add    ax,si
    1323:	48                   	dec    ax
    1324:	ec                   	in     al,dx
    1325:	35 06 49             	xor    ax,0x4906
    1328:	00 32                	add    BYTE PTR [bp+si],dh
    132a:	2c 01                	sub    al,0x1
    132c:	c1 1c c8             	rcr    WORD PTR [si],0xc8
    132f:	ff 62 12             	jmp    WORD PTR [bp+si+0x12]
    1332:	1f                   	pop    ds
    1333:	49                   	dec    cx
    1334:	ec                   	in     al,dx
    1335:	35 35 49             	xor    ax,0x4935
    1338:	ec                   	in     al,dx
    1339:	35 35 49             	xor    ax,0x4935
    133c:	a2 2c 20             	mov    ds:0x202c,al
    133f:	01 ed                	add    bp,bp
    1341:	37                   	aaa
    1342:	d3 38                	sar    WORD PTR [bx+si],cl
    1344:	7b 0e                	jnp    0x1354
    1346:	e5 37                	in     ax,0x37
    1348:	c9                   	leave
    1349:	74 bb                	je     0x1306
    134b:	11 84 76 bb          	adc    WORD PTR [si-0x448a],ax
    134f:	11 a3 10 9a          	adc    WORD PTR [bp+di-0x65f0],sp
    1353:	2f                   	das
    1354:	34 01                	xor    al,0x1
    1356:	35 49 e5             	xor    ax,0xe549
    1359:	37                   	aaa
    135a:	7b 0e                	jnp    0x136a
    135c:	e5 37                	in     ax,0x37
    135e:	c9                   	leave
    135f:	74 bb                	je     0x131c
    1361:	11 84 76 bb          	adc    WORD PTR [si-0x448a],ax
    1365:	11 a3 10 9a          	adc    WORD PTR [bp+di-0x65f0],sp
    1369:	2f                   	das
    136a:	24 01                	and    al,0x1
    136c:	35 49 b1             	xor    ax,0xb149
    136f:	67 34 32             	addr32 xor al,0x32
    1372:	34 01                	xor    al,0x1
    1374:	72 19                	jb     0x138f
    1376:	c1 2c 1e             	shr    WORD PTR [si],0x1e
    1379:	01 a2 2c 20          	add    WORD PTR [bp+si+0x202c],sp
    137d:	01 ed                	add    bp,bp
    137f:	37                   	aaa
    1380:	d3 38                	sar    WORD PTR [bx+si],cl
    1382:	ea 67 0a 00 9d       	jmp    0x9d00:0xa67
    1387:	19 06 00 a7          	sbb    WORD PTR ds:0xa700,ax
    138b:	62 03                	bound  ax,DWORD PTR [bp+di]
    138d:	00 2c                	add    BYTE PTR [si],ch
    138f:	00 48 2f             	add    BYTE PTR [bx+si+0x2f],cl
    1392:	2a 01                	sub    al,BYTE PTR [bx+di]
    1394:	35 49 00             	xor    ax,0x49
    1397:	32 2c                	xor    ch,BYTE PTR [si]
    1399:	01 ed                	add    bp,bp
    139b:	37                   	aaa
    139c:	a2 2c 20             	mov    ds:0x202c,al
    139f:	01 7e 1a             	add    WORD PTR [bp+0x1a],di
    13a2:	c6                   	(bad)
    13a3:	ff 6e 14             	jmp    DWORD PTR [bp+0x14]
    13a6:	1f                   	pop    ds
    13a7:	49                   	dec    cx
    13a8:	34 32                	xor    al,0x32
    13aa:	34 01                	xor    al,0x1
    13ac:	a5                   	movs   WORD PTR es:[di],WORD PTR ds:[si]
    13ad:	2c 2c                	sub    al,0x2c
    13af:	01 7b 0e             	add    WORD PTR [bp+di+0xe],di
    13b2:	ed                   	in     ax,dx
    13b3:	37                   	aaa
    13b4:	7b 0e                	jnp    0x13c4
    13b6:	bc 75 bb             	mov    sp,0xbb75
    13b9:	11 a3 10 c3          	adc    WORD PTR [bp+di-0x3cf0],sp
    13bd:	74 ee                	je     0x13ad
    13bf:	74 bb                	je     0x137c
    13c1:	11 a3 10 9a          	adc    WORD PTR [bp+di-0x65f0],sp
    13c5:	2f                   	das
    13c6:	2e 01 1f             	add    WORD PTR cs:[bx],bx
    13c9:	49                   	dec    cx
    13ca:	34 32                	xor    al,0x32
    13cc:	2e 01 94 75 07       	add    WORD PTR cs:[si+0x775],dx
    13d1:	0a ed                	or     ch,ch
    13d3:	37                   	aaa
    13d4:	b0 0e                	mov    al,0xe
    13d6:	68 44 b7             	push   0xb744
    13d9:	34 f6                	xor    al,0xf6
    13db:	13 06 49 9a          	adc    ax,WORD PTR ds:0x9a49
    13df:	38 06 00 e4          	cmp    BYTE PTR ds:0xe400,al
    13e3:	13 01                	adc    ax,WORD PTR [bx+di]
    13e5:	00 30                	add    BYTE PTR [bx+si],dh
    13e7:	00 34                	add    BYTE PTR [si],dh
    13e9:	32 2e 01 47          	xor    ch,BYTE PTR ds:0x4701
    13ed:	3d 9a 2f             	cmp    ax,0x2f9a
    13f0:	2e 01 1f             	add    WORD PTR cs:[bx],bx
    13f3:	49                   	dec    cx
    13f4:	ec                   	in     al,dx
    13f5:	35 1f 49             	xor    ax,0x491f
    13f8:	34 32                	xor    al,0x32
    13fa:	24 01                	and    al,0x1
    13fc:	c3                   	ret
    13fd:	11 34                	adc    WORD PTR [si],si
    13ff:	32 30                	xor    dh,BYTE PTR [bx+si]
    1401:	01 c3                	add    bx,ax
    1403:	11 b8 77 82          	adc    WORD PTR [bx+si-0x7d89],di
    1407:	75 01                	jne    0x140a
    1409:	00 04                	add    BYTE PTR [si],al
    140b:	38 b0 0e b1          	cmp    BYTE PTR [bx+si-0x4ef2],dh
    140f:	42                   	inc    dx
    1410:	e5 37                	in     ax,0x37
    1412:	b0 0e                	mov    al,0xe
    1414:	68 44 b7             	push   0xb744
    1417:	34 2a                	xor    al,0x2a
    1419:	14 06                	adc    al,0x6
    141b:	49                   	dec    cx
    141c:	34 32                	xor    al,0x32
    141e:	2e 01 9a 2f 30       	add    WORD PTR cs:[bp+si+0x302f],bx
    1423:	01 1f                	add    WORD PTR [bx],bx
    1425:	49                   	dec    cx
    1426:	fe                   	(bad)
    1427:	35 64 14             	xor    ax,0x1464
    142a:	06                   	push   es
    142b:	49                   	dec    cx
    142c:	34 32                	xor    al,0x32
    142e:	24 01                	and    al,0x1
    1430:	34 32                	xor    al,0x32
    1432:	2e 01 47 3d          	add    WORD PTR cs:[bx+0x3d],ax
    1436:	34 32                	xor    al,0x32
    1438:	30 01                	xor    BYTE PTR [bx+di],al
    143a:	47                   	inc    di
    143b:	3d 9a 2f             	cmp    ax,0x2f9a
    143e:	24 01                	and    al,0x1
    1440:	06                   	push   es
    1441:	49                   	dec    cx
    1442:	9a 38 06 00 48       	call   0x4800:0x638
    1447:	14 00                	adc    al,0x0
    1449:	00 00                	add    BYTE PTR [bx+si],al
    144b:	00 9a 2f 30          	add    BYTE PTR [bp+si+0x302f],bl
    144f:	01 06 49 9a          	add    WORD PTR ds:0x9a49,ax
    1453:	38 06 00 58          	cmp    BYTE PTR ds:0x5800,al
    1457:	14 00                	adc    al,0x0
    1459:	00 00                	add    BYTE PTR [bx+si],al
    145b:	00 9a 2f 2e          	add    BYTE PTR [bp+si+0x2e2f],bl
    145f:	01 1f                	add    WORD PTR [bx],bx
    1461:	49                   	dec    cx
    1462:	ec                   	in     al,dx
    1463:	35 35 49             	xor    ax,0x4935
    1466:	00 32                	add    BYTE PTR [bp+si],dh
    1468:	2c 01                	sub    al,0x1
    146a:	8a 1c                	mov    bl,BYTE PTR [si]
    146c:	c6                   	(bad)
    146d:	ff a6 13 65          	jmp    WORD PTR [bp+0x6513]
    1471:	49                   	dec    cx
    1472:	ff                   	(bad)
    1473:	ff                   	(bad)
    1474:	ff                   	(bad)
    1475:	ff 35                	push   WORD PTR [di]
    1477:	49                   	dec    cx
    1478:	b1 67                	mov    cl,0x67
    147a:	34 32                	xor    al,0x32
    147c:	1a 01                	sbb    al,BYTE PTR [bx+di]
    147e:	72 19                	jb     0x1499
    1480:	9a 38 16 00 86       	call   0x8600:0x1638
    1485:	14 10                	adc    al,0x10
    1487:	00 5c 53             	add    BYTE PTR [si+0x53],bl
    148a:	74 72                	je     0x14fe
    148c:	69 6e 67 46 69       	imul   bp,WORD PTR [bp+0x67],0x6946
    1491:	6c                   	ins    BYTE PTR es:[di],dx
    1492:	65 49                	gs dec cx
    1494:	6e                   	outs   dx,BYTE PTR ds:[si]
    1495:	66 6f                	outs   dx,DWORD PTR ds:[si]
    1497:	5c                   	pop    sp
    1498:	00 00                	add    BYTE PTR [bx+si],al
    149a:	c3                   	ret
    149b:	11 34                	adc    WORD PTR [si],si
    149d:	32 24                	xor    ah,BYTE PTR [si]
    149f:	01 c3                	add    bx,ax
    14a1:	11 b8 77 9a          	adc    WORD PTR [bx+si-0x6589],di
    14a5:	38 12                	cmp    BYTE PTR [bp+si],dl
    14a7:	00 aa 14 0c          	add    BYTE PTR [bp+si+0xc14],ch
    14ab:	00 5c 46             	add    BYTE PTR [si+0x46],bl
    14ae:	69 6c 65 56 65       	imul   bp,WORD PTR [si+0x65],0x6556
    14b3:	72 73                	jb     0x1528
    14b5:	69 6f 6e 00 00       	imul   bp,WORD PTR [bx+0x6e],0x0
    14ba:	c3                   	ret
    14bb:	11 b8 77 a3          	adc    WORD PTR [bx+si-0x5c89],di
    14bf:	10 63 6a             	adc    BYTE PTR [bp+di+0x6a],ah
    14c2:	00 00                	add    BYTE PTR [bx+si],al
    14c4:	72 19                	jb     0x14df
    14c6:	f7 31                	div    WORD PTR [bx+di]
    14c8:	1e                   	push   ds
    14c9:	01 fd                	add    bp,di
    14cb:	31 20                	xor    WORD PTR [bx+si],sp
    14cd:	01 ea                	add    dx,bp
    14cf:	67 10 00             	adc    BYTE PTR [eax],al
    14d2:	9d                   	popf
    14d3:	19 0c                	sbb    WORD PTR [si],cx
    14d5:	00 9d 19 08          	add    BYTE PTR [di+0x819],bl
    14d9:	00 a7 62 04          	add    BYTE PTR [bx+0x462],ah
    14dd:	00 38                	add    BYTE PTR [bx+si],bh
    14df:	00 72 6a             	add    BYTE PTR [bp+si+0x6a],dh
    14e2:	01 00                	add    WORD PTR [bx+si],ax
    14e4:	00 00                	add    BYTE PTR [bx+si],al
    14e6:	38 2f                	cmp    BYTE PTR [bx],ch
    14e8:	26 01 35             	add    WORD PTR es:[di],si
    14eb:	49                   	dec    cx
    14ec:	a2 2c 26             	mov    ds:0x262c,al
    14ef:	01 ed                	add    bp,bp
    14f1:	37                   	aaa
    14f2:	6d                   	ins    WORD PTR es:[di],dx
    14f3:	39 00                	cmp    WORD PTR [bx+si],ax
    14f5:	35 48 15             	xor    ax,0x1548
    14f8:	1f                   	pop    ds
    14f9:	49                   	dec    cx
    14fa:	a2 2c 20             	mov    ds:0x202c,al
    14fd:	01 7b 0e             	add    WORD PTR [bp+di+0xe],di
    1500:	e5 37                	in     ax,0x37
    1502:	c9                   	leave
    1503:	74 bb                	je     0x14c0
    1505:	11 84 76 bb          	adc    WORD PTR [si-0x448a],ax
    1509:	11 a3 10 9a          	adc    WORD PTR [bp+di-0x65f0],sp
    150d:	2f                   	das
    150e:	34 01                	xor    al,0x1
    1510:	1f                   	pop    ds
    1511:	49                   	dec    cx
    1512:	b1 67                	mov    cl,0x67
    1514:	34 32                	xor    al,0x32
    1516:	34 01                	xor    al,0x1
    1518:	72 19                	jb     0x1533
    151a:	c1 2c 1e             	shr    WORD PTR [si],0x1e
    151d:	01 a2 2c 20          	add    WORD PTR [bp+si+0x202c],sp
    1521:	01 ed                	add    bp,bp
    1523:	37                   	aaa
    1524:	d3 38                	sar    WORD PTR [bx+si],cl
    1526:	ea 67 0a 00 9d       	jmp    0x9d00:0xa67
    152b:	19 06 00 a7          	sbb    WORD PTR ds:0xa700,ax
    152f:	62 03                	bound  ax,DWORD PTR [bp+di]
    1531:	00 2c                	add    BYTE PTR [si],ch
    1533:	00 48 2f             	add    BYTE PTR [bx+si+0x2f],cl
    1536:	2a 01                	sub    al,BYTE PTR [bx+di]
    1538:	1f                   	pop    ds
    1539:	49                   	dec    cx
    153a:	34 32                	xor    al,0x32
    153c:	34 01                	xor    al,0x1
    153e:	9d                   	popf
    153f:	2f                   	das
    1540:	12 01                	adc    al,BYTE PTR [bx+di]
    1542:	35 49 fe             	xor    ax,0xfe49
    1545:	35 5c 15             	xor    ax,0x155c
    1548:	1f                   	pop    ds
    1549:	49                   	dec    cx
    154a:	9a 38 06 00 50       	call   0x5000:0x638
    154f:	15 00 00             	adc    ax,0x0
    1552:	00 00                	add    BYTE PTR [bx+si],al
    1554:	9d                   	popf
    1555:	2f                   	das
    1556:	12 01                	adc    al,BYTE PTR [bx+di]
    1558:	35 49 ec             	xor    ax,0xec49
    155b:	35 4b 49             	xor    ax,0x494b
    155e:	d9 65 5e             	fldenv [di+0x5e]
    1561:	0e                   	push   cs
    1562:	5b                   	pop    bx
    1563:	0e                   	push   cs
    1564:	35 49 34             	xor    ax,0x3449
    1567:	38 91 00 7b          	cmp    BYTE PTR [bx+di+0x7b00],dl
    156b:	0e                   	push   cs
    156c:	e5 37                	in     ax,0x37
    156e:	90                   	nop
    156f:	76 9a                	jbe    0x150b
    1571:	2f                   	das
    1572:	38 01                	cmp    BYTE PTR [bx+di],al
    1574:	35 49 b1             	xor    ax,0xb149
    1577:	67 34 32             	addr32 xor al,0x32
    157a:	38 01                	cmp    BYTE PTR [bx+di],al
    157c:	72 19                	jb     0x1597
    157e:	34 38                	xor    al,0x38
    1580:	91                   	xchg   cx,ax
    1581:	00 ea                	add    dl,ch
    1583:	67 06                	addr32 push es
    1585:	00 9d 19 02          	add    BYTE PTR [di+0x219],bl
    1589:	00 a7 62 02          	add    BYTE PTR [bx+0x262],ah
    158d:	00 26 00 3b          	add    BYTE PTR ds:0x3b00,ah
    1591:	2f                   	das
    1592:	3a 01                	cmp    al,BYTE PTR [bx+di]
    1594:	35 49 34             	xor    ax,0x3449
    1597:	32 38                	xor    bh,BYTE PTR [bx+si]
    1599:	01 a5 2c 3a          	add    WORD PTR [di+0x3a2c],sp
    159d:	01 7b 0e             	add    WORD PTR [bp+di+0xe],di
    15a0:	6a 75                	push   0x75
    15a2:	9a 2f 38 01 35       	call   0x3501:0x382f
    15a7:	49                   	dec    cx
    15a8:	34 32                	xor    al,0x32
    15aa:	38 01                	cmp    BYTE PTR [bx+di],al
    15ac:	ed                   	in     ax,dx
    15ad:	37                   	aaa
    15ae:	7b 0e                	jnp    0x15be
    15b0:	ef                   	out    dx,ax
    15b1:	75 9a                	jne    0x154d
    15b3:	38 06 00 b8          	cmp    BYTE PTR ds:0xb800,al
    15b7:	15 01 00             	adc    ax,0x1
    15ba:	5c                   	pop    sp
    15bb:	00 ff                	add    bh,bh
    15bd:	3d 00 35             	cmp    ax,0x3500
    15c0:	de 15                	ficom  WORD PTR [di]
    15c2:	1f                   	pop    ds
    15c3:	49                   	dec    cx
    15c4:	34 32                	xor    al,0x32
    15c6:	38 01                	cmp    BYTE PTR [bx+di],al
    15c8:	9a 38 06 00 ce       	call   0xce00:0x638
    15cd:	15 01 00             	adc    ax,0x1
    15d0:	5c                   	pop    sp
    15d1:	00 47 3d             	add    BYTE PTR [bx+0x3d],al
    15d4:	9a 2f 36 01 35       	call   0x3501:0x362f
    15d9:	49                   	dec    cx
    15da:	fe                   	(bad)
    15db:	35 ec 15             	xor    ax,0x15ec
    15de:	1f                   	pop    ds
    15df:	49                   	dec    cx
    15e0:	34 32                	xor    al,0x32
    15e2:	38 01                	cmp    BYTE PTR [bx+di],al
    15e4:	9a 2f 36 01 35       	call   0x3501:0x362f
    15e9:	49                   	dec    cx
    15ea:	ec                   	in     al,dx
    15eb:	35 4b 49             	xor    ax,0x494b
    15ee:	d9 65 5e             	fldenv [di+0x5e]
    15f1:	0e                   	push   cs
    15f2:	5b                   	pop    bx
    15f3:	0e                   	push   cs
    15f4:	35 49 34             	xor    ax,0x3449
    15f7:	38 91 00 7b          	cmp    BYTE PTR [bx+di+0x7b00],dl
    15fb:	0e                   	push   cs
    15fc:	e5 37                	in     ax,0x37
    15fe:	90                   	nop
    15ff:	76 9a                	jbe    0x159b
    1601:	2f                   	das
    1602:	3e 01 35             	add    WORD PTR ds:[di],si
    1605:	49                   	dec    cx
    1606:	b1 67                	mov    cl,0x67
    1608:	34 32                	xor    al,0x32
    160a:	3e 01 72 19          	add    WORD PTR ds:[bp+si+0x19],si
    160e:	34 38                	xor    al,0x38
    1610:	91                   	xchg   cx,ax
    1611:	00 ea                	add    dl,ch
    1613:	67 06                	addr32 push es
    1615:	00 9d 19 02          	add    BYTE PTR [di+0x219],bl
    1619:	00 a7 62 02          	add    BYTE PTR [bx+0x262],ah
    161d:	00 20                	add    BYTE PTR [bx+si],ah
    161f:	00 3b                	add    BYTE PTR [bp+di],bh
    1621:	2f                   	das
    1622:	40                   	inc    ax
    1623:	01 35                	add    WORD PTR [di],si
    1625:	49                   	dec    cx
    1626:	34 32                	xor    al,0x32
    1628:	3e 01 a5 2c 40       	add    WORD PTR ds:[di+0x402c],sp
    162d:	01 7b 0e             	add    WORD PTR [bp+di+0xe],di
    1630:	6a 75                	push   0x75
    1632:	9a 2f 3e 01 35       	call   0x3501:0x3e2f
    1637:	49                   	dec    cx
    1638:	34 32                	xor    al,0x32
    163a:	3e 01 ed             	ds add bp,bp
    163d:	37                   	aaa
    163e:	7b 0e                	jnp    0x164e
    1640:	ef                   	out    dx,ax
    1641:	75 9a                	jne    0x15dd
    1643:	38 06 00 48          	cmp    BYTE PTR ds:0x4800,al
    1647:	16                   	push   ss
    1648:	01 00                	add    WORD PTR [bx+si],ax
    164a:	5c                   	pop    sp
    164b:	00 ff                	add    bh,bh
    164d:	3d 00 35             	cmp    ax,0x3500
    1650:	6e                   	outs   dx,BYTE PTR ds:[si]
    1651:	16                   	push   ss
    1652:	1f                   	pop    ds
    1653:	49                   	dec    cx
    1654:	34 32                	xor    al,0x32
    1656:	3e 01 9a 38 06       	add    WORD PTR ds:[bp+si+0x638],bx
    165b:	00 5e 16             	add    BYTE PTR [bp+0x16],bl
    165e:	01 00                	add    WORD PTR [bx+si],ax
    1660:	5c                   	pop    sp
    1661:	00 47 3d             	add    BYTE PTR [bx+0x3d],al
    1664:	9a 2f 3c 01 35       	call   0x3501:0x3c2f
    1669:	49                   	dec    cx
    166a:	fe                   	(bad)
    166b:	35 7c 16             	xor    ax,0x167c
    166e:	1f                   	pop    ds
    166f:	49                   	dec    cx
    1670:	34 32                	xor    al,0x32
    1672:	3e 01 9a 2f 3c       	add    WORD PTR ds:[bp+si+0x3c2f],bx
    1677:	01 35                	add    WORD PTR [di],si
    1679:	49                   	dec    cx
    167a:	ec                   	in     al,dx
    167b:	35 4b 49             	xor    ax,0x494b
    167e:	d9 65 5e             	fldenv [di+0x5e]
    1681:	0e                   	push   cs
    1682:	5b                   	pop    bx
    1683:	0e                   	push   cs
    1684:	35 49 b8             	xor    ax,0xb849
    1687:	2c 44                	sub    al,0x44
    1689:	01 ae 75 fe          	add    WORD PTR [bp-0x18b],bp
    168d:	75 36                	jne    0x16c5
    168f:	31 44 01             	xor    WORD PTR [si+0x1],ax
    1692:	35 49 b8             	xor    ax,0xb849
    1695:	2c 46                	sub    al,0x46
    1697:	01 ed                	add    bp,bp
    1699:	37                   	aaa
    169a:	7b 0e                	jnp    0x16aa
    169c:	ef                   	out    dx,ax
    169d:	75 9a                	jne    0x1639
    169f:	38 06 00 a4          	cmp    BYTE PTR ds:0xa400,al
    16a3:	16                   	push   ss
    16a4:	01 00                	add    WORD PTR [bx+si],ax
    16a6:	3a 00                	cmp    al,BYTE PTR [bx+si]
    16a8:	ff                   	(bad)
    16a9:	3d b0 0e             	cmp    ax,0xeb0
    16ac:	b8 2c 46             	mov    ax,0x462c
    16af:	01 94 75 07          	add    WORD PTR [si+0x775],dx
    16b3:	0a f8                	or     bh,al
    16b5:	37                   	aaa
    16b6:	b0 0e                	mov    al,0xe
    16b8:	7a 44                	jp     0x16fe
    16ba:	12 43 b7             	adc    al,BYTE PTR [bp+di-0x49]
    16bd:	34 94                	xor    al,0x94
    16bf:	17                   	pop    ss
    16c0:	1f                   	pop    ds
    16c1:	49                   	dec    cx
    16c2:	9a 38 54 00 c8       	call   0xc800:0x5438
    16c7:	16                   	push   ss
    16c8:	4e                   	dec    si
    16c9:	00 42 61             	add    BYTE PTR [bp+si+0x61],al
    16cc:	64 20 64 65          	and    BYTE PTR fs:[si+0x65],ah
    16d0:	66 61                	popad
    16d2:	75 6c                	jne    0x1740
    16d4:	74 20                	je     0x16f6
    16d6:	64 72 69             	fs jb  0x1742
    16d9:	76 65                	jbe    0x1740
    16db:	20 70 61             	and    BYTE PTR [bx+si+0x61],dh
    16de:	72 61                	jb     0x1741
    16e0:	6d                   	ins    WORD PTR es:[di],dx
    16e1:	65 74 65             	gs je  0x1749
    16e4:	72 20                	jb     0x1706
    16e6:	73 70                	jae    0x1758
    16e8:	65 63 69 66          	arpl   WORD PTR gs:[bx+di+0x66],bp
    16ec:	69 65 64 20 69       	imul   sp,WORD PTR [di+0x64],0x6920
    16f1:	6e                   	outs   dx,BYTE PTR ds:[si]
    16f2:	20 49 73             	and    BYTE PTR [bx+di+0x73],cl
    16f5:	56                   	push   si
    16f6:	61                   	popa
    16f7:	6c                   	ins    BYTE PTR es:[di],dx
    16f8:	69 64 50 61 74       	imul   sp,WORD PTR [si+0x50],0x7461
    16fd:	68 20 46             	push   0x4620
    1700:	75 6e                	jne    0x1770
    1702:	63 74 69             	arpl   WORD PTR [si+0x69],si
    1705:	6f                   	outs   dx,WORD PTR ds:[si]
    1706:	6e                   	outs   dx,BYTE PTR ds:[si]
    1707:	2e 20 20             	and    BYTE PTR cs:[bx+si],ah
    170a:	59                   	pop    cx
    170b:	6f                   	outs   dx,WORD PTR ds:[si]
    170c:	75 20                	jne    0x172e
    170e:	70 61                	jo     0x1771
    1710:	73 73                	jae    0x1785
    1712:	65 64 2c 20          	gs fs sub al,0x20
    1716:	20 22                	and    BYTE PTR [bp+si],ah
    1718:	00 00                	add    BYTE PTR [bx+si],al
    171a:	b8 2c 46             	mov    ax,0x462c
    171d:	01 47 3d             	add    WORD PTR [bx+0x3d],ax
    1720:	9a 38 46 00 26       	call   0x2600:0x4638
    1725:	17                   	pop    ss
    1726:	41                   	inc    cx
    1727:	00 22                	add    BYTE PTR [bp+si],ah
    1729:	2e 20 20             	and    BYTE PTR cs:[bx+si],ah
    172c:	4d                   	dec    bp
    172d:	75 73                	jne    0x17a2
    172f:	74 20                	je     0x1751
    1731:	62 65 20             	bound  sp,DWORD PTR [di+0x20]
    1734:	6f                   	outs   dx,WORD PTR ds:[si]
    1735:	6e                   	outs   dx,BYTE PTR ds:[si]
    1736:	65 20 64 72          	and    BYTE PTR gs:[si+0x72],ah
    173a:	69 76 65 20 6c       	imul   si,WORD PTR [bp+0x65],0x6c20
    173f:	65 74 74             	gs je  0x17b6
    1742:	65 72 20             	gs jb  0x1765
    1745:	61                   	popa
    1746:	6e                   	outs   dx,BYTE PTR ds:[si]
    1747:	64 20 22             	and    BYTE PTR fs:[bp+si],ah
    174a:	3a 22                	cmp    ah,BYTE PTR [bp+si]
    174c:	2e 20 20             	and    BYTE PTR cs:[bx+si],ah
    174f:	46                   	inc    si
    1750:	6f                   	outs   dx,WORD PTR ds:[si]
    1751:	72 20                	jb     0x1773
    1753:	65 78 61             	gs js  0x17b7
    1756:	6d                   	ins    WORD PTR es:[di],dx
    1757:	70 6c                	jo     0x17c5
    1759:	65 2c 20             	gs sub al,0x20
    175c:	22 43 3a             	and    al,BYTE PTR [bp+di+0x3a]
    175f:	22 2c                	and    ch,BYTE PTR [si]
    1761:	20 22                	and    BYTE PTR [bp+si],ah
    1763:	44                   	inc    sp
    1764:	3a 22                	cmp    ah,BYTE PTR [bp+si]
    1766:	2e 2e 2e 00 47 3d    	cs cs add BYTE PTR cs:[bx+0x3d],al
    176c:	34 38                	xor    al,0x38
    176e:	40                   	inc    ax
    176f:	00 9a 38 14          	add    BYTE PTR [bp+si+0x1438],bl
    1773:	00 76 17             	add    BYTE PTR [bp+0x17],dh
    1776:	0f 00 53 65          	lldt   WORD PTR [bp+di+0x65]
    177a:	74 75                	je     0x17f1
    177c:	70 20                	jo     0x179e
    177e:	4b                   	dec    bx
    177f:	69 74 20 45 72       	imul   si,WORD PTR [si+0x20],0x7245
    1784:	72 6f                	jb     0x17f5
    1786:	72 00                	jb     0x1788
    1788:	f4                   	hlt
    1789:	52                   	push   dx
    178a:	1f                   	pop    ds
    178b:	49                   	dec    cx
    178c:	41                   	inc    cx
    178d:	1f                   	pop    ds
    178e:	9c                   	pushf
    178f:	1b 35                	sbb    si,WORD PTR [di]
    1791:	49                   	dec    cx
    1792:	ec                   	in     al,dx
    1793:	35 35 49             	xor    ax,0x4935
    1796:	b8 2c 44             	mov    ax,0x442c
    1799:	01 ed                	add    bp,bp
    179b:	37                   	aaa
    179c:	7b 0e                	jnp    0x17ac
    179e:	6a 75                	push   0x75
    17a0:	9a 38 06 00 a6       	call   0xa600:0x638
    17a5:	17                   	pop    ss
    17a6:	01 00                	add    WORD PTR [bx+si],ax
    17a8:	5c                   	pop    sp
    17a9:	00 f6                	add    dh,dh
    17ab:	3d 00 35             	cmp    ax,0x3500
    17ae:	c4 17                	les    dx,DWORD PTR [bx]
    17b0:	1f                   	pop    ds
    17b1:	49                   	dec    cx
    17b2:	c4 2c                	les    bp,DWORD PTR [si]
    17b4:	46                   	inc    si
    17b5:	01 b8 2c 44          	add    WORD PTR [bx+si+0x442c],di
    17b9:	01 47 3d             	add    WORD PTR [bx+0x3d],ax
    17bc:	36 31 44 01          	xor    WORD PTR ss:[si+0x1],ax
    17c0:	35 49 ec             	xor    ax,0xec49
    17c3:	35 35 49             	xor    ax,0x4935
    17c6:	b6 7e                	mov    dh,0x7e
    17c8:	fe                   	(bad)
    17c9:	ff 35                	push   WORD PTR [di]
    17cb:	49                   	dec    cx
    17cc:	b8 2c 44             	mov    ax,0x442c
    17cf:	01 cc                	add    sp,cx
    17d1:	53                   	push   bx
    17d2:	9a 2f 48 01 35       	call   0x3501:0x482f
    17d7:	49                   	dec    cx
    17d8:	ce                   	into
    17d9:	19 e5                	sbb    bp,sp
    17db:	37                   	aaa
    17dc:	80 39 00             	cmp    BYTE PTR [bx+di],0x0
    17df:	35 ec 17             	xor    ax,0x17ec
    17e2:	1f                   	pop    ds
    17e3:	49                   	dec    cx
    17e4:	41                   	inc    cx
    17e5:	1f                   	pop    ds
    17e6:	9c                   	pushf
    17e7:	1b 35                	sbb    si,WORD PTR [di]
    17e9:	49                   	dec    cx
    17ea:	ec                   	in     al,dx
    17eb:	35 35 49             	xor    ax,0x4935
    17ee:	b8 2c 44             	mov    ax,0x442c
    17f1:	01 c3                	add    bx,ax
    17f3:	11 9a 38 06          	adc    WORD PTR [bp+si+0x638],bx
    17f7:	00 fa                	add    dl,bh
    17f9:	17                   	pop    ss
    17fa:	01 00                	add    WORD PTR [bx+si],ax
    17fc:	2a 00                	sub    al,BYTE PTR [bx+si]
    17fe:	c3                   	ret
    17ff:	11 0a                	adc    WORD PTR [bp+si],cx
    1801:	75 e5                	jne    0x17e8
    1803:	37                   	aaa
    1804:	b0 0e                	mov    al,0xe
    1806:	7a 44                	jp     0x184c
    1808:	ce                   	into
    1809:	49                   	dec    cx
    180a:	be 35 9c             	mov    si,0x9c35
    180d:	1b 35                	sbb    si,WORD PTR [di]
    180f:	49                   	dec    cx
    1810:	b8 2c 44             	mov    ax,0x442c
    1813:	01 c3                	add    bx,ax
    1815:	11 9a 38 06          	adc    WORD PTR [bp+si+0x638],bx
    1819:	00 1c                	add    BYTE PTR [si],bl
    181b:	18 01                	sbb    BYTE PTR [bx+di],al
    181d:	00 3f                	add    BYTE PTR [bx],bh
    181f:	00 c3                	add    bl,al
    1821:	11 0a                	adc    WORD PTR [bp+si],cx
    1823:	75 e5                	jne    0x180a
    1825:	37                   	aaa
    1826:	b0 0e                	mov    al,0xe
    1828:	7a 44                	jp     0x186e
    182a:	ce                   	into
    182b:	49                   	dec    cx
    182c:	be 35 9c             	mov    si,0x9c35
    182f:	1b 35                	sbb    si,WORD PTR [di]
    1831:	49                   	dec    cx
    1832:	b8 2c 44             	mov    ax,0x442c
    1835:	01 c3                	add    bx,ax
    1837:	11 9a 38 06          	adc    WORD PTR [bp+si+0x638],bx
    183b:	00 3e 18 01          	add    BYTE PTR ds:0x118,bh
    183f:	00 20                	add    BYTE PTR [bx+si],ah
    1841:	00 c3                	add    bl,al
    1843:	11 0a                	adc    WORD PTR [bp+si],cx
    1845:	75 e5                	jne    0x182c
    1847:	37                   	aaa
    1848:	b0 0e                	mov    al,0xe
    184a:	7a 44                	jp     0x1890
    184c:	ce                   	into
    184d:	49                   	dec    cx
    184e:	be 35 9c             	mov    si,0x9c35
    1851:	1b 35                	sbb    si,WORD PTR [di]
    1853:	49                   	dec    cx
    1854:	b8 2c 44             	mov    ax,0x442c
    1857:	01 f8                	add    ax,di
    1859:	37                   	aaa
    185a:	7b 0e                	jnp    0x186a
    185c:	ed                   	in     ax,dx
    185d:	37                   	aaa
    185e:	7b 0e                	jnp    0x186e
    1860:	bc 75 34             	mov    sp,0x3475
    1863:	38 3a                	cmp    BYTE PTR [bp+si],bh
    1865:	00 c9                	add    cl,cl
    1867:	74 ff                	je     0x1868
    1869:	3d 03 35             	cmp    ax,0x3503
    186c:	72 18                	jb     0x1886
    186e:	41                   	inc    cx
    186f:	1f                   	pop    ds
    1870:	9c                   	pushf
    1871:	1b 35                	sbb    si,WORD PTR [di]
    1873:	49                   	dec    cx
    1874:	b8 2c 44             	mov    ax,0x442c
    1877:	01 94 75 07          	add    WORD PTR [si+0x775],dx
    187b:	0a f8                	or     bh,al
    187d:	37                   	aaa
    187e:	b0 0e                	mov    al,0xe
    1880:	c2 44 b7             	ret    0xb744
    1883:	34 e4                	xor    al,0xe4
    1885:	18 2f                	sbb    BYTE PTR [bx],ch
    1887:	49                   	dec    cx
    1888:	b8 2c 44             	mov    ax,0x442c
    188b:	01 fe                	add    si,di
    188d:	37                   	aaa
    188e:	7b 0e                	jnp    0x189e
    1890:	6a 75                	push   0x75
    1892:	ed                   	in     ax,dx
    1893:	37                   	aaa
    1894:	7b 0e                	jnp    0x18a4
    1896:	ef                   	out    dx,ax
    1897:	75 9a                	jne    0x1833
    1899:	38 06 00 9e          	cmp    BYTE PTR ds:0x9e00,al
    189d:	18 01                	sbb    BYTE PTR [bx+di],al
    189f:	00 5c 00             	add    BYTE PTR [si+0x0],bl
    18a2:	ff                   	(bad)
    18a3:	3d 00 35             	cmp    ax,0x3500
    18a6:	e0 18                	loopne 0x18c0
    18a8:	1f                   	pop    ds
    18a9:	49                   	dec    cx
    18aa:	b8 2c 44             	mov    ax,0x442c
    18ad:	01 f8                	add    ax,di
    18af:	37                   	aaa
    18b0:	7b 0e                	jnp    0x18c0
    18b2:	6a 75                	push   0x75
    18b4:	9a 38 06 00 ba       	call   0xba00:0x638
    18b9:	18 01                	sbb    BYTE PTR [bx+di],al
    18bb:	00 5c 00             	add    BYTE PTR [si+0x0],bl
    18be:	47                   	inc    di
    18bf:	3d b8 2c             	cmp    ax,0x2cb8
    18c2:	44                   	inc    sp
    18c3:	01 b8 2c 44          	add    WORD PTR [bx+si+0x442c],di
    18c7:	01 94 75 07          	add    WORD PTR [si+0x775],dx
    18cb:	0a f8                	or     bh,al
    18cd:	37                   	aaa
    18ce:	b0 0e                	mov    al,0xe
    18d0:	6a 41                	push   0x41
    18d2:	60                   	pusha
    18d3:	10 ef                	adc    bh,ch
    18d5:	75 47                	jne    0x191e
    18d7:	3d 36 31             	cmp    ax,0x3136
    18da:	44                   	inc    sp
    18db:	01 2f                	add    WORD PTR [bx],bp
    18dd:	49                   	dec    cx
    18de:	ec                   	in     al,dx
    18df:	35 35 49             	xor    ax,0x4935
    18e2:	ec                   	in     al,dx
    18e3:	35 35 49             	xor    ax,0x4935
    18e6:	b8 2c 44             	mov    ax,0x442c
    18e9:	01 ed                	add    bp,bp
    18eb:	37                   	aaa
    18ec:	7b 0e                	jnp    0x18fc
    18ee:	6a 75                	push   0x75
    18f0:	9a 2f 4a 01 35       	call   0x3501:0x4a2f
    18f5:	49                   	dec    cx
    18f6:	34 32                	xor    al,0x32
    18f8:	4a                   	dec    dx
    18f9:	01 ce                	add    si,cx
    18fb:	49                   	dec    cx
    18fc:	81 53 35 49 ce       	adc    WORD PTR [bp+di+0x35],0xce49
    1901:	19 e5                	sbb    bp,sp
    1903:	37                   	aaa
    1904:	80 39 03             	cmp    BYTE PTR [bx+di],0x3
    1907:	35 0e 19             	xor    ax,0x190e
    190a:	41                   	inc    cx
    190b:	1f                   	pop    ds
    190c:	9c                   	pushf
    190d:	1b 35                	sbb    si,WORD PTR [di]
    190f:	49                   	dec    cx
    1910:	b8 2c 44             	mov    ax,0x442c
    1913:	01 ed                	add    bp,bp
    1915:	37                   	aaa
    1916:	7b 0e                	jnp    0x1926
    1918:	ef                   	out    dx,ax
    1919:	75 9a                	jne    0x18b5
    191b:	38 06 00 20          	cmp    BYTE PTR ds:0x2000,al
    191f:	19 01                	sbb    WORD PTR [bx+di],ax
    1921:	00 5c 00             	add    BYTE PTR [si+0x0],bl
    1924:	ff                   	(bad)
    1925:	3d 00 35             	cmp    ax,0x3500
    1928:	44                   	inc    sp
    1929:	19 1f                	sbb    WORD PTR [bx],bx
    192b:	49                   	dec    cx
    192c:	b8 2c 44             	mov    ax,0x442c
    192f:	01 9a 38 06          	add    WORD PTR [bp+si+0x638],bx
    1933:	00 36 19 01          	add    BYTE PTR ds:0x119,dh
    1937:	00 5c 00             	add    BYTE PTR [si+0x0],bl
    193a:	47                   	inc    di
    193b:	3d 36 31             	cmp    ax,0x3136
    193e:	44                   	inc    sp
    193f:	01 35                	add    WORD PTR [di],si
    1941:	49                   	dec    cx
    1942:	ec                   	in     al,dx
    1943:	35 35 49             	xor    ax,0x4935
    1946:	b8 2c 44             	mov    ax,0x442c
    1949:	01 94 75 07          	add    WORD PTR [si+0x775],dx
    194d:	0a fe                	or     bh,dh
    194f:	37                   	aaa
    1950:	b0 0e                	mov    al,0xe
    1952:	68 44 b7             	push   0xb744
    1955:	34 84                	xor    al,0x84
    1957:	19 1f                	sbb    WORD PTR [bx],bx
    1959:	49                   	dec    cx
    195a:	b8 2c 44             	mov    ax,0x442c
    195d:	01 f8                	add    ax,di
    195f:	37                   	aaa
    1960:	7b 0e                	jnp    0x1970
    1962:	ef                   	out    dx,ax
    1963:	75 9a                	jne    0x18ff
    1965:	38 08                	cmp    BYTE PTR [bx+si],cl
    1967:	00 6a 19             	add    BYTE PTR [bp+si+0x19],ch
    196a:	02 00                	add    al,BYTE PTR [bx+si]
    196c:	3a 5c 00             	cmp    bl,BYTE PTR [si+0x0]
    196f:	00 f6                	add    dh,dh
    1971:	3d 00 35             	cmp    ax,0x3500
    1974:	80 19 06             	sbb    BYTE PTR [bx+di],0x6
    1977:	49                   	dec    cx
    1978:	41                   	inc    cx
    1979:	1f                   	pop    ds
    197a:	86 1b                	xchg   BYTE PTR [bp+di],bl
    197c:	1f                   	pop    ds
    197d:	49                   	dec    cx
    197e:	ec                   	in     al,dx
    197f:	35 35 49             	xor    ax,0x4935
    1982:	ec                   	in     al,dx
    1983:	35 35 49             	xor    ax,0x4935
    1986:	b8 2c 44             	mov    ax,0x442c
    1989:	01 c3                	add    bx,ax
    198b:	11 9a 38 08          	adc    WORD PTR [bp+si+0x838],bx
    198f:	00 92 19 02          	add    BYTE PTR [bp+si+0x219],dl
    1993:	00 5c 5c             	add    BYTE PTR [si+0x5c],bl
    1996:	00 00                	add    BYTE PTR [bx+si],al
    1998:	c3                   	ret
    1999:	11 0a                	adc    WORD PTR [bp+si],cx
    199b:	75 e5                	jne    0x1982
    199d:	37                   	aaa
    199e:	b0 0e                	mov    al,0xe
    19a0:	7a 44                	jp     0x19e6
    19a2:	b4 34                	mov    ah,0x34
    19a4:	aa                   	stos   BYTE PTR es:[di],al
    19a5:	19 41 1f             	sbb    WORD PTR [bx+di+0x1f],ax
    19a8:	9c                   	pushf
    19a9:	1b 35                	sbb    si,WORD PTR [di]
    19ab:	49                   	dec    cx
    19ac:	9a 38 42 00 b2       	call   0xb200:0x4238
    19b1:	19 3c                	sbb    WORD PTR [si],di
    19b3:	00 21                	add    BYTE PTR [bx+di],ah
    19b5:	23 24                	and    sp,WORD PTR [si]
    19b7:	25 26 27             	and    ax,0x2726
    19ba:	28 29                	sub    BYTE PTR [bx+di],ch
    19bc:	2d 30 31             	sub    ax,0x3130
    19bf:	32 33                	xor    dh,BYTE PTR [bp+di]
    19c1:	34 35                	xor    al,0x35
    19c3:	36 37                	ss aaa
    19c5:	38 39                	cmp    BYTE PTR [bx+di],bh
    19c7:	40                   	inc    ax
    19c8:	41                   	inc    cx
    19c9:	42                   	inc    dx
    19ca:	43                   	inc    bx
    19cb:	44                   	inc    sp
    19cc:	45                   	inc    bp
    19cd:	46                   	inc    si
    19ce:	47                   	inc    di
    19cf:	48                   	dec    ax
    19d0:	49                   	dec    cx
    19d1:	4a                   	dec    dx
    19d2:	4b                   	dec    bx
    19d3:	4c                   	dec    sp
    19d4:	4d                   	dec    bp
    19d5:	4e                   	dec    si
    19d6:	4f                   	dec    di
    19d7:	50                   	push   ax
    19d8:	51                   	push   cx
    19d9:	52                   	push   dx
    19da:	53                   	push   bx
    19db:	54                   	push   sp
    19dc:	55                   	push   bp
    19dd:	56                   	push   si
    19de:	57                   	push   di
    19df:	58                   	pop    ax
    19e0:	59                   	pop    cx
    19e1:	5a                   	pop    dx
    19e2:	5e                   	pop    si
    19e3:	5f                   	pop    di
    19e4:	60                   	pusha
    19e5:	7b 7d                	jnp    0x1a64
    19e7:	7e 2e                	jle    0x1a17
    19e9:	fc                   	cld
    19ea:	e4 f6                	in     al,0xf6
    19ec:	c4                   	(bad)
    19ed:	d6                   	(bad)
    19ee:	dc df                	(bad)
    19f0:	00 00                	add    BYTE PTR [bx+si],al
    19f2:	9a 2f 4c 01 35       	call   0x3501:0x4c2f
    19f7:	49                   	dec    cx
    19f8:	fe                   	(bad)
    19f9:	37                   	aaa
    19fa:	3b 2f                	cmp    bp,WORD PTR [bx]
    19fc:	4e                   	dec    si
    19fd:	01 35                	add    WORD PTR [di],si
    19ff:	49                   	dec    cx
    1a00:	04 38                	add    al,0x38
    1a02:	7b 0e                	jnp    0x1a12
    1a04:	b8 2c 44             	mov    ax,0x442c
    1a07:	01 c3                	add    bx,ax
    1a09:	11 9a 38 06          	adc    WORD PTR [bp+si+0x638],bx
    1a0d:	00 10                	add    BYTE PTR [bx+si],dl
    1a0f:	1a 01                	sbb    al,BYTE PTR [bx+di]
    1a11:	00 5c 00             	add    BYTE PTR [si+0x0],bl
    1a14:	c3                   	ret
    1a15:	11 35                	adc    WORD PTR [di],si
    1a17:	75 50                	jne    0x1a69
    1a19:	10 3b                	adc    BYTE PTR [bp+di],bh
    1a1b:	2f                   	das
    1a1c:	50                   	push   ax
    1a1d:	01 35                	add    WORD PTR [di],si
    1a1f:	49                   	dec    cx
    1a20:	e9 35 1f             	jmp    0x3958
    1a23:	49                   	dec    cx
    1a24:	b8 2c 44             	mov    ax,0x442c
    1a27:	01 a5 2c 4e          	add    WORD PTR [di+0x4e2c],sp
    1a2b:	01 ed                	add    bp,bp
    1a2d:	37                   	aaa
    1a2e:	d3 38                	sar    WORD PTR [bx+si],cl
    1a30:	7b 0e                	jnp    0x1a40
    1a32:	a5                   	movs   WORD PTR es:[di],WORD PTR ds:[si]
    1a33:	2c 50                	sub    al,0x50
    1a35:	01 a5 2c 4e          	add    WORD PTR [di+0x4e2c],sp
    1a39:	01 e1                	add    cx,sp
    1a3b:	38 ed                	cmp    ch,ch
    1a3d:	37                   	aaa
    1a3e:	e1 38                	loope  0x1a78
    1a40:	7b 0e                	jnp    0x1a50
    1a42:	bc 75 9a             	mov    sp,0x9a75
    1a45:	2f                   	das
    1a46:	52                   	push   dx
    1a47:	01 1f                	add    WORD PTR [bx],bx
    1a49:	49                   	dec    cx
    1a4a:	00 32                	add    BYTE PTR [bp+si],dh
    1a4c:	54                   	push   sp
    1a4d:	01 ed                	add    bp,bp
    1a4f:	37                   	aaa
    1a50:	34 32                	xor    al,0x32
    1a52:	52                   	push   dx
    1a53:	01 94 75 07          	add    WORD PTR [si+0x775],dx
    1a57:	0a 50 10             	or     dl,BYTE PTR [bx+si+0x10]
    1a5a:	7e 1a                	jle    0x1a76
    1a5c:	e0 ff                	loopne 0x1a5d
    1a5e:	96                   	xchg   si,ax
    1a5f:	1a 06 49 34          	sbb    al,BYTE PTR ds:0x3449
    1a63:	32 4c 01             	xor    cl,BYTE PTR [si+0x1]
    1a66:	c3                   	ret
    1a67:	11 34                	adc    WORD PTR [si],si
    1a69:	32 52 01             	xor    dl,BYTE PTR [bp+si+0x1]
    1a6c:	a5                   	movs   WORD PTR es:[di],WORD PTR ds:[si]
    1a6d:	2c 54                	sub    al,0x54
    1a6f:	01 7b 0e             	add    WORD PTR [bp+di+0xe],di
    1a72:	ed                   	in     ax,dx
    1a73:	37                   	aaa
    1a74:	7b 0e                	jnp    0x1a84
    1a76:	bc 75 9c             	mov    sp,0x9c75
    1a79:	76 c3                	jbe    0x1a3e
    1a7b:	11 0a                	adc    WORD PTR [bp+si],cx
    1a7d:	75 e5                	jne    0x1a64
    1a7f:	37                   	aaa
    1a80:	b0 0e                	mov    al,0xe
    1a82:	68 44 b4             	push   0xb444
    1a85:	34 8c                	xor    al,0x8c
    1a87:	1a 41 1f             	sbb    al,BYTE PTR [bx+di+0x1f]
    1a8a:	9c                   	pushf
    1a8b:	1b 1f                	sbb    bx,WORD PTR [bx]
    1a8d:	49                   	dec    cx
    1a8e:	00 32                	add    BYTE PTR [bp+si],dh
    1a90:	54                   	push   sp
    1a91:	01 8a 1c e0          	add    WORD PTR [bp+si-0x1fe4],cx
    1a95:	ff 60 1a             	jmp    WORD PTR [bx+si+0x1a]
    1a98:	1f                   	pop    ds
    1a99:	49                   	dec    cx
    1a9a:	34 32                	xor    al,0x32
    1a9c:	52                   	push   dx
    1a9d:	01 c3                	add    bx,ax
    1a9f:	11 9a 38 06          	adc    WORD PTR [bp+si+0x638],bx
    1aa3:	00 a6 1a 01          	add    BYTE PTR [bp+0x11a],ah
    1aa7:	00 2e 00 c3          	add    BYTE PTR ds:0xc300,ch
    1aab:	11 0a                	adc    WORD PTR [bp+si],cx
    1aad:	75 50                	jne    0x1aff
    1aaf:	10 3b                	adc    BYTE PTR [bp+di],bh
    1ab1:	2f                   	das
    1ab2:	56                   	push   si
    1ab3:	01 1f                	add    WORD PTR [bx],bx
    1ab5:	49                   	dec    cx
    1ab6:	34 32                	xor    al,0x32
    1ab8:	52                   	push   dx
    1ab9:	01 94 75 07          	add    WORD PTR [si+0x775],dx
    1abd:	0a 50 10             	or     dl,BYTE PTR [bx+si+0x10]
    1ac0:	3b 2f                	cmp    bp,WORD PTR [bx]
    1ac2:	58                   	pop    ax
    1ac3:	01 1f                	add    WORD PTR [bx],bx
    1ac5:	49                   	dec    cx
    1ac6:	a5                   	movs   WORD PTR es:[di],WORD PTR ds:[si]
    1ac7:	2c 56                	sub    al,0x56
    1ac9:	01 e5                	add    bp,sp
    1acb:	37                   	aaa
    1acc:	6d                   	ins    WORD PTR es:[di],dx
    1acd:	39 00                	cmp    WORD PTR [bx+si],ax
    1acf:	35 ea 1a             	xor    ax,0x1aea
    1ad2:	06                   	push   es
    1ad3:	49                   	dec    cx
    1ad4:	a5                   	movs   WORD PTR es:[di],WORD PTR ds:[si]
    1ad5:	2c 58                	sub    al,0x58
    1ad7:	01 1c                	add    WORD PTR [si],bx
    1ad9:	38 b9 39 03          	cmp    BYTE PTR [bx+di+0x339],bh
    1add:	35 e4 1a             	xor    ax,0x1ae4
    1ae0:	41                   	inc    cx
    1ae1:	1f                   	pop    ds
    1ae2:	9c                   	pushf
    1ae3:	1b 1f                	sbb    bx,WORD PTR [bx]
    1ae5:	49                   	dec    cx
    1ae6:	fe                   	(bad)
    1ae7:	35 46 1b             	xor    ax,0x1b46
    1aea:	06                   	push   es
    1aeb:	49                   	dec    cx
    1aec:	a5                   	movs   WORD PTR es:[di],WORD PTR ds:[si]
    1aed:	2c 56                	sub    al,0x56
    1aef:	01 22                	add    WORD PTR [bp+si],sp
    1af1:	38 b9 39 03          	cmp    BYTE PTR [bx+di+0x339],bh
    1af5:	35 fc 1a             	xor    ax,0x1afc
    1af8:	41                   	inc    cx
    1af9:	1f                   	pop    ds
    1afa:	9c                   	pushf
    1afb:	1b 06 49 a5          	sbb    ax,WORD PTR ds:0xa549
    1aff:	2c 58                	sub    al,0x58
    1b01:	01 a5 2c 56          	add    WORD PTR [di+0x562c],sp
    1b05:	01 fe                	add    si,di
    1b07:	37                   	aaa
    1b08:	d3 38                	sar    WORD PTR [bx+si],cl
    1b0a:	b9 39 03             	mov    cx,0x339
    1b0d:	35 14 1b             	xor    ax,0x1b14
    1b10:	41                   	inc    cx
    1b11:	1f                   	pop    ds
    1b12:	9c                   	pushf
    1b13:	1b 06 49 a5          	sbb    ax,WORD PTR ds:0xa549
    1b17:	2c 56                	sub    al,0x56
    1b19:	01 ed                	add    bp,bp
    1b1b:	37                   	aaa
    1b1c:	d3 38                	sar    WORD PTR [bx+si],cl
    1b1e:	7b 0e                	jnp    0x1b2e
    1b20:	34 32                	xor    al,0x32
    1b22:	52                   	push   dx
    1b23:	01 c3                	add    bx,ax
    1b25:	11 9a 38 06          	adc    WORD PTR [bp+si+0x638],bx
    1b29:	00 2c                	add    BYTE PTR [si],ch
    1b2b:	1b 01                	sbb    ax,WORD PTR [bx+di]
    1b2d:	00 2e 00 c3          	add    BYTE PTR ds:0xc300,ch
    1b31:	11 35                	adc    WORD PTR [di],si
    1b33:	75 e5                	jne    0x1b1a
    1b35:	37                   	aaa
    1b36:	b0 0e                	mov    al,0xe
    1b38:	7a 44                	jp     0x1b7e
    1b3a:	b4 34                	mov    ah,0x34
    1b3c:	42                   	inc    dx
    1b3d:	1b 41 1f             	sbb    ax,WORD PTR [bx+di+0x1f]
    1b40:	9c                   	pushf
    1b41:	1b 1f                	sbb    bx,WORD PTR [bx]
    1b43:	49                   	dec    cx
    1b44:	ec                   	in     al,dx
    1b45:	35 1f 49             	xor    ax,0x491f
    1b48:	a5                   	movs   WORD PTR es:[di],WORD PTR ds:[si]
    1b49:	2c 50                	sub    al,0x50
    1b4b:	01 3b                	add    WORD PTR [bp+di],di
    1b4d:	2f                   	das
    1b4e:	4e                   	dec    si
    1b4f:	01 1f                	add    WORD PTR [bx],bx
    1b51:	49                   	dec    cx
    1b52:	a5                   	movs   WORD PTR es:[di],WORD PTR ds:[si]
    1b53:	2c 4e                	sub    al,0x4e
    1b55:	01 ed                	add    bp,bp
    1b57:	37                   	aaa
    1b58:	d3 38                	sar    WORD PTR [bx+si],cl
    1b5a:	7b 0e                	jnp    0x1b6a
    1b5c:	b8 2c 44             	mov    ax,0x442c
    1b5f:	01 c3                	add    bx,ax
    1b61:	11 9a 38 06          	adc    WORD PTR [bp+si+0x638],bx
    1b65:	00 68 1b             	add    BYTE PTR [bx+si+0x1b],ch
    1b68:	01 00                	add    WORD PTR [bx+si],ax
    1b6a:	5c                   	pop    sp
    1b6b:	00 c3                	add    bl,al
    1b6d:	11 35                	adc    WORD PTR [di],si
    1b6f:	75 50                	jne    0x1bc1
    1b71:	10 3b                	adc    BYTE PTR [bp+di],bh
    1b73:	2f                   	das
    1b74:	50                   	push   ax
    1b75:	01 35                	add    WORD PTR [di],si
    1b77:	49                   	dec    cx
    1b78:	a5                   	movs   WORD PTR es:[di],WORD PTR ds:[si]
    1b79:	2c 50                	sub    al,0x50
    1b7b:	01 e5                	add    bp,sp
    1b7d:	37                   	aaa
    1b7e:	6d                   	ins    WORD PTR es:[di],dx
    1b7f:	39 f7                	cmp    di,si
    1b81:	34 22                	xor    al,0x22
    1b83:	1a 4b 49             	sbb    cl,BYTE PTR [bp+di+0x49]
    1b86:	65 49                	gs dec cx
    1b88:	9e                   	sahf
    1b89:	1b ff                	sbb    di,di
    1b8b:	ff 35                	push   WORD PTR [di]
    1b8d:	49                   	dec    cx
    1b8e:	3d 38 3b             	cmp    ax,0x3b38
    1b91:	2f                   	das
    1b92:	42                   	inc    dx
    1b93:	01 35                	add    WORD PTR [di],si
    1b95:	49                   	dec    cx
    1b96:	4a                   	dec    dx
    1b97:	1f                   	pop    ds
    1b98:	ac                   	lods   al,BYTE PTR ds:[si]
    1b99:	1b 4b 49             	sbb    cx,WORD PTR [bp+di+0x49]
    1b9c:	65 49                	gs dec cx
    1b9e:	ff                   	(bad)
    1b9f:	ff                   	(bad)
    1ba0:	ff                   	(bad)
    1ba1:	ff 35                	push   WORD PTR [di]
    1ba3:	49                   	dec    cx
    1ba4:	e2 37                	loop   0x1bdd
    1ba6:	3b 2f                	cmp    bp,WORD PTR [bx]
    1ba8:	42                   	inc    dx
    1ba9:	01 4b 49             	add    WORD PTR [bp+di+0x49],cx
    1bac:	d9 65 5e             	fldenv [di+0x5e]
    1baf:	0e                   	push   cs
    1bb0:	5b                   	pop    bx
    1bb1:	0e                   	push   cs
    1bb2:	35 49 e2             	xor    ax,0xe249
    1bb5:	37                   	aaa
    1bb6:	3b 2f                	cmp    bp,WORD PTR [bx]
    1bb8:	60                   	pusha
    1bb9:	01 35                	add    WORD PTR [di],si
    1bbb:	49                   	dec    cx
    1bbc:	b6 7e                	mov    dh,0x7e
    1bbe:	fe                   	(bad)
    1bbf:	ff 35                	push   WORD PTR [di]
    1bc1:	49                   	dec    cx
    1bc2:	b8 2c 5e             	mov    ax,0x5e2c
    1bc5:	01 cc                	add    sp,cx
    1bc7:	53                   	push   bx
    1bc8:	9a 2f 62 01 35       	call   0x3501:0x622f
    1bcd:	49                   	dec    cx
    1bce:	ce                   	into
    1bcf:	19 e5                	sbb    bp,sp
    1bd1:	37                   	aaa
    1bd2:	80 39 b0             	cmp    BYTE PTR [bx+di],0xb0
    1bd5:	0e                   	push   cs
    1bd6:	34 32                	xor    al,0x32
    1bd8:	62 01                	bound  ax,DWORD PTR [bx+di]
    1bda:	94                   	xchg   sp,ax
    1bdb:	75 07                	jne    0x1be4
    1bdd:	0a e5                	or     ah,ch
    1bdf:	37                   	aaa
    1be0:	b0 0e                	mov    al,0xe
    1be2:	68 44 12             	push   0x1244
    1be5:	43                   	inc    bx
    1be6:	b7 34                	mov    bh,0x34
    1be8:	b4 1c                	mov    ah,0x1c
    1bea:	1f                   	pop    ds
    1beb:	49                   	dec    cx
    1bec:	a5                   	movs   WORD PTR es:[di],WORD PTR ds:[si]
    1bed:	2c 60                	sub    al,0x60
    1bef:	01 dc                	add    sp,bx
    1bf1:	39 f4                	cmp    sp,si
    1bf3:	34 ae                	xor    al,0xae
    1bf5:	1c 06                	sbb    al,0x6
    1bf7:	49                   	dec    cx
    1bf8:	e5 37                	in     ax,0x37
    1bfa:	d7                   	xlat   BYTE PTR ds:[bx]
    1bfb:	19 06 49 2e          	sbb    WORD PTR ds:0x2e49,ax
    1bff:	74 06                	je     0x1c07
    1c01:	49                   	dec    cx
    1c02:	b1 67                	mov    cl,0x67
    1c04:	9a 38 1a 00 0a       	call   0xa00:0x1a38
    1c09:	1c 15                	sbb    al,0x15
    1c0b:	00 50 6c             	add    BYTE PTR [bx+si+0x6c],dl
    1c0e:	65 61                	gs popa
    1c10:	73 65                	jae    0x1c77
    1c12:	20 69 6e             	and    BYTE PTR [bx+di+0x6e],ch
    1c15:	73 65                	jae    0x1c7c
    1c17:	72 74                	jb     0x1c8d
    1c19:	20 64 69             	and    BYTE PTR [si+0x69],ah
    1c1c:	73 6b                	jae    0x1c89
    1c1e:	20 23                	and    BYTE PTR [bp+di],ah
    1c20:	20 00                	and    BYTE PTR [bx+si],al
    1c22:	f0 2b 5c 01          	lock sub bx,WORD PTR [si+0x1]
    1c26:	b0 0e                	mov    al,0xe
    1c28:	5f                   	pop    di
    1c29:	77 47                	ja     0x1c72
    1c2b:	3d 34 38             	cmp    ax,0x3834
    1c2e:	31 00                	xor    WORD PTR [bx+si],ax
    1c30:	9a 38 0a 00 36       	call   0x3600:0xa38
    1c35:	1c 05                	sbb    al,0x5
    1c37:	00 53 45             	add    BYTE PTR [bp+di+0x45],dl
    1c3a:	54                   	push   sp
    1c3b:	55                   	push   bp
    1c3c:	50                   	push   ax
    1c3d:	00 08                	add    BYTE PTR [bx+si],cl
    1c3f:	53                   	push   bx
    1c40:	3b 2f                	cmp    bp,WORD PTR [bx]
    1c42:	64 01 06 49 a5       	add    WORD PTR fs:0xa549,ax
    1c47:	2c 64                	sub    al,0x64
    1c49:	01 f8                	add    ax,di
    1c4b:	37                   	aaa
    1c4c:	6d                   	ins    WORD PTR es:[di],dx
    1c4d:	39 00                	cmp    WORD PTR [bx+si],ax
    1c4f:	35 66 1c             	xor    ax,0x1c66
    1c52:	f0 48                	lock dec ax
    1c54:	e2 37                	loop   0x1c8d
    1c56:	3b 2f                	cmp    bp,WORD PTR [bx]
    1c58:	5a                   	pop    dx
    1c59:	01 f0                	add    ax,si
    1c5b:	48                   	dec    ax
    1c5c:	41                   	inc    cx
    1c5d:	1f                   	pop    ds
    1c5e:	c2 1c 06             	ret    0x61c
    1c61:	49                   	dec    cx
    1c62:	fe                   	(bad)
    1c63:	35 a8 1c             	xor    ax,0x1ca8
    1c66:	f0 48                	lock dec ax
    1c68:	b8 2c 5e             	mov    ax,0x5e2c
    1c6b:	01 cc                	add    sp,cx
    1c6d:	53                   	push   bx
    1c6e:	9a 2f 62 01 f0       	call   0xf001:0x622f
    1c73:	48                   	dec    ax
    1c74:	ce                   	into
    1c75:	19 e5                	sbb    bp,sp
    1c77:	37                   	aaa
    1c78:	6d                   	ins    WORD PTR es:[di],dx
    1c79:	39 b0 0e 34          	cmp    WORD PTR [bx+si+0x340e],si
    1c7d:	32 62 01             	xor    ah,BYTE PTR [bp+si+0x1]
    1c80:	94                   	xchg   sp,ax
    1c81:	75 07                	jne    0x1c8a
    1c83:	0a e5                	or     ah,ch
    1c85:	37                   	aaa
    1c86:	b0 0e                	mov    al,0xe
    1c88:	7a 44                	jp     0x1cce
    1c8a:	fd                   	std
    1c8b:	42                   	inc    dx
    1c8c:	b7 34                	mov    bh,0x34
    1c8e:	a4                   	movs   BYTE PTR es:[di],BYTE PTR ds:[si]
    1c8f:	1c d7                	sbb    al,0xd7
    1c91:	48                   	dec    ax
    1c92:	3d 38 3b             	cmp    ax,0x3b38
    1c95:	2f                   	das
    1c96:	5a                   	pop    dx
    1c97:	01 d7                	add    di,dx
    1c99:	48                   	dec    ax
    1c9a:	3d 38 3b             	cmp    ax,0x3b38
    1c9d:	2f                   	das
    1c9e:	60                   	pusha
    1c9f:	01 f0                	add    ax,si
    1ca1:	48                   	dec    ax
    1ca2:	ec                   	in     al,dx
    1ca3:	35 06 49             	xor    ax,0x4906
    1ca6:	ec                   	in     al,dx
    1ca7:	35 1f 49             	xor    ax,0x491f
    1caa:	f5                   	cmc
    1cab:	35 ec 1b             	xor    ax,0x1bec
    1cae:	35 49 fe             	xor    ax,0xfe49
    1cb1:	35 c0 1c             	xor    ax,0x1cc0
    1cb4:	1f                   	pop    ds
    1cb5:	49                   	dec    cx
    1cb6:	3d 38 3b             	cmp    ax,0x3b38
    1cb9:	2f                   	das
    1cba:	5a                   	pop    dx
    1cbb:	01 35                	add    WORD PTR [di],si
    1cbd:	49                   	dec    cx
    1cbe:	ec                   	in     al,dx
    1cbf:	35 4b 49             	xor    ax,0x494b
    1cc2:	65 49                	gs dec cx
    1cc4:	ff                   	(bad)
    1cc5:	ff                   	(bad)
    1cc6:	ff                   	(bad)
    1cc7:	ff 4b 49             	dec    WORD PTR [bp+di+0x49]
    1cca:	d9 65 5e             	fldenv [di+0x5e]
    1ccd:	0e                   	push   cs
    1cce:	5b                   	pop    bx
    1ccf:	0e                   	push   cs
    1cd0:	35 49 b6             	xor    ax,0xb649
    1cd3:	7e 0c                	jle    0x1ce1
    1cd5:	1d 35 49             	sbb    ax,0x4935
    1cd8:	9a 38 14 00 de       	call   0xde00:0x1438
    1cdd:	1c 0f                	sbb    al,0xf
    1cdf:	00 50 72             	add    BYTE PTR [bx+si+0x72],dl
    1ce2:	6f                   	outs   dx,WORD PTR ds:[si]
    1ce3:	67 72 61             	addr32 jb 0x1d47
    1ce6:	6d                   	ins    WORD PTR es:[di],dx
    1ce7:	20 4d 61             	and    BYTE PTR [di+0x61],cl
    1cea:	6e                   	outs   dx,BYTE PTR ds:[si]
    1ceb:	61                   	popa
    1cec:	67 65 72 00          	addr32 gs jb 0x1cf0
    1cf0:	34 53                	xor    al,0x53
    1cf2:	35 49 9a             	xor    ax,0x9a49
    1cf5:	38 10                	cmp    BYTE PTR [bx+si],dl
    1cf7:	00 fa                	add    dl,bh
    1cf9:	1c 0b                	sbb    al,0xb
    1cfb:	00 25                	add    BYTE PTR [di],ah
    1cfd:	7b 20                	jnp    0x1d1f
    1cff:	7d 7b                	jge    0x1d7c
    1d01:	45                   	inc    bp
    1d02:	6e                   	outs   dx,BYTE PTR ds:[si]
    1d03:	74 65                	je     0x1d6a
    1d05:	72 7d                	jb     0x1d84
    1d07:	00 3d                	add    BYTE PTR [di],bh
    1d09:	38 5d 53             	cmp    BYTE PTR [di+0x53],bl
    1d0c:	65 49                	gs dec cx
    1d0e:	ff                   	(bad)
    1d0f:	ff                   	(bad)
    1d10:	ff                   	(bad)
    1d11:	ff 35                	push   WORD PTR [di]
    1d13:	49                   	dec    cx
    1d14:	4a                   	dec    dx
    1d15:	1f                   	pop    ds
    1d16:	1a 1d                	sbb    bl,BYTE PTR [di]
    1d18:	4b                   	dec    bx
    1d19:	49                   	dec    cx
    1d1a:	d9 65 5e             	fldenv [di+0x5e]
    1d1d:	0e                   	push   cs
    1d1e:	5b                   	pop    bx
    1d1f:	0e                   	push   cs
    1d20:	35 49 b1             	xor    ax,0xb149
    1d23:	67 c4 2c 68          	les    bp,DWORD PTR [eax+ebp*2]
    1d27:	01 72 19             	add    WORD PTR [bp+si+0x19],si
    1d2a:	c4 2c                	les    bp,DWORD PTR [si]
    1d2c:	6a 01                	push   0x1
    1d2e:	72 19                	jb     0x1d49
    1d30:	ea 67 08 00 9d       	jmp    0x9d00:0x867
    1d35:	19 04                	sbb    WORD PTR [si],ax
    1d37:	00 9d 19 00          	add    BYTE PTR [di+0x19],bl
    1d3b:	00 a7 62 02          	add    BYTE PTR [bx+0x262],ah
    1d3f:	00 34                	add    BYTE PTR [si],dh
    1d41:	00 3b                	add    BYTE PTR [bp+di],bh
    1d43:	2f                   	das
    1d44:	6c                   	ins    BYTE PTR es:[di],dx
    1d45:	01 35                	add    WORD PTR [di],si
    1d47:	49                   	dec    cx
    1d48:	ed                   	in     ax,dx
    1d49:	37                   	aaa
    1d4a:	0b 39                	or     di,WORD PTR [bx+di]
    1d4c:	3b 2f                	cmp    bp,WORD PTR [bx]
    1d4e:	66 01 4b 49          	add    DWORD PTR [bp+di+0x49],ecx
    1d52:	d9 65 5e             	fldenv [di+0x5e]
    1d55:	0e                   	push   cs
    1d56:	5b                   	pop    bx
    1d57:	0e                   	push   cs
    1d58:	35 49 c4             	xor    ax,0xc449
    1d5b:	2c 72                	sub    al,0x72
    1d5d:	01 e2                	add    dx,sp
    1d5f:	37                   	aaa
    1d60:	7b 0e                	jnp    0x1d70
    1d62:	51                   	push   cx
    1d63:	3b 00                	cmp    ax,WORD PTR [bx+si]
    1d65:	35 78 1d             	xor    ax,0x1d78
    1d68:	1f                   	pop    ds
    1d69:	49                   	dec    cx
    1d6a:	8d 38                	lea    di,[bx+si]
    1d6c:	80 96 98 00 4b       	adc    BYTE PTR [bp+0x98],0x4b
    1d71:	2f                   	das
    1d72:	72 01                	jb     0x1d75
    1d74:	35 49 ec             	xor    ax,0xec49
    1d77:	35 35 49             	xor    ax,0x4935
    1d7a:	50                   	push   ax
    1d7b:	2b 70 01             	sub    si,WORD PTR [bx+si+0x1]
    1d7e:	8b 0e 0d 2c          	mov    cx,WORD PTR ds:0x2c0d
    1d82:	6e                   	outs   dx,BYTE PTR ds:[si]
    1d83:	01 d9                	add    cx,bx
    1d85:	0e                   	push   cs
    1d86:	c4 2c                	les    bp,DWORD PTR [si]
    1d88:	72 01                	jb     0x1d8b
    1d8a:	d9 0e 89 3b          	(bad) ds:0x3b89
    1d8e:	ce                   	into
    1d8f:	49                   	dec    cx
    1d90:	34 38                	xor    al,0x38
    1d92:	64 00 8b 0e 80       	add    BYTE PTR fs:[bp+di-0x7ff2],cl
    1d97:	3b f7                	cmp    si,di
    1d99:	0f 6e 3b             	movd   mm7,DWORD PTR [bp+di]
    1d9c:	67 0f cc             	addr32 bswap sp
    1d9f:	2e 70 01             	cs jo  0x1da3
    1da2:	35 49 50             	xor    ax,0x5049
    1da5:	2b 70 01             	sub    si,WORD PTR [bx+si+0x1]
    1da8:	34 38                	xor    al,0x38
    1daa:	64 00 b9 39 00       	add    BYTE PTR fs:[bx+di+0x39],bh
    1daf:	35 c0 1d             	xor    ax,0x1dc0
    1db2:	1f                   	pop    ds
    1db3:	49                   	dec    cx
    1db4:	34 38                	xor    al,0x38
    1db6:	64 00 cc             	fs add ah,cl
    1db9:	2e 70 01             	cs jo  0x1dbd
    1dbc:	35 49 ec             	xor    ax,0xec49
    1dbf:	35 35 49             	xor    ax,0x4935
    1dc2:	50                   	push   ax
    1dc3:	2b 70 01             	sub    si,WORD PTR [bx+si+0x1]
    1dc6:	78 0e                	js     0x1dd6
    1dc8:	1c 0f                	sbb    al,0xf
    1dca:	5f                   	pop    di
    1dcb:	77 9a                	ja     0x1d67
    1dcd:	38 06 00 d2          	cmp    BYTE PTR ds:0xd200,al
    1dd1:	1d 01 00             	sbb    ax,0x1
    1dd4:	25 00 47             	and    ax,0x4700
    1dd7:	3d 9a 2f             	cmp    ax,0x2f9a
    1dda:	74 01                	je     0x1ddd
    1ddc:	4b                   	dec    bx
    1ddd:	49                   	dec    cx
    1dde:	d9 65 5e             	fldenv [di+0x5e]
    1de1:	0e                   	push   cs
    1de2:	5b                   	pop    bx
    1de3:	0e                   	push   cs

; ===== NE CODE SEGMENT 06 =====
; File offset 0x2F00; length 0xA4; flags 0x1C10; allocation 0xA4; segment-relative entry offset 0x10 if this is the entry segment.
Disassembly of section .data:

00000000 <.data>:
   0:	35 49 b1             	xor    ax,0xb149
   3:	67 15 4a 61          	addr32 adc ax,0x614a
   7:	4b                   	dec    bx
   8:	7c 00                	jl     0xa
   a:	00 00                	add    BYTE PTR [bx+si],al
   c:	58                   	pop    ax
   d:	4b                   	dec    bx
   e:	10 00                	adc    BYTE PTR [bx+si],al
  10:	00 00                	add    BYTE PTR [bx+si],al
  12:	6a 37                	push   0x37
  14:	35 49 b1             	xor    ax,0xb149
  17:	67 a7                	cmps   WORD PTR ds:[esi],WORD PTR es:[edi]
  19:	4a                   	dec    dx
  1a:	1c 00                	sbb    al,0x0
  1c:	c3                   	ret
  1d:	4f                   	dec    di
  1e:	67 37                	addr32 aaa
  20:	19 68 fe             	sbb    WORD PTR [bx+si-0x2],bp
  23:	ff 61 4b             	jmp    WORD PTR [bx+di+0x4b]
  26:	78 00                	js     0x28
  28:	02 00                	add    al,BYTE PTR [bx+si]
  2a:	58                   	pop    ax
  2b:	4b                   	dec    bx
  2c:	0f 00 00             	sldt   WORD PTR [bx+si]
  2f:	00 fc                	add    ah,bh
  31:	4f                   	dec    di
  32:	01 00                	add    WORD PTR [bx+si],ax
  34:	6a 37                	push   0x37
  36:	4b                   	dec    bx
  37:	49                   	dec    cx
  38:	d9 65 5e             	fldenv [di+0x5e]
  3b:	0e                   	push   cs
  3c:	5b                   	pop    bx
  3d:	0e                   	push   cs
  3e:	35 49 b1             	xor    ax,0xb149
  41:	67 15 4a 61          	addr32 adc ax,0x614a
  45:	4b                   	dec    bx
  46:	7c 00                	jl     0x48
  48:	00 00                	add    BYTE PTR [bx+si],al
  4a:	58                   	pop    ax
  4b:	4b                   	dec    bx
  4c:	10 00                	adc    BYTE PTR [bx+si],al
  4e:	00 00                	add    BYTE PTR [bx+si],al
  50:	6a 37                	push   0x37
  52:	35 49 b1             	xor    ax,0xb149
  55:	67 a7                	cmps   WORD PTR ds:[esi],WORD PTR es:[edi]
  57:	4a                   	dec    dx
  58:	20 00                	and    BYTE PTR [bx+si],al
  5a:	c3                   	ret
  5b:	4f                   	dec    di
  5c:	67 37                	addr32 aaa
  5e:	19 68 fe             	sbb    WORD PTR [bx+si-0x2],bp
  61:	ff 61 4b             	jmp    WORD PTR [bx+di+0x4b]
  64:	78 00                	js     0x66
  66:	02 00                	add    al,BYTE PTR [bx+si]
  68:	58                   	pop    ax
  69:	4b                   	dec    bx
  6a:	0f 00 00             	sldt   WORD PTR [bx+si]
  6d:	00 fc                	add    ah,bh
  6f:	4f                   	dec    di
  70:	01 00                	add    WORD PTR [bx+si],ax
  72:	6a 37                	push   0x37
  74:	4b                   	dec    bx
  75:	49                   	dec    cx
  76:	d9 65 5e             	fldenv [di+0x5e]
  79:	0e                   	push   cs
  7a:	5b                   	pop    bx
  7b:	0e                   	push   cs
  7c:	35 49 b1             	xor    ax,0xb149
  7f:	67 a7                	cmps   WORD PTR ds:[esi],WORD PTR es:[edi]
  81:	4a                   	dec    dx
  82:	24 00                	and    al,0x0
  84:	c3                   	ret
  85:	4f                   	dec    di
  86:	67 37                	addr32 aaa
  88:	ed                   	in     ax,dx
  89:	37                   	aaa
  8a:	61                   	popa
  8b:	4b                   	dec    bx
  8c:	78 00                	js     0x8e
  8e:	02 00                	add    al,BYTE PTR [bx+si]
  90:	58                   	pop    ax
  91:	4b                   	dec    bx
  92:	0f 00 01             	sldt   WORD PTR [bx+di]
  95:	00 fc                	add    ah,bh
  97:	4f                   	dec    di
  98:	01 00                	add    WORD PTR [bx+si],ax
  9a:	6a 37                	push   0x37
  9c:	4b                   	dec    bx
  9d:	49                   	dec    cx
  9e:	d9 65 5e             	fldenv [di+0x5e]
  a1:	0e                   	push   cs
  a2:	5b                   	pop    bx
  a3:	0e                   	push   cs

; ===== NE CODE SEGMENT 07 =====
; File offset 0x3000; length 0xA4; flags 0x1C10; allocation 0xA4; segment-relative entry offset 0x10 if this is the entry segment.
Disassembly of section .data:

00000000 <.data>:
   0:	35 49 b1             	xor    ax,0xb149
   3:	67 15 4a 61          	addr32 adc ax,0x614a
   7:	4b                   	dec    bx
   8:	7c 00                	jl     0xa
   a:	00 00                	add    BYTE PTR [bx+si],al
   c:	58                   	pop    ax
   d:	4b                   	dec    bx
   e:	10 00                	adc    BYTE PTR [bx+si],al
  10:	00 00                	add    BYTE PTR [bx+si],al
  12:	6a 37                	push   0x37
  14:	35 49 b1             	xor    ax,0xb149
  17:	67 a7                	cmps   WORD PTR ds:[esi],WORD PTR es:[edi]
  19:	4a                   	dec    dx
  1a:	1c 00                	sbb    al,0x0
  1c:	c3                   	ret
  1d:	4f                   	dec    di
  1e:	67 37                	addr32 aaa
  20:	19 68 fe             	sbb    WORD PTR [bx+si-0x2],bp
  23:	ff 61 4b             	jmp    WORD PTR [bx+di+0x4b]
  26:	78 00                	js     0x28
  28:	02 00                	add    al,BYTE PTR [bx+si]
  2a:	58                   	pop    ax
  2b:	4b                   	dec    bx
  2c:	0f 00 00             	sldt   WORD PTR [bx+si]
  2f:	00 fc                	add    ah,bh
  31:	4f                   	dec    di
  32:	01 00                	add    WORD PTR [bx+si],ax
  34:	6a 37                	push   0x37
  36:	4b                   	dec    bx
  37:	49                   	dec    cx
  38:	d9 65 5e             	fldenv [di+0x5e]
  3b:	0e                   	push   cs
  3c:	5b                   	pop    bx
  3d:	0e                   	push   cs
  3e:	35 49 b1             	xor    ax,0xb149
  41:	67 15 4a 61          	addr32 adc ax,0x614a
  45:	4b                   	dec    bx
  46:	7c 00                	jl     0x48
  48:	00 00                	add    BYTE PTR [bx+si],al
  4a:	58                   	pop    ax
  4b:	4b                   	dec    bx
  4c:	10 00                	adc    BYTE PTR [bx+si],al
  4e:	00 00                	add    BYTE PTR [bx+si],al
  50:	6a 37                	push   0x37
  52:	35 49 b1             	xor    ax,0xb149
  55:	67 a7                	cmps   WORD PTR ds:[esi],WORD PTR es:[edi]
  57:	4a                   	dec    dx
  58:	20 00                	and    BYTE PTR [bx+si],al
  5a:	c3                   	ret
  5b:	4f                   	dec    di
  5c:	67 37                	addr32 aaa
  5e:	19 68 fe             	sbb    WORD PTR [bx+si-0x2],bp
  61:	ff 61 4b             	jmp    WORD PTR [bx+di+0x4b]
  64:	78 00                	js     0x66
  66:	02 00                	add    al,BYTE PTR [bx+si]
  68:	58                   	pop    ax
  69:	4b                   	dec    bx
  6a:	0f 00 00             	sldt   WORD PTR [bx+si]
  6d:	00 fc                	add    ah,bh
  6f:	4f                   	dec    di
  70:	01 00                	add    WORD PTR [bx+si],ax
  72:	6a 37                	push   0x37
  74:	4b                   	dec    bx
  75:	49                   	dec    cx
  76:	d9 65 5e             	fldenv [di+0x5e]
  79:	0e                   	push   cs
  7a:	5b                   	pop    bx
  7b:	0e                   	push   cs
  7c:	35 49 b1             	xor    ax,0xb149
  7f:	67 a7                	cmps   WORD PTR ds:[esi],WORD PTR es:[edi]
  81:	4a                   	dec    dx
  82:	24 00                	and    al,0x0
  84:	c3                   	ret
  85:	4f                   	dec    di
  86:	67 37                	addr32 aaa
  88:	ed                   	in     ax,dx
  89:	37                   	aaa
  8a:	61                   	popa
  8b:	4b                   	dec    bx
  8c:	78 00                	js     0x8e
  8e:	02 00                	add    al,BYTE PTR [bx+si]
  90:	58                   	pop    ax
  91:	4b                   	dec    bx
  92:	0f 00 01             	sldt   WORD PTR [bx+di]
  95:	00 fc                	add    ah,bh
  97:	4f                   	dec    di
  98:	01 00                	add    WORD PTR [bx+si],ax
  9a:	6a 37                	push   0x37
  9c:	4b                   	dec    bx
  9d:	49                   	dec    cx
  9e:	d9 65 5e             	fldenv [di+0x5e]
  a1:	0e                   	push   cs
  a2:	5b                   	pop    bx
  a3:	0e                   	push   cs

; ===== NE CODE SEGMENT 08 =====
; File offset 0x3100; length 0x68; flags 0x1C10; allocation 0x68; segment-relative entry offset 0x10 if this is the entry segment.
Disassembly of section .data:

00000000 <.data>:
   0:	35 49 b1             	xor    ax,0xb149
   3:	67 a7                	cmps   WORD PTR ds:[esi],WORD PTR es:[edi]
   5:	4a                   	dec    dx
   6:	1c 00                	sbb    al,0x0
   8:	c3                   	ret
   9:	4f                   	dec    di
   a:	67 37                	addr32 aaa
   c:	19 68 fe             	sbb    WORD PTR [bx+si-0x2],bp
   f:	ff 61 4b             	jmp    WORD PTR [bx+di+0x4b]
  12:	78 00                	js     0x14
  14:	02 00                	add    al,BYTE PTR [bx+si]
  16:	58                   	pop    ax
  17:	4b                   	dec    bx
  18:	0f 00 00             	sldt   WORD PTR [bx+si]
  1b:	00 fc                	add    ah,bh
  1d:	4f                   	dec    di
  1e:	01 00                	add    WORD PTR [bx+si],ax
  20:	6a 37                	push   0x37
  22:	4b                   	dec    bx
  23:	49                   	dec    cx
  24:	d9 65 5e             	fldenv [di+0x5e]
  27:	0e                   	push   cs
  28:	5b                   	pop    bx
  29:	0e                   	push   cs
  2a:	35 49 b1             	xor    ax,0xb149
  2d:	67 15 4a 61          	addr32 adc ax,0x614a
  31:	4b                   	dec    bx
  32:	7c 00                	jl     0x34
  34:	00 00                	add    BYTE PTR [bx+si],al
  36:	58                   	pop    ax
  37:	4b                   	dec    bx
  38:	10 00                	adc    BYTE PTR [bx+si],al
  3a:	00 00                	add    BYTE PTR [bx+si],al
  3c:	6a 37                	push   0x37
  3e:	35 49 b1             	xor    ax,0xb149
  41:	67 a7                	cmps   WORD PTR ds:[esi],WORD PTR es:[edi]
  43:	4a                   	dec    dx
  44:	20 00                	and    BYTE PTR [bx+si],al
  46:	c3                   	ret
  47:	4f                   	dec    di
  48:	67 37                	addr32 aaa
  4a:	19 68 fe             	sbb    WORD PTR [bx+si-0x2],bp
  4d:	ff 61 4b             	jmp    WORD PTR [bx+di+0x4b]
  50:	78 00                	js     0x52
  52:	02 00                	add    al,BYTE PTR [bx+si]
  54:	58                   	pop    ax
  55:	4b                   	dec    bx
  56:	0f 00 00             	sldt   WORD PTR [bx+si]
  59:	00 fc                	add    ah,bh
  5b:	4f                   	dec    di
  5c:	01 00                	add    WORD PTR [bx+si],ax
  5e:	6a 37                	push   0x37
  60:	4b                   	dec    bx
  61:	49                   	dec    cx
  62:	d9 65 5e             	fldenv [di+0x5e]
  65:	0e                   	push   cs
  66:	5b                   	pop    bx
  67:	0e                   	push   cs

; ===== NE CODE SEGMENT 09 =====
; File offset 0x3200; length 0x40C; flags 0x1C10; allocation 0x40C; segment-relative entry offset 0x10 if this is the entry segment.
Disassembly of section .data:

00000000 <.data>:
   0:	35 49 6e             	xor    ax,0x6e49
   3:	4a                   	dec    dx
   4:	1c 00                	sbb    al,0x0
   6:	09 4c 0c             	or     WORD PTR [si+0xc],cx
   9:	c0 6e 4a 22          	shr    BYTE PTR [bp+0x4a],0x22
   d:	00 72 4c             	add    BYTE PTR [bp+si+0x4c],dh
  10:	0b c0                	or     ax,ax
  12:	4b                   	dec    bx
  13:	49                   	dec    cx
  14:	d9 65 5e             	fldenv [di+0x5e]
  17:	0e                   	push   cs
  18:	5b                   	pop    bx
  19:	0e                   	push   cs
  1a:	35 49 6e             	xor    ax,0x6e49
  1d:	4a                   	dec    dx
  1e:	28 00                	sub    BYTE PTR [bx+si],al
  20:	09 4c 0c             	or     WORD PTR [si+0xc],cx
  23:	c0 a3 10 ed 37       	shl    BYTE PTR [bp+di-0x12f0],0x37
  28:	7b 0e                	jnp    0x38
  2a:	f8                   	clc
  2b:	37                   	aaa
  2c:	7b 0e                	jnp    0x3c
  2e:	bc 75 f8             	mov    sp,0xf875
  31:	2d 2c 00             	sub    ax,0x2c
  34:	35 49 b6             	xor    ax,0xb649
  37:	7e fe                	jle    0x37
  39:	ff 35                	push   WORD PTR [di]
  3b:	49                   	dec    cx
  3c:	6e                   	outs   dx,BYTE PTR ds:[si]
  3d:	4a                   	dec    dx
  3e:	22 00                	and    al,BYTE PTR [bx+si]
  40:	09 4c 0b             	or     WORD PTR [si+0xb],cx
  43:	c0 a3 10 f8 2d       	shl    BYTE PTR [bp+di-0x7f0],0x2d
  48:	2e 00 35             	add    BYTE PTR cs:[di],dh
  4b:	49                   	dec    cx
  4c:	6e                   	outs   dx,BYTE PTR ds:[si]
  4d:	4a                   	dec    dx
  4e:	28 00                	sub    BYTE PTR [bx+si],al
  50:	09 4c 0c             	or     WORD PTR [si+0xc],cx
  53:	c0 a3 10 ed 37       	shl    BYTE PTR [bp+di-0x12f0],0x37
  58:	7b 0e                	jnp    0x68
  5a:	f8                   	clc
  5b:	37                   	aaa
  5c:	7b 0e                	jnp    0x6c
  5e:	bc 75 9a             	mov    sp,0x9a75
  61:	2f                   	das
  62:	30 00                	xor    BYTE PTR [bx+si],al
  64:	35 49 9d             	xor    ax,0x9d49
  67:	2a 2e 00 01          	sub    ch,BYTE PTR ds:0x100
  6b:	54                   	push   sp
  6c:	35 49 e5             	xor    ax,0xe549
  6f:	37                   	aaa
  70:	d7                   	xlat   BYTE PTR ds:[bx]
  71:	19 35                	sbb    WORD PTR [di],si
  73:	49                   	dec    cx
  74:	9d                   	popf
  75:	2a 2e 00 81          	sub    ch,BYTE PTR ds:0x8100
  79:	53                   	push   bx
  7a:	35 49 9d             	xor    ax,0x9d49
  7d:	2a 2e 00 fe          	sub    ch,BYTE PTR ds:0xfe00
  81:	37                   	aaa
  82:	7b 0e                	jnp    0x92
  84:	b4 75                	mov    ah,0x75
  86:	7b 53                	jnp    0xdb
  88:	35 49 ce             	xor    ax,0xce49
  8b:	19 e5                	sbb    bp,sp
  8d:	37                   	aaa
  8e:	b9 39 ce             	mov    cx,0xce39
  91:	49                   	dec    cx
  92:	00 35                	add    BYTE PTR [di],dh
  94:	06                   	push   es
  95:	01 1f                	add    WORD PTR [bx],bx
  97:	49                   	dec    cx
  98:	9a 38 36 00 9e       	call   0x9e00:0x3638
  9d:	00 30                	add    BYTE PTR [bx+si],dh
  9f:	00 41 6e             	add    BYTE PTR [bx+di+0x6e],al
  a2:	20 65 72             	and    BYTE PTR [di+0x72],ah
  a5:	72 6f                	jb     0x116
  a7:	72 20                	jb     0xc9
  a9:	6f                   	outs   dx,WORD PTR ds:[si]
  aa:	63 63 75             	arpl   WORD PTR [bp+di+0x75],sp
  ad:	72 72                	jb     0x121
  af:	65 64 20 74 72       	gs and BYTE PTR fs:[si+0x72],dh
  b4:	79 69                	jns    0x11f
  b6:	6e                   	outs   dx,BYTE PTR ds:[si]
  b7:	67 20 74 6f 20       	and    BYTE PTR [edi+ebp*2+0x20],dh
  bc:	63 68 61             	arpl   WORD PTR [bx+si+0x61],bp
  bf:	6e                   	outs   dx,BYTE PTR ds:[si]
  c0:	67 65 20 74 6f 20    	and    BYTE PTR gs:[edi+ebp*2+0x20],dh
  c6:	64 69 72 65 63 74    	imul   si,WORD PTR fs:[bp+si+0x65],0x7463
  cc:	6f                   	outs   dx,WORD PTR ds:[si]
  cd:	72 79                	jb     0x148
  cf:	20 00                	and    BYTE PTR [bx+si],al
  d1:	00 9d 2a 2e          	add    BYTE PTR [di+0x2e2a],bl
  d5:	00 47 3d             	add    BYTE PTR [bx+0x3d],al
  d8:	21 2d                	and    WORD PTR [di],bp
  da:	32 00                	xor    al,BYTE PTR [bx+si]
  dc:	21 2d                	and    WORD PTR [di],bp
  de:	36 00 df             	ss add bh,bl
  e1:	40                   	inc    ax
  e2:	21 2d                	and    WORD PTR [di],bp
  e4:	3a 00                	cmp    al,BYTE PTR [bx+si]
  e6:	df 40 50             	fild   WORD PTR [bx+si+0x50]
  e9:	10 9a 38 0c          	adc    BYTE PTR [bp+si+0xc38],bl
  ed:	00 f0                	add    al,dh
  ef:	00 06 00 45          	add    BYTE PTR ds:0x4500,al
  f3:	72 72                	jb     0x167
  f5:	6f                   	outs   dx,WORD PTR ds:[si]
  f6:	72 21                	jb     0x119
  f8:	00 00                	add    BYTE PTR [bx+si],al
  fa:	f4                   	hlt
  fb:	52                   	push   dx
  fc:	1f                   	pop    ds
  fd:	49                   	dec    cx
  fe:	41                   	inc    cx
  ff:	1f                   	pop    ds
 100:	5e                   	pop    si
 101:	03 35                	add    si,WORD PTR [di]
 103:	49                   	dec    cx
 104:	ec                   	in     al,dx
 105:	35 35 49             	xor    ax,0x4935
 108:	6e                   	outs   dx,BYTE PTR ds:[si]
 109:	4a                   	dec    dx
 10a:	22 00                	and    al,BYTE PTR [bx+si]
 10c:	09 4c 0b             	or     WORD PTR [si+0xb],cx
 10f:	c0 a3 10 f8 2d       	shl    BYTE PTR [bp+di-0x7f0],0x2d
 114:	2e 00 35             	add    BYTE PTR cs:[di],dh
 117:	49                   	dec    cx
 118:	b1 67                	mov    cl,0x67
 11a:	15 4a 61             	adc    ax,0x614a
 11d:	4b                   	dec    bx
 11e:	7c 00                	jl     0x120
 120:	00 00                	add    BYTE PTR [bx+si],al
 122:	58                   	pop    ax
 123:	4b                   	dec    bx
 124:	10 00                	adc    BYTE PTR [bx+si],al
 126:	00 00                	add    BYTE PTR [bx+si],al
 128:	6a 37                	push   0x37
 12a:	35 49 7d             	xor    ax,0x7d49
 12d:	31 2c                	xor    WORD PTR [si],bp
 12f:	00 7d 31             	add    BYTE PTR [di+0x31],bh
 132:	2e 00 dd             	cs add ch,bl
 135:	62 02                	bound  ax,DWORD PTR [bp+si]
 137:	00 c8                	add    al,cl
 139:	00 35                	add    BYTE PTR [di],dh
 13b:	49                   	dec    cx
 13c:	ce                   	into
 13d:	19 e5                	sbb    bp,sp
 13f:	37                   	aaa
 140:	b9 39 ce             	mov    cx,0xce39
 143:	49                   	dec    cx
 144:	00 35                	add    BYTE PTR [di],dh
 146:	b4 01                	mov    ah,0x1
 148:	1f                   	pop    ds
 149:	49                   	dec    cx
 14a:	9a 38 38 00 50       	call   0x5000:0x3838
 14f:	01 32                	add    WORD PTR [bp+si],si
 151:	00 41 6e             	add    BYTE PTR [bx+di+0x6e],al
 154:	20 65 72             	and    BYTE PTR [di+0x72],ah
 157:	72 6f                	jb     0x1c8
 159:	72 20                	jb     0x17b
 15b:	6f                   	outs   dx,WORD PTR ds:[si]
 15c:	63 63 75             	arpl   WORD PTR [bp+di+0x75],sp
 15f:	72 72                	jb     0x1d3
 161:	65 64 20 74 72       	gs and BYTE PTR fs:[si+0x72],dh
 166:	79 69                	jns    0x1d1
 168:	6e                   	outs   dx,BYTE PTR ds:[si]
 169:	67 20 74 6f 20       	and    BYTE PTR [edi+ebp*2+0x20],dh
 16e:	63 68 61             	arpl   WORD PTR [bx+si+0x61],bp
 171:	6e                   	outs   dx,BYTE PTR ds:[si]
 172:	67 65 20 74 6f 20    	and    BYTE PTR gs:[edi+ebp*2+0x20],dh
 178:	63 6f 70             	arpl   WORD PTR [bx+0x70],bp
 17b:	79 20                	jns    0x19d
 17d:	66 69 6c 65 73 21 20 	imul   ebp,DWORD PTR [si+0x65],0x202173
 184:	00 
 185:	00 21                	add    BYTE PTR [bx+di],ah
 187:	2d 32 00             	sub    ax,0x32
 18a:	21 2d                	and    WORD PTR [di],bp
 18c:	36 00 df             	ss add bh,bl
 18f:	40                   	inc    ax
 190:	21 2d                	and    WORD PTR [di],bp
 192:	3a 00                	cmp    al,BYTE PTR [bx+si]
 194:	df 40 50             	fild   WORD PTR [bx+si+0x50]
 197:	10 9a 38 0c          	adc    BYTE PTR [bp+si+0xc38],bl
 19b:	00 9e 01 06          	add    BYTE PTR [bp+0x601],bl
 19f:	00 45 72             	add    BYTE PTR [di+0x72],al
 1a2:	72 6f                	jb     0x213
 1a4:	72 21                	jb     0x1c7
 1a6:	00 00                	add    BYTE PTR [bx+si],al
 1a8:	f4                   	hlt
 1a9:	52                   	push   dx
 1aa:	1f                   	pop    ds
 1ab:	49                   	dec    cx
 1ac:	41                   	inc    cx
 1ad:	1f                   	pop    ds
 1ae:	5e                   	pop    si
 1af:	03 35                	add    si,WORD PTR [di]
 1b1:	49                   	dec    cx
 1b2:	ec                   	in     al,dx
 1b3:	35 35 49             	xor    ax,0x4935
 1b6:	b1 67                	mov    cl,0x67
 1b8:	a7                   	cmps   WORD PTR ds:[si],WORD PTR es:[di]
 1b9:	4a                   	dec    dx
 1ba:	40                   	inc    ax
 1bb:	00 c3                	add    bl,al
 1bd:	4f                   	dec    di
 1be:	67 37                	addr32 aaa
 1c0:	19 68 fe             	sbb    WORD PTR [bx+si-0x2],bp
 1c3:	ff 61 4b             	jmp    WORD PTR [bx+di+0x4b]
 1c6:	78 00                	js     0x1c8
 1c8:	02 00                	add    al,BYTE PTR [bx+si]
 1ca:	58                   	pop    ax
 1cb:	4b                   	dec    bx
 1cc:	0f 00 00             	sldt   WORD PTR [bx+si]
 1cf:	00 fc                	add    ah,bh
 1d1:	4f                   	dec    di
 1d2:	01 00                	add    WORD PTR [bx+si],ax
 1d4:	6a 37                	push   0x37
 1d6:	35 49 a7             	xor    ax,0xa749
 1d9:	4a                   	dec    dx
 1da:	40                   	inc    ax
 1db:	00 c3                	add    bl,al
 1dd:	4f                   	dec    di
 1de:	9a 38 20 00 e4       	call   0xe400:0x2038
 1e3:	01 1b                	add    WORD PTR [bp+di],bx
 1e5:	00 50 72             	add    BYTE PTR [bx+si+0x72],dl
 1e8:	69 6e 63 65 73       	imul   bp,WORD PTR [bp+0x63],0x7365
 1ed:	73 20                	jae    0x20f
 1ef:	4d                   	dec    bp
 1f0:	61                   	popa
 1f1:	6b 65 72 20          	imul   sp,WORD PTR [di+0x72],0x20
 1f5:	32 20                	xor    ah,BYTE PTR [bx+si]
 1f7:	46                   	inc    si
 1f8:	6f                   	outs   dx,WORD PTR ds:[si]
 1f9:	72 20                	jb     0x21b
 1fb:	4d                   	dec    bp
 1fc:	53                   	push   bx
 1fd:	2f                   	das
 1fe:	44                   	inc    sp
 1ff:	4f                   	dec    di
 200:	53                   	push   bx
 201:	00 63 6a             	add    BYTE PTR [bp+di+0x6a],ah
 204:	01 00                	add    WORD PTR [bx+si],ax
 206:	9a 38 10 00 0c       	call   0xc00:0x1038
 20b:	02 0a                	add    cl,BYTE PTR [bp+si]
 20d:	00 50 6d             	add    BYTE PTR [bx+si+0x6d],dl
 210:	32 44 4f             	xor    al,BYTE PTR [si+0x4f]
 213:	53                   	push   bx
 214:	2e 47                	cs inc di
 216:	52                   	push   dx
 217:	50                   	push   ax
 218:	00 00                	add    BYTE PTR [bx+si],al
 21a:	63 6a 00             	arpl   WORD PTR [bp+si+0x0],bp
 21d:	00 dd                	add    ch,bl
 21f:	62 03                	bound  ax,DWORD PTR [bp+di]
 221:	00 48 06             	add    BYTE PTR [bx+si+0x6],cl
 224:	72 6a                	jb     0x290
 226:	02 00                	add    al,BYTE PTR [bx+si]
 228:	00 00                	add    BYTE PTR [bx+si],al
 22a:	fc                   	cld
 22b:	4f                   	dec    di
 22c:	01 00                	add    WORD PTR [bx+si],ax
 22e:	35 49 a7             	xor    ax,0xa749
 231:	4a                   	dec    dx
 232:	40                   	inc    ax
 233:	00 c3                	add    bl,al
 235:	4f                   	dec    di
 236:	9d                   	popf
 237:	2a 2e 00 9a          	sub    ch,BYTE PTR ds:0x9a00
 23b:	38 06 00 40          	cmp    BYTE PTR ds:0x4000,al
 23f:	02 01                	add    al,BYTE PTR [bx+di]
 241:	00 5c 00             	add    BYTE PTR [si+0x0],bl
 244:	47                   	inc    di
 245:	3d 9a 38             	cmp    ax,0x389a
 248:	0c 00                	or     al,0x0
 24a:	4c                   	dec    sp
 24b:	02 07                	add    al,BYTE PTR [bx]
 24d:	00 50 4d             	add    BYTE PTR [bx+si+0x4d],dl
 250:	32 2e 45 58          	xor    ch,BYTE PTR ds:0x5845
 254:	45                   	inc    bp
 255:	00 47 3d             	add    BYTE PTR [bx+0x3d],al
 258:	63 6a 02             	arpl   WORD PTR [bp+si+0x2],bp
 25b:	00 9a 38 16          	add    BYTE PTR [bp+si+0x1638],bl
 25f:	00 62 02             	add    BYTE PTR [bp+si+0x2],ah
 262:	10 00                	adc    BYTE PTR [bx+si],al
 264:	50                   	push   ax
 265:	72 69                	jb     0x2d0
 267:	6e                   	outs   dx,BYTE PTR ds:[si]
 268:	63 65 73             	arpl   WORD PTR [di+0x73],sp
 26b:	73 20                	jae    0x28d
 26d:	4d                   	dec    bp
 26e:	61                   	popa
 26f:	6b 65 72 20          	imul   sp,WORD PTR [di+0x72],0x20
 273:	32 00                	xor    al,BYTE PTR [bx+si]
 275:	00 63 6a             	add    BYTE PTR [bp+di+0x6a],ah
 278:	01 00                	add    WORD PTR [bx+si],ax
 27a:	9d                   	popf
 27b:	2a 2e 00 9a          	sub    ch,BYTE PTR ds:0x9a00
 27f:	38 06 00 84          	cmp    BYTE PTR ds:0x8400,al
 283:	02 01                	add    al,BYTE PTR [bx+di]
 285:	00 5c 00             	add    BYTE PTR [si+0x0],bl
 288:	47                   	inc    di
 289:	3d 9a 38             	cmp    ax,0x389a
 28c:	0c 00                	or     al,0x0
 28e:	90                   	nop
 28f:	02 07                	add    al,BYTE PTR [bx]
 291:	00 50 4d             	add    BYTE PTR [bx+si+0x4d],dl
 294:	32 2e 49 43          	xor    ch,BYTE PTR ds:0x4349
 298:	4f                   	dec    di
 299:	00 47 3d             	add    BYTE PTR [bx+0x3d],al
 29c:	63 6a 00             	arpl   WORD PTR [bp+si+0x0],bp
 29f:	00 dd                	add    ch,bl
 2a1:	62 04                	bound  ax,DWORD PTR [si]
 2a3:	00 80 06 72          	add    BYTE PTR [bx+si+0x7206],al
 2a7:	6a 03                	push   0x3
 2a9:	00 00                	add    BYTE PTR [bx+si],al
 2ab:	00 fc                	add    ah,bh
 2ad:	4f                   	dec    di
 2ae:	01 00                	add    WORD PTR [bx+si],ax
 2b0:	35 49 a7             	xor    ax,0xa749
 2b3:	4a                   	dec    dx
 2b4:	40                   	inc    ax
 2b5:	00 c3                	add    bl,al
 2b7:	4f                   	dec    di
 2b8:	9d                   	popf
 2b9:	2a 2e 00 9a          	sub    ch,BYTE PTR ds:0x9a00
 2bd:	38 06 00 c2          	cmp    BYTE PTR ds:0xc200,al
 2c1:	02 01                	add    al,BYTE PTR [bx+di]
 2c3:	00 5c 00             	add    BYTE PTR [si+0x0],bl
 2c6:	47                   	inc    di
 2c7:	3d 9a 38             	cmp    ax,0x389a
 2ca:	12 00                	adc    al,BYTE PTR [bx+si]
 2cc:	ce                   	into
 2cd:	02 0d                	add    cl,BYTE PTR [di]
 2cf:	00 50 4d             	add    BYTE PTR [bx+si+0x4d],dl
 2d2:	32 57 49             	xor    dl,BYTE PTR [bx+0x49]
 2d5:	4e                   	dec    si
 2d6:	53                   	push   bx
 2d7:	54                   	push   sp
 2d8:	2e 45                	cs inc bp
 2da:	58                   	pop    ax
 2db:	45                   	inc    bp
 2dc:	20 00                	and    BYTE PTR [bx+si],al
 2de:	47                   	inc    di
 2df:	3d 63 6a             	cmp    ax,0x6a63
 2e2:	02 00                	add    al,BYTE PTR [bx+si]
 2e4:	9a 38 18 00 ea       	call   0xea00:0x1838
 2e9:	02 12                	add    dl,BYTE PTR [bp+si]
 2eb:	00 50 4d             	add    BYTE PTR [bx+si+0x4d],dl
 2ee:	32 20                	xor    ah,BYTE PTR [bx+si]
 2f0:	43                   	inc    bx
 2f1:	44                   	inc    sp
 2f2:	2d 52 4f             	sub    ax,0x4f52
 2f5:	4d                   	dec    bp
 2f6:	20 49 6e             	and    BYTE PTR [bx+di+0x6e],cl
 2f9:	73 74                	jae    0x36f
 2fb:	61                   	popa
 2fc:	6c                   	ins    BYTE PTR es:[di],dx
 2fd:	6c                   	ins    BYTE PTR es:[di],dx
 2fe:	00 00                	add    BYTE PTR [bx+si],al
 300:	63 6a 01             	arpl   WORD PTR [bp+si+0x1],bp
 303:	00 9d 2a 2e          	add    BYTE PTR [di+0x2e2a],bl
 307:	00 9a 38 06          	add    BYTE PTR [bp+si+0x638],bl
 30b:	00 0e 03 01          	add    BYTE PTR ds:0x103,cl
 30f:	00 5c 00             	add    BYTE PTR [si+0x0],bl
 312:	47                   	inc    di
 313:	3d 9a 38             	cmp    ax,0x389a
 316:	12 00                	adc    al,BYTE PTR [bx+si]
 318:	1a 03                	sbb    al,BYTE PTR [bp+di]
 31a:	0c 00                	or     al,0x0
 31c:	50                   	push   ax
 31d:	4d                   	dec    bp
 31e:	32 49 4e             	xor    cl,BYTE PTR [bx+di+0x4e]
 321:	53                   	push   bx
 322:	57                   	push   di
 323:	44                   	inc    sp
 324:	2e 49                	cs dec cx
 326:	43                   	inc    bx
 327:	4f                   	dec    di
 328:	00 00                	add    BYTE PTR [bx+si],al
 32a:	47                   	inc    di
 32b:	3d 63 6a             	cmp    ax,0x6a63
 32e:	00 00                	add    BYTE PTR [bx+si],al
 330:	dd 62 04             	frstor [bp+si+0x4]
 333:	00 80 06 72          	add    BYTE PTR [bx+si+0x7206],al
 337:	6a 03                	push   0x3
 339:	00 00                	add    BYTE PTR [bx+si],al
 33b:	00 fc                	add    ah,bh
 33d:	4f                   	dec    di
 33e:	01 00                	add    WORD PTR [bx+si],ax
 340:	35 49 b1             	xor    ax,0xb149
 343:	67 a7                	cmps   WORD PTR ds:[esi],WORD PTR es:[edi]
 345:	4a                   	dec    dx
 346:	40                   	inc    ax
 347:	00 c3                	add    bl,al
 349:	4f                   	dec    di
 34a:	67 37                	addr32 aaa
 34c:	61                   	popa
 34d:	4b                   	dec    bx
 34e:	88 00                	mov    BYTE PTR [bx+si],al
 350:	00 00                	add    BYTE PTR [bx+si],al
 352:	58                   	pop    ax
 353:	4b                   	dec    bx
 354:	13 00                	adc    ax,WORD PTR [bx+si]
 356:	00 00                	add    BYTE PTR [bx+si],al
 358:	fc                   	cld
 359:	4f                   	dec    di
 35a:	01 00                	add    WORD PTR [bx+si],ax
 35c:	6a 37                	push   0x37
 35e:	65 49                	gs dec cx
 360:	ff                   	(bad)
 361:	ff                   	(bad)
 362:	ff                   	(bad)
 363:	ff 4b 49             	dec    WORD PTR [bp+di+0x49]
 366:	d9 65 4b             	fldenv [di+0x4b]
 369:	49                   	dec    cx
 36a:	5e                   	pop    si
 36b:	0e                   	push   cs
 36c:	5b                   	pop    bx
 36d:	0e                   	push   cs
 36e:	35 49 6e             	xor    ax,0x6e49
 371:	4a                   	dec    dx
 372:	44                   	inc    sp
 373:	00 09                	add    BYTE PTR [bx+di],cl
 375:	4c                   	dec    sp
 376:	0c c0                	or     al,0xc0
 378:	6e                   	outs   dx,BYTE PTR ds:[si]
 379:	4a                   	dec    dx
 37a:	1c 00                	sbb    al,0x0
 37c:	72 4c                	jb     0x3ca
 37e:	0c c0                	or     al,0xc0
 380:	35 49 6e             	xor    ax,0x6e49
 383:	4a                   	dec    dx
 384:	1c 00                	sbb    al,0x0
 386:	09 4c 0c             	or     WORD PTR [si+0xc],cx
 389:	c0 6e 4a 22          	shr    BYTE PTR [bp+0x4a],0x22
 38d:	00 72 4c             	add    BYTE PTR [bp+si+0x4c],dh
 390:	0b c0                	or     ax,ax
 392:	4b                   	dec    bx
 393:	49                   	dec    cx
 394:	d9 65 5e             	fldenv [di+0x5e]
 397:	0e                   	push   cs
 398:	5b                   	pop    bx
 399:	0e                   	push   cs
 39a:	35 49 9d             	xor    ax,0x9d49
 39d:	2a 2c                	sub    ch,BYTE PTR [si]
 39f:	00 c3                	add    bl,al
 3a1:	11 6e 4a             	adc    WORD PTR [bp+0x4a],bp
 3a4:	28 00                	sub    BYTE PTR [bx+si],al
 3a6:	72 4c                	jb     0x3f4
 3a8:	0c c0                	or     al,0xc0
 3aa:	35 49 9d             	xor    ax,0x9d49
 3ad:	2a 2e 00 c3          	sub    ch,BYTE PTR ds:0xc300
 3b1:	11 6e 4a             	adc    WORD PTR [bp+0x4a],bp
 3b4:	1c 00                	sbb    al,0x0
 3b6:	72 4c                	jb     0x404
 3b8:	0c c0                	or     al,0xc0
 3ba:	35 49 9d             	xor    ax,0x9d49
 3bd:	2a 2e 00 c3          	sub    ch,BYTE PTR ds:0xc300
 3c1:	11 6e 4a             	adc    WORD PTR [bp+0x4a],bp
 3c4:	44                   	inc    sp
 3c5:	00 72 4c             	add    BYTE PTR [bp+si+0x4c],dh
 3c8:	0c c0                	or     al,0xc0
 3ca:	35 49 6e             	xor    ax,0x6e49
 3cd:	4a                   	dec    dx
 3ce:	1c 00                	sbb    al,0x0
 3d0:	09 4c 0c             	or     WORD PTR [si+0xc],cx
 3d3:	c0 6e 4a 22          	shr    BYTE PTR [bp+0x4a],0x22
 3d7:	00 72 4c             	add    BYTE PTR [bp+si+0x4c],dh
 3da:	0b c0                	or     ax,ax
 3dc:	4b                   	dec    bx
 3dd:	49                   	dec    cx
 3de:	d9 65 5e             	fldenv [di+0x5e]
 3e1:	0e                   	push   cs
 3e2:	5b                   	pop    bx
 3e3:	0e                   	push   cs
 3e4:	35 49 b1             	xor    ax,0xb149
 3e7:	67 a7                	cmps   WORD PTR ds:[esi],WORD PTR es:[edi]
 3e9:	4a                   	dec    dx
 3ea:	4a                   	dec    dx
 3eb:	00 c3                	add    bl,al
 3ed:	4f                   	dec    di
 3ee:	67 37                	addr32 aaa
 3f0:	ed                   	in     ax,dx
 3f1:	37                   	aaa
 3f2:	61                   	popa
 3f3:	4b                   	dec    bx
 3f4:	78 00                	js     0x3f6
 3f6:	02 00                	add    al,BYTE PTR [bx+si]
 3f8:	58                   	pop    ax
 3f9:	4b                   	dec    bx
 3fa:	0f 00 01             	sldt   WORD PTR [bx+di]
 3fd:	00 fc                	add    ah,bh
 3ff:	4f                   	dec    di
 400:	01 00                	add    WORD PTR [bx+si],ax
 402:	6a 37                	push   0x37
 404:	4b                   	dec    bx
 405:	49                   	dec    cx
 406:	d9 65 5e             	fldenv [di+0x5e]
 409:	0e                   	push   cs
 40a:	5b                   	pop    bx
 40b:	0e                   	push   cs

; ===== NE CODE SEGMENT 10 =====
; File offset 0x3700; length 0x76; flags 0x1C10; allocation 0x76; segment-relative entry offset 0x10 if this is the entry segment.
Disassembly of section .data:

00000000 <.data>:
   0:	35 49 9a             	xor    ax,0x9a49
   3:	38 08                	cmp    BYTE PTR [bx+si],cl
   5:	00 08                	add    BYTE PTR [bx+si],cl
   7:	00 03                	add    BYTE PTR [bp+di],al
   9:	00 20                	add    BYTE PTR [bx+si],ah
   b:	2d 20 00             	sub    ax,0x20
   e:	c3                   	ret
   f:	11 6e 4a             	adc    WORD PTR [bp+0x4a],bp
  12:	1c 00                	sbb    al,0x0
  14:	72 4c                	jb     0x62
  16:	00 c0                	add    al,al
  18:	35 49 9a             	xor    ax,0x9a49
  1b:	38 06 00 20          	cmp    BYTE PTR ds:0x2000,al
  1f:	00 01                	add    BYTE PTR [bx+di],al
  21:	00 30                	add    BYTE PTR [bx+si],dh
  23:	00 c3                	add    bl,al
  25:	11 6e 4a             	adc    WORD PTR [bp+0x4a],bp
  28:	22 00                	and    al,BYTE PTR [bx+si]
  2a:	72 4c                	jb     0x78
  2c:	00 c0                	add    al,al
  2e:	35 49 9a             	xor    ax,0x9a49
  31:	38 08                	cmp    BYTE PTR [bx+si],cl
  33:	00 36 00 02          	add    BYTE PTR ds:0x200,dh
  37:	00 30                	add    BYTE PTR [bx+si],dh
  39:	25 00 00             	and    ax,0x0
  3c:	c3                   	ret
  3d:	11 6e 4a             	adc    WORD PTR [bp+0x4a],bp
  40:	28 00                	sub    BYTE PTR [bx+si],al
  42:	72 4c                	jb     0x90
  44:	00 c0                	add    al,al
  46:	4b                   	dec    bx
  47:	49                   	dec    cx
  48:	d9 65 5e             	fldenv [di+0x5e]
  4b:	0e                   	push   cs
  4c:	5b                   	pop    bx
  4d:	0e                   	push   cs
  4e:	35 49 b1             	xor    ax,0xb149
  51:	67 a7                	cmps   WORD PTR ds:[esi],WORD PTR es:[edi]
  53:	4a                   	dec    dx
  54:	2e 00 c3             	cs add bl,al
  57:	4f                   	dec    di
  58:	67 37                	addr32 aaa
  5a:	ed                   	in     ax,dx
  5b:	37                   	aaa
  5c:	61                   	popa
  5d:	4b                   	dec    bx
  5e:	78 00                	js     0x60
  60:	02 00                	add    al,BYTE PTR [bx+si]
  62:	58                   	pop    ax
  63:	4b                   	dec    bx
  64:	0f 00 01             	sldt   WORD PTR [bx+di]
  67:	00 fc                	add    ah,bh
  69:	4f                   	dec    di
  6a:	01 00                	add    WORD PTR [bx+si],ax
  6c:	6a 37                	push   0x37
  6e:	4b                   	dec    bx
  6f:	49                   	dec    cx
  70:	d9 65 5e             	fldenv [di+0x5e]
  73:	0e                   	push   cs
  74:	5b                   	pop    bx
  75:	0e                   	push   cs

; ===== NE CODE SEGMENT 11 =====
; File offset 0x3800; length 0xB30; flags 0x1C10; allocation 0xB30; segment-relative entry offset 0x10 if this is the entry segment.
Disassembly of section .data:

00000000 <.data>:
   0:	35 49 6e             	xor    ax,0x6e49
   3:	4a                   	dec    dx
   4:	1c 00                	sbb    al,0x0
   6:	09 4c 0c             	or     WORD PTR [si+0xc],cx
   9:	c0 6e 4a 22          	shr    BYTE PTR [bp+0x4a],0x22
   d:	00 72 4c             	add    BYTE PTR [bp+si+0x4c],dh
  10:	0b c0                	or     ax,ax
  12:	4b                   	dec    bx
  13:	49                   	dec    cx
  14:	d9 65 5e             	fldenv [di+0x5e]
  17:	0e                   	push   cs
  18:	5b                   	pop    bx
  19:	0e                   	push   cs
  1a:	35 49 b6             	xor    ax,0xb649
  1d:	7e fe                	jle    0x1d
  1f:	ff 35                	push   WORD PTR [di]
  21:	49                   	dec    cx
  22:	6e                   	outs   dx,BYTE PTR ds:[si]
  23:	4a                   	dec    dx
  24:	22 00                	and    al,BYTE PTR [bx+si]
  26:	09 4c 0b             	or     WORD PTR [si+0xb],cx
  29:	c0 a3 10 f8 2d       	shl    BYTE PTR [bp+di-0x7f0],0x2d
  2e:	26 00 35             	add    BYTE PTR es:[di],dh
  31:	49                   	dec    cx
  32:	6e                   	outs   dx,BYTE PTR ds:[si]
  33:	4a                   	dec    dx
  34:	2a 00                	sub    al,BYTE PTR [bx+si]
  36:	09 4c 0c             	or     WORD PTR [si+0xc],cx
  39:	c0 a3 10 ed 37       	shl    BYTE PTR [bp+di-0x12f0],0x37
  3e:	7b 0e                	jnp    0x4e
  40:	f8                   	clc
  41:	37                   	aaa
  42:	7b 0e                	jnp    0x52
  44:	bc 75 9a             	mov    sp,0x9a75
  47:	2f                   	das
  48:	2e 00 35             	add    BYTE PTR cs:[di],dh
  4b:	49                   	dec    cx
  4c:	9d                   	popf
  4d:	2a 26 00 01          	sub    ah,BYTE PTR ds:0x100
  51:	54                   	push   sp
  52:	35 49 e5             	xor    ax,0xe549
  55:	37                   	aaa
  56:	d7                   	xlat   BYTE PTR ds:[bx]
  57:	19 35                	sbb    WORD PTR [di],si
  59:	49                   	dec    cx
  5a:	9d                   	popf
  5b:	2a 26 00 81          	sub    ah,BYTE PTR ds:0x8100
  5f:	53                   	push   bx
  60:	35 49 9d             	xor    ax,0x9d49
  63:	2a 26 00 fe          	sub    ah,BYTE PTR ds:0xfe00
  67:	37                   	aaa
  68:	7b 0e                	jnp    0x78
  6a:	b4 75                	mov    ah,0x75
  6c:	7b 53                	jnp    0xc1
  6e:	35 49 ce             	xor    ax,0xce49
  71:	19 e5                	sbb    bp,sp
  73:	37                   	aaa
  74:	b9 39 ce             	mov    cx,0xce39
  77:	49                   	dec    cx
  78:	00 35                	add    BYTE PTR [di],dh
  7a:	ec                   	in     al,dx
  7b:	00 1f                	add    BYTE PTR [bx],bl
  7d:	49                   	dec    cx
  7e:	9a 38 36 00 84       	call   0x8400:0x3638
  83:	00 30                	add    BYTE PTR [bx+si],dh
  85:	00 41 6e             	add    BYTE PTR [bx+di+0x6e],al
  88:	20 65 72             	and    BYTE PTR [di+0x72],ah
  8b:	72 6f                	jb     0xfc
  8d:	72 20                	jb     0xaf
  8f:	6f                   	outs   dx,WORD PTR ds:[si]
  90:	63 63 75             	arpl   WORD PTR [bp+di+0x75],sp
  93:	72 72                	jb     0x107
  95:	65 64 20 74 72       	gs and BYTE PTR fs:[si+0x72],dh
  9a:	79 69                	jns    0x105
  9c:	6e                   	outs   dx,BYTE PTR ds:[si]
  9d:	67 20 74 6f 20       	and    BYTE PTR [edi+ebp*2+0x20],dh
  a2:	63 68 61             	arpl   WORD PTR [bx+si+0x61],bp
  a5:	6e                   	outs   dx,BYTE PTR ds:[si]
  a6:	67 65 20 74 6f 20    	and    BYTE PTR gs:[edi+ebp*2+0x20],dh
  ac:	64 69 72 65 63 74    	imul   si,WORD PTR fs:[bp+si+0x65],0x7463
  b2:	6f                   	outs   dx,WORD PTR ds:[si]
  b3:	72 79                	jb     0x12e
  b5:	20 00                	and    BYTE PTR [bx+si],al
  b7:	00 9d 2a 26          	add    BYTE PTR [di+0x262a],bl
  bb:	00 47 3d             	add    BYTE PTR [bx+0x3d],al
  be:	21 2d                	and    WORD PTR [di],bp
  c0:	30 00                	xor    BYTE PTR [bx+si],al
  c2:	21 2d                	and    WORD PTR [di],bp
  c4:	34 00                	xor    al,0x0
  c6:	df 40 21             	fild   WORD PTR [bx+si+0x21]
  c9:	2d 38 00             	sub    ax,0x38
  cc:	df 40 50             	fild   WORD PTR [bx+si+0x50]
  cf:	10 9a 38 0c          	adc    BYTE PTR [bp+si+0xc38],bl
  d3:	00 d6                	add    dh,dl
  d5:	00 06 00 45          	add    BYTE PTR ds:0x4500,al
  d9:	72 72                	jb     0x14d
  db:	6f                   	outs   dx,WORD PTR ds:[si]
  dc:	72 21                	jb     0xff
  de:	00 00                	add    BYTE PTR [bx+si],al
  e0:	f4                   	hlt
  e1:	52                   	push   dx
  e2:	1f                   	pop    ds
  e3:	49                   	dec    cx
  e4:	41                   	inc    cx
  e5:	1f                   	pop    ds
  e6:	88 0a                	mov    BYTE PTR [bp+si],cl
  e8:	35 49 ec             	xor    ax,0xec49
  eb:	35 35 49             	xor    ax,0x4935
  ee:	13 36 b0 0e          	adc    si,WORD PTR ds:0xeb0
  f2:	d4 2f                	aam    0x2f
  f4:	3c 00                	cmp    al,0x0
  f6:	35 49 9a             	xor    ax,0x9a49
  f9:	38 0c                	cmp    BYTE PTR [si],cl
  fb:	00 fe                	add    dh,bh
  fd:	00 07                	add    BYTE PTR [bx],al
  ff:	00 70 6d             	add    BYTE PTR [bx+si+0x6d],dh
 102:	32 2e 62 61          	xor    ch,BYTE PTR ds:0x6162
 106:	74 00                	je     0x108
 108:	21 2d                	and    WORD PTR [di],bp
 10a:	3c 00                	cmp    al,0x0
 10c:	50                   	push   ax
 10d:	10 3b                	adc    BYTE PTR [bp+di],bh
 10f:	37                   	aaa
 110:	02 00                	add    al,BYTE PTR [bx+si]
 112:	35 49 ce             	xor    ax,0xce49
 115:	19 e5                	sbb    bp,sp
 117:	37                   	aaa
 118:	b9 39 ce             	mov    cx,0xce39
 11b:	49                   	dec    cx
 11c:	00 35                	add    BYTE PTR [di],dh
 11e:	8a 01                	mov    al,BYTE PTR [bx+di]
 120:	1f                   	pop    ds
 121:	49                   	dec    cx
 122:	9a 38 36 00 28       	call   0x2800:0x3638
 127:	01 30                	add    WORD PTR [bx+si],si
 129:	00 41 6e             	add    BYTE PTR [bx+di+0x6e],al
 12c:	20 65 72             	and    BYTE PTR [di+0x72],ah
 12f:	72 6f                	jb     0x1a0
 131:	72 20                	jb     0x153
 133:	6f                   	outs   dx,WORD PTR ds:[si]
 134:	63 63 75             	arpl   WORD PTR [bp+di+0x75],sp
 137:	72 72                	jb     0x1ab
 139:	65 64 20 74 72       	gs and BYTE PTR fs:[si+0x72],dh
 13e:	79 69                	jns    0x1a9
 140:	6e                   	outs   dx,BYTE PTR ds:[si]
 141:	67 20 74 6f 20       	and    BYTE PTR [edi+ebp*2+0x20],dh
 146:	63 72 65             	arpl   WORD PTR [bp+si+0x65],si
 149:	61                   	popa
 14a:	74 65                	je     0x1b1
 14c:	20 66 69             	and    BYTE PTR [bp+0x69],ah
 14f:	6c                   	ins    BYTE PTR es:[di],dx
 150:	65 20 70 6d          	and    BYTE PTR gs:[bx+si+0x6d],dh
 154:	32 2e 62 61          	xor    ch,BYTE PTR ds:0x6162
 158:	74 2e                	je     0x188
 15a:	00 00                	add    BYTE PTR [bx+si],al
 15c:	21 2d                	and    WORD PTR [di],bp
 15e:	30 00                	xor    BYTE PTR [bx+si],al
 160:	21 2d                	and    WORD PTR [di],bp
 162:	34 00                	xor    al,0x0
 164:	df 40 21             	fild   WORD PTR [bx+si+0x21]
 167:	2d 38 00             	sub    ax,0x38
 16a:	df 40 50             	fild   WORD PTR [bx+si+0x50]
 16d:	10 9a 38 0c          	adc    BYTE PTR [bp+si+0xc38],bl
 171:	00 74 01             	add    BYTE PTR [si+0x1],dh
 174:	06                   	push   es
 175:	00 45 72             	add    BYTE PTR [di+0x72],al
 178:	72 6f                	jb     0x1e9
 17a:	72 21                	jb     0x19d
 17c:	00 00                	add    BYTE PTR [bx+si],al
 17e:	f4                   	hlt
 17f:	52                   	push   dx
 180:	1f                   	pop    ds
 181:	49                   	dec    cx
 182:	41                   	inc    cx
 183:	1f                   	pop    ds
 184:	88 0a                	mov    BYTE PTR [bp+si],cl
 186:	35 49 ec             	xor    ax,0xec49
 189:	35 35 49             	xor    ax,0x4935
 18c:	21 2d                	and    WORD PTR [di],bp
 18e:	3c 00                	cmp    al,0x0
 190:	50                   	push   ax
 191:	10 6d 37             	adc    BYTE PTR [di+0x37],ch
 194:	5b                   	pop    bx
 195:	37                   	aaa
 196:	24 21                	and    al,0x21
 198:	6a 37                	push   0x37
 19a:	34 32                	xor    al,0x32
 19c:	2e 00 04             	add    BYTE PTR cs:[si],al
 19f:	61                   	popa
 1a0:	9a 38 0e 00 a6       	call   0xa600:0xe38
 1a5:	01 09                	add    WORD PTR [bx+di],cx
 1a7:	00 5c 70             	add    BYTE PTR [si+0x70],bl
 1aa:	6d                   	ins    WORD PTR es:[di],dx
 1ab:	32 2e 65 78          	xor    ch,BYTE PTR ds:0x7865
 1af:	65 20 00             	and    BYTE PTR gs:[bx+si],al
 1b2:	04 61                	add    al,0x61
 1b4:	34 32                	xor    al,0x32
 1b6:	2e 00 04             	add    BYTE PTR cs:[si],al
 1b9:	61                   	popa
 1ba:	9a 38 08 00 c0       	call   0xc000:0x838
 1bf:	01 02                	add    WORD PTR [bp+si],ax
 1c1:	00 5c 20             	add    BYTE PTR [si+0x20],bl
 1c4:	00 00                	add    BYTE PTR [bx+si],al
 1c6:	04 61                	add    al,0x61
 1c8:	9d                   	popf
 1c9:	2a 26 00 32          	sub    ah,BYTE PTR ds:0x3200
 1cd:	61                   	popa
 1ce:	35 49 ce             	xor    ax,0xce49
 1d1:	19 e5                	sbb    bp,sp
 1d3:	37                   	aaa
 1d4:	b9 39 ce             	mov    cx,0xce39
 1d7:	49                   	dec    cx
 1d8:	00 35                	add    BYTE PTR [di],dh
 1da:	48                   	dec    ax
 1db:	02 1f                	add    bl,BYTE PTR [bx]
 1dd:	49                   	dec    cx
 1de:	9a 38 38 00 e4       	call   0xe400:0x3838
 1e3:	01 32                	add    WORD PTR [bp+si],si
 1e5:	00 41 6e             	add    BYTE PTR [bx+di+0x6e],al
 1e8:	20 65 72             	and    BYTE PTR [di+0x72],ah
 1eb:	72 6f                	jb     0x25c
 1ed:	72 20                	jb     0x20f
 1ef:	6f                   	outs   dx,WORD PTR ds:[si]
 1f0:	63 63 75             	arpl   WORD PTR [bp+di+0x75],sp
 1f3:	72 72                	jb     0x267
 1f5:	65 64 20 74 72       	gs and BYTE PTR fs:[si+0x72],dh
 1fa:	79 69                	jns    0x265
 1fc:	6e                   	outs   dx,BYTE PTR ds:[si]
 1fd:	67 20 74 6f 20       	and    BYTE PTR [edi+ebp*2+0x20],dh
 202:	77 72                	ja     0x276
 204:	69 74 65 20 74       	imul   si,WORD PTR [si+0x65],0x7420
 209:	6f                   	outs   dx,WORD PTR ds:[si]
 20a:	20 66 69             	and    BYTE PTR [bp+0x69],ah
 20d:	6c                   	ins    BYTE PTR es:[di],dx
 20e:	65 20 70 6d          	and    BYTE PTR gs:[bx+si+0x6d],dh
 212:	32 2e 62 61          	xor    ch,BYTE PTR ds:0x6162
 216:	74 2e                	je     0x246
 218:	00 00                	add    BYTE PTR [bx+si],al
 21a:	21 2d                	and    WORD PTR [di],bp
 21c:	30 00                	xor    BYTE PTR [bx+si],al
 21e:	21 2d                	and    WORD PTR [di],bp
 220:	34 00                	xor    al,0x0
 222:	df 40 21             	fild   WORD PTR [bx+si+0x21]
 225:	2d 38 00             	sub    ax,0x38
 228:	df 40 50             	fild   WORD PTR [bx+si+0x50]
 22b:	10 9a 38 0c          	adc    BYTE PTR [bp+si+0xc38],bl
 22f:	00 32                	add    BYTE PTR [bp+si],dh
 231:	02 06 00 45          	add    al,BYTE PTR ds:0x4500
 235:	72 72                	jb     0x2a9
 237:	6f                   	outs   dx,WORD PTR ds:[si]
 238:	72 21                	jb     0x25b
 23a:	00 00                	add    BYTE PTR [bx+si],al
 23c:	f4                   	hlt
 23d:	52                   	push   dx
 23e:	1f                   	pop    ds
 23f:	49                   	dec    cx
 240:	41                   	inc    cx
 241:	1f                   	pop    ds
 242:	88 0a                	mov    BYTE PTR [bp+si],cl
 244:	35 49 ec             	xor    ax,0xec49
 247:	35 35 49             	xor    ax,0x4935
 24a:	21 2d                	and    WORD PTR [di],bp
 24c:	3c 00                	cmp    al,0x0
 24e:	50                   	push   ax
 24f:	10 6d 37             	adc    BYTE PTR [di+0x37],ch
 252:	31 36 01 00          	xor    WORD PTR ds:0x1,si
 256:	35 49 b1             	xor    ax,0xb149
 259:	67 15 4a 61          	addr32 adc ax,0x614a
 25d:	4b                   	dec    bx
 25e:	7c 00                	jl     0x260
 260:	00 00                	add    BYTE PTR [bx+si],al
 262:	58                   	pop    ax
 263:	4b                   	dec    bx
 264:	10 00                	adc    BYTE PTR [bx+si],al
 266:	00 00                	add    BYTE PTR [bx+si],al
 268:	6a 37                	push   0x37
 26a:	35 49 b1             	xor    ax,0xb149
 26d:	67 a7                	cmps   WORD PTR ds:[esi],WORD PTR es:[edi]
 26f:	4a                   	dec    dx
 270:	42                   	inc    dx
 271:	00 c3                	add    bl,al
 273:	4f                   	dec    di
 274:	67 37                	addr32 aaa
 276:	19 68 fe             	sbb    WORD PTR [bx+si-0x2],bp
 279:	ff 61 4b             	jmp    WORD PTR [bx+di+0x4b]
 27c:	78 00                	js     0x27e
 27e:	02 00                	add    al,BYTE PTR [bx+si]
 280:	58                   	pop    ax
 281:	4b                   	dec    bx
 282:	0f 00 00             	sldt   WORD PTR [bx+si]
 285:	00 fc                	add    ah,bh
 287:	4f                   	dec    di
 288:	01 00                	add    WORD PTR [bx+si],ax
 28a:	6a 37                	push   0x37
 28c:	35 49 b1             	xor    ax,0xb149
 28f:	67 a7                	cmps   WORD PTR ds:[esi],WORD PTR es:[edi]
 291:	4a                   	dec    dx
 292:	42                   	inc    dx
 293:	00 c3                	add    bl,al
 295:	4f                   	dec    di
 296:	67 37                	addr32 aaa
 298:	61                   	popa
 299:	4b                   	dec    bx
 29a:	4c                   	dec    sp
 29b:	00 00                	add    BYTE PTR [bx+si],al
 29d:	00 58 4b             	add    BYTE PTR [bx+si+0x4b],bl
 2a0:	04 00                	add    al,0x0
 2a2:	00 00                	add    BYTE PTR [bx+si],al
 2a4:	fc                   	cld
 2a5:	4f                   	dec    di
 2a6:	01 00                	add    WORD PTR [bx+si],ax
 2a8:	6a 37                	push   0x37
 2aa:	35 49 ed             	xor    ax,0xed49
 2ad:	37                   	aaa
 2ae:	b0 0e                	mov    al,0xe
 2b0:	a7                   	cmps   WORD PTR ds:[si],WORD PTR es:[di]
 2b1:	4a                   	dec    dx
 2b2:	42                   	inc    dx
 2b3:	00 72 4c             	add    BYTE PTR [bp+si+0x4c],dh
 2b6:	10 80 35 49          	adc    BYTE PTR [bx+si+0x4935],al
 2ba:	9a 38 0c 00 c0       	call   0xc000:0xc38
 2bf:	02 07                	add    al,BYTE PTR [bx]
 2c1:	00 50 4d             	add    BYTE PTR [bx+si+0x4d],dl
 2c4:	32 2e 49 43          	xor    ch,BYTE PTR ds:0x4349
 2c8:	4f                   	dec    di
 2c9:	00 c3                	add    bl,al
 2cb:	11 a7 4a 42          	adc    WORD PTR [bx+0x424a],sp
 2cf:	00 63 4a             	add    BYTE PTR [bp+di+0x4a],ah
 2d2:	05 80 72             	add    ax,0x7280
 2d5:	4c                   	dec    sp
 2d6:	00 c0                	add    al,al
 2d8:	35 49 34             	xor    ax,0x3449
 2db:	32 2e 00 9a          	xor    ch,BYTE PTR ds:0x9a00
 2df:	38 0e 00 e4          	cmp    BYTE PTR ds:0xe400,cl
 2e3:	02 08                	add    cl,BYTE PTR [bx+si]
 2e5:	00 5c 50             	add    BYTE PTR [si+0x50],bl
 2e8:	4d                   	dec    bp
 2e9:	32 2e 49 43          	xor    ch,BYTE PTR ds:0x4349
 2ed:	4f                   	dec    di
 2ee:	00 00                	add    BYTE PTR [bx+si],al
 2f0:	47                   	inc    di
 2f1:	3d e3 53             	cmp    ax,0x53e3
 2f4:	10 76 c3             	adc    BYTE PTR [bp-0x3d],dh
 2f7:	11 a7 4a 42          	adc    WORD PTR [bx+0x424a],sp
 2fb:	00 63 4a             	add    BYTE PTR [bp+di+0x4a],ah
 2fe:	07                   	pop    es
 2ff:	80 72 4c 00          	xor    BYTE PTR [bp+si+0x4c],0x0
 303:	c0 35 49             	shl    BYTE PTR [di],0x49
 306:	ed                   	in     ax,dx
 307:	37                   	aaa
 308:	b0 0e                	mov    al,0xe
 30a:	a7                   	cmps   WORD PTR ds:[si],WORD PTR es:[di]
 30b:	4a                   	dec    dx
 30c:	42                   	inc    dx
 30d:	00 63 4a             	add    BYTE PTR [bp+di+0x4a],ah
 310:	0f 80 72 4c          	jo     0x4f86
 314:	06                   	push   es
 315:	c0 35 49             	shl    BYTE PTR [di],0x49
 318:	b1 67                	mov    cl,0x67
 31a:	a7                   	cmps   WORD PTR ds:[si],WORD PTR es:[di]
 31b:	4a                   	dec    dx
 31c:	42                   	inc    dx
 31d:	00 63 4a             	add    BYTE PTR [bp+di+0x4a],ah
 320:	05 80 c3             	add    ax,0xc380
 323:	4f                   	dec    di
 324:	67 37                	addr32 aaa
 326:	61                   	popa
 327:	4b                   	dec    bx
 328:	4c                   	dec    sp
 329:	00 00                	add    BYTE PTR [bx+si],al
 32b:	00 58 4b             	add    BYTE PTR [bx+si+0x4b],bl
 32e:	04 00                	add    al,0x0
 330:	00 00                	add    BYTE PTR [bx+si],al
 332:	fc                   	cld
 333:	4f                   	dec    di
 334:	01 00                	add    WORD PTR [bx+si],ax
 336:	6a 37                	push   0x37
 338:	35 49 b1             	xor    ax,0xb149
 33b:	67 a7                	cmps   WORD PTR ds:[esi],WORD PTR es:[edi]
 33d:	4a                   	dec    dx
 33e:	42                   	inc    dx
 33f:	00 63 4a             	add    BYTE PTR [bp+di+0x4a],ah
 342:	07                   	pop    es
 343:	80 c3 4f             	add    bl,0x4f
 346:	67 37                	addr32 aaa
 348:	61                   	popa
 349:	4b                   	dec    bx
 34a:	4c                   	dec    sp
 34b:	00 00                	add    BYTE PTR [bx+si],al
 34d:	00 58 4b             	add    BYTE PTR [bx+si+0x4b],bl
 350:	04 00                	add    al,0x0
 352:	00 00                	add    BYTE PTR [bx+si],al
 354:	fc                   	cld
 355:	4f                   	dec    di
 356:	01 00                	add    WORD PTR [bx+si],ax
 358:	6a 37                	push   0x37
 35a:	35 49 b1             	xor    ax,0xb149
 35d:	67 a7                	cmps   WORD PTR ds:[esi],WORD PTR es:[edi]
 35f:	4a                   	dec    dx
 360:	42                   	inc    dx
 361:	00 63 4a             	add    BYTE PTR [bp+di+0x4a],ah
 364:	0f 80 c3 4f          	jo     0x532b
 368:	67 37                	addr32 aaa
 36a:	61                   	popa
 36b:	4b                   	dec    bx
 36c:	4c                   	dec    sp
 36d:	00 00                	add    BYTE PTR [bx+si],al
 36f:	00 58 4b             	add    BYTE PTR [bx+si+0x4b],bl
 372:	04 00                	add    al,0x0
 374:	00 00                	add    BYTE PTR [bx+si],al
 376:	fc                   	cld
 377:	4f                   	dec    di
 378:	01 00                	add    WORD PTR [bx+si],ax
 37a:	6a 37                	push   0x37
 37c:	35 49 b1             	xor    ax,0xb149
 37f:	67 a7                	cmps   WORD PTR ds:[esi],WORD PTR es:[edi]
 381:	4a                   	dec    dx
 382:	42                   	inc    dx
 383:	00 63 4a             	add    BYTE PTR [bp+di+0x4a],ah
 386:	10 80 c3 4f          	adc    BYTE PTR [bx+si+0x4fc3],al
 38a:	67 37                	addr32 aaa
 38c:	61                   	popa
 38d:	4b                   	dec    bx
 38e:	4c                   	dec    sp
 38f:	00 00                	add    BYTE PTR [bx+si],al
 391:	00 58 4b             	add    BYTE PTR [bx+si+0x4b],bl
 394:	04 00                	add    al,0x0
 396:	00 00                	add    BYTE PTR [bx+si],al
 398:	fc                   	cld
 399:	4f                   	dec    di
 39a:	01 00                	add    WORD PTR [bx+si],ax
 39c:	6a 37                	push   0x37
 39e:	35 49 34             	xor    ax,0x3449
 3a1:	32 2e 00 9a          	xor    ch,BYTE PTR ds:0x9a00
 3a5:	38 0e 00 aa          	cmp    BYTE PTR ds:0xaa00,cl
 3a9:	03 08                	add    cx,WORD PTR [bx+si]
 3ab:	00 5c 50             	add    BYTE PTR [si+0x50],bl
 3ae:	4d                   	dec    bp
 3af:	32 2e 49 43          	xor    ch,BYTE PTR ds:0x4349
 3b3:	4f                   	dec    di
 3b4:	00 00                	add    BYTE PTR [bx+si],al
 3b6:	47                   	inc    di
 3b7:	3d 9d 2a             	cmp    ax,0x2a9d
 3ba:	26 00 9a 38 0e       	add    BYTE PTR es:[bp+si+0xe38],bl
 3bf:	00 c2                	add    dl,al
 3c1:	03 08                	add    cx,WORD PTR [bx+si]
 3c3:	00 5c 50             	add    BYTE PTR [si+0x50],bl
 3c6:	4d                   	dec    bp
 3c7:	32 2e 49 43          	xor    ch,BYTE PTR ds:0x4349
 3cb:	4f                   	dec    di
 3cc:	00 00                	add    BYTE PTR [bx+si],al
 3ce:	47                   	inc    di
 3cf:	3d d7 53             	cmp    ax,0x53d7
 3d2:	35 49 ce             	xor    ax,0xce49
 3d5:	19 e5                	sbb    bp,sp
 3d7:	37                   	aaa
 3d8:	b9 39 ce             	mov    cx,0xce39
 3db:	49                   	dec    cx
 3dc:	00 35                	add    BYTE PTR [di],dh
 3de:	48                   	dec    ax
 3df:	04 1f                	add    al,0x1f
 3e1:	49                   	dec    cx
 3e2:	9a 38 34 00 e8       	call   0xe800:0x3438
 3e7:	03 2e 00 41          	add    bp,WORD PTR ds:0x4100
 3eb:	6e                   	outs   dx,BYTE PTR ds:[si]
 3ec:	20 65 72             	and    BYTE PTR [di+0x72],ah
 3ef:	72 6f                	jb     0x460
 3f1:	72 20                	jb     0x413
 3f3:	6f                   	outs   dx,WORD PTR ds:[si]
 3f4:	63 63 75             	arpl   WORD PTR [bp+di+0x75],sp
 3f7:	72 72                	jb     0x46b
 3f9:	65 64 20 74 72       	gs and BYTE PTR fs:[si+0x72],dh
 3fe:	79 69                	jns    0x469
 400:	6e                   	outs   dx,BYTE PTR ds:[si]
 401:	67 20 74 6f 20       	and    BYTE PTR [edi+ebp*2+0x20],dh
 406:	63 6f 70             	arpl   WORD PTR [bx+0x70],bp
 409:	79 20                	jns    0x42b
 40b:	66 69 6c 65 20 70 6d 	imul   ebp,DWORD PTR [si+0x65],0x326d7020
 412:	32 
 413:	2e 69 63 6f 2e 00    	imul   sp,WORD PTR cs:[bp+di+0x6f],0x2e
 419:	00 21                	add    BYTE PTR [bx+di],ah
 41b:	2d 30 00             	sub    ax,0x30
 41e:	21 2d                	and    WORD PTR [di],bp
 420:	34 00                	xor    al,0x0
 422:	df 40 21             	fild   WORD PTR [bx+si+0x21]
 425:	2d 38 00             	sub    ax,0x38
 428:	df 40 50             	fild   WORD PTR [bx+si+0x50]
 42b:	10 9a 38 0c          	adc    BYTE PTR [bp+si+0xc38],bl
 42f:	00 32                	add    BYTE PTR [bp+si],dh
 431:	04 06                	add    al,0x6
 433:	00 45 72             	add    BYTE PTR [di+0x72],al
 436:	72 6f                	jb     0x4a7
 438:	72 21                	jb     0x45b
 43a:	00 00                	add    BYTE PTR [bx+si],al
 43c:	f4                   	hlt
 43d:	52                   	push   dx
 43e:	1f                   	pop    ds
 43f:	49                   	dec    cx
 440:	41                   	inc    cx
 441:	1f                   	pop    ds
 442:	88 0a                	mov    BYTE PTR [bp+si],cl
 444:	35 49 ec             	xor    ax,0xec49
 447:	35 35 49             	xor    ax,0x4935
 44a:	34 38                	xor    al,0x38
 44c:	21 00                	and    WORD PTR [bx+si],ax
 44e:	b0 0e                	mov    al,0xe
 450:	a7                   	cmps   WORD PTR ds:[si],WORD PTR es:[di]
 451:	4a                   	dec    dx
 452:	42                   	inc    dx
 453:	00 72 4c             	add    BYTE PTR [bp+si+0x4c],dh
 456:	10 80 35 49          	adc    BYTE PTR [bx+si+0x4935],al
 45a:	9a 38 12 00 60       	call   0x6000:0x1238
 45f:	04 0c                	add    al,0xc
 461:	00 50 4d             	add    BYTE PTR [bx+si+0x4d],dl
 464:	32 49 4e             	xor    cl,BYTE PTR [bx+di+0x4e]
 467:	53                   	push   bx
 468:	57                   	push   di
 469:	44                   	inc    sp
 46a:	2e 49                	cs dec cx
 46c:	43                   	inc    bx
 46d:	4f                   	dec    di
 46e:	00 00                	add    BYTE PTR [bx+si],al
 470:	c3                   	ret
 471:	11 a7 4a 42          	adc    WORD PTR [bx+0x424a],sp
 475:	00 63 4a             	add    BYTE PTR [bp+di+0x4a],ah
 478:	05 80 72             	add    ax,0x7280
 47b:	4c                   	dec    sp
 47c:	00 c0                	add    al,al
 47e:	35 49 34             	xor    ax,0x3449
 481:	32 2e 00 9a          	xor    ch,BYTE PTR ds:0x9a00
 485:	38 12                	cmp    BYTE PTR [bp+si],dl
 487:	00 8a 04 0d          	add    BYTE PTR [bp+si+0xd04],cl
 48b:	00 5c 50             	add    BYTE PTR [si+0x50],bl
 48e:	4d                   	dec    bp
 48f:	32 49 4e             	xor    cl,BYTE PTR [bx+di+0x4e]
 492:	53                   	push   bx
 493:	57                   	push   di
 494:	44                   	inc    sp
 495:	2e 49                	cs dec cx
 497:	43                   	inc    bx
 498:	4f                   	dec    di
 499:	00 47 3d             	add    BYTE PTR [bx+0x3d],al
 49c:	e3 53                	jcxz   0x4f1
 49e:	10 76 c3             	adc    BYTE PTR [bp-0x3d],dh
 4a1:	11 a7 4a 42          	adc    WORD PTR [bx+0x424a],sp
 4a5:	00 63 4a             	add    BYTE PTR [bp+di+0x4a],ah
 4a8:	07                   	pop    es
 4a9:	80 72 4c 00          	xor    BYTE PTR [bp+si+0x4c],0x0
 4ad:	c0 35 49             	shl    BYTE PTR [di],0x49
 4b0:	34 38                	xor    al,0x38
 4b2:	ec                   	in     al,dx
 4b3:	13 8b 0e a7          	adc    cx,WORD PTR [bp+di-0x58f2]
 4b7:	37                   	aaa
 4b8:	89 3b                	mov    WORD PTR [bp+di],di
 4ba:	f1                   	int1
 4bb:	10 a7 4a 42          	adc    BYTE PTR [bx+0x424a],ah
 4bf:	00 63 4a             	add    BYTE PTR [bp+di+0x4a],ah
 4c2:	0f 80 72 4c          	jo     0x5138
 4c6:	06                   	push   es
 4c7:	c0 35 49             	shl    BYTE PTR [di],0x49
 4ca:	b1 67                	mov    cl,0x67
 4cc:	a7                   	cmps   WORD PTR ds:[si],WORD PTR es:[di]
 4cd:	4a                   	dec    dx
 4ce:	42                   	inc    dx
 4cf:	00 63 4a             	add    BYTE PTR [bp+di+0x4a],ah
 4d2:	05 80 c3             	add    ax,0xc380
 4d5:	4f                   	dec    di
 4d6:	67 37                	addr32 aaa
 4d8:	61                   	popa
 4d9:	4b                   	dec    bx
 4da:	4c                   	dec    sp
 4db:	00 00                	add    BYTE PTR [bx+si],al
 4dd:	00 58 4b             	add    BYTE PTR [bx+si+0x4b],bl
 4e0:	04 00                	add    al,0x0
 4e2:	00 00                	add    BYTE PTR [bx+si],al
 4e4:	fc                   	cld
 4e5:	4f                   	dec    di
 4e6:	01 00                	add    WORD PTR [bx+si],ax
 4e8:	6a 37                	push   0x37
 4ea:	35 49 b1             	xor    ax,0xb149
 4ed:	67 a7                	cmps   WORD PTR ds:[esi],WORD PTR es:[edi]
 4ef:	4a                   	dec    dx
 4f0:	42                   	inc    dx
 4f1:	00 63 4a             	add    BYTE PTR [bp+di+0x4a],ah
 4f4:	07                   	pop    es
 4f5:	80 c3 4f             	add    bl,0x4f
 4f8:	67 37                	addr32 aaa
 4fa:	61                   	popa
 4fb:	4b                   	dec    bx
 4fc:	4c                   	dec    sp
 4fd:	00 00                	add    BYTE PTR [bx+si],al
 4ff:	00 58 4b             	add    BYTE PTR [bx+si+0x4b],bl
 502:	04 00                	add    al,0x0
 504:	00 00                	add    BYTE PTR [bx+si],al
 506:	fc                   	cld
 507:	4f                   	dec    di
 508:	01 00                	add    WORD PTR [bx+si],ax
 50a:	6a 37                	push   0x37
 50c:	35 49 b1             	xor    ax,0xb149
 50f:	67 a7                	cmps   WORD PTR ds:[esi],WORD PTR es:[edi]
 511:	4a                   	dec    dx
 512:	42                   	inc    dx
 513:	00 63 4a             	add    BYTE PTR [bp+di+0x4a],ah
 516:	0f 80 c3 4f          	jo     0x54dd
 51a:	67 37                	addr32 aaa
 51c:	61                   	popa
 51d:	4b                   	dec    bx
 51e:	4c                   	dec    sp
 51f:	00 00                	add    BYTE PTR [bx+si],al
 521:	00 58 4b             	add    BYTE PTR [bx+si+0x4b],bl
 524:	04 00                	add    al,0x0
 526:	00 00                	add    BYTE PTR [bx+si],al
 528:	fc                   	cld
 529:	4f                   	dec    di
 52a:	01 00                	add    WORD PTR [bx+si],ax
 52c:	6a 37                	push   0x37
 52e:	35 49 b1             	xor    ax,0xb149
 531:	67 a7                	cmps   WORD PTR ds:[esi],WORD PTR es:[edi]
 533:	4a                   	dec    dx
 534:	42                   	inc    dx
 535:	00 63 4a             	add    BYTE PTR [bp+di+0x4a],ah
 538:	10 80 c3 4f          	adc    BYTE PTR [bx+si+0x4fc3],al
 53c:	67 37                	addr32 aaa
 53e:	61                   	popa
 53f:	4b                   	dec    bx
 540:	4c                   	dec    sp
 541:	00 00                	add    BYTE PTR [bx+si],al
 543:	00 58 4b             	add    BYTE PTR [bx+si+0x4b],bl
 546:	04 00                	add    al,0x0
 548:	00 00                	add    BYTE PTR [bx+si],al
 54a:	fc                   	cld
 54b:	4f                   	dec    di
 54c:	01 00                	add    WORD PTR [bx+si],ax
 54e:	6a 37                	push   0x37
 550:	35 49 34             	xor    ax,0x3449
 553:	32 2e 00 9a          	xor    ch,BYTE PTR ds:0x9a00
 557:	38 12                	cmp    BYTE PTR [bp+si],dl
 559:	00 5c 05             	add    BYTE PTR [si+0x5],bl
 55c:	0d 00 5c             	or     ax,0x5c00
 55f:	50                   	push   ax
 560:	4d                   	dec    bp
 561:	32 49 4e             	xor    cl,BYTE PTR [bx+di+0x4e]
 564:	53                   	push   bx
 565:	57                   	push   di
 566:	44                   	inc    sp
 567:	2e 49                	cs dec cx
 569:	43                   	inc    bx
 56a:	4f                   	dec    di
 56b:	00 47 3d             	add    BYTE PTR [bx+0x3d],al
 56e:	9d                   	popf
 56f:	2a 26 00 9a          	sub    ah,BYTE PTR ds:0x9a00
 573:	38 12                	cmp    BYTE PTR [bp+si],dl
 575:	00 78 05             	add    BYTE PTR [bx+si+0x5],bh
 578:	0d 00 5c             	or     ax,0x5c00
 57b:	50                   	push   ax
 57c:	4d                   	dec    bp
 57d:	32 49 4e             	xor    cl,BYTE PTR [bx+di+0x4e]
 580:	53                   	push   bx
 581:	57                   	push   di
 582:	44                   	inc    sp
 583:	2e 49                	cs dec cx
 585:	43                   	inc    bx
 586:	4f                   	dec    di
 587:	00 47 3d             	add    BYTE PTR [bx+0x3d],al
 58a:	d7                   	xlat   BYTE PTR ds:[bx]
 58b:	53                   	push   bx
 58c:	35 49 ce             	xor    ax,0xce49
 58f:	19 e5                	sbb    bp,sp
 591:	37                   	aaa
 592:	b9 39 ce             	mov    cx,0xce39
 595:	49                   	dec    cx
 596:	00 35                	add    BYTE PTR [di],dh
 598:	06                   	push   es
 599:	06                   	push   es
 59a:	1f                   	pop    ds
 59b:	49                   	dec    cx
 59c:	9a 38 38 00 a2       	call   0xa200:0x3838
 5a1:	05 33 00             	add    ax,0x33
 5a4:	41                   	inc    cx
 5a5:	6e                   	outs   dx,BYTE PTR ds:[si]
 5a6:	20 65 72             	and    BYTE PTR [di+0x72],ah
 5a9:	72 6f                	jb     0x61a
 5ab:	72 20                	jb     0x5cd
 5ad:	6f                   	outs   dx,WORD PTR ds:[si]
 5ae:	63 63 75             	arpl   WORD PTR [bp+di+0x75],sp
 5b1:	72 72                	jb     0x625
 5b3:	65 64 20 74 72       	gs and BYTE PTR fs:[si+0x72],dh
 5b8:	79 69                	jns    0x623
 5ba:	6e                   	outs   dx,BYTE PTR ds:[si]
 5bb:	67 20 74 6f 20       	and    BYTE PTR [edi+ebp*2+0x20],dh
 5c0:	63 6f 70             	arpl   WORD PTR [bx+0x70],bp
 5c3:	79 20                	jns    0x5e5
 5c5:	66 69 6c 65 20 70 6d 	imul   ebp,DWORD PTR [si+0x65],0x326d7020
 5cc:	32 
 5cd:	69 6e 73 77 64       	imul   bp,WORD PTR [bp+0x73],0x6477
 5d2:	2e 69 63 6f 2e 00    	imul   sp,WORD PTR cs:[bp+di+0x6f],0x2e
 5d8:	21 2d                	and    WORD PTR [di],bp
 5da:	30 00                	xor    BYTE PTR [bx+si],al
 5dc:	21 2d                	and    WORD PTR [di],bp
 5de:	34 00                	xor    al,0x0
 5e0:	df 40 21             	fild   WORD PTR [bx+si+0x21]
 5e3:	2d 38 00             	sub    ax,0x38
 5e6:	df 40 50             	fild   WORD PTR [bx+si+0x50]
 5e9:	10 9a 38 0c          	adc    BYTE PTR [bp+si+0xc38],bl
 5ed:	00 f0                	add    al,dh
 5ef:	05 06 00             	add    ax,0x6
 5f2:	45                   	inc    bp
 5f3:	72 72                	jb     0x667
 5f5:	6f                   	outs   dx,WORD PTR ds:[si]
 5f6:	72 21                	jb     0x619
 5f8:	00 00                	add    BYTE PTR [bx+si],al
 5fa:	f4                   	hlt
 5fb:	52                   	push   dx
 5fc:	1f                   	pop    ds
 5fd:	49                   	dec    cx
 5fe:	41                   	inc    cx
 5ff:	1f                   	pop    ds
 600:	88 0a                	mov    BYTE PTR [bp+si],cl
 602:	35 49 ec             	xor    ax,0xec49
 605:	35 35 49             	xor    ax,0x4935
 608:	34 38                	xor    al,0x38
 60a:	42                   	inc    dx
 60b:	00 b0 0e a7          	add    BYTE PTR [bx+si-0x58f2],dh
 60f:	4a                   	dec    dx
 610:	42                   	inc    dx
 611:	00 72 4c             	add    BYTE PTR [bp+si+0x4c],dh
 614:	10 80 35 49          	adc    BYTE PTR [bx+si+0x4935],al
 618:	9a 38 12 00 1e       	call   0x1e00:0x1238
 61d:	06                   	push   es
 61e:	0c 00                	or     al,0x0
 620:	50                   	push   ax
 621:	4d                   	dec    bp
 622:	32 57 49             	xor    dl,BYTE PTR [bx+0x49]
 625:	4e                   	dec    si
 626:	53                   	push   bx
 627:	54                   	push   sp
 628:	2e 45                	cs inc bp
 62a:	58                   	pop    ax
 62b:	45                   	inc    bp
 62c:	00 00                	add    BYTE PTR [bx+si],al
 62e:	c3                   	ret
 62f:	11 a7 4a 42          	adc    WORD PTR [bx+0x424a],sp
 633:	00 63 4a             	add    BYTE PTR [bp+di+0x4a],ah
 636:	05 80 72             	add    ax,0x7280
 639:	4c                   	dec    sp
 63a:	00 c0                	add    al,al
 63c:	35 49 34             	xor    ax,0x3449
 63f:	32 2e 00 9a          	xor    ch,BYTE PTR ds:0x9a00
 643:	38 12                	cmp    BYTE PTR [bp+si],dl
 645:	00 48 06             	add    BYTE PTR [bx+si+0x6],cl
 648:	0d 00 5c             	or     ax,0x5c00
 64b:	50                   	push   ax
 64c:	4d                   	dec    bp
 64d:	32 57 49             	xor    dl,BYTE PTR [bx+0x49]
 650:	4e                   	dec    si
 651:	53                   	push   bx
 652:	54                   	push   sp
 653:	2e 45                	cs inc bp
 655:	58                   	pop    ax
 656:	45                   	inc    bp
 657:	00 47 3d             	add    BYTE PTR [bx+0x3d],al
 65a:	e3 53                	jcxz   0x6af
 65c:	10 76 c3             	adc    BYTE PTR [bp-0x3d],dh
 65f:	11 a7 4a 42          	adc    WORD PTR [bx+0x424a],sp
 663:	00 63 4a             	add    BYTE PTR [bp+di+0x4a],ah
 666:	07                   	pop    es
 667:	80 72 4c 00          	xor    BYTE PTR [bp+si+0x4c],0x0
 66b:	c0 35 49             	shl    BYTE PTR [di],0x49
 66e:	34 38                	xor    al,0x38
 670:	ec                   	in     al,dx
 671:	13 f8                	adc    di,ax
 673:	37                   	aaa
 674:	ef                   	out    dx,ax
 675:	38 8b 0e a7          	cmp    BYTE PTR [bp+di-0x58f2],cl
 679:	37                   	aaa
 67a:	89 3b                	mov    WORD PTR [bp+di],di
 67c:	f1                   	int1
 67d:	10 a7 4a 42          	adc    BYTE PTR [bx+0x424a],ah
 681:	00 63 4a             	add    BYTE PTR [bp+di+0x4a],ah
 684:	0f 80 72 4c          	jo     0x52fa
 688:	06                   	push   es
 689:	c0 35 49             	shl    BYTE PTR [di],0x49
 68c:	b1 67                	mov    cl,0x67
 68e:	a7                   	cmps   WORD PTR ds:[si],WORD PTR es:[di]
 68f:	4a                   	dec    dx
 690:	42                   	inc    dx
 691:	00 63 4a             	add    BYTE PTR [bp+di+0x4a],ah
 694:	05 80 c3             	add    ax,0xc380
 697:	4f                   	dec    di
 698:	67 37                	addr32 aaa
 69a:	61                   	popa
 69b:	4b                   	dec    bx
 69c:	4c                   	dec    sp
 69d:	00 00                	add    BYTE PTR [bx+si],al
 69f:	00 58 4b             	add    BYTE PTR [bx+si+0x4b],bl
 6a2:	04 00                	add    al,0x0
 6a4:	00 00                	add    BYTE PTR [bx+si],al
 6a6:	fc                   	cld
 6a7:	4f                   	dec    di
 6a8:	01 00                	add    WORD PTR [bx+si],ax
 6aa:	6a 37                	push   0x37
 6ac:	35 49 b1             	xor    ax,0xb149
 6af:	67 a7                	cmps   WORD PTR ds:[esi],WORD PTR es:[edi]
 6b1:	4a                   	dec    dx
 6b2:	42                   	inc    dx
 6b3:	00 63 4a             	add    BYTE PTR [bp+di+0x4a],ah
 6b6:	07                   	pop    es
 6b7:	80 c3 4f             	add    bl,0x4f
 6ba:	67 37                	addr32 aaa
 6bc:	61                   	popa
 6bd:	4b                   	dec    bx
 6be:	4c                   	dec    sp
 6bf:	00 00                	add    BYTE PTR [bx+si],al
 6c1:	00 58 4b             	add    BYTE PTR [bx+si+0x4b],bl
 6c4:	04 00                	add    al,0x0
 6c6:	00 00                	add    BYTE PTR [bx+si],al
 6c8:	fc                   	cld
 6c9:	4f                   	dec    di
 6ca:	01 00                	add    WORD PTR [bx+si],ax
 6cc:	6a 37                	push   0x37
 6ce:	35 49 b1             	xor    ax,0xb149
 6d1:	67 a7                	cmps   WORD PTR ds:[esi],WORD PTR es:[edi]
 6d3:	4a                   	dec    dx
 6d4:	42                   	inc    dx
 6d5:	00 63 4a             	add    BYTE PTR [bp+di+0x4a],ah
 6d8:	0f 80 c3 4f          	jo     0x569f
 6dc:	67 37                	addr32 aaa
 6de:	61                   	popa
 6df:	4b                   	dec    bx
 6e0:	4c                   	dec    sp
 6e1:	00 00                	add    BYTE PTR [bx+si],al
 6e3:	00 58 4b             	add    BYTE PTR [bx+si+0x4b],bl
 6e6:	04 00                	add    al,0x0
 6e8:	00 00                	add    BYTE PTR [bx+si],al
 6ea:	fc                   	cld
 6eb:	4f                   	dec    di
 6ec:	01 00                	add    WORD PTR [bx+si],ax
 6ee:	6a 37                	push   0x37
 6f0:	35 49 b1             	xor    ax,0xb149
 6f3:	67 a7                	cmps   WORD PTR ds:[esi],WORD PTR es:[edi]
 6f5:	4a                   	dec    dx
 6f6:	42                   	inc    dx
 6f7:	00 63 4a             	add    BYTE PTR [bp+di+0x4a],ah
 6fa:	10 80 c3 4f          	adc    BYTE PTR [bx+si+0x4fc3],al
 6fe:	67 37                	addr32 aaa
 700:	61                   	popa
 701:	4b                   	dec    bx
 702:	4c                   	dec    sp
 703:	00 00                	add    BYTE PTR [bx+si],al
 705:	00 58 4b             	add    BYTE PTR [bx+si+0x4b],bl
 708:	04 00                	add    al,0x0
 70a:	00 00                	add    BYTE PTR [bx+si],al
 70c:	fc                   	cld
 70d:	4f                   	dec    di
 70e:	01 00                	add    WORD PTR [bx+si],ax
 710:	6a 37                	push   0x37
 712:	35 49 34             	xor    ax,0x3449
 715:	32 2e 00 9a          	xor    ch,BYTE PTR ds:0x9a00
 719:	38 12                	cmp    BYTE PTR [bp+si],dl
 71b:	00 1e 07 0d          	add    BYTE PTR ds:0xd07,bl
 71f:	00 5c 50             	add    BYTE PTR [si+0x50],bl
 722:	4d                   	dec    bp
 723:	32 57 49             	xor    dl,BYTE PTR [bx+0x49]
 726:	4e                   	dec    si
 727:	53                   	push   bx
 728:	54                   	push   sp
 729:	2e 45                	cs inc bp
 72b:	58                   	pop    ax
 72c:	45                   	inc    bp
 72d:	00 47 3d             	add    BYTE PTR [bx+0x3d],al
 730:	9d                   	popf
 731:	2a 26 00 9a          	sub    ah,BYTE PTR ds:0x9a00
 735:	38 12                	cmp    BYTE PTR [bp+si],dl
 737:	00 3a                	add    BYTE PTR [bp+si],bh
 739:	07                   	pop    es
 73a:	0d 00 5c             	or     ax,0x5c00
 73d:	50                   	push   ax
 73e:	4d                   	dec    bp
 73f:	32 57 49             	xor    dl,BYTE PTR [bx+0x49]
 742:	4e                   	dec    si
 743:	53                   	push   bx
 744:	54                   	push   sp
 745:	2e 45                	cs inc bp
 747:	58                   	pop    ax
 748:	45                   	inc    bp
 749:	00 47 3d             	add    BYTE PTR [bx+0x3d],al
 74c:	d7                   	xlat   BYTE PTR ds:[bx]
 74d:	53                   	push   bx
 74e:	35 49 ce             	xor    ax,0xce49
 751:	19 e5                	sbb    bp,sp
 753:	37                   	aaa
 754:	b9 39 ce             	mov    cx,0xce39
 757:	49                   	dec    cx
 758:	00 35                	add    BYTE PTR [di],dh
 75a:	c8 07 1f 49          	enter  0x1f07,0x49
 75e:	9a 38 38 00 64       	call   0x6400:0x3838
 763:	07                   	pop    es
 764:	33 00                	xor    ax,WORD PTR [bx+si]
 766:	41                   	inc    cx
 767:	6e                   	outs   dx,BYTE PTR ds:[si]
 768:	20 65 72             	and    BYTE PTR [di+0x72],ah
 76b:	72 6f                	jb     0x7dc
 76d:	72 20                	jb     0x78f
 76f:	6f                   	outs   dx,WORD PTR ds:[si]
 770:	63 63 75             	arpl   WORD PTR [bp+di+0x75],sp
 773:	72 72                	jb     0x7e7
 775:	65 64 20 74 72       	gs and BYTE PTR fs:[si+0x72],dh
 77a:	79 69                	jns    0x7e5
 77c:	6e                   	outs   dx,BYTE PTR ds:[si]
 77d:	67 20 74 6f 20       	and    BYTE PTR [edi+ebp*2+0x20],dh
 782:	63 6f 70             	arpl   WORD PTR [bx+0x70],bp
 785:	79 20                	jns    0x7a7
 787:	66 69 6c 65 20 70 6d 	imul   ebp,DWORD PTR [si+0x65],0x326d7020
 78e:	32 
 78f:	77 69                	ja     0x7fa
 791:	6e                   	outs   dx,BYTE PTR ds:[si]
 792:	73 74                	jae    0x808
 794:	2e 65 78 65          	cs gs js 0x7fd
 798:	2e 00 21             	add    BYTE PTR cs:[bx+di],ah
 79b:	2d 30 00             	sub    ax,0x30
 79e:	21 2d                	and    WORD PTR [di],bp
 7a0:	34 00                	xor    al,0x0
 7a2:	df 40 21             	fild   WORD PTR [bx+si+0x21]
 7a5:	2d 38 00             	sub    ax,0x38
 7a8:	df 40 50             	fild   WORD PTR [bx+si+0x50]
 7ab:	10 9a 38 0c          	adc    BYTE PTR [bp+si+0xc38],bl
 7af:	00 b2 07 06          	add    BYTE PTR [bp+si+0x607],dh
 7b3:	00 45 72             	add    BYTE PTR [di+0x72],al
 7b6:	72 6f                	jb     0x827
 7b8:	72 21                	jb     0x7db
 7ba:	00 00                	add    BYTE PTR [bx+si],al
 7bc:	f4                   	hlt
 7bd:	52                   	push   dx
 7be:	1f                   	pop    ds
 7bf:	49                   	dec    cx
 7c0:	41                   	inc    cx
 7c1:	1f                   	pop    ds
 7c2:	88 0a                	mov    BYTE PTR [bp+si],cl
 7c4:	35 49 ec             	xor    ax,0xec49
 7c7:	35 35 49             	xor    ax,0x4935
 7ca:	34 38                	xor    al,0x38
 7cc:	64 00 b0 0e a7       	add    BYTE PTR fs:[bx+si-0x58f2],dh
 7d1:	4a                   	dec    dx
 7d2:	42                   	inc    dx
 7d3:	00 72 4c             	add    BYTE PTR [bp+si+0x4c],dh
 7d6:	10 80 35 49          	adc    BYTE PTR [bx+si+0x4935],al
 7da:	9a 38 08 00 e0       	call   0xe000:0x838
 7df:	07                   	pop    es
 7e0:	02 00                	add    al,BYTE PTR [bx+si]
 7e2:	20 2d                	and    BYTE PTR [di],ch
 7e4:	00 00                	add    BYTE PTR [bx+si],al
 7e6:	c3                   	ret
 7e7:	11 a7 4a 42          	adc    WORD PTR [bx+0x424a],sp
 7eb:	00 63 4a             	add    BYTE PTR [bp+di+0x4a],ah
 7ee:	05 80 72             	add    ax,0x7280
 7f1:	4c                   	dec    sp
 7f2:	00 c0                	add    al,al
 7f4:	35 49 9a             	xor    ax,0x9a49
 7f7:	38 08                	cmp    BYTE PTR [bx+si],cl
 7f9:	00 fc                	add    ah,bh
 7fb:	07                   	pop    es
 7fc:	02 00                	add    al,BYTE PTR [bx+si]
 7fe:	20 2d                	and    BYTE PTR [di],ch
 800:	00 00                	add    BYTE PTR [bx+si],al
 802:	c3                   	ret
 803:	11 a7 4a 42          	adc    WORD PTR [bx+0x424a],sp
 807:	00 63 4a             	add    BYTE PTR [bp+di+0x4a],ah
 80a:	07                   	pop    es
 80b:	80 72 4c 00          	xor    BYTE PTR [bp+si+0x4c],0x0
 80f:	c0 35 49             	shl    BYTE PTR [di],0x49
 812:	34 38                	xor    al,0x38
 814:	ec                   	in     al,dx
 815:	13 b0 0e a7          	adc    si,WORD PTR [bx+si-0x58f2]
 819:	4a                   	dec    dx
 81a:	42                   	inc    dx
 81b:	00 63 4a             	add    BYTE PTR [bp+di+0x4a],ah
 81e:	0f 80 72 4c          	jo     0x5494
 822:	06                   	push   es
 823:	c0 35 49             	shl    BYTE PTR [di],0x49
 826:	b1 67                	mov    cl,0x67
 828:	a7                   	cmps   WORD PTR ds:[si],WORD PTR es:[di]
 829:	4a                   	dec    dx
 82a:	42                   	inc    dx
 82b:	00 63 4a             	add    BYTE PTR [bp+di+0x4a],ah
 82e:	05 80 c3             	add    ax,0xc380
 831:	4f                   	dec    di
 832:	67 37                	addr32 aaa
 834:	61                   	popa
 835:	4b                   	dec    bx
 836:	4c                   	dec    sp
 837:	00 00                	add    BYTE PTR [bx+si],al
 839:	00 58 4b             	add    BYTE PTR [bx+si+0x4b],bl
 83c:	04 00                	add    al,0x0
 83e:	00 00                	add    BYTE PTR [bx+si],al
 840:	fc                   	cld
 841:	4f                   	dec    di
 842:	01 00                	add    WORD PTR [bx+si],ax
 844:	6a 37                	push   0x37
 846:	35 49 b1             	xor    ax,0xb149
 849:	67 a7                	cmps   WORD PTR ds:[esi],WORD PTR es:[edi]
 84b:	4a                   	dec    dx
 84c:	42                   	inc    dx
 84d:	00 63 4a             	add    BYTE PTR [bp+di+0x4a],ah
 850:	07                   	pop    es
 851:	80 c3 4f             	add    bl,0x4f
 854:	67 37                	addr32 aaa
 856:	61                   	popa
 857:	4b                   	dec    bx
 858:	4c                   	dec    sp
 859:	00 00                	add    BYTE PTR [bx+si],al
 85b:	00 58 4b             	add    BYTE PTR [bx+si+0x4b],bl
 85e:	04 00                	add    al,0x0
 860:	00 00                	add    BYTE PTR [bx+si],al
 862:	fc                   	cld
 863:	4f                   	dec    di
 864:	01 00                	add    WORD PTR [bx+si],ax
 866:	6a 37                	push   0x37
 868:	35 49 b1             	xor    ax,0xb149
 86b:	67 a7                	cmps   WORD PTR ds:[esi],WORD PTR es:[edi]
 86d:	4a                   	dec    dx
 86e:	42                   	inc    dx
 86f:	00 63 4a             	add    BYTE PTR [bp+di+0x4a],ah
 872:	0f 80 c3 4f          	jo     0x5839
 876:	67 37                	addr32 aaa
 878:	61                   	popa
 879:	4b                   	dec    bx
 87a:	4c                   	dec    sp
 87b:	00 00                	add    BYTE PTR [bx+si],al
 87d:	00 58 4b             	add    BYTE PTR [bx+si+0x4b],bl
 880:	04 00                	add    al,0x0
 882:	00 00                	add    BYTE PTR [bx+si],al
 884:	fc                   	cld
 885:	4f                   	dec    di
 886:	01 00                	add    WORD PTR [bx+si],ax
 888:	6a 37                	push   0x37
 88a:	35 49 b1             	xor    ax,0xb149
 88d:	67 a7                	cmps   WORD PTR ds:[esi],WORD PTR es:[edi]
 88f:	4a                   	dec    dx
 890:	42                   	inc    dx
 891:	00 63 4a             	add    BYTE PTR [bp+di+0x4a],ah
 894:	10 80 c3 4f          	adc    BYTE PTR [bx+si+0x4fc3],al
 898:	67 37                	addr32 aaa
 89a:	61                   	popa
 89b:	4b                   	dec    bx
 89c:	4c                   	dec    sp
 89d:	00 00                	add    BYTE PTR [bx+si],al
 89f:	00 58 4b             	add    BYTE PTR [bx+si+0x4b],bl
 8a2:	04 00                	add    al,0x0
 8a4:	00 00                	add    BYTE PTR [bx+si],al
 8a6:	fc                   	cld
 8a7:	4f                   	dec    di
 8a8:	01 00                	add    WORD PTR [bx+si],ax
 8aa:	6a 37                	push   0x37
 8ac:	35 49 b1             	xor    ax,0xb149
 8af:	67 a7                	cmps   WORD PTR ds:[esi],WORD PTR es:[edi]
 8b1:	4a                   	dec    dx
 8b2:	46                   	inc    si
 8b3:	00 c3                	add    bl,al
 8b5:	4f                   	dec    di
 8b6:	67 37                	addr32 aaa
 8b8:	19 68 fe             	sbb    WORD PTR [bx+si-0x2],bp
 8bb:	ff 61 4b             	jmp    WORD PTR [bx+di+0x4b]
 8be:	78 00                	js     0x8c0
 8c0:	02 00                	add    al,BYTE PTR [bx+si]
 8c2:	58                   	pop    ax
 8c3:	4b                   	dec    bx
 8c4:	0f 00 00             	sldt   WORD PTR [bx+si]
 8c7:	00 fc                	add    ah,bh
 8c9:	4f                   	dec    di
 8ca:	01 00                	add    WORD PTR [bx+si],ax
 8cc:	6a 37                	push   0x37
 8ce:	35 49 a7             	xor    ax,0xa749
 8d1:	4a                   	dec    dx
 8d2:	46                   	inc    si
 8d3:	00 c3                	add    bl,al
 8d5:	4f                   	dec    di
 8d6:	9a 38 20 00 dc       	call   0xdc00:0x2038
 8db:	08 1b                	or     BYTE PTR [bp+di],bl
 8dd:	00 50 72             	add    BYTE PTR [bx+si+0x72],dl
 8e0:	69 6e 63 65 73       	imul   bp,WORD PTR [bp+0x63],0x7365
 8e5:	73 20                	jae    0x907
 8e7:	4d                   	dec    bp
 8e8:	61                   	popa
 8e9:	6b 65 72 20          	imul   sp,WORD PTR [di+0x72],0x20
 8ed:	32 20                	xor    ah,BYTE PTR [bx+si]
 8ef:	46                   	inc    si
 8f0:	6f                   	outs   dx,WORD PTR ds:[si]
 8f1:	72 20                	jb     0x913
 8f3:	4d                   	dec    bp
 8f4:	53                   	push   bx
 8f5:	2f                   	das
 8f6:	44                   	inc    sp
 8f7:	4f                   	dec    di
 8f8:	53                   	push   bx
 8f9:	00 63 6a             	add    BYTE PTR [bp+di+0x6a],ah
 8fc:	01 00                	add    WORD PTR [bx+si],ax
 8fe:	9a 38 10 00 04       	call   0x400:0x1038
 903:	09 0a                	or     WORD PTR [bp+si],cx
 905:	00 50 6d             	add    BYTE PTR [bx+si+0x6d],dl
 908:	32 44 4f             	xor    al,BYTE PTR [si+0x4f]
 90b:	53                   	push   bx
 90c:	2e 47                	cs inc di
 90e:	52                   	push   dx
 90f:	50                   	push   ax
 910:	00 00                	add    BYTE PTR [bx+si],al
 912:	63 6a 00             	arpl   WORD PTR [bp+si+0x0],bp
 915:	00 dd                	add    ch,bl
 917:	62 03                	bound  ax,DWORD PTR [bp+di]
 919:	00 48 06             	add    BYTE PTR [bx+si+0x6],cl
 91c:	72 6a                	jb     0x988
 91e:	02 00                	add    al,BYTE PTR [bx+si]
 920:	00 00                	add    BYTE PTR [bx+si],al
 922:	fc                   	cld
 923:	4f                   	dec    di
 924:	01 00                	add    WORD PTR [bx+si],ax
 926:	35 49 a7             	xor    ax,0xa749
 929:	4a                   	dec    dx
 92a:	46                   	inc    si
 92b:	00 c3                	add    bl,al
 92d:	4f                   	dec    di
 92e:	34 32                	xor    al,0x32
 930:	2e 00 9a 38 06       	add    BYTE PTR cs:[bp+si+0x638],bl
 935:	00 38                	add    BYTE PTR [bx+si],bh
 937:	09 01                	or     WORD PTR [bx+di],ax
 939:	00 5c 00             	add    BYTE PTR [si+0x0],bl
 93c:	47                   	inc    di
 93d:	3d 9a 38             	cmp    ax,0x389a
 940:	0e                   	push   cs
 941:	00 44 09             	add    BYTE PTR [si+0x9],al
 944:	08 00                	or     BYTE PTR [bx+si],al
 946:	50                   	push   ax
 947:	4d                   	dec    bp
 948:	32 2e 45 58          	xor    ch,BYTE PTR ds:0x5845
 94c:	45                   	inc    bp
 94d:	20 00                	and    BYTE PTR [bx+si],al
 94f:	00 47 3d             	add    BYTE PTR [bx+0x3d],al
 952:	34 32                	xor    al,0x32
 954:	2e 00 47 3d          	add    BYTE PTR cs:[bx+0x3d],al
 958:	9a 38 06 00 5e       	call   0x5e00:0x638
 95d:	09 01                	or     WORD PTR [bx+di],ax
 95f:	00 20                	add    BYTE PTR [bx+si],ah
 961:	00 47 3d             	add    BYTE PTR [bx+0x3d],al
 964:	9d                   	popf
 965:	2a 26 00 47          	sub    ah,BYTE PTR ds:0x4700
 969:	3d 63 6a             	cmp    ax,0x6a63
 96c:	02 00                	add    al,BYTE PTR [bx+si]
 96e:	9a 38 16 00 74       	call   0x7400:0x1638
 973:	09 10                	or     WORD PTR [bx+si],dx
 975:	00 50 72             	add    BYTE PTR [bx+si+0x72],dl
 978:	69 6e 63 65 73       	imul   bp,WORD PTR [bp+0x63],0x7365
 97d:	73 20                	jae    0x99f
 97f:	4d                   	dec    bp
 980:	61                   	popa
 981:	6b 65 72 20          	imul   sp,WORD PTR [di+0x72],0x20
 985:	32 00                	xor    al,BYTE PTR [bx+si]
 987:	00 63 6a             	add    BYTE PTR [bp+di+0x6a],ah
 98a:	01 00                	add    WORD PTR [bx+si],ax
 98c:	9d                   	popf
 98d:	2a 26 00 9a          	sub    ah,BYTE PTR ds:0x9a00
 991:	38 06 00 96          	cmp    BYTE PTR ds:0x9600,al
 995:	09 01                	or     WORD PTR [bx+di],ax
 997:	00 5c 00             	add    BYTE PTR [si+0x0],bl
 99a:	47                   	inc    di
 99b:	3d 9a 38             	cmp    ax,0x389a
 99e:	0c 00                	or     al,0x0
 9a0:	a2 09 07             	mov    ds:0x709,al
 9a3:	00 50 4d             	add    BYTE PTR [bx+si+0x4d],dl
 9a6:	32 2e 49 43          	xor    ch,BYTE PTR ds:0x4349
 9aa:	4f                   	dec    di
 9ab:	00 47 3d             	add    BYTE PTR [bx+0x3d],al
 9ae:	63 6a 00             	arpl   WORD PTR [bp+si+0x0],bp
 9b1:	00 dd                	add    ch,bl
 9b3:	62 04                	bound  ax,DWORD PTR [si]
 9b5:	00 80 06 72          	add    BYTE PTR [bx+si+0x7206],al
 9b9:	6a 03                	push   0x3
 9bb:	00 00                	add    BYTE PTR [bx+si],al
 9bd:	00 fc                	add    ah,bh
 9bf:	4f                   	dec    di
 9c0:	01 00                	add    WORD PTR [bx+si],ax
 9c2:	35 49 a7             	xor    ax,0xa749
 9c5:	4a                   	dec    dx
 9c6:	46                   	inc    si
 9c7:	00 c3                	add    bl,al
 9c9:	4f                   	dec    di
 9ca:	9d                   	popf
 9cb:	2a 26 00 9a          	sub    ah,BYTE PTR ds:0x9a00
 9cf:	38 06 00 d4          	cmp    BYTE PTR ds:0xd400,al
 9d3:	09 01                	or     WORD PTR [bx+di],ax
 9d5:	00 5c 00             	add    BYTE PTR [si+0x0],bl
 9d8:	47                   	inc    di
 9d9:	3d 9a 38             	cmp    ax,0x389a
 9dc:	12 00                	adc    al,BYTE PTR [bx+si]
 9de:	e0 09                	loopne 0x9e9
 9e0:	0d 00 50             	or     ax,0x5000
 9e3:	4d                   	dec    bp
 9e4:	32 57 49             	xor    dl,BYTE PTR [bx+0x49]
 9e7:	4e                   	dec    si
 9e8:	53                   	push   bx
 9e9:	54                   	push   sp
 9ea:	2e 45                	cs inc bp
 9ec:	58                   	pop    ax
 9ed:	45                   	inc    bp
 9ee:	20 00                	and    BYTE PTR [bx+si],al
 9f0:	47                   	inc    di
 9f1:	3d 34 32             	cmp    ax,0x3234
 9f4:	2e 00 47 3d          	add    BYTE PTR cs:[bx+0x3d],al
 9f8:	9a 38 06 00 fe       	call   0xfe00:0x638
 9fd:	09 01                	or     WORD PTR [bx+di],ax
 9ff:	00 20                	add    BYTE PTR [bx+si],ah
 a01:	00 47 3d             	add    BYTE PTR [bx+0x3d],al
 a04:	9d                   	popf
 a05:	2a 26 00 47          	sub    ah,BYTE PTR ds:0x4700
 a09:	3d 63 6a             	cmp    ax,0x6a63
 a0c:	02 00                	add    al,BYTE PTR [bx+si]
 a0e:	9a 38 18 00 14       	call   0x1400:0x1838
 a13:	0a 12                	or     dl,BYTE PTR [bp+si]
 a15:	00 50 4d             	add    BYTE PTR [bx+si+0x4d],dl
 a18:	32 20                	xor    ah,BYTE PTR [bx+si]
 a1a:	43                   	inc    bx
 a1b:	44                   	inc    sp
 a1c:	2d 52 4f             	sub    ax,0x4f52
 a1f:	4d                   	dec    bp
 a20:	20 49 6e             	and    BYTE PTR [bx+di+0x6e],cl
 a23:	73 74                	jae    0xa99
 a25:	61                   	popa
 a26:	6c                   	ins    BYTE PTR es:[di],dx
 a27:	6c                   	ins    BYTE PTR es:[di],dx
 a28:	00 00                	add    BYTE PTR [bx+si],al
 a2a:	63 6a 01             	arpl   WORD PTR [bp+si+0x1],bp
 a2d:	00 9d 2a 26          	add    BYTE PTR [di+0x262a],bl
 a31:	00 9a 38 06          	add    BYTE PTR [bp+si+0x638],bl
 a35:	00 38                	add    BYTE PTR [bx+si],bh
 a37:	0a 01                	or     al,BYTE PTR [bx+di]
 a39:	00 5c 00             	add    BYTE PTR [si+0x0],bl
 a3c:	47                   	inc    di
 a3d:	3d 9a 38             	cmp    ax,0x389a
 a40:	12 00                	adc    al,BYTE PTR [bx+si]
 a42:	44                   	inc    sp
 a43:	0a 0c                	or     cl,BYTE PTR [si]
 a45:	00 50 4d             	add    BYTE PTR [bx+si+0x4d],dl
 a48:	32 49 4e             	xor    cl,BYTE PTR [bx+di+0x4e]
 a4b:	53                   	push   bx
 a4c:	57                   	push   di
 a4d:	44                   	inc    sp
 a4e:	2e 49                	cs dec cx
 a50:	43                   	inc    bx
 a51:	4f                   	dec    di
 a52:	00 00                	add    BYTE PTR [bx+si],al
 a54:	47                   	inc    di
 a55:	3d 63 6a             	cmp    ax,0x6a63
 a58:	00 00                	add    BYTE PTR [bx+si],al
 a5a:	dd 62 04             	frstor [bp+si+0x4]
 a5d:	00 80 06 72          	add    BYTE PTR [bx+si+0x7206],al
 a61:	6a 03                	push   0x3
 a63:	00 00                	add    BYTE PTR [bx+si],al
 a65:	00 fc                	add    ah,bh
 a67:	4f                   	dec    di
 a68:	01 00                	add    WORD PTR [bx+si],ax
 a6a:	35 49 b1             	xor    ax,0xb149
 a6d:	67 a7                	cmps   WORD PTR ds:[esi],WORD PTR es:[edi]
 a6f:	4a                   	dec    dx
 a70:	46                   	inc    si
 a71:	00 c3                	add    bl,al
 a73:	4f                   	dec    di
 a74:	67 37                	addr32 aaa
 a76:	61                   	popa
 a77:	4b                   	dec    bx
 a78:	88 00                	mov    BYTE PTR [bx+si],al
 a7a:	00 00                	add    BYTE PTR [bx+si],al
 a7c:	58                   	pop    ax
 a7d:	4b                   	dec    bx
 a7e:	13 00                	adc    ax,WORD PTR [bx+si]
 a80:	00 00                	add    BYTE PTR [bx+si],al
 a82:	fc                   	cld
 a83:	4f                   	dec    di
 a84:	01 00                	add    WORD PTR [bx+si],ax
 a86:	6a 37                	push   0x37
 a88:	65 49                	gs dec cx
 a8a:	ff                   	(bad)
 a8b:	ff                   	(bad)
 a8c:	ff                   	(bad)
 a8d:	ff 4b 49             	dec    WORD PTR [bp+di+0x49]
 a90:	d9 65 5e             	fldenv [di+0x5e]
 a93:	0e                   	push   cs
 a94:	5b                   	pop    bx
 a95:	0e                   	push   cs
 a96:	35 49 6e             	xor    ax,0x6e49
 a99:	4a                   	dec    dx
 a9a:	4a                   	dec    dx
 a9b:	00 09                	add    BYTE PTR [bx+di],cl
 a9d:	4c                   	dec    sp
 a9e:	0c c0                	or     al,0xc0
 aa0:	6e                   	outs   dx,BYTE PTR ds:[si]
 aa1:	4a                   	dec    dx
 aa2:	1c 00                	sbb    al,0x0
 aa4:	72 4c                	jb     0xaf2
 aa6:	0c c0                	or     al,0xc0
 aa8:	35 49 6e             	xor    ax,0x6e49
 aab:	4a                   	dec    dx
 aac:	1c 00                	sbb    al,0x0
 aae:	09 4c 0c             	or     WORD PTR [si+0xc],cx
 ab1:	c0 6e 4a 22          	shr    BYTE PTR [bp+0x4a],0x22
 ab5:	00 72 4c             	add    BYTE PTR [bp+si+0x4c],dh
 ab8:	0b c0                	or     ax,ax
 aba:	4b                   	dec    bx
 abb:	49                   	dec    cx
 abc:	d9 65 5e             	fldenv [di+0x5e]
 abf:	0e                   	push   cs
 ac0:	5b                   	pop    bx
 ac1:	0e                   	push   cs
 ac2:	35 49 9d             	xor    ax,0x9d49
 ac5:	2a 4e 00             	sub    cl,BYTE PTR [bp+0x0]
 ac8:	c3                   	ret
 ac9:	11 6e 4a             	adc    WORD PTR [bp+0x4a],bp
 acc:	2a 00                	sub    al,BYTE PTR [bx+si]
 ace:	72 4c                	jb     0xb1c
 ad0:	0c c0                	or     al,0xc0
 ad2:	35 49 9d             	xor    ax,0x9d49
 ad5:	2a 26 00 c3          	sub    ah,BYTE PTR ds:0xc300
 ad9:	11 14                	adc    WORD PTR [si],dx
 adb:	4c                   	dec    sp
 adc:	1c 00                	sbb    al,0x0
 ade:	35 49 9d             	xor    ax,0x9d49
 ae1:	2a 26 00 c3          	sub    ah,BYTE PTR ds:0xc300
 ae5:	11 6e 4a             	adc    WORD PTR [bp+0x4a],bp
 ae8:	4a                   	dec    dx
 ae9:	00 72 4c             	add    BYTE PTR [bp+si+0x4c],dh
 aec:	0c c0                	or     al,0xc0
 aee:	35 49 6e             	xor    ax,0x6e49
 af1:	4a                   	dec    dx
 af2:	1c 00                	sbb    al,0x0
 af4:	09 4c 0c             	or     WORD PTR [si+0xc],cx
 af7:	c0 6e 4a 22          	shr    BYTE PTR [bp+0x4a],0x22
 afb:	00 72 4c             	add    BYTE PTR [bp+si+0x4c],dh
 afe:	0b c0                	or     ax,ax
 b00:	4b                   	dec    bx
 b01:	49                   	dec    cx
 b02:	d9 65 5e             	fldenv [di+0x5e]
 b05:	0e                   	push   cs
 b06:	5b                   	pop    bx
 b07:	0e                   	push   cs
 b08:	35 49 b1             	xor    ax,0xb149
 b0b:	67 a7                	cmps   WORD PTR ds:[esi],WORD PTR es:[edi]
 b0d:	4a                   	dec    dx
 b0e:	52                   	push   dx
 b0f:	00 c3                	add    bl,al
 b11:	4f                   	dec    di
 b12:	67 37                	addr32 aaa
 b14:	ed                   	in     ax,dx
 b15:	37                   	aaa
 b16:	61                   	popa
 b17:	4b                   	dec    bx
 b18:	78 00                	js     0xb1a
 b1a:	02 00                	add    al,BYTE PTR [bx+si]
 b1c:	58                   	pop    ax
 b1d:	4b                   	dec    bx
 b1e:	0f 00 01             	sldt   WORD PTR [bx+di]
 b21:	00 fc                	add    ah,bh
 b23:	4f                   	dec    di
 b24:	01 00                	add    WORD PTR [bx+si],ax
 b26:	6a 37                	push   0x37
 b28:	4b                   	dec    bx
 b29:	49                   	dec    cx
 b2a:	d9 65 5e             	fldenv [di+0x5e]
 b2d:	0e                   	push   cs
 b2e:	5b                   	pop    bx
 b2f:	0e                   	push   cs

; ===== NE CODE SEGMENT 12 =====
; File offset 0x4400; length 0x4E0; flags 0x1C10; allocation 0x4E0; segment-relative entry offset 0x10 if this is the entry segment.
Disassembly of section .data:

00000000 <.data>:
   0:	35 49 15             	xor    ax,0x1549
   3:	2b 1a                	sub    bx,WORD PTR [bp+si]
   5:	00 e5                	add    ch,ah
   7:	37                   	aaa
   8:	b0 0e                	mov    al,0xe
   a:	68 44 ce             	push   0xce44
   d:	49                   	dec    cx
   e:	6e                   	outs   dx,BYTE PTR ds:[si]
   f:	4a                   	dec    dx
  10:	1e                   	push   ds
  11:	00 72 4c             	add    BYTE PTR [bp+si+0x4c],dh
  14:	13 c0                	adc    ax,ax
  16:	35 49 15             	xor    ax,0x1549
  19:	2b 1a                	sub    bx,WORD PTR [bp+si]
  1b:	00 ed                	add    ch,ch
  1d:	37                   	aaa
  1e:	b0 0e                	mov    al,0xe
  20:	68 44 ce             	push   0xce44
  23:	49                   	dec    cx
  24:	6e                   	outs   dx,BYTE PTR ds:[si]
  25:	4a                   	dec    dx
  26:	24 00                	and    al,0x0
  28:	72 4c                	jb     0x76
  2a:	13 c0                	adc    ax,ax
  2c:	35 49 15             	xor    ax,0x1549
  2f:	2b 1a                	sub    bx,WORD PTR [bp+si]
  31:	00 f8                	add    al,bh
  33:	37                   	aaa
  34:	b0 0e                	mov    al,0xe
  36:	68 44 ce             	push   0xce44
  39:	49                   	dec    cx
  3a:	6e                   	outs   dx,BYTE PTR ds:[si]
  3b:	4a                   	dec    dx
  3c:	2a 00                	sub    al,BYTE PTR [bx+si]
  3e:	72 4c                	jb     0x8c
  40:	13 c0                	adc    ax,ax
  42:	35 49 15             	xor    ax,0x1549
  45:	2b 1a                	sub    bx,WORD PTR [bp+si]
  47:	00 fe                	add    dh,bh
  49:	37                   	aaa
  4a:	b0 0e                	mov    al,0xe
  4c:	68 44 ce             	push   0xce44
  4f:	49                   	dec    cx
  50:	6e                   	outs   dx,BYTE PTR ds:[si]
  51:	4a                   	dec    dx
  52:	30 00                	xor    BYTE PTR [bx+si],al
  54:	72 4c                	jb     0xa2
  56:	13 c0                	adc    ax,ax
  58:	35 49 15             	xor    ax,0x1549
  5b:	2b 1a                	sub    bx,WORD PTR [bp+si]
  5d:	00 04                	add    BYTE PTR [si],al
  5f:	38 b0 0e 68          	cmp    BYTE PTR [bx+si+0x680e],dh
  63:	44                   	inc    sp
  64:	ce                   	into
  65:	49                   	dec    cx
  66:	6e                   	outs   dx,BYTE PTR ds:[si]
  67:	4a                   	dec    dx
  68:	36 00 72 4c          	add    BYTE PTR ss:[bp+si+0x4c],dh
  6c:	13 c0                	adc    ax,ax
  6e:	35 49 15             	xor    ax,0x1549
  71:	2b 1a                	sub    bx,WORD PTR [bp+si]
  73:	00 0a                	add    BYTE PTR [bp+si],cl
  75:	38 b0 0e 68          	cmp    BYTE PTR [bx+si+0x680e],dh
  79:	44                   	inc    sp
  7a:	ce                   	into
  7b:	49                   	dec    cx
  7c:	6e                   	outs   dx,BYTE PTR ds:[si]
  7d:	4a                   	dec    dx
  7e:	3c 00                	cmp    al,0x0
  80:	72 4c                	jb     0xce
  82:	13 c0                	adc    ax,ax
  84:	35 49 15             	xor    ax,0x1549
  87:	2b 40 00             	sub    ax,WORD PTR [bx+si+0x0]
  8a:	e5 37                	in     ax,0x37
  8c:	b0 0e                	mov    al,0xe
  8e:	68 44 ce             	push   0xce44
  91:	49                   	dec    cx
  92:	6e                   	outs   dx,BYTE PTR ds:[si]
  93:	4a                   	dec    dx
  94:	44                   	inc    sp
  95:	00 72 4c             	add    BYTE PTR [bp+si+0x4c],dh
  98:	13 c0                	adc    ax,ax
  9a:	35 49 15             	xor    ax,0x1549
  9d:	2b 40 00             	sub    ax,WORD PTR [bx+si+0x0]
  a0:	ed                   	in     ax,dx
  a1:	37                   	aaa
  a2:	b0 0e                	mov    al,0xe
  a4:	68 44 ce             	push   0xce44
  a7:	49                   	dec    cx
  a8:	6e                   	outs   dx,BYTE PTR ds:[si]
  a9:	4a                   	dec    dx
  aa:	4a                   	dec    dx
  ab:	00 72 4c             	add    BYTE PTR [bp+si+0x4c],dh
  ae:	13 c0                	adc    ax,ax
  b0:	4b                   	dec    bx
  b1:	49                   	dec    cx
  b2:	d9 65 5e             	fldenv [di+0x5e]
  b5:	0e                   	push   cs
  b6:	5b                   	pop    bx
  b7:	0e                   	push   cs
  b8:	35 49 b1             	xor    ax,0xb149
  bb:	67 a7                	cmps   WORD PTR ds:[esi],WORD PTR es:[edi]
  bd:	4a                   	dec    dx
  be:	50                   	push   ax
  bf:	00 c3                	add    bl,al
  c1:	4f                   	dec    di
  c2:	67 37                	addr32 aaa
  c4:	ed                   	in     ax,dx
  c5:	37                   	aaa
  c6:	61                   	popa
  c7:	4b                   	dec    bx
  c8:	78 00                	js     0xca
  ca:	02 00                	add    al,BYTE PTR [bx+si]
  cc:	58                   	pop    ax
  cd:	4b                   	dec    bx
  ce:	0f 00 01             	sldt   WORD PTR [bx+di]
  d1:	00 fc                	add    ah,bh
  d3:	4f                   	dec    di
  d4:	01 00                	add    WORD PTR [bx+si],ax
  d6:	6a 37                	push   0x37
  d8:	4b                   	dec    bx
  d9:	49                   	dec    cx
  da:	d9 65 5e             	fldenv [di+0x5e]
  dd:	0e                   	push   cs
  de:	5b                   	pop    bx
  df:	0e                   	push   cs
  e0:	35 49 6e             	xor    ax,0x6e49
  e3:	4a                   	dec    dx
  e4:	1e                   	push   ds
  e5:	00 09                	add    BYTE PTR [bx+di],cl
  e7:	4c                   	dec    sp
  e8:	13 c0                	adc    ax,ax
  ea:	b4 34                	mov    ah,0x34
  ec:	f6 00 e5             	test   BYTE PTR [bx+si],0xe5
  ef:	37                   	aaa
  f0:	b0 0e                	mov    al,0xe
  f2:	25 2e 1a             	and    ax,0x1a2e
  f5:	00 35                	add    BYTE PTR [di],dh
  f7:	49                   	dec    cx
  f8:	6e                   	outs   dx,BYTE PTR ds:[si]
  f9:	4a                   	dec    dx
  fa:	24 00                	and    al,0x0
  fc:	09 4c 13             	or     WORD PTR [si+0x13],cx
  ff:	c0 b4 34 0c 01       	shl    BYTE PTR [si+0xc34],0x1
 104:	ed                   	in     ax,dx
 105:	37                   	aaa
 106:	b0 0e                	mov    al,0xe
 108:	25 2e 1a             	and    ax,0x1a2e
 10b:	00 35                	add    BYTE PTR [di],dh
 10d:	49                   	dec    cx
 10e:	6e                   	outs   dx,BYTE PTR ds:[si]
 10f:	4a                   	dec    dx
 110:	2a 00                	sub    al,BYTE PTR [bx+si]
 112:	09 4c 13             	or     WORD PTR [si+0x13],cx
 115:	c0 b4 34 22 01       	shl    BYTE PTR [si+0x2234],0x1
 11a:	f8                   	clc
 11b:	37                   	aaa
 11c:	b0 0e                	mov    al,0xe
 11e:	25 2e 1a             	and    ax,0x1a2e
 121:	00 35                	add    BYTE PTR [di],dh
 123:	49                   	dec    cx
 124:	6e                   	outs   dx,BYTE PTR ds:[si]
 125:	4a                   	dec    dx
 126:	30 00                	xor    BYTE PTR [bx+si],al
 128:	09 4c 13             	or     WORD PTR [si+0x13],cx
 12b:	c0 b4 34 38 01       	shl    BYTE PTR [si+0x3834],0x1
 130:	fe                   	(bad)
 131:	37                   	aaa
 132:	b0 0e                	mov    al,0xe
 134:	25 2e 1a             	and    ax,0x1a2e
 137:	00 35                	add    BYTE PTR [di],dh
 139:	49                   	dec    cx
 13a:	6e                   	outs   dx,BYTE PTR ds:[si]
 13b:	4a                   	dec    dx
 13c:	36 00 09             	add    BYTE PTR ss:[bx+di],cl
 13f:	4c                   	dec    sp
 140:	13 c0                	adc    ax,ax
 142:	b4 34                	mov    ah,0x34
 144:	4e                   	dec    si
 145:	01 04                	add    WORD PTR [si],ax
 147:	38 b0 0e 25          	cmp    BYTE PTR [bx+si+0x250e],dh
 14b:	2e 1a 00             	sbb    al,BYTE PTR cs:[bx+si]
 14e:	35 49 6e             	xor    ax,0x6e49
 151:	4a                   	dec    dx
 152:	3c 00                	cmp    al,0x0
 154:	09 4c 13             	or     WORD PTR [si+0x13],cx
 157:	c0 b4 34 64 01       	shl    BYTE PTR [si+0x6434],0x1
 15c:	0a 38                	or     bh,BYTE PTR [bx+si]
 15e:	b0 0e                	mov    al,0xe
 160:	25 2e 1a             	and    ax,0x1a2e
 163:	00 35                	add    BYTE PTR [di],dh
 165:	49                   	dec    cx
 166:	6e                   	outs   dx,BYTE PTR ds:[si]
 167:	4a                   	dec    dx
 168:	44                   	inc    sp
 169:	00 09                	add    BYTE PTR [bx+di],cl
 16b:	4c                   	dec    sp
 16c:	13 c0                	adc    ax,ax
 16e:	b4 34                	mov    ah,0x34
 170:	7a 01                	jp     0x173
 172:	e5 37                	in     ax,0x37
 174:	b0 0e                	mov    al,0xe
 176:	25 2e 40             	and    ax,0x402e
 179:	00 35                	add    BYTE PTR [di],dh
 17b:	49                   	dec    cx
 17c:	6e                   	outs   dx,BYTE PTR ds:[si]
 17d:	4a                   	dec    dx
 17e:	4a                   	dec    dx
 17f:	00 09                	add    BYTE PTR [bx+di],cl
 181:	4c                   	dec    sp
 182:	13 c0                	adc    ax,ax
 184:	b4 34                	mov    ah,0x34
 186:	90                   	nop
 187:	01 ed                	add    bp,bp
 189:	37                   	aaa
 18a:	b0 0e                	mov    al,0xe
 18c:	25 2e 40             	and    ax,0x402e
 18f:	00 35                	add    BYTE PTR [di],dh
 191:	49                   	dec    cx
 192:	b6 7e                	mov    dh,0x7e
 194:	fe                   	(bad)
 195:	ff 35                	push   WORD PTR [di]
 197:	49                   	dec    cx
 198:	9d                   	popf
 199:	2a 52 00             	sub    dl,BYTE PTR [bp+si+0x0]
 19c:	81 53 35 49 9d       	adc    WORD PTR [bp+di+0x35],0x9d49
 1a1:	2a 52 00             	sub    dl,BYTE PTR [bp+si+0x0]
 1a4:	fe                   	(bad)
 1a5:	37                   	aaa
 1a6:	7b 0e                	jnp    0x1b6
 1a8:	b4 75                	mov    ah,0x75
 1aa:	7b 53                	jnp    0x1ff
 1ac:	35 49 ce             	xor    ax,0xce49
 1af:	19 e5                	sbb    bp,sp
 1b1:	37                   	aaa
 1b2:	b9 39 ce             	mov    cx,0xce39
 1b5:	49                   	dec    cx
 1b6:	00 35                	add    BYTE PTR [di],dh
 1b8:	28 02                	sub    BYTE PTR [bp+si],al
 1ba:	1f                   	pop    ds
 1bb:	49                   	dec    cx
 1bc:	9a 38 36 00 c2       	call   0xc200:0x3638
 1c1:	01 30                	add    WORD PTR [bx+si],si
 1c3:	00 41 6e             	add    BYTE PTR [bx+di+0x6e],al
 1c6:	20 65 72             	and    BYTE PTR [di+0x72],ah
 1c9:	72 6f                	jb     0x23a
 1cb:	72 20                	jb     0x1ed
 1cd:	6f                   	outs   dx,WORD PTR ds:[si]
 1ce:	63 63 75             	arpl   WORD PTR [bp+di+0x75],sp
 1d1:	72 72                	jb     0x245
 1d3:	65 64 20 74 72       	gs and BYTE PTR fs:[si+0x72],dh
 1d8:	79 69                	jns    0x243
 1da:	6e                   	outs   dx,BYTE PTR ds:[si]
 1db:	67 20 74 6f 20       	and    BYTE PTR [edi+ebp*2+0x20],dh
 1e0:	63 68 61             	arpl   WORD PTR [bx+si+0x61],bp
 1e3:	6e                   	outs   dx,BYTE PTR ds:[si]
 1e4:	67 65 20 74 6f 20    	and    BYTE PTR gs:[edi+ebp*2+0x20],dh
 1ea:	64 69 72 65 63 74    	imul   si,WORD PTR fs:[bp+si+0x65],0x7463
 1f0:	6f                   	outs   dx,WORD PTR ds:[si]
 1f1:	72 79                	jb     0x26c
 1f3:	20 00                	and    BYTE PTR [bx+si],al
 1f5:	00 9d 2a 52          	add    BYTE PTR [di+0x522a],bl
 1f9:	00 47 3d             	add    BYTE PTR [bx+0x3d],al
 1fc:	21 2d                	and    WORD PTR [di],bp
 1fe:	54                   	push   sp
 1ff:	00 21                	add    BYTE PTR [bx+di],ah
 201:	2d 58 00             	sub    ax,0x58
 204:	df 40 21             	fild   WORD PTR [bx+si+0x21]
 207:	2d 5c 00             	sub    ax,0x5c
 20a:	df 40 50             	fild   WORD PTR [bx+si+0x50]
 20d:	10 9a 38 0c          	adc    BYTE PTR [bp+si+0xc38],bl
 211:	00 14                	add    BYTE PTR [si],dl
 213:	02 06 00 45          	add    al,BYTE PTR ds:0x4500
 217:	72 72                	jb     0x28b
 219:	6f                   	outs   dx,WORD PTR ds:[si]
 21a:	72 21                	jb     0x23d
 21c:	00 00                	add    BYTE PTR [bx+si],al
 21e:	f4                   	hlt
 21f:	52                   	push   dx
 220:	1f                   	pop    ds
 221:	49                   	dec    cx
 222:	35 0e 35             	xor    ax,0x350e
 225:	49                   	dec    cx
 226:	ec                   	in     al,dx
 227:	35 35 49             	xor    ax,0x4935
 22a:	13 36 b0 0e          	adc    si,WORD PTR ds:0xeb0
 22e:	d4 2f                	aam    0x2f
 230:	60                   	pusha
 231:	00 35                	add    BYTE PTR [di],dh
 233:	49                   	dec    cx
 234:	9a 38 0c 00 3a       	call   0x3a00:0xc38
 239:	02 07                	add    al,BYTE PTR [bx]
 23b:	00 70 6d             	add    BYTE PTR [bx+si+0x6d],dh
 23e:	32 2e 63 6e          	xor    ch,BYTE PTR ds:0x6e63
 242:	66 00 21             	data32 add BYTE PTR [bx+di],ah
 245:	2d 60 00             	sub    ax,0x60
 248:	50                   	push   ax
 249:	10 3b                	adc    BYTE PTR [bp+di],bh
 24b:	37                   	aaa
 24c:	02 00                	add    al,BYTE PTR [bx+si]
 24e:	35 49 ce             	xor    ax,0xce49
 251:	19 e5                	sbb    bp,sp
 253:	37                   	aaa
 254:	b9 39 ce             	mov    cx,0xce39
 257:	49                   	dec    cx
 258:	00 35                	add    BYTE PTR [di],dh
 25a:	c2 02 1f             	ret    0x1f02
 25d:	49                   	dec    cx
 25e:	9a 38 34 00 64       	call   0x6400:0x3438
 263:	02 2f                	add    ch,BYTE PTR [bx]
 265:	00 41 6e             	add    BYTE PTR [bx+di+0x6e],al
 268:	20 65 72             	and    BYTE PTR [di+0x72],ah
 26b:	72 6f                	jb     0x2dc
 26d:	72 20                	jb     0x28f
 26f:	6f                   	outs   dx,WORD PTR ds:[si]
 270:	63 63 75             	arpl   WORD PTR [bp+di+0x75],sp
 273:	72 72                	jb     0x2e7
 275:	65 64 20 74 72       	gs and BYTE PTR fs:[si+0x72],dh
 27a:	79 69                	jns    0x2e5
 27c:	6e                   	outs   dx,BYTE PTR ds:[si]
 27d:	67 20 74 6f 20       	and    BYTE PTR [edi+ebp*2+0x20],dh
 282:	63 72 65             	arpl   WORD PTR [bp+si+0x65],si
 285:	61                   	popa
 286:	74 65                	je     0x2ed
 288:	20 66 69             	and    BYTE PTR [bp+0x69],ah
 28b:	6c                   	ins    BYTE PTR es:[di],dx
 28c:	65 20 70 6d          	and    BYTE PTR gs:[bx+si+0x6d],dh
 290:	32 2e 63 6e          	xor    ch,BYTE PTR ds:0x6e63
 294:	66 00 21             	data32 add BYTE PTR [bx+di],ah
 297:	2d 54 00             	sub    ax,0x54
 29a:	21 2d                	and    WORD PTR [di],bp
 29c:	58                   	pop    ax
 29d:	00 df                	add    bh,bl
 29f:	40                   	inc    ax
 2a0:	21 2d                	and    WORD PTR [di],bp
 2a2:	5c                   	pop    sp
 2a3:	00 df                	add    bh,bl
 2a5:	40                   	inc    ax
 2a6:	50                   	push   ax
 2a7:	10 9a 38 0c          	adc    BYTE PTR [bp+si+0xc38],bl
 2ab:	00 ae 02 06          	add    BYTE PTR [bp+0x602],ch
 2af:	00 45 72             	add    BYTE PTR [di+0x72],al
 2b2:	72 6f                	jb     0x323
 2b4:	72 21                	jb     0x2d7
 2b6:	00 00                	add    BYTE PTR [bx+si],al
 2b8:	f4                   	hlt
 2b9:	52                   	push   dx
 2ba:	1f                   	pop    ds
 2bb:	49                   	dec    cx
 2bc:	35 0e 35             	xor    ax,0x350e
 2bf:	49                   	dec    cx
 2c0:	ec                   	in     al,dx
 2c1:	35 35 49             	xor    ax,0x4935
 2c4:	21 2d                	and    WORD PTR [di],bp
 2c6:	60                   	pusha
 2c7:	00 50 10             	add    BYTE PTR [bx+si+0x10],dl
 2ca:	6d                   	ins    WORD PTR es:[di],dx
 2cb:	37                   	aaa
 2cc:	5b                   	pop    bx
 2cd:	37                   	aaa
 2ce:	24 21                	and    al,0x21
 2d0:	6a 37                	push   0x37
 2d2:	9a 38 1e 00 d8       	call   0xd800:0x1e38
 2d7:	02 18                	add    bl,BYTE PTR [bx+si]
 2d9:	00 23                	add    BYTE PTR [bp+di],ah
 2db:	20 50 4d             	and    BYTE PTR [bx+si+0x4d],dl
 2de:	32 20                	xor    ah,BYTE PTR [bx+si]
 2e0:	63 6f 6e             	arpl   WORD PTR [bx+0x6e],bp
 2e3:	66 69 67 72 61 74 69 	imul   esp,DWORD PTR [bx+0x72],0x6f697461
 2ea:	6f 
 2eb:	6e                   	outs   dx,BYTE PTR ds:[si]
 2ec:	20 66 69             	and    BYTE PTR [bp+0x69],ah
 2ef:	6c                   	ins    BYTE PTR es:[di],dx
 2f0:	65 2e 00 00          	gs add BYTE PTR cs:[bx+si],al
 2f4:	32 61 35             	xor    ah,BYTE PTR [bx+di+0x35]
 2f7:	49                   	dec    cx
 2f8:	21 2d                	and    WORD PTR [di],bp
 2fa:	60                   	pusha
 2fb:	00 50 10             	add    BYTE PTR [bx+si+0x10],dl
 2fe:	6d                   	ins    WORD PTR es:[di],dx
 2ff:	37                   	aaa
 300:	5b                   	pop    bx
 301:	37                   	aaa
 302:	24 21                	and    al,0x21
 304:	6a 37                	push   0x37
 306:	9a 38 2c 00 0c       	call   0xc00:0x2c38
 30b:	03 26 00 23          	add    sp,WORD PTR ds:0x2300
 30f:	20 31                	and    BYTE PTR [bx+di],dh
 311:	3d 53 42             	cmp    ax,0x4253
 314:	20 32                	and    BYTE PTR [bp+si],dh
 316:	3d 4d 54             	cmp    ax,0x544d
 319:	2d 33 32             	sub    ax,0x3233
 31c:	20 33                	and    BYTE PTR [bp+di],dh
 31e:	3d 47 4d             	cmp    ax,0x4d47
 321:	20 34                	and    BYTE PTR [si],dh
 323:	3d 4d 54             	cmp    ax,0x544d
 326:	2d 33 32             	sub    ax,0x3233
 329:	2b 53 42             	sub    dx,WORD PTR [bp+di+0x42]
 32c:	20 35                	and    BYTE PTR [di],dh
 32e:	3d 47 4d             	cmp    ax,0x4d47
 331:	2b 53 42             	sub    dx,WORD PTR [bp+di+0x42]
 334:	00 00                	add    BYTE PTR [bx+si],al
 336:	32 61 35             	xor    ah,BYTE PTR [bx+di+0x35]
 339:	49                   	dec    cx
 33a:	21 2d                	and    WORD PTR [di],bp
 33c:	60                   	pusha
 33d:	00 50 10             	add    BYTE PTR [bx+si+0x10],dl
 340:	6d                   	ins    WORD PTR es:[di],dx
 341:	37                   	aaa
 342:	5b                   	pop    bx
 343:	37                   	aaa
 344:	24 21                	and    al,0x21
 346:	6a 37                	push   0x37
 348:	9a 38 16 00 4e       	call   0x4e00:0x1638
 34d:	03 10                	add    dx,WORD PTR [bx+si]
 34f:	00 23                	add    BYTE PTR [bp+di],ah
 351:	20 31                	and    BYTE PTR [bx+di],dh
 353:	3d 65 6d             	cmp    ax,0x6d65
 356:	73 20                	jae    0x378
 358:	61                   	popa
 359:	6c                   	ins    BYTE PTR es:[di],dx
 35a:	6c                   	ins    BYTE PTR es:[di],dx
 35b:	20 6c 6f             	and    BYTE PTR [si+0x6f],ch
 35e:	61                   	popa
 35f:	64 00 00             	add    BYTE PTR fs:[bx+si],al
 362:	32 61 35             	xor    ah,BYTE PTR [bx+di+0x35]
 365:	49                   	dec    cx
 366:	21 2d                	and    WORD PTR [di],bp
 368:	60                   	pusha
 369:	00 50 10             	add    BYTE PTR [bx+si+0x10],dl
 36c:	6d                   	ins    WORD PTR es:[di],dx
 36d:	37                   	aaa
 36e:	5b                   	pop    bx
 36f:	37                   	aaa
 370:	24 21                	and    al,0x21
 372:	6a 37                	push   0x37
 374:	9a 38 06 00 7a       	call   0x7a00:0x638
 379:	03 01                	add    ax,WORD PTR [bx+di]
 37b:	00 20                	add    BYTE PTR [bx+si],ah
 37d:	00 32                	add    BYTE PTR [bp+si],dh
 37f:	61                   	popa
 380:	35 49 15             	xor    ax,0x1549
 383:	2b 1a                	sub    bx,WORD PTR [bp+si]
 385:	00 e5                	add    ch,ah
 387:	37                   	aaa
 388:	b0 0e                	mov    al,0xe
 38a:	c2 44 b7             	ret    0xb744
 38d:	34 be                	xor    al,0xbe
 38f:	03 1f                	add    bx,WORD PTR [bx]
 391:	49                   	dec    cx
 392:	21 2d                	and    WORD PTR [di],bp
 394:	60                   	pusha
 395:	00 50 10             	add    BYTE PTR [bx+si+0x10],dl
 398:	6d                   	ins    WORD PTR es:[di],dx
 399:	37                   	aaa
 39a:	5b                   	pop    bx
 39b:	37                   	aaa
 39c:	24 21                	and    al,0x21
 39e:	6a 37                	push   0x37
 3a0:	9a 38 0e 00 a6       	call   0xa600:0xe38
 3a5:	03 08                	add    cx,WORD PTR [bx+si]
 3a7:	00 4d 55             	add    BYTE PTR [di+0x55],cl
 3aa:	53                   	push   bx
 3ab:	49                   	dec    cx
 3ac:	43                   	inc    bx
 3ad:	20 3d                	and    BYTE PTR [di],bh
 3af:	20 00                	and    BYTE PTR [bx+si],al
 3b1:	00 4d 61             	add    BYTE PTR [di+0x61],cl
 3b4:	15 2b 1a             	adc    ax,0x1a2b
 3b7:	00 a4 60 35          	add    BYTE PTR [si+0x3560],ah
 3bb:	49                   	dec    cx
 3bc:	ec                   	in     al,dx
 3bd:	35 35 49             	xor    ax,0x4935
 3c0:	15 2b 40             	adc    ax,0x402b
 3c3:	00 e5                	add    ch,ah
 3c5:	37                   	aaa
 3c6:	b0 0e                	mov    al,0xe
 3c8:	c2 44 b7             	ret    0xb744
 3cb:	34 fa                	xor    al,0xfa
 3cd:	03 1f                	add    bx,WORD PTR [bx]
 3cf:	49                   	dec    cx
 3d0:	21 2d                	and    WORD PTR [di],bp
 3d2:	60                   	pusha
 3d3:	00 50 10             	add    BYTE PTR [bx+si+0x10],dl
 3d6:	6d                   	ins    WORD PTR es:[di],dx
 3d7:	37                   	aaa
 3d8:	5b                   	pop    bx
 3d9:	37                   	aaa
 3da:	24 21                	and    al,0x21
 3dc:	6a 37                	push   0x37
 3de:	9a 38 0c 00 e4       	call   0xe400:0xc38
 3e3:	03 06 00 45          	add    ax,WORD PTR ds:0x4500
 3e7:	4d                   	dec    bp
 3e8:	53                   	push   bx
 3e9:	20 3d                	and    BYTE PTR [di],bh
 3eb:	20 00                	and    BYTE PTR [bx+si],al
 3ed:	00 4d 61             	add    BYTE PTR [di+0x61],cl
 3f0:	15 2b 40             	adc    ax,0x402b
 3f3:	00 a4 60 35          	add    BYTE PTR [si+0x3560],ah
 3f7:	49                   	dec    cx
 3f8:	ec                   	in     al,dx
 3f9:	35 35 49             	xor    ax,0x4935
 3fc:	ce                   	into
 3fd:	19 e5                	sbb    bp,sp
 3ff:	37                   	aaa
 400:	b9 39 ce             	mov    cx,0xce39
 403:	49                   	dec    cx
 404:	00 35                	add    BYTE PTR [di],dh
 406:	70 04                	jo     0x40c
 408:	1f                   	pop    ds
 409:	49                   	dec    cx
 40a:	9a 38 36 00 10       	call   0x1000:0x3638
 40f:	04 31                	add    al,0x31
 411:	00 41 6e             	add    BYTE PTR [bx+di+0x6e],al
 414:	20 65 72             	and    BYTE PTR [di+0x72],ah
 417:	72 6f                	jb     0x488
 419:	72 20                	jb     0x43b
 41b:	6f                   	outs   dx,WORD PTR ds:[si]
 41c:	63 63 75             	arpl   WORD PTR [bp+di+0x75],sp
 41f:	72 72                	jb     0x493
 421:	65 64 20 74 72       	gs and BYTE PTR fs:[si+0x72],dh
 426:	79 69                	jns    0x491
 428:	6e                   	outs   dx,BYTE PTR ds:[si]
 429:	67 20 74 6f 20       	and    BYTE PTR [edi+ebp*2+0x20],dh
 42e:	77 72                	ja     0x4a2
 430:	69 74 65 20 74       	imul   si,WORD PTR [si+0x65],0x7420
 435:	6f                   	outs   dx,WORD PTR ds:[si]
 436:	20 66 69             	and    BYTE PTR [bp+0x69],ah
 439:	6c                   	ins    BYTE PTR es:[di],dx
 43a:	65 20 70 6d          	and    BYTE PTR gs:[bx+si+0x6d],dh
 43e:	32 2e 62 61          	xor    ch,BYTE PTR ds:0x6162
 442:	74 00                	je     0x444
 444:	21 2d                	and    WORD PTR [di],bp
 446:	54                   	push   sp
 447:	00 21                	add    BYTE PTR [bx+di],ah
 449:	2d 58 00             	sub    ax,0x58
 44c:	df 40 21             	fild   WORD PTR [bx+si+0x21]
 44f:	2d 5c 00             	sub    ax,0x5c
 452:	df 40 50             	fild   WORD PTR [bx+si+0x50]
 455:	10 9a 38 0c          	adc    BYTE PTR [bp+si+0xc38],bl
 459:	00 5c 04             	add    BYTE PTR [si+0x4],bl
 45c:	06                   	push   es
 45d:	00 45 72             	add    BYTE PTR [di+0x72],al
 460:	72 6f                	jb     0x4d1
 462:	72 21                	jb     0x485
 464:	00 00                	add    BYTE PTR [bx+si],al
 466:	f4                   	hlt
 467:	52                   	push   dx
 468:	1f                   	pop    ds
 469:	49                   	dec    cx
 46a:	35 0e 35             	xor    ax,0x350e
 46d:	49                   	dec    cx
 46e:	ec                   	in     al,dx
 46f:	35 35 49             	xor    ax,0x4935
 472:	21 2d                	and    WORD PTR [di],bp
 474:	60                   	pusha
 475:	00 50 10             	add    BYTE PTR [bx+si+0x10],dl
 478:	6d                   	ins    WORD PTR es:[di],dx
 479:	37                   	aaa
 47a:	31 36 01 00          	xor    WORD PTR ds:0x1,si
 47e:	35 49 b1             	xor    ax,0xb149
 481:	67 15 4a 61          	addr32 adc ax,0x614a
 485:	4b                   	dec    bx
 486:	7c 00                	jl     0x488
 488:	00 00                	add    BYTE PTR [bx+si],al
 48a:	58                   	pop    ax
 48b:	4b                   	dec    bx
 48c:	10 00                	adc    BYTE PTR [bx+si],al
 48e:	00 00                	add    BYTE PTR [bx+si],al
 490:	6a 37                	push   0x37
 492:	35 49 9a             	xor    ax,0x9a49
 495:	38 26 00 9a          	cmp    BYTE PTR ds:0x9a00,ah
 499:	04 20                	add    al,0x20
 49b:	00 49 6e             	add    BYTE PTR [bx+di+0x6e],cl
 49e:	73 74                	jae    0x514
 4a0:	61                   	popa
 4a1:	6c                   	ins    BYTE PTR es:[di],dx
 4a2:	6c                   	ins    BYTE PTR es:[di],dx
 4a3:	61                   	popa
 4a4:	74 69                	je     0x50f
 4a6:	6f                   	outs   dx,WORD PTR ds:[si]
 4a7:	6e                   	outs   dx,BYTE PTR ds:[si]
 4a8:	20 68 61             	and    BYTE PTR [bx+si+0x61],ch
 4ab:	73 20                	jae    0x4cd
 4ad:	62 65 65             	bound  sp,DWORD PTR [di+0x65]
 4b0:	6e                   	outs   dx,BYTE PTR ds:[si]
 4b1:	20 63 6f             	and    BYTE PTR [bp+di+0x6f],ah
 4b4:	6d                   	ins    WORD PTR es:[di],dx
 4b5:	70 6c                	jo     0x523
 4b7:	65 74 65             	gs je  0x51f
 4ba:	64 21 00             	and    WORD PTR fs:[bx+si],ax
 4bd:	00 21                	add    BYTE PTR [bx+di],ah
 4bf:	2d 54 00             	sub    ax,0x54
 4c2:	50                   	push   ax
 4c3:	10 9a 38 0a          	adc    BYTE PTR [bp+si+0xa38],bl
 4c7:	00 ca                	add    dl,cl
 4c9:	04 05                	add    al,0x5
 4cb:	00 44 6f             	add    BYTE PTR [si+0x6f],al
 4ce:	6e                   	outs   dx,BYTE PTR ds:[si]
 4cf:	65 21 00             	and    WORD PTR gs:[bx+si],ax
 4d2:	f4                   	hlt
 4d3:	52                   	push   dx
 4d4:	35 49 35             	xor    ax,0x3549
 4d7:	0e                   	push   cs
 4d8:	4b                   	dec    bx
 4d9:	49                   	dec    cx
 4da:	d9 65 5e             	fldenv [di+0x5e]
 4dd:	0e                   	push   cs
 4de:	5b                   	pop    bx
 4df:	0e                   	push   cs

; ===== NE CODE SEGMENT 13 =====
; File offset 0x4900; length 0x28; flags 0x1C10; allocation 0x28; segment-relative entry offset 0x10 if this is the entry segment.
Disassembly of section .data:

00000000 <.data>:
   0:	35 49 35             	xor    ax,0x3549
   3:	0e                   	push   cs
   4:	4b                   	dec    bx
   5:	49                   	dec    cx
   6:	d9 65 5e             	fldenv [di+0x5e]
   9:	0e                   	push   cs
   a:	5b                   	pop    bx
   b:	0e                   	push   cs
   c:	35 49 b1             	xor    ax,0xb149
   f:	67 15 4a 61          	addr32 adc ax,0x614a
  13:	4b                   	dec    bx
  14:	7c 00                	jl     0x16
  16:	00 00                	add    BYTE PTR [bx+si],al
  18:	58                   	pop    ax
  19:	4b                   	dec    bx
  1a:	10 00                	adc    BYTE PTR [bx+si],al
  1c:	00 00                	add    BYTE PTR [bx+si],al
  1e:	6a 37                	push   0x37
  20:	4b                   	dec    bx
  21:	49                   	dec    cx
  22:	d9 65 5e             	fldenv [di+0x5e]
  25:	0e                   	push   cs
  26:	5b                   	pop    bx
  27:	0e                   	push   cs
