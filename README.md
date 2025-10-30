# Potluck Microapp

A real-time collaborative potluck organizer built with SvelteKit and Supabase. Coordinate your next potluck event by allowing participants to sign up with their dishes and share dietary restrictions.

![SvelteKit](https://img.shields.io/badge/SvelteKit-FF3E00?style=flat-square&logo=svelte&logoColor=white)
![Supabase](https://img.shields.io/badge/Supabase-3ECF8E?style=flat-square&logo=supabase&logoColor=white)
![TypeScript](https://img.shields.io/badge/TypeScript-3178C6?style=flat-square&logo=typescript&logoColor=white)
![TailwindCSS](https://img.shields.io/badge/Tailwind_CSS-38B2AC?style=flat-square&logo=tailwind-css&logoColor=white)

## Features

- 🍽️ **Dish Management**: Participants can sign up with their name and the dish they're bringing
- 🏷️ **Dish Categories**: Organize dishes by type (Appetizer, Main Course, Dessert)
- 🚨 **Dietary Restrictions**: Track allergies, intolerances, diets, and preferences
- ⚡ **Real-time Updates**: Changes sync instantly across all connected clients using Supabase Realtime
- 📱 **Responsive Design**: Beautiful dark-themed UI that works on all devices
- 🔒 **Public Access**: No authentication required for easy participation

## Tech Stack

- **Framework**: [SvelteKit](https://kit.svelte.dev/) 5.0
- **Database**: [Supabase](https://supabase.com/) (PostgreSQL)
- **Styling**: [TailwindCSS](https://tailwindcss.com/) 3.4
- **Language**: TypeScript
- **Testing**: Vitest (unit) + Playwright (E2E)
- **Deployment**: Vercel (via @sveltejs/adapter-vercel)

## Prerequisites

- Node.js 18.x or higher
- pnpm (recommended) or npm
- Supabase account and project

## Getting Started

### 1. Clone the repository

```bash
git clone <your-repo-url>
cd potluck
```

### 2. Install dependencies

```bash
pnpm install
```

### 3. Set up Supabase

Create a `.env` file in the root directory (see `.env.example`):

```bash
PUBLIC_SUPABASE_URL=your-supabase-url
PUBLIC_SUPABASE_ANON_KEY=your-supabase-anon-key
```

### 4. Run database migrations

The migrations are located in `supabase/migrations/`:

- `20241030000001_create_participants_table.sql` - Creates participants table with RLS policies
- `20241030000002_create_dietary_restrictions_table.sql` - Creates dietary restrictions table

Apply these migrations via the Supabase dashboard or CLI.

### 5. Start the development server

```bash
pnpm dev
```

The app will be available at `http://localhost:5173`

## Database Schema

### Participants Table

```sql
participants (
  id: bigserial PRIMARY KEY,
  name: text NOT NULL,
  dish: text NOT NULL,
  type: text NOT NULL CHECK (type IN ('Entrée', 'Plat principal', 'Dessert')),
  created_at: timestamptz DEFAULT now()
)
```

### Dietary Restrictions Table

```sql
dietary_restrictions (
  id: bigserial PRIMARY KEY,
  participant_id: bigint REFERENCES participants(id),
  restriction: text NOT NULL,
  type: text NOT NULL CHECK (type IN ('Allergie', 'Intolérance', 'Régime', 'Préférence')),
  details: text,
  created_at: timestamptz DEFAULT now()
)
```

## Available Scripts

- `pnpm dev` - Start development server
- `pnpm build` - Build for production
- `pnpm preview` - Preview production build
- `pnpm test:unit` - Run unit tests
- `pnpm test:e2e` - Run end-to-end tests
- `pnpm test` - Run all tests
- `pnpm lint` - Lint code with ESLint and Prettier
- `pnpm format` - Format code with Prettier
- `pnpm check` - Type-check with svelte-check

## Testing

### Unit Tests

Unit tests are written with Vitest and Testing Library:

```bash
pnpm test:unit
```

### E2E Tests

End-to-end tests use Playwright:

```bash
pnpm test:e2e
```

## Project Structure

```
potluck/
├── src/
│   ├── routes/
│   │   ├── +page.svelte       # Main application page
│   │   ├── +layout.svelte     # Root layout
│   │   └── +error.svelte      # Error page
│   └── lib/
│       └── supabase.ts        # Supabase client configuration
├── supabase/
│   └── migrations/            # Database migrations
├── static/                    # Static assets
├── e2e/                       # End-to-end tests
└── package.json
```

## Deployment

This project is configured for deployment on Vercel using `@sveltejs/adapter-vercel`.

1. Push your code to GitHub
2. Import the project in Vercel
3. Add your environment variables:
   - `PUBLIC_SUPABASE_URL`
   - `PUBLIC_SUPABASE_ANON_KEY`
4. Deploy!

## Features in Detail

### Real-time Synchronization

The app uses Supabase Realtime to subscribe to database changes:

```typescript
const subscription = supabase
	.channel('any')
	.on('postgres_changes', { event: '*', schema: 'public', table: 'participants' }, loadParticipants)
	.on(
		'postgres_changes',
		{ event: '*', schema: 'public', table: 'dietary_restrictions' },
		loadDietaryRestrictions
	)
	.subscribe();
```

### Dietary Restrictions System

Track four types of dietary information:

- **Allergies** 🚨 - Critical health concerns
- **Intolerances** 💢 - Food sensitivities
- **Diets** 📋 - Lifestyle choices (vegetarian, vegan, etc.)
- **Preferences** ℹ️ - Personal food preferences

## Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

## License

This project is open source and available under the [MIT License](LICENSE).

## Acknowledgments

- Built with [SvelteKit](https://kit.svelte.dev/)
- Powered by [Supabase](https://supabase.com/)
- Styled with [TailwindCSS](https://tailwindcss.com/)
