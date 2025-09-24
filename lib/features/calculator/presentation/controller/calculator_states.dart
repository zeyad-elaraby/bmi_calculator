abstract class CalculatorStates {}

class InitialState extends CalculatorStates {}

class WeightIncrementState extends CalculatorStates {
  final int weight;
  WeightIncrementState(this.weight);
}

class WeightDecrementState extends CalculatorStates {
  final int weight;
  WeightDecrementState(this.weight);
}

class AgeIncrementState extends CalculatorStates {
  final int age;
  AgeIncrementState(this.age);
}

class AgeDecrementState extends CalculatorStates {
  final int age;
  AgeDecrementState(this.age);
}

class HeightState extends CalculatorStates {
  final int height;
  HeightState(this.height);
}

class GenderSelectedState extends CalculatorStates {
  final String gender;
  GenderSelectedState(this.gender);
}
