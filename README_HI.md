# Kanha Music - Android APK banana (mobile se)

Yeh Flutter starter project hai. Isme vertical swipe music feed, demo streaming tracks, play/pause aur like button hai. Demo tracks internet se chalte hain. Yeh final production app nahi hai; Firebase login, admin upload aur offline downloads abhi include nahi hain.

## Mobile se APK banane ka asaan tareeka (GitHub Actions)

1. ZIP ko extract karne ke liye phone par Files app / ZIP extractor use karein.
2. GitHub par account banayein ya sign in karein: https://github.com
3. Browser mein GitHub par **New repository** banayein, naam `kanha-music` rakhein.
4. Repository mein **Add file -> Upload files** se extracted project ke andar ki saari files/folders upload karein. `.github` folder bhi upload hona chahiye.
5. Commit changes karein.
6. Repository ke **Actions** tab mein `Build Kanha Music APK` workflow open karein.
7. Workflow complete hone par run ke neeche **Artifacts** mein `kanha-music-apk` milega. Usse download karke ZIP extract karein; `app-release.apk` milega.
8. APK phone mein open karke install karein. Android agar pooche to browser/files app ke liye install permission allow karein.

## Important
- APK sirf GitHub Actions successful hone ke baad milega.
- Demo audio/image URLs internet maangte hain. In sample tracks ko apne licensed/original music se replace karein.
- Public release se pehle app ID, privacy policy, content rights, crash testing aur background playback configuration complete karein.
