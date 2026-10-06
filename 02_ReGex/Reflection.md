# ReGex Lab Reflection

This lab helped me understand how regular expressions can be used in Windows Command Prompt to search through text files. I practiced using `findstr` with different regex patterns to find text at the beginning and end of lines, match specific characters, and search for different patterns.

One thing I learned was that CMD has limited regular expression support, so some commands do not work the same way they would in other regex programs. I had to adjust some of the commands so they would work correctly in CMD. For example, I used `^[abcd]` to find lines starting with a, b, c, or d, and `[0-9][0-9][0-9]$` to find lines ending with three digits.

I also learned that small symbols in regex are important. The `^` symbol is used for the beginning of a line, while `$` is used for the end of a line. Character classes such as `[0-9]` can be used to search for digits. I also practiced grouping and alternation using `\(dog\|cat\)`.

Overall, this activity helped me become more comfortable using regex in CMD and understanding how different regex symbols affect the results.