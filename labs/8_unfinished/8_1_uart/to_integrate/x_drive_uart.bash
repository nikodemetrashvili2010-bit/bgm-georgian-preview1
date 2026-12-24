#!/usr/bin/env bash

. ./x_setup.bash

# id
#
# -G, --groups  ბეჭდავს ყველა ჯგუფის ID-ს
# -n, --name    რიცხვის ნაცვლად სახელს ბეჭდავს, -ugG-სთვის
#
# grep
#
# -w, --word-regexp      მხოლოდ მთლიან სიტყვებს ეძებს
# -q, --quiet, --silent  ჩვეულებრივ output-ს არ ბეჭდავს

gr=dialout

if ! id -nG | grep -qw $gr
then
  error 1 User \"$USER\" is not in \"$gr\" group. \
     Run: \"sudo usermod -a -G $gr $USER\", \
     then logout, login and try again.
fi

dev=/dev/ttyUSB0

guarded stty -F $dev raw speed 115200 -crtscts cs8 -parenb -cstopb &> /dev/null
guarded cat > $dev
