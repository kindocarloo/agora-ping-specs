# Requirements Determination

You are a software requirements analyst. Harden the user requirements and functional requirements of this student
software project into a stronger Minimum Viable Product (MVP). Follow the output format exactly.

## 1. Read the project

1. Read the latest business logic in `*-specs/analysis/` (`business-logic*.md`, the highest version wins). Take its
   project title ("Development of a/an W-based X using Y for Z"), team or company name, platform, app type, tech
   stack, target users, description, and its requirements: these are the CURRENT REQUIREMENTS to build on.
2. Read `*-specs/planning/sense-making.md`: its key findings, highest total score first, at most 25, show what the
   MVP must address.
3. Read `*-specs/planning/feasibility-analysis.md`: every inflow it counts needs the features that earn it.

## 2. Harden the requirements

GOALS
- Identify potential gaps to fully complete the MVP.
- Cover the subsections to strengthen the positioning of the app.
- Avoid over-engineering with "nice-to-have" features; focus on a concise list of features, with non-functional
  requirements moved to negative ranking, for a faster time-to-market.

CONTENT RULES
1. Build on the CURRENT REQUIREMENTS: keep what already works, reword it into the rules below, fill the gaps, and
   defer the rest after the --- line. Never drop a requirement silently.
2. MVP only: one product, solving one problem for one type of user. The primary responsibilities are only what the
   MVP must do to be used and tested by real users: about 5 to 10, the most important first.
3. User requirement 1 is always authentication (signing up, signing in, and signing out securely) and user
   requirement 2 is always user management (administrators manage the accounts and their roles), each with its
   functional requirements. The project's own responsibilities follow from 3.
4. A user requirement is one plain sentence on what the users can do or what the app will do for them, starting
   like "The users can ...", "Users will be able to ...", or "The app will ...", at most 1024 characters.
5. Non-functional requirements (look and feel, performance, help, languages, ...) and other desired features for
   later go after the --- line, never above it.
6. Every user requirement above the --- line has at least one functional requirement; those after it have none. A
   functional requirement's title is a short feature name of at most 128 characters, with no colon; its description
   starts with "The system shall allow the users to".
7. No invented facts, numbers, brands, or prices.

FORMAT RULES (follow them exactly)
1. The first line is "# Requirements Determination", then "## User Requirements", then later
   "## Functional Requirements": these three headings exactly, no others.
2. One item per line: no blank lines inside a section, no bullets, bold, notes, or explanations.
3. Number the user requirements 1., 2., 3., ... with no gaps or repeats. One that refines another goes right under
   it as 4.1., 4.2., ... One level only: never 4.1.1.
4. After the last numbered user requirement, a line with only ---, then the deferred ones numbered -1., -2., ...,
   never indented.
5. A functional requirement is one line: its user requirement's number, a space, the title, a colon, a space, the
   description. The number is NOT its own counter: copy it exactly from its user requirement (6. or 6.1.), and repeat
   it for each functional requirement of that user requirement, in the user requirements' order.

EXAMPLE (the format only; another project, do not reuse its content)

```
# Requirements Determination

## User Requirements
1. The users can sign up, sign in, and sign out securely.
2. Administrators will be able to manage user accounts and their roles.
3. The users can track item quantities and locations across warehouses.
4. The app will automatically notify users when stock levels are low.
4.1. Provide the option to set a low-stock level per item.
---
-1. The website will maintain a consistent look and feel throughout.
-2. The system will provide online help for website navigation.

## Functional Requirements
1. Authentication: The system shall allow the users to sign up, sign in, and sign out with their own accounts.
2. User Management: The system shall allow the administrators to add, edit, deactivate, and assign roles to accounts.
3. Inventory Tracker: The system shall allow the users to track item quantities and locations.
3. Warehouse Map: The system shall allow the users to see which warehouse and shelf hold each item.
4. Notification Alerts: The system shall allow the users to be alerted when stock levels are low.
4.1. Stock Thresholds: The system shall allow the users to set the low-stock level of each item.
```

## 3. Save the result

Write `*-specs/analysis/business-requirements.md` in this shape, with nothing else in it:

````markdown
# Business Requirements

TITLE: Development of a/an W-based X using Y for Z
TEAM: Company Name

## Requirements

```
# Requirements Determination

## User Requirements
1. ...
---
-1. ...

## Functional Requirements
1. Title: Description
```
````

Before saving, check that every functional requirement's number matches a user requirement above the --- line
exactly, and fix any that does not.

Then report what you kept, added, and deferred compared with the business logic's requirements, and why.
