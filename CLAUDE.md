# [APP_NAME] — by choimo

## ブランド
- シリーズ: choimo — 日常の小さな摩擦を美しく解消するマイクロツール群
- プロダクト: [APP_NAME]（[JAPANESE_NAME]）
- タグライン: [TAGLINE]
- トーン: 友達に教えるような、無駄のない日本語

## デザインシステム Kanso（簡素）
MUJI × Linear × walica

### カラー
- Background: #FAFAF8, #F2F0EB
- Text: #1A1A1A, #6B6B6B, #9B9B9B
- Accent: [ACCENT_COLOR]
- Border: #E5E3DE
- Dark: bg #141413, card #1E1E1C, text #E8E6E1

### フォント
- 日本語: Zen Kaku Gothic New
- 英数字: DM Sans
- 見出し: Outfit

### スペーシング
- 8px グリッド
- モバイル padding: 20px
- カード間: 12px
- セクション間: 48-64px
- Border radius: sm 8px / md 12px / lg 16px

### アニメーション
- cubic-bezier(0.4, 0, 0.2, 1)
- spring: cubic-bezier(0.34, 1.56, 0.64, 1)
- fast 150ms / normal 250ms / spring 400ms

### アイコン
- Lucide Icons (stroke-width: 1.5)

## 技術スタック
- Next.js 15 (App Router, Server Components優先)
- Supabase (Auth匿名認証 + PostgreSQL + RLS)
- Tailwind CSS v4
- Vercel (デプロイ)
- PWA (Serwist)
- Stripe (フリーミアム課金)

## セキュリティ要件 ★最重要★
- Supabase RLS 全テーブルに必須
- API Routes 全て認証チェック
- zod で全入力バリデーション
- DOMPurify で全ユーザー入力サニタイズ
- CSPヘッダー + X-Frame-Options + X-Content-Type-Options
- Rate Limiting: upstash/ratelimit（IPベース60req/min）
- 環境変数ハードコード絶対禁止
- SQLインジェクション: パラメータ化クエリのみ

## DB設計
### [TABLE_NAME] テーブル
| column | type | note |
|--------|------|------|
| id | uuid PK | gen_random_uuid() |
| user_id | uuid FK→auth.users | RLS |
| ... | ... | ... |
| created_at | timestamptz | default now() |
| updated_at | timestamptz | default now() |

### RLS
- SELECT/INSERT/UPDATE/DELETE: auth.uid() = user_id

## ディレクトリ構成
```
src/
├── app/
│   ├── layout.tsx
│   ├── page.tsx
│   ├── pricing/page.tsx
│   ├── terms/page.tsx
│   ├── privacy/page.tsx
│   ├── tokushoho/page.tsx
│   └── api/
├── components/
│   └── ui/
├── lib/
│   ├── supabase/
│   ├── stripe.ts
│   ├── validations.ts
│   └── security.ts
├── hooks/
├── constants/
└── types/
```

## UIデザイン指示
[ここにアプリ固有のUI仕様を定義]

## コーディング規約
- TypeScript strict
- Server Components デフォルト、'use client'最小限
- エラーハンドリング: 全async関数にtry-catch
- コンポーネント単一責任
- コミット: feat/fix/security/chore/docs
