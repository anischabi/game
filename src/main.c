#include <stdio.h>
#include <SDL3/SDL.h>
#include <SDL3/SDL_main.h>
// 1. include SDL.h and SDL_main.h from the SDL3 folder

int main(int argc, char *argv[]) {
    (void)argc;   // unused for now, avoids a warning
    (void)argv;

    // 2. call SDL_GetVersion() to get the version of SDL3
    int version = SDL_GetVersion();

    // 3. print the version of SDL3 using SDL_VERSIONNUM_MAJOR(), SDL_VERSIONNUM_MINOR(), and SDL_VERSIONNUM_MICRO()
    printf("SDL version: %d.%d.%d\n",
           SDL_VERSIONNUM_MAJOR(version),
           SDL_VERSIONNUM_MINOR(version),
           SDL_VERSIONNUM_MICRO(version));

    return 0;
}
