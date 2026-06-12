# 🌾 Kisan Mitra - AI-Powered Smart Farming Assistant

<p align="center">
  <img src="public/assets/kisanmitra-logo-clean.png" alt="Kisan Mitra Logo" width="200"/>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/React-18.3.1-61DAFB?style=for-the-badge&logo=react&logoColor=white" />
  <img src="https://img.shields.io/badge/Python-3.8+-3776AB?style=for-the-badge&logo=python&logoColor=white" />
  <img src="https://img.shields.io/badge/Flask-3.1.2-000000?style=for-the-badge&logo=flask&logoColor=white" />
  <img src="https://img.shields.io/badge/TypeScript-5.8.3-3178C6?style=for-the-badge&logo=typescript&logoColor=white" />
  <img src="https://img.shields.io/badge/AI-HuggingFace%20%7C%20Gemini-FF9A00?style=for-the-badge&logo=ai&logoColor=white" />
</p>

<p align="center">
  <img src="https://img.shields.io/badge/License-MIT-green?style=for-the-badge" />
  <img src="https://img.shields.io/badge/PRs-Welcome-brightgreen?style=for-the-badge" />
  <img src="https://img.shields.io/badge/Maintained-Yes-success?style=for-the-badge" />
</p>

---

## 📖 About

**Kisan Mitra** (किसान मित्र - "Farmer's Friend") is a comprehensive, AI-powered mobile-first web application designed to revolutionize agriculture for Indian farmers. By combining cutting-edge artificial intelligence with practical farming tools, we empower farmers to:

- 🔬 Instantly diagnose plant diseases using image recognition
- 💬 Get expert farming advice from an intelligent AI assistant
- 🌦️ Access real-time weather forecasts and alerts
- 🛒 Buy and sell agricultural products in a dedicated marketplace
- 📚 Learn from comprehensive crop cultivation guides
- 🌱 Monitor soil health and get personalized fertilizer recommendations

Our mission is to make modern agricultural technology accessible, affordable, and beneficial for farmers across India, ultimately increasing crop yields and improving livelihoods.

---

## ✨ Key Features

### 🤖 AI-Powered Plant Disease Detection
- **Real-time diagnosis** using MobileNetV2 deep learning model
- **30+ disease categories** across multiple crops
- **95%+ accuracy** with confidence scores
- **Camera & gallery upload** support
- **Treatment recommendations** with organic alternatives
- **History tracking** of all diagnoses
- **Offline-first** with smart caching

**Supported Crops**: Tomato, Potato, Corn, Rice, Wheat, Cotton, Pepper, and more

### 💬 Intelligent Farming Assistant
- **AI-powered chat** using Google Gemini / OpenAI GPT
- **Context-aware advice** specific to Indian farming conditions
- **Multi-topic support**:
  - Crop cultivation and rotation strategies
  - Pest and disease management
  - Soil health and fertilizer guidance
  - Weather-based farming decisions
  - Market prices and selling strategies
  - Organic farming best practices
  - Seasonal planning and crop selection
- **Multi-language** responses (English, Hindi, and more)
- **Voice input/output** for hands-free interaction

### 🌦️ Weather Intelligence
- **Real-time weather data** from OpenWeatherMap
- **7-day forecasts** with hourly breakdown
- **Location-based alerts** for extreme weather
- **Farming recommendations** based on weather patterns
- **Historical data** for planning

### 🛒 Agricultural Marketplace
- **Buy & sell** farm produce directly
- **Product listings** with images and descriptions
- **Secure checkout** with multiple payment options
- **Order tracking** and history
- **Rating & review system**
- **Local shop finder** for seeds, fertilizers, and equipment

### 📱 Mobile-First Progressive Web App (PWA)
- **Works offline** with service workers
- **Install on home screen** like a native app
- **Push notifications** for important updates
- **Native features** via Capacitor:
  - Camera access
  - Geolocation
  - Haptic feedback
  - Status bar customization
- **Responsive design** for all screen sizes
- **Fast performance** with Vite build optimization

