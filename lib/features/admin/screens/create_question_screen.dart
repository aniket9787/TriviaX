import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:triviax/features/admin/providers/admin_provider.dart';
import 'package:triviax/features/admin/models/custom_question.dart';

class CreateQuestionScreen extends ConsumerStatefulWidget {
  final String? questionId;

  const CreateQuestionScreen({super.key, this.questionId});

  @override
  ConsumerState<CreateQuestionScreen> createState() => _CreateQuestionScreenState();
}

class _CreateQuestionScreenState extends ConsumerState<CreateQuestionScreen> {
  final _formKey = GlobalKey<FormState>();
  final _questionController = TextEditingController();
  final _categoryController = TextEditingController();
  final List<TextEditingController> _optionControllers = [];
  final List<bool> _correctOptions = [];
  
  bool _isEditing = false;

  @override
  void initState() {
    super.initState();
    _initializeOptions();
    
    if (widget.questionId != null) {
      _isEditing = true;
      _loadQuestion();
    }
  }

  void _initializeOptions() {
    for (int i = 0; i < 4; i++) {
      _optionControllers.add(TextEditingController());
      _correctOptions.add(false);
    }
  }

  void _loadQuestion() {
    final question = ref.read(adminProvider.notifier).getQuestionById(widget.questionId!);
    if (question != null) {
      _questionController.text = question.question;
      _categoryController.text = question.category;
      
      for (int i = 0; i < question.options.length; i++) {
        if (i < _optionControllers.length) {
          _optionControllers[i].text = question.options[i];
        }
      }
      
      for (int index in question.correctOptionIndices) {
        if (index < _correctOptions.length) {
          _correctOptions[index] = true;
        }
      }
    }
  }

  @override
  void dispose() {
    _questionController.dispose();
    _categoryController.dispose();
    for (var controller in _optionControllers) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          _isEditing ? 'Edit Question' : 'Create Question',
          style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Question field
              Text(
                'Question',
                style: GoogleFonts.poppins(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 8),
              TextFormField(
                controller: _questionController,
                maxLines: 3,
                decoration: const InputDecoration(
                  hintText: 'Enter your question here',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter a question';
                  }
                  return null;
                },
              ),
              
              const SizedBox(height: 20),
              
              // Category field
              Text(
                'Category (Optional)',
                style: GoogleFonts.poppins(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 8),
              TextFormField(
                controller: _categoryController,
                decoration: const InputDecoration(
                  hintText: 'e.g., Science, History, Sports',
                  border: OutlineInputBorder(),
                ),
              ),
              
              const SizedBox(height: 20),
              
              // Options
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Options',
                    style: GoogleFonts.poppins(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    'Select correct answer(s)',
                    style: GoogleFonts.poppins(
                      fontSize: 12,
                      color: Colors.grey[600],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              
              // Option fields
              ...List.generate(4, (index) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Row(
                    children: [
                      // Checkbox for correct answer
                      Checkbox(
                        value: _correctOptions[index],
                        onChanged: (value) {
                          setState(() {
                            _correctOptions[index] = value ?? false;
                          });
                        },
                        activeColor: Colors.green,
                      ),
                      const SizedBox(width: 8),
                      // Option input
                      Expanded(
                        child: TextFormField(
                          controller: _optionControllers[index],
                          decoration: InputDecoration(
                            hintText: 'Option ',
                            border: const OutlineInputBorder(),
                            prefixIcon: Icon(
                              Icons.radio_button_unchecked,
                              color: Colors.grey[400],
                              size: 16,
                            ),
                          ),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Option  is required';
                            }
                            return null;
                          },
                        ),
                      ),
                    ],
                  ),
                );
              }),
              
              const SizedBox(height: 10),
              
              // Validation message for correct answers
              if (!_correctOptions.contains(true))
                Padding(
                  padding: const EdgeInsets.only(bottom: 20),
                  child: Text(
                    'Please select at least one correct answer',
                    style: GoogleFonts.poppins(
                      color: Colors.red,
                      fontSize: 12,
                    ),
                  ),
                ),
              
              const SizedBox(height: 20),
              
              // Submit button
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: _submitForm,
                  child: Text(
                    _isEditing ? 'Update Question' : 'Create Question',
                    style: GoogleFonts.poppins(fontSize: 16),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _submitForm() async {
    if (_formKey.currentState!.validate()) {
      // Check if at least one correct answer is selected
      if (!_correctOptions.contains(true)) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Please select at least one correct answer'),
            backgroundColor: Colors.red,
          ),
        );
        return;
      }

      // Get correct option indices
      final correctIndices = <int>[];
      for (int i = 0; i < _correctOptions.length; i++) {
        if (_correctOptions[i]) {
          correctIndices.add(i);
        }
      }

      // Get options
      final options = _optionControllers.map((c) => c.text).toList();

      try {
        final adminNotifier = ref.read(adminProvider.notifier);
        
        if (_isEditing) {
          // Update existing question
          final updatedQuestion = CustomQuestion(
            id: widget.questionId!,
            question: _questionController.text,
            options: options,
            correctOptionIndices: correctIndices,
            category: _categoryController.text.isEmpty 
                ? 'Custom' 
                : _categoryController.text,
            createdAt: DateTime.now(),
          );
          
          await adminNotifier.updateQuestion(widget.questionId!, updatedQuestion);
          
          if (context.mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Question updated successfully')),
            );
            context.pop();
          }
        } else {
          // Create new question
          final newQuestion = CustomQuestion.create(
            question: _questionController.text,
            options: options,
            correctOptionIndices: correctIndices,
            category: _categoryController.text.isEmpty 
                ? 'Custom' 
                : _categoryController.text,
          );
          
          await adminNotifier.addQuestion(newQuestion);
          
          if (context.mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Question created successfully')),
            );
            context.pop();
          }
        }
      } catch (e) {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(e.toString()),
              backgroundColor: Colors.red,
            ),
          );
        }
      }
    }
  }
}
