
# Bandit Levels 0–10

## Introduction

This document records my practical learning through the OverTheWire Bandit Linux practice range. I completed the challenges from Level 0 to Level 10 and practised basic Linux commands.

For each level, I recorded the command used, its output, and what I learned.

---

## Level 0 – Login

### Command:

ssh bandit0@bandit.labs.overthewire.org -p 2220

### Output:
Successfully logged in to the Bandit server.

### What I Learned:
I learned how to connect to a remote Linux server using SSH and a custom port.

---

## Level 0 → Level 1

### Commands:

ls
cat readme

### Output:

- "ls" displayed the file "readme".
- "cat readme" displayed a welcome message and the next level's password.

### What I Learned:
I learned how to list files and read a text file using the "cat" command.

---

## Level 1 → Level 2

### Commands:

ls
cat ./-

### Output:

- "ls" displayed a file named "-".
- "cat ./-" displayed the next level's password.

## What I Learned:
I learned how to read a file whose name is a special character by using "./".

---

## Level 2 → Level 3

### Commands:

ls
cat ./"--spaces in this filename--"

### Output:

- "ls" displayed a filename containing spaces.
- "cat" displayed the next level's password.

### What I Learned:
I learned how to access files with spaces in their names by using quotation marks.

---

## Level 3 → Level 4

### Commands:

ls -la
cd inhere
ls -la
cat ./...Hiding-From-You

### Output:

- "ls -la" displayed the directory "inhere".
- Inside it, "ls -la" displayed a hidden file named "...Hiding-From-You".
- "cat" displayed the next level's password.

### What I Learned:
I learned how to find hidden files using "ls -la" and change directories using "cd".

---

## Level 4 → Level 5

### Commands:

ls -la
cd inhere
ls -la
file ./*
cat ./-file07

### Output:

- The directory contained files named "-file00" through "-file09".
- The "file" command identified "-file07" as ASCII text.
- "cat ./-file07" displayed the next level's password.

### What I Learned:
I learned how to identify file types using the "file" command and read the correct file.

---

## Level 5 → Level 6

### Commands:

ls -la
cd inhere
ls
find . -type f -size 1033c ! -executable
cat ./maybehere07/.file2

### Output:

- The directory contained multiple folders.
- The "find" command located "./maybehere07/.file2".
- "cat" displayed the next level's password.

### What I Learned:
I learned how to search for files by size and exclude executable files using "find".

---

## Level 6 → Level 7

### Command:

find / -type f -user bandit7 -group bandit6 -size 33c 2>/dev/null

### Output:
The command located:
"/var/lib/dpkg/info/bandit7.password"

## Additional Command:

cat /var/lib/dpkg/info/bandit7.password

### Output:
Displayed the next level's password.

### What I Learned:
I learned how to search the Linux filesystem using file ownership, group ownership, and file size. I also learned how to redirect error messages using "2>/dev/null".

---

## Level 7 → Level 8

### Commands:

ls
grep "millionth" data.txt

### Output:

- "ls" displayed "data.txt".
- "grep" found the line containing the word "millionth" and displayed the next level's password.

### What I Learned:
I learned how to search for specific words or patterns inside a file using "grep".

---

## Level 8 → Level 9

### Commands:

ls
sort data.txt | uniq -u

### Output:
The command displayed the unique line containing the next level's password.

### What I Learned:
I learned how to sort data and identify a line that appears only once using "sort" and "uniq -u".

---

## Level 9 → Level 10

### Commands:

ls
strings data.txt

### Output:
The "strings" command displayed readable text from the data file. A line after a sequence of "=" characters contained the next level's password.

### What I Learned:
I learned how to extract readable text from a file containing non-text data using the "strings" command.

---

## Level 10 – Base64 Decoding

### Commands:

- "ls"
- "ls -l"
- "file data.txt"
- "base64 -d data.txt"

### Output:

- "ls" displayed "data.txt".
- "ls -l" displayed file permissions and ownership information.
- "file data.txt" identified the file as ASCII text.
- "base64 -d data.txt" decoded the content and displayed the next level's password.

### What I Learned:

I learned how to decode Base64-encoded data using "base64 -d". I also practised checking file permissions, ownership, and file types.

---

## Learning Summary

Through Bandit Levels 0–10, I practised:

- Connecting to a remote server using SSH.
- Listing files and directories using "ls".
- Reading files using "cat".
- Finding hidden files using "ls -la".
- Navigating directories using "cd".
- Identifying file types using "file".
- Searching files using "find".
- Searching text using "grep".
- Sorting data using "sort".
- Finding unique lines using "uniq".
- Extracting readable text using "strings".
- Decoding Base64 data.
- Understanding basic Linux file permissions and ownership.

## Practice Scope

All practical work was performed only on the official OverTheWire Bandit practice range. No other systems were tested.

Passwords have been omitted from this documentation for security.

