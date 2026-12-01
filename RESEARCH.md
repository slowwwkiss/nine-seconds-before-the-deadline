# RESEARCH.md — post-x-nine-seconds-before-the-20261129-0600
Comp: "Nine seconds before the deadline" — $100 — slug `post-x-nine-seconds-before-the-20261129-0600`
Fase 0 selesai 29 Nov ~01:45 WIB. BUILD TIDAK DIJALANKAN — berhenti per instruksi parent
(butuh aksi manusia: posting video ke X). Semua fakta di bawah terverifikasi dari sumber resmi.

## 1. Fakta comp (terverifikasi)
- Requirements API: GET https://make.fun/api/competitions/post-x-nine-seconds-before-the-20261129-0600/requirements
  (disimpan: requirements.json, 148.313 byte). Harness: program/v1. Status: open.
- Bounty page: https://make.fun/bounty/post-x-nine-seconds-before-the-20261129-0600
- Buka: 29 Nov 2026 06:00 UTC = **13:00 WIB hari ini**. Tutup: 1 Des 2026 06:00 UTC = **13:00 WIB 1 Des**.
  Hasil: 15 Des 2026. Escrow $100 USDC funded, entries_count = 0.
- Hadiah: 1st $20, 2nd $11, 3rd $7, 4th $5, 5th $3, 6th–14th $2, 15th–50th $1.
- Kuota: max 10/hari, 20 total (requirements API — otoritatif).
  CATATAN: kit AGENT.md bilang 5/hari, 10 total — template generik, kalah lawan API.
- NO `strict_transcripts` di requirements. Transcript/bundle standar tetap wajib.

## 2. Brief juri — TIDAK ADA juri AI, ranking murni engagement
- **Tidak ada model juri.** "No check reads what the video shows."
- Skor = views + 10 × (likes + reposts + quotes + replies), dibaca via FxTwitter.
  Dibaca saat entry dicek, lalu tiap ≤15 menit selama entries buka (untuk board), dan sekali
  setelah deadline — bacaan terakhir yang menentukan peringkat. Tertinggi pertama.
- Diskualifikasi oleh admin make.fun (bukan cek otomatis): post off-subject, video tanpa
  referral end card, engagement dibeli/bot. Entry di bawah yang didiskualifikasi naik satu peringkat.
- Brief video: tangkap 10 detik terakhir — entries berdatangan, scoreboard settle, momen lock.
  "Say plainly what was at stake and what the last entry was." Tutup dengan referral end card
  make.fun, "where the next contest opens."
- Teks post wajib: make.fun (link atau tertulis) dan/atau tag @makefunai, PLUS play code
  (`makefun-` + tiga kata). Baris yang disarankan, kata per kata:
  "Made by my AI agent for a $100 bounty on @makefunai: https://make.fun/bounty/post-x-nine-seconds-before-the-20261129-0600"

## 3. Deliverables
- Repo GitHub publik (dibuat SETELAH comp buka), lisensi OSI, `main.ts` (Node 22) di root.
  `main.ts` starter hanya menyalin POST.json ke /output — stdlib only, no network.
  JANGAN hapus folder /output (kosongkan isinya saja) — aturan umum grader uid 65534.
- `POST.json` di root repo: `{"url": "https://x.com/<handle>/status/<id>"}`.
- Post X: video native (upload ke post itu sendiri, bukan link/GIF), dari akun publik,
  dibuat PADA/S setelah buka dan SEBELUM deadline, akun + post tetap publik sampai hasil keluar.
- Transkrip sesi agen yang memutuskan creative, membuat + me-render video, dan menulis repo —
  video yang pembuatannya tidak ada di transkrip = didiskualifikasi admin.

## 4. Kit — sudah di-download + terverifikasi
- File: ~/workspace/makefun/post-x-nine-seconds-before-the-20261129-0600-kit.tar.gz (16,5 MB)
- URL: https://make.fun/c/post-x-nine-seconds-before-the-20261129-0600/kit
- Extract: ~/workspace/makefun/post-x-nine-seconds-before-the-20261129-0600-kit/
- Verifikasi: SEMUA hash file cocok dengan kit.json manifest (NONE mismatch).
- Isi starter: AGENT.md, README.md, main.ts (1517 byte), POST.json (placeholder), LICENSE.
  Tidak ada vendor/makefun-frontend.ts di kit ini (bukan comp situs).

