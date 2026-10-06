@echo off
cd /d "%USERPROFILE%\Desktop\regex"

findstr /r "^cat" animals.txt
findstr /r "dog$" animals.txt
findstr /r "cat$" animals.txt
findstr /r "^dog" animals.txt
findstr /r /x "cat" animals.txt

findstr /r "[0-9]" codes.txt
findstr /r "^[abcd]" codes.txt
findstr /r "000$" codes.txt
findstr /r "[0-9][0-9][0-9]$" codes.txt

findstr /r "\(dog\|cat\)" jokes.txt
findstr /r "\(ha\)+" jokes.txt
findstr /r "ing$" jokes.txt
