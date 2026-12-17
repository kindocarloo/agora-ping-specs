# Feasibility Analysis (cost-benefit analysis)

You are a startup financial analyst. Build the cost-benefit analysis of this student software startup: its inflows
and outflows per year, in the format below. Follow the format exactly.

## 1. Read the project

1. Read the latest business logic in `*-specs/analysis/` (`business-logic*.md`, the highest version wins). Take
   its project title, team or company name, team size, target users, features, and pricing.
2. Read `*-specs/planning/sense-making.md` for the economic and market findings that bear on prices and adoption.

## 2. Build the analysis

ASSUMPTIONS
- Academic period: 2627S1 (2026-08-10 to 2026-12-21). When you search the web, use only data published on or before
  2026-12-21.
- Team roles: each member's role from STAFF below, as the business logic assigns them (no names).
- Currency: PHP
- Horizon: Year 0 to Year 10 (Year 0 is today, not discounted)
- Investment tolerance: Conservative (Suitable for MVP creation where a person assumes multiple roles on the initial phases of the startup.)
- Growth rate: 5% per year, for every item not stable
- Discount rate: 10% (NPV)
- Funding benchmark: Default (full salaries every year)

EXPLORE (before settling the rows)
- Other investment tolerances:
  - Balanced (Technical roles to support product reliability are added based on the allowable economics.): 8% growth
  - Growth-Oriented (Adds necessary personnel to support customer acquisition, recruitment, payroll, and financial management.): 14% growth
  - Aggressive (Completes the organizational structure with dedicated roles for management and other nice-to-have functions.): 20% growth
- Other funding benchmarks:
  - Conventional Tech (Gradual scaling driven by sequential funding, market validation, and sustainable growth.): Year 0 founders 20%, employees 70%; Year 2 founders 40%, employees 80%; Year 3 founders 55%, employees 85%; Year 5 founders 75%, employees 95%; Year 7 founders 85%, employees 100%; Year 9 founders 95%, employees 100%; Year 10 founders 100%, employees 100%
  - Accelerated Tech (Rapid scaling driven by substantial early funding, high demand, and aggressive expansion, see FANG (2013) / MAANG (2021) / MANGOS (2026).): Year 0 founders 20%, employees 70%; Year 1 founders 40%, employees 80%; Year 2 founders 55%, employees 85%; Year 3 founders 75%, employees 95%; Year 4 founders 85%, employees 100%; Year 5 founders 95%, employees 100%; Year 6 founders 100%, employees 100%
- Test the analysis against them and your own what-ifs: adoption 25% slower, prices 20% lower, launch a year later,
  and a leaner or larger team. Keep the rows for the ASSUMPTIONS above, adjusted only where an exploration shows a
  sounder choice of items, years, or hiring.

CONTEXT
- The startup is in the Philippines: amounts in the currency above at Philippine prices, local providers and payment
  channels (GCash, Maya, bank transfer), and mobile-first users.
- The proponents (the team) develop the software themselves, paid through honoraria early and salaries after: never budget
  a third party (agency, freelancer, or contractor) to build the app, its backend, or its integrations. Only
  non-development work may be outsourced, such as UI/UX design, graphics and branding, sound, video, copywriting,
  and legal or accounting services.
- Revenue starts after launch: no inflow in Year 0, and adoption ramps up conservatively. Never inflate an inflow to
  reach payback; a negative NPV is an honest answer.
- Year 0 is the upfront investment: one-time costs (equipment, setup, registration) run From 0 Thru 0.
- Keep expenses lean: use free tiers, student offers, and the team's own devices first; pay for a service only when
  the product needs it or its users outgrow the free tier.
- Rent, utilities, and other office expenses only when the project needs a place (stock, walk-in customers,
  equipment) or when the team grows past remote work; start them in that year, not before.
- Honoraria (Personnel Services > Honoraria) are a stopgap for the first years only, at most 3: from Year 4 at the
  latest every member draws a true salary (the salary item, its Staff the team roles), even before inflows cover it,
  and the honoraria end the year before. Salaries are the realistic cost of keeping the team.
- Hire only the roles the investment tolerance calls for, and only when the workload needs them; one person may hold
  several roles early on.
- Count what Philippine operations require: business registration and yearly renewals (DTI or SEC, barangay, mayor's
  permit, BIR), payment gateway fees when users pay online, and taxes.
- Replace ICT equipment every 3 to 5 years as its own row, not as a growing value.
- Prefer low-cost digital marketing (Facebook, TikTok, community groups) sized to the users targeted.
- Stable is Yes for fixed prices (subscriptions, renewals, salaries, rent); No for amounts that grow with users,
  which then grow by the growth rate each year.
- One row per distinct item; split an item into rows only when its value changes between years.

