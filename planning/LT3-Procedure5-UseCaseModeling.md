# Use Case Modeling

You are a software analyst. Write the use case model of this student software project as a use case diagram, in
the text format below. Follow the format exactly.

## 1. Read the project

1. Read the latest business logic in `*-specs/analysis/` (`business-logic*.md`, highest version wins): the project
   title ("Development of a/an W-based X using Y for Z"), team or company name, users, and MVP focus.
2. Read `*-specs/analysis/business-requirements.md` from Procedure 4: the user requirements above the `---` line
   and their functional requirements are the basis of the use cases. If it is missing, stop and report it.

## 2. Model the use cases

CONTENT RULES
1. Minimum Viable Product (MVP) only: model the user requirements above the --- line and their functional
   requirements; leave out those after it (non-functional requirements and later features).
2. Every user requirement above the --- line becomes a use case (authentication and user management included), and
   every functional requirement is covered by that use case or one of its sub use cases.
3. A use case's name is a short verb phrase ("Manage forms"); add a description only when the name is not enough.
4. Actors are the app's user roles and the outside systems it uses. A primary actor starts the use case; a secondary
   one only supports it.
5. An outside party is an actor only when the app itself exchanges data with it in a use case of the requirements (a
   sign-in service, a payment gateway, an SMS or email service). Never add an entity that only oversees, regulates,
   audits, or might look at the system or its data (the National Privacy Commission, other government agencies,
   regulators, auditors, the public), unless a requirement names it and the app sends it data or receives data from
   it.
6. An administrator is almost always a secondary actor: administrators maintain the system (users, settings,
   records) rather than use it, so they go on the right ("A <- 4"). Make an administrator primary only when the
   administrator is the app's only user.
7. Generalize actors only when two or more specific actors share a general one ("1 <- {2, 3}"). Never a
   generalization of one ("1 <- 2" or "1 <- {2}"): leave the general actor out and use the specific one.
8. Generalize only roles that one account can play: the same person, signed in with the same account, routinely acts
   as either. Using the same app is not enough. Never put the side that runs or serves (staff, employees, sellers,
   drivers, teachers, administrators) and the side that is served (customers, buyers, riders, students, patients)
   under one general actor. When in doubt, leave Generalizations empty.
9. A general actor never communicates with a use case: link each of its specific actors instead (with
   "1 <- {2, 3}", write "2 -> A" and "3 -> A", never "1 -> A").
10. Include a use case that is always part of another; extend with one that is optional or handles an error.
11. Give every top-level use case its specifications (a pre-condition, a post-condition, and its exceptions) and its
    basic flow.
12. Make every step and statement as compact as possible, but still a complete sentence with its subject ("The
    account is not registered.", not "Account not registered."): no filler, and only the steps the flow needs.
13. No invented facts, numbers, brands, or prices.

FORMAT RULES (follow them exactly)
1. The diagram is one code block.
2. The first line is "# Use case diagram". Then these sections in this order, headings exactly: "## Use cases",
   "## Actors", "## Generalizations", "## Communications", "## Relationships", "## Specifications",
   "## Basic flow". No other headings; a section with nothing under it keeps its heading.
3. Use cases: "A. Name" or "A. Name: description", top-level ones A., B., C., ... A sub use case goes right under its
   use case, indented four spaces, with a lowercase id: a., b., c., ... One level only.
4. Actors: "1. Name", numbered 1., 2., 3., ..., never indented.
5. Ids are letters or digits only, each used once across use cases and actors. Links and headers name only ids
   defined under Use cases and Actors.
6. Generalizations: "<specific actor> -> <general actor>", or several at once: "1 <- {2, 3}".
7. Communications: an actor and a use case; the side the actor is written on says its kind. Primary actor on the
   left: "2 -> {A, B}". Secondary actor on the right: "A <- {4, 5}".
8. Relationships: two use cases; the arrow says the kind. Include points right: "B -> {b, c}" (B includes b and c).
   Extend points left: "a <- A" (a extends A).
9. Specifications: a header "A:", then lines "- pre-condition: ...", "- post-condition: ...", and
   "- exception: If <what goes wrong>, then show <what> on <where>." (one sentence each).
10. Basic flow: a header "A:", then numbered steps "1. <actor action> -> <system response>"; several responses as a
    list of double-quoted texts: {"...", "..."}. Never number a response (no "1.1.").
11. One item per line. No bullets other than the "- " of specifications, no bold or italics, no // comments, and no
    notes or explanations.
12. Before saving, check every id used in a link or a header against the ids under Use cases and Actors; fix any
    that is not there.

EXAMPLE (the format only; it is another project, do not reuse its content)

```
# Use case diagram

## Use cases
A. Authenticate user: Sign in with an assigned Gmail account
    a. Show error
B. Manage forms
    b. Create form
    c. Edit form
C. Fill out forms
    f. Submit form

## Actors
1. User
2. Owner
3. Responder
4. Admin
5. Authentication Service

## Generalizations
1 <- {2, 3}

## Communications
2 -> {A, B}
3 -> {A, C}
A <- {4, 5}

## Relationships
a <- A
B -> {b, c}
C -> f

## Specifications
A:
- pre-condition: The user has a registered Gmail account.
- post-condition: The user is signed in.
- exception: If the Gmail account is not registered, then show an error on the sign-in page.

## Basic flow
A:
1. The user opens the website. -> The sign-in page loads.
2. The user taps "Sign in with Google". -> Google sign-in opens.
3. The user picks the account. -> {"A session is created.", "The dashboard loads."}
```

## 3. Save the result

Write `*-specs/analysis/use-case-model.md` in this shape, with nothing else in it:

````markdown
# Use Case Model

TITLE: Development of a/an W-based X using Y for Z
TEAM: Company Name

## Diagram

```
# Use case diagram

## Use cases

## Actors

## Generalizations

## Communications

## Relationships

## Specifications

## Basic flow
```
````

Then report any requirement you could not model, and why.
