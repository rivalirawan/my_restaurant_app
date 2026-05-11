import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../data/models/restaurant.dart';
import '../provider/detail_provider.dart';

class ReviewFormDialog extends StatefulWidget {
  final Restaurant restaurant;
  const ReviewFormDialog({super.key, required this.restaurant});

  @override
  State<ReviewFormDialog> createState() => _ReviewFormDialogState();
}

class _ReviewFormDialogState extends State<ReviewFormDialog> {
  late TextEditingController _nameController;
  late TextEditingController _reviewController;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController();
    _reviewController = TextEditingController();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _reviewController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Tambah Ulasan'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _nameController,
              decoration: const InputDecoration(labelText: 'Nama'),
            ),
            TextField(
              controller: _reviewController,
              decoration: const InputDecoration(labelText: 'Ulasan'),
              maxLines: 3,
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Batal'),
        ),
        ElevatedButton(
          onPressed: () async {
            if (_nameController.text.isNotEmpty &&
                _reviewController.text.isNotEmpty) {
              final provider = context.read<DetailProvider>();
              final scaffoldMessenger = ScaffoldMessenger.of(context);

              Navigator.pop(context);

              scaffoldMessenger.showSnackBar(
                const SnackBar(content: Text('Mengirim ulasan...')),
              );

              final success = await provider.postReview(
                widget.restaurant.id,
                _nameController.text,
                _reviewController.text,
              );

              if (success) {
                scaffoldMessenger.showSnackBar(
                  const SnackBar(content: Text('Ulasan berhasil ditambahkan!')),
                );
              } else {
                scaffoldMessenger.showSnackBar(
                  const SnackBar(content: Text('Gagal mengirim ulasan.')),
                );
              }
            }
          },
          child: const Text('Kirim'),
        ),
      ],
    );
  }
}
