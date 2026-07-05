package com.example.demo.Service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.example.demo.Model.Course;
import com.example.demo.Repository.CourseRepository;

@Service
public class CourseService {

	@Autowired
    private CourseRepository courseRepository;

    // Save Course
    public Course saveCourse(Course course) {
        return courseRepository.save(course);
    }

    // Get All Courses
    public List<Course> getAllCourses() {
        return courseRepository.findAll();
    }

    // Get Course By Id
    public Course getCourseById(Long id) {
        return courseRepository.findById(id).orElse(null);
    }

    // Update Course
    public Course updateCourse(Course course) {
        return courseRepository.save(course);
    }

    // Delete Course
    public void deleteCourse(Long id) {
        courseRepository.deleteById(id);
    }

    // Find By Course Name
    public Course findByCourseName(String courseName) {
        return courseRepository.findByCourseName(courseName).orElse(null);
    }

    // Check Course Exists
    public boolean existsByCourseName(String courseName) {
        return courseRepository.existsByCourseName(courseName);
    }
}
	

