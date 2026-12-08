# Compiler
# 64bit
#CC = aarch64--glibc--stable-2026.08-1/bin/aarch64-linux-gcc
#32bit ARMv7
CC = ../armv7-eabihf--glibc--stable-2026.08-1/bin/arm-linux-gcc

# Compiler flags
CFLAGS = -g -Wall -fPIC

# Shared library name
LIB_NAME = libmessage.so

# Object files
OBJ = message.o

# Executable name
TARGET = main

# Library search path
LIB_PATH = .

# Default target
all: $(LIB_NAME) $(TARGET)

# Compile source file into position-independent object code
message.o: message.c
	$(CC) $(CFLAGS) -c message.c -o message.o

# Create shared library
$(LIB_NAME): $(OBJ)
	$(CC) -shared -o $(LIB_NAME) $(OBJ)

# Link main program against shared library
$(TARGET): main.c $(LIB_NAME)
	$(CC) -g -Wall -o $(TARGET) main.c -L$(LIB_PATH) -lmessage

# Set runtime library search path
setup:
	LD_LIBRARY_PATH=$(CURDIR):$$LD_LIBRARY_PATH ./$(TARGET)

# Clean generated files
clean:
	rm -f $(OBJ) $(LIB_NAME) $(TARGET)

.PHONY: all clean setup
