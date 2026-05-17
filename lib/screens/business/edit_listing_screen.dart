import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/theme/app_colors.dart';
import '../../models/food_listing.dart';
import '../../providers/app_provider.dart';
import '../../services/dummy_data.dart';
import '../../utils/validators.dart';
import '../../widgets/custom_text_field.dart';
import '../../widgets/primary_button.dart';

class EditListingScreen extends StatefulWidget {
  const EditListingScreen({super.key, required this.listingId});

  final String listingId;

  @override
  State<EditListingScreen> createState() => _EditListingScreenState();
}

class _EditListingScreenState extends State<EditListingScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _titleController;
  late TextEditingController _descController;
  late TextEditingController _originalController;
  late TextEditingController _discountController;
  late TextEditingController _qtyController;
  late TextEditingController _pickupController;
  late String _categoryId;
  late bool _isActive;
  FoodListing? _listing;

  @override
  void initState() {
    super.initState();
    _listing = context.read<AppProvider>().listingById(widget.listingId);
    _titleController = TextEditingController(text: _listing?.title ?? '');
    _descController = TextEditingController(text: _listing?.description ?? '');
    _originalController = TextEditingController(
      text: _listing?.originalPrice.toString() ?? '',
    );
    _discountController = TextEditingController(
      text: _listing?.discountedPrice.toString() ?? '',
    );
    _qtyController = TextEditingController(text: '${_listing?.quantity ?? 0}');
    _pickupController = TextEditingController(text: _listing?.pickupTime ?? '');
    _categoryId = _listing?.categoryId ?? 'bakery';
    _isActive = _listing?.isActive ?? true;
  }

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
    if (_listing == null || !_formKey.currentState!.validate()) return;

    final updated = _listing!.copyWith(
      title: _titleController.text.trim(),
      description: _descController.text.trim(),
      originalPrice: double.parse(_originalController.text),
      discountedPrice: double.parse(_discountController.text),
      quantity: int.parse(_qtyController.text),
      pickupTime: _pickupController.text.trim(),
      categoryId: _categoryId,
      isActive: _isActive,
    );

    context.read<AppProvider>().updateListing(updated);
    Navigator.pop(context);
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Listing updated')));
  }

  @override
  Widget build(BuildContext context) {
    if (_listing == null) {
      return Scaffold(
        appBar: AppBar(),
        body: const Center(child: Text('Listing not found')),
      );
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Edit Listing')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SwitchListTile(
                title: const Text('Listing Active'),
                subtitle: Text(_isActive ? 'Visible to customers' : 'Paused'),
                value: _isActive,
                activeThumbColor: AppColors.primary,
                onChanged: (v) => setState(() => _isActive = v),
              ),
              const SizedBox(height: 16),
              CustomTextField(
                controller: _titleController,
                label: 'Title',
                validator: (v) => Validators.required(v, 'Title'),
              ),
              const SizedBox(height: 16),
              CustomTextField(
                controller: _descController,
                label: 'Description',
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
                onChanged: (v) =>
                    setState(() => _categoryId = v ?? _categoryId),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: CustomTextField(
                      controller: _originalController,
                      label: 'Original Price',
                      keyboardType: TextInputType.number,
                      validator: (v) => Validators.required(v, 'Price'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: CustomTextField(
                      controller: _discountController,
                      label: 'Rescue Price',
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
                keyboardType: TextInputType.number,
                validator: (v) => Validators.required(v, 'Quantity'),
              ),
              const SizedBox(height: 16),
              CustomTextField(
                controller: _pickupController,
                label: 'Pickup Window',
                validator: (v) => Validators.required(v, 'Pickup time'),
              ),
              const SizedBox(height: 32),
              PrimaryButton(
                label: 'Save Changes',
                onPressed: _save,
                icon: Icons.save,
              ),
              const SizedBox(height: 12),
              OutlinedButton(
                onPressed: () {
                  context.read<AppProvider>().deleteListing(widget.listingId);
                  Navigator.pop(context);
                },
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.error,
                  side: const BorderSide(color: AppColors.error),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: const Text('Delete Listing'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
