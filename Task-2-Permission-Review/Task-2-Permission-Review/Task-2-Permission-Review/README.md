# UrbanNest Realty - Linux Permission Review

## Project Overview

This project demonstrates a basic Linux file permission security review for UrbanNest Realty, a fictional real estate agency.

The project uses a Bash script to create a sample server folder structure and display file permissions using the `ls -l` command.

All folder names, file names and data are invented for educational purposes. No real client information or external server was used.

## Project Files

- `create_sample.sh` - Creates the sample folder structure and sets example permissions.
- `permission_findings.md` - Documents risky permissions, security risks and suggested fixes.

## Tools Used

- Bash
- Linux `ls` command
- `chmod`
- `chown`
- GitHub

## How to Run the Script

1. Open a Linux terminal.
2. Navigate to the Task-2-Permission-Review folder.
3. Make the script executable:

   `chmod +x create_sample.sh`

4. Run the script:

   `./create_sample.sh`

5. Review the generated folder listing.

## Security Review

The sample review checks for:

- World-readable files.
- World-writable files and folders.
- Incorrect file ownership.

## Conclusion

This exercise demonstrates how Linux permissions affect file security and why sensitive client documents should only be accessible to authorized users.
