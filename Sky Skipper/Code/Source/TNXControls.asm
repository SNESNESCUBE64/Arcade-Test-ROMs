;TNX Hardware Test ROM
;(C) SNESNESCUBE64

controls_wait_for_any_button:
    in $00
    and a
    ret nz
    in $01
    and a
    ret nz
    in $02
    and a
    ret nz
    jr controls_wait_for_any_button

controls_wait_for_select_release:
    in $00
    and $10
    jr nz, controls_wait_for_select_release
    ret

update_controls_screen:
    ;Get the P1 Controls
    in $00
    ld b, a
    rra
    rra
    and $20
    or b
    ld b, a
    in $02
    rla
    rla
    rla
    rla
    and $40
    or b
    
    ;print p1 statuses
    ld b, $07
    ld de, string_p1_cont_stat_print_addr
    ld ix, string_p1_cont_stat_print_addr
    call print_cont_stat_loop

    ;Get the P2 Controls
    in $01
    ld b, a
    rra
    rra
    and $20
    or b
    ld b, a
    in $02
    rla
    rla
    rla
    and $40
    or b
    
    ;print p1 statuses
    ld b, $07
    ld de, string_p2_cont_stat_print_addr
    ld ix, string_p2_cont_stat_print_addr
    call print_cont_stat_loop

    ret


print_cont_stat_loop:
    ld hl, string_on
    rra
    jr c, print_p1_cont
    ld hl, string_off
print_p1_cont:
    rst $20
    ld de, $0020
    add ix, de
    push ix
    pop de
    dec b
    jr nz, print_cont_stat_loop

    ret

print_controls_headers:
    ld iy, print_controls_headers2
    jp load_controls_strings
print_controls_headers2:
    ld de, string_p1_print_addr
    ld ix, string_p1_print_addr
    ld a, $07   
p1_print_loop:
    ld hl, string_p1
    rst $20
    ld de, $0020
    add ix, de
    push ix
    pop de
    dec a
    jr nz, p1_print_loop
    
    ld a, $07
    ld de, string_p1_labels_print_addr
    ld ix, string_p1_labels_print_addr
p1_labels_print:
    pop hl
    rst $20
    ld de, $0020
    add ix, de
    push ix
    pop de
    dec a
    jr nz, p1_labels_print

    ld de, string_p2_print_addr
    ld ix, string_p2_print_addr
    ld b, $07   
p2_print_loop:
    ld hl, string_p2
    rst $20
    ld de, $0020
    add ix, de
    push ix
    pop de
    dec b
    jr nz, p2_print_loop

    ld b, $07
    ld de, string_p2_labels_print_addr
    ld ix, string_p2_labels_print_addr
p2_labels_print:
    pop hl
    rst $20
    ld de, $0020
    add ix, de
    push ix
    pop de
    dec b
    jr nz, p2_labels_print
    
    ret

load_controls_strings:
    ld a, $02
load_controls_strings_loop:
    ld de, string_start
    push de
    ld de, string_speed
    push de
    ld de, string_fire
    push de
    ld de, string_down
    push de
    ld de, string_up
    push de
    ld de, string_left
    push de
    ld de, string_right
    push de
    dec a
    jr nz, load_controls_strings_loop
    jp (iy)

controls_test_screen:
;Clear screen
    call clear_screen
;print header
    ld hl, string_controls_test
    ld de, string_controls_test_print_addr
    rst $20
    ld hl, string_line
    ld de, string_controls_test_print_addr + $20
    rst $20
;print footer
    ld hl, string_1p_2p_start_return
    ld de, string_1p_2p_start_return_addr
    rst $20

    call print_controls_headers

controls_test_screen_loop:
    call update_controls_screen
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    call read_dip_switches
    ; check 1p+2p 
    in $02
    cp $0C
    jp nz, controls_test_screen_loop:

    jp runtime_init