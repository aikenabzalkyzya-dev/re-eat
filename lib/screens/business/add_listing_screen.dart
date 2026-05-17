import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart';

import '../../core/theme/app_colors.dart';
import '../../models/food_listing.dart';
import '../../providers/app_provider.dart';
import '../../services/dummy_data.dart';
import '../../utils/validators.dart';
import '../../widgets/custom_text_field.dart';
import '../../widgets/primary_button.dart';

class AddListingScreen extends StatefulWidget {
  const AddListingScreen({super.key});

  @override
  State<AddListingScreen> createState() => _AddListingScreenState();
}

class _AddListingScreenState extends State<AddListingScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descController = TextEditingController();
  final _originalController = TextEditingController();
  final _discountController = TextEditingController();
  final _qtyController = TextEditingController(text: '5');
  final _pickupController = TextEditingController(text: '6:00 PM - 8:00 PM');
  String _categoryId = 'bakery';

  @override
  void dispose() {
    _titleController.dispose();
    _descController.dispose();
    _originalController.dispose();
    _discountController.dispose();
    _qtyController.dispose();
    _pickupController.dispose();
    super.dispose();
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;

    final listing = FoodListing(
      id: const Uuid().v4(),
      title: _titleController.text.trim(),
      description: _descController.text.trim(),
      imageUrl:
          'https://images.unsplash.com/photo-1509440159596-0249088772ff?w=400&h=300&fit=crop',
      originalPrice: double.parse(_originalController.text),
      discountedPrice: double.parse(_discountController.text),
      quantity: int.parse(_qtyController.text),
      pickupTime: _pickupController.text.trim(),
      categoryId: _categoryId,
      isActive: true,
      soldCount: 0,
    );

    context.read<AppProvider>().addListing(listing);
    Navigator.pop(context);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Listing created successfully')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add Food Listing')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                height: 160,
                decoration: BoxDecoration(
                  gradient: AppColors.primaryGradient,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.add_photo_alternate_outlined,
                        color: Colors.white,
                        size: 48,
                      ),
                      SizedBox(height: 8),
                      Text(
                        'Tap to add photo',
                        style: TextStyle(color: Colors.white70),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              CustomTextField(
                controller: _titleController,
                label: 'Title',
                hint: 'Surprise Bakery Box',
                validator: (v) => Validators.required(v, 'Title'),
              ),
              const SizedBox(height: 16),
              CustomTextField(
                controller: _descController,
                label: 'Description',
                hint: 'Describe the rescued food',
                maxLines: 3,
                validator: (v) => Validators.required(v, 'Description'),
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                initialValue: _categoryId,
                decoration: const InputDecoration(labelText: 'Category'),
                items: DummyData.categories
                    .where((c) => c.id != 'all')
                    .map(
                      (c) => DropdownMenuItem(
                        value: c.id,
                        child: Text('${c.icon} ${c.name}'),
                      ),
                    )
                    .toList(),
                onChanged: (v) => setState(() => _categoryId = v ?? 'bakery'),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: CustomTextField(
                      controller: _originalController,
                      label: 'Original Price',
                      hint: '24.99',
                      keyboardType: TextInputType.number,
                      validator: (v) => Validators.required(v, 'Price'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: CustomTextField(
                      controller: _discountController,
                      label: 'Rescue Price',
                      hint: '7.99',
                      keyboardType: TextInputType.number,
                      validator: (v) => Validators.required(v, 'Price'),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              CustomTextField(
                controller: _qtyController,
                label: 'Quantity',
                hint: '5',
                keyboardType: TextInputType.number,
                validator: (v) => Validators.required(v, 'Quantity'),
              ),
              const SizedBox(height: 16),
              CustomTextField(
                controller: _pickupController,
                label: 'Pickup Window',
                hint: '6:00 PM - 8:00 PM',
                validator: (v) => Validators.required(v, 'Pickup time'),
              ),
              const SizedBox(height: 32),
              PrimaryButton(
                label: 'Publish Listing',
                onPressed: _save,
                icon: Icons.publish,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
