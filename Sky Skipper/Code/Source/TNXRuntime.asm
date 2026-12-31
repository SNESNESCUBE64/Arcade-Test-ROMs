;TNX Hardware Test ROM
;(C) SNESNESCUBE64

runtime_init:
    ld sp, default_stack_pointer
    call clear_screen
    ;print_menu
    ld hl, string_test_rt_header
    ld de, string_test_header_addr
    rst $20
    ld hl, string_controls_test
    ld de, string_controls_test_print_addr
    rst $20
    ld hl, string_line
    ld de, string_controls_test_print_addr + $20
    rst $20
    ld hl, string_select_test
    ld de, string_select_test_print_addr
    rst $20
    ld hl, string_line
    ld de, string_select_test_print_addr + $20
    rst $20
    xor a
    ld (menu_selected_opt), a
    ld (last_controls), a
    ld a, $FF
    ld (menu_last_opt), a

    call print_controls_headers
    call update_controls_screen
    call menu_print_tests
    call controls_wait_for_select_release
runtime_main:
    call update_controls_screen
    call menu_print_cursor
    call menu_handler
    jp runtime_main

menu_handler:
    in $00
    ld b, a
    ld a, (last_controls)
    cp b
    ret z ;return if they are exactly the same
    ld a, b 
    ld (last_controls), a
    and a
    ret z;return if nothing is pressed
    ld a, (last_controls)
    and $0C
    call nz, change_menu_item
    ; ld a, (last_controls)
    ; and $03
    ; call nz, change_menu_option
    ld a, (last_controls)
    and $10
    call nz, menu_select
    ret

change_menu_item:
    rrca
    rrca
    rrca
    jr c, move_opt_down
    ld a, (menu_selected_opt)
    inc a
    cp number_of_menu_options
    jr nz, change_menu_item_return
    xor a
    jr change_menu_item_return
move_opt_down:
    ld a, (menu_selected_opt)
    dec a
    cp $ff
    jr nz, change_menu_item_return
    ld a, number_of_menu_options - 1
change_menu_item_return:
    ld (menu_selected_opt), a
    ret

menu_select:
    ld a, (menu_selected_opt)
    and a
    jp z, menu_select_text_test
    dec a
    jp z, menu_select_background_test
    dec a
    jp z, menu_select_sprite_test
    dec a
    jp z, controls_test_screen
    dec a
    jp z, menu_select_invert_screen
    dec a
    jp z, menu_select_reset
    ret

menu_print_tests:
    ld hl, string_text_test
    ld de, string_text_menu_addr
    rst $20
    ld hl, string_background_test
    ld de, string_text_menu_addr + $20
    rst $20
    ld hl, string_sprite_test
    ld de, string_text_menu_addr + $40
    rst $20
    ld hl, string_controls_test
    ld de, string_text_menu_addr + $60
    rst $20
    ld hl, string_invert_screen
    ld de, string_text_menu_addr + $80
    rst $20
    ld hl, string_reset
    ld de, string_text_menu_addr + $A0
    rst $20
    ret

menu_print_cursor:
    ld a, (menu_last_opt)
    ld b, a
    ld a, (menu_selected_opt)
    cp b
    ret z
    ;clear cursors
    ld hl, string_select_test_print_addr + $40
    ld de, $0020
    ld a, number_of_menu_options
menu_clear_cursor_loop:
    ld (hl), $FF
    add hl, de
    dec a
    jr nz, menu_clear_cursor_loop
    
    ld hl, string_select_test_print_addr + $40
    ld de, $0020
    ld a, (menu_selected_opt)
    and a
menu_print_cursor_loop:
    jr z, menu_print_cursor_at_addr
    add hl, de
    dec a
    jr menu_print_cursor_loop

menu_print_cursor_at_addr:
    ld de, hl
    ld hl, string_cursor
    rst $20
    
    ld a, (menu_selected_opt)
    ld (menu_last_opt), a
    ret



menu_select_text_test:
    call clear_screen
    ld hl, string_text_test
    ld de, string_text_test_addr
    rst $20
    call text_test
    jp runtime_init

menu_select_background_test:
    ;call screen_test
    ;ld a, $08
    ;call delay
    call clear_screen
    ld a, $08
    call delay
    call background_test
    jp runtime_init

menu_select_sprite_test:
    call clear_screen
    ;bc - XY coordinates
    ;d - sprite 1
    ;e - sprite 2
    ;hl - draw address
    ld bc, $8080
    ld de, $FEFE
    ld hl, $8C04
    call draw_sprite
    ld a, $08
    call delay
    jp runtime_init

menu_select_invert_screen:
    call invert_screen
menu_select_invert_screen_loop:
    in $00
    and $10
    jp nz, menu_select_invert_screen_loop
    ret


menu_select_reset:
    jp dead_loop