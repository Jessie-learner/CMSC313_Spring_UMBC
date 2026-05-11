#include <stdio.h>

int main() {
    FILE *fp = fopen("binary.out", "rb");

    if (fp == NULL) {
        return 1;
    }

    unsigned char buffer[16];
    size_t numBytes; // number of bytes at each line
    unsigned int offset = 0;

    while ((numBytes = fread(buffer, 1, 16, fp)) > 0) {

        // Print offset
        printf("%08x  ", offset);

        // Print the value of each element of buffer as hex byte
        for (size_t i = 0; i < 16; i++) {
            if (i < numBytes)
                printf("%02x ", buffer[i]);
            else
                printf("   ");
        }

        printf(" |");

        // Print the corresponding ASCII character of each element
        for (size_t i = 0; i < numBytes; i++) {
            unsigned char c = buffer[i];

	    // Prints the character if the value is within the range of printable ASCII value
            if (c >= 32 && c <= 126)
                printf("%c", c);
            else
                printf(".");
        }

        printf("|\n");

        offset += numBytes;
    }

    fclose(fp);
    return 0;
}
