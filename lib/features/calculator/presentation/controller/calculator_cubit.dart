import 'package:flutter_application_1/features/calculator/models/bmi_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_ruler_picker/flutter_ruler_picker.dart';

import 'calculator_states.dart';

class CalculatorCubit extends Cubit<CalculatorStates> {
  CalculatorCubit() : super(InitialState());

  static CalculatorCubit get(context) => BlocProvider.of(context);
  String? selectedGender;
  void selectGender(String gender) {
    selectedGender = gender;
    print(gender);
    emit(GenderSelectedState(gender));
  }

  int weight = 0;
  void weightIncrement() {
    weight++;
    emit(WeightIncrementState(weight));
  }

  void weightDecrement() {
    if (weight > 0) {
      weight--;
    }
    emit(WeightDecrementState(weight));
  }

  int age = 0;
  void ageIncrement() {
    age++;
    emit(AgeIncrementState(age));
  }

  void ageDecrement() {
    if (age > 0) {
      age--;
    }
    emit(AgeDecrementState(age));
  }

  int height = 170;
  void updateHeight(int newHeight) {
    height = newHeight;
    emit(HeightState(height));
  }

  RulerPickerController? rulerPickerController = RulerPickerController(
    value: 170,
  );
  List<RulerRange> ranges = const [RulerRange(begin: 0, end: 300, scale: 1)];

  BmiResult calculateBMI() {
    double heightInMeters = height / 100;
    double bmi = weight / (heightInMeters * heightInMeters);

    String category = _getBMICategory(bmi);
    String healthyRange = _getHealthyWeightRange(height);

    return BmiResult(
      bmi: double.parse(bmi.toStringAsFixed(1)),
      category: category,
      healthyWeightRange: healthyRange,
      weight: weight,
      height: height,
      age: age,
      gender: selectedGender ?? 'not selected',
    );
  }

  String _getBMICategory(double bmi) {
    if (bmi < 18.5) return 'Underweight';
    if (bmi < 25) return 'Normal';
    if (bmi < 30) return 'Overweight';
    return 'Obese';
  }

  String _getHealthyWeightRange(int height) {
    double heightInMeters = height / 100;
    double minWeight = 18.5 * (heightInMeters * heightInMeters);
    double maxWeight = 24.9 * (heightInMeters * heightInMeters);

    return '${minWeight.toStringAsFixed(1)} kg - ${maxWeight.toStringAsFixed(1)} kg';
  }
}
