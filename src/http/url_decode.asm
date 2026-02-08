; url_decode.asm
; Decode URL-encoded strings

%include "src/constants.inc"

section .text
    global url_decode
    global url_encode

; Decode URL-encoded string (%20 -> space, %2F -> /, etc)
; Args: rdi = encoded string, rsi = output buffer
; Returns: decoded length in rax
url_decode:
    ; TODO: Implement URL decoding
    ret

; Encode string for URL (space -> %20, etc)
; Args: rdi = raw string, rsi = output buffer
; Returns: encoded length in rax
url_encode:
    ; TODO: Implement URL encoding
    ret
