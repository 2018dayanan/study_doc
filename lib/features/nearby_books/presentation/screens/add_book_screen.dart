import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/di/service_locator.dart';
import '../../../../core/theme/app_colors.dart';
import '../../domain/usecases/add_book_usecase.dart';
import '../bloc/book_bloc.dart';
import '../bloc/book_event.dart';
import '../bloc/book_state.dart';

class AddBookScreen extends StatefulWidget {
  const AddBookScreen({super.key});

  @override
  State<AddBookScreen> createState() => _AddBookScreenState();
}

class _AddBookScreenState extends State<AddBookScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _priceController = TextEditingController();
  final _writerController = TextEditingController();
  final _publisherController = TextEditingController();
  final _isbnController = TextEditingController();
  final _editionController = TextEditingController();
  final _cityController = TextEditingController();
  final _coverImageUrlController = TextEditingController();
  
  String? _selectedCategory;
  String? _selectedCondition;
  String? _selectedLanguage;

  final List<String> _categories = [
    'Programming',
    'Fiction',
    'Non-Fiction',
    'Science',
    'Mathematics',
    'History',
    'Biography',
    'Self-Help',
    'Academic',
    'Other',
  ];

  final List<String> _conditions = ['New', 'Like New', 'Good', 'Fair', 'Poor'];
  
  final List<String> _languages = ['English', 'Nepali', 'Hindi', 'Other'];

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _priceController.dispose();
    _writerController.dispose();
    _publisherController.dispose();
    _isbnController.dispose();
    _editionController.dispose();
    _cityController.dispose();
    _coverImageUrlController.dispose();
    super.dispose();
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      final params = CreateBookParams(
        title: _titleController.text.trim(),
        description: _descriptionController.text.trim().isNotEmpty 
            ? _descriptionController.text.trim() 
            : null,
        price: double.parse(_priceController.text.trim()),
        writer: _writerController.text.trim().isNotEmpty 
            ? _writerController.text.trim() 
            : null,
        publisher: _publisherController.text.trim().isNotEmpty 
            ? _publisherController.text.trim() 
            : null,
        isbn: _isbnController.text.trim().isNotEmpty 
            ? _isbnController.text.trim() 
            : null,
        category: _selectedCategory,
        condition: _selectedCondition,
        language: _selectedLanguage,
        edition: _editionController.text.trim().isNotEmpty 
            ? _editionController.text.trim() 
            : null,
        city: _cityController.text.trim().isNotEmpty 
            ? _cityController.text.trim() 
            : null,
        coverImageUrl: _coverImageUrlController.text.trim().isNotEmpty 
            ? _coverImageUrlController.text.trim() 
            : null,
      );
      
      context.read<BookBloc>().add(AddBook(params));
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<BookBloc>(),
      child: BlocListener<BookBloc, BookState>(
        listener: (context, state) {
          if (state is BookAdded) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Book listed successfully!'),
                backgroundColor: Colors.green,
              ),
            );
            Navigator.pop(context, true);
          } else if (state is BookError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: Colors.red,
              ),
            );
          }
        },
        child: Scaffold(
          backgroundColor: AppColors.background,
          appBar: AppBar(
            backgroundColor: AppColors.primary,
            title: const Text(
              'List Your Book',
              style: TextStyle(color: Colors.white),
            ),
            leading: IconButton(
              icon: const Icon(Icons.arrow_back, color: Colors.white),
              onPressed: () => Navigator.pop(context),
            ),
          ),
          body: BlocBuilder<BookBloc, BookState>(
            builder: (context, state) {
              if (state is BookLoading) {
                return const Center(
                  child: CircularProgressIndicator(
                    color: AppColors.primary,
                  ),
                );
              }
              
              return SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildSectionTitle('Book Details'),
                      const SizedBox(height: 12),
                      
                      // Title
                      TextFormField(
                        controller: _titleController,
                        decoration: _inputDecoration('Book Title *'),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter book title';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 16),
                      
                      // Description
                      TextFormField(
                        controller: _descriptionController,
                        decoration: _inputDecoration('Description'),
                        maxLines: 3,
                      ),
                      const SizedBox(height: 16),
                      
                      // Price
                      TextFormField(
                        controller: _priceController,
                        decoration: _inputDecoration('Price (रु) *'),
                        keyboardType: TextInputType.number,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter price';
                          }
                          if (double.tryParse(value) == null) {
                            return 'Please enter a valid price';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 16),
                      
                      // Writer
                      TextFormField(
                        controller: _writerController,
                        decoration: _inputDecoration('Author/Writer'),
                      ),
                      const SizedBox(height: 16),
                      
                      // Publisher
                      TextFormField(
                        controller: _publisherController,
                        decoration: _inputDecoration('Publisher'),
                      ),
                      const SizedBox(height: 24),
                      
                      _buildSectionTitle('Additional Info'),
                      const SizedBox(height: 12),
                      
                      // Category Dropdown
                      DropdownButtonFormField<String>(
                        value: _selectedCategory,
                        decoration: _inputDecoration('Category'),
                        items: _categories.map((category) {
                          return DropdownMenuItem(
                            value: category,
                            child: Text(category),
                          );
                        }).toList(),
                        onChanged: (value) {
                          setState(() {
                            _selectedCategory = value;
                          });
                        },
                      ),
                      const SizedBox(height: 16),
                      
                      // Condition Dropdown
                      DropdownButtonFormField<String>(
                        value: _selectedCondition,
                        decoration: _inputDecoration('Condition'),
                        items: _conditions.map((condition) {
                          return DropdownMenuItem(
                            value: condition,
                            child: Text(condition),
                          );
                        }).toList(),
                        onChanged: (value) {
                          setState(() {
                            _selectedCondition = value;
                          });
                        },
                      ),
                      const SizedBox(height: 16),
                      
                      // Language Dropdown
                      DropdownButtonFormField<String>(
                        value: _selectedLanguage,
                        decoration: _inputDecoration('Language'),
                        items: _languages.map((language) {
                          return DropdownMenuItem(
                            value: language,
                            child: Text(language),
                          );
                        }).toList(),
                        onChanged: (value) {
                          setState(() {
                            _selectedLanguage = value;
                          });
                        },
                      ),
                      const SizedBox(height: 16),
                      
                      // Edition
                      TextFormField(
                        controller: _editionController,
                        decoration: _inputDecoration('Edition'),
                      ),
                      const SizedBox(height: 16),
                      
                      // ISBN
                      TextFormField(
                        controller: _isbnController,
                        decoration: _inputDecoration('ISBN'),
                      ),
                      const SizedBox(height: 24),
                      
                      _buildSectionTitle('Location'),
                      const SizedBox(height: 12),
                      
                      // City
                      TextFormField(
                        controller: _cityController,
                        decoration: _inputDecoration('City'),
                      ),
                      const SizedBox(height: 24),
                      
                      _buildSectionTitle('Cover Image'),
                      const SizedBox(height: 12),
                      
                      // Cover Image URL
                      TextFormField(
                        controller: _coverImageUrlController,
                        decoration: _inputDecoration('Cover Image URL'),
                        keyboardType: TextInputType.url,
                      ),
                      const SizedBox(height: 32),
                      
                      // Submit Button
                      SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: ElevatedButton(
                          onPressed: _submitForm,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primary,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: const Text(
                            'List Book',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.bold,
        color: AppColors.textPrimary,
      ),
    );
  }

  InputDecoration _inputDecoration(String label) {
    return InputDecoration(
      labelText: label,
      labelStyle: TextStyle(color: AppColors.textSecondary),
      filled: true,
      fillColor: AppColors.white,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Colors.grey.shade200),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AppColors.primary, width: 2),
      ),
    );
  }
}
