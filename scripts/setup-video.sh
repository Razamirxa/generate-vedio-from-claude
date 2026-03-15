#!/bin/bash
# Scaffold a new video project in the output/ directory
# Usage: bash scripts/setup-video.sh <project-name>
#
# Example:
#   bash scripts/setup-video.sh surah-rahman-visuals

set -euo pipefail

PROJECT_NAME="$1"
PROJECT_DIR="output/$PROJECT_NAME"

if [ -d "$PROJECT_DIR" ]; then
  echo "Error: Project '$PROJECT_NAME' already exists at $PROJECT_DIR"
  exit 1
fi

echo "Scaffolding video project: $PROJECT_NAME..."

# Create directory structure
mkdir -p "$PROJECT_DIR/src/scenes"
mkdir -p "$PROJECT_DIR/public/audio"
mkdir -p "$PROJECT_DIR/public/images"
mkdir -p "$PROJECT_DIR/public/fonts"
mkdir -p "$PROJECT_DIR/specs"
mkdir -p "$PROJECT_DIR/out"

# Create package.json
cat > "$PROJECT_DIR/package.json" << 'EOF'
{
  "name": "VIDEO_NAME",
  "private": true,
  "scripts": {
    "dev": "npx remotion studio",
    "build": "npx remotion bundle",
    "render": "npx remotion render"
  },
  "dependencies": {
    "@remotion/cli": "4.0.293",
    "react": "^19",
    "react-dom": "^19",
    "remotion": "4.0.293",
    "lucide-react": "^0.400"
  },
  "devDependencies": {
    "@types/react": "^19",
    "typescript": "^5"
  }
}
EOF

# Replace project name in package.json
sed -i "s/VIDEO_NAME/$PROJECT_NAME/g" "$PROJECT_DIR/package.json"

# Create tsconfig.json
cat > "$PROJECT_DIR/tsconfig.json" << 'EOF'
{
  "compilerOptions": {
    "target": "ES2022",
    "module": "ES2022",
    "moduleResolution": "bundler",
    "jsx": "react-jsx",
    "strict": true,
    "esModuleInterop": true,
    "skipLibCheck": true,
    "forceConsistentCasingInFileNames": true,
    "outDir": "./dist",
    "lib": ["ES2022", "DOM"]
  },
  "include": ["src"]
}
EOF

# Create remotion.config.ts
cat > "$PROJECT_DIR/remotion.config.ts" << 'EOF'
import { Config } from "@remotion/cli/config";

Config.setVideoImageFormat("jpeg");
Config.setOverwriteOutput(true);
EOF

# Create entry point
cat > "$PROJECT_DIR/src/index.ts" << 'EOF'
import { registerRoot } from "remotion";
import { Root } from "./Root";

registerRoot(Root);
EOF

# Create Root.tsx with dual compositions
cat > "$PROJECT_DIR/src/Root.tsx" << 'EOF'
import { Composition } from "remotion";

// TODO: Import your main composition components
// import { Main16x9 } from "./Main16x9";
// import { Main9x16 } from "./Main9x16";

export const Root: React.FC = () => {
  return (
    <>
      {/* YouTube Landscape */}
      <Composition
        id="Main16x9"
        // component={Main16x9}
        component={() => <div>16:9 Composition — Replace with Main16x9</div>}
        durationInFrames={300}
        fps={30}
        width={1920}
        height={1080}
      />
      {/* YouTube Shorts / Reels / TikTok */}
      <Composition
        id="Main9x16"
        // component={Main9x16}
        component={() => <div>9:16 Composition — Replace with Main9x16</div>}
        durationInFrames={300}
        fps={30}
        width={1080}
        height={1920}
      />
    </>
  );
};
EOF

# Create styles.ts template
cat > "$PROJECT_DIR/src/styles.ts" << 'EOF'
// Video-specific style tokens
// Import shared styles from ../../shared/styles/ and override as needed

export const colors = {
  bg: "#0a0a12",
  bgSecondary: "#141422",
  textPrimary: "rgba(255,255,255,0.95)",
  textSecondary: "rgba(255,255,255,0.60)",
  textDim: "rgba(255,255,255,0.30)",
  accent1: "#C9A84C", // Islamic gold
  accent2: "#1B6B4A", // Emerald green
};

export const fonts = {
  arabic: "'Amiri', 'Noto Naskh Arabic', serif",
  urdu: "'Jameel Noori Nastaleeq', 'Noto Nastaliq Urdu', serif",
  english: "'Inter', system-ui, sans-serif",
};

export const type = {
  arabicHero: { fontSize: 72, fontWeight: 700, fontFamily: "'Amiri', serif", direction: "rtl" as const, textAlign: "right" as const },
  arabicBody: { fontSize: 40, fontWeight: 400, fontFamily: "'Amiri', serif", direction: "rtl" as const, textAlign: "right" as const },
  urduHero: { fontSize: 64, fontWeight: 700, fontFamily: "'Jameel Noori Nastaleeq', serif", direction: "rtl" as const, textAlign: "right" as const },
  urduBody: { fontSize: 36, fontWeight: 400, fontFamily: "'Jameel Noori Nastaleeq', serif", direction: "rtl" as const, textAlign: "right" as const },
  englishH1: { fontSize: 56, fontWeight: 700, letterSpacing: "-0.03em", lineHeight: 1.1 },
  englishBody: { fontSize: 28, fontWeight: 400, letterSpacing: "-0.01em", lineHeight: 1.5 },
  citation: { fontSize: 20, fontWeight: 500, fontStyle: "italic" as const, opacity: 0.7 },
  caption: { fontSize: 26, fontWeight: 500 },
};
EOF

# Copy SSD templates
cp templates/spec-template.md "$PROJECT_DIR/specs/specification.md" 2>/dev/null || true
cp templates/design-template.md "$PROJECT_DIR/specs/design.md" 2>/dev/null || true

echo ""
echo "Project scaffolded at: $PROJECT_DIR"
echo ""
echo "Next steps:"
echo "  1. Fill in specs/specification.md with your script content"
echo "  2. Run: cd $PROJECT_DIR && npm install"
echo "  3. Follow the SSD workflow in CLAUDE.md"
