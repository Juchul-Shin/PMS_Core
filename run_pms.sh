#!/bin/bash
# macOS / Linux용 PMS 실행 스크립트 (run_pms.bat의 macOS 대응 버전)
# 자동화: launchd(macOS)에 등록하거나 crontab에 추가하여 사용
#   예) crontab -e 에서 아래 줄 추가 (평일 오후 4시 실행):
#   0 16 * * 1-6 /bin/bash $HOME/PMS_Core/run_pms.sh

# 일요일(0)이면 실행하지 않음
DOW=$(date +%w)   # 0=일요일, 1=월요일, ..., 6=토요일
if [ "$DOW" -eq 0 ]; then
    echo "[PMS] Today is Sunday. Skip batch execution."
    exit 0
fi

# 실행 신호 환경변수 설정
export PMS_BATCH_RUN=1
export PMS_HOME="${PMS_HOME:-$HOME/PMS_Core}"

# PMS 실행 + 로그 저장
Rscript "$PMS_HOME/pms_main.R" > "$PMS_HOME/pms_main.log" 2>&1

exit 0
