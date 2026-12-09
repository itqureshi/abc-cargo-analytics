#!/bin/bash

FILE=$1

echo "========================================="
echo " ABC Cargo ERP Schema Audit"
echo "========================================="
echo

echo "Schema File : $FILE"
echo

echo "Database Objects"
echo "----------------"

echo "Tables      : $(grep -Ei '^[[:space:]]*CREATE[[:space:]]+TABLE' "$FILE" | wc -l)"
echo "Views       : $(grep -Ei '^[[:space:]]*CREATE[[:space:]]+VIEW' "$FILE" | wc -l)"
echo "Procedures  : $(grep -Ei '^[[:space:]]*CREATE[[:space:]]+(PROC|PROCEDURE)' "$FILE" | wc -l)"
echo "Functions   : $(grep -Ei '^[[:space:]]*CREATE[[:space:]]+FUNCTION' "$FILE" | wc -l)"
echo "Triggers    : $(grep -Ei '^[[:space:]]*CREATE[[:space:]]+TRIGGER' "$FILE" | wc -l)"

echo
echo "Environment Commands"
echo "--------------------"

echo "CREATE DATABASE : $(grep -ic 'CREATE DATABASE' "$FILE")"
echo "ALTER DATABASE  : $(grep -ic 'ALTER DATABASE' "$FILE")"
echo "USE Statements  : $(grep -Ei '^USE ' "$FILE" | wc -l)"

echo
echo "Constraints"
echo "-----------"

echo "Primary Keys : $(grep -ic 'PRIMARY KEY' "$FILE")"
echo "Foreign Keys : $(grep -ic 'FOREIGN KEY' "$FILE")"

echo
echo "Indexes"
echo "-------"

echo "CREATE INDEX : $(grep -Ei 'CREATE[[:space:]]+(UNIQUE[[:space:]]+)?INDEX' "$FILE" | wc -l)"

echo
echo "========================================="
echo "Audit Completed"
echo "========================================="
