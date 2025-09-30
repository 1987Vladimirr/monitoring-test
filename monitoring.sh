#!/bin/bash
LOG_FILE=/var/log/monitoring.log

log() {
    echo "$(date '+%Y-%m-%d %H:%M:%S') - $1" >> $LOG_FILE
}

check_process() {
    if pgrep -x test > /dev/null; 
    then
        log "'test' запущен."
        if curl -s --head --fail https://test.com/monitoring/test/api > /dev/null; 
        then
            log "API доступен"
        else
            log "API недоступен"
        fi
    else
        
        :
    fi
}

check_process
