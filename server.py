#!/usr/bin/env python3
"""
CitizenAssist AI - Local Development Server
Serves the application on http://localhost:8080
Works with Python 3.x — no external dependencies needed
"""

import http.server
import socketserver
import os
import sys
import webbrowser
import threading

PORT = 8080
DIRECTORY = os.path.dirname(os.path.abspath(__file__))

class Handler(http.server.SimpleHTTPRequestHandler):
    def __init__(self, *args, **kwargs):
        super().__init__(*args, directory=DIRECTORY, **kwargs)

    def log_message(self, format, *args):
        # Only show requests, suppress noisy logs
        if args[1] == '200' or args[1] == '304':
            pass  # Silent for normal requests
        else:
            print(f"  [{args[1]}] {args[0]}")

    def end_headers(self):
        # Add headers for security and caching
        self.send_header('Cache-Control', 'no-cache, no-store, must-revalidate')
        self.send_header('X-Content-Type-Options', 'nosniff')
        super().end_headers()

def open_browser():
    """Open browser after a short delay."""
    import time
    time.sleep(1.2)
    try:
        webbrowser.open(f'http://localhost:{PORT}')
    except Exception:
        pass

def main():
    os.chdir(DIRECTORY)

    print()
    print("  ============================================================")
    print("  CitizenAssist AI — Local Server")
    print("  ============================================================")
    print(f"  URL:     http://localhost:{PORT}")
    print(f"  Serving: {DIRECTORY}")
    print("  Press Ctrl+C to stop")
    print("  ============================================================")
    print()

    # Open browser in background thread
    threading.Thread(target=open_browser, daemon=True).start()

    try:
        socketserver.TCPServer.allow_reuse_address = True
        with socketserver.TCPServer(("", PORT), Handler) as httpd:
            print(f"  [RUNNING] Server started on http://localhost:{PORT}")
            print(f"  Open this URL in your browser: http://localhost:{PORT}")
            print()
            httpd.serve_forever()
    except KeyboardInterrupt:
        print("\n  [STOPPED] Server stopped. Goodbye!")
    except OSError as e:
        if "10048" in str(e) or "Address already in use" in str(e):
            print(f"\n  [INFO] Port {PORT} is already in use.")
            print(f"  The app may already be running!")
            print(f"  Just open your browser and go to: http://localhost:{PORT}")
            input("\n  Press Enter to exit...")
        else:
            print(f"\n  [ERROR] {e}")
        sys.exit(1)

if __name__ == '__main__':
    main()
