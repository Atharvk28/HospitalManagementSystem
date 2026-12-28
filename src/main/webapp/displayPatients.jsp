<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="java.util.Map" %>
<%@ page import="com.hospitalManagementSystem.model.Patient" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Patients List — Hospital Management System</title>
    <style>
        :root {
            --bg: #f4f7fa;
            --surface: #ffffff;
            --text: #162230;
            --muted: #5c6f82;
            --primary: #0f766e;
            --primary-dark: #115e59;
            --border: #dce4ec;
            --edit: #d97706;
            --delete: #dc2626;
        }

        * { box-sizing: border-box; margin: 0; padding: 0; }

        body {
            font-family: "Segoe UI", Roboto, Arial, sans-serif;
            background: var(--bg);
            color: var(--text);
            line-height: 1.5;
        }

        header {
            background: var(--surface);
            border-bottom: 1px solid var(--border);
            padding: 16px 32px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 16px;
            flex-wrap: wrap;
        }

        .brand {
            display: flex;
            align-items: center;
            gap: 12px;
            font-weight: 700;
            font-size: 1.15rem;
            color: var(--primary-dark);
        }

        .brand-badge {
            width: 36px;
            height: 36px;
            border-radius: 8px;
            background: var(--primary);
            color: #fff;
            display: grid;
            place-items: center;
            font-size: 1.1rem;
        }

        nav { display: flex; gap: 10px; flex-wrap: wrap; }

        nav a {
            text-decoration: none;
            color: var(--text);
            font-size: 0.92rem;
            font-weight: 500;
            padding: 8px 14px;
            border-radius: 6px;
            border: 1px solid transparent;
        }

        nav a:hover { background: #eef3f7; border-color: var(--border); }

        main { max-width: 1120px; margin: 36px auto; padding: 0 24px; }

        .panel {
            background: var(--surface);
            border: 1px solid var(--border);
            border-radius: 12px;
            padding: 24px;
        }

        .toolbar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            gap: 12px;
            flex-wrap: wrap;
            margin-bottom: 18px;
        }

        .toolbar h1 { font-size: 1.45rem; }

        .toolbar-right { display: flex; gap: 10px; flex-wrap: wrap; }

        .search-input {
            padding: 9px 12px;
            border: 1px solid var(--border);
            border-radius: 8px;
            font-size: 0.92rem;
            min-width: 220px;
        }

        .btn {
            text-decoration: none;
            padding: 9px 14px;
            border-radius: 8px;
            font-size: 0.9rem;
            font-weight: 600;
            border: 1px solid var(--border);
            display: inline-block;
        }

        .btn-primary {
            background: var(--primary);
            color: #fff;
            border-color: var(--primary);
        }

        .btn-primary:hover { background: var(--primary-dark); }

        .table-wrap { overflow-x: auto; }

        table {
            width: 100%;
            border-collapse: collapse;
            font-size: 0.93rem;
        }

        th, td {
            padding: 12px 14px;
            text-align: left;
            border-bottom: 1px solid var(--border);
            white-space: nowrap;
        }

        th {
            background: #f8fafc;
            color: var(--muted);
            font-size: 0.82rem;
            text-transform: uppercase;
            letter-spacing: 0.04em;
        }

        tr:hover td { background: #f9fbfd; }

        .actions { display: flex; gap: 8px; }

        .link-edit, .link-delete {
            text-decoration: none;
            font-size: 0.85rem;
            font-weight: 600;
            padding: 5px 10px;
            border-radius: 6px;
        }

        .link-edit { background: #fef3c7; color: var(--edit); }
        .link-delete { background: #fee2e2; color: var(--delete); }

        .empty {
            text-align: center;
            padding: 28px;
            color: var(--muted);
        }
    </style>
</head>
<body>

<header>
    <div class="brand">
        <div class="brand-badge">+</div>
        <span>Hospital Management System</span>
    </div>
    <nav>
        <a href="<%= request.getContextPath() %>/index.jsp">Home</a>
        <a href="<%= request.getContextPath() %>/addPatient.jsp">Add Patient</a>
        <a href="<%= request.getContextPath() %>/PatientServlet?action=list">View Patients</a>
        <a href="<%= request.getContextPath() %>/AppointmentServlet?action=list">Appointments</a>
    </nav>
</header>

<main>
    <section class="panel">
        <div class="toolbar">
            <h1>Patients Directory</h1>
            <div class="toolbar-right">
                <input type="text" id="searchBox" class="search-input" placeholder="Filter by name, ID, or contact...">
                <a class="btn btn-primary" href="<%= request.getContextPath() %>/addPatient.jsp">+ Add Patient</a>
            </div>
        </div>

        <%
            String mode = request.getParameter("mode");
            @SuppressWarnings("unchecked")
            List<Patient> patients = (List<Patient>) request.getAttribute("patientList");
        %>

        <div class="table-wrap">
            <table id="patientsTable">
                <thead>
                    <tr>
                        <th>patient id</th>
                        <th>name</th>
                        <th>age</th>
                        <th>gender</th>
                        <th>contact No.</th>
                        <th>address</th>
                        <th>Actions</th>
                    </tr>
                </thead>
                <tbody>
                <%
                    if (patients != null && !patients.isEmpty()) {
                        for (List<Patient> row : patients) {
                            int id = row.get("patient_id");
                            String name = String.valueOf(row.get("name"));
                            int age = row.get("age");
                            String gender = String.valueOf(row.get("gender"));
                            String contactNo = String.valueOf(row.get("contactNo"));
                            String address = String.valueOf(row.get("address"));
                %>
                    <tr>
                        <td><%= id %></td>
                        <td><%= name %></td>
                        <td><%= age %></td>
                        <td><%= gender %></td>
                        <td><%= contactNo %></td>
                        <td><%= address %></td>
                        <td>
                            <div class="actions">
                                <% if (!"delete".equals(mode)) { %>
                                    <a class="link-edit" href="<%= request.getContextPath() %>/PatientServlet?action=edit&id=<%= id %>">Edit</a>
                                <% } %>
                                <% if (!"edit".equals(mode)) { %>
                                    <a class="link-delete"
                                       href="<%= request.getContextPath() %>/PatientServlet?action=delete&id=<%= id %>"
                                       onclick="return confirm('Delete patient ID <%= id %>?');">Delete</a>
                                <% } %>
                            </div>
                        </td>
                    </tr>
                <%
                        }
                    } else {
                %>
                    <tr>
                        <td colspan="7" class="empty">No patient records found.</td>
                    </tr>
                <%
                    }
                %>
                </tbody>
            </table>
        </div>
    </section>
</main>

<script>
    document.getElementById("searchBox").addEventListener("input", function () {
        const q = this.value.toLowerCase().trim();
        const rows = document.querySelectorAll("#patientsTable tbody tr");
        rows.forEach(row => {
            const text = row.textContent.toLowerCase();
            row.style.display = text.includes(q) ? "" : "none";
        });
    });
</script>

</body>
</html>
