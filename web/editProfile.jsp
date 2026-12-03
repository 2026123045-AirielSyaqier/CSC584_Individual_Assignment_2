<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<jsp:useBean id="profile" class="com.csc584.profile.ProfileBean" scope="request" />
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Edit Student Profile | CSC584</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <nav class="navbar">
        <div class="brand">Student Profile Management</div>
        <div class="nav-links">
            <a href="index.html">Add Profile</a>
            <a href="ProfileServlet?action=list">View All Profiles</a>
        </div>
    </nav>

    <div class="container">
        <div class="card">
            <h1>Edit Student Profile</h1>
            <p class="subtitle">Update the student's details below and click Save Changes.</p>

            <form action="ProfileServlet" method="POST">
                <input type="hidden" name="action" value="update">

                <div class="form-group">
                    <label for="studentID">Student ID (Primary Key)</label>
                    <input type="text" id="studentID" name="studentID" value="${profile.studentID}" readonly>
                </div>

                <div class="form-group">
                    <label for="name">Full Name *</label>
                    <input type="text" id="name" name="name" maxlength="100" value="${profile.name}" required>
                </div>

                <div class="form-group">
                    <label for="programme">Programme *</label>
                    <input type="text" id="programme" name="programme" maxlength="100" value="${profile.programme}" required>
                </div>

                <div class="form-group">
                    <label for="email">Email Address *</label>
                    <input type="email" id="email" name="email" maxlength="100" value="${profile.email}" required>
                </div>

                <div class="form-group">
                    <label for="hobbies">Hobbies</label>
                    <input type="text" id="hobbies" name="hobbies" maxlength="255" value="${profile.hobbies}">
                </div>

                <div class="form-group">
                    <label for="introduction">Self Introduction</label>
                    <textarea id="introduction" name="introduction" maxlength="500">${profile.introduction}</textarea>
                </div>

                <div class="button-group">
                    <button type="submit" class="btn btn-primary">Save Changes</button>
                    <a href="ProfileServlet?action=list" class="btn btn-secondary">Cancel</a>
                </div>
            </form>
        </div>
    </div>
</body>
</html>