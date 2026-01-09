# Real-Time Audio Transcription System

Complete streaming audio transcription system with circular equalizer visualization and Gemini API integration.

## Architecture

### Frontend (HTML5 + WebSocket)
- **Circular Audio Equalizer**: Real-time frequency visualization with 12 bands
- **PCM16 Audio Conversion**: Converts microphone input to 16kHz PCM16 format
- **WebSocket Streaming**: Sends audio chunks every ~85ms for near-instant transcription
- **Live Transcription Display**: Shows real-time text as it's transcribed

### Backend (Spring Boot + WebFlux)
- **WebSocket Handler**: Accepts binary PCM16 audio streams
- **Gemini API Integration**: Streams audio to Google Gemini 2.0 for transcription
- **Reactive Architecture**: Non-blocking I/O for low-latency processing
- **Session Management**: Tracks multiple concurrent transcription sessions

## Setup Instructions

### Prerequisites
- Java 17+
- Maven 3.8+
- Modern web browser (Chrome, Edge, Firefox)
- Gemini API key

### Backend Setup

1. **Set your Gemini API key**:
   ```bash
   # Windows PowerShell
   $env:GEMINI_API_KEY="your-gemini-api-key-here"
   
   # Or edit src/main/resources/application.properties
   ```

2. **Build the project**:
   ```bash
   cd backend
   mvn clean install
   ```

3. **Run the backend**:
   ```bash
   mvn spring-boot:run
   ```
   
   Backend will start on `http://localhost:8080`

### Frontend Setup

1. **Open the HTML file**:
   ```bash
   # Option 1: Direct file open
   start circular-equalizer.html
   
   # Option 2: Use a local server
   npx http-server . -p 3000
   ```

2. **Access the application**:
   - If opened directly: `file:///path/to/circular-equalizer.html`
   - If using http-server: `http://localhost:3000/circular-equalizer.html`

## Usage

1. Click **"Start Microphone"** button
2. Allow microphone permissions when prompted
3. Speak or play audio
4. Watch the circular equalizer react to frequencies
5. See live transcription appear in the transcript area
6. Click **"Stop Microphone"** to end the session

## Audio Format Details

### PCM16 Specifications
- **Sample Rate**: 16,000 Hz (optimized for speech)
- **Bit Depth**: 16-bit signed integer
- **Channels**: Mono
- **Encoding**: Little-endian PCM

### Processing Pipeline
```
Microphone → MediaStream → Web Audio API → 
Downsampling (48kHz→16kHz) → PCM16 Conversion → 
WebSocket → Backend → Gemini API → 
Transcription → WebSocket → Frontend Display
```

## Configuration

### Frontend Config (`circular-equalizer.html`)
```javascript
const config = {
    bands: 12,              // Number of frequency bands
    radius: 150,            // Outer radius in pixels
    centerRadius: 80,       // Inner radius in pixels
    smoothing: 0.85,        // Animation smoothing (0-1)
    minBar: 5,              // Minimum bar height
    maxBar: 100,            // Maximum bar height
    pcm16SampleRate: 16000, // Target sample rate for Gemini
    pcm16BufferSize: 4096   // Audio buffer size
};
```

### Backend Config (`application.properties`)
```properties
server.port=8080
gemini.api.key=${GEMINI_API_KEY}
audio.sample.rate=16000
audio.encoding=pcm16
```

## API Endpoints

### WebSocket
- **URL**: `ws://localhost:8080/ws/transcribe`
- **Protocol**: Binary frames (PCM16 audio)
- **Response**: JSON text messages with transcription

### Message Format

**Outgoing (Frontend → Backend)**:
- Binary frames containing PCM16 audio data

**Incoming (Backend → Frontend)**:
```json
{
  "type": "transcription",
  "sessionId": "uuid",
  "text": "transcribed text",
  "isFinal": false,
  "confidence": 0.95,
  "timestamp": 1704672000000
}
```

## Performance Characteristics

- **Latency**: < 200ms end-to-end
- **Throughput**: ~85ms per audio chunk
- **Memory**: Minimal buffering, no audio storage
- **CPU**: Efficient via reactive streams
- **Network**: Handles fluctuations with retry logic

## Troubleshooting

### Microphone Access Denied
- Check browser permissions in Settings → Privacy → Microphone
- Use HTTPS (required for microphone on non-localhost)

### WebSocket Connection Failed
- Verify backend is running on port 8080
- Check CORS settings if using different domains
- Ensure firewall allows WebSocket connections

### No Transcription
- Verify GEMINI_API_KEY is set correctly
- Check backend logs for API errors
- Ensure audio is loud enough (check volume meter)

### Poor Audio Quality
- Reduce background noise
- Speak clearly and close to microphone
- Check microphone hardware settings

## Technologies Used

### Frontend
- HTML5 Canvas API
- Web Audio API (AnalyserNode, ScriptProcessorNode)
- WebSocket API
- MediaStream API

### Backend
- Spring Boot 3.2
- Spring WebFlux
- Spring WebSocket
- Project Reactor
- Jackson JSON
- Google Gemini API

## License

MIT License - Free to use and modify

## Support

For issues or questions, please check:
- Browser console for frontend errors
- Backend logs for server errors
- Gemini API status page for service issues
