import 'package:flutter/material.dart';

import '../domain/format_amount.dart';
import '../domain/ingredient.dart';
import '../domain/recipe.dart';
import '../domain/shopping_list.dart';
import '../domain/store_section.dart';
import '../l10n/app_localizations.dart';

class RecipeScreen extends StatefulWidget {
  const RecipeScreen({super.key, required this.recipe});

  final Recipe recipe;

  @override
  State<RecipeScreen> createState() => _RecipeScreenState();
}

class _RecipeScreenState extends State<RecipeScreen> {
  late int _people = _yield?.isPeople ?? false ? _yield!.amount : 2;
  int _perPerson = 8;
  final _bought = <String>{};

  RecipeYield? get _yield => widget.recipe.yield_;

  /// Recipe multiplier. Without a known yield, "people" is the multiplier.
  double get _factor => switch (_yield) {
    null => _people.toDouble(),
    final y when y.isPeople => _people / y.amount,
    final y => _people * _perPerson / y.amount,
  };

  @override
  void initState() {
    super.initState();
    if (_yield == null) _people = 1;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final list = buildShoppingList(widget.recipe.ingredients, _factor);
    final y = _yield;

    return Scaffold(
      appBar: AppBar(title: Text(widget.recipe.title)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  _Stepper(
                    label: y == null ? l10n.multiplier : l10n.people,
                    value: _people,
                    onChanged: (v) => setState(() => _people = v),
                  ),
                  if (y != null && !y.isPeople) ...[
                    _Stepper(
                      label: l10n.perPerson(y.label),
                      value: _perPerson,
                      onChanged: (v) => setState(() => _perPerson = v),
                    ),
                    Text(
                      l10n.recipeMakes('${y.amount} ${y.label}'),
                      style: theme.textTheme.bodySmall,
                    ),
                  ],
                ],
              ),
            ),
          ),
          for (final MapEntry(key: section, value: items) in list.entries) ...[
            Padding(
              padding: const EdgeInsets.fromLTRB(8, 20, 8, 4),
              child: Text(
                switch (section) {
                  StoreSection.greengrocer => l10n.greengrocer,
                  StoreSection.butcher => l10n.butcher,
                  StoreSection.bakery => l10n.bakery,
                  StoreSection.supermarket => l10n.supermarket,
                  StoreSection.pantry => l10n.pantry,
                },
                style: theme.textTheme.titleLarge?.copyWith(
                  color: theme.colorScheme.primary,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            Card(child: Column(children: [for (final item in items) _tile(item)])),
          ],
        ],
      ),
    );
  }

  Widget _tile(Ingredient item) {
    final key = '${item.name}|${item.unit}';
    final done = _bought.contains(key);
    return CheckboxListTile(
      value: done,
      controlAffinity: ListTileControlAffinity.leading,
      title: Text(
        item.name,
        style: done ? const TextStyle(decoration: TextDecoration.lineThrough) : null,
      ),
      secondary: item.amount == null ? null : Text(formatAmount(item.amount!, item.unit)),
      onChanged: (_) => setState(() => done ? _bought.remove(key) : _bought.add(key)),
    );
  }
}

class _Stepper extends StatelessWidget {
  const _Stepper({required this.label, required this.value, required this.onChanged});

  final String label;
  final int value;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) => Row(
    children: [
      Expanded(child: Text(label)),
      IconButton.filledTonal(
        tooltip: '$label −',
        onPressed: value > 1 ? () => onChanged(value - 1) : null,
        icon: const Icon(Icons.remove),
      ),
      SizedBox(
        width: 40,
        child: Text(
          '$value',
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.titleLarge,
        ),
      ),
      IconButton.filledTonal(
        tooltip: '$label +',
        onPressed: () => onChanged(value + 1),
        icon: const Icon(Icons.add),
      ),
    ],
  );
}
