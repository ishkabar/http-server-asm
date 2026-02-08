; tls_wrapper.asm
; TLS/SSL wrapper (calls OpenSSL library)

%include "src/constants.inc"

section .text
    global tls_init
    global tls_accept
    global tls_send
    global tls_recv
    global tls_shutdown

tls_init:
    ; TODO: Call OpenSSL SSL_CTX_new, load cert/key
    ret

tls_accept:
    ; TODO: Call SSL_new, SSL_set_fd, SSL_accept
    ret

tls_send:
    ; TODO: Call SSL_write
    ret

tls_recv:
    ; TODO: Call SSL_read
    ret

tls_shutdown:
    ; TODO: Call SSL_shutdown, SSL_free
    ret
