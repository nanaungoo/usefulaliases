# ---------- Navigation ----------
alias ..='cd ..'                 # go up 1 directory
alias ...='cd ../..'             # go up 2 directories
alias home='cd ~'                # go to home
alias sd='cd /sdcard'            # go to storage

# ---------- Listing ----------
alias l='ls'                     # basic list
alias ll='ls -la'                # list all (long)
alias la='ls -A'                 # list hidden (no . ..)
alias lsd='ls -l /sdcard'        # list storage

# ---------- System ----------
alias update='pkg update && pkg upgrade -y'   # update system
alias install='pkg install'                   # install package
alias remove='pkg uninstall'                  # remove package
alias search='pkg search'                     # search package

# ---------- Git ----------
alias gs='git status'           # git status
alias ga='git add .'            # add all changes
alias gc='git commit -m'        # commit with message
alias gp='git push'             # push repo
alias gl='git pull'             # pull repo

# ---------- File ops ----------
alias cp='cp -i'                # safe copy
alias mv='mv -i'                # safe move
alias rm='rm -i'                # safe delete

# ---------- Shortcuts ----------
alias cls='clear'               # clear screen
alias q='exit'                  # exit terminal

# ---------- Ubuntu  ----------
#alias cp='cp -i'                # safe copy
alias ubuntu='proot-distro login ubuntu'	# login proot Ubuntu

# ---------- Functions ----------
extract() {                     # extract archives
  case $1 in
    *.zip) unzip "$1" ;;
    *.tar.gz) tar -xzf "$1" ;;
    *.tar) tar -xf "$1" ;;
    *) echo "Unsupported file" ;;
  esac
}

mkcd() {                        # make + cd
  mkdir -p "$1" && cd "$1"
}

backup() {                      # backup to storage
  cp -r "$1" /sdcard/backup/
  echo "Backup → /sdcard/backup/"
}

serve() {                       # local server
  python3 -m http.server ${1:-8000}
}

# ---------- yt-dlp ----------

alias yt='yt-dlp'                                   # base command

# --- Subtitles (English) ---
alias ytsrt='yt-dlp --write-subs --sub-langs en --convert-subs srt'  
# video + English subs (SRT)

alias ytauto='yt-dlp --write-auto-subs --sub-langs en --convert-subs srt'  
# auto English subs (fallback)

alias ytsuball='yt-dlp --write-subs --all-subs --convert-subs srt'  
# all subtitles (SRT)

alias ytnosub='yt-dlp --no-write-subs'  
# no subtitles

# --- Video / Audio ---
alias ytbest='yt-dlp -f bestvideo+bestaudio --merge-output-format mp4 --write-subs --sub-langs en --convert-subs srt'  
# best quality + subs

alias ytmp4='yt-dlp -f mp4'  
# force mp4

alias yt720='yt-dlp -f "bestvideo[height<=720]+bestaudio/best[height<=720]"'  
# max 720p

alias yt1080='yt-dlp -f "bestvideo[height<=1080]+bestaudio/best[height<=1080]"'  
# max 1080p

alias ytaudio='yt-dlp -x --audio-format mp3 --write-subs --sub-langs en --convert-subs srt'  
# mp3 + subs

# --- Playlist / Output ---
alias ytplaylist='yt-dlp -o "%(playlist)s/%(title)s.%(ext)s"'  
# playlist → folder

alias ytnoplaylist='yt-dlp --no-playlist'  
# single video only

alias ytn='yt-dlp -o "%(title)s.%(ext)s"'  
# clean filename

alias ytsafe='yt-dlp --restrict-filenames'  
# safe filenames

# --- Utilities ---
alias ytinfo='yt-dlp -F'  
# list formats

alias yttitle='yt-dlp --get-title'  
# get title

alias ytdur='yt-dlp --get-duration'  
# get duration

alias ytthumb='yt-dlp --write-thumbnail --skip-download'  
# thumbnail only

alias ytretry='yt-dlp -R 10 --fragment-retries 10'  
# retry downloads

alias ytspeed='yt-dlp --limit-rate 1M'  
# limit speed

alias ytcut='yt-dlp --download-sections "*00:00:00-00:01:00"'  
# download first 1 min

# --- Subtitles Embed / Burn ---
alias ytembed='yt-dlp --write-subs --sub-langs en --embed-subs'  
# embed English subs (soft)

alias ytburn='yt-dlp --write-auto-subs --sub-langs en --convert-subs srt --embed-subs --recode-video mp4'  
# auto subs embedded (soft)

alias ytburnforce='yt-dlp --write-auto-subs --sub-langs en --convert-subs srt --postprocessor-args "-vf subtitles=%(filepath)s.en.srt" --recode-video mp4'  
# hardcoded subtitles (always visible)

alias ytburnbest='yt-dlp -f bestvideo+bestaudio --write-auto-subs --sub-langs en --convert-subs srt --embed-subs --merge-output-format mp4'  
# best quality + embedded subs

alias ytburnclean='yt-dlp --write-auto-subs --sub-langs en --convert-subs srt --embed-subs --recode-video mp4 --embed-metadata --embed-thumbnail'  
# subs + metadata + thumbnail

# ---------- yt-dlp (subs only) ----------

alias ytsrtonly='yt-dlp --skip-download --write-subs --sub-langs en --convert-subs srt'  
# official English subtitles only (SRT)

alias ytautosrtonly='yt-dlp --skip-download --write-auto-subs --sub-langs en --convert-subs srt'  
# auto-generated English subtitles only (SRT)

alias ytsrtallonly='yt-dlp --skip-download --write-subs --all-subs --convert-subs srt'  
# all subtitles only (SRT)

alias srt='yt-dlp --skip-download --write-subs --write-auto-subs --sub-langs en --convert-subs srt'  
# try official first, fallback to auto (recommended)

#Move to predefied folder
# ---------- Move tools ----------
# ---------- Move tools ----------
mvsrt() {  # move only non-hidden files
  DEST="/data/data/com.termux/files/home/srt/data/input/single"

  mkdir -p "$DEST"
  shopt -s nullglob   # no dotglob  excludes hidden files

  for f in *; do
    [ -f "$f" ] || continue
    mv -i -- "$f" "$DEST"
  done

  shopt -u nullglob
}
#SRT Translater 

#alias strrun='udocker run -t -i -v /data/data/com.termux/files/home/srt/data:/app/data -v /data/data/com.termux/files/home/srt/.env:/app/.env translator'

# ---------- udocker ----------

#srtrun() {  # cd into srt then run container
 # cd ~/srt || return

 # udocker run -t -i \
   # -v ~/srt/data:/app/data \
   # -v ~/srt/.env:/app/.env \
   # translator
#}

# ---------- SRT runner ----------
srtrun() {  # cd  pull  run
  cd ~/srt || return

  git pull || return

  cargo run --release
}

# ---------- Move SRT output ----------
mvsd() {  # move files from srt output  sdcard
  SRC=~/srt/data/output
  DEST=/sdcard/termux/srt

  mkdir -p "$DEST"
  shopt -s nullglob

  for f in "$SRC"/*; do
    [ -f "$f" ] || continue
    mv -i -- "$f" "$DEST"
  done

  shopt -u nullglob
}
# ----------nano ~/.bash_aliases ----------
# ----------source ~/.bashrc ----------
