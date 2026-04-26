import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/cart_provider.dart';
import '../utils/constants.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _addressController = TextEditingController();
  final _cityController = TextEditingController();
  final _zipController = TextEditingController();

  String _paymentMethod = 'Credit Card';
  bool _isPlacingOrder = false;

  @override
  Widget build(BuildContext context) {
    final cartProvider = Provider.of<CartProvider>(context);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Checkout'),
        backgroundColor: AppColors.surface,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildSection('Shipping Information'),
              const SizedBox(height: 16),
              _buildShippingForm(),
              const SizedBox(height: 24),
              _buildSection('Payment Method'),
              const SizedBox(height: 16),
              _buildPaymentMethods(),
              const SizedBox(height: 24),
              _buildSection('Order Summary'),
              const SizedBox(height: 16),
              _buildOrderSummary(cartProvider),
              const SizedBox(height: 24),
              _buildPlaceOrderButton(cartProvider, context),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSection(String title) {
    return Text(
      title,
      style: AppTextStyles.subheading.copyWith(fontSize: 18),
    );
  }

  Widget _buildShippingForm() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
          ),
        ],
      ),
      child: Column(
        children: [
          TextFormField(
            controller: _nameController,
            style: const TextStyle(color: AppColors.primary),
            decoration: const InputDecoration(
              labelText: 'Full Name',
              prefixIcon: Icon(Icons.person, color: AppColors.accent),
              border: OutlineInputBorder(),
            ),
            validator: (value) => value!.isEmpty ? 'Enter your name' : null,
          ),
          const SizedBox(height: 12),
          TextFormField(
            controller: _phoneController,
            style: const TextStyle(color: AppColors.primary),
            decoration: const InputDecoration(
              labelText: 'Phone Number',
              prefixIcon: Icon(Icons.phone, color: AppColors.accent),
              border: OutlineInputBorder(),
            ),
            keyboardType: TextInputType.phone,
            validator: (value) => value!.isEmpty ? 'Enter phone number' : null,
          ),
          const SizedBox(height: 12),
          TextFormField(
            controller: _addressController,
            style: const TextStyle(color: AppColors.primary),
            decoration: const InputDecoration(
              labelText: 'Address',
              prefixIcon: Icon(Icons.location_on, color: AppColors.accent),
              border: OutlineInputBorder(),
            ),
            validator: (value) => value!.isEmpty ? 'Enter address' : null,
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: TextFormField(
                  controller: _cityController,
                  style: const TextStyle(color: AppColors.primary),
                  decoration: const InputDecoration(
                    labelText: 'City',
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) => value!.isEmpty ? 'Enter city' : null,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: TextFormField(
                  controller: _zipController,
                  style: const TextStyle(color: AppColors.primary),
                  decoration: const InputDecoration(
                    labelText: 'ZIP Code',
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) => value!.isEmpty ? 'Enter ZIP' : null,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPaymentMethods() {
    final methods = ['Credit Card', 'PayPal', 'Cash on Delivery'];
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
          ),
        ],
      ),
      child: Column(
        children: methods.map((method) {
          return RadioListTile<String>(
            title:
                Text(method, style: const TextStyle(color: AppColors.primary)),
            value: method,
            groupValue: _paymentMethod,
            onChanged: (value) {
              setState(() {
                _paymentMethod = value!;
              });
            },
            activeColor: AppColors.accent,
          );
        }).toList(),
      ),
    );
  }

  Widget _buildOrderSummary(CartProvider cart) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Items (${cart.itemCount})', style: AppTextStyles.body),
              Text('\$${cart.totalAmount.toStringAsFixed(2)}',
                  style: const TextStyle(color: AppColors.primary)),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Shipping', style: AppTextStyles.body),
              Text(
                  cart.shippingCost == 0
                      ? 'Free'
                      : '\$${cart.shippingCost.toStringAsFixed(2)}',
                  style: const TextStyle(color: AppColors.primary)),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Tax', style: AppTextStyles.body),
              Text('\$${cart.taxAmount.toStringAsFixed(2)}',
                  style: const TextStyle(color: AppColors.primary)),
            ],
          ),
          const Divider(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Total', style: AppTextStyles.subheading),
              Text(
                '\$${cart.grandTotal.toStringAsFixed(2)}',
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: AppColors.accent,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPlaceOrderButton(CartProvider cart, BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 55,
      child: ElevatedButton(
        onPressed: _isPlacingOrder
            ? null
            : () async {
                if (_formKey.currentState!.validate()) {
                  setState(() {
                    _isPlacingOrder = true;
                  });

                  await Future.delayed(const Duration(seconds: 2));

                  setState(() {
                    _isPlacingOrder = false;
                  });

                  cart.clearCart();

                  showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      title: const Icon(Icons.check_circle,
                          color: AppColors.accent, size: 60),
                      content: const Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text('Order Placed Successfully!',
                              style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.primary)),
                          SizedBox(height: 8),
                          Text('Your order has been confirmed.',
                              style: TextStyle(color: AppColors.grey)),
                        ],
                      ),
                      actions: [
                        TextButton(
                          onPressed: () {
                            Navigator.pop(context);
                            Navigator.pop(context);
                          },
                          child: const Text('Continue Shopping',
                              style: TextStyle(color: AppColors.accent)),
                        ),
                      ],
                    ),
                  );
                }
              },
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.accent,
          foregroundColor: AppColors.primary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: _isPlacingOrder
            ? const CircularProgressIndicator(color: AppColors.primary)
            : const Text('Place Order', style: TextStyle(fontSize: 18)),
      ),
    );
  }
}
