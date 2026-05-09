@echo off
echo ==============================
echo Start Robot Framework Tests
echo ==============================

robot -d reports --exclude screenshot tests

echo ==============================
echo Test Finished
echo ==============================

pause