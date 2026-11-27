; Space Encounters Encoders Test ROM
; SNESNESCUBE64

print_title_header:
    lxi h, space_fever_print_addr
    lxi d, string_space_fever
    call print_string
    ret