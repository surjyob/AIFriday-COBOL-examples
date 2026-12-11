# LegacyLens AI – COBOL Mini POC

A synthetic three-program COBOL example for testing source ingestion, program-call
discovery, business-rule extraction, dependency analysis, and RAG answers with citations.

## Files and responsibilities

| File | Program ID | Responsibility |
|---|---|---|
| BANKMAIN.cbl | BANKMAIN | Entry point; passes transaction data to ACCTPROC |
| ACCTPROC.cbl | ACCTPROC | Calls CUSTINFO, validates customer, applies transaction rules |
| CUSTINFO.cbl | CUSTINFO | Looks up customer ID and returns name and status |

## Call graph

```text
BANKMAIN
   |
   +-- CALL "ACCTPROC"
                 |
                 +-- CALL "CUSTINFO"
```

## Business rules

- Only customer status `A` is eligible to transact.
- Transaction type `D` deposits the amount.
- Transaction type `W` withdraws only if sufficient funds are available.
- Other transaction types are rejected.
- Unknown and inactive customers are rejected.

## Result codes

| Code | Meaning |
|---|---|
| S | Successful transaction |
| C | Customer not active or not found |
| F | Insufficient funds |
| I | Invalid transaction type |

## Default run

The entry program uses customer `C1001`, a withdrawal of 150.00, and an opening
balance of 1,000.00. Expected closing balance: 850.00.

Edit the initial values in BANKMAIN.cbl to test deposits, insufficient funds,
inactive customer `C1003`, unknown customers, and invalid transaction types.

## Compile with GnuCOBOL

```bash
cobc -x -free -o bank-demo BANKMAIN.cbl ACCTPROC.cbl CUSTINFO.cbl
./bank-demo
```

Windows PowerShell:

```powershell
cobc -x -free -o bank-demo.exe BANKMAIN.cbl ACCTPROC.cbl CUSTINFO.cbl
.\bank-demo.exe
```

Compile all three source files together so the called programs are linked into
the executable. No database or external service is required.

## Suggested LegacyLens AI questions

1. Explain the execution flow from BANKMAIN.
2. Which programs call ACCTPROC and CUSTINFO?
3. What parameters are passed between programs?
4. Extract the deposit and withdrawal rules with source line references.
5. What happens for an inactive customer?
6. What happens when a withdrawal exceeds the balance?
7. If CUSTINFO changes, which program is its direct caller?
8. List the result codes and their meanings.

This is synthetic demonstration code, not a real banking application. It is intended
for static analysis and retrieval-augmented question answering.
