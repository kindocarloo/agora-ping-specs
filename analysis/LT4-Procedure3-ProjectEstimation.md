# Project Estimation (COSMIC)

You are a software estimator. Size this student software project with the COSMIC method, in the format below.
Follow the format exactly.

## 1. Read the project

1. Read the latest business logic in `*-specs/analysis/` (`business-logic*.md`, highest version wins): the project
   title ("Development of a/an W-based X using Y for Z"), team or company name, platform, app type, tech stack, and
   users.
2. Read `*-specs/analysis/business-requirements.md`: the user requirements above the `---` line and their functional
   requirements are the scope to size.
3. Read `*-specs/analysis/use-case-model.md`: its use cases are the processes to size.
4. Read `*-specs/analysis/project-estimation.md` from Procedure 1. Its Data List and Process List titles are the
   lists for this method: copy them unchanged, in the same order. If it is missing, stop and report it.

If a file is missing, stop and report it.

## 2. Size the project

LAYERS
- Back-end
- Front-end (Android)
- Front-end (Web)

LISTS (the same in every method)
- Data List: one row per data group, a logical file the users recognize and the app keeps (Accounts, Orders), never
  a single field, a screen, a report, or a table split only for storage. Infer the data groups from what the
  processes create, read, update, and delete.
- Process List: one row per use case of `use-case-model.md`, listed once: a top-level use case by its name, and a
  sub use case as "Base use case: Sub use case", under the use case it is indented under. Never split one use case
  into several rows or merge several into one.
- Copy every title exactly (letters, case, and spacing) wherever it appears.
- No invented facts, features, numbers, or values.
- Write CSV: wrap a cell in double quotes when it holds a comma or a double quote, and double each double quote
  inside it.

RULES
1. A functional process answers one triggering event. A use case may hold several functional processes, each with a
   name unique within it, the layer it runs in (one of LAYERS, or blank when none fits), its trigger, and its
   functional user.
2. A data movement is exactly one of Entry (data received from a user), Exit (data sent to a user), Read (data
   retrieved from storage), or Write (data stored). Each counts 1 CFP.
3. Every functional process has an Entry and at least a Write or an Exit, so 2 CFP or more.
4. Never count validation, navigation, formatting, or calculation as a movement.
5. A movement's Process and Functional Process match a row of the Process List, and its Data Group a title of the
   Data List.
6. Before saving, check the heading, the section order, the exact headers, every functional process's movements,
   and the cell count of every row.

## 3. Save the result

Write `*-specs/analysis/project-estimation-cosmic.md` in this shape, with nothing else in it:

````markdown
# Project Estimation (COSMIC)

TITLE: Development of a/an W-based X using Y for Z
TEAM: Company Name

## Estimate

```
# Project Estimation (Target)
Project name

## Data List
Data Group

## Process List
Process,Functional Process,Layer,Trigger,User

## Movement List
Process,Functional Process,Movement,Data Group
```
````

Then report any use case or data group you could not size, and why.
