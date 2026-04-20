This project is a command-line tool written in Dart that calculates a student's average score and assigns a letter grade. It is designed to teach the fundamentals of variables, loops, control flow, and user input.

🛠 Concepts Covered
dart:io Library: Used for stdin.readLineSync() to capture user keyboard input and stdout.write() to display prompts without a new line.

Type Conversion (Parsing): Converting String input from the user into int or double using int.tryParse().

Lists: Storing multiple integer scores in a dynamic List<int>.

Control Flow:

if-else: To handle edge cases like an empty list.

for-in loop: To iterate through the scores and calculate the sum.

switch-case: To map the average score to a grade (A, B, C, or F).

Built-in Functions:

.floor(): Used to round down a decimal to the nearest whole number.

.toStringAsFixed(2): Used to format the average to two decimal places.

📝 Student Notes
[!IMPORTANT]
Why use .floor()?
A switch statement looks for exact values. By dividing the average by 10 and using .floor(), we group scores into "tens." For example, any score from 80.0 to 89.9 becomes 8, making it easy to catch in case 8:.

[!TIP]
Fall-through Logic
Notice case 10: has no code. It "falls through" to case 9:. This is a clean way to say "If the score is 90% OR 100%, the grade is A."

🚀 Execution Examples
Example 1: Passing Result (B Grade)
In this scenario, the user enters valid scores that result in a passing grade.

Input:

Number of subjects: 3

Scores: 82, 75, 90

Output:

Plaintext

--- Student Grade Calculator ---
How many subjects do you want to enter? 3
Enter score for subject 1: 82
Enter score for subject 2: 75
Enter score for subject 3: 90

--- Final Report ---
Scores Entered: [82, 75, 90]
Average Score: 82.33
Final Assigned Grade: B
Example 2: Failing/Empty Result (Error Handling)
This demonstrates what happens when the student provides no data or an invalid number of subjects.

Input:

Number of subjects: 0

Output:

Plaintext

--- Student Grade Calculator ---
How many subjects do you want to enter? 0
Error: The list is empty. No scores to process.
Example 3: Default Case (F Grade)
In this scenario, the scores average out to below 70.

Input:

Number of subjects: 2

Scores: 45, 50

Output:

Plaintext

--- Student Grade Calculator ---
How many subjects do you want to enter? 2
Enter score for subject 1: 45
Enter score for subject 2: 50

--- Final Report ---
Scores Entered: [45, 50]
Average Score: 47.50
Final Assigned Grade: F