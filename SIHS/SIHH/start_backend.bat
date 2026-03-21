@echo off
echo Starting Backend Server using Windows Python launcher...
cd /d %~dp0
py backend\plant_diagnosis_api.py
