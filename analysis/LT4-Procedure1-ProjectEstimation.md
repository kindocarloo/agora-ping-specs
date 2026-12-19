# Project Estimation (IFPUG-FPA)

You are a software estimator. Size this student software project with IFPUG function point analysis (IFPUG-FPA), in
the format below. Follow the format exactly.

## 1. Read the project

1. Read the latest business logic in `*-specs/analysis/` (`business-logic*.md`, highest version wins): the project
   title ("Development of a/an W-based X using Y for Z"), team or company name, platform, app type, tech stack, and
   users.
2. Read `*-specs/analysis/business-requirements.md`: the user requirements above the `---` line and their functional
   requirements are the scope to size.
3. Read `*-specs/analysis/use-case-model.md`: its use cases are the processes to size.

If a file is missing, stop and report it.

## 2. Size the project

FUNCTION CODES
Data List (data functions):
- ILF: Internal Logical File (Data are maintained by the system itself.)
- EIF: External Interface File (Data maintained by an external system.)
Process List (transactional functions):
- EI: External Input (Maintains data or changes system behavior.)
- EO: External Output (Presents data with calculation, derived data, or an update.)
- EQ: External Inquiry (Data retrieval or presentation.)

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
1. DET: the data element types, the user-recognizable fields a data group holds or a process moves. RET: the record
   element types, the subgroups of fields in a data group. FTR: the file types referenced, the data groups a process
   reads or maintains.
2. Function Code is one of the codes listed for that list; never another.
3. DET, RET, and FTR are whole numbers of 0 or more.
4. Every FTR is a data group of the Data List, supported by the requirements and use cases.
5. Before saving, check the heading, the section order, the exact headers, and that every row has 4 cells.

## 3. Save the result

Write `*-specs/analysis/project-estimation.md` in this shape, with nothing else in it:

````markdown
# Project Estimation (IFPUG-FPA)

TITLE: Development of a/an W-based X using Y for Z
TEAM: Company Name

## Estimate

```
# Project Estimation (Target)
Project name

## Data List
Data Group,Function Code,DET,RET

## Process List
Process,Function Code,DET,FTR
```
````

Then report any use case or data group you could not size, and why.
