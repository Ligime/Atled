UNAME := $(shell uname)

CC := clang -o

NAME := atled

DEBUG := -Wall -Wpedantic -Wextra -Wunused-function -fsanitize=address

CFLAGS := -g ./src/main.c -I./include -lm 

CLINUX :=  ./liblinux/libraylib.a -lX11

CWINDOWS := ./libwin/libraylibdll.a -lwinmm -lgdi32

all:
ifeq ($(UNAME), Linux)
	$(CC) $(NAME) $(CFLAGS) $(CLINUX) $(DEBUG) && ./$(NAME)
else
	$(eval NAME += $(.exe))
	$(CC) $(NAME) $(CFLAGS) $(CWINDOWS) $(DEBUG) && .\$(NAME)
endif

