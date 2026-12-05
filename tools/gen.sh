#!/bin/zsh
# 1案をcodex(ChatGPT画像生成)で描く: zsh tools/gen.sh <番号> [追加指示]。案の中身は tools/concepts.tsv
cd ~/mina-yomikiki-logo-01
n=$1; desc=$(grep "^$n	" tools/concepts.tsv | cut -f3)
P="BRIEF: You are designing the logo for 'よみきき' (yomikiki = 'read + listen'), a private web app where one podcaster checks episodes before release: LISTEN to the audio and READ the chapter transcript. The idea to convey: 'see with the eyes, hear with the ears'. The app's look is a calm proof-sheet: warm paper #F7F5F3, black ink #111111, a single proofreader red accent #B3261E.
TASK: Use your built-in image generation tool to create ONE SQUARE 1024x1024 image with a TRANSPARENT background (or pure flat white #FFFFFF if transparency is impossible) and save it as gen/$n.png.
CONTENT: EXACTLY four Japanese hiragana characters よ み き き, arranged in a 2x2 grid that fills a square: top-left よ, top-right み, bottom-left き, bottom-right き. Reading order よ→み→き→き. Each character must have the CORRECT standard hiragana shape: よ (yo) = one short horizontal stroke on a vertical stroke ending in a loop; み (mi) = a zigzag with a loop and a short crossing stroke; き (ki) = TWO horizontal strokes crossed by a slanted vertical stroke, plus a separate lower curved stroke. Do NOT draw ま, さ, ち, る, や, or any other character, no katakana, no kanji, no latin letters, no other text. The whole logo must read as one compact square silhouette usable as an app icon / favicon, with an even empty margin around it.
Colors allowed: black #111111, red #B3261E (light gray only if the DESIGN line asks). No gradients, no shadows, no 3D, no glossy look. Flat vector logo.
DESIGN: $desc
$2"
codex exec --skip-git-repo-check --sandbox workspace-write "$P" < /dev/null > gen/$n.log 2>&1
ls -la gen/$n.png
