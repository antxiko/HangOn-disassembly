; ==========================================================================
; Hang-On - ROM de 32 KB
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x04000


; ----------------------------------------------------------------------
; Direcciones que solo aparecen como VALOR -en un `ld`, no en
; un salto-: son punteros que el codigo se pasa o numeros que
; casualmente coinciden con una direccion. No hay nada que
; trazar en ellas; el equ existe para que el listado ensamble.
; ----------------------------------------------------------------------
l846fh:	equ 0x0846f

; ----------------------------------------------------------------------
; DATOS cabecera: Cabecera del cartucho: "AB" e INIT en 0x4010
;   0x4000..0x4010  (16 bytes)

; ----------------------------------------------------------------------
; =====  Cabecera del cartucho y arranque  =====
; ----------------------------------------------------------------------
DATA_cabecera:
	defb 041h,042h,010h,040h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4000  AB.@............

; ======================================================================
; CODIGO 0x4010..0x415c  (332 bytes)
; ======================================================================


arranque:		; INIT: copia rutinas a la RAM, limpia, enciende la otra mitad del cartucho y entra en el bucle
	di			;4010   ; nada de interrupciones hasta tener la pantalla
	ld sp,0e400h		;4011   ; la pila, debajo de las rutinas que se copian a 0xE800
	im 1		;4014   ; la BIOS atiende la interrupcion en 0x38
	ld a,0c3h		;4016   ; 0xC3 es jp
	ld (0fd9ah),a		;4018   ; el gancho H.KEYI, que la BIOS llama en cada interrupcion
	ld hl,041e5h		;401b   ; a donde salta
	ld (0fd9bh),hl		;401e
	ld hl,042b7h		;4021   ; cinco trozos de codigo pasan a la RAM: alli se les puede cambiar el puerto del VDP
	ld de,0ec00h		;4024   ; las rutinas de VRAM, a 0xEC00
	ld bc,00045h		;4027   ; 69 bytes
	ldir		;402a
	ld hl,070bfh		;402c   ; la que pinta la puntuacion, a 0xEC45
	ld de,0ec45h		;402f
	ld bc,00039h		;4032   ; 57 bytes
	ldir		;4035
	ld hl,05a19h		;4037   ; la que pinta los bordes de la carretera, a 0xEC7E
	ld de,0ec7eh		;403a
	ld bc,002e6h		;403d   ; 742 bytes
	ldir		;4040
	ld hl,074b5h		;4042   ; las dos del horizonte, a 0xE800 y 0xE818
	ld de,0e800h		;4045
	ld bc,00018h		;4048   ; 24 bytes
	ldir		;404b
	ld hl,07655h		;404d
	ld de,0e818h		;4050
	ld bc,000a8h		;4053   ; 168 bytes
	ldir		;4056
	ld a,(00007h)		;4058   ; el puerto de lectura del VDP que dice la BIOS (0x0007)...
	ld (0ec0dh),a		;405b   ; ...se escribe dentro del codigo copiado, en cada out de datos
	ld (0ec1ah),a		;405e   ; el de 0x42D0
	ld (0ec2bh),a		;4061   ; el de 0x42E1
	ld (0ec3eh),a		;4064   ; el de 0x42F4
	ld (0ec70h),a		;4067   ; el de 0x70E9
	ld (0ecech),a		;406a   ; los de la rutina de la carretera
	ld (0ed02h),a		;406d   ; el de 0x5A9C
	ld (0ed81h),a		;4070   ; el de 0x5B1B
	ld (0ed9ah),a		;4073   ; el de 0x5B34
	ld (0edb0h),a		;4076   ; el de 0x5B4A
	ld (0edc8h),a		;4079   ; el de 0x5B62
	ld (0edddh),a		;407c   ; el de 0x5B77
	ld (0edf7h),a		;407f   ; el de 0x5B91
	ld (0ee4ch),a		;4082   ; el de 0x5BE6
	ld (0ee62h),a		;4085   ; el de 0x5BFC
	ld (0eee1h),a		;4088   ; el de 0x5C7B
	ld (0eefah),a		;408b   ; el de 0x5C94
	ld (0ef10h),a		;408e   ; el de 0x5CAA
	ld (0ef28h),a		;4091   ; el de 0x5CC2
	ld (0ef3dh),a		;4094   ; el de 0x5CD7
	ld (0ef57h),a		;4097   ; el de 0x5CF1
	ld (0e80ah),a		;409a   ; los de las rutinas del horizonte
	ld (0e836h),a		;409d   ; el de 0x7672
	ld (0e899h),a		;40a0   ; el de 0x76D5
	ld (0e8bah),a		;40a3   ; el de 0x76F6
	inc a			;40a6   ; y el siguiente es el puerto de ordenes
	ld (0ec02h),a		;40a7   ; lo mismo con los out de direccion
	ld (0ec05h),a		;40aa   ; el de 0x42BB
	ld (0ece6h),a		;40ad   ; el de 0x5A80
	ld (0ece9h),a		;40b0   ; el de 0x5A83
	ld (0ecfch),a		;40b3   ; el de 0x5A96
	ld (0ecffh),a		;40b6   ; el de 0x5A99
	ld (0ed7bh),a		;40b9   ; el de 0x5B15
	ld (0ed7eh),a		;40bc   ; el de 0x5B18
	ld (0ed92h),a		;40bf   ; el de 0x5B2C
	ld (0ed95h),a		;40c2   ; el de 0x5B2F
	ld (0eda5h),a		;40c5   ; el de 0x5B3F
	ld (0eda8h),a		;40c8   ; el de 0x5B42
	ld (0edc2h),a		;40cb   ; el de 0x5B5C
	ld (0edc5h),a		;40ce   ; el de 0x5B5F
	ld (0edd2h),a		;40d1   ; el de 0x5B6C
	ld (0edd5h),a		;40d4   ; el de 0x5B6F
	ld (0edefh),a		;40d7   ; el de 0x5B89
	ld (0edf2h),a		;40da   ; el de 0x5B8C
	ld (0ee46h),a		;40dd   ; el de 0x5BE0
	ld (0ee49h),a		;40e0   ; el de 0x5BE3
	ld (0ee5ch),a		;40e3   ; el de 0x5BF6
	ld (0ee5fh),a		;40e6   ; el de 0x5BF9
	ld (0eedbh),a		;40e9   ; el de 0x5C75
	ld (0eedeh),a		;40ec   ; el de 0x5C78
	ld (0eef2h),a		;40ef   ; el de 0x5C8C
	ld (0eef5h),a		;40f2   ; el de 0x5C8F
	ld (0ef05h),a		;40f5   ; el de 0x5C9F
	ld (0ef08h),a		;40f8   ; el de 0x5CA2
	ld (0ef22h),a		;40fb   ; el de 0x5CBC
	ld (0ef25h),a		;40fe   ; el de 0x5CBF
	ld (0ef32h),a		;4101   ; el de 0x5CCC
	ld (0ef35h),a		;4104   ; el de 0x5CCF
	ld (0ef4fh),a		;4107   ; el de 0x5CE9
	ld (0ef52h),a		;410a   ; el de 0x5CEC
	ld hl,0e000h		;410d   ; variables 0xE000 a 0xE3FF
	ld de,0e001h		;4110   ; el byte siguiente
	ld bc,003ffh		;4113   ; 1023 bytes
	ld (hl),l			;4116   ; L vale cero: se borra con el mismo
	ldir		;4117
	ld de,08182h		;4119   ; registro 1 con 0x82: pantalla apagada
	call 0ec00h		;411c   ; pon_direccion (42b7)
	call 0003bh		;411f   ; BIOS INITIO - Initialises the device
	call 00138h		;4122   ; BIOS RSLREG - Reads the primary slot register | que ranura hay puesta en cada pagina
	rrca			;4125   ; los bits 2 y 3, los de la pagina 1: la del cartucho
	rrca			;4126   ; dos bits a la derecha
	and 003h		;4127   ; se quedan en 0 a 3
	ld c,a			;4129   ; indice de la ranura
	ld b,000h		;412a   ; BC = el indice
	ld hl,0fcc1h		;412c   ; EXPTBL: el bit 7 dice si esa ranura esta ampliada
	add hl,bc			;412f
	or (hl)			;4130   ; la ranura, con ese bit
	ld c,a			;4131   ; a C, para juntarle la subranura
	inc hl			;4132   ; cuatro mas alla: SLTTBL, el registro de subranuras
	inc hl			;4133
	inc hl			;4134
	inc hl			;4135
	ld a,(hl)			;4136   ; las cuatro subranuras puestas, dos bits por pagina
	and 0c0h		;4137   ; FALLO: los bits 6 y 7 son la subranura de la pagina 3; la del cartucho va en el 2 y el 3 (0x0C)
	or c			;4139   ; ENASLT solo mira los bits 2 y 3, asi que pide siempre la subranura 0
	ld hl,08000h		;413a   ; la mitad de arriba del cartucho, 0x8000
	call 00024h		;413d   ; BIOS ENASLT - Switches to specified slot and page definitively
	call calla_psg		;4140   ; el PSG, mudo
	call pon_vdp		;4143
	call espera_larga		;4146
	xor a			;4149   ; estado 0: el rotulo de Sega
	ld (0e013h),a		;414a   ; estado; bit 7, ya se ha entrado
bucle_principal:		; Una y otra vez, la rutina del estado que diga 0xE013
	ld hl,0e013h		;414d   ; estado; bit 7, ya se ha entrado
	ld a,(hl)			;4150   ; el estado
	and 007h		;4151   ; el bit 7 solo dice que ya se ha entrado
	exx			;4153   ; HL' queda apuntando al estado: cada rutina empieza con exx
	ld hl,0415ch		;4154   ; tabla estados
	call salta_tabla		;4157   ; y a la rutina
	jr bucle_principal		;415a

; ----------------------------------------------------------------------
; DATOS tabla_estados: Rotulo de Sega, menu, muestra, partida, meta y fin de
;   la partida
;   0x415c..0x4168  (12 bytes)
DATA_tabla_estados:
	defw 04460h,047f2h,05813h,04bech,08ba4h,08b63h	; 415c

; ======================================================================
; CODIGO 0x4168..0x41d2  (106 bytes)
; ======================================================================


pon_letras:		; Sube las letras y sus colores a los tres tercios de la pantalla
	ld hl,041d2h		;4168   ; los dibujos: tres copias
	call sube_lista		;416b
	ld de,06100h		;416e   ; y los colores
	call colores_letras		;4171
	ld de,06900h		;4174   ; colores del tercio 2, caracter 20
	call colores_letras		;4177
	ld de,07100h		;417a   ; colores del tercio 3, caracter 20
colores_letras:		; Colores de los caracteres 20 a 8F en un tercio
	ld bc,00008h		;417d   ; el espacio
	ld hl,(0b0a5h)		;4180   ; un solo byte repetido
	call 0ec34h		;4183   ; llena_vram (42eb)
	ld bc,00008h		;4186   ; 8 bytes
	ld l,h			;4189   ; el segundo byte, repetido otras ocho veces
	call 0ec37h		;418a   ; llena_seguido (42ee)
	ld hl,0b0a7h		;418d
	ld bc,00050h		;4190   ; 80 bytes tal cual
	call 0ec12h		;4193   ; copia_seguida (42c9)
	ld bc,00020h		;4196   ; el resto, por tramos de un solo color
	ld hl,(0b0f7h)		;4199
	call 0ec37h		;419c   ; llena_seguido (42ee)
	ld bc,00050h		;419f   ; 80 bytes
	ld l,h			;41a2
	call 0ec37h		;41a3   ; llena_seguido (42ee)
	ld hl,0b0f9h		;41a6
	ld bc,00030h		;41a9   ; 48 bytes
	call 0ec12h		;41ac   ; copia_seguida (42c9)
	ld bc,00190h		;41af   ; 400 bytes
	ld hl,(0b129h)		;41b2
	call 0ec37h		;41b5   ; llena_seguido (42ee)
	ld bc,00068h		;41b8   ; 104 bytes
	ld l,h			;41bb
	call 0ec37h		;41bc   ; llena_seguido (42ee)
	ld bc,00088h		;41bf   ; 136 bytes
	ld hl,(0b12bh)		;41c2
	jp 0ec37h		;41c5   ; llena_seguido (42ee)
lee_palabra:		; HL = palabra numero A de la tabla HL
	add a,a			;41c8   ; dos bytes por palabra
	ld e,a			;41c9
	ld d,000h		;41ca
	add hl,de			;41cc   ; la entrada que toca
	ld a,(hl)			;41cd   ; el puntero, byte bajo
	inc hl			;41ce
	ld h,(hl)			;41cf   ; y alto
	ld l,a			;41d0
	ret			;41d1

; ----------------------------------------------------------------------
; DATOS lista_letras: Tres subidas de 0x380 bytes desde 0xAD25: caracteres 20
;   a 8F de cada tercio
;   0x41d2..0x41e5  (19 bytes)
DATA_lista_letras:
	defb 003h	; 41d2
	defb 000h,041h	; 41d3
	defb 080h	; 41d5
	defb 003h	; 41d6
	defw 0ad25h	; 41d7  -> DATA_letras
	defb 000h,049h	; 41d9
	defb 080h	; 41db
	defb 003h	; 41dc
	defw 0ad25h	; 41dd  -> DATA_letras
	defb 000h,051h	; 41df
	defb 080h	; 41e1
	defb 003h	; 41e2
	defw 0ad25h	; 41e3  -> DATA_letras

; ======================================================================
; CODIGO 0x41e5..0x433f  (346 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; =====  La interrupcion: lee el mando y mueve la partida  =====
; ----------------------------------------------------------------------
interrupcion:		; Gancho H.KEYI: aqui corre casi todo el juego, una vez por cuadro
	ld bc,(00007h)		;41e5   ; el puerto de ordenes del VDP
	inc c			;41e9   ; el de ordenes, uno mas alla
	ld hl,0e000h		;41ea   ; copia del registro 1 del VDP
	res 5,(hl)		;41ed   ; registro 1 sin el bit 5: que no se pida otra mientras dura esta
	ld a,(hl)			;41ef
	out (c),a		;41f0
	ld a,081h		;41f2   ; es el registro 1
	out (c),a		;41f4
	call 0013eh		;41f6   ; BIOS RDVDP - Reads VDP status register | leer el estado del VDP quita el aviso
	call lee_mando		;41f9
	ld hl,0e005h		;41fc   ; cuadros desde la ultima pausa
	ld a,(hl)			;41ff
	cp 0f0h		;4200   ; el contador de la pausa se queda en 240
	jr nc,L_4205		;4202
	inc (hl)			;4204
L_4205:
	dec hl			;4205
	ld a,(hl)			;4206   ; 0xE004
	or a			;4207   ; en pausa?
	jp nz,en_pausa		;4208
	call sube_sprites		;420b   ; primero los sprites, con la pantalla aun sin pintar
	call pinta_letrero		;420e
	ld a,(0e020h)		;4211   ; lo que pide el bucle principal
	rrca			;4214   ; al acarreo, el bit 1
	rrca			;4215
	push af			;4216
	call c,corre_colores		;4217   ; bit 1: los colores del rotulo de Sega
	pop af			;421a
	rrca			;421b   ; el bit 2
	push af			;421c
	call c,repinta_nivel		;421d   ; bit 2: la cifra del nivel
	pop af			;4220
	rrca			;4221
	ld a,(0e013h)		;4222   ; el estado, sin el bit de "ya se ha entrado"
	and 07fh		;4225   ; sin el bit 7
	cp 004h		;4227   ; 4: la meta
	jp z,cuadro_meta		;4229
	cp 005h		;422c   ; 5: fin de la partida
	jp z,cuadro_fin		;422e
	cp 003h		;4231   ; 3: partida
	jp z,cuadro_partida		;4233
	cp 002h		;4236   ; 2: muestra
	jp nz,cuadro_sonido		;4238
	call boton_muestra		;423b   ; en la muestra, los botones salen de una lista
cuadro_partida:		; Todo lo que se mueve en una partida
	call mira_semaforos		;423e
	ld a,(0e060h)		;4241   ; pasos que le quedan al semaforo
	or a			;4244   ; mientras duran los semaforos no se mueve nada mas
	jp nz,cuadro_sonido		;4245
	call sube_puerta		;4248
	call saca_borde		;424b
	call pasa_control		;424e
	call pasa_meta		;4251
	call parpadea_letrero		;4254
	call saca_rivales		;4257
	call giran_ruedas_rival		;425a
	call giran_ruedas_jugador		;425d
	call mueve_objetos		;4260
	call corre_fondo		;4263
	jp pinta_marcador		;4266
cuadro_meta:		; En la meta siguen el horizonte y las motos
	call corre_nubes		;4269
cuadro_fin:		; En el fin de la partida, solo las motos
	call mueve_objetos		;426c
pinta_marcador:		; Distancia, puntos, velocidad, tiempo y marcha
	call pinta_distancia		;426f
	call 0ec45h		;4272   ; refresca_puntos (70bf)
	call pinta_velocidad		;4275
	call pinta_tiempo		;4278
	call pinta_marcha		;427b
cuadro_sonido:		; El sonido, siempre
	call sonido		;427e
sale_interrupcion:		; Avisa al bucle principal y devuelve los registros
	xor a			;4281   ; a cero: el bucle principal ve que ha pasado un cuadro
	ld (0e020h),a		;4282   ; lo que se le pide a la interrupcion
	di			;4285
	ld bc,(00007h)		;4286   ; el puerto del VDP que dice la BIOS
	inc c			;428a   ; el de ordenes, uno mas alla
	ld hl,0e000h		;428b   ; copia del registro 1 del VDP
	set 5,(hl)		;428e   ; vuelve a pedir interrupciones
	ld a,(hl)			;4290
	out (c),a		;4291
	ld a,081h		;4293   ; es el registro 1
	out (c),a		;4295
	pop af			;4297   ; se tira la vuelta a la BIOS y se sacan sus registros de la pila
	pop ix		;4298
	pop iy		;429a
	pop af			;429c
	pop bc			;429d
	pop de			;429e
	pop hl			;429f
	ex af,af'			;42a0
	exx			;42a1
	pop af			;42a2
	pop bc			;42a3
	pop de			;42a4
	pop hl			;42a5
	ei			;42a6   ; y directo a donde estuviera el programa
	ret			;42a7
en_pausa:		; En pausa: el PSG mudo y nada mas
	call calla_psg		;42a8   ; que no suene nada mientras
	jr sale_interrupcion		;42ab
pide_y_espera:		; Deja en 0xE020 lo que quiere que haga la interrupcion y la espera
	ld (0e020h),a		;42ad   ; lo que se le pide a la interrupcion
espera_cuadro:		; Hasta que la interrupcion ponga 0xE020 a cero
	ld a,(0e020h)		;42b0   ; lo que se le pide a la interrupcion
	or a			;42b3
	jr nz,espera_cuadro		;42b4
	ret			;42b6

; ----------------------------------------------------------------------
; =====  Rutinas de VRAM: corren copiadas en 0xEC00  =====
; ----------------------------------------------------------------------
pon_direccion:		; Manda DE al puerto de ordenes del VDP
	ld a,e			;42b7
	out (0bfh),a		;42b8
	ld a,d			;42ba
	out (0bfh),a		;42bb
	ret			;42bd
escribe_byte:		; A en la VRAM, en DE
	push af			;42be
	call 0ec00h		;42bf   ; pon_direccion (42b7)
	pop af			;42c2
	out (0beh),a		;42c3   ; el octeto, por el puerto de datos
	ret			;42c5
copia_a_vram:		; BC bytes de HL a la VRAM, en DE
	call 0ec00h		;42c6   ; pon_direccion (42b7)
copia_seguida:		; Lo mismo, donde se quedo la direccion
	ld a,c			;42c9   ; si C no es cero hay una tanda de mas
	or a			;42ca
	jr z,L_42CE		;42cb
	inc b			;42cd
L_42CE:
	ld a,b			;42ce   ; vueltas de 256
	ld b,c			;42cf
	ld c,0beh		;42d0   ; el puerto de datos del VDP
copia_seguida_1:		; Un byte y una espera de push y pop para el VDP
	outi		;42d2
	push af			;42d4   ; espera al VDP
	pop af			;42d5
	jp nz,0ec1bh		;42d6   ; copia_seguida_1 (42d2)
	dec a			;42d9   ; quedan tandas de 256?
	jp nz,0ec1bh		;42da   ; copia_seguida_1 (42d2)
	ret			;42dd
copia_corta:		; B bytes de HL a la VRAM, en DE
	call 0ec00h		;42de   ; pon_direccion (42b7)
copia_corta_seguida:		; B bytes, donde se quedo la direccion
	ld c,0beh		;42e1
copia_corta_1:		; Un byte y su espera
	outi		;42e3
	push af			;42e5   ; espera al VDP
	pop af			;42e6
	jp nz,0ec2ch		;42e7   ; copia_corta_1 (42e3)
	ret			;42ea
llena_vram:		; BC veces L en la VRAM, desde DE
	call 0ec00h		;42eb   ; pon_direccion (42b7)
llena_seguido:		; BC veces L, donde se quedo la direccion
	ld a,c			;42ee
	or a			;42ef
	jr z,llena_1		;42f0
	inc b			;42f2
llena_1:		; Un byte
	ld a,l			;42f3
	out (0beh),a		;42f4   ; el octeto, por el puerto de datos
	dec c			;42f6
	jr nz,llena_1		;42f7
	djnz llena_1		;42f9
	ret			;42fb
quita_sprites:		; La tabla de sprites entera con Y = 0xE0: fuera de la pantalla
	ld de,07b00h		;42fc   ; tabla de sprites
	ld bc,00080h		;42ff   ; 128 bytes
	ld l,0e0h		;4302
	call 0ec00h		;4304   ; pon_direccion (42b7)
	jp 0ec37h		;4307   ; llena_seguido (42ee)
borra_pantalla:		; Los 768 nombres con el caracter 20
	ld l,020h		;430a
llena_pantalla:		; Los 768 nombres con el caracter L
	ld de,07800h		;430c   ; fila 0, columna 0
	ld bc,00300h		;430f   ; 768 bytes
	call 0ec00h		;4312   ; pon_direccion (42b7)
	jp 0ec37h		;4315   ; llena_seguido (42ee)
pinta_bloque:		; B filas de C caracteres, de HL a la VRAM en DE
	push bc			;4318
	call 0ec00h		;4319   ; pon_direccion (42b7)
	ld b,c			;431c
	ld a,(00007h)		;431d   ; el puerto del VDP que dice la BIOS
	ld c,a			;4320   ; el puerto de datos, en C
pinta_bloque_1:		; Un caracter
	outi		;4321
	push af			;4323   ; espera al VDP
	pop af			;4324
	jp nz,pinta_bloque_1		;4325
	ex de,hl			;4328   ; la fila de abajo
	ld bc,00020h		;4329
	add hl,bc			;432c
	ex de,hl			;432d
	pop bc			;432e
	djnz pinta_bloque		;432f
	ret			;4331

; ----------------------------------------------------------------------
; =====  Los sprites, en cuatro ordenes distintos  =====
; ----------------------------------------------------------------------
sube_sprites:		; Copia la tabla de 0xE100 a la VRAM; cada cuadro empieza por un sitio, para que los que sobran en una linea parpadeen por turnos
	ld hl,0e04dh		;4332   ; a que orden de sprites le toca
	ld a,(hl)			;4335
	inc (hl)			;4336   ; el cuadro que viene, otro orden
	and 003h		;4337   ; cuatro ordenes
	ld hl,0433fh		;4339   ; tabla ordenes: Las cuatro rutinas
	jp salta_tabla		;433c   ; y a la rutina

; ----------------------------------------------------------------------
; DATOS tabla_ordenes: Las cuatro rutinas
;   0x433f..0x4347  (8 bytes)
DATA_tabla_ordenes:
	defw 04347h,04356h,0436eh,04386h	; 433f  -> orden_0 orden_1 orden_2 orden_3

; ======================================================================
; CODIGO 0x4347..0x43b1  (106 bytes)
; ======================================================================


orden_0:		; Del primero al ultimo
	ld hl,0e100h		;4347   ; los sprites
	ld de,07b00h		;434a   ; tabla de sprites
	ld bc,00080h		;434d   ; 128 bytes
	call 0ec00h		;4350   ; pon_direccion (42b7)
	jp 0ec12h		;4353   ; copia_seguida (42c9)
orden_1:		; Empieza por el sprite 8 y acaba con los ocho primeros
	ld hl,0e120h		;4356   ; desde el sprite 8
	ld de,07b00h		;4359   ; tabla de sprites
	ld bc,00060h		;435c   ; 96 bytes
	call 0ec00h		;435f   ; pon_direccion (42b7)
	call 0ec12h		;4362   ; copia_seguida (42c9)
	ld hl,0e100h		;4365   ; los sprites
	ld bc,00020h		;4368   ; 32 bytes
	jp 0ec12h		;436b   ; copia_seguida (42c9)
orden_2:		; Empieza por el sprite 18
	ld hl,0e148h		;436e   ; desde el 18
	ld de,07b00h		;4371   ; tabla de sprites
	ld bc,00038h		;4374   ; 56 bytes
	call 0ec00h		;4377   ; pon_direccion (42b7)
	call 0ec12h		;437a   ; copia_seguida (42c9)
	ld hl,0e100h		;437d   ; los sprites
	ld bc,00048h		;4380   ; 72 bytes
	jp 0ec12h		;4383   ; copia_seguida (42c9)
orden_3:		; Empieza por el sprite 27
	ld hl,0e16ch		;4386   ; desde el 27
	ld de,07b00h		;4389   ; tabla de sprites
	ld bc,00014h		;438c   ; 20 bytes
	call 0ec00h		;438f   ; pon_direccion (42b7)
	call 0ec12h		;4392   ; copia_seguida (42c9)
	ld hl,0e100h		;4395   ; los sprites
	ld bc,0006ch		;4398   ; 108 bytes
	jp 0ec12h		;439b   ; copia_seguida (42c9)

; ----------------------------------------------------------------------
; =====  El VDP, esperas y el mando  =====
; ----------------------------------------------------------------------
pon_vdp:		; Los ocho registros del VDP
	ld hl,043b1h		;439e   ; valores vdp
	ld bc,(00007h)		;43a1   ; el puerto del VDP que dice la BIOS
	inc c			;43a5   ; el de ordenes, uno mas alla
	ld b,010h		;43a6
	otir		;43a8   ; dato, registro, dato, registro...
	ld a,(043b3h)		;43aa   ; el valor del registro 1 se guarda: luego hay que tocarle bits
	ld (0e000h),a		;43ad   ; copia del registro 1 del VDP
	ret			;43b0

; ----------------------------------------------------------------------
; DATOS valores_vdp: Ocho parejas (valor, 0x80 + registro): SCREEN 2, nombres
;   en 0x3800, colores en 0x2000, patrones en 0, atributos de sprite en
;   0x3B00, patrones de sprite en 0x1800; sprites de 16 x 16
;   0x43b1..0x43c1  (16 bytes)
DATA_valores_vdp:
	defb 002h,080h	; 43b1
	defb 0a2h,081h	; 43b3
	defb 00eh,082h	; 43b5
	defb 0ffh,083h	; 43b7
	defb 003h,084h	; 43b9
	defb 076h,085h	; 43bb
	defb 003h,086h	; 43bd
	defb 000h,087h	; 43bf

; ======================================================================
; CODIGO 0x43c1..0x44fc  (315 bytes)
; ======================================================================


espera_larga:		; Una espera de 20 vueltas
	ld b,014h		;43c1
espera_b:		; Una espera de B vueltas
	ld de,0ffffh		;43c3   ; menos uno
espera_1:		; Resta de uno en uno desde 0x39DE
	ld hl,039deh		;43c6   ; 14814
espera_2:		; 14814 vueltas
	add hl,de			;43c9
	jr c,espera_2		;43ca
	djnz espera_1		;43cc
	ret			;43ce
apaga_pantalla:		; Quita el bit 6 del registro 1
	ld a,(0e000h)		;43cf   ; copia del registro 1 del VDP
	and 0bfh		;43d2   ; fuera el bit 6: no se ve nada
	jr guarda_r1		;43d4
enciende_pantalla:		; Pone el bit 6 del registro 1
	ld a,(0e000h)		;43d6   ; copia del registro 1 del VDP
	or 040h		;43d9   ; bit 6: se ve
guarda_r1:		; Lo guarda y lo manda
	ld (0e000h),a		;43db   ; copia del registro 1 del VDP
	ld e,a			;43de
	ld d,081h		;43df
	jp 0ec00h		;43e1   ; pon_direccion (42b7)
lee_mando:		; Cursores, ESPACIO y GRAPH del teclado mas el mando del puerto 1, todo en 0xE002
	ld a,008h		;43e4   ; fila 8 del teclado: cursores y ESPACIO
	call 00141h		;43e6   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	ld b,0ffh		;43e9   ; a uno, nada pulsado
	bit 5,a		;43eb   ; arriba
	jp nz,mira_abajo		;43ed
	res 0,b		;43f0   ; bit 0: arriba
mira_abajo:		; Bit 1: abajo
	bit 6,a		;43f2   ; abajo
	jp nz,mira_izquierda		;43f4
	res 1,b		;43f7
mira_izquierda:		; Bit 2: izquierda
	bit 4,a		;43f9   ; izquierda
	jp nz,mira_derecha		;43fb
	res 2,b		;43fe
mira_derecha:		; Bit 3: derecha
	bit 7,a		;4400   ; derecha
	jp nz,mira_mando		;4402
	res 3,b		;4405
mira_mando:		; El registro 14 del PSG, con el puerto 1 elegido
	ld e,08fh		;4407   ; 0x8F: puerto 1 y los botones como entradas
	ld a,00fh		;4409   ; registro 15 del PSG
	call 00093h		;440b   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,00eh		;440e   ; registro 14
	call 00096h		;4410   ; BIOS RDPSG - Reads value from PSG-register
	or 0c0h		;4413   ; seis bits: direcciones y dos botones
	and b			;4415   ; mezcla: vale cualquiera de los dos
	ld b,a			;4416
	ld a,008h		;4417   ; fila 8 otra vez
	call 00141h		;4419   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	bit 0,a		;441c   ; ESPACIO
	jp nz,mira_graph		;441e
	res 5,b		;4421   ; bit 5: igual que el segundo boton del mando
mira_graph:		; Fila 6 del teclado
	ld a,006h		;4423   ; fila 6
	call 00141h		;4425   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	bit 2,a		;4428   ; GRAPH
	jp nz,mira_stop		;442a
	res 4,b		;442d   ; bit 4: igual que el primer boton
mira_stop:		; Fila 7 del teclado
	ld a,007h		;442f   ; fila 7
	call 00141h		;4431   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	bit 4,a		;4434   ; STOP
	jp nz,guarda_mando		;4436
	ld a,(0e013h)		;4439   ; estado; bit 7, ya se ha entrado
	cp 083h		;443c   ; la pausa solo en la partida, no en la muestra
	jp nz,guarda_mando		;443e
	ld a,(0e005h)		;4441   ; cuadros desde la ultima pausa
	cp 010h		;4444   ; al menos 16 cuadros desde la ultima vez
	jp c,guarda_mando		;4446
	xor a			;4449
	ld (0e005h),a		;444a   ; cuadros desde la ultima pausa
	ld a,(0e004h)		;444d   ; en pausa
	cpl			;4450   ; pone o quita la pausa
	ld (0e004h),a		;4451   ; en pausa
guarda_mando:		; Lo pulsado, y lo recien pulsado en 0xE003
	ld hl,0e002h		;4454   ; botones pulsados: 0 arriba, 1 abajo, 2 izquierda, 3 derecha, 4 freno, 5 gas
	ld a,b			;4457   ; lo de ahora
	cpl			;4458   ; ahora un 1 es pulsado
	ld b,a			;4459
	xor (hl)			;445a   ; lo que ha cambiado
	ld (hl),b			;445b
	inc hl			;445c   ; y ademas esta pulsado: es nuevo
	and b			;445d
	ld (hl),a			;445e   ; solo lo nuevo
	ret			;445f

; ----------------------------------------------------------------------
; =====  Estado 0: el rotulo de Sega  =====
; ----------------------------------------------------------------------
estado_rotulo:		; Pinta SEGA y le corren los colores 136 cuadros
	exx			;4460
	bit 7,(hl)		;4461   ; la primera vez se monta la pantalla
	jr z,rotulo_monta		;4463
	ex de,hl			;4465
	ld a,003h		;4466   ; bit 1 para la interrupcion: mover los colores
	call pide_y_espera		;4468   ; espera al cuadro siguiente
	ld a,(0e003h)		;446b   ; cualquier boton lo salta
	or a			;446e
	jr nz,rotulo_acaba		;446f
	ld hl,0e024h		;4471   ; cuanto se mueve de arriba abajo; en el menu, la espera
	dec (hl)			;4474   ; un cuadro menos
	ret nz			;4475
rotulo_acaba:		; Al menu
	ex de,hl			;4476
	ld (hl),001h		;4477   ; estado 1
	ret			;4479
rotulo_monta:		; Letras, dibujo de SEGA y pantalla
	set 7,(hl)		;447a   ; ya se ha entrado
	xor a			;447c
	ld (0e300h),a		;447d   ; el sonido, callado
	ld a,088h		;4480   ; 136 cuadros
	ld (0e024h),a		;4482   ; cuanto se mueve de arriba abajo; en el menu, la espera
	di			;4485   ; sin interrupciones mientras se escribe
	call borra_pantalla		;4486
	ld hl,0e100h		;4489   ; los sprites a cero
	ld de,0e101h		;448c   ; el byte siguiente
	ld bc,0007fh		;448f   ; 127 bytes
	ld (hl),l			;4492
	ldir		;4493
	call pon_letras		;4495
	ld hl,04544h		;4498   ; 24 caracteres: tres filas de ocho
	ld de,04e40h		;449b   ; dibujos del tercio 2, caracter C8
	ld bc,000c0h		;449e   ; 192 bytes
	call 0ec0fh		;44a1   ; copia_a_vram (42c6)
	xor a			;44a4
	call pinta_colores		;44a5
	ld hl,044fch		;44a8   ; nombres sega: Tres filas de ocho caracteres
	ld de,0792bh		;44ab   ; fila 9, columna 11
	ld bc,00308h		;44ae
	call pinta_bloque		;44b1
	ei			;44b4
	call enciende_pantalla		;44b5
	jp quita_sprites		;44b8
corre_colores:		; Cada cuadro, un paso mas en la tira de colores
	ld hl,0e022h		;44bb   ; cuanto se mueve de lado
	dec (hl)			;44be
	ret p			;44bf
	ld (hl),000h		;44c0
	ld hl,0e023h		;44c2   ; por donde van los colores del rotulo
	ld a,(hl)			;44c5
	inc (hl)			;44c6   ; el paso siguiente
	cp 018h		;44c7   ; la tira se repite cada 24
	jr nz,pinta_colores		;44c9
	ld (hl),000h		;44cb   ; vuelta a empezar
pinta_colores:		; Tres filas de caracteres, cada una ocho colores mas alla
	ld h,000h		;44cd
	ld l,a			;44cf
	ld de,04514h		;44d0   ; colores sega
	add hl,de			;44d3
	ld de,06e40h		;44d4   ; la primera fila del rotulo
	call colores_fila		;44d7
	ld de,00008h		;44da
	add hl,de			;44dd
	ld de,06e80h		;44de   ; la segunda
	call colores_fila		;44e1
	ld de,00008h		;44e4
	add hl,de			;44e7
	ld de,06ec0h		;44e8   ; la tercera
colores_fila:		; Los mismos ocho colores en los ocho caracteres de una fila
	call 0ec00h		;44eb   ; pon_direccion (42b7)
	ld b,008h		;44ee
colores_caracter:		; Un caracter
	push hl			;44f0
	push bc			;44f1
	ld b,008h		;44f2
	call 0ec2ah		;44f4   ; copia_corta_seguida (42e1)
	pop bc			;44f7
	pop hl			;44f8
	djnz colores_caracter		;44f9
	ret			;44fb

; ----------------------------------------------------------------------
; DATOS nombres_sega: Tres filas de ocho caracteres
;   0x44fc..0x4514  (24 bytes)
DATA_nombres_sega:
	defb 0c8h,0c9h,0cah,0cbh,0cch,0cdh,0ceh,0cfh	; 44fc  ........
	defb 0d0h,0d1h,0d2h,0d3h,0d4h,0d5h,0d6h,0d7h	; 4504  ........
	defb 0d8h,0d9h,0dah,0dbh,0dch,0ddh,0deh,0dfh	; 450c  ........

; ----------------------------------------------------------------------
; DATOS colores_sega: Tira de 24 colores, dos veces: azul oscuro, azul,
;   celeste y blanco
;   0x4514..0x4544  (48 bytes)
DATA_colores_sega:
	defb 040h,040h,040h,050h,050h,050h,070h,070h,070h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,070h,070h,070h,050h,050h,050h,040h,040h,040h	; 4514  @@@PPPppp......pppPPP@@@
	defb 040h,040h,040h,050h,050h,050h,070h,070h,070h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,070h,070h,070h,050h,050h,050h,040h,040h,040h	; 452c  @@@PPPppp......pppPPP@@@

; ----------------------------------------------------------------------
; DATOS dibujos_sega: SEGA y la marca registrada, 24 caracteres
;   0x4544..0x4604  (192 bytes)
DATA_dibujos_sega:
	defb 000h,00fh,03fh,07fh,078h,0f7h,0efh,0efh	; 4544  ..?.x...
	defb 000h,0feh,0feh,0feh,000h,0feh,0feh,0feh	; 454c  ........
	defb 000h,00fh,03fh,07fh,078h,0f7h,0efh,0efh	; 4554  ..?.x...
	defb 000h,0f8h,0f8h,0f9h,001h,0fbh,0fbh,0fbh	; 455c  ........
	defb 000h,03fh,0ffh,0ffh,0e0h,0dfh,0bfh,0bfh	; 4564  .?......
	defb 000h,0f8h,0f8h,0f8h,000h,0f8h,0f8h,0f8h	; 456c  ........
	defb 000h,006h,00fh,01fh,01fh,039h,036h,036h	; 4574  .....966
	defb 01ch,022h,05dh,0d5h,0d9h,0d5h,0e2h,0fch	; 457c  ."].....
	defb 0eeh,0efh,0efh,0f7h,078h,07fh,03fh,00fh	; 4584  ....x.?.
	defb 000h,0e0h,0f8h,0fch,03ch,0deh,0eeh,0eeh	; 458c  ....<...
	defb 0eeh,0efh,0efh,0efh,0e0h,0efh,0efh,0efh	; 4594  ........
	defb 003h,0f3h,0f3h,0f3h,003h,0f3h,0f3h,0f3h	; 459c  ........
	defb 0b8h,0b7h,0b7h,0b7h,0b0h,0b7h,0b7h,0b7h	; 45a4  ........
	defb 000h,0f8h,0f8h,0f8h,018h,0d8h,0d9h,0d9h	; 45ac  ........
	defb 076h,06fh,06fh,0efh,0d9h,0d9h,0d9h,0b0h	; 45b4  voo.....
	defb 0e0h,060h,060h,070h,0b0h,0b0h,0b8h,0d8h	; 45bc  .``p....
	defb 000h,0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh	; 45c4  ........
	defb 0eeh,0eeh,0eeh,0deh,03ch,0fch,0f8h,0e0h	; 45cc  ....<...
	defb 0eeh,0efh,0efh,0f7h,078h,07fh,03fh,00fh	; 45d4  ....x.?.
	defb 003h,0fbh,0fbh,0fbh,001h,0f9h,0f8h,0f8h	; 45dc  ........
	defb 0b8h,0bfh,0bfh,0dfh,0e0h,0ffh,0ffh,03fh	; 45e4  .......?
	defb 0d9h,0dbh,0dbh,0dbh,01fh,0feh,0feh,0feh	; 45ec  ........
	defb 0b0h,0bfh,06fh,06fh,060h,0cfh,0cfh,0cfh	; 45f4  ..oo`...
	defb 0d8h,0dch,0ech,0ech,00eh,0feh,0feh,0feh	; 45fc  ........

; ======================================================================
; CODIGO 0x4604..0x47ec  (488 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; =====  Cuentas y las fichas de los objetos  =====
; ----------------------------------------------------------------------
multiplica_8:		; HL = L x E
	ld h,l			;4604   ; un factor, en H; los bits salen por arriba
	ld b,008h		;4605   ; ocho bits
	ld d,000h		;4607
	ld l,d			;4609   ; el resultado empieza en cero
multiplica_8_1:		; Corre el resultado
	add hl,hl			;460a
	jr nc,multiplica_8_2		;460b
	add hl,de			;460d   ; suma E si el bit era 1
multiplica_8_2:		; Siguiente bit
	djnz multiplica_8_1		;460e
	ret			;4610
multiplica_24:		; A:HL = A x DE
	ld hl,00000h		;4611   ; el resultado
	ld b,008h		;4614
multiplica_24_1:		; Corre el resultado
	add hl,hl			;4616
	adc a,a			;4617
	jr nc,multiplica_24_2		;4618
	add hl,de			;461a
	adc a,000h		;461b   ; y su acarreo
multiplica_24_2:		; Siguiente bit
	djnz multiplica_24_1		;461d
	ret			;461f
mueve_x:		; Mueve la ficha de lado, segun los bits 2 y 3 de 0xE021, y la anima
	ld bc,(0e021h)		;4620   ; hacia donde se mueve la ficha: 0 arriba, 1 abajo, 2 izquierda, 3 derecha
	bit 2,c		;4624   ; bit 2: a la izquierda
	call nz,resta_x		;4626
	bit 3,c		;4629   ; bit 3: a la derecha
	call nz,suma_x		;462b
	jr anima_y_limpia		;462e
mueve_y:		; Mueve la ficha arriba o abajo, segun los bits 0 y 1, y la anima
	ld bc,(0e021h)		;4630   ; hacia donde se mueve la ficha: 0 arriba, 1 abajo, 2 izquierda, 3 derecha
	bit 0,c		;4634   ; bit 0: hacia el horizonte
	call nz,sube_y		;4636
	bit 1,c		;4639   ; bit 1: hacia el jugador
	call nz,baja_y		;463b
anima_y_limpia:		; Anima y deja 0xE021 a cero
	call anima		;463e
	xor a			;4641
	ld (0e021h),a		;4642   ; hacia donde se mueve la ficha: 0 arriba, 1 abajo, 2 izquierda, 3 derecha
	ret			;4645
sube_y:		; Y menos lo que diga 0xE024
	ld de,(0e024h)		;4646   ; cuanto se mueve de arriba abajo; en el menu, la espera
	ld l,(ix+00ah)		;464a   ; linea, la fraccion
	ld h,(ix+00bh)		;464d   ; linea
	or a			;4650
	sbc hl,de		;4651   ; si pasa de cero, tambien se ha ido por arriba
	ld a,h			;4653
	cp 060h		;4654   ; por encima de la linea 96 ya no se ve
	jr nc,guarda_y		;4656
	jr quita_objeto		;4658
baja_y:		; Y mas lo que diga 0xE024
	ld hl,(0e024h)		;465a   ; cuanto se mueve de arriba abajo; en el menu, la espera
	ld e,(ix+00ah)		;465d   ; linea, la fraccion
	ld d,(ix+00bh)		;4660   ; linea
	add hl,de			;4663   ; y a la linea nueva
	ld a,h			;4664
	cp 0e0h		;4665   ; por debajo de 224, tampoco
	jr c,guarda_y		;4667
quita_objeto:		; Deja la ficha libre y sus sprites fuera de la pantalla
	ld a,(ix+00eh)		;4669   ; donde empiezan sus sprites
	sub 020h		;466c   ; es el primer rival?
	jr nz,quita_objeto_1		;466e
	ld (0e252h),a		;4670   ; las dos distancias que marcan cuando sale otro, a cero
	ld (0e253h),a		;4673   ; lo que ha andado el que sale de frente, en lineas
	ld (0e256h),a		;4676   ; lo que ha andado el que viene por detras
	ld (0e257h),a		;4679   ; lo que ha andado el que viene por detras, en lineas
quita_objeto_1:		; Vacia la ficha
	xor a			;467c
	ld (ix+00bh),0e0h		;467d   ; Y fuera de la pantalla
	ld (ix+000h),a		;4681   ; tipo; bit 7, en uso
	ld (ix+008h),a		;4684   ; columna, la fraccion
	ld (ix+00ah),a		;4687   ; linea, la fraccion
	ld (ix+00fh),a		;468a   ; tamano, de 0 a 4
	ld (ix+015h),a		;468d   ; hacia donde iba tumbado
	ld (ix+011h),a		;4690   ; jugador: clase de curva; rival: cuadros que se queda recto
	ld (ix+018h),a		;4693   ; ya cuenta los cuadros recto
	ld (ix+019h),a		;4696   ; ya se sabe donde lo alcanzo
	ld (ix+01ah),a		;4699   ; linea en que lo alcanzo
	ld l,(ix+00eh)		;469c   ; donde empiezan sus sprites
	ld h,0e1h		;469f   ; la tabla de sprites que se sube a la VRAM
	ld de,00004h		;46a1
	ld c,0e0h		;46a4   ; 0xE0: debajo de la pantalla
	ld b,(ix+002h)		;46a6   ; cuantos sprites
quita_objeto_2:		; Un sprite fuera
	ld (hl),c			;46a9
	add hl,de			;46aa
	djnz quita_objeto_2		;46ab
	ld c,b			;46ad
	ret			;46ae
guarda_y:		; La Y nueva
	ld (ix+00ah),l		;46af   ; linea, la fraccion
	ld (ix+00bh),h		;46b2   ; linea
pon_lineas:		; Escribe la Y de cada sprite de la figura
	push bc			;46b5
	ld e,(ix+004h)		;46b6   ; postura
	ld l,(ix+003h)		;46b9   ; postura por pasos de la animacion
	call multiplica_8		;46bc   ; HL = L x E
	ld a,(ix+005h)		;46bf   ; paso
	add a,l			;46c2   ; mas el paso: que cuadro toca
	ld e,a			;46c3
	ld l,(ix+002h)		;46c4   ; cuantos sprites
	ld c,l			;46c7
	call multiplica_8		;46c8   ; HL = L x E
	add hl,hl			;46cb   ; cuatro bytes por sprite
	add hl,hl			;46cc
	ld e,(ix+00ch)		;46cd   ; su figura
	ld d,(ix+00dh)		;46d0   ; su figura, byte alto
	add hl,de			;46d3   ; principio de ese cuadro
	ex de,hl			;46d4
	ld l,(ix+00eh)		;46d5   ; donde empiezan sus sprites en la tabla
	ld h,0e1h		;46d8   ; 0xE100 y lo que diga la ficha
	ld b,c			;46da   ; cuantos sprites
	ld c,(ix+00bh)		;46db   ; linea
pon_lineas_1:		; Un sprite: su desplazamiento mas la Y
	ld a,(de)			;46de   ; lo que baja este sprite
	add a,c			;46df
	ld (hl),a			;46e0   ; su linea
	cp 0d0h		;46e1   ; por debajo de 208 se esconde
	jr c,pon_lineas_2		;46e3
	ld (hl),0e0h		;46e5   ; fuera de la pantalla
pon_lineas_2:		; Al siguiente sprite
	inc hl			;46e7
	inc hl			;46e8
	inc hl			;46e9
	inc hl			;46ea
	inc de			;46eb
	djnz pon_lineas_1		;46ec
	pop bc			;46ee
	ret			;46ef
resta_x:		; X menos lo que diga 0xE022
	ld de,(0e022h)		;46f0   ; cuanto se mueve de lado
	ld l,(ix+008h)		;46f4   ; columna, la fraccion
	ld h,(ix+009h)		;46f7   ; columna
	or a			;46fa
	sbc hl,de		;46fb
	jr guarda_x		;46fd
suma_x:		; X mas lo que diga 0xE022
	ld hl,(0e022h)		;46ff   ; cuanto se mueve de lado
	ld e,(ix+008h)		;4702   ; columna, la fraccion
	ld d,(ix+009h)		;4705   ; columna
	add hl,de			;4708   ; la columna nueva
guarda_x:		; La X nueva; si se sale, el objeto se quita
	jp c,quita_objeto		;4709
	ld (ix+008h),l		;470c   ; columna, la fraccion
	ld (ix+009h),h		;470f   ; columna
pon_columnas:		; Escribe la X de cada sprite de la figura
	push bc			;4712
	ld e,(ix+004h)		;4713   ; postura
	ld l,(ix+003h)		;4716   ; pasos por postura
	call multiplica_8		;4719   ; HL = L x E
	ld a,(ix+005h)		;471c   ; paso
	add a,l			;471f
	ld e,a			;4720
	ld l,(ix+002h)		;4721   ; cuantos sprites
	ld c,l			;4724
	call multiplica_8		;4725   ; HL = L x E
	add hl,hl			;4728   ; por cuatro
	add hl,hl			;4729
	ld e,(ix+00ch)		;472a   ; su figura
	ld d,(ix+00dh)		;472d   ; su figura, byte alto
	add hl,de			;4730
	ld e,c			;4731   ; las X van detras de las Y
	ld d,000h		;4732   ; las Y, delante
	add hl,de			;4734   ; la entrada que toca
	ex de,hl			;4735
	ld l,(ix+00eh)		;4736   ; donde empiezan sus sprites
	ld h,0e1h		;4739
	inc hl			;473b
	ld b,c			;473c   ; cuantos sprites
	ld c,(ix+009h)		;473d   ; columna
pon_columnas_1:		; Un sprite
	ld a,(de)			;4740   ; lo que va a la derecha
	add a,c			;4741
	ld (hl),a			;4742   ; su columna
	inc hl			;4743
	inc hl			;4744
	inc hl			;4745
	inc hl			;4746
	inc de			;4747
	djnz pon_columnas_1		;4748
	pop bc			;474a
	ret			;474b
anima:		; Segun el modo de la ficha: adelante, atras o repintar una vez
	ld a,(ix+001h)		;474c   ; como se anima
	and 003h		;474f   ; 0: quieta
	ret z			;4751
	ld hl,047eah		;4752
salta_tabla:		; Salta a la rutina numero A de la tabla HL
	add a,a			;4755
	ld e,a			;4756
	ld d,000h		;4757
	add hl,de			;4759   ; la entrada que toca
	ld a,(hl)			;475a   ; el puntero, byte bajo
	inc hl			;475b
	ld h,(hl)			;475c   ; y alto
	ld l,a			;475d
	jp (hl)			;475e
estrena_figura:		; Marca la ficha en uso y le pone la figura HL
	set 7,(ix+000h)		;475f   ; tipo; bit 7, en uso
pon_figura:		; La figura HL: cuantos sprites, cuantos pasos y los datos
	ld a,(hl)			;4763
	ld (ix+002h),a		;4764   ; cuantos sprites
	inc hl			;4767
	ld a,(hl)			;4768
	ld (ix+003h),a		;4769   ; pasos por postura
	inc hl			;476c
	ld (ix+00ch),l		;476d   ; su figura
	ld (ix+00dh),h		;4770   ; su figura, byte alto
	xor a			;4773
	ld (ix+005h),a		;4774   ; paso
repinta_figura:		; Lineas, columnas y dibujos
	call pon_lineas		;4777
	call pon_columnas		;477a
	jp pon_dibujos		;477d
anima_atras:		; Al paso de antes
	call toca_animar		;4780
	ret nz			;4783
	sub 001h		;4784   ; ya en el primero?
	jr nc,guarda_paso		;4786
	ld a,(ix+003h)		;4788   ; del primero al ultimo
	dec a			;478b   ; el ultimo
	jr guarda_paso		;478c
anima_adelante:		; Al paso siguiente
	call toca_animar		;478e
	ret nz			;4791
	inc a			;4792   ; el siguiente
	cp (ix+003h)		;4793   ; pasos por postura
	jr c,guarda_paso		;4796
	xor a			;4798
guarda_paso:		; El paso nuevo
	ld (ix+005h),a		;4799   ; paso
	jr pon_dibujos		;479c
repinta_una_vez:		; Solo esta vez
	ld (ix+001h),000h		;479e   ; como se anima
pon_dibujos:		; Escribe el dibujo y el color de cada sprite
	push bc			;47a2
	ld e,(ix+004h)		;47a3   ; postura
	ld l,(ix+003h)		;47a6   ; pasos por postura
	call multiplica_8		;47a9   ; HL = L x E
	ld a,(ix+005h)		;47ac   ; paso
	add a,l			;47af
	ld e,a			;47b0
	ld l,(ix+002h)		;47b1   ; cuantos sprites
	ld c,l			;47b4
	call multiplica_8		;47b5   ; HL = L x E
	add hl,hl			;47b8   ; cuatro bytes por sprite
	add hl,hl			;47b9
	ld e,(ix+00ch)		;47ba   ; su figura
	ld d,(ix+00dh)		;47bd   ; su figura, byte alto
	add hl,de			;47c0
	ex de,hl			;47c1
	ld l,c			;47c2
	ld h,000h		;47c3
	add hl,hl			;47c5   ; y saltarse las Y y las X
	add hl,de			;47c6
	ex de,hl			;47c7
	ld l,(ix+00eh)		;47c8   ; donde empiezan sus sprites
	ld h,0e1h		;47cb   ; la tabla de sprites
	inc hl			;47cd
	inc hl			;47ce
	ld b,c			;47cf   ; cuantos sprites
pon_dibujos_1:		; Dibujo
	ld a,(de)			;47d0
	ld (hl),a			;47d1
	inc hl			;47d2
	inc de			;47d3
	ld a,(de)			;47d4   ; y color
	ld (hl),a			;47d5
	inc hl			;47d6
	inc hl			;47d7
	inc hl			;47d8
	inc de			;47d9
	djnz pon_dibujos_1		;47da
	pop bc			;47dc
	ret			;47dd
toca_animar:		; Z si toca cambiar de paso; en A, el que hay
	dec (ix+006h)		;47de   ; cuadros hasta el paso siguiente
	ret nz			;47e1
	ld a,(ix+007h)		;47e2   ; cuadros por paso
	ld (ix+006h),a		;47e5   ; cuadros hasta el paso siguiente
	ld a,(ix+005h)		;47e8   ; paso
	ret			;47eb

; ----------------------------------------------------------------------
; DATOS tabla_anima: Adelante, atras y repintar una vez
;   0x47ec..0x47f2  (6 bytes)
DATA_tabla_anima:
	defw 0478eh,04780h,0479eh	; 47ec  -> anima_adelante anima_atras repinta_una_vez

; ======================================================================
; CODIGO 0x47f2..0x48f3  (257 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; =====  Estado 1: el menu  =====
; ----------------------------------------------------------------------
estado_menu:		; El titulo, el nivel y la mejor puntuacion
	exx			;47f2
	bit 7,(hl)		;47f3   ; ya montado?
	jp nz,menu_cuadro		;47f5
	set 7,(hl)		;47f8
	call apaga_pantalla		;47fa   ; sin pantalla mientras se monta
	call calla_psg		;47fd
	call quita_sprites		;4800
	di			;4803
	ld l,021h		;4804   ; el caracter 21, en blanco
	call llena_pantalla		;4806
	ld hl,0496ch		;4809   ; el rotulo del juego, en los dos primeros tercios
	ld de,04480h		;480c   ; dibujos del tercio 1, caracter 90
	ld bc,001e0h		;480f   ; 480 bytes
	call 0ec0fh		;4812   ; copia_a_vram (42c6)
	ld hl,0496ch		;4815   ; dibujos titulo: El rotulo HANG-ON del menu: 60 caracteres, 90 a CB
	ld de,04c80h		;4818   ; dibujos del tercio 2, caracter 90
	ld bc,001e0h		;481b   ; 480 bytes
	call 0ec0fh		;481e   ; copia_a_vram (42c6)
	ld l,0b5h		;4821   ; rosa sobre amarillo
	ld de,06480h		;4823   ; colores del tercio 1, caracter 90
	ld bc,001e0h		;4826   ; 480 bytes
	call 0ec34h		;4829   ; llena_vram (42eb)
	ld de,06c80h		;482c   ; colores del tercio 2, caracter 90
	ld bc,001e0h		;482f   ; 480 bytes
	call 0ec34h		;4832   ; llena_vram (42eb)
	ld hl,04b4ch		;4835   ; nombres titulo: Ocho filas de veinte caracteres
	ld de,07865h		;4838   ; fila 3, columna 5
	ld bc,00814h		;483b   ; 8 filas de 20
	call pinta_bloque		;483e
	ld hl,048fah		;4841   ; y los textos
	call pinta_lista		;4844
	ld hl,0e00eh		;4847   ; nivel, de 0 a 2; bit 7, repintar
	call escribe_nivel		;484a
	ld hl,0e00ch		;484d   ; la mejor puntuacion
	ld de,07a51h		;4850   ; fila 18, columna 17
	call 0ec53h		;4853   ; pinta_bcd (70cd)
	ld a,030h		;4856   ; y el cero fijo de detras
	ld bc,(00007h)		;4858   ; el puerto del VDP que dice la BIOS
	out (c),a		;485c
	ld a,08dh		;485e   ; la melodia del menu
	ld (0e300h),a		;4860   ; melodia que se pide; 81, el sonido de la partida
	call enciende_pantalla		;4863
	ei			;4866
	ld b,005h		;4867
	call espera_b		;4869
	ld hl,001d4h		;486c   ; 468 cuadros sin tocar nada y sale la muestra
	ld (0e024h),hl		;486f   ; cuanto se mueve de arriba abajo; en el menu, la espera
menu_cuadro:		; Un cuadro del menu
	ld de,0e001h		;4872   ; marcas de la partida: 1 puntos al tope, 2 sin tiempo, 3 muestra, 5 se acabo, 6 jugando
	ld a,005h		;4875   ; bits 0 y 2: esperar y repintar el nivel
	call pide_y_espera		;4877   ; espera al cuadro siguiente
	ld bc,(0e002h)		;487a   ; botones pulsados: 0 arriba, 1 abajo, 2 izquierda, 3 derecha, 4 freno, 5 gas
	ld a,b			;487e
	and 030h		;487f   ; un boton: a jugar
	jr nz,empieza_partida		;4881
	ld a,c			;4883   ; arriba o abajo: el nivel
	and 003h		;4884   ; arriba o abajo
	call nz,cambia_nivel		;4886
	ld hl,(0e024h)		;4889   ; cuanto se mueve de arriba abajo; en el menu, la espera
	dec hl			;488c
	ld (0e024h),hl		;488d   ; cuanto se mueve de arriba abajo; en el menu, la espera
	ld a,h			;4890   ; se ha acabado la espera?
	or l			;4891
	ret nz			;4892
	ld a,002h		;4893   ; estado 2: la muestra
	ld (0e013h),a		;4895   ; estado; bit 7, ya se ha entrado
	ret			;4898
empieza_partida:		; Pone a cero los puntos y salta al estado 3
	ld a,(de)			;4899
	and 001h		;489a   ; queda solo el bit 0
	or 040h		;489c   ; bit 6: se esta jugando
	ld (de),a			;489e
	ld hl,048f3h		;489f   ; valores partida: Puntos a cero (3 bytes), estado 3, 1, etapa 1 y 0
	ld de,0e010h		;48a2   ; siete valores: puntos, estado, y etapa 1
	ld bc,00007h		;48a5   ; 7 bytes
	ldir		;48a8
	ld l,e			;48aa
	ld h,d			;48ab
	dec hl			;48ac
	ld bc,002e9h		;48ad   ; 745 bytes
	ldir		;48b0   ; y de ahi a 0xE300, todo a cero
	ld a,032h		;48b2   ; 50 segundos mas por etapa
	ld (0e069h),a		;48b4   ; segundos de premio en cada control
	ret			;48b7
cambia_nivel:		; Con arriba o abajo; tras cada cambio hacen falta 24 cuadros mas con la tecla apretada, aunque se suelte entre medias
	ld hl,001d4h		;48b8   ; vuelve a empezar la espera de la muestra
	ld (0e024h),hl		;48bb   ; cuanto se mueve de arriba abajo; en el menu, la espera
	ld hl,0e03ah		;48be   ; que bordes estan fuera de la pantalla: 7 el izquierdo, 0 el derecho; en el menu, la repeticion
	dec (hl)			;48c1   ; aun repite
	ret p			;48c2
	ld (hl),018h		;48c3   ; 24 cuadros hasta la siguiente
	ld hl,0e00eh		;48c5   ; nivel, de 0 a 2; bit 7, repintar
	rrca			;48c8   ; arriba
	jr c,nivel_abajo		;48c9
	inc (hl)			;48cb   ; abajo: uno mas
	ld a,(hl)			;48cc
	cp 003h		;48cd   ; tres niveles
	jp c,nivel_guarda_1		;48cf
	ld (hl),000h		;48d2   ; del 3 al 1
	jr nivel_guarda		;48d4
nivel_abajo:		; Uno menos
	dec (hl)			;48d6   ; arriba: uno menos
	jp p,nivel_guarda		;48d7
	dec (hl)			;48da
nivel_guarda:		; El que queda
	ld a,(hl)			;48db
nivel_guarda_1:		; Con el bit 7: hay que repintarlo
	and 003h		;48dc   ; del 1 al 3
	or 080h		;48de
	ld (hl),a			;48e0
	ret			;48e1
repinta_nivel:		; Si ha cambiado, escribe la cifra
	ld hl,0e00eh		;48e2   ; nivel, de 0 a 2; bit 7, repintar
	bit 7,(hl)		;48e5
	ret z			;48e7
	res 7,(hl)		;48e8
escribe_nivel:		; La cifra del nivel, de 1 a 3
	ld de,07a12h		;48ea   ; fila 16, columna 18
	ld a,(hl)			;48ed
	add a,031h		;48ee   ; caracter "1" y siguientes
	jp 0ec07h		;48f0   ; escribe_byte (42be)

; ----------------------------------------------------------------------
; DATOS valores_partida: Puntos a cero (3 bytes), estado 3, 1, etapa 1 y 0
;   0x48f3..0x48fa  (7 bytes)
DATA_valores_partida:
	defb 000h,000h,000h,003h,001h,001h,000h	; 48f3

; ----------------------------------------------------------------------
; DATOS lista_textos_menu: Seis textos: donde, cuantas letras y cuales
;   0x48fa..0x4919  (31 bytes)
DATA_lista_textos_menu:
	defb 006h	; 48fa
	defw 079c8h	; 48fb
	defb 00eh	; 48fd
	defw 04919h	; 48fe  -> DATA_textos_menu
	defw 07a0ch	; 4900
	defb 005h	; 4902
	defw 04927h	; 4903
	defw 07a48h	; 4905
	defb 008h	; 4907
	defw 0492ch	; 4908
	defw 07a83h	; 490a
	defb 019h	; 490c
	defw 04934h	; 490d
	defw 07ac1h	; 490f
	defb 01dh	; 4911
	defw 0494dh	; 4912
	defw 07959h	; 4914
	defb 002h	; 4916
	defw 0496ah	; 4917

; ----------------------------------------------------------------------
; DATOS textos_menu: "PUSH SPACE KEY", "LEVEL", "HI-SCORE", "ORIGINAL GAME (c)
;   SEGA 1985", "REPROGRAMMED GAME (c) SEGA 1985"; el caracter "!" es el
;   espacio y 5B a 5F, (c) SEGA dibujado
;   0x4919..0x496c  (83 bytes)
DATA_textos_menu:
	defb 050h,055h,053h,048h,021h,053h,050h,041h,043h,045h,021h,04bh,045h,059h	; 4919  PUSH!SPACE!KEY
	defb 04ch,045h,056h,045h,04ch	; 4927
	defb 048h,049h,070h,053h,043h,04fh,052h,045h	; 492c  HIpSCORE
	defb 04fh,052h,049h,047h,049h,04eh,041h,04ch,021h,047h,041h,04dh,045h,021h,05bh,021h,05ch,05dh,05eh,05fh,021h,031h,039h,038h,035h	; 4934  ORIGINAL!GAME![!\]^_!1985
	defb 052h,045h,050h,052h,04fh,047h,052h,041h,04dh,04dh,045h,044h,021h,047h,041h,04dh,045h,021h,05bh,021h,05ch,05dh,05eh,05fh,021h,031h,039h,038h,035h	; 494d  REPROGRAMMED!GAME![!\]^_!1985
	defb 067h,068h	; 496a

; ----------------------------------------------------------------------
; DATOS dibujos_titulo: El rotulo HANG-ON del menu: 60 caracteres, 90 a CB
;   0x496c..0x4b4c  (480 bytes)
DATA_dibujos_titulo:
	defb 000h,000h,000h,000h,001h,002h,005h,00ah	; 496c  ........
	defb 000h,000h,040h,0a0h,050h,0a8h,054h,0ach	; 4974  ..@.P.T.
	defb 000h,000h,000h,000h,000h,000h,004h,00ah	; 497c  ........
	defb 00dh,00eh,00fh,00fh,00fh,00fh,00fh,00fh	; 4984  ........
	defb 054h,0a4h,044h,084h,084h,084h,084h,084h	; 498c  T.D.....
	defb 015h,02ah,055h,0aah,055h,0aah,054h,0a8h	; 4994  .*U.U.T.
	defb 054h,0a4h,044h,084h,004h,004h,004h,004h	; 499c  T.D.....
	defb 000h,000h,000h,000h,000h,002h,005h,00ah	; 49a4  ........
	defb 00dh,00eh,00fh,00fh,00fh,00fh,00fh,08fh	; 49ac  ........
	defb 054h,0a4h,044h,084h,004h,004h,004h,008h	; 49b4  T.D.....
	defb 015h,02ah,055h,0aah,0d5h,0eah,0f4h,0f8h	; 49bc  .*U.....
	defb 00fh,08fh,04fh,0cfh,04fh,04fh,057h,06bh	; 49c4  ..O.OOWk
	defb 084h,084h,084h,084h,084h,084h,084h,084h	; 49cc  ........
	defb 050h,0a0h,040h,080h,001h,003h,007h,00fh	; 49d4  P.@.....
	defb 004h,004h,004h,084h,084h,084h,084h,084h	; 49dc  ........
	defb 04fh,0afh,04fh,08fh,007h,007h,007h,003h	; 49e4  O.O.....
	defb 050h,0a0h,040h,080h,001h,003h,006h,00dh	; 49ec  P.@.....
	defb 010h,020h,040h,0c0h,0a0h,050h,0a8h,054h	; 49f4  . @..P.T
	defb 050h,0a0h,040h,080h,000h,002h,006h,00eh	; 49fc  P.@.....
	defb 010h,010h,010h,010h,010h,010h,010h,010h	; 4a04  ........
	defb 0f8h,0f8h,0f8h,0f8h,0f8h,0f8h,0f8h,0f8h	; 4a0c  ........
	defb 055h,06ah,055h,06ah,054h,068h,050h,060h	; 4a14  UjUjThP`
	defb 084h,084h,004h,004h,004h,004h,004h,004h	; 4a1c  ........
	defb 017h,02bh,015h,02ah,015h,02ah,014h,028h	; 4a24  .+.*.*.(
	defb 084h,084h,084h,084h,004h,004h,004h,004h	; 4a2c  ........
	defb 003h,003h,001h,001h,001h,000h,000h,000h	; 4a34  ........
	defb 01ah,035h,02ah,015h,02ah,015h,02ah,014h	; 4a3c  .5*.*.*.
	defb 0ach,054h,0a4h,044h,084h,004h,004h,004h	; 4a44  .T.D....
	defb 01fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 4a4c  .///////
	defb 0f8h,0f8h,0f8h,078h,038h,03ah,03eh,03eh	; 4a54  ...x8:>>
	defb 01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh	; 4a5c  ........
	defb 040h,000h,001h,003h,007h,00fh,01fh,02fh	; 4a64  @....../
	defb 004h,084h,084h,084h,084h,084h,084h,084h	; 4a6c  ........
	defb 010h,020h,000h,000h,001h,003h,007h,00fh	; 4a74  . ......
	defb 000h,000h,000h,000h,000h,000h,000h,060h	; 4a7c  .......`
	defb 004h,004h,004h,004h,004h,004h,004h,004h	; 4a84  ........
	defb 028h,030h,030h,030h,030h,030h,031h,033h	; 4a8c  (0000013
	defb 004h,004h,004h,004h,004h,084h,084h,084h	; 4a94  ........
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 4a9c  ////////
	defb 03eh,03eh,03eh,03eh,03eh,03eh,03eh,03eh	; 4aa4  >>>>>>>>
	defb 010h,010h,010h,010h,010h,010h,010h,018h	; 4aac  ........
	defb 04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh	; 4ab4  OOOOOOOO
	defb 01fh,02fh,04fh,04fh,04fh,04fh,04fh,04fh	; 4abc  ./OOOOOO
	defb 060h,060h,070h,070h,070h,078h,078h,078h	; 4ac4  ``pppxxx
	defb 017h,017h,02bh,015h,02ah,015h,02ah,014h	; 4acc  ..+.*.*.
	defb 084h,084h,084h,084h,084h,004h,004h,004h	; 4ad4  ........
	defb 0f8h,0f8h,0f8h,078h,039h,01ah,00ch,000h	; 4adc  ...x9...
	defb 010h,020h,040h,080h,000h,000h,000h,000h	; 4ae4  . @.....
	defb 02fh,017h,02bh,015h,02ah,015h,02ah,014h	; 4aec  /.+.*.*.
	defb 01eh,01eh,01eh,01eh,01eh,016h,01ah,014h	; 4af4  ........
	defb 01ch,014h,004h,004h,004h,004h,004h,004h	; 4afc  ........
	defb 047h,043h,041h,040h,040h,040h,040h,040h	; 4b04  GCA@@@@@
	defb 088h,090h,0a0h,0c0h,000h,000h,000h,000h	; 4b0c  ........
	defb 07ch,07ch,05ch,04eh,046h,043h,040h,040h	; 4b14  ||\NFC@@
	defb 008h,010h,020h,040h,080h,000h,000h,000h	; 4b1c  .. @....
	defb 028h,010h,020h,000h,000h,001h,002h,004h	; 4b24  (. .....
	defb 03eh,03eh,03eh,05eh,0aeh,0d6h,0eah,0f4h	; 4b2c  >>>^....
	defb 018h,010h,000h,000h,000h,001h,002h,004h	; 4b34  ........
	defb 0f8h,0f8h,0f8h,0f8h,078h,039h,01ah,00ch	; 4b3c  ....x9..
	defb 040h,040h,040h,040h,080h,000h,000h,000h	; 4b44  @@@@....

; ----------------------------------------------------------------------
; DATOS nombres_titulo: Ocho filas de veinte caracteres
;   0x4b4c..0x4bec  (160 bytes)
DATA_nombres_titulo:
	defb 021h,090h,091h,021h,090h,091h,021h,090h,091h,021h,090h,091h,021h,021h,021h,090h,091h,021h,090h,091h	; 4b4c  !..!..!..!..!!!..!..
	defb 092h,093h,094h,090h,095h,096h,097h,098h,094h,090h,095h,099h,021h,021h,090h,095h,096h,097h,098h,094h	; 4b60  ............!!......
	defb 09ah,09bh,09ch,09ah,09dh,09eh,09ah,09fh,09ch,09ah,0a0h,0a1h,021h,021h,09ah,09dh,09eh,09ah,09fh,09ch	; 4b74  ............!!......
	defb 0a4h,0a5h,0a6h,0a4h,0a7h,0a8h,0a4h,0a9h,09ch,0a4h,0aah,0abh,090h,091h,0a4h,0ach,09ch,0a4h,0a9h,09ch	; 4b88  ....................
	defb 0a4h,0afh,0b0h,0a4h,0b1h,09eh,0a4h,0b2h,0b3h,0a4h,0b4h,0b5h,09ah,099h,0a4h,0b6h,09ch,0a4h,0b2h,0b3h	; 4b9c  ....................
	defb 0a4h,0b9h,09ch,0a4h,0bah,09ch,0a4h,0bbh,0b3h,0a4h,0bch,0bdh,0beh,0bfh,0a4h,0c0h,0bdh,0a4h,0bbh,0b3h	; 4bb0  ....................
	defb 0a4h,0c3h,0c4h,0a4h,0c3h,0c4h,0a4h,0c5h,0c6h,0a4h,0c7h,0c6h,021h,021h,0a4h,0c7h,0c6h,0a4h,0c5h,0c6h	; 4bc4  ............!!......
	defb 0cah,0cbh,021h,0cah,0cbh,021h,0cah,0cbh,021h,0cah,0c6h,021h,021h,021h,0cah,0c6h,021h,0cah,0cbh,021h	; 4bd8  ..!..!..!..!!!..!..!

; ======================================================================
; CODIGO 0x4bec..0x4cd7  (235 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; =====  Estado 3: la partida  =====
; ----------------------------------------------------------------------
estado_partida:		; La primera vez monta la pantalla; despues, un cuadro de carretera
	exx			;4bec
	bit 7,(hl)		;4bed   ; ya montada?
	jp z,partida_entra		;4bef
	ld a,(0e004h)		;4bf2   ; en pausa?
	or a			;4bf5
	ret nz			;4bf6
partida_cuadro:		; La curva, los bordes y el tramo siguiente
	ld a,(0e060h)		;4bf7   ; mientras duran los semaforos, nada
	or a			;4bfa
	ret nz			;4bfb
	ld a,001h		;4bfc   ; solo esperar
	call pide_y_espera		;4bfe   ; la interrupcion hace el resto
	call avanza_tramo		;4c01   ; avanza por el tramo y dobla la carretera
	call 0ec7eh		;4c04   ; pinta_bordes (5a19) | pinta los bordes
	jp tramo_siguiente		;4c07   ; y si se acaba el tramo, el siguiente
partida_entra:		; Estado 3 recien puesto
	set 7,(hl)		;4c0a
monta_partida:		; Pantalla, dibujos, moto, semaforos y marcador
	call apaga_pantalla		;4c0c
	call quita_sprites		;4c0f
	di			;4c12
	ld bc,(00007h)		;4c13   ; el puerto del VDP que dice la BIOS
	inc c			;4c17   ; el de ordenes, uno mas alla
	ld hl,0e000h		;4c18   ; copia del registro 1 del VDP
	res 5,(hl)		;4c1b
	ld a,(hl)			;4c1d
	out (c),a		;4c1e
	ld a,081h		;4c20   ; es el registro 1
	out (c),a		;4c22
	ld l,021h		;4c24   ; el caracter 21, en blanco
	call llena_pantalla		;4c26
	call pon_letras		;4c29
	ld a,01eh		;4c2c   ; 0x1E: la moto del jugador
	ld (0e220h),a		;4c2e   ; la ficha del jugador
	ld hl,05400h		;4c31   ; en el centro de la carretera
	ld (0e048h),hl		;4c34   ; posicion en la carretera, la fraccion
	ld hl,0323ch		;4c37   ; 60 cuadros por segundo y 50 segundos
	ld (0e04bh),hl		;4c3a   ; cuadros hasta el segundo siguiente
	ld hl,00200h		;4c3d   ; 2,00: lo que falta para el control
	ld (0e05ah),hl		;4c40   ; distancia que falta, en centesimas y BCD
	call mueve_objetos		;4c43
	ld bc,00620h		;4c46   ; seis fichas de 32 bytes
	ld hl,0e22eh		;4c49   ; el byte 0E de cada una: donde empiezan sus sprites
	ld de,04cd7h		;4c4c   ; reparto sprites
reparte_sprites:		; Uno por ficha
	ld a,(de)			;4c4f
	ld (hl),a			;4c50
	inc de			;4c51
	ld a,b			;4c52
	ld b,000h		;4c53
	add hl,bc			;4c55   ; la entrada que toca
	ld b,a			;4c56
	djnz reparte_sprites		;4c57
	ld l,000h		;4c59   ; el caracter 0 en las seis filas del horizonte y encima de la carretera
	ld de,07900h		;4c5b   ; fila 8, columna 0
	ld bc,000c0h		;4c5e   ; 192 bytes
	call 0ec34h		;4c61   ; llena_vram (42eb)
	ld de,04800h		;4c64   ; los dibujos del fondo, en el segundo tercio
	ld hl,0b12ch		;4c67   ; dibujos fondo: Caracteres 00 a 8B del segundo tercio: los horizontes
	ld bc,00460h		;4c6a   ; 1120 bytes
	call 0ec0fh		;4c6d   ; copia_a_vram (42c6)
	ld de,06800h		;4c70   ; colores del tercio 2, caracter 00
	ld hl,0b58ch		;4c73   ; colores fondo: Y sus colores
	ld bc,00460h		;4c76   ; 1120 bytes
	call 0ec0fh		;4c79   ; copia_a_vram (42c6)
	ld hl,09ab5h		;4c7c   ; los dibujos de los sprites
	ld de,05800h		;4c7f   ; dibujos de sprite, el 00
	ld bc,006c0h		;4c82   ; 1728 bytes
	call 0ec0fh		;4c85   ; copia_a_vram (42c6)
	call sube_paisaje		;4c88   ; y los de los carteles de esta etapa
	ld hl,00c0eh		;4c8b   ; gris la carretera y verde la tierra
	ld (0e027h),hl		;4c8e   ; color del asfalto
	call bordes_rectos		;4c91
	ld de,04e00h		;4c94   ; la carretera, sin nada encendido
	ld bc,00a00h		;4c97   ; 2560 bytes
	ld l,000h		;4c9a
	call 0ec34h		;4c9c   ; llena_vram (42eb)
	call colorea_carretera		;4c9f
	call nombra_carretera		;4ca2
	call pon_semaforos		;4ca5
	call pon_fondo		;4ca8
	ld hl,04cddh		;4cab   ; lista marcador: Cinco textos: donde, cuantos caracteres y cuales
	call pinta_lista		;4cae
	call 0ec4dh		;4cb1   ; pinta_puntos (70c7) | los puntos
	ld de,0781ch		;4cb4   ; fila 0, columna 28
	ld a,(0e029h)		;4cb7   ; el numero de recorrido, de 1 a 8
	add a,031h		;4cba   ; caracter "1" y siguientes
	call 0ec07h		;4cbc   ; escribe_byte (42be)
	call 0ec7eh		;4cbf   ; pinta_bordes (5a19)
	ld bc,(00007h)		;4cc2   ; el puerto del VDP que dice la BIOS
	inc c			;4cc6   ; el de ordenes, uno mas alla
	ld hl,0e000h		;4cc7   ; copia del registro 1 del VDP
	set 5,(hl)		;4cca
	ld a,(hl)			;4ccc
	out (c),a		;4ccd
	ld a,081h		;4ccf   ; es el registro 1
	out (c),a		;4cd1
	ei			;4cd3
	jp enciende_pantalla		;4cd4

; ----------------------------------------------------------------------
; DATOS reparto_sprites: Primer sprite de cada ficha, por cuatro: jugador,
;   tres rivales y dos objetos del borde
;   0x4cd7..0x4cdd  (6 bytes)
DATA_reparto_sprites:
	defb 000h,020h,034h,048h,05ch,06ch	; 4cd7

; ----------------------------------------------------------------------
; DATOS lista_marcador: Cinco textos: donde, cuantos caracteres y cuales
;   0x4cdd..0x4cf7  (26 bytes)
DATA_lista_marcador:
	defb 005h	; 4cdd
	defw 07801h	; 4cde
	defb 005h	; 4ce0
	defw 04cf7h	; 4ce1  -> DATA_textos_marcador
	defw 0780ch	; 4ce3
	defb 008h	; 4ce5
	defw 04cfch	; 4ce6
	defw 07815h	; 4ce8
	defb 006h	; 4cea
	defw 04d04h	; 4ceb
	defw 07821h	; 4ced
	defb 005h	; 4cef
	defw 04d0ah	; 4cf0
	defw 07827h	; 4cf2
	defb 017h	; 4cf4
	defw 04d0fh	; 4cf5

; ----------------------------------------------------------------------
; DATOS textos_marcador: "SCORE", "0" y TIME dibujado, "COURSE", "SPEED",
;   "000", km/h dibujado y "LEFT 2.00"
;   0x4cf7..0x4d26  (47 bytes)
DATA_textos_marcador:
	defb 053h,043h,04fh,052h,045h	; 4cf7
	defb 030h,02ch,07ah,072h,02eh,03ah,063h,064h	; 4cfc  0,zr.:cd
	defb 043h,04fh,055h,052h,053h,045h	; 4d04
	defb 053h,050h,045h,045h,044h	; 4d0a
	defb 030h,030h,030h,060h,061h,062h,02dh,078h,073h,02fh,03bh,065h,066h,021h,04ch,045h,046h,054h,021h,032h,06fh,030h,030h	; 4d0f  000`ab-xs/;ef!LEFT!2o00

; ======================================================================
; CODIGO 0x4d26..0x4d43  (29 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; =====  Los objetos: la moto, los rivales y los del borde  =====
; ----------------------------------------------------------------------
mueve_objetos:		; Las seis fichas de 0xE220, cada una con la rutina de su tipo
	ld ix,0e220h		;4d26   ; la ficha del jugador
	ld b,006h		;4d2a   ; seis
L_4D2C:
	ld a,(ix+000h)		;4d2c   ; tipo; bit 7, en uso
	and 07fh		;4d2f   ; el tipo, sin el bit de "en uso"
	jr z,mueve_objetos_1		;4d31
	push bc			;4d33
	ld hl,04d41h		;4d34
	call salta_tabla		;4d37   ; y a la rutina
	pop bc			;4d3a
mueve_objetos_1:		; La siguiente
	ld de,00020h		;4d3b
	add ix,de		;4d3e
	djnz L_4D2C		;4d40
	ret			;4d42

; ----------------------------------------------------------------------
; DATOS tabla_tipos: 1 a 8, motos rivales; 9 a 10 y 19 a 1D, nada; 11 a 18,
;   objetos del borde; 1E, el jugador; 1F, el jugador al estrellarse
;   0x4d43..0x4d81  (62 bytes)
DATA_tabla_tipos:
	defw 076fdh,07812h,0786ch,078c3h,07918h,07970h,079c5h,07a1ch	; 4d43
	defw 084e3h,084e3h,084e3h,084e3h,084e3h,084e3h,084e3h,084e3h	; 4d53
	defw 084e4h,08536h,0858ah,085ddh,08630h,08685h,086dah,0872dh	; 4d63
	defw 084e3h,084e3h,084e3h,084e3h,084e3h,04d81h,04e92h	; 4d73

; ======================================================================
; CODIGO 0x4d81..0x4e04  (131 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; =====  El jugador: marchas, velocidad, curvas y derrapes  =====
; ----------------------------------------------------------------------
jugador:		; Tipo 1E: la moto
	bit 7,(ix+000h)		;4d81   ; tipo; bit 7, en uso
	jr nz,jugador_cuadro		;4d85
	ld a,(0e03dh)		;4d87   ; ha chocado
	or a			;4d8a
	jp nz,vuelve		;4d8b   ; se ha estrellado y aun no ha vuelto al centro
	ld hl,09f15h		;4d8e   ; los dibujos de la moto, en su sitio de los sprites
	ld de,05c60h		;4d91   ; dibujos de sprite, el 8C
	ld bc,00100h		;4d94   ; 256 bytes
	call 0ec00h		;4d97   ; pon_direccion (42b7)
	call 0ec12h		;4d9a   ; copia_seguida (42c9)
	ld hl,0552dh		;4d9d   ; seis valores de fabrica
	ld de,0e233h		;4da0   ; altura de la moto
	ld bc,00006h		;4da3   ; 6 bytes
	ldir		;4da6
	ld (ix+00bh),098h		;4da8   ; linea 152
	ld (ix+009h),078h		;4dac   ; columna 120
	ld (ix+004h),003h		;4db0   ; de pie, sin inclinar
	ld hl,04e04h		;4db4   ; cinco sprites
	jp estrena_figura		;4db7
jugador_cuadro:		; Un cuadro de la moto
	call conduce		;4dba   ; mandos, velocidad y todo lo demas
	ld hl,(0e046h)		;4dbd   ; velocidad en km/h
	add hl,hl			;4dc0   ; velocidad por cuatro: lo que avanza la carretera
	add hl,hl			;4dc1   ; por dos, y otra vez
	ld (0e02bh),hl		;4dc2   ; lo que avanza la carretera: velocidad por cuatro
	ld a,(0e233h)		;4dc5   ; altura de la moto
	sub 01eh		;4dc8   ; la altura de la moto, que tiembla en la tierra
	ld (0e22bh),a		;4dca   ; linea del jugador
	ld b,004h		;4dcd   ; bit 2: resta columnas
	ld hl,(0e043h)		;4dcf   ; lo que se va de lado; si es negativo, a la otra parte
	bit 7,h		;4dd2
	jr z,jugador_tope		;4dd4
	ex de,hl			;4dd6   ; en positivo
	xor a			;4dd7
	ld l,a			;4dd8
	ld h,a			;4dd9
	sbc hl,de		;4dda
	ld b,008h		;4ddc   ; bit 3: suma columnas
jugador_tope:		; La moto apenas se mueve en la pantalla: tope a cada lado
	bit 2,b		;4dde   ; hacia que lado
	ld a,(0e229h)		;4de0   ; columna del jugador
	jr z,L_4DEB		;4de3
	cp 018h		;4de5   ; por la izquierda, la columna 24
	jr nc,jugador_mueve		;4de7
	jr jugador_quieto		;4de9
L_4DEB:
	cp 0e0h		;4deb   ; por la derecha, la 224
	jr c,jugador_mueve		;4ded
jugador_quieto:		; Ya no se mueve
	xor a			;4def
	ld b,a			;4df0   ; nada que mover
jugador_mueve:		; Apunta el movimiento y repinta la figura
	ld a,b			;4df1
	ld (0e021h),a		;4df2   ; hacia donde se mueve la ficha: 0 arriba, 1 abajo, 2 izquierda, 3 derecha
	ld (0e022h),hl		;4df5   ; cuanto se mueve de lado
	ld hl,00000h		;4df8   ; ya gastado
	ld (0e043h),hl		;4dfb   ; lo que se mueve la moto de lado, 256 por columna
	call repinta_figura		;4dfe
	jp mueve_x		;4e01

; ----------------------------------------------------------------------
; DATOS figura_jugador: La moto del jugador: 5 sprites y 7 posturas (derrape,
;   muy tumbada, tumbada, recta, tumbada, muy tumbada, derrape); por postura,
;   cinco Y, cinco X y cinco parejas de dibujo y color
;   0x4e04..0x4e92  (142 bytes)
DATA_figura_jugador:
	defb 005h,001h	; 4e04
	defb 000h,010h,000h,010h,017h,0f4h,0f4h,0f4h,0f5h,0ffh,00ch,009h,010h,009h,04ch,001h,050h,001h,054h,001h	; 4e06  ..............L.P.T.
	defb 000h,010h,000h,010h,017h,0f4h,0f4h,0f4h,0f5h,0ffh,00ch,009h,010h,009h,04ch,001h,050h,001h,054h,001h	; 4e1a  ..............L.P.T.
	defb 0fbh,00bh,004h,010h,0fbh,0f6h,0f6h,0f6h,0f8h,0f6h,08ch,009h,090h,009h,094h,001h,098h,001h,08ch,009h	; 4e2e  ....................
	defb 000h,010h,000h,010h,030h,001h,001h,001h,001h,001h,004h,009h,008h,009h,044h,001h,048h,001h,000h,000h	; 4e42  ....0.........D.H...
	defb 0fbh,00bh,004h,010h,0fbh,00ah,00ah,00ah,008h,00ah,09ch,009h,0a0h,009h,0a4h,001h,0a8h,001h,09ch,009h	; 4e56  ....................
	defb 000h,010h,000h,010h,017h,00eh,00ch,00eh,00ch,001h,014h,009h,018h,009h,058h,001h,05ch,001h,060h,001h	; 4e6a  ..............X.\.`.
	defb 000h,010h,000h,010h,017h,00eh,00ch,00eh,00ch,001h,014h,009h,018h,009h,058h,001h,05ch,001h,060h,001h	; 4e7e  ..............X.\.`.

; ======================================================================
; CODIGO 0x4e92..0x4f23  (145 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; =====  El choque  =====
; ----------------------------------------------------------------------
estrellado:		; Tipo 1F: explosion en cinco fases
	bit 7,(ix+000h)		;4e92   ; tipo; bit 7, en uso
	jr nz,estrellado_cuadro		;4e96
	ld hl,08ea4h		;4e98   ; el ruido del choque
	ld (0e301h),hl		;4e9b   ; rutina del efecto que empieza
	ld (ix+004h),000h		;4e9e   ; postura
	ld (ix+006h),012h		;4ea2   ; 18 cuadros por fase
	ld (ix+007h),012h		;4ea6   ; cuadros por paso
fase_choque:		; Prepara la fase siguiente
	ld hl,0e100h		;4eaa   ; los ocho primeros sprites, fuera
	ld de,0e101h		;4ead   ; el byte siguiente
	ld bc,0001fh		;4eb0   ; 31 bytes
	ld (hl),0e0h		;4eb3   ; lineas 0xE0: fuera
	ldir		;4eb5
	ld hl,0a855h		;4eb7   ; los dibujos de las fases 0 y 1
	ld de,05c60h		;4eba
	ld bc,00100h		;4ebd
	ld a,(0e23fh)		;4ec0   ; fase del choque
	or a			;4ec3
	jr z,fase_choque_1		;4ec4
	rrca			;4ec6
	jr c,fase_choque_1		;4ec7
	ld hl,0a915h		;4ec9   ; y los de las demas
fase_choque_1:		; Sube los dibujos y elige la figura
	call 0ec00h		;4ecc   ; pon_direccion (42b7)
	call 0ec12h		;4ecf   ; copia_seguida (42c9)
	ld hl,04f28h		;4ed2   ; figura choque 1: Fase 0: el estallido, dos sprites
	ld a,(0e23fh)		;4ed5   ; fase del choque
	or a			;4ed8   ; fase 0: el estallido
	jp z,estrena_figura		;4ed9
	ld hl,04f32h		;4edc   ; figura choque 2: Fases 1 y 3: la bola, cuatro sprites
	rrca			;4edf   ; las impares
	jp c,estrena_figura		;4ee0
	ld hl,04f44h		;4ee3   ; y las pares
	jp estrena_figura		;4ee6
estrellado_cuadro:		; La moto se frena sola, 8 km/h por cuadro
	ld hl,(0e046h)		;4ee9   ; velocidad en km/h
	ld de,0fff8h		;4eec   ; menos 8
	add hl,de			;4eef
	jr c,estrellado_1		;4ef0
	ld hl,00000h		;4ef2
	ld (0e23ah),hl		;4ef5   ; se suma el empuje de la curva
	ld a,0ffh		;4ef8   ; el motor, de golpe a su sitio
	ld (0e23ch),a		;4efa   ; el motor va de golpe a su nota
estrellado_1:		; La carretera sigue corriendo mientras
	ld (0e046h),hl		;4efd   ; velocidad en km/h
	add hl,hl			;4f00   ; por cuatro
	add hl,hl			;4f01
	ld (0e02bh),hl		;4f02   ; lo que avanza la carretera: velocidad por cuatro
	ld a,(0e23fh)		;4f05   ; fase del choque
	rrca			;4f08   ; en las fases impares cuenta de dos en dos: duran la mitad
	jr nc,estrellado_2		;4f09
estrellado_2:		; Espera a que acabe la fase
	call toca_animar		;4f0b
	ret nz			;4f0e
	ld hl,0e23fh		;4f0f   ; fase del choque
	inc (hl)			;4f12
	ld a,(hl)			;4f13
	cp 005h		;4f14   ; cinco fases
	jp c,fase_choque		;4f16
	xor a			;4f19
	ld (hl),a			;4f1a   ; fase 0, para la proxima
	call quita_objeto		;4f1b   ; se quita la explosion
	ld (ix+000h),01eh		;4f1e   ; y vuelve la moto
	ret			;4f22

; ----------------------------------------------------------------------
; DATOS restos_4f23: Cinco bytes que no lee nadie
;   0x4f23..0x4f28  (5 bytes)
DATA_restos_4f23:
	defb 001h,002h,001h,002h,000h	; 4f23

; ----------------------------------------------------------------------
; DATOS figura_choque_1: Fase 0: el estallido, dos sprites
;   0x4f28..0x4f32  (10 bytes)
DATA_figura_choque_1:
	defb 002h,001h	; 4f28
	defb 010h,010h	; 4f2a
	defb 000h,000h	; 4f2c
	defb 08ch,00bh,090h,00fh	; 4f2e

; ----------------------------------------------------------------------
; DATOS figura_choque_2: Fases 1 y 3: la bola, cuatro sprites
;   0x4f32..0x4f44  (18 bytes)
DATA_figura_choque_2:
	defb 004h,001h	; 4f32
	defb 010h,000h,010h,010h	; 4f34
	defb 002h,000h,000h,010h	; 4f38
	defb 094h,00bh,098h,009h,09ch,009h,0a0h,009h	; 4f3c  ........

; ----------------------------------------------------------------------
; DATOS figura_choque_3: Fases 2 y 4: la llamarada, ocho sprites
;   0x4f44..0x4f66  (34 bytes)
DATA_figura_choque_3:
	defb 008h,001h	; 4f44
	defb 001h,001h,00fh,011h,000h,000h,010h,010h	; 4f46  ........
	defb 004h,014h,004h,014h,000h,010h,000h,010h	; 4f4e  ........
	defb 08ch,00bh,090h,00bh,094h,00bh,098h,00bh,09ch,009h,0a0h,009h,0a4h,009h,0a8h,009h	; 4f56  ................

; ======================================================================
; CODIGO 0x4f66..0x551f  (1465 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; =====  Los mandos del jugador  =====
; ----------------------------------------------------------------------
conduce:		; Lee los mandos y calcula la velocidad, la postura y el movimiento lateral
	ld a,(0e002h)		;4f66   ; botones pulsados: 0 arriba, 1 abajo, 2 izquierda, 3 derecha, 4 freno, 5 gas
	ld (0e041h),a		;4f69   ; botones de este cuadro
	ld a,(0e013h)		;4f6c   ; estado; bit 7, ya se ha entrado
	and 07fh		;4f6f   ; sin el bit 7
	cp 004h		;4f71   ; en la meta la moto va sola
	jp z,conduce_meta		;4f73
	cp 005h		;4f76   ; y en el fin de la partida no se mueve
	ret z			;4f78
	ld a,(0e04ch)		;4f79   ; segundos que quedan
	or a			;4f7c   ; sin tiempo no hay gas
	jr nz,conduce_1		;4f7d
	ld hl,0e041h		;4f7f   ; botones de este cuadro
	res 5,(hl)		;4f82   ; suelta el acelerador
	set 4,(hl)		;4f84   ; y frena
conduce_1:		; Cambio de marcha recien hecho?
	ld a,(0e23dh)		;4f86   ; acaba de cambiar de marcha
	or a			;4f89
	jr z,acelera		;4f8a
	ld (ix+01dh),000h		;4f8c   ; jugador: acaba de cambiar de marcha
	ld a,0ffh		;4f90   ; el motor pega el salto de una vez
	ld (0e23ch),a		;4f92   ; el motor va de golpe a su nota
acelera:		; Segun la marcha: tope de velocidad y tabla de aceleracion
	ld a,(0e22fh)		;4f95   ; marcha: 0 corta, 1 media, 2 larga
	sub 001h		;4f98   ; 0 corta, 1 media, 2 larga
	jr c,marcha_corta		;4f9a
	jr z,L_4FA6		;4f9c
	ld de,05533h		;4f9e   ; larga: la tabla entera
	ld bc,0fed3h		;4fa1   ; menos 301: el tope
	jr acelera_1		;4fa4
L_4FA6:
	ld de,0558dh		;4fa6   ; media: 90 mas alla en la misma tabla
	ld bc,0ff32h		;4fa9   ; menos 206
	jr acelera_1		;4fac
marcha_corta:		; Corta: 180 mas alla
	ld de,055e7h		;4fae
	ld bc,0ff8ch		;4fb1   ; menos 116
acelera_1:		; Compara con el tope
	ld hl,(0e046h)		;4fb4   ; velocidad en km/h
	add hl,bc			;4fb7
	ld bc,0ff00h		;4fb8   ; si se pasa, pierde 1 km/h por cuadro
	jr c,pierde		;4fbb
	ld a,(0e041h)		;4fbd   ; botones de este cuadro
	bit 5,a		;4fc0   ; el acelerador
	ld bc,0ffb4h		;4fc2   ; sin gas, pierde 0,3 km/h por cuadro
	jr z,pierde		;4fc5
	ld hl,(0e046h)		;4fc7   ; velocidad en km/h
	add hl,de			;4fca   ; con gas, lo que diga la tabla a esa velocidad
	ld e,(hl)			;4fcb   ; en 256 avos de km/h por cuadro
	ld d,000h		;4fcc   ; DE = el indice
	ld hl,(0e045h)		;4fce   ; velocidad, la fraccion
	add hl,de			;4fd1
	ld (0e045h),hl		;4fd2   ; velocidad, la fraccion
	ld a,(0e047h)		;4fd5   ; velocidad, byte alto
	adc a,000h		;4fd8
	ld (0e047h),a		;4fda   ; velocidad, byte alto
	jr frena		;4fdd
pierde:		; Resta BC a la velocidad, que lleva 8 bits de fraccion
	ld hl,(0e045h)		;4fdf   ; velocidad, la fraccion
	add hl,bc			;4fe2
	ld (0e045h),hl		;4fe3   ; velocidad, la fraccion
	ld a,(0e047h)		;4fe6   ; velocidad, byte alto
	adc a,0ffh		;4fe9
	ld (0e047h),a		;4feb   ; velocidad, byte alto
	jr c,frena		;4fee
parado:		; Por debajo de cero, cero
	ld hl,00000h		;4ff0
	ld (0e046h),hl		;4ff3   ; velocidad en km/h
	ld (0e045h),hl		;4ff6   ; velocidad, la fraccion
	ld (0e23ah),hl		;4ff9   ; se suma el empuje de la curva
	jr cambia_marcha		;4ffc
frena:		; Con el freno, 0,8 km/h menos por cuadro
	ld a,(0e041h)		;4ffe   ; botones de este cuadro
	bit 4,a		;5001   ; el freno
	jr z,tono_motor		;5003
	ld de,0ff34h		;5005   ; menos 204 de 256
	ld hl,(0e045h)		;5008   ; velocidad, la fraccion
	add hl,de			;500b
	ld (0e045h),hl		;500c   ; velocidad, la fraccion
	ld a,(0e047h)		;500f   ; velocidad, byte alto
	adc a,0ffh		;5012
	ld (0e047h),a		;5014   ; velocidad, byte alto
	jr nc,parado		;5017
tono_motor:		; La nota del motor sale de la velocidad y la marcha
	ld hl,(0e046h)		;5019   ; velocidad en km/h
	srl h		;501c   ; media velocidad
	rr l		;501e
	ld a,(0e22fh)		;5020   ; marcha: 0 corta, 1 media, 2 larga
	sub 001h		;5023
	jr c,tono_corta		;5025
	jr z,tono_media		;5027
	ld de,0574ah		;5029   ; larga
	jr tono_2		;502c
tono_corta:		; Corta: hasta 192 km/h
	ld b,060h		;502e   ; 96
	ld de,0565fh		;5030   ; tono en corta: Nota del motor por cada 2 km/h, en corta
	jr tono_1		;5033
tono_media:		; Media: hasta 284
	ld b,08eh		;5035   ; 142
	ld de,056beh		;5037   ; tono en media: En media
tono_1:		; Por encima, la nota mas alta
	ld a,l			;503a
	cp b			;503b
	jr c,tono_2		;503c
	ld a,03fh		;503e   ; 63
	jr tono_guarda		;5040
tono_2:		; De la tabla de esa marcha
	add hl,de			;5042
	ld a,(hl)			;5043   ; la nota
tono_guarda:		; La nota que persigue el motor
	ld (0e23bh),a		;5044   ; nota del motor
cambia_marcha:		; Arriba reduce y abajo sube
	ld a,(0e041h)		;5047   ; botones de este cuadro
	and 003h		;504a   ; solo arriba y abajo
	jr z,mide_curva		;504c
	ld b,a			;504e
	ld a,(0e042h)		;504f   ; botones del cuadro anterior
	and 003h		;5052
	cp b			;5054   ; hay que soltar entre cambio y cambio
	jr z,mide_curva		;5055
	dec b			;5057   ; 1 es arriba
	jr nz,marcha_mas		;5058   ; arriba?
	ld a,(0e22fh)		;505a   ; marcha: 0 corta, 1 media, 2 larga
	or a			;505d
	jr z,mide_curva		;505e   ; ya estaba en la corta
	dec a			;5060   ; la mas corta de las dos
	jr marcha_guarda		;5061
marcha_mas:		; Abajo
	ld a,(0e22fh)		;5063   ; marcha: 0 corta, 1 media, 2 larga
	cp 002h		;5066   ; ya estaba en la larga
	jr z,mide_curva		;5068
	inc a			;506a   ; la mas larga de las dos
marcha_guarda:		; La marcha nueva
	ld (0e22fh),a		;506b   ; marcha: 0 corta, 1 media, 2 larga
	ld (ix+01dh),0ffh		;506e   ; jugador: acaba de cambiar de marcha
mide_curva:		; Pasa la curvatura a una clase: 0 recta; 1 a 3, a la izquierda, de fuerte a floja; 4 a 6, a la derecha, de floja a fuerte
	ld hl,(0e036h)		;5072   ; curvatura, con signo
	ld d,h			;5075
	ld e,l			;5076
	bit 7,h		;5077   ; el signo
	jr nz,mide_curva_menos		;5079
	ld bc,0fe40h		;507b   ; 448 o mas: clase 6
	add hl,bc			;507e   ; llega?
	ld b,006h		;507f   ; clase 6
	jp c,conduce_2		;5081
	ld h,d			;5084
	ld l,e			;5085
	ld bc,0ff00h		;5086   ; 256 o mas: clase 5
	add hl,bc			;5089
	ld b,005h		;508a   ; clase 5
	jp c,conduce_2		;508c
	ex de,hl			;508f
	ld bc,0ffc0h		;5090   ; 64 o mas: clase 4
	add hl,bc			;5093
	ld b,004h		;5094   ; clase 4
	jp c,conduce_2		;5096
	ld b,000h		;5099   ; casi recta: 0
	jr conduce_2		;509b
mide_curva_menos:		; El otro lado
	ld bc,001c0h		;509d   ; -448 o menos: clase 1
	add hl,bc			;50a0
	ld b,001h		;50a1   ; clase 1
	jr nc,conduce_2		;50a3
	ld h,d			;50a5
	ld l,e			;50a6
	ld bc,00100h		;50a7   ; -256: clase 2
	add hl,bc			;50aa
	ld b,002h		;50ab   ; clase 2
	jr nc,conduce_2		;50ad
	ex de,hl			;50af
	ld bc,00040h		;50b0   ; -64: clase 3
	add hl,bc			;50b3
	ld b,003h		;50b4   ; clase 3
	jr nc,conduce_2		;50b6
	ld b,000h		;50b8   ; casi recta: 0
conduce_2:		; Con la clase de curva, los mandos de lado
	ld (ix+011h),b		;50ba   ; jugador: clase de curva; rival: cuadros que se queda recto
	ld a,(0e040h)		;50bd   ; derrapando: 1 a la izquierda, 2 a la derecha
	or a			;50c0
	jp nz,derrapa		;50c1   ; derrapando no obedece
	ld a,(0e041h)		;50c4   ; botones de este cuadro
	bit 2,a		;50c7   ; izquierda
	jp nz,izquierda		;50c9
	bit 3,a		;50cc   ; derecha
	jp nz,derecha		;50ce
	ld hl,00000h		;50d1   ; sin tocar nada no se va de lado por si misma
	ld (0e043h),hl		;50d4   ; lo que se mueve la moto de lado, 256 por columna
	ld b,000h		;50d7
	ld a,(0e231h)		;50d9   ; clase de curva, de 0 a 6
	or a			;50dc
	jr z,conduce_4		;50dd   ; en recta o casi, nada
	cp 003h		;50df
	jr z,conduce_4		;50e1
	cp 004h		;50e3
	jr z,conduce_4		;50e5
	jr c,conduce_3		;50e7
	ld a,(0e224h)		;50e9   ; postura del jugador
	bit 2,a		;50ec   ; posturas 4 a 6: tumbada a la derecha
	jr z,conduce_4		;50ee
	dec b			;50f0   ; si, a la mitad
	jr conduce_4		;50f1
conduce_3:		; Curva a la izquierda: mira si la moto esta tumbada hacia ella
	ld a,(0e224h)		;50f3   ; postura del jugador
	cp 003h		;50f6   ; posturas 0 a 2: tumbada a la izquierda
	jr nc,conduce_4		;50f8
	dec b			;50fa   ; si, a la mitad
conduce_4:		; Se frena la deriva a la mitad si va tumbada al lado bueno
	ld a,b			;50fb
	ld (0e239h),a		;50fc   ; va tumbada hacia dentro de la curva
	ld hl,(0e046h)		;50ff   ; velocidad en km/h
	ld de,0fff6h		;5102   ; menos de 10 km/h?
	add hl,de			;5105   ; menos 10
	jr nc,endereza		;5106
	ld a,(0e231h)		;5108   ; clase de curva, de 0 a 6
	or a			;510b
	jr z,endereza		;510c
	cp 003h		;510e
	jr z,endereza		;5110
	cp 004h		;5112
	jr z,endereza		;5114
	ld a,(0e232h)		;5116   ; hacia donde se tumbo: 1 izquierda, 2 derecha
	jr nc,conduce_5		;5119
	cp 002h		;511b
	jr z,endereza		;511d
	jr conduce_6		;511f
conduce_5:		; Deprisa y tumbada al otro lado
	dec a			;5121
	jr z,endereza		;5122
conduce_6:		; A medio tumbar
	ld a,(0e224h)		;5124   ; postura del jugador
	bit 0,a		;5127   ; posturas 1, 3 y 5
	jr nz,deriva		;5129
	ld (ix+010h),000h		;512b   ; un 0 o un 0x18 que no lee nadie
	jr deriva		;512f
endereza:		; Sin izquierda ni derecha, la moto se pone recta poco a poco
	ld a,(0e041h)		;5131   ; botones de este cuadro
	and 00ch		;5134   ; izquierda o derecha
	jr nz,endereza_1		;5136
	ld a,(0e235h)		;5138   ; cuadros sin torcer
	inc a			;513b
	ld (0e235h),a		;513c   ; cuadros sin torcer
	cp 007h		;513f   ; cada 7 cuadros
	jr c,deriva		;5141
	xor a			;5143
	ld (0e235h),a		;5144   ; cuadros sin torcer
endereza_1:		; Un paso hacia la postura 3, que es la recta
	ld a,(0e224h)		;5147   ; postura del jugador
	cp 003h		;514a   ; que lado
	inc a			;514c
	jr c,endereza_2		;514d
	cp 005h		;514f
	dec a			;5151
	dec a			;5152
	jr nc,endereza_2		;5153
	ld (ix+012h),000h		;5155   ; hacia donde se tumbo
	ld (ix+010h),000h		;5159   ; un 0 o un 0x18 que no lee nadie
	ld a,003h		;515d   ; recta
endereza_2:		; La postura nueva
	ld (0e224h),a		;515f   ; postura del jugador
deriva:		; La curva empuja la moto hacia fuera, mas cuanto mas deprisa
	ld a,(0e231h)		;5162   ; clase de curva, de 0 a 6
	cp 004h		;5165   ; a la izquierda o a la derecha?
	jr c,deriva_otro_lado		;5167   ; clases 0 a 3
	jp z,mueve_lateral		;5169   ; la 4 es floja: no empuja
	ld hl,(0e046h)		;516c   ; velocidad en km/h
	ex de,hl			;516f
	cp 006h		;5170   ; la 6, la mas cerrada
	jr nz,deriva_1		;5172
	ld l,e			;5174   ; empuja tres cuartos de la velocidad; la 5, la velocidad entera
	ld h,d			;5175
	add hl,hl			;5176
	add hl,de			;5177   ; por tres
	srl h		;5178   ; HL entre dos
	rr l		;517a
	srl h		;517c   ; HL entre dos
	rr l		;517e
	ex de,hl			;5180
deriva_1:		; A la mitad si va bien tumbada
	ld a,(0e239h)		;5181   ; va tumbada hacia dentro de la curva
	or a			;5184
	jr z,deriva_2		;5185
	srl d		;5187   ; DE entre dos
	rr e		;5189
deriva_2:		; Se suma a lo que se mueve de lado
	ld hl,(0e043h)		;518b   ; lo que se mueve la moto de lado, 256 por columna
	add hl,de			;518e   ; el empuje
	ld (0e043h),hl		;518f   ; lo que se mueve la moto de lado, 256 por columna
	ld a,(0e031h)		;5192   ; clase del tramo
	cp 040h		;5195   ; solo en los tramos 40 a 51, las eses
	jp c,mueve_lateral		;5197
	cp 052h		;519a
	jp nc,mueve_lateral		;519c
	ld a,(0e072h)		;519f   ; pasada la mitad de la ese
	or a			;51a2
	jp z,mueve_lateral		;51a3
	ld a,(0e040h)		;51a6   ; derrapando: 1 a la izquierda, 2 a la derecha
	or a			;51a9   ; y derrapando
	jp z,mueve_lateral		;51aa
	ld a,(0e035h)		;51ad   ; linea por la que va el cambio de la carretera
	cp 030h		;51b0   ; antes de la linea 48
	jp nc,mueve_lateral		;51b2
	ld a,l			;51b5   ; empuja al reves
	cpl			;51b6
	ld l,a			;51b7
	ld a,h			;51b8
	cpl			;51b9
	ld h,a			;51ba
	inc hl			;51bb   ; complemento a dos
	ld (0e043h),hl		;51bc   ; lo que se mueve la moto de lado, 256 por columna
	jr mueve_lateral		;51bf
deriva_otro_lado:		; Lo mismo en las clases 1 y 2
	or a			;51c1
	jr z,mueve_lateral		;51c2
	cp 003h		;51c4   ; la 3 es floja
	jr z,mueve_lateral		;51c6
	ld hl,(0e046h)		;51c8   ; velocidad en km/h
	dec a			;51cb   ; la 1, la mas cerrada
	jr nz,deriva_otro_lado_1		;51cc
	ld e,l			;51ce
	ld d,h			;51cf
	add hl,hl			;51d0
	add hl,de			;51d1   ; por tres
	srl h		;51d2   ; HL entre dos
	rr l		;51d4
	srl h		;51d6   ; HL entre dos
	rr l		;51d8
deriva_otro_lado_1:		; A la mitad si va bien tumbada
	ld a,(0e239h)		;51da   ; va tumbada hacia dentro de la curva
	or a			;51dd
	jr z,deriva_otro_lado_2		;51de
	srl h		;51e0   ; HL entre dos
	rr l		;51e2
deriva_otro_lado_2:		; Con el signo cambiado
	ld a,l			;51e4   ; HL, con el signo cambiado
	cpl			;51e5
	ld l,a			;51e6
	ld a,h			;51e7
	cpl			;51e8
	ld h,a			;51e9
	inc hl			;51ea   ; complemento a dos
	ex de,hl			;51eb
	ld hl,(0e043h)		;51ec   ; lo que se mueve la moto de lado, 256 por columna
	add hl,de			;51ef   ; el empuje
	ld (0e043h),hl		;51f0   ; lo que se mueve la moto de lado, 256 por columna
mueve_lateral:		; Suma el movimiento a la posicion en la carretera, de 0 a 168
	ld hl,(0e043h)		;51f3   ; lo que se mueve la moto de lado, 256 por columna
	ex de,hl			;51f6
	ld hl,(0e048h)		;51f7   ; posicion en la carretera, la fraccion
	add hl,de			;51fa
	ld a,h			;51fb
	cp 0c0h		;51fc   ; por debajo de cero ha dado la vuelta
	jr nc,lateral_cero		;51fe
	cp 0a9h		;5200   ; 169
	jr c,lateral_guarda		;5202
	ld hl,0a800h		;5204   ; tope: 168
	jr lateral_guarda		;5207
lateral_cero:		; El otro tope
	ld hl,00000h		;5209
lateral_guarda:		; Donde esta la moto
	ld (0e048h),hl		;520c   ; posicion en la carretera, la fraccion
mira_tierra:		; Fuera de la carretera?
	ld (ix+013h),0b6h		;520f   ; jugador: altura
	ld a,(0e049h)		;5213   ; posicion en la carretera: 0 a la derecha, 84 el centro, 168 a la izquierda
	cp 009h		;5216   ; menos de 9
	jr c,en_tierra		;5218
	cp 09ah		;521a   ; o 154 o mas: esta en la tierra
	jr c,mira_derrape		;521c
en_tierra:		; Frena mas cuanto mas larga es la marcha
	ld de,0ffb4h		;521e   ; 0,3 km/h por cuadro en corta
	ld a,(0e22fh)		;5221   ; marcha: 0 corta, 1 media, 2 larga
	or a			;5224
	jr z,en_tierra_1		;5225
	sla e		;5227   ; el doble en media
	rl d		;5229
	dec a			;522b
	jr z,en_tierra_1		;522c
	sla e		;522e   ; y cuatro veces en larga
	rl d		;5230
en_tierra_1:		; Resta y no baja de cero
	ld hl,(0e045h)		;5232   ; velocidad, la fraccion
	add hl,de			;5235
	ld (0e045h),hl		;5236   ; velocidad, la fraccion
	ld a,(0e047h)		;5239   ; velocidad, byte alto
	adc a,0ffh		;523c
	ld (0e047h),a		;523e   ; velocidad, byte alto
	jr c,tiembla		;5241
	ld hl,00000h		;5243
	ld (0e045h),hl		;5246   ; velocidad, la fraccion
	ld (0e046h),hl		;5249   ; velocidad en km/h
	ld (0e23ah),hl		;524c   ; se suma el empuje de la curva
	jr mira_derrape		;524f
tiembla:		; La moto da botes
	ld a,(0e03eh)		;5251   ; cuadros desde el ultimo bote
	or a			;5254
	jr nz,tiembla_1		;5255
	ld a,(0e233h)		;5257   ; sube dos lineas
	sub 002h		;525a   ; dos lineas arriba
	ld (0e233h),a		;525c   ; altura de la moto
	ld hl,08e4ah		;525f   ; y suena
	ld (0e301h),hl		;5262   ; rutina del efecto que empieza
	xor a			;5265
tiembla_1:		; El tiempo entre bote y bote, segun la velocidad
	ld b,a			;5266
	ld d,007h		;5267   ; 7 cuadros
	ld hl,(0e046h)		;5269   ; velocidad en km/h
	ld a,h			;526c
	or a			;526d
	jr nz,tiembla_2		;526e
	ld a,l			;5270   ; menos de 256 km/h
	cp 03ch		;5271   ; por debajo de 60 km/h, 10
	jr nc,tiembla_2		;5273
	ld d,00ah		;5275
	cp 01eh		;5277   ; de 30, 15
	jr nc,tiembla_2		;5279
	ld d,00fh		;527b
	cp 00dh		;527d   ; y de 13, 23
	jr nc,tiembla_2		;527f
	ld d,017h		;5281
tiembla_2:		; Cuenta
	ld a,b			;5283
	inc a			;5284
	cp d			;5285   ; toca otro bote?
	jr c,tiembla_3		;5286
	xor a			;5288
tiembla_3:		; Guarda la cuenta
	ld (0e03eh),a		;5289   ; cuadros desde el ultimo bote
mira_derrape:		; En una curva cerrada, demasiado deprisa y torciendo mas, la moto derrapa
	ld a,(0e040h)		;528c   ; derrapando: 1 a la izquierda, 2 a la derecha
	or a			;528f
	jr nz,pon_tocable		;5290
	ld a,(0e231h)		;5292   ; clase de curva, de 0 a 6
	or a			;5295
	jp z,pon_tocable		;5296
	cp 003h		;5299
	jp z,pon_tocable		;529b
	cp 004h		;529e
	jp z,pon_tocable		;52a0
	ld de,0fee3h		;52a3   ; curvas de clase 2 y 5: desde 285 km/h
	cp 002h		;52a6
	jr z,mira_derrape_1		;52a8
	cp 005h		;52aa
	jr z,mira_derrape_1		;52ac
	ld de,0ff08h		;52ae   ; clases 1 y 6, las fuertes: desde 248
mira_derrape_1:		; Va mas deprisa?
	ld hl,(0e046h)		;52b1   ; velocidad en km/h
	add hl,de			;52b4   ; menos el limite
	jp nc,pon_tocable		;52b5
	cp 004h		;52b8
	ld a,(0e041h)		;52ba   ; botones de este cuadro
	ld b,(ix+012h)		;52bd   ; hacia donde se tumbo
	jr c,mira_derrape_2		;52c0
	bit 3,a		;52c2   ; y torciendo a la derecha
	jp z,pon_tocable		;52c4
	ld a,b			;52c7   ; ya tumbada?
	cp 002h		;52c8   ; con la moto ya tumbada a ese lado
	jr nz,pon_tocable		;52ca
	ld (0e040h),a		;52cc   ; derrapando: 1 a la izquierda, 2 a la derecha
	jr pon_tocable		;52cf
mira_derrape_2:		; En las otras curvas, a la izquierda
	bit 2,a		;52d1   ; izquierda
	jp z,pon_tocable		;52d3
	ld a,b			;52d6
	cp 001h		;52d7
	jr nz,pon_tocable		;52d9
	ld (0e040h),a		;52db   ; derrapando: 1 a la izquierda, 2 a la derecha
pon_tocable:		; El hueco que ocupa la moto para los choques, segun la postura
	ld a,(0e224h)		;52de   ; postura del jugador
	add a,a			;52e1   ; dos bytes por postura
	ld c,a			;52e2
	ld b,000h		;52e3   ; BC = el indice
	ld hl,0551fh		;52e5   ; tocable jugador: Por postura: donde empieza y cuanto ocupa a lo ancho
	add hl,bc			;52e8
	ld a,(0e229h)		;52e9   ; columna del jugador
	add a,(hl)			;52ec
	ld (0e03bh),a		;52ed   ; donde empieza la moto a lo ancho
	inc hl			;52f0
	add a,(hl)			;52f1   ; mas el ancho
	ld (0e03ch),a		;52f2   ; donde acaba
	ld a,(0e041h)		;52f5   ; botones de este cuadro
	ld (0e042h),a		;52f8   ; botones del cuadro anterior
	ld a,(0e03dh)		;52fb   ; ha chocado
	or a			;52fe
	ret z			;52ff
	ld (ix+000h),01fh		;5300   ; si ha chocado, la proxima vez sera la explosion
	ret			;5304
izquierda:		; Tuerce a la izquierda
	xor a			;5305
	ld (0e235h),a		;5306   ; cuadros sin torcer
	ld a,(0e232h)		;5309   ; hacia donde se tumbo: 1 izquierda, 2 derecha
	or a			;530c   ; ya estaba tumbada a ese lado
	jr z,izquierda_1		;530d
	dec a			;530f
	jr z,izquierda_1		;5310
	ld a,(0e231h)		;5312   ; clase de curva, de 0 a 6
	cp 005h		;5315   ; curvas cerradas a la derecha
	jr nc,izquierda_3		;5317   ; en una curva cerrada a la derecha sigue yendose
	jp endereza		;5319
izquierda_1:		; Se tumba
	ld (ix+012h),001h		;531c   ; hacia donde se tumbo
	ld b,002h		;5320   ; postura 2
	ld a,(0e230h)		;5322   ; cuadros seguidos torciendo
	inc a			;5325   ; un cuadro mas
	cp 019h		;5326   ; 25 cuadros seguidos y se tumba del todo
	jr c,izquierda_2		;5328
	dec a			;532a
	dec b			;532b   ; postura 1
izquierda_2:		; Postura 2, y 1 si se tumba del todo
	ld (0e230h),a		;532c   ; cuadros seguidos torciendo
	ld a,b			;532f
	ld (0e224h),a		;5330   ; postura del jugador
izquierda_3:		; Cuanto se mueve de lado
	xor a			;5333
	ld (0e23ah),a		;5334   ; se suma el empuje de la curva
	ld a,(0e231h)		;5337   ; clase de curva, de 0 a 6
	ld de,00200h		;533a   ; dos columnas por cuadro
	or a			;533d
	jr z,izquierda_5		;533e
	cp 004h		;5340   ; a la derecha?
	jr nc,izquierda_4		;5342
	dec d			;5344   ; en una curva fuerte a la izquierda, una
	dec a			;5345
	jr z,izquierda_5		;5346
	ld e,080h		;5348   ; en las demas a la izquierda, una y media
	jr izquierda_5		;534a
izquierda_4:		; En una curva a la derecha: se va hacia fuera
	ld a,0ffh		;534c   ; el empuje de la curva se suma
	ld (0e23ah),a		;534e   ; se suma el empuje de la curva
	ld a,(0e224h)		;5351   ; postura del jugador
	inc d			;5354
	cp 003h		;5355   ; ya tumbada a la izquierda, tres columnas
	jr c,izquierda_5		;5357
	ld a,(0e231h)		;5359   ; clase de curva, de 0 a 6
	dec d			;535c
	cp 006h		;535d
	jr z,izquierda_5		;535f
	ld de,00180h		;5361   ; una y media
izquierda_5:		; Despacio se tuerce menos
	ld hl,(0e046h)		;5364   ; velocidad en km/h
	ld a,h			;5367
	or a			;5368
	jr nz,izquierda_6		;5369
	ld a,l			;536b
	or a			;536c
	jp z,mira_tierra		;536d   ; parada no se mueve
	cp 046h		;5370   ; por debajo de 70 km/h, la mitad
	jr nc,izquierda_6		;5372
	srl d		;5374   ; DE entre dos
	rr e		;5376
	cp 028h		;5378   ; de 40, un cuarto
	jr nc,izquierda_6		;537a
	srl d		;537c   ; DE entre dos
	rr e		;537e
	cp 014h		;5380   ; de 20, un octavo
	jr nc,izquierda_6		;5382
	srl e		;5384
	cp 00ah		;5386   ; de 10, un dieciseisavo
	jr nc,izquierda_6		;5388
	srl e		;538a
izquierda_6:		; Guarda el movimiento
	ex de,hl			;538c
	ld (0e043h),hl		;538d   ; lo que se mueve la moto de lado, 256 por columna
	ld a,(0e23ah)		;5390   ; se suma el empuje de la curva
	or a			;5393
	jp z,mueve_lateral		;5394
	jp deriva		;5397   ; y en curva, el empuje
derecha:		; Tuerce a la derecha: lo mismo, del reves
	xor a			;539a
	ld (0e235h),a		;539b   ; cuadros sin torcer
	ld a,(0e232h)		;539e   ; hacia donde se tumbo: 1 izquierda, 2 derecha
	or a			;53a1
	jr z,derecha_1		;53a2
	dec a			;53a4
	jr nz,derecha_1		;53a5
	ld a,(0e231h)		;53a7   ; clase de curva, de 0 a 6
	dec a			;53aa
	jr z,derecha_3		;53ab
	dec a			;53ad
	jr z,derecha_3		;53ae
	jp endereza		;53b0
derecha_1:		; Se tumba
	ld (ix+012h),002h		;53b3   ; hacia donde se tumbo
	ld b,004h		;53b7   ; postura 4
	ld a,(0e230h)		;53b9   ; cuadros seguidos torciendo
	inc a			;53bc   ; un cuadro mas
	cp 019h		;53bd   ; 25 cuadros seguidos
	jr c,derecha_2		;53bf
	dec a			;53c1
	inc b			;53c2   ; postura 5
derecha_2:		; Postura 4, y 5 si se tumba del todo
	ld (0e230h),a		;53c3   ; cuadros seguidos torciendo
	ld a,b			;53c6
	ld (0e224h),a		;53c7   ; postura del jugador
derecha_3:		; Cuanto se mueve de lado
	xor a			;53ca
	ld (0e23ah),a		;53cb   ; se suma el empuje de la curva
	ld a,(0e231h)		;53ce   ; clase de curva, de 0 a 6
	ld de,00200h		;53d1   ; dos columnas
	or a			;53d4
	jr z,derecha_5		;53d5
	cp 003h		;53d7   ; clases 1 y 2, a la izquierda
	jr c,derecha_4		;53d9
	dec d			;53db   ; una
	cp 006h		;53dc   ; la clase 6, la fuerte a la derecha
	jr z,derecha_5		;53de
	ld e,080h		;53e0   ; una y media
	jr derecha_5		;53e2
derecha_4:		; En una curva a la izquierda, se va hacia fuera
	ld a,0ffh		;53e4   ; se suma el empuje
	ld (0e23ah),a		;53e6   ; se suma el empuje de la curva
	ld a,(0e224h)		;53e9   ; postura del jugador
	inc d			;53ec   ; tres
	cp 003h		;53ed   ; ya tumbada a la derecha
	jr nc,derecha_5		;53ef
	ld a,(0e231h)		;53f1   ; clase de curva, de 0 a 6
	dec d			;53f4   ; dos
	dec a			;53f5
	jr z,derecha_5		;53f6
	ld de,00180h		;53f8   ; una y media
derecha_5:		; Despacio se tuerce menos
	ld hl,(0e046h)		;53fb   ; velocidad en km/h
	ld a,h			;53fe
	or a			;53ff
	jr nz,derecha_6		;5400
	ld a,l			;5402
	or a			;5403
	jp z,mira_tierra		;5404
	cp 046h		;5407   ; por debajo de 70 km/h, la mitad
	jr nc,derecha_6		;5409
	srl d		;540b   ; DE entre dos
	rr e		;540d
	cp 028h		;540f   ; de 40, un cuarto
	jr nc,derecha_6		;5411
	srl d		;5413   ; DE entre dos
	rr e		;5415
	cp 014h		;5417   ; de 20, un octavo
	jr nc,derecha_6		;5419
	srl e		;541b
	cp 00ah		;541d   ; de 10, un dieciseisavo
	jr nc,derecha_6		;541f
	srl e		;5421
derecha_6:		; Con el signo cambiado
	ex de,hl			;5423
	ld a,l			;5424   ; HL, con el signo cambiado
	cpl			;5425
	ld l,a			;5426
	ld a,h			;5427
	cpl			;5428
	ld h,a			;5429
	inc hl			;542a   ; complemento a dos
	ld (0e043h),hl		;542b   ; lo que se mueve la moto de lado, 256 por columna
	ld a,(0e23ah)		;542e   ; se suma el empuje de la curva
	or a			;5431
	jp z,mueve_lateral		;5432
	jp deriva		;5435

; ----------------------------------------------------------------------
; =====  Vuelta a la carretera, meta y derrape  =====
; ----------------------------------------------------------------------
vuelve:		; Tras estrellarse: la moto se va sola al centro, una columna por cuadro
	ld a,(0e001h)		;5438   ; marcas de la partida: 1 puntos al tope, 2 sin tiempo, 3 muestra, 5 se acabo, 6 jugando
	bit 3,a		;543b   ; en la muestra
	jr z,vuelve_1		;543d
	ld a,001h		;543f   ; se acaba la muestra
	ld (0e00dh),a		;5441   ; como acaba la muestra: 1 al rotulo, 2 al menu
	ret			;5444
vuelve_1:		; 54 es el centro
	ld a,(0e049h)		;5445   ; posicion en la carretera: 0 a la derecha, 84 el centro, 168 a la izquierda
	cp 054h		;5448   ; el centro
	jr z,vuelve_3		;544a
	jr c,vuelve_2		;544c
	sub 002h		;544e
vuelve_2:		; Un paso
	inc a			;5450   ; una columna
	ld (0e049h),a		;5451   ; posicion en la carretera: 0 a la derecha, 84 el centro, 168 a la izquierda
	ret			;5454
vuelve_3:		; Ya esta: en corta, sin curva y otra vez en marcha
	xor a			;5455
	ld (0e048h),a		;5456   ; posicion en la carretera, la fraccion
	ld (0e03bh),a		;5459   ; donde empieza la moto a lo ancho
	ld (0e03ch),a		;545c   ; donde acaba
	ld (0e03dh),a		;545f   ; ha chocado
	ld (0e22fh),a		;5462   ; marcha: 0 corta, 1 media, 2 larga
	ld (0e036h),a		;5465   ; curvatura, con signo
	ld a,081h		;5468   ; el sonido de la partida
	ld (0e300h),a		;546a   ; melodia que se pide; 81, el sonido de la partida
	ret			;546d
conduce_meta:		; En la meta la moto va recta al centro de la pantalla y frena
	ld (ix+004h),003h		;546e   ; postura
	ld a,(0e229h)		;5472   ; columna del jugador
	cp 078h		;5475   ; columna 120
	jr z,conduce_meta_2		;5477
	jr c,conduce_meta_1		;5479
	sub 002h		;547b
conduce_meta_1:		; Un paso
	inc a			;547d
	ld (0e229h),a		;547e   ; columna del jugador
	ret			;5481
conduce_meta_2:		; 2 km/h menos por cuadro
	ld hl,(0e046h)		;5482   ; velocidad en km/h
	ld de,0fffeh		;5485   ; menos 2
	add hl,de			;5488
	jr c,conduce_meta_3		;5489
	ld hl,00000h		;548b   ; parada
conduce_meta_3:		; La velocidad nueva
	ld (0e046h),hl		;548e   ; velocidad en km/h
	ret			;5491
derrapa:		; Derrape: pierde 0,2 km/h por cuadro y no obedece
	ld hl,00000h		;5492
	ld (0e043h),hl		;5495   ; lo que se mueve la moto de lado, 256 por columna
	ld hl,(0e045h)		;5498   ; velocidad, la fraccion
	ld a,(0e047h)		;549b   ; velocidad, byte alto
	ld de,0ffcdh		;549e   ; menos 51 de 256
	add hl,de			;54a1
	ld (0e045h),hl		;54a2   ; velocidad, la fraccion
	adc a,0ffh		;54a5
	ld (0e047h),a		;54a7   ; velocidad, byte alto
	jr c,derrapa_1		;54aa
	ld hl,00000h		;54ac
	ld (0e045h),hl		;54af   ; velocidad, la fraccion
	ld (0e046h),hl		;54b2   ; velocidad en km/h
	ld (0e23ah),hl		;54b5   ; se suma el empuje de la curva
derrapa_1:		; Postura del derrape: 0 o 6
	ld bc,001ffh		;54b8   ; postura 1 y resta 1: de 1 a 0
	ld a,(0e232h)		;54bb   ; hacia donde se tumbo: 1 izquierda, 2 derecha
	dec a			;54be   ; a la izquierda?
	jr z,derrapa_2		;54bf
	ld bc,00501h		;54c1   ; postura 5 y suma 1: de 5 a 6
derrapa_2:		; Va y viene entre muy tumbada y derrapando
	ld (ix+004h),b		;54c4   ; postura
	ld a,(0e03fh)		;54c7   ; cuadros de derrape
	ld d,a			;54ca
	bit 1,a		;54cb   ; dos cuadros si y dos no
	jr nz,derrapa_3		;54cd
	ld a,b			;54cf
	add a,c			;54d0   ; 0 o 6
	ld (0e224h),a		;54d1   ; postura del jugador
	ld a,d			;54d4
	or a			;54d5
	jr nz,derrapa_3		;54d6
	ld hl,08e58h		;54d8   ; la primera vez chirria
	ld (0e301h),hl		;54db   ; rutina del efecto que empieza
	xor a			;54de
	ld (0e239h),a		;54df   ; va tumbada hacia dentro de la curva
derrapa_3:		; Cuenta 15 cuadros
	inc a			;54e2
	cp 00fh		;54e3   ; 15
	jr c,derrapa_6		;54e5
	ld a,(0e231h)		;54e7   ; clase de curva, de 0 a 6
	or a			;54ea
	jr z,derrapa_5		;54eb   ; en recta se acaba
	cp 003h		;54ed
	jr z,derrapa_5		;54ef
	cp 004h		;54f1
	jr z,derrapa_5		;54f3
	ld de,0ff08h		;54f5   ; 248 km/h en las curvas fuertes
	cp 006h		;54f8
	jr z,derrapa_4		;54fa
	dec a			;54fc
	jr z,derrapa_4		;54fd
	ld de,0fee3h		;54ff   ; 285 en las otras
derrapa_4:		; Aun va demasiado deprisa: otros 15
	ld hl,(0e046h)		;5502   ; velocidad en km/h
	add hl,de			;5505
	jr nc,derrapa_5		;5506
	xor a			;5508
	jr derrapa_6		;5509
derrapa_5:		; Recupera el mando
	ld (ix+010h),018h		;550b   ; un 0 o un 0x18 que no lee nadie
	xor a			;550f
	ld (0e235h),a		;5510   ; cuadros sin torcer
	ld (0e23ah),a		;5513   ; se suma el empuje de la curva
	ld (0e040h),a		;5516   ; derrapando: 1 a la izquierda, 2 a la derecha
derrapa_6:		; La cuenta
	ld (0e03fh),a		;5519   ; cuadros de derrape
	jp deriva		;551c

; ----------------------------------------------------------------------
; DATOS tocable_jugador: Por postura: donde empieza y cuanto ocupa a lo ancho
;   0x551f..0x552d  (14 bytes)
DATA_tocable_jugador:
	defb 0f5h,00fh	; 551f
	defb 0f5h,00fh	; 5521
	defb 0f7h,00dh	; 5523
	defb 001h,00dh	; 5525
	defb 00ch,00eh	; 5527
	defb 00eh,00eh	; 5529
	defb 00eh,00eh	; 552b

; ----------------------------------------------------------------------
; DATOS valores_moto: Valores de fabrica de 0xE233 a 0xE238
;   0x552d..0x5533  (6 bytes)
DATA_valores_moto:
	defb 0b6h,057h,000h,000h,078h,000h	; 552d

; ----------------------------------------------------------------------
; DATOS aceleracion: 256 avos de km/h que gana por cuadro a cada velocidad, de
;   0 a 300 en larga; el 300 es el primer byte de la tabla siguiente; la media
;   empieza en 0x558D y la corta en 0x55E7
;   0x5533..0x565f  (300 bytes)
DATA_aceleracion:
	defb 014h,014h,014h,014h,014h,014h,014h,014h,014h,014h,014h,014h,014h,014h,014h,014h	; 5533  ................
	defb 014h,014h,014h,014h,014h,014h,014h,014h,014h,014h,014h,014h,014h,014h,014h,014h	; 5543  ................
	defb 014h,014h,014h,014h,014h,014h,014h,014h,014h,014h,014h,014h,014h,014h,014h,014h	; 5553  ................
	defb 014h,014h,014h,014h,014h,014h,014h,014h,014h,014h,014h,014h,023h,023h,023h,023h	; 5563  ............####
	defb 023h,023h,023h,023h,023h,023h,023h,023h,023h,023h,023h,023h,023h,023h,023h,023h	; 5573  ################
	defb 023h,023h,023h,023h,023h,023h,023h,023h,023h,023h,023h,023h,023h,023h,023h,023h	; 5583  ################
	defb 023h,023h,023h,023h,023h,023h,023h,023h,023h,023h,023h,023h,023h,023h,042h,042h	; 5593  ##############BB
	defb 042h,042h,042h,042h,042h,042h,042h,042h,042h,042h,042h,042h,042h,042h,042h,042h	; 55a3  BBBBBBBBBBBBBBBB
	defb 042h,042h,042h,042h,042h,042h,042h,042h,042h,042h,042h,042h,042h,042h,042h,042h	; 55b3  BBBBBBBBBBBBBBBB
	defb 042h,042h,042h,042h,042h,042h,061h,061h,061h,061h,061h,061h,061h,061h,061h,061h	; 55c3  BBBBBBaaaaaaaaaa
	defb 061h,061h,061h,061h,061h,061h,061h,061h,061h,061h,061h,061h,061h,061h,061h,061h	; 55d3  aaaaaaaaaaaaaaaa
	defb 061h,061h,061h,061h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h	; 55e3  aaaa............
	defb 080h,080h,080h,080h,080h,080h,080h,080h,0b3h,0b3h,0b3h,0b3h,0b3h,0b3h,0b3h,0b3h	; 55f3  ................
	defb 0b3h,0b3h,0b3h,0b3h,0b3h,0b3h,0b3h,0b3h,0b3h,0b3h,0b3h,0b3h,0b3h,0b3h,0b3h,0b3h	; 5603  ................
	defb 0b3h,0b3h,0b3h,0b3h,0b3h,0b3h,0b3h,0b3h,0b3h,0b3h,0b3h,0b3h,0b3h,0b3h,0b3h,0b3h	; 5613  ................
	defb 0b3h,0b3h,0b3h,0b3h,0b3h,0b3h,0b3h,0b3h,0b3h,0b3h,0b3h,0b3h,0b3h,0b3h,0b3h,0b3h	; 5623  ................
	defb 0b3h,0b3h,0b3h,0b3h,0b3h,0b3h,0b3h,0b3h,0b3h,0b3h,0b3h,0b3h,0b3h,0b3h,080h,080h	; 5633  ................
	defb 080h,080h,080h,066h,066h,066h,066h,066h,04ch,04ch,04ch,04ch,033h,033h,033h,033h	; 5643  ...fffffLLLL3333
	defb 019h,019h,019h,019h,00ch,00ch,006h,004h,002h,002h,001h,001h	; 5653  ............

; ----------------------------------------------------------------------
; DATOS tono_en_corta: Nota del motor por cada 2 km/h, en corta
;   0x565f..0x56be  (95 bytes)
DATA_tono_en_corta:
	defb 001h,002h,003h,004h,004h,005h,006h,007h,008h,008h,009h,00ah,00bh,00ch,00ch,00dh	; 565f  ................
	defb 00eh,00fh,00fh,010h,011h,012h,013h,014h,014h,015h,016h,017h,018h,019h,019h,01ah	; 566f  ................
	defb 01bh,01ch,01dh,01dh,01eh,01fh,020h,021h,022h,022h,023h,024h,025h,026h,026h,027h	; 567f  ...... !""#$%&&'
	defb 028h,029h,02ah,02bh,02bh,02ch,02dh,02eh,02fh,02fh,030h,030h,031h,031h,031h,032h	; 568f  ()*++,-.//001112
	defb 032h,033h,033h,033h,034h,034h,035h,035h,035h,036h,036h,037h,037h,037h,038h,038h	; 569f  2333445556677788
	defb 039h,039h,039h,03ah,03ah,03bh,03bh,03bh,03ch,03ch,03dh,03dh,03dh,03eh,03eh	; 56af  999::;;;<<===>>

; ----------------------------------------------------------------------
; DATOS tono_en_media: En media
;   0x56be..0x574a  (140 bytes)
DATA_tono_en_media:
	defb 001h,001h,002h,002h,003h,003h,004h,004h,004h,005h,005h,006h,006h,007h,007h,008h	; 56be  ................
	defb 008h,008h,009h,009h,00ah,00ah,00bh,00bh,00ch,00ch,00ch,00dh,00dh,00eh,00eh,00fh	; 56ce  ................
	defb 00fh,00fh,010h,010h,011h,011h,012h,012h,013h,013h,014h,014h,015h,015h,016h,016h	; 56de  ................
	defb 016h,017h,017h,018h,018h,019h,019h,01ah,01ah,01bh,01bh,01ch,01ch,01ch,01dh,01dh	; 56ee  ................
	defb 01eh,01eh,01fh,01fh,020h,020h,021h,021h,022h,022h,023h,023h,023h,024h,024h,025h	; 56fe  ....  !!""###$$%
	defb 025h,026h,026h,027h,027h,028h,028h,029h,029h,029h,02ah,02ah,02bh,02bh,02ch,02ch	; 570e  %&&''(()))**++,,
	defb 02dh,02dh,02eh,02eh,02fh,02fh,02fh,030h,030h,031h,031h,031h,032h,032h,033h,033h	; 571e  --..///001112233
	defb 033h,034h,034h,035h,035h,035h,036h,036h,037h,037h,037h,038h,038h,039h,039h,039h	; 572e  3445556677788999
	defb 03ah,03ah,03bh,03bh,03bh,03ch,03ch,03dh,03dh,03dh,03eh,03eh	; 573e  ::;;;<<===>>

; ----------------------------------------------------------------------
; DATOS tono_en_larga: En larga
;   0x574a..0x57e1  (151 bytes)
DATA_tono_en_larga:
	defb 001h,001h,001h,002h,002h,002h,003h,003h,003h,003h,004h,004h,004h,005h,005h,005h	; 574a  ................
	defb 006h,006h,006h,006h,007h,007h,007h,008h,008h,008h,009h,009h,009h,009h,00ah,00ah	; 575a  ................
	defb 00ah,00bh,00bh,00bh,00ch,00ch,00ch,00ch,00dh,00dh,00dh,00eh,00eh,00eh,00fh,00fh	; 576a  ................
	defb 00fh,00fh,010h,010h,010h,011h,011h,011h,012h,012h,012h,013h,013h,013h,014h,014h	; 577a  ................
	defb 014h,015h,015h,015h,016h,016h,016h,017h,017h,017h,017h,018h,018h,018h,019h,019h	; 578a  ................
	defb 019h,01ah,01ah,01ah,01bh,01bh,01bh,01ch,01ch,01ch,01dh,01dh,01dh,01eh,01eh,01eh	; 579a  ................
	defb 01fh,01fh,01fh,01fh,020h,020h,020h,021h,021h,021h,022h,022h,022h,023h,023h,023h	; 57aa  ....   !!!"""###
	defb 024h,024h,024h,025h,025h,025h,026h,026h,026h,027h,027h,027h,027h,028h,028h,028h	; 57ba  $$$%%%&&&''''(((
	defb 029h,029h,029h,02ah,02ah,02ah,02bh,02bh,02bh,02ch,02ch,02ch,02dh,02dh,02dh,02eh	; 57ca  )))***+++,,,---.
	defb 02eh,02eh,02fh,02fh,02fh,02fh,030h	; 57da

; ======================================================================
; CODIGO 0x57e1..0x58c3  (226 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; =====  Listas de pantalla  =====
; ----------------------------------------------------------------------
lee_ficha:		; Direccion de VRAM, cuantos y un byte mas de una lista
	inc hl			;57e1
	ld e,(hl)			;57e2   ; DE = la palabra a la que apunta HL
	inc hl			;57e3
	ld d,(hl)			;57e4
	inc hl			;57e5
	ld b,(hl)			;57e6
	inc hl			;57e7
	ld a,(hl)			;57e8
	ret			;57e9
pinta_lista:		; Lista de textos: cuantos, y por cada uno donde, cuantos caracteres y cuales
	ld b,(hl)			;57ea
pinta_lista_1:		; Uno
	push bc			;57eb
	call lee_ficha		;57ec
	inc hl			;57ef
	push hl			;57f0
	ld h,(hl)			;57f1
	ld l,a			;57f2
	call 0ec27h		;57f3   ; copia_corta (42de)
	pop hl			;57f6
	pop bc			;57f7
	djnz pinta_lista_1		;57f8
	ret			;57fa
sube_lista:		; Lista de subidas largas: donde, cuantos bytes y cuales
	ld b,(hl)			;57fb
sube_lista_1:		; Una
	push bc			;57fc
	call lee_ficha		;57fd
	ld c,b			;5800
	ld b,a			;5801
	inc hl			;5802
	ld a,(hl)			;5803
	inc hl			;5804
	push hl			;5805
	ld h,(hl)			;5806
	ld l,a			;5807
	call 0ec00h		;5808   ; pon_direccion (42b7)
	call 0ec12h		;580b   ; copia_seguida (42c9)
	pop hl			;580e
	pop bc			;580f
	djnz sube_lista_1		;5810
	ret			;5812

; ----------------------------------------------------------------------
; =====  Estado 2: la muestra  =====
; ----------------------------------------------------------------------
estado_muestra:		; Una partida que se juega sola
	ld hl,0e013h		;5813   ; estado; bit 7, ya se ha entrado
	bit 7,(hl)		;5816   ; ya montada?
	jp z,muestra_entra		;5818
	call partida_cuadro		;581b   ; como en la partida
	ld a,(0e00dh)		;581e   ; como acaba la muestra: 1 al rotulo, 2 al menu
	or a			;5821
	ret z			;5822   ; aun no ha acabado
	dec a			;5823   ; 1 vuelve al rotulo y 2, al menu
	ld (0e013h),a		;5824   ; estado; bit 7, ya se ha entrado
	call espera_larga		;5827
	xor a			;582a
	ld (0e300h),a		;582b   ; melodia que se pide; 81, el sonido de la partida
	call apaga_pantalla		;582e
	ld hl,0e020h		;5831   ; las variables de la partida, a cero
	ld de,0e021h		;5834   ; el byte siguiente
	ld bc,0031fh		;5837   ; 799 bytes
	xor a			;583a
	ld (hl),a			;583b   ; 800 bytes
	ldir		;583c
	ld l,a			;583e
	ld h,a			;583f
	ld (0e010h),hl		;5840   ; y los puntos
	ld (0e011h),hl		;5843   ; puntos, BCD, byte del medio
	di			;5846
	jp pon_letras		;5847
muestra_entra:		; Elige los botones del nivel puesto
	set 7,(hl)		;584a
	xor a			;584c
	ld (0e300h),a		;584d   ; melodia que se pide; 81, el sonido de la partida
	ld (0e00dh),a		;5850   ; como acaba la muestra: 1 al rotulo, 2 al menu
	ld hl,boton_muestra_4		;5853   ; nivel 1
	ld a,(0e00eh)		;5856   ; nivel, de 0 a 2; bit 7, repintar
	sub 001h		;5859
	jr c,L_5865		;585b
	ld hl,05934h		;585d   ; nivel 2
	jr z,L_5865		;5860
	ld hl,059a6h		;5862   ; nivel 3
L_5865:
	ld (0e006h),hl		;5865   ; por donde va la lista de la muestra
	ld hl,001ffh		;5868   ; primer paso: un cuadro, nada pulsado
	ld (0e008h),hl		;586b   ; muestra: botones y cuadros que quedan
	ld hl,0e020h		;586e   ; lo que se le pide a la interrupcion
	ld de,0e021h		;5871   ; el byte siguiente
	ld bc,0031fh		;5874   ; 799 bytes
	xor a			;5877
	ld (hl),a			;5878
	ldir		;5879
	ld a,001h		;587b
	ld (0e015h),a		;587d   ; etapa 1
	call monta_partida		;5880
	ld hl,0e001h		;5883   ; marcas de la partida: 1 puntos al tope, 2 sin tiempo, 3 muestra, 5 se acabo, 6 jugando
	ld a,(hl)			;5886
	and 001h		;5887
	or 008h		;5889   ; bit 3: es una muestra
	ld (hl),a			;588b
	ret			;588c
boton_muestra:		; Pone en 0xE002 el boton que toca de la lista
	ld a,(0e002h)		;588d   ; botones pulsados: 0 arriba, 1 abajo, 2 izquierda, 3 derecha, 4 freno, 5 gas
	and 030h		;5890   ; si alguien pulsa, al menu
	jr z,boton_muestra_1		;5892
	ld a,002h		;5894   ; vuelve al menu
	ld (0e00dh),a		;5896   ; como acaba la muestra: 1 al rotulo, 2 al menu
	ret			;5899
boton_muestra_1:		; Cuantos cuadros quedan de este paso
	ld bc,(0e008h)		;589a   ; muestra: botones y cuadros que quedan
	djnz boton_muestra_3		;589e
	ld hl,(0e006h)		;58a0   ; por donde va la lista de la muestra
	inc hl			;58a3
	ld a,(hl)			;58a4   ; cuadros del paso
	or a			;58a5   ; un cero acaba la lista
	jr nz,boton_muestra_2		;58a6
	ld a,001h		;58a8   ; y al rotulo
	ld (0e00dh),a		;58aa   ; como acaba la muestra: 1 al rotulo, 2 al menu
	ret			;58ad
boton_muestra_2:		; Pareja siguiente: cuadros y botones
	ld b,a			;58ae
	inc hl			;58af
	ld a,c			;58b0
	ld c,(hl)			;58b1   ; los botones
	ld (0e006h),hl		;58b2   ; por donde va la lista de la muestra
	xor c			;58b5   ; lo recien pulsado
	and c			;58b6   ; solo los que se acaban de pulsar
	ld (0e003h),a		;58b7   ; botones recien pulsados
boton_muestra_3:		; Guarda lo que queda
	ld (0e008h),bc		;58ba   ; muestra: botones y cuadros que quedan
	ld a,c			;58be
	ld (0e002h),a		;58bf   ; botones pulsados: 0 arriba, 1 abajo, 2 izquierda, 3 derecha, 4 freno, 5 gas
boton_muestra_4:		; Vuelta
	ret			;58c2

; ----------------------------------------------------------------------
; DATOS botones_muestra_1: Nivel 1: parejas de cuadros y botones; un cero
;   acaba
;   0x58c3..0x5934  (113 bytes)
DATA_botones_muestra_1:
	defb 0ffh,000h,04eh,000h,065h,020h,002h,024h,01eh,020h,00eh,028h,015h,020h,005h,024h	; 58c3  ..N.e .$. .(. .$
	defb 001h,020h,005h,024h,042h,020h,005h,024h,05dh,020h,006h,022h,06ah,020h,009h,022h	; 58d3  . .$B .$] ."j ."
	defb 013h,020h,005h,024h,00eh,020h,011h,028h,01ch,020h,00fh,024h,06fh,020h,00bh,024h	; 58e3  . .$. .(. .$o .$
	defb 03ch,020h,00dh,028h,027h,020h,00bh,024h,009h,020h,00fh,028h,024h,020h,014h,024h	; 58f3  < .(' .$. .($ .$
	defb 015h,020h,013h,028h,036h,020h,009h,028h,004h,02ah,002h,022h,004h,020h,013h,024h	; 5903  . .(6 .(.*.". .$
	defb 018h,020h,021h,024h,028h,014h,01bh,004h,003h,000h,02bh,020h,001h,030h,001h,034h	; 5913  . !$(.....+ .0.4
	defb 018h,014h,005h,016h,01dh,006h,003h,004h,001h,006h,002h,000h,001h,002h,00ah,00ah	; 5923  ................
	defb 000h	; 5933

; ----------------------------------------------------------------------
; DATOS botones_muestra_2: Nivel 2
;   0x5934..0x59a6  (114 bytes)
DATA_botones_muestra_2:
	defb 000h	; 5934
	defb 0ffh,000h,050h,000h,088h,020h,005h,022h,07fh,020h,008h,022h,024h,020h,004h,028h	; 5935  ..P.. .". ."$ .(
	defb 00dh,020h,005h,024h,017h,020h,005h,024h,015h,020h,004h,028h,00bh,020h,00dh,024h	; 5945  . .$. .$. .(. .$
	defb 017h,020h,004h,024h,008h,020h,011h,028h,012h,020h,00bh,024h,01ch,020h,002h,028h	; 5955  . .$. .(. .$. .(
	defb 004h,02ah,001h,028h,015h,020h,008h,028h,00fh,020h,00ch,024h,013h,020h,006h,028h	; 5965  .*.(. .(. .$. .(
	defb 003h,02ah,002h,03ah,01bh,01ah,001h,03ah,014h,02ah,002h,03ah,010h,01ah,003h,00ah	; 5975  .*.:...:.*.:....
	defb 001h,02ah,00bh,020h,008h,028h,010h,02ah,002h,03ah,01fh,01ah,003h,00ah,00bh,02ah	; 5985  .*. .(.*.:.....*
	defb 001h,028h,00eh,020h,010h,028h,008h,02ah,001h,03ah,00dh,01ah,011h,00ah,01dh,02ah	; 5995  .(. .(.*.:.....*
	defb 000h	; 59a5

; ----------------------------------------------------------------------
; DATOS botones_muestra_3: Nivel 3
;   0x59a6..0x5a19  (115 bytes)
DATA_botones_muestra_3:
	defb 000h	; 59a6
	defb 0ffh,000h,043h,000h,0a9h,020h,006h,022h,00dh,020h,004h,024h,00ch,020h,007h,028h	; 59a7  ..C.. .". .$. .(
	defb 01ah,020h,006h,022h,019h,020h,006h,021h,01eh,020h,007h,022h,00dh,020h,004h,028h	; 59b7  . .". .!. .". .(
	defb 00fh,020h,002h,024h,001h,020h,002h,022h,011h,020h,005h,024h,01fh,020h,00bh,028h	; 59c7  . .$. .". .$. .(
	defb 055h,020h,00dh,028h,011h,020h,005h,024h,03ah,020h,00bh,028h,02eh,020h,010h,024h	; 59d7  U .(. .$: .(. .$
	defb 00bh,020h,019h,028h,001h,038h,023h,018h,002h,010h,001h,030h,015h,020h,014h,028h	; 59e7  . .(.8#....0. .(
	defb 00ch,020h,003h,024h,00fh,020h,006h,024h,005h,020h,00bh,028h,003h,038h,012h,018h	; 59f7  . .$. .$. .(.8..
	defb 00ch,008h,010h,028h,018h,020h,00ah,028h,007h,020h,008h,024h,008h,020h,004h,028h	; 5a07  ...(. .(. .$. .(
	defb 000h,000h	; 5a17

; ======================================================================
; CODIGO 0x5a19..0x5cff  (742 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; =====  La carretera: corre copiada en 0xEC7E  =====
; ----------------------------------------------------------------------
pinta_bordes:		; Vuelve a pintar los dos bordes de la carretera, linea a linea, de la 112 a la 191
	ld hl,0e026h		;5a19   ; las rayas del borde tienen cuatro fases
	ld de,(0e046h)		;5a1c   ; velocidad en km/h
	ld a,d			;5a20   ; parada no corren
	or a			;5a21
	jr z,L_5A25		;5a22
	inc (hl)			;5a24   ; a mas de 255 km/h, dos fases por cuadro
L_5A25:
	or e			;5a25   ; algo de velocidad?
	jr z,L_5A29		;5a26
	inc (hl)			;5a28   ; y si se mueve, una
L_5A29:
	ld a,(hl)			;5a29   ; cuatro fases
	and 003h		;5a2a   ; de 0 a 3
	add a,a			;5a2c
	ld c,a			;5a2d
	ld b,000h		;5a2e   ; BC = el indice
	ld hl,05d0fh		;5a30   ; una tira de 80 colores para cada una
	add hl,bc			;5a33
	ld a,(hl)			;5a34   ; el puntero, byte bajo
	inc hl			;5a35
	ld h,(hl)			;5a36   ; y alto
	ld l,a			;5a37
	push hl			;5a38
	push hl			;5a39   ; IX, el borde izquierdo; IY, el derecho
	pop ix		;5a3a
	pop iy		;5a3c
	ld hl,05ef4h		;5a3e   ; las columnas del borde en una carretera recta
	ld de,0e180h		;5a41   ; donde estaba el borde en el cuadro anterior
	ld bc,05070h		;5a44   ; 80 lineas desde la 112
borde_izquierdo:		; Una linea: borra el borde viejo y pinta el nuevo
	ld a,(de)			;5a47   ; columna de antes
	ex af,af'			;5a48
	ld a,c			;5a49   ; la linea
	exx			;5a4a
	ld c,a			;5a4b
	and 0f8h		;5a4c   ; fila de caracteres
	ld l,a			;5a4e
	ld h,000h		;5a4f
	add hl,hl			;5a51   ; por cuatro: el byte bajo del nombre
	add hl,hl			;5a52
	ex af,af'			;5a53
	ld b,a			;5a54
	and 0f8h		;5a55   ; columna en caracteres
	rrca			;5a57   ; entre ocho
	rrca			;5a58
	rrca			;5a59
	ld e,a			;5a5a
	ld d,038h		;5a5b
	add hl,de			;5a5d   ; 0x3800 / 0x3900: la tabla de nombres
	ld a,h			;5a5e   ; que fila es
	ld de,04800h		;5a5f   ; segundo tercio de los dibujos
	sub 039h		;5a62   ; las dos primeras filas caen en el segundo tercio
	jp z,0ecceh		;5a64   ; borde_izquierdo_1 (5a69)
	ld d,050h		;5a67   ; las demas, en el tercero
borde_izquierdo_1:		; Direccion del dibujo: en estas filas el nombre es su propio sitio, asi que son un mapa de bits
	ld h,000h		;5a69
	add hl,hl			;5a6b   ; por ocho
	add hl,hl			;5a6c
	add hl,hl			;5a6d
	add hl,de			;5a6e
	ld a,c			;5a6f   ; la linea dentro del caracter
	and 007h		;5a70   ; la linea dentro del caracter
	ld e,a			;5a72
	ld d,000h		;5a73
	add hl,de			;5a75   ; la entrada que toca
	ex de,hl			;5a76
	ld a,(0e03ah)		;5a77   ; el borde estaba fuera de la pantalla?
	rlca			;5a7a   ; bit 7: el izquierdo
	jp c,0ed04h		;5a7b   ; borde_izquierdo_2 (5a9f)
	di			;5a7e   ; que la interrupcion no cambie la direccion a medias
	ld a,e			;5a7f
	out (0bfh),a		;5a80   ; direccion de la VRAM, byte bajo
	ld a,d			;5a82
	out (0bfh),a		;5a83   ; y alto, con el bit de escribir
	xor a			;5a85   ; cero: borra ese octeto
	out (0beh),a		;5a86   ; el octeto, por el puerto de datos
	ei			;5a88
	ld a,b			;5a89
	add a,008h		;5a8a   ; y el de al lado, si no se sale
	jp c,0ed04h		;5a8c   ; borde_izquierdo_2 (5a9f)
	ld hl,00008h		;5a8f   ; el caracter de al lado
	add hl,de			;5a92
	ex de,hl			;5a93
	di			;5a94   ; que la interrupcion no cambie la direccion a medias
	ld a,e			;5a95
	out (0bfh),a		;5a96   ; direccion de la VRAM, byte bajo
	ld a,d			;5a98
	out (0bfh),a		;5a99   ; y alto, con el bit de escribir
	xor a			;5a9b
	out (0beh),a		;5a9c   ; el octeto, por el puerto de datos
	ei			;5a9e
borde_izquierdo_2:		; La columna nueva: la recta mas lo que dobla la curva en esa linea
	exx			;5a9f
	push hl			;5aa0
	ld a,c			;5aa1
	exx			;5aa2
	pop de			;5aa3
	ld hl,0e0b0h		;5aa4   ; lo que se desplaza cada linea
	sub 070h		;5aa7   ; la linea, desde la 112
	ld c,a			;5aa9
	ld b,000h		;5aaa
	add hl,bc			;5aac   ; la entrada que toca
	ld a,(de)			;5aad   ; la columna en recta
	add a,(hl)			;5aae   ; se suma
	ld hl,0e03ah		;5aaf   ; que bordes estan fuera de la pantalla: 7 el izquierdo, 0 el derecho; en el menu, la repeticion
	res 7,(hl)		;5ab2   ; de momento, dentro
	jp nc,0ed28h		;5ab4   ; borde_izquierdo_4 (5ac3) | no ha dado la vuelta
	cp 0f0h		;5ab7   ; por la izquierda del todo, fuera
	jp nc,0ed26h		;5ab9   ; borde_izquierdo_3 (5ac1)
	cp 010h		;5abc   ; por la derecha
	jp nc,0ed28h		;5abe   ; borde_izquierdo_4 (5ac3)
borde_izquierdo_3:		; Apunta que esta fuera
	set 7,(hl)		;5ac1
borde_izquierdo_4:		; Guarda la columna y pinta
	exx			;5ac3
	ld (de),a			;5ac4
	ld i,a		;5ac5   ; se guarda en el registro I
	ld a,c			;5ac7
	exx			;5ac8
	ld c,a			;5ac9   ; otra vez la cuenta de la direccion
	and 0f8h		;5aca
	ld l,a			;5acc
	ld h,000h		;5acd
	add hl,hl			;5acf   ; por cuatro
	add hl,hl			;5ad0
	ld a,i		;5ad1   ; la columna, guardada en I
	and 0f8h		;5ad3
	rrca			;5ad5   ; entre ocho
	rrca			;5ad6
	rrca			;5ad7
	ld e,a			;5ad8
	ld d,038h		;5ad9
	add hl,de			;5adb
	ld a,h			;5adc
	ld de,04800h		;5add
	sub 039h		;5ae0
	jp z,0ed4ch		;5ae2   ; borde_izquierdo_5 (5ae7)
	ld d,050h		;5ae5
borde_izquierdo_5:		; Direccion del dibujo nuevo
	ld h,000h		;5ae7
	add hl,hl			;5ae9   ; por ocho
	add hl,hl			;5aea
	add hl,hl			;5aeb
	add hl,de			;5aec
	ld a,c			;5aed
	and 007h		;5aee   ; la linea dentro del caracter
	ld e,a			;5af0
	ld d,000h		;5af1
	add hl,de			;5af3   ; la entrada que toca
	ld a,i		;5af4   ; la columna, guardada en I
	and 007h		;5af6   ; el pixel dentro del octeto
	add a,a			;5af8
	ex de,hl			;5af9
	ld l,a			;5afa
	ld bc,05cffh		;5afb   ; dos octetos: el del borde y el de al lado
	add hl,bc			;5afe
	ld b,(hl)			;5aff
	inc hl			;5b00
	ld c,(hl)			;5b01
	ld a,(0e03ah)		;5b02   ; que bordes estan fuera de la pantalla: 7 el izquierdo, 0 el derecho; en el menu, la repeticion
	rlca			;5b05   ; fuera de la pantalla: lo que se pueda
	jp nc,0ed78h		;5b06   ; borde_izquierdo_6 (5b13)
	ld a,i		;5b09   ; la columna, guardada en I
	cp 010h		;5b0b   ; columnas 0 a 15: no cabe el octeto de la izquierda
	jp nc,0edb3h		;5b0d   ; borde_izquierdo_8 (5b4e)
	jp 0edf9h		;5b10   ; borde_izquierdo_10 (5b94)
borde_izquierdo_6:		; El octeto del borde
	di			;5b13   ; que la interrupcion no cambie la direccion a medias
	ld a,e			;5b14
	out (0bfh),a		;5b15   ; direccion de la VRAM, byte bajo
	ld a,d			;5b17
	out (0bfh),a		;5b18   ; y alto, con el bit de escribir
	ld a,b			;5b1a
	out (0beh),a		;5b1b   ; el octeto, por el puerto de datos
	ei			;5b1d
	ld a,i		;5b1e   ; la columna, guardada en I
	sub 008h		;5b20   ; la primera columna no tiene vecino a la izquierda
	jp c,0ed9dh		;5b22   ; borde_izquierdo_7 (5b38)
	ld hl,01ff8h		;5b25   ; el color del octeto de la izquierda: tierra
	add hl,de			;5b28
	ex de,hl			;5b29
	di			;5b2a   ; que la interrupcion no cambie la direccion a medias
	ld a,e			;5b2b
	out (0bfh),a		;5b2c   ; direccion de la VRAM, byte bajo
	ld a,d			;5b2e
	out (0bfh),a		;5b2f   ; y alto, con el bit de escribir
	ld a,(0e028h)		;5b31   ; color de tierra
	out (0beh),a		;5b34   ; el octeto, por el puerto de datos
	ei			;5b36
	ex de,hl			;5b37
borde_izquierdo_7:		; El color de este: raya del borde sobre tierra
	ld hl,02000h		;5b38   ; los colores estan 0x2000 mas alla
	add hl,de			;5b3b
	ex de,hl			;5b3c
	di			;5b3d   ; que la interrupcion no cambie la direccion a medias
	ld a,e			;5b3e
	out (0bfh),a		;5b3f   ; direccion de la VRAM, byte bajo
	ld a,d			;5b41
	out (0bfh),a		;5b42   ; y alto, con el bit de escribir
	ld a,(0e028h)		;5b44   ; color de la tierra
	or (ix+000h)		;5b47   ; la raya de esta linea, blanca o roja
	out (0beh),a		;5b4a   ; el octeto, por el puerto de datos
	ei			;5b4c
	ex de,hl			;5b4d
borde_izquierdo_8:		; El octeto siguiente: raya sobre asfalto
	ld hl,00008h		;5b4e   ; el caracter de al lado
	add hl,de			;5b51
	ld a,i		;5b52   ; la columna, guardada en I
	add a,008h		;5b54   ; el octeto siguiente se sale?
	jp c,0ede0h		;5b56   ; borde_izquierdo_9 (5b7b)
	ex de,hl			;5b59
	di			;5b5a   ; que la interrupcion no cambie la direccion a medias
	ld a,e			;5b5b
	out (0bfh),a		;5b5c   ; direccion de la VRAM, byte bajo
	ld a,d			;5b5e
	out (0bfh),a		;5b5f   ; y alto, con el bit de escribir
	ld a,c			;5b61
	out (0beh),a		;5b62   ; el octeto, por el puerto de datos
	ei			;5b64
	ld hl,02000h		;5b65   ; los colores estan 0x2000 mas alla
	add hl,de			;5b68
	ex de,hl			;5b69
	di			;5b6a   ; que la interrupcion no cambie la direccion a medias
	ld a,e			;5b6b
	out (0bfh),a		;5b6c   ; direccion de la VRAM, byte bajo
	ld a,d			;5b6e
	out (0bfh),a		;5b6f   ; y alto, con el bit de escribir
	ld a,(0e027h)		;5b71   ; color de asfalto
	or (ix+000h)		;5b74   ; tipo; bit 7, en uso
	out (0beh),a		;5b77   ; el octeto, por el puerto de datos
	ei			;5b79
	ex de,hl			;5b7a
borde_izquierdo_9:		; Y el de mas alla, asfalto liso
	ld a,i		;5b7b   ; la columna, guardada en I
	add a,010h		;5b7d   ; y el de despues?
	jp c,0edf9h		;5b7f   ; borde_izquierdo_10 (5b94)
	ld hl,02008h		;5b82   ; los colores del octeto siguiente
	add hl,de			;5b85
	ex de,hl			;5b86
	di			;5b87   ; que la interrupcion no cambie la direccion a medias
	ld a,e			;5b88
	out (0bfh),a		;5b89   ; direccion de la VRAM, byte bajo
	ld a,d			;5b8b
	out (0bfh),a		;5b8c   ; y alto, con el bit de escribir
	ld a,(0e027h)		;5b8e   ; color del asfalto
	out (0beh),a		;5b91   ; el octeto, por el puerto de datos
	ei			;5b93
borde_izquierdo_10:		; Linea siguiente
	exx			;5b94
	inc ix		;5b95
	inc hl			;5b97
	inc de			;5b98
	inc c			;5b99
	dec b			;5b9a
	jp nz,0ecach		;5b9b   ; borde_izquierdo (5a47)
	ld hl,05f44h		;5b9e   ; y ahora el borde derecho
	ld de,0e1d0h		;5ba1   ; borde derecho en cada linea
	ld bc,05070h		;5ba4
borde_derecho:		; Lo mismo a la derecha, con los colores al reves
	ld a,(de)			;5ba7
	ex af,af'			;5ba8
	ld a,c			;5ba9
	exx			;5baa
	ld c,a			;5bab
	and 0f8h		;5bac
	ld l,a			;5bae
	ld h,000h		;5baf
	add hl,hl			;5bb1   ; por cuatro
	add hl,hl			;5bb2
	ex af,af'			;5bb3
	ld b,a			;5bb4
	and 0f8h		;5bb5
	rrca			;5bb7   ; entre ocho
	rrca			;5bb8
	rrca			;5bb9
	ld e,a			;5bba
	ld d,038h		;5bbb
	add hl,de			;5bbd
	ld a,h			;5bbe
	ld de,04800h		;5bbf
	sub 039h		;5bc2
	jp z,0ee2eh		;5bc4   ; borde_derecho_1 (5bc9)
	ld d,050h		;5bc7
borde_derecho_1:		; Direccion del dibujo viejo
	ld h,000h		;5bc9
	add hl,hl			;5bcb   ; por ocho
	add hl,hl			;5bcc
	add hl,hl			;5bcd
	add hl,de			;5bce
	ld a,c			;5bcf
	and 007h		;5bd0   ; la linea dentro del caracter
	ld e,a			;5bd2
	ld d,000h		;5bd3
	add hl,de			;5bd5   ; la entrada que toca
	ex de,hl			;5bd6
	ld a,(0e03ah)		;5bd7   ; que bordes estan fuera de la pantalla: 7 el izquierdo, 0 el derecho; en el menu, la repeticion
	rrca			;5bda   ; bit 0: el derecho
	jp c,0ee64h		;5bdb   ; borde_derecho_2 (5bff)
	di			;5bde   ; que la interrupcion no cambie la direccion a medias
	ld a,e			;5bdf
	out (0bfh),a		;5be0   ; direccion de la VRAM, byte bajo
	ld a,d			;5be2
	out (0bfh),a		;5be3   ; y alto, con el bit de escribir
	xor a			;5be5
	out (0beh),a		;5be6   ; lo borra
	ei			;5be8
	ld a,b			;5be9
	add a,008h		;5bea
	jp c,0ee64h		;5bec   ; borde_derecho_2 (5bff)
	ld hl,00008h		;5bef   ; el caracter de al lado
	add hl,de			;5bf2
	ex de,hl			;5bf3
	di			;5bf4   ; que la interrupcion no cambie la direccion a medias
	ld a,e			;5bf5
	out (0bfh),a		;5bf6   ; direccion de la VRAM, byte bajo
	ld a,d			;5bf8
	out (0bfh),a		;5bf9   ; y alto, con el bit de escribir
	xor a			;5bfb
	out (0beh),a		;5bfc   ; el octeto, por el puerto de datos
	ei			;5bfe
borde_derecho_2:		; La columna nueva
	exx			;5bff
	push hl			;5c00
	ld a,c			;5c01
	exx			;5c02
	pop de			;5c03
	ld hl,0e0b0h		;5c04   ; lo que se desplaza cada linea
	sub 070h		;5c07   ; la linea, desde la 112
	ld c,a			;5c09
	ld b,000h		;5c0a
	add hl,bc			;5c0c   ; la entrada que toca
	ld a,(de)			;5c0d   ; la columna en recta
	add a,(hl)			;5c0e   ; y lo que dobla
	ld hl,0e03ah		;5c0f   ; que bordes estan fuera de la pantalla: 7 el izquierdo, 0 el derecho; en el menu, la repeticion
	res 0,(hl)		;5c12   ; de momento, dentro
	jp nc,0ee88h		;5c14   ; borde_derecho_4 (5c23)
	cp 0f0h		;5c17   ; desde la 240, fuera
	jp nc,0ee86h		;5c19   ; borde_derecho_3 (5c21)
	cp 010h		;5c1c   ; y hasta la 15
	jp nc,0ee88h		;5c1e   ; borde_derecho_4 (5c23)
borde_derecho_3:		; Fuera de la pantalla
	set 0,(hl)		;5c21   ; fuera
borde_derecho_4:		; Guarda la columna y pinta
	exx			;5c23
	ld (de),a			;5c24
	ld i,a		;5c25   ; la columna, a mano
	ld a,c			;5c27
	exx			;5c28
	ld c,a			;5c29
	and 0f8h		;5c2a
	ld l,a			;5c2c
	ld h,000h		;5c2d
	add hl,hl			;5c2f   ; por cuatro
	add hl,hl			;5c30
	ld a,i		;5c31   ; la columna, guardada en I
	and 0f8h		;5c33
	rrca			;5c35   ; entre ocho
	rrca			;5c36
	rrca			;5c37
	ld e,a			;5c38
	ld d,038h		;5c39
	add hl,de			;5c3b
	ld a,h			;5c3c
	ld de,04800h		;5c3d
	sub 039h		;5c40
	jp z,0eeach		;5c42   ; borde_derecho_5 (5c47)
	ld d,050h		;5c45
borde_derecho_5:		; Direccion del dibujo nuevo
	ld h,000h		;5c47
	add hl,hl			;5c49   ; por ocho
	add hl,hl			;5c4a
	add hl,hl			;5c4b
	add hl,de			;5c4c
	ld a,c			;5c4d
	and 007h		;5c4e   ; la linea dentro del caracter
	ld e,a			;5c50
	ld d,000h		;5c51
	add hl,de			;5c53   ; la entrada que toca
	ld a,i		;5c54   ; la columna, guardada en I
	and 007h		;5c56   ; el pixel dentro del octeto
	add a,a			;5c58
	ex de,hl			;5c59
	ld l,a			;5c5a
	ld bc,05cffh		;5c5b   ; bordes
	add hl,bc			;5c5e
	ld b,(hl)			;5c5f
	inc hl			;5c60
	ld c,(hl)			;5c61
	ld a,(0e03ah)		;5c62   ; que bordes estan fuera de la pantalla: 7 el izquierdo, 0 el derecho; en el menu, la repeticion
	rrca			;5c65
	jp nc,0eed8h		;5c66   ; borde_derecho_6 (5c73)
	ld a,i		;5c69   ; la columna, guardada en I
	cp 010h		;5c6b   ; columnas 0 a 15
	jp nc,0ef13h		;5c6d   ; borde_derecho_8 (5cae)
	jp 0ef59h		;5c70   ; borde_derecho_10 (5cf4)
borde_derecho_6:		; El octeto del borde
	di			;5c73   ; que la interrupcion no cambie la direccion a medias
	ld a,e			;5c74
	out (0bfh),a		;5c75   ; direccion de la VRAM, byte bajo
	ld a,d			;5c77
	out (0bfh),a		;5c78   ; y alto, con el bit de escribir
	ld a,b			;5c7a
	out (0beh),a		;5c7b   ; el octeto, por el puerto de datos
	ei			;5c7d
	ld a,i		;5c7e   ; la columna, guardada en I
	sub 008h		;5c80
	jp c,0eefdh		;5c82   ; borde_derecho_7 (5c98)
	ld hl,01ff8h		;5c85
	add hl,de			;5c88
	ex de,hl			;5c89
	di			;5c8a   ; que la interrupcion no cambie la direccion a medias
	ld a,e			;5c8b
	out (0bfh),a		;5c8c   ; direccion de la VRAM, byte bajo
	ld a,d			;5c8e
	out (0bfh),a		;5c8f   ; y alto, con el bit de escribir
	ld a,(0e027h)		;5c91   ; a su izquierda, asfalto
	out (0beh),a		;5c94   ; el octeto, por el puerto de datos
	ei			;5c96
	ex de,hl			;5c97
borde_derecho_7:		; Raya sobre asfalto
	ld hl,02000h		;5c98   ; los colores estan 0x2000 mas alla
	add hl,de			;5c9b
	ex de,hl			;5c9c
	di			;5c9d   ; que la interrupcion no cambie la direccion a medias
	ld a,e			;5c9e
	out (0bfh),a		;5c9f   ; direccion de la VRAM, byte bajo
	ld a,d			;5ca1
	out (0bfh),a		;5ca2   ; y alto, con el bit de escribir
	ld a,(0e027h)		;5ca4   ; color del asfalto
	or (iy+000h)		;5ca7   ; y la raya de esta linea
	out (0beh),a		;5caa   ; el octeto, por el puerto de datos
	ei			;5cac
	ex de,hl			;5cad
borde_derecho_8:		; El octeto siguiente: raya sobre tierra
	ld hl,00008h		;5cae   ; el caracter de al lado
	add hl,de			;5cb1
	ld a,i		;5cb2   ; la columna, guardada en I
	add a,008h		;5cb4   ; el octeto siguiente se sale?
	jp c,0ef40h		;5cb6   ; borde_derecho_9 (5cdb)
	ex de,hl			;5cb9
	di			;5cba   ; que la interrupcion no cambie la direccion a medias
	ld a,e			;5cbb
	out (0bfh),a		;5cbc   ; direccion de la VRAM, byte bajo
	ld a,d			;5cbe
	out (0bfh),a		;5cbf   ; y alto, con el bit de escribir
	ld a,c			;5cc1
	out (0beh),a		;5cc2   ; el octeto, por el puerto de datos
	ei			;5cc4
	ld hl,02000h		;5cc5   ; los colores estan 0x2000 mas alla
	add hl,de			;5cc8
	ex de,hl			;5cc9
	di			;5cca   ; que la interrupcion no cambie la direccion a medias
	ld a,e			;5ccb
	out (0bfh),a		;5ccc   ; direccion de la VRAM, byte bajo
	ld a,d			;5cce
	out (0bfh),a		;5ccf   ; y alto, con el bit de escribir
	ld a,(0e028h)		;5cd1   ; color de la tierra
	or (iy+000h)		;5cd4   ; y la raya de esta linea
	out (0beh),a		;5cd7   ; el octeto, por el puerto de datos
	ei			;5cd9
	ex de,hl			;5cda
borde_derecho_9:		; Y el de mas alla, tierra lisa
	ld a,i		;5cdb   ; la columna, guardada en I
	add a,010h		;5cdd   ; y el de despues?
	jp c,0ef59h		;5cdf   ; borde_derecho_10 (5cf4)
	ld hl,02008h		;5ce2   ; los colores del octeto siguiente
	add hl,de			;5ce5
	ex de,hl			;5ce6
	di			;5ce7   ; que la interrupcion no cambie la direccion a medias
	ld a,e			;5ce8
	out (0bfh),a		;5ce9   ; direccion de la VRAM, byte bajo
	ld a,d			;5ceb
	out (0bfh),a		;5cec   ; y alto, con el bit de escribir
	ld a,(0e028h)		;5cee   ; color de la tierra
	out (0beh),a		;5cf1   ; el octeto, por el puerto de datos
	ei			;5cf3
borde_derecho_10:		; Linea siguiente
	exx			;5cf4
	inc iy		;5cf5
	inc hl			;5cf7
	inc de			;5cf8
	inc c			;5cf9
	dec b			;5cfa
	jp nz,0ee0ch		;5cfb   ; borde_derecho (5ba7)
	ret			;5cfe

; ----------------------------------------------------------------------
; DATOS bordes: Los dos octetos de una raya de ocho pixeles, segun el pixel en
;   que empieza
;   0x5cff..0x5d0f  (16 bytes)
DATA_bordes:
	defb 0ffh,000h	; 5cff
	defb 07fh,080h	; 5d01
	defb 03fh,0c0h	; 5d03
	defb 01fh,0e0h	; 5d05
	defb 00fh,0f0h	; 5d07
	defb 007h,0f8h	; 5d09
	defb 003h,0fch	; 5d0b
	defb 001h,0feh	; 5d0d

; ----------------------------------------------------------------------
; DATOS tabla_rayas: Las cuatro fases de las rayas del borde
;   0x5d0f..0x5d17  (8 bytes)
DATA_tabla_rayas:
	defw 05db4h,05e04h,05e54h,05ea4h	; 5d0f  -> DATA_rayas 0x5e04 0x5e54 0x5ea4

; ======================================================================
; CODIGO 0x5d17..0x5d60  (73 bytes)
; ======================================================================


nombra_carretera:		; Las filas 14 a 23 con los caracteres C0 a FF y 00 a FF: cada uno en su sitio, para dibujar por pixeles
	ld de,079c0h		;5d17   ; fila 14, columna 0
	call 0ec00h		;5d1a   ; pon_direccion (42b7)
	ld bc,(00007h)		;5d1d   ; el puerto del VDP que dice la BIOS
	ld b,0c0h		;5d21   ; empieza en C0
	ld hl,00140h		;5d23   ; 320 caracteres
nombra_carretera_1:		; El siguiente
	ld a,b			;5d26   ; el nombre
	out (c),a		;5d27
	push af			;5d29   ; espera al VDP
	pop af			;5d2a
	inc b			;5d2b   ; el caracter siguiente
	dec hl			;5d2c
	ld a,h			;5d2d
	or l			;5d2e
	jp nz,nombra_carretera_1		;5d2f
	ret			;5d32
bordes_rectos:		; La carretera, recta
	ld hl,05ef4h		;5d33   ; bordes en recta
	ld de,0e180h		;5d36   ; borde izquierdo en cada linea
	ld bc,000a0h		;5d39   ; 160 bytes
	ldir		;5d3c
	ret			;5d3e
colorea_carretera:		; Tierra, asfalto y tierra en cada linea de las filas 14 a 23
	ld hl,05d60h		;5d3f   ; tramos carretera
	ld de,06e00h		;5d42   ; desde la fila 14
	call 0ec00h		;5d45   ; pon_direccion (42b7)
	ld b,015h		;5d48   ; 21 tramos
colorea_carretera_1:		; Un tramo: cuantos octetos y de cual de los dos colores
	push bc			;5d4a
	ld c,(hl)			;5d4b   ; BC = la palabra a la que apunta HL
	inc hl			;5d4c
	ld b,(hl)			;5d4d
	inc hl			;5d4e
	ld e,(hl)			;5d4f   ; DE = la palabra a la que apunta HL
	inc hl			;5d50
	ld d,(hl)			;5d51
	ex de,hl			;5d52
	ld a,(hl)			;5d53   ; el color de la etapa
	or 0f0h		;5d54   ; con el blanco por delante
	ld l,a			;5d56
	inc de			;5d57
	call 0ec37h		;5d58   ; llena_seguido (42ee)
	ex de,hl			;5d5b
	pop bc			;5d5c
	djnz colorea_carretera_1		;5d5d
	ret			;5d5f

; ----------------------------------------------------------------------
; DATOS tramos_carretera: Parejas: octetos y de donde sale el color (0xE028
;   tierra, 0xE027 asfalto); la carretera se ensancha hacia abajo
;   0x5d60..0x5db4  (84 bytes)
DATA_tramos_carretera:
	defw 00070h,0e028h	; 5d60
	defw 00020h,0e027h	; 5d64
	defw 000d8h,0e028h	; 5d68
	defw 00030h,0e027h	; 5d6c
	defw 000c8h,0e028h	; 5d70
	defw 00040h,0e027h	; 5d74
	defw 000b8h,0e028h	; 5d78
	defw 00050h,0e027h	; 5d7c
	defw 000a8h,0e028h	; 5d80
	defw 00060h,0e027h	; 5d84
	defw 00098h,0e028h	; 5d88
	defw 00070h,0e027h	; 5d8c
	defw 00088h,0e028h	; 5d90
	defw 00080h,0e027h	; 5d94
	defw 00078h,0e028h	; 5d98
	defw 00090h,0e027h	; 5d9c
	defw 00068h,0e028h	; 5da0
	defw 000a0h,0e027h	; 5da4
	defw 00058h,0e028h	; 5da8
	defw 000b0h,0e027h	; 5dac
	defw 00028h,0e028h	; 5db0

; ----------------------------------------------------------------------
; DATOS rayas: Cuatro fases de 80 lineas: 0x80 rojo y 0xF0 blanco; las rayas
;   se alargan hacia abajo
;   0x5db4..0x5ef4  (320 bytes)
DATA_rayas:
	defb 080h,0f0h,080h,0f0h,080h,0f0h,080h,080h,0f0h,0f0h,080h,080h,0f0h,0f0h,080h,080h	; 5db4  ................
	defb 0f0h,0f0h,080h,080h,080h,0f0h,0f0h,0f0h,080h,080h,080h,080h,0f0h,0f0h,0f0h,0f0h	; 5dc4  ................
	defb 080h,080h,080h,080h,080h,080h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,080h,080h,080h,080h	; 5dd4  ................
	defb 080h,080h,080h,080h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,080h,080h,080h,080h	; 5de4  ................
	defb 080h,080h,080h,080h,080h,080h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; 5df4  ................
	defb 0f0h,080h,0f0h,080h,0f0h,080h,0f0h,080h,080h,0f0h,0f0h,080h,080h,0f0h,0f0h,080h	; 5e04  ................
	defb 080h,0f0h,0f0h,080h,080h,080h,0f0h,0f0h,0f0h,0f0h,080h,080h,080h,080h,0f0h,0f0h	; 5e14  ................
	defb 0f0h,0f0h,0f0h,080h,080h,080h,080h,080h,080h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; 5e24  ................
	defb 080h,080h,080h,080h,080h,080h,080h,080h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; 5e34  ................
	defb 0f0h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,0f0h,0f0h,0f0h,0f0h,0f0h	; 5e44  ................
	defb 080h,0f0h,080h,0f0h,080h,0f0h,0f0h,0f0h,080h,080h,0f0h,0f0h,080h,080h,0f0h,0f0h	; 5e54  ................
	defb 080h,080h,0f0h,0f0h,0f0h,080h,080h,080h,0f0h,0f0h,0f0h,0f0h,080h,080h,080h,080h	; 5e64  ................
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,080h,080h,080h,080h,080h,080h,0f0h,0f0h,0f0h,0f0h	; 5e74  ................
	defb 0f0h,0f0h,0f0h,0f0h,080h,080h,080h,080h,080h,080h,080h,080h,0f0h,0f0h,0f0h,0f0h	; 5e84  ................
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h	; 5e94  ................
	defb 0f0h,080h,0f0h,080h,0f0h,080h,080h,0f0h,0f0h,080h,080h,0f0h,0f0h,080h,080h,0f0h	; 5ea4  ................
	defb 0f0h,080h,080h,0f0h,0f0h,0f0h,080h,080h,080h,080h,0f0h,0f0h,0f0h,0f0h,080h,080h	; 5eb4  ................
	defb 080h,080h,080h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,080h,080h,080h,080h,080h,080h,080h	; 5ec4  ................
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,080h,080h,080h,080h,080h,080h,080h,080h	; 5ed4  ................
	defb 080h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,080h,080h,080h,080h,080h	; 5ee4  ................

; ----------------------------------------------------------------------
; DATOS bordes_en_recta: Columna del borde izquierdo y del derecho en las
;   lineas 112 a 191 de una recta
;   0x5ef4..0x5f94  (160 bytes)
DATA_bordes_en_recta:
	defb 06fh,06eh,06dh,06ch,06bh,06ah,069h,068h,067h,066h,065h,064h,063h,062h,061h,060h	; 5ef4  onmlkjihgfedcba`
	defb 05fh,05eh,05dh,05ch,05bh,05ah,059h,058h,057h,056h,055h,054h,053h,052h,051h,050h	; 5f04  _^]\[ZYXWVUTSRQP
	defb 04fh,04eh,04dh,04ch,04bh,04ah,049h,048h,047h,046h,045h,044h,043h,042h,041h,040h	; 5f14  ONMLKJIHGFEDCBA@
	defb 03fh,03eh,03dh,03ch,03bh,03ah,039h,038h,037h,036h,035h,034h,033h,032h,031h,030h	; 5f24  ?>=<;:9876543210
	defb 02fh,02eh,02dh,02ch,02bh,02ah,029h,028h,027h,026h,025h,024h,023h,022h,021h,020h	; 5f34  /.-,+*)('&%$#"! 
	defb 088h,089h,08ah,08bh,08ch,08dh,08eh,08fh,090h,091h,092h,093h,094h,095h,096h,097h	; 5f44  ................
	defb 098h,099h,09ah,09bh,09ch,09dh,09eh,09fh,0a0h,0a1h,0a2h,0a3h,0a4h,0a5h,0a6h,0a7h	; 5f54  ................
	defb 0a8h,0a9h,0aah,0abh,0ach,0adh,0aeh,0afh,0b0h,0b1h,0b2h,0b3h,0b4h,0b5h,0b6h,0b7h	; 5f64  ................
	defb 0b8h,0b9h,0bah,0bbh,0bch,0bdh,0beh,0bfh,0c0h,0c1h,0c2h,0c3h,0c4h,0c5h,0c6h,0c7h	; 5f74  ................
	defb 0c8h,0c9h,0cah,0cbh,0cch,0cdh,0ceh,0cfh,0d0h,0d1h,0d2h,0d3h,0d4h,0d5h,0d6h,0d7h	; 5f84  ................

; ======================================================================
; CODIGO 0x5f94..0x5fa3  (15 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; =====  Los tramos del recorrido: rectas, curvas y eses  =====
; ----------------------------------------------------------------------
avanza_tramo:		; La rutina del tramo en que esta la carretera
	ld ix,0e031h		;5f94   ; clase del tramo
	ld a,(0e031h)		;5f98   ; clase del tramo
	or a			;5f9b   ; antes del primero, nada
	ret z			;5f9c
	ld hl,05fa1h		;5f9d
	jp salta_tabla		;5fa0   ; y a la rutina

; ----------------------------------------------------------------------
; DATOS tabla_tramos: Por clase de tramo, 01 a 74: recta y curva sostenida
;   (608B, 60A2), entrar en curva (60C9), salir de ella (617C), eses (6225,
;   62CE, 6388) y nada (6EE2)
;   0x5fa3..0x608b  (232 bytes)
DATA_tabla_tramos:
	defw 0608bh,060a2h,060a2h,060a2h,060a2h,060a2h,060a2h,060a2h	; 5fa3
	defw 060a2h,060a2h,060a2h,060a2h,060a2h,060c9h,060c9h,060c9h	; 5fb3
	defw 060c9h,060c9h,060c9h,060c9h,060c9h,060c9h,060c9h,060c9h	; 5fc3
	defw 060c9h,06ee2h,06ee2h,06ee2h,06ee2h,06ee2h,06ee2h,06ee2h	; 5fd3
	defw 06ee2h,06ee2h,06ee2h,06ee2h,06ee2h,06ee2h,06ee2h,06ee2h	; 5fe3
	defw 06ee2h,06ee2h,06ee2h,06ee2h,06ee2h,0617ch,0617ch,0617ch	; 5ff3
	defw 0617ch,0617ch,0617ch,0617ch,0617ch,0617ch,0617ch,0617ch	; 6003
	defw 0617ch,06ee2h,06ee2h,06ee2h,06ee2h,06ee2h,06ee2h,06225h	; 6013
	defw 06225h,06225h,062ceh,062ceh,062ceh,06388h,06388h,06388h	; 6023
	defw 06225h,06225h,06225h,062ceh,062ceh,062ceh,06388h,06388h	; 6033
	defw 06388h,06ee2h,06ee2h,06ee2h,06ee2h,06ee2h,06ee2h,06ee2h	; 6043
	defw 06ee2h,06ee2h,06ee2h,06ee2h,06ee2h,06ee2h,06ee2h,0608bh	; 6053
	defw 060a2h,060a2h,060a2h,0608bh,060a2h,060a2h,060a2h,060a2h	; 6063
	defw 060a2h,060a2h,060a2h,060a2h,060a2h,060a2h,060a2h,060a2h	; 6073
	defw 060a2h,060a2h,060a2h,0608bh	; 6083  -> tramo_seguido tramo_seguido tramo_seguido tramo_recto

; ======================================================================
; CODIGO 0x608b..0x6164  (217 bytes)
; ======================================================================


tramo_recto:		; La primera vez endereza la carretera
	bit 0,(ix+008h)		;608b   ; columna, la fraccion
	jr nz,tramo_seguido		;608f
	ld (ix+008h),001h		;6091   ; columna, la fraccion
	ld hl,0e0b0h		;6095   ; 80 desplazamientos
	ld de,0e0b1h		;6098   ; el byte siguiente
	ld bc,0004fh		;609b   ; 79 bytes
	ld (hl),000h		;609e   ; a cero: sin curva
	ldir		;60a0
tramo_seguido:		; La carretera sigue como esta hasta que pasan las unidades del tramo
	call avanza		;60a2
	sub 010h		;60a5   ; 0x1000 de avance por unidad
	ret c			;60a7
	ld (0e035h),a		;60a8   ; linea por la que va el cambio de la carretera
	dec (ix+001h)		;60ab   ; una unidad menos
	ret nz			;60ae
	ld (ix+002h),000h		;60af   ; se acaba: que se lea el siguiente
	ld (ix+008h),000h		;60b3   ; columna, la fraccion
	ret			;60b7
avanza:		; Suma lo corrido; Z si no ha cambiado la linea. Se llama una vez por pasada del bucle principal, no por cuadro: con muchos objetos en pantalla la carretera avanza menos a la misma velocidad
	call descuenta_distancia		;60b8   ; descuenta la distancia y da los puntos
	ld hl,(0e02bh)		;60bb   ; velocidad por cuatro
	ld de,(0e034h)		;60be   ; avance dentro del tramo
	add hl,de			;60c2   ; lo que lleva andado el tramo
	ld (0e034h),hl		;60c3   ; avance dentro del tramo
	ld a,h			;60c6
	cp d			;60c7   ; ha cambiado el byte alto?
	ret			;60c8
tramo_entra:		; Entra en una curva: la dobladura baja desde el horizonte
	call avanza		;60c9
	ret z			;60cc   ; aun en la misma linea
	ld b,050h		;60cd   ; 80 lineas
	cp b			;60cf
	call nc,tramo_acaba		;60d0   ; al pasar de 80 se acaba
	cp 03ch		;60d3   ; desde la 60 la curvatura empieza a contar
	call nc,curva_mas		;60d5
	ex af,af'			;60d8
	ld a,(0e031h)		;60d9   ; clase del tramo
	ld c,a			;60dc
	sub 00eh		;60dd   ; de 0E a 13, a un lado
	cp 006h		;60df
	jp c,tramo_entra_1		;60e1
	sub 006h		;60e4   ; de 14 a 19, al otro
tramo_entra_1:		; La forma de la curva
	add a,a			;60e6
	ld e,a			;60e7
	ld d,000h		;60e8   ; DE = el indice
	ld hl,06164h		;60ea   ; formas entrada
	add hl,de			;60ed
	ld e,(hl)			;60ee   ; DE = la palabra a la que apunta HL
	inc hl			;60ef
	ld d,(hl)			;60f0
	ex de,hl			;60f1
	ld a,c			;60f2
	cp 014h		;60f3   ; el lado
	jp nc,tramo_entra_3		;60f5
	ex af,af'			;60f8
	neg		;60f9   ; empieza la tabla mas abajo cuanto mas se ha avanzado
	add a,09fh		;60fb   ; 159 menos lo andado
	ld e,a			;60fd
	ld d,000h		;60fe
	add hl,de			;6100   ; la entrada que toca
	ld de,0e0ffh		;6101   ; 80 desplazamientos, de abajo arriba
	ex de,hl			;6104
	ld b,050h		;6105
tramo_entra_2:		; A la derecha
	ld a,(de)			;6107   ; el desplazamiento de esa linea
	ld (hl),a			;6108
	dec de			;6109
	dec hl			;610a
	djnz tramo_entra_2		;610b
	ret			;610d
tramo_entra_3:		; A la izquierda: con el signo cambiado
	ex af,af'			;610e
	neg		;610f
	add a,09fh		;6111
	ld e,a			;6113   ; el punto de la forma
	ld d,000h		;6114
	add hl,de			;6116   ; la entrada que toca
	ld de,0e0ffh		;6117   ; el desplazamiento de la ultima linea
	ex de,hl			;611a
	ld b,050h		;611b
tramo_entra_4:		; Una linea
	ld a,(de)			;611d
	neg		;611e   ; al otro lado
	ld (hl),a			;6120
	dec de			;6121
	dec hl			;6122
	djnz tramo_entra_4		;6123
	ret			;6125
tramo_acaba:		; Se queda en 80, y lo que sobra pasa al siguiente
	sub b			;6126   ; lo que se pasa
	ld (0e038h),a		;6127   ; lo que sobro del tramo anterior
	ld (ix+002h),000h		;612a   ; cuantos sprites
	ld a,b			;612e
	ret			;612f
curva_mas:		; La curvatura crece en cada linea avanzada
	ld c,a			;6130
	ld hl,(0e036h)		;6131   ; curvatura, con signo
	ld a,(0e031h)		;6134   ; clase del tramo
	sub 00eh		;6137
	cp 006h		;6139   ; el lado
	jp nc,curva_menos		;613b
	exx			;613e
	ld hl,06170h		;613f   ; paso curvatura
	ld d,000h		;6142
	ld e,a			;6144
	add hl,de			;6145
	ld a,(hl)			;6146
	exx			;6147
	ld e,a			;6148
	ld d,000h		;6149
	add hl,de			;614b   ; la entrada que toca
	ld (0e036h),hl		;614c   ; curvatura, con signo
	ld a,c			;614f
	ret			;6150
curva_menos:		; Hacia la izquierda, resta
	exx			;6151
	ld hl,06170h		;6152   ; paso curvatura
	ld d,000h		;6155
	ld e,a			;6157
	add hl,de			;6158
	ld a,(hl)			;6159
	exx			;615a
	ld e,a			;615b
	ld d,0ffh		;615c
	add hl,de			;615e
	ld (0e036h),hl		;615f   ; curvatura, con signo
	ld a,c			;6162
	ret			;6163

; ----------------------------------------------------------------------
; DATOS formas_entrada: Tres anchuras de curva, dos palabras cada una; la
;   primera apunta a 0x617C, que es codigo: esa curva no esta
;   0x6164..0x6170  (12 bytes)
DATA_formas_entrada:
	defw 0617ch,06442h	; 6164  -> tramo_sale DATA_forma_media
	defw 0617ch,064e2h	; 6168  -> tramo_sale DATA_forma_cerrada
	defw 0617ch,06582h	; 616c  -> tramo_sale DATA_forma_muy_cerrada

; ----------------------------------------------------------------------
; DATOS paso_curvatura: Cuanto cambia la curvatura por linea al entrar: 4, 8,
;   12, 17, 21, 25 y los mismos en negativo
;   0x6170..0x617c  (12 bytes)
DATA_paso_curvatura:
	defb 004h,008h,00ch,011h,015h,019h	; 6170
	defb 0fch,0f8h,0f4h,0efh,0ebh,0e7h	; 6176

; ======================================================================
; CODIGO 0x617c..0x620d  (145 bytes)
; ======================================================================


tramo_sale:		; Sale de una curva: la recta baja desde el horizonte
	call avanza		;617c
	ret z			;617f
	ld b,04fh		;6180
	cp b			;6182   ; 79 lineas
	call nc,tramo_acaba		;6183
	cp 03ch		;6186   ; desde la 60 cambia la curvatura
	call nc,curva_vuelve		;6188   ; la curvatura vuelve a cero
	ld e,a			;618b
	ld d,000h		;618c   ; DE = el indice
	ld hl,0e0b0h		;618e   ; la linea por la que va el cambio
	add hl,de			;6191
	push hl			;6192
	ld b,(hl)			;6193   ; lo que se desplaza esa linea
	push bc			;6194
	push de			;6195
	ld a,(0e031h)		;6196   ; clase del tramo
	ld c,a			;6199
	sub 02eh		;619a
	cp 006h		;619c
	jp c,L_61A3		;619e
	sub 006h		;61a1
L_61A3:
	add a,a			;61a3
	ld e,a			;61a4
	ld d,000h		;61a5   ; DE = el indice
	ld hl,06219h		;61a7   ; la pendiente de esta curva
	add hl,de			;61aa
	ld e,(hl)			;61ab   ; DE = la palabra a la que apunta HL
	inc hl			;61ac
	ld d,(hl)			;61ad
	ex de,hl			;61ae
	pop de			;61af
	pop bc			;61b0
	add hl,de			;61b1   ; dos bytes por linea
	add hl,de			;61b2
	ld c,e			;61b3
	ld e,(hl)			;61b4   ; DE = la palabra a la que apunta HL
	inc hl			;61b5
	ld d,(hl)			;61b6
	ld a,(0e031h)		;61b7   ; clase del tramo
	cp 034h		;61ba   ; desde 34 es del otro lado
	jr c,tramo_sale_1		;61bc
	ex af,af'			;61be
	ld a,e			;61bf   ; le cambia el signo
	cpl			;61c0
	ld e,a			;61c1
	ld a,d			;61c2
	cpl			;61c3
	ld d,a			;61c4
	inc de			;61c5   ; complemento a dos
	ex af,af'			;61c6
tramo_sale_1:		; De esa linea hacia arriba, una linea inclinada
	ld h,b			;61c7
	ld l,000h		;61c8
	ld a,c			;61ca
	pop bc			;61cb
	exx			;61cc
	ld b,a			;61cd
	inc b			;61ce   ; incluida esta
tramo_sale_2:		; Una linea
	exx			;61cf
	ld a,h			;61d0
	ld (bc),a			;61d1   ; la linea
	add hl,de			;61d2   ; mas arriba, menos desplazada
	dec bc			;61d3
	exx			;61d4
	djnz tramo_sale_2		;61d5
	exx			;61d7
	ret			;61d8
curva_vuelve:		; La curvatura baja en cada linea avanzada
	ld c,a			;61d9
	ld hl,(0e036h)		;61da   ; curvatura, con signo
	ld a,(0e031h)		;61dd   ; clase del tramo
	sub 02eh		;61e0
	cp 006h		;61e2
	jp c,curva_vuelve_1		;61e4
	exx			;61e7
	ld hl,0620dh		;61e8   ; paso vuelta: Los mismos pasos, al salir
	ld d,000h		;61eb
	ld e,a			;61ed
	add hl,de			;61ee
	ld a,(hl)			;61ef
	exx			;61f0
	ld e,a			;61f1
	ld d,000h		;61f2
	add hl,de			;61f4   ; la entrada que toca
	ld (0e036h),hl		;61f5   ; curvatura, con signo
	ld a,c			;61f8
	ret			;61f9
curva_vuelve_1:		; Si era a la derecha, resta
	exx			;61fa
	ld hl,0620dh		;61fb   ; paso vuelta: Los mismos pasos, al salir
	ld d,000h		;61fe
	ld e,a			;6200
	add hl,de			;6201
	ld a,(hl)			;6202
	exx			;6203
	ld e,a			;6204
	ld d,0ffh		;6205
	add hl,de			;6207
	ld (0e036h),hl		;6208   ; curvatura, con signo
	ld a,c			;620b
	ret			;620c

; ----------------------------------------------------------------------
; DATOS paso_vuelta: Los mismos pasos, al salir
;   0x620d..0x6219  (12 bytes)
DATA_paso_vuelta:
	defb 0fch,0f8h,0f4h,0efh,0ebh,0e7h	; 620d
	defb 004h,008h,00ch,011h,015h,019h	; 6213

; ----------------------------------------------------------------------
; DATOS formas_salida: Pendientes de salida; la primera palabra de cada pareja
;   apunta a codigo: no esta
;   0x6219..0x6225  (12 bytes)
DATA_formas_salida:
	defw 06225h,06622h	; 6219  -> ese_1 DATA_pendiente_media
	defw 06225h,066c2h	; 621d  -> ese_1 DATA_pendiente_cerrada
	defw 06225h,06762h	; 6221  -> ese_1 DATA_pendiente_muy_cerrada

; ======================================================================
; CODIGO 0x6225..0x6286  (97 bytes)
; ======================================================================


ese_1:		; Ese de la clase que no tiene tabla: ningun recorrido la usa
	ld a,(0e072h)		;6225   ; pasada la mitad ya se cambio?
	or a			;6228
	jr nz,suma_tira		;6229
	ld a,(0e035h)		;622b   ; linea por la que va el cambio de la carretera
	cp 028h		;622e   ; a partir de la linea 40
	jr c,suma_tira		;6230
	ld (0e072h),a		;6232   ; la ese ya va por la segunda mitad
	ld hl,(0e036h)		;6235   ; curvatura, con signo
	ld a,l			;6238   ; la curvatura cambia de signo
	cpl			;6239
	ld l,a			;623a
	ld a,h			;623b
	cpl			;623c
	ld h,a			;623d
	inc hl			;623e   ; complemento a dos
	ld (0e036h),hl		;623f   ; curvatura, con signo
suma_tira:		; B desplazamientos: suma los de HL a los de DE
	ld a,(de)			;6242   ; lo de antes mas lo nuevo
	add a,(hl)			;6243
	ld (de),a			;6244
	inc hl			;6245
	inc de			;6246
	djnz suma_tira		;6247
	ret			;6249
resta_tira:		; Lo mismo, restando
	ld a,(de)			;624a
	sub (hl)			;624b   ; lo de antes menos lo nuevo
	ld (de),a			;624c
	inc hl			;624d
	inc de			;624e
	djnz resta_tira		;624f
	ret			;6251
ese_curvatura:		; La curvatura de la ese cambia en cada linea
	ld c,a			;6252
	ld hl,(0e036h)		;6253   ; curvatura, con signo
	ld a,(0e031h)		;6256   ; clase del tramo
	sub 040h		;6259
	cp 009h		;625b   ; el lado
	jp c,ese_curvatura_1		;625d
	exx			;6260
	ld hl,06286h		;6261   ; paso ese: Cuanto cambia por linea, por clase de ese
	ld d,000h		;6264
	ld e,a			;6266
	add hl,de			;6267
	ld a,(hl)			;6268
	exx			;6269
	ld e,a			;626a
	ld d,000h		;626b
	add hl,de			;626d   ; la entrada que toca
	ld (0e036h),hl		;626e   ; curvatura, con signo
	ld a,c			;6271
	ret			;6272
ese_curvatura_1:		; El otro
	exx			;6273
	ld hl,06286h		;6274   ; paso ese: Cuanto cambia por linea, por clase de ese
	ld d,000h		;6277
	ld e,a			;6279
	add hl,de			;627a
	ld a,(hl)			;627b
	exx			;627c
	ld e,a			;627d
	ld d,0ffh		;627e
	add hl,de			;6280
	ld (0e036h),hl		;6281   ; curvatura, con signo
	ld a,c			;6284
	ret			;6285

; ----------------------------------------------------------------------
; DATOS paso_ese: Cuanto cambia por linea, por clase de ese
;   0x6286..0x6298  (18 bytes)
DATA_paso_ese:
	defb 0f5h,0efh,0eah,0efh,0eah,0e4h,0eah,0e4h,0e0h	; 6286  .........
	defb 00bh,011h,016h,011h,016h,01ch,016h,01ch,020h	; 628f  ........ 

; ----------------------------------------------------------------------
; DATOS formas_ese: Tres formas; 0x62CC es codigo: la primera no esta
;   0x6298..0x62ce  (54 bytes)
DATA_formas_ese:
	defw 062cch,0635eh,06418h	; 6298
	defw 062cch,0635eh,06418h	; 629e
	defw 062cch,0635eh,06418h	; 62a4
	defw 062cch,0635eh,06418h	; 62aa
	defw 062cch,0635eh,06418h	; 62b0
	defw 062cch,0635eh,06418h	; 62b6
	defw 062cch,0635eh,06418h	; 62bc
	defw 062cch,0635eh,06418h	; 62c2
	defw 062cch,0635eh,06418h	; 62c8

; ======================================================================
; CODIGO 0x62ce..0x6360  (146 bytes)
; ======================================================================


ese_2:		; Una ese: de una curva a la contraria
	ld a,(0e072h)		;62ce   ; la ese ya va por la segunda mitad
	or a			;62d1
	jr nz,ese_2_1		;62d2
	ld a,(0e035h)		;62d4   ; linea por la que va el cambio de la carretera
	cp 028h		;62d7   ; a la mitad
	jr c,ese_2_1		;62d9
	ld (0e072h),a		;62db   ; la ese ya va por la segunda mitad
	ld hl,(0e036h)		;62de   ; la curvatura cambia de signo
	ld a,l			;62e1   ; HL, con el signo cambiado
	cpl			;62e2
	ld l,a			;62e3
	ld a,h			;62e4
	cpl			;62e5
	ld h,a			;62e6
	inc hl			;62e7   ; complemento a dos
	ld (0e036h),hl		;62e8   ; curvatura, con signo
ese_2_1:		; Avanza
	call avanza		;62eb
	ret z			;62ee
	ld b,04fh		;62ef
	cp b			;62f1   ; 79 lineas
	call nc,tramo_acaba		;62f2
	cp 032h		;62f5   ; desde la linea 50
	call nc,ese_curvatura		;62f7
	push af			;62fa
	ld e,a			;62fb
	ld d,000h		;62fc   ; DE = el indice
	ld hl,0e0b0h		;62fe   ; lo que se desplaza cada linea por la curva
	add hl,de			;6301
	push hl			;6302
	ld b,(hl)			;6303
	ld hl,066c2h		;6304   ; la pendiente de la curva que se deja
	add hl,de			;6307
	add hl,de			;6308
	ld a,e			;6309
	ld e,(hl)			;630a   ; DE = la palabra a la que apunta HL
	inc hl			;630b
	ld d,(hl)			;630c
	ex af,af'			;630d
	ld a,(0e031h)		;630e   ; clase del tramo
	cp 049h		;6311   ; el lado
	jp c,ese_2_2		;6313
	ld a,e			;6316   ; DE, con el signo cambiado
	cpl			;6317
	ld e,a			;6318
	ld a,d			;6319
	cpl			;631a
	ld d,a			;631b
	inc de			;631c   ; complemento a dos
ese_2_2:		; La curva vieja se deshace desde el horizonte
	ex af,af'			;631d
	ld h,b			;631e
	ld l,000h		;631f
	pop bc			;6321
	exx			;6322
	ld b,a			;6323
	inc b			;6324
ese_2_3:		; Una linea
	exx			;6325
	ld a,h			;6326   ; lo que toca en esta linea
	ld (bc),a			;6327
	add hl,de			;6328   ; cambia lo mismo en cada una
	dec bc			;6329
	exx			;632a
	djnz ese_2_3		;632b
	exx			;632d
	pop af			;632e
	cp 004h		;632f   ; las cuatro primeras lineas, nada mas
	ret c			;6331
	and 0fch		;6332   ; de cuatro en cuatro
	ld b,a			;6334   ; cuantas lineas
	rrca			;6335
	and 03eh		;6336   ; dos bytes por tira
	ld l,a			;6338
	ld h,000h		;6339
	push hl			;633b
	ld a,(0e031h)		;633c   ; clase del tramo
	sub 040h		;633f
	add a,a			;6341
	ld d,000h		;6342
	ld e,a			;6344
	ld hl,06298h		;6345   ; y encima, la curva nueva
	add hl,de			;6348
	ld e,(hl)			;6349   ; DE = la palabra a la que apunta HL
	inc hl			;634a
	ld d,(hl)			;634b
	pop hl			;634c
	add hl,de			;634d
	ld a,(hl)			;634e   ; el puntero, byte bajo
	inc hl			;634f
	ld h,(hl)			;6350   ; y alto
	ld l,a			;6351
	ld de,0e0b0h		;6352   ; lo que se desplaza cada linea por la curva
	ld a,(0e031h)		;6355   ; clase del tramo
	cp 049h		;6358   ; desde la 49, del otro lado
	jp c,resta_tira		;635a   ; la suma o la resta
	jp suma_tira		;635d

; ----------------------------------------------------------------------
; DATOS tiras_ese_2: Veinte tiras, cada una cuatro lineas mas larga
;   0x6360..0x6388  (40 bytes)
DATA_tiras_ese_2:
	defw 06802h,0680ah,06812h,06822h,06832h,0684ah,06862h,06882h,068a2h,068cah	; 6360
	defw 068f2h,06922h,06952h,0698ah,069c2h,06a02h,06a42h,06a8ah,06ad2h,06b22h	; 6374

; ======================================================================
; CODIGO 0x6388..0x641a  (146 bytes)
; ======================================================================


ese_3:		; Lo mismo con curvas mas cerradas
	ld a,(0e072h)		;6388   ; la ese ya va por la segunda mitad
	or a			;638b
	jr nz,ese_3_1		;638c
	ld a,(0e035h)		;638e   ; linea por la que va el cambio de la carretera
	cp 028h		;6391
	jr c,ese_3_1		;6393
	ld (0e072h),a		;6395   ; la ese ya va por la segunda mitad
	ld hl,(0e036h)		;6398   ; curvatura, con signo
	ld a,l			;639b   ; HL, con el signo cambiado
	cpl			;639c
	ld l,a			;639d
	ld a,h			;639e
	cpl			;639f
	ld h,a			;63a0
	inc hl			;63a1   ; complemento a dos
	ld (0e036h),hl		;63a2   ; curvatura, con signo
ese_3_1:		; Avanza
	call avanza		;63a5
	ret z			;63a8
	ld b,04fh		;63a9
	cp b			;63ab   ; 79 lineas
	call nc,tramo_acaba		;63ac
	cp 032h		;63af   ; desde la linea 50
	call nc,ese_curvatura		;63b1
	push af			;63b4
	ld e,a			;63b5
	ld d,000h		;63b6   ; DE = el indice
	ld hl,0e0b0h		;63b8   ; lo que se desplaza cada linea por la curva
	add hl,de			;63bb
	push hl			;63bc
	ld b,(hl)			;63bd
	ld hl,06762h		;63be   ; la pendiente de la curva que se deja
	add hl,de			;63c1
	add hl,de			;63c2
	ld a,e			;63c3
	ld e,(hl)			;63c4   ; DE = la palabra a la que apunta HL
	inc hl			;63c5
	ld d,(hl)			;63c6
	ex af,af'			;63c7
	ld a,(0e031h)		;63c8   ; clase del tramo
	cp 049h		;63cb   ; desde la 49, del otro lado
	jp c,ese_3_2		;63cd
	ld a,e			;63d0   ; DE, con el signo cambiado
	cpl			;63d1
	ld e,a			;63d2
	ld a,d			;63d3
	cpl			;63d4
	ld d,a			;63d5
	inc de			;63d6   ; complemento a dos
ese_3_2:		; La curva vieja se deshace desde el horizonte
	ex af,af'			;63d7
	ld h,b			;63d8
	ld l,000h		;63d9
	pop bc			;63db
	exx			;63dc
	ld b,a			;63dd
	inc b			;63de
ese_3_3:		; Una linea
	exx			;63df
	ld a,h			;63e0   ; lo que toca en esta linea
	ld (bc),a			;63e1
	add hl,de			;63e2   ; cambia lo mismo en cada una
	dec bc			;63e3
	exx			;63e4
	djnz ese_3_3		;63e5
	exx			;63e7
	pop af			;63e8
	cp 004h		;63e9   ; las cuatro primeras lineas, nada mas
	ret c			;63eb
	and 0fch		;63ec   ; de cuatro en cuatro
	ld b,a			;63ee   ; cuantas lineas
	rrca			;63ef
	and 03eh		;63f0   ; dos bytes por tira
	ld l,a			;63f2
	ld h,000h		;63f3
	push hl			;63f5
	ld a,(0e031h)		;63f6   ; clase del tramo
	sub 040h		;63f9
	add a,a			;63fb
	ld d,000h		;63fc
	ld e,a			;63fe
	ld hl,06298h		;63ff   ; formas ese: Tres formas; 0x62CC es codigo: la primera no esta
	add hl,de			;6402
	ld e,(hl)			;6403   ; DE = la palabra a la que apunta HL
	inc hl			;6404
	ld d,(hl)			;6405
	pop hl			;6406
	add hl,de			;6407
	ld a,(hl)			;6408   ; el puntero, byte bajo
	inc hl			;6409
	ld h,(hl)			;640a   ; y alto
	ld l,a			;640b
	ld de,0e0b0h		;640c   ; lo que se desplaza cada linea por la curva
	ld a,(0e031h)		;640f   ; clase del tramo
	cp 049h		;6412
	jp c,resta_tira		;6414
	jp suma_tira		;6417

; ----------------------------------------------------------------------
; DATOS tiras_ese_3: Veinte tiras
;   0x641a..0x6442  (40 bytes)
DATA_tiras_ese_3:
	defw 06b72h,06b7ah,06b82h,06b92h,06ba2h,06bbah,06bd2h,06bf2h,06c12h,06c3ah	; 641a
	defw 06c62h,06c92h,06cc2h,06cfah,06d32h,06d72h,06db2h,06dfah,06e42h,06e92h	; 642e

; ----------------------------------------------------------------------
; DATOS forma_media: Lo que se desplaza la carretera en cada linea en una
;   curva media: 80 lineas desde el horizonte y 80 ceros
;   0x6442..0x64e2  (160 bytes)
DATA_forma_media:
	defb 02ah,023h,020h,01eh,01ch,01bh,01ah,018h,017h,016h,015h,014h,013h,013h,012h,011h	; 6442  *# .............
	defb 010h,010h,00fh,00eh,00eh,00dh,00dh,00ch,00ch,00bh,00bh,00ah,00ah,009h,009h,008h	; 6452  ................
	defb 008h,008h,007h,007h,006h,006h,006h,005h,005h,005h,005h,004h,004h,004h,003h,003h	; 6462  ................
	defb 003h,003h,003h,002h,002h,002h,002h,002h,001h,001h,001h,001h,001h,001h,001h,000h	; 6472  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6482  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6492  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 64a2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 64b2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 64c2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 64d2  ................

; ----------------------------------------------------------------------
; DATOS forma_cerrada: En una curva cerrada
;   0x64e2..0x6582  (160 bytes)
DATA_forma_cerrada:
	defb 054h,046h,041h,03dh,039h,036h,034h,031h,02fh,02dh,02bh,029h,027h,026h,024h,023h	; 64e2  TFA=9641/-+)'&$#
	defb 021h,020h,01eh,01dh,01ch,01bh,01ah,019h,018h,017h,016h,015h,014h,013h,012h,011h	; 64f2  ! ..............
	defb 010h,010h,00fh,00eh,00dh,00dh,00ch,00bh,00bh,00ah,00ah,009h,008h,008h,007h,007h	; 6502  ................
	defb 007h,006h,006h,005h,005h,004h,004h,004h,003h,003h,003h,002h,002h,002h,002h,001h	; 6512  ................
	defb 001h,001h,001h,001h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6522  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6532  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6542  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6552  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6562  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6572  ................

; ----------------------------------------------------------------------
; DATOS forma_muy_cerrada: Y en una muy cerrada
;   0x6582..0x6622  (160 bytes)
DATA_forma_muy_cerrada:
	defb 07eh,06ah,062h,05bh,056h,052h,04eh,04ah,047h,043h,041h,03eh,03bh,039h,036h,034h	; 6582  ~jb[VRNJGCA>;964
	defb 032h,030h,02eh,02ch,02ah,028h,027h,025h,024h,022h,021h,01fh,01eh,01ch,01bh,01ah	; 6592  20.,*('%$"!.....
	defb 019h,018h,016h,015h,014h,013h,012h,011h,010h,00fh,00fh,00eh,00dh,00ch,00bh,00bh	; 65a2  ................
	defb 00ah,009h,009h,008h,007h,007h,006h,006h,005h,005h,004h,004h,004h,003h,003h,002h	; 65b2  ................
	defb 002h,002h,001h,001h,001h,001h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 65c2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 65d2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 65e2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 65f2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6602  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6612  ................

; ----------------------------------------------------------------------
; DATOS pendiente_media: Al salir: pendiente de la linea, por la linea en que
;   esta el cambio
;   0x6622..0x66c2  (160 bytes)
DATA_pendiente_media:
	defw 0034ah,0024eh,001ddh,00199h,0016ah,00147h,0012ch,00116h	; 6622
	defw 00103h,000f3h,000e5h,000d9h,000ceh,000c4h,000bbh,000b3h	; 6632
	defw 000ach,000a5h,0009eh,00098h,00093h,0008dh,00088h,00084h	; 6642
	defw 0007fh,0007bh,00077h,00073h,0006fh,0006ch,00068h,00065h	; 6652
	defw 00062h,0005eh,0005bh,00059h,00056h,00053h,00050h,0004eh	; 6662
	defw 0004bh,00049h,00046h,00044h,00041h,0003fh,0003dh,0003bh	; 6672
	defw 00038h,00036h,00034h,00032h,00030h,0002eh,0002ch,0002ah	; 6682
	defw 00028h,00026h,00025h,00023h,00021h,0001fh,0001dh,0001bh	; 6692
	defw 0001ah,00018h,00016h,00014h,00013h,00011h,0000fh,0000eh	; 66a2
	defw 0000ch,0000ah,00008h,00007h,00005h,00003h,00002h,00000h	; 66b2

; ----------------------------------------------------------------------
; DATOS pendiente_cerrada: Lo mismo en la cerrada
;   0x66c2..0x6762  (160 bytes)
DATA_pendiente_cerrada:
	defw 00694h,0049bh,003bah,00332h,002d4h,0028eh,00258h,0022bh	; 66c2
	defw 00206h,001e6h,001cah,001b2h,0019ch,00188h,00177h,00166h	; 66d2
	defw 00157h,0014ah,0013dh,00131h,00126h,0011bh,00111h,00107h	; 66e2
	defw 000feh,000f6h,000eeh,000e6h,000deh,000d7h,000d0h,000cah	; 66f2
	defw 000c3h,000bdh,000b7h,000b1h,000abh,000a6h,000a0h,0009bh	; 6702
	defw 00096h,00091h,0008ch,00087h,00083h,0007eh,0007ah,00075h	; 6712
	defw 00071h,0006dh,00069h,00064h,00060h,0005ch,00058h,00055h	; 6722
	defw 00051h,0004dh,00049h,00045h,00042h,0003eh,0003ah,00037h	; 6732
	defw 00033h,00030h,0002ch,00029h,00025h,00022h,0001eh,0001bh	; 6742
	defw 00018h,00014h,00011h,0000dh,0000ah,00007h,00003h,00000h	; 6752

; ----------------------------------------------------------------------
; DATOS pendiente_muy_cerrada: Y en la muy cerrada
;   0x6762..0x6802  (160 bytes)
DATA_pendiente_muy_cerrada:
	defw 009deh,006e9h,00597h,004cbh,0043eh,003d6h,00383h,00341h	; 6762
	defw 00309h,002d9h,002afh,0028bh,0026ah,0024dh,00232h,0021ah	; 6772
	defw 00203h,001eeh,001dbh,001c9h,001b8h,001a8h,00199h,0018bh	; 6782
	defw 0017eh,00171h,00165h,00159h,0014eh,00143h,00138h,0012eh	; 6792
	defw 00125h,0011bh,00112h,0010ah,00101h,000f9h,000f1h,000e9h	; 67a2
	defw 000e1h,000dah,000d2h,000cbh,000c4h,000bdh,000b7h,000b0h	; 67b2
	defw 000a9h,000a3h,0009dh,00097h,00091h,0008bh,00085h,0007fh	; 67c2
	defw 00079h,00073h,0006eh,00068h,00063h,0005dh,00058h,00052h	; 67d2
	defw 0004dh,00048h,00042h,0003dh,00038h,00033h,0002eh,00029h	; 67e2
	defw 00023h,0001eh,00019h,00014h,0000fh,0000ah,00005h,00000h	; 67f2

; ----------------------------------------------------------------------
; DATOS desplazamientos_ese_2: Las veinte tiras de 0x6360, de 8 a 80 lineas
;   0x6802..0x6b72  (880 bytes)
DATA_desplazamientos_ese_2:
	defb 004h,001h,000h,000h,000h,000h,000h,001h	; 6802  ........
	defb 008h,004h,002h,001h,001h,000h,000h,000h	; 680a  ........
	defb 00ch,007h,005h,004h,003h,002h,001h,001h	; 6812  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 681a  ........
	defb 010h,00ah,008h,007h,005h,004h,003h,002h	; 6822  ........
	defb 002h,001h,001h,000h,000h,000h,000h,000h	; 682a  ........
	defb 015h,00eh,00bh,009h,008h,007h,006h,005h	; 6832  ........
	defb 004h,003h,002h,002h,001h,001h,000h,000h	; 683a  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 6842  ........
	defb 019h,012h,00fh,00dh,00bh,009h,008h,007h	; 684a  ........
	defb 006h,005h,004h,004h,003h,002h,002h,001h	; 6852  ........
	defb 001h,001h,000h,000h,000h,000h,000h,000h	; 685a  ........
	defb 01dh,015h,012h,010h,00eh,00ch,00bh,009h	; 6862  ........
	defb 008h,007h,006h,006h,005h,004h,003h,003h	; 686a  ........
	defb 002h,002h,001h,001h,001h,000h,000h,000h	; 6872  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 687a  ........
	defb 021h,019h,015h,013h,011h,00fh,00eh,00ch	; 6882  !.......
	defb 00bh,00ah,009h,008h,007h,006h,005h,005h	; 688a  ........
	defb 004h,003h,003h,002h,002h,002h,001h,001h	; 6892  ........
	defb 001h,000h,000h,000h,000h,000h,000h,000h	; 689a  ........
	defb 025h,01ch,019h,016h,014h,012h,010h,00fh	; 68a2  %.......
	defb 00eh,00ch,00bh,00ah,009h,008h,007h,007h	; 68aa  ........
	defb 006h,005h,005h,004h,003h,003h,002h,002h	; 68b2  ........
	defb 002h,001h,001h,001h,000h,000h,000h,000h	; 68ba  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 68c2  ........
	defb 02ah,020h,01ch,01ah,017h,015h,013h,012h	; 68ca  * ......
	defb 010h,00fh,00eh,00dh,00ch,00bh,00ah,009h	; 68d2  ........
	defb 008h,007h,006h,006h,005h,005h,004h,003h	; 68da  ........
	defb 003h,003h,002h,002h,001h,001h,001h,001h	; 68e2  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 68ea  ........
	defb 02eh,024h,020h,01dh,01ah,018h,016h,015h	; 68f2  .$ .....
	defb 013h,012h,010h,00fh,00eh,00dh,00ch,00bh	; 68fa  ........
	defb 00ah,009h,008h,008h,007h,006h,006h,005h	; 6902  ........
	defb 005h,004h,004h,003h,003h,002h,002h,002h	; 690a  ........
	defb 001h,001h,001h,000h,000h,000h,000h,000h	; 6912  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 691a  ........
	defb 032h,028h,024h,020h,01eh,01ch,01ah,018h	; 6922  2($ ....
	defb 016h,015h,013h,012h,011h,00fh,00eh,00dh	; 692a  ........
	defb 00ch,00bh,00bh,00ah,009h,008h,008h,007h	; 6932  ........
	defb 006h,006h,005h,005h,004h,004h,003h,003h	; 693a  ........
	defb 002h,002h,002h,001h,001h,001h,001h,000h	; 6942  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 694a  ........
	defb 036h,02bh,027h,024h,021h,01fh,01dh,01bh	; 6952  6+'$!...
	defb 019h,017h,016h,015h,013h,012h,011h,010h	; 695a  ........
	defb 00fh,00eh,00dh,00ch,00bh,00ah,00ah,009h	; 6962  ........
	defb 008h,007h,007h,006h,006h,005h,005h,004h	; 696a  ........
	defb 004h,003h,003h,003h,002h,002h,002h,001h	; 6972  ........
	defb 001h,001h,001h,000h,000h,000h,000h,000h	; 697a  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 6982  ........
	defb 03ah,02fh,02bh,027h,024h,022h,020h,01eh	; 698a  :/+'$" .
	defb 01ch,01ah,019h,017h,016h,015h,013h,012h	; 6992  ........
	defb 011h,010h,00fh,00eh,00dh,00ch,00ch,00bh	; 699a  ........
	defb 00ah,009h,009h,008h,007h,007h,006h,006h	; 69a2  ........
	defb 005h,005h,004h,004h,003h,003h,003h,002h	; 69aa  ........
	defb 002h,002h,001h,001h,001h,001h,000h,000h	; 69b2  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 69ba  ........
	defb 03fh,033h,02eh,02bh,028h,025h,023h,021h	; 69c2  ?3.+(%#!
	defb 01fh,01dh,01ch,01ah,019h,017h,016h,015h	; 69ca  ........
	defb 014h,013h,012h,011h,010h,00fh,00eh,00dh	; 69d2  ........
	defb 00ch,00bh,00bh,00ah,009h,009h,008h,007h	; 69da  ........
	defb 007h,006h,006h,005h,005h,004h,004h,003h	; 69e2  ........
	defb 003h,003h,002h,002h,002h,002h,001h,001h	; 69ea  ........
	defb 001h,001h,000h,000h,000h,000h,000h,000h	; 69f2  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 69fa  ........
	defb 043h,037h,032h,02eh,02bh,029h,026h,024h	; 6a02  C72.+)&$
	defb 022h,020h,01fh,01dh,01ch,01ah,019h,017h	; 6a0a  " ......
	defb 016h,015h,014h,013h,012h,011h,010h,00fh	; 6a12  ........
	defb 00eh,00dh,00dh,00ch,00bh,00ah,00ah,009h	; 6a1a  ........
	defb 009h,008h,007h,007h,006h,006h,005h,005h	; 6a22  ........
	defb 004h,004h,004h,003h,003h,003h,002h,002h	; 6a2a  ........
	defb 002h,001h,001h,001h,001h,001h,000h,000h	; 6a32  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 6a3a  ........
	defb 047h,03bh,036h,032h,02fh,02ch,02ah,027h	; 6a42  G;62/,*'
	defb 025h,023h,022h,020h,01eh,01dh,01ch,01ah	; 6a4a  %#" ....
	defb 019h,018h,017h,015h,014h,013h,012h,011h	; 6a52  ........
	defb 010h,010h,00fh,00eh,00dh,00ch,00ch,00bh	; 6a5a  ........
	defb 00ah,00ah,009h,008h,008h,007h,007h,006h	; 6a62  ........
	defb 006h,005h,005h,005h,004h,004h,003h,003h	; 6a6a  ........
	defb 003h,002h,002h,002h,002h,001h,001h,001h	; 6a72  ........
	defb 001h,000h,000h,000h,000h,000h,000h,000h	; 6a7a  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 6a82  ........
	defb 04bh,03fh,039h,036h,032h,02fh,02dh,02bh	; 6a8a  K?962/-+
	defb 028h,027h,025h,023h,021h,020h,01eh,01dh	; 6a92  ('%#! ..
	defb 01ch,01ah,019h,018h,017h,016h,015h,014h	; 6a9a  ........
	defb 013h,012h,011h,010h,00fh,00eh,00eh,00dh	; 6aa2  ........
	defb 00ch,00ch,00bh,00ah,00ah,009h,008h,008h	; 6aaa  ........
	defb 007h,007h,006h,006h,005h,005h,005h,004h	; 6ab2  ........
	defb 004h,003h,003h,003h,002h,002h,002h,002h	; 6aba  ........
	defb 001h,001h,001h,001h,001h,000h,000h,000h	; 6ac2  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 6aca  ........
	defb 04fh,042h,03dh,039h,036h,033h,030h,02eh	; 6ad2  OB=9630.
	defb 02ch,02ah,028h,026h,024h,023h,021h,020h	; 6ada  ,*(&$#! 
	defb 01eh,01dh,01ch,01bh,019h,018h,017h,016h	; 6ae2  ........
	defb 015h,014h,013h,012h,011h,011h,010h,00fh	; 6aea  ........
	defb 00eh,00eh,00dh,00ch,00bh,00bh,00ah,00ah	; 6af2  ........
	defb 009h,008h,008h,007h,007h,006h,006h,006h	; 6afa  ........
	defb 005h,005h,004h,004h,004h,003h,003h,003h	; 6b02  ........
	defb 002h,002h,002h,002h,001h,001h,001h,001h	; 6b0a  ........
	defb 001h,000h,000h,000h,000h,000h,000h,000h	; 6b12  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 6b1a  ........
	defb 054h,046h,041h,03dh,039h,036h,034h,031h	; 6b22  TFA=9641
	defb 02fh,02dh,02bh,029h,027h,026h,024h,023h	; 6b2a  /-+)'&$#
	defb 021h,020h,01eh,01dh,01ch,01bh,01ah,019h	; 6b32  ! ......
	defb 018h,017h,016h,015h,014h,013h,012h,011h	; 6b3a  ........
	defb 010h,010h,00fh,00eh,00dh,00dh,00ch,00bh	; 6b42  ........
	defb 00bh,00ah,00ah,009h,008h,008h,007h,007h	; 6b4a  ........
	defb 007h,006h,006h,005h,005h,004h,004h,004h	; 6b52  ........
	defb 003h,003h,003h,002h,002h,002h,002h,001h	; 6b5a  ........
	defb 001h,001h,001h,001h,000h,000h,000h,000h	; 6b62  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 6b6a  ........

; ----------------------------------------------------------------------
; DATOS desplazamientos_ese_3: Las veinte de 0x641A
;   0x6b72..0x6ee2  (880 bytes)
DATA_desplazamientos_ese_3:
	defb 006h,002h,000h,000h,000h,000h,000h,002h	; 6b72  ........
	defb 00ch,006h,004h,002h,001h,000h,000h,000h	; 6b7a  ........
	defb 012h,00bh,008h,006h,004h,003h,002h,001h	; 6b82  ........
	defb 001h,000h,000h,000h,000h,000h,000h,000h	; 6b8a  ........
	defb 019h,010h,00dh,00ah,008h,006h,005h,004h	; 6b92  ........
	defb 003h,002h,001h,001h,000h,000h,000h,000h	; 6b9a  ........
	defb 01fh,015h,011h,00eh,00ch,00ah,009h,007h	; 6ba2  ........
	defb 006h,005h,004h,003h,002h,001h,001h,001h	; 6baa  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 6bb2  ........
	defb 025h,01bh,016h,013h,010h,00eh,00ch,00bh	; 6bba  %.......
	defb 009h,008h,007h,006h,005h,004h,003h,002h	; 6bc2  ........
	defb 002h,001h,001h,000h,000h,000h,000h,000h	; 6bca  ........
	defb 02ch,020h,01bh,018h,015h,012h,010h,00eh	; 6bd2  , ......
	defb 00dh,00bh,00ah,009h,007h,006h,005h,005h	; 6bda  ........
	defb 004h,003h,002h,002h,001h,001h,001h,000h	; 6be2  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 6bea  ........
	defb 032h,025h,020h,01dh,01ah,017h,015h,012h	; 6bf2  2% .....
	defb 011h,00fh,00dh,00ch,00bh,009h,008h,007h	; 6bfa  ........
	defb 006h,005h,005h,004h,003h,003h,002h,002h	; 6c02  ........
	defb 001h,001h,000h,000h,000h,000h,000h,000h	; 6c0a  ........
	defb 038h,02bh,026h,022h,01eh,01bh,019h,017h	; 6c12  8+&"....
	defb 015h,013h,011h,00fh,00eh,00dh,00bh,00ah	; 6c1a  ........
	defb 009h,008h,007h,006h,005h,005h,004h,003h	; 6c22  ........
	defb 003h,002h,002h,001h,001h,001h,000h,000h	; 6c2a  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 6c32  ........
	defb 03fh,031h,02bh,027h,023h,020h,01dh,01bh	; 6c3a  ?1+'# ..
	defb 019h,017h,015h,013h,012h,010h,00fh,00dh	; 6c42  ........
	defb 00ch,00bh,00ah,009h,008h,007h,006h,005h	; 6c4a  ........
	defb 005h,004h,003h,003h,002h,002h,002h,001h	; 6c52  ........
	defb 001h,000h,000h,000h,000h,000h,000h,000h	; 6c5a  ........
	defb 045h,036h,030h,02ch,028h,025h,022h,01fh	; 6c62  E60,(%".
	defb 01dh,01bh,019h,017h,015h,014h,012h,011h	; 6c6a  ........
	defb 00fh,00eh,00dh,00ch,00bh,00ah,009h,008h	; 6c72  ........
	defb 007h,006h,006h,005h,004h,004h,003h,003h	; 6c7a  ........
	defb 002h,002h,001h,001h,001h,000h,000h,000h	; 6c82  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 6c8a  ........
	defb 04bh,03ch,036h,031h,02dh,02ah,027h,024h	; 6c92  K<61-*'$
	defb 021h,01fh,01dh,01bh,019h,017h,016h,014h	; 6c9a  !.......
	defb 013h,011h,010h,00fh,00eh,00dh,00ch,00bh	; 6ca2  ........
	defb 00ah,009h,008h,007h,006h,006h,005h,004h	; 6caa  ........
	defb 004h,003h,003h,002h,002h,002h,001h,001h	; 6cb2  ........
	defb 001h,000h,000h,000h,000h,000h,000h,000h	; 6cba  ........
	defb 051h,041h,03bh,036h,032h,02eh,02bh,028h	; 6cc2  QA;62.+(
	defb 026h,023h,021h,01fh,01dh,01bh,019h,018h	; 6cca  &#!.....
	defb 016h,015h,013h,012h,011h,010h,00fh,00dh	; 6cd2  ........
	defb 00ch,00bh,00ah,00ah,009h,008h,007h,006h	; 6cda  ........
	defb 006h,005h,005h,004h,003h,003h,003h,002h	; 6ce2  ........
	defb 002h,001h,001h,001h,000h,000h,000h,000h	; 6cea  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 6cf2  ........
	defb 058h,047h,040h,03bh,037h,033h,030h,02dh	; 6cfa  XG@;730-
	defb 02ah,028h,025h,023h,021h,01fh,01dh,01ch	; 6d02  *(%#!...
	defb 01ah,018h,017h,015h,014h,013h,012h,010h	; 6d0a  ........
	defb 00fh,00eh,00dh,00ch,00bh,00ah,00ah,009h	; 6d12  ........
	defb 008h,007h,007h,006h,005h,005h,004h,004h	; 6d1a  ........
	defb 003h,003h,002h,002h,002h,001h,001h,001h	; 6d22  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 6d2a  ........
	defb 05eh,04dh,046h,040h,03ch,038h,035h,032h	; 6d32  ^MF@<852
	defb 02fh,02ch,02ah,027h,025h,023h,021h,01fh	; 6d3a  /,*'%#!.
	defb 01eh,01ch,01bh,019h,018h,016h,015h,014h	; 6d42  ........
	defb 012h,011h,010h,00fh,00eh,00dh,00ch,00bh	; 6d4a  ........
	defb 00ah,00ah,009h,008h,007h,007h,006h,005h	; 6d52  ........
	defb 005h,004h,004h,003h,003h,003h,002h,002h	; 6d5a  ........
	defb 001h,001h,001h,001h,000h,000h,000h,000h	; 6d62  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 6d6a  ........
	defb 064h,053h,04bh,046h,041h,03dh,03ah,036h	; 6d72  dSKFA=:6
	defb 034h,031h,02eh,02ch,02ah,027h,025h,023h	; 6d7a  41.,*'%#
	defb 022h,020h,01eh,01dh,01bh,01ah,018h,017h	; 6d82  " ......
	defb 016h,014h,013h,012h,011h,010h,00fh,00eh	; 6d8a  ........
	defb 00dh,00ch,00bh,00ah,00ah,009h,008h,008h	; 6d92  ........
	defb 007h,006h,006h,005h,005h,004h,004h,003h	; 6d9a  ........
	defb 003h,002h,002h,002h,001h,001h,001h,001h	; 6da2  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 6daa  ........
	defb 06bh,058h,051h,04bh,046h,042h,03fh,03bh	; 6db2  kXQKFB?;
	defb 038h,035h,033h,030h,02eh,02ch,02ah,028h	; 6dba  8530.,*(
	defb 026h,024h,022h,020h,01fh,01dh,01ch,01ah	; 6dc2  &$" ....
	defb 019h,018h,016h,015h,014h,013h,012h,011h	; 6dca  ........
	defb 010h,00fh,00eh,00dh,00ch,00bh,00ah,00ah	; 6dd2  ........
	defb 009h,008h,008h,007h,006h,006h,005h,005h	; 6dda  ........
	defb 004h,004h,003h,003h,003h,002h,002h,001h	; 6de2  ........
	defb 001h,001h,001h,000h,000h,000h,000h,000h	; 6dea  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 6df2  ........
	defb 071h,05eh,056h,051h,04ch,047h,044h,040h	; 6dfa  q^VQLGD@
	defb 03dh,03ah,037h,035h,032h,030h,02eh,02ch	; 6e02  =:7520.,
	defb 02ah,028h,026h,024h,022h,021h,01fh,01eh	; 6e0a  *(&$"!..
	defb 01ch,01bh,01ah,018h,017h,016h,015h,014h	; 6e12  ........
	defb 013h,012h,011h,010h,00fh,00eh,00dh,00ch	; 6e1a  ........
	defb 00bh,00bh,00ah,009h,008h,008h,007h,007h	; 6e22  ........
	defb 006h,005h,005h,004h,004h,004h,003h,003h	; 6e2a  ........
	defb 002h,002h,002h,001h,001h,001h,001h,000h	; 6e32  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 6e3a  ........
	defb 077h,064h,05ch,056h,051h,04dh,049h,045h	; 6e42  wd\VQMIE
	defb 042h,03fh,03ch,039h,037h,034h,032h,030h	; 6e4a  B?<97420
	defb 02eh,02ch,02ah,028h,026h,025h,023h,021h	; 6e52  .,*(&%#!
	defb 020h,01eh,01dh,01ch,01ah,019h,018h,017h	; 6e5a   .......
	defb 016h,015h,013h,012h,011h,010h,010h,00fh	; 6e62  ........
	defb 00eh,00dh,00ch,00bh,00bh,00ah,009h,009h	; 6e6a  ........
	defb 008h,007h,007h,006h,006h,005h,005h,004h	; 6e72  ........
	defb 004h,003h,003h,003h,002h,002h,002h,001h	; 6e7a  ........
	defb 001h,001h,001h,000h,000h,000h,000h,000h	; 6e82  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 6e8a  ........
	defb 07eh,06ah,062h,05bh,056h,052h,04eh,04ah	; 6e92  ~jb[VRNJ
	defb 047h,043h,041h,03eh,03bh,039h,036h,034h	; 6e9a  GCA>;964
	defb 032h,030h,02eh,02ch,02ah,028h,027h,025h	; 6ea2  20.,*('%
	defb 024h,022h,021h,01fh,01eh,01ch,01bh,01ah	; 6eaa  $"!.....
	defb 019h,018h,016h,015h,014h,013h,012h,011h	; 6eb2  ........
	defb 010h,00fh,00fh,00eh,00dh,00ch,00bh,00bh	; 6eba  ........
	defb 00ah,009h,009h,008h,007h,007h,006h,006h	; 6ec2  ........
	defb 005h,005h,004h,004h,004h,003h,003h,002h	; 6eca  ........
	defb 002h,002h,001h,001h,001h,001h,000h,000h	; 6ed2  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 6eda  ........

; ======================================================================
; CODIGO 0x6ee2..0x6f72  (144 bytes)
; ======================================================================


tramo_siguiente:		; Si se ha acabado el tramo, lee el siguiente del recorrido
	ld hl,0e033h		;6ee2   ; ya hay tramo puesto
	ld a,(hl)			;6ee5   ; aun no
	or a			;6ee6
	ret nz			;6ee7
	ld a,(0e00eh)		;6ee8   ; FALLO: el nivel por ocho, mas el recorrido por dos; con dos bytes por puntero cada nivel avanza cuatro puestos y no ocho
	add a,a			;6eeb   ; por ocho
	add a,a			;6eec
	add a,a			;6eed
	ld l,a			;6eee
	ld a,(0e029h)		;6eef   ; recorrido, de 0 a 7
	add a,a			;6ef2   ; dos bytes por puntero
	add a,l			;6ef3
	ld l,a			;6ef4
	ld h,000h		;6ef5
	ld de,0aa15h		;6ef7   ; veinticuatro punteros, ocho por nivel; se llega a los dieciseis primeros
	add hl,de			;6efa
	ld e,(hl)			;6efb   ; DE = la palabra a la que apunta HL
	inc hl			;6efc
	ld d,(hl)			;6efd
	ld a,(0e02ah)		;6efe   ; por donde va el recorrido
tramo_lee:		; El tramo numero 0xE02A
	ld h,000h		;6f01
	ld l,a			;6f03
	ld c,a			;6f04
	add hl,de			;6f05
	ld a,(hl)			;6f06   ; la clase del tramo
	cp 0ffh		;6f07   ; 0xFF seria volver al principio; ningun recorrido lo lleva
	jp nz,tramo_nuevo		;6f09
	xor a			;6f0c
	ld (0e02ah),a		;6f0d   ; por donde va el recorrido
	jp tramo_lee		;6f10
tramo_nuevo:		; El tramo, y cuanto dura si es recto o sostenido
	ld e,c			;6f13
	inc e			;6f14   ; cuenta uno
	ld d,a			;6f15
	cp 060h		;6f16   ; los carteles llevan duracion
	jp c,tramo_nuevo_1		;6f18
	sub 060h		;6f1b
	jr tramo_largo		;6f1d
tramo_nuevo_1:		; Las clases 0E a 5F duran siempre lo mismo
	cp 00eh		;6f1f   ; y las rectas y curvas sostenidas
	jr nc,tramo_pon		;6f21
tramo_largo:		; Lee las unidades
	inc hl			;6f23
	inc e			;6f24   ; y otro byte
	ld c,(hl)			;6f25   ; las unidades
	ld hl,0e032h		;6f26   ; unidades que le quedan
	ld (hl),c			;6f29
tramo_pon:		; Lo deja en marcha
	ld hl,0e031h		;6f2a   ; clase del tramo
	ld (hl),d			;6f2d   ; la clase
	ld hl,00000h		;6f2e
	ld a,(0e038h)		;6f31   ; lo que sobro del anterior
	ld (0e035h),a		;6f34   ; linea por la que va el cambio de la carretera
	ld a,e			;6f37
	ld (0e02ah),a		;6f38   ; por donde va el recorrido
	ld a,0ffh		;6f3b   ; ya hay tramo
	ld (0e033h),a		;6f3d   ; ya hay tramo puesto
	cpl			;6f40   ; y se va por la primera mitad
	ld (0e072h),a		;6f41   ; la ese ya va por la segunda mitad
	ld a,d			;6f44   ; la curvatura con que empieza cada clase
	ld l,a			;6f45
	ld h,000h		;6f46
	add hl,hl			;6f48   ; dos bytes por clase
	ld bc,06f72h		;6f49   ; curvatura inicial
	add hl,bc			;6f4c
	ld c,(hl)			;6f4d   ; BC = la palabra a la que apunta HL
	inc hl			;6f4e
	ld b,(hl)			;6f4f
	ld (0e036h),bc		;6f50   ; curvatura, con signo
	ld a,d			;6f54
	cp 060h		;6f55   ; las clases con cartel
	ret c			;6f57
	cp 064h		;6f58   ; 60 a 63
	jr c,tramo_cartel_1		;6f5a
	cp 068h		;6f5c   ; 64 a 67
	jr c,tramo_cartel_2		;6f5e
	ld a,005h		;6f60   ; 68 a 74
	ld (0e02eh),a		;6f62   ; un 5 que no lee nadie
	ret			;6f65
tramo_cartel_1:		; 60 a 63
	ld a,003h		;6f66
	ld (0e02fh),a		;6f68   ; un 3 que no lee nadie
	ret			;6f6b
tramo_cartel_2:		; 64 a 67
	ld a,003h		;6f6c
	ld (0e030h),a		;6f6e   ; un 3 que no lee nadie
	ret			;6f71

; ----------------------------------------------------------------------
; DATOS curvatura_inicial: Por clase de tramo, de 0 a 74, con signo: positiva
;   a la derecha
;   0x6f72..0x705c  (234 bytes)
DATA_curvatura_inicial:
	defw 00000h,00000h,00055h,000aah,00100h,00155h,001aah,00200h	; 6f72
	defw 0ffabh,0ff56h,0ff00h,0feabh,0fe56h,0fe00h,00000h,00000h	; 6f82
	defw 00000h,00000h,00000h,00000h,00000h,00000h,00000h,00000h	; 6f92
	defw 00000h,00000h,00055h,000aah,00100h,00155h,001aah,00200h	; 6fa2
	defw 001aah,00155h,00100h,000aah,0ffabh,0ff56h,0ff00h,0feabh	; 6fb2
	defw 0fe56h,0fe00h,0fe56h,0feabh,0ff00h,0ff56h,00055h,000aah	; 6fc2
	defw 00100h,00155h,001aah,00200h,0ffabh,0ff56h,0ff00h,0feabh	; 6fd2
	defw 0fe56h,0fe00h,00000h,00000h,00000h,00000h,00000h,00000h	; 6fe2
	defw 000aah,000aah,000aah,00155h,00155h,00155h,00200h,00200h	; 6ff2
	defw 00200h,0ff56h,0ff56h,0ff56h,0feabh,0feabh,0feabh,0fe00h	; 7002
	defw 0fe00h,0fe00h,00000h,00000h,00000h,00000h,00000h,00000h	; 7012
	defw 00000h,00000h,00000h,00000h,00000h,00000h,00000h,00000h	; 7022
	defw 00000h,000aah,00155h,00200h,00000h,0ff56h,0feabh,0fe00h	; 7032
	defw 00055h,000aah,00100h,00155h,001aah,00200h,0ffabh,0ff56h	; 7042
	defw 0ff00h,0feabh,0fe56h,0fe00h,00000h	; 7052

; ======================================================================
; CODIGO 0x705c..0x70ad  (81 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; =====  Puntos y marcador  =====
; ----------------------------------------------------------------------
suma_puntos:		; Suma a los puntos el premio L
	ld a,(0e013h)		;705c   ; estado; bit 7, ya se ha entrado
	cp 082h		;705f   ; en la muestra no hay puntos
	ret z			;7061
	ld h,000h		;7062
	ld c,l			;7064   ; tres bytes por premio
	ld b,h			;7065   ; por tres
	add hl,bc			;7066
	add hl,bc			;7067
	ld bc,070adh		;7068   ; premios
	add hl,bc			;706b
	ld de,0e010h		;706c   ; puntos, BCD
	ld b,003h		;706f   ; BCD, tres bytes
	or a			;7071
suma_puntos_1:		; Un byte
	ld a,(de)			;7072
	adc a,(hl)			;7073   ; mas el acarreo de antes
	daa			;7074   ; en decimal
	ld (de),a			;7075
	inc hl			;7076
	inc de			;7077
	djnz suma_puntos_1		;7078
	ld a,0ffh		;707a
	ld (0e016h),a		;707c   ; que se repinte
	ret nc			;707f   ; no ha pasado de 999.999
	ld hl,0e001h		;7080   ; marcas de la partida: 1 puntos al tope, 2 sin tiempo, 3 muestra, 5 se acabo, 6 jugando
	set 1,(hl)		;7083   ; bit 1: tope
	ld hl,0e00ah		;7085   ; mejor puntuacion, BCD
	ld c,099h		;7088   ; pues 999.999 en la mejor puntuacion
	ld (hl),c			;708a   ; 99 en los tres
	inc hl			;708b
	ld (hl),c			;708c
	inc hl			;708d
	ld (hl),c			;708e
	ret			;708f
mira_record:		; Si los puntos superan la mejor puntuacion, se la quedan
	ld hl,0e00ah		;7090   ; mejor puntuacion, BCD
	ld de,0e010h		;7093   ; puntos, BCD
	ld b,003h		;7096
	ld c,b			;7098
	or a			;7099
mira_record_1:		; Un byte
	ld a,(de)			;709a   ; resta sin guardar: solo interesa el acarreo
	sbc a,(hl)			;709b   ; la mejor, menos los puntos
	inc hl			;709c
	inc de			;709d
	djnz mira_record_1		;709e
	ret c			;70a0
	ld a,(0e001h)		;70a1   ; marcas de la partida: 1 puntos al tope, 2 sin tiempo, 3 muestra, 5 se acabo, 6 jugando
	bit 1,a		;70a4   ; pasados de 999.999 ya la tenia puesta
	ret nz			;70a6
	dec hl			;70a7
	dec de			;70a8
	ex de,hl			;70a9
	lddr		;70aa   ; copia los tres
	ret			;70ac

; ----------------------------------------------------------------------
; DATOS premios: Seis premios en BCD, byte bajo primero: 1, 2, 3, 4, 5 y 100;
;   el marcador lleva un 0 fijo detras
;   0x70ad..0x70bf  (18 bytes)
DATA_premios:
	defb 001h,000h,000h	; 70ad
	defb 002h,000h,000h	; 70b0
	defb 003h,000h,000h	; 70b3
	defb 004h,000h,000h	; 70b6
	defb 005h,000h,000h	; 70b9
	defb 000h,001h,000h	; 70bc

; ======================================================================
; CODIGO 0x70bf..0x7199  (218 bytes)
; ======================================================================


refresca_puntos:		; Corre en 0xEC45: repinta los puntos si han cambiado
	ld hl,0e016h		;70bf   ; hay que repintar los puntos
	ld a,(hl)			;70c2
	or a			;70c3
	ret z			;70c4
	ld (hl),000h		;70c5
pinta_puntos:		; Corre en 0xEC4D
	ld hl,0e012h		;70c7   ; puntos, el byte alto
	ld de,07806h		;70ca   ; fila 0, columna 6
pinta_bcd:		; Corre en 0xEC53: tres bytes BCD desde HL hacia abajo, sin ceros a la izquierda
	ld c,003h		;70cd
	call 0ec00h		;70cf   ; pon_direccion (42b7)
	set 7,e		;70d2   ; E, bit 7: aun no ha salido ninguna cifra
pinta_bcd_1:		; Un byte, dos cifras
	ld a,030h		;70d4   ; el nibble alto de A: 0x3, para hacer la cifra
	ld b,002h		;70d6
pinta_bcd_2:		; Una cifra
	rld		;70d8   ; la cifra de arriba, a A
	push af			;70da
	cp 030h		;70db   ; un cero de los de delante
	jr nz,pinta_bcd_3		;70dd
	bit 7,e		;70df
	jr z,pinta_bcd_4		;70e1
	ld a,021h		;70e3   ; en blanco
	jr pinta_bcd_4		;70e5
pinta_bcd_3:		; Ya han empezado las cifras
	res 7,e		;70e7
pinta_bcd_4:		; La escribe
	out (0beh),a		;70e9   ; el octeto, por el puerto de datos
	push af			;70eb   ; espera al VDP
	pop af			;70ec
	pop af			;70ed
	djnz pinta_bcd_2		;70ee
	rld		;70f0   ; deja el byte como estaba
	dec hl			;70f2
	dec c			;70f3
	jp nz,0ec5ah		;70f4   ; pinta_bcd_1 (70d4)
	ret			;70f7
pinta_velocidad:		; La velocidad, tres cifras, sacadas restando
	ld de,07827h		;70f8   ; fila 1, columna 7
	call 0ec00h		;70fb   ; pon_direccion (42b7)
	ld hl,(0e046h)		;70fe   ; velocidad en km/h
	ld de,00064h		;7101   ; centenas
	ld bc,(00007h)		;7104   ; el puerto del VDP que dice la BIOS
	ld b,0ffh		;7108   ; cuenta restas
	and a			;710a
pinta_velocidad_1:		; Resta cientos
	sbc hl,de		;710b
	inc b			;710d
	jr nc,pinta_velocidad_1		;710e
	call pinta_cifra		;7110
	ld de,00064h		;7113   ; devuelve la que sobra
	add hl,de			;7116
	ld e,00ah		;7117   ; decenas
	ld b,0ffh		;7119   ; cuenta restas
	ld a,l			;711b
pinta_velocidad_2:		; Resta dieces
	sub e			;711c
	inc b			;711d
	jr nc,pinta_velocidad_2		;711e
	push af			;7120
	call pinta_cifra		;7121
	pop af			;7124
	add a,00ah		;7125   ; y unidades
	ld b,a			;7127
pinta_cifra:		; B en caracter
	ld a,b			;7128
	add a,030h		;7129   ; el caracter de la cifra
	out (c),a		;712b
	ret			;712d
pinta_tiempo:		; Descuenta el tiempo y lo pinta en grande
	ld hl,0e04ch		;712e   ; segundos que quedan
	ld a,(0e013h)		;7131   ; estado; bit 7, ya se ha entrado
	cp 004h		;7134   ; en la meta solo se pinta
	jr z,pinta_tiempo_2		;7136
	dec hl			;7138
	ld a,(0e060h)		;7139   ; los semaforos no gastan tiempo
	or a			;713c
	ret nz			;713d
	dec (hl)			;713e   ; 60 cuadros por segundo
	ret nz			;713f
	ld (hl),03ch		;7140   ; 60
	inc hl			;7142
	dec (hl)			;7143
	jp p,pinta_tiempo_2		;7144   ; un segundo menos
	inc (hl)			;7147   ; no baja de cero
	ld hl,(0e046h)		;7148   ; sin tiempo, la partida sigue mientras ruede
	ld a,l			;714b   ; aun rueda?
	or h			;714c
	ld hl,0e001h		;714d   ; marcas de la partida: 1 puntos al tope, 2 sin tiempo, 3 muestra, 5 se acabo, 6 jugando
	jp nz,pinta_tiempo_1		;7150
	ld a,(0e220h)		;7153   ; la ficha del jugador
	cp 09eh		;7156   ; y la moto no se este estrellando
	ret nz			;7158
	set 5,(hl)		;7159   ; bit 5: se acabo
	ld a,005h		;715b   ; estado 5
	ld (0e013h),a		;715d   ; estado; bit 7, ya se ha entrado
	ret			;7160
pinta_tiempo_1:		; Bit 2: sin tiempo y rodando
	bit 2,(hl)		;7161   ; ya estaba?
	ret nz			;7163
	set 2,(hl)		;7164
	ret			;7166
pinta_tiempo_2:		; Decenas y unidades
	ld a,(hl)			;7167
	ld b,0ffh		;7168
	ld e,00ah		;716a   ; de diez en diez
pinta_tiempo_3:		; Resta dieces
	sub e			;716c
	inc b			;716d
	jr nc,pinta_tiempo_3		;716e
	ld de,0780eh		;7170   ; fila 0, columna 14
	call cifra_grande		;7173
	add a,00ah		;7176   ; lo que queda, las unidades
	ld b,a			;7178
	ld de,0780fh		;7179
cifra_grande:		; Una cifra de dos caracteres de alto
	push hl			;717c
	push af			;717d
	sla b		;717e   ; dos bytes por cifra
	ld h,000h		;7180
	ld l,b			;7182
	ld bc,07199h		;7183   ; cifras grandes: Arriba y abajo de cada cifra
	add hl,bc			;7186
	ld a,(hl)			;7187
	inc hl			;7188
	ld b,(hl)			;7189
	call 0ec07h		;718a   ; escribe_byte (42be)
	ld hl,00020h		;718d
	add hl,de			;7190   ; la fila de abajo
	ex de,hl			;7191
	ld a,b			;7192
	call 0ec07h		;7193   ; escribe_byte (42be)
	pop af			;7196
	pop hl			;7197
	ret			;7198

; ----------------------------------------------------------------------
; DATOS cifras_grandes: Arriba y abajo de cada cifra
;   0x7199..0x71ad  (20 bytes)
DATA_cifras_grandes:
	defb 072h,073h	; 7199
	defb 074h,075h	; 719b
	defb 076h,077h	; 719d
	defb 076h,078h	; 719f
	defb 079h,075h	; 71a1
	defb 07ah,078h	; 71a3
	defb 07ah,073h	; 71a5
	defb 07bh,075h	; 71a7
	defb 07ch,073h	; 71a9
	defb 07ch,078h	; 71ab

; ======================================================================
; CODIGO 0x71ad..0x71cd  (32 bytes)
; ======================================================================


pinta_marcha:		; El cambio, dos caracteres, solo si ha cambiado
	ld hl,0e04ah		;71ad   ; marcha pintada
	ld a,(0e22fh)		;71b0   ; marcha: 0 corta, 1 media, 2 larga
	cp (hl)			;71b3   ; ha cambiado?
	ret z			;71b4
	ld (hl),a			;71b5
	add a,a			;71b6   ; dos caracteres por marcha
	ld l,a			;71b7
	ld h,000h		;71b8
	ld de,071cdh		;71ba   ; dibujos marcha: Arriba y abajo: corta, media y larga
	add hl,de			;71bd
	ld de,07811h		;71be   ; fila 0, columna 17
	ld a,(hl)			;71c1
	call 0ec07h		;71c2   ; escribe_byte (42be)
	inc hl			;71c5
	ld de,07831h		;71c6   ; y debajo
	ld a,(hl)			;71c9
	jp 0ec07h		;71ca   ; escribe_byte (42be)

; ----------------------------------------------------------------------
; DATOS dibujos_marcha: Arriba y abajo: corta, media y larga
;   0x71cd..0x71d3  (6 bytes)
DATA_dibujos_marcha:
	defb 03ah,03bh	; 71cd
	defb 03ch,03dh	; 71cf
	defb 03eh,03fh	; 71d1

; ======================================================================
; CODIGO 0x71d3..0x7339  (358 bytes)
; ======================================================================


pinta_distancia:		; Los kilometros que faltan, con su punto
	ld de,0783ah		;71d3   ; fila 1, columna 26
	call 0ec00h		;71d6   ; pon_direccion (42b7)
	ld bc,(00007h)		;71d9   ; el puerto del VDP que dice la BIOS
	ld hl,0e05bh		;71dd   ; distancia que falta, la cifra entera
	ld a,(hl)			;71e0
	add a,030h		;71e1   ; el caracter de la cifra
	out (c),a		;71e3
	push af			;71e5   ; espera al VDP
	pop af			;71e6
	ld a,06fh		;71e7   ; el punto
	out (c),a		;71e9
	dec hl			;71eb
	ld e,000h		;71ec
	ld c,001h		;71ee   ; un byte, dos cifras
	jp 0ec5ah		;71f0   ; pinta_bcd_1 (70d4)
descuenta_distancia:		; Cada 512 de avance, una centesima menos y unos puntos mas
	ld hl,(0e05ah)		;71f3   ; distancia que falta, en centesimas y BCD
	ld a,l			;71f6
	or h			;71f7
	ret z			;71f8   ; ya no falta nada
	ld hl,(0e02bh)		;71f9   ; lo que avanza la carretera: velocidad por cuatro
	ld bc,(0e05ch)		;71fc   ; avance que aun no se ha descontado
	add hl,bc			;7200
	ld (0e05ch),hl		;7201   ; avance que aun no se ha descontado
	ld a,h			;7204
	sub 002h		;7205   ; a restar de 512 en 512, cuatro como mucho
	ret c			;7207
	ld hl,0e05dh		;7208   ; avance que aun no se ha descontado, de 256 en 256
	ld b,001h		;720b
	ld (hl),a			;720d
	sub 002h		;720e   ; menos 512
	jr c,descuenta_1		;7210
	inc b			;7212
	ld (hl),a			;7213
	sub 002h		;7214   ; otros 512
	jr c,descuenta_1		;7216
	inc b			;7218
	ld (hl),a			;7219
	sub 002h		;721a   ; y otros
	jr c,descuenta_1		;721c
	inc b			;721e
	ld (hl),a			;721f
descuenta_1:		; Resta B centesimas en BCD
	or a			;7220
	ld hl,0e05ah		;7221   ; distancia que falta, en centesimas y BCD
	ld a,(hl)			;7224
	sbc a,b			;7225   ; BCD
	daa			;7226   ; en decimal
	ld (hl),a			;7227
	inc hl			;7228
	ld a,(hl)			;7229
	sbc a,000h		;722a
	daa			;722c   ; en decimal
	ld (hl),a			;722d
	jr nc,premio_velocidad		;722e
	ld hl,00000h		;7230   ; no baja de cero
	ld (0e05ah),hl		;7233   ; distancia que falta, en centesimas y BCD
premio_velocidad:		; Los puntos, segun la velocidad
	ld hl,(0e046h)		;7236   ; velocidad en km/h
	ld a,h			;7239   ; el byte alto
	or a			;723a   ; mas de 255 km/h?
	ld a,l			;723b   ; menos de 256
	ld l,004h		;723c   ; premio 4: 5 puntos
	jr z,premio_velocidad_1		;723e
	cp 02ch		;7240   ; desde 300 km/h
	jp nc,suma_puntos		;7242
	dec l			;7245
	cp 015h		;7246   ; premio 3: 4 puntos, desde 277
	jp nc,suma_puntos		;7248
	dec l			;724b   ; premio 2: 3 puntos, desde 256
	jp suma_puntos		;724c
premio_velocidad_1:		; Mas despacio
	ld l,001h		;724f
	cp 096h		;7251   ; premio 1: 2 puntos, desde 150
	jp nc,suma_puntos		;7253
	dec l			;7256   ; premio 0: 1 punto, si se mueve
	or a			;7257
	jp nz,suma_puntos		;7258
	ret			;725b

; ----------------------------------------------------------------------
; =====  Los semaforos de la salida  =====
; ----------------------------------------------------------------------
pon_semaforos:		; Dibuja los dos semaforos en el mapa de bits de la carretera y prepara la salida
	ld hl,07348h		;725c   ; dibujo semaforo: Cinco filas de 24 octetos
	ld de,05018h		;725f   ; dibujos del tercio 3, caracter 03
	ld bc,01805h		;7262   ; cinco filas de tres caracteres
	call pinta_tira		;7265
	ld de,07018h		;7268   ; colores del tercio 3, caracter 03
	ld bc,01805h		;726b
	call pinta_tira		;726e
	ld hl,07348h		;7271   ; dibujo semaforo: Cinco filas de 24 octetos
	ld de,050d0h		;7274   ; dibujos del tercio 3, caracter 1A
	ld bc,01805h		;7277
	call pinta_tira		;727a
	ld de,070d0h		;727d   ; colores del tercio 3, caracter 1A
	ld bc,01805h		;7280
	call pinta_tira		;7283
	ld a,004h		;7286   ; cuatro pasos
	ld (0e060h),a		;7288   ; pasos que le quedan al semaforo
	ld a,0aeh		;728b   ; 174 cuadros hasta el primero
	ld (0e061h),a		;728d   ; cuadros hasta el paso siguiente
	ld a,005h		;7290   ; el letrero de la etapa 1
	ld (0e067h),a		;7292   ; letrero que hay que pintar
	call prepara_voces		;7295   ; las voces de la musica
	ld a,081h		;7298   ; la musica de la partida
	ld (0e300h),a		;729a   ; melodia que se pide; 81, el sonido de la partida
	ld hl,08e66h		;729d
	ld (0e301h),hl		;72a0   ; rutina del efecto que empieza
	ret			;72a3
mira_semaforos:		; La cuenta de la salida
	ld hl,0e060h		;72a4   ; pasos que le quedan al semaforo
	ld a,(hl)			;72a7
	or a			;72a8
	ret z			;72a9
	inc hl			;72aa
	dec (hl)			;72ab   ; un cuadro menos
	ret nz			;72ac
	ld (hl),033h		;72ad   ; 51 cuadros entre luz y luz
	dec hl			;72af
	dec (hl)			;72b0   ; un paso menos
	jp z,quita_semaforos		;72b1   ; se quitan
	ld l,(hl)			;72b4
	ld h,000h		;72b5   ; cinco bytes por paso
	ld e,l			;72b7
	ld d,h			;72b8
	add hl,hl			;72b9   ; por cuatro
	add hl,hl			;72ba
	add hl,de			;72bb   ; por cinco
	ld de,borra_tira_2		;72bc
	add hl,de			;72bf
	ld c,(hl)			;72c0
	inc hl			;72c1
	ld e,(hl)			;72c2   ; DE = la palabra a la que apunta HL
	inc hl			;72c3
	ld d,(hl)			;72c4
	inc hl			;72c5
	ld a,(hl)			;72c6   ; el puntero, byte bajo
	inc hl			;72c7
	ld h,(hl)			;72c8   ; y alto
	ld l,a			;72c9
	ld b,008h		;72ca   ; el primero de los dos semaforos
	push hl			;72cc
	push de			;72cd
	push bc			;72ce
	call pinta_tira		;72cf
	pop bc			;72d2
	pop de			;72d3
	ld hl,000b8h		;72d4   ; el otro, 23 caracteres a la derecha
	add hl,de			;72d7
	ex de,hl			;72d8
	pop hl			;72d9
pinta_tira:		; C filas de B octetos; de una a otra hay 256
	push bc			;72da
	call 0ec00h		;72db   ; pon_direccion (42b7)
	ld a,(00007h)		;72de   ; el puerto del VDP que dice la BIOS
	ld c,a			;72e1
pinta_tira_1:		; Un octeto
	ld a,(hl)			;72e2
	out (c),a		;72e3
	push af			;72e5   ; espera al VDP
	pop af			;72e6
	inc hl			;72e7
	djnz pinta_tira_1		;72e8
	ex de,hl			;72ea
	ld bc,00100h		;72eb   ; la fila de caracteres de abajo
	add hl,bc			;72ee
	ex de,hl			;72ef
	pop bc			;72f0
	dec c			;72f1
	jr nz,pinta_tira		;72f2
	ret			;72f4
quita_semaforos:		; Fuera: ya se corre
	ld a,00ah		;72f5   ; borra el letrero
	ld (0e067h),a		;72f7   ; letrero que hay que pintar
	ld l,000h		;72fa
	ld de,05018h		;72fc   ; a cero los dibujos
	ld bc,01805h		;72ff
	call borra_tira		;7302
	ld de,050d0h		;7305   ; dibujos del tercio 3, caracter 1A
	ld bc,01805h		;7308
	call borra_tira		;730b
	ld l,00ch		;730e   ; y del color de la tierra
	ld de,07018h		;7310   ; colores del tercio 3, caracter 03
	ld bc,01805h		;7313
	call borra_tira		;7316
	ld de,070d0h		;7319   ; colores del tercio 3, caracter 1A
	ld bc,01805h		;731c   ; 6149 bytes
borra_tira:		; C filas de B octetos con L
	push bc			;731f
	call 0ec00h		;7320   ; pon_direccion (42b7)
	ld a,(00007h)		;7323   ; el puerto del VDP que dice la BIOS
	ld c,a			;7326
	ld a,l			;7327
borra_tira_1:		; Un octeto
	out (c),a		;7328
	push af			;732a   ; espera al VDP
	pop af			;732b
	djnz borra_tira_1		;732c
	ex de,hl			;732e
	ld bc,00100h		;732f   ; la fila de caracteres de abajo
	add hl,bc			;7332
	ex de,hl			;7333
borra_tira_2:		; Otra fila
	pop bc			;7334
	dec c			;7335
	jr nz,borra_tira		;7336
	ret			;7338

; ----------------------------------------------------------------------
; DATOS pasos_semaforo: Tres pasos de cinco bytes: filas, a que sitio de la
;   VRAM y que colores; se usan del ultimo al primero
;   0x7339..0x7348  (15 bytes)
DATA_pasos_semaforo:
	defb 002h	; 7339
	defw 07220h,07448h	; 733a  -> descuenta_1 0x7448
	defw 02002h,03871h	; 733e
	defw 00174h,07120h	; 7342
	defw 07440h	; 7346

; ----------------------------------------------------------------------
; DATOS dibujo_semaforo: Cinco filas de 24 octetos
;   0x7348..0x73c0  (120 bytes)
DATA_dibujo_semaforo:
	defb 000h,000h,001h,003h,003h,003h,003h,003h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,03ch,07eh,000h,000h,080h,0c0h,0c0h,0c0h,0c0h,0c0h	; 7348  ..............<~........
	defb 003h,003h,003h,003h,003h,003h,003h,003h,0c3h,08dh,08dh,08dh,0c3h,0ffh,03ch,07eh,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h	; 7360  ..............<~........
	defb 003h,003h,003h,003h,003h,003h,003h,003h,0c3h,08dh,08dh,08dh,0c3h,0ffh,03ch,07eh,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h	; 7378  ..............<~........
	defb 003h,003h,003h,003h,003h,003h,003h,003h,0c3h,08dh,08dh,08dh,0c3h,0ffh,03ch,07eh,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h	; 7390  ..............<~........
	defb 001h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,03ch,03ch,03ch,03ch,03ch,03ch,080h,000h,000h,000h,000h,000h,000h,000h	; 73a8  ..........<<<<<<........

; ----------------------------------------------------------------------
; DATOS colores_semaforo: Cinco filas de 24 colores con el semaforo apagado y
;   cuatro de ocho para lo que cambia: apagada, roja, apagada y azul
;   0x73c0..0x7458  (152 bytes)
DATA_colores_semaforo:
	defb 00ch,00ch,01ch,01ch,01ch,01ch,01ch,01ch,000h,011h,0ffh,011h,0eeh,0eeh,0feh,0feh,00ch,00ch,01ch,01ch,01ch,01ch,01ch,01ch	; 73c0  ........................
	defb 01ch,01ch,01ch,01ch,01ch,01ch,01ch,01ch,0f1h,0e1h,0e1h,0e1h,0e1h,0eeh,0feh,0feh,01ch,01ch,01ch,01ch,01ch,01ch,01ch,01ch	; 73d8  ........................
	defb 01ch,01ch,01ch,01ch,01ch,01ch,01ch,01ch,0f1h,0e1h,0e1h,0e1h,0e1h,0eeh,0feh,0feh,01ch,01ch,01ch,01ch,01ch,01ch,01ch,01ch	; 73f0  ........................
	defb 01ch,01ch,01ch,01ch,01ch,01ch,01ch,01ch,0f1h,0e1h,0e1h,0e1h,0e1h,0eeh,0eeh,011h,01ch,01ch,01ch,01ch,01ch,01ch,01ch,01ch	; 7408  ........................
	defb 01ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,0ffh,011h,0e0h,010h,0e0h,0e0h,0f0h,010h,01ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch	; 7420  ........................
	defb 0f1h,0e1h,0e1h,0e1h,0e1h,0eeh,0feh,0feh,0f8h,0e8h,0e8h,0e8h,0e8h,0eeh,0feh,0feh,0f1h,0e1h,0e1h,0e1h,0e1h,0eeh,0feh,0feh	; 7438  ........................
	defb 0f5h,0e5h,0e5h,0e5h,0e5h,0eeh,0eeh,011h	; 7450  ........

; ======================================================================
; CODIGO 0x7458..0x74cd  (117 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; =====  El horizonte se corre en las curvas  =====
; ----------------------------------------------------------------------
corre_nubes:		; Las tres filas del cielo, de lado segun la curva
	ld a,(0e015h)		;7458   ; etapa, de 1 a 5
	cp 004h		;745b   ; en la etapa 4 es de noche: no hay nubes
	ret z			;745d
	ld hl,(0e046h)		;745e   ; velocidad en km/h
	ld a,l			;7461
	or h			;7462
	ld a,001h		;7463   ; parada, un paso
	jr z,corre_nubes_1		;7465
	ld a,(0e037h)		;7467   ; curvatura
	add a,001h		;746a
	bit 7,a		;746c   ; con signo en el bit 7
	jr z,corre_nubes_1		;746e
	neg		;7470
	or 080h		;7472
corre_nubes_1:		; Por ocho
	sla a		;7474
	ld l,a			;7476
	ld h,000h		;7477
	ex af,af'			;7479
	add hl,hl			;747a   ; por cuatro
	add hl,hl			;747b
	ex af,af'			;747c
	jr nc,corre_nubes_2		;747d   ; negativo: 0x4000 menos eso
	xor a			;747f
	ld e,a			;7480
	ld d,040h		;7481
	ex de,hl			;7483
	sbc hl,de		;7484
corre_nubes_2:		; La posicion nueva, de 0 a 63 caracteres
	ld de,(0e058h)		;7486   ; posicion de las nubes
	add hl,de			;748a
	ld a,h			;748b
	sub 040h		;748c
	jr c,corre_nubes_3		;748e
	ld h,a			;7490
corre_nubes_3:		; Desde esa columna, tres filas de 32
	ld (0e058h),hl		;7491   ; posicion de las nubes
	ld c,h			;7494
	ld b,000h		;7495   ; BC = el indice
	ld hl,074cdh		;7497   ; nubes: Tres filas de 64 caracteres
	add hl,bc			;749a
	ld de,07860h		;749b
	ld b,003h		;749e
pinta_horizonte:		; B filas de 32 caracteres de un dibujo de 64 que da la vuelta
	push bc			;74a0
	push hl			;74a1
	push de			;74a2
	call 0e800h		;74a3   ; fila_horizonte (74b5) | la que corre copiada en 0xE800
	pop hl			;74a6
	ld de,00020h		;74a7
	add hl,de			;74aa
	ex de,hl			;74ab
	pop bc			;74ac
	ld hl,00040h		;74ad   ; en el dibujo cada fila son 64
	add hl,bc			;74b0
	pop bc			;74b1
	djnz pinta_horizonte		;74b2
	ret			;74b4
fila_horizonte:		; Corre en 0xE800: una fila, dando la vuelta en la columna 64
	ld b,020h		;74b5   ; 32 caracteres
	call 0ec00h		;74b7   ; pon_direccion (42b7)
	ld de,00040h		;74ba
fila_horizonte_1:		; Un caracter
	ld a,(hl)			;74bd
	out (0beh),a		;74be   ; el octeto, por el puerto de datos
	inc hl			;74c0
	dec b			;74c1
	ret z			;74c2
	inc c			;74c3
	ld a,c			;74c4
	cp e			;74c5   ; ha llegado a la 64?
	jr c,fila_horizonte_1		;74c6
	sbc hl,de		;74c8   ; vuelve al principio de la fila
	ld c,d			;74ca
	jr fila_horizonte_1		;74cb

; ----------------------------------------------------------------------
; DATOS nubes: Tres filas de 64 caracteres
;   0x74cd..0x758d  (192 bytes)
DATA_nubes:
	defb 021h,021h,021h,021h,021h,021h,021h,021h,021h,021h,021h,021h,021h,021h,021h,021h	; 74cd  !!!!!!!!!!!!!!!!
	defb 021h,021h,021h,022h,023h,024h,025h,026h,021h,021h,021h,021h,021h,021h,021h,021h	; 74dd  !!!"#$%&!!!!!!!!
	defb 021h,021h,021h,021h,021h,021h,021h,021h,021h,021h,021h,021h,021h,021h,021h,021h	; 74ed  !!!!!!!!!!!!!!!!
	defb 021h,021h,021h,022h,023h,024h,025h,026h,021h,021h,021h,021h,021h,021h,021h,021h	; 74fd  !!!"#$%&!!!!!!!!
	defb 021h,021h,021h,021h,021h,021h,021h,021h,022h,023h,024h,025h,026h,021h,021h,021h	; 750d  !!!!!!!!"#$%&!!!
	defb 021h,021h,021h,027h,028h,029h,02ah,02bh,021h,021h,022h,023h,024h,025h,026h,021h	; 751d  !!!'()*+!!"#$%&!
	defb 021h,021h,021h,021h,021h,021h,021h,021h,022h,023h,024h,025h,026h,021h,021h,021h	; 752d  !!!!!!!!"#$%&!!!
	defb 021h,021h,021h,027h,028h,029h,02ah,02bh,021h,021h,022h,023h,024h,025h,026h,021h	; 753d  !!!'()*+!!"#$%&!
	defb 021h,021h,021h,021h,021h,021h,021h,021h,027h,028h,029h,02ah,02bh,021h,021h,021h	; 754d  !!!!!!!!'()*+!!!
	defb 021h,021h,021h,021h,021h,021h,021h,021h,021h,021h,027h,028h,029h,02ah,02bh,021h	; 755d  !!!!!!!!!!'()*+!
	defb 021h,021h,021h,021h,021h,021h,021h,021h,027h,028h,029h,02ah,02bh,021h,021h,021h	; 756d  !!!!!!!!'()*+!!!
	defb 021h,021h,021h,021h,021h,021h,021h,021h,021h,021h,027h,028h,029h,02ah,02bh,021h	; 757d  !!!!!!!!!!'()*+!

; ======================================================================
; CODIGO 0x758d..0x7754  (455 bytes)
; ======================================================================


corre_fondo:		; El fondo de la etapa, tres filas, tambien de lado
	ld a,(0e031h)		;758d   ; clase del tramo
	sub 074h		;7590
	jr nz,corre_fondo_1		;7592   ; en el control empieza el cambio de fondo
	ld (0e055h),a		;7594   ; cambio de fondo en marcha
	ld (0e053h),a		;7597   ; cambio de fondo: el viejo ya ha salido
	ld (0e056h),a		;759a   ; cambio de fondo: ya ha pasado el primer cartel
	ld (0e050h),a		;759d   ; columna del fondo
	ld (0e052h),a		;75a0   ; cambio de fondo: el nuevo ya entra
corre_fondo_1:		; Solo si hay movimiento
	ld a,(0e053h)		;75a3   ; cambio de fondo: el viejo ya ha salido
	or a			;75a6
	ret nz			;75a7   ; el fondo viejo ya ha salido y falta el nuevo
	ld a,(0e031h)		;75a8   ; clase del tramo
	dec a			;75ab
	ret z			;75ac   ; en la recta de salida no
	ld hl,(0e046h)		;75ad   ; velocidad en km/h
	ld a,l			;75b0
	or h			;75b1
	ret z			;75b2   ; parada tampoco
	ld a,(0e037h)		;75b3   ; curvatura, byte alto: a cuanto se corre el horizonte
	or a			;75b6
	ret z			;75b7   ; ni en recta
	bit 7,a		;75b8
	jr z,corre_fondo_2		;75ba
	neg		;75bc
	or 080h		;75be
corre_fondo_2:		; Mas de 150 km/h, un poco mas
	ld c,a			;75c0
	ld hl,0e046h		;75c1   ; velocidad en km/h
	ld b,(hl)			;75c4
	inc hl			;75c5
	ld a,(hl)			;75c6
	rrca			;75c7
	ld a,b			;75c8
	rra			;75c9   ; media velocidad
	cp 04bh		;75ca   ; media velocidad por debajo de 75
	ld a,c			;75cc
	jr nc,corre_fondo_3		;75cd
	dec a			;75cf   ; un poco menos
corre_fondo_3:		; Por dieciseis
	ld (0e051h),a		;75d0   ; cuanto se corre el fondo
	sla a		;75d3
	ld l,a			;75d5
	ex af,af'			;75d6
	ld h,000h		;75d7
	add hl,hl			;75d9   ; por ocho
	add hl,hl			;75da   ; por ocho
	add hl,hl			;75db
	add hl,hl			;75dc
	ex af,af'			;75dd
	jp nc,corre_fondo_4		;75de
	xor a			;75e1
	ld e,a			;75e2
	ld d,040h		;75e3
	ex de,hl			;75e5
	sbc hl,de		;75e6
corre_fondo_4:		; La posicion nueva
	ld de,(0e04fh)		;75e8   ; posicion del fondo
	add hl,de			;75ec
	ld a,h			;75ed
	sub 040h		;75ee
	jr c,corre_fondo_5		;75f0
	ld h,a			;75f2
corre_fondo_5:		; El dibujo de la etapa
	ld (0e04fh),hl		;75f3   ; posicion del fondo
	ld c,h			;75f6
	ld b,000h		;75f7   ; BC = el indice
	ld hl,(0e070h)		;75f9   ; el dibujo del horizonte
	add hl,bc			;75fc
	ld de,07960h		;75fd   ; fila 11, columna 0
	ld b,003h		;7600
	ld a,(0e055h)		;7602   ; cambio de fondo en marcha
	or a			;7605
	jr z,pinta_fondo		;7606   ; en pleno cambio de fondo
	ld a,(0e031h)		;7608   ; clase del tramo
	cp 068h		;760b   ; clases 68 a 73
	jr c,corre_fondo_6		;760d   ; en los tramos con cartel
	ld a,001h		;760f
	ld (0e056h),a		;7611   ; cambio de fondo: ya ha pasado el primer cartel
corre_fondo_6:		; Entra por la derecha o por la izquierda
	ld a,(0e056h)		;7614   ; cambio de fondo: ya ha pasado el primer cartel
	or a			;7617
	jp z,pinta_horizonte		;7618
	ld a,(0e051h)		;761b   ; cuanto se corre el fondo
	rlca			;761e
	ld a,(0e050h)		;761f   ; columna del fondo
	jr c,corre_fondo_7		;7622
	cp 020h		;7624
	jr nc,corre_fondo_9		;7626
	jr corre_fondo_8		;7628
corre_fondo_7:		; El otro lado
	cp 020h		;762a
	jr c,corre_fondo_9		;762c
corre_fondo_8:		; Empieza a entrar
	cp 000h		;762e   ; en la primera columna aun no
	jr z,corre_fondo_9		;7630
	ld a,001h		;7632
	ld (0e052h),a		;7634   ; cambio de fondo: el nuevo ya entra
	jr pinta_fondo		;7637
corre_fondo_9:		; Aun no: el dibujo entero
	ld a,(0e052h)		;7639   ; cambio de fondo: el nuevo ya entra
	or a			;763c
	jp z,pinta_horizonte		;763d
pinta_fondo:		; Como 0x74A0, con la rutina que deja en blanco lo que aun no ha entrado
	push bc			;7640
	push hl			;7641
	push de			;7642
	call 0e818h		;7643   ; fila_fondo (7655) | la que corre copiada en 0xE818
	pop hl			;7646
	ld de,00020h		;7647
	add hl,de			;764a
	ex de,hl			;764b
	pop bc			;764c
	ld hl,00040h		;764d
	add hl,bc			;7650
	pop bc			;7651
	djnz pinta_fondo		;7652
	ret			;7654
fila_fondo:		; Corre en 0xE818: una fila del fondo, sin dar la vuelta mientras cambia
	ld b,020h		;7655
	call 0ec00h		;7657   ; pon_direccion (42b7)
	ld a,(0e055h)		;765a   ; cambio de fondo en marcha
	or a			;765d
	ld a,(0e051h)		;765e   ; cuanto se corre el fondo
	jr nz,fila_fondo_1		;7661
	rlca			;7663
	jr nc,fila_fondo_9		;7664
	jr fila_fondo_2		;7666
fila_fondo_1:		; El sentido
	rlca			;7668
	jr c,fila_fondo_9		;7669
fila_fondo_2:		; Hacia la derecha
	ld a,(0e050h)		;766b   ; columna del fondo
	or a			;766e
	jr z,fila_fondo_8		;766f
fila_fondo_3:		; Un caracter del dibujo
	ld a,(hl)			;7671
fila_fondo_4:		; Lo escribe
	out (0beh),a		;7672   ; el octeto, por el puerto de datos
	inc hl			;7674
	dec b			;7675
	ret z			;7676
	inc c			;7677
	ld a,(0e050h)		;7678   ; columna del fondo
	cp 019h		;767b   ; 25
	jr nz,fila_fondo_5		;767d
	ld a,001h		;767f
	ld (0e055h),a		;7681   ; cambio de fondo en marcha
fila_fondo_5:		; Pasada la columna 64 no hay nada
	ld a,c			;7684
	cp 040h		;7685   ; la columna 64
	jr c,fila_fondo_3		;7687
	ld a,(0e050h)		;7689   ; columna del fondo
	or a			;768c
	jr nz,fila_fondo_6		;768d
	ld a,001h		;768f
	ld (0e053h),a		;7691   ; cambio de fondo: el viejo ya ha salido
fila_fondo_6:		; Marcas del cambio
	ld a,(0e055h)		;7694   ; cambio de fondo en marcha
	or a			;7697
	jr nz,fila_fondo_7		;7698
	ld (0e053h),a		;769a   ; cambio de fondo: el viejo ya ha salido
fila_fondo_7:		; El blanco es el caracter 0, y de noche el 61
	ld a,(0e015h)		;769d   ; etapa, de 1 a 5
	cp 004h		;76a0
	ld a,000h		;76a2
	jr nz,fila_fondo_4		;76a4
	ld a,061h		;76a6
	jr fila_fondo_4		;76a8
fila_fondo_8:		; Todo en blanco
	ld c,040h		;76aa
	jr fila_fondo_7		;76ac
fila_fondo_9:		; Hacia la izquierda
	ld a,(0e050h)		;76ae   ; columna del fondo
	cp 021h		;76b1   ; 33
	jr nz,fila_fondo_10		;76b3
	ld a,001h		;76b5
	ld (0e055h),a		;76b7   ; cambio de fondo en marcha
fila_fondo_10:		; Lo que falta por entrar, en blanco
	ld de,00040h		;76ba
	ld a,c			;76bd
	cp 020h		;76be
	jr nc,fila_fondo_13		;76c0
	sub b			;76c2   ; lo que falta hasta la columna 32
	neg		;76c3
	ld d,a			;76c5
	sub b			;76c6
	neg		;76c7
	ld b,a			;76c9
	ld a,(0e015h)		;76ca   ; etapa, de 1 a 5
	cp 004h		;76cd
	ld a,000h		;76cf
	jr nz,fila_fondo_11		;76d1
	ld a,061h		;76d3
fila_fondo_11:		; Un blanco
	out (0beh),a		;76d5   ; el octeto, por el puerto de datos
	inc hl			;76d7
	inc c			;76d8
	dec d			;76d9
	jr nz,fila_fondo_11		;76da
	ld a,b			;76dc
	or a			;76dd
	jr nz,fila_fondo_12		;76de
	inc a			;76e0
	ld (0e053h),a		;76e1   ; cambio de fondo: el viejo ya ha salido
	ld a,(0e055h)		;76e4   ; cambio de fondo en marcha
	or a			;76e7
	ret nz			;76e8
	ld (0e053h),a		;76e9   ; cambio de fondo: el viejo ya ha salido
	ret			;76ec
fila_fondo_12:		; Y luego el dibujo
	ld a,c			;76ed
fila_fondo_13:		; La vuelta en la columna 64
	cp e			;76ee
	jr c,fila_fondo_14		;76ef
	xor a			;76f1
	sbc hl,de		;76f2   ; vuelve al principio de la fila
	ld c,a			;76f4
fila_fondo_14:		; Un caracter
	ld a,(hl)			;76f5
	out (0beh),a		;76f6   ; el octeto, por el puerto de datos
	inc hl			;76f8
	inc c			;76f9
	djnz fila_fondo_12		;76fa
	ret			;76fc

; ----------------------------------------------------------------------
; =====  Las motos rivales  =====
; ----------------------------------------------------------------------
rival_1:		; Tipo 1: sale del horizonte y va pegada al borde izquierdo
	bit 7,(ix+000h)		;76fd   ; ya estaba en marcha?
	jr nz,rival_1_cuadro		;7701
	set 7,(ix+000h)		;7703   ; tipo; bit 7, en uso
	call junto_izquierdo		;7707
	ld (ix+00bh),060h		;770a   ; nace en la linea 96, el horizonte
	ld (ix+009h),a		;770e   ; columna
	ld (ix+004h),000h		;7711   ; postura
	ld hl,07754h		;7715   ; figuras rival lejos
	jp estrena_figura		;7718
rival_1_cuadro:		; Un cuadro
	call choca_rival		;771b
	call ruido_al_cruzarse		;771e
	call paso_de_frente		;7721
	ld hl,0e250h		;7724   ; el bit 7 del primero: el jugador va mas deprisa
	bit 7,(hl)		;7727
	ld a,002h		;7729   ; bit 1: hacia el jugador
	jr nz,L_772F		;772b
	ld a,001h		;772d   ; bit 0: hacia el horizonte
L_772F:
	ld (0e021h),a		;772f   ; hacia donde se mueve la ficha: 0 arriba, 1 abajo, 2 izquierda, 3 derecha
	call pon_tamano		;7732
	call mueve_y		;7735
	ld a,(ix+00bh)		;7738   ; linea
	cp 0b0h		;773b   ; desde la linea 176 va por otra tabla
	jp nc,cerca_izquierda		;773d
	sub 060h		;7740   ; la linea, contada desde el horizonte
	ld c,a			;7742
	ld b,000h		;7743   ; BC = el indice
	ld hl,0e180h		;7745   ; donde esta el borde izquierdo en esa linea
	add hl,bc			;7748
	ld a,(hl)			;7749
	call separa_junto		;774a
	add a,(hl)			;774d
	ld (ix+009h),a		;774e   ; columna
	jp pon_columnas		;7751

; ----------------------------------------------------------------------
; DATOS figuras_rival_lejos: La moto rival vista de lejos, en cuatro tamanos:
;   sprites, un paso, y por postura sus Y, sus X y sus dibujos
;   0x7754..0x77d4  (128 bytes)
DATA_figuras_rival_lejos:
	defb 002h,001h	; 7754
	defb 0fdh,000h,000h,000h,000h,002h,000h,001h	; 7756  ........
	defb 0fdh,000h,0feh,000h,000h,002h,000h,001h	; 775e  ........
	defb 0fdh,000h,002h,000h,000h,002h,000h,001h	; 7766  ........
	defb 002h,001h	; 776e
	defb 0fch,000h,005h,004h,038h,002h,080h,001h	; 7770  ....8...
	defb 0feh,000h,001h,001h,03ch,002h,084h,001h	; 7778  ....<...
	defb 0feh,000h,007h,007h,040h,002h,088h,001h	; 7780  ....@...
	defb 002h,001h	; 7788
	defb 000h,000h,004h,004h,02ch,002h,074h,001h	; 778a  ....,.t.
	defb 000h,000h,0feh,0fdh,030h,002h,078h,001h	; 7792  ....0.x.
	defb 000h,000h,00ah,007h,034h,002h,07ch,001h	; 779a  ....4.|.
	defb 004h,001h	; 77a2
	defb 0ech,0fch,0f0h,000h,003h,003h,003h,003h,01ch,002h,020h,002h,064h,001h,068h,001h	; 77a4  .......... .d.h.
	defb 0feh,000h,0feh,000h,0fch,0fbh,0fch,0fbh,024h,002h,06ch,001h,024h,002h,06ch,001h	; 77b4  ........$.l.$.l.
	defb 0feh,000h,0feh,000h,00ah,007h,00ah,007h,028h,002h,070h,001h,028h,002h,070h,001h	; 77c4  ........(.p.(.p.

; ----------------------------------------------------------------------
; DATOS figura_rival_cerca: Y de cerca, cinco sprites
;   0x77d4..0x7812  (62 bytes)
DATA_figura_rival_cerca:
	defb 005h,001h	; 77d4
	defb 0f0h,000h,0f0h,000h,0f0h,001h,001h,001h,001h,001h,004h,002h,008h,002h,044h,001h,048h,001h,004h,002h	; 77d6  ..............D.H...
	defb 0f1h,001h,0f1h,001h,008h,0f5h,0f5h,0f5h,0f6h,000h,00ch,002h,010h,002h,04ch,001h,050h,001h,054h,001h	; 77ea  ..............L.P.T.
	defb 0f1h,001h,0f1h,001h,008h,00dh,00bh,00dh,00bh,000h,014h,002h,018h,002h,058h,001h,05ch,001h,060h,001h	; 77fe  ..............X.\.`.

; ======================================================================
; CODIGO 0x7812..0x7bd3  (961 bytes)
; ======================================================================


rival_2:		; Tipo 2: sale del horizonte y va pegada al borde derecho
	bit 7,(ix+000h)		;7812   ; ya estaba en marcha?
	jr nz,rival_2_cuadro		;7816
	set 7,(ix+000h)		;7818   ; tipo; bit 7, en uso
	ld (ix+00bh),060h		;781c   ; nace en la linea 96, el horizonte
	call junto_derecho		;7820
	ld (ix+009h),a		;7823   ; columna
	ld (ix+004h),000h		;7826   ; postura
	ld hl,07754h		;782a   ; figuras rival lejos
	jp estrena_figura		;782d
rival_2_cuadro:		; Un cuadro
	call choca_rival		;7830
	call ruido_al_cruzarse		;7833
	call paso_de_frente		;7836
	ld hl,0e250h		;7839   ; el bit 7 del primero: el jugador va mas deprisa
	bit 7,(hl)		;783c
	ld a,002h		;783e   ; bit 1: hacia el jugador
	jr nz,rival_2_mueve		;7840
	ld a,(ix+00bh)		;7842   ; lo lee y no lo usa
	ld a,001h		;7845   ; bit 0: hacia el horizonte
rival_2_mueve:		; Alejarse o acercarse
	ld (0e021h),a		;7847   ; hacia donde se mueve la ficha: 0 arriba, 1 abajo, 2 izquierda, 3 derecha
	call pon_tamano		;784a
	call mueve_y		;784d
	ld a,(ix+00bh)		;7850   ; linea
	cp 0b0h		;7853   ; desde la linea 176 va por otra tabla
	jp nc,cerca_derecha		;7855
	sub 060h		;7858   ; la linea, contada desde el horizonte
	ld c,a			;785a
	ld b,000h		;785b   ; BC = el indice
	ld hl,0e1d0h		;785d   ; donde esta el borde derecho en esa linea
	add hl,bc			;7860
	ld a,(hl)			;7861
	call separa_derecha		;7862
	sub (hl)			;7865
	ld (ix+009h),a		;7866   ; columna
	jp pon_columnas		;7869
rival_3:		; Tipo 3: sale del horizonte junto al borde izquierdo y se cruza a la derecha
	bit 7,(ix+000h)		;786c   ; ya estaba en marcha?
	jr nz,rival_3_cuadro		;7870
	set 7,(ix+000h)		;7872   ; tipo; bit 7, en uso
	ld (ix+00bh),060h		;7876   ; nace en la linea 96, el horizonte
	call junto_izquierdo		;787a
	ld (ix+009h),a		;787d   ; columna
	ld (ix+004h),000h		;7880   ; postura
	ld hl,07754h		;7884   ; figuras rival lejos
	jp estrena_figura		;7887
rival_3_cuadro:		; Un cuadro
	call choca_rival		;788a
	call ruido_al_cruzarse		;788d
	call paso_de_frente		;7890
	ld hl,0e250h		;7893   ; el bit 7 del primero: el jugador va mas deprisa
	bit 7,(hl)		;7896
	ld a,002h		;7898   ; bit 1: hacia el jugador
	jr nz,rival_3_mueve		;789a
	ld a,001h		;789c   ; bit 0: hacia el horizonte
rival_3_mueve:		; Alejarse o acercarse
	ld (0e021h),a		;789e   ; hacia donde se mueve la ficha: 0 arriba, 1 abajo, 2 izquierda, 3 derecha
	call pon_tamano		;78a1
	call mueve_y		;78a4
	ld a,(ix+00bh)		;78a7   ; linea
	cp 0b0h		;78aa   ; desde la linea 176 va por otra tabla
	jp nc,pon_columnas		;78ac   ; ya cerca, deja de torcer
	sub 060h		;78af   ; la linea, contada desde el horizonte
	ld c,a			;78b1
	ld b,000h		;78b2   ; BC = el indice
	ld hl,0e180h		;78b4   ; donde esta el borde izquierdo en esa linea
	add hl,bc			;78b7
	ld a,(hl)			;78b8
	call separa_cruza_der		;78b9
	add a,(hl)			;78bc
	ld (ix+009h),a		;78bd   ; columna
	jp pon_columnas		;78c0
rival_4:		; Tipo 4: aparece por detras, a la izquierda, y no se cruza
	bit 7,(ix+000h)		;78c3   ; ya estaba en marcha?
	jr nz,rival_4_cuadro		;78c7
	set 7,(ix+000h)		;78c9   ; tipo; bit 7, en uso
	ld (ix+00bh),0d0h		;78cd   ; nace en la linea 208, por detras
	ld (ix+009h),028h		;78d1   ; columna
	ld (ix+004h),000h		;78d5   ; postura
	ld hl,077d4h		;78d9   ; figura rival cerca: Y de cerca, cinco sprites
	jp estrena_figura		;78dc
rival_4_cuadro:		; Un cuadro
	call choca_rival		;78df
	call ruido_al_cruzarse		;78e2
	call paso_de_atras		;78e5
	ld hl,0e250h		;78e8   ; el bit 7 del primero: el jugador va mas deprisa
	bit 7,(hl)		;78eb
	ld a,002h		;78ed   ; bit 1: hacia el jugador
	jr nz,rival_4_mueve		;78ef
	ld a,001h		;78f1   ; bit 0: hacia el horizonte
rival_4_mueve:		; Alejarse o acercarse
	ld (0e021h),a		;78f3   ; hacia donde se mueve la ficha: 0 arriba, 1 abajo, 2 izquierda, 3 derecha
	call pon_tamano		;78f6
	call mueve_y		;78f9
	ld a,(ix+00bh)		;78fc   ; linea
	cp 0b0h		;78ff   ; desde la linea 176 va por otra tabla
	jp nc,cerca_izquierda		;7901
	sub 060h		;7904   ; la linea, contada desde el horizonte
	ld c,a			;7906
	ld b,000h		;7907   ; BC = el indice
	ld hl,0e180h		;7909   ; donde esta el borde izquierdo en esa linea
	add hl,bc			;790c
	ld a,(hl)			;790d
	call separa_junto		;790e
	add a,(hl)			;7911
	ld (ix+009h),a		;7912   ; columna
	jp pon_columnas		;7915
rival_5:		; Tipo 5: aparece por detras, a la derecha, y no se cruza
	bit 7,(ix+000h)		;7918   ; ya estaba en marcha?
	jr nz,rival_5_cuadro		;791c
	set 7,(ix+000h)		;791e   ; tipo; bit 7, en uso
	ld (ix+00bh),0c0h		;7922   ; nace en la linea 192, por detras
	ld (ix+009h),0c0h		;7926   ; columna
	ld (ix+004h),000h		;792a   ; postura
	ld hl,077d4h		;792e   ; figura rival cerca: Y de cerca, cinco sprites
	jp estrena_figura		;7931
rival_5_cuadro:		; Un cuadro
	call choca_rival		;7934
	call ruido_al_cruzarse		;7937
	call paso_de_atras		;793a
	ld hl,0e250h		;793d   ; el bit 7 del primero: el jugador va mas deprisa
	bit 7,(hl)		;7940
	ld a,002h		;7942   ; bit 1: hacia el jugador
	jr nz,rival_5_mueve		;7944
	ld a,(ix+00bh)		;7946   ; lo lee y no lo usa
	ld a,001h		;7949   ; bit 0: hacia el horizonte
rival_5_mueve:		; Alejarse o acercarse
	ld (0e021h),a		;794b   ; hacia donde se mueve la ficha: 0 arriba, 1 abajo, 2 izquierda, 3 derecha
	call pon_tamano		;794e
	call mueve_y		;7951
	ld a,(ix+00bh)		;7954   ; linea
	cp 0b0h		;7957   ; desde la linea 176 va por otra tabla
	jp nc,cerca_derecha		;7959
	sub 060h		;795c   ; la linea, contada desde el horizonte
	ld c,a			;795e
	ld b,000h		;795f   ; BC = el indice
	ld hl,0e1d0h		;7961   ; donde esta el borde derecho en esa linea
	add hl,bc			;7964
	ld a,(hl)			;7965
	call separa_derecha		;7966
	sub (hl)			;7969
	ld (ix+009h),a		;796a   ; columna
	jp pon_columnas		;796d
rival_6:		; Tipo 6: por detras, a la izquierda, y se cruza
	bit 7,(ix+000h)		;7970   ; ya estaba en marcha?
	jr nz,rival_6_cuadro		;7974
	set 7,(ix+000h)		;7976   ; tipo; bit 7, en uso
	ld (ix+00bh),0d0h		;797a   ; nace en la linea 208, por detras
	ld (ix+009h),028h		;797e   ; columna
	ld (ix+004h),000h		;7982   ; postura
	ld hl,077d4h		;7986   ; figura rival cerca: Y de cerca, cinco sprites
	jp estrena_figura		;7989
rival_6_cuadro:		; Un cuadro
	call choca_rival		;798c
	call ruido_al_cruzarse		;798f
	call paso_de_atras		;7992
	ld hl,0e250h		;7995   ; el bit 7 del primero: el jugador va mas deprisa
	bit 7,(hl)		;7998
	ld a,002h		;799a   ; bit 1: hacia el jugador
	jr nz,rival_6_mueve		;799c
	ld a,001h		;799e   ; bit 0: hacia el horizonte
rival_6_mueve:		; Alejarse o acercarse
	ld (0e021h),a		;79a0   ; hacia donde se mueve la ficha: 0 arriba, 1 abajo, 2 izquierda, 3 derecha
	call pon_tamano		;79a3
	call mueve_y		;79a6
	ld a,(ix+00bh)		;79a9   ; linea
	cp 0b0h		;79ac   ; desde la linea 176 va por otra tabla
	jp nc,cerca_izquierda		;79ae
	sub 060h		;79b1   ; la linea, contada desde el horizonte
	ld c,a			;79b3
	ld b,000h		;79b4   ; BC = el indice
	ld hl,0e180h		;79b6   ; donde esta el borde izquierdo en esa linea
	add hl,bc			;79b9
	ld a,(hl)			;79ba
	call separa_cruza_der_2		;79bb
	add a,(hl)			;79be
	ld (ix+009h),a		;79bf   ; columna
	jp pon_columnas		;79c2
rival_7:		; Tipo 7: sale del horizonte junto al borde derecho y se cruza a la izquierda
	bit 7,(ix+000h)		;79c5   ; ya estaba en marcha?
	jr nz,rival_7_cuadro		;79c9
	set 7,(ix+000h)		;79cb   ; tipo; bit 7, en uso
	ld (ix+00bh),060h		;79cf   ; nace en la linea 96, el horizonte
	call junto_derecho		;79d3
	ld (ix+009h),a		;79d6   ; columna
	ld (ix+004h),000h		;79d9   ; postura
	ld hl,07754h		;79dd   ; figuras rival lejos
	jp estrena_figura		;79e0
rival_7_cuadro:		; Un cuadro
	call choca_rival		;79e3
	call ruido_al_cruzarse		;79e6
	call paso_de_frente		;79e9
	ld hl,0e250h		;79ec   ; el bit 7 del primero: el jugador va mas deprisa
	bit 7,(hl)		;79ef
	ld a,002h		;79f1   ; bit 1: hacia el jugador
	jr nz,rival_7_mueve		;79f3
	ld a,001h		;79f5   ; bit 0: hacia el horizonte
rival_7_mueve:		; Alejarse o acercarse
	ld (0e021h),a		;79f7   ; hacia donde se mueve la ficha: 0 arriba, 1 abajo, 2 izquierda, 3 derecha
	call pon_tamano		;79fa
	call mueve_y		;79fd
	ld a,(ix+00bh)		;7a00   ; linea
	cp 0b0h		;7a03   ; desde la linea 176 va por otra tabla
	jp nc,pon_columnas		;7a05   ; ya cerca, deja de torcer
	sub 060h		;7a08   ; la linea, contada desde el horizonte
	ld c,a			;7a0a
	ld b,000h		;7a0b   ; BC = el indice
	ld hl,0e1d0h		;7a0d   ; donde esta el borde derecho en esa linea
	add hl,bc			;7a10
	ld a,(hl)			;7a11
	call separa_cruza_izq		;7a12
	sub (hl)			;7a15
	ld (ix+009h),a		;7a16   ; columna
	jp pon_columnas		;7a19
rival_8:		; Tipo 8: por detras, a la derecha, y se cruza
	bit 7,(ix+000h)		;7a1c   ; ya estaba en marcha?
	jr nz,rival_8_cuadro		;7a20
	set 7,(ix+000h)		;7a22   ; tipo; bit 7, en uso
	ld (ix+00bh),0d0h		;7a26   ; nace en la linea 208, por detras
	ld (ix+009h),0c0h		;7a2a   ; columna
	ld (ix+004h),000h		;7a2e   ; postura
	ld hl,077d4h		;7a32   ; figura rival cerca: Y de cerca, cinco sprites
	jp estrena_figura		;7a35
rival_8_cuadro:		; Un cuadro
	call choca_rival		;7a38
	call ruido_al_cruzarse		;7a3b
	call paso_de_atras		;7a3e
	ld hl,0e250h		;7a41   ; el bit 7 del primero: el jugador va mas deprisa
	bit 7,(hl)		;7a44
	ld a,002h		;7a46   ; bit 1: hacia el jugador
	jr nz,rival_8_mueve		;7a48
	ld a,001h		;7a4a   ; bit 0: hacia el horizonte
rival_8_mueve:		; Alejarse o acercarse
	ld (0e021h),a		;7a4c   ; hacia donde se mueve la ficha: 0 arriba, 1 abajo, 2 izquierda, 3 derecha
	call pon_tamano		;7a4f
	call mueve_y		;7a52
	ld a,(ix+00bh)		;7a55   ; linea
	cp 0b0h		;7a58   ; desde la linea 176 va por otra tabla
	jp nc,cerca_derecha		;7a5a
	sub 060h		;7a5d   ; la linea, contada desde el horizonte
	ld c,a			;7a5f
	ld b,000h		;7a60   ; BC = el indice
	ld hl,0e1d0h		;7a62   ; donde esta el borde derecho en esa linea
	add hl,bc			;7a65
	ld a,(hl)			;7a66
	call separa_cruza_izq_2		;7a67
	sub (hl)			;7a6a
	ld (ix+009h),a		;7a6b   ; columna
	jp pon_columnas		;7a6e
junto_izquierdo:		; Columna del borde izquierdo en el horizonte, mas 4
	ld hl,0e180h		;7a71   ; borde izquierdo en cada linea
	ld a,(hl)			;7a74
	add a,004h		;7a75   ; cuatro columnas hacia dentro
	ret			;7a77
junto_derecho:		; Columna del borde derecho en el horizonte, menos 6
	ld hl,0e1d0h		;7a78   ; borde derecho en cada linea
	ld a,(hl)			;7a7b
	sub 006h		;7a7c   ; seis
	ret			;7a7e
paso_de_frente:		; Cuanto se mueve una de las que salen del horizonte
	call tumba_rival		;7a7f
	call rapidez_rival		;7a82
	ld (0e024h),hl		;7a85   ; cuanto se mueve de arriba abajo; en el menu, la espera
	ex de,hl			;7a88
	ld a,(ix+00eh)		;7a89   ; donde empiezan sus sprites
	cp 020h		;7a8c   ; solo la primera ficha marca la distancia para que salgan las demas
	ret nz			;7a8e
	ld hl,0e250h		;7a8f   ; el bit 7 del primero: el jugador va mas deprisa
	bit 7,(hl)		;7a92   ; el jugador va mas deprisa?
	jr nz,paso_de_frente_1		;7a94
	ld hl,(0e252h)		;7a96   ; no: se aleja
	sbc hl,de		;7a99   ; lo que se aleja
	ld (0e252h),hl		;7a9b   ; lo que ha andado el que sale de frente
	ret			;7a9e
paso_de_frente_1:		; Se acerca
	ld hl,(0e252h)		;7a9f   ; lo que ha andado el que sale de frente
	add hl,de			;7aa2   ; lo que se acerca
	ld (0e252h),hl		;7aa3   ; lo que ha andado el que sale de frente
	ret			;7aa6
paso_de_atras:		; Lo mismo para las que aparecen por detras
	call tumba_rival		;7aa7
	call rapidez_rival		;7aaa
	ld (0e024h),hl		;7aad   ; cuanto se mueve de arriba abajo; en el menu, la espera
	ex de,hl			;7ab0
	ld a,(ix+00eh)		;7ab1   ; donde empiezan sus sprites
	cp 020h		;7ab4   ; solo la primera ficha
	ret nz			;7ab6
	ld hl,0e250h		;7ab7   ; el bit 7 del primero: el jugador va mas deprisa
	bit 7,(hl)		;7aba
	jr z,paso_de_atras_1		;7abc
	ld hl,(0e256h)		;7abe   ; lo que ha andado el que viene por detras
	sbc hl,de		;7ac1   ; lo que se acerca
	ld (0e256h),hl		;7ac3   ; lo que ha andado el que viene por detras
	ret			;7ac6
paso_de_atras_1:		; Se aleja
	ld hl,(0e256h)		;7ac7   ; lo que ha andado el que viene por detras
	add hl,de			;7aca   ; lo que se aleja
	ld (0e256h),hl		;7acb   ; lo que ha andado el que viene por detras
	ret			;7ace
ruido_al_cruzarse:		; Suena al entrar y al salir de la franja en que los dos van a la par
	ld c,000h		;7acf   ; de momento, no
	ld a,(ix+00bh)		;7ad1   ; linea
	cp 090h		;7ad4   ; linea 144
	jr c,ruido_al_cruzarse_1		;7ad6
	cp 0b8h		;7ad8   ; y 184
	jr nc,ruido_al_cruzarse_1		;7ada
	ld c,001h		;7adc   ; en la franja
ruido_al_cruzarse_1:		; Ha cambiado?
	ld a,(ix+014h)		;7ade   ; el rival va a la par
	xor c			;7ae1   ; igual que antes?
	ret z			;7ae2
	ld a,c			;7ae3
	or a			;7ae4
	ld hl,08e2dh		;7ae5   ; ha entrado
	jr nz,ruido_al_cruzarse_2		;7ae8
	ld hl,08e3ch		;7aea   ; ha salido
ruido_al_cruzarse_2:		; Que suene
	ld (0e301h),hl		;7aed   ; rutina del efecto que empieza
	ld (ix+014h),c		;7af0   ; el rival va a la par
	ret			;7af3
rapidez_rival:		; Lineas por cuadro (con 8 bits de fraccion), segun lo cerca que esta
	ld a,(ix+00bh)		;7af4   ; linea
	cp 06dh		;7af7   ; cuanto mas abajo, mas se mueve
	jr c,rapidez_rival_1		;7af9
	cp 07ah		;7afb   ; linea 122
	jr c,rapidez_rival_2		;7afd
	cp 087h		;7aff   ; linea 135
	jr c,rapidez_rival_3		;7b01
	cp 094h		;7b03   ; linea 148
	jr c,rapidez_rival_4		;7b05
	cp 0a1h		;7b07   ; linea 161
	jr c,rapidez_rival_5		;7b09
	call ventaja		;7b0b
	ld de,00095h		;7b0e   ; 149 de 256 desde la linea 161
	jp multiplica_24		;7b11
rapidez_rival_1:		; Hasta la linea 108
	call ventaja		;7b14
	ld de,00010h		;7b17   ; 16 de 256
	jp multiplica_24		;7b1a
rapidez_rival_2:		; Hasta la 121
	call ventaja		;7b1d
	ld de,0002ah		;7b20   ; 42
	jp multiplica_24		;7b23
rapidez_rival_3:		; Hasta la 134
	call ventaja		;7b26
	ld de,00040h		;7b29   ; 64
	jp multiplica_24		;7b2c
rapidez_rival_4:		; Hasta la 147
	call ventaja		;7b2f
	ld de,00060h		;7b32   ; 96
	jp multiplica_24		;7b35
rapidez_rival_5:		; Hasta la 160
	call ventaja		;7b38
	ld de,00070h		;7b3b   ; 112
	jp multiplica_24		;7b3e
ventaja:		; La diferencia de velocidad con los rivales, de 1 a 5; el bit 7 de 0xE250 dice quien gana
	ld hl,0e046h		;7b41   ; velocidad en km/h
	ld b,(hl)			;7b44   ; byte bajo de la velocidad
	inc hl			;7b45
	ld a,(hl)			;7b46
	rrca			;7b47   ; velocidad entre ocho
	ld a,b			;7b48
	rra			;7b49
	or a			;7b4a
	rra			;7b4b
	or a			;7b4c
	rra			;7b4d
	ld hl,0e250h		;7b4e   ; el bit 7 del primero: el jugador va mas deprisa
	set 7,(hl)		;7b51   ; el jugador, mas deprisa
	cp 016h		;7b53   ; desde 176 km/h
	jr nc,ventaja_mas_1		;7b55
	res 7,(hl)		;7b57   ; no: los rivales se alejan
	or a			;7b59
	jr nz,ventaja_4		;7b5a
	ld a,005h		;7b5c   ; casi parado: 5
	ret			;7b5e
ventaja_4:		; Hasta 47 km/h
	cp 006h		;7b5f   ; 6 por 8: 48 km/h
	jr nc,ventaja_3		;7b61
	ld a,004h		;7b63
	ret			;7b65
ventaja_3:		; Hasta 95
	cp 00ch		;7b66   ; 96 km/h
	jr nc,ventaja_2		;7b68
	ld a,003h		;7b6a
	ret			;7b6c
ventaja_2:		; Hasta 143
	cp 012h		;7b6d   ; 144 km/h
	jr nc,ventaja_1		;7b6f
	ld a,002h		;7b71
	ret			;7b73
ventaja_1:		; Hasta 175
	ld a,001h		;7b74
	ret			;7b76
ventaja_mas_1:		; De 176 a 247 se les gana despacio
	cp 01fh		;7b77   ; 248 km/h
	jr nc,ventaja_mas_2		;7b79
	ld a,001h		;7b7b
	ret			;7b7d
ventaja_mas_2:		; De 248 a 287
	cp 024h		;7b7e   ; 288 km/h
	jr nc,ventaja_mas_3		;7b80
	ld a,002h		;7b82
	ret			;7b84
ventaja_mas_3:		; Desde 288
	ld a,003h		;7b85
	ret			;7b87
pon_tamano:		; Cambia la figura cuando el objeto pasa a otra franja de lineas
	ld d,(ix+00fh)		;7b88   ; tamano, de 0 a 4
	ld e,000h		;7b8b   ; cinco tamanos
	ld hl,07bddh		;7b8d   ; franjas: Lineas en que cambia el tamano: 100, 114, 125 y 140
	ld b,004h		;7b90
	ld a,(ix+00bh)		;7b92   ; linea
pon_tamano_1:		; En que franja esta
	cp (hl)			;7b95   ; mas arriba que esa linea?
	jr c,pon_tamano_2		;7b96
	inc hl			;7b98
	inc e			;7b99
	djnz pon_tamano_1		;7b9a
pon_tamano_2:		; Moto u objeto del borde?
	ld a,(ix+000h)		;7b9c   ; tipo; bit 7, en uso
	cp 091h		;7b9f
	jp nc,tamano_borde		;7ba1
	ld b,d			;7ba4
	ld c,e			;7ba5
	ld a,b			;7ba6   ; el mismo de antes
	sub c			;7ba7   ; ha cambiado de tamano?
	ret z			;7ba8
	ld (ix+00fh),c		;7ba9   ; tamano, de 0 a 4
	ld a,c			;7bac
	ld hl,07bd3h		;7bad   ; tabla tamanos rival: Las cinco figuras de una moto rival
	call lee_palabra		;7bb0
	call pon_figura		;7bb3
	ld a,c			;7bb6   ; el mayor usa los cinco sprites
	cp 004h		;7bb7   ; el quinto
	ret z			;7bb9
	ld l,(ix+00eh)		;7bba   ; los demas dejan sprites sin usar: fuera
	ld h,0e1h		;7bbd
	ld c,008h		;7bbf   ; tercer sprite
	ld b,000h		;7bc1
	add hl,bc			;7bc3   ; la entrada que toca
	cp 003h		;7bc4   ; el cuarto lleva tres sprites
	jr z,pon_tamano_3		;7bc6
	ld (hl),0e0h		;7bc8   ; fuera
	ld c,004h		;7bca
	add hl,bc			;7bcc
	ld (hl),0e0h		;7bcd   ; fuera
pon_tamano_3:		; El ultimo
	add hl,bc			;7bcf
	ld (hl),0e0h		;7bd0   ; fuera
	ret			;7bd2

; ----------------------------------------------------------------------
; DATOS tabla_tamanos_rival: Las cinco figuras de una moto rival
;   0x7bd3..0x7bdd  (10 bytes)
DATA_tabla_tamanos_rival:
	defw 07754h,0776eh,07788h,077a2h,077d4h	; 7bd3

; ----------------------------------------------------------------------
; DATOS franjas: Lineas en que cambia el tamano: 100, 114, 125 y 140
;   0x7bdd..0x7be1  (4 bytes)
DATA_franjas:
	defb 064h,072h,07dh,08ch	; 7bdd

; ======================================================================
; CODIGO 0x7be1..0x7c3f  (94 bytes)
; ======================================================================


tamano_borde:		; Objetos del borde: la figura depende del tipo y de la etapa
	ld b,d			;7be1
	ld c,e			;7be2
	ld a,b			;7be3
	sub c			;7be4   ; el mismo de antes
	ret z			;7be5
	ld (ix+00fh),c		;7be6   ; tamano, de 0 a 4
	ld a,(ix+000h)		;7be9   ; tipo; bit 7, en uso
	cp 093h		;7bec   ; tipos 11 y 12, el paisaje
	jp nc,tamano_cartel		;7bee
	ld a,(0e015h)		;7bf1   ; etapa, de 1 a 5
	cp 004h		;7bf4   ; en la etapa 4
	jr nz,tamano_paisaje		;7bf6
	ld a,(ix+000h)		;7bf8   ; tipo; bit 7, en uso
	cp 092h		;7bfb   ; el lado derecho tiene otro objeto
	jr z,tamano_paisaje_4		;7bfd
tamano_paisaje:		; Por tamano y, dentro, por etapa
	ld a,c			;7bff
	ld hl,07c6fh		;7c00
	call lee_palabra		;7c03
	ld a,(0e015h)		;7c06   ; etapa, de 1 a 5
	dec a			;7c09
	jp tamano_cartel_2		;7c0a
tamano_paisaje_4:		; El de la derecha en la etapa 4
	ld a,c			;7c0d
	ld hl,07c67h		;7c0e   ; tabla paisaje 4: De las farolas de la derecha en la etapa 4
	jp tamano_cartel_2		;7c11
tamano_cartel:		; Tipos 13 y 14
	cp 095h		;7c14   ; 13 y 14
	jr nc,tamano_cartel_der		;7c16
	ld hl,07c3fh		;7c18   ; el cartel de la flecha a la derecha, que se pone a la izquierda
tamano_cartel_1:		; Que tamano
	ld a,c			;7c1b
tamano_cartel_2:		; Pone la figura
	call lee_palabra		;7c1c
	jp pon_figura		;7c1f
tamano_cartel_der:		; Tipos 15 y 16: flecha a la izquierda, puesto a la derecha
	cp 097h		;7c22   ; 15 y 16
	jr nc,tamano_puerta		;7c24
	ld hl,07c49h		;7c26   ; tabla cartel der
	jp tamano_cartel_1		;7c29
tamano_puerta:		; Tipos 17 y 18: los dos lados del control
	ld a,(0e015h)		;7c2c   ; etapa, de 1 a 5
	cp 005h		;7c2f   ; ultima etapa
	jr z,tamano_meta		;7c31
	ld hl,07c53h		;7c33   ; tabla control: De los carteles GO! del control
	jp tamano_cartel_1		;7c36
tamano_meta:		; En la etapa 5 es la meta
	ld hl,07c5dh		;7c39   ; tabla meta: De los carteles GOAL
	jp tamano_cartel_1		;7c3c

; ----------------------------------------------------------------------
; DATOS tabla_cartel_izq: Cinco tamanos del cartel que se pone a la izquierda:
;   avisa de una curva a la derecha
;   0x7c3f..0x7c49  (10 bytes)
DATA_tabla_cartel_izq:
	defw 08790h,08866h,08870h,0887ah,08884h	; 7c3f

; ----------------------------------------------------------------------
; DATOS tabla_cartel_der: Del que se pone a la derecha: avisa de una curva a
;   la izquierda
;   0x7c49..0x7c53  (10 bytes)
DATA_tabla_cartel_der:
	defw 08790h,0888eh,08898h,088a2h,088ach	; 7c49

; ----------------------------------------------------------------------
; DATOS tabla_control: De los carteles GO! del control
;   0x7c53..0x7c5d  (10 bytes)
DATA_tabla_control:
	defw 08922h,08928h,0892eh,08938h,08942h	; 7c53

; ----------------------------------------------------------------------
; DATOS tabla_meta: De los carteles GOAL
;   0x7c5d..0x7c67  (10 bytes)
DATA_tabla_meta:
	defw 08922h,088f6h,088fch,08906h,08910h	; 7c5d

; ----------------------------------------------------------------------
; DATOS tabla_paisaje_4: De las farolas de la derecha en la etapa 4
;   0x7c67..0x7c71  (10 bytes)
DATA_tabla_paisaje_4:
	defw 08790h,088b6h,088c0h,088d2h,088e4h	; 7c67

; ----------------------------------------------------------------------
; DATOS tabla_paisaje: Cuatro punteros, uno por tamano, y en cada tabla la
;   figura de cada etapa
;   0x7c71..0x7ca1  (48 bytes)
DATA_tabla_paisaje:
	defw 07c79h,07c83h,07c8dh,07c97h	; 7c71
	defw 0882eh,08796h,087beh,087eeh,0882eh	; 7c79
	defw 08838h,087a0h,087c8h,087f8h,08838h	; 7c83
	defw 08842h,087aah,087d2h,0880ah,08842h	; 7c8d
	defw 08854h,087b4h,087dch,0881ch,08854h	; 7c97

; ======================================================================
; CODIGO 0x7ca1..0x7cdf  (62 bytes)
; ======================================================================


cerca_izquierda:		; Desde la linea 176: columnas de lo que va por la izquierda, ya sin mirar el borde
	sub 0b0h		;7ca1   ; linea desde la 176
	ld c,a			;7ca3
	ld b,000h		;7ca4   ; BC = el indice
	ld hl,07d4fh		;7ca6   ; borde cerca izq: Donde estaria el borde izquierdo en esas lineas
	add hl,bc			;7ca9
	ld a,(hl)			;7caa   ; donde va el borde
	ex af,af'			;7cab
	ld hl,07d2fh		;7cac   ; separacion cerca: Sigue, de la 176 a la 207
	add hl,bc			;7caf
	ld a,(ix+000h)		;7cb0   ; tipo; bit 7, en uso
	cp 091h		;7cb3   ; objeto del borde o moto?
	jr nc,cerca_izquierda_2		;7cb5
	cp 086h		;7cb7   ; la que se cruza lleva cinco menos
	jr z,cerca_izquierda_3		;7cb9
	ex af,af'			;7cbb
	add a,(hl)			;7cbc   ; mas la separacion
cerca_izquierda_1:		; Guarda la columna
	ld (ix+009h),a		;7cbd   ; columna
	jp pon_columnas		;7cc0
cerca_izquierda_2:		; Objeto del borde: hacia fuera; si se sale, se quita
	ex af,af'			;7cc3
	sub (hl)			;7cc4   ; el borde menos la separacion
	jp c,quita_objeto		;7cc5
	jr cerca_izquierda_1		;7cc8
cerca_izquierda_3:		; La que se cruza
	ex af,af'			;7cca
	add a,(hl)			;7ccb
	sub 005h		;7ccc   ; cinco menos
	jr cerca_izquierda_1		;7cce
separa_cruza_der:		; Tabla de la tipo 3
	ld hl,07d6fh		;7cd0   ; separacion cruza 3: La que sale del horizonte por la izquierda y se cruza
	add hl,bc			;7cd3
	ret			;7cd4
separa_junto:		; Tabla de las que no se cruzan por la izquierda, y de los objetos
	ld hl,07cdfh		;7cd5   ; separacion izquierda
	add hl,bc			;7cd8
	ret			;7cd9
separa_cruza_der_2:		; Tabla de la tipo 6
	ld hl,07dbfh		;7cda   ; separacion cruza 6: La que viene de atras por la izquierda y se cruza
	add hl,bc			;7cdd
	ret			;7cde

; ----------------------------------------------------------------------
; DATOS separacion_izquierda: Columnas entre el borde izquierdo y la moto, por
;   linea, de la 96 a la 175
;   0x7cdf..0x7d2f  (80 bytes)
DATA_separacion_izquierda:
	defb 004h,004h,004h,005h,005h,006h,006h,006h,006h,007h,007h,007h,008h,008h,008h,008h	; 7cdf  ................
	defb 009h,009h,009h,009h,00ah,00ah,00ah,00ah,00ah,00bh,00bh,00bh,00ch,00ch,00ch,00ch	; 7cef  ................
	defb 00dh,00dh,00dh,00dh,00eh,00eh,00eh,00fh,00fh,00fh,00fh,010h,010h,010h,010h,011h	; 7cff  ................
	defb 011h,011h,011h,012h,012h,012h,013h,013h,013h,014h,014h,014h,014h,014h,015h,015h	; 7d0f  ................
	defb 015h,015h,016h,016h,016h,016h,017h,017h,017h,018h,018h,018h,018h,018h,019h,019h	; 7d1f  ................

; ----------------------------------------------------------------------
; DATOS separacion_cerca: Sigue, de la 176 a la 207
;   0x7d2f..0x7d4f  (32 bytes)
DATA_separacion_cerca:
	defb 019h,019h,01ah,01ah,01ah,01ah,01bh,01bh,01bh,01bh,01ch,01ch,01ch,01ch,01dh,01dh	; 7d2f  ................
	defb 01dh,01dh,01eh,01eh,01eh,01eh,01fh,01fh,01fh,01fh,020h,020h,020h,020h,021h,021h	; 7d3f  ..........    !!

; ----------------------------------------------------------------------
; DATOS borde_cerca_izq: Donde estaria el borde izquierdo en esas lineas
;   0x7d4f..0x7d6f  (32 bytes)
DATA_borde_cerca_izq:
	defb 020h,01fh,01eh,01dh,01ch,01bh,01ah,019h,018h,017h,016h,015h,014h,013h,012h,011h	; 7d4f   ...............
	defb 010h,00fh,00eh,00dh,00ch,00bh,00ah,009h,008h,007h,006h,005h,004h,003h,002h,001h	; 7d5f  ................

; ----------------------------------------------------------------------
; DATOS separacion_cruza_3: La que sale del horizonte por la izquierda y se
;   cruza
;   0x7d6f..0x7dbf  (80 bytes)
DATA_separacion_cruza_3:
	defb 010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,011h,011h,011h,011h,012h,012h	; 7d6f  ................
	defb 012h,013h,013h,014h,014h,015h,016h,016h,017h,018h,019h,01ah,01ah,01ah,01bh,01ch	; 7d7f  ................
	defb 020h,021h,022h,024h,024h,026h,028h,02ah,02ah,02bh,02dh,02fh,031h,033h,034h,035h	; 7d8f   !"$$&(**+-/1345
	defb 037h,038h,03ah,03ch,03dh,03fh,041h,043h,044h,046h,048h,049h,04ah,04bh,04ch,04eh	; 7d9f  78:<=?ACDFHIJKLN
	defb 04eh,04eh,04fh,04fh,04fh,050h,050h,050h,050h,050h,051h,051h,051h,052h,052h,052h	; 7daf  NNOOOPPPPPQQQRRR

; ----------------------------------------------------------------------
; DATOS separacion_cruza_6: La que viene de atras por la izquierda y se cruza
;   0x7dbf..0x7e0f  (80 bytes)
DATA_separacion_cruza_6:
	defb 011h,013h,014h,016h,019h,01ah,01bh,01ch,01eh,022h,024h,025h,027h,028h,02ah,02bh	; 7dbf  ........."$%'(*+
	defb 02ch,02dh,02dh,02eh,02fh,02fh,02fh,02fh,02eh,02eh,02eh,02dh,02ch,02bh,02ah,029h	; 7dcf  ,--.////...-,+*)
	defb 027h,026h,025h,024h,023h,022h,022h,021h,021h,021h,021h,021h,020h,020h,020h,01eh	; 7ddf  '&%$#""!!!!!   .
	defb 01eh,01ch,01ch,01ah,01ah,019h,019h,019h,017h,017h,017h,017h,015h,015h,015h,015h	; 7def  ................
	defb 014h,014h,014h,013h,013h,013h,012h,012h,011h,011h,011h,010h,010h,010h,010h,010h	; 7dff  ................

; ======================================================================
; CODIGO 0x7e0f..0x7e4f  (64 bytes)
; ======================================================================


cerca_derecha:		; Desde la linea 176, lo que va por la derecha
	sub 0b0h		;7e0f   ; linea desde la 176
	ld c,a			;7e11
	ld b,000h		;7e12   ; BC = el indice
	ld hl,07ebfh		;7e14   ; borde cerca der: Donde estaria el borde derecho en esas lineas
	add hl,bc			;7e17
	ld a,(hl)			;7e18   ; donde va el borde
	ex af,af'			;7e19
	ld hl,07e9fh		;7e1a   ; separacion cerca der: Sigue, de la 176 a la 207
	add hl,bc			;7e1d
	ld a,(ix+000h)		;7e1e   ; tipo; bit 7, en uso
	cp 091h		;7e21   ; objeto del borde o moto?
	jr nc,cerca_derecha_2		;7e23
	cp 088h		;7e25   ; la que se cruza lleva doce mas
	jr z,cerca_derecha_3		;7e27
	ex af,af'			;7e29
	sub (hl)			;7e2a   ; menos la separacion
cerca_derecha_1:		; Guarda la columna
	ld (ix+009h),a		;7e2b   ; columna
	jp pon_columnas		;7e2e
cerca_derecha_2:		; Objeto del borde: hacia fuera; si se sale, se quita
	ex af,af'			;7e31
	add a,(hl)			;7e32   ; mas la separacion
	jp c,quita_objeto		;7e33
	sub 006h		;7e36
	jr cerca_derecha_1		;7e38
cerca_derecha_3:		; La que se cruza
	ex af,af'			;7e3a
	sub (hl)			;7e3b
	add a,00ch		;7e3c   ; doce mas
	jr cerca_derecha_1		;7e3e
separa_derecha:		; Tabla de las que no se cruzan por la derecha
	ld hl,07e4fh		;7e40   ; separacion derecha: Columnas entre el borde derecho y la moto, por linea
	add hl,bc			;7e43
	ret			;7e44
separa_cruza_izq:		; Tabla de la tipo 7
	ld hl,07edfh		;7e45   ; separacion cruza 7: La que sale del horizonte por la derecha y se cruza
	add hl,bc			;7e48
	ret			;7e49
separa_cruza_izq_2:		; Tabla de la tipo 8
	ld hl,07f2fh		;7e4a   ; separacion cruza 8: La que viene de atras por la derecha y se cruza
	add hl,bc			;7e4d
	ret			;7e4e

; ----------------------------------------------------------------------
; DATOS separacion_derecha: Columnas entre el borde derecho y la moto, por
;   linea
;   0x7e4f..0x7e9f  (80 bytes)
DATA_separacion_derecha:
	defb 00ch,00ch,00ch,00dh,00dh,00eh,00eh,00eh,00eh,00fh,00fh,00fh,010h,010h,010h,010h	; 7e4f  ................
	defb 011h,011h,011h,011h,012h,012h,012h,012h,012h,013h,013h,013h,014h,014h,014h,014h	; 7e5f  ................
	defb 015h,015h,015h,015h,016h,016h,016h,017h,017h,017h,017h,018h,018h,018h,018h,019h	; 7e6f  ................
	defb 019h,019h,019h,01ah,01ah,01ah,01bh,01bh,01bh,01bh,01ch,01ch,01ch,01ch,01dh,01dh	; 7e7f  ................
	defb 01dh,01dh,01eh,01eh,01eh,01eh,01fh,01fh,01fh,020h,020h,020h,020h,020h,021h,021h	; 7e8f  .........     !!

; ----------------------------------------------------------------------
; DATOS separacion_cerca_der: Sigue, de la 176 a la 207
;   0x7e9f..0x7ebf  (32 bytes)
DATA_separacion_cerca_der:
	defb 021h,021h,022h,022h,022h,023h,023h,023h,024h,024h,024h,025h,025h,025h,026h,026h	; 7e9f  !!"""###$$$%%%&&
	defb 026h,027h,027h,027h,028h,028h,028h,029h,029h,029h,029h,02ah,02ah,02ah,02bh,02bh	; 7eaf  &'''((())))***++

; ----------------------------------------------------------------------
; DATOS borde_cerca_der: Donde estaria el borde derecho en esas lineas
;   0x7ebf..0x7edf  (32 bytes)
DATA_borde_cerca_der:
	defb 0d8h,0d9h,0dah,0dbh,0dch,0ddh,0deh,0dfh,0e0h,0e1h,0e2h,0e3h,0e4h,0e5h,0e6h,0e7h	; 7ebf  ................
	defb 0e8h,0e9h,0eah,0ebh,0ech,0edh,0eeh,0efh,0f0h,0f1h,0f2h,0f3h,0f4h,0f5h,0f6h,0f7h	; 7ecf  ................

; ----------------------------------------------------------------------
; DATOS separacion_cruza_7: La que sale del horizonte por la derecha y se
;   cruza
;   0x7edf..0x7f2f  (80 bytes)
DATA_separacion_cruza_7:
	defb 008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,009h,009h,009h,009h,00ah,00ah	; 7edf  ................
	defb 00ah,00bh,00bh,00ch,00ch,00dh,00eh,00eh,00fh,010h,011h,012h,012h,012h,013h,014h	; 7eef  ................
	defb 018h,019h,01ah,01ch,01ch,01eh,01fh,022h,022h,023h,025h,027h,029h,02bh,02ch,02dh	; 7eff  .......""#%')+,-
	defb 02eh,02fh,032h,034h,035h,037h,039h,03bh,03ch,03eh,040h,041h,042h,043h,044h,046h	; 7f0f  ./24579;<>@ABCDF
	defb 046h,047h,047h,047h,048h,048h,048h,049h,04ah,04ah,04ah,04bh,04bh,04ch,04ch,04ch	; 7f1f  FGGGHHHIJJJKKLLL

; ----------------------------------------------------------------------
; DATOS separacion_cruza_8: La que viene de atras por la derecha y se cruza
;   0x7f2f..0x7f7f  (80 bytes)
DATA_separacion_cruza_8:
	defb 00ch,00eh,00fh,011h,014h,015h,016h,017h,019h,01ah,01ch,01dh,01fh,020h,022h,023h	; 7f2f  ............. "#
	defb 024h,025h,025h,026h,027h,027h,027h,027h,026h,026h,026h,025h,024h,023h,022h,021h	; 7f3f  $%%&''''&&&%$#"!
	defb 01fh,01eh,01dh,01ch,01bh,01ah,01ah,019h,019h,019h,019h,019h,018h,018h,018h,018h	; 7f4f  ................
	defb 017h,017h,017h,017h,016h,016h,016h,016h,015h,015h,015h,015h,015h,015h,015h,015h	; 7f5f  ................
	defb 014h,014h,014h,014h,013h,013h,013h,013h,012h,012h,012h,012h,011h,011h,011h,011h	; 7f6f  ................

; ======================================================================
; CODIGO 0x7f7f..0x8038  (185 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; =====  Los objetos del borde  =====
; ----------------------------------------------------------------------
rapidez_borde:		; Lineas por cuadro de lo que esta quieto en el borde
	ld a,(ix+00bh)		;7f7f   ; linea
	cp 06dh		;7f82   ; cuanto mas abajo, mas se mueve
	jr c,rapidez_borde_1		;7f84
	cp 07ah		;7f86
	jr c,rapidez_borde_2		;7f88
	cp 087h		;7f8a
	jr c,rapidez_borde_3		;7f8c
	cp 094h		;7f8e
	jr c,rapidez_borde_4		;7f90
	cp 0a1h		;7f92
	jr c,rapidez_borde_5		;7f94
	call escalon_velocidad		;7f96
	ld de,000eah		;7f99   ; 234 de 256 de linea
	jp multiplica_24		;7f9c
rapidez_borde_1:		; Hasta la linea 108
	call escalon_velocidad		;7f9f
	ld de,00015h		;7fa2   ; 21
	jp multiplica_24		;7fa5
rapidez_borde_2:		; Hasta la 121
	call escalon_velocidad		;7fa8
	ld de,0002ah		;7fab   ; 42
	jp multiplica_24		;7fae
rapidez_borde_3:		; Hasta la 134
	call escalon_velocidad		;7fb1
	ld de,00071h		;7fb4   ; 113
	jp multiplica_24		;7fb7
rapidez_borde_4:		; Hasta la 147
	call escalon_velocidad		;7fba
	ld de,00086h		;7fbd   ; 134
	jp multiplica_24		;7fc0
rapidez_borde_5:		; Hasta la 160
	call escalon_velocidad		;7fc3
	ld de,000aah		;7fc6   ; 170
	jp multiplica_24		;7fc9
escalon_velocidad:		; De la velocidad, un numero de 0 a 9
	ld hl,0e046h		;7fcc   ; velocidad en km/h
	ld b,(hl)			;7fcf
	inc hl			;7fd0
	ld a,(hl)			;7fd1
	rrca			;7fd2   ; velocidad entre ocho
	ld a,b			;7fd3
	rra			;7fd4
	or a			;7fd5
	rra			;7fd6
	or a			;7fd7
	rra			;7fd8
	or a			;7fd9
	jr nz,escalon_1		;7fda
	xor a			;7fdc   ; parada o casi
	ret			;7fdd
escalon_1:		; De 8 a 15 km/h; desde aqui, siete escalones
	cp 001h		;7fde
	jr nc,escalon_2		;7fe0
	ld a,001h		;7fe2
	ret			;7fe4
escalon_2:		; Hasta 95
	cp 00ch		;7fe5   ; 96 km/h
	jr nc,escalon_3		;7fe7
	ld a,002h		;7fe9
	ret			;7feb
escalon_3:		; Hasta 143
	cp 012h		;7fec   ; 144 km/h
	jr nc,escalon_6		;7fee
	ld a,003h		;7ff0
	ret			;7ff2
escalon_6:		; Hasta 199
	cp 019h		;7ff3   ; 200 km/h
	jr nc,escalon_7		;7ff5
	ld a,006h		;7ff7
	ret			;7ff9
escalon_7:		; Hasta 247
	cp 01fh		;7ffa   ; 248 km/h
	jr nc,escalon_8		;7ffc
	ld a,007h		;7ffe
	ret			;8000
escalon_8:		; Hasta 287
	cp 024h		;8001   ; 288 km/h
	jr nc,escalon_9		;8003
	ld a,008h		;8005
	ret			;8007
escalon_9:		; Desde 288
	ld a,009h		;8008
	ret			;800a
giran_ruedas_rival:		; Cambia los dibujos de las ruedas de las motos rivales
	ld hl,0e063h		;800b   ; cuadros hasta girar las ruedas de los rivales
	dec (hl)			;800e   ; un cuadro menos
	ret p			;800f   ; aun no toca
	ex de,hl			;8010
	call escalon_velocidad		;8011   ; cuanto mas deprisa, mas a menudo
	cp 006h		;8014
	jr c,giran_ruedas_rival_1		;8016   ; los escalones 6 a 9 siguen a 1 a 3
	sub 002h		;8018
giran_ruedas_rival_1:		; De 2 a 5 cuadros
	ld c,a			;801a
	ld b,000h		;801b   ; BC = el indice
	ld hl,08038h		;801d   ; cuadros ruedas: Cuadros entre cambio y cambio, por escalon
	add hl,bc			;8020
	ld a,(hl)			;8021
	or a			;8022
	ret z			;8023   ; parada no giran
	ex de,hl			;8024
	ld (hl),a			;8025   ; los cuadros hasta el siguiente
	ld hl,0e064h		;8026   ; que dibujo de ruedas toca, rivales
	ld a,(hl)			;8029
	xor h			;802a   ; cualquier valor vale: solo se mira si da cero
	ld (hl),a			;802b
	ld hl,08040h		;802c   ; un juego de dibujos
	jp nz,pinta_lista		;802f
	ld hl,0805ah		;8032   ; y el otro
	jp pinta_lista		;8035

; ----------------------------------------------------------------------
; DATOS cuadros_ruedas: Cuadros entre cambio y cambio, por escalon
;   0x8038..0x8040  (8 bytes)
DATA_cuadros_ruedas:
	defb 000h,004h,004h,003h,003h,002h,001h,001h	; 8038  ........

; ----------------------------------------------------------------------
; DATOS lista_ruedas_a: Cinco trozos de dibujo de sprite, de los originales
;   0x8040..0x805a  (26 bytes)
DATA_lista_ruedas_a:
	defb 005h	; 8040
	defw 05a42h	; 8041
	defb 004h	; 8043
	defw 09cf7h	; 8044
	defw 05aa0h	; 8046
	defw 05505h	; 8048
	defw 0109dh	; 804a
	defw 0055bh	; 804c
	defw 09dc5h	; 804e
	defw 05cd6h	; 8050
	defw 08b05h	; 8052
	defw 0469fh	; 8054
	defw 0055dh	; 8056
	defw 09ffbh	; 8058

; ----------------------------------------------------------------------
; DATOS lista_ruedas_b: Y los mismos sitios, con los de abajo
;   0x805a..0x8074  (26 bytes)
DATA_lista_ruedas_b:
	defb 005h	; 805a
	defw 05a42h	; 805b
	defb 004h	; 805d
	defw 08074h	; 805e  -> DATA_dibujos_ruedas_b
	defw 05aa0h	; 8060
	defw 07805h	; 8062
	defw 01080h	; 8064
	defw 0055bh	; 8066
	defw 0807dh	; 8068
	defw 05cd6h	; 806a
	defw 08205h	; 806c
	defw 04680h	; 806e
	defw 0055dh	; 8070
	defw 08087h	; 8072

; ----------------------------------------------------------------------
; DATOS dibujos_ruedas_b: Los trozos de rueda girados
;   0x8074..0x808c  (24 bytes)
DATA_dibujos_ruedas_b:
	defb 030h,03bh,038h,01bh	; 8074
	defb 0e8h,0d0h,098h,0f4h,0e6h	; 8078
	defb 017h,00bh,019h,02fh,067h	; 807d
	defb 0fch,0d8h,098h,0f4h,064h	; 8082
	defb 03fh,01bh,019h,02fh,026h	; 8087

; ======================================================================
; CODIGO 0x808c..0x80a6  (26 bytes)
; ======================================================================


giran_ruedas_jugador:		; Lo mismo con las del jugador, cada tres cuadros
	ld hl,0e065h		;808c   ; cuadros hasta girar las del jugador
	dec (hl)			;808f
	ret p			;8090
	ld a,002h		;8091   ; tres cuadros
	ld (hl),a			;8093
	ld hl,0e066h		;8094   ; que dibujo de ruedas toca, jugador
	ld a,(hl)			;8097
	xor h			;8098
	ld (hl),a			;8099
	ld hl,080a6h		;809a   ; lista jugador a: Seis trozos de la moto del jugador
	jp nz,pinta_lista		;809d
	ld hl,080c5h		;80a0   ; lista jugador b: Los mismos sitios
	jp pinta_lista		;80a3

; ----------------------------------------------------------------------
; DATOS lista_jugador_a: Seis trozos de la moto del jugador
;   0x80a6..0x80c5  (31 bytes)
DATA_lista_jugador_a:
	defb 006h	; 80a6
	defw 05b48h	; 80a7
	defb 004h	; 80a9
	defw 09dfdh	; 80aa
	defw 05b7ah	; 80ac
	defw 02f03h	; 80ae
	defw 08a9eh	; 80b0
	defw 0035bh	; 80b2
	defw 09e3fh	; 80b4
	defw 05babh	; 80b6
	defw 08001h	; 80b8  -> escalon_8
	defw 0dc9fh	; 80ba
	defw 0025bh	; 80bc
	defw 09e91h	; 80be
	defw 05bech	; 80c0
	defw 0a102h	; 80c2
	defb 09eh	; 80c4

; ----------------------------------------------------------------------
; DATOS lista_jugador_b: Los mismos sitios
;   0x80c5..0x80e4  (31 bytes)
DATA_lista_jugador_b:
	defb 006h	; 80c5
	defw 05b48h	; 80c6
	defb 004h	; 80c8
	defw 080e4h	; 80c9  -> DATA_dibujos_jugador_b
	defw 05b7ah	; 80cb
	defw 0e803h	; 80cd
	defw 08a80h	; 80cf
	defw 0035bh	; 80d1
	defw 080ebh	; 80d3
	defw 05babh	; 80d5
	defw 0ee01h	; 80d7
	defw 0dc80h	; 80d9
	defw 0025bh	; 80db
	defw 080efh	; 80dd
	defw 05bech	; 80df
	defw 0f102h	; 80e1
	defb 080h	; 80e3

; ----------------------------------------------------------------------
; DATOS dibujos_jugador_b: Y los trozos cambiados
;   0x80e4..0x80f3  (15 bytes)
DATA_dibujos_jugador_b:
	defb 06dh,021h,03fh,012h	; 80e4
	defb 0d0h,0a0h,050h	; 80e8
	defb 02eh,014h,029h	; 80eb
	defb 042h	; 80ee
	defb 0c0h,0a0h	; 80ef
	defb 038h,057h	; 80f1

; ======================================================================
; CODIGO 0x80f3..0x810e  (27 bytes)
; ======================================================================


sube_paisaje:		; Los dibujos del borde de esta etapa
	ld a,(0e015h)		;80f3   ; etapa, de 1 a 5
	ld c,a			;80f6
	ld b,000h		;80f7   ; BC = el indice
	ld hl,0810ch		;80f9   ; la tabla empieza en la etapa 1
	add hl,bc			;80fc   ; tabla por etapa
	add hl,bc			;80fd
	ld e,(hl)			;80fe   ; DE = la palabra a la que apunta HL
	inc hl			;80ff
	ld d,(hl)			;8100
	ex de,hl			;8101
	ld de,05ec0h		;8102   ; los sprites desde el D8
	ld bc,00140h		;8105   ; 320 bytes
	call 0ec00h		;8108   ; pon_direccion (42b7)
	jp 0ec12h		;810b   ; copia_seguida (42c9)

; ----------------------------------------------------------------------
; DATOS tabla_paisajes: De donde salen los de cada etapa
;   0x810e..0x8118  (10 bytes)
DATA_tabla_paisajes:
	defw 0a2b5h,0a515h,0a3d5h,0a175h,0a2b5h	; 810e

; ======================================================================
; CODIGO 0x8118..0x81db  (195 bytes)
; ======================================================================


sube_carteles:		; Los de los carteles de curva
	ld hl,0a015h		;8118   ; dibujos carteles: Dibujos AC a D7: los carteles de curva
	ld de,05d60h		;811b   ; tramos carretera
	ld bc,00160h		;811e   ; 352 bytes
	call 0ec00h		;8121   ; pon_direccion (42b7)
	jp 0ec12h		;8124   ; copia_seguida (42c9)
sube_puerta:		; En el control, los de la puerta, o los de la meta
	ld a,(0e068h)		;8127   ; la puerta siguiente esta por salir
	or a			;812a   ; solo si toca
	ret z			;812b
	ld a,(0e031h)		;812c   ; clase del tramo
	cp 074h		;812f   ; tramo 74
	ret nz			;8131
	ld a,(0e015h)		;8132   ; etapa, de 1 a 5
	cp 005h		;8135   ; la ultima etapa es la meta
	jr z,sube_puerta_1		;8137
	ld hl,0a735h		;8139   ; dibujos control: Dibujos AC a CF: GO!, el cartel del control
	jr sube_puerta_2		;813c
sube_puerta_1:		; Etapa 5: la meta
	ld hl,0a615h		;813e   ; dibujos meta: Dibujos AC a CF: GOAL
sube_puerta_2:		; En el sitio de los carteles
	ld de,05d60h		;8141   ; tramos carretera
	ld bc,00160h		;8144   ; 352 bytes
	call 0ec00h		;8147   ; pon_direccion (42b7)
	jp 0ec12h		;814a   ; copia_seguida (42c9)
saca_rivales:		; Hasta tres rivales a la vez
	ld a,(0e062h)		;814d   ; hay rivales
	or a			;8150
	ret z			;8151
	ld ix,0e240h		;8152   ; las tres fichas
	ld hl,0e250h		;8156   ; el bit 7 del primero: el jugador va mas deprisa
	bit 7,(hl)		;8159   ; el jugador va mas deprisa?
	jr nz,saca_rivales_3		;815b
	ld a,(ix+000h)		;815d   ; no: vienen por detras
	or a			;8160
	jr nz,saca_rivales_1		;8161
	ld a,(ix+040h)		;8163   ; la tercera ficha
	or a			;8166   ; espera a que la ultima se vaya
	ret nz			;8167
	call rival_por_detras		;8168
	ld (ix+000h),a		;816b   ; tipo; bit 7, en uso
	ret			;816e
saca_rivales_1:		; La segunda, cuando la primera ha andado 69 lineas
	ld a,(ix+020h)		;816f   ; la segunda ficha
	or a			;8172
	jr nz,saca_rivales_2		;8173
	ld a,(0e257h)		;8175   ; lo que ha andado el que viene por detras, en lineas
	cp 045h		;8178   ; 69 lineas
	ret c			;817a
	call rival_por_detras		;817b
	ld (ix+020h),a		;817e   ; la segunda ficha
	ret			;8181
saca_rivales_2:		; Y la tercera, 101
	ld a,(ix+040h)		;8182   ; la tercera ficha
	or a			;8185
	ret nz			;8186
	ld a,(0e257h)		;8187   ; lo que ha andado el que viene por detras, en lineas
	cp 065h		;818a   ; 101 lineas
	ret c			;818c
	call rival_por_detras		;818d
	ld (ix+040h),a		;8190   ; la tercera ficha
	ret			;8193
saca_rivales_3:		; Salen del horizonte
	ld a,(ix+000h)		;8194   ; tipo; bit 7, en uso
	or a			;8197
	jr nz,saca_rivales_4		;8198
	ld a,(ix+040h)		;819a   ; la tercera ficha
	or a			;819d
	ret nz			;819e
	call rival_de_frente		;819f
	ld (ix+000h),a		;81a2   ; tipo; bit 7, en uso
	ret			;81a5
saca_rivales_4:		; La segunda, a las 10 lineas de la primera
	ld a,(ix+020h)		;81a6   ; la segunda ficha
	or a			;81a9
	jr nz,saca_rivales_5		;81aa
	ld a,(0e253h)		;81ac   ; lo que ha andado el que sale de frente, en lineas
	cp 00ah		;81af   ; 10 lineas
	ret c			;81b1
	call rival_de_frente		;81b2
	ld (ix+020h),a		;81b5   ; la segunda ficha
	ret			;81b8
saca_rivales_5:		; Y la tercera, a las 36
	ld a,(ix+040h)		;81b9   ; la tercera ficha
	or a			;81bc
	ret nz			;81bd
	ld a,(0e253h)		;81be   ; lo que ha andado el que sale de frente, en lineas
	cp 024h		;81c1   ; 36 lineas
	ret c			;81c3
	call rival_de_frente		;81c4
	ld (ix+040h),a		;81c7   ; la tercera ficha
	ret			;81ca
rival_por_detras:		; Un tipo al azar de los que vienen por detras
	ld a,r		;81cb   ; el registro R, que cambia con cada instruccion
	and 00fh		;81cd
	ld c,a			;81cf
	ld b,000h		;81d0   ; BC = el indice
	ld hl,081dbh		;81d2   ; azar detras: Con el jugador en el centro: 4, 5, 6, 8 o ninguno
	call lado_contrario		;81d5   ; segun donde este el jugador, otra tabla
	add hl,bc			;81d8
	ld a,(hl)			;81d9   ; el tipo
	ret			;81da

; ----------------------------------------------------------------------
; DATOS azar_detras: Con el jugador en el centro: 4, 5, 6, 8 o ninguno
;   0x81db..0x81eb  (16 bytes)
DATA_azar_detras:
	defb 000h,004h,005h,006h,008h,000h,005h,008h,006h,004h,008h,006h,004h,005h,000h,004h	; 81db  ................

; ======================================================================
; CODIGO 0x81eb..0x81f8  (13 bytes)
; ======================================================================


rival_de_frente:		; Un tipo al azar de los que salen del horizonte
	ld a,r		;81eb   ; el registro R
	and 00fh		;81ed   ; uno de 16
	ld c,a			;81ef
	ld b,000h		;81f0   ; BC = el indice
	ld hl,081f8h		;81f2   ; azar frente: 1, 2, 3, 7 o ninguno
	add hl,bc			;81f5
	ld a,(hl)			;81f6   ; el tipo
	ret			;81f7

; ----------------------------------------------------------------------
; DATOS azar_frente: 1, 2, 3, 7 o ninguno
;   0x81f8..0x8208  (16 bytes)
DATA_azar_frente:
	defb 000h,001h,002h,003h,007h,000h,007h,003h,002h,001h,000h,003h,002h,007h,001h,007h	; 81f8  ................

; ======================================================================
; CODIGO 0x8208..0x821d  (21 bytes)
; ======================================================================


lado_contrario:		; Si el jugador esta a un lado, los rivales vienen por el otro
	ld de,(0e03bh)		;8208   ; donde empieza la moto a lo ancho
	ld a,070h		;820c   ; su derecha no llega a la columna 112?
	cp e			;820e   ; 112 menos la derecha del jugador
	jr nc,lado_contrario_1		;820f
	ld a,090h		;8211   ; o su izquierda pasa de la 144
	cp d			;8213   ; 144 menos la izquierda del jugador
	ret nc			;8214
	ld hl,0821dh		;8215   ; azar por izquierda: Tipos 4 y 6
	ret			;8218
lado_contrario_1:		; Esta a la izquierda
	ld hl,0822dh		;8219   ; azar por derecha: Tipos 5 y 8
	ret			;821c

; ----------------------------------------------------------------------
; DATOS azar_por_izquierda: Tipos 4 y 6
;   0x821d..0x822d  (16 bytes)
DATA_azar_por_izquierda:
	defb 004h,004h,006h,006h,004h,006h,004h,006h,004h,006h,004h,006h,006h,004h,004h,006h	; 821d  ................

; ----------------------------------------------------------------------
; DATOS azar_por_derecha: Tipos 5 y 8
;   0x822d..0x823d  (16 bytes)
DATA_azar_por_derecha:
	defb 005h,005h,008h,008h,005h,008h,005h,008h,005h,008h,005h,008h,008h,005h,005h,008h	; 822d  ................

; ======================================================================
; CODIGO 0x823d..0x839e  (353 bytes)
; ======================================================================


saca_borde:		; Los objetos del borde: paisaje, carteles o la puerta del control, en dos fichas
	ld ix,0e2a0h		;823d   ; los dos objetos del borde
	ld a,(0e031h)		;8241   ; clase del tramo
	cp 060h		;8244   ; las clases 60 a 63 son curvas con cartel
	jr nc,saca_borde_3		;8246
	ld a,(0e05fh)		;8248   ; paisaje: hasta el primer cartel no hay
	or a			;824b
	ret z			;824c
	ld a,(ix+020h)		;824d   ; la segunda ficha
	or a			;8250
	jr z,saca_borde_1		;8251
	ld a,(ix+02bh)		;8253   ; linea de la segunda ficha
	cp 078h		;8256   ; de una a otra, 24 lineas
	ret c			;8258
saca_borde_1:		; Paisaje a la izquierda
	ld a,(ix+000h)		;8259   ; tipo; bit 7, en uso
	or a			;825c
	jr nz,saca_borde_2		;825d
	ld (ix+000h),011h		;825f   ; tipo; bit 7, en uso
	ret			;8263
saca_borde_2:		; Y a la derecha
	ld a,(ix+020h)		;8264   ; la segunda ficha
	or a			;8267
	ret nz			;8268
	ld a,(ix+00bh)		;8269   ; linea
	cp 078h		;826c   ; 24 lineas mas abajo que el horizonte
	ret c			;826e
	ld (ix+020h),012h		;826f   ; la segunda ficha
	ret			;8273
saca_borde_3:		; Carteles
	cp 064h		;8274   ; clases 60 a 63?
	jr nc,saca_borde_5		;8276
	ld a,(ix+000h)		;8278   ; tipo; bit 7, en uso
	or a			;827b
	jr nz,saca_borde_4		;827c
	ld (ix+000h),015h		;827e   ; 15: a la derecha
	call sube_carteles		;8282
	ld a,(0e05fh)		;8285   ; la primera curva enciende el paisaje, el cartel del control y los rivales
	or a			;8288
	ret nz			;8289
	ld a,001h		;828a   ; 1 es si
	ld (0e05fh),a		;828c   ; hay paisaje en el borde
	ld (0e068h),a		;828f   ; la puerta siguiente esta por salir
	ld (0e06ah),a		;8292   ; esta puerta aun no ha dado tiempo
	ld (0e06dh),a		;8295   ; no es la meta
	ld a,(0e062h)		;8298   ; hay rivales
	or a			;829b
	ret nz			;829c
	ld a,001h		;829d
	ld (0e062h),a		;829f   ; hay rivales
	ret			;82a2
saca_borde_4:		; El segundo cartel, detras
	ld a,(ix+00bh)		;82a3   ; linea
	cp 078h		;82a6   ; 24 lineas mas abajo que el horizonte
	ret c			;82a8
	ld a,(ix+020h)		;82a9   ; la segunda ficha
	or a			;82ac
	ret nz			;82ad
	ld (ix+020h),016h		;82ae   ; la segunda ficha
	ret			;82b2
saca_borde_5:		; Clases 64 a 67
	cp 068h		;82b3   ; clases 64 a 67?
	jr nc,saca_borde_7		;82b5
	ld a,(ix+000h)		;82b7   ; tipo; bit 7, en uso
	or a			;82ba
	jr nz,saca_borde_6		;82bb
	ld (ix+000h),013h		;82bd   ; 13: a la izquierda
	call sube_carteles		;82c1
	ld a,(0e05fh)		;82c4   ; hay paisaje en el borde
	or a			;82c7
	ret nz			;82c8
	ld a,001h		;82c9
	ld (0e05fh),a		;82cb   ; hay paisaje en el borde
	ld (0e068h),a		;82ce   ; la puerta siguiente esta por salir
	ld (0e06ah),a		;82d1   ; esta puerta aun no ha dado tiempo
	ld (0e06dh),a		;82d4   ; no es la meta
	ld a,(0e062h)		;82d7   ; hay rivales
	or a			;82da
	ret nz			;82db
	ld a,001h		;82dc
	ld (0e062h),a		;82de   ; hay rivales
	ret			;82e1
saca_borde_6:		; El segundo
	ld a,(ix+020h)		;82e2   ; la segunda ficha
	or a			;82e5
	ret nz			;82e6
	ld a,(ix+00bh)		;82e7   ; linea
	cp 078h		;82ea   ; 24 lineas mas abajo que el horizonte
	ret c			;82ec
	ld (ix+020h),014h		;82ed   ; la segunda ficha
	ret			;82f1
saca_borde_7:		; Tramo 74: la puerta del control
	cp 074h		;82f2   ; la puerta
	ret nz			;82f4
	ld a,(0e068h)		;82f5   ; la puerta siguiente esta por salir
	or a			;82f8
	ret z			;82f9
	ld a,(ix+000h)		;82fa   ; tipo; bit 7, en uso
	or a			;82fd
	ret nz			;82fe
	ld a,(ix+020h)		;82ff   ; la segunda ficha
	or a			;8302
	ret nz			;8303
	ld (ix+000h),017h		;8304   ; los dos lados a la vez
	ld (ix+020h),018h		;8308   ; la segunda ficha
	ld a,(0e015h)		;830c   ; etapa, de 1 a 5
	cp 005h		;830f   ; en la ultima etapa
	jr z,saca_meta		;8311
	xor a			;8313
	ld (0e068h),a		;8314   ; no hay mas paisaje hasta la primera curva
	ld (0e05fh),a		;8317   ; hay paisaje en el borde
	ret			;831a
saca_meta:		; Ni rivales, y al pasar se acaba el recorrido
	xor a			;831b
	ld (0e05fh),a		;831c   ; hay paisaje en el borde
	ld (0e062h),a		;831f   ; hay rivales
	ld (0e068h),a		;8322   ; la puerta siguiente esta por salir
	ld (0e06dh),a		;8325   ; no es la meta
	ret			;8328

; ----------------------------------------------------------------------
; =====  El paso por el control y la meta  =====
; ----------------------------------------------------------------------
pasa_control:		; Al pasar la puerta: mas tiempo y etapa siguiente
	ld a,(0e062h)		;8329   ; hay rivales
	or a			;832c
	ret z			;832d
	ld a,(0e06ah)		;832e   ; esta puerta aun no ha dado tiempo
	or a			;8331
	ret z			;8332
	ld a,(0e2a0h)		;8333   ; los dos objetos del borde
	cp 097h		;8336   ; el lado izquierdo de la puerta
	ret nz			;8338
	ld a,(ix+00bh)		;8339   ; linea
	cp 0a8h		;833c   ; ha llegado a la linea 168
	ret c			;833e
	ld a,(0e015h)		;833f   ; etapa, de 1 a 5
	inc a			;8342
	ld b,a			;8343   ; la etapa nueva, en B
	ld a,(0e04ch)		;8344   ; segundos que quedan
	ld hl,0e069h		;8347   ; el tiempo de premio
	add a,(hl)			;834a
	cp 064h		;834b   ; no pasa de 99
	jr c,pasa_control_1		;834d
	ld a,063h		;834f   ; 99
pasa_control_1:		; El tiempo
	ld (0e04ch),a		;8351   ; segundos que quedan
	ld hl,00200h		;8354   ; otra vez 2,00 por delante
	ld (0e05ah),hl		;8357   ; distancia que falta, en centesimas y BCD
	ld h,l			;835a
	ld (0e05ch),hl		;835b   ; avance que aun no se ha descontado
	ld a,l			;835e
	ld (0e033h),a		;835f   ; se lee otro tramo ya
	ld a,(0e02ah)		;8362   ; por donde va el recorrido
	add a,002h		;8365   ; se salta lo que quede de este
	ld (0e02ah),a		;8367   ; por donde va el recorrido
	ld a,014h		;836a   ; el letrero, tres veces
	ld (0e06ch),a		;836c   ; cuadros del parpadeo
	ld a,003h		;836f   ; tres veces
	ld (0e06bh),a		;8371   ; veces que falta por parpadear
	ld a,b			;8374   ; la etapa nueva
	ld (0e015h),a		;8375   ; etapa, de 1 a 5
	call sube_paisaje		;8378   ; los dibujos del borde
	call pon_fondo		;837b   ; y el fondo
	ld hl,08e8fh		;837e   ; el sonido del control
	ld (0e301h),hl		;8381   ; rutina del efecto que empieza
	xor a			;8384
	ld (0e06ah),a		;8385   ; esta puerta aun no ha dado tiempo
	ld a,(0e015h)		;8388   ; etapa, de 1 a 5
	dec a			;838b   ; desde la etapa 2
	ld c,a			;838c
	ld b,000h		;838d   ; BC = el indice
	ld hl,0839ch		;838f
	add hl,bc			;8392   ; dos colores por etapa
	add hl,bc			;8393
	ld e,(hl)			;8394   ; DE = la palabra a la que apunta HL
	inc hl			;8395
	ld d,(hl)			;8396
	ex de,hl			;8397
	ld (0e027h),hl		;8398   ; el color de la tierra
	jp colorea_carretera		;839b

; ----------------------------------------------------------------------
; DATOS colores_etapa: Asfalto y tierra de las etapas 2 a 5 (el de la 1 lo
;   pone 0x4C8B)
;   0x839e..0x83a6  (8 bytes)
DATA_colores_etapa:
	defb 00eh,003h	; 839e
	defb 00eh,00bh	; 83a0
	defb 00eh,004h	; 83a2
	defb 00eh,00ch	; 83a4

; ======================================================================
; CODIGO 0x83a6..0x8471  (203 bytes)
; ======================================================================


parpadea_letrero:		; El nombre de la etapa nueva, tres veces
	ld hl,0e06ch		;83a6   ; cuadros del parpadeo
	ld a,(hl)			;83a9
	or a			;83aa
	ret z			;83ab
	cp 014h		;83ac   ; al empezar la vuelta se pinta
	jr nz,parpadea_letrero_1		;83ae
	ld a,(0e015h)		;83b0   ; etapa, de 1 a 5
	add a,004h		;83b3   ; letreros 5 a 9
	ld (0e067h),a		;83b5   ; letrero que hay que pintar
parpadea_letrero_1:		; A los 20 cuadros se borra
	dec (hl)			;83b8   ; un cuadro menos
	ret nz			;83b9
	ld a,(0e015h)		;83ba   ; etapa, de 1 a 5
	cp 004h		;83bd   ; la noche
	ld a,00bh		;83bf   ; de noche se borra con otro caracter
	jr z,parpadea_letrero_2		;83c1
	dec a			;83c3
parpadea_letrero_2:		; El borrado
	ld (0e067h),a		;83c4   ; letrero que hay que pintar
	ld hl,0e06bh		;83c7   ; veces que falta por parpadear
	dec (hl)			;83ca   ; una vuelta menos
	ret z			;83cb
	ld a,028h		;83cc   ; 40 cuadros por vuelta
	ld (0e06ch),a		;83ce   ; cuadros del parpadeo
	ret			;83d1
pasa_meta:		; Al pasar la puerta de la ultima etapa, estado 4
	ld a,(0e06dh)		;83d2   ; no es la meta
	or a			;83d5
	ret nz			;83d6
	ld a,(0e2a0h)		;83d7   ; los dos objetos del borde
	cp 097h		;83da   ; lado izquierdo de la puerta
	ret nz			;83dc
	ld a,(0e2abh)		;83dd   ; linea del primer objeto del borde
	cp 0a8h		;83e0   ; linea 168
	ret c			;83e2
	ld a,004h		;83e3   ; la meta
	ld (0e013h),a		;83e5   ; estado; bit 7, ya se ha entrado
	ret			;83e8

; ----------------------------------------------------------------------
; =====  El fondo de cada etapa  =====
; ----------------------------------------------------------------------
pon_fondo:		; El dibujo del horizonte y el cielo
	ld hl,(0e015h)		;83e9   ; etapa, de 1 a 5
	ld h,000h		;83ec
	add hl,hl			;83ee   ; dos bytes por puntero
	ld de,l846fh		;83ef
	add hl,de			;83f2
	ld e,(hl)			;83f3   ; DE = la palabra a la que apunta HL
	inc hl			;83f4
	ld d,(hl)			;83f5
	ld (0e070h),de		;83f6   ; el dibujo del horizonte
	ld a,(0e015h)		;83fa   ; etapa, de 1 a 5
	cp 004h		;83fd   ; la etapa 4 es de noche
	jr z,pon_noche		;83ff
	ld de,07840h		;8401   ; seis filas de cielo
	ld bc,000c0h		;8404   ; 192 bytes
	ld l,021h		;8407
	call 0ec00h		;8409   ; pon_direccion (42b7)
	call 0ec37h		;840c   ; llena_seguido (42ee)
	ld bc,000c0h		;840f   ; y seis del caracter 0, que se ve del color del fondo
	ld l,000h		;8412
	jp 0ec37h		;8414   ; llena_seguido (42ee)
pon_noche:		; 192 casillas de cielo al azar
	ld b,0c0h		;8417
	ld de,07840h		;8419
pon_noche_1:		; Una de cada ocho lleva estrella
	call azar		;841c
	cp 020h		;841f   ; 32 de 256
	ld a,07dh		;8421   ; el caracter 7D
	jr c,pon_noche_2		;8423
	ld a,020h		;8425   ; cielo negro
pon_noche_2:		; La escribe
	call 0ec07h		;8427   ; escribe_byte (42be)
	inc de			;842a
	djnz pon_noche_1		;842b
	ld b,060h		;842d   ; y otras 96, con luces
	ld de,07900h		;842f
pon_noche_3:		; El caracter 84
	call azar		;8432
	cp 020h		;8435   ; 32 de 256
	ld a,084h		;8437   ; una luz
	jr c,pon_noche_4		;8439
	ld a,061h		;843b   ; negro
pon_noche_4:		; La escribe
	call 0ec07h		;843d   ; escribe_byte (42be)
	inc de			;8440
	djnz pon_noche_3		;8441
	ld l,061h		;8443   ; negro
	ld bc,00060h		;8445   ; 96 bytes
	call 0ec00h		;8448   ; pon_direccion (42b7)
	call 0ec37h		;844b   ; llena_seguido (42ee)
	ld hl,(0e029h)		;844e   ; la luna: crece con el numero de recorrido
	ld h,000h		;8451
	ld de,0847bh		;8453   ; lunas
	add hl,de			;8456
	ld a,(hl)			;8457   ; que luna
	ld de,0790ah		;8458   ; fila 8, columna 10
	jp 0ec07h		;845b   ; escribe_byte (42be)
azar:		; Un numero de 0 a 255: el de antes por cinco mas 0x3573
	exx			;845e
	ld hl,(0e06eh)		;845f   ; el numero al azar anterior
	ld d,h			;8462   ; HL por cinco
	ld e,l			;8463
	add hl,hl			;8464   ; por cuatro
	add hl,hl			;8465
	add hl,de			;8466
	ld de,03573h		;8467   ; 13683
	add hl,de			;846a
	ld (0e06eh),hl		;846b   ; el numero al azar anterior
	ld a,h			;846e   ; el byte alto
L_846F:
	exx			;846f
	ret			;8470

; ----------------------------------------------------------------------
; DATOS tabla_fondos: Donde esta el fondo de cada etapa
;   0x8471..0x847b  (10 bytes)
DATA_tabla_fondos:
	defw 0b9ech,0baach,0bb6ch,0bc2ch,0bcech	; 8471

; ----------------------------------------------------------------------
; DATOS lunas: La luna de la etapa 4 en los recorridos 1 a 8: en el primero no
;   hay y en el octavo esta llena
;   0x847b..0x8483  (8 bytes)
DATA_lunas:
	defb 061h,085h,086h,087h,088h,089h,08ah,08bh	; 847b  a.......

; ----------------------------------------------------------------------
; DATOS restos_nubes: Tres filas de nubes de 32 caracteres que nadie lee:
;   trozo de las de 0x74CD
;   0x8483..0x84e3  (96 bytes)
DATA_restos_nubes:
	defb 021h,021h,021h,021h,021h,021h,021h,021h,021h,021h,021h,021h,021h,021h,022h,023h	; 8483  !!!!!!!!!!!!!!"#
	defb 024h,025h,026h,021h,021h,021h,021h,021h,021h,021h,021h,021h,021h,021h,021h,021h	; 8493  $%&!!!!!!!!!!!!!
	defb 021h,021h,021h,022h,023h,024h,025h,026h,021h,021h,021h,021h,021h,021h,027h,028h	; 84a3  !!!"#$%&!!!!!!'(
	defb 029h,02ah,02bh,021h,021h,022h,023h,024h,025h,026h,021h,021h,021h,021h,021h,021h	; 84b3  )*+!!"#$%&!!!!!!
	defb 021h,021h,021h,027h,028h,029h,02ah,02bh,021h,021h,021h,021h,021h,021h,021h,021h	; 84c3  !!!'()*+!!!!!!!!
	defb 021h,021h,021h,021h,021h,027h,028h,029h,02ah,02bh,021h,021h,021h,021h,021h,021h	; 84d3  !!!!!'()*+!!!!!!

; ======================================================================
; CODIGO 0x84e3..0x8790  (685 bytes)
; ======================================================================


objeto_nada:		; Tipos sin nada que hacer
	ret			;84e3
borde_11:		; Tipo 11: paisaje a la izquierda
	bit 7,(ix+000h)		;84e4   ; ya estaba en marcha?
	jr nz,borde_11_cuadro		;84e8
	set 7,(ix+000h)		;84ea   ; tipo; bit 7, en uso
	ld (ix+00bh),060h		;84ee   ; nace en la linea 96, el horizonte
	call fuera_izquierda		;84f2
	ld (ix+009h),a		;84f5   ; columna
	ld (ix+004h),000h		;84f8   ; postura
	xor a			;84fc
	ld (0e05eh),a		;84fd   ; el objeto del borde es un cartel o una puerta
	ld hl,08790h		;8500   ; fig punto: De lejos, un punto
	jp estrena_figura		;8503
borde_11_cuadro:		; Un cuadro
	call choca_borde		;8506
	call rapidez_borde		;8509
	ld (0e024h),hl		;850c   ; cuanto se mueve de arriba abajo; en el menu, la espera
	ld a,002h		;850f   ; bit 1: hacia el jugador
	ld (0e021h),a		;8511   ; hacia donde se mueve la ficha: 0 arriba, 1 abajo, 2 izquierda, 3 derecha
	call pon_tamano		;8514
	call mueve_y		;8517
	ld a,(ix+00bh)		;851a   ; linea
	cp 0b0h		;851d   ; desde la linea 176 va por otra tabla
	jp nc,cerca_izquierda		;851f
	sub 060h		;8522   ; la linea, contada desde el horizonte
	ld c,a			;8524
	ld b,000h		;8525   ; BC = el indice
	ld hl,0e180h		;8527   ; donde esta el borde izquierdo en esa linea
	add hl,bc			;852a
	ld a,(hl)			;852b
	call separa_junto		;852c
	sub (hl)			;852f
	ld (ix+009h),a		;8530   ; columna
	jp pon_columnas		;8533
borde_12:		; Tipo 12: paisaje a la derecha
	bit 7,(ix+000h)		;8536   ; ya estaba en marcha?
	jr nz,borde_12_cuadro		;853a
	set 7,(ix+000h)		;853c   ; tipo; bit 7, en uso
	ld (ix+00bh),060h		;8540   ; nace en la linea 96, el horizonte
	call fuera_derecha		;8544
	ld (ix+009h),a		;8547   ; columna
	ld (ix+004h),000h		;854a   ; postura
	xor a			;854e
	ld (0e05eh),a		;854f   ; el objeto del borde es un cartel o una puerta
	ld hl,08790h		;8552   ; fig punto: De lejos, un punto
	jp estrena_figura		;8555
borde_12_cuadro:		; Un cuadro
	call choca_borde		;8558
	call rapidez_borde		;855b
	ld (0e024h),hl		;855e   ; cuanto se mueve de arriba abajo; en el menu, la espera
	ld a,002h		;8561   ; bit 1: hacia el jugador
	ld (0e021h),a		;8563   ; hacia donde se mueve la ficha: 0 arriba, 1 abajo, 2 izquierda, 3 derecha
	call pon_tamano		;8566
	call mueve_y		;8569
	ld a,(ix+00bh)		;856c   ; linea
	cp 0b0h		;856f   ; desde la linea 176 va por otra tabla
	jp nc,cerca_derecha		;8571
	sub 060h		;8574   ; la linea, contada desde el horizonte
	ld c,a			;8576
	ld b,000h		;8577   ; BC = el indice
	ld hl,0e1d0h		;8579   ; donde esta el borde derecho en esa linea
	add hl,bc			;857c
	ld a,(hl)			;857d
	call separa_junto		;857e
	add a,(hl)			;8581
	add a,002h		;8582
	ld (ix+009h),a		;8584   ; columna
	jp pon_columnas		;8587
borde_13:		; Tipo 13: cartel a la izquierda
	bit 7,(ix+000h)		;858a   ; ya estaba en marcha?
	jr nz,borde_13_cuadro		;858e
	set 7,(ix+000h)		;8590   ; tipo; bit 7, en uso
	ld (ix+00bh),060h		;8594   ; nace en la linea 96, el horizonte
	call fuera_izquierda		;8598
	ld (ix+009h),a		;859b   ; columna
	ld (ix+004h),000h		;859e   ; postura
	ld a,001h		;85a2   ; bit 0: hacia el horizonte
	ld (0e05eh),a		;85a4   ; el objeto del borde es un cartel o una puerta
	ld hl,08790h		;85a7   ; fig punto: De lejos, un punto
	jp estrena_figura		;85aa
borde_13_cuadro:		; Un cuadro
	call choca_borde		;85ad
	call rapidez_borde		;85b0
	ld (0e024h),hl		;85b3   ; cuanto se mueve de arriba abajo; en el menu, la espera
	ld a,002h		;85b6   ; bit 1: hacia el jugador
	ld (0e021h),a		;85b8   ; hacia donde se mueve la ficha: 0 arriba, 1 abajo, 2 izquierda, 3 derecha
	call pon_tamano		;85bb
	call mueve_y		;85be
	ld a,(ix+00bh)		;85c1   ; linea
	cp 0b0h		;85c4   ; desde la linea 176 va por otra tabla
	jp nc,cerca_izquierda		;85c6
	sub 060h		;85c9   ; la linea, contada desde el horizonte
	ld c,a			;85cb
	ld b,000h		;85cc   ; BC = el indice
	ld hl,0e180h		;85ce   ; donde esta el borde izquierdo en esa linea
	add hl,bc			;85d1
	ld a,(hl)			;85d2
	call separa_junto		;85d3
	sub (hl)			;85d6
	ld (ix+009h),a		;85d7   ; columna
	jp pon_columnas		;85da
borde_14:		; Tipo 14: el segundo cartel a la izquierda, el mismo codigo
	bit 7,(ix+000h)		;85dd   ; ya estaba en marcha?
	jr nz,borde_14_cuadro		;85e1
	set 7,(ix+000h)		;85e3   ; tipo; bit 7, en uso
	ld (ix+00bh),060h		;85e7   ; nace en la linea 96, el horizonte
	call fuera_izquierda		;85eb
	ld (ix+009h),a		;85ee   ; columna
	ld (ix+004h),000h		;85f1   ; postura
	ld a,001h		;85f5   ; bit 0: hacia el horizonte
	ld (0e05eh),a		;85f7   ; el objeto del borde es un cartel o una puerta
	ld hl,08790h		;85fa   ; fig punto: De lejos, un punto
	jp estrena_figura		;85fd
borde_14_cuadro:		; Un cuadro
	call choca_borde		;8600
	call rapidez_borde		;8603
	ld (0e024h),hl		;8606   ; cuanto se mueve de arriba abajo; en el menu, la espera
	ld a,002h		;8609   ; bit 1: hacia el jugador
	ld (0e021h),a		;860b   ; hacia donde se mueve la ficha: 0 arriba, 1 abajo, 2 izquierda, 3 derecha
	call pon_tamano		;860e
	call mueve_y		;8611
	ld a,(ix+00bh)		;8614   ; linea
	cp 0b0h		;8617   ; desde la linea 176 va por otra tabla
	jp nc,cerca_izquierda		;8619
	sub 060h		;861c   ; la linea, contada desde el horizonte
	ld c,a			;861e
	ld b,000h		;861f   ; BC = el indice
	ld hl,0e180h		;8621   ; donde esta el borde izquierdo en esa linea
	add hl,bc			;8624
	ld a,(hl)			;8625
	call separa_junto		;8626
	sub (hl)			;8629
	ld (ix+009h),a		;862a   ; columna
	jp pon_columnas		;862d
borde_15:		; Tipo 15: cartel a la derecha
	bit 7,(ix+000h)		;8630   ; ya estaba en marcha?
	jr nz,borde_15_cuadro		;8634
	set 7,(ix+000h)		;8636   ; tipo; bit 7, en uso
	ld (ix+00bh),060h		;863a   ; nace en la linea 96, el horizonte
	call fuera_derecha		;863e
	ld (ix+009h),a		;8641   ; columna
	ld (ix+004h),000h		;8644   ; postura
	ld a,001h		;8648   ; bit 0: hacia el horizonte
	ld (0e05eh),a		;864a   ; el objeto del borde es un cartel o una puerta
	ld hl,08790h		;864d   ; fig punto: De lejos, un punto
	jp estrena_figura		;8650
borde_15_cuadro:		; Un cuadro
	call choca_borde		;8653
	call rapidez_borde		;8656
	ld (0e024h),hl		;8659   ; cuanto se mueve de arriba abajo; en el menu, la espera
	ld a,002h		;865c   ; bit 1: hacia el jugador
	ld (0e021h),a		;865e   ; hacia donde se mueve la ficha: 0 arriba, 1 abajo, 2 izquierda, 3 derecha
	call pon_tamano		;8661
	call mueve_y		;8664
	ld a,(ix+00bh)		;8667   ; linea
	cp 0b0h		;866a   ; desde la linea 176 va por otra tabla
	jp nc,cerca_derecha		;866c
	sub 060h		;866f   ; la linea, contada desde el horizonte
	ld c,a			;8671
	ld b,000h		;8672   ; BC = el indice
	ld hl,0e1d0h		;8674   ; donde esta el borde derecho en esa linea
	add hl,bc			;8677
	ld a,(hl)			;8678
	call separa_junto		;8679
	add a,(hl)			;867c
	add a,002h		;867d
	ld (ix+009h),a		;867f   ; columna
	jp pon_columnas		;8682
borde_16:		; Tipo 16: el segundo a la derecha, el mismo codigo
	bit 7,(ix+000h)		;8685   ; ya estaba en marcha?
	jr nz,borde_16_cuadro		;8689
	set 7,(ix+000h)		;868b   ; tipo; bit 7, en uso
	ld (ix+00bh),060h		;868f   ; nace en la linea 96, el horizonte
	call fuera_derecha		;8693
	ld (ix+009h),a		;8696   ; columna
	ld (ix+004h),000h		;8699   ; postura
	ld a,001h		;869d   ; bit 0: hacia el horizonte
	ld (0e05eh),a		;869f   ; el objeto del borde es un cartel o una puerta
	ld hl,08790h		;86a2   ; fig punto: De lejos, un punto
	jp estrena_figura		;86a5
borde_16_cuadro:		; Un cuadro
	call choca_borde		;86a8
	call rapidez_borde		;86ab
	ld (0e024h),hl		;86ae   ; cuanto se mueve de arriba abajo; en el menu, la espera
	ld a,002h		;86b1   ; bit 1: hacia el jugador
	ld (0e021h),a		;86b3   ; hacia donde se mueve la ficha: 0 arriba, 1 abajo, 2 izquierda, 3 derecha
	call pon_tamano		;86b6
	call mueve_y		;86b9
	ld a,(ix+00bh)		;86bc   ; linea
	cp 0b0h		;86bf   ; desde la linea 176 va por otra tabla
	jp nc,cerca_derecha		;86c1
	sub 060h		;86c4   ; la linea, contada desde el horizonte
	ld c,a			;86c6
	ld b,000h		;86c7   ; BC = el indice
	ld hl,0e1d0h		;86c9   ; donde esta el borde derecho en esa linea
	add hl,bc			;86cc
	ld a,(hl)			;86cd
	call separa_junto		;86ce
	add a,(hl)			;86d1
	add a,002h		;86d2
	ld (ix+009h),a		;86d4   ; columna
	jp pon_columnas		;86d7
borde_17:		; Tipo 17: lado izquierdo de la puerta
	bit 7,(ix+000h)		;86da   ; ya estaba en marcha?
	jr nz,borde_17_cuadro		;86de
	set 7,(ix+000h)		;86e0   ; tipo; bit 7, en uso
	ld (ix+00bh),060h		;86e4   ; nace en la linea 96, el horizonte
	call fuera_izquierda		;86e8
	ld (ix+009h),a		;86eb   ; columna
	ld (ix+004h),000h		;86ee   ; postura
	ld a,001h		;86f2   ; bit 0: hacia el horizonte
	ld (0e05eh),a		;86f4   ; el objeto del borde es un cartel o una puerta
	ld hl,08922h		;86f7   ; fig puerta lejos: La puerta de lejos
	jp estrena_figura		;86fa
borde_17_cuadro:		; Un cuadro
	call choca_borde		;86fd
	call rapidez_borde		;8700
	ld (0e024h),hl		;8703   ; cuanto se mueve de arriba abajo; en el menu, la espera
	ld a,002h		;8706   ; bit 1: hacia el jugador
	ld (0e021h),a		;8708   ; hacia donde se mueve la ficha: 0 arriba, 1 abajo, 2 izquierda, 3 derecha
	call pon_tamano		;870b
	call mueve_y		;870e
	ld a,(ix+00bh)		;8711   ; linea
	cp 0b0h		;8714   ; desde la linea 176 va por otra tabla
	jp nc,cerca_izquierda		;8716
	sub 060h		;8719   ; la linea, contada desde el horizonte
	ld c,a			;871b
	ld b,000h		;871c   ; BC = el indice
	ld hl,0e180h		;871e   ; donde esta el borde izquierdo en esa linea
	add hl,bc			;8721
	ld a,(hl)			;8722
	call separa_junto		;8723
	sub (hl)			;8726
	ld (ix+009h),a		;8727   ; columna
	jp pon_columnas		;872a
borde_18:		; Tipo 18: lado derecho de la puerta
	bit 7,(ix+000h)		;872d   ; ya estaba en marcha?
	jr nz,borde_18_cuadro		;8731
	set 7,(ix+000h)		;8733   ; tipo; bit 7, en uso
	ld (ix+00bh),060h		;8737   ; nace en la linea 96, el horizonte
	call fuera_derecha		;873b
	ld (ix+009h),a		;873e   ; columna
	ld (ix+004h),000h		;8741   ; postura
	ld a,001h		;8745   ; bit 0: hacia el horizonte
	ld (0e05eh),a		;8747   ; el objeto del borde es un cartel o una puerta
	ld hl,08922h		;874a   ; fig puerta lejos: La puerta de lejos
	jp estrena_figura		;874d
borde_18_cuadro:		; Un cuadro
	call choca_borde		;8750
	call rapidez_borde		;8753
	ld (0e024h),hl		;8756   ; cuanto se mueve de arriba abajo; en el menu, la espera
	ld a,002h		;8759   ; bit 1: hacia el jugador
	ld (0e021h),a		;875b   ; hacia donde se mueve la ficha: 0 arriba, 1 abajo, 2 izquierda, 3 derecha
	call pon_tamano		;875e
	call mueve_y		;8761
	ld a,(ix+00bh)		;8764   ; linea
	cp 0b0h		;8767   ; desde la linea 176 va por otra tabla
	jp nc,cerca_derecha		;8769
	sub 060h		;876c   ; la linea, contada desde el horizonte
	ld c,a			;876e
	ld b,000h		;876f   ; BC = el indice
	ld hl,0e1d0h		;8771   ; donde esta el borde derecho en esa linea
	add hl,bc			;8774
	ld a,(hl)			;8775
	call separa_junto		;8776
	add a,(hl)			;8779
	add a,002h		;877a
	ld (ix+009h),a		;877c   ; columna
	jp pon_columnas		;877f
fuera_izquierda:		; Columna del borde izquierdo en el horizonte, menos 7
	ld hl,0e180h		;8782   ; borde izquierdo en cada linea
	ld a,(hl)			;8785
	sub 007h		;8786
	ret			;8788
fuera_derecha:		; Columna del borde derecho en el horizonte, mas 4
	ld hl,0e1d0h		;8789   ; borde derecho en cada linea
	ld a,(hl)			;878c
	add a,004h		;878d
	ret			;878f

; ----------------------------------------------------------------------
; DATOS fig_punto: De lejos, un punto
;   0x8790..0x8796  (6 bytes)
DATA_fig_punto:
	defb 001h,001h	; 8790
	defb 000h	; 8792
	defb 000h	; 8793
	defb 000h,005h	; 8794

; ----------------------------------------------------------------------
; DATOS fig_playa_1: Etapa 2, un arbusto, tamano 1: sprites y pasos; Y, X y
;   parejas de dibujo y color
;   0x8796..0x87a0  (10 bytes)
DATA_fig_playa_1:
	defb 002h,001h	; 8796
	defb 000h,000h	; 8798
	defb 000h,000h	; 879a
	defb 0e4h,002h,0f4h,00ch	; 879c

; ----------------------------------------------------------------------
; DATOS fig_playa_2: Etapa 2, un arbusto, tamano 2: sprites y pasos; Y, X y
;   parejas de dibujo y color
;   0x87a0..0x87aa  (10 bytes)
DATA_fig_playa_2:
	defb 002h,001h	; 87a0
	defb 000h,000h	; 87a2
	defb 000h,000h	; 87a4
	defb 0e0h,002h,0f0h,00ch	; 87a6

; ----------------------------------------------------------------------
; DATOS fig_playa_3: Etapa 2, un arbusto, tamano 3: sprites y pasos; Y, X y
;   parejas de dibujo y color
;   0x87aa..0x87b4  (10 bytes)
DATA_fig_playa_3:
	defb 002h,001h	; 87aa
	defb 000h,000h	; 87ac
	defb 000h,000h	; 87ae
	defb 0dch,002h,0ech,00ch	; 87b0

; ----------------------------------------------------------------------
; DATOS fig_playa_4: Etapa 2, un arbusto, tamano 4: sprites y pasos; Y, X y
;   parejas de dibujo y color
;   0x87b4..0x87be  (10 bytes)
DATA_fig_playa_4:
	defb 002h,001h	; 87b4
	defb 000h,000h	; 87b6
	defb 000h,000h	; 87b8
	defb 0d8h,002h,0e8h,00ch	; 87ba

; ----------------------------------------------------------------------
; DATOS fig_valle_1: Etapa 3, un cactus, tamano 1: sprites y pasos; Y, X y
;   parejas de dibujo y color
;   0x87be..0x87c8  (10 bytes)
DATA_fig_valle_1:
	defb 002h,001h	; 87be
	defb 000h,000h	; 87c0
	defb 000h,000h	; 87c2
	defb 0e8h,002h,0fch,001h	; 87c4

; ----------------------------------------------------------------------
; DATOS fig_valle_2: Etapa 3, un cactus, tamano 2: sprites y pasos; Y, X y
;   parejas de dibujo y color
;   0x87c8..0x87d2  (10 bytes)
DATA_fig_valle_2:
	defb 002h,001h	; 87c8
	defb 000h,000h	; 87ca
	defb 000h,000h	; 87cc
	defb 0e4h,002h,0f8h,001h	; 87ce

; ----------------------------------------------------------------------
; DATOS fig_valle_3: Etapa 3, un cactus, tamano 3: sprites y pasos; Y, X y
;   parejas de dibujo y color
;   0x87d2..0x87dc  (10 bytes)
DATA_fig_valle_3:
	defb 002h,001h	; 87d2
	defb 000h,000h	; 87d4
	defb 000h,000h	; 87d6
	defb 0e0h,002h,0f4h,001h	; 87d8

; ----------------------------------------------------------------------
; DATOS fig_valle_4: Etapa 3, un cactus, tamano 4: sprites y pasos; Y, X y
;   parejas de dibujo y color
;   0x87dc..0x87ee  (18 bytes)
DATA_fig_valle_4:
	defb 004h,001h	; 87dc
	defb 0f0h,000h,0f0h,000h	; 87de
	defb 000h,000h,000h,000h	; 87e2
	defb 0d8h,002h,0dch,002h,0ech,001h,0f0h,001h	; 87e6  ........

; ----------------------------------------------------------------------
; DATOS fig_noche_1: Etapa 4, farola de la izquierda, tamano 1: sprites y
;   pasos; Y, X y parejas de dibujo y color
;   0x87ee..0x87f8  (10 bytes)
DATA_fig_noche_1:
	defb 002h,001h	; 87ee
	defb 008h,0f8h	; 87f0
	defb 000h,000h	; 87f2
	defb 0e4h,00fh,0ech,00bh	; 87f4

; ----------------------------------------------------------------------
; DATOS fig_noche_2: Etapa 4, farola de la izquierda, tamano 2: sprites y
;   pasos; Y, X y parejas de dibujo y color
;   0x87f8..0x880a  (18 bytes)
DATA_fig_noche_2:
	defb 004h,001h	; 87f8
	defb 008h,000h,0f8h,0e8h	; 87fa
	defb 000h,000h,000h,000h	; 87fe
	defb 0e4h,00fh,0e4h,00fh,0e4h,00fh,0e8h,00bh	; 8802  ........

; ----------------------------------------------------------------------
; DATOS fig_noche_3: Etapa 4, farola de la izquierda, tamano 3: sprites y
;   pasos; Y, X y parejas de dibujo y color
;   0x880a..0x881c  (18 bytes)
DATA_fig_noche_3:
	defb 004h,001h	; 880a
	defb 000h,0f0h,0e0h,0e0h	; 880c
	defb 000h,000h,000h,000h	; 8810
	defb 0d8h,00fh,0d8h,00fh,0e0h,00bh,0e0h,00bh	; 8814  ........

; ----------------------------------------------------------------------
; DATOS fig_noche_4: Etapa 4, farola de la izquierda, tamano 4: sprites y
;   pasos; Y, X y parejas de dibujo y color
;   0x881c..0x882e  (18 bytes)
DATA_fig_noche_4:
	defb 004h,001h	; 881c
	defb 000h,0f0h,0e0h,0d1h	; 881e
	defb 000h,000h,000h,000h	; 8822
	defb 0d8h,00fh,0d8h,00fh,0d8h,00fh,0dch,00bh	; 8826  ........

; ----------------------------------------------------------------------
; DATOS fig_circuito_1: Etapas 1 y 5, un poste, tamano 1: sprites y pasos; Y,
;   X y parejas de dibujo y color
;   0x882e..0x8838  (10 bytes)
DATA_fig_circuito_1:
	defb 002h,001h	; 882e
	defb 000h,000h	; 8830
	defb 000h,000h	; 8832
	defb 0dch,00bh,0ech,00eh	; 8834

; ----------------------------------------------------------------------
; DATOS fig_circuito_2: Etapas 1 y 5, un poste, tamano 2: sprites y pasos; Y,
;   X y parejas de dibujo y color
;   0x8838..0x8842  (10 bytes)
DATA_fig_circuito_2:
	defb 002h,001h	; 8838
	defb 000h,000h	; 883a
	defb 000h,000h	; 883c
	defb 0e0h,00bh,0f0h,00eh	; 883e

; ----------------------------------------------------------------------
; DATOS fig_circuito_3: Etapas 1 y 5, un poste, tamano 3: sprites y pasos; Y,
;   X y parejas de dibujo y color
;   0x8842..0x8854  (18 bytes)
DATA_fig_circuito_3:
	defb 004h,001h	; 8842
	defb 000h,000h,0f8h,0f8h	; 8844
	defb 000h,000h,000h,000h	; 8848
	defb 0e8h,00bh,0f8h,00eh,0e4h,00bh,0f4h,00eh	; 884c  ........

; ----------------------------------------------------------------------
; DATOS fig_circuito_4: Etapas 1 y 5, un poste, tamano 4: sprites y pasos; Y,
;   X y parejas de dibujo y color
;   0x8854..0x8866  (18 bytes)
DATA_fig_circuito_4:
	defb 004h,001h	; 8854
	defb 000h,000h,0f0h,0f0h	; 8856
	defb 000h,000h,000h,000h	; 885a
	defb 0e8h,00bh,0f8h,00eh,0e4h,00bh,0f4h,00eh	; 885e  ........

; ----------------------------------------------------------------------
; DATOS fig_cartel_izq_1: Cartel con flecha a la derecha, para el lado
;   izquierdo, tamano 1: sprites y pasos; Y, X y parejas de dibujo y color
;   0x8866..0x8870  (10 bytes)
DATA_fig_cartel_izq_1:
	defb 002h,001h	; 8866
	defb 000h,000h	; 8868
	defb 000h,000h	; 886a
	defb 0c8h,006h,0b8h,00fh	; 886c

; ----------------------------------------------------------------------
; DATOS fig_cartel_izq_2: Cartel con flecha a la derecha, para el lado
;   izquierdo, tamano 2: sprites y pasos; Y, X y parejas de dibujo y color
;   0x8870..0x887a  (10 bytes)
DATA_fig_cartel_izq_2:
	defb 002h,001h	; 8870
	defb 000h,000h	; 8872
	defb 000h,000h	; 8874
	defb 0d4h,006h,0b4h,00fh	; 8876

; ----------------------------------------------------------------------
; DATOS fig_cartel_izq_3: Cartel con flecha a la derecha, para el lado
;   izquierdo, tamano 3: sprites y pasos; Y, X y parejas de dibujo y color
;   0x887a..0x8884  (10 bytes)
DATA_fig_cartel_izq_3:
	defb 002h,001h	; 887a
	defb 000h,000h	; 887c
	defb 000h,000h	; 887e
	defb 0d0h,006h,0b0h,00fh	; 8880

; ----------------------------------------------------------------------
; DATOS fig_cartel_izq_4: Cartel con flecha a la derecha, para el lado
;   izquierdo, tamano 4: sprites y pasos; Y, X y parejas de dibujo y color
;   0x8884..0x888e  (10 bytes)
DATA_fig_cartel_izq_4:
	defb 002h,001h	; 8884
	defb 000h,000h	; 8886
	defb 000h,000h	; 8888
	defb 0cch,006h,0ach,00fh	; 888a

; ----------------------------------------------------------------------
; DATOS fig_cartel_der_1: Cartel con flecha a la izquierda, para el lado
;   derecho, tamano 1: sprites y pasos; Y, X y parejas de dibujo y color
;   0x888e..0x8898  (10 bytes)
DATA_fig_cartel_der_1:
	defb 002h,001h	; 888e
	defb 000h,000h	; 8890
	defb 000h,000h	; 8892
	defb 0c8h,006h,0b8h,00fh	; 8894

; ----------------------------------------------------------------------
; DATOS fig_cartel_der_2: Cartel con flecha a la izquierda, para el lado
;   derecho, tamano 2: sprites y pasos; Y, X y parejas de dibujo y color
;   0x8898..0x88a2  (10 bytes)
DATA_fig_cartel_der_2:
	defb 002h,001h	; 8898
	defb 000h,000h	; 889a
	defb 000h,000h	; 889c
	defb 0c4h,006h,0b4h,00fh	; 889e

; ----------------------------------------------------------------------
; DATOS fig_cartel_der_3: Cartel con flecha a la izquierda, para el lado
;   derecho, tamano 3: sprites y pasos; Y, X y parejas de dibujo y color
;   0x88a2..0x88ac  (10 bytes)
DATA_fig_cartel_der_3:
	defb 002h,001h	; 88a2
	defb 000h,000h	; 88a4
	defb 000h,000h	; 88a6
	defb 0c0h,006h,0b0h,00fh	; 88a8

; ----------------------------------------------------------------------
; DATOS fig_cartel_der_4: Cartel con flecha a la izquierda, para el lado
;   derecho, tamano 4: sprites y pasos; Y, X y parejas de dibujo y color
;   0x88ac..0x88b6  (10 bytes)
DATA_fig_cartel_der_4:
	defb 002h,001h	; 88ac
	defb 000h,000h	; 88ae
	defb 000h,000h	; 88b0
	defb 0bch,006h,0ach,00fh	; 88b2

; ----------------------------------------------------------------------
; DATOS fig_noche_der_1: Etapa 4, farola de la derecha, tamano 1: sprites y
;   pasos; Y, X y parejas de dibujo y color
;   0x88b6..0x88c0  (10 bytes)
DATA_fig_noche_der_1:
	defb 002h,001h	; 88b6
	defb 008h,0f8h	; 88b8
	defb 000h,0f1h	; 88ba
	defb 0e4h,00fh,0fch,00bh	; 88bc

; ----------------------------------------------------------------------
; DATOS fig_noche_der_2: Etapa 4, farola de la derecha, tamano 2: sprites y
;   pasos; Y, X y parejas de dibujo y color
;   0x88c0..0x88d2  (18 bytes)
DATA_fig_noche_der_2:
	defb 004h,001h	; 88c0
	defb 008h,000h,0f8h,0e8h	; 88c2
	defb 000h,000h,000h,0f1h	; 88c6
	defb 0e4h,00fh,0e4h,00fh,0e4h,00fh,0f8h,00bh	; 88ca  ........

; ----------------------------------------------------------------------
; DATOS fig_noche_der_3: Etapa 4, farola de la derecha, tamano 3: sprites y
;   pasos; Y, X y parejas de dibujo y color
;   0x88d2..0x88e4  (18 bytes)
DATA_fig_noche_der_3:
	defb 004h,001h	; 88d2
	defb 000h,0f0h,0e0h,0e0h	; 88d4
	defb 000h,000h,0f2h,0f2h	; 88d8
	defb 0d8h,00fh,0d8h,00fh,0f4h,00bh,0f4h,00bh	; 88dc  ........

; ----------------------------------------------------------------------
; DATOS fig_noche_der_4: Etapa 4, farola de la derecha, tamano 4: sprites y
;   pasos; Y, X y parejas de dibujo y color
;   0x88e4..0x88f6  (18 bytes)
DATA_fig_noche_der_4:
	defb 004h,001h	; 88e4
	defb 000h,0f0h,0e0h,0d1h	; 88e6
	defb 000h,000h,000h,0f2h	; 88ea
	defb 0d8h,00fh,0d8h,00fh,0d8h,00fh,0f0h,00bh	; 88ee  ........

; ----------------------------------------------------------------------
; DATOS fig_meta_1: El cartel GOAL, tamano 1: sprites y pasos; Y, X y parejas
;   de dibujo y color
;   0x88f6..0x88fc  (6 bytes)
DATA_fig_meta_1:
	defb 001h,001h	; 88f6
	defb 000h	; 88f8
	defb 000h	; 88f9
	defb 0bch,00fh	; 88fa

; ----------------------------------------------------------------------
; DATOS fig_meta_2: El cartel GOAL, tamano 2: sprites y pasos; Y, X y parejas
;   de dibujo y color
;   0x88fc..0x8906  (10 bytes)
DATA_fig_meta_2:
	defb 002h,001h	; 88fc
	defb 000h,000h	; 88fe
	defb 000h,000h	; 8900
	defb 0cch,006h,0b8h,00fh	; 8902

; ----------------------------------------------------------------------
; DATOS fig_meta_3: El cartel GOAL, tamano 3: sprites y pasos; Y, X y parejas
;   de dibujo y color
;   0x8906..0x8910  (10 bytes)
DATA_fig_meta_3:
	defb 002h,001h	; 8906
	defb 000h,000h	; 8908
	defb 000h,000h	; 890a
	defb 0c8h,006h,0b4h,00fh	; 890c

; ----------------------------------------------------------------------
; DATOS fig_meta_4: El cartel GOAL, tamano 4: sprites y pasos; Y, X y parejas
;   de dibujo y color
;   0x8910..0x8922  (18 bytes)
DATA_fig_meta_4:
	defb 004h,001h	; 8910
	defb 0f0h,000h,0f0h,000h	; 8912
	defb 0fch,0fch,0fch,0fch	; 8916
	defb 0c0h,006h,0c4h,006h,0ach,00fh,0b0h,00fh	; 891a  ........

; ----------------------------------------------------------------------
; DATOS fig_puerta_lejos: La puerta de lejos
;   0x8922..0x8928  (6 bytes)
DATA_fig_puerta_lejos:
	defb 001h,001h	; 8922
	defb 000h	; 8924
	defb 000h	; 8925
	defb 000h,00fh	; 8926

; ----------------------------------------------------------------------
; DATOS fig_control_1: El cartel GO!, tamano 1: sprites y pasos; Y, X y
;   parejas de dibujo y color
;   0x8928..0x892e  (6 bytes)
DATA_fig_control_1:
	defb 001h,001h	; 8928
	defb 000h	; 892a
	defb 000h	; 892b
	defb 0bch,00fh	; 892c

; ----------------------------------------------------------------------
; DATOS fig_control_2: El cartel GO!, tamano 2: sprites y pasos; Y, X y
;   parejas de dibujo y color
;   0x892e..0x8938  (10 bytes)
DATA_fig_control_2:
	defb 002h,001h	; 892e
	defb 000h,000h	; 8930
	defb 000h,000h	; 8932
	defb 0cch,006h,0b8h,00fh	; 8934

; ----------------------------------------------------------------------
; DATOS fig_control_3: El cartel GO!, tamano 3: sprites y pasos; Y, X y
;   parejas de dibujo y color
;   0x8938..0x8942  (10 bytes)
DATA_fig_control_3:
	defb 002h,001h	; 8938
	defb 000h,000h	; 893a
	defb 000h,000h	; 893c
	defb 0c8h,006h,0b4h,00fh	; 893e

; ----------------------------------------------------------------------
; DATOS fig_control_4: El cartel GO!, tamano 4: sprites y pasos; Y, X y
;   parejas de dibujo y color
;   0x8942..0x8954  (18 bytes)
DATA_fig_control_4:
	defb 004h,001h	; 8942
	defb 0f0h,000h,0f0h,000h	; 8944
	defb 0fch,0fch,0fch,0fch	; 8948
	defb 0c0h,006h,0c4h,006h,0ach,00fh,0b0h,00fh	; 894c  ........

; ======================================================================
; CODIGO 0x8954..0x89b3  (95 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; =====  Hacia donde se tumban los rivales  =====
; ----------------------------------------------------------------------
tumba_rival:		; Los rivales se tumban al llegar a la curva
	ld (ix+001h),003h		;8954   ; repintar los dibujos una vez
	ld a,(0e031h)		;8958   ; clase del tramo
	cp 040h		;895b   ; eses y carteles, aparte
	jp nc,tumba_en_ese		;895d
	or a			;8960
	ret z			;8961
	cp 00fh		;8962   ; entrada en curva a la derecha
	jr c,tumba_rival_2		;8964
	cp 015h		;8966   ; a la izquierda
	jr nc,tumba_rival_1		;8968
	ld a,(0e035h)		;896a   ; linea por la que va el cambio de la carretera
	cp 010h		;896d   ; los primeros 16 avances
	jr nc,tumba_rival_2		;896f
	call cambio_llega		;8971   ; ha llegado ya el cambio a donde esta el rival?
	ld (ix+004h),002h		;8974   ; si no, sigue como estaba
	ret nc			;8978
	ld (ix+004h),000h		;8979   ; postura
	ret			;897d
tumba_rival_1:		; Salida de curva
	cp 02fh		;897e   ; clases 2F en adelante: ya no
	jr nc,tumba_rival_2		;8980
	ld a,(0e035h)		;8982   ; linea por la que va el cambio de la carretera
	cp 010h		;8985   ; los 16 primeros avances
	jr nc,tumba_rival_2		;8987
	call cambio_llega		;8989
	ld (ix+004h),001h		;898c   ; postura
	ret nc			;8990
	ld (ix+004h),000h		;8991   ; postura
	ret			;8995
tumba_rival_2:		; La postura de cada clase de tramo
	ld a,(0e031h)		;8996   ; clase del tramo
	ld c,a			;8999
	ld b,000h		;899a
	dec bc			;899c
	ld hl,089b3h		;899d   ; posturas
tumba_rival_3:		; De la tabla
	add hl,bc			;89a0
	ld a,(hl)			;89a1
	ld (ix+004h),a		;89a2   ; postura
	ret			;89a5
tumba_rival_4:		; Desde la clase 60
	ld a,(0e031h)		;89a6   ; clase del tramo
	sub 060h		;89a9
	ld c,a			;89ab
	ld b,000h		;89ac   ; BC = el indice
	ld hl,089f8h		;89ae   ; posturas carteles: Clases 60 a 74
	jr tumba_rival_3		;89b1

; ----------------------------------------------------------------------
; DATOS posturas: Por clase de tramo: 0 recto, 1 a la izquierda, 2 a la
;   derecha
;   0x89b3..0x89f8  (69 bytes)
DATA_posturas:
	defb 000h,002h,002h,002h,002h,002h,002h,001h,001h,001h,001h,001h,001h,002h,002h,002h	; 89b3  ................
	defb 002h,002h,002h,001h,001h,001h,001h,001h,001h,002h,002h,002h,002h,002h,002h,002h	; 89c3  ................
	defb 002h,002h,002h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,002h,002h,002h	; 89d3  ................
	defb 002h,002h,002h,001h,001h,001h,001h,001h,001h,002h,002h,002h,002h,002h,002h,001h	; 89e3  ................
	defb 001h,001h,001h,001h,001h	; 89f3

; ----------------------------------------------------------------------
; DATOS posturas_carteles: Clases 60 a 74
;   0x89f8..0x8a0d  (21 bytes)
DATA_posturas_carteles:
	defb 000h,002h,002h,002h,000h,001h,001h,001h,002h,002h,002h,002h,002h,002h,001h,001h,001h,001h,001h,001h,000h	; 89f8  .....................

; ======================================================================
; CODIGO 0x8a0d..0x8af0  (227 bytes)
; ======================================================================


tumba_en_ese:		; Eses de derecha a izquierda, segun por donde va el cambio
	cp 04bh		;8a0d   ; eses 40 a 4A
	jr nc,tumba_en_ese_4		;8a0f
	call cambio_llega		;8a11
	jr c,tumba_en_ese_2		;8a14
	ld a,(ix+015h)		;8a16   ; hacia donde iba tumbado
	cp 002h		;8a19   ; iba a la derecha?
	jr nz,tumba_en_ese_1		;8a1b   ; estaba al otro lado: se pone recto un momento
	ld (ix+004h),000h		;8a1d   ; postura
	call espera_postura		;8a21
	dec (ix+011h)		;8a24   ; jugador: clase de curva; rival: cuadros que se queda recto
	ret p			;8a27
tumba_en_ese_1:		; A la izquierda
	ld (ix+004h),001h		;8a28   ; postura
	ld (ix+015h),001h		;8a2c   ; hacia donde iba tumbado
	ld (ix+018h),000h		;8a30   ; ya cuenta los cuadros recto
	ret			;8a34
tumba_en_ese_2:		; Aun no ha llegado
	ld a,(ix+015h)		;8a35   ; hacia donde iba tumbado
	cp 001h		;8a38   ; iba a la izquierda?
	jr nz,tumba_en_ese_3		;8a3a
	ld (ix+004h),000h		;8a3c   ; postura
	call espera_postura		;8a40
	dec (ix+011h)		;8a43   ; jugador: clase de curva; rival: cuadros que se queda recto
	ret p			;8a46
tumba_en_ese_3:		; A la derecha
	ld (ix+004h),002h		;8a47   ; postura
	ld (ix+015h),002h		;8a4b   ; hacia donde iba tumbado
	ld (ix+018h),000h		;8a4f   ; ya cuenta los cuadros recto
	ret			;8a53
tumba_en_ese_4:		; Las de izquierda a derecha
	cp 060h		;8a54   ; y 4B a 5F
	jp nc,tumba_rival_4		;8a56
	call cambio_llega		;8a59
	jp c,tumba_en_ese_6		;8a5c
	ld a,(ix+015h)		;8a5f   ; hacia donde iba tumbado
	cp 001h		;8a62   ; iba a la izquierda?
	jr nz,tumba_en_ese_5		;8a64
	ld (ix+004h),000h		;8a66   ; postura
	call espera_postura		;8a6a
	dec (ix+011h)		;8a6d   ; jugador: clase de curva; rival: cuadros que se queda recto
	ret p			;8a70
tumba_en_ese_5:		; A la derecha
	ld (ix+004h),002h		;8a71   ; postura
	ld (ix+015h),002h		;8a75   ; hacia donde iba tumbado
	ld (ix+018h),000h		;8a79   ; ya cuenta los cuadros recto
	ret			;8a7d
tumba_en_ese_6:		; Aun no ha llegado
	ld a,(ix+015h)		;8a7e   ; hacia donde iba tumbado
	cp 002h		;8a81   ; iba a la derecha?
	jr nz,tumba_en_ese_7		;8a83
	ld (ix+004h),000h		;8a85   ; postura
	call espera_postura		;8a89
	dec (ix+011h)		;8a8c   ; jugador: clase de curva; rival: cuadros que se queda recto
	ret p			;8a8f
tumba_en_ese_7:		; A la izquierda
	ld (ix+004h),001h		;8a90   ; postura
	ld (ix+015h),001h		;8a94   ; hacia donde iba tumbado
	ld (ix+018h),000h		;8a98   ; ya cuenta los cuadros recto
	ret			;8a9c
cambio_llega:		; Con acarreo, el cambio de la carretera no ha llegado a la linea del rival
	ld hl,0e250h		;8a9d   ; el bit 7 del primero: el jugador va mas deprisa
	bit 7,(hl)		;8aa0   ; el jugador va mas deprisa?
	jr nz,cambio_llega_1		;8aa2
	ld a,(ix+00bh)		;8aa4   ; linea
	ld b,a			;8aa7
	ld hl,0e035h		;8aa8   ; linea por la que va el cambio de la carretera
	ld a,(hl)			;8aab
	add a,070h		;8aac   ; el cambio baja desde la linea 112
	cp b			;8aae   ; ha pasado del rival?
	ret c			;8aaf
	ld (ix+019h),000h		;8ab0   ; ya se sabe donde lo alcanzo
	ret			;8ab4
cambio_llega_1:		; Con el jugador mas rapido, se recuerda donde lo alcanzo
	ld a,(ix+019h)		;8ab5   ; ya se sabe donde lo alcanzo
	or a			;8ab8
	jr nz,cambio_llega_2		;8ab9
	ld a,(ix+00bh)		;8abb   ; linea
	ld b,a			;8abe
	ld hl,0e035h		;8abf   ; linea por la que va el cambio de la carretera
	ld a,(hl)			;8ac2
	add a,070h		;8ac3
	cp b			;8ac5   ; ha pasado del rival?
	ret nc			;8ac6
	ld (ix+01ah),a		;8ac7   ; linea en que lo alcanzo
	ld (ix+019h),001h		;8aca   ; ya se sabe donde lo alcanzo
	ret			;8ace
cambio_llega_2:		; Lo recordado
	ld a,(ix+00bh)		;8acf   ; linea
	ld b,a			;8ad2
	ld a,(ix+01ah)		;8ad3   ; linea en que lo alcanzo
	cp b			;8ad6   ; contra lo recordado
	ret			;8ad7
espera_postura:		; Cuantos cuadros se queda recto, por ventaja
	ld a,(ix+018h)		;8ad8   ; ya cuenta los cuadros recto
	or a			;8adb
	ret nz			;8adc
	call ventaja		;8add
	ld c,a			;8ae0
	ld b,000h		;8ae1   ; BC = el indice
	ld hl,espera_postura_1		;8ae3
	add hl,bc			;8ae6
	ld a,(hl)			;8ae7   ; cuantos cuadros
	ld (ix+011h),a		;8ae8   ; jugador: clase de curva; rival: cuadros que se queda recto
	ld (ix+018h),001h		;8aeb   ; ya cuenta los cuadros recto
espera_postura_1:		; Vuelta
	ret			;8aef

; ----------------------------------------------------------------------
; DATOS cuadros_postura: De 10 a 6
;   0x8af0..0x8af5  (5 bytes)
DATA_cuadros_postura:
	defb 00ah,009h,008h,007h,006h	; 8af0

; ======================================================================
; CODIGO 0x8af5..0x8b1e  (41 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; =====  Los choques  =====
; ----------------------------------------------------------------------
choca_rival:		; Mira si este rival toca al jugador
	ld a,(ix+00bh)		;8af5   ; linea
	cp 09ch		;8af8   ; solo entre las lineas 156
	ret c			;8afa
	cp 0b4h		;8afb   ; y 179
	ret nc			;8afd
	ld a,(ix+004h)		;8afe   ; postura
	add a,a			;8b01
	ld c,a			;8b02
	ld b,000h		;8b03   ; BC = el indice
	ld hl,08b1eh		;8b05   ; segun lo tumbado que vaya
	add hl,bc			;8b08
	ld a,(ix+009h)		;8b09   ; columna
	add a,(hl)			;8b0c   ; su primera columna
	ld b,a			;8b0d
	inc hl			;8b0e
	add a,(hl)			;8b0f   ; y la ultima
	ld hl,(0e03bh)		;8b10   ; donde empieza la moto a lo ancho
	cp l			;8b13   ; acaba antes de que empiece el jugador
	ret c			;8b14
	ld a,b			;8b15
	cp h			;8b16   ; o empieza despues de que acabe
	ret nc			;8b17
	ld hl,0e03dh		;8b18   ; ha chocado
	ld (hl),001h		;8b1b   ; choque
	ret			;8b1d

; ----------------------------------------------------------------------
; DATOS tocable_rival: Por postura: donde empieza y cuanto ocupa
;   0x8b1e..0x8b24  (6 bytes)
DATA_tocable_rival:
	defb 002h,00dh	; 8b1e
	defb 0f5h,00eh	; 8b20
	defb 00eh,00eh	; 8b22

; ======================================================================
; CODIGO 0x8b24..0x8b57  (51 bytes)
; ======================================================================


choca_borde:		; Mira si este objeto del borde toca al jugador
	ld a,(ix+00bh)		;8b24   ; linea
	cp 098h		;8b27   ; entre las lineas 152
	ret c			;8b29
	cp 0b8h		;8b2a   ; y 183
	ret nc			;8b2c
	ld a,(0e05eh)		;8b2d   ; el objeto del borde es un cartel o una puerta
	or a			;8b30
	jr z,choca_borde_1		;8b31   ; cartel o paisaje
	ld a,006h		;8b33   ; los carteles y las puertas, 12 columnas
	jr choca_borde_2		;8b35
choca_borde_1:		; El paisaje, segun la etapa
	ld a,(0e015h)		;8b37   ; etapa, de 1 a 5
choca_borde_2:		; Donde empieza y cuanto ocupa
	add a,a			;8b3a
	ld c,a			;8b3b
	ld b,000h		;8b3c   ; BC = el indice
	ld hl,08b55h		;8b3e
	add hl,bc			;8b41
	ld a,(ix+009h)		;8b42   ; columna
	add a,(hl)			;8b45   ; su primera columna
	ld b,a			;8b46
	inc hl			;8b47
	add a,(hl)			;8b48   ; y la ultima
	ld hl,(0e03bh)		;8b49   ; donde empieza la moto a lo ancho
	cp l			;8b4c   ; acaba antes de que empiece el jugador
	ret c			;8b4d
	ld a,b			;8b4e
	cp h			;8b4f   ; o empieza despues de que acabe
	ret nc			;8b50
	ld hl,0e03dh		;8b51   ; ha chocado
	ld (hl),001h		;8b54   ; choque
	ret			;8b56

; ----------------------------------------------------------------------
; DATOS tocable_borde: Etapas 1 a 5 y, el ultimo, los carteles
;   0x8b57..0x8b63  (12 bytes)
DATA_tocable_borde:
	defb 000h,004h	; 8b57
	defb 000h,00ch	; 8b59
	defb 000h,00dh	; 8b5b
	defb 000h,002h	; 8b5d
	defb 000h,004h	; 8b5f
	defb 000h,00ch	; 8b61

; ======================================================================
; CODIGO 0x8b63..0x8cae  (331 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; =====  Estado 5: fin de la partida  =====
; ----------------------------------------------------------------------
estado_fin:		; GAME OVER, la melodia y al rotulo
	exx			;8b63
	bit 7,(hl)		;8b64
	ld bc,0003ch		;8b66   ; un segundo, si ya estaba puesto
	jr nz,fin_2		;8b69
	ld bc,00438h		;8b6b   ; 1080 cuadros
	set 7,(hl)		;8b6e
	xor a			;8b70
	ld (0e062h),a		;8b71   ; hay rivales
	ld a,(0e015h)		;8b74   ; etapa, de 1 a 5
	cp 004h		;8b77   ; la noche
	ld a,001h		;8b79   ; de noche, con otras letras
	jr nz,fin_1		;8b7b
	ld a,00ch		;8b7d   ; letrero 12
fin_1:		; El letrero y la melodia
	ld (0e067h),a		;8b7f   ; letrero que hay que pintar
	ld a,089h		;8b82   ; la melodia del fin
	ld (0e300h),a		;8b84   ; melodia que se pide; 81, el sonido de la partida
fin_2:		; Espera, o un boton
	ei			;8b87
	ld a,001h		;8b88
	call pide_y_espera		;8b8a   ; espera al cuadro siguiente
	ld a,(0e003h)		;8b8d   ; botones recien pulsados
	and 030h		;8b90   ; un boton la corta
	jr nz,fin_3		;8b92
	dec bc			;8b94
	ld a,b			;8b95   ; cuenta larga
	or c			;8b96
	jr nz,fin_2		;8b97
fin_3:		; La mejor puntuacion, y al rotulo de Sega
	call mira_record		;8b99
	call apaga_pantalla		;8b9c
	xor a			;8b9f
	ld (0e013h),a		;8ba0   ; estado; bit 7, ya se ha entrado
	ret			;8ba3

; ----------------------------------------------------------------------
; =====  Estado 4: la meta  =====
; ----------------------------------------------------------------------
estado_meta:		; CONGRATULATIONS!, los puntos del tiempo que sobra y el recorrido siguiente
	ld a,001h		;8ba4
	ld (0e06dh),a		;8ba6   ; no es la meta
	ld a,002h		;8ba9   ; letrero 2
	ld (0e067h),a		;8bab   ; letrero que hay que pintar
	ld bc,00030h		;8bae   ; 48 cuadros de carretera
	ld a,088h		;8bb1   ; la misma melodia que el rotulo
	ld (0e300h),a		;8bb3   ; melodia que se pide; 81, el sonido de la partida
meta_1:		; La carretera sigue hasta parar la moto
	ld a,001h		;8bb6
	call pide_y_espera		;8bb8   ; espera al cuadro siguiente
	push bc			;8bbb
	call avanza_tramo		;8bbc
	call 0ec7eh		;8bbf   ; pinta_bordes (5a19)
	pop bc			;8bc2
	dec bc			;8bc3
	ld a,c			;8bc4   ; 48 veces
	or b			;8bc5
	jr nz,meta_1		;8bc6
	ld a,(0e04ch)		;8bc8   ; sobra tiempo?
	or a			;8bcb
	jr nz,meta_3		;8bcc
meta_2:		; Espera a que la moto se pare
	ld a,001h		;8bce
	call pide_y_espera		;8bd0   ; espera al cuadro siguiente
	ld hl,(0e046h)		;8bd3   ; velocidad en km/h
	ld a,l			;8bd6
	or h			;8bd7
	jr nz,meta_2		;8bd8
	jr meta_6		;8bda
meta_3:		; Medio segundo
	ld b,01eh		;8bdc   ; 30 cuadros
L_8BDE:
	ld a,001h		;8bde
	call pide_y_espera		;8be0   ; espera al cuadro siguiente
	djnz L_8BDE		;8be3
	ld hl,0e04ch		;8be5   ; segundos que quedan
meta_4:		; Un segundo del reloj
	push hl			;8be8
	ld b,008h		;8be9
meta_5:		; Ocho cuadros
	ld a,001h		;8beb
	call pide_y_espera		;8bed   ; espera al cuadro siguiente
	djnz meta_5		;8bf0
	ld l,005h		;8bf2   ; 100 puntos (1000 en el marcador)
	call suma_puntos		;8bf4
	ld a,08ch		;8bf7   ; un pitido
	ld (0e300h),a		;8bf9   ; melodia que se pide; 81, el sonido de la partida
	pop hl			;8bfc
	dec (hl)			;8bfd   ; un segundo menos
	jr nz,meta_4		;8bfe
meta_6:		; Dos segundos
	ld b,078h		;8c00   ; 120 cuadros
L_8C02:
	ld a,001h		;8c02
	call pide_y_espera		;8c04   ; espera al cuadro siguiente
	djnz L_8C02		;8c07
	ld a,003h		;8c09   ; "CHALLENGE THE NEXT COURSE"
	ld (0e067h),a		;8c0b   ; letrero que hay que pintar
meta_7:		; La moto parada
	ld a,001h		;8c0e
	call pide_y_espera		;8c10   ; espera al cuadro siguiente
	ld hl,(0e046h)		;8c13   ; velocidad en km/h
	ld a,l			;8c16
	or h			;8c17
	jr nz,meta_7		;8c18
	ld b,0b4h		;8c1a   ; 180 cuadros
meta_8:		; Tres segundos
	ld a,001h		;8c1c
	call pide_y_espera		;8c1e   ; espera al cuadro siguiente
	djnz meta_8		;8c21
	ld a,004h		;8c23   ; letrero 4: borra
	ld (0e067h),a		;8c25   ; letrero que hay que pintar
	ld hl,0e029h		;8c28   ; recorrido, de 0 a 7
	ld a,(hl)			;8c2b
	inc a			;8c2c
	cp 008h		;8c2d   ; ocho recorridos
	jr c,meta_recorrido		;8c2f
	ld a,(0e00eh)		;8c31   ; y luego el nivel siguiente
	inc a			;8c34
	cp 003h		;8c35   ; despues del tercero se repite
	jr c,meta_nivel		;8c37
	ld a,(0e069h)		;8c39   ; con dos segundos menos en cada control
	sub 002h		;8c3c   ; dos segundos
	cp 028h		;8c3e   ; pero nunca menos de 40
	jr c,meta_primero		;8c40
	ld (0e069h),a		;8c42   ; segundos de premio en cada control
	jr meta_primero		;8c45
meta_nivel:		; Nivel siguiente
	ld (0e00eh),a		;8c47   ; nivel, de 0 a 2; bit 7, repintar
meta_primero:		; Desde el primer recorrido
	xor a			;8c4a
meta_recorrido:		; El recorrido nuevo
	ld (hl),a			;8c4b
	ld a,046h		;8c4c   ; 70 segundos que no llegan a verse: 0x4C37 vuelve a poner 50
	ld (0e04ch),a		;8c4e   ; segundos que quedan
	ld a,001h		;8c51
	call pide_y_espera		;8c53   ; espera al cuadro siguiente
	xor a			;8c56   ; las variables de la moto y de la carretera
	ld hl,0e100h		;8c57   ; los sprites
	ld de,0e101h		;8c5a   ; el byte siguiente
	ld bc,0007fh		;8c5d   ; 127 bytes
	ld (hl),a			;8c60
	ldir		;8c61
	ld hl,0e2a0h		;8c63   ; los dos objetos del borde
	ld (hl),a			;8c66
	ld hl,0e2c0h		;8c67   ; el segundo objeto del borde
	ld (hl),a			;8c6a
	ld l,a			;8c6b
	ld h,a			;8c6c
	ld (0e05ch),hl		;8c6d   ; avance que aun no se ha descontado
	ld (0e033h),a		;8c70   ; ya hay tramo puesto
	ld (0e02ah),a		;8c73   ; por donde va el recorrido
	ld (0e22fh),a		;8c76   ; marcha: 0 corta, 1 media, 2 larga
	ld (0e23bh),a		;8c79   ; nota del motor
	ld a,001h		;8c7c   ; etapa 1
	ld (0e015h),a		;8c7e   ; etapa, de 1 a 5
	ld a,003h		;8c81   ; estado 3, a jugar
	ld (0e013h),a		;8c83   ; estado; bit 7, ya se ha entrado
	ret			;8c86

; ----------------------------------------------------------------------
; =====  Los letreros  =====
; ----------------------------------------------------------------------
pinta_letrero:		; Si 0xE067 pide un letrero, lo escribe
	ld hl,0e067h		;8c87   ; letrero que hay que pintar
	ld a,(hl)			;8c8a
	or a			;8c8b
	ret z			;8c8c
	ld (hl),000h		;8c8d   ; pedido atendido
	ld h,(hl)			;8c8f
	ld l,a			;8c90   ; cuatro bytes por letrero
	add hl,hl			;8c91   ; por cuatro
	add hl,hl			;8c92   ; por cuatro
	ld de,08caah		;8c93
	add hl,de			;8c96
	ld e,(hl)			;8c97   ; donde
	inc hl			;8c98
	ld d,(hl)			;8c99
	inc hl			;8c9a
	ld a,(hl)			;8c9b   ; y que dice
	inc hl			;8c9c
	ld h,(hl)			;8c9d   ; y alto
	ld l,a			;8c9e
	ld bc,(00007h)		;8c9f   ; el puerto del VDP que dice la BIOS
	call 0ec00h		;8ca3   ; pon_direccion (42b7)
pinta_letrero_1:		; Hasta un cero
	ld a,(hl)			;8ca6   ; un caracter
	or a			;8ca7
	ret z			;8ca8
	out (c),a		;8ca9   ; a la VRAM
	inc hl			;8cab
	jr pinta_letrero_1		;8cac

; ----------------------------------------------------------------------
; DATOS tabla_letreros: Doce letreros: donde y que
;   0x8cae..0x8cde  (48 bytes)
DATA_tabla_letreros:
	defw 078ebh,08cdeh	; 8cae  -> 0x78eb DATA_letrero_fin
	defw 078e8h,08ce8h	; 8cb2  -> 0x78e8 DATA_letrero_meta
	defw 078e3h,08cf9h	; 8cb6  -> 0x78e3 DATA_letrero_siguiente
	defw 078e0h,08d13h	; 8cba  -> 0x78e0 DATA_letrero_blanco
	defw 078e6h,08d34h	; 8cbe  -> 0x78e6 DATA_letrero_etapa_1
	defw 078e6h,08d48h	; 8cc2  -> 0x78e6 DATA_letrero_etapa_2
	defw 078e3h,08d5ch	; 8cc6  -> 0x78e3 DATA_letrero_etapa_3
	defw 078e5h,08d78h	; 8cca  -> 0x78e5 DATA_letrero_etapa_4
	defw 078e6h,08d8fh	; 8cce  -> 0x78e6 DATA_letrero_etapa_5
	defw 078e3h,08d18h	; 8cd2
	defw 078e3h,08da4h	; 8cd6  -> 0x78e3 DATA_letrero_blanco_noche
	defw 078ebh,08dc0h	; 8cda  -> 0x78eb DATA_letrero_fin_noche

; ----------------------------------------------------------------------
; DATOS letrero_fin: "GAME OVER"
;   0x8cde..0x8ce8  (10 bytes)
DATA_letrero_fin:
	defb 047h,041h,04dh,045h,021h,04fh,056h,045h,052h,000h	; 8cde  GAME!OVER.

; ----------------------------------------------------------------------
; DATOS letrero_meta: "CONGRATULATIONS!"
;   0x8ce8..0x8cf9  (17 bytes)
DATA_letrero_meta:
	defb 043h,04fh,04eh,047h,052h,041h,054h,055h,04ch,041h,054h,049h,04fh,04eh,053h,071h,000h	; 8ce8  CONGRATULATIONSq.

; ----------------------------------------------------------------------
; DATOS letrero_siguiente: "CHALLENGE THE NEXT COURSE"
;   0x8cf9..0x8d13  (26 bytes)
DATA_letrero_siguiente:
	defb 043h,048h,041h,04ch,04ch,045h,04eh,047h,045h,021h,054h,048h,045h,021h,04eh,045h,058h,054h,021h,043h,04fh,055h,052h,053h,045h,000h	; 8cf9  CHALLENGE!THE!NEXT!COURSE.

; ----------------------------------------------------------------------
; DATOS letrero_blanco: Espacios
;   0x8d13..0x8d34  (33 bytes)
DATA_letrero_blanco:
	defb 021h,021h,021h,021h,021h	; 8d13
	defb 021h,021h,021h,021h,021h,021h,021h,021h,021h,021h,021h,021h,021h,021h,021h,021h,021h,021h,021h,021h,021h,021h,021h,021h,021h,021h,021h,000h	; 8d18  !!!!!!!!!!!!!!!!!!!!!!!!!!!.

; ----------------------------------------------------------------------
; DATOS letrero_etapa_1: "1st STAGE -CIRCUIT-"
;   0x8d34..0x8d48  (20 bytes)
DATA_letrero_etapa_1:
	defb 031h,069h,06ah,021h,053h,054h,041h,047h,045h,021h,070h,043h,049h,052h,043h,055h,049h,054h,070h,000h	; 8d34  1ij!STAGE!pCIRCUITp.

; ----------------------------------------------------------------------
; DATOS letrero_etapa_2: "2nd STAGE -SEASIDE-"
;   0x8d48..0x8d5c  (20 bytes)
DATA_letrero_etapa_2:
	defb 032h,06bh,06ch,021h,053h,054h,041h,047h,045h,021h,070h,053h,045h,041h,053h,049h,044h,045h,070h,000h	; 8d48  2kl!STAGE!pSEASIDEp.

; ----------------------------------------------------------------------
; DATOS letrero_etapa_3: "3rd STAGE -MONUMENT VALLEY-"
;   0x8d5c..0x8d78  (28 bytes)
DATA_letrero_etapa_3:
	defb 033h,06dh,06ch,021h,053h,054h,041h,047h,045h,021h,070h,04dh,04fh,04eh,055h,04dh,045h,04eh,054h,021h,056h,041h,04ch,04ch,045h,059h,070h,000h	; 8d5c  3ml!STAGE!pMONUMENT!VALLEYp.

; ----------------------------------------------------------------------
; DATOS letrero_etapa_4: "4th STAGE -CITY NIGHT-" con las letras de noche
;   0x8d78..0x8d8f  (23 bytes)
DATA_letrero_etapa_4:
	defb 07eh,08eh,08fh,020h,08ah,08bh,080h,083h,082h,020h,07fh,081h,085h,08bh,08dh,020h,087h,085h,083h,084h,08bh,07fh,000h	; 8d78  ~.. ..... ..... .......

; ----------------------------------------------------------------------
; DATOS letrero_etapa_5: "LAST STAGE -CIRCUIT-"
;   0x8d8f..0x8da4  (21 bytes)
DATA_letrero_etapa_5:
	defb 04ch,041h,053h,054h,021h,053h,054h,041h,047h,045h,021h,070h,043h,049h,052h,043h,055h,049h,054h,070h,000h	; 8d8f  LAST!STAGE!pCIRCUITp.

; ----------------------------------------------------------------------
; DATOS letrero_blanco_noche: Cielo de noche
;   0x8da4..0x8dc0  (28 bytes)
DATA_letrero_blanco_noche:
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,000h	; 8da4                             .

; ----------------------------------------------------------------------
; DATOS letrero_fin_noche: "GAME OVER" con las letras de noche
;   0x8dc0..0x8dca  (10 bytes)
DATA_letrero_fin_noche:
	defb 083h,080h,086h,082h,020h,088h,08ch,082h,089h,000h	; 8dc0  .... .....

; ----------------------------------------------------------------------
; DATOS restos_8dca: Tres bytes que son un "jp 8EEC" al que no llega nadie
;   0x8dca..0x8dcd  (3 bytes)
DATA_restos_8dca:
	defb 0c3h,0ech,08eh	; 8dca

; ======================================================================
; CODIGO 0x8dcd..0x90e7  (794 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; =====  El sonido  =====
; ----------------------------------------------------------------------
sonido:		; Un cuadro de sonido: el de la partida o una melodia suelta
	ld a,(0e300h)		;8dcd   ; melodia que se pide; 81, el sonido de la partida
	cp 081h		;8dd0   ; 0x81: el de la partida
	jr z,sonido_partida		;8dd2
	call pide_melodia		;8dd4
	ld ix,0e30fh		;8dd7   ; voz 1: la musica, canal A
	ld b,003h		;8ddb   ; tres voces
	jp voces_melodia		;8ddd
sonido_partida:		; Musica, motor y efectos a la vez
	call pide_efecto		;8de0   ; un efecto nuevo?
	call motor		;8de3   ; la nota del motor
	ld a,(0e31dh)		;8de6   ; hay efecto en marcha?
	or a			;8de9
	jr z,sonido_partida_1		;8dea
	ld ix,0e36fh		;8dec   ; sus dos voces
	call voz_partida		;8df0
	ld ix,(0e30bh)		;8df3   ; segunda voz del efecto
	call voz_partida		;8df7
sonido_partida_1:		; Melodia, motor y acompanamiento
	ld ix,0e30fh		;8dfa   ; voz 1: la musica, canal A
	call voz_partida		;8dfe
	ld ix,0e32fh		;8e01   ; voz 2: el motor, canal C
	call voz_partida		;8e05
	ld ix,0e34fh		;8e08   ; voz 3: el acompanamiento, canal B
	call voz_partida		;8e0c
	ret			;8e0f
pide_efecto:		; Salta a la rutina que haya en 0xE301
	ld hl,(0e301h)		;8e10   ; rutina del efecto que empieza
	ld a,l			;8e13
	or h			;8e14   ; no hay nada pedido
	ret z			;8e15
	jp (hl)			;8e16
prioridad:		; C: que efectos en marcha mandan mas; B: la marca de este
	ld a,(0e308h)		;8e17   ; efectos en marcha
	and c			;8e1a   ; hay alguno que manda mas?
	jr z,prioridad_1		;8e1b
	pop af			;8e1d   ; no suena: se tira la vuelta
	jp efecto_quita		;8e1e
prioridad_1:		; Suena: apunta su marca
	or b			;8e21   ; junta la marca
	ld (0e308h),a		;8e22   ; efectos en marcha
	ld a,007h		;8e25   ; mezclador
	ld e,0b8h		;8e27   ; tres tonos, sin ruido
	call 00093h		;8e29   ; BIOS WRTPSG - Writes data to PSG-register
	ret			;8e2c
efecto_cruce:		; Un rival entra en la franja: suena, sin fin, hasta que salga
	ld bc,00003h		;8e2d   ; cede ante todos y no deja marca
	call prioridad		;8e30
	ld hl,09446h		;8e33   ; part entra a: Partitura
	ld de,0946fh		;8e36   ; part entra b: Partitura
	jp efecto_dos_tonos		;8e39
efecto_cruce_fin:		; Un rival sale de la franja: el sonido baja y se acaba
	ld bc,00003h		;8e3c   ; cede ante todos y no deja marca
	call prioridad		;8e3f
	ld hl,0979fh		;8e42   ; part sale a: Partitura
	ld de,097c0h		;8e45   ; part sale b: Partitura
	jr efecto_dos_tonos		;8e48
efecto_tierra:		; Un bote en la tierra
	ld bc,00102h		;8e4a   ; cede ante el choque y el control; marca 1
	call prioridad		;8e4d
	ld hl,09495h		;8e50   ; part tierra a: Partitura
	ld de,094b0h		;8e53   ; part tierra b: Partitura
	jr efecto_dos_tonos		;8e56
efecto_derrape:		; El chirrido
	ld bc,00102h		;8e58   ; igual; marca 1
	call prioridad		;8e5b
	ld hl,094cch		;8e5e   ; part derrape a: Partitura
	ld de,094e7h		;8e61   ; part derrape b: Partitura
	jr efecto_dos_tonos		;8e64
empieza_musica:		; La musica de la partida desde el principio
	ld hl,00001h		;8e66
	ld (0e319h),hl		;8e69   ; voz 1: lo que dura y la cuenta
	ld (0e339h),hl		;8e6c   ; voz 2: lo que dura y la cuenta
	ld (0e359h),hl		;8e6f   ; voz 3: lo que dura y la cuenta
	ld hl,096e4h		;8e72   ; la voz del canal A
	ld (0e312h),hl		;8e75   ; voz 1: su partitura
	ld de,002c0h		;8e78   ; el motor, en su nota mas grave
	ld (0e33eh),de		;8e7b   ; voz 2: periodo del motor
	ld bc,09535h		;8e7f   ; la voz del canal B
	ld (0e352h),bc		;8e82   ; voz 3: su partitura
	xor a			;8e86
	ld (0e31dh),a		;8e87   ; la voz 1, callada
	ld (0e33dh),a		;8e8a   ; la voz 2, callada
	jr efecto_pon_1		;8e8d
efecto_control:		; La campana al pasar el control
	ld bc,00200h		;8e8f   ; no cede ante nadie; marca 2
	call prioridad		;8e92
	xor a			;8e95   ; calla lo que quede de otros
	ld (0e381h),a		;8e96   ; voz 4: cuenta de repeticiones
	ld (0e3a1h),a		;8e99   ; voz 5: cuenta de repeticiones
	ld hl,09503h		;8e9c   ; part control a: Partitura
	ld de,0951ch		;8e9f   ; part control b: Partitura
	jr efecto_dos_tonos		;8ea2
efecto_choque:		; El choque, con ruido
	ld bc,00200h		;8ea4   ; no cede ante nadie; marca 2
	call prioridad		;8ea7
	ld a,007h		;8eaa   ; mezclador
	ld e,09ch		;8eac   ; ruido en el canal C
	call 00093h		;8eae   ; BIOS WRTPSG - Writes data to PSG-register
	ld hl,0976fh		;8eb1   ; part choque a: Partitura
	ld de,09785h		;8eb4   ; part choque b: Partitura
	ld (0e3b2h),de		;8eb7   ; voz 6: su partitura
	ld de,0e3afh		;8ebb   ; voz 6: el ruido
	jr efecto_pon		;8ebe
efecto_dos_tonos:		; Los efectos de dos tonos
	ld (0e392h),de		;8ec0   ; voz 5: su partitura
	ld de,0e38fh		;8ec4   ; voz 5: el efecto, segundo tono
efecto_pon:		; Primera voz del efecto
	ld (0e372h),hl		;8ec7   ; voz 4: su partitura
	ld a,080h		;8eca   ; la musica del canal A y el motor se callan mientras dure
	ld (0e31dh),a		;8ecc   ; la voz 1, callada
	ld (0e33dh),a		;8ecf   ; la voz 2, callada
efecto_pon_1:		; Segunda voz, y a empezar
	ld (0e30bh),de		;8ed2   ; segunda voz del efecto
	ld hl,00001h		;8ed6   ; un cuadro, y cuenta a cero
	ld (0e379h),hl		;8ed9   ; voz 4: lo que dura y la cuenta
	ld (0e399h),hl		;8edc   ; voz 5: lo que dura y la cuenta
	ld (0e3b9h),hl		;8edf   ; voz 6: lo que dura y la cuenta
	call calla_psg		;8ee2
efecto_quita:		; Pedido atendido
	ld hl,00000h		;8ee5   ; ya no hay pedido
	ld (0e301h),hl		;8ee8   ; rutina del efecto que empieza
	ret			;8eeb
prepara_voces:		; Las seis voces de la partida
	ld e,0b8h		;8eec   ; tres tonos
	ld a,007h		;8eee   ; mezclador
	call 00093h		;8ef0   ; BIOS WRTPSG - Writes data to PSG-register
	ld hl,0940fh		;8ef3   ; voces partida
	ld de,0e30fh		;8ef6   ; voz 1: la musica, canal A
	ld b,006h		;8ef9   ; seis de nueve bytes
	jp melodia_pon_2		;8efb
voz_partida:		; Un cuadro de una voz, en la partida
	ld a,(ix+00bh)		;8efe   ; cuadros que lleva
	inc a			;8f01   ; un cuadro mas
	ld (ix+00bh),a		;8f02   ; cuadros que lleva
	sub (ix+00ah)		;8f05   ; se ha acabado la nota?
	jp nz,voz_suena		;8f08
	ld e,(ix+003h)		;8f0b   ; por donde va la partitura
	ld d,(ix+004h)		;8f0e   ; por donde va, byte alto
voz_lee:		; Lee la partitura
	ld a,(de)			;8f11   ; lo siguiente de la partitura
	inc de			;8f12   ; de E0 en adelante, ordenes
	cp 0e0h		;8f13
	jp nc,voz_orden		;8f15
	bit 3,(ix+000h)		;8f18   ; bit 3: periodos sueltos en vez de notas
	jr nz,voz_suelta		;8f1c
	or a			;8f1e
	jp p,voz_empieza		;8f1f
	sub 080h		;8f22   ; una nota
	ld hl,09384h		;8f24   ; su periodo
	ld c,a			;8f27
	ld b,000h		;8f28
	add hl,bc			;8f2a   ; la entrada que toca
	add hl,bc			;8f2b   ; dos bytes por nota
	ld a,(hl)			;8f2c
	ld (ix+00fh),a		;8f2d   ; periodo
	inc hl			;8f30
	ld a,(hl)			;8f31
	ld (ix+010h),a		;8f32   ; periodo, byte alto
	jr voz_dura		;8f35
voz_suelta:		; El periodo, alto y bajo
	ld (ix+010h),a		;8f37   ; periodo, byte alto
	ld a,(de)			;8f3a
	inc de			;8f3b
	ld (ix+00fh),a		;8f3c   ; periodo
	bit 5,(ix+000h)		;8f3f   ; bit 5: y cuanto resbala
	jr z,voz_dura		;8f43
	ld a,(de)			;8f45
	inc de			;8f46
	ld (ix+011h),a		;8f47   ; cuanto resbala
voz_dura:		; Cuanto dura
	ld a,(de)			;8f4a   ; lo que dura
	inc de			;8f4b
voz_empieza:		; Guarda por donde va
	ld (ix+00ah),a		;8f4c   ; lo que dura la nota
	ld (ix+003h),e		;8f4f   ; por donde va la partitura
	ld (ix+004h),d		;8f52   ; por donde va, byte alto
	xor a			;8f55
	ld (ix+00dh),a		;8f56   ; paso de la envolvente
	ld (ix+00bh),a		;8f59   ; cuadros que lleva
	jp voz_suena		;8f5c
voz_orden:		; Que orden es
	cp 0e8h		;8f5f
	jr c,voz_orden_1		;8f61
	jr z,orden_no_resbala		;8f63
	cp 0f0h		;8f65
	jp z,orden_repite		;8f67
	cp 0eeh		;8f6a
	jr z,orden_vuelve		;8f6c
	cp 0edh		;8f6e
	jr z,orden_salta		;8f70
	cp 0f1h		;8f72
	jp z,orden_repite_b		;8f74
	cp 0efh		;8f77
	jr z,orden_vuelve_1		;8f79
	cp 0f2h		;8f7b
	jr z,orden_suelta		;8f7d
	cp 0f3h		;8f7f
	jr z,orden_notas		;8f81
	jp voz_suena		;8f83
voz_orden_1:		; De E0 a E7
	cp 0e2h		;8f86
	jr c,orden_llama		;8f88
	jr z,orden_volumen		;8f8a
	cp 0e3h		;8f8c
	jp z,orden_acaba		;8f8e
	cp 0e7h		;8f91
	jr z,orden_resbala		;8f93
	cp 0e5h		;8f95
	jr z,orden_envolvente		;8f97
	jp voz_suena		;8f99
orden_volumen:		; E2: volumen
	ld a,(de)			;8f9c   ; el dato de la orden
	ld (ix+008h),a		;8f9d   ; volumen
	inc de			;8fa0
	jp voz_lee		;8fa1
orden_resbala:		; E7: el periodo resbala
	set 5,(ix+000h)		;8fa4   ; marcas de la voz: 7 encendida, 5 resbala, 3 periodos sueltos
	jp voz_lee		;8fa8
orden_no_resbala:		; E8: ya no
	res 5,(ix+000h)		;8fab   ; marcas de la voz: 7 encendida, 5 resbala, 3 periodos sueltos
	jp voz_lee		;8faf
orden_suelta:		; F2: periodos sueltos
	set 3,(ix+000h)		;8fb2   ; marcas de la voz: 7 encendida, 5 resbala, 3 periodos sueltos
	jp voz_lee		;8fb6
orden_notas:		; F3: notas
	res 3,(ix+000h)		;8fb9   ; marcas de la voz: 7 encendida, 5 resbala, 3 periodos sueltos
	jp voz_lee		;8fbd
orden_envolvente:		; E5: envolvente
	ld a,(de)			;8fc0   ; el dato de la orden
	ld (ix+007h),a		;8fc1   ; envolvente
	inc de			;8fc4
	jp voz_lee		;8fc5
orden_salta:		; ED: sigue en otro sitio
	ex de,hl			;8fc8
	ld e,(hl)			;8fc9   ; DE = la palabra a la que apunta HL
	inc hl			;8fca
	ld d,(hl)			;8fcb
	jp voz_lee		;8fcc
orden_llama:		; E0 y E1: toca un trozo y vuelve
	ex de,hl			;8fcf
	ld e,(hl)			;8fd0   ; DE = la palabra a la que apunta HL
	inc hl			;8fd1
	ld d,(hl)			;8fd2
	inc hl			;8fd3
	cp 0e1h		;8fd4
	jr z,orden_llama_1		;8fd6
	ld (ix+014h),l		;8fd8   ; cada una guarda su vuelta
	ld (ix+015h),h		;8fdb   ; regreso de E0, byte alto
	jp voz_lee		;8fde
orden_llama_1:		; La de E1
	ld (ix+016h),l		;8fe1   ; regreso de E1
	ld (ix+017h),h		;8fe4   ; regreso de E1, byte alto
	jp voz_lee		;8fe7
orden_vuelve:		; EE: vuelve de E0
	ld e,(ix+014h)		;8fea   ; regreso de E0
	ld d,(ix+015h)		;8fed   ; regreso de E0, byte alto
	jp voz_lee		;8ff0
orden_vuelve_1:		; EF: vuelve de E1
	ld e,(ix+016h)		;8ff3   ; regreso de E1
	ld d,(ix+017h)		;8ff6   ; regreso de E1, byte alto
	jp voz_lee		;8ff9
orden_repite_b:		; F1: repite, segunda cuenta
	ld hl,00013h		;8ffc   ; contador 2 de la ficha
	jr orden_repite_1		;8fff
orden_repite:		; F0: repite, primera cuenta
	ld hl,00012h		;9001   ; contador 1 de la ficha
orden_repite_1:		; La cuenta
	push ix		;9004
	pop bc			;9006
	add hl,bc			;9007
	ld a,(hl)			;9008
	or a			;9009
	jr nz,orden_repite_2		;900a   ; empieza
	ld a,(de)			;900c   ; cuantas veces
	ld (hl),a			;900d
orden_repite_2:		; Una menos
	inc de			;900e
	dec (hl)			;900f   ; una menos
	jp nz,orden_salta		;9010   ; quedan
	inc de			;9013
	inc de			;9014
	jp voz_lee		;9015
orden_acaba:		; E3: se acaba el efecto
	call calla_psg		;9018
	ld a,(de)			;901b   ; que final
	ld hl,09350h		;901c   ; que marcas se quitan
	ld c,a			;901f
	ld b,000h		;9020
	add hl,bc			;9022   ; la entrada que toca
	ld a,(0e308h)		;9023   ; efectos en marcha
	and (hl)			;9026   ; quita su marca
	ld (0e308h),a		;9027   ; efectos en marcha
	xor a			;902a
	ld (0e31dh),a		;902b   ; la musica y el motor vuelven a oirse
	ld (0e33dh),a		;902e   ; la voz 2, callada
	pop hl			;9031   ; y no sigue con la voz
	ret			;9032
voz_suena:		; Manda la voz al PSG
	ld a,(ix+00eh)		;9033   ; callada por un efecto
	or a			;9036   ; callada por un efecto
	ret nz			;9037
	ld e,(ix+00fh)		;9038   ; periodo
	ld d,(ix+010h)		;903b   ; periodo, byte alto
	ld a,e			;903e   ; sin periodo: silencio
	or d			;903f   ; es cero?
	jr nz,voz_suena_1		;9040
	ld b,000h		;9042
	jp voz_volumen		;9044
voz_suena_1:		; Resbala?
	bit 5,(ix+000h)		;9047   ; marcas de la voz: 7 encendida, 5 resbala, 3 periodos sueltos
	jr z,voz_suena_4		;904b
	ld a,e			;904d
	ld c,(ix+011h)		;904e   ; con signo
	sub c			;9051   ; el periodo menos lo que resbala
	bit 7,c		;9052   ; hacia que lado
	jr z,voz_suena_2		;9054
	jr c,voz_suena_3		;9056
	inc d			;9058
	jr voz_suena_3		;9059
voz_suena_2:		; Hacia arriba
	jr nc,voz_suena_3		;905b
	dec d			;905d
voz_suena_3:		; El periodo nuevo
	ld e,a			;905e
	ld (ix+00fh),e		;905f   ; periodo
	ld (ix+010h),d		;9062   ; periodo, byte alto
voz_suena_4:		; Envolvente o volumen fijo
	ld a,(ix+007h)		;9065   ; envolvente
	or a			;9068
	jr z,voz_suena_5		;9069
	ld hl,097e2h		;906b   ; tabla envolventes: Once envolventes
	call lee_palabra_de_1		;906e
	call envolvente		;9071
	jr voz_suena_6		;9074
voz_suena_5:		; Volumen fijo
	ld a,(ix+008h)		;9076   ; volumen
	ld b,a			;9079
voz_suena_6:		; Los registros del tono
	ld a,(ix+001h)		;907a   ; registro del PSG
	call 00093h		;907d   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,(ix+001h)		;9080   ; registro del PSG
	cp 006h		;9083   ; el 6 es el ruido: un solo registro
	jr z,voz_volumen		;9085
	add a,001h		;9087   ; el registro alto del tono
	ld e,d			;9089
	call 00093h		;908a   ; BIOS WRTPSG - Writes data to PSG-register
voz_volumen:		; El registro del volumen
	ld a,(ix+001h)		;908d   ; registro del PSG
	cp 006h		;9090
	jr nz,voz_volumen_1		;9092
	ld a,004h		;9094   ; el ruido suena por el canal C
voz_volumen_1:		; 8, 9 o 10
	rrca			;9096
	add a,008h		;9097
	ld e,b			;9099
	call 00093h		;909a   ; BIOS WRTPSG - Writes data to PSG-register
	ret			;909d
motor:		; El motor: persigue su nota paso a paso y tiembla
	ld a,(0e304h)		;909e   ; cuenta de cuadros del motor
	inc a			;90a1   ; cuadro si, cuadro no
	ld (0e304h),a		;90a2   ; cuenta de cuadros del motor
	ld a,(0e23bh)		;90a5   ; nota del motor
	ld c,a			;90a8
	ld b,000h		;90a9   ; BC = el indice
	ld hl,090e7h		;90ab   ; el periodo de esa nota
	call lee_palabra_bc		;90ae
	ld a,(0e23ch)		;90b1   ; el motor va de golpe a su nota
	or a			;90b4
	jr z,motor_1		;90b5   ; hay que ir de golpe?
	xor a			;90b7
	ld (0e23ch),a		;90b8   ; el motor va de golpe a su nota
	jr motor_6		;90bb
motor_1:		; De uno en uno
	ld de,(0e33eh)		;90bd   ; voz 2: periodo del motor
	sbc hl,de		;90c1   ; la diferencia con la nota
	jr c,motor_2		;90c3
	jr z,motor_3		;90c5
	inc de			;90c7
	jr motor_3		;90c8
motor_2:		; Baja
	dec de			;90ca
motor_3:		; El nuevo
	ex de,hl			;90cb
	ld a,(0e304h)		;90cc   ; cuenta de cuadros del motor
	and 001h		;90cf   ; un cuadro 24 mas grave y el otro 24 mas agudo
	jr z,motor_4		;90d1
	ld de,00018h		;90d3   ; 24
	jr motor_5		;90d6
motor_4:		; Menos 24
	ld de,0ffe8h		;90d8   ; menos 24
motor_5:		; El temblor
	add hl,de			;90db
motor_6:		; Lo guarda en su voz
	ld (0e33eh),hl		;90dc   ; voz 2: periodo del motor
	ret			;90df
lee_palabra_bc:		; HL = palabra numero BC de la tabla HL
	add hl,bc			;90e0
	add hl,bc			;90e1
	ld a,(hl)			;90e2   ; el puntero, byte bajo
	inc hl			;90e3
	ld h,(hl)			;90e4   ; y alto
	ld l,a			;90e5
	ret			;90e6

; ----------------------------------------------------------------------
; DATOS periodos_motor: Del ralenti a la nota mas alta: 66 periodos
;   0x90e7..0x916b  (132 bytes)
DATA_periodos_motor:
	defw 002d4h,002c0h,002ach,00298h,00286h,00274h,00262h,00250h	; 90e7
	defw 00240h,0022eh,0021eh,00210h,00200h,001f2h,001e4h,001d6h	; 90f7
	defw 001c8h,001bch,001b0h,001a2h,00196h,0018ch,00180h,00176h	; 9107
	defw 0016ah,00160h,00156h,0014ch,00144h,0013ah,00130h,00128h	; 9117
	defw 00120h,00118h,00110h,00108h,00100h,000fah,000f2h,000ech	; 9127
	defw 000e4h,000deh,000d8h,000d2h,000cch,000c6h,000c0h,000bah	; 9137
	defw 000b6h,000b4h,000b0h,000aeh,000ach,000aah,000a6h,000a4h	; 9147
	defw 000a2h,000a0h,0009ch,0009ah,00098h,00098h,00096h,00096h	; 9157
	defw 00094h,00094h	; 9167

; ======================================================================
; CODIGO 0x916b..0x91a9  (62 bytes)
; ======================================================================


pide_melodia:		; Que melodia hay que empezar
	bit 7,a		;916b   ; cero no es ninguna
	jp z,para_melodia		;916d
	cp 094h		;9170   ; de 81 a 93
	jp nc,para_melodia		;9172
	sub 080h		;9175   ; la orden, desde cero
	ret z			;9177
	cp 008h		;9178   ; 88: el rotulo y la meta
	jr z,melodia_rotulo		;917a
	cp 009h		;917c   ; 89: fin de la partida
	jr z,melodia_fin		;917e
	cp 00ch		;9180   ; 8C: el pitido de los puntos
	jr z,melodia_pitido		;9182
	cp 00dh		;9184   ; 8D: el menu
	jr z,melodia_menu		;9186
	jp melodia_marcha		;9188
melodia_menu:		; La del menu
	ld hl,09a71h		;918b   ; melodia menu
	jr melodia_pon		;918e
melodia_pitido:		; El pitido
	ld hl,09a52h		;9190   ; melodia pitido
	jr melodia_pon		;9193
melodia_rotulo:		; La del rotulo
	ld hl,0989bh		;9195   ; melodia rotulo
	jr melodia_pon		;9198
melodia_fin:		; La del fin
	ld hl,09921h		;919a   ; melodia fin
melodia_pon:		; Prepara sus voces
	ld e,0b8h		;919d   ; tres tonos, sin ruido
	ld a,007h		;919f   ; mezclador
	call 00093h		;91a1   ; BIOS WRTPSG - Writes data to PSG-register
	ld de,0e30fh		;91a4   ; voz 1: la musica, canal A
	jr $+6		;91a7

; ----------------------------------------------------------------------
; DATOS restos_91a9: "jr 91CA; push bc; pop hl": nadie llega, el salto de
;   0x91A7 pasa por encima
;   0x91a9..0x91ad  (4 bytes)
DATA_restos_91a9:
	defb 018h,01fh,0c5h,0e1h	; 91a9

; ======================================================================
; CODIGO 0x91ad..0x92b0  (259 bytes)
; ======================================================================


melodia_pon_1:		; Cuantas voces
	ld b,(hl)			;91ad   ; el primer byte
	inc hl			;91ae
melodia_pon_2:		; Una voz: nueve bytes de la ROM y el resto a cero
	push bc			;91af
	ld bc,00009h		;91b0   ; 9 bytes
	ldir		;91b3   ; los nueve de la ROM
	ld a,020h		;91b5   ; la pila de la voz, vacia
	ld (de),a			;91b7   ; 0x20
	inc de			;91b8
	ld a,001h		;91b9   ; la primera nota, ya
	ld (de),a			;91bb   ; un cuadro
	inc de			;91bc
	xor a			;91bd
	ld b,015h		;91be
melodia_pon_3:		; Un cero
	ld (de),a			;91c0
	inc de			;91c1
	djnz melodia_pon_3		;91c2
	pop bc			;91c4
	djnz melodia_pon_2		;91c5
	call calla_psg		;91c7
melodia_marcha:		; Que no se vuelva a pedir
	ld a,080h		;91ca   ; atendida
	ld (0e300h),a		;91cc   ; melodia que se pide; 81, el sonido de la partida
	ret			;91cf
voces_melodia:		; Las B voces de una melodia
	push bc			;91d0
	bit 7,(ix+000h)		;91d1   ; marcas de la voz: 7 encendida, 5 resbala, 3 periodos sueltos
	call nz,voz_melodia		;91d5   ; solo las encendidas
	ld de,00020h		;91d8
	add ix,de		;91db
	pop bc			;91dd
	djnz voces_melodia		;91de
	ret			;91e0
voz_melodia:		; Un cuadro de una voz
	ld a,(ix+00bh)		;91e1   ; cuadros que lleva
	inc a			;91e4   ; un cuadro mas
	ld (ix+00bh),a		;91e5   ; cuadros que lleva
	sub (ix+00ah)		;91e8   ; lo que dura la nota
	call z,melodia_lee		;91eb
	bit 2,(ix+000h)		;91ee   ; marcas de la voz: 7 encendida, 5 resbala, 3 periodos sueltos
	jp z,voz_suena		;91f2
	ld b,00fh		;91f5   ; bit 2: no lo pone ninguna partitura
	jp voz_volumen		;91f7
lee_palabra_de_1:		; HL = palabra numero A, contando desde 1
	dec a			;91fa
	ld c,a			;91fb
	ld b,000h		;91fc
	add hl,bc			;91fe   ; la entrada que toca
	add hl,bc			;91ff
	ld a,(hl)			;9200   ; el puntero, byte bajo
	inc hl			;9201
	ld h,(hl)			;9202   ; y alto
	ld l,a			;9203
	ret			;9204
envolvente_repite:		; Un 0: vuelve al principio
	ld (ix+00dh),a		;9205   ; paso de la envolvente
envolvente:		; Volumen de este cuadro; en B
	push hl			;9208
	ld a,(ix+00dh)		;9209   ; paso de la envolvente
	srl a		;920c   ; dos pasos por byte
	push af			;920e
	ld c,a			;920f
	ld b,000h		;9210
	add hl,bc			;9212   ; la entrada que toca
	pop af			;9213
	ld a,(hl)			;9214   ; dos pasos
	pop hl			;9215
	jr c,envolvente_2		;9216
	rrca			;9218   ; el nibble alto
	rrca			;9219   ; entre ocho
	rrca			;921a
	rrca			;921b
	or a			;921c
	jr z,envolvente_repite		;921d   ; 0: otra vez desde el principio
	cp 010h		;921f   ; 1: se queda en el ultimo
	jr nz,envolvente_1		;9221
	dec (ix+00dh)		;9223   ; paso de la envolvente
	jr envolvente		;9226
envolvente_1:		; 2: silencio desde aqui
	cp 020h		;9228
	jr z,envolvente_3		;922a
envolvente_2:		; 15 deja el volumen de la voz; menos, lo baja
	inc (ix+00dh)		;922c   ; paso de la envolvente
	or 0f0h		;922f   ; con blanco por delante
	add a,(ix+008h)		;9231   ; volumen
	inc a			;9234   ; sin acarreo se ha pasado de callada
	jr c,envolvente_4		;9235
envolvente_3:		; Silencio
	xor a			;9237
envolvente_4:		; En B
	ld b,a			;9238
	ret			;9239
melodia_lee:		; Lee la partitura de una melodia
	ld e,(ix+003h)		;923a   ; por donde va la partitura
	ld d,(ix+004h)		;923d   ; por donde va, byte alto
L_9240:
	ld a,(de)			;9240   ; por aqui se vuelve de cada orden
	inc de			;9241
	cp 0e0h		;9242   ; de E0 en adelante, ordenes
	jp nc,melodia_orden		;9244
	bit 4,(ix+000h)		;9247   ; marcas de la voz: 7 encendida, 5 resbala, 3 periodos sueltos
	jp nz,melodia_suelta		;924b
	or a			;924e
	jp p,melodia_dura_2		;924f   ; menor de 80: solo dura
	sub 080h		;9252   ; una nota
	jr z,melodia_nota		;9254
	add a,(ix+005h)		;9256   ; mas lo que se transporte la voz
melodia_nota:		; Su periodo
	ld hl,09384h		;9259   ; periodos
	ld c,a			;925c
	ld b,000h		;925d
	add hl,bc			;925f   ; la entrada que toca
	add hl,bc			;9260
	ld a,(hl)			;9261
	ld (ix+00fh),a		;9262   ; periodo
	inc hl			;9265
	ld a,(hl)			;9266
	ld (ix+010h),a		;9267   ; periodo, byte alto
	bit 5,(ix+000h)		;926a   ; marcas de la voz: 7 encendida, 5 resbala, 3 periodos sueltos
	jr z,melodia_mira		;926e   ; sin resbalar
	ld a,(de)			;9270
	inc de			;9271
	ld (ix+011h),a		;9272   ; cuanto resbala
melodia_dura:		; Cuanto dura
	ld a,(de)			;9275   ; lo que dura
melodia_dura_1:		; Pasa al siguiente
	inc de			;9276
melodia_dura_2:		; Lo que dura
	ld (ix+00ah),a		;9277   ; lo que dura la nota
melodia_sigue:		; Guarda por donde va
	xor a			;927a
	ld (ix+00dh),a		;927b   ; paso de la envolvente
	ld (ix+003h),e		;927e   ; por donde va la partitura
	ld (ix+004h),d		;9281   ; por donde va, byte alto
	xor a			;9284
	ld (ix+00bh),a		;9285   ; cuadros que lleva
	ret			;9288
melodia_mira:		; Detras viene lo que dura, u otra nota
	ld a,(de)			;9289
	or a			;928a
	jp p,melodia_dura_1		;928b
	jr melodia_sigue		;928e
melodia_suelta:		; Bit 4: ninguna partitura lo usa
	ld (0e300h),a		;9290   ; melodia que se pide; 81, el sonido de la partida
	jp melodia_dura		;9293
melodia_orden:		; Una orden de E0 en adelante
	cp 0ech		;9296   ; EC: se queda parada
	ret z			;9298
	ld hl,regreso_orden		;9299   ; el regreso
	push hl			;929c
	and 01fh		;929d   ; 20 huecos
	ld hl,092b0h		;929f   ; tabla ordenes melodia: E0 a F2
	ld c,a			;92a2
	ld b,000h		;92a3
	add hl,bc			;92a5   ; la entrada que toca
	add hl,bc			;92a6
	ld a,(hl)			;92a7   ; el puntero, byte bajo
	inc hl			;92a8
	ld h,(hl)			;92a9   ; y alto
	ld l,a			;92aa
	jp (hl)			;92ab
regreso_orden:		; Aqui vuelven todas
	inc de			;92ac
	jp L_9240		;92ad

; ----------------------------------------------------------------------
; DATOS tabla_ordenes_melodia: E0 a F2
;   0x92b0..0x92d6  (38 bytes)
DATA_tabla_ordenes_melodia:
	defw 092f0h,092f0h,092deh,09336h,092e3h,092e5h,092e3h,092e3h	; 92b0
	defw 092e3h,092d6h,092e3h,092e3h,092e3h,092eah,0930bh,0930bh	; 92c0
	defw 0931eh,0931eh,092e3h	; 92d0  -> melodia_repite melodia_repite melodia_nada

; ======================================================================
; CODIGO 0x92d6..0x9350  (122 bytes)
; ======================================================================


melodia_transporta:		; E9: sube o baja la voz
	ld a,(de)			;92d6   ; cuantas notas
	add a,(ix+005h)		;92d7   ; transporte
	ld (ix+005h),a		;92da   ; transporte
	ret			;92dd
melodia_volumen:		; E2: volumen
	ld a,(de)			;92de   ; el dato
	ld (ix+008h),a		;92df   ; volumen
	ret			;92e2
melodia_nada:		; Ordenes que aqui no hacen nada
	dec de			;92e3
	ret			;92e4
melodia_envolvente:		; E5: envolvente
	ld a,(de)			;92e5   ; el dato
	ld (ix+007h),a		;92e6   ; envolvente
	ret			;92e9
melodia_salta:		; ED: sigue en otro sitio
	ex de,hl			;92ea
	ld e,(hl)			;92eb   ; DE = la palabra a la que apunta HL
	inc hl			;92ec
	ld d,(hl)			;92ed
	dec de			;92ee
	ret			;92ef
melodia_llama:		; E0: toca un trozo y vuelve
	ld a,(de)			;92f0   ; la direccion del trozo
	ld c,a			;92f1
	inc de			;92f2
	ld a,(de)			;92f3
	ld b,a			;92f4
	push bc			;92f5
	push ix		;92f6   ; la pila va dentro de la ficha de la voz
	pop hl			;92f8
	dec (ix+009h)		;92f9   ; pila de la voz
	ld c,(ix+009h)		;92fc   ; pila de la voz
	dec (ix+009h)		;92ff   ; pila de la voz
	ld b,000h		;9302
	add hl,bc			;9304   ; la entrada que toca
	ld (hl),d			;9305   ; guarda por donde iba
	dec hl			;9306
	ld (hl),e			;9307
	pop de			;9308
	dec de			;9309
	ret			;930a
melodia_vuelve:		; EE: vuelve
	push ix		;930b   ; HL = la ficha de la voz
	pop hl			;930d
	ld c,(ix+009h)		;930e   ; pila de la voz
	ld b,000h		;9311
	add hl,bc			;9313   ; la entrada que toca
	ld e,(hl)			;9314   ; DE = la palabra a la que apunta HL
	inc hl			;9315
	ld d,(hl)			;9316
	inc (ix+009h)		;9317   ; pila de la voz
	inc (ix+009h)		;931a   ; pila de la voz
	ret			;931d
melodia_repite:		; F0: repite un trozo
	ld a,(de)			;931e
	inc de			;931f
	add a,012h		;9320   ; la cuenta que toca
	ld c,a			;9322
	ld b,000h		;9323
	push ix		;9325   ; HL = la ficha de la voz
	pop hl			;9327
	add hl,bc			;9328
	ld a,(hl)			;9329   ; la cuenta
	or a			;932a
	jr nz,melodia_repite_1		;932b
	ld a,(de)			;932d   ; empieza
	ld (hl),a			;932e   ; cuantas veces
melodia_repite_1:		; Una menos
	inc de			;932f
	dec (hl)			;9330   ; una menos
	jp nz,melodia_salta		;9331
	inc de			;9334
	ret			;9335
melodia_acaba:		; E3: se acaba la voz
	call calla_voz		;9336
	ld a,(de)			;9339   ; que final
	ld hl,09350h		;933a   ; marcas acaba: Que marcas deja puestas cada final
	ld c,a			;933d
	ld b,000h		;933e
	add hl,bc			;9340   ; la entrada que toca
	ld a,(0e308h)		;9341   ; efectos en marcha
	and (hl)			;9344   ; quita su marca
	ld (0e308h),a		;9345   ; efectos en marcha
	ld a,000h		;9348   ; la voz, apagada
	ld (ix+000h),a		;934a   ; marcas de la voz: 7 encendida, 5 resbala, 3 periodos sueltos
	pop hl			;934d   ; se tira la vuelta de la orden y de la voz
	pop hl			;934e
	ret			;934f

; ----------------------------------------------------------------------
; DATOS marcas_acaba: Que marcas deja puestas cada final
;   0x9350..0x9354  (4 bytes)
DATA_marcas_acaba:
	defb 0ffh,000h,0feh,0fdh	; 9350

; ======================================================================
; CODIGO 0x9354..0x9384  (48 bytes)
; ======================================================================


calla_voz:		; Volumen B al canal de la voz
	ld a,(ix+001h)		;9354   ; registro del PSG
	cp 006h		;9357   ; el ruido
	jr nz,calla_voz_1		;9359
	ld a,004h		;935b   ; va por el canal C
calla_voz_1:		; 8, 9 o 10
	rrca			;935d
	add a,008h		;935e   ; registro 8, 9 o 10
	ld e,b			;9360
	call 00093h		;9361   ; BIOS WRTPSG - Writes data to PSG-register
	ret			;9364
para_melodia:		; Borra las seis voces y calla
	ld hl,0e30fh		;9365   ; voz 1: la musica, canal A
	ld de,0e310h		;9368   ; el byte siguiente
	ld bc,000bfh		;936b   ; 191 bytes
	ld (hl),000h		;936e   ; a cero
	ldir		;9370
calla_psg:		; Los tres canales, sin volumen
	ld e,000h		;9372   ; volumen cero
	ld a,008h		;9374   ; canal A
	call 00093h		;9376   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,009h		;9379   ; canal B
	call 00093h		;937b   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,00ah		;937e   ; canal C
	call 00093h		;9380   ; BIOS WRTPSG - Writes data to PSG-register
	ret			;9383

; ----------------------------------------------------------------------
; DATOS periodos: Periodos de las notas, de un silencio en la 0 a la mas aguda
;   0x9384..0x940e  (138 bytes)
DATA_periodos:
	defw 00000h	; 9384
	defw 003ffh,003c7h,00390h,0035dh,0032dh,002ffh,002d4h,002abh,00285h,00261h,0023fh,0021eh	; 9386
	defw 00200h,001e3h,001c8h,001afh,00196h,00180h,0016ah,00156h,00143h,00130h,0011fh,0010fh	; 939e
	defw 00100h,000f2h,000e4h,000d7h,000cbh,000c0h,000b5h,000abh,000a1h,00098h,00090h,00088h	; 93b6
	defw 00080h,00079h,00072h,0006ch,00066h,00060h,0005bh,00055h,00051h,0004ch,00048h,00044h	; 93ce
	defw 00040h,0003ch,00039h,00036h,00033h,00030h,0002dh,0002bh,00028h,00026h,00024h,00022h	; 93e6
	defw 00020h,0001eh,0001ch,0001bh,00019h,00014h,00010h,00001h	; 93fe

; ----------------------------------------------------------------------
; DATOS restos_940e: Un byte suelto
;   0x940e..0x940f  (1 bytes)
DATA_restos_940e:
	defb 0ffh	; 940e

; ----------------------------------------------------------------------
; DATOS voces_partida: Seis voces de nueve bytes: marcas, registro, 1,
;   partitura (palabra), transporte, 0, envolvente y volumen
;   0x940f..0x9445  (54 bytes)
DATA_voces_partida:
	defb 000h,000h,001h	; 940f
	defw 096e4h	; 9412  -> DATA_part_musica_a
	defb 000h,000h,000h,00bh	; 9414
	defb 008h,004h,001h	; 9418
	defw 09445h	; 941b  -> DATA_part_motor_callado
	defb 000h,000h,000h,008h	; 941d
	defb 008h,002h,001h	; 9421
	defw 09535h	; 9424  -> DATA_part_musica_b
	defb 000h,000h,009h,00fh	; 9426
	defb 008h,000h,001h	; 942a
	defw 00000h	; 942d
	defb 000h,000h,000h,00fh	; 942f
	defb 008h,004h,001h	; 9433
	defw 00000h	; 9436
	defb 000h,000h,000h,00fh	; 9438
	defb 008h,006h,001h	; 943c
	defw 00000h	; 943f
	defb 000h,000h,000h,00fh	; 9441

; ----------------------------------------------------------------------
; DATOS part_motor_callado: La voz del motor no tiene partitura: la orden EC
;   la deja parada y el periodo lo pone 0x909E
;   0x9445..0x9446  (1 bytes)
DATA_part_motor_callado:
	defb 0ech	; 9445

; ----------------------------------------------------------------------
; DATOS part_entra_a: Partitura
;   0x9446..0x946f  (41 bytes)
DATA_part_entra_a:
	defb 0e5h,000h,0e8h,0e2h,004h,000h,000h,003h,001h,050h,002h,0e2h,006h,001h,055h,004h	; 9446  .........P....U.
	defb 0e2h,009h,001h,055h,004h,0e2h,00bh,001h,055h,004h,0e7h,001h,053h,001h,004h,0e8h	; 9456  ...U....U...S...
	defb 001h,052h,00ah,001h,051h,00ah,0edh,066h,094h	; 9466  .R..Q..f.

; ----------------------------------------------------------------------
; DATOS part_entra_b: Partitura
;   0x946f..0x9495  (38 bytes)
DATA_part_entra_b:
	defb 0e5h,000h,0e8h,0e2h,004h,001h,056h,004h,0e2h,006h,001h,055h,004h,0e2h,008h,001h	; 946f  ......V....U....
	defb 055h,004h,0e2h,009h,001h,054h,004h,0e7h,001h,054h,001h,002h,0e8h,001h,054h,008h	; 947f  U....T...T....T.
	defb 001h,056h,008h,0edh,08ch,094h	; 948f

; ----------------------------------------------------------------------
; DATOS part_tierra_a: Partitura
;   0x9495..0x94b0  (27 bytes)
DATA_part_tierra_a:
	defb 0e2h,00ch,0e7h,001h,04ah,00eh,004h,001h,048h,012h,003h,001h,046h,00eh,004h,001h	; 9495  ....J...H...F...
	defb 044h,012h,003h,0e8h,000h,000h,001h,0e2h,00ah,0e3h,002h	; 94a5  D..........

; ----------------------------------------------------------------------
; DATOS part_tierra_b: Partitura
;   0x94b0..0x94cc  (28 bytes)
DATA_part_tierra_b:
	defb 0e2h,00bh,0e7h,000h,000h,000h,001h,001h,04bh,00eh,004h,001h,04ah,012h,003h,001h	; 94b0  ........K...J...
	defb 046h,00eh,004h,001h,044h,012h,003h,0e8h,0e2h,008h,0e3h,002h	; 94c0  F...D.......

; ----------------------------------------------------------------------
; DATOS part_derrape_a: Partitura
;   0x94cc..0x94e7  (27 bytes)
DATA_part_derrape_a:
	defb 0e2h,00ch,0e7h,000h,0a2h,00ch,004h,000h,0a1h,00fh,003h,000h,0a0h,00ch,004h,000h	; 94cc  ................
	defb 099h,00fh,003h,0e8h,000h,000h,001h,0e2h,00ah,0e3h,002h	; 94dc  ...........

; ----------------------------------------------------------------------
; DATOS part_derrape_b: Partitura
;   0x94e7..0x9503  (28 bytes)
DATA_part_derrape_b:
	defb 0e2h,00bh,0e7h,000h,000h,000h,001h,000h,0a5h,00ch,004h,000h,0a3h,00fh,003h,000h	; 94e7  ................
	defb 0a1h,00ch,004h,000h,09fh,00fh,003h,0e8h,0e2h,008h,0e3h,002h	; 94f7  ............

; ----------------------------------------------------------------------
; DATOS part_control_a: Partitura
;   0x9503..0x951c  (25 bytes)
DATA_part_control_a:
	defb 0e8h,0e2h,00fh,0e5h,000h,000h,088h,003h,000h,000h,007h,000h,088h,003h,000h,000h	; 9503  ................
	defb 002h,0f0h,008h,003h,095h,0e2h,00ah,0e3h,001h	; 9513  .........

; ----------------------------------------------------------------------
; DATOS part_control_b: Partitura
;   0x951c..0x9535  (25 bytes)
DATA_part_control_b:
	defb 0e8h,0e2h,00fh,0e5h,000h,000h,06ch,003h,000h,000h,007h,000h,06ch,003h,000h,000h	; 951c  ......l.....l...
	defb 002h,0f0h,008h,01ch,095h,0e2h,008h,0e3h,001h	; 952c  .........

; ----------------------------------------------------------------------
; DATOS part_musica_b: Partitura
;   0x9535..0x95d6  (161 bytes)
DATA_part_musica_b:
	defb 0f2h,0e2h,00fh,0e5h,009h,000h,014h,00ch,0f0h,00eh,035h,095h,000h,014h,006h,000h	; 9535  ..........5.....
	defb 080h,006h,000h,014h,00ch,0f0h,004h,047h,095h,000h,014h,006h,0e5h,00bh,000h,080h	; 9545  .......G........
	defb 006h,000h,000h,036h,000h,040h,030h,0f3h,0e2h,00bh,0e5h,009h,0e0h,0f3h,095h,0e0h	; 9555  ...6.@0.........
	defb 0f3h,095h,0e0h,0f3h,095h,0e0h,0d6h,095h,090h,048h,0e2h,008h,0e5h,000h,090h,060h	; 9565  .........H.....`
	defb 0e5h,009h,0e2h,00dh,090h,008h,090h,010h,090h,028h,090h,008h,090h,010h,098h,028h	; 9575  .........(.....(
	defb 098h,010h,098h,010h,09ah,020h,09ah,008h,09ah,010h,097h,048h,098h,020h,098h,010h	; 9585  ..... .....H. ..
	defb 098h,010h,095h,020h,095h,010h,095h,010h,097h,048h,097h,008h,097h,008h,097h,018h	; 9595  ... .....H......
	defb 097h,010h,090h,028h,090h,010h,098h,028h,098h,010h,098h,010h,09ah,020h,09ah,008h	; 95a5  ...(...(..... ..
	defb 09ah,010h,097h,028h,097h,010h,097h,010h,098h,020h,098h,010h,098h,010h,095h,020h	; 95b5  ...(..... ..... 
	defb 095h,010h,095h,010h,097h,048h,097h,010h,097h,018h,097h,008h,097h,008h,0edh,05ch	; 95c5  .....H.........\
	defb 095h	; 95d5

; ----------------------------------------------------------------------
; DATOS part_musica_b_trozo_2: Partitura de un trozo que se repite
;   0x95d6..0x95f3  (29 bytes)
DATA_part_musica_b_trozo_2:
	defb 09fh,008h,09fh,008h,09eh,008h,09fh,010h,0a1h,010h,0e5h,009h,0a3h,048h,0e2h,008h	; 95d6  .............H..
	defb 0e5h,000h,0a3h,028h,0e5h,009h,0e2h,00bh,093h,008h,080h,008h,0eeh	; 95e6  ...(.........

; ----------------------------------------------------------------------
; DATOS part_musica_b_trozo_1: Partitura de un trozo que se repite
;   0x95f3..0x9608  (21 bytes)
DATA_part_musica_b_trozo_1:
	defb 09fh,008h,09fh,008h,09eh,008h,09fh,010h,0a1h,010h,09fh,010h,09eh,010h,09fh,010h	; 95f3  ................
	defb 09eh,008h,09ch,010h,0eeh	; 9603

; ----------------------------------------------------------------------
; DATOS part_musica_perdida: Una tercera voz de la musica de la partida que no
;   apunta nadie: su canal lo ocupa el motor
;   0x9608..0x9698  (144 bytes)
DATA_part_musica_perdida:
	defb 0f2h,0e2h,00eh,0e5h,009h,000h,000h,001h,000h,016h,00bh,0f0h,015h,008h,096h,000h	; 9608  ................
	defb 000h,02ah,0e5h,00bh,000h,042h,030h,0f3h,0e2h,00bh,0e5h,009h,0e0h,0ddh,096h,0e0h	; 9618  .*...B0.........
	defb 0c8h,096h,0e0h,098h,096h,090h,048h,0e2h,006h,0e5h,000h,090h,060h,0e5h,009h,0e2h	; 9628  ......H.....`...
	defb 00bh,090h,008h,092h,010h,093h,028h,093h,008h,092h,010h,090h,028h,093h,010h,095h	; 9638  ......(.....(...
	defb 010h,092h,020h,090h,008h,092h,010h,08eh,048h,090h,020h,092h,010h,093h,010h,092h	; 9648  .. .....H. .....
	defb 020h,090h,010h,08fh,010h,092h,048h,090h,008h,090h,008h,08fh,018h,090h,010h,093h	; 9658   .....H.........
	defb 028h,092h,010h,090h,028h,092h,010h,093h,010h,092h,020h,090h,008h,092h,010h,08eh	; 9668  (...(..... .....
	defb 028h,090h,010h,092h,010h,090h,020h,092h,010h,093h,010h,092h,020h,090h,010h,08fh	; 9678  (..... ..... ...
	defb 010h,092h,040h,080h,008h,090h,010h,08fh,018h,090h,008h,092h,008h,0edh,01fh,096h	; 9688  ..@.............

; ----------------------------------------------------------------------
; DATOS part_musica_perdida_trozo_3: Trozo de la voz que no apunta nadie
;   0x9698..0x96b3  (27 bytes)
DATA_part_musica_perdida_trozo_3:
	defb 09ch,008h,09ch,008h,09ch,008h,09ch,010h,09ch,010h,0e5h,009h,09ch,048h,0e2h,007h	; 9698  .............H..
	defb 0e5h,000h,09ch,028h,0e5h,009h,0e2h,00ch,090h,010h,0eeh	; 96a8  ...(.......

; ----------------------------------------------------------------------
; DATOS part_musica_perdida_trozo_4: Trozo de la voz que no apunta nadie
;   0x96b3..0x96c8  (21 bytes)
DATA_part_musica_perdida_trozo_4:
	defb 097h,008h,097h,008h,097h,008h,097h,010h,097h,010h,097h,010h,097h,010h,097h,010h	; 96b3  ................
	defb 097h,008h,097h,010h,0efh	; 96c3

; ----------------------------------------------------------------------
; DATOS part_musica_perdida_trozo_2: Trozo de la voz que no apunta nadie
;   0x96c8..0x96dd  (21 bytes)
DATA_part_musica_perdida_trozo_2:
	defb 09ch,008h,09ch,008h,09ch,008h,09ch,010h,09ch,010h,09ch,010h,09ch,010h,09ch,010h	; 96c8  ................
	defb 09ch,008h,09ch,010h,0eeh	; 96d8

; ----------------------------------------------------------------------
; DATOS part_musica_perdida_trozo_1: Trozo de la voz que no apunta nadie
;   0x96dd..0x96e4  (7 bytes)
DATA_part_musica_perdida_trozo_1:
	defb 0e1h,0b3h,096h,0e1h,0b3h,096h,0eeh	; 96dd

; ----------------------------------------------------------------------
; DATOS part_musica_a: Partitura
;   0x96e4..0x974a  (102 bytes)
DATA_part_musica_a:
	defb 0e2h,00bh,080h,03ch,080h,03ch,080h,03ch,080h,048h,080h,05ah,0e5h,009h,0e0h,04ah	; 96e4  ...<.<.<.H.Z...J
	defb 097h,090h,008h,0f0h,014h,0f5h,096h,08bh,008h,08eh,010h,090h,008h,090h,008h,090h	; 96f4  ................
	defb 008h,0f0h,006h,003h,097h,08ch,010h,08ch,008h,0f0h,006h,00bh,097h,08eh,010h,08eh	; 9704  ................
	defb 008h,0f0h,006h,013h,097h,08bh,010h,08bh,008h,0f0h,007h,01bh,097h,08ch,008h,0f0h	; 9714  ................
	defb 008h,021h,097h,089h,008h,0f0h,006h,027h,097h,08ah,008h,080h,008h,08bh,008h,0f0h	; 9724  .!.....'........
	defb 007h,031h,097h,08bh,010h,08bh,010h,08bh,008h,08bh,008h,08eh,010h,090h,008h,0f1h	; 9734  .1..............
	defb 002h,001h,097h,0edh,0f0h,096h	; 9744

; ----------------------------------------------------------------------
; DATOS part_musica_a_trozo_1: Partitura de un trozo que se repite
;   0x974a..0x976f  (37 bytes)
DATA_part_musica_a_trozo_1:
	defb 08eh,008h,090h,008h,0f0h,00fh,04ch,097h,0f1h,002h,04ah,097h,08bh,008h,08ch,008h	; 974a  ......L...J.....
	defb 0f0h,00fh,058h,097h,0f1h,002h,056h,097h,08ch,008h,08ch,008h,08ch,008h,08ch,010h	; 975a  ..X...V.........
	defb 093h,010h,090h,008h,0eeh	; 976a

; ----------------------------------------------------------------------
; DATOS part_choque_a: Partitura
;   0x976f..0x9785  (22 bytes)
DATA_part_choque_a:
	defb 0f2h,0e7h,0e2h,006h,0e5h,000h,003h,0c7h,0fch,004h,003h,0ffh,010h,01fh,0e8h,0e5h	; 976f  ................
	defb 002h,002h,000h,032h,0e3h,001h	; 977f

; ----------------------------------------------------------------------
; DATOS part_choque_b: Partitura
;   0x9785..0x979f  (26 bytes)
DATA_part_choque_b:
	defb 0f2h,0e7h,0e2h,00fh,0e5h,000h,000h,01ah,0fdh,004h,000h,01fh,000h,010h,000h,01fh	; 9785  ................
	defb 000h,009h,0e5h,001h,0e8h,000h,018h,038h,0e3h,001h	; 9795  .......8..

; ----------------------------------------------------------------------
; DATOS part_sale_a: Partitura
;   0x979f..0x97c0  (33 bytes)
DATA_part_sale_a:
	defb 0e7h,0e2h,00ah,001h,05ch,0fch,008h,0e8h,001h,07ch,008h,0e2h,008h,001h,07ch,008h	; 979f  ....\....|....|.
	defb 0e2h,006h,001h,07ch,00ah,0e2h,004h,001h,07ch,00ch,0e2h,002h,001h,07ch,00ch,0e3h	; 97af  ...|....|....|..
	defb 000h	; 97bf

; ----------------------------------------------------------------------
; DATOS part_sale_b: Partitura
;   0x97c0..0x97e1  (33 bytes)
DATA_part_sale_b:
	defb 0e7h,0e2h,00ah,001h,052h,0f9h,008h,0e8h,001h,08ah,008h,0e2h,007h,001h,08ah,008h	; 97c0  ....R...........
	defb 0e2h,005h,001h,08ah,00ah,0e2h,003h,001h,08ah,00ch,0e2h,002h,001h,08ah,00ch,0e3h	; 97d0  ................
	defb 000h	; 97e0

; ----------------------------------------------------------------------
; DATOS restos_97e1: Un byte suelto
;   0x97e1..0x97e2  (1 bytes)
DATA_restos_97e1:
	defb 0ffh	; 97e1

; ----------------------------------------------------------------------
; DATOS tabla_envolventes: Once envolventes
;   0x97e2..0x97f8  (22 bytes)
DATA_tabla_envolventes:
	defw 097f8h,09818h,0981bh,09833h,0983ch,09843h,09852h,09858h,0985ch,09874h,0987bh	; 97e2

; ----------------------------------------------------------------------
; DATOS envolvente_1: Dos pasos por byte: 15 deja el volumen, menos lo baja; 1
;   se queda, 2 calla y 0 repite
;   0x97f8..0x9818  (32 bytes)
DATA_envolvente_1:
	defb 0ffh,0ffh,0ffh,0eeh,0eeh,0ddh,0ddh,0cch,0cch,0bbh,0bbh,0aah,0aah,099h,099h,088h	; 97f8  ................
	defb 088h,077h,077h,077h,066h,066h,066h,055h,055h,055h,044h,043h,033h,032h,022h,002h	; 9808  .wwwfffUUUDC32".

; ----------------------------------------------------------------------
; DATOS envolvente_2: Dos pasos por byte: 15 deja el volumen, menos lo baja; 1
;   se queda, 2 calla y 0 repite
;   0x9818..0x981b  (3 bytes)
DATA_envolvente_2:
	defb 0fdh,096h,002h	; 9818

; ----------------------------------------------------------------------
; DATOS envolvente_3: Dos pasos por byte: 15 deja el volumen, menos lo baja; 1
;   se queda, 2 calla y 0 repite
;   0x981b..0x9833  (24 bytes)
DATA_envolvente_3:
	defb 0ffh,0edh,0dch,0bbh,0a9h,098h,077h,0bbh,0aah,099h,088h,077h,066h,055h,077h,076h	; 981b  ......w....wfUwv
	defb 066h,055h,054h,044h,033h,022h,011h,002h	; 982b  fUTD3"..

; ----------------------------------------------------------------------
; DATOS envolvente_4: Dos pasos por byte: 15 deja el volumen, menos lo baja; 1
;   se queda, 2 calla y 0 repite
;   0x9833..0x983c  (9 bytes)
DATA_envolvente_4:
	defb 0edh,0cbh,0a9h,087h,076h,054h,032h,021h,002h	; 9833  ....vT2!.

; ----------------------------------------------------------------------
; DATOS envolvente_5: Dos pasos por byte: 15 deja el volumen, menos lo baja; 1
;   se queda, 2 calla y 0 repite
;   0x983c..0x9843  (7 bytes)
DATA_envolvente_5:
	defb 0ffh,0eeh,0dch,0bbh,0a9h,087h,001h	; 983c

; ----------------------------------------------------------------------
; DATOS envolvente_6: Dos pasos por byte: 15 deja el volumen, menos lo baja; 1
;   se queda, 2 calla y 0 repite
;   0x9843..0x9852  (15 bytes)
DATA_envolvente_6:
	defb 0deh,0ffh,0ffh,0eeh,0ddh,0cch,0bbh,0aah,099h,088h,077h,066h,055h,044h,001h	; 9843  ..........wfUD.

; ----------------------------------------------------------------------
; DATOS envolvente_7: Dos pasos por byte: 15 deja el volumen, menos lo baja; 1
;   se queda, 2 calla y 0 repite
;   0x9852..0x9858  (6 bytes)
DATA_envolvente_7:
	defb 0fdh,0a8h,064h,033h,021h,002h	; 9852

; ----------------------------------------------------------------------
; DATOS envolvente_8: Dos pasos por byte: 15 deja el volumen, menos lo baja; 1
;   se queda, 2 calla y 0 repite
;   0x9858..0x985c  (4 bytes)
DATA_envolvente_8:
	defb 0ffh,0eeh,0dch,001h	; 9858

; ----------------------------------------------------------------------
; DATOS envolvente_9: Dos pasos por byte: 15 deja el volumen, menos lo baja; 1
;   se queda, 2 calla y 0 repite
;   0x985c..0x9874  (24 bytes)
DATA_envolvente_9:
	defb 0ffh,0edh,0dch,0bbh,0a9h,098h,077h,0bbh,0aah,099h,088h,077h,066h,055h,077h,076h	; 985c  ......w....wfUwv
	defb 066h,055h,054h,044h,033h,022h,011h,002h	; 986c  fUTD3"..

; ----------------------------------------------------------------------
; DATOS envolvente_10: Dos pasos por byte: 15 deja el volumen, menos lo baja;
;   1 se queda, 2 calla y 0 repite
;   0x9874..0x987b  (7 bytes)
DATA_envolvente_10:
	defb 0ffh,0eeh,0dch,0bbh,0a9h,087h,001h	; 9874

; ----------------------------------------------------------------------
; DATOS envolvente_11: Dos pasos por byte: 15 deja el volumen, menos lo baja;
;   1 se queda, 2 calla y 0 repite
;   0x987b..0x989b  (32 bytes)
DATA_envolvente_11:
	defb 0ffh,0ffh,0ffh,0eeh,0eeh,0ddh,0ddh,0cch,0cch,0bbh,0bbh,0aah,0aah,099h,099h,088h	; 987b  ................
	defb 088h,077h,077h,077h,066h,066h,066h,055h,055h,055h,044h,043h,033h,032h,022h,002h	; 988b  .wwwfffUUUDC32".

; ----------------------------------------------------------------------
; DATOS melodia_rotulo: Cuantas voces y, de cada una, marcas, registro, 1,
;   partitura, transporte, 0, envolvente y volumen
;   0x989b..0x98b7  (28 bytes)
DATA_melodia_rotulo:
	defb 003h	; 989b
	defb 080h,000h,001h	; 989c
	defw 098b7h	; 989f  -> DATA_part_rotulo_voz_1
	defb 0f4h,000h,003h,00ch	; 98a1
	defb 080h,002h,001h	; 98a5
	defw 098dah	; 98a8  -> DATA_part_rotulo_voz_2
	defb 0f4h,000h,003h,00bh	; 98aa
	defb 080h,004h,001h	; 98ae
	defw 098fdh	; 98b1  -> DATA_part_rotulo_voz_3
	defb 0f4h,000h,003h,00ch	; 98b3

; ----------------------------------------------------------------------
; DATOS part_rotulo_voz_1: Partitura
;   0x98b7..0x98da  (35 bytes)
DATA_part_rotulo_voz_1:
	defb 0a2h,00eh,007h,007h,007h,007h,0a0h,00eh,007h,099h,09dh,0a0h,0f0h,000h,002h,0b7h	; 98b7  ................
	defb 098h,0a3h,00eh,007h,09bh,09eh,0a3h,0a5h,00eh,007h,007h,007h,007h,0e5h,008h,0aah	; 98c7  ................
	defb 046h,0e3h,001h	; 98d7

; ----------------------------------------------------------------------
; DATOS part_rotulo_voz_2: Partitura
;   0x98da..0x98fd  (35 bytes)
DATA_part_rotulo_voz_2:
	defb 09eh,00eh,007h,007h,007h,007h,09dh,00eh,007h,007h,007h,007h,0f0h,000h,002h,0dah	; 98da  ................
	defb 098h,09eh,00eh,007h,08fh,092h,097h,0a0h,00eh,007h,007h,007h,007h,0e5h,008h,0a5h	; 98ea  ................
	defb 046h,0e3h,001h	; 98fa

; ----------------------------------------------------------------------
; DATOS part_rotulo_voz_3: Partitura
;   0x98fd..0x9921  (36 bytes)
DATA_part_rotulo_voz_3:
	defb 08dh,00eh,007h,007h,007h,007h,00eh,007h,007h,007h,007h,0f0h,000h,002h,0fdh,098h	; 98fd  ................
	defb 08fh,00eh,007h,007h,007h,091h,00eh,007h,007h,007h,007h,092h,015h,08dh,0e5h,008h	; 990d  ................
	defb 092h,01ch,0e3h,001h	; 991d

; ----------------------------------------------------------------------
; DATOS melodia_fin: Cuantas voces y, de cada una, marcas, registro, 1,
;   partitura, transporte, 0, envolvente y volumen
;   0x9921..0x993d  (28 bytes)
DATA_melodia_fin:
	defb 003h	; 9921
	defb 080h,000h,001h	; 9922
	defw 0993dh	; 9925  -> DATA_part_fin_voz_1
	defb 0f4h,000h,006h,00ch	; 9927
	defb 080h,002h,001h	; 992b
	defw 0999ah	; 992e  -> DATA_part_fin_voz_2
	defb 0f4h,000h,006h,00ch	; 9930
	defb 080h,004h,001h	; 9934
	defw 099eah	; 9937  -> DATA_part_fin_voz_3
	defb 000h,000h,003h,00dh	; 9939

; ----------------------------------------------------------------------
; DATOS part_fin_voz_1: Partitura
;   0x993d..0x9991  (84 bytes)
DATA_part_fin_voz_1:
	defb 0a7h,015h,007h,0a6h,0a7h,0a6h,015h,007h,0a4h,0a6h,0a7h,015h,0a6h,0a4h,00eh,007h	; 993d  ................
	defb 0a6h,015h,023h,007h,0a4h,01ch,0a2h,007h,0a4h,0a6h,015h,0a4h,0a2h,0a6h,0a2h,007h	; 994d  ..#.............
	defb 0e0h,091h,099h,0a4h,007h,0e0h,091h,099h,0a2h,007h,0e0h,091h,099h,0a7h,015h,0a6h	; 995d  ................
	defb 0a2h,0a4h,0a2h,01ch,007h,007h,0a4h,00eh,0a6h,09bh,0a4h,01ch,007h,007h,02ah,0a6h	; 996d  ..............*.
	defb 00eh,007h,09fh,0a2h,0a6h,0a4h,00eh,0a6h,0a7h,0e5h,008h,0a9h,01ch,0e2h,00bh,0e5h	; 997d  ................
	defb 001h,023h,0e3h,001h	; 998d

; ----------------------------------------------------------------------
; DATOS part_fin_voz_1_trozo_1: Partitura de un trozo que se repite
;   0x9991..0x999a  (9 bytes)
DATA_part_fin_voz_1_trozo_1:
	defb 007h,007h,007h,007h,007h,015h,00eh,007h,0eeh	; 9991  .........

; ----------------------------------------------------------------------
; DATOS part_fin_voz_2: Partitura
;   0x999a..0x99ea  (80 bytes)
DATA_part_fin_voz_2:
	defb 09dh,015h,007h,007h,007h,015h,007h,007h,007h,09dh,015h,015h,00eh,007h,015h,09ch	; 999a  ................
	defb 023h,007h,01ch,098h,007h,0a2h,09ch,015h,09ch,09ch,09ch,09fh,007h,0e0h,091h,099h	; 99aa  #...............
	defb 0a1h,007h,0e0h,091h,099h,09fh,007h,0e0h,091h,099h,0a1h,015h,0a1h,09fh,0a1h,09fh	; 99ba  ................
	defb 01ch,007h,007h,00eh,00eh,00eh,0a1h,01ch,007h,007h,02ah,0a2h,00eh,007h,096h,09ah	; 99ca  ..........*.....
	defb 09dh,0a1h,00eh,0a2h,0a4h,0e5h,008h,0a6h,01ch,0e2h,00bh,0e5h,001h,023h,0e3h,001h	; 99da  .............#..

; ----------------------------------------------------------------------
; DATOS part_fin_voz_3: Partitura
;   0x99ea..0x9a46  (92 bytes)
DATA_part_fin_voz_3:
	defb 08ah,007h,0e0h,046h,09ah,085h,007h,08ah,08eh,08ah,08eh,091h,091h,096h,09ah,09ah	; 99ea  ...F............
	defb 09dh,0a2h,087h,023h,007h,007h,007h,007h,007h,007h,007h,087h,007h,007h,007h,007h	; 99fa  ...#............
	defb 007h,007h,007h,007h,007h,015h,083h,007h,0e0h,046h,09ah,09dh,007h,0e0h,091h,099h	; 9a0a  .........F......
	defb 083h,007h,0e0h,046h,09ah,085h,007h,0e0h,046h,09ah,083h,01ch,007h,007h,083h,00eh	; 9a1a  ...F....F.......
	defb 085h,087h,085h,01ch,007h,007h,02ah,087h,00eh,007h,007h,08ah,082h,085h,00eh,087h	; 9a2a  ......*.........
	defb 089h,0e5h,008h,08ah,01ch,0e2h,00bh,0e5h,001h,023h,0e3h,001h	; 9a3a  .........#..

; ----------------------------------------------------------------------
; DATOS part_fin_voz_3_trozo_1: Partitura de un trozo que se repite
;   0x9a46..0x9a52  (12 bytes)
DATA_part_fin_voz_3_trozo_1:
	defb 007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,0eeh	; 9a46  ............

; ----------------------------------------------------------------------
; DATOS melodia_pitido: Cuantas voces y, de cada una, marcas, registro, 1,
;   partitura, transporte, 0, envolvente y volumen
;   0x9a52..0x9a65  (19 bytes)
DATA_melodia_pitido:
	defb 002h	; 9a52
	defb 080h,000h,001h	; 9a53
	defw 09a65h	; 9a56  -> DATA_part_pitido_voz_1
	defb 000h,000h,000h,00fh	; 9a58
	defb 080h,002h,001h	; 9a5c
	defw 09a6bh	; 9a5f  -> DATA_part_pitido_voz_2
	defb 000h,000h,000h,00fh	; 9a61

; ----------------------------------------------------------------------
; DATOS part_pitido_voz_1: Partitura
;   0x9a65..0x9a6b  (6 bytes)
DATA_part_pitido_voz_1:
	defb 0a4h,002h,080h,007h,0e3h,001h	; 9a65

; ----------------------------------------------------------------------
; DATOS part_pitido_voz_2: Partitura
;   0x9a6b..0x9a71  (6 bytes)
DATA_part_pitido_voz_2:
	defb 0a8h,002h,080h,007h,0e3h,001h	; 9a6b

; ----------------------------------------------------------------------
; DATOS melodia_menu: Cuantas voces y, de cada una, marcas, registro, 1,
;   partitura, transporte, 0, envolvente y volumen
;   0x9a71..0x9a8d  (28 bytes)
DATA_melodia_menu:
	defb 003h	; 9a71
	defb 080h,000h,001h	; 9a72
	defw 09a8dh	; 9a75  -> DATA_part_menu_voz_1
	defb 0dch,000h,003h,00ch	; 9a77
	defb 080h,002h,001h	; 9a7b
	defw 09aa0h	; 9a7e  -> DATA_part_menu_voz_2
	defb 0dch,000h,002h,00fh	; 9a80
	defb 080h,004h,001h	; 9a84
	defw 09aa7h	; 9a87  -> DATA_part_menu_voz_3
	defb 0f4h,000h,003h,00fh	; 9a89

; ----------------------------------------------------------------------
; DATOS part_menu_voz_1: Partitura
;   0x9a8d..0x9aa0  (19 bytes)
DATA_part_menu_voz_1:
	defb 0b0h,060h,080h,020h,0b1h,060h,080h,020h,0b3h,060h,080h,020h,0b1h,060h,080h,020h	; 9a8d  .`. .`. .`. .`. 
	defb 0edh,08dh,09ah	; 9a9d

; ----------------------------------------------------------------------
; DATOS part_menu_voz_2: Partitura
;   0x9aa0..0x9aa7  (7 bytes)
DATA_part_menu_voz_2:
	defb 0a9h,060h,080h,020h,0edh,0a0h,09ah	; 9aa0

; ----------------------------------------------------------------------
; DATOS part_menu_voz_3: Partitura
;   0x9aa7..0x9ab4  (13 bytes)
DATA_part_menu_voz_3:
	defb 0e2h,00dh,091h,018h,0e2h,00ch,098h,018h,09bh,010h,0edh,0a7h,09ah	; 9aa7  .............

; ----------------------------------------------------------------------
; DATOS restos_9ab4: Un byte suelto
;   0x9ab4..0x9ab5  (1 bytes)
DATA_restos_9ab4:
	defb 0ffh	; 9ab4

; ----------------------------------------------------------------------
; DATOS dibujos_motos: Dibujos de sprite 00 a 8B: las motos en todos los
;   tamanos
;   0x9ab5..0x9f15  (1120 bytes)
DATA_dibujos_motos:
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 9ab5  ........
	defb 000h,000h,000h,000h,000h,00ch,00ch,00ch	; 9abd  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 9ac5  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 9acd  ........
	defb 007h,007h,00fh,00ch,003h,00fh,05fh,0a8h	; 9ad5  ......_.
	defb 040h,0c0h,000h,000h,000h,02fh,01fh,014h	; 9add  @..../..
	defb 080h,080h,0c0h,0c0h,000h,0c0h,0e8h,054h	; 9ae5  .......T
	defb 008h,00ch,000h,000h,000h,0d0h,0e0h,0a0h	; 9aed  ........
	defb 014h,01fh,00ch,004h,004h,004h,010h,010h	; 9af5  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 9afd  ........
	defb 0a0h,0e0h,0c0h,080h,080h,080h,020h,020h	; 9b05  ......  
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 9b0d  ........
	defb 000h,000h,000h,000h,007h,00fh,00fh,008h	; 9b15  ........
	defb 00fh,01fh,051h,030h,0a0h,020h,000h,000h	; 9b1d  ..Q0. ..
	defb 000h,000h,000h,000h,000h,080h,080h,040h	; 9b25  .......@
	defb 090h,0e0h,008h,070h,000h,000h,008h,000h	; 9b2d  ...p....
	defb 000h,001h,003h,007h,00fh,00dh,00eh,007h	; 9b35  ........
	defb 011h,000h,004h,000h,000h,000h,000h,000h	; 9b3d  ........
	defb 0f0h,0d8h,0e8h,0b8h,030h,0f8h,0e0h,0c2h	; 9b45  ....0...
	defb 041h,000h,080h,040h,060h,020h,000h,000h	; 9b4d  A..@` ..
	defb 000h,000h,000h,000h,003h,007h,007h,008h	; 9b55  ........
	defb 027h,01fh,042h,038h,000h,000h,040h,000h	; 9b5d  '.B8..@.
	defb 000h,000h,000h,000h,080h,0c0h,0c0h,040h	; 9b65  .......@
	defb 0c0h,0e0h,028h,030h,014h,010h,000h,000h	; 9b6d  ..(0....
	defb 00fh,01bh,017h,01dh,00ch,01fh,007h,043h	; 9b75  .......C
	defb 082h,000h,001h,002h,006h,004h,000h,000h	; 9b7d  ........
	defb 000h,080h,0c0h,0e0h,0f0h,0b0h,070h,0e0h	; 9b85  ......p.
	defb 088h,000h,020h,000h,000h,000h,000h,000h	; 9b8d  .. .....
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 9b95  ........
	defb 000h,000h,000h,000h,000h,000h,00ch,01eh	; 9b9d  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 9ba5  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 9bad  ........
	defb 01eh,012h,000h,03fh,073h,000h,080h,000h	; 9bb5  ...?s...
	defb 01eh,03fh,02dh,03fh,012h,012h,000h,021h	; 9bbd  .?-?...!
	defb 000h,000h,000h,000h,080h,000h,040h,000h	; 9bc5  ......@.
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 9bcd  ........
	defb 060h,0f0h,0c0h,0beh,062h,0c0h,080h,080h	; 9bd5  `...b...
	defb 007h,00dh,01fh,016h,01ch,00eh,020h,004h	; 9bdd  ...... .
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 9be5  ........
	defb 000h,080h,080h,080h,040h,000h,000h,000h	; 9bed  ....@...
	defb 001h,003h,000h,01fh,011h,000h,000h,000h	; 9bf5  ........
	defb 038h,06ch,07eh,05ah,08eh,01ch,000h,008h	; 9bfd  8l~Z....
	defb 080h,0c0h,0c0h,040h,080h,0c0h,040h,040h	; 9c05  ...@..@@
	defb 080h,020h,000h,000h,000h,000h,000h,000h	; 9c0d  . ......
	defb 000h,018h,018h,000h,03ch,024h,000h,000h	; 9c15  ....<$..
	defb 03ch,024h,03ch,024h,042h,000h,000h,000h	; 9c1d  <$<$B...
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 9c25  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 9c2d  ........
	defb 000h,000h,0e0h,0c4h,0b8h,042h,080h,080h	; 9c35  .....B..
	defb 006h,00dh,01bh,014h,00ch,000h,000h,000h	; 9c3d  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 9c45  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 9c4d  ........
	defb 000h,000h,007h,023h,01dh,042h,001h,001h	; 9c55  ...#.B..
	defb 060h,0b0h,0d8h,028h,030h,000h,000h,000h	; 9c5d  `..(0...
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 9c65  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 9c6d  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 9c75  ........
	defb 000h,030h,030h,000h,030h,000h,030h,030h	; 9c7d  .00.0.00
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 9c85  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 9c8d  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 9c95  ........
	defb 060h,040h,030h,060h,000h,00ch,01ch,018h	; 9c9d  `@0`....
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 9ca5  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 9cad  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 9cb5  ........
	defb 006h,002h,00ch,006h,000h,030h,038h,018h	; 9cbd  .....08.
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 9cc5  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 9ccd  ........
	defb 000h,000h,000h,003h,00ch,030h,020h,057h	; 9cd5  .....0 W
	defb 0afh,01fh,03fh,07fh,07fh,050h,060h,06bh	; 9cdd  ..?..P`k
	defb 000h,000h,000h,000h,0c0h,030h,010h,0a8h	; 9ce5  .....0..
	defb 0d4h,0e0h,0f0h,0f8h,0f8h,028h,018h,058h	; 9ced  .....(.X
	defb 06bh,060h,033h,038h,03bh,018h,00fh,00fh	; 9cf5  k`38;...
	defb 007h,007h,007h,007h,007h,007h,007h,003h	; 9cfd  ........
	defb 058h,018h,030h,070h,070h,060h,0c0h,0c0h	; 9d05  X.0pp`..
	defb 080h,080h,080h,080h,080h,080h,080h,000h	; 9d0d  ........
	defb 000h,000h,000h,000h,000h,000h,000h,007h	; 9d15  ........
	defb 010h,020h,02eh,0cfh,05fh,0dfh,07fh,01fh	; 9d1d  . .._...
	defb 000h,000h,000h,000h,000h,000h,000h,080h	; 9d25  ........
	defb 060h,018h,0f0h,080h,098h,0fch,0f4h,0fch	; 9d2d  `.......
	defb 07eh,07ch,078h,0f0h,0e1h,0e4h,0e2h,0e0h	; 9d35  ~|x.....
	defb 0d5h,0ffh,076h,01fh,001h,000h,000h,000h	; 9d3d  ..v.....
	defb 01ch,04ch,02ch,08ch,09ch,00ch,03eh,040h	; 9d45  .L,...>@
	defb 040h,0c0h,0c0h,040h,000h,080h,000h,000h	; 9d4d  @..@....
	defb 0a8h,030h,0e8h,0cch,0feh,03fh,01fh,00fh	; 9d55  .0...?..
	defb 007h,000h,000h,000h,000h,000h,000h,000h	; 9d5d  ........
	defb 000h,000h,000h,000h,000h,000h,080h,080h	; 9d65  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 9d6d  ........
	defb 000h,000h,000h,000h,000h,000h,000h,007h	; 9d75  ........
	defb 018h,060h,03dh,007h,067h,0ffh,0bfh,0ffh	; 9d7d  .`=.g...
	defb 000h,000h,000h,000h,000h,000h,000h,080h	; 9d85  ........
	defb 020h,010h,0d0h,0cch,0e8h,0ech,0f8h,0e0h	; 9d8d   .......
	defb 070h,064h,068h,062h,073h,060h,0f8h,004h	; 9d95  pdhbs`..
	defb 005h,007h,006h,005h,001h,002h,000h,000h	; 9d9d  ........
	defb 0fch,07ch,03ch,01eh,00eh,04eh,08eh,00eh	; 9da5  .|<..N..
	defb 056h,0feh,0dch,0f0h,000h,000h,000h,000h	; 9dad  V.......
	defb 000h,000h,000h,000h,000h,000h,001h,001h	; 9db5  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 9dbd  ........
	defb 015h,00ch,017h,033h,07fh,0fch,0f8h,0f0h	; 9dc5  ...3....
	defb 0e0h,000h,000h,000h,000h,000h,000h,000h	; 9dcd  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 9dd5  ........
	defb 000h,000h,000h,000h,000h,00ch,03fh,040h	; 9ddd  ......?@
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 9de5  ........
	defb 000h,000h,000h,000h,000h,000h,000h,080h	; 9ded  ........
	defb 08ch,0deh,03fh,07fh,061h,040h,052h,040h	; 9df5  ..?.a@R@
	defb 061h,02dh,033h,01eh,00ch,00ch,00ch,00ch	; 9dfd  a-3.....
	defb 040h,0c0h,000h,080h,080h,080h,080h,080h	; 9e05  @.......
	defb 080h,000h,000h,000h,000h,000h,000h,000h	; 9e0d  ........
	defb 01fh,020h,04eh,09ch,0bfh,0bfh,05ch,039h	; 9e15  . N...\9
	defb 030h,034h,031h,030h,02eh,01dh,000h,000h	; 9e1d  0410....
	defb 000h,080h,000h,000h,080h,0c0h,060h,020h	; 9e25  ......` 
	defb 020h,0a0h,050h,0a0h,070h,038h,01ch,00ch	; 9e2d   .P.p8..
	defb 003h,004h,001h,000h,007h,00fh,018h,012h	; 9e35  ........
	defb 010h,014h,02ah,014h,039h,072h,0e0h,0c0h	; 9e3d  ..*.9r..
	defb 0e0h,010h,0c8h,0e4h,0f4h,0f4h,0e8h,070h	; 9e45  .......p
	defb 030h,0b0h,030h,030h,0d0h,0e0h,000h,000h	; 9e4d  0.00....
	defb 000h,000h,000h,07eh,0c3h,099h,03ch,07eh	; 9e55  ...~..<~
	defb 042h,05ah,042h,05ah,018h,018h,018h,018h	; 9e5d  BZBZ....
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 9e65  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 9e6d  ........
	defb 000h,000h,000h,01ch,023h,05ch,0beh,0bfh	; 9e75  ....#\..
	defb 05ch,019h,032h,034h,031h,01eh,003h,000h	; 9e7d  \.241...
	defb 000h,000h,000h,000h,000h,000h,000h,080h	; 9e85  ........
	defb 0c0h,040h,040h,0a0h,040h,0e0h,070h,030h	; 9e8d  .@@.@.p0
	defb 000h,000h,000h,003h,00ch,003h,007h,01fh	; 9e95  ........
	defb 033h,029h,024h,052h,028h,077h,0ech,0c0h	; 9e9d  3)$R(w..
	defb 000h,000h,000h,080h,040h,0a0h,0d0h,0d0h	; 9ea5  ....@...
	defb 0a0h,080h,0c0h,0c0h,0c0h,080h,000h,000h	; 9ead  ........
	defb 000h,000h,000h,000h,000h,000h,000h,03ch	; 9eb5  .......<
	defb 042h,03ch,024h,024h,03ch,018h,018h,018h	; 9ebd  B<$$<...
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 9ec5  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 9ecd  ........
	defb 000h,000h,000h,000h,000h,000h,000h,038h	; 9ed5  .......8
	defb 04ch,090h,0fch,032h,020h,026h,037h,00bh	; 9edd  L..2 &7.
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 9ee5  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 9eed  ........
	defb 000h,000h,000h,000h,000h,000h,000h,01ch	; 9ef5  ........
	defb 032h,009h,03fh,04ch,004h,064h,0ech,0d0h	; 9efd  2.?L.d..
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 9f05  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 9f0d  ........

; ----------------------------------------------------------------------
; DATOS dibujos_jugador: Dibujos 8C a AB: la moto tumbada
;   0x9f15..0xa015  (256 bytes)
DATA_dibujos_jugador:
	defb 000h,000h,000h,000h,000h,000h,000h,007h	; 9f15  ........
	defb 00fh,00fh,008h,007h,00fh,01fh,019h,021h	; 9f1d  .......!
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 9f25  ........
	defb 080h,080h,080h,000h,0c0h,090h,008h,020h	; 9f2d  ....... 
	defb 040h,040h,000h,000h,000h,001h,003h,017h	; 9f35  @@......
	defb 005h,006h,00bh,001h,000h,000h,000h,000h	; 9f3d  ........
	defb 058h,000h,000h,000h,074h,0d8h,028h,038h	; 9f45  X...t.(8
	defb 0f8h,0f8h,0e4h,0c0h,040h,080h,080h,060h	; 9f4d  ....@..`
	defb 000h,007h,008h,010h,020h,066h,0deh,0bfh	; 9f55  .... f..
	defb 09fh,05fh,01fh,03fh,03eh,07ch,068h,07ah	; 9f5d  ._.?>|hz
	defb 000h,000h,0c0h,020h,060h,0f0h,0d8h,080h	; 9f65  ... `...
	defb 0fch,0feh,0feh,08ah,026h,0d6h,0c6h,004h	; 9f6d  ....&...
	defb 0f8h,0f3h,0a3h,0e8h,0e4h,0d0h,078h,03eh	; 9f75  ......x>
	defb 01dh,005h,002h,001h,000h,000h,000h,000h	; 9f7d  ........
	defb 098h,058h,018h,010h,018h,06ch,0bch,038h	; 9f85  .X...l.8
	defb 0e8h,0cch,07ch,0feh,03eh,01fh,01fh,00eh	; 9f8d  ..|.>...
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 9f95  ........
	defb 001h,001h,001h,000h,003h,009h,010h,004h	; 9f9d  ........
	defb 000h,000h,000h,000h,000h,000h,000h,0e0h	; 9fa5  ........
	defb 0f0h,0f0h,010h,0e0h,0f0h,0f8h,098h,084h	; 9fad  ........
	defb 01ah,000h,000h,000h,02eh,01bh,014h,01ch	; 9fb5  ........
	defb 01fh,01fh,027h,003h,002h,001h,001h,006h	; 9fbd  ..'.....
	defb 002h,002h,000h,000h,000h,080h,0c0h,0e8h	; 9fc5  ........
	defb 0a0h,060h,0d0h,080h,000h,000h,000h,000h	; 9fcd  .`......
	defb 000h,000h,003h,004h,006h,00fh,01bh,001h	; 9fd5  ........
	defb 03fh,07fh,07fh,051h,064h,06bh,063h,020h	; 9fdd  ?..Qdkc 
	defb 000h,0e0h,010h,008h,004h,066h,07bh,0fdh	; 9fe5  .....f{.
	defb 0f9h,0fah,0f8h,0fch,07ch,03eh,016h,05eh	; 9fed  ....|>.^
	defb 019h,01ah,018h,008h,018h,036h,03dh,01ch	; 9ff5  .....6=.
	defb 017h,033h,03eh,07fh,07ch,0f8h,0f8h,070h	; 9ffd  .3>.|..p
	defb 01fh,0cfh,0c5h,017h,027h,00bh,01eh,07ch	; a005  ....'..|
	defb 0b8h,0a0h,040h,080h,000h,000h,000h,000h	; a00d  ..@.....

; ----------------------------------------------------------------------
; DATOS dibujos_carteles: Dibujos AC a D7: los carteles de curva
;   0xa015..0xa175  (352 bytes)
DATA_dibujos_carteles:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a015  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,060h,060h	; a01d  ......``
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a025  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,006h,006h	; a02d  ........
	defb 000h,000h,000h,000h,000h,000h,0ffh,0ffh	; a035  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,031h	; a03d  .......1
	defb 000h,000h,000h,000h,000h,000h,0e0h,0e0h	; a045  ........
	defb 0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,080h	; a04d  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a055  ........
	defb 000h,000h,0feh,0feh,0feh,0feh,0feh,044h	; a05d  .......D
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a065  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a06d  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a075  ........
	defb 000h,000h,000h,000h,000h,0f0h,0f0h,0f0h	; a07d  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a085  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a08d  ........
	defb 000h,000h,000h,002h,006h,00eh,01fh,01fh	; a095  ........
	defb 00eh,006h,002h,000h,000h,000h,040h,040h	; a09d  ......@@
	defb 000h,000h,000h,000h,000h,000h,0e0h,0f0h	; a0a5  ........
	defb 078h,018h,018h,018h,000h,000h,004h,004h	; a0ad  x.......
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a0b5  ........
	defb 008h,018h,03fh,019h,008h,000h,000h,021h	; a0bd  ..?....!
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a0c5  ........
	defb 000h,000h,000h,080h,080h,000h,000h,000h	; a0cd  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a0d5  ........
	defb 000h,000h,000h,020h,078h,024h,000h,044h	; a0dd  ... x$.D
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a0e5  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a0ed  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a0f5  ........
	defb 000h,000h,000h,000h,000h,000h,040h,000h	; a0fd  ......@.
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a105  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a10d  ........
	defb 000h,000h,000h,000h,000h,000h,007h,00fh	; a115  ........
	defb 01eh,018h,018h,018h,000h,000h,020h,020h	; a11d  ......  
	defb 000h,000h,000h,040h,060h,070h,0f8h,0f8h	; a125  ...@`p..
	defb 070h,060h,040h,000h,000h,000h,002h,002h	; a12d  p`@.....
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a135  ........
	defb 002h,003h,01fh,033h,022h,000h,000h,010h	; a13d  ...3"...
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a145  ........
	defb 000h,000h,080h,000h,000h,000h,000h,080h	; a14d  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a155  ........
	defb 000h,000h,000h,008h,03ch,048h,000h,044h	; a15d  ....<H.D
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a165  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a16d  ........

; ----------------------------------------------------------------------
; DATOS dibujos_borde_4: Dibujos D8 a FF en la etapa 4
;   0xa175..0xa2b5  (320 bytes)
DATA_dibujos_borde_4:
	defb 0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h	; a175  ........
	defb 0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h	; a17d  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a185  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a18d  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a195  ........
	defb 003h,007h,00fh,01eh,03ch,078h,0f0h,020h	; a19d  ....<x. 
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a1a5  ........
	defb 000h,080h,000h,000h,000h,000h,000h,000h	; a1ad  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a1b5  ........
	defb 000h,000h,000h,008h,01ch,038h,070h,0e0h	; a1bd  .....8p.
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a1c5  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a1cd  ........
	defb 080h,080h,080h,080h,080h,080h,080h,080h	; a1d5  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a1dd  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a1e5  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a1ed  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a1f5  ........
	defb 000h,000h,000h,000h,000h,030h,060h,0c0h	; a1fd  .....0`.
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a205  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a20d  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a215  ........
	defb 000h,000h,000h,000h,000h,000h,060h,0c0h	; a21d  ......`.
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a225  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a22d  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a235  ........
	defb 000h,001h,000h,000h,000h,000h,000h,000h	; a23d  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a245  ........
	defb 0c0h,0e0h,0f0h,078h,03ch,01eh,00fh,004h	; a24d  ...x<...
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a255  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a25d  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a265  ........
	defb 000h,000h,000h,010h,038h,01ch,00eh,007h	; a26d  ....8...
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a275  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a27d  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a285  ........
	defb 000h,000h,000h,000h,000h,00ch,006h,003h	; a28d  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a295  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a29d  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a2a5  ........
	defb 000h,000h,000h,000h,000h,000h,006h,003h	; a2ad  ........

; ----------------------------------------------------------------------
; DATOS dibujos_borde_1: Dibujos D8 a FB en las etapas 1 y 5
;   0xa2b5..0xa3d5  (288 bytes)
DATA_dibujos_borde_1:
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a2b5  ........
	defb 000h,000h,000h,000h,000h,000h,070h,070h	; a2bd  ......pp
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a2c5  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a2cd  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a2d5  ........
	defb 000h,0c0h,0c0h,080h,080h,080h,080h,0c0h	; a2dd  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a2e5  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a2ed  ........
	defb 000h,000h,060h,0f0h,0f0h,0d0h,0d0h,0d0h	; a2f5  ..`.....
	defb 0d0h,0d0h,0d0h,0d0h,0d0h,0d0h,0d0h,060h	; a2fd  .......`
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a305  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a30d  ........
	defb 000h,000h,070h,0f8h,0f8h,0f0h,0d0h,0d0h	; a315  ..p.....
	defb 0d0h,0d0h,0d0h,0d0h,0d0h,0d0h,0d0h,0d0h	; a31d  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a325  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a32d  ........
	defb 0d0h,0d0h,0d0h,0d0h,0d0h,0d0h,0d0h,0d0h	; a335  ........
	defb 0d0h,0d0h,0d0h,0d0h,0d0h,0d0h,0d0h,070h	; a33d  .......p
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a345  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a34d  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a355  ........
	defb 000h,000h,000h,040h,040h,040h,040h,000h	; a35d  ...@@@@.
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a365  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a36d  ........
	defb 000h,000h,000h,000h,000h,020h,020h,020h	; a375  .....   
	defb 020h,020h,020h,020h,020h,020h,020h,000h	; a37d         .
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a385  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a38d  ........
	defb 000h,000h,000h,000h,000h,008h,028h,028h	; a395  ......((
	defb 028h,028h,028h,028h,028h,028h,028h,028h	; a39d  ((((((((
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a3a5  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a3ad  ........
	defb 028h,028h,028h,028h,028h,028h,028h,028h	; a3b5  ((((((((
	defb 028h,028h,028h,028h,028h,028h,028h,000h	; a3bd  (((((((.
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a3c5  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a3cd  ........

; ----------------------------------------------------------------------
; DATOS dibujos_borde_3: Dibujos D8 a FF en la etapa 3
;   0xa3d5..0xa515  (320 bytes)
DATA_dibujos_borde_3:
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a3d5  ........
	defb 000h,001h,003h,003h,003h,003h,003h,003h	; a3dd  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a3e5  ........
	defb 000h,000h,000h,080h,080h,080h,080h,080h	; a3ed  ........
	defb 023h,063h,063h,063h,063h,07fh,07fh,01bh	; a3f5  #cccc...
	defb 003h,003h,003h,003h,003h,003h,003h,000h	; a3fd  ........
	defb 080h,080h,098h,098h,0b8h,0f8h,0f0h,080h	; a405  ........
	defb 080h,080h,080h,080h,080h,080h,080h,000h	; a40d  ........
	defb 000h,000h,000h,004h,00ch,00ch,04ch,04ch	; a415  ......LL
	defb 04dh,07fh,07eh,01ch,00ch,00ch,00ch,000h	; a41d  M.~.....
	defb 000h,000h,000h,000h,000h,000h,000h,080h	; a425  ........
	defb 080h,080h,000h,000h,000h,000h,000h,000h	; a42d  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a435  ........
	defb 000h,010h,010h,010h,078h,030h,010h,010h	; a43d  ....x0..
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a445  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a44d  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a455  ........
	defb 000h,000h,000h,000h,020h,070h,060h,020h	; a45d  .... p` 
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a465  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a46d  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a475  ........
	defb 000h,002h,004h,004h,004h,004h,004h,004h	; a47d  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a485  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a48d  ........
	defb 044h,084h,084h,084h,084h,080h,080h,064h	; a495  D......d
	defb 01ch,004h,004h,004h,004h,004h,004h,003h	; a49d  ........
	defb 000h,010h,020h,020h,000h,000h,008h,070h	; a4a5  ..  ...p
	defb 000h,000h,000h,000h,000h,000h,000h,080h	; a4ad  ........
	defb 000h,000h,008h,008h,010h,010h,090h,090h	; a4b5  ........
	defb 090h,080h,081h,062h,010h,010h,010h,00ch	; a4bd  ...b....
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a4c5  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a4cd  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a4d5  ........
	defb 000h,000h,020h,0a0h,084h,048h,060h,020h	; a4dd  .. ..H` 
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a4e5  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a4ed  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a4f5  ........
	defb 000h,000h,000h,000h,040h,000h,080h,040h	; a4fd  ....@..@
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a505  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a50d  ........

; ----------------------------------------------------------------------
; DATOS dibujos_borde_2: Dibujos D8 a F7 en la etapa 2
;   0xa515..0xa615  (256 bytes)
DATA_dibujos_borde_2:
	defb 005h,01bh,03eh,023h,04dh,0ach,0ceh,064h	; a515  ..>#M..d
	defb 06ah,005h,045h,007h,030h,000h,014h,008h	; a51d  j.E.0...
	defb 080h,0f0h,078h,0b6h,0e6h,0d9h,0f2h,09fh	; a525  ..x.....
	defb 0e8h,083h,096h,064h,08ch,010h,000h,020h	; a52d  ...d... 
	defb 000h,000h,000h,000h,000h,000h,00ah,039h	; a535  .......9
	defb 06eh,034h,070h,06fh,030h,004h,001h,000h	; a53d  n4po0...
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a545  ........
	defb 0c0h,040h,0a0h,0c0h,020h,040h,000h,000h	; a54d  .@.. @..
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a555  ........
	defb 000h,000h,000h,058h,05ch,074h,018h,000h	; a55d  ...X\t..
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a565  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a56d  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a575  ........
	defb 000h,000h,000h,000h,000h,040h,0e0h,020h	; a57d  .....@. 
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a585  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a58d  ........
	defb 000h,000h,000h,018h,022h,052h,031h,01ah	; a595  ...."R1.
	defb 095h,07ah,0bah,078h,00fh,01fh,00bh,003h	; a59d  .z.x....
	defb 040h,000h,084h,040h,018h,004h,008h,060h	; a5a5  @..@...`
	defb 005h,07ch,060h,09bh,072h,0cch,0f0h,080h	; a5ad  .|`.r...
	defb 000h,000h,000h,000h,000h,000h,000h,006h	; a5b5  ........
	defb 001h,0cah,08bh,010h,0cfh,07bh,03eh,01ah	; a5bd  .....{>.
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a5c5  ........
	defb 000h,080h,040h,000h,040h,080h,080h,000h	; a5cd  ..@.@...
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a5d5  ........
	defb 000h,000h,000h,020h,080h,080h,0e4h,078h	; a5dd  ... ...x
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a5e5  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a5ed  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a5f5  ........
	defb 000h,000h,000h,000h,000h,000h,000h,0c0h	; a5fd  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a605  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a60d  ........

; ----------------------------------------------------------------------
; DATOS dibujos_meta: Dibujos AC a CF: GOAL
;   0xa615..0xa735  (288 bytes)
DATA_dibujos_meta:
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a615  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a61d  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a625  ........
	defb 0fch,0fch,0fch,0fch,0fch,0fch,0fch,0fch	; a62d  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a635  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a63d  ........
	defb 0fch,0fch,0fch,0fch,0fch,0fch,0fch,0fch	; a645  ........
	defb 0fch,0fch,0fch,0fch,0fch,0fch,0fch,0fch	; a64d  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a655  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a65d  ........
	defb 080h,080h,080h,080h,080h,080h,080h,080h	; a665  ........
	defb 080h,080h,080h,080h,080h,080h,080h,080h	; a66d  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a675  ........
	defb 000h,0f8h,0f8h,0f8h,0f8h,0f8h,0f8h,0f8h	; a67d  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a685  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a68d  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a695  ........
	defb 000h,000h,000h,000h,000h,0c0h,0c0h,0c0h	; a69d  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a6a5  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a6ad  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a6b5  ........
	defb 000h,000h,007h,00ch,00ch,00dh,007h,000h	; a6bd  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a6c5  ........
	defb 000h,000h,080h,040h,000h,0c0h,0c0h,000h	; a6cd  ...@....
	defb 007h,00ch,00ch,007h,000h,007h,00ch,00fh	; a6d5  ........
	defb 00ch,000h,00ch,00ch,00ch,00fh,000h,000h	; a6dd  ........
	defb 080h,0c0h,0c0h,080h,000h,080h,0c0h,0c0h	; a6e5  ........
	defb 0c0h,000h,000h,000h,000h,0c0h,000h,000h	; a6ed  ........
	defb 000h,000h,01ch,01ch,000h,01ch,01ch,000h	; a6f5  ........
	defb 01ch,01ch,000h,010h,01ch,000h,000h,000h	; a6fd  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a705  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a70d  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a715  ........
	defb 000h,000h,020h,000h,020h,000h,020h,000h	; a71d  .. . . .
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a725  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a72d  ........

; ----------------------------------------------------------------------
; DATOS dibujos_control: Dibujos AC a CF: GO!, el cartel del control
;   0xa735..0xa855  (288 bytes)
DATA_dibujos_control:
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a735  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a73d  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a745  ........
	defb 0fch,0fch,0fch,0fch,0fch,0fch,0fch,0fch	; a74d  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a755  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a75d  ........
	defb 0fch,0fch,0fch,0fch,0fch,0fch,0fch,0fch	; a765  ........
	defb 0fch,0fch,0fch,0fch,0fch,0fch,0fch,0fch	; a76d  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a775  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a77d  ........
	defb 080h,080h,080h,080h,080h,080h,080h,080h	; a785  ........
	defb 080h,080h,080h,080h,080h,080h,080h,080h	; a78d  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a795  ........
	defb 000h,0f8h,0f8h,0f8h,0f8h,0f8h,0f8h,0f8h	; a79d  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a7a5  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a7ad  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a7b5  ........
	defb 000h,000h,000h,000h,000h,0c0h,0c0h,0c0h	; a7bd  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a7c5  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a7cd  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a7d5  ........
	defb 000h,000h,007h,00ch,00ch,00ch,00dh,007h	; a7dd  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a7e5  ........
	defb 000h,000h,080h,040h,040h,000h,0c0h,0c0h	; a7ed  ...@@...
	defb 000h,007h,00ch,00ch,00ch,007h,000h,000h	; a7f5  ........
	defb 001h,003h,003h,000h,018h,018h,000h,000h	; a7fd  ........
	defb 000h,080h,0c0h,0c0h,0c0h,080h,000h,0c0h	; a805  ........
	defb 0c0h,080h,000h,000h,000h,000h,000h,000h	; a80d  ........
	defb 000h,000h,01ch,010h,01ch,000h,01ch,014h	; a815  ........
	defb 01ch,000h,006h,00ch,008h,000h,020h,000h	; a81d  ...... .
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a825  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a82d  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a835  ........
	defb 000h,000h,020h,000h,020h,000h,020h,000h	; a83d  .. . . .
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a845  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a84d  ........

; ----------------------------------------------------------------------
; DATOS dibujos_choque_1: Dibujos 8C a A3 en las dos primeras fases del choque
;   0xa855..0xa915  (192 bytes)
DATA_dibujos_choque_1:
	defb 000h,000h,000h,001h,042h,010h,01ch,008h	; a855  ....B...
	defb 0e4h,040h,010h,004h,000h,00ch,022h,002h	; a85d  .@....".
	defb 000h,000h,000h,010h,050h,040h,080h,018h	; a865  ....P@..
	defb 020h,040h,000h,060h,010h,060h,010h,000h	; a86d   @.`.`..
	defb 000h,000h,000h,000h,021h,00bh,003h,007h	; a875  ....!...
	defb 01bh,03fh,00fh,00bh,01fh,032h,000h,000h	; a87d  .?...2..
	defb 000h,000h,000h,000h,020h,020h,040h,0e0h	; a885  ....  @.
	defb 0c0h,0a0h,0c0h,080h,0e0h,090h,000h,000h	; a88d  ........
	defb 006h,014h,01eh,067h,0c6h,05fh,00fh,05bh	; a895  ...g._.[
	defb 0afh,067h,067h,033h,04dh,030h,00bh,001h	; a89d  .gg3M0..
	defb 0c0h,090h,058h,0b1h,02ch,0e8h,0f8h,0fdh	; a8a5  ..X.,...
	defb 0f2h,0e0h,0e0h,0cch,078h,0b0h,010h,080h	; a8ad  ....x...
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a8b5  ........
	defb 000h,000h,000h,000h,000h,000h,000h,013h	; a8bd  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a8c5  ........
	defb 000h,000h,000h,000h,000h,030h,07ch,0fah	; a8cd  .....0|.
	defb 00eh,03ah,078h,066h,0ceh,0e8h,0fch,069h	; a8d5  .:xf...i
	defb 054h,026h,066h,033h,02ch,013h,00dh,001h	; a8dd  T&f3,...
	defb 04ch,0dah,069h,013h,074h,005h,001h,000h	; a8e5  L.i.t...
	defb 003h,007h,007h,00ch,0a1h,0d3h,03ah,09ch	; a8ed  ......:.
	defb 000h,000h,080h,080h,080h,0c0h,080h,080h	; a8f5  ........
	defb 040h,0c0h,080h,080h,000h,000h,000h,000h	; a8fd  @.......
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a905  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a90d  ........

; ----------------------------------------------------------------------
; DATOS dibujos_choque_2: Dibujos 8C a AB en las demas
;   0xa915..0xaa15  (256 bytes)
DATA_dibujos_choque_2:
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a915  ........
	defb 009h,00dh,013h,00eh,00ch,019h,031h,036h	; a91d  ......16
	defb 000h,000h,000h,000h,000h,008h,030h,000h	; a925  ......0.
	defb 0ech,0fbh,087h,009h,070h,09bh,00fh,0dfh	; a92d  ....p...
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a935  ........
	defb 000h,000h,0e0h,080h,080h,0e0h,070h,0a0h	; a93d  ......p.
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a945  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a94d  ........
	defb 00fh,01eh,0cfh,07ch,00ch,005h,063h,03ch	; a955  ...|..c<
	defb 03dh,017h,01bh,01bh,004h,003h,008h,000h	; a95d  =.......
	defb 0efh,007h,0a3h,011h,093h,0fbh,0eeh,0deh	; a965  ........
	defb 0fch,0bfh,09eh,0c3h,087h,0feh,074h,0c0h	; a96d  ......t.
	defb 0b0h,0c0h,0f0h,098h,0b0h,0d0h,0e0h,020h	; a975  ....... 
	defb 0c0h,0a0h,030h,060h,000h,000h,000h,000h	; a97d  ..0`....
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a985  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a98d  ........
	defb 000h,000h,001h,002h,003h,001h,001h,041h	; a995  .......A
	defb 043h,022h,01bh,01fh,00eh,01ch,00ch,0cfh	; a99d  C"......
	defb 000h,001h,003h,007h,007h,09ch,0ffh,061h	; a9a5  .......a
	defb 020h,0c7h,01fh,038h,066h,0efh,092h,001h	; a9ad   ..8f...
	defb 000h,080h,000h,000h,018h,0f0h,0f8h,03dh	; a9b5  .......=
	defb 04fh,081h,067h,0f7h,041h,008h,005h,004h	; a9bd  O.g.A...
	defb 000h,000h,000h,000h,020h,0c0h,080h,080h	; a9c5  .... ...
	defb 000h,000h,080h,090h,0e0h,0c0h,080h,0c0h	; a9cd  ........
	defb 07eh,033h,018h,00fh,04fh,039h,01ch,01ch	; a9d5  ~3..O9..
	defb 006h,00eh,00eh,00bh,001h,001h,000h,000h	; a9dd  ........
	defb 01fh,005h,03eh,036h,0a0h,0c1h,032h,020h	; a9e5  ..>6..2 
	defb 084h,046h,043h,0b7h,0c0h,078h,0d3h,01fh	; a9ed  .FC..x..
	defb 083h,0c0h,0e6h,0c4h,042h,011h,01dh,033h	; a9f5  ....B..3
	defb 005h,01ch,0c9h,08fh,019h,0bch,0f4h,0c0h	; a9fd  ........
	defb 088h,0d0h,010h,0a0h,0e0h,0c0h,080h,080h	; aa05  ........
	defb 000h,080h,0c0h,080h,080h,000h,000h,000h	; aa0d  ........

; ----------------------------------------------------------------------
; DATOS tabla_recorridos: Que recorrido toca: ocho por nivel, tres niveles;
;   por el fallo de 0x6EE8 el nivel 2 empieza en el quinto, el 3 en el noveno
;   y los ocho ultimos no se leen
;   0xaa15..0xaa45  (48 bytes)
DATA_tabla_recorridos:
	defw 0aaa1h,0aa45h,0aafdh,0ab59h,0abb5h,0ac11h,0ac6dh,0acc9h	; aa15
	defw 0ab59h,0abb5h,0ac11h,0ac6dh,0acc9h,0aa45h,0aaa1h,0aafdh	; aa25
	defw 0ac11h,0ac6dh,0acc9h,0aa45h,0aaa1h,0aafdh,0ab59h,0abb5h	; aa35

; ----------------------------------------------------------------------
; DATOS recorrido_2: (el numero que tiene en el nivel 1) Cinco etapas: clases
;   de tramo, y las rectas, curvas sostenidas y carteles con lo que duran
;   0xaa45..0xaaa1  (92 bytes)
DATA_recorrido_2:
	defb 001h,001h,064h,002h,011h,005h,001h,062h,002h,045h,073h,002h,00dh,001h,039h,074h	; aa45  ..d....b.Es...9t
	defb 001h,001h,0c8h,001h,001h,060h,002h,019h,00dh,001h,067h,002h,050h,06bh,002h,005h	; aa55  .....`....g.Pk..
	defb 001h,031h,074h,001h,001h,0c8h,001h,001h,060h,002h,019h,067h,002h,051h,007h,001h	; aa65  .1t.....`..g.Q..
	defb 06dh,002h,007h,001h,033h,074h,001h,001h,0c8h,001h,001h,064h,002h,011h,062h,002h	; aa75  m...3t.....d..b.
	defb 045h,00dh,001h,073h,002h,00dh,001h,039h,074h,001h,001h,0c8h,001h,001h,064h,002h	; aa85  E..s...9t.....d.
	defb 013h,033h,060h,002h,019h,073h,002h,039h,074h,001h,001h,0c8h	; aa95  .3`..s.9t...

; ----------------------------------------------------------------------
; DATOS recorrido_1: (el numero que tiene en el nivel 1) Cinco etapas: clases
;   de tramo, y las rectas, curvas sostenidas y carteles con lo que duran
;   0xaaa1..0xaafd  (92 bytes)
DATA_recorrido_1:
	defb 001h,001h,064h,002h,011h,005h,001h,062h,002h,045h,073h,002h,00dh,001h,039h,074h	; aaa1  ..d....b.Es...9t
	defb 001h,001h,0c8h,001h,001h,060h,002h,019h,00dh,001h,067h,002h,050h,06bh,002h,005h	; aab1  .....`....g.Pk..
	defb 001h,031h,074h,001h,001h,0c8h,001h,001h,064h,002h,013h,033h,060h,002h,019h,073h	; aac1  .1t.....d..3`..s
	defb 002h,039h,074h,001h,001h,0c8h,001h,001h,060h,002h,019h,067h,002h,051h,007h,001h	; aad1  .9t.....`..g.Q..
	defb 06dh,002h,007h,001h,033h,074h,001h,001h,0c8h,001h,001h,064h,002h,011h,062h,002h	; aae1  m...3t.....d..b.
	defb 045h,00dh,001h,073h,002h,00dh,001h,039h,074h,001h,001h,0c8h	; aaf1  E..s...9t...

; ----------------------------------------------------------------------
; DATOS recorrido_3: (el numero que tiene en el nivel 1) Cinco etapas: clases
;   de tramo, y las rectas, curvas sostenidas y carteles con lo que duran
;   0xaafd..0xab59  (92 bytes)
DATA_recorrido_3:
	defb 001h,001h,060h,002h,019h,067h,002h,051h,007h,001h,06dh,002h,007h,001h,033h,074h	; aafd  ..`..g.Q..m...3t
	defb 001h,001h,0c8h,001h,001h,060h,002h,019h,00dh,001h,067h,002h,050h,06bh,002h,005h	; ab0d  .....`....g.Pk..
	defb 001h,031h,074h,001h,001h,0c8h,001h,001h,064h,002h,011h,062h,002h,045h,00dh,001h	; ab1d  .1t.....d..b.E..
	defb 073h,002h,00dh,001h,039h,074h,001h,001h,0c8h,001h,001h,064h,002h,011h,005h,001h	; ab2d  s...9t.....d....
	defb 062h,002h,045h,073h,002h,00dh,001h,039h,074h,001h,001h,0c8h,001h,001h,064h,002h	; ab3d  b.Es...9t.....d.
	defb 013h,033h,060h,002h,019h,073h,002h,039h,074h,001h,001h,0c8h	; ab4d  .3`..s.9t...

; ----------------------------------------------------------------------
; DATOS recorrido_4: (el numero que tiene en el nivel 1) Cinco etapas: clases
;   de tramo, y las rectas, curvas sostenidas y carteles con lo que duran
;   0xab59..0xabb5  (92 bytes)
DATA_recorrido_4:
	defb 001h,001h,064h,002h,011h,062h,002h,045h,00dh,001h,073h,002h,00dh,001h,039h,074h	; ab59  ..d..b.E..s...9t
	defb 001h,001h,0c8h,001h,001h,060h,002h,019h,00dh,001h,067h,002h,050h,06bh,002h,005h	; ab69  .....`....g.Pk..
	defb 001h,031h,074h,001h,001h,0c8h,001h,001h,064h,002h,011h,005h,001h,062h,002h,045h	; ab79  .1t.....d....b.E
	defb 073h,002h,00dh,001h,039h,074h,001h,001h,0c8h,001h,001h,060h,002h,019h,067h,002h	; ab89  s...9t.....`..g.
	defb 051h,007h,001h,06dh,002h,007h,001h,033h,074h,001h,001h,0c8h,001h,001h,064h,002h	; ab99  Q..m...3t.....d.
	defb 013h,033h,060h,002h,019h,073h,002h,039h,074h,001h,001h,0c8h	; aba9  .3`..s.9t...

; ----------------------------------------------------------------------
; DATOS recorrido_5: (el numero que tiene en el nivel 1) Cinco etapas: clases
;   de tramo, y las rectas, curvas sostenidas y carteles con lo que duran
;   0xabb5..0xac11  (92 bytes)
DATA_recorrido_5:
	defb 001h,001h,064h,002h,013h,033h,060h,002h,019h,073h,002h,039h,074h,001h,001h,0c8h	; abb5  ..d..3`..s.9t...
	defb 001h,001h,060h,002h,019h,00dh,001h,067h,002h,050h,06bh,002h,005h,001h,031h,074h	; abc5  ..`....g.Pk...1t
	defb 001h,001h,0c8h,001h,001h,060h,002h,019h,067h,002h,051h,007h,001h,06dh,002h,007h	; abd5  .....`..g.Q..m..
	defb 001h,033h,074h,001h,001h,0c8h,001h,001h,064h,002h,011h,005h,001h,062h,002h,045h	; abe5  .3t.....d....b.E
	defb 073h,002h,00dh,001h,039h,074h,001h,001h,0c8h,001h,001h,064h,002h,011h,062h,002h	; abf5  s...9t.....d..b.
	defb 045h,00dh,001h,073h,002h,00dh,001h,039h,074h,001h,001h,0c8h	; ac05  E..s...9t...

; ----------------------------------------------------------------------
; DATOS recorrido_6: (el numero que tiene en el nivel 1) Cinco etapas: clases
;   de tramo, y las rectas, curvas sostenidas y carteles con lo que duran
;   0xac11..0xac6d  (92 bytes)
DATA_recorrido_6:
	defb 001h,001h,064h,002h,011h,005h,001h,062h,002h,045h,073h,002h,00dh,001h,039h,074h	; ac11  ..d....b.Es...9t
	defb 001h,001h,0c8h,001h,001h,060h,002h,019h,00dh,001h,067h,002h,050h,06bh,002h,005h	; ac21  .....`....g.Pk..
	defb 001h,031h,074h,001h,001h,0c8h,001h,001h,060h,002h,019h,067h,002h,051h,007h,001h	; ac31  .1t.....`..g.Q..
	defb 06dh,002h,007h,001h,033h,074h,001h,001h,0c8h,001h,001h,064h,002h,013h,033h,060h	; ac41  m...3t.....d..3`
	defb 002h,019h,073h,002h,039h,074h,001h,001h,0c8h,001h,001h,064h,002h,011h,062h,002h	; ac51  ..s.9t.....d..b.
	defb 045h,00dh,001h,073h,002h,00dh,001h,039h,074h,001h,001h,0c8h	; ac61  E..s...9t...

; ----------------------------------------------------------------------
; DATOS recorrido_7: (el numero que tiene en el nivel 1) Cinco etapas: clases
;   de tramo, y las rectas, curvas sostenidas y carteles con lo que duran
;   0xac6d..0xacc9  (92 bytes)
DATA_recorrido_7:
	defb 001h,001h,060h,002h,019h,00dh,001h,067h,002h,050h,06bh,002h,005h,001h,031h,074h	; ac6d  ..`....g.Pk...1t
	defb 001h,001h,0c8h,001h,001h,064h,002h,011h,005h,001h,062h,002h,045h,073h,002h,00dh	; ac7d  .....d....b.Es..
	defb 001h,039h,074h,001h,001h,0c8h,001h,001h,060h,002h,019h,067h,002h,051h,007h,001h	; ac8d  .9t.....`..g.Q..
	defb 06dh,002h,007h,001h,033h,074h,001h,001h,0c8h,001h,001h,064h,002h,011h,062h,002h	; ac9d  m...3t.....d..b.
	defb 045h,00dh,001h,073h,002h,00dh,001h,039h,074h,001h,001h,0c8h,001h,001h,064h,002h	; acad  E..s...9t.....d.
	defb 013h,033h,060h,002h,019h,073h,002h,039h,074h,001h,001h,0c8h	; acbd  .3`..s.9t...

; ----------------------------------------------------------------------
; DATOS recorrido_8: (el numero que tiene en el nivel 1) Cinco etapas: clases
;   de tramo, y las rectas, curvas sostenidas y carteles con lo que duran
;   0xacc9..0xad25  (92 bytes)
DATA_recorrido_8:
	defb 001h,001h,060h,002h,019h,00dh,001h,067h,002h,050h,06bh,002h,005h,001h,031h,074h	; acc9  ..`....g.Pk...1t
	defb 001h,001h,0c8h,001h,001h,064h,002h,011h,005h,001h,062h,002h,045h,073h,002h,00dh	; acd9  .....d....b.Es..
	defb 001h,039h,074h,001h,001h,0c8h,001h,001h,060h,002h,019h,067h,002h,051h,007h,001h	; ace9  .9t.....`..g.Q..
	defb 06dh,002h,007h,001h,033h,074h,001h,001h,0c8h,001h,001h,064h,002h,011h,062h,002h	; acf9  m...3t.....d..b.
	defb 045h,00dh,001h,073h,002h,00dh,001h,039h,074h,001h,001h,0c8h,001h,001h,064h,002h	; ad09  E..s...9t.....d.
	defb 013h,033h,060h,002h,019h,073h,002h,039h,074h,001h,001h,0c8h	; ad19  .3`..s.9t...

; ----------------------------------------------------------------------
; DATOS letras: Caracteres 20 a 8F
;   0xad25..0xb0a5  (896 bytes)
DATA_letras:
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ad25  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ad2d  ........
	defb 000h,000h,001h,003h,007h,00fh,03fh,000h	; ad35  ......?.
	defb 00fh,07fh,0fch,0f3h,0efh,000h,000h,03fh	; ad3d  .......?
	defb 000h,00fh,000h,000h,000h,000h,000h,000h	; ad45  ........
	defb 00fh,03fh,000h,0f3h,0fdh,0fch,0fch,04ch	; ad4d  .?.....L
	defb 0c0h,0f0h,0f8h,0fch,0feh,0f8h,0feh,0fch	; ad55  ........
	defb 03fh,01fh,007h,007h,000h,000h,000h,000h	; ad5d  ?.......
	defb 07ch,0e3h,001h,017h,000h,03fh,00fh,000h	; ad65  |....?..
	defb 000h,0f0h,0c0h,0fdh,0e0h,0e0h,000h,000h	; ad6d  ........
	defb 0e0h,000h,0feh,0fch,000h,000h,000h,000h	; ad75  ........
	defb 0f8h,000h,000h,000h,000h,000h,000h,000h	; ad7d  ........
	defb 0feh,0fch,0f8h,0f8h,0f8h,0f8h,0f8h,0f8h	; ad85  ........
	defb 0f8h,0f8h,0f8h,0f8h,0f8h,0f8h,0fch,0feh	; ad8d  ........
	defb 07fh,03fh,01fh,01fh,01fh,01fh,01fh,01fh	; ad95  .?......
	defb 01fh,01fh,01fh,01fh,01fh,01fh,03fh,07fh	; ad9d  ......?.
	defb 000h,01ch,026h,063h,063h,063h,032h,01ch	; ada5  ..&ccc2.
	defb 000h,00ch,01ch,00ch,00ch,00ch,00ch,03fh	; adad  .......?
	defb 000h,03eh,063h,007h,01eh,03ch,070h,07fh	; adb5  .>c..<p.
	defb 000h,07fh,006h,00ch,01eh,003h,063h,03eh	; adbd  ......c>
	defb 000h,00eh,01eh,036h,066h,07fh,006h,006h	; adc5  ...6f...
	defb 000h,07eh,060h,07eh,003h,003h,063h,03eh	; adcd  .~`~..c>
	defb 000h,01eh,030h,060h,07eh,063h,063h,03eh	; add5  ..0`~cc>
	defb 000h,07fh,063h,006h,00ch,018h,018h,018h	; addd  ..c.....
	defb 000h,03eh,063h,063h,03eh,063h,063h,03eh	; ade5  .>cc>cc>
	defb 000h,03eh,063h,063h,03fh,003h,006h,03ch	; aded  .>cc?..<
	defb 081h,03ch,07eh,07eh,03ch,000h,03ch,07eh	; adf5  .<~~<.<~
	defb 07eh,03ch,000h,03ch,07eh,07eh,03ch,081h	; adfd  ~<.<~~<.
	defb 081h,03ch,07eh,07eh,03ch,000h,03ch,07eh	; ae05  .<~~<.<~
	defb 07eh,03ch,000h,03ch,07eh,07eh,03ch,081h	; ae0d  ~<.<~~<.
	defb 081h,03ch,07eh,07eh,03ch,000h,03ch,07eh	; ae15  .<~~<.<~
	defb 07eh,03ch,000h,03ch,07eh,07eh,03ch,081h	; ae1d  ~<.<~~<.
	defb 000h,000h,00ch,00ch,000h,00ch,00ch,000h	; ae25  ........
	defb 000h,01ch,036h,063h,063h,07fh,063h,063h	; ae2d  ..6cc.cc
	defb 000h,07eh,063h,063h,07eh,063h,063h,07eh	; ae35  .~cc~cc~
	defb 000h,01eh,033h,060h,060h,060h,033h,01eh	; ae3d  ..3```3.
	defb 000h,07ch,066h,063h,063h,063h,066h,07ch	; ae45  .|fcccf|
	defb 000h,07fh,060h,060h,07ch,060h,060h,07fh	; ae4d  ..``|``.
	defb 000h,07fh,060h,060h,07ch,060h,060h,060h	; ae55  ..``|```
	defb 000h,01fh,030h,060h,067h,063h,033h,01fh	; ae5d  ..0`gc3.
	defb 000h,063h,063h,063h,07fh,063h,063h,063h	; ae65  .ccc.ccc
	defb 000h,03fh,00ch,00ch,00ch,00ch,00ch,03fh	; ae6d  .?.....?
	defb 000h,003h,003h,003h,003h,003h,063h,03eh	; ae75  ......c>
	defb 000h,063h,066h,06ch,078h,07ch,06eh,067h	; ae7d  .cflx|ng
	defb 000h,060h,060h,060h,060h,060h,060h,07fh	; ae85  .``````.
	defb 000h,063h,077h,07fh,07fh,06bh,063h,063h	; ae8d  .cw..kcc
	defb 000h,063h,073h,07bh,07fh,06fh,067h,063h	; ae95  .cs{.ogc
	defb 000h,03eh,063h,063h,063h,063h,063h,03eh	; ae9d  .>ccccc>
	defb 000h,07eh,063h,063h,063h,07eh,060h,060h	; aea5  .~ccc~``
	defb 000h,03eh,063h,063h,063h,06fh,066h,03bh	; aead  .>cccof;
	defb 000h,07eh,063h,063h,067h,07ch,06eh,067h	; aeb5  .~ccg|ng
	defb 000h,03ch,066h,060h,03eh,003h,063h,03eh	; aebd  .<f`>.c>
	defb 000h,03fh,00ch,00ch,00ch,00ch,00ch,00ch	; aec5  .?......
	defb 000h,063h,063h,063h,063h,063h,063h,03eh	; aecd  .cccccc>
	defb 000h,063h,063h,063h,077h,03eh,01ch,008h	; aed5  .cccw>..
	defb 000h,063h,063h,06bh,07fh,07fh,036h,022h	; aedd  .cck..6"
	defb 000h,063h,077h,03eh,01ch,03eh,077h,063h	; aee5  .cw>.>wc
	defb 000h,033h,033h,033h,01eh,00ch,00ch,00ch	; aeed  .333....
	defb 000h,07fh,007h,00eh,01ch,038h,070h,07fh	; aef5  .....8p.
	defb 03ch,042h,099h,0a1h,0a1h,099h,042h,03ch	; aefd  <B....B<
	defb 03eh,07eh,060h,07ch,03eh,006h,07eh,07ch	; af05  >~`|>.~|
	defb 03eh,07eh,060h,07ch,07ch,060h,07eh,03eh	; af0d  >~`||`~>
	defb 03eh,07eh,060h,06eh,06eh,066h,07eh,03eh	; af15  >~`nnf~>
	defb 01ch,01ch,03eh,02eh,02eh,067h,05fh,05fh	; af1d  ..>..g__
	defb 000h,040h,040h,04bh,052h,062h,052h,04ah	; af25  .@@KRbRJ
	defb 000h,000h,000h,040h,0a1h,0a2h,0a4h,0a8h	; af2d  ...@....
	defb 000h,020h,020h,0b8h,024h,024h,024h,024h	; af35  .  .$$$$
	defb 000h,043h,044h,044h,044h,073h,000h,000h	; af3d  .CDDDs..
	defb 000h,022h,0a2h,0aah,0b6h,022h,000h,000h	; af45  ."..."..
	defb 000h,000h,0f9h,022h,022h,022h,021h,000h	; af4d  ..."""!.
	defb 000h,000h,09ch,052h,052h,05ch,090h,000h	; af55  ...RR\..
	defb 000h,000h,07eh,018h,018h,018h,018h,000h	; af5d  ..~.....
	defb 000h,000h,0c6h,0eeh,0d6h,0c6h,0c6h,000h	; af65  ........
	defb 000h,000h,000h,03fh,070h,03eh,007h,07eh	; af6d  ...?p>.~
	defb 000h,00ch,00ch,03fh,00ch,00ch,00ch,006h	; af75  ...?....
	defb 000h,000h,000h,06eh,073h,063h,063h,063h	; af7d  ...nsccc
	defb 000h,003h,003h,03fh,063h,063h,063h,03fh	; af85  ...?ccc?
	defb 000h,000h,000h,06ch,073h,060h,060h,060h	; af8d  ...ls```
	defb 000h,060h,060h,06eh,073h,063h,063h,063h	; af95  .``nsccc
	defb 000h,000h,000h,000h,000h,000h,018h,018h	; af9d  ........
	defb 000h,000h,000h,000h,03eh,000h,000h,000h	; afa5  ....>...
	defb 000h,00ch,01eh,01eh,01eh,00ch,000h,00ch	; afad  ........
	defb 000h,03ch,042h,042h,042h,042h,042h,000h	; afb5  .<BBBBB.
	defb 042h,042h,042h,042h,042h,042h,03ch,000h	; afbd  BBBBBB<.
	defb 000h,002h,002h,002h,002h,002h,002h,000h	; afc5  ........
	defb 002h,002h,002h,002h,002h,002h,002h,000h	; afcd  ........
	defb 000h,03ch,002h,002h,002h,002h,002h,03ch	; afd5  .<.....<
	defb 040h,040h,040h,040h,040h,040h,03eh,000h	; afdd  @@@@@@>.
	defb 002h,002h,002h,002h,002h,002h,03ch,000h	; afe5  ......<.
	defb 000h,002h,042h,042h,042h,042h,042h,03ch	; afed  ..BBBBB<
	defb 000h,03ch,040h,040h,040h,040h,040h,03ch	; aff5  .<@@@@@<
	defb 000h,03ch,002h,002h,002h,002h,002h,000h	; affd  .<......
	defb 000h,03ch,042h,042h,042h,042h,042h,03ch	; b005  .<BBBBB<
	defb 000h,000h,000h,010h,000h,000h,000h,000h	; b00d  ........
	defb 000h,00eh,01eh,036h,066h,07fh,006h,006h	; b015  ...6f...
	defb 000h,000h,000h,000h,03eh,000h,000h,000h	; b01d  ....>...
	defb 000h,01ch,036h,063h,063h,07fh,063h,063h	; b025  ..6cc.cc
	defb 000h,01eh,033h,060h,060h,060h,033h,01eh	; b02d  ..3```3.
	defb 000h,07fh,060h,060h,07ch,060h,060h,07fh	; b035  ..``|``.
	defb 000h,01fh,030h,060h,067h,063h,033h,01fh	; b03d  ..0`gc3.
	defb 000h,063h,063h,063h,07fh,063h,063h,063h	; b045  .ccc.ccc
	defb 000h,03fh,00ch,00ch,00ch,00ch,00ch,03fh	; b04d  .?.....?
	defb 000h,063h,077h,07fh,07fh,06bh,063h,063h	; b055  .cw..kcc
	defb 000h,063h,073h,07bh,07fh,06fh,067h,063h	; b05d  .cs{.ogc
	defb 000h,03eh,063h,063h,063h,063h,063h,03eh	; b065  .>ccccc>
	defb 000h,07eh,063h,063h,067h,07ch,06eh,067h	; b06d  .~ccg|ng
	defb 000h,03ch,066h,060h,03eh,003h,063h,03eh	; b075  .<f`>.c>
	defb 000h,03fh,00ch,00ch,00ch,00ch,00ch,00ch	; b07d  .?......
	defb 000h,063h,063h,063h,077h,03eh,01ch,008h	; b085  .cccw>..
	defb 000h,033h,033h,033h,01eh,00ch,00ch,00ch	; b08d  .333....
	defb 000h,00ch,00ch,03fh,00ch,00ch,00ch,006h	; b095  ...?....
	defb 000h,060h,060h,06eh,073h,063h,063h,063h	; b09d  .``nsccc

; ----------------------------------------------------------------------
; DATOS colores_de_letras: Un byte para el caracter 20 y otro para el 21; ocho
;   por caracter del 22 al 2B; uno para 2C a 2F y otro para 30 a 39; ocho por
;   caracter del 3A al 3F; y tres sueltos: 40 a 71, 72 a 7E y 7F a 8F
;   0xb0a5..0xb12c  (135 bytes)
DATA_colores_de_letras:
	defb 000h,055h	; b0a5
	defb 055h,055h,0f5h,0f5h,0f5h,0f5h,0f5h,0ffh	; b0a7  UU......
	defb 0f5h,0f5h,0f7h,0f7h,0f7h,0ffh,0ffh,0f7h	; b0af  ........
	defb 055h,0f7h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b0b7  U.......
	defb 0f5h,0f5h,0ffh,0f7h,0f7h,0f7h,0f7h,0f7h	; b0bf  ........
	defb 0f5h,0f5h,0f5h,0f5h,0f5h,0f7h,075h,075h	; b0c7  ......uu
	defb 075h,075h,075h,075h,055h,055h,055h,055h	; b0cf  uuuuUUUU
	defb 0f7h,0f7h,0f7h,0f7h,077h,075h,075h,055h	; b0d7  ....wuuU
	defb 0ffh,0f7h,0f7h,075h,075h,075h,055h,055h	; b0df  ...uuuUU
	defb 0f7h,077h,075h,075h,055h,055h,055h,055h	; b0e7  .wuuUUUU
	defb 075h,055h,055h,055h,055h,055h,055h,055h	; b0ef  uUUUUUUU
	defb 051h,0b5h	; b0f7
	defb 051h,091h,091h,091h,091h,011h,041h,041h	; b0f9  Q.....AA
	defb 041h,041h,011h,041h,041h,041h,041h,051h	; b101  AA.AAAAQ
	defb 051h,041h,041h,041h,041h,011h,091h,091h	; b109  QAAAA...
	defb 091h,091h,011h,041h,041h,041h,041h,051h	; b111  ...AAAAQ
	defb 051h,041h,041h,041h,041h,011h,041h,041h	; b119  QAAAA.AA
	defb 041h,041h,011h,091h,091h,091h,091h,051h	; b121  AA.....Q
	defb 0f5h,0b1h,0f1h	; b129

; ----------------------------------------------------------------------
; DATOS dibujos_fondo: Caracteres 00 a 8B del segundo tercio: los horizontes
;   0xb12c..0xb58c  (1120 bytes)
DATA_dibujos_fondo:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b12c  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,003h	; b134  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0fch,0e0h,01ch	; b13c  ........
	defb 0ffh,0ffh,0feh,0e0h,00ah,01dh,0fch,025h	; b144  .......%
	defb 0f0h,0c0h,018h,0afh,039h,0d1h,04fh,0fah	; b14c  ....9.O.
	defb 049h,01bh,053h,046h,0a9h,08ah,054h,0b0h	; b154  I.SF..T.
	defb 00fh,003h,018h,0f5h,09ch,08bh,0f2h,05fh	; b15c  ......._
	defb 0ffh,0ffh,07fh,007h,050h,0b8h,03fh,0a4h	; b164  ....P.?.
	defb 0ffh,0ffh,0ffh,0ffh,03fh,04fh,0a5h,0d7h	; b16c  ....?O..
	defb 0ffh,0ffh,0ffh,0ffh,0fch,00fh,0f0h,07fh	; b174  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0f0h,0feh,01fh	; b17c  ........
	defb 0ffh,0ffh,0ffh,00eh,01fh,01fh,00eh,00eh	; b184  ........
	defb 0c0h,0c0h,080h,080h,080h,080h,0ffh,080h	; b18c  ........
	defb 0ffh,0ffh,0c1h,07fh,07fh,071h,077h,077h	; b194  .....qww
	defb 0ffh,0ffh,0c1h,07fh,07fh,07fh,07fh,07fh	; b19c  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,080h,0f8h,01fh	; b1a4  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f0h	; b1ac  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b1b4  ........
	defb 0ffh,0ffh,0ffh,0fch,0f0h,006h,03fh,0ffh	; b1bc  ......?.
	defb 0ffh,0ffh,0ffh,07fh,01fh,003h,019h,0ffh	; b1c4  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0fch,0e0h,0f8h	; b1cc  ........
	defb 0ffh,0ffh,0feh,0e0h,0fch,0c3h,019h,0e6h	; b1d4  ........
	defb 0f0h,0c0h,0cbh,01eh,09dh,073h,0c5h,01bh	; b1dc  .....s..
	defb 0a9h,037h,072h,0d3h,059h,099h,02dh,02ch	; b1e4  .7r.Y.-,
	defb 0f8h,01fh,001h,098h,066h,030h,08fh,063h	; b1ec  ....f0.c
	defb 0ffh,0ffh,0f8h,01fh,0e3h,01ch,003h,0f0h	; b1f4  ........
	defb 0ffh,0ffh,0ffh,0ffh,0e3h,081h,056h,0ffh	; b1fc  ......V.
	defb 0ffh,0ffh,0ffh,097h,003h,06eh,093h,0ffh	; b204  .....n..
	defb 0ffh,0f0h,0e0h,0e0h,0c0h,07fh,0ffh,0ffh	; b20c  ........
	defb 0ffh,0ffh,07fh,027h,001h,00ch,004h,0ffh	; b214  ...'....
	defb 0ffh,0f3h,0f1h,0e1h,0c0h,080h,0e2h,0ffh	; b21c  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,001h	; b224  ........
	defb 0ffh,001h,001h,001h,001h,001h,001h,001h	; b22c  ........
	defb 059h,059h,059h,059h,059h,059h,059h,055h	; b234  YYYYYYYU
	defb 023h,023h,023h,023h,023h,023h,0a3h,0a3h	; b23c  ######..
	defb 0ffh,080h,080h,080h,080h,080h,080h,080h	; b244  ........
	defb 001h,001h,001h,001h,001h,001h,001h,003h	; b24c  ........
	defb 055h,0d5h,0d5h,0d5h,0abh,0ebh,0b7h,035h	; b254  U......5
	defb 0bbh,0bbh,0bbh,0bbh,05dh,05dh,04dh,04dh	; b25c  ....]]MM
	defb 080h,080h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h	; b264  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,006h,01fh,098h	; b26c  ........
	defb 00fh,01fh,01fh,03fh,03fh,0f7h,0e3h,0c1h	; b274  ...??...
	defb 080h,0e0h,0f0h,0feh,0bfh,0b3h,09ch,0dfh	; b27c  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0e0h,0fch,037h	; b284  .......7
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,007h,01fh,098h	; b28c  ........
	defb 007h,007h,007h,00fh,01fh,03fh,0fch,0f0h	; b294  .....?..
	defb 0bfh,0dfh,09fh,037h,0b7h,0ffh,0ffh,0f8h	; b29c  ...7....
	defb 07eh,0fch,0feh,056h,057h,0ffh,0ffh,0ffh	; b2a4  ~..VW...
	defb 0c0h,0f0h,0f8h,0feh,037h,0f7h,0fdh,0feh	; b2ac  ....7...
	defb 001h,001h,001h,001h,001h,001h,001h,003h	; b2b4  ........
	defb 055h,055h,055h,055h,06bh,0ebh,0f7h,0b5h	; b2bc  UUUUk...
	defb 0b3h,0b3h,0b3h,0bbh,05dh,05dh,04dh,04dh	; b2c4  ....]]MM
	defb 087h,08fh,08fh,09fh,0dfh,001h,083h,09fh	; b2cc  ........
	defb 0feh,0feh,076h,076h,0fah,0dah,0dbh,0cbh	; b2d4  ..vv....
	defb 092h,012h,013h,013h,013h,033h,07bh,06bh	; b2dc  .....3{k
	defb 037h,037h,033h,033h,033h,033h,036h,074h	; b2e4  7733336t
	defb 001h,001h,081h,081h,083h,083h,087h,087h	; b2ec  ........
	defb 0c0h,0e0h,0f0h,0fch,0f7h,067h,06fh,06fh	; b2f4  .....goo
	defb 033h,073h,077h,077h,0bbh,0bbh,09bh,09bh	; b2fc  3sww....
	defb 0ffh,0ffh,0ffh,0ffh,080h,080h,080h,0c0h	; b304  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0e0h,0fch,0d8h	; b30c  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,00eh,03fh,0f8h	; b314  ......?.
	defb 007h,007h,007h,00fh,01fh,03fh,003h,0ffh	; b31c  .....?..
	defb 0ffh,0ffh,0ffh,0b7h,0b7h,0ffh,0ffh,0f8h	; b324  ........
	defb 07eh,0fch,0feh,056h,057h,0ffh,0ffh,0feh	; b32c  ~..VW...
	defb 03fh,0f7h,0ffh,0aeh,0a6h,0ffh,0ffh,0fbh	; b334  ?.......
	defb 0edh,0f9h,0fch,0ach,0aeh,0ffh,0ffh,0ffh	; b33c  ........
	defb 03fh,0bdh,0bfh,0abh,056h,0d6h,07fh,06fh	; b344  ?...V..o
	defb 0f6h,0bfh,0f7h,0f7h,0bbh,0a9h,0fdh,0ffh	; b34c  ........
	defb 08fh,09fh,09fh,0ffh,0ffh,080h,087h,0dfh	; b354  ........
	defb 07bh,03ah,0bfh,0aeh,0aeh,0ffh,0ffh,0fbh	; b35c  {:......
	defb 0fdh,0f9h,0fch,0ach,0aeh,0ffh,0ffh,0ffh	; b364  ........
	defb 0c0h,0e0h,0f0h,0feh,0efh,06fh,07bh,03bh	; b36c  .....o{;
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0e0h,0fch,01fh	; b374  ........
	defb 001h,001h,001h,001h,003h,003h,007h,007h	; b37c  ........
	defb 053h,053h,053h,052h,052h,0dah,0ffh,0bbh	; b384  SSSRR...
	defb 0ffh,0ffh,080h,0c0h,0c0h,0e0h,0f8h,0fch	; b38c  ........
	defb 0ffh,0ffh,0ffh,0ffh,001h,001h,001h,001h	; b394  ........
	defb 0ffh,0ffh,0ffh,0cbh,0cbh,0c9h,0c9h,0fdh	; b39c  ........
	defb 007h,00fh,00fh,01fh,01fh,09fh,02bh,02fh	; b3a4  ......+/
	defb 029h,029h,029h,029h,07bh,07bh,0ffh,0fdh	; b3ac  )))){{..
	defb 03eh,07fh,0b7h,0bdh,095h,097h,09eh,0b6h	; b3b4  >.......
	defb 00fh,01fh,01fh,03fh,010h,0b0h,0fbh,0ffh	; b3bc  ...?....
	defb 07bh,0ffh,0bfh,02eh,0eeh,0ffh,0ffh,0ffh	; b3c4  {.......
	defb 03dh,0f9h,0fch,0ach,0aeh,0ffh,0ffh,0ffh	; b3cc  =.......
	defb 001h,0c1h,0f3h,0f8h,0fch,0feh,06fh,06fh	; b3d4  ......oo
	defb 0f7h,0d7h,0dfh,07eh,06eh,0ffh,0ffh,0fbh	; b3dc  ...~n...
	defb 07fh,0ffh,0ffh,0afh,0afh,0ffh,0ffh,0ffh	; b3e4  ........
	defb 0fdh,06dh,06eh,07fh,03bh,03bh,0ffh,0ffh	; b3ec  .mn.;;..
	defb 0b6h,0ffh,0f7h,0f6h,0bah,0bah,0fbh,0fbh	; b3f4  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,001h,001h,001h	; b3fc  ........
	defb 0ffh,0ffh,0ffh,080h,080h,080h,0c0h,0c0h	; b404  ........
	defb 001h,001h,001h,003h,003h,00fh,03fh,0f6h	; b40c  ......?.
	defb 06bh,06fh,0abh,0abh,056h,0d6h,06eh,06ah	; b414  ko..V.nj
	defb 0f6h,0feh,07fh,076h,0bah,0bah,09bh,09bh	; b41c  ...v....
	defb 0c0h,0e0h,0f0h,0feh,0efh,043h,040h,060h	; b424  .....C@`
	defb 0ffh,0ffh,080h,0c0h,0e0h,0e0h,0fch,03bh	; b42c  .......;
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b434  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,042h	; b43c  .......B
	defb 018h,018h,0ffh,018h,018h,018h,018h,018h	; b444  ........
	defb 054h,03ah,054h,03ah,05eh,028h,056h,02ah	; b44c  T:T:^(V*
	defb 0ffh,0ffh,0ffh,0ffh,042h,0ffh,032h,06ch	; b454  ....B.2l
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0aah,0ffh	; b45c  ........
	defb 054h,02ah,05ch,02ch,056h,030h,0aah,06ch	; b464  T*\,V0.l
	defb 054h,02ah,05ch,02ch,056h,030h,0aah,064h	; b46c  T*\,V0.d
	defb 0aah,0feh,038h,028h,07ch,054h,0feh,0aah	; b474  ..8(|T..
	defb 054h,03ah,054h,03ah,05eh,028h,056h,02ah	; b47c  T:T:^(V*
	defb 010h,010h,010h,010h,038h,028h,038h,028h	; b484  ....8(8(
	defb 054h,02ah,05ch,02ch,056h,030h,06eh,06ch	; b48c  T*\,V0nl
	defb 038h,028h,038h,028h,038h,028h,038h,028h	; b494  8(8(8(8(
	defb 0ffh,0ffh,0ffh,0aah,067h,09bh,055h,060h	; b49c  ....g.U`
	defb 03ch,07eh,0ffh,0aah,0e6h,087h,055h,018h	; b4a4  <~....U.
	defb 0ffh,0ffh,0ffh,0aah,07bh,0bah,055h,006h	; b4ac  ....{.U.
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0dbh,0aah,0dbh	; b4b4  ........
	defb 054h,03ah,054h,03ah,05eh,028h,0aah,02ah	; b4bc  T:T:^(.*
	defb 0ffh,0ffh,0ffh,0ffh,0fch,04fh,0a5h,0d7h	; b4c4  .....O..
	defb 0ffh,0ffh,0ffh,00eh,01fh,01fh,00eh,00eh	; b4cc  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,003h,0fch	; b4d4  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,01fh,0e2h,01ch	; b4dc  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0c0h,0f8h,00fh	; b4e4  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,00fh,0f8h	; b4ec  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0e0h,007h,078h	; b4f4  .......x
	defb 0e0h,0e0h,080h,080h,080h,080h,0ffh,03fh	; b4fc  .......?
	defb 0ffh,0ffh,081h,081h,0ffh,0ffh,0ffh,0d2h	; b504  ........
	defb 0e0h,0e0h,080h,080h,080h,080h,0ffh,03fh	; b50c  .......?
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0c0h,07fh,007h	; b514  ........
	defb 01bh,061h,006h,06ch,0b3h,09ch,0ffh,09dh	; b51c  .a.l....
	defb 0f8h,0ffh,0fch,0fdh,0fdh,0fch,0fch,0ffh	; b524  ........
	defb 07fh,03fh,00fh,001h,0fch,0eeh,0cdh,0f7h	; b52c  .?......
	defb 0ffh,0ffh,0ffh,0ffh,007h,09bh,0eeh,0f3h	; b534  ........
	defb 0ffh,0ffh,0ffh,0ffh,03fh,01fh,0e1h,0ffh	; b53c  ....?...
	defb 0ffh,0ffh,0ffh,0ffh,0bfh,02fh,011h,0f4h	; b544  ...../..
	defb 000h,000h,000h,010h,000h,000h,000h,000h	; b54c  ........
	defb 030h,060h,0c0h,0c0h,0c0h,0c0h,060h,030h	; b554  0`....`0
	defb 030h,070h,0c0h,0c0h,0e0h,0c0h,060h,030h	; b55c  0p....`0
	defb 030h,070h,0d0h,0d0h,0f0h,0d0h,060h,030h	; b564  0p....`0
	defb 030h,078h,0d8h,0d8h,0f8h,0d8h,060h,030h	; b56c  0x....`0
	defb 030h,078h,0d8h,0d8h,0fch,0d8h,060h,030h	; b574  0x....`0
	defb 038h,07ch,0dah,0dah,0feh,0dah,064h,038h	; b57c  8|....d8
	defb 03ch,07eh,0dbh,0dbh,0ffh,0dbh,066h,03ch	; b584  <~....f<

; ----------------------------------------------------------------------
; DATOS colores_fondo: Y sus colores
;   0xb58c..0xb9ec  (1120 bytes)
DATA_colores_fondo:
	defb 055h,055h,055h,055h,055h,055h,055h,055h	; b58c  UUUUUUUU
	defb 055h,055h,055h,055h,055h,055h,055h,053h	; b594  UUUUUUUS
	defb 055h,055h,055h,055h,055h,053h,053h,0c3h	; b59c  UUUUUSS.
	defb 055h,055h,053h,053h,0c3h,0c3h,0c3h,0c3h	; b5a4  UUSS....
	defb 053h,053h,0c3h,0c3h,0c3h,0c3h,0c3h,0c3h	; b5ac  SS......
	defb 0c3h,0c3h,0c3h,0c3h,0c3h,0c3h,0c3h,0c3h	; b5b4  ........
	defb 053h,053h,0c3h,0c3h,0c3h,0c3h,0c3h,0c3h	; b5bc  SS......
	defb 055h,055h,053h,053h,0c3h,0c3h,0c3h,0c3h	; b5c4  UUSS....
	defb 055h,055h,055h,055h,053h,0c3h,0c3h,0c3h	; b5cc  UUUUS...
	defb 055h,055h,055h,055h,0c5h,0c3h,0c3h,0c3h	; b5d4  UUUU....
	defb 055h,055h,055h,055h,055h,0c5h,0c5h,0c3h	; b5dc  UUUUU...
	defb 055h,055h,055h,0f5h,0f5h,075h,0e5h,0f5h	; b5e4  UUU..u..
	defb 0f5h,0f5h,0f5h,0f5h,0f5h,0f5h,0ffh,0f7h	; b5ec  ........
	defb 0ffh,077h,075h,0f7h,0f7h,0f7h,0f7h,0f7h	; b5f4  .wu.....
	defb 0ffh,077h,075h,0f7h,0f7h,0f7h,0f7h,0f7h	; b5fc  .wu.....
	defb 055h,055h,055h,055h,055h,0c5h,0c5h,0c3h	; b604  UUUUU...
	defb 055h,055h,055h,055h,055h,055h,055h,032h	; b60c  UUUUUUU2
	defb 055h,055h,055h,055h,055h,055h,055h,044h	; b614  UUUUUUUD
	defb 055h,055h,055h,053h,053h,063h,063h,044h	; b61c  UUUSSccD
	defb 055h,055h,055h,052h,052h,052h,062h,044h	; b624  UUURRRbD
	defb 055h,055h,055h,055h,055h,053h,053h,032h	; b62c  UUUUUSS2
	defb 055h,055h,053h,053h,032h,032h,032h,032h	; b634  UUSS2222
	defb 053h,053h,032h,032h,032h,032h,032h,032h	; b63c  SS222222
	defb 032h,032h,032h,032h,032h,032h,032h,032h	; b644  22222222
	defb 0c5h,0c3h,0c3h,0c3h,0c3h,0c3h,0c3h,0c3h	; b64c  ........
	defb 055h,055h,0c5h,0c3h,0c3h,0c3h,0c3h,0c3h	; b654  UU......
	defb 055h,055h,055h,055h,053h,053h,0c3h,044h	; b65c  UUUUSS.D
	defb 055h,055h,055h,053h,053h,0c3h,0c6h,044h	; b664  UUUSS..D
	defb 055h,053h,053h,053h,053h,065h,066h,044h	; b66c  USSSSefD
	defb 055h,055h,053h,053h,053h,063h,086h,044h	; b674  UUSSSc.D
	defb 055h,053h,053h,053h,053h,053h,062h,044h	; b67c  USSSSSbD
	defb 055h,055h,055h,055h,055h,055h,055h,053h	; b684  UUUUUUUS
	defb 055h,0a5h,0a5h,0a5h,0a5h,0a5h,0a5h,0a5h	; b68c  U.......
	defb 0a6h,0a6h,0a6h,0a6h,0a6h,0a6h,0a6h,0a6h	; b694  ........
	defb 0a6h,0a6h,0a6h,0a6h,0a6h,0a6h,0a6h,0a6h	; b69c  ........
	defb 055h,065h,065h,065h,065h,065h,065h,065h	; b6a4  Ueeeeeee
	defb 0a5h,0a5h,0a5h,0a5h,0a5h,0a5h,0a5h,0a5h	; b6ac  ........
	defb 0a6h,0a6h,0a6h,0a6h,0a6h,0a6h,0a6h,0a6h	; b6b4  ........
	defb 0a6h,0a6h,0a6h,0a6h,0a6h,0a6h,0a6h,0a6h	; b6bc  ........
	defb 065h,065h,065h,065h,065h,065h,065h,065h	; b6c4  eeeeeeee
	defb 055h,055h,055h,055h,055h,0a5h,0a5h,0a6h	; b6cc  UUUUU...
	defb 0a5h,0a5h,0a5h,0a5h,0a5h,0a6h,0a6h,0a6h	; b6d4  ........
	defb 0a5h,0a5h,0a5h,0a5h,0a6h,0a6h,0a6h,0a6h	; b6dc  ........
	defb 055h,055h,055h,055h,055h,0a5h,0a5h,0a6h	; b6e4  UUUUU...
	defb 055h,055h,055h,055h,055h,0a5h,0a5h,0a6h	; b6ec  UUUUU...
	defb 0a5h,0a5h,0a5h,0a5h,0a5h,0a5h,0a6h,0a6h	; b6f4  ........
	defb 0a6h,0a6h,0a6h,0a6h,0a6h,0aah,0aah,0a6h	; b6fc  ........
	defb 0a6h,0a6h,0a6h,0a6h,0a6h,0aah,0aah,0aah	; b704  ........
	defb 0a5h,0a5h,0a5h,0a5h,0a6h,0a6h,0a6h,0a6h	; b70c  ........
	defb 065h,065h,065h,065h,065h,065h,065h,065h	; b714  eeeeeeee
	defb 0a6h,0a6h,0a6h,0a6h,0a6h,0a6h,0a6h,0a6h	; b71c  ........
	defb 0a6h,0a6h,0a6h,0a6h,0a6h,0a6h,0a6h,0a6h	; b724  ........
	defb 065h,065h,065h,065h,065h,0a6h,0a6h,0a6h	; b72c  eeeee...
	defb 0a5h,0a5h,0a6h,0a6h,0a6h,0a6h,0a6h,0a6h	; b734  ........
	defb 0a6h,0a6h,0a6h,0a6h,0a6h,0a6h,0a6h,0a6h	; b73c  ........
	defb 0a6h,0a6h,0a6h,0a6h,0a6h,0a6h,0a6h,0a6h	; b744  ........
	defb 065h,065h,065h,065h,065h,065h,065h,065h	; b74c  eeeeeeee
	defb 0a5h,0a5h,0a5h,0a5h,0a6h,0a6h,0a6h,0a6h	; b754  ........
	defb 0a6h,0a6h,0a6h,0a6h,0a6h,0a6h,0a6h,0a6h	; b75c  ........
	defb 055h,055h,055h,055h,0a5h,0a5h,0a5h,0a5h	; b764  UUUU....
	defb 055h,055h,055h,055h,055h,0a5h,0a5h,0a6h	; b76c  UUUUU...
	defb 055h,055h,055h,055h,055h,0a5h,0a5h,0a6h	; b774  UUUUU...
	defb 065h,065h,065h,065h,065h,065h,0a6h,0aah	; b77c  eeeeee..
	defb 0aah,0aah,0aah,0a6h,0a6h,0aah,0aah,0a6h	; b784  ........
	defb 0a6h,0a6h,0a6h,0a6h,0a6h,0aah,0aah,0a6h	; b78c  ........
	defb 0a6h,0a6h,0aah,0a6h,0a6h,0aah,0aah,0a6h	; b794  ........
	defb 0a6h,0a6h,0a6h,0a6h,0a6h,0aah,0aah,0aah	; b79c  ........
	defb 0a6h,0a6h,0a6h,0a6h,0a6h,0a6h,0a6h,0a6h	; b7a4  ........
	defb 0a6h,0a6h,0a6h,0a6h,0a6h,0a6h,0a6h,0aah	; b7ac  ........
	defb 065h,065h,065h,066h,066h,0a6h,0a6h,0a6h	; b7b4  eeeff...
	defb 0a6h,0a6h,0a6h,0a6h,0a6h,0aah,0aah,0a6h	; b7bc  ........
	defb 0a6h,0a6h,0a6h,0a6h,0a6h,0aah,0aah,0aah	; b7c4  ........
	defb 0a5h,0a5h,0a5h,0a5h,0a6h,0a6h,0a6h,0a6h	; b7cc  ........
	defb 055h,055h,055h,055h,055h,0a5h,0a5h,0a6h	; b7d4  UUUUU...
	defb 065h,065h,065h,065h,065h,065h,065h,065h	; b7dc  eeeeeeee
	defb 0a6h,0a6h,0a6h,0a6h,0a6h,0a6h,0aah,0a6h	; b7e4  ........
	defb 055h,055h,0a5h,0a5h,0a5h,0a5h,0a5h,0a5h	; b7ec  UU......
	defb 055h,055h,055h,055h,0a5h,0a5h,0a5h,0a5h	; b7f4  UUUU....
	defb 055h,055h,055h,0a6h,0a6h,0a6h,0a6h,0a6h	; b7fc  UUU.....
	defb 0a5h,0a5h,0a5h,0a5h,0a5h,0a5h,0a6h,0a6h	; b804  ........
	defb 0a6h,0a6h,0a6h,0a6h,0a6h,0a6h,0aah,0a6h	; b80c  ........
	defb 0a5h,0a5h,0a6h,0a6h,0a6h,0a6h,0a6h,0a6h	; b814  ........
	defb 065h,065h,065h,065h,0a6h,0a6h,0a6h,0aah	; b81c  eeee....
	defb 0a6h,0aah,0a6h,0a6h,0a6h,0aah,0aah,0aah	; b824  ........
	defb 0a6h,0a6h,0a6h,0a6h,0a6h,0aah,0aah,0aah	; b82c  ........
	defb 0a5h,0a5h,0a5h,0a6h,0a6h,0a6h,0a6h,0a6h	; b834  ........
	defb 0a6h,0a6h,0a6h,0a6h,0a6h,0aah,0aah,0a6h	; b83c  ........
	defb 0a6h,0aah,0aah,0a6h,0a6h,0aah,0aah,0aah	; b844  ........
	defb 0a6h,0a6h,0a6h,0a6h,0a6h,0a6h,0aah,0aah	; b84c  ........
	defb 0a6h,0aah,0a6h,0a6h,0a6h,0a6h,0a6h,0a6h	; b854  ........
	defb 055h,055h,055h,055h,055h,0a5h,0a5h,0a5h	; b85c  UUUUU...
	defb 055h,055h,055h,0a5h,0a5h,0a5h,0a5h,0a5h	; b864  UUU.....
	defb 0a5h,0a5h,0a5h,0a5h,0a5h,0a5h,0a5h,0a6h	; b86c  ........
	defb 0a6h,0a6h,0a6h,0a6h,0a6h,0a6h,0a6h,0a6h	; b874  ........
	defb 0a6h,0a6h,0a6h,0a6h,0a6h,0a6h,0a6h,0a6h	; b87c  ........
	defb 0a5h,0a5h,0a5h,0a5h,0a6h,0a6h,0a6h,0a6h	; b884  ........
	defb 055h,055h,0a5h,0a5h,0a5h,0a5h,0a5h,0a6h	; b88c  UU......
	defb 011h,011h,011h,011h,011h,011h,011h,011h	; b894  ........
	defb 011h,011h,011h,011h,011h,011h,011h,091h	; b89c  ........
	defb 091h,091h,011h,091h,091h,0e1h,0e1h,0e1h	; b8a4  ........
	defb 0a4h,0a4h,0a4h,0a4h,0a4h,0a4h,0a4h,0a4h	; b8ac  ........
	defb 011h,011h,011h,011h,091h,044h,0b4h,0b4h	; b8b4  .....D..
	defb 011h,011h,011h,011h,011h,011h,0f1h,011h	; b8bc  ........
	defb 0a4h,0a4h,0a4h,0a4h,0a4h,0a4h,0f4h,0a4h	; b8c4  ........
	defb 0a4h,0a4h,0a4h,0a4h,0a4h,0a4h,0f4h,0a4h	; b8cc  ........
	defb 0ebh,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h	; b8d4  ........
	defb 0b5h,0b5h,0a5h,0b5h,0b5h,0a5h,0a5h,0b5h	; b8dc  ........
	defb 091h,0f1h,0f1h,0e1h,0e1h,0e1h,0e1h,0e1h	; b8e4  ........
	defb 0a5h,0a5h,0b5h,0b5h,0a5h,0b5h,0b5h,0b5h	; b8ec  ........
	defb 0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h	; b8f4  ........
	defb 011h,011h,011h,0b8h,0e8h,0f9h,0b8h,0e1h	; b8fc  ........
	defb 051h,051h,055h,0b8h,0f9h,0f9h,0b8h,0e1h	; b904  QQU.....
	defb 011h,011h,011h,0b8h,0e9h,0f9h,0b8h,0e1h	; b90c  ........
	defb 011h,011h,011h,011h,011h,0e1h,0fbh,0e1h	; b914  ........
	defb 0a5h,0b5h,0a5h,0a5h,0b5h,0a5h,0f5h,0b5h	; b91c  ........
	defb 055h,055h,055h,055h,0c5h,0c3h,0c3h,0c3h	; b924  UUUU....
	defb 055h,055h,055h,075h,0f5h,075h,0e5h,075h	; b92c  UUUu.u.u
	defb 055h,055h,055h,055h,055h,055h,0c5h,0c3h	; b934  UUUUUU..
	defb 055h,055h,055h,055h,055h,0c5h,0c3h,0c3h	; b93c  UUUUU...
	defb 055h,055h,055h,055h,055h,0c5h,0c5h,0c3h	; b944  UUUUU...
	defb 055h,055h,055h,055h,055h,055h,0c5h,0c3h	; b94c  UUUUUU..
	defb 055h,055h,055h,055h,055h,053h,0c3h,0c3h	; b954  UUUUUS..
	defb 0f5h,0f5h,0f5h,0f5h,0f5h,0f3h,0ffh,0e1h	; b95c  ........
	defb 0ffh,0eeh,0e5h,0e7h,0eeh,0eeh,0eeh,0ech	; b964  ........
	defb 0f3h,0f2h,0f3h,0f2h,0f2h,0fch,0ffh,0e1h	; b96c  ........
	defb 055h,055h,055h,055h,055h,0c5h,0c3h,0c3h	; b974  UUUUU...
	defb 0c3h,0c3h,0c3h,0c3h,0c3h,0c3h,0cch,0c1h	; b97c  ........
	defb 0c5h,0cch,0c2h,032h,0c2h,032h,0c3h,0cch	; b984  ...2.2..
	defb 053h,053h,052h,052h,0c2h,0c2h,0c3h,0c3h	; b98c  SSRR....
	defb 055h,055h,055h,055h,052h,032h,032h,0c3h	; b994  UUUUR22.
	defb 055h,055h,055h,055h,053h,052h,0c2h,0cch	; b99c  UUUUSR..
	defb 055h,055h,055h,055h,052h,052h,052h,0c2h	; b9a4  UUUURRR.
	defb 0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h	; b9ac  ........
	defb 0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h	; b9b4  ........
	defb 0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h	; b9bc  ........
	defb 0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h	; b9c4  ........
	defb 0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h	; b9cc  ........
	defb 0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h	; b9d4  ........
	defb 0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h	; b9dc  ........
	defb 0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h	; b9e4  ........

; ----------------------------------------------------------------------
; DATOS fondo_1: Horizonte de la etapa 1: tres filas de 64 caracteres
;   0xb9ec..0xbaac  (192 bytes)
DATA_fondo_1:
	defb 000h,000h,000h,000h,000h,000h,001h,000h,000h,000h,000h,001h,001h,000h,000h,000h	; b9ec  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b9fc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ba0c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ba1c  ................
	defb 000h,000h,000h,002h,003h,004h,005h,006h,007h,003h,004h,005h,005h,006h,007h,008h	; ba2c  ................
	defb 009h,00ah,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ba3c  ................
	defb 000h,000h,000h,000h,000h,000h,00bh,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ba4c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,001h,002h,003h,004h,007h,00fh,000h,000h,000h	; ba5c  ................
	defb 002h,003h,004h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h	; ba6c  ................
	defb 005h,005h,006h,007h,009h,003h,004h,005h,006h,007h,008h,00ah,000h,000h,000h,000h	; ba7c  ................
	defb 00ch,00ch,00ch,00ch,00dh,00eh,00eh,00eh,00eh,00eh,00eh,00eh,00dh,00ch,00ch,00ch	; ba8c  ................
	defb 00ch,00ch,00ch,00ch,00ch,003h,004h,005h,005h,005h,005h,005h,005h,006h,00ah,000h	; ba9c  ................

; ----------------------------------------------------------------------
; DATOS fondo_2: Horizonte de la etapa 2: tres filas de 64 caracteres
;   0xbaac..0xbb6c  (192 bytes)
DATA_fondo_2:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; baac  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; babc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,000h,000h,000h,000h,001h	; bacc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; badc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,010h,000h,000h,000h,000h	; baec  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bafc  ................
	defb 000h,000h,000h,000h,000h,001h,002h,003h,004h,005h,005h,006h,007h,003h,004h,005h	; bb0c  ................
	defb 006h,007h,008h,009h,00fh,000h,000h,000h,000h,000h,01fh,000h,000h,000h,000h,000h	; bb1c  ................
	defb 011h,011h,011h,012h,013h,011h,011h,011h,014h,015h,016h,017h,018h,019h,009h,00ah	; bb2c  ................
	defb 011h,011h,01ah,011h,011h,011h,01bh,011h,011h,01ch,01dh,011h,011h,01eh,011h,011h	; bb3c  ................
	defb 011h,011h,002h,003h,004h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h	; bb4c  ................
	defb 005h,005h,005h,005h,005h,006h,007h,009h,003h,004h,005h,006h,007h,008h,00ah,011h	; bb5c  ................

; ----------------------------------------------------------------------
; DATOS fondo_3: Horizonte de la etapa 3: tres filas de 64 caracteres
;   0xbb6c..0xbc2c  (192 bytes)
DATA_fondo_3:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,020h,021h,022h,023h	; bb6c  ............ !"#
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bb7c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bb8c  ................
	defb 000h,000h,000h,000h,000h,020h,021h,022h,023h,000h,000h,000h,000h,000h,000h,000h	; bb9c  ..... !"#.......
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,024h,025h,026h,027h	; bbac  ............$%&'
	defb 000h,000h,031h,032h,033h,034h,035h,036h,037h,038h,039h,03ah,03bh,000h,000h,000h	; bbbc  ..123456789:;...
	defb 000h,000h,000h,020h,021h,022h,023h,04ah,04bh,04ch,04dh,04eh,04fh,050h,051h,023h	; bbcc  ... !"#JKLMNOPQ#
	defb 000h,000h,000h,000h,000h,024h,025h,026h,027h,000h,000h,05ah,036h,037h,05bh,000h	; bbdc  .....$%&'..Z67[.
	defb 000h,000h,028h,029h,02ah,02bh,000h,000h,000h,000h,000h,02ch,02dh,02eh,02fh,030h	; bbec  ..()*+.....,-./0
	defb 03ch,03dh,03eh,03fh,040h,041h,042h,043h,044h,045h,046h,047h,048h,049h,000h,000h	; bbfc  <=>?@ABCDEFGHI..
	defb 000h,000h,02ch,02dh,02eh,02fh,030h,052h,053h,054h,055h,056h,057h,058h,059h,030h	; bc0c  ..,-./0RSTUVWXY0
	defb 03ch,03dh,000h,000h,02ch,02dh,02eh,02fh,030h,049h,000h,05ch,05dh,05eh,05fh,060h	; bc1c  <=..,-./0I.\]^_`

; ----------------------------------------------------------------------
; DATOS fondo_4: Horizonte de la etapa 4: tres filas de 64 caracteres
;   0xbc2c..0xbcec  (192 bytes)
DATA_fondo_4:
	defb 061h,061h,061h,062h,062h,063h,063h,063h,061h,061h,061h,061h,061h,061h,061h,061h	; bc2c  aaabbcccaaaaaaaa
	defb 061h,062h,061h,06ah,061h,06bh,061h,061h,061h,063h,061h,065h,062h,062h,062h,061h	; bc3c  abajakaaacaebbba
	defb 061h,061h,064h,064h,06eh,065h,06ah,06ah,061h,061h,06dh,06bh,061h,061h,062h,06ah	; bc4c  aaddnejjaamkaabj
	defb 061h,062h,061h,061h,061h,062h,062h,062h,061h,06bh,062h,065h,062h,061h,061h,061h	; bc5c  abaaabbbakbebaaa
	defb 061h,061h,061h,064h,064h,064h,064h,064h,061h,061h,063h,062h,062h,062h,065h,062h	; bc6c  aaadddddaacbbbeb
	defb 061h,064h,061h,06ch,065h,06dh,06eh,06fh,070h,06ch,06ch,064h,064h,064h,064h,061h	; bc7c  adalemnoplldddda
	defb 061h,061h,06ch,06ch,06ch,06ch,06ch,06ch,06eh,065h,06ch,064h,061h,061h,064h,06ch	; bc8c  aallllllneldaadl
	defb 065h,064h,06eh,06fh,070h,06ch,06ch,06ch,06eh,069h,064h,064h,064h,065h,061h,061h	; bc9c  ednoplllnidddeaa
	defb 066h,066h,066h,067h,068h,067h,067h,067h,069h,067h,067h,067h,067h,067h,067h,067h	; bcac  fffghgggiggggggg
	defb 071h,067h,072h,072h,072h,069h,072h,072h,072h,072h,072h,067h,072h,072h,072h,066h	; bcbc  qgrrrirrrrrgrrrf
	defb 061h,061h,072h,072h,072h,072h,072h,072h,072h,072h,072h,072h,072h,071h,072h,072h	; bccc  aarrrrrrrrrrrqrr
	defb 067h,067h,072h,072h,072h,072h,072h,072h,067h,067h,072h,072h,072h,067h,066h,066h	; bcdc  ggrrrrrrggrrrgff

; ----------------------------------------------------------------------
; DATOS fondo_5: Horizonte de la etapa 5: tres filas de 64 caracteres
;   0xbcec..0xbdac  (192 bytes)
DATA_fondo_5:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,000h,000h,000h,000h,001h	; bcec  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bcfc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bd0c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bd1c  ................
	defb 000h,000h,000h,000h,000h,001h,002h,003h,004h,005h,005h,006h,007h,003h,004h,005h	; bd2c  ................
	defb 006h,007h,073h,009h,00ah,000h,000h,000h,000h,000h,001h,000h,000h,000h,000h,000h	; bd3c  ..s.............
	defb 000h,000h,000h,000h,000h,000h,074h,000h,000h,000h,000h,075h,076h,077h,078h,079h	; bd4c  ......t....uvwxy
	defb 07dh,002h,003h,004h,005h,005h,006h,007h,008h,009h,00ah,000h,000h,000h,000h,000h	; bd5c  }...............
	defb 000h,000h,002h,003h,004h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h	; bd6c  ................
	defb 005h,005h,005h,005h,005h,006h,007h,009h,003h,004h,005h,006h,007h,008h,00ah,000h	; bd7c  ................
	defb 07ah,07ah,07ah,07ah,07bh,07bh,07bh,07bh,07bh,07bh,07bh,07bh,07ch,07ch,07ch,07ch	; bd8c  zzzz{{{{{{{{||||
	defb 07ch,07ch,07ch,07ch,07eh,07eh,07eh,07eh,07eh,07eh,07eh,07fh,080h,081h,082h,083h	; bd9c  ||||~~~~~~~.....

; ----------------------------------------------------------------------
; DATOS relleno: FF hasta el final
;   0xbdac..0xc000  (596 bytes)
DATA_relleno:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bdac  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bdbc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bdcc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bddc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bdec  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bdfc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be0c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be1c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be2c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be3c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be4c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be5c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be6c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be7c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be8c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be9c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; beac  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bebc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; becc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bedc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; beec  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; befc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf0c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf1c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf2c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf3c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf4c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf5c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf6c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf7c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf8c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf9c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bfac  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bfbc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bfcc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bfdc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bfec  ................
	defb 0ffh,0ffh,0ffh,0ffh	; bffc
