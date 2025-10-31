# WWW Directory (Custom Web Resources)

This directory contains custom web resources for Home Assistant dashboards.

## Purpose

The `/www/` folder is served by Home Assistant at the URL:
```
http://your-ha-instance:8123/local/
```

Use this for:
- Custom JavaScript cards
- Custom images and icons
- CSS stylesheets
- Static web assets

## Example: Custom Voice Command Popup

To add a custom voice command popup card:

1. Create `voice-command-popup.js` in this directory
2. Reference it in your dashboard:
   ```yaml
   resources:
     - url: /local/voice-command-popup.js
       type: module
   ```

## File Organization

Recommended structure:
```
www/
├── images/          # Custom images and icons
├── js/             # JavaScript files
├── css/            # Stylesheets
└── audio/          # Audio files (notifications, TTS)
```

## Usage in Dashboards

### Images
```yaml
type: picture-entity
image: /local/images/my-custom-image.png
entity: light.living_room
```

### Custom Cards
```yaml
resources:
  - url: /local/js/my-custom-card.js
    type: module
```

## Notes

- Files must be manually uploaded to your HA instance
- Path is relative to the `/www/` directory
- Use `/local/` prefix in URLs
- No restart required after adding files
- Refresh browser cache after updates (Ctrl+F5)

## Security

- Do not store sensitive data here
- This directory is accessible without authentication
- Use appropriate file permissions
