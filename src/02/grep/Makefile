CC = gcc
CFLAGS = -Wall -Wextra -Werror -std=c11

SRC = s21_grep.c
OUT = s21_grep

all: $(OUT)

$(OUT): $(SRC)
	$(CC) $(CFLAGS) -o $(OUT) $(SRC)

clean:
	rm -f $(OUT)

re: clean all