"""Check for ungenerated Alembic migrations."""

import sys
import subprocess

def check_migrations():
    """Check if there are ungenerated migrations."""
    
    # Run alembic check
    result = subprocess.run(
        ["alembic", "check"],
        capture_output=True,
        text=True
    )
    
    if result.returncode != 0:
        print("❌ There are ungenerated migrations!")
        print(result.stdout)
        print(result.stderr)
        return False
    
    print("✅ All migrations are up to date.")
    return True

if __name__ == "__main__":
    success = check_migrations()
    sys.exit(0 if success else 1)