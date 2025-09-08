CC = gcc
CFLAGS = -Wall -Wextra -g
TARGET = build/my_program
SRCS = main.c util.c
OBJS = $(SRCS:.c=.o)

all: build $(TARGET)

build:
	mkdir -p build

$(TARGET): $(OBJS)
	$(CC) $(CFLAGS) -o $(TARGET) $(OBJS)

%.o: %.c
	$(CC) $(CFLAGS) -c $< -o $@

clean:
	rm -f $(OBJS) $(TARGET)
	rm -rf build

rebuild: clean all
