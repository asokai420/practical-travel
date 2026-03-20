-- Top-level categories
INSERT INTO topics (slug, name, parent_id, display_order, is_leaf) VALUES
  ('stats', 'Stats & Entry', NULL, 1, false),
  ('transport', 'Getting Around', NULL, 2, false),
  ('money', 'Money & Payments', NULL, 3, false),
  ('norms', 'Customs & Norms', NULL, 4, false),
  ('identity', 'Local Identity', NULL, 5, false),
  ('safety', 'Safety', NULL, 6, false),
  ('health', 'Health & Medical', NULL, 7, false),
  ('legal', 'Laws & Legal', NULL, 8, false),
  ('practicalities', 'Practicalities', NULL, 9, false),
  ('accommodations', 'Accommodations', NULL, 10, false),
  ('dining', 'Dining', NULL, 11, false),
  ('dates', 'Key Dates & Events', NULL, 12, false);

-- Stats children
INSERT INTO topics (slug, name, parent_id, display_order, is_leaf, brevity_cap, ai_prompt) VALUES
  ('stats.overview', 'City at a Glance', (SELECT id FROM topics WHERE slug='stats'), 1, true, 8,
   'Flag emoji, country, region/state, population (city proper + metro), timezone (name + current UTC offset), DST rules, 12/24hr clock norm, drives on left or right, primary + secondary languages, main currency. No history. No fluff. Facts only.');

INSERT INTO topics (slug, name, parent_id, display_order, is_leaf) VALUES
  ('stats.entry', 'Entry', (SELECT id FROM topics WHERE slug='stats'), 2, false);

INSERT INTO topics (slug, name, parent_id, display_order, is_leaf, brevity_cap, ai_prompt) VALUES
  ('stats.entry.requirements', 'Entry Requirements', (SELECT id FROM topics WHERE slug='stats.entry'), 1, true, 8,
   'Visa requirements by major passport (US, UK, EU, AU, CA). Max stay without visa. Visa on arrival available? e-Visa? Passport validity requirement. Any active travel advisories (US State Dept level). Covid or health entry requirements if any. Bullet list only.'),
  ('stats.entry.customs', 'Customs & Import/Export', (SELECT id FROM topics WHERE slug='stats.entry'), 2, true, 10,
   'What can/cannot be brought in or out. Focus on things travelers actually carry: food/meat/fruit, alcohol limits, tobacco limits, prescription medications. VAT refund eligibility on exit. Currency declaration limits. Strict border vs. relaxed — one-line summary at top.');

-- Transport parent nodes
INSERT INTO topics (slug, name, parent_id, display_order, is_leaf) VALUES
  ('transport.arrival', 'Getting Here', (SELECT id FROM topics WHERE slug='transport'), 1, false),
  ('transport.city', 'City Transit', (SELECT id FROM topics WHERE slug='transport'), 2, false),
  ('transport.car', 'Driving & Car Rental', (SELECT id FROM topics WHERE slug='transport'), 3, false);

INSERT INTO topics (slug, name, parent_id, display_order, is_leaf, brevity_cap, ai_prompt) VALUES
  ('transport.arrival.airport', 'From the Airport', (SELECT id FROM topics WHERE slug='transport.arrival'), 1, true, 10,
   'For each major airport serving this city: list every transport option to city center with price range, journey time, and key tips. Options: metro/rail, airport train, bus, taxi (fixed rate? metered?), rideshare, ferry if relevant. Flag known taxi scams. Note if rideshare pickup is restricted. Be specific — name the metro line, the bus number, the rail service name.'),
  ('transport.arrival.train', 'From Major Train Stations', (SELECT id FROM topics WHERE slug='transport.arrival'), 2, true, 8,
   'For major train/rail terminals: onward connections to key neighborhoods, metro access, taxi/rideshare situation at station. Luggage storage options. If train arrival is uncommon for this city, say so briefly.'),
  ('transport.arrival.ferry', 'From Ferry/Cruise Terminals', (SELECT id FROM topics WHERE slug='transport.arrival'), 3, true, 6,
   'If applicable: ferry/cruise terminal transport options to city. If not applicable, skip this topic entirely — do not generate placeholder content.');

