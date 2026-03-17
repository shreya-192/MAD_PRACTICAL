import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ItemListFlutter',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const ItemListScreen(),
    );
  }
}

class ListItem {
  final String title;
  final String subtitle;
  final IconData icon;

  const ListItem({
    required this.title,
    required this.subtitle,
    required this.icon,
  });
}

class ItemListScreen extends StatefulWidget {
  const ItemListScreen({super.key});

  @override
  State<ItemListScreen> createState() => _ItemListScreenState();
}

class _ItemListScreenState extends State<ItemListScreen> {
  final List<ListItem> _items = [
    const ListItem(
      title: 'Item 1: Alpha',
      subtitle: 'Introduction item in the list.',
      icon: Icons.looks_one_outlined,
    ),
    const ListItem(
      title: 'Item 2: Bravo',
      subtitle: 'Shows a subtitle under the title.',
      icon: Icons.looks_two_outlined,
    ),
    const ListItem(
      title: 'Item 3: Charlie',
      subtitle: 'Demonstrates dynamic list generation.',
      icon: Icons.looks_3_outlined,
    ),
    const ListItem(
      title: 'Item 4: Delta',
      subtitle: 'Tap any card to see a message.',
      icon: Icons.looks_4_outlined,
    ),
    const ListItem(
      title: 'Item 5: Echo',
      subtitle: 'Consistent styling for readability.',
      icon: Icons.looks_5_outlined,
    ),
    const ListItem(
      title: 'Item 6: Foxtrot',
      subtitle: 'Padding, margin, and icons included.',
      icon: Icons.looks_6_outlined,
    ),
    const ListItem(
      title: 'Item 7: Golf',
      subtitle: 'ListView displays multiple items.',
      icon: Icons.filter_7_outlined,
    ),
    const ListItem(
      title: 'Item 8: Hotel',
      subtitle: 'Cards enhance visual presentation.',
      icon: Icons.filter_8_outlined,
    ),
    const ListItem(
      title: 'Item 9: India',
      subtitle: 'Uses Material 3 components.',
      icon: Icons.filter_9_outlined,
    ),
    const ListItem(
      title: 'Item 10: Juliet',
      subtitle: 'Final distinct item in the list.',
      icon: Icons.filter_9_plus_outlined,
    ),
  ];

  Future<void> _openAddItem() async {
    final newItem = await Navigator.of(context).push<ListItem>(
      MaterialPageRoute(builder: (_) => const AddItemScreen()),
    );
    if (newItem == null) return;

    setState(() => _items.add(newItem));

    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(
        SnackBar(
          content: Text('Saved: ${newItem.title}'),
          duration: const Duration(seconds: 1),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('ItemListFlutter'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        actions: [
          IconButton(
            tooltip: 'Add item',
            onPressed: _openAddItem,
            icon: const Icon(Icons.add),
          ),
        ],
      ),
      body: SafeArea(
        child: ListView.separated(
          padding: const EdgeInsets.all(12),
          itemCount: _items.length,
          separatorBuilder: (_, __) => const SizedBox(height: 10),
          itemBuilder: (context, index) {
            final item = _items[index];

            return Card(
              elevation: 1,
              margin: EdgeInsets.zero,
              child: InkWell(
                borderRadius: BorderRadius.circular(12),
                onTap: () {
                  ScaffoldMessenger.of(context)
                    ..clearSnackBars()
                    ..showSnackBar(
                      SnackBar(
                        content: Text('Clicked: ${item.title}'),
                        duration: const Duration(seconds: 1),
                      ),
                    );
                },
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 12,
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          color: Theme.of(context)
                              .colorScheme
                              .primaryContainer
                              .withValues(alpha: 0.6),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(
                          item.icon,
                          color: Theme.of(context).colorScheme.primary,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              item.title,
                              style: Theme.of(context)
                                  .textTheme
                                  .titleMedium
                                  ?.copyWith(fontWeight: FontWeight.w600),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              item.subtitle,
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyMedium
                                  ?.copyWith(
                                    color: Theme.of(context)
                                        .colorScheme
                                        .onSurfaceVariant,
                                  ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      Icon(
                        Icons.chevron_right,
                        color: Theme.of(context).colorScheme.outline,
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        tooltip: 'Add item',
        onPressed: _openAddItem,
        child: const Icon(Icons.add),
      ),
    );
  }
}

class AddItemScreen extends StatefulWidget {
  const AddItemScreen({super.key});

  @override
  State<AddItemScreen> createState() => _AddItemScreenState();
}

class _AddItemScreenState extends State<AddItemScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _subtitleController = TextEditingController();

  final List<IconData> _icons = const [
    Icons.star_outline,
    Icons.person_outline,
    Icons.school_outlined,
    Icons.shopping_bag_outlined,
    Icons.favorite_border,
    Icons.directions_car_filled_outlined,
    Icons.phone_android_outlined,
    Icons.sports_esports_outlined,
    Icons.work_outline,
    Icons.book_outlined,
  ];

  int _selectedIconIndex = 0;

  @override
  void dispose() {
    _titleController.dispose();
    _subtitleController.dispose();
    super.dispose();
  }

  void _save() {
    final isValid = _formKey.currentState?.validate() ?? false;
    if (!isValid) return;

    final item = ListItem(
      title: _titleController.text.trim(),
      subtitle: _subtitleController.text.trim(),
      icon: _icons[_selectedIconIndex],
    );

    Navigator.of(context).pop(item);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add Item'),
        actions: [
          IconButton(
            tooltip: 'Save',
            onPressed: _save,
            icon: const Icon(Icons.save_outlined),
          ),
        ],
      ),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              TextFormField(
                controller: _titleController,
                decoration: const InputDecoration(
                  labelText: 'Title',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.title),
                ),
                textInputAction: TextInputAction.next,
                validator: (v) {
                  if (v == null || v.trim().isEmpty) return 'Enter a title';
                  return null;
                },
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _subtitleController,
                decoration: const InputDecoration(
                  labelText: 'Description / Subtitle',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.notes_outlined),
                ),
                textInputAction: TextInputAction.done,
                onFieldSubmitted: (_) => _save(),
                validator: (v) {
                  if (v == null || v.trim().isEmpty) return 'Enter a subtitle';
                  return null;
                },
              ),
              const SizedBox(height: 16),
              Text(
                'Choose an icon',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: List.generate(_icons.length, (i) {
                  final selected = i == _selectedIconIndex;
                  return InkWell(
                    borderRadius: BorderRadius.circular(12),
                    onTap: () => setState(() => _selectedIconIndex = i),
                    child: Container(
                      width: 52,
                      height: 52,
                      decoration: BoxDecoration(
                        color: selected
                            ? Theme.of(context).colorScheme.primaryContainer
                            : Theme.of(context)
                                .colorScheme
                                .surfaceContainerHighest,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: selected
                              ? Theme.of(context).colorScheme.primary
                              : Theme.of(context).colorScheme.outlineVariant,
                        ),
                      ),
                      child: Icon(
                        _icons[i],
                        color: selected
                            ? Theme.of(context).colorScheme.primary
                            : Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                    ),
                  );
                }),
              ),
              const SizedBox(height: 18),
              FilledButton.icon(
                onPressed: _save,
                icon: const Icon(Icons.check),
                label: const Text('Save'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}