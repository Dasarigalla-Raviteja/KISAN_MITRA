# Fix: "Model Unavailable" Error

## What Happened:

The plant diagnosis feature is showing "Model Unavailable" because:
1. **HuggingFace model** failed to load or process the image
2. **Gemini AI fallback** also failed
3. System fell back to demo mode showing "Model Unavailable"

## Why This Happens:

### Possible Causes:
1. **HF_TOKEN issue**: Token might be invalid or expired
2. **Model download failed**: First-time model download might have failed
3. **Gemini API issue**: API key might be invalid or rate-limited
4. **Network issue**: Can't reach HuggingFace or Google APIs
5. **Model loading error**: Model file corrupted or incompatible

## Solutions:

### Option 1: Check Backend Logs
Look at the backend terminal window for error messages like:
- `[ERROR] Model loading failed: ...`
- `[ERROR] Gemini AI also failed: ...`

### Option 2: Verify API Keys
Make sure in `.env` file:
- `HF_TOKEN` is valid (get from https://huggingface.co/settings/tokens)
- `GEMINI_API_KEY` is valid (get from https://makersuite.google.com/app/apikey)

### Option 3: Test Model Loading
The backend should show:
- `[OK] HuggingFace model loaded successfully!` OR
- `[WARNING] No HF_TOKEN found, will use Gemini AI fallback`

### Option 4: Restart Backend
Sometimes restarting helps:
1. Stop backend (Ctrl+C)
2. Start again: `python backend\plant_diagnosis_api.py`
3. Check for model loading messages

## Quick Fix:

If you just need it to work temporarily:
- The system will use Gemini AI if HuggingFace fails
- Make sure `GEMINI_API_KEY` is valid in `.env`
- Restart backend to reload models

## Expected Behavior:

✅ **Best case**: HuggingFace model loads → Fast, accurate diagnosis
✅ **Fallback**: Gemini AI works → Slower but still accurate
❌ **Worst case**: Both fail → Shows "Model Unavailable"

## Check Backend Terminal:

The backend terminal will show exactly what's happening. Look for:
- Model loading messages
- Error messages
- Which service is being used
