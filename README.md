# Mandeep Glass & Ply — POS & Stock Suite (v21 — GitHub + Windows EXE)

One unified repository package for **GitHub Pages (Android/iOS/Web PWA)** and **GitHub Actions (Auto-Compiled Windows `.exe` Installer)**.

## Included Features (v21)
- Mica category with customizable thickness (`1mm`, `0.8mm`, `0.7mm`, `0.65mm` + Add/Remove custom)
- Bulk Inventory Select All & Delete
- In-App Issued Bill Viewer (Preview Customer/Merchant/Both + Print + WhatsApp + PDF Download)
- GST Billing, Customer Database, Khata Book & Offline Backup

## 1. Enable GitHub Pages (Android / iPhone / Browser App)
1. Upload all files from this ZIP to your GitHub repository root.
2. Go to **Settings → Pages → Branch**, choose `main` and `/ (root)`, then click **Save**.
3. Open your GitHub Pages link on Chrome (Android/PC) or Safari (iPhone) to install.

## 2. Download Auto-Built Windows `.EXE` from GitHub Actions
1. Make sure `.github/workflows/build-windows-exe.yml`, `package.json`, `main.js`, `icon.ico`, and `index.html` are uploaded in your repo.
2. Open the **Actions** tab on GitHub → click **Build Windows EXE** (it runs automatically on push, or click **Run workflow**).
3. After ~2–3 minutes, open the completed run and download **`Mandeep-POS-v21-Windows-EXE`** from **Artifacts**.
4. Extract and run **`Mandeep Glass & Ply POS Setup 21.0.0.exe`** to install on your Windows PC.
