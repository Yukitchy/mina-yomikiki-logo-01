#!/bin/zsh
# v2（本を外し、よみ=目・きき=耳）の1案を codex(ChatGPT画像生成)で描く: zsh tools/gen.sh <番号> [追加指示]。参照は採用済みの案5
cd ~/mina-yomikiki-logo-01/v2
n=$1; desc=$(grep "^$n	" tools/concepts.tsv | cut -f3)
P="BRIEF: The attached image is the CURRENT logo of 'よみきき' (yomikiki = 'read + listen'), a web app where a podcaster LISTENS to an episode and READS its transcript. We are refining it: the open book at the bottom must be REMOVED. Instead, the eye (reading) must live INSIDE the letters よみ and the ear (listening) must live INSIDE the letters きき.
TASK: Use your built-in image generation tool to create ONE SQUARE 1024x1024 image with a TRANSPARENT background (or pure flat white #FFFFFF if transparency is impossible) and save it as gen/$n.png. No checkerboard pattern drawn into the image.
CONTENT: EXACTLY four Japanese hiragana よ み き き in a 2x2 grid (top-left よ, top-right み, bottom-left き, bottom-right き), same bold standard Japanese gothic as the reference (Hiragino Sans W7 feeling). Each character must keep its CORRECT standard hiragana shape and stay instantly readable: よ = short horizontal stroke on a vertical stroke ending in a loop; み = zigzag with a loop and a short crossing stroke; き = TWO horizontal strokes crossed by a slanted vertical stroke plus a separate lower curved stroke. No other characters, no latin letters, no book. Compact square silhouette usable as a favicon, even empty margin.
Colors allowed: black #111111 and red #B3261E only. No gradients, no shadows, no 3D. Flat vector logo.
DESIGN: $desc
$2"
codex exec --skip-git-repo-check --sandbox workspace-write "$P" -i ../seihon/yomikiki-5.png < /dev/null > gen/$n.log 2>&1
ls -la gen/$n.png
