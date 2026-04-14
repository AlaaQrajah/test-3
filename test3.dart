import 'dart:core';

void main() {
  try {
    // List of student grades
    List<int> grades = [45, 88, 32, 75, 90, 50, 22];

    print("========================================");
    print("         Student Grades System");
    print("========================================\n");

    // Print original list
    print("Original list of grades:");
    print("$grades\n");

    // Check if the list is empty
    print("----------------------------------------");
    print("Checking if the list is empty...");
    if (grades.isEmpty) {
      print("Result: The list is empty.\n");
    } else {
      print("Result: The list is not empty.\n");
    }

    // Add two new grades
    print("----------------------------------------");
    print("Adding new grades: 60 and 15...");
    grades.add(60);
    grades.add(15);
    print("List after addition:");
    print("$grades\n");

    // Filter failing grades (below 50) using where
    print("----------------------------------------");
    print("Extracting failing grades (less than 50)...");
    List<int> failureGrades = grades.where((grade) => grade < 50).toList();
    print("Failing grades:");
    print("$failureGrades\n");

    // Change the grade from 22 to 55 using index
    print("----------------------------------------");
    print("Updating grade 22 to 55...");
    int index = grades.indexOf(22);

    if (index != -1) {
      grades[index] = 55;
      print("Grade updated successfully.");
    } else {
      print("Grade 22 was not found in the list.");
    }

    print("List after update:");
    print("$grades\n");

    // Calculate the total grades
    print("----------------------------------------");
    print("Calculating total and average...");
    int sumGrades = 0;

    for (int grade in grades) {
      sumGrades += grade;
    }

    // Prevent division by zero
    if (grades.isEmpty) {
      throw Exception("Cannot calculate average because the list is empty.");
    }

    // Calculate the average
    double averageGrades = sumGrades / grades.length;

    print("Total grades: $sumGrades");
    print("Average grades: ${averageGrades.toStringAsFixed(2)}\n");

    print("========================================");
    print("         Program completed successfully");
    print("========================================");
  } catch (e) {
    print("========================================");
    print("An error occurred: $e");
    print("========================================");
  }
}