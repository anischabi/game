NAME      = game
BUILD_DIR = build
BIN       = $(BUILD_DIR)/$(NAME)

CC       = gcc
CFLAGS   = -std=c17 -Wall -Wextra -Wpedantic -g
INCLUDES =
LDLIBS   =
LDFLAGS  =

# GCC adds .exe on Windows
ifeq ($(OS),Windows_NT)
	BIN := $(BIN).exe
endif

# "make WERROR=1" turns warnings into errors (used by CI)
ifeq ($(WERROR),1)
	CFLAGS += -Werror
endif

# File lists
# SRC = sources, OBJ = object files, DEP = dependency files
# Add new .c files to SRC
SRC = src/main.c
OBJ = $(SRC:src/%.c=$(BUILD_DIR)/%.o)
DEP = $(OBJ:.o=.d)

# These are command names, not files
.PHONY: all run clean

# Default target: running "make" does the same as "make all"
all: $(BIN)

# Link: assemble all the .o files into one program
# $^ = all the prerequisites, $@ = the target
$(BIN): $(OBJ)
	$(CC) $(LDFLAGS) $^ -o $@ $(LDLIBS)

# Compile: one .o for each .c
# $< = first prerequisite, $(@D) = folder of the target
# -MMD -MP writes a .d file, so editing a header rebuilds the files using it
$(BUILD_DIR)/%.o: src/%.c
	mkdir -p $(@D)
	$(CC) $(CFLAGS) $(INCLUDES) -MMD -MP -c $< -o $@

# Build if needed, then run
run: all
	./$(BIN)

# Delete everything that was built
clean:
	rm -rf $(BUILD_DIR)

# Include the dependency files
-include $(DEP)
