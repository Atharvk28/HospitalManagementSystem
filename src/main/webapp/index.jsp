<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Hospital Management System — CRUD Portal</title>
    <link src="style.css">
    <style type="text/css">
    	@charset "UTF-8";

        :root {
            --bg: #f4f7fa;
            --surface: #ffffff;
            --text: #162230;
            --muted: #5c6f82;
            --primary: #0f766e;
            --primary-dark: #115e59;
            --border: #dce4ec;
            --create: #0d9488;
            --read: #2563eb;
            --update: #d97706;
            --delete: #dc2626;
        }

        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
        }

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

        nav {
            display: flex;
            gap: 10px;
            flex-wrap: wrap;
        }

        nav a {
            text-decoration: none;
            color: var(--text);
            font-size: 0.92rem;
            font-weight: 500;
            padding: 8px 14px;
            border-radius: 6px;
            border: 1px solid transparent;
        }

        nav a:hover {
            background: #eef3f7;
            border-color: var(--border);
        }

        main {
            max-width: 1040px;
            margin: 40px auto;
            padding: 0 24px;
        }

        .hero {
            background: var(--surface);
            border: 1px solid var(--border);
            border-radius: 12px;
            padding: 28px;
            margin-bottom: 28px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            gap: 24px;
            flex-wrap: wrap;
        }

        .hero h1 {
            font-size: 1.65rem;
            margin-bottom: 6px;
        }

        .hero p {
            color: var(--muted);
            font-size: 0.96rem;
        }

        .quick-lookup {
            display: flex;
            gap: 8px;
            flex-wrap: wrap;
        }

        .quick-lookup input {
            padding: 10px 12px;
            border: 1px solid var(--border);
            border-radius: 8px;
            font-size: 0.95rem;
            width: 190px;
        }

        .quick-lookup button {
            padding: 10px 16px;
            background: var(--primary);
            color: #fff;
            border: none;
            border-radius: 8px;
            font-weight: 600;
            cursor: pointer;
        }

        .quick-lookup button:hover {
            background: var(--primary-dark);
        }

        .grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(225px, 1fr));
            gap: 18px;
            margin-bottom: 28px;
        }

        .card {
            background: var(--surface);
            border: 1px solid var(--border);
            border-radius: 12px;
            padding: 22px;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
            gap: 16px;
            text-decoration: none;
            color: inherit;
            transition: transform 0.15s ease, box-shadow 0.15s ease;
        }

        .card:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 20px rgba(22, 34, 48, 0.06);
        }

        .tag {
            display: inline-block;
            font-size: 0.75rem;
            font-weight: 700;
            letter-spacing: 0.04em;
            text-transform: uppercase;
            padding: 4px 8px;
            border-radius: 999px;
            width: fit-content;
            margin-bottom: 10px;
        }

        .tag.create { background: #ccfbf1; color: var(--create); }
        .tag.read   { background: #dbeafe; color: var(--read); }
        .tag.update { background: #fef3c7; color: var(--update); }
        .tag.delete { background: #fee2e2; color: var(--delete); }

        .card h2 {
            font-size: 1.15rem;
            margin-bottom: 6px;
        }

        .card p {
            color: var(--muted);
            font-size: 0.9rem;
        }

        .card-cta {
            font-size: 0.9rem;
            font-weight: 600;
            color: var(--primary-dark);
        }

        .secondary-bar {
            background: var(--surface);
            border: 1px solid var(--border);
            border-radius: 12px;
            padding: 18px 24px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            flex-wrap: wrap;
            gap: 12px;
        }

        .secondary-bar span {
            color: var(--muted);
            font-size: 0.92rem;
        }

        .secondary-links {
            display: flex;
            gap: 10px;
            flex-wrap: wrap;
        }

        .btn-outline {
            text-decoration: none;
            color: var(--text);
            border: 1px solid var(--border);
            padding: 8px 14px;
            border-radius: 8px;
            font-size: 0.9rem;
            font-weight: 500;
        }

        .btn-outline:hover {
            background: #eef3f7;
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
    <section class="hero">
        <div>
            <h1>Patient CRUD Operations Portal</h1>
            <p>Select an operation below to navigate to the corresponding JSP form or JDBC servlet.</p>
        </div>

        <!-- Optional: Jump straight to Edit/Delete by Patient ID -->
        <form class="quick-lookup" action="<%= request.getContextPath() %>/PatientServlet" method="get">
            <input type="hidden" name="action" value="edit">
            <input type="number" name="id" min="1" placeholder="Patient ID (e.g. 101)" required>
            <button type="submit">Load Record</button>
        </form>
    </section>

    <section class="grid">
        <a class="card" href="<%= request.getContextPath() %>/addPatient.jsp">
            <div>
                <span class="tag create">Create</span>
                <h2>Add Patient</h2>
                <p>Insert a new patient record into the <code>patients</code> table.</p>
            </div>
            <span class="card-cta">Open Insert Form &rarr;</span>
        </a>

        <a class="card" href="<%= request.getContextPath() %>/PatientServlet?action=list">
            <div>
                <span class="tag read">Read</span>
                <h2>View All Patients</h2>
                <p>List, search, and inspect existing patient rows from MySQL.</p>
            </div>
            <span class="card-cta">View Records &rarr;</span>
        </a>

        <a class="card" href="<%= request.getContextPath() %>/PatientServlet?action=list&mode=edit">
            <div>
                <span class="tag update">Update</span>
                <h2>Update Patient</h2>
                <p>Pick a patient record to modify contact, age, or diagnosis details.</p>
            </div>
            <span class="card-cta">Select to Edit &rarr;</span>
        </a>

        <a class="card" href="<%= request.getContextPath() %>/PatientServlet?action=list&mode=delete">
            <div>
                <span class="tag delete">Delete</span>
                <h2>Delete Patient</h2>
                <p>Remove a patient record safely after confirming the ID.</p>
            </div>
            <span class="card-cta">Select to Remove &rarr;</span>
        </a>
    </section>

    <section class="secondary-bar">
        <span>Secondary table module</span>
        <div class="secondary-links">
            <a class="btn-outline" href="<%= request.getContextPath() %>/addAppointment.jsp">Book Appointment</a>
            <a class="btn-outline" href="<%= request.getContextPath() %>/AppointmentServlet?action=list">Manage Appointments</a>
        </div>
    </section>
</main>

</body>
</html>
