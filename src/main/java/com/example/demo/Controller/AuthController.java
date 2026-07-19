package com.example.demo.Controller;

import java.time.LocalDate;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import com.example.demo.Model.Course;
import com.example.demo.Model.Student;
import com.example.demo.Model.User;
import com.example.demo.Service.CourseService;
import com.example.demo.Service.StudentService;
import com.example.demo.Service.UserService;

import jakarta.servlet.http.HttpSession;

@Controller
public class AuthController {

    @Autowired
    private UserService userService;

    @Autowired
    private StudentService studentService;

    @Autowired
    private CourseService courseService;

    // ===========================
    // Login Page
    // ===========================

    @GetMapping("/login")
    public String loginPage() {
        return "login";
    }

    // ===========================
    // Register Page
    // ===========================

    @GetMapping("/register")
    public String registerPage(Model model) {

        model.addAttribute("courses", courseService.getAllCourses());

        return "register";
    }

    // ===========================
    // Student Registration
    // ===========================

    @PostMapping("/register")
    public String registerStudent(

            @RequestParam String name,
            @RequestParam String rollNo,
            @RequestParam String phone,
            @RequestParam String department,
            @RequestParam Double marks,
            @RequestParam String dateOfBirth,

            @RequestParam String username,
            @RequestParam String password,
            @RequestParam String email,

            @RequestParam Long courseId,

            Model model) {

        // Username Exists
        if (userService.existsByUsername(username)) {

            model.addAttribute("error", "Username already exists");
            model.addAttribute("courses", courseService.getAllCourses());

            return "register";
        }

        // Email Exists
        if (userService.existsByEmail(email)) {

            model.addAttribute("error", "Email already exists");
            model.addAttribute("courses", courseService.getAllCourses());

            return "register";
        }

        // Roll Number Exists
        if (studentService.existsByRollNo(rollNo)) {

            model.addAttribute("error", "Roll Number already exists");
            model.addAttribute("courses", courseService.getAllCourses());

            return "register";
        }

        Course course = courseService.getCourseById(courseId);

        if (course == null) {

            model.addAttribute("error", "Invalid Course");
            model.addAttribute("courses", courseService.getAllCourses());

            return "register";
        }

        // Create User
        User user = new User();

        user.setUsername(username);
        user.setPassword(password);
        user.setEmail(email);
        user.setRole(User.Role.STUDENT);

        userService.saveUser(user);

        // Create Student
        Student student = new Student();

        student.setName(name);
        student.setRollNo(rollNo);
        student.setPhone(phone);
        student.setDepartment(department);
        student.setMarks(marks);
        student.setDateOfBirth(LocalDate.parse(dateOfBirth));

        student.setUser(user);
        student.setCourse(course);

        studentService.saveStudent(student);

        return "redirect:/login";
    }

    // ===========================
    // Login
    // ===========================
    @PostMapping("/login")
    public String login(@RequestParam String username,
                        @RequestParam String password,
                        HttpSession session) {

        User user = userService.login(username, password);

        if (user == null) {
            session.setAttribute("error", "Invalid Username or Password");
            return "login";
        }

        session.setAttribute("user", user);

        // Login user's name
        session.setAttribute("loginName", user.getUsername());
        // जर User मध्ये name field असेल तर:
        // session.setAttribute("loginName", user.getName());

        if (user.getRole() == User.Role.ADMIN) {
            return "redirect:/admin-dashboard";
        } else {
            return "redirect:/student-dashboard";
        }
    }
    // ===========================
    // Forgot Password
    // ===========================

    @GetMapping("/forgot-password")
    public String forgotPasswordPage() {

        return "forgot-password";
    }

    @PostMapping("/forgot-password")
    public String forgotPassword(
            @RequestParam String username,
            @RequestParam String newPassword,
            HttpSession session) {

        boolean updated = userService.updatePassword(username, newPassword);

        if (updated) {

            session.setAttribute("success", "Password Updated Successfully");

            return "redirect:/login";
        }

        session.setAttribute("error", "User Not Found");

        return "forgot-password";
    }

    
    
    // ===========================
    // Logout
    // ===========================

    @GetMapping("/logout")
    public String logout(HttpSession session) {

        session.invalidate();

        return "redirect:/login";
    }

}