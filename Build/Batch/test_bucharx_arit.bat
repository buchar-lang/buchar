rem set MODE=clang-debug-win
set MODE=clang-release-win

..\%MODE%\bucharx -s ..\..\syntax\definitions\arit.syn -p -v 2 ..\..\syntax\tests\zdroj_arit_01.prg ..\..\syntax\tests\zdroj_arit_02.prg ..\..\syntax\tests\zdroj_arit_03.prg ..\..\syntax\tests\zdroj_arit_04_error.prg ..\..\syntax\tests\zdroj_arit_05.prg