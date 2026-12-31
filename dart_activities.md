# DART PROGRAMMING ACTIVITY

Course: Integrated Programming and Technologies

Topic: Dart Programming Fundamentals

Target Students: 2nd Year BSCS / BSIT

Activity Type: Hands-on Laboratory Activity


## I. Learning Objectives

At the end of this activity, students should be able to:

•	Understand the basic syntax and structure of Dart.

•	Declare variables using appropriate data types.

•	Apply arithmetic and logical operators.

•	Implement conditional statements and loops.

•	Create and use functions.

•	Manipulate Lists and Maps in Dart.


## II. Development Environment

Use any of the following development environments:

•	DartPad: https://dartpad.dev/

•	Visual Studio Code with the Dart Extension

•	Flutter SDK (the Dart SDK is included)


## III. Programming Activities

### activity-3: Personal Information System
	
Create a Dart program that displays the following information:

•	Student Name

•	Age

•	Course

•	Year Level

•	University

Requirements:

•	Use appropriate variable declarations.

•	Apply String and Integer data types.

•	Display the information using print().

Sample Output:

===== STUDENT INFORMATION =====

Name: Juan Dela Cruz

Age: 20

Course: BSIT

Year Level: 2nd Year

University: University of Perpetual Help


### activity-4: Loop and If Statement

Create a program to determine whether a given integer is even or odd using for loop and if statement.

void main() { 

&#x20;   var num = \[10, 19, 25, 1003, 178];

//your code here

for(var x=0;x< num.length; x++){

}

}

### activity-5: Simple Calculator

Create a calculator that accepts two numbers and performs the following operations:

•	Addition

•	Subtraction

•	Multiplication

•	Division

•	Modulus

Requirements:

•	Use variables.

•	Implement arithmetic operators.

•	Display the calculated results.


### activity-6: Grade Classification System

Create a program that accepts a student's numerical grade and determines the corresponding remark.

Grade	Remark

90–100	Excellent

85–89	Very Good

80–84	Good

75–79	Passed

Below 75	Failed

Requirements:

•	Use if, else if, and else statements.

•	Validate grades outside the range of 0–100.


### activity-7: Number Analysis

Create a program that displays numbers from 1 to 100.

Requirements:

•	Use a for loop.

•	Identify even and odd numbers.

•	Calculate the total sum of all numbers.

•	Count how many even and odd numbers exist.


### activity-8: Multiplication Table Generator

Create a Dart program that generates a multiplication table based on a number entered by the user.

Sample Output:

Enter a number: 5

5 x 1 = 5


5 x 2 = 10


5 x 3 = 15


5 x 4 = 20


5 x 5 = 25

...

5 x 10 = 50

Requirements:

•	Use a loop.

•	Use variables.

•	Apply arithmetic operations.


### activity-9: List Management System

Create a program that manages a list of student names.

Requirements:

•	Declare a List of Strings.

•	Add at least five student names.

•	Display all student names.

•	Remove one student.

•	Search for a specific student.

•	Display the total number of students.


### activity-10: Student Record Using Map

Create a student record using Dart's Map data structure.

Sample Code:

Map<String, dynamic> student = {

&#x20; 'student\_id': '2026-001',

&#x20; 'name': 'Juan Dela Cruz',

&#x20; 'course': 'BSIT',

&#x20; 'year\_level': 2,

&#x20; 'gwa': 1.75

};

Requirements:

•	Display all student information.

•	Update the student's GWA.

•	Add a new field named email.

•	Display the updated record.


### activity-11: Function-Based Calculator

Create a calculator using separate functions.

Required Function Signatures:

double add(double a, double b);

double subtract(double a, double b);

double multiply(double a, double b);

double divide(double a, double b);

Requirements:

•	Implement each function.

•	Call the functions from main().

•	Handle division by zero.

## IV. Challenge Activity: Student Information Management System

Develop a console-based Student Information Management System using Dart.

System Requirements:

1\.	Add Student

2\.	View All Students

3\.	Search Student by ID

4\.	Update Student Information

5\.	Delete Student

6\.	Exit Program

Technical Requirements:

•	Use List and Map.

•	Use functions for every operation.

•	Implement switch statements.

•	Use loops for menu navigation.

•	Apply conditional statements.

•	Implement input validation.

Sample Menu:

================================

&#x20;STUDENT INFORMATION SYSTEM

================================

\[1] Add Student

\[2] View All Students

\[3] Search Student

\[4] Update Student

\[5] Delete Student

\[6] Exit

Enter your choice:

## V. Submission Requirements

7\.	Create a folder named Activities.

8\.	Create a separate .dart file for each activities, e.g. activity-1.dart, activity-2.dart, etc.

9\.	Include all files if necessary.

10\.	Push all source code files.

11\.	Ensure that all programs execute without errors.

## VI. Grading Rubric

Criteria	Points

Program functionality	30

Correct use of Dart syntax	20

Application of programming concepts	20

Code organization and readability	15

Input validation and error handling	10

Submission completeness	5

TOTAL	100

## VII. Reflection Questions

12\.	What are the advantages of using Dart as a programming language?

13\.	Differentiate var, final, and const.

14\.	What is the difference between a List and a Map?

15\.	Why are functions important in programming?

16\.	How can Dart programming concepts be applied when developing Flutter applications?

## Instructor's Note

Complete Activities 1–8 before proceeding to the Challenge Activity. The challenge serves as preparation for developing Flutter applications because it introduces data structures, functions, program flow, and input processing.

## Good luck!