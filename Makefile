NAME      = game
BUILD_DIR = build
BIN       = $(BUILD_DIR)/$(NAME)

CC       = gcc
CFLAGS   = -std=c17 -Wall -Wextra -Wpedantic -g
INCLUDES =
LDLIBS   =
LDFLAGS  =

# SDL3: ask pkg-config where its headers and libraries are
CFLAGS += $(shell pkg-config --cflags sdl3)

# What SDL3 says we need for linking
SDL_LIBS = $(shell pkg-config --libs sdl3)

# SDL3 adds -mwindows on Windows, which hides printf output.
# Remove it while developing.
SDL_LIBS_WITH_CONSOLE = $(filter-out -mwindows,$(SDL_LIBS))

LDLIBS += $(SDL_LIBS_WITH_CONSOLE)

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
