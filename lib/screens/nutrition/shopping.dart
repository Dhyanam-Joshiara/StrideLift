part of '../nutrition_screen.dart';

String _shopAmount(ShopLine l) => [
      if (l.grams > 0) _amount(l.grams, l.liquid),
      if (l.count > 0) t.shopTimes(_g(l.count)),
    ].join(' + ');

String shopText() {
  final plan = [for (final r in fit.shopFromPlan) if (!r.done) r.line];
  final mine = [for (final s in fit.shopMine) if (!s.done) s.text];
  return [
    t.shopTitle,
    if (plan.isNotEmpty) ...['', t.shopFromPlan, for (final l in plan) '- ${l.name} ${_shopAmount(l)}'.trimRight()],
    if (mine.isNotEmpty) ...['', t.shopMine, for (final s in mine) '- $s'],
  ].join('\n');
}

Future<void> showShoppingSheet(BuildContext context) => _sheet<void>(context, (_) => const _ShoppingList());

class _ShoppingList extends StatefulWidget {
  const _ShoppingList();

  @override
  State<_ShoppingList> createState() => _ShoppingListState();
}

class _ShoppingListState extends State<_ShoppingList> {
  final _add = TextEditingController();

  @override
  void dispose() {
    _add.dispose();
    super.dispose();
  }

  void _addAll() {
    if (_add.text.trim().isEmpty) return;
    HapticFeedback.lightImpact();
    fit.addShopItems(_add.text);
    _add.clear();
  }

  Future<void> _scan() async {
    final code = await scanCode(context);
    if (code == null || !mounted) return;
    final food = await packFor(context, code);
    if (food != null && mounted) fit.addShopItems(food.name);
  }

  Widget _row(GymColors gc, String name, String detail, bool done, VoidCallback onTap) => Semantics(
        button: true,
        checked: done,
        child: Pressable(
          scale: 0.98,
          onTap: () {
            HapticFeedback.selectionClick();
            onTap();
          },
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 46),
            child: Row(children: [
              Icon(done ? PhosphorIconsFill.checkCircle : PhosphorIconsRegular.circle,
                  size: 20, color: done ? gc.sage : gc.textTertiary),
              const SizedBox(width: 12),
              Expanded(
                child: Text(name,
                    style: AppTheme.f(14, weight: FontWeight.w700, color: done ? gc.textTertiary : gc.text)
                        .copyWith(decoration: done ? TextDecoration.lineThrough : null)),
              ),
              if (detail.isNotEmpty) ...[
                const SizedBox(width: 8),
                Text(detail, style: AppTheme.f(12.5, weight: FontWeight.w600, color: gc.textSecondary)),
              ],
            ]),
          ),
        ),
      );

  @override
  Widget build(BuildContext context) => ListenableBuilder(listenable: fit, builder: (context, _) => _list(context));

  Widget _list(BuildContext context) {
    final gc = context.gc;
    final plan = fit.shopFromPlan;
    final mine = fit.shopMine;
    Widget planRow(ShopPlanRow r) =>
        _row(gc, r.line.name, _shopAmount(r.line), r.done, () => fit.toggleShopPlan(r.line.key));
    return _sheetFrame(context, [
      SheetTitle(t.shopTitle),
      const SizedBox(height: 16),
      _kicker(gc, t.shopFromPlan.toUpperCase()),
      const SizedBox(height: 6),
      if (plan.isEmpty)
        Text(t.shopPlanEmpty, style: AppTheme.s(13, color: gc.textSecondary, height: 1.4))
      else ...[
        for (final cat in [...foodCatOrder, null])
          if (plan.any((r) => !r.done && r.line.cat == cat)) ...[
            const SizedBox(height: 8),
            Text(cat == null ? t.shopOther : catName(cat),
                style: AppTheme.f(12, weight: FontWeight.w800, color: gc.accent)),
            for (final r in plan)
              if (!r.done && r.line.cat == cat) planRow(r),
          ],
        for (final r in plan)
          if (r.done) planRow(r),
      ],
      const SizedBox(height: 18),
      _kicker(gc, t.shopMine.toUpperCase()),
      const SizedBox(height: 6),
      if (mine.isEmpty) Text(t.shopMineEmpty, style: AppTheme.s(13, color: gc.textSecondary, height: 1.4)),
      for (final s in mine) _row(gc, s.text, '', s.done, () => fit.toggleShopOwn(s.id)),
      const SizedBox(height: 8),
      Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
        Expanded(
          child: TextField(
            controller: _add,
            minLines: 1,
            maxLines: 5,
            keyboardType: TextInputType.multiline,
            textCapitalization: TextCapitalization.sentences,
            style: AppTheme.f(14, weight: FontWeight.w600, color: gc.text),
            decoration: _memoField(gc, t.shopAddHint),
          ),
        ),
        const SizedBox(width: 8),
        RoundAction(
          label: t.scanRow,
          size: 46,
          onTap: _scan,
          child: Icon(PhosphorIconsRegular.barcode, size: 20, color: gc.text),
        ),
        const SizedBox(width: 8),
        RoundAction(
          label: t.shopAdd,
          size: 46,
          onTap: _addAll,
          child: Icon(PhosphorIconsBold.plus, size: 17, color: gc.text),
        ),
      ]),
      const SizedBox(height: 14),
      if (fit.shopHasTicked) ...[
        GhostButton(
          label: t.shopClear,
          icon: PhosphorIconsBold.broom,
          onTap: () {
            final before = fit.clearShopTicked();
            showNotchToast(context, t.shopCleared,
                icon: PhosphorIconsRegular.broom,
                accent: gc.sage,
                action: t.undo,
                onTap: () => fit.restoreShop(before));
          },
        ),
        const SizedBox(height: 8),
      ],
      if (plan.any((r) => !r.done) || mine.any((s) => !s.done))
        GhostButton(
          label: t.shopShare,
          icon: PhosphorIconsBold.shareNetwork,
          onTap: () async {
            try {
              await SharePlus.instance.share(ShareParams(text: shopText(), subject: t.shopTitle));
            } catch (_) {}
          },
        ),
    ]);
  }
}
