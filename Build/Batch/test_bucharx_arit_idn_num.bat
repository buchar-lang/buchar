rem set MODE=clang-debug-win
set MODE=clang-release-win

..\%MODE%\bucharx -s ..\..\syntax\definitions\arit_idn_num.syn -p -v 0 ..\..\syntax\tests\zdroj_arit_idn_num_01.prg ..\..\syntax\tests\zdroj_arit_idn_num_02.prg ..\..\syntax\tests\zdroj_arit_idn_num_03.prg ..\..\syntax\tests\zdroj_arit_idn_num_04.prg