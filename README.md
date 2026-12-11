# Microsoft Edge Kiosk & Proxy Whitelist Lockdown

A lightweight, low-overhead endpoint lockdown toolkit for Windows workstations and examination/testing terminals. Instead of heavy third-party MDM agents, this toolkit enforces strict URL whitelisting and full-screen single-app kiosk execution using native Windows system-wide proxy policies and Chromium command-line flags.

## Architecture Overview
1. **System-Wide Null-Proxy Whitelisting (`enforce-proxy-whitelist.reg`):** Routes all outbound HTTP/HTTPS traffic to a dead loopback sink (`127.0.0.1:9`) while explicitly exempting approved internal portals and assessment domains via `ProxyOverride`.
2. **Edge Kiosk Launch Wrapper (`launch-kiosk.bat`):** Launches Microsoft Edge in Single-App Kiosk mode (`--kiosk`) with DevTools, printing, right-click context menus, and background extension overhead disabled to minimize RAM/CPU consumption on low-spec hardware.

## Files Included
- `policies/enforce-proxy-whitelist.reg` — Registry policy enforcing loopback proxy sink + domain whitelist.
- `policies/revert-proxy-whitelist.reg` — Clean rollback registry file to restore standard internet access.
- `launch-kiosk.bat` — Hardened Edge kiosk launcher script.

## Deployment Steps
1. Edit `policies/enforce-proxy-whitelist.reg` and update `ProxyOverride` with your allowed FQDNs or IP ranges (separated by semicolons).
2. Double-click `enforce-proxy-whitelist.reg` (or import via `reg import`) as an Administrator.
3. Update the `TARGET_URL` variable inside `launch-kiosk.bat`.
4. Place a shortcut to `launch-kiosk.bat` in `shell:startup` or replace the user shell via Group Policy for dedicated kiosk terminals.
