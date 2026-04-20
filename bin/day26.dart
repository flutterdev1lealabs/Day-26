import 'dart:io'; // Required to take input from the keyboard

void main() {
  print("--- Student Grade Calculator ---");

  // 1. Initialize an empty list to store scores
  List<int> scores = [];

  // 2. Taking User Input for the number of subjects
  stdout.write("How many subjects do you want to enter? ");
  String? countInput = stdin.readLineSync();
  int count = int.tryParse(countInput ?? '0') ?? 0;

  // 3. Handle empty list scenario as requested
  if (count <= 0) {
    print("Error: The list is empty. No scores to process.");
    return; // Stop the program here
  }

  // 4. Using a loop to collect scores
  for (int i = 0; i < count; i++) {
    stdout.write("Enter score for subject ${i + 1}: ");
    String? scoreInput = stdin.readLineSync();
    int? score = int.tryParse(scoreInput ?? '');

    if (score != null) {
      scores.add(score);
    } else {
      print("Invalid input, skipping this entry.");
    }
  }

  // 5. Calculate Average using a loop
  double total = 0;
  for (int s in scores) {
    total += s;
  }
  double average = total / scores.length;

  // 6. Use .floor() to create a category for the switch statement
  // This rounds down (e.g., 8.9 becomes 8) to match our cases.
  int category = (average / 10).floor();

  String grade;

  // 7. Switch-Case to assign Grades
  switch (category) {
    case 10: // Fall-through: 100% also gets an A
    case 9:
      grade = 'A';
      break; // Exit switch
    case 8:
      grade = 'B';
      break;
    case 7:
      grade = 'C';
      break;
    default:
      // default handles everything else (below 70)
      grade = 'F';
      break;
  }

  // 8. Output results
  print("\n--- Final Report ---");
  print("Scores Entered: $scores");
  print("Average Score: ${average.toStringAsFixed(2)}");
  print("Final Assigned Grade: $grade");
}