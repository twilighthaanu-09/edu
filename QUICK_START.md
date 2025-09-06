# 🚀 EduNext AI Learning Platform - Quick Start

## ⚡ **Instant Start**

```bash
# Make script executable (one time only)
chmod +x start_app.sh

# Start everything
./start_app.sh start

# Check status
./start_app.sh status

# Stop everything
./start_app.sh stop
```

## 🌐 **Access Your App**

- **Web App**: http://localhost:3000
- **API Health**: http://localhost:8000/health

## 📱 **Features Available**

✅ **Login System** - Username/Email registration  
✅ **Course Categories** - NCERT, UPSC, AI/ML, Programming, JEE/NEET, GATE  
✅ **Coding Console** - 8 programming languages with live execution  
✅ **Interactive Lessons** - Rich content with examples and practice  
✅ **Progress Tracking** - Dashboard with stats and achievements  

## 🎯 **How to Use**

1. **Login** - Enter username and email (or use Guest login)
2. **Select Category** - Choose your learning path
3. **Customize** - Pick class, subject, chapter, and difficulty
4. **Learn** - Access interactive content and examples
5. **Code** - Use the coding console for programming practice

## 🔧 **Manual Start (if script doesn't work)**

### Terminal 1 - Backend
```bash
cd backend
python3 -m uvicorn app.main_simple:app --host 0.0.0.0 --port 8000
```

### Terminal 2 - Frontend
```bash
cd frontend/flutter_edunext
flutter run -d chrome --web-port 3000
```

## 📱 **Mobile Deployment**

### Android
```bash
cd frontend/flutter_edunext
flutter build apk --release
```

### iOS
```bash
cd frontend/flutter_edunext
flutter build ios --release
open ios/Runner.xcworkspace
```

## ☁️ **Cloud Deployment**

### Heroku (Backend)
```bash
cd backend
heroku create your-app-name
git push heroku main
```

### Netlify (Frontend)
```bash
cd frontend/flutter_edunext
flutter build web --release
# Upload build/web/ folder to Netlify
```

## 🆘 **Troubleshooting**

### Port Already in Use
```bash
# Kill processes on ports 8000 and 3000
lsof -ti:8000 | xargs kill -9
lsof -ti:3000 | xargs kill -9
```

### Flutter Not Found
```bash
# Install Flutter
brew install --cask flutter
flutter doctor
```

### Python Not Found
```bash
# Install Python
brew install python3
```

## 📚 **Full Documentation**

See `DEPLOYMENT_GUIDE.md` for complete deployment instructions.

---

## 🎉 **You're Ready!**

Your EduNext AI Learning Platform is now running! 🚀

**Login with any username/email to start learning!**