INSERT INTO topics (slug, name, parent_id, display_order, is_leaf, brevity_cap, ai_prompt) VALUES
  ('transport.city.overview', 'Transit Overview', (SELECT id FROM topics WHERE slug='transport.city'), 1, true, 8,
   'High-level: what transit modes exist (metro, tram, bus, BRT, water bus, etc.). General reliability and coverage assessment. Is this a walkable city? Bikeable? Overall verdict on getting around without a car — one honest sentence.'),
  ('transport.city.metro', 'Metro / Rail / Tram', (SELECT id FROM topics WHERE slug='transport.city'), 2, true, 12,
   'Payment model: tap credit card, reloadable card, paper ticket, app. Where to buy/load. Price per trip or zone. Day/multi-day passes. Transfer rules (free? time-limited?). Operating hours. Frequency peak vs. off-peak. Key lines worth naming. Any gotchas.'),
  ('transport.city.bus', 'Bus', (SELECT id FROM topics WHERE slug='transport.city'), 3, true, 8,
   'Is bus the primary mode or supplementary? Payment method. Reliability. Tourist-relevant routes. Night bus availability. Flag if bus is the only option for certain areas.'),
  ('transport.city.rideshare', 'Ride-Share', (SELECT id FROM topics WHERE slug='transport.city'), 4, true, 8,
   'Which apps operate here: Uber, Lyft, Bolt, FreeNow, Grab, DiDi, Cabify, inDrive, Waymo, etc. Note the dominant one. If rideshare is banned or restricted, say so clearly up top. Surge pricing norms. Safety reputation.'),
  ('transport.city.taxi', 'Taxis', (SELECT id FROM topics WHERE slug='transport.city'), 5, true, 8,
   'Are taxis metered, fixed-rate, or negotiated? How to hail (street, app, stand). Reputable companies vs. ones to avoid. Known scams. Tipping norm for taxis. Is taxi safer/better than rideshare here or vice versa?'),
  ('transport.city.bike', 'Bikes & Scooters', (SELECT id FROM topics WHERE slug='transport.city'), 6, true, 6,
   'Bike share programs (name, app, price). E-scooter apps. Is cycling practical and safe? Helmet laws. Scooter laws. If neither is practical or common, say so in one line.');

INSERT INTO topics (slug, name, parent_id, display_order, is_leaf, brevity_cap, ai_prompt) VALUES
  ('transport.car.rental', 'Car Rental', (SELECT id FROM topics WHERE slug='transport.car'), 1, true, 8,
   'Does renting a car make sense here? Top rental companies. International Driving Permit required? Minimum age. Credit card hold norms. Fuel policy. Any city zones where rental cars are restricted.'),
  ('transport.car.parking', 'Parking', (SELECT id FROM topics WHERE slug='transport.car'), 2, true, 8,
   'How paid parking works (app, meter, ticket machine). Street parking color codes if applicable. Where free parking exists. Parking garages: price range per day. Residential zone restrictions. Park-and-ride options.'),
  ('transport.car.tolls', 'Tolls & Road Rules', (SELECT id FROM topics WHERE slug='transport.car'), 3, true, 8,
   'Highway tolls? City congestion charges? How do rental cars handle tolls? Vignette required? Key driving rules that differ from US/UK norms.'),
  ('transport.car.fuel', 'Fuel', (SELECT id FROM topics WHERE slug='transport.car'), 4, true, 6,
   'Pre-pay or post-pay at pumps? Self-serve or attendant? Fuel type labeling conventions. Approximate price per liter vs. US gallon equivalent. Any fuel scarcity issues.');

-- Money children
INSERT INTO topics (slug, name, parent_id, display_order, is_leaf, brevity_cap, ai_prompt) VALUES
  ('money.currency', 'Currency & Exchange', (SELECT id FROM topics WHERE slug='money'), 1, true, 8,
   'Primary currency. Is USD/EUR/GBP accepted informally? Current approximate exchange rate to USD, EUR, GBP (note as approximate). Best ways to exchange. Worst places to exchange (airports, hotel desks). Dynamic currency conversion warning.'),
  ('money.tipping', 'Tipping', (SELECT id FROM topics WHERE slug='money'), 2, true, 10,
   'Is tipping expected, optional, or considered rude? Restaurants: % norm or round-up or neither. Bars. Taxis. Hotels: porter, housekeeping. Tour guides, spas. One clear summary sentence at top.'),
  ('money.cards', 'Cards vs. Cash', (SELECT id FROM topics WHERE slug='money'), 3, true, 8,
   'Are cards widely accepted or is cash king? Contactless (tap) prevalence. Which card types dominate. Cash-only places. How much cash to carry per day. Foreign transaction fees concern?'),
  ('money.atm', 'ATMs', (SELECT id FROM topics WHERE slug='money'), 4, true, 8,
   'Which ATM networks are reliable and safe. Bank ATMs vs. standalone machines. Common ATM scams. Typical fees. How much to withdraw at once. Are ATMs widely available or arrive with cash?'),
  ('money.tax', 'Taxes & VAT Refunds', (SELECT id FROM topics WHERE slug='money'), 5, true, 6,
   'Are prices displayed with tax included or exclusive? VAT rate. VAT refund eligibility for tourists. City/tourist tax on accommodation — how much, how charged.'),
  ('money.budget', 'Daily Budget Guide', (SELECT id FROM topics WHERE slug='money'), 6, true, 8,
   'Rough daily spend for: Budget (hostel, local food, transit), Mid-range (hotel, mix of restaurants), Comfortable (nice hotel, restaurants, taxis). In local currency AND USD. What costs more than expected. What is surprisingly cheap.');

