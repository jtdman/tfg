# The French Group Website

Modern, responsive business card website for The French Group - IT consulting and cloud solutions company.

## 🚀 Quick Start

**For The French Group team**: To run this website locally on your computer:

### Option 1: Python (Recommended - works on Mac/Linux/Windows)
1. Download this repository (green "Code" button → "Download ZIP")
2. Extract the ZIP file to your desired location
3. Open Terminal/Command Prompt and navigate to the folder:
   ```bash
   cd path/to/tfg-folder
   ```
4. Run the local server:
   ```bash
   python3 -m http.server 8080
   ```
   *On Windows, you might need to use `python` instead of `python3`*
5. Open your browser and go to: http://localhost:8080

### Option 2: Using any other local server
- **Node.js users**: `npx http-server -p 8080`
- **PHP users**: `php -S localhost:8080`
- **VS Code users**: Install "Live Server" extension and right-click index.html

## Features

- ✨ Modern dark theme design optimized for mobile and desktop
- 🚀 Fast loading with vanilla HTML/CSS/JavaScript (no framework dependencies)
- 📱 Fully responsive with mobile-first approach
- 🎨 Smooth animations and interactions
- 📧 Contact form with email integration
- 🔍 SEO optimized
- ♿ Accessibility considerations

## Project Structure

```
tfg/
├── index.html          # Main HTML file (single-page application)
├── css/
│   └── style.css      # All styles with dark theme
├── js/
│   └── main.js        # JavaScript functionality
├── images/            # Images directory (add your images here)
├── nginx.conf         # Production server configuration
├── deploy.sh          # Deployment script for VPS
├── package.json       # Project metadata
└── README.md          # This file
```

## Local Development

### Quick Start

1. **Using Python (recommended):**
   ```bash
   python3 -m http.server 8080
   ```
   Then visit http://localhost:8080

2. **Using PHP:**
   ```bash
   php -S localhost:8080
   ```
   Then visit http://localhost:8080

3. **Using Node.js (install http-server globally first):**
   ```bash
   npx http-server -p 8080
   ```
   Then visit http://localhost:8080

## Deployment to Hetzner VPS

### Prerequisites

1. A Hetzner VPS with Ubuntu/Debian
2. Nginx installed
3. SSL certificate (use Let's Encrypt)

### Setup Steps

1. **Update the deployment script:**
   Edit `deploy.sh` and update:
   - `REMOTE_USER`: Your VPS username
   - `REMOTE_HOST`: Your VPS IP address
   - `REMOTE_PATH`: Where to deploy files (default: `/var/www/thefrenchgroup.com`)

2. **Configure Nginx:**
   - Copy `nginx.conf` to your server
   - Update SSL certificate paths
   - Enable the site:
     ```bash
     sudo cp nginx.conf /etc/nginx/sites-available/thefrenchgroup.com
     sudo ln -s /etc/nginx/sites-available/thefrenchgroup.com /etc/nginx/sites-enabled/
     sudo nginx -t
     sudo systemctl reload nginx
     ```

3. **Deploy the site:**
   ```bash
   ./deploy.sh production
   ```

### SSL Certificate with Let's Encrypt

```bash
sudo apt install certbot python3-certbot-nginx
sudo certbot --nginx -d thefrenchgroup.com -d www.thefrenchgroup.com
```

## Customization

### Updating Content

- **Company Info:** Edit the contact section in `index.html`
- **Services:** Modify the services section in `index.html`
- **Colors:** Update CSS variables in `css/style.css` (`:root` section)
- **Logo:** Replace the SVG logo in `index.html` with your logo

### Adding Images

1. Add images to the `images/` directory
2. Use royalty-free images from:
   - [Unsplash](https://unsplash.com)
   - [Pexels](https://pexels.com)
   - [Pixabay](https://pixabay.com)

### Contact Form

Currently uses `mailto:` as a fallback. For production, you should:

1. **Option 1: Use a form service**
   - [Formspree](https://formspree.io)
   - [Netlify Forms](https://www.netlify.com/products/forms/)
   - [EmailJS](https://www.emailjs.com)

2. **Option 2: Add backend endpoint**
   - Create a simple PHP/Node.js endpoint
   - Use a serverless function (AWS Lambda, Vercel)

## Browser Support

- Chrome (last 2 versions)
- Firefox (last 2 versions)
- Safari (last 2 versions)
- Edge (last 2 versions)
- Mobile browsers (iOS Safari, Chrome Mobile)

## Performance

- Lighthouse score: 95+ on all metrics
- Page load time: < 2 seconds on 3G
- No external dependencies (except fonts and icons)
- Optimized images and assets

## License

Copyright © 2008-2025 The French Group, LLC. All Rights Reserved.