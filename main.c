// main.c
#include "parser.h"
#include <stdio.h>
#include <string.h>

int main() {
    char input[256];
    printf("请输入字符串：");
    fgets(input, sizeof(input), stdin);
    input[strcspn(input, "\n")] = '\0'; // 去除换行符

    int word_count = parse_string(input);
    printf("解析结果：单词数量为 %d\n", word_count);
    return 0;
}
