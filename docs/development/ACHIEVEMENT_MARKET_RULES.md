# Market and achievement reward rules v0.40

The live `AchievementRewards.milestones` catalog contains 20 reward
milestones: eight level-completion thresholds and four thresholds in each of
the stone-break, rotation and combined-mechanics tracks. The exact card and
quantity are sourced from
`lib/features/helpers/domain/achievement_rewards.dart`.

## Helper replenishment

There is no timed hint/card recharge. Cards are available from claimed
milestones, a confirmed rewarded-ad callback, or a verified purchase when
configured. The Market must not promise an unimplemented reward path.

## Purchase and reward safety

- Rewarded ads grant one helper card only after `onUserEarnedReward`.
- Consumable purchases use the RevenueCat Flutter SDK. They are disabled until
  the public Android SDK key and a matching RevenueCat/Play product are
  configured. The grant is keyed by RevenueCat's transaction identifier.
- The UI reloads the current local balance after a confirmed grant.
- Consumables are not durable entitlements and do not have an in-app restore
  flow. The SharedPreferences economy ledger is a local cache, not secure
  cross-device transaction storage; webhook/refund reconciliation is not
  implemented.
- Admin preview cannot create real reward entitlements.
