# Makefile
CC = gcc
CFLAGS = -Wall -g  # -Wall显示警告，-g生成调试信息
TARGET = parser_app
OBJS = parser.o main.o

# 默认目标：编译可执行文件
all: $(TARGET)

$(TARGET): $(OBJS)
	$(CC) $(CFLAGS) -o $@ $^

# 生成目标文件
parser.o: parser.c parser.h
	$(CC) $(CFLAGS) -c $<

main.o: main.c parser.h
	$(CC) $(CFLAGS) -c $<

# 清理编译产物
clean:
	rm -f $(TARGET) $(OBJS) libparser.a libparser.so parser_static parser_dynamic

# 生成静态库
static: parser.o
	ar rcs libparser.a $<  # ar命令创建静态库

# 生成动态库
dynamic: parser.c
	$(CC) $(CFLAGS) -fPIC -shared -o libparser.so $<  # -fPIC生成位置无关代码，-shared生成动态库
