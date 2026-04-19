import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import '../../../providers/auth_provider.dart';

class SignupView extends StatefulWidget {
  const SignupView({super.key});

  @override
  State<SignupView> createState() => _SignupViewState();
}

class _SignupViewState extends State<SignupView> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _ageController = TextEditingController();
  final _emailController = TextEditingController();
  final _mobileController = TextEditingController();
  final _addressController = TextEditingController();
  final _salaryController = TextEditingController();
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();
  final _cnicController = TextEditingController();
  File? _image;

  Future<void> _pickImage() async {
    final pickedFile = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        _image = File(pickedFile.path);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final authProvider = context.watch<AuthProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text('Create Account')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              GestureDetector(
                onTap: _pickImage,
                child: CircleAvatar(
                  radius: 50,
                  backgroundImage: _image != null ? FileImage(_image!) : null,
                  child: _image == null ? const Icon(Icons.add_a_photo, size: 40) : null,
                ),
              ),
              const SizedBox(height: 24),
              _buildField(_nameController, 'Full Name', Icons.person),
              _buildField(_ageController, 'Age', Icons.calendar_today, keyboardType: TextInputType.number),
              _buildField(_emailController, 'Email', Icons.email, keyboardType: TextInputType.emailAddress),
              _buildField(_mobileController, 'Mobile', Icons.phone, keyboardType: TextInputType.phone),
              _buildField(_addressController, 'Address', Icons.home),
              _buildField(_salaryController, 'Salary', Icons.money, keyboardType: TextInputType.number),
              _buildField(_usernameController, 'Username', Icons.alternate_email),
              _buildField(_cnicController, 'CNIC', Icons.badge),
              _buildField(_passwordController, 'Password', Icons.lock, isPassword: true),
              const SizedBox(height: 32),
              if (authProvider.error != null)
                Text(authProvider.error!, style: const TextStyle(color: Colors.red)),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed: authProvider.isLoading
                      ? null
                      : () async {
                          if (_formKey.currentState!.validate()) {
                            final success = await authProvider.signup(
                              name: _nameController.text,
                              age: int.parse(_ageController.text),
                              email: _emailController.text,
                              mobile: _mobileController.text,
                              address: _addressController.text,
                              salary: double.parse(_salaryController.text),
                              username: _usernameController.text,
                              password: _passwordController.text,
                              cnic: _cnicController.text,
                              profileImage: _image,
                            );
                            if (success && mounted) {
                              Navigator.pop(context); // Go back to login or home
                            }
                          }
                        },
                  child: authProvider.isLoading
                      ? const CircularProgressIndicator(color: Colors.white)
                      : const Text('Sign Up'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildField(TextEditingController controller, String label, IconData icon,
      {TextInputType? keyboardType, bool isPassword = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextFormField(
        controller: controller,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon),
        ),
        keyboardType: keyboardType,
        obscureText: isPassword,
        validator: (value) => value!.isEmpty ? 'Required' : null,
      ),
    );
  }
}
