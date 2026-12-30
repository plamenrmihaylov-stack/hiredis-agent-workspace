#define main upstream_test_main
#include "test.c"
#undef main
int main(void) {
    test_format_commands();
    printf("%d upstream formatting tests, %d failed\n", tests, fails);
    return fails!=0;
}
