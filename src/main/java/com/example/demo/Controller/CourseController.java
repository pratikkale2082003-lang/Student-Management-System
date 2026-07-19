package com.example.demo.Controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import com.example.demo.Model.Course;
import com.example.demo.Service.CourseService;

@Controller
public class CourseController {

    @Autowired
    private CourseService courseService;

    // ===========================
    // Add Course (form)
    // ===========================

    @GetMapping("/add-course")
    public String addCourseForm() {
        return "add-course";
    }

    // ===========================
    // Add Course (save)
    // ===========================

    @PostMapping("/add-course")
    public String addCourse(
            @RequestParam String courseName,
            @RequestParam String duration,
            @RequestParam Double fees,
            @RequestParam String description,
            Model model) {

        if (courseService.existsByCourseName(courseName)) {
            model.addAttribute("error", "Course already exists");
            return "add-course";
        }

        Course course = new Course(courseName, duration, fees, description);
        courseService.saveCourse(course);

        return "redirect:/view-courses";
    }

    // ===========================
    // View Courses
    // ===========================

    @GetMapping("/view-courses")
    public String viewCourses(Model model) {
        model.addAttribute("courses", courseService.getAllCourses());
        return "view-courses";
    }

    // ===========================
    // Edit Course (form)
    // ===========================

    @GetMapping("/edit-course/{id}")
    public String editCourseForm(@PathVariable Long id, Model model) {
        model.addAttribute("course", courseService.getCourseById(id));
        return "edit-course";
    }

    // ===========================
    // Edit Course (save)
    // ===========================

    @PostMapping("/edit-course/{id}")
    public String editCourse(
            @PathVariable Long id,
            @RequestParam String courseName,
            @RequestParam String duration,
            @RequestParam Double fees,
            @RequestParam String description) {

        Course course = courseService.getCourseById(id);

        if (course != null) {
            course.setCourseName(courseName);
            course.setDuration(duration);
            course.setFees(fees);
            course.setDescription(description);
            courseService.updateCourse(course);
        }

        return "redirect:/view-courses";
    }

    // ===========================
    // Delete Course
    // ===========================

    @GetMapping("/delete-course/{id}")
    public String deleteCourse(@PathVariable Long id) {
        courseService.deleteCourse(id);
        return "redirect:/view-courses";
    }
    
 // ===========================
//     search course name
 // ===========================
    @GetMapping("/search-course")
    public String searchCourse(@RequestParam("keyword") String keyword, Model model) {

        model.addAttribute("courses", courseService.searchCourse(keyword));
        return "view-courses";
    }
    
//     daily  report
    @GetMapping("/daily-course-report")
    public String dailyReport(Model model) {

        model.addAttribute("courses", courseService.getDailyReport());
        model.addAttribute("title", "Today's Course Report");

        return "course-report";
    }

    
    // monthly  report
    @GetMapping("/monthly-course-report")
    public String monthlyReport(Model model) {

        model.addAttribute("courses", courseService.getMonthlyReport());
        model.addAttribute("title", "Monthly Course Report");

        return "course-report";
    }
}
