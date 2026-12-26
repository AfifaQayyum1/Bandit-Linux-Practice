#!/bin/bash

# UrbanNest Realty - Sample Server Permission Review
# All folder names and data are fictional.

BASE="urbanNest-server"

mkdir -p "$BASE/property-listings"
mkdir -p "$BASE/client-documents"
mkdir -p "$BASE/staff"
mkdir -p "$BASE/public"

touch "$BASE/property-listings/available-homes.txt"
touch "$BASE/client-documents/client-records.txt"
touch "$BASE/client-documents/financial-data.txt"
touch "$BASE/staff/employee-notes.txt"
touch "$BASE/public/property-brochure.txt"

chmod 755 "$BASE"
chmod 755 "$BASE/property-listings"
chmod 777 "$BASE/client-documents"
chmod 700 "$BASE/staff"
chmod 777 "$BASE/public"

chmod 644 "$BASE/property-listings/available-homes.txt"
chmod 644 "$BASE/client-documents/client-records.txt"
chmod 666 "$BASE/client-documents/financial-data.txt"
chmod 600 "$BASE/staff/employee-notes.txt"
chmod 644 "$BASE/public/property-brochure.txt"

echo "UrbanNest Realty - Sample Server Listing"
echo "All names and data are fictional."
echo

ls -lR "$BASE"
