;TNX Hardware Test ROM
;(C) SNESNESCUBE64

;Constants
work_ram_size equ $0400
work_ram_bank_count equ $03
work_ram_start_addr equ $8000
default_stack_pointer equ $8400
number_of_menu_options equ $06

video_ram_start_addr equ $A000
video_ram_size equ $0400
color_ram_start_addr equ $A400
color_ram_size equ $0400
background_ram_start_addr equ $C000
background_ram_size equ $1000
sprite_ram_start_addr equ $8C04
sprite_ram_size equ $0400

rom0_checksum_addr equ $0FC7
version_end_addr equ $0FFF
build_date_end_addr equ $0FF8

;Failure Masks
ram_0l_fail_mask equ $01
ram_0h_fail_mask equ $02
ram_0_fail_mask equ $0001
ram_1l_fail_mask equ $04
ram_1h_fail_mask equ $08
ram_1_fail_mask equ $0004
ram_2l_fail_mask equ $10
ram_2h_fail_mask equ $20
ram_2_fail_mask equ $0010

ram_bank_fail_mask equ $04
nmi_pass_mask equ $08
dma_fail_mask equ $10

sprite_test_mask equ $80

;Controls
in0_addr equ $7C00 ;p1 controls
in1_addr equ $7C80 ;p2 controls
in2_addr equ $7D00

;Variables
last_controls equ work_ram_start_addr
menu_selected_opt equ last_controls + $01
menu_last_opt equ menu_selected_opt + $01
sprite_last_controls equ menu_last_opt + $01
dipsw_1 equ sprite_last_controls + $01
dipsw_2 equ dipsw_1 + $01
inverted_screen_status equ dipsw_2 + $01

entire_background_layer_addr equ $8C03

;String Print Addresses
tkg_header_address equ $74E1
build_date_addr equ $74E2


;Strings - string followed by print addr if applicable
;String format - # of printable characters, text color, letters[n]
string_test_su_header:      DB $12, $06, $1D, $17, $21, $FF, $1C, $1D, $0A, $1B, $1D, $58, $1E, $19, $FF, $1D, $0E, $1C, $1D, $1C
string_test_rt_header:      DB $12, $06, $1D, $17, $21, $FF, $1B, $1E, $17, $58, $1D, $12, $16, $0E, $FF, $1D, $0E, $1C, $1D, $1C
string_test_header_addr equ $A067
string_any_button:          DB $1C, $08, $19, $1B, $0E, $1C, $1C, $FF, $0A, $17, $22, $FF, $0B, $1E, $1D, $1D, $18, $17, $FF, $1D, $18, $FF, $0C, $18, $17, $1D, $12, $17, $1E, $0E
string_any_button_addr equ $A362
string_rom:                 DB $05, $00, $1B, $18, $16, $FF, $02
string_rom_0_print_addr equ $A131
string_ok:                  DB $02, $0E, $18, $14
string_nok:                 DB $03, $01, $17, $18, $14
string_rom_test:            DB $08, $00, $1B, $18, $16, $FF, $1D, $0E, $1C, $1D
string_line:                DB $0D, $00, $66, $66, $66, $66, $66, $66, $66, $66, $66, $66, $66, $66, $66
string_rom_header_print_addr equ $A0F1
string_controls_test:       DB $0D, $00, $0C, $18, $17, $1D, $1B, $18, $15, $1C, $FF, $1D, $0E, $1C, $1D
string_controls_test_print_addr equ $A0A1
string_on:                  DB $03, $0E, $18, $17, $FF
string_off:                 DB $03, $01, $18, $0F, $0F
string_select_test:         DB $0D, $00, $1C, $0E, $15, $0E, $0C, $1D, $FF, $0A, $FF, $1D, $0E, $1C, $1D
string_dip_sw_test:         DB $0B, $00, $0D, $12, $19, $FF, $1C, $20, $FF, $1D, $0E, $1C, $1D
string_dip_sw_value_header: DB $0D, $00, $0A, $0B, $0C, $0D, $FF, $12, $13, $14, $15, $16, $17, $18, $19
string_dip_sw_test_addr equ $A221

string_text_test:           DB $09, $00, $1D, $0E, $21, $1D, $FF, $1D, $0E, $1C, $1D
string_background_test:     DB $0F, $00, $0B, $0A, $0C, $14, $10, $1B, $18, $1E, $17, $0D, $FF, $1D, $0E, $1C, $1D
string_sprite_test:         DB $0B, $00, $1C, $19, $1B, $12, $1D, $0E, $FF, $1D, $0E, $1C, $1D
string_invert_screen:       DB $0D, $00, $12, $17, $1F, $0E, $1B, $1D, $FF, $1C, $0C, $1B, $0E, $0E, $17
string_reset:               DB $05, $00, $1B, $0E, $1C, $0E, $1D
string_cursor:              DB $01, $02, $A9

string_p1_print_addr equ $A0E1
string_p1_labels_print_addr equ $A0E4
string_p1_cont_stat_print_addr equ $A0EA
string_p2_print_addr equ string_p1_print_addr + $10
string_p2_labels_print_addr equ string_p1_labels_print_addr + $10
string_p2_cont_stat_print_addr equ string_p1_cont_stat_print_addr + $10
string_select_test_print_addr equ $A201
string_text_menu_addr equ string_select_test_print_addr + $42


string_text_test_addr equ $A06C

string_1p_2p_start_return:  DB $15, $02, $19, $1B, $0E, $1C, $1C, $FF, $01, $19, $FF, $0A, $17, $0D, $FF, $02, $19, $FF, $1C, $1D, $0A, $1B, $1D
string_1p_2p_start_return2: DB $09, $02, $1D, $18, $FF, $1B, $0E, $1D, $1E, $1B, $17
string_1p_2p_start_return_addr equ $A346


string_p1:                  DB $02, $00, $19, $01
string_p2:                  DB $02, $00, $19, $02
string_up:                  DB $02, $00, $1E, $19
string_down:                DB $04, $00, $0D, $18, $20, $17
string_right:               DB $05, $00, $1B, $12, $10, $11, $1D
string_left:                DB $04, $00, $15, $0E, $0F, $1D
string_fire:                DB $04, $00, $0F, $12, $1B, $0E
string_speed:               DB $05, $00, $1C, $19, $0E, $0E, $0D
string_start:               DB $05, $00, $1C, $1D, $0A, $1B, $1D
string_coin:                DB $04, $00, $0C, $18, $12, $17
string_service:             DB $07, $00, $1C, $0E, $1B, $1F, $12, $0C, $0E

string_ram_test:            DB $08, $00, $1B, $0A, $16, $FF, $1D, $0E, $1C, $1D
string_ram:                 DB $05, $00, $1B, $0A, $16, $FF, $01
string_ram_0_print_addr equ $A121
string_ram_header_print_addr equ $A0E1

string_sound_test:          DB $0a, $00, $1C, $18, $1E, $17, $0D, $FF, $1D, $0E, $1C, $1D
string_sound_test_print_addr equ $A261
string_channel:             DB $07, $00, $0C, $11, $0A, $17, $17, $0E, $15
channel_location_print_addr equ $A2AC

align $0FC0
;                        2A     2B     2C     2D     2E     2F     2G     Pad
rom_known_checksums: DW $FFFF, $6B43, $9658, $6587, $DC0B, $F1C2, $5E5F, $0000
;Note: For TPP1 converted boards, pad will have to be moved as it uses a 2H.
DB "TNX TEST 2A     SNESNESCUBE64   31DEC2026  V0.09"

ds $1000 - $
