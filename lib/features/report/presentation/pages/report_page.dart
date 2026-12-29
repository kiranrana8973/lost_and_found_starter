import 'package:lost_and_found_starter/core/widgets/my_dropdown_field.dart';
import 'package:lost_and_found_starter/core/widgets/my_loading_button.dart';
import 'package:lost_and_found_starter/core/widgets/my_text_field.dart';
import 'package:material_ui/material_ui.dart';

enum ReportType { lost, found }

class ReportPage extends StatefulWidget {
  const ReportPage({super.key});

  @override
  State<ReportPage> createState() => _ReportPageState();
}

class _ReportPageState extends State<ReportPage> {
  final _formKey = GlobalKey<FormState>();
  final _itemNameController = TextEditingController();
  final _locationController = TextEditingController();
  final _commentController = TextEditingController();

  static const _categories = [
    'Electronics',
    'Wallet & Cards',
    'Keys',
    'Documents',
    'Bags',
    'Clothing',
    'Jewelry',
    'Other',
  ];

  String? _selectedCategory;
  ReportType _reportType = ReportType.lost;

  bool get _isLoading => false;
  bool get _isLoadingCategories => false;

  @override
  void dispose() {
    _itemNameController.dispose();
    _locationController.dispose();
    _commentController.dispose();
    super.dispose();
  }

  void _pickImage() {}

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            InkWell(
              onTap: _pickImage,
              borderRadius: BorderRadius.circular(12),
              child: Container(
                height: 200,
                clipBehavior: Clip.antiAlias,
                decoration: BoxDecoration(
                  color: colorScheme.surfaceContainerHighest,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: colorScheme.outline),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.add_photo_alternate_outlined,
                      size: 48,
                      color: colorScheme.onSurfaceVariant,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Tap to add a photo',
                      style: TextStyle(color: colorScheme.onSurfaceVariant),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            SegmentedButton<ReportType>(
              segments: const [
                ButtonSegment(
                  value: ReportType.lost,
                  label: Text('Lost'),
                  icon: Icon(Icons.search_off_outlined),
                ),
                ButtonSegment(
                  value: ReportType.found,
                  label: Text('Found'),
                  icon: Icon(Icons.check_circle_outline),
                ),
              ],
              selected: {_reportType},
              showSelectedIcon: false,
              onSelectionChanged: (selection) =>
                  setState(() => _reportType = selection.first),
            ),
            const SizedBox(height: 16),
            MyTextField(
              controller: _itemNameController,
              textCapitalization: TextCapitalization.sentences,
              labelText: 'Item Name',
              prefixIcon: Icons.inventory_2_outlined,
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Please enter the item name';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            MyDropdownField<String>(
              labelText: 'Category',
              prefixIcon: Icons.category_outlined,
              items: _categories,
              itemLabel: (category) => category,
              value: _selectedCategory,
              isLoading: _isLoadingCategories,
              loadingText: 'Loading categories...',
              onChanged: (value) => setState(() => _selectedCategory = value),
              validator: (value) =>
                  value == null ? 'Please select a category' : null,
            ),
            const SizedBox(height: 16),
            MyTextField(
              controller: _locationController,
              textCapitalization: TextCapitalization.sentences,
              labelText: 'Location',
              prefixIcon: Icons.location_on_outlined,
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Please enter the location';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            MyTextField(
              controller: _commentController,
              textCapitalization: TextCapitalization.sentences,
              keyboardType: TextInputType.multiline,
              textInputAction: TextInputAction.newline,
              minLines: 4,
              maxLines: 6,
              labelText: 'Comment',
              hintText: 'Add any details that help identify the item',
            ),
            const SizedBox(height: 24),
            MyLoadingButton(
              text: 'Report Item',
              loadingText: 'Submitting...',
              icon: Icons.send,
              isLoading: _isLoading,
              onPressed: _submit,
            ),
          ],
        ),
      ),
    );
  }
}
