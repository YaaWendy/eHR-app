import 'package:flutter/material.dart';

class LeavePage extends StatefulWidget {
  const LeavePage({super.key});

  @override
  _LeavePageState createState() => _LeavePageState();
}

class _LeavePageState extends State<LeavePage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _positionController = TextEditingController();
  final TextEditingController _dateEmployedController = TextEditingController();
  final TextEditingController _leaveEntitlementController = TextEditingController();
  final TextEditingController _daysEarnedController = TextEditingController();
  final TextEditingController _totalDaysController = TextEditingController();
  final TextEditingController _daysAppliedController = TextEditingController();
  final TextEditingController _leaveCommencesController = TextEditingController();
  final TextEditingController _leaveEndsController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _positionController.dispose();
    _dateEmployedController.dispose();
    _leaveEntitlementController.dispose();
    _daysEarnedController.dispose();
    _totalDaysController.dispose();
    _daysAppliedController.dispose();
    _leaveCommencesController.dispose();
    _leaveEndsController.dispose();
    super.dispose();
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      String name = _nameController.text;
      String position = _positionController.text;
      String dateEmployed = _dateEmployedController.text;
      String leaveEntitlement = _leaveEntitlementController.text;
      String daysEarned = _daysEarnedController.text;
      String totalDays = _totalDaysController.text;
      String daysApplied = _daysAppliedController.text;
      String leaveCommences = _leaveCommencesController.text;
      String leaveEnds = _leaveEndsController.text;

     
      _nameController.clear();
      _positionController.clear();
      _dateEmployedController.clear();
      _leaveEntitlementController.clear();
      _daysEarnedController.clear();
      _totalDaysController.clear();
      _daysAppliedController.clear();
      _leaveCommencesController.clear();
      _leaveEndsController.clear();

    
      showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: const Text('Success'),
            content: const Text('Leave form submitted successfully.'),
            actions: [
              TextButton(
                child: const Text('OK'),
                onPressed: () {
                  Navigator.of(context).pop();
                },
              ),
            ],
          );
        },
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Leave Form'),
        centerTitle: true,
        elevation: 0,
      ),
      body: ListView(
        children: [
          const SizedBox(
            height: 20,
          ),
          const Text('Fill the forms below to apply for a leave', textAlign: TextAlign.center,),
          Padding(
            padding: const EdgeInsets.only(left: 10, right: 10),
            child: Form(
              key: _formKey,
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    const SizedBox(height: 20),
                    Row(
                      children: [
                        Expanded(
                          child: TextFormField(
                            controller: _nameController,
                            decoration: const InputDecoration(
                              labelText: 'Name',
                            ),
                            validator: (value) {
                              if (value!.isEmpty) {
                                return 'Please enter your name.';
                              }
                              return null;
                            },
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: TextFormField(
                            controller: _positionController,
                            decoration: const InputDecoration(
                              labelText: 'Position',
                            ),
                            validator: (value) {
                              if (value!.isEmpty) {
                                return 'Please enter your position.';
                              }
                              return null;
                            },
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Expanded(
                          child: TextFormField(
                            controller: _dateEmployedController,
                            decoration: const InputDecoration(
                              labelText: 'Date Employed',
                            ),
                            validator: (value) {
                              if (value!.isEmpty) {
                                return 'Please enter your date of employment.';
                              }
                              
                              return null;
                            },
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: TextFormField(
                            controller: _leaveEntitlementController,
                            decoration: const InputDecoration(
                              labelText: 'Leave Entitlement',
                            ),
                            validator: (value) {
                              if (value!.isEmpty) {
                                return 'Please enter your leave entitlement.';
                              }
                              return null;
                            },
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Expanded(
                          child: TextFormField(
                            controller: _daysEarnedController,
                            decoration: const InputDecoration(
                              labelText: 'Days Earned',
                            ),
                            validator: (value) {
                              if (value!.isEmpty) {
                                return 'Please enter the number of days earned.';
                              }
                             
                              return null;
                            },
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: TextFormField(
                            controller: _totalDaysController,
                            decoration: const InputDecoration(
                              labelText: 'Total Days',
                            ),
                            validator: (value) {
                              if (value!.isEmpty) {
                                return 'Please enter the total number of days.';
                              }
                             
                              return null;
                            },
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Expanded(
                          child: TextFormField(
                            controller: _daysAppliedController,
                            decoration: const InputDecoration(
                              labelText: 'Days Applied For',
                            ),
                            validator: (value) {
                              if (value!.isEmpty) {
                                return 'Please enter the number of days applied for.';
                              }
                             
                              return null;
                            },
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: TextFormField(
                            controller: _leaveCommencesController,
                            decoration: const InputDecoration(
                              labelText: 'Leave Commences On',
                            ),
                            validator: (value) {
                              if (value!.isEmpty) {
                                return 'Please enter the leave commencement date.';
                              }
                             
                              return null;
                            },
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    TextFormField(
                      controller: _leaveEndsController,
                      decoration: const InputDecoration(
                        labelText: 'Leave Ends On',
                      ),
                      validator: (value) {
                        if (value!.isEmpty) {
                          return 'Please enter the leave end date.';
                        }
                       
                        return null;
                      },
                    ),
                    const SizedBox(height: 30),
                    ElevatedButton(
                      onPressed: _submitForm,
                      child: const Text('Submit'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}


