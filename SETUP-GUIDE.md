# Setup Guide for The French Group Website

## 📁 Getting the Code

1. **Download from GitHub**:
   - Go to the GitHub repository 
   - Click the green **"Code"** button
   - Select **"Download ZIP"**
   - Extract the ZIP file to your computer

2. **Or clone with Git** (if you have Git installed):
   ```bash
   git clone https://github.com/jttech615/tfg.git
   cd tfg
   ```

## 💻 Running the Website Locally

### For Windows Users

1. **Check if Python is installed**:
   - Press `Windows + R`, type `cmd`, press Enter
   - Type: `python --version` or `python3 --version`
   - If Python is installed, you'll see a version number

2. **If Python is NOT installed**:
   - Download Python from https://python.org/downloads
   - During installation, check "Add Python to PATH"
   - Restart your computer after installation

3. **Run the website**:
   - Open Command Prompt or PowerShell
   - Navigate to the website folder:
     ```cmd
     cd C:\path\to\your\tfg-folder
     ```
   - Start the server:
     ```cmd
     python -m http.server 8080
     ```
     (Try `python3` if `python` doesn't work)
   - Open your browser and go to: http://localhost:8080

### For Mac Users

1. **Python is usually pre-installed**. Open Terminal and run:
   ```bash
   cd /path/to/your/tfg-folder
   python3 -m http.server 8080
   ```

2. **Open your browser** and go to: http://localhost:8080

### For Linux Users

1. **Python is usually pre-installed**. Open Terminal and run:
   ```bash
   cd /path/to/your/tfg-folder
   python3 -m http.server 8080
   ```

2. **Open your browser** and go to: http://localhost:8080

## 🔧 Alternative Methods

### Using VS Code (Visual Studio Code)
1. Install VS Code from https://code.visualstudio.com
2. Install the "Live Server" extension
3. Open the tfg folder in VS Code
4. Right-click on `index.html`
5. Select "Open with Live Server"

### Using Node.js
If you have Node.js installed:
```bash
npx http-server -p 8080
```

### Using PHP
If you have PHP installed:
```bash
php -S localhost:8080
```

## 🎯 What You Should See

When you open http://localhost:8080 in your browser, you should see:
- A modern dark-themed website
- "The French Group" header with navigation
- Hero section with "Modern IT Solutions" heading
- Sections for Services, Approach, Technologies, and Contact

## 🛠️ Making Changes

1. **Edit Content**: Open `index.html` in any text editor
2. **Change Colors**: Edit the CSS variables at the top of `css/style.css`
3. **Update Contact Info**: Find the contact section in `index.html`

The website will automatically reload when you refresh your browser after making changes.

## 🆘 Troubleshooting

**Problem**: "Command not found" or "Python not recognized"
**Solution**: Python is not installed or not in your PATH. Download and install Python from python.org

**Problem**: "Port already in use"
**Solution**: Use a different port number:
```bash
python3 -m http.server 8081
```
Then go to http://localhost:8081

**Problem**: Website looks broken or unstyled
**Solution**: Make sure you're accessing http://localhost:8080 and not opening the HTML file directly in your browser

## 📞 Need Help?

Contact your developer or The French Group IT team for assistance.