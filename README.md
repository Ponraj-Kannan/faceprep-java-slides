# FACEPrep Java Training - Interactive Slides

An interactive Java training platform built with Slidev, featuring live code execution and hands-on exercises.

## 🚀 Features

- **Interactive Code Editor**: Run Java code directly in the slides
- **Multi-language Support**: 70+ programming languages supported
- **Memory Visualization**: Step-by-step code execution visualization
- **Multi-file Projects**: Create and manage multiple files
- **Responsive Design**: Works on desktop and mobile devices

## 📋 Prerequisites

- Node.js >= 22.0
- npm or yarn

## 🛠️ Installation

```bash
# Install dependencies
npm install
```

## 🏃 Development

```bash
# Run Session 01 - Introduction to Java
npm run dev:01

# Run Session 02 - Java Fundamentals
npm run dev:02

# Run Session 03 - Operators
npm run dev:03
```

## 🏗️ Build

```bash
# Build Session 01
npm run build:01

# Build Session 02
npm run build:02
```

## 🌐 Deployment

This project is configured for Vercel deployment:

1. Push to GitHub
2. Import project in Vercel
3. Add environment variables:
   - `VITE_EXECUTION_API_URL`
   - `VITE_EXECUTION_API_KEY`
4. Deploy!

## 📚 Project Structure

```
├── api/              # Vercel serverless functions
├── src/              # Main source files
│   ├── components/   # Vue components (JavaRunner, etc.)
│   ├── layouts/      # Custom Slidev layouts
│   └── *.md          # Slide deck files
├── slides/           # Modular slide components
├── scripts/          # Build and utility scripts
└── package.json
```

## 🔧 Environment Variables

Create a `.env.local` file:

```env
VITE_EXECUTION_API_URL=your_execution_api_url
VITE_EXECUTION_API_KEY=your_api_key
```

## 📖 Creating New Sessions

```bash
npm run new:deck -- session-name "Session Title" "Session 04" "Java Programming"
```

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

## 📄 License

This project is for educational purposes.
