import 'package:flutter/material.dart';
import 'package:translator/translator.dart';
import '../models/recipe_model.dart';
import '../services/storage_service.dart';

class DetailScreen extends StatefulWidget {
  final Recipe recipe;

  const DetailScreen({super.key, required this.recipe});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  final StorageService _storageService = StorageService();
  final GoogleTranslator _translator = GoogleTranslator();

  late TextEditingController _noteController;
  late String _displayedInstructions;
  bool _isSaved = false;
  bool _isTranslating = false;

  @override
  void initState() {
    super.initState();
    _noteController = TextEditingController(text: widget.recipe.personalNote);
    _displayedInstructions = widget.recipe.instructions;
    _initData();
  }

  Future<void> _initData() async {
    final existing = await _storageService.getSavedRecipeById(widget.recipe.id);
    if (existing != null && mounted) {
      setState(() {
        _isSaved = true;
        _noteController.text = existing.personalNote;
        _displayedInstructions = existing.instructions;
      });
      return;
    }
    await _translateInstructions();
  }

  Future<void> _translateInstructions() async {
    if (widget.recipe.instructions.trim().isEmpty) return;

    setState(() => _isTranslating = true);
    try {
      final translation = await _translator.translate(
        widget.recipe.instructions,
        from: 'en',
        to: 'id',
      );
      if (!mounted) return;
      setState(() {
        _displayedInstructions = translation.text;
        _isTranslating = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() => _isTranslating = false);
    }
  }

  Future<void> _saveRecipe() async {
    final updatedRecipe = Recipe(
      id: widget.recipe.id,
      title: widget.recipe.title,
      category: widget.recipe.category,
      area: widget.recipe.area,
      instructions: _displayedInstructions,
      thumbnail: widget.recipe.thumbnail,
      personalNote: _noteController.text.trim(),
    );

    await _storageService.saveOrUpdateRecipe(updatedRecipe);
    if (!mounted) return;

    setState(() => _isSaved = true);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Resep (Bahasa Indonesia) & catatan berhasil disimpan!'),
      ),
    );
  }

  Future<void> _deleteRecipe() async {
    await _storageService.removeRecipe(widget.recipe.id);
    if (!mounted) return;

    setState(() {
      _isSaved = false;
      _noteController.clear();
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Resep dihapus dari daftar favorit.')),
    );
  }

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final recipe = widget.recipe;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Resep'),
        actions: [
          if (_isSaved)
            IconButton(
              icon: const Icon(Icons.delete_outline, color: Colors.red),
              tooltip: 'Hapus dari Favorit',
              onPressed: _deleteRecipe,
            ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network(
              recipe.thumbnail,
              width: double.infinity,
              height: 240,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(
                height: 240,
                color: Colors.grey.shade300,
                child: const Center(child: Icon(Icons.restaurant, size: 64)),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    recipe.title,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    children: [
                      Chip(
                        avatar: const Icon(Icons.category, size: 16),
                        label: Text(recipe.category),
                      ),
                      Chip(
                        avatar: const Icon(Icons.public, size: 16),
                        label: Text(recipe.area),
                      ),
                    ],
                  ),
                  const Divider(height: 28),
                  const Text(
                    'Catatan Pribadi (Offline)',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    controller: _noteController,
                    maxLines: 2,
                    decoration: InputDecoration(
                      hintText: 'Tulis catatan memasak (misal: kurangi garam, tambah cabai)...',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton.icon(
                      onPressed: _saveRecipe,
                      icon: Icon(_isSaved ? Icons.check_circle : Icons.bookmark_add),
                      label: Text(
                        _isSaved
                            ? 'Perbarui Favorit & Catatan'
                            : 'Simpan ke Favorit Lokal',
                      ),
                    ),
                  ),
                  const Divider(height: 28),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Langkah Pembuatan',
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                      if (_isTranslating)
                        const Row(
                          children: [
                            SizedBox(
                              width: 14,
                              height: 14,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            ),
                            SizedBox(width: 6),
                            Text(
                              'Menerjemahkan...',
                              style: TextStyle(fontSize: 12, color: Colors.grey),
                            ),
                          ],
                        ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    _displayedInstructions,
                    style: const TextStyle(fontSize: 14.5, height: 1.5),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}