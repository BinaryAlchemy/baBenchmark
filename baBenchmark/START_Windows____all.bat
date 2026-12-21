@prompt $T$g
set baseDir=%~dp0
echo baseDir is %baseDir%
set "binRoot=%baseDir%win"
set "AppendRandomName=%1"
set "PrependHostName=%2"
set "AppendHostName=%3"

echo %time%
"%baseDir%win\rrBin\baConvertEnvFile.exe"  "%baseDir%test-CPU_singleCore.rrEnv" "%TEMP%\rrBench-CPUSingle.bat" -noPipeEcho
call  %TEMP%\rrBench-CPUSingle.bat
echo %time%
del %TEMP%\rrBench-CPUSingle.bat

echo %time%
"%baseDir%win\rrBin\baConvertEnvFile.exe"  "%baseDir%test-CPU.rrEnv" "%TEMP%\rrBench-CPU.bat" -noPipeEcho
call  %TEMP%\rrBench-CPU.bat
echo %time%
del %TEMP%\rrBench-CPU.bat


echo %time%
"%baseDir%win\rrBin\baConvertEnvFile.exe"  "%baseDir%test-GPU.rrEnv" "%TEMP%\rrBench-GPU.bat" -noPipeEcho
call  %TEMP%\rrBench-GPU.bat
echo %time%
del %TEMP%\rrBench-GPU.bat

set RandStr=

rem shutdown /s
rem pause