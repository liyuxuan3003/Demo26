PROJECT:=MyProgram

BUILD_DIR:=build

SRCS:=$(wildcard *.c)

OBJS:=$(addprefix ${BUILD_DIR}/,${SRCS:.c=.o})

DEPS:=$(addprefix ${BUILD_DIR}/,${SRCS:.c=.d})

PROGRAM:=${BUILD_DIR}/${PROJECT}

CC_BIN:=gcc

CC_FLAGS:=-Wall

LD_FLAGS:=${CC_FLAGS}

.PHONY: default run clean

default: ${PROGRAM}

clean:
	rm -r -v -I ${BUILD_DIR}

run: default
	${PROGRAM}

${PROGRAM}: ${OBJS}
	${CC_BIN} ${LD_FLAGS} -o $@ $^

${BUILD_DIR}/%.o: %.c | ${BUILD_DIR}
	${CC_BIN} ${CC_FLAGS} -o $@ -c $<

${BUILD_DIR}/%.d: %.c | ${BUILD_DIR}
	${CC_BIN} ${CC_FLAGS} -MM -o $@ $<
	sed -r -e 's|$*\.o|${BUILD_DIR}/$*.o $@|g' -i $@

${BUILD_DIR}:
	mkdir -p $@

ifeq ($(filter clean,${MAKECMDGOALS}),)
sinclude ${DEPS}
endif
