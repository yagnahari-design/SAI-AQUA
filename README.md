# Sai Aqua - RO Water Purifier E-commerce Website

A modern, full-featured e-commerce website for RO water purifiers and accessories built with Next.js 14, TypeScript, and PostgreSQL. Visit us at [saiaqua.com](https://saiaqua.com)

## Features

- **Product Catalog**: Browse products by category with filtering and search
- **Shopping Cart**: Add products, update quantities, persistent cart
- **Checkout & Payments**: Secure checkout with Stripe integration
- **User Authentication**: Registration, login, and profile management
- **Order Management**: Track orders and view order history
- **Admin Panel**: Manage products, orders, and categories
- **Product Reviews**: Customers can rate and review products
- **Responsive Design**: Mobile-first, works on all devices

## Tech Stack

- **Framework**: Next.js 14 (App Router)
- **Language**: TypeScript
- **Styling**: Tailwind CSS
- **Database**: PostgreSQL with Prisma ORM
- **Authentication**: NextAuth.js
- **Payments**: Stripe
- **Icons**: Lucide React

## Getting Started

### Prerequisites

- Node.js 18+ and npm
- PostgreSQL database
- Stripe account (for payments)

### Installation

1. Clone the repository:
```bash
git clone <repository-url>
cd ro-website
```

2. Install dependencies:
```bash
npm install
```

3. Set up environment variables:
```bash
cp .env.example .env
```

Edit `.env` and add your:
- `DATABASE_URL` - PostgreSQL connection string
- `NEXTAUTH_URL` - Your app URL (e.g., http://localhost:3000)
- `NEXTAUTH_SECRET` - Generate a random secret
- Stripe keys (for payment processing)

4. Set up the database:
```bash
# Generate Prisma client
npm run db:generate

# Run migrations
npm run db:push

# Seed the database
npm run db:seed
```

5. Run the development server:
```bash
npm run dev
```

Open [http://localhost:3000](http://localhost:3000) in your browser.

## Default Admin Account

After seeding:
- Email: `admin@saiaqua.com`
- Password: `admin123`

## Project Structure

```
ro-website/
├── app/                    # Next.js App Router
│   ├── (auth)/            # Authentication routes
│   ├── (shop)/            # Public shop routes
│   ├── admin/             # Admin panel routes
│   └── api/               # API routes
├── components/            # React components
│   ├── admin/            # Admin components
│   ├── cart/             # Shopping cart components
│   ├── layout/           # Layout components
│   └── product/          # Product components
├── lib/                   # Utilities
│   ├── auth.ts           # Auth configuration
│   ├── db.ts             # Database connection
│   └── admin.ts          # Admin utilities
├── prisma/               # Database schema
│   ├── schema.prisma     # Prisma schema
│   └── seed.ts           # Database seed script
└── public/               # Static assets
```

## Available Scripts

- `npm run dev` - Start development server
- `npm run build` - Build for production
- `npm run start` - Start production server
- `npm run lint` - Run ESLint
- `npm run db:generate` - Generate Prisma client
- `npm run db:push` - Push schema to database
- `npm run db:migrate` - Run migrations
- `npm run db:seed` - Seed database

## Deployment

This project is ready to deploy on Vercel:

1. Push your code to GitHub
2. Import the project in Vercel
3. Add environment variables
4. Deploy

Make sure to set up your PostgreSQL database (e.g., using Vercel Postgres, Supabase, or Railway) and configure Stripe webhooks for production.

## License

MIT

