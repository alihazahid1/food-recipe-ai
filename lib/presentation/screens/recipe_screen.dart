import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import '../bloc/recipe_bloc.dart';
import '../bloc/recipe_event.dart';
import '../bloc/recipe_state.dart';

class RecipePage extends StatefulWidget {
  const RecipePage({Key? key}) : super(key: key);

  @override
  State<RecipePage> createState() => _RecipePageState();
}

class _RecipePageState extends State<RecipePage> {
  final TextEditingController _controller = TextEditingController();
  File? _selectedImage;

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: ImageSource.gallery);
    if (picked != null) {
      setState(() {
        _selectedImage = File(picked.path);
      });
      context.read<RecipeBloc>().add(GenerateRecipeEvent(imagePath: picked.path));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("AI Recipe Generator"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            // 🔹 Search box
            TextField(
              controller: _controller,
              decoration: InputDecoration(
                hintText: "Enter ingredients or dish name",
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 10),

            // 🔹 Action buttons
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () {
                      final prompt = _controller.text.trim();
                      if (prompt.isNotEmpty) {
                        context.read<RecipeBloc>().add(
                          GenerateRecipeEvent(prompt: prompt),
                        );
                      }
                    },
                    icon: const Icon(Icons.auto_awesome),
                    label: const Text("Generate Recipe"),
                  ),
                ),
                const SizedBox(width: 10),
                ElevatedButton(
                  onPressed: () async {
                    final pickedFile = await ImagePicker().pickImage(source: ImageSource.gallery);
                    if (pickedFile != null) {
                      context.read<RecipeBloc>().add(
                        GenerateRecipeEvent(imagePath: pickedFile.path),
                      );
                    }
                  },
                  child: const Text("Gallery"),
                ),

              ],
            ),

            const SizedBox(height: 12),

            // 🔹 Recipe display
            Expanded(
              child: BlocBuilder<RecipeBloc, RecipeState>(
                builder: (context, state) {
                  if (state is RecipeInitial) {
                    return Center(
                      child:Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Container(
                          height: 300,
                          width: 300,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(32)
                          ),
                          child: Image.asset("assets/chef.jpg", fit: BoxFit.cover),
                        ),
                      ),
                    );
                  } else if (state is RecipeLoading) {
                    return const Center(child: CircularProgressIndicator());
                  } else if (state is RecipeLoaded) {
                    return _buildRecipeCard(state);
                  } else if (state is RecipeError) {
                    return Center(child: Text("❌ ${state.message}"));
                  }
                  return const SizedBox();
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// 🔹 Beautiful recipe card like screenshot
  Widget _buildRecipeCard(RecipeLoaded state) {
    return SingleChildScrollView(
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        elevation: 3,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Recipe image (picked or placeholder)
            ClipRRect(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
              child: _selectedImage != null
                  ? Image.file(_selectedImage!, height: 200, width: double.infinity, fit: BoxFit.cover)
                  : Image.asset("assets/chef.jpg",
                  height: 200, width: double.infinity, fit: BoxFit.cover),
            ),

            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(state.recipe.title,
                      style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),

                  const SizedBox(height: 10),
                  ExpansionTile(
                    title: const Text("Ingredients", style: TextStyle(fontWeight: FontWeight.bold)),
                    children: state.recipe.ingredients
                        .map((i) => ListTile(
                      leading: const Icon(Icons.check_circle_outline, color: Colors.green),
                      title: Text(i),
                    ))
                        .toList(),
                  ),
                  ExpansionTile(
                    title: const Text("Directions", style: TextStyle(fontWeight: FontWeight.bold)),
                    children: state.recipe.steps
                        .asMap()
                        .entries
                        .map((e) => ListTile(
                      leading: CircleAvatar(
                        radius: 14,
                        child: Text("${e.key + 1}"),
                      ),
                      title: Text(e.value),
                    ))
                        .toList(),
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