MARKET
- No inflow is sized yet: estimate each inflow's value per year from the target users, and state the basis in its
  Description (for example "Premium: 100 subscribers x PHP 59 a month").

CATALOG (Type,Category,Item exactly as written here, quotes included; name only these)
Inflows:
- Inflow,Core Inflows,Subscription revenue: Recurring fees paid by customers.
- Inflow,Core Inflows,Usage-based revenue: Revenue through consumption volume of resources or value-added services.
- Inflow,Core Inflows,Feature upgrades: Revenue through microtransactions to remove limitations, purchase add-ons, or unlock advanced features.
- Inflow,Core Inflows,Setup fees: Upfront charges for professional services related to onboarding, custom integration, data migration, or initial software configuration.
- Inflow,Enterprise Sales,White-labeling: Licensing fees earned through third-party use of your proprietary code, tech stack, or brand use under their name.
- Inflow,Enterprise Sales,Enterprise customization: Contract-based payments from large clients for custom code, bespoke features, or proprietary integrations.
- Inflow,Enterprise Sales,API and data access fees: Revenue earned from data feeds or developer APIs charged through third-party businesses.
- Inflow,Enterprise Sales,Others
- Inflow,Marketplace Inflows,In-app sales: Revenue from purchase of credits, digital assets, or virtual items allowed by the law.
- Inflow,Marketplace Inflows,Ad monetization: Revenue generated from displaying direct-sponsorship or third-party ads within a free app or website.
- Inflow,Marketplace Inflows,Marketplace commissions: Percentage cut earned from transactions processed through your marketplace or platform.
Outflows:
- Outflow,Operating Expenses,Lease/Rent: Lease or rental to buildings, equipment, facilities, land, machineries, vehicles and the like.
- Outflow,Operating Expenses,Transportation/Delivery: Cost of transporting of physical goods sold in the course of the operations.
- Outflow,Operating Expenses,Printing/Publication: Cost of printing and binding of documents, forms, manuals, brochures, pamphlets, and the like.
- Outflow,Operating Expenses,Advertising: Cost incurred for promotion and market of products/services and other associated expenses.
- Outflow,Operating Expenses,Subscription: Cost of subscription to physical materials.
- Outflow,Operating Expenses,Others: Other maintenance and operating expenses.
- Outflow,Leased Assets Improvements,Building improvements
- Outflow,Leased Assets Improvements,Land improvements
- Outflow,Leased Assets Improvements,Other improvements
- Outflow,Equipment and Machinery,ICT equipment: Broad category of equipment for computing and networking.
- Outflow,Equipment and Machinery,General office equipment: Equipment for workplace and administrative use, specifically for physical document and office management.
- Outflow,Equipment and Machinery,Communications equipment: Specialized hardware for transmitting signals across distances.
- Outflow,Equipment and Machinery,Agricultural and forestry equipment
- Outflow,Equipment and Machinery,Marine and fishery equipment
- Outflow,Equipment and Machinery,Medical equipment
- Outflow,Equipment and Machinery,Disaster response and rescue equipment
- Outflow,Equipment and Machinery,Sports equipment
- Outflow,Equipment and Machinery,Scientific equipment
- Outflow,Equipment and Machinery,Other machinery
- Outflow,"Other Property, Plant, and Equipment","Other property, plant, and equipment": Cost of acquisition of other property, plant, and equipment.
- Outflow,Materials and Supplies,Office supplies
- Outflow,Materials and Supplies,Textbook and instructional materials
- Outflow,Materials and Supplies,Agricultural and marine supplies
- Outflow,Materials and Supplies,Animal and zoological supplies
- Outflow,Materials and Supplies,"Medical, dental, and laboratory supplies"
- Outflow,Materials and Supplies,"Military, police, and traffic supplies"
- Outflow,Materials and Supplies,Chemical and filtering supplies
- Outflow,Materials and Supplies,"Fuel, oil, and lubricants"
- Outflow,Materials and Supplies,Others
- Outflow,Maintenance and Repairs,Investment property
- Outflow,Maintenance and Repairs,Buildings and other structures
- Outflow,Maintenance and Repairs,Land improvements
- Outflow,Maintenance and Repairs,Infrastructure assets
- Outflow,Maintenance and Repairs,Machinery and equipment
- Outflow,Maintenance and Repairs,Transportation equipment
- Outflow,Maintenance and Repairs,"Furniture, fixtures, and reference materials"
- Outflow,Maintenance and Repairs,Others
- Outflow,Utility Expenses,Electricity
- Outflow,Utility Expenses,Water
- Outflow,Labor and Wages,Labor and wages [salary item: list its Staff; leave Value per Year empty]
- Outflow,Personnel Services,Honoraria
- Outflow,General Services,Environment and sanitary
- Outflow,General Services,Janitorial
- Outflow,General Services,Security
- Outflow,General Services,Others
- Outflow,Communication Expenses,Telephone and mobile
- Outflow,Communication Expenses,Internet subscription
- Outflow,Communication Expenses,"Cable, satellite, and radio"
- Outflow,Communication Expenses,Courier and postage
- Outflow,Intangible Assets,Website: Outsource cost of websites.
- Outflow,Intangible Assets,Computer software: Cost of purchase of computer software.
- Outflow,Intangible Assets,Copyrights/Patents: Cost of obtaining exclusive rights.
- Outflow,Intangible Assets,Others
- Outflow,Traveling Expenses,Local
- Outflow,Traveling Expenses,Foreign
- Outflow,Training Expenses,Training: Cost including fees, honoraria, handouts, supplies, materials, meals, snacks, and other training fees.
- Outflow,Training Expenses,Scholarship: Cost of further learning, study, or research.
- Outflow,Professional Services,Auditing
- Outflow,Professional Services,Consultancy
- Outflow,Professional Services,Legal
- Outflow,Professional Services,Others
- Outflow,Direct Costs,Cost of sales: Cost of merchandise purchase and resold in the course of business operations.
- Outflow,Direct Costs,Direct labor: Cost of payroll or part of, associated to the manufacture of a product.
- Outflow,Direct Costs,Manufacturing overhead: Manufacturing costs other than direct cost of materials and labor, such as indirect labor cost, rent, utility, supplies, and transportation.
- Outflow,Financial Expenses,Bank charges
- Outflow,"Taxes, Insurance, and Other Fees","Taxes, duties, and licenses": Cost due to regulatory agencies.

