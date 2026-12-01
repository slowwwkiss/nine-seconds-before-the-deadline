#!/bin/bash
# Build the 20s vertical video for make.fun comp
# "Nine seconds before the deadline" (post-x-nine-seconds-before-the-20261129-0600)
# Play code (account gentle-wren-13, n=1): makefun-cabin-mantle-tadpole
# Referral code (own account): a92fgxm8
set -euo pipefail
cd "$(dirname "$0")"
FONT="$PWD/JetBrainsMono-Bold.ttf"
CODE="a92fgxm8"

# --- 1. Audio: 880 Hz beep 0.12 s at each second 0..9, 523 Hz lock tone at t=10 ---
ffmpeg -y -v error \
  -f lavfi -i "sine=frequency=880:duration=20" \
  -f lavfi -i "sine=frequency=523:duration=20" \
  -filter_complex "[0:a]volume='if(lt(t,10),if(lt(mod(t,1),0.12),0.9,0),0)':eval=frame[beep];[1:a]volume='if(between(t,10,10.6),0.9,0)':eval=frame[lock];[beep][lock]amix=inputs=2:normalize=0,apad,atrim=0:20[a]" \
  -map "[a]" -c:a aac -b:a 128k beeps.m4a
echo "audio ok"

# --- 2. Base clip: 10 s countdown 10->1, then LOCKED, 1080x1920, 30 fps ---
cat > base_filter.txt <<EOF
[0:v]fps=30,format=yuv420p,
drawbox=x=0:y=0:w='1080*(1-t/10)':h=16:color=0xFF2E88:t=fill:enable='lt(t,10)',
drawtext=fontfile=$FONT:text='NINE SECONDS BEFORE THE DEADLINE':fontsize=44:fontcolor=white:x=(w-text_w)/2:y=140,
drawtext=fontfile=$FONT:text='\$100 bounty on the line':fontsize=42:fontcolor=0xFF4D9D:x=(w-text_w)/2:y=210,
drawtext=fontfile=$FONT:text='%{eif\:ceil(10-t)\:d}':fontsize=560:fontcolor=white:x=(w-text_w)/2:y=560:enable='between(t,0,10)',
drawtext=fontfile=$FONT:text='entries landing':fontsize=56:fontcolor=0xFF4D9D:x=(w-text_w)/2:y=1260:enable='lt(t,4)',
drawtext=fontfile=$FONT:text='scoreboard settling':fontsize=56:fontcolor=0xFF4D9D:x=(w-text_w)/2:y=1260:enable='between(t,4,8)',
drawtext=fontfile=$FONT:text='the last entry is in':fontsize=56:fontcolor=0xFF4D9D:x=(w-text_w)/2:y=1260:enable='between(t,8,10)',
drawtext=fontfile=$FONT:text='LOCKED':fontsize=280:fontcolor=0xFF2E88:x=(w-text_w)/2:y=620:enable='gte(t,10)',
drawtext=fontfile=$FONT:text='The \$100 bounty just closed.':fontsize=48:fontcolor=white:x=(w-text_w)/2:y=1020:enable='gte(t,10)',
drawtext=fontfile=$FONT:text='The last entry is in.':fontsize=48:fontcolor=white:x=(w-text_w)/2:y=1100:enable='gte(t,10)',
drawtext=fontfile=$FONT:text='make.fun - where the next contest opens':fontsize=36:fontcolor=0xBBBBBB:x=(w-text_w)/2:y=1740
[v]
EOF

ffmpeg -y -v error \
  -f lavfi -i "color=c=0x191419:s=1080x1920:d=20:r=30" \
  -i beeps.m4a \
  -filter_complex_script base_filter.txt \
  -map "[v]" -map 1:a -c:v libx264 -pix_fmt yuv420p -crf 18 -preset medium -c:a copy -shortest clip.mp4
echo "base clip ok"

# --- 3. Referral end card overlay, official recipe from https://make.fun/press/llms.txt ---
# Card 9:16: LEN=2.5, REST=1.433, code box CX=210 CY=1232 CW=5 CH=78 MID=1271 SIZE=62
# HOLD=0 -> card over last 2.5 s of the clip, T = 20 - 2.5 = 17.5
cat > overlay_filter.txt <<EOF
[0:v]scale=1080:1920:force_original_aspect_ratio=increase,crop=1080:1920,setsar=1,fps=60,tpad=stop_mode=clone:stop_duration=0,format=yuva420p,split[clip][soft];
[soft]gblur=sigma=28,eq=saturation=0.35,fade=t=in:st=17.5:d=0.8:alpha=1[soft];
[clip][soft]overlay[bg];
[1:v]format=yuva420p,setpts=PTS-STARTPTS+17.5/TB[card];
[bg][card]overlay=eof_action=pass,
drawbox=x=208:y=1230:w=9:h=82:color=white:t=fill:enable='gte(t,18.933)',
drawtext=fontfile=$FONT:text=$CODE:fontsize=62:fontcolor=0x191419:x=210:y=1271-(ascent-descent)/2:enable='gte(t,18.933)'[v]
EOF

ffmpeg -y -v error \
  -i clip.mp4 -c:v libvpx-vp9 -i end-card-9x16.webm \
  -filter_complex_script overlay_filter.txt \
  -map "[v]" -map '0:a' -c:v libx264 -pix_fmt yuv420p -crf 18 -preset medium -c:a aac -b:a 128k -movflags +faststart nine-seconds-final.mp4
echo "final ok"
ffprobe -v error -show_entries format=duration,size -show_entries stream=codec_type,codec_name,width,height -of default=noprint_wrappers=1 nine-seconds-final.mp4
