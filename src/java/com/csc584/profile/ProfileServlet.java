package com.csc584.profile;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet(name = "ProfileServlet", urlPatterns = {"/ProfileServlet"})
public class ProfileServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        String action = request.getParameter("action");
        if (action == null || action.trim().isEmpty()) {
            action = "list";
        }

        try {
            switch (action) {
                case "edit":
                    showEditForm(request, response);
                    break;
                case "delete":
                    deleteProfile(request, response);
                    break;
                case "list":
                default:
                    listProfiles(request, response);
                    break;
            }
        } catch (SQLException e) {
            throw new ServletException("Database error in GET request: " + e.getMessage(), e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        String action = request.getParameter("action");
        if (action == null || action.trim().isEmpty()) {
            action = "insert";
        }

        try {
            if ("update".equals(action)) {
                updateProfile(request, response);
            } else {
                insertProfile(request, response);
            }
        } catch (SQLException e) {
            throw new ServletException("Database error in POST request: " + e.getMessage(), e);
        }
    }

    private void insertProfile(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, ServletException, IOException {
        ProfileBean profile = extractBeanFromRequest(request);

        String sql = "INSERT INTO Profile (studentID, name, programme, email, hobbies, introduction) VALUES (?, ?, ?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, profile.getStudentID());
            ps.setString(2, profile.getName());
            ps.setString(3, profile.getProgramme());
            ps.setString(4, profile.getEmail());
            ps.setString(5, profile.getHobbies());
            ps.setString(6, profile.getIntroduction());
            ps.executeUpdate();
        }

        request.setAttribute("profile", profile);
        request.setAttribute("statusMessage", "Profile successfully saved to the database!");
        request.getRequestDispatcher("profile.jsp").forward(request, response);
    }

    private void updateProfile(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, ServletException, IOException {
        ProfileBean profile = extractBeanFromRequest(request);

        String sql = "UPDATE Profile SET name = ?, programme = ?, email = ?, hobbies = ?, introduction = ? WHERE studentID = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, profile.getName());
            ps.setString(2, profile.getProgramme());
            ps.setString(3, profile.getEmail());
            ps.setString(4, profile.getHobbies());
            ps.setString(5, profile.getIntroduction());
            ps.setString(6, profile.getStudentID());
            ps.executeUpdate();
        }

        request.setAttribute("profile", profile);
        request.setAttribute("statusMessage", "Profile successfully updated!");
        request.getRequestDispatcher("profile.jsp").forward(request, response);
    }

    private void deleteProfile(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, IOException {
        String studentID = request.getParameter("studentID");
        if (studentID != null && !studentID.trim().isEmpty()) {
            String sql = "DELETE FROM Profile WHERE studentID = ?";
            try (Connection conn = DBConnection.getConnection();
                 PreparedStatement ps = conn.prepareStatement(sql)) {
                ps.setString(1, studentID.trim());
                ps.executeUpdate();
            }
        }
        response.sendRedirect("ProfileServlet?action=list&msg=deleted");
    }

    private void showEditForm(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, ServletException, IOException {
        String studentID = request.getParameter("studentID");
        ProfileBean profile = null;

        String sql = "SELECT * FROM Profile WHERE studentID = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, studentID);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    profile = mapRowToBean(rs);
                }
            }
        }

        if (profile != null) {
            request.setAttribute("profile", profile);
            request.getRequestDispatcher("editProfile.jsp").forward(request, response);
        } else {
            response.sendRedirect("ProfileServlet?action=list");
        }
    }

    private void listProfiles(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, ServletException, IOException {
        String search = request.getParameter("search");
        String filterProgramme = request.getParameter("programme");
        String filterHobby = request.getParameter("hobby");

        StringBuilder sql = new StringBuilder("SELECT * FROM Profile WHERE 1=1");
        List<String> params = new ArrayList<>();

        // Option A: Search by Student ID or Name
        if (search != null && !search.trim().isEmpty()) {
            sql.append(" AND (LOWER(studentID) LIKE ? OR LOWER(name) LIKE ?)");
            String keyword = "%" + search.trim().toLowerCase() + "%";
            params.add(keyword);
            params.add(keyword);
        }

        // Option D: Filter by Programme
        if (filterProgramme != null && !filterProgramme.trim().isEmpty()) {
            sql.append(" AND LOWER(programme) LIKE ?");
            params.add("%" + filterProgramme.trim().toLowerCase() + "%");
        }

        // Option D: Filter by Hobbies
        if (filterHobby != null && !filterHobby.trim().isEmpty()) {
            sql.append(" AND LOWER(hobbies) LIKE ?");
            params.add("%" + filterHobby.trim().toLowerCase() + "%");
        }

        sql.append(" ORDER BY name ASC");

        List<ProfileBean> profiles = new ArrayList<>();
        List<String> programmeList = new ArrayList<>();

        try (Connection conn = DBConnection.getConnection()) {
            try (PreparedStatement ps = conn.prepareStatement(sql.toString())) {
                for (int i = 0; i < params.size(); i++) {
                    ps.setString(i + 1, params.get(i));
                }
                try (ResultSet rs = ps.executeQuery()) {
                    while (rs.next()) {
                        profiles.add(mapRowToBean(rs));
                    }
                }
            }

            try (PreparedStatement psProg = conn.prepareStatement("SELECT DISTINCT programme FROM Profile ORDER BY programme ASC");
                 ResultSet rsProg = psProg.executeQuery()) {
                while (rsProg.next()) {
                    programmeList.add(rsProg.getString("programme"));
                }
            }
        }

        request.setAttribute("profiles", profiles);
        request.setAttribute("programmeList", programmeList);
        request.getRequestDispatcher("viewProfiles.jsp").forward(request, response);
    }

    private ProfileBean extractBeanFromRequest(HttpServletRequest request) {
        return new ProfileBean(
                request.getParameter("studentID").trim(),
                request.getParameter("name").trim(),
                request.getParameter("programme").trim(),
                request.getParameter("email").trim(),
                request.getParameter("hobbies") != null ? request.getParameter("hobbies").trim() : "",
                request.getParameter("introduction") != null ? request.getParameter("introduction").trim() : ""
        );
    }

    private ProfileBean mapRowToBean(ResultSet rs) throws SQLException {
        return new ProfileBean(
                rs.getString("studentID"),
                rs.getString("name"),
                rs.getString("programme"),
                rs.getString("email"),
                rs.getString("hobbies"),
                rs.getString("introduction")
        );
    }
}