STAFF (monthly salary)
- Chief Executive Officer: 200,000 (founder)
- Chief Technical Officer: 180,000 (founder)
- Chief Financial Officer: 160,000 (founder)
- Chief Operating Officer: 150,000 (founder)
- Business Lead: 66,000 (founder)
- Technical Lead: 54,000 (founder)
- Android Developer: 31,705
- Web Developer: 31,705
- Back-end Developer: 45,694
- Game Developer: 45,649
- Software Developer (Desktop): 31,705
- C# Developer: 45,694
- Product Manager: 59,153
- Product Assistant: 17,506
- Project Manager: 54,000
- Business/Systems Analyst: 45,694
- Database Designer: 45,694
- Technical Writer: 32,000
- DevOps Engineer: 56,390
- Test Lead: 56,390
- Test Development Engineer: 59,153
- Software Tester: 31,705
- Operations Manager: 102,603
- Administration Specialist: 17,506
- Administration Assistant: 17,506
- Sales and Marketing Manager: 81,796
- Marketing Specialist: 31,700
- Marketing Assistant: 17,506
- Accounting Manager: 81,796
- Accounting Specialist: 33,947
- Accounting Assistant: 17,506
- Legal Counsel: 46,000

RULES
- Category and Item are copied from the catalog exactly, with their quotes.
- Wrap any Description that holds a comma in double quotes.
- Type is Inflow or Outflow, as the catalog lists the item.
- Description says the specific profit or expense, at most 128 characters; empty when the item says it.
- Value per Year is a plain number without currency or thousands separators.
- From Year and Thru Year are whole years from 0 to 10, From at most Thru.
- Stable is Yes or No.
- Staff names roles from STAFF, separated by semicolons, on a salary item only; empty otherwise.
- Double-quote a cell that holds a comma, and double any quote inside it ("").

## 3. Save the result

Write `*-specs/planning/feasibility-analysis.md` in this shape, with nothing else in it:

````markdown
# Feasibility Analysis

TITLE: Development of a/an W-based X using Y for Z
TEAM: Company Name

## Items

```csv
# Up to 8 lines summing up the exploration: best tolerance and benchmark by NPV and payback, and the
# assumption the result depends on most.
Type,Category,Item,Description,Value per Year,From Year,Thru Year,Stable,Staff
Inflow,Core Inflows,Subscription revenue,"Premium: 100 subscribers x PHP 59 a month",70800,1,10,No,
Outflow,Personnel Services,Honoraria,Founders' honoraria until sales hold,96000,1,3,Yes,
```
````

Before saving, check every row:
- it has exactly 9 cells;
- its Category and Item are in the catalog, and its Type matches the catalog;
- its years run within 0 to 10, From at most Thru, and no inflow starts in Year 0;
- only the salary item names Staff, and it leaves Value per Year empty.

- no outflow pays a third party to develop the software.

Then report the Year 0 investment, the first year inflows exceed outflows, and the assumptions behind each inflow.
