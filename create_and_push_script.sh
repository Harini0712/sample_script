#!/bin/bash

# -------------------------------
# Configurable variables
# -------------------------------
REPO_NAME="sample_script"
GITHUB_URL="https://github.com/Harini0712/sample_script.git"
SCRIPT_NAME="about_me.sh"

# -------------------------------
# Step 1: Create project folder
# -------------------------------
mkdir -p ~/git/$REPO_NAME
cd ~/git/$REPO_NAME || exit

# -------------------------------
# Step 2: Create personalized script
# -------------------------------
cat <<EOL > $SCRIPT_NAME
#!/bin/bash

# My Personal Script
echo "Hello! My name is Harini M."
echo "I am a pre-final year Computer Science Engineering student at Dr. NGP Institute of Technology, Coimbatore."
echo "My CGPA is 8.3."
echo "I love coding, learning DevOps, and exploring new technologies."
echo "I also enjoy reading books and watching romantic comedies."
echo "This script is created and pushed by me to GitHub!"
EOL

# Make it executable
chmod +x $SCRIPT_NAME

# -------------------------------
# Step 3: Initialize Git
# -------------------------------
git init

# -------------------------------
# Step 4: Add remote GitHub repo
# -------------------------------
git remote add origin $GITHUB_URL

# -------------------------------
# Step 5: Add, commit, and push
# -------------------------------
git add .
git commit -m "Add personal about me script"
git branch -M main
git push -u origin main

echo "✅ Your personal script has been created and pushed to GitHub!"

