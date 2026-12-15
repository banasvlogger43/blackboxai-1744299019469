# રણસફર (RanSafar) — વેબસાઇટ બનાવવાનો પૂરો પ્રોમ્પ્ટ

નીચેનો આખો English પ્રોમ્પ્ટ કોપી કરીને કોઈ પણ AI website builder (Claude, Lovable, Bolt, Blackbox, v0) માં પેસ્ટ કરો.

---

## PROMPT (copy everything below)

Build a complete, production-quality, mobile-first tourism marketplace website called **"RanSafar" (Gujarati: રણસફર)**.
Tagline: **"રણની રાત, ઉત્તર ગુજરાતની મહેમાનગતિ"** (English: "Desert nights, North Gujarat hospitality").
Presented by the Instagram page "Deesa Darshan" (ડીસા દર્શન). Primary language Gujarati, with an English/Hindi language switch.

### Purpose
Deesa (Banaskantha district, North Gujarat, India) is getting Asia's first desert-themed drive-through night safari and zoological park. The site is the tourism gateway around it: tourists learn about the safari, book hotels, homestays, restaurants, farm and heritage tours, guides and taxis from local people, and discover nearby North Gujarat destinations first, then the rest of Gujarat. Local businesses register themselves for free.

### Verified project facts (use exactly, cite sources)
- Desert Zoological Park and Night Safari at Juna Deesa, Deesa, Banaskantha. Approved by the Central Zoo Authority (CZA) in August 2026; developed by the Gujarat Forest Department.
- About 103 hectares of contiguous government land; estimated cost ₹542.14 crore.
- About 2,700 animals and birds of nearly 83 species.
- Day zoo + five night safari enclosures; aviary, reptile house, butterfly park, interpretation centre, aquarium, rainforest biome, food court, souvenir shop, golf carts.
- Animals: Indian (Asiatic lion, leopard, Indian wild ass, chinkara, blackbuck, sloth bear, striped hyena, Indian wolf, golden jackal, desert fox, caracal, porcupine), African (giraffe, Grevy's zebra, black rhino, chimpanzee, cheetah, African lion, meerkat, ostrich, scimitar oryx), Australian (kangaroo, emu, wallaby).
- Green features: solar power, rainwater harvesting, STP, native plantation. Site chosen for sand dunes, Banas river and road/rail links.
- Opening date NOT announced yet — say so clearly.
- Sources: https://deshgujarat.com/2026/08/12/asias-first-desert-themed-night-safari-zoological-park-in-deesa-gets-cza-approval/ and https://swarajyamag.com/news-brief/central-zoo-authority-clears-rs-542-crore-desert-zoo-night-safari-in-banaskantha

### Brand & design
- Colours: deep maroon #6B1426 (dominant), dark maroon #4A0C1A, sand #F1D9A6, saffron accent #F5A623, cream background #FBF3E2. Dark mode = same palette at night.
- Fonts (Google): "Mukta Vaani" 800 for headings, "Hind Vadodara" for body (both support Gujarati).
- Logo: saffron circle with a pale moon over a maroon sand dune.
- Hero illustration: night desert, full moon, stars, dunes, acacia trees, giraffe and camel silhouettes, a saffron safari jeep with headlights.
- Rounded cards (18px), pill buttons, 44px tap targets, works perfectly on a 360px phone.
- Use only own illustrations or photos with a reuse license (Unsplash/Pexels/Wikimedia Commons with attribution, or the owner's own photos). Do NOT copy images from Google or Pinterest.

### Pages / sections
1. **Header** (sticky): logo + name + tagline; menu: Zoo & Safari, Bookings, Places, New businesses, Join as vendor, App, Login; language switch; mobile hamburger.
2. **Hero**: headline "ડીસાની ડેઝર્ટ નાઈટ સફારી, રહેવું, જમવું અને ફરવું, બધું એક જ જગ્યાએ", search bar (category, check-in, check-out, guests, Search).
3. **Zoo & Night Safari**: the verified facts above as 4 big numbers + feature chips + animal lists + sources + "opening date not announced".
4. **Marketplace**: category tabs (Hotels, Homestays, Restaurants, Farm/Heritage tours, Guides & Taxi, Handicrafts), listing cards (photo, name, area, highlights, rating, price/unit, Book button), filters (price, rating, distance from safari gate), listing detail page with gallery, map, reviews, WhatsApp/Call buttons.
5. **Booking flow**: name, mobile, dates, guests → saved to database with status (new / confirmed / cancelled), confirmation screen, SMS/WhatsApp notification to vendor (later).
6. **Places — North Gujarat first**: Dantiwada Dam, Balaram Palace & Sanctuary, Jessore Sloth Bear Sanctuary, Ambaji & Gabbar, Kumbhariya Jain temples, Nadabet Seema Darshan & Nadeshwari Mata (now Vav-Tharad district), Rani ki Vav Patan, Modhera Sun Temple, Dharoi Dam, Vadnagar, Polo Forest, Mount Abu. Then all Gujarat: Sasan Gir, White Rann of Kutch, Statue of Unity, Velavadar Blackbuck NP, Wild Ass Sanctuary (Little Rann). Each with approx. distance from Deesa, short description, best season, and "plan a trip" button.
7. **New businesses roadmap**: 3 phases — during construction (tiffin/mess, rooms for workers, materials, training), 6-12 months before opening (budget hotels, homestays, travel agencies, e-rickshaw/taxi shuttles), after opening (night food street, handicraft souvenirs, farm tours, desert camps, camel rides, photography).
8. **Vendor registration** (free): business name, type, village/area, mobile, starting price, description, photos → status "pending" until admin approves.
9. **Vendor dashboard**: own listings, incoming bookings, accept/decline.
10. **Admin dashboard**: approve vendors (approved vendor becomes a listing), see all bookings, edit places.
11. **App section**: install as PWA (manifest + service worker), later Android app.
12. **Footer**: logo, about, section links, Instagram pages (Deesa Darshan, Palanpur Darshan, Dhanera Darshan), contact, privacy, terms, sources.

### Tech stack (free)
- Next.js 14 (App Router) + Tailwind CSS, or plain HTML/CSS/JS for the first demo.
- Database & login: Supabase free tier (Postgres + Auth with phone OTP + Storage for photos).
- Hosting: Vercel or GitHub Pages / Netlify free.
- Tables: listings, places, bookings, vendors, reviews, users(role: tourist | vendor | admin). Row-level security: everyone reads approved listings and places; tourists create bookings; vendors see only their bookings; admin sees all.
- SEO: Gujarati + English meta tags, sitemap, Open Graph images. Analytics: free (Umami/Plausible self-host or Google Analytics).

Deliver the full codebase with README (setup, env vars, deploy steps), seed data for 13 sample listings and 18 places, all clearly marked as sample.