-- Norms children
INSERT INTO topics (slug, name, parent_id, display_order, is_leaf, brevity_cap, ai_prompt) VALUES
  ('norms.etiquette', 'Behavior & Etiquette', (SELECT id FROM topics WHERE slug='norms'), 1, true, 10,
   'Social behaviors that will mark you as rude or clueless. Greetings: handshake, kiss, bow. Queue culture. Noise norms. Photography rules. Bargaining: expected or offensive? Gestures to avoid. Shoes off indoors? Keep to things that actually matter and are non-obvious.'),
  ('norms.dress', 'Dress Codes', (SELECT id FROM topics WHERE slug='norms'), 2, true, 8,
   'Religious sites requirements (cover shoulders, head, legs, shoes). General public dress expectations. Beaches: topless acceptable? Legal dress requirements if any.'),
  ('norms.religion', 'Religion & Cultural Context', (SELECT id FROM topics WHERE slug='norms'), 3, true, 4,
   'Religious makeup in one or two lines. Only include if religion meaningfully affects traveler behavior. Write only what a traveler needs to know about how religion affects daily life here.'),
  ('norms.traps', 'Tourist Traps & Scams', (SELECT id FROM topics WHERE slug='norms'), 4, true, 10,
   'Specific, named scams that operate in this city. For each: what it looks like, where it happens, how to avoid it. Only list scams actually documented in this city. Be specific about locations when known.'),
  ('norms.dining', 'Dining Culture', (SELECT id FROM topics WHERE slug='norms'), 5, true, 8,
   'How restaurants work here. Counter order or table service? Seat yourself or wait? Sharing plates norm? How to get the bill? Is splitting acceptable? Cover charge? Tap water: free, must request, or costs money? Standard meal times.');

-- Identity children
INSERT INTO topics (slug, name, parent_id, display_order, is_leaf, brevity_cap, ai_prompt) VALUES
  ('identity.knownfor', 'What This Place Is Known For', (SELECT id FROM topics WHERE slug='identity'), 1, true, 10,
   'Local foods worth trying — specific dishes. Local products with regional significance. Top 3-5 genuinely iconic landmarks. One honest sentence about the vibe. No filler.'),
  ('identity.neighborhoods', 'Neighborhoods & Regions', (SELECT id FROM topics WHERE slug='identity'), 2, true, 12,
   'For major cities: 6-10 key neighborhoods. For each: name, one-sentence honest character description, best for (staying, nightlife, food, culture). For smaller cities: fewer, or note if compact enough that neighborhoods do not meaningfully differ.'),
  ('identity.daytrips', 'Day Trips', (SELECT id FROM topics WHERE slug='identity'), 3, true, 8,
   'Top day trip destinations reachable from this city. For each: destination name, travel time, best transport method, one line on why worth it. Only include trips doable in a day (under ~3hr each way).');

-- Safety children
INSERT INTO topics (slug, name, parent_id, display_order, is_leaf, brevity_cap, ai_prompt) VALUES
  ('safety.overview', 'General Safety', (SELECT id FROM topics WHERE slug='safety'), 1, true, 8,
   'Honest safety assessment. US State Department travel level (1-4) if available. Generally safe for tourists? Safe at night? Real risks vs. overhyped. Solo traveler friendly? One clear verdict at top, then specifics.'),
  ('safety.areas', 'Areas to Avoid', (SELECT id FROM topics WHERE slug='safety'), 2, true, 8,
   'Specific neighborhoods, zones, or situations to avoid. Be geographically specific. Note if avoid means violent crime, petty theft, or just tourist-unfriendly. If city is uniformly safe, say so.'),
  ('safety.groups', 'Safety by Traveler Type', (SELECT id FROM topics WHERE slug='safety'), 3, true, 8,
   'Honest assessment for: solo women travelers, LGBT+ travelers, travelers of color, families with children. Do not sanitize. Legal status of homosexuality. Relevant local attitudes beyond legality.'),
  ('safety.scams', 'Pickpockets & Petty Crime', (SELECT id FROM topics WHERE slug='safety'), 4, true, 8,
   'Pickpocket risk: low/medium/high. Specific high-risk locations. Methods used. What to do if robbed. Phone snatch risk. Bag/camera safety norms.'),
  ('safety.emergency', 'Emergency Info', (SELECT id FROM topics WHERE slug='safety'), 5, true, 6,
   'Police emergency number. Ambulance number. Fire number. Is 112 active? Tourist police. Nearest hospital to city center (name it). US/UK/AU embassy contact. Keep short — it is a reference card.');

