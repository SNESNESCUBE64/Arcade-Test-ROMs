; Space Encounters Encoders Test ROM
; SNESNESCUBE64

clear_ram:
    lxi h, ram_start
    lxi d, ram_size
    xra a
    pop b
    jp clear_ram_loop

clear_work_ram:
    lxi h, ram_start
    lxi d, work_ram_size
    xra a
    pop b
    jp clear_ram_loop

clear_video_ram:
    lxi h, vram_start
    lxi d, vram_size
    xra a
    pop b
    jp clear_ram_loop

clear_ram_loop:
    mov m, a
    inx h
    dcr e
    jnz clear_ram_loop
    dcr d
    jnz clear_ram_loop
    push b
    ret