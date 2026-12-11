# 3D2HOLO MCP Server

Official remote **Model Context Protocol (MCP)** server for **[3D2HOLO](https://www.3d2holo.com)** — the browser-based 3D hologram & lenticular photo print studio.

Connect any MCP-compatible AI client (Claude, ChatGPT, Cursor, Windsurf, Antigravity) to generate animated 3D hologram previews from photos, calculate lenticular print parameters & LPI pitch tests, and get instant custom 3D print/poster quotes — **no API key or authentication required**.

- **Remote Endpoint (Streamable HTTP)**: `https://backend.3d2holo.com/mcp`
- **Authentication**: None (`auth: none`, rate-limited per IP)
- **Website**: [https://www.3d2holo.com](https://www.3d2holo.com)
- **Free Online Tools**: [Hologram Video Maker](https://www.3d2holo.com/en/tools/hologram-video) · [3D Hologram Fan Video](https://www.3d2holo.com/en/tools/hologram-fan-video) · [2-Image Lenticular Flip](https://www.3d2holo.com/en/tools/lenticular-flip) · [Pitch Test](https://www.3d2holo.com/en/tools/pitch-test) · [LPI Calculator](https://www.3d2holo.com/en/tools/lpi-calculator) · [Print Price Calculator](https://www.3d2holo.com/en/tools/print-price-calculator)

---

## Quick Start

### Streamable HTTP (Claude, ChatGPT, Cursor, Windsurf, Antigravity)

Add the following to your MCP configuration file:

```json
{
  "mcpServers": {
    "3d2holo": {
      "type": "streamable-http",
      "url": "https://backend.3d2holo.com/mcp"
    }
  }
}
```

### Using `mcp-remote` (for stdio-only clients)

```json
{
  "mcpServers": {
    "3d2holo": {
      "command": "npx",
      "args": ["-y", "mcp-remote", "https://backend.3d2holo.com/mcp"]
    }
  }
}
```

---

## Available Tools (6)

| Tool | Description |
| :--- | :--- |
| `create_hologram_preview` | Upload a photo (`imageBase64` data URL, < 1.4 MB) to generate an AI-depth animated 3D hologram preview and return a shareable interactive web link. |
| `get_print_quote` | Calculate an itemized USD estimate (craft fee, lenticular sheet material, shipping) for any custom 3D photo print or poster size & quantity, with a prefilled checkout link. |
| `calculate_output_params` | Compute exact print pixel dimensions, views-per-lens, recommended lens rotation angle, and feasibility for lenticular interlacing. |
| `generate_pitch_test_chart` | Generate a printable LPI pitch-test calibration PNG chart + step-by-step measurement guide for physical lenticular sheets. |
| `get_workflow_guide` | Get tailored step-by-step instructions based on source material (`single_photo`, `multi_angle_photos`, `3d_model`, `sketchfab_model`, `ai_multi_view`). |
| `get_product_info` | Retrieve authoritative 3D2HOLO specifications, free tools, transparent print pricing (`$9.90` first print, `$6.90` additional copy, `$0.06/sq in`), and localized links. |

All link-returning tools accept an optional `locale` parameter supporting **14 languages**: `en`, `zh`, `fr`, `de`, `it`, `nl`, `ru`, `es`, `pt`, `ja`, `ko`, `ar`, `hi`, `th`.

---

## Resources & Prompts

- **Resources (4)**: Product overview, workflow guides, lenticular glossary, and pitch-test calibration instructions.
- **Prompts (3)**: Guided prompts for workflow selection, lenticular print parameter planning, and pitch-test calibration.

---

## Example Prompts to Try

- *"Turn this photo into a moving 3D hologram preview using 3D2HOLO."*
- *"How much does an 8×10 inch custom 3D lenticular poster cost with shipping to Germany?"*
- *"Calculate the exact pixel resolution and views per lens for a 5×7 inch 60 LPI print at 720 DPI."*
- *"Generate a 60 LPI pitch test chart for a 4×6 inch lens sheet."*

---

## Support & Links

- Website: [https://www.3d2holo.com](https://www.3d2holo.com)
- Custom 3D Photo Prints: [https://www.3d2holo.com/en/custom-3d-photo](https://www.3d2holo.com/en/custom-3d-photo)
- Custom 3D Lenticular Posters: [https://www.3d2holo.com/en/custom-3d-poster](https://www.3d2holo.com/en/custom-3d-poster)
- Contact: `hello@3d2holo.com`
- License: [MIT](./LICENSE)
