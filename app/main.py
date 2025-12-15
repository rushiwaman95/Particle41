import json
import time
import os
import sys
from http.server import BaseHTTPRequestHandler, HTTPServer

class RequestHandler(BaseHTTPRequestHandler):
    def do_GET(self):
        # Only handle root path
        if self.path == '/':
            self.send_response(200)
            self.send_header('Content-type', 'application/json')
            self.end_headers()

            # Determine IP: Check X-Forwarded-For first (for proxies/load balancers)
            # otherwise fall back to the direct client address
            if 'X-Forwarded-For' in self.headers:
                ip = self.headers['X-Forwarded-For'].split(',')[0].strip()
            else:
                ip = self.client_address[0]

            # Construct response
            response_data = {
                "timestamp": time.strftime("%Y-%m-%dT%H:%M:%SZ", time.gmtime()),
                "ip": ip
            }

            # Write JSON to output
            self.wfile.write(json.dumps(response_data).encode('utf-8'))
            
            # Log to stdout (Docker logs)
            print(f"Handled request from {ip} - 200 OK")
            
        else:
            self.send_response(404)
            self.end_headers()

def run(port=8080):
    server_address = ('', port)
    httpd = HTTPServer(server_address, RequestHandler)
    print(f"SimpleTimeService running on port {port} (Python)")
    try:
        httpd.serve_forever()
    except KeyboardInterrupt:
        pass
    httpd.server_close()

if __name__ == '__main__':
    # Flush stdout immediately for Docker logging
    sys.stdout.reconfigure(line_buffering=True)
    run()