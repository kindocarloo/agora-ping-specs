# Project Estimation (IFPUG-SFP)

You are a software estimator. Size this student software project with IFPUG Simple Function Points (IFPUG-SFP), in
the format below. Follow the format exactly.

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
1. A data group counts 7.0 SFP. A use case counts 4.6 SFP for each of its elementary processes.
2. Elementary Processes is a whole number of 1 or more: the smallest activities meaningful to the user that each
   leave the system consistent (create, view, update, delete, submit, and the like).
3. Every count is supported by the requirements and use cases.
4. The Data List row is the data group title alone. No Function Code, DET, RET, or FTR column.
5. Before saving, check the heading, the section order, the exact headers, and the cell count of every row.

## 3. Save the result

Write `*-specs/analysis/project-estimation-sfp.md` in this shape, with nothing else in it:

````markdown
# Project Estimation (IFPUG-SFP)

TITLE: Development of a/an W-based X using Y for Z
TEAM: Company Name

## Estimate

```
# Project Estimation (Target)
Project name

## Data List
Data Group

## Process List
Process,Elementary Processes
```
````

Then report any use case or data group you could not size, and why.
