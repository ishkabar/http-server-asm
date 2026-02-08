; query_parser.asm
; Parse URL query parameters (?key=value&foo=bar)

%include "src/constants.inc"

section .text
    global query_parse
    global query_get_param
    global query_decode

; Parse query string into hash table
; Args: rdi = query string, rsi = output hash table
; Returns: number of parameters in rax
query_parse:
    ; TODO: Split by & and parse key=value pairs
    ret

; Get query parameter value
; Args: rdi = hash table, rsi = parameter name
; Returns: pointer to value in rax, or NULL if not found
query_get_param:
    ; TODO: Lookup parameter in hash table
    ret

; Decode query parameter (handle %20, etc)
; Args: rdi = encoded string, rsi = output buffer
; Returns: decoded length in rax
query_decode:
    ; TODO: Decode URL-encoded characters
    ret
