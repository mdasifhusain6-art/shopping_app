import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

// Naya credit/debit card secure native validation form blocks ke sath save karne ke liye ye screen banayi gayi hai
class AddPaymentMethodScreen extends StatefulWidget {
  const AddPaymentMethodScreen({super.key});

  @override
  State<AddPaymentMethodScreen> createState() => _AddPaymentMethodScreenState();
}

class _AddPaymentMethodScreenState extends State<AddPaymentMethodScreen> {
  final _formKey = GlobalKey<FormState>();

  // State
  String _cardNumber = '';
  String _expiry = '';
  String _cvv = '';
  String _cardholderName = '';

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();
      
      debugPrint('Saving Card Data => Number: $_cardNumber, Expiry: $_expiry, CVV: $_cvv, Name: $_cardholderName');

      // Simulate save delay or logic here if needed
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Payment Method Added Successfully!'),
          backgroundColor: Colors.green.shade800,
        ),
      );

      // Return to the previous screen
      Navigator.pop(context);
    }
  }

  InputDecoration _buildInputDecoration(String hintText, {IconData? prefixIcon}) {
    return InputDecoration(
      hintText: hintText,
      hintStyle: const TextStyle(color: Colors.white38),
      filled: true,
      fillColor: const Color(0xFF1A1F29), // Dark blue-gray matching Cards
      prefixIcon: prefixIcon != null ? Icon(prefixIcon, color: Colors.white54) : null,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Color(0xFF6C63FF), width: 2), // Deep purple focus
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Colors.redAccent, width: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF13171E),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
        title: const Text(
          'Add Payment Method',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // ── Card Number ───────────────────────────────────────────────
              TextFormField(
                style: const TextStyle(color: Colors.white),
                keyboardType: TextInputType.number,
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  LengthLimitingTextInputFormatter(16),
                ],
                decoration: _buildInputDecoration('0000 0000 0000 0000', prefixIcon: Icons.credit_card),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter a card number';
                  }
                  if (value.length < 16) {
                    return 'Card number must be 16 digits';
                  }
                  return null;
                },
                onSaved: (value) => _cardNumber = value ?? '',
              ),
              const SizedBox(height: 20),

              // ── Expiry & CVV Row ──────────────────────────────────────────
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: TextFormField(
                      style: const TextStyle(color: Colors.white),
                      keyboardType: TextInputType.datetime,
                      maxLength: 5,
                      decoration: _buildInputDecoration('MM/YY').copyWith(counterText: ''),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Enter expiry';
                        }
                        if (!value.contains('/')) {
                          return 'Format MM/YY';
                        }
                        return null;
                      },
                      onSaved: (value) => _expiry = value ?? '',
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: TextFormField(
                      style: const TextStyle(color: Colors.white),
                      keyboardType: TextInputType.number,
                      obscureText: true,
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                        LengthLimitingTextInputFormatter(4),
                      ],
                      decoration: _buildInputDecoration('CVV'),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Enter CVV';
                        }
                        if (value.length < 3) {
                          return 'Invalid CVV';
                        }
                        return null;
                      },
                      onSaved: (value) => _cvv = value ?? '',
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // ── Cardholder Name ───────────────────────────────────────────
              TextFormField(
                style: const TextStyle(color: Colors.white),
                keyboardType: TextInputType.name,
                textCapitalization: TextCapitalization.words,
                decoration: _buildInputDecoration('Name on card', prefixIcon: Icons.person_outline),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter the cardholder name';
                  }
                  return null;
                },
                onSaved: (value) => _cardholderName = value ?? '',
              ),
              const SizedBox(height: 40),

              // ── Save Button ───────────────────────────────────────────────
              ElevatedButton(
                onPressed: _submitForm,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF6C63FF),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  elevation: 5,
                ),
                child: const Text(
                  'Save Card',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
