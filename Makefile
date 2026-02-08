# HTTP Server Assembly Project
# Compile: make
# Clean: make clean
# Run: make run

ASM = nasm
ASMFLAGS = -f elf64 -g -F dwarf
LINKER = ld
LDFLAGS = 

# Directories
SRC_DIR = src
BUILD_DIR = build
CORE_DIR = $(SRC_DIR)/core
HTTP_DIR = $(SRC_DIR)/http
SECURITY_DIR = $(SRC_DIR)/security
DATA_DIR = $(SRC_DIR)/data
UTILS_DIR = $(SRC_DIR)/utils
API_DIR = $(SRC_DIR)/api
HANDLERS_DIR = $(SRC_DIR)/handlers

# Output
TARGET = $(BUILD_DIR)/http-server

# Core objects
CORE_OBJS = $(BUILD_DIR)/main.o \
            $(BUILD_DIR)/socket.o \
            $(BUILD_DIR)/epoll.o \
            $(BUILD_DIR)/thread_pool.o \
            $(BUILD_DIR)/connection_pool.o

# HTTP objects
HTTP_OBJS = $(BUILD_DIR)/http_parser.o \
            $(BUILD_DIR)/http_response.o \
            $(BUILD_DIR)/chunked_encoding.o \
            $(BUILD_DIR)/keep_alive.o \
            $(BUILD_DIR)/multipart_parser.o \
            $(BUILD_DIR)/router.o \
            $(BUILD_DIR)/query_parser.o \
            $(BUILD_DIR)/url_decode.o \
            $(BUILD_DIR)/middleware.o

# Security objects
SECURITY_OBJS = $(BUILD_DIR)/tls_wrapper.o \
                $(BUILD_DIR)/jwt.o \
                $(BUILD_DIR)/auth_middleware.o \
                $(BUILD_DIR)/session.o \
                $(BUILD_DIR)/rate_limiter.o \
                $(BUILD_DIR)/cors.o \
                $(BUILD_DIR)/xss_filter.o

# Data objects
DATA_OBJS = $(BUILD_DIR)/json_parser.o \
            $(BUILD_DIR)/json_builder.o \
            $(BUILD_DIR)/json_validator.o \
            $(BUILD_DIR)/sqlite_wrapper.o

# Utils objects
UTILS_OBJS = $(BUILD_DIR)/string_utils.o \
             $(BUILD_DIR)/memory_pool.o \
             $(BUILD_DIR)/datetime.o \
             $(BUILD_DIR)/base64.o \
             $(BUILD_DIR)/hash_table.o \
             $(BUILD_DIR)/error_handler.o \
             $(BUILD_DIR)/logger.o

# API objects
API_OBJS = $(BUILD_DIR)/swagger_ui.o \
           $(BUILD_DIR)/openapi_builder.o \
           $(BUILD_DIR)/health_check.o

# Handler objects
HANDLER_OBJS = $(BUILD_DIR)/get_users.o \
               $(BUILD_DIR)/post_user.o \
               $(BUILD_DIR)/get_health.o

# All objects
OBJS = $(CORE_OBJS) $(HTTP_OBJS) $(SECURITY_OBJS) $(DATA_OBJS) \
       $(UTILS_OBJS) $(API_OBJS) $(HANDLER_OBJS)

all: $(BUILD_DIR) $(TARGET)

$(BUILD_DIR):
	mkdir -p $(BUILD_DIR)

$(TARGET): $(OBJS)
	$(LINKER) $(LDFLAGS) $(OBJS) -o $(TARGET)

# Core compilation rules
$(BUILD_DIR)/main.o: $(CORE_DIR)/main.asm
	$(ASM) $(ASMFLAGS) $< -o $@

$(BUILD_DIR)/socket.o: $(CORE_DIR)/socket.asm
	$(ASM) $(ASMFLAGS) $< -o $@

$(BUILD_DIR)/epoll.o: $(CORE_DIR)/epoll.asm
	$(ASM) $(ASMFLAGS) $< -o $@

$(BUILD_DIR)/thread_pool.o: $(CORE_DIR)/thread_pool.asm
	$(ASM) $(ASMFLAGS) $< -o $@

$(BUILD_DIR)/connection_pool.o: $(CORE_DIR)/connection_pool.asm
	$(ASM) $(ASMFLAGS) $< -o $@

# HTTP compilation rules
$(BUILD_DIR)/http_parser.o: $(HTTP_DIR)/http_parser.asm
	$(ASM) $(ASMFLAGS) $< -o $@

$(BUILD_DIR)/http_response.o: $(HTTP_DIR)/http_response.asm
	$(ASM) $(ASMFLAGS) $< -o $@

$(BUILD_DIR)/chunked_encoding.o: $(HTTP_DIR)/chunked_encoding.asm
	$(ASM) $(ASMFLAGS) $< -o $@

$(BUILD_DIR)/keep_alive.o: $(HTTP_DIR)/keep_alive.asm
	$(ASM) $(ASMFLAGS) $< -o $@

