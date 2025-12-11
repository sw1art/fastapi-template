"""Validate environment variables."""

import sys
from pathlib import Path

REQUIRED_VARS = [
    "SECRET_KEY",
    "DATABASE_URL",
    "REDIS_URL",
    "JWT_SECRET_KEY",
]

OPTIONAL_VARS = [
    "SENTRY_DSN",
    "GOOGLE_CLIENT_ID",
    "GOOGLE_CLIENT_SECRET",
    "SMTP_PASSWORD",
]

def load_env_file(filepath: Path) -> dict[str, str]:
    """Load environment variables from .env file."""
    env_vars = {}
    
    if not filepath.exists():
        return env_vars
    
    with open(filepath, 'r') as f:
        for line in f:
            line = line.strip()
            if not line or line.startswith('#'):
                continue
            
            if '=' in line:
                key, value = line.split('=', 1)
                env_vars[key.strip()] = value.strip()
    
    return env_vars

def validate_env():
    """Validate environment variables."""
    
    # Check which .env file to use
    env_files = [
        Path(".env.development"),
        Path(".env.testing"),
        Path(".env.production"),
        Path(".env")
    ]
    
    env_file = None
    for file in env_files:
        if file.exists():
            env_file = file
            break
    
    if not env_file:
        print("❌ No .env file found!")
        return False
    
    print(f"📁 Using {env_file}")
    
    env_vars = load_env_file(env_file)
    
    # Check required variables
    missing = []
    for var in REQUIRED_VARS:
        if var not in env_vars:
            missing.append(var)
    
    if missing:
        print("❌ Missing required environment variables:")
        for var in missing:
            print(f"   - {var}")
        return False
    
    # Check for default values
    warnings = []
    if env_vars.get("SECRET_KEY", "").startswith("change-me"):
        warnings.append("SECRET_KEY is using default value")
    
    if env_vars.get("JWT_SECRET_KEY", "").startswith("change-me"):
        warnings.append("JWT_SECRET_KEY is using default value")
    
    if warnings:
        print("⚠️  Warnings:")
        for warning in warnings:
            print(f"   - {warning}")
    
    print("✅ Environment variables are valid.")
    return True

if __name__ == "__main__":
    success = validate_env()
    sys.exit(0 if success else 1)