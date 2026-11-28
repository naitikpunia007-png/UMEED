# UMEED Premium v2 — Social Impact Platform

A polished responsive React + TypeScript web/PWA prototype using Navy Blue, Soft Gray/White and Vibrant Orange.

## Features in this prototype
- Responsive landing page, cause discovery, category filtering and search
- Campaign detail view and donation amount modal
- About, impact/transparency pages
- Donor sign-in and beneficiary support-request previews
- Admin console preview with local campaign draft creation
- PWA manifest for Android browser installation
- Supabase starter schema with a restrictive baseline

## Run locally
Requires Node.js 20+.
1. Extract the ZIP.
2. Run `npm install`
3. Run `npm run dev`
4. Open the local Vite URL.

## Deploy website
Import the folder/repository into Netlify or Cloudflare Pages:
- Build command: `npm run build`
- Publish directory: `dist`

## Android app
The project is a PWA starter. Deploy it over HTTPS, open it in Chrome on Android and choose Install app / Add to Home screen. A Play Store app needs a separately configured Android wrapper (such as Capacitor), app signing, privacy policy, testing and Play Console setup.

## Important — before accepting donations
This is a frontend prototype. No payment is processed; sample campaign totals, supporter counts, photos and progress bars are illustrative only.
- Establish an eligible legal operating entity and get professional advice on applicable Indian charity, child-protection, tax, data-protection and foreign-contribution requirements. Do not claim 80G benefits or tax deductibility unless validly approved.
- Verify the organisation, bank account and authorised signatory with the payment provider.
- Integrate a provider such as Razorpay only through a trusted backend. Create payment orders server-side, verify signatures and webhooks server-side, and never trust a browser redirect as proof of payment.
- Never collect/store card number, CVV, UPI PIN or bank passwords in this app.
- Protect beneficiary records and identity documents. Never publicly expose children's names, addresses, schools or sensitive personal circumstances. Obtain legally valid guardian/institutional consent before publishing any child's image or story.
- Use appropriate safeguarding checks and independent financial oversight before launching public fundraising.
- Supabase service-role keys must never be placed in frontend code. Review and extend RLS policies and test every access path before launch.
