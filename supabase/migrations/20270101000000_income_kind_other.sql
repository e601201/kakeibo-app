-- 収入の種類に「その他の収入」（other）を加える（F-12）。
-- 種類は家計簿コアの INCOME_KINDS（src/core/records.ts）と同じにする。

alter table public.incomes
  drop constraint incomes_kind_check,
  add constraint incomes_kind_check check (kind in ('salary', 'from_wife', 'other'));

alter table public.income_plans
  drop constraint income_plans_kind_check,
  add constraint income_plans_kind_check check (kind in ('salary', 'from_wife', 'other'));
