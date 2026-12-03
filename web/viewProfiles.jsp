<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="com.csc584.profile.ProfileBean" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>All Student Profiles | CSC584</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <nav class="navbar">
        <div class="brand">Student Profile Management</div>
        <div class="nav-links">
            <a href="index.html">Add Profile</a>
            <a href="ProfileServlet?action=list" class="active">View All Profiles</a>
        </div>
    </nav>

    <div class="container-wide">
        <div class="card">
            <% if ("deleted".equals(request.getParameter("msg"))) { %>
                <div class="alert-success">Profile record has been deleted.</div>
            <% } %>

            <h1>Student Profiles Directory</h1>
            <p class="subtitle">Search, filter, update, or remove stored student profiles.</p>

            <%
                String searchVal = request.getParameter("search") != null ? request.getParameter("search") : "";
                String progVal = request.getParameter("programme") != null ? request.getParameter("programme") : "";
                String hobbyVal = request.getParameter("hobby") != null ? request.getParameter("hobby") : "";
                List<String> programmeList = (List<String>) request.getAttribute("programmeList");
                List<ProfileBean> profiles = (List<ProfileBean>) request.getAttribute("profiles");
            %>

            <form action="ProfileServlet" method="GET" class="filter-bar">
                <input type="hidden" name="action" value="list">

                <div>
                    <label for="search">Search (Student ID or Name)</label>
                    <input type="text" id="search" name="search" value="<%= searchVal %>" placeholder="Search ID or name...">
                </div>

                <div>
                    <label for="programme">Filter by Programme</label>
                    <select id="programme" name="programme">
                        <option value="">All Programmes</option>
                        <% if (programmeList != null) {
                            for (String prog : programmeList) { %>
                                <option value="<%= prog %>" <%= prog.equals(progVal) ? "selected" : "" %>><%= prog %></option>
                        <%  }
                        } %>
                    </select>
                </div>

                <div>
                    <label for="hobby">Filter by Hobby</label>
                    <input type="text" id="hobby" name="hobby" value="<%= hobbyVal %>" placeholder="e.g., Coding">
                </div>

                <div class="filter-actions">
                    <button type="submit" class="btn btn-primary">Apply</button>
                    <a href="ProfileServlet?action=list" class="btn btn-secondary">Reset</a>
                </div>
            </form>

            <div class="table-wrapper">
                <table>
                    <thead>
                        <tr>
                            <th>Student ID</th>
                            <th>Name</th>
                            <th>Programme</th>
                            <th>Email</th>
                            <th>Hobbies</th>
                            <th>Introduction</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% if (profiles != null && !profiles.isEmpty()) {
                            for (ProfileBean p : profiles) { %>
                                <tr>
                                    <td><strong><%= p.getStudentID() %></strong></td>
                                    <td><%= p.getName() %></td>
                                    <td><%= p.getProgramme() %></td>
                                    <td><%= p.getEmail() %></td>
                                    <td><%= p.getHobbies() != null ? p.getHobbies() : "-" %></td>
                                    <td><%= p.getIntroduction() != null ? p.getIntroduction() : "-" %></td>
                                    <td>
                                        <div class="action-cell">
                                            <a href="ProfileServlet?action=edit&studentID=<%= p.getStudentID() %>" class="btn btn-edit">Edit</a>
                                            <a href="ProfileServlet?action=delete&studentID=<%= p.getStudentID() %>"
                                               class="btn btn-delete"
                                               onclick="return confirm('Delete profile for <%= p.getName() %> (<%= p.getStudentID() %>)?');">Delete</a>
                                        </div>
                                    </td>
                                </tr>
                        <%  }
                        } else { %>
                            <tr>
                                <td colspan="7" class="empty-state">No student profiles found matching your criteria.</td>
                            </tr>
                        <% } %>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</body>
</html>