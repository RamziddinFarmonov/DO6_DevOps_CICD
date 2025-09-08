#include <stdio.h>
#include "util.h"

int main() {
    char name[50];

    printf("Ismingizni kiriting: ");
    scanf("%49s", name);

    print_greeting(name);

    return 0;
}
