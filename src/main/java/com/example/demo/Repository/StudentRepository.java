package com.example.demo.Repository;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.stereotype.Repository;

import com.example.demo.Model.Student;

@Repository
public interface StudentRepository extends JpaRepository<Student, Long> {

    // Find student by name
    List<Student> findByName(String name);

    // Find student by email
    Student findByUserEmail(String email);

    // Find students by course name
    List<Student> findByCourseCourseName(String courseName);

	boolean existsByRollNo(String rollNo);

	List<Student> findByNameContainingIgnoreCase(String name);


	
	
	// Daily Report
    @Query("SELECT s FROM Student s WHERE s.createdAt = CURRENT_DATE")
    List<Student> getTodayStudents();


    // Monthly Report
    @Query("SELECT s FROM Student s WHERE MONTH(s.createdAt) = MONTH(CURRENT_DATE) AND YEAR(s.createdAt) = YEAR(CURRENT_DATE)")
    List<Student> getMonthlyStudents();
}