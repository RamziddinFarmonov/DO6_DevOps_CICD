CC = gcc
CFLAGS = -Wall -Wextra -Werror

SRC = s21_cat.c
OUT = s21_cat.exe

all: $(OUT)

$(OUT): $(SRC)
	$(CC) $(CFLAGS) -o $(OUT) $(SRC)

clean:
	rm -f $(OUT)

re: clean all
