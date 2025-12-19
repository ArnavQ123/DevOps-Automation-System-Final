
# Project: Autonomous GitOps Optimization System
# Author: Arnav Khandelwal 
# Description: Automates Repository Setup, Commits, and CI/CD Injection


# Colors for Interface
GREEN='\033[0;32m'
CYAN='\033[0;36m'
RED='\033[0;31m'
NC='\033[0m' # No Color

# Helper Function: Header
function show_header() {
    clear
    echo -e "${CYAN}======================================================${NC}"
    echo -e "${CYAN}    AUTONOMOUS GITOPS AUTOMATION SYSTEM v1.0         ${NC}"
    echo -e "${CYAN}======================================================${NC}"
    echo -e "Active User: $(whoami)"
    echo -e "Current Dir: $(pwd)"
    echo -e "${CYAN}------------------------------------------------------${NC}"
}

# 1. Initialize & Connect to GitHub (Uses GitHub CLI) [cite: 18, 26]
function init_repo() {
    echo -e "${GREEN}[+] Initializing Local Repository...${NC}"
    git init -b main
    
    read -p "Enter new Repository Name for GitHub: " repo_name
    read -p "Is this private or public? (private/public): " visibility
    
    echo -e "${GREEN}[+] Creating Remote Repository using GitHub CLI...${NC}"
    # This automates repository creation remotely [cite: 26]
    gh repo create "$repo_name" --"$visibility" --source=. --remote=origin --push
    
    if [ $? -eq 0 ]; then
        echo -e "${GREEN}[SUCCESS] Repository linked to GitHub!${NC}"
    else
        echo -e "${RED}[ERROR] GitHub CLI authentication failed. Run 'gh auth login' first.${NC}"
    fi
    read -p "Press Enter to continue..."
}

# 2. Automated Commit & Push [cite: 17]
function auto_commit() {
    echo -e "${GREEN}[+] Scanning for changes...${NC}"
    git status -s
    
    echo -e "${GREEN}[+] Staging all files...${NC}"
    git add .
    
    # Auto-generating timestamped commit message 
    commit_msg="Auto-Commit: $(date '+%Y-%m-%d %H:%M:%S') - Update by Script"
    
    read -p "Use default message '$commit_msg'? (y/n): " confirm
    if [[ "$confirm" == "n" ]]; then
        read -p "Enter custom message: " commit_msg
    fi
    
    git commit -m "$commit_msg"
    
    echo -e "${GREEN}[+] Pushing to Origin Main...${NC}"
    git push -u origin main
    
    echo -e "${GREEN}[SUCCESS] Code synced with GitHub.${NC}"
    read -p "Press Enter to continue..."
}

# 3. Inject CI/CD Pipeline (Infrastructure as Code) [cite: 19, 27]
function inject_cicd() {
    echo -e "${GREEN}[+] Configuring GitHub Actions Workflow...${NC}"
    mkdir -p .github/workflows
    
    # Writing the workflow file programmatically
    cat <<EOF > .github/workflows/main.yml
name: DevOps Automation Pipeline

on:
  push:
    branches: [ "main" ]

jobs:
  build-and-test:
    runs-on: ubuntu-latest
    steps:
    - name: Checkout Code
      uses: actions/checkout@v3
      
    - name: Run System Diagnostics
      run: |
        echo "Running on server..."
        ls -la
        
    - name: Simulate Build
      run: echo "Build Successful. Project is valid."
EOF

    echo -e "${GREEN}[SUCCESS] CI/CD Pipeline (.github/workflows/main.yml) created!${NC}"
    echo -e "Run 'Auto Commit' to push this pipeline to GitHub."
    read -p "Press Enter to continue..."
}

# Main Interface Loop
while true; do
    show_header
    echo "1. Initialize & Link New Repo (Setup)"
    echo "2. Auto-Commit & Sync (Routine Task)"
    echo "3. Inject CI/CD Pipeline (Automation)"
    echo "4. View Git Status"
    echo "5. Exit"
    echo -e "${CYAN}------------------------------------------------------${NC}"
    read -p "Select an Option (1-5): " choice

    case $choice in
        1) init_repo ;;
        2) auto_commit ;;
        3) inject_cicd ;;
        4) git status; read -p "Press Enter..." ;;
        5) echo "Exiting..."; exit 0 ;;
        *) echo -e "${RED}Invalid Option${NC}"; sleep 1 ;;
    esac
done