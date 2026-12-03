# Experiment 3 — Student CRUD (JSP + JDBC + MySQL)

This folder contains two versions:
- **`easy-version/`** — Single-page CRUD (`student.jsp` + `studentDAO.java`) *(Recommended for exam)*
- **`original-version/`** — Multi-page CRUD (`addStudent.jsp`, `viewStudents.jsp`, `updateStudent.jsp`, `deleteStudent.jsp`, `StudentDAO.java`, `DBConnection.java`, `Student.java`, `schema.sql`)

---

## 1. MySQL Database Setup (Run Once)

Open MySQL (`mysql -u root -p`) and run:

```sql
CREATE DATABASE IF NOT EXISTS student;
USE student;

CREATE TABLE IF NOT EXISTS students (
    roll_no INT PRIMARY KEY,
    name    VARCHAR(100),
    email   VARCHAR(100),
    age     INT
);
```

> **Note:** Check the MySQL password in `studentDAO.java` (`pass = "root123"`). Change it to match your local MySQL `root` password.

---

## 2. How to Create & Run `easy-version` in Eclipse

1. **Create Project:**
   - **File → New → Dynamic Web Project**
   - Project name: `StudentCRUD`
   - Target runtime: **Apache Tomcat v9.0**
   - Dynamic web module version: **4.0**
   - Click **Finish**.

2. **Add MySQL Connector JAR:**
   - Copy `mysql-connector-j-26.10.0.jar` (from `mysql-connector-j-26.10.0/`) into:
     `src/main/webapp/WEB-INF/lib/`

3. **Create Java Package & `StudentDAO.java`:**
   - Right-click `src/main/java` → **New → Package** → `com.student.dao`
   - Right-click `com.student.dao` → **New → Class** → `StudentDAO`
   - Paste the contents of `easy-version/studentDAO.java` into `StudentDAO.java`.
   - Update `user` and `pass` if needed.

4. **Create `student.jsp`:**
   - Right-click `src/main/webapp` → **New → JSP File** → `student.jsp`
   - Paste the contents of `easy-version/student.jsp` into `student.jsp`.

5. **Run on Tomcat:**
   - Right-click `student.jsp` → **Run As → Run on Server** → **Apache Tomcat v9.0 Server** → **Finish**.
   - Open in browser: `http://localhost:8080/StudentCRUD/student.jsp`
