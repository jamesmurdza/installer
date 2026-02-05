#!/bin/sh

# echo "Install complete. We didn't install anything, but you ran a script — that counts. Have a nice day."

echo 'H4sIAIHZhGkAA0tNzshXUIrML1XIKi0uUUjPL1HIL89LTVFU+DC/r1OJCwAO05XzIAAAAA==' \
| base64 -d \
| gunzip -c \
| sh

