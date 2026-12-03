<?php
// Generate a secret for APP_KEY; never share or commit this value.
if(PHP_SAPI!=='cli') exit(1); echo bin2hex(random_bytes(32)).PHP_EOL;