### 🌍 Localization & Accessibility
- **Multi-language support** (English, Hindi)
- **Right-to-left (RTL)** text support
- **WCAG 2.1** accessibility compliance
- **Screen reader** friendly
- **High contrast mode** for visibility
- **Keyboard navigation** support

---

## 🚀 Technology Stack

### Frontend

| Technology | Version | Purpose |
|------------|---------|---------|
| **React** | 18.3.1 | UI framework with hooks and concurrent features |
| **TypeScript** | 5.8.3 | Type-safe development |
| **Vite** | 5.4.19 | Lightning-fast build tool and dev server |
| **Tailwind CSS** | 3.4.17 | Utility-first styling framework |
| **shadcn/ui** | Latest | Beautiful, accessible component library |
| **React Router** | 6.30.1 | Client-side routing |
| **TanStack Query** | 5.83.0 | Server state management |
| **i18next** | 25.5.2 | Internationalization framework |
| **Capacitor** | 7.4.3 | Native mobile features |

### Backend

| Technology | Version | Purpose |
|------------|---------|---------|
| **Python** | 3.8+ | Backend language |
| **Flask** | 3.1.2 | Lightweight web framework |
| **HuggingFace Transformers** | 4.36.2 | AI model inference |
| **Google Gemini AI** | Latest | Intelligent chatbot & fallback diagnosis |
| **Supabase** | 2.8.1 | Authentication & PostgreSQL database |
| **SQLAlchemy** | 2.0.43 | Python ORM |
| **Flask-CORS** | 6.0.1 | Cross-origin resource sharing |
| **Pillow** | 11.3.0 | Image processing |

### AI & Machine Learning

| Model | Purpose | Accuracy |
|-------|---------|----------|
| **MobileNetV2** | Plant disease classification | 95%+ |
| **Gemini 2.5 Flash** | Farming advice & fallback diagnosis | Latest |
| **GPT-3.5 Turbo** | Alternative chatbot (optional) | Latest |

### Infrastructure

- **Database**: PostgreSQL via Supabase
- **Authentication**: Supabase Auth (Email, Phone, OAuth)
- **Storage**: Supabase Storage (images, files)
- **Weather API**: OpenWeatherMap
- **Deployment**: Vercel (Frontend), Railway/Render (Backend)

---

## 📦 Quick Start

### Prerequisites

Ensure you have the following installed:

