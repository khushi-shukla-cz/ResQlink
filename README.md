### 🔑 *Core Vision*

An *offline-first humanitarian aid app* designed for disaster-affected people. Unlike most apps that collapse when the internet goes down, this app *remains fully functional offline*. It empowers users with guidance, communication, and survival knowledge in their own language (Marathi, Hindi, English).

## 🚀 *Features*

### 1. *OCR + Advisory Assistant*

* 📷 *OCR (Tesseract + OpenCV)* to scan *government advisories, posters, or forms* (Marathi/Hindi/English).
* 🧩 *RAG pipeline* (deterministic or hybrid with small LLM) indexes these advisories.
* 💬 User can ask questions like:
  “What do I need to do now?” → app explains step-by-step in clear, empathetic language.
* 📝 For forms (like relief aid applications), app highlights fields and explains how to fill them.

### 2. *Offline Voice Agent (Speech-to-Speech)*

* 🎙 *Speech-to-Text (Vosk / Whisper.cpp)* converts queries.
* 📖 *RAG retrieval* answers based only on stored advisories and first-aid manuals.
* 🔊 *Text-to-Speech (Coqui TTS / Android TTS)* reads responses aloud.
* 🤝 *Tone*: Helpful, knowledgeable, calm, empathetic (but never pitying).
* 🌐 *Multilingual*: English, Hindi, Marathi.
  
### 3. *Bluetooth Emergency Chat (Mesh Network)*

* 📡 Peer-to-peer messaging over *Bluetooth mesh* → no internet needed.
* 📨 Messages hop across devices, spreading advisories and SOS alerts even without a network.
* 🔒 All data encrypted locally for security.
* 👥 Enables communities to stay connected in isolation (floods, earthquakes).

### 4. *First Aid and Survival Video Library*

* 🎥 Preloaded offline videos (compressed, multilingual captions).
* 🩹 Covers common emergencies: CPR, snakebites, burns, fractures, heavy bleeding.
* 👁 Visual guidance for low-literacy or high-stress situations.

### 5. *Location + Shelter Finder (Offline Maps)*

* 🗺 Uses *GPS (offline, no internet)* to find user’s current location.
* 📍 Pre-stored data packs of *shelters, hospitals, relief camps* (from OSM + govt advisories).
* 🧭 (Optional WOW Feature): *AR Navigation* → Camera view shows arrows pointing toward the nearest shelter.

### 6. *Personalized Guidance Mode*

* 👤 User can input details like: age, health condition, location type (urban/rural).
* 🧾 App tailors advice: e.g., elderly user → slower evacuation routes, more health tips.
* 📚 All answers come with *source references* (advisory, manual, SDMA docs).

### 7. *Data Packs (Scalable Offline Updates)*

* 🗂 Instead of constant online updates, the app uses *downloadable data packs*:

  * Maharashtra Flood Pack
  * Odisha Cyclone Pack
  * Delhi Heatwave Pack
* 📦 Each pack contains advisories, OCR templates, embeddings, shelter maps, videos.
* 🔄 Users/volunteers can sideload updates via Bluetooth, SD card, or periodic internet access.

## 🌟 *Judge-Wow Extras (Optional but Killer)*

* *AR Shelter Guidance*: Point phone → see arrows overlaid on real world.
* *Structured Advisory Extraction (LangExtract-like)*: Advisories auto-parsed into “instructions / dates / contacts” metadata.
* *Voice-only Mode*: Works hands-free for visually impaired or panic situations.
* *Low-Power Mode*: Switches to text-only UI + reduces background processing.

## 🧭 *How It All Works Together (Example Journey)*

* A flood hits *Kolhapur*. User opens app:

  1. Scans a Marathi advisory → OCR extracts → chatbot explains in steps what actions to take.
  2. Asks in Hindi via mic: “कहाँ जाना है?” → Assistant replies in Hindi:
     “आपके निकटतम आश्रय शिविर, शाळा क्रमांक 3, 2 किलोमीटर पूर्व है। अभी तुरंत वहाँ जाएँ।”
  3. User’s neighbor has no signal → receives same advisory over *Bluetooth mesh chat*.
  4. Someone is injured → User searches “snake bite” → offline video plays.
  5. If AR is enabled → User follows arrow overlay to the nearest shelter.

## ⚙ *Technology Stack*

* *OCR*: Tesseract
* *RAG retrieval*: ChromaDB
* *Optional LLM*: MiniLLM
* *STT*: faster Whisper
* *TTS*: Coqui TTS
* *Offline maps*: Leaflet
* *Bluetooth Mesh*
* *Flutter UI*

