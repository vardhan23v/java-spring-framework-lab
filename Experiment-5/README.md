# Experiment 5: Spring Boot RESTful API for Mobile Information

## 🎯 Aim
Develop a Spring Boot application that provides **RESTful APIs** for performing CRUD operations on **Mobile** information. The application should use **Spring Data JPA** and **Hibernate** for data access to a **MySQL** database that stores Mobile details such as model name, model number, device operating system, manufacturer, and country of origin. JSON may be considered as the return value of the API. Encapsulate error handling for situations such as record not found. Demonstrate the APIs using the **curl** command and the **Postman** API testing tool.

> The lab code stores `id`, `name` (model name), `model` (model number) and `osystem` (operating system) in the `mobile` table.

---

## 📁 Files in this folder

| File | Where it goes in the Spring Boot project |
|------|------------------------------------------|
| [`Mobile.java`](./Mobile.java) | `src/main/java/com/example/demo/` |
| [`MobileRepository.java`](./MobileRepository.java) | `src/main/java/com/example/demo/` |
| [`MobileManager.java`](./MobileManager.java) | `src/main/java/com/example/demo/` |
| [`AppController.java`](./AppController.java) | `src/main/java/com/example/demo/` |
| [`application.properties`](./application.properties) | `src/main/resources/` |
| [`schema.sql`](./schema.sql) | Run in the MySQL client |

---

## 🛠 Eclipse Setup

1. **File → New → Spring Starter Project**
   - Type: Maven, Java 17, package `com.example.demo`
   - Dependencies: **Spring Web**, **Spring Data JPA**, **MySQL Driver**
2. Copy the four Java files into `src/main/java/com/example/demo/`.
3. Edit `src/main/resources/application.properties` and add (change database name, username and password for your MySQL server):
   ```properties
   spring.datasource.url=jdbc:mysql://localhost:3306/spring
   spring.datasource.username=root
   spring.datasource.password=password
   ```

---

## 🗄 MySQL Server Database

- Logging in to mysql
  ```bash
  mysql -u student -p
  ```
  password: `student`
- Select the database for use
  ```sql
  use student;
  ```
- Create the table
  ```sql
  create table mobile (id integer(4) primary key auto_increment,
  name varchar(50), model varchar(50), osystem varchar(50));
  ```
- Describe the table schema
  ```sql
  desc mobile;
  ```
- Display all rows
  ```sql
  select * from mobile;
  ```

> Make sure the database name in `spring.datasource.url` matches the database where you created the `mobile` table (e.g. `jdbc:mysql://localhost:3306/student`).

---

## 📡 REST Endpoints

| Method | URL | Body | Response |
|--------|-----|------|----------|
| GET | `/mobile` | – | JSON list of all mobiles |
| GET | `/mobile/{id}` | – | `200 OK` + JSON, or `404 Not Found` |
| POST | `/mobile` | Mobile JSON | `200 OK` (record inserted) |
| PUT | `/mobile` | Mobile JSON with `id` | `200 OK` (record updated) |
| DELETE | `/mobile/{id}` | – | `200 OK`, or `404 Not Found` |

**Error handling:** `getMobile` catches `NoSuchElementException` (thrown by `findById(id).get()` when no row exists) and returns `404`. `deleteMobile` checks `manager.exists(id)` first and returns `404` if the record is missing.

---

## 🚀 Run & Test with curl

Start MySQL, then right-click the main class → **Run As → Spring Boot App** (server on port `8080`).

```bash
curl -X POST http://localhost:8080/mobile -H "Content-Type: application/json" -d '{"name":"Galaxy S24","model":2024,"osystem":"Android"}'
```

```bash
curl http://localhost:8080/mobile
```

```bash
curl -i http://localhost:8080/mobile/1
```

```bash
curl -X PUT http://localhost:8080/mobile -H "Content-Type: application/json" -d '{"id":1,"name":"Galaxy S24 Ultra","model":2024,"osystem":"Android"}'
```

```bash
curl -i -X DELETE http://localhost:8080/mobile/1
```

```bash
curl -i http://localhost:8080/mobile/999
```

Expected for the last one (record not found):
```text
HTTP/1.1 404
```

Sample `GET /mobile` response:
```json
[
  { "id": 1, "name": "Galaxy S24", "model": 2024, "osystem": "Android" }
]
```

---

## 🧪 Testing with Postman

1. Create a request, choose the method (GET / POST / PUT / DELETE) and enter the URL, e.g. `http://localhost:8080/mobile`.
2. For POST and PUT: **Body → raw → JSON** and paste the Mobile JSON.
3. Click **Send** and check the status code (200 / 404) and JSON response.
