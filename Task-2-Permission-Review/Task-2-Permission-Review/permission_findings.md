# UrbanNest Realty - Permission Review Findings

All folders, files, usernames and data in this project are fictional sample data.

| File or Folder | Permission | Risk | Suggested Fix |
|---|---|---|---|
| property-listings/available-homes.txt | -rw-r--r-- | Everyone can read this file, including unauthorized users. | chmod 640 property-listings/available-homes.txt |
| client-documents/ | drwxrwxrwx | Everyone can read, modify and delete files in this folder. | chmod 750 client-documents/ |
| client-documents/client-records.txt | -rw-r--r-- | Client records are readable by all local users. | chmod 600 client-documents/client-records.txt |
| client-documents/financial-data.txt | -rw-rw-rw- | Every user can modify sensitive financial data. | chmod 600 client-documents/financial-data.txt |
| public/ | drwxrwxrwx | Anyone can create, modify or delete files in this folder. | chmod 755 public/ |
| employee-notes.txt | -rw------- | This file is private, but its owner should be checked against the authorized staff account. | chown staff:staff staff/employee-notes.txt |

## Conclusion

The sample listing contains risky permissions that could expose confidential information or allow unauthorized changes. Restricting access with chmod and assigning correct ownership with chown can improve server security.
