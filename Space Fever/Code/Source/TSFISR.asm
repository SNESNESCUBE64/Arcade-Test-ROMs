; Space Encounters Encoders Test ROM
; SNESNESCUBE64

isr_halfbeam_handler:
    push psw
    push b
    push d
    push h


    pop h
    pop d
    pop b
    pop psw
    ;ei
    ret

isr_vblank_handler:
    push psw
    push b
    push d
    push h


    pop h
    pop d
    pop b
    pop psw
    ;ei
    ret