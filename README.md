# よみきき ロゴ5案
公開待ち音源コックピット「よみきき」のロゴ見比べボード。
- 描く: `zsh tools/gen.sh <番号> [追加指示]`（codex=ChatGPT画像生成。案は tools/concepts.tsv）
- 透過と地色つき: `python3 tools/cut.py 1 2 3 4 5` → out/N.png（透過正本）/ N-tile.png / N-180.png / N-32.png
- ボード: `python3 tools/build.py`（説明文は tools/notes.json）
- gen/5-ng*.png は文字が崩れて没にした案5の記録
