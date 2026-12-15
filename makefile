#
#   module  : makefile
#   version : 1.17
#   date    : 12/12/26
#
.POSIX:
.SUFFIXES:
.PRECIOUS: pars.c pars.h lexr.c

# Use CC environment variable
CC = gcc
CF = -O3 -Wall -Wextra -pedantic -Werror -Wno-unused-parameter
LF = -lm -lgc
CFLAGS = $(CF) -DCOMP="\"$(CF)\"" -DLINK="\"$(LF)\"" -DVERS="\"Release 1.0\""
HDRS = globals.h
OBJS = main.o pars.o lexr.o arty.o eval.o exec.o module.o parm.o prog.o \
       read.o repl.o save.o scan.o util.o writ.o xerr.o ylex.o print.o \
       setraw.o otab.o

joy:	prep $(OBJS)
	$(CC) -o$@ $(OBJS) $(LF)

$(OBJECTS): $(HDRS)

prep:
	sh prim.sh .
	sh tabl.sh .
	$(MAKE) pars.c

clean:
	rm -f $(OBJS) pars.c pars.h lexr.c builtin.c builtin.h tabl.c

.SUFFIXES: .c .o .y .l

.c.o:
	$(CC) $(CFLAGS) -c $<

.y.c:
	bison -o$@ $<

.l.c:
	flex -o$@ $<
