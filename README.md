# File Extensions, Magic Bytes & MIME Types

## About Scott

<table border="0" cellpadding="20" cellspacing="0">
  <tr>
    <td valign="top" width="300">
      <img src="./Emotes/PSVersionTable.jpeg" width="300" alt="Scott" />
    </td>
    <td valign="top">
      <h2>Software Developer at Patch My PC | Turning coffee and beer into enterprise patching solutions.</h2>
      <h3 style="font-weight: normal;">Scott writes code for Patch My PC, which is a polite way of saying he turns coffee and beer into automation tools for ConfigMgr and Intune. He loves digging into the weeds of .NET and Microsoft Graph to figure out how things work, and how to make them work better. The creator of the MEM Patching Optimizer, Scott is always looking for ways to eliminate manual IT tasks. He lives in Scotland, where his two dogs remain completely unimpressed by his PowerShell scripts.</h3>
      <h3>🌐 <a href="https://onlyscotts.com/aboutscott">onlyscotts.com/aboutscott</a></h3>
    </td>
  </tr>
</table>

# When is a PNG not a PNG?

<details>
<summary><strong>Images</strong></summary>

<div align="center">
  <table>
    <tr>
      <td align="center"><img src="./Emotes/Self_1000x.png"  width="350" height="350" alt="PNG"  /></td>
      <td align="center"><img src="./Emotes/self_jpg.png" width="350" height="350" alt="JPEG" /></td>
    </tr>
    <tr>
      <td align="center"><img src="./Emotes/self_gif.png"  width="350" height="350" alt="GIF"  /></td>
      <td align="center"><img src="./Emotes/self_bmp.png"  width="350" height="350" alt="BMP"  /></td>
    </tr>
  </table>
</div>

</details>

## File Types (Extensions)

Just a hint in the filename (`.png`, `.jpg`). 
### Easily renamed and lied about
`virus.exe` → `benreaderisfunky.jpg` doesn't change what's inside. Never trust extensions for security decisions.

<details>
<summary><strong>File Extension</strong></summary>

<div align="center">
  <table>
    <tr>
      <td align="center"><img src="./Emotes/Self_1000x.png"  width="350" height="350" alt="PNG"  /><br/><code>PNG</code></td>
      <td align="center"><img src="./Emotes/self_jpg.png" width="350" height="350" alt="JPEG" /><br/><code>PNG</code></td>
    </tr>
    <tr>
      <td align="center"><img src="./Emotes/self_gif.png"  width="350" height="350" alt="GIF"  /><br/><code>PNG</code></td>
      <td align="center"><img src="./Emotes/self_bmp.png"  width="350" height="350" alt="BMP"  /><br/><code>PNG</code></td>
    </tr>
  </table>
</div>

</details>


## Magic Bytes

The first few bytes of a file that identify its true format — a "signature" baked into the binary, independent of the filename.

| Format          | Hex Signature                | ASCII       |
| --------------- | ---------------------------- | ----------- |
| PNG             | `89 50 4E 47 0D 0A 1A 0A`    | `.PNG....`  |
| JPEG / JFIF     | `FF D8 FF E0 ?? ?? 4A 46 49 46 00` | `ÿØÿà..JFIF.` |
| GIF             | `47 49 46 38`                | `GIF8`      |
| PDF             | `25 50 44 46`                | `%PDF`      |
| ZIP / docx / xlsx | `50 4B 03 04`              | `PK..`      |
| MP4             | `00 00 00 ?? 66 74 79 70`    | `....ftyp`  |
| BMP             | `42 4D`                      | `BM`        |
| TIFF (LE / BE)  | `49 49 2A 00` / `4D 4D 00 2A` | `II*.` / `MM.*` |

<details>
<summary><strong>Magic Bytes</strong></summary>

<div align="center">
  <table>
    <tr>
      <td align="center"><img src="./Emotes/Self_1000x.png" width="350" alt="PNG"  /></td>
      <td align="center"><img src="./png.png" alt="PNG magic bytes"  /></td>
    </tr>
    <tr>
      <td align="center"><img src="./Emotes/self_jpg.png"   width="350" alt="JPEG" /></td>
      <td align="center"><img src="./jpg.png" alt="JPEG magic bytes" /></td>
    </tr>
    <tr>
      <td align="center"><img src="./Emotes/Self_gif.png"   width="350" alt="GIF"  /></td>
      <td align="center"><img src="./gif.png" alt="GIF magic bytes"  /></td>
    </tr>
    <tr>
      <td align="center"><img src="./Emotes/self_bmp.png"   width="350" alt="BMP"  /></td>
      <td align="center"><img src="./bmp.png" alt="BMP magic bytes"  /></td>
    </tr>
  </table>
</div>
</details>

## MIME Types

Standardized labels (`type/subtype`) used to identify the nature and format of a file transmitted over the internet — used in HTTP `Content-Type`, email, APIs.

- `image/png`, `image/jpeg`, `image/gif`
- `application/pdf`, `application/json`, `application/zip`
- `text/html`, `text/plain`
- `video/mp4`, `audio/mpeg`

```email
MIME-Version: 1.0
From: alice@example.com
To: bob@example.com
Subject: Check out this picture
Content-Type: multipart/mixed; boundary="----=_Part_001"

------=_Part_001
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit

Hey Bob, here's the photo I mentioned.

------=_Part_001
Content-Type: image/png; name="clippy.png"
Content-Transfer-Encoding: base64
Content-Disposition: attachment; filename="clippy.png"

iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAADUlEQVR4nGNgYGBg
AAAABQABXvMqOgAAAABJRU5ErkJggg==

------=_Part_001--
```

## How They Relate

```
filename.png  ←  weak hint (user-controlled)
image/png     ←  declared label (sender-controlled)
89 50 4E 47…  ←  ground truth (in the bytes)
```

**Rule of thumb:** Sniff magic bytes to determine actual type, then map to a MIME type. Use the extension only for display.

## Demo: How `Convert-ImageFormat.ps1` Uses This

```powershell
$image = [System.Drawing.Image]::FromFile($InputImagePath)
$format = [System.Drawing.Imaging.ImageFormat]::$OutputFormat
$image.Save($OutputImagePath, $format)
```

### Line 1 — Load & Decode

`[System.Drawing.Image]::FromFile()` is a static .NET factory method that:

1. Opens the file stream.
2. **Reads the magic bytes** to detect the real format (PNG, JPEG, GIF, etc.) — it ignores the extension.
3. Decodes the pixel data into an in-memory `Image` object (a bitmap of raw pixels).

At this point, the original format is irrelevant — you just have pixels in RAM.

### Line 2 — Pick the Encoder

`[System.Drawing.Imaging.ImageFormat]::$OutputFormat` uses PowerShell's **dynamic member access**. If `$OutputFormat` is `"gif"`, this resolves to `[System.Drawing.Imaging.ImageFormat]::gif` — a static property returning an `ImageFormat` object that tells GDI+ which encoder to use.

### Line 3 — Encode & Write

`$image.Save(path, format)`:

1. Takes the in-memory pixels.
2. Runs them through the GDI+ encoder for the chosen format (compression, color quantization for GIF, etc.).
3. Writes a brand new file with the **correct magic bytes** for that format at the start.

### The Magic Bytes Angle

Even if someone hands you `cat.png` that's actually a JPEG inside, `FromFile` sniffs the bytes, decodes correctly, and `Save` writes out a file whose magic bytes match what you asked for — extension and reality finally aligned.

```
Input file  →  [magic bytes sniffed]  →  pixels in RAM  →  [encoder]  →  Output file (new magic bytes)
```

![image](./flowchart.png)
