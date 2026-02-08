; constants.inc
; Shared constants, syscall numbers, and structure definitions

; ========================================
; SYSCALL NUMBERS (x86-64 Linux)
; ========================================
%define SYS_READ        0
%define SYS_WRITE       1
%define SYS_OPEN        2
%define SYS_CLOSE       3
%define SYS_SOCKET      41
%define SYS_ACCEPT      43
%define SYS_BIND        49
%define SYS_LISTEN      50
%define SYS_SETSOCKOPT  54
%define SYS_CLONE       56
%define SYS_EXIT        60
%define SYS_EPOLL_CREATE1 291
%define SYS_EPOLL_CTL   233
%define SYS_EPOLL_WAIT  232

; ========================================
; SOCKET CONSTANTS
; ========================================
%define AF_INET         2
%define SOCK_STREAM     1
%define SOCK_NONBLOCK   0x800
%define SOL_SOCKET      1
%define SO_REUSEADDR    2
%define SO_REUSEPORT    15

; ========================================
; HTTP CONSTANTS
; ========================================
%define HTTP_MAX_HEADER_SIZE    8192
%define HTTP_MAX_BODY_SIZE      1048576  ; 1MB
%define HTTP_MAX_URL_LENGTH     2048
%define HTTP_KEEPALIVE_TIMEOUT  30       ; seconds

; ========================================
; SERVER CONFIGURATION
; ========================================
%define SERVER_PORT             8080
%define MAX_CONNECTIONS         1024
%define THREAD_POOL_SIZE        8
%define EPOLL_MAX_EVENTS        64

; ========================================
; BUFFER SIZES
; ========================================
%define BUFFER_SIZE_SMALL       256
%define BUFFER_SIZE_MEDIUM      4096
%define BUFFER_SIZE_LARGE       16384

; ========================================
; HTTP STATUS CODES
; ========================================
%define HTTP_OK                 200
%define HTTP_CREATED            201
%define HTTP_BAD_REQUEST        400
%define HTTP_UNAUTHORIZED       401
%define HTTP_FORBIDDEN          403
%define HTTP_NOT_FOUND          404
%define HTTP_METHOD_NOT_ALLOWED 405
%define HTTP_INTERNAL_ERROR     500

; ========================================
; STRUCTURES
; ========================================

; sockaddr_in structure
struc sockaddr_in
    .sin_family:    resw 1      ; Address family (AF_INET)
    .sin_port:      resw 1      ; Port number (network byte order)
    .sin_addr:      resd 1      ; IP address (network byte order)
    .sin_zero:      resb 8      ; Padding
endstruc

; HTTP Request structure
struc http_request
    .method:        resq 1      ; Pointer to method string (GET, POST, etc)
    .path:          resq 1      ; Pointer to URL path
    .version:       resq 1      ; Pointer to HTTP version
    .headers:       resq 1      ; Pointer to headers hash table
    .body:          resq 1      ; Pointer to request body
    .body_length:   resq 1      ; Length of body
endstruc

; HTTP Response structure
struc http_response
    .status_code:   resd 1      ; HTTP status code
    .headers:       resq 1      ; Pointer to headers hash table
    .body:          resq 1      ; Pointer to response body
    .body_length:   resq 1      ; Length of body
endstruc

; Connection structure
struc connection
    .fd:            resd 1      ; File descriptor
    .state:         resd 1      ; Connection state
    .keepalive:     resd 1      ; Keep-alive flag
    .buffer:        resq 1      ; Pointer to read buffer
    .buffer_used:   resq 1      ; Bytes used in buffer
endstruc

; Route structure
struc route
    .pattern:       resq 1      ; URL pattern (pointer to string)
    .method:        resq 1      ; HTTP method (pointer to string)
    .handler:       resq 1      ; Handler function pointer
    .next:          resq 1      ; Next route in linked list
endstruc
