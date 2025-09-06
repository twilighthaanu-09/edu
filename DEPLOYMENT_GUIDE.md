# 🚀 EduNext AI Learning Platform - Complete Deployment Guide

## 📋 **Current Status**
✅ **Backend API**: Running on `http://localhost:8000`  
✅ **Frontend Web App**: Running on `http://localhost:3000`  
✅ **All Features**: Login, Course Selection, Coding Console, Lessons

---

## 🏃‍♂️ **Quick Start (Development)**

### **1. Start Backend**
```bash
cd backend
python3 -m uvicorn app.main_simple:app --host 0.0.0.0 --port 8000
```

### **2. Start Frontend**
```bash
cd frontend/flutter_edunext
flutter run -d chrome --web-port 3000
```

### **3. Access Application**
- **Web App**: http://localhost:3000
- **API Health**: http://localhost:8000/health

---

## 📱 **Mobile Deployment**

### **Android APK**
```bash
cd frontend/flutter_edunext

# Build APK
flutter build apk --release

# Install on device
flutter install
```

### **iOS App**
```bash
cd frontend/flutter_edunext

# Build iOS app
flutter build ios --release

# Open in Xcode
open ios/Runner.xcworkspace
```

---

## 🌐 **Web Deployment**

### **Build for Web**
```bash
cd frontend/flutter_edunext

# Build web version
flutter build web --release

# Deploy to any web server
# Files will be in build/web/
```

### **Deploy to GitHub Pages**
```bash
# Build web version
flutter build web --release

# Copy build/web/* to your GitHub Pages repository
# Enable GitHub Pages in repository settings
```

### **Deploy to Netlify**
```bash
# Build web version
flutter build web --release

# Deploy build/web/ folder to Netlify
# Or connect your GitHub repository
```

---

## ☁️ **Cloud Deployment**

### **Backend Deployment**

#### **1. Heroku**
```bash
# Install Heroku CLI
brew install heroku/brew/heroku

# Login to Heroku
heroku login

# Create app
heroku create edunext-backend

# Set environment variables
heroku config:set GEMINI_API_KEY=your_key_here
heroku config:set DEV_MODE=true

# Deploy
git add .
git commit -m "Deploy to Heroku"
git push heroku main
```

#### **2. Railway**
```bash
# Install Railway CLI
npm install -g @railway/cli

# Login
railway login

# Deploy
railway up
```

#### **3. Google Cloud Run**
```bash
# Build Docker image
cd backend
docker build -t gcr.io/PROJECT_ID/edunext-backend .

# Push to Google Container Registry
docker push gcr.io/PROJECT_ID/edunext-backend

# Deploy to Cloud Run
gcloud run deploy edunext-backend \
  --image gcr.io/PROJECT_ID/edunext-backend \
  --platform managed \
  --region us-central1 \
  --allow-unauthenticated
```

#### **4. AWS EC2**
```bash
# Connect to EC2 instance
ssh -i your-key.pem ubuntu@your-ec2-ip

# Install dependencies
sudo apt update
sudo apt install python3 python3-pip nginx

# Clone repository
git clone https://github.com/your-username/edunext.git
cd edunext/backend

# Install Python dependencies
pip3 install -r requirements.txt

# Run with PM2 (process manager)
npm install -g pm2
pm2 start "python3 -m uvicorn app.main_simple:app --host 0.0.0.0 --port 8000" --name edunext-backend
pm2 save
pm2 startup
```

### **Frontend Deployment**

#### **1. Vercel**
```bash
# Install Vercel CLI
npm install -g vercel

# Build Flutter web
cd frontend/flutter_edunext
flutter build web --release

# Deploy
vercel --prod
```

#### **2. Netlify**
```bash
# Build Flutter web
cd frontend/flutter_edunext
flutter build web --release

# Deploy build/web/ folder to Netlify
# Or connect GitHub repository
```

#### **3. Firebase Hosting**
```bash
# Install Firebase CLI
npm install -g firebase-tools

# Login to Firebase
firebase login

# Initialize Firebase
firebase init hosting

# Build Flutter web
flutter build web --release

# Deploy
firebase deploy
```

---

## 🐳 **Docker Deployment**

### **1. Backend Docker**
```bash
cd backend

# Build image
docker build -t edunext-backend .

# Run container
docker run -p 8000:8000 edunext-backend
```

