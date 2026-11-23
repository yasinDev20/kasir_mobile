import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:image_picker/image_picker.dart';
import 'package:kasir_mobile/core/widgets/widgets.dart';
import 'package:path_provider/path_provider.dart';

import 'package:kasir_mobile/features/products/domain/entities/product_entity.dart';
import 'package:kasir_mobile/features/products/presentation/bloc/products_bloc.dart';

enum Mode { add, edit }

class ProductDetailPage extends StatefulWidget {
  const ProductDetailPage({super.key, required this.pageMode, this.product});

  final Mode pageMode;
  final ProductEntity? product;

  @override
  State<ProductDetailPage> createState() => _ProductDetailPageState();
}

class _ProductDetailPageState extends State<ProductDetailPage> {
  final _formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final priceController = TextEditingController();
  final notesController = TextEditingController();

  final imagePicker = ImagePicker();

  String? imageError;
  File? selectedImage;

  @override
  void initState() {
    super.initState();

    if (widget.pageMode == Mode.edit) {
      final product = widget.product!;
      nameController.text = product.name;
      priceController.text = product.price.toString();
      notesController.text = product.notes;
    }
  }

  @override
  void dispose() {
    nameController.dispose();
    priceController.dispose();
    notesController.dispose();
    super.dispose();
  }

  Future<void> pickImage() async {
    final image = await imagePicker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 80,
    );

    if (image == null) return;

    setState(() {
      selectedImage = File(image.path);
    });
  }

  Future<void> saveProduct() async {
    if (selectedImage == null && widget.pageMode == Mode.add) {
      setState(() {
        imageError = 'Gambar wajib ditambahkan';
      });
    }

    if (!_formKey.currentState!.validate() || imageError != null) return;

    final now = DateTime.now();

    final product = ProductEntity(
      id: widget.product?.id,
      name: nameController.text.trim(),
      price: int.parse(priceController.text),
      notes: notesController.text.trim(),
      imagePath: widget.product?.imagePath,
      createdAt: widget.pageMode == Mode.edit ? widget.product!.createdAt : now,
      updatedAt: now,
    );

    if (widget.pageMode == Mode.add) {
      context.read<ProductsBloc>().add(
        AddProductEvent(product: product, image: selectedImage!),
      );
    } else {
      context.read<ProductsBloc>().add(
        EditProductEvent(product: product, image: selectedImage),
      );
    }
  }

  Widget buildImage() {
    final imagePath = selectedImage?.path ?? widget.product?.imagePath;

    if (imagePath != null && imagePath.isNotEmpty) {
      return Image.file(
        File(imagePath),
        width: 120,
        height: 120,
        fit: BoxFit.cover,
        errorBuilder: (_, _, _) => const Icon(Icons.broken_image, size: 80),
      );
    }

    return Icon(
      Icons.add_photo_alternate_rounded,
      size: 80,
      color: Theme.of(context).colorScheme.primary,
      semanticLabel: 'yuhu',
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.pageMode == Mode.add ? 'Tambah produk' : 'Edit produk',
        ),
      ),
      body: SingleChildScrollView(
        child: BlocConsumer<ProductsBloc, ProductsState>(
          listener: (context, state) {
            if (state.status == ProductsStatus.addProduct) {
              showMySnackbar(
                context: context,
                text: 'Berhasil menambahkan ${nameController.text.trim()}',
                color: SnackbarColor.success,
              );
            }
            if (state.status == ProductsStatus.editProduct) {
              showMySnackbar(
                context: context,
                text: 'Berhasil mengedit ${nameController.text.trim()}',
                color: SnackbarColor.success,
              );
            }
            if (state.status == ProductsStatus.deleteProduct) {
              showMySnackbar(
                context: context,
                text: 'Berhasil menghapus ${nameController.text.trim()}',
                color: SnackbarColor.erorr,
              );
            }
          },
          builder: (context, state) {
            return Padding(
              padding: const EdgeInsets.all(16),
              child: Form(
                key: _formKey,
                child: Column(
                  spacing: 16,
                  children: [
                    //image
                    Column(
                      spacing: 8,
                      children: [
                        InkWell(
                          onTap: pickImage,
                          borderRadius: BorderRadius.circular(12),
                          child: Container(
                            width: 140,
                            height: 140,
                            decoration: BoxDecoration(
                              color: Theme.of(context)
                                  .colorScheme
                                  .surfaceContainerHighest,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            clipBehavior: Clip.antiAlias,
                            child: Center(child: buildImage()),
                          ),
                        ),
                        if (imageError != null)
                          Align(
                            alignment: Alignment.center,
                            child: Text(
                              imageError!,
                              style: TextStyle(
                                color: Theme.of(context).colorScheme.error,
                                fontSize: 12,
                              ),
                            ),
                          ),
                      ],
                    ),

                    TextFormField(
                      validator: FormBuilderValidators.required(),
                      controller: nameController,
                      decoration: const InputDecoration(
                        labelText: 'Nama',
                        border: OutlineInputBorder(),
                      ),
                    ),

                    TextFormField(
                      validator: FormBuilderValidators.numeric(),
                      controller: priceController,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        labelText: 'Harga',
                        border: OutlineInputBorder(),
                      ),
                    ),

                    TextField(
                      controller: notesController,
                      maxLines: 3,
                      decoration: const InputDecoration(
                        labelText: 'Keterangan lainnya',
                        border: OutlineInputBorder(),
                      ),
                    ),

                    if (widget.pageMode == Mode.add)
                      FilledButton(
                        onPressed: state.status != ProductsStatus.loading
                            ? saveProduct
                            : null,
                        child: Text(
                          state.status != ProductsStatus.loading
                              ? 'Tambahkan'
                              : 'loading',
                        ),
                      ),

                    if (widget.pageMode == Mode.edit)
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          FilledButton(
                            onPressed: state.status != ProductsStatus.loading
                                ? () {}
                                : null,
                            style: const ButtonStyle(
                              backgroundColor: WidgetStatePropertyAll(
                                Colors.red,
                              ),
                            ),
                            child: const Text('Hapus'),
                          ),
                          FilledButton(
                            onPressed: state.status != ProductsStatus.loading
                                ? saveProduct
                                : null,
                            child: const Text('Simpan perubahan'),
                          ),
                        ],
                      ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
