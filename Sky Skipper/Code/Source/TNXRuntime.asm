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
    call print_controls_headers
    call update_controls_screen

runtime_main:
    call update_controls_screen
    jp runtime_main