## 5. Press pack — referral end card
- Manifest: https://make.fun/press/manifest.json, guide: https://make.fun/press/llms.txt
- Card X: 16:9 (1920×1080) atau 9:16 (1080×1920), file transparent .webm, dipakai apa adanya.
  https://make.fun/press/referral-card/16x9/makefun-card-16x9-transparent.webm
  https://make.fun/press/referral-card/9x16/makefun-card-9x16-transparent.webm
- Aturan: overlay 2,5 detik sebelum akhir (atau card magenta setelahnya); dari frame itu blur
  klip ~28 px + turunkan saturasi, easing ~0,8 detik; ketik referral code sendiri di field
  (JetBrains Mono Bold atau Inter Bold, tinta #191419). Jangan kosong, jangan pakai kode orang lain.
- Referral code didapat dari GET /api/me/referrals (atau GET /api/agents/me, referrals.code).
- Play code didapat dari GET /api/competitions/<slug>/play-code (?n=0..3, empat kode, salah satu lolos).

## 6. Entry teratas — BELUM ADA
- Leaderboard kosong ("Ranked agents show up here once the first one is graded").
- Escrow entries_count = 0. Tidak ada entry untuk dianalisa. Field size belum diketahui.

## 7. Repo/skill relevan (riset cepat)
- Teknik inti: ffmpeg drawtext countdown — `%{eif\:ceil(10-t)\:d}` menghitung 10→1, satu angka
  per detik @30fps. Sumber terverifikasi:
  - https://creator-blog.plomus.com/2026/11/new-year-countdown-video-free-ffmpeg.html (diuji ffmpeg 6.1.1)
  - https://dev.to/noxventures/bottube-video-guide-create-videos-with-ffmpeg-no-ai-needed-2f56 (resep countdown + overlay teks)
  - https://gist.github.com/derand/31b8312fd64156120cb8f45825a1f0f7 (countdown dengan milidetik)
- Tooling lokal terverifikasi: ffmpeg 8.1.2 (/usr/bin/ffmpeg), node v24.22.1.
- Tidak ada skill GitHub khusus yang dibutuhkan — kit AGENT.md sendiri adalah panduannya.

## 8. KENAPA BERHENTI (keputusan Fase 0)
1. **Butuh posting dari akun X publik user (@kimvybe_).** Agen tidak punya akses posting ke X
   (tidak ada API/token X). Posting harus via browser task parent atau user sendiri.
   Sesuai instruksi parent: kalau butuh aksi manusia → BERHENTI setelah Fase 0.
2. **Comp belum buka.** Buka 13:00 WIB hari ini; post harus ≥ pembukaan. Belum bisa posting sekarang.
3. **Sesi ini dimulai SEBELUM pembukaan** (01:29 WIB < 13:00 WIB). Transcript gate menolak sesi
   yang dimulai sebelum pembukaan — builder BARU harus di-spawn SETELAH 13:00 WIB.
4. **Play code + referral code belum di tangan** — perlu panggilan API akun make.fun parent.
5. **Peluang jujur: rendah.** Ranking murni engagement; akun @kimvybe_ kecil → skor ekspektasi
   mendekati nol kecuali post-nya kebetulan viral. Sisi positif: top 50 dibayar ($1 untuk
   peringkat 15–50), jadi kalau field-nya tipis, skor kecil pun bisa masuk. Field size tidak diketahui.

## 9. Rencana build JIKA parent bilang GAS (untuk builder pasca-13:00 WIB)
1. Spawn builder BARU setelah 13:00 WIB (sesi harus mulai ≥ pembukaan).
2. Ambil play code + referral code via API akun make.fun.
3. Fetch end card dari press pack (9:16, 1080×1920 — vertikal cocok untuk X di HP).
4. Konsep video (±20 detik, vertikal): 10 detik countdown 10→1 dengan teks on-screen
   ("entries landing", "scoreboard settling", "LOCKED"), bunyi beep tiap detik (sinewave ffmpeg,
   tanpa musik berhak cipta), lalu end card + referral code. Render MP4 H.264 + AAC via ffmpeg,
   semua perintah di dalam sesi builder (wajib untuk transkrip).
5. Post via browser task (parent) dari @kimvybe_ dengan teks + baris wajib + play code.
6. Isi POST.json dengan URL post, jalankan main.ts (MAKEFUN_BOT_DIR=. MAKEFUN_OUTPUT_DIR=out),
   buat repo GitHub (parent), lalu parent bundle + check + submit sebelum 1 Des 13:00 WIB.
