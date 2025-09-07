CC = gcc
CFLAGS = -Wall -Wextra -Werror -std=c11

SRC = s21_cat.c
OUT = s21_cat  

all: $(OUT)

$(OUT): $(SRC)
	$(CC) $(CFLAGS) -o $(OUT) $(SRC)

clean:
	rm -f $(OUT)

re: clean all