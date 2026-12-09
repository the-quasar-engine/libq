# libq

MAKEFLAGS += -r
.DELETE_ON_ERROR:
.DEFAULT_GOAL := all

# ------------------------------------------------------------------------------
# Toolchain
# ------------------------------------------------------------------------------
CC ?= gcc
AR ?= ar

# ------------------------------------------------------------------------------
# Architecture
# ------------------------------------------------------------------------------
ARCH ?= x86_64

ifeq ($(ARCH),x86_64)
  ARCH_FLAGS ?= -m64
else
  $(error Unsupported architecture: $(ARCH))
endif

ARCH_DIR := src/arch/$(ARCH)

# ------------------------------------------------------------------------------
# Directories and outputs
# ------------------------------------------------------------------------------
BUILD_DIR := build
OBJ_DIR   := $(BUILD_DIR)/obj/$(ARCH)
LIB_DIR   := $(BUILD_DIR)/lib/$(ARCH)

LIB_NAME   := q
STATIC_LIB := $(LIB_DIR)/lib$(LIB_NAME).a
SHARED_LIB := $(LIB_DIR)/lib$(LIB_NAME).so
SONAME     := $(notdir $(SHARED_LIB))

ifeq ($(STATIC),1)
  TEST_LINK := static
else
  TEST_LINK := shared
endif

TEST_DIR       := tests
TEST_BUILD_DIR := $(BUILD_DIR)/tests/$(ARCH)/$(TEST_LINK)
TEST_SRC       := $(TEST_DIR)/test_$(TT).c
TEST_BIN       := $(TEST_BUILD_DIR)/test_$(TT)

# ------------------------------------------------------------------------------
# Flags
# ------------------------------------------------------------------------------
CFLAGS ?= -O2 -g

override CPPFLAGS += -Iinclude -Isrc -I$(ARCH_DIR)
override CFLAGS   += -std=c17 \
                     -Wall -Wextra \
                     -ffreestanding \
                     -fno-builtin \
                     -fno-stack-protector \
                     -fPIC

ifeq ($(TEST_LINK),static)
  TEST_LIB     := $(STATIC_LIB)
  TEST_LDFLAGS := -nostdlib -static
else
  TEST_LIB     := $(SHARED_LIB)
  TEST_LDFLAGS := -nostdlib -Wl,-rpath,$(CURDIR)/$(LIB_DIR)
endif

# ------------------------------------------------------------------------------
# Sources and objects
# ------------------------------------------------------------------------------
C_SOURCES := src/io.c src/proc.c

ASM_SOURCES := \
	syscall.s

C_OBJECTS   := $(patsubst src/%.c,$(OBJ_DIR)/%.o,$(C_SOURCES))
ASM_OBJECTS := $(patsubst %.s,$(OBJ_DIR)/arch/%.o,$(ASM_SOURCES))
OBJECTS     := $(C_OBJECTS) $(ASM_OBJECTS)

DEPS := $(C_OBJECTS:.o=.d)

# ------------------------------------------------------------------------------
# Targets
# ------------------------------------------------------------------------------
.PHONY: all static shared test clean

all: static shared

static: $(STATIC_LIB)

shared: $(SHARED_LIB)

# ------------------------------------------------------------------------------
# Compilation
# ------------------------------------------------------------------------------
$(OBJ_DIR)/%.o: src/%.c
	@mkdir -p $(@D)
	$(CC) $(CPPFLAGS) $(CFLAGS) $(ARCH_FLAGS) -MMD -MP -c $< -o $@

$(OBJ_DIR)/arch/%.o: $(ARCH_DIR)/%.s
	@mkdir -p $(@D)
	$(CC) $(ARCH_FLAGS) -fPIC -c $< -o $@

# ------------------------------------------------------------------------------
# Libraries
# ------------------------------------------------------------------------------
$(STATIC_LIB): $(OBJECTS)
	@mkdir -p $(@D)
	@rm -f $@
	$(AR) rcs $@ $^

$(SHARED_LIB): $(OBJECTS)
	@mkdir -p $(@D)
	$(CC) $(ARCH_FLAGS) -shared -nostdlib \
		-Wl,-soname,$(SONAME) \
		-Wl,-z,defs \
		-Wl,-z,noexecstack \
		$(LDFLAGS) \
		-o $@ $^

-include $(DEPS)

# ------------------------------------------------------------------------------
# Tests
# ------------------------------------------------------------------------------
ifneq ($(filter test,$(MAKECMDGOALS)),)
  ifndef TT
    $(error TT is not set. Usage: make test TT=name)
  endif
endif

test: $(TEST_BIN)
	@echo "############# Test Begin ($(TEST_LINK)) #############"
	@./$(TEST_BIN)
	@echo "############# Test End #############"

$(TEST_BIN): $(TEST_SRC) $(TEST_LIB)
	@mkdir -p $(@D)
	$(CC) $(CPPFLAGS) $(CFLAGS) $(ARCH_FLAGS) $(TEST_LDFLAGS) -o $@ $< $(TEST_LIB)

# ------------------------------------------------------------------------------
# Cleanup
# ------------------------------------------------------------------------------
clean:
	rm -rf $(BUILD_DIR)
	