# 🎤 Quick Start Guide

## Step 1: Verify Setup
```bash
verify-setup.bat
```
This checks:
- ✓ Java 17+ installed
- ✓ Maven installed
- ✓ Gemini API key set
- ✓ Project structure

## Step 2: Set API Key
Get your Gemini API key from: https://makersuite.google.com/app/apikey

```powershell
$env:GEMINI_API_KEY="your-api-key-here"
```

## Step 3: Start Backend
```bash
start.bat
```
This will:
1. Build the Maven project
2. Start Spring Boot server on port 8080
3. Serve frontend at http://localhost:8080

## Step 4: Open Application

### Option A: Integrated (Recommended)
```
http://localhost:8080/
```

### Option B: Test Page
```
http://localhost:8080/test.html
```

## Usage

1. **Click "Start Microphone"**
2. **Allow microphone permissions**
3. **Speak or play audio**
4. **Watch live transcription appear**

## Features

### Frontend
- 🎨 Circular frequency visualizer (12 bands, 60 FPS)
- 🎤 Real-time PCM16 audio conversion (16kHz)
- 📡 WebSocket streaming (~85ms chunks)
- 📝 Live transcription display
- 📊 Volume and frequency metrics

### Backend
- ⚡ WebFlux reactive architecture
- 🔌 WebSocket handler (binary PCM16)
- 🤖 Gemini 2.0 API integration
- 📈 Session management & metrics
- 🔄 Automatic retry logic

## Architecture

```
Microphone → Web Audio API → PCM16 Conversion
    ↓
WebSocket (ws://localhost:8080/ws/transcribe)
    ↓
Spring Boot Backend → Gemini API
    ↓
Transcription ← WebSocket ← Frontend Display
```

## Audio Pipeline

```
48kHz Float32 → Downsampling → 16kHz Float32
    ↓
PCM16 Encoding → 2 bytes per sample
    ↓
WebSocket Binary → Backend
    ↓
Base64 Encoding → Gemini API
```

## Troubleshooting

### Backend won't start
```powershell
# Check if port 8080 is in use
netstat -ano | findstr :8080

# Kill process if needed
taskkill /PID <PID> /F
```

### WebSocket connection fails
1. Verify backend is running
2. Check browser console for errors
3. Test connection at: http://localhost:8080/test.html

### No transcription
1. Verify API key: `echo $env:GEMINI_API_KEY`
2. Check backend logs for API errors
3. Ensure microphone is working (check volume meter)

### Audio quality issues
1. Reduce background noise
2. Speak clearly close to mic
3. Check system microphone settings

## Configuration Files

### Backend
- `application.properties` - Server & API config
- `pom.xml` - Maven dependencies
- `WebSocketConfig.java` - WebSocket setup

### Frontend
- `index.html` - Main application
- `test.html` - System tests

## Performance

- **Latency**: < 200ms end-to-end
- **Chunk Size**: ~85ms audio (1,360 samples @ 16kHz)
- **Throughput**: ~12 chunks/second
- **Memory**: Minimal (no buffering)
- **CPU**: Efficient (reactive streams)

## API Reference

### WebSocket Messages

**Send (Binary)**:
```
PCM16 audio data (16-bit little-endian)
```

**Receive (JSON)**:
```json
{
  "type": "transcription",
  "sessionId": "uuid",
  "text": "hello world",
  "isFinal": false,
  "confidence": 0.95,
  "timestamp": 1704672000000
}
```

## Development

### Build only
```bash
cd backend
mvn clean install
```

### Run tests
```bash
mvn test
```

### Debug mode
```bash
mvn spring-boot:run -Dspring-boot.run.jvmArguments="-agentlib:jdwp=transport=dt_socket,server=y,suspend=n,address=5005"
```

## Support

- 📖 Full docs: [README.md](README.md)
- 🐛 Issues: Check browser console + backend logs
- 💡 Tips: Use Chrome DevTools Network tab for WebSocket debugging

## Next Steps

1. ✅ Get transcription working
2. 🎯 Try different voices and accents
3. 🔧 Adjust audio parameters in config
4. 📊 Monitor session metrics
5. 🚀 Deploy to production

Enjoy your real-time transcription system! 🎉
