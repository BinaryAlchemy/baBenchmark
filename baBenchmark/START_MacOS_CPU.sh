#!/bin/bash

baseDir="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
echo baseDir is $baseDir

export binRoot="${baseDir}/mac"
export AppendRandomName="$1"
export PrependHostName="$2"
export AppendHostName="$3"

chmod -R +x "${baseDir}/mac/rrBin"


rm -f "${TMPDIR}rrBench-CPU.sh"
"${baseDir}/mac/rrBin/baConvertEnvFile.app/Contents/MacOS/baConvertEnvFile"  "${baseDir}/test-CPU.rrEnv" "${TMPDIR}rrBench-CPU.sh" -shebang -zsh -noPipeEcho
chmod 777 "${TMPDIR}rrBench-CPU.sh"
source  "${TMPDIR}rrBench-CPU.sh"
rm -f "${TMPDIR}rrBench-CPU.sh"

export RandStr=
