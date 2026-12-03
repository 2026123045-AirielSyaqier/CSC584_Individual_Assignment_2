<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<jsp:useBean id="profile" class="com.csc584.profile.ProfileBean" scope="request" />
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Saved Profile | CSC584</title>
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
            <% if (request.getAttribute("statusMessage") != null) { %>
                <div class="alert-success"><%= request.getAttribute("statusMessage") %></div>
            <% } %>

            <h1>Student Profile Details</h1>
            <p class="subtitle">Record stored in <strong>StudentProfilesDB</strong>.</p>

            <div class="profile-detail">
                <div class="detail-row">
                    <div class="detail-label">Student ID</div>
                    <div class="detail-value">${profile.studentID}</div>
                </div>
                <div class="detail-row">
                    <div class="detail-label">Full Name</div>
                    <div class="detail-value">${profile.name}</div>
                </div>
                <div class="detail-row">
                    <div class="detail-label">Programme</div>
                    <div class="detail-value">${profile.programme}</div>
                </div>
                <div class="detail-row">
                    <div class="detail-label">Email</div>
                    <div class="detail-value">${profile.email}</div>
                </div>
                <div class="detail-row">
                    <div class="detail-label">Hobbies</div>
                    <div class="detail-value">${profile.hobbies}</div>
                </div>
                <div class="detail-row">
                    <div class="detail-label">Introduction</div>
                    <div class="detail-value">${profile.introduction}</div>
                </div>
            </div>

            <div class="button-group">
                <a href="ProfileServlet?action=list" class="btn btn-primary">View All Profiles</a>
                <a href="index.html" class="btn btn-secondary">Register Another Profile</a>
            </div>
        </div>
    </div>
</body>
</html>