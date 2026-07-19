package com.example.demo.Repository;

import java.time.LocalDate;
import java.util.List;
import java.util.Optional;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.example.demo.Model.Course;

@Repository
public interface CourseRepository extends JpaRepository<Course, Long> {

    Optional<Course> findByCourseName(String courseName);

    boolean existsByCourseName(String courseName);

	List<Course> findByCourseNameContainingIgnoreCase(String keyword);

	List<Course> findByCreatedDate(LocalDate now);

	List<Course> findByCreatedDateBetween(LocalDate start, LocalDate end);
}