-- Health children
INSERT INTO topics (slug, name, parent_id, display_order, is_leaf, brevity_cap, ai_prompt) VALUES
  ('health.hospitals', 'Medical Facilities', (SELECT id FROM topics WHERE slug='health'), 1, true, 8,
   'Public vs. private hospitals quality difference. Get-stabilized-and-fly-home or genuinely good care? Major hospital names and locations. Walk-in clinic options. Pharmacy availability. English-speaking staff: common or rare?'),
  ('health.insurance', 'Travel Insurance', (SELECT id FROM topics WHERE slug='health'), 2, true, 6,
   'Is travel health insurance strongly recommended or standard precaution? Public health system treats tourists? Upfront payment required? Typical ER visit cost without insurance. Evacuation insurance necessary?'),
  ('health.concerns', 'Health Concerns', (SELECT id FROM topics WHERE slug='health'), 3, true, 8,
   'Vaccinations recommended or required. Food/water safety: tap water safe? Ice safe? Street food safety. Altitude sickness risk if applicable. Mosquito-borne disease risk. Current disease outbreaks or advisories.');

-- Legal children
INSERT INTO topics (slug, name, parent_id, display_order, is_leaf, brevity_cap, ai_prompt) VALUES
  ('legal.drugs', 'Drugs (Prescription & Other)', (SELECT id FROM topics WHERE slug='legal'), 1, true, 10,
   'Prescription medications illegal or restricted here — be specific. How to travel with prescription meds legally. Recreational drug legality: marijuana, mushrooms, etc. Drug offense severity — fine or prison?'),
  ('legal.alcohol', 'Alcohol Laws', (SELECT id FROM topics WHERE slug='legal'), 2, true, 6,
   'Legal drinking age. Alcohol freely available or restricted? Public drinking: legal, tolerated, or illegal? DUI blood alcohol limit. Dry days or religious-period restrictions. If banned or heavily restricted, say so prominently.'),
  ('legal.laws', 'Laws Worth Knowing', (SELECT id FROM topics WHERE slug='legal'), 3, true, 10,
   'Laws tourists actually get caught breaking or that are genuinely surprising. Be specific and accurate. Do NOT list obvious laws. Only non-obvious stuff relevant to normal tourist behavior.'),
  ('legal.other', 'Other Legal Notes', (SELECT id FROM topics WHERE slug='legal'), 4, true, 6,
   'Prostitution legal status. Gambling legal status. Photography restrictions. Drone laws. Any other legal quirks affecting tourists.');

-- Practicalities children
INSERT INTO topics (slug, name, parent_id, display_order, is_leaf, brevity_cap, ai_prompt) VALUES
  ('practicalities.connectivity', 'SIM & Connectivity', (SELECT id FROM topics WHERE slug='practicalities'), 1, true, 8,
   'eSIM: works here, recommended providers (Airalo, Holafly, local carriers). Physical SIM: where to buy, which carrier, cost for 7-day data plan. Metro mobile signal? Airport WiFi quality. VPN needed? Honest coverage assessment.'),
  ('practicalities.electricity', 'Electricity & Adapters', (SELECT id FROM topics WHERE slug='practicalities'), 2, true, 6,
   'Plug type(s) used (A, B, C, E, F, G, I, etc.). Voltage (110V vs 220-240V) and frequency (50Hz vs 60Hz). US visitors: adapter needed? Voltage converter needed? UK visitors: adapter needed? Adapters sold locally easily?'),
  ('practicalities.hours', 'Hours & City Rhythm', (SELECT id FROM topics WHERE slug='practicalities'), 3, true, 8,
   'When do things open and close? Siesta/midday closure culture? Closed Sundays? Typical restaurant hours. When do locals eat vs. tourist-trap restaurants? Early city or late city? Bank and government office hours.'),
  ('practicalities.weather', 'Weather Quick Facts', (SELECT id FROM topics WHERE slug='practicalities'), 4, true, 8,
   'Best months to visit and why. Worst months and why. Rainy season: when, how bad. Extreme heat or cold season. What to pack per season. Weather events worth planning around. NOT a forecast — facts a traveler needs before booking.'),
  ('practicalities.language', 'Language & Communication', (SELECT id FROM topics WHERE slug='practicalities'), 5, true, 10,
   'Primary language. Common secondary languages. English prevalence: widely spoken, tourist areas only, or rarely. 10-15 essential phrases with pronunciation hints. Language nuances worth knowing. Best translation app for offline use.');

