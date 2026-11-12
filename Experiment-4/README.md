# Experiment 4: Spring Boot + Thymeleaf CRUD on Book Information

## 🎯 Aim
Develop a web application using **Spring Boot** to perform CRUD operations on **Book** information. The application should use **Thymeleaf** for the view layer, **Spring MVC** for the controller layer, **Spring Data JPA** and **Hibernate** for data access, and **MySQL** as the database. The application should manage book attributes such as title, authors, edition, publication and price.

> The lab code stores `id`, `name` (title), `author` and `price` in the `book` table.

---

## 📁 Files in this folder

| File | Where it goes in the Spring Boot project |
|------|------------------------------------------|
| [`Book.java`](./Book.java) | `src/main/java/com/example/demo/` |
| [`BookRepository.java`](./BookRepository.java) | `src/main/java/com/example/demo/` |
| [`BookManager.java`](./BookManager.java) | `src/main/java/com/example/demo/` |
| [`AppController.java`](./AppController.java) | `src/main/java/com/example/demo/` |
| [`application.properties`](./application.properties) | `src/main/resources/` |
| [`templates/index.html`](./templates/index.html) | `src/main/resources/templates/` |
| [`templates/create_book_form.html`](./templates/create_book_form.html) | `src/main/resources/templates/` |
| [`templates/edit_form.html`](./templates/edit_form.html) | `src/main/resources/templates/` |
| [`schema.sql`](./schema.sql) | Run in the MySQL client |

---

## 🛠 Eclipse Setup

1. **File → New → Spring Starter Project**
   - Type: Maven, Java 17, package `com.example.demo`
   - Dependencies: **Spring Web**, **Thymeleaf**, **Spring Data JPA**, **MySQL Driver**
2. Copy the four Java files into `src/main/java/com/example/demo/`.
3. Copy the three HTML files into `src/main/resources/templates/`.
4. Edit `src/main/resources/application.properties` and add (change database name, username and password for your MySQL server):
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
  create table book (id integer(4) primary key auto_increment,
  name varchar(50), author varchar(50), price integer(5));
  ```
- Describe the table schema
  ```sql
  desc book;
  ```
- Display all rows
  ```sql
  select * from book;
  ```

> Make sure the database name in `spring.datasource.url` matches the database where you created the `book` table (e.g. `jdbc:mysql://localhost:3306/student`).

---

## 🚀 Run

1. Start MySQL.
2. Right-click the main class (e.g. `DemoApplication.java`) → **Run As → Spring Boot App**.
3. Open `http://localhost:8080/`.
4. Click **Create New Book**, enter Name / Author / Price and **Save**. Use **Edit** and **Delete** on each row.

---

## 🔍 How it works

| URL | Method | Controller method | View |
|-----|--------|-------------------|------|
| `/` | GET | `showHomePage` – puts `booklist` in the model | `index.html` |
| `/new` | GET | `showCreatePage` | `create_book_form.html` |
| `/save` | POST | `saveBook(@ModelAttribute Book book)` → `redirect:/` | – |
| `/edit/{id}` | GET | `editBook` – puts the book in the model as `staff` | `edit_form.html` |
| `/delete/{id}` | GET | `deleteBook` → `redirect:/` | – |

- `Book` is a JPA `@Entity`; `id` is auto-generated (`GenerationType.IDENTITY`).
- `BookRepository extends JpaRepository<Book, Long>` gives `findAll`, `findById`, `save`, `deleteById` without any SQL.
- `BookManager` (`@Service`) wraps the repository and is `@Autowired` into the controller.
- `edit_form.html` uses `th:object="${staff}"` — this name must match the model attribute name used in `editBook`.

---

## 🧪 Expected Output

```text
                    Book List
               Create New Book
+----+--------------+-----------------+-------+-------------+
| ID | Name         | Author          | Price | Action      |
+----+--------------+-----------------+-------+-------------+
| 1  | Java Basics  | Herbert Schildt | 650   | Edit Delete |
+----+--------------+-----------------+-------+-------------+
```
