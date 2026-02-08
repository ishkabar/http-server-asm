; middleware.asm
; Middleware chain for request processing

%include "src/constants.inc"

section .data
    ; TODO: Add middleware chain storage

section .text
    global middleware_add
    global middleware_execute
    global middleware_next

; Add middleware to chain
; Args: rdi = middleware function pointer
; Returns: 0 on success
middleware_add:
    ; TODO: Add to middleware linked list
    ret

; Execute middleware chain
; Args: rdi = request struct, rsi = response struct
; Returns: 0 to continue, non-zero to stop
middleware_execute:
    ; TODO: Execute middleware in order
    ret

; Call next middleware in chain
; Args: rdi = request struct, rsi = response struct
; Returns: result from next middleware
middleware_next:
    ; TODO: Move to next middleware
    ret