### **2. Full Stack with Docker Compose**
```bash
# Start all services
docker-compose up --build

# Run in background
docker-compose up -d --build
```

---

## 🔧 **Environment Configuration**

### **Backend Environment Variables**
Create `.env` file in `backend/` directory:
```env
GEMINI_API_KEY=your_gemini_api_key_here
GEMINI_MODEL=gemini-1.5-flash
DEV_MODE=true
REDIS_URL=redis://localhost:6379/0
POSTGRES_URL=postgresql://user:password@localhost:5432/edunext
CACHE_LESSON_TTL=2592000
CACHE_QUIZ_TTL=86400
CACHE_TUTOR_TTL=3600
DAILY_FREE_QUOTA=10
```

### **Frontend Configuration**
Update `lib/config/app_config.dart`:
```dart
class AppConfig {
  static const String apiBaseUrl = 'https://your-backend-url.com';
  static const String appName = 'EduNext AI Learning Hub';
}
```

---

## 📊 **Production Checklist**

### **Backend**
- [ ] Set `DEV_MODE=false` in production
- [ ] Configure real Redis database
- [ ] Set up PostgreSQL database
- [ ] Add proper error handling
- [ ] Implement rate limiting
- [ ] Add authentication middleware
- [ ] Set up monitoring (e.g., Sentry)
- [ ] Configure CORS properly
- [ ] Add API documentation

### **Frontend**
- [ ] Update API endpoints to production URLs
- [ ] Add error boundaries
- [ ] Implement proper loading states
- [ ] Add analytics (e.g., Google Analytics)
- [ ] Optimize images and assets
- [ ] Add PWA support
- [ ] Configure app icons and splash screens
- [ ] Test on different devices and browsers

---

## 🚀 **Quick Deploy Commands**

### **Local Development**
```bash
# Terminal 1 - Backend
cd backend && python3 -m uvicorn app.main_simple:app --host 0.0.0.0 --port 8000

# Terminal 2 - Frontend
cd frontend/flutter_edunext && flutter run -d chrome --web-port 3000
```

### **Production Build**
```bash
# Backend
cd backend && python3 -m uvicorn app.main_simple:app --host 0.0.0.0 --port 8000

# Frontend Web
cd frontend/flutter_edunext && flutter build web --release

# Frontend Mobile
cd frontend/flutter_edunext && flutter build apk --release
```

---

## 📱 **Mobile App Store Deployment**

### **Google Play Store**
1. Build release APK: `flutter build apk --release`
2. Create Google Play Console account
3. Upload APK and fill store listing
4. Submit for review

### **Apple App Store**
1. Build iOS app: `flutter build ios --release`
2. Open in Xcode: `open ios/Runner.xcworkspace`
3. Archive and upload to App Store Connect
4. Submit for review

---

## 🔍 **Monitoring & Analytics**

### **Backend Monitoring**
- **Health Check**: `GET /health`
- **API Status**: Monitor response times
- **Error Tracking**: Implement logging

### **Frontend Analytics**
- **User Engagement**: Track page views
- **Feature Usage**: Monitor course selections
- **Performance**: Track load times

---

## 🆘 **Troubleshooting**

### **Common Issues**

1. **Port Already in Use**
   ```bash
   # Kill process on port 8000
   lsof -ti:8000 | xargs kill -9
   
   # Kill process on port 3000
   lsof -ti:3000 | xargs kill -9
   ```

2. **Flutter Web Not Working**
   ```bash
   # Add web support
   flutter create . --platforms web
   
   # Clean and rebuild
   flutter clean
   flutter pub get
   flutter run -d chrome
   ```

3. **Backend CORS Issues**
   - Check CORS middleware in `main_simple.py`
   - Ensure frontend URL is allowed

4. **Database Connection Issues**
   - Check database URL in environment variables
   - Ensure database is running

---

## 📞 **Support**

- **Documentation**: Check README.md files
- **Issues**: Create GitHub issues
- **Logs**: Check terminal output for errors

---

## 🎉 **Success!**

Your EduNext AI Learning Platform is now ready for deployment! 

**Features Available:**
- ✅ User Login/Registration
- ✅ Course Selection (NCERT, UPSC, AI/ML, Programming)
- ✅ Interactive Coding Console
- ✅ Rich Lesson Content
- ✅ Progress Tracking
- ✅ Responsive Design

**Access Your App:**
- **Development**: http://localhost:3000
- **Production**: Deploy using any of the methods above