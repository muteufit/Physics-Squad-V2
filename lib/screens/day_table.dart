import 'package:flutter/material.dart';
import 'package:physics_squad/constans.dart';

class DayTable extends StatefulWidget {
  final int index;
  DayTable(this.index);
  @override
  _DayTableState createState() => _DayTableState();
}

class _DayTableState extends State<DayTable> {
  List<Step> steps = [
    Step(
      title: Text(
        '08:30',
        style: textStyleEnglish.copyWith(color: Colors.black),
      ),
      isActive: false,
      state: StepState.editing,
      content: Column(
        children: <Widget>[
          Text(
            'appointment.doctorName',
            style: textStyleEnglish.copyWith(color: Colors.black),
          ),
          Text(
            'appointment.title',
            style: textStyleArabic.copyWith(color: Colors.black),
          ),
          Text(
            'appointment.place',
            style: textStyleArabic.copyWith(color: Colors.black),
          ),
          Text(
            'appointment.type',
            style: textStyleArabic.copyWith(color: Colors.black),
          ),
        ],
      ),
    ),
    Step(
      title: Text(
        '10:30',
        style: textStyleEnglish.copyWith(color: Colors.black),
      ),
      isActive: false,
      state: StepState.editing,
      content: Column(
        children: <Widget>[
          Text(
            'appointment.doctorName',
            style: textStyleEnglish.copyWith(color: Colors.black),
          ),
          Text(
            'appointment.title',
            style: textStyleArabic.copyWith(color: Colors.black),
          ),
          Text(
            'appointment.place',
            style: textStyleArabic.copyWith(color: Colors.black),
          ),
          Text(
            'appointment.type',
            style: textStyleArabic.copyWith(color: Colors.black),
          ),
        ],
      ),
    ),
    Step(
      title: Text(
        '12:30',
        style: textStyleEnglish.copyWith(color: Colors.black),
      ),
      isActive: false,
      state: StepState.editing,
      content: Column(
        children: <Widget>[
          Text(
            'appointment.doctorName',
            style: textStyleEnglish.copyWith(color: Colors.black),
          ),
          Text(
            'appointment.title',
            style: textStyleArabic.copyWith(color: Colors.black),
          ),
          Text(
            'appointment.place',
            style: textStyleArabic.copyWith(color: Colors.black),
          ),
          Text(
            'appointment.type',
            style: textStyleArabic.copyWith(color: Colors.black),
          ),
        ],
      ),
    ),
  ];

  @override
  void initState() {
    super.initState();
  }

  // void stepsGenerator() {
  //   for (int i = 0; i > 3; i++) {
  //     steps.add(
  //       Step(
  //         title: Text(
  //           '08:30',
  //           style: textStyleEnglish.copyWith(color: Colors.black),
  //         ),
  //         isActive: false,
  //         state: StepState.editing,
  //         content: Column(
  //           children: <Widget>[
  //             Text(
  //               'appointment.doctorName',
  //               style: textStyleEnglish.copyWith(color: Colors.black),
  //             ),
  //             Text(
  //               'appointment.title',
  //               style: textStyleArabic.copyWith(color: Colors.black),
  //             ),
  //             Text(
  //               'appointment.place',
  //               style: textStyleArabic.copyWith(color: Colors.black),
  //             ),
  //             Text(
  //               'appointment.type',
  //               style: textStyleArabic.copyWith(color: Colors.black),
  //             ),
  //           ],
  //         ),
  //       ),
  //     );
  //   }
  //   setState(() {});
  // }

  int currentStep = 0;
  bool complete = false;

  next() {
    currentStep + 1 != steps.length
        ? goTo(currentStep + 1)
        : setState(() => complete = true);
  }

  cancel() {
    if (currentStep > 0) {
      goTo(currentStep - 1);
    }
  }

  goTo(int step) {
    setState(() => currentStep = step);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          days[widget.index],
          style: textStyleArabic,
        ),
      ),
      body: Stepper(
        steps: steps,
        currentStep: currentStep,
        onStepContinue: next,
        onStepTapped: (step) => goTo(step),
        onStepCancel: cancel,
      ),
    );
  }
}
