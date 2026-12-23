import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import 'help_card.dart';

/// One serialized document for local economy state. A single preference write
/// prevents half-applied claim/balance changes; it is NOT a database transaction
/// or multi-device secure ledger.
class EconomySnapshot {
  EconomySnapshot(this.balances, this.claims, this.spent);
  final Map<String, int> balances;
  final Set<String> claims;
  final Map<String, int> spent;

  int balance(HelpCard card) => balances[card.name] ?? 0;
  int used(HelpCard card) => spent[card.name] ?? 0;

  String encode() => jsonEncode({
    'schema': 1,
    'balances': balances,
    'claims': claims.toList()..sort(),
    'spent': spent,
  });

  factory EconomySnapshot.decode(String raw) {
    final data = jsonDecode(raw) as Map<String, dynamic>;
    if (data['schema'] != 1)
      throw const FormatException('Unsupported economy schema');
    final balances = Map<String, dynamic>.from(data['balances'] as Map);
    final spent = Map<String, dynamic>.from(data['spent'] as Map);
    return EconomySnapshot(
      {
        for (final c in HelpCard.values)
          c.name: ((balances[c.name] as num?)?.toInt() ?? 0)
              .clamp(0, 999)
              .toInt(),
      },
      Set<String>.from(data['claims'] as List),
      {
        for (final c in HelpCard.values)
          c.name: ((spent[c.name] as num?)?.toInt() ?? 0).clamp(0, 999).toInt(),
      },
    );
  }
}

abstract final class EconomyStore {
  static const key = 'okiva_economy_v1';
  static bool _busy = false;

  static Future<EconomySnapshot> load() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(key);
    if (raw != null) return EconomySnapshot.decode(raw);
    // Legacy migration: do not erase the old keys, which remain a recovery copy.
    // Legacy v0.8 welcome grant is applied exactly once during migration.
    final welcomeApplied = prefs.getBool('v08_help_grant') ?? false;
    final balances = <String, int>{};
    for (final card in HelpCard.values) {
      final existing = prefs.getInt('help_${card.name}');
      final extra =
          !welcomeApplied &&
              existing != null &&
              (card == HelpCard.eraser || card == HelpCard.pathClearer)
          ? 3
          : 0;
      balances[card.name] = ((existing ?? 3) + extra).clamp(0, 999).toInt();
    }
    final state = EconomySnapshot(
      balances,
      (prefs.getStringList('achievement_reward_claims_v1') ?? <String>[])
          .toSet(),
      {
        for (final c in HelpCard.values)
          c.name: (prefs.getInt('achievement_reward_spent_${c.name}') ?? 0)
              .clamp(0, 999)
              .toInt(),
      },
    );
    if (!await prefs.setString(key, state.encode())) {
      throw StateError('Economy migration could not be saved');
    }
    return state;
  }

  /// Serializes economy mutations in the main isolate. No external writer may
  /// update this preference key while the app is running.
  static Future<bool> update(bool Function(EconomySnapshot) mutate) async {
    if (_busy) return false;
    _busy = true;
    try {
      final state = await load();
      if (!mutate(state)) return false;
      final prefs = await SharedPreferences.getInstance();
      return await prefs.setString(key, state.encode());
    } finally {
      _busy = false;
    }
  }
}
