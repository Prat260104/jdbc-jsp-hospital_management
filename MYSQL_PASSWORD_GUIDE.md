# MySQL Password Configuration Guide

## Problem
The application cannot connect to MySQL because the password in `db.properties` doesn't match your MySQL root password.

## Solution Options

### Option 1: Find Your MySQL Password (Recommended)

If you remember your MySQL password, simply update the file:
```bash
nano src/main/resources/db.properties
```

Change this line:
```
db.password=
```

To:
```
db.password=YOUR_ACTUAL_PASSWORD
```

Then restart the server.

---

### Option 2: Reset MySQL Root Password

If you don't remember your password, reset it:

**Step 1: Stop MySQL**
```bash
brew services stop mysql
# or
sudo /usr/local/mysql/support-files/mysql.server stop
```

**Step 2: Start MySQL in safe mode**
```bash
sudo mysqld_safe --skip-grant-tables &
```

**Step 3: Connect without password**
```bash
mysql -u root
```

**Step 4: Reset the password**
```sql
FLUSH PRIVILEGES;
ALTER USER 'root'@'localhost' IDENTIFIED BY 'newpassword';
FLUSH PRIVILEGES;
exit;
```

**Step 5: Restart MySQL normally**
```bash
sudo killall mysqld
brew services start mysql
# or
sudo /usr/local/mysql/support-files/mysql.server start
```

**Step 6: Update db.properties**
```
db.password=newpassword
```

---

### Option 3: Create a New Database User (Easiest)

Create a dedicated user for the hospital app:

**Step 1: Connect to MySQL** (you'll need to know the root password)
```bash
mysql -u root -p
```

**Step 2: Create new user**
```sql
CREATE USER 'hospital_user'@'localhost' IDENTIFIED BY 'hospital123';
GRANT ALL PRIVILEGES ON hospital_db.* TO 'hospital_user'@'localhost';
FLUSH PRIVILEGES;
exit;
```

**Step 3: Update db.properties**
```
db.username=hospital_user
db.password=hospital123
```

---

### Option 4: Use MySQL Without Password (Not Recommended for Production)

**Step 1: Connect to MySQL**
```bash
mysql -u root -p
```

**Step 2: Remove password**
```sql
ALTER USER 'root'@'localhost' IDENTIFIED BY '';
FLUSH PRIVILEGES;
exit;
```

**Step 3: Update db.properties**
```
db.password=
```

---

## Quick Test

After updating `db.properties`, test the connection:

```bash
# Test MySQL connection
mysql -u root -p hospital_db -e "SHOW TABLES;"
```

If this works, restart the Tomcat server:
```bash
# Stop current server (Ctrl+C in the terminal running mvn tomcat7:run)
# Then restart:
mvn tomcat7:run
```

---

## Current Configuration

File: `src/main/resources/db.properties`

```properties
db.driver=com.mysql.cj.jdbc.Driver
db.url=jdbc:mysql://localhost:3306/hospital_db?useSSL=false&serverTimezone=UTC&allowPublicKeyRetrieval=true
db.username=root
db.password=          <-- UPDATE THIS LINE
```

---

## Need Help?

1. Check if MySQL is running: `brew services list | grep mysql`
2. Check MySQL version: `mysql --version`
3. Check if database exists: `mysql -u root -p -e "SHOW DATABASES;"`

Choose the option that works best for you and let me know if you need help!
