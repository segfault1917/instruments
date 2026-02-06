// Простейший DNS через system()
#include <stdio.h>    // <-- Добавьте эту строку
#include <stdlib.h>

int main() {
    printf("DNS Lookup for microsoft.com\n");
    printf("Using Google DNS: 8.8.8.8\n\n");
    system("nslookup microsoft.com 8.8.8.8");
    printf("\nPress Enter to exit...");
    getchar();
    return 0;
}
