<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
  <title>Student Grade Tracker</title>
  <style>
    * { box-sizing: border-box; margin: 0; padding: 0; font-family: Arial, sans-serif; }
    body {
      background: linear-gradient(135deg, #1a237e 0%, #1565c0 100%);
      min-height: 100vh;
      display: flex;
      justify-content: center;
      align-items: center;
    }
    .card {
      background: white;
      padding: 40px;
      border-radius: 16px;
      box-shadow: 0 8px 32px rgba(0,0,0,0.2);
      width: 420px;
    }
    .logo {
      text-align: center;
      margin-bottom: 8px;
      font-size: 40px;
    }
    h2 {
      color: #1a237e;
      margin-bottom: 6px;
      text-align: center;
      font-size: 22px;
    }
    .subtitle {
      text-align: center;
      color: #888;
      font-size: 13px;
      margin-bottom: 28px;
    }
    label {
      font-size: 13px;
      color: #555;
      display: block;
      margin-bottom: 6px;
      font-weight: bold;
    }
    input {
      width: 100%;
      padding: 11px 14px;
      border: 1.5px solid #ddd;
      border-radius: 8px;
      font-size: 15px;
      margin-bottom: 18px;
      transition: border 0.2s;
    }
    input:focus { outline: none; border-color: #1565c0; }
    button {
      width: 100%;
      padding: 13px;
      background: #1565c0;
      color: white;
      border: none;
      border-radius: 8px;
      font-size: 15px;
      font-weight: bold;
      cursor: pointer;
      transition: background 0.2s;
    }
    button:hover { background: #1a237e; }
    .view-link {
      display: block;
      text-align: center;
      margin-top: 16px;
      color: #1565c0;
      text-decoration: none;
      font-size: 14px;
      font-weight: bold;
    }
    .view-link:hover { text-decoration: underline; }
    .grade-info {
      margin-top: 24px;
      background: #f5f7ff;
      border-radius: 10px;
      padding: 14px;
    }
    .grade-info p {
      font-size: 12px;
      font-weight: bold;
      color: #1a237e;
      margin-bottom: 8px;
    }
    .grades {
      display: flex;
      gap: 6px;
      flex-wrap: wrap;
    }
    .badge {
      padding: 4px 10px;
      border-radius: 20px;
      font-size: 11px;
      font-weight: bold;
    }
    .gAP  { background:#e8f5e9; color:#2e7d32; }
    .gA   { background:#e3f2fd; color:#1565c0; }
    .gB   { background:#ede7f6; color:#4527a0; }
    .gC   { background:#fff8e1; color:#f57f17; }
    .gD   { background:#fff3e0; color:#e65100; }
    .gF   { background:#ffebee; color:#c62828; }
  </style>
</head>
<body>
  <div class="card">
    <div class="logo">🎓</div>
    <h2>Student Grade Tracker</h2>
    <p class="subtitle">Add a student and get their grade instantly</p>

    <form action="addStudent" method="post">
      <label>Student Name</label>
      <input type="text" name="name" placeholder="e.g. Ravi Kumar" required />

      <label>Marks (0 – 100)</label>
      <input type="number" name="marks" min="0" max="100"
             placeholder="e.g. 85" required />

      <button type="submit">➕ Add Student</button>
    </form>

    <a class="view-link" href="students">📋 View All Students →</a>

    <div class="grade-info">
      <p>📊 Grade Scale</p>
      <div class="grades">
        <span class="badge gAP">90-100 → A+</span>
        <span class="badge gA">80-89 → A</span>
        <span class="badge gB">70-79 → B</span>
        <span class="badge gC">60-69 → C</span>
        <span class="badge gD">50-59 → D</span>
        <span class="badge gF">0-49 → F</span>
      </div>
    </div>
  </div>
</body>
</html>
