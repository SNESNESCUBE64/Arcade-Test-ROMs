; Space Encounters Encoders Test ROM
; SNESNESCUBE64

;Variable Address Locations

;Constants

ram_start equ $4000
vram_start equ $4200
ram_size equ $4000
work_ram_size equ $0200
vram_size equ ram_size - work_ram_size
;Locations
space_fever_print_addr equ vram_start

align $0280
;Sentences
string_space_fever: DB $14, $17, $15, $0A, $0C, $0E, $1D, $0F, $0E, $1A, $0E, $16, $1D, $18, $0E, $17, $18, $1D, $16, $14, $1D

; Font bytes
char_0: DB $00, $1C, $22, $32, $2A, $26, $22, $1C
char_1: DB $00, $08, $0C, $08, $08, $08, $08, $1C
char_2: DB $00, $1C, $22, $20, $10, $08, $04, $3E
char_3: DB $00, $1C, $22, $20, $18, $20, $22, $1C
char_4: DB $00, $10, $18, $14, $12, $3E, $10, $10
char_5: DB $00, $3E, $02, $1E, $20, $20, $22, $1C
char_6: DB $00, $18, $04, $02, $1E, $22, $22, $1C
char_7: DB $00, $3E, $20, $10, $08, $04, $04, $04
char_8: DB $00, $1C, $22, $22, $1C, $22, $22, $1C
char_9: DB $00, $1C, $22, $22, $3C, $20, $10, $0C
char_a: DB $00, $1C, $22, $22, $22, $3E, $22, $22
char_b: DB $00, $1E, $22, $22, $1E, $22, $22, $1E
char_c: DB $00, $1C, $22, $02, $02, $02, $22, $1C
char_d: DB $00, $0E, $12, $22, $22, $22, $12, $0E
char_e: DB $00, $3E, $02, $02, $1E, $02, $02, $3E
char_f: DB $00, $3E, $02, $02, $1E, $02, $02, $02
char_h: DB $00, $22, $22, $22, $3E, $22, $22, $22
char_i: DB $00, $1C, $08, $08, $08, $08, $08, $1C
char_l: DB $00, $02, $02, $02, $02, $02, $02, $3E
char_n: DB $00, $22, $22, $26, $2A, $32, $22, $22
char_o: DB $00, $1C, $22, $22, $22, $22, $22, $1C
char_p: DB $00, $1E, $22, $22, $1E, $02, $02, $02
char_r: DB $00, $1E, $22, $22, $1E, $0A, $12, $22
char_s: DB $00, $3C, $02, $02, $1C, $20, $20, $1E
char_t: DB $00, $3E, $08, $08, $08, $08, $08, $08
char_u: DB $00, $22, $22, $22, $22, $22, $22, $1C
char_v: DB $00, $22, $22, $22, $22, $22, $14, $08
char_z: DB $00, $3E, $20, $10, $08, $04, $02, $3E
char_colon: DB $00, $00, $02, $00, $00, $02, $00, $00
char_space: DB $00, $00, $00, $00, $00, $00, $00, $00

; Footer
align $03C0
DB "CHKSUM:", $FF, $FF, " PAD:", $00, $00
DB "TSF TEST F1     SNESNESCUBE64   27NOV2026  V0.01"

ds $400 - $
