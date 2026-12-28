# RailOne Demo UI (Flutter)

Termux থেকে GitHub-এ আপলোড ও APK বিল্ড করার নির্দেশনা:

1. জিপ আনজিপ করে ফোল্ডারে ঢোকো:
```bash
unzip railone-demo-ui.zip -d railone-demo-ui
cd railone-demo-ui
```

2. Git ইনিশিয়ালাইজ করে GitHub-এ পুশ করো:
```bash
git init
git add .
git commit -m "Initial commit v1.0.0"
git branch -M main
git remote add origin https://github.com/sudip9933das/railone-demo-ui.git
git tag v1.0.0
git push -u origin main --tags
```

GitHub Actions অটোমেটিক APK বিল্ড করে **Releases**-এ আপলোড করে দেবে।
