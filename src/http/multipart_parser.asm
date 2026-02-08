; multipart_parser.asm
; Parse multipart/form-data (file uploads)

%include "src/constants.inc"

section .text
    global multipart_parse
    global multipart_get_boundary
    global multipart_parse_part

; Parse multipart form data
; Args: rdi = data buffer, rsi = data length, rdx = boundary, rcx = output parts array
; Returns: number of parts in rax, -1 on error
multipart_parse:
    ; TODO: Implement multipart parsing
    ret

; Extract boundary from Content-Type header
; Args: rdi = Content-Type value, rsi = output buffer
; Returns: boundary length in rax
multipart_get_boundary:
    ; TODO: Extract boundary parameter
    ret

; Parse single multipart part
; Args: rdi = part data, rsi = part length, rdx = output struct
; Returns: 0 on success, -1 on error
multipart_parse_part:
    ; TODO: Parse part headers and body
    ret
