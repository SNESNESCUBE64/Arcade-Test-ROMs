; Space Encounters Encoders Test ROM
; SNESNESCUBE64

org $0000

jp hardware_init

align $08
isr_halfbeam:
    ret

align $10
isr_vblank:
    ret

align $70
;This clears all sounds, game functions, and RAM
;to put it a good default state
hardware_init:
    lxi sp, vram_start
    call clear_ram
    jp main

main:
    call print_title_header
    call invert_screen
    call uninvert_screen
main_loop:

    jp main_loop

include "TSFRAM.asm"
include "TSFVideo.asm"
include "TSFPrintWrappers.asm"
include "TSFDef.asm"