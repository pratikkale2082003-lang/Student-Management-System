package com.example.demo.Controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
//import org.springframework.http.MediaType;
//import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
//import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.example.demo.Model.Student;
import com.example.demo.Model.User;
import com.example.demo.Service.StudentService;


import jakarta.servlet.http.HttpSession;

@Controller
public class StudentController {

    @Autowired
    private StudentService studentService;

    // ===========================
    // Student Dashboard
    // ===========================

    @GetMapping("/student-dashboard")
    public String studentDashboard(HttpSession session, Model model) {

        User user = (User) session.getAttribute("user");

        if (user == null) {
            return "redirect:/login";
        }

        return "student-dashboard";
    }

    // ===========================
    // My Profile (view)
    // ===========================

    @GetMapping("/profile")
    public String viewProfile(HttpSession session, Model model) {

        User user = (User) session.getAttribute("user");

        if (user == null) {
            return "redirect:/login";
        }

        Student student = studentService.findByEmail(user.getEmail());

        model.addAttribute("student", student);
        model.addAttribute("user", user);

        return "profile";
    }

    // ===========================
    // Edit Profile (form)
    // ===========================

    @GetMapping("/profile/edit")
    public String editProfileForm(HttpSession session, Model model) {

        User user = (User) session.getAttribute("user");

        if (user == null) {
            return "redirect:/login";
        }

        Student student = studentService.findByEmail(user.getEmail());

        model.addAttribute("student", student);

        return "edit-profile";
    }

    // ===========================
    // Edit Profile (save)
    // ===========================

    @PostMapping("/profile/edit")
    public String editProfileSubmit(
            @RequestParam String name,
            @RequestParam String phone,
            @RequestParam String department,
            HttpSession session) {

        User user = (User) session.getAttribute("user");

        if (user == null) {
            return "redirect:/login";
        }

        Student student = studentService.findByEmail(user.getEmail());

        if (student != null) {

            student.setName(name);
            student.setPhone(phone);
            student.setDepartment(department);

            studentService.updateStudent(student);
        }

        return "redirect:/profile";
    }

    // ===========================
    // My Course
    // ===========================

    @GetMapping("/course")
    public String myCourse(HttpSession session, Model model) {

        User user = (User) session.getAttribute("user");

        if (user == null) {
            return "redirect:/login";
        }

        Student student = studentService.findByEmail(user.getEmail());

        model.addAttribute("student", student);

        return "my-course";
    }
 
    // ===========================
    //search student
    // ===========================
    @GetMapping("/search-student")
    public String searchStudent(@RequestParam("name") String name, Model model) {

        List<Student> students = studentService.searchStudent(name);

        model.addAttribute("students", students);

        return "view-students";
    }
    
    // Daily Student Report
    @GetMapping("/daily-report")
    public String dailyReport(Model model) {

        List<Student> students = studentService.getTodayStudents();

        model.addAttribute("students", students);
        model.addAttribute("title", "Daily Student Report");

        return "student-report";
    }


    // Monthly Student Report
    @GetMapping("/monthly-report")
    public String monthlyReport(Model model) {

        List<Student> students = studentService.getMonthlyStudents();

        model.addAttribute("students", students);
        model.addAttribute("title", "Monthly Student Report");

        return "student-report";
    }

}