package com.grade;

import java.util.ArrayList;
import java.util.List;

public class StudentDAO {
    private static List<Student> students = new ArrayList<>();
    private static int idCounter = 1;

    public static void addStudent(String name, int marks) {
        students.add(new Student(idCounter++, name, marks));
    }

    public static List<Student> getAllStudents() {
        return students;
    }

    public static void deleteStudent(int id) {
        students.removeIf(s -> s.getId() == id);
    }
}
