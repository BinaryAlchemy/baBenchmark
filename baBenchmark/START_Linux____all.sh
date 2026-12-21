#!/bin/bash

baseDir="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
echo baseDir is $baseDir

export binRoot="${baseDir}/lnx"
export AppendRandomName="$1"
export PrependHostName="$2"
export AppendHostName="$3"


chmod +x -R "${baseDir}/lnx/rrBin"


rm -f /tmp/rrBench-CPUSingle.sh
"${baseDir}/lnx/rrBin/baConvertEnvFile"  "${baseDir}/test-CPU_singleCore.rrEnv" "/tmp/rrBench-CPUSingle.sh" -shebang -bash -noPipeEcho
chmod 777 /tmp/rrBench-CPUSingle.sh
source  /tmp/rrBench-CPUSingle.sh
rm -f /tmp/rrBench-CPUSingle.sh

rm -f /tmp/rrBench-CPU.sh
"${baseDir}/lnx/rrBin/baConvertEnvFile"  "${baseDir}/test-CPU.rrEnv" "/tmp/rrBench-CPU.sh" -shebang -bash -noPipeEcho
chmod 777 /tmp/rrBench-CPU.sh
source  /tmp/rrBench-CPU.sh
rm -f /tmp/rrBench-CPU.sh

rm -f /tmp/rrBench-GPU.sh
"${baseDir}/lnx/rrBin/baConvertEnvFile"  "${baseDir}/test-GPU.rrEnv" "/tmp/rrBench-GPU.sh" -shebang -bash -noPipeEcho
chmod 777 /tmp/rrBench-GPU.sh
source  /tmp/rrBench-GPU.sh
rm -f /tmp/rrBench-GPU.sh


export RandStr=
