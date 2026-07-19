package com.example.demo.Service;

import java.util.List;


import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.example.demo.Model.Student;
import com.example.demo.Repository.StudentRepository;

@Service
public class StudentService {

	
	@Autowired
	private StudentRepository studentrepo;
	
	// Save Student
	 public Student saveStudent(Student student) {
		return studentrepo.save(student);
		 
		  
	 }
//	  Get All Students
	 
	  public  List<Student> getAllStudents(){
		return studentrepo.findAll();
		
		
	  }
	  
	// Get Student By Id
	  public Student getStudentById(Long id) {
	        return studentrepo.findById(id).orElse(null);
	    }
	   
	  
	// Update Student
		   public Student updateStudent(Student student) {
		    return studentrepo.save(student);   
		   
	   }
	// Delete Student
		   public void deleteStudent(Long id) {

			    studentrepo.deleteById(id);

			}
		   
	   
	// Find By Name
	    public List<Student> findByName(String name) {
	        return studentrepo.findByName(name);
	    }

	    // Find By Email
	    public Student findByEmail(String email) {
	        return studentrepo.findByUserEmail(email);
	    }

	    // Find By Course Name
	    public List<Student> findByCourseName(String courseName) {
	        return studentrepo.findByCourseCourseName(courseName);
	    }


	    public boolean existsByRollNo(String rollNo) {
	        return studentrepo.existsByRollNo(rollNo);
	    }
	    
//	    search student
	    public List<Student> searchStudent(String name) {
	        return studentrepo.findByNameContainingIgnoreCase(name);
	    }
	    
	    // Daily Student Report
	    public List<Student> getTodayStudents() {

	        return studentrepo.getTodayStudents();

	    }


	    // Monthly Student Report
	    public List<Student> getMonthlyStudents() {

	        return studentrepo.getMonthlyStudents();

	    }

	   
}
