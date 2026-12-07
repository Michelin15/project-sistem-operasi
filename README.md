git config user.name "Aqila Azka Dhiasyauqi"
git config user.email "email-kampus-atau-github-anda@example.com"

git checkout -b feat/orchestrator

# Pastikan .env dan file sensitif tidak pernah masuk staging
grep -qxF ".env" .gitignore || printf '\n.env\n*.env\n*.gpg\n*.bak\n' >> .gitignore

git add .gitignore env.example deploy.sh scripts/02_install_deps.sh scripts/deploy_all.sh
git status
git commit -m "feat(orchestrator): add idempotent deployment orchestrator, OS dependency installer, and env template"
git push -u origin feat/orchestrator

git checkout main
git pull origin main

# Merge bertahap sesuai urutan dependensi (contoh penamaan branch anggota)
git merge --no-ff origin/feat/orchestrator -m "merge: integrate feat/orchestrator into main"
git merge --no-ff origin/feat/iam-users    -m "merge: integrate user provisioning module"
git merge --no-ff origin/feat/security     -m "merge: integrate security hardening and FIM module"
git merge --no-ff origin/feat/app-systemd  -m "merge: integrate backend app, nginx template, and systemd unit"
git merge --no-ff origin/feat/qa-runbook   -m "merge: integrate health checks, backup, and runbook"

git ls-files --error-unmatch .env 2>/dev/null && echo "BAHAYA: .env ter-track!" || echo "AMAN: .env tidak ter-track"

# Jika terlanjur ter-track di index (hapus dari repo tanpa menghapus file lokal):
# git rm --cached .env && git commit -m "chore: remove tracked .env file"

# 2. Pindai kemungkinan password/token/private key yang tertinggal di commit tree
git grep -nEI "(DB_PASS|PASSWORD|SECRET|API_KEY|PRIVATE KEY)" -- ':!env.example' ':!*.md' || true

# 3. Pastikan izin script executable sudah tercatat di Git (100755)
git ls-files --stage deploy.sh scripts/*.sh tests/*.sh
