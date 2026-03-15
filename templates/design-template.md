# Visual Design Document Template (SSD Stage 2)

> Agent fills this after spec is approved. User reviews before code generation begins.

---

## Video Reference

- **Title:** [from spec]
- **Content Type:** [from spec]
- **Style:** [from spec]

---

## Color Palette

| Role | Hex | Name | Usage |
|------|-----|------|-------|
| Background Primary | `#______` | | Main background |
| Background Secondary | `#______` | | Gradient/layer |
| Text Primary | `#______` | | Main readable text |
| Text Secondary | `#______` | | Subtitles, secondary info |
| Accent 1 | `#______` | | Highlights, key elements |
| Accent 2 | `#______` | | Supporting accents |
| Islamic Gold | `#______` | | Calligraphy, ornaments |

---

## Typography

| Element | Font | Weight | Size | Letter Spacing |
|---------|------|--------|------|----------------|
| Arabic Hero | | | | |
| Arabic Body | | | | |
| Urdu Hero | | | | |
| Urdu Body | | | | |
| English Heading | | | | |
| English Body | | | | |
| Source Citation | | | | |
| Caption/Subtitle | | | | |

---

## Animation Style

- **Overall Feel:** [e.g., calm and reverent / dramatic and impactful / energetic and modern]
- **Spring Config:** [e.g., smooth: stiffness 120, damping 25]
- **Entry Pattern:** [how elements enter — fade+scale, slide, reveal, etc.]
- **Exit Pattern:** [how elements leave]
- **Persistent Elements:** [what stays on screen across scenes — e.g., geometric border, subtle particles]

---

## Scene-by-Scene Storyboard

### Scene 1: [Name]
- **Layout:** [description of visual arrangement]
- **Background:** [what's behind — gradient, pattern, image, particles]
- **Foreground Elements:** [text, shapes, icons, calligraphy]
- **Entry Animation:** [how elements appear — timing, direction, spring]
- **Hold:** [what happens during the scene — subtle motion, glow, pulse]
- **Exit/Transition:** [how it transitions to next scene — type + duration]

### Scene 2: [Name]
- **Layout:**
- **Background:**
- **Foreground Elements:**
- **Entry Animation:**
- **Hold:**
- **Exit/Transition:**

<!-- Repeat for all scenes -->

---

## Transition Map

```
Scene 1 ──[transition type, overlap frames]──▶ Scene 2
Scene 2 ──[transition type, overlap frames]──▶ Scene 3
Scene 3 ──[transition type, overlap frames]──▶ Scene 4
```

---

## Audio Timeline

```
0s ─────────────────────────────────────────▶ end
├── Background ambient (vol 0.20) ──────────────────┤
├── 0.5s: TTS narration starts ─────── ends ──────┤
├── Xs: Nasheed fades in (vol 0.15) ────────────────┤
```

---

## Platform Layout Adaptations

### 16:9 (YouTube Landscape)
- [Layout notes for horizontal — text placement, margins, element sizes]

### 9:16 (Shorts / Reels / TikTok)
- [Layout notes for vertical — stacked elements, larger text, safe zones]

---

## Checklist Before Approval

- [ ] Colors feel appropriate for the content type and style
- [ ] Typography supports all required languages with correct scripts
- [ ] No slideshow patterns — real motion graphics planned
- [ ] Transitions are varied and scene-appropriate
- [ ] Islamic content rules are visually honored (no imagery violations)
- [ ] Both 16:9 and 9:16 layouts are considered
- [ ] Audio timeline accounts for TTS duration + offset
