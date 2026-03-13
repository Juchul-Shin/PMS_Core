#!/bin/bash
# macOS / Linux용 Gemini AI 이메일 발송 스크립트 (run_ai_email.bat의 macOS 대응 버전)
# 자동화: launchd(macOS)에 등록하거나 crontab에 추가하여 사용
#   예) crontab -e 에서 아래 줄 추가 (평일 오후 4시 30분 실행):
#   30 16 * * 1-6 /bin/bash $HOME/PMS_Core/run_ai_email.sh

# 일요일(0)이면 실행하지 않음
DOW=$(date +%w)   # 0=일요일, 6=토요일
if [ "$DOW" -eq 0 ]; then
    echo "[PMS] Sunday detected. Skip gemini mail runner."
    exit 0
fi

export PMS_HOME="${PMS_HOME:-$HOME/PMS_Core}"

LOGDIR="$PMS_HOME/log"
mkdir -p "$LOGDIR"

TIMESTAMP=$(date +"%Y%m%d_%H%M%S")
LOGFILE="$LOGDIR/gemini_ai_email_${TIMESTAMP}.log"

echo "=============================================" >> "$LOGFILE"
echo "START : $(date)"                              >> "$LOGFILE"
echo "SCRIPT: $PMS_HOME/gemini_ai_email.R"         >> "$LOGFILE"
echo "=============================================" >> "$LOGFILE"

Rscript "$PMS_HOME/gemini_ai_email.R" >> "$LOGFILE" 2>&1
EXITCODE=$?

echo "END   : $(date)" >> "$LOGFILE"
echo "EXIT  : $EXITCODE" >> "$LOGFILE"

exit $EXITCODE
