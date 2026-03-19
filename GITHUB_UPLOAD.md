# How to Upload This Repository to GitHub

## 1. Set your git identity

```bash
git config user.name "Your Name"
git config user.email "you@email.com"
```

## 2. Stage and commit all files

```bash
git add -A && git commit -m "Add Samba server setup script for Raspberry Pi"
```

## 3. Create a new repository on GitHub

Go to https://github.com/new and create a repository (e.g. `samba-server-setup`). Do **not** initialize it with a README.

## 4. Add remote and push

```bash
git remote add origin https://github.com/YOUR_USERNAME/samba-server-setup.git
git push -u origin main
```

Replace `YOUR_USERNAME` with your GitHub username.

## 5. Update README.md URLs

Replace every occurrence of `YOUR_USERNAME` in `README.md` with your actual GitHub username so the download links work.
