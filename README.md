# ZCryoto (Python / tkinter)

Encrypt and decrypt **text** and **images** with a password, 100 % locally.
AES-256-GCM · PBKDF2-HMAC-SHA-256 (310,000 iterations) · random 16-byte salt + 12-byte IV per operation.
Format-compatible with the Java and web versions of ZCryoto (`ZCRYOTO1:` text and `.zcry` files can be opened by any of them).

**Authors:** Mohamed Aziz Torkhani & Mohemed Hemdana 2eme IRS GRP2 · **Institution:** ISSAT Mateur

## Quick start
```bash
pip install -r requirements.txt     # cryptography + Pillow (tkinter ships with Python on Windows/macOS)
python run_zcryoto.py               # or: python -m zcryoto
```
On Windows you can simply double-click `RUN_ZCryoto.bat` (it installs the two packages the first time).
Linux: `sudo apt install python3-tk` if tkinter is missing.

## Tests
```bash
python -m zcryoto.self_test         # prints PASS/FAIL, 11 tests
python -m zcryoto.self_test interop "ZCRYOTO1:..." "password"   # decrypt text made by the Java/web version
```

## Structure (`zcryoto/`)
| File | Role |
|---|---|
| `crypto_service.py` | PBKDF2 (hashlib) + AES-GCM (cryptography) - all cryptography |
| `file_format.py` | `.zcry` / text container, header authenticated (AAD), image payload |
| `validation.py`, `errors.py` | input checks (magic bytes for images), typed errors |
| `app.py`, `panels.py`, `home.py`, `concepts_about.py`, `ui_kit.py` | tkinter interface (7 tabs), background threads for PBKDF2 |
| `gfx.py` | all artwork (hero, logo, icons, cards, buttons) drawn with Pillow - no image files |
| `self_test.py` | automated tests (no pytest needed) |

## Container format
`"ZCRY"(4) | version(1)=1 | kind(1) 1=text 2=image | salt(16) | iv(12) | ciphertext + 16-byte tag`.
Text form: `ZCRYOTO1:` + Base64. Image payload (encrypted): `u32 BE metaLen | JSON {name,type} | bytes` - file name and type are never in plaintext.

## Notes
- Passwords are never stored. Only favorite concept ids are kept (`~/.zcryoto/favorites.json`).
- Limits: security depends on password strength; images up to 25 MB; not audited.
