# Student Grade Tracker - Java Web Project

## Project Structure
```
StudentGradeTracker/
├── src/main/java/com/grade/
│   ├── Student.java              ← Model
│   ├── StudentDAO.java           ← Data store (ArrayList)
│   ├── AddStudentServlet.java    ← Add student controller
│   ├── DeleteStudentServlet.java ← Delete student controller
│   └── ViewStudentServlet.java   ← View students controller
├── src/main/webapp/
│   ├── index.jsp                 ← Add student form (Home page)
│   ├── students.jsp              ← View all students page
│   └── WEB-INF/
│       └── web.xml               ← Servlet mappings
└── pom.xml                       ← Maven dependencies
```

## How to Import in Eclipse

### Step 1 - Requirements
- Eclipse IDE for Enterprise Java Developers
- Apache Tomcat 10.x
- JDK 11 or higher

### Step 2 - Import Project
1. Open Eclipse
2. Go to File → Import
3. Select Maven → Existing Maven Projects
4. Click Browse → select the StudentGradeTracker folder
5. Click Finish

### Step 3 - Add Tomcat Server
1. Go to Window → Preferences → Server → Runtime Environments
2. Click Add → Apache Tomcat v10.0 → Next
3. Browse to your Tomcat installation folder → Finish

### Step 4 - Run the Project
1. Right-click the project in Project Explorer
2. Select Run As → Run on Server
3. Select your Tomcat server → Finish
4. Browser opens automatically

### Step 5 - Open in Browser
```
http://localhost:8080/StudentGradeTracker/
```

## Features
- Add student name and marks
- Auto-calculates grade (A+, A, B, C, D, F)
- View all students with progress bar
- Class statistics (total, average, passed, failed)
- Delete student with confirmation
- No database needed (uses ArrayList in memory)

## Grade Scale
| Marks  | Grade |
|--------|-------|
| 90-100 | A+    |
| 80-89  | A     |
| 70-79  | B     |
| 60-69  | C     |
| 50-59  | D     |
| 0-49   | F     |
