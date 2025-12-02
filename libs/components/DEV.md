# PassPlus Development Guide

This guide explains how to develop the components library and web interface locally with live updates, including the full passplus-lite system.

## Quick Start

### Full System Development (Recommended)

Start the complete passplus-lite system with live updates:

```bash
# From the project root
./dev.sh --full
```

This will:

- Start passplus-lite backend services (Docker)
- Start components library in watch mode
- Start web app dev server with hot reload
- Enable live updates for CSS, TypeScript, and HTML changes
- Web app available at `https://localhost:8080`

### Watch Components Only

Simply run the development script from the project root:

```bash
# From the project root
./dev.sh
```

This will:

- Start the components library in watch mode
- Automatically rebuild when you make changes
- Output build logs to `/tmp/components-watch.log`

### Watch Components + Web App

To also start the web app dev server:

```bash
# From the project root
# For OSS version (default)
./dev.sh --web

# For Bitwarden licensed version
./dev.sh --web --bit
```

This will:

- Start the components library in watch mode
- Start the web app dev server
- Both will watch for changes and rebuild automatically
- Web app will be available at `https://localhost:8080` (check logs for actual port)

### Backend + Web App

Start the backend and web app separately:

```bash
# From the project root
./dev.sh --backend --web
```

This is useful if you want to control when the backend starts.

## How It Works

### Architecture

The development setup uses a hybrid approach:

1. **Backend Services (Docker)**: PassPlus Lite backend runs in Docker containers, exposing API services on localhost ports
2. **Components Library (Watch Mode)**: TypeScript path mappings point directly to source files, enabling instant compilation
3. **Web App (Webpack Dev Server)**: Serves the frontend with hot module replacement (HMR) and proxies API calls to backend services

### Live Updates

When you modify components:

1. **Components Watch**: Detects changes, compiles the library, and catches TypeScript errors early
2. **Webpack Dev Server**: Uses TypeScript path mappings to compile components directly from source
3. **Hot Module Replacement**: Changes to CSS, TypeScript, and HTML trigger automatic browser updates without full page reload
4. **API Proxy**: Webpack dev server proxies `/api`, `/identity`, `/events`, etc. to the Docker backend services

### File Watching

- **CSS Changes**: Instant updates via HMR
- **TypeScript Changes**: Automatic recompilation and browser refresh
- **HTML Template Changes**: Automatic recompilation
- **Component Changes**: Full hot reload with state preservation when possible

**Note**: The components watch script is optional but recommended. It helps catch compilation errors early and ensures the library structure is valid. The web app can compile components directly from source even without the watch script running.

## File Structure

- **Components source**: `clients/libs/components/src/` - Modify components here
- **Web app source**: `clients/apps/web/src/` - Modify web app here
- **Backend config**: `self-host/passplus-lite/` - Docker compose and settings
- **Watch logs**: `/tmp/components-watch.log` - Check for component build errors
- **Web logs**: `/tmp/web-watch.log` - Check for web app errors
- **Backend logs**: `docker compose -f self-host/passplus-lite/docker-compose.dev.yml logs -f`

## Troubleshooting

### Components not updating in web app

1. Check that the watch process is running: `ps aux | grep "ng build"`
2. Check watch logs: `tail -f /tmp/components-watch.log`
3. Ensure TypeScript path mappings are correct in `tsconfig.base.json`
4. Try hard refresh in browser (Ctrl+Shift+R or Cmd+Shift+R)

### Web app not starting

1. Check web logs: `tail -f /tmp/web-watch.log`
2. Ensure you're in the correct directory
3. Make sure dependencies are installed: `npm install` in both components and web directories
4. Check if port 8080 is already in use

### Backend services not responding

1. Check if Docker is running: `docker info`
2. Check backend logs: `docker compose -f self-host/passplus-lite/docker-compose.dev.yml logs -f`
3. Verify services are up: `docker compose -f self-host/passplus-lite/docker-compose.dev.yml ps`
4. Check if ports 5001, 5005, etc. are accessible: `curl http://localhost:5001/health` (if health endpoint exists)

### Port conflicts

- **Port 8080**: Webpack dev server port. If in use, check logs for alternative port
- **Ports 5000-5006**: Backend API ports. If in use, modify `docker-compose.dev.yml`
- **Ports 8080/8443**: Nginx ports in container (not used in dev mode)

### CSS changes not reflecting

1. Ensure webpack dev server is running with HMR enabled
2. Check browser console for HMR errors
3. Try clearing browser cache
4. Verify the CSS file is being watched (check web-watch.log)

### API calls failing

1. Verify backend services are running: `docker compose -f self-host/passplus-lite/docker-compose.dev.yml ps`
2. Check `clients/apps/web/config/local.json` has correct proxy settings
3. Verify ENV variable is set: `export ENV=selfhosted` (or `development`)
4. Check browser network tab for proxy errors

## Stopping the Development Environment

Press `Ctrl+C` in the terminal where the script is running. This will gracefully shut down all processes.

## Alternative: Using npm scripts directly

You can also use npm scripts directly:

```bash
# Watch components only
npm run watch

# In another terminal, start web app
cd ../../apps/web
export ENV=selfhosted  # or development
npm run build:oss:watch  # or build:bit:dev:watch

# In another terminal, start backend
cd ../../../self-host/passplus-lite
docker compose -f docker-compose.dev.yml up -d
```

## Available npm Scripts

From `clients/libs/components/` (these call the root dev.sh script):

- `npm run dev` - Watch components only
- `npm run dev:web` - Watch components + web app
- `npm run dev:web:bit` - Watch components + Bitwarden licensed web app
- `npm run dev:full` - Start full system (backend + web + components)
- `npm run dev:backend` - Start backend + web app

**Note**: You can also run `./dev.sh` directly from the project root for the same functionality.

## Tips

- **Keep logs open**: Use separate terminals to monitor `components-watch.log` and `web-watch.log`
- **Browser DevTools**: Enable "Disable cache" in Network tab for development
- **First build**: The initial build may take longer; subsequent builds are incremental
- **CSS Hot Reload**: CSS changes update instantly without page refresh
- **TypeScript**: Changes are detected immediately and trigger recompilation
- **HTML Templates**: Changes may require a moment to propagate through Angular's compilation
- **Backend Logs**: Use `docker compose logs -f` to monitor backend services
- **API Testing**: Use browser DevTools Network tab to verify API proxy is working
- **Database**: SQLite database is stored in `self-host/passplus-lite/passplus-data/vault.db`
- **Environment Config**: Modify `clients/apps/web/config/local.json` to change proxy settings

## Development Workflow

1. **Navigate to project root**: `cd /path/to/PassPlus`
2. **Start the system**: `./dev.sh --full`
3. **Open browser**: Navigate to `https://localhost:8080` (accept self-signed certificate)
4. **Make changes**: Edit files in `clients/libs/components/src/` or `clients/apps/web/src/`
5. **See updates**: Changes appear automatically in the browser with hot reload
6. **Check logs**: Monitor logs for errors or warnings
7. **Stop**: Press Ctrl+C to gracefully shut down all services

## Script Location

The development script (`dev.sh`) is located at the **project root** (`/PassPlus/dev.sh`). This allows you to:

- Run it from anywhere in the project
- Access all project directories with correct relative paths
- Manage the entire development environment from one place