$(BUILD_DIR)/multipart_parser.o: $(HTTP_DIR)/multipart_parser.asm
	$(ASM) $(ASMFLAGS) $< -o $@

$(BUILD_DIR)/router.o: $(HTTP_DIR)/router.asm
	$(ASM) $(ASMFLAGS) $< -o $@

$(BUILD_DIR)/query_parser.o: $(HTTP_DIR)/query_parser.asm
	$(ASM) $(ASMFLAGS) $< -o $@

$(BUILD_DIR)/url_decode.o: $(HTTP_DIR)/url_decode.asm
	$(ASM) $(ASMFLAGS) $< -o $@

$(BUILD_DIR)/middleware.o: $(HTTP_DIR)/middleware.asm
	$(ASM) $(ASMFLAGS) $< -o $@

# Security compilation rules
$(BUILD_DIR)/tls_wrapper.o: $(SECURITY_DIR)/tls_wrapper.asm
	$(ASM) $(ASMFLAGS) $< -o $@

$(BUILD_DIR)/jwt.o: $(SECURITY_DIR)/jwt.asm
	$(ASM) $(ASMFLAGS) $< -o $@

$(BUILD_DIR)/auth_middleware.o: $(SECURITY_DIR)/auth_middleware.asm
	$(ASM) $(ASMFLAGS) $< -o $@

$(BUILD_DIR)/session.o: $(SECURITY_DIR)/session.asm
	$(ASM) $(ASMFLAGS) $< -o $@

$(BUILD_DIR)/rate_limiter.o: $(SECURITY_DIR)/rate_limiter.asm
	$(ASM) $(ASMFLAGS) $< -o $@

$(BUILD_DIR)/cors.o: $(SECURITY_DIR)/cors.asm
	$(ASM) $(ASMFLAGS) $< -o $@

$(BUILD_DIR)/xss_filter.o: $(SECURITY_DIR)/xss_filter.asm
	$(ASM) $(ASMFLAGS) $< -o $@

# Data compilation rules
$(BUILD_DIR)/json_parser.o: $(DATA_DIR)/json_parser.asm
	$(ASM) $(ASMFLAGS) $< -o $@

$(BUILD_DIR)/json_builder.o: $(DATA_DIR)/json_builder.asm
	$(ASM) $(ASMFLAGS) $< -o $@

$(BUILD_DIR)/json_validator.o: $(DATA_DIR)/json_validator.asm
	$(ASM) $(ASMFLAGS) $< -o $@

$(BUILD_DIR)/sqlite_wrapper.o: $(DATA_DIR)/sqlite_wrapper.asm
	$(ASM) $(ASMFLAGS) $< -o $@

# Utils compilation rules
$(BUILD_DIR)/string_utils.o: $(UTILS_DIR)/string_utils.asm
	$(ASM) $(ASMFLAGS) $< -o $@

$(BUILD_DIR)/memory_pool.o: $(UTILS_DIR)/memory_pool.asm
	$(ASM) $(ASMFLAGS) $< -o $@

$(BUILD_DIR)/datetime.o: $(UTILS_DIR)/datetime.asm
	$(ASM) $(ASMFLAGS) $< -o $@

$(BUILD_DIR)/base64.o: $(UTILS_DIR)/base64.asm
	$(ASM) $(ASMFLAGS) $< -o $@

$(BUILD_DIR)/hash_table.o: $(UTILS_DIR)/hash_table.asm
	$(ASM) $(ASMFLAGS) $< -o $@

$(BUILD_DIR)/error_handler.o: $(UTILS_DIR)/error_handler.asm
	$(ASM) $(ASMFLAGS) $< -o $@

$(BUILD_DIR)/logger.o: $(UTILS_DIR)/logger.asm
	$(ASM) $(ASMFLAGS) $< -o $@

# API compilation rules
$(BUILD_DIR)/swagger_ui.o: $(API_DIR)/swagger_ui.asm
	$(ASM) $(ASMFLAGS) $< -o $@

$(BUILD_DIR)/openapi_builder.o: $(API_DIR)/openapi_builder.asm
	$(ASM) $(ASMFLAGS) $< -o $@

$(BUILD_DIR)/health_check.o: $(API_DIR)/health_check.asm
	$(ASM) $(ASMFLAGS) $< -o $@

# Handler compilation rules
$(BUILD_DIR)/get_users.o: $(HANDLERS_DIR)/get_users.asm
	$(ASM) $(ASMFLAGS) $< -o $@

$(BUILD_DIR)/post_user.o: $(HANDLERS_DIR)/post_user.asm
	$(ASM) $(ASMFLAGS) $< -o $@

$(BUILD_DIR)/get_health.o: $(HANDLERS_DIR)/get_health.asm
	$(ASM) $(ASMFLAGS) $< -o $@

clean:
	rm -rf $(BUILD_DIR)

run: $(TARGET)
	$(TARGET)

.PHONY: all clean run
