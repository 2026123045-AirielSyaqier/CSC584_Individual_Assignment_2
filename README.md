# CSC584 Individual Assignment 2 - Profile Management System

**Name:** Airiel Syaqier  
**Student ID:** 2026123045  

## About This Project
This is my Individual Assignment 2 for CSC584, upgraded from my Assignment 1 profile app. Instead of only displaying input temporarily, this version connects to a Java DB database (`StudentProfilesDB`) using JDBC so student profiles can be saved, viewed, searched, updated, and deleted. It is built with HTML, CSS, Java Servlet, JavaBean (`ProfileBean`), and JSP following the MVC structure.

## Features
- **Add Profile (`index.html` & `profile.jsp`)** – Fill in student details through the form, save them into the database, and view the saved profile page.
- **View All Profiles (`viewProfiles.jsp`)** – Displays all student records stored in the database in a table.
- **Search Profile** – Search for students using their Student ID or Name.
- **Edit Profile (`editProfile.jsp`)** – Update existing student details and save changes to the database.
- **Delete Profile** – Remove a student record from the database.
- **Filter Profiles** – Filter the profile list by Programme or Hobbies.

## Screenshots

### 1. Add Profile Form
![Add Profile Form](screenshots/form-input.png)

### 2. Saved Profile Page
![Saved Profile Page](screenshots/profile-saved.png)

### 3. View, Search & Filter Profiles
![View Profiles Page](screenshots/view-profiles.png)

### 4. Edit Profile Page
![Edit Profile Page](screenshots/edit-profile.png)
