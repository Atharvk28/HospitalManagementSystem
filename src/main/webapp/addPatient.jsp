<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Add Patient — Hospital Management System</title>
    <style>
        body {
            font-family: "Segoe UI", Arial, sans-serif;
            background: #f4f7fa;
            color: #162230;
            margin: 0;
            padding: 32px;
        }
        .card {
            max-width: 680px;
            margin: 0 auto;
            background: #fff;
            border: 1px solid #dce4ec;
            border-radius: 12px;
            padding: 28px;
        }
        h1 { margin: 0 0 18px; font-size: 1.45rem; }
        .alert {
            padding: 10px 14px;
            border-radius: 8px;
            margin-bottom: 16px;
            font-size: 0.92rem;
            background: #fef2f2;
            color: #991b1b;
            border: 1px solid #fecaca;
        }
        .grid {
            display: grid;
            grid-template-columns: repeat(2, minmax(0, 1fr));
            gap: 14px;
        }
        .field { display: flex; flex-direction: column; gap: 6px; }
        .full { grid-column: 1 / -1; }
        label { font-size: 0.9rem; font-weight: 600; }
        input, select, textarea {
            padding: 10px 12px;
            border: 1px solid #dce4ec;
            border-radius: 8px;
            font-size: 0.95rem;
            font-family: inherit;
        }
        textarea { min-height: 84px; resize: vertical; }
        .actions {
            margin-top: 20px;
            display: flex;
            justify-content: flex-end;
            gap: 10px;
        }
        button, a.btn {
            padding: 10px 16px;
            border-radius: 8px;
            font-weight: 600;
            text-decoration: none;
            cursor: pointer;
            border: 1px solid #dce4ec;
        }
        button { background: #0f766e; color: #fff; border-color: #0f766e; }
        a.btn { background: #fff; color: #162230; }
        @media (max-width: 580px) { .grid { grid-template-columns: 1fr; } }
    </style>
</head>
<body>
    <div class="card">
        <h1>Add Patient</h1>

        <%
            String error = request.getParameter("error");
            if (error != null && !error.isBlank()) {
        %>
            <div class="alert"><%= error %></div>
        <%
            }
        %>

        <form action="<%= request.getContextPath() %>/CreatePatient" method="post" accept-charset="UTF-8">
            <input type="hidden" name="action" value="insert">
            <div class="grid">
                <div class="field">
                    <label for="full_name">Full Name *</label>
                    <input type="text" id="full_name" name="full_name" required>
                </div>
                <div class="field">
                    <label for="age">Age *</label>
                    <input type="number" id="age" name="age" min="0" max="130" required>
                </div>
                <div class="field">
                    <label for="gender">Gender *</label>
                    <select id="gender" name="gender" required>
                        <option value="">Select</option>
                        <option value="Male">Male</option>
                        <option value="Female">Female</option>
                        <option value="Other">Other</option>
                    </select>
                </div>
                <div class="field">
                    <label for="phone">Phone *</label>
                    <input type="tel" id="phone" name="phone" required>
                </div>
                <div class="field full">
                    <label for="address">Address *</label>
                    <input type="text" id="address" name="address" required>
                </div>
            </div>
            <div class="actions">
                <a class="btn" href="<%= request.getContextPath() %>/index.jsp">Home</a>
                <button type="submit">Save Patient</button>
            </div>
        </form>
    </div>
</body>
</html>
