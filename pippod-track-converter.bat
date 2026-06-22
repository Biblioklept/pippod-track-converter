@echo off
setlocal enabledelayedexpansion

for /r "%~dp0" %%F in (*.flac) do (
    echo Converting: %%F

    ffmpeg -y ^
        -i "%%F" ^
        -ar 44100 ^
        -sample_fmt s16 ^
        -codec:a libmp3lame ^
        -q:a 2 ^
        "%%~dpnF.mp3"
)

echo Done.
pause