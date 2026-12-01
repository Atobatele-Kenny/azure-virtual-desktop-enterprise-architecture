from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
REQUIRED = [
    "README.md", "SECURITY.md", "LICENSE", "terraform/environments/dev/main.tf",
    "terraform/environments/dev/versions.tf", "terraform/environments/dev/terraform.tfvars.example",
    "terraform/modules/network/main.tf", "terraform/modules/avd-control-plane/main.tf",
    "architecture/decisions/0001-reference-scope.md", "docs/identity-and-access.md",
]

def test_required_files_exist():
    assert all((ROOT / path).is_file() for path in REQUIRED)

def test_readme_disclaims_validation():
    content = (ROOT / "README.md").read_text()
    assert "not yet deployment-validated" in content
    assert "No Azure resources have been deployed" in content

def test_default_hosts_disabled():
    content = (ROOT / "terraform/environments/dev/variables.tf").read_text()
    import re
    assert re.search(
        r'variable "enable_session_hosts"\s*\{\s*type\s*=\s*bool\s+default\s*=\s*false\s*\}',
        content,
    )
