#!/bin/bash

# Hospital Management System - Database Setup Script

echo "🏥 Hospital Management System - Database Setup"
echo "=============================================="
echo ""
echo "This script will set up the MySQL database for the Hospital Management System."
echo ""

# Prompt for MySQL password
read -sp "Enter your MySQL root password: " MYSQL_PASSWORD
echo ""

# Create database
echo ""
echo "Creating database 'hospital_db'..."
mysql -u root -p"$MYSQL_PASSWORD" -e "CREATE DATABASE IF NOT EXISTS hospital_db;" 2>/dev/null

if [ $? -eq 0 ]; then
    echo "✅ Database created successfully!"
else
    echo "❌ Failed to create database. Please check your MySQL password."
    exit 1
fi

# Import schema
echo ""
echo "Importing database schema..."
mysql -u root -p"$MYSQL_PASSWORD" hospital_db < database/schema.sql 2>/dev/null

if [ $? -eq 0 ]; then
    echo "✅ Schema imported successfully!"
else
    echo "❌ Failed to import schema."
    exit 1
fi

# Verify tables
echo ""
echo "Verifying database setup..."
TABLE_COUNT=$(mysql -u root -p"$MYSQL_PASSWORD" hospital_db -e "SHOW TABLES;" 2>/dev/null | wc -l)

if [ $TABLE_COUNT -gt 1 ]; then
    echo "✅ Database setup complete! Found $((TABLE_COUNT - 1)) tables."
    echo ""
    echo "Tables created:"
    mysql -u root -p"$MYSQL_PASSWORD" hospital_db -e "SHOW TABLES;" 2>/dev/null
else
    echo "❌ Database setup verification failed."
    exit 1
fi

echo ""
echo "=============================================="
echo "✅ Database setup completed successfully!"
echo ""
echo "Default login credentials:"
echo "  Admin:   admin / admin123"
echo "  Doctor:  doctor1 / doctor123"
echo "  Patient: patient1 / patient123"
echo ""
echo "You can now run the application with: mvn tomcat7:run"
echo "=============================================="