- **Node.js** 16+ ([Download](https://nodejs.org/))
- **Python** 3.8+ ([Download](https://www.python.org/downloads/))
- **Git** ([Download](https://git-scm.com/downloads/))
- **npm** or **yarn** (comes with Node.js)

### Installation

1. **Clone the repository**:
```bash
git clone https://github.com/Dasarigalla-Raviteja/kisanmitra.git
cd kisanmitra
```

2. **Install frontend dependencies**:
```bash
npm install
```

3. **Install backend dependencies**:
```bash
pip install -r requirements.txt
```

4. **Set up environment variables**:

Copy `.env.example` to `.env` and fill in your API keys:

```bash
cp .env.example .env
```

Edit `.env`:
```env
# Supabase (https://supabase.com/dashboard)
SUPABASE_URL=your_supabase_url
SUPABASE_ANON_KEY=your_supabase_anon_key
DATABASE_URL=your_postgresql_connection_string

# AI Keys
GEMINI_API_KEY=your_gemini_key                    # https://makersuite.google.com/app/apikey
HF_TOKEN=your_huggingface_token                   # https://huggingface.co/settings/tokens

# Weather API
OPENWEATHERMAP_API_KEY=your_weather_key           # https://openweathermap.org/api
VITE_OPENWEATHERMAP_API_KEY=your_weather_key

# Optional
OPENAI_API_KEY=your_openai_key                    # https://platform.openai.com/api-keys
```

5. **Run the application**:

**Terminal 1** - Backend (Port 8000):
```bash
python backend/plant_diagnosis_api.py
```

**Terminal 2** - Frontend (Port 5000):
```bash
npm run dev
```

6. **Access the app**:
- **Frontend**: http://localhost:5000
- **Backend API**: http://localhost:8000
- **Health Check**: http://localhost:8000/api/health

---

## 📚 Documentation

Comprehensive guides are available in the `/docs` folder:

- **[Setup Guide](docs/SETUP.md)** - Detailed installation and configuration
- **[GitHub Upload Instructions](docs/GITHUB_UPLOAD_INSTRUCTIONS.md)** - Deploy to GitHub
- **[API Documentation](docs/API.md)** - Backend API reference *(coming soon)*
- **[Contributing Guidelines](CONTRIBUTING.md)** - How to contribute

---

## 🏗️ Project Structure

```
kisanmitra/
│
├── backend/                    # Python Flask API
│   ├── database/              # Database models & migrations
│   │   ├── models.py         # SQLAlchemy models
│   │   └── init_db.py        # Database initialization
│   ├── plant_diagnosis_api.py # Main server with AI diagnosis
│   ├── mitra_chat_api.py     # Chat assistant API
│   ├── auth_endpoints.py     # Authentication routes
│   ├── auth_utils.py         # Auth middleware
│   └── supabase_db.py        # Supabase integration
│
├── src/                       # React frontend source
│   ├── components/           # Reusable React components
│   │   ├── ui/              # shadcn/ui components
│   │   └── ...              # Custom components
│   ├── pages/               # Route pages
│   ├── hooks/               # Custom React hooks
│   ├── lib/                 # Utilities & services
│   ├── locales/             # i18n translations
│   └── assets/              # Images & static files
│
├── public/                    # Public static assets
│   └── assets/              # App logo & icons
│
├── tests/                     # Test suites
│   ├── test_diagnosis.py    # Diagnosis API tests
│   ├── test_auth.py         # Authentication tests
│   └── ...                  # Other test files
│
├── docs/                      # Documentation
│   ├── SETUP.md             # Setup instructions
│   └── GITHUB_UPLOAD_INSTRUCTIONS.md
│
├── .env.example              # Environment template
├── .gitignore               # Git ignore rules
├── capacitor.config.ts      # Mobile app config
├── package.json             # Node dependencies
├── requirements.txt         # Python dependencies
├── tailwind.config.ts       # Tailwind configuration
├── tsconfig.json            # TypeScript config
├── vite.config.ts           # Vite configuration
├── CONTRIBUTING.md          # Contribution guidelines
├── LICENSE                  # MIT License
└── README.md                # This file
```

---

## 🧪 Testing

Run the test suite:

```bash
# Backend tests
python -m pytest tests/

# Frontend tests (coming soon)
npm run test
```

---

## 🌐 Deployment

### Frontend (Vercel/Netlify)

1. Build the production bundle:
```bash
npm run build
```

2. Deploy `dist/` folder to Vercel or Netlify

3. Set environment variables in deployment platform

### Backend (Railway/Render)

1. Connect your GitHub repository
2. Set Python buildpack
3. Add environment variables
4. Deploy with auto-scaling

**Detailed deployment guides coming soon!**

---

## 🤝 Contributing

We welcome contributions from developers, designers, and domain experts!

### How to Contribute

1. **Fork** the repository
2. **Create** a feature branch (`git checkout -b feature/amazing-feature`)
3. **Commit** your changes (`git commit -m 'Add amazing feature'`)
4. **Push** to the branch (`git push origin feature/amazing-feature`)
5. **Open** a Pull Request

See [CONTRIBUTING.md](CONTRIBUTING.md) for detailed guidelines.

### Areas We Need Help

- 🌍 **Translations** - Add support for regional Indian languages
- 🎨 **UI/UX Design** - Improve farmer-friendly interfaces
- 🤖 **AI Models** - Train models for more crop diseases
- 📝 **Documentation** - Write guides and tutorials
- 🧪 **Testing** - Write unit and integration tests
- 🐛 **Bug Reports** - Find and report issues

---

## 🗺️ Roadmap

### Version 2.0 (Q2 2025)
- [ ] Voice assistant with multilingual support
- [ ] Soil testing integration with IoT devices
- [ ] Weather-based automated crop recommendations
- [ ] Community forum for farmers
- [ ] Marketplace seller verification

### Version 3.0 (Q4 2025)
- [ ] Drone integration for field monitoring
- [ ] Blockchain-based supply chain tracking
- [ ] Government scheme eligibility checker
- [ ] Loan and insurance assistance
- [ ] AR-based farming tutorials

---

## 📸 Screenshots

Screenshots can be added to [`docs/screenshots/`](docs/screenshots/). Suggested captures:

- Landing page and home dashboard
- Plant disease diagnosis flow
- AI chat assistant
- Weather, marketplace, and profile screens

---

## 📊 Performance Goals

- Fast Vite-powered frontend with mobile-first layout
- AI diagnosis tuned for quick responses
- Offline-friendly PWA architecture

---

## 🔒 Security

- ✅ **Environment variables** never committed to Git
- ✅ **API keys** securely stored and rotated
- ✅ **SQL injection** protection with parameterized queries
- ✅ **XSS protection** with React's automatic escaping
- ✅ **HTTPS** enforced in production
- ✅ **CORS** properly configured
- ✅ **Authentication** via Supabase with JWT tokens
- ✅ **Rate limiting** on API endpoints

See [SECURITY.md](SECURITY.md) for reporting vulnerabilities.

---

## 📜 License

This project is licensed under the **MIT License** - see the [LICENSE](LICENSE) file for details.

```
MIT License

Copyright (c) 2025 Kisan Mitra Team

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction...
```

---

## 👥 Team

**Maintainer**: [Dasarigalla-Raviteja](https://github.com/Dasarigalla-Raviteja)

**Contributors**: See [CONTRIBUTORS.md](CONTRIBUTORS.md) for the full list.

---

## 🙏 Acknowledgments

We extend our gratitude to:

- **PlantVillage** - For the comprehensive plant disease dataset
- **HuggingFace** - For model hosting and transformer library
- **Google** - For Gemini AI API access
- **Supabase** - For backend infrastructure
- **OpenWeatherMap** - For weather data
- **shadcn/ui** - For beautiful, accessible components
- **Indian Farmers** - For inspiring and testing this project
- **Open Source Community** - For continuous support

---

## 📞 Support & Contact

- **Email**: support@kisanmitra.com
- **Website**: https://kisanmitra.com *(coming soon)*
- **Twitter**: [@KisanMitra](https://twitter.com/kisanmitra) *(coming soon)*
- **Discord**: [Join our community](https://discord.gg/kisanmitra) *(coming soon)*

### Get Help

- 📖 [Documentation](docs/)
- 💬 [GitHub Discussions](https://github.com/Dasarigalla-Raviteja/kisanmitra/discussions)
- 🐛 [Report a Bug](https://github.com/Dasarigalla-Raviteja/kisanmitra/issues/new?template=bug_report.md)
- ✨ [Request a Feature](https://github.com/Dasarigalla-Raviteja/kisanmitra/issues/new?template=feature_request.md)

---

## ⭐ Star History

If you find this project useful, please consider giving it a **star** ⭐!

<p align="center">
  <a href="https://github.com/Dasarigalla-Raviteja/kisanmitra/stargazers">
    <img src="https://img.shields.io/github/stars/Dasarigalla-Raviteja/kisanmitra?style=social" alt="GitHub stars"/>
  </a>
</p>

---

## 📈 Project Stats

![GitHub repo size](https://img.shields.io/github/repo-size/Dasarigalla-Raviteja/kisanmitra)
![GitHub language count](https://img.shields.io/github/languages/count/Dasarigalla-Raviteja/kisanmitra)
![GitHub top language](https://img.shields.io/github/languages/top/Dasarigalla-Raviteja/kisanmitra)
![GitHub last commit](https://img.shields.io/github/last-commit/Dasarigalla-Raviteja/kisanmitra)
![GitHub issues](https://img.shields.io/github/issues/Dasarigalla-Raviteja/kisanmitra)
![GitHub pull requests](https://img.shields.io/github/issues-pr/Dasarigalla-Raviteja/kisanmitra)

---

<p align="center">
  <b>Made with 💚 for Farmers across India</b>
</p>

<p align="center">
  <sub>Empowering agriculture through technology, one farm at a time.</sub>
</p>

---
