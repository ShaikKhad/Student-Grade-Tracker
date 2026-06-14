<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="com.grade.StudentDAO, com.grade.Student, java.util.List" %>
<!DOCTYPE html>
<html>
<head>
  <title>All Students - Grade Tracker</title>
  <style>
    * { box-sizing: border-box; margin: 0; padding: 0; font-family: Arial, sans-serif; }
    body { background: #f0f4f8; padding: 30px; min-height: 100vh; }

    .header {
      display: flex;
      justify-content: space-between;
      align-items: center;
      margin-bottom: 24px;
    }
    .header h2 { color: #1a237e; font-size: 22px; }

    .add-btn {
      display: inline-block;
      padding: 10px 20px;
      background: #1565c0;
      color: white;
      border-radius: 8px;
      text-decoration: none;
      font-size: 14px;
      font-weight: bold;
    }
    .add-btn:hover { background: #1a237e; }

    .stats {
      display: flex;
      gap: 16px;
      margin-bottom: 24px;
    }
    .stat-card {
      background: white;
      border-radius: 10px;
      padding: 16px 24px;
      flex: 1;
      box-shadow: 0 2px 8px rgba(0,0,0,0.07);
      text-align: center;
    }
    .stat-card .num { font-size: 28px; font-weight: bold; color: #1565c0; }
    .stat-card .lbl { font-size: 12px; color: #888; margin-top: 4px; }

    table {
      width: 100%;
      border-collapse: collapse;
      background: white;
      border-radius: 12px;
      overflow: hidden;
      box-shadow: 0 2px 12px rgba(0,0,0,0.08);
    }
    th {
      background: #1a237e;
      color: white;
      padding: 14px 18px;
      text-align: left;
      font-size: 13px;
      text-transform: uppercase;
      letter-spacing: 0.05em;
    }
    td { padding: 13px 18px; border-bottom: 1px solid #f0f0f0; font-size: 14px; }
    tr:last-child td { border-bottom: none; }
    tr:hover td { background: #f5f8ff; }

    .grade-badge {
      display: inline-block;
      padding: 4px 14px;
      border-radius: 20px;
      font-size: 13px;
      font-weight: bold;
    }
    .AP { background: #e8f5e9; color: #2e7d32; }
    .A  { background: #e3f2fd; color: #1565c0; }
    .B  { background: #ede7f6; color: #4527a0; }
    .C  { background: #fff8e1; color: #f57f17; }
    .D  { background: #fff3e0; color: #e65100; }
    .F  { background: #ffebee; color: #c62828; }

    .marks-bar {
      display: flex;
      align-items: center;
      gap: 10px;
    }
    .bar-bg {
      flex: 1;
      height: 8px;
      background: #eee;
      border-radius: 4px;
      overflow: hidden;
    }
    .bar-fill {
      height: 100%;
      border-radius: 4px;
      background: #1565c0;
    }

    .del-btn {
      background: #ffebee;
      color: #c62828;
      border: 1px solid #ffcdd2;
      padding: 6px 14px;
      border-radius: 6px;
      cursor: pointer;
      font-size: 13px;
      font-weight: bold;
    }
    .del-btn:hover { background: #c62828; color: white; }

    .empty-state {
      text-align: center;
      padding: 60px 20px;
      color: #aaa;
    }
    .empty-state .icon { font-size: 48px; margin-bottom: 12px; }
    .empty-state p { font-size: 15px; }
  </style>
</head>
<body>

  <%
    List<Student> list = StudentDAO.getAllStudents();
    int total = list.size();
    int totalMarks = 0;
    for (Student s : list) totalMarks += s.getMarks();
    int avg = total > 0 ? totalMarks / total : 0;
    long passed = list.stream().filter(s -> s.getMarks() >= 50).count();
  %>

  <div class="header">
    <h2>🎓 Student Grade Tracker</h2>
    <a class="add-btn" href="index.jsp">➕ Add Student</a>
  </div>

  <div class="stats">
    <div class="stat-card">
      <div class="num"><%= total %></div>
      <div class="lbl">Total Students</div>
    </div>
    <div class="stat-card">
      <div class="num"><%= avg %></div>
      <div class="lbl">Class Average</div>
    </div>
    <div class="stat-card">
      <div class="num"><%= passed %></div>
      <div class="lbl">Passed</div>
    </div>
    <div class="stat-card">
      <div class="num"><%= total - passed %></div>
      <div class="lbl">Failed</div>
    </div>
  </div>

  <table>
    <tr>
      <th>#</th>
      <th>Name</th>
      <th>Marks</th>
      <th>Grade</th>
      <th>Action</th>
    </tr>

    <% if (list.isEmpty()) { %>
    <tr>
      <td colspan="5">
        <div class="empty-state">
          <div class="icon">📭</div>
          <p>No students added yet. <a href="index.jsp">Add one now</a></p>
        </div>
      </td>
    </tr>
    <% } else {
         for (Student s : list) {
           String gradeClass = s.getGrade().replace("+", "P");
    %>
    <tr>
      <td><%= s.getId() %></td>
      <td><strong><%= s.getName() %></strong></td>
      <td>
        <div class="marks-bar">
          <span style="min-width:30px"><%= s.getMarks() %></span>
          <div class="bar-bg">
            <div class="bar-fill" style="width:<%= s.getMarks() %>%"></div>
          </div>
        </div>
      </td>
      <td>
        <span class="grade-badge <%= gradeClass %>"><%= s.getGrade() %></span>
      </td>
      <td>
        <a href="deleteStudent?id=<%= s.getId() %>"
           onclick="return confirm('Delete <%= s.getName() %>?')">
          <button class="del-btn">🗑 Delete</button>
        </a>
      </td>
    </tr>
    <% } } %>
  </table>

</body>
</html>
