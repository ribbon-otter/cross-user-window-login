# login as a different user in a little X window on X server
For systemd using distributions

Audio works. The outer session user configures their pipewire to accept localhost tcp PulseAudio connections, and the inner session connects through that.

## Theoretical usage
While paying attention the instructions printed to screen

- first run ./setup.sh as the primary user
- then run machinectl login to switch users
- then run ./startup.sh as the second user

Do not use `su -l` to switch users, as that doesn't run the correct init processes. `machinectl login` does a full login and thus starts d-bus and similar.

## Actual usage
It would be almost surprising if this script works as is on your computer. It works on my my Arch Linux installation -- right now at least. I share this script more as documentation and a starting point to make it work on your computer. I attempted to comment all the important bits.

# License
This project is licensed under the Unlicense

```
This is free and unencumbered software released into the public domain.

Anyone is free to copy, modify, publish, use, compile, sell, or
distribute this software, either in source code form or as a compiled
binary, for any purpose, commercial or non-commercial, and by any
means.

In jurisdictions that recognize copyright laws, the author or authors
of this software dedicate any and all copyright interest in the
software to the public domain. We make this dedication for the benefit
of the public at large and to the detriment of our heirs and
successors. We intend this dedication to be an overt act of
relinquishment in perpetuity of all present and future rights to this
software under copyright law.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND,
EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF
MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT.
IN NO EVENT SHALL THE AUTHORS BE LIABLE FOR ANY CLAIM, DAMAGES OR
OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE,
ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR
OTHER DEALINGS IN THE SOFTWARE.

For more information, please refer to <https://unlicense.org>
```
