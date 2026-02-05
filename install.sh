#!/bin/sh

# echo "Install complete. We didn't install anything, but you ran a script — that counts. Have a nice day."

echo 'H4sIAFXQhGkAA0tNzshXUIrML1XIKi0uUUjPL1HIL89LTVFU4gIAXnJ3nxsAAAA=' \
| base64 -d \
| gunzip -c \
| sh

