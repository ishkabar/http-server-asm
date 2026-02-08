; http_parser.asm
; Parse HTTP requests (method, path, headers, body)

%include "src/constants.inc"

section .data
    ; TODO: Add parser data

section .bss
    ; TODO: Add parser state storage

section .text
    global http_parse_request
    global http_parse_method
    global http_parse_headers
    global http_parse_body

; Parse complete HTTP request
; Args: rdi = request buffer, rsi = buffer length, rdx = pointer to http_request struct
; Returns: 0 on success, error code on failure
http_parse_request:
    ; TODO: Implement full request parsing
    ; Parse request line (method, path, version)
    ; Parse headers
    ; Parse body if present
    ret

; Parse HTTP method from request line
; Args: rdi = request buffer, rsi = pointer to store method
; Returns: length of method in rax
http_parse_method:
    ; TODO: Implement method parsing (GET, POST, PUT, DELETE, etc)
    ret

; Parse HTTP headers
; Args: rdi = headers section, rsi = pointer to headers hash table
; Returns: 0 on success, -1 on error
http_parse_headers:
    ; TODO: Implement header parsing
    ; Parse key: value pairs
    ; Store in hash table
    ret

; Parse HTTP body
; Args: rdi = body section, rsi = body length, rdx = pointer to store body
; Returns: 0 on success, -1 on error
http_parse_body:
    ; TODO: Implement body parsing
    ; Handle different content types
    ret
