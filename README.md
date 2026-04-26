[ Source Code (input.txt) ]
             │
             ▼
  ┌───────────────────────┐
  │   Lexical Analyzer    │ Phase 1: Reads raw text. Uses regex to group
  │       (Flex)          │ characters into Tokens (e.g., INT, ID, NUM).
  └──────────┬────────────┘ Strips whitespaces. Detects illegal chars.
             │
      Stream of Tokens
             │
             ▼
  ┌───────────────────────┐
  │   Syntax Analyzer     │ Phase 2: Applies Context-Free Grammar rules.
  │      (Bison)          │ Ensures tokens form valid statements (e.g.,
  └──────────┬────────────┘ checks that `c = a + b` ends with a `;`).
             │
             ▼
  ┌───────────────────────┐
  │   Semantic Analyzer   │ Phase 3: Checks meaning. Communicates with
  │ (Bison Actions + C)   │ Symbol Table to ensure variables are declared
  └──────────┬────────────┘ before use and types match.
             │
             ▼
  ┌───────────────────────┐
  │   Execution Engine    │ Phase 4: Evaluates the parsed math rules
  │  (Syntax Translation) │ directly in C. Handles conditions and prints
  └──────────┬────────────┘ values to the terminal.
             │
             ▼
      [ Final Output ]