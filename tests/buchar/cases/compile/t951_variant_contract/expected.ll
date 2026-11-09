; ModuleID = 'bucle-module'
source_filename = "bucle-module"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.BucleArcTypeDesc = type { ptr, i64, ptr, ptr, ptr, ptr }
%"struct.bucle_libm_rt::fputil::DyadicFloat" = type { %"struct.bucle_libm_rt::Sign", i32, %"struct.bucle_libm_rt::BigInt" }
%"struct.bucle_libm_rt::Sign" = type { i8 }
%"struct.bucle_libm_rt::BigInt" = type { %"struct.bucle_libm_rt::cpp::array" }
%"struct.bucle_libm_rt::cpp::array" = type { [2 x i64] }
%"struct.bucle_libm_rt::fputil::TripleDouble" = type { double, double, double }
%"struct.bucle_libm_rt::math::log_range_reduction_internal::LogRR" = type { [128 x %"struct.bucle_libm_rt::fputil::DyadicFloat"], [193 x %"struct.bucle_libm_rt::fputil::DyadicFloat"], [161 x %"struct.bucle_libm_rt::fputil::DyadicFloat"], [130 x %"struct.bucle_libm_rt::fputil::DyadicFloat"] }
%"struct.bucle_libm_rt::math::range_reduction_double_internal::LargeRangeReduction" = type { i32, double, double, double, { double, double } }
%"struct.bucle_libm_rt::internal::DigitBuffer.18" = type { [32 x i8], i64 }
%"struct.bucle_libm_rt::BigInt.20" = type { %"struct.bucle_libm_rt::cpp::array.21" }
%"struct.bucle_libm_rt::cpp::array.21" = type { [4 x i64] }

$bucle_arc_registry = comdat any

$bucle_arc_count = comdat any

@__bucle.src.13.default_value = global { i64, [2 x i64] } zeroinitializer
@__bucle.src.5.value = global { i64, [2 x i64] } zeroinitializer
@__bucle.src.9.int_value = global { i64, [2 x i64] } zeroinitializer
@__bucle.src.11.float_value = global { i64, [2 x i64] } zeroinitializer
@__bucle.src.13.complex_value = global { i64, [2 x i64] } zeroinitializer
@__bucle.src.12.string_value = global { i64, [2 x i64] } zeroinitializer
@__bucle.src.4.copy = global { i64, [2 x i64] } zeroinitializer
@__bucle.src.11.transitions = global { i64, [2 x i64] } zeroinitializer
@__bucle.src.8.returned = global { i64, [2 x i64] } zeroinitializer
@__bucle.src.12.record_value = global { { i64, [2 x i64] } } zeroinitializer
@__bucle.src.11.tuple_value = local_unnamed_addr global { { i64, [2 x i64] }, i64 } zeroinitializer
@__bucle.src.13.tuple_payload = global { i64, [2 x i64] } zeroinitializer
@__bucle.src.12.tuple_number = local_unnamed_addr global i64 0
@__bucle.src.6.values = global [4 x { i64, [2 x i64] }] zeroinitializer
@__bucle.src.5.items = local_unnamed_addr global ptr null
@__bucle.src.6.target = local_unnamed_addr global { i64, [2 x i64] } zeroinitializer
@.str.lit.223 = private unnamed_addr constant [6 x i8] c"hello\00", align 1
@.str.lit.277 = private unnamed_addr constant [6 x i8] c"again\00", align 1
@.str.lit.293 = private unnamed_addr constant [5 x i8] c"last\00", align 1
@.str.lit.345 = private unnamed_addr constant [6 x i8] c"seven\00", align 1
@.str.lit.380 = private unnamed_addr constant [7 x i8] c"twelve\00", align 1
@.str.lit.401 = private unnamed_addr constant [8 x i8] c"fifteen\00", align 1
@.str.lit.456 = private unnamed_addr constant [7 x i8] c"record\00", align 1
@.str.lit.486 = private unnamed_addr constant [6 x i8] c"tuple\00", align 1
@.str.lit.581 = private unnamed_addr constant [6 x i8] c"array\00", align 1
@.str.lit.672 = private unnamed_addr constant [5 x i8] c"tail\00", align 1
@.str.lit.441 = private unnamed_addr constant [9 x i8] c"fallback\00", align 1
@.str.lit.437 = private unnamed_addr constant [11 x i8] c"unexpected\00", align 1
@.str.3 = private unnamed_addr constant [5 x i8] c"true\00", align 1
@.str.4 = private unnamed_addr constant [6 x i8] c"false\00", align 1
@.str.1.41 = private unnamed_addr constant [3 x i8] c"%g\00", align 1
@.str.2.42 = private unnamed_addr constant [4 x i8] c"%+g\00", align 1
@kBucharStringTypeId = internal unnamed_addr global i32 0, align 4
@kBucharStringDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str.6.77, i64 24, ptr @buchar_string_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str.71 = private unnamed_addr constant [31 x i8] c"runtime error: variant holds '\00", align 1
@.str.1.72 = private unnamed_addr constant [14 x i8] c"', expected '\00", align 1
@.str.3.74 = private unnamed_addr constant [4 x i8] c"int\00", align 1
@.str.4.75 = private unnamed_addr constant [6 x i8] c"float\00", align 1
@.str.5.76 = private unnamed_addr constant [8 x i8] c"complex\00", align 1
@.str.6.77 = private unnamed_addr constant [7 x i8] c"string\00", align 1
@.str.7.78 = private unnamed_addr constant [10 x i8] c"<invalid>\00", align 1
@switch.table.variant_type_name = private unnamed_addr constant [4 x ptr] [ptr @.str.3.74, ptr @.str.4.75, ptr @.str.5.76, ptr @.str.6.77], align 8
@.str.3.97 = private unnamed_addr constant [19 x i8] c" out of range [0, \00", align 1
@kBucharListTypeId = internal unnamed_addr global i32 0, align 4
@kBucharListDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str.7.101, i64 40, ptr @buchar_list_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str.7.101 = private unnamed_addr constant [5 x i8] c"list\00", align 1
@.str.8.102 = private unnamed_addr constant [12 x i8] c"list index \00", align 1
@.str.23.117 = private unnamed_addr constant [13 x i8] c"list.reserve\00", align 1
@_ZN13bucle_libm_rt4math31range_reduction_double_internal17SIN_K_PI_OVER_128E = internal unnamed_addr constant [256 x { double, double }] [{ double, double } zeroinitializer, { double, double } { double 0xBBFB1D63091A0130, double 0x3F992155F7A3667E }, { double, double } { double 0xBC2912BD0D569A90, double 0x3FA91F65F10DD814 }, { double, double } { double 0xBC49A088A8BF6B2C, double 0x3FB2D52092CE19F6 }, { double, double } { double 0xBC3E2718D26ED688, double 0x3FB917A6BC29B42C }, { double, double } { double 0x3C4A2704729AE56D, double 0x3FBF564E56A9730E }, { double, double } { double 0x3C513000A89A11E0, double 0x3FC2C8106E8E613A }, { double, double } { double 0x3C6531FF779DDAC6, double 0x3FC5E214448B3FC6 }, { double, double } { double 0xBC626D19B9FF8D82, double 0x3FC8F8B83C69A60B }, { double, double } { double 0xBC1AF1439E521935, double 0x3FCC0B826A7E4F63 }, { double, double } { double 0xBC642DEEF11DA2C4, double 0x3FCF19F97B215F1B }, { double, double } { double 0x3C7824C20AB7AA9A, double 0x3FD111D262B1F677 }, { double, double } { double 0xBC75D28DA2C4612D, double 0x3FD294062ED59F06 }, { double, double } { double 0x3C70C97C4AFA2518, double 0x3FD4135C94176601 }, { double, double } { double 0xBC1EFDC0D58CF620, double 0x3FD58F9A75AB1FDD }, { double, double } { double 0xBC744B19E0864C5D, double 0x3FD7088530FA459F }, { double, double } { double 0xBC672CEDD3D5A610, double 0x3FD87DE2A6AEA963 }, { double, double } { double 0x3C66DA81290BDBAB, double 0x3FD9EF7943A8ED8A }, { double, double } { double 0x3C65B362CB974183, double 0x3FDB5D1009E15CC0 }, { double, double } { double 0x3C56850E59C37F8F, double 0x3FDCC66E9931C45E }, { double, double } { double 0x3C5E0D891D3C6841, double 0x3FDE2B5D3806F63B }, { double, double } { double 0xBC32EC1FC1B776B8, double 0x3FDF8BA4DBF89ABA }, { double, double } { double 0xBC8A5A014347406C, double 0x3FE073879922FFEE }, { double, double } { double 0xBC8EF23B69ABE4F1, double 0x3FE11EB3541B4B23 }, { double, double } { double 0x3C8B25DD267F6600, double 0x3FE1C73B39AE68C8 }, { double, double } { double 0xBC85DA743EF3770C, double 0x3FE26D054CDD12DF }, { double, double } { double 0xBC6EFCC626F74A6F, double 0x3FE30FF7FCE17035 }, { double, double } { double 0x3C7E3E25E3954964, double 0x3FE3AFFA292050B9 }, { double, double } { double 0x3C68076A2CFDC6B3, double 0x3FE44CF325091DD6 }, { double, double } { double 0x3C63C293EDCEB327, double 0x3FE4E6CABBE3E5E9 }, { double, double } { double 0xBC875720992BFBB2, double 0x3FE57D69348CECA0 }, { double, double } { double 0xBC7251B352FF2A37, double 0x3FE610B7551D2CDF }, { double, double } { double 0xBC8BDD3413B26456, double 0x3FE6A09E667F3BCD }, { double, double } { double 0x3C80D4EF0F1D915C, double 0x3FE72D0837EFFF96 }, { double, double } { double 0xBC70F537ACDF0AD7, double 0x3FE7B5DF226AAFAF }, { double, double } { double 0xBC76F420F8EA3475, double 0x3FE83B0E0BFF976E }, { double, double } { double 0xBC82C5E12ED1336D, double 0x3FE8BC806B151741 }, { double, double } { double 0x3C83D419A920DF0B, double 0x3FE93A22499263FB }, { double, double } { double 0xBC830EE286712474, double 0x3FE9B3E047F38741 }, { double, double } { double 0xBC7128BB015DF175, double 0x3FEA29A7A0462782 }, { double, double } { double 0x3C39F630E8B6DAC8, double 0x3FEA9B66290EA1A3 }, { double, double } { double 0xBC8926DA300FFCCE, double 0x3FEB090A58150200 }, { double, double } { double 0xBC8BC69F324E6D61, double 0x3FEB728345196E3E }, { double, double } { double 0xBC8825A732AC700A, double 0x3FEBD7C0AC6F952A }, { double, double } { double 0xBC76E0B1757C8D07, double 0x3FEC38B2F180BDB1 }, { double, double } { double 0xBC52FB761E946603, double 0x3FEC954B213411F5 }, { double, double } { double 0xBC5E7B6BB5AB58AE, double 0x3FECED7AF43CC773 }, { double, double } { double 0xBC84EF5295D25AF2, double 0x3FED4134D14DC93A }, { double, double } { double 0x3C7457E610231AC2, double 0x3FED906BCF328D46 }, { double, double } { double 0x3C883C37C6107DB3, double 0x3FEDDB13B6CCC23C }, { double, double } { double 0xBC8014C76C126527, double 0x3FEE212104F686E5 }, { double, double } { double 0xBC616B56F2847754, double 0x3FEE6288EC48E112 }, { double, double } { double 0x3C8760B1E2E3F81E, double 0x3FEE9F4156C62DDA }, { double, double } { double 0x3C7E82C791F59CC2, double 0x3FEED740E7684963 }, { double, double } { double 0x3C752C7ADC6B4989, double 0x3FEF0A7EFB9230D7 }, { double, double } { double 0xBC7D7BAFB51F72E6, double 0x3FEF38F3AC64E589 }, { double, double } { double 0x3C7562172A361FD3, double 0x3FEF6297CFF75CB0 }, { double, double } { double 0x3C7AB256778FFCB6, double 0x3FEF8764FA714BA9 }, { double, double } { double 0xBC87A0A8CA13571F, double 0x3FEFA7557F08A517 }, { double, double } { double 0x3C81EC8668ECACEE, double 0x3FEFC26470E19FD3 }, { double, double } { double 0xBC887DF6378811C7, double 0x3FEFD88DA3D12526 }, { double, double } { double 0x3C6521ECD0C67E35, double 0x3FEFE9CDAD01883A }, { double, double } { double 0xBC6C57BC2E24AA15, double 0x3FEFF621E3796D7E }, { double, double } { double 0xBC81354D4556E4CB, double 0x3FEFFD886084CD0D }, { double, double } { double 0.000000e+00, double 1.000000e+00 }, { double, double } { double 0xBC81354D4556E4CB, double 0x3FEFFD886084CD0D }, { double, double } { double 0xBC6C57BC2E24AA15, double 0x3FEFF621E3796D7E }, { double, double } { double 0x3C6521ECD0C67E35, double 0x3FEFE9CDAD01883A }, { double, double } { double 0xBC887DF6378811C7, double 0x3FEFD88DA3D12526 }, { double, double } { double 0x3C81EC8668ECACEE, double 0x3FEFC26470E19FD3 }, { double, double } { double 0xBC87A0A8CA13571F, double 0x3FEFA7557F08A517 }, { double, double } { double 0x3C7AB256778FFCB6, double 0x3FEF8764FA714BA9 }, { double, double } { double 0x3C7562172A361FD3, double 0x3FEF6297CFF75CB0 }, { double, double } { double 0xBC7D7BAFB51F72E6, double 0x3FEF38F3AC64E589 }, { double, double } { double 0x3C752C7ADC6B4989, double 0x3FEF0A7EFB9230D7 }, { double, double } { double 0x3C7E82C791F59CC2, double 0x3FEED740E7684963 }, { double, double } { double 0x3C8760B1E2E3F81E, double 0x3FEE9F4156C62DDA }, { double, double } { double 0xBC616B56F2847754, double 0x3FEE6288EC48E112 }, { double, double } { double 0xBC8014C76C126527, double 0x3FEE212104F686E5 }, { double, double } { double 0x3C883C37C6107DB3, double 0x3FEDDB13B6CCC23C }, { double, double } { double 0x3C7457E610231AC2, double 0x3FED906BCF328D46 }, { double, double } { double 0xBC84EF5295D25AF2, double 0x3FED4134D14DC93A }, { double, double } { double 0xBC5E7B6BB5AB58AE, double 0x3FECED7AF43CC773 }, { double, double } { double 0xBC52FB761E946603, double 0x3FEC954B213411F5 }, { double, double } { double 0xBC76E0B1757C8D07, double 0x3FEC38B2F180BDB1 }, { double, double } { double 0xBC8825A732AC700A, double 0x3FEBD7C0AC6F952A }, { double, double } { double 0xBC8BC69F324E6D61, double 0x3FEB728345196E3E }, { double, double } { double 0xBC8926DA300FFCCE, double 0x3FEB090A58150200 }, { double, double } { double 0x3C39F630E8B6DAC8, double 0x3FEA9B66290EA1A3 }, { double, double } { double 0xBC7128BB015DF175, double 0x3FEA29A7A0462782 }, { double, double } { double 0xBC830EE286712474, double 0x3FE9B3E047F38741 }, { double, double } { double 0x3C83D419A920DF0B, double 0x3FE93A22499263FB }, { double, double } { double 0xBC82C5E12ED1336D, double 0x3FE8BC806B151741 }, { double, double } { double 0xBC76F420F8EA3475, double 0x3FE83B0E0BFF976E }, { double, double } { double 0xBC70F537ACDF0AD7, double 0x3FE7B5DF226AAFAF }, { double, double } { double 0x3C80D4EF0F1D915C, double 0x3FE72D0837EFFF96 }, { double, double } { double 0xBC8BDD3413B26456, double 0x3FE6A09E667F3BCD }, { double, double } { double 0xBC7251B352FF2A37, double 0x3FE610B7551D2CDF }, { double, double } { double 0xBC875720992BFBB2, double 0x3FE57D69348CECA0 }, { double, double } { double 0x3C63C293EDCEB327, double 0x3FE4E6CABBE3E5E9 }, { double, double } { double 0x3C68076A2CFDC6B3, double 0x3FE44CF325091DD6 }, { double, double } { double 0x3C7E3E25E3954964, double 0x3FE3AFFA292050B9 }, { double, double } { double 0xBC6EFCC626F74A6F, double 0x3FE30FF7FCE17035 }, { double, double } { double 0xBC85DA743EF3770C, double 0x3FE26D054CDD12DF }, { double, double } { double 0x3C8B25DD267F6600, double 0x3FE1C73B39AE68C8 }, { double, double } { double 0xBC8EF23B69ABE4F1, double 0x3FE11EB3541B4B23 }, { double, double } { double 0xBC8A5A014347406C, double 0x3FE073879922FFEE }, { double, double } { double 0xBC32EC1FC1B776B8, double 0x3FDF8BA4DBF89ABA }, { double, double } { double 0x3C5E0D891D3C6841, double 0x3FDE2B5D3806F63B }, { double, double } { double 0x3C56850E59C37F8F, double 0x3FDCC66E9931C45E }, { double, double } { double 0x3C65B362CB974183, double 0x3FDB5D1009E15CC0 }, { double, double } { double 0x3C66DA81290BDBAB, double 0x3FD9EF7943A8ED8A }, { double, double } { double 0xBC672CEDD3D5A610, double 0x3FD87DE2A6AEA963 }, { double, double } { double 0xBC744B19E0864C5D, double 0x3FD7088530FA459F }, { double, double } { double 0xBC1EFDC0D58CF620, double 0x3FD58F9A75AB1FDD }, { double, double } { double 0x3C70C97C4AFA2518, double 0x3FD4135C94176601 }, { double, double } { double 0xBC75D28DA2C4612D, double 0x3FD294062ED59F06 }, { double, double } { double 0x3C7824C20AB7AA9A, double 0x3FD111D262B1F677 }, { double, double } { double 0xBC642DEEF11DA2C4, double 0x3FCF19F97B215F1B }, { double, double } { double 0xBC1AF1439E521935, double 0x3FCC0B826A7E4F63 }, { double, double } { double 0xBC626D19B9FF8D82, double 0x3FC8F8B83C69A60B }, { double, double } { double 0x3C6531FF779DDAC6, double 0x3FC5E214448B3FC6 }, { double, double } { double 0x3C513000A89A11E0, double 0x3FC2C8106E8E613A }, { double, double } { double 0x3C4A2704729AE56D, double 0x3FBF564E56A9730E }, { double, double } { double 0xBC3E2718D26ED688, double 0x3FB917A6BC29B42C }, { double, double } { double 0xBC49A088A8BF6B2C, double 0x3FB2D52092CE19F6 }, { double, double } { double 0xBC2912BD0D569A90, double 0x3FA91F65F10DD814 }, { double, double } { double 0xBBFB1D63091A0130, double 0x3F992155F7A3667E }, { double, double } zeroinitializer, { double, double } { double 0x3BFB1D63091A0130, double 0xBF992155F7A3667E }, { double, double } { double 0x3C2912BD0D569A90, double 0xBFA91F65F10DD814 }, { double, double } { double 0x3C49A088A8BF6B2C, double 0xBFB2D52092CE19F6 }, { double, double } { double 0x3C3E2718D26ED688, double 0xBFB917A6BC29B42C }, { double, double } { double 0xBC4A2704729AE56D, double 0xBFBF564E56A9730E }, { double, double } { double 0xBC513000A89A11E0, double 0xBFC2C8106E8E613A }, { double, double } { double 0xBC6531FF779DDAC6, double 0xBFC5E214448B3FC6 }, { double, double } { double 0x3C626D19B9FF8D82, double 0xBFC8F8B83C69A60B }, { double, double } { double 0x3C1AF1439E521935, double 0xBFCC0B826A7E4F63 }, { double, double } { double 0x3C642DEEF11DA2C4, double 0xBFCF19F97B215F1B }, { double, double } { double 0xBC7824C20AB7AA9A, double 0xBFD111D262B1F677 }, { double, double } { double 0x3C75D28DA2C4612D, double 0xBFD294062ED59F06 }, { double, double } { double 0xBC70C97C4AFA2518, double 0xBFD4135C94176601 }, { double, double } { double 0x3C1EFDC0D58CF620, double 0xBFD58F9A75AB1FDD }, { double, double } { double 0x3C744B19E0864C5D, double 0xBFD7088530FA459F }, { double, double } { double 0x3C672CEDD3D5A610, double 0xBFD87DE2A6AEA963 }, { double, double } { double 0xBC66DA81290BDBAB, double 0xBFD9EF7943A8ED8A }, { double, double } { double 0xBC65B362CB974183, double 0xBFDB5D1009E15CC0 }, { double, double } { double 0xBC56850E59C37F8F, double 0xBFDCC66E9931C45E }, { double, double } { double 0xBC5E0D891D3C6841, double 0xBFDE2B5D3806F63B }, { double, double } { double 0x3C32EC1FC1B776B8, double 0xBFDF8BA4DBF89ABA }, { double, double } { double 0x3C8A5A014347406C, double 0xBFE073879922FFEE }, { double, double } { double 0x3C8EF23B69ABE4F1, double 0xBFE11EB3541B4B23 }, { double, double } { double 0xBC8B25DD267F6600, double 0xBFE1C73B39AE68C8 }, { double, double } { double 0x3C85DA743EF3770C, double 0xBFE26D054CDD12DF }, { double, double } { double 0x3C6EFCC626F74A6F, double 0xBFE30FF7FCE17035 }, { double, double } { double 0xBC7E3E25E3954964, double 0xBFE3AFFA292050B9 }, { double, double } { double 0xBC68076A2CFDC6B3, double 0xBFE44CF325091DD6 }, { double, double } { double 0xBC63C293EDCEB327, double 0xBFE4E6CABBE3E5E9 }, { double, double } { double 0x3C875720992BFBB2, double 0xBFE57D69348CECA0 }, { double, double } { double 0x3C7251B352FF2A37, double 0xBFE610B7551D2CDF }, { double, double } { double 0x3C8BDD3413B26456, double 0xBFE6A09E667F3BCD }, { double, double } { double 0xBC80D4EF0F1D915C, double 0xBFE72D0837EFFF96 }, { double, double } { double 0x3C70F537ACDF0AD7, double 0xBFE7B5DF226AAFAF }, { double, double } { double 0x3C76F420F8EA3475, double 0xBFE83B0E0BFF976E }, { double, double } { double 0x3C82C5E12ED1336D, double 0xBFE8BC806B151741 }, { double, double } { double 0xBC83D419A920DF0B, double 0xBFE93A22499263FB }, { double, double } { double 0x3C830EE286712474, double 0xBFE9B3E047F38741 }, { double, double } { double 0x3C7128BB015DF175, double 0xBFEA29A7A0462782 }, { double, double } { double 0xBC39F630E8B6DAC8, double 0xBFEA9B66290EA1A3 }, { double, double } { double 0x3C8926DA300FFCCE, double 0xBFEB090A58150200 }, { double, double } { double 0x3C8BC69F324E6D61, double 0xBFEB728345196E3E }, { double, double } { double 0x3C8825A732AC700A, double 0xBFEBD7C0AC6F952A }, { double, double } { double 0x3C76E0B1757C8D07, double 0xBFEC38B2F180BDB1 }, { double, double } { double 0x3C52FB761E946603, double 0xBFEC954B213411F5 }, { double, double } { double 0x3C5E7B6BB5AB58AE, double 0xBFECED7AF43CC773 }, { double, double } { double 0x3C84EF5295D25AF2, double 0xBFED4134D14DC93A }, { double, double } { double 0xBC7457E610231AC2, double 0xBFED906BCF328D46 }, { double, double } { double 0xBC883C37C6107DB3, double 0xBFEDDB13B6CCC23C }, { double, double } { double 0x3C8014C76C126527, double 0xBFEE212104F686E5 }, { double, double } { double 0x3C616B56F2847754, double 0xBFEE6288EC48E112 }, { double, double } { double 0xBC8760B1E2E3F81E, double 0xBFEE9F4156C62DDA }, { double, double } { double 0xBC7E82C791F59CC2, double 0xBFEED740E7684963 }, { double, double } { double 0xBC752C7ADC6B4989, double 0xBFEF0A7EFB9230D7 }, { double, double } { double 0x3C7D7BAFB51F72E6, double 0xBFEF38F3AC64E589 }, { double, double } { double 0xBC7562172A361FD3, double 0xBFEF6297CFF75CB0 }, { double, double } { double 0xBC7AB256778FFCB6, double 0xBFEF8764FA714BA9 }, { double, double } { double 0x3C87A0A8CA13571F, double 0xBFEFA7557F08A517 }, { double, double } { double 0xBC81EC8668ECACEE, double 0xBFEFC26470E19FD3 }, { double, double } { double 0x3C887DF6378811C7, double 0xBFEFD88DA3D12526 }, { double, double } { double 0xBC6521ECD0C67E35, double 0xBFEFE9CDAD01883A }, { double, double } { double 0x3C6C57BC2E24AA15, double 0xBFEFF621E3796D7E }, { double, double } { double 0x3C81354D4556E4CB, double 0xBFEFFD886084CD0D }, { double, double } { double 0.000000e+00, double -1.000000e+00 }, { double, double } { double 0x3C81354D4556E4CB, double 0xBFEFFD886084CD0D }, { double, double } { double 0x3C6C57BC2E24AA15, double 0xBFEFF621E3796D7E }, { double, double } { double 0xBC6521ECD0C67E35, double 0xBFEFE9CDAD01883A }, { double, double } { double 0x3C887DF6378811C7, double 0xBFEFD88DA3D12526 }, { double, double } { double 0xBC81EC8668ECACEE, double 0xBFEFC26470E19FD3 }, { double, double } { double 0x3C87A0A8CA13571F, double 0xBFEFA7557F08A517 }, { double, double } { double 0xBC7AB256778FFCB6, double 0xBFEF8764FA714BA9 }, { double, double } { double 0xBC7562172A361FD3, double 0xBFEF6297CFF75CB0 }, { double, double } { double 0x3C7D7BAFB51F72E6, double 0xBFEF38F3AC64E589 }, { double, double } { double 0xBC752C7ADC6B4989, double 0xBFEF0A7EFB9230D7 }, { double, double } { double 0xBC7E82C791F59CC2, double 0xBFEED740E7684963 }, { double, double } { double 0xBC8760B1E2E3F81E, double 0xBFEE9F4156C62DDA }, { double, double } { double 0x3C616B56F2847754, double 0xBFEE6288EC48E112 }, { double, double } { double 0x3C8014C76C126527, double 0xBFEE212104F686E5 }, { double, double } { double 0xBC883C37C6107DB3, double 0xBFEDDB13B6CCC23C }, { double, double } { double 0xBC7457E610231AC2, double 0xBFED906BCF328D46 }, { double, double } { double 0x3C84EF5295D25AF2, double 0xBFED4134D14DC93A }, { double, double } { double 0x3C5E7B6BB5AB58AE, double 0xBFECED7AF43CC773 }, { double, double } { double 0x3C52FB761E946603, double 0xBFEC954B213411F5 }, { double, double } { double 0x3C76E0B1757C8D07, double 0xBFEC38B2F180BDB1 }, { double, double } { double 0x3C8825A732AC700A, double 0xBFEBD7C0AC6F952A }, { double, double } { double 0x3C8BC69F324E6D61, double 0xBFEB728345196E3E }, { double, double } { double 0x3C8926DA300FFCCE, double 0xBFEB090A58150200 }, { double, double } { double 0xBC39F630E8B6DAC8, double 0xBFEA9B66290EA1A3 }, { double, double } { double 0x3C7128BB015DF175, double 0xBFEA29A7A0462782 }, { double, double } { double 0x3C830EE286712474, double 0xBFE9B3E047F38741 }, { double, double } { double 0xBC83D419A920DF0B, double 0xBFE93A22499263FB }, { double, double } { double 0x3C82C5E12ED1336D, double 0xBFE8BC806B151741 }, { double, double } { double 0x3C76F420F8EA3475, double 0xBFE83B0E0BFF976E }, { double, double } { double 0x3C70F537ACDF0AD7, double 0xBFE7B5DF226AAFAF }, { double, double } { double 0xBC80D4EF0F1D915C, double 0xBFE72D0837EFFF96 }, { double, double } { double 0x3C8BDD3413B26456, double 0xBFE6A09E667F3BCD }, { double, double } { double 0x3C7251B352FF2A37, double 0xBFE610B7551D2CDF }, { double, double } { double 0x3C875720992BFBB2, double 0xBFE57D69348CECA0 }, { double, double } { double 0xBC63C293EDCEB327, double 0xBFE4E6CABBE3E5E9 }, { double, double } { double 0xBC68076A2CFDC6B3, double 0xBFE44CF325091DD6 }, { double, double } { double 0xBC7E3E25E3954964, double 0xBFE3AFFA292050B9 }, { double, double } { double 0x3C6EFCC626F74A6F, double 0xBFE30FF7FCE17035 }, { double, double } { double 0x3C85DA743EF3770C, double 0xBFE26D054CDD12DF }, { double, double } { double 0xBC8B25DD267F6600, double 0xBFE1C73B39AE68C8 }, { double, double } { double 0x3C8EF23B69ABE4F1, double 0xBFE11EB3541B4B23 }, { double, double } { double 0x3C8A5A014347406C, double 0xBFE073879922FFEE }, { double, double } { double 0x3C32EC1FC1B776B8, double 0xBFDF8BA4DBF89ABA }, { double, double } { double 0xBC5E0D891D3C6841, double 0xBFDE2B5D3806F63B }, { double, double } { double 0xBC56850E59C37F8F, double 0xBFDCC66E9931C45E }, { double, double } { double 0xBC65B362CB974183, double 0xBFDB5D1009E15CC0 }, { double, double } { double 0xBC66DA81290BDBAB, double 0xBFD9EF7943A8ED8A }, { double, double } { double 0x3C672CEDD3D5A610, double 0xBFD87DE2A6AEA963 }, { double, double } { double 0x3C744B19E0864C5D, double 0xBFD7088530FA459F }, { double, double } { double 0x3C1EFDC0D58CF620, double 0xBFD58F9A75AB1FDD }, { double, double } { double 0xBC70C97C4AFA2518, double 0xBFD4135C94176601 }, { double, double } { double 0x3C75D28DA2C4612D, double 0xBFD294062ED59F06 }, { double, double } { double 0xBC7824C20AB7AA9A, double 0xBFD111D262B1F677 }, { double, double } { double 0x3C642DEEF11DA2C4, double 0xBFCF19F97B215F1B }, { double, double } { double 0x3C1AF1439E521935, double 0xBFCC0B826A7E4F63 }, { double, double } { double 0x3C626D19B9FF8D82, double 0xBFC8F8B83C69A60B }, { double, double } { double 0xBC6531FF779DDAC6, double 0xBFC5E214448B3FC6 }, { double, double } { double 0xBC513000A89A11E0, double 0xBFC2C8106E8E613A }, { double, double } { double 0xBC4A2704729AE56D, double 0xBFBF564E56A9730E }, { double, double } { double 0x3C3E2718D26ED688, double 0xBFB917A6BC29B42C }, { double, double } { double 0x3C49A088A8BF6B2C, double 0xBFB2D52092CE19F6 }, { double, double } { double 0x3C2912BD0D569A90, double 0xBFA91F65F10DD814 }, { double, double } { double 0x3BFB1D63091A0130, double 0xBF992155F7A3667E }], align 16
@_ZN13bucle_libm_rt4math31range_reduction_double_internalL24ONE_TWENTY_EIGHT_OVER_PIE = internal unnamed_addr constant [64 x [4 x double]] [[4 x double] [double 0x4040000000000014, double 0x3CE7CC1B727220A8, double 0x39A4FE13ABE8FA9C, double 0xB66911F924EB5336], [4 x double] [double 0x4040000000145F30, double 0x3CEB727220A94FE0, double 0x39A3ABE8FA9A6EE0, double 0x364B6C52B3278872], [4 x double] [double 0x404000145F306DC8, double 0x3D0C882A53F84EB0, double 0xB9A70565911F9250, double 0x3664ACC9E21C8210], [4 x double] [double 0x40445F306DC9C884, double 0xBD05AC07B1505C14, double 0xB9C96447E493AD4C, double 0xB67B0EF1BEF806BA], [4 x double] [double 0xC03F246C6EFAB580, double 0xBCEEC54170565910, double 0xB9AF924EB53361E0, double 0x366C820FF28B1D5F], [4 x double] [double 0x403391054A7F09D4, double 0x3CFF47D4D377036C, double 0x39B8A5664F10E410, double 0x365FE5163ABDEBBC], [4 x double] [double 0x401529FC2757D1F4, double 0x3CD34DDC0DB62958, double 0x39993C439041FE50, double 0x36563ABDEBBC561B], [4 x double] [double 0xBFEEC54170565910, double 0xBCAF924EB53361E0, double 0x396C820FF28B1D60, double 0xB620A21D4F246DC9], [4 x double] [double 0xC04505C1596447E4, double 0xBCF275A99B0EF1C0, double 0x39B07F9458EAF7B0, double 0xB670EA79236E4717], [4 x double] [double 0xC00596447E493AD4, double 0xBCB9B0EF1BEF806C, double 0x39563ABDEBBC561C, double 0xB601B7238B7B645A], [4 x double] [double 0x404BB81B6C52B328, double 0xBCEDE37DF00D74E4, double 0x39A5EF5DE2B0DB94, double 0xB66C8E2DED916900], [4 x double] [double 0x404B6C52B3278874, double 0xBD0F7C035D38A844, double 0x39C778AC36E48DC8, double 0xB676F6C8B47FE6DB], [4 x double] [double 0x4042B32788720840, double 0xBCDAE9C5421443A8, double 0xB99E48DB91C5BDB4, double 0x365D2E006492EEA1], [4 x double] [double 0xC048778DF7C035D4, double 0x3CED5EF5DE2B0DB8, double 0x39A2371D2126E970, double 0x35F924BBA8274648], [4 x double] [double 0xC03BEF806BA71508, double 0xBCD443A9E48DB91C, double 0xB976F6C8B47FE6DC, double 0x36277504E8C90E7F], [4 x double] [double 0xBFDAE9C5421443A8, double 0xBC9E48DB91C5BDB4, double 0x395D2E006492EEA0, double 0x3603A32439FC3BD6], [4 x double] [double 0xC0438A84288753C8, double 0xBD01B7238B7B645C, double 0x39CC00C925DD413C, double 0xB68CDBC603C429C7], [4 x double] [double 0xC020A21D4F246DC8, double 0xBCDC5BDB22D1FF9C, double 0x39825DD413A32438, double 0x364FC3BD63962535], [4 x double] [double 0xC02D4F246DC8E2E0, double 0x3CE26E9700324978, double 0xB995F62E6DE301E4, double 0x365EB1CB129A73EF], [4 x double] [double 0xC03236E4716F6C8C, double 0x3CE7003249775050, double 0xB9A736F180F10A70, double 0xB66A76B2C608BBEE], [4 x double] [double 0x403B8E909374B800, double 0x3CF924BBA8274648, double 0x399CFE1DEB1CB128, double 0x365A73EE88235F53], [4 x double] [double 0x40309374B801924C, double 0xBCD15F62E6DE3020, double 0x399DEB1CB129A740, double 0xB65177DCA0AD144C], [4 x double] [double 0xC0268FFCDB688AFC, double 0x3CDD1921CFE1DEB0, double 0x399CB129A73EE884, double 0xB65CA0AD144BB7B1], [4 x double] [double 0x3FF924BBA8274648, double 0x3C9CFE1DEB1CB128, double 0x395A73EE88235F54, double 0xB61144BB7B166390], [4 x double] [double 0xC04A22BEC5CDBC60, double 0xBCDE214E34ED658C, double 0xB95177DCA0AD144C, double 0x35F213A671C09AD1], [4 x double] [double 0x4003A32439FC3BD8, double 0xBCCC69DACB1822F0, double 0x3961AFA975DA2428, double 0xB616638FD94BA082], [4 x double] [double 0xC03B78C0788538D4, double 0x3CD29A73EE882360, double 0xB985A28976F62CC8, double 0x363C09AD17DF904E], [4 x double] [double 0x404FC3BD63962534, double 0x3CFCFBA208D7D4BC, double 0xB9B12EDEC598E3F8, double 0x367AD17DF904E647], [4 x double] [double 0xC014E34ED658C118, double 0x3CC046BEA5D76890, double 0x3973A671C09AD17C, double 0x363F904E64758E61], [4 x double] [double 0x40462534E7DD1048, double 0xBD0415A28976F62C, double 0xB9B8E3F652E82070, double 0x3653991D63983534], [4 x double] [double 0xC0363045DF7282B4, double 0xBCD44BB7B16638FC, double 0xB9994BA081BEC670, double 0x365D639835339F4A], [4 x double] [double 0x404D1046BEA5D768, double 0x3CF213A671C09AD0, double 0x39B7DF904E647590, double 0xB679F2B3182D8DEF], [4 x double] [double 0x402AFA975DA24274, double 0x3CD9C7026B45F7E4, double 0x3953991D63983534, double 0xB5F82D8DEE81D108], [4 x double] [double 0xC04A28976F62CC70, double 0xBD0FB29741037D8C, double 0xB9BB8A719F2B3184, double 0x367272117E2EF7E5], [4 x double] [double 0xC0476F62CC71FB28, double 0xBD0741037D8CDC54, double 0x39ACC1A99CFA4E44, double 0xB66D03A21036BE27], [4 x double] [double 0x404D338E04D68BF0, double 0xBCDBEC66E29C67CC, double 0x399339F49C845F8C, double 0xB63081B5F13801DA], [4 x double] [double 0x403C09AD17DF9050, double 0xBCF9B8A719F2B318, double 0xB986C6F740E8840C, double 0xB64AF89C00ED0004], [4 x double] [double 0x40468BEFC827323C, double 0xBD038CF9598C16C8, double 0x39C08BF177BF2508, double 0xB673801DA00087EA], [4 x double] [double 0xC04037D8CDC538D0, double 0x3CEA99CFA4E422FC, double 0x39877BF250763FF0, double 0x3642FFFBC0B301FE], [4 x double] [double 0xC048CDC538CF9598, double 0xBCF82D8DEE81D108, double 0xB97B5F13801DA000, double 0xB620FD33F8086877], [4 x double] [double 0xC024E33E566305B0, double 0xBCEBDD03A21036C0, double 0x39AD8FFC4BFFEF04, double 0xB6633F80868773A5], [4 x double] [double 0xC03F2B3182D8DEE8, double 0xBCBD1081B5F13800, double 0xB97DA00087E99FC0, double 0xB610D0EE74A5F593], [4 x double] [double 0xC048C16C6F740E88, double 0xBCE036BE27003B40, double 0xB920FD33F8086878, double 0x35D8B5A0A6D1F6D3], [4 x double] [double 0x4043908BF177BF24, double 0x3D00763FF12FFFBC, double 0x3976603FBCBC462C, double 0x3636829B47DB4DA0], [4 x double] [double 0x4037E2EF7E4A0EC8, double 0xBC7DA00087E99FC0, double 0xB910D0EE74A5F594, double 0x35D1F6D367ECF27D], [4 x double] [double 0xC03081B5F13801DC, double 0x3CFFFF7816603FBC, double 0x39A788C5AD053690, double 0xB6425930261B069F], [4 x double] [double 0xC04AF89C00ED0004, double 0xBCDFA67F010D0EE8, double 0x3986B414DA3EDA6C, double 0x363FB3C9F2C26DD4], [4 x double] [double 0xC04C00ED00043F4C, double 0xBCFFC04343B9D298, double 0x3984DA3EDA6CFDA0, double 0xB64B069EC9161738], [4 x double] [double 0x4042FFFBC0B301FC, double 0x3D0E5E2316B414DC, double 0xB9CC125930261B08, double 0x3686136E9E8C7ECD], [4 x double] [double 0xC020FD33F8086878, double 0x3CD8B5A0A6D1F6D4, double 0xB9830261B069EC90, double 0xB6461738132C3403], [4 x double] [double 0xC039FC04343B9D28, double 0xBCF7D64B824B2604, double 0xB9A86C1A7B24585C, double 0xB65C09961A015D29], [4 x double] [double 0xC010D0EE74A5F594, double 0x3CD1F6D367ECF27C, double 0x3986136E9E8C7ECC, double 0x3643CBFD45AEA4F7], [4 x double] [double 0xC04DCE94BEB25C14, double 0x3D0A6CFD9E4F9614, double 0xB9B22C2E70265868, double 0xB615D28AD8453814], [4 x double] [double 0xC044BEB25C125930, double 0xBCD30D834F648B0C, double 0x3978FD9A797FA8B4, double 0x363D49EEB1FAF97C], [4 x double] [double 0x403B47DB4D9FB3C8, double 0x3CFF2C26DD3D18FC, double 0x39B9A797FA8B5D48, double 0x367EEB1FAF97C5ED], [4 x double] [double 0xC0425930261B06A0, double 0x3D036E9E8C7ECD3C, double 0x39B7FA8B5D49EEB0, double 0x367FAF97C5ECF41D], [4 x double] [double 0x403FB3C9F2C26DD4, double 0xBCC738132C3402BC, double 0x398AEA4F758FD7CC, double 0xB60D0985F18C10EB], [4 x double] [double 0xC04B069EC9161738, double 0xBCC32C3402BA515C, double 0x397EEB1FAF97C5EC, double 0x362E839CFBC52949], [4 x double] [double 0xC04EC9161738132C, double 0xBCDA015D28AD8454, double 0x397FAF97C5ECF41C, double 0x362CFBC529497536], [4 x double] [double 0xC0461738132C3404, double 0x3D045AEA4F758FD8, double 0xB99A0E84C2F8C608, double 0xB63D6B5B45650128], [4 x double] [double 0x402FB34F2FF516BC, double 0xBCE6C229C0A0D074, double 0xB9730BE31821D6B4, double 0xB63B4565012813B8], [4 x double] [double 0x4043CBFD45AEA4F8, double 0xBCF4E050683A130C, double 0x397CE7DE294A4BA8, double 0x363AFED7EC47E357], [4 x double] [double 0xC015D28AD8453814, double 0xBC9A0E84C2F8C608, double 0xB93D6B5B45650128, double 0xB5B3B81CA8BDEA7F], [4 x double] [double 0xC0415B08A7028340, double 0xBD0D0985F18C10EC, double 0x39B4A4BA9AFED7EC, double 0x3651F8D5D0856033]], align 16
@__const._ZNK13bucle_libm_rt4math31range_reduction_double_internal19LargeRangeReduction8accurateEv.PI_OVER_128_F128 = private unnamed_addr constant %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -133, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -4267615245585081135, i64 -3958705157555305932] } } }, align 8
@__const._ZN13bucle_libm_rt4math20sincos_eval_internal11sincos_evalERKNS_6fputil11DyadicFloatILy128EEERS4_S7_.SIN_COEFFS = private unnamed_addr constant [7 x %"struct.bucle_libm_rt::fputil::DyadicFloat"] [%"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -127, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 0, i64 -9223372036854775808] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -130, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6148914691236517205, i64 -6148914691236517206] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -134, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -8608480567731124087, i64 -8608480567731124088] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -140, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 58561092297490640, i64 -3455104445551947763] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -146, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6200968995500953330, i64 -5120842182013903747] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -153, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 4197114891794091792, i64 -2940240054281888641] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -160, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 2024806264520058526, i64 -5723458724435571739] } } }], align 16
@__const._ZN13bucle_libm_rt4math20sincos_eval_internal11sincos_evalERKNS_6fputil11DyadicFloatILy128EEERS4_S7_.COS_COEFFS = private unnamed_addr constant [7 x %"struct.bucle_libm_rt::fputil::DyadicFloat"] [%"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -127, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 0, i64 -9223372036854775808] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 0, i64 -9223372036854775808] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -132, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6148914691236517205, i64 -6148914691236517206] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -137, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6968769983401386166, i64 -5329059399071648245] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -143, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 58561092297490640, i64 -3455104445551947763] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -149, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 8650124011142672987, i64 -7786022560353033321] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -156, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 2798076594529394528, i64 -8109074727424442966] } } }], align 16
@_ZN13bucle_libm_rt4math31range_reduction_double_internalL22SIN_K_PI_OVER_128_F128E = internal unnamed_addr constant [65 x %"struct.bucle_libm_rt::fputil::DyadicFloat"] [%"struct.bucle_libm_rt::fputil::DyadicFloat" zeroinitializer, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -133, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -4235092514175922388, i64 -3960159695578861623] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -132, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 7644743042569359729, i64 -3964522783949414601] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -131, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -615458190766885436, i64 -7590530652771996059] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -131, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -4091119449552227447, i64 -3981967253739315442] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -131, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 8090481084352399927, i64 -382116895390142046] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -130, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 2966074853671422, i64 -7619946033341411053] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -130, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 4606887454819086605, i64 -5831983240432438618] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -130, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6685804814532401232, i64 -4051619107753142862] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -130, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 1061831011681862605, i64 -2279926060084946971] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -130, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 4765332098224642445, i64 -517971299071896198] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -129, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -7475598294795402490, i64 -8606780117043922172] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -129, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -5887427971829205164, i64 -7737129774044664507] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -129, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 3425373739989322763, i64 -6873930502241252839] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -129, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -9142424644262823874, i64 -6017702260597921808] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -129, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -7150608766173584456, i64 -5168960808991001226] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -129, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 3540606273659460663, i64 -4328217397534452083] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -129, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6335842581201722652, i64 -3495978458621914771] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -129, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 3903698885296402480, i64 -2672745301870771877] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -129, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 2914618528457478605, i64 -1859013812151979852] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -129, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 7802743516694253342, i64 -1055274150887565072] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -129, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 2864426325531211985, i64 -262010460795711526] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -4623060363363480897, i64 -8963222323985421132] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -5146828758499932084, i64 -8577779899608525791] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -4925583476696725401, i64 -8198282170225769628] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -5658736024626282130, i64 -7824957731078998716] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 1859643897723463110, i64 -7458031458850855160] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -2135206137866703256, i64 -7097724376207472157] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 4274311794150482766, i64 -6744253518662684480] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 1486027853416130723, i64 -6397831803843950434] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 2012223379129608524, i64 -6058667903238734571] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -1960525931960025902, i64 -5726966116498606374] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6448461645324402335, i64 -5402926248376769404] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -7070119585620691749, i64 -5086743488373149158] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6015346685892530851, i64 -4778608293159536912] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -4760180163081008169, i64 -4478706271855612272] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 4889261961858462315, i64 -4187218074224949849] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -8992241378810842587, i64 -3904319281858356614] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 2571328730823238826, i64 -3630180302410087010] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 8381174858623217554, i64 -3364966266950643987] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -706809269444919703, i64 -3108836930497996775] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 2646425533725111460, i64 -2861946575787131685] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 3177771339358028796, i64 -2624443920335901561] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 5411543833844625005, i64 -2396472026863153925] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -799203978883868656, i64 -2178168217113098607] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 1308161200889352541, i64 -1969663989137823820] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 1319881600599107887, i64 -1771084938087786618] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 1561981287876913187, i64 -1582550680557990558] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 9106562333884113281, i64 -1404174782535421627] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -8721007305662615525, i64 -1236064690991144185] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 7427136944769364758, i64 -1078321669158263299] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6536856265327552862, i64 -931040735534739596] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 1602257268029987013, i64 -794310606647799060] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 3204627080388017187, i64 -668213643614414360] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -4058369210235448901, i64 -552825802530047662] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 4973291241423448448, i64 -448216588715538904] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 2410168391851209263, i64 -354449014849699498] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 2695255942028334953, i64 -271579563012830805] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -1520319376071480386, i64 -199658150664030965] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -8012715633588931345, i64 -138728100572784067] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 4699804169268554223, i64 -88826114722943760] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 1109721915849409930, i64 -49982252204830551] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 4764402525700441406, i64 -22219911108759779] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6221535020768958258, i64 -5555814430906919] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -127, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 0, i64 -9223372036854775808] } } }], align 16
@_ZN13bucle_libm_rt13atan_internalL6ATAN_IE = internal unnamed_addr constant [65 x { double, double }] [{ double, double } zeroinitializer, { double, double } { double 0xBC2220C39D4DFF50, double 0x3F8FFF555BBB729B }, { double, double } { double 0xBC35EC431444912C, double 0x3F9FFD55BBA97625 }, { double, double } { double 0xBC086EF8F794F105, double 0x3FA7FB818430DA2A }, { double, double } { double 0xBC3C934D86D23F1D, double 0x3FAFF55BB72CFDEA }, { double, double } { double 0x3C5AC4CE285DF847, double 0x3FB3F59F0E7C559D }, { double, double } { double 0xBC5CFB654C0C3D98, double 0x3FB7EE182602F10F }, { double, double } { double 0x3C5F7B8F29A05987, double 0x3FBBE39EBE6F07C3 }, { double, double } { double 0xBC4CD37686760C17, double 0x3FBFD5BA9AAC2F6E }, { double, double } { double 0xBC4B485914DACF8C, double 0x3FC1E1FAFB043727 }, { double, double } { double 0x3C661A3B0CE9281B, double 0x3FC3D6EEE8C6626C }, { double, double } { double 0xBC5054AB2C010F3D, double 0x3FC5C9811E3EC26A }, { double, double } { double 0x3C5347B0B4F881CA, double 0x3FC7B97B4BCE5B02 }, { double, double } { double 0x3C4CF601E7B4348E, double 0x3FC9A6A8E96C8626 }, { double, double } { double 0x3C217B10D2E0E5AB, double 0x3FCB90D7529260A2 }, { double, double } { double 0x3C6C648D1534597E, double 0x3FCD77D5DF205736 }, { double, double } { double 0x3C68AB6E3CF7AFBD, double 0x3FCF5B75F92C80DD }, { double, double } { double 0x3C762E47390CB865, double 0x3FD09DC597D86362 }, { double, double } { double 0x3C630CA4748B1BF9, double 0x3FD18BF5A30BF178 }, { double, double } { double 0xBC7077CDD36DFC81, double 0x3FD278372057EF46 }, { double, double } { double 0xBC6963A544B672D8, double 0x3FD362773707EBCC }, { double, double } { double 0xBC75D5E43C55B3BA, double 0x3FD44AA436C2AF0A }, { double, double } { double 0xBC62566480884082, double 0x3FD530AD9951CD4A }, { double, double } { double 0xBC7A725715711F00, double 0x3FD614840309CFE2 }, { double, double } { double 0xBC7C63AAE6F6E918, double 0x3FD6F61941E4DEF1 }, { double, double } { double 0x3C769C885C2B249A, double 0x3FD7D5604B63B3F7 }, { double, double } { double 0x3C7B6D0BA3748FA8, double 0x3FD8B24D394A1B25 }, { double, double } { double 0x3C79E6C988FD0A77, double 0x3FD98CD5454D6B18 }, { double, double } { double 0xBC724DEC1B50B7FF, double 0x3FDA64EEC3CC23FD }, { double, double } { double 0x3C7AE187B1CA5040, double 0x3FDB3A911DA65C6C }, { double, double } { double 0xBC7CC1CE70934C34, double 0x3FDC0DB4C94EC9F0 }, { double, double } { double 0xBC7A2CFA4418F1AD, double 0x3FDCDE53432C1351 }, { double, double } { double 0x3C7A2B7F222F65E2, double 0x3FDDAC670561BB4F }, { double, double } { double 0x3C70E53DC1BF3435, double 0x3FDE77EB7F175A34 }, { double, double } { double 0xBC6A3992DC382A23, double 0x3FDF40DD0B541418 }, { double, double } { double 0xBC8B32C949C9D593, double 0x3FE0039C73C1A40C }, { double, double } { double 0xBC7D5B495F6349E6, double 0x3FE0657E94DB30D0 }, { double, double } { double 0x3C5974FA13B5404F, double 0x3FE0C6145B5B43DA }, { double, double } { double 0xBC52BDAEE1C0EE35, double 0x3FE1255D9BFBD2A9 }, { double, double } { double 0x3C8C621CEC00C301, double 0x3FE1835A88BE7C13 }, { double, double } { double 0xBC5928DF287A668F, double 0x3FE1E00BABDEFEB4 }, { double, double } { double 0x3C6C421C9F38224E, double 0x3FE23B71E2CC9E6A }, { double, double } { double 0xBC709E73B0C6C087, double 0x3FE2958E59308E31 }, { double, double } { double 0x3C8C5D5E9FF0CF8D, double 0x3FE2EE628406CBCA }, { double, double } { double 0x3C81021137C71102, double 0x3FE345F01CCE37BB }, { double, double } { double 0xBC82304331D8BF46, double 0x3FE39C391CD4171A }, { double, double } { double 0x3C7ECF8B492644F0, double 0x3FE3F13FB89E96F4 }, { double, double } { double 0xBC7F76D0163F79C8, double 0x3FE445065B795B56 }, { double, double } { double 0x3C72419A87F2A458, double 0x3FE4978FA3269EE1 }, { double, double } { double 0x3C84A33DBEB3796C, double 0x3FE4E8DE5BB6EC04 }, { double, double } { double 0xBC81BB74ABDA520C, double 0x3FE538F57B89061F }, { double, double } { double 0xBC75E5C9D8C5A950, double 0x3FE587D81F732FBB }, { double, double } { double 0x3C60028E4BC5E7CA, double 0x3FE5D58987169B18 }, { double, double } { double 0xBC62B785350EE8C1, double 0x3FE6220D115D7B8E }, { double, double } { double 0xBC76EA6FEBE8BBBA, double 0x3FE66D663923E087 }, { double, double } { double 0xBC8A80386188C50E, double 0x3FE6B798920B3D99 }, { double, double } { double 0xBC78C34D25AADEF6, double 0x3FE700A7C5784634 }, { double, double } { double 0x3C47B2A6165884A1, double 0x3FE748978FBA8E0F }, { double, double } { double 0x3C8406A089803740, double 0x3FE78F6BBD5D315E }, { double, double } { double 0x3C8560821E2F3AA9, double 0x3FE7D528289FA093 }, { double, double } { double 0xBC7BF76229D3B917, double 0x3FE819D0B7158A4D }, { double, double } { double 0x3C66B66E7FC8B8C3, double 0x3FE85D69576CC2C5 }, { double, double } { double 0xBC855B9A5E177A1B, double 0x3FE89FF5FF57F1F8 }, { double, double } { double 0xBC7EC182AB042F61, double 0x3FE8E17AA99CC05E }, { double, double } { double 0x3C81A62633145C07, double 0x3FE921FB54442D18 }], align 16
@__const._ZN13bucle_libm_rt4mathL5atan2Edd.CONST_ADJ = private unnamed_addr constant [2 x [2 x [2 x { double, double }]]] [[2 x [2 x { double, double }]] [[2 x { double, double }] [{ double, double } zeroinitializer, { double, double } { double 0xBC91A62633145C07, double 0xBFF921FB54442D18 }], [2 x { double, double }] [{ double, double } { double -0.000000e+00, double -0.000000e+00 }, { double, double } { double 0xBC91A62633145C07, double 0xBFF921FB54442D18 }]], [2 x [2 x { double, double }]] [[2 x { double, double }] [{ double, double } { double 0xBCA1A62633145C07, double 0xC00921FB54442D18 }, { double, double } { double 0x3C91A62633145C07, double 0x3FF921FB54442D18 }], [2 x { double, double }] [{ double, double } { double 0xBCA1A62633145C07, double 0xC00921FB54442D18 }, { double, double } { double 0x3C91A62633145C07, double 0x3FF921FB54442D18 }]]], align 16
@__const._ZN13bucle_libm_rt4mathL5atan2Edd.EXCEPTS = private unnamed_addr constant [3 x [3 x [2 x { double, double }]]] [[3 x [2 x { double, double }]] [[2 x { double, double }] [{ double, double } zeroinitializer, { double, double } { double 0x3CA1A62633145C07, double 0x400921FB54442D18 }], [2 x { double, double }] [{ double, double } zeroinitializer, { double, double } { double 0x3CA1A62633145C07, double 0x400921FB54442D18 }], [2 x { double, double }] [{ double, double } zeroinitializer, { double, double } { double 0x3CA1A62633145C07, double 0x400921FB54442D18 }]], [3 x [2 x { double, double }]] [[2 x { double, double }] [{ double, double } { double 0x3C91A62633145C07, double 0x3FF921FB54442D18 }, { double, double } { double 0x3C91A62633145C07, double 0x3FF921FB54442D18 }], [2 x { double, double }] zeroinitializer, [2 x { double, double }] [{ double, double } zeroinitializer, { double, double } { double 0x3CA1A62633145C07, double 0x400921FB54442D18 }]], [3 x [2 x { double, double }]] [[2 x { double, double }] [{ double, double } { double 0x3C91A62633145C07, double 0x3FF921FB54442D18 }, { double, double } { double 0x3C91A62633145C07, double 0x3FF921FB54442D18 }], [2 x { double, double }] [{ double, double } { double 0x3C91A62633145C07, double 0x3FF921FB54442D18 }, { double, double } { double 0x3C91A62633145C07, double 0x3FF921FB54442D18 }], [2 x { double, double }] [{ double, double } { double 0x3C81A62633145C07, double 0x3FE921FB54442D18 }, { double, double } { double 0x3C9A79394C9E8A0A, double 0x4002D97C7F3321D2 }]]], align 16
@_ZN13bucle_libm_rtL9EXP2_MID1E = internal unnamed_addr constant [64 x %"struct.bucle_libm_rt::fputil::TripleDouble"] [%"struct.bucle_libm_rt::fputil::TripleDouble" { double 0.000000e+00, double 0.000000e+00, double 1.000000e+00 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0xB919085B0A3D74D5, double 0xBC719083535B085D, double 0x3FF02C9A3E778061 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x39105FF94F8D257E, double 0x3C8D73E2A475B465, double 0x3FF059B0D3158574 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x39015820D96B414F, double 0x3C6186BE4BB284FF, double 0x3FF0874518759BC8 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0xB9367C9BD6EBF74C, double 0x3C98A62E4ADC610B, double 0x3FF0B5586CF9890F }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0xB8E5AA76994E9DDB, double 0x3C403A1727C57B53, double 0x3FF0E3EC32D3D1A2 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x3929D58B988F562D, double 0xBC96C51039449B3A, double 0x3FF11301D0125B51 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0xB932FE7BB4C76416, double 0xBC932FBF9AF1369E, double 0x3FF1429AAEA92DE0 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x3924F2406AA13FF0, double 0xBC819041B9D78A76, double 0x3FF172B83C7D517B }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x390AD36183926AE8, double 0x3C8E5B4C7B4968E4, double 0x3FF1A35BEB6FCB75 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x391EA62D0881B918, double 0x3C9E016E00A2643C, double 0x3FF1D4873168B9AA }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0xB90781DBC16F1EA4, double 0x3C8DC775814A8495, double 0x3FF2063B88628CD6 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0xB924D89F9AF532E0, double 0x3C99B07EB6C70573, double 0x3FF2387A6E756238 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x391277393A461B77, double 0x3C82BD339940E9D9, double 0x3FF26B4565E27CDD }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x390DE54485604690, double 0x3C8612E8AFAD1255, double 0x3FF29E9DF51FDEE1 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0xB91EE9D8F8CB9307, double 0x3C90024754DB41D5, double 0x3FF2D285A6E4030B }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x3917B7B2F09CD0D9, double 0x3C86F46AD23182E4, double 0x3FF306FE0A31B715 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0xB93406A2EA6CFC6B, double 0x3C932721843659A6, double 0x3FF33C08B26416FF }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x39387E3E12516BFA, double 0xBC963AEABF42EAE2, double 0x3FF371A7373AA9CB }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x3909B0B1FF17C296, double 0xBC75E436D661F5E3, double 0x3FF3A7DB34E59FF7 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0xB92808BA68FA8FB7, double 0x3C8ADA0911F09EBC, double 0x3FF3DEA64C123422 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0xB8D32B43EAFC6518, double 0xBC5EF3691C309278, double 0x3FF4160A21F72E2A }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0xB8D0AC312DE3D922, double 0x3C489B7A04EF80D0, double 0x3FF44E086061892D }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x390E1EEBAE743AC0, double 0x3C73C1A3B69062F0, double 0x3FF486A2B5C13CD0 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x38EC06C7745C2B39, double 0x3C7D4397AFEC42E2, double 0x3FF4BFDAD5362A27 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0xB8F1AA1FD7B685CD, double 0xBC94B309D25957E3, double 0x3FF4F9B2769D2CA7 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x390FA733951F214C, double 0xBC807ABE1DB13CAD, double 0x3FF5342B569D4F82 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0xB90FF86852A613FF, double 0x3C99BB2C011D93AD, double 0x3FF56F4736B527DA }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0xB92744EE506FDAFE, double 0x3C96324C054647AD, double 0x3FF5AB07DD485429 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0xB9395F9AB75FA7D6, double 0x3C9BA6F93080E65E, double 0x3FF5E76F15AD2148 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x3905D8E757CFB991, double 0xBC9383C17E40B497, double 0x3FF6247EB03A5585 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x3934A337F4DC0A3B, double 0xBC9BB60987591C34, double 0x3FF6623882552225 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x39357D3E3ADEC175, double 0xBC9BDD3413B26456, double 0x3FF6A09E667F3BCD }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x38CA59F88ABBE778, double 0xBC6BBE3A683C88AB, double 0x3FF6DFB23C651A2F }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0xB92269796953A4C3, double 0xBC816E4786887A99, double 0x3FF71F75E8EC5F74 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0xB938F8E7FA19E5E8, double 0xBC90245957316DD3, double 0x3FF75FEB564267C9 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0xB8E4217A932D10D4, double 0xBC841577EE04992F, double 0x3FF7A11473EB0187 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x38F70A1427F8FCDF, double 0x3C705D02BA15797E, double 0x3FF7E2F336CF4E62 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x38F0F6AD65CBBAC1, double 0xBC9D4C1DD41532D8, double 0x3FF82589994CCE13 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0xB92F16F65181D921, double 0xBC9FC6F89BD4F6BA, double 0x3FF868D99B4492ED }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0xB9130644A7836333, double 0x3C96E9F156864B27, double 0x3FF8ACE5422AA0DB }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x38D3BF26D2B85163, double 0x3C85CC13A2E3976C, double 0x3FF8F1AE99157736 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x390697E257AC0DB2, double 0xBC675FC781B57EBC, double 0x3FF93737B0CDC5E5 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x3937EDB9D7144B6F, double 0xBC9D185B7C1B85D1, double 0x3FF97D829FDE4E50 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x3916376B7943085C, double 0x3C7C7C46B071F2BE, double 0x3FF9C49182A3F090 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x392354084551B4FB, double 0xBC9359495D1CD533, double 0x3FFA0C667B5DE565 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0xB90BFD7ADFD63F48, double 0xBC9D2F6EDB8D41E1, double 0x3FFA5503B23E255D }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x3928B16AE39E8CB9, double 0x3C90FAC90EF7FD31, double 0x3FFA9E6B5579FDBF }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x393A7FBC3AE675EA, double 0x3C97A1CD345DCC81, double 0x3FFAE89F995AD3AD }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x3902BABC0EDDA4D9, double 0xBC62805E3084D708, double 0x3FFB33A2B84F15FB }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x390AA64481E1AB72, double 0xBC75584F7E54AC3B, double 0x3FFB7F76F2FB5E47 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x3929A164050E1258, double 0x3C823DD07A2D9E84, double 0x3FFBCC1E904BC1D2 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x39199E51125928DA, double 0x3C811065895048DD, double 0x3FFC199BDD85529C }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0xB92FC44C329D5CB2, double 0x3C92884DFF483CAD, double 0x3FFC67F12E57D14B }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x391D8765566B032E, double 0x3C7503CBD1E949DB, double 0x3FFCB720DCEF9069 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0xB93E7044039DA0F6, double 0xBC9CBC3743797A9C, double 0x3FFD072D4A07897C }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0xB90AB053B05531FC, double 0x3C82ED02D75B3707, double 0x3FFD5818DCFBA487 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x3937F6246F0EC615, double 0x3C9C2300696DB532, double 0x3FFDA9E603DB3285 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x393B7225A944EFD6, double 0xBC91A5CD4F184B5C, double 0x3FFDFC97337B9B5F }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x3921E92CB3C2D278, double 0x3C839E8980A9CC8F, double 0x3FFE502EE78B3FF6 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0xB92FC0F242BBF3DE, double 0xBC9E9C23179C2893, double 0x3FFEA4AFA2A490DA }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x393F6DD5D229FF69, double 0x3C9DC7F486A4B6B0, double 0x3FFEFA1BEE615A27 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0xB914019BFFC80EF3, double 0x3C99D3E12DD8A18B, double 0x3FFF50765B6E4540 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x38FDC060C36F7651, double 0x3C874853F3A5931E, double 0x3FFFA7C1819E90D8 }], align 16
@_ZN13bucle_libm_rtL9EXP2_MID2E = internal unnamed_addr constant [64 x %"struct.bucle_libm_rt::fputil::TripleDouble"] [%"struct.bucle_libm_rt::fputil::TripleDouble" { double 0.000000e+00, double 0.000000e+00, double 1.000000e+00 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x39339726694630E3, double 0x3C9AE8E38C59C72A, double 0x3FF000B175EFFDC7 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x38FE5E06DDD31156, double 0xBC57B5D0D58EA8F4, double 0x3FF00162F3904052 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x3905A0768B51F609, double 0x3C94115CB6B16A8E, double 0x3FF0021478E11CE6 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x390D008403605217, double 0xBC8D7C96F201BB2F, double 0x3FF002C605E2E8CF }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x39289BC16F765708, double 0x3C984711D4C35E9F, double 0x3FF003779A95F959 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0xB924535B7F8C1E2D, double 0xBC80484245243777, double 0x3FF0042936FAA3D8 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0xB938BA92F6B25456, double 0xBC94B237DA2025F9, double 0x3FF004DADB113DA0 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0xB8E30C72E81F4294, double 0xBC75E00E62D6B30D, double 0x3FF0058C86DA1C0A }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0xB9134A5384E6F0B9, double 0x3C9A1D6CEDBB9481, double 0x3FF0063E3A559473 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x393F8D0580865D2E, double 0xBC94ACF197A00142, double 0x3FF006EFF583FC3D }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0xB90002BCB3AE9A99, double 0xBC6EAF2EA42391A5, double 0x3FF007A1B865A8CA }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x390C3C5AEDEE9851, double 0x3C7DA93F90835F75, double 0x3FF0085382FAEF83 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x3927217851D1EC6E, double 0xBC86A79084AB093C, double 0x3FF00905554425D4 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0xB9180CBCA335A7C3, double 0x3C986364F8FBE8F8, double 0x3FF009B72F41A12B }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0xB91706BD4EB22595, double 0xBC882E8E14E3110E, double 0x3FF00A6910F3B6FD }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0xB90B55DD523F3C08, double 0xBC84F6B2A7609F71, double 0x3FF00B1AFA5ABCBF }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x39190A1E207CCED1, double 0xBC7E1A258EA8F71B, double 0x3FF00BCCEB7707EC }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x39178D0472DB37C5, double 0x3C74362CA5BC26F1, double 0x3FF00C7EE448EE02 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0xB92BCD4DB3CB52FE, double 0x3C9095A56C919D02, double 0x3FF00D30E4D0C483 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0xB8FCF1B131575EC2, double 0xBC6406AC4E81A645, double 0x3FF00DE2ED0EE0F5 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0xB8F6AAA1FA7FF913, double 0x3C9B5A6902767E09, double 0x3FF00E94FD0398E0 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x39168F236DFF3218, double 0xBC991B2060859321, double 0x3FF00F4714AF41D3 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0xB92E8BB58067E60A, double 0x3C8427068AB22306, double 0x3FF00FF93412315C }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x393D4CD5E1D71FDF, double 0x3C9C1D0660524E08, double 0x3FF010AB5B2CBD11 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x393E4ECF350EBE88, double 0xBC9E7BDFB3204BE8, double 0x3FF0115D89FF3A8B }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x3926A2AA2C89C4F8, double 0x3C8843AA8B9CBBC6, double 0x3FF0120FC089FF63 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x3911CA368A20ED05, double 0xBC734104EE7EDAE9, double 0x3FF012C1FECD613B }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x38DEDB1095D925CF, double 0xBC72B6AEB6176892, double 0x3FF0137444C9B5B5 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0xB90488C78EDED75F, double 0x3C7A8CD33B8A1BB3, double 0x3FF01426927F5278 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0xB8E7480F5EA1B3C9, double 0x3C72EDC08E5DA99A, double 0x3FF014D8E7EE8D2F }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0xB90AE45989A04DD5, double 0x3C857BA2DC7E0C73, double 0x3FF0158B4517BB88 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x392BF48007D80987, double 0x3C9B61299AB8CDB7, double 0x3FF0163DA9FB3335 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x3921AA91A059292C, double 0xBC990565902C5F44, double 0x3FF016F0169949ED }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x391B6663292855F5, double 0x3C870FC41C5C2D53, double 0x3FF017A28AF25567 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x393E7FBCA6793D94, double 0x3C94B9A6E145D76C, double 0x3FF018550706AB62 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0xB915B9F5C7DE3B93, double 0xBC7008EFF5142BF9, double 0x3FF019078AD6A19F }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x3914638BF2F6ACAB, double 0xBC977669F033C7DE, double 0x3FF019BA16628DE2 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0xB92AB237B9A069C5, double 0xBC909BB78EEEAD0A, double 0x3FF01A6CA9AAC5F3 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x3933AB358BE97CEF, double 0x3C9371231477ECE5, double 0x3FF01B1F44AF9F9E }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0xB914027B2294BB64, double 0x3C75E7626621EB5B, double 0x3FF01BD1E77170B4 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x390656394426C990, double 0xBC9BC72B100828A5, double 0x3FF01C8491F08F08 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x390BF9785189BDD8, double 0xBC6CE39CBBAB8BBE, double 0x3FF01D37442D5070 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x3927C12F86114FE3, double 0x3C816996709DA2E2, double 0x3FF01DE9FE280AC8 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0xB92653D5D24B5D28, double 0xBC8C11F5239BF535, double 0x3FF01E9CBFE113EF }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x39204A0CDC1D86D7, double 0x3C8E1D4EB5EDC6B3, double 0x3FF01F4F8958C1C6 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x392C678C46149782, double 0xBC9AFB99946EE3F0, double 0x3FF020025A8F6A35 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x39348524E1E9DF70, double 0xBC98F06D8A148A32, double 0x3FF020B533856324 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x3929953EA727FF0B, double 0xBC82BF310FC54EB6, double 0x3FF02168143B0281 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0xB93CCFBBEC22D28E, double 0xBC9C95A035EB4175, double 0x3FF0221AFCB09E3E }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x3939E2BB6E181DE1, double 0xBC9491793E46834D, double 0x3FF022CDECE68C4F }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x391F17609AE29308, double 0xBC73E8D0D9C49091, double 0x3FF02380E4DD22AD }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0xB91C7DC2C476BFB8, double 0xBC9314AA16278AA3, double 0x3FF02433E494B755 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0xB92FAB994971D4A3, double 0x3C848DAF888E9651, double 0x3FF024E6EC0DA046 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x392848B62CBDD0AF, double 0x3C856DC8046821F4, double 0x3FF02599FB483385 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0xB92BF603BA715D0C, double 0x3C945B42356B9D47, double 0x3FF0264D1244C719 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x39189434E751E1AA, double 0xBC7082EF51B61D7E, double 0x3FF027003103B10E }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0xB9103B54FD64E8AC, double 0x3C72106ED0920A34, double 0x3FF027B357854772 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x3927785EA0ACC486, double 0xBC9FD4CF26EA5D0F, double 0x3FF0286685C9E059 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0xB92CE447FDB35FF9, double 0xBC909F8775E78084, double 0x3FF02919BBD1D1D8 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x38F5B884AAB5642A, double 0x3C564CBBA902CA27, double 0x3FF029CCF99D720A }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0xB93CFB3E46D7C1C0, double 0x3C94383EF231D207, double 0x3FF02A803F2D170D }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0xB8F0D40CEE4B81AF, double 0x3C94A47A505B3A47, double 0x3FF02B338C811703 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x3926AE7D36D7C1F7, double 0x3C9E47120223467F, double 0x3FF02BE6E199C811 }], align 16
@_ZZN13bucle_libm_rt6fputil7generic15quick_get_roundEvE1x = internal global float 0x3E70000000000000, align 4
@__const._ZN13bucle_libm_rt12_GLOBAL__N_116poly_approx_f128ERKNS_6fputil11DyadicFloatILy128EEE.COEFFS_128 = private unnamed_addr constant [8 x %"struct.bucle_libm_rt::fputil::DyadicFloat"] [%"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -127, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 0, i64 -9223372036854775808] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -127, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 0, i64 -9223372036854775808] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 0, i64 -9223372036854775808] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -130, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6148914691236517205, i64 -6148914691236517206] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -132, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6148914691236517205, i64 -6148914691236517206] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -134, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -8608480567731124087, i64 -8608480567731124088] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -137, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6968769983401386166, i64 -5329059399071648245] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -140, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 58561092297490640, i64 -3455104445551947763] } } }], align 16
@.str.132 = private unnamed_addr constant [38 x i8] c"0x80000000'00000000'00000000'00000000\00", align 1
@__const._ZN13bucle_libm_rt4math14expm1_internalL16poly_approx_f128ERKNS_6fputil11DyadicFloatILy128EEE.COEFFS_128 = private unnamed_addr constant [7 x %"struct.bucle_libm_rt::fputil::DyadicFloat"] [%"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -127, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 0, i64 -9223372036854775808] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 0, i64 -9223372036854775808] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -130, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6148914691236517205, i64 -6148914691236517206] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -132, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6148914691236517205, i64 -6148914691236517206] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -134, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -8608480567731124087, i64 -8608480567731124088] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -137, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6968769983401386166, i64 -5329059399071648245] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -140, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 58561092297490640, i64 -3455104445551947763] } } }], align 16
@_ZN13bucle_libm_rt25common_constants_internalL2RDE = internal unnamed_addr constant [128 x double] [double 1.000000e+00, double 0x3FEFC00000000000, double 9.843750e-01, double 0x3FEF400000000000, double 9.687500e-01, double 0x3FEEC00000000000, double 9.531250e-01, double 0x3FEE400000000000, double 9.375000e-01, double 0x3FEDE00000000000, double 0x3FEDA00000000000, double 0x3FED600000000000, double 0x3FED400000000000, double 9.062500e-01, double 0x3FECC00000000000, double 0x3FECA00000000000, double 0x3FEC600000000000, double 0x3FEC400000000000, double 8.750000e-01, double 0x3FEBE00000000000, double 0x3FEBA00000000000, double 8.593750e-01, double 0x3FEB400000000000, double 0x3FEB200000000000, double 0x3FEAE00000000000, double 0x3FEAC00000000000, double 8.281250e-01, double 0x3FEA600000000000, double 0x3FEA400000000000, double 8.125000e-01, double 0x3FE9E00000000000, double 0x3FE9C00000000000, double 7.968750e-01, double 0x3FE9600000000000, double 0x3FE9400000000000, double 0x3FE9200000000000, double 7.812500e-01, double 0x3FE8C00000000000, double 0x3FE8A00000000000, double 7.656250e-01, double 0x3FE8600000000000, double 0x3FE8400000000000, double 7.500000e-01, double 0x3FE7E00000000000, double 0x3FE7C00000000000, double 0x3FE7A00000000000, double 7.343750e-01, double 0x3FE7600000000000, double 0x3FE7400000000000, double 0x3FE7200000000000, double 7.187500e-01, double 0x3FE6E00000000000, double 0x3FE6C00000000000, double 0x3FE6A00000000000, double 7.031250e-01, double 0x3FE6600000000000, double 0x3FE6400000000000, double 0x3FE6200000000000, double 6.875000e-01, double 0x3FE5E00000000000, double 0x3FE5C00000000000, double 0x3FE5A00000000000, double 6.718750e-01, double 0x3FE5600000000000, double 0x3FE5400000000000, double 0x3FE5400000000000, double 0x3FE5200000000000, double 6.562500e-01, double 0x3FE4E00000000000, double 0x3FE4C00000000000, double 0x3FE4A00000000000, double 0x3FE4A00000000000, double 6.406250e-01, double 0x3FE4600000000000, double 0x3FE4400000000000, double 0x3FE4200000000000, double 6.250000e-01, double 6.250000e-01, double 0x3FE3E00000000000, double 0x3FE3C00000000000, double 0x3FE3A00000000000, double 0x3FE3A00000000000, double 6.093750e-01, double 0x3FE3600000000000, double 0x3FE3400000000000, double 0x3FE3400000000000, double 0x3FE3200000000000, double 5.937500e-01, double 5.937500e-01, double 0x3FE2E00000000000, double 0x3FE2C00000000000, double 0x3FE2C00000000000, double 0x3FE2A00000000000, double 5.781250e-01, double 5.781250e-01, double 0x3FE2600000000000, double 0x3FE2400000000000, double 0x3FE2400000000000, double 0x3FE2200000000000, double 5.625000e-01, double 5.625000e-01, double 0x3FE1E00000000000, double 0x3FE1C00000000000, double 0x3FE1C00000000000, double 0x3FE1A00000000000, double 0x3FE1A00000000000, double 5.468750e-01, double 0x3FE1600000000000, double 0x3FE1600000000000, double 0x3FE1400000000000, double 0x3FE1400000000000, double 0x3FE1200000000000, double 5.312500e-01, double 5.312500e-01, double 0x3FE0E00000000000, double 0x3FE0E00000000000, double 0x3FE0C00000000000, double 0x3FE0C00000000000, double 0x3FE0A00000000000, double 0x3FE0A00000000000, double 5.156250e-01, double 5.156250e-01, double 0x3FE0600000000000, double 0x3FE0600000000000, double 0x3FE0400000000000, double 0x3FE0400000000000, double 0x3FE0200000000000, double 5.000000e-01], align 16
@_ZN13bucle_libm_rt25common_constants_internalL8LOG_R_DDE = internal unnamed_addr constant [128 x { double, double }] [{ double, double } zeroinitializer, { double, double } { double 0xBD10C76B999D2BE8, double 0x3F80101575890000 }, { double, double } { double 0xBD23DC5B06E2F7D2, double 0x3F90205658938000 }, { double, double } { double 0xBD2AA0BA325A0C34, double 0x3F98492528C90000 }, { double, double } { double 0x3D0111C05CF1D753, double 0x3FA0415D89E74000 }, { double, double } { double 0xBD2C167375BDFD28, double 0x3FA466AED42E0000 }, { double, double } { double 0xBD197995D05A267D, double 0x3FA894AA149FC000 }, { double, double } { double 0xBD1A68F247D82807, double 0x3FACCB73CDDDC000 }, { double, double } { double 0xBD17E5DD7009902C, double 0x3FB08598B59E4000 }, { double, double } { double 0xBD25325D560D9E9B, double 0x3FB1973BD1466000 }, { double, double } { double 0x3D2CC85EA5DB4ED7, double 0x3FB3BDF5A7D1E000 }, { double, double } { double 0xBD2C69063C5D1D1E, double 0x3FB5E95A4D97A000 }, { double, double } { double 0x3CEC1E8DA99DED32, double 0x3FB700D30AEAC000 }, { double, double } { double 0x3D23115C3ABD47DA, double 0x3FB9335E5D594000 }, { double, double } { double 0xBD1390802BF768E5, double 0x3FBB6AC88DAD6000 }, { double, double } { double 0x3D2646D1C65AACD3, double 0x3FBC885801BC4000 }, { double, double } { double 0xBD2DC068AFE645E0, double 0x3FBEC739830A2000 }, { double, double } { double 0xBD2534D64FA10AFD, double 0x3FBFE89139DBE000 }, { double, double } { double 0x3D21EF78CE2D07F2, double 0x3FC1178E8227E000 }, { double, double } { double 0x3D2CA78E44389934, double 0x3FC1AA2B7E23F000 }, { double, double } { double 0x3D039D6CCB81B4A1, double 0x3FC2D1610C868000 }, { double, double } { double 0x3CC62FA8234B7289, double 0x3FC365FCB0159000 }, { double, double } { double 0x3D25837954FDB678, double 0x3FC4913D8333B000 }, { double, double } { double 0x3D2633E8E5697DC7, double 0x3FC527E5E4A1B000 }, { double, double } { double 0x3D19CF8B2C3C2E78, double 0x3FC6574EBE8C1000 }, { double, double } { double 0xBD25118DE59C21E1, double 0x3FC6F0128B757000 }, { double, double } { double 0x3D1E0DDB9A631E83, double 0x3FC823C16551A000 }, { double, double } { double 0xBD073D54AAE92CD1, double 0x3FC8BEAFEB390000 }, { double, double } { double 0x3D07F22858A0FF6F, double 0x3FC95A5ADCF70000 }, { double, double } { double 0xBD28724350562169, double 0x3FCA93ED3C8AE000 }, { double, double } { double 0xBD0C358D4EACE1AA, double 0x3FCB31D8575BD000 }, { double, double } { double 0xBD2D4BC4595412B6, double 0x3FCBD087383BE000 }, { double, double } { double 0xBD084A7E75B6F6E4, double 0x3FCD1037F2656000 }, { double, double } { double 0xBD2AFF2AF715B035, double 0x3FCDB13DB0D49000 }, { double, double } { double 0x3CC212276041F430, double 0x3FCE530EFFE71000 }, { double, double } { double 0xBCCA211565BB8E11, double 0x3FCEF5ADE4DD0000 }, { double, double } { double 0x3D1BCBECCA0CDF30, double 0x3FCF991C6CB3B000 }, { double, double } { double 0x3CF89CDB16ED4E91, double 0x3FD07138604D5800 }, { double, double } { double 0x3D27188B163CEAE9, double 0x3FD0C42D67616000 }, { double, double } { double 0xBD2C210E63A5F01C, double 0x3FD1178E8227E800 }, { double, double } { double 0x3D2B9ACDF7A51681, double 0x3FD16B5CCBACF800 }, { double, double } { double 0x3D2CA6ED5147BDB7, double 0x3FD1BF99635A6800 }, { double, double } { double 0x3D2C93C1DF5BB3B6, double 0x3FD269621134D800 }, { double, double } { double 0x3D2A9CFA4A5004F4, double 0x3FD2BEF07CDC9000 }, { double, double } { double 0xBD28E27AD3213CB8, double 0x3FD314F1E1D36000 }, { double, double } { double 0x3D116ECDB0F177C8, double 0x3FD36B6776BE1000 }, { double, double } { double 0x3D183B54B606BD5C, double 0x3FD3C25277333000 }, { double, double } { double 0x3D08E436EC90E09D, double 0x3FD419B423D5E800 }, { double, double } { double 0xBD2F27CE0967D675, double 0x3FD4718DC271C800 }, { double, double } { double 0xBD2E20891B0AD8A4, double 0x3FD4C9E09E173000 }, { double, double } { double 0x3D2EBE708164C759, double 0x3FD522AE0738A000 }, { double, double } { double 0x3D1FADEDEE5D40EF, double 0x3FD57BF753C8D000 }, { double, double } { double 0xBD0A0B2A08A465DC, double 0x3FD5D5BDDF596000 }, { double, double } { double 0xBD2DB623E731AE00, double 0x3FD630030B3AB000 }, { double, double } { double 0x3D20A0D32756EBA0, double 0x3FD68AC83E9C6800 }, { double, double } { double 0x3D1721657C222D87, double 0x3FD6E60EE6AF1800 }, { double, double } { double 0x3D2D8B0949DC60B3, double 0x3FD741D876C67800 }, { double, double } { double 0x3D29EC7D2EFD1778, double 0x3FD79E26687CF800 }, { double, double } { double 0xBD272090C812566A, double 0x3FD7FAFA3BD81800 }, { double, double } { double 0x3D2FD56F3333778A, double 0x3FD85855776DC800 }, { double, double } { double 0xBD205AE1E5E70470, double 0x3FD8B639A88B3000 }, { double, double } { double 0xBD1766B52EE6307D, double 0x3FD914A8635BF800 }, { double, double } { double 0xBD152313A502D9F0, double 0x3FD973A343135800 }, { double, double } { double 0xBD26279E10D0C0B0, double 0x3FD9D32BEA15F000 }, { double, double } { double 0x3D23C6457F9D79F5, double 0x3FDA33440224F800 }, { double, double } { double 0x3D23C6457F9D79F5, double 0x3FDA33440224F800 }, { double, double } { double 0x3D1E36F2BEA77A5D, double 0x3FDA93ED3C8AD800 }, { double, double } { double 0xBD217CC552774458, double 0x3FDAF5295248D000 }, { double, double } { double 0x3D1095252D841995, double 0x3FDB56FA04462800 }, { double, double } { double 0x3D27D85BF40A666D, double 0x3FDBB9611B80E000 }, { double, double } { double 0x3D2CEC807FE8E180, double 0x3FDC1C60693FA000 }, { double, double } { double 0x3D2CEC807FE8E180, double 0x3FDC1C60693FA000 }, { double, double } { double 0xBD29B6DDC15249AE, double 0x3FDC7FF9C7455800 }, { double, double } { double 0xBD0797C33EC7A6B0, double 0x3FDCE42F18064800 }, { double, double } { double 0x3D235BAFE9A767A8, double 0x3FDD490246DEF800 }, { double, double } { double 0xBD1EA42D60DC616A, double 0x3FDDAE75484C9800 }, { double, double } { double 0xBD1326B207322938, double 0x3FDE148A1A272800 }, { double, double } { double 0xBD1326B207322938, double 0x3FDE148A1A272800 }, { double, double } { double 0xBD2465505372BD08, double 0x3FDE7B42C3DDB000 }, { double, double } { double 0x3D2F27F45A470251, double 0x3FDEE2A156B41000 }, { double, double } { double 0x3D12CDE56F014A8B, double 0x3FDF4AA7EE031800 }, { double, double } { double 0x3D12CDE56F014A8B, double 0x3FDF4AA7EE031800 }, { double, double } { double 0x3D0085FA3C164935, double 0x3FDFB358AF7A4800 }, { double, double } { double 0xBD053BA3B1727B1C, double 0x3FE00E5AE5B20800 }, { double, double } { double 0xBD04C45FE79539E0, double 0x3FE04360BE760400 }, { double, double } { double 0xBD04C45FE79539E0, double 0x3FE04360BE760400 }, { double, double } { double 0x3D26812241EDF5FD, double 0x3FE078BF0533C400 }, { double, double } { double 0x3D1F486B887E7E27, double 0x3FE0AE76E2D05400 }, { double, double } { double 0x3D1F486B887E7E27, double 0x3FE0AE76E2D05400 }, { double, double } { double 0x3D1C299807801742, double 0x3FE0E4898611CC00 }, { double, double } { double 0xBD258647BB9DDCB2, double 0x3FE11AF823C75C00 }, { double, double } { double 0xBD258647BB9DDCB2, double 0x3FE11AF823C75C00 }, { double, double } { double 0xBD2EDD97A293AE49, double 0x3FE151C3F6F29800 }, { double, double } { double 0x3D14CC4EF8AB4650, double 0x3FE188EE40F23C00 }, { double, double } { double 0x3D14CC4EF8AB4650, double 0x3FE188EE40F23C00 }, { double, double } { double 0x3CCCACDEED70E667, double 0x3FE1C07849AE6000 }, { double, double } { double 0xBD2A7242C9FE81D3, double 0x3FE1F8635FC61800 }, { double, double } { double 0xBD2A7242C9FE81D3, double 0x3FE1F8635FC61800 }, { double, double } { double 0x3D12FC066E48667B, double 0x3FE230B0D8BEBC00 }, { double, double } { double 0xBD0B61F105226250, double 0x3FE269621134DC00 }, { double, double } { double 0xBD0B61F105226250, double 0x3FE269621134DC00 }, { double, double } { double 0x3D206D2BE797882D, double 0x3FE2A2786D0EC000 }, { double, double } { double 0xBD17A6E507B9DC11, double 0x3FE2DBF557B0E000 }, { double, double } { double 0xBD17A6E507B9DC11, double 0x3FE2DBF557B0E000 }, { double, double } { double 0xBD274E93C5A0ED9C, double 0x3FE315DA44340800 }, { double, double } { double 0xBD274E93C5A0ED9C, double 0x3FE315DA44340800 }, { double, double } { double 0x3D10B83F9527E6AC, double 0x3FE35028AD9D8C00 }, { double, double } { double 0xBD218B7ABB5569A4, double 0x3FE38AE217197800 }, { double, double } { double 0xBD218B7ABB5569A4, double 0x3FE38AE217197800 }, { double, double } { double 0xBD02B7367CFE13C2, double 0x3FE3C6080C36C000 }, { double, double } { double 0xBD02B7367CFE13C2, double 0x3FE3C6080C36C000 }, { double, double } { double 0xBD26CE7930F0C74C, double 0x3FE4019C2125CC00 }, { double, double } { double 0xBCFD984F481051F7, double 0x3FE43D9FF2F92400 }, { double, double } { double 0xBCFD984F481051F7, double 0x3FE43D9FF2F92400 }, { double, double } { double 0xBD22CB6AF94D60AA, double 0x3FE47A1527E8A400 }, { double, double } { double 0xBD22CB6AF94D60AA, double 0x3FE47A1527E8A400 }, { double, double } { double 0x3CEF7115ED4C541C, double 0x3FE4B6FD6F970C00 }, { double, double } { double 0x3CEF7115ED4C541C, double 0x3FE4B6FD6F970C00 }, { double, double } { double 0xBD2E6C516D93B8FB, double 0x3FE4F45A835A5000 }, { double, double } { double 0xBD2E6C516D93B8FB, double 0x3FE4F45A835A5000 }, { double, double } { double 0x3D05CCC45D257531, double 0x3FE5322E26867800 }, { double, double } { double 0x3D05CCC45D257531, double 0x3FE5322E26867800 }, { double, double } { double 0x3D09980BFF3303DD, double 0x3FE5707A26BB8C00 }, { double, double } { double 0x3D09980BFF3303DD, double 0x3FE5707A26BB8C00 }, { double, double } { double 0x3D2DFA63AC10C9FB, double 0x3FE5AF405C364800 }, { double, double } { double 0x3D2DFA63AC10C9FB, double 0x3FE5AF405C364800 }, { double, double } { double 0x3D2202380CDA46BE, double 0x3FE5EE82AA241800 }, { double, double } zeroinitializer], align 16
@_ZN13bucle_libm_rt4math12log_internal5LOG_2E = internal constant %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -3899075386890062161, i64 -5660435428506895957] } } }, align 8
@_ZN13bucle_libm_rt4math12log_internal9LOG_TABLEE = internal unnamed_addr constant %"struct.bucle_libm_rt::math::log_range_reduction_internal::LogRR" { [128 x %"struct.bucle_libm_rt::fputil::DyadicFloat"] [%"struct.bucle_libm_rt::fputil::DyadicFloat" zeroinitializer, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -134, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 7362612970628610630, i64 -9187154483422721722] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -133, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -7939702257826804424, i64 -9150554935383672241] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -133, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -2711381652316807747, i64 -4446977775247166372] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -132, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -5052002325698908409, i64 -9076182273989926016] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -132, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 5913251314163108200, i64 -6686307636035498908] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -132, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -4713186291283635187, i64 -4276923601558824536] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -132, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -2260983063556300794, i64 -1847709022835811274] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -131, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 2300459422758559896, i64 -8922539415145794491] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -131, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6356402523244048045, i64 -8306363352571234678] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -131, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -7535301338319107573, i64 -7066238806114754182] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -131, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 1048084757231956174, i64 -5815604604333827097] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -131, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 7667232459316798177, i64 -5186290419997669469] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -131, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -1516271174828931910, i64 -3919553435442330256] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -131, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6336232392779472011, i64 -2641848894671495425] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -131, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 1831473341248883986, i64 -1998824118734480569] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -131, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 4640652098949575488, i64 -704307461904335267] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -131, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -4504773847579192852, i64 -52765774029575002] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -130, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -7180409185724264674, i64 -8593866371507167503] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -130, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -8615049187709633344, i64 -8263722750070665444] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -130, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 7332100232270349444, i64 -7598970719794770250] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -130, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 4691162654327867144, i64 -7264335333112630915] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -130, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6198240680126180937, i64 -6590476984916441358] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -130, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -3831723748721603872, i64 -6251225921577261103] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -130, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 3187473727328287352, i64 -5568008296837034101] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -130, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 3803215381363232734, i64 -5224012446312309532] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -130, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -7321975020919256828, i64 -4531171897704051237] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -130, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6157711965486399696, i64 -4182296655360138923] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -130, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 3193192562509791082, i64 -3831764042225288940] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -130, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6869041863017260775, i64 -3125663186941961351] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -130, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6388794960549506715, i64 -2770062612934564551] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -130, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 5573163394617117354, i64 -2412739995534792585] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -130, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -4241119202779078592, i64 -1692861346112873792] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -130, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 1284827263716045179, i64 -1330271052373556822] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -130, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 4251978184537183378, i64 -965890182022655855] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -130, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6111986743361759665, i64 -599700962478706953] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -130, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -3887486980737354225, i64 -231685355234145300] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -129, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 7124036905633554932, i64 -8968422767783111781] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -129, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 1602413851996983070, i64 -8781619897062451061] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -129, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -7180409185724264674, i64 -8593866371507167503] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -129, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -602050231229117542, i64 -8405152465684817203] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -129, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 5856858433521382812, i64 -8215468304154974483] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -129, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -2352088786016083630, i64 -7833148943484808255] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -129, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 5354785402677244691, i64 -7640493215109702406] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -129, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 3233236294430652473, i64 -7446826165942674043] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -129, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -2848320177130258907, i64 -7252137122339440794] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -129, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6558189584457041247, i64 -7056415240781816406] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -129, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -4961779148342633602, i64 -6859649504253691635] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -129, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -677746067514753230, i64 -6661828718519855055] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -129, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -1948607986920996321, i64 -6462941508304511114] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -129, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -9122947758327979511, i64 -6262976313366233488] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -129, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -635394063212844077, i64 -6061921384465967370] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -129, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 9067688375501273859, i64 -5859764779224564427] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -129, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 1787456261958433229, i64 -5656494357866198564] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -129, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 2834712088100944248, i64 -5452097778843868973] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -129, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -4750991103943251091, i64 -5246562494343049038] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -129, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 5322235180224194059, i64 -5039875745659385079] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -129, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 3385888299480756204, i64 -4832024558446187395] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -129, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 4030063703885597872, i64 -4622995737827287185] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -129, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 3689423953623966358, i64 -4412775863370656401] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -129, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 1880529438704071296, i64 -4201351283918002914] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -129, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 7533651095606670362, i64 -3988708112265360219] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -129, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 3278219240385807976, i64 -3774832219689488778] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -129, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -1211680163954501975, i64 -3559709230314694559] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -129, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 9195640107834307329, i64 -3343324515314448827] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -129, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 9195640107834307329, i64 -3343324515314448827] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -129, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6869041863017260775, i64 -3125663186941961351] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -129, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -5942293378878215968, i64 -2906710092383616198] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -129, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -7583484758953415995, i64 -2686449807428924782] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -129, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -861763762371942333, i64 -2464866629950384037] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -129, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 9216864578002625750, i64 -2241944573186347904] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -129, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 9216864578002625750, i64 -2241944573186347904] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -129, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 4516466463361123642, i64 -2017667358819727070] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -129, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 3480744111619545459, i64 -1792018409845024241] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -129, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -1610204370284210200, i64 -1564980843215889489] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -129, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 5733591722519439768, i64 -1336537462265041431] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -129, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -259261113647012813, i64 -1106670748888044378] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -129, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -259261113647012813, i64 -1106670748888044378] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -129, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6013076296475712045, i64 -875362855482058065] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -129, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6505170732938346128, i64 -642595596630284300] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -129, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -5223993849265435185, i64 -408350440522422542] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -129, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -5223993849265435185, i64 -408350440522422542] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -129, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -8140939891362229051, i64 -172608500101013122] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -8515831234427617014, i64 -9191047298816321397] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 219929555511732767, i64 -9071650480217823372] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 219929555511732767, i64 -9071650480217823372] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 2375361824724576441, i64 -8951475826698010479] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -2152826682851229518, i64 -8830513137034210790] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -2152826682851229518, i64 -8830513137034210790] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 135114381573728504, i64 -8708752007996437914] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 2463769880235007532, i64 -8586181828978328356] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 2463769880235007532, i64 -8586181828978328356] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 3365922695277692973, i64 -8462791776448507596] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -4743748823527053915, i64 -8338570808215129325] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -4743748823527053915, i64 -8338570808215129325] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -4766248985870174152, i64 -8213507657495987879] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -7277606894496785817, i64 -8087590826786240802] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -7277606894496785817, i64 -8087590826786240802] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -7236693481318204751, i64 -7960808581515395327] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -2352088786016083630, i64 -7833148943484808255] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -2352088786016083630, i64 -7833148943484808255] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -879393700730273774, i64 -7704599684076521835] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -4750865516903649515, i64 -7575148317223807418] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -4750865516903649515, i64 -7575148317223807418] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 2103050399220478808, i64 -7444782092133312330] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 2103050399220478808, i64 -7444782092133312330] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -1924732853254572575, i64 -7313487985748201969] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6749405806336041373, i64 -7181252694941156798] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6749405806336041373, i64 -7181252694941156798] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 3485853764682744237, i64 -7048062628425520871] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 3485853764682744237, i64 -7048062628425520871] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 7460103218942251586, i64 -6913903898372302653] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 828375223850597910, i64 -6778762311720098181] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 828375223850597910, i64 -6778762311720098181] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -8982060385812345499, i64 -6642623361164338614] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -8982060385812345499, i64 -6642623361164338614] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -5806720326468968333, i64 -6505472215811556472] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -5806720326468968333, i64 -6505472215811556472] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 5275443057572480122, i64 -6367293711483614761] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 5275443057572480122, i64 -6367293711483614761] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -8384384577920018687, i64 -6228072340656047720] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -8384384577920018687, i64 -6228072340656047720] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 9216159771693084476, i64 -6087792242013818111] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 9216159771693084476, i64 -6087792242013818111] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -3024056109496579117, i64 -5946437189606900431] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -3024056109496579117, i64 -5946437189606900431] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 463065227184862173, i64 -5803990581587148516] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" zeroinitializer], [193 x %"struct.bucle_libm_rt::fputil::DyadicFloat"] [%"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6789471123950077744, i64 -9205451325471872014] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -136, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6762740054781747756, i64 -251271798454378665] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -136, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -4377662857225037655, i64 -538402476814814335] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -136, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 8120734306565104196, i64 -825550614438496580] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -136, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 2113456581838901680, i64 -1112716213448809856] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -136, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -5844097579422146517, i64 -1399899275969526010] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -136, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 4660021285947941586, i64 -1687099804124804371] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -136, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -2398932470417166599, i64 -1974317800039191851] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -136, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 4162942319787542432, i64 -2261553265837623031] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -136, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6046816910478041951, i64 -2548806203645420264] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -136, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 2717957849121506130, i64 -2836076615588293762] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -136, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 4336143912458248280, i64 -3123364503792341695] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -136, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 5709713729578585658, i64 -3410669870384050283] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -136, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -3386717030382401849, i64 -3697992717490293892] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -136, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 8468937667851764690, i64 -3985333047238335126] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -136, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -5523474629214023547, i64 -4272690861755824926] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -136, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 4361452351932756756, i64 -4560066163170802659] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -136, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 8103750644941760877, i64 -4847458953611696218] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -136, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -4162480355814123390, i64 -5134869235207322112] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -136, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 8279786153891455771, i64 -5494156687381944924] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -136, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -4329598780183581900, i64 -5781606331861217497] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -136, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 2160339858643036227, i64 -6069073474416561096] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -136, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -259068953037770222, i64 -6356558117178444915] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -136, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -1748355983899090348, i64 -6644060262277727258] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -136, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -5616233532030088095, i64 -6931579911845655642] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -136, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6061134654867080552, i64 -7219117068013866888] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -136, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -3338628725428595849, i64 -7506671732914387216] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -136, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -1014675614876699251, i64 -7794243908679632340] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -136, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -3751657179188748651, i64 -8081833597442407563] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -136, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 2819363336731293869, i64 -8369440801335907872] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -136, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -2093761161088935307, i64 -8657065522493718035] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -136, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -42817174145528473, i64 -8944707763049812690] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -137, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 4356153453621633942, i64 -17990976567561275] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -137, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -500507922323306772, i64 -593345548079856337] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -137, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -3870908564121846558, i64 -1168735171197248610] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -137, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 3964119277184233759, i64 -1744159850190808266] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -137, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 9100925852949494664, i64 -2319619589332386176] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -137, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 5726935845454398350, i64 -2895114392894614097] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -137, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 8318340393609930568, i64 -3470644265150904867] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -137, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 7427710030605414245, i64 -4046209210375452592] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -137, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -1811654155166312574, i64 -4621809232843232839] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -137, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 7748001197721489529, i64 -5197444336830002823] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -137, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -7495626056018398658, i64 -5773114526612301603] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -137, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -7476397003393341937, i64 -6348819806467450267] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -137, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 8185799226301430195, i64 -6924560180673552126] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -137, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 4885588277010438806, i64 -7500335653509492904] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -137, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 8893784942859910464, i64 -8076146229254940929] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -137, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -768098447490874449, i64 -8651991912190347323] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -138, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 2774934880794589753, i64 -9001339484340768] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -138, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -9023717505384392662, i64 -1160833159803958029] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -138, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -2708534779453629456, i64 -2312735220195596114] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -138, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -2696562186252652012, i64 -3464707529226423443] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -138, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -5443438253931742458, i64 -4616750095465175936] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -138, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -5672465899552754400, i64 -5768862927482157395] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -138, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6308404457262680777, i64 -6921046033849239886] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -138, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6329974011235251612, i64 -8073299423139864122] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -139, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 4347879750226264739, i64 -4502134148528077] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -139, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 3384714827742935082, i64 -2309290095877140815] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -139, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 4007845770419371875, i64 -4614218674912312745] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -139, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 4582178941339088727, i64 -6919287888413482128] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -140, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -2449274133035330403, i64 -2251433376905083] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -140, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -1374926190850685390, i64 -4612952501224993755] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -141, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 8301195658835127634, i64 -1125808289261432] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -142, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -8656516450721184908, i64 -562927047977592] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 0, %"struct.bucle_libm_rt::BigInt" zeroinitializer }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -141, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 4943152207653686373, i64 -9223090550424294716] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -140, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 5687826519406562507, i64 -9222809041084175292] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -140, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -2311674473042480044, i64 -4610419226392130522] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -139, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -7373549558730821997, i64 -9222245953662434235] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -139, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 7764735785215215796, i64 -6915769451040758918] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -139, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -7521312917082193155, i64 -4609152124991782283] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -139, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -4097071918543853379, i64 -2302393958318321923] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -138, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -900235995474728475, i64 -9221119503764798354] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -138, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6240624222998489692, i64 -8067599554001509773] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -138, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 3300952469894377512, i64 -6914009158120753160] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -138, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6875156609094794139, i64 -5760348307517634322] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -138, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -5436224355046034527, i64 -4606616993585682356] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -138, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 1502468764847309882, i64 -3452815207716849263] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -138, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -2299467965025657486, i64 -2298942941301509567] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -138, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 7358340141148306496, i64 -1145000185728459921] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -137, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -4725418426332445821, i64 -9218865503047235174] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -137, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -7335877754153139373, i64 -8641823623183038690] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -137, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6103923400052081679, i64 -8064746485818446689] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -137, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 8850111766843264894, i64 -7487634086644699839] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -137, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 2251633155865230882, i64 -6910486421352248909] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -137, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -1079255948827017506, i64 -6333303485630754580] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -137, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6991918439115051571, i64 -5756085275169087245] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -137, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -2977175067238984038, i64 -5178831785655326825] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -137, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -888273908979647075, i64 -4601543012776762567] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -137, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -1809693914990067126, i64 -4024218952219892856] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -137, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -3572792163867544161, i64 -3446859599670425020] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -137, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 2935006488938569653, i64 -2869464950813275136] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -137, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6121251432307523686, i64 -2292035001332567839] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -137, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 2470953327383747654, i64 -1714569746911636124] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -137, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 7973940182307057179, i64 -1137069183233021157] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -137, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -3142749241155748224, i64 -559533305978472078] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -136, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 3715319473413521194, i64 -9214353092269248712] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -136, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 4608610166997582061, i64 -8925549833587079237] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -136, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -3730868082597696750, i64 -8636728911637189374] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -136, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 1925684232537475691, i64 -8347890324258868673] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -136, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 8080981092257956918, i64 -8059034069291010191] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -136, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 1721702908742864052, i64 -7770160144572110387] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -136, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 8075959474643118067, i64 -7481268547940269032] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -136, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -208843676898323186, i64 -7192359277233189107] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -136, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -8872885221161629129, i64 -6903432330288176707] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -136, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 3569997559466963892, i64 -6614487704942140947] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -136, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -4899038506035194712, i64 -6325525399031593862] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -136, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -7072588398923362192, i64 -6036545410392650308] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -136, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 5401944203117240621, i64 -5747547736861027869] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -136, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 8277085711579295485, i64 -5458532376272046758] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -136, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -1174916242019760009, i64 -5241759247396504956] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -136, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -5426695773292563048, i64 -4952712929247189863] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -136, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -2708214986194311950, i64 -4663648918085596942] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -136, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -2377650497720881925, i64 -4374567211745555396] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -136, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -2725137358955603908, i64 -4085467808060496595] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -136, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -1558404996403247578, i64 -3796350704863453978] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -136, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6238231681541767797, i64 -3507215899987062955] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -136, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6270027254098888075, i64 -3218063391263560811] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -136, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -685062253887863775, i64 -2928893176524786607] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -136, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6424164865968765978, i64 -2639705253602181082] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -136, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 7616548929113327092, i64 -2350499620326786558] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -136, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 2623697441966464195, i64 -2061276274529246840] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -136, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -7736276146117563574, i64 -1772035214039807120] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -136, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -389111684801741836, i64 -1482776436688313877] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -136, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -3819683113391939926, i64 -1193499940304214781] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -136, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 7533750881901243043, i64 -904205722716558596] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -136, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -1923426027413549859, i64 -614893781753995082] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -136, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -3785078107477271090, i64 -325564115244774894] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -136, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -1295524017733227516, i64 -36216721016749489] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 2339640571586587869, i64 -9096797835303461320] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -2553324639570937209, i64 -8952106407211621940] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 1874607125801040049, i64 -8807406112000959044] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -5517146838263145418, i64 -8662696948584599473] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 7697017067228185489, i64 -8517978915875470218] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -1667089834389567259, i64 -8373252012786298380] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -4601247599020020848, i64 -8228516238229611114] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 8366820538028342513, i64 -8083771591117735585] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -8937449221375475060, i64 -7939018070362798917] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 8745150362546930682, i64 -7794255674876728143] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -362734258557457716, i64 -7649484403571250158] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -2099219144355421143, i64 -7504704255357891667] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6402108379721549269, i64 -7359915229147979139] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -1117577993868394332, i64 -7215117323852638758] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 2155807628012553076, i64 -7106513067326182805] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 8909877526675331481, i64 -6961699621010638456] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6479550198082784857, i64 -6816877292614230126] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 1633364185826094961, i64 -6672046081047332486] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -45793370566845266, i64 -6527205985220119688] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -8838251918378808536, i64 -6382357004042565311] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 8500276822906181123, i64 -6237499136424442320] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 3937618134991903945, i64 -6092632381275323010] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 343842913054957785, i64 -5947756737504578960] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 4141034134478372770, i64 -5802872204021380983] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -7981136937419522450, i64 -5657978779734699076] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 8609566002328210380, i64 -5513076463553302371] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6187542847521395166, i64 -5368165254385759087] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -1757253537749245468, i64 -5223245151140436480] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -8027612438989876343, i64 -5078316152725500791] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -5161036887054378931, i64 -4933378258048917202] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 2960990792018111382, i64 -4788431466018449781] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 8230040555038024088, i64 -4643475775541661438] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 5707422252640522467, i64 -4498511185525913870] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 1300632296237882174, i64 -4353537694878367516] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 1272918374557442275, i64 -4208555302505981506] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 2032809405095402737, i64 -4063564007315513611] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -1349542049858684674, i64 -3918563808213520195] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 7831561534914171185, i64 -3809807815037198207] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 4549944917322655055, i64 -3664792031458330402] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 8699828836665016563, i64 -3519767340959928161] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6225227037057846923, i64 -3374733742447792126] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 2953829522720050905, i64 -3229691234827521297] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -2167745831401852039, i64 -3084639817004512982] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6664447667070149438, i64 -2939579487883962744] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6157583824526851757, i64 -2794510246370864357] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 4395388474654182128, i64 -2649432091370009753] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -7411413212726263777, i64 -2504345021785988973] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 4806240343240086989, i64 -2359249036523190116] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 5781275636842093504, i64 -2214144134485799293] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -4759519752960232124, i64 -2069030314577800574] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 1835525857955729775, i64 -1923907575702975938] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 3568610088309066908, i64 -1778775916764905228] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -3926250128756099513, i64 -1633635336666966096] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 5839645475376199684, i64 -1488485834312333954] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6966013107728286160, i64 -1343327408603981929] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -5582556018087069562, i64 -1198160058444680807] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -5265411079887454877, i64 -1089278688494103534] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -2358901381792397267, i64 -944095717904824926] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -993096555920423245, i64 -798903819846173173] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 5970641688046182546, i64 -653702993220159850] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 973169505235553868, i64 -508493236928593959] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -5938586886918831149, i64 -363274549873081877] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 1687958605286637545, i64 -218046930955027304] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 7346715941907941261, i64 -72810379075631220] } } }], [161 x %"struct.bucle_libm_rt::fputil::DyadicFloat"] [%"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -142, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 3984323652187744707, i64 -6917748924374391718] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -142, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 9182564611372316526, i64 -7061858649458943910] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -142, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 4419687224618757625, i64 -7205968443257795786] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -142, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -3685172833107985316, i64 -7350078305771012876] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -142, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 8204739191754422706, i64 -7494188236998660707] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -142, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6356817538602032456, i64 -7638298236940804809] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -142, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -7797186996720960147, i64 -7782408305597510711] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -142, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 2338829640136594682, i64 -7926518442968843941] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -142, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -2155142978173563040, i64 -8070628649054870030] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -142, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6588024542689158324, i64 -8214738923855654505] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -142, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 2002120472769184674, i64 -8358849267371262896] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -142, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -2045408633793802537, i64 -8502959679601760734] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -142, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 9219768278019220613, i64 -8647070160547213546] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -142, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6678644450752526632, i64 -8791180710207686863] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -142, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -3623456700351152152, i64 -8935291328583246215] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -142, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 1076371040935731805, i64 -9079402015673957130] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -143, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -8609981728339690380, i64 -281469250218664] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -143, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -925937277867077245, i64 -288503118292639932] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -143, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 5015448432060952547, i64 -576724904765757507] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -143, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 4013143544286126751, i64 -864946828669702451] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -143, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 5854504749633436792, i64 -1153168890004605824] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -143, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -1578217456610505861, i64 -1441391088770598687] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -143, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 3032346850312918851, i64 -1729613424967812099] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -143, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 651704133662140881, i64 -2017835898596377123] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -143, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 5680467093883888319, i64 -2306058509656424820] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -143, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -7832628222390463326, i64 -2594281258148086251] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -143, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 4489735423731248246, i64 -2882504144071492477] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -143, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -8667246796180888863, i64 -3170727167426774561] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -143, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 8603676436713584411, i64 -3458950328214063564] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -143, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -1929122892217470120, i64 -3747173626433490549] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -143, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 8724770157191756422, i64 -4035397062085186577] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -143, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6136377927159849174, i64 -4323620635169282712] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -143, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -4439014968820333772, i64 -4611844345685910016] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -143, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -2908262288752344929, i64 -4900068193635199552] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -143, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -3280945006801904979, i64 -5188292179017282383] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -143, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 7694401361978881939, i64 -5476516301832289572] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -143, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 2917292089864741477, i64 -5764740562080352183] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -143, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 7169007008650827038, i64 -6052964959761601280] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -143, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 4878863544735074956, i64 -6341189494876167926] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -143, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -4535557656138754058, i64 -6629414167424183186] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -143, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6668419325282415015, i64 -6917638977405778123] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -143, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -9019122314899348737, i64 -7205863924821083802] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -143, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -4098824047098372275, i64 -7494089009670231288] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -143, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6323933257761302629, i64 -7782314231953351645] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -143, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 3324115628121450724, i64 -8070539591670575938] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -143, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 3511879605132705064, i64 -8358765088822035233] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -143, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6340876785771009610, i64 -8646990723407860595] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -143, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 2007347582810562371, i64 -8935216495428183089] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -144, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -8608527479613683965, i64 -140736056715947] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -144, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -3289375400738940816, i64 -576592829836135860] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -144, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -1939904613037177078, i64 -1153045198485336433] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -144, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 3504196991192611428, i64 -1729497842004579798] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -144, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -4256635771673818674, i64 -2305950760394128090] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -144, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 5901117725040665424, i64 -2882403953654243440] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -144, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 2843586282814225614, i64 -3458857421785187983] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -144, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 3859958126908870406, i64 -4035311164787223853] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -144, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 875491418226301454, i64 -4611765182660613184] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -144, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -2655010792610385162, i64 -5188219475405618112] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -144, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 8252786241374444083, i64 -5764674043022500770] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -144, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 4772503548979993207, i64 -6341128885511523295] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -144, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6500755615945027491, i64 -6917584002872947823] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -144, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 7670160896646444403, i64 -7494039395107036490] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -144, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -4403927305685852785, i64 -8070495062214051433] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -144, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6016798188633566366, i64 -8646951004194254788] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -145, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6379497526151969816, i64 -70368386265771] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -145, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -409473419156841406, i64 -1152983351840998959] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -145, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 3192725436020528172, i64 -2305896885043681798] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -145, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -3569270325530080376, i64 -3458810967994838568] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -145, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 54718474554567995, i64 -4611725600694993544] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -145, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 2533411927947159336, i64 -5764640783144671007] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -145, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -3052467200443714795, i64 -6917556515344395236] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -145, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -563475786319566832, i64 -8070472797294690510] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -146, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6163326164231268098, i64 -35184282610603] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -146, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -7294444419632745835, i64 -2305869947188631020] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -146, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 3419912813327490, i64 -4611705809598939217] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -146, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 4997367573433729143, i64 -6917542771514583762] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -147, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6149815409730337880, i64 -17592163674827] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -147, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -2305629264408057953, i64 -4611695914022600715] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -148, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6148970986187120130, i64 -8796087429807] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -149, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -3074453827182447820, i64 -4398045113004] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" zeroinitializer, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -148, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -1537226913589825809, i64 -9223369837830821206] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -147, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6148886543716476500, i64 -9223367638805468500] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -147, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 2306056754528937887, i64 -4611676122813300726] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -146, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6148464330557951103, i64 -9223363240750568774] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -146, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 7303210588108756428, i64 -6917515283723889284] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -146, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 3419929120781442, i64 -4611666227180339119] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -146, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -4988601369297745941, i64 -2305816071118869696] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -145, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6141708908926157268, i64 -9223354444623992022] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -145, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 589445811163326482, i64 -8070428267073765171] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -145, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -3052467025681048125, i64 -6917501539763005811] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -145, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 3686333742156730841, i64 -5764574262691189644] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -145, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 54718996393094472, i64 -4611646435857792376] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -145, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -2416347977377221045, i64 -3458718059262289711] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -145, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 3192726751902318339, i64 -2305789132904157349] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -145, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 743450076106005647, i64 -1152859656782870994] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -144, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6033621807763287135, i64 -9223336852303728982] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -144, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6593261050109952603, i64 -8646871564479145362] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -144, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 4819447703202405939, i64 -8070406001772198296] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -144, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -976746276973098042, i64 -7493940164182625634] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -144, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6500761208350361206, i64 -6917474051710165223] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -144, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -3874400241213350741, i64 -6341007664354554914] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -144, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -970575888193146181, i64 -5764541002115532554] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -144, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -2078537104733598501, i64 -5188074064992835991] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -144, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 875508117059149942, i64 -4611606852986203072] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -144, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 4436440212545629501, i64 -4035139366095371646] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -144, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6379758760568152501, i64 -3458671604320079559] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -144, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -2745759706191793215, i64 -2882203567660064657] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -144, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -4256593663456529119, i64 -2305735256115064786] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -144, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -5142662316903846697, i64 -1729266669684817792] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -144, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 7283531124809608507, i64 -1152797808369061520] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -144, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -2712837097180520598, i64 -576328672167533816] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -143, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -4304216827310715348, i64 -9223301667394762070] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -143, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 2295634384058828850, i64 -8935066824407833551] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -143, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -7494113775976336146, i64 -8646831843977626083] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -143, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 8411876314762488157, i64 -8358596726104008586] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -143, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 3324210733192919807, i64 -8070361470786849982] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -143, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 7799467271969892479, i64 -7782126078026019193] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -143, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 512993521146955905, i64 -7493890547821385139] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -143, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 492633834367925955, i64 -7205654880172816742] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -143, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6668240368311699520, i64 -6917419075080182923] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -143, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 4976252292088818437, i64 -6629183132543352601] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -143, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -8955954691090766759, i64 -6340947052562194698] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -143, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 2845827550941090805, i64 -6052710835136578133] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -143, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 2917609123054757355, i64 -5764474480266371827] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -143, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -5852063520095444747, i64 -5476237987951444700] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -143, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 1331154949973216462, i64 -5188001358191665670] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -143, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -2619560961496588214, i64 -4899764590986903659] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -143, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -4438480606169024684, i64 -4611527686337027584] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -143, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -5847542815942553335, i64 -4323290644241906365] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -143, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -5109605231423449585, i64 -4035053464701408921] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -143, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 2971562295906854749, i64 -3746816147715404170] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -143, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 8604540227830609319, i64 -3458578693283761032] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -143, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 5457010010967417227, i64 -3170341101406348424] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -143, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 9102504748363637946, i64 -2882103372083035265] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -143, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 1680183576259314759, i64 -2593865505313690472] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -143, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 5681814556837694529, i64 -2305627501098182964] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -143, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -8281939092395485995, i64 -2017389359436381658] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -143, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 7645696115297636622, i64 -1729151080328155471] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -143, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -5899830203249956998, i64 -1440912663773373321] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -143, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 5856543181378688204, i64 -1152674109771904124] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -143, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 8915310898369403060, i64 -864435418323616798] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -143, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -8817127983060095721, i64 -576196589428380259] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -143, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -634975208219670580, i64 -287957623086063424] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -142, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 4919882372561769359, i64 -9223231296503043412] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -142, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 1222133779818108055, i64 -9079111675884608072] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -142, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -1315808088046700752, i64 -8934991986542435959] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -142, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -92793295299910770, i64 -8790872228476461529] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -142, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 9221928071134672500, i64 -8646752401686619240] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -142, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -4204778946684501097, i64 -8502632506172843551] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -142, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 4310533563606359515, i64 -8358512541935068918] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -142, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 7393947094073615765, i64 -8214392508973229800] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -142, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -2152099615884534572, i64 -8070272407287260654] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -142, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 7097936793260868057, i64 -7926152236877095936] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -142, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -5487756841990524988, i64 -7782031997742670105] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -142, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -5024394319386851936, i64 -7637911689883917617] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -142, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 8208948785931621329, i64 -7493791313300772929] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -142, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -1230661579446661114, i64 -7349670867993170499] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -142, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6730449794181468099, i64 -7205550353961044782] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -142, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 108618089094056346, i64 -7061429771204330236] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -142, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 3990050275255328041, i64 -6917309119722961318] } } }], [130 x %"struct.bucle_libm_rt::fputil::DyadicFloat"] [%"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -149, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 5535572005344973230, i64 -9079257982918538453] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -150, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 4995993406531952094, i64 -2199022906027] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -150, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -1082535033711651041, i64 -288232506992028077] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -150, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -7164336581607868620, i64 -576462816034891446] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -150, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 5197435915719951918, i64 -864693126151496143] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -150, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -890604259246109663, i64 -1152923437341842177] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -150, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6981613252161261284, i64 -1441153749605929554] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -150, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 5371251142053322032, i64 -1729384062943758283] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -150, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -725402741918181267, i64 -2017614377355328373] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -150, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6824735997528954145, i64 -2305844692840639830] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -150, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 5520088632501779606, i64 -2594075009399692663] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -150, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -584325464939924065, i64 -2882305327032486881] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -150, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6691144331105444347, i64 -3170535645739022490] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -150, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 5646464343487725013, i64 -3458765965519299499] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -150, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -464901002072703719, i64 -3746996286373317917] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -150, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6578411356836527139, i64 -4035226608301077750] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -150, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 5752760640880269864, i64 -4323456931302579007] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -150, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -364791517633165306, i64 -4611687255377821697] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -150, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6484243769225267841, i64 -4899917580526805826] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -150, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 5841226299989265051, i64 -5188147906749531403] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -150, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -281792766499205279, i64 -5476378234045998437] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -150, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6406481853337973800, i64 -5764608562416206934] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -150, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 5913976505559328777, i64 -6052838891860156903] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -150, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -213834094115943432, i64 -6341069222377848353] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -150, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6343099484810166357, i64 -6629299553969281290] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -150, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 5972992851763874601, i64 -6917529886634455723] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -150, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -158978436501694858, i64 -7205760220373371661] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -150, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6292204129852552809, i64 -7493990555186029110] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -150, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6020123342199139472, i64 -7782220891072428079] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -150, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -115422320253941915, i64 -8070451228032568577] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -150, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6252036845256998374, i64 -8358681566066450610] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -150, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6057082389878211762, i64 -8646911905174074187] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -150, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -81495862555306191, i64 -8935142245355439317] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -151, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6004799516904555315, i64 -1099511540395] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -151, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6275842439259432996, i64 -576461784169236910] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -151, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -111325542359040927, i64 -1152922470974416577] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -151, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6051706739187253447, i64 -1729383159927079411] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -151, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6233392361572436717, i64 -2305843851027225430] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -151, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -73040688994801337, i64 -2882304544274854649] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -151, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6086108392901307750, i64 -3458765239669967083] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -151, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6202601778436517516, i64 -4035225937212562750] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -151, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -45598942965635725, i64 -4611686636902641665] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -151, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6110453639694285158, i64 -5188147338740203843] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -151, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6181110588610126514, i64 -5764608042725249302] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -151, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -26729263437340371, i64 -6341068748857778057] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -151, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6126924459991717124, i64 -6917529457137790123] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -151, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6166825872077731627, i64 -7493990167565285518] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -151, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -14427790805709662, i64 -8070450880140264257] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -151, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6137435652985155690, i64 -8646911594862726355] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -152, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6130900293586028638, i64 -549755792043] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -152, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -13915693416960029, i64 -1152921987790649777] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -152, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6159474400469092508, i64 -2305843430120474326] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -152, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6141063903640452835, i64 -3458764876745265723] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -152, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -5699868074547617, i64 -4611686327665024001] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -152, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6152939178540151335, i64 -5764607782879749190] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -152, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6146165912248997203, i64 -6917529242389441323] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -152, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -1803473899086645, i64 -8070450706194100433] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -153, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6146662891476519047, i64 -274877901483] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -153, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6150234654918125705, i64 -2305843219667087798] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -153, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -712483522058650, i64 -4611686173046208257] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -153, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6148571093857957205, i64 -6917529135015262923] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -154, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6148633216263161992, i64 -137438952107] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -154, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -89060441053594, i64 -4611686095736798657] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -155, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6148879506864638089, i64 -68719476395] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -156, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6148910293190019209, i64 -34359738283] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" zeroinitializer, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -155, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6148912492213255100, i64 -9223372019674906582] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -154, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6148897099050367932, i64 -9223372002495037270] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -154, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 89060442646118, i64 -4611685941117976000] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -153, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6148773953746484156, i64 -9223371968135298390] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -153, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6149258288625317205, i64 -6917528920266898123] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -153, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 712483547539047, i64 -4611685863808562944] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -153, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6147594727499835528, i64 -2305842798760292790] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -152, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6147788791302831035, i64 -9223371899415819606] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -152, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 1803473995832526, i64 -8070450358301749456] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -152, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6151663470387877208, i64 -6917528812892711723] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -152, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6144890203669017118, i64 -5764607263188706374] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -152, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 5699868482233966, i64 -4611685709189733376] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -152, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6156765479440908027, i64 -3458764150895792699] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -152, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6138354981122771061, i64 -2305842588306884310] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -152, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 13915694661120029, i64 -1152921021423008176] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -151, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6139907491552279462, i64 -9223371761976857942] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -151, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6160393730651025575, i64 -8646910974239952083] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -151, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 14427792353643768, i64 -8070450184355562304] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -151, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6131003508366882483, i64 -7493989392323688590] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -151, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6170904925102757287, i64 -6917528598144330923] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -151, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 26729266783035911, i64 -6341067801817489288] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -151, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6116718789641052562, i64 -5764607003343163670] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -151, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6187375748051401438, i64 -5188146202721354051] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -151, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 45598949488617305, i64 -4611685399952060416] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -151, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6095227596036516895, i64 -4035224595035282750] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -151, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6211720999304949880, i64 -3458763787971021035] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -151, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 73040700749425952, i64 -2882302978759275256] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -151, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6064437006801864228, i64 -2305842167400045398] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -151, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6246122660088514224, i64 -1729381353893331443] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -151, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 111325562265600927, i64 -1152920538239133376] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -151, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6021986919760600915, i64 -576459720437451182] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -150, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6076857090326640913, i64 -9223371487098918230] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -150, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 81495878585163163, i64 -8935141076050592980] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -150, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6240747011205172319, i64 -8646910663928525643] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -150, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6045792515703076037, i64 -8358680250732716210] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -150, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 115422345020887605, i64 -8070449836463164672] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -150, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6277706068677179726, i64 -7782219421119871023] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -150, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6005625220165756789, i64 -7493989004702835254] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -150, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 158978473457526768, i64 -7205758587212057356] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -150, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6324836572652199810, i64 -6917528168647537323] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -150, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -5954729850208168124, i64 -6629297749009275146] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -150, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 213834147647072059, i64 -6341067328297270816] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -150, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6383852937128363887, i64 -6052836906511524327] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -150, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -5891347461585375261, i64 -5764606483652035670] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -150, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 281792842081925279, i64 -5476376059718804836] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -150, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6456603166846204330, i64 -5188145634711831819] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -150, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -5813585519308051702, i64 -4899915208631116610] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -150, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 364791622000870598, i64 -4611684781476659200] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -150, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6545068857294626537, i64 -4323454353248459583] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -150, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -5719417897636507271, i64 -4035223923946517750] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -150, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 464901143395046528, i64 -3746993493570833692] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -150, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6651365194716880905, i64 -3458763062121407403] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -150, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -5606684880074716131, i64 -3170532629598238874] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -150, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 584325653013917895, i64 -2882302196001328096] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -150, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6777740956116534804, i64 -2594071761330675063] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -150, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -5473093159364344816, i64 -2305841325586279766] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -150, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 725402988371247815, i64 -2017610888768142196] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -150, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6926578509263444551, i64 -1729380450876262347] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -150, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -5316215837478780256, i64 -1441150011910640210] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -150, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 890604577751069663, i64 -1152919571871275776] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -150, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 7100393812699727382, i64 -864689130758169039] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -150, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -5133492425617157803, i64 -576458688571319990] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -150, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 1082535440213659054, i64 -288228245310728620] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -149, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -5572453828981909094, i64 -9223370937342973270] } } }] }, align 16
@_ZN13bucle_libm_rt4math12log_internal10BIG_COEFFSE = internal constant [3 x %"struct.bucle_libm_rt::fputil::DyadicFloat"] [%"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -129, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -5360311714475845604, i64 -9223372036854339824] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -129, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -2448331155046806610, i64 -6148914691236517187] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 0, i64 -9223372036854775808] } } }], align 16
@_ZN13bucle_libm_rt25common_constants_internalL2S2E = internal unnamed_addr constant [193 x i32] [i32 257, i32 253, i32 249, i32 245, i32 241, i32 237, i32 233, i32 229, i32 225, i32 221, i32 217, i32 213, i32 209, i32 205, i32 201, i32 197, i32 193, i32 189, i32 185, i32 180, i32 176, i32 172, i32 168, i32 164, i32 160, i32 156, i32 152, i32 148, i32 144, i32 140, i32 136, i32 132, i32 128, i32 124, i32 120, i32 116, i32 112, i32 108, i32 104, i32 100, i32 96, i32 92, i32 88, i32 84, i32 80, i32 76, i32 72, i32 68, i32 64, i32 60, i32 56, i32 52, i32 48, i32 44, i32 40, i32 36, i32 32, i32 28, i32 24, i32 20, i32 16, i32 12, i32 8, i32 4, i32 0, i32 -4, i32 -8, i32 -12, i32 -16, i32 -20, i32 -24, i32 -28, i32 -32, i32 -36, i32 -40, i32 -44, i32 -48, i32 -52, i32 -56, i32 -60, i32 -64, i32 -68, i32 -72, i32 -76, i32 -80, i32 -84, i32 -88, i32 -92, i32 -96, i32 -100, i32 -104, i32 -108, i32 -112, i32 -116, i32 -120, i32 -124, i32 -128, i32 -132, i32 -136, i32 -140, i32 -144, i32 -148, i32 -152, i32 -156, i32 -160, i32 -164, i32 -168, i32 -172, i32 -176, i32 -180, i32 -183, i32 -187, i32 -191, i32 -195, i32 -199, i32 -203, i32 -207, i32 -211, i32 -215, i32 -219, i32 -223, i32 -227, i32 -231, i32 -235, i32 -239, i32 -243, i32 -247, i32 -251, i32 -255, i32 -259, i32 -263, i32 -267, i32 -271, i32 -275, i32 -279, i32 -283, i32 -287, i32 -291, i32 -295, i32 -299, i32 -303, i32 -307, i32 -311, i32 -314, i32 -318, i32 -322, i32 -326, i32 -330, i32 -334, i32 -338, i32 -342, i32 -346, i32 -350, i32 -354, i32 -358, i32 -362, i32 -366, i32 -370, i32 -374, i32 -378, i32 -382, i32 -386, i32 -390, i32 -394, i32 -398, i32 -402, i32 -405, i32 -409, i32 -413, i32 -417, i32 -421, i32 -425, i32 -429, i32 -433, i32 -437, i32 -441, i32 -445, i32 -449, i32 -453, i32 -457, i32 -461, i32 -465, i32 -469, i32 -473, i32 -477, i32 -480, i32 -484, i32 -488, i32 -492, i32 -496, i32 -500, i32 -504, i32 -508], align 8
@_ZN13bucle_libm_rt25common_constants_internalL2S3E = internal unnamed_addr constant [161 x i32] [i32 80, i32 79, i32 78, i32 77, i32 76, i32 75, i32 74, i32 73, i32 72, i32 71, i32 70, i32 69, i32 68, i32 67, i32 66, i32 65, i32 64, i32 63, i32 62, i32 61, i32 60, i32 59, i32 58, i32 57, i32 56, i32 55, i32 54, i32 53, i32 52, i32 51, i32 50, i32 49, i32 48, i32 47, i32 46, i32 45, i32 44, i32 43, i32 42, i32 41, i32 40, i32 39, i32 38, i32 37, i32 36, i32 35, i32 34, i32 33, i32 32, i32 31, i32 30, i32 29, i32 28, i32 27, i32 26, i32 25, i32 24, i32 23, i32 22, i32 21, i32 20, i32 19, i32 18, i32 17, i32 16, i32 15, i32 14, i32 13, i32 12, i32 11, i32 10, i32 9, i32 8, i32 7, i32 6, i32 5, i32 4, i32 3, i32 2, i32 1, i32 0, i32 -1, i32 -2, i32 -3, i32 -4, i32 -5, i32 -6, i32 -7, i32 -8, i32 -9, i32 -10, i32 -11, i32 -12, i32 -13, i32 -14, i32 -15, i32 -16, i32 -17, i32 -18, i32 -19, i32 -20, i32 -21, i32 -22, i32 -23, i32 -24, i32 -25, i32 -26, i32 -27, i32 -28, i32 -29, i32 -30, i32 -31, i32 -32, i32 -33, i32 -34, i32 -35, i32 -36, i32 -37, i32 -38, i32 -39, i32 -40, i32 -41, i32 -42, i32 -43, i32 -44, i32 -45, i32 -46, i32 -47, i32 -48, i32 -49, i32 -50, i32 -51, i32 -52, i32 -53, i32 -54, i32 -55, i32 -56, i32 -57, i32 -58, i32 -59, i32 -60, i32 -61, i32 -62, i32 -63, i32 -64, i32 -65, i32 -66, i32 -67, i32 -68, i32 -69, i32 -70, i32 -71, i32 -72, i32 -73, i32 -74, i32 -75, i32 -76, i32 -77, i32 -78, i32 -79, i32 -80], align 8
@_ZN13bucle_libm_rt25common_constants_internalL2S4E = internal unnamed_addr constant [130 x i32] [i32 65, i32 64, i32 63, i32 62, i32 61, i32 60, i32 59, i32 58, i32 57, i32 56, i32 55, i32 54, i32 53, i32 52, i32 51, i32 50, i32 49, i32 48, i32 47, i32 46, i32 45, i32 44, i32 43, i32 42, i32 41, i32 40, i32 39, i32 38, i32 37, i32 36, i32 35, i32 34, i32 33, i32 32, i32 31, i32 30, i32 29, i32 28, i32 27, i32 26, i32 25, i32 24, i32 23, i32 22, i32 21, i32 20, i32 19, i32 18, i32 17, i32 16, i32 15, i32 14, i32 13, i32 12, i32 11, i32 10, i32 9, i32 8, i32 7, i32 6, i32 5, i32 4, i32 3, i32 2, i32 1, i32 0, i32 -1, i32 -2, i32 -3, i32 -4, i32 -5, i32 -6, i32 -7, i32 -8, i32 -9, i32 -10, i32 -11, i32 -12, i32 -13, i32 -14, i32 -15, i32 -16, i32 -17, i32 -18, i32 -19, i32 -20, i32 -21, i32 -22, i32 -23, i32 -24, i32 -25, i32 -26, i32 -27, i32 -28, i32 -29, i32 -30, i32 -31, i32 -32, i32 -33, i32 -34, i32 -35, i32 -36, i32 -37, i32 -38, i32 -39, i32 -40, i32 -41, i32 -42, i32 -43, i32 -44, i32 -45, i32 -46, i32 -47, i32 -48, i32 -49, i32 -50, i32 -51, i32 -52, i32 -53, i32 -54, i32 -55, i32 -56, i32 -57, i32 -58, i32 -59, i32 -60, i32 -61, i32 -62, i32 -63, i32 -64], align 8
@switch.table._ZN13bucle_libm_rt8internalL15b36_char_to_intEc = private unnamed_addr constant [74 x i32] [i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7, i32 8, i32 9, i32 0, i32 0, i32 0, i32 0, i32 0, i32 0, i32 0, i32 10, i32 11, i32 12, i32 13, i32 14, i32 15, i32 16, i32 17, i32 18, i32 19, i32 20, i32 21, i32 22, i32 23, i32 24, i32 25, i32 26, i32 27, i32 28, i32 29, i32 30, i32 31, i32 32, i32 33, i32 34, i32 35, i32 0, i32 0, i32 0, i32 0, i32 0, i32 0, i32 10, i32 11, i32 12, i32 13, i32 14, i32 15, i32 16, i32 17, i32 18, i32 19, i32 20, i32 21, i32 22, i32 23, i32 24, i32 25, i32 26, i32 27, i32 28, i32 29, i32 30, i32 31, i32 32, i32 33, i32 34, i32 35], align 4
@_ZZN19bucle_libm_rt_hypot6fputil7generic15quick_get_roundEvE1x = internal global float 0x3E70000000000000, align 4
@.str.5.154 = private unnamed_addr constant [13 x i8] c"array index \00", align 1
@.str.6.155 = private unnamed_addr constant [16 x i8] c" out of range [\00", align 1
@.str.7.156 = private unnamed_addr constant [3 x i8] c", \00", align 1
@.str.163 = private unnamed_addr constant [34 x i8] c"runtime error: out of memory in '\00", align 1
@.str.2.165 = private unnamed_addr constant [17 x i8] c"runtime error: '\00", align 1
@.str.3.166 = private unnamed_addr constant [15 x i8] c"' cannot hold \00", align 1
@.str.5.168 = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@.str.6.169 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@bucle_arc_registry = linkonce_odr local_unnamed_addr global [64 x ptr] zeroinitializer, comdat
@bucle_arc_count = linkonce_odr local_unnamed_addr global i32 1, comdat
@.bucle_arc_site = private unnamed_addr constant [18 x i8] c"ARC type registry\00", align 1
@pool_current_page = internal unnamed_addr global [17 x ptr] zeroinitializer, align 16
@pool_empty_count = internal unnamed_addr global i32 0, align 4
@pool_empty_pages = internal unnamed_addr global ptr null, align 8
@pool_partial_pages = internal unnamed_addr global [17 x ptr] zeroinitializer, align 16
@str.183 = private unnamed_addr constant [2 x i8] c")\00", align 1
@str.184 = private unnamed_addr constant [2 x i8] c"'\00", align 1
@str.185 = private unnamed_addr constant [10 x i8] c" elements\00", align 1

; Function Attrs: uwtable
define noundef i64 @main() local_unnamed_addr #0 {
buchar_variant_typename.exit:
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(24) @__bucle.src.5.value, i8 0, i64 24, i1 false)
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(24) @__bucle.src.9.int_value, i8 0, i64 24, i1 false)
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(24) @__bucle.src.11.float_value, i8 0, i64 24, i1 false)
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(24) @__bucle.src.13.complex_value, i8 0, i64 24, i1 false)
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(24) @__bucle.src.12.string_value, i8 0, i64 24, i1 false)
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(24) @__bucle.src.4.copy, i8 0, i64 24, i1 false)
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(24) @__bucle.src.11.transitions, i8 0, i64 24, i1 false)
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(24) @__bucle.src.8.returned, i8 0, i64 24, i1 false)
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(24) @__bucle.src.12.record_value, i8 0, i64 24, i1 false)
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(32) @__bucle.src.11.tuple_value, i8 0, i64 32, i1 false)
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(24) @__bucle.src.13.tuple_payload, i8 0, i64 24, i1 false)
  store ptr null, ptr @__bucle.src.5.items, align 8
  %0 = alloca { i64, [2 x i64] }, align 8
  %1 = alloca { i64, [2 x i64] }, align 8
  %2 = alloca { i64, [2 x i64] }, align 8
  %3 = alloca { i64, [2 x i64] }, align 8
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(24) @__bucle.src.6.target, i8 0, i64 24, i1 false)
  %4 = alloca { i64, [2 x i64] }, align 8
  %5 = alloca { i64, [2 x i64] }, align 8
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(24) @__bucle.src.13.default_value, i8 0, i64 24, i1 false)
  %6 = tail call noundef nonnull ptr @buchar_string_from_literal(ptr noundef nonnull @.str.3.74, i64 noundef 3) #45
  %7 = load i64, ptr @__bucle.src.13.default_value, align 16
  %8 = icmp eq i64 %7, 0
  tail call void @buchar_variant_print_noeol(ptr nonnull @__bucle.src.13.default_value)
  %putchar.i = tail call i32 @putchar(i32 32)
  %9 = getelementptr inbounds nuw i8, ptr %6, i64 16
  %10 = load ptr, ptr %9, align 8, !tbaa !44
  %11 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.168, ptr noundef %10) #45
  %putchar.i68 = tail call i32 @putchar(i32 32)
  %12 = select i1 %8, ptr @.str.3, ptr @.str.4
  %13 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.168, ptr noundef nonnull %12) #45
  %putchar.i69 = tail call i32 @putchar(i32 10)
  %hdr.i = getelementptr i8, ptr %6, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 8
  %rc1.i = add i64 %rc.i, -1
  store i64 %rc1.i, ptr %hdr.i, align 8
  %14 = icmp eq i64 %rc1.i, 0
  br i1 %14, label %do_free.i, label %buchar_variant_typename.exit70

do_free.i:                                        ; preds = %buchar_variant_typename.exit
  %tidp.i = getelementptr i8, ptr %6, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 4
  %15 = add i32 %tid.i, -1
  %16 = icmp ult i32 %15, 63
  br i1 %16, label %lookup_desc.i, label %skip_dtor.i

lookup_desc.i:                                    ; preds = %do_free.i
  %idx.i = zext nneg i32 %tid.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %17 = icmp eq ptr %desc.i, null
  br i1 %17, label %skip_dtor.i, label %read_dtor.i

read_dtor.i:                                      ; preds = %lookup_desc.i
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %18 = icmp eq ptr %dtor.i, null
  br i1 %18, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %read_dtor.i
  tail call void %dtor.i(ptr nonnull %6)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @bucle_pool_free(ptr %hdr.i)
  br label %buchar_variant_typename.exit70

buchar_variant_typename.exit70:                   ; preds = %buchar_variant_typename.exit, %skip_dtor.i
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(24) @__bucle.src.5.value, i8 0, i64 24, i1 false)
  store i64 7, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.5.value, i64 8), align 8
  %19 = tail call noundef nonnull ptr @buchar_string_from_literal(ptr noundef nonnull @.str.3.74, i64 noundef 3) #45
  %20 = load i64, ptr @__bucle.src.5.value, align 16
  %21 = icmp eq i64 %20, 0
  %22 = icmp eq i64 %20, 1
  tail call void @buchar_variant_print_noeol(ptr nonnull @__bucle.src.5.value)
  %putchar.i71 = tail call i32 @putchar(i32 32)
  %23 = getelementptr inbounds nuw i8, ptr %19, i64 16
  %24 = load ptr, ptr %23, align 8, !tbaa !44
  %25 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.168, ptr noundef %24) #45
  %putchar.i72 = tail call i32 @putchar(i32 32)
  %26 = select i1 %21, ptr @.str.3, ptr @.str.4
  %27 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.168, ptr noundef nonnull %26) #45
  %putchar.i73 = tail call i32 @putchar(i32 32)
  %28 = select i1 %22, ptr @.str.3, ptr @.str.4
  %29 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.168, ptr noundef nonnull %28) #45
  %putchar.i74 = tail call i32 @putchar(i32 10)
  %hdr.i75 = getelementptr i8, ptr %19, i64 -16
  %rc.i76 = load i64, ptr %hdr.i75, align 8
  %rc1.i77 = add i64 %rc.i76, -1
  store i64 %rc1.i77, ptr %hdr.i75, align 8
  %30 = icmp eq i64 %rc1.i77, 0
  br i1 %30, label %do_free.i78, label %bucle_arc_release.exit90

do_free.i78:                                      ; preds = %buchar_variant_typename.exit70
  %tidp.i79 = getelementptr i8, ptr %19, i64 -8
  %tid.i80 = load i32, ptr %tidp.i79, align 4
  %31 = add i32 %tid.i80, -1
  %32 = icmp ult i32 %31, 63
  br i1 %32, label %lookup_desc.i82, label %skip_dtor.i81

lookup_desc.i82:                                  ; preds = %do_free.i78
  %idx.i83 = zext nneg i32 %tid.i80 to i64
  %slot.i84 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i83
  %desc.i85 = load ptr, ptr %slot.i84, align 8
  %33 = icmp eq ptr %desc.i85, null
  br i1 %33, label %skip_dtor.i81, label %read_dtor.i86

read_dtor.i86:                                    ; preds = %lookup_desc.i82
  %dtorp.i87 = getelementptr inbounds nuw i8, ptr %desc.i85, i64 16
  %dtor.i88 = load ptr, ptr %dtorp.i87, align 8
  %34 = icmp eq ptr %dtor.i88, null
  br i1 %34, label %skip_dtor.i81, label %call_dtor.i89

call_dtor.i89:                                    ; preds = %read_dtor.i86
  tail call void %dtor.i88(ptr nonnull %19)
  br label %skip_dtor.i81

skip_dtor.i81:                                    ; preds = %call_dtor.i89, %read_dtor.i86, %lookup_desc.i82, %do_free.i78
  tail call void @bucle_pool_free(ptr %hdr.i75)
  br label %bucle_arc_release.exit90

bucle_arc_release.exit90:                         ; preds = %buchar_variant_typename.exit70, %skip_dtor.i81
  %35 = load i64, ptr @__bucle.src.5.value, align 16
  %36 = icmp eq i64 %35, 0
  br i1 %36, label %variant_as_ok_11, label %if.merge10

if.merge10:                                       ; preds = %variant_as_ok_11, %bucle_arc_release.exit90
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(24) @__bucle.src.9.int_value, ptr noundef nonnull align 16 dereferenceable(24) @__bucle.src.5.value, i64 24, i1 false)
  %37 = load i64, ptr @__bucle.src.9.int_value, align 16, !tbaa !49
  %38 = icmp eq i64 %37, 3
  br i1 %38, label %39, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit

39:                                               ; preds = %if.merge10
  %40 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.9.int_value, i64 8), align 8, !tbaa !51
  %41 = icmp eq i64 %40, 0
  br i1 %41, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit, label %do_retain.i.i.i

do_retain.i.i.i:                                  ; preds = %39
  %42 = inttoptr i64 %40 to ptr
  %hdr.i.i.i = getelementptr i8, ptr %42, i64 -16
  %rc.i.i.i = load i64, ptr %hdr.i.i.i, align 4
  %43 = add i64 %rc.i.i.i, 1
  store i64 %43, ptr %hdr.i.i.i, align 4
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit

__arc_elem_witness_tagged_union_int_float_complex_string.exit: ; preds = %if.merge10, %39, %do_retain.i.i.i
  store i64 0, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.11.float_value, i64 16), align 16
  store i64 1, ptr @__bucle.src.11.float_value, align 16
  store double 2.500000e+00, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.11.float_value, i64 8), align 8
  store i64 2, ptr @__bucle.src.13.complex_value, align 16
  store <2 x double> <double 3.000000e+00, double -4.000000e+00>, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.13.complex_value, i64 8), align 8
  %44 = tail call ptr @buchar_string_from_literal(ptr nonnull @.str.lit.223, i64 5)
  store i64 0, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.12.string_value, i64 16), align 16
  store i64 3, ptr @__bucle.src.12.string_value, align 16
  store ptr %44, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.12.string_value, i64 8), align 8
  tail call fastcc void @__bucle.src.8.describe(ptr nonnull @__bucle.src.9.int_value)
  tail call fastcc void @__bucle.src.8.describe(ptr nonnull @__bucle.src.11.float_value)
  tail call fastcc void @__bucle.src.8.describe(ptr nonnull @__bucle.src.13.complex_value)
  tail call fastcc void @__bucle.src.8.describe(ptr nonnull @__bucle.src.12.string_value)
  %45 = load i64, ptr @__bucle.src.5.value, align 16, !tbaa !49
  %46 = icmp eq i64 %45, 3
  br i1 %46, label %47, label %buchar_variant_typename.exit92

47:                                               ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit
  %48 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.5.value, i64 8), align 8, !tbaa !51
  %49 = inttoptr i64 %48 to ptr
  %50 = icmp eq i64 %48, 0
  br i1 %50, label %buchar_variant_typename.exit92, label %do_release.i.i.i

do_release.i.i.i:                                 ; preds = %47
  %hdr.i.i4.i = getelementptr i8, ptr %49, i64 -16
  %rc.i.i5.i = load i64, ptr %hdr.i.i4.i, align 4
  %rc1.i.i.i = add i64 %rc.i.i5.i, -1
  store i64 %rc1.i.i.i, ptr %hdr.i.i4.i, align 4
  %51 = icmp eq i64 %rc1.i.i.i, 0
  br i1 %51, label %do_free.i.i.i, label %buchar_variant_typename.exit92

do_free.i.i.i:                                    ; preds = %do_release.i.i.i
  %tidp.i.i.i = getelementptr i8, ptr %49, i64 -8
  %tid.i.i.i = load i32, ptr %tidp.i.i.i, align 4
  %52 = add i32 %tid.i.i.i, -1
  %53 = icmp ult i32 %52, 63
  br i1 %53, label %lookup_desc.i.i.i, label %skip_dtor.i.i.i

lookup_desc.i.i.i:                                ; preds = %do_free.i.i.i
  %idx.i.i.i = zext nneg i32 %tid.i.i.i to i64
  %slot.i.i.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i
  %desc.i.i.i = load ptr, ptr %slot.i.i.i, align 8
  %54 = icmp eq ptr %desc.i.i.i, null
  br i1 %54, label %skip_dtor.i.i.i, label %read_dtor.i.i.i

read_dtor.i.i.i:                                  ; preds = %lookup_desc.i.i.i
  %dtorp.i.i.i = getelementptr inbounds nuw i8, ptr %desc.i.i.i, i64 16
  %dtor.i.i.i = load ptr, ptr %dtorp.i.i.i, align 8
  %55 = icmp eq ptr %dtor.i.i.i, null
  br i1 %55, label %skip_dtor.i.i.i, label %call_dtor.i.i.i

call_dtor.i.i.i:                                  ; preds = %read_dtor.i.i.i
  tail call void %dtor.i.i.i(ptr nonnull %49) #45
  br label %skip_dtor.i.i.i

skip_dtor.i.i.i:                                  ; preds = %call_dtor.i.i.i, %read_dtor.i.i.i, %lookup_desc.i.i.i, %do_free.i.i.i
  tail call void @bucle_pool_free(ptr %hdr.i.i4.i)
  br label %buchar_variant_typename.exit92

buchar_variant_typename.exit92:                   ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit, %47, %do_release.i.i.i, %skip_dtor.i.i.i
  store i64 0, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.5.value, i64 16), align 16
  store i64 1, ptr @__bucle.src.5.value, align 16
  store double 2.500000e+00, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.5.value, i64 8), align 8
  %56 = tail call noundef nonnull ptr @buchar_string_from_literal(ptr noundef nonnull @.str.4.75, i64 noundef 5) #45
  %57 = load i64, ptr @__bucle.src.5.value, align 16
  %58 = icmp eq i64 %57, 1
  br i1 %58, label %variant_as_ok_13, label %variant_as_fail_14

variant_as_ok_11:                                 ; preds = %bucle_arc_release.exit90
  %59 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.5.value, i64 8), align 8
  %60 = add i64 %59, 1
  %61 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.169, i64 noundef %60) #45
  %putchar.i93 = tail call i32 @putchar(i32 10)
  br label %if.merge10

variant_as_fail_14:                               ; preds = %buchar_variant_typename.exit92
  tail call void @buchar_variant_type_error(i64 %57, i64 1)
  unreachable

variant_as_ok_13:                                 ; preds = %buchar_variant_typename.exit92
  %62 = load double, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.5.value, i64 8), align 8
  tail call void @buchar_variant_print_noeol(ptr nonnull @__bucle.src.5.value)
  %putchar.i94 = tail call i32 @putchar(i32 32)
  %63 = getelementptr inbounds nuw i8, ptr %56, i64 16
  %64 = load ptr, ptr %63, align 8, !tbaa !44
  %65 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.168, ptr noundef %64) #45
  %putchar.i95 = tail call i32 @putchar(i32 32)
  %66 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %62) #45
  %putchar.i96 = tail call i32 @putchar(i32 10)
  %hdr.i97 = getelementptr i8, ptr %56, i64 -16
  %rc.i98 = load i64, ptr %hdr.i97, align 8
  %rc1.i99 = add i64 %rc.i98, -1
  store i64 %rc1.i99, ptr %hdr.i97, align 8
  %67 = icmp eq i64 %rc1.i99, 0
  br i1 %67, label %do_free.i100, label %bucle_arc_release.exit112

do_free.i100:                                     ; preds = %variant_as_ok_13
  %tidp.i101 = getelementptr i8, ptr %56, i64 -8
  %tid.i102 = load i32, ptr %tidp.i101, align 4
  %68 = add i32 %tid.i102, -1
  %69 = icmp ult i32 %68, 63
  br i1 %69, label %lookup_desc.i104, label %skip_dtor.i103

lookup_desc.i104:                                 ; preds = %do_free.i100
  %idx.i105 = zext nneg i32 %tid.i102 to i64
  %slot.i106 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i105
  %desc.i107 = load ptr, ptr %slot.i106, align 8
  %70 = icmp eq ptr %desc.i107, null
  br i1 %70, label %skip_dtor.i103, label %read_dtor.i108

read_dtor.i108:                                   ; preds = %lookup_desc.i104
  %dtorp.i109 = getelementptr inbounds nuw i8, ptr %desc.i107, i64 16
  %dtor.i110 = load ptr, ptr %dtorp.i109, align 8
  %71 = icmp eq ptr %dtor.i110, null
  br i1 %71, label %skip_dtor.i103, label %call_dtor.i111

call_dtor.i111:                                   ; preds = %read_dtor.i108
  tail call void %dtor.i110(ptr nonnull %56)
  br label %skip_dtor.i103

skip_dtor.i103:                                   ; preds = %call_dtor.i111, %read_dtor.i108, %lookup_desc.i104, %do_free.i100
  tail call void @bucle_pool_free(ptr %hdr.i97)
  br label %bucle_arc_release.exit112

bucle_arc_release.exit112:                        ; preds = %variant_as_ok_13, %skip_dtor.i103
  %72 = load i64, ptr @__bucle.src.5.value, align 16, !tbaa !49
  %73 = icmp eq i64 %72, 3
  br i1 %73, label %74, label %buchar_variant_typename.exit130

74:                                               ; preds = %bucle_arc_release.exit112
  %75 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.5.value, i64 8), align 8, !tbaa !51
  %76 = inttoptr i64 %75 to ptr
  %77 = icmp eq i64 %75, 0
  br i1 %77, label %buchar_variant_typename.exit130, label %do_release.i.i.i113

do_release.i.i.i113:                              ; preds = %74
  %hdr.i.i4.i114 = getelementptr i8, ptr %76, i64 -16
  %rc.i.i5.i115 = load i64, ptr %hdr.i.i4.i114, align 4
  %rc1.i.i.i116 = add i64 %rc.i.i5.i115, -1
  store i64 %rc1.i.i.i116, ptr %hdr.i.i4.i114, align 4
  %78 = icmp eq i64 %rc1.i.i.i116, 0
  br i1 %78, label %do_free.i.i.i117, label %buchar_variant_typename.exit130

do_free.i.i.i117:                                 ; preds = %do_release.i.i.i113
  %tidp.i.i.i118 = getelementptr i8, ptr %76, i64 -8
  %tid.i.i.i119 = load i32, ptr %tidp.i.i.i118, align 4
  %79 = add i32 %tid.i.i.i119, -1
  %80 = icmp ult i32 %79, 63
  br i1 %80, label %lookup_desc.i.i.i121, label %skip_dtor.i.i.i120

lookup_desc.i.i.i121:                             ; preds = %do_free.i.i.i117
  %idx.i.i.i122 = zext nneg i32 %tid.i.i.i119 to i64
  %slot.i.i.i123 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i122
  %desc.i.i.i124 = load ptr, ptr %slot.i.i.i123, align 8
  %81 = icmp eq ptr %desc.i.i.i124, null
  br i1 %81, label %skip_dtor.i.i.i120, label %read_dtor.i.i.i125

read_dtor.i.i.i125:                               ; preds = %lookup_desc.i.i.i121
  %dtorp.i.i.i126 = getelementptr inbounds nuw i8, ptr %desc.i.i.i124, i64 16
  %dtor.i.i.i127 = load ptr, ptr %dtorp.i.i.i126, align 8
  %82 = icmp eq ptr %dtor.i.i.i127, null
  br i1 %82, label %skip_dtor.i.i.i120, label %call_dtor.i.i.i128

call_dtor.i.i.i128:                               ; preds = %read_dtor.i.i.i125
  tail call void %dtor.i.i.i127(ptr nonnull %76) #45
  br label %skip_dtor.i.i.i120

skip_dtor.i.i.i120:                               ; preds = %call_dtor.i.i.i128, %read_dtor.i.i.i125, %lookup_desc.i.i.i121, %do_free.i.i.i117
  tail call void @bucle_pool_free(ptr %hdr.i.i4.i114)
  br label %buchar_variant_typename.exit130

buchar_variant_typename.exit130:                  ; preds = %bucle_arc_release.exit112, %74, %do_release.i.i.i113, %skip_dtor.i.i.i120
  store i64 2, ptr @__bucle.src.5.value, align 16
  store <2 x double> <double 3.000000e+00, double -4.000000e+00>, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.5.value, i64 8), align 8
  %83 = tail call noundef nonnull ptr @buchar_string_from_literal(ptr noundef nonnull @.str.5.76, i64 noundef 7) #45
  %84 = load i64, ptr @__bucle.src.5.value, align 16
  %85 = icmp eq i64 %84, 2
  br i1 %85, label %variant_as_ok_15, label %variant_as_fail_16

variant_as_fail_16:                               ; preds = %buchar_variant_typename.exit130
  tail call void @buchar_variant_type_error(i64 %84, i64 2)
  unreachable

variant_as_ok_15:                                 ; preds = %buchar_variant_typename.exit130
  %.unpack = load double, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.5.value, i64 8), align 8
  %.unpack61 = load double, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.5.value, i64 16), align 16
  tail call void @buchar_variant_print_noeol(ptr nonnull @__bucle.src.5.value)
  %putchar.i131 = tail call i32 @putchar(i32 32)
  %86 = getelementptr inbounds nuw i8, ptr %83, i64 16
  %87 = load ptr, ptr %86, align 8, !tbaa !44
  %88 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.168, ptr noundef %87) #45
  %putchar.i132 = tail call i32 @putchar(i32 32)
  %89 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.unpack) #45
  %90 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.unpack61) #45
  %putchar.i133 = tail call i32 @putchar(i32 105)
  %putchar.i134 = tail call i32 @putchar(i32 10)
  %hdr.i135 = getelementptr i8, ptr %83, i64 -16
  %rc.i136 = load i64, ptr %hdr.i135, align 8
  %rc1.i137 = add i64 %rc.i136, -1
  store i64 %rc1.i137, ptr %hdr.i135, align 8
  %91 = icmp eq i64 %rc1.i137, 0
  br i1 %91, label %do_free.i138, label %bucle_arc_release.exit150

do_free.i138:                                     ; preds = %variant_as_ok_15
  %tidp.i139 = getelementptr i8, ptr %83, i64 -8
  %tid.i140 = load i32, ptr %tidp.i139, align 4
  %92 = add i32 %tid.i140, -1
  %93 = icmp ult i32 %92, 63
  br i1 %93, label %lookup_desc.i142, label %skip_dtor.i141

lookup_desc.i142:                                 ; preds = %do_free.i138
  %idx.i143 = zext nneg i32 %tid.i140 to i64
  %slot.i144 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i143
  %desc.i145 = load ptr, ptr %slot.i144, align 8
  %94 = icmp eq ptr %desc.i145, null
  br i1 %94, label %skip_dtor.i141, label %read_dtor.i146

read_dtor.i146:                                   ; preds = %lookup_desc.i142
  %dtorp.i147 = getelementptr inbounds nuw i8, ptr %desc.i145, i64 16
  %dtor.i148 = load ptr, ptr %dtorp.i147, align 8
  %95 = icmp eq ptr %dtor.i148, null
  br i1 %95, label %skip_dtor.i141, label %call_dtor.i149

call_dtor.i149:                                   ; preds = %read_dtor.i146
  tail call void %dtor.i148(ptr nonnull %83)
  br label %skip_dtor.i141

skip_dtor.i141:                                   ; preds = %call_dtor.i149, %read_dtor.i146, %lookup_desc.i142, %do_free.i138
  tail call void @bucle_pool_free(ptr %hdr.i135)
  br label %bucle_arc_release.exit150

bucle_arc_release.exit150:                        ; preds = %variant_as_ok_15, %skip_dtor.i141
  %96 = tail call ptr @buchar_string_from_literal(ptr nonnull @.str.lit.223, i64 5)
  %97 = load i64, ptr @__bucle.src.5.value, align 16, !tbaa !49
  %98 = icmp eq i64 %97, 3
  br i1 %98, label %99, label %buchar_variant_typename.exit168

99:                                               ; preds = %bucle_arc_release.exit150
  %100 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.5.value, i64 8), align 8, !tbaa !51
  %101 = inttoptr i64 %100 to ptr
  %102 = icmp eq i64 %100, 0
  br i1 %102, label %buchar_variant_typename.exit168, label %do_release.i.i.i151

do_release.i.i.i151:                              ; preds = %99
  %hdr.i.i4.i152 = getelementptr i8, ptr %101, i64 -16
  %rc.i.i5.i153 = load i64, ptr %hdr.i.i4.i152, align 4
  %rc1.i.i.i154 = add i64 %rc.i.i5.i153, -1
  store i64 %rc1.i.i.i154, ptr %hdr.i.i4.i152, align 4
  %103 = icmp eq i64 %rc1.i.i.i154, 0
  br i1 %103, label %do_free.i.i.i155, label %buchar_variant_typename.exit168

do_free.i.i.i155:                                 ; preds = %do_release.i.i.i151
  %tidp.i.i.i156 = getelementptr i8, ptr %101, i64 -8
  %tid.i.i.i157 = load i32, ptr %tidp.i.i.i156, align 4
  %104 = add i32 %tid.i.i.i157, -1
  %105 = icmp ult i32 %104, 63
  br i1 %105, label %lookup_desc.i.i.i159, label %skip_dtor.i.i.i158

lookup_desc.i.i.i159:                             ; preds = %do_free.i.i.i155
  %idx.i.i.i160 = zext nneg i32 %tid.i.i.i157 to i64
  %slot.i.i.i161 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i160
  %desc.i.i.i162 = load ptr, ptr %slot.i.i.i161, align 8
  %106 = icmp eq ptr %desc.i.i.i162, null
  br i1 %106, label %skip_dtor.i.i.i158, label %read_dtor.i.i.i163

read_dtor.i.i.i163:                               ; preds = %lookup_desc.i.i.i159
  %dtorp.i.i.i164 = getelementptr inbounds nuw i8, ptr %desc.i.i.i162, i64 16
  %dtor.i.i.i165 = load ptr, ptr %dtorp.i.i.i164, align 8
  %107 = icmp eq ptr %dtor.i.i.i165, null
  br i1 %107, label %skip_dtor.i.i.i158, label %call_dtor.i.i.i166

call_dtor.i.i.i166:                               ; preds = %read_dtor.i.i.i163
  tail call void %dtor.i.i.i165(ptr nonnull %101) #45
  br label %skip_dtor.i.i.i158

skip_dtor.i.i.i158:                               ; preds = %call_dtor.i.i.i166, %read_dtor.i.i.i163, %lookup_desc.i.i.i159, %do_free.i.i.i155
  tail call void @bucle_pool_free(ptr %hdr.i.i4.i152)
  br label %buchar_variant_typename.exit168

buchar_variant_typename.exit168:                  ; preds = %bucle_arc_release.exit150, %99, %do_release.i.i.i151, %skip_dtor.i.i.i158
  store i64 0, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.5.value, i64 16), align 16
  store i64 3, ptr @__bucle.src.5.value, align 16
  store ptr %96, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.5.value, i64 8), align 8
  %108 = tail call noundef nonnull ptr @buchar_string_from_literal(ptr noundef nonnull @.str.6.77, i64 noundef 6) #45
  %109 = load i64, ptr @__bucle.src.5.value, align 16
  %110 = icmp eq i64 %109, 3
  br i1 %110, label %variant_as_ok_17, label %variant_as_fail_18

variant_as_fail_18:                               ; preds = %buchar_variant_typename.exit168
  tail call void @buchar_variant_type_error(i64 %109, i64 3)
  unreachable

variant_as_ok_17:                                 ; preds = %buchar_variant_typename.exit168
  %111 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.5.value, i64 8), align 8
  %112 = icmp eq ptr %111, null
  br i1 %112, label %do_release.i, label %do_retain.i

do_retain.i:                                      ; preds = %variant_as_ok_17
  %hdr.i169 = getelementptr i8, ptr %111, i64 -16
  %rc.i170 = load i64, ptr %hdr.i169, align 4
  %113 = add i64 %rc.i170, 1
  store i64 %113, ptr %hdr.i169, align 4
  br label %do_release.i

do_release.i:                                     ; preds = %do_retain.i, %variant_as_ok_17
  tail call void @buchar_variant_print_noeol(ptr nonnull @__bucle.src.5.value)
  %putchar.i171 = tail call i32 @putchar(i32 32)
  %114 = getelementptr inbounds nuw i8, ptr %108, i64 16
  %115 = load ptr, ptr %114, align 8, !tbaa !44
  %116 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.168, ptr noundef %115) #45
  %putchar.i172 = tail call i32 @putchar(i32 32)
  %117 = getelementptr inbounds nuw i8, ptr %111, i64 16
  %118 = load ptr, ptr %117, align 8, !tbaa !44
  %119 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.168, ptr noundef %118) #45
  %putchar.i173 = tail call i32 @putchar(i32 10)
  %hdr.i174 = getelementptr i8, ptr %111, i64 -16
  %rc.i175 = load i64, ptr %hdr.i174, align 8
  %rc1.i176 = add i64 %rc.i175, -1
  store i64 %rc1.i176, ptr %hdr.i174, align 8
  %120 = icmp eq i64 %rc1.i176, 0
  br i1 %120, label %do_free.i177, label %bucle_arc_release.exit189

do_free.i177:                                     ; preds = %do_release.i
  %tidp.i178 = getelementptr i8, ptr %111, i64 -8
  %tid.i179 = load i32, ptr %tidp.i178, align 4
  %121 = add i32 %tid.i179, -1
  %122 = icmp ult i32 %121, 63
  br i1 %122, label %lookup_desc.i181, label %skip_dtor.i180

lookup_desc.i181:                                 ; preds = %do_free.i177
  %idx.i182 = zext nneg i32 %tid.i179 to i64
  %slot.i183 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i182
  %desc.i184 = load ptr, ptr %slot.i183, align 8
  %123 = icmp eq ptr %desc.i184, null
  br i1 %123, label %skip_dtor.i180, label %read_dtor.i185

read_dtor.i185:                                   ; preds = %lookup_desc.i181
  %dtorp.i186 = getelementptr inbounds nuw i8, ptr %desc.i184, i64 16
  %dtor.i187 = load ptr, ptr %dtorp.i186, align 8
  %124 = icmp eq ptr %dtor.i187, null
  br i1 %124, label %skip_dtor.i180, label %call_dtor.i188

call_dtor.i188:                                   ; preds = %read_dtor.i185
  tail call void %dtor.i187(ptr nonnull %111)
  br label %skip_dtor.i180

skip_dtor.i180:                                   ; preds = %call_dtor.i188, %read_dtor.i185, %lookup_desc.i181, %do_free.i177
  tail call void @bucle_pool_free(ptr %hdr.i174)
  br label %bucle_arc_release.exit189

bucle_arc_release.exit189:                        ; preds = %do_release.i, %skip_dtor.i180
  %hdr.i191 = getelementptr i8, ptr %108, i64 -16
  %rc.i192 = load i64, ptr %hdr.i191, align 4
  %rc1.i193 = add i64 %rc.i192, -1
  store i64 %rc1.i193, ptr %hdr.i191, align 4
  %125 = icmp eq i64 %rc1.i193, 0
  br i1 %125, label %do_free.i194, label %bucle_arc_release.exit206

do_free.i194:                                     ; preds = %bucle_arc_release.exit189
  %tidp.i195 = getelementptr i8, ptr %108, i64 -8
  %tid.i196 = load i32, ptr %tidp.i195, align 4
  %126 = add i32 %tid.i196, -1
  %127 = icmp ult i32 %126, 63
  br i1 %127, label %lookup_desc.i198, label %skip_dtor.i197

lookup_desc.i198:                                 ; preds = %do_free.i194
  %idx.i199 = zext nneg i32 %tid.i196 to i64
  %slot.i200 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i199
  %desc.i201 = load ptr, ptr %slot.i200, align 8
  %128 = icmp eq ptr %desc.i201, null
  br i1 %128, label %skip_dtor.i197, label %read_dtor.i202

read_dtor.i202:                                   ; preds = %lookup_desc.i198
  %dtorp.i203 = getelementptr inbounds nuw i8, ptr %desc.i201, i64 16
  %dtor.i204 = load ptr, ptr %dtorp.i203, align 8
  %129 = icmp eq ptr %dtor.i204, null
  br i1 %129, label %skip_dtor.i197, label %call_dtor.i205

call_dtor.i205:                                   ; preds = %read_dtor.i202
  tail call void %dtor.i204(ptr nonnull %108)
  br label %skip_dtor.i197

skip_dtor.i197:                                   ; preds = %call_dtor.i205, %read_dtor.i202, %lookup_desc.i198, %do_free.i194
  tail call void @bucle_pool_free(ptr %hdr.i191)
  br label %bucle_arc_release.exit206

bucle_arc_release.exit206:                        ; preds = %bucle_arc_release.exit189, %skip_dtor.i197
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(24) @__bucle.src.4.copy, ptr noundef nonnull align 16 dereferenceable(24) @__bucle.src.5.value, i64 24, i1 false)
  %130 = load i64, ptr @__bucle.src.4.copy, align 16, !tbaa !49
  %131 = icmp eq i64 %130, 3
  br i1 %131, label %132, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit210

132:                                              ; preds = %bucle_arc_release.exit206
  %133 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.4.copy, i64 8), align 8, !tbaa !51
  %134 = icmp eq i64 %133, 0
  br i1 %134, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit210, label %do_retain.i.i.i207

do_retain.i.i.i207:                               ; preds = %132
  %135 = inttoptr i64 %133 to ptr
  %hdr.i.i.i208 = getelementptr i8, ptr %135, i64 -16
  %rc.i.i.i209 = load i64, ptr %hdr.i.i.i208, align 4
  %136 = add i64 %rc.i.i.i209, 1
  store i64 %136, ptr %hdr.i.i.i208, align 4
  %.pr = load i64, ptr @__bucle.src.4.copy, align 16, !tbaa !49
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit210

__arc_elem_witness_tagged_union_int_float_complex_string.exit210: ; preds = %bucle_arc_release.exit206, %132, %do_retain.i.i.i207
  %137 = phi i64 [ %130, %bucle_arc_release.exit206 ], [ 3, %132 ], [ %.pr, %do_retain.i.i.i207 ]
  %138 = load i64, ptr @__bucle.src.5.value, align 16, !tbaa !49
  %139 = icmp eq i64 %137, %138
  br i1 %139, label %140, label %buchar_variant_eq.exit212.thread

140:                                              ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit210
  switch i64 %137, label %buchar_variant_eq.exit212.thread [
    i64 0, label %.thread1007
    i64 1, label %.thread1010
    i64 2, label %.thread
    i64 3, label %150
  ]

.thread1007:                                      ; preds = %140
  %141 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.4.copy, i64 8), align 8, !tbaa !51
  %142 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.5.value, i64 8), align 8, !tbaa !51
  %143 = icmp eq i64 %141, %142
  %cond.fr1061 = freeze i1 %143
  br i1 %cond.fr1061, label %170, label %buchar_variant_eq.exit212.thread

.thread1010:                                      ; preds = %140
  %144 = load double, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.4.copy, i64 8), align 8
  %145 = load double, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.5.value, i64 8), align 8
  %146 = fcmp oeq double %144, %145
  %cond.fr1060 = freeze i1 %146
  br i1 %cond.fr1060, label %170, label %buchar_variant_eq.exit212.thread

.thread:                                          ; preds = %140
  %147 = load double, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.4.copy, i64 8), align 8
  %148 = load double, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.5.value, i64 8), align 8
  %149 = fcmp oeq double %147, %148
  br i1 %149, label %158, label %buchar_variant_eq.exit212.thread

150:                                              ; preds = %140
  %151 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.4.copy, i64 8), align 8, !tbaa !51
  %152 = inttoptr i64 %151 to ptr
  %153 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.5.value, i64 8), align 8, !tbaa !51
  %154 = inttoptr i64 %153 to ptr
  %155 = load i64, ptr %152, align 8, !tbaa !52
  %156 = load i64, ptr %154, align 8, !tbaa !52
  %157 = icmp eq i64 %155, %156
  br i1 %157, label %162, label %buchar_variant_eq.exit212.thread

158:                                              ; preds = %.thread
  %159 = load double, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.4.copy, i64 16), align 16
  %160 = load double, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.5.value, i64 16), align 16
  %161 = fcmp oeq double %159, %160
  %cond.fr1057 = freeze i1 %161
  br i1 %cond.fr1057, label %170, label %buchar_variant_eq.exit212.thread

162:                                              ; preds = %150
  %163 = getelementptr inbounds nuw i8, ptr %152, i64 16
  %164 = load ptr, ptr %163, align 8, !tbaa !44
  %165 = getelementptr inbounds nuw i8, ptr %154, i64 16
  %166 = load ptr, ptr %165, align 8, !tbaa !44
  %167 = tail call i32 @memcmp(ptr noundef %164, ptr noundef %166, i64 noundef %155)
  %.fr1063 = freeze i32 %167
  %168 = icmp eq i32 %.fr1063, 0
  %169 = icmp eq i32 %.fr1063, 0
  br i1 %168, label %170, label %buchar_variant_eq.exit212.thread

170:                                              ; preds = %.thread1007, %.thread1010, %162, %158
  %.shrunk.i2111058 = phi i1 [ true, %158 ], [ true, %.thread1007 ], [ %169, %162 ], [ true, %.thread1010 ]
  br label %buchar_variant_eq.exit212.thread

buchar_variant_eq.exit212.thread:                 ; preds = %.thread, %150, %140, %__arc_elem_witness_tagged_union_int_float_complex_string.exit210, %.thread1007, %.thread1010, %162, %158, %170
  %.shrunk.i2111056 = phi i1 [ %.shrunk.i2111058, %170 ], [ false, %150 ], [ false, %.thread1007 ], [ false, %158 ], [ %169, %162 ], [ false, %.thread1010 ], [ false, %__arc_elem_witness_tagged_union_int_float_complex_string.exit210 ], [ false, %140 ], [ false, %.thread ]
  %171 = phi ptr [ @.str.3, %170 ], [ @.str.4, %150 ], [ @.str.4, %.thread1007 ], [ @.str.4, %158 ], [ @.str.4, %162 ], [ @.str.4, %.thread1010 ], [ @.str.4, %__arc_elem_witness_tagged_union_int_float_complex_string.exit210 ], [ @.str.4, %140 ], [ @.str.4, %.thread ]
  %172 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.168, ptr noundef nonnull %171) #45
  %putchar.i213 = tail call i32 @putchar(i32 32)
  %spec.select = select i1 %.shrunk.i2111056, ptr @.str.4, ptr @.str.3
  %173 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.168, ptr noundef nonnull %spec.select) #45
  %putchar.i214 = tail call i32 @putchar(i32 10)
  %174 = load i64, ptr @__bucle.src.5.value, align 16, !tbaa !49
  %175 = icmp eq i64 %174, 3
  br i1 %175, label %176, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit231

176:                                              ; preds = %buchar_variant_eq.exit212.thread
  %177 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.5.value, i64 8), align 8, !tbaa !51
  %178 = inttoptr i64 %177 to ptr
  %179 = icmp eq i64 %177, 0
  br i1 %179, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit231, label %do_release.i.i.i215

do_release.i.i.i215:                              ; preds = %176
  %hdr.i.i4.i216 = getelementptr i8, ptr %178, i64 -16
  %rc.i.i5.i217 = load i64, ptr %hdr.i.i4.i216, align 4
  %rc1.i.i.i218 = add i64 %rc.i.i5.i217, -1
  store i64 %rc1.i.i.i218, ptr %hdr.i.i4.i216, align 4
  %180 = icmp eq i64 %rc1.i.i.i218, 0
  br i1 %180, label %do_free.i.i.i219, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit231

do_free.i.i.i219:                                 ; preds = %do_release.i.i.i215
  %tidp.i.i.i220 = getelementptr i8, ptr %178, i64 -8
  %tid.i.i.i221 = load i32, ptr %tidp.i.i.i220, align 4
  %181 = add i32 %tid.i.i.i221, -1
  %182 = icmp ult i32 %181, 63
  br i1 %182, label %lookup_desc.i.i.i223, label %skip_dtor.i.i.i222

lookup_desc.i.i.i223:                             ; preds = %do_free.i.i.i219
  %idx.i.i.i224 = zext nneg i32 %tid.i.i.i221 to i64
  %slot.i.i.i225 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i224
  %desc.i.i.i226 = load ptr, ptr %slot.i.i.i225, align 8
  %183 = icmp eq ptr %desc.i.i.i226, null
  br i1 %183, label %skip_dtor.i.i.i222, label %read_dtor.i.i.i227

read_dtor.i.i.i227:                               ; preds = %lookup_desc.i.i.i223
  %dtorp.i.i.i228 = getelementptr inbounds nuw i8, ptr %desc.i.i.i226, i64 16
  %dtor.i.i.i229 = load ptr, ptr %dtorp.i.i.i228, align 8
  %184 = icmp eq ptr %dtor.i.i.i229, null
  br i1 %184, label %skip_dtor.i.i.i222, label %call_dtor.i.i.i230

call_dtor.i.i.i230:                               ; preds = %read_dtor.i.i.i227
  tail call void %dtor.i.i.i229(ptr nonnull %178) #45
  br label %skip_dtor.i.i.i222

skip_dtor.i.i.i222:                               ; preds = %call_dtor.i.i.i230, %read_dtor.i.i.i227, %lookup_desc.i.i.i223, %do_free.i.i.i219
  tail call void @bucle_pool_free(ptr %hdr.i.i4.i216)
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit231

__arc_elem_witness_tagged_union_int_float_complex_string.exit231: ; preds = %buchar_variant_eq.exit212.thread, %176, %do_release.i.i.i215, %skip_dtor.i.i.i222
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(24) @__bucle.src.5.value, i8 0, i64 24, i1 false)
  store i64 7, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.5.value, i64 8), align 8
  %185 = load i64, ptr @__bucle.src.4.copy, align 16, !tbaa !49
  %186 = icmp eq i64 %185, 0
  %187 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.4.copy, i64 8), align 8
  %.fr = freeze i64 %187
  %188 = icmp eq i64 %.fr, 7
  %189 = and i1 %186, %188
  %190 = select i1 %189, ptr @.str.3, ptr @.str.4
  %191 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.168, ptr noundef nonnull %190) #45
  %putchar.i234 = tail call i32 @putchar(i32 32)
  tail call void @buchar_variant_print_noeol(ptr nonnull @__bucle.src.4.copy)
  %putchar.i235 = tail call i32 @putchar(i32 10)
  %192 = tail call ptr @buchar_string_from_literal(ptr nonnull @.str.lit.277, i64 5)
  %193 = load i64, ptr @__bucle.src.4.copy, align 16, !tbaa !49
  %194 = icmp eq i64 %193, 3
  br i1 %194, label %195, label %do_release.i.i.i253

195:                                              ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit231
  %196 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.4.copy, i64 8), align 8, !tbaa !51
  %197 = inttoptr i64 %196 to ptr
  %198 = icmp eq i64 %196, 0
  br i1 %198, label %do_release.i.i.i253, label %do_release.i.i.i236

do_release.i.i.i236:                              ; preds = %195
  %hdr.i.i4.i237 = getelementptr i8, ptr %197, i64 -16
  %rc.i.i5.i238 = load i64, ptr %hdr.i.i4.i237, align 4
  %rc1.i.i.i239 = add i64 %rc.i.i5.i238, -1
  store i64 %rc1.i.i.i239, ptr %hdr.i.i4.i237, align 4
  %199 = icmp eq i64 %rc1.i.i.i239, 0
  br i1 %199, label %do_free.i.i.i240, label %do_release.i.i.i253

do_free.i.i.i240:                                 ; preds = %do_release.i.i.i236
  %tidp.i.i.i241 = getelementptr i8, ptr %197, i64 -8
  %tid.i.i.i242 = load i32, ptr %tidp.i.i.i241, align 4
  %200 = add i32 %tid.i.i.i242, -1
  %201 = icmp ult i32 %200, 63
  br i1 %201, label %lookup_desc.i.i.i244, label %skip_dtor.i.i.i243

lookup_desc.i.i.i244:                             ; preds = %do_free.i.i.i240
  %idx.i.i.i245 = zext nneg i32 %tid.i.i.i242 to i64
  %slot.i.i.i246 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i245
  %desc.i.i.i247 = load ptr, ptr %slot.i.i.i246, align 8
  %202 = icmp eq ptr %desc.i.i.i247, null
  br i1 %202, label %skip_dtor.i.i.i243, label %read_dtor.i.i.i248

read_dtor.i.i.i248:                               ; preds = %lookup_desc.i.i.i244
  %dtorp.i.i.i249 = getelementptr inbounds nuw i8, ptr %desc.i.i.i247, i64 16
  %dtor.i.i.i250 = load ptr, ptr %dtorp.i.i.i249, align 8
  %203 = icmp eq ptr %dtor.i.i.i250, null
  br i1 %203, label %skip_dtor.i.i.i243, label %call_dtor.i.i.i251

call_dtor.i.i.i251:                               ; preds = %read_dtor.i.i.i248
  tail call void %dtor.i.i.i250(ptr nonnull %197) #45
  br label %skip_dtor.i.i.i243

skip_dtor.i.i.i243:                               ; preds = %call_dtor.i.i.i251, %read_dtor.i.i.i248, %lookup_desc.i.i.i244, %do_free.i.i.i240
  tail call void @bucle_pool_free(ptr %hdr.i.i4.i237)
  br label %do_release.i.i.i253

do_release.i.i.i253:                              ; preds = %skip_dtor.i.i.i243, %do_release.i.i.i236, %195, %__arc_elem_witness_tagged_union_int_float_complex_string.exit231
  store i64 0, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.4.copy, i64 16), align 16
  store i64 3, ptr @__bucle.src.4.copy, align 16
  store ptr %192, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.4.copy, i64 8), align 8
  %hdr.i.i4.i254 = getelementptr i8, ptr %192, i64 -16
  %rc.i.i5.i255 = load i64, ptr %hdr.i.i4.i254, align 4
  %rc1.i.i.i256 = add i64 %rc.i.i5.i255, -1
  store i64 %rc1.i.i.i256, ptr %hdr.i.i4.i254, align 4
  %204 = icmp eq i64 %rc1.i.i.i256, 0
  br i1 %204, label %do_free.i.i.i257, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit269

do_free.i.i.i257:                                 ; preds = %do_release.i.i.i253
  %tidp.i.i.i258 = getelementptr i8, ptr %192, i64 -8
  %tid.i.i.i259 = load i32, ptr %tidp.i.i.i258, align 4
  %205 = add i32 %tid.i.i.i259, -1
  %206 = icmp ult i32 %205, 63
  br i1 %206, label %lookup_desc.i.i.i261, label %skip_dtor.i.i.i260

lookup_desc.i.i.i261:                             ; preds = %do_free.i.i.i257
  %idx.i.i.i262 = zext nneg i32 %tid.i.i.i259 to i64
  %slot.i.i.i263 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i262
  %desc.i.i.i264 = load ptr, ptr %slot.i.i.i263, align 8
  %207 = icmp eq ptr %desc.i.i.i264, null
  br i1 %207, label %skip_dtor.i.i.i260, label %read_dtor.i.i.i265

read_dtor.i.i.i265:                               ; preds = %lookup_desc.i.i.i261
  %dtorp.i.i.i266 = getelementptr inbounds nuw i8, ptr %desc.i.i.i264, i64 16
  %dtor.i.i.i267 = load ptr, ptr %dtorp.i.i.i266, align 8
  %208 = icmp eq ptr %dtor.i.i.i267, null
  br i1 %208, label %skip_dtor.i.i.i260, label %call_dtor.i.i.i268

call_dtor.i.i.i268:                               ; preds = %read_dtor.i.i.i265
  tail call void %dtor.i.i.i267(ptr nonnull %192) #45
  br label %skip_dtor.i.i.i260

skip_dtor.i.i.i260:                               ; preds = %call_dtor.i.i.i268, %read_dtor.i.i.i265, %lookup_desc.i.i.i261, %do_free.i.i.i257
  tail call void @bucle_pool_free(ptr %hdr.i.i4.i254)
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit269

__arc_elem_witness_tagged_union_int_float_complex_string.exit269: ; preds = %do_release.i.i.i253, %skip_dtor.i.i.i260
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(24) @__bucle.src.4.copy, i8 0, i64 24, i1 false)
  store i64 9, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.4.copy, i64 8), align 8
  %209 = tail call ptr @buchar_string_from_literal(ptr nonnull @.str.lit.293, i64 4)
  %210 = load i64, ptr @__bucle.src.4.copy, align 16, !tbaa !49
  %211 = icmp eq i64 %210, 3
  br i1 %211, label %212, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit355

212:                                              ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit269
  %213 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.4.copy, i64 8), align 8, !tbaa !51
  %214 = inttoptr i64 %213 to ptr
  %215 = icmp eq i64 %213, 0
  br i1 %215, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit355, label %do_release.i.i.i270

do_release.i.i.i270:                              ; preds = %212
  %hdr.i.i4.i271 = getelementptr i8, ptr %214, i64 -16
  %rc.i.i5.i272 = load i64, ptr %hdr.i.i4.i271, align 4
  %rc1.i.i.i273 = add i64 %rc.i.i5.i272, -1
  store i64 %rc1.i.i.i273, ptr %hdr.i.i4.i271, align 4
  %216 = icmp eq i64 %rc1.i.i.i273, 0
  br i1 %216, label %do_free.i.i.i274, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit355

do_free.i.i.i274:                                 ; preds = %do_release.i.i.i270
  %tidp.i.i.i275 = getelementptr i8, ptr %214, i64 -8
  %tid.i.i.i276 = load i32, ptr %tidp.i.i.i275, align 4
  %217 = add i32 %tid.i.i.i276, -1
  %218 = icmp ult i32 %217, 63
  br i1 %218, label %lookup_desc.i.i.i278, label %skip_dtor.i.i.i277

lookup_desc.i.i.i278:                             ; preds = %do_free.i.i.i274
  %idx.i.i.i279 = zext nneg i32 %tid.i.i.i276 to i64
  %slot.i.i.i280 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i279
  %desc.i.i.i281 = load ptr, ptr %slot.i.i.i280, align 8
  %219 = icmp eq ptr %desc.i.i.i281, null
  br i1 %219, label %skip_dtor.i.i.i277, label %read_dtor.i.i.i282

read_dtor.i.i.i282:                               ; preds = %lookup_desc.i.i.i278
  %dtorp.i.i.i283 = getelementptr inbounds nuw i8, ptr %desc.i.i.i281, i64 16
  %dtor.i.i.i284 = load ptr, ptr %dtorp.i.i.i283, align 8
  %220 = icmp eq ptr %dtor.i.i.i284, null
  br i1 %220, label %skip_dtor.i.i.i277, label %call_dtor.i.i.i285

call_dtor.i.i.i285:                               ; preds = %read_dtor.i.i.i282
  tail call void %dtor.i.i.i284(ptr nonnull %214) #45
  br label %skip_dtor.i.i.i277

skip_dtor.i.i.i277:                               ; preds = %call_dtor.i.i.i285, %read_dtor.i.i.i282, %lookup_desc.i.i.i278, %do_free.i.i.i274
  tail call void @bucle_pool_free(ptr %hdr.i.i4.i271)
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit355

__arc_elem_witness_tagged_union_int_float_complex_string.exit355: ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit269, %212, %do_release.i.i.i270, %skip_dtor.i.i.i277
  store i64 0, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.4.copy, i64 16), align 16
  store i64 3, ptr @__bucle.src.4.copy, align 16
  store ptr %209, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.4.copy, i64 8), align 8
  tail call void @buchar_variant_print_noeol(ptr nonnull @__bucle.src.4.copy)
  %putchar.i287 = tail call i32 @putchar(i32 10)
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(24) @__bucle.src.11.transitions, i8 0, i64 24, i1 false)
  store i64 6, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.11.transitions, i64 8), align 8
  %221 = tail call ptr @buchar_string_from_literal(ptr nonnull @.str.lit.345, i64 5)
  %222 = load i64, ptr @__bucle.src.11.transitions, align 16, !tbaa !49
  %223 = icmp eq i64 %222, 3
  br i1 %223, label %224, label %do_release.i.i.i373

224:                                              ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit355
  %225 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.11.transitions, i64 8), align 8, !tbaa !51
  %226 = inttoptr i64 %225 to ptr
  %227 = icmp eq i64 %225, 0
  br i1 %227, label %do_release.i.i.i373, label %do_release.i.i.i356

do_release.i.i.i356:                              ; preds = %224
  %hdr.i.i4.i357 = getelementptr i8, ptr %226, i64 -16
  %rc.i.i5.i358 = load i64, ptr %hdr.i.i4.i357, align 4
  %rc1.i.i.i359 = add i64 %rc.i.i5.i358, -1
  store i64 %rc1.i.i.i359, ptr %hdr.i.i4.i357, align 4
  %228 = icmp eq i64 %rc1.i.i.i359, 0
  br i1 %228, label %do_free.i.i.i360, label %do_release.i.i.i373

do_free.i.i.i360:                                 ; preds = %do_release.i.i.i356
  %tidp.i.i.i361 = getelementptr i8, ptr %226, i64 -8
  %tid.i.i.i362 = load i32, ptr %tidp.i.i.i361, align 4
  %229 = add i32 %tid.i.i.i362, -1
  %230 = icmp ult i32 %229, 63
  br i1 %230, label %lookup_desc.i.i.i364, label %skip_dtor.i.i.i363

lookup_desc.i.i.i364:                             ; preds = %do_free.i.i.i360
  %idx.i.i.i365 = zext nneg i32 %tid.i.i.i362 to i64
  %slot.i.i.i366 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i365
  %desc.i.i.i367 = load ptr, ptr %slot.i.i.i366, align 8
  %231 = icmp eq ptr %desc.i.i.i367, null
  br i1 %231, label %skip_dtor.i.i.i363, label %read_dtor.i.i.i368

read_dtor.i.i.i368:                               ; preds = %lookup_desc.i.i.i364
  %dtorp.i.i.i369 = getelementptr inbounds nuw i8, ptr %desc.i.i.i367, i64 16
  %dtor.i.i.i370 = load ptr, ptr %dtorp.i.i.i369, align 8
  %232 = icmp eq ptr %dtor.i.i.i370, null
  br i1 %232, label %skip_dtor.i.i.i363, label %call_dtor.i.i.i371

call_dtor.i.i.i371:                               ; preds = %read_dtor.i.i.i368
  tail call void %dtor.i.i.i370(ptr nonnull %226) #45
  br label %skip_dtor.i.i.i363

skip_dtor.i.i.i363:                               ; preds = %call_dtor.i.i.i371, %read_dtor.i.i.i368, %lookup_desc.i.i.i364, %do_free.i.i.i360
  tail call void @bucle_pool_free(ptr %hdr.i.i4.i357)
  br label %do_release.i.i.i373

do_release.i.i.i373:                              ; preds = %skip_dtor.i.i.i363, %do_release.i.i.i356, %224, %__arc_elem_witness_tagged_union_int_float_complex_string.exit355
  store i64 0, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.11.transitions, i64 16), align 16
  store i64 3, ptr @__bucle.src.11.transitions, align 16
  store ptr %221, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.11.transitions, i64 8), align 8
  %hdr.i.i4.i374 = getelementptr i8, ptr %221, i64 -16
  %rc.i.i5.i375 = load i64, ptr %hdr.i.i4.i374, align 4
  %rc1.i.i.i376 = add i64 %rc.i.i5.i375, -1
  store i64 %rc1.i.i.i376, ptr %hdr.i.i4.i374, align 4
  %233 = icmp eq i64 %rc1.i.i.i376, 0
  br i1 %233, label %do_free.i.i.i377, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit423

do_free.i.i.i377:                                 ; preds = %do_release.i.i.i373
  %tidp.i.i.i378 = getelementptr i8, ptr %221, i64 -8
  %tid.i.i.i379 = load i32, ptr %tidp.i.i.i378, align 4
  %234 = add i32 %tid.i.i.i379, -1
  %235 = icmp ult i32 %234, 63
  br i1 %235, label %lookup_desc.i.i.i381, label %skip_dtor.i.i.i380

lookup_desc.i.i.i381:                             ; preds = %do_free.i.i.i377
  %idx.i.i.i382 = zext nneg i32 %tid.i.i.i379 to i64
  %slot.i.i.i383 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i382
  %desc.i.i.i384 = load ptr, ptr %slot.i.i.i383, align 8
  %236 = icmp eq ptr %desc.i.i.i384, null
  br i1 %236, label %skip_dtor.i.i.i380, label %read_dtor.i.i.i385

read_dtor.i.i.i385:                               ; preds = %lookup_desc.i.i.i381
  %dtorp.i.i.i386 = getelementptr inbounds nuw i8, ptr %desc.i.i.i384, i64 16
  %dtor.i.i.i387 = load ptr, ptr %dtorp.i.i.i386, align 8
  %237 = icmp eq ptr %dtor.i.i.i387, null
  br i1 %237, label %skip_dtor.i.i.i380, label %call_dtor.i.i.i388

call_dtor.i.i.i388:                               ; preds = %read_dtor.i.i.i385
  tail call void %dtor.i.i.i387(ptr nonnull %221) #45
  br label %skip_dtor.i.i.i380

skip_dtor.i.i.i380:                               ; preds = %call_dtor.i.i.i388, %read_dtor.i.i.i385, %lookup_desc.i.i.i381, %do_free.i.i.i377
  tail call void @bucle_pool_free(ptr %hdr.i.i4.i374)
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit423

__arc_elem_witness_tagged_union_int_float_complex_string.exit423: ; preds = %do_release.i.i.i373, %skip_dtor.i.i.i380
  store i64 0, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.11.transitions, i64 16), align 16
  store i64 1, ptr @__bucle.src.11.transitions, align 16
  store double 1.100000e+01, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.11.transitions, i64 8), align 8
  %238 = tail call ptr @buchar_string_from_literal(ptr nonnull @.str.lit.380, i64 6)
  %239 = load i64, ptr @__bucle.src.11.transitions, align 16, !tbaa !49
  %240 = icmp eq i64 %239, 3
  br i1 %240, label %241, label %do_release.i.i.i441

241:                                              ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit423
  %242 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.11.transitions, i64 8), align 8, !tbaa !51
  %243 = inttoptr i64 %242 to ptr
  %244 = icmp eq i64 %242, 0
  br i1 %244, label %do_release.i.i.i441, label %do_release.i.i.i424

do_release.i.i.i424:                              ; preds = %241
  %hdr.i.i4.i425 = getelementptr i8, ptr %243, i64 -16
  %rc.i.i5.i426 = load i64, ptr %hdr.i.i4.i425, align 4
  %rc1.i.i.i427 = add i64 %rc.i.i5.i426, -1
  store i64 %rc1.i.i.i427, ptr %hdr.i.i4.i425, align 4
  %245 = icmp eq i64 %rc1.i.i.i427, 0
  br i1 %245, label %do_free.i.i.i428, label %do_release.i.i.i441

do_free.i.i.i428:                                 ; preds = %do_release.i.i.i424
  %tidp.i.i.i429 = getelementptr i8, ptr %243, i64 -8
  %tid.i.i.i430 = load i32, ptr %tidp.i.i.i429, align 4
  %246 = add i32 %tid.i.i.i430, -1
  %247 = icmp ult i32 %246, 63
  br i1 %247, label %lookup_desc.i.i.i432, label %skip_dtor.i.i.i431

lookup_desc.i.i.i432:                             ; preds = %do_free.i.i.i428
  %idx.i.i.i433 = zext nneg i32 %tid.i.i.i430 to i64
  %slot.i.i.i434 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i433
  %desc.i.i.i435 = load ptr, ptr %slot.i.i.i434, align 8
  %248 = icmp eq ptr %desc.i.i.i435, null
  br i1 %248, label %skip_dtor.i.i.i431, label %read_dtor.i.i.i436

read_dtor.i.i.i436:                               ; preds = %lookup_desc.i.i.i432
  %dtorp.i.i.i437 = getelementptr inbounds nuw i8, ptr %desc.i.i.i435, i64 16
  %dtor.i.i.i438 = load ptr, ptr %dtorp.i.i.i437, align 8
  %249 = icmp eq ptr %dtor.i.i.i438, null
  br i1 %249, label %skip_dtor.i.i.i431, label %call_dtor.i.i.i439

call_dtor.i.i.i439:                               ; preds = %read_dtor.i.i.i436
  tail call void %dtor.i.i.i438(ptr nonnull %243) #45
  br label %skip_dtor.i.i.i431

skip_dtor.i.i.i431:                               ; preds = %call_dtor.i.i.i439, %read_dtor.i.i.i436, %lookup_desc.i.i.i432, %do_free.i.i.i428
  tail call void @bucle_pool_free(ptr %hdr.i.i4.i425)
  br label %do_release.i.i.i441

do_release.i.i.i441:                              ; preds = %skip_dtor.i.i.i431, %do_release.i.i.i424, %241, %__arc_elem_witness_tagged_union_int_float_complex_string.exit423
  store i64 0, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.11.transitions, i64 16), align 16
  store i64 3, ptr @__bucle.src.11.transitions, align 16
  store ptr %238, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.11.transitions, i64 8), align 8
  %hdr.i.i4.i442 = getelementptr i8, ptr %238, i64 -16
  %rc.i.i5.i443 = load i64, ptr %hdr.i.i4.i442, align 4
  %rc1.i.i.i444 = add i64 %rc.i.i5.i443, -1
  store i64 %rc1.i.i.i444, ptr %hdr.i.i4.i442, align 4
  %250 = icmp eq i64 %rc1.i.i.i444, 0
  br i1 %250, label %do_free.i.i.i445, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit457

do_free.i.i.i445:                                 ; preds = %do_release.i.i.i441
  %tidp.i.i.i446 = getelementptr i8, ptr %238, i64 -8
  %tid.i.i.i447 = load i32, ptr %tidp.i.i.i446, align 4
  %251 = add i32 %tid.i.i.i447, -1
  %252 = icmp ult i32 %251, 63
  br i1 %252, label %lookup_desc.i.i.i449, label %skip_dtor.i.i.i448

lookup_desc.i.i.i449:                             ; preds = %do_free.i.i.i445
  %idx.i.i.i450 = zext nneg i32 %tid.i.i.i447 to i64
  %slot.i.i.i451 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i450
  %desc.i.i.i452 = load ptr, ptr %slot.i.i.i451, align 8
  %253 = icmp eq ptr %desc.i.i.i452, null
  br i1 %253, label %skip_dtor.i.i.i448, label %read_dtor.i.i.i453

read_dtor.i.i.i453:                               ; preds = %lookup_desc.i.i.i449
  %dtorp.i.i.i454 = getelementptr inbounds nuw i8, ptr %desc.i.i.i452, i64 16
  %dtor.i.i.i455 = load ptr, ptr %dtorp.i.i.i454, align 8
  %254 = icmp eq ptr %dtor.i.i.i455, null
  br i1 %254, label %skip_dtor.i.i.i448, label %call_dtor.i.i.i456

call_dtor.i.i.i456:                               ; preds = %read_dtor.i.i.i453
  tail call void %dtor.i.i.i455(ptr nonnull %238) #45
  br label %skip_dtor.i.i.i448

skip_dtor.i.i.i448:                               ; preds = %call_dtor.i.i.i456, %read_dtor.i.i.i453, %lookup_desc.i.i.i449, %do_free.i.i.i445
  tail call void @bucle_pool_free(ptr %hdr.i.i4.i442)
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit457

__arc_elem_witness_tagged_union_int_float_complex_string.exit457: ; preds = %do_release.i.i.i441, %skip_dtor.i.i.i448
  store i64 2, ptr @__bucle.src.11.transitions, align 16
  store <2 x double> <double 1.300000e+01, double 1.400000e+01>, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.11.transitions, i64 8), align 8
  %255 = tail call ptr @buchar_string_from_literal(ptr nonnull @.str.lit.401, i64 7)
  %256 = load i64, ptr @__bucle.src.11.transitions, align 16, !tbaa !49
  %257 = icmp eq i64 %256, 3
  br i1 %257, label %258, label %do_release.i.i.i475

258:                                              ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit457
  %259 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.11.transitions, i64 8), align 8, !tbaa !51
  %260 = inttoptr i64 %259 to ptr
  %261 = icmp eq i64 %259, 0
  br i1 %261, label %do_release.i.i.i475, label %do_release.i.i.i458

do_release.i.i.i458:                              ; preds = %258
  %hdr.i.i4.i459 = getelementptr i8, ptr %260, i64 -16
  %rc.i.i5.i460 = load i64, ptr %hdr.i.i4.i459, align 4
  %rc1.i.i.i461 = add i64 %rc.i.i5.i460, -1
  store i64 %rc1.i.i.i461, ptr %hdr.i.i4.i459, align 4
  %262 = icmp eq i64 %rc1.i.i.i461, 0
  br i1 %262, label %do_free.i.i.i462, label %do_release.i.i.i475

do_free.i.i.i462:                                 ; preds = %do_release.i.i.i458
  %tidp.i.i.i463 = getelementptr i8, ptr %260, i64 -8
  %tid.i.i.i464 = load i32, ptr %tidp.i.i.i463, align 4
  %263 = add i32 %tid.i.i.i464, -1
  %264 = icmp ult i32 %263, 63
  br i1 %264, label %lookup_desc.i.i.i466, label %skip_dtor.i.i.i465

lookup_desc.i.i.i466:                             ; preds = %do_free.i.i.i462
  %idx.i.i.i467 = zext nneg i32 %tid.i.i.i464 to i64
  %slot.i.i.i468 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i467
  %desc.i.i.i469 = load ptr, ptr %slot.i.i.i468, align 8
  %265 = icmp eq ptr %desc.i.i.i469, null
  br i1 %265, label %skip_dtor.i.i.i465, label %read_dtor.i.i.i470

read_dtor.i.i.i470:                               ; preds = %lookup_desc.i.i.i466
  %dtorp.i.i.i471 = getelementptr inbounds nuw i8, ptr %desc.i.i.i469, i64 16
  %dtor.i.i.i472 = load ptr, ptr %dtorp.i.i.i471, align 8
  %266 = icmp eq ptr %dtor.i.i.i472, null
  br i1 %266, label %skip_dtor.i.i.i465, label %call_dtor.i.i.i473

call_dtor.i.i.i473:                               ; preds = %read_dtor.i.i.i470
  tail call void %dtor.i.i.i472(ptr nonnull %260) #45
  br label %skip_dtor.i.i.i465

skip_dtor.i.i.i465:                               ; preds = %call_dtor.i.i.i473, %read_dtor.i.i.i470, %lookup_desc.i.i.i466, %do_free.i.i.i462
  tail call void @bucle_pool_free(ptr %hdr.i.i4.i459)
  br label %do_release.i.i.i475

do_release.i.i.i475:                              ; preds = %skip_dtor.i.i.i465, %do_release.i.i.i458, %258, %__arc_elem_witness_tagged_union_int_float_complex_string.exit457
  store i64 0, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.11.transitions, i64 16), align 16
  store i64 3, ptr @__bucle.src.11.transitions, align 16
  store ptr %255, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.11.transitions, i64 8), align 8
  %hdr.i.i4.i476 = getelementptr i8, ptr %255, i64 -16
  %rc.i.i5.i477 = load i64, ptr %hdr.i.i4.i476, align 4
  %rc1.i.i.i478 = add i64 %rc.i.i5.i477, -1
  store i64 %rc1.i.i.i478, ptr %hdr.i.i4.i476, align 4
  %267 = icmp eq i64 %rc1.i.i.i478, 0
  br i1 %267, label %do_free.i.i.i479, label %buchar_variant_typename.exit492

do_free.i.i.i479:                                 ; preds = %do_release.i.i.i475
  %tidp.i.i.i480 = getelementptr i8, ptr %255, i64 -8
  %tid.i.i.i481 = load i32, ptr %tidp.i.i.i480, align 4
  %268 = add i32 %tid.i.i.i481, -1
  %269 = icmp ult i32 %268, 63
  br i1 %269, label %lookup_desc.i.i.i483, label %skip_dtor.i.i.i482

lookup_desc.i.i.i483:                             ; preds = %do_free.i.i.i479
  %idx.i.i.i484 = zext nneg i32 %tid.i.i.i481 to i64
  %slot.i.i.i485 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i484
  %desc.i.i.i486 = load ptr, ptr %slot.i.i.i485, align 8
  %270 = icmp eq ptr %desc.i.i.i486, null
  br i1 %270, label %skip_dtor.i.i.i482, label %read_dtor.i.i.i487

read_dtor.i.i.i487:                               ; preds = %lookup_desc.i.i.i483
  %dtorp.i.i.i488 = getelementptr inbounds nuw i8, ptr %desc.i.i.i486, i64 16
  %dtor.i.i.i489 = load ptr, ptr %dtorp.i.i.i488, align 8
  %271 = icmp eq ptr %dtor.i.i.i489, null
  br i1 %271, label %skip_dtor.i.i.i482, label %call_dtor.i.i.i490

call_dtor.i.i.i490:                               ; preds = %read_dtor.i.i.i487
  tail call void %dtor.i.i.i489(ptr nonnull %255) #45
  br label %skip_dtor.i.i.i482

skip_dtor.i.i.i482:                               ; preds = %call_dtor.i.i.i490, %read_dtor.i.i.i487, %lookup_desc.i.i.i483, %do_free.i.i.i479
  tail call void @bucle_pool_free(ptr %hdr.i.i4.i476)
  br label %buchar_variant_typename.exit492

buchar_variant_typename.exit492:                  ; preds = %do_release.i.i.i475, %skip_dtor.i.i.i482
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(24) @__bucle.src.11.transitions, i8 0, i64 24, i1 false)
  store i64 16, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.11.transitions, i64 8), align 8
  %272 = tail call noundef nonnull ptr @buchar_string_from_literal(ptr noundef nonnull @.str.3.74, i64 noundef 3) #45
  tail call void @buchar_variant_print_noeol(ptr nonnull @__bucle.src.11.transitions)
  %putchar.i493 = tail call i32 @putchar(i32 32)
  %273 = getelementptr inbounds nuw i8, ptr %272, i64 16
  %274 = load ptr, ptr %273, align 8, !tbaa !44
  %275 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.168, ptr noundef %274) #45
  %putchar.i494 = tail call i32 @putchar(i32 10)
  %hdr.i496 = getelementptr i8, ptr %272, i64 -16
  %rc.i497 = load i64, ptr %hdr.i496, align 8
  %rc1.i498 = add i64 %rc.i497, -1
  store i64 %rc1.i498, ptr %hdr.i496, align 8
  %276 = icmp eq i64 %rc1.i498, 0
  br i1 %276, label %do_free.i499, label %bucle_arc_release.exit511

do_free.i499:                                     ; preds = %buchar_variant_typename.exit492
  %tidp.i500 = getelementptr i8, ptr %272, i64 -8
  %tid.i501 = load i32, ptr %tidp.i500, align 4
  %277 = add i32 %tid.i501, -1
  %278 = icmp ult i32 %277, 63
  br i1 %278, label %lookup_desc.i503, label %skip_dtor.i502

lookup_desc.i503:                                 ; preds = %do_free.i499
  %idx.i504 = zext nneg i32 %tid.i501 to i64
  %slot.i505 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i504
  %desc.i506 = load ptr, ptr %slot.i505, align 8
  %279 = icmp eq ptr %desc.i506, null
  br i1 %279, label %skip_dtor.i502, label %read_dtor.i507

read_dtor.i507:                                   ; preds = %lookup_desc.i503
  %dtorp.i508 = getelementptr inbounds nuw i8, ptr %desc.i506, i64 16
  %dtor.i509 = load ptr, ptr %dtorp.i508, align 8
  %280 = icmp eq ptr %dtor.i509, null
  br i1 %280, label %skip_dtor.i502, label %call_dtor.i510

call_dtor.i510:                                   ; preds = %read_dtor.i507
  tail call void %dtor.i509(ptr nonnull %272)
  br label %skip_dtor.i502

skip_dtor.i502:                                   ; preds = %call_dtor.i510, %read_dtor.i507, %lookup_desc.i503, %do_free.i499
  tail call void @bucle_pool_free(ptr %hdr.i496)
  br label %bucle_arc_release.exit511

bucle_arc_release.exit511:                        ; preds = %buchar_variant_typename.exit492, %skip_dtor.i502
  %.sroa.0.0.copyload.i = load i64, ptr @__bucle.src.12.string_value, align 16
  %.sroa.4.0.copyload.i = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.12.string_value, i64 8), align 8
  %.sroa.6.0.copyload.i = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.12.string_value, i64 16), align 16
  %281 = icmp eq i64 %.sroa.0.0.copyload.i, 3
  br i1 %281, label %282, label %__bucle.src.4.echo.exit

282:                                              ; preds = %bucle_arc_release.exit511
  %283 = icmp eq i64 %.sroa.4.0.copyload.i, 0
  br i1 %283, label %__bucle.src.4.echo.exit.thread, label %do_release.i.i.i.i

do_release.i.i.i.i:                               ; preds = %282
  %284 = inttoptr i64 %.sroa.4.0.copyload.i to ptr
  %hdr.i.i2.i.i = getelementptr i8, ptr %284, i64 -16
  %rc.i.i3.i.i = load i64, ptr %hdr.i.i2.i.i, align 4
  %285 = add i64 %rc.i.i3.i.i, 1
  store i64 %285, ptr %hdr.i.i2.i.i, align 4
  %286 = icmp eq i64 %285, 0
  br i1 %286, label %do_free.i.i.i.i, label %__bucle.src.4.echo.exit.thread

do_free.i.i.i.i:                                  ; preds = %do_release.i.i.i.i
  %tidp.i.i.i.i = getelementptr i8, ptr %284, i64 -8
  %tid.i.i.i.i = load i32, ptr %tidp.i.i.i.i, align 4
  %287 = add i32 %tid.i.i.i.i, -1
  %288 = icmp ult i32 %287, 63
  br i1 %288, label %lookup_desc.i.i.i.i, label %skip_dtor.i.i.i.i

lookup_desc.i.i.i.i:                              ; preds = %do_free.i.i.i.i
  %idx.i.i.i.i = zext nneg i32 %tid.i.i.i.i to i64
  %slot.i.i.i.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i.i
  %desc.i.i.i.i = load ptr, ptr %slot.i.i.i.i, align 8
  %289 = icmp eq ptr %desc.i.i.i.i, null
  br i1 %289, label %skip_dtor.i.i.i.i, label %read_dtor.i.i.i.i

read_dtor.i.i.i.i:                                ; preds = %lookup_desc.i.i.i.i
  %dtorp.i.i.i.i = getelementptr inbounds nuw i8, ptr %desc.i.i.i.i, i64 16
  %dtor.i.i.i.i = load ptr, ptr %dtorp.i.i.i.i, align 8
  %290 = icmp eq ptr %dtor.i.i.i.i, null
  br i1 %290, label %skip_dtor.i.i.i.i, label %call_dtor.i.i.i.i

call_dtor.i.i.i.i:                                ; preds = %read_dtor.i.i.i.i
  tail call void %dtor.i.i.i.i(ptr nonnull %284) #45
  br label %skip_dtor.i.i.i.i

skip_dtor.i.i.i.i:                                ; preds = %call_dtor.i.i.i.i, %read_dtor.i.i.i.i, %lookup_desc.i.i.i.i, %do_free.i.i.i.i
  tail call void @bucle_pool_free(ptr %hdr.i.i2.i.i)
  br label %__bucle.src.4.echo.exit.thread

__bucle.src.4.echo.exit.thread:                   ; preds = %282, %skip_dtor.i.i.i.i, %do_release.i.i.i.i
  store i64 3, ptr @__bucle.src.8.returned, align 16
  store i64 %.sroa.4.0.copyload.i, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.8.returned, i64 8), align 8
  store i64 %.sroa.6.0.copyload.i, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.8.returned, i64 16), align 16
  br label %292

__bucle.src.4.echo.exit:                          ; preds = %bucle_arc_release.exit511
  store i64 %.sroa.0.0.copyload.i, ptr @__bucle.src.8.returned, align 16
  store i64 %.sroa.4.0.copyload.i, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.8.returned, i64 8), align 8
  store i64 %.sroa.6.0.copyload.i, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.8.returned, i64 16), align 16
  %291 = icmp ult i64 %.sroa.0.0.copyload.i, 4
  br i1 %291, label %292, label %buchar_variant_typename.exit512

292:                                              ; preds = %__bucle.src.4.echo.exit.thread, %__bucle.src.4.echo.exit
  %293 = getelementptr inbounds nuw ptr, ptr @switch.table.variant_type_name, i64 %.sroa.0.0.copyload.i
  %294 = load ptr, ptr %293, align 8
  br label %buchar_variant_typename.exit512

buchar_variant_typename.exit512:                  ; preds = %__bucle.src.4.echo.exit, %292
  %295 = phi ptr [ %294, %292 ], [ @.str.7.78, %__bucle.src.4.echo.exit ]
  %296 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %295)
  %297 = tail call noundef nonnull ptr @buchar_string_from_literal(ptr noundef nonnull %295, i64 noundef %296) #45
  tail call void @buchar_variant_print_noeol(ptr nonnull @__bucle.src.8.returned)
  %putchar.i513 = tail call i32 @putchar(i32 32)
  %298 = getelementptr inbounds nuw i8, ptr %297, i64 16
  %299 = load ptr, ptr %298, align 8, !tbaa !44
  %300 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.168, ptr noundef %299) #45
  %putchar.i514 = tail call i32 @putchar(i32 10)
  %hdr.i516 = getelementptr i8, ptr %297, i64 -16
  %rc.i517 = load i64, ptr %hdr.i516, align 8
  %rc1.i518 = add i64 %rc.i517, -1
  store i64 %rc1.i518, ptr %hdr.i516, align 8
  %301 = icmp eq i64 %rc1.i518, 0
  br i1 %301, label %do_free.i519, label %bucle_arc_release.exit531

do_free.i519:                                     ; preds = %buchar_variant_typename.exit512
  %tidp.i520 = getelementptr i8, ptr %297, i64 -8
  %tid.i521 = load i32, ptr %tidp.i520, align 4
  %302 = add i32 %tid.i521, -1
  %303 = icmp ult i32 %302, 63
  br i1 %303, label %lookup_desc.i523, label %skip_dtor.i522

lookup_desc.i523:                                 ; preds = %do_free.i519
  %idx.i524 = zext nneg i32 %tid.i521 to i64
  %slot.i525 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i524
  %desc.i526 = load ptr, ptr %slot.i525, align 8
  %304 = icmp eq ptr %desc.i526, null
  br i1 %304, label %skip_dtor.i522, label %read_dtor.i527

read_dtor.i527:                                   ; preds = %lookup_desc.i523
  %dtorp.i528 = getelementptr inbounds nuw i8, ptr %desc.i526, i64 16
  %dtor.i529 = load ptr, ptr %dtorp.i528, align 8
  %305 = icmp eq ptr %dtor.i529, null
  br i1 %305, label %skip_dtor.i522, label %call_dtor.i530

call_dtor.i530:                                   ; preds = %read_dtor.i527
  tail call void %dtor.i529(ptr nonnull %297)
  br label %skip_dtor.i522

skip_dtor.i522:                                   ; preds = %call_dtor.i530, %read_dtor.i527, %lookup_desc.i523, %do_free.i519
  tail call void @bucle_pool_free(ptr %hdr.i516)
  br label %bucle_arc_release.exit531

bucle_arc_release.exit531:                        ; preds = %buchar_variant_typename.exit512, %skip_dtor.i522
  %306 = load i64, ptr @__bucle.src.8.returned, align 16
  %307 = icmp eq i64 %306, 0
  br i1 %307, label %variant.match.body.22, label %variant.match.otherwise.20

__arc_elem_witness_tagged_union_int_float_complex_string.exit553.sink.split: ; preds = %do_free.i962, %lookup_desc.i966, %read_dtor.i970, %call_dtor.i973, %do_free.i943, %lookup_desc.i947, %read_dtor.i951, %call_dtor.i954
  %hdr.i959.sink = phi ptr [ %hdr.i940, %do_free.i943 ], [ %hdr.i940, %call_dtor.i954 ], [ %hdr.i940, %read_dtor.i951 ], [ %hdr.i940, %lookup_desc.i947 ], [ %hdr.i959, %call_dtor.i973 ], [ %hdr.i959, %read_dtor.i970 ], [ %hdr.i959, %lookup_desc.i966 ], [ %hdr.i959, %do_free.i962 ]
  tail call void @bucle_pool_free(ptr %hdr.i959.sink)
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit553

__arc_elem_witness_tagged_union_int_float_complex_string.exit553: ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit553.sink.split, %variant.match.body.22, %variant.match.otherwise.20
  %308 = tail call ptr @buchar_string_from_literal(ptr nonnull @.str.lit.456, i64 6)
  store i64 3, ptr @__bucle.src.12.record_value, align 16
  store ptr %308, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.12.record_value, i64 8), align 8
  store i64 0, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.12.record_value, i64 16), align 16
  tail call void @buchar_variant_print_noeol(ptr nonnull @__bucle.src.12.record_value)
  %putchar.i532 = tail call i32 @putchar(i32 10)
  %309 = tail call ptr @buchar_string_from_literal(ptr nonnull @.str.lit.486, i64 5)
  %310 = ptrtoint ptr %309 to i64
  store i64 3, ptr @__bucle.src.11.tuple_value, align 16
  store i64 %310, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.11.tuple_value, i64 8), align 8
  store i64 0, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.11.tuple_value, i64 16), align 16
  store i64 9, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.11.tuple_value, i64 24), align 8
  store i64 0, ptr @__bucle.src.12.tuple_number, align 8
  store i64 3, ptr @__bucle.src.13.tuple_payload, align 16
  store i64 %310, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.13.tuple_payload, i64 8), align 8
  store i64 0, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.13.tuple_payload, i64 16), align 16
  %hdr.i.i.i551 = getelementptr i8, ptr %309, i64 -16
  %rc.i.i.i552 = load i64, ptr %hdr.i.i.i551, align 4
  %311 = add i64 %rc.i.i.i552, 1
  store i64 %311, ptr %hdr.i.i.i551, align 4
  store i64 9, ptr @__bucle.src.12.tuple_number, align 8
  tail call void @buchar_variant_print_noeol(ptr nonnull @__bucle.src.13.tuple_payload)
  %putchar.i554 = tail call i32 @putchar(i32 32)
  %312 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.169, i64 noundef 9) #45
  %putchar.i555 = tail call i32 @putchar(i32 10)
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(96) @__bucle.src.6.values, i8 0, i64 96, i1 false)
  store i64 1, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.6.values, i64 8), align 8
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) getelementptr inbounds nuw (i8, ptr @__bucle.src.6.values, i64 32), i8 0, i64 16, i1 false)
  store i64 1, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.6.values, i64 24), align 8
  store double 2.500000e+00, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.6.values, i64 32), align 16
  store i64 2, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.6.values, i64 48), align 16
  store <2 x double> <double 3.000000e+00, double 4.000000e+00>, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.6.values, i64 56), align 8
  %313 = tail call ptr @buchar_string_from_literal(ptr nonnull @.str.lit.581, i64 5)
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) getelementptr inbounds nuw (i8, ptr @__bucle.src.6.values, i64 80), i8 0, i64 16, i1 false)
  store i64 3, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.6.values, i64 72), align 8
  store ptr %313, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.6.values, i64 80), align 16
  tail call void @buchar_variant_print_noeol(ptr nonnull @__bucle.src.6.values)
  %putchar.i556 = tail call i32 @putchar(i32 32)
  tail call void @buchar_variant_print_noeol(ptr nonnull getelementptr inbounds nuw (i8, ptr @__bucle.src.6.values, i64 24))
  %putchar.i557 = tail call i32 @putchar(i32 32)
  tail call void @buchar_variant_print_noeol(ptr nonnull getelementptr inbounds nuw (i8, ptr @__bucle.src.6.values, i64 48))
  %putchar.i558 = tail call i32 @putchar(i32 32)
  tail call void @buchar_variant_print_noeol(ptr nonnull getelementptr inbounds nuw (i8, ptr @__bucle.src.6.values, i64 72))
  %putchar.i559 = tail call i32 @putchar(i32 10)
  %314 = tail call ptr @buchar_string_from_literal(ptr nonnull @.str.7.101, i64 4)
  %315 = tail call ptr @buchar_list_new(i64 24)
  %316 = getelementptr inbounds nuw i8, ptr %315, i64 32
  store ptr @__arc_elem_witness_tagged_union_int_float_complex_string, ptr %316, align 8, !tbaa !53
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %0, i8 0, i64 24, i1 false)
  %.8..8..8..sroa_idx1069 = getelementptr inbounds nuw i8, ptr %0, i64 8
  store i64 1, ptr %.8..8..8..sroa_idx1069, align 8
  %317 = getelementptr inbounds nuw i8, ptr %315, i64 8
  %318 = load i64, ptr %317, align 8, !tbaa !56
  %319 = add i64 %318, 1
  %320 = getelementptr inbounds nuw i8, ptr %315, i64 16
  %321 = load i64, ptr %320, align 8, !tbaa !57
  %322 = icmp slt i64 %321, %319
  br i1 %322, label %323, label %324

323:                                              ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit553
  tail call fastcc void @list_grow(ptr noundef nonnull %315, i64 noundef %319) #46
  br label %324

324:                                              ; preds = %323, %__arc_elem_witness_tagged_union_int_float_complex_string.exit553
  %325 = load ptr, ptr %315, align 8, !tbaa !58
  %326 = getelementptr inbounds nuw i8, ptr %315, i64 24
  %327 = load i64, ptr %326, align 8, !tbaa !59
  %328 = mul i64 %327, %318
  %329 = getelementptr inbounds i8, ptr %325, i64 %328
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %329, ptr nonnull readonly align 8 %0, i64 %327, i1 false)
  %330 = load ptr, ptr %316, align 8, !tbaa !53
  %.not.i.i = icmp eq ptr %330, null
  br i1 %.not.i.i, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit576, label %do.i.i

do.i.i:                                           ; preds = %324
  tail call void %330(i64 0, ptr %329) #45
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit576

__arc_elem_witness_tagged_union_int_float_complex_string.exit576: ; preds = %do.i.i, %324
  store i64 %319, ptr %317, align 8, !tbaa !56
  %.16..sroa_idx1068 = getelementptr inbounds nuw i8, ptr %1, i64 16
  store i64 0, ptr %.16..sroa_idx1068, align 8
  store i64 1, ptr %1, align 8
  %.8..8..8..sroa_idx1067 = getelementptr inbounds nuw i8, ptr %1, i64 8
  store double 2.500000e+00, ptr %.8..8..8..sroa_idx1067, align 8
  %331 = add i64 %318, 2
  %332 = load i64, ptr %320, align 8, !tbaa !57
  %333 = icmp slt i64 %332, %331
  br i1 %333, label %334, label %335

334:                                              ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit576
  tail call fastcc void @list_grow(ptr noundef nonnull %315, i64 noundef %331) #46
  br label %335

335:                                              ; preds = %334, %__arc_elem_witness_tagged_union_int_float_complex_string.exit576
  %336 = load ptr, ptr %315, align 8, !tbaa !58
  %337 = load i64, ptr %326, align 8, !tbaa !59
  %338 = mul i64 %337, %319
  %339 = getelementptr inbounds i8, ptr %336, i64 %338
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %339, ptr nonnull readonly align 8 %1, i64 %337, i1 false)
  %340 = load ptr, ptr %316, align 8, !tbaa !53
  %.not.i.i577 = icmp eq ptr %340, null
  br i1 %.not.i.i577, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit596, label %do.i.i578

do.i.i578:                                        ; preds = %335
  tail call void %340(i64 0, ptr %339) #45
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit596

__arc_elem_witness_tagged_union_int_float_complex_string.exit596: ; preds = %do.i.i578, %335
  store i64 %331, ptr %317, align 8, !tbaa !56
  store i64 2, ptr %2, align 8
  %.8..8..8..sroa_idx1066 = getelementptr inbounds nuw i8, ptr %2, i64 8
  store <2 x double> <double 3.000000e+00, double 4.000000e+00>, ptr %.8..8..8..sroa_idx1066, align 8
  %341 = add i64 %318, 3
  %342 = load i64, ptr %320, align 8, !tbaa !57
  %343 = icmp slt i64 %342, %341
  br i1 %343, label %344, label %345

344:                                              ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit596
  tail call fastcc void @list_grow(ptr noundef nonnull %315, i64 noundef %341) #46
  br label %345

345:                                              ; preds = %344, %__arc_elem_witness_tagged_union_int_float_complex_string.exit596
  %346 = load ptr, ptr %315, align 8, !tbaa !58
  %347 = load i64, ptr %326, align 8, !tbaa !59
  %348 = mul i64 %347, %331
  %349 = getelementptr inbounds i8, ptr %346, i64 %348
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %349, ptr nonnull readonly align 8 %2, i64 %347, i1 false)
  %350 = load ptr, ptr %316, align 8, !tbaa !53
  %.not.i.i597 = icmp eq ptr %350, null
  br i1 %.not.i.i597, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit616, label %do.i.i598

do.i.i598:                                        ; preds = %345
  tail call void %350(i64 0, ptr %349) #45
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit616

__arc_elem_witness_tagged_union_int_float_complex_string.exit616: ; preds = %do.i.i598, %345
  store i64 %341, ptr %317, align 8, !tbaa !56
  %.16..sroa_idx1065 = getelementptr inbounds nuw i8, ptr %3, i64 16
  store i64 0, ptr %.16..sroa_idx1065, align 8
  store i64 3, ptr %3, align 8
  %.8..8..8..sroa_idx1064 = getelementptr inbounds nuw i8, ptr %3, i64 8
  store ptr %314, ptr %.8..8..8..sroa_idx1064, align 8
  %351 = add i64 %318, 4
  %352 = load i64, ptr %320, align 8, !tbaa !57
  %353 = icmp slt i64 %352, %351
  br i1 %353, label %354, label %355

354:                                              ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit616
  tail call fastcc void @list_grow(ptr noundef nonnull %315, i64 noundef %351) #46
  br label %355

355:                                              ; preds = %354, %__arc_elem_witness_tagged_union_int_float_complex_string.exit616
  %356 = load ptr, ptr %315, align 8, !tbaa !58
  %357 = load i64, ptr %326, align 8, !tbaa !59
  %358 = mul i64 %357, %341
  %359 = getelementptr inbounds i8, ptr %356, i64 %358
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %359, ptr nonnull readonly align 8 %3, i64 %357, i1 false)
  %360 = load ptr, ptr %316, align 8, !tbaa !53
  %.not.i.i617 = icmp eq ptr %360, null
  br i1 %.not.i.i617, label %do_release.i.i.i620, label %do.i.i618

do.i.i618:                                        ; preds = %355
  tail call void %360(i64 0, ptr %359) #45
  br label %do_release.i.i.i620

do_release.i.i.i620:                              ; preds = %355, %do.i.i618
  store i64 %351, ptr %317, align 8, !tbaa !56
  %hdr.i.i4.i621 = getelementptr i8, ptr %314, i64 -16
  %rc.i.i5.i622 = load i64, ptr %hdr.i.i4.i621, align 4
  %rc1.i.i.i623 = add i64 %rc.i.i5.i622, -1
  store i64 %rc1.i.i.i623, ptr %hdr.i.i4.i621, align 4
  %361 = icmp eq i64 %rc1.i.i.i623, 0
  br i1 %361, label %do_free.i.i.i624, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit636

do_free.i.i.i624:                                 ; preds = %do_release.i.i.i620
  %tidp.i.i.i625 = getelementptr i8, ptr %314, i64 -8
  %tid.i.i.i626 = load i32, ptr %tidp.i.i.i625, align 4
  %362 = add i32 %tid.i.i.i626, -1
  %363 = icmp ult i32 %362, 63
  br i1 %363, label %lookup_desc.i.i.i628, label %skip_dtor.i.i.i627

lookup_desc.i.i.i628:                             ; preds = %do_free.i.i.i624
  %idx.i.i.i629 = zext nneg i32 %tid.i.i.i626 to i64
  %slot.i.i.i630 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i629
  %desc.i.i.i631 = load ptr, ptr %slot.i.i.i630, align 8
  %364 = icmp eq ptr %desc.i.i.i631, null
  br i1 %364, label %skip_dtor.i.i.i627, label %read_dtor.i.i.i632

read_dtor.i.i.i632:                               ; preds = %lookup_desc.i.i.i628
  %dtorp.i.i.i633 = getelementptr inbounds nuw i8, ptr %desc.i.i.i631, i64 16
  %dtor.i.i.i634 = load ptr, ptr %dtorp.i.i.i633, align 8
  %365 = icmp eq ptr %dtor.i.i.i634, null
  br i1 %365, label %skip_dtor.i.i.i627, label %call_dtor.i.i.i635

call_dtor.i.i.i635:                               ; preds = %read_dtor.i.i.i632
  tail call void %dtor.i.i.i634(ptr nonnull %314) #45
  br label %skip_dtor.i.i.i627

skip_dtor.i.i.i627:                               ; preds = %call_dtor.i.i.i635, %read_dtor.i.i.i632, %lookup_desc.i.i.i628, %do_free.i.i.i624
  tail call void @bucle_pool_free(ptr %hdr.i.i4.i621)
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit636

__arc_elem_witness_tagged_union_int_float_complex_string.exit636: ; preds = %do_release.i.i.i620, %skip_dtor.i.i.i627
  store ptr %315, ptr @__bucle.src.5.items, align 8
  %366 = tail call ptr @buchar_string_from_literal(ptr nonnull @.str.7.101, i64 4)
  store i64 0, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.6.target, i64 16), align 16
  store i64 3, ptr @__bucle.src.6.target, align 16
  store ptr %366, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.6.target, i64 8), align 8
  %367 = load ptr, ptr @__bucle.src.5.items, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %4, ptr noundef nonnull align 16 dereferenceable(24) @__bucle.src.6.target, i64 24, i1 false)
  %368 = load i64, ptr %4, align 8, !tbaa !49
  %369 = icmp eq i64 %368, 3
  br i1 %369, label %370, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit640

370:                                              ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit636
  %371 = getelementptr inbounds nuw i8, ptr %4, i64 8
  %372 = load i64, ptr %371, align 8, !tbaa !51
  %373 = icmp eq i64 %372, 0
  br i1 %373, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit657.critedge, label %do_retain.i.i.i637

do_retain.i.i.i637:                               ; preds = %370
  %374 = inttoptr i64 %372 to ptr
  %hdr.i.i.i638 = getelementptr i8, ptr %374, i64 -16
  %rc.i.i.i639 = load i64, ptr %hdr.i.i.i638, align 4
  %375 = add i64 %rc.i.i.i639, 1
  store i64 %375, ptr %hdr.i.i.i638, align 4
  call void @buchar_list_remove_variant(ptr %367, ptr nonnull %4)
  %rc.i.i5.i643 = load i64, ptr %hdr.i.i.i638, align 4
  %rc1.i.i.i644 = add i64 %rc.i.i5.i643, -1
  store i64 %rc1.i.i.i644, ptr %hdr.i.i.i638, align 4
  %376 = icmp eq i64 %rc1.i.i.i644, 0
  br i1 %376, label %do_free.i.i.i645, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit657

__arc_elem_witness_tagged_union_int_float_complex_string.exit640: ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit636
  call void @buchar_list_remove_variant(ptr %367, ptr nonnull %4)
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit657

do_free.i.i.i645:                                 ; preds = %do_retain.i.i.i637
  %tidp.i.i.i646 = getelementptr i8, ptr %374, i64 -8
  %tid.i.i.i647 = load i32, ptr %tidp.i.i.i646, align 4
  %377 = add i32 %tid.i.i.i647, -1
  %378 = icmp ult i32 %377, 63
  br i1 %378, label %lookup_desc.i.i.i649, label %skip_dtor.i.i.i648

lookup_desc.i.i.i649:                             ; preds = %do_free.i.i.i645
  %idx.i.i.i650 = zext nneg i32 %tid.i.i.i647 to i64
  %slot.i.i.i651 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i650
  %desc.i.i.i652 = load ptr, ptr %slot.i.i.i651, align 8
  %379 = icmp eq ptr %desc.i.i.i652, null
  br i1 %379, label %skip_dtor.i.i.i648, label %read_dtor.i.i.i653

read_dtor.i.i.i653:                               ; preds = %lookup_desc.i.i.i649
  %dtorp.i.i.i654 = getelementptr inbounds nuw i8, ptr %desc.i.i.i652, i64 16
  %dtor.i.i.i655 = load ptr, ptr %dtorp.i.i.i654, align 8
  %380 = icmp eq ptr %dtor.i.i.i655, null
  br i1 %380, label %skip_dtor.i.i.i648, label %call_dtor.i.i.i656

call_dtor.i.i.i656:                               ; preds = %read_dtor.i.i.i653
  tail call void %dtor.i.i.i655(ptr nonnull %374) #45
  br label %skip_dtor.i.i.i648

skip_dtor.i.i.i648:                               ; preds = %call_dtor.i.i.i656, %read_dtor.i.i.i653, %lookup_desc.i.i.i649, %do_free.i.i.i645
  tail call void @bucle_pool_free(ptr %hdr.i.i.i638)
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit657

__arc_elem_witness_tagged_union_int_float_complex_string.exit657.critedge: ; preds = %370
  call void @buchar_list_remove_variant(ptr %367, ptr nonnull %4)
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit657

__arc_elem_witness_tagged_union_int_float_complex_string.exit657: ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit657.critedge, %__arc_elem_witness_tagged_union_int_float_complex_string.exit640, %do_retain.i.i.i637, %skip_dtor.i.i.i648
  %381 = tail call ptr @buchar_string_from_literal(ptr nonnull @.str.lit.672, i64 4)
  %382 = load ptr, ptr @__bucle.src.5.items, align 8
  %.16..sroa_idx = getelementptr inbounds nuw i8, ptr %5, i64 16
  store i64 0, ptr %.16..sroa_idx, align 8
  store i64 3, ptr %5, align 8
  %.8..8..8..sroa_idx = getelementptr inbounds nuw i8, ptr %5, i64 8
  store ptr %381, ptr %.8..8..8..sroa_idx, align 8
  %383 = getelementptr inbounds nuw i8, ptr %382, i64 8
  %384 = load i64, ptr %383, align 8, !tbaa !56
  %385 = add i64 %384, 1
  %386 = getelementptr inbounds nuw i8, ptr %382, i64 16
  %387 = load i64, ptr %386, align 8, !tbaa !57
  %388 = icmp slt i64 %387, %385
  br i1 %388, label %389, label %390

389:                                              ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit657
  tail call fastcc void @list_grow(ptr noundef nonnull %382, i64 noundef %385) #46
  br label %390

390:                                              ; preds = %389, %__arc_elem_witness_tagged_union_int_float_complex_string.exit657
  %391 = load ptr, ptr %382, align 8, !tbaa !58
  %392 = getelementptr inbounds nuw i8, ptr %382, i64 24
  %393 = load i64, ptr %392, align 8, !tbaa !59
  %394 = mul i64 %393, %384
  %395 = getelementptr inbounds i8, ptr %391, i64 %394
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %395, ptr nonnull readonly align 8 %5, i64 %393, i1 false)
  %396 = getelementptr inbounds nuw i8, ptr %382, i64 32
  %397 = load ptr, ptr %396, align 8, !tbaa !53
  %.not.i.i658 = icmp eq ptr %397, null
  br i1 %.not.i.i658, label %do_release.i.i.i661, label %do.i.i659

do.i.i659:                                        ; preds = %390
  tail call void %397(i64 0, ptr %395) #45
  br label %do_release.i.i.i661

do_release.i.i.i661:                              ; preds = %390, %do.i.i659
  store i64 %385, ptr %383, align 8, !tbaa !56
  %hdr.i.i4.i662 = getelementptr i8, ptr %381, i64 -16
  %rc.i.i5.i663 = load i64, ptr %hdr.i.i4.i662, align 4
  %rc1.i.i.i664 = add i64 %rc.i.i5.i663, -1
  store i64 %rc1.i.i.i664, ptr %hdr.i.i4.i662, align 4
  %398 = icmp eq i64 %rc1.i.i.i664, 0
  br i1 %398, label %do_free.i.i.i665, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit677

do_free.i.i.i665:                                 ; preds = %do_release.i.i.i661
  %tidp.i.i.i666 = getelementptr i8, ptr %381, i64 -8
  %tid.i.i.i667 = load i32, ptr %tidp.i.i.i666, align 4
  %399 = add i32 %tid.i.i.i667, -1
  %400 = icmp ult i32 %399, 63
  br i1 %400, label %lookup_desc.i.i.i669, label %skip_dtor.i.i.i668

lookup_desc.i.i.i669:                             ; preds = %do_free.i.i.i665
  %idx.i.i.i670 = zext nneg i32 %tid.i.i.i667 to i64
  %slot.i.i.i671 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i670
  %desc.i.i.i672 = load ptr, ptr %slot.i.i.i671, align 8
  %401 = icmp eq ptr %desc.i.i.i672, null
  br i1 %401, label %skip_dtor.i.i.i668, label %read_dtor.i.i.i673

read_dtor.i.i.i673:                               ; preds = %lookup_desc.i.i.i669
  %dtorp.i.i.i674 = getelementptr inbounds nuw i8, ptr %desc.i.i.i672, i64 16
  %dtor.i.i.i675 = load ptr, ptr %dtorp.i.i.i674, align 8
  %402 = icmp eq ptr %dtor.i.i.i675, null
  br i1 %402, label %skip_dtor.i.i.i668, label %call_dtor.i.i.i676

call_dtor.i.i.i676:                               ; preds = %read_dtor.i.i.i673
  tail call void %dtor.i.i.i675(ptr nonnull %381) #45
  br label %skip_dtor.i.i.i668

skip_dtor.i.i.i668:                               ; preds = %call_dtor.i.i.i676, %read_dtor.i.i.i673, %lookup_desc.i.i.i669, %do_free.i.i.i665
  tail call void @bucle_pool_free(ptr %hdr.i.i4.i662)
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit677

__arc_elem_witness_tagged_union_int_float_complex_string.exit677: ; preds = %do_release.i.i.i661, %skip_dtor.i.i.i668
  %403 = load ptr, ptr @__bucle.src.5.items, align 8
  %404 = getelementptr inbounds nuw i8, ptr %403, i64 8
  %405 = load i64, ptr %404, align 8, !tbaa !56
  %406 = icmp sgt i64 %405, 0
  br i1 %406, label %buchar_list_addr.exit, label %407

407:                                              ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit677
  tail call fastcc void @buchar_list_oob(i64 noundef 0, i64 noundef %405)
  unreachable

buchar_list_addr.exit:                            ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit677
  %408 = load ptr, ptr %403, align 8, !tbaa !58
  %.not = icmp eq i64 %405, 1
  br i1 %.not, label %409, label %buchar_list_addr.exit678

409:                                              ; preds = %buchar_list_addr.exit
  tail call fastcc void @buchar_list_oob(i64 noundef 1, i64 noundef 1)
  unreachable

buchar_list_addr.exit678:                         ; preds = %buchar_list_addr.exit
  %410 = getelementptr inbounds nuw i8, ptr %403, i64 24
  %411 = load i64, ptr %410, align 8, !tbaa !59
  %412 = getelementptr inbounds i8, ptr %408, i64 %411
  %413 = icmp samesign ugt i64 %405, 2
  br i1 %413, label %buchar_list_addr.exit679, label %414

414:                                              ; preds = %buchar_list_addr.exit678
  tail call fastcc void @buchar_list_oob(i64 noundef 2, i64 noundef 2)
  unreachable

buchar_list_addr.exit679:                         ; preds = %buchar_list_addr.exit678
  %.not1018 = icmp eq i64 %405, 3
  br i1 %.not1018, label %415, label %buchar_list_addr.exit680

415:                                              ; preds = %buchar_list_addr.exit679
  tail call fastcc void @buchar_list_oob(i64 noundef 3, i64 noundef 3)
  unreachable

buchar_list_addr.exit680:                         ; preds = %buchar_list_addr.exit679
  %416 = shl i64 %411, 1
  %417 = getelementptr inbounds i8, ptr %408, i64 %416
  %418 = mul i64 %411, 3
  %419 = getelementptr inbounds i8, ptr %408, i64 %418
  %420 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.169, i64 noundef %405) #45
  %putchar.i681 = tail call i32 @putchar(i32 32)
  tail call void @buchar_variant_print_noeol(ptr %408)
  %putchar.i682 = tail call i32 @putchar(i32 32)
  tail call void @buchar_variant_print_noeol(ptr %412)
  %putchar.i683 = tail call i32 @putchar(i32 32)
  tail call void @buchar_variant_print_noeol(ptr %417)
  %putchar.i684 = tail call i32 @putchar(i32 32)
  tail call void @buchar_variant_print_noeol(ptr %419)
  %putchar.i685 = tail call i32 @putchar(i32 10)
  %421 = load i64, ptr @__bucle.src.13.default_value, align 16, !tbaa !49
  %422 = icmp eq i64 %421, 3
  br i1 %422, label %423, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit702

423:                                              ; preds = %buchar_list_addr.exit680
  %424 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.13.default_value, i64 8), align 8, !tbaa !51
  %425 = inttoptr i64 %424 to ptr
  %426 = icmp eq i64 %424, 0
  br i1 %426, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit702, label %do_release.i.i.i686

do_release.i.i.i686:                              ; preds = %423
  %hdr.i.i4.i687 = getelementptr i8, ptr %425, i64 -16
  %rc.i.i5.i688 = load i64, ptr %hdr.i.i4.i687, align 4
  %rc1.i.i.i689 = add i64 %rc.i.i5.i688, -1
  store i64 %rc1.i.i.i689, ptr %hdr.i.i4.i687, align 4
  %427 = icmp eq i64 %rc1.i.i.i689, 0
  br i1 %427, label %do_free.i.i.i690, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit702

do_free.i.i.i690:                                 ; preds = %do_release.i.i.i686
  %tidp.i.i.i691 = getelementptr i8, ptr %425, i64 -8
  %tid.i.i.i692 = load i32, ptr %tidp.i.i.i691, align 4
  %428 = add i32 %tid.i.i.i692, -1
  %429 = icmp ult i32 %428, 63
  br i1 %429, label %lookup_desc.i.i.i694, label %skip_dtor.i.i.i693

lookup_desc.i.i.i694:                             ; preds = %do_free.i.i.i690
  %idx.i.i.i695 = zext nneg i32 %tid.i.i.i692 to i64
  %slot.i.i.i696 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i695
  %desc.i.i.i697 = load ptr, ptr %slot.i.i.i696, align 8
  %430 = icmp eq ptr %desc.i.i.i697, null
  br i1 %430, label %skip_dtor.i.i.i693, label %read_dtor.i.i.i698

read_dtor.i.i.i698:                               ; preds = %lookup_desc.i.i.i694
  %dtorp.i.i.i699 = getelementptr inbounds nuw i8, ptr %desc.i.i.i697, i64 16
  %dtor.i.i.i700 = load ptr, ptr %dtorp.i.i.i699, align 8
  %431 = icmp eq ptr %dtor.i.i.i700, null
  br i1 %431, label %skip_dtor.i.i.i693, label %call_dtor.i.i.i701

call_dtor.i.i.i701:                               ; preds = %read_dtor.i.i.i698
  tail call void %dtor.i.i.i700(ptr nonnull %425) #45
  br label %skip_dtor.i.i.i693

skip_dtor.i.i.i693:                               ; preds = %call_dtor.i.i.i701, %read_dtor.i.i.i698, %lookup_desc.i.i.i694, %do_free.i.i.i690
  tail call void @bucle_pool_free(ptr %hdr.i.i4.i687)
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit702

__arc_elem_witness_tagged_union_int_float_complex_string.exit702: ; preds = %buchar_list_addr.exit680, %423, %do_release.i.i.i686, %skip_dtor.i.i.i693
  %432 = load i64, ptr @__bucle.src.5.value, align 16, !tbaa !49
  %433 = icmp eq i64 %432, 3
  br i1 %433, label %434, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit719

434:                                              ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit702
  %435 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.5.value, i64 8), align 8, !tbaa !51
  %436 = inttoptr i64 %435 to ptr
  %437 = icmp eq i64 %435, 0
  br i1 %437, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit719, label %do_release.i.i.i703

do_release.i.i.i703:                              ; preds = %434
  %hdr.i.i4.i704 = getelementptr i8, ptr %436, i64 -16
  %rc.i.i5.i705 = load i64, ptr %hdr.i.i4.i704, align 4
  %rc1.i.i.i706 = add i64 %rc.i.i5.i705, -1
  store i64 %rc1.i.i.i706, ptr %hdr.i.i4.i704, align 4
  %438 = icmp eq i64 %rc1.i.i.i706, 0
  br i1 %438, label %do_free.i.i.i707, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit719

do_free.i.i.i707:                                 ; preds = %do_release.i.i.i703
  %tidp.i.i.i708 = getelementptr i8, ptr %436, i64 -8
  %tid.i.i.i709 = load i32, ptr %tidp.i.i.i708, align 4
  %439 = add i32 %tid.i.i.i709, -1
  %440 = icmp ult i32 %439, 63
  br i1 %440, label %lookup_desc.i.i.i711, label %skip_dtor.i.i.i710

lookup_desc.i.i.i711:                             ; preds = %do_free.i.i.i707
  %idx.i.i.i712 = zext nneg i32 %tid.i.i.i709 to i64
  %slot.i.i.i713 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i712
  %desc.i.i.i714 = load ptr, ptr %slot.i.i.i713, align 8
  %441 = icmp eq ptr %desc.i.i.i714, null
  br i1 %441, label %skip_dtor.i.i.i710, label %read_dtor.i.i.i715

read_dtor.i.i.i715:                               ; preds = %lookup_desc.i.i.i711
  %dtorp.i.i.i716 = getelementptr inbounds nuw i8, ptr %desc.i.i.i714, i64 16
  %dtor.i.i.i717 = load ptr, ptr %dtorp.i.i.i716, align 8
  %442 = icmp eq ptr %dtor.i.i.i717, null
  br i1 %442, label %skip_dtor.i.i.i710, label %call_dtor.i.i.i718

call_dtor.i.i.i718:                               ; preds = %read_dtor.i.i.i715
  tail call void %dtor.i.i.i717(ptr nonnull %436) #45
  br label %skip_dtor.i.i.i710

skip_dtor.i.i.i710:                               ; preds = %call_dtor.i.i.i718, %read_dtor.i.i.i715, %lookup_desc.i.i.i711, %do_free.i.i.i707
  tail call void @bucle_pool_free(ptr %hdr.i.i4.i704)
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit719

__arc_elem_witness_tagged_union_int_float_complex_string.exit719: ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit702, %434, %do_release.i.i.i703, %skip_dtor.i.i.i710
  %443 = load i64, ptr @__bucle.src.9.int_value, align 16, !tbaa !49
  %444 = icmp eq i64 %443, 3
  br i1 %444, label %445, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit736

445:                                              ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit719
  %446 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.9.int_value, i64 8), align 8, !tbaa !51
  %447 = inttoptr i64 %446 to ptr
  %448 = icmp eq i64 %446, 0
  br i1 %448, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit736, label %do_release.i.i.i720

do_release.i.i.i720:                              ; preds = %445
  %hdr.i.i4.i721 = getelementptr i8, ptr %447, i64 -16
  %rc.i.i5.i722 = load i64, ptr %hdr.i.i4.i721, align 4
  %rc1.i.i.i723 = add i64 %rc.i.i5.i722, -1
  store i64 %rc1.i.i.i723, ptr %hdr.i.i4.i721, align 4
  %449 = icmp eq i64 %rc1.i.i.i723, 0
  br i1 %449, label %do_free.i.i.i724, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit736

do_free.i.i.i724:                                 ; preds = %do_release.i.i.i720
  %tidp.i.i.i725 = getelementptr i8, ptr %447, i64 -8
  %tid.i.i.i726 = load i32, ptr %tidp.i.i.i725, align 4
  %450 = add i32 %tid.i.i.i726, -1
  %451 = icmp ult i32 %450, 63
  br i1 %451, label %lookup_desc.i.i.i728, label %skip_dtor.i.i.i727

lookup_desc.i.i.i728:                             ; preds = %do_free.i.i.i724
  %idx.i.i.i729 = zext nneg i32 %tid.i.i.i726 to i64
  %slot.i.i.i730 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i729
  %desc.i.i.i731 = load ptr, ptr %slot.i.i.i730, align 8
  %452 = icmp eq ptr %desc.i.i.i731, null
  br i1 %452, label %skip_dtor.i.i.i727, label %read_dtor.i.i.i732

read_dtor.i.i.i732:                               ; preds = %lookup_desc.i.i.i728
  %dtorp.i.i.i733 = getelementptr inbounds nuw i8, ptr %desc.i.i.i731, i64 16
  %dtor.i.i.i734 = load ptr, ptr %dtorp.i.i.i733, align 8
  %453 = icmp eq ptr %dtor.i.i.i734, null
  br i1 %453, label %skip_dtor.i.i.i727, label %call_dtor.i.i.i735

call_dtor.i.i.i735:                               ; preds = %read_dtor.i.i.i732
  tail call void %dtor.i.i.i734(ptr nonnull %447) #45
  br label %skip_dtor.i.i.i727

skip_dtor.i.i.i727:                               ; preds = %call_dtor.i.i.i735, %read_dtor.i.i.i732, %lookup_desc.i.i.i728, %do_free.i.i.i724
  tail call void @bucle_pool_free(ptr %hdr.i.i4.i721)
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit736

__arc_elem_witness_tagged_union_int_float_complex_string.exit736: ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit719, %445, %do_release.i.i.i720, %skip_dtor.i.i.i727
  %454 = load i64, ptr @__bucle.src.11.float_value, align 16, !tbaa !49
  %455 = icmp eq i64 %454, 3
  br i1 %455, label %456, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit753

456:                                              ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit736
  %457 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.11.float_value, i64 8), align 8, !tbaa !51
  %458 = inttoptr i64 %457 to ptr
  %459 = icmp eq i64 %457, 0
  br i1 %459, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit753, label %do_release.i.i.i737

do_release.i.i.i737:                              ; preds = %456
  %hdr.i.i4.i738 = getelementptr i8, ptr %458, i64 -16
  %rc.i.i5.i739 = load i64, ptr %hdr.i.i4.i738, align 4
  %rc1.i.i.i740 = add i64 %rc.i.i5.i739, -1
  store i64 %rc1.i.i.i740, ptr %hdr.i.i4.i738, align 4
  %460 = icmp eq i64 %rc1.i.i.i740, 0
  br i1 %460, label %do_free.i.i.i741, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit753

do_free.i.i.i741:                                 ; preds = %do_release.i.i.i737
  %tidp.i.i.i742 = getelementptr i8, ptr %458, i64 -8
  %tid.i.i.i743 = load i32, ptr %tidp.i.i.i742, align 4
  %461 = add i32 %tid.i.i.i743, -1
  %462 = icmp ult i32 %461, 63
  br i1 %462, label %lookup_desc.i.i.i745, label %skip_dtor.i.i.i744

lookup_desc.i.i.i745:                             ; preds = %do_free.i.i.i741
  %idx.i.i.i746 = zext nneg i32 %tid.i.i.i743 to i64
  %slot.i.i.i747 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i746
  %desc.i.i.i748 = load ptr, ptr %slot.i.i.i747, align 8
  %463 = icmp eq ptr %desc.i.i.i748, null
  br i1 %463, label %skip_dtor.i.i.i744, label %read_dtor.i.i.i749

read_dtor.i.i.i749:                               ; preds = %lookup_desc.i.i.i745
  %dtorp.i.i.i750 = getelementptr inbounds nuw i8, ptr %desc.i.i.i748, i64 16
  %dtor.i.i.i751 = load ptr, ptr %dtorp.i.i.i750, align 8
  %464 = icmp eq ptr %dtor.i.i.i751, null
  br i1 %464, label %skip_dtor.i.i.i744, label %call_dtor.i.i.i752

call_dtor.i.i.i752:                               ; preds = %read_dtor.i.i.i749
  tail call void %dtor.i.i.i751(ptr nonnull %458) #45
  br label %skip_dtor.i.i.i744

skip_dtor.i.i.i744:                               ; preds = %call_dtor.i.i.i752, %read_dtor.i.i.i749, %lookup_desc.i.i.i745, %do_free.i.i.i741
  tail call void @bucle_pool_free(ptr %hdr.i.i4.i738)
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit753

__arc_elem_witness_tagged_union_int_float_complex_string.exit753: ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit736, %456, %do_release.i.i.i737, %skip_dtor.i.i.i744
  %465 = load i64, ptr @__bucle.src.13.complex_value, align 16, !tbaa !49
  %466 = icmp eq i64 %465, 3
  br i1 %466, label %467, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit770

467:                                              ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit753
  %468 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.13.complex_value, i64 8), align 8, !tbaa !51
  %469 = inttoptr i64 %468 to ptr
  %470 = icmp eq i64 %468, 0
  br i1 %470, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit770, label %do_release.i.i.i754

do_release.i.i.i754:                              ; preds = %467
  %hdr.i.i4.i755 = getelementptr i8, ptr %469, i64 -16
  %rc.i.i5.i756 = load i64, ptr %hdr.i.i4.i755, align 4
  %rc1.i.i.i757 = add i64 %rc.i.i5.i756, -1
  store i64 %rc1.i.i.i757, ptr %hdr.i.i4.i755, align 4
  %471 = icmp eq i64 %rc1.i.i.i757, 0
  br i1 %471, label %do_free.i.i.i758, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit770

do_free.i.i.i758:                                 ; preds = %do_release.i.i.i754
  %tidp.i.i.i759 = getelementptr i8, ptr %469, i64 -8
  %tid.i.i.i760 = load i32, ptr %tidp.i.i.i759, align 4
  %472 = add i32 %tid.i.i.i760, -1
  %473 = icmp ult i32 %472, 63
  br i1 %473, label %lookup_desc.i.i.i762, label %skip_dtor.i.i.i761

lookup_desc.i.i.i762:                             ; preds = %do_free.i.i.i758
  %idx.i.i.i763 = zext nneg i32 %tid.i.i.i760 to i64
  %slot.i.i.i764 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i763
  %desc.i.i.i765 = load ptr, ptr %slot.i.i.i764, align 8
  %474 = icmp eq ptr %desc.i.i.i765, null
  br i1 %474, label %skip_dtor.i.i.i761, label %read_dtor.i.i.i766

read_dtor.i.i.i766:                               ; preds = %lookup_desc.i.i.i762
  %dtorp.i.i.i767 = getelementptr inbounds nuw i8, ptr %desc.i.i.i765, i64 16
  %dtor.i.i.i768 = load ptr, ptr %dtorp.i.i.i767, align 8
  %475 = icmp eq ptr %dtor.i.i.i768, null
  br i1 %475, label %skip_dtor.i.i.i761, label %call_dtor.i.i.i769

call_dtor.i.i.i769:                               ; preds = %read_dtor.i.i.i766
  tail call void %dtor.i.i.i768(ptr nonnull %469) #45
  br label %skip_dtor.i.i.i761

skip_dtor.i.i.i761:                               ; preds = %call_dtor.i.i.i769, %read_dtor.i.i.i766, %lookup_desc.i.i.i762, %do_free.i.i.i758
  tail call void @bucle_pool_free(ptr %hdr.i.i4.i755)
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit770

__arc_elem_witness_tagged_union_int_float_complex_string.exit770: ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit753, %467, %do_release.i.i.i754, %skip_dtor.i.i.i761
  %476 = load i64, ptr @__bucle.src.12.string_value, align 16, !tbaa !49
  %477 = icmp eq i64 %476, 3
  br i1 %477, label %478, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit787

478:                                              ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit770
  %479 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.12.string_value, i64 8), align 8, !tbaa !51
  %480 = inttoptr i64 %479 to ptr
  %481 = icmp eq i64 %479, 0
  br i1 %481, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit787, label %do_release.i.i.i771

do_release.i.i.i771:                              ; preds = %478
  %hdr.i.i4.i772 = getelementptr i8, ptr %480, i64 -16
  %rc.i.i5.i773 = load i64, ptr %hdr.i.i4.i772, align 4
  %rc1.i.i.i774 = add i64 %rc.i.i5.i773, -1
  store i64 %rc1.i.i.i774, ptr %hdr.i.i4.i772, align 4
  %482 = icmp eq i64 %rc1.i.i.i774, 0
  br i1 %482, label %do_free.i.i.i775, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit787

do_free.i.i.i775:                                 ; preds = %do_release.i.i.i771
  %tidp.i.i.i776 = getelementptr i8, ptr %480, i64 -8
  %tid.i.i.i777 = load i32, ptr %tidp.i.i.i776, align 4
  %483 = add i32 %tid.i.i.i777, -1
  %484 = icmp ult i32 %483, 63
  br i1 %484, label %lookup_desc.i.i.i779, label %skip_dtor.i.i.i778

lookup_desc.i.i.i779:                             ; preds = %do_free.i.i.i775
  %idx.i.i.i780 = zext nneg i32 %tid.i.i.i777 to i64
  %slot.i.i.i781 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i780
  %desc.i.i.i782 = load ptr, ptr %slot.i.i.i781, align 8
  %485 = icmp eq ptr %desc.i.i.i782, null
  br i1 %485, label %skip_dtor.i.i.i778, label %read_dtor.i.i.i783

read_dtor.i.i.i783:                               ; preds = %lookup_desc.i.i.i779
  %dtorp.i.i.i784 = getelementptr inbounds nuw i8, ptr %desc.i.i.i782, i64 16
  %dtor.i.i.i785 = load ptr, ptr %dtorp.i.i.i784, align 8
  %486 = icmp eq ptr %dtor.i.i.i785, null
  br i1 %486, label %skip_dtor.i.i.i778, label %call_dtor.i.i.i786

call_dtor.i.i.i786:                               ; preds = %read_dtor.i.i.i783
  tail call void %dtor.i.i.i785(ptr nonnull %480) #45
  br label %skip_dtor.i.i.i778

skip_dtor.i.i.i778:                               ; preds = %call_dtor.i.i.i786, %read_dtor.i.i.i783, %lookup_desc.i.i.i779, %do_free.i.i.i775
  tail call void @bucle_pool_free(ptr %hdr.i.i4.i772)
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit787

__arc_elem_witness_tagged_union_int_float_complex_string.exit787: ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit770, %478, %do_release.i.i.i771, %skip_dtor.i.i.i778
  %487 = load i64, ptr @__bucle.src.4.copy, align 16, !tbaa !49
  %488 = icmp eq i64 %487, 3
  br i1 %488, label %489, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit804

489:                                              ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit787
  %490 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.4.copy, i64 8), align 8, !tbaa !51
  %491 = inttoptr i64 %490 to ptr
  %492 = icmp eq i64 %490, 0
  br i1 %492, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit804, label %do_release.i.i.i788

do_release.i.i.i788:                              ; preds = %489
  %hdr.i.i4.i789 = getelementptr i8, ptr %491, i64 -16
  %rc.i.i5.i790 = load i64, ptr %hdr.i.i4.i789, align 4
  %rc1.i.i.i791 = add i64 %rc.i.i5.i790, -1
  store i64 %rc1.i.i.i791, ptr %hdr.i.i4.i789, align 4
  %493 = icmp eq i64 %rc1.i.i.i791, 0
  br i1 %493, label %do_free.i.i.i792, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit804

do_free.i.i.i792:                                 ; preds = %do_release.i.i.i788
  %tidp.i.i.i793 = getelementptr i8, ptr %491, i64 -8
  %tid.i.i.i794 = load i32, ptr %tidp.i.i.i793, align 4
  %494 = add i32 %tid.i.i.i794, -1
  %495 = icmp ult i32 %494, 63
  br i1 %495, label %lookup_desc.i.i.i796, label %skip_dtor.i.i.i795

lookup_desc.i.i.i796:                             ; preds = %do_free.i.i.i792
  %idx.i.i.i797 = zext nneg i32 %tid.i.i.i794 to i64
  %slot.i.i.i798 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i797
  %desc.i.i.i799 = load ptr, ptr %slot.i.i.i798, align 8
  %496 = icmp eq ptr %desc.i.i.i799, null
  br i1 %496, label %skip_dtor.i.i.i795, label %read_dtor.i.i.i800

read_dtor.i.i.i800:                               ; preds = %lookup_desc.i.i.i796
  %dtorp.i.i.i801 = getelementptr inbounds nuw i8, ptr %desc.i.i.i799, i64 16
  %dtor.i.i.i802 = load ptr, ptr %dtorp.i.i.i801, align 8
  %497 = icmp eq ptr %dtor.i.i.i802, null
  br i1 %497, label %skip_dtor.i.i.i795, label %call_dtor.i.i.i803

call_dtor.i.i.i803:                               ; preds = %read_dtor.i.i.i800
  tail call void %dtor.i.i.i802(ptr nonnull %491) #45
  br label %skip_dtor.i.i.i795

skip_dtor.i.i.i795:                               ; preds = %call_dtor.i.i.i803, %read_dtor.i.i.i800, %lookup_desc.i.i.i796, %do_free.i.i.i792
  tail call void @bucle_pool_free(ptr %hdr.i.i4.i789)
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit804

__arc_elem_witness_tagged_union_int_float_complex_string.exit804: ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit787, %489, %do_release.i.i.i788, %skip_dtor.i.i.i795
  %498 = load i64, ptr @__bucle.src.11.transitions, align 16, !tbaa !49
  %499 = icmp eq i64 %498, 3
  br i1 %499, label %500, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit821

500:                                              ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit804
  %501 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.11.transitions, i64 8), align 8, !tbaa !51
  %502 = inttoptr i64 %501 to ptr
  %503 = icmp eq i64 %501, 0
  br i1 %503, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit821, label %do_release.i.i.i805

do_release.i.i.i805:                              ; preds = %500
  %hdr.i.i4.i806 = getelementptr i8, ptr %502, i64 -16
  %rc.i.i5.i807 = load i64, ptr %hdr.i.i4.i806, align 4
  %rc1.i.i.i808 = add i64 %rc.i.i5.i807, -1
  store i64 %rc1.i.i.i808, ptr %hdr.i.i4.i806, align 4
  %504 = icmp eq i64 %rc1.i.i.i808, 0
  br i1 %504, label %do_free.i.i.i809, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit821

do_free.i.i.i809:                                 ; preds = %do_release.i.i.i805
  %tidp.i.i.i810 = getelementptr i8, ptr %502, i64 -8
  %tid.i.i.i811 = load i32, ptr %tidp.i.i.i810, align 4
  %505 = add i32 %tid.i.i.i811, -1
  %506 = icmp ult i32 %505, 63
  br i1 %506, label %lookup_desc.i.i.i813, label %skip_dtor.i.i.i812

lookup_desc.i.i.i813:                             ; preds = %do_free.i.i.i809
  %idx.i.i.i814 = zext nneg i32 %tid.i.i.i811 to i64
  %slot.i.i.i815 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i814
  %desc.i.i.i816 = load ptr, ptr %slot.i.i.i815, align 8
  %507 = icmp eq ptr %desc.i.i.i816, null
  br i1 %507, label %skip_dtor.i.i.i812, label %read_dtor.i.i.i817

read_dtor.i.i.i817:                               ; preds = %lookup_desc.i.i.i813
  %dtorp.i.i.i818 = getelementptr inbounds nuw i8, ptr %desc.i.i.i816, i64 16
  %dtor.i.i.i819 = load ptr, ptr %dtorp.i.i.i818, align 8
  %508 = icmp eq ptr %dtor.i.i.i819, null
  br i1 %508, label %skip_dtor.i.i.i812, label %call_dtor.i.i.i820

call_dtor.i.i.i820:                               ; preds = %read_dtor.i.i.i817
  tail call void %dtor.i.i.i819(ptr nonnull %502) #45
  br label %skip_dtor.i.i.i812

skip_dtor.i.i.i812:                               ; preds = %call_dtor.i.i.i820, %read_dtor.i.i.i817, %lookup_desc.i.i.i813, %do_free.i.i.i809
  tail call void @bucle_pool_free(ptr %hdr.i.i4.i806)
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit821

__arc_elem_witness_tagged_union_int_float_complex_string.exit821: ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit804, %500, %do_release.i.i.i805, %skip_dtor.i.i.i812
  %509 = load i64, ptr @__bucle.src.8.returned, align 16, !tbaa !49
  %510 = icmp eq i64 %509, 3
  br i1 %510, label %511, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit838

511:                                              ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit821
  %512 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.8.returned, i64 8), align 8, !tbaa !51
  %513 = inttoptr i64 %512 to ptr
  %514 = icmp eq i64 %512, 0
  br i1 %514, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit838, label %do_release.i.i.i822

do_release.i.i.i822:                              ; preds = %511
  %hdr.i.i4.i823 = getelementptr i8, ptr %513, i64 -16
  %rc.i.i5.i824 = load i64, ptr %hdr.i.i4.i823, align 4
  %rc1.i.i.i825 = add i64 %rc.i.i5.i824, -1
  store i64 %rc1.i.i.i825, ptr %hdr.i.i4.i823, align 4
  %515 = icmp eq i64 %rc1.i.i.i825, 0
  br i1 %515, label %do_free.i.i.i826, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit838

do_free.i.i.i826:                                 ; preds = %do_release.i.i.i822
  %tidp.i.i.i827 = getelementptr i8, ptr %513, i64 -8
  %tid.i.i.i828 = load i32, ptr %tidp.i.i.i827, align 4
  %516 = add i32 %tid.i.i.i828, -1
  %517 = icmp ult i32 %516, 63
  br i1 %517, label %lookup_desc.i.i.i830, label %skip_dtor.i.i.i829

lookup_desc.i.i.i830:                             ; preds = %do_free.i.i.i826
  %idx.i.i.i831 = zext nneg i32 %tid.i.i.i828 to i64
  %slot.i.i.i832 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i831
  %desc.i.i.i833 = load ptr, ptr %slot.i.i.i832, align 8
  %518 = icmp eq ptr %desc.i.i.i833, null
  br i1 %518, label %skip_dtor.i.i.i829, label %read_dtor.i.i.i834

read_dtor.i.i.i834:                               ; preds = %lookup_desc.i.i.i830
  %dtorp.i.i.i835 = getelementptr inbounds nuw i8, ptr %desc.i.i.i833, i64 16
  %dtor.i.i.i836 = load ptr, ptr %dtorp.i.i.i835, align 8
  %519 = icmp eq ptr %dtor.i.i.i836, null
  br i1 %519, label %skip_dtor.i.i.i829, label %call_dtor.i.i.i837

call_dtor.i.i.i837:                               ; preds = %read_dtor.i.i.i834
  tail call void %dtor.i.i.i836(ptr nonnull %513) #45
  br label %skip_dtor.i.i.i829

skip_dtor.i.i.i829:                               ; preds = %call_dtor.i.i.i837, %read_dtor.i.i.i834, %lookup_desc.i.i.i830, %do_free.i.i.i826
  tail call void @bucle_pool_free(ptr %hdr.i.i4.i823)
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit838

__arc_elem_witness_tagged_union_int_float_complex_string.exit838: ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit821, %511, %do_release.i.i.i822, %skip_dtor.i.i.i829
  %520 = load i64, ptr @__bucle.src.12.record_value, align 16, !tbaa !49
  %521 = icmp eq i64 %520, 3
  br i1 %521, label %522, label %__arc_elem_witness_holder.exit

522:                                              ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit838
  %523 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.12.record_value, i64 8), align 8, !tbaa !51
  %524 = inttoptr i64 %523 to ptr
  %525 = icmp eq i64 %523, 0
  br i1 %525, label %__arc_elem_witness_holder.exit, label %do_release.i.i.i839

do_release.i.i.i839:                              ; preds = %522
  %hdr.i.i.i840 = getelementptr i8, ptr %524, i64 -16
  %rc.i.i.i841 = load i64, ptr %hdr.i.i.i840, align 4
  %rc1.i.i.i842 = add i64 %rc.i.i.i841, -1
  store i64 %rc1.i.i.i842, ptr %hdr.i.i.i840, align 4
  %526 = icmp eq i64 %rc1.i.i.i842, 0
  br i1 %526, label %do_free.i.i.i843, label %__arc_elem_witness_holder.exit

do_free.i.i.i843:                                 ; preds = %do_release.i.i.i839
  %tidp.i.i.i844 = getelementptr i8, ptr %524, i64 -8
  %tid.i.i.i845 = load i32, ptr %tidp.i.i.i844, align 4
  %527 = add i32 %tid.i.i.i845, -1
  %528 = icmp ult i32 %527, 63
  br i1 %528, label %lookup_desc.i.i.i847, label %skip_dtor.i.i.i846

lookup_desc.i.i.i847:                             ; preds = %do_free.i.i.i843
  %idx.i.i.i848 = zext nneg i32 %tid.i.i.i845 to i64
  %slot.i.i.i849 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i848
  %desc.i.i.i850 = load ptr, ptr %slot.i.i.i849, align 8
  %529 = icmp eq ptr %desc.i.i.i850, null
  br i1 %529, label %skip_dtor.i.i.i846, label %read_dtor.i.i.i851

read_dtor.i.i.i851:                               ; preds = %lookup_desc.i.i.i847
  %dtorp.i.i.i852 = getelementptr inbounds nuw i8, ptr %desc.i.i.i850, i64 16
  %dtor.i.i.i853 = load ptr, ptr %dtorp.i.i.i852, align 8
  %530 = icmp eq ptr %dtor.i.i.i853, null
  br i1 %530, label %skip_dtor.i.i.i846, label %call_dtor.i.i.i854

call_dtor.i.i.i854:                               ; preds = %read_dtor.i.i.i851
  tail call void %dtor.i.i.i853(ptr nonnull %524) #45
  br label %skip_dtor.i.i.i846

skip_dtor.i.i.i846:                               ; preds = %call_dtor.i.i.i854, %read_dtor.i.i.i851, %lookup_desc.i.i.i847, %do_free.i.i.i843
  tail call void @bucle_pool_free(ptr %hdr.i.i.i840)
  br label %__arc_elem_witness_holder.exit

__arc_elem_witness_holder.exit:                   ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit838, %522, %do_release.i.i.i839, %skip_dtor.i.i.i846
  %531 = load i64, ptr @__bucle.src.11.tuple_value, align 16, !tbaa !49
  %532 = icmp eq i64 %531, 3
  br i1 %532, label %533, label %__arc_elem_witness_tuple_tagged_union_int_float_complex_string_int.exit

533:                                              ; preds = %__arc_elem_witness_holder.exit
  %534 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.11.tuple_value, i64 8), align 8, !tbaa !51
  %535 = inttoptr i64 %534 to ptr
  %536 = icmp eq i64 %534, 0
  br i1 %536, label %__arc_elem_witness_tuple_tagged_union_int_float_complex_string_int.exit, label %do_release.i.i.i855

do_release.i.i.i855:                              ; preds = %533
  %hdr.i.i.i856 = getelementptr i8, ptr %535, i64 -16
  %rc.i.i.i857 = load i64, ptr %hdr.i.i.i856, align 4
  %rc1.i.i.i858 = add i64 %rc.i.i.i857, -1
  store i64 %rc1.i.i.i858, ptr %hdr.i.i.i856, align 4
  %537 = icmp eq i64 %rc1.i.i.i858, 0
  br i1 %537, label %do_free.i.i.i859, label %__arc_elem_witness_tuple_tagged_union_int_float_complex_string_int.exit

do_free.i.i.i859:                                 ; preds = %do_release.i.i.i855
  %tidp.i.i.i860 = getelementptr i8, ptr %535, i64 -8
  %tid.i.i.i861 = load i32, ptr %tidp.i.i.i860, align 4
  %538 = add i32 %tid.i.i.i861, -1
  %539 = icmp ult i32 %538, 63
  br i1 %539, label %lookup_desc.i.i.i863, label %skip_dtor.i.i.i862

lookup_desc.i.i.i863:                             ; preds = %do_free.i.i.i859
  %idx.i.i.i864 = zext nneg i32 %tid.i.i.i861 to i64
  %slot.i.i.i865 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i864
  %desc.i.i.i866 = load ptr, ptr %slot.i.i.i865, align 8
  %540 = icmp eq ptr %desc.i.i.i866, null
  br i1 %540, label %skip_dtor.i.i.i862, label %read_dtor.i.i.i867

read_dtor.i.i.i867:                               ; preds = %lookup_desc.i.i.i863
  %dtorp.i.i.i868 = getelementptr inbounds nuw i8, ptr %desc.i.i.i866, i64 16
  %dtor.i.i.i869 = load ptr, ptr %dtorp.i.i.i868, align 8
  %541 = icmp eq ptr %dtor.i.i.i869, null
  br i1 %541, label %skip_dtor.i.i.i862, label %call_dtor.i.i.i870

call_dtor.i.i.i870:                               ; preds = %read_dtor.i.i.i867
  tail call void %dtor.i.i.i869(ptr nonnull %535) #45
  br label %skip_dtor.i.i.i862

skip_dtor.i.i.i862:                               ; preds = %call_dtor.i.i.i870, %read_dtor.i.i.i867, %lookup_desc.i.i.i863, %do_free.i.i.i859
  tail call void @bucle_pool_free(ptr %hdr.i.i.i856)
  br label %__arc_elem_witness_tuple_tagged_union_int_float_complex_string_int.exit

__arc_elem_witness_tuple_tagged_union_int_float_complex_string_int.exit: ; preds = %__arc_elem_witness_holder.exit, %533, %do_release.i.i.i855, %skip_dtor.i.i.i862
  %542 = load i64, ptr @__bucle.src.13.tuple_payload, align 16, !tbaa !49
  %543 = icmp eq i64 %542, 3
  br i1 %543, label %544, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit887

544:                                              ; preds = %__arc_elem_witness_tuple_tagged_union_int_float_complex_string_int.exit
  %545 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.13.tuple_payload, i64 8), align 8, !tbaa !51
  %546 = inttoptr i64 %545 to ptr
  %547 = icmp eq i64 %545, 0
  br i1 %547, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit887, label %do_release.i.i.i871

do_release.i.i.i871:                              ; preds = %544
  %hdr.i.i4.i872 = getelementptr i8, ptr %546, i64 -16
  %rc.i.i5.i873 = load i64, ptr %hdr.i.i4.i872, align 4
  %rc1.i.i.i874 = add i64 %rc.i.i5.i873, -1
  store i64 %rc1.i.i.i874, ptr %hdr.i.i4.i872, align 4
  %548 = icmp eq i64 %rc1.i.i.i874, 0
  br i1 %548, label %do_free.i.i.i875, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit887

do_free.i.i.i875:                                 ; preds = %do_release.i.i.i871
  %tidp.i.i.i876 = getelementptr i8, ptr %546, i64 -8
  %tid.i.i.i877 = load i32, ptr %tidp.i.i.i876, align 4
  %549 = add i32 %tid.i.i.i877, -1
  %550 = icmp ult i32 %549, 63
  br i1 %550, label %lookup_desc.i.i.i879, label %skip_dtor.i.i.i878

lookup_desc.i.i.i879:                             ; preds = %do_free.i.i.i875
  %idx.i.i.i880 = zext nneg i32 %tid.i.i.i877 to i64
  %slot.i.i.i881 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i880
  %desc.i.i.i882 = load ptr, ptr %slot.i.i.i881, align 8
  %551 = icmp eq ptr %desc.i.i.i882, null
  br i1 %551, label %skip_dtor.i.i.i878, label %read_dtor.i.i.i883

read_dtor.i.i.i883:                               ; preds = %lookup_desc.i.i.i879
  %dtorp.i.i.i884 = getelementptr inbounds nuw i8, ptr %desc.i.i.i882, i64 16
  %dtor.i.i.i885 = load ptr, ptr %dtorp.i.i.i884, align 8
  %552 = icmp eq ptr %dtor.i.i.i885, null
  br i1 %552, label %skip_dtor.i.i.i878, label %call_dtor.i.i.i886

call_dtor.i.i.i886:                               ; preds = %read_dtor.i.i.i883
  tail call void %dtor.i.i.i885(ptr nonnull %546) #45
  br label %skip_dtor.i.i.i878

skip_dtor.i.i.i878:                               ; preds = %call_dtor.i.i.i886, %read_dtor.i.i.i883, %lookup_desc.i.i.i879, %do_free.i.i.i875
  tail call void @bucle_pool_free(ptr %hdr.i.i4.i872)
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit887

__arc_elem_witness_tagged_union_int_float_complex_string.exit887: ; preds = %__arc_elem_witness_tuple_tagged_union_int_float_complex_string_int.exit, %544, %do_release.i.i.i871, %skip_dtor.i.i.i878
  %553 = load i64, ptr @__bucle.src.6.values, align 16, !tbaa !49
  %554 = icmp eq i64 %553, 3
  br i1 %554, label %555, label %buchar_variant_destroy.exit.i

555:                                              ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit887
  %556 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.6.values, i64 8), align 8, !tbaa !51
  %557 = inttoptr i64 %556 to ptr
  %558 = icmp eq i64 %556, 0
  br i1 %558, label %buchar_variant_destroy.exit.i, label %do_release.i.i.i888

do_release.i.i.i888:                              ; preds = %555
  %hdr.i.i.i889 = getelementptr i8, ptr %557, i64 -16
  %rc.i.i.i890 = load i64, ptr %hdr.i.i.i889, align 4
  %rc1.i.i.i891 = add i64 %rc.i.i.i890, -1
  store i64 %rc1.i.i.i891, ptr %hdr.i.i.i889, align 4
  %559 = icmp eq i64 %rc1.i.i.i891, 0
  br i1 %559, label %do_free.i.i.i892, label %buchar_variant_destroy.exit.i

do_free.i.i.i892:                                 ; preds = %do_release.i.i.i888
  %tidp.i.i.i893 = getelementptr i8, ptr %557, i64 -8
  %tid.i.i.i894 = load i32, ptr %tidp.i.i.i893, align 4
  %560 = add i32 %tid.i.i.i894, -1
  %561 = icmp ult i32 %560, 63
  br i1 %561, label %lookup_desc.i.i.i896, label %skip_dtor.i.i.i895

lookup_desc.i.i.i896:                             ; preds = %do_free.i.i.i892
  %idx.i.i.i897 = zext nneg i32 %tid.i.i.i894 to i64
  %slot.i.i.i898 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i897
  %desc.i.i.i899 = load ptr, ptr %slot.i.i.i898, align 8
  %562 = icmp eq ptr %desc.i.i.i899, null
  br i1 %562, label %skip_dtor.i.i.i895, label %read_dtor.i.i.i900

read_dtor.i.i.i900:                               ; preds = %lookup_desc.i.i.i896
  %dtorp.i.i.i901 = getelementptr inbounds nuw i8, ptr %desc.i.i.i899, i64 16
  %dtor.i.i.i902 = load ptr, ptr %dtorp.i.i.i901, align 8
  %563 = icmp eq ptr %dtor.i.i.i902, null
  br i1 %563, label %skip_dtor.i.i.i895, label %call_dtor.i.i.i903

call_dtor.i.i.i903:                               ; preds = %read_dtor.i.i.i900
  tail call void %dtor.i.i.i902(ptr nonnull %557) #45
  br label %skip_dtor.i.i.i895

skip_dtor.i.i.i895:                               ; preds = %call_dtor.i.i.i903, %read_dtor.i.i.i900, %lookup_desc.i.i.i896, %do_free.i.i.i892
  tail call void @bucle_pool_free(ptr %hdr.i.i.i889)
  br label %buchar_variant_destroy.exit.i

buchar_variant_destroy.exit.i:                    ; preds = %skip_dtor.i.i.i895, %do_release.i.i.i888, %555, %__arc_elem_witness_tagged_union_int_float_complex_string.exit887
  %564 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.6.values, i64 24), align 8, !tbaa !49
  %565 = icmp eq i64 %564, 3
  br i1 %565, label %566, label %buchar_variant_destroy.exit17.i

566:                                              ; preds = %buchar_variant_destroy.exit.i
  %567 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.6.values, i64 32), align 16, !tbaa !51
  %568 = inttoptr i64 %567 to ptr
  %569 = icmp eq i64 %567, 0
  br i1 %569, label %buchar_variant_destroy.exit17.i, label %do_release.i.i1.i

do_release.i.i1.i:                                ; preds = %566
  %hdr.i.i2.i = getelementptr i8, ptr %568, i64 -16
  %rc.i.i3.i = load i64, ptr %hdr.i.i2.i, align 4
  %rc1.i.i4.i = add i64 %rc.i.i3.i, -1
  store i64 %rc1.i.i4.i, ptr %hdr.i.i2.i, align 4
  %570 = icmp eq i64 %rc1.i.i4.i, 0
  br i1 %570, label %do_free.i.i5.i, label %buchar_variant_destroy.exit17.i

do_free.i.i5.i:                                   ; preds = %do_release.i.i1.i
  %tidp.i.i6.i = getelementptr i8, ptr %568, i64 -8
  %tid.i.i7.i = load i32, ptr %tidp.i.i6.i, align 4
  %571 = add i32 %tid.i.i7.i, -1
  %572 = icmp ult i32 %571, 63
  br i1 %572, label %lookup_desc.i.i9.i, label %skip_dtor.i.i8.i

lookup_desc.i.i9.i:                               ; preds = %do_free.i.i5.i
  %idx.i.i10.i = zext nneg i32 %tid.i.i7.i to i64
  %slot.i.i11.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i10.i
  %desc.i.i12.i = load ptr, ptr %slot.i.i11.i, align 8
  %573 = icmp eq ptr %desc.i.i12.i, null
  br i1 %573, label %skip_dtor.i.i8.i, label %read_dtor.i.i13.i

read_dtor.i.i13.i:                                ; preds = %lookup_desc.i.i9.i
  %dtorp.i.i14.i = getelementptr inbounds nuw i8, ptr %desc.i.i12.i, i64 16
  %dtor.i.i15.i = load ptr, ptr %dtorp.i.i14.i, align 8
  %574 = icmp eq ptr %dtor.i.i15.i, null
  br i1 %574, label %skip_dtor.i.i8.i, label %call_dtor.i.i16.i

call_dtor.i.i16.i:                                ; preds = %read_dtor.i.i13.i
  tail call void %dtor.i.i15.i(ptr nonnull %568) #45
  br label %skip_dtor.i.i8.i

skip_dtor.i.i8.i:                                 ; preds = %call_dtor.i.i16.i, %read_dtor.i.i13.i, %lookup_desc.i.i9.i, %do_free.i.i5.i
  tail call void @bucle_pool_free(ptr %hdr.i.i2.i)
  br label %buchar_variant_destroy.exit17.i

buchar_variant_destroy.exit17.i:                  ; preds = %skip_dtor.i.i8.i, %do_release.i.i1.i, %566, %buchar_variant_destroy.exit.i
  %575 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.6.values, i64 48), align 16, !tbaa !49
  %576 = icmp eq i64 %575, 3
  br i1 %576, label %577, label %buchar_variant_destroy.exit34.i

577:                                              ; preds = %buchar_variant_destroy.exit17.i
  %578 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.6.values, i64 56), align 8, !tbaa !51
  %579 = inttoptr i64 %578 to ptr
  %580 = icmp eq i64 %578, 0
  br i1 %580, label %buchar_variant_destroy.exit34.i, label %do_release.i.i18.i

do_release.i.i18.i:                               ; preds = %577
  %hdr.i.i19.i = getelementptr i8, ptr %579, i64 -16
  %rc.i.i20.i = load i64, ptr %hdr.i.i19.i, align 4
  %rc1.i.i21.i = add i64 %rc.i.i20.i, -1
  store i64 %rc1.i.i21.i, ptr %hdr.i.i19.i, align 4
  %581 = icmp eq i64 %rc1.i.i21.i, 0
  br i1 %581, label %do_free.i.i22.i, label %buchar_variant_destroy.exit34.i

do_free.i.i22.i:                                  ; preds = %do_release.i.i18.i
  %tidp.i.i23.i = getelementptr i8, ptr %579, i64 -8
  %tid.i.i24.i = load i32, ptr %tidp.i.i23.i, align 4
  %582 = add i32 %tid.i.i24.i, -1
  %583 = icmp ult i32 %582, 63
  br i1 %583, label %lookup_desc.i.i26.i, label %skip_dtor.i.i25.i

lookup_desc.i.i26.i:                              ; preds = %do_free.i.i22.i
  %idx.i.i27.i = zext nneg i32 %tid.i.i24.i to i64
  %slot.i.i28.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i27.i
  %desc.i.i29.i = load ptr, ptr %slot.i.i28.i, align 8
  %584 = icmp eq ptr %desc.i.i29.i, null
  br i1 %584, label %skip_dtor.i.i25.i, label %read_dtor.i.i30.i

read_dtor.i.i30.i:                                ; preds = %lookup_desc.i.i26.i
  %dtorp.i.i31.i = getelementptr inbounds nuw i8, ptr %desc.i.i29.i, i64 16
  %dtor.i.i32.i = load ptr, ptr %dtorp.i.i31.i, align 8
  %585 = icmp eq ptr %dtor.i.i32.i, null
  br i1 %585, label %skip_dtor.i.i25.i, label %call_dtor.i.i33.i

call_dtor.i.i33.i:                                ; preds = %read_dtor.i.i30.i
  tail call void %dtor.i.i32.i(ptr nonnull %579) #45
  br label %skip_dtor.i.i25.i

skip_dtor.i.i25.i:                                ; preds = %call_dtor.i.i33.i, %read_dtor.i.i30.i, %lookup_desc.i.i26.i, %do_free.i.i22.i
  tail call void @bucle_pool_free(ptr %hdr.i.i19.i)
  br label %buchar_variant_destroy.exit34.i

buchar_variant_destroy.exit34.i:                  ; preds = %skip_dtor.i.i25.i, %do_release.i.i18.i, %577, %buchar_variant_destroy.exit17.i
  %586 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.6.values, i64 72), align 8, !tbaa !49
  %587 = icmp eq i64 %586, 3
  br i1 %587, label %588, label %__arc_elem_witness_array_tagged_union_int_float_complex_string_4.exit

588:                                              ; preds = %buchar_variant_destroy.exit34.i
  %589 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.6.values, i64 80), align 16, !tbaa !51
  %590 = inttoptr i64 %589 to ptr
  %591 = icmp eq i64 %589, 0
  br i1 %591, label %__arc_elem_witness_array_tagged_union_int_float_complex_string_4.exit, label %do_release.i.i35.i

do_release.i.i35.i:                               ; preds = %588
  %hdr.i.i36.i = getelementptr i8, ptr %590, i64 -16
  %rc.i.i37.i = load i64, ptr %hdr.i.i36.i, align 4
  %rc1.i.i38.i = add i64 %rc.i.i37.i, -1
  store i64 %rc1.i.i38.i, ptr %hdr.i.i36.i, align 4
  %592 = icmp eq i64 %rc1.i.i38.i, 0
  br i1 %592, label %do_free.i.i39.i, label %__arc_elem_witness_array_tagged_union_int_float_complex_string_4.exit

do_free.i.i39.i:                                  ; preds = %do_release.i.i35.i
  %tidp.i.i40.i = getelementptr i8, ptr %590, i64 -8
  %tid.i.i41.i = load i32, ptr %tidp.i.i40.i, align 4
  %593 = add i32 %tid.i.i41.i, -1
  %594 = icmp ult i32 %593, 63
  br i1 %594, label %lookup_desc.i.i43.i, label %skip_dtor.i.i42.i

lookup_desc.i.i43.i:                              ; preds = %do_free.i.i39.i
  %idx.i.i44.i = zext nneg i32 %tid.i.i41.i to i64
  %slot.i.i45.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i44.i
  %desc.i.i46.i = load ptr, ptr %slot.i.i45.i, align 8
  %595 = icmp eq ptr %desc.i.i46.i, null
  br i1 %595, label %skip_dtor.i.i42.i, label %read_dtor.i.i47.i

read_dtor.i.i47.i:                                ; preds = %lookup_desc.i.i43.i
  %dtorp.i.i48.i = getelementptr inbounds nuw i8, ptr %desc.i.i46.i, i64 16
  %dtor.i.i49.i = load ptr, ptr %dtorp.i.i48.i, align 8
  %596 = icmp eq ptr %dtor.i.i49.i, null
  br i1 %596, label %skip_dtor.i.i42.i, label %call_dtor.i.i50.i

call_dtor.i.i50.i:                                ; preds = %read_dtor.i.i47.i
  tail call void %dtor.i.i49.i(ptr nonnull %590) #45
  br label %skip_dtor.i.i42.i

skip_dtor.i.i42.i:                                ; preds = %call_dtor.i.i50.i, %read_dtor.i.i47.i, %lookup_desc.i.i43.i, %do_free.i.i39.i
  tail call void @bucle_pool_free(ptr %hdr.i.i36.i)
  br label %__arc_elem_witness_array_tagged_union_int_float_complex_string_4.exit

__arc_elem_witness_array_tagged_union_int_float_complex_string_4.exit: ; preds = %buchar_variant_destroy.exit34.i, %588, %do_release.i.i35.i, %skip_dtor.i.i42.i
  %597 = load ptr, ptr @__bucle.src.5.items, align 8
  %598 = icmp eq ptr %597, null
  br i1 %598, label %bucle_arc_release.exit920, label %do_release.i904

do_release.i904:                                  ; preds = %__arc_elem_witness_array_tagged_union_int_float_complex_string_4.exit
  %hdr.i905 = getelementptr i8, ptr %597, i64 -16
  %rc.i906 = load i64, ptr %hdr.i905, align 4
  %rc1.i907 = add i64 %rc.i906, -1
  store i64 %rc1.i907, ptr %hdr.i905, align 4
  %599 = icmp eq i64 %rc1.i907, 0
  br i1 %599, label %do_free.i908, label %bucle_arc_release.exit920

do_free.i908:                                     ; preds = %do_release.i904
  %tidp.i909 = getelementptr i8, ptr %597, i64 -8
  %tid.i910 = load i32, ptr %tidp.i909, align 4
  %600 = add i32 %tid.i910, -1
  %601 = icmp ult i32 %600, 63
  br i1 %601, label %lookup_desc.i912, label %skip_dtor.i911

lookup_desc.i912:                                 ; preds = %do_free.i908
  %idx.i913 = zext nneg i32 %tid.i910 to i64
  %slot.i914 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i913
  %desc.i915 = load ptr, ptr %slot.i914, align 8
  %602 = icmp eq ptr %desc.i915, null
  br i1 %602, label %skip_dtor.i911, label %read_dtor.i916

read_dtor.i916:                                   ; preds = %lookup_desc.i912
  %dtorp.i917 = getelementptr inbounds nuw i8, ptr %desc.i915, i64 16
  %dtor.i918 = load ptr, ptr %dtorp.i917, align 8
  %603 = icmp eq ptr %dtor.i918, null
  br i1 %603, label %skip_dtor.i911, label %call_dtor.i919

call_dtor.i919:                                   ; preds = %read_dtor.i916
  tail call void %dtor.i918(ptr nonnull %597)
  br label %skip_dtor.i911

skip_dtor.i911:                                   ; preds = %call_dtor.i919, %read_dtor.i916, %lookup_desc.i912, %do_free.i908
  tail call void @bucle_pool_free(ptr %hdr.i905)
  br label %bucle_arc_release.exit920

bucle_arc_release.exit920:                        ; preds = %__arc_elem_witness_array_tagged_union_int_float_complex_string_4.exit, %do_release.i904, %skip_dtor.i911
  %604 = load i64, ptr @__bucle.src.6.target, align 16, !tbaa !49
  %605 = icmp eq i64 %604, 3
  br i1 %605, label %606, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit937

606:                                              ; preds = %bucle_arc_release.exit920
  %607 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.6.target, i64 8), align 8, !tbaa !51
  %608 = inttoptr i64 %607 to ptr
  %609 = icmp eq i64 %607, 0
  br i1 %609, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit937, label %do_release.i.i.i921

do_release.i.i.i921:                              ; preds = %606
  %hdr.i.i4.i922 = getelementptr i8, ptr %608, i64 -16
  %rc.i.i5.i923 = load i64, ptr %hdr.i.i4.i922, align 4
  %rc1.i.i.i924 = add i64 %rc.i.i5.i923, -1
  store i64 %rc1.i.i.i924, ptr %hdr.i.i4.i922, align 4
  %610 = icmp eq i64 %rc1.i.i.i924, 0
  br i1 %610, label %do_free.i.i.i925, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit937

do_free.i.i.i925:                                 ; preds = %do_release.i.i.i921
  %tidp.i.i.i926 = getelementptr i8, ptr %608, i64 -8
  %tid.i.i.i927 = load i32, ptr %tidp.i.i.i926, align 4
  %611 = add i32 %tid.i.i.i927, -1
  %612 = icmp ult i32 %611, 63
  br i1 %612, label %lookup_desc.i.i.i929, label %skip_dtor.i.i.i928

lookup_desc.i.i.i929:                             ; preds = %do_free.i.i.i925
  %idx.i.i.i930 = zext nneg i32 %tid.i.i.i927 to i64
  %slot.i.i.i931 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i930
  %desc.i.i.i932 = load ptr, ptr %slot.i.i.i931, align 8
  %613 = icmp eq ptr %desc.i.i.i932, null
  br i1 %613, label %skip_dtor.i.i.i928, label %read_dtor.i.i.i933

read_dtor.i.i.i933:                               ; preds = %lookup_desc.i.i.i929
  %dtorp.i.i.i934 = getelementptr inbounds nuw i8, ptr %desc.i.i.i932, i64 16
  %dtor.i.i.i935 = load ptr, ptr %dtorp.i.i.i934, align 8
  %614 = icmp eq ptr %dtor.i.i.i935, null
  br i1 %614, label %skip_dtor.i.i.i928, label %call_dtor.i.i.i936

call_dtor.i.i.i936:                               ; preds = %read_dtor.i.i.i933
  tail call void %dtor.i.i.i935(ptr nonnull %608) #45
  br label %skip_dtor.i.i.i928

skip_dtor.i.i.i928:                               ; preds = %call_dtor.i.i.i936, %read_dtor.i.i.i933, %lookup_desc.i.i.i929, %do_free.i.i.i925
  tail call void @bucle_pool_free(ptr %hdr.i.i4.i922)
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit937

__arc_elem_witness_tagged_union_int_float_complex_string.exit937: ; preds = %bucle_arc_release.exit920, %606, %do_release.i.i.i921, %skip_dtor.i.i.i928
  ret i64 0

variant.match.otherwise.20:                       ; preds = %bucle_arc_release.exit531
  %615 = tail call ptr @buchar_string_from_literal(ptr nonnull @.str.lit.441, i64 8)
  %616 = getelementptr inbounds nuw i8, ptr %615, i64 16
  %617 = load ptr, ptr %616, align 8, !tbaa !44
  %618 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.168, ptr noundef %617) #45
  %putchar.i938 = tail call i32 @putchar(i32 10)
  %hdr.i940 = getelementptr i8, ptr %615, i64 -16
  %rc.i941 = load i64, ptr %hdr.i940, align 8
  %rc1.i942 = add i64 %rc.i941, -1
  store i64 %rc1.i942, ptr %hdr.i940, align 8
  %619 = icmp eq i64 %rc1.i942, 0
  br i1 %619, label %do_free.i943, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit553

do_free.i943:                                     ; preds = %variant.match.otherwise.20
  %tidp.i944 = getelementptr i8, ptr %615, i64 -8
  %tid.i945 = load i32, ptr %tidp.i944, align 4
  %620 = add i32 %tid.i945, -1
  %621 = icmp ult i32 %620, 63
  br i1 %621, label %lookup_desc.i947, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit553.sink.split

lookup_desc.i947:                                 ; preds = %do_free.i943
  %idx.i948 = zext nneg i32 %tid.i945 to i64
  %slot.i949 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i948
  %desc.i950 = load ptr, ptr %slot.i949, align 8
  %622 = icmp eq ptr %desc.i950, null
  br i1 %622, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit553.sink.split, label %read_dtor.i951

read_dtor.i951:                                   ; preds = %lookup_desc.i947
  %dtorp.i952 = getelementptr inbounds nuw i8, ptr %desc.i950, i64 16
  %dtor.i953 = load ptr, ptr %dtorp.i952, align 8
  %623 = icmp eq ptr %dtor.i953, null
  br i1 %623, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit553.sink.split, label %call_dtor.i954

call_dtor.i954:                                   ; preds = %read_dtor.i951
  tail call void %dtor.i953(ptr nonnull %615)
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit553.sink.split

variant.match.body.22:                            ; preds = %bucle_arc_release.exit531
  %624 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.8.returned, i64 8), align 8
  %625 = tail call ptr @buchar_string_from_literal(ptr nonnull @.str.lit.437, i64 10)
  %626 = getelementptr inbounds nuw i8, ptr %625, i64 16
  %627 = load ptr, ptr %626, align 8, !tbaa !44
  %628 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.168, ptr noundef %627) #45
  %putchar.i956 = tail call i32 @putchar(i32 32)
  %629 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.169, i64 noundef %624) #45
  %putchar.i957 = tail call i32 @putchar(i32 10)
  %hdr.i959 = getelementptr i8, ptr %625, i64 -16
  %rc.i960 = load i64, ptr %hdr.i959, align 8
  %rc1.i961 = add i64 %rc.i960, -1
  store i64 %rc1.i961, ptr %hdr.i959, align 8
  %630 = icmp eq i64 %rc1.i961, 0
  br i1 %630, label %do_free.i962, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit553

do_free.i962:                                     ; preds = %variant.match.body.22
  %tidp.i963 = getelementptr i8, ptr %625, i64 -8
  %tid.i964 = load i32, ptr %tidp.i963, align 4
  %631 = add i32 %tid.i964, -1
  %632 = icmp ult i32 %631, 63
  br i1 %632, label %lookup_desc.i966, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit553.sink.split

lookup_desc.i966:                                 ; preds = %do_free.i962
  %idx.i967 = zext nneg i32 %tid.i964 to i64
  %slot.i968 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i967
  %desc.i969 = load ptr, ptr %slot.i968, align 8
  %633 = icmp eq ptr %desc.i969, null
  br i1 %633, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit553.sink.split, label %read_dtor.i970

read_dtor.i970:                                   ; preds = %lookup_desc.i966
  %dtorp.i971 = getelementptr inbounds nuw i8, ptr %desc.i969, i64 16
  %dtor.i972 = load ptr, ptr %dtorp.i971, align 8
  %634 = icmp eq ptr %dtor.i972, null
  br i1 %634, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit553.sink.split, label %call_dtor.i973

call_dtor.i973:                                   ; preds = %read_dtor.i970
  tail call void %dtor.i972(ptr nonnull %625)
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit553.sink.split
}

; Function Attrs: uwtable
define internal fastcc void @__bucle.src.8.describe(ptr readonly captures(none) %0) unnamed_addr #0 {
entry:
  %.sroa.0.0.copyload = load i64, ptr %0, align 1
  %.sroa.4.0..sroa_idx = getelementptr inbounds nuw i8, ptr %0, i64 8
  %.sroa.4.0.copyload = load i64, ptr %.sroa.4.0..sroa_idx, align 1
  switch i64 %.sroa.0.0.copyload, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit13 [
    i64 3, label %1
    i64 0, label %variant.match.body.2
    i64 1, label %variant.match.body.4
    i64 2, label %variant.match.body.6
  ]

1:                                                ; preds = %entry
  %2 = icmp eq i64 %.sroa.4.0.copyload, 0
  br i1 %2, label %bucle_arc_retain.exit, label %do_retain.i.i1.i

do_retain.i.i1.i:                                 ; preds = %1
  %3 = inttoptr i64 %.sroa.4.0.copyload to ptr
  %hdr.i.i2.i = getelementptr i8, ptr %3, i64 -16
  %rc.i.i3.i = load i64, ptr %hdr.i.i2.i, align 4
  %4 = add i64 %rc.i.i3.i, 2
  store i64 %4, ptr %hdr.i.i2.i, align 4
  br label %bucle_arc_retain.exit

variant.match.merge.0:                            ; preds = %do_release.i, %skip_dtor.i78
  %5 = inttoptr i64 %.sroa.4.0.copyload to ptr
  br i1 %2, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit13, label %do_release.i.i.i

do_release.i.i.i:                                 ; preds = %variant.match.merge.0
  %hdr.i.i4.i = getelementptr i8, ptr %5, i64 -16
  %rc.i.i5.i = load i64, ptr %hdr.i.i4.i, align 4
  %rc1.i.i.i = add i64 %rc.i.i5.i, -1
  store i64 %rc1.i.i.i, ptr %hdr.i.i4.i, align 4
  %6 = icmp eq i64 %rc1.i.i.i, 0
  br i1 %6, label %do_free.i.i.i, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit13

do_free.i.i.i:                                    ; preds = %do_release.i.i.i
  %tidp.i.i.i = getelementptr i8, ptr %5, i64 -8
  %tid.i.i.i = load i32, ptr %tidp.i.i.i, align 4
  %7 = add i32 %tid.i.i.i, -1
  %8 = icmp ult i32 %7, 63
  br i1 %8, label %lookup_desc.i.i.i, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit13.sink.split

lookup_desc.i.i.i:                                ; preds = %do_free.i.i.i
  %idx.i.i.i = zext nneg i32 %tid.i.i.i to i64
  %slot.i.i.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i
  %desc.i.i.i = load ptr, ptr %slot.i.i.i, align 8
  %9 = icmp eq ptr %desc.i.i.i, null
  br i1 %9, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit13.sink.split, label %read_dtor.i.i.i

read_dtor.i.i.i:                                  ; preds = %lookup_desc.i.i.i
  %dtorp.i.i.i = getelementptr inbounds nuw i8, ptr %desc.i.i.i, i64 16
  %dtor.i.i.i = load ptr, ptr %dtorp.i.i.i, align 8
  %10 = icmp eq ptr %dtor.i.i.i, null
  br i1 %10, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit13.sink.split, label %call_dtor.i.i.i

call_dtor.i.i.i:                                  ; preds = %read_dtor.i.i.i
  tail call void %dtor.i.i.i(ptr nonnull %5) #45
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit13.sink.split

__arc_elem_witness_tagged_union_int_float_complex_string.exit13.sink.split: ; preds = %do_free.i.i.i, %lookup_desc.i.i.i, %read_dtor.i.i.i, %call_dtor.i.i.i, %do_free.i39, %lookup_desc.i43, %read_dtor.i47, %call_dtor.i50, %do_free.i20, %lookup_desc.i24, %read_dtor.i28, %call_dtor.i31, %do_free.i, %lookup_desc.i, %read_dtor.i, %call_dtor.i
  %hdr.i36.sink = phi ptr [ %hdr.i17, %do_free.i20 ], [ %hdr.i, %do_free.i ], [ %hdr.i36, %do_free.i39 ], [ %hdr.i, %call_dtor.i ], [ %hdr.i, %read_dtor.i ], [ %hdr.i, %lookup_desc.i ], [ %hdr.i17, %call_dtor.i31 ], [ %hdr.i17, %read_dtor.i28 ], [ %hdr.i17, %lookup_desc.i24 ], [ %hdr.i36, %call_dtor.i50 ], [ %hdr.i36, %read_dtor.i47 ], [ %hdr.i36, %lookup_desc.i43 ], [ %hdr.i.i4.i, %call_dtor.i.i.i ], [ %hdr.i.i4.i, %read_dtor.i.i.i ], [ %hdr.i.i4.i, %lookup_desc.i.i.i ], [ %hdr.i.i4.i, %do_free.i.i.i ]
  tail call void @bucle_pool_free(ptr %hdr.i36.sink)
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit13

__arc_elem_witness_tagged_union_int_float_complex_string.exit13: ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit13.sink.split, %entry, %variant.match.body.6, %variant.match.body.4, %variant.match.body.2, %variant.match.merge.0, %do_release.i.i.i
  ret void

variant.match.body.2:                             ; preds = %entry
  %11 = tail call ptr @buchar_string_from_literal(ptr nonnull @.str.3.74, i64 3)
  %12 = getelementptr inbounds nuw i8, ptr %11, i64 16
  %13 = load ptr, ptr %12, align 8, !tbaa !44
  %14 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.168, ptr noundef %13) #45
  %putchar.i = tail call i32 @putchar(i32 32)
  %15 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.169, i64 noundef %.sroa.4.0.copyload) #45
  %putchar.i14 = tail call i32 @putchar(i32 10)
  %hdr.i = getelementptr i8, ptr %11, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 8
  %rc1.i = add i64 %rc.i, -1
  store i64 %rc1.i, ptr %hdr.i, align 8
  %16 = icmp eq i64 %rc1.i, 0
  br i1 %16, label %do_free.i, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit13

do_free.i:                                        ; preds = %variant.match.body.2
  %tidp.i = getelementptr i8, ptr %11, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 4
  %17 = add i32 %tid.i, -1
  %18 = icmp ult i32 %17, 63
  br i1 %18, label %lookup_desc.i, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit13.sink.split

lookup_desc.i:                                    ; preds = %do_free.i
  %idx.i = zext nneg i32 %tid.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %19 = icmp eq ptr %desc.i, null
  br i1 %19, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit13.sink.split, label %read_dtor.i

read_dtor.i:                                      ; preds = %lookup_desc.i
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %20 = icmp eq ptr %dtor.i, null
  br i1 %20, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit13.sink.split, label %call_dtor.i

call_dtor.i:                                      ; preds = %read_dtor.i
  tail call void %dtor.i(ptr nonnull %11)
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit13.sink.split

variant.match.body.4:                             ; preds = %entry
  %21 = bitcast i64 %.sroa.4.0.copyload to double
  %22 = tail call ptr @buchar_string_from_literal(ptr nonnull @.str.4.75, i64 5)
  %23 = getelementptr inbounds nuw i8, ptr %22, i64 16
  %24 = load ptr, ptr %23, align 8, !tbaa !44
  %25 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.168, ptr noundef %24) #45
  %putchar.i15 = tail call i32 @putchar(i32 32)
  %26 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %21) #45
  %putchar.i16 = tail call i32 @putchar(i32 10)
  %hdr.i17 = getelementptr i8, ptr %22, i64 -16
  %rc.i18 = load i64, ptr %hdr.i17, align 8
  %rc1.i19 = add i64 %rc.i18, -1
  store i64 %rc1.i19, ptr %hdr.i17, align 8
  %27 = icmp eq i64 %rc1.i19, 0
  br i1 %27, label %do_free.i20, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit13

do_free.i20:                                      ; preds = %variant.match.body.4
  %tidp.i21 = getelementptr i8, ptr %22, i64 -8
  %tid.i22 = load i32, ptr %tidp.i21, align 4
  %28 = add i32 %tid.i22, -1
  %29 = icmp ult i32 %28, 63
  br i1 %29, label %lookup_desc.i24, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit13.sink.split

lookup_desc.i24:                                  ; preds = %do_free.i20
  %idx.i25 = zext nneg i32 %tid.i22 to i64
  %slot.i26 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i25
  %desc.i27 = load ptr, ptr %slot.i26, align 8
  %30 = icmp eq ptr %desc.i27, null
  br i1 %30, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit13.sink.split, label %read_dtor.i28

read_dtor.i28:                                    ; preds = %lookup_desc.i24
  %dtorp.i29 = getelementptr inbounds nuw i8, ptr %desc.i27, i64 16
  %dtor.i30 = load ptr, ptr %dtorp.i29, align 8
  %31 = icmp eq ptr %dtor.i30, null
  br i1 %31, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit13.sink.split, label %call_dtor.i31

call_dtor.i31:                                    ; preds = %read_dtor.i28
  tail call void %dtor.i30(ptr nonnull %22)
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit13.sink.split

variant.match.body.6:                             ; preds = %entry
  %.sroa.10.0..sroa_idx = getelementptr inbounds nuw i8, ptr %0, i64 16
  %.sroa.10.0.copyload = load double, ptr %.sroa.10.0..sroa_idx, align 1
  %32 = bitcast i64 %.sroa.4.0.copyload to double
  %33 = tail call ptr @buchar_string_from_literal(ptr nonnull @.str.5.76, i64 7)
  %34 = getelementptr inbounds nuw i8, ptr %33, i64 16
  %35 = load ptr, ptr %34, align 8, !tbaa !44
  %36 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.168, ptr noundef %35) #45
  %putchar.i33 = tail call i32 @putchar(i32 32)
  %37 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %32) #45
  %38 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.sroa.10.0.copyload) #45
  %putchar.i34 = tail call i32 @putchar(i32 105)
  %putchar.i35 = tail call i32 @putchar(i32 10)
  %hdr.i36 = getelementptr i8, ptr %33, i64 -16
  %rc.i37 = load i64, ptr %hdr.i36, align 8
  %rc1.i38 = add i64 %rc.i37, -1
  store i64 %rc1.i38, ptr %hdr.i36, align 8
  %39 = icmp eq i64 %rc1.i38, 0
  br i1 %39, label %do_free.i39, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit13

do_free.i39:                                      ; preds = %variant.match.body.6
  %tidp.i40 = getelementptr i8, ptr %33, i64 -8
  %tid.i41 = load i32, ptr %tidp.i40, align 4
  %40 = add i32 %tid.i41, -1
  %41 = icmp ult i32 %40, 63
  br i1 %41, label %lookup_desc.i43, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit13.sink.split

lookup_desc.i43:                                  ; preds = %do_free.i39
  %idx.i44 = zext nneg i32 %tid.i41 to i64
  %slot.i45 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i44
  %desc.i46 = load ptr, ptr %slot.i45, align 8
  %42 = icmp eq ptr %desc.i46, null
  br i1 %42, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit13.sink.split, label %read_dtor.i47

read_dtor.i47:                                    ; preds = %lookup_desc.i43
  %dtorp.i48 = getelementptr inbounds nuw i8, ptr %desc.i46, i64 16
  %dtor.i49 = load ptr, ptr %dtorp.i48, align 8
  %43 = icmp eq ptr %dtor.i49, null
  br i1 %43, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit13.sink.split, label %call_dtor.i50

call_dtor.i50:                                    ; preds = %read_dtor.i47
  tail call void %dtor.i49(ptr nonnull %33)
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit13.sink.split

bucle_arc_retain.exit:                            ; preds = %1, %do_retain.i.i1.i
  %44 = phi ptr [ %3, %do_retain.i.i1.i ], [ null, %1 ]
  %45 = tail call ptr @buchar_string_from_literal(ptr nonnull @.str.6.77, i64 6)
  %46 = getelementptr inbounds nuw i8, ptr %45, i64 16
  %47 = load ptr, ptr %46, align 8, !tbaa !44
  %48 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.168, ptr noundef %47) #45
  %putchar.i54 = tail call i32 @putchar(i32 32)
  %49 = getelementptr inbounds nuw i8, ptr %44, i64 16
  %50 = load ptr, ptr %49, align 8, !tbaa !44
  %51 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.168, ptr noundef %50) #45
  %putchar.i55 = tail call i32 @putchar(i32 10)
  %hdr.i56 = getelementptr i8, ptr %45, i64 -16
  %rc.i57 = load i64, ptr %hdr.i56, align 8
  %rc1.i58 = add i64 %rc.i57, -1
  store i64 %rc1.i58, ptr %hdr.i56, align 8
  %52 = icmp eq i64 %rc1.i58, 0
  br i1 %52, label %do_free.i59, label %do_release.i

do_free.i59:                                      ; preds = %bucle_arc_retain.exit
  %tidp.i60 = getelementptr i8, ptr %45, i64 -8
  %tid.i61 = load i32, ptr %tidp.i60, align 4
  %53 = add i32 %tid.i61, -1
  %54 = icmp ult i32 %53, 63
  br i1 %54, label %lookup_desc.i63, label %skip_dtor.i62

lookup_desc.i63:                                  ; preds = %do_free.i59
  %idx.i64 = zext nneg i32 %tid.i61 to i64
  %slot.i65 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i64
  %desc.i66 = load ptr, ptr %slot.i65, align 8
  %55 = icmp eq ptr %desc.i66, null
  br i1 %55, label %skip_dtor.i62, label %read_dtor.i67

read_dtor.i67:                                    ; preds = %lookup_desc.i63
  %dtorp.i68 = getelementptr inbounds nuw i8, ptr %desc.i66, i64 16
  %dtor.i69 = load ptr, ptr %dtorp.i68, align 8
  %56 = icmp eq ptr %dtor.i69, null
  br i1 %56, label %skip_dtor.i62, label %call_dtor.i70

call_dtor.i70:                                    ; preds = %read_dtor.i67
  tail call void %dtor.i69(ptr nonnull %45)
  br label %skip_dtor.i62

skip_dtor.i62:                                    ; preds = %call_dtor.i70, %read_dtor.i67, %lookup_desc.i63, %do_free.i59
  tail call void @bucle_pool_free(ptr %hdr.i56)
  br label %do_release.i

do_release.i:                                     ; preds = %skip_dtor.i62, %bucle_arc_retain.exit
  %hdr.i72 = getelementptr i8, ptr %44, i64 -16
  %rc.i73 = load i64, ptr %hdr.i72, align 4
  %rc1.i74 = add i64 %rc.i73, -1
  store i64 %rc1.i74, ptr %hdr.i72, align 4
  %57 = icmp eq i64 %rc1.i74, 0
  br i1 %57, label %do_free.i75, label %variant.match.merge.0

do_free.i75:                                      ; preds = %do_release.i
  %tidp.i76 = getelementptr i8, ptr %44, i64 -8
  %tid.i77 = load i32, ptr %tidp.i76, align 4
  %58 = add i32 %tid.i77, -1
  %59 = icmp ult i32 %58, 63
  br i1 %59, label %lookup_desc.i79, label %skip_dtor.i78

lookup_desc.i79:                                  ; preds = %do_free.i75
  %idx.i80 = zext nneg i32 %tid.i77 to i64
  %slot.i81 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i80
  %desc.i82 = load ptr, ptr %slot.i81, align 8
  %60 = icmp eq ptr %desc.i82, null
  br i1 %60, label %skip_dtor.i78, label %read_dtor.i83

read_dtor.i83:                                    ; preds = %lookup_desc.i79
  %dtorp.i84 = getelementptr inbounds nuw i8, ptr %desc.i82, i64 16
  %dtor.i85 = load ptr, ptr %dtorp.i84, align 8
  %61 = icmp eq ptr %dtor.i85, null
  br i1 %61, label %skip_dtor.i78, label %call_dtor.i86

call_dtor.i86:                                    ; preds = %read_dtor.i83
  tail call void %dtor.i85(ptr nonnull %44)
  br label %skip_dtor.i78

skip_dtor.i78:                                    ; preds = %call_dtor.i86, %read_dtor.i83, %lookup_desc.i79, %do_free.i75
  tail call void @bucle_pool_free(ptr %hdr.i72)
  br label %variant.match.merge.0
}

; Function Attrs: nounwind uwtable
define internal void @__arc_elem_witness_tagged_union_int_float_complex_string(i64 %0, ptr readonly captures(none) %1) #1 {
entry:
  %2 = load i64, ptr %1, align 8, !tbaa !49
  %3 = icmp eq i64 %2, 3
  switch i64 %0, label %copyin [
    i64 2, label %destroy
    i64 1, label %retain
  ]

common.ret:                                       ; preds = %skip_dtor.i.i, %do_release.i.i, %16, %destroy, %do_retain.i.i1, %10, %retain, %do_retain.i.i, %4, %copyin
  ret void

copyin:                                           ; preds = %entry
  br i1 %3, label %4, label %common.ret

4:                                                ; preds = %copyin
  %5 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %6 = load i64, ptr %5, align 8, !tbaa !51
  %7 = icmp eq i64 %6, 0
  br i1 %7, label %common.ret, label %do_retain.i.i

do_retain.i.i:                                    ; preds = %4
  %8 = inttoptr i64 %6 to ptr
  %hdr.i.i = getelementptr i8, ptr %8, i64 -16
  %rc.i.i = load i64, ptr %hdr.i.i, align 4
  %9 = add i64 %rc.i.i, 1
  store i64 %9, ptr %hdr.i.i, align 4
  br label %common.ret

retain:                                           ; preds = %entry
  br i1 %3, label %10, label %common.ret

10:                                               ; preds = %retain
  %11 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %12 = load i64, ptr %11, align 8, !tbaa !51
  %13 = icmp eq i64 %12, 0
  br i1 %13, label %common.ret, label %do_retain.i.i1

do_retain.i.i1:                                   ; preds = %10
  %14 = inttoptr i64 %12 to ptr
  %hdr.i.i2 = getelementptr i8, ptr %14, i64 -16
  %rc.i.i3 = load i64, ptr %hdr.i.i2, align 4
  %15 = add i64 %rc.i.i3, 1
  store i64 %15, ptr %hdr.i.i2, align 4
  br label %common.ret

destroy:                                          ; preds = %entry
  br i1 %3, label %16, label %common.ret

16:                                               ; preds = %destroy
  %17 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %18 = load i64, ptr %17, align 8, !tbaa !51
  %19 = inttoptr i64 %18 to ptr
  %20 = icmp eq i64 %18, 0
  br i1 %20, label %common.ret, label %do_release.i.i

do_release.i.i:                                   ; preds = %16
  %hdr.i.i4 = getelementptr i8, ptr %19, i64 -16
  %rc.i.i5 = load i64, ptr %hdr.i.i4, align 4
  %rc1.i.i = add i64 %rc.i.i5, -1
  store i64 %rc1.i.i, ptr %hdr.i.i4, align 4
  %21 = icmp eq i64 %rc1.i.i, 0
  br i1 %21, label %do_free.i.i, label %common.ret

do_free.i.i:                                      ; preds = %do_release.i.i
  %tidp.i.i = getelementptr i8, ptr %19, i64 -8
  %tid.i.i = load i32, ptr %tidp.i.i, align 4
  %22 = add i32 %tid.i.i, -1
  %23 = icmp ult i32 %22, 63
  br i1 %23, label %lookup_desc.i.i, label %skip_dtor.i.i

lookup_desc.i.i:                                  ; preds = %do_free.i.i
  %idx.i.i = zext nneg i32 %tid.i.i to i64
  %slot.i.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i
  %desc.i.i = load ptr, ptr %slot.i.i, align 8
  %24 = icmp eq ptr %desc.i.i, null
  br i1 %24, label %skip_dtor.i.i, label %read_dtor.i.i

read_dtor.i.i:                                    ; preds = %lookup_desc.i.i
  %dtorp.i.i = getelementptr inbounds nuw i8, ptr %desc.i.i, i64 16
  %dtor.i.i = load ptr, ptr %dtorp.i.i, align 8
  %25 = icmp eq ptr %dtor.i.i, null
  br i1 %25, label %skip_dtor.i.i, label %call_dtor.i.i

call_dtor.i.i:                                    ; preds = %read_dtor.i.i
  tail call void %dtor.i.i(ptr nonnull %19) #45
  br label %skip_dtor.i.i

skip_dtor.i.i:                                    ; preds = %call_dtor.i.i, %read_dtor.i.i, %lookup_desc.i.i, %do_free.i.i
  tail call void @bucle_pool_free(ptr %hdr.i.i4)
  br label %common.ret
}

; Function Attrs: nofree nounwind uwtable
define void @write_newline() local_unnamed_addr #2 {
entry:
  %putchar = tail call i32 @putchar(i32 10)
  ret void
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr writeonly captures(none), i8, i64, i1 immarg) #3

; Function Attrs: uwtable
define void @bucle_arc_release(ptr %0) local_unnamed_addr #0 {
entry:
  %1 = icmp eq ptr %0, null
  br i1 %1, label %exit, label %do_release

do_release:                                       ; preds = %entry
  %hdr = getelementptr i8, ptr %0, i64 -16
  %rc = load i64, ptr %hdr, align 4
  %rc1 = add i64 %rc, -1
  store i64 %rc1, ptr %hdr, align 4
  %2 = icmp eq i64 %rc1, 0
  br i1 %2, label %do_free, label %exit

do_free:                                          ; preds = %do_release
  %tidp = getelementptr i8, ptr %0, i64 -8
  %tid = load i32, ptr %tidp, align 4
  %3 = add i32 %tid, -1
  %4 = icmp ult i32 %3, 63
  br i1 %4, label %lookup_desc, label %skip_dtor

lookup_desc:                                      ; preds = %do_free
  %idx = zext nneg i32 %tid to i64
  %slot = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx
  %desc = load ptr, ptr %slot, align 8
  %5 = icmp eq ptr %desc, null
  br i1 %5, label %skip_dtor, label %read_dtor

read_dtor:                                        ; preds = %lookup_desc
  %dtorp = getelementptr inbounds nuw i8, ptr %desc, i64 16
  %dtor = load ptr, ptr %dtorp, align 8
  %6 = icmp eq ptr %dtor, null
  br i1 %6, label %skip_dtor, label %call_dtor

call_dtor:                                        ; preds = %read_dtor
  tail call void %dtor(ptr nonnull %0)
  br label %skip_dtor

skip_dtor:                                        ; preds = %call_dtor, %read_dtor, %lookup_desc, %do_free
  tail call void @bucle_pool_free(ptr %hdr)
  br label %exit

exit:                                             ; preds = %skip_dtor, %do_release, %entry
  ret void
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #4

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define ptr @bucle_arc_retain(ptr returned captures(address_is_null, ret: address, provenance) %0) local_unnamed_addr #5 {
entry:
  %1 = icmp eq ptr %0, null
  br i1 %1, label %exit, label %do_retain

do_retain:                                        ; preds = %entry
  %hdr = getelementptr i8, ptr %0, i64 -16
  %rc = load i64, ptr %hdr, align 4
  %2 = add i64 %rc, 1
  store i64 %2, ptr %hdr, align 4
  br label %exit

exit:                                             ; preds = %do_retain, %entry
  ret ptr %0
}

; Function Attrs: nofree nounwind
declare dso_local noundef i32 @printf(ptr noundef readonly captures(none), ...) local_unnamed_addr #6

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_i64_noeol(i64 noundef %0) local_unnamed_addr #7 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.169, i64 noundef %0) #45
  ret void
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_f64_noeol(double noundef %0) local_unnamed_addr #7 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %0) #45
  ret void
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_bool_noeol(i1 noundef zeroext %0) local_unnamed_addr #7 {
  %2 = select i1 %0, ptr @.str.3, ptr @.str.4
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.168, ptr noundef nonnull %2) #45
  ret void
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_sep() local_unnamed_addr #7 {
  %putchar = tail call i32 @putchar(i32 32)
  ret void
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.smax.i64(i64, i64) #8

; Function Attrs: nofree noreturn
declare dso_local void @exit(i32 noundef) local_unnamed_addr #9

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_complex_noeol(double noundef %0, double noundef %1) local_unnamed_addr #7 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %0) #45
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %1) #45
  %putchar = tail call i32 @putchar(i32 105)
  ret void
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.copysign.f64(double, double) #8

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.fabs.f64(double) #8

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare <2 x double> @llvm.fabs.v2f64(<2 x double>) #8

; Function Attrs: mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define internal void @buchar_string_arc_destructor(ptr noundef readonly captures(address) %0) #10 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load ptr, ptr %2, align 8, !tbaa !44
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %5 = icmp eq ptr %3, %4
  br i1 %5, label %7, label %6

6:                                                ; preds = %1
  tail call void @bucle_pool_free(ptr noundef %3)
  br label %7

7:                                                ; preds = %1, %6
  ret void
}

; Function Attrs: mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite)
declare dso_local void @free(ptr allocptr noundef captures(none)) local_unnamed_addr #11

; Function Attrs: nofree nounwind uwtable
define dso_local range(i32 0, 64) i32 @bucle_arc_register_type(ptr noundef %0) local_unnamed_addr #12 {
entry:
  %count = load i32, ptr @bucle_arc_count, align 4
  %1 = icmp ugt i32 %count, 63
  br i1 %1, label %registry_full, label %register

registry_full:                                    ; preds = %entry
  %2 = sext i32 %count to i64
  tail call void @bucle_rt_extent_error(ptr nonnull @.bucle_arc_site, i64 %2)
  unreachable

register:                                         ; preds = %entry
  %idx = zext nneg i32 %count to i64
  %slot = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx
  store ptr %0, ptr %slot, align 8
  %3 = add nuw nsw i32 %count, 1
  store i32 %3, ptr @bucle_arc_count, align 4
  ret i32 %count
}

; Function Attrs: mustprogress nofree nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local noalias ptr @bucle_arc_alloc_sized(i32 noundef %0, i64 noundef %1) local_unnamed_addr #13 {
entry:
  %count = load i32, ptr @bucle_arc_count, align 4
  %2 = icmp eq i32 %0, 0
  %3 = icmp uge i32 %0, %count
  %4 = or i1 %2, %3
  %5 = icmp ugt i64 %1, 9223372036854775791
  %6 = or i1 %5, %4
  br i1 %6, label %common.ret, label %lookup

lookup:                                           ; preds = %entry
  %idx = sext i32 %0 to i64
  %slot = getelementptr inbounds ptr, ptr @bucle_arc_registry, i64 %idx
  %desc = load ptr, ptr %slot, align 8
  %7 = icmp eq ptr %desc, null
  br i1 %7, label %common.ret, label %alloc

alloc:                                            ; preds = %lookup
  %total = add nuw nsw i64 %1, 16
  %hdr = tail call ptr @bucle_pool_malloc(i64 %total)
  %8 = icmp eq ptr %hdr, null
  br i1 %8, label %common.ret, label %init

common.ret:                                       ; preds = %entry, %lookup, %alloc, %init
  %common.ret.op = phi ptr [ %payload, %init ], [ null, %alloc ], [ null, %lookup ], [ null, %entry ]
  ret ptr %common.ret.op

init:                                             ; preds = %alloc
  store i64 1, ptr %hdr, align 4
  %9 = getelementptr inbounds nuw i8, ptr %hdr, i64 8
  store i32 %0, ptr %9, align 4
  %10 = getelementptr inbounds nuw i8, ptr %hdr, i64 12
  store i32 0, ptr %10, align 4
  %payload = getelementptr i8, ptr %hdr, i64 16
  br label %common.ret
}

; Function Attrs: nofree nounwind uwtable
define dso_local noundef nonnull ptr @buchar_string_from_literal(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #12 {
  %3 = load i32, ptr @kBucharStringTypeId, align 4, !tbaa !31
  %4 = icmp eq i32 %3, 0
  br i1 %4, label %5, label %9

5:                                                ; preds = %2
  %count.i.i = load i32, ptr @bucle_arc_count, align 4
  %6 = icmp ugt i32 %count.i.i, 63
  br i1 %6, label %registry_full.i.i, label %bucle_arc_register_type.exit.i

registry_full.i.i:                                ; preds = %5
  %7 = sext i32 %count.i.i to i64
  tail call void @bucle_rt_extent_error(ptr nonnull @.bucle_arc_site, i64 %7)
  unreachable

bucle_arc_register_type.exit.i:                   ; preds = %5
  %idx.i.i = zext nneg i32 %count.i.i to i64
  %slot.i.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i
  store ptr @kBucharStringDesc, ptr %slot.i.i, align 8
  %8 = add nuw nsw i32 %count.i.i, 1
  store i32 %8, ptr @bucle_arc_count, align 4
  store i32 %count.i.i, ptr @kBucharStringTypeId, align 4, !tbaa !31
  br label %9

9:                                                ; preds = %bucle_arc_register_type.exit.i, %2
  %10 = phi i32 [ %3, %2 ], [ %count.i.i, %bucle_arc_register_type.exit.i ]
  %11 = icmp ugt i64 %1, 9223372036854775750
  br i1 %11, label %12, label %13

12:                                               ; preds = %9
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.6.77, i64 noundef %1) #45
  unreachable

13:                                               ; preds = %9
  %14 = add nuw nsw i64 %1, 56
  %15 = and i64 %14, 9223372036854775792
  %count.i5.i = load i32, ptr @bucle_arc_count, align 4
  %16 = icmp eq i32 %10, 0
  %17 = icmp uge i32 %10, %count.i5.i
  %18 = or i1 %16, %17
  br i1 %18, label %bucle_arc_alloc_sized.exit.thread.i, label %lookup.i.i

lookup.i.i:                                       ; preds = %13
  %idx.i6.i = sext i32 %10 to i64
  %slot.i7.i = getelementptr inbounds ptr, ptr @bucle_arc_registry, i64 %idx.i6.i
  %desc.i.i = load ptr, ptr %slot.i7.i, align 8
  %19 = icmp eq ptr %desc.i.i, null
  br i1 %19, label %bucle_arc_alloc_sized.exit.thread.i, label %alloc.i.i

alloc.i.i:                                        ; preds = %lookup.i.i
  %hdr.i.i = tail call ptr @bucle_pool_malloc(i64 %15)
  %20 = icmp eq ptr %hdr.i.i, null
  br i1 %20, label %bucle_arc_alloc_sized.exit.thread.i, label %bucle_arc_alloc_sized.exit.i

bucle_arc_alloc_sized.exit.i:                     ; preds = %alloc.i.i
  store i64 1, ptr %hdr.i.i, align 4
  %21 = getelementptr inbounds nuw i8, ptr %hdr.i.i, i64 8
  store i32 %10, ptr %21, align 4
  %22 = getelementptr inbounds nuw i8, ptr %hdr.i.i, i64 12
  store i32 0, ptr %22, align 4
  %payload.i.i = getelementptr i8, ptr %hdr.i.i, i64 16
  %23 = icmp eq ptr %payload.i.i, null
  br i1 %23, label %bucle_arc_alloc_sized.exit.thread.i, label %buchar_string_alloc.exit

bucle_arc_alloc_sized.exit.thread.i:              ; preds = %bucle_arc_alloc_sized.exit.i, %alloc.i.i, %lookup.i.i, %13
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.6.77) #45
  unreachable

buchar_string_alloc.exit:                         ; preds = %bucle_arc_alloc_sized.exit.i
  %24 = add nsw i64 %15, -41
  %25 = getelementptr i8, ptr %hdr.i.i, i64 24
  store i64 %24, ptr %25, align 8, !tbaa !60
  %26 = getelementptr i8, ptr %hdr.i.i, i64 40
  %27 = getelementptr i8, ptr %hdr.i.i, i64 32
  store ptr %26, ptr %27, align 8, !tbaa !44
  store i8 0, ptr %26, align 8, !tbaa !61
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %26, ptr align 1 %0, i64 %1, i1 false)
  %28 = getelementptr inbounds nuw i8, ptr %26, i64 %1
  store i8 0, ptr %28, align 1, !tbaa !61
  store i64 %1, ptr %payload.i.i, align 8, !tbaa !52
  ret ptr %payload.i.i
}

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i64 0, 2) i64 @buchar_string_eq(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #14 {
  %3 = load i64, ptr %0, align 8, !tbaa !52
  %4 = load i64, ptr %1, align 8, !tbaa !52
  %5 = icmp eq i64 %3, %4
  br i1 %5, label %6, label %14

6:                                                ; preds = %2
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %8 = load ptr, ptr %7, align 8, !tbaa !44
  %9 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %10 = load ptr, ptr %9, align 8, !tbaa !44
  %11 = tail call i32 @memcmp(ptr noundef %8, ptr noundef %10, i64 noundef %3)
  %12 = icmp eq i32 %11, 0
  %13 = zext i1 %12 to i64
  br label %14

14:                                               ; preds = %2, %6
  %15 = phi i64 [ %13, %6 ], [ 0, %2 ]
  ret i64 %15
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare dso_local i32 @memcmp(ptr noundef captures(none), ptr noundef captures(none), i64 noundef) local_unnamed_addr #15

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write)
declare void @llvm.assume(i1 noundef) #16

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umax.i64(i64, i64) #8

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @malloc(i64 noundef) local_unnamed_addr #17

; Function Attrs: mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @realloc(ptr allocptr noundef captures(none), i64 noundef) local_unnamed_addr #18

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umin.i64(i64, i64) #8

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memmove.p0.p0.i64(ptr writeonly captures(none), ptr readonly captures(none), i64, i1 immarg) #4

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_string_noeol(ptr noundef readonly captures(none) %0) local_unnamed_addr #7 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load ptr, ptr %2, align 8, !tbaa !44
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.168, ptr noundef %3) #45
  ret void
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #19

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #19

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare dso_local i64 @strlen(ptr noundef captures(none)) local_unnamed_addr #15

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @buchar_variant_copyin(ptr noundef readonly captures(none) %0) local_unnamed_addr #20 {
  %2 = load i64, ptr %0, align 8, !tbaa !49
  %3 = icmp eq i64 %2, 3
  br i1 %3, label %4, label %bucle_arc_retain.exit

4:                                                ; preds = %1
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %6 = load i64, ptr %5, align 8, !tbaa !51
  %7 = icmp eq i64 %6, 0
  br i1 %7, label %bucle_arc_retain.exit, label %do_retain.i

do_retain.i:                                      ; preds = %4
  %8 = inttoptr i64 %6 to ptr
  %hdr.i = getelementptr i8, ptr %8, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 4
  %9 = add i64 %rc.i, 1
  store i64 %9, ptr %hdr.i, align 4
  br label %bucle_arc_retain.exit

bucle_arc_retain.exit:                            ; preds = %do_retain.i, %4, %1
  ret void
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @buchar_variant_retain(ptr noundef readonly captures(none) %0) local_unnamed_addr #20 {
  %2 = load i64, ptr %0, align 8, !tbaa !49
  %3 = icmp eq i64 %2, 3
  br i1 %3, label %4, label %bucle_arc_retain.exit

4:                                                ; preds = %1
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %6 = load i64, ptr %5, align 8, !tbaa !51
  %7 = icmp eq i64 %6, 0
  br i1 %7, label %bucle_arc_retain.exit, label %do_retain.i

do_retain.i:                                      ; preds = %4
  %8 = inttoptr i64 %6 to ptr
  %hdr.i = getelementptr i8, ptr %8, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 4
  %9 = add i64 %rc.i, 1
  store i64 %9, ptr %hdr.i, align 4
  br label %bucle_arc_retain.exit

bucle_arc_retain.exit:                            ; preds = %do_retain.i, %4, %1
  ret void
}

; Function Attrs: nounwind uwtable
define dso_local void @buchar_variant_destroy(ptr noundef readonly captures(none) %0) local_unnamed_addr #21 {
  %2 = load i64, ptr %0, align 8, !tbaa !49
  %3 = icmp eq i64 %2, 3
  br i1 %3, label %4, label %bucle_arc_release.exit

4:                                                ; preds = %1
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %6 = load i64, ptr %5, align 8, !tbaa !51
  %7 = inttoptr i64 %6 to ptr
  %8 = icmp eq i64 %6, 0
  br i1 %8, label %bucle_arc_release.exit, label %do_release.i

do_release.i:                                     ; preds = %4
  %hdr.i = getelementptr i8, ptr %7, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 4
  %rc1.i = add i64 %rc.i, -1
  store i64 %rc1.i, ptr %hdr.i, align 4
  %9 = icmp eq i64 %rc1.i, 0
  br i1 %9, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %do_release.i
  %tidp.i = getelementptr i8, ptr %7, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 4
  %10 = add i32 %tid.i, -1
  %11 = icmp ult i32 %10, 63
  br i1 %11, label %lookup_desc.i, label %skip_dtor.i

lookup_desc.i:                                    ; preds = %do_free.i
  %idx.i = zext nneg i32 %tid.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %12 = icmp eq ptr %desc.i, null
  br i1 %12, label %skip_dtor.i, label %read_dtor.i

read_dtor.i:                                      ; preds = %lookup_desc.i
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %13 = icmp eq ptr %dtor.i, null
  br i1 %13, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %read_dtor.i
  tail call void %dtor.i(ptr nonnull %7) #45
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @bucle_pool_free(ptr %hdr.i)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %skip_dtor.i, %do_release.i, %4, %1
  ret void
}

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i64 0, 2) i64 @buchar_variant_eq(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #14 {
  %3 = load i64, ptr %0, align 8, !tbaa !49
  %4 = load i64, ptr %1, align 8, !tbaa !49
  %5 = icmp eq i64 %3, %4
  br i1 %5, label %6, label %buchar_string_eq.exit

6:                                                ; preds = %2
  switch i64 %3, label %buchar_string_eq.exit [
    i64 0, label %7
    i64 1, label %13
    i64 2, label %19
    i64 3, label %31
  ]

7:                                                ; preds = %6
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %9 = load i64, ptr %8, align 8, !tbaa !51
  %10 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %11 = load i64, ptr %10, align 8, !tbaa !51
  %12 = icmp eq i64 %9, %11
  br label %buchar_string_eq.exit

13:                                               ; preds = %6
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %15 = load double, ptr %14, align 1
  %16 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %17 = load double, ptr %16, align 1
  %18 = fcmp oeq double %15, %17
  br label %buchar_string_eq.exit

19:                                               ; preds = %6
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %21 = load double, ptr %20, align 1
  %22 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %23 = load double, ptr %22, align 1
  %24 = fcmp oeq double %21, %23
  br i1 %24, label %25, label %buchar_string_eq.exit

25:                                               ; preds = %19
  %26 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %27 = load double, ptr %26, align 1
  %28 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %29 = load double, ptr %28, align 1
  %30 = fcmp oeq double %27, %29
  br label %buchar_string_eq.exit

31:                                               ; preds = %6
  %32 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %33 = load i64, ptr %32, align 8, !tbaa !51
  %34 = inttoptr i64 %33 to ptr
  %35 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %36 = load i64, ptr %35, align 8, !tbaa !51
  %37 = inttoptr i64 %36 to ptr
  %38 = load i64, ptr %34, align 8, !tbaa !52
  %39 = load i64, ptr %37, align 8, !tbaa !52
  %40 = icmp eq i64 %38, %39
  br i1 %40, label %41, label %buchar_string_eq.exit

41:                                               ; preds = %31
  %42 = getelementptr inbounds nuw i8, ptr %34, i64 16
  %43 = load ptr, ptr %42, align 8, !tbaa !44
  %44 = getelementptr inbounds nuw i8, ptr %37, i64 16
  %45 = load ptr, ptr %44, align 8, !tbaa !44
  %46 = tail call i32 @memcmp(ptr noundef %43, ptr noundef %45, i64 noundef %38)
  %47 = icmp eq i32 %46, 0
  br label %buchar_string_eq.exit

buchar_string_eq.exit:                            ; preds = %41, %31, %6, %19, %25, %2, %13, %7
  %.shrunk = phi i1 [ false, %6 ], [ %30, %25 ], [ %12, %7 ], [ %18, %13 ], [ false, %2 ], [ false, %19 ], [ %47, %41 ], [ false, %31 ]
  %48 = zext i1 %.shrunk to i64
  ret i64 %48
}

; Function Attrs: nofree nounwind uwtable
define dso_local noundef nonnull ptr @buchar_variant_typename(ptr noundef readonly captures(none) %0) local_unnamed_addr #7 {
  %2 = load i64, ptr %0, align 8, !tbaa !49
  %3 = icmp ult i64 %2, 4
  br i1 %3, label %4, label %7

4:                                                ; preds = %1
  %5 = getelementptr inbounds nuw ptr, ptr @switch.table.variant_type_name, i64 %2
  %6 = load ptr, ptr %5, align 8
  br label %7

7:                                                ; preds = %1, %4
  %8 = phi ptr [ %6, %4 ], [ @.str.7.78, %1 ]
  %9 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %8)
  %10 = tail call ptr @buchar_string_from_literal(ptr noundef nonnull %8, i64 noundef %9) #45
  ret ptr %10
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_variant_print_noeol(ptr noundef readonly captures(none) %0) local_unnamed_addr #7 {
  %2 = load i64, ptr %0, align 8, !tbaa !49
  switch i64 %2, label %25 [
    i64 0, label %3
    i64 1, label %7
    i64 2, label %11
    i64 3, label %18
  ]

3:                                                ; preds = %1
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %5 = load i64, ptr %4, align 8, !tbaa !51
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.169, i64 noundef %5) #45
  br label %26

7:                                                ; preds = %1
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %9 = load double, ptr %8, align 1
  %10 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %9) #45
  br label %26

11:                                               ; preds = %1
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %13 = load double, ptr %12, align 1
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %15 = load double, ptr %14, align 1
  %16 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %13) #45
  %17 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %15) #45
  %putchar.i = tail call i32 @putchar(i32 105)
  br label %26

18:                                               ; preds = %1
  %19 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %20 = load i64, ptr %19, align 8, !tbaa !51
  %21 = inttoptr i64 %20 to ptr
  %22 = getelementptr inbounds nuw i8, ptr %21, i64 16
  %23 = load ptr, ptr %22, align 8, !tbaa !44
  %24 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.168, ptr noundef %23) #45
  br label %26

25:                                               ; preds = %1
  tail call void @buchar_variant_type_error(i64 noundef %2, i64 noundef -1)
  unreachable

26:                                               ; preds = %18, %11, %7, %3
  ret void
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @buchar_variant_type_error(i64 noundef %0, i64 noundef %1) local_unnamed_addr #22 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.168, ptr noundef nonnull @.str.71) #45
  %4 = icmp ult i64 %0, 4
  br i1 %4, label %5, label %variant_type_name.exit

5:                                                ; preds = %2
  %6 = getelementptr inbounds nuw ptr, ptr @switch.table.variant_type_name, i64 %0
  %7 = load ptr, ptr %6, align 8
  br label %variant_type_name.exit

variant_type_name.exit:                           ; preds = %2, %5
  %8 = phi ptr [ %7, %5 ], [ @.str.7.78, %2 ]
  %9 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.168, ptr noundef nonnull %8) #45
  %10 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.168, ptr noundef nonnull @.str.1.72) #45
  %11 = icmp ult i64 %1, 4
  br i1 %11, label %12, label %variant_type_name.exit1

12:                                               ; preds = %variant_type_name.exit
  %13 = getelementptr inbounds nuw ptr, ptr @switch.table.variant_type_name, i64 %1
  %14 = load ptr, ptr %13, align 8
  br label %variant_type_name.exit1

variant_type_name.exit1:                          ; preds = %variant_type_name.exit, %12
  %15 = phi ptr [ %14, %12 ], [ @.str.7.78, %variant_type_name.exit ]
  %16 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.168, ptr noundef nonnull %15) #45
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.184)
  tail call void @exit(i32 noundef 1) #47
  unreachable
}

; Function Attrs: nounwind uwtable
define internal void @buchar_list_arc_destructor(ptr noundef readonly captures(none) %0) #21 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %3 = load ptr, ptr %2, align 8, !tbaa !53
  %4 = load ptr, ptr %0, align 8, !tbaa !58
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %6 = load i64, ptr %5, align 8, !tbaa !56
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %8 = load i64, ptr %7, align 8, !tbaa !59
  %.not.i = icmp ne ptr %3, null
  %9 = icmp sgt i64 %6, 0
  %or.cond.i = and i1 %.not.i, %9
  br i1 %or.cond.i, label %body.i, label %buchar_arc_elems_release_n.exit

body.i:                                           ; preds = %1, %body.i
  %j1.i = phi i64 [ %11, %body.i ], [ 0, %1 ]
  %10 = mul i64 %j1.i, %8
  %slot.i = getelementptr i8, ptr %4, i64 %10
  tail call void %3(i64 2, ptr %slot.i) #45
  %11 = add nuw nsw i64 %j1.i, 1
  %exitcond.not.i = icmp eq i64 %11, %6
  br i1 %exitcond.not.i, label %buchar_arc_elems_release_n.exit.loopexit, label %body.i

buchar_arc_elems_release_n.exit.loopexit:         ; preds = %body.i
  %.pre = load ptr, ptr %0, align 8, !tbaa !58
  br label %buchar_arc_elems_release_n.exit

buchar_arc_elems_release_n.exit:                  ; preds = %buchar_arc_elems_release_n.exit.loopexit, %1
  %12 = phi ptr [ %.pre, %buchar_arc_elems_release_n.exit.loopexit ], [ %4, %1 ]
  tail call void @bucle_pool_free(ptr noundef %12)
  ret void
}

; Function Attrs: mustprogress nofree nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local noalias noundef ptr @bucle_arc_alloc_zeroed(i32 noundef %0, i64 noundef %1) local_unnamed_addr #13 {
entry:
  %count = load i32, ptr @bucle_arc_count, align 4
  %2 = icmp eq i32 %0, 0
  %3 = icmp uge i32 %0, %count
  %4 = or i1 %2, %3
  %5 = icmp ugt i64 %1, 9223372036854775791
  %6 = or i1 %5, %4
  br i1 %6, label %common.ret, label %lookup

lookup:                                           ; preds = %entry
  %idx = sext i32 %0 to i64
  %slot = getelementptr inbounds ptr, ptr @bucle_arc_registry, i64 %idx
  %desc = load ptr, ptr %slot, align 8
  %7 = icmp eq ptr %desc, null
  br i1 %7, label %common.ret, label %alloc

alloc:                                            ; preds = %lookup
  %total = add nuw nsw i64 %1, 16
  %8 = icmp samesign ult i64 %1, 241
  br i1 %8, label %9, label %13

9:                                                ; preds = %alloc
  %10 = tail call ptr @bucle_pool_malloc(i64 noundef %total)
  %11 = icmp eq ptr %10, null
  br i1 %11, label %common.ret, label %12

12:                                               ; preds = %9
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 1 dereferenceable(1) %10, i8 0, i64 range(i64 0, 257) %total, i1 false)
  br label %init

13:                                               ; preds = %alloc
  %14 = add nuw i64 %1, 32
  %15 = tail call ptr @calloc(i64 noundef 1, i64 noundef range(i64 273, 0) %14) #48
  %16 = icmp eq ptr %15, null
  %17 = getelementptr inbounds nuw i8, ptr %15, i64 16
  br i1 %16, label %common.ret, label %init

common.ret:                                       ; preds = %13, %9, %entry, %lookup, %init
  %common.ret.op = phi ptr [ %payload, %init ], [ null, %entry ], [ null, %lookup ], [ null, %9 ], [ null, %13 ]
  ret ptr %common.ret.op

init:                                             ; preds = %12, %13
  %18 = phi ptr [ %17, %13 ], [ %10, %12 ]
  store i64 1, ptr %18, align 4
  %19 = getelementptr inbounds nuw i8, ptr %18, i64 8
  store i32 %0, ptr %19, align 4
  %payload = getelementptr i8, ptr %18, i64 16
  br label %common.ret
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare { i64, i1 } @llvm.umul.with.overflow.i64(i64, i64) #8

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @calloc(i64 noundef, i64 noundef) local_unnamed_addr #23

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i64 @bucle_arc_refcount(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #24 {
entry:
  %1 = icmp eq ptr %0, null
  br i1 %1, label %common.ret, label %read

common.ret:                                       ; preds = %entry, %read
  %common.ret.op = phi i64 [ %2, %read ], [ 0, %entry ]
  ret i64 %common.ret.op

read:                                             ; preds = %entry
  %hdr = getelementptr i8, ptr %0, i64 -16
  %2 = load i64, ptr %hdr, align 4
  br label %common.ret
}

; Function Attrs: nofree nounwind uwtable
define dso_local nonnull ptr @buchar_list_new(i64 noundef %0) local_unnamed_addr #12 {
  %2 = load i32, ptr @kBucharListTypeId, align 4, !tbaa !31
  %3 = icmp eq i32 %2, 0
  %count.i2.pre = load i32, ptr @bucle_arc_count, align 4
  br i1 %3, label %4, label %8

4:                                                ; preds = %1
  %5 = icmp ugt i32 %count.i2.pre, 63
  br i1 %5, label %registry_full.i, label %bucle_arc_register_type.exit

registry_full.i:                                  ; preds = %4
  %6 = sext i32 %count.i2.pre to i64
  tail call void @bucle_rt_extent_error(ptr nonnull @.bucle_arc_site, i64 %6)
  unreachable

bucle_arc_register_type.exit:                     ; preds = %4
  %idx.i = zext nneg i32 %count.i2.pre to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  store ptr @kBucharListDesc, ptr %slot.i, align 8
  %7 = add nuw nsw i32 %count.i2.pre, 1
  store i32 %7, ptr @bucle_arc_count, align 4
  store i32 %count.i2.pre, ptr @kBucharListTypeId, align 4, !tbaa !31
  br label %8

8:                                                ; preds = %1, %bucle_arc_register_type.exit
  %count.i2 = phi i32 [ %count.i2.pre, %1 ], [ %7, %bucle_arc_register_type.exit ]
  %9 = phi i32 [ %2, %1 ], [ %count.i2.pre, %bucle_arc_register_type.exit ]
  %10 = icmp eq i32 %9, 0
  %11 = icmp uge i32 %9, %count.i2
  %12 = or i1 %10, %11
  br i1 %12, label %bucle_arc_alloc.exit.thread, label %lookup.i

lookup.i:                                         ; preds = %8
  %idx.i3 = sext i32 %9 to i64
  %slot.i4 = getelementptr inbounds ptr, ptr @bucle_arc_registry, i64 %idx.i3
  %desc.i = load ptr, ptr %slot.i4, align 8
  %13 = icmp eq ptr %desc.i, null
  br i1 %13, label %bucle_arc_alloc.exit.thread, label %alloc.i

alloc.i:                                          ; preds = %lookup.i
  %szp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 8
  %psize.i = load i64, ptr %szp.i, align 4
  %total.i = add i64 %psize.i, 16
  %hdr.i = tail call ptr @bucle_pool_malloc(i64 %total.i)
  %14 = icmp eq ptr %hdr.i, null
  br i1 %14, label %bucle_arc_alloc.exit.thread, label %bucle_arc_alloc.exit

bucle_arc_alloc.exit:                             ; preds = %alloc.i
  store i64 1, ptr %hdr.i, align 4
  %15 = getelementptr inbounds nuw i8, ptr %hdr.i, i64 8
  store i32 %9, ptr %15, align 4
  %16 = getelementptr inbounds nuw i8, ptr %hdr.i, i64 12
  store i32 0, ptr %16, align 4
  %payload.i = getelementptr i8, ptr %hdr.i, i64 16
  %17 = icmp eq ptr %payload.i, null
  br i1 %17, label %bucle_arc_alloc.exit.thread, label %18

bucle_arc_alloc.exit.thread:                      ; preds = %8, %lookup.i, %alloc.i, %bucle_arc_alloc.exit
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.7.101) #45
  unreachable

18:                                               ; preds = %bucle_arc_alloc.exit
  %19 = getelementptr i8, ptr %hdr.i, i64 40
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %payload.i, i8 0, i64 24, i1 false)
  store i64 %0, ptr %19, align 8, !tbaa !59
  %20 = getelementptr i8, ptr %hdr.i, i64 48
  store ptr null, ptr %20, align 8, !tbaa !53
  ret ptr %payload.i
}

; Function Attrs: mustprogress nofree nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local noalias ptr @bucle_arc_alloc(i32 noundef %0) local_unnamed_addr #13 {
entry:
  %count = load i32, ptr @bucle_arc_count, align 4
  %1 = icmp eq i32 %0, 0
  %2 = icmp uge i32 %0, %count
  %3 = or i1 %1, %2
  br i1 %3, label %common.ret, label %lookup

lookup:                                           ; preds = %entry
  %idx = sext i32 %0 to i64
  %slot = getelementptr inbounds ptr, ptr @bucle_arc_registry, i64 %idx
  %desc = load ptr, ptr %slot, align 8
  %4 = icmp eq ptr %desc, null
  br i1 %4, label %common.ret, label %alloc

alloc:                                            ; preds = %lookup
  %szp = getelementptr inbounds nuw i8, ptr %desc, i64 8
  %psize = load i64, ptr %szp, align 4
  %total = add i64 %psize, 16
  %hdr = tail call ptr @bucle_pool_malloc(i64 %total)
  %5 = icmp eq ptr %hdr, null
  br i1 %5, label %common.ret, label %init

common.ret:                                       ; preds = %entry, %lookup, %alloc, %init
  %common.ret.op = phi ptr [ %payload, %init ], [ null, %alloc ], [ null, %lookup ], [ null, %entry ]
  ret ptr %common.ret.op

init:                                             ; preds = %alloc
  store i64 1, ptr %hdr, align 4
  %6 = getelementptr inbounds nuw i8, ptr %hdr, i64 8
  store i32 %0, ptr %6, align 4
  %7 = getelementptr inbounds nuw i8, ptr %hdr, i64 12
  store i32 0, ptr %7, align 4
  %payload = getelementptr i8, ptr %hdr, i64 16
  br label %common.ret
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i64 @buchar_list_len(ptr noundef readonly captures(none) %0) local_unnamed_addr #25 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %3 = load i64, ptr %2, align 8, !tbaa !56
  ret i64 %3
}

; Function Attrs: cold noinline nounwind optsize uwtable
define internal fastcc void @list_grow(ptr noundef captures(none) %0, i64 noundef %1) unnamed_addr #26 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %4 = load i64, ptr %3, align 8, !tbaa !57
  %5 = tail call i64 @llvm.smax.i64(i64 %4, i64 4)
  br label %6

6:                                                ; preds = %6, %2
  %7 = phi i64 [ %5, %2 ], [ %9, %6 ]
  %8 = icmp slt i64 %7, %1
  %9 = shl i64 %7, 1
  br i1 %8, label %6, label %10, !llvm.loop !62

10:                                               ; preds = %6
  %11 = load ptr, ptr %0, align 8, !tbaa !58
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %13 = load i64, ptr %12, align 8, !tbaa !59
  %14 = icmp slt i64 %7, 0
  br i1 %14, label %15, label %16

15:                                               ; preds = %10
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.23.117, i64 noundef %7) #45
  unreachable

16:                                               ; preds = %10
  %17 = icmp eq i64 %13, 0
  br i1 %17, label %22, label %18

18:                                               ; preds = %16
  %19 = tail call { i64, i1 } @llvm.umul.with.overflow.i64(i64 %13, i64 %7)
  %20 = extractvalue { i64, i1 } %19, 1
  br i1 %20, label %21, label %22

21:                                               ; preds = %18
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.23.117, i64 noundef %7) #45
  unreachable

22:                                               ; preds = %18, %16
  %23 = mul i64 %13, %7
  %24 = tail call i64 @llvm.umax.i64(i64 %23, i64 1)
  %25 = tail call ptr @bucle_pool_realloc(ptr noundef %11, i64 noundef %24) #49
  %26 = icmp eq ptr %25, null
  br i1 %26, label %27, label %28

27:                                               ; preds = %22
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.23.117) #45
  unreachable

28:                                               ; preds = %22
  store ptr %25, ptr %0, align 8, !tbaa !58
  store i64 %7, ptr %3, align 8, !tbaa !57
  ret void
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define internal fastcc void @buchar_list_oob(i64 noundef %0, i64 noundef %1) unnamed_addr #22 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.168, ptr noundef nonnull @.str.8.102) #45
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.169, i64 noundef %0) #45
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.168, ptr noundef nonnull @.str.3.97) #45
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.169, i64 noundef %1) #45
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.183)
  tail call void @exit(i32 noundef 1) #47
  unreachable
}

; Function Attrs: nofree nounwind uwtable
define dso_local ptr @buchar_list_addr(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #7 {
  %3 = icmp sgt i64 %1, -1
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %5 = load i64, ptr %4, align 8, !tbaa !56
  %6 = icmp slt i64 %1, %5
  %7 = select i1 %3, i1 %6, i1 false
  br i1 %7, label %9, label %8

8:                                                ; preds = %2
  tail call fastcc void @buchar_list_oob(i64 noundef %1, i64 noundef %5)
  unreachable

9:                                                ; preds = %2
  %10 = load ptr, ptr %0, align 8, !tbaa !58
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %12 = load i64, ptr %11, align 8, !tbaa !59
  %13 = mul i64 %12, %1
  %14 = getelementptr inbounds i8, ptr %10, i64 %13
  ret ptr %14
}

; Function Attrs: nounwind uwtable
define dso_local void @buchar_list_append(ptr noundef captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #21 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %4 = load i64, ptr %3, align 8, !tbaa !56
  %5 = add i64 %4, 1
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %7 = load i64, ptr %6, align 8, !tbaa !57
  %8 = icmp slt i64 %7, %5
  br i1 %8, label %9, label %10

9:                                                ; preds = %2
  tail call fastcc void @list_grow(ptr noundef nonnull %0, i64 noundef %5) #46
  br label %10

10:                                               ; preds = %2, %9
  %11 = load ptr, ptr %0, align 8, !tbaa !58
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %13 = load i64, ptr %12, align 8, !tbaa !59
  %14 = mul i64 %13, %4
  %15 = getelementptr inbounds i8, ptr %11, i64 %14
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %15, ptr align 1 %1, i64 %13, i1 false)
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %17 = load ptr, ptr %16, align 8, !tbaa !53
  %.not.i = icmp eq ptr %17, null
  br i1 %.not.i, label %buchar_arc_elem_copyin.exit, label %do.i

do.i:                                             ; preds = %10
  tail call void %17(i64 0, ptr %15) #45
  br label %buchar_arc_elem_copyin.exit

buchar_arc_elem_copyin.exit:                      ; preds = %10, %do.i
  store i64 %5, ptr %3, align 8, !tbaa !56
  ret void
}

; Function Attrs: nounwind uwtable
define dso_local void @buchar_list_remove_variant(ptr noundef captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #21 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %4 = load i64, ptr %3, align 8, !tbaa !56
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %6 = load i64, ptr %5, align 8, !tbaa !59
  %7 = load ptr, ptr %0, align 8, !tbaa !58
  %8 = icmp sgt i64 %4, 0
  br i1 %8, label %.preheader, label %.loopexit

.preheader:                                       ; preds = %2
  %9 = load i64, ptr %1, align 8, !tbaa !49
  %10 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %11 = getelementptr inbounds nuw i8, ptr %1, i64 16
  br label %12

12:                                               ; preds = %.preheader, %buchar_variant_eq.exit.thread
  %13 = phi i64 [ %63, %buchar_variant_eq.exit.thread ], [ 0, %.preheader ]
  %14 = mul i64 %13, %6
  %15 = getelementptr inbounds i8, ptr %7, i64 %14
  %16 = load i64, ptr %15, align 8, !tbaa !49
  %17 = icmp eq i64 %16, %9
  br i1 %17, label %18, label %buchar_variant_eq.exit.thread

18:                                               ; preds = %12
  switch i64 %9, label %buchar_variant_eq.exit.thread [
    i64 0, label %19
    i64 1, label %24
    i64 2, label %29
    i64 3, label %39
  ]

19:                                               ; preds = %18
  %20 = getelementptr inbounds nuw i8, ptr %15, i64 8
  %21 = load i64, ptr %20, align 8, !tbaa !51
  %22 = load i64, ptr %10, align 8, !tbaa !51
  %23 = icmp eq i64 %21, %22
  br label %buchar_variant_eq.exit

24:                                               ; preds = %18
  %25 = getelementptr inbounds nuw i8, ptr %15, i64 8
  %26 = load double, ptr %25, align 1
  %27 = load double, ptr %10, align 1
  %28 = fcmp oeq double %26, %27
  br label %buchar_variant_eq.exit

29:                                               ; preds = %18
  %30 = getelementptr inbounds nuw i8, ptr %15, i64 8
  %31 = load double, ptr %30, align 1
  %32 = load double, ptr %10, align 1
  %33 = fcmp oeq double %31, %32
  br i1 %33, label %34, label %buchar_variant_eq.exit.thread

34:                                               ; preds = %29
  %35 = getelementptr inbounds nuw i8, ptr %15, i64 16
  %36 = load double, ptr %35, align 1
  %37 = load double, ptr %11, align 1
  %38 = fcmp oeq double %36, %37
  br label %buchar_variant_eq.exit

39:                                               ; preds = %18
  %40 = getelementptr inbounds nuw i8, ptr %15, i64 8
  %41 = load i64, ptr %40, align 8, !tbaa !51
  %42 = inttoptr i64 %41 to ptr
  %43 = load i64, ptr %10, align 8, !tbaa !51
  %44 = inttoptr i64 %43 to ptr
  %45 = load i64, ptr %42, align 8, !tbaa !52
  %46 = load i64, ptr %44, align 8, !tbaa !52
  %47 = icmp eq i64 %45, %46
  br i1 %47, label %48, label %buchar_variant_eq.exit.thread

48:                                               ; preds = %39
  %49 = getelementptr inbounds nuw i8, ptr %42, i64 16
  %50 = load ptr, ptr %49, align 8, !tbaa !44
  %51 = getelementptr inbounds nuw i8, ptr %44, i64 16
  %52 = load ptr, ptr %51, align 8, !tbaa !44
  %53 = tail call i32 @memcmp(ptr noundef %50, ptr noundef %52, i64 noundef %45)
  %54 = icmp eq i32 %53, 0
  br label %buchar_variant_eq.exit

buchar_variant_eq.exit:                           ; preds = %19, %24, %34, %48
  %.shrunk.i = phi i1 [ %54, %48 ], [ %38, %34 ], [ %23, %19 ], [ %28, %24 ]
  br i1 %.shrunk.i, label %55, label %buchar_variant_eq.exit.thread

55:                                               ; preds = %buchar_variant_eq.exit
  %56 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %57 = load ptr, ptr %56, align 8, !tbaa !53
  %.not.i = icmp eq ptr %57, null
  br i1 %.not.i, label %buchar_arc_elem_release.exit, label %do.i

do.i:                                             ; preds = %55
  tail call void %57(i64 2, ptr nonnull %15) #45
  br label %buchar_arc_elem_release.exit

buchar_arc_elem_release.exit:                     ; preds = %55, %do.i
  %58 = getelementptr inbounds i8, ptr %15, i64 %6
  %59 = xor i64 %13, -1
  %60 = add nsw i64 %4, %59
  %61 = mul i64 %60, %6
  tail call void @llvm.memmove.p0.p0.i64(ptr nonnull align 1 %15, ptr nonnull align 1 %58, i64 %61, i1 false)
  %62 = add nsw i64 %4, -1
  store i64 %62, ptr %3, align 8, !tbaa !56
  br label %.loopexit

buchar_variant_eq.exit.thread:                    ; preds = %39, %29, %12, %18, %buchar_variant_eq.exit
  %63 = add nuw nsw i64 %13, 1
  %64 = icmp eq i64 %63, %4
  br i1 %64, label %.loopexit, label %12, !llvm.loop !67

.loopexit:                                        ; preds = %buchar_variant_eq.exit.thread, %2, %buchar_arc_elem_release.exit
  ret void
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: write) uwtable
define dso_local void @buchar_list_mark_witness(ptr noundef writeonly captures(none) initializes((32, 40)) %0, ptr noundef %1) local_unnamed_addr #27 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 32
  store ptr %1, ptr %3, align 8, !tbaa !53
  ret void
}

; Function Attrs: mustprogress nofree noinline norecurse nounwind memory(read, inaccessiblemem: readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local double @bucle_libm_sin(double noundef %0) local_unnamed_addr #28 {
  %2 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %3 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %4 = alloca %"struct.bucle_libm_rt::math::range_reduction_double_internal::LargeRangeReduction", align 8
  %5 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %6 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %7 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %8 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %9 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %10 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %11 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %12 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %11)
  call void @llvm.lifetime.start.p0(ptr nonnull %12)
  %13 = bitcast double %0 to i64
  %14 = lshr i64 %13, 52
  %15 = trunc nuw nsw i64 %14 to i16
  %16 = and i16 %15, 2047
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #45
  %17 = getelementptr inbounds nuw i8, ptr %4, i64 8
  %18 = icmp samesign ult i16 %16, 1039
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(48) %4, i8 0, i64 48, i1 false)
  br i1 %18, label %19, label %39

19:                                               ; preds = %1
  %20 = icmp samesign ult i16 %16, 1016
  br i1 %20, label %21, label %29

21:                                               ; preds = %19
  %22 = icmp samesign ult i16 %16, 997
  br i1 %22, label %23, label %96

23:                                               ; preds = %21
  %24 = fcmp oeq double %0, 0.000000e+00
  br i1 %24, label %25, label %27

25:                                               ; preds = %23
  %26 = fadd double %0, %0
  br label %186

27:                                               ; preds = %23
  %28 = tail call noundef double @llvm.fma.f64(double %0, double 0xBC90000000000000, double %0)
  br label %186

29:                                               ; preds = %19
  %30 = fmul double %0, 0x40445F306DC9C883
  %31 = tail call noundef double @llvm.roundeven.f64(double %30)
  %32 = tail call noundef double @llvm.fma.f64(double %31, double 0xBF9921FB54400000, double %0)
  %33 = tail call noundef double @llvm.fma.f64(double %31, double 0xBD70B4611A600000, double %32)
  %34 = fsub double %32, %33
  %35 = tail call noundef double @llvm.fma.f64(double %31, double 0xBD70B4611A600000, double %34)
  %36 = tail call noundef double @llvm.fma.f64(double %31, double 0xBB43198A2E037073, double %35)
  %37 = fptosi double %31 to i64
  %38 = trunc i64 %37 to i32
  br label %96

39:                                               ; preds = %1
  %40 = icmp eq i16 %16, 2047
  br i1 %40, label %186, label %41

41:                                               ; preds = %39
  %42 = trunc nuw nsw i64 %14 to i32
  %43 = and i32 %42, 2047
  %44 = add nsw i32 %43, -1085
  %45 = ashr i32 %44, 4
  %46 = add nsw i32 %45, 3
  store i32 %46, ptr %4, align 8, !tbaa !68
  %47 = and i32 %44, 15
  %48 = add nuw nsw i32 %47, 1085
  %49 = zext nneg i32 %48 to i64
  %50 = shl nuw nsw i64 %49, 52
  %51 = and i64 %13, -9218868437227405313
  %52 = or disjoint i64 %50, %51
  %53 = bitcast i64 %52 to double
  store i64 %52, ptr %17, align 8, !tbaa !72
  %54 = zext i32 %46 to i64
  %55 = getelementptr inbounds nuw [4 x double], ptr @_ZN13bucle_libm_rt4math31range_reduction_double_internalL24ONE_TWENTY_EIGHT_OVER_PIE, i64 %54
  %56 = load double, ptr %55, align 16, !tbaa !73
  %57 = fneg double %53
  %58 = fmul double %56, %57
  %59 = tail call noundef double @llvm.fma.f64(double %53, double %56, double %58)
  %60 = getelementptr inbounds nuw i8, ptr %55, i64 8
  %61 = load double, ptr %60, align 8, !tbaa !73
  %62 = fmul double %61, %53
  %63 = fneg double %62
  %64 = tail call noundef double @llvm.fma.f64(double %53, double %61, double %63)
  %65 = getelementptr inbounds nuw i8, ptr %55, i64 16
  %66 = load double, ptr %65, align 16, !tbaa !73
  %67 = fmul double %66, %53
  %68 = fneg double %67
  %69 = tail call noundef double @llvm.fma.f64(double %53, double %66, double %68)
  %70 = fadd double %59, %62
  %71 = tail call noundef double @llvm.roundeven.f64(double %70)
  %72 = fsub double %59, %71
  %73 = fadd double %62, %72
  %74 = getelementptr inbounds nuw i8, ptr %4, i64 16
  store double %73, ptr %74, align 8, !tbaa !74
  %75 = fadd double %64, %67
  %76 = fsub double %75, %64
  %77 = fsub double %67, %76
  %78 = getelementptr inbounds nuw i8, ptr %4, i64 32
  store double %77, ptr %78, align 8, !tbaa !73
  %79 = getelementptr inbounds nuw i8, ptr %4, i64 40
  store double %75, ptr %79, align 8, !tbaa !73
  %80 = getelementptr inbounds nuw i8, ptr %4, i64 24
  store double %69, ptr %80, align 8, !tbaa !75
  %81 = getelementptr inbounds nuw i8, ptr %55, i64 24
  %82 = load double, ptr %81, align 8, !tbaa !73
  %83 = tail call noundef double @llvm.fma.f64(double %53, double %82, double %69)
  %84 = fadd double %75, %73
  %85 = fsub double %84, %73
  %86 = fsub double %75, %85
  %87 = fadd double %77, %83
  %88 = fadd double %87, %86
  %89 = fmul double %84, 0x3F9921FB54442D18
  %90 = fneg double %89
  %91 = tail call noundef double @llvm.fma.f64(double %84, double 0x3F9921FB54442D18, double %90)
  %92 = tail call noundef double @llvm.fma.f64(double %84, double 0x3C31A62633145C07, double %91)
  %93 = tail call noundef double @llvm.fma.f64(double %88, double 0x3F9921FB54442D18, double %92)
  %94 = fptosi double %71 to i64
  %95 = trunc i64 %94 to i32
  br label %96

96:                                               ; preds = %41, %29, %21
  %97 = phi double [ %89, %41 ], [ %33, %29 ], [ %0, %21 ]
  %98 = phi double [ %93, %41 ], [ %36, %29 ], [ 0.000000e+00, %21 ]
  %99 = phi i32 [ %95, %41 ], [ %38, %29 ], [ 0, %21 ]
  %100 = fmul double %97, %97
  %101 = tail call noundef double @llvm.fma.f64(double %100, double 0x3FA5555555555555, double -5.000000e-01)
  %102 = tail call noundef double @llvm.fma.f64(double %100, double %101, double 1.000000e+00)
  %103 = fmul double %98, %102
  %104 = fmul double %97, -5.000000e-01
  %105 = tail call noundef double @llvm.fma.f64(double %97, double %104, double 1.000000e+00)
  %106 = fsub double 1.000000e+00, %105
  %107 = tail call noundef double @llvm.fma.f64(double %97, double %104, double %106)
  %108 = tail call noundef double @llvm.fma.f64(double %100, double 0x3FC5555555555555, double -1.000000e+00)
  %109 = fmul double %97, %98
  %110 = tail call noundef double @llvm.fma.f64(double %109, double %108, double %107)
  %111 = and i32 %99, 255
  %112 = zext nneg i32 %111 to i64
  %113 = getelementptr inbounds nuw { double, double }, ptr @_ZN13bucle_libm_rt4math31range_reduction_double_internal17SIN_K_PI_OVER_128E, i64 %112
  %114 = add i32 %99, 64
  %115 = and i32 %114, 255
  %116 = zext nneg i32 %115 to i64
  %117 = getelementptr inbounds nuw { double, double }, ptr @_ZN13bucle_libm_rt4math31range_reduction_double_internal17SIN_K_PI_OVER_128E, i64 %116
  %118 = insertelement <2 x double> poison, double %100, i64 0
  %119 = shufflevector <2 x double> %118, <2 x double> poison, <2 x i32> zeroinitializer
  %120 = tail call <2 x double> @llvm.fma.v2f64(<2 x double> %119, <2 x double> <double 0xBF2A01A01A01A01A, double 0x3EFA01A01A01A01A>, <2 x double> <double 0x3F81111111111111, double 0xBF56C16C16C16C17>)
  %121 = insertelement <2 x double> %119, double %97, i64 0
  %122 = fmul <2 x double> %119, %121
  %123 = tail call <2 x double> @llvm.fma.v2f64(<2 x double> %119, <2 x double> %120, <2 x double> <double 0xBFC5555555555555, double 0x3FA5555555555555>)
  %124 = insertelement <2 x double> poison, double %103, i64 0
  %125 = insertelement <2 x double> %124, double %110, i64 1
  %126 = tail call <2 x double> @llvm.fma.v2f64(<2 x double> %122, <2 x double> %123, <2 x double> %125)
  %127 = insertelement <2 x double> %121, double %105, i64 1
  %128 = fadd <2 x double> %127, %126
  %129 = fsub <2 x double> %128, %127
  %130 = fsub <2 x double> %126, %129
  %131 = extractelement <2 x double> %122, i64 0
  %132 = tail call double @llvm.fabs.f64(double %131)
  %133 = tail call noundef double @llvm.fma.f64(double %132, double 0x3CC0000000000000, double 0x3960000000000000)
  %134 = load <2 x double>, ptr %113, align 16, !tbaa !73
  %135 = load <2 x double>, ptr %117, align 16, !tbaa !73
  %136 = shufflevector <2 x double> %135, <2 x double> %134, <2 x i32> <i32 1, i32 3>
  %137 = fmul <2 x double> %136, %128
  %138 = fneg <2 x double> %137
  %139 = tail call <2 x double> @llvm.fma.v2f64(<2 x double> %128, <2 x double> %136, <2 x double> %138)
  %140 = shufflevector <2 x double> %135, <2 x double> %134, <2 x i32> <i32 0, i32 2>
  %141 = tail call <2 x double> @llvm.fma.v2f64(<2 x double> %128, <2 x double> %140, <2 x double> %139)
  %142 = tail call <2 x double> @llvm.fma.v2f64(<2 x double> %130, <2 x double> %136, <2 x double> %141)
  %143 = extractelement <2 x double> %137, i64 0
  %144 = extractelement <2 x double> %137, i64 1
  %145 = fadd double %143, %144
  %146 = fsub double %145, %144
  %147 = fsub double %145, %146
  %148 = fsub double %143, %146
  %149 = fsub double %144, %147
  %150 = fadd double %148, %149
  %151 = shufflevector <2 x double> %142, <2 x double> poison, <2 x i32> <i32 1, i32 poison>
  %152 = fadd <2 x double> %142, %151
  %153 = extractelement <2 x double> %152, i64 0
  %154 = fadd double %153, %150
  %155 = fadd double %133, %154
  %156 = fsub double %154, %133
  %157 = fadd double %145, %155
  %158 = fadd double %145, %156
  %159 = fcmp oeq double %157, %158
  br i1 %159, label %186, label %160

160:                                              ; preds = %96
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #45
  store i8 0, ptr %5, align 8, !tbaa !76
  %161 = getelementptr inbounds nuw i8, ptr %5, i64 4
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 4 dereferenceable(20) %161, i8 0, i64 20, i1 false)
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #45
  %162 = getelementptr inbounds nuw i8, ptr %6, i64 4
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 4 dereferenceable(20) %162, i8 0, i64 20, i1 false)
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #45
  %163 = getelementptr inbounds nuw i8, ptr %7, i64 4
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 4 dereferenceable(20) %163, i8 0, i64 20, i1 false)
  br i1 %18, label %164, label %165

164:                                              ; preds = %160
  call fastcc void @_ZN13bucle_libm_rt4math31range_reduction_double_internalL26range_reduction_small_f128Ed(ptr dead_on_unwind writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %5, double noundef %0)
  br label %166

165:                                              ; preds = %160
  call fastcc void @_ZNK13bucle_libm_rt4math31range_reduction_double_internal19LargeRangeReduction8accurateEv(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %5, ptr noundef nonnull align 8 dereferenceable(48) %4)
  br label %166

166:                                              ; preds = %165, %164
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #45
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %2, ptr noundef nonnull align 8 dereferenceable(24) %5, ptr noundef nonnull align 8 dereferenceable(24) %5)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #45
  call fastcc void @_ZN13bucle_libm_rt6fputilL8polyevalINS0_11DyadicFloatILy128EEEJS3_S3_S3_S3_S3_S3_EEENS_3cpp9enable_ifIXgtstT_Ly8EES6_E4typeERKS6_SA_DpRKT0_(ptr dead_on_unwind writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %3, ptr noundef nonnull align 8 dereferenceable(24) %2, ptr noundef nonnull align 8 dereferenceable(24) @__const._ZN13bucle_libm_rt4math20sincos_eval_internal11sincos_evalERKNS_6fputil11DyadicFloatILy128EEERS4_S7_.SIN_COEFFS, ptr noundef nonnull align 8 dereferenceable(24) getelementptr inbounds nuw (i8, ptr @__const._ZN13bucle_libm_rt4math20sincos_eval_internal11sincos_evalERKNS_6fputil11DyadicFloatILy128EEERS4_S7_.SIN_COEFFS, i64 24), ptr noundef nonnull align 8 dereferenceable(24) getelementptr inbounds nuw (i8, ptr @__const._ZN13bucle_libm_rt4math20sincos_eval_internal11sincos_evalERKNS_6fputil11DyadicFloatILy128EEERS4_S7_.SIN_COEFFS, i64 48), ptr noundef nonnull align 8 dereferenceable(24) getelementptr inbounds nuw (i8, ptr @__const._ZN13bucle_libm_rt4math20sincos_eval_internal11sincos_evalERKNS_6fputil11DyadicFloatILy128EEERS4_S7_.SIN_COEFFS, i64 72), ptr noundef nonnull align 8 dereferenceable(24) getelementptr inbounds nuw (i8, ptr @__const._ZN13bucle_libm_rt4math20sincos_eval_internal11sincos_evalERKNS_6fputil11DyadicFloatILy128EEERS4_S7_.SIN_COEFFS, i64 96), ptr noundef nonnull align 8 dereferenceable(24) getelementptr inbounds nuw (i8, ptr @__const._ZN13bucle_libm_rt4math20sincos_eval_internal11sincos_evalERKNS_6fputil11DyadicFloatILy128EEERS4_S7_.SIN_COEFFS, i64 120), ptr noundef nonnull align 8 dereferenceable(24) getelementptr inbounds nuw (i8, ptr @__const._ZN13bucle_libm_rt4math20sincos_eval_internal11sincos_evalERKNS_6fputil11DyadicFloatILy128EEERS4_S7_.SIN_COEFFS, i64 144))
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %6, ptr noundef nonnull align 8 dereferenceable(24) %5, ptr noundef nonnull align 8 dereferenceable(24) %3)
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #45
  call fastcc void @_ZN13bucle_libm_rt6fputilL8polyevalINS0_11DyadicFloatILy128EEEJS3_S3_S3_S3_S3_S3_EEENS_3cpp9enable_ifIXgtstT_Ly8EES6_E4typeERKS6_SA_DpRKT0_(ptr dead_on_unwind writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %7, ptr noundef nonnull align 8 dereferenceable(24) %2, ptr noundef nonnull align 8 dereferenceable(24) @__const._ZN13bucle_libm_rt4math20sincos_eval_internal11sincos_evalERKNS_6fputil11DyadicFloatILy128EEERS4_S7_.COS_COEFFS, ptr noundef nonnull align 8 dereferenceable(24) getelementptr inbounds nuw (i8, ptr @__const._ZN13bucle_libm_rt4math20sincos_eval_internal11sincos_evalERKNS_6fputil11DyadicFloatILy128EEERS4_S7_.COS_COEFFS, i64 24), ptr noundef nonnull align 8 dereferenceable(24) getelementptr inbounds nuw (i8, ptr @__const._ZN13bucle_libm_rt4math20sincos_eval_internal11sincos_evalERKNS_6fputil11DyadicFloatILy128EEERS4_S7_.COS_COEFFS, i64 48), ptr noundef nonnull align 8 dereferenceable(24) getelementptr inbounds nuw (i8, ptr @__const._ZN13bucle_libm_rt4math20sincos_eval_internal11sincos_evalERKNS_6fputil11DyadicFloatILy128EEERS4_S7_.COS_COEFFS, i64 72), ptr noundef nonnull align 8 dereferenceable(24) getelementptr inbounds nuw (i8, ptr @__const._ZN13bucle_libm_rt4math20sincos_eval_internal11sincos_evalERKNS_6fputil11DyadicFloatILy128EEERS4_S7_.COS_COEFFS, i64 96), ptr noundef nonnull align 8 dereferenceable(24) getelementptr inbounds nuw (i8, ptr @__const._ZN13bucle_libm_rt4math20sincos_eval_internal11sincos_evalERKNS_6fputil11DyadicFloatILy128EEERS4_S7_.COS_COEFFS, i64 120), ptr noundef nonnull align 8 dereferenceable(24) getelementptr inbounds nuw (i8, ptr @__const._ZN13bucle_libm_rt4math20sincos_eval_internal11sincos_evalERKNS_6fputil11DyadicFloatILy128EEERS4_S7_.COS_COEFFS, i64 144))
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #45
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #45
  %167 = and i32 %99, 64
  %168 = icmp eq i32 %167, 0
  %169 = and i32 %99, 63
  %170 = sub nuw nsw i32 64, %169
  %171 = select i1 %168, i32 %169, i32 %170
  %172 = zext nneg i32 %171 to i64
  %173 = getelementptr inbounds nuw %"struct.bucle_libm_rt::fputil::DyadicFloat", ptr @_ZN13bucle_libm_rt4math31range_reduction_double_internalL22SIN_K_PI_OVER_128_F128E, i64 %172
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %8, ptr noundef nonnull align 8 dereferenceable(24) %173, i64 24, i1 false), !tbaa.struct !78
  %174 = and i32 %99, 128
  %175 = icmp eq i32 %174, 0
  br i1 %175, label %177, label %176

176:                                              ; preds = %166
  store i8 1, ptr %8, align 8, !tbaa !76, !alias.scope !80
  br label %177

177:                                              ; preds = %176, %166
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #45
  %178 = select i1 %168, i32 %170, i32 %169
  %179 = zext nneg i32 %178 to i64
  %180 = getelementptr inbounds nuw %"struct.bucle_libm_rt::fputil::DyadicFloat", ptr @_ZN13bucle_libm_rt4math31range_reduction_double_internalL22SIN_K_PI_OVER_128_F128E, i64 %179
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %9, ptr noundef nonnull align 8 dereferenceable(24) %180, i64 24, i1 false), !tbaa.struct !78
  %181 = and i32 %114, 128
  %182 = icmp eq i32 %181, 0
  br i1 %182, label %184, label %183

183:                                              ; preds = %177
  store i8 1, ptr %9, align 8, !tbaa !76, !alias.scope !83
  br label %184

184:                                              ; preds = %183, %177
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #45
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %11, ptr noundef nonnull align 8 dereferenceable(24) %8, ptr noundef nonnull align 8 dereferenceable(24) %7)
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %12, ptr noundef nonnull align 8 dereferenceable(24) %9, ptr noundef nonnull align 8 dereferenceable(24) %6)
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %10, ptr dead_on_return noundef nonnull %11, ptr dead_on_return noundef nonnull %12)
  %185 = call fastcc noundef double @_ZNK13bucle_libm_rt6fputil11DyadicFloatILy128EE7fast_asIdLb0EvEET_v(ptr noundef nonnull align 8 dereferenceable(24) %10)
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #45
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #45
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #45
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #45
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #45
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #45
  br label %186

186:                                              ; preds = %25, %27, %39, %96, %184
  %187 = phi double [ %26, %25 ], [ %28, %27 ], [ %157, %96 ], [ %185, %184 ], [ 0x7FF8000000000000, %39 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #45
  call void @llvm.lifetime.end.p0(ptr nonnull %11)
  call void @llvm.lifetime.end.p0(ptr nonnull %12)
  ret double %187
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.fma.f64(double, double, double) #8

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.roundeven.f64(double) #8

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare <2 x double> @llvm.fma.v2f64(<2 x double>, <2 x double>, <2 x double>) #8

; Function Attrs: inlinehint mustprogress nofree norecurse nosync nounwind willreturn memory(read, argmem: readwrite, inaccessiblemem: write, target_mem0: none, target_mem1: none) uwtable
define internal fastcc void @_ZN13bucle_libm_rt4math31range_reduction_double_internalL26range_reduction_small_f128Ed(ptr dead_on_unwind noalias nonnull writable writeonly sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 captures(none) initializes((0, 1), (4, 24)) %0, double noundef %1) unnamed_addr #29 {
  %3 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %4 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %5 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %6 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %7 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %8 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %9 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %10 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %11 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %12 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %13 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #45
  %14 = getelementptr inbounds nuw i8, ptr %3, i64 4
  %15 = bitcast double %1 to i64
  %16 = lshr i64 %15, 63
  %17 = trunc nuw nsw i64 %16 to i8
  store i8 %17, ptr %3, align 8, !tbaa !76
  %18 = lshr i64 %15, 52
  %19 = trunc nuw nsw i64 %18 to i32
  %20 = and i32 %19, 2047
  %21 = fcmp oeq double %1, 0.000000e+00
  %22 = icmp eq i32 %20, 0
  %23 = add nsw i32 %20, -1075
  %24 = select i1 %22, i32 -1074, i32 %23
  %25 = select i1 %21, i32 -52, i32 %24
  store i32 %25, ptr %14, align 4, !tbaa !86
  %26 = and i64 %15, 9218868437227405312
  %27 = icmp eq i64 %26, 0
  %28 = and i64 %15, 4503599627370495
  %29 = or disjoint i64 %28, 4503599627370496
  %30 = select i1 %27, i64 %28, i64 %29
  %31 = icmp eq i64 %30, 0
  br i1 %31, label %37, label %32

32:                                               ; preds = %2
  %33 = tail call range(i64 0, 65) i64 @llvm.ctlz.i64(i64 %30, i1 true)
  %34 = trunc nuw nsw i64 %33 to i32
  %reass.sub = sub nsw i32 %25, %34
  %35 = add nsw i32 %reass.sub, -64
  store i32 %35, ptr %14, align 4, !tbaa !86
  %36 = shl i64 %30, %33
  br label %37

37:                                               ; preds = %2, %32
  %38 = phi i64 [ %36, %32 ], [ 0, %2 ]
  %39 = fmul double %1, 0x40445F306DC9C883
  %40 = tail call noundef double @llvm.roundeven.f64(double %39)
  %41 = fneg double %40
  %42 = bitcast double %41 to i64
  %43 = and i64 %42, 9218868437227405312
  %44 = icmp eq i64 %43, 0
  %45 = and i64 %42, 4503599627370495
  %46 = or disjoint i64 %45, 4503599627370496
  %47 = select i1 %44, i64 %45, i64 %46
  %48 = icmp eq i64 %47, 0
  %49 = tail call range(i64 0, 65) i64 @llvm.ctlz.i64(i64 %47, i1 true)
  %50 = shl i64 %47, %49
  %51 = select i1 %48, i64 0, i64 %50
  %52 = fcmp oeq double %40, 0.000000e+00
  %53 = lshr i64 %42, 52
  %54 = trunc nuw nsw i64 %53 to i32
  %55 = and i32 %54, 2047
  %56 = icmp eq i32 %55, 0
  %57 = add nsw i32 %55, -1075
  %58 = select i1 %56, i32 -1074, i32 %57
  %59 = select i1 %52, i32 -52, i32 %58
  %60 = trunc nuw nsw i64 %49 to i32
  %61 = or disjoint i32 %60, 64
  %62 = select i1 %48, i32 0, i32 %61
  %63 = sub nsw i32 %59, %62
  %64 = lshr i64 %42, 63
  %65 = trunc nuw nsw i64 %64 to i8
  %66 = getelementptr inbounds nuw i8, ptr %3, i64 16
  %67 = getelementptr inbounds nuw i8, ptr %3, i64 8
  store i64 0, ptr %67, align 8
  store i64 %38, ptr %66, align 8, !tbaa !79
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #45
  %68 = getelementptr inbounds nuw i8, ptr %4, i64 4
  store i8 0, ptr %4, align 8, !tbaa !76
  store i32 -122, ptr %68, align 4, !tbaa !86
  %69 = getelementptr inbounds nuw i8, ptr %4, i64 16
  %70 = getelementptr inbounds nuw i8, ptr %4, i64 8
  store i64 0, ptr %70, align 8
  store i64 -6703182060581543936, ptr %69, align 8, !tbaa !79
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %7, ptr noundef nonnull align 8 dereferenceable(24) %3, ptr noundef nonnull align 8 dereferenceable(24) %4)
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #45
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #45
  %71 = getelementptr inbounds nuw i8, ptr %5, i64 4
  store i8 1, ptr %5, align 8, !tbaa !76
  store i32 -174, ptr %71, align 4, !tbaa !86
  %72 = getelementptr inbounds nuw i8, ptr %5, i64 16
  %73 = getelementptr inbounds nuw i8, ptr %5, i64 8
  store i64 0, ptr %73, align 8
  store i64 -5953691042273255424, ptr %72, align 8, !tbaa !79
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %9, ptr noundef nonnull align 8 dereferenceable(24) %3, ptr noundef nonnull align 8 dereferenceable(24) %5)
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #45
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #45
  %74 = getelementptr inbounds nuw i8, ptr %6, i64 4
  store i8 1, ptr %6, align 8, !tbaa !76
  store i32 -226, ptr %74, align 4, !tbaa !86
  %75 = getelementptr inbounds nuw i8, ptr %6, i64 16
  %76 = getelementptr inbounds nuw i8, ptr %6, i64 8
  store i64 0, ptr %76, align 8
  store i64 -3809412908309651456, ptr %75, align 8, !tbaa !79
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %10, ptr noundef nonnull align 8 dereferenceable(24) %3, ptr noundef nonnull align 8 dereferenceable(24) %6)
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #45
  store i8 %65, ptr %8, align 8, !tbaa !76
  %77 = getelementptr inbounds nuw i8, ptr %8, i64 4
  store i32 %63, ptr %77, align 4, !tbaa !35
  %78 = getelementptr inbounds nuw i8, ptr %8, i64 8
  store i64 0, ptr %78, align 8
  %79 = getelementptr inbounds nuw i8, ptr %8, i64 16
  store i64 %51, ptr %79, align 8, !tbaa !79
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %12, ptr dead_on_return noundef nonnull %7, ptr dead_on_return noundef nonnull %8)
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %13, ptr dead_on_return noundef nonnull %9, ptr dead_on_return noundef nonnull %10)
  call void @llvm.lifetime.start.p0(ptr nonnull %11) #45
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %11, ptr dead_on_return noundef nonnull %12, ptr dead_on_return noundef nonnull %13)
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %0, ptr noundef nonnull align 8 dereferenceable(24) %11, ptr noundef nonnull align 8 dereferenceable(24) @__const._ZNK13bucle_libm_rt4math31range_reduction_double_internal19LargeRangeReduction8accurateEv.PI_OVER_128_F128)
  call void @llvm.lifetime.end.p0(ptr nonnull %11) #45
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #45
  ret void
}

; Function Attrs: inlinehint mustprogress nofree norecurse nosync nounwind willreturn memory(read, argmem: readwrite, inaccessiblemem: write, target_mem0: none, target_mem1: none) uwtable
define internal fastcc void @_ZNK13bucle_libm_rt4math31range_reduction_double_internal19LargeRangeReduction8accurateEv(ptr dead_on_unwind noalias nonnull writable writeonly sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 captures(none) initializes((0, 1), (4, 24)) %0, ptr noundef nonnull readonly align 8 captures(none) dereferenceable(48) %1) unnamed_addr #30 align 2 {
  %3 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %4 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %5 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %6 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %7 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %8 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %9 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %10 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %11 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %12 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %13 = load double, ptr %12, align 8, !tbaa !72
  %14 = load i32, ptr %1, align 8, !tbaa !68
  %15 = zext i32 %14 to i64
  %16 = getelementptr inbounds nuw [4 x double], ptr @_ZN13bucle_libm_rt4math31range_reduction_double_internalL24ONE_TWENTY_EIGHT_OVER_PIE, i64 %15
  %17 = getelementptr inbounds nuw i8, ptr %16, i64 24
  %18 = load double, ptr %17, align 8, !tbaa !73
  %19 = fmul double %13, %18
  %20 = bitcast double %19 to i64
  %21 = lshr i64 %20, 63
  %22 = trunc nuw nsw i64 %21 to i8
  %23 = lshr i64 %20, 52
  %24 = trunc nuw nsw i64 %23 to i32
  %25 = and i32 %24, 2047
  %26 = fcmp oeq double %19, 0.000000e+00
  %27 = icmp eq i32 %25, 0
  %28 = add nsw i32 %25, -1075
  %29 = select i1 %27, i32 -1074, i32 %28
  %30 = select i1 %26, i32 -52, i32 %29
  %31 = and i64 %20, 9218868437227405312
  %32 = icmp eq i64 %31, 0
  %33 = and i64 %20, 4503599627370495
  %34 = or disjoint i64 %33, 4503599627370496
  %35 = select i1 %32, i64 %33, i64 %34
  %36 = icmp eq i64 %35, 0
  %37 = tail call range(i64 0, 65) i64 @llvm.ctlz.i64(i64 %35, i1 true)
  %38 = trunc nuw nsw i64 %37 to i32
  %39 = or disjoint i32 %38, 64
  %40 = shl i64 %35, %37
  %41 = select i1 %36, i32 0, i32 %39
  %42 = sub nsw i32 %30, %41
  %43 = select i1 %36, i64 0, i64 %40
  %44 = getelementptr inbounds nuw i8, ptr %1, i64 24
  %45 = load double, ptr %44, align 8, !tbaa !75
  %46 = getelementptr inbounds nuw i8, ptr %4, i64 4
  %47 = bitcast double %45 to i64
  %48 = lshr i64 %47, 63
  %49 = trunc nuw nsw i64 %48 to i8
  store i8 %49, ptr %4, align 8, !tbaa !76
  %50 = lshr i64 %47, 52
  %51 = trunc nuw nsw i64 %50 to i32
  %52 = and i32 %51, 2047
  %53 = fcmp oeq double %45, 0.000000e+00
  %54 = icmp eq i32 %52, 0
  %55 = add nsw i32 %52, -1075
  %56 = select i1 %54, i32 -1074, i32 %55
  %57 = select i1 %53, i32 -52, i32 %56
  store i32 %57, ptr %46, align 4, !tbaa !86
  %58 = and i64 %47, 9218868437227405312
  %59 = icmp eq i64 %58, 0
  %60 = and i64 %47, 4503599627370495
  %61 = or disjoint i64 %60, 4503599627370496
  %62 = select i1 %59, i64 %60, i64 %61
  %63 = icmp eq i64 %62, 0
  br i1 %63, label %69, label %64

64:                                               ; preds = %2
  %65 = tail call range(i64 0, 65) i64 @llvm.ctlz.i64(i64 %62, i1 true)
  %66 = trunc nuw nsw i64 %65 to i32
  %reass.sub = sub nsw i32 %57, %66
  %67 = add nsw i32 %reass.sub, -64
  store i32 %67, ptr %46, align 4, !tbaa !86
  %68 = shl i64 %62, %65
  br label %69

69:                                               ; preds = %2, %64
  %70 = phi i64 [ %68, %64 ], [ 0, %2 ]
  %71 = getelementptr inbounds nuw i8, ptr %4, i64 16
  %72 = getelementptr inbounds nuw i8, ptr %4, i64 8
  store i64 0, ptr %72, align 8
  store i64 %70, ptr %71, align 8, !tbaa !79
  store i8 %22, ptr %5, align 8, !tbaa !76
  %73 = getelementptr inbounds nuw i8, ptr %5, i64 4
  store i32 %42, ptr %73, align 4, !tbaa !35
  %74 = getelementptr inbounds nuw i8, ptr %5, i64 8
  store i64 0, ptr %74, align 8
  %75 = getelementptr inbounds nuw i8, ptr %5, i64 16
  store i64 %43, ptr %75, align 8, !tbaa !79
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %3, ptr dead_on_return noundef nonnull %4, ptr dead_on_return noundef nonnull %5)
  %76 = getelementptr inbounds nuw i8, ptr %1, i64 32
  %77 = load double, ptr %76, align 8, !tbaa !91
  %78 = getelementptr inbounds nuw i8, ptr %7, i64 4
  %79 = bitcast double %77 to i64
  %80 = lshr i64 %79, 63
  %81 = trunc nuw nsw i64 %80 to i8
  store i8 %81, ptr %7, align 8, !tbaa !76
  %82 = lshr i64 %79, 52
  %83 = trunc nuw nsw i64 %82 to i32
  %84 = and i32 %83, 2047
  %85 = fcmp oeq double %77, 0.000000e+00
  %86 = icmp eq i32 %84, 0
  %87 = add nsw i32 %84, -1075
  %88 = select i1 %86, i32 -1074, i32 %87
  %89 = select i1 %85, i32 -52, i32 %88
  store i32 %89, ptr %78, align 4, !tbaa !86
  %90 = and i64 %79, 9218868437227405312
  %91 = icmp eq i64 %90, 0
  %92 = and i64 %79, 4503599627370495
  %93 = or disjoint i64 %92, 4503599627370496
  %94 = select i1 %91, i64 %92, i64 %93
  %95 = icmp eq i64 %94, 0
  br i1 %95, label %101, label %96

96:                                               ; preds = %69
  %97 = tail call range(i64 0, 65) i64 @llvm.ctlz.i64(i64 %94, i1 true)
  %98 = trunc nuw nsw i64 %97 to i32
  %reass.sub7 = sub nsw i32 %89, %98
  %99 = add nsw i32 %reass.sub7, -64
  store i32 %99, ptr %78, align 4, !tbaa !86
  %100 = shl i64 %94, %97
  br label %101

101:                                              ; preds = %69, %96
  %102 = phi i64 [ %100, %96 ], [ 0, %69 ]
  %103 = getelementptr inbounds nuw i8, ptr %7, i64 16
  %104 = getelementptr inbounds nuw i8, ptr %7, i64 8
  store i64 0, ptr %104, align 8
  store i64 %102, ptr %103, align 8, !tbaa !79
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %6, ptr dead_on_return noundef nonnull %7, ptr dead_on_return noundef nonnull %3)
  %105 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %106 = load double, ptr %105, align 8, !tbaa !74
  %107 = getelementptr inbounds nuw i8, ptr %8, i64 4
  %108 = bitcast double %106 to i64
  %109 = lshr i64 %108, 63
  %110 = trunc nuw nsw i64 %109 to i8
  store i8 %110, ptr %8, align 8, !tbaa !76
  %111 = lshr i64 %108, 52
  %112 = trunc nuw nsw i64 %111 to i32
  %113 = and i32 %112, 2047
  %114 = fcmp oeq double %106, 0.000000e+00
  %115 = icmp eq i32 %113, 0
  %116 = add nsw i32 %113, -1075
  %117 = select i1 %115, i32 -1074, i32 %116
  %118 = select i1 %114, i32 -52, i32 %117
  store i32 %118, ptr %107, align 4, !tbaa !86
  %119 = and i64 %108, 9218868437227405312
  %120 = icmp eq i64 %119, 0
  %121 = and i64 %108, 4503599627370495
  %122 = or disjoint i64 %121, 4503599627370496
  %123 = select i1 %120, i64 %121, i64 %122
  %124 = icmp eq i64 %123, 0
  br i1 %124, label %130, label %125

125:                                              ; preds = %101
  %126 = tail call range(i64 0, 65) i64 @llvm.ctlz.i64(i64 %123, i1 true)
  %127 = trunc nuw nsw i64 %126 to i32
  %reass.sub8 = sub nsw i32 %118, %127
  %128 = add nsw i32 %reass.sub8, -64
  store i32 %128, ptr %107, align 4, !tbaa !86
  %129 = shl i64 %123, %126
  br label %130

130:                                              ; preds = %101, %125
  %131 = phi i64 [ %129, %125 ], [ 0, %101 ]
  %132 = getelementptr inbounds nuw i8, ptr %8, i64 16
  %133 = getelementptr inbounds nuw i8, ptr %8, i64 8
  store i64 0, ptr %133, align 8
  store i64 %131, ptr %132, align 8, !tbaa !79
  %134 = getelementptr inbounds nuw i8, ptr %1, i64 40
  %135 = load double, ptr %134, align 8, !tbaa !92
  %136 = getelementptr inbounds nuw i8, ptr %9, i64 4
  %137 = bitcast double %135 to i64
  %138 = lshr i64 %137, 63
  %139 = trunc nuw nsw i64 %138 to i8
  store i8 %139, ptr %9, align 8, !tbaa !76
  %140 = lshr i64 %137, 52
  %141 = trunc nuw nsw i64 %140 to i32
  %142 = and i32 %141, 2047
  %143 = fcmp oeq double %135, 0.000000e+00
  %144 = icmp eq i32 %142, 0
  %145 = add nsw i32 %142, -1075
  %146 = select i1 %144, i32 -1074, i32 %145
  %147 = select i1 %143, i32 -52, i32 %146
  store i32 %147, ptr %136, align 4, !tbaa !86
  %148 = and i64 %137, 9218868437227405312
  %149 = icmp eq i64 %148, 0
  %150 = and i64 %137, 4503599627370495
  %151 = or disjoint i64 %150, 4503599627370496
  %152 = select i1 %149, i64 %150, i64 %151
  %153 = icmp eq i64 %152, 0
  br i1 %153, label %159, label %154

154:                                              ; preds = %130
  %155 = tail call range(i64 0, 65) i64 @llvm.ctlz.i64(i64 %152, i1 true)
  %156 = trunc nuw nsw i64 %155 to i32
  %reass.sub9 = sub nsw i32 %147, %156
  %157 = add nsw i32 %reass.sub9, -64
  store i32 %157, ptr %136, align 4, !tbaa !86
  %158 = shl i64 %152, %155
  br label %159

159:                                              ; preds = %130, %154
  %160 = phi i64 [ %158, %154 ], [ 0, %130 ]
  %161 = getelementptr inbounds nuw i8, ptr %9, i64 16
  %162 = getelementptr inbounds nuw i8, ptr %9, i64 8
  store i64 0, ptr %162, align 8
  store i64 %160, ptr %161, align 8, !tbaa !79
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %11, ptr dead_on_return noundef nonnull %8, ptr dead_on_return noundef nonnull %9)
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #45
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %10, ptr dead_on_return noundef nonnull %11, ptr dead_on_return noundef nonnull %6)
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %0, ptr noundef nonnull align 8 dereferenceable(24) %10, ptr noundef nonnull align 8 dereferenceable(24) @__const._ZNK13bucle_libm_rt4math31range_reduction_double_internal19LargeRangeReduction8accurateEv.PI_OVER_128_F128)
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #45
  ret void
}

; Function Attrs: inlinehint mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define internal fastcc void @_ZN13bucle_libm_rt6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind noalias nonnull writable writeonly sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 captures(none) initializes((0, 1), (4, 24)) %0, ptr noundef nonnull readonly align 8 captures(none) dereferenceable(24) %1, ptr noundef nonnull readonly align 8 captures(none) dereferenceable(24) %2) unnamed_addr #31 {
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 4
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %6 = load i8, ptr %1, align 8, !tbaa !76
  %7 = load i8, ptr %2, align 8, !tbaa !76
  %8 = xor i8 %7, %6
  %9 = and i8 %8, 1
  store i8 %9, ptr %0, align 8, !tbaa !76
  %10 = getelementptr inbounds nuw i8, ptr %1, i64 4
  %11 = load i32, ptr %10, align 4, !tbaa !86
  %12 = getelementptr inbounds nuw i8, ptr %2, i64 4
  %13 = load i32, ptr %12, align 4, !tbaa !86
  %14 = add i32 %13, %11
  %15 = add i32 %14, 128
  store i32 %15, ptr %4, align 4, !tbaa !86
  %16 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %17 = load i64, ptr %16, align 8, !tbaa !93
  %18 = icmp eq i64 %17, 0
  %19 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %20 = load i64, ptr %19, align 8
  %21 = icmp eq i64 %20, 0
  %22 = select i1 %18, i1 %21, i1 false
  br i1 %22, label %123, label %23

23:                                               ; preds = %3
  %24 = getelementptr inbounds nuw i8, ptr %2, i64 8
  %25 = load i64, ptr %24, align 8, !tbaa !93
  %26 = icmp eq i64 %25, 0
  %27 = getelementptr inbounds nuw i8, ptr %2, i64 16
  %28 = load i64, ptr %27, align 8
  %29 = icmp eq i64 %28, 0
  %30 = select i1 %26, i1 %29, i1 false
  br i1 %30, label %123, label %31

31:                                               ; preds = %23
  %32 = and i64 %17, 4294967295
  %33 = and i64 %28, 4294967295
  %34 = lshr i64 %17, 32
  %35 = lshr i64 %28, 32
  %36 = mul nuw i64 %33, %32
  %37 = mul nuw i64 %33, %34
  %38 = mul nuw i64 %35, %32
  %39 = mul nuw i64 %35, %34
  %40 = shl i64 %37, 32
  %41 = tail call { i64, i1 } @llvm.uadd.with.overflow.i64(i64 %36, i64 %40)
  %42 = extractvalue { i64, i1 } %41, 1
  %43 = extractvalue { i64, i1 } %41, 0
  %44 = zext i1 %42 to i64
  %45 = lshr i64 %37, 32
  %46 = add nuw i64 %45, %39
  %47 = shl i64 %38, 32
  %48 = tail call { i64, i1 } @llvm.uadd.with.overflow.i64(i64 %43, i64 %47)
  %49 = extractvalue { i64, i1 } %48, 1
  %50 = extractvalue { i64, i1 } %48, 0
  %51 = zext i1 %49 to i64
  %52 = lshr i64 %38, 32
  %53 = add nuw i64 %46, %52
  %54 = add nuw i64 %53, %44
  %55 = add nuw i64 %54, %51
  %56 = and i64 %20, 4294967295
  %57 = and i64 %25, 4294967295
  %58 = lshr i64 %20, 32
  %59 = lshr i64 %25, 32
  %60 = mul nuw i64 %57, %56
  %61 = mul nuw i64 %57, %58
  %62 = mul nuw i64 %59, %56
  %63 = mul nuw i64 %59, %58
  %64 = shl i64 %61, 32
  %65 = tail call { i64, i1 } @llvm.uadd.with.overflow.i64(i64 %60, i64 %64)
  %66 = extractvalue { i64, i1 } %65, 1
  %67 = extractvalue { i64, i1 } %65, 0
  %68 = zext i1 %66 to i64
  %69 = lshr i64 %61, 32
  %70 = add nuw i64 %69, %63
  %71 = shl i64 %62, 32
  %72 = tail call { i64, i1 } @llvm.uadd.with.overflow.i64(i64 %67, i64 %71)
  %73 = extractvalue { i64, i1 } %72, 1
  %74 = extractvalue { i64, i1 } %72, 0
  %75 = zext i1 %73 to i64
  %76 = lshr i64 %62, 32
  %77 = add nuw i64 %70, %76
  %78 = add nuw i64 %77, %68
  %79 = add nuw i64 %78, %75
  %80 = tail call { i64, i1 } @llvm.uadd.with.overflow.i64(i64 %50, i64 %74)
  %81 = extractvalue { i64, i1 } %80, 1
  %82 = zext i1 %81 to i64
  %83 = tail call { i64, i1 } @llvm.uadd.with.overflow.i64(i64 %55, i64 %79)
  %84 = extractvalue { i64, i1 } %83, 1
  %85 = extractvalue { i64, i1 } %83, 0
  %86 = tail call { i64, i1 } @llvm.uadd.with.overflow.i64(i64 %85, i64 %82)
  %87 = extractvalue { i64, i1 } %86, 1
  %88 = extractvalue { i64, i1 } %86, 0
  %89 = or i1 %84, %87
  %90 = zext i1 %89 to i64
  %91 = mul nuw i64 %33, %56
  %92 = mul nuw i64 %33, %58
  %93 = mul nuw i64 %35, %56
  %94 = mul nuw i64 %35, %58
  %95 = shl i64 %92, 32
  %96 = tail call { i64, i1 } @llvm.uadd.with.overflow.i64(i64 %91, i64 %95)
  %97 = extractvalue { i64, i1 } %96, 1
  %98 = extractvalue { i64, i1 } %96, 0
  %99 = zext i1 %97 to i64
  %100 = lshr i64 %92, 32
  %101 = add nuw i64 %100, %94
  %102 = shl i64 %93, 32
  %103 = tail call { i64, i1 } @llvm.uadd.with.overflow.i64(i64 %98, i64 %102)
  %104 = extractvalue { i64, i1 } %103, 1
  %105 = extractvalue { i64, i1 } %103, 0
  %106 = zext i1 %104 to i64
  %107 = lshr i64 %93, 32
  %108 = add nuw i64 %101, %107
  %109 = add nuw i64 %108, %99
  %110 = add nuw i64 %109, %106
  %111 = tail call { i64, i1 } @llvm.uadd.with.overflow.i64(i64 %88, i64 %105)
  %112 = extractvalue { i64, i1 } %111, 1
  %113 = extractvalue { i64, i1 } %111, 0
  %114 = zext i1 %112 to i64
  %115 = add i64 %110, %90
  %116 = add i64 %115, %114
  store i64 %113, ptr %5, align 8
  %117 = getelementptr inbounds nuw i8, ptr %0, i64 16
  store i64 %116, ptr %117, align 8, !tbaa !79
  %118 = icmp sgt i64 %116, -1
  br i1 %118, label %119, label %124

119:                                              ; preds = %31
  %120 = add i32 %14, 127
  store i32 %120, ptr %4, align 4, !tbaa !86
  %121 = tail call i64 @llvm.fshl.i64(i64 %116, i64 %113, i64 1)
  %122 = shl i64 %113, 1
  store i64 %122, ptr %5, align 8
  store i64 %121, ptr %117, align 8, !tbaa !79
  br label %124

123:                                              ; preds = %23, %3
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %5, i8 0, i64 16, i1 false)
  br label %124

124:                                              ; preds = %31, %119, %123
  ret void
}

; Function Attrs: inlinehint mustprogress nofree norecurse nosync nounwind willreturn memory(read, argmem: readwrite, inaccessiblemem: write, target_mem0: none, target_mem1: none) uwtable
define internal fastcc void @_ZN13bucle_libm_rt6fputilL8polyevalINS0_11DyadicFloatILy128EEEJS3_S3_S3_S3_S3_S3_EEENS_3cpp9enable_ifIXgtstT_Ly8EES6_E4typeERKS6_SA_DpRKT0_(ptr dead_on_unwind noalias nonnull writable writeonly sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 captures(none) initializes((0, 1), (4, 24)) %0, ptr noundef nonnull readonly align 8 captures(none) dereferenceable(24) %1, ptr noundef nonnull readonly align 8 captures(none) dereferenceable(24) %2, ptr noundef nonnull readonly align 8 captures(none) dereferenceable(24) %3, ptr noundef nonnull readonly align 8 captures(none) dereferenceable(24) %4, ptr noundef nonnull readonly align 8 captures(none) dereferenceable(24) %5, ptr noundef nonnull readonly align 8 captures(none) dereferenceable(24) %6, ptr noundef nonnull readonly align 8 captures(none) dereferenceable(24) %7, ptr noundef nonnull readonly align 8 captures(none) dereferenceable(24) %8) unnamed_addr #30 {
  %10 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %11 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %12 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %13 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %14 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %15 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %16 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %17 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %18 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %19 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %20 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %21 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %22 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %23 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %24 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %25 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %26 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %26) #45
  call void @llvm.lifetime.start.p0(ptr nonnull %25) #45, !noalias !95
  call void @llvm.lifetime.start.p0(ptr nonnull %24) #45, !noalias !98
  call void @llvm.lifetime.start.p0(ptr nonnull %23) #45, !noalias !101
  call void @llvm.lifetime.start.p0(ptr nonnull %22) #45, !noalias !104
  call void @llvm.lifetime.start.p0(ptr nonnull %20), !noalias !107
  call void @llvm.lifetime.start.p0(ptr nonnull %21), !noalias !107
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %20, ptr noundef nonnull readonly align 8 dereferenceable(24) %7, i64 24, i1 false), !tbaa.struct !78, !noalias !110
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %21, ptr noundef nonnull align 8 dereferenceable(24) %1, ptr noundef nonnull align 8 dereferenceable(24) %8), !noalias !107
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %22, ptr dead_on_return noundef nonnull %20, ptr dead_on_return noundef nonnull %21), !noalias !104
  call void @llvm.lifetime.end.p0(ptr nonnull %20), !noalias !107
  call void @llvm.lifetime.end.p0(ptr nonnull %21), !noalias !107
  call void @llvm.lifetime.start.p0(ptr nonnull %18), !noalias !104
  call void @llvm.lifetime.start.p0(ptr nonnull %19), !noalias !104
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %18, ptr noundef nonnull readonly align 8 dereferenceable(24) %6, i64 24, i1 false), !tbaa.struct !78, !noalias !113
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %19, ptr noundef nonnull align 8 dereferenceable(24) %1, ptr noundef nonnull align 8 dereferenceable(24) %22), !noalias !113
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %23, ptr dead_on_return noundef nonnull %18, ptr dead_on_return noundef nonnull %19), !noalias !101
  call void @llvm.lifetime.end.p0(ptr nonnull %18), !noalias !104
  call void @llvm.lifetime.end.p0(ptr nonnull %19), !noalias !104
  call void @llvm.lifetime.end.p0(ptr nonnull %22) #45, !noalias !104
  call void @llvm.lifetime.start.p0(ptr nonnull %16), !noalias !101
  call void @llvm.lifetime.start.p0(ptr nonnull %17), !noalias !101
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %16, ptr noundef nonnull readonly align 8 dereferenceable(24) %5, i64 24, i1 false), !tbaa.struct !78, !noalias !116
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %17, ptr noundef nonnull align 8 dereferenceable(24) %1, ptr noundef nonnull align 8 dereferenceable(24) %23), !noalias !116
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %24, ptr dead_on_return noundef nonnull %16, ptr dead_on_return noundef nonnull %17), !noalias !98
  call void @llvm.lifetime.end.p0(ptr nonnull %16), !noalias !101
  call void @llvm.lifetime.end.p0(ptr nonnull %17), !noalias !101
  call void @llvm.lifetime.end.p0(ptr nonnull %23) #45, !noalias !101
  call void @llvm.lifetime.start.p0(ptr nonnull %14), !noalias !98
  call void @llvm.lifetime.start.p0(ptr nonnull %15), !noalias !98
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %14, ptr noundef nonnull readonly align 8 dereferenceable(24) %4, i64 24, i1 false), !tbaa.struct !78, !noalias !119
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %15, ptr noundef nonnull align 8 dereferenceable(24) %1, ptr noundef nonnull align 8 dereferenceable(24) %24), !noalias !119
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %25, ptr dead_on_return noundef nonnull %14, ptr dead_on_return noundef nonnull %15), !noalias !95
  call void @llvm.lifetime.end.p0(ptr nonnull %14), !noalias !98
  call void @llvm.lifetime.end.p0(ptr nonnull %15), !noalias !98
  call void @llvm.lifetime.end.p0(ptr nonnull %24) #45, !noalias !98
  call void @llvm.lifetime.start.p0(ptr nonnull %12), !noalias !95
  call void @llvm.lifetime.start.p0(ptr nonnull %13), !noalias !95
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %12, ptr noundef nonnull readonly align 8 dereferenceable(24) %3, i64 24, i1 false), !tbaa.struct !78, !noalias !122
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %13, ptr noundef nonnull align 8 dereferenceable(24) %1, ptr noundef nonnull align 8 dereferenceable(24) %25), !noalias !122
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %26, ptr dead_on_return noundef nonnull %12, ptr dead_on_return noundef nonnull %13)
  call void @llvm.lifetime.end.p0(ptr nonnull %12), !noalias !95
  call void @llvm.lifetime.end.p0(ptr nonnull %13), !noalias !95
  call void @llvm.lifetime.end.p0(ptr nonnull %25) #45, !noalias !95
  call void @llvm.lifetime.start.p0(ptr nonnull %10)
  call void @llvm.lifetime.start.p0(ptr nonnull %11)
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %10, ptr noundef nonnull align 8 dereferenceable(24) %2, i64 24, i1 false), !tbaa.struct !78, !noalias !125
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %11, ptr noundef nonnull align 8 dereferenceable(24) %1, ptr noundef nonnull align 8 dereferenceable(24) %26), !noalias !125
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %0, ptr dead_on_return noundef nonnull %10, ptr dead_on_return noundef nonnull %11)
  call void @llvm.lifetime.end.p0(ptr nonnull %10)
  call void @llvm.lifetime.end.p0(ptr nonnull %11)
  call void @llvm.lifetime.end.p0(ptr nonnull %26) #45
  ret void
}

; Function Attrs: inlinehint mustprogress nofree norecurse nosync nounwind willreturn memory(read, argmem: readwrite, inaccessiblemem: write, target_mem0: none, target_mem1: none) uwtable
define internal fastcc void @_ZN13bucle_libm_rt6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind noalias nonnull writable writeonly sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 captures(none) initializes((0, 1), (4, 24)) %0, ptr dead_on_return noundef nonnull captures(none) %1, ptr dead_on_return noundef nonnull captures(none) %2) unnamed_addr #30 {
  %4 = alloca %"struct.bucle_libm_rt::cpp::array", align 8
  %5 = alloca %"struct.bucle_libm_rt::cpp::array", align 8
  %6 = alloca %"struct.bucle_libm_rt::cpp::array", align 8
  %7 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %8 = load i64, ptr %7, align 8, !tbaa !93
  %9 = icmp eq i64 %8, 0
  %10 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %11 = load i64, ptr %10, align 8
  %12 = icmp eq i64 %11, 0
  %13 = select i1 %9, i1 %12, i1 false
  br i1 %13, label %14, label %15

14:                                               ; preds = %3
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %0, ptr noundef nonnull align 8 dereferenceable(24) %2, i64 24, i1 false), !tbaa.struct !78
  br label %179

15:                                               ; preds = %3
  %16 = getelementptr inbounds nuw i8, ptr %2, i64 8
  %17 = load i64, ptr %16, align 8, !tbaa !93
  %18 = icmp eq i64 %17, 0
  %19 = getelementptr inbounds nuw i8, ptr %2, i64 16
  %20 = load i64, ptr %19, align 8
  %21 = icmp eq i64 %20, 0
  %22 = select i1 %18, i1 %21, i1 false
  br i1 %22, label %23, label %24

23:                                               ; preds = %15
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %0, ptr noundef nonnull align 8 dereferenceable(24) %1, i64 24, i1 false), !tbaa.struct !78
  br label %179

24:                                               ; preds = %15
  %25 = getelementptr inbounds nuw i8, ptr %1, i64 4
  %26 = load i32, ptr %25, align 4, !tbaa !86
  %27 = getelementptr inbounds nuw i8, ptr %2, i64 4
  %28 = load i32, ptr %27, align 4, !tbaa !86
  %29 = icmp sgt i32 %26, %28
  br i1 %29, label %30, label %49

30:                                               ; preds = %24
  %31 = sub i32 %26, %28
  %32 = icmp ult i32 %31, 128
  br i1 %32, label %33, label %48

33:                                               ; preds = %30
  store i32 %26, ptr %27, align 4, !tbaa !86
  call void @llvm.lifetime.start.p0(ptr nonnull %6)
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %6, ptr noundef nonnull align 8 dereferenceable(16) %16, i64 16, i1 false), !tbaa.struct !128
  %34 = zext nneg i32 %31 to i64
  %35 = lshr i64 %34, 6
  %36 = and i64 %34, 63
  %37 = icmp eq i64 %36, 0
  %38 = getelementptr inbounds nuw i64, ptr %6, i64 %35
  %39 = load i64, ptr %38, align 8, !tbaa !93, !noalias !129
  %40 = icmp eq i64 %35, 0
  %41 = getelementptr inbounds nuw i8, ptr %6, i64 8
  %42 = load i64, ptr %41, align 8
  %43 = select i1 %40, i64 %42, i64 0
  %44 = tail call i64 @llvm.fshr.i64(i64 %43, i64 %39, i64 %34)
  %45 = select i1 %37, i64 %39, i64 %44
  %46 = tail call i64 @llvm.fshr.i64(i64 0, i64 %43, i64 %34)
  %47 = select i1 %37, i64 %43, i64 %46
  store i64 %45, ptr %16, align 8
  store i64 %47, ptr %19, align 8, !tbaa !79
  call void @llvm.lifetime.end.p0(ptr nonnull %6)
  br label %70

48:                                               ; preds = %30
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 4 dereferenceable(20) %27, i8 0, i64 20, i1 false)
  br label %70

49:                                               ; preds = %24
  %50 = icmp sgt i32 %28, %26
  br i1 %50, label %51, label %70

51:                                               ; preds = %49
  %52 = sub i32 %28, %26
  %53 = icmp ult i32 %52, 128
  br i1 %53, label %54, label %69

54:                                               ; preds = %51
  store i32 %28, ptr %25, align 4, !tbaa !86
  call void @llvm.lifetime.start.p0(ptr nonnull %5)
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %5, ptr noundef nonnull align 8 dereferenceable(16) %7, i64 16, i1 false), !tbaa.struct !128
  %55 = zext nneg i32 %52 to i64
  %56 = lshr i64 %55, 6
  %57 = and i64 %55, 63
  %58 = icmp eq i64 %57, 0
  %59 = getelementptr inbounds nuw i64, ptr %5, i64 %56
  %60 = load i64, ptr %59, align 8, !tbaa !93, !noalias !132
  %61 = icmp eq i64 %56, 0
  %62 = getelementptr inbounds nuw i8, ptr %5, i64 8
  %63 = load i64, ptr %62, align 8
  %64 = select i1 %61, i64 %63, i64 0
  %65 = tail call i64 @llvm.fshr.i64(i64 %64, i64 %60, i64 %55)
  %66 = select i1 %58, i64 %60, i64 %65
  %67 = tail call i64 @llvm.fshr.i64(i64 0, i64 %64, i64 %55)
  %68 = select i1 %58, i64 %64, i64 %67
  store i64 %66, ptr %7, align 8
  store i64 %68, ptr %10, align 8, !tbaa !79
  call void @llvm.lifetime.end.p0(ptr nonnull %5)
  br label %70

69:                                               ; preds = %51
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 4 dereferenceable(20) %25, i8 0, i64 20, i1 false)
  br label %70

70:                                               ; preds = %69, %54, %48, %33, %49
  %71 = load i8, ptr %1, align 8, !tbaa !76
  %72 = load i8, ptr %2, align 8, !tbaa !76
  %73 = xor i8 %72, %71
  %74 = and i8 %73, 1
  %75 = icmp eq i8 %74, 0
  br i1 %75, label %76, label %105

76:                                               ; preds = %70
  %77 = load i32, ptr %25, align 4, !tbaa !86
  %78 = load i64, ptr %7, align 8
  %79 = load i64, ptr %10, align 8, !tbaa !79
  %80 = load i64, ptr %16, align 8, !tbaa !93
  %81 = tail call { i64, i1 } @llvm.uadd.with.overflow.i64(i64 %78, i64 %80)
  %82 = extractvalue { i64, i1 } %81, 1
  %83 = extractvalue { i64, i1 } %81, 0
  %84 = zext i1 %82 to i64
  %85 = load i64, ptr %19, align 8, !tbaa !93
  %86 = tail call { i64, i1 } @llvm.uadd.with.overflow.i64(i64 %79, i64 %85)
  %87 = extractvalue { i64, i1 } %86, 1
  %88 = extractvalue { i64, i1 } %86, 0
  %89 = tail call { i64, i1 } @llvm.uadd.with.overflow.i64(i64 %88, i64 %84)
  %90 = extractvalue { i64, i1 } %89, 1
  %91 = extractvalue { i64, i1 } %89, 0
  %92 = or i1 %87, %90
  br i1 %92, label %93, label %98

93:                                               ; preds = %76
  %94 = add i32 %77, 1
  %95 = tail call i64 @llvm.fshl.i64(i64 %91, i64 %83, i64 63)
  %96 = lshr i64 %91, 1
  %97 = or disjoint i64 %96, -9223372036854775808
  br label %98

98:                                               ; preds = %93, %76
  %99 = phi i64 [ %91, %76 ], [ %97, %93 ]
  %100 = phi i64 [ %83, %76 ], [ %95, %93 ]
  %101 = phi i32 [ %77, %76 ], [ %94, %93 ]
  store i8 %71, ptr %0, align 8, !tbaa !76
  %102 = getelementptr inbounds nuw i8, ptr %0, i64 4
  store i32 %101, ptr %102, align 4, !tbaa !35
  %103 = getelementptr inbounds nuw i8, ptr %0, i64 8
  store i64 %100, ptr %103, align 8
  %104 = getelementptr inbounds nuw i8, ptr %0, i64 16
  store i64 %99, ptr %104, align 8, !tbaa !79
  br label %179

105:                                              ; preds = %70
  %106 = load i64, ptr %10, align 8, !tbaa !93
  %107 = load i64, ptr %19, align 8, !tbaa !93
  %108 = icmp eq i64 %106, %107
  %109 = load i64, ptr %7, align 8
  %110 = load i64, ptr %16, align 8, !tbaa !93, !noalias !135
  br i1 %108, label %111, label %113, !llvm.loop !138

111:                                              ; preds = %105
  %112 = icmp eq i64 %109, %110
  br i1 %112, label %117, label %113, !llvm.loop !138

113:                                              ; preds = %105, %111
  %114 = phi i64 [ %106, %105 ], [ %109, %111 ]
  %115 = phi i64 [ %107, %105 ], [ %110, %111 ]
  %116 = icmp ult i64 %114, %115
  br i1 %116, label %124, label %117

117:                                              ; preds = %111, %113
  %118 = phi i64 [ %109, %111 ], [ %110, %113 ]
  %119 = tail call { i64, i1 } @llvm.usub.with.overflow.i64(i64 %109, i64 %118)
  %120 = extractvalue { i64, i1 } %119, 1
  %121 = sext i1 %120 to i64
  %122 = sub i64 %106, %107
  %123 = add i64 %122, %121
  br label %130

124:                                              ; preds = %113
  %125 = tail call { i64, i1 } @llvm.usub.with.overflow.i64(i64 %110, i64 %109)
  %126 = extractvalue { i64, i1 } %125, 1
  %127 = sext i1 %126 to i64
  %128 = sub i64 %107, %106
  %129 = add i64 %128, %127
  br label %130

130:                                              ; preds = %124, %117
  %131 = phi i8 [ %71, %117 ], [ %72, %124 ]
  %132 = phi i64 [ %123, %117 ], [ %129, %124 ]
  %133 = phi { i64, i1 } [ %119, %117 ], [ %125, %124 ]
  %134 = phi ptr [ %25, %117 ], [ %27, %124 ]
  %135 = load i32, ptr %134, align 4, !tbaa !86
  %136 = extractvalue { i64, i1 } %133, 0
  %137 = icmp eq i64 %136, 0
  %138 = icmp eq i64 %132, 0
  %139 = select i1 %137, i1 %138, i1 false
  br i1 %139, label %172, label %140

140:                                              ; preds = %130
  %141 = tail call range(i64 0, 65) i64 @llvm.ctlz.i64(i64 %132, i1 false)
  %142 = trunc nuw nsw i64 %141 to i32
  %143 = tail call range(i64 0, 65) i64 @llvm.ctlz.i64(i64 %136, i1 false)
  %144 = trunc nuw nsw i64 %143 to i32
  %145 = select i1 %138, i32 %144, i32 0
  %146 = add nuw nsw i32 %145, %142
  %147 = sub i32 %135, %146
  %148 = zext nneg i32 %146 to i64
  call void @llvm.lifetime.start.p0(ptr nonnull %4)
  store i64 %136, ptr %4, align 8
  %149 = getelementptr inbounds nuw i8, ptr %4, i64 8
  store i64 %132, ptr %149, align 8, !tbaa !79
  %150 = icmp eq i32 %146, 0
  br i1 %150, label %169, label %151

151:                                              ; preds = %140
  %152 = lshr i64 %148, 6
  %153 = and i64 %148, 63
  %154 = icmp samesign ult i32 %146, 128
  tail call void @llvm.assume(i1 %154)
  %155 = xor i64 %152, 1
  %156 = getelementptr inbounds nuw i64, ptr %4, i64 %155
  %157 = load i64, ptr %156, align 8, !tbaa !93, !noalias !139
  %158 = icmp eq i64 %152, 0
  br i1 %158, label %161, label %159

159:                                              ; preds = %151
  %160 = shl i64 %157, %153
  br label %165

161:                                              ; preds = %151
  %162 = icmp eq i64 %153, 0
  %163 = tail call i64 @llvm.fshl.i64(i64 %157, i64 %136, i64 %148)
  %164 = select i1 %162, i64 %157, i64 %163
  br label %165

165:                                              ; preds = %161, %159
  %166 = phi i64 [ %164, %161 ], [ %160, %159 ]
  %167 = phi i64 [ %136, %161 ], [ 0, %159 ]
  %168 = shl i64 %167, %153
  br label %169

169:                                              ; preds = %140, %165
  %170 = phi i64 [ %166, %165 ], [ %132, %140 ]
  %171 = phi i64 [ %168, %165 ], [ %136, %140 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %4)
  br label %172

172:                                              ; preds = %130, %169
  %173 = phi i64 [ 0, %130 ], [ %170, %169 ]
  %174 = phi i64 [ 0, %130 ], [ %171, %169 ]
  %175 = phi i32 [ %135, %130 ], [ %147, %169 ]
  store i8 %131, ptr %0, align 8, !tbaa !76
  %176 = getelementptr inbounds nuw i8, ptr %0, i64 4
  store i32 %175, ptr %176, align 4, !tbaa !35
  %177 = getelementptr inbounds nuw i8, ptr %0, i64 8
  store i64 %174, ptr %177, align 8
  %178 = getelementptr inbounds nuw i8, ptr %0, i64 16
  store i64 %173, ptr %178, align 8, !tbaa !79
  br label %179

179:                                              ; preds = %98, %172, %23, %14
  ret void
}

; Function Attrs: inlinehint mustprogress nofree norecurse nounwind memory(argmem: readwrite, inaccessiblemem: readwrite) uwtable
define internal fastcc noundef double @_ZNK13bucle_libm_rt6fputil11DyadicFloatILy128EE7fast_asIdLb0EvEET_v(ptr noundef nonnull readonly align 8 captures(none) dereferenceable(24) %0) unnamed_addr #32 align 2 {
  %2 = alloca %"struct.bucle_libm_rt::cpp::array", align 8
  %3 = alloca %"struct.bucle_libm_rt::cpp::array", align 8
  %4 = alloca double, align 8
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %6 = load i64, ptr %5, align 8, !tbaa !93
  %7 = icmp eq i64 %6, 0
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %9 = load i64, ptr %8, align 8
  %10 = icmp eq i64 %9, 0
  %11 = select i1 %7, i1 %10, i1 false
  br i1 %11, label %12, label %17

12:                                               ; preds = %1
  %13 = load i8, ptr %0, align 8, !tbaa !76
  %14 = zext i8 %13 to i64
  %15 = shl i64 %14, 63
  %16 = bitcast i64 %15 to double
  br label %143

17:                                               ; preds = %1
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 4
  %19 = load i32, ptr %18, align 4, !tbaa !86
  %20 = add i32 %19, 1150
  %21 = icmp sgt i32 %20, 2046
  br i1 %21, label %22, label %27

22:                                               ; preds = %17
  %23 = load i8, ptr %0, align 8, !tbaa !76
  %24 = trunc nuw i8 %23 to i1
  %25 = select i1 %24, double 0xFFE0000000000000, double 0x7FE0000000000000
  call void @llvm.lifetime.start.p0(ptr nonnull %4)
  store volatile double 2.000000e+00, ptr %4, align 8, !tbaa !73
  %.0..0..0..0. = load volatile double, ptr %4, align 8, !tbaa !73
  %26 = fmul double %25, %.0..0..0..0.
  call void @llvm.lifetime.end.p0(ptr nonnull %4)
  br label %143

27:                                               ; preds = %17
  %28 = icmp slt i32 %20, 1
  %29 = sub i32 -1074, %19
  %30 = select i1 %28, i32 %29, i32 75
  %31 = select i1 %28, i32 1023, i32 %20
  %32 = add i32 %31, -54
  %33 = icmp ugt i32 %30, 127
  br i1 %33, label %54, label %34

34:                                               ; preds = %27
  call void @llvm.lifetime.start.p0(ptr nonnull %3)
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %3, ptr noundef nonnull align 8 dereferenceable(16) %5, i64 16, i1 false), !tbaa.struct !128, !noalias !142
  %35 = icmp eq i32 %30, 0
  br i1 %35, label %36, label %38

36:                                               ; preds = %34
  %37 = load i64, ptr %3, align 8, !noalias !142
  br label %51

38:                                               ; preds = %34
  %39 = zext nneg i32 %30 to i64
  %40 = lshr i64 %39, 6
  %41 = and i64 %39, 63
  %42 = icmp eq i64 %41, 0
  %43 = getelementptr inbounds nuw i64, ptr %3, i64 %40
  %44 = load i64, ptr %43, align 8, !tbaa !93, !noalias !145
  %45 = icmp eq i64 %40, 0
  %46 = getelementptr inbounds nuw i8, ptr %3, i64 8
  %47 = load i64, ptr %46, align 8, !noalias !142
  %48 = select i1 %45, i64 %47, i64 0
  %49 = tail call i64 @llvm.fshr.i64(i64 %48, i64 %44, i64 %39)
  %50 = select i1 %42, i64 %44, i64 %49
  br label %51

51:                                               ; preds = %36, %38
  %52 = phi i64 [ %37, %36 ], [ %50, %38 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %3)
  %53 = and i64 %52, 4503599627370495
  br label %54

54:                                               ; preds = %27, %51
  %55 = phi i64 [ %53, %51 ], [ 0, %27 ]
  %56 = load i8, ptr %0, align 8, !tbaa !76
  %57 = zext i32 %31 to i64
  %58 = trunc nuw i8 %56 to i1
  %59 = shl i64 %57, 52
  %60 = or disjoint i64 %59, %55
  %61 = or i64 %60, -9223372036854775808
  %62 = and i64 %59, 9218868437227405312
  %63 = or disjoint i64 %55, %62
  %64 = select i1 %58, i64 %61, i64 %63
  %65 = bitcast i64 %64 to double
  %66 = add i32 %30, -1
  %67 = icmp ugt i32 %66, 127
  br i1 %67, label %92, label %68

68:                                               ; preds = %54
  %69 = zext nneg i32 %66 to i64
  call void @llvm.lifetime.start.p0(ptr nonnull %2)
  store i64 1, ptr %2, align 8, !noalias !148
  %70 = getelementptr inbounds nuw i8, ptr %2, i64 8
  store i64 0, ptr %70, align 8, !tbaa !79, !noalias !148
  %71 = icmp eq i32 %66, 0
  br i1 %71, label %89, label %72

72:                                               ; preds = %68
  %73 = lshr i64 %69, 6
  %74 = and i64 %69, 63
  %75 = xor i64 %73, 1
  %76 = getelementptr inbounds nuw i64, ptr %2, i64 %75
  %77 = load i64, ptr %76, align 8, !tbaa !93, !noalias !151
  %78 = icmp eq i64 %73, 0
  br i1 %78, label %81, label %79

79:                                               ; preds = %72
  %80 = shl i64 %77, %74
  br label %85

81:                                               ; preds = %72
  %82 = icmp eq i64 %74, 0
  %83 = tail call i64 @llvm.fshl.i64(i64 %77, i64 1, i64 %69)
  %84 = select i1 %82, i64 %77, i64 %83
  br label %85

85:                                               ; preds = %81, %79
  %86 = phi i64 [ %84, %81 ], [ %80, %79 ]
  %87 = phi i64 [ 1, %81 ], [ 0, %79 ]
  %88 = shl nuw i64 %87, %74
  br label %89

89:                                               ; preds = %68, %85
  %90 = phi i64 [ %86, %85 ], [ 0, %68 ]
  %91 = phi i64 [ %88, %85 ], [ 1, %68 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %2)
  br label %92

92:                                               ; preds = %54, %89
  %93 = phi i64 [ %90, %89 ], [ 0, %54 ]
  %94 = phi i64 [ %91, %89 ], [ 0, %54 ]
  %95 = tail call { i64, i1 } @llvm.usub.with.overflow.i64(i64 %94, i64 1)
  %96 = extractvalue { i64, i1 } %95, 1
  %97 = extractvalue { i64, i1 } %95, 0
  %98 = sext i1 %96 to i64
  %99 = add i64 %93, %98
  %100 = and i64 %94, %6
  %101 = and i64 %93, %9
  %102 = icmp eq i64 %100, 0
  %103 = icmp eq i64 %101, 0
  %104 = select i1 %102, i1 %103, i1 false
  %105 = and i64 %97, %6
  %106 = and i64 %99, %9
  %107 = icmp ne i64 %105, 0
  %108 = icmp ne i64 %106, 0
  %109 = select i1 %107, i1 true, i1 %108
  %110 = select i1 %104, i32 0, i32 2
  %111 = zext i1 %109 to i32
  %112 = or disjoint i32 %110, %111
  %113 = icmp slt i32 %32, 1
  br i1 %113, label %114, label %130

114:                                              ; preds = %92
  %115 = sub i32 1078, %31
  %116 = zext i32 %115 to i64
  %117 = shl i64 %116, 52
  %118 = and i64 %117, 9218868437227405312
  %119 = bitcast i64 %118 to double
  %120 = add nsw i32 %31, 968
  %121 = zext i32 %120 to i64
  %122 = shl i64 %121, 52
  %123 = and i64 %122, 9218868437227405312
  %124 = bitcast i64 %123 to double
  %125 = select i1 %58, double 0x8010000000000000, double 0x10000000000000
  %126 = uitofp nneg i32 %112 to double
  %127 = fmul double %119, %65
  %128 = tail call noundef double @llvm.fma.f64(double %125, double %126, double %127)
  %129 = fmul double %128, %124
  br label %143

130:                                              ; preds = %92
  %131 = zext nneg i32 %32 to i64
  %132 = shl i64 %131, 52
  %133 = or i64 %132, -9223372036854775808
  %134 = and i64 %132, 9218868437227405312
  %135 = select i1 %58, i64 %133, i64 %134
  %136 = bitcast i64 %135 to double
  %137 = uitofp nneg i32 %112 to double
  %138 = tail call noundef double @llvm.fma.f64(double %136, double %137, double %65)
  br i1 %28, label %139, label %143

139:                                              ; preds = %130
  %140 = bitcast double %138 to i64
  %141 = sub i64 %140, %59
  %142 = bitcast i64 %141 to double
  br label %143

143:                                              ; preds = %114, %130, %139, %22, %12
  %144 = phi double [ %16, %12 ], [ %26, %22 ], [ %129, %114 ], [ %142, %139 ], [ %138, %130 ]
  ret double %144
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.fshr.i64(i64, i64, i64) #8

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.fshl.i64(i64, i64, i64) #8

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare { i64, i1 } @llvm.usub.with.overflow.i64(i64, i64) #8

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare { i64, i1 } @llvm.uadd.with.overflow.i64(i64, i64) #8

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.ctlz.i64(i64, i1 immarg) #33

; Function Attrs: mustprogress nofree noinline norecurse nounwind memory(read, inaccessiblemem: readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local double @bucle_libm_cos(double noundef %0) local_unnamed_addr #28 {
  %2 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %3 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %4 = alloca double, align 8
  %5 = alloca %"struct.bucle_libm_rt::math::range_reduction_double_internal::LargeRangeReduction", align 8
  %6 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %7 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %8 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %9 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %10 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %11 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %12 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %13 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %12)
  call void @llvm.lifetime.start.p0(ptr nonnull %13)
  %14 = bitcast double %0 to i64
  %15 = lshr i64 %14, 52
  %16 = trunc nuw nsw i64 %15 to i16
  %17 = and i16 %16, 2047
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #45
  store i32 0, ptr %5, align 8, !tbaa !68
  %18 = getelementptr inbounds nuw i8, ptr %5, i64 8
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(40) %18, i8 0, i64 40, i1 false)
  %19 = icmp samesign ult i16 %17, 1039
  br i1 %19, label %20, label %38

20:                                               ; preds = %1
  %21 = icmp samesign ult i16 %17, 1016
  br i1 %21, label %22, label %28

22:                                               ; preds = %20
  %23 = icmp samesign ult i16 %17, 996
  br i1 %23, label %24, label %95

24:                                               ; preds = %22
  %25 = fcmp oeq double %0, 0.000000e+00
  br i1 %25, label %186, label %26

26:                                               ; preds = %24
  call void @llvm.lifetime.start.p0(ptr nonnull %4)
  store volatile double 1.000000e+00, ptr %4, align 8, !tbaa !73
  %.0..0..0..0. = load volatile double, ptr %4, align 8, !tbaa !73
  %27 = fadd double %.0..0..0..0., 0x8010000000000000
  store volatile double %27, ptr %4, align 8, !tbaa !73
  %.0..0..0..0.1 = load volatile double, ptr %4, align 8, !tbaa !73
  call void @llvm.lifetime.end.p0(ptr nonnull %4)
  br label %186

28:                                               ; preds = %20
  %29 = fmul double %0, 0x40445F306DC9C883
  %30 = tail call noundef double @llvm.roundeven.f64(double %29)
  %31 = tail call noundef double @llvm.fma.f64(double %30, double 0xBF9921FB54400000, double %0)
  %32 = tail call noundef double @llvm.fma.f64(double %30, double 0xBD70B4611A600000, double %31)
  %33 = fsub double %31, %32
  %34 = tail call noundef double @llvm.fma.f64(double %30, double 0xBD70B4611A600000, double %33)
  %35 = tail call noundef double @llvm.fma.f64(double %30, double 0xBB43198A2E037073, double %34)
  %36 = fptosi double %30 to i64
  %37 = trunc i64 %36 to i32
  br label %95

38:                                               ; preds = %1
  %39 = icmp eq i16 %17, 2047
  br i1 %39, label %186, label %40

40:                                               ; preds = %38
  %41 = trunc nuw nsw i64 %15 to i32
  %42 = and i32 %41, 2047
  %43 = add nsw i32 %42, -1085
  %44 = ashr i32 %43, 4
  %45 = add nsw i32 %44, 3
  store i32 %45, ptr %5, align 8, !tbaa !68
  %46 = and i32 %43, 15
  %47 = add nuw nsw i32 %46, 1085
  %48 = zext nneg i32 %47 to i64
  %49 = shl nuw nsw i64 %48, 52
  %50 = and i64 %14, -9218868437227405313
  %51 = or disjoint i64 %49, %50
  %52 = bitcast i64 %51 to double
  store i64 %51, ptr %18, align 8, !tbaa !72
  %53 = zext i32 %45 to i64
  %54 = getelementptr inbounds nuw [4 x double], ptr @_ZN13bucle_libm_rt4math31range_reduction_double_internalL24ONE_TWENTY_EIGHT_OVER_PIE, i64 %53
  %55 = load double, ptr %54, align 16, !tbaa !73
  %56 = fneg double %52
  %57 = fmul double %55, %56
  %58 = tail call noundef double @llvm.fma.f64(double %52, double %55, double %57)
  %59 = getelementptr inbounds nuw i8, ptr %54, i64 8
  %60 = load double, ptr %59, align 8, !tbaa !73
  %61 = fmul double %60, %52
  %62 = fneg double %61
  %63 = tail call noundef double @llvm.fma.f64(double %52, double %60, double %62)
  %64 = getelementptr inbounds nuw i8, ptr %54, i64 16
  %65 = load double, ptr %64, align 16, !tbaa !73
  %66 = fmul double %65, %52
  %67 = fneg double %66
  %68 = tail call noundef double @llvm.fma.f64(double %52, double %65, double %67)
  %69 = fadd double %58, %61
  %70 = tail call noundef double @llvm.roundeven.f64(double %69)
  %71 = fsub double %58, %70
  %72 = fadd double %61, %71
  %73 = getelementptr inbounds nuw i8, ptr %5, i64 16
  store double %72, ptr %73, align 8, !tbaa !74
  %74 = fadd double %63, %66
  %75 = fsub double %74, %63
  %76 = fsub double %66, %75
  %77 = getelementptr inbounds nuw i8, ptr %5, i64 32
  store double %76, ptr %77, align 8, !tbaa !73
  %78 = getelementptr inbounds nuw i8, ptr %5, i64 40
  store double %74, ptr %78, align 8, !tbaa !73
  %79 = getelementptr inbounds nuw i8, ptr %5, i64 24
  store double %68, ptr %79, align 8, !tbaa !75
  %80 = getelementptr inbounds nuw i8, ptr %54, i64 24
  %81 = load double, ptr %80, align 8, !tbaa !73
  %82 = tail call noundef double @llvm.fma.f64(double %52, double %81, double %68)
  %83 = fadd double %74, %72
  %84 = fsub double %83, %72
  %85 = fsub double %74, %84
  %86 = fadd double %76, %82
  %87 = fadd double %86, %85
  %88 = fmul double %83, 0x3F9921FB54442D18
  %89 = fneg double %88
  %90 = tail call noundef double @llvm.fma.f64(double %83, double 0x3F9921FB54442D18, double %89)
  %91 = tail call noundef double @llvm.fma.f64(double %83, double 0x3C31A62633145C07, double %90)
  %92 = tail call noundef double @llvm.fma.f64(double %87, double 0x3F9921FB54442D18, double %91)
  %93 = fptosi double %70 to i64
  %94 = trunc i64 %93 to i32
  br label %95

95:                                               ; preds = %40, %28, %22
  %96 = phi double [ %88, %40 ], [ %32, %28 ], [ %0, %22 ]
  %97 = phi double [ %92, %40 ], [ %35, %28 ], [ 0.000000e+00, %22 ]
  %98 = phi i32 [ %94, %40 ], [ %37, %28 ], [ 0, %22 ]
  %99 = fmul double %96, %96
  %100 = tail call noundef double @llvm.fma.f64(double %99, double 0x3FA5555555555555, double -5.000000e-01)
  %101 = tail call noundef double @llvm.fma.f64(double %99, double %100, double 1.000000e+00)
  %102 = fmul double %97, %101
  %103 = fmul double %96, -5.000000e-01
  %104 = tail call noundef double @llvm.fma.f64(double %96, double %103, double 1.000000e+00)
  %105 = fsub double 1.000000e+00, %104
  %106 = tail call noundef double @llvm.fma.f64(double %96, double %103, double %105)
  %107 = tail call noundef double @llvm.fma.f64(double %99, double 0x3FC5555555555555, double -1.000000e+00)
  %108 = fmul double %96, %97
  %109 = tail call noundef double @llvm.fma.f64(double %108, double %107, double %106)
  %110 = and i32 %98, 255
  %111 = xor i32 %110, 128
  %112 = zext nneg i32 %111 to i64
  %113 = getelementptr inbounds nuw { double, double }, ptr @_ZN13bucle_libm_rt4math31range_reduction_double_internal17SIN_K_PI_OVER_128E, i64 %112
  %114 = add i32 %98, 64
  %115 = and i32 %114, 255
  %116 = zext nneg i32 %115 to i64
  %117 = getelementptr inbounds nuw { double, double }, ptr @_ZN13bucle_libm_rt4math31range_reduction_double_internal17SIN_K_PI_OVER_128E, i64 %116
  %118 = insertelement <2 x double> poison, double %99, i64 0
  %119 = shufflevector <2 x double> %118, <2 x double> poison, <2 x i32> zeroinitializer
  %120 = tail call <2 x double> @llvm.fma.v2f64(<2 x double> %119, <2 x double> <double 0xBF2A01A01A01A01A, double 0x3EFA01A01A01A01A>, <2 x double> <double 0x3F81111111111111, double 0xBF56C16C16C16C17>)
  %121 = insertelement <2 x double> %119, double %96, i64 0
  %122 = fmul <2 x double> %119, %121
  %123 = tail call <2 x double> @llvm.fma.v2f64(<2 x double> %119, <2 x double> %120, <2 x double> <double 0xBFC5555555555555, double 0x3FA5555555555555>)
  %124 = insertelement <2 x double> poison, double %102, i64 0
  %125 = insertelement <2 x double> %124, double %109, i64 1
  %126 = tail call <2 x double> @llvm.fma.v2f64(<2 x double> %122, <2 x double> %123, <2 x double> %125)
  %127 = insertelement <2 x double> %121, double %104, i64 1
  %128 = fadd <2 x double> %127, %126
  %129 = fsub <2 x double> %128, %127
  %130 = fsub <2 x double> %126, %129
  %131 = extractelement <2 x double> %122, i64 0
  %132 = tail call double @llvm.fabs.f64(double %131)
  %133 = tail call noundef double @llvm.fma.f64(double %132, double 0x3CC0000000000000, double 0x3960000000000000)
  %134 = load <2 x double>, ptr %113, align 16, !tbaa !73
  %135 = load <2 x double>, ptr %117, align 16, !tbaa !73
  %136 = shufflevector <2 x double> %134, <2 x double> %135, <2 x i32> <i32 1, i32 3>
  %137 = fmul <2 x double> %136, %128
  %138 = fneg <2 x double> %137
  %139 = tail call <2 x double> @llvm.fma.v2f64(<2 x double> %128, <2 x double> %136, <2 x double> %138)
  %140 = shufflevector <2 x double> %134, <2 x double> %135, <2 x i32> <i32 0, i32 2>
  %141 = tail call <2 x double> @llvm.fma.v2f64(<2 x double> %128, <2 x double> %140, <2 x double> %139)
  %142 = tail call <2 x double> @llvm.fma.v2f64(<2 x double> %130, <2 x double> %136, <2 x double> %141)
  %143 = extractelement <2 x double> %137, i64 0
  %144 = extractelement <2 x double> %137, i64 1
  %145 = fadd double %143, %144
  %146 = fsub double %145, %144
  %147 = fsub double %145, %146
  %148 = fsub double %143, %146
  %149 = fsub double %144, %147
  %150 = fadd double %148, %149
  %151 = shufflevector <2 x double> %142, <2 x double> poison, <2 x i32> <i32 1, i32 poison>
  %152 = fadd <2 x double> %142, %151
  %153 = extractelement <2 x double> %152, i64 0
  %154 = fadd double %153, %150
  %155 = fadd double %133, %154
  %156 = fsub double %154, %133
  %157 = fadd double %145, %155
  %158 = fadd double %145, %156
  %159 = fcmp oeq double %157, %158
  br i1 %159, label %186, label %160

160:                                              ; preds = %95
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #45
  store i8 0, ptr %6, align 8, !tbaa !76
  %161 = getelementptr inbounds nuw i8, ptr %6, i64 4
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 4 dereferenceable(20) %161, i8 0, i64 20, i1 false)
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #45
  %162 = getelementptr inbounds nuw i8, ptr %7, i64 4
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 4 dereferenceable(20) %162, i8 0, i64 20, i1 false)
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #45
  %163 = getelementptr inbounds nuw i8, ptr %8, i64 4
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 4 dereferenceable(20) %163, i8 0, i64 20, i1 false)
  br i1 %19, label %164, label %165

164:                                              ; preds = %160
  call fastcc void @_ZN13bucle_libm_rt4math31range_reduction_double_internalL26range_reduction_small_f128Ed(ptr dead_on_unwind writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %6, double noundef %0)
  br label %166

165:                                              ; preds = %160
  call fastcc void @_ZNK13bucle_libm_rt4math31range_reduction_double_internal19LargeRangeReduction8accurateEv(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %6, ptr noundef nonnull align 8 dereferenceable(48) %5)
  br label %166

166:                                              ; preds = %165, %164
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #45
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %2, ptr noundef nonnull align 8 dereferenceable(24) %6, ptr noundef nonnull align 8 dereferenceable(24) %6)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #45
  call fastcc void @_ZN13bucle_libm_rt6fputilL8polyevalINS0_11DyadicFloatILy128EEEJS3_S3_S3_S3_S3_S3_EEENS_3cpp9enable_ifIXgtstT_Ly8EES6_E4typeERKS6_SA_DpRKT0_(ptr dead_on_unwind writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %3, ptr noundef nonnull align 8 dereferenceable(24) %2, ptr noundef nonnull align 8 dereferenceable(24) @__const._ZN13bucle_libm_rt4math20sincos_eval_internal11sincos_evalERKNS_6fputil11DyadicFloatILy128EEERS4_S7_.SIN_COEFFS, ptr noundef nonnull align 8 dereferenceable(24) getelementptr inbounds nuw (i8, ptr @__const._ZN13bucle_libm_rt4math20sincos_eval_internal11sincos_evalERKNS_6fputil11DyadicFloatILy128EEERS4_S7_.SIN_COEFFS, i64 24), ptr noundef nonnull align 8 dereferenceable(24) getelementptr inbounds nuw (i8, ptr @__const._ZN13bucle_libm_rt4math20sincos_eval_internal11sincos_evalERKNS_6fputil11DyadicFloatILy128EEERS4_S7_.SIN_COEFFS, i64 48), ptr noundef nonnull align 8 dereferenceable(24) getelementptr inbounds nuw (i8, ptr @__const._ZN13bucle_libm_rt4math20sincos_eval_internal11sincos_evalERKNS_6fputil11DyadicFloatILy128EEERS4_S7_.SIN_COEFFS, i64 72), ptr noundef nonnull align 8 dereferenceable(24) getelementptr inbounds nuw (i8, ptr @__const._ZN13bucle_libm_rt4math20sincos_eval_internal11sincos_evalERKNS_6fputil11DyadicFloatILy128EEERS4_S7_.SIN_COEFFS, i64 96), ptr noundef nonnull align 8 dereferenceable(24) getelementptr inbounds nuw (i8, ptr @__const._ZN13bucle_libm_rt4math20sincos_eval_internal11sincos_evalERKNS_6fputil11DyadicFloatILy128EEERS4_S7_.SIN_COEFFS, i64 120), ptr noundef nonnull align 8 dereferenceable(24) getelementptr inbounds nuw (i8, ptr @__const._ZN13bucle_libm_rt4math20sincos_eval_internal11sincos_evalERKNS_6fputil11DyadicFloatILy128EEERS4_S7_.SIN_COEFFS, i64 144))
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %7, ptr noundef nonnull align 8 dereferenceable(24) %6, ptr noundef nonnull align 8 dereferenceable(24) %3)
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #45
  call fastcc void @_ZN13bucle_libm_rt6fputilL8polyevalINS0_11DyadicFloatILy128EEEJS3_S3_S3_S3_S3_S3_EEENS_3cpp9enable_ifIXgtstT_Ly8EES6_E4typeERKS6_SA_DpRKT0_(ptr dead_on_unwind writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %8, ptr noundef nonnull align 8 dereferenceable(24) %2, ptr noundef nonnull align 8 dereferenceable(24) @__const._ZN13bucle_libm_rt4math20sincos_eval_internal11sincos_evalERKNS_6fputil11DyadicFloatILy128EEERS4_S7_.COS_COEFFS, ptr noundef nonnull align 8 dereferenceable(24) getelementptr inbounds nuw (i8, ptr @__const._ZN13bucle_libm_rt4math20sincos_eval_internal11sincos_evalERKNS_6fputil11DyadicFloatILy128EEERS4_S7_.COS_COEFFS, i64 24), ptr noundef nonnull align 8 dereferenceable(24) getelementptr inbounds nuw (i8, ptr @__const._ZN13bucle_libm_rt4math20sincos_eval_internal11sincos_evalERKNS_6fputil11DyadicFloatILy128EEERS4_S7_.COS_COEFFS, i64 48), ptr noundef nonnull align 8 dereferenceable(24) getelementptr inbounds nuw (i8, ptr @__const._ZN13bucle_libm_rt4math20sincos_eval_internal11sincos_evalERKNS_6fputil11DyadicFloatILy128EEERS4_S7_.COS_COEFFS, i64 72), ptr noundef nonnull align 8 dereferenceable(24) getelementptr inbounds nuw (i8, ptr @__const._ZN13bucle_libm_rt4math20sincos_eval_internal11sincos_evalERKNS_6fputil11DyadicFloatILy128EEERS4_S7_.COS_COEFFS, i64 96), ptr noundef nonnull align 8 dereferenceable(24) getelementptr inbounds nuw (i8, ptr @__const._ZN13bucle_libm_rt4math20sincos_eval_internal11sincos_evalERKNS_6fputil11DyadicFloatILy128EEERS4_S7_.COS_COEFFS, i64 120), ptr noundef nonnull align 8 dereferenceable(24) getelementptr inbounds nuw (i8, ptr @__const._ZN13bucle_libm_rt4math20sincos_eval_internal11sincos_evalERKNS_6fputil11DyadicFloatILy128EEERS4_S7_.COS_COEFFS, i64 144))
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #45
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #45
  %167 = and i32 %98, 64
  %168 = icmp eq i32 %167, 0
  %169 = and i32 %98, 63
  %170 = sub nuw nsw i32 64, %169
  %171 = select i1 %168, i32 %169, i32 %170
  %172 = zext nneg i32 %171 to i64
  %173 = getelementptr inbounds nuw %"struct.bucle_libm_rt::fputil::DyadicFloat", ptr @_ZN13bucle_libm_rt4math31range_reduction_double_internalL22SIN_K_PI_OVER_128_F128E, i64 %172
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %9, ptr noundef nonnull align 8 dereferenceable(24) %173, i64 24, i1 false), !tbaa.struct !78
  %174 = and i32 %98, 128
  %175 = icmp eq i32 %174, 0
  br i1 %175, label %176, label %177

176:                                              ; preds = %166
  store i8 1, ptr %9, align 8, !tbaa !76, !alias.scope !154
  br label %177

177:                                              ; preds = %176, %166
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #45
  %178 = select i1 %168, i32 %170, i32 %169
  %179 = zext nneg i32 %178 to i64
  %180 = getelementptr inbounds nuw %"struct.bucle_libm_rt::fputil::DyadicFloat", ptr @_ZN13bucle_libm_rt4math31range_reduction_double_internalL22SIN_K_PI_OVER_128_F128E, i64 %179
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %10, ptr noundef nonnull align 8 dereferenceable(24) %180, i64 24, i1 false), !tbaa.struct !78
  %181 = and i32 %114, 128
  %182 = icmp eq i32 %181, 0
  br i1 %182, label %184, label %183

183:                                              ; preds = %177
  store i8 1, ptr %10, align 8, !tbaa !76, !alias.scope !157
  br label %184

184:                                              ; preds = %183, %177
  call void @llvm.lifetime.start.p0(ptr nonnull %11) #45
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %12, ptr noundef nonnull align 8 dereferenceable(24) %10, ptr noundef nonnull align 8 dereferenceable(24) %8)
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %13, ptr noundef nonnull align 8 dereferenceable(24) %9, ptr noundef nonnull align 8 dereferenceable(24) %7)
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %11, ptr dead_on_return noundef nonnull %12, ptr dead_on_return noundef nonnull %13)
  %185 = call fastcc noundef double @_ZNK13bucle_libm_rt6fputil11DyadicFloatILy128EE7fast_asIdLb0EvEET_v(ptr noundef nonnull align 8 dereferenceable(24) %11)
  call void @llvm.lifetime.end.p0(ptr nonnull %11) #45
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #45
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #45
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #45
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #45
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #45
  br label %186

186:                                              ; preds = %24, %26, %38, %95, %184
  %187 = phi double [ %185, %184 ], [ %.0..0..0..0.1, %26 ], [ %157, %95 ], [ 1.000000e+00, %24 ], [ 0x7FF8000000000000, %38 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #45
  call void @llvm.lifetime.end.p0(ptr nonnull %12)
  call void @llvm.lifetime.end.p0(ptr nonnull %13)
  ret double %187
}

; Function Attrs: mustprogress nofree noinline norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local double @bucle_libm_atan2(double noundef %0, double noundef %1) local_unnamed_addr #34 {
  %3 = bitcast double %1 to i64
  %4 = bitcast double %0 to i64
  %5 = icmp slt i64 %3, 0
  %6 = icmp slt i64 %4, 0
  %7 = insertelement <2 x double> poison, double %1, i64 0
  %8 = insertelement <2 x double> %7, double %0, i64 1
  %9 = tail call <2 x double> @llvm.fabs.v2f64(<2 x double> %8)
  %10 = bitcast <2 x double> %9 to <2 x i64>
  %11 = extractelement <2 x i64> %10, i64 1
  %12 = extractelement <2 x i64> %10, i64 0
  %13 = icmp samesign ult i64 %12, %11
  %14 = tail call i64 @llvm.umin.i64(i64 %12, i64 %11)
  %15 = tail call i64 @llvm.umax.i64(i64 %12, i64 %11)
  %16 = bitcast i64 %14 to double
  %17 = bitcast i64 %15 to double
  %18 = icmp samesign ugt i64 %15, 8646911284551352319
  %19 = icmp samesign ult i64 %14, 576460752303423488
  %20 = or i1 %18, %19
  br i1 %20, label %21, label %64

21:                                               ; preds = %2
  %22 = icmp samesign ugt i64 %12, 9218868437227405312
  %23 = icmp samesign ugt i64 %11, 9218868437227405312
  %24 = select i1 %22, i1 true, i1 %23
  br i1 %24, label %152, label %25

25:                                               ; preds = %21
  %26 = fcmp oeq double %1, 0.000000e+00
  %27 = icmp eq i64 %12, 9218868437227405312
  %28 = select i1 %27, i32 2, i32 1
  %29 = select i1 %26, i32 0, i32 %28
  %30 = fcmp oeq double %0, 0.000000e+00
  br i1 %30, label %50, label %31

31:                                               ; preds = %25
  %32 = icmp ne i64 %11, 9218868437227405312
  %33 = select i1 %32, i64 1, i64 2
  %34 = icmp eq i32 %29, 1
  %35 = and i1 %32, %34
  br i1 %35, label %36, label %50

36:                                               ; preds = %31
  br i1 %19, label %37, label %41

37:                                               ; preds = %36
  %38 = fmul double %16, 0x43F0000000000000
  %39 = fmul double %17, 0x43F0000000000000
  %40 = select i1 %18, double %17, double %39
  br label %45

41:                                               ; preds = %36
  br i1 %18, label %42, label %45

42:                                               ; preds = %41
  %43 = fmul double %17, 0x3BF0000000000000
  %44 = fmul double %16, 0x3BF0000000000000
  br label %45

45:                                               ; preds = %42, %41, %37
  %46 = phi double [ %40, %37 ], [ %43, %42 ], [ %17, %41 ]
  %47 = phi double [ %38, %37 ], [ %44, %42 ], [ %16, %41 ]
  %48 = bitcast double %47 to i64
  %49 = bitcast double %46 to i64
  br label %64

50:                                               ; preds = %31, %25
  %51 = phi i64 [ %33, %31 ], [ 0, %25 ]
  %52 = getelementptr inbounds nuw [3 x [2 x { double, double }]], ptr @__const._ZN13bucle_libm_rt4mathL5atan2Edd.EXCEPTS, i64 %51
  %53 = zext nneg i32 %29 to i64
  %54 = getelementptr inbounds nuw [2 x { double, double }], ptr %52, i64 %53
  %55 = select i1 %5, i64 16, i64 0
  %56 = getelementptr inbounds nuw i8, ptr %54, i64 %55
  %57 = load double, ptr %56, align 16, !tbaa !73
  %58 = select i1 %5, i64 24, i64 8
  %59 = getelementptr inbounds nuw i8, ptr %54, i64 %58
  %60 = load double, ptr %59, align 8, !tbaa !73
  %61 = select i1 %6, double -1.000000e+00, double 1.000000e+00
  %62 = fmul double %61, %57
  %63 = tail call noundef double @llvm.fma.f64(double %61, double %60, double %62)
  br label %152

64:                                               ; preds = %45, %2
  %65 = phi double [ %46, %45 ], [ %17, %2 ]
  %66 = phi double [ %47, %45 ], [ %16, %2 ]
  %67 = phi i64 [ %49, %45 ], [ %15, %2 ]
  %68 = phi i64 [ %48, %45 ], [ %14, %2 ]
  %69 = lshr i64 %68, 52
  %70 = trunc nuw nsw i64 %69 to i32
  %71 = lshr i64 %67, 52
  %72 = trunc nuw nsw i64 %71 to i32
  %73 = xor i1 %6, %5
  %74 = xor i1 %73, %13
  %75 = select i1 %74, double -1.000000e+00, double 1.000000e+00
  %76 = select i1 %5, ptr getelementptr inbounds nuw (i8, ptr @__const._ZN13bucle_libm_rt4mathL5atan2Edd.CONST_ADJ, i64 64), ptr @__const._ZN13bucle_libm_rt4mathL5atan2Edd.CONST_ADJ
  %77 = lshr i64 %4, 63
  %78 = getelementptr inbounds nuw [2 x { double, double }], ptr %76, i64 %77
  %79 = select i1 %13, i64 16, i64 0
  %80 = getelementptr inbounds nuw i8, ptr %78, i64 %79
  %81 = load double, ptr %80, align 16, !tbaa !73
  %82 = getelementptr inbounds nuw i8, ptr %80, i64 8
  %83 = load double, ptr %82, align 8, !tbaa !73
  %84 = sub nsw i32 %72, %70
  %85 = icmp ugt i32 %84, 54
  br i1 %85, label %86, label %91

86:                                               ; preds = %64
  %87 = fdiv double %66, %65
  %88 = fadd double %87, %81
  %89 = fmul double %75, %88
  %90 = tail call noundef double @llvm.fma.f64(double %75, double %83, double %89)
  br label %152

91:                                               ; preds = %64
  %92 = fmul double %66, 6.400000e+01
  %93 = fdiv double %92, %65
  %94 = tail call noundef double @llvm.roundeven.f64(double %93)
  %95 = fptoui double %94 to i32
  %96 = fmul double %94, 1.562500e-02
  %97 = fmul double %66, %96
  %98 = fneg double %97
  %99 = tail call noundef double @llvm.fma.f64(double %66, double %96, double %98)
  %100 = fmul double %65, %96
  %101 = fneg double %100
  %102 = tail call noundef double @llvm.fma.f64(double %65, double %96, double %101)
  %103 = fsub double %66, %100
  %104 = fneg double %102
  %105 = fsub double %103, %102
  %106 = fsub double %105, %103
  %107 = fsub double %104, %106
  %108 = fadd double %65, %97
  %109 = fsub double %108, %65
  %110 = fsub double %97, %109
  %111 = fadd double %99, %110
  %112 = fdiv double 1.000000e+00, %108
  %113 = fmul double %105, %112
  %114 = fneg double %113
  %115 = tail call noundef double @llvm.fma.f64(double %108, double %114, double %105)
  %116 = tail call noundef double @llvm.fma.f64(double %111, double %114, double %107)
  %117 = fadd double %115, %116
  %118 = fmul double %112, %117
  %119 = fmul double %113, %113
  %120 = tail call noundef double @llvm.fma.f64(double %119, double 2.000000e-01, double 0xBFD5555555555555)
  %121 = tail call noundef double @llvm.fma.f64(double %119, double 0x3FBC71C71C71C71C, double 0xBFC2492492492492)
  %122 = fmul double %113, %119
  %123 = fmul double %119, %119
  %124 = tail call noundef double @llvm.fma.f64(double %123, double %121, double %120)
  %125 = fsub double %123, %119
  %126 = tail call noundef double @llvm.fma.f64(double %125, double %118, double %118)
  %127 = tail call noundef double @llvm.fma.f64(double %122, double %124, double %126)
  %128 = zext i32 %95 to i64
  %129 = getelementptr inbounds nuw { double, double }, ptr @_ZN13bucle_libm_rt13atan_internalL6ATAN_IE, i64 %128
  %130 = getelementptr inbounds nuw i8, ptr %129, i64 8
  %131 = load double, ptr %130, align 8, !tbaa !160, !noalias !161
  %132 = fadd double %113, %131
  %133 = fsub double %132, %131
  %134 = fsub double %113, %133
  %135 = load double, ptr %129, align 16, !tbaa !164, !noalias !161
  %136 = fadd double %127, %135
  %137 = fadd double %136, %134
  %138 = fadd double %132, %137
  %139 = fsub double %138, %132
  %140 = fsub double %137, %139
  %141 = fadd double %83, %138
  %142 = fsub double %141, %83
  %143 = fsub double %138, %142
  %144 = fadd double %81, %140
  %145 = fadd double %143, %144
  %146 = fadd double %141, %145
  %147 = fsub double %146, %141
  %148 = fsub double %145, %147
  %149 = fmul double %75, %146
  %150 = fmul double %75, %148
  %151 = fadd double %149, %150
  br label %152

152:                                              ; preds = %21, %50, %86, %91
  %153 = phi double [ %63, %50 ], [ %151, %91 ], [ 0x7FF8000000000000, %21 ], [ %90, %86 ]
  ret double %153
}

; Function Attrs: mustprogress nofree noinline norecurse nounwind memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local noundef double @bucle_libm_exp(double noundef %0) local_unnamed_addr #35 {
  %2 = tail call fastcc noundef double @_ZN13bucle_libm_rt4mathL3expEd(double noundef %0)
  ret double %2
}

; Function Attrs: inlinehint mustprogress nofree norecurse nounwind memory(readwrite, argmem: read, target_mem0: none, target_mem1: none) uwtable
define internal fastcc noundef double @_ZN13bucle_libm_rt4mathL3expEd(double noundef %0) unnamed_addr #36 {
  %2 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %3 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %4 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %5 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %6 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %7 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %8 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %9 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %10 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %11 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %12 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %13 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %14 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %15 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %16 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %17 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %18 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %19 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %20 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %21 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %22 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %23 = bitcast double %0 to i64
  %24 = icmp ugt i64 %23, -4573606559926636463
  %25 = add i64 %23, -4649454530587146736
  %26 = icmp ult i64 %25, 8942409144817010192
  %27 = add i64 %23, 4573606559926636462
  %28 = icmp ult i64 %27, 8942098198476017582
  %29 = or i1 %28, %26
  br i1 %29, label %30, label %65

30:                                               ; preds = %1
  %31 = tail call double @llvm.fabs.f64(double %0)
  %32 = bitcast double %31 to i64
  %33 = icmp samesign ult i64 %32, 4368491638549381121
  br i1 %33, label %34, label %36

34:                                               ; preds = %30
  %35 = fadd double %0, 1.000000e+00
  br label %489

36:                                               ; preds = %30
  br i1 %24, label %37, label %53

37:                                               ; preds = %36
  %38 = icmp eq i64 %32, 9218868437227405312
  br i1 %38, label %489, label %39

39:                                               ; preds = %37
  %40 = icmp samesign ugt i64 %32, 9218868437227405312
  br i1 %40, label %489, label %41

41:                                               ; preds = %39
  %42 = load volatile float, ptr @_ZZN13bucle_libm_rt6fputil7generic15quick_get_roundEvE1x, align 4, !tbaa !165
  %43 = fadd float %42, 0x3FF0000020000000
  %44 = fsub float -1.000000e+00, %42
  %45 = fadd float %43, %44
  %46 = fcmp oeq float %45, 0.000000e+00
  %47 = fcmp oeq float %45, 0x3E80000000000000
  %48 = or i1 %46, %47
  br i1 %48, label %489, label %49

49:                                               ; preds = %41
  %50 = fadd float %42, 2.000000e+00
  %51 = fcmp oeq float %50, 2.000000e+00
  br i1 %51, label %52, label %489

52:                                               ; preds = %49
  br label %489

53:                                               ; preds = %36
  %54 = icmp ult i64 %23, 9218868437227405312
  br i1 %54, label %55, label %63

55:                                               ; preds = %53
  %56 = load volatile float, ptr @_ZZN13bucle_libm_rt6fputil7generic15quick_get_roundEvE1x, align 4, !tbaa !165
  %57 = fadd float %56, 0x3FF0000020000000
  %58 = fsub float -1.000000e+00, %56
  %59 = fadd float %57, %58
  %60 = fcmp oeq float %59, 0.000000e+00
  %61 = fcmp oeq float %59, 0x3E80000000000000
  %62 = or i1 %60, %61
  br i1 %62, label %489, label %63

63:                                               ; preds = %55, %53
  %64 = fadd double %0, 0x7FF0000000000000
  br label %489

65:                                               ; preds = %1
  %66 = tail call noundef double @llvm.fma.f64(double %0, double 0x3FF71547652B82FE, double 0x4148000000040000)
  %67 = bitcast double %66 to i64
  %68 = lshr i64 %67, 19
  %69 = trunc i64 %68 to i32
  %70 = sitofp i32 %69 to double
  %71 = lshr i32 %69, 6
  %72 = and i32 %71, 63
  %73 = and i32 %69, 63
  %74 = ashr i32 %69, 12
  %75 = icmp slt i32 %74, -1021
  %76 = zext nneg i32 %72 to i64
  %77 = getelementptr inbounds nuw %"struct.bucle_libm_rt::fputil::TripleDouble", ptr @_ZN13bucle_libm_rtL9EXP2_MID1E, i64 %76
  %78 = getelementptr inbounds nuw i8, ptr %77, i64 8
  %79 = load double, ptr %78, align 8
  %80 = getelementptr inbounds nuw i8, ptr %77, i64 16
  %81 = load double, ptr %80, align 8
  %82 = and i64 %68, 63
  %83 = getelementptr inbounds nuw %"struct.bucle_libm_rt::fputil::TripleDouble", ptr @_ZN13bucle_libm_rtL9EXP2_MID2E, i64 %82
  %84 = getelementptr inbounds nuw i8, ptr %83, i64 8
  %85 = load double, ptr %84, align 8
  %86 = getelementptr inbounds nuw i8, ptr %83, i64 16
  %87 = load double, ptr %86, align 8
  %88 = fmul double %81, %87
  %89 = fneg double %88
  %90 = tail call noundef double @llvm.fma.f64(double %81, double %87, double %89)
  %91 = tail call noundef double @llvm.fma.f64(double %81, double %85, double %90)
  %92 = tail call noundef double @llvm.fma.f64(double %79, double %87, double %91)
  %93 = tail call noundef double @llvm.fma.f64(double %70, double 0xBF262E42FF000000, double %0)
  %94 = tail call noundef double @llvm.fma.f64(double %70, double 0x3D0718432A1B0E26, double %93)
  %95 = fmul double %94, %88
  %96 = fmul double %94, %94
  %97 = tail call noundef double @llvm.fma.f64(double %94, double 5.000000e-01, double 1.000000e+00)
  %98 = tail call noundef double @llvm.fma.f64(double %94, double 0x3FA5555555555555, double 0x3FC5555555555555)
  %99 = tail call noundef double @llvm.fma.f64(double %96, double %98, double %97)
  %100 = tail call noundef double @llvm.fma.f64(double %99, double %95, double %92)
  %101 = bitcast double %81 to i64
  %102 = bitcast double %79 to i64
  %103 = bitcast double %87 to i64
  %104 = bitcast double %85 to i64
  br i1 %75, label %105, label %136

105:                                              ; preds = %65
  %106 = add nsw i32 %74, 1022
  %107 = zext i32 %106 to i64
  %108 = shl i64 %107, 52
  %109 = bitcast double %88 to i64
  %110 = add i64 %108, %109
  %111 = bitcast i64 %110 to double
  %112 = fcmp une double %100, 0.000000e+00
  %113 = bitcast double %100 to i64
  %114 = add i64 %108, %113
  %115 = bitcast i64 %114 to double
  %116 = select i1 %112, double %115, double 0.000000e+00
  %117 = fsub double 1.000000e+00, %111
  %118 = fcmp ogt double %117, %116
  %119 = select i1 %118, double 0x3CB0030000000000, double 0x3C08000000000000
  %120 = select i1 %118, double 1.000000e+00, double 0.000000e+00
  %121 = bitcast double %119 to i64
  %122 = add i64 %108, %121
  %123 = bitcast i64 %122 to double
  %124 = fadd double %116, %123
  %125 = fsub double %116, %123
  %126 = fadd double %124, %111
  %127 = fadd double %120, %126
  %128 = fadd double %125, %111
  %129 = fadd double %120, %128
  %130 = fcmp oeq double %127, %129
  br i1 %130, label %131, label %148

131:                                              ; preds = %105
  %132 = select i1 %118, i64 -4607182418800017408, i64 -4602678819172646912
  %133 = bitcast double %127 to i64
  %134 = add i64 %132, %133
  %135 = bitcast i64 %134 to double
  br label %489

136:                                              ; preds = %65
  %137 = fadd double %100, 0x3C08000000000000
  %138 = fadd double %88, %137
  %139 = fadd double %100, 0xBC08000000000000
  %140 = fadd double %88, %139
  %141 = fcmp oeq double %138, %140
  br i1 %141, label %142, label %148

142:                                              ; preds = %136
  %143 = zext i32 %74 to i64
  %144 = shl i64 %143, 52
  %145 = bitcast double %138 to i64
  %146 = add i64 %144, %145
  %147 = bitcast i64 %146 to double
  br label %489

148:                                              ; preds = %136, %105
  %149 = fmul double %70, 0x3D0718432A000000
  %150 = fmul double %70, 0x3B0B0E2633FE0685
  %151 = fadd double %93, %149
  %152 = fsub double %151, %93
  %153 = fsub double %149, %152
  %154 = fadd double %150, %153
  %155 = fmul double %151, 0x3F56C16C16C16C17
  %156 = fneg double %155
  %157 = tail call noundef double @llvm.fma.f64(double %151, double 0x3F56C16C16C16C17, double %156)
  %158 = tail call noundef double @llvm.fma.f64(double %151, double 0xBBEF49F49F49F49F, double %157)
  %159 = tail call noundef double @llvm.fma.f64(double %154, double 0x3F56C16C16C16C17, double %158)
  %160 = fadd double %155, 0x3F81111111111111
  %161 = fadd double %160, 0xBF81111111111111
  %162 = fsub double %155, %161
  %163 = fadd double %159, 0x3C01111111111111
  %164 = fadd double %162, %163
  %165 = fadd double %160, %164
  %166 = fsub double %160, %165
  %167 = fadd double %164, %166
  %168 = fmul double %151, %165
  %169 = fneg double %168
  %170 = tail call noundef double @llvm.fma.f64(double %151, double %165, double %169)
  %171 = tail call noundef double @llvm.fma.f64(double %151, double %167, double %170)
  %172 = tail call noundef double @llvm.fma.f64(double %154, double %165, double %171)
  %173 = fadd double %168, 0x3FA5555555555555
  %174 = fadd double %173, 0xBFA5555555555555
  %175 = fsub double %168, %174
  %176 = fadd double %172, 0x3C45555555555555
  %177 = fadd double %175, %176
  %178 = fadd double %173, %177
  %179 = fsub double %173, %178
  %180 = fadd double %177, %179
  %181 = fmul double %151, %178
  %182 = fneg double %181
  %183 = tail call noundef double @llvm.fma.f64(double %151, double %178, double %182)
  %184 = tail call noundef double @llvm.fma.f64(double %151, double %180, double %183)
  %185 = tail call noundef double @llvm.fma.f64(double %154, double %178, double %184)
  %186 = fadd double %181, 0x3FC5555555555555
  %187 = fadd double %186, 0xBFC5555555555555
  %188 = fsub double %181, %187
  %189 = fadd double %185, 0x3C65555555555555
  %190 = fadd double %188, %189
  %191 = fadd double %186, %190
  %192 = fsub double %186, %191
  %193 = fadd double %190, %192
  %194 = fmul double %151, %191
  %195 = fneg double %194
  %196 = tail call noundef double @llvm.fma.f64(double %151, double %191, double %195)
  %197 = tail call noundef double @llvm.fma.f64(double %151, double %193, double %196)
  %198 = tail call noundef double @llvm.fma.f64(double %154, double %191, double %197)
  %199 = fadd double %194, 5.000000e-01
  %200 = fadd double %199, -5.000000e-01
  %201 = fsub double %194, %200
  %202 = fadd double %198, 0.000000e+00
  %203 = fadd double %201, %202
  %204 = fadd double %199, %203
  %205 = fsub double %199, %204
  %206 = fadd double %203, %205
  %207 = fmul double %151, %204
  %208 = fneg double %207
  %209 = tail call noundef double @llvm.fma.f64(double %151, double %204, double %208)
  %210 = tail call noundef double @llvm.fma.f64(double %151, double %206, double %209)
  %211 = tail call noundef double @llvm.fma.f64(double %154, double %204, double %210)
  %212 = fadd double %207, 1.000000e+00
  %213 = fadd double %212, -1.000000e+00
  %214 = fsub double %207, %213
  %215 = fadd double %211, 0.000000e+00
  %216 = fadd double %214, %215
  %217 = fadd double %212, %216
  %218 = fsub double %212, %217
  %219 = fadd double %216, %218
  %220 = fmul double %151, %217
  %221 = fneg double %220
  %222 = tail call noundef double @llvm.fma.f64(double %151, double %217, double %221)
  %223 = tail call noundef double @llvm.fma.f64(double %151, double %219, double %222)
  %224 = tail call noundef double @llvm.fma.f64(double %154, double %217, double %223)
  %225 = fadd double %220, 1.000000e+00
  %226 = fadd double %225, -1.000000e+00
  %227 = fsub double %220, %226
  %228 = fadd double %224, 0.000000e+00
  %229 = fadd double %227, %228
  %230 = fadd double %225, %229
  %231 = fsub double %225, %230
  %232 = fadd double %229, %231
  %233 = fmul double %230, %88
  %234 = fneg double %233
  %235 = tail call noundef double @llvm.fma.f64(double %88, double %230, double %234)
  %236 = tail call noundef double @llvm.fma.f64(double %88, double %232, double %235)
  %237 = tail call noundef double @llvm.fma.f64(double %92, double %230, double %236)
  br i1 %75, label %238, label %269

238:                                              ; preds = %148
  %239 = add nsw i32 %74, 1022
  %240 = zext i32 %239 to i64
  %241 = shl i64 %240, 52
  %242 = bitcast double %233 to i64
  %243 = add i64 %241, %242
  %244 = bitcast i64 %243 to double
  %245 = fcmp une double %237, 0.000000e+00
  %246 = bitcast double %237 to i64
  %247 = add i64 %241, %246
  %248 = bitcast i64 %247 to double
  %249 = select i1 %245, double %248, double 0.000000e+00
  %250 = fsub double 1.000000e+00, %244
  %251 = fcmp ogt double %250, %249
  %252 = select i1 %251, double 0x3CB0000000000020, double 0x39C0000000000000
  %253 = select i1 %251, double 1.000000e+00, double 0.000000e+00
  %254 = bitcast double %252 to i64
  %255 = add i64 %241, %254
  %256 = bitcast i64 %255 to double
  %257 = fadd double %249, %256
  %258 = fsub double %249, %256
  %259 = fadd double %257, %244
  %260 = fadd double %253, %259
  %261 = fadd double %258, %244
  %262 = fadd double %253, %261
  %263 = fcmp oeq double %260, %262
  br i1 %263, label %264, label %281

264:                                              ; preds = %238
  %265 = select i1 %251, i64 -4607182418800017408, i64 -4602678819172646912
  %266 = bitcast double %260 to i64
  %267 = add i64 %265, %266
  %268 = bitcast i64 %267 to double
  br label %489

269:                                              ; preds = %148
  %270 = fadd double %237, 0x39C0000000000000
  %271 = fadd double %233, %270
  %272 = fadd double %237, 0xB9C0000000000000
  %273 = fadd double %233, %272
  %274 = fcmp oeq double %271, %273
  br i1 %274, label %275, label %281

275:                                              ; preds = %269
  %276 = zext i32 %74 to i64
  %277 = shl i64 %276, 52
  %278 = bitcast double %271 to i64
  %279 = add i64 %277, %278
  %280 = bitcast i64 %279 to double
  br label %489

281:                                              ; preds = %269, %238
  call void @llvm.lifetime.start.p0(ptr nonnull %22) #45
  tail call void @llvm.experimental.noalias.scope.decl(metadata !167)
  call void @llvm.lifetime.start.p0(ptr nonnull %6)
  call void @llvm.lifetime.start.p0(ptr nonnull %7)
  call void @llvm.lifetime.start.p0(ptr nonnull %8)
  call void @llvm.lifetime.start.p0(ptr nonnull %9)
  call void @llvm.lifetime.start.p0(ptr nonnull %11)
  call void @llvm.lifetime.start.p0(ptr nonnull %12)
  call void @llvm.lifetime.start.p0(ptr nonnull %13)
  call void @llvm.lifetime.start.p0(ptr nonnull %14)
  call void @llvm.lifetime.start.p0(ptr nonnull %16)
  call void @llvm.lifetime.start.p0(ptr nonnull %17)
  call void @llvm.lifetime.start.p0(ptr nonnull %18)
  call void @llvm.lifetime.start.p0(ptr nonnull %19)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #45, !noalias !167
  %282 = getelementptr inbounds nuw i8, ptr %6, i64 4
  %283 = bitcast double %93 to i64
  %284 = lshr i64 %283, 63
  %285 = trunc nuw nsw i64 %284 to i8
  store i8 %285, ptr %6, align 8, !tbaa !76, !noalias !167
  %286 = lshr i64 %283, 52
  %287 = trunc nuw nsw i64 %286 to i32
  %288 = and i32 %287, 2047
  %289 = fcmp oeq double %93, 0.000000e+00
  %290 = icmp eq i32 %288, 0
  %291 = add nsw i32 %288, -1075
  %292 = select i1 %290, i32 -1074, i32 %291
  %293 = select i1 %289, i32 -52, i32 %292
  store i32 %293, ptr %282, align 4, !tbaa !86, !noalias !167
  %294 = and i64 %283, 9218868437227405312
  %295 = icmp eq i64 %294, 0
  %296 = and i64 %283, 4503599627370495
  %297 = or disjoint i64 %296, 4503599627370496
  %298 = select i1 %295, i64 %296, i64 %297
  %299 = icmp eq i64 %298, 0
  br i1 %299, label %305, label %300

300:                                              ; preds = %281
  %301 = tail call range(i64 0, 65) i64 @llvm.ctlz.i64(i64 %298, i1 true)
  %302 = trunc nuw nsw i64 %301 to i32
  %reass.sub = sub nsw i32 %293, %302
  %303 = add nsw i32 %reass.sub, -64
  store i32 %303, ptr %282, align 4, !tbaa !86, !noalias !167
  %304 = shl i64 %298, %301
  br label %305

305:                                              ; preds = %300, %281
  %306 = phi i64 [ %304, %300 ], [ 0, %281 ]
  %307 = getelementptr inbounds nuw i8, ptr %6, i64 16
  %308 = getelementptr inbounds nuw i8, ptr %6, i64 8
  store i64 0, ptr %308, align 8, !noalias !167
  store i64 %306, ptr %307, align 8, !tbaa !79, !noalias !167
  %309 = getelementptr inbounds nuw i8, ptr %8, i64 4
  %310 = bitcast double %149 to i64
  %311 = lshr i64 %310, 63
  %312 = trunc nuw nsw i64 %311 to i8
  store i8 %312, ptr %8, align 8, !tbaa !76, !noalias !167
  %313 = lshr i64 %310, 52
  %314 = trunc nuw nsw i64 %313 to i32
  %315 = and i32 %314, 2047
  %316 = fcmp oeq double %149, 0.000000e+00
  %317 = icmp eq i32 %315, 0
  %318 = add nsw i32 %315, -1075
  %319 = select i1 %317, i32 -1074, i32 %318
  %320 = select i1 %316, i32 -52, i32 %319
  store i32 %320, ptr %309, align 4, !tbaa !86, !noalias !167
  %321 = and i64 %310, 9218868437227405312
  %322 = icmp eq i64 %321, 0
  %323 = and i64 %310, 4503599627370495
  %324 = or disjoint i64 %323, 4503599627370496
  %325 = select i1 %322, i64 %323, i64 %324
  %326 = icmp eq i64 %325, 0
  br i1 %326, label %332, label %327

327:                                              ; preds = %305
  %328 = tail call range(i64 0, 65) i64 @llvm.ctlz.i64(i64 %325, i1 true)
  %329 = trunc nuw nsw i64 %328 to i32
  %reass.sub20 = sub nsw i32 %320, %329
  %330 = add nsw i32 %reass.sub20, -64
  store i32 %330, ptr %309, align 4, !tbaa !86, !noalias !167
  %331 = shl i64 %325, %328
  br label %332

332:                                              ; preds = %327, %305
  %333 = phi i64 [ %331, %327 ], [ 0, %305 ]
  %334 = getelementptr inbounds nuw i8, ptr %8, i64 16
  %335 = getelementptr inbounds nuw i8, ptr %8, i64 8
  store i64 0, ptr %335, align 8, !noalias !167
  store i64 %333, ptr %334, align 8, !tbaa !79, !noalias !167
  %336 = getelementptr inbounds nuw i8, ptr %9, i64 4
  %337 = bitcast double %150 to i64
  %338 = lshr i64 %337, 63
  %339 = trunc nuw nsw i64 %338 to i8
  store i8 %339, ptr %9, align 8, !tbaa !76, !noalias !167
  %340 = lshr i64 %337, 52
  %341 = trunc nuw nsw i64 %340 to i32
  %342 = and i32 %341, 2047
  %343 = fcmp oeq double %150, 0.000000e+00
  %344 = icmp eq i32 %342, 0
  %345 = add nsw i32 %342, -1075
  %346 = select i1 %344, i32 -1074, i32 %345
  %347 = select i1 %343, i32 -52, i32 %346
  store i32 %347, ptr %336, align 4, !tbaa !86, !noalias !167
  %348 = and i64 %337, 9218868437227405312
  %349 = icmp eq i64 %348, 0
  %350 = and i64 %337, 4503599627370495
  %351 = or disjoint i64 %350, 4503599627370496
  %352 = select i1 %349, i64 %350, i64 %351
  %353 = icmp eq i64 %352, 0
  br i1 %353, label %359, label %354

354:                                              ; preds = %332
  %355 = tail call range(i64 0, 65) i64 @llvm.ctlz.i64(i64 %352, i1 true)
  %356 = trunc nuw nsw i64 %355 to i32
  %reass.sub21 = sub nsw i32 %347, %356
  %357 = add nsw i32 %reass.sub21, -64
  store i32 %357, ptr %336, align 4, !tbaa !86, !noalias !167
  %358 = shl i64 %352, %355
  br label %359

359:                                              ; preds = %354, %332
  %360 = phi i64 [ %358, %354 ], [ 0, %332 ]
  %361 = getelementptr inbounds nuw i8, ptr %9, i64 16
  %362 = getelementptr inbounds nuw i8, ptr %9, i64 8
  store i64 0, ptr %362, align 8, !noalias !167
  store i64 %360, ptr %361, align 8, !tbaa !79, !noalias !167
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %7, ptr dead_on_return noundef nonnull %8, ptr dead_on_return noundef nonnull %9), !noalias !167
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %5, ptr dead_on_return noundef nonnull %6, ptr dead_on_return noundef nonnull %7), !noalias !167
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #45, !noalias !167
  %363 = getelementptr inbounds nuw i8, ptr %11, i64 4
  %364 = lshr i64 %101, 63
  %365 = trunc nuw nsw i64 %364 to i8
  store i8 %365, ptr %11, align 8, !tbaa !76, !noalias !167
  %366 = lshr i64 %101, 52
  %367 = trunc nuw nsw i64 %366 to i32
  %368 = and i32 %367, 2047
  %369 = icmp eq i32 %368, 0
  %370 = add nsw i32 %368, -1150
  %371 = select i1 %369, i32 -1149, i32 %370
  store i32 %371, ptr %363, align 4, !tbaa !86, !noalias !167
  %372 = shl i64 %101, 11
  %373 = or i64 %372, -9223372036854775808
  %374 = getelementptr inbounds nuw i8, ptr %11, i64 16
  %375 = getelementptr inbounds nuw i8, ptr %11, i64 8
  store i64 0, ptr %375, align 8, !noalias !167
  store i64 %373, ptr %374, align 8, !tbaa !79, !noalias !167
  %376 = getelementptr inbounds nuw i8, ptr %13, i64 4
  %377 = lshr i64 %102, 63
  %378 = trunc nuw nsw i64 %377 to i8
  store i8 %378, ptr %13, align 8, !tbaa !76, !noalias !167
  %379 = lshr i64 %102, 52
  %380 = trunc nuw nsw i64 %379 to i32
  %381 = and i32 %380, 2047
  %382 = icmp eq i32 %72, 0
  %383 = icmp eq i32 %381, 0
  %384 = add nsw i32 %381, -1075
  %385 = select i1 %383, i32 -1074, i32 %384
  %386 = select i1 %382, i32 -52, i32 %385
  store i32 %386, ptr %376, align 4, !tbaa !86, !noalias !167
  %387 = and i64 %102, 4503599627370495
  %388 = or disjoint i64 %387, 4503599627370496
  %389 = select i1 %382, i64 %387, i64 %388
  %390 = icmp eq i64 %389, 0
  br i1 %390, label %396, label %391

391:                                              ; preds = %359
  %392 = tail call range(i64 0, 65) i64 @llvm.ctlz.i64(i64 %389, i1 true)
  %393 = trunc nuw nsw i64 %392 to i32
  %reass.sub22 = sub nsw i32 %386, %393
  %394 = add nsw i32 %reass.sub22, -64
  store i32 %394, ptr %376, align 4, !tbaa !86, !noalias !167
  %395 = shl i64 %389, %392
  br label %396

396:                                              ; preds = %391, %359
  %397 = phi i64 [ %395, %391 ], [ 0, %359 ]
  %398 = getelementptr inbounds nuw i8, ptr %13, i64 16
  %399 = getelementptr inbounds nuw i8, ptr %13, i64 8
  store i64 0, ptr %399, align 8, !noalias !167
  store i64 %397, ptr %398, align 8, !tbaa !79, !noalias !167
  %400 = load i64, ptr %77, align 8, !tbaa !170, !noalias !167
  %401 = getelementptr inbounds nuw i8, ptr %14, i64 4
  %402 = lshr i64 %400, 63
  %403 = trunc nuw nsw i64 %402 to i8
  store i8 %403, ptr %14, align 8, !tbaa !76, !noalias !167
  %404 = lshr i64 %400, 52
  %405 = trunc nuw nsw i64 %404 to i32
  %406 = and i32 %405, 2047
  %407 = icmp eq i32 %406, 0
  %408 = add nsw i32 %406, -1075
  %409 = select i1 %407, i32 -1074, i32 %408
  %410 = select i1 %382, i32 -52, i32 %409
  store i32 %410, ptr %401, align 4, !tbaa !86, !noalias !167
  %411 = and i64 %400, 4503599627370495
  %412 = or disjoint i64 %411, 4503599627370496
  %413 = select i1 %382, i64 %411, i64 %412
  %414 = icmp eq i64 %413, 0
  br i1 %414, label %420, label %415

415:                                              ; preds = %396
  %416 = tail call range(i64 0, 65) i64 @llvm.ctlz.i64(i64 %413, i1 true)
  %417 = trunc nuw nsw i64 %416 to i32
  %reass.sub23 = sub nsw i32 %410, %417
  %418 = add nsw i32 %reass.sub23, -64
  store i32 %418, ptr %401, align 4, !tbaa !86, !noalias !167
  %419 = shl i64 %413, %416
  br label %420

420:                                              ; preds = %415, %396
  %421 = phi i64 [ %419, %415 ], [ 0, %396 ]
  %422 = getelementptr inbounds nuw i8, ptr %14, i64 16
  %423 = getelementptr inbounds nuw i8, ptr %14, i64 8
  store i64 0, ptr %423, align 8, !noalias !167
  store i64 %421, ptr %422, align 8, !tbaa !79, !noalias !167
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %12, ptr dead_on_return noundef nonnull %13, ptr dead_on_return noundef nonnull %14), !noalias !167
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %10, ptr dead_on_return noundef nonnull %11, ptr dead_on_return noundef nonnull %12), !noalias !167
  call void @llvm.lifetime.start.p0(ptr nonnull %15) #45, !noalias !167
  %424 = getelementptr inbounds nuw i8, ptr %16, i64 4
  %425 = lshr i64 %103, 63
  %426 = trunc nuw nsw i64 %425 to i8
  store i8 %426, ptr %16, align 8, !tbaa !76, !noalias !167
  %427 = lshr i64 %103, 52
  %428 = trunc nuw nsw i64 %427 to i32
  %429 = and i32 %428, 2047
  %430 = icmp eq i32 %429, 0
  %431 = add nsw i32 %429, -1150
  %432 = select i1 %430, i32 -1149, i32 %431
  store i32 %432, ptr %424, align 4, !tbaa !86, !noalias !167
  %433 = shl i64 %103, 11
  %434 = or i64 %433, -9223372036854775808
  %435 = getelementptr inbounds nuw i8, ptr %16, i64 16
  %436 = getelementptr inbounds nuw i8, ptr %16, i64 8
  store i64 0, ptr %436, align 8, !noalias !167
  store i64 %434, ptr %435, align 8, !tbaa !79, !noalias !167
  %437 = getelementptr inbounds nuw i8, ptr %18, i64 4
  %438 = lshr i64 %104, 63
  %439 = trunc nuw nsw i64 %438 to i8
  store i8 %439, ptr %18, align 8, !tbaa !76, !noalias !167
  %440 = lshr i64 %104, 52
  %441 = trunc nuw nsw i64 %440 to i32
  %442 = and i32 %441, 2047
  %443 = icmp eq i32 %73, 0
  %444 = icmp eq i32 %442, 0
  %445 = add nsw i32 %442, -1075
  %446 = select i1 %444, i32 -1074, i32 %445
  %447 = select i1 %443, i32 -52, i32 %446
  store i32 %447, ptr %437, align 4, !tbaa !86, !noalias !167
  %448 = and i64 %104, 4503599627370495
  %449 = or disjoint i64 %448, 4503599627370496
  %450 = select i1 %443, i64 %448, i64 %449
  %451 = icmp eq i64 %450, 0
  br i1 %451, label %457, label %452

452:                                              ; preds = %420
  %453 = tail call range(i64 0, 65) i64 @llvm.ctlz.i64(i64 %450, i1 true)
  %454 = trunc nuw nsw i64 %453 to i32
  %reass.sub24 = sub nsw i32 %447, %454
  %455 = add nsw i32 %reass.sub24, -64
  store i32 %455, ptr %437, align 4, !tbaa !86, !noalias !167
  %456 = shl i64 %450, %453
  br label %457

457:                                              ; preds = %452, %420
  %458 = phi i64 [ %456, %452 ], [ 0, %420 ]
  %459 = getelementptr inbounds nuw i8, ptr %18, i64 16
  %460 = getelementptr inbounds nuw i8, ptr %18, i64 8
  store i64 0, ptr %460, align 8, !noalias !167
  store i64 %458, ptr %459, align 8, !tbaa !79, !noalias !167
  %461 = load i64, ptr %83, align 8, !tbaa !170, !noalias !167
  %462 = getelementptr inbounds nuw i8, ptr %19, i64 4
  %463 = lshr i64 %461, 63
  %464 = trunc nuw nsw i64 %463 to i8
  store i8 %464, ptr %19, align 8, !tbaa !76, !noalias !167
  %465 = lshr i64 %461, 52
  %466 = trunc nuw nsw i64 %465 to i32
  %467 = and i32 %466, 2047
  %468 = icmp eq i32 %467, 0
  %469 = add nsw i32 %467, -1075
  %470 = select i1 %468, i32 -1074, i32 %469
  %471 = select i1 %443, i32 -52, i32 %470
  store i32 %471, ptr %462, align 4, !tbaa !86, !noalias !167
  %472 = and i64 %461, 4503599627370495
  %473 = or disjoint i64 %472, 4503599627370496
  %474 = select i1 %443, i64 %472, i64 %473
  %475 = icmp eq i64 %474, 0
  br i1 %475, label %481, label %476

476:                                              ; preds = %457
  %477 = tail call range(i64 0, 65) i64 @llvm.ctlz.i64(i64 %474, i1 true)
  %478 = trunc nuw nsw i64 %477 to i32
  %reass.sub25 = sub nsw i32 %471, %478
  %479 = add nsw i32 %reass.sub25, -64
  store i32 %479, ptr %462, align 4, !tbaa !86, !noalias !167
  %480 = shl i64 %474, %477
  br label %481

481:                                              ; preds = %457, %476
  %482 = phi i64 [ %480, %476 ], [ 0, %457 ]
  %483 = getelementptr inbounds nuw i8, ptr %19, i64 16
  %484 = getelementptr inbounds nuw i8, ptr %19, i64 8
  store i64 0, ptr %484, align 8, !noalias !167
  store i64 %482, ptr %483, align 8, !tbaa !79, !noalias !167
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %17, ptr dead_on_return noundef nonnull %18, ptr dead_on_return noundef nonnull %19), !noalias !167
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %15, ptr dead_on_return noundef nonnull %16, ptr dead_on_return noundef nonnull %17), !noalias !167
  call void @llvm.lifetime.start.p0(ptr nonnull %20) #45, !noalias !167
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %20, ptr noundef nonnull align 8 dereferenceable(24) %10, ptr noundef nonnull align 8 dereferenceable(24) %15), !noalias !167
  call void @llvm.lifetime.start.p0(ptr nonnull %21) #45, !noalias !167
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #45, !noalias !172
  call fastcc void @_ZN13bucle_libm_rt6fputilL8polyevalINS0_11DyadicFloatILy128EEEJS3_S3_S3_S3_S3_S3_EEENS_3cpp9enable_ifIXgtstT_Ly8EES6_E4typeERKS6_SA_DpRKT0_(ptr dead_on_unwind writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %4, ptr noundef nonnull align 8 dereferenceable(24) %5, ptr noundef nonnull readonly align 8 dereferenceable(24) getelementptr inbounds nuw (i8, ptr @__const._ZN13bucle_libm_rt12_GLOBAL__N_116poly_approx_f128ERKNS_6fputil11DyadicFloatILy128EEE.COEFFS_128, i64 24), ptr noundef nonnull readonly align 8 dereferenceable(24) getelementptr inbounds nuw (i8, ptr @__const._ZN13bucle_libm_rt12_GLOBAL__N_116poly_approx_f128ERKNS_6fputil11DyadicFloatILy128EEE.COEFFS_128, i64 48), ptr noundef nonnull readonly align 8 dereferenceable(24) getelementptr inbounds nuw (i8, ptr @__const._ZN13bucle_libm_rt12_GLOBAL__N_116poly_approx_f128ERKNS_6fputil11DyadicFloatILy128EEE.COEFFS_128, i64 72), ptr noundef nonnull readonly align 8 dereferenceable(24) getelementptr inbounds nuw (i8, ptr @__const._ZN13bucle_libm_rt12_GLOBAL__N_116poly_approx_f128ERKNS_6fputil11DyadicFloatILy128EEE.COEFFS_128, i64 96), ptr noundef nonnull readonly align 8 dereferenceable(24) getelementptr inbounds nuw (i8, ptr @__const._ZN13bucle_libm_rt12_GLOBAL__N_116poly_approx_f128ERKNS_6fputil11DyadicFloatILy128EEE.COEFFS_128, i64 120), ptr noundef nonnull readonly align 8 dereferenceable(24) getelementptr inbounds nuw (i8, ptr @__const._ZN13bucle_libm_rt12_GLOBAL__N_116poly_approx_f128ERKNS_6fputil11DyadicFloatILy128EEE.COEFFS_128, i64 144), ptr noundef nonnull readonly align 8 dereferenceable(24) getelementptr inbounds nuw (i8, ptr @__const._ZN13bucle_libm_rt12_GLOBAL__N_116poly_approx_f128ERKNS_6fputil11DyadicFloatILy128EEE.COEFFS_128, i64 168)), !noalias !172
  call void @llvm.lifetime.start.p0(ptr nonnull %2), !noalias !172
  call void @llvm.lifetime.start.p0(ptr nonnull %3), !noalias !172
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %2, ptr noundef nonnull readonly align 16 dereferenceable(24) @__const._ZN13bucle_libm_rt12_GLOBAL__N_116poly_approx_f128ERKNS_6fputil11DyadicFloatILy128EEE.COEFFS_128, i64 24, i1 false), !tbaa.struct !78, !noalias !177
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %3, ptr noundef nonnull align 8 dereferenceable(24) %5, ptr noundef nonnull align 8 dereferenceable(24) %4), !noalias !177
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %21, ptr dead_on_return noundef nonnull %2, ptr dead_on_return noundef nonnull %3), !noalias !167
  call void @llvm.lifetime.end.p0(ptr nonnull %2), !noalias !172
  call void @llvm.lifetime.end.p0(ptr nonnull %3), !noalias !172
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #45, !noalias !172
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %22, ptr noundef nonnull align 8 dereferenceable(24) %20, ptr noundef nonnull align 8 dereferenceable(24) %21)
  %485 = getelementptr inbounds nuw i8, ptr %22, i64 4
  %486 = load i32, ptr %485, align 4, !tbaa !86, !alias.scope !167
  %487 = add i32 %486, %74
  store i32 %487, ptr %485, align 4, !tbaa !86, !alias.scope !167
  call void @llvm.lifetime.end.p0(ptr nonnull %21) #45, !noalias !167
  call void @llvm.lifetime.end.p0(ptr nonnull %20) #45, !noalias !167
  call void @llvm.lifetime.end.p0(ptr nonnull %15) #45, !noalias !167
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #45, !noalias !167
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #45, !noalias !167
  call void @llvm.lifetime.end.p0(ptr nonnull %6)
  call void @llvm.lifetime.end.p0(ptr nonnull %7)
  call void @llvm.lifetime.end.p0(ptr nonnull %8)
  call void @llvm.lifetime.end.p0(ptr nonnull %9)
  call void @llvm.lifetime.end.p0(ptr nonnull %11)
  call void @llvm.lifetime.end.p0(ptr nonnull %12)
  call void @llvm.lifetime.end.p0(ptr nonnull %13)
  call void @llvm.lifetime.end.p0(ptr nonnull %14)
  call void @llvm.lifetime.end.p0(ptr nonnull %16)
  call void @llvm.lifetime.end.p0(ptr nonnull %17)
  call void @llvm.lifetime.end.p0(ptr nonnull %18)
  call void @llvm.lifetime.end.p0(ptr nonnull %19)
  %488 = call fastcc noundef double @_ZNK13bucle_libm_rt6fputil11DyadicFloatILy128EE7fast_asIdLb0EvEET_v(ptr noundef nonnull align 8 dereferenceable(24) %22)
  call void @llvm.lifetime.end.p0(ptr nonnull %22) #45
  br label %489

489:                                              ; preds = %131, %142, %275, %264, %481, %63, %55, %52, %49, %41, %39, %37, %34
  %490 = phi double [ 0x7FEFFFFFFFFFFFFF, %55 ], [ %35, %34 ], [ 0.000000e+00, %52 ], [ 0.000000e+00, %37 ], [ %0, %39 ], [ 4.940660e-324, %49 ], [ %64, %63 ], [ 0.000000e+00, %41 ], [ %147, %142 ], [ %135, %131 ], [ %488, %481 ], [ %268, %264 ], [ %280, %275 ]
  ret double %490
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: readwrite)
declare void @llvm.experimental.noalias.scope.decl(metadata) #37

; Function Attrs: inlinehint mustprogress nofree norecurse nounwind memory(readwrite, argmem: read, target_mem0: none, target_mem1: none) uwtable
define internal fastcc noundef double @_ZN13bucle_libm_rt4mathL5expm1Ed(double noundef %0) unnamed_addr #36 {
  %2 = alloca %"struct.bucle_libm_rt::internal::DigitBuffer.18", align 8
  %3 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %4 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %5 = alloca %"struct.bucle_libm_rt::cpp::array", align 8
  %6 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %7 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %8 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %9 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %10 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %11 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %12 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %13 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %14 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %15 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %16 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %17 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %18 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %19 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %20 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %21 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %22 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %23 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %24 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %25 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %26 = alloca double, align 8
  %27 = alloca double, align 8
  %28 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %29 = bitcast double %0 to i64
  %30 = icmp ugt i64 %29, -4592907422709636895
  %31 = add i64 %29, -4649454530587146736
  %32 = icmp ult i64 %31, 8942409144817010193
  %33 = add i64 %29, 4592907422709636894
  %34 = icmp ult i64 %33, 8961399061259018015
  %35 = or i1 %34, %32
  br i1 %35, label %36, label %68

36:                                               ; preds = %1
  %37 = tail call double @llvm.fabs.f64(double %0)
  %38 = bitcast double %37 to i64
  %39 = icmp samesign ult i64 %38, 4368491638549381121
  br i1 %39, label %40, label %49

40:                                               ; preds = %36
  %41 = icmp samesign ult i64 %38, 247697979505377281
  br i1 %41, label %42, label %47

42:                                               ; preds = %40
  %43 = icmp eq i64 %38, 0
  br i1 %43, label %713, label %44

44:                                               ; preds = %42
  %45 = tail call noundef double @llvm.fma.f64(double %0, double 0x4C70000000000000, double 0x10000000000000)
  %46 = fmul double %45, 0x3370000000000000
  br label %713

47:                                               ; preds = %40
  call void @llvm.lifetime.start.p0(ptr nonnull %27)
  store volatile double %0, ptr %27, align 8, !tbaa !73
  %.0..0..0..0. = load volatile double, ptr %27, align 8, !tbaa !73
  %48 = fadd double %.0..0..0..0., 0x10000000000000
  store volatile double %48, ptr %27, align 8, !tbaa !73
  %.0..0..0..0.1 = load volatile double, ptr %27, align 8, !tbaa !73
  call void @llvm.lifetime.end.p0(ptr nonnull %27)
  br label %713

49:                                               ; preds = %36
  br i1 %30, label %50, label %56

50:                                               ; preds = %49
  %51 = icmp eq i64 %38, 9218868437227405312
  br i1 %51, label %713, label %52

52:                                               ; preds = %50
  %53 = icmp samesign ugt i64 %38, 9218868437227405312
  br i1 %53, label %713, label %54

54:                                               ; preds = %52
  call void @llvm.lifetime.start.p0(ptr nonnull %26)
  store volatile double -1.000000e+00, ptr %26, align 8, !tbaa !73
  %.0..0..0..0.2 = load volatile double, ptr %26, align 8, !tbaa !73
  %55 = fadd double %.0..0..0..0.2, 0x10000000000000
  store volatile double %55, ptr %26, align 8, !tbaa !73
  %.0..0..0..0.3 = load volatile double, ptr %26, align 8, !tbaa !73
  call void @llvm.lifetime.end.p0(ptr nonnull %26)
  br label %713

56:                                               ; preds = %49
  %57 = icmp ult i64 %29, 9218868437227405312
  br i1 %57, label %58, label %66

58:                                               ; preds = %56
  %59 = load volatile float, ptr @_ZZN13bucle_libm_rt6fputil7generic15quick_get_roundEvE1x, align 4, !tbaa !165
  %60 = fadd float %59, 0x3FF0000020000000
  %61 = fsub float -1.000000e+00, %59
  %62 = fadd float %60, %61
  %63 = fcmp oeq float %62, 0.000000e+00
  %64 = fcmp oeq float %62, 0x3E80000000000000
  %65 = or i1 %63, %64
  br i1 %65, label %713, label %66

66:                                               ; preds = %58, %56
  %67 = fadd double %0, 0x7FF0000000000000
  br label %713

68:                                               ; preds = %1
  %69 = icmp slt i64 %29, 0
  %70 = tail call noundef double @llvm.fma.f64(double %0, double 0x3FF71547652B82FE, double 0x4148000000040000)
  %71 = bitcast double %70 to i64
  %72 = lshr i64 %71, 19
  %73 = trunc i64 %72 to i32
  %74 = sitofp i32 %73 to double
  %75 = lshr i32 %73, 6
  %76 = and i32 %75, 63
  %77 = and i32 %73, 63
  %78 = ashr i32 %73, 12
  %79 = zext nneg i32 %76 to i64
  %80 = getelementptr inbounds nuw %"struct.bucle_libm_rt::fputil::TripleDouble", ptr @_ZN13bucle_libm_rtL9EXP2_MID1E, i64 %79
  %81 = getelementptr inbounds nuw i8, ptr %80, i64 8
  %82 = load double, ptr %81, align 8, !tbaa !180
  %83 = getelementptr inbounds nuw i8, ptr %80, i64 16
  %84 = load double, ptr %83, align 8, !tbaa !181
  %85 = and i64 %72, 63
  %86 = getelementptr inbounds nuw %"struct.bucle_libm_rt::fputil::TripleDouble", ptr @_ZN13bucle_libm_rtL9EXP2_MID2E, i64 %85
  %87 = getelementptr inbounds nuw i8, ptr %86, i64 8
  %88 = load double, ptr %87, align 8, !tbaa !180
  %89 = getelementptr inbounds nuw i8, ptr %86, i64 16
  %90 = load double, ptr %89, align 8, !tbaa !181
  %91 = fmul double %84, %90
  %92 = fneg double %91
  %93 = tail call noundef double @llvm.fma.f64(double %84, double %90, double %92)
  %94 = tail call noundef double @llvm.fma.f64(double %84, double %88, double %93)
  %95 = tail call noundef double @llvm.fma.f64(double %82, double %90, double %94)
  %96 = sub nsw i32 1023, %78
  %97 = zext i32 %96 to i64
  %98 = shl i64 %97, 52
  %99 = or i64 %98, -9223372036854775808
  %100 = bitcast i64 %99 to double
  %101 = fadd double %91, %100
  %102 = select i1 %69, double %100, double %91
  %103 = select i1 %69, double %91, double %100
  %104 = fsub double %101, %102
  %105 = fsub double %103, %104
  %106 = fadd double %95, %105
  %107 = tail call noundef double @llvm.fma.f64(double %74, double 0xBF262E42FF000000, double %0)
  %108 = tail call noundef double @llvm.fma.f64(double %74, double 0x3D0718432A1B0E26, double %107)
  %109 = fmul double %108, %91
  %110 = fmul double %108, %108
  %111 = tail call noundef double @llvm.fma.f64(double %108, double 5.000000e-01, double 1.000000e+00)
  %112 = tail call noundef double @llvm.fma.f64(double %108, double 0x3FA5555555555555, double 0x3FC5555555555555)
  %113 = tail call noundef double @llvm.fma.f64(double %110, double %112, double %111)
  %114 = tail call noundef double @llvm.fma.f64(double %113, double %109, double %106)
  %115 = sub nsw i32 0, %78
  %116 = zext i32 %115 to i64
  %117 = shl i64 %116, 52
  %118 = select i1 %69, i64 %117, i64 0
  %119 = add i64 %118, 4325707442089361408
  %120 = bitcast i64 %119 to double
  %121 = fadd double %114, %120
  %122 = fadd double %101, %121
  %123 = fsub double %114, %120
  %124 = fadd double %101, %123
  %125 = fcmp oeq double %122, %124
  br i1 %125, label %126, label %132

126:                                              ; preds = %68
  %127 = zext i32 %78 to i64
  %128 = shl i64 %127, 52
  %129 = bitcast double %122 to i64
  %130 = add i64 %128, %129
  %131 = bitcast i64 %130 to double
  br label %713

132:                                              ; preds = %68
  %133 = fmul double %74, 0x3D0718432A000000
  %134 = fmul double %74, 0x3B0B0E2633FE0685
  %135 = fadd double %107, %133
  %136 = fsub double %135, %107
  %137 = fsub double %133, %136
  %138 = fadd double %134, %137
  %139 = fmul double %135, 0x3F2A01A01A01A01A
  %140 = fneg double %139
  %141 = tail call noundef double @llvm.fma.f64(double %135, double 0x3F2A01A01A01A01A, double %140)
  %142 = tail call noundef double @llvm.fma.f64(double %135, double 0x3B6A01A01A01A01A, double %141)
  %143 = tail call noundef double @llvm.fma.f64(double %138, double 0x3F2A01A01A01A01A, double %142)
  %144 = fadd double %139, 0x3F56C16C16C16C17
  %145 = fadd double %144, 0xBF56C16C16C16C17
  %146 = fsub double %139, %145
  %147 = fadd double %143, 0xBBEF49F49F49F49F
  %148 = fadd double %146, %147
  %149 = fadd double %144, %148
  %150 = fsub double %144, %149
  %151 = fadd double %148, %150
  %152 = fmul double %135, %149
  %153 = fneg double %152
  %154 = tail call noundef double @llvm.fma.f64(double %135, double %149, double %153)
  %155 = tail call noundef double @llvm.fma.f64(double %135, double %151, double %154)
  %156 = tail call noundef double @llvm.fma.f64(double %138, double %149, double %155)
  %157 = fadd double %152, 0x3F81111111111111
  %158 = fadd double %157, 0xBF81111111111111
  %159 = fsub double %152, %158
  %160 = fadd double %156, 0x3C01111111111111
  %161 = fadd double %159, %160
  %162 = fadd double %157, %161
  %163 = fsub double %157, %162
  %164 = fadd double %161, %163
  %165 = fmul double %135, %162
  %166 = fneg double %165
  %167 = tail call noundef double @llvm.fma.f64(double %135, double %162, double %166)
  %168 = tail call noundef double @llvm.fma.f64(double %135, double %164, double %167)
  %169 = tail call noundef double @llvm.fma.f64(double %138, double %162, double %168)
  %170 = fadd double %165, 0x3FA5555555555555
  %171 = fadd double %170, 0xBFA5555555555555
  %172 = fsub double %165, %171
  %173 = fadd double %169, 0x3C45555555555555
  %174 = fadd double %172, %173
  %175 = fadd double %170, %174
  %176 = fsub double %170, %175
  %177 = fadd double %174, %176
  %178 = fmul double %135, %175
  %179 = fneg double %178
  %180 = tail call noundef double @llvm.fma.f64(double %135, double %175, double %179)
  %181 = tail call noundef double @llvm.fma.f64(double %135, double %177, double %180)
  %182 = tail call noundef double @llvm.fma.f64(double %138, double %175, double %181)
  %183 = fadd double %178, 0x3FC5555555555555
  %184 = fadd double %183, 0xBFC5555555555555
  %185 = fsub double %178, %184
  %186 = fadd double %182, 0x3C65555555555555
  %187 = fadd double %185, %186
  %188 = fadd double %183, %187
  %189 = fsub double %183, %188
  %190 = fadd double %187, %189
  %191 = fmul double %135, %188
  %192 = fneg double %191
  %193 = tail call noundef double @llvm.fma.f64(double %135, double %188, double %192)
  %194 = tail call noundef double @llvm.fma.f64(double %135, double %190, double %193)
  %195 = tail call noundef double @llvm.fma.f64(double %138, double %188, double %194)
  %196 = fadd double %191, 5.000000e-01
  %197 = fadd double %196, -5.000000e-01
  %198 = fsub double %191, %197
  %199 = fadd double %195, 0.000000e+00
  %200 = fadd double %198, %199
  %201 = fadd double %196, %200
  %202 = fsub double %196, %201
  %203 = fadd double %200, %202
  %204 = fmul double %135, %201
  %205 = fneg double %204
  %206 = tail call noundef double @llvm.fma.f64(double %135, double %201, double %205)
  %207 = tail call noundef double @llvm.fma.f64(double %135, double %203, double %206)
  %208 = tail call noundef double @llvm.fma.f64(double %138, double %201, double %207)
  %209 = fadd double %204, 1.000000e+00
  %210 = fadd double %209, -1.000000e+00
  %211 = fsub double %204, %210
  %212 = fadd double %208, 0.000000e+00
  %213 = fadd double %211, %212
  %214 = fadd double %209, %213
  %215 = fsub double %209, %214
  %216 = fadd double %213, %215
  %217 = fmul double %135, %91
  %218 = fneg double %217
  %219 = tail call noundef double @llvm.fma.f64(double %91, double %135, double %218)
  %220 = tail call noundef double @llvm.fma.f64(double %91, double %138, double %219)
  %221 = tail call noundef double @llvm.fma.f64(double %95, double %135, double %220)
  %222 = fmul double %214, %217
  %223 = fneg double %222
  %224 = tail call noundef double @llvm.fma.f64(double %217, double %214, double %223)
  %225 = tail call noundef double @llvm.fma.f64(double %217, double %216, double %224)
  %226 = tail call noundef double @llvm.fma.f64(double %221, double %214, double %225)
  %227 = fadd double %101, %222
  %228 = fsub double %227, %101
  %229 = fsub double %222, %228
  %230 = fadd double %106, %226
  %231 = fadd double %229, %230
  %232 = fadd double %227, %231
  %233 = fsub double %232, %227
  %234 = fsub double %231, %233
  %235 = add i64 %118, 4161326055690338304
  %236 = bitcast i64 %235 to double
  %237 = fadd double %234, %236
  %238 = fadd double %232, %237
  %239 = fsub double %234, %236
  %240 = fadd double %232, %239
  %241 = fcmp oeq double %238, %240
  br i1 %241, label %242, label %248

242:                                              ; preds = %132
  %243 = zext i32 %78 to i64
  %244 = shl i64 %243, 52
  %245 = bitcast double %238 to i64
  %246 = add i64 %244, %245
  %247 = bitcast i64 %246 to double
  br label %713

248:                                              ; preds = %132
  call void @llvm.lifetime.start.p0(ptr nonnull %28) #45
  tail call void @llvm.experimental.noalias.scope.decl(metadata !182)
  call void @llvm.lifetime.start.p0(ptr nonnull %7)
  call void @llvm.lifetime.start.p0(ptr nonnull %8)
  call void @llvm.lifetime.start.p0(ptr nonnull %9)
  call void @llvm.lifetime.start.p0(ptr nonnull %10)
  call void @llvm.lifetime.start.p0(ptr nonnull %12)
  call void @llvm.lifetime.start.p0(ptr nonnull %13)
  call void @llvm.lifetime.start.p0(ptr nonnull %14)
  call void @llvm.lifetime.start.p0(ptr nonnull %15)
  call void @llvm.lifetime.start.p0(ptr nonnull %17)
  call void @llvm.lifetime.start.p0(ptr nonnull %18)
  call void @llvm.lifetime.start.p0(ptr nonnull %19)
  call void @llvm.lifetime.start.p0(ptr nonnull %20)
  call void @llvm.lifetime.start.p0(ptr nonnull %22)
  call void @llvm.lifetime.start.p0(ptr nonnull %23)
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #45, !noalias !182
  %249 = getelementptr inbounds nuw i8, ptr %7, i64 4
  %250 = bitcast double %107 to i64
  %251 = lshr i64 %250, 63
  %252 = trunc nuw nsw i64 %251 to i8
  store i8 %252, ptr %7, align 8, !tbaa !76, !noalias !182
  %253 = lshr i64 %250, 52
  %254 = trunc nuw nsw i64 %253 to i32
  %255 = and i32 %254, 2047
  %256 = fcmp oeq double %107, 0.000000e+00
  %257 = icmp eq i32 %255, 0
  %258 = add nsw i32 %255, -1075
  %259 = select i1 %257, i32 -1074, i32 %258
  %260 = select i1 %256, i32 -52, i32 %259
  store i32 %260, ptr %249, align 4, !tbaa !86, !noalias !182
  %261 = and i64 %250, 9218868437227405312
  %262 = icmp eq i64 %261, 0
  %263 = and i64 %250, 4503599627370495
  %264 = or disjoint i64 %263, 4503599627370496
  %265 = select i1 %262, i64 %263, i64 %264
  %266 = icmp eq i64 %265, 0
  br i1 %266, label %272, label %267

267:                                              ; preds = %248
  %268 = tail call range(i64 0, 65) i64 @llvm.ctlz.i64(i64 %265, i1 true)
  %269 = trunc nuw nsw i64 %268 to i32
  %reass.sub = sub nsw i32 %260, %269
  %270 = add nsw i32 %reass.sub, -64
  store i32 %270, ptr %249, align 4, !tbaa !86, !noalias !182
  %271 = shl i64 %265, %268
  br label %272

272:                                              ; preds = %267, %248
  %273 = phi i64 [ %271, %267 ], [ 0, %248 ]
  %274 = getelementptr inbounds nuw i8, ptr %7, i64 16
  %275 = getelementptr inbounds nuw i8, ptr %7, i64 8
  store i64 0, ptr %275, align 8, !noalias !182
  store i64 %273, ptr %274, align 8, !tbaa !79, !noalias !182
  %276 = getelementptr inbounds nuw i8, ptr %9, i64 4
  %277 = bitcast double %133 to i64
  %278 = lshr i64 %277, 63
  %279 = trunc nuw nsw i64 %278 to i8
  store i8 %279, ptr %9, align 8, !tbaa !76, !noalias !182
  %280 = lshr i64 %277, 52
  %281 = trunc nuw nsw i64 %280 to i32
  %282 = and i32 %281, 2047
  %283 = fcmp oeq double %133, 0.000000e+00
  %284 = icmp eq i32 %282, 0
  %285 = add nsw i32 %282, -1075
  %286 = select i1 %284, i32 -1074, i32 %285
  %287 = select i1 %283, i32 -52, i32 %286
  store i32 %287, ptr %276, align 4, !tbaa !86, !noalias !182
  %288 = and i64 %277, 9218868437227405312
  %289 = icmp eq i64 %288, 0
  %290 = and i64 %277, 4503599627370495
  %291 = or disjoint i64 %290, 4503599627370496
  %292 = select i1 %289, i64 %290, i64 %291
  %293 = icmp eq i64 %292, 0
  br i1 %293, label %299, label %294

294:                                              ; preds = %272
  %295 = tail call range(i64 0, 65) i64 @llvm.ctlz.i64(i64 %292, i1 true)
  %296 = trunc nuw nsw i64 %295 to i32
  %reass.sub32 = sub nsw i32 %287, %296
  %297 = add nsw i32 %reass.sub32, -64
  store i32 %297, ptr %276, align 4, !tbaa !86, !noalias !182
  %298 = shl i64 %292, %295
  br label %299

299:                                              ; preds = %294, %272
  %300 = phi i64 [ %298, %294 ], [ 0, %272 ]
  %301 = getelementptr inbounds nuw i8, ptr %9, i64 16
  %302 = getelementptr inbounds nuw i8, ptr %9, i64 8
  store i64 0, ptr %302, align 8, !noalias !182
  store i64 %300, ptr %301, align 8, !tbaa !79, !noalias !182
  %303 = getelementptr inbounds nuw i8, ptr %10, i64 4
  %304 = bitcast double %134 to i64
  %305 = lshr i64 %304, 63
  %306 = trunc nuw nsw i64 %305 to i8
  store i8 %306, ptr %10, align 8, !tbaa !76, !noalias !182
  %307 = lshr i64 %304, 52
  %308 = trunc nuw nsw i64 %307 to i32
  %309 = and i32 %308, 2047
  %310 = fcmp oeq double %134, 0.000000e+00
  %311 = icmp eq i32 %309, 0
  %312 = add nsw i32 %309, -1075
  %313 = select i1 %311, i32 -1074, i32 %312
  %314 = select i1 %310, i32 -52, i32 %313
  store i32 %314, ptr %303, align 4, !tbaa !86, !noalias !182
  %315 = and i64 %304, 9218868437227405312
  %316 = icmp eq i64 %315, 0
  %317 = and i64 %304, 4503599627370495
  %318 = or disjoint i64 %317, 4503599627370496
  %319 = select i1 %316, i64 %317, i64 %318
  %320 = icmp eq i64 %319, 0
  br i1 %320, label %326, label %321

321:                                              ; preds = %299
  %322 = tail call range(i64 0, 65) i64 @llvm.ctlz.i64(i64 %319, i1 true)
  %323 = trunc nuw nsw i64 %322 to i32
  %reass.sub33 = sub nsw i32 %314, %323
  %324 = add nsw i32 %reass.sub33, -64
  store i32 %324, ptr %303, align 4, !tbaa !86, !noalias !182
  %325 = shl i64 %319, %322
  br label %326

326:                                              ; preds = %321, %299
  %327 = phi i64 [ %325, %321 ], [ 0, %299 ]
  %328 = getelementptr inbounds nuw i8, ptr %10, i64 16
  %329 = getelementptr inbounds nuw i8, ptr %10, i64 8
  store i64 0, ptr %329, align 8, !noalias !182
  store i64 %327, ptr %328, align 8, !tbaa !79, !noalias !182
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %8, ptr dead_on_return noundef nonnull %9, ptr dead_on_return noundef nonnull %10), !noalias !182
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %6, ptr dead_on_return noundef nonnull %7, ptr dead_on_return noundef nonnull %8), !noalias !182
  call void @llvm.lifetime.start.p0(ptr nonnull %11) #45, !noalias !182
  %330 = load i64, ptr %83, align 8, !tbaa !181, !noalias !182
  %331 = getelementptr inbounds nuw i8, ptr %12, i64 4
  %332 = lshr i64 %330, 63
  %333 = trunc nuw nsw i64 %332 to i8
  store i8 %333, ptr %12, align 8, !tbaa !76, !noalias !182
  %334 = lshr i64 %330, 52
  %335 = trunc nuw nsw i64 %334 to i32
  %336 = and i32 %335, 2047
  %337 = icmp eq i32 %336, 0
  %338 = add nsw i32 %336, -1150
  %339 = select i1 %337, i32 -1149, i32 %338
  store i32 %339, ptr %331, align 4, !tbaa !86, !noalias !182
  %340 = shl i64 %330, 11
  %341 = or i64 %340, -9223372036854775808
  %342 = getelementptr inbounds nuw i8, ptr %12, i64 16
  %343 = getelementptr inbounds nuw i8, ptr %12, i64 8
  store i64 0, ptr %343, align 8, !noalias !182
  store i64 %341, ptr %342, align 8, !tbaa !79, !noalias !182
  %344 = load i64, ptr %81, align 8, !tbaa !180, !noalias !182
  %345 = getelementptr inbounds nuw i8, ptr %14, i64 4
  %346 = lshr i64 %344, 63
  %347 = trunc nuw nsw i64 %346 to i8
  store i8 %347, ptr %14, align 8, !tbaa !76, !noalias !182
  %348 = lshr i64 %344, 52
  %349 = trunc nuw nsw i64 %348 to i32
  %350 = and i32 %349, 2047
  %351 = icmp eq i32 %76, 0
  %352 = icmp eq i32 %350, 0
  %353 = add nsw i32 %350, -1075
  %354 = select i1 %352, i32 -1074, i32 %353
  %355 = select i1 %351, i32 -52, i32 %354
  store i32 %355, ptr %345, align 4, !tbaa !86, !noalias !182
  %356 = and i64 %344, 4503599627370495
  %357 = or disjoint i64 %356, 4503599627370496
  %358 = select i1 %351, i64 %356, i64 %357
  %359 = icmp eq i64 %358, 0
  br i1 %359, label %365, label %360

360:                                              ; preds = %326
  %361 = tail call range(i64 0, 65) i64 @llvm.ctlz.i64(i64 %358, i1 true)
  %362 = trunc nuw nsw i64 %361 to i32
  %reass.sub34 = sub nsw i32 %355, %362
  %363 = add nsw i32 %reass.sub34, -64
  store i32 %363, ptr %345, align 4, !tbaa !86, !noalias !182
  %364 = shl i64 %358, %361
  br label %365

365:                                              ; preds = %360, %326
  %366 = phi i64 [ %364, %360 ], [ 0, %326 ]
  %367 = getelementptr inbounds nuw i8, ptr %14, i64 16
  %368 = getelementptr inbounds nuw i8, ptr %14, i64 8
  store i64 0, ptr %368, align 8, !noalias !182
  store i64 %366, ptr %367, align 8, !tbaa !79, !noalias !182
  %369 = load i64, ptr %80, align 8, !tbaa !170, !noalias !182
  %370 = getelementptr inbounds nuw i8, ptr %15, i64 4
  %371 = lshr i64 %369, 63
  %372 = trunc nuw nsw i64 %371 to i8
  store i8 %372, ptr %15, align 8, !tbaa !76, !noalias !182
  %373 = lshr i64 %369, 52
  %374 = trunc nuw nsw i64 %373 to i32
  %375 = and i32 %374, 2047
  %376 = icmp eq i32 %375, 0
  %377 = add nsw i32 %375, -1075
  %378 = select i1 %376, i32 -1074, i32 %377
  %379 = select i1 %351, i32 -52, i32 %378
  store i32 %379, ptr %370, align 4, !tbaa !86, !noalias !182
  %380 = and i64 %369, 4503599627370495
  %381 = or disjoint i64 %380, 4503599627370496
  %382 = select i1 %351, i64 %380, i64 %381
  %383 = icmp eq i64 %382, 0
  br i1 %383, label %389, label %384

384:                                              ; preds = %365
  %385 = tail call range(i64 0, 65) i64 @llvm.ctlz.i64(i64 %382, i1 true)
  %386 = trunc nuw nsw i64 %385 to i32
  %reass.sub35 = sub nsw i32 %379, %386
  %387 = add nsw i32 %reass.sub35, -64
  store i32 %387, ptr %370, align 4, !tbaa !86, !noalias !182
  %388 = shl i64 %382, %385
  br label %389

389:                                              ; preds = %384, %365
  %390 = phi i64 [ %388, %384 ], [ 0, %365 ]
  %391 = getelementptr inbounds nuw i8, ptr %15, i64 16
  %392 = getelementptr inbounds nuw i8, ptr %15, i64 8
  store i64 0, ptr %392, align 8, !noalias !182
  store i64 %390, ptr %391, align 8, !tbaa !79, !noalias !182
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %13, ptr dead_on_return noundef nonnull %14, ptr dead_on_return noundef nonnull %15), !noalias !182
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %11, ptr dead_on_return noundef nonnull %12, ptr dead_on_return noundef nonnull %13), !noalias !182
  call void @llvm.lifetime.start.p0(ptr nonnull %16) #45, !noalias !182
  %393 = load i64, ptr %89, align 8, !tbaa !181, !noalias !182
  %394 = getelementptr inbounds nuw i8, ptr %17, i64 4
  %395 = lshr i64 %393, 63
  %396 = trunc nuw nsw i64 %395 to i8
  store i8 %396, ptr %17, align 8, !tbaa !76, !noalias !182
  %397 = lshr i64 %393, 52
  %398 = trunc nuw nsw i64 %397 to i32
  %399 = and i32 %398, 2047
  %400 = icmp eq i32 %399, 0
  %401 = add nsw i32 %399, -1150
  %402 = select i1 %400, i32 -1149, i32 %401
  store i32 %402, ptr %394, align 4, !tbaa !86, !noalias !182
  %403 = shl i64 %393, 11
  %404 = or i64 %403, -9223372036854775808
  %405 = getelementptr inbounds nuw i8, ptr %17, i64 16
  %406 = getelementptr inbounds nuw i8, ptr %17, i64 8
  store i64 0, ptr %406, align 8, !noalias !182
  store i64 %404, ptr %405, align 8, !tbaa !79, !noalias !182
  %407 = load i64, ptr %87, align 8, !tbaa !180, !noalias !182
  %408 = getelementptr inbounds nuw i8, ptr %19, i64 4
  %409 = lshr i64 %407, 63
  %410 = trunc nuw nsw i64 %409 to i8
  store i8 %410, ptr %19, align 8, !tbaa !76, !noalias !182
  %411 = lshr i64 %407, 52
  %412 = trunc nuw nsw i64 %411 to i32
  %413 = and i32 %412, 2047
  %414 = icmp eq i32 %77, 0
  %415 = icmp eq i32 %413, 0
  %416 = add nsw i32 %413, -1075
  %417 = select i1 %415, i32 -1074, i32 %416
  %418 = select i1 %414, i32 -52, i32 %417
  store i32 %418, ptr %408, align 4, !tbaa !86, !noalias !182
  %419 = and i64 %407, 4503599627370495
  %420 = or disjoint i64 %419, 4503599627370496
  %421 = select i1 %414, i64 %419, i64 %420
  %422 = icmp eq i64 %421, 0
  br i1 %422, label %428, label %423

423:                                              ; preds = %389
  %424 = tail call range(i64 0, 65) i64 @llvm.ctlz.i64(i64 %421, i1 true)
  %425 = trunc nuw nsw i64 %424 to i32
  %reass.sub36 = sub nsw i32 %418, %425
  %426 = add nsw i32 %reass.sub36, -64
  store i32 %426, ptr %408, align 4, !tbaa !86, !noalias !182
  %427 = shl i64 %421, %424
  br label %428

428:                                              ; preds = %423, %389
  %429 = phi i64 [ %427, %423 ], [ 0, %389 ]
  %430 = getelementptr inbounds nuw i8, ptr %19, i64 16
  %431 = getelementptr inbounds nuw i8, ptr %19, i64 8
  store i64 0, ptr %431, align 8, !noalias !182
  store i64 %429, ptr %430, align 8, !tbaa !79, !noalias !182
  %432 = load i64, ptr %86, align 8, !tbaa !170, !noalias !182
  %433 = getelementptr inbounds nuw i8, ptr %20, i64 4
  %434 = lshr i64 %432, 63
  %435 = trunc nuw nsw i64 %434 to i8
  store i8 %435, ptr %20, align 8, !tbaa !76, !noalias !182
  %436 = lshr i64 %432, 52
  %437 = trunc nuw nsw i64 %436 to i32
  %438 = and i32 %437, 2047
  %439 = icmp eq i32 %438, 0
  %440 = add nsw i32 %438, -1075
  %441 = select i1 %439, i32 -1074, i32 %440
  %442 = select i1 %414, i32 -52, i32 %441
  store i32 %442, ptr %433, align 4, !tbaa !86, !noalias !182
  %443 = and i64 %432, 4503599627370495
  %444 = or disjoint i64 %443, 4503599627370496
  %445 = select i1 %414, i64 %443, i64 %444
  %446 = icmp eq i64 %445, 0
  br i1 %446, label %452, label %447

447:                                              ; preds = %428
  %448 = tail call range(i64 0, 65) i64 @llvm.ctlz.i64(i64 %445, i1 true)
  %449 = trunc nuw nsw i64 %448 to i32
  %reass.sub37 = sub nsw i32 %442, %449
  %450 = add nsw i32 %reass.sub37, -64
  store i32 %450, ptr %433, align 4, !tbaa !86, !noalias !182
  %451 = shl i64 %445, %448
  br label %452

452:                                              ; preds = %447, %428
  %453 = phi i64 [ %451, %447 ], [ 0, %428 ]
  %454 = getelementptr inbounds nuw i8, ptr %20, i64 16
  %455 = getelementptr inbounds nuw i8, ptr %20, i64 8
  store i64 0, ptr %455, align 8, !noalias !182
  store i64 %453, ptr %454, align 8, !tbaa !79, !noalias !182
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %18, ptr dead_on_return noundef nonnull %19, ptr dead_on_return noundef nonnull %20), !noalias !182
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %16, ptr dead_on_return noundef nonnull %17, ptr dead_on_return noundef nonnull %18), !noalias !182
  call void @llvm.lifetime.start.p0(ptr nonnull %21) #45, !noalias !182
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %21, ptr noundef nonnull align 8 dereferenceable(24) %11, ptr noundef nonnull align 8 dereferenceable(24) %16), !noalias !182
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #45, !noalias !185
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(40) %2, i8 0, i64 32, i1 false), !noalias !185
  br label %456

456:                                              ; preds = %474, %452
  %457 = phi i64 [ 0, %452 ], [ %475, %474 ]
  %458 = phi i64 [ 0, %452 ], [ %476, %474 ]
  %459 = phi ptr [ getelementptr inbounds nuw (i8, ptr @.str.132, i64 2), %452 ], [ %477, %474 ]
  %460 = load i8, ptr %459, align 1, !tbaa !79, !noalias !185
  switch i8 %460, label %461 [
    i8 0, label %478
    i8 39, label %474
  ]

461:                                              ; preds = %456
  %462 = add i8 %460, -49
  %463 = icmp ult i8 %462, 74
  br i1 %463, label %464, label %_ZN13bucle_libm_rt8internalL15b36_char_to_intEc.exit.i

464:                                              ; preds = %461
  %465 = zext nneg i8 %462 to i64
  %466 = getelementptr inbounds nuw i32, ptr @switch.table._ZN13bucle_libm_rt8internalL15b36_char_to_intEc, i64 %465
  %467 = load i32, ptr %466, align 4, !noalias !190
  br label %_ZN13bucle_libm_rt8internalL15b36_char_to_intEc.exit.i

_ZN13bucle_libm_rt8internalL15b36_char_to_intEc.exit.i: ; preds = %464, %461
  %468 = phi i32 [ %467, %464 ], [ 0, %461 ]
  %469 = icmp samesign ult i32 %468, 16
  %470 = trunc nuw nsw i32 %468 to i8
  tail call void @llvm.assume(i1 %469), !noalias !182
  %471 = icmp ult i64 %458, 32
  tail call void @llvm.assume(i1 %471), !noalias !182
  %472 = getelementptr inbounds nuw i8, ptr %2, i64 %458
  store i8 %470, ptr %472, align 1, !tbaa !79, !noalias !185
  %473 = add nuw nsw i64 %458, 1
  br label %474

474:                                              ; preds = %_ZN13bucle_libm_rt8internalL15b36_char_to_intEc.exit.i, %456
  %475 = phi i64 [ %457, %456 ], [ %473, %_ZN13bucle_libm_rt8internalL15b36_char_to_intEc.exit.i ]
  %476 = phi i64 [ %458, %456 ], [ %473, %_ZN13bucle_libm_rt8internalL15b36_char_to_intEc.exit.i ]
  %477 = getelementptr inbounds nuw i8, ptr %459, i64 1
  br label %456, !llvm.loop !191

478:                                              ; preds = %456
  %479 = sub nsw i32 -127, %78
  %480 = getelementptr inbounds nuw i8, ptr %2, i64 32
  store i64 %457, ptr %480, align 8, !noalias !185
  %481 = getelementptr inbounds nuw i8, ptr %2, i64 %457
  %482 = tail call i64 @llvm.umin.i64(i64 %457, i64 16)
  %483 = sub nsw i64 0, %482
  %484 = getelementptr inbounds i8, ptr %481, i64 %483
  %485 = sub i64 %457, %482
  %486 = icmp eq i64 %457, 0
  br i1 %486, label %_ZN13bucle_libm_rt8internal17parse_with_prefixINS_6BigIntILy128ELb0EyEEEET_PKc.exit, label %487

487:                                              ; preds = %478
  %488 = and i64 %482, 7
  %489 = icmp ult i64 %457, 8
  br i1 %489, label %574, label %490

490:                                              ; preds = %487
  %491 = and i64 %482, 24
  %492 = load i8, ptr %484, align 1, !tbaa !79, !noalias !185
  %493 = zext i8 %492 to i64
  %494 = getelementptr inbounds nuw i8, ptr %484, i64 1
  %495 = load i8, ptr %494, align 1, !tbaa !79, !noalias !185
  %496 = zext i8 %495 to i64
  %497 = getelementptr inbounds nuw i8, ptr %484, i64 2
  %498 = load i8, ptr %497, align 1, !tbaa !79, !noalias !185
  %499 = zext i8 %498 to i64
  %500 = getelementptr inbounds nuw i8, ptr %484, i64 3
  %501 = load i8, ptr %500, align 1, !tbaa !79, !noalias !185
  %502 = zext i8 %501 to i64
  %503 = getelementptr inbounds nuw i8, ptr %484, i64 4
  %504 = load i8, ptr %503, align 1, !tbaa !79, !noalias !185
  %505 = zext i8 %504 to i64
  %506 = getelementptr inbounds nuw i8, ptr %484, i64 5
  %507 = shl nuw nsw i64 %493, 20
  %508 = shl nuw nsw i64 %496, 16
  %509 = add nuw nsw i64 %507, %508
  %510 = shl nuw nsw i64 %499, 12
  %511 = shl nuw nsw i64 %502, 8
  %512 = add nuw nsw i64 %511, %510
  %513 = add nuw nsw i64 %512, %509
  %514 = load i8, ptr %506, align 1, !tbaa !79, !noalias !185
  %515 = zext i8 %514 to i64
  %516 = or disjoint i64 %513, %515
  %517 = getelementptr inbounds nuw i8, ptr %484, i64 6
  %518 = load i8, ptr %517, align 1, !tbaa !79, !noalias !185
  %519 = zext i8 %518 to i64
  %520 = getelementptr inbounds nuw i8, ptr %484, i64 7
  %521 = shl nuw nsw i64 %505, 12
  %522 = shl nuw nsw i64 %516, 8
  %523 = add nuw nsw i64 %521, %522
  %524 = shl nuw nsw i64 %519, 4
  %525 = load i8, ptr %520, align 1, !tbaa !79, !noalias !185
  %526 = zext i8 %525 to i64
  %527 = add nuw nsw i64 %524, %526
  %528 = add nuw i64 %527, %523
  %529 = icmp eq i64 %491, 8
  br i1 %529, label %571, label %530, !llvm.loop !192

530:                                              ; preds = %490
  %531 = getelementptr inbounds nuw i8, ptr %484, i64 8
  %532 = load i8, ptr %531, align 1, !tbaa !79, !noalias !185
  %533 = zext i8 %532 to i64
  %534 = getelementptr inbounds nuw i8, ptr %484, i64 9
  %535 = shl i64 %528, 8
  %536 = shl nuw nsw i64 %533, 4
  %537 = add i64 %536, %535
  %538 = load i8, ptr %534, align 1, !tbaa !79, !noalias !185
  %539 = zext i8 %538 to i64
  %540 = add i64 %537, %539
  %541 = getelementptr inbounds nuw i8, ptr %484, i64 10
  %542 = load i8, ptr %541, align 1, !tbaa !79, !noalias !185
  %543 = zext i8 %542 to i64
  %544 = getelementptr inbounds nuw i8, ptr %484, i64 11
  %545 = load i8, ptr %544, align 1, !tbaa !79, !noalias !185
  %546 = zext i8 %545 to i64
  %547 = getelementptr inbounds nuw i8, ptr %484, i64 12
  %548 = load i8, ptr %547, align 1, !tbaa !79, !noalias !185
  %549 = zext i8 %548 to i64
  %550 = getelementptr inbounds nuw i8, ptr %484, i64 13
  %551 = shl i64 %540, 16
  %552 = shl nuw nsw i64 %543, 12
  %553 = shl nuw nsw i64 %546, 8
  %554 = add nuw nsw i64 %553, %552
  %555 = add i64 %554, %551
  %556 = load i8, ptr %550, align 1, !tbaa !79, !noalias !185
  %557 = zext i8 %556 to i64
  %558 = or disjoint i64 %555, %557
  %559 = getelementptr inbounds nuw i8, ptr %484, i64 14
  %560 = load i8, ptr %559, align 1, !tbaa !79, !noalias !185
  %561 = zext i8 %560 to i64
  %562 = getelementptr inbounds nuw i8, ptr %484, i64 15
  %563 = shl nuw nsw i64 %549, 12
  %564 = shl i64 %558, 8
  %565 = add i64 %563, %564
  %566 = shl nuw nsw i64 %561, 4
  %567 = load i8, ptr %562, align 1, !tbaa !79, !noalias !185
  %568 = zext i8 %567 to i64
  %569 = add nuw nsw i64 %566, %568
  %570 = add i64 %569, %565
  br label %571

571:                                              ; preds = %530, %490
  %.lcssa79 = phi i64 [ %528, %490 ], [ %570, %530 ]
  %572 = getelementptr i8, ptr %2, i64 %485
  %scevgep.i = getelementptr i8, ptr %572, i64 %491
  %573 = icmp eq i64 %488, 0
  br i1 %573, label %.loopexit4.i, label %574

574:                                              ; preds = %571, %487
  %575 = phi i64 [ 0, %487 ], [ %.lcssa79, %571 ]
  %576 = phi ptr [ %484, %487 ], [ %scevgep.i, %571 ]
  %577 = icmp ne i64 %488, 0
  tail call void @llvm.assume(i1 %577), !noalias !182
  br label %578

578:                                              ; preds = %578, %574
  %579 = phi i64 [ %585, %578 ], [ %575, %574 ]
  %580 = phi ptr [ %586, %578 ], [ %576, %574 ]
  %581 = phi i64 [ %587, %578 ], [ 0, %574 ]
  %582 = shl i64 %579, 4
  %583 = load i8, ptr %580, align 1, !tbaa !79, !noalias !185
  %584 = zext i8 %583 to i64
  %585 = add i64 %582, %584
  %586 = getelementptr inbounds nuw i8, ptr %580, i64 1
  %587 = add nuw nsw i64 %581, 1
  %588 = icmp eq i64 %587, %488
  br i1 %588, label %.loopexit4.i, label %578, !llvm.loop !193

.loopexit4.i:                                     ; preds = %578, %571
  %589 = phi i64 [ %.lcssa79, %571 ], [ %585, %578 ]
  %590 = icmp ult i64 %457, 17
  br i1 %590, label %_ZN13bucle_libm_rt8internal17parse_with_prefixINS_6BigIntILy128ELb0EyEEEET_PKc.exit, label %591

591:                                              ; preds = %.loopexit4.i
  %592 = tail call i64 @llvm.umin.i64(i64 %485, i64 16)
  %593 = sub nsw i64 0, %592
  %594 = getelementptr inbounds i8, ptr %484, i64 %593
  %595 = and i64 %592, 7
  %596 = icmp ult i64 %485, 8
  br i1 %596, label %650, label %597

597:                                              ; preds = %591
  %598 = and i64 %592, 24
  br label %599

599:                                              ; preds = %599, %597
  %600 = phi i64 [ 0, %597 ], [ %641, %599 ]
  %601 = phi ptr [ %594, %597 ], [ %642, %599 ]
  %602 = phi i64 [ 0, %597 ], [ %643, %599 ]
  %603 = load i8, ptr %601, align 1, !tbaa !79, !noalias !185
  %604 = zext i8 %603 to i64
  %605 = getelementptr inbounds nuw i8, ptr %601, i64 1
  %606 = shl i64 %600, 8
  %607 = shl nuw nsw i64 %604, 4
  %608 = add i64 %607, %606
  %609 = load i8, ptr %605, align 1, !tbaa !79, !noalias !185
  %610 = zext i8 %609 to i64
  %611 = add i64 %608, %610
  %612 = getelementptr inbounds nuw i8, ptr %601, i64 2
  %613 = load i8, ptr %612, align 1, !tbaa !79, !noalias !185
  %614 = zext i8 %613 to i64
  %615 = getelementptr inbounds nuw i8, ptr %601, i64 3
  %616 = load i8, ptr %615, align 1, !tbaa !79, !noalias !185
  %617 = zext i8 %616 to i64
  %618 = getelementptr inbounds nuw i8, ptr %601, i64 4
  %619 = load i8, ptr %618, align 1, !tbaa !79, !noalias !185
  %620 = zext i8 %619 to i64
  %621 = getelementptr inbounds nuw i8, ptr %601, i64 5
  %622 = shl i64 %611, 16
  %623 = shl nuw nsw i64 %614, 12
  %624 = shl nuw nsw i64 %617, 8
  %625 = add nuw nsw i64 %624, %623
  %626 = add i64 %625, %622
  %627 = load i8, ptr %621, align 1, !tbaa !79, !noalias !185
  %628 = zext i8 %627 to i64
  %629 = or disjoint i64 %626, %628
  %630 = getelementptr inbounds nuw i8, ptr %601, i64 6
  %631 = load i8, ptr %630, align 1, !tbaa !79, !noalias !185
  %632 = zext i8 %631 to i64
  %633 = getelementptr inbounds nuw i8, ptr %601, i64 7
  %634 = shl nuw nsw i64 %620, 12
  %635 = shl i64 %629, 8
  %636 = add i64 %634, %635
  %637 = shl nuw nsw i64 %632, 4
  %638 = load i8, ptr %633, align 1, !tbaa !79, !noalias !185
  %639 = zext i8 %638 to i64
  %640 = add nuw nsw i64 %637, %639
  %641 = add i64 %640, %636
  %642 = getelementptr inbounds nuw i8, ptr %601, i64 8
  %643 = add i64 %602, 8
  %644 = icmp eq i64 %643, %598
  br i1 %644, label %645, label %599, !llvm.loop !195

645:                                              ; preds = %599
  %646 = add nuw nsw i64 %482, %592
  %647 = sub i64 %457, %646
  %648 = getelementptr i8, ptr %2, i64 %647
  %scevgep26.i = getelementptr i8, ptr %648, i64 %598
  %649 = icmp eq i64 %595, 0
  br i1 %649, label %_ZN13bucle_libm_rt8internal17parse_with_prefixINS_6BigIntILy128ELb0EyEEEET_PKc.exit, label %650

650:                                              ; preds = %645, %591
  %651 = phi i64 [ 0, %591 ], [ %641, %645 ]
  %652 = phi ptr [ %594, %591 ], [ %scevgep26.i, %645 ]
  %653 = icmp ne i64 %595, 0
  tail call void @llvm.assume(i1 %653), !noalias !182
  br label %654

654:                                              ; preds = %654, %650
  %655 = phi i64 [ %661, %654 ], [ %651, %650 ]
  %656 = phi ptr [ %662, %654 ], [ %652, %650 ]
  %657 = phi i64 [ %663, %654 ], [ 0, %650 ]
  %658 = shl i64 %655, 4
  %659 = load i8, ptr %656, align 1, !tbaa !79, !noalias !185
  %660 = zext i8 %659 to i64
  %661 = add i64 %658, %660
  %662 = getelementptr inbounds nuw i8, ptr %656, i64 1
  %663 = add nuw nsw i64 %657, 1
  %664 = icmp eq i64 %663, %595
  br i1 %664, label %_ZN13bucle_libm_rt8internal17parse_with_prefixINS_6BigIntILy128ELb0EyEEEET_PKc.exit, label %654, !llvm.loop !196

_ZN13bucle_libm_rt8internal17parse_with_prefixINS_6BigIntILy128ELb0EyEEEET_PKc.exit: ; preds = %654, %478, %.loopexit4.i, %645
  %665 = phi i64 [ %589, %.loopexit4.i ], [ 0, %478 ], [ %589, %645 ], [ %589, %654 ]
  %666 = phi i64 [ 0, %.loopexit4.i ], [ 0, %478 ], [ %641, %645 ], [ %661, %654 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #45, !noalias !185
  %667 = icmp eq i64 %665, 0
  %668 = icmp eq i64 %666, 0
  %669 = select i1 %667, i1 %668, i1 false
  br i1 %669, label %702, label %670

670:                                              ; preds = %_ZN13bucle_libm_rt8internal17parse_with_prefixINS_6BigIntILy128ELb0EyEEEET_PKc.exit
  %671 = tail call range(i64 0, 65) i64 @llvm.ctlz.i64(i64 %666, i1 false)
  %672 = trunc nuw nsw i64 %671 to i32
  %673 = tail call range(i64 0, 65) i64 @llvm.ctlz.i64(i64 %665, i1 false)
  %674 = trunc nuw nsw i64 %673 to i32
  %675 = select i1 %668, i32 %674, i32 0
  %676 = add nuw nsw i32 %675, %672
  %677 = sub nsw i32 %479, %676
  %678 = zext nneg i32 %676 to i64
  call void @llvm.lifetime.start.p0(ptr nonnull %5), !noalias !182
  store i64 %665, ptr %5, align 8, !noalias !182
  %679 = getelementptr inbounds nuw i8, ptr %5, i64 8
  store i64 %666, ptr %679, align 8, !tbaa !79, !noalias !182
  %680 = icmp eq i32 %676, 0
  br i1 %680, label %699, label %681

681:                                              ; preds = %670
  %682 = lshr i64 %678, 6
  %683 = and i64 %678, 63
  %684 = icmp samesign ult i32 %676, 128
  tail call void @llvm.assume(i1 %684)
  %685 = xor i64 %682, 1
  %686 = getelementptr inbounds nuw i64, ptr %5, i64 %685
  %687 = load i64, ptr %686, align 8, !tbaa !93, !noalias !197
  %688 = icmp eq i64 %682, 0
  br i1 %688, label %691, label %689

689:                                              ; preds = %681
  %690 = shl i64 %687, %683
  br label %695

691:                                              ; preds = %681
  %692 = icmp eq i64 %683, 0
  %693 = tail call i64 @llvm.fshl.i64(i64 %687, i64 %665, i64 %678)
  %694 = select i1 %692, i64 %687, i64 %693
  br label %695

695:                                              ; preds = %691, %689
  %696 = phi i64 [ %694, %691 ], [ %690, %689 ]
  %697 = phi i64 [ %665, %691 ], [ 0, %689 ]
  %698 = shl i64 %697, %683
  br label %699

699:                                              ; preds = %695, %670
  %700 = phi i64 [ %696, %695 ], [ %666, %670 ]
  %701 = phi i64 [ %698, %695 ], [ %665, %670 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %5), !noalias !182
  br label %702

702:                                              ; preds = %_ZN13bucle_libm_rt8internal17parse_with_prefixINS_6BigIntILy128ELb0EyEEEET_PKc.exit, %699
  %703 = phi i64 [ 0, %_ZN13bucle_libm_rt8internal17parse_with_prefixINS_6BigIntILy128ELb0EyEEEET_PKc.exit ], [ %701, %699 ]
  %704 = phi i32 [ %479, %_ZN13bucle_libm_rt8internal17parse_with_prefixINS_6BigIntILy128ELb0EyEEEET_PKc.exit ], [ %677, %699 ]
  %705 = phi i64 [ 0, %_ZN13bucle_libm_rt8internal17parse_with_prefixINS_6BigIntILy128ELb0EyEEEET_PKc.exit ], [ %700, %699 ]
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %22, ptr noundef nonnull align 8 dereferenceable(24) %21, i64 24, i1 false), !tbaa.struct !78, !noalias !182
  store i8 1, ptr %23, align 8, !tbaa !76, !noalias !182
  %706 = getelementptr inbounds nuw i8, ptr %23, i64 4
  store i32 %704, ptr %706, align 4, !tbaa !35, !noalias !182
  %707 = getelementptr inbounds nuw i8, ptr %23, i64 8
  store i64 %703, ptr %707, align 8, !noalias !182
  %708 = getelementptr inbounds nuw i8, ptr %23, i64 16
  store i64 %705, ptr %708, align 8, !tbaa !79, !noalias !182
  call void @llvm.lifetime.start.p0(ptr nonnull %3), !noalias !182
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %3, ptr dead_on_return noundef nonnull %22, ptr dead_on_return noundef nonnull %23), !noalias !182
  call void @llvm.lifetime.start.p0(ptr nonnull %24) #45, !noalias !182
  call fastcc void @_ZN13bucle_libm_rt6fputilL8polyevalINS0_11DyadicFloatILy128EEEJS3_S3_S3_S3_S3_S3_EEENS_3cpp9enable_ifIXgtstT_Ly8EES6_E4typeERKS6_SA_DpRKT0_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %24, ptr noundef nonnull align 8 dereferenceable(24) %6, ptr noundef nonnull align 8 dereferenceable(24) @__const._ZN13bucle_libm_rt4math14expm1_internalL16poly_approx_f128ERKNS_6fputil11DyadicFloatILy128EEE.COEFFS_128, ptr noundef nonnull align 8 dereferenceable(24) getelementptr inbounds nuw (i8, ptr @__const._ZN13bucle_libm_rt4math14expm1_internalL16poly_approx_f128ERKNS_6fputil11DyadicFloatILy128EEE.COEFFS_128, i64 24), ptr noundef nonnull align 8 dereferenceable(24) getelementptr inbounds nuw (i8, ptr @__const._ZN13bucle_libm_rt4math14expm1_internalL16poly_approx_f128ERKNS_6fputil11DyadicFloatILy128EEE.COEFFS_128, i64 48), ptr noundef nonnull align 8 dereferenceable(24) getelementptr inbounds nuw (i8, ptr @__const._ZN13bucle_libm_rt4math14expm1_internalL16poly_approx_f128ERKNS_6fputil11DyadicFloatILy128EEE.COEFFS_128, i64 72), ptr noundef nonnull align 8 dereferenceable(24) getelementptr inbounds nuw (i8, ptr @__const._ZN13bucle_libm_rt4math14expm1_internalL16poly_approx_f128ERKNS_6fputil11DyadicFloatILy128EEE.COEFFS_128, i64 96), ptr noundef nonnull align 8 dereferenceable(24) getelementptr inbounds nuw (i8, ptr @__const._ZN13bucle_libm_rt4math14expm1_internalL16poly_approx_f128ERKNS_6fputil11DyadicFloatILy128EEE.COEFFS_128, i64 120), ptr noundef nonnull align 8 dereferenceable(24) getelementptr inbounds nuw (i8, ptr @__const._ZN13bucle_libm_rt4math14expm1_internalL16poly_approx_f128ERKNS_6fputil11DyadicFloatILy128EEE.COEFFS_128, i64 144)), !noalias !182
  call void @llvm.lifetime.start.p0(ptr nonnull %25) #45, !noalias !182
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %25, ptr noundef nonnull align 8 dereferenceable(24) %21, ptr noundef nonnull align 8 dereferenceable(24) %6), !noalias !182
  call void @llvm.lifetime.start.p0(ptr nonnull %4), !noalias !182
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %4, ptr noundef nonnull align 8 dereferenceable(24) %25, ptr noundef nonnull align 8 dereferenceable(24) %24), !noalias !200
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %28, ptr dead_on_return noundef nonnull %3, ptr dead_on_return noundef nonnull %4)
  call void @llvm.lifetime.end.p0(ptr nonnull %3), !noalias !182
  call void @llvm.lifetime.end.p0(ptr nonnull %4), !noalias !182
  call void @llvm.lifetime.end.p0(ptr nonnull %25) #45, !noalias !182
  %709 = getelementptr inbounds nuw i8, ptr %28, i64 4
  %710 = load i32, ptr %709, align 4, !tbaa !86, !alias.scope !182
  %711 = add i32 %710, %78
  store i32 %711, ptr %709, align 4, !tbaa !86, !alias.scope !182
  call void @llvm.lifetime.end.p0(ptr nonnull %24) #45, !noalias !182
  call void @llvm.lifetime.end.p0(ptr nonnull %21) #45, !noalias !182
  call void @llvm.lifetime.end.p0(ptr nonnull %16) #45, !noalias !182
  call void @llvm.lifetime.end.p0(ptr nonnull %11) #45, !noalias !182
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #45, !noalias !182
  call void @llvm.lifetime.end.p0(ptr nonnull %7)
  call void @llvm.lifetime.end.p0(ptr nonnull %8)
  call void @llvm.lifetime.end.p0(ptr nonnull %9)
  call void @llvm.lifetime.end.p0(ptr nonnull %10)
  call void @llvm.lifetime.end.p0(ptr nonnull %12)
  call void @llvm.lifetime.end.p0(ptr nonnull %13)
  call void @llvm.lifetime.end.p0(ptr nonnull %14)
  call void @llvm.lifetime.end.p0(ptr nonnull %15)
  call void @llvm.lifetime.end.p0(ptr nonnull %17)
  call void @llvm.lifetime.end.p0(ptr nonnull %18)
  call void @llvm.lifetime.end.p0(ptr nonnull %19)
  call void @llvm.lifetime.end.p0(ptr nonnull %20)
  call void @llvm.lifetime.end.p0(ptr nonnull %22)
  call void @llvm.lifetime.end.p0(ptr nonnull %23)
  %712 = call fastcc noundef double @_ZNK13bucle_libm_rt6fputil11DyadicFloatILy128EE7fast_asIdLb0EvEET_v(ptr noundef nonnull align 8 dereferenceable(24) %28)
  call void @llvm.lifetime.end.p0(ptr nonnull %28) #45
  br label %713

713:                                              ; preds = %126, %702, %242, %66, %58, %54, %52, %50, %47, %44, %42
  %714 = phi double [ %0, %52 ], [ 0x7FEFFFFFFFFFFFFF, %58 ], [ %46, %44 ], [ %.0..0..0..0.1, %47 ], [ %0, %42 ], [ -1.000000e+00, %50 ], [ %.0..0..0..0.3, %54 ], [ %67, %66 ], [ %131, %126 ], [ %247, %242 ], [ %712, %702 ]
  ret double %714
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.usub.sat.i64(i64, i64) #8

; Function Attrs: mustprogress nofree noinline norecurse nounwind memory(read, inaccessiblemem: readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local noundef double @bucle_libm_log(double noundef %0) local_unnamed_addr #38 {
  %2 = alloca %"struct.bucle_libm_rt::cpp::array", align 8
  %3 = alloca %"struct.bucle_libm_rt::cpp::array", align 8
  %4 = alloca %"struct.bucle_libm_rt::BigInt.20", align 8
  %5 = alloca %"struct.bucle_libm_rt::BigInt.20", align 8
  %6 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %7 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %8 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %9 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %10 = alloca %"struct.bucle_libm_rt::BigInt", align 8
  %11 = alloca %"struct.bucle_libm_rt::BigInt", align 8
  %12 = alloca %"struct.bucle_libm_rt::BigInt", align 8
  %13 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %14 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %15 = alloca %"struct.bucle_libm_rt::BigInt", align 8
  %16 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %17 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %18 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %19 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %20 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %21 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %22 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %23 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %24 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %25 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %26 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %27 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %28 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %29 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %30 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %31 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %32 = bitcast double %0 to i64
  %33 = icmp eq i64 %32, 4607182418800017408
  br i1 %33, label %475, label %34

34:                                               ; preds = %1
  %35 = add i64 %32, -9218868437227405312
  %36 = icmp ult i64 %35, -9214364837600034816
  br i1 %36, label %37, label %51

37:                                               ; preds = %34
  %38 = fcmp oeq double %0, 0.000000e+00
  br i1 %38, label %475, label %39

39:                                               ; preds = %37
  %40 = icmp sgt i64 %32, -1
  %41 = tail call double @llvm.fabs.f64(double %0)
  %42 = bitcast double %41 to i64
  %43 = icmp samesign ugt i64 %42, 9218868437227405312
  %44 = select i1 %40, i1 true, i1 %43
  br i1 %44, label %45, label %475

45:                                               ; preds = %39
  %46 = and i64 %32, 9218868437227405312
  %47 = icmp eq i64 %46, 9218868437227405312
  br i1 %47, label %475, label %48

48:                                               ; preds = %45
  %49 = fmul double %0, 0x4330000000000000
  %50 = bitcast double %49 to i64
  br label %51

51:                                               ; preds = %48, %34
  %52 = phi i32 [ -1075, %48 ], [ -1023, %34 ]
  %53 = phi i64 [ %50, %48 ], [ %32, %34 ]
  %54 = lshr i64 %53, 45
  %55 = and i64 %54, 127
  %56 = getelementptr inbounds nuw double, ptr @_ZN13bucle_libm_rt25common_constants_internalL2RDE, i64 %55
  %57 = load double, ptr %56, align 8, !tbaa !73
  %58 = add i64 %53, 35184372088832
  %59 = lshr i64 %58, 52
  %60 = trunc nuw nsw i64 %59 to i32
  %61 = add nsw i32 %52, %60
  %62 = sitofp i32 %61 to double
  %63 = getelementptr inbounds nuw { double, double }, ptr @_ZN13bucle_libm_rt25common_constants_internalL8LOG_R_DDE, i64 %55
  %64 = getelementptr inbounds nuw i8, ptr %63, i64 8
  %65 = load double, ptr %64, align 8, !tbaa !160
  %66 = tail call noundef double @llvm.fma.f64(double %62, double 0x3FE62E42FEFA3800, double %65)
  %67 = load double, ptr %63, align 16, !tbaa !164
  %68 = tail call noundef double @llvm.fma.f64(double %62, double 0x3D2EF35793C76730, double %67)
  %69 = and i64 %53, 4503599627370495
  %70 = or disjoint i64 %69, 4607182418800017408
  %71 = bitcast i64 %70 to double
  %72 = tail call noundef double @llvm.fma.f64(double %57, double %71, double -1.000000e+00)
  %73 = fadd double %72, %66
  %74 = fsub double %73, %66
  %75 = fsub double %72, %74
  %76 = fmul double %72, %72
  %77 = tail call noundef double @llvm.fma.f64(double %72, double 0x3FD5555555554A9B, double 0xBFDFFFFFFFFFFFFF)
  %78 = tail call noundef double @llvm.fma.f64(double %72, double 0x3FC99999DCC9823C, double 0xBFD0000000094567)
  %79 = tail call noundef double @llvm.fma.f64(double %72, double 0x3FC21A02C4E624D7, double 0xBFC55550AC2E537A)
  %80 = fadd double %68, %75
  %81 = tail call noundef double @llvm.fma.f64(double %76, double %79, double %78)
  %82 = tail call noundef double @llvm.fma.f64(double %76, double %81, double %77)
  %83 = tail call noundef double @llvm.fma.f64(double %76, double %82, double %80)
  %84 = tail call noundef double @llvm.fma.f64(double %76, double 0x3CD0000000000000, double 0x3AA0000000000000)
  %85 = fsub double %83, %84
  %86 = fadd double %73, %85
  %87 = fadd double %84, %83
  %88 = fadd double %73, %87
  %89 = fcmp oeq double %86, %88
  br i1 %89, label %475, label %90

90:                                               ; preds = %51
  call void @llvm.lifetime.start.p0(ptr nonnull %18)
  call void @llvm.lifetime.start.p0(ptr nonnull %19)
  call void @llvm.lifetime.start.p0(ptr nonnull %21)
  call void @llvm.lifetime.start.p0(ptr nonnull %22)
  call void @llvm.lifetime.start.p0(ptr nonnull %25)
  call void @llvm.lifetime.start.p0(ptr nonnull %26)
  call void @llvm.lifetime.start.p0(ptr nonnull %28)
  call void @llvm.lifetime.start.p0(ptr nonnull %29)
  call void @llvm.lifetime.start.p0(ptr nonnull %16) #45
  %91 = sitofp i32 %61 to float
  %92 = getelementptr inbounds nuw i8, ptr %16, i64 4
  %93 = bitcast float %91 to i32
  %94 = lshr i32 %93, 31
  %95 = trunc nuw nsw i32 %94 to i8
  store i8 %95, ptr %16, align 8, !tbaa !76
  %96 = lshr i32 %93, 23
  %97 = and i32 %96, 255
  %98 = icmp eq i32 %61, 0
  %99 = icmp eq i32 %97, 0
  %100 = add nsw i32 %97, -150
  %101 = select i1 %99, i32 -149, i32 %100
  %102 = select i1 %98, i32 -23, i32 %101
  store i32 %102, ptr %92, align 4, !tbaa !86
  %103 = and i32 %93, 2139095040
  %104 = icmp eq i32 %103, 0
  %105 = and i32 %93, 8388607
  %106 = or disjoint i32 %105, 8388608
  %107 = select i1 %104, i32 %105, i32 %106
  %108 = icmp eq i32 %107, 0
  br i1 %108, label %117, label %109

109:                                              ; preds = %90
  %110 = zext nneg i32 %107 to i64
  %111 = tail call range(i32 8, 33) i32 @llvm.ctlz.i32(i32 %107, i1 true)
  %112 = or disjoint i32 %111, 96
  %113 = sub nsw i32 %102, %112
  store i32 %113, ptr %92, align 4, !tbaa !86
  %114 = and i32 %112, 63
  %115 = zext nneg i32 %114 to i64
  %116 = shl i64 %110, %115
  br label %117

117:                                              ; preds = %109, %90
  %118 = phi i64 [ %116, %109 ], [ 0, %90 ]
  %119 = getelementptr inbounds nuw i8, ptr %16, i64 16
  %120 = getelementptr inbounds nuw i8, ptr %16, i64 8
  store i64 0, ptr %120, align 8
  store i64 %118, ptr %119, align 8, !tbaa !79
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %17, ptr noundef nonnull align 8 dereferenceable(24) @_ZN13bucle_libm_rt4math12log_internal5LOG_2E, ptr noundef nonnull align 8 dereferenceable(24) %16)
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %18, ptr noundef nonnull align 8 dereferenceable(24) %17, i64 24, i1 false)
  %121 = getelementptr inbounds nuw %"struct.bucle_libm_rt::fputil::DyadicFloat", ptr @_ZN13bucle_libm_rt4math12log_internal9LOG_TABLEE, i64 %55
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %19, ptr noundef nonnull align 8 dereferenceable(24) %121, i64 24, i1 false), !tbaa.struct !78
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %17, ptr dead_on_return noundef nonnull %18, ptr dead_on_return noundef nonnull %19)
  call void @llvm.lifetime.start.p0(ptr nonnull %20) #45
  tail call void @llvm.experimental.noalias.scope.decl(metadata !203)
  call void @llvm.lifetime.start.p0(ptr nonnull %6)
  call void @llvm.lifetime.start.p0(ptr nonnull %7)
  call void @llvm.lifetime.start.p0(ptr nonnull %8)
  call void @llvm.lifetime.start.p0(ptr nonnull %9)
  call void @llvm.lifetime.start.p0(ptr nonnull %13)
  call void @llvm.lifetime.start.p0(ptr nonnull %14)
  %122 = fmul double %72, 0x43B0000000000000
  %123 = fptosi double %122 to i64
  %124 = add i64 %123, 4538783999459328
  %125 = ashr i64 %124, 46
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %6, ptr noundef nonnull align 8 dereferenceable(24) %17, i64 24, i1 false)
  %126 = getelementptr inbounds nuw %"struct.bucle_libm_rt::fputil::DyadicFloat", ptr getelementptr inbounds nuw (i8, ptr @_ZN13bucle_libm_rt4math12log_internal9LOG_TABLEE, i64 3072), i64 %125
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %7, ptr noundef nonnull align 8 dereferenceable(24) %126, i64 24, i1 false), !tbaa.struct !78, !noalias !203
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %17, ptr dead_on_return noundef nonnull %6, ptr dead_on_return noundef nonnull %7)
  %127 = getelementptr inbounds nuw i32, ptr @_ZN13bucle_libm_rt25common_constants_internalL2S2E, i64 %125
  %128 = load i32, ptr %127, align 4, !tbaa !35, !noalias !203
  %129 = sext i32 %128 to i64
  %130 = shl i64 %123, 16
  %131 = add i64 %123, 1152921504606846976
  %132 = mul i64 %131, %129
  %133 = add i64 %132, %130
  %134 = add i64 %133, 2900318160026599424
  %135 = ashr i64 %134, 55
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %8, ptr noundef nonnull align 8 dereferenceable(24) %17, i64 24, i1 false)
  %136 = getelementptr inbounds nuw %"struct.bucle_libm_rt::fputil::DyadicFloat", ptr getelementptr inbounds nuw (i8, ptr @_ZN13bucle_libm_rt4math12log_internal9LOG_TABLEE, i64 7704), i64 %135
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %9, ptr noundef nonnull align 8 dereferenceable(24) %136, i64 24, i1 false), !tbaa.struct !78, !noalias !203
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %17, ptr dead_on_return noundef nonnull %8, ptr dead_on_return noundef nonnull %9)
  %137 = getelementptr inbounds nuw i32, ptr @_ZN13bucle_libm_rt25common_constants_internalL2S3E, i64 %135
  %138 = load i32, ptr %137, align 4, !tbaa !35, !noalias !203
  %139 = sext i32 %138 to i64
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #45, !noalias !203
  %140 = icmp eq i64 %135, 80
  store i64 %139, ptr %10, align 8, !tbaa !93, !noalias !203
  %141 = ashr i64 %139, 63
  %142 = select i1 %140, i64 0, i64 %141
  %143 = getelementptr inbounds nuw i8, ptr %10, i64 8
  store i64 %142, ptr %143, align 8, !tbaa !93, !noalias !203
  call void @llvm.lifetime.start.p0(ptr nonnull %11) #45, !noalias !203
  store i64 %133, ptr %11, align 8, !tbaa !93, !noalias !203
  %144 = ashr i64 %133, 63
  %145 = getelementptr inbounds nuw i8, ptr %11, i64 8
  store i64 %144, ptr %145, align 8, !tbaa !93, !noalias !203
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #45, !noalias !206
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(32) %5, i8 0, i64 32, i1 false), !noalias !206
  %146 = lshr i64 %142, 32
  %147 = and i64 %142, 4294967295
  br label %148

148:                                              ; preds = %238, %117
  %149 = phi i64 [ 0, %117 ], [ %243, %238 ]
  %150 = phi i64 [ 0, %117 ], [ %241, %238 ]
  %151 = phi i64 [ 0, %117 ], [ %240, %238 ]
  %152 = tail call i64 @llvm.usub.sat.i64(i64 %149, i64 1)
  %153 = icmp ne i64 %149, 0
  %154 = zext i1 %153 to i64
  %155 = icmp samesign ugt i64 %152, %154
  br i1 %155, label %238, label %156

156:                                              ; preds = %148
  %157 = getelementptr inbounds nuw i64, ptr %10, i64 %152
  %158 = load i64, ptr %157, align 8, !tbaa !93, !noalias !206
  %159 = sub nsw i64 %149, %152
  %160 = getelementptr inbounds nuw i64, ptr %11, i64 %159
  %161 = load i64, ptr %160, align 8, !tbaa !93, !noalias !206
  %162 = and i64 %158, 4294967295
  %163 = and i64 %161, 4294967295
  %164 = lshr i64 %158, 32
  %165 = lshr i64 %161, 32
  %166 = mul nuw i64 %163, %162
  %167 = mul nuw i64 %163, %164
  %168 = mul nuw i64 %165, %162
  %169 = mul nuw i64 %165, %164
  %170 = shl i64 %167, 32
  %171 = tail call { i64, i1 } @llvm.uadd.with.overflow.i64(i64 %166, i64 %170)
  %172 = extractvalue { i64, i1 } %171, 1
  %173 = extractvalue { i64, i1 } %171, 0
  %174 = zext i1 %172 to i64
  %175 = lshr i64 %167, 32
  %176 = add nuw i64 %175, %169
  %177 = shl i64 %168, 32
  %178 = tail call { i64, i1 } @llvm.uadd.with.overflow.i64(i64 %173, i64 %177)
  %179 = extractvalue { i64, i1 } %178, 1
  %180 = extractvalue { i64, i1 } %178, 0
  %181 = zext i1 %179 to i64
  %182 = lshr i64 %168, 32
  %183 = add nuw i64 %176, %182
  %184 = add nuw i64 %183, %174
  %185 = add nuw i64 %184, %181
  %186 = tail call { i64, i1 } @llvm.uadd.with.overflow.i64(i64 %151, i64 %180)
  %187 = extractvalue { i64, i1 } %186, 1
  %188 = extractvalue { i64, i1 } %186, 0
  %189 = zext i1 %187 to i64
  %190 = tail call { i64, i1 } @llvm.uadd.with.overflow.i64(i64 %150, i64 %185)
  %191 = extractvalue { i64, i1 } %190, 1
  %192 = extractvalue { i64, i1 } %190, 0
  %193 = tail call { i64, i1 } @llvm.uadd.with.overflow.i64(i64 %192, i64 %189)
  %194 = extractvalue { i64, i1 } %193, 1
  %195 = extractvalue { i64, i1 } %193, 0
  %196 = or i1 %191, %194
  %197 = zext i1 %196 to i64
  %198 = icmp samesign ult i64 %152, %154
  br i1 %198, label %199, label %238

199:                                              ; preds = %156
  %200 = getelementptr i64, ptr %11, i64 %149
  %201 = getelementptr i8, ptr %200, i64 -8
  %202 = load i64, ptr %201, align 8, !tbaa !93, !noalias !206
  %203 = and i64 %202, 4294967295
  %204 = mul nuw i64 %203, %146
  %205 = lshr i64 %204, 32
  %206 = lshr i64 %202, 32
  %207 = mul nuw i64 %206, %146
  %208 = add nuw i64 %205, %207
  %209 = mul nuw i64 %206, %147
  %210 = lshr i64 %209, 32
  %211 = add nuw i64 %208, %210
  %212 = mul nuw i64 %203, %147
  %213 = shl i64 %204, 32
  %214 = tail call { i64, i1 } @llvm.uadd.with.overflow.i64(i64 %212, i64 %213)
  %215 = extractvalue { i64, i1 } %214, 1
  %216 = zext i1 %215 to i64
  %217 = add nuw i64 %211, %216
  %218 = extractvalue { i64, i1 } %214, 0
  %219 = shl i64 %209, 32
  %220 = tail call { i64, i1 } @llvm.uadd.with.overflow.i64(i64 %218, i64 %219)
  %221 = extractvalue { i64, i1 } %220, 1
  %222 = zext i1 %221 to i64
  %223 = add nuw i64 %217, %222
  %224 = tail call { i64, i1 } @llvm.uadd.with.overflow.i64(i64 %195, i64 %223)
  %225 = extractvalue { i64, i1 } %224, 1
  %226 = extractvalue { i64, i1 } %224, 0
  %227 = extractvalue { i64, i1 } %220, 0
  %228 = tail call { i64, i1 } @llvm.uadd.with.overflow.i64(i64 %188, i64 %227)
  %229 = extractvalue { i64, i1 } %228, 1
  %230 = zext i1 %229 to i64
  %231 = tail call { i64, i1 } @llvm.uadd.with.overflow.i64(i64 %226, i64 %230)
  %232 = extractvalue { i64, i1 } %231, 1
  %233 = or i1 %225, %232
  %234 = zext i1 %233 to i64
  %235 = add nuw nsw i64 %234, %197
  %236 = extractvalue { i64, i1 } %231, 0
  %237 = extractvalue { i64, i1 } %228, 0
  br label %238

238:                                              ; preds = %199, %156, %148
  %239 = phi i64 [ %151, %148 ], [ %188, %156 ], [ %237, %199 ]
  %240 = phi i64 [ %150, %148 ], [ %195, %156 ], [ %236, %199 ]
  %241 = phi i64 [ 0, %148 ], [ %197, %156 ], [ %235, %199 ]
  %242 = getelementptr inbounds nuw i64, ptr %5, i64 %149
  store i64 %239, ptr %242, align 8, !tbaa !93, !noalias !206
  %243 = add nuw nsw i64 %149, 1
  %244 = icmp eq i64 %243, 4
  br i1 %244, label %245, label %148, !llvm.loop !211

245:                                              ; preds = %238
  %246 = shl i64 %139, 55
  %247 = add i64 %246, %133
  %248 = load i64, ptr %5, align 8, !noalias !212
  %249 = getelementptr inbounds nuw i8, ptr %5, i64 8
  %250 = load i64, ptr %249, align 8, !noalias !212
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #45, !noalias !206
  call void @llvm.lifetime.end.p0(ptr nonnull %11) #45, !noalias !203
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #45, !noalias !203
  call void @llvm.lifetime.start.p0(ptr nonnull %12) #45, !noalias !203
  %251 = ashr i64 %247, 63
  %252 = tail call i64 @llvm.fshl.i64(i64 %251, i64 %247, i64 21)
  %253 = shl i64 %133, 21
  %254 = getelementptr inbounds nuw i8, ptr %12, i64 8
  %255 = tail call { i64, i1 } @llvm.uadd.with.overflow.i64(i64 %253, i64 %248)
  %256 = extractvalue { i64, i1 } %255, 1
  %257 = extractvalue { i64, i1 } %255, 0
  %258 = zext i1 %256 to i64
  store i64 %257, ptr %12, align 8, !tbaa !93, !alias.scope !213, !noalias !203
  %259 = add i64 %250, %252
  %260 = add i64 %259, %258
  store i64 %260, ptr %254, align 8, !tbaa !93, !alias.scope !213, !noalias !203
  %261 = lshr i64 %260, 4
  %262 = trunc i64 %261 to i32
  %263 = add i32 %262, 131
  %264 = ashr i32 %263, 1
  %265 = sext i32 %264 to i64
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %13, ptr noundef nonnull align 8 dereferenceable(24) %17, i64 24, i1 false)
  %266 = getelementptr inbounds nuw %"struct.bucle_libm_rt::fputil::DyadicFloat", ptr getelementptr inbounds nuw (i8, ptr @_ZN13bucle_libm_rt4math12log_internal9LOG_TABLEE, i64 11568), i64 %265
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %14, ptr noundef nonnull align 8 dereferenceable(24) %266, i64 24, i1 false), !tbaa.struct !78, !noalias !203
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %17, ptr dead_on_return noundef nonnull %13, ptr dead_on_return noundef nonnull %14)
  call void @llvm.lifetime.start.p0(ptr nonnull %15) #45, !noalias !203
  %267 = getelementptr inbounds nuw i32, ptr @_ZN13bucle_libm_rt25common_constants_internalL2S4E, i64 %265
  %268 = load i32, ptr %267, align 4, !tbaa !35, !noalias !203
  %269 = icmp eq i32 %264, 65
  %270 = zext nneg i32 %268 to i64
  %271 = sext i32 %268 to i64
  %272 = ashr i32 %268, 31
  %273 = sext i32 %272 to i64
  %274 = select i1 %269, i64 %270, i64 %271
  %275 = select i1 %269, i64 %270, i64 %273
  store i64 %274, ptr %15, align 8, !tbaa !93, !noalias !203
  %276 = getelementptr inbounds nuw i8, ptr %15, i64 8
  store i64 %275, ptr %276, align 8, !tbaa !93, !noalias !203
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #45, !noalias !216
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(32) %4, i8 0, i64 32, i1 false), !noalias !216
  %277 = lshr i64 %275, 32
  %278 = and i64 %275, 4294967295
  br label %279

279:                                              ; preds = %369, %245
  %280 = phi i64 [ 0, %245 ], [ %374, %369 ]
  %281 = phi i64 [ 0, %245 ], [ %372, %369 ]
  %282 = phi i64 [ 0, %245 ], [ %371, %369 ]
  %283 = tail call i64 @llvm.usub.sat.i64(i64 %280, i64 1)
  %284 = icmp ne i64 %280, 0
  %285 = zext i1 %284 to i64
  %286 = icmp samesign ugt i64 %283, %285
  br i1 %286, label %369, label %287

287:                                              ; preds = %279
  %288 = getelementptr inbounds nuw i64, ptr %15, i64 %283
  %289 = load i64, ptr %288, align 8, !tbaa !93, !noalias !216
  %290 = sub nsw i64 %280, %283
  %291 = getelementptr inbounds nuw i64, ptr %12, i64 %290
  %292 = load i64, ptr %291, align 8, !tbaa !93, !noalias !216
  %293 = and i64 %289, 4294967295
  %294 = and i64 %292, 4294967295
  %295 = lshr i64 %289, 32
  %296 = lshr i64 %292, 32
  %297 = mul nuw i64 %294, %293
  %298 = mul nuw i64 %294, %295
  %299 = mul nuw i64 %296, %293
  %300 = mul nuw i64 %296, %295
  %301 = shl i64 %298, 32
  %302 = tail call { i64, i1 } @llvm.uadd.with.overflow.i64(i64 %297, i64 %301)
  %303 = extractvalue { i64, i1 } %302, 1
  %304 = extractvalue { i64, i1 } %302, 0
  %305 = zext i1 %303 to i64
  %306 = lshr i64 %298, 32
  %307 = add nuw i64 %306, %300
  %308 = shl i64 %299, 32
  %309 = tail call { i64, i1 } @llvm.uadd.with.overflow.i64(i64 %304, i64 %308)
  %310 = extractvalue { i64, i1 } %309, 1
  %311 = extractvalue { i64, i1 } %309, 0
  %312 = zext i1 %310 to i64
  %313 = lshr i64 %299, 32
  %314 = add nuw i64 %307, %313
  %315 = add nuw i64 %314, %305
  %316 = add nuw i64 %315, %312
  %317 = tail call { i64, i1 } @llvm.uadd.with.overflow.i64(i64 %282, i64 %311)
  %318 = extractvalue { i64, i1 } %317, 1
  %319 = extractvalue { i64, i1 } %317, 0
  %320 = zext i1 %318 to i64
  %321 = tail call { i64, i1 } @llvm.uadd.with.overflow.i64(i64 %281, i64 %316)
  %322 = extractvalue { i64, i1 } %321, 1
  %323 = extractvalue { i64, i1 } %321, 0
  %324 = tail call { i64, i1 } @llvm.uadd.with.overflow.i64(i64 %323, i64 %320)
  %325 = extractvalue { i64, i1 } %324, 1
  %326 = extractvalue { i64, i1 } %324, 0
  %327 = or i1 %322, %325
  %328 = zext i1 %327 to i64
  %329 = icmp samesign ult i64 %283, %285
  br i1 %329, label %330, label %369

330:                                              ; preds = %287
  %331 = getelementptr i64, ptr %12, i64 %280
  %332 = getelementptr i8, ptr %331, i64 -8
  %333 = load i64, ptr %332, align 8, !tbaa !93, !noalias !216
  %334 = and i64 %333, 4294967295
  %335 = mul nuw i64 %334, %277
  %336 = lshr i64 %335, 32
  %337 = lshr i64 %333, 32
  %338 = mul nuw i64 %337, %277
  %339 = add nuw i64 %336, %338
  %340 = mul nuw i64 %337, %278
  %341 = lshr i64 %340, 32
  %342 = add nuw i64 %339, %341
  %343 = mul nuw i64 %334, %278
  %344 = shl i64 %335, 32
  %345 = tail call { i64, i1 } @llvm.uadd.with.overflow.i64(i64 %343, i64 %344)
  %346 = extractvalue { i64, i1 } %345, 1
  %347 = zext i1 %346 to i64
  %348 = add nuw i64 %342, %347
  %349 = extractvalue { i64, i1 } %345, 0
  %350 = shl i64 %340, 32
  %351 = tail call { i64, i1 } @llvm.uadd.with.overflow.i64(i64 %349, i64 %350)
  %352 = extractvalue { i64, i1 } %351, 1
  %353 = zext i1 %352 to i64
  %354 = add nuw i64 %348, %353
  %355 = tail call { i64, i1 } @llvm.uadd.with.overflow.i64(i64 %326, i64 %354)
  %356 = extractvalue { i64, i1 } %355, 1
  %357 = extractvalue { i64, i1 } %355, 0
  %358 = extractvalue { i64, i1 } %351, 0
  %359 = tail call { i64, i1 } @llvm.uadd.with.overflow.i64(i64 %319, i64 %358)
  %360 = extractvalue { i64, i1 } %359, 1
  %361 = zext i1 %360 to i64
  %362 = tail call { i64, i1 } @llvm.uadd.with.overflow.i64(i64 %357, i64 %361)
  %363 = extractvalue { i64, i1 } %362, 1
  %364 = or i1 %356, %363
  %365 = zext i1 %364 to i64
  %366 = add nuw nsw i64 %365, %328
  %367 = extractvalue { i64, i1 } %362, 0
  %368 = extractvalue { i64, i1 } %359, 0
  br label %369

369:                                              ; preds = %330, %287, %279
  %370 = phi i64 [ %282, %279 ], [ %319, %287 ], [ %368, %330 ]
  %371 = phi i64 [ %281, %279 ], [ %326, %287 ], [ %367, %330 ]
  %372 = phi i64 [ 0, %279 ], [ %328, %287 ], [ %366, %330 ]
  %373 = getelementptr inbounds nuw i64, ptr %4, i64 %280
  store i64 %370, ptr %373, align 8, !tbaa !93, !noalias !216
  %374 = add nuw nsw i64 %280, 1
  %375 = icmp eq i64 %374, 4
  br i1 %375, label %376, label %279, !llvm.loop !221

376:                                              ; preds = %369
  %377 = shl nsw i64 %274, 5
  %378 = add i64 %377, %260
  %379 = load i64, ptr %4, align 8, !noalias !222
  %380 = getelementptr inbounds nuw i8, ptr %4, i64 8
  %381 = load i64, ptr %380, align 8, !noalias !222
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #45, !noalias !216
  %382 = tail call i64 @llvm.fshl.i64(i64 %378, i64 %257, i64 28)
  %383 = shl i64 %257, 28
  %384 = tail call { i64, i1 } @llvm.uadd.with.overflow.i64(i64 %383, i64 %379)
  %385 = extractvalue { i64, i1 } %384, 1
  %386 = extractvalue { i64, i1 } %384, 0
  %387 = zext i1 %385 to i64
  %388 = add i64 %381, %382
  %389 = add i64 %388, %387
  %390 = icmp slt i64 %389, 0
  br i1 %390, label %397, label %391

391:                                              ; preds = %376
  store i8 0, ptr %20, align 8, !tbaa !76, !alias.scope !203
  %392 = getelementptr inbounds nuw i8, ptr %20, i64 4
  store i32 -125, ptr %392, align 4, !tbaa !86, !alias.scope !203
  %393 = getelementptr inbounds nuw i8, ptr %20, i64 8
  store i64 %386, ptr %393, align 8, !alias.scope !203
  %394 = getelementptr inbounds nuw i8, ptr %20, i64 16
  store i64 %389, ptr %394, align 8, !tbaa !79, !alias.scope !203
  %395 = or i64 %389, %386
  %396 = icmp eq i64 %395, 0
  br i1 %396, label %_ZN13bucle_libm_rt4math28log_range_reduction_internal19log_range_reductionEdRKNS1_5LogRRERNS_6fputil11DyadicFloatILy128EEE.exit, label %446

397:                                              ; preds = %376
  %398 = xor i64 %386, -1
  %399 = xor i64 %389, -1
  %400 = tail call { i64, i1 } @llvm.uadd.with.overflow.i64(i64 %398, i64 1)
  %401 = extractvalue { i64, i1 } %400, 1
  %402 = extractvalue { i64, i1 } %400, 0
  %403 = zext i1 %401 to i64
  %404 = add nuw i64 %403, %399
  store i8 1, ptr %20, align 8, !tbaa !76, !alias.scope !203
  %405 = getelementptr inbounds nuw i8, ptr %20, i64 4
  store i32 -125, ptr %405, align 4, !tbaa !86, !alias.scope !203
  %406 = getelementptr inbounds nuw i8, ptr %20, i64 8
  store i64 %402, ptr %406, align 8, !alias.scope !203
  %407 = getelementptr inbounds nuw i8, ptr %20, i64 16
  store i64 %404, ptr %407, align 8, !tbaa !79, !alias.scope !203
  %408 = icmp eq i64 %404, 0
  %409 = select i1 %401, i1 %408, i1 false
  br i1 %409, label %_ZN13bucle_libm_rt4math28log_range_reduction_internal19log_range_reductionEdRKNS1_5LogRRERNS_6fputil11DyadicFloatILy128EEE.exit, label %410

410:                                              ; preds = %397
  %411 = tail call range(i64 0, 65) i64 @llvm.ctlz.i64(i64 %404, i1 false)
  %412 = trunc nuw nsw i64 %411 to i32
  %413 = tail call range(i64 0, 65) i64 @llvm.ctlz.i64(i64 %402, i1 false)
  %414 = trunc nuw nsw i64 %413 to i32
  %415 = select i1 %408, i32 %414, i32 0
  %416 = add nuw nsw i32 %415, %412
  %417 = sub nuw nsw i32 -125, %416
  store i32 %417, ptr %405, align 4, !tbaa !86, !alias.scope !203
  %418 = zext nneg i32 %416 to i64
  call void @llvm.lifetime.start.p0(ptr nonnull %3), !noalias !203
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %3, ptr noundef nonnull align 8 dereferenceable(16) %406, i64 16, i1 false), !tbaa.struct !128
  %419 = icmp eq i32 %416, 0
  br i1 %419, label %420, label %424

420:                                              ; preds = %410
  %421 = load i64, ptr %3, align 8, !noalias !203
  %422 = getelementptr inbounds nuw i8, ptr %3, i64 8
  %423 = load i64, ptr %422, align 8, !tbaa !79, !noalias !203
  br label %443

424:                                              ; preds = %410
  %425 = lshr i64 %418, 6
  %426 = and i64 %418, 63
  %427 = icmp samesign ult i32 %416, 128
  tail call void @llvm.assume(i1 %427)
  %428 = xor i64 %425, 1
  %429 = getelementptr inbounds nuw i64, ptr %3, i64 %428
  %430 = load i64, ptr %429, align 8, !tbaa !93, !noalias !223
  %431 = icmp eq i64 %425, 0
  br i1 %431, label %434, label %432

432:                                              ; preds = %424
  %433 = shl i64 %430, %426
  br label %439

434:                                              ; preds = %424
  %435 = icmp eq i64 %426, 0
  %436 = load i64, ptr %3, align 8, !tbaa !93, !noalias !223
  %437 = tail call i64 @llvm.fshl.i64(i64 %430, i64 %436, i64 %418)
  %438 = select i1 %435, i64 %430, i64 %437
  br label %439

439:                                              ; preds = %434, %432
  %440 = phi i64 [ %438, %434 ], [ %433, %432 ]
  %441 = phi i64 [ %436, %434 ], [ 0, %432 ]
  %442 = shl i64 %441, %426
  br label %443

443:                                              ; preds = %439, %420
  %444 = phi i64 [ %423, %420 ], [ %440, %439 ]
  %445 = phi i64 [ %421, %420 ], [ %442, %439 ]
  store i64 %445, ptr %406, align 8, !alias.scope !203
  store i64 %444, ptr %407, align 8, !tbaa !79, !alias.scope !203
  call void @llvm.lifetime.end.p0(ptr nonnull %3), !noalias !203
  br label %_ZN13bucle_libm_rt4math28log_range_reduction_internal19log_range_reductionEdRKNS1_5LogRRERNS_6fputil11DyadicFloatILy128EEE.exit

446:                                              ; preds = %391
  %447 = icmp eq i64 %389, 0
  %448 = tail call range(i64 0, 65) i64 @llvm.ctlz.i64(i64 %389, i1 false)
  %449 = trunc nuw nsw i64 %448 to i32
  %450 = tail call range(i64 0, 65) i64 @llvm.ctlz.i64(i64 %386, i1 false)
  %451 = trunc nuw nsw i64 %450 to i32
  %452 = select i1 %447, i32 %451, i32 0
  %453 = add nuw nsw i32 %452, %449
  %454 = sub nuw nsw i32 -125, %453
  store i32 %454, ptr %392, align 4, !tbaa !86, !alias.scope !203
  %455 = zext nneg i32 %453 to i64
  call void @llvm.lifetime.start.p0(ptr nonnull %2), !noalias !203
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %2, ptr noundef nonnull align 8 dereferenceable(16) %393, i64 16, i1 false), !tbaa.struct !128
  %456 = lshr i64 %455, 6
  %457 = and i64 %455, 63
  %458 = icmp samesign ult i32 %453, 128
  tail call void @llvm.assume(i1 %458)
  %459 = xor i64 %456, 1
  %460 = getelementptr inbounds nuw i64, ptr %2, i64 %459
  %461 = load i64, ptr %460, align 8, !tbaa !93, !noalias !226
  %462 = icmp eq i64 %456, 0
  br i1 %462, label %465, label %463

463:                                              ; preds = %446
  %464 = shl i64 %461, %457
  br label %470

465:                                              ; preds = %446
  %466 = icmp eq i64 %457, 0
  %467 = load i64, ptr %2, align 8, !tbaa !93, !noalias !226
  %468 = tail call i64 @llvm.fshl.i64(i64 %461, i64 %467, i64 %455)
  %469 = select i1 %466, i64 %461, i64 %468
  br label %470

470:                                              ; preds = %465, %463
  %471 = phi i64 [ %469, %465 ], [ %464, %463 ]
  %472 = phi i64 [ %467, %465 ], [ 0, %463 ]
  %473 = shl i64 %472, %457
  store i64 %473, ptr %393, align 8, !alias.scope !203
  store i64 %471, ptr %394, align 8, !tbaa !79, !alias.scope !203
  call void @llvm.lifetime.end.p0(ptr nonnull %2), !noalias !203
  br label %_ZN13bucle_libm_rt4math28log_range_reduction_internal19log_range_reductionEdRKNS1_5LogRRERNS_6fputil11DyadicFloatILy128EEE.exit

_ZN13bucle_libm_rt4math28log_range_reduction_internal19log_range_reductionEdRKNS1_5LogRRERNS_6fputil11DyadicFloatILy128EEE.exit: ; preds = %391, %397, %443, %470
  call void @llvm.lifetime.end.p0(ptr nonnull %15) #45, !noalias !203
  call void @llvm.lifetime.end.p0(ptr nonnull %12) #45, !noalias !203
  call void @llvm.lifetime.end.p0(ptr nonnull %6)
  call void @llvm.lifetime.end.p0(ptr nonnull %7)
  call void @llvm.lifetime.end.p0(ptr nonnull %8)
  call void @llvm.lifetime.end.p0(ptr nonnull %9)
  call void @llvm.lifetime.end.p0(ptr nonnull %13)
  call void @llvm.lifetime.end.p0(ptr nonnull %14)
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %21, ptr noundef nonnull align 8 dereferenceable(24) %17, i64 24, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %22, ptr noundef nonnull align 8 dereferenceable(24) %20, i64 24, i1 false), !tbaa.struct !78
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %17, ptr dead_on_return noundef nonnull %21, ptr dead_on_return noundef nonnull %22)
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %23, ptr noundef nonnull align 8 dereferenceable(24) %20, ptr noundef nonnull align 8 dereferenceable(24) @_ZN13bucle_libm_rt4math12log_internal10BIG_COEFFSE)
  call void @llvm.lifetime.start.p0(ptr nonnull %24) #45
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %25, ptr noundef nonnull align 8 dereferenceable(24) %23, i64 24, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %26, ptr noundef nonnull align 8 dereferenceable(24) getelementptr inbounds nuw (i8, ptr @_ZN13bucle_libm_rt4math12log_internal10BIG_COEFFSE, i64 24), i64 24, i1 false), !tbaa.struct !78
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %24, ptr dead_on_return noundef nonnull %25, ptr dead_on_return noundef nonnull %26)
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %23, ptr noundef nonnull align 8 dereferenceable(24) %20, ptr noundef nonnull align 8 dereferenceable(24) %24)
  call void @llvm.lifetime.end.p0(ptr nonnull %24) #45
  call void @llvm.lifetime.start.p0(ptr nonnull %27) #45
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %28, ptr noundef nonnull align 8 dereferenceable(24) %23, i64 24, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %29, ptr noundef nonnull align 16 dereferenceable(24) getelementptr inbounds nuw (i8, ptr @_ZN13bucle_libm_rt4math12log_internal10BIG_COEFFSE, i64 48), i64 24, i1 false), !tbaa.struct !78
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %27, ptr dead_on_return noundef nonnull %28, ptr dead_on_return noundef nonnull %29)
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %23, ptr noundef nonnull align 8 dereferenceable(24) %20, ptr noundef nonnull align 8 dereferenceable(24) %27)
  call void @llvm.lifetime.end.p0(ptr nonnull %27) #45
  call void @llvm.lifetime.start.p0(ptr nonnull %30) #45
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %30, ptr noundef nonnull align 8 dereferenceable(24) %20, ptr noundef nonnull align 8 dereferenceable(24) %23)
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %23, ptr noundef nonnull align 8 dereferenceable(24) %30, i64 24, i1 false)
  call void @llvm.lifetime.end.p0(ptr nonnull %30) #45
  call void @llvm.lifetime.start.p0(ptr nonnull %31) #45
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %31, ptr dead_on_return noundef nonnull %17, ptr dead_on_return noundef nonnull %23)
  %474 = call fastcc noundef double @_ZNK13bucle_libm_rt6fputil11DyadicFloatILy128EE7fast_asIdLb0EvEET_v(ptr noundef nonnull align 8 dereferenceable(24) %31)
  call void @llvm.lifetime.end.p0(ptr nonnull %31) #45
  call void @llvm.lifetime.end.p0(ptr nonnull %20) #45
  call void @llvm.lifetime.end.p0(ptr nonnull %16) #45
  call void @llvm.lifetime.end.p0(ptr nonnull %18)
  call void @llvm.lifetime.end.p0(ptr nonnull %19)
  call void @llvm.lifetime.end.p0(ptr nonnull %21)
  call void @llvm.lifetime.end.p0(ptr nonnull %22)
  call void @llvm.lifetime.end.p0(ptr nonnull %25)
  call void @llvm.lifetime.end.p0(ptr nonnull %26)
  call void @llvm.lifetime.end.p0(ptr nonnull %28)
  call void @llvm.lifetime.end.p0(ptr nonnull %29)
  br label %475

475:                                              ; preds = %1, %37, %39, %45, %51, %_ZN13bucle_libm_rt4math28log_range_reduction_internal19log_range_reductionEdRKNS1_5LogRRERNS_6fputil11DyadicFloatILy128EEE.exit
  %476 = phi double [ 0xFFF0000000000000, %37 ], [ %0, %45 ], [ 0.000000e+00, %1 ], [ 0x7FF8000000000000, %39 ], [ %474, %_ZN13bucle_libm_rt4math28log_range_reduction_internal19log_range_reductionEdRKNS1_5LogRRERNS_6fputil11DyadicFloatILy128EEE.exit ], [ %86, %51 ]
  ret double %476
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.ctlz.i32(i32, i1 immarg) #33

; Function Attrs: mustprogress nofree noinline norecurse nounwind memory(readwrite, argmem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local noundef double @bucle_libm_hypot(double noundef %0, double noundef %1) local_unnamed_addr #39 {
  %3 = alloca %"struct.bucle_libm_rt::cpp::array", align 8
  %4 = alloca %"struct.bucle_libm_rt::cpp::array", align 8
  %5 = alloca %"struct.bucle_libm_rt::cpp::array", align 8
  %6 = alloca %"struct.bucle_libm_rt::BigInt.20", align 8
  %7 = alloca %"struct.bucle_libm_rt::BigInt.20", align 8
  %8 = alloca %"struct.bucle_libm_rt::BigInt", align 8
  %9 = alloca %"struct.bucle_libm_rt::BigInt", align 8
  %10 = alloca %"struct.bucle_libm_rt::BigInt", align 8
  %11 = alloca %"struct.bucle_libm_rt::BigInt", align 8
  %12 = tail call double @llvm.fabs.f64(double %0)
  %13 = bitcast double %12 to i64
  %14 = tail call double @llvm.fabs.f64(double %1)
  %15 = bitcast double %14 to i64
  %16 = tail call i64 @llvm.umax.i64(i64 %13, i64 %15)
  %17 = tail call i64 @llvm.umin.i64(i64 %13, i64 %15)
  %18 = and i64 %16, 9218868437227405312
  %19 = icmp eq i64 %18, 9218868437227405312
  br i1 %19, label %20, label %36

20:                                               ; preds = %2
  %21 = icmp samesign ugt i64 %13, 9218868437227405312
  %22 = and i64 %13, 9221120237041090560
  %23 = icmp ne i64 %22, 9221120237041090560
  %24 = and i1 %21, %23
  br i1 %24, label %_ZN19bucle_libm_rt_hypot5hypotEdd.exit, label %25

25:                                               ; preds = %20
  %26 = icmp samesign ugt i64 %15, 9218868437227405312
  %27 = and i64 %15, 9221120237041090560
  %28 = icmp ne i64 %27, 9221120237041090560
  %29 = and i1 %26, %28
  br i1 %29, label %_ZN19bucle_libm_rt_hypot5hypotEdd.exit, label %30

30:                                               ; preds = %25
  %31 = icmp eq i64 %13, 9218868437227405312
  %32 = icmp eq i64 %15, 9218868437227405312
  %33 = or i1 %31, %32
  %34 = select i1 %21, double %0, double %1
  %35 = select i1 %33, double 0x7FF0000000000000, double %34
  br label %_ZN19bucle_libm_rt_hypot5hypotEdd.exit

36:                                               ; preds = %2
  %37 = lshr i64 %16, 52
  %38 = trunc nuw nsw i64 %37 to i16
  %39 = lshr i64 %17, 52
  %40 = trunc nuw nsw i64 %39 to i16
  %41 = trunc nuw nsw i64 %37 to i32
  %42 = trunc nuw nsw i64 %39 to i32
  %43 = sub nsw i32 %41, %42
  %44 = icmp sgt i32 %43, 53
  %45 = fcmp oeq double %0, 0.000000e+00
  %46 = or i1 %45, %44
  %47 = fcmp oeq double %1, 0.000000e+00
  %48 = or i1 %47, %46
  br i1 %48, label %49, label %51

49:                                               ; preds = %36
  %50 = fadd double %12, %14
  br label %_ZN19bucle_libm_rt_hypot5hypotEdd.exit

51:                                               ; preds = %36
  %52 = shl nuw i64 %16, 1
  %53 = and i64 %52, 9007199254740990
  %54 = shl nuw i64 %17, 1
  %55 = and i64 %54, 9007199254740990
  %56 = icmp eq i64 %37, 0
  br i1 %56, label %63, label %57

57:                                               ; preds = %51
  %58 = or disjoint i64 %53, 9007199254740992
  %59 = icmp eq i64 %39, 0
  %60 = or disjoint i64 %55, 9007199254740992
  %61 = select i1 %59, i64 %55, i64 %60
  %62 = select i1 %59, i16 1, i16 %40
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #45
  br label %74

63:                                               ; preds = %51
  %64 = icmp eq i64 %53, 0
  %65 = tail call range(i64 0, 65) i64 @llvm.ctlz.i64(i64 %53, i1 true)
  %66 = trunc nuw nsw i64 %65 to i32
  %67 = xor i32 %66, 63
  %68 = zext nneg i32 %67 to i64
  %69 = shl nuw nsw i64 1, %68
  %70 = icmp eq i64 %39, 0
  %71 = or disjoint i64 %55, 9007199254740992
  %72 = select i1 %70, i64 %55, i64 %71
  %73 = select i1 %70, i16 1, i16 %40
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #45
  br i1 %64, label %83, label %74

74:                                               ; preds = %63, %57
  %75 = phi i16 [ %62, %57 ], [ %73, %63 ]
  %76 = phi i64 [ %61, %57 ], [ %72, %63 ]
  %77 = phi i16 [ %38, %57 ], [ 1, %63 ]
  %78 = phi i64 [ %58, %57 ], [ %53, %63 ]
  %79 = phi i64 [ 9007199254740992, %57 ], [ %69, %63 ]
  %80 = phi i32 [ 53, %57 ], [ %67, %63 ]
  store i64 %78, ptr %8, align 8, !tbaa !93
  %81 = getelementptr inbounds nuw i8, ptr %8, i64 8
  store i64 0, ptr %81, align 8, !tbaa !93
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #45
  store i64 %78, ptr %9, align 8, !tbaa !93
  %82 = getelementptr inbounds nuw i8, ptr %9, i64 8
  store i64 0, ptr %82, align 8, !tbaa !93
  br label %84

83:                                               ; preds = %63
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %8, i8 0, i64 16, i1 false)
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #45
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %9, i8 0, i64 16, i1 false)
  br label %84

84:                                               ; preds = %83, %74
  %85 = phi i32 [ %80, %74 ], [ 0, %83 ]
  %86 = phi i64 [ %79, %74 ], [ 1, %83 ]
  %87 = phi i16 [ %77, %74 ], [ 1, %83 ]
  %88 = phi i64 [ %76, %74 ], [ %72, %83 ]
  %89 = phi i16 [ %75, %74 ], [ %73, %83 ]
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #45, !noalias !229
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(32) %7, i8 0, i64 32, i1 false), !noalias !229
  br label %90

90:                                               ; preds = %140, %84
  %91 = phi i64 [ 0, %84 ], [ %145, %140 ]
  %92 = phi i64 [ 0, %84 ], [ %143, %140 ]
  %93 = phi i64 [ 0, %84 ], [ %142, %140 ]
  %94 = tail call i64 @llvm.usub.sat.i64(i64 %91, i64 1)
  %95 = icmp ne i64 %91, 0
  %96 = zext i1 %95 to i64
  %97 = icmp samesign ugt i64 %94, %96
  br i1 %97, label %140, label %98

98:                                               ; preds = %90
  %99 = getelementptr inbounds nuw i64, ptr %8, i64 %94
  %100 = load i64, ptr %99, align 8, !tbaa !93, !noalias !229
  %101 = sub nsw i64 %91, %94
  %102 = getelementptr inbounds nuw i64, ptr %9, i64 %101
  %103 = load i64, ptr %102, align 8, !tbaa !93, !noalias !229
  %104 = and i64 %100, 4294967295
  %105 = and i64 %103, 4294967295
  %106 = lshr i64 %100, 32
  %107 = lshr i64 %103, 32
  %108 = mul nuw i64 %105, %104
  %109 = mul nuw i64 %105, %106
  %110 = mul nuw i64 %107, %104
  %111 = mul nuw i64 %107, %106
  %112 = shl i64 %109, 32
  %113 = tail call { i64, i1 } @llvm.uadd.with.overflow.i64(i64 %108, i64 %112)
  %114 = extractvalue { i64, i1 } %113, 1
  %115 = extractvalue { i64, i1 } %113, 0
  %116 = zext i1 %114 to i64
  %117 = lshr i64 %109, 32
  %118 = add nuw i64 %117, %111
  %119 = shl i64 %110, 32
  %120 = tail call { i64, i1 } @llvm.uadd.with.overflow.i64(i64 %115, i64 %119)
  %121 = extractvalue { i64, i1 } %120, 1
  %122 = extractvalue { i64, i1 } %120, 0
  %123 = zext i1 %121 to i64
  %124 = lshr i64 %110, 32
  %125 = add nuw i64 %118, %124
  %126 = add nuw i64 %125, %116
  %127 = add nuw i64 %126, %123
  %128 = tail call { i64, i1 } @llvm.uadd.with.overflow.i64(i64 %93, i64 %122)
  %129 = extractvalue { i64, i1 } %128, 1
  %130 = extractvalue { i64, i1 } %128, 0
  %131 = zext i1 %129 to i64
  %132 = tail call { i64, i1 } @llvm.uadd.with.overflow.i64(i64 %92, i64 %127)
  %133 = extractvalue { i64, i1 } %132, 1
  %134 = extractvalue { i64, i1 } %132, 0
  %135 = tail call { i64, i1 } @llvm.uadd.with.overflow.i64(i64 %134, i64 %131)
  %136 = extractvalue { i64, i1 } %135, 1
  %137 = extractvalue { i64, i1 } %135, 0
  %138 = or i1 %133, %136
  %139 = zext i1 %138 to i64
  br label %140

140:                                              ; preds = %98, %90
  %141 = phi i64 [ %93, %90 ], [ %130, %98 ]
  %142 = phi i64 [ %92, %90 ], [ %137, %98 ]
  %143 = phi i64 [ 0, %90 ], [ %139, %98 ]
  %144 = getelementptr inbounds nuw i64, ptr %7, i64 %91
  store i64 %141, ptr %144, align 8, !tbaa !93, !noalias !229
  %145 = add nuw nsw i64 %91, 1
  %146 = icmp eq i64 %145, 4
  br i1 %146, label %147, label %90, !llvm.loop !234

147:                                              ; preds = %140
  %148 = load i64, ptr %7, align 8, !noalias !235
  %149 = getelementptr inbounds nuw i8, ptr %7, i64 8
  %150 = load i64, ptr %149, align 8, !noalias !235
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #45, !noalias !229
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #45
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #45
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #45
  %151 = icmp eq i64 %88, 0
  br i1 %151, label %155, label %152

152:                                              ; preds = %147
  store i64 %88, ptr %10, align 8, !tbaa !93
  %153 = getelementptr inbounds nuw i8, ptr %10, i64 8
  store i64 0, ptr %153, align 8, !tbaa !93
  call void @llvm.lifetime.start.p0(ptr nonnull %11) #45
  store i64 %88, ptr %11, align 8, !tbaa !93
  %154 = getelementptr inbounds nuw i8, ptr %11, i64 8
  store i64 0, ptr %154, align 8, !tbaa !93
  br label %156

155:                                              ; preds = %147
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %10, i8 0, i64 16, i1 false)
  call void @llvm.lifetime.start.p0(ptr nonnull %11) #45
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %11, i8 0, i64 16, i1 false)
  br label %156

156:                                              ; preds = %155, %152
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #45, !noalias !236
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(32) %6, i8 0, i64 32, i1 false), !noalias !236
  br label %157

157:                                              ; preds = %207, %156
  %158 = phi i64 [ 0, %156 ], [ %212, %207 ]
  %159 = phi i64 [ 0, %156 ], [ %210, %207 ]
  %160 = phi i64 [ 0, %156 ], [ %209, %207 ]
  %161 = tail call i64 @llvm.usub.sat.i64(i64 %158, i64 1)
  %162 = icmp ne i64 %158, 0
  %163 = zext i1 %162 to i64
  %164 = icmp samesign ugt i64 %161, %163
  br i1 %164, label %207, label %165

165:                                              ; preds = %157
  %166 = getelementptr inbounds nuw i64, ptr %10, i64 %161
  %167 = load i64, ptr %166, align 8, !tbaa !93, !noalias !236
  %168 = sub nsw i64 %158, %161
  %169 = getelementptr inbounds nuw i64, ptr %11, i64 %168
  %170 = load i64, ptr %169, align 8, !tbaa !93, !noalias !236
  %171 = and i64 %167, 4294967295
  %172 = and i64 %170, 4294967295
  %173 = lshr i64 %167, 32
  %174 = lshr i64 %170, 32
  %175 = mul nuw i64 %172, %171
  %176 = mul nuw i64 %172, %173
  %177 = mul nuw i64 %174, %171
  %178 = mul nuw i64 %174, %173
  %179 = shl i64 %176, 32
  %180 = tail call { i64, i1 } @llvm.uadd.with.overflow.i64(i64 %175, i64 %179)
  %181 = extractvalue { i64, i1 } %180, 1
  %182 = extractvalue { i64, i1 } %180, 0
  %183 = zext i1 %181 to i64
  %184 = lshr i64 %176, 32
  %185 = add nuw i64 %184, %178
  %186 = shl i64 %177, 32
  %187 = tail call { i64, i1 } @llvm.uadd.with.overflow.i64(i64 %182, i64 %186)
  %188 = extractvalue { i64, i1 } %187, 1
  %189 = extractvalue { i64, i1 } %187, 0
  %190 = zext i1 %188 to i64
  %191 = lshr i64 %177, 32
  %192 = add nuw i64 %185, %191
  %193 = add nuw i64 %192, %183
  %194 = add nuw i64 %193, %190
  %195 = tail call { i64, i1 } @llvm.uadd.with.overflow.i64(i64 %160, i64 %189)
  %196 = extractvalue { i64, i1 } %195, 1
  %197 = extractvalue { i64, i1 } %195, 0
  %198 = zext i1 %196 to i64
  %199 = tail call { i64, i1 } @llvm.uadd.with.overflow.i64(i64 %159, i64 %194)
  %200 = extractvalue { i64, i1 } %199, 1
  %201 = extractvalue { i64, i1 } %199, 0
  %202 = tail call { i64, i1 } @llvm.uadd.with.overflow.i64(i64 %201, i64 %198)
  %203 = extractvalue { i64, i1 } %202, 1
  %204 = extractvalue { i64, i1 } %202, 0
  %205 = or i1 %200, %203
  %206 = zext i1 %205 to i64
  br label %207

207:                                              ; preds = %165, %157
  %208 = phi i64 [ %160, %157 ], [ %197, %165 ]
  %209 = phi i64 [ %159, %157 ], [ %204, %165 ]
  %210 = phi i64 [ 0, %157 ], [ %206, %165 ]
  %211 = getelementptr inbounds nuw i64, ptr %6, i64 %158
  store i64 %208, ptr %211, align 8, !tbaa !93, !noalias !236
  %212 = add nuw nsw i64 %158, 1
  %213 = icmp eq i64 %212, 4
  br i1 %213, label %214, label %157, !llvm.loop !241

214:                                              ; preds = %207
  %215 = load i64, ptr %6, align 8, !noalias !242
  %216 = getelementptr inbounds nuw i8, ptr %6, i64 8
  %217 = load i64, ptr %216, align 8, !noalias !242
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #45, !noalias !236
  call void @llvm.lifetime.end.p0(ptr nonnull %11) #45
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #45
  %218 = sub nsw i16 %87, %89
  %219 = shl nsw i16 %218, 1
  %220 = zext i16 %219 to i64
  call void @llvm.lifetime.start.p0(ptr nonnull %5)
  store i64 1, ptr %5, align 8, !noalias !243
  %221 = getelementptr inbounds nuw i8, ptr %5, i64 8
  store i64 0, ptr %221, align 8, !tbaa !79, !noalias !243
  %222 = icmp eq i16 %87, %89
  br i1 %222, label %242, label %223

223:                                              ; preds = %214
  %224 = lshr i64 %220, 6
  %225 = and i64 %220, 62
  %226 = icmp ult i16 %219, 128
  tail call void @llvm.assume(i1 %226)
  %227 = xor i64 %224, 1
  %228 = getelementptr inbounds nuw i64, ptr %5, i64 %227
  %229 = load i64, ptr %228, align 8, !tbaa !93, !noalias !246
  %230 = icmp eq i64 %224, 0
  br i1 %230, label %233, label %231

231:                                              ; preds = %223
  %232 = shl i64 %229, %225
  br label %237

233:                                              ; preds = %223
  %234 = icmp eq i64 %225, 0
  %235 = tail call i64 @llvm.fshl.i64(i64 %229, i64 1, i64 %220)
  %236 = select i1 %234, i64 %229, i64 %235
  br label %237

237:                                              ; preds = %233, %231
  %238 = phi i64 [ %236, %233 ], [ %232, %231 ]
  %239 = phi i64 [ 1, %233 ], [ 0, %231 ]
  %240 = shl nuw nsw i64 %239, %225
  %241 = tail call { i64, i1 } @llvm.usub.with.overflow.i64(i64 %240, i64 1)
  br label %242

242:                                              ; preds = %237, %214
  %243 = phi i64 [ %238, %237 ], [ 0, %214 ]
  %244 = phi { i64, i1 } [ %241, %237 ], [ zeroinitializer, %214 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %5)
  %245 = extractvalue { i64, i1 } %244, 1
  %246 = extractvalue { i64, i1 } %244, 0
  %247 = sext i1 %245 to i64
  %248 = add i64 %243, %247
  %249 = and i64 %246, %215
  %250 = and i64 %248, %217
  %251 = icmp ne i64 %249, 0
  %252 = icmp ne i64 %250, 0
  %253 = select i1 %251, i1 true, i1 %252
  call void @llvm.lifetime.start.p0(ptr nonnull %4)
  store i64 %215, ptr %4, align 8
  %254 = getelementptr inbounds nuw i8, ptr %4, i64 8
  store i64 %217, ptr %254, align 8, !tbaa !79
  br i1 %222, label %267, label %255

255:                                              ; preds = %242
  %256 = lshr i64 %220, 6
  %257 = and i64 %220, 62
  %258 = icmp eq i64 %257, 0
  %259 = getelementptr inbounds nuw i64, ptr %4, i64 %256
  %260 = load i64, ptr %259, align 8, !tbaa !93, !noalias !249
  %261 = icmp eq i64 %256, 0
  %262 = select i1 %261, i64 %217, i64 0
  %263 = tail call i64 @llvm.fshr.i64(i64 %262, i64 %260, i64 %220)
  %264 = select i1 %258, i64 %260, i64 %263
  %265 = tail call i64 @llvm.fshr.i64(i64 0, i64 %262, i64 %220)
  %266 = select i1 %258, i64 %262, i64 %265
  br label %267

267:                                              ; preds = %255, %242
  %268 = phi i64 [ %266, %255 ], [ %217, %242 ]
  %269 = phi i64 [ %264, %255 ], [ %215, %242 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %4)
  %270 = tail call { i64, i1 } @llvm.uadd.with.overflow.i64(i64 %148, i64 %269)
  %271 = extractvalue { i64, i1 } %270, 1
  %272 = extractvalue { i64, i1 } %270, 0
  %273 = zext i1 %271 to i64
  %274 = add i64 %268, %150
  %275 = add i64 %274, %273
  %276 = shl nuw nsw i32 %85, 1
  %277 = add nuw nsw i32 %276, 2
  %278 = zext nneg i32 %277 to i64
  call void @llvm.lifetime.start.p0(ptr nonnull %3)
  store i64 1, ptr %3, align 8, !noalias !252
  %279 = getelementptr inbounds nuw i8, ptr %3, i64 8
  store i64 0, ptr %279, align 8, !tbaa !79, !noalias !252
  %280 = lshr i64 %278, 6
  %281 = and i64 %278, 62
  %282 = xor i64 %280, 1
  %283 = getelementptr inbounds nuw i64, ptr %3, i64 %282
  %284 = load i64, ptr %283, align 8, !tbaa !93, !noalias !255
  %285 = icmp eq i64 %280, 0
  br i1 %285, label %288, label %286

286:                                              ; preds = %267
  %287 = shl i64 %284, %281
  br label %293

288:                                              ; preds = %267
  %289 = and i32 %277, 62
  %290 = icmp eq i32 %289, 0
  %291 = tail call i64 @llvm.fshl.i64(i64 %284, i64 1, i64 %278)
  %292 = select i1 %290, i64 %284, i64 %291
  br label %293

293:                                              ; preds = %288, %286
  %294 = phi i64 [ %292, %288 ], [ %287, %286 ]
  %295 = phi i64 [ 1, %288 ], [ 0, %286 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %3)
  %296 = icmp eq i64 %275, %294
  br i1 %296, label %297, label %300, !llvm.loop !258

297:                                              ; preds = %293
  %298 = shl nuw nsw i64 %295, %281
  %299 = icmp eq i64 %272, %298
  br i1 %299, label %304, label %300, !llvm.loop !258

300:                                              ; preds = %297, %293
  %301 = phi i64 [ %275, %293 ], [ %272, %297 ]
  %302 = phi i64 [ %294, %293 ], [ %298, %297 ]
  %303 = icmp ult i64 %301, %302
  br i1 %303, label %326, label %304

304:                                              ; preds = %300, %297
  %305 = icmp eq i64 %86, 9007199254740992
  br i1 %305, label %306, label %323

306:                                              ; preds = %304
  %307 = and i64 %272, 3
  %308 = icmp ne i64 %307, 0
  %309 = select i1 %253, i1 true, i1 %308
  %310 = tail call i64 @llvm.fshl.i64(i64 %275, i64 %272, i64 62)
  %311 = lshr i64 %275, 2
  %312 = add nuw nsw i64 %37, 1
  %313 = icmp samesign ugt i64 %16, 9214364837600034815
  br i1 %313, label %314, label %326

314:                                              ; preds = %306
  %315 = load volatile float, ptr @_ZZN19bucle_libm_rt_hypot6fputil7generic15quick_get_roundEvE1x, align 4, !tbaa !165
  %316 = fadd float %315, 0x3FF0000020000000
  %317 = fsub float -1.000000e+00, %315
  %318 = fadd float %316, %317
  %319 = fcmp oeq float %318, 0.000000e+00
  %320 = fcmp oeq float %318, 0x3E80000000000000
  %321 = or i1 %319, %320
  %322 = select i1 %321, double 0x7FEFFFFFFFFFFFFF, double 0x7FF0000000000000
  br label %_ZN19bucle_libm_rt_hypot5hypotEdd.exit

323:                                              ; preds = %304
  %324 = shl nuw nsw i64 %86, 1
  %325 = add nuw nsw i32 %85, 1
  br label %333

326:                                              ; preds = %306, %300
  %327 = phi i64 [ %310, %306 ], [ %272, %300 ]
  %328 = phi i64 [ %311, %306 ], [ %275, %300 ]
  %329 = phi i64 [ 9007199254740992, %306 ], [ %86, %300 ]
  %330 = phi i1 [ %309, %306 ], [ %253, %300 ]
  %331 = phi i64 [ %312, %306 ], [ %37, %300 ]
  %332 = icmp eq i32 %85, 0
  br i1 %332, label %342, label %333

333:                                              ; preds = %326, %323
  %334 = phi i64 [ %327, %326 ], [ %272, %323 ]
  %335 = phi i64 [ %331, %326 ], [ %37, %323 ]
  %336 = phi i1 [ %330, %326 ], [ %253, %323 ]
  %337 = phi i64 [ %329, %326 ], [ %324, %323 ]
  %338 = phi i32 [ %85, %326 ], [ %325, %323 ]
  %339 = phi i64 [ %328, %326 ], [ %275, %323 ]
  %340 = zext nneg i32 %338 to i64
  %341 = tail call i64 @llvm.fshr.i64(i64 %339, i64 %334, i64 %340)
  br label %342

342:                                              ; preds = %333, %326
  %343 = phi i64 [ %335, %333 ], [ %331, %326 ]
  %344 = phi i1 [ %336, %333 ], [ %330, %326 ]
  %345 = phi i64 [ %337, %333 ], [ %329, %326 ]
  %346 = phi i64 [ %334, %333 ], [ %327, %326 ]
  %347 = phi i64 [ %341, %333 ], [ %327, %326 ]
  %348 = sub i64 %347, %345
  %349 = add nuw i64 %345, 9223372036854775807
  %350 = and i64 %349, %346
  %351 = lshr i64 %345, 1
  %352 = icmp eq i64 %351, 0
  br i1 %352, label %.loopexit.i.i, label %.preheader.i.i

.loopexit.i.i:                                    ; preds = %.preheader.i.i, %342
  %353 = phi i64 [ %345, %342 ], [ %383, %.preheader.i.i ]
  %354 = phi i64 [ %348, %342 ], [ %385, %.preheader.i.i ]
  %355 = and i64 %353, 1
  %356 = icmp eq i64 %355, 0
  %357 = and i64 %353, 2
  %358 = icmp ugt i64 %353, 9007199254740991
  %359 = add i64 %353, -9007199254740992
  %360 = tail call i64 @llvm.umax.i64(i64 %343, i64 1)
  %361 = select i1 %358, i64 %359, i64 %353
  %362 = select i1 %358, i64 %360, i64 %343
  %363 = lshr i64 %361, 1
  %364 = load volatile float, ptr @_ZZN19bucle_libm_rt_hypot6fputil7generic15quick_get_roundEvE1x, align 4, !tbaa !165
  %365 = fadd float %364, 0x3FF0000020000000
  %366 = fsub float -1.000000e+00, %364
  %367 = fadd float %365, %366
  %368 = fcmp oeq float %367, 0.000000e+00
  %369 = fcmp oeq float %367, 0x3E80000000000000
  %370 = or i1 %368, %369
  br i1 %370, label %404, label %388

.preheader.i.i:                                   ; preds = %342, %.preheader.i.i
  %371 = phi i64 [ %386, %.preheader.i.i ], [ %351, %342 ]
  %372 = phi i64 [ %385, %.preheader.i.i ], [ %348, %342 ]
  %373 = phi i64 [ %383, %.preheader.i.i ], [ %345, %342 ]
  %374 = shl i64 %372, 1
  %375 = and i64 %350, %371
  %376 = icmp ne i64 %375, 0
  %377 = zext i1 %376 to i64
  %378 = or disjoint i64 %374, %377
  %379 = shl i64 %373, 1
  %380 = add i64 %379, %371
  %381 = icmp ult i64 %378, %380
  %382 = select i1 %381, i64 0, i64 %371
  %383 = add i64 %382, %373
  %384 = select i1 %381, i64 0, i64 %380
  %385 = sub nuw i64 %378, %384
  %386 = lshr i64 %371, 1
  %387 = icmp eq i64 %386, 0
  br i1 %387, label %.loopexit.i.i, label %.preheader.i.i, !llvm.loop !259

388:                                              ; preds = %.loopexit.i.i
  %389 = fadd float %364, 2.000000e+00
  %390 = fcmp oeq float %389, 2.000000e+00
  br i1 %390, label %391, label %398

391:                                              ; preds = %388
  br i1 %356, label %404, label %392

392:                                              ; preds = %391
  %393 = or i64 %354, %357
  %394 = icmp ne i64 %393, 0
  %395 = select i1 %394, i1 true, i1 %344
  %396 = zext i1 %395 to i64
  %397 = add nuw nsw i64 %363, %396
  br label %404

398:                                              ; preds = %388
  %399 = or i64 %354, %355
  %400 = icmp ne i64 %399, 0
  %401 = select i1 %400, i1 true, i1 %344
  %402 = zext i1 %401 to i64
  %403 = add nuw nsw i64 %363, %402
  br label %404

404:                                              ; preds = %398, %392, %391, %.loopexit.i.i
  %405 = phi double [ 0x7FF0000000000000, %392 ], [ 0x7FF0000000000000, %391 ], [ 0x7FEFFFFFFFFFFFFF, %.loopexit.i.i ], [ 0x7FF0000000000000, %398 ]
  %406 = phi i64 [ %397, %392 ], [ %363, %391 ], [ %363, %.loopexit.i.i ], [ %403, %398 ]
  %407 = icmp samesign ugt i64 %406, 4503599627370495
  br i1 %407, label %408, label %412

408:                                              ; preds = %404
  %409 = add nsw i64 %406, -4503599627370496
  %410 = add nuw nsw i64 %362, 1
  %411 = icmp ugt i64 %362, 2045
  br i1 %411, label %_ZN19bucle_libm_rt_hypot5hypotEdd.exit, label %412

412:                                              ; preds = %408, %404
  %413 = phi i64 [ %409, %408 ], [ %406, %404 ]
  %414 = phi i64 [ %410, %408 ], [ %362, %404 ]
  %415 = shl i64 %414, 52
  %416 = or i64 %415, %413
  %417 = bitcast i64 %416 to double
  br label %_ZN19bucle_libm_rt_hypot5hypotEdd.exit

_ZN19bucle_libm_rt_hypot5hypotEdd.exit:           ; preds = %20, %25, %30, %49, %314, %408, %412
  %418 = phi double [ %417, %412 ], [ 0x7FF8000000000000, %20 ], [ %35, %30 ], [ %50, %49 ], [ 0x7FF8000000000000, %25 ], [ %322, %314 ], [ %405, %408 ]
  ret double %418
}

; Function Attrs: mustprogress nofree noinline norecurse nounwind memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local double @bucle_libm_sinh(double noundef %0) local_unnamed_addr #35 {
  %2 = tail call double @llvm.fabs.f64(double %0)
  %3 = fcmp olt double %2, 0x3E50000000000000
  br i1 %3, label %20, label %4

4:                                                ; preds = %1
  %5 = fcmp olt double %2, 7.090000e+02
  br i1 %5, label %6, label %12

6:                                                ; preds = %4
  %7 = tail call fastcc noundef double @_ZN13bucle_libm_rt4mathL5expm1Ed(double noundef %2)
  %8 = fadd double %7, 1.000000e+00
  %9 = fdiv double %7, %8
  %10 = fadd double %7, %9
  %11 = fmul double %10, 5.000000e-01
  br label %17

12:                                               ; preds = %4
  %13 = fmul double %2, 5.000000e-01
  %14 = tail call fastcc noundef double @_ZN13bucle_libm_rt4mathL3expEd(double noundef %13)
  %15 = fmul double %14, 5.000000e-01
  %16 = fmul double %14, %15
  br label %17

17:                                               ; preds = %12, %6
  %18 = phi double [ %11, %6 ], [ %16, %12 ]
  %19 = tail call double @llvm.copysign.f64(double %18, double %0)
  br label %20

20:                                               ; preds = %1, %17
  %21 = phi double [ %19, %17 ], [ %0, %1 ]
  ret double %21
}

; Function Attrs: mustprogress nofree noinline norecurse nounwind memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local noundef double @bucle_libm_cosh(double noundef %0) local_unnamed_addr #35 {
  %2 = tail call double @llvm.fabs.f64(double %0)
  %3 = fcmp olt double %2, 1.000000e+00
  br i1 %3, label %4, label %11

4:                                                ; preds = %1
  %5 = tail call fastcc noundef double @_ZN13bucle_libm_rt4mathL5expm1Ed(double noundef %2)
  %6 = fmul double %5, %5
  %7 = fadd double %5, 1.000000e+00
  %8 = fmul double %7, 2.000000e+00
  %9 = fdiv double %6, %8
  %10 = fadd double %9, 1.000000e+00
  br label %23

11:                                               ; preds = %1
  %12 = fcmp olt double %2, 7.090000e+02
  br i1 %12, label %13, label %18

13:                                               ; preds = %11
  %14 = tail call fastcc noundef double @_ZN13bucle_libm_rt4mathL3expEd(double noundef %2)
  %15 = fmul double %14, 5.000000e-01
  %16 = fdiv double 5.000000e-01, %14
  %17 = fadd double %15, %16
  br label %23

18:                                               ; preds = %11
  %19 = fmul double %2, 5.000000e-01
  %20 = tail call fastcc noundef double @_ZN13bucle_libm_rt4mathL3expEd(double noundef %19)
  %21 = fmul double %20, 5.000000e-01
  %22 = fmul double %20, %21
  br label %23

23:                                               ; preds = %18, %13, %4
  %24 = phi double [ %10, %4 ], [ %17, %13 ], [ %22, %18 ]
  ret double %24
}

; Function Attrs: nofree nounwind uwtable
define dso_local range(i64 0, -1) i64 @bucle_array_index(i64 noundef %0, i64 noundef %1, i64 noundef %2) local_unnamed_addr #7 {
  %4 = sub i64 %0, %1
  %5 = icmp ult i64 %4, %2
  br i1 %5, label %7, label %6

6:                                                ; preds = %3
  tail call fastcc void @array_index_error(i64 noundef %0, i64 noundef %1, i64 noundef %2)
  unreachable

7:                                                ; preds = %3
  ret i64 %4
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define internal fastcc void @array_index_error(i64 noundef %0, i64 noundef %1, i64 noundef %2) unnamed_addr #22 {
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.168, ptr noundef nonnull @.str.5.154) #45
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.169, i64 noundef %0) #45
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.168, ptr noundef nonnull @.str.6.155) #45
  %7 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.169, i64 noundef %1) #45
  %8 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.168, ptr noundef nonnull @.str.7.156) #45
  %9 = add i64 %2, %1
  %10 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.169, i64 noundef %9) #45
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.183)
  tail call void @exit(i32 noundef 1) #47
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_out_of_memory(ptr noundef %0) local_unnamed_addr #22 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.168, ptr noundef nonnull @.str.163) #45
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.168, ptr noundef %0) #45
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.184)
  tail call void @exit(i32 noundef 1) #47
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_extent_error(ptr noundef %0, i64 noundef %1) local_unnamed_addr #22 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.168, ptr noundef nonnull @.str.2.165) #45
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.168, ptr noundef %0) #45
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.5.168, ptr noundef nonnull @.str.3.166) #45
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.169, i64 noundef %1) #45
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.185)
  tail call void @exit(i32 noundef 1) #47
  unreachable
}

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local noalias ptr @bucle_pool_malloc(i64 noundef %0) local_unnamed_addr #40 {
  %2 = icmp ult i64 %0, 257
  br i1 %2, label %3, label %88

3:                                                ; preds = %1
  %4 = add nuw nsw i64 %0, 15
  %5 = lshr i64 %4, 4
  %6 = tail call range(i64 0, 17) i64 @llvm.umax.i64(i64 %5, i64 1)
  %7 = shl nuw nsw i64 %6, 4
  %8 = add nuw nsw i64 %7, 16
  %9 = getelementptr inbounds nuw ptr, ptr @pool_current_page, i64 %6
  %10 = load ptr, ptr %9, align 8, !tbaa !260
  %11 = icmp eq ptr %10, null
  br i1 %11, label %25, label %12

12:                                               ; preds = %3
  %13 = getelementptr inbounds nuw i8, ptr %10, i64 16
  %14 = load ptr, ptr %13, align 8, !tbaa !262
  %15 = icmp eq ptr %14, null
  br i1 %15, label %16, label %71

16:                                               ; preds = %12
  %17 = getelementptr inbounds nuw i8, ptr %10, i64 32
  %18 = load ptr, ptr %17, align 8, !tbaa !265
  %19 = getelementptr inbounds nuw i8, ptr %10, i64 24
  %20 = load ptr, ptr %19, align 8, !tbaa !266
  %21 = ptrtoint ptr %18 to i64
  %22 = ptrtoint ptr %20 to i64
  %23 = sub i64 %21, %22
  %24 = icmp ult i64 %23, %8
  br i1 %24, label %25, label %76

25:                                               ; preds = %16, %3
  %26 = getelementptr inbounds nuw ptr, ptr @pool_partial_pages, i64 %6
  %27 = load ptr, ptr %26, align 8, !tbaa !260
  %28 = icmp eq ptr %27, null
  br i1 %28, label %44, label %29

29:                                               ; preds = %25
  %30 = getelementptr inbounds nuw i8, ptr %27, i64 8
  %31 = load ptr, ptr %30, align 8, !tbaa !267
  %32 = icmp eq ptr %31, null
  %33 = load ptr, ptr %27, align 8, !tbaa !268
  br i1 %32, label %35, label %34

34:                                               ; preds = %29
  store ptr %33, ptr %31, align 8, !tbaa !268
  br label %40

35:                                               ; preds = %29
  %36 = getelementptr inbounds nuw i8, ptr %27, i64 44
  %37 = load i32, ptr %36, align 4, !tbaa !269
  %38 = zext i32 %37 to i64
  %39 = getelementptr inbounds nuw ptr, ptr @pool_partial_pages, i64 %38
  store ptr %33, ptr %39, align 8, !tbaa !260
  br label %40

40:                                               ; preds = %35, %34
  %41 = icmp eq ptr %33, null
  br i1 %41, label %66, label %42

42:                                               ; preds = %40
  %43 = getelementptr inbounds nuw i8, ptr %33, i64 8
  store ptr %31, ptr %43, align 8, !tbaa !267
  br label %66

44:                                               ; preds = %25
  %45 = load ptr, ptr @pool_empty_pages, align 8, !tbaa !260
  %46 = icmp eq ptr %45, null
  br i1 %46, label %51, label %47

47:                                               ; preds = %44
  %48 = load ptr, ptr %45, align 8, !tbaa !268
  store ptr %48, ptr @pool_empty_pages, align 8, !tbaa !260
  %49 = load i32, ptr @pool_empty_count, align 4, !tbaa !31
  %50 = add i32 %49, -1
  store i32 %50, ptr @pool_empty_count, align 4, !tbaa !31
  br label %57

51:                                               ; preds = %44
  %52 = tail call dereferenceable_or_null(65536) ptr @malloc(i64 noundef 65536) #50
  %53 = icmp eq ptr %52, null
  br i1 %53, label %96, label %54

54:                                               ; preds = %51
  %55 = getelementptr inbounds nuw i8, ptr %52, i64 65536
  %56 = getelementptr inbounds nuw i8, ptr %52, i64 32
  store ptr %55, ptr %56, align 8, !tbaa !265
  br label %57

57:                                               ; preds = %47, %54
  %58 = phi ptr [ %45, %47 ], [ %52, %54 ]
  %59 = getelementptr inbounds nuw i8, ptr %58, i64 48
  store i32 0, ptr %59, align 8, !tbaa !270
  %60 = trunc nuw nsw i64 %6 to i32
  %61 = getelementptr inbounds nuw i8, ptr %58, i64 44
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %58, i8 0, i64 16, i1 false)
  store i32 %60, ptr %61, align 4, !tbaa !269
  %62 = getelementptr inbounds nuw i8, ptr %58, i64 16
  store ptr null, ptr %62, align 8, !tbaa !262
  %63 = getelementptr inbounds nuw i8, ptr %58, i64 64
  %64 = getelementptr inbounds nuw i8, ptr %58, i64 24
  store ptr %63, ptr %64, align 8, !tbaa !266
  %65 = getelementptr inbounds nuw i8, ptr %58, i64 40
  store i32 0, ptr %65, align 8, !tbaa !271
  store ptr %58, ptr %9, align 8, !tbaa !260
  br label %76

66:                                               ; preds = %42, %40
  %67 = getelementptr inbounds nuw i8, ptr %27, i64 48
  store i32 0, ptr %67, align 8, !tbaa !270
  %68 = getelementptr inbounds nuw i8, ptr %27, i64 16
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %27, i8 0, i64 16, i1 false)
  %69 = load ptr, ptr %68, align 8, !tbaa !262
  store ptr %27, ptr %9, align 8, !tbaa !260
  %70 = icmp eq ptr %69, null
  br i1 %70, label %._crit_edge, label %71

._crit_edge:                                      ; preds = %66
  %.phi.trans.insert = getelementptr inbounds nuw i8, ptr %27, i64 24
  %.pre = load ptr, ptr %.phi.trans.insert, align 8, !tbaa !266
  br label %76

71:                                               ; preds = %12, %66
  %72 = phi ptr [ %27, %66 ], [ %10, %12 ]
  %73 = phi ptr [ %69, %66 ], [ %14, %12 ]
  %74 = getelementptr inbounds nuw i8, ptr %72, i64 16
  %75 = load ptr, ptr %73, align 8, !tbaa !272
  store ptr %75, ptr %74, align 8, !tbaa !262
  br label %81

76:                                               ; preds = %._crit_edge, %16, %57
  %77 = phi ptr [ %63, %57 ], [ %.pre, %._crit_edge ], [ %20, %16 ]
  %78 = phi ptr [ %58, %57 ], [ %27, %._crit_edge ], [ %10, %16 ]
  %79 = getelementptr inbounds nuw i8, ptr %78, i64 24
  %80 = getelementptr inbounds nuw i8, ptr %77, i64 %8
  store ptr %80, ptr %79, align 8, !tbaa !266
  br label %81

81:                                               ; preds = %76, %71
  %82 = phi ptr [ %72, %71 ], [ %78, %76 ]
  %83 = phi ptr [ %73, %71 ], [ %77, %76 ]
  %84 = getelementptr inbounds nuw i8, ptr %82, i64 40
  %85 = load i32, ptr %84, align 8, !tbaa !271
  %86 = add i32 %85, 1
  store i32 %86, ptr %84, align 8, !tbaa !271
  store ptr %82, ptr %83, align 8, !tbaa !274
  %87 = getelementptr inbounds nuw i8, ptr %83, i64 16
  br label %96

88:                                               ; preds = %1
  %89 = icmp ugt i64 %0, -17
  br i1 %89, label %96, label %90

90:                                               ; preds = %88
  %91 = add nuw i64 %0, 16
  %92 = tail call ptr @malloc(i64 noundef range(i64 273, 0) %91) #50
  %93 = icmp eq ptr %92, null
  br i1 %93, label %96, label %94

94:                                               ; preds = %90
  store ptr null, ptr %92, align 8, !tbaa !274
  %95 = getelementptr inbounds nuw i8, ptr %92, i64 16
  br label %96

96:                                               ; preds = %51, %94, %90, %88, %81
  %97 = phi ptr [ null, %88 ], [ null, %90 ], [ %87, %81 ], [ %95, %94 ], [ null, %51 ]
  ret ptr %97
}

; Function Attrs: mustprogress nounwind willreturn allockind("free") memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local void @bucle_pool_free(ptr allocptr noundef %0) local_unnamed_addr #41 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %59, label %3

3:                                                ; preds = %1
  %4 = getelementptr inbounds i8, ptr %0, i64 -16
  %5 = load ptr, ptr %4, align 8, !tbaa !274
  %6 = icmp eq ptr %5, null
  br i1 %6, label %7, label %8

7:                                                ; preds = %3
  tail call void @free(ptr noundef nonnull %4)
  br label %59

8:                                                ; preds = %3
  %9 = getelementptr inbounds nuw i8, ptr %5, i64 16
  %10 = load ptr, ptr %9, align 8, !tbaa !262
  store ptr %10, ptr %4, align 8, !tbaa !272
  store ptr %4, ptr %9, align 8, !tbaa !262
  %11 = getelementptr inbounds nuw i8, ptr %5, i64 40
  %12 = load i32, ptr %11, align 8, !tbaa !271
  %13 = add i32 %12, -1
  store i32 %13, ptr %11, align 8, !tbaa !271
  %14 = getelementptr inbounds nuw i8, ptr %5, i64 44
  %15 = load i32, ptr %14, align 4, !tbaa !269
  %16 = zext i32 %15 to i64
  %17 = getelementptr inbounds nuw ptr, ptr @pool_current_page, i64 %16
  %18 = load ptr, ptr %17, align 8, !tbaa !260
  %19 = icmp eq ptr %5, %18
  %20 = icmp eq i32 %13, 0
  br i1 %19, label %21, label %25

21:                                               ; preds = %8
  br i1 %20, label %22, label %59

22:                                               ; preds = %21
  store ptr null, ptr %9, align 8, !tbaa !262
  %23 = getelementptr inbounds nuw i8, ptr %5, i64 64
  %24 = getelementptr inbounds nuw i8, ptr %5, i64 24
  store ptr %23, ptr %24, align 8, !tbaa !266
  store i32 0, ptr %11, align 8, !tbaa !271
  br label %59

25:                                               ; preds = %8
  %26 = getelementptr inbounds nuw i8, ptr %5, i64 48
  %27 = load i32, ptr %26, align 8, !tbaa !270
  %28 = icmp eq i32 %27, 0
  br i1 %20, label %29, label %50

29:                                               ; preds = %25
  br i1 %28, label %43, label %30

30:                                               ; preds = %29
  %31 = getelementptr inbounds nuw i8, ptr %5, i64 8
  %32 = load ptr, ptr %31, align 8, !tbaa !267
  %33 = icmp eq ptr %32, null
  %34 = load ptr, ptr %5, align 8, !tbaa !268
  br i1 %33, label %36, label %35

35:                                               ; preds = %30
  store ptr %34, ptr %32, align 8, !tbaa !268
  br label %38

36:                                               ; preds = %30
  %37 = getelementptr inbounds nuw ptr, ptr @pool_partial_pages, i64 %16
  store ptr %34, ptr %37, align 8, !tbaa !260
  br label %38

38:                                               ; preds = %36, %35
  %39 = icmp eq ptr %34, null
  br i1 %39, label %42, label %40

40:                                               ; preds = %38
  %41 = getelementptr inbounds nuw i8, ptr %34, i64 8
  store ptr %32, ptr %41, align 8, !tbaa !267
  br label %42

42:                                               ; preds = %38, %40
  store i32 0, ptr %26, align 8, !tbaa !270
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %5, i8 0, i64 16, i1 false)
  br label %43

43:                                               ; preds = %42, %29
  %44 = load i32, ptr @pool_empty_count, align 4, !tbaa !31
  %45 = icmp ugt i32 %44, 15
  br i1 %45, label %46, label %47

46:                                               ; preds = %43
  tail call void @free(ptr noundef nonnull %5)
  br label %59

47:                                               ; preds = %43
  %48 = load ptr, ptr @pool_empty_pages, align 8, !tbaa !260
  store ptr %48, ptr %5, align 8, !tbaa !268
  store ptr %5, ptr @pool_empty_pages, align 8, !tbaa !260
  %49 = add nuw nsw i32 %44, 1
  store i32 %49, ptr @pool_empty_count, align 4, !tbaa !31
  br label %59

50:                                               ; preds = %25
  br i1 %28, label %51, label %59

51:                                               ; preds = %50
  %52 = getelementptr inbounds nuw ptr, ptr @pool_partial_pages, i64 %16
  %53 = load ptr, ptr %52, align 8, !tbaa !260
  %54 = getelementptr inbounds nuw i8, ptr %5, i64 8
  store ptr null, ptr %54, align 8, !tbaa !267
  store ptr %53, ptr %5, align 8, !tbaa !268
  %55 = icmp eq ptr %53, null
  br i1 %55, label %58, label %56

56:                                               ; preds = %51
  %57 = getelementptr inbounds nuw i8, ptr %53, i64 8
  store ptr %5, ptr %57, align 8, !tbaa !267
  br label %58

58:                                               ; preds = %51, %56
  store ptr %5, ptr %52, align 8, !tbaa !260
  store i32 1, ptr %26, align 8, !tbaa !270
  br label %59

59:                                               ; preds = %7, %50, %58, %21, %22, %47, %46, %1
  ret void
}

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local noalias ptr @bucle_pool_calloc(i64 noundef %0, i64 noundef %1) local_unnamed_addr #42 {
  %3 = icmp eq i64 %1, 0
  br i1 %3, label %7, label %4

4:                                                ; preds = %2
  %5 = tail call { i64, i1 } @llvm.umul.with.overflow.i64(i64 %1, i64 %0)
  %6 = extractvalue { i64, i1 } %5, 1
  br i1 %6, label %22, label %7

7:                                                ; preds = %4, %2
  %8 = mul i64 %1, %0
  %9 = icmp ult i64 %8, 257
  br i1 %9, label %10, label %14

10:                                               ; preds = %7
  %11 = tail call ptr @bucle_pool_malloc(i64 noundef %8)
  %12 = icmp eq ptr %11, null
  br i1 %12, label %22, label %13

13:                                               ; preds = %10
  tail call void @llvm.memset.p0.i64(ptr nonnull align 1 %11, i8 0, i64 range(i64 0, 257) %8, i1 false)
  br label %22

14:                                               ; preds = %7
  %15 = icmp ugt i64 %8, -17
  br i1 %15, label %22, label %16

16:                                               ; preds = %14
  %17 = add nuw i64 %8, 16
  %18 = tail call ptr @calloc(i64 noundef 1, i64 noundef range(i64 273, 0) %17) #48
  %19 = icmp eq ptr %18, null
  %20 = getelementptr inbounds nuw i8, ptr %18, i64 16
  %21 = select i1 %19, ptr null, ptr %20
  br label %22

22:                                               ; preds = %16, %13, %10, %14, %4
  %23 = phi ptr [ null, %4 ], [ null, %14 ], [ null, %10 ], [ %11, %13 ], [ %21, %16 ]
  ret ptr %23
}

; Function Attrs: mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local noalias ptr @bucle_pool_realloc(ptr allocptr noundef %0, i64 noundef %1) local_unnamed_addr #43 {
  %3 = icmp eq ptr %0, null
  br i1 %3, label %4, label %6

4:                                                ; preds = %2
  %5 = tail call ptr @bucle_pool_malloc(i64 noundef %1)
  br label %31

6:                                                ; preds = %2
  %7 = icmp eq i64 %1, 0
  br i1 %7, label %8, label %9

8:                                                ; preds = %6
  tail call void @bucle_pool_free(ptr noundef nonnull %0)
  br label %31

9:                                                ; preds = %6
  %10 = getelementptr inbounds i8, ptr %0, i64 -16
  %11 = load ptr, ptr %10, align 8, !tbaa !274
  %12 = icmp eq ptr %11, null
  br i1 %12, label %13, label %21

13:                                               ; preds = %9
  %14 = icmp ugt i64 %1, -17
  br i1 %14, label %31, label %15

15:                                               ; preds = %13
  %16 = add nuw i64 %1, 16
  %17 = tail call ptr @realloc(ptr noundef nonnull %10, i64 noundef range(i64 17, 0) %16) #49
  %18 = icmp eq ptr %17, null
  %19 = getelementptr inbounds nuw i8, ptr %17, i64 16
  %20 = select i1 %18, ptr null, ptr %19
  br label %31

21:                                               ; preds = %9
  %22 = getelementptr inbounds nuw i8, ptr %11, i64 44
  %23 = load i32, ptr %22, align 4, !tbaa !269
  %24 = zext i32 %23 to i64
  %25 = shl nuw nsw i64 %24, 4
  %26 = icmp ugt i64 %1, %25
  br i1 %26, label %27, label %31

27:                                               ; preds = %21
  %28 = tail call ptr @bucle_pool_malloc(i64 noundef %1)
  %29 = icmp eq ptr %28, null
  br i1 %29, label %31, label %30

30:                                               ; preds = %27
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %28, ptr nonnull align 1 %0, i64 range(i64 0, 68719476721) %25, i1 false)
  tail call void @bucle_pool_free(ptr noundef nonnull %0)
  br label %31

31:                                               ; preds = %15, %13, %30, %27, %21, %8, %4
  %32 = phi ptr [ null, %8 ], [ %5, %4 ], [ null, %13 ], [ %20, %15 ], [ %0, %21 ], [ %28, %30 ], [ null, %27 ]
  ret ptr %32
}

; Function Attrs: nofree nounwind
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #44

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr noundef readonly captures(none)) local_unnamed_addr #44

attributes #0 = { uwtable }
attributes #1 = { nounwind uwtable }
attributes #2 = { nofree nounwind uwtable }
attributes #3 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #4 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #5 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable }
attributes #6 = { nofree nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #7 = { nofree nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #8 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #9 = { nofree noreturn "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #10 = { mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #11 = { mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #12 = { nofree nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #13 = { mustprogress nofree nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #14 = { mustprogress nofree norecurse nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #15 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: read) "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #16 = { mustprogress nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write) }
attributes #17 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #18 = { mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #19 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #20 = { mustprogress nofree norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #21 = { nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #22 = { cold nofree noreturn nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #23 = { mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #24 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #25 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #26 = { cold noinline nounwind optsize uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #27 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: write) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #28 = { mustprogress nofree noinline norecurse nounwind memory(read, inaccessiblemem: readwrite, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="128" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #29 = { inlinehint mustprogress nofree norecurse nosync nounwind willreturn memory(read, argmem: readwrite, inaccessiblemem: write, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="128" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #30 = { inlinehint mustprogress nofree norecurse nosync nounwind willreturn memory(read, argmem: readwrite, inaccessiblemem: write, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #31 = { inlinehint mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #32 = { inlinehint mustprogress nofree norecurse nounwind memory(argmem: readwrite, inaccessiblemem: readwrite) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #33 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #34 = { mustprogress nofree noinline norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="128" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #35 = { mustprogress nofree noinline norecurse nounwind memory(readwrite, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #36 = { inlinehint mustprogress nofree norecurse nounwind memory(readwrite, argmem: read, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #37 = { mustprogress nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: readwrite) }
attributes #38 = { mustprogress nofree noinline norecurse nounwind memory(read, inaccessiblemem: readwrite, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #39 = { mustprogress nofree noinline norecurse nounwind memory(readwrite, argmem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #40 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(readwrite, target_mem0: none, target_mem1: none) uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #41 = { mustprogress nounwind willreturn allockind("free") memory(readwrite, target_mem0: none, target_mem1: none) uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #42 = { mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(readwrite, target_mem0: none, target_mem1: none) uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #43 = { mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(readwrite, target_mem0: none, target_mem1: none) uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #44 = { nofree nounwind }
attributes #45 = { nounwind }
attributes #46 = { cold }
attributes #47 = { cold noreturn nounwind }
attributes #48 = { allocsize(0,1) }
attributes #49 = { allocsize(1) }
attributes #50 = { allocsize(0) }

!llvm.dbg.cu = !{!0, !2, !4, !6, !8, !10, !12, !14, !16, !18, !20, !22, !24, !26, !28}
!llvm.ident = !{!30}
!llvm.errno.tbaa = !{!31, !35}
!llvm.module.flags = !{!39, !40, !41, !42, !43}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "languages/buchar/runtime\\buchar_rt.c", directory: ".")
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "languages/buchar/runtime\\buchar_complex_rt.c", directory: ".")
!4 = distinct !DICompileUnit(language: DW_LANG_C11, file: !5, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!5 = !DIFile(filename: "languages/buchar/runtime\\buchar_string_rt.c", directory: ".")
!6 = distinct !DICompileUnit(language: DW_LANG_C11, file: !7, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!7 = !DIFile(filename: "languages/buchar/runtime\\buchar_variant_rt.c", directory: ".")
!8 = distinct !DICompileUnit(language: DW_LANG_C11, file: !9, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!9 = !DIFile(filename: "languages/buchar/runtime\\buchar_collections_rt.c", directory: ".")
!10 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !11, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!11 = !DIFile(filename: "src/compiler/backend/runtime/fragments\\bucle_libm_rt.cpp", directory: ".")
!12 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !13, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!13 = !DIFile(filename: "third_party/llvm-libc/src/math/generic\\hypot.cpp", directory: ".")
!14 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !15, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!15 = !DIFile(filename: "third_party/llvm-libc/src/math/generic\\log10.cpp", directory: ".")
!16 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !17, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!17 = !DIFile(filename: "third_party/llvm-libc/src/math/generic\\log1p.cpp", directory: ".")
!18 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !19, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!19 = !DIFile(filename: "third_party/llvm-libc/src/math/generic\\log2.cpp", directory: ".")
!20 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !21, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!21 = !DIFile(filename: "third_party/llvm-libc/src/math/generic\\pow.cpp", directory: ".")
!22 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !23, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!23 = !DIFile(filename: "third_party/llvm-libc/src/math/generic\\tan.cpp", directory: ".")
!24 = distinct !DICompileUnit(language: DW_LANG_C11, file: !25, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!25 = !DIFile(filename: "src/compiler/backend/runtime/fragments\\bucle_arith_rt.c", directory: ".")
!26 = distinct !DICompileUnit(language: DW_LANG_C11, file: !27, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!27 = !DIFile(filename: "src/compiler/backend/runtime/fragments\\bucle_oom_rt.c", directory: ".")
!28 = distinct !DICompileUnit(language: DW_LANG_C11, file: !29, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!29 = !DIFile(filename: "src/compiler/backend/runtime/fragments\\bucle_pool_rt.c", directory: ".")
!30 = !{!"clang version 22.1.8"}
!31 = !{!32, !32, i64 0}
!32 = !{!"int", !33, i64 0}
!33 = !{!"omnipotent char", !34, i64 0}
!34 = !{!"Simple C/C++ TBAA"}
!35 = !{!36, !36, i64 0}
!36 = !{!"int", !37, i64 0}
!37 = !{!"omnipotent char", !38, i64 0}
!38 = !{!"Simple C++ TBAA"}
!39 = !{i32 2, !"Debug Info Version", i32 3}
!40 = !{i32 1, !"wchar_size", i32 2}
!41 = !{i32 8, !"PIC Level", i32 2}
!42 = !{i32 7, !"uwtable", i32 2}
!43 = !{i32 1, !"MaxTLSAlign", i32 65536}
!44 = !{!45, !47, i64 16}
!45 = !{!"BucleString", !46, i64 0, !46, i64 8, !47, i64 16}
!46 = !{!"long long", !33, i64 0}
!47 = !{!"p1 omnipotent char", !48, i64 0}
!48 = !{!"any pointer", !33, i64 0}
!49 = !{!50, !46, i64 0}
!50 = !{!"BucharVariant", !46, i64 0, !33, i64 8}
!51 = !{!46, !46, i64 0}
!52 = !{!45, !46, i64 0}
!53 = !{!54, !48, i64 32}
!54 = !{!"BucharList", !48, i64 0, !55, i64 8, !55, i64 16, !55, i64 24, !48, i64 32}
!55 = !{!"_BitInt(64)", !33, i64 0}
!56 = !{!54, !55, i64 8}
!57 = !{!54, !55, i64 16}
!58 = !{!54, !48, i64 0}
!59 = !{!54, !55, i64 24}
!60 = !{!45, !46, i64 8}
!61 = !{!33, !33, i64 0}
!62 = distinct !{!62, !63, !64, !65, !66}
!63 = !{!"llvm.loop.mustprogress"}
!64 = !{!"llvm.loop.vectorize.width", i32 1}
!65 = !{!"llvm.loop.interleave.count", i32 1}
!66 = !{!"llvm.loop.unroll.runtime.disable"}
!67 = distinct !{!67, !63, !64, !65, !66}
!68 = !{!69, !36, i64 0}
!69 = !{!"_ZTSN13bucle_libm_rt4math31range_reduction_double_internal19LargeRangeReductionE", !36, i64 0, !70, i64 8, !70, i64 16, !70, i64 24, !71, i64 32}
!70 = !{!"double", !37, i64 0}
!71 = !{!"_ZTSN13bucle_libm_rt10NumberPairIdEE", !70, i64 0, !70, i64 8}
!72 = !{!69, !70, i64 8}
!73 = !{!70, !70, i64 0}
!74 = !{!69, !70, i64 16}
!75 = !{!69, !70, i64 24}
!76 = !{!77, !77, i64 0}
!77 = !{!"bool", !37, i64 0}
!78 = !{i64 0, i64 1, !76, i64 4, i64 4, !35, i64 8, i64 16, !79}
!79 = !{!37, !37, i64 0}
!80 = !{!81}
!81 = distinct !{!81, !82, !"_ZZN13bucle_libm_rt4mathL3sinEdENKUljE_clEj: argument 0"}
!82 = distinct !{!82, !"_ZZN13bucle_libm_rt4mathL3sinEdENKUljE_clEj"}
!83 = !{!84}
!84 = distinct !{!84, !85, !"_ZZN13bucle_libm_rt4mathL3sinEdENKUljE_clEj: argument 0"}
!85 = distinct !{!85, !"_ZZN13bucle_libm_rt4mathL3sinEdENKUljE_clEj"}
!86 = !{!87, !36, i64 4}
!87 = !{!"_ZTSN13bucle_libm_rt6fputil11DyadicFloatILy128EEE", !88, i64 0, !36, i64 4, !89, i64 8}
!88 = !{!"_ZTSN13bucle_libm_rt4SignE", !77, i64 0}
!89 = !{!"_ZTSN13bucle_libm_rt6BigIntILy128ELb0EyEE", !90, i64 0}
!90 = !{!"_ZTSN13bucle_libm_rt3cpp5arrayIyLy2EEE", !37, i64 0}
!91 = !{!69, !70, i64 32}
!92 = !{!69, !70, i64 40}
!93 = !{!94, !94, i64 0}
!94 = !{!"long long", !37, i64 0}
!95 = !{!96}
!96 = distinct !{!96, !97, !"_ZN13bucle_libm_rt6fputilL8polyevalINS0_11DyadicFloatILy128EEEJS3_S3_S3_S3_S3_EEENS_3cpp9enable_ifIXgtstT_Ly8EES6_E4typeERKS6_SA_DpRKT0_: argument 0"}
!97 = distinct !{!97, !"_ZN13bucle_libm_rt6fputilL8polyevalINS0_11DyadicFloatILy128EEEJS3_S3_S3_S3_S3_EEENS_3cpp9enable_ifIXgtstT_Ly8EES6_E4typeERKS6_SA_DpRKT0_"}
!98 = !{!99, !96}
!99 = distinct !{!99, !100, !"_ZN13bucle_libm_rt6fputilL8polyevalINS0_11DyadicFloatILy128EEEJS3_S3_S3_S3_EEENS_3cpp9enable_ifIXgtstT_Ly8EES6_E4typeERKS6_SA_DpRKT0_: argument 0"}
!100 = distinct !{!100, !"_ZN13bucle_libm_rt6fputilL8polyevalINS0_11DyadicFloatILy128EEEJS3_S3_S3_S3_EEENS_3cpp9enable_ifIXgtstT_Ly8EES6_E4typeERKS6_SA_DpRKT0_"}
!101 = !{!102, !99, !96}
!102 = distinct !{!102, !103, !"_ZN13bucle_libm_rt6fputilL8polyevalINS0_11DyadicFloatILy128EEEJS3_S3_S3_EEENS_3cpp9enable_ifIXgtstT_Ly8EES6_E4typeERKS6_SA_DpRKT0_: argument 0"}
!103 = distinct !{!103, !"_ZN13bucle_libm_rt6fputilL8polyevalINS0_11DyadicFloatILy128EEEJS3_S3_S3_EEENS_3cpp9enable_ifIXgtstT_Ly8EES6_E4typeERKS6_SA_DpRKT0_"}
!104 = !{!105, !102, !99, !96}
!105 = distinct !{!105, !106, !"_ZN13bucle_libm_rt6fputilL8polyevalINS0_11DyadicFloatILy128EEEJS3_S3_EEENS_3cpp9enable_ifIXgtstT_Ly8EES6_E4typeERKS6_SA_DpRKT0_: argument 0"}
!106 = distinct !{!106, !"_ZN13bucle_libm_rt6fputilL8polyevalINS0_11DyadicFloatILy128EEEJS3_S3_EEENS_3cpp9enable_ifIXgtstT_Ly8EES6_E4typeERKS6_SA_DpRKT0_"}
!107 = !{!108, !105, !102, !99, !96}
!108 = distinct !{!108, !109, !"_ZN13bucle_libm_rt6fputilL8polyevalINS0_11DyadicFloatILy128EEEJS3_EEENS_3cpp9enable_ifIXgtstT_Ly8EES6_E4typeERKS6_SA_DpRKT0_: argument 0"}
!109 = distinct !{!109, !"_ZN13bucle_libm_rt6fputilL8polyevalINS0_11DyadicFloatILy128EEEJS3_EEENS_3cpp9enable_ifIXgtstT_Ly8EES6_E4typeERKS6_SA_DpRKT0_"}
!110 = !{!111, !108, !105, !102, !99, !96}
!111 = distinct !{!111, !112, !"_ZN13bucle_libm_rt6fputil12multiply_addILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_S5_: argument 0"}
!112 = distinct !{!112, !"_ZN13bucle_libm_rt6fputil12multiply_addILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_S5_"}
!113 = !{!114, !105, !102, !99, !96}
!114 = distinct !{!114, !115, !"_ZN13bucle_libm_rt6fputil12multiply_addILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_S5_: argument 0"}
!115 = distinct !{!115, !"_ZN13bucle_libm_rt6fputil12multiply_addILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_S5_"}
!116 = !{!117, !102, !99, !96}
!117 = distinct !{!117, !118, !"_ZN13bucle_libm_rt6fputil12multiply_addILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_S5_: argument 0"}
!118 = distinct !{!118, !"_ZN13bucle_libm_rt6fputil12multiply_addILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_S5_"}
!119 = !{!120, !99, !96}
!120 = distinct !{!120, !121, !"_ZN13bucle_libm_rt6fputil12multiply_addILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_S5_: argument 0"}
!121 = distinct !{!121, !"_ZN13bucle_libm_rt6fputil12multiply_addILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_S5_"}
!122 = !{!123, !96}
!123 = distinct !{!123, !124, !"_ZN13bucle_libm_rt6fputil12multiply_addILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_S5_: argument 0"}
!124 = distinct !{!124, !"_ZN13bucle_libm_rt6fputil12multiply_addILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_S5_"}
!125 = !{!126}
!126 = distinct !{!126, !127, !"_ZN13bucle_libm_rt6fputil12multiply_addILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_S5_: argument 0"}
!127 = distinct !{!127, !"_ZN13bucle_libm_rt6fputil12multiply_addILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_S5_"}
!128 = !{i64 0, i64 16, !79}
!129 = !{!130}
!130 = distinct !{!130, !131, !"_ZN13bucle_libm_rt9multiword5shiftILNS0_9DirectionE1ELb0EyLy2EEENS_3cpp5arrayIT1_XT2_EEES6_y: argument 0"}
!131 = distinct !{!131, !"_ZN13bucle_libm_rt9multiword5shiftILNS0_9DirectionE1ELb0EyLy2EEENS_3cpp5arrayIT1_XT2_EEES6_y"}
!132 = !{!133}
!133 = distinct !{!133, !134, !"_ZN13bucle_libm_rt9multiword5shiftILNS0_9DirectionE1ELb0EyLy2EEENS_3cpp5arrayIT1_XT2_EEES6_y: argument 0"}
!134 = distinct !{!134, !"_ZN13bucle_libm_rt9multiword5shiftILNS0_9DirectionE1ELb0EyLy2EEENS_3cpp5arrayIT1_XT2_EEES6_y"}
!135 = !{!136}
!136 = distinct !{!136, !137, !"_ZNK13bucle_libm_rt6BigIntILy128ELb0EyEmiERKS1_: argument 0"}
!137 = distinct !{!137, !"_ZNK13bucle_libm_rt6BigIntILy128ELb0EyEmiERKS1_"}
!138 = distinct !{!138, !63}
!139 = !{!140}
!140 = distinct !{!140, !141, !"_ZN13bucle_libm_rt9multiword5shiftILNS0_9DirectionE0ELb0EyLy2EEENS_3cpp5arrayIT1_XT2_EEES6_y: argument 0"}
!141 = distinct !{!141, !"_ZN13bucle_libm_rt9multiword5shiftILNS0_9DirectionE0ELb0EyLy2EEENS_3cpp5arrayIT1_XT2_EEES6_y"}
!142 = !{!143}
!143 = distinct !{!143, !144, !"_ZNK13bucle_libm_rt6BigIntILy128ELb0EyErsEy: argument 0"}
!144 = distinct !{!144, !"_ZNK13bucle_libm_rt6BigIntILy128ELb0EyErsEy"}
!145 = !{!146, !143}
!146 = distinct !{!146, !147, !"_ZN13bucle_libm_rt9multiword5shiftILNS0_9DirectionE1ELb0EyLy2EEENS_3cpp5arrayIT1_XT2_EEES6_y: argument 0"}
!147 = distinct !{!147, !"_ZN13bucle_libm_rt9multiword5shiftILNS0_9DirectionE1ELb0EyLy2EEENS_3cpp5arrayIT1_XT2_EEES6_y"}
!148 = !{!149}
!149 = distinct !{!149, !150, !"_ZNK13bucle_libm_rt6BigIntILy128ELb0EyElsEy: argument 0"}
!150 = distinct !{!150, !"_ZNK13bucle_libm_rt6BigIntILy128ELb0EyElsEy"}
!151 = !{!152, !149}
!152 = distinct !{!152, !153, !"_ZN13bucle_libm_rt9multiword5shiftILNS0_9DirectionE0ELb0EyLy2EEENS_3cpp5arrayIT1_XT2_EEES6_y: argument 0"}
!153 = distinct !{!153, !"_ZN13bucle_libm_rt9multiword5shiftILNS0_9DirectionE0ELb0EyLy2EEENS_3cpp5arrayIT1_XT2_EEES6_y"}
!154 = !{!155}
!155 = distinct !{!155, !156, !"_ZZN13bucle_libm_rt4mathL3cosEdENKUljE_clEj: argument 0"}
!156 = distinct !{!156, !"_ZZN13bucle_libm_rt4mathL3cosEdENKUljE_clEj"}
!157 = !{!158}
!158 = distinct !{!158, !159, !"_ZZN13bucle_libm_rt4mathL3cosEdENKUljE_clEj: argument 0"}
!159 = distinct !{!159, !"_ZZN13bucle_libm_rt4mathL3cosEdENKUljE_clEj"}
!160 = !{!71, !70, i64 8}
!161 = !{!162}
!162 = distinct !{!162, !163, !"_ZN13bucle_libm_rt6fputil3addIdEENS_10NumberPairIT_EERKS4_S6_: argument 0"}
!163 = distinct !{!163, !"_ZN13bucle_libm_rt6fputil3addIdEENS_10NumberPairIT_EERKS4_S6_"}
!164 = !{!71, !70, i64 0}
!165 = !{!166, !166, i64 0}
!166 = !{!"float", !37, i64 0}
!167 = !{!168}
!168 = distinct !{!168, !169, !"_ZN13bucle_libm_rt12_GLOBAL__N_18exp_f128Eddii: argument 0"}
!169 = distinct !{!169, !"_ZN13bucle_libm_rt12_GLOBAL__N_18exp_f128Eddii"}
!170 = !{!171, !70, i64 0}
!171 = !{!"_ZTSN13bucle_libm_rt6fputil12TripleDoubleE", !70, i64 0, !70, i64 8, !70, i64 16}
!172 = !{!173, !175, !168}
!173 = distinct !{!173, !174, !"_ZN13bucle_libm_rt6fputilL8polyevalINS0_11DyadicFloatILy128EEEJS3_S3_S3_S3_S3_S3_S3_EEENS_3cpp9enable_ifIXgtstT_Ly8EES6_E4typeERKS6_SA_DpRKT0_: argument 0"}
!174 = distinct !{!174, !"_ZN13bucle_libm_rt6fputilL8polyevalINS0_11DyadicFloatILy128EEEJS3_S3_S3_S3_S3_S3_S3_EEENS_3cpp9enable_ifIXgtstT_Ly8EES6_E4typeERKS6_SA_DpRKT0_"}
!175 = distinct !{!175, !176, !"_ZN13bucle_libm_rt12_GLOBAL__N_116poly_approx_f128ERKNS_6fputil11DyadicFloatILy128EEE: argument 0"}
!176 = distinct !{!176, !"_ZN13bucle_libm_rt12_GLOBAL__N_116poly_approx_f128ERKNS_6fputil11DyadicFloatILy128EEE"}
!177 = !{!178, !173, !175, !168}
!178 = distinct !{!178, !179, !"_ZN13bucle_libm_rt6fputil12multiply_addILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_S5_: argument 0"}
!179 = distinct !{!179, !"_ZN13bucle_libm_rt6fputil12multiply_addILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_S5_"}
!180 = !{!171, !70, i64 8}
!181 = !{!171, !70, i64 16}
!182 = !{!183}
!183 = distinct !{!183, !184, !"_ZN13bucle_libm_rt4math14expm1_internalL10expm1_f128Eddii: argument 0"}
!184 = distinct !{!184, !"_ZN13bucle_libm_rt4math14expm1_internalL10expm1_f128Eddii"}
!185 = !{!186, !188, !183}
!186 = distinct !{!186, !187, !"_ZN13bucle_libm_rt8internal6ParserINS_6BigIntILy128ELb0EyEEE5parseILi16EEES3_PKc: argument 0"}
!187 = distinct !{!187, !"_ZN13bucle_libm_rt8internal6ParserINS_6BigIntILy128ELb0EyEEE5parseILi16EEES3_PKc"}
!188 = distinct !{!188, !189, !"_ZN13bucle_libm_rt8internal17parse_with_prefixINS_6BigIntILy128ELb0EyEEEET_PKc: argument 0"}
!189 = distinct !{!189, !"_ZN13bucle_libm_rt8internal17parse_with_prefixINS_6BigIntILy128ELb0EyEEEET_PKc"}
!190 = !{!188, !183}
!191 = distinct !{!191, !63, !64, !65, !66}
!192 = distinct !{!192, !63, !64, !65, !66}
!193 = distinct !{!193, !194, !64, !65}
!194 = !{!"llvm.loop.unroll.disable"}
!195 = distinct !{!195, !63, !64, !65, !66}
!196 = distinct !{!196, !194, !64, !65}
!197 = !{!198, !183}
!198 = distinct !{!198, !199, !"_ZN13bucle_libm_rt9multiword5shiftILNS0_9DirectionE0ELb0EyLy2EEENS_3cpp5arrayIT1_XT2_EEES6_y: argument 0"}
!199 = distinct !{!199, !"_ZN13bucle_libm_rt9multiword5shiftILNS0_9DirectionE0ELb0EyLy2EEENS_3cpp5arrayIT1_XT2_EEES6_y"}
!200 = !{!201, !183}
!201 = distinct !{!201, !202, !"_ZN13bucle_libm_rt6fputil12multiply_addILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_S5_: argument 0"}
!202 = distinct !{!202, !"_ZN13bucle_libm_rt6fputil12multiply_addILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_S5_"}
!203 = !{!204}
!204 = distinct !{!204, !205, !"_ZN13bucle_libm_rt4math28log_range_reduction_internal19log_range_reductionEdRKNS1_5LogRRERNS_6fputil11DyadicFloatILy128EEE: argument 0"}
!205 = distinct !{!205, !"_ZN13bucle_libm_rt4math28log_range_reduction_internal19log_range_reductionEdRKNS1_5LogRRERNS_6fputil11DyadicFloatILy128EEE"}
!206 = !{!207, !209, !204}
!207 = distinct !{!207, !208, !"_ZNK13bucle_libm_rt6BigIntILy128ELb1EyE7ful_mulILy128EEEDaRKNS0_IXT_ELb1EyEE: argument 0"}
!208 = distinct !{!208, !"_ZNK13bucle_libm_rt6BigIntILy128ELb1EyE7ful_mulILy128EEEDaRKNS0_IXT_ELb1EyEE"}
!209 = distinct !{!209, !210, !"_ZNK13bucle_libm_rt6BigIntILy128ELb1EyEmlERKS1_: argument 0"}
!210 = distinct !{!210, !"_ZNK13bucle_libm_rt6BigIntILy128ELb1EyEmlERKS1_"}
!211 = distinct !{!211, !63, !64, !65, !66}
!212 = !{!209, !204}
!213 = !{!214}
!214 = distinct !{!214, !215, !"_ZNK13bucle_libm_rt6BigIntILy128ELb1EyEplERKS1_: argument 0"}
!215 = distinct !{!215, !"_ZNK13bucle_libm_rt6BigIntILy128ELb1EyEplERKS1_"}
!216 = !{!217, !219, !204}
!217 = distinct !{!217, !218, !"_ZNK13bucle_libm_rt6BigIntILy128ELb1EyE7ful_mulILy128EEEDaRKNS0_IXT_ELb1EyEE: argument 0"}
!218 = distinct !{!218, !"_ZNK13bucle_libm_rt6BigIntILy128ELb1EyE7ful_mulILy128EEEDaRKNS0_IXT_ELb1EyEE"}
!219 = distinct !{!219, !220, !"_ZNK13bucle_libm_rt6BigIntILy128ELb1EyEmlERKS1_: argument 0"}
!220 = distinct !{!220, !"_ZNK13bucle_libm_rt6BigIntILy128ELb1EyEmlERKS1_"}
!221 = distinct !{!221, !63, !64, !65, !66}
!222 = !{!219, !204}
!223 = !{!224, !204}
!224 = distinct !{!224, !225, !"_ZN13bucle_libm_rt9multiword5shiftILNS0_9DirectionE0ELb0EyLy2EEENS_3cpp5arrayIT1_XT2_EEES6_y: argument 0"}
!225 = distinct !{!225, !"_ZN13bucle_libm_rt9multiword5shiftILNS0_9DirectionE0ELb0EyLy2EEENS_3cpp5arrayIT1_XT2_EEES6_y"}
!226 = !{!227, !204}
!227 = distinct !{!227, !228, !"_ZN13bucle_libm_rt9multiword5shiftILNS0_9DirectionE0ELb0EyLy2EEENS_3cpp5arrayIT1_XT2_EEES6_y: argument 0"}
!228 = distinct !{!228, !"_ZN13bucle_libm_rt9multiword5shiftILNS0_9DirectionE0ELb0EyLy2EEENS_3cpp5arrayIT1_XT2_EEES6_y"}
!229 = !{!230, !232}
!230 = distinct !{!230, !231, !"_ZNK19bucle_libm_rt_hypot6BigIntILy128ELb0EyE7ful_mulILy128EEEDaRKNS0_IXT_ELb0EyEE: argument 0"}
!231 = distinct !{!231, !"_ZNK19bucle_libm_rt_hypot6BigIntILy128ELb0EyE7ful_mulILy128EEEDaRKNS0_IXT_ELb0EyEE"}
!232 = distinct !{!232, !233, !"_ZNK19bucle_libm_rt_hypot6BigIntILy128ELb0EyEmlERKS1_: argument 0"}
!233 = distinct !{!233, !"_ZNK19bucle_libm_rt_hypot6BigIntILy128ELb0EyEmlERKS1_"}
!234 = distinct !{!234, !63, !64, !65, !66}
!235 = !{!232}
!236 = !{!237, !239}
!237 = distinct !{!237, !238, !"_ZNK19bucle_libm_rt_hypot6BigIntILy128ELb0EyE7ful_mulILy128EEEDaRKNS0_IXT_ELb0EyEE: argument 0"}
!238 = distinct !{!238, !"_ZNK19bucle_libm_rt_hypot6BigIntILy128ELb0EyE7ful_mulILy128EEEDaRKNS0_IXT_ELb0EyEE"}
!239 = distinct !{!239, !240, !"_ZNK19bucle_libm_rt_hypot6BigIntILy128ELb0EyEmlERKS1_: argument 0"}
!240 = distinct !{!240, !"_ZNK19bucle_libm_rt_hypot6BigIntILy128ELb0EyEmlERKS1_"}
!241 = distinct !{!241, !63, !64, !65, !66}
!242 = !{!239}
!243 = !{!244}
!244 = distinct !{!244, !245, !"_ZNK19bucle_libm_rt_hypot6BigIntILy128ELb0EyElsEy: argument 0"}
!245 = distinct !{!245, !"_ZNK19bucle_libm_rt_hypot6BigIntILy128ELb0EyElsEy"}
!246 = !{!247, !244}
!247 = distinct !{!247, !248, !"_ZN19bucle_libm_rt_hypot9multiword5shiftILNS0_9DirectionE0ELb0EyLy2EEENS_3cpp5arrayIT1_XT2_EEES6_y: argument 0"}
!248 = distinct !{!248, !"_ZN19bucle_libm_rt_hypot9multiword5shiftILNS0_9DirectionE0ELb0EyLy2EEENS_3cpp5arrayIT1_XT2_EEES6_y"}
!249 = !{!250}
!250 = distinct !{!250, !251, !"_ZN19bucle_libm_rt_hypot9multiword5shiftILNS0_9DirectionE1ELb0EyLy2EEENS_3cpp5arrayIT1_XT2_EEES6_y: argument 0"}
!251 = distinct !{!251, !"_ZN19bucle_libm_rt_hypot9multiword5shiftILNS0_9DirectionE1ELb0EyLy2EEENS_3cpp5arrayIT1_XT2_EEES6_y"}
!252 = !{!253}
!253 = distinct !{!253, !254, !"_ZNK19bucle_libm_rt_hypot6BigIntILy128ELb0EyElsEy: argument 0"}
!254 = distinct !{!254, !"_ZNK19bucle_libm_rt_hypot6BigIntILy128ELb0EyElsEy"}
!255 = !{!256, !253}
!256 = distinct !{!256, !257, !"_ZN19bucle_libm_rt_hypot9multiword5shiftILNS0_9DirectionE0ELb0EyLy2EEENS_3cpp5arrayIT1_XT2_EEES6_y: argument 0"}
!257 = distinct !{!257, !"_ZN19bucle_libm_rt_hypot9multiword5shiftILNS0_9DirectionE0ELb0EyLy2EEENS_3cpp5arrayIT1_XT2_EEES6_y"}
!258 = distinct !{!258, !63}
!259 = distinct !{!259, !63, !64, !65, !66}
!260 = !{!261, !261, i64 0}
!261 = !{!"p1 _ZTS8PoolPage", !48, i64 0}
!262 = !{!263, !264, i64 16}
!263 = !{!"PoolPage", !261, i64 0, !261, i64 8, !264, i64 16, !47, i64 24, !47, i64 32, !32, i64 40, !32, i64 44, !32, i64 48}
!264 = !{!"p1 _ZTS8PoolFree", !48, i64 0}
!265 = !{!263, !47, i64 32}
!266 = !{!263, !47, i64 24}
!267 = !{!263, !261, i64 8}
!268 = !{!263, !261, i64 0}
!269 = !{!263, !32, i64 44}
!270 = !{!263, !32, i64 48}
!271 = !{!263, !32, i64 40}
!272 = !{!273, !264, i64 0}
!273 = !{!"PoolFree", !264, i64 0}
!274 = !{!275, !261, i64 0}
!275 = !{!"PoolHeader", !261, i64 0, !46, i64 8}
