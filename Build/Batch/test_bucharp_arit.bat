rem set MODE=clang-debug-win
set MODE=clang-release-win

..\%MODE%\bucharp -s ..\..\syntax\definitions\arit.syn -p -c -v 0 ..\..\syntax\tests\zdroj_arit_01.prg ..\..\syntax\tests\zdroj_arit_02.prg ..\..\syntax\tests\zdroj_arit_03.prg ..\..\syntax\tests\zdroj_arit_04_error.prg ..\..\syntax\tests\zdroj_arit_05.prg