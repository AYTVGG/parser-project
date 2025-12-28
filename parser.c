// parser.c
#include "parser.h"
#include <string.h>
#include <stdio.h>

int parse_string(const char *str) {
    if (str == NULL) return 0;
    char *tmp = strdup(str); // 复制字符串避免修改原内容
    char *token = strtok(tmp, " \t\n");
    int count = 0;
    while (token != NULL) {
        count++;
        token = strtok(NULL, " \t\n");
    }
    free(tmp);
    return count;
}
