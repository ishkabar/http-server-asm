; router.asm
; URL routing and pattern matching

%include "src/constants.inc"

section .data
    ; TODO: Add route storage

section .bss
    ; TODO: Add route linked list head

section .text
    global router_init
    global router_add_route
    global router_find_handler
    global router_match_pattern

; Initialize router
; Returns: 0 on success
router_init:
    ; TODO: Initialize router data structures
    ret

; Add route to router
; Args: rdi = pattern string, rsi = method string, rdx = handler function pointer
; Returns: 0 on success, -1 on error
router_add_route:
    ; TODO: Add route to linked list
    ret

; Find handler for request
; Args: rdi = method string, rsi = path string
; Returns: handler function pointer in rax, or NULL if not found
router_find_handler:
    ; TODO: Iterate routes and match pattern
    ret

; Match URL pattern (supports /users/:id style patterns)
; Args: rdi = pattern, rsi = path, rdx = params output
; Returns: 1 if match, 0 otherwise
router_match_pattern:
    ; TODO: Implement pattern matching with parameter extraction
    ret
