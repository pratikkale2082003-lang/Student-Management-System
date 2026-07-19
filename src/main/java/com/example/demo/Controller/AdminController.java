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
public class AdminController {

    @Autowired
    private StudentService studentService;

    @Autowired
    private CourseService courseService;

    @Autowired
    private UserService userService;

    // ===========================
    // Admin Dashboard
    // ===========================

    @GetMapping("/admin-dashboard")
    public String adminDashboard(HttpSession session) {

        User user = (User) session.getAttribute("user");

        if (user == null || user.getRole() != User.Role.ADMIN) {
            return "redirect:/login";
        }

        return "admin-dashboard";
    }

    // ===========================
    // Add Student (form)
    // ===========================

    @GetMapping("/add-student")
    public String addStudentForm(Model model) {

        model.addAttribute("courses", courseService.getAllCourses());

        return "add-student";
    }

    // ===========================
    // Add Student (save)
    // ===========================

    @PostMapping("/add-student")
    public String addStudent(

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

        if (userService.existsByUsername(username)) {

            model.addAttribute("error", "Username already exists");
            model.addAttribute("courses", courseService.getAllCourses());

            return "add-student";
        }

        if (userService.existsByEmail(email)) {

            model.addAttribute("error", "Email already exists");
            model.addAttribute("courses", courseService.getAllCourses());

            return "add-student";
        }

        if (studentService.existsByRollNo(rollNo)) {

            model.addAttribute("error", "Roll Number already exists");
            model.addAttribute("courses", courseService.getAllCourses());

            return "add-student";
        }

        Course course = courseService.getCourseById(courseId);

        if (course == null) {

            model.addAttribute("error", "Invalid Course");
            model.addAttribute("courses", courseService.getAllCourses());

            return "add-student";
        }

        User user = new User();

        user.setUsername(username);
        user.setPassword(password);
        user.setEmail(email);
        user.setRole(User.Role.STUDENT);

        userService.saveUser(user);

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

        return "redirect:/view-students";
    }

    // ===========================
    // View Students
    // ===========================

    @GetMapping("/view-students")
    public String viewStudents(Model model) {

        model.addAttribute("students", studentService.getAllStudents());

        return "view-students";
    }

    // ===========================
    // Edit Student (form)
    // ===========================

    @GetMapping("/edit-student/{id}")
    public String editStudentForm(@PathVariable Long id, Model model) {

        Student student = studentService.getStudentById(id);

        model.addAttribute("student", student);
        model.addAttribute("courses", courseService.getAllCourses());

        return "edit-student";
    }

    // ===========================
    // Edit Student (save)
    // ===========================

    @PostMapping("/edit-student/{id}")
    public String editStudent(
            @PathVariable Long id,
            @RequestParam String name,
            @RequestParam String phone,
            @RequestParam String department,
            @RequestParam Double marks,
            @RequestParam String dateOfBirth,
            @RequestParam Long courseId,
            Model model) {

        Student student = studentService.getStudentById(id);

        if (student == null) {
            return "redirect:/view-students";
        }

        Course course = courseService.getCourseById(courseId);

        student.setName(name);
        student.setPhone(phone);
        student.setDepartment(department);
        student.setMarks(marks);
        student.setDateOfBirth(LocalDate.parse(dateOfBirth));
        student.setCourse(course);

        studentService.updateStudent(student);

        return "redirect:/view-students";
    }

    // ===========================
    // Delete Student
    // ===========================

    @GetMapping("/delete-student/{id}")
    public String deleteStudent(@PathVariable Long id) {

        studentService.deleteStudent(id);

        return "redirect:/view-students";
    }
}