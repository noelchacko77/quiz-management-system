# Online Quiz Application

A Java web application built with **Servlets, JSP, JDBC, and MySQL**. Students register, log in, browse quizzes by category, and attempt an admin-curated, timed quiz that's scored automatically — earning achievement badges along the way. Admins manage the question bank, build quizzes from it, define badges, and review every student's results.

## Tech Stack
- Java 11, Jakarta Servlets 5 / JSP
- JDBC + MySQL
- JSTL (for JSP `<c:forEach>`, `<c:if>`, etc.)
- HTML/CSS + vanilla JavaScript (quiz timer, form validation)
- Maven for build/dependency management
- Apache Tomcat 10+ (Jakarta EE 9+ namespace — see note below)

## Entities
| Entity | Purpose |
|---|---|
| **User** | A student or admin account (role-based) |
| **Category** | A subject area, e.g. Java, DBMS, Aptitude |
| **Question** | An MCQ belonging to a category, with 4 options + correct answer |
| **Quiz** | A named, timed assessment built from a curated set of questions |
| **QuizQuestion** | Join table mapping which questions belong to which quiz (many-to-many) |
| **Badge** | An achievement definition, unlocked at a minimum score percentage |
| **UserBadge** | Records that a student earned a badge, and from which quiz attempt |
| **Result** | A student's score for one quiz attempt |

## Project Structure
```
quizapp/
├── pom.xml
├── database/
│   └── schema.sql              -> run this first to create the DB
├── src/main/java/com/quizapp/
│   ├── model/                  -> User, Category, Question, Quiz, Badge, UserBadge, Result
│   ├── dao/                    -> DAO interfaces
│   ├── dao/impl/                -> JDBC implementations
│   ├── servlet/                -> all Servlets (register, login, quiz, admin, etc.)
│   ├── filter/                 -> AuthFilter (session/role guard)
│   └── util/DBConnection.java  -> JDBC connection helper
├── src/main/resources/
│   └── db.properties           -> DB URL / username / password
└── src/main/webapp/
    ├── WEB-INF/web.xml
    ├── index.jsp, login.jsp, register.jsp
    ├── student/                -> categories.jsp, quizzes.jsp, quiz.jsp, result.jsp
    ├── admin/                  -> dashboard.jsp, manage-questions.jsp, manage-quizzes.jsp,
    │                              manage-badges.jsp, view-results.jsp
    ├── css/style.css
    └── js/ (timer.js, validate.js)
```

## Setup

### 1. Create the database
Open MySQL and run:
```
mysql -u root -p < database/schema.sql
```
This creates the `quizapp` database, all 8 tables, one admin account, 3 categories, 15 sample questions, 3 ready-made quizzes (one per category, using those questions), and 3 badges (Bronze/Silver/Gold, unlocked at 50%/75%/90%).

**Default admin login:** `admin@quiz.com` / `admin123`

### 2. Configure the DB connection
Edit `src/main/resources/db.properties` and set your own MySQL username/password:
```
db.url=jdbc:mysql://localhost:3306/quizapp?useSSL=false&serverTimezone=UTC
db.username=root
db.password=your_mysql_password
```

### 3. Build the WAR
```
mvn clean package
```
This produces `target/QuizApplication.war`.

### 4. Deploy to Tomcat
Copy `QuizApplication.war` into Tomcat's `webapps/` folder (Tomcat 10 or newer — this project uses the `jakarta.*` namespace, not the older `javax.*` one). Start Tomcat, then visit:
```
http://localhost:8080/QuizApplication/
```

> **Using Tomcat 9 or older instead?** Those use `javax.servlet.*` rather than `jakarta.servlet.*`. You'd need to change the servlet-api dependency in `pom.xml` back to `javax.servlet:javax.servlet-api:4.0.1`, the JSTL dependencies to their `javax` equivalents, and update the `import jakarta.servlet...` lines in every servlet/filter to `import javax.servlet...`, plus the taglib URIs in the JSP files from `jakarta.tags.*` to `http://java.sun.com/jsp/jstl/core` etc.

### 5. Try it out
- **As a student:** register, log in, pick a category, pick one of its quizzes, and attempt it. Score 50%+ and you'll unlock your first badge.
- **As admin:** log in with the default admin account to add/edit questions, build new quizzes by selecting questions from the bank, define new badges, and view every student's results in one table.

## How the quiz flow works
Quizzes are no longer just "N random questions from a category" — an admin explicitly builds each quiz by picking specific questions from the shared bank (`quiz_questions` join table). When a student opens a quiz, that exact question set (in a freshly randomized order) is stored in their session. On submit, the server grades against that same set, so answers can never be tampered with from the browser, and grading always reflects exactly what the student was shown.

## How badges work
Every `Badge` has a `min_percentage`. Right after a quiz is graded, the app checks which badges the student's percentage newly qualifies for (`BadgeDAO.getEligibleBadges`) and awards any not already earned (`BadgeDAO.awardBadgeIfNew`), recording the result in `user_badges`. The result page shows a "New Badge Unlocked!" banner for anything earned on that attempt, and the student dashboard shows the full badge collection.

## Notes for your project report
- **Entities & relationships**: 8 total — `users`, `categories`, `questions`, `quizzes`, `quiz_questions` (M:N join), `badges`, `user_badges` (M:N join with extra attributes), `results`. This is a good talking point for demonstrating one-to-many and many-to-many relational design.
- **Validation**: `User.validate()` in the model layer + matching JS in `validate.js` (client-side is just for UX; the server always re-checks).
- **Interfaces**: `UserDAO`, `CategoryDAO`, `QuestionDAO`, `QuizDAO`, `BadgeDAO`, `ResultDAO` define the contracts; their `*Impl` classes hold the actual JDBC code — this is the DAO design pattern.
- **Transactions**: `QuizDAOImpl.addQuiz()`/`updateQuiz()` use manual commit/rollback (`setAutoCommit(false)`) since creating or editing a quiz touches two tables (`quizzes` and `quiz_questions`) that must stay in sync.
- **Security**: `AuthFilter` blocks direct access to `/student/*` and `/admin/*` for anyone without a valid session, and keeps students out of admin pages (and vice versa). Session ID is rotated on login to guard against session fixation. All SQL uses `PreparedStatement` to prevent SQL injection.
- **Session management**: 30-minute timeout, configured in both `web.xml` and `LoginServlet`.
- **Reporting**: `/admin/results` gives the admin a consolidated, on-screen report of every student's attempts, joined across `results`, `quizzes`, `categories`, and `users` — no external export, by design.
