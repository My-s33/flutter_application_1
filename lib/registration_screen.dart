
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class RegistrationScreen extends StatefulWidget {
  const RegistrationScreen({super.key});

  @override
  State<RegistrationScreen> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  final _formKey = GlobalKey<FormState>();

  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _ageController = TextEditingController();

  bool _showPassword = false;
  bool _hasSubmitted = false;

  String? _selectedCountry;
  double _satisfaction = 3;

  String _savedName = '';
  String _savedEmail = '';
  String _savedAge = '';
  String _savedCountry = '';

  final List<String> _countries = [
    'Saudi Arabia',
    'Yemen',
    'Egypt',
    'Syria',
    'Qatar',
    'Kuwait',
    'Oman',
    'Jordan',
  ];

  final List<Map<String, String>> _registrations = [];

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _ageController.dispose();
    super.dispose();
  }

  void _resetForm() {
    _formKey.currentState?.reset();

    _nameController.clear();
    _emailController.clear();
    _passwordController.clear();
    _ageController.clear();

    setState(() {
      _selectedCountry = null;
      _satisfaction = 3;
      _showPassword = false;
      _hasSubmitted = false;
    });
  }

  void _submitForm() {
    setState(() {
      _hasSubmitted = true;
    });

    if (!_formKey.currentState!.validate()) {
      return;
    }

    _formKey.currentState!.save();

    final registration = {
      'name': _savedName,
      'email': _savedEmail,
      'age': _savedAge,
      'country': _savedCountry,
      'satisfaction': _satisfaction.toStringAsFixed(0),
    };

    setState(() {
      _registrations.add(registration);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Registration submitted successfully!'),
      ),
    );

    showDialog(
      context: context,
      builder: (dialogContext) {
        final colorScheme = Theme.of(dialogContext).colorScheme;

        return AlertDialog(
          backgroundColor: colorScheme.surface,
          title: Text(
            'Registration Successful',
            style: TextStyle(
              color: colorScheme.onSurface,
            ),
          ),
          content: Text(
            'Name: $_savedName\n'
            'Email: $_savedEmail\n'
            'Age: $_savedAge\n'
            'Country: $_savedCountry\n'
            'Satisfaction: ${_satisfaction.toStringAsFixed(0)}/5',
            style: TextStyle(
              color: colorScheme.onSurface,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
                _resetForm();
              },
              child: const Text('OK'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: colorScheme.surface,
      appBar: AppBar(
        title: Text(
          'Registration',
          style: textTheme.titleLarge?.copyWith(
            color: colorScheme.onSurface,
          ),
        ),
        centerTitle: true,
        backgroundColor: colorScheme.surface,
        foregroundColor: colorScheme.onSurface,
      ),
      body: SafeArea(
        child: Form(
          key: _formKey,
          autovalidateMode: _hasSubmitted
              ? AutovalidateMode.onUserInteraction
              : AutovalidateMode.disabled,
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              Text(
                'Create Your Account',
                style: textTheme.headlineSmall?.copyWith(
                  color: colorScheme.onSurface,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 20),

              // Full Name
              TextFormField(
                controller: _nameController,
                style: TextStyle(
                  color: colorScheme.onSurface,
                ),
                cursorColor: colorScheme.primary,
                decoration: const InputDecoration(
                  labelText: 'Full Name',
                  prefixIcon: Icon(Icons.person),
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter your full name';
                  }
                  if (value.trim().length < 3) {
                    return 'Name must be at least 3 characters';
                  }
                  return null;
                },
                onSaved: (value) {
                  _savedName = value!.trim();
                },
              ),

              const SizedBox(height: 16),

              // Email
              TextFormField(
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
                style: TextStyle(
                  color: colorScheme.onSurface,
                ),
                cursorColor: colorScheme.primary,
                decoration: const InputDecoration(
                  labelText: 'Email',
                  prefixIcon: Icon(Icons.email),
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter your email';
                  }

                  final emailPattern =
                      RegExp(r'^[\w.-]+@[\w.-]+\.[A-Za-z]{2,}$');

                  if (!emailPattern.hasMatch(value.trim())) {
                    return 'Enter a valid email address';
                  }

                  return null;
                },
                onSaved: (value) {
                  _savedEmail = value!.trim();
                },
              ),

              const SizedBox(height: 16),

              // Password
              TextFormField(
                controller: _passwordController,
                obscureText: !_showPassword,
                style: TextStyle(
                  color: colorScheme.onSurface,
                ),
                cursorColor: colorScheme.primary,
                decoration: InputDecoration(
                  labelText: 'Password',
                  prefixIcon: const Icon(Icons.lock),
                  border: const OutlineInputBorder(),
                  suffixIcon: IconButton(
                    icon: Icon(
                      _showPassword
                          ? Icons.visibility_off
                          : Icons.visibility,
                    ),
                    onPressed: () {
                      setState(() {
                        _showPassword = !_showPassword;
                      });
                    },
                  ),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your password';
                  }
                  if (value.length < 8) {
                    return 'Password must be at least 8 characters';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 16),

              // Age - digits only
              TextFormField(
                controller: _ageController,
                keyboardType: TextInputType.number,
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                ],
                style: TextStyle(
                  color: colorScheme.onSurface,
                ),
                cursorColor: colorScheme.primary,
                decoration: const InputDecoration(
                  labelText: 'Age',
                  prefixIcon: Icon(Icons.calendar_today),
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your age';
                  }

                  final age = int.tryParse(value);

                  if (age == null || age < 1 || age > 120) {
                    return 'Enter a valid age';
                  }

                  return null;
                },
                onSaved: (value) {
                  _savedAge = value!;
                },
              ),

              const SizedBox(height: 16),

              // Country
              DropdownButtonFormField<String>(
                initialValue: _selectedCountry,
                style: TextStyle(
                  color: colorScheme.onSurface,
                ),
                dropdownColor: colorScheme.surface,
                decoration: const InputDecoration(
                  labelText: 'Country',
                  prefixIcon: Icon(Icons.public),
                  border: OutlineInputBorder(),
                ),
                items: _countries.map((country) {
                  return DropdownMenuItem<String>(
                    value: country,
                    child: Text(
                      country,
                      style: TextStyle(
                        color: colorScheme.onSurface,
                      ),
                    ),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    _selectedCountry = value;
                  });
                },
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please select your country';
                  }
                  return null;
                },
                onSaved: (value) {
                  _savedCountry = value!;
                },
              ),

              const SizedBox(height: 16),

              // Terms and Conditions
              FormField<bool>(
                initialValue: false,
                validator: (value) {
                  if (value != true) {
                    return 'You must accept the terms';
                  }
                  return null;
                },
                builder: (field) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CheckboxListTile(
                        contentPadding: EdgeInsets.zero,
                        title: Text(
                          'I accept the Terms and Conditions',
                          style: TextStyle(
                            color: colorScheme.onSurface,
                          ),
                        ),
                        value: field.value ?? false,
                        onChanged: (value) {
                          field.didChange(value);
                        },
                        controlAffinity:
                            ListTileControlAffinity.leading,
                      ),
                      if (field.hasError)
                        Padding(
                          padding: const EdgeInsets.only(left: 12),
                          child: Text(
                            field.errorText!,
                            style: TextStyle(
                              color: colorScheme.error,
                              fontSize: 12,
                            ),
                          ),
                        ),
                    ],
                  );
                },
              ),

              const SizedBox(height: 16),

              // Satisfaction Slider
              Text(
                'Satisfaction Level: ${_satisfaction.toInt()}/5',
                style: textTheme.titleMedium?.copyWith(
                  color: colorScheme.onSurface,
                ),
              ),

              Slider(
                value: _satisfaction,
                min: 1,
                max: 5,
                divisions: 4,
                label: _satisfaction.toInt().toString(),
                activeColor: colorScheme.primary,
                onChanged: (value) {
                  setState(() {
                    _satisfaction = value;
                  });
                },
              ),

              const SizedBox(height: 20),

              // Submit Button
              FilledButton.icon(
                onPressed: _submitForm,
                icon: const Icon(Icons.send),
                label: const Text('Submit'),
              ),

              const SizedBox(height: 10),

              // Reset Button
              OutlinedButton.icon(
                onPressed: _resetForm,
                icon: const Icon(Icons.refresh),
                label: const Text('Reset'),
              ),

              const SizedBox(height: 25),

              Text(
                'Submitted Registrations',
                style: textTheme.titleLarge?.copyWith(
                  color: colorScheme.onSurface,
                ),
              ),

              const SizedBox(height: 10),

              if (_registrations.isEmpty)
                Text(
                  'No registrations yet.',
                  style: textTheme.bodyMedium?.copyWith(
                    color: colorScheme.onSurface,
                  ),
                ),

              // Dismissible: swipe to delete a registration
              ..._registrations.asMap().entries.map((entry) {
                final index = entry.key;
                final registration = entry.value;

                return Dismissible(
                  key: ValueKey(
                    '${registration['email']}_$index',
                  ),
                  direction: DismissDirection.endToStart,
                  background: Container(
                    alignment: Alignment.centerRight,
                    padding: const EdgeInsets.only(right: 20),
                    color: colorScheme.error,
                    child: Icon(
                      Icons.delete,
                      color: colorScheme.onError,
                    ),
                  ),
                  onDismissed: (direction) {
                    setState(() {
                      _registrations.removeAt(index);
                    });

                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Registration deleted'),
                      ),
                    );
                  },
                  child: Card(
                    color: colorScheme.surfaceContainer,
                    child: ListTile(
                      leading: Icon(
                        Icons.person,
                        color: colorScheme.primary,
                      ),
                      title: Text(
                        registration['name']!,
                        style: TextStyle(
                          color: colorScheme.onSurface,
                        ),
                      ),
                      subtitle: Text(
                        '${registration['email']!}\n'
                        '${registration['country']!}',
                        style: TextStyle(
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ),
                      isThreeLine: true,
                    ),
                  ),
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}
