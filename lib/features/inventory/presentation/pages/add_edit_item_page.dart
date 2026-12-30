import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:stocka/core/constants/app_assets.dart';
import 'package:stocka/core/constants/app_constants.dart';
import 'package:stocka/core/constants/app_strings.dart';
import 'package:stocka/core/utils/responsive.dart';
import 'package:stocka/core/widgets/animated_entrance.dart';
import 'package:stocka/core/widgets/app_button.dart';
import 'package:stocka/core/widgets/app_card.dart';
import 'package:stocka/core/widgets/app_text_field.dart';
import 'package:stocka/core/widgets/screen_header_banner.dart';
import 'package:stocka/features/inventory/domain/entities/stock_item.dart';
import 'package:stocka/features/inventory/presentation/controllers/inventory_controller.dart';

/// Responsive form page with editorial header banner for adding or editing stock items.
class AddEditItemPage extends StatefulWidget {
  const AddEditItemPage({
    super.key,
    required this.controller,
    required this.currencySymbol,
    required this.defaultThreshold,
    this.existingItem,
  });

  final InventoryController controller;
  final String currencySymbol;
  final int defaultThreshold;
  final StockItem? existingItem;

  @override
  State<AddEditItemPage> createState() => _AddEditItemPageState();
}

class _AddEditItemPageState extends State<AddEditItemPage> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _nameController;
  late final TextEditingController _skuController;
  late final TextEditingController _categoryController;
  late final TextEditingController _quantityController;
  late final TextEditingController _priceController;
  late final TextEditingController _thresholdController;
  late final TextEditingController _supplierController;
  late final TextEditingController _notesController;

  bool _isSaving = false;

  bool get _isEditing => widget.existingItem != null;

  @override
  void initState() {
    super.initState();
    final item = widget.existingItem;
    _nameController = TextEditingController(text: item?.name ?? '');
    _skuController = TextEditingController(text: item?.sku ?? '');
    _categoryController = TextEditingController(text: item?.category ?? '');
    _quantityController = TextEditingController(
      text: item != null ? '${item.quantity}' : '0',
    );
    _priceController = TextEditingController(
      text: item != null ? item.unitPrice.toStringAsFixed(2) : '',
    );
    _thresholdController = TextEditingController(
      text: '${item?.lowStockThreshold ?? widget.defaultThreshold}',
    );
    _supplierController = TextEditingController(text: item?.supplier ?? '');
    _notesController = TextEditingController(text: item?.notes ?? '');
  }

  @override
  void dispose() {
    _nameController.dispose();
    _skuController.dispose();
    _categoryController.dispose();
    _quantityController.dispose();
    _priceController.dispose();
    _thresholdController.dispose();
    _supplierController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isSaving = true);

    final existing = widget.existingItem;
    final item = StockItem(
      id: existing?.id ?? 'sku-${DateTime.now().microsecondsSinceEpoch}',
      name: _nameController.text.trim(),
      sku: _skuController.text.trim().toUpperCase(),
      category: _categoryController.text.trim(),
      quantity: int.parse(_quantityController.text.trim()),
      unitPrice: double.parse(_priceController.text.trim()),
      lowStockThreshold: int.parse(_thresholdController.text.trim()),
      supplier: _supplierController.text.trim(),
      notes: _notesController.text.trim(),
      updatedAt: DateTime.now(),
    );

    final error = _isEditing
        ? await widget.controller.editItem(item)
        : await widget.controller.createItem(item);

    if (!mounted) return;
    setState(() => _isSaving = false);

    if (error != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(error)),
      );
      return;
    }

    Navigator.of(context).pop();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          _isEditing
              ? 'Updated "${item.name}".'
              : 'Added "${item.name}" to inventory.',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isWide = !context.isCompact;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          _isEditing ? AppStrings.editItemTitle : AppStrings.addItemTitle,
        ),
      ),
      body: SafeArea(
        child: Align(
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 740),
            child: Form(
              key: _formKey,
              child: ListView(
                padding: EdgeInsets.all(context.horizontalPadding),
                children: [
                  AnimatedEntrance(
                    child: ScreenHeaderBanner(
                      imageAsset: _isEditing
                          ? AppAssets.forCategory(
                              widget.existingItem!.category,
                            )
                          : AppAssets.addItemBanner,
                      badgeLabel: _isEditing ? 'EDIT SKU' : 'NEW SKU',
                      badgeIcon: _isEditing
                          ? Icons.edit_rounded
                          : Icons.add_box_rounded,
                      title: _isEditing
                          ? 'Refine Product Details'
                          : 'Catalog New Stock',
                      subtitle: _isEditing
                          ? 'Keep quantities, pricing, and supplier records accurate.'
                          : 'Add a product to start monitoring value and restock levels.',
                      height: 146,
                    ),
                  ),
                  const SizedBox(height: AppConstants.spaceMD),
                  AnimatedEntrance(
                    delay: const Duration(milliseconds: 80),
                    child: AppCard(
                      padding: const EdgeInsets.all(AppConstants.spaceLG),
                      child: Column(
                        children: [
                          AppTextField(
                            label: 'Product Name',
                            controller: _nameController,
                            hintText: 'e.g. Wireless Barcode Scanner',
                            prefixIcon: Icons.inventory_2_rounded,
                            validator: (value) =>
                                (value == null || value.trim().isEmpty)
                                    ? 'Enter a product name.'
                                    : null,
                          ),
                          const SizedBox(height: AppConstants.spaceMD),
                          if (isWide)
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(child: _skuField()),
                                const SizedBox(width: AppConstants.spaceMD),
                                Expanded(child: _categoryField()),
                              ],
                            )
                          else ...[
                            _skuField(),
                            const SizedBox(height: AppConstants.spaceMD),
                            _categoryField(),
                          ],
                          const SizedBox(height: AppConstants.spaceMD),
                          if (isWide)
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(child: _quantityField()),
                                const SizedBox(width: AppConstants.spaceMD),
                                Expanded(child: _priceField()),
                                const SizedBox(width: AppConstants.spaceMD),
                                Expanded(child: _thresholdField()),
                              ],
                            )
                          else ...[
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(child: _quantityField()),
                                const SizedBox(width: AppConstants.spaceSM),
                                Expanded(child: _thresholdField()),
                              ],
                            ),
                            const SizedBox(height: AppConstants.spaceMD),
                            _priceField(),
                          ],
                          const SizedBox(height: AppConstants.spaceMD),
                          AppTextField(
                            label: 'Supplier',
                            controller: _supplierController,
                            hintText: 'e.g. Apex Tech Supplies',
                            prefixIcon: Icons.local_shipping_rounded,
                            validator: (value) =>
                                (value == null || value.trim().isEmpty)
                                    ? 'Enter a supplier name.'
                                    : null,
                          ),
                          const SizedBox(height: AppConstants.spaceMD),
                          AppTextField(
                            label: 'Notes (Optional)',
                            controller: _notesController,
                            hintText:
                                'Specifications, storage aisle, or reorder notes...',
                            maxLines: 3,
                            textInputAction: TextInputAction.done,
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: AppConstants.spaceLG),
                  AppButton(
                    label: _isEditing ? AppStrings.update : AppStrings.save,
                    icon: _isEditing ? Icons.check_rounded : Icons.add_rounded,
                    isLoading: _isSaving,
                    expand: true,
                    onPressed: _submit,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _skuField() => AppTextField(
        label: 'SKU Code',
        controller: _skuController,
        hintText: 'e.g. STK-EL-120',
        prefixIcon: Icons.qr_code_2_rounded,
        validator: (value) =>
            (value == null || value.trim().isEmpty) ? 'Enter a SKU code.' : null,
      );

  Widget _categoryField() => AppTextField(
        label: 'Category',
        controller: _categoryController,
        hintText: 'e.g. Electronics',
        prefixIcon: Icons.category_rounded,
        validator: (value) =>
            (value == null || value.trim().isEmpty) ? 'Enter a category.' : null,
      );

  Widget _quantityField() => AppTextField(
        label: 'Quantity',
        controller: _quantityController,
        keyboardType: TextInputType.number,
        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        validator: (value) {
          final parsed = int.tryParse(value ?? '');
          if (parsed == null || parsed < 0) return 'Invalid qty.';
          return null;
        },
      );

  Widget _thresholdField() => AppTextField(
        label: 'Low Alert At',
        controller: _thresholdController,
        keyboardType: TextInputType.number,
        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        validator: (value) {
          final parsed = int.tryParse(value ?? '');
          if (parsed == null || parsed < 0) return 'Invalid value.';
          return null;
        },
      );

  Widget _priceField() => AppTextField(
        label: 'Unit Price',
        controller: _priceController,
        prefixText: '${widget.currencySymbol} ',
        keyboardType: const TextInputType.numberWithOptions(decimal: true),
        validator: (value) {
          final parsed = double.tryParse(value ?? '');
          if (parsed == null || parsed < 0) return 'Enter a valid price.';
          return null;
        },
      );
}
