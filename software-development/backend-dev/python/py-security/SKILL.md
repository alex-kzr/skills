---
name: py-security
description: Find and remediate Python security vulnerabilities. Use for Python security reviews, Bandit or Ruff security findings, secret handling, SQL injection prevention, unsafe deserialization, cryptography, TLS, and shell-injection risks.
---

# Python Security Analysis and Remediation

Find and fix security vulnerabilities in Python code following Engineering Charter security principles.

## Objectives

1. Detect security vulnerabilities using automated scanners
2. Identify SQL injection risks
3. Find hardcoded secrets and credentials
4. Detect weak cryptographic practices
5. Fix vulnerabilities following secure coding patterns
6. Prevent secrets from being committed to git

## Required Tools

**Add to `[dependency-groups]` dev**: `"bandit"`, `"ruff"`

- **bandit**: AST-based security scanner
- **ruff --select S**: Built-in Bandit rules (faster alternative)

Use the repository's approved dependency and tool configuration. Do not create agent-specific
permission files as part of a security review.

## Discovery Phase

### Run Security Scanners

```bash
# Using bandit (comprehensive reports)
bandit -r . -f json -o bandit_report.json
bandit -r . -ll  # Show only medium/high severity

# Using ruff (faster, integrates with existing tooling)
ruff check . --select S
ruff check . --select S --output-format=json > security_report.json
```

### Common Vulnerability Categories

**High severity** (fix immediately):
- **S608**: SQL injection via string formatting
- **S105, S106, S107**: Hardcoded passwords, secrets, keys
- **S501, S506**: Weak SSL/TLS configuration
- **S324**: Insecure hash functions (MD5, SHA1)
- **S602, S603, S604, S605, S606, S607**: Shell injection risks

**Medium severity**:
- **S311**: Insecure random number generation
- **S301, S302, S303**: Insecure deserialization (pickle)
- **S701, S702**: Jinja2 autoescape issues

**Low severity** (consider context):
- **S101**: Use of assert (disabled in production)
- **S104**: Binding to all interfaces (0.0.0.0)

## Remediation Patterns

### SQL Injection Prevention

```python
# BEFORE - Vulnerable to SQL injection
def get_user(user_id: str) -> dict:
    cursor.execute(f"SELECT * FROM users WHERE id = {user_id}")
    return cursor.fetchone()

# AFTER - Use parametrized queries
def get_user(user_id: str) -> dict:
    cursor.execute("SELECT * FROM users WHERE id = %s", (user_id,))
    return cursor.fetchone()

# For dynamic table/column names (cannot be parametrized)
from psycopg2 import sql

def get_data(table_name: str, column: str) -> list:
    # Validate inputs first!
    allowed_tables = {"users", "orders", "products"}
    if table_name not in allowed_tables:
        raise ValueError(f"Invalid table: {table_name}")

    query = sql.SQL("SELECT {column} FROM {table}").format(
        column=sql.Identifier(column),
        table=sql.Identifier(table_name)
    )
    cursor.execute(query)
    return cursor.fetchall()
```

### Hardcoded Secrets Removal

```python
# BEFORE - Hardcoded secrets (NEVER commit these)
API_KEY = "sk-1234567890abcdef"
DATABASE_URL = "postgres://user:password@localhost/db"
SECRET_TOKEN = "my-secret-token-123"

# AFTER - Use environment variables
import os

API_KEY = os.environ["API_KEY"]  # Raises if not set
DATABASE_URL = os.getenv("DATABASE_URL", "postgres://localhost/db")  # With default
SECRET_TOKEN = os.environ.get("SECRET_TOKEN")  # Returns None if not set

# For development, use python-dotenv
from dotenv import load_dotenv
load_dotenv()  # Loads from .env file (add .env to .gitignore!)
API_KEY = os.environ["API_KEY"]
```

### Investigating accidental secret output

- Inspect the complete relevant test outputs and session artifacts, not just a truncated preview or one guessed failing test; the actual leak may have occurred in a different failure.
- Compare known secret variable names and, when available, current values against stored output programmatically without printing matching values or secret-bearing lines. Report confirmed names separately from possible exposures, identify retained logs and uncertainty, and avoid treating a negative match against a different process environment as proof of safety. Notify the owner promptly and obtain approval before disruptive credential rotation.

### Protecting local credentials and password hashes

