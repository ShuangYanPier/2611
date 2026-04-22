*** Variables ***
${TEST_DATE}    ${EMPTY}
${TARGET_SYSTEM}    Windows 11 Home Chinese Edition
${TARGET_HOSTNAME}    ${EMPTY}
${TEST_ENVIRONMENT}    Local Security Test

${HIGH_RISK_PORTS}    21, 22, 23, 135, 139, 445, 3389, 5900
${MAX_ADMIN_ACCOUNTS}    3
${RECENT_HOTFIX_DAYS}    90
${MIN_RECENT_HOTFIXES}    2

${OUTPUT_DIR}    ${CURDIR}/../output
${REPORT_DIR}    ${CURDIR}/../output/reports
${LOG_DIR}    ${CURDIR}/../output/logs