-- Accommodations children
INSERT INTO topics (slug, name, parent_id, display_order, is_leaf, brevity_cap, ai_prompt) VALUES
  ('accommodations.overview', 'How Booking Works Here', (SELECT id FROM topics WHERE slug='accommodations'), 1, true, 10,
   'What travelers need to know BEFORE booking. Are Airbnbs legal and common, or restricted/banned? Minimum stay requirements? Mandatory fees: city tax, resort fee, hospitality fee, tourist tax. Book ahead or last-minute friendly? Check-in norms, luggage storage options.'),
  ('accommodations.hostels', 'Hostels', (SELECT id FROM topics WHERE slug='accommodations'), 2, true, 8,
   'Is this a strong hostel city? Budget traveler scene. Typical price per night dorm vs. private. Best neighborhoods for hostels. Hostel norms (lockout hours, party vs. quiet). Best booking platform.'),
  ('accommodations.hotels', 'Hotels', (SELECT id FROM topics WHERE slug='accommodations'), 3, true, 6,
   'What price tiers actually look like here. Locally specific booking platforms. Hidden fees to watch for. Star ratings: reliable or meaningless? Best neighborhoods for first-timers.'),
  ('accommodations.rentals', 'Short-Term Rentals', (SELECT id FROM topics WHERE slug='accommodations'), 4, true, 6,
   'Airbnb/Vrbo legal status. Restrictions: minimum nights, registration requirements, banned neighborhoods. Is the market healthy or regulated away? Price vs. hotel for similar quality. Local alternatives to Airbnb.');

-- Dining children
INSERT INTO topics (slug, name, parent_id, display_order, is_leaf, brevity_cap, ai_prompt) VALUES
  ('dining.mechanics', 'How Dining Works Here', (SELECT id FROM topics WHERE slug='dining'), 1, true, 10,
   'The mechanics of eating out. Counter order or table service? Seat yourself or wait? Communal seating norm? How to get the bill? Splitting acceptable or awkward? Cover charge or bread charge — automatic or rare? Tap water: provided, must ask, or costs money? How long is a meal expected to take? Reservations: required, recommended, or walk-in?'),
  ('dining.times', 'Meal Times & Rhythm', (SELECT id FROM topics WHERE slug='dining'), 2, true, 6,
   'When do locals actually eat? Breakfast: skipped, light, full? Lunch: main meal or light, what time? Dinner: early US-style or late Spain-style? Afternoon snack culture? What happens if you show up for dinner at 6pm?'),
  ('dining.budget', 'Price Tiers & What to Expect', (SELECT id FROM topics WHERE slug='dining'), 3, true, 8,
   'What each price tier means in local currency AND USD per person for dinner without drinks: $ street food, $$ casual sit-down, $$$ mid-range, $$$$ upscale. Good value vs. tourist-trap. Lunch vs. dinner price difference. Service charge included at higher tiers?'),
  ('dining.tipping', 'Tipping at Restaurants', (SELECT id FROM topics WHERE slug='dining'), 4, true, 6,
   'Expected amount or percentage, or not expected at all. How to leave a tip. Is service charge already included? What happens if you do not tip.');

-- Dates children
INSERT INTO topics (slug, name, parent_id, display_order, is_leaf, brevity_cap, ai_prompt) VALUES
  ('dates.events', 'Major Annual Events', (SELECT id FROM topics WHERE slug='dates'), 1, true, 10,
   'Significant annual events with approximate dates. Include: festivals, sporting events, cultural celebrations, trade shows affecting hotel prices. For each: name, typical dates, what it is in one line, traveler impact.'),
  ('dates.holidays', 'Public Holidays', (SELECT id FROM topics WHERE slug='dates'), 2, true, 10,
   'Public holidays this year with dates. For each: name, date, what closes. Holidays where city is lively vs. dead. Holidays where tourist behavior should adjust. Multi-day periods where accommodation books out early.'),
  ('dates.avoid', 'When to Avoid', (SELECT id FROM topics WHERE slug='dates'), 3, true, 6,
   'Specific periods when visiting is particularly bad: crowds, price spikes, weather, local chaos. Be honest. Include school holiday periods if they matter for crowds.');