- For a new Windows NTFS private directory, use an exclusive create operation that receives the intended protected DACL at creation (for example, `win32file.CreateDirectory` with a `SECURITY_ATTRIBUTES` descriptor). Validate the parent and resulting owner/DACL separately, and verify an existing destination is rejected. `.NET Directory.CreateDirectory` can silently reuse an existing directory and is not an exclusive-create primitive. Test with disposable paths; directory DACL shape alone does not prove effective sandbox access.
- When building .NET inside a disposable private directory, disable shared compilation and MSBuild server/node reuse (`UseSharedCompilation=false`, `-nodeReuse:false`, and the corresponding environment controls), then test actual cleanup. Otherwise a surviving VBCSCompiler can retain handles on the private TEMP tree; never terminate an unrelated compiler process without verifying its identity and fixture-specific environment.
- Inspect the ACL of both the parent directory and the sensitive file, including inherited entries; resolve unexpected Windows SIDs to account names before deciding whether access is authorized. For example, `icacls <directory>` and `icacls <file>` show ACL entries; translate a SID with `SecurityIdentifier.Translate(NTAccount)` in PowerShell. Do not print the credential or hash while diagnosing permissions.
- Remove an unintended grant only within authorized scope, then inspect both ACLs again and rerun the project's security checks; a one-time ACL-shape pass does not prove effective access, disk encryption, or that later processes will not alter permissions. Treat possible hash exposure as a risk, not proof of access; tell the owner what was exposed and whether actual access is known.

### Validating service PKI at launch

- Test certificate roles, SANs, exact trust bundles and certificate/key generation consistency with synthetic keys, including wrong-role CA, extra CA, and mixed-generation negative cases. Enforce the same validation on the actual startup path: a provisioning-time check alone cannot prevent Compose or a proxy from starting with substituted paths. Verify container UID/mount access using synthetic secrets before touching real ones; do not conflate fixture success with trusted browser deployment or permission to use third-party SDKs.

### Exporting a private PKI's public CA

- Bind a CA export to its intended role: verify that the intended service leaf chains to it and has the expected SAN and usage, then compare the CA's SHA-256 DER fingerprint with an independently saved original **before** confirmation. A self-signed CA or a fingerprint copied from the candidate itself does not identify the intended issuer.
- Export only the validated public certificate bytes, not the key or containing directory; reject extra PEM content and substitution during confirmation. Test wrong-role CAs, a replaced whole PKI, missing/wrong pins and path substitution. Explain residual path-race risk unless access uses protected handles, and verify the certificate actually served separately before installing trust.

### Secure Random Number Generation

```python
# BEFORE - Insecure for security-sensitive operations
import random

session_token = random.randint(100000, 999999)
api_key = ''.join(random.choices('abcdef0123456789', k=32))

# AFTER - Use secrets module for cryptographic randomness
import secrets

session_token = secrets.randbelow(900000) + 100000
api_key = secrets.token_hex(16)  # 32 hex characters
secure_password = secrets.token_urlsafe(32)  # URL-safe token
```

### Secure Cryptography

```python
# BEFORE - Weak hash functions
import hashlib

password_hash = hashlib.md5(password.encode()).hexdigest()  # Weak!
checksum = hashlib.sha1(data).hexdigest()  # Weak for security!

# AFTER - Use strong hash functions
import hashlib

# For passwords - use bcrypt or argon2
from argon2 import PasswordHasher
ph = PasswordHasher()
password_hash = ph.hash(password)
ph.verify(password_hash, password)  # Verify

# For data integrity - use SHA256 or better
checksum = hashlib.sha256(data).hexdigest()
secure_hash = hashlib.blake2b(data).hexdigest()
```

### Shell Command Injection Prevention

```python
# BEFORE - Shell injection vulnerability
import os
import subprocess

filename = user_input
os.system(f"cat {filename}")  # Dangerous!
subprocess.call(f"ls {directory}", shell=True)  # Dangerous!

# AFTER - Use subprocess with list arguments (no shell)
import subprocess
from pathlib import Path

# Validate input first
filename = user_input
if not Path(filename).exists():
    raise ValueError("File not found")

# Use list form, no shell=True
subprocess.run(["cat", filename], check=True)
subprocess.run(["ls", directory], check=True)

# Even better - use Python libraries instead of shell commands
with open(filename) as f:
    content = f.read()
```

## Automation

Use the repository's approved CI or pre-commit configuration for secret detection. Do not edit
`.git/hooks` directly: hooks are local, untracked, and can be bypassed.

## Verification Checklist

- [ ] `ruff check . --select S` reports no security issues
- [ ] `bandit -r . -ll` reports no medium/high severity issues
- [ ] No hardcoded secrets in codebase (grep for password, secret, api_key, token)
- [ ] Secrets loaded from environment variables or .env file
- [ ] .env file is in .gitignore
- [ ] All SQL queries use parametrized queries
- [ ] All tests pass after security fixes

## Examples

**Example: Security audit workflow**
```
1. Scan: ruff check . --select S; bandit -r . -ll
2. Found: SQL injection (S608), hardcoded secret (S105)
3. Fix SQL: Use parametrized query with %s placeholders
4. Fix secret: Move to .env, use os.environ["API_KEY"]
5. Verify: Scans clean, tests pass
```

## Related Skills

- **Prerequisites**: py-quality-setup (configure ruff for security checks)
- **Enforcement**: py-git-hooks (add security scanning to pre-commit)
- **See also**: py-code-health (cleanup after security fixes)
