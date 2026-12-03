
# CryptoPulse

CryptoPulse is a Flutter cryptocurrency market dashboard with a FastAPI backend. It includes market data, search, charts, and a local watchlist.

## Requirements

- Flutter SDK
- Android Studio with an Android emulator, or a physical Android device
- Python 3.10 or newer
- An internet connection for CoinGecko market data

Check the installations:

```powershell
flutter --version
python --version
```

## Installation

From the project root:

```powershell
flutter pub get
```

Create and install the backend dependencies:

```powershell
cd backend
python -m venv .venv
.\.venv\Scripts\Activate.ps1
pip install -r requirements.txt
```

If PowerShell blocks activation, run this once in PowerShell as an administrator:

```powershell
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
```

## Start the backend

Keep the backend running in its own terminal:

```powershell
cd "D:\Crypto App\crypto_app\backend"
.\.venv\Scripts\Activate.ps1
python main.py
```

The API runs on `http://0.0.0.0:8000`.

Verify it from the computer:

```powershell
Invoke-RestMethod http://127.0.0.1:8000/api/health
```

Expected response:

```json
{"status":"ok","service":"cryptopulse-api","demo_fallback":true}
```

## Run the Flutter app

For an Android emulator, use `10.0.2.2` to access the backend running on the computer:

```powershell
cd "D:\Crypto App\crypto_app"
flutter run --dart-define="API_BASE_URL=http://10.0.2.2:8000/api"
```

For a physical phone, find the computer's Wi-Fi IPv4 address with `ipconfig`, then use that address:

```powershell
flutter run --dart-define="API_BASE_URL=http://192.168.1.20:8000/api"
```

Replace `192.168.1.20` with the actual computer IP address. The phone and computer must be connected to the same Wi-Fi network, and Windows Firewall must allow inbound TCP traffic on port `8000`.

The app shows demo data if the backend cannot be reached.

## Build and install the release APK

Build the APK for a physical phone:

```powershell
flutter build apk --release --dart-define="API_BASE_URL=http://192.168.1.20:8000/api"
```

Replace the IP address with the computer's actual Wi-Fi address. The APK is generated at:

```text
build\app\outputs\flutter-apk\app-release.apk
```

Install it on a connected Android device:

```powershell
adb install -r build\app\outputs\flutter-apk\app-release.apk
```

The backend must remain running and reachable while using the installed APK.

## API endpoints

- `/api/health`
- `/api/coins`
- `/api/coins/{coin_id}`
- `/api/coins/{coin_id}/chart`
- `/api/market/global`
- `/api/search?q=bitcoin`
- `/api/watchlist?ids=bitcoin,ethereum`

The backend caches CoinGecko responses for 60 seconds and falls back to demo data during timeouts or rate limits. Set `CACHE_TTL_SECONDS` to change the cache duration.
=======
# Crypto_App
CryptoPulse is a Flutter-based cryptocurrency market tracking app featuring real-time market data, interactive price charts, coin details, search, filters, sorting, and personalized watchlists, powered by REST API integration and a backend service.

