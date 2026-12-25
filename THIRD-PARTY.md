# Third-Party Code & Licenses

Parts of this repository (Quickshell Dynamic Island shell, liquid-glass shaders, and compositor patch context) are adapted from MIT-licensed open-source projects. This file keeps their attribution and full license notices intact.

| Where | Origin | License |
|---|---|---|
| `quickshell/.config/quickshell/*` (Dynamic Island, Settings app, `glass/` components, helper script) | [`nevernight1337-dev/hypr-dots`](https://github.com/nevernight1337-dev/hypr-dots) — adapted for isolated coexistence with Noctalia, monitor auto-recovery, and `pt-BR` / `EN` / `RU` i18n | MIT © 2026 `nevernight1337-dev` |
| `patches/hypr-liquid-glass-hybrid.patch` (context & hybrid layer patch against `c60041b`) | [`nevernight1337-dev/hypr-liquid-glass`](https://github.com/nevernight1337-dev/hypr-liquid-glass) | MIT © 2026 `nevernight1337-dev` |
| `quickshell/.config/quickshell/glass/shaders/glass.frag` (and compiled `.qsb`) | [`bilalgursen/liquid-glass`](https://github.com/bilalgursen/liquid-glass) — `engine.ts` | MIT © 2026 Bilal Abdullah Gürşen (also at [`quickshell/.config/quickshell/glass/LICENSE-liquid-glass`](quickshell/.config/quickshell/glass/LICENSE-liquid-glass)) |
| `quickshell/.config/quickshell/glass/shaders/gather.frag` (and compiled `.qsb`) | [`bilalgursen/liquid-glass`](https://github.com/bilalgursen/liquid-glass) — `glass-gather.ts`, itself derived from GlimmScope (`glimm.dev`) | MIT © 2026 Bilal Abdullah Gürşen; MIT © Noman Ijaz |

> **Note:** The `sweep.frag` shader (from Distortion Waves 0.1.0 / Jakub Antalik) referenced in upstream `hypr-dots` is **not** shipped in this repository.

---

## `nevernight1337-dev` (`hypr-dots` & `hypr-liquid-glass`)

```text
MIT License

Copyright (c) 2026 nevernight1337-dev

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
```

---

## `liquid-glass` (Bilal Abdullah Gürşen)

```text
MIT License

Copyright (c) 2026 Bilal Abdullah Gürşen

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
```

---

## GlimmScope (`glimm.dev`)

```text
Copyright (c) Noman Ijaz

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
```
