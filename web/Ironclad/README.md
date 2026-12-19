# Ironclad CTF — Azure Blob Storage Misconfiguration

> A cloud-based CTF challenge built around a real-world Azure misconfiguration.  
> Category: **Cloud Security / Web**  
> Difficulty: **Medium**  
> Stack: **Python Flask + Azure Blob Storage + Terraform**

---

## Challenge Description

> Ironclad Construction Group recently migrated their internal file storage to Azure.
> Their website is live at the address below.
> Somewhere on that server is a file called `flag.txt`.
> It says **Restricted** — but is it really?
>
> **Your job: find the flag.**

No login credentials are provided. No exploits are needed. Just recon, enumeration, and the right tools.

---

## Learning Objectives

By completing this challenge you will learn:

**1. Cloud Misconfiguration Awareness**
Understand how a single wrong permission in Azure Blob Storage can expose sensitive files to the entire internet — no credentials needed.

**2. Azure Blob Storage Internals**
Learn how the Azure Blob REST API works, how containers and access levels are structured, and how public access actually functions under the hood.

**3. Cloud Recon Techniques**
Practice finding leaked infrastructure details hidden in HTML comments, JavaScript config objects, and HTTP response headers — all common real-world mistakes.

**4. Cloud Pentest Tooling**
Get hands-on experience with 5 real tools used in professional Azure penetration tests:

| Tool | Purpose |
|---|---|
| **BlobHunter** | Scans Azure storage accounts for publicly accessible containers |
| **Trufflehog** | Finds secrets and storage URLs leaked in web app source code |
| **Microburst** | PowerShell toolkit for enumerating Azure storage without credentials |
| **cloud_enum** | Multi-cloud OSINT — finds exposed resources across Azure, AWS, GCP |
| **CloudBrute** | Brute forces cloud storage account names from a company name alone |

**5. The Mindset Shift — Config vs Code**
Traditional CTFs exploit code bugs. Cloud CTFs exploit *configuration mistakes*. This challenge teaches you to think like a cloud pentester — where the attack surface is permissions, not programs.

---

## Setup Instructions

### Prerequisites
- Azure account with an active subscription
- Terraform installed on your machine
- Azure CLI installed and authenticated
- Python 3.10+ and pip
- Docker (optional but recommended)

### Step 1 — Authenticate Azure CLI
```bash
az login
az account set --subscription "<your-subscription-id>"
```

### Step 2 — Clone the repo
```bash
git clone https://github.com/yourname/ironclad-ctf
cd ironclad-ctf
```

### Step 3 — Deploy infrastructure with Terraform
```bash
cd terraform/
terraform init
terraform apply
```
This will create:
- Azure Storage Account (`azurevaultctfstorage`)
- Public blob container (`vault-files`)
- `flag.txt` uploaded to the container
- Azure Container Instance running the Flask app

### Step 4 — Note the app URL
After `terraform apply` completes, the public IP of the Flask app will be printed:
```
Outputs:
  app_url = "http://xx.xx.xx.xx:5000"
```

### Step 5 — Give players the URL
Hand players the app URL and nothing else. That is the only input they need.

### Step 6 — Tear down after the CTF
```bash
terraform destroy
```
Removes all Azure resources. No surprise bills.

---

### Running locally (without Azure)
```bash
pip install flask
python app.py
# visit http://localhost:5000
```
Note: the blob URL won't work locally until Terraform provisions the real Azure storage account.

---

## File Structure

```
ironclad-ctf/
├── app.py                  # Flask web app
├── templates/
│   └── index.html          # Company homepage (contains the leaks)
├── terraform/
│   └── main.tf             # Azure infrastructure as code
├── Dockerfile              # Container setup
├── docker-compose.yml      # Easy local deployment
└── README.md
```

---

## Flag Format

```
CTF{...}
```

Change the flag value in `terraform/main.tf` before deploying publicly.

---

*Built for educational purposes. All infrastructure should be torn down after use.*
