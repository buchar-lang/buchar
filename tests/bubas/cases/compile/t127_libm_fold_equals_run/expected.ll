; ModuleID = 'bucle-module'
source_filename = "bucle-module"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.BucleArcTypeDesc = type { ptr, i64, ptr, ptr, ptr, ptr }
%"struct.bucle_libm_rt::fputil::DyadicFloat" = type { %"struct.bucle_libm_rt::Sign", i32, %"struct.bucle_libm_rt::BigInt" }
%"struct.bucle_libm_rt::Sign" = type { i8 }
%"struct.bucle_libm_rt::BigInt" = type { %"struct.bucle_libm_rt::cpp::array" }
%"struct.bucle_libm_rt::cpp::array" = type { [2 x i64] }
%"struct.bucle_libm_rt::NumberPair" = type { double, double }
%"struct.bucle_libm_rt::fputil::TripleDouble" = type { double, double, double }
%"struct.bucle_libm_rt::math::log_range_reduction_internal::LogRR" = type { [128 x %"struct.bucle_libm_rt::fputil::DyadicFloat"], [193 x %"struct.bucle_libm_rt::fputil::DyadicFloat"], [161 x %"struct.bucle_libm_rt::fputil::DyadicFloat"], [130 x %"struct.bucle_libm_rt::fputil::DyadicFloat"] }
%"struct.bucle_libm_rt::math::range_reduction_double_internal::LargeRangeReduction" = type { i32, double, double, double, %"struct.bucle_libm_rt::NumberPair" }
%"struct.bucle_libm_rt::BigInt.20" = type { %"struct.bucle_libm_rt::cpp::array.21" }
%"struct.bucle_libm_rt::cpp::array.21" = type { [4 x i64] }

$bucle_arc_registry = comdat any

$bucle_arc_count = comdat any

@.str.lit.174 = private unnamed_addr constant [9 x i8] c"SIN SAME\00", align 1
@.str.lit.189 = private unnamed_addr constant [12 x i8] c"SIN DIFFERS\00", align 1
@.str.lit.215 = private unnamed_addr constant [9 x i8] c"COS SAME\00", align 1
@.str.lit.230 = private unnamed_addr constant [12 x i8] c"COS DIFFERS\00", align 1
@.str.lit.256 = private unnamed_addr constant [9 x i8] c"TAN SAME\00", align 1
@.str.lit.271 = private unnamed_addr constant [12 x i8] c"TAN DIFFERS\00", align 1
@.str.lit.297 = private unnamed_addr constant [9 x i8] c"ASN SAME\00", align 1
@.str.lit.312 = private unnamed_addr constant [12 x i8] c"ASN DIFFERS\00", align 1
@.str.lit.342 = private unnamed_addr constant [9 x i8] c"ACS SAME\00", align 1
@.str.lit.357 = private unnamed_addr constant [12 x i8] c"ACS DIFFERS\00", align 1
@.str.lit.383 = private unnamed_addr constant [9 x i8] c"ATN SAME\00", align 1
@.str.lit.398 = private unnamed_addr constant [12 x i8] c"ATN DIFFERS\00", align 1
@.str.lit.424 = private unnamed_addr constant [9 x i8] c"EXP SAME\00", align 1
@.str.lit.439 = private unnamed_addr constant [12 x i8] c"EXP DIFFERS\00", align 1
@.str.lit.465 = private unnamed_addr constant [8 x i8] c"LN SAME\00", align 1
@.str.lit.480 = private unnamed_addr constant [11 x i8] c"LN DIFFERS\00", align 1
@.str.lit.514 = private unnamed_addr constant [9 x i8] c"POW SAME\00", align 1
@.str.lit.529 = private unnamed_addr constant [12 x i8] c"POW DIFFERS\00", align 1
@.str.3 = private unnamed_addr constant [3 x i8] c"%g\00", align 1
@.str.5 = private unnamed_addr constant [4 x i8] c"%lf\00", align 1
@kBubasStringTypeId = internal unnamed_addr global i32 0, align 4
@kBubasStringDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str.2.13, i64 16, ptr @bubas_string_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str.14 = private unnamed_addr constant [7 x i8] c"string\00", align 1
@.str.2.13 = private unnamed_addr constant [13 x i8] c"bubas_string\00", align 1
@__const._ZN13bucle_libm_rt4math20sincos_eval_internal11sincos_evalERKNS_6fputil11DyadicFloatILy128EEERS4_S7_.SIN_COEFFS = private unnamed_addr constant [7 x %"struct.bucle_libm_rt::fputil::DyadicFloat"] [%"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -127, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 0, i64 -9223372036854775808] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -130, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6148914691236517205, i64 -6148914691236517206] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -134, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -8608480567731124087, i64 -8608480567731124088] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -140, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 58561092297490640, i64 -3455104445551947763] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -146, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6200968995500953330, i64 -5120842182013903747] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -153, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 4197114891794091792, i64 -2940240054281888641] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -160, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 2024806264520058526, i64 -5723458724435571739] } } }], align 16
@__const._ZN13bucle_libm_rt4math20sincos_eval_internal11sincos_evalERKNS_6fputil11DyadicFloatILy128EEERS4_S7_.COS_COEFFS = private unnamed_addr constant [7 x %"struct.bucle_libm_rt::fputil::DyadicFloat"] [%"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -127, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 0, i64 -9223372036854775808] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 0, i64 -9223372036854775808] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -132, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6148914691236517205, i64 -6148914691236517206] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -137, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6968769983401386166, i64 -5329059399071648245] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -143, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 58561092297490640, i64 -3455104445551947763] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -149, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 8650124011142672987, i64 -7786022560353033321] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -156, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 2798076594529394528, i64 -8109074727424442966] } } }], align 16
@_ZN13bucle_libm_rt13asin_internalL16PI_OVER_TWO_F128E = internal unnamed_addr constant %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -127, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -4267615245585081135, i64 -3958705157555305932] } } }, align 8
@_ZN13bucle_libm_rt13asin_internalL11ASIN_COEFFSE = internal unnamed_addr constant [9 x [12 x double]] [[12 x double] [double 1.000000e+00, double 0.000000e+00, double 0x3FC5555555555555, double 0x3C65555555555555, double 0x3FB3333333333333, double 0x3FA6DB6DB6DB6DB7, double 0x3F9F1C71C71C71C7, double 0x3F96E8BA2E8BA2E9, double 0x3F91C4EC4EC4EC4F, double 0x3F8C99999999999A, double 0x3F87A87878787878, double 0x3F83FDE50D79435E], [12 x double] [double 0x3FF015A397CF0F1C, double 0xBC8EEBD6CCFE3EE3, double 0x3FC5F3581BE7B08B, double 0xBC65DF80D0E7237D, double 0x3FB4519DDF1AE530, double 0x3FA8EB4B6EEB1696, double 0x3FA17BC85420FEC8, double 0x3F9A8E39B5DCAD81, double 0x3F953F8DF127539B, double 0x3F91A485A0B0130A, double 0x3F8E20E6E4930020, double 0x3F8A466A7030F4C9], [12 x double] [double 0x3FF02BE9CE0B87CD, double 0x3C7E5D09DA2E0F04, double 0x3FC69AB5325BC359, double 0xBC692F480CFEDE2D, double 0x3FB58A4C3097AAB1, double 0x3FAB3DB36068DD80, double 0x3FA3B94821846250, double 0x3F9EEDC823765D21, double 0x3F998E35D756BE6B, double 0x3F95EA4F1B32731A, double 0x3F9355115764148E, double 0x3F916A5853847C91], [12 x double] [double 0x3FF042DC6A65FFBF, double 0xBC8C7EA28DCE95D1, double 0x3FC74C4BD7412F9D, double 0x3C5447024C0A3C87, double 0x3FB6E09C6D2B72B9, double 0x3FADDD9DCDAE5315, double 0x3FA656F1F64058B8, double 0x3FA21A42E4437101, double 0x3F9EED0350B7EDB2, double 0x3F9B6BC877E58C52, double 0x3F9903A0872EB2A4, double 0x3F974DA839DDD6D8], [12 x double] [double 0x3FF05A8621FEB16B, double 0xBC7E5B33B1407C5F, double 0x3FC809186C2E57DD, double 0xBC33DCB4D6069407, double 0x3FB8587D99442DC5, double 0x3FB06C23D1E75BE3, double 0x3FA969024051C67D, double 0x3FA54E4F934AACFD, double 0x3FA2D60A732DBC9C, double 0x3FA149F0C046EAC7, double 0x3FA053A56DBA1FBA, double 0x3F9F7FACE3343992], [12 x double] [double 0x3FF072F2B6F1E601, double 0xBC92DCBB05419970, double 0x3FC8D2397127AEBA, double 0x3C6EAD0C497955FB, double 0x3FB9F68DF88DA518, double 0x3FB21EE26A5900D7, double 0x3FAD08E7081B53A9, double 0x3FA938DD661713F7, double 0x3FA71B9F299B72E6, double 0x3FA5FBC7D2450527, double 0x3FA58573247EC325, double 0x3FA585A174A6A4CE], [12 x double] [double 0x3FF08C2F1D638E4C, double 0x3C7B47C159534A3D, double 0x3FC9A8F592078624, double 0xBC6EA339145B65CD, double 0x3FBBC04165B57AAB, double 0x3FB410DF5F58441D, double 0x3FB0AB6BDF5F8F70, double 0x3FAE0B92EEA1FCE1, double 0x3FAC9094E443A971, double 0x3FAC34651D64BC74, double 0x3FACAA008D1AF080, double 0x3FADC165BC0C4FC5], [12 x double] [double 0x3FF0A649A73E61F2, double 0x3C874AC0D817E9C7, double 0x3FCA8EC30DC93890, double 0xBC48AB1C0EEF300C, double 0x3FBDBC11EA95061B, double 0x3FB64E371D661328, double 0x3FB33E0023B3D895, double 0x3FB2042269C243CE, double 0x3FB1CCE74BDA2230, double 0x3FB244D425572CE9, double 0x3FB34D475C7F1E3E, double 0x3FB4D4E653082AD3], [12 x double] [double 0x3FF0C152382D7366, double 0xBC9EE6913347C2A6, double 0x3FCB8550D62BFB6D, double 0xBC6D10AEC3F116D5, double 0x3FBFF1BDE0FA3CA0, double 0x3FB8E5F3AB69F6A4, double 0x3FB656BE8B6527CE, double 0x3FB5C39755DC041A, double 0x3FB661E6EBD40599, double 0x3FB7EA3DDDEE2A4F, double 0x3FBA4F439ABB4869, double 0x3FBD9181C0FDA658]], align 16
@_ZN13bucle_libm_rt13asin_internalL16ASIN_COEFFS_F128E = internal constant [17 x [16 x %"struct.bucle_libm_rt::fputil::DyadicFloat"]] [[16 x %"struct.bucle_libm_rt::fputil::DyadicFloat"] [%"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -127, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 0, i64 -9223372036854775808] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -130, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6148914691236517205, i64 -6148914691236517206] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -131, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -7378697629483820646, i64 -7378697629483820647] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -132, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 7905747460161236407, i64 -5270498306774157605] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -133, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -8198552921648689607, i64 -512409557603043101] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -133, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 8384883669867978007, i64 -5240552293667486255] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -133, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 7094901566811366006, i64 -8203479936625641945] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -134, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -3689348814741910323, i64 -1959966557831639860] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -134, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -4340410370284600380, i64 -4808784731531131965] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -134, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -4854406335186724109, i64 -6922269658827787642] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -134, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -7027331075698876806, i64 -8541183921870702105] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -7218291159277650632, i64 -1180530528409422626] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -5165088340638674452, i64 -3223699131269937890] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -7515340178177965473, i64 -4893463320113029424] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -1272189246462727698, i64 -6278835613891984279] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -1190112520884487201, i64 -7443291369723988035] } } }], [16 x %"struct.bucle_libm_rt::fputil::DyadicFloat"] [%"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -127, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 4234431653166383577, i64 -9199182366228025249] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -130, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -8285225707418292709, i64 -5973529116629195735] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -131, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -436394846303432117, i64 -7063183345245376745] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -132, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 1442526202842937664, i64 -4693529984119732753] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -132, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -5474422210110263972, i64 -8944389095542494590] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -133, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -1342765089367718618, i64 -4236481654274466538] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -133, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -3565683229429238978, i64 -7253334848735453729] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -134, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 2816298432762523462, i64 -149222310970978905] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -134, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 300700538948673259, i64 -3073662919846564184] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -134, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6822648773055483743, i64 -5251914416685185400] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -134, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 4105073283468739002, i64 -6926949769215929740] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -134, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 1973160711862908999, i64 -8248512766587558239] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 7530297937363304335, i64 -180117318574996075] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 3479176485023048525, i64 -1926901097125105989] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -8606148939285437310, i64 -3378064280563374495] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -7636388811090765144, i64 -4604295095787734005] } } }], [16 x %"struct.bucle_libm_rt::fputil::DyadicFloat"] [%"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -127, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 4797230925195681097, i64 -9174645261493281263] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -130, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 1145571387760562238, i64 -5793105905616399036] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -131, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -484291243947944506, i64 -6733744590296613371] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -132, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 4137797251616670251, i64 -4081849544110460643] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -132, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 5820265810955684706, i64 -8368177798211541388] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -133, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -4806531488121299156, i64 -3138501314284922218] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -133, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -1870801389130015897, i64 -6197956023026408221] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -133, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -2135693052033904800, i64 -8276440085515029358] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -134, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 3390008433796997529, i64 -1084881024866209853] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -134, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 1828785334780179250, i64 -3306975851930121843] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -134, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 1817893859794032007, i64 -5017479946779057177] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -134, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -7994317745307889164, i64 -6367673261333905595] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -134, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 5821272862162919127, i64 -7455539400098249628] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -134, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 2721780735448161916, i64 -8347084298006233815] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -134, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -5107000270702380405, i64 -9086083404245776448] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 8591063641496016978, i64 -972747793745639576] } } }], [16 x %"struct.bucle_libm_rt::fputil::DyadicFloat"] [%"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -127, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6088359392356786857, i64 -9149750666830567902] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -130, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -8489515582900846797, i64 -5607420972298808492] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -131, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 2628756268549486116, i64 -6389536833126195369] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -132, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -2531736883055955579, i64 -3432774238387663592] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -132, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -8865461271421732780, i64 -7747073859130077712] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -133, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 3974329181160094611, i64 -1936121846948956440] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -133, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 1760758958159943343, i64 -5023724344975846677] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -133, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6104500205805401129, i64 -7121594767474506079] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -133, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -2223100733146699546, i64 -8623558602488389562] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -134, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 8295721766040693138, i64 -1036786063843431271] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -134, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -3003618245284669130, i64 -2752682723240972048] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -134, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6478981909843694849, i64 -4100754604953302689] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -134, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 553581242019017633, i64 -5180032416621646146] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -134, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 7605809572684699817, i64 -6057311688227999062] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -134, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 8151737631902537541, i64 -6777408245711920724] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -134, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 4799222365784887697, i64 -7376412160180633839] } } }], [16 x %"struct.bucle_libm_rt::fputil::DyadicFloat"] [%"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -127, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -1707196927744860675, i64 -9124488075538437902] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -130, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 1656867421634216817, i64 -5416236528586537766] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -131, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 7378072456315318346, i64 -6029649728355595163] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -132, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 4800452516639980481, i64 -2743366159621682261] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -132, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -8676916381928658872, i64 -7076772344144139404] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -133, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 9193010559178090626, i64 -617484511845352446] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -133, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 2105572971731250168, i64 -3714994682372682737] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -133, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 5771803065643251789, i64 -5813449751822039813] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -133, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -2197696621110894036, i64 -7308492612696416743] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -133, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 3759906798212862971, i64 -8413507227396208145] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -134, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -7914658892332304380, i64 -58950241925849992] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -134, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -5719196340421449638, i64 -1360168159490199103] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -134, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 8707598706502671384, i64 -2383794679185580496] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -134, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6454025512556207875, i64 -3197208673941607428] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -134, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 770767712474344976, i64 -3843607319580789681] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -134, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 1215279453904355199, i64 -4364072958406950449] } } }], [16 x %"struct.bucle_libm_rt::fputil::DyadicFloat"] [%"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -127, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 576842817313605872, i64 -9098846502236392227] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -130, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6359143933238002378, i64 -5219300007421280815] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -131, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -2640298560161733041, i64 -5653100803684198314] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -132, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 5335307644040577581, i64 -2010403247753533285] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -132, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 9122016654357919056, i64 -6352475051085732887] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -132, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -1809909940947110223, i64 -8807949908484437669] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -133, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6452045418249596396, i64 -2253753862375086357] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -133, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -4061140420420381703, i64 -4328602778645927860] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -133, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -7022602999736229554, i64 -5790937721687105695] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -133, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -8493848409159499000, i64 -6855164462344653030] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -133, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 8266645350817953139, i64 -7646281433085634207] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -133, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 189016479669324587, i64 -8241618588999331527] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -133, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 7737358447380945465, i64 -8691312818434627212] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -133, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -7139982783780449095, i64 -9029118298852422054] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -134, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 4784467855041011980, i64 -106291493570690986] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -134, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 1295623052993162163, i64 -460661852510161242] } } }], [16 x %"struct.bucle_libm_rt::fputil::DyadicFloat"] [%"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -127, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 1573765174919374834, i64 -9072814452864321992] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -130, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 8080795441084723867, i64 -5016342881821202108] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -131, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -3611041348508373821, i64 -5258828423214281148] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -132, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 530762675100835038, i64 -1230346444337530717] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -132, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 2097200906299512561, i64 -5568824419603856781] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -132, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 961072123214329931, i64 -8011315351997392139] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -133, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 1686712791565474991, i64 -619213799119787082] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -133, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -60668445300864005, i64 -2639595639265293284] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -133, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 8986521495447043061, i64 -4035491521291689317] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -133, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -1074297459071230846, i64 -5021954249613230529] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -133, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -5488609493977213491, i64 -5724235580316958348] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -133, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 2799570012748887342, i64 -6219635792752755131] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -133, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 1465551790955089382, i64 -6558047024786240129] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -133, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 2505296099546258522, i64 -6772805034416787911] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -133, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 3827217393810569511, i64 -6883931627646761163] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -133, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6007871311308175546, i64 -6912793598425396653] } } }], [16 x %"struct.bucle_libm_rt::fputil::DyadicFloat"] [%"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -127, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 799955160938135358, i64 -9046379892263984083] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -130, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -1262878063707284920, i64 -4807079367702193366] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -131, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -4321184097282373014, i64 -4845683930161999913] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -132, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 7844886172316586749, i64 -399302406417827561] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -132, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 376005450581968812, i64 -4719827255039409210] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -132, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -5418797386544959247, i64 -7133537381532553067] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -132, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 3691854117394935155, i64 -8617035075737626587] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -133, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -2796412915723542275, i64 -714124279694269342] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -133, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 40596170398412089, i64 -1999795468381071739] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -133, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6240667580689709404, i64 -2859382606842857870] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -133, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -3725142631044778048, i64 -3417675744606263570] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -133, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 308992197322098430, i64 -3751159553249445799] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -133, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -3386173232041494657, i64 -3908612426821220500] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -133, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -9174088077143556530, i64 -3921987479599826983] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -133, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 4752232604807909013, i64 -3808723319055483318] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -133, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 1610297512459731297, i64 -3590064154715987196] } } }], [16 x %"struct.bucle_libm_rt::fputil::DyadicFloat"] [%"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -127, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 2765902846838201479, i64 -9019530209102440691] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -130, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -8274053810446077131, i64 -4591204996799862864] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -131, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -5072077567208957606, i64 -4412422857004537586] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -131, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -4738855349154364062, i64 -8979862581483199977] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -132, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -1907565546570094364, i64 -3798766483554981462] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -132, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -3973278851681922332, i64 -6164727937763662243] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -132, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -2636732443458932743, i64 -7588472588214726034] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -132, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 7199872166002179764, i64 -8480410784453848526] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -132, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -8143616355975937446, i64 -9039877890915375386] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -133, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -5372230795082563448, i64 -300913974576570711] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -133, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -4891375265823094595, i64 -640852066540580634] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -133, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -7513608847414825206, i64 -727071897035280577] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -133, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 8311251072381242047, i64 -605626156708217478] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -133, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6598084461483342303, i64 -305256130483597979] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -132, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 1691099260695781248, i64 -9142687728473136034] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -132, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 7454598035661877928, i64 -8835616579485134609] } } }], [16 x %"struct.bucle_libm_rt::fputil::DyadicFloat"] [%"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -127, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -2200219366800797274, i64 -8992252177868888721] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -130, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 3703213300008958228, i64 -4368395044133823445] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -131, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 4313719167567202772, i64 -3957695073538490177] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -131, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -2219628461719591102, i64 -8506695729458799264] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -132, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6359705395805604963, i64 -2798098805011027695] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -132, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 5219390470177407871, i64 -5093588249032993903] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -132, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 8140373369764330094, i64 -6431077486096907209] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -132, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6512444807424496077, i64 -7220553566225110657] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -132, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -1284263363475272763, i64 -7660337435076026524] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -132, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -8131906296030124753, i64 -7855885113769340575] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -132, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 4617819274204783065, i64 -7866794990912047331] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -132, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -8489457058652609937, i64 -7727829117181749821] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -132, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -1708701500457545324, i64 -7459213810413438369] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -132, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -8946984901538242825, i64 -7072048375186987347] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -132, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6830092363538251554, i64 -6568026243054096684] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -132, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -8491961911150104354, i64 -5953711483713694079] } } }], [16 x %"struct.bucle_libm_rt::fputil::DyadicFloat"] [%"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -127, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 7538840838449788892, i64 -8964531917643840092] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -130, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6806857501148648379, i64 -4138302792274684971] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -131, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -7285226341887861304, i64 -3480033722614889684] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -131, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 2372755655310456939, i64 -8000904966736263120] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -132, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -3008985791166813760, i64 -1709335682460033929] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -132, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -1431873714054933686, i64 -3907177032438335939] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -132, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 3468860009351645743, i64 -5125946827062072429] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -132, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -7635391465590217303, i64 -5774106664594488432] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -132, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -5571896235780192177, i64 -6047677997009164234] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -132, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -5647191399913331775, i64 -6049108377922498538] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -132, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -264386711834082480, i64 -5834281405715725009] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -132, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -895653909755393767, i64 -5433496950669010389] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -132, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 2884071559711621040, i64 -4861697665876351936] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -132, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 5001773184821085075, i64 -4123774918911056493] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -132, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -2486951405465064713, i64 -3213124234427938454] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -132, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 4041209632971342438, i64 -2129614888461670808] } } }], [16 x %"struct.bucle_libm_rt::fputil::DyadicFloat"] [%"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -127, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 2345408073733455737, i64 -8936354847302554636] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -130, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 4263268074986028520, i64 -3900557612140909813] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -131, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -1043430157177116304, i64 -2977842768843288013] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -131, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 1812662469244250904, i64 -7459590761823066846] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -132, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 3338099699279152164, i64 -522904583947417175] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -132, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -4246300380307603075, i64 -2590635387722310085] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -132, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 1412399354768349217, i64 -3650981581086424408] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -132, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 7237057307761463621, i64 -4109219927950529565] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -132, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 8020942951592360050, i64 -4157086285067851535] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -132, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6423487228926374386, i64 -3891631598052892892] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -132, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -222029284819530793, i64 -3362147064182927429] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -132, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 4268362243922570711, i64 -2590999877602795630] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -132, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -1889889738506889567, i64 -1583662315571276464] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -132, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 2885277788514717959, i64 -333767099671605406] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -131, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 2460842807803522448, i64 -8633368042768752035] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -131, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 5057843108163878376, i64 -7737689497543332105] } } }], [16 x %"struct.bucle_libm_rt::fputil::DyadicFloat"] [%"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -127, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 4470608344266476932, i64 -8907705636772224806] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -130, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -7431655634202340848, i64 -3654762837102748629] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -131, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -5150370963754118404, i64 -2449382956551806324] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -131, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -7405665035165800385, i64 -6879535425856144525] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -131, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -1988817858783673431, i64 -8837365411812590221] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -132, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -3678946253524330175, i64 -1126859278015143332] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -132, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -1122828601617692719, i64 -1980271839072251351] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -132, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -4670504372289636661, i64 -2187856949078781396] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -132, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -7919353178535645344, i64 -1934049124505051110] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -132, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -1649335634236462356, i64 -1306794398907706257] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -132, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6234038260603133825, i64 -344226703395400353] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -131, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 8953897553358578482, i64 -8750951867596833649] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -131, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -3637524395230936304, i64 -7937709346831452167] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -131, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 3997660159218607046, i64 -6942685623612620718] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -131, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -1426542711681062974, i64 -5742407294851569346] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -131, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 8925253574794565700, i64 -4317096007489021845] } } }], [16 x %"struct.bucle_libm_rt::fputil::DyadicFloat"] [%"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -127, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -4767082425449169541, i64 -8878568153913778234] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -130, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -3787831964139516369, i64 -3400493403725891515] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -131, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 8372203005253577028, i64 -1892755938807321910] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -131, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6858692814210637826, i64 -6257161275255454197] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -131, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 2216980049501996005, i64 -8129535520764375444] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -131, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -8749169569164710132, i64 -8971426214184422378] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -132, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -5199675830325028863, i64 -83348852511008498] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -131, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 4340426950697584140, i64 -9205592934430289220] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -131, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -7628077848488572100, i64 -8879376588212652572] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -131, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -8922229475397558084, i64 -8322982987214257962] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -131, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 255094689092296629, i64 -7546335897200377135] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -131, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6121063867840813288, i64 -6542584053062149426] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -131, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -7959643795544543294, i64 -5292440993269614882] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -131, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -1021356933451946912, i64 -3765871571521315250] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -131, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -3145123011131140053, i64 -1917226835833177843] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -130, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 3054791696550376025, i64 -9075137477855518013] } } }], [16 x %"struct.bucle_libm_rt::fputil::DyadicFloat"] [%"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -127, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6049036343697978613, i64 -8848925406543244940] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -130, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6404250033849425468, i64 -3137293228453888198] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -131, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 542709045575121772, i64 -1305886298175641477] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -131, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -8567961457515104299, i64 -5588482342317890578] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -131, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 2894635930566558033, i64 -7354376964916664611] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -131, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 4227747259853008115, i64 -8061140632242718233] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -131, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -8026456381701142113, i64 -8185507883109206710] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -131, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -4620104466614278226, i64 -7915459587034229257] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -131, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 4927109527534665866, i64 -7328067992284586598] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -131, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -1748572431949115013, i64 -6448250888207017700] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -131, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -9179094742705849830, i64 -5271291594525324506] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -131, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 9161411460883178632, i64 -3772023723549787091] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -131, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 3765410090586598302, i64 -1908279497748956439] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -130, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 2309665604849400145, i64 -9034097490761735573] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -130, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 7550861721290581635, i64 -7637426171139159930] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -130, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -2807809985701784901, i64 -5945569155360156451] } } }], [16 x %"struct.bucle_libm_rt::fputil::DyadicFloat"] [%"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -127, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 2917695295277012830, i64 -8818759479043172102] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -130, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 7477415227551493633, i64 -2864672284791182422] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -131, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6136057253855563480, i64 -686501130694872021] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -131, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -4863985096225387901, i64 -4869048485783138427] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -131, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 1941706948356000601, i64 -6503970008516236525] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -131, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -5452843788877383792, i64 -7042687827181550748] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -131, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -867272456318781914, i64 -6953625874715249995] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -131, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 3505235151153390865, i64 -6413836995505929023] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -131, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -4839478711763232451, i64 -5486281904962039117] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -131, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 5256055482866020604, i64 -4177814081704611174] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -131, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 7962149857194265481, i64 -2460683754884414206] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -131, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 1666829289930052588, i64 -280405225506003609] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -130, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -436974430776932758, i64 -8002127835917719582] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -130, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 1571279723768708217, i64 -6316344797077591744] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -130, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -2846611315752412065, i64 -4233073862046110732] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -130, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 3179343710964511887, i64 -1673915483599710498] } } }], [16 x %"struct.bucle_libm_rt::fputil::DyadicFloat"] [%"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -127, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 3303837860846463115, i64 -8788051462940054493] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -130, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -1574146757928591543, i64 -2582103339968011171] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -131, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -5554930971897561506, i64 -32106805456464681] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -131, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 2367647535548219251, i64 -4093880520751621661] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -131, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 801925550056182095, i64 -5569276692005456675] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -131, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 5595820347504339511, i64 -5900636151924566939] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -131, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6544081528243735927, i64 -5544149291001435635] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -131, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -2583691065885384620, i64 -4660677508995221347] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -131, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 8041666184299398935, i64 -3292004477765110489] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -131, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 3952417204255343414, i64 -1417438976585027845] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -130, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -1236174771980914247, i64 -8710115734819244964] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -130, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 2448353849096285054, i64 -7153030916283730703] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -130, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 1275130978940881029, i64 -5191059650785954689] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -130, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -8931210072561156416, i64 -2732210786072274026] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -129, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -5562770236653197812, i64 -9048837093319891438] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -129, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -913877181046665584, i64 -7126451037441979740] } } }]], align 16
@_ZN13bucle_libm_rt13asin_internalL7PI_F128E = internal unnamed_addr constant %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -126, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -4267615245585081135, i64 -3958705157555305932] } } }, align 8
@_ZN13bucle_libm_rt13atan_internalL6ATAN_IE = internal unnamed_addr constant [65 x %"struct.bucle_libm_rt::NumberPair"] [%"struct.bucle_libm_rt::NumberPair" zeroinitializer, %"struct.bucle_libm_rt::NumberPair" { double 0xBC2220C39D4DFF50, double 0x3F8FFF555BBB729B }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC35EC431444912C, double 0x3F9FFD55BBA97625 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC086EF8F794F105, double 0x3FA7FB818430DA2A }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC3C934D86D23F1D, double 0x3FAFF55BB72CFDEA }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C5AC4CE285DF847, double 0x3FB3F59F0E7C559D }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC5CFB654C0C3D98, double 0x3FB7EE182602F10F }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C5F7B8F29A05987, double 0x3FBBE39EBE6F07C3 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC4CD37686760C17, double 0x3FBFD5BA9AAC2F6E }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC4B485914DACF8C, double 0x3FC1E1FAFB043727 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C661A3B0CE9281B, double 0x3FC3D6EEE8C6626C }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC5054AB2C010F3D, double 0x3FC5C9811E3EC26A }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C5347B0B4F881CA, double 0x3FC7B97B4BCE5B02 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C4CF601E7B4348E, double 0x3FC9A6A8E96C8626 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C217B10D2E0E5AB, double 0x3FCB90D7529260A2 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C6C648D1534597E, double 0x3FCD77D5DF205736 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C68AB6E3CF7AFBD, double 0x3FCF5B75F92C80DD }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C762E47390CB865, double 0x3FD09DC597D86362 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C630CA4748B1BF9, double 0x3FD18BF5A30BF178 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC7077CDD36DFC81, double 0x3FD278372057EF46 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC6963A544B672D8, double 0x3FD362773707EBCC }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC75D5E43C55B3BA, double 0x3FD44AA436C2AF0A }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC62566480884082, double 0x3FD530AD9951CD4A }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC7A725715711F00, double 0x3FD614840309CFE2 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC7C63AAE6F6E918, double 0x3FD6F61941E4DEF1 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C769C885C2B249A, double 0x3FD7D5604B63B3F7 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C7B6D0BA3748FA8, double 0x3FD8B24D394A1B25 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C79E6C988FD0A77, double 0x3FD98CD5454D6B18 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC724DEC1B50B7FF, double 0x3FDA64EEC3CC23FD }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C7AE187B1CA5040, double 0x3FDB3A911DA65C6C }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC7CC1CE70934C34, double 0x3FDC0DB4C94EC9F0 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC7A2CFA4418F1AD, double 0x3FDCDE53432C1351 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C7A2B7F222F65E2, double 0x3FDDAC670561BB4F }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C70E53DC1BF3435, double 0x3FDE77EB7F175A34 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC6A3992DC382A23, double 0x3FDF40DD0B541418 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC8B32C949C9D593, double 0x3FE0039C73C1A40C }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC7D5B495F6349E6, double 0x3FE0657E94DB30D0 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C5974FA13B5404F, double 0x3FE0C6145B5B43DA }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC52BDAEE1C0EE35, double 0x3FE1255D9BFBD2A9 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C8C621CEC00C301, double 0x3FE1835A88BE7C13 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC5928DF287A668F, double 0x3FE1E00BABDEFEB4 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C6C421C9F38224E, double 0x3FE23B71E2CC9E6A }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC709E73B0C6C087, double 0x3FE2958E59308E31 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C8C5D5E9FF0CF8D, double 0x3FE2EE628406CBCA }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C81021137C71102, double 0x3FE345F01CCE37BB }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC82304331D8BF46, double 0x3FE39C391CD4171A }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C7ECF8B492644F0, double 0x3FE3F13FB89E96F4 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC7F76D0163F79C8, double 0x3FE445065B795B56 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C72419A87F2A458, double 0x3FE4978FA3269EE1 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C84A33DBEB3796C, double 0x3FE4E8DE5BB6EC04 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC81BB74ABDA520C, double 0x3FE538F57B89061F }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC75E5C9D8C5A950, double 0x3FE587D81F732FBB }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C60028E4BC5E7CA, double 0x3FE5D58987169B18 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC62B785350EE8C1, double 0x3FE6220D115D7B8E }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC76EA6FEBE8BBBA, double 0x3FE66D663923E087 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC8A80386188C50E, double 0x3FE6B798920B3D99 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC78C34D25AADEF6, double 0x3FE700A7C5784634 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C47B2A6165884A1, double 0x3FE748978FBA8E0F }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C8406A089803740, double 0x3FE78F6BBD5D315E }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C8560821E2F3AA9, double 0x3FE7D528289FA093 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC7BF76229D3B917, double 0x3FE819D0B7158A4D }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C66B66E7FC8B8C3, double 0x3FE85D69576CC2C5 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC855B9A5E177A1B, double 0x3FE89FF5FF57F1F8 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC7EC182AB042F61, double 0x3FE8E17AA99CC05E }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C81A62633145C07, double 0x3FE921FB54442D18 }], align 16
@_ZN13bucle_libm_rtL9EXP2_MID2E = internal unnamed_addr constant [64 x %"struct.bucle_libm_rt::fputil::TripleDouble"] [%"struct.bucle_libm_rt::fputil::TripleDouble" { double 0.000000e+00, double 0.000000e+00, double 1.000000e+00 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x39339726694630E3, double 0x3C9AE8E38C59C72A, double 0x3FF000B175EFFDC7 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x38FE5E06DDD31156, double 0xBC57B5D0D58EA8F4, double 0x3FF00162F3904052 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x3905A0768B51F609, double 0x3C94115CB6B16A8E, double 0x3FF0021478E11CE6 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x390D008403605217, double 0xBC8D7C96F201BB2F, double 0x3FF002C605E2E8CF }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x39289BC16F765708, double 0x3C984711D4C35E9F, double 0x3FF003779A95F959 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0xB924535B7F8C1E2D, double 0xBC80484245243777, double 0x3FF0042936FAA3D8 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0xB938BA92F6B25456, double 0xBC94B237DA2025F9, double 0x3FF004DADB113DA0 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0xB8E30C72E81F4294, double 0xBC75E00E62D6B30D, double 0x3FF0058C86DA1C0A }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0xB9134A5384E6F0B9, double 0x3C9A1D6CEDBB9481, double 0x3FF0063E3A559473 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x393F8D0580865D2E, double 0xBC94ACF197A00142, double 0x3FF006EFF583FC3D }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0xB90002BCB3AE9A99, double 0xBC6EAF2EA42391A5, double 0x3FF007A1B865A8CA }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x390C3C5AEDEE9851, double 0x3C7DA93F90835F75, double 0x3FF0085382FAEF83 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x3927217851D1EC6E, double 0xBC86A79084AB093C, double 0x3FF00905554425D4 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0xB9180CBCA335A7C3, double 0x3C986364F8FBE8F8, double 0x3FF009B72F41A12B }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0xB91706BD4EB22595, double 0xBC882E8E14E3110E, double 0x3FF00A6910F3B6FD }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0xB90B55DD523F3C08, double 0xBC84F6B2A7609F71, double 0x3FF00B1AFA5ABCBF }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x39190A1E207CCED1, double 0xBC7E1A258EA8F71B, double 0x3FF00BCCEB7707EC }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x39178D0472DB37C5, double 0x3C74362CA5BC26F1, double 0x3FF00C7EE448EE02 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0xB92BCD4DB3CB52FE, double 0x3C9095A56C919D02, double 0x3FF00D30E4D0C483 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0xB8FCF1B131575EC2, double 0xBC6406AC4E81A645, double 0x3FF00DE2ED0EE0F5 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0xB8F6AAA1FA7FF913, double 0x3C9B5A6902767E09, double 0x3FF00E94FD0398E0 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x39168F236DFF3218, double 0xBC991B2060859321, double 0x3FF00F4714AF41D3 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0xB92E8BB58067E60A, double 0x3C8427068AB22306, double 0x3FF00FF93412315C }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x393D4CD5E1D71FDF, double 0x3C9C1D0660524E08, double 0x3FF010AB5B2CBD11 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x393E4ECF350EBE88, double 0xBC9E7BDFB3204BE8, double 0x3FF0115D89FF3A8B }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x3926A2AA2C89C4F8, double 0x3C8843AA8B9CBBC6, double 0x3FF0120FC089FF63 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x3911CA368A20ED05, double 0xBC734104EE7EDAE9, double 0x3FF012C1FECD613B }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x38DEDB1095D925CF, double 0xBC72B6AEB6176892, double 0x3FF0137444C9B5B5 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0xB90488C78EDED75F, double 0x3C7A8CD33B8A1BB3, double 0x3FF01426927F5278 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0xB8E7480F5EA1B3C9, double 0x3C72EDC08E5DA99A, double 0x3FF014D8E7EE8D2F }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0xB90AE45989A04DD5, double 0x3C857BA2DC7E0C73, double 0x3FF0158B4517BB88 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x392BF48007D80987, double 0x3C9B61299AB8CDB7, double 0x3FF0163DA9FB3335 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x3921AA91A059292C, double 0xBC990565902C5F44, double 0x3FF016F0169949ED }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x391B6663292855F5, double 0x3C870FC41C5C2D53, double 0x3FF017A28AF25567 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x393E7FBCA6793D94, double 0x3C94B9A6E145D76C, double 0x3FF018550706AB62 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0xB915B9F5C7DE3B93, double 0xBC7008EFF5142BF9, double 0x3FF019078AD6A19F }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x3914638BF2F6ACAB, double 0xBC977669F033C7DE, double 0x3FF019BA16628DE2 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0xB92AB237B9A069C5, double 0xBC909BB78EEEAD0A, double 0x3FF01A6CA9AAC5F3 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x3933AB358BE97CEF, double 0x3C9371231477ECE5, double 0x3FF01B1F44AF9F9E }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0xB914027B2294BB64, double 0x3C75E7626621EB5B, double 0x3FF01BD1E77170B4 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x390656394426C990, double 0xBC9BC72B100828A5, double 0x3FF01C8491F08F08 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x390BF9785189BDD8, double 0xBC6CE39CBBAB8BBE, double 0x3FF01D37442D5070 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x3927C12F86114FE3, double 0x3C816996709DA2E2, double 0x3FF01DE9FE280AC8 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0xB92653D5D24B5D28, double 0xBC8C11F5239BF535, double 0x3FF01E9CBFE113EF }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x39204A0CDC1D86D7, double 0x3C8E1D4EB5EDC6B3, double 0x3FF01F4F8958C1C6 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x392C678C46149782, double 0xBC9AFB99946EE3F0, double 0x3FF020025A8F6A35 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x39348524E1E9DF70, double 0xBC98F06D8A148A32, double 0x3FF020B533856324 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x3929953EA727FF0B, double 0xBC82BF310FC54EB6, double 0x3FF02168143B0281 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0xB93CCFBBEC22D28E, double 0xBC9C95A035EB4175, double 0x3FF0221AFCB09E3E }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x3939E2BB6E181DE1, double 0xBC9491793E46834D, double 0x3FF022CDECE68C4F }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x391F17609AE29308, double 0xBC73E8D0D9C49091, double 0x3FF02380E4DD22AD }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0xB91C7DC2C476BFB8, double 0xBC9314AA16278AA3, double 0x3FF02433E494B755 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0xB92FAB994971D4A3, double 0x3C848DAF888E9651, double 0x3FF024E6EC0DA046 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x392848B62CBDD0AF, double 0x3C856DC8046821F4, double 0x3FF02599FB483385 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0xB92BF603BA715D0C, double 0x3C945B42356B9D47, double 0x3FF0264D1244C719 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x39189434E751E1AA, double 0xBC7082EF51B61D7E, double 0x3FF027003103B10E }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0xB9103B54FD64E8AC, double 0x3C72106ED0920A34, double 0x3FF027B357854772 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x3927785EA0ACC486, double 0xBC9FD4CF26EA5D0F, double 0x3FF0286685C9E059 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0xB92CE447FDB35FF9, double 0xBC909F8775E78084, double 0x3FF02919BBD1D1D8 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x38F5B884AAB5642A, double 0x3C564CBBA902CA27, double 0x3FF029CCF99D720A }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0xB93CFB3E46D7C1C0, double 0x3C94383EF231D207, double 0x3FF02A803F2D170D }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0xB8F0D40CEE4B81AF, double 0x3C94A47A505B3A47, double 0x3FF02B338C811703 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x3926AE7D36D7C1F7, double 0x3C9E47120223467F, double 0x3FF02BE6E199C811 }], align 16
@_ZZN13bucle_libm_rt6fputil7generic15quick_get_roundEvE1x = internal global float 0x3E70000000000000, align 4
@__const._ZN13bucle_libm_rt12_GLOBAL__N_116poly_approx_f128ERKNS_6fputil11DyadicFloatILy128EEE.COEFFS_128 = private unnamed_addr constant [8 x %"struct.bucle_libm_rt::fputil::DyadicFloat"] [%"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -127, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 0, i64 -9223372036854775808] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -127, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 0, i64 -9223372036854775808] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 0, i64 -9223372036854775808] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -130, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6148914691236517205, i64 -6148914691236517206] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -132, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6148914691236517205, i64 -6148914691236517206] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -134, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -8608480567731124087, i64 -8608480567731124088] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -137, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6968769983401386166, i64 -5329059399071648245] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -140, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 58561092297490640, i64 -3455104445551947763] } } }], align 16
@_ZN13bucle_libm_rt25common_constants_internalL8LOG_R_DDE = internal unnamed_addr constant [128 x %"struct.bucle_libm_rt::NumberPair"] [%"struct.bucle_libm_rt::NumberPair" zeroinitializer, %"struct.bucle_libm_rt::NumberPair" { double 0xBD10C76B999D2BE8, double 0x3F80101575890000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD23DC5B06E2F7D2, double 0x3F90205658938000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD2AA0BA325A0C34, double 0x3F98492528C90000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D0111C05CF1D753, double 0x3FA0415D89E74000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD2C167375BDFD28, double 0x3FA466AED42E0000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD197995D05A267D, double 0x3FA894AA149FC000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD1A68F247D82807, double 0x3FACCB73CDDDC000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD17E5DD7009902C, double 0x3FB08598B59E4000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD25325D560D9E9B, double 0x3FB1973BD1466000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D2CC85EA5DB4ED7, double 0x3FB3BDF5A7D1E000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD2C69063C5D1D1E, double 0x3FB5E95A4D97A000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3CEC1E8DA99DED32, double 0x3FB700D30AEAC000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D23115C3ABD47DA, double 0x3FB9335E5D594000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD1390802BF768E5, double 0x3FBB6AC88DAD6000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D2646D1C65AACD3, double 0x3FBC885801BC4000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD2DC068AFE645E0, double 0x3FBEC739830A2000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD2534D64FA10AFD, double 0x3FBFE89139DBE000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D21EF78CE2D07F2, double 0x3FC1178E8227E000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D2CA78E44389934, double 0x3FC1AA2B7E23F000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D039D6CCB81B4A1, double 0x3FC2D1610C868000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3CC62FA8234B7289, double 0x3FC365FCB0159000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D25837954FDB678, double 0x3FC4913D8333B000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D2633E8E5697DC7, double 0x3FC527E5E4A1B000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D19CF8B2C3C2E78, double 0x3FC6574EBE8C1000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD25118DE59C21E1, double 0x3FC6F0128B757000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D1E0DDB9A631E83, double 0x3FC823C16551A000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD073D54AAE92CD1, double 0x3FC8BEAFEB390000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D07F22858A0FF6F, double 0x3FC95A5ADCF70000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD28724350562169, double 0x3FCA93ED3C8AE000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD0C358D4EACE1AA, double 0x3FCB31D8575BD000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD2D4BC4595412B6, double 0x3FCBD087383BE000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD084A7E75B6F6E4, double 0x3FCD1037F2656000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD2AFF2AF715B035, double 0x3FCDB13DB0D49000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3CC212276041F430, double 0x3FCE530EFFE71000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBCCA211565BB8E11, double 0x3FCEF5ADE4DD0000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D1BCBECCA0CDF30, double 0x3FCF991C6CB3B000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3CF89CDB16ED4E91, double 0x3FD07138604D5800 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D27188B163CEAE9, double 0x3FD0C42D67616000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD2C210E63A5F01C, double 0x3FD1178E8227E800 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D2B9ACDF7A51681, double 0x3FD16B5CCBACF800 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D2CA6ED5147BDB7, double 0x3FD1BF99635A6800 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D2C93C1DF5BB3B6, double 0x3FD269621134D800 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D2A9CFA4A5004F4, double 0x3FD2BEF07CDC9000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD28E27AD3213CB8, double 0x3FD314F1E1D36000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D116ECDB0F177C8, double 0x3FD36B6776BE1000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D183B54B606BD5C, double 0x3FD3C25277333000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D08E436EC90E09D, double 0x3FD419B423D5E800 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD2F27CE0967D675, double 0x3FD4718DC271C800 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD2E20891B0AD8A4, double 0x3FD4C9E09E173000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D2EBE708164C759, double 0x3FD522AE0738A000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D1FADEDEE5D40EF, double 0x3FD57BF753C8D000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD0A0B2A08A465DC, double 0x3FD5D5BDDF596000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD2DB623E731AE00, double 0x3FD630030B3AB000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D20A0D32756EBA0, double 0x3FD68AC83E9C6800 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D1721657C222D87, double 0x3FD6E60EE6AF1800 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D2D8B0949DC60B3, double 0x3FD741D876C67800 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D29EC7D2EFD1778, double 0x3FD79E26687CF800 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD272090C812566A, double 0x3FD7FAFA3BD81800 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D2FD56F3333778A, double 0x3FD85855776DC800 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD205AE1E5E70470, double 0x3FD8B639A88B3000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD1766B52EE6307D, double 0x3FD914A8635BF800 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD152313A502D9F0, double 0x3FD973A343135800 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD26279E10D0C0B0, double 0x3FD9D32BEA15F000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D23C6457F9D79F5, double 0x3FDA33440224F800 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D23C6457F9D79F5, double 0x3FDA33440224F800 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D1E36F2BEA77A5D, double 0x3FDA93ED3C8AD800 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD217CC552774458, double 0x3FDAF5295248D000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D1095252D841995, double 0x3FDB56FA04462800 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D27D85BF40A666D, double 0x3FDBB9611B80E000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D2CEC807FE8E180, double 0x3FDC1C60693FA000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D2CEC807FE8E180, double 0x3FDC1C60693FA000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD29B6DDC15249AE, double 0x3FDC7FF9C7455800 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD0797C33EC7A6B0, double 0x3FDCE42F18064800 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D235BAFE9A767A8, double 0x3FDD490246DEF800 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD1EA42D60DC616A, double 0x3FDDAE75484C9800 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD1326B207322938, double 0x3FDE148A1A272800 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD1326B207322938, double 0x3FDE148A1A272800 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD2465505372BD08, double 0x3FDE7B42C3DDB000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D2F27F45A470251, double 0x3FDEE2A156B41000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D12CDE56F014A8B, double 0x3FDF4AA7EE031800 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D12CDE56F014A8B, double 0x3FDF4AA7EE031800 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D0085FA3C164935, double 0x3FDFB358AF7A4800 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD053BA3B1727B1C, double 0x3FE00E5AE5B20800 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD04C45FE79539E0, double 0x3FE04360BE760400 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD04C45FE79539E0, double 0x3FE04360BE760400 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D26812241EDF5FD, double 0x3FE078BF0533C400 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D1F486B887E7E27, double 0x3FE0AE76E2D05400 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D1F486B887E7E27, double 0x3FE0AE76E2D05400 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D1C299807801742, double 0x3FE0E4898611CC00 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD258647BB9DDCB2, double 0x3FE11AF823C75C00 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD258647BB9DDCB2, double 0x3FE11AF823C75C00 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD2EDD97A293AE49, double 0x3FE151C3F6F29800 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D14CC4EF8AB4650, double 0x3FE188EE40F23C00 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D14CC4EF8AB4650, double 0x3FE188EE40F23C00 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3CCCACDEED70E667, double 0x3FE1C07849AE6000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD2A7242C9FE81D3, double 0x3FE1F8635FC61800 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD2A7242C9FE81D3, double 0x3FE1F8635FC61800 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D12FC066E48667B, double 0x3FE230B0D8BEBC00 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD0B61F105226250, double 0x3FE269621134DC00 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD0B61F105226250, double 0x3FE269621134DC00 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D206D2BE797882D, double 0x3FE2A2786D0EC000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD17A6E507B9DC11, double 0x3FE2DBF557B0E000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD17A6E507B9DC11, double 0x3FE2DBF557B0E000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD274E93C5A0ED9C, double 0x3FE315DA44340800 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD274E93C5A0ED9C, double 0x3FE315DA44340800 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D10B83F9527E6AC, double 0x3FE35028AD9D8C00 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD218B7ABB5569A4, double 0x3FE38AE217197800 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD218B7ABB5569A4, double 0x3FE38AE217197800 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD02B7367CFE13C2, double 0x3FE3C6080C36C000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD02B7367CFE13C2, double 0x3FE3C6080C36C000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD26CE7930F0C74C, double 0x3FE4019C2125CC00 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBCFD984F481051F7, double 0x3FE43D9FF2F92400 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBCFD984F481051F7, double 0x3FE43D9FF2F92400 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD22CB6AF94D60AA, double 0x3FE47A1527E8A400 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD22CB6AF94D60AA, double 0x3FE47A1527E8A400 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3CEF7115ED4C541C, double 0x3FE4B6FD6F970C00 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3CEF7115ED4C541C, double 0x3FE4B6FD6F970C00 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD2E6C516D93B8FB, double 0x3FE4F45A835A5000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD2E6C516D93B8FB, double 0x3FE4F45A835A5000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D05CCC45D257531, double 0x3FE5322E26867800 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D05CCC45D257531, double 0x3FE5322E26867800 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D09980BFF3303DD, double 0x3FE5707A26BB8C00 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D09980BFF3303DD, double 0x3FE5707A26BB8C00 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D2DFA63AC10C9FB, double 0x3FE5AF405C364800 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D2DFA63AC10C9FB, double 0x3FE5AF405C364800 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D2202380CDA46BE, double 0x3FE5EE82AA241800 }, %"struct.bucle_libm_rt::NumberPair" zeroinitializer], align 16
@_ZN13bucle_libm_rt4math12log_internal5LOG_2E = internal constant %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -3899075386890062161, i64 -5660435428506895957] } } }, align 8
@_ZN13bucle_libm_rt4math12log_internal9LOG_TABLEE = internal unnamed_addr constant %"struct.bucle_libm_rt::math::log_range_reduction_internal::LogRR" { [128 x %"struct.bucle_libm_rt::fputil::DyadicFloat"] [%"struct.bucle_libm_rt::fputil::DyadicFloat" zeroinitializer, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -134, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 7362612970628610630, i64 -9187154483422721722] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -133, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -7939702257826804424, i64 -9150554935383672241] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -133, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -2711381652316807747, i64 -4446977775247166372] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -132, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -5052002325698908409, i64 -9076182273989926016] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -132, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 5913251314163108200, i64 -6686307636035498908] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -132, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -4713186291283635187, i64 -4276923601558824536] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -132, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -2260983063556300794, i64 -1847709022835811274] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -131, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 2300459422758559896, i64 -8922539415145794491] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -131, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6356402523244048045, i64 -8306363352571234678] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -131, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -7535301338319107573, i64 -7066238806114754182] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -131, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 1048084757231956174, i64 -5815604604333827097] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -131, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 7667232459316798177, i64 -5186290419997669469] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -131, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -1516271174828931910, i64 -3919553435442330256] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -131, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6336232392779472011, i64 -2641848894671495425] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -131, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 1831473341248883986, i64 -1998824118734480569] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -131, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 4640652098949575488, i64 -704307461904335267] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -131, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -4504773847579192852, i64 -52765774029575002] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -130, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -7180409185724264674, i64 -8593866371507167503] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -130, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -8615049187709633344, i64 -8263722750070665444] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -130, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 7332100232270349444, i64 -7598970719794770250] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -130, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 4691162654327867144, i64 -7264335333112630915] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -130, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6198240680126180937, i64 -6590476984916441358] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -130, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -3831723748721603872, i64 -6251225921577261103] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -130, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 3187473727328287352, i64 -5568008296837034101] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -130, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 3803215381363232734, i64 -5224012446312309532] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -130, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -7321975020919256828, i64 -4531171897704051237] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -130, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6157711965486399696, i64 -4182296655360138923] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -130, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 3193192562509791082, i64 -3831764042225288940] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -130, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6869041863017260775, i64 -3125663186941961351] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -130, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6388794960549506715, i64 -2770062612934564551] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -130, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 5573163394617117354, i64 -2412739995534792585] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -130, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -4241119202779078592, i64 -1692861346112873792] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -130, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 1284827263716045179, i64 -1330271052373556822] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -130, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 4251978184537183378, i64 -965890182022655855] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -130, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6111986743361759665, i64 -599700962478706953] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -130, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -3887486980737354225, i64 -231685355234145300] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -129, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 7124036905633554932, i64 -8968422767783111781] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -129, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 1602413851996983070, i64 -8781619897062451061] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -129, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -7180409185724264674, i64 -8593866371507167503] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -129, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -602050231229117542, i64 -8405152465684817203] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -129, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 5856858433521382812, i64 -8215468304154974483] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -129, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -2352088786016083630, i64 -7833148943484808255] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -129, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 5354785402677244691, i64 -7640493215109702406] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -129, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 3233236294430652473, i64 -7446826165942674043] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -129, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -2848320177130258907, i64 -7252137122339440794] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -129, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6558189584457041247, i64 -7056415240781816406] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -129, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -4961779148342633602, i64 -6859649504253691635] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -129, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -677746067514753230, i64 -6661828718519855055] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -129, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -1948607986920996321, i64 -6462941508304511114] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -129, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -9122947758327979511, i64 -6262976313366233488] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -129, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -635394063212844077, i64 -6061921384465967370] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -129, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 9067688375501273859, i64 -5859764779224564427] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -129, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 1787456261958433229, i64 -5656494357866198564] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -129, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 2834712088100944248, i64 -5452097778843868973] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -129, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -4750991103943251091, i64 -5246562494343049038] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -129, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 5322235180224194059, i64 -5039875745659385079] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -129, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 3385888299480756204, i64 -4832024558446187395] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -129, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 4030063703885597872, i64 -4622995737827287185] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -129, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 3689423953623966358, i64 -4412775863370656401] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -129, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 1880529438704071296, i64 -4201351283918002914] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -129, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 7533651095606670362, i64 -3988708112265360219] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -129, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 3278219240385807976, i64 -3774832219689488778] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -129, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -1211680163954501975, i64 -3559709230314694559] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -129, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 9195640107834307329, i64 -3343324515314448827] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -129, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 9195640107834307329, i64 -3343324515314448827] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -129, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6869041863017260775, i64 -3125663186941961351] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -129, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -5942293378878215968, i64 -2906710092383616198] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -129, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -7583484758953415995, i64 -2686449807428924782] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -129, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -861763762371942333, i64 -2464866629950384037] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -129, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 9216864578002625750, i64 -2241944573186347904] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -129, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 9216864578002625750, i64 -2241944573186347904] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -129, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 4516466463361123642, i64 -2017667358819727070] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -129, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 3480744111619545459, i64 -1792018409845024241] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -129, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -1610204370284210200, i64 -1564980843215889489] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -129, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 5733591722519439768, i64 -1336537462265041431] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -129, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -259261113647012813, i64 -1106670748888044378] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -129, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -259261113647012813, i64 -1106670748888044378] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -129, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6013076296475712045, i64 -875362855482058065] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -129, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6505170732938346128, i64 -642595596630284300] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -129, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -5223993849265435185, i64 -408350440522422542] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -129, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -5223993849265435185, i64 -408350440522422542] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -129, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -8140939891362229051, i64 -172608500101013122] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -8515831234427617014, i64 -9191047298816321397] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 219929555511732767, i64 -9071650480217823372] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 219929555511732767, i64 -9071650480217823372] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 2375361824724576441, i64 -8951475826698010479] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -2152826682851229518, i64 -8830513137034210790] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -2152826682851229518, i64 -8830513137034210790] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 135114381573728504, i64 -8708752007996437914] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 2463769880235007532, i64 -8586181828978328356] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 2463769880235007532, i64 -8586181828978328356] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 3365922695277692973, i64 -8462791776448507596] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -4743748823527053915, i64 -8338570808215129325] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -4743748823527053915, i64 -8338570808215129325] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -4766248985870174152, i64 -8213507657495987879] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -7277606894496785817, i64 -8087590826786240802] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -7277606894496785817, i64 -8087590826786240802] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -7236693481318204751, i64 -7960808581515395327] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -2352088786016083630, i64 -7833148943484808255] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -2352088786016083630, i64 -7833148943484808255] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -879393700730273774, i64 -7704599684076521835] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -4750865516903649515, i64 -7575148317223807418] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -4750865516903649515, i64 -7575148317223807418] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 2103050399220478808, i64 -7444782092133312330] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 2103050399220478808, i64 -7444782092133312330] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -1924732853254572575, i64 -7313487985748201969] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6749405806336041373, i64 -7181252694941156798] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6749405806336041373, i64 -7181252694941156798] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 3485853764682744237, i64 -7048062628425520871] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 3485853764682744237, i64 -7048062628425520871] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 7460103218942251586, i64 -6913903898372302653] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 828375223850597910, i64 -6778762311720098181] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 828375223850597910, i64 -6778762311720098181] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -8982060385812345499, i64 -6642623361164338614] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -8982060385812345499, i64 -6642623361164338614] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -5806720326468968333, i64 -6505472215811556472] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -5806720326468968333, i64 -6505472215811556472] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 5275443057572480122, i64 -6367293711483614761] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 5275443057572480122, i64 -6367293711483614761] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -8384384577920018687, i64 -6228072340656047720] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -8384384577920018687, i64 -6228072340656047720] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 9216159771693084476, i64 -6087792242013818111] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 9216159771693084476, i64 -6087792242013818111] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -3024056109496579117, i64 -5946437189606900431] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -3024056109496579117, i64 -5946437189606900431] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 463065227184862173, i64 -5803990581587148516] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" zeroinitializer], [193 x %"struct.bucle_libm_rt::fputil::DyadicFloat"] [%"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6789471123950077744, i64 -9205451325471872014] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -136, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6762740054781747756, i64 -251271798454378665] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -136, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -4377662857225037655, i64 -538402476814814335] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -136, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 8120734306565104196, i64 -825550614438496580] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -136, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 2113456581838901680, i64 -1112716213448809856] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -136, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -5844097579422146517, i64 -1399899275969526010] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -136, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 4660021285947941586, i64 -1687099804124804371] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -136, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -2398932470417166599, i64 -1974317800039191851] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -136, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 4162942319787542432, i64 -2261553265837623031] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -136, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6046816910478041951, i64 -2548806203645420264] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -136, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 2717957849121506130, i64 -2836076615588293762] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -136, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 4336143912458248280, i64 -3123364503792341695] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -136, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 5709713729578585658, i64 -3410669870384050283] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -136, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -3386717030382401849, i64 -3697992717490293892] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -136, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 8468937667851764690, i64 -3985333047238335126] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -136, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -5523474629214023547, i64 -4272690861755824926] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -136, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 4361452351932756756, i64 -4560066163170802659] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -136, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 8103750644941760877, i64 -4847458953611696218] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -136, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -4162480355814123390, i64 -5134869235207322112] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -136, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 8279786153891455771, i64 -5494156687381944924] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -136, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -4329598780183581900, i64 -5781606331861217497] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -136, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 2160339858643036227, i64 -6069073474416561096] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -136, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -259068953037770222, i64 -6356558117178444915] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -136, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -1748355983899090348, i64 -6644060262277727258] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -136, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -5616233532030088095, i64 -6931579911845655642] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -136, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6061134654867080552, i64 -7219117068013866888] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -136, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -3338628725428595849, i64 -7506671732914387216] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -136, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -1014675614876699251, i64 -7794243908679632340] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -136, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -3751657179188748651, i64 -8081833597442407563] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -136, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 2819363336731293869, i64 -8369440801335907872] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -136, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -2093761161088935307, i64 -8657065522493718035] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -136, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -42817174145528473, i64 -8944707763049812690] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -137, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 4356153453621633942, i64 -17990976567561275] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -137, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -500507922323306772, i64 -593345548079856337] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -137, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -3870908564121846558, i64 -1168735171197248610] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -137, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 3964119277184233759, i64 -1744159850190808266] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -137, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 9100925852949494664, i64 -2319619589332386176] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -137, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 5726935845454398350, i64 -2895114392894614097] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -137, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 8318340393609930568, i64 -3470644265150904867] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -137, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 7427710030605414245, i64 -4046209210375452592] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -137, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -1811654155166312574, i64 -4621809232843232839] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -137, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 7748001197721489529, i64 -5197444336830002823] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -137, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -7495626056018398658, i64 -5773114526612301603] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -137, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -7476397003393341937, i64 -6348819806467450267] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -137, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 8185799226301430195, i64 -6924560180673552126] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -137, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 4885588277010438806, i64 -7500335653509492904] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -137, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 8893784942859910464, i64 -8076146229254940929] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -137, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -768098447490874449, i64 -8651991912190347323] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -138, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 2774934880794589753, i64 -9001339484340768] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -138, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -9023717505384392662, i64 -1160833159803958029] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -138, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -2708534779453629456, i64 -2312735220195596114] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -138, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -2696562186252652012, i64 -3464707529226423443] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -138, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -5443438253931742458, i64 -4616750095465175936] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -138, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -5672465899552754400, i64 -5768862927482157395] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -138, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6308404457262680777, i64 -6921046033849239886] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -138, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6329974011235251612, i64 -8073299423139864122] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -139, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 4347879750226264739, i64 -4502134148528077] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -139, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 3384714827742935082, i64 -2309290095877140815] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -139, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 4007845770419371875, i64 -4614218674912312745] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -139, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 4582178941339088727, i64 -6919287888413482128] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -140, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -2449274133035330403, i64 -2251433376905083] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -140, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -1374926190850685390, i64 -4612952501224993755] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -141, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 8301195658835127634, i64 -1125808289261432] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -142, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -8656516450721184908, i64 -562927047977592] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 0, %"struct.bucle_libm_rt::BigInt" zeroinitializer }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -141, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 4943152207653686373, i64 -9223090550424294716] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -140, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 5687826519406562507, i64 -9222809041084175292] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -140, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -2311674473042480044, i64 -4610419226392130522] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -139, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -7373549558730821997, i64 -9222245953662434235] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -139, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 7764735785215215796, i64 -6915769451040758918] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -139, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -7521312917082193155, i64 -4609152124991782283] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -139, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -4097071918543853379, i64 -2302393958318321923] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -138, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -900235995474728475, i64 -9221119503764798354] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -138, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6240624222998489692, i64 -8067599554001509773] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -138, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 3300952469894377512, i64 -6914009158120753160] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -138, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6875156609094794139, i64 -5760348307517634322] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -138, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -5436224355046034527, i64 -4606616993585682356] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -138, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 1502468764847309882, i64 -3452815207716849263] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -138, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -2299467965025657486, i64 -2298942941301509567] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -138, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 7358340141148306496, i64 -1145000185728459921] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -137, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -4725418426332445821, i64 -9218865503047235174] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -137, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -7335877754153139373, i64 -8641823623183038690] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -137, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6103923400052081679, i64 -8064746485818446689] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -137, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 8850111766843264894, i64 -7487634086644699839] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -137, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 2251633155865230882, i64 -6910486421352248909] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -137, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -1079255948827017506, i64 -6333303485630754580] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -137, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6991918439115051571, i64 -5756085275169087245] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -137, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -2977175067238984038, i64 -5178831785655326825] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -137, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -888273908979647075, i64 -4601543012776762567] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -137, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -1809693914990067126, i64 -4024218952219892856] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -137, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -3572792163867544161, i64 -3446859599670425020] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -137, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 2935006488938569653, i64 -2869464950813275136] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -137, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6121251432307523686, i64 -2292035001332567839] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -137, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 2470953327383747654, i64 -1714569746911636124] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -137, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 7973940182307057179, i64 -1137069183233021157] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -137, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -3142749241155748224, i64 -559533305978472078] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -136, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 3715319473413521194, i64 -9214353092269248712] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -136, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 4608610166997582061, i64 -8925549833587079237] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -136, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -3730868082597696750, i64 -8636728911637189374] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -136, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 1925684232537475691, i64 -8347890324258868673] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -136, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 8080981092257956918, i64 -8059034069291010191] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -136, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 1721702908742864052, i64 -7770160144572110387] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -136, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 8075959474643118067, i64 -7481268547940269032] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -136, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -208843676898323186, i64 -7192359277233189107] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -136, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -8872885221161629129, i64 -6903432330288176707] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -136, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 3569997559466963892, i64 -6614487704942140947] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -136, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -4899038506035194712, i64 -6325525399031593862] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -136, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -7072588398923362192, i64 -6036545410392650308] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -136, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 5401944203117240621, i64 -5747547736861027869] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -136, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 8277085711579295485, i64 -5458532376272046758] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -136, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -1174916242019760009, i64 -5241759247396504956] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -136, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -5426695773292563048, i64 -4952712929247189863] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -136, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -2708214986194311950, i64 -4663648918085596942] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -136, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -2377650497720881925, i64 -4374567211745555396] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -136, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -2725137358955603908, i64 -4085467808060496595] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -136, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -1558404996403247578, i64 -3796350704863453978] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -136, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6238231681541767797, i64 -3507215899987062955] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -136, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6270027254098888075, i64 -3218063391263560811] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -136, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -685062253887863775, i64 -2928893176524786607] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -136, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6424164865968765978, i64 -2639705253602181082] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -136, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 7616548929113327092, i64 -2350499620326786558] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -136, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 2623697441966464195, i64 -2061276274529246840] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -136, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -7736276146117563574, i64 -1772035214039807120] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -136, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -389111684801741836, i64 -1482776436688313877] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -136, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -3819683113391939926, i64 -1193499940304214781] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -136, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 7533750881901243043, i64 -904205722716558596] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -136, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -1923426027413549859, i64 -614893781753995082] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -136, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -3785078107477271090, i64 -325564115244774894] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -136, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -1295524017733227516, i64 -36216721016749489] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 2339640571586587869, i64 -9096797835303461320] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -2553324639570937209, i64 -8952106407211621940] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 1874607125801040049, i64 -8807406112000959044] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -5517146838263145418, i64 -8662696948584599473] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 7697017067228185489, i64 -8517978915875470218] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -1667089834389567259, i64 -8373252012786298380] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -4601247599020020848, i64 -8228516238229611114] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 8366820538028342513, i64 -8083771591117735585] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -8937449221375475060, i64 -7939018070362798917] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 8745150362546930682, i64 -7794255674876728143] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -362734258557457716, i64 -7649484403571250158] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -2099219144355421143, i64 -7504704255357891667] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6402108379721549269, i64 -7359915229147979139] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -1117577993868394332, i64 -7215117323852638758] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 2155807628012553076, i64 -7106513067326182805] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 8909877526675331481, i64 -6961699621010638456] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6479550198082784857, i64 -6816877292614230126] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 1633364185826094961, i64 -6672046081047332486] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -45793370566845266, i64 -6527205985220119688] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -8838251918378808536, i64 -6382357004042565311] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 8500276822906181123, i64 -6237499136424442320] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 3937618134991903945, i64 -6092632381275323010] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 343842913054957785, i64 -5947756737504578960] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 4141034134478372770, i64 -5802872204021380983] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -7981136937419522450, i64 -5657978779734699076] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 8609566002328210380, i64 -5513076463553302371] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6187542847521395166, i64 -5368165254385759087] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -1757253537749245468, i64 -5223245151140436480] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -8027612438989876343, i64 -5078316152725500791] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -5161036887054378931, i64 -4933378258048917202] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 2960990792018111382, i64 -4788431466018449781] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 8230040555038024088, i64 -4643475775541661438] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 5707422252640522467, i64 -4498511185525913870] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 1300632296237882174, i64 -4353537694878367516] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 1272918374557442275, i64 -4208555302505981506] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 2032809405095402737, i64 -4063564007315513611] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -1349542049858684674, i64 -3918563808213520195] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 7831561534914171185, i64 -3809807815037198207] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 4549944917322655055, i64 -3664792031458330402] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 8699828836665016563, i64 -3519767340959928161] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6225227037057846923, i64 -3374733742447792126] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 2953829522720050905, i64 -3229691234827521297] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -2167745831401852039, i64 -3084639817004512982] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6664447667070149438, i64 -2939579487883962744] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6157583824526851757, i64 -2794510246370864357] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 4395388474654182128, i64 -2649432091370009753] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -7411413212726263777, i64 -2504345021785988973] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 4806240343240086989, i64 -2359249036523190116] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 5781275636842093504, i64 -2214144134485799293] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -4759519752960232124, i64 -2069030314577800574] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 1835525857955729775, i64 -1923907575702975938] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 3568610088309066908, i64 -1778775916764905228] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -3926250128756099513, i64 -1633635336666966096] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 5839645475376199684, i64 -1488485834312333954] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6966013107728286160, i64 -1343327408603981929] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -5582556018087069562, i64 -1198160058444680807] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -5265411079887454877, i64 -1089278688494103534] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -2358901381792397267, i64 -944095717904824926] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -993096555920423245, i64 -798903819846173173] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 5970641688046182546, i64 -653702993220159850] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 973169505235553868, i64 -508493236928593959] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -5938586886918831149, i64 -363274549873081877] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 1687958605286637545, i64 -218046930955027304] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -135, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 7346715941907941261, i64 -72810379075631220] } } }], [161 x %"struct.bucle_libm_rt::fputil::DyadicFloat"] [%"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -142, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 3984323652187744707, i64 -6917748924374391718] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -142, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 9182564611372316526, i64 -7061858649458943910] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -142, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 4419687224618757625, i64 -7205968443257795786] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -142, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -3685172833107985316, i64 -7350078305771012876] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -142, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 8204739191754422706, i64 -7494188236998660707] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -142, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6356817538602032456, i64 -7638298236940804809] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -142, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -7797186996720960147, i64 -7782408305597510711] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -142, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 2338829640136594682, i64 -7926518442968843941] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -142, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -2155142978173563040, i64 -8070628649054870030] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -142, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6588024542689158324, i64 -8214738923855654505] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -142, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 2002120472769184674, i64 -8358849267371262896] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -142, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -2045408633793802537, i64 -8502959679601760734] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -142, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 9219768278019220613, i64 -8647070160547213546] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -142, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6678644450752526632, i64 -8791180710207686863] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -142, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -3623456700351152152, i64 -8935291328583246215] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -142, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 1076371040935731805, i64 -9079402015673957130] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -143, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -8609981728339690380, i64 -281469250218664] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -143, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -925937277867077245, i64 -288503118292639932] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -143, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 5015448432060952547, i64 -576724904765757507] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -143, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 4013143544286126751, i64 -864946828669702451] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -143, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 5854504749633436792, i64 -1153168890004605824] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -143, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -1578217456610505861, i64 -1441391088770598687] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -143, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 3032346850312918851, i64 -1729613424967812099] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -143, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 651704133662140881, i64 -2017835898596377123] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -143, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 5680467093883888319, i64 -2306058509656424820] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -143, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -7832628222390463326, i64 -2594281258148086251] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -143, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 4489735423731248246, i64 -2882504144071492477] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -143, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -8667246796180888863, i64 -3170727167426774561] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -143, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 8603676436713584411, i64 -3458950328214063564] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -143, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -1929122892217470120, i64 -3747173626433490549] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -143, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 8724770157191756422, i64 -4035397062085186577] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -143, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6136377927159849174, i64 -4323620635169282712] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -143, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -4439014968820333772, i64 -4611844345685910016] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -143, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -2908262288752344929, i64 -4900068193635199552] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -143, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -3280945006801904979, i64 -5188292179017282383] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -143, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 7694401361978881939, i64 -5476516301832289572] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -143, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 2917292089864741477, i64 -5764740562080352183] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -143, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 7169007008650827038, i64 -6052964959761601280] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -143, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 4878863544735074956, i64 -6341189494876167926] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -143, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -4535557656138754058, i64 -6629414167424183186] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -143, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6668419325282415015, i64 -6917638977405778123] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -143, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -9019122314899348737, i64 -7205863924821083802] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -143, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -4098824047098372275, i64 -7494089009670231288] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -143, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6323933257761302629, i64 -7782314231953351645] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -143, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 3324115628121450724, i64 -8070539591670575938] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -143, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 3511879605132705064, i64 -8358765088822035233] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -143, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6340876785771009610, i64 -8646990723407860595] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -143, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 2007347582810562371, i64 -8935216495428183089] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -144, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -8608527479613683965, i64 -140736056715947] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -144, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -3289375400738940816, i64 -576592829836135860] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -144, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -1939904613037177078, i64 -1153045198485336433] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -144, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 3504196991192611428, i64 -1729497842004579798] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -144, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -4256635771673818674, i64 -2305950760394128090] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -144, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 5901117725040665424, i64 -2882403953654243440] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -144, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 2843586282814225614, i64 -3458857421785187983] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -144, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 3859958126908870406, i64 -4035311164787223853] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -144, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 875491418226301454, i64 -4611765182660613184] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -144, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -2655010792610385162, i64 -5188219475405618112] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -144, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 8252786241374444083, i64 -5764674043022500770] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -144, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 4772503548979993207, i64 -6341128885511523295] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -144, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6500755615945027491, i64 -6917584002872947823] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -144, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 7670160896646444403, i64 -7494039395107036490] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -144, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -4403927305685852785, i64 -8070495062214051433] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -144, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6016798188633566366, i64 -8646951004194254788] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -145, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6379497526151969816, i64 -70368386265771] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -145, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -409473419156841406, i64 -1152983351840998959] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -145, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 3192725436020528172, i64 -2305896885043681798] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -145, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -3569270325530080376, i64 -3458810967994838568] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -145, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 54718474554567995, i64 -4611725600694993544] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -145, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 2533411927947159336, i64 -5764640783144671007] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -145, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -3052467200443714795, i64 -6917556515344395236] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -145, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -563475786319566832, i64 -8070472797294690510] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -146, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6163326164231268098, i64 -35184282610603] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -146, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -7294444419632745835, i64 -2305869947188631020] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -146, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 3419912813327490, i64 -4611705809598939217] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -146, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 4997367573433729143, i64 -6917542771514583762] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -147, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6149815409730337880, i64 -17592163674827] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -147, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -2305629264408057953, i64 -4611695914022600715] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -148, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6148970986187120130, i64 -8796087429807] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -149, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -3074453827182447820, i64 -4398045113004] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" zeroinitializer, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -148, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -1537226913589825809, i64 -9223369837830821206] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -147, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6148886543716476500, i64 -9223367638805468500] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -147, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 2306056754528937887, i64 -4611676122813300726] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -146, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6148464330557951103, i64 -9223363240750568774] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -146, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 7303210588108756428, i64 -6917515283723889284] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -146, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 3419929120781442, i64 -4611666227180339119] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -146, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -4988601369297745941, i64 -2305816071118869696] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -145, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6141708908926157268, i64 -9223354444623992022] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -145, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 589445811163326482, i64 -8070428267073765171] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -145, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -3052467025681048125, i64 -6917501539763005811] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -145, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 3686333742156730841, i64 -5764574262691189644] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -145, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 54718996393094472, i64 -4611646435857792376] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -145, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -2416347977377221045, i64 -3458718059262289711] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -145, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 3192726751902318339, i64 -2305789132904157349] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -145, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 743450076106005647, i64 -1152859656782870994] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -144, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6033621807763287135, i64 -9223336852303728982] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -144, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6593261050109952603, i64 -8646871564479145362] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -144, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 4819447703202405939, i64 -8070406001772198296] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -144, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -976746276973098042, i64 -7493940164182625634] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -144, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6500761208350361206, i64 -6917474051710165223] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -144, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -3874400241213350741, i64 -6341007664354554914] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -144, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -970575888193146181, i64 -5764541002115532554] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -144, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -2078537104733598501, i64 -5188074064992835991] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -144, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 875508117059149942, i64 -4611606852986203072] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -144, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 4436440212545629501, i64 -4035139366095371646] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -144, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6379758760568152501, i64 -3458671604320079559] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -144, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -2745759706191793215, i64 -2882203567660064657] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -144, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -4256593663456529119, i64 -2305735256115064786] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -144, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -5142662316903846697, i64 -1729266669684817792] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -144, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 7283531124809608507, i64 -1152797808369061520] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -144, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -2712837097180520598, i64 -576328672167533816] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -143, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -4304216827310715348, i64 -9223301667394762070] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -143, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 2295634384058828850, i64 -8935066824407833551] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -143, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -7494113775976336146, i64 -8646831843977626083] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -143, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 8411876314762488157, i64 -8358596726104008586] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -143, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 3324210733192919807, i64 -8070361470786849982] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -143, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 7799467271969892479, i64 -7782126078026019193] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -143, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 512993521146955905, i64 -7493890547821385139] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -143, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 492633834367925955, i64 -7205654880172816742] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -143, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6668240368311699520, i64 -6917419075080182923] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -143, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 4976252292088818437, i64 -6629183132543352601] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -143, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -8955954691090766759, i64 -6340947052562194698] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -143, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 2845827550941090805, i64 -6052710835136578133] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -143, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 2917609123054757355, i64 -5764474480266371827] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -143, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -5852063520095444747, i64 -5476237987951444700] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -143, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 1331154949973216462, i64 -5188001358191665670] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -143, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -2619560961496588214, i64 -4899764590986903659] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -143, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -4438480606169024684, i64 -4611527686337027584] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -143, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -5847542815942553335, i64 -4323290644241906365] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -143, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -5109605231423449585, i64 -4035053464701408921] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -143, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 2971562295906854749, i64 -3746816147715404170] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -143, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 8604540227830609319, i64 -3458578693283761032] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -143, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 5457010010967417227, i64 -3170341101406348424] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -143, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 9102504748363637946, i64 -2882103372083035265] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -143, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 1680183576259314759, i64 -2593865505313690472] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -143, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 5681814556837694529, i64 -2305627501098182964] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -143, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -8281939092395485995, i64 -2017389359436381658] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -143, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 7645696115297636622, i64 -1729151080328155471] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -143, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -5899830203249956998, i64 -1440912663773373321] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -143, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 5856543181378688204, i64 -1152674109771904124] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -143, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 8915310898369403060, i64 -864435418323616798] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -143, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -8817127983060095721, i64 -576196589428380259] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -143, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -634975208219670580, i64 -287957623086063424] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -142, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 4919882372561769359, i64 -9223231296503043412] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -142, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 1222133779818108055, i64 -9079111675884608072] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -142, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -1315808088046700752, i64 -8934991986542435959] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -142, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -92793295299910770, i64 -8790872228476461529] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -142, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 9221928071134672500, i64 -8646752401686619240] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -142, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -4204778946684501097, i64 -8502632506172843551] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -142, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 4310533563606359515, i64 -8358512541935068918] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -142, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 7393947094073615765, i64 -8214392508973229800] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -142, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -2152099615884534572, i64 -8070272407287260654] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -142, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 7097936793260868057, i64 -7926152236877095936] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -142, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -5487756841990524988, i64 -7782031997742670105] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -142, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -5024394319386851936, i64 -7637911689883917617] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -142, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 8208948785931621329, i64 -7493791313300772929] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -142, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -1230661579446661114, i64 -7349670867993170499] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -142, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6730449794181468099, i64 -7205550353961044782] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -142, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 108618089094056346, i64 -7061429771204330236] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -142, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 3990050275255328041, i64 -6917309119722961318] } } }], [130 x %"struct.bucle_libm_rt::fputil::DyadicFloat"] [%"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -149, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 5535572005344973230, i64 -9079257982918538453] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -150, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 4995993406531952094, i64 -2199022906027] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -150, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -1082535033711651041, i64 -288232506992028077] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -150, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -7164336581607868620, i64 -576462816034891446] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -150, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 5197435915719951918, i64 -864693126151496143] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -150, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -890604259246109663, i64 -1152923437341842177] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -150, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6981613252161261284, i64 -1441153749605929554] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -150, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 5371251142053322032, i64 -1729384062943758283] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -150, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -725402741918181267, i64 -2017614377355328373] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -150, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6824735997528954145, i64 -2305844692840639830] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -150, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 5520088632501779606, i64 -2594075009399692663] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -150, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -584325464939924065, i64 -2882305327032486881] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -150, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6691144331105444347, i64 -3170535645739022490] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -150, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 5646464343487725013, i64 -3458765965519299499] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -150, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -464901002072703719, i64 -3746996286373317917] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -150, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6578411356836527139, i64 -4035226608301077750] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -150, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 5752760640880269864, i64 -4323456931302579007] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -150, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -364791517633165306, i64 -4611687255377821697] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -150, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6484243769225267841, i64 -4899917580526805826] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -150, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 5841226299989265051, i64 -5188147906749531403] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -150, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -281792766499205279, i64 -5476378234045998437] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -150, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6406481853337973800, i64 -5764608562416206934] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -150, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 5913976505559328777, i64 -6052838891860156903] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -150, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -213834094115943432, i64 -6341069222377848353] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -150, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6343099484810166357, i64 -6629299553969281290] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -150, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 5972992851763874601, i64 -6917529886634455723] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -150, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -158978436501694858, i64 -7205760220373371661] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -150, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6292204129852552809, i64 -7493990555186029110] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -150, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6020123342199139472, i64 -7782220891072428079] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -150, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -115422320253941915, i64 -8070451228032568577] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -150, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6252036845256998374, i64 -8358681566066450610] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -150, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6057082389878211762, i64 -8646911905174074187] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -150, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -81495862555306191, i64 -8935142245355439317] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -151, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6004799516904555315, i64 -1099511540395] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -151, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6275842439259432996, i64 -576461784169236910] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -151, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -111325542359040927, i64 -1152922470974416577] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -151, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6051706739187253447, i64 -1729383159927079411] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -151, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6233392361572436717, i64 -2305843851027225430] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -151, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -73040688994801337, i64 -2882304544274854649] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -151, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6086108392901307750, i64 -3458765239669967083] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -151, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6202601778436517516, i64 -4035225937212562750] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -151, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -45598942965635725, i64 -4611686636902641665] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -151, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6110453639694285158, i64 -5188147338740203843] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -151, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6181110588610126514, i64 -5764608042725249302] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -151, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -26729263437340371, i64 -6341068748857778057] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -151, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6126924459991717124, i64 -6917529457137790123] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -151, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6166825872077731627, i64 -7493990167565285518] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -151, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -14427790805709662, i64 -8070450880140264257] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -151, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6137435652985155690, i64 -8646911594862726355] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -152, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6130900293586028638, i64 -549755792043] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -152, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -13915693416960029, i64 -1152921987790649777] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -152, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6159474400469092508, i64 -2305843430120474326] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -152, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6141063903640452835, i64 -3458764876745265723] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -152, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -5699868074547617, i64 -4611686327665024001] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -152, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6152939178540151335, i64 -5764607782879749190] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -152, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6146165912248997203, i64 -6917529242389441323] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -152, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -1803473899086645, i64 -8070450706194100433] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -153, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6146662891476519047, i64 -274877901483] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -153, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6150234654918125705, i64 -2305843219667087798] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -153, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -712483522058650, i64 -4611686173046208257] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -153, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6148571093857957205, i64 -6917529135015262923] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -154, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6148633216263161992, i64 -137438952107] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -154, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -89060441053594, i64 -4611686095736798657] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -155, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6148879506864638089, i64 -68719476395] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -156, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6148910293190019209, i64 -34359738283] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" zeroinitializer, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -155, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6148912492213255100, i64 -9223372019674906582] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -154, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6148897099050367932, i64 -9223372002495037270] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -154, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 89060442646118, i64 -4611685941117976000] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -153, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6148773953746484156, i64 -9223371968135298390] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -153, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6149258288625317205, i64 -6917528920266898123] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -153, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 712483547539047, i64 -4611685863808562944] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -153, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6147594727499835528, i64 -2305842798760292790] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -152, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6147788791302831035, i64 -9223371899415819606] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -152, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 1803473995832526, i64 -8070450358301749456] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -152, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6151663470387877208, i64 -6917528812892711723] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -152, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6144890203669017118, i64 -5764607263188706374] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -152, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 5699868482233966, i64 -4611685709189733376] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -152, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6156765479440908027, i64 -3458764150895792699] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -152, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6138354981122771061, i64 -2305842588306884310] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -152, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 13915694661120029, i64 -1152921021423008176] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -151, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6139907491552279462, i64 -9223371761976857942] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -151, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6160393730651025575, i64 -8646910974239952083] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -151, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 14427792353643768, i64 -8070450184355562304] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -151, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6131003508366882483, i64 -7493989392323688590] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -151, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6170904925102757287, i64 -6917528598144330923] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -151, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 26729266783035911, i64 -6341067801817489288] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -151, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6116718789641052562, i64 -5764607003343163670] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -151, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6187375748051401438, i64 -5188146202721354051] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -151, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 45598949488617305, i64 -4611685399952060416] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -151, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6095227596036516895, i64 -4035224595035282750] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -151, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6211720999304949880, i64 -3458763787971021035] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -151, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 73040700749425952, i64 -2882302978759275256] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -151, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6064437006801864228, i64 -2305842167400045398] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -151, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6246122660088514224, i64 -1729381353893331443] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -151, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 111325562265600927, i64 -1152920538239133376] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -151, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6021986919760600915, i64 -576459720437451182] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -150, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6076857090326640913, i64 -9223371487098918230] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -150, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 81495878585163163, i64 -8935141076050592980] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -150, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6240747011205172319, i64 -8646910663928525643] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -150, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6045792515703076037, i64 -8358680250732716210] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -150, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 115422345020887605, i64 -8070449836463164672] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -150, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6277706068677179726, i64 -7782219421119871023] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -150, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6005625220165756789, i64 -7493989004702835254] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -150, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 158978473457526768, i64 -7205758587212057356] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -150, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6324836572652199810, i64 -6917528168647537323] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -150, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -5954729850208168124, i64 -6629297749009275146] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -150, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 213834147647072059, i64 -6341067328297270816] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -150, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6383852937128363887, i64 -6052836906511524327] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -150, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -5891347461585375261, i64 -5764606483652035670] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -150, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 281792842081925279, i64 -5476376059718804836] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -150, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6456603166846204330, i64 -5188145634711831819] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -150, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -5813585519308051702, i64 -4899915208631116610] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -150, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 364791622000870598, i64 -4611684781476659200] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -150, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6545068857294626537, i64 -4323454353248459583] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -150, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -5719417897636507271, i64 -4035223923946517750] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -150, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 464901143395046528, i64 -3746993493570833692] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -150, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6651365194716880905, i64 -3458763062121407403] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -150, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -5606684880074716131, i64 -3170532629598238874] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -150, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 584325653013917895, i64 -2882302196001328096] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -150, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6777740956116534804, i64 -2594071761330675063] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -150, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -5473093159364344816, i64 -2305841325586279766] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -150, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 725402988371247815, i64 -2017610888768142196] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -150, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6926578509263444551, i64 -1729380450876262347] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -150, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -5316215837478780256, i64 -1441150011910640210] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -150, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 890604577751069663, i64 -1152919571871275776] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -150, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 7100393812699727382, i64 -864689130758169039] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -150, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -5133492425617157803, i64 -576458688571319990] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -150, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 1082535440213659054, i64 -288228245310728620] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -149, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -5572453828981909094, i64 -9223370937342973270] } } }] }, align 16
@_ZN13bucle_libm_rt4math12log_internal10BIG_COEFFSE = internal constant [3 x %"struct.bucle_libm_rt::fputil::DyadicFloat"] [%"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -129, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -5360311714475845604, i64 -9223372036854339824] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -129, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -2448331155046806610, i64 -6148914691236517187] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 0, i64 -9223372036854775808] } } }], align 16
@_ZN13bucle_libm_rt25common_constants_internalL2S2E = internal unnamed_addr constant [193 x i32] [i32 257, i32 253, i32 249, i32 245, i32 241, i32 237, i32 233, i32 229, i32 225, i32 221, i32 217, i32 213, i32 209, i32 205, i32 201, i32 197, i32 193, i32 189, i32 185, i32 180, i32 176, i32 172, i32 168, i32 164, i32 160, i32 156, i32 152, i32 148, i32 144, i32 140, i32 136, i32 132, i32 128, i32 124, i32 120, i32 116, i32 112, i32 108, i32 104, i32 100, i32 96, i32 92, i32 88, i32 84, i32 80, i32 76, i32 72, i32 68, i32 64, i32 60, i32 56, i32 52, i32 48, i32 44, i32 40, i32 36, i32 32, i32 28, i32 24, i32 20, i32 16, i32 12, i32 8, i32 4, i32 0, i32 -4, i32 -8, i32 -12, i32 -16, i32 -20, i32 -24, i32 -28, i32 -32, i32 -36, i32 -40, i32 -44, i32 -48, i32 -52, i32 -56, i32 -60, i32 -64, i32 -68, i32 -72, i32 -76, i32 -80, i32 -84, i32 -88, i32 -92, i32 -96, i32 -100, i32 -104, i32 -108, i32 -112, i32 -116, i32 -120, i32 -124, i32 -128, i32 -132, i32 -136, i32 -140, i32 -144, i32 -148, i32 -152, i32 -156, i32 -160, i32 -164, i32 -168, i32 -172, i32 -176, i32 -180, i32 -183, i32 -187, i32 -191, i32 -195, i32 -199, i32 -203, i32 -207, i32 -211, i32 -215, i32 -219, i32 -223, i32 -227, i32 -231, i32 -235, i32 -239, i32 -243, i32 -247, i32 -251, i32 -255, i32 -259, i32 -263, i32 -267, i32 -271, i32 -275, i32 -279, i32 -283, i32 -287, i32 -291, i32 -295, i32 -299, i32 -303, i32 -307, i32 -311, i32 -314, i32 -318, i32 -322, i32 -326, i32 -330, i32 -334, i32 -338, i32 -342, i32 -346, i32 -350, i32 -354, i32 -358, i32 -362, i32 -366, i32 -370, i32 -374, i32 -378, i32 -382, i32 -386, i32 -390, i32 -394, i32 -398, i32 -402, i32 -405, i32 -409, i32 -413, i32 -417, i32 -421, i32 -425, i32 -429, i32 -433, i32 -437, i32 -441, i32 -445, i32 -449, i32 -453, i32 -457, i32 -461, i32 -465, i32 -469, i32 -473, i32 -477, i32 -480, i32 -484, i32 -488, i32 -492, i32 -496, i32 -500, i32 -504, i32 -508], align 8
@_ZN13bucle_libm_rt25common_constants_internalL2S3E = internal unnamed_addr constant [161 x i32] [i32 80, i32 79, i32 78, i32 77, i32 76, i32 75, i32 74, i32 73, i32 72, i32 71, i32 70, i32 69, i32 68, i32 67, i32 66, i32 65, i32 64, i32 63, i32 62, i32 61, i32 60, i32 59, i32 58, i32 57, i32 56, i32 55, i32 54, i32 53, i32 52, i32 51, i32 50, i32 49, i32 48, i32 47, i32 46, i32 45, i32 44, i32 43, i32 42, i32 41, i32 40, i32 39, i32 38, i32 37, i32 36, i32 35, i32 34, i32 33, i32 32, i32 31, i32 30, i32 29, i32 28, i32 27, i32 26, i32 25, i32 24, i32 23, i32 22, i32 21, i32 20, i32 19, i32 18, i32 17, i32 16, i32 15, i32 14, i32 13, i32 12, i32 11, i32 10, i32 9, i32 8, i32 7, i32 6, i32 5, i32 4, i32 3, i32 2, i32 1, i32 0, i32 -1, i32 -2, i32 -3, i32 -4, i32 -5, i32 -6, i32 -7, i32 -8, i32 -9, i32 -10, i32 -11, i32 -12, i32 -13, i32 -14, i32 -15, i32 -16, i32 -17, i32 -18, i32 -19, i32 -20, i32 -21, i32 -22, i32 -23, i32 -24, i32 -25, i32 -26, i32 -27, i32 -28, i32 -29, i32 -30, i32 -31, i32 -32, i32 -33, i32 -34, i32 -35, i32 -36, i32 -37, i32 -38, i32 -39, i32 -40, i32 -41, i32 -42, i32 -43, i32 -44, i32 -45, i32 -46, i32 -47, i32 -48, i32 -49, i32 -50, i32 -51, i32 -52, i32 -53, i32 -54, i32 -55, i32 -56, i32 -57, i32 -58, i32 -59, i32 -60, i32 -61, i32 -62, i32 -63, i32 -64, i32 -65, i32 -66, i32 -67, i32 -68, i32 -69, i32 -70, i32 -71, i32 -72, i32 -73, i32 -74, i32 -75, i32 -76, i32 -77, i32 -78, i32 -79, i32 -80], align 8
@_ZN13bucle_libm_rt25common_constants_internalL2S4E = internal unnamed_addr constant [130 x i32] [i32 65, i32 64, i32 63, i32 62, i32 61, i32 60, i32 59, i32 58, i32 57, i32 56, i32 55, i32 54, i32 53, i32 52, i32 51, i32 50, i32 49, i32 48, i32 47, i32 46, i32 45, i32 44, i32 43, i32 42, i32 41, i32 40, i32 39, i32 38, i32 37, i32 36, i32 35, i32 34, i32 33, i32 32, i32 31, i32 30, i32 29, i32 28, i32 27, i32 26, i32 25, i32 24, i32 23, i32 22, i32 21, i32 20, i32 19, i32 18, i32 17, i32 16, i32 15, i32 14, i32 13, i32 12, i32 11, i32 10, i32 9, i32 8, i32 7, i32 6, i32 5, i32 4, i32 3, i32 2, i32 1, i32 0, i32 -1, i32 -2, i32 -3, i32 -4, i32 -5, i32 -6, i32 -7, i32 -8, i32 -9, i32 -10, i32 -11, i32 -12, i32 -13, i32 -14, i32 -15, i32 -16, i32 -17, i32 -18, i32 -19, i32 -20, i32 -21, i32 -22, i32 -23, i32 -24, i32 -25, i32 -26, i32 -27, i32 -28, i32 -29, i32 -30, i32 -31, i32 -32, i32 -33, i32 -34, i32 -35, i32 -36, i32 -37, i32 -38, i32 -39, i32 -40, i32 -41, i32 -42, i32 -43, i32 -44, i32 -45, i32 -46, i32 -47, i32 -48, i32 -49, i32 -50, i32 -51, i32 -52, i32 -53, i32 -54, i32 -55, i32 -56, i32 -57, i32 -58, i32 -59, i32 -60, i32 -61, i32 -62, i32 -63, i32 -64], align 8
@_ZN17bucle_libm_rt_pow25common_constants_internalL2RDE = internal unnamed_addr constant [128 x double] [double 1.000000e+00, double 0x3FEFC00000000000, double 9.843750e-01, double 0x3FEF400000000000, double 9.687500e-01, double 0x3FEEC00000000000, double 9.531250e-01, double 0x3FEE400000000000, double 9.375000e-01, double 0x3FEDE00000000000, double 0x3FEDA00000000000, double 0x3FED600000000000, double 0x3FED400000000000, double 9.062500e-01, double 0x3FECC00000000000, double 0x3FECA00000000000, double 0x3FEC600000000000, double 0x3FEC400000000000, double 8.750000e-01, double 0x3FEBE00000000000, double 0x3FEBA00000000000, double 8.593750e-01, double 0x3FEB400000000000, double 0x3FEB200000000000, double 0x3FEAE00000000000, double 0x3FEAC00000000000, double 8.281250e-01, double 0x3FEA600000000000, double 0x3FEA400000000000, double 8.125000e-01, double 0x3FE9E00000000000, double 0x3FE9C00000000000, double 7.968750e-01, double 0x3FE9600000000000, double 0x3FE9400000000000, double 0x3FE9200000000000, double 7.812500e-01, double 0x3FE8C00000000000, double 0x3FE8A00000000000, double 7.656250e-01, double 0x3FE8600000000000, double 0x3FE8400000000000, double 7.500000e-01, double 0x3FE7E00000000000, double 0x3FE7C00000000000, double 0x3FE7A00000000000, double 7.343750e-01, double 0x3FE7600000000000, double 0x3FE7400000000000, double 0x3FE7200000000000, double 7.187500e-01, double 0x3FE6E00000000000, double 0x3FE6C00000000000, double 0x3FE6A00000000000, double 7.031250e-01, double 0x3FE6600000000000, double 0x3FE6400000000000, double 0x3FE6200000000000, double 6.875000e-01, double 0x3FE5E00000000000, double 0x3FE5C00000000000, double 0x3FE5A00000000000, double 6.718750e-01, double 0x3FE5600000000000, double 0x3FE5400000000000, double 0x3FE5400000000000, double 0x3FE5200000000000, double 6.562500e-01, double 0x3FE4E00000000000, double 0x3FE4C00000000000, double 0x3FE4A00000000000, double 0x3FE4A00000000000, double 6.406250e-01, double 0x3FE4600000000000, double 0x3FE4400000000000, double 0x3FE4200000000000, double 6.250000e-01, double 6.250000e-01, double 0x3FE3E00000000000, double 0x3FE3C00000000000, double 0x3FE3A00000000000, double 0x3FE3A00000000000, double 6.093750e-01, double 0x3FE3600000000000, double 0x3FE3400000000000, double 0x3FE3400000000000, double 0x3FE3200000000000, double 5.937500e-01, double 5.937500e-01, double 0x3FE2E00000000000, double 0x3FE2C00000000000, double 0x3FE2C00000000000, double 0x3FE2A00000000000, double 5.781250e-01, double 5.781250e-01, double 0x3FE2600000000000, double 0x3FE2400000000000, double 0x3FE2400000000000, double 0x3FE2200000000000, double 5.625000e-01, double 5.625000e-01, double 0x3FE1E00000000000, double 0x3FE1C00000000000, double 0x3FE1C00000000000, double 0x3FE1A00000000000, double 0x3FE1A00000000000, double 5.468750e-01, double 0x3FE1600000000000, double 0x3FE1600000000000, double 0x3FE1400000000000, double 0x3FE1400000000000, double 0x3FE1200000000000, double 5.312500e-01, double 5.312500e-01, double 0x3FE0E00000000000, double 0x3FE0E00000000000, double 0x3FE0C00000000000, double 0x3FE0C00000000000, double 0x3FE0A00000000000, double 0x3FE0A00000000000, double 5.156250e-01, double 5.156250e-01, double 0x3FE0600000000000, double 0x3FE0600000000000, double 0x3FE0400000000000, double 0x3FE0400000000000, double 0x3FE0200000000000, double 5.000000e-01], align 16
@_ZN17bucle_libm_rt_pow12_GLOBAL__N_19LOG2_R_DDE = internal unnamed_addr constant [128 x %"struct.bucle_libm_rt::NumberPair"] [%"struct.bucle_libm_rt::NumberPair" zeroinitializer, %"struct.bucle_libm_rt::NumberPair" { double 0xBD319B14945CF6BA, double 0x3F872C7BA2100000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD495539356F93DC, double 0x3F9743EE86200000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D4ABE0A48F83604, double 0x3FA184B8E4C50000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D4635577970E040, double 0x3FA77394C9D90000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD2401FBAAA67E3C, double 0x3FAD6EBD1F200000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD45B1799CEAEB51, double 0x3FB1BB32A6008000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D47C407050799BF, double 0x3FB4C560FE688000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D4DA6339DA288FC, double 0x3FB7D60496CF8000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D4BE4F6F22DBBAD, double 0x3FB960CAF9AB8000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD2C760BC9B188C4, double 0x3FBC7B528B710000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D3164E932B2D51C, double 0x3FBF9C95DC1D0000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D2924AE921F7ECA, double 0x3FC097E38CE60000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD36D25A5B8A19B2, double 0x3FC22DADC2AB4000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D4E50A1644AC794, double 0x3FC3C6FB650CC000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D4F34BAA74A7942, double 0x3FC494F863B8C000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD18F7AAC147FDC1, double 0x3FC633A8BF438000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D4F84BE19CB9578, double 0x3FC7046031C78000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD166CCCAB240E90, double 0x3FC8A8980ABFC000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD03F7A55CD2AF4C, double 0x3FC97C1CB13C8000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D43458CDE69308C, double 0x3FCB2602497D4000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD3667F21FA8423F, double 0x3FCBFC67A8000000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D0D2FE4574E09B9, double 0x3FCDAC22D3E44000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D4367BDE40C5E6D, double 0x3FCE857D3D360000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D1D45DA26510033, double 0x3FD01D9BBCFA6000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD37204F55BBF90D, double 0x3FD08BCE0D960000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD4D4F1B95E0FF45, double 0x3FD169C053640000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D3C20D74C0211BF, double 0x3FD1D982C9D52000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D4AD89A083E072A, double 0x3FD249CD2B13C000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D4CD0CB4492F1BC, double 0x3FD32BFEE370E000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD02101A9685C779, double 0x3FD39DE8E155A000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D49451CD394FE8D, double 0x3FD4106017C3E000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D3661E393A16B95, double 0x3FD4F6FBB2CEC000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD3C6D8D86531D56, double 0x3FD56B22E6B58000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D4C1C885ADB21D3, double 0x3FD5DFDCF1EEA000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D23BB5921006679, double 0x3FD6552B49986000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D41D406DB502403, double 0x3FD6CB0F6865C000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D455A63E278BAD5, double 0x3FD7B89F02CF2000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBCE66AE2A7ADA553, double 0x3FD8304D90C12000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD266CCCAB240E90, double 0x3FD8A8980ABFC000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD262404772A151D, double 0x3FD921800924E000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D3AC9BCA36FD02E, double 0x3FD99B072A96C000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D44BC302FFA76FB, double 0x3FDA8FF971810000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D401FEA1EC47C71, double 0x3FDB0B67F4F46000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD4F20203B3186A6, double 0x3FDB877C57B1C000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD22642415D47384, double 0x3FDC043859E30000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBCDBC76A2753B99B, double 0x3FDC819DC2D46000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD4DA93AE3A5F451, double 0x3FDCFFAE611AE000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD450E785694A8C6, double 0x3FDD7E6C0ABC4000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D4C56138C894641, double 0x3FDDFDD89D586000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D45669DF6A2B592, double 0x3FDE7DF5FE538000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBCFEA92D9E0E8AC2, double 0x3FDEFEC61B012000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D4A0331AF2E6FEA, double 0x3FDF804AE8D0C000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3CF9518CE032F41D, double 0x3FE0014332BE0000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD3B3B3864C60011, double 0x3FE042BD4B9A8000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD2103E8F00D41C8, double 0x3FE08494C66B9000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D465BE75CC3DA17, double 0x3FE0C6CAAF0C5000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D43676289CD3DD4, double 0x3FE1096015DEE000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD441DFC7D7C3321, double 0x3FE14C560FE69000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D3E0CDA8BD74461, double 0x3FE18FADB6E2D000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D32A606046AD444, double 0x3FE1D368296B5000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D4F9EA977A639C0, double 0x3FE217868B0C3000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD250520A377C7EC, double 0x3FE25C0A0463C000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D06E3CB71B554E7, double 0x3FE2A0F3C3407000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBCF4275F1035E5E8, double 0x3FE2E644FAC05000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBCF4275F1035E5E8, double 0x3FE2E644FAC05000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD2979A5DB68721D, double 0x3FE32BFEE370F000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D41EE969A95F529, double 0x3FE37222BB707000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D4BB4B69336B66E, double 0x3FE3B8B1C68FA000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D2D5E6A8A4FB059, double 0x3FE3FFAD4E74F000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D33106E404CABB7, double 0x3FE44716A2C08000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D33106E404CABB7, double 0x3FE44716A2C08000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD49BCAF1AA4168A, double 0x3FE48EEF19318000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D31646B761C48DE, double 0x3FE4D7380DCC4000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D42F0C0BFE9DBEC, double 0x3FE51FF2E3021000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D429904613E33C0, double 0x3FE5692101D9B000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D31D406DB502403, double 0x3FE5B2C3DA197000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D31D406DB502403, double 0x3FE5B2C3DA197000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD3125D6CBCD1095, double 0x3FE5FCDCE2728000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD4BD9B32266D92C, double 0x3FE6476D98ADA000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D354243B21709CE, double 0x3FE6927781D93000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D354243B21709CE, double 0x3FE6927781D93000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD3CE60916E52E91, double 0x3FE6DDFC2A790000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D4F1F5AE718F241, double 0x3FE729FD26B70000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD46EB9612E0B4F3, double 0x3FE7767C12968000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD46EB9612E0B4F3, double 0x3FE7767C12968000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D4FED21F9CB2CC5, double 0x3FE7C37A9227E000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D47F5DC57266758, double 0x3FE810FA51BF6000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D47F5DC57266758, double 0x3FE810FA51BF6000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D45B338360C2AE2, double 0x3FE85EFD062C6000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD496FC8F4B56502, double 0x3FE8AD846CF37000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD496FC8F4B56502, double 0x3FE8AD846CF37000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD3BDC81C4DB3134, double 0x3FE8FC924C89B000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D436C101EE13440, double 0x3FE94C287492C000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D436C101EE13440, double 0x3FE94C287492C000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D3E41FA0A62E6AE, double 0x3FE99C48BE206000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD1D97EE9124773B, double 0x3FE9ECF50BF44000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD1D97EE9124773B, double 0x3FE9ECF50BF44000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD13F94E00E7D6BC, double 0x3FEA3E2F4AC44000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD46879FA00B120A, double 0x3FEA8FF971811000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD46879FA00B120A, double 0x3FEA8FF971811000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D31659D8E2D7D38, double 0x3FEAE255819F0000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D41E5E0AE0D3F8A, double 0x3FEB35458761D000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D41E5E0AE0D3F8A, double 0x3FEB35458761D000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D4484A15BABCF88, double 0x3FEB88CB9A2AB000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D4484A15BABCF88, double 0x3FEB88CB9A2AB000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D2871A7610E40BD, double 0x3FEBDCE9DCC96000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD42D90E5EDAECEE, double 0x3FEC31A27DD01000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD42D90E5EDAECEE, double 0x3FEC31A27DD01000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD45DD31D962D373, double 0x3FEC86F7B7EA5000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD45DD31D962D373, double 0x3FEC86F7B7EA5000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD49AD57391924A7, double 0x3FECDCEBD2374000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD33167CCC538261, double 0x3FED338120A6E000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD33167CCC538261, double 0x3FED338120A6E000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D2C7A4FF65DDBC9, double 0x3FED8ABA045B0000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D2C7A4FF65DDBC9, double 0x3FED8ABA045B0000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD3F9AB3CF74BABA, double 0x3FEDE298EC0BB000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD3F9AB3CF74BABA, double 0x3FEDE298EC0BB000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D452842C1C1E586, double 0x3FEE3B20546F5000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D452842C1C1E586, double 0x3FEE3B20546F5000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3CF3C6764FC87B4A, double 0x3FEE9452C8A71000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3CF3C6764FC87B4A, double 0x3FEE9452C8A71000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD3A0976C0A2827D, double 0x3FEEEE32E2AED000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD3A0976C0A2827D, double 0x3FEEEE32E2AED000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD4A45314DC4FC42, double 0x3FEF48C34BD1F000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD4A45314DC4FC42, double 0x3FEF48C34BD1F000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D3EF5D00E390A00, double 0x3FEFA406BD244000 }, %"struct.bucle_libm_rt::NumberPair" { double 0.000000e+00, double 1.000000e+00 }], align 16
@_ZN17bucle_libm_rt_powL9EXP2_MID1E = internal unnamed_addr constant [64 x %"struct.bucle_libm_rt::fputil::TripleDouble"] [%"struct.bucle_libm_rt::fputil::TripleDouble" { double 0.000000e+00, double 0.000000e+00, double 1.000000e+00 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0xB919085B0A3D74D5, double 0xBC719083535B085D, double 0x3FF02C9A3E778061 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x39105FF94F8D257E, double 0x3C8D73E2A475B465, double 0x3FF059B0D3158574 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x39015820D96B414F, double 0x3C6186BE4BB284FF, double 0x3FF0874518759BC8 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0xB9367C9BD6EBF74C, double 0x3C98A62E4ADC610B, double 0x3FF0B5586CF9890F }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0xB8E5AA76994E9DDB, double 0x3C403A1727C57B53, double 0x3FF0E3EC32D3D1A2 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x3929D58B988F562D, double 0xBC96C51039449B3A, double 0x3FF11301D0125B51 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0xB932FE7BB4C76416, double 0xBC932FBF9AF1369E, double 0x3FF1429AAEA92DE0 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x3924F2406AA13FF0, double 0xBC819041B9D78A76, double 0x3FF172B83C7D517B }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x390AD36183926AE8, double 0x3C8E5B4C7B4968E4, double 0x3FF1A35BEB6FCB75 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x391EA62D0881B918, double 0x3C9E016E00A2643C, double 0x3FF1D4873168B9AA }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0xB90781DBC16F1EA4, double 0x3C8DC775814A8495, double 0x3FF2063B88628CD6 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0xB924D89F9AF532E0, double 0x3C99B07EB6C70573, double 0x3FF2387A6E756238 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x391277393A461B77, double 0x3C82BD339940E9D9, double 0x3FF26B4565E27CDD }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x390DE54485604690, double 0x3C8612E8AFAD1255, double 0x3FF29E9DF51FDEE1 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0xB91EE9D8F8CB9307, double 0x3C90024754DB41D5, double 0x3FF2D285A6E4030B }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x3917B7B2F09CD0D9, double 0x3C86F46AD23182E4, double 0x3FF306FE0A31B715 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0xB93406A2EA6CFC6B, double 0x3C932721843659A6, double 0x3FF33C08B26416FF }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x39387E3E12516BFA, double 0xBC963AEABF42EAE2, double 0x3FF371A7373AA9CB }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x3909B0B1FF17C296, double 0xBC75E436D661F5E3, double 0x3FF3A7DB34E59FF7 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0xB92808BA68FA8FB7, double 0x3C8ADA0911F09EBC, double 0x3FF3DEA64C123422 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0xB8D32B43EAFC6518, double 0xBC5EF3691C309278, double 0x3FF4160A21F72E2A }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0xB8D0AC312DE3D922, double 0x3C489B7A04EF80D0, double 0x3FF44E086061892D }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x390E1EEBAE743AC0, double 0x3C73C1A3B69062F0, double 0x3FF486A2B5C13CD0 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x38EC06C7745C2B39, double 0x3C7D4397AFEC42E2, double 0x3FF4BFDAD5362A27 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0xB8F1AA1FD7B685CD, double 0xBC94B309D25957E3, double 0x3FF4F9B2769D2CA7 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x390FA733951F214C, double 0xBC807ABE1DB13CAD, double 0x3FF5342B569D4F82 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0xB90FF86852A613FF, double 0x3C99BB2C011D93AD, double 0x3FF56F4736B527DA }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0xB92744EE506FDAFE, double 0x3C96324C054647AD, double 0x3FF5AB07DD485429 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0xB9395F9AB75FA7D6, double 0x3C9BA6F93080E65E, double 0x3FF5E76F15AD2148 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x3905D8E757CFB991, double 0xBC9383C17E40B497, double 0x3FF6247EB03A5585 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x3934A337F4DC0A3B, double 0xBC9BB60987591C34, double 0x3FF6623882552225 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x39357D3E3ADEC175, double 0xBC9BDD3413B26456, double 0x3FF6A09E667F3BCD }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x38CA59F88ABBE778, double 0xBC6BBE3A683C88AB, double 0x3FF6DFB23C651A2F }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0xB92269796953A4C3, double 0xBC816E4786887A99, double 0x3FF71F75E8EC5F74 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0xB938F8E7FA19E5E8, double 0xBC90245957316DD3, double 0x3FF75FEB564267C9 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0xB8E4217A932D10D4, double 0xBC841577EE04992F, double 0x3FF7A11473EB0187 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x38F70A1427F8FCDF, double 0x3C705D02BA15797E, double 0x3FF7E2F336CF4E62 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x38F0F6AD65CBBAC1, double 0xBC9D4C1DD41532D8, double 0x3FF82589994CCE13 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0xB92F16F65181D921, double 0xBC9FC6F89BD4F6BA, double 0x3FF868D99B4492ED }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0xB9130644A7836333, double 0x3C96E9F156864B27, double 0x3FF8ACE5422AA0DB }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x38D3BF26D2B85163, double 0x3C85CC13A2E3976C, double 0x3FF8F1AE99157736 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x390697E257AC0DB2, double 0xBC675FC781B57EBC, double 0x3FF93737B0CDC5E5 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x3937EDB9D7144B6F, double 0xBC9D185B7C1B85D1, double 0x3FF97D829FDE4E50 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x3916376B7943085C, double 0x3C7C7C46B071F2BE, double 0x3FF9C49182A3F090 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x392354084551B4FB, double 0xBC9359495D1CD533, double 0x3FFA0C667B5DE565 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0xB90BFD7ADFD63F48, double 0xBC9D2F6EDB8D41E1, double 0x3FFA5503B23E255D }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x3928B16AE39E8CB9, double 0x3C90FAC90EF7FD31, double 0x3FFA9E6B5579FDBF }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x393A7FBC3AE675EA, double 0x3C97A1CD345DCC81, double 0x3FFAE89F995AD3AD }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x3902BABC0EDDA4D9, double 0xBC62805E3084D708, double 0x3FFB33A2B84F15FB }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x390AA64481E1AB72, double 0xBC75584F7E54AC3B, double 0x3FFB7F76F2FB5E47 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x3929A164050E1258, double 0x3C823DD07A2D9E84, double 0x3FFBCC1E904BC1D2 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x39199E51125928DA, double 0x3C811065895048DD, double 0x3FFC199BDD85529C }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0xB92FC44C329D5CB2, double 0x3C92884DFF483CAD, double 0x3FFC67F12E57D14B }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x391D8765566B032E, double 0x3C7503CBD1E949DB, double 0x3FFCB720DCEF9069 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0xB93E7044039DA0F6, double 0xBC9CBC3743797A9C, double 0x3FFD072D4A07897C }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0xB90AB053B05531FC, double 0x3C82ED02D75B3707, double 0x3FFD5818DCFBA487 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x3937F6246F0EC615, double 0x3C9C2300696DB532, double 0x3FFDA9E603DB3285 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x393B7225A944EFD6, double 0xBC91A5CD4F184B5C, double 0x3FFDFC97337B9B5F }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x3921E92CB3C2D278, double 0x3C839E8980A9CC8F, double 0x3FFE502EE78B3FF6 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0xB92FC0F242BBF3DE, double 0xBC9E9C23179C2893, double 0x3FFEA4AFA2A490DA }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x393F6DD5D229FF69, double 0x3C9DC7F486A4B6B0, double 0x3FFEFA1BEE615A27 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0xB914019BFFC80EF3, double 0x3C99D3E12DD8A18B, double 0x3FFF50765B6E4540 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x38FDC060C36F7651, double 0x3C874853F3A5931E, double 0x3FFFA7C1819E90D8 }], align 16
@_ZN17bucle_libm_rt_tan4math31range_reduction_double_internal17SIN_K_PI_OVER_128E = internal unnamed_addr constant [256 x %"struct.bucle_libm_rt::NumberPair"] [%"struct.bucle_libm_rt::NumberPair" zeroinitializer, %"struct.bucle_libm_rt::NumberPair" { double 0xBBFB1D63091A0130, double 0x3F992155F7A3667E }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC2912BD0D569A90, double 0x3FA91F65F10DD814 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC49A088A8BF6B2C, double 0x3FB2D52092CE19F6 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC3E2718D26ED688, double 0x3FB917A6BC29B42C }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C4A2704729AE56D, double 0x3FBF564E56A9730E }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C513000A89A11E0, double 0x3FC2C8106E8E613A }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C6531FF779DDAC6, double 0x3FC5E214448B3FC6 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC626D19B9FF8D82, double 0x3FC8F8B83C69A60B }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC1AF1439E521935, double 0x3FCC0B826A7E4F63 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC642DEEF11DA2C4, double 0x3FCF19F97B215F1B }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C7824C20AB7AA9A, double 0x3FD111D262B1F677 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC75D28DA2C4612D, double 0x3FD294062ED59F06 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C70C97C4AFA2518, double 0x3FD4135C94176601 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC1EFDC0D58CF620, double 0x3FD58F9A75AB1FDD }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC744B19E0864C5D, double 0x3FD7088530FA459F }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC672CEDD3D5A610, double 0x3FD87DE2A6AEA963 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C66DA81290BDBAB, double 0x3FD9EF7943A8ED8A }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C65B362CB974183, double 0x3FDB5D1009E15CC0 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C56850E59C37F8F, double 0x3FDCC66E9931C45E }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C5E0D891D3C6841, double 0x3FDE2B5D3806F63B }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC32EC1FC1B776B8, double 0x3FDF8BA4DBF89ABA }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC8A5A014347406C, double 0x3FE073879922FFEE }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC8EF23B69ABE4F1, double 0x3FE11EB3541B4B23 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C8B25DD267F6600, double 0x3FE1C73B39AE68C8 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC85DA743EF3770C, double 0x3FE26D054CDD12DF }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC6EFCC626F74A6F, double 0x3FE30FF7FCE17035 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C7E3E25E3954964, double 0x3FE3AFFA292050B9 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C68076A2CFDC6B3, double 0x3FE44CF325091DD6 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C63C293EDCEB327, double 0x3FE4E6CABBE3E5E9 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC875720992BFBB2, double 0x3FE57D69348CECA0 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC7251B352FF2A37, double 0x3FE610B7551D2CDF }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC8BDD3413B26456, double 0x3FE6A09E667F3BCD }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C80D4EF0F1D915C, double 0x3FE72D0837EFFF96 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC70F537ACDF0AD7, double 0x3FE7B5DF226AAFAF }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC76F420F8EA3475, double 0x3FE83B0E0BFF976E }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC82C5E12ED1336D, double 0x3FE8BC806B151741 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C83D419A920DF0B, double 0x3FE93A22499263FB }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC830EE286712474, double 0x3FE9B3E047F38741 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC7128BB015DF175, double 0x3FEA29A7A0462782 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C39F630E8B6DAC8, double 0x3FEA9B66290EA1A3 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC8926DA300FFCCE, double 0x3FEB090A58150200 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC8BC69F324E6D61, double 0x3FEB728345196E3E }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC8825A732AC700A, double 0x3FEBD7C0AC6F952A }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC76E0B1757C8D07, double 0x3FEC38B2F180BDB1 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC52FB761E946603, double 0x3FEC954B213411F5 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC5E7B6BB5AB58AE, double 0x3FECED7AF43CC773 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC84EF5295D25AF2, double 0x3FED4134D14DC93A }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C7457E610231AC2, double 0x3FED906BCF328D46 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C883C37C6107DB3, double 0x3FEDDB13B6CCC23C }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC8014C76C126527, double 0x3FEE212104F686E5 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC616B56F2847754, double 0x3FEE6288EC48E112 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C8760B1E2E3F81E, double 0x3FEE9F4156C62DDA }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C7E82C791F59CC2, double 0x3FEED740E7684963 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C752C7ADC6B4989, double 0x3FEF0A7EFB9230D7 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC7D7BAFB51F72E6, double 0x3FEF38F3AC64E589 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C7562172A361FD3, double 0x3FEF6297CFF75CB0 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C7AB256778FFCB6, double 0x3FEF8764FA714BA9 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC87A0A8CA13571F, double 0x3FEFA7557F08A517 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C81EC8668ECACEE, double 0x3FEFC26470E19FD3 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC887DF6378811C7, double 0x3FEFD88DA3D12526 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C6521ECD0C67E35, double 0x3FEFE9CDAD01883A }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC6C57BC2E24AA15, double 0x3FEFF621E3796D7E }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC81354D4556E4CB, double 0x3FEFFD886084CD0D }, %"struct.bucle_libm_rt::NumberPair" { double 0.000000e+00, double 1.000000e+00 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC81354D4556E4CB, double 0x3FEFFD886084CD0D }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC6C57BC2E24AA15, double 0x3FEFF621E3796D7E }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C6521ECD0C67E35, double 0x3FEFE9CDAD01883A }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC887DF6378811C7, double 0x3FEFD88DA3D12526 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C81EC8668ECACEE, double 0x3FEFC26470E19FD3 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC87A0A8CA13571F, double 0x3FEFA7557F08A517 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C7AB256778FFCB6, double 0x3FEF8764FA714BA9 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C7562172A361FD3, double 0x3FEF6297CFF75CB0 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC7D7BAFB51F72E6, double 0x3FEF38F3AC64E589 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C752C7ADC6B4989, double 0x3FEF0A7EFB9230D7 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C7E82C791F59CC2, double 0x3FEED740E7684963 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C8760B1E2E3F81E, double 0x3FEE9F4156C62DDA }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC616B56F2847754, double 0x3FEE6288EC48E112 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC8014C76C126527, double 0x3FEE212104F686E5 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C883C37C6107DB3, double 0x3FEDDB13B6CCC23C }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C7457E610231AC2, double 0x3FED906BCF328D46 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC84EF5295D25AF2, double 0x3FED4134D14DC93A }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC5E7B6BB5AB58AE, double 0x3FECED7AF43CC773 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC52FB761E946603, double 0x3FEC954B213411F5 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC76E0B1757C8D07, double 0x3FEC38B2F180BDB1 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC8825A732AC700A, double 0x3FEBD7C0AC6F952A }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC8BC69F324E6D61, double 0x3FEB728345196E3E }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC8926DA300FFCCE, double 0x3FEB090A58150200 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C39F630E8B6DAC8, double 0x3FEA9B66290EA1A3 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC7128BB015DF175, double 0x3FEA29A7A0462782 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC830EE286712474, double 0x3FE9B3E047F38741 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C83D419A920DF0B, double 0x3FE93A22499263FB }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC82C5E12ED1336D, double 0x3FE8BC806B151741 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC76F420F8EA3475, double 0x3FE83B0E0BFF976E }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC70F537ACDF0AD7, double 0x3FE7B5DF226AAFAF }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C80D4EF0F1D915C, double 0x3FE72D0837EFFF96 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC8BDD3413B26456, double 0x3FE6A09E667F3BCD }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC7251B352FF2A37, double 0x3FE610B7551D2CDF }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC875720992BFBB2, double 0x3FE57D69348CECA0 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C63C293EDCEB327, double 0x3FE4E6CABBE3E5E9 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C68076A2CFDC6B3, double 0x3FE44CF325091DD6 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C7E3E25E3954964, double 0x3FE3AFFA292050B9 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC6EFCC626F74A6F, double 0x3FE30FF7FCE17035 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC85DA743EF3770C, double 0x3FE26D054CDD12DF }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C8B25DD267F6600, double 0x3FE1C73B39AE68C8 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC8EF23B69ABE4F1, double 0x3FE11EB3541B4B23 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC8A5A014347406C, double 0x3FE073879922FFEE }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC32EC1FC1B776B8, double 0x3FDF8BA4DBF89ABA }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C5E0D891D3C6841, double 0x3FDE2B5D3806F63B }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C56850E59C37F8F, double 0x3FDCC66E9931C45E }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C65B362CB974183, double 0x3FDB5D1009E15CC0 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C66DA81290BDBAB, double 0x3FD9EF7943A8ED8A }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC672CEDD3D5A610, double 0x3FD87DE2A6AEA963 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC744B19E0864C5D, double 0x3FD7088530FA459F }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC1EFDC0D58CF620, double 0x3FD58F9A75AB1FDD }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C70C97C4AFA2518, double 0x3FD4135C94176601 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC75D28DA2C4612D, double 0x3FD294062ED59F06 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C7824C20AB7AA9A, double 0x3FD111D262B1F677 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC642DEEF11DA2C4, double 0x3FCF19F97B215F1B }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC1AF1439E521935, double 0x3FCC0B826A7E4F63 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC626D19B9FF8D82, double 0x3FC8F8B83C69A60B }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C6531FF779DDAC6, double 0x3FC5E214448B3FC6 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C513000A89A11E0, double 0x3FC2C8106E8E613A }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C4A2704729AE56D, double 0x3FBF564E56A9730E }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC3E2718D26ED688, double 0x3FB917A6BC29B42C }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC49A088A8BF6B2C, double 0x3FB2D52092CE19F6 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC2912BD0D569A90, double 0x3FA91F65F10DD814 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBBFB1D63091A0130, double 0x3F992155F7A3667E }, %"struct.bucle_libm_rt::NumberPair" zeroinitializer, %"struct.bucle_libm_rt::NumberPair" { double 0x3BFB1D63091A0130, double 0xBF992155F7A3667E }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C2912BD0D569A90, double 0xBFA91F65F10DD814 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C49A088A8BF6B2C, double 0xBFB2D52092CE19F6 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C3E2718D26ED688, double 0xBFB917A6BC29B42C }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC4A2704729AE56D, double 0xBFBF564E56A9730E }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC513000A89A11E0, double 0xBFC2C8106E8E613A }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC6531FF779DDAC6, double 0xBFC5E214448B3FC6 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C626D19B9FF8D82, double 0xBFC8F8B83C69A60B }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C1AF1439E521935, double 0xBFCC0B826A7E4F63 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C642DEEF11DA2C4, double 0xBFCF19F97B215F1B }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC7824C20AB7AA9A, double 0xBFD111D262B1F677 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C75D28DA2C4612D, double 0xBFD294062ED59F06 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC70C97C4AFA2518, double 0xBFD4135C94176601 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C1EFDC0D58CF620, double 0xBFD58F9A75AB1FDD }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C744B19E0864C5D, double 0xBFD7088530FA459F }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C672CEDD3D5A610, double 0xBFD87DE2A6AEA963 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC66DA81290BDBAB, double 0xBFD9EF7943A8ED8A }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC65B362CB974183, double 0xBFDB5D1009E15CC0 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC56850E59C37F8F, double 0xBFDCC66E9931C45E }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC5E0D891D3C6841, double 0xBFDE2B5D3806F63B }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C32EC1FC1B776B8, double 0xBFDF8BA4DBF89ABA }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C8A5A014347406C, double 0xBFE073879922FFEE }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C8EF23B69ABE4F1, double 0xBFE11EB3541B4B23 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC8B25DD267F6600, double 0xBFE1C73B39AE68C8 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C85DA743EF3770C, double 0xBFE26D054CDD12DF }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C6EFCC626F74A6F, double 0xBFE30FF7FCE17035 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC7E3E25E3954964, double 0xBFE3AFFA292050B9 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC68076A2CFDC6B3, double 0xBFE44CF325091DD6 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC63C293EDCEB327, double 0xBFE4E6CABBE3E5E9 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C875720992BFBB2, double 0xBFE57D69348CECA0 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C7251B352FF2A37, double 0xBFE610B7551D2CDF }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C8BDD3413B26456, double 0xBFE6A09E667F3BCD }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC80D4EF0F1D915C, double 0xBFE72D0837EFFF96 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C70F537ACDF0AD7, double 0xBFE7B5DF226AAFAF }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C76F420F8EA3475, double 0xBFE83B0E0BFF976E }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C82C5E12ED1336D, double 0xBFE8BC806B151741 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC83D419A920DF0B, double 0xBFE93A22499263FB }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C830EE286712474, double 0xBFE9B3E047F38741 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C7128BB015DF175, double 0xBFEA29A7A0462782 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC39F630E8B6DAC8, double 0xBFEA9B66290EA1A3 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C8926DA300FFCCE, double 0xBFEB090A58150200 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C8BC69F324E6D61, double 0xBFEB728345196E3E }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C8825A732AC700A, double 0xBFEBD7C0AC6F952A }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C76E0B1757C8D07, double 0xBFEC38B2F180BDB1 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C52FB761E946603, double 0xBFEC954B213411F5 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C5E7B6BB5AB58AE, double 0xBFECED7AF43CC773 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C84EF5295D25AF2, double 0xBFED4134D14DC93A }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC7457E610231AC2, double 0xBFED906BCF328D46 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC883C37C6107DB3, double 0xBFEDDB13B6CCC23C }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C8014C76C126527, double 0xBFEE212104F686E5 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C616B56F2847754, double 0xBFEE6288EC48E112 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC8760B1E2E3F81E, double 0xBFEE9F4156C62DDA }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC7E82C791F59CC2, double 0xBFEED740E7684963 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC752C7ADC6B4989, double 0xBFEF0A7EFB9230D7 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C7D7BAFB51F72E6, double 0xBFEF38F3AC64E589 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC7562172A361FD3, double 0xBFEF6297CFF75CB0 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC7AB256778FFCB6, double 0xBFEF8764FA714BA9 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C87A0A8CA13571F, double 0xBFEFA7557F08A517 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC81EC8668ECACEE, double 0xBFEFC26470E19FD3 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C887DF6378811C7, double 0xBFEFD88DA3D12526 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC6521ECD0C67E35, double 0xBFEFE9CDAD01883A }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C6C57BC2E24AA15, double 0xBFEFF621E3796D7E }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C81354D4556E4CB, double 0xBFEFFD886084CD0D }, %"struct.bucle_libm_rt::NumberPair" { double 0.000000e+00, double -1.000000e+00 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C81354D4556E4CB, double 0xBFEFFD886084CD0D }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C6C57BC2E24AA15, double 0xBFEFF621E3796D7E }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC6521ECD0C67E35, double 0xBFEFE9CDAD01883A }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C887DF6378811C7, double 0xBFEFD88DA3D12526 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC81EC8668ECACEE, double 0xBFEFC26470E19FD3 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C87A0A8CA13571F, double 0xBFEFA7557F08A517 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC7AB256778FFCB6, double 0xBFEF8764FA714BA9 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC7562172A361FD3, double 0xBFEF6297CFF75CB0 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C7D7BAFB51F72E6, double 0xBFEF38F3AC64E589 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC752C7ADC6B4989, double 0xBFEF0A7EFB9230D7 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC7E82C791F59CC2, double 0xBFEED740E7684963 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC8760B1E2E3F81E, double 0xBFEE9F4156C62DDA }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C616B56F2847754, double 0xBFEE6288EC48E112 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C8014C76C126527, double 0xBFEE212104F686E5 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC883C37C6107DB3, double 0xBFEDDB13B6CCC23C }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC7457E610231AC2, double 0xBFED906BCF328D46 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C84EF5295D25AF2, double 0xBFED4134D14DC93A }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C5E7B6BB5AB58AE, double 0xBFECED7AF43CC773 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C52FB761E946603, double 0xBFEC954B213411F5 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C76E0B1757C8D07, double 0xBFEC38B2F180BDB1 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C8825A732AC700A, double 0xBFEBD7C0AC6F952A }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C8BC69F324E6D61, double 0xBFEB728345196E3E }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C8926DA300FFCCE, double 0xBFEB090A58150200 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC39F630E8B6DAC8, double 0xBFEA9B66290EA1A3 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C7128BB015DF175, double 0xBFEA29A7A0462782 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C830EE286712474, double 0xBFE9B3E047F38741 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC83D419A920DF0B, double 0xBFE93A22499263FB }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C82C5E12ED1336D, double 0xBFE8BC806B151741 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C76F420F8EA3475, double 0xBFE83B0E0BFF976E }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C70F537ACDF0AD7, double 0xBFE7B5DF226AAFAF }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC80D4EF0F1D915C, double 0xBFE72D0837EFFF96 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C8BDD3413B26456, double 0xBFE6A09E667F3BCD }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C7251B352FF2A37, double 0xBFE610B7551D2CDF }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C875720992BFBB2, double 0xBFE57D69348CECA0 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC63C293EDCEB327, double 0xBFE4E6CABBE3E5E9 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC68076A2CFDC6B3, double 0xBFE44CF325091DD6 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC7E3E25E3954964, double 0xBFE3AFFA292050B9 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C6EFCC626F74A6F, double 0xBFE30FF7FCE17035 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C85DA743EF3770C, double 0xBFE26D054CDD12DF }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC8B25DD267F6600, double 0xBFE1C73B39AE68C8 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C8EF23B69ABE4F1, double 0xBFE11EB3541B4B23 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C8A5A014347406C, double 0xBFE073879922FFEE }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C32EC1FC1B776B8, double 0xBFDF8BA4DBF89ABA }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC5E0D891D3C6841, double 0xBFDE2B5D3806F63B }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC56850E59C37F8F, double 0xBFDCC66E9931C45E }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC65B362CB974183, double 0xBFDB5D1009E15CC0 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC66DA81290BDBAB, double 0xBFD9EF7943A8ED8A }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C672CEDD3D5A610, double 0xBFD87DE2A6AEA963 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C744B19E0864C5D, double 0xBFD7088530FA459F }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C1EFDC0D58CF620, double 0xBFD58F9A75AB1FDD }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC70C97C4AFA2518, double 0xBFD4135C94176601 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C75D28DA2C4612D, double 0xBFD294062ED59F06 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC7824C20AB7AA9A, double 0xBFD111D262B1F677 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C642DEEF11DA2C4, double 0xBFCF19F97B215F1B }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C1AF1439E521935, double 0xBFCC0B826A7E4F63 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C626D19B9FF8D82, double 0xBFC8F8B83C69A60B }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC6531FF779DDAC6, double 0xBFC5E214448B3FC6 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC513000A89A11E0, double 0xBFC2C8106E8E613A }, %"struct.bucle_libm_rt::NumberPair" { double 0xBC4A2704729AE56D, double 0xBFBF564E56A9730E }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C3E2718D26ED688, double 0xBFB917A6BC29B42C }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C49A088A8BF6B2C, double 0xBFB2D52092CE19F6 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3C2912BD0D569A90, double 0xBFA91F65F10DD814 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3BFB1D63091A0130, double 0xBF992155F7A3667E }], align 16
@_ZN17bucle_libm_rt_tan4math31range_reduction_double_internalL24ONE_TWENTY_EIGHT_OVER_PIE = internal unnamed_addr constant [64 x [4 x double]] [[4 x double] [double 0x4040000000000014, double 0x3CE7CC1B727220A8, double 0x39A4FE13ABE8FA9C, double 0xB66911F924EB5336], [4 x double] [double 0x4040000000145F30, double 0x3CEB727220A94FE0, double 0x39A3ABE8FA9A6EE0, double 0x364B6C52B3278872], [4 x double] [double 0x404000145F306DC8, double 0x3D0C882A53F84EB0, double 0xB9A70565911F9250, double 0x3664ACC9E21C8210], [4 x double] [double 0x40445F306DC9C884, double 0xBD05AC07B1505C14, double 0xB9C96447E493AD4C, double 0xB67B0EF1BEF806BA], [4 x double] [double 0xC03F246C6EFAB580, double 0xBCEEC54170565910, double 0xB9AF924EB53361E0, double 0x366C820FF28B1D5F], [4 x double] [double 0x403391054A7F09D4, double 0x3CFF47D4D377036C, double 0x39B8A5664F10E410, double 0x365FE5163ABDEBBC], [4 x double] [double 0x401529FC2757D1F4, double 0x3CD34DDC0DB62958, double 0x39993C439041FE50, double 0x36563ABDEBBC561B], [4 x double] [double 0xBFEEC54170565910, double 0xBCAF924EB53361E0, double 0x396C820FF28B1D60, double 0xB620A21D4F246DC9], [4 x double] [double 0xC04505C1596447E4, double 0xBCF275A99B0EF1C0, double 0x39B07F9458EAF7B0, double 0xB670EA79236E4717], [4 x double] [double 0xC00596447E493AD4, double 0xBCB9B0EF1BEF806C, double 0x39563ABDEBBC561C, double 0xB601B7238B7B645A], [4 x double] [double 0x404BB81B6C52B328, double 0xBCEDE37DF00D74E4, double 0x39A5EF5DE2B0DB94, double 0xB66C8E2DED916900], [4 x double] [double 0x404B6C52B3278874, double 0xBD0F7C035D38A844, double 0x39C778AC36E48DC8, double 0xB676F6C8B47FE6DB], [4 x double] [double 0x4042B32788720840, double 0xBCDAE9C5421443A8, double 0xB99E48DB91C5BDB4, double 0x365D2E006492EEA1], [4 x double] [double 0xC048778DF7C035D4, double 0x3CED5EF5DE2B0DB8, double 0x39A2371D2126E970, double 0x35F924BBA8274648], [4 x double] [double 0xC03BEF806BA71508, double 0xBCD443A9E48DB91C, double 0xB976F6C8B47FE6DC, double 0x36277504E8C90E7F], [4 x double] [double 0xBFDAE9C5421443A8, double 0xBC9E48DB91C5BDB4, double 0x395D2E006492EEA0, double 0x3603A32439FC3BD6], [4 x double] [double 0xC0438A84288753C8, double 0xBD01B7238B7B645C, double 0x39CC00C925DD413C, double 0xB68CDBC603C429C7], [4 x double] [double 0xC020A21D4F246DC8, double 0xBCDC5BDB22D1FF9C, double 0x39825DD413A32438, double 0x364FC3BD63962535], [4 x double] [double 0xC02D4F246DC8E2E0, double 0x3CE26E9700324978, double 0xB995F62E6DE301E4, double 0x365EB1CB129A73EF], [4 x double] [double 0xC03236E4716F6C8C, double 0x3CE7003249775050, double 0xB9A736F180F10A70, double 0xB66A76B2C608BBEE], [4 x double] [double 0x403B8E909374B800, double 0x3CF924BBA8274648, double 0x399CFE1DEB1CB128, double 0x365A73EE88235F53], [4 x double] [double 0x40309374B801924C, double 0xBCD15F62E6DE3020, double 0x399DEB1CB129A740, double 0xB65177DCA0AD144C], [4 x double] [double 0xC0268FFCDB688AFC, double 0x3CDD1921CFE1DEB0, double 0x399CB129A73EE884, double 0xB65CA0AD144BB7B1], [4 x double] [double 0x3FF924BBA8274648, double 0x3C9CFE1DEB1CB128, double 0x395A73EE88235F54, double 0xB61144BB7B166390], [4 x double] [double 0xC04A22BEC5CDBC60, double 0xBCDE214E34ED658C, double 0xB95177DCA0AD144C, double 0x35F213A671C09AD1], [4 x double] [double 0x4003A32439FC3BD8, double 0xBCCC69DACB1822F0, double 0x3961AFA975DA2428, double 0xB616638FD94BA082], [4 x double] [double 0xC03B78C0788538D4, double 0x3CD29A73EE882360, double 0xB985A28976F62CC8, double 0x363C09AD17DF904E], [4 x double] [double 0x404FC3BD63962534, double 0x3CFCFBA208D7D4BC, double 0xB9B12EDEC598E3F8, double 0x367AD17DF904E647], [4 x double] [double 0xC014E34ED658C118, double 0x3CC046BEA5D76890, double 0x3973A671C09AD17C, double 0x363F904E64758E61], [4 x double] [double 0x40462534E7DD1048, double 0xBD0415A28976F62C, double 0xB9B8E3F652E82070, double 0x3653991D63983534], [4 x double] [double 0xC0363045DF7282B4, double 0xBCD44BB7B16638FC, double 0xB9994BA081BEC670, double 0x365D639835339F4A], [4 x double] [double 0x404D1046BEA5D768, double 0x3CF213A671C09AD0, double 0x39B7DF904E647590, double 0xB679F2B3182D8DEF], [4 x double] [double 0x402AFA975DA24274, double 0x3CD9C7026B45F7E4, double 0x3953991D63983534, double 0xB5F82D8DEE81D108], [4 x double] [double 0xC04A28976F62CC70, double 0xBD0FB29741037D8C, double 0xB9BB8A719F2B3184, double 0x367272117E2EF7E5], [4 x double] [double 0xC0476F62CC71FB28, double 0xBD0741037D8CDC54, double 0x39ACC1A99CFA4E44, double 0xB66D03A21036BE27], [4 x double] [double 0x404D338E04D68BF0, double 0xBCDBEC66E29C67CC, double 0x399339F49C845F8C, double 0xB63081B5F13801DA], [4 x double] [double 0x403C09AD17DF9050, double 0xBCF9B8A719F2B318, double 0xB986C6F740E8840C, double 0xB64AF89C00ED0004], [4 x double] [double 0x40468BEFC827323C, double 0xBD038CF9598C16C8, double 0x39C08BF177BF2508, double 0xB673801DA00087EA], [4 x double] [double 0xC04037D8CDC538D0, double 0x3CEA99CFA4E422FC, double 0x39877BF250763FF0, double 0x3642FFFBC0B301FE], [4 x double] [double 0xC048CDC538CF9598, double 0xBCF82D8DEE81D108, double 0xB97B5F13801DA000, double 0xB620FD33F8086877], [4 x double] [double 0xC024E33E566305B0, double 0xBCEBDD03A21036C0, double 0x39AD8FFC4BFFEF04, double 0xB6633F80868773A5], [4 x double] [double 0xC03F2B3182D8DEE8, double 0xBCBD1081B5F13800, double 0xB97DA00087E99FC0, double 0xB610D0EE74A5F593], [4 x double] [double 0xC048C16C6F740E88, double 0xBCE036BE27003B40, double 0xB920FD33F8086878, double 0x35D8B5A0A6D1F6D3], [4 x double] [double 0x4043908BF177BF24, double 0x3D00763FF12FFFBC, double 0x3976603FBCBC462C, double 0x3636829B47DB4DA0], [4 x double] [double 0x4037E2EF7E4A0EC8, double 0xBC7DA00087E99FC0, double 0xB910D0EE74A5F594, double 0x35D1F6D367ECF27D], [4 x double] [double 0xC03081B5F13801DC, double 0x3CFFFF7816603FBC, double 0x39A788C5AD053690, double 0xB6425930261B069F], [4 x double] [double 0xC04AF89C00ED0004, double 0xBCDFA67F010D0EE8, double 0x3986B414DA3EDA6C, double 0x363FB3C9F2C26DD4], [4 x double] [double 0xC04C00ED00043F4C, double 0xBCFFC04343B9D298, double 0x3984DA3EDA6CFDA0, double 0xB64B069EC9161738], [4 x double] [double 0x4042FFFBC0B301FC, double 0x3D0E5E2316B414DC, double 0xB9CC125930261B08, double 0x3686136E9E8C7ECD], [4 x double] [double 0xC020FD33F8086878, double 0x3CD8B5A0A6D1F6D4, double 0xB9830261B069EC90, double 0xB6461738132C3403], [4 x double] [double 0xC039FC04343B9D28, double 0xBCF7D64B824B2604, double 0xB9A86C1A7B24585C, double 0xB65C09961A015D29], [4 x double] [double 0xC010D0EE74A5F594, double 0x3CD1F6D367ECF27C, double 0x3986136E9E8C7ECC, double 0x3643CBFD45AEA4F7], [4 x double] [double 0xC04DCE94BEB25C14, double 0x3D0A6CFD9E4F9614, double 0xB9B22C2E70265868, double 0xB615D28AD8453814], [4 x double] [double 0xC044BEB25C125930, double 0xBCD30D834F648B0C, double 0x3978FD9A797FA8B4, double 0x363D49EEB1FAF97C], [4 x double] [double 0x403B47DB4D9FB3C8, double 0x3CFF2C26DD3D18FC, double 0x39B9A797FA8B5D48, double 0x367EEB1FAF97C5ED], [4 x double] [double 0xC0425930261B06A0, double 0x3D036E9E8C7ECD3C, double 0x39B7FA8B5D49EEB0, double 0x367FAF97C5ECF41D], [4 x double] [double 0x403FB3C9F2C26DD4, double 0xBCC738132C3402BC, double 0x398AEA4F758FD7CC, double 0xB60D0985F18C10EB], [4 x double] [double 0xC04B069EC9161738, double 0xBCC32C3402BA515C, double 0x397EEB1FAF97C5EC, double 0x362E839CFBC52949], [4 x double] [double 0xC04EC9161738132C, double 0xBCDA015D28AD8454, double 0x397FAF97C5ECF41C, double 0x362CFBC529497536], [4 x double] [double 0xC0461738132C3404, double 0x3D045AEA4F758FD8, double 0xB99A0E84C2F8C608, double 0xB63D6B5B45650128], [4 x double] [double 0x402FB34F2FF516BC, double 0xBCE6C229C0A0D074, double 0xB9730BE31821D6B4, double 0xB63B4565012813B8], [4 x double] [double 0x4043CBFD45AEA4F8, double 0xBCF4E050683A130C, double 0x397CE7DE294A4BA8, double 0x363AFED7EC47E357], [4 x double] [double 0xC015D28AD8453814, double 0xBC9A0E84C2F8C608, double 0xB93D6B5B45650128, double 0xB5B3B81CA8BDEA7F], [4 x double] [double 0xC0415B08A7028340, double 0xBD0D0985F18C10EC, double 0x39B4A4BA9AFED7EC, double 0x3651F8D5D0856033]], align 16
@__const._ZNK17bucle_libm_rt_tan4math31range_reduction_double_internal19LargeRangeReduction8accurateEv.PI_OVER_128_F128 = private unnamed_addr constant %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -133, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -4267615245585081135, i64 -3958705157555305932] } } }, align 8
@__const._ZN17bucle_libm_rt_tan12_GLOBAL__N_18tan_evalERKNS_6fputil11DyadicFloatILy128EEE.TAN_COEFFS = private unnamed_addr constant [9 x %"struct.bucle_libm_rt::fputil::DyadicFloat"] [%"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -127, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 0, i64 -9223372036854775808] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -129, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6148914691236517205, i64 -6148914691236517206] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -130, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -8608480567731124087, i64 -8608480567731124088] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -132, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -3396543353254457123, i64 -2518126968792097523] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -133, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 7736570971301819002, i64 -5537276616129392743] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -134, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -2698187539452260662, i64 -7982882474662173574] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -136, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -1871576714909950020, i64 -1483399031623320145] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -137, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 1065575500461742449, i64 -4696777045669112395] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -138, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 1957596769649065226, i64 -7301440829330414959] } } }], align 16
@_ZN17bucle_libm_rt_tan4math31range_reduction_double_internalL22SIN_K_PI_OVER_128_F128E = internal unnamed_addr constant [65 x %"struct.bucle_libm_rt::fputil::DyadicFloat"] [%"struct.bucle_libm_rt::fputil::DyadicFloat" zeroinitializer, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -133, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -4235092514175922388, i64 -3960159695578861623] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -132, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 7644743042569359729, i64 -3964522783949414601] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -131, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -615458190766885436, i64 -7590530652771996059] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -131, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -4091119449552227447, i64 -3981967253739315442] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -131, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 8090481084352399927, i64 -382116895390142046] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -130, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 2966074853671422, i64 -7619946033341411053] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -130, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 4606887454819086605, i64 -5831983240432438618] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -130, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6685804814532401232, i64 -4051619107753142862] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -130, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 1061831011681862605, i64 -2279926060084946971] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -130, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 4765332098224642445, i64 -517971299071896198] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -129, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -7475598294795402490, i64 -8606780117043922172] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -129, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -5887427971829205164, i64 -7737129774044664507] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -129, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 3425373739989322763, i64 -6873930502241252839] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -129, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -9142424644262823874, i64 -6017702260597921808] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -129, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -7150608766173584456, i64 -5168960808991001226] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -129, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 3540606273659460663, i64 -4328217397534452083] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -129, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6335842581201722652, i64 -3495978458621914771] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -129, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 3903698885296402480, i64 -2672745301870771877] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -129, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 2914618528457478605, i64 -1859013812151979852] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -129, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 7802743516694253342, i64 -1055274150887565072] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -129, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 2864426325531211985, i64 -262010460795711526] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -4623060363363480897, i64 -8963222323985421132] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -5146828758499932084, i64 -8577779899608525791] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -4925583476696725401, i64 -8198282170225769628] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -5658736024626282130, i64 -7824957731078998716] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 1859643897723463110, i64 -7458031458850855160] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -2135206137866703256, i64 -7097724376207472157] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 4274311794150482766, i64 -6744253518662684480] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 1486027853416130723, i64 -6397831803843950434] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 2012223379129608524, i64 -6058667903238734571] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -1960525931960025902, i64 -5726966116498606374] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6448461645324402335, i64 -5402926248376769404] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -7070119585620691749, i64 -5086743488373149158] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6015346685892530851, i64 -4778608293159536912] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -4760180163081008169, i64 -4478706271855612272] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 4889261961858462315, i64 -4187218074224949849] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -8992241378810842587, i64 -3904319281858356614] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 2571328730823238826, i64 -3630180302410087010] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 8381174858623217554, i64 -3364966266950643987] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -706809269444919703, i64 -3108836930497996775] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 2646425533725111460, i64 -2861946575787131685] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 3177771339358028796, i64 -2624443920335901561] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 5411543833844625005, i64 -2396472026863153925] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -799203978883868656, i64 -2178168217113098607] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 1308161200889352541, i64 -1969663989137823820] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 1319881600599107887, i64 -1771084938087786618] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 1561981287876913187, i64 -1582550680557990558] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 9106562333884113281, i64 -1404174782535421627] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -8721007305662615525, i64 -1236064690991144185] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 7427136944769364758, i64 -1078321669158263299] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6536856265327552862, i64 -931040735534739596] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 1602257268029987013, i64 -794310606647799060] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 3204627080388017187, i64 -668213643614414360] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -4058369210235448901, i64 -552825802530047662] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 4973291241423448448, i64 -448216588715538904] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 2410168391851209263, i64 -354449014849699498] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 2695255942028334953, i64 -271579563012830805] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -1520319376071480386, i64 -199658150664030965] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -8012715633588931345, i64 -138728100572784067] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 4699804169268554223, i64 -88826114722943760] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 1109721915849409930, i64 -49982252204830551] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 4764402525700441406, i64 -22219911108759779] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6221535020768958258, i64 -5555814430906919] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -127, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 0, i64 -9223372036854775808] } } }], align 16
@__const._ZN17bucle_libm_rt_tan12_GLOBAL__N_118newton_raphson_divERKNS_6fputil11DyadicFloatILy128EEES3_d.TWO = private unnamed_addr constant %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -126, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 0, i64 -9223372036854775808] } } }, align 8
@.str.67 = private unnamed_addr constant [34 x i8] c"runtime error: out of memory in '\00", align 1
@.str.3.70 = private unnamed_addr constant [15 x i8] c"' cannot hold \00", align 1
@.str.6.73 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@bucle_arc_registry = linkonce_odr local_unnamed_addr global [64 x ptr] zeroinitializer, comdat
@bucle_arc_count = linkonce_odr local_unnamed_addr global i32 1, comdat
@.bucle_arc_site = private unnamed_addr constant [18 x i8] c"ARC type registry\00", align 1
@pool_current_page = internal unnamed_addr global [17 x ptr] zeroinitializer, align 16
@.str.78 = private unnamed_addr constant [5 x i8] c"free\00", align 1
@pool_empty_count = internal unnamed_addr global i32 0, align 4
@pool_empty_pages = internal unnamed_addr global ptr null, align 8
@.str.1.79 = private unnamed_addr constant [8 x i8] c"realloc\00", align 1
@pool_partial_pages = internal unnamed_addr global [17 x ptr] zeroinitializer, align 16
@.str.2.80 = private unnamed_addr constant [17 x i8] c"runtime error: '\00", align 1
@.str.4.82 = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@str = private unnamed_addr constant [2 x i8] c"'\00", align 1
@str.91 = private unnamed_addr constant [10 x i8] c" elements\00", align 1
@str.92 = private unnamed_addr constant [52 x i8] c"' of a block the program allocator did not allocate\00", align 1

; Function Attrs: nounwind uwtable
define noundef i32 @main() local_unnamed_addr #0 {
entry:
  %0 = alloca double, align 8
  %1 = alloca double, align 8
  %2 = alloca double, align 8
  %3 = alloca double, align 8
  %4 = alloca double, align 8
  %5 = alloca double, align 8
  %6 = alloca double, align 8
  %7 = alloca double, align 8
  %8 = alloca double, align 8
  %9 = alloca double, align 8
  tail call void @srand(i32 noundef 42) #36
  br label %sm_dispatch

sm_dispatch:                                      ; preds = %sm_dispatch.backedge, %entry
  %10 = phi i1 [ true, %entry ], [ false, %sm_dispatch.backedge ]
  %11 = phi i1 [ false, %entry ], [ %10, %sm_dispatch.backedge ]
  %12 = phi i1 [ false, %entry ], [ %.be248, %sm_dispatch.backedge ]
  %13 = phi i1 [ false, %entry ], [ %.be249, %sm_dispatch.backedge ]
  %14 = phi i1 [ false, %entry ], [ %.be250, %sm_dispatch.backedge ]
  %15 = phi i1 [ false, %entry ], [ %.be251, %sm_dispatch.backedge ]
  %16 = phi i1 [ false, %entry ], [ %.be252, %sm_dispatch.backedge ]
  %17 = phi i1 [ false, %entry ], [ %.be253, %sm_dispatch.backedge ]
  %18 = phi i1 [ false, %entry ], [ %.be254, %sm_dispatch.backedge ]
  %19 = phi i1 [ false, %entry ], [ %.be255, %sm_dispatch.backedge ]
  %20 = phi i1 [ false, %entry ], [ %.be256, %sm_dispatch.backedge ]
  %21 = phi i1 [ false, %entry ], [ %.be257, %sm_dispatch.backedge ]
  %22 = phi i1 [ false, %entry ], [ %.be258, %sm_dispatch.backedge ]
  %23 = phi i1 [ false, %entry ], [ %.be259, %sm_dispatch.backedge ]
  %24 = phi i1 [ false, %entry ], [ %.be260, %sm_dispatch.backedge ]
  %25 = phi i1 [ false, %entry ], [ %.be261, %sm_dispatch.backedge ]
  %26 = phi i1 [ false, %entry ], [ %.be262, %sm_dispatch.backedge ]
  %27 = phi i1 [ false, %entry ], [ %.be263, %sm_dispatch.backedge ]
  %28 = phi i1 [ false, %entry ], [ %.be264, %sm_dispatch.backedge ]
  %29 = phi i1 [ false, %entry ], [ %.be265, %sm_dispatch.backedge ]
  %30 = phi i1 [ false, %entry ], [ %.be266, %sm_dispatch.backedge ]
  %31 = phi i1 [ false, %entry ], [ %.be267, %sm_dispatch.backedge ]
  %32 = phi i1 [ false, %entry ], [ %.be268, %sm_dispatch.backedge ]
  %33 = phi i1 [ false, %entry ], [ %.be269, %sm_dispatch.backedge ]
  %34 = phi i1 [ false, %entry ], [ %.be270, %sm_dispatch.backedge ]
  %35 = phi i1 [ false, %entry ], [ %.be271, %sm_dispatch.backedge ]
  %36 = phi i1 [ false, %entry ], [ %.be272, %sm_dispatch.backedge ]
  %37 = phi i1 [ false, %entry ], [ %.be273, %sm_dispatch.backedge ]
  %38 = phi i1 [ false, %entry ], [ %.be274, %sm_dispatch.backedge ]
  %39 = phi i1 [ false, %entry ], [ %.be275, %sm_dispatch.backedge ]
  %40 = phi i1 [ false, %entry ], [ %.be276, %sm_dispatch.backedge ]
  %41 = phi i1 [ false, %entry ], [ %.be277, %sm_dispatch.backedge ]
  %42 = phi i1 [ false, %entry ], [ %.be278, %sm_dispatch.backedge ]
  %43 = phi i1 [ false, %entry ], [ %.be279, %sm_dispatch.backedge ]
  %44 = phi i1 [ false, %entry ], [ %.be280, %sm_dispatch.backedge ]
  %45 = phi i1 [ false, %entry ], [ %.be281, %sm_dispatch.backedge ]
  %46 = phi i1 [ false, %entry ], [ %.be282, %sm_dispatch.backedge ]
  %47 = phi i1 [ false, %entry ], [ %.be283, %sm_dispatch.backedge ]
  %48 = phi i1 [ false, %entry ], [ %.be284, %sm_dispatch.backedge ]
  %49 = phi i1 [ false, %entry ], [ %.be285, %sm_dispatch.backedge ]
  %50 = phi i1 [ false, %entry ], [ %.be286, %sm_dispatch.backedge ]
  %51 = phi i1 [ false, %entry ], [ %.be287, %sm_dispatch.backedge ]
  %52 = phi i1 [ false, %entry ], [ %.be288, %sm_dispatch.backedge ]
  %53 = phi i1 [ false, %entry ], [ %.be289, %sm_dispatch.backedge ]
  %54 = phi i1 [ false, %entry ], [ %.be290, %sm_dispatch.backedge ]
  %55 = phi i1 [ false, %entry ], [ %.be291, %sm_dispatch.backedge ]
  %.0185 = phi double [ undef, %entry ], [ %.0185.be, %sm_dispatch.backedge ]
  %.0184 = phi double [ undef, %entry ], [ %.0184.be, %sm_dispatch.backedge ]
  %.0183 = phi double [ undef, %entry ], [ %.0183.be, %sm_dispatch.backedge ]
  %.0166 = phi double [ undef, %entry ], [ %.0166.be, %sm_dispatch.backedge ]
  br i1 %10, label %sm_line10, label %sm_check20

sm_check20:                                       ; preds = %sm_dispatch
  br i1 %11, label %sm_dispatch.backedge, label %sm_check30

sm_check30:                                       ; preds = %sm_check20
  br i1 %12, label %sm_line30, label %sm_check40

sm_check40:                                       ; preds = %sm_check30
  br i1 %13, label %sm_line40, label %sm_check50

sm_check50:                                       ; preds = %sm_check40
  br i1 %14, label %sm_line50, label %sm_check60

sm_check60:                                       ; preds = %sm_check50
  br i1 %15, label %sm_line60, label %sm_check70

sm_check70:                                       ; preds = %sm_check60
  br i1 %16, label %sm_dispatch.backedge, label %sm_check80

sm_check80:                                       ; preds = %sm_check70
  br i1 %17, label %sm_line80, label %sm_check90

sm_check90:                                       ; preds = %sm_check80
  br i1 %18, label %sm_line90, label %sm_check100

sm_check100:                                      ; preds = %sm_check90
  br i1 %19, label %sm_line100, label %sm_check110

sm_check110:                                      ; preds = %sm_check100
  br i1 %20, label %sm_line110, label %sm_check120

sm_check120:                                      ; preds = %sm_check110
  br i1 %21, label %sm_dispatch.backedge, label %sm_check130

sm_check130:                                      ; preds = %sm_check120
  br i1 %22, label %sm_line130, label %sm_check140

sm_check140:                                      ; preds = %sm_check130
  br i1 %23, label %sm_line140, label %sm_check150

sm_check150:                                      ; preds = %sm_check140
  br i1 %24, label %sm_line150, label %sm_check160

sm_check160:                                      ; preds = %sm_check150
  br i1 %25, label %sm_line160, label %sm_check170

sm_check170:                                      ; preds = %sm_check160
  br i1 %26, label %sm_dispatch.backedge, label %sm_check180

sm_check180:                                      ; preds = %sm_check170
  br i1 %27, label %sm_line180, label %sm_check190

sm_check190:                                      ; preds = %sm_check180
  br i1 %28, label %sm_line190, label %sm_check200

sm_check200:                                      ; preds = %sm_check190
  br i1 %29, label %sm_line200, label %sm_check210

sm_check210:                                      ; preds = %sm_check200
  br i1 %30, label %sm_line210, label %sm_check220

sm_check220:                                      ; preds = %sm_check210
  br i1 %31, label %sm_dispatch.backedge, label %sm_check230

sm_check230:                                      ; preds = %sm_check220
  br i1 %32, label %sm_line230, label %sm_check240

sm_check240:                                      ; preds = %sm_check230
  br i1 %33, label %sm_line240, label %sm_check250

sm_check250:                                      ; preds = %sm_check240
  br i1 %34, label %sm_line250, label %sm_check260

sm_check260:                                      ; preds = %sm_check250
  br i1 %35, label %sm_line260, label %sm_check270

sm_check270:                                      ; preds = %sm_check260
  br i1 %36, label %sm_dispatch.backedge, label %sm_check280

sm_check280:                                      ; preds = %sm_check270
  br i1 %37, label %sm_line280, label %sm_check290

sm_check290:                                      ; preds = %sm_check280
  br i1 %38, label %sm_line290, label %sm_check300

sm_check300:                                      ; preds = %sm_check290
  br i1 %39, label %sm_line300, label %sm_check310

sm_check310:                                      ; preds = %sm_check300
  br i1 %40, label %sm_line310, label %sm_check320

sm_check320:                                      ; preds = %sm_check310
  br i1 %41, label %sm_dispatch.backedge, label %sm_check330

sm_check330:                                      ; preds = %sm_check320
  br i1 %42, label %sm_line330, label %sm_check340

sm_check340:                                      ; preds = %sm_check330
  br i1 %43, label %sm_line340, label %sm_check350

sm_check350:                                      ; preds = %sm_check340
  br i1 %44, label %sm_line350, label %sm_check360

sm_check360:                                      ; preds = %sm_check350
  br i1 %45, label %sm_line360, label %sm_check370

sm_check370:                                      ; preds = %sm_check360
  br i1 %46, label %sm_dispatch.backedge, label %sm_check380

sm_check380:                                      ; preds = %sm_check370
  br i1 %47, label %sm_line380, label %sm_check390

sm_check390:                                      ; preds = %sm_check380
  br i1 %48, label %sm_line390, label %sm_check400

sm_check400:                                      ; preds = %sm_check390
  br i1 %49, label %sm_line400, label %sm_check410

sm_check410:                                      ; preds = %sm_check400
  br i1 %50, label %sm_line410, label %sm_check420

sm_check420:                                      ; preds = %sm_check410
  br i1 %51, label %sm_line420, label %sm_check430

sm_check430:                                      ; preds = %sm_check420
  br i1 %52, label %sm_dispatch.backedge, label %sm_check440

sm_check440:                                      ; preds = %sm_check430
  br i1 %53, label %sm_line440, label %sm_check450

sm_check450:                                      ; preds = %sm_check440
  br i1 %54, label %sm_line450, label %sm_check460

sm_check460:                                      ; preds = %sm_check450
  br i1 %55, label %sm_line460, label %common.ret

common.ret:                                       ; preds = %sm_check460
  ret i32 0

sm_line10:                                        ; preds = %sm_dispatch
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #36
  %56 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @.str.5, ptr noundef nonnull %9)
  %57 = load double, ptr %9, align 8, !tbaa !38
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #36
  br label %sm_dispatch.backedge

sm_line30:                                        ; preds = %sm_check30
  %58 = call double @bucle_libm_sin(double noundef %.0185) #37
  br label %sm_dispatch.backedge

sm_line40:                                        ; preds = %sm_check40
  %59 = fcmp oeq double %.0184, %.0183
  br i1 %59, label %if.then2, label %sm_dispatch.backedge

sm_line50:                                        ; preds = %sm_check50
  %60 = fcmp une double %.0184, %.0183
  br i1 %60, label %if.then6, label %sm_dispatch.backedge

sm_line60:                                        ; preds = %sm_check60
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #36
  %61 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @.str.5, ptr noundef nonnull %8)
  %62 = load double, ptr %8, align 8, !tbaa !38
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #36
  br label %sm_dispatch.backedge

sm_line80:                                        ; preds = %sm_check80
  %63 = call double @bucle_libm_cos(double noundef %.0185) #37
  br label %sm_dispatch.backedge

sm_line90:                                        ; preds = %sm_check90
  %64 = fcmp oeq double %.0184, %.0183
  br i1 %64, label %if.then10, label %sm_dispatch.backedge

sm_line100:                                       ; preds = %sm_check100
  %65 = fcmp une double %.0184, %.0183
  br i1 %65, label %if.then14, label %sm_dispatch.backedge

sm_line110:                                       ; preds = %sm_check110
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #36
  %66 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @.str.5, ptr noundef nonnull %7)
  %67 = load double, ptr %7, align 8, !tbaa !38
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #36
  br label %sm_dispatch.backedge

sm_line130:                                       ; preds = %sm_check130
  %68 = call noundef double @bucle_libm_tan(double noundef %.0185) #37
  br label %sm_dispatch.backedge

sm_line140:                                       ; preds = %sm_check140
  %69 = fcmp oeq double %.0184, %.0183
  br i1 %69, label %if.then18, label %sm_dispatch.backedge

sm_line150:                                       ; preds = %sm_check150
  %70 = fcmp une double %.0184, %.0183
  br i1 %70, label %if.then22, label %sm_dispatch.backedge

sm_line160:                                       ; preds = %sm_check160
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #36
  %71 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @.str.5, ptr noundef nonnull %6)
  %72 = load double, ptr %6, align 8, !tbaa !38
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #36
  br label %sm_dispatch.backedge

sm_line180:                                       ; preds = %sm_check180
  %73 = call double @bucle_libm_asin(double noundef %.0185) #37
  br label %sm_dispatch.backedge

sm_line190:                                       ; preds = %sm_check190
  %74 = fcmp oeq double %.0184, %.0183
  br i1 %74, label %if.then26, label %sm_dispatch.backedge

sm_line200:                                       ; preds = %sm_check200
  %75 = fcmp une double %.0184, %.0183
  br i1 %75, label %if.then30, label %sm_dispatch.backedge

sm_line210:                                       ; preds = %sm_check210
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #36
  %76 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @.str.5, ptr noundef nonnull %5)
  %77 = load double, ptr %5, align 8, !tbaa !38
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #36
  br label %sm_dispatch.backedge

sm_line230:                                       ; preds = %sm_check230
  %78 = call double @bucle_libm_acos(double noundef %.0185) #37
  br label %sm_dispatch.backedge

sm_line240:                                       ; preds = %sm_check240
  %79 = fcmp oeq double %.0184, %.0183
  br i1 %79, label %if.then34, label %sm_dispatch.backedge

sm_line250:                                       ; preds = %sm_check250
  %80 = fcmp une double %.0184, %.0183
  br i1 %80, label %if.then38, label %sm_dispatch.backedge

sm_line260:                                       ; preds = %sm_check260
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #36
  %81 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @.str.5, ptr noundef nonnull %4)
  %82 = load double, ptr %4, align 8, !tbaa !38
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #36
  br label %sm_dispatch.backedge

sm_line280:                                       ; preds = %sm_check280
  %83 = call double @bucle_libm_atan(double noundef %.0185) #37
  br label %sm_dispatch.backedge

sm_line290:                                       ; preds = %sm_check290
  %84 = fcmp oeq double %.0184, %.0183
  br i1 %84, label %if.then42, label %sm_dispatch.backedge

sm_line300:                                       ; preds = %sm_check300
  %85 = fcmp une double %.0184, %.0183
  br i1 %85, label %if.then46, label %sm_dispatch.backedge

sm_line310:                                       ; preds = %sm_check310
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #36
  %86 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @.str.5, ptr noundef nonnull %3)
  %87 = load double, ptr %3, align 8, !tbaa !38
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #36
  br label %sm_dispatch.backedge

sm_line330:                                       ; preds = %sm_check330
  %88 = call noundef double @bucle_libm_exp(double noundef %.0185) #37
  br label %sm_dispatch.backedge

sm_line340:                                       ; preds = %sm_check340
  %89 = fcmp oeq double %.0184, %.0183
  br i1 %89, label %if.then50, label %sm_dispatch.backedge

sm_line350:                                       ; preds = %sm_check350
  %90 = fcmp une double %.0184, %.0183
  br i1 %90, label %if.then54, label %sm_dispatch.backedge

sm_line360:                                       ; preds = %sm_check360
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #36
  %91 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @.str.5, ptr noundef nonnull %2)
  %92 = load double, ptr %2, align 8, !tbaa !38
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #36
  br label %sm_dispatch.backedge

sm_line380:                                       ; preds = %sm_check380
  %93 = call noundef double @bucle_libm_log(double noundef %.0185) #37
  br label %sm_dispatch.backedge

sm_line390:                                       ; preds = %sm_check390
  %94 = fcmp oeq double %.0184, %.0183
  br i1 %94, label %if.then58, label %sm_dispatch.backedge

sm_line400:                                       ; preds = %sm_check400
  %95 = fcmp une double %.0184, %.0183
  br i1 %95, label %if.then62, label %sm_dispatch.backedge

sm_line410:                                       ; preds = %sm_check410
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #36
  %96 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @.str.5, ptr noundef nonnull %1)
  %97 = load double, ptr %1, align 8, !tbaa !38
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #36
  br label %sm_dispatch.backedge

sm_line420:                                       ; preds = %sm_check420
  call void @llvm.lifetime.start.p0(ptr nonnull %0) #36
  %98 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @.str.5, ptr noundef nonnull %0)
  %99 = load double, ptr %0, align 8, !tbaa !38
  call void @llvm.lifetime.end.p0(ptr nonnull %0) #36
  br label %sm_dispatch.backedge

sm_line440:                                       ; preds = %sm_check440
  %100 = call noundef double @bucle_libm_pow(double noundef %.0185, double noundef %.0166) #37
  br label %sm_dispatch.backedge

sm_line450:                                       ; preds = %sm_check450
  %101 = fcmp oeq double %.0184, %.0183
  br i1 %101, label %if.then66, label %sm_dispatch.backedge

sm_line460:                                       ; preds = %sm_check460
  %102 = fcmp une double %.0184, %.0183
  br i1 %102, label %if.then70, label %sm_dispatch.backedge

sm_dispatch.backedge:                             ; preds = %sm_line460, %if.then70, %sm_line450, %if.then66, %sm_line400, %if.then62, %sm_line390, %if.then58, %sm_line350, %if.then54, %sm_line340, %if.then50, %sm_line300, %if.then46, %sm_line290, %if.then42, %sm_line250, %if.then38, %sm_line240, %if.then34, %sm_line200, %if.then30, %sm_line190, %if.then26, %sm_line150, %if.then22, %sm_line140, %if.then18, %sm_line100, %if.then14, %sm_line90, %if.then10, %sm_line50, %if.then6, %sm_line40, %if.then2, %sm_check430, %sm_check370, %sm_check320, %sm_check270, %sm_check220, %sm_check170, %sm_check120, %sm_check70, %sm_check20, %sm_line10, %sm_line30, %sm_line60, %sm_line80, %sm_line110, %sm_line130, %sm_line160, %sm_line180, %sm_line210, %sm_line230, %sm_line260, %sm_line280, %sm_line310, %sm_line330, %sm_line360, %sm_line380, %sm_line410, %sm_line420, %sm_line440
  %.be248 = phi i1 [ false, %sm_line460 ], [ false, %if.then70 ], [ false, %sm_line450 ], [ false, %if.then66 ], [ false, %sm_line400 ], [ false, %if.then62 ], [ false, %sm_line390 ], [ false, %if.then58 ], [ false, %sm_line350 ], [ false, %if.then54 ], [ false, %sm_line340 ], [ false, %if.then50 ], [ false, %sm_line300 ], [ false, %if.then46 ], [ false, %sm_line290 ], [ false, %if.then42 ], [ false, %sm_line250 ], [ false, %if.then38 ], [ false, %sm_line240 ], [ false, %if.then34 ], [ false, %sm_line200 ], [ false, %if.then30 ], [ false, %sm_line190 ], [ false, %if.then26 ], [ false, %sm_line150 ], [ false, %if.then22 ], [ false, %sm_line140 ], [ false, %if.then18 ], [ false, %sm_line100 ], [ false, %if.then14 ], [ false, %sm_line90 ], [ false, %if.then10 ], [ false, %sm_line50 ], [ false, %if.then6 ], [ false, %sm_line40 ], [ false, %if.then2 ], [ false, %sm_check430 ], [ false, %sm_check370 ], [ false, %sm_check320 ], [ false, %sm_check270 ], [ false, %sm_check220 ], [ false, %sm_check170 ], [ false, %sm_check120 ], [ false, %sm_check70 ], [ true, %sm_check20 ], [ false, %sm_line10 ], [ false, %sm_line30 ], [ false, %sm_line60 ], [ false, %sm_line80 ], [ false, %sm_line110 ], [ false, %sm_line130 ], [ false, %sm_line160 ], [ false, %sm_line180 ], [ false, %sm_line210 ], [ false, %sm_line230 ], [ false, %sm_line260 ], [ false, %sm_line280 ], [ false, %sm_line310 ], [ false, %sm_line330 ], [ false, %sm_line360 ], [ false, %sm_line380 ], [ false, %sm_line410 ], [ false, %sm_line420 ], [ false, %sm_line440 ]
  %.be249 = phi i1 [ false, %sm_line460 ], [ false, %if.then70 ], [ false, %sm_line450 ], [ false, %if.then66 ], [ false, %sm_line400 ], [ false, %if.then62 ], [ false, %sm_line390 ], [ false, %if.then58 ], [ false, %sm_line350 ], [ false, %if.then54 ], [ false, %sm_line340 ], [ false, %if.then50 ], [ false, %sm_line300 ], [ false, %if.then46 ], [ false, %sm_line290 ], [ false, %if.then42 ], [ false, %sm_line250 ], [ false, %if.then38 ], [ false, %sm_line240 ], [ false, %if.then34 ], [ false, %sm_line200 ], [ false, %if.then30 ], [ false, %sm_line190 ], [ false, %if.then26 ], [ false, %sm_line150 ], [ false, %if.then22 ], [ false, %sm_line140 ], [ false, %if.then18 ], [ false, %sm_line100 ], [ false, %if.then14 ], [ false, %sm_line90 ], [ false, %if.then10 ], [ false, %sm_line50 ], [ false, %if.then6 ], [ false, %sm_line40 ], [ false, %if.then2 ], [ false, %sm_check430 ], [ false, %sm_check370 ], [ false, %sm_check320 ], [ false, %sm_check270 ], [ false, %sm_check220 ], [ false, %sm_check170 ], [ false, %sm_check120 ], [ false, %sm_check70 ], [ false, %sm_check20 ], [ false, %sm_line10 ], [ true, %sm_line30 ], [ false, %sm_line60 ], [ false, %sm_line80 ], [ false, %sm_line110 ], [ false, %sm_line130 ], [ false, %sm_line160 ], [ false, %sm_line180 ], [ false, %sm_line210 ], [ false, %sm_line230 ], [ false, %sm_line260 ], [ false, %sm_line280 ], [ false, %sm_line310 ], [ false, %sm_line330 ], [ false, %sm_line360 ], [ false, %sm_line380 ], [ false, %sm_line410 ], [ false, %sm_line420 ], [ false, %sm_line440 ]
  %.be250 = phi i1 [ false, %sm_line460 ], [ false, %if.then70 ], [ false, %sm_line450 ], [ false, %if.then66 ], [ false, %sm_line400 ], [ false, %if.then62 ], [ false, %sm_line390 ], [ false, %if.then58 ], [ false, %sm_line350 ], [ false, %if.then54 ], [ false, %sm_line340 ], [ false, %if.then50 ], [ false, %sm_line300 ], [ false, %if.then46 ], [ false, %sm_line290 ], [ false, %if.then42 ], [ false, %sm_line250 ], [ false, %if.then38 ], [ false, %sm_line240 ], [ false, %if.then34 ], [ false, %sm_line200 ], [ false, %if.then30 ], [ false, %sm_line190 ], [ false, %if.then26 ], [ false, %sm_line150 ], [ false, %if.then22 ], [ false, %sm_line140 ], [ false, %if.then18 ], [ false, %sm_line100 ], [ false, %if.then14 ], [ false, %sm_line90 ], [ false, %if.then10 ], [ false, %sm_line50 ], [ false, %if.then6 ], [ true, %sm_line40 ], [ true, %if.then2 ], [ false, %sm_check430 ], [ false, %sm_check370 ], [ false, %sm_check320 ], [ false, %sm_check270 ], [ false, %sm_check220 ], [ false, %sm_check170 ], [ false, %sm_check120 ], [ false, %sm_check70 ], [ false, %sm_check20 ], [ false, %sm_line10 ], [ false, %sm_line30 ], [ false, %sm_line60 ], [ false, %sm_line80 ], [ false, %sm_line110 ], [ false, %sm_line130 ], [ false, %sm_line160 ], [ false, %sm_line180 ], [ false, %sm_line210 ], [ false, %sm_line230 ], [ false, %sm_line260 ], [ false, %sm_line280 ], [ false, %sm_line310 ], [ false, %sm_line330 ], [ false, %sm_line360 ], [ false, %sm_line380 ], [ false, %sm_line410 ], [ false, %sm_line420 ], [ false, %sm_line440 ]
  %.be251 = phi i1 [ false, %sm_line460 ], [ false, %if.then70 ], [ false, %sm_line450 ], [ false, %if.then66 ], [ false, %sm_line400 ], [ false, %if.then62 ], [ false, %sm_line390 ], [ false, %if.then58 ], [ false, %sm_line350 ], [ false, %if.then54 ], [ false, %sm_line340 ], [ false, %if.then50 ], [ false, %sm_line300 ], [ false, %if.then46 ], [ false, %sm_line290 ], [ false, %if.then42 ], [ false, %sm_line250 ], [ false, %if.then38 ], [ false, %sm_line240 ], [ false, %if.then34 ], [ false, %sm_line200 ], [ false, %if.then30 ], [ false, %sm_line190 ], [ false, %if.then26 ], [ false, %sm_line150 ], [ false, %if.then22 ], [ false, %sm_line140 ], [ false, %if.then18 ], [ false, %sm_line100 ], [ false, %if.then14 ], [ false, %sm_line90 ], [ false, %if.then10 ], [ true, %sm_line50 ], [ true, %if.then6 ], [ false, %sm_line40 ], [ false, %if.then2 ], [ false, %sm_check430 ], [ false, %sm_check370 ], [ false, %sm_check320 ], [ false, %sm_check270 ], [ false, %sm_check220 ], [ false, %sm_check170 ], [ false, %sm_check120 ], [ false, %sm_check70 ], [ false, %sm_check20 ], [ false, %sm_line10 ], [ false, %sm_line30 ], [ false, %sm_line60 ], [ false, %sm_line80 ], [ false, %sm_line110 ], [ false, %sm_line130 ], [ false, %sm_line160 ], [ false, %sm_line180 ], [ false, %sm_line210 ], [ false, %sm_line230 ], [ false, %sm_line260 ], [ false, %sm_line280 ], [ false, %sm_line310 ], [ false, %sm_line330 ], [ false, %sm_line360 ], [ false, %sm_line380 ], [ false, %sm_line410 ], [ false, %sm_line420 ], [ false, %sm_line440 ]
  %.be252 = phi i1 [ false, %sm_line460 ], [ false, %if.then70 ], [ false, %sm_line450 ], [ false, %if.then66 ], [ false, %sm_line400 ], [ false, %if.then62 ], [ false, %sm_line390 ], [ false, %if.then58 ], [ false, %sm_line350 ], [ false, %if.then54 ], [ false, %sm_line340 ], [ false, %if.then50 ], [ false, %sm_line300 ], [ false, %if.then46 ], [ false, %sm_line290 ], [ false, %if.then42 ], [ false, %sm_line250 ], [ false, %if.then38 ], [ false, %sm_line240 ], [ false, %if.then34 ], [ false, %sm_line200 ], [ false, %if.then30 ], [ false, %sm_line190 ], [ false, %if.then26 ], [ false, %sm_line150 ], [ false, %if.then22 ], [ false, %sm_line140 ], [ false, %if.then18 ], [ false, %sm_line100 ], [ false, %if.then14 ], [ false, %sm_line90 ], [ false, %if.then10 ], [ false, %sm_line50 ], [ false, %if.then6 ], [ false, %sm_line40 ], [ false, %if.then2 ], [ false, %sm_check430 ], [ false, %sm_check370 ], [ false, %sm_check320 ], [ false, %sm_check270 ], [ false, %sm_check220 ], [ false, %sm_check170 ], [ false, %sm_check120 ], [ false, %sm_check70 ], [ false, %sm_check20 ], [ false, %sm_line10 ], [ false, %sm_line30 ], [ true, %sm_line60 ], [ false, %sm_line80 ], [ false, %sm_line110 ], [ false, %sm_line130 ], [ false, %sm_line160 ], [ false, %sm_line180 ], [ false, %sm_line210 ], [ false, %sm_line230 ], [ false, %sm_line260 ], [ false, %sm_line280 ], [ false, %sm_line310 ], [ false, %sm_line330 ], [ false, %sm_line360 ], [ false, %sm_line380 ], [ false, %sm_line410 ], [ false, %sm_line420 ], [ false, %sm_line440 ]
  %.be253 = phi i1 [ false, %sm_line460 ], [ false, %if.then70 ], [ false, %sm_line450 ], [ false, %if.then66 ], [ false, %sm_line400 ], [ false, %if.then62 ], [ false, %sm_line390 ], [ false, %if.then58 ], [ false, %sm_line350 ], [ false, %if.then54 ], [ false, %sm_line340 ], [ false, %if.then50 ], [ false, %sm_line300 ], [ false, %if.then46 ], [ false, %sm_line290 ], [ false, %if.then42 ], [ false, %sm_line250 ], [ false, %if.then38 ], [ false, %sm_line240 ], [ false, %if.then34 ], [ false, %sm_line200 ], [ false, %if.then30 ], [ false, %sm_line190 ], [ false, %if.then26 ], [ false, %sm_line150 ], [ false, %if.then22 ], [ false, %sm_line140 ], [ false, %if.then18 ], [ false, %sm_line100 ], [ false, %if.then14 ], [ false, %sm_line90 ], [ false, %if.then10 ], [ false, %sm_line50 ], [ false, %if.then6 ], [ false, %sm_line40 ], [ false, %if.then2 ], [ false, %sm_check430 ], [ false, %sm_check370 ], [ false, %sm_check320 ], [ false, %sm_check270 ], [ false, %sm_check220 ], [ false, %sm_check170 ], [ false, %sm_check120 ], [ true, %sm_check70 ], [ false, %sm_check20 ], [ false, %sm_line10 ], [ false, %sm_line30 ], [ false, %sm_line60 ], [ false, %sm_line80 ], [ false, %sm_line110 ], [ false, %sm_line130 ], [ false, %sm_line160 ], [ false, %sm_line180 ], [ false, %sm_line210 ], [ false, %sm_line230 ], [ false, %sm_line260 ], [ false, %sm_line280 ], [ false, %sm_line310 ], [ false, %sm_line330 ], [ false, %sm_line360 ], [ false, %sm_line380 ], [ false, %sm_line410 ], [ false, %sm_line420 ], [ false, %sm_line440 ]
  %.be254 = phi i1 [ false, %sm_line460 ], [ false, %if.then70 ], [ false, %sm_line450 ], [ false, %if.then66 ], [ false, %sm_line400 ], [ false, %if.then62 ], [ false, %sm_line390 ], [ false, %if.then58 ], [ false, %sm_line350 ], [ false, %if.then54 ], [ false, %sm_line340 ], [ false, %if.then50 ], [ false, %sm_line300 ], [ false, %if.then46 ], [ false, %sm_line290 ], [ false, %if.then42 ], [ false, %sm_line250 ], [ false, %if.then38 ], [ false, %sm_line240 ], [ false, %if.then34 ], [ false, %sm_line200 ], [ false, %if.then30 ], [ false, %sm_line190 ], [ false, %if.then26 ], [ false, %sm_line150 ], [ false, %if.then22 ], [ false, %sm_line140 ], [ false, %if.then18 ], [ false, %sm_line100 ], [ false, %if.then14 ], [ false, %sm_line90 ], [ false, %if.then10 ], [ false, %sm_line50 ], [ false, %if.then6 ], [ false, %sm_line40 ], [ false, %if.then2 ], [ false, %sm_check430 ], [ false, %sm_check370 ], [ false, %sm_check320 ], [ false, %sm_check270 ], [ false, %sm_check220 ], [ false, %sm_check170 ], [ false, %sm_check120 ], [ false, %sm_check70 ], [ false, %sm_check20 ], [ false, %sm_line10 ], [ false, %sm_line30 ], [ false, %sm_line60 ], [ true, %sm_line80 ], [ false, %sm_line110 ], [ false, %sm_line130 ], [ false, %sm_line160 ], [ false, %sm_line180 ], [ false, %sm_line210 ], [ false, %sm_line230 ], [ false, %sm_line260 ], [ false, %sm_line280 ], [ false, %sm_line310 ], [ false, %sm_line330 ], [ false, %sm_line360 ], [ false, %sm_line380 ], [ false, %sm_line410 ], [ false, %sm_line420 ], [ false, %sm_line440 ]
  %.be255 = phi i1 [ false, %sm_line460 ], [ false, %if.then70 ], [ false, %sm_line450 ], [ false, %if.then66 ], [ false, %sm_line400 ], [ false, %if.then62 ], [ false, %sm_line390 ], [ false, %if.then58 ], [ false, %sm_line350 ], [ false, %if.then54 ], [ false, %sm_line340 ], [ false, %if.then50 ], [ false, %sm_line300 ], [ false, %if.then46 ], [ false, %sm_line290 ], [ false, %if.then42 ], [ false, %sm_line250 ], [ false, %if.then38 ], [ false, %sm_line240 ], [ false, %if.then34 ], [ false, %sm_line200 ], [ false, %if.then30 ], [ false, %sm_line190 ], [ false, %if.then26 ], [ false, %sm_line150 ], [ false, %if.then22 ], [ false, %sm_line140 ], [ false, %if.then18 ], [ false, %sm_line100 ], [ false, %if.then14 ], [ true, %sm_line90 ], [ true, %if.then10 ], [ false, %sm_line50 ], [ false, %if.then6 ], [ false, %sm_line40 ], [ false, %if.then2 ], [ false, %sm_check430 ], [ false, %sm_check370 ], [ false, %sm_check320 ], [ false, %sm_check270 ], [ false, %sm_check220 ], [ false, %sm_check170 ], [ false, %sm_check120 ], [ false, %sm_check70 ], [ false, %sm_check20 ], [ false, %sm_line10 ], [ false, %sm_line30 ], [ false, %sm_line60 ], [ false, %sm_line80 ], [ false, %sm_line110 ], [ false, %sm_line130 ], [ false, %sm_line160 ], [ false, %sm_line180 ], [ false, %sm_line210 ], [ false, %sm_line230 ], [ false, %sm_line260 ], [ false, %sm_line280 ], [ false, %sm_line310 ], [ false, %sm_line330 ], [ false, %sm_line360 ], [ false, %sm_line380 ], [ false, %sm_line410 ], [ false, %sm_line420 ], [ false, %sm_line440 ]
  %.be256 = phi i1 [ false, %sm_line460 ], [ false, %if.then70 ], [ false, %sm_line450 ], [ false, %if.then66 ], [ false, %sm_line400 ], [ false, %if.then62 ], [ false, %sm_line390 ], [ false, %if.then58 ], [ false, %sm_line350 ], [ false, %if.then54 ], [ false, %sm_line340 ], [ false, %if.then50 ], [ false, %sm_line300 ], [ false, %if.then46 ], [ false, %sm_line290 ], [ false, %if.then42 ], [ false, %sm_line250 ], [ false, %if.then38 ], [ false, %sm_line240 ], [ false, %if.then34 ], [ false, %sm_line200 ], [ false, %if.then30 ], [ false, %sm_line190 ], [ false, %if.then26 ], [ false, %sm_line150 ], [ false, %if.then22 ], [ false, %sm_line140 ], [ false, %if.then18 ], [ true, %sm_line100 ], [ true, %if.then14 ], [ false, %sm_line90 ], [ false, %if.then10 ], [ false, %sm_line50 ], [ false, %if.then6 ], [ false, %sm_line40 ], [ false, %if.then2 ], [ false, %sm_check430 ], [ false, %sm_check370 ], [ false, %sm_check320 ], [ false, %sm_check270 ], [ false, %sm_check220 ], [ false, %sm_check170 ], [ false, %sm_check120 ], [ false, %sm_check70 ], [ false, %sm_check20 ], [ false, %sm_line10 ], [ false, %sm_line30 ], [ false, %sm_line60 ], [ false, %sm_line80 ], [ false, %sm_line110 ], [ false, %sm_line130 ], [ false, %sm_line160 ], [ false, %sm_line180 ], [ false, %sm_line210 ], [ false, %sm_line230 ], [ false, %sm_line260 ], [ false, %sm_line280 ], [ false, %sm_line310 ], [ false, %sm_line330 ], [ false, %sm_line360 ], [ false, %sm_line380 ], [ false, %sm_line410 ], [ false, %sm_line420 ], [ false, %sm_line440 ]
  %.be257 = phi i1 [ false, %sm_line460 ], [ false, %if.then70 ], [ false, %sm_line450 ], [ false, %if.then66 ], [ false, %sm_line400 ], [ false, %if.then62 ], [ false, %sm_line390 ], [ false, %if.then58 ], [ false, %sm_line350 ], [ false, %if.then54 ], [ false, %sm_line340 ], [ false, %if.then50 ], [ false, %sm_line300 ], [ false, %if.then46 ], [ false, %sm_line290 ], [ false, %if.then42 ], [ false, %sm_line250 ], [ false, %if.then38 ], [ false, %sm_line240 ], [ false, %if.then34 ], [ false, %sm_line200 ], [ false, %if.then30 ], [ false, %sm_line190 ], [ false, %if.then26 ], [ false, %sm_line150 ], [ false, %if.then22 ], [ false, %sm_line140 ], [ false, %if.then18 ], [ false, %sm_line100 ], [ false, %if.then14 ], [ false, %sm_line90 ], [ false, %if.then10 ], [ false, %sm_line50 ], [ false, %if.then6 ], [ false, %sm_line40 ], [ false, %if.then2 ], [ false, %sm_check430 ], [ false, %sm_check370 ], [ false, %sm_check320 ], [ false, %sm_check270 ], [ false, %sm_check220 ], [ false, %sm_check170 ], [ false, %sm_check120 ], [ false, %sm_check70 ], [ false, %sm_check20 ], [ false, %sm_line10 ], [ false, %sm_line30 ], [ false, %sm_line60 ], [ false, %sm_line80 ], [ true, %sm_line110 ], [ false, %sm_line130 ], [ false, %sm_line160 ], [ false, %sm_line180 ], [ false, %sm_line210 ], [ false, %sm_line230 ], [ false, %sm_line260 ], [ false, %sm_line280 ], [ false, %sm_line310 ], [ false, %sm_line330 ], [ false, %sm_line360 ], [ false, %sm_line380 ], [ false, %sm_line410 ], [ false, %sm_line420 ], [ false, %sm_line440 ]
  %.be258 = phi i1 [ false, %sm_line460 ], [ false, %if.then70 ], [ false, %sm_line450 ], [ false, %if.then66 ], [ false, %sm_line400 ], [ false, %if.then62 ], [ false, %sm_line390 ], [ false, %if.then58 ], [ false, %sm_line350 ], [ false, %if.then54 ], [ false, %sm_line340 ], [ false, %if.then50 ], [ false, %sm_line300 ], [ false, %if.then46 ], [ false, %sm_line290 ], [ false, %if.then42 ], [ false, %sm_line250 ], [ false, %if.then38 ], [ false, %sm_line240 ], [ false, %if.then34 ], [ false, %sm_line200 ], [ false, %if.then30 ], [ false, %sm_line190 ], [ false, %if.then26 ], [ false, %sm_line150 ], [ false, %if.then22 ], [ false, %sm_line140 ], [ false, %if.then18 ], [ false, %sm_line100 ], [ false, %if.then14 ], [ false, %sm_line90 ], [ false, %if.then10 ], [ false, %sm_line50 ], [ false, %if.then6 ], [ false, %sm_line40 ], [ false, %if.then2 ], [ false, %sm_check430 ], [ false, %sm_check370 ], [ false, %sm_check320 ], [ false, %sm_check270 ], [ false, %sm_check220 ], [ false, %sm_check170 ], [ true, %sm_check120 ], [ false, %sm_check70 ], [ false, %sm_check20 ], [ false, %sm_line10 ], [ false, %sm_line30 ], [ false, %sm_line60 ], [ false, %sm_line80 ], [ false, %sm_line110 ], [ false, %sm_line130 ], [ false, %sm_line160 ], [ false, %sm_line180 ], [ false, %sm_line210 ], [ false, %sm_line230 ], [ false, %sm_line260 ], [ false, %sm_line280 ], [ false, %sm_line310 ], [ false, %sm_line330 ], [ false, %sm_line360 ], [ false, %sm_line380 ], [ false, %sm_line410 ], [ false, %sm_line420 ], [ false, %sm_line440 ]
  %.be259 = phi i1 [ false, %sm_line460 ], [ false, %if.then70 ], [ false, %sm_line450 ], [ false, %if.then66 ], [ false, %sm_line400 ], [ false, %if.then62 ], [ false, %sm_line390 ], [ false, %if.then58 ], [ false, %sm_line350 ], [ false, %if.then54 ], [ false, %sm_line340 ], [ false, %if.then50 ], [ false, %sm_line300 ], [ false, %if.then46 ], [ false, %sm_line290 ], [ false, %if.then42 ], [ false, %sm_line250 ], [ false, %if.then38 ], [ false, %sm_line240 ], [ false, %if.then34 ], [ false, %sm_line200 ], [ false, %if.then30 ], [ false, %sm_line190 ], [ false, %if.then26 ], [ false, %sm_line150 ], [ false, %if.then22 ], [ false, %sm_line140 ], [ false, %if.then18 ], [ false, %sm_line100 ], [ false, %if.then14 ], [ false, %sm_line90 ], [ false, %if.then10 ], [ false, %sm_line50 ], [ false, %if.then6 ], [ false, %sm_line40 ], [ false, %if.then2 ], [ false, %sm_check430 ], [ false, %sm_check370 ], [ false, %sm_check320 ], [ false, %sm_check270 ], [ false, %sm_check220 ], [ false, %sm_check170 ], [ false, %sm_check120 ], [ false, %sm_check70 ], [ false, %sm_check20 ], [ false, %sm_line10 ], [ false, %sm_line30 ], [ false, %sm_line60 ], [ false, %sm_line80 ], [ false, %sm_line110 ], [ true, %sm_line130 ], [ false, %sm_line160 ], [ false, %sm_line180 ], [ false, %sm_line210 ], [ false, %sm_line230 ], [ false, %sm_line260 ], [ false, %sm_line280 ], [ false, %sm_line310 ], [ false, %sm_line330 ], [ false, %sm_line360 ], [ false, %sm_line380 ], [ false, %sm_line410 ], [ false, %sm_line420 ], [ false, %sm_line440 ]
  %.be260 = phi i1 [ false, %sm_line460 ], [ false, %if.then70 ], [ false, %sm_line450 ], [ false, %if.then66 ], [ false, %sm_line400 ], [ false, %if.then62 ], [ false, %sm_line390 ], [ false, %if.then58 ], [ false, %sm_line350 ], [ false, %if.then54 ], [ false, %sm_line340 ], [ false, %if.then50 ], [ false, %sm_line300 ], [ false, %if.then46 ], [ false, %sm_line290 ], [ false, %if.then42 ], [ false, %sm_line250 ], [ false, %if.then38 ], [ false, %sm_line240 ], [ false, %if.then34 ], [ false, %sm_line200 ], [ false, %if.then30 ], [ false, %sm_line190 ], [ false, %if.then26 ], [ false, %sm_line150 ], [ false, %if.then22 ], [ true, %sm_line140 ], [ true, %if.then18 ], [ false, %sm_line100 ], [ false, %if.then14 ], [ false, %sm_line90 ], [ false, %if.then10 ], [ false, %sm_line50 ], [ false, %if.then6 ], [ false, %sm_line40 ], [ false, %if.then2 ], [ false, %sm_check430 ], [ false, %sm_check370 ], [ false, %sm_check320 ], [ false, %sm_check270 ], [ false, %sm_check220 ], [ false, %sm_check170 ], [ false, %sm_check120 ], [ false, %sm_check70 ], [ false, %sm_check20 ], [ false, %sm_line10 ], [ false, %sm_line30 ], [ false, %sm_line60 ], [ false, %sm_line80 ], [ false, %sm_line110 ], [ false, %sm_line130 ], [ false, %sm_line160 ], [ false, %sm_line180 ], [ false, %sm_line210 ], [ false, %sm_line230 ], [ false, %sm_line260 ], [ false, %sm_line280 ], [ false, %sm_line310 ], [ false, %sm_line330 ], [ false, %sm_line360 ], [ false, %sm_line380 ], [ false, %sm_line410 ], [ false, %sm_line420 ], [ false, %sm_line440 ]
  %.be261 = phi i1 [ false, %sm_line460 ], [ false, %if.then70 ], [ false, %sm_line450 ], [ false, %if.then66 ], [ false, %sm_line400 ], [ false, %if.then62 ], [ false, %sm_line390 ], [ false, %if.then58 ], [ false, %sm_line350 ], [ false, %if.then54 ], [ false, %sm_line340 ], [ false, %if.then50 ], [ false, %sm_line300 ], [ false, %if.then46 ], [ false, %sm_line290 ], [ false, %if.then42 ], [ false, %sm_line250 ], [ false, %if.then38 ], [ false, %sm_line240 ], [ false, %if.then34 ], [ false, %sm_line200 ], [ false, %if.then30 ], [ false, %sm_line190 ], [ false, %if.then26 ], [ true, %sm_line150 ], [ true, %if.then22 ], [ false, %sm_line140 ], [ false, %if.then18 ], [ false, %sm_line100 ], [ false, %if.then14 ], [ false, %sm_line90 ], [ false, %if.then10 ], [ false, %sm_line50 ], [ false, %if.then6 ], [ false, %sm_line40 ], [ false, %if.then2 ], [ false, %sm_check430 ], [ false, %sm_check370 ], [ false, %sm_check320 ], [ false, %sm_check270 ], [ false, %sm_check220 ], [ false, %sm_check170 ], [ false, %sm_check120 ], [ false, %sm_check70 ], [ false, %sm_check20 ], [ false, %sm_line10 ], [ false, %sm_line30 ], [ false, %sm_line60 ], [ false, %sm_line80 ], [ false, %sm_line110 ], [ false, %sm_line130 ], [ false, %sm_line160 ], [ false, %sm_line180 ], [ false, %sm_line210 ], [ false, %sm_line230 ], [ false, %sm_line260 ], [ false, %sm_line280 ], [ false, %sm_line310 ], [ false, %sm_line330 ], [ false, %sm_line360 ], [ false, %sm_line380 ], [ false, %sm_line410 ], [ false, %sm_line420 ], [ false, %sm_line440 ]
  %.be262 = phi i1 [ false, %sm_line460 ], [ false, %if.then70 ], [ false, %sm_line450 ], [ false, %if.then66 ], [ false, %sm_line400 ], [ false, %if.then62 ], [ false, %sm_line390 ], [ false, %if.then58 ], [ false, %sm_line350 ], [ false, %if.then54 ], [ false, %sm_line340 ], [ false, %if.then50 ], [ false, %sm_line300 ], [ false, %if.then46 ], [ false, %sm_line290 ], [ false, %if.then42 ], [ false, %sm_line250 ], [ false, %if.then38 ], [ false, %sm_line240 ], [ false, %if.then34 ], [ false, %sm_line200 ], [ false, %if.then30 ], [ false, %sm_line190 ], [ false, %if.then26 ], [ false, %sm_line150 ], [ false, %if.then22 ], [ false, %sm_line140 ], [ false, %if.then18 ], [ false, %sm_line100 ], [ false, %if.then14 ], [ false, %sm_line90 ], [ false, %if.then10 ], [ false, %sm_line50 ], [ false, %if.then6 ], [ false, %sm_line40 ], [ false, %if.then2 ], [ false, %sm_check430 ], [ false, %sm_check370 ], [ false, %sm_check320 ], [ false, %sm_check270 ], [ false, %sm_check220 ], [ false, %sm_check170 ], [ false, %sm_check120 ], [ false, %sm_check70 ], [ false, %sm_check20 ], [ false, %sm_line10 ], [ false, %sm_line30 ], [ false, %sm_line60 ], [ false, %sm_line80 ], [ false, %sm_line110 ], [ false, %sm_line130 ], [ true, %sm_line160 ], [ false, %sm_line180 ], [ false, %sm_line210 ], [ false, %sm_line230 ], [ false, %sm_line260 ], [ false, %sm_line280 ], [ false, %sm_line310 ], [ false, %sm_line330 ], [ false, %sm_line360 ], [ false, %sm_line380 ], [ false, %sm_line410 ], [ false, %sm_line420 ], [ false, %sm_line440 ]
  %.be263 = phi i1 [ false, %sm_line460 ], [ false, %if.then70 ], [ false, %sm_line450 ], [ false, %if.then66 ], [ false, %sm_line400 ], [ false, %if.then62 ], [ false, %sm_line390 ], [ false, %if.then58 ], [ false, %sm_line350 ], [ false, %if.then54 ], [ false, %sm_line340 ], [ false, %if.then50 ], [ false, %sm_line300 ], [ false, %if.then46 ], [ false, %sm_line290 ], [ false, %if.then42 ], [ false, %sm_line250 ], [ false, %if.then38 ], [ false, %sm_line240 ], [ false, %if.then34 ], [ false, %sm_line200 ], [ false, %if.then30 ], [ false, %sm_line190 ], [ false, %if.then26 ], [ false, %sm_line150 ], [ false, %if.then22 ], [ false, %sm_line140 ], [ false, %if.then18 ], [ false, %sm_line100 ], [ false, %if.then14 ], [ false, %sm_line90 ], [ false, %if.then10 ], [ false, %sm_line50 ], [ false, %if.then6 ], [ false, %sm_line40 ], [ false, %if.then2 ], [ false, %sm_check430 ], [ false, %sm_check370 ], [ false, %sm_check320 ], [ false, %sm_check270 ], [ false, %sm_check220 ], [ true, %sm_check170 ], [ false, %sm_check120 ], [ false, %sm_check70 ], [ false, %sm_check20 ], [ false, %sm_line10 ], [ false, %sm_line30 ], [ false, %sm_line60 ], [ false, %sm_line80 ], [ false, %sm_line110 ], [ false, %sm_line130 ], [ false, %sm_line160 ], [ false, %sm_line180 ], [ false, %sm_line210 ], [ false, %sm_line230 ], [ false, %sm_line260 ], [ false, %sm_line280 ], [ false, %sm_line310 ], [ false, %sm_line330 ], [ false, %sm_line360 ], [ false, %sm_line380 ], [ false, %sm_line410 ], [ false, %sm_line420 ], [ false, %sm_line440 ]
  %.be264 = phi i1 [ false, %sm_line460 ], [ false, %if.then70 ], [ false, %sm_line450 ], [ false, %if.then66 ], [ false, %sm_line400 ], [ false, %if.then62 ], [ false, %sm_line390 ], [ false, %if.then58 ], [ false, %sm_line350 ], [ false, %if.then54 ], [ false, %sm_line340 ], [ false, %if.then50 ], [ false, %sm_line300 ], [ false, %if.then46 ], [ false, %sm_line290 ], [ false, %if.then42 ], [ false, %sm_line250 ], [ false, %if.then38 ], [ false, %sm_line240 ], [ false, %if.then34 ], [ false, %sm_line200 ], [ false, %if.then30 ], [ false, %sm_line190 ], [ false, %if.then26 ], [ false, %sm_line150 ], [ false, %if.then22 ], [ false, %sm_line140 ], [ false, %if.then18 ], [ false, %sm_line100 ], [ false, %if.then14 ], [ false, %sm_line90 ], [ false, %if.then10 ], [ false, %sm_line50 ], [ false, %if.then6 ], [ false, %sm_line40 ], [ false, %if.then2 ], [ false, %sm_check430 ], [ false, %sm_check370 ], [ false, %sm_check320 ], [ false, %sm_check270 ], [ false, %sm_check220 ], [ false, %sm_check170 ], [ false, %sm_check120 ], [ false, %sm_check70 ], [ false, %sm_check20 ], [ false, %sm_line10 ], [ false, %sm_line30 ], [ false, %sm_line60 ], [ false, %sm_line80 ], [ false, %sm_line110 ], [ false, %sm_line130 ], [ false, %sm_line160 ], [ true, %sm_line180 ], [ false, %sm_line210 ], [ false, %sm_line230 ], [ false, %sm_line260 ], [ false, %sm_line280 ], [ false, %sm_line310 ], [ false, %sm_line330 ], [ false, %sm_line360 ], [ false, %sm_line380 ], [ false, %sm_line410 ], [ false, %sm_line420 ], [ false, %sm_line440 ]
  %.be265 = phi i1 [ false, %sm_line460 ], [ false, %if.then70 ], [ false, %sm_line450 ], [ false, %if.then66 ], [ false, %sm_line400 ], [ false, %if.then62 ], [ false, %sm_line390 ], [ false, %if.then58 ], [ false, %sm_line350 ], [ false, %if.then54 ], [ false, %sm_line340 ], [ false, %if.then50 ], [ false, %sm_line300 ], [ false, %if.then46 ], [ false, %sm_line290 ], [ false, %if.then42 ], [ false, %sm_line250 ], [ false, %if.then38 ], [ false, %sm_line240 ], [ false, %if.then34 ], [ false, %sm_line200 ], [ false, %if.then30 ], [ true, %sm_line190 ], [ true, %if.then26 ], [ false, %sm_line150 ], [ false, %if.then22 ], [ false, %sm_line140 ], [ false, %if.then18 ], [ false, %sm_line100 ], [ false, %if.then14 ], [ false, %sm_line90 ], [ false, %if.then10 ], [ false, %sm_line50 ], [ false, %if.then6 ], [ false, %sm_line40 ], [ false, %if.then2 ], [ false, %sm_check430 ], [ false, %sm_check370 ], [ false, %sm_check320 ], [ false, %sm_check270 ], [ false, %sm_check220 ], [ false, %sm_check170 ], [ false, %sm_check120 ], [ false, %sm_check70 ], [ false, %sm_check20 ], [ false, %sm_line10 ], [ false, %sm_line30 ], [ false, %sm_line60 ], [ false, %sm_line80 ], [ false, %sm_line110 ], [ false, %sm_line130 ], [ false, %sm_line160 ], [ false, %sm_line180 ], [ false, %sm_line210 ], [ false, %sm_line230 ], [ false, %sm_line260 ], [ false, %sm_line280 ], [ false, %sm_line310 ], [ false, %sm_line330 ], [ false, %sm_line360 ], [ false, %sm_line380 ], [ false, %sm_line410 ], [ false, %sm_line420 ], [ false, %sm_line440 ]
  %.be266 = phi i1 [ false, %sm_line460 ], [ false, %if.then70 ], [ false, %sm_line450 ], [ false, %if.then66 ], [ false, %sm_line400 ], [ false, %if.then62 ], [ false, %sm_line390 ], [ false, %if.then58 ], [ false, %sm_line350 ], [ false, %if.then54 ], [ false, %sm_line340 ], [ false, %if.then50 ], [ false, %sm_line300 ], [ false, %if.then46 ], [ false, %sm_line290 ], [ false, %if.then42 ], [ false, %sm_line250 ], [ false, %if.then38 ], [ false, %sm_line240 ], [ false, %if.then34 ], [ true, %sm_line200 ], [ true, %if.then30 ], [ false, %sm_line190 ], [ false, %if.then26 ], [ false, %sm_line150 ], [ false, %if.then22 ], [ false, %sm_line140 ], [ false, %if.then18 ], [ false, %sm_line100 ], [ false, %if.then14 ], [ false, %sm_line90 ], [ false, %if.then10 ], [ false, %sm_line50 ], [ false, %if.then6 ], [ false, %sm_line40 ], [ false, %if.then2 ], [ false, %sm_check430 ], [ false, %sm_check370 ], [ false, %sm_check320 ], [ false, %sm_check270 ], [ false, %sm_check220 ], [ false, %sm_check170 ], [ false, %sm_check120 ], [ false, %sm_check70 ], [ false, %sm_check20 ], [ false, %sm_line10 ], [ false, %sm_line30 ], [ false, %sm_line60 ], [ false, %sm_line80 ], [ false, %sm_line110 ], [ false, %sm_line130 ], [ false, %sm_line160 ], [ false, %sm_line180 ], [ false, %sm_line210 ], [ false, %sm_line230 ], [ false, %sm_line260 ], [ false, %sm_line280 ], [ false, %sm_line310 ], [ false, %sm_line330 ], [ false, %sm_line360 ], [ false, %sm_line380 ], [ false, %sm_line410 ], [ false, %sm_line420 ], [ false, %sm_line440 ]
  %.be267 = phi i1 [ false, %sm_line460 ], [ false, %if.then70 ], [ false, %sm_line450 ], [ false, %if.then66 ], [ false, %sm_line400 ], [ false, %if.then62 ], [ false, %sm_line390 ], [ false, %if.then58 ], [ false, %sm_line350 ], [ false, %if.then54 ], [ false, %sm_line340 ], [ false, %if.then50 ], [ false, %sm_line300 ], [ false, %if.then46 ], [ false, %sm_line290 ], [ false, %if.then42 ], [ false, %sm_line250 ], [ false, %if.then38 ], [ false, %sm_line240 ], [ false, %if.then34 ], [ false, %sm_line200 ], [ false, %if.then30 ], [ false, %sm_line190 ], [ false, %if.then26 ], [ false, %sm_line150 ], [ false, %if.then22 ], [ false, %sm_line140 ], [ false, %if.then18 ], [ false, %sm_line100 ], [ false, %if.then14 ], [ false, %sm_line90 ], [ false, %if.then10 ], [ false, %sm_line50 ], [ false, %if.then6 ], [ false, %sm_line40 ], [ false, %if.then2 ], [ false, %sm_check430 ], [ false, %sm_check370 ], [ false, %sm_check320 ], [ false, %sm_check270 ], [ false, %sm_check220 ], [ false, %sm_check170 ], [ false, %sm_check120 ], [ false, %sm_check70 ], [ false, %sm_check20 ], [ false, %sm_line10 ], [ false, %sm_line30 ], [ false, %sm_line60 ], [ false, %sm_line80 ], [ false, %sm_line110 ], [ false, %sm_line130 ], [ false, %sm_line160 ], [ false, %sm_line180 ], [ true, %sm_line210 ], [ false, %sm_line230 ], [ false, %sm_line260 ], [ false, %sm_line280 ], [ false, %sm_line310 ], [ false, %sm_line330 ], [ false, %sm_line360 ], [ false, %sm_line380 ], [ false, %sm_line410 ], [ false, %sm_line420 ], [ false, %sm_line440 ]
  %.be268 = phi i1 [ false, %sm_line460 ], [ false, %if.then70 ], [ false, %sm_line450 ], [ false, %if.then66 ], [ false, %sm_line400 ], [ false, %if.then62 ], [ false, %sm_line390 ], [ false, %if.then58 ], [ false, %sm_line350 ], [ false, %if.then54 ], [ false, %sm_line340 ], [ false, %if.then50 ], [ false, %sm_line300 ], [ false, %if.then46 ], [ false, %sm_line290 ], [ false, %if.then42 ], [ false, %sm_line250 ], [ false, %if.then38 ], [ false, %sm_line240 ], [ false, %if.then34 ], [ false, %sm_line200 ], [ false, %if.then30 ], [ false, %sm_line190 ], [ false, %if.then26 ], [ false, %sm_line150 ], [ false, %if.then22 ], [ false, %sm_line140 ], [ false, %if.then18 ], [ false, %sm_line100 ], [ false, %if.then14 ], [ false, %sm_line90 ], [ false, %if.then10 ], [ false, %sm_line50 ], [ false, %if.then6 ], [ false, %sm_line40 ], [ false, %if.then2 ], [ false, %sm_check430 ], [ false, %sm_check370 ], [ false, %sm_check320 ], [ false, %sm_check270 ], [ true, %sm_check220 ], [ false, %sm_check170 ], [ false, %sm_check120 ], [ false, %sm_check70 ], [ false, %sm_check20 ], [ false, %sm_line10 ], [ false, %sm_line30 ], [ false, %sm_line60 ], [ false, %sm_line80 ], [ false, %sm_line110 ], [ false, %sm_line130 ], [ false, %sm_line160 ], [ false, %sm_line180 ], [ false, %sm_line210 ], [ false, %sm_line230 ], [ false, %sm_line260 ], [ false, %sm_line280 ], [ false, %sm_line310 ], [ false, %sm_line330 ], [ false, %sm_line360 ], [ false, %sm_line380 ], [ false, %sm_line410 ], [ false, %sm_line420 ], [ false, %sm_line440 ]
  %.be269 = phi i1 [ false, %sm_line460 ], [ false, %if.then70 ], [ false, %sm_line450 ], [ false, %if.then66 ], [ false, %sm_line400 ], [ false, %if.then62 ], [ false, %sm_line390 ], [ false, %if.then58 ], [ false, %sm_line350 ], [ false, %if.then54 ], [ false, %sm_line340 ], [ false, %if.then50 ], [ false, %sm_line300 ], [ false, %if.then46 ], [ false, %sm_line290 ], [ false, %if.then42 ], [ false, %sm_line250 ], [ false, %if.then38 ], [ false, %sm_line240 ], [ false, %if.then34 ], [ false, %sm_line200 ], [ false, %if.then30 ], [ false, %sm_line190 ], [ false, %if.then26 ], [ false, %sm_line150 ], [ false, %if.then22 ], [ false, %sm_line140 ], [ false, %if.then18 ], [ false, %sm_line100 ], [ false, %if.then14 ], [ false, %sm_line90 ], [ false, %if.then10 ], [ false, %sm_line50 ], [ false, %if.then6 ], [ false, %sm_line40 ], [ false, %if.then2 ], [ false, %sm_check430 ], [ false, %sm_check370 ], [ false, %sm_check320 ], [ false, %sm_check270 ], [ false, %sm_check220 ], [ false, %sm_check170 ], [ false, %sm_check120 ], [ false, %sm_check70 ], [ false, %sm_check20 ], [ false, %sm_line10 ], [ false, %sm_line30 ], [ false, %sm_line60 ], [ false, %sm_line80 ], [ false, %sm_line110 ], [ false, %sm_line130 ], [ false, %sm_line160 ], [ false, %sm_line180 ], [ false, %sm_line210 ], [ true, %sm_line230 ], [ false, %sm_line260 ], [ false, %sm_line280 ], [ false, %sm_line310 ], [ false, %sm_line330 ], [ false, %sm_line360 ], [ false, %sm_line380 ], [ false, %sm_line410 ], [ false, %sm_line420 ], [ false, %sm_line440 ]
  %.be270 = phi i1 [ false, %sm_line460 ], [ false, %if.then70 ], [ false, %sm_line450 ], [ false, %if.then66 ], [ false, %sm_line400 ], [ false, %if.then62 ], [ false, %sm_line390 ], [ false, %if.then58 ], [ false, %sm_line350 ], [ false, %if.then54 ], [ false, %sm_line340 ], [ false, %if.then50 ], [ false, %sm_line300 ], [ false, %if.then46 ], [ false, %sm_line290 ], [ false, %if.then42 ], [ false, %sm_line250 ], [ false, %if.then38 ], [ true, %sm_line240 ], [ true, %if.then34 ], [ false, %sm_line200 ], [ false, %if.then30 ], [ false, %sm_line190 ], [ false, %if.then26 ], [ false, %sm_line150 ], [ false, %if.then22 ], [ false, %sm_line140 ], [ false, %if.then18 ], [ false, %sm_line100 ], [ false, %if.then14 ], [ false, %sm_line90 ], [ false, %if.then10 ], [ false, %sm_line50 ], [ false, %if.then6 ], [ false, %sm_line40 ], [ false, %if.then2 ], [ false, %sm_check430 ], [ false, %sm_check370 ], [ false, %sm_check320 ], [ false, %sm_check270 ], [ false, %sm_check220 ], [ false, %sm_check170 ], [ false, %sm_check120 ], [ false, %sm_check70 ], [ false, %sm_check20 ], [ false, %sm_line10 ], [ false, %sm_line30 ], [ false, %sm_line60 ], [ false, %sm_line80 ], [ false, %sm_line110 ], [ false, %sm_line130 ], [ false, %sm_line160 ], [ false, %sm_line180 ], [ false, %sm_line210 ], [ false, %sm_line230 ], [ false, %sm_line260 ], [ false, %sm_line280 ], [ false, %sm_line310 ], [ false, %sm_line330 ], [ false, %sm_line360 ], [ false, %sm_line380 ], [ false, %sm_line410 ], [ false, %sm_line420 ], [ false, %sm_line440 ]
  %.be271 = phi i1 [ false, %sm_line460 ], [ false, %if.then70 ], [ false, %sm_line450 ], [ false, %if.then66 ], [ false, %sm_line400 ], [ false, %if.then62 ], [ false, %sm_line390 ], [ false, %if.then58 ], [ false, %sm_line350 ], [ false, %if.then54 ], [ false, %sm_line340 ], [ false, %if.then50 ], [ false, %sm_line300 ], [ false, %if.then46 ], [ false, %sm_line290 ], [ false, %if.then42 ], [ true, %sm_line250 ], [ true, %if.then38 ], [ false, %sm_line240 ], [ false, %if.then34 ], [ false, %sm_line200 ], [ false, %if.then30 ], [ false, %sm_line190 ], [ false, %if.then26 ], [ false, %sm_line150 ], [ false, %if.then22 ], [ false, %sm_line140 ], [ false, %if.then18 ], [ false, %sm_line100 ], [ false, %if.then14 ], [ false, %sm_line90 ], [ false, %if.then10 ], [ false, %sm_line50 ], [ false, %if.then6 ], [ false, %sm_line40 ], [ false, %if.then2 ], [ false, %sm_check430 ], [ false, %sm_check370 ], [ false, %sm_check320 ], [ false, %sm_check270 ], [ false, %sm_check220 ], [ false, %sm_check170 ], [ false, %sm_check120 ], [ false, %sm_check70 ], [ false, %sm_check20 ], [ false, %sm_line10 ], [ false, %sm_line30 ], [ false, %sm_line60 ], [ false, %sm_line80 ], [ false, %sm_line110 ], [ false, %sm_line130 ], [ false, %sm_line160 ], [ false, %sm_line180 ], [ false, %sm_line210 ], [ false, %sm_line230 ], [ false, %sm_line260 ], [ false, %sm_line280 ], [ false, %sm_line310 ], [ false, %sm_line330 ], [ false, %sm_line360 ], [ false, %sm_line380 ], [ false, %sm_line410 ], [ false, %sm_line420 ], [ false, %sm_line440 ]
  %.be272 = phi i1 [ false, %sm_line460 ], [ false, %if.then70 ], [ false, %sm_line450 ], [ false, %if.then66 ], [ false, %sm_line400 ], [ false, %if.then62 ], [ false, %sm_line390 ], [ false, %if.then58 ], [ false, %sm_line350 ], [ false, %if.then54 ], [ false, %sm_line340 ], [ false, %if.then50 ], [ false, %sm_line300 ], [ false, %if.then46 ], [ false, %sm_line290 ], [ false, %if.then42 ], [ false, %sm_line250 ], [ false, %if.then38 ], [ false, %sm_line240 ], [ false, %if.then34 ], [ false, %sm_line200 ], [ false, %if.then30 ], [ false, %sm_line190 ], [ false, %if.then26 ], [ false, %sm_line150 ], [ false, %if.then22 ], [ false, %sm_line140 ], [ false, %if.then18 ], [ false, %sm_line100 ], [ false, %if.then14 ], [ false, %sm_line90 ], [ false, %if.then10 ], [ false, %sm_line50 ], [ false, %if.then6 ], [ false, %sm_line40 ], [ false, %if.then2 ], [ false, %sm_check430 ], [ false, %sm_check370 ], [ false, %sm_check320 ], [ false, %sm_check270 ], [ false, %sm_check220 ], [ false, %sm_check170 ], [ false, %sm_check120 ], [ false, %sm_check70 ], [ false, %sm_check20 ], [ false, %sm_line10 ], [ false, %sm_line30 ], [ false, %sm_line60 ], [ false, %sm_line80 ], [ false, %sm_line110 ], [ false, %sm_line130 ], [ false, %sm_line160 ], [ false, %sm_line180 ], [ false, %sm_line210 ], [ false, %sm_line230 ], [ true, %sm_line260 ], [ false, %sm_line280 ], [ false, %sm_line310 ], [ false, %sm_line330 ], [ false, %sm_line360 ], [ false, %sm_line380 ], [ false, %sm_line410 ], [ false, %sm_line420 ], [ false, %sm_line440 ]
  %.be273 = phi i1 [ false, %sm_line460 ], [ false, %if.then70 ], [ false, %sm_line450 ], [ false, %if.then66 ], [ false, %sm_line400 ], [ false, %if.then62 ], [ false, %sm_line390 ], [ false, %if.then58 ], [ false, %sm_line350 ], [ false, %if.then54 ], [ false, %sm_line340 ], [ false, %if.then50 ], [ false, %sm_line300 ], [ false, %if.then46 ], [ false, %sm_line290 ], [ false, %if.then42 ], [ false, %sm_line250 ], [ false, %if.then38 ], [ false, %sm_line240 ], [ false, %if.then34 ], [ false, %sm_line200 ], [ false, %if.then30 ], [ false, %sm_line190 ], [ false, %if.then26 ], [ false, %sm_line150 ], [ false, %if.then22 ], [ false, %sm_line140 ], [ false, %if.then18 ], [ false, %sm_line100 ], [ false, %if.then14 ], [ false, %sm_line90 ], [ false, %if.then10 ], [ false, %sm_line50 ], [ false, %if.then6 ], [ false, %sm_line40 ], [ false, %if.then2 ], [ false, %sm_check430 ], [ false, %sm_check370 ], [ false, %sm_check320 ], [ true, %sm_check270 ], [ false, %sm_check220 ], [ false, %sm_check170 ], [ false, %sm_check120 ], [ false, %sm_check70 ], [ false, %sm_check20 ], [ false, %sm_line10 ], [ false, %sm_line30 ], [ false, %sm_line60 ], [ false, %sm_line80 ], [ false, %sm_line110 ], [ false, %sm_line130 ], [ false, %sm_line160 ], [ false, %sm_line180 ], [ false, %sm_line210 ], [ false, %sm_line230 ], [ false, %sm_line260 ], [ false, %sm_line280 ], [ false, %sm_line310 ], [ false, %sm_line330 ], [ false, %sm_line360 ], [ false, %sm_line380 ], [ false, %sm_line410 ], [ false, %sm_line420 ], [ false, %sm_line440 ]
  %.be274 = phi i1 [ false, %sm_line460 ], [ false, %if.then70 ], [ false, %sm_line450 ], [ false, %if.then66 ], [ false, %sm_line400 ], [ false, %if.then62 ], [ false, %sm_line390 ], [ false, %if.then58 ], [ false, %sm_line350 ], [ false, %if.then54 ], [ false, %sm_line340 ], [ false, %if.then50 ], [ false, %sm_line300 ], [ false, %if.then46 ], [ false, %sm_line290 ], [ false, %if.then42 ], [ false, %sm_line250 ], [ false, %if.then38 ], [ false, %sm_line240 ], [ false, %if.then34 ], [ false, %sm_line200 ], [ false, %if.then30 ], [ false, %sm_line190 ], [ false, %if.then26 ], [ false, %sm_line150 ], [ false, %if.then22 ], [ false, %sm_line140 ], [ false, %if.then18 ], [ false, %sm_line100 ], [ false, %if.then14 ], [ false, %sm_line90 ], [ false, %if.then10 ], [ false, %sm_line50 ], [ false, %if.then6 ], [ false, %sm_line40 ], [ false, %if.then2 ], [ false, %sm_check430 ], [ false, %sm_check370 ], [ false, %sm_check320 ], [ false, %sm_check270 ], [ false, %sm_check220 ], [ false, %sm_check170 ], [ false, %sm_check120 ], [ false, %sm_check70 ], [ false, %sm_check20 ], [ false, %sm_line10 ], [ false, %sm_line30 ], [ false, %sm_line60 ], [ false, %sm_line80 ], [ false, %sm_line110 ], [ false, %sm_line130 ], [ false, %sm_line160 ], [ false, %sm_line180 ], [ false, %sm_line210 ], [ false, %sm_line230 ], [ false, %sm_line260 ], [ true, %sm_line280 ], [ false, %sm_line310 ], [ false, %sm_line330 ], [ false, %sm_line360 ], [ false, %sm_line380 ], [ false, %sm_line410 ], [ false, %sm_line420 ], [ false, %sm_line440 ]
  %.be275 = phi i1 [ false, %sm_line460 ], [ false, %if.then70 ], [ false, %sm_line450 ], [ false, %if.then66 ], [ false, %sm_line400 ], [ false, %if.then62 ], [ false, %sm_line390 ], [ false, %if.then58 ], [ false, %sm_line350 ], [ false, %if.then54 ], [ false, %sm_line340 ], [ false, %if.then50 ], [ false, %sm_line300 ], [ false, %if.then46 ], [ true, %sm_line290 ], [ true, %if.then42 ], [ false, %sm_line250 ], [ false, %if.then38 ], [ false, %sm_line240 ], [ false, %if.then34 ], [ false, %sm_line200 ], [ false, %if.then30 ], [ false, %sm_line190 ], [ false, %if.then26 ], [ false, %sm_line150 ], [ false, %if.then22 ], [ false, %sm_line140 ], [ false, %if.then18 ], [ false, %sm_line100 ], [ false, %if.then14 ], [ false, %sm_line90 ], [ false, %if.then10 ], [ false, %sm_line50 ], [ false, %if.then6 ], [ false, %sm_line40 ], [ false, %if.then2 ], [ false, %sm_check430 ], [ false, %sm_check370 ], [ false, %sm_check320 ], [ false, %sm_check270 ], [ false, %sm_check220 ], [ false, %sm_check170 ], [ false, %sm_check120 ], [ false, %sm_check70 ], [ false, %sm_check20 ], [ false, %sm_line10 ], [ false, %sm_line30 ], [ false, %sm_line60 ], [ false, %sm_line80 ], [ false, %sm_line110 ], [ false, %sm_line130 ], [ false, %sm_line160 ], [ false, %sm_line180 ], [ false, %sm_line210 ], [ false, %sm_line230 ], [ false, %sm_line260 ], [ false, %sm_line280 ], [ false, %sm_line310 ], [ false, %sm_line330 ], [ false, %sm_line360 ], [ false, %sm_line380 ], [ false, %sm_line410 ], [ false, %sm_line420 ], [ false, %sm_line440 ]
  %.be276 = phi i1 [ false, %sm_line460 ], [ false, %if.then70 ], [ false, %sm_line450 ], [ false, %if.then66 ], [ false, %sm_line400 ], [ false, %if.then62 ], [ false, %sm_line390 ], [ false, %if.then58 ], [ false, %sm_line350 ], [ false, %if.then54 ], [ false, %sm_line340 ], [ false, %if.then50 ], [ true, %sm_line300 ], [ true, %if.then46 ], [ false, %sm_line290 ], [ false, %if.then42 ], [ false, %sm_line250 ], [ false, %if.then38 ], [ false, %sm_line240 ], [ false, %if.then34 ], [ false, %sm_line200 ], [ false, %if.then30 ], [ false, %sm_line190 ], [ false, %if.then26 ], [ false, %sm_line150 ], [ false, %if.then22 ], [ false, %sm_line140 ], [ false, %if.then18 ], [ false, %sm_line100 ], [ false, %if.then14 ], [ false, %sm_line90 ], [ false, %if.then10 ], [ false, %sm_line50 ], [ false, %if.then6 ], [ false, %sm_line40 ], [ false, %if.then2 ], [ false, %sm_check430 ], [ false, %sm_check370 ], [ false, %sm_check320 ], [ false, %sm_check270 ], [ false, %sm_check220 ], [ false, %sm_check170 ], [ false, %sm_check120 ], [ false, %sm_check70 ], [ false, %sm_check20 ], [ false, %sm_line10 ], [ false, %sm_line30 ], [ false, %sm_line60 ], [ false, %sm_line80 ], [ false, %sm_line110 ], [ false, %sm_line130 ], [ false, %sm_line160 ], [ false, %sm_line180 ], [ false, %sm_line210 ], [ false, %sm_line230 ], [ false, %sm_line260 ], [ false, %sm_line280 ], [ false, %sm_line310 ], [ false, %sm_line330 ], [ false, %sm_line360 ], [ false, %sm_line380 ], [ false, %sm_line410 ], [ false, %sm_line420 ], [ false, %sm_line440 ]
  %.be277 = phi i1 [ false, %sm_line460 ], [ false, %if.then70 ], [ false, %sm_line450 ], [ false, %if.then66 ], [ false, %sm_line400 ], [ false, %if.then62 ], [ false, %sm_line390 ], [ false, %if.then58 ], [ false, %sm_line350 ], [ false, %if.then54 ], [ false, %sm_line340 ], [ false, %if.then50 ], [ false, %sm_line300 ], [ false, %if.then46 ], [ false, %sm_line290 ], [ false, %if.then42 ], [ false, %sm_line250 ], [ false, %if.then38 ], [ false, %sm_line240 ], [ false, %if.then34 ], [ false, %sm_line200 ], [ false, %if.then30 ], [ false, %sm_line190 ], [ false, %if.then26 ], [ false, %sm_line150 ], [ false, %if.then22 ], [ false, %sm_line140 ], [ false, %if.then18 ], [ false, %sm_line100 ], [ false, %if.then14 ], [ false, %sm_line90 ], [ false, %if.then10 ], [ false, %sm_line50 ], [ false, %if.then6 ], [ false, %sm_line40 ], [ false, %if.then2 ], [ false, %sm_check430 ], [ false, %sm_check370 ], [ false, %sm_check320 ], [ false, %sm_check270 ], [ false, %sm_check220 ], [ false, %sm_check170 ], [ false, %sm_check120 ], [ false, %sm_check70 ], [ false, %sm_check20 ], [ false, %sm_line10 ], [ false, %sm_line30 ], [ false, %sm_line60 ], [ false, %sm_line80 ], [ false, %sm_line110 ], [ false, %sm_line130 ], [ false, %sm_line160 ], [ false, %sm_line180 ], [ false, %sm_line210 ], [ false, %sm_line230 ], [ false, %sm_line260 ], [ false, %sm_line280 ], [ true, %sm_line310 ], [ false, %sm_line330 ], [ false, %sm_line360 ], [ false, %sm_line380 ], [ false, %sm_line410 ], [ false, %sm_line420 ], [ false, %sm_line440 ]
  %.be278 = phi i1 [ false, %sm_line460 ], [ false, %if.then70 ], [ false, %sm_line450 ], [ false, %if.then66 ], [ false, %sm_line400 ], [ false, %if.then62 ], [ false, %sm_line390 ], [ false, %if.then58 ], [ false, %sm_line350 ], [ false, %if.then54 ], [ false, %sm_line340 ], [ false, %if.then50 ], [ false, %sm_line300 ], [ false, %if.then46 ], [ false, %sm_line290 ], [ false, %if.then42 ], [ false, %sm_line250 ], [ false, %if.then38 ], [ false, %sm_line240 ], [ false, %if.then34 ], [ false, %sm_line200 ], [ false, %if.then30 ], [ false, %sm_line190 ], [ false, %if.then26 ], [ false, %sm_line150 ], [ false, %if.then22 ], [ false, %sm_line140 ], [ false, %if.then18 ], [ false, %sm_line100 ], [ false, %if.then14 ], [ false, %sm_line90 ], [ false, %if.then10 ], [ false, %sm_line50 ], [ false, %if.then6 ], [ false, %sm_line40 ], [ false, %if.then2 ], [ false, %sm_check430 ], [ false, %sm_check370 ], [ true, %sm_check320 ], [ false, %sm_check270 ], [ false, %sm_check220 ], [ false, %sm_check170 ], [ false, %sm_check120 ], [ false, %sm_check70 ], [ false, %sm_check20 ], [ false, %sm_line10 ], [ false, %sm_line30 ], [ false, %sm_line60 ], [ false, %sm_line80 ], [ false, %sm_line110 ], [ false, %sm_line130 ], [ false, %sm_line160 ], [ false, %sm_line180 ], [ false, %sm_line210 ], [ false, %sm_line230 ], [ false, %sm_line260 ], [ false, %sm_line280 ], [ false, %sm_line310 ], [ false, %sm_line330 ], [ false, %sm_line360 ], [ false, %sm_line380 ], [ false, %sm_line410 ], [ false, %sm_line420 ], [ false, %sm_line440 ]
  %.be279 = phi i1 [ false, %sm_line460 ], [ false, %if.then70 ], [ false, %sm_line450 ], [ false, %if.then66 ], [ false, %sm_line400 ], [ false, %if.then62 ], [ false, %sm_line390 ], [ false, %if.then58 ], [ false, %sm_line350 ], [ false, %if.then54 ], [ false, %sm_line340 ], [ false, %if.then50 ], [ false, %sm_line300 ], [ false, %if.then46 ], [ false, %sm_line290 ], [ false, %if.then42 ], [ false, %sm_line250 ], [ false, %if.then38 ], [ false, %sm_line240 ], [ false, %if.then34 ], [ false, %sm_line200 ], [ false, %if.then30 ], [ false, %sm_line190 ], [ false, %if.then26 ], [ false, %sm_line150 ], [ false, %if.then22 ], [ false, %sm_line140 ], [ false, %if.then18 ], [ false, %sm_line100 ], [ false, %if.then14 ], [ false, %sm_line90 ], [ false, %if.then10 ], [ false, %sm_line50 ], [ false, %if.then6 ], [ false, %sm_line40 ], [ false, %if.then2 ], [ false, %sm_check430 ], [ false, %sm_check370 ], [ false, %sm_check320 ], [ false, %sm_check270 ], [ false, %sm_check220 ], [ false, %sm_check170 ], [ false, %sm_check120 ], [ false, %sm_check70 ], [ false, %sm_check20 ], [ false, %sm_line10 ], [ false, %sm_line30 ], [ false, %sm_line60 ], [ false, %sm_line80 ], [ false, %sm_line110 ], [ false, %sm_line130 ], [ false, %sm_line160 ], [ false, %sm_line180 ], [ false, %sm_line210 ], [ false, %sm_line230 ], [ false, %sm_line260 ], [ false, %sm_line280 ], [ false, %sm_line310 ], [ true, %sm_line330 ], [ false, %sm_line360 ], [ false, %sm_line380 ], [ false, %sm_line410 ], [ false, %sm_line420 ], [ false, %sm_line440 ]
  %.be280 = phi i1 [ false, %sm_line460 ], [ false, %if.then70 ], [ false, %sm_line450 ], [ false, %if.then66 ], [ false, %sm_line400 ], [ false, %if.then62 ], [ false, %sm_line390 ], [ false, %if.then58 ], [ false, %sm_line350 ], [ false, %if.then54 ], [ true, %sm_line340 ], [ true, %if.then50 ], [ false, %sm_line300 ], [ false, %if.then46 ], [ false, %sm_line290 ], [ false, %if.then42 ], [ false, %sm_line250 ], [ false, %if.then38 ], [ false, %sm_line240 ], [ false, %if.then34 ], [ false, %sm_line200 ], [ false, %if.then30 ], [ false, %sm_line190 ], [ false, %if.then26 ], [ false, %sm_line150 ], [ false, %if.then22 ], [ false, %sm_line140 ], [ false, %if.then18 ], [ false, %sm_line100 ], [ false, %if.then14 ], [ false, %sm_line90 ], [ false, %if.then10 ], [ false, %sm_line50 ], [ false, %if.then6 ], [ false, %sm_line40 ], [ false, %if.then2 ], [ false, %sm_check430 ], [ false, %sm_check370 ], [ false, %sm_check320 ], [ false, %sm_check270 ], [ false, %sm_check220 ], [ false, %sm_check170 ], [ false, %sm_check120 ], [ false, %sm_check70 ], [ false, %sm_check20 ], [ false, %sm_line10 ], [ false, %sm_line30 ], [ false, %sm_line60 ], [ false, %sm_line80 ], [ false, %sm_line110 ], [ false, %sm_line130 ], [ false, %sm_line160 ], [ false, %sm_line180 ], [ false, %sm_line210 ], [ false, %sm_line230 ], [ false, %sm_line260 ], [ false, %sm_line280 ], [ false, %sm_line310 ], [ false, %sm_line330 ], [ false, %sm_line360 ], [ false, %sm_line380 ], [ false, %sm_line410 ], [ false, %sm_line420 ], [ false, %sm_line440 ]
  %.be281 = phi i1 [ false, %sm_line460 ], [ false, %if.then70 ], [ false, %sm_line450 ], [ false, %if.then66 ], [ false, %sm_line400 ], [ false, %if.then62 ], [ false, %sm_line390 ], [ false, %if.then58 ], [ true, %sm_line350 ], [ true, %if.then54 ], [ false, %sm_line340 ], [ false, %if.then50 ], [ false, %sm_line300 ], [ false, %if.then46 ], [ false, %sm_line290 ], [ false, %if.then42 ], [ false, %sm_line250 ], [ false, %if.then38 ], [ false, %sm_line240 ], [ false, %if.then34 ], [ false, %sm_line200 ], [ false, %if.then30 ], [ false, %sm_line190 ], [ false, %if.then26 ], [ false, %sm_line150 ], [ false, %if.then22 ], [ false, %sm_line140 ], [ false, %if.then18 ], [ false, %sm_line100 ], [ false, %if.then14 ], [ false, %sm_line90 ], [ false, %if.then10 ], [ false, %sm_line50 ], [ false, %if.then6 ], [ false, %sm_line40 ], [ false, %if.then2 ], [ false, %sm_check430 ], [ false, %sm_check370 ], [ false, %sm_check320 ], [ false, %sm_check270 ], [ false, %sm_check220 ], [ false, %sm_check170 ], [ false, %sm_check120 ], [ false, %sm_check70 ], [ false, %sm_check20 ], [ false, %sm_line10 ], [ false, %sm_line30 ], [ false, %sm_line60 ], [ false, %sm_line80 ], [ false, %sm_line110 ], [ false, %sm_line130 ], [ false, %sm_line160 ], [ false, %sm_line180 ], [ false, %sm_line210 ], [ false, %sm_line230 ], [ false, %sm_line260 ], [ false, %sm_line280 ], [ false, %sm_line310 ], [ false, %sm_line330 ], [ false, %sm_line360 ], [ false, %sm_line380 ], [ false, %sm_line410 ], [ false, %sm_line420 ], [ false, %sm_line440 ]
  %.be282 = phi i1 [ false, %sm_line460 ], [ false, %if.then70 ], [ false, %sm_line450 ], [ false, %if.then66 ], [ false, %sm_line400 ], [ false, %if.then62 ], [ false, %sm_line390 ], [ false, %if.then58 ], [ false, %sm_line350 ], [ false, %if.then54 ], [ false, %sm_line340 ], [ false, %if.then50 ], [ false, %sm_line300 ], [ false, %if.then46 ], [ false, %sm_line290 ], [ false, %if.then42 ], [ false, %sm_line250 ], [ false, %if.then38 ], [ false, %sm_line240 ], [ false, %if.then34 ], [ false, %sm_line200 ], [ false, %if.then30 ], [ false, %sm_line190 ], [ false, %if.then26 ], [ false, %sm_line150 ], [ false, %if.then22 ], [ false, %sm_line140 ], [ false, %if.then18 ], [ false, %sm_line100 ], [ false, %if.then14 ], [ false, %sm_line90 ], [ false, %if.then10 ], [ false, %sm_line50 ], [ false, %if.then6 ], [ false, %sm_line40 ], [ false, %if.then2 ], [ false, %sm_check430 ], [ false, %sm_check370 ], [ false, %sm_check320 ], [ false, %sm_check270 ], [ false, %sm_check220 ], [ false, %sm_check170 ], [ false, %sm_check120 ], [ false, %sm_check70 ], [ false, %sm_check20 ], [ false, %sm_line10 ], [ false, %sm_line30 ], [ false, %sm_line60 ], [ false, %sm_line80 ], [ false, %sm_line110 ], [ false, %sm_line130 ], [ false, %sm_line160 ], [ false, %sm_line180 ], [ false, %sm_line210 ], [ false, %sm_line230 ], [ false, %sm_line260 ], [ false, %sm_line280 ], [ false, %sm_line310 ], [ false, %sm_line330 ], [ true, %sm_line360 ], [ false, %sm_line380 ], [ false, %sm_line410 ], [ false, %sm_line420 ], [ false, %sm_line440 ]
  %.be283 = phi i1 [ false, %sm_line460 ], [ false, %if.then70 ], [ false, %sm_line450 ], [ false, %if.then66 ], [ false, %sm_line400 ], [ false, %if.then62 ], [ false, %sm_line390 ], [ false, %if.then58 ], [ false, %sm_line350 ], [ false, %if.then54 ], [ false, %sm_line340 ], [ false, %if.then50 ], [ false, %sm_line300 ], [ false, %if.then46 ], [ false, %sm_line290 ], [ false, %if.then42 ], [ false, %sm_line250 ], [ false, %if.then38 ], [ false, %sm_line240 ], [ false, %if.then34 ], [ false, %sm_line200 ], [ false, %if.then30 ], [ false, %sm_line190 ], [ false, %if.then26 ], [ false, %sm_line150 ], [ false, %if.then22 ], [ false, %sm_line140 ], [ false, %if.then18 ], [ false, %sm_line100 ], [ false, %if.then14 ], [ false, %sm_line90 ], [ false, %if.then10 ], [ false, %sm_line50 ], [ false, %if.then6 ], [ false, %sm_line40 ], [ false, %if.then2 ], [ false, %sm_check430 ], [ true, %sm_check370 ], [ false, %sm_check320 ], [ false, %sm_check270 ], [ false, %sm_check220 ], [ false, %sm_check170 ], [ false, %sm_check120 ], [ false, %sm_check70 ], [ false, %sm_check20 ], [ false, %sm_line10 ], [ false, %sm_line30 ], [ false, %sm_line60 ], [ false, %sm_line80 ], [ false, %sm_line110 ], [ false, %sm_line130 ], [ false, %sm_line160 ], [ false, %sm_line180 ], [ false, %sm_line210 ], [ false, %sm_line230 ], [ false, %sm_line260 ], [ false, %sm_line280 ], [ false, %sm_line310 ], [ false, %sm_line330 ], [ false, %sm_line360 ], [ false, %sm_line380 ], [ false, %sm_line410 ], [ false, %sm_line420 ], [ false, %sm_line440 ]
  %.be284 = phi i1 [ false, %sm_line460 ], [ false, %if.then70 ], [ false, %sm_line450 ], [ false, %if.then66 ], [ false, %sm_line400 ], [ false, %if.then62 ], [ false, %sm_line390 ], [ false, %if.then58 ], [ false, %sm_line350 ], [ false, %if.then54 ], [ false, %sm_line340 ], [ false, %if.then50 ], [ false, %sm_line300 ], [ false, %if.then46 ], [ false, %sm_line290 ], [ false, %if.then42 ], [ false, %sm_line250 ], [ false, %if.then38 ], [ false, %sm_line240 ], [ false, %if.then34 ], [ false, %sm_line200 ], [ false, %if.then30 ], [ false, %sm_line190 ], [ false, %if.then26 ], [ false, %sm_line150 ], [ false, %if.then22 ], [ false, %sm_line140 ], [ false, %if.then18 ], [ false, %sm_line100 ], [ false, %if.then14 ], [ false, %sm_line90 ], [ false, %if.then10 ], [ false, %sm_line50 ], [ false, %if.then6 ], [ false, %sm_line40 ], [ false, %if.then2 ], [ false, %sm_check430 ], [ false, %sm_check370 ], [ false, %sm_check320 ], [ false, %sm_check270 ], [ false, %sm_check220 ], [ false, %sm_check170 ], [ false, %sm_check120 ], [ false, %sm_check70 ], [ false, %sm_check20 ], [ false, %sm_line10 ], [ false, %sm_line30 ], [ false, %sm_line60 ], [ false, %sm_line80 ], [ false, %sm_line110 ], [ false, %sm_line130 ], [ false, %sm_line160 ], [ false, %sm_line180 ], [ false, %sm_line210 ], [ false, %sm_line230 ], [ false, %sm_line260 ], [ false, %sm_line280 ], [ false, %sm_line310 ], [ false, %sm_line330 ], [ false, %sm_line360 ], [ true, %sm_line380 ], [ false, %sm_line410 ], [ false, %sm_line420 ], [ false, %sm_line440 ]
  %.be285 = phi i1 [ false, %sm_line460 ], [ false, %if.then70 ], [ false, %sm_line450 ], [ false, %if.then66 ], [ false, %sm_line400 ], [ false, %if.then62 ], [ true, %sm_line390 ], [ true, %if.then58 ], [ false, %sm_line350 ], [ false, %if.then54 ], [ false, %sm_line340 ], [ false, %if.then50 ], [ false, %sm_line300 ], [ false, %if.then46 ], [ false, %sm_line290 ], [ false, %if.then42 ], [ false, %sm_line250 ], [ false, %if.then38 ], [ false, %sm_line240 ], [ false, %if.then34 ], [ false, %sm_line200 ], [ false, %if.then30 ], [ false, %sm_line190 ], [ false, %if.then26 ], [ false, %sm_line150 ], [ false, %if.then22 ], [ false, %sm_line140 ], [ false, %if.then18 ], [ false, %sm_line100 ], [ false, %if.then14 ], [ false, %sm_line90 ], [ false, %if.then10 ], [ false, %sm_line50 ], [ false, %if.then6 ], [ false, %sm_line40 ], [ false, %if.then2 ], [ false, %sm_check430 ], [ false, %sm_check370 ], [ false, %sm_check320 ], [ false, %sm_check270 ], [ false, %sm_check220 ], [ false, %sm_check170 ], [ false, %sm_check120 ], [ false, %sm_check70 ], [ false, %sm_check20 ], [ false, %sm_line10 ], [ false, %sm_line30 ], [ false, %sm_line60 ], [ false, %sm_line80 ], [ false, %sm_line110 ], [ false, %sm_line130 ], [ false, %sm_line160 ], [ false, %sm_line180 ], [ false, %sm_line210 ], [ false, %sm_line230 ], [ false, %sm_line260 ], [ false, %sm_line280 ], [ false, %sm_line310 ], [ false, %sm_line330 ], [ false, %sm_line360 ], [ false, %sm_line380 ], [ false, %sm_line410 ], [ false, %sm_line420 ], [ false, %sm_line440 ]
  %.be286 = phi i1 [ false, %sm_line460 ], [ false, %if.then70 ], [ false, %sm_line450 ], [ false, %if.then66 ], [ true, %sm_line400 ], [ true, %if.then62 ], [ false, %sm_line390 ], [ false, %if.then58 ], [ false, %sm_line350 ], [ false, %if.then54 ], [ false, %sm_line340 ], [ false, %if.then50 ], [ false, %sm_line300 ], [ false, %if.then46 ], [ false, %sm_line290 ], [ false, %if.then42 ], [ false, %sm_line250 ], [ false, %if.then38 ], [ false, %sm_line240 ], [ false, %if.then34 ], [ false, %sm_line200 ], [ false, %if.then30 ], [ false, %sm_line190 ], [ false, %if.then26 ], [ false, %sm_line150 ], [ false, %if.then22 ], [ false, %sm_line140 ], [ false, %if.then18 ], [ false, %sm_line100 ], [ false, %if.then14 ], [ false, %sm_line90 ], [ false, %if.then10 ], [ false, %sm_line50 ], [ false, %if.then6 ], [ false, %sm_line40 ], [ false, %if.then2 ], [ false, %sm_check430 ], [ false, %sm_check370 ], [ false, %sm_check320 ], [ false, %sm_check270 ], [ false, %sm_check220 ], [ false, %sm_check170 ], [ false, %sm_check120 ], [ false, %sm_check70 ], [ false, %sm_check20 ], [ false, %sm_line10 ], [ false, %sm_line30 ], [ false, %sm_line60 ], [ false, %sm_line80 ], [ false, %sm_line110 ], [ false, %sm_line130 ], [ false, %sm_line160 ], [ false, %sm_line180 ], [ false, %sm_line210 ], [ false, %sm_line230 ], [ false, %sm_line260 ], [ false, %sm_line280 ], [ false, %sm_line310 ], [ false, %sm_line330 ], [ false, %sm_line360 ], [ false, %sm_line380 ], [ false, %sm_line410 ], [ false, %sm_line420 ], [ false, %sm_line440 ]
  %.be287 = phi i1 [ false, %sm_line460 ], [ false, %if.then70 ], [ false, %sm_line450 ], [ false, %if.then66 ], [ false, %sm_line400 ], [ false, %if.then62 ], [ false, %sm_line390 ], [ false, %if.then58 ], [ false, %sm_line350 ], [ false, %if.then54 ], [ false, %sm_line340 ], [ false, %if.then50 ], [ false, %sm_line300 ], [ false, %if.then46 ], [ false, %sm_line290 ], [ false, %if.then42 ], [ false, %sm_line250 ], [ false, %if.then38 ], [ false, %sm_line240 ], [ false, %if.then34 ], [ false, %sm_line200 ], [ false, %if.then30 ], [ false, %sm_line190 ], [ false, %if.then26 ], [ false, %sm_line150 ], [ false, %if.then22 ], [ false, %sm_line140 ], [ false, %if.then18 ], [ false, %sm_line100 ], [ false, %if.then14 ], [ false, %sm_line90 ], [ false, %if.then10 ], [ false, %sm_line50 ], [ false, %if.then6 ], [ false, %sm_line40 ], [ false, %if.then2 ], [ false, %sm_check430 ], [ false, %sm_check370 ], [ false, %sm_check320 ], [ false, %sm_check270 ], [ false, %sm_check220 ], [ false, %sm_check170 ], [ false, %sm_check120 ], [ false, %sm_check70 ], [ false, %sm_check20 ], [ false, %sm_line10 ], [ false, %sm_line30 ], [ false, %sm_line60 ], [ false, %sm_line80 ], [ false, %sm_line110 ], [ false, %sm_line130 ], [ false, %sm_line160 ], [ false, %sm_line180 ], [ false, %sm_line210 ], [ false, %sm_line230 ], [ false, %sm_line260 ], [ false, %sm_line280 ], [ false, %sm_line310 ], [ false, %sm_line330 ], [ false, %sm_line360 ], [ false, %sm_line380 ], [ true, %sm_line410 ], [ false, %sm_line420 ], [ false, %sm_line440 ]
  %.be288 = phi i1 [ false, %sm_line460 ], [ false, %if.then70 ], [ false, %sm_line450 ], [ false, %if.then66 ], [ false, %sm_line400 ], [ false, %if.then62 ], [ false, %sm_line390 ], [ false, %if.then58 ], [ false, %sm_line350 ], [ false, %if.then54 ], [ false, %sm_line340 ], [ false, %if.then50 ], [ false, %sm_line300 ], [ false, %if.then46 ], [ false, %sm_line290 ], [ false, %if.then42 ], [ false, %sm_line250 ], [ false, %if.then38 ], [ false, %sm_line240 ], [ false, %if.then34 ], [ false, %sm_line200 ], [ false, %if.then30 ], [ false, %sm_line190 ], [ false, %if.then26 ], [ false, %sm_line150 ], [ false, %if.then22 ], [ false, %sm_line140 ], [ false, %if.then18 ], [ false, %sm_line100 ], [ false, %if.then14 ], [ false, %sm_line90 ], [ false, %if.then10 ], [ false, %sm_line50 ], [ false, %if.then6 ], [ false, %sm_line40 ], [ false, %if.then2 ], [ false, %sm_check430 ], [ false, %sm_check370 ], [ false, %sm_check320 ], [ false, %sm_check270 ], [ false, %sm_check220 ], [ false, %sm_check170 ], [ false, %sm_check120 ], [ false, %sm_check70 ], [ false, %sm_check20 ], [ false, %sm_line10 ], [ false, %sm_line30 ], [ false, %sm_line60 ], [ false, %sm_line80 ], [ false, %sm_line110 ], [ false, %sm_line130 ], [ false, %sm_line160 ], [ false, %sm_line180 ], [ false, %sm_line210 ], [ false, %sm_line230 ], [ false, %sm_line260 ], [ false, %sm_line280 ], [ false, %sm_line310 ], [ false, %sm_line330 ], [ false, %sm_line360 ], [ false, %sm_line380 ], [ false, %sm_line410 ], [ true, %sm_line420 ], [ false, %sm_line440 ]
  %.be289 = phi i1 [ false, %sm_line460 ], [ false, %if.then70 ], [ false, %sm_line450 ], [ false, %if.then66 ], [ false, %sm_line400 ], [ false, %if.then62 ], [ false, %sm_line390 ], [ false, %if.then58 ], [ false, %sm_line350 ], [ false, %if.then54 ], [ false, %sm_line340 ], [ false, %if.then50 ], [ false, %sm_line300 ], [ false, %if.then46 ], [ false, %sm_line290 ], [ false, %if.then42 ], [ false, %sm_line250 ], [ false, %if.then38 ], [ false, %sm_line240 ], [ false, %if.then34 ], [ false, %sm_line200 ], [ false, %if.then30 ], [ false, %sm_line190 ], [ false, %if.then26 ], [ false, %sm_line150 ], [ false, %if.then22 ], [ false, %sm_line140 ], [ false, %if.then18 ], [ false, %sm_line100 ], [ false, %if.then14 ], [ false, %sm_line90 ], [ false, %if.then10 ], [ false, %sm_line50 ], [ false, %if.then6 ], [ false, %sm_line40 ], [ false, %if.then2 ], [ true, %sm_check430 ], [ false, %sm_check370 ], [ false, %sm_check320 ], [ false, %sm_check270 ], [ false, %sm_check220 ], [ false, %sm_check170 ], [ false, %sm_check120 ], [ false, %sm_check70 ], [ false, %sm_check20 ], [ false, %sm_line10 ], [ false, %sm_line30 ], [ false, %sm_line60 ], [ false, %sm_line80 ], [ false, %sm_line110 ], [ false, %sm_line130 ], [ false, %sm_line160 ], [ false, %sm_line180 ], [ false, %sm_line210 ], [ false, %sm_line230 ], [ false, %sm_line260 ], [ false, %sm_line280 ], [ false, %sm_line310 ], [ false, %sm_line330 ], [ false, %sm_line360 ], [ false, %sm_line380 ], [ false, %sm_line410 ], [ false, %sm_line420 ], [ false, %sm_line440 ]
  %.be290 = phi i1 [ false, %sm_line460 ], [ false, %if.then70 ], [ false, %sm_line450 ], [ false, %if.then66 ], [ false, %sm_line400 ], [ false, %if.then62 ], [ false, %sm_line390 ], [ false, %if.then58 ], [ false, %sm_line350 ], [ false, %if.then54 ], [ false, %sm_line340 ], [ false, %if.then50 ], [ false, %sm_line300 ], [ false, %if.then46 ], [ false, %sm_line290 ], [ false, %if.then42 ], [ false, %sm_line250 ], [ false, %if.then38 ], [ false, %sm_line240 ], [ false, %if.then34 ], [ false, %sm_line200 ], [ false, %if.then30 ], [ false, %sm_line190 ], [ false, %if.then26 ], [ false, %sm_line150 ], [ false, %if.then22 ], [ false, %sm_line140 ], [ false, %if.then18 ], [ false, %sm_line100 ], [ false, %if.then14 ], [ false, %sm_line90 ], [ false, %if.then10 ], [ false, %sm_line50 ], [ false, %if.then6 ], [ false, %sm_line40 ], [ false, %if.then2 ], [ false, %sm_check430 ], [ false, %sm_check370 ], [ false, %sm_check320 ], [ false, %sm_check270 ], [ false, %sm_check220 ], [ false, %sm_check170 ], [ false, %sm_check120 ], [ false, %sm_check70 ], [ false, %sm_check20 ], [ false, %sm_line10 ], [ false, %sm_line30 ], [ false, %sm_line60 ], [ false, %sm_line80 ], [ false, %sm_line110 ], [ false, %sm_line130 ], [ false, %sm_line160 ], [ false, %sm_line180 ], [ false, %sm_line210 ], [ false, %sm_line230 ], [ false, %sm_line260 ], [ false, %sm_line280 ], [ false, %sm_line310 ], [ false, %sm_line330 ], [ false, %sm_line360 ], [ false, %sm_line380 ], [ false, %sm_line410 ], [ false, %sm_line420 ], [ true, %sm_line440 ]
  %.be291 = phi i1 [ false, %sm_line460 ], [ false, %if.then70 ], [ true, %sm_line450 ], [ true, %if.then66 ], [ false, %sm_line400 ], [ false, %if.then62 ], [ false, %sm_line390 ], [ false, %if.then58 ], [ false, %sm_line350 ], [ false, %if.then54 ], [ false, %sm_line340 ], [ false, %if.then50 ], [ false, %sm_line300 ], [ false, %if.then46 ], [ false, %sm_line290 ], [ false, %if.then42 ], [ false, %sm_line250 ], [ false, %if.then38 ], [ false, %sm_line240 ], [ false, %if.then34 ], [ false, %sm_line200 ], [ false, %if.then30 ], [ false, %sm_line190 ], [ false, %if.then26 ], [ false, %sm_line150 ], [ false, %if.then22 ], [ false, %sm_line140 ], [ false, %if.then18 ], [ false, %sm_line100 ], [ false, %if.then14 ], [ false, %sm_line90 ], [ false, %if.then10 ], [ false, %sm_line50 ], [ false, %if.then6 ], [ false, %sm_line40 ], [ false, %if.then2 ], [ false, %sm_check430 ], [ false, %sm_check370 ], [ false, %sm_check320 ], [ false, %sm_check270 ], [ false, %sm_check220 ], [ false, %sm_check170 ], [ false, %sm_check120 ], [ false, %sm_check70 ], [ false, %sm_check20 ], [ false, %sm_line10 ], [ false, %sm_line30 ], [ false, %sm_line60 ], [ false, %sm_line80 ], [ false, %sm_line110 ], [ false, %sm_line130 ], [ false, %sm_line160 ], [ false, %sm_line180 ], [ false, %sm_line210 ], [ false, %sm_line230 ], [ false, %sm_line260 ], [ false, %sm_line280 ], [ false, %sm_line310 ], [ false, %sm_line330 ], [ false, %sm_line360 ], [ false, %sm_line380 ], [ false, %sm_line410 ], [ false, %sm_line420 ], [ false, %sm_line440 ]
  %.0185.be = phi double [ %.0185, %sm_line460 ], [ %.0185, %if.then70 ], [ %.0185, %sm_line450 ], [ %.0185, %if.then66 ], [ %.0185, %sm_line400 ], [ %.0185, %if.then62 ], [ %.0185, %sm_line390 ], [ %.0185, %if.then58 ], [ %.0185, %sm_line350 ], [ %.0185, %if.then54 ], [ %.0185, %sm_line340 ], [ %.0185, %if.then50 ], [ %.0185, %sm_line300 ], [ %.0185, %if.then46 ], [ %.0185, %sm_line290 ], [ %.0185, %if.then42 ], [ %.0185, %sm_line250 ], [ %.0185, %if.then38 ], [ %.0185, %sm_line240 ], [ %.0185, %if.then34 ], [ %.0185, %sm_line200 ], [ %.0185, %if.then30 ], [ %.0185, %sm_line190 ], [ %.0185, %if.then26 ], [ %.0185, %sm_line150 ], [ %.0185, %if.then22 ], [ %.0185, %sm_line140 ], [ %.0185, %if.then18 ], [ %.0185, %sm_line100 ], [ %.0185, %if.then14 ], [ %.0185, %sm_line90 ], [ %.0185, %if.then10 ], [ %.0185, %sm_line50 ], [ %.0185, %if.then6 ], [ %.0185, %sm_line40 ], [ %.0185, %if.then2 ], [ %.0185, %sm_check430 ], [ %.0185, %sm_check370 ], [ %.0185, %sm_check320 ], [ %.0185, %sm_check270 ], [ %.0185, %sm_check220 ], [ %.0185, %sm_check170 ], [ %.0185, %sm_check120 ], [ %.0185, %sm_check70 ], [ %.0185, %sm_check20 ], [ %57, %sm_line10 ], [ %.0185, %sm_line30 ], [ %62, %sm_line60 ], [ %.0185, %sm_line80 ], [ %67, %sm_line110 ], [ %.0185, %sm_line130 ], [ %72, %sm_line160 ], [ %.0185, %sm_line180 ], [ %77, %sm_line210 ], [ %.0185, %sm_line230 ], [ %82, %sm_line260 ], [ %.0185, %sm_line280 ], [ %87, %sm_line310 ], [ %.0185, %sm_line330 ], [ %92, %sm_line360 ], [ %.0185, %sm_line380 ], [ %97, %sm_line410 ], [ %.0185, %sm_line420 ], [ %.0185, %sm_line440 ]
  %.0184.be = phi double [ %.0184, %sm_line460 ], [ %.0184, %if.then70 ], [ %.0184, %sm_line450 ], [ %.0184, %if.then66 ], [ %.0184, %sm_line400 ], [ %.0184, %if.then62 ], [ %.0184, %sm_line390 ], [ %.0184, %if.then58 ], [ %.0184, %sm_line350 ], [ %.0184, %if.then54 ], [ %.0184, %sm_line340 ], [ %.0184, %if.then50 ], [ %.0184, %sm_line300 ], [ %.0184, %if.then46 ], [ %.0184, %sm_line290 ], [ %.0184, %if.then42 ], [ %.0184, %sm_line250 ], [ %.0184, %if.then38 ], [ %.0184, %sm_line240 ], [ %.0184, %if.then34 ], [ %.0184, %sm_line200 ], [ %.0184, %if.then30 ], [ %.0184, %sm_line190 ], [ %.0184, %if.then26 ], [ %.0184, %sm_line150 ], [ %.0184, %if.then22 ], [ %.0184, %sm_line140 ], [ %.0184, %if.then18 ], [ %.0184, %sm_line100 ], [ %.0184, %if.then14 ], [ %.0184, %sm_line90 ], [ %.0184, %if.then10 ], [ %.0184, %sm_line50 ], [ %.0184, %if.then6 ], [ %.0184, %sm_line40 ], [ %.0184, %if.then2 ], [ 0x40A3996FE4379850, %sm_check430 ], [ 0xBFD05CA820032467, %sm_check370 ], [ 0x41B5A36B8FFB76D1, %sm_check320 ], [ 0x3FF57A0F3CB41AD6, %sm_check270 ], [ 0x4002C501446CD5F1, %sm_check220 ], [ 0x3FF058E91B3302D9, %sm_check170 ], [ 0x3FE65D8B17013EDB, %sm_check120 ], [ 0x3FE6986853BC9E0D, %sm_check70 ], [ 0x3FE326AF0DCFCAB1, %sm_check20 ], [ %.0184, %sm_line10 ], [ %.0184, %sm_line30 ], [ %.0184, %sm_line60 ], [ %.0184, %sm_line80 ], [ %.0184, %sm_line110 ], [ %.0184, %sm_line130 ], [ %.0184, %sm_line160 ], [ %.0184, %sm_line180 ], [ %.0184, %sm_line210 ], [ %.0184, %sm_line230 ], [ %.0184, %sm_line260 ], [ %.0184, %sm_line280 ], [ %.0184, %sm_line310 ], [ %.0184, %sm_line330 ], [ %.0184, %sm_line360 ], [ %.0184, %sm_line380 ], [ %.0184, %sm_line410 ], [ %.0184, %sm_line420 ], [ %.0184, %sm_line440 ]
  %.0183.be = phi double [ %.0183, %sm_line460 ], [ %.0183, %if.then70 ], [ %.0183, %sm_line450 ], [ %.0183, %if.then66 ], [ %.0183, %sm_line400 ], [ %.0183, %if.then62 ], [ %.0183, %sm_line390 ], [ %.0183, %if.then58 ], [ %.0183, %sm_line350 ], [ %.0183, %if.then54 ], [ %.0183, %sm_line340 ], [ %.0183, %if.then50 ], [ %.0183, %sm_line300 ], [ %.0183, %if.then46 ], [ %.0183, %sm_line290 ], [ %.0183, %if.then42 ], [ %.0183, %sm_line250 ], [ %.0183, %if.then38 ], [ %.0183, %sm_line240 ], [ %.0183, %if.then34 ], [ %.0183, %sm_line200 ], [ %.0183, %if.then30 ], [ %.0183, %sm_line190 ], [ %.0183, %if.then26 ], [ %.0183, %sm_line150 ], [ %.0183, %if.then22 ], [ %.0183, %sm_line140 ], [ %.0183, %if.then18 ], [ %.0183, %sm_line100 ], [ %.0183, %if.then14 ], [ %.0183, %sm_line90 ], [ %.0183, %if.then10 ], [ %.0183, %sm_line50 ], [ %.0183, %if.then6 ], [ %.0183, %sm_line40 ], [ %.0183, %if.then2 ], [ %.0183, %sm_check430 ], [ %.0183, %sm_check370 ], [ %.0183, %sm_check320 ], [ %.0183, %sm_check270 ], [ %.0183, %sm_check220 ], [ %.0183, %sm_check170 ], [ %.0183, %sm_check120 ], [ %.0183, %sm_check70 ], [ %.0183, %sm_check20 ], [ %.0183, %sm_line10 ], [ %58, %sm_line30 ], [ %.0183, %sm_line60 ], [ %63, %sm_line80 ], [ %.0183, %sm_line110 ], [ %68, %sm_line130 ], [ %.0183, %sm_line160 ], [ %73, %sm_line180 ], [ %.0183, %sm_line210 ], [ %78, %sm_line230 ], [ %.0183, %sm_line260 ], [ %83, %sm_line280 ], [ %.0183, %sm_line310 ], [ %88, %sm_line330 ], [ %.0183, %sm_line360 ], [ %93, %sm_line380 ], [ %.0183, %sm_line410 ], [ %.0183, %sm_line420 ], [ %100, %sm_line440 ]
  %.0166.be = phi double [ %.0166, %sm_line460 ], [ %.0166, %if.then70 ], [ %.0166, %sm_line450 ], [ %.0166, %if.then66 ], [ %.0166, %sm_line400 ], [ %.0166, %if.then62 ], [ %.0166, %sm_line390 ], [ %.0166, %if.then58 ], [ %.0166, %sm_line350 ], [ %.0166, %if.then54 ], [ %.0166, %sm_line340 ], [ %.0166, %if.then50 ], [ %.0166, %sm_line300 ], [ %.0166, %if.then46 ], [ %.0166, %sm_line290 ], [ %.0166, %if.then42 ], [ %.0166, %sm_line250 ], [ %.0166, %if.then38 ], [ %.0166, %sm_line240 ], [ %.0166, %if.then34 ], [ %.0166, %sm_line200 ], [ %.0166, %if.then30 ], [ %.0166, %sm_line190 ], [ %.0166, %if.then26 ], [ %.0166, %sm_line150 ], [ %.0166, %if.then22 ], [ %.0166, %sm_line140 ], [ %.0166, %if.then18 ], [ %.0166, %sm_line100 ], [ %.0166, %if.then14 ], [ %.0166, %sm_line90 ], [ %.0166, %if.then10 ], [ %.0166, %sm_line50 ], [ %.0166, %if.then6 ], [ %.0166, %sm_line40 ], [ %.0166, %if.then2 ], [ %.0166, %sm_check430 ], [ %.0166, %sm_check370 ], [ %.0166, %sm_check320 ], [ %.0166, %sm_check270 ], [ %.0166, %sm_check220 ], [ %.0166, %sm_check170 ], [ %.0166, %sm_check120 ], [ %.0166, %sm_check70 ], [ %.0166, %sm_check20 ], [ %.0166, %sm_line10 ], [ %.0166, %sm_line30 ], [ %.0166, %sm_line60 ], [ %.0166, %sm_line80 ], [ %.0166, %sm_line110 ], [ %.0166, %sm_line130 ], [ %.0166, %sm_line160 ], [ %.0166, %sm_line180 ], [ %.0166, %sm_line210 ], [ %.0166, %sm_line230 ], [ %.0166, %sm_line260 ], [ %.0166, %sm_line280 ], [ %.0166, %sm_line310 ], [ %.0166, %sm_line330 ], [ %.0166, %sm_line360 ], [ %.0166, %sm_line380 ], [ %.0166, %sm_line410 ], [ %99, %sm_line420 ], [ %.0166, %sm_line440 ]
  br label %sm_dispatch

if.then2:                                         ; preds = %sm_line40
  %103 = call ptr @bubas_string_from_cstr(ptr nonnull @.str.lit.174, i64 8)
  %104 = getelementptr inbounds nuw i8, ptr %103, i64 8
  %105 = load ptr, ptr %104, align 8, !tbaa !40
  %106 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.82, ptr noundef %105) #36
  %putchar.i = call i32 @putchar(i32 10)
  br label %sm_dispatch.backedge

if.then6:                                         ; preds = %sm_line50
  %107 = call ptr @bubas_string_from_cstr(ptr nonnull @.str.lit.189, i64 11)
  %108 = getelementptr inbounds nuw i8, ptr %107, i64 8
  %109 = load ptr, ptr %108, align 8, !tbaa !40
  %110 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.82, ptr noundef %109) #36
  %putchar.i187 = call i32 @putchar(i32 10)
  br label %sm_dispatch.backedge

if.then10:                                        ; preds = %sm_line90
  %111 = call ptr @bubas_string_from_cstr(ptr nonnull @.str.lit.215, i64 8)
  %112 = getelementptr inbounds nuw i8, ptr %111, i64 8
  %113 = load ptr, ptr %112, align 8, !tbaa !40
  %114 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.82, ptr noundef %113) #36
  %putchar.i188 = call i32 @putchar(i32 10)
  br label %sm_dispatch.backedge

if.then14:                                        ; preds = %sm_line100
  %115 = call ptr @bubas_string_from_cstr(ptr nonnull @.str.lit.230, i64 11)
  %116 = getelementptr inbounds nuw i8, ptr %115, i64 8
  %117 = load ptr, ptr %116, align 8, !tbaa !40
  %118 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.82, ptr noundef %117) #36
  %putchar.i189 = call i32 @putchar(i32 10)
  br label %sm_dispatch.backedge

if.then18:                                        ; preds = %sm_line140
  %119 = call ptr @bubas_string_from_cstr(ptr nonnull @.str.lit.256, i64 8)
  %120 = getelementptr inbounds nuw i8, ptr %119, i64 8
  %121 = load ptr, ptr %120, align 8, !tbaa !40
  %122 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.82, ptr noundef %121) #36
  %putchar.i190 = call i32 @putchar(i32 10)
  br label %sm_dispatch.backedge

if.then22:                                        ; preds = %sm_line150
  %123 = call ptr @bubas_string_from_cstr(ptr nonnull @.str.lit.271, i64 11)
  %124 = getelementptr inbounds nuw i8, ptr %123, i64 8
  %125 = load ptr, ptr %124, align 8, !tbaa !40
  %126 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.82, ptr noundef %125) #36
  %putchar.i191 = call i32 @putchar(i32 10)
  br label %sm_dispatch.backedge

if.then26:                                        ; preds = %sm_line190
  %127 = call ptr @bubas_string_from_cstr(ptr nonnull @.str.lit.297, i64 8)
  %128 = getelementptr inbounds nuw i8, ptr %127, i64 8
  %129 = load ptr, ptr %128, align 8, !tbaa !40
  %130 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.82, ptr noundef %129) #36
  %putchar.i192 = call i32 @putchar(i32 10)
  br label %sm_dispatch.backedge

if.then30:                                        ; preds = %sm_line200
  %131 = call ptr @bubas_string_from_cstr(ptr nonnull @.str.lit.312, i64 11)
  %132 = getelementptr inbounds nuw i8, ptr %131, i64 8
  %133 = load ptr, ptr %132, align 8, !tbaa !40
  %134 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.82, ptr noundef %133) #36
  %putchar.i193 = call i32 @putchar(i32 10)
  br label %sm_dispatch.backedge

if.then34:                                        ; preds = %sm_line240
  %135 = call ptr @bubas_string_from_cstr(ptr nonnull @.str.lit.342, i64 8)
  %136 = getelementptr inbounds nuw i8, ptr %135, i64 8
  %137 = load ptr, ptr %136, align 8, !tbaa !40
  %138 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.82, ptr noundef %137) #36
  %putchar.i194 = call i32 @putchar(i32 10)
  br label %sm_dispatch.backedge

if.then38:                                        ; preds = %sm_line250
  %139 = call ptr @bubas_string_from_cstr(ptr nonnull @.str.lit.357, i64 11)
  %140 = getelementptr inbounds nuw i8, ptr %139, i64 8
  %141 = load ptr, ptr %140, align 8, !tbaa !40
  %142 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.82, ptr noundef %141) #36
  %putchar.i195 = call i32 @putchar(i32 10)
  br label %sm_dispatch.backedge

if.then42:                                        ; preds = %sm_line290
  %143 = call ptr @bubas_string_from_cstr(ptr nonnull @.str.lit.383, i64 8)
  %144 = getelementptr inbounds nuw i8, ptr %143, i64 8
  %145 = load ptr, ptr %144, align 8, !tbaa !40
  %146 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.82, ptr noundef %145) #36
  %putchar.i196 = call i32 @putchar(i32 10)
  br label %sm_dispatch.backedge

if.then46:                                        ; preds = %sm_line300
  %147 = call ptr @bubas_string_from_cstr(ptr nonnull @.str.lit.398, i64 11)
  %148 = getelementptr inbounds nuw i8, ptr %147, i64 8
  %149 = load ptr, ptr %148, align 8, !tbaa !40
  %150 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.82, ptr noundef %149) #36
  %putchar.i197 = call i32 @putchar(i32 10)
  br label %sm_dispatch.backedge

if.then50:                                        ; preds = %sm_line340
  %151 = call ptr @bubas_string_from_cstr(ptr nonnull @.str.lit.424, i64 8)
  %152 = getelementptr inbounds nuw i8, ptr %151, i64 8
  %153 = load ptr, ptr %152, align 8, !tbaa !40
  %154 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.82, ptr noundef %153) #36
  %putchar.i198 = call i32 @putchar(i32 10)
  br label %sm_dispatch.backedge

if.then54:                                        ; preds = %sm_line350
  %155 = call ptr @bubas_string_from_cstr(ptr nonnull @.str.lit.439, i64 11)
  %156 = getelementptr inbounds nuw i8, ptr %155, i64 8
  %157 = load ptr, ptr %156, align 8, !tbaa !40
  %158 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.82, ptr noundef %157) #36
  %putchar.i199 = call i32 @putchar(i32 10)
  br label %sm_dispatch.backedge

if.then58:                                        ; preds = %sm_line390
  %159 = call ptr @bubas_string_from_cstr(ptr nonnull @.str.lit.465, i64 7)
  %160 = getelementptr inbounds nuw i8, ptr %159, i64 8
  %161 = load ptr, ptr %160, align 8, !tbaa !40
  %162 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.82, ptr noundef %161) #36
  %putchar.i200 = call i32 @putchar(i32 10)
  br label %sm_dispatch.backedge

if.then62:                                        ; preds = %sm_line400
  %163 = call ptr @bubas_string_from_cstr(ptr nonnull @.str.lit.480, i64 10)
  %164 = getelementptr inbounds nuw i8, ptr %163, i64 8
  %165 = load ptr, ptr %164, align 8, !tbaa !40
  %166 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.82, ptr noundef %165) #36
  %putchar.i201 = call i32 @putchar(i32 10)
  br label %sm_dispatch.backedge

if.then66:                                        ; preds = %sm_line450
  %167 = call ptr @bubas_string_from_cstr(ptr nonnull @.str.lit.514, i64 8)
  %168 = getelementptr inbounds nuw i8, ptr %167, i64 8
  %169 = load ptr, ptr %168, align 8, !tbaa !40
  %170 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.82, ptr noundef %169) #36
  %putchar.i202 = call i32 @putchar(i32 10)
  br label %sm_dispatch.backedge

if.then70:                                        ; preds = %sm_line460
  %171 = call ptr @bubas_string_from_cstr(ptr nonnull @.str.lit.529, i64 11)
  %172 = getelementptr inbounds nuw i8, ptr %171, i64 8
  %173 = load ptr, ptr %172, align 8, !tbaa !40
  %174 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.82, ptr noundef %173) #36
  %putchar.i203 = call i32 @putchar(i32 10)
  br label %sm_dispatch.backedge
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @bubas_print_number(double noundef %0) local_unnamed_addr #1 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.3, double noundef %0) #36
  ret void
}

; Function Attrs: nofree nounwind
declare dso_local noundef i32 @printf(ptr noundef readonly captures(none), ...) local_unnamed_addr #2

; Function Attrs: nofree nounwind uwtable
define dso_local void @bubas_print_newline() local_unnamed_addr #1 {
  %putchar = tail call i32 @putchar(i32 10)
  ret void
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @bubas_print_tab() local_unnamed_addr #1 {
  %putchar = tail call i32 @putchar(i32 9)
  ret void
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef double @bubas_pow(double noundef %0, double noundef %1) local_unnamed_addr #3 {
  %3 = tail call double @bucle_libm_pow(double noundef %0, double noundef %1) #37
  ret double %3
}

; Function Attrs: nounwind uwtable
define dso_local void @bubas_rng_init() local_unnamed_addr #4 {
  tail call void @srand(i32 noundef 42) #36
  ret void
}

declare dso_local void @srand(i32 noundef) local_unnamed_addr #5

; Function Attrs: nofree nounwind uwtable
define dso_local double @bubas_input_number() local_unnamed_addr #1 {
  %1 = alloca double, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #36
  %2 = call i32 (ptr, ...) @scanf(ptr noundef nonnull @.str.5, ptr noundef nonnull %1)
  %3 = load double, ptr %1, align 8, !tbaa !38
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #36
  ret double %3
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #6

; Function Attrs: nofree nounwind
declare dso_local noundef i32 @scanf(ptr noundef readonly captures(none), ...) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #6

; Function Attrs: nofree noreturn
declare dso_local void @exit(i32 noundef) local_unnamed_addr #7

; Function Attrs: mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define internal void @bubas_string_arc_destructor(ptr noundef readonly captures(none) %0) #8 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %3 = load ptr, ptr %2, align 8, !tbaa !40
  tail call void @bucle_pool_free(ptr noundef %3)
  ret void
}

; Function Attrs: mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite)
declare dso_local void @free(ptr allocptr noundef captures(none)) local_unnamed_addr #9

; Function Attrs: nofree nounwind uwtable
define dso_local range(i32 0, 64) i32 @bucle_arc_register_type(ptr noundef %0) local_unnamed_addr #10 {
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
define dso_local noalias ptr @bucle_arc_alloc(i32 noundef %0) local_unnamed_addr #11 {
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

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umax.i64(i64, i64) #12

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @malloc(i64 noundef) local_unnamed_addr #13

; Function Attrs: nofree nounwind uwtable
define dso_local noundef nonnull ptr @bubas_string_from_cstr(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #10 {
  %3 = load i32, ptr @kBubasStringTypeId, align 4, !tbaa !25
  %4 = icmp eq i32 %3, 0
  %count.i4.pre.i = load i32, ptr @bucle_arc_count, align 4
  br i1 %4, label %5, label %9

5:                                                ; preds = %2
  %6 = icmp ugt i32 %count.i4.pre.i, 63
  br i1 %6, label %registry_full.i.i, label %bucle_arc_register_type.exit.i

registry_full.i.i:                                ; preds = %5
  %7 = sext i32 %count.i4.pre.i to i64
  tail call void @bucle_rt_extent_error(ptr nonnull @.bucle_arc_site, i64 %7)
  unreachable

bucle_arc_register_type.exit.i:                   ; preds = %5
  %idx.i.i = zext nneg i32 %count.i4.pre.i to i64
  %slot.i.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i
  store ptr @kBubasStringDesc, ptr %slot.i.i, align 8
  %8 = add nuw nsw i32 %count.i4.pre.i, 1
  store i32 %8, ptr @bucle_arc_count, align 4
  store i32 %count.i4.pre.i, ptr @kBubasStringTypeId, align 4, !tbaa !25
  br label %9

9:                                                ; preds = %bucle_arc_register_type.exit.i, %2
  %count.i4.i = phi i32 [ %count.i4.pre.i, %2 ], [ %8, %bucle_arc_register_type.exit.i ]
  %10 = phi i32 [ %3, %2 ], [ %count.i4.pre.i, %bucle_arc_register_type.exit.i ]
  %11 = icmp eq i32 %10, 0
  %12 = icmp uge i32 %10, %count.i4.i
  %13 = or i1 %11, %12
  br i1 %13, label %bucle_arc_alloc.exit.thread.i, label %lookup.i.i

lookup.i.i:                                       ; preds = %9
  %idx.i5.i = sext i32 %10 to i64
  %slot.i6.i = getelementptr inbounds ptr, ptr @bucle_arc_registry, i64 %idx.i5.i
  %desc.i.i = load ptr, ptr %slot.i6.i, align 8
  %14 = icmp eq ptr %desc.i.i, null
  br i1 %14, label %bucle_arc_alloc.exit.thread.i, label %alloc.i.i

alloc.i.i:                                        ; preds = %lookup.i.i
  %szp.i.i = getelementptr inbounds nuw i8, ptr %desc.i.i, i64 8
  %psize.i.i = load i64, ptr %szp.i.i, align 4
  %total.i.i = add i64 %psize.i.i, 16
  %hdr.i.i = tail call ptr @bucle_pool_malloc(i64 %total.i.i)
  %15 = icmp eq ptr %hdr.i.i, null
  br i1 %15, label %bucle_arc_alloc.exit.thread.i, label %bucle_arc_alloc.exit.i

bucle_arc_alloc.exit.i:                           ; preds = %alloc.i.i
  store i64 1, ptr %hdr.i.i, align 4
  %16 = getelementptr inbounds nuw i8, ptr %hdr.i.i, i64 8
  store i32 %10, ptr %16, align 4
  %17 = getelementptr inbounds nuw i8, ptr %hdr.i.i, i64 12
  store i32 0, ptr %17, align 4
  %payload.i.i = getelementptr i8, ptr %hdr.i.i, i64 16
  %18 = icmp eq ptr %payload.i.i, null
  br i1 %18, label %bucle_arc_alloc.exit.thread.i, label %19

bucle_arc_alloc.exit.thread.i:                    ; preds = %bucle_arc_alloc.exit.i, %alloc.i.i, %lookup.i.i, %9
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.14) #36
  unreachable

19:                                               ; preds = %bucle_arc_alloc.exit.i
  %20 = add i64 %1, 1
  %21 = icmp slt i64 %20, 0
  br i1 %21, label %22, label %23

22:                                               ; preds = %19
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.14, i64 noundef %20) #36
  unreachable

23:                                               ; preds = %19
  %24 = tail call i64 @llvm.umax.i64(i64 %20, i64 1)
  %25 = tail call ptr @bucle_pool_malloc(i64 noundef %24) #38
  %26 = icmp eq ptr %25, null
  br i1 %26, label %27, label %bubas_string_alloc.exit

27:                                               ; preds = %23
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.14) #36
  unreachable

bubas_string_alloc.exit:                          ; preds = %23
  %28 = getelementptr i8, ptr %hdr.i.i, i64 24
  store ptr %25, ptr %28, align 8, !tbaa !40
  store i8 0, ptr %25, align 1, !tbaa !45
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %25, ptr align 1 %0, i64 %1, i1 false)
  %29 = getelementptr inbounds i8, ptr %25, i64 %1
  store i8 0, ptr %29, align 1, !tbaa !45
  store i64 %1, ptr %payload.i.i, align 8, !tbaa !46
  ret ptr %payload.i.i
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #14

; Function Attrs: nofree nounwind uwtable
define dso_local void @bubas_print_string(ptr noundef readonly captures(none) %0) local_unnamed_addr #1 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %3 = load ptr, ptr %2, align 8, !tbaa !40
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.82, ptr noundef %3) #36
  ret void
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.sqrt.f64(double) #12

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.fabs.f64(double) #12

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local double @bucle_math_sin(double noundef %0) local_unnamed_addr #3 {
  %2 = tail call double @bucle_libm_sin(double noundef %0) #37
  ret double %2
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local double @bucle_math_cos(double noundef %0) local_unnamed_addr #3 {
  %2 = tail call double @bucle_libm_cos(double noundef %0) #37
  ret double %2
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef double @bucle_math_tan(double noundef %0) local_unnamed_addr #3 {
  %2 = tail call double @bucle_libm_tan(double noundef %0) #37
  ret double %2
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local double @bucle_math_asin(double noundef %0) local_unnamed_addr #3 {
  %2 = tail call double @bucle_libm_asin(double noundef %0) #37
  ret double %2
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local double @bucle_math_acos(double noundef %0) local_unnamed_addr #3 {
  %2 = tail call double @bucle_libm_acos(double noundef %0) #37
  ret double %2
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local double @bucle_math_atan(double noundef %0) local_unnamed_addr #3 {
  %2 = tail call double @bucle_libm_atan(double noundef %0) #37
  ret double %2
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef double @bucle_math_exp(double noundef %0) local_unnamed_addr #3 {
  %2 = tail call double @bucle_libm_exp(double noundef %0) #37
  ret double %2
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef double @bucle_math_log(double noundef %0) local_unnamed_addr #3 {
  %2 = tail call double @bucle_libm_log(double noundef %0) #37
  ret double %2
}

; Function Attrs: mustprogress nofree noinline norecurse nounwind memory(read, inaccessiblemem: readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local double @bucle_libm_sin(double noundef %0) local_unnamed_addr #15 {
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
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #36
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
  store i32 %46, ptr %4, align 8, !tbaa !47
  %47 = and i32 %44, 15
  %48 = add nuw nsw i32 %47, 1085
  %49 = zext nneg i32 %48 to i64
  %50 = shl nuw nsw i64 %49, 52
  %51 = and i64 %13, -9218868437227405313
  %52 = or disjoint i64 %50, %51
  %53 = bitcast i64 %52 to double
  store i64 %52, ptr %17, align 8, !tbaa !51
  %54 = zext i32 %46 to i64
  %55 = getelementptr inbounds nuw [4 x double], ptr @_ZN17bucle_libm_rt_tan4math31range_reduction_double_internalL24ONE_TWENTY_EIGHT_OVER_PIE, i64 %54
  %56 = load double, ptr %55, align 16, !tbaa !52
  %57 = fneg double %53
  %58 = fmul double %56, %57
  %59 = tail call noundef double @llvm.fma.f64(double %53, double %56, double %58)
  %60 = getelementptr inbounds nuw i8, ptr %55, i64 8
  %61 = load double, ptr %60, align 8, !tbaa !52
  %62 = fmul double %61, %53
  %63 = fneg double %62
  %64 = tail call noundef double @llvm.fma.f64(double %53, double %61, double %63)
  %65 = getelementptr inbounds nuw i8, ptr %55, i64 16
  %66 = load double, ptr %65, align 16, !tbaa !52
  %67 = fmul double %66, %53
  %68 = fneg double %67
  %69 = tail call noundef double @llvm.fma.f64(double %53, double %66, double %68)
  %70 = fadd double %59, %62
  %71 = tail call noundef double @llvm.roundeven.f64(double %70)
  %72 = fsub double %59, %71
  %73 = fadd double %62, %72
  %74 = getelementptr inbounds nuw i8, ptr %4, i64 16
  store double %73, ptr %74, align 8, !tbaa !53
  %75 = fadd double %64, %67
  %76 = fsub double %75, %64
  %77 = fsub double %67, %76
  %78 = getelementptr inbounds nuw i8, ptr %4, i64 32
  store double %77, ptr %78, align 8, !tbaa !52
  %79 = getelementptr inbounds nuw i8, ptr %4, i64 40
  store double %75, ptr %79, align 8, !tbaa !52
  %80 = getelementptr inbounds nuw i8, ptr %4, i64 24
  store double %69, ptr %80, align 8, !tbaa !54
  %81 = getelementptr inbounds nuw i8, ptr %55, i64 24
  %82 = load double, ptr %81, align 8, !tbaa !52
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
  %113 = getelementptr inbounds nuw %"struct.bucle_libm_rt::NumberPair", ptr @_ZN17bucle_libm_rt_tan4math31range_reduction_double_internal17SIN_K_PI_OVER_128E, i64 %112
  %114 = add i32 %99, 64
  %115 = and i32 %114, 255
  %116 = zext nneg i32 %115 to i64
  %117 = getelementptr inbounds nuw %"struct.bucle_libm_rt::NumberPair", ptr @_ZN17bucle_libm_rt_tan4math31range_reduction_double_internal17SIN_K_PI_OVER_128E, i64 %116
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
  %134 = load <2 x double>, ptr %113, align 16, !tbaa !52
  %135 = load <2 x double>, ptr %117, align 16, !tbaa !52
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
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #36
  store i8 0, ptr %5, align 8, !tbaa !55
  %161 = getelementptr inbounds nuw i8, ptr %5, i64 4
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 4 dereferenceable(20) %161, i8 0, i64 20, i1 false)
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #36
  %162 = getelementptr inbounds nuw i8, ptr %6, i64 4
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 4 dereferenceable(20) %162, i8 0, i64 20, i1 false)
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #36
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
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #36
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %2, ptr noundef nonnull align 8 dereferenceable(24) %5, ptr noundef nonnull align 8 dereferenceable(24) %5)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #36
  call fastcc void @_ZN13bucle_libm_rt6fputilL8polyevalINS0_11DyadicFloatILy128EEEJS3_S3_S3_S3_S3_S3_EEENS_3cpp9enable_ifIXgtstT_Ly8EES6_E4typeERKS6_SA_DpRKT0_(ptr dead_on_unwind writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %3, ptr noundef nonnull align 8 dereferenceable(24) %2, ptr noundef nonnull align 8 dereferenceable(24) @__const._ZN13bucle_libm_rt4math20sincos_eval_internal11sincos_evalERKNS_6fputil11DyadicFloatILy128EEERS4_S7_.SIN_COEFFS, ptr noundef nonnull align 8 dereferenceable(24) getelementptr inbounds nuw (i8, ptr @__const._ZN13bucle_libm_rt4math20sincos_eval_internal11sincos_evalERKNS_6fputil11DyadicFloatILy128EEERS4_S7_.SIN_COEFFS, i64 24), ptr noundef nonnull align 8 dereferenceable(24) getelementptr inbounds nuw (i8, ptr @__const._ZN13bucle_libm_rt4math20sincos_eval_internal11sincos_evalERKNS_6fputil11DyadicFloatILy128EEERS4_S7_.SIN_COEFFS, i64 48), ptr noundef nonnull align 8 dereferenceable(24) getelementptr inbounds nuw (i8, ptr @__const._ZN13bucle_libm_rt4math20sincos_eval_internal11sincos_evalERKNS_6fputil11DyadicFloatILy128EEERS4_S7_.SIN_COEFFS, i64 72), ptr noundef nonnull align 8 dereferenceable(24) getelementptr inbounds nuw (i8, ptr @__const._ZN13bucle_libm_rt4math20sincos_eval_internal11sincos_evalERKNS_6fputil11DyadicFloatILy128EEERS4_S7_.SIN_COEFFS, i64 96), ptr noundef nonnull align 8 dereferenceable(24) getelementptr inbounds nuw (i8, ptr @__const._ZN13bucle_libm_rt4math20sincos_eval_internal11sincos_evalERKNS_6fputil11DyadicFloatILy128EEERS4_S7_.SIN_COEFFS, i64 120), ptr noundef nonnull align 8 dereferenceable(24) getelementptr inbounds nuw (i8, ptr @__const._ZN13bucle_libm_rt4math20sincos_eval_internal11sincos_evalERKNS_6fputil11DyadicFloatILy128EEERS4_S7_.SIN_COEFFS, i64 144))
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %6, ptr noundef nonnull align 8 dereferenceable(24) %5, ptr noundef nonnull align 8 dereferenceable(24) %3)
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #36
  call fastcc void @_ZN13bucle_libm_rt6fputilL8polyevalINS0_11DyadicFloatILy128EEEJS3_S3_S3_S3_S3_S3_EEENS_3cpp9enable_ifIXgtstT_Ly8EES6_E4typeERKS6_SA_DpRKT0_(ptr dead_on_unwind writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %7, ptr noundef nonnull align 8 dereferenceable(24) %2, ptr noundef nonnull align 8 dereferenceable(24) @__const._ZN13bucle_libm_rt4math20sincos_eval_internal11sincos_evalERKNS_6fputil11DyadicFloatILy128EEERS4_S7_.COS_COEFFS, ptr noundef nonnull align 8 dereferenceable(24) getelementptr inbounds nuw (i8, ptr @__const._ZN13bucle_libm_rt4math20sincos_eval_internal11sincos_evalERKNS_6fputil11DyadicFloatILy128EEERS4_S7_.COS_COEFFS, i64 24), ptr noundef nonnull align 8 dereferenceable(24) getelementptr inbounds nuw (i8, ptr @__const._ZN13bucle_libm_rt4math20sincos_eval_internal11sincos_evalERKNS_6fputil11DyadicFloatILy128EEERS4_S7_.COS_COEFFS, i64 48), ptr noundef nonnull align 8 dereferenceable(24) getelementptr inbounds nuw (i8, ptr @__const._ZN13bucle_libm_rt4math20sincos_eval_internal11sincos_evalERKNS_6fputil11DyadicFloatILy128EEERS4_S7_.COS_COEFFS, i64 72), ptr noundef nonnull align 8 dereferenceable(24) getelementptr inbounds nuw (i8, ptr @__const._ZN13bucle_libm_rt4math20sincos_eval_internal11sincos_evalERKNS_6fputil11DyadicFloatILy128EEERS4_S7_.COS_COEFFS, i64 96), ptr noundef nonnull align 8 dereferenceable(24) getelementptr inbounds nuw (i8, ptr @__const._ZN13bucle_libm_rt4math20sincos_eval_internal11sincos_evalERKNS_6fputil11DyadicFloatILy128EEERS4_S7_.COS_COEFFS, i64 120), ptr noundef nonnull align 8 dereferenceable(24) getelementptr inbounds nuw (i8, ptr @__const._ZN13bucle_libm_rt4math20sincos_eval_internal11sincos_evalERKNS_6fputil11DyadicFloatILy128EEERS4_S7_.COS_COEFFS, i64 144))
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #36
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #36
  %167 = and i32 %99, 64
  %168 = icmp eq i32 %167, 0
  %169 = and i32 %99, 63
  %170 = sub nuw nsw i32 64, %169
  %171 = select i1 %168, i32 %169, i32 %170
  %172 = zext nneg i32 %171 to i64
  %173 = getelementptr inbounds nuw %"struct.bucle_libm_rt::fputil::DyadicFloat", ptr @_ZN17bucle_libm_rt_tan4math31range_reduction_double_internalL22SIN_K_PI_OVER_128_F128E, i64 %172
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %8, ptr noundef nonnull align 8 dereferenceable(24) %173, i64 24, i1 false), !tbaa.struct !57
  %174 = and i32 %99, 128
  %175 = icmp eq i32 %174, 0
  br i1 %175, label %177, label %176

176:                                              ; preds = %166
  store i8 1, ptr %8, align 8, !tbaa !55, !alias.scope !59
  br label %177

177:                                              ; preds = %176, %166
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #36
  %178 = select i1 %168, i32 %170, i32 %169
  %179 = zext nneg i32 %178 to i64
  %180 = getelementptr inbounds nuw %"struct.bucle_libm_rt::fputil::DyadicFloat", ptr @_ZN17bucle_libm_rt_tan4math31range_reduction_double_internalL22SIN_K_PI_OVER_128_F128E, i64 %179
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %9, ptr noundef nonnull align 8 dereferenceable(24) %180, i64 24, i1 false), !tbaa.struct !57
  %181 = and i32 %114, 128
  %182 = icmp eq i32 %181, 0
  br i1 %182, label %184, label %183

183:                                              ; preds = %177
  store i8 1, ptr %9, align 8, !tbaa !55, !alias.scope !62
  br label %184

184:                                              ; preds = %183, %177
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #36
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %11, ptr noundef nonnull align 8 dereferenceable(24) %8, ptr noundef nonnull align 8 dereferenceable(24) %7)
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %12, ptr noundef nonnull align 8 dereferenceable(24) %9, ptr noundef nonnull align 8 dereferenceable(24) %6)
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %10, ptr dead_on_return noundef nonnull %11, ptr dead_on_return noundef nonnull %12)
  %185 = call fastcc noundef double @_ZNK13bucle_libm_rt6fputil11DyadicFloatILy128EE7fast_asIdLb0EvEET_v(ptr noundef nonnull align 8 dereferenceable(24) %10)
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #36
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #36
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #36
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #36
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #36
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #36
  br label %186

186:                                              ; preds = %25, %27, %39, %96, %184
  %187 = phi double [ %26, %25 ], [ %28, %27 ], [ %157, %96 ], [ %185, %184 ], [ 0x7FF8000000000000, %39 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #36
  call void @llvm.lifetime.end.p0(ptr nonnull %11)
  call void @llvm.lifetime.end.p0(ptr nonnull %12)
  ret double %187
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr writeonly captures(none), i8, i64, i1 immarg) #16

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.fma.f64(double, double, double) #12

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.roundeven.f64(double) #12

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare <2 x double> @llvm.fma.v2f64(<2 x double>, <2 x double>, <2 x double>) #12

; Function Attrs: inlinehint mustprogress nofree norecurse nosync nounwind willreturn memory(read, argmem: readwrite, inaccessiblemem: write, target_mem0: none, target_mem1: none) uwtable
define internal fastcc void @_ZN13bucle_libm_rt4math31range_reduction_double_internalL26range_reduction_small_f128Ed(ptr dead_on_unwind noalias nonnull writable writeonly sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 captures(none) initializes((0, 1), (4, 24)) %0, double noundef %1) unnamed_addr #17 {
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
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #36
  %14 = getelementptr inbounds nuw i8, ptr %3, i64 4
  %15 = bitcast double %1 to i64
  %16 = lshr i64 %15, 63
  %17 = trunc nuw nsw i64 %16 to i8
  store i8 %17, ptr %3, align 8, !tbaa !55
  %18 = lshr i64 %15, 52
  %19 = trunc nuw nsw i64 %18 to i32
  %20 = and i32 %19, 2047
  %21 = fcmp oeq double %1, 0.000000e+00
  %22 = icmp eq i32 %20, 0
  %23 = add nsw i32 %20, -1075
  %24 = select i1 %22, i32 -1074, i32 %23
  %25 = select i1 %21, i32 -52, i32 %24
  store i32 %25, ptr %14, align 4, !tbaa !65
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
  store i32 %35, ptr %14, align 4, !tbaa !65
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
  store i64 %38, ptr %66, align 8, !tbaa !58
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #36
  %68 = getelementptr inbounds nuw i8, ptr %4, i64 4
  store i8 0, ptr %4, align 8, !tbaa !55
  store i32 -122, ptr %68, align 4, !tbaa !65
  %69 = getelementptr inbounds nuw i8, ptr %4, i64 16
  %70 = getelementptr inbounds nuw i8, ptr %4, i64 8
  store i64 0, ptr %70, align 8
  store i64 -6703182060581543936, ptr %69, align 8, !tbaa !58
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %7, ptr noundef nonnull align 8 dereferenceable(24) %3, ptr noundef nonnull align 8 dereferenceable(24) %4)
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #36
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #36
  %71 = getelementptr inbounds nuw i8, ptr %5, i64 4
  store i8 1, ptr %5, align 8, !tbaa !55
  store i32 -174, ptr %71, align 4, !tbaa !65
  %72 = getelementptr inbounds nuw i8, ptr %5, i64 16
  %73 = getelementptr inbounds nuw i8, ptr %5, i64 8
  store i64 0, ptr %73, align 8
  store i64 -5953691042273255424, ptr %72, align 8, !tbaa !58
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %9, ptr noundef nonnull align 8 dereferenceable(24) %3, ptr noundef nonnull align 8 dereferenceable(24) %5)
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #36
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #36
  %74 = getelementptr inbounds nuw i8, ptr %6, i64 4
  store i8 1, ptr %6, align 8, !tbaa !55
  store i32 -226, ptr %74, align 4, !tbaa !65
  %75 = getelementptr inbounds nuw i8, ptr %6, i64 16
  %76 = getelementptr inbounds nuw i8, ptr %6, i64 8
  store i64 0, ptr %76, align 8
  store i64 -3809412908309651456, ptr %75, align 8, !tbaa !58
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %10, ptr noundef nonnull align 8 dereferenceable(24) %3, ptr noundef nonnull align 8 dereferenceable(24) %6)
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #36
  store i8 %65, ptr %8, align 8, !tbaa !55
  %77 = getelementptr inbounds nuw i8, ptr %8, i64 4
  store i32 %63, ptr %77, align 4, !tbaa !29
  %78 = getelementptr inbounds nuw i8, ptr %8, i64 8
  store i64 0, ptr %78, align 8
  %79 = getelementptr inbounds nuw i8, ptr %8, i64 16
  store i64 %51, ptr %79, align 8, !tbaa !58
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %12, ptr dead_on_return noundef nonnull %7, ptr dead_on_return noundef nonnull %8)
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %13, ptr dead_on_return noundef nonnull %9, ptr dead_on_return noundef nonnull %10)
  call void @llvm.lifetime.start.p0(ptr nonnull %11) #36
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %11, ptr dead_on_return noundef nonnull %12, ptr dead_on_return noundef nonnull %13)
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %0, ptr noundef nonnull align 8 dereferenceable(24) %11, ptr noundef nonnull align 8 dereferenceable(24) @__const._ZNK17bucle_libm_rt_tan4math31range_reduction_double_internal19LargeRangeReduction8accurateEv.PI_OVER_128_F128)
  call void @llvm.lifetime.end.p0(ptr nonnull %11) #36
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #36
  ret void
}

; Function Attrs: inlinehint mustprogress nofree norecurse nosync nounwind willreturn memory(read, argmem: readwrite, inaccessiblemem: write, target_mem0: none, target_mem1: none) uwtable
define internal fastcc void @_ZNK13bucle_libm_rt4math31range_reduction_double_internal19LargeRangeReduction8accurateEv(ptr dead_on_unwind noalias nonnull writable writeonly sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 captures(none) initializes((0, 1), (4, 24)) %0, ptr noundef nonnull readonly align 8 captures(none) dereferenceable(48) %1) unnamed_addr #18 align 2 {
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
  %13 = load double, ptr %12, align 8, !tbaa !51
  %14 = load i32, ptr %1, align 8, !tbaa !47
  %15 = zext i32 %14 to i64
  %16 = getelementptr inbounds nuw [4 x double], ptr @_ZN17bucle_libm_rt_tan4math31range_reduction_double_internalL24ONE_TWENTY_EIGHT_OVER_PIE, i64 %15
  %17 = getelementptr inbounds nuw i8, ptr %16, i64 24
  %18 = load double, ptr %17, align 8, !tbaa !52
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
  %45 = load double, ptr %44, align 8, !tbaa !54
  %46 = getelementptr inbounds nuw i8, ptr %4, i64 4
  %47 = bitcast double %45 to i64
  %48 = lshr i64 %47, 63
  %49 = trunc nuw nsw i64 %48 to i8
  store i8 %49, ptr %4, align 8, !tbaa !55
  %50 = lshr i64 %47, 52
  %51 = trunc nuw nsw i64 %50 to i32
  %52 = and i32 %51, 2047
  %53 = fcmp oeq double %45, 0.000000e+00
  %54 = icmp eq i32 %52, 0
  %55 = add nsw i32 %52, -1075
  %56 = select i1 %54, i32 -1074, i32 %55
  %57 = select i1 %53, i32 -52, i32 %56
  store i32 %57, ptr %46, align 4, !tbaa !65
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
  store i32 %67, ptr %46, align 4, !tbaa !65
  %68 = shl i64 %62, %65
  br label %69

69:                                               ; preds = %2, %64
  %70 = phi i64 [ %68, %64 ], [ 0, %2 ]
  %71 = getelementptr inbounds nuw i8, ptr %4, i64 16
  %72 = getelementptr inbounds nuw i8, ptr %4, i64 8
  store i64 0, ptr %72, align 8
  store i64 %70, ptr %71, align 8, !tbaa !58
  store i8 %22, ptr %5, align 8, !tbaa !55
  %73 = getelementptr inbounds nuw i8, ptr %5, i64 4
  store i32 %42, ptr %73, align 4, !tbaa !29
  %74 = getelementptr inbounds nuw i8, ptr %5, i64 8
  store i64 0, ptr %74, align 8
  %75 = getelementptr inbounds nuw i8, ptr %5, i64 16
  store i64 %43, ptr %75, align 8, !tbaa !58
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %3, ptr dead_on_return noundef nonnull %4, ptr dead_on_return noundef nonnull %5)
  %76 = getelementptr inbounds nuw i8, ptr %1, i64 32
  %77 = load double, ptr %76, align 8, !tbaa !70
  %78 = getelementptr inbounds nuw i8, ptr %7, i64 4
  %79 = bitcast double %77 to i64
  %80 = lshr i64 %79, 63
  %81 = trunc nuw nsw i64 %80 to i8
  store i8 %81, ptr %7, align 8, !tbaa !55
  %82 = lshr i64 %79, 52
  %83 = trunc nuw nsw i64 %82 to i32
  %84 = and i32 %83, 2047
  %85 = fcmp oeq double %77, 0.000000e+00
  %86 = icmp eq i32 %84, 0
  %87 = add nsw i32 %84, -1075
  %88 = select i1 %86, i32 -1074, i32 %87
  %89 = select i1 %85, i32 -52, i32 %88
  store i32 %89, ptr %78, align 4, !tbaa !65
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
  store i32 %99, ptr %78, align 4, !tbaa !65
  %100 = shl i64 %94, %97
  br label %101

101:                                              ; preds = %69, %96
  %102 = phi i64 [ %100, %96 ], [ 0, %69 ]
  %103 = getelementptr inbounds nuw i8, ptr %7, i64 16
  %104 = getelementptr inbounds nuw i8, ptr %7, i64 8
  store i64 0, ptr %104, align 8
  store i64 %102, ptr %103, align 8, !tbaa !58
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %6, ptr dead_on_return noundef nonnull %7, ptr dead_on_return noundef nonnull %3)
  %105 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %106 = load double, ptr %105, align 8, !tbaa !53
  %107 = getelementptr inbounds nuw i8, ptr %8, i64 4
  %108 = bitcast double %106 to i64
  %109 = lshr i64 %108, 63
  %110 = trunc nuw nsw i64 %109 to i8
  store i8 %110, ptr %8, align 8, !tbaa !55
  %111 = lshr i64 %108, 52
  %112 = trunc nuw nsw i64 %111 to i32
  %113 = and i32 %112, 2047
  %114 = fcmp oeq double %106, 0.000000e+00
  %115 = icmp eq i32 %113, 0
  %116 = add nsw i32 %113, -1075
  %117 = select i1 %115, i32 -1074, i32 %116
  %118 = select i1 %114, i32 -52, i32 %117
  store i32 %118, ptr %107, align 4, !tbaa !65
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
  store i32 %128, ptr %107, align 4, !tbaa !65
  %129 = shl i64 %123, %126
  br label %130

130:                                              ; preds = %101, %125
  %131 = phi i64 [ %129, %125 ], [ 0, %101 ]
  %132 = getelementptr inbounds nuw i8, ptr %8, i64 16
  %133 = getelementptr inbounds nuw i8, ptr %8, i64 8
  store i64 0, ptr %133, align 8
  store i64 %131, ptr %132, align 8, !tbaa !58
  %134 = getelementptr inbounds nuw i8, ptr %1, i64 40
  %135 = load double, ptr %134, align 8, !tbaa !71
  %136 = getelementptr inbounds nuw i8, ptr %9, i64 4
  %137 = bitcast double %135 to i64
  %138 = lshr i64 %137, 63
  %139 = trunc nuw nsw i64 %138 to i8
  store i8 %139, ptr %9, align 8, !tbaa !55
  %140 = lshr i64 %137, 52
  %141 = trunc nuw nsw i64 %140 to i32
  %142 = and i32 %141, 2047
  %143 = fcmp oeq double %135, 0.000000e+00
  %144 = icmp eq i32 %142, 0
  %145 = add nsw i32 %142, -1075
  %146 = select i1 %144, i32 -1074, i32 %145
  %147 = select i1 %143, i32 -52, i32 %146
  store i32 %147, ptr %136, align 4, !tbaa !65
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
  store i32 %157, ptr %136, align 4, !tbaa !65
  %158 = shl i64 %152, %155
  br label %159

159:                                              ; preds = %130, %154
  %160 = phi i64 [ %158, %154 ], [ 0, %130 ]
  %161 = getelementptr inbounds nuw i8, ptr %9, i64 16
  %162 = getelementptr inbounds nuw i8, ptr %9, i64 8
  store i64 0, ptr %162, align 8
  store i64 %160, ptr %161, align 8, !tbaa !58
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %11, ptr dead_on_return noundef nonnull %8, ptr dead_on_return noundef nonnull %9)
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #36
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %10, ptr dead_on_return noundef nonnull %11, ptr dead_on_return noundef nonnull %6)
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %0, ptr noundef nonnull align 8 dereferenceable(24) %10, ptr noundef nonnull align 8 dereferenceable(24) @__const._ZNK17bucle_libm_rt_tan4math31range_reduction_double_internal19LargeRangeReduction8accurateEv.PI_OVER_128_F128)
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #36
  ret void
}

; Function Attrs: inlinehint mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define internal fastcc void @_ZN13bucle_libm_rt6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind noalias nonnull writable writeonly sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 captures(none) initializes((0, 1), (4, 24)) %0, ptr noundef nonnull readonly align 8 captures(none) dereferenceable(24) %1, ptr noundef nonnull readonly align 8 captures(none) dereferenceable(24) %2) unnamed_addr #19 {
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 4
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %6 = load i8, ptr %1, align 8, !tbaa !55
  %7 = load i8, ptr %2, align 8, !tbaa !55
  %8 = xor i8 %7, %6
  %9 = and i8 %8, 1
  store i8 %9, ptr %0, align 8, !tbaa !55
  %10 = getelementptr inbounds nuw i8, ptr %1, i64 4
  %11 = load i32, ptr %10, align 4, !tbaa !65
  %12 = getelementptr inbounds nuw i8, ptr %2, i64 4
  %13 = load i32, ptr %12, align 4, !tbaa !65
  %14 = add i32 %13, %11
  %15 = add i32 %14, 128
  store i32 %15, ptr %4, align 4, !tbaa !65
  %16 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %17 = load i64, ptr %16, align 8, !tbaa !72
  %18 = icmp eq i64 %17, 0
  %19 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %20 = load i64, ptr %19, align 8
  %21 = icmp eq i64 %20, 0
  %22 = select i1 %18, i1 %21, i1 false
  br i1 %22, label %123, label %23

23:                                               ; preds = %3
  %24 = getelementptr inbounds nuw i8, ptr %2, i64 8
  %25 = load i64, ptr %24, align 8, !tbaa !72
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
  store i64 %116, ptr %117, align 8, !tbaa !58
  %118 = icmp sgt i64 %116, -1
  br i1 %118, label %119, label %124

119:                                              ; preds = %31
  %120 = add i32 %14, 127
  store i32 %120, ptr %4, align 4, !tbaa !65
  %121 = tail call i64 @llvm.fshl.i64(i64 %116, i64 %113, i64 1)
  %122 = shl i64 %113, 1
  store i64 %122, ptr %5, align 8
  store i64 %121, ptr %117, align 8, !tbaa !58
  br label %124

123:                                              ; preds = %23, %3
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %5, i8 0, i64 16, i1 false)
  br label %124

124:                                              ; preds = %31, %119, %123
  ret void
}

; Function Attrs: inlinehint mustprogress nofree norecurse nosync nounwind willreturn memory(read, argmem: readwrite, inaccessiblemem: write, target_mem0: none, target_mem1: none) uwtable
define internal fastcc void @_ZN13bucle_libm_rt6fputilL8polyevalINS0_11DyadicFloatILy128EEEJS3_S3_S3_S3_S3_S3_EEENS_3cpp9enable_ifIXgtstT_Ly8EES6_E4typeERKS6_SA_DpRKT0_(ptr dead_on_unwind noalias nonnull writable writeonly sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 captures(none) initializes((0, 1), (4, 24)) %0, ptr noundef nonnull readonly align 8 captures(none) dereferenceable(24) %1, ptr noundef nonnull readonly align 8 captures(none) dereferenceable(24) %2, ptr noundef nonnull readonly align 8 captures(none) dereferenceable(24) %3, ptr noundef nonnull readonly align 8 captures(none) dereferenceable(24) %4, ptr noundef nonnull readonly align 8 captures(none) dereferenceable(24) %5, ptr noundef nonnull readonly align 8 captures(none) dereferenceable(24) %6, ptr noundef nonnull readonly align 8 captures(none) dereferenceable(24) %7, ptr noundef nonnull readonly align 8 captures(none) dereferenceable(24) %8) unnamed_addr #18 {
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
  call void @llvm.lifetime.start.p0(ptr nonnull %26) #36
  call void @llvm.lifetime.start.p0(ptr nonnull %25) #36, !noalias !74
  call void @llvm.lifetime.start.p0(ptr nonnull %24) #36, !noalias !77
  call void @llvm.lifetime.start.p0(ptr nonnull %23) #36, !noalias !80
  call void @llvm.lifetime.start.p0(ptr nonnull %22) #36, !noalias !83
  call void @llvm.lifetime.start.p0(ptr nonnull %20), !noalias !86
  call void @llvm.lifetime.start.p0(ptr nonnull %21), !noalias !86
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %20, ptr noundef nonnull readonly align 8 dereferenceable(24) %7, i64 24, i1 false), !tbaa.struct !57, !noalias !89
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %21, ptr noundef nonnull align 8 dereferenceable(24) %1, ptr noundef nonnull align 8 dereferenceable(24) %8), !noalias !86
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %22, ptr dead_on_return noundef nonnull %20, ptr dead_on_return noundef nonnull %21), !noalias !83
  call void @llvm.lifetime.end.p0(ptr nonnull %20), !noalias !86
  call void @llvm.lifetime.end.p0(ptr nonnull %21), !noalias !86
  call void @llvm.lifetime.start.p0(ptr nonnull %18), !noalias !83
  call void @llvm.lifetime.start.p0(ptr nonnull %19), !noalias !83
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %18, ptr noundef nonnull readonly align 8 dereferenceable(24) %6, i64 24, i1 false), !tbaa.struct !57, !noalias !92
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %19, ptr noundef nonnull align 8 dereferenceable(24) %1, ptr noundef nonnull align 8 dereferenceable(24) %22), !noalias !92
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %23, ptr dead_on_return noundef nonnull %18, ptr dead_on_return noundef nonnull %19), !noalias !80
  call void @llvm.lifetime.end.p0(ptr nonnull %18), !noalias !83
  call void @llvm.lifetime.end.p0(ptr nonnull %19), !noalias !83
  call void @llvm.lifetime.end.p0(ptr nonnull %22) #36, !noalias !83
  call void @llvm.lifetime.start.p0(ptr nonnull %16), !noalias !80
  call void @llvm.lifetime.start.p0(ptr nonnull %17), !noalias !80
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %16, ptr noundef nonnull readonly align 8 dereferenceable(24) %5, i64 24, i1 false), !tbaa.struct !57, !noalias !95
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %17, ptr noundef nonnull align 8 dereferenceable(24) %1, ptr noundef nonnull align 8 dereferenceable(24) %23), !noalias !95
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %24, ptr dead_on_return noundef nonnull %16, ptr dead_on_return noundef nonnull %17), !noalias !77
  call void @llvm.lifetime.end.p0(ptr nonnull %16), !noalias !80
  call void @llvm.lifetime.end.p0(ptr nonnull %17), !noalias !80
  call void @llvm.lifetime.end.p0(ptr nonnull %23) #36, !noalias !80
  call void @llvm.lifetime.start.p0(ptr nonnull %14), !noalias !77
  call void @llvm.lifetime.start.p0(ptr nonnull %15), !noalias !77
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %14, ptr noundef nonnull readonly align 8 dereferenceable(24) %4, i64 24, i1 false), !tbaa.struct !57, !noalias !98
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %15, ptr noundef nonnull align 8 dereferenceable(24) %1, ptr noundef nonnull align 8 dereferenceable(24) %24), !noalias !98
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %25, ptr dead_on_return noundef nonnull %14, ptr dead_on_return noundef nonnull %15), !noalias !74
  call void @llvm.lifetime.end.p0(ptr nonnull %14), !noalias !77
  call void @llvm.lifetime.end.p0(ptr nonnull %15), !noalias !77
  call void @llvm.lifetime.end.p0(ptr nonnull %24) #36, !noalias !77
  call void @llvm.lifetime.start.p0(ptr nonnull %12), !noalias !74
  call void @llvm.lifetime.start.p0(ptr nonnull %13), !noalias !74
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %12, ptr noundef nonnull readonly align 8 dereferenceable(24) %3, i64 24, i1 false), !tbaa.struct !57, !noalias !101
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %13, ptr noundef nonnull align 8 dereferenceable(24) %1, ptr noundef nonnull align 8 dereferenceable(24) %25), !noalias !101
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %26, ptr dead_on_return noundef nonnull %12, ptr dead_on_return noundef nonnull %13)
  call void @llvm.lifetime.end.p0(ptr nonnull %12), !noalias !74
  call void @llvm.lifetime.end.p0(ptr nonnull %13), !noalias !74
  call void @llvm.lifetime.end.p0(ptr nonnull %25) #36, !noalias !74
  call void @llvm.lifetime.start.p0(ptr nonnull %10)
  call void @llvm.lifetime.start.p0(ptr nonnull %11)
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %10, ptr noundef nonnull align 8 dereferenceable(24) %2, i64 24, i1 false), !tbaa.struct !57, !noalias !104
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %11, ptr noundef nonnull align 8 dereferenceable(24) %1, ptr noundef nonnull align 8 dereferenceable(24) %26), !noalias !104
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %0, ptr dead_on_return noundef nonnull %10, ptr dead_on_return noundef nonnull %11)
  call void @llvm.lifetime.end.p0(ptr nonnull %10)
  call void @llvm.lifetime.end.p0(ptr nonnull %11)
  call void @llvm.lifetime.end.p0(ptr nonnull %26) #36
  ret void
}

; Function Attrs: inlinehint mustprogress nofree norecurse nosync nounwind willreturn memory(read, argmem: readwrite, inaccessiblemem: write, target_mem0: none, target_mem1: none) uwtable
define internal fastcc void @_ZN13bucle_libm_rt6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind noalias nonnull writable writeonly sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 captures(none) initializes((0, 1), (4, 24)) %0, ptr dead_on_return noundef nonnull captures(none) %1, ptr dead_on_return noundef nonnull captures(none) %2) unnamed_addr #18 {
  %4 = alloca %"struct.bucle_libm_rt::cpp::array", align 8
  %5 = alloca %"struct.bucle_libm_rt::cpp::array", align 8
  %6 = alloca %"struct.bucle_libm_rt::cpp::array", align 8
  %7 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %8 = load i64, ptr %7, align 8, !tbaa !72
  %9 = icmp eq i64 %8, 0
  %10 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %11 = load i64, ptr %10, align 8
  %12 = icmp eq i64 %11, 0
  %13 = select i1 %9, i1 %12, i1 false
  br i1 %13, label %14, label %15

14:                                               ; preds = %3
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %0, ptr noundef nonnull align 8 dereferenceable(24) %2, i64 24, i1 false), !tbaa.struct !57
  br label %179

15:                                               ; preds = %3
  %16 = getelementptr inbounds nuw i8, ptr %2, i64 8
  %17 = load i64, ptr %16, align 8, !tbaa !72
  %18 = icmp eq i64 %17, 0
  %19 = getelementptr inbounds nuw i8, ptr %2, i64 16
  %20 = load i64, ptr %19, align 8
  %21 = icmp eq i64 %20, 0
  %22 = select i1 %18, i1 %21, i1 false
  br i1 %22, label %23, label %24

23:                                               ; preds = %15
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %0, ptr noundef nonnull align 8 dereferenceable(24) %1, i64 24, i1 false), !tbaa.struct !57
  br label %179

24:                                               ; preds = %15
  %25 = getelementptr inbounds nuw i8, ptr %1, i64 4
  %26 = load i32, ptr %25, align 4, !tbaa !65
  %27 = getelementptr inbounds nuw i8, ptr %2, i64 4
  %28 = load i32, ptr %27, align 4, !tbaa !65
  %29 = icmp sgt i32 %26, %28
  br i1 %29, label %30, label %49

30:                                               ; preds = %24
  %31 = sub i32 %26, %28
  %32 = icmp ult i32 %31, 128
  br i1 %32, label %33, label %48

33:                                               ; preds = %30
  store i32 %26, ptr %27, align 4, !tbaa !65
  call void @llvm.lifetime.start.p0(ptr nonnull %6)
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %6, ptr noundef nonnull align 8 dereferenceable(16) %16, i64 16, i1 false), !tbaa.struct !107
  %34 = zext nneg i32 %31 to i64
  %35 = lshr i64 %34, 6
  %36 = and i64 %34, 63
  %37 = icmp eq i64 %36, 0
  %38 = getelementptr inbounds nuw i64, ptr %6, i64 %35
  %39 = load i64, ptr %38, align 8, !tbaa !72, !noalias !108
  %40 = icmp eq i64 %35, 0
  %41 = getelementptr inbounds nuw i8, ptr %6, i64 8
  %42 = load i64, ptr %41, align 8
  %43 = select i1 %40, i64 %42, i64 0
  %44 = tail call i64 @llvm.fshr.i64(i64 %43, i64 %39, i64 %34)
  %45 = select i1 %37, i64 %39, i64 %44
  %46 = tail call i64 @llvm.fshr.i64(i64 0, i64 %43, i64 %34)
  %47 = select i1 %37, i64 %43, i64 %46
  store i64 %45, ptr %16, align 8
  store i64 %47, ptr %19, align 8, !tbaa !58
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
  store i32 %28, ptr %25, align 4, !tbaa !65
  call void @llvm.lifetime.start.p0(ptr nonnull %5)
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %5, ptr noundef nonnull align 8 dereferenceable(16) %7, i64 16, i1 false), !tbaa.struct !107
  %55 = zext nneg i32 %52 to i64
  %56 = lshr i64 %55, 6
  %57 = and i64 %55, 63
  %58 = icmp eq i64 %57, 0
  %59 = getelementptr inbounds nuw i64, ptr %5, i64 %56
  %60 = load i64, ptr %59, align 8, !tbaa !72, !noalias !111
  %61 = icmp eq i64 %56, 0
  %62 = getelementptr inbounds nuw i8, ptr %5, i64 8
  %63 = load i64, ptr %62, align 8
  %64 = select i1 %61, i64 %63, i64 0
  %65 = tail call i64 @llvm.fshr.i64(i64 %64, i64 %60, i64 %55)
  %66 = select i1 %58, i64 %60, i64 %65
  %67 = tail call i64 @llvm.fshr.i64(i64 0, i64 %64, i64 %55)
  %68 = select i1 %58, i64 %64, i64 %67
  store i64 %66, ptr %7, align 8
  store i64 %68, ptr %10, align 8, !tbaa !58
  call void @llvm.lifetime.end.p0(ptr nonnull %5)
  br label %70

69:                                               ; preds = %51
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 4 dereferenceable(20) %25, i8 0, i64 20, i1 false)
  br label %70

70:                                               ; preds = %69, %54, %48, %33, %49
  %71 = load i8, ptr %1, align 8, !tbaa !55
  %72 = load i8, ptr %2, align 8, !tbaa !55
  %73 = xor i8 %72, %71
  %74 = and i8 %73, 1
  %75 = icmp eq i8 %74, 0
  br i1 %75, label %76, label %105

76:                                               ; preds = %70
  %77 = load i32, ptr %25, align 4, !tbaa !65
  %78 = load i64, ptr %7, align 8
  %79 = load i64, ptr %10, align 8, !tbaa !58
  %80 = load i64, ptr %16, align 8, !tbaa !72
  %81 = tail call { i64, i1 } @llvm.uadd.with.overflow.i64(i64 %78, i64 %80)
  %82 = extractvalue { i64, i1 } %81, 1
  %83 = extractvalue { i64, i1 } %81, 0
  %84 = zext i1 %82 to i64
  %85 = load i64, ptr %19, align 8, !tbaa !72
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
  store i8 %71, ptr %0, align 8, !tbaa !55
  %102 = getelementptr inbounds nuw i8, ptr %0, i64 4
  store i32 %101, ptr %102, align 4, !tbaa !29
  %103 = getelementptr inbounds nuw i8, ptr %0, i64 8
  store i64 %100, ptr %103, align 8
  %104 = getelementptr inbounds nuw i8, ptr %0, i64 16
  store i64 %99, ptr %104, align 8, !tbaa !58
  br label %179

105:                                              ; preds = %70
  %106 = load i64, ptr %10, align 8, !tbaa !72
  %107 = load i64, ptr %19, align 8, !tbaa !72
  %108 = icmp eq i64 %106, %107
  %109 = load i64, ptr %7, align 8
  %110 = load i64, ptr %16, align 8, !tbaa !72, !noalias !114
  br i1 %108, label %111, label %113, !llvm.loop !117

111:                                              ; preds = %105
  %112 = icmp eq i64 %109, %110
  br i1 %112, label %117, label %113, !llvm.loop !117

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
  %135 = load i32, ptr %134, align 4, !tbaa !65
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
  store i64 %132, ptr %149, align 8, !tbaa !58
  %150 = icmp eq i32 %146, 0
  br i1 %150, label %169, label %151

151:                                              ; preds = %140
  %152 = lshr i64 %148, 6
  %153 = and i64 %148, 63
  %154 = icmp samesign ult i32 %146, 128
  tail call void @llvm.assume(i1 %154)
  %155 = xor i64 %152, 1
  %156 = getelementptr inbounds nuw i64, ptr %4, i64 %155
  %157 = load i64, ptr %156, align 8, !tbaa !72, !noalias !119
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
  store i8 %131, ptr %0, align 8, !tbaa !55
  %176 = getelementptr inbounds nuw i8, ptr %0, i64 4
  store i32 %175, ptr %176, align 4, !tbaa !29
  %177 = getelementptr inbounds nuw i8, ptr %0, i64 8
  store i64 %174, ptr %177, align 8
  %178 = getelementptr inbounds nuw i8, ptr %0, i64 16
  store i64 %173, ptr %178, align 8, !tbaa !58
  br label %179

179:                                              ; preds = %98, %172, %23, %14
  ret void
}

; Function Attrs: inlinehint mustprogress nofree norecurse nounwind memory(argmem: readwrite, inaccessiblemem: readwrite) uwtable
define internal fastcc noundef double @_ZNK13bucle_libm_rt6fputil11DyadicFloatILy128EE7fast_asIdLb0EvEET_v(ptr noundef nonnull readonly align 8 captures(none) dereferenceable(24) %0) unnamed_addr #20 align 2 {
  %2 = alloca %"struct.bucle_libm_rt::cpp::array", align 8
  %3 = alloca %"struct.bucle_libm_rt::cpp::array", align 8
  %4 = alloca double, align 8
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %6 = load i64, ptr %5, align 8, !tbaa !72
  %7 = icmp eq i64 %6, 0
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %9 = load i64, ptr %8, align 8
  %10 = icmp eq i64 %9, 0
  %11 = select i1 %7, i1 %10, i1 false
  br i1 %11, label %12, label %17

12:                                               ; preds = %1
  %13 = load i8, ptr %0, align 8, !tbaa !55
  %14 = zext i8 %13 to i64
  %15 = shl i64 %14, 63
  %16 = bitcast i64 %15 to double
  br label %143

17:                                               ; preds = %1
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 4
  %19 = load i32, ptr %18, align 4, !tbaa !65
  %20 = add i32 %19, 1150
  %21 = icmp sgt i32 %20, 2046
  br i1 %21, label %22, label %27

22:                                               ; preds = %17
  %23 = load i8, ptr %0, align 8, !tbaa !55
  %24 = trunc nuw i8 %23 to i1
  %25 = select i1 %24, double 0xFFE0000000000000, double 0x7FE0000000000000
  call void @llvm.lifetime.start.p0(ptr nonnull %4)
  store volatile double 2.000000e+00, ptr %4, align 8, !tbaa !52
  %.0..0..0..0. = load volatile double, ptr %4, align 8, !tbaa !52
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
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %3, ptr noundef nonnull align 8 dereferenceable(16) %5, i64 16, i1 false), !tbaa.struct !107, !noalias !122
  %35 = icmp eq i32 %30, 0
  br i1 %35, label %36, label %38

36:                                               ; preds = %34
  %37 = load i64, ptr %3, align 8, !noalias !122
  br label %51

38:                                               ; preds = %34
  %39 = zext nneg i32 %30 to i64
  %40 = lshr i64 %39, 6
  %41 = and i64 %39, 63
  %42 = icmp eq i64 %41, 0
  %43 = getelementptr inbounds nuw i64, ptr %3, i64 %40
  %44 = load i64, ptr %43, align 8, !tbaa !72, !noalias !125
  %45 = icmp eq i64 %40, 0
  %46 = getelementptr inbounds nuw i8, ptr %3, i64 8
  %47 = load i64, ptr %46, align 8, !noalias !122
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
  %56 = load i8, ptr %0, align 8, !tbaa !55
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
  store i64 1, ptr %2, align 8, !noalias !128
  %70 = getelementptr inbounds nuw i8, ptr %2, i64 8
  store i64 0, ptr %70, align 8, !tbaa !58, !noalias !128
  %71 = icmp eq i32 %66, 0
  br i1 %71, label %89, label %72

72:                                               ; preds = %68
  %73 = lshr i64 %69, 6
  %74 = and i64 %69, 63
  %75 = xor i64 %73, 1
  %76 = getelementptr inbounds nuw i64, ptr %2, i64 %75
  %77 = load i64, ptr %76, align 8, !tbaa !72, !noalias !131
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
declare i64 @llvm.fshr.i64(i64, i64, i64) #12

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.fshl.i64(i64, i64, i64) #12

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare { i64, i1 } @llvm.usub.with.overflow.i64(i64, i64) #12

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare { i64, i1 } @llvm.uadd.with.overflow.i64(i64, i64) #12

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.ctlz.i64(i64, i1 immarg) #21

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write)
declare void @llvm.assume(i1 noundef) #22

; Function Attrs: mustprogress nofree noinline norecurse nounwind memory(read, inaccessiblemem: readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local double @bucle_libm_cos(double noundef %0) local_unnamed_addr #15 {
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
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #36
  store i32 0, ptr %5, align 8, !tbaa !47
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
  store volatile double 1.000000e+00, ptr %4, align 8, !tbaa !52
  %.0..0..0..0. = load volatile double, ptr %4, align 8, !tbaa !52
  %27 = fadd double %.0..0..0..0., 0x8010000000000000
  store volatile double %27, ptr %4, align 8, !tbaa !52
  %.0..0..0..0.1 = load volatile double, ptr %4, align 8, !tbaa !52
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
  store i32 %45, ptr %5, align 8, !tbaa !47
  %46 = and i32 %43, 15
  %47 = add nuw nsw i32 %46, 1085
  %48 = zext nneg i32 %47 to i64
  %49 = shl nuw nsw i64 %48, 52
  %50 = and i64 %14, -9218868437227405313
  %51 = or disjoint i64 %49, %50
  %52 = bitcast i64 %51 to double
  store i64 %51, ptr %18, align 8, !tbaa !51
  %53 = zext i32 %45 to i64
  %54 = getelementptr inbounds nuw [4 x double], ptr @_ZN17bucle_libm_rt_tan4math31range_reduction_double_internalL24ONE_TWENTY_EIGHT_OVER_PIE, i64 %53
  %55 = load double, ptr %54, align 16, !tbaa !52
  %56 = fneg double %52
  %57 = fmul double %55, %56
  %58 = tail call noundef double @llvm.fma.f64(double %52, double %55, double %57)
  %59 = getelementptr inbounds nuw i8, ptr %54, i64 8
  %60 = load double, ptr %59, align 8, !tbaa !52
  %61 = fmul double %60, %52
  %62 = fneg double %61
  %63 = tail call noundef double @llvm.fma.f64(double %52, double %60, double %62)
  %64 = getelementptr inbounds nuw i8, ptr %54, i64 16
  %65 = load double, ptr %64, align 16, !tbaa !52
  %66 = fmul double %65, %52
  %67 = fneg double %66
  %68 = tail call noundef double @llvm.fma.f64(double %52, double %65, double %67)
  %69 = fadd double %58, %61
  %70 = tail call noundef double @llvm.roundeven.f64(double %69)
  %71 = fsub double %58, %70
  %72 = fadd double %61, %71
  %73 = getelementptr inbounds nuw i8, ptr %5, i64 16
  store double %72, ptr %73, align 8, !tbaa !53
  %74 = fadd double %63, %66
  %75 = fsub double %74, %63
  %76 = fsub double %66, %75
  %77 = getelementptr inbounds nuw i8, ptr %5, i64 32
  store double %76, ptr %77, align 8, !tbaa !52
  %78 = getelementptr inbounds nuw i8, ptr %5, i64 40
  store double %74, ptr %78, align 8, !tbaa !52
  %79 = getelementptr inbounds nuw i8, ptr %5, i64 24
  store double %68, ptr %79, align 8, !tbaa !54
  %80 = getelementptr inbounds nuw i8, ptr %54, i64 24
  %81 = load double, ptr %80, align 8, !tbaa !52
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
  %113 = getelementptr inbounds nuw %"struct.bucle_libm_rt::NumberPair", ptr @_ZN17bucle_libm_rt_tan4math31range_reduction_double_internal17SIN_K_PI_OVER_128E, i64 %112
  %114 = add i32 %98, 64
  %115 = and i32 %114, 255
  %116 = zext nneg i32 %115 to i64
  %117 = getelementptr inbounds nuw %"struct.bucle_libm_rt::NumberPair", ptr @_ZN17bucle_libm_rt_tan4math31range_reduction_double_internal17SIN_K_PI_OVER_128E, i64 %116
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
  %134 = load <2 x double>, ptr %113, align 16, !tbaa !52
  %135 = load <2 x double>, ptr %117, align 16, !tbaa !52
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
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #36
  store i8 0, ptr %6, align 8, !tbaa !55
  %161 = getelementptr inbounds nuw i8, ptr %6, i64 4
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 4 dereferenceable(20) %161, i8 0, i64 20, i1 false)
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #36
  %162 = getelementptr inbounds nuw i8, ptr %7, i64 4
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 4 dereferenceable(20) %162, i8 0, i64 20, i1 false)
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #36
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
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #36
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %2, ptr noundef nonnull align 8 dereferenceable(24) %6, ptr noundef nonnull align 8 dereferenceable(24) %6)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #36
  call fastcc void @_ZN13bucle_libm_rt6fputilL8polyevalINS0_11DyadicFloatILy128EEEJS3_S3_S3_S3_S3_S3_EEENS_3cpp9enable_ifIXgtstT_Ly8EES6_E4typeERKS6_SA_DpRKT0_(ptr dead_on_unwind writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %3, ptr noundef nonnull align 8 dereferenceable(24) %2, ptr noundef nonnull align 8 dereferenceable(24) @__const._ZN13bucle_libm_rt4math20sincos_eval_internal11sincos_evalERKNS_6fputil11DyadicFloatILy128EEERS4_S7_.SIN_COEFFS, ptr noundef nonnull align 8 dereferenceable(24) getelementptr inbounds nuw (i8, ptr @__const._ZN13bucle_libm_rt4math20sincos_eval_internal11sincos_evalERKNS_6fputil11DyadicFloatILy128EEERS4_S7_.SIN_COEFFS, i64 24), ptr noundef nonnull align 8 dereferenceable(24) getelementptr inbounds nuw (i8, ptr @__const._ZN13bucle_libm_rt4math20sincos_eval_internal11sincos_evalERKNS_6fputil11DyadicFloatILy128EEERS4_S7_.SIN_COEFFS, i64 48), ptr noundef nonnull align 8 dereferenceable(24) getelementptr inbounds nuw (i8, ptr @__const._ZN13bucle_libm_rt4math20sincos_eval_internal11sincos_evalERKNS_6fputil11DyadicFloatILy128EEERS4_S7_.SIN_COEFFS, i64 72), ptr noundef nonnull align 8 dereferenceable(24) getelementptr inbounds nuw (i8, ptr @__const._ZN13bucle_libm_rt4math20sincos_eval_internal11sincos_evalERKNS_6fputil11DyadicFloatILy128EEERS4_S7_.SIN_COEFFS, i64 96), ptr noundef nonnull align 8 dereferenceable(24) getelementptr inbounds nuw (i8, ptr @__const._ZN13bucle_libm_rt4math20sincos_eval_internal11sincos_evalERKNS_6fputil11DyadicFloatILy128EEERS4_S7_.SIN_COEFFS, i64 120), ptr noundef nonnull align 8 dereferenceable(24) getelementptr inbounds nuw (i8, ptr @__const._ZN13bucle_libm_rt4math20sincos_eval_internal11sincos_evalERKNS_6fputil11DyadicFloatILy128EEERS4_S7_.SIN_COEFFS, i64 144))
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %7, ptr noundef nonnull align 8 dereferenceable(24) %6, ptr noundef nonnull align 8 dereferenceable(24) %3)
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #36
  call fastcc void @_ZN13bucle_libm_rt6fputilL8polyevalINS0_11DyadicFloatILy128EEEJS3_S3_S3_S3_S3_S3_EEENS_3cpp9enable_ifIXgtstT_Ly8EES6_E4typeERKS6_SA_DpRKT0_(ptr dead_on_unwind writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %8, ptr noundef nonnull align 8 dereferenceable(24) %2, ptr noundef nonnull align 8 dereferenceable(24) @__const._ZN13bucle_libm_rt4math20sincos_eval_internal11sincos_evalERKNS_6fputil11DyadicFloatILy128EEERS4_S7_.COS_COEFFS, ptr noundef nonnull align 8 dereferenceable(24) getelementptr inbounds nuw (i8, ptr @__const._ZN13bucle_libm_rt4math20sincos_eval_internal11sincos_evalERKNS_6fputil11DyadicFloatILy128EEERS4_S7_.COS_COEFFS, i64 24), ptr noundef nonnull align 8 dereferenceable(24) getelementptr inbounds nuw (i8, ptr @__const._ZN13bucle_libm_rt4math20sincos_eval_internal11sincos_evalERKNS_6fputil11DyadicFloatILy128EEERS4_S7_.COS_COEFFS, i64 48), ptr noundef nonnull align 8 dereferenceable(24) getelementptr inbounds nuw (i8, ptr @__const._ZN13bucle_libm_rt4math20sincos_eval_internal11sincos_evalERKNS_6fputil11DyadicFloatILy128EEERS4_S7_.COS_COEFFS, i64 72), ptr noundef nonnull align 8 dereferenceable(24) getelementptr inbounds nuw (i8, ptr @__const._ZN13bucle_libm_rt4math20sincos_eval_internal11sincos_evalERKNS_6fputil11DyadicFloatILy128EEERS4_S7_.COS_COEFFS, i64 96), ptr noundef nonnull align 8 dereferenceable(24) getelementptr inbounds nuw (i8, ptr @__const._ZN13bucle_libm_rt4math20sincos_eval_internal11sincos_evalERKNS_6fputil11DyadicFloatILy128EEERS4_S7_.COS_COEFFS, i64 120), ptr noundef nonnull align 8 dereferenceable(24) getelementptr inbounds nuw (i8, ptr @__const._ZN13bucle_libm_rt4math20sincos_eval_internal11sincos_evalERKNS_6fputil11DyadicFloatILy128EEERS4_S7_.COS_COEFFS, i64 144))
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #36
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #36
  %167 = and i32 %98, 64
  %168 = icmp eq i32 %167, 0
  %169 = and i32 %98, 63
  %170 = sub nuw nsw i32 64, %169
  %171 = select i1 %168, i32 %169, i32 %170
  %172 = zext nneg i32 %171 to i64
  %173 = getelementptr inbounds nuw %"struct.bucle_libm_rt::fputil::DyadicFloat", ptr @_ZN17bucle_libm_rt_tan4math31range_reduction_double_internalL22SIN_K_PI_OVER_128_F128E, i64 %172
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %9, ptr noundef nonnull align 8 dereferenceable(24) %173, i64 24, i1 false), !tbaa.struct !57
  %174 = and i32 %98, 128
  %175 = icmp eq i32 %174, 0
  br i1 %175, label %176, label %177

176:                                              ; preds = %166
  store i8 1, ptr %9, align 8, !tbaa !55, !alias.scope !134
  br label %177

177:                                              ; preds = %176, %166
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #36
  %178 = select i1 %168, i32 %170, i32 %169
  %179 = zext nneg i32 %178 to i64
  %180 = getelementptr inbounds nuw %"struct.bucle_libm_rt::fputil::DyadicFloat", ptr @_ZN17bucle_libm_rt_tan4math31range_reduction_double_internalL22SIN_K_PI_OVER_128_F128E, i64 %179
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %10, ptr noundef nonnull align 8 dereferenceable(24) %180, i64 24, i1 false), !tbaa.struct !57
  %181 = and i32 %114, 128
  %182 = icmp eq i32 %181, 0
  br i1 %182, label %184, label %183

183:                                              ; preds = %177
  store i8 1, ptr %10, align 8, !tbaa !55, !alias.scope !137
  br label %184

184:                                              ; preds = %183, %177
  call void @llvm.lifetime.start.p0(ptr nonnull %11) #36
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %12, ptr noundef nonnull align 8 dereferenceable(24) %10, ptr noundef nonnull align 8 dereferenceable(24) %8)
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %13, ptr noundef nonnull align 8 dereferenceable(24) %9, ptr noundef nonnull align 8 dereferenceable(24) %7)
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %11, ptr dead_on_return noundef nonnull %12, ptr dead_on_return noundef nonnull %13)
  %185 = call fastcc noundef double @_ZNK13bucle_libm_rt6fputil11DyadicFloatILy128EE7fast_asIdLb0EvEET_v(ptr noundef nonnull align 8 dereferenceable(24) %11)
  call void @llvm.lifetime.end.p0(ptr nonnull %11) #36
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #36
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #36
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #36
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #36
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #36
  br label %186

186:                                              ; preds = %24, %26, %38, %95, %184
  %187 = phi double [ %185, %184 ], [ %.0..0..0..0.1, %26 ], [ %157, %95 ], [ 1.000000e+00, %24 ], [ 0x7FF8000000000000, %38 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #36
  call void @llvm.lifetime.end.p0(ptr nonnull %12)
  call void @llvm.lifetime.end.p0(ptr nonnull %13)
  ret double %187
}

; Function Attrs: mustprogress nofree noinline norecurse nounwind memory(read, inaccessiblemem: readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local double @bucle_libm_asin(double noundef %0) local_unnamed_addr #15 {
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
  call void @llvm.lifetime.start.p0(ptr nonnull %4)
  call void @llvm.lifetime.start.p0(ptr nonnull %5)
  call void @llvm.lifetime.start.p0(ptr nonnull %9)
  call void @llvm.lifetime.start.p0(ptr nonnull %10)
  call void @llvm.lifetime.start.p0(ptr nonnull %11)
  call void @llvm.lifetime.start.p0(ptr nonnull %12)
  call void @llvm.lifetime.start.p0(ptr nonnull %16)
  call void @llvm.lifetime.start.p0(ptr nonnull %17)
  %18 = bitcast double %0 to i64
  %19 = lshr i64 %18, 52
  %20 = trunc nuw nsw i64 %19 to i16
  %21 = and i16 %20, 2047
  %22 = icmp samesign ult i16 %21, 1022
  br i1 %22, label %23, label %181

23:                                               ; preds = %1
  %24 = icmp samesign ult i16 %21, 997
  br i1 %24, label %25, label %27

25:                                               ; preds = %23
  %26 = tail call noundef double @llvm.fma.f64(double %0, double 0x3C90000000000000, double %0)
  br label %394

27:                                               ; preds = %23
  %28 = fmul double %0, %0
  %29 = fneg double %28
  %30 = tail call noundef double @llvm.fma.f64(double %0, double %0, double %29)
  %31 = tail call double @llvm.fabs.f64(double %0)
  %32 = fmul double %31, 0x3CC0000000000000
  %33 = fmul double %28, 3.200000e+01
  %34 = tail call noundef double @llvm.roundeven.f64(double %33)
  %35 = fptoui double %34 to i32
  %36 = tail call noundef double @llvm.fma.f64(double %34, double -3.125000e-02, double %28)
  %37 = fadd double %30, %36
  %38 = fsub double %36, %37
  %39 = fadd double %30, %38
  %40 = fmul double %37, %37
  %41 = tail call noundef double @llvm.fma.f64(double %32, double %40, double 0x3990000000000000)
  %42 = zext i32 %35 to i64
  %43 = getelementptr inbounds nuw [12 x double], ptr @_ZN13bucle_libm_rt13asin_internalL11ASIN_COEFFSE, i64 %42
  %44 = getelementptr inbounds nuw i8, ptr %43, i64 24
  %45 = load double, ptr %44, align 8, !tbaa !52, !noalias !140
  %46 = getelementptr inbounds nuw i8, ptr %43, i64 16
  %47 = load double, ptr %46, align 16, !tbaa !52, !noalias !140
  %48 = fmul double %37, %47
  %49 = fneg double %48
  %50 = tail call noundef double @llvm.fma.f64(double %37, double %47, double %49)
  %51 = tail call noundef double @llvm.fma.f64(double %37, double %45, double %50)
  %52 = tail call noundef double @llvm.fma.f64(double %39, double %47, double %51)
  %53 = getelementptr inbounds nuw i8, ptr %43, i64 40
  %54 = load double, ptr %53, align 8, !tbaa !52, !noalias !140
  %55 = getelementptr inbounds nuw i8, ptr %43, i64 32
  %56 = load double, ptr %55, align 16, !tbaa !52, !noalias !140
  %57 = tail call noundef double @llvm.fma.f64(double %37, double %54, double %56)
  %58 = getelementptr inbounds nuw i8, ptr %43, i64 56
  %59 = load double, ptr %58, align 8, !tbaa !52, !noalias !140
  %60 = getelementptr inbounds nuw i8, ptr %43, i64 48
  %61 = load double, ptr %60, align 16, !tbaa !52, !noalias !140
  %62 = tail call noundef double @llvm.fma.f64(double %37, double %59, double %61)
  %63 = getelementptr inbounds nuw i8, ptr %43, i64 72
  %64 = load double, ptr %63, align 8, !tbaa !52, !noalias !140
  %65 = getelementptr inbounds nuw i8, ptr %43, i64 64
  %66 = load double, ptr %65, align 16, !tbaa !52, !noalias !140
  %67 = tail call noundef double @llvm.fma.f64(double %37, double %64, double %66)
  %68 = getelementptr inbounds nuw i8, ptr %43, i64 88
  %69 = load double, ptr %68, align 8, !tbaa !52, !noalias !140
  %70 = getelementptr inbounds nuw i8, ptr %43, i64 80
  %71 = load double, ptr %70, align 16, !tbaa !52, !noalias !140
  %72 = tail call noundef double @llvm.fma.f64(double %37, double %69, double %71)
  %73 = fmul double %40, %40
  %74 = tail call noundef double @llvm.fma.f64(double %40, double %62, double %57)
  %75 = tail call noundef double @llvm.fma.f64(double %40, double %72, double %67)
  %76 = load double, ptr %43, align 16, !tbaa !52, !noalias !140
  %77 = fadd double %48, %76
  %78 = fsub double %77, %76
  %79 = fsub double %48, %78
  %80 = tail call noundef double @llvm.fma.f64(double %73, double %75, double %74)
  %81 = getelementptr inbounds nuw i8, ptr %43, i64 8
  %82 = load double, ptr %81, align 8, !tbaa !52, !noalias !140
  %83 = fadd double %52, %82
  %84 = fadd double %83, %79
  %85 = tail call noundef double @llvm.fma.f64(double %40, double %80, double %84)
  %86 = fmul double %0, %77
  %87 = fneg double %86
  %88 = tail call noundef double @llvm.fma.f64(double %0, double %77, double %87)
  %89 = tail call noundef double @llvm.fma.f64(double %0, double %85, double %88)
  %90 = fadd double %41, %89
  %91 = fadd double %86, %90
  %92 = fsub double %89, %41
  %93 = fadd double %86, %92
  %94 = fcmp oeq double %91, %93
  br i1 %94, label %394, label %95

95:                                               ; preds = %27
  %96 = fmul double %28, 6.400000e+01
  %97 = tail call noundef double @llvm.roundeven.f64(double %96)
  %98 = fptoui double %97 to i32
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #36
  %99 = getelementptr inbounds nuw i8, ptr %2, i64 4
  %100 = lshr i64 %18, 63
  %101 = trunc nuw nsw i64 %100 to i8
  store i8 %101, ptr %2, align 8, !tbaa !55
  %102 = trunc nuw nsw i64 %19 to i32
  %103 = and i32 %102, 2047
  %104 = fcmp oeq double %0, 0.000000e+00
  %105 = icmp eq i32 %103, 0
  %106 = add nsw i32 %103, -1075
  %107 = select i1 %105, i32 -1074, i32 %106
  %108 = select i1 %104, i32 -52, i32 %107
  store i32 %108, ptr %99, align 4, !tbaa !65
  %109 = and i64 %18, 9218868437227405312
  %110 = icmp eq i64 %109, 0
  %111 = and i64 %18, 4503599627370495
  %112 = or disjoint i64 %111, 4503599627370496
  %113 = select i1 %110, i64 %111, i64 %112
  %114 = icmp eq i64 %113, 0
  br i1 %114, label %120, label %115

115:                                              ; preds = %95
  %116 = tail call range(i64 0, 65) i64 @llvm.ctlz.i64(i64 %113, i1 true)
  %117 = trunc nuw nsw i64 %116 to i32
  %reass.sub17 = sub nsw i32 %108, %117
  %118 = add nsw i32 %reass.sub17, -64
  store i32 %118, ptr %99, align 4, !tbaa !65
  %119 = shl i64 %113, %116
  br label %120

120:                                              ; preds = %115, %95
  %121 = phi i64 [ %119, %115 ], [ 0, %95 ]
  %122 = getelementptr inbounds nuw i8, ptr %2, i64 16
  %123 = getelementptr inbounds nuw i8, ptr %2, i64 8
  store i64 0, ptr %123, align 8
  store i64 %121, ptr %122, align 8, !tbaa !58
  %124 = uitofp i32 %98 to double
  %125 = tail call noundef double @llvm.fma.f64(double %124, double -1.562500e-02, double %28)
  %126 = bitcast double %125 to i64
  %127 = lshr i64 %126, 63
  %128 = trunc nuw nsw i64 %127 to i8
  %129 = lshr i64 %126, 52
  %130 = trunc nuw nsw i64 %129 to i32
  %131 = and i32 %130, 2047
  %132 = fcmp oeq double %125, 0.000000e+00
  %133 = icmp eq i32 %131, 0
  %134 = add nsw i32 %131, -1075
  %135 = select i1 %133, i32 -1074, i32 %134
  %136 = select i1 %132, i32 -52, i32 %135
  %137 = and i64 %126, 9218868437227405312
  %138 = icmp eq i64 %137, 0
  %139 = and i64 %126, 4503599627370495
  %140 = or disjoint i64 %139, 4503599627370496
  %141 = select i1 %138, i64 %139, i64 %140
  %142 = icmp eq i64 %141, 0
  %143 = tail call range(i64 0, 65) i64 @llvm.ctlz.i64(i64 %141, i1 true)
  %144 = trunc nuw nsw i64 %143 to i32
  %145 = or disjoint i32 %144, 64
  %146 = shl i64 %141, %143
  %147 = select i1 %142, i32 0, i32 %145
  %148 = sub nsw i32 %136, %147
  %149 = select i1 %142, i64 0, i64 %146
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #36
  store i8 %128, ptr %4, align 8, !tbaa !55
  %150 = getelementptr inbounds nuw i8, ptr %4, i64 4
  store i32 %148, ptr %150, align 4, !tbaa !29
  %151 = getelementptr inbounds nuw i8, ptr %4, i64 8
  store i64 0, ptr %151, align 8
  %152 = getelementptr inbounds nuw i8, ptr %4, i64 16
  store i64 %149, ptr %152, align 8, !tbaa !58
  %153 = getelementptr inbounds nuw i8, ptr %5, i64 4
  %154 = bitcast double %30 to i64
  %155 = lshr i64 %154, 63
  %156 = trunc nuw nsw i64 %155 to i8
  store i8 %156, ptr %5, align 8, !tbaa !55
  %157 = lshr i64 %154, 52
  %158 = trunc nuw nsw i64 %157 to i32
  %159 = and i32 %158, 2047
  %160 = fcmp oeq double %30, 0.000000e+00
  %161 = icmp eq i32 %159, 0
  %162 = add nsw i32 %159, -1075
  %163 = select i1 %161, i32 -1074, i32 %162
  %164 = select i1 %160, i32 -52, i32 %163
  store i32 %164, ptr %153, align 4, !tbaa !65
  %165 = and i64 %154, 9218868437227405312
  %166 = icmp eq i64 %165, 0
  %167 = and i64 %154, 4503599627370495
  %168 = or disjoint i64 %167, 4503599627370496
  %169 = select i1 %166, i64 %167, i64 %168
  %170 = icmp eq i64 %169, 0
  br i1 %170, label %176, label %171

171:                                              ; preds = %120
  %172 = tail call range(i64 0, 65) i64 @llvm.ctlz.i64(i64 %169, i1 true)
  %173 = trunc nuw nsw i64 %172 to i32
  %reass.sub18 = sub nsw i32 %164, %173
  %174 = add nsw i32 %reass.sub18, -64
  store i32 %174, ptr %153, align 4, !tbaa !65
  %175 = shl i64 %169, %172
  br label %176

176:                                              ; preds = %171, %120
  %177 = phi i64 [ %175, %171 ], [ 0, %120 ]
  %178 = getelementptr inbounds nuw i8, ptr %5, i64 16
  %179 = getelementptr inbounds nuw i8, ptr %5, i64 8
  store i64 0, ptr %179, align 8
  store i64 %177, ptr %178, align 8, !tbaa !58
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %3, ptr dead_on_return noundef nonnull %4, ptr dead_on_return noundef nonnull %5)
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #36
  call fastcc void @_ZN13bucle_libm_rt13asin_internalL9asin_evalERKNS_6fputil11DyadicFloatILy128EEEj(ptr dead_on_unwind writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %6, ptr noundef nonnull align 8 dereferenceable(24) %3, i32 noundef %98)
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #36
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %7, ptr noundef nonnull align 8 dereferenceable(24) %2, ptr noundef nonnull align 8 dereferenceable(24) %6)
  %180 = call fastcc noundef double @_ZNK13bucle_libm_rt6fputil11DyadicFloatILy128EE7fast_asIdLb0EvEET_v(ptr noundef nonnull align 8 dereferenceable(24) %7)
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #36
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #36
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #36
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #36
  br label %394

181:                                              ; preds = %1
  %182 = tail call double @llvm.fabs.f64(double %0)
  %183 = icmp slt i64 %18, 0
  %184 = select i1 %183, double -1.000000e+00, double 1.000000e+00
  %185 = icmp eq i16 %21, 1022
  br i1 %185, label %195, label %186

186:                                              ; preds = %181
  %187 = fcmp oeq double %182, 1.000000e+00
  br i1 %187, label %188, label %191

188:                                              ; preds = %186
  %189 = fmul double %184, 0x3C91A62633145C07
  %190 = tail call noundef double @llvm.fma.f64(double %184, double 0x3FF921FB54442D18, double %189)
  br label %394

191:                                              ; preds = %186
  %192 = and i64 %18, 9221120237041090560
  %193 = icmp eq i64 %192, 9221120237041090560
  %194 = select i1 %193, double %0, double 0x7FF8000000000000
  br label %394

195:                                              ; preds = %181
  %196 = tail call noundef double @llvm.fma.f64(double %182, double -5.000000e-01, double 5.000000e-01)
  %197 = tail call noundef double @llvm.sqrt.f64(double %196)
  %198 = fneg double %197
  %199 = tail call noundef double @llvm.fma.f64(double %197, double %198, double %196)
  %200 = fmul double %197, 2.000000e+00
  %201 = fdiv double %199, %197
  %202 = fmul double %200, 0x3CC0000000000000
  %203 = fmul double %196, 3.200000e+01
  %204 = tail call noundef double @llvm.roundeven.f64(double %203)
  %205 = fptoui double %204 to i32
  %206 = tail call noundef double @llvm.fma.f64(double %204, double -3.125000e-02, double %196)
  %207 = fadd double %206, 0.000000e+00
  %208 = fsub double %206, %207
  %209 = fadd double %208, 0.000000e+00
  %210 = fmul double %207, %207
  %211 = tail call noundef double @llvm.fma.f64(double %202, double %210, double 0x3990000000000000)
  %212 = zext i32 %205 to i64
  %213 = getelementptr inbounds nuw [12 x double], ptr @_ZN13bucle_libm_rt13asin_internalL11ASIN_COEFFSE, i64 %212
  %214 = getelementptr inbounds nuw i8, ptr %213, i64 24
  %215 = load double, ptr %214, align 8, !tbaa !52, !noalias !143
  %216 = getelementptr inbounds nuw i8, ptr %213, i64 16
  %217 = load double, ptr %216, align 16, !tbaa !52, !noalias !143
  %218 = fmul double %207, %217
  %219 = fneg double %218
  %220 = tail call noundef double @llvm.fma.f64(double %207, double %217, double %219)
  %221 = tail call noundef double @llvm.fma.f64(double %207, double %215, double %220)
  %222 = tail call noundef double @llvm.fma.f64(double %209, double %217, double %221)
  %223 = getelementptr inbounds nuw i8, ptr %213, i64 40
  %224 = load double, ptr %223, align 8, !tbaa !52, !noalias !143
  %225 = getelementptr inbounds nuw i8, ptr %213, i64 32
  %226 = load double, ptr %225, align 16, !tbaa !52, !noalias !143
  %227 = tail call noundef double @llvm.fma.f64(double %207, double %224, double %226)
  %228 = getelementptr inbounds nuw i8, ptr %213, i64 56
  %229 = load double, ptr %228, align 8, !tbaa !52, !noalias !143
  %230 = getelementptr inbounds nuw i8, ptr %213, i64 48
  %231 = load double, ptr %230, align 16, !tbaa !52, !noalias !143
  %232 = tail call noundef double @llvm.fma.f64(double %207, double %229, double %231)
  %233 = getelementptr inbounds nuw i8, ptr %213, i64 72
  %234 = load double, ptr %233, align 8, !tbaa !52, !noalias !143
  %235 = getelementptr inbounds nuw i8, ptr %213, i64 64
  %236 = load double, ptr %235, align 16, !tbaa !52, !noalias !143
  %237 = tail call noundef double @llvm.fma.f64(double %207, double %234, double %236)
  %238 = getelementptr inbounds nuw i8, ptr %213, i64 88
  %239 = load double, ptr %238, align 8, !tbaa !52, !noalias !143
  %240 = getelementptr inbounds nuw i8, ptr %213, i64 80
  %241 = load double, ptr %240, align 16, !tbaa !52, !noalias !143
  %242 = tail call noundef double @llvm.fma.f64(double %207, double %239, double %241)
  %243 = fmul double %210, %210
  %244 = tail call noundef double @llvm.fma.f64(double %210, double %232, double %227)
  %245 = tail call noundef double @llvm.fma.f64(double %210, double %242, double %237)
  %246 = load double, ptr %213, align 16, !tbaa !52, !noalias !143
  %247 = fadd double %218, %246
  %248 = fsub double %247, %246
  %249 = fsub double %218, %248
  %250 = tail call noundef double @llvm.fma.f64(double %243, double %245, double %244)
  %251 = getelementptr inbounds nuw i8, ptr %213, i64 8
  %252 = load double, ptr %251, align 8, !tbaa !52, !noalias !143
  %253 = fadd double %222, %252
  %254 = fadd double %253, %249
  %255 = tail call noundef double @llvm.fma.f64(double %210, double %250, double %254)
  %256 = fneg double %247
  %257 = fmul double %200, %256
  %258 = tail call noundef double @llvm.fma.f64(double %200, double %247, double %257)
  %259 = tail call noundef double @llvm.fma.f64(double %200, double %255, double %258)
  %260 = tail call noundef double @llvm.fma.f64(double %201, double %247, double %259)
  %261 = fadd double %257, 0x3FF921FB54442D18
  %262 = fadd double %261, 0xBFF921FB54442D18
  %263 = fsub double %257, %262
  %264 = fsub double 0x3C91A62633145C07, %260
  %265 = fadd double %263, %264
  %266 = tail call noundef double @llvm.fma.f64(double %265, double %184, double %211)
  %267 = tail call noundef double @llvm.fma.f64(double %261, double %184, double %266)
  %268 = fneg double %211
  %269 = tail call noundef double @llvm.fma.f64(double %265, double %184, double %268)
  %270 = tail call noundef double @llvm.fma.f64(double %261, double %184, double %269)
  %271 = fcmp oeq double %267, %270
  br i1 %271, label %394, label %272

272:                                              ; preds = %195
  %273 = fmul double %196, 6.400000e+01
  %274 = tail call noundef double @llvm.roundeven.f64(double %273)
  %275 = fptoui double %274 to i32
  %276 = tail call noundef double @llvm.fma.f64(double %198, double %201, double %199)
  %277 = fdiv double %276, %197
  %278 = fmul double %199, -2.500000e-01
  %279 = fdiv double %278, %196
  %280 = tail call noundef double @llvm.fma.f64(double %201, double %279, double %277)
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #36
  %281 = getelementptr inbounds nuw i8, ptr %9, i64 4
  %282 = bitcast double %200 to i64
  %283 = lshr i64 %282, 63
  %284 = trunc nuw nsw i64 %283 to i8
  store i8 %284, ptr %9, align 8, !tbaa !55
  %285 = lshr i64 %282, 52
  %286 = trunc nuw nsw i64 %285 to i32
  %287 = and i32 %286, 2047
  %288 = fcmp oeq double %200, 0.000000e+00
  %289 = icmp eq i32 %287, 0
  %290 = add nsw i32 %287, -1075
  %291 = select i1 %289, i32 -1074, i32 %290
  %292 = select i1 %288, i32 -52, i32 %291
  store i32 %292, ptr %281, align 4, !tbaa !65
  %293 = and i64 %282, 9218868437227405312
  %294 = icmp eq i64 %293, 0
  %295 = and i64 %282, 4503599627370495
  %296 = or disjoint i64 %295, 4503599627370496
  %297 = select i1 %294, i64 %295, i64 %296
  %298 = icmp eq i64 %297, 0
  br i1 %298, label %304, label %299

299:                                              ; preds = %272
  %300 = tail call range(i64 0, 65) i64 @llvm.ctlz.i64(i64 %297, i1 true)
  %301 = trunc nuw nsw i64 %300 to i32
  %reass.sub = sub nsw i32 %292, %301
  %302 = add nsw i32 %reass.sub, -64
  store i32 %302, ptr %281, align 4, !tbaa !65
  %303 = shl i64 %297, %300
  br label %304

304:                                              ; preds = %299, %272
  %305 = phi i64 [ %303, %299 ], [ 0, %272 ]
  %306 = getelementptr inbounds nuw i8, ptr %9, i64 16
  %307 = getelementptr inbounds nuw i8, ptr %9, i64 8
  store i64 0, ptr %307, align 8
  store i64 %305, ptr %306, align 8, !tbaa !58
  %308 = getelementptr inbounds nuw i8, ptr %11, i64 4
  %309 = bitcast double %201 to i64
  %310 = lshr i64 %309, 63
  %311 = trunc nuw nsw i64 %310 to i8
  store i8 %311, ptr %11, align 8, !tbaa !55
  %312 = lshr i64 %309, 52
  %313 = trunc nuw nsw i64 %312 to i32
  %314 = and i32 %313, 2047
  %315 = fcmp oeq double %201, 0.000000e+00
  %316 = icmp eq i32 %314, 0
  %317 = add nsw i32 %314, -1075
  %318 = select i1 %316, i32 -1074, i32 %317
  %319 = select i1 %315, i32 -52, i32 %318
  store i32 %319, ptr %308, align 4, !tbaa !65
  %320 = and i64 %309, 9218868437227405312
  %321 = icmp eq i64 %320, 0
  %322 = and i64 %309, 4503599627370495
  %323 = or disjoint i64 %322, 4503599627370496
  %324 = select i1 %321, i64 %322, i64 %323
  %325 = icmp eq i64 %324, 0
  br i1 %325, label %331, label %326

326:                                              ; preds = %304
  %327 = tail call range(i64 0, 65) i64 @llvm.ctlz.i64(i64 %324, i1 true)
  %328 = trunc nuw nsw i64 %327 to i32
  %reass.sub14 = sub nsw i32 %319, %328
  %329 = add nsw i32 %reass.sub14, -64
  store i32 %329, ptr %308, align 4, !tbaa !65
  %330 = shl i64 %324, %327
  br label %331

331:                                              ; preds = %326, %304
  %332 = phi i64 [ %330, %326 ], [ 0, %304 ]
  %333 = getelementptr inbounds nuw i8, ptr %11, i64 16
  %334 = getelementptr inbounds nuw i8, ptr %11, i64 8
  store i64 0, ptr %334, align 8
  store i64 %332, ptr %333, align 8, !tbaa !58
  %335 = getelementptr inbounds nuw i8, ptr %12, i64 4
  %336 = bitcast double %280 to i64
  %337 = lshr i64 %336, 63
  %338 = trunc nuw nsw i64 %337 to i8
  store i8 %338, ptr %12, align 8, !tbaa !55
  %339 = lshr i64 %336, 52
  %340 = trunc nuw nsw i64 %339 to i32
  %341 = and i32 %340, 2047
  %342 = fcmp oeq double %280, 0.000000e+00
  %343 = icmp eq i32 %341, 0
  %344 = add nsw i32 %341, -1075
  %345 = select i1 %343, i32 -1074, i32 %344
  %346 = select i1 %342, i32 -52, i32 %345
  store i32 %346, ptr %335, align 4, !tbaa !65
  %347 = and i64 %336, 9218868437227405312
  %348 = icmp eq i64 %347, 0
  %349 = and i64 %336, 4503599627370495
  %350 = or disjoint i64 %349, 4503599627370496
  %351 = select i1 %348, i64 %349, i64 %350
  %352 = icmp eq i64 %351, 0
  br i1 %352, label %358, label %353

353:                                              ; preds = %331
  %354 = tail call range(i64 0, 65) i64 @llvm.ctlz.i64(i64 %351, i1 true)
  %355 = trunc nuw nsw i64 %354 to i32
  %reass.sub15 = sub nsw i32 %346, %355
  %356 = add nsw i32 %reass.sub15, -64
  store i32 %356, ptr %335, align 4, !tbaa !65
  %357 = shl i64 %351, %354
  br label %358

358:                                              ; preds = %353, %331
  %359 = phi i64 [ %357, %353 ], [ 0, %331 ]
  %360 = getelementptr inbounds nuw i8, ptr %12, i64 16
  %361 = getelementptr inbounds nuw i8, ptr %12, i64 8
  store i64 0, ptr %361, align 8
  store i64 %359, ptr %360, align 8, !tbaa !58
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %10, ptr dead_on_return noundef nonnull %11, ptr dead_on_return noundef nonnull %12)
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %8, ptr dead_on_return noundef nonnull %9, ptr dead_on_return noundef nonnull %10)
  store i8 1, ptr %8, align 8, !tbaa !55
  call void @llvm.lifetime.start.p0(ptr nonnull %13) #36
  %362 = uitofp i32 %275 to double
  %363 = tail call noundef double @llvm.fma.f64(double %362, double -1.562500e-02, double %196)
  %364 = getelementptr inbounds nuw i8, ptr %13, i64 4
  %365 = bitcast double %363 to i64
  %366 = lshr i64 %365, 63
  %367 = trunc nuw nsw i64 %366 to i8
  store i8 %367, ptr %13, align 8, !tbaa !55
  %368 = lshr i64 %365, 52
  %369 = trunc nuw nsw i64 %368 to i32
  %370 = and i32 %369, 2047
  %371 = fcmp oeq double %363, 0.000000e+00
  %372 = icmp eq i32 %370, 0
  %373 = add nsw i32 %370, -1075
  %374 = select i1 %372, i32 -1074, i32 %373
  %375 = select i1 %371, i32 -52, i32 %374
  store i32 %375, ptr %364, align 4, !tbaa !65
  %376 = and i64 %365, 9218868437227405312
  %377 = icmp eq i64 %376, 0
  %378 = and i64 %365, 4503599627370495
  %379 = or disjoint i64 %378, 4503599627370496
  %380 = select i1 %377, i64 %378, i64 %379
  %381 = icmp eq i64 %380, 0
  br i1 %381, label %387, label %382

382:                                              ; preds = %358
  %383 = tail call range(i64 0, 65) i64 @llvm.ctlz.i64(i64 %380, i1 true)
  %384 = trunc nuw nsw i64 %383 to i32
  %reass.sub16 = sub nsw i32 %375, %384
  %385 = add nsw i32 %reass.sub16, -64
  store i32 %385, ptr %364, align 4, !tbaa !65
  %386 = shl i64 %380, %383
  br label %387

387:                                              ; preds = %382, %358
  %388 = phi i64 [ %386, %382 ], [ 0, %358 ]
  %389 = getelementptr inbounds nuw i8, ptr %13, i64 16
  %390 = getelementptr inbounds nuw i8, ptr %13, i64 8
  store i64 0, ptr %390, align 8
  store i64 %388, ptr %389, align 8, !tbaa !58
  call void @llvm.lifetime.start.p0(ptr nonnull %14) #36
  call fastcc void @_ZN13bucle_libm_rt13asin_internalL9asin_evalERKNS_6fputil11DyadicFloatILy128EEEj(ptr dead_on_unwind writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %14, ptr noundef nonnull align 8 dereferenceable(24) %13, i32 noundef %275)
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %17, ptr noundef nonnull align 8 dereferenceable(24) %8, ptr noundef nonnull align 8 dereferenceable(24) %14)
  call void @llvm.lifetime.start.p0(ptr nonnull %15) #36
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %16, ptr noundef nonnull align 8 dereferenceable(24) @_ZN13bucle_libm_rt13asin_internalL16PI_OVER_TWO_F128E, i64 24, i1 false), !tbaa.struct !57
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %15, ptr dead_on_return noundef nonnull %16, ptr dead_on_return noundef nonnull %17)
  br i1 %183, label %391, label %392

391:                                              ; preds = %387
  store i8 1, ptr %15, align 8, !tbaa !55
  br label %392

392:                                              ; preds = %391, %387
  %393 = call fastcc noundef double @_ZNK13bucle_libm_rt6fputil11DyadicFloatILy128EE7fast_asIdLb0EvEET_v(ptr noundef nonnull align 8 dereferenceable(24) %15)
  call void @llvm.lifetime.end.p0(ptr nonnull %15) #36
  call void @llvm.lifetime.end.p0(ptr nonnull %14) #36
  call void @llvm.lifetime.end.p0(ptr nonnull %13) #36
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #36
  br label %394

394:                                              ; preds = %25, %27, %176, %188, %191, %195, %392
  %395 = phi double [ %26, %25 ], [ %194, %191 ], [ %190, %188 ], [ %267, %195 ], [ %91, %27 ], [ %180, %176 ], [ %393, %392 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %4)
  call void @llvm.lifetime.end.p0(ptr nonnull %5)
  call void @llvm.lifetime.end.p0(ptr nonnull %9)
  call void @llvm.lifetime.end.p0(ptr nonnull %10)
  call void @llvm.lifetime.end.p0(ptr nonnull %11)
  call void @llvm.lifetime.end.p0(ptr nonnull %12)
  call void @llvm.lifetime.end.p0(ptr nonnull %16)
  call void @llvm.lifetime.end.p0(ptr nonnull %17)
  ret double %395
}

; Function Attrs: inlinehint mustprogress nofree norecurse nosync nounwind willreturn memory(read, argmem: readwrite, inaccessiblemem: write, target_mem0: none, target_mem1: none) uwtable
define internal fastcc void @_ZN13bucle_libm_rt13asin_internalL9asin_evalERKNS_6fputil11DyadicFloatILy128EEEj(ptr dead_on_unwind noalias nonnull writable writeonly sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 captures(none) initializes((0, 1), (4, 24)) %0, ptr noundef nonnull readonly align 8 captures(none) dereferenceable(24) %1, i32 noundef %2) unnamed_addr #18 {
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
  %23 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %24 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %25 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %26 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %27 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %28 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %29 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %30 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %31 = zext i32 %2 to i64
  %32 = getelementptr inbounds nuw [16 x %"struct.bucle_libm_rt::fputil::DyadicFloat"], ptr @_ZN13bucle_libm_rt13asin_internalL16ASIN_COEFFS_F128E, i64 %31
  %33 = getelementptr inbounds nuw i8, ptr %32, i64 24
  %34 = getelementptr inbounds nuw i8, ptr %32, i64 48
  %35 = getelementptr inbounds nuw i8, ptr %32, i64 72
  %36 = getelementptr inbounds nuw i8, ptr %32, i64 96
  %37 = getelementptr inbounds nuw i8, ptr %32, i64 120
  %38 = getelementptr inbounds nuw i8, ptr %32, i64 144
  %39 = getelementptr inbounds nuw i8, ptr %32, i64 168
  %40 = getelementptr inbounds nuw i8, ptr %32, i64 192
  %41 = getelementptr inbounds nuw i8, ptr %32, i64 216
  %42 = getelementptr inbounds nuw i8, ptr %32, i64 240
  %43 = getelementptr inbounds nuw i8, ptr %32, i64 264
  %44 = getelementptr inbounds nuw i8, ptr %32, i64 288
  %45 = getelementptr inbounds nuw i8, ptr %32, i64 312
  %46 = getelementptr inbounds nuw i8, ptr %32, i64 336
  %47 = getelementptr inbounds nuw i8, ptr %32, i64 360
  call void @llvm.lifetime.start.p0(ptr nonnull %30) #36, !noalias !146
  call void @llvm.lifetime.start.p0(ptr nonnull %29) #36, !noalias !149
  call void @llvm.lifetime.start.p0(ptr nonnull %28) #36, !noalias !152
  call void @llvm.lifetime.start.p0(ptr nonnull %27) #36, !noalias !155
  call void @llvm.lifetime.start.p0(ptr nonnull %26) #36, !noalias !158
  call void @llvm.lifetime.start.p0(ptr nonnull %25) #36, !noalias !161
  call void @llvm.lifetime.start.p0(ptr nonnull %24) #36, !noalias !164
  call void @llvm.lifetime.start.p0(ptr nonnull %23) #36, !noalias !167
  call void @llvm.lifetime.start.p0(ptr nonnull %22) #36, !noalias !170
  call fastcc void @_ZN13bucle_libm_rt6fputilL8polyevalINS0_11DyadicFloatILy128EEEJS3_S3_S3_S3_S3_S3_EEENS_3cpp9enable_ifIXgtstT_Ly8EES6_E4typeERKS6_SA_DpRKT0_(ptr dead_on_unwind writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %22, ptr noundef nonnull align 8 dereferenceable(24) %1, ptr noundef nonnull readonly align 8 dereferenceable(24) %41, ptr noundef nonnull readonly align 8 dereferenceable(24) %42, ptr noundef nonnull readonly align 8 dereferenceable(24) %43, ptr noundef nonnull readonly align 8 dereferenceable(24) %44, ptr noundef nonnull readonly align 8 dereferenceable(24) %45, ptr noundef nonnull readonly align 8 dereferenceable(24) %46, ptr noundef nonnull readonly align 8 dereferenceable(24) %47), !noalias !170
  call void @llvm.lifetime.start.p0(ptr nonnull %20), !noalias !170
  call void @llvm.lifetime.start.p0(ptr nonnull %21), !noalias !170
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %20, ptr noundef nonnull readonly align 16 dereferenceable(24) %40, i64 24, i1 false), !tbaa.struct !57, !noalias !173
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %21, ptr noundef nonnull align 8 dereferenceable(24) %1, ptr noundef nonnull align 8 dereferenceable(24) %22), !noalias !173
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %23, ptr dead_on_return noundef nonnull %20, ptr dead_on_return noundef nonnull %21), !noalias !167
  call void @llvm.lifetime.end.p0(ptr nonnull %20), !noalias !170
  call void @llvm.lifetime.end.p0(ptr nonnull %21), !noalias !170
  call void @llvm.lifetime.end.p0(ptr nonnull %22) #36, !noalias !170
  call void @llvm.lifetime.start.p0(ptr nonnull %18), !noalias !167
  call void @llvm.lifetime.start.p0(ptr nonnull %19), !noalias !167
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %18, ptr noundef nonnull readonly align 8 dereferenceable(24) %39, i64 24, i1 false), !tbaa.struct !57, !noalias !176
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %19, ptr noundef nonnull align 8 dereferenceable(24) %1, ptr noundef nonnull align 8 dereferenceable(24) %23), !noalias !176
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %24, ptr dead_on_return noundef nonnull %18, ptr dead_on_return noundef nonnull %19), !noalias !164
  call void @llvm.lifetime.end.p0(ptr nonnull %18), !noalias !167
  call void @llvm.lifetime.end.p0(ptr nonnull %19), !noalias !167
  call void @llvm.lifetime.end.p0(ptr nonnull %23) #36, !noalias !167
  call void @llvm.lifetime.start.p0(ptr nonnull %16), !noalias !164
  call void @llvm.lifetime.start.p0(ptr nonnull %17), !noalias !164
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %16, ptr noundef nonnull readonly align 16 dereferenceable(24) %38, i64 24, i1 false), !tbaa.struct !57, !noalias !179
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %17, ptr noundef nonnull align 8 dereferenceable(24) %1, ptr noundef nonnull align 8 dereferenceable(24) %24), !noalias !179
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %25, ptr dead_on_return noundef nonnull %16, ptr dead_on_return noundef nonnull %17), !noalias !161
  call void @llvm.lifetime.end.p0(ptr nonnull %16), !noalias !164
  call void @llvm.lifetime.end.p0(ptr nonnull %17), !noalias !164
  call void @llvm.lifetime.end.p0(ptr nonnull %24) #36, !noalias !164
  call void @llvm.lifetime.start.p0(ptr nonnull %14), !noalias !161
  call void @llvm.lifetime.start.p0(ptr nonnull %15), !noalias !161
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %14, ptr noundef nonnull readonly align 8 dereferenceable(24) %37, i64 24, i1 false), !tbaa.struct !57, !noalias !182
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %15, ptr noundef nonnull align 8 dereferenceable(24) %1, ptr noundef nonnull align 8 dereferenceable(24) %25), !noalias !182
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %26, ptr dead_on_return noundef nonnull %14, ptr dead_on_return noundef nonnull %15), !noalias !158
  call void @llvm.lifetime.end.p0(ptr nonnull %14), !noalias !161
  call void @llvm.lifetime.end.p0(ptr nonnull %15), !noalias !161
  call void @llvm.lifetime.end.p0(ptr nonnull %25) #36, !noalias !161
  call void @llvm.lifetime.start.p0(ptr nonnull %12), !noalias !158
  call void @llvm.lifetime.start.p0(ptr nonnull %13), !noalias !158
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %12, ptr noundef nonnull readonly align 16 dereferenceable(24) %36, i64 24, i1 false), !tbaa.struct !57, !noalias !185
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %13, ptr noundef nonnull align 8 dereferenceable(24) %1, ptr noundef nonnull align 8 dereferenceable(24) %26), !noalias !185
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %27, ptr dead_on_return noundef nonnull %12, ptr dead_on_return noundef nonnull %13), !noalias !155
  call void @llvm.lifetime.end.p0(ptr nonnull %12), !noalias !158
  call void @llvm.lifetime.end.p0(ptr nonnull %13), !noalias !158
  call void @llvm.lifetime.end.p0(ptr nonnull %26) #36, !noalias !158
  call void @llvm.lifetime.start.p0(ptr nonnull %10), !noalias !155
  call void @llvm.lifetime.start.p0(ptr nonnull %11), !noalias !155
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %10, ptr noundef nonnull readonly align 8 dereferenceable(24) %35, i64 24, i1 false), !tbaa.struct !57, !noalias !188
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %11, ptr noundef nonnull align 8 dereferenceable(24) %1, ptr noundef nonnull align 8 dereferenceable(24) %27), !noalias !188
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %28, ptr dead_on_return noundef nonnull %10, ptr dead_on_return noundef nonnull %11), !noalias !152
  call void @llvm.lifetime.end.p0(ptr nonnull %10), !noalias !155
  call void @llvm.lifetime.end.p0(ptr nonnull %11), !noalias !155
  call void @llvm.lifetime.end.p0(ptr nonnull %27) #36, !noalias !155
  call void @llvm.lifetime.start.p0(ptr nonnull %8), !noalias !152
  call void @llvm.lifetime.start.p0(ptr nonnull %9), !noalias !152
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %8, ptr noundef nonnull readonly align 16 dereferenceable(24) %34, i64 24, i1 false), !tbaa.struct !57, !noalias !191
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %9, ptr noundef nonnull align 8 dereferenceable(24) %1, ptr noundef nonnull align 8 dereferenceable(24) %28), !noalias !191
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %29, ptr dead_on_return noundef nonnull %8, ptr dead_on_return noundef nonnull %9), !noalias !149
  call void @llvm.lifetime.end.p0(ptr nonnull %8), !noalias !152
  call void @llvm.lifetime.end.p0(ptr nonnull %9), !noalias !152
  call void @llvm.lifetime.end.p0(ptr nonnull %28) #36, !noalias !152
  call void @llvm.lifetime.start.p0(ptr nonnull %6), !noalias !149
  call void @llvm.lifetime.start.p0(ptr nonnull %7), !noalias !149
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %6, ptr noundef nonnull readonly align 8 dereferenceable(24) %33, i64 24, i1 false), !tbaa.struct !57, !noalias !194
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %7, ptr noundef nonnull align 8 dereferenceable(24) %1, ptr noundef nonnull align 8 dereferenceable(24) %29), !noalias !194
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %30, ptr dead_on_return noundef nonnull %6, ptr dead_on_return noundef nonnull %7), !noalias !146
  call void @llvm.lifetime.end.p0(ptr nonnull %6), !noalias !149
  call void @llvm.lifetime.end.p0(ptr nonnull %7), !noalias !149
  call void @llvm.lifetime.end.p0(ptr nonnull %29) #36, !noalias !149
  call void @llvm.lifetime.start.p0(ptr nonnull %4), !noalias !146
  call void @llvm.lifetime.start.p0(ptr nonnull %5), !noalias !146
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %4, ptr noundef nonnull readonly align 16 dereferenceable(24) %32, i64 24, i1 false), !tbaa.struct !57, !noalias !197
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %5, ptr noundef nonnull align 8 dereferenceable(24) %1, ptr noundef nonnull align 8 dereferenceable(24) %30), !noalias !197
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %0, ptr dead_on_return noundef nonnull %4, ptr dead_on_return noundef nonnull %5)
  call void @llvm.lifetime.end.p0(ptr nonnull %4), !noalias !146
  call void @llvm.lifetime.end.p0(ptr nonnull %5), !noalias !146
  call void @llvm.lifetime.end.p0(ptr nonnull %30) #36, !noalias !146
  ret void
}

; Function Attrs: mustprogress nofree noinline norecurse nounwind memory(read, inaccessiblemem: readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local double @bucle_libm_acos(double noundef %0) local_unnamed_addr #15 {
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
  call void @llvm.lifetime.start.p0(ptr nonnull %4)
  call void @llvm.lifetime.start.p0(ptr nonnull %5)
  call void @llvm.lifetime.start.p0(ptr nonnull %8)
  call void @llvm.lifetime.start.p0(ptr nonnull %9)
  call void @llvm.lifetime.start.p0(ptr nonnull %11)
  call void @llvm.lifetime.start.p0(ptr nonnull %12)
  call void @llvm.lifetime.start.p0(ptr nonnull %13)
  call void @llvm.lifetime.start.p0(ptr nonnull %14)
  call void @llvm.lifetime.start.p0(ptr nonnull %18)
  call void @llvm.lifetime.start.p0(ptr nonnull %19)
  %20 = bitcast double %0 to i64
  %21 = lshr i64 %20, 52
  %22 = trunc nuw nsw i64 %21 to i16
  %23 = and i16 %22, 2047
  %24 = icmp samesign ult i16 %23, 1022
  br i1 %24, label %25, label %192

25:                                               ; preds = %1
  %26 = icmp samesign ult i16 %23, 968
  br i1 %26, label %27, label %31

27:                                               ; preds = %25
  %28 = tail call double @llvm.fabs.f64(double %0)
  %29 = fadd double %28, 0x35F0000000000000
  %30 = fadd double %29, 0x3FF921FB54442D18
  br label %411

31:                                               ; preds = %25
  %32 = fmul double %0, %0
  %33 = fneg double %32
  %34 = tail call noundef double @llvm.fma.f64(double %0, double %0, double %33)
  %35 = tail call double @llvm.fabs.f64(double %0)
  %36 = fmul double %35, 0x3CC0000000000000
  %37 = fmul double %32, 3.200000e+01
  %38 = tail call noundef double @llvm.roundeven.f64(double %37)
  %39 = fptoui double %38 to i32
  %40 = tail call noundef double @llvm.fma.f64(double %38, double -3.125000e-02, double %32)
  %41 = fadd double %34, %40
  %42 = fsub double %40, %41
  %43 = fadd double %34, %42
  %44 = fmul double %41, %41
  %45 = tail call noundef double @llvm.fma.f64(double %36, double %44, double 0x3990000000000000)
  %46 = zext i32 %39 to i64
  %47 = getelementptr inbounds nuw [12 x double], ptr @_ZN13bucle_libm_rt13asin_internalL11ASIN_COEFFSE, i64 %46
  %48 = getelementptr inbounds nuw i8, ptr %47, i64 24
  %49 = load double, ptr %48, align 8, !tbaa !52, !noalias !200
  %50 = getelementptr inbounds nuw i8, ptr %47, i64 16
  %51 = load double, ptr %50, align 16, !tbaa !52, !noalias !200
  %52 = fmul double %41, %51
  %53 = fneg double %52
  %54 = tail call noundef double @llvm.fma.f64(double %41, double %51, double %53)
  %55 = tail call noundef double @llvm.fma.f64(double %41, double %49, double %54)
  %56 = tail call noundef double @llvm.fma.f64(double %43, double %51, double %55)
  %57 = getelementptr inbounds nuw i8, ptr %47, i64 40
  %58 = load double, ptr %57, align 8, !tbaa !52, !noalias !200
  %59 = getelementptr inbounds nuw i8, ptr %47, i64 32
  %60 = load double, ptr %59, align 16, !tbaa !52, !noalias !200
  %61 = tail call noundef double @llvm.fma.f64(double %41, double %58, double %60)
  %62 = getelementptr inbounds nuw i8, ptr %47, i64 56
  %63 = load double, ptr %62, align 8, !tbaa !52, !noalias !200
  %64 = getelementptr inbounds nuw i8, ptr %47, i64 48
  %65 = load double, ptr %64, align 16, !tbaa !52, !noalias !200
  %66 = tail call noundef double @llvm.fma.f64(double %41, double %63, double %65)
  %67 = getelementptr inbounds nuw i8, ptr %47, i64 72
  %68 = load double, ptr %67, align 8, !tbaa !52, !noalias !200
  %69 = getelementptr inbounds nuw i8, ptr %47, i64 64
  %70 = load double, ptr %69, align 16, !tbaa !52, !noalias !200
  %71 = tail call noundef double @llvm.fma.f64(double %41, double %68, double %70)
  %72 = getelementptr inbounds nuw i8, ptr %47, i64 88
  %73 = load double, ptr %72, align 8, !tbaa !52, !noalias !200
  %74 = getelementptr inbounds nuw i8, ptr %47, i64 80
  %75 = load double, ptr %74, align 16, !tbaa !52, !noalias !200
  %76 = tail call noundef double @llvm.fma.f64(double %41, double %73, double %75)
  %77 = fmul double %44, %44
  %78 = tail call noundef double @llvm.fma.f64(double %44, double %66, double %61)
  %79 = tail call noundef double @llvm.fma.f64(double %44, double %76, double %71)
  %80 = load double, ptr %47, align 16, !tbaa !52, !noalias !200
  %81 = fadd double %52, %80
  %82 = fsub double %81, %80
  %83 = fsub double %52, %82
  %84 = tail call noundef double @llvm.fma.f64(double %77, double %79, double %78)
  %85 = getelementptr inbounds nuw i8, ptr %47, i64 8
  %86 = load double, ptr %85, align 8, !tbaa !52, !noalias !200
  %87 = fadd double %56, %86
  %88 = fadd double %87, %83
  %89 = tail call noundef double @llvm.fma.f64(double %44, double %84, double %88)
  %90 = fmul double %0, %81
  %91 = fneg double %90
  %92 = tail call noundef double @llvm.fma.f64(double %0, double %81, double %91)
  %93 = fneg double %0
  %94 = tail call noundef double @llvm.fma.f64(double %93, double %81, double 0x3FF921FB54442D18)
  %95 = fsub double 0x3FF921FB54442D18, %94
  %96 = fsub double %95, %90
  %97 = fsub double %96, %92
  %98 = fadd double %97, 0x3C91A62633145C07
  %99 = tail call noundef double @llvm.fma.f64(double %93, double %89, double %98)
  %100 = fadd double %45, %99
  %101 = fadd double %94, %100
  %102 = fsub double %99, %45
  %103 = fadd double %94, %102
  %104 = fcmp oeq double %101, %103
  br i1 %104, label %411, label %105

105:                                              ; preds = %31
  %106 = fmul double %32, 6.400000e+01
  %107 = tail call noundef double @llvm.roundeven.f64(double %106)
  %108 = fptoui double %107 to i32
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #36
  %109 = getelementptr inbounds nuw i8, ptr %2, i64 4
  %110 = lshr i64 %20, 63
  %111 = trunc nuw nsw i64 %110 to i8
  store i8 %111, ptr %2, align 8, !tbaa !55
  %112 = trunc nuw nsw i64 %21 to i32
  %113 = and i32 %112, 2047
  %114 = fcmp oeq double %0, 0.000000e+00
  %115 = icmp eq i32 %113, 0
  %116 = add nsw i32 %113, -1075
  %117 = select i1 %115, i32 -1074, i32 %116
  %118 = select i1 %114, i32 -52, i32 %117
  store i32 %118, ptr %109, align 4, !tbaa !65
  %119 = and i64 %20, 9218868437227405312
  %120 = icmp eq i64 %119, 0
  %121 = and i64 %20, 4503599627370495
  %122 = or disjoint i64 %121, 4503599627370496
  %123 = select i1 %120, i64 %121, i64 %122
  %124 = icmp eq i64 %123, 0
  br i1 %124, label %130, label %125

125:                                              ; preds = %105
  %126 = tail call range(i64 0, 65) i64 @llvm.ctlz.i64(i64 %123, i1 true)
  %127 = trunc nuw nsw i64 %126 to i32
  %reass.sub17 = sub nsw i32 %118, %127
  %128 = add nsw i32 %reass.sub17, -64
  store i32 %128, ptr %109, align 4, !tbaa !65
  %129 = shl i64 %123, %126
  br label %130

130:                                              ; preds = %125, %105
  %131 = phi i64 [ %129, %125 ], [ 0, %105 ]
  %132 = getelementptr inbounds nuw i8, ptr %2, i64 16
  %133 = getelementptr inbounds nuw i8, ptr %2, i64 8
  store i64 0, ptr %133, align 8
  store i64 %131, ptr %132, align 8, !tbaa !58
  %134 = uitofp i32 %108 to double
  %135 = tail call noundef double @llvm.fma.f64(double %134, double -1.562500e-02, double %32)
  %136 = bitcast double %135 to i64
  %137 = lshr i64 %136, 63
  %138 = trunc nuw nsw i64 %137 to i8
  %139 = lshr i64 %136, 52
  %140 = trunc nuw nsw i64 %139 to i32
  %141 = and i32 %140, 2047
  %142 = fcmp oeq double %135, 0.000000e+00
  %143 = icmp eq i32 %141, 0
  %144 = add nsw i32 %141, -1075
  %145 = select i1 %143, i32 -1074, i32 %144
  %146 = select i1 %142, i32 -52, i32 %145
  %147 = and i64 %136, 9218868437227405312
  %148 = icmp eq i64 %147, 0
  %149 = and i64 %136, 4503599627370495
  %150 = or disjoint i64 %149, 4503599627370496
  %151 = select i1 %148, i64 %149, i64 %150
  %152 = icmp eq i64 %151, 0
  %153 = tail call range(i64 0, 65) i64 @llvm.ctlz.i64(i64 %151, i1 true)
  %154 = trunc nuw nsw i64 %153 to i32
  %155 = or disjoint i32 %154, 64
  %156 = shl i64 %151, %153
  %157 = select i1 %152, i32 0, i32 %155
  %158 = sub nsw i32 %146, %157
  %159 = select i1 %152, i64 0, i64 %156
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #36
  store i8 %138, ptr %4, align 8, !tbaa !55
  %160 = getelementptr inbounds nuw i8, ptr %4, i64 4
  store i32 %158, ptr %160, align 4, !tbaa !29
  %161 = getelementptr inbounds nuw i8, ptr %4, i64 8
  store i64 0, ptr %161, align 8
  %162 = getelementptr inbounds nuw i8, ptr %4, i64 16
  store i64 %159, ptr %162, align 8, !tbaa !58
  %163 = getelementptr inbounds nuw i8, ptr %5, i64 4
  %164 = bitcast double %34 to i64
  %165 = lshr i64 %164, 63
  %166 = trunc nuw nsw i64 %165 to i8
  store i8 %166, ptr %5, align 8, !tbaa !55
  %167 = lshr i64 %164, 52
  %168 = trunc nuw nsw i64 %167 to i32
  %169 = and i32 %168, 2047
  %170 = fcmp oeq double %34, 0.000000e+00
  %171 = icmp eq i32 %169, 0
  %172 = add nsw i32 %169, -1075
  %173 = select i1 %171, i32 -1074, i32 %172
  %174 = select i1 %170, i32 -52, i32 %173
  store i32 %174, ptr %163, align 4, !tbaa !65
  %175 = and i64 %164, 9218868437227405312
  %176 = icmp eq i64 %175, 0
  %177 = and i64 %164, 4503599627370495
  %178 = or disjoint i64 %177, 4503599627370496
  %179 = select i1 %176, i64 %177, i64 %178
  %180 = icmp eq i64 %179, 0
  br i1 %180, label %186, label %181

181:                                              ; preds = %130
  %182 = tail call range(i64 0, 65) i64 @llvm.ctlz.i64(i64 %179, i1 true)
  %183 = trunc nuw nsw i64 %182 to i32
  %reass.sub18 = sub nsw i32 %174, %183
  %184 = add nsw i32 %reass.sub18, -64
  store i32 %184, ptr %163, align 4, !tbaa !65
  %185 = shl i64 %179, %182
  br label %186

186:                                              ; preds = %181, %130
  %187 = phi i64 [ %185, %181 ], [ 0, %130 ]
  %188 = getelementptr inbounds nuw i8, ptr %5, i64 16
  %189 = getelementptr inbounds nuw i8, ptr %5, i64 8
  store i64 0, ptr %189, align 8
  store i64 %187, ptr %188, align 8, !tbaa !58
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %3, ptr dead_on_return noundef nonnull %4, ptr dead_on_return noundef nonnull %5)
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #36
  call fastcc void @_ZN13bucle_libm_rt13asin_internalL9asin_evalERKNS_6fputil11DyadicFloatILy128EEEj(ptr dead_on_unwind writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %6, ptr noundef nonnull align 8 dereferenceable(24) %3, i32 noundef %108)
  %190 = xor i8 %111, 1
  store i8 %190, ptr %2, align 8, !tbaa !55
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #36
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %8, ptr noundef nonnull align 8 dereferenceable(24) @_ZN13bucle_libm_rt13asin_internalL16PI_OVER_TWO_F128E, i64 24, i1 false), !tbaa.struct !57
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %9, ptr noundef nonnull align 8 dereferenceable(24) %2, ptr noundef nonnull align 8 dereferenceable(24) %6)
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %7, ptr dead_on_return noundef nonnull %8, ptr dead_on_return noundef nonnull %9)
  %191 = call fastcc noundef double @_ZNK13bucle_libm_rt6fputil11DyadicFloatILy128EE7fast_asIdLb0EvEET_v(ptr noundef nonnull align 8 dereferenceable(24) %7)
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #36
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #36
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #36
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #36
  br label %411

192:                                              ; preds = %1
  %193 = tail call double @llvm.fabs.f64(double %0)
  %194 = icmp slt i64 %20, 0
  %195 = icmp eq i16 %23, 1022
  br i1 %195, label %206, label %196

196:                                              ; preds = %192
  %197 = fcmp oeq double %193, 1.000000e+00
  br i1 %197, label %198, label %202

198:                                              ; preds = %196
  %199 = fcmp oeq double %0, 1.000000e+00
  br i1 %199, label %411, label %200

200:                                              ; preds = %198
  %201 = select i1 %194, double 0x400921FB54442D18, double 0xC00921FB54442D18
  br label %411

202:                                              ; preds = %196
  %203 = and i64 %20, 9221120237041090560
  %204 = icmp eq i64 %203, 9221120237041090560
  %205 = select i1 %204, double %0, double 0x7FF8000000000000
  br label %411

206:                                              ; preds = %192
  %207 = tail call noundef double @llvm.fma.f64(double %193, double -5.000000e-01, double 5.000000e-01)
  %208 = tail call noundef double @llvm.sqrt.f64(double %207)
  %209 = fneg double %208
  %210 = tail call noundef double @llvm.fma.f64(double %208, double %209, double %207)
  %211 = fmul double %208, 2.000000e+00
  %212 = fdiv double %210, %208
  %213 = fmul double %211, 0x3CC0000000000000
  %214 = fmul double %207, 3.200000e+01
  %215 = tail call noundef double @llvm.roundeven.f64(double %214)
  %216 = fptoui double %215 to i32
  %217 = tail call noundef double @llvm.fma.f64(double %215, double -3.125000e-02, double %207)
  %218 = fadd double %217, 0.000000e+00
  %219 = fsub double %217, %218
  %220 = fadd double %219, 0.000000e+00
  %221 = fmul double %218, %218
  %222 = tail call noundef double @llvm.fma.f64(double %213, double %221, double 0x3990000000000000)
  %223 = zext i32 %216 to i64
  %224 = getelementptr inbounds nuw [12 x double], ptr @_ZN13bucle_libm_rt13asin_internalL11ASIN_COEFFSE, i64 %223
  %225 = getelementptr inbounds nuw i8, ptr %224, i64 24
  %226 = load double, ptr %225, align 8, !tbaa !52, !noalias !203
  %227 = getelementptr inbounds nuw i8, ptr %224, i64 16
  %228 = load double, ptr %227, align 16, !tbaa !52, !noalias !203
  %229 = fmul double %218, %228
  %230 = fneg double %229
  %231 = tail call noundef double @llvm.fma.f64(double %218, double %228, double %230)
  %232 = tail call noundef double @llvm.fma.f64(double %218, double %226, double %231)
  %233 = tail call noundef double @llvm.fma.f64(double %220, double %228, double %232)
  %234 = getelementptr inbounds nuw i8, ptr %224, i64 40
  %235 = load double, ptr %234, align 8, !tbaa !52, !noalias !203
  %236 = getelementptr inbounds nuw i8, ptr %224, i64 32
  %237 = load double, ptr %236, align 16, !tbaa !52, !noalias !203
  %238 = tail call noundef double @llvm.fma.f64(double %218, double %235, double %237)
  %239 = getelementptr inbounds nuw i8, ptr %224, i64 56
  %240 = load double, ptr %239, align 8, !tbaa !52, !noalias !203
  %241 = getelementptr inbounds nuw i8, ptr %224, i64 48
  %242 = load double, ptr %241, align 16, !tbaa !52, !noalias !203
  %243 = tail call noundef double @llvm.fma.f64(double %218, double %240, double %242)
  %244 = getelementptr inbounds nuw i8, ptr %224, i64 72
  %245 = load double, ptr %244, align 8, !tbaa !52, !noalias !203
  %246 = getelementptr inbounds nuw i8, ptr %224, i64 64
  %247 = load double, ptr %246, align 16, !tbaa !52, !noalias !203
  %248 = tail call noundef double @llvm.fma.f64(double %218, double %245, double %247)
  %249 = getelementptr inbounds nuw i8, ptr %224, i64 88
  %250 = load double, ptr %249, align 8, !tbaa !52, !noalias !203
  %251 = getelementptr inbounds nuw i8, ptr %224, i64 80
  %252 = load double, ptr %251, align 16, !tbaa !52, !noalias !203
  %253 = tail call noundef double @llvm.fma.f64(double %218, double %250, double %252)
  %254 = fmul double %221, %221
  %255 = tail call noundef double @llvm.fma.f64(double %221, double %243, double %238)
  %256 = tail call noundef double @llvm.fma.f64(double %221, double %253, double %248)
  %257 = load double, ptr %224, align 16, !tbaa !52, !noalias !203
  %258 = fadd double %229, %257
  %259 = fsub double %258, %257
  %260 = fsub double %229, %259
  %261 = tail call noundef double @llvm.fma.f64(double %254, double %256, double %255)
  %262 = getelementptr inbounds nuw i8, ptr %224, i64 8
  %263 = load double, ptr %262, align 8, !tbaa !52, !noalias !203
  %264 = fadd double %233, %263
  %265 = fadd double %264, %260
  %266 = tail call noundef double @llvm.fma.f64(double %221, double %261, double %265)
  %267 = fmul double %211, %258
  %268 = fneg double %267
  %269 = tail call noundef double @llvm.fma.f64(double %211, double %258, double %268)
  %270 = tail call noundef double @llvm.fma.f64(double %211, double %266, double %269)
  %271 = tail call noundef double @llvm.fma.f64(double %212, double %258, double %270)
  %272 = icmp sgt i64 %20, -1
  br i1 %272, label %279, label %273

273:                                              ; preds = %206
  %274 = fsub double 0x400921FB54442D18, %267
  %275 = fadd double %274, 0xC00921FB54442D18
  %276 = fsub double %268, %275
  %277 = fsub double 0x3CA1A62633145C07, %271
  %278 = fadd double %276, %277
  br label %279

279:                                              ; preds = %273, %206
  %280 = phi double [ %278, %273 ], [ %271, %206 ]
  %281 = phi double [ %274, %273 ], [ %267, %206 ]
  %282 = fadd double %222, %280
  %283 = fadd double %281, %282
  %284 = fsub double %280, %222
  %285 = fadd double %281, %284
  %286 = fcmp oeq double %283, %285
  br i1 %286, label %411, label %287

287:                                              ; preds = %279
  %288 = fmul double %207, 6.400000e+01
  %289 = tail call noundef double @llvm.roundeven.f64(double %288)
  %290 = fptoui double %289 to i32
  %291 = tail call noundef double @llvm.fma.f64(double %209, double %212, double %210)
  %292 = fdiv double %291, %208
  %293 = fmul double %210, -2.500000e-01
  %294 = fdiv double %293, %207
  %295 = tail call noundef double @llvm.fma.f64(double %212, double %294, double %292)
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #36
  %296 = getelementptr inbounds nuw i8, ptr %11, i64 4
  %297 = bitcast double %211 to i64
  %298 = lshr i64 %297, 63
  %299 = trunc nuw nsw i64 %298 to i8
  store i8 %299, ptr %11, align 8, !tbaa !55
  %300 = lshr i64 %297, 52
  %301 = trunc nuw nsw i64 %300 to i32
  %302 = and i32 %301, 2047
  %303 = fcmp oeq double %211, 0.000000e+00
  %304 = icmp eq i32 %302, 0
  %305 = add nsw i32 %302, -1075
  %306 = select i1 %304, i32 -1074, i32 %305
  %307 = select i1 %303, i32 -52, i32 %306
  store i32 %307, ptr %296, align 4, !tbaa !65
  %308 = and i64 %297, 9218868437227405312
  %309 = icmp eq i64 %308, 0
  %310 = and i64 %297, 4503599627370495
  %311 = or disjoint i64 %310, 4503599627370496
  %312 = select i1 %309, i64 %310, i64 %311
  %313 = icmp eq i64 %312, 0
  br i1 %313, label %319, label %314

314:                                              ; preds = %287
  %315 = tail call range(i64 0, 65) i64 @llvm.ctlz.i64(i64 %312, i1 true)
  %316 = trunc nuw nsw i64 %315 to i32
  %reass.sub = sub nsw i32 %307, %316
  %317 = add nsw i32 %reass.sub, -64
  store i32 %317, ptr %296, align 4, !tbaa !65
  %318 = shl i64 %312, %315
  br label %319

319:                                              ; preds = %314, %287
  %320 = phi i64 [ %318, %314 ], [ 0, %287 ]
  %321 = getelementptr inbounds nuw i8, ptr %11, i64 16
  %322 = getelementptr inbounds nuw i8, ptr %11, i64 8
  store i64 0, ptr %322, align 8
  store i64 %320, ptr %321, align 8, !tbaa !58
  %323 = getelementptr inbounds nuw i8, ptr %13, i64 4
  %324 = bitcast double %212 to i64
  %325 = lshr i64 %324, 63
  %326 = trunc nuw nsw i64 %325 to i8
  store i8 %326, ptr %13, align 8, !tbaa !55
  %327 = lshr i64 %324, 52
  %328 = trunc nuw nsw i64 %327 to i32
  %329 = and i32 %328, 2047
  %330 = fcmp oeq double %212, 0.000000e+00
  %331 = icmp eq i32 %329, 0
  %332 = add nsw i32 %329, -1075
  %333 = select i1 %331, i32 -1074, i32 %332
  %334 = select i1 %330, i32 -52, i32 %333
  store i32 %334, ptr %323, align 4, !tbaa !65
  %335 = and i64 %324, 9218868437227405312
  %336 = icmp eq i64 %335, 0
  %337 = and i64 %324, 4503599627370495
  %338 = or disjoint i64 %337, 4503599627370496
  %339 = select i1 %336, i64 %337, i64 %338
  %340 = icmp eq i64 %339, 0
  br i1 %340, label %346, label %341

341:                                              ; preds = %319
  %342 = tail call range(i64 0, 65) i64 @llvm.ctlz.i64(i64 %339, i1 true)
  %343 = trunc nuw nsw i64 %342 to i32
  %reass.sub14 = sub nsw i32 %334, %343
  %344 = add nsw i32 %reass.sub14, -64
  store i32 %344, ptr %323, align 4, !tbaa !65
  %345 = shl i64 %339, %342
  br label %346

346:                                              ; preds = %341, %319
  %347 = phi i64 [ %345, %341 ], [ 0, %319 ]
  %348 = getelementptr inbounds nuw i8, ptr %13, i64 16
  %349 = getelementptr inbounds nuw i8, ptr %13, i64 8
  store i64 0, ptr %349, align 8
  store i64 %347, ptr %348, align 8, !tbaa !58
  %350 = getelementptr inbounds nuw i8, ptr %14, i64 4
  %351 = bitcast double %295 to i64
  %352 = lshr i64 %351, 63
  %353 = trunc nuw nsw i64 %352 to i8
  store i8 %353, ptr %14, align 8, !tbaa !55
  %354 = lshr i64 %351, 52
  %355 = trunc nuw nsw i64 %354 to i32
  %356 = and i32 %355, 2047
  %357 = fcmp oeq double %295, 0.000000e+00
  %358 = icmp eq i32 %356, 0
  %359 = add nsw i32 %356, -1075
  %360 = select i1 %358, i32 -1074, i32 %359
  %361 = select i1 %357, i32 -52, i32 %360
  store i32 %361, ptr %350, align 4, !tbaa !65
  %362 = and i64 %351, 9218868437227405312
  %363 = icmp eq i64 %362, 0
  %364 = and i64 %351, 4503599627370495
  %365 = or disjoint i64 %364, 4503599627370496
  %366 = select i1 %363, i64 %364, i64 %365
  %367 = icmp eq i64 %366, 0
  br i1 %367, label %373, label %368

368:                                              ; preds = %346
  %369 = tail call range(i64 0, 65) i64 @llvm.ctlz.i64(i64 %366, i1 true)
  %370 = trunc nuw nsw i64 %369 to i32
  %reass.sub15 = sub nsw i32 %361, %370
  %371 = add nsw i32 %reass.sub15, -64
  store i32 %371, ptr %350, align 4, !tbaa !65
  %372 = shl i64 %366, %369
  br label %373

373:                                              ; preds = %368, %346
  %374 = phi i64 [ %372, %368 ], [ 0, %346 ]
  %375 = getelementptr inbounds nuw i8, ptr %14, i64 16
  %376 = getelementptr inbounds nuw i8, ptr %14, i64 8
  store i64 0, ptr %376, align 8
  store i64 %374, ptr %375, align 8, !tbaa !58
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %12, ptr dead_on_return noundef nonnull %13, ptr dead_on_return noundef nonnull %14)
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %10, ptr dead_on_return noundef nonnull %11, ptr dead_on_return noundef nonnull %12)
  %377 = lshr i64 %20, 63
  %378 = trunc nuw nsw i64 %377 to i8
  store i8 %378, ptr %10, align 8, !tbaa !55
  call void @llvm.lifetime.start.p0(ptr nonnull %15) #36
  %379 = uitofp i32 %290 to double
  %380 = tail call noundef double @llvm.fma.f64(double %379, double -1.562500e-02, double %207)
  %381 = getelementptr inbounds nuw i8, ptr %15, i64 4
  %382 = bitcast double %380 to i64
  %383 = lshr i64 %382, 63
  %384 = trunc nuw nsw i64 %383 to i8
  store i8 %384, ptr %15, align 8, !tbaa !55
  %385 = lshr i64 %382, 52
  %386 = trunc nuw nsw i64 %385 to i32
  %387 = and i32 %386, 2047
  %388 = fcmp oeq double %380, 0.000000e+00
  %389 = icmp eq i32 %387, 0
  %390 = add nsw i32 %387, -1075
  %391 = select i1 %389, i32 -1074, i32 %390
  %392 = select i1 %388, i32 -52, i32 %391
  store i32 %392, ptr %381, align 4, !tbaa !65
  %393 = and i64 %382, 9218868437227405312
  %394 = icmp eq i64 %393, 0
  %395 = and i64 %382, 4503599627370495
  %396 = or disjoint i64 %395, 4503599627370496
  %397 = select i1 %394, i64 %395, i64 %396
  %398 = icmp eq i64 %397, 0
  br i1 %398, label %404, label %399

399:                                              ; preds = %373
  %400 = tail call range(i64 0, 65) i64 @llvm.ctlz.i64(i64 %397, i1 true)
  %401 = trunc nuw nsw i64 %400 to i32
  %reass.sub16 = sub nsw i32 %392, %401
  %402 = add nsw i32 %reass.sub16, -64
  store i32 %402, ptr %381, align 4, !tbaa !65
  %403 = shl i64 %397, %400
  br label %404

404:                                              ; preds = %399, %373
  %405 = phi i64 [ %403, %399 ], [ 0, %373 ]
  %406 = getelementptr inbounds nuw i8, ptr %15, i64 16
  %407 = getelementptr inbounds nuw i8, ptr %15, i64 8
  store i64 0, ptr %407, align 8
  store i64 %405, ptr %406, align 8, !tbaa !58
  call void @llvm.lifetime.start.p0(ptr nonnull %16) #36
  call fastcc void @_ZN13bucle_libm_rt13asin_internalL9asin_evalERKNS_6fputil11DyadicFloatILy128EEEj(ptr dead_on_unwind writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %16, ptr noundef nonnull align 8 dereferenceable(24) %15, i32 noundef %290)
  call void @llvm.lifetime.start.p0(ptr nonnull %17) #36
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %17, ptr noundef nonnull align 8 dereferenceable(24) %10, ptr noundef nonnull align 8 dereferenceable(24) %16)
  br i1 %194, label %408, label %409

408:                                              ; preds = %404
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %18, ptr noundef nonnull align 8 dereferenceable(24) @_ZN13bucle_libm_rt13asin_internalL7PI_F128E, i64 24, i1 false), !tbaa.struct !57
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %19, ptr noundef nonnull align 8 dereferenceable(24) %17, i64 24, i1 false), !tbaa.struct !57
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %17, ptr dead_on_return noundef nonnull %18, ptr dead_on_return noundef nonnull %19)
  br label %409

409:                                              ; preds = %408, %404
  %410 = call fastcc noundef double @_ZNK13bucle_libm_rt6fputil11DyadicFloatILy128EE7fast_asIdLb0EvEET_v(ptr noundef nonnull align 8 dereferenceable(24) %17)
  call void @llvm.lifetime.end.p0(ptr nonnull %17) #36
  call void @llvm.lifetime.end.p0(ptr nonnull %16) #36
  call void @llvm.lifetime.end.p0(ptr nonnull %15) #36
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #36
  br label %411

411:                                              ; preds = %27, %31, %186, %198, %200, %202, %279, %409
  %412 = phi double [ %30, %27 ], [ %205, %202 ], [ %283, %279 ], [ 0.000000e+00, %198 ], [ %101, %31 ], [ %201, %200 ], [ %191, %186 ], [ %410, %409 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %4)
  call void @llvm.lifetime.end.p0(ptr nonnull %5)
  call void @llvm.lifetime.end.p0(ptr nonnull %8)
  call void @llvm.lifetime.end.p0(ptr nonnull %9)
  call void @llvm.lifetime.end.p0(ptr nonnull %11)
  call void @llvm.lifetime.end.p0(ptr nonnull %12)
  call void @llvm.lifetime.end.p0(ptr nonnull %13)
  call void @llvm.lifetime.end.p0(ptr nonnull %14)
  call void @llvm.lifetime.end.p0(ptr nonnull %18)
  call void @llvm.lifetime.end.p0(ptr nonnull %19)
  ret double %412
}

; Function Attrs: mustprogress nofree noinline norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local double @bucle_libm_atan(double noundef %0) local_unnamed_addr #23 {
  %2 = bitcast double %0 to i64
  %3 = icmp slt i64 %2, 0
  %4 = tail call double @llvm.fabs.f64(double %0)
  %5 = bitcast double %4 to i64
  %6 = icmp samesign ult i64 %5, 4607182418800017408
  br i1 %6, label %7, label %55

7:                                                ; preds = %1
  %8 = icmp samesign ult i64 %5, 4490088828488384512
  br i1 %8, label %9, label %13

9:                                                ; preds = %7
  %10 = fcmp oeq double %0, 0.000000e+00
  br i1 %10, label %118, label %11

11:                                               ; preds = %9
  %12 = tail call noundef double @llvm.fma.f64(double %0, double 0xBC90000000000000, double %0)
  br label %118

13:                                               ; preds = %7
  %14 = fmul double %4, 6.400000e+01
  %15 = tail call noundef double @llvm.roundeven.f64(double %14)
  %16 = fptoui double %15 to i32
  %17 = fmul double %15, 1.562500e-02
  %18 = fsub double %4, %17
  %19 = tail call noundef double @llvm.fma.f64(double %4, double %17, double 1.000000e+00)
  %20 = fmul double %4, %17
  %21 = fneg double %20
  %22 = tail call noundef double @llvm.fma.f64(double %4, double %17, double %21)
  %23 = fsub double 1.000000e+00, %19
  %24 = fadd double %20, %23
  %25 = fadd double %22, %24
  %26 = fdiv double 1.000000e+00, %19
  %27 = fmul double %18, %26
  %28 = fneg double %27
  %29 = tail call noundef double @llvm.fma.f64(double %19, double %28, double %18)
  %30 = tail call noundef double @llvm.fma.f64(double %25, double %28, double 0.000000e+00)
  %31 = fadd double %29, %30
  %32 = fmul double %26, %31
  %33 = fmul double %27, %27
  %34 = tail call noundef double @llvm.fma.f64(double %33, double 2.000000e-01, double 0xBFD5555555555555)
  %35 = tail call noundef double @llvm.fma.f64(double %33, double 0x3FBC71C71C71C71C, double 0xBFC2492492492492)
  %36 = fmul double %27, %33
  %37 = fmul double %33, %33
  %38 = tail call noundef double @llvm.fma.f64(double %37, double %35, double %34)
  %39 = fsub double %37, %33
  %40 = tail call noundef double @llvm.fma.f64(double %39, double %32, double %32)
  %41 = tail call noundef double @llvm.fma.f64(double %36, double %38, double %40)
  %42 = zext i32 %16 to i64
  %43 = getelementptr inbounds nuw %"struct.bucle_libm_rt::NumberPair", ptr @_ZN13bucle_libm_rt13atan_internalL6ATAN_IE, i64 %42
  %44 = getelementptr inbounds nuw i8, ptr %43, i64 8
  %45 = load double, ptr %44, align 8, !tbaa !206
  %46 = fadd double %27, %45
  %47 = fsub double %46, %45
  %48 = fsub double %27, %47
  %49 = load double, ptr %43, align 16, !tbaa !207
  %50 = fadd double %41, %49
  %51 = fadd double %50, %48
  %52 = fadd double %46, %51
  %53 = fneg double %52
  %54 = select i1 %3, double %53, double %52
  br label %118

55:                                               ; preds = %1
  %56 = icmp samesign ugt i64 %5, 4845873199050653695
  br i1 %56, label %57, label %67

57:                                               ; preds = %55
  %58 = icmp samesign ugt i64 %5, 9218868437227405312
  br i1 %58, label %59, label %63

59:                                               ; preds = %57
  %60 = and i64 %5, 9221120237041090560
  %61 = icmp eq i64 %60, 9221120237041090560
  %62 = select i1 %61, double %0, double 0x7FF8000000000000
  br label %118

63:                                               ; preds = %57
  %64 = select i1 %3, double -1.000000e+00, double 1.000000e+00
  %65 = fmul double %64, 0x3C91A62633145C07
  %66 = tail call noundef double @llvm.fma.f64(double %64, double 0x3FF921FB54442D18, double %65)
  br label %118

67:                                               ; preds = %55
  %68 = fdiv double 1.000000e+00, %4
  %69 = fmul double %68, 6.400000e+01
  %70 = tail call noundef double @llvm.roundeven.f64(double %69)
  %71 = fptoui double %70 to i32
  %72 = fmul double %70, 1.562500e-02
  %73 = fadd double %4, %72
  %74 = fsub double %4, %73
  %75 = fadd double %72, %74
  %76 = fneg double %4
  %77 = tail call noundef double @llvm.fma.f64(double %76, double %72, double 1.000000e+00)
  %78 = fmul double %4, %72
  %79 = fneg double %78
  %80 = tail call noundef double @llvm.fma.f64(double %4, double %72, double %79)
  %81 = fsub double 1.000000e+00, %77
  %82 = fsub double %81, %78
  %83 = fsub double %82, %80
  %84 = fdiv double 1.000000e+00, %73
  %85 = fmul double %77, %84
  %86 = fneg double %85
  %87 = tail call noundef double @llvm.fma.f64(double %73, double %86, double %77)
  %88 = tail call noundef double @llvm.fma.f64(double %75, double %86, double %83)
  %89 = fadd double %87, %88
  %90 = fmul double %84, %89
  %91 = fmul double %85, %85
  %92 = tail call noundef double @llvm.fma.f64(double %91, double 2.000000e-01, double 0xBFD5555555555555)
  %93 = tail call noundef double @llvm.fma.f64(double %91, double 0x3FBC71C71C71C71C, double 0xBFC2492492492492)
  %94 = fmul double %85, %91
  %95 = fmul double %91, %91
  %96 = tail call noundef double @llvm.fma.f64(double %95, double %93, double %92)
  %97 = fsub double %95, %91
  %98 = tail call noundef double @llvm.fma.f64(double %97, double %90, double %90)
  %99 = tail call noundef double @llvm.fma.f64(double %94, double %96, double %98)
  %100 = zext i32 %71 to i64
  %101 = getelementptr inbounds nuw %"struct.bucle_libm_rt::NumberPair", ptr @_ZN13bucle_libm_rt13atan_internalL6ATAN_IE, i64 %100
  %102 = getelementptr inbounds nuw i8, ptr %101, i64 8
  %103 = load double, ptr %102, align 8, !tbaa !206
  %104 = fadd double %103, 0xBFF921FB54442D18
  %105 = fadd double %104, 0x3FF921FB54442D18
  %106 = fsub double %103, %105
  %107 = fadd double %85, %104
  %108 = fsub double %107, %104
  %109 = fsub double %85, %108
  %110 = fadd double %99, %106
  %111 = fadd double %109, %110
  %112 = load double, ptr %101, align 16, !tbaa !207
  %113 = fadd double %112, 0xBC91A62633145C07
  %114 = fadd double %113, %111
  %115 = fadd double %107, %114
  %116 = fneg double %115
  %117 = select i1 %3, double %115, double %116
  br label %118

118:                                              ; preds = %9, %11, %13, %59, %63, %67
  %119 = phi double [ %117, %67 ], [ %12, %11 ], [ %54, %13 ], [ %62, %59 ], [ %0, %9 ], [ %66, %63 ]
  ret double %119
}

; Function Attrs: mustprogress nofree noinline norecurse nounwind memory(readwrite, argmem: read, target_mem0: none, target_mem1: none) uwtable
define dso_local noundef double @bucle_libm_exp(double noundef %0) local_unnamed_addr #24 {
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
  br label %_ZN13bucle_libm_rt4mathL3expEd.exit

36:                                               ; preds = %30
  br i1 %24, label %37, label %53

37:                                               ; preds = %36
  %38 = icmp eq i64 %32, 9218868437227405312
  br i1 %38, label %_ZN13bucle_libm_rt4mathL3expEd.exit, label %39

39:                                               ; preds = %37
  %40 = icmp samesign ugt i64 %32, 9218868437227405312
  br i1 %40, label %_ZN13bucle_libm_rt4mathL3expEd.exit, label %41

41:                                               ; preds = %39
  %42 = load volatile float, ptr @_ZZN13bucle_libm_rt6fputil7generic15quick_get_roundEvE1x, align 4, !tbaa !208
  %43 = fadd float %42, 0x3FF0000020000000
  %44 = fsub float -1.000000e+00, %42
  %45 = fadd float %43, %44
  %46 = fcmp oeq float %45, 0.000000e+00
  %47 = fcmp oeq float %45, 0x3E80000000000000
  %48 = or i1 %46, %47
  br i1 %48, label %_ZN13bucle_libm_rt4mathL3expEd.exit, label %49

49:                                               ; preds = %41
  %50 = fadd float %42, 2.000000e+00
  %51 = fcmp oeq float %50, 2.000000e+00
  br i1 %51, label %52, label %_ZN13bucle_libm_rt4mathL3expEd.exit

52:                                               ; preds = %49
  br label %_ZN13bucle_libm_rt4mathL3expEd.exit

53:                                               ; preds = %36
  %54 = icmp ult i64 %23, 9218868437227405312
  br i1 %54, label %55, label %63

55:                                               ; preds = %53
  %56 = load volatile float, ptr @_ZZN13bucle_libm_rt6fputil7generic15quick_get_roundEvE1x, align 4, !tbaa !208
  %57 = fadd float %56, 0x3FF0000020000000
  %58 = fsub float -1.000000e+00, %56
  %59 = fadd float %57, %58
  %60 = fcmp oeq float %59, 0.000000e+00
  %61 = fcmp oeq float %59, 0x3E80000000000000
  %62 = or i1 %60, %61
  br i1 %62, label %_ZN13bucle_libm_rt4mathL3expEd.exit, label %63

63:                                               ; preds = %55, %53
  %64 = fadd double %0, 0x7FF0000000000000
  br label %_ZN13bucle_libm_rt4mathL3expEd.exit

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
  %77 = getelementptr inbounds nuw %"struct.bucle_libm_rt::fputil::TripleDouble", ptr @_ZN17bucle_libm_rt_powL9EXP2_MID1E, i64 %76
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
  br label %_ZN13bucle_libm_rt4mathL3expEd.exit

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
  br label %_ZN13bucle_libm_rt4mathL3expEd.exit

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
  br label %_ZN13bucle_libm_rt4mathL3expEd.exit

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
  br label %_ZN13bucle_libm_rt4mathL3expEd.exit

281:                                              ; preds = %269, %238
  call void @llvm.lifetime.start.p0(ptr nonnull %22) #36
  tail call void @llvm.experimental.noalias.scope.decl(metadata !210)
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
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #36, !noalias !210
  %282 = getelementptr inbounds nuw i8, ptr %6, i64 4
  %283 = bitcast double %93 to i64
  %284 = lshr i64 %283, 63
  %285 = trunc nuw nsw i64 %284 to i8
  store i8 %285, ptr %6, align 8, !tbaa !55, !noalias !210
  %286 = lshr i64 %283, 52
  %287 = trunc nuw nsw i64 %286 to i32
  %288 = and i32 %287, 2047
  %289 = fcmp oeq double %93, 0.000000e+00
  %290 = icmp eq i32 %288, 0
  %291 = add nsw i32 %288, -1075
  %292 = select i1 %290, i32 -1074, i32 %291
  %293 = select i1 %289, i32 -52, i32 %292
  store i32 %293, ptr %282, align 4, !tbaa !65, !noalias !210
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
  store i32 %303, ptr %282, align 4, !tbaa !65, !noalias !210
  %304 = shl i64 %298, %301
  br label %305

305:                                              ; preds = %300, %281
  %306 = phi i64 [ %304, %300 ], [ 0, %281 ]
  %307 = getelementptr inbounds nuw i8, ptr %6, i64 16
  %308 = getelementptr inbounds nuw i8, ptr %6, i64 8
  store i64 0, ptr %308, align 8, !noalias !210
  store i64 %306, ptr %307, align 8, !tbaa !58, !noalias !210
  %309 = getelementptr inbounds nuw i8, ptr %8, i64 4
  %310 = bitcast double %149 to i64
  %311 = lshr i64 %310, 63
  %312 = trunc nuw nsw i64 %311 to i8
  store i8 %312, ptr %8, align 8, !tbaa !55, !noalias !210
  %313 = lshr i64 %310, 52
  %314 = trunc nuw nsw i64 %313 to i32
  %315 = and i32 %314, 2047
  %316 = fcmp oeq double %149, 0.000000e+00
  %317 = icmp eq i32 %315, 0
  %318 = add nsw i32 %315, -1075
  %319 = select i1 %317, i32 -1074, i32 %318
  %320 = select i1 %316, i32 -52, i32 %319
  store i32 %320, ptr %309, align 4, !tbaa !65, !noalias !210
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
  %reass.sub7 = sub nsw i32 %320, %329
  %330 = add nsw i32 %reass.sub7, -64
  store i32 %330, ptr %309, align 4, !tbaa !65, !noalias !210
  %331 = shl i64 %325, %328
  br label %332

332:                                              ; preds = %327, %305
  %333 = phi i64 [ %331, %327 ], [ 0, %305 ]
  %334 = getelementptr inbounds nuw i8, ptr %8, i64 16
  %335 = getelementptr inbounds nuw i8, ptr %8, i64 8
  store i64 0, ptr %335, align 8, !noalias !210
  store i64 %333, ptr %334, align 8, !tbaa !58, !noalias !210
  %336 = getelementptr inbounds nuw i8, ptr %9, i64 4
  %337 = bitcast double %150 to i64
  %338 = lshr i64 %337, 63
  %339 = trunc nuw nsw i64 %338 to i8
  store i8 %339, ptr %9, align 8, !tbaa !55, !noalias !210
  %340 = lshr i64 %337, 52
  %341 = trunc nuw nsw i64 %340 to i32
  %342 = and i32 %341, 2047
  %343 = fcmp oeq double %150, 0.000000e+00
  %344 = icmp eq i32 %342, 0
  %345 = add nsw i32 %342, -1075
  %346 = select i1 %344, i32 -1074, i32 %345
  %347 = select i1 %343, i32 -52, i32 %346
  store i32 %347, ptr %336, align 4, !tbaa !65, !noalias !210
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
  %reass.sub8 = sub nsw i32 %347, %356
  %357 = add nsw i32 %reass.sub8, -64
  store i32 %357, ptr %336, align 4, !tbaa !65, !noalias !210
  %358 = shl i64 %352, %355
  br label %359

359:                                              ; preds = %354, %332
  %360 = phi i64 [ %358, %354 ], [ 0, %332 ]
  %361 = getelementptr inbounds nuw i8, ptr %9, i64 16
  %362 = getelementptr inbounds nuw i8, ptr %9, i64 8
  store i64 0, ptr %362, align 8, !noalias !210
  store i64 %360, ptr %361, align 8, !tbaa !58, !noalias !210
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %7, ptr dead_on_return noundef nonnull %8, ptr dead_on_return noundef nonnull %9), !noalias !210
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %5, ptr dead_on_return noundef nonnull %6, ptr dead_on_return noundef nonnull %7), !noalias !210
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #36, !noalias !210
  %363 = getelementptr inbounds nuw i8, ptr %11, i64 4
  %364 = lshr i64 %101, 63
  %365 = trunc nuw nsw i64 %364 to i8
  store i8 %365, ptr %11, align 8, !tbaa !55, !noalias !210
  %366 = lshr i64 %101, 52
  %367 = trunc nuw nsw i64 %366 to i32
  %368 = and i32 %367, 2047
  %369 = icmp eq i32 %368, 0
  %370 = add nsw i32 %368, -1150
  %371 = select i1 %369, i32 -1149, i32 %370
  store i32 %371, ptr %363, align 4, !tbaa !65, !noalias !210
  %372 = shl i64 %101, 11
  %373 = or i64 %372, -9223372036854775808
  %374 = getelementptr inbounds nuw i8, ptr %11, i64 16
  %375 = getelementptr inbounds nuw i8, ptr %11, i64 8
  store i64 0, ptr %375, align 8, !noalias !210
  store i64 %373, ptr %374, align 8, !tbaa !58, !noalias !210
  %376 = getelementptr inbounds nuw i8, ptr %13, i64 4
  %377 = lshr i64 %102, 63
  %378 = trunc nuw nsw i64 %377 to i8
  store i8 %378, ptr %13, align 8, !tbaa !55, !noalias !210
  %379 = lshr i64 %102, 52
  %380 = trunc nuw nsw i64 %379 to i32
  %381 = and i32 %380, 2047
  %382 = icmp eq i32 %72, 0
  %383 = icmp eq i32 %381, 0
  %384 = add nsw i32 %381, -1075
  %385 = select i1 %383, i32 -1074, i32 %384
  %386 = select i1 %382, i32 -52, i32 %385
  store i32 %386, ptr %376, align 4, !tbaa !65, !noalias !210
  %387 = and i64 %102, 4503599627370495
  %388 = or disjoint i64 %387, 4503599627370496
  %389 = select i1 %382, i64 %387, i64 %388
  %390 = icmp eq i64 %389, 0
  br i1 %390, label %396, label %391

391:                                              ; preds = %359
  %392 = tail call range(i64 0, 65) i64 @llvm.ctlz.i64(i64 %389, i1 true)
  %393 = trunc nuw nsw i64 %392 to i32
  %reass.sub9 = sub nsw i32 %386, %393
  %394 = add nsw i32 %reass.sub9, -64
  store i32 %394, ptr %376, align 4, !tbaa !65, !noalias !210
  %395 = shl i64 %389, %392
  br label %396

396:                                              ; preds = %391, %359
  %397 = phi i64 [ %395, %391 ], [ 0, %359 ]
  %398 = getelementptr inbounds nuw i8, ptr %13, i64 16
  %399 = getelementptr inbounds nuw i8, ptr %13, i64 8
  store i64 0, ptr %399, align 8, !noalias !210
  store i64 %397, ptr %398, align 8, !tbaa !58, !noalias !210
  %400 = load i64, ptr %77, align 8, !tbaa !213, !noalias !210
  %401 = getelementptr inbounds nuw i8, ptr %14, i64 4
  %402 = lshr i64 %400, 63
  %403 = trunc nuw nsw i64 %402 to i8
  store i8 %403, ptr %14, align 8, !tbaa !55, !noalias !210
  %404 = lshr i64 %400, 52
  %405 = trunc nuw nsw i64 %404 to i32
  %406 = and i32 %405, 2047
  %407 = icmp eq i32 %406, 0
  %408 = add nsw i32 %406, -1075
  %409 = select i1 %407, i32 -1074, i32 %408
  %410 = select i1 %382, i32 -52, i32 %409
  store i32 %410, ptr %401, align 4, !tbaa !65, !noalias !210
  %411 = and i64 %400, 4503599627370495
  %412 = or disjoint i64 %411, 4503599627370496
  %413 = select i1 %382, i64 %411, i64 %412
  %414 = icmp eq i64 %413, 0
  br i1 %414, label %420, label %415

415:                                              ; preds = %396
  %416 = tail call range(i64 0, 65) i64 @llvm.ctlz.i64(i64 %413, i1 true)
  %417 = trunc nuw nsw i64 %416 to i32
  %reass.sub10 = sub nsw i32 %410, %417
  %418 = add nsw i32 %reass.sub10, -64
  store i32 %418, ptr %401, align 4, !tbaa !65, !noalias !210
  %419 = shl i64 %413, %416
  br label %420

420:                                              ; preds = %415, %396
  %421 = phi i64 [ %419, %415 ], [ 0, %396 ]
  %422 = getelementptr inbounds nuw i8, ptr %14, i64 16
  %423 = getelementptr inbounds nuw i8, ptr %14, i64 8
  store i64 0, ptr %423, align 8, !noalias !210
  store i64 %421, ptr %422, align 8, !tbaa !58, !noalias !210
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %12, ptr dead_on_return noundef nonnull %13, ptr dead_on_return noundef nonnull %14), !noalias !210
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %10, ptr dead_on_return noundef nonnull %11, ptr dead_on_return noundef nonnull %12), !noalias !210
  call void @llvm.lifetime.start.p0(ptr nonnull %15) #36, !noalias !210
  %424 = getelementptr inbounds nuw i8, ptr %16, i64 4
  %425 = lshr i64 %103, 63
  %426 = trunc nuw nsw i64 %425 to i8
  store i8 %426, ptr %16, align 8, !tbaa !55, !noalias !210
  %427 = lshr i64 %103, 52
  %428 = trunc nuw nsw i64 %427 to i32
  %429 = and i32 %428, 2047
  %430 = icmp eq i32 %429, 0
  %431 = add nsw i32 %429, -1150
  %432 = select i1 %430, i32 -1149, i32 %431
  store i32 %432, ptr %424, align 4, !tbaa !65, !noalias !210
  %433 = shl i64 %103, 11
  %434 = or i64 %433, -9223372036854775808
  %435 = getelementptr inbounds nuw i8, ptr %16, i64 16
  %436 = getelementptr inbounds nuw i8, ptr %16, i64 8
  store i64 0, ptr %436, align 8, !noalias !210
  store i64 %434, ptr %435, align 8, !tbaa !58, !noalias !210
  %437 = getelementptr inbounds nuw i8, ptr %18, i64 4
  %438 = lshr i64 %104, 63
  %439 = trunc nuw nsw i64 %438 to i8
  store i8 %439, ptr %18, align 8, !tbaa !55, !noalias !210
  %440 = lshr i64 %104, 52
  %441 = trunc nuw nsw i64 %440 to i32
  %442 = and i32 %441, 2047
  %443 = icmp eq i32 %73, 0
  %444 = icmp eq i32 %442, 0
  %445 = add nsw i32 %442, -1075
  %446 = select i1 %444, i32 -1074, i32 %445
  %447 = select i1 %443, i32 -52, i32 %446
  store i32 %447, ptr %437, align 4, !tbaa !65, !noalias !210
  %448 = and i64 %104, 4503599627370495
  %449 = or disjoint i64 %448, 4503599627370496
  %450 = select i1 %443, i64 %448, i64 %449
  %451 = icmp eq i64 %450, 0
  br i1 %451, label %457, label %452

452:                                              ; preds = %420
  %453 = tail call range(i64 0, 65) i64 @llvm.ctlz.i64(i64 %450, i1 true)
  %454 = trunc nuw nsw i64 %453 to i32
  %reass.sub11 = sub nsw i32 %447, %454
  %455 = add nsw i32 %reass.sub11, -64
  store i32 %455, ptr %437, align 4, !tbaa !65, !noalias !210
  %456 = shl i64 %450, %453
  br label %457

457:                                              ; preds = %452, %420
  %458 = phi i64 [ %456, %452 ], [ 0, %420 ]
  %459 = getelementptr inbounds nuw i8, ptr %18, i64 16
  %460 = getelementptr inbounds nuw i8, ptr %18, i64 8
  store i64 0, ptr %460, align 8, !noalias !210
  store i64 %458, ptr %459, align 8, !tbaa !58, !noalias !210
  %461 = load i64, ptr %83, align 8, !tbaa !213, !noalias !210
  %462 = getelementptr inbounds nuw i8, ptr %19, i64 4
  %463 = lshr i64 %461, 63
  %464 = trunc nuw nsw i64 %463 to i8
  store i8 %464, ptr %19, align 8, !tbaa !55, !noalias !210
  %465 = lshr i64 %461, 52
  %466 = trunc nuw nsw i64 %465 to i32
  %467 = and i32 %466, 2047
  %468 = icmp eq i32 %467, 0
  %469 = add nsw i32 %467, -1075
  %470 = select i1 %468, i32 -1074, i32 %469
  %471 = select i1 %443, i32 -52, i32 %470
  store i32 %471, ptr %462, align 4, !tbaa !65, !noalias !210
  %472 = and i64 %461, 4503599627370495
  %473 = or disjoint i64 %472, 4503599627370496
  %474 = select i1 %443, i64 %472, i64 %473
  %475 = icmp eq i64 %474, 0
  br i1 %475, label %481, label %476

476:                                              ; preds = %457
  %477 = tail call range(i64 0, 65) i64 @llvm.ctlz.i64(i64 %474, i1 true)
  %478 = trunc nuw nsw i64 %477 to i32
  %reass.sub12 = sub nsw i32 %471, %478
  %479 = add nsw i32 %reass.sub12, -64
  store i32 %479, ptr %462, align 4, !tbaa !65, !noalias !210
  %480 = shl i64 %474, %477
  br label %481

481:                                              ; preds = %476, %457
  %482 = phi i64 [ %480, %476 ], [ 0, %457 ]
  %483 = getelementptr inbounds nuw i8, ptr %19, i64 16
  %484 = getelementptr inbounds nuw i8, ptr %19, i64 8
  store i64 0, ptr %484, align 8, !noalias !210
  store i64 %482, ptr %483, align 8, !tbaa !58, !noalias !210
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %17, ptr dead_on_return noundef nonnull %18, ptr dead_on_return noundef nonnull %19), !noalias !210
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %15, ptr dead_on_return noundef nonnull %16, ptr dead_on_return noundef nonnull %17), !noalias !210
  call void @llvm.lifetime.start.p0(ptr nonnull %20) #36, !noalias !210
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %20, ptr noundef nonnull align 8 dereferenceable(24) %10, ptr noundef nonnull align 8 dereferenceable(24) %15), !noalias !210
  call void @llvm.lifetime.start.p0(ptr nonnull %21) #36, !noalias !210
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #36, !noalias !215
  call fastcc void @_ZN13bucle_libm_rt6fputilL8polyevalINS0_11DyadicFloatILy128EEEJS3_S3_S3_S3_S3_S3_EEENS_3cpp9enable_ifIXgtstT_Ly8EES6_E4typeERKS6_SA_DpRKT0_(ptr dead_on_unwind writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %4, ptr noundef nonnull align 8 dereferenceable(24) %5, ptr noundef nonnull readonly align 8 dereferenceable(24) getelementptr inbounds nuw (i8, ptr @__const._ZN13bucle_libm_rt12_GLOBAL__N_116poly_approx_f128ERKNS_6fputil11DyadicFloatILy128EEE.COEFFS_128, i64 24), ptr noundef nonnull readonly align 8 dereferenceable(24) getelementptr inbounds nuw (i8, ptr @__const._ZN13bucle_libm_rt12_GLOBAL__N_116poly_approx_f128ERKNS_6fputil11DyadicFloatILy128EEE.COEFFS_128, i64 48), ptr noundef nonnull readonly align 8 dereferenceable(24) getelementptr inbounds nuw (i8, ptr @__const._ZN13bucle_libm_rt12_GLOBAL__N_116poly_approx_f128ERKNS_6fputil11DyadicFloatILy128EEE.COEFFS_128, i64 72), ptr noundef nonnull readonly align 8 dereferenceable(24) getelementptr inbounds nuw (i8, ptr @__const._ZN13bucle_libm_rt12_GLOBAL__N_116poly_approx_f128ERKNS_6fputil11DyadicFloatILy128EEE.COEFFS_128, i64 96), ptr noundef nonnull readonly align 8 dereferenceable(24) getelementptr inbounds nuw (i8, ptr @__const._ZN13bucle_libm_rt12_GLOBAL__N_116poly_approx_f128ERKNS_6fputil11DyadicFloatILy128EEE.COEFFS_128, i64 120), ptr noundef nonnull readonly align 8 dereferenceable(24) getelementptr inbounds nuw (i8, ptr @__const._ZN13bucle_libm_rt12_GLOBAL__N_116poly_approx_f128ERKNS_6fputil11DyadicFloatILy128EEE.COEFFS_128, i64 144), ptr noundef nonnull readonly align 8 dereferenceable(24) getelementptr inbounds nuw (i8, ptr @__const._ZN13bucle_libm_rt12_GLOBAL__N_116poly_approx_f128ERKNS_6fputil11DyadicFloatILy128EEE.COEFFS_128, i64 168)), !noalias !215
  call void @llvm.lifetime.start.p0(ptr nonnull %2), !noalias !215
  call void @llvm.lifetime.start.p0(ptr nonnull %3), !noalias !215
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %2, ptr noundef nonnull readonly align 16 dereferenceable(24) @__const._ZN13bucle_libm_rt12_GLOBAL__N_116poly_approx_f128ERKNS_6fputil11DyadicFloatILy128EEE.COEFFS_128, i64 24, i1 false), !tbaa.struct !57, !noalias !220
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %3, ptr noundef nonnull align 8 dereferenceable(24) %5, ptr noundef nonnull align 8 dereferenceable(24) %4), !noalias !220
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %21, ptr dead_on_return noundef nonnull %2, ptr dead_on_return noundef nonnull %3), !noalias !210
  call void @llvm.lifetime.end.p0(ptr nonnull %2), !noalias !215
  call void @llvm.lifetime.end.p0(ptr nonnull %3), !noalias !215
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #36, !noalias !215
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %22, ptr noundef nonnull align 8 dereferenceable(24) %20, ptr noundef nonnull align 8 dereferenceable(24) %21)
  %485 = getelementptr inbounds nuw i8, ptr %22, i64 4
  %486 = load i32, ptr %485, align 4, !tbaa !65, !alias.scope !210
  %487 = add i32 %486, %74
  store i32 %487, ptr %485, align 4, !tbaa !65, !alias.scope !210
  call void @llvm.lifetime.end.p0(ptr nonnull %21) #36, !noalias !210
  call void @llvm.lifetime.end.p0(ptr nonnull %20) #36, !noalias !210
  call void @llvm.lifetime.end.p0(ptr nonnull %15) #36, !noalias !210
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #36, !noalias !210
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #36, !noalias !210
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
  call void @llvm.lifetime.end.p0(ptr nonnull %22) #36
  br label %_ZN13bucle_libm_rt4mathL3expEd.exit

_ZN13bucle_libm_rt4mathL3expEd.exit:              ; preds = %34, %37, %39, %41, %49, %52, %55, %63, %131, %142, %264, %275, %481
  %489 = phi double [ 0x7FEFFFFFFFFFFFFF, %55 ], [ %35, %34 ], [ 0.000000e+00, %52 ], [ 0.000000e+00, %37 ], [ %0, %39 ], [ 4.940660e-324, %49 ], [ %64, %63 ], [ 0.000000e+00, %41 ], [ %147, %142 ], [ %135, %131 ], [ %488, %481 ], [ %268, %264 ], [ %280, %275 ]
  ret double %489
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: readwrite)
declare void @llvm.experimental.noalias.scope.decl(metadata) #25

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.usub.sat.i64(i64, i64) #12

; Function Attrs: mustprogress nofree noinline norecurse nounwind memory(read, inaccessiblemem: readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local noundef double @bucle_libm_log(double noundef %0) local_unnamed_addr #26 {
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
  %56 = getelementptr inbounds nuw double, ptr @_ZN17bucle_libm_rt_pow25common_constants_internalL2RDE, i64 %55
  %57 = load double, ptr %56, align 8, !tbaa !52
  %58 = add i64 %53, 35184372088832
  %59 = lshr i64 %58, 52
  %60 = trunc nuw nsw i64 %59 to i32
  %61 = add nsw i32 %52, %60
  %62 = sitofp i32 %61 to double
  %63 = getelementptr inbounds nuw %"struct.bucle_libm_rt::NumberPair", ptr @_ZN13bucle_libm_rt25common_constants_internalL8LOG_R_DDE, i64 %55
  %64 = getelementptr inbounds nuw i8, ptr %63, i64 8
  %65 = load double, ptr %64, align 8, !tbaa !206
  %66 = tail call noundef double @llvm.fma.f64(double %62, double 0x3FE62E42FEFA3800, double %65)
  %67 = load double, ptr %63, align 16, !tbaa !207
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
  call void @llvm.lifetime.start.p0(ptr nonnull %16) #36
  %91 = sitofp i32 %61 to float
  %92 = getelementptr inbounds nuw i8, ptr %16, i64 4
  %93 = bitcast float %91 to i32
  %94 = lshr i32 %93, 31
  %95 = trunc nuw nsw i32 %94 to i8
  store i8 %95, ptr %16, align 8, !tbaa !55
  %96 = lshr i32 %93, 23
  %97 = and i32 %96, 255
  %98 = icmp eq i32 %61, 0
  %99 = icmp eq i32 %97, 0
  %100 = add nsw i32 %97, -150
  %101 = select i1 %99, i32 -149, i32 %100
  %102 = select i1 %98, i32 -23, i32 %101
  store i32 %102, ptr %92, align 4, !tbaa !65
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
  store i32 %113, ptr %92, align 4, !tbaa !65
  %114 = and i32 %112, 63
  %115 = zext nneg i32 %114 to i64
  %116 = shl i64 %110, %115
  br label %117

117:                                              ; preds = %109, %90
  %118 = phi i64 [ %116, %109 ], [ 0, %90 ]
  %119 = getelementptr inbounds nuw i8, ptr %16, i64 16
  %120 = getelementptr inbounds nuw i8, ptr %16, i64 8
  store i64 0, ptr %120, align 8
  store i64 %118, ptr %119, align 8, !tbaa !58
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %17, ptr noundef nonnull align 8 dereferenceable(24) @_ZN13bucle_libm_rt4math12log_internal5LOG_2E, ptr noundef nonnull align 8 dereferenceable(24) %16)
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %18, ptr noundef nonnull align 8 dereferenceable(24) %17, i64 24, i1 false)
  %121 = getelementptr inbounds nuw %"struct.bucle_libm_rt::fputil::DyadicFloat", ptr @_ZN13bucle_libm_rt4math12log_internal9LOG_TABLEE, i64 %55
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %19, ptr noundef nonnull align 8 dereferenceable(24) %121, i64 24, i1 false), !tbaa.struct !57
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %17, ptr dead_on_return noundef nonnull %18, ptr dead_on_return noundef nonnull %19)
  call void @llvm.lifetime.start.p0(ptr nonnull %20) #36
  tail call void @llvm.experimental.noalias.scope.decl(metadata !223)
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
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %7, ptr noundef nonnull align 8 dereferenceable(24) %126, i64 24, i1 false), !tbaa.struct !57, !noalias !223
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %17, ptr dead_on_return noundef nonnull %6, ptr dead_on_return noundef nonnull %7)
  %127 = getelementptr inbounds nuw i32, ptr @_ZN13bucle_libm_rt25common_constants_internalL2S2E, i64 %125
  %128 = load i32, ptr %127, align 4, !tbaa !29, !noalias !223
  %129 = sext i32 %128 to i64
  %130 = shl i64 %123, 16
  %131 = add i64 %123, 1152921504606846976
  %132 = mul i64 %131, %129
  %133 = add i64 %132, %130
  %134 = add i64 %133, 2900318160026599424
  %135 = ashr i64 %134, 55
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %8, ptr noundef nonnull align 8 dereferenceable(24) %17, i64 24, i1 false)
  %136 = getelementptr inbounds nuw %"struct.bucle_libm_rt::fputil::DyadicFloat", ptr getelementptr inbounds nuw (i8, ptr @_ZN13bucle_libm_rt4math12log_internal9LOG_TABLEE, i64 7704), i64 %135
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %9, ptr noundef nonnull align 8 dereferenceable(24) %136, i64 24, i1 false), !tbaa.struct !57, !noalias !223
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %17, ptr dead_on_return noundef nonnull %8, ptr dead_on_return noundef nonnull %9)
  %137 = getelementptr inbounds nuw i32, ptr @_ZN13bucle_libm_rt25common_constants_internalL2S3E, i64 %135
  %138 = load i32, ptr %137, align 4, !tbaa !29, !noalias !223
  %139 = sext i32 %138 to i64
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #36, !noalias !223
  %140 = icmp eq i64 %135, 80
  store i64 %139, ptr %10, align 8, !tbaa !72, !noalias !223
  %141 = ashr i64 %139, 63
  %142 = select i1 %140, i64 0, i64 %141
  %143 = getelementptr inbounds nuw i8, ptr %10, i64 8
  store i64 %142, ptr %143, align 8, !tbaa !72, !noalias !223
  call void @llvm.lifetime.start.p0(ptr nonnull %11) #36, !noalias !223
  store i64 %133, ptr %11, align 8, !tbaa !72, !noalias !223
  %144 = ashr i64 %133, 63
  %145 = getelementptr inbounds nuw i8, ptr %11, i64 8
  store i64 %144, ptr %145, align 8, !tbaa !72, !noalias !223
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #36, !noalias !226
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(32) %5, i8 0, i64 32, i1 false), !noalias !226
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
  %158 = load i64, ptr %157, align 8, !tbaa !72, !noalias !226
  %159 = sub nsw i64 %149, %152
  %160 = getelementptr inbounds nuw i64, ptr %11, i64 %159
  %161 = load i64, ptr %160, align 8, !tbaa !72, !noalias !226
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
  %202 = load i64, ptr %201, align 8, !tbaa !72, !noalias !226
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
  store i64 %239, ptr %242, align 8, !tbaa !72, !noalias !226
  %243 = add nuw nsw i64 %149, 1
  %244 = icmp eq i64 %243, 4
  br i1 %244, label %245, label %148, !llvm.loop !231

245:                                              ; preds = %238
  %246 = shl i64 %139, 55
  %247 = add i64 %246, %133
  %248 = load i64, ptr %5, align 8, !noalias !235
  %249 = getelementptr inbounds nuw i8, ptr %5, i64 8
  %250 = load i64, ptr %249, align 8, !noalias !235
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #36, !noalias !226
  call void @llvm.lifetime.end.p0(ptr nonnull %11) #36, !noalias !223
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #36, !noalias !223
  call void @llvm.lifetime.start.p0(ptr nonnull %12) #36, !noalias !223
  %251 = ashr i64 %247, 63
  %252 = tail call i64 @llvm.fshl.i64(i64 %251, i64 %247, i64 21)
  %253 = shl i64 %133, 21
  %254 = getelementptr inbounds nuw i8, ptr %12, i64 8
  %255 = tail call { i64, i1 } @llvm.uadd.with.overflow.i64(i64 %253, i64 %248)
  %256 = extractvalue { i64, i1 } %255, 1
  %257 = extractvalue { i64, i1 } %255, 0
  %258 = zext i1 %256 to i64
  store i64 %257, ptr %12, align 8, !tbaa !72, !alias.scope !236, !noalias !223
  %259 = add i64 %250, %252
  %260 = add i64 %259, %258
  store i64 %260, ptr %254, align 8, !tbaa !72, !alias.scope !236, !noalias !223
  %261 = lshr i64 %260, 4
  %262 = trunc i64 %261 to i32
  %263 = add i32 %262, 131
  %264 = ashr i32 %263, 1
  %265 = sext i32 %264 to i64
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %13, ptr noundef nonnull align 8 dereferenceable(24) %17, i64 24, i1 false)
  %266 = getelementptr inbounds nuw %"struct.bucle_libm_rt::fputil::DyadicFloat", ptr getelementptr inbounds nuw (i8, ptr @_ZN13bucle_libm_rt4math12log_internal9LOG_TABLEE, i64 11568), i64 %265
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %14, ptr noundef nonnull align 8 dereferenceable(24) %266, i64 24, i1 false), !tbaa.struct !57, !noalias !223
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %17, ptr dead_on_return noundef nonnull %13, ptr dead_on_return noundef nonnull %14)
  call void @llvm.lifetime.start.p0(ptr nonnull %15) #36, !noalias !223
  %267 = getelementptr inbounds nuw i32, ptr @_ZN13bucle_libm_rt25common_constants_internalL2S4E, i64 %265
  %268 = load i32, ptr %267, align 4, !tbaa !29, !noalias !223
  %269 = icmp eq i32 %264, 65
  %270 = zext nneg i32 %268 to i64
  %271 = sext i32 %268 to i64
  %272 = ashr i32 %268, 31
  %273 = sext i32 %272 to i64
  %274 = select i1 %269, i64 %270, i64 %271
  %275 = select i1 %269, i64 %270, i64 %273
  store i64 %274, ptr %15, align 8, !tbaa !72, !noalias !223
  %276 = getelementptr inbounds nuw i8, ptr %15, i64 8
  store i64 %275, ptr %276, align 8, !tbaa !72, !noalias !223
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #36, !noalias !239
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(32) %4, i8 0, i64 32, i1 false), !noalias !239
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
  %289 = load i64, ptr %288, align 8, !tbaa !72, !noalias !239
  %290 = sub nsw i64 %280, %283
  %291 = getelementptr inbounds nuw i64, ptr %12, i64 %290
  %292 = load i64, ptr %291, align 8, !tbaa !72, !noalias !239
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
  %333 = load i64, ptr %332, align 8, !tbaa !72, !noalias !239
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
  store i64 %370, ptr %373, align 8, !tbaa !72, !noalias !239
  %374 = add nuw nsw i64 %280, 1
  %375 = icmp eq i64 %374, 4
  br i1 %375, label %376, label %279, !llvm.loop !244

376:                                              ; preds = %369
  %377 = shl nsw i64 %274, 5
  %378 = add i64 %377, %260
  %379 = load i64, ptr %4, align 8, !noalias !245
  %380 = getelementptr inbounds nuw i8, ptr %4, i64 8
  %381 = load i64, ptr %380, align 8, !noalias !245
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #36, !noalias !239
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
  store i8 0, ptr %20, align 8, !tbaa !55, !alias.scope !223
  %392 = getelementptr inbounds nuw i8, ptr %20, i64 4
  store i32 -125, ptr %392, align 4, !tbaa !65, !alias.scope !223
  %393 = getelementptr inbounds nuw i8, ptr %20, i64 8
  store i64 %386, ptr %393, align 8, !alias.scope !223
  %394 = getelementptr inbounds nuw i8, ptr %20, i64 16
  store i64 %389, ptr %394, align 8, !tbaa !58, !alias.scope !223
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
  store i8 1, ptr %20, align 8, !tbaa !55, !alias.scope !223
  %405 = getelementptr inbounds nuw i8, ptr %20, i64 4
  store i32 -125, ptr %405, align 4, !tbaa !65, !alias.scope !223
  %406 = getelementptr inbounds nuw i8, ptr %20, i64 8
  store i64 %402, ptr %406, align 8, !alias.scope !223
  %407 = getelementptr inbounds nuw i8, ptr %20, i64 16
  store i64 %404, ptr %407, align 8, !tbaa !58, !alias.scope !223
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
  store i32 %417, ptr %405, align 4, !tbaa !65, !alias.scope !223
  %418 = zext nneg i32 %416 to i64
  call void @llvm.lifetime.start.p0(ptr nonnull %3), !noalias !223
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %3, ptr noundef nonnull align 8 dereferenceable(16) %406, i64 16, i1 false), !tbaa.struct !107
  %419 = icmp eq i32 %416, 0
  br i1 %419, label %420, label %424

420:                                              ; preds = %410
  %421 = load i64, ptr %3, align 8, !noalias !223
  %422 = getelementptr inbounds nuw i8, ptr %3, i64 8
  %423 = load i64, ptr %422, align 8, !tbaa !58, !noalias !223
  br label %443

424:                                              ; preds = %410
  %425 = lshr i64 %418, 6
  %426 = and i64 %418, 63
  %427 = icmp samesign ult i32 %416, 128
  tail call void @llvm.assume(i1 %427)
  %428 = xor i64 %425, 1
  %429 = getelementptr inbounds nuw i64, ptr %3, i64 %428
  %430 = load i64, ptr %429, align 8, !tbaa !72, !noalias !246
  %431 = icmp eq i64 %425, 0
  br i1 %431, label %434, label %432

432:                                              ; preds = %424
  %433 = shl i64 %430, %426
  br label %439

434:                                              ; preds = %424
  %435 = icmp eq i64 %426, 0
  %436 = load i64, ptr %3, align 8, !tbaa !72, !noalias !246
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
  store i64 %445, ptr %406, align 8, !alias.scope !223
  store i64 %444, ptr %407, align 8, !tbaa !58, !alias.scope !223
  call void @llvm.lifetime.end.p0(ptr nonnull %3), !noalias !223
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
  store i32 %454, ptr %392, align 4, !tbaa !65, !alias.scope !223
  %455 = zext nneg i32 %453 to i64
  call void @llvm.lifetime.start.p0(ptr nonnull %2), !noalias !223
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %2, ptr noundef nonnull align 8 dereferenceable(16) %393, i64 16, i1 false), !tbaa.struct !107
  %456 = lshr i64 %455, 6
  %457 = and i64 %455, 63
  %458 = icmp samesign ult i32 %453, 128
  tail call void @llvm.assume(i1 %458)
  %459 = xor i64 %456, 1
  %460 = getelementptr inbounds nuw i64, ptr %2, i64 %459
  %461 = load i64, ptr %460, align 8, !tbaa !72, !noalias !249
  %462 = icmp eq i64 %456, 0
  br i1 %462, label %465, label %463

463:                                              ; preds = %446
  %464 = shl i64 %461, %457
  br label %470

465:                                              ; preds = %446
  %466 = icmp eq i64 %457, 0
  %467 = load i64, ptr %2, align 8, !tbaa !72, !noalias !249
  %468 = tail call i64 @llvm.fshl.i64(i64 %461, i64 %467, i64 %455)
  %469 = select i1 %466, i64 %461, i64 %468
  br label %470

470:                                              ; preds = %465, %463
  %471 = phi i64 [ %469, %465 ], [ %464, %463 ]
  %472 = phi i64 [ %467, %465 ], [ 0, %463 ]
  %473 = shl i64 %472, %457
  store i64 %473, ptr %393, align 8, !alias.scope !223
  store i64 %471, ptr %394, align 8, !tbaa !58, !alias.scope !223
  call void @llvm.lifetime.end.p0(ptr nonnull %2), !noalias !223
  br label %_ZN13bucle_libm_rt4math28log_range_reduction_internal19log_range_reductionEdRKNS1_5LogRRERNS_6fputil11DyadicFloatILy128EEE.exit

_ZN13bucle_libm_rt4math28log_range_reduction_internal19log_range_reductionEdRKNS1_5LogRRERNS_6fputil11DyadicFloatILy128EEE.exit: ; preds = %391, %397, %443, %470
  call void @llvm.lifetime.end.p0(ptr nonnull %15) #36, !noalias !223
  call void @llvm.lifetime.end.p0(ptr nonnull %12) #36, !noalias !223
  call void @llvm.lifetime.end.p0(ptr nonnull %6)
  call void @llvm.lifetime.end.p0(ptr nonnull %7)
  call void @llvm.lifetime.end.p0(ptr nonnull %8)
  call void @llvm.lifetime.end.p0(ptr nonnull %9)
  call void @llvm.lifetime.end.p0(ptr nonnull %13)
  call void @llvm.lifetime.end.p0(ptr nonnull %14)
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %21, ptr noundef nonnull align 8 dereferenceable(24) %17, i64 24, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %22, ptr noundef nonnull align 8 dereferenceable(24) %20, i64 24, i1 false), !tbaa.struct !57
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %17, ptr dead_on_return noundef nonnull %21, ptr dead_on_return noundef nonnull %22)
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %23, ptr noundef nonnull align 8 dereferenceable(24) %20, ptr noundef nonnull align 8 dereferenceable(24) @_ZN13bucle_libm_rt4math12log_internal10BIG_COEFFSE)
  call void @llvm.lifetime.start.p0(ptr nonnull %24) #36
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %25, ptr noundef nonnull align 8 dereferenceable(24) %23, i64 24, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %26, ptr noundef nonnull align 8 dereferenceable(24) getelementptr inbounds nuw (i8, ptr @_ZN13bucle_libm_rt4math12log_internal10BIG_COEFFSE, i64 24), i64 24, i1 false), !tbaa.struct !57
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %24, ptr dead_on_return noundef nonnull %25, ptr dead_on_return noundef nonnull %26)
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %23, ptr noundef nonnull align 8 dereferenceable(24) %20, ptr noundef nonnull align 8 dereferenceable(24) %24)
  call void @llvm.lifetime.end.p0(ptr nonnull %24) #36
  call void @llvm.lifetime.start.p0(ptr nonnull %27) #36
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %28, ptr noundef nonnull align 8 dereferenceable(24) %23, i64 24, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %29, ptr noundef nonnull align 16 dereferenceable(24) getelementptr inbounds nuw (i8, ptr @_ZN13bucle_libm_rt4math12log_internal10BIG_COEFFSE, i64 48), i64 24, i1 false), !tbaa.struct !57
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %27, ptr dead_on_return noundef nonnull %28, ptr dead_on_return noundef nonnull %29)
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %23, ptr noundef nonnull align 8 dereferenceable(24) %20, ptr noundef nonnull align 8 dereferenceable(24) %27)
  call void @llvm.lifetime.end.p0(ptr nonnull %27) #36
  call void @llvm.lifetime.start.p0(ptr nonnull %30) #36
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %30, ptr noundef nonnull align 8 dereferenceable(24) %20, ptr noundef nonnull align 8 dereferenceable(24) %23)
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %23, ptr noundef nonnull align 8 dereferenceable(24) %30, i64 24, i1 false)
  call void @llvm.lifetime.end.p0(ptr nonnull %30) #36
  call void @llvm.lifetime.start.p0(ptr nonnull %31) #36
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %31, ptr dead_on_return noundef nonnull %17, ptr dead_on_return noundef nonnull %23)
  %474 = call fastcc noundef double @_ZNK13bucle_libm_rt6fputil11DyadicFloatILy128EE7fast_asIdLb0EvEET_v(ptr noundef nonnull align 8 dereferenceable(24) %31)
  call void @llvm.lifetime.end.p0(ptr nonnull %31) #36
  call void @llvm.lifetime.end.p0(ptr nonnull %20) #36
  call void @llvm.lifetime.end.p0(ptr nonnull %16) #36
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
declare i32 @llvm.ctlz.i32(i32, i1 immarg) #21

; Function Attrs: mustprogress nofree noinline norecurse nounwind memory(read, inaccessiblemem: readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local noundef double @bucle_libm_tan(double noundef %0) local_unnamed_addr #15 {
  %2 = alloca %"struct.bucle_libm_rt::cpp::array", align 8
  %3 = alloca %"struct.bucle_libm_rt::cpp::array", align 8
  %4 = alloca double, align 8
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
  %23 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %24 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %25 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %26 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %27 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %28 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %29 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %30 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %31 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %32 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %33 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %34 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %35 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %36 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %37 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %38 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %39 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %40 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %41 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %42 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %43 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %44 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %45 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %46 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %47 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %48 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %49 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %50 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %51 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %52 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %53 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %54 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %55 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %56 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %57 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %58 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %59 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %60 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %61 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %62 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %63 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %64 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %65 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %66 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %67 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  %68 = alloca %"struct.bucle_libm_rt::fputil::DyadicFloat", align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %61)
  call void @llvm.lifetime.start.p0(ptr nonnull %64)
  call void @llvm.lifetime.start.p0(ptr nonnull %65)
  call void @llvm.lifetime.start.p0(ptr nonnull %66)
  call void @llvm.lifetime.start.p0(ptr nonnull %68)
  %69 = bitcast double %0 to i64
  %70 = lshr i64 %69, 52
  %71 = trunc nuw nsw i64 %70 to i16
  %72 = and i16 %71, 2047
  %73 = icmp samesign ult i16 %72, 1039
  br i1 %73, label %74, label %94

74:                                               ; preds = %1
  %75 = icmp samesign ult i16 %72, 1016
  br i1 %75, label %76, label %84

76:                                               ; preds = %74
  %77 = icmp samesign ult i16 %72, 996
  br i1 %77, label %78, label %147

78:                                               ; preds = %76
  %79 = fcmp oeq double %0, 0.000000e+00
  br i1 %79, label %80, label %82

80:                                               ; preds = %78
  %81 = fadd double %0, %0
  br label %_ZN17bucle_libm_rt_tan3tanEd.exit

82:                                               ; preds = %78
  %83 = tail call noundef double @llvm.fma.f64(double %0, double 0x3C90000000000000, double %0)
  br label %_ZN17bucle_libm_rt_tan3tanEd.exit

84:                                               ; preds = %74
  %85 = fmul double %0, 0x40445F306DC9C883
  %86 = tail call noundef double @llvm.roundeven.f64(double %85)
  %87 = tail call noundef double @llvm.fma.f64(double %86, double 0xBF9921FB54400000, double %0)
  %88 = tail call noundef double @llvm.fma.f64(double %86, double 0xBD70B4611A600000, double %87)
  %89 = fsub double %87, %88
  %90 = tail call noundef double @llvm.fma.f64(double %86, double 0xBD70B4611A600000, double %89)
  %91 = tail call noundef double @llvm.fma.f64(double %86, double 0xBB43198A2E037073, double %90)
  %92 = fptosi double %86 to i64
  %93 = trunc i64 %92 to i32
  br label %147

94:                                               ; preds = %1
  %95 = icmp eq i16 %72, 2047
  br i1 %95, label %_ZN17bucle_libm_rt_tan3tanEd.exit, label %96

96:                                               ; preds = %94
  %97 = trunc nuw nsw i64 %70 to i32
  %98 = and i32 %97, 2047
  %99 = add nsw i32 %98, -1085
  %100 = ashr i32 %99, 4
  %101 = add nsw i32 %100, 3
  %102 = and i32 %99, 15
  %103 = add nuw nsw i32 %102, 1085
  %104 = zext nneg i32 %103 to i64
  %105 = shl nuw nsw i64 %104, 52
  %106 = and i64 %69, -9218868437227405313
  %107 = or disjoint i64 %105, %106
  %108 = bitcast i64 %107 to double
  %109 = zext i32 %101 to i64
  %110 = getelementptr inbounds nuw [4 x double], ptr @_ZN17bucle_libm_rt_tan4math31range_reduction_double_internalL24ONE_TWENTY_EIGHT_OVER_PIE, i64 %109
  %111 = load double, ptr %110, align 16, !tbaa !52
  %112 = fneg double %108
  %113 = fmul double %111, %112
  %114 = tail call noundef double @llvm.fma.f64(double %108, double %111, double %113)
  %115 = getelementptr inbounds nuw i8, ptr %110, i64 8
  %116 = load double, ptr %115, align 8, !tbaa !52
  %117 = fmul double %116, %108
  %118 = fneg double %117
  %119 = tail call noundef double @llvm.fma.f64(double %108, double %116, double %118)
  %120 = getelementptr inbounds nuw i8, ptr %110, i64 16
  %121 = load double, ptr %120, align 16, !tbaa !52
  %122 = fmul double %121, %108
  %123 = fneg double %122
  %124 = tail call noundef double @llvm.fma.f64(double %108, double %121, double %123)
  %125 = fadd double %114, %117
  %126 = tail call noundef double @llvm.roundeven.f64(double %125)
  %127 = fsub double %114, %126
  %128 = fadd double %117, %127
  %129 = fadd double %119, %122
  %130 = fsub double %129, %119
  %131 = fsub double %122, %130
  %132 = getelementptr inbounds nuw i8, ptr %110, i64 24
  %133 = load double, ptr %132, align 8, !tbaa !52
  %134 = tail call noundef double @llvm.fma.f64(double %108, double %133, double %124)
  %135 = fadd double %129, %128
  %136 = fsub double %135, %128
  %137 = fsub double %129, %136
  %138 = fadd double %134, %131
  %139 = fadd double %138, %137
  %140 = fmul double %135, 0x3F9921FB54442D18
  %141 = fneg double %140
  %142 = tail call noundef double @llvm.fma.f64(double %135, double 0x3F9921FB54442D18, double %141)
  %143 = tail call noundef double @llvm.fma.f64(double %135, double 0x3C31A62633145C07, double %142)
  %144 = tail call noundef double @llvm.fma.f64(double %139, double 0x3F9921FB54442D18, double %143)
  %145 = fptosi double %126 to i64
  %146 = trunc i64 %145 to i32
  br label %147

147:                                              ; preds = %96, %84, %76
  %.sroa.0.0.i = phi i64 [ 0, %76 ], [ 0, %84 ], [ %109, %96 ]
  %.sroa.55.0.i = phi double [ 0.000000e+00, %76 ], [ 0.000000e+00, %84 ], [ %108, %96 ]
  %.sroa.7.0.i = phi double [ 0.000000e+00, %76 ], [ 0.000000e+00, %84 ], [ %128, %96 ]
  %.sroa.9.0.i = phi double [ 0.000000e+00, %76 ], [ 0.000000e+00, %84 ], [ %124, %96 ]
  %.sroa.11.0.i = phi double [ 0.000000e+00, %76 ], [ 0.000000e+00, %84 ], [ %131, %96 ]
  %.sroa.13.0.i = phi double [ 0.000000e+00, %76 ], [ 0.000000e+00, %84 ], [ %129, %96 ]
  %148 = phi double [ %0, %76 ], [ %88, %84 ], [ %140, %96 ]
  %149 = phi double [ 0.000000e+00, %76 ], [ %91, %84 ], [ %144, %96 ]
  %150 = phi i32 [ 0, %76 ], [ %93, %84 ], [ %146, %96 ]
  %151 = fmul double %148, %148
  %152 = tail call noundef double @llvm.fma.f64(double %151, double 0x3F9664F4882C10FA, double 0x3FABA1BA1BA1BA1C)
  %153 = tail call noundef double @llvm.fma.f64(double %151, double 0x3FC1111111111111, double 0x3FD5555555555555)
  %154 = tail call noundef double @llvm.fma.f64(double %151, double 0x3FE5555555555555, double 1.000000e+00)
  %155 = fmul double %148, %151
  %156 = fmul double %151, %151
  %157 = tail call noundef double @llvm.fma.f64(double %156, double %152, double %153)
  %158 = tail call noundef double @llvm.fma.f64(double %151, double %154, double 1.000000e+00)
  %159 = fmul double %149, %158
  %160 = tail call noundef double @llvm.fma.f64(double %155, double %157, double %159)
  %161 = fadd double %148, %160
  %162 = fsub double %161, %148
  %163 = fsub double %160, %162
  %164 = tail call double @llvm.fabs.f64(double %155)
  %165 = tail call noundef double @llvm.fma.f64(double %164, double 0x3CC0000000000000, double 0x3990000000000000)
  %166 = and i32 %150, 255
  %167 = xor i32 %166, 128
  %168 = zext nneg i32 %167 to i64
  %169 = getelementptr inbounds nuw %"struct.bucle_libm_rt::NumberPair", ptr @_ZN17bucle_libm_rt_tan4math31range_reduction_double_internal17SIN_K_PI_OVER_128E, i64 %168
  %170 = load double, ptr %169, align 16, !tbaa !52
  %171 = getelementptr inbounds nuw i8, ptr %169, i64 8
  %172 = load double, ptr %171, align 8, !tbaa !52
  %173 = add i32 %150, 64
  %174 = and i32 %173, 255
  %175 = zext nneg i32 %174 to i64
  %176 = getelementptr inbounds nuw %"struct.bucle_libm_rt::NumberPair", ptr @_ZN17bucle_libm_rt_tan4math31range_reduction_double_internal17SIN_K_PI_OVER_128E, i64 %175
  %177 = load double, ptr %176, align 16, !tbaa !52
  %178 = getelementptr inbounds nuw i8, ptr %176, i64 8
  %179 = load double, ptr %178, align 8, !tbaa !52
  %180 = fmul double %161, %179
  %181 = fneg double %180
  %182 = tail call noundef double @llvm.fma.f64(double %161, double %179, double %181)
  %183 = tail call noundef double @llvm.fma.f64(double %161, double %177, double %182)
  %184 = tail call noundef double @llvm.fma.f64(double %163, double %179, double %183)
  %185 = fmul double %172, %161
  %186 = fneg double %185
  %187 = tail call noundef double @llvm.fma.f64(double %161, double %172, double %186)
  %188 = tail call noundef double @llvm.fma.f64(double %161, double %170, double %187)
  %189 = tail call noundef double @llvm.fma.f64(double %163, double %172, double %188)
  %190 = fneg double %172
  %191 = fsub double %180, %172
  %192 = fsub double %191, %180
  %193 = fsub double %191, %192
  %194 = fsub double %190, %192
  %195 = fsub double %180, %193
  %196 = fadd double %194, %195
  %197 = fadd double %179, %185
  %198 = fsub double %197, %185
  %199 = fsub double %197, %198
  %200 = fsub double %179, %198
  %201 = fsub double %185, %199
  %202 = fadd double %200, %201
  %203 = fsub double %184, %170
  %204 = fadd double %203, %196
  %205 = fadd double %177, %189
  %206 = fadd double %205, %202
  %207 = fdiv double 1.000000e+00, %197
  %208 = fmul double %191, %207
  %209 = fneg double %208
  %210 = tail call noundef double @llvm.fma.f64(double %197, double %209, double %191)
  %211 = tail call noundef double @llvm.fma.f64(double %206, double %209, double %204)
  %212 = fadd double %210, %211
  %213 = fmul double %207, %212
  %214 = bitcast double %197 to i64
  %215 = and i64 %214, 9218868437227405312
  %216 = sub nuw i64 -9223372036854775808, %215
  %217 = bitcast i64 %216 to double
  %218 = tail call double @llvm.fabs.f64(double %208)
  %219 = tail call noundef double @llvm.fma.f64(double %217, double %218, double 1.000000e+00)
  %220 = fmul double %165, %219
  %221 = fadd double %220, %213
  %222 = fsub double %213, %220
  %223 = fadd double %208, %221
  %224 = fadd double %208, %222
  %225 = fcmp oeq double %223, %224
  br i1 %225, label %_ZN17bucle_libm_rt_tan3tanEd.exit, label %226

226:                                              ; preds = %147
  call void @llvm.lifetime.start.p0(ptr nonnull %59) #36
  store i8 0, ptr %59, align 8, !tbaa !55
  %227 = getelementptr inbounds nuw i8, ptr %59, i64 4
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 4 dereferenceable(20) %227, i8 0, i64 20, i1 false)
  br i1 %73, label %228, label %293

228:                                              ; preds = %226
  call void @llvm.lifetime.start.p0(ptr nonnull %52)
  call void @llvm.lifetime.start.p0(ptr nonnull %53)
  call void @llvm.lifetime.start.p0(ptr nonnull %54)
  call void @llvm.lifetime.start.p0(ptr nonnull %55)
  call void @llvm.lifetime.start.p0(ptr nonnull %57)
  call void @llvm.lifetime.start.p0(ptr nonnull %58)
  call void @llvm.lifetime.start.p0(ptr nonnull %48) #36, !noalias !252
  %229 = getelementptr inbounds nuw i8, ptr %48, i64 4
  %230 = lshr i64 %69, 63
  %231 = trunc nuw nsw i64 %230 to i8
  store i8 %231, ptr %48, align 8, !tbaa !55, !noalias !252
  %232 = trunc nuw nsw i64 %70 to i32
  %233 = and i32 %232, 2047
  %234 = fcmp oeq double %0, 0.000000e+00
  %235 = icmp eq i32 %233, 0
  %236 = add nsw i32 %233, -1075
  %237 = select i1 %235, i32 -1074, i32 %236
  %238 = select i1 %234, i32 -52, i32 %237
  store i32 %238, ptr %229, align 4, !tbaa !255, !noalias !252
  %239 = and i64 %69, 9218868437227405312
  %240 = icmp eq i64 %239, 0
  %241 = and i64 %69, 4503599627370495
  %242 = or disjoint i64 %241, 4503599627370496
  %243 = select i1 %240, i64 %241, i64 %242
  %244 = icmp eq i64 %243, 0
  br i1 %244, label %250, label %245

245:                                              ; preds = %228
  %246 = tail call range(i64 0, 65) i64 @llvm.ctlz.i64(i64 %243, i1 true)
  %247 = trunc nuw nsw i64 %246 to i32
  %reass.sub9 = sub nsw i32 %238, %247
  %248 = add nsw i32 %reass.sub9, -64
  store i32 %248, ptr %229, align 4, !tbaa !255, !noalias !252
  %249 = shl i64 %243, %246
  br label %250

250:                                              ; preds = %245, %228
  %251 = phi i64 [ %249, %245 ], [ 0, %228 ]
  %252 = fmul double %0, 0x40445F306DC9C883
  %253 = tail call noundef double @llvm.roundeven.f64(double %252)
  %254 = fneg double %253
  %255 = bitcast double %254 to i64
  %256 = and i64 %255, 9218868437227405312
  %257 = icmp eq i64 %256, 0
  %258 = and i64 %255, 4503599627370495
  %259 = or disjoint i64 %258, 4503599627370496
  %260 = select i1 %257, i64 %258, i64 %259
  %261 = icmp eq i64 %260, 0
  %262 = tail call range(i64 0, 65) i64 @llvm.ctlz.i64(i64 %260, i1 true)
  %263 = shl i64 %260, %262
  %264 = select i1 %261, i64 0, i64 %263
  %265 = fcmp oeq double %253, 0.000000e+00
  %266 = lshr i64 %255, 52
  %267 = trunc nuw nsw i64 %266 to i32
  %268 = and i32 %267, 2047
  %269 = icmp eq i32 %268, 0
  %270 = add nsw i32 %268, -1075
  %271 = select i1 %269, i32 -1074, i32 %270
  %272 = select i1 %265, i32 -52, i32 %271
  %273 = trunc nuw nsw i64 %262 to i32
  %274 = or disjoint i32 %273, 64
  %275 = select i1 %261, i32 0, i32 %274
  %276 = sub nsw i32 %272, %275
  %277 = lshr i64 %255, 63
  %278 = trunc nuw nsw i64 %277 to i8
  %279 = getelementptr inbounds nuw i8, ptr %48, i64 16
  %280 = getelementptr inbounds nuw i8, ptr %48, i64 8
  store i64 0, ptr %280, align 8, !noalias !252
  store i64 %251, ptr %279, align 8, !tbaa !58, !noalias !252
  call void @llvm.lifetime.start.p0(ptr nonnull %49) #36, !noalias !252
  %281 = getelementptr inbounds nuw i8, ptr %49, i64 4
  store i8 0, ptr %49, align 8, !tbaa !55, !noalias !252
  store i32 -122, ptr %281, align 4, !tbaa !255, !noalias !252
  %282 = getelementptr inbounds nuw i8, ptr %49, i64 16
  %283 = getelementptr inbounds nuw i8, ptr %49, i64 8
  store i64 0, ptr %283, align 8, !noalias !252
  store i64 -6703182060581543936, ptr %282, align 8, !tbaa !58, !noalias !252
  call fastcc void @_ZN17bucle_libm_rt_tan6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %52, ptr noundef nonnull align 8 dereferenceable(24) %48, ptr noundef nonnull align 8 dereferenceable(24) %49), !noalias !252
  call void @llvm.lifetime.end.p0(ptr nonnull %49) #36, !noalias !252
  call void @llvm.lifetime.start.p0(ptr nonnull %50) #36, !noalias !252
  %284 = getelementptr inbounds nuw i8, ptr %50, i64 4
  store i8 1, ptr %50, align 8, !tbaa !55, !noalias !252
  store i32 -174, ptr %284, align 4, !tbaa !255, !noalias !252
  %285 = getelementptr inbounds nuw i8, ptr %50, i64 16
  %286 = getelementptr inbounds nuw i8, ptr %50, i64 8
  store i64 0, ptr %286, align 8, !noalias !252
  store i64 -5953691042273255424, ptr %285, align 8, !tbaa !58, !noalias !252
  call fastcc void @_ZN17bucle_libm_rt_tan6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %54, ptr noundef nonnull align 8 dereferenceable(24) %48, ptr noundef nonnull align 8 dereferenceable(24) %50), !noalias !252
  call void @llvm.lifetime.end.p0(ptr nonnull %50) #36, !noalias !252
  call void @llvm.lifetime.start.p0(ptr nonnull %51) #36, !noalias !252
  %287 = getelementptr inbounds nuw i8, ptr %51, i64 4
  store i8 1, ptr %51, align 8, !tbaa !55, !noalias !252
  store i32 -226, ptr %287, align 4, !tbaa !255, !noalias !252
  %288 = getelementptr inbounds nuw i8, ptr %51, i64 16
  %289 = getelementptr inbounds nuw i8, ptr %51, i64 8
  store i64 0, ptr %289, align 8, !noalias !252
  store i64 -3809412908309651456, ptr %288, align 8, !tbaa !58, !noalias !252
  call fastcc void @_ZN17bucle_libm_rt_tan6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %55, ptr noundef nonnull align 8 dereferenceable(24) %48, ptr noundef nonnull align 8 dereferenceable(24) %51), !noalias !252
  call void @llvm.lifetime.end.p0(ptr nonnull %51) #36, !noalias !252
  store i8 %278, ptr %53, align 8, !tbaa !55, !noalias !252
  %290 = getelementptr inbounds nuw i8, ptr %53, i64 4
  store i32 %276, ptr %290, align 4, !tbaa !29, !noalias !252
  %291 = getelementptr inbounds nuw i8, ptr %53, i64 8
  store i64 0, ptr %291, align 8, !noalias !252
  %292 = getelementptr inbounds nuw i8, ptr %53, i64 16
  store i64 %264, ptr %292, align 8, !tbaa !58, !noalias !252
  call fastcc void @_ZN17bucle_libm_rt_tan6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %57, ptr dead_on_return noundef nonnull %52, ptr dead_on_return noundef nonnull %53), !noalias !252
  call fastcc void @_ZN17bucle_libm_rt_tan6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %58, ptr dead_on_return noundef nonnull %54, ptr dead_on_return noundef nonnull %55), !noalias !252
  call void @llvm.lifetime.start.p0(ptr nonnull %56) #36, !noalias !252
  call fastcc void @_ZN17bucle_libm_rt_tan6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %56, ptr dead_on_return noundef nonnull %57, ptr dead_on_return noundef nonnull %58), !noalias !252
  call fastcc void @_ZN17bucle_libm_rt_tan6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %59, ptr noundef nonnull align 8 dereferenceable(24) %56, ptr noundef nonnull align 8 dereferenceable(24) @__const._ZNK17bucle_libm_rt_tan4math31range_reduction_double_internal19LargeRangeReduction8accurateEv.PI_OVER_128_F128)
  call void @llvm.lifetime.end.p0(ptr nonnull %56) #36, !noalias !252
  call void @llvm.lifetime.end.p0(ptr nonnull %48) #36, !noalias !252
  call void @llvm.lifetime.end.p0(ptr nonnull %52)
  call void @llvm.lifetime.end.p0(ptr nonnull %53)
  call void @llvm.lifetime.end.p0(ptr nonnull %54)
  call void @llvm.lifetime.end.p0(ptr nonnull %55)
  call void @llvm.lifetime.end.p0(ptr nonnull %57)
  call void @llvm.lifetime.end.p0(ptr nonnull %58)
  br label %432

293:                                              ; preds = %226
  call void @llvm.lifetime.start.p0(ptr nonnull %5)
  call void @llvm.lifetime.start.p0(ptr nonnull %6)
  call void @llvm.lifetime.start.p0(ptr nonnull %7)
  call void @llvm.lifetime.start.p0(ptr nonnull %8)
  call void @llvm.lifetime.start.p0(ptr nonnull %9)
  call void @llvm.lifetime.start.p0(ptr nonnull %10)
  call void @llvm.lifetime.start.p0(ptr nonnull %11)
  call void @llvm.lifetime.start.p0(ptr nonnull %13)
  %294 = getelementptr inbounds nuw [4 x double], ptr @_ZN17bucle_libm_rt_tan4math31range_reduction_double_internalL24ONE_TWENTY_EIGHT_OVER_PIE, i64 %.sroa.0.0.i
  %295 = getelementptr inbounds nuw i8, ptr %294, i64 24
  %296 = load double, ptr %295, align 8, !tbaa !52, !noalias !260
  %297 = fmul double %.sroa.55.0.i, %296
  %298 = bitcast double %297 to i64
  %299 = lshr i64 %298, 63
  %300 = trunc nuw nsw i64 %299 to i8
  %301 = lshr i64 %298, 52
  %302 = trunc nuw nsw i64 %301 to i32
  %303 = and i32 %302, 2047
  %304 = fcmp oeq double %297, 0.000000e+00
  %305 = icmp eq i32 %303, 0
  %306 = add nsw i32 %303, -1075
  %307 = select i1 %305, i32 -1074, i32 %306
  %308 = select i1 %304, i32 -52, i32 %307
  %309 = and i64 %298, 9218868437227405312
  %310 = icmp eq i64 %309, 0
  %311 = and i64 %298, 4503599627370495
  %312 = or disjoint i64 %311, 4503599627370496
  %313 = select i1 %310, i64 %311, i64 %312
  %314 = icmp eq i64 %313, 0
  %315 = tail call range(i64 0, 65) i64 @llvm.ctlz.i64(i64 %313, i1 true)
  %316 = trunc nuw nsw i64 %315 to i32
  %317 = or disjoint i32 %316, 64
  %318 = shl i64 %313, %315
  %319 = select i1 %314, i32 0, i32 %317
  %320 = sub nsw i32 %308, %319
  %321 = select i1 %314, i64 0, i64 %318
  %322 = getelementptr inbounds nuw i8, ptr %6, i64 4
  %323 = bitcast double %.sroa.9.0.i to i64
  %324 = lshr i64 %323, 63
  %325 = trunc nuw nsw i64 %324 to i8
  store i8 %325, ptr %6, align 8, !tbaa !55, !noalias !260
  %326 = lshr i64 %323, 52
  %327 = trunc nuw nsw i64 %326 to i32
  %328 = and i32 %327, 2047
  %329 = fcmp oeq double %.sroa.9.0.i, 0.000000e+00
  %330 = icmp eq i32 %328, 0
  %331 = add nsw i32 %328, -1075
  %332 = select i1 %330, i32 -1074, i32 %331
  %333 = select i1 %329, i32 -52, i32 %332
  store i32 %333, ptr %322, align 4, !tbaa !255, !noalias !260
  %334 = and i64 %323, 9218868437227405312
  %335 = icmp eq i64 %334, 0
  %336 = and i64 %323, 4503599627370495
  %337 = or disjoint i64 %336, 4503599627370496
  %338 = select i1 %335, i64 %336, i64 %337
  %339 = icmp eq i64 %338, 0
  br i1 %339, label %345, label %340

340:                                              ; preds = %293
  %341 = tail call range(i64 0, 65) i64 @llvm.ctlz.i64(i64 %338, i1 true)
  %342 = trunc nuw nsw i64 %341 to i32
  %reass.sub = sub nsw i32 %333, %342
  %343 = add nsw i32 %reass.sub, -64
  store i32 %343, ptr %322, align 4, !tbaa !255, !noalias !260
  %344 = shl i64 %338, %341
  br label %345

345:                                              ; preds = %340, %293
  %346 = phi i64 [ %344, %340 ], [ 0, %293 ]
  %347 = getelementptr inbounds nuw i8, ptr %6, i64 16
  %348 = getelementptr inbounds nuw i8, ptr %6, i64 8
  store i64 0, ptr %348, align 8, !noalias !260
  store i64 %346, ptr %347, align 8, !tbaa !58, !noalias !260
  store i8 %300, ptr %7, align 8, !tbaa !55, !noalias !260
  %349 = getelementptr inbounds nuw i8, ptr %7, i64 4
  store i32 %320, ptr %349, align 4, !tbaa !29, !noalias !260
  %350 = getelementptr inbounds nuw i8, ptr %7, i64 8
  store i64 0, ptr %350, align 8, !noalias !260
  %351 = getelementptr inbounds nuw i8, ptr %7, i64 16
  store i64 %321, ptr %351, align 8, !tbaa !58, !noalias !260
  call fastcc void @_ZN17bucle_libm_rt_tan6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %5, ptr dead_on_return noundef nonnull %6, ptr dead_on_return noundef nonnull %7), !noalias !260
  %352 = getelementptr inbounds nuw i8, ptr %9, i64 4
  %353 = bitcast double %.sroa.11.0.i to i64
  %354 = lshr i64 %353, 63
  %355 = trunc nuw nsw i64 %354 to i8
  store i8 %355, ptr %9, align 8, !tbaa !55, !noalias !260
  %356 = lshr i64 %353, 52
  %357 = trunc nuw nsw i64 %356 to i32
  %358 = and i32 %357, 2047
  %359 = fcmp oeq double %.sroa.11.0.i, 0.000000e+00
  %360 = icmp eq i32 %358, 0
  %361 = add nsw i32 %358, -1075
  %362 = select i1 %360, i32 -1074, i32 %361
  %363 = select i1 %359, i32 -52, i32 %362
  store i32 %363, ptr %352, align 4, !tbaa !255, !noalias !260
  %364 = and i64 %353, 9218868437227405312
  %365 = icmp eq i64 %364, 0
  %366 = and i64 %353, 4503599627370495
  %367 = or disjoint i64 %366, 4503599627370496
  %368 = select i1 %365, i64 %366, i64 %367
  %369 = icmp eq i64 %368, 0
  br i1 %369, label %375, label %370

370:                                              ; preds = %345
  %371 = tail call range(i64 0, 65) i64 @llvm.ctlz.i64(i64 %368, i1 true)
  %372 = trunc nuw nsw i64 %371 to i32
  %reass.sub6 = sub nsw i32 %363, %372
  %373 = add nsw i32 %reass.sub6, -64
  store i32 %373, ptr %352, align 4, !tbaa !255, !noalias !260
  %374 = shl i64 %368, %371
  br label %375

375:                                              ; preds = %370, %345
  %376 = phi i64 [ %374, %370 ], [ 0, %345 ]
  %377 = getelementptr inbounds nuw i8, ptr %9, i64 16
  %378 = getelementptr inbounds nuw i8, ptr %9, i64 8
  store i64 0, ptr %378, align 8, !noalias !260
  store i64 %376, ptr %377, align 8, !tbaa !58, !noalias !260
  call fastcc void @_ZN17bucle_libm_rt_tan6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %8, ptr dead_on_return noundef nonnull %9, ptr dead_on_return noundef nonnull %5), !noalias !260
  %379 = getelementptr inbounds nuw i8, ptr %10, i64 4
  %380 = bitcast double %.sroa.7.0.i to i64
  %381 = lshr i64 %380, 63
  %382 = trunc nuw nsw i64 %381 to i8
  store i8 %382, ptr %10, align 8, !tbaa !55, !noalias !260
  %383 = lshr i64 %380, 52
  %384 = trunc nuw nsw i64 %383 to i32
  %385 = and i32 %384, 2047
  %386 = fcmp oeq double %.sroa.7.0.i, 0.000000e+00
  %387 = icmp eq i32 %385, 0
  %388 = add nsw i32 %385, -1075
  %389 = select i1 %387, i32 -1074, i32 %388
  %390 = select i1 %386, i32 -52, i32 %389
  store i32 %390, ptr %379, align 4, !tbaa !255, !noalias !260
  %391 = and i64 %380, 9218868437227405312
  %392 = icmp eq i64 %391, 0
  %393 = and i64 %380, 4503599627370495
  %394 = or disjoint i64 %393, 4503599627370496
  %395 = select i1 %392, i64 %393, i64 %394
  %396 = icmp eq i64 %395, 0
  br i1 %396, label %402, label %397

397:                                              ; preds = %375
  %398 = tail call range(i64 0, 65) i64 @llvm.ctlz.i64(i64 %395, i1 true)
  %399 = trunc nuw nsw i64 %398 to i32
  %reass.sub7 = sub nsw i32 %390, %399
  %400 = add nsw i32 %reass.sub7, -64
  store i32 %400, ptr %379, align 4, !tbaa !255, !noalias !260
  %401 = shl i64 %395, %398
  br label %402

402:                                              ; preds = %397, %375
  %403 = phi i64 [ %401, %397 ], [ 0, %375 ]
  %404 = getelementptr inbounds nuw i8, ptr %10, i64 16
  %405 = getelementptr inbounds nuw i8, ptr %10, i64 8
  store i64 0, ptr %405, align 8, !noalias !260
  store i64 %403, ptr %404, align 8, !tbaa !58, !noalias !260
  %406 = getelementptr inbounds nuw i8, ptr %11, i64 4
  %407 = bitcast double %.sroa.13.0.i to i64
  %408 = lshr i64 %407, 63
  %409 = trunc nuw nsw i64 %408 to i8
  store i8 %409, ptr %11, align 8, !tbaa !55, !noalias !260
  %410 = lshr i64 %407, 52
  %411 = trunc nuw nsw i64 %410 to i32
  %412 = and i32 %411, 2047
  %413 = fcmp oeq double %.sroa.13.0.i, 0.000000e+00
  %414 = icmp eq i32 %412, 0
  %415 = add nsw i32 %412, -1075
  %416 = select i1 %414, i32 -1074, i32 %415
  %417 = select i1 %413, i32 -52, i32 %416
  store i32 %417, ptr %406, align 4, !tbaa !255, !noalias !260
  %418 = and i64 %407, 9218868437227405312
  %419 = icmp eq i64 %418, 0
  %420 = and i64 %407, 4503599627370495
  %421 = or disjoint i64 %420, 4503599627370496
  %422 = select i1 %419, i64 %420, i64 %421
  %423 = icmp eq i64 %422, 0
  br i1 %423, label %_ZNK17bucle_libm_rt_tan4math31range_reduction_double_internal19LargeRangeReduction8accurateEv.exit.i, label %424

424:                                              ; preds = %402
  %425 = tail call range(i64 0, 65) i64 @llvm.ctlz.i64(i64 %422, i1 true)
  %426 = trunc nuw nsw i64 %425 to i32
  %reass.sub8 = sub nsw i32 %417, %426
  %427 = add nsw i32 %reass.sub8, -64
  store i32 %427, ptr %406, align 4, !tbaa !255, !noalias !260
  %428 = shl i64 %422, %425
  br label %_ZNK17bucle_libm_rt_tan4math31range_reduction_double_internal19LargeRangeReduction8accurateEv.exit.i

_ZNK17bucle_libm_rt_tan4math31range_reduction_double_internal19LargeRangeReduction8accurateEv.exit.i: ; preds = %424, %402
  %429 = phi i64 [ %428, %424 ], [ 0, %402 ]
  %430 = getelementptr inbounds nuw i8, ptr %11, i64 16
  %431 = getelementptr inbounds nuw i8, ptr %11, i64 8
  store i64 0, ptr %431, align 8, !noalias !260
  store i64 %429, ptr %430, align 8, !tbaa !58, !noalias !260
  call fastcc void @_ZN17bucle_libm_rt_tan6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %13, ptr dead_on_return noundef nonnull %10, ptr dead_on_return noundef nonnull %11), !noalias !260
  call void @llvm.lifetime.start.p0(ptr nonnull %12) #36, !noalias !260
  call fastcc void @_ZN17bucle_libm_rt_tan6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %12, ptr dead_on_return noundef nonnull %13, ptr dead_on_return noundef nonnull %8), !noalias !260
  call fastcc void @_ZN17bucle_libm_rt_tan6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %59, ptr noundef nonnull align 8 dereferenceable(24) %12, ptr noundef nonnull align 8 dereferenceable(24) @__const._ZNK17bucle_libm_rt_tan4math31range_reduction_double_internal19LargeRangeReduction8accurateEv.PI_OVER_128_F128)
  call void @llvm.lifetime.end.p0(ptr nonnull %12) #36, !noalias !260
  call void @llvm.lifetime.end.p0(ptr nonnull %5)
  call void @llvm.lifetime.end.p0(ptr nonnull %6)
  call void @llvm.lifetime.end.p0(ptr nonnull %7)
  call void @llvm.lifetime.end.p0(ptr nonnull %8)
  call void @llvm.lifetime.end.p0(ptr nonnull %9)
  call void @llvm.lifetime.end.p0(ptr nonnull %10)
  call void @llvm.lifetime.end.p0(ptr nonnull %11)
  call void @llvm.lifetime.end.p0(ptr nonnull %13)
  br label %432

432:                                              ; preds = %_ZNK17bucle_libm_rt_tan4math31range_reduction_double_internal19LargeRangeReduction8accurateEv.exit.i, %250
  call void @llvm.lifetime.start.p0(ptr nonnull %60) #36
  call void @llvm.lifetime.start.p0(ptr nonnull %46) #36, !noalias !263
  call fastcc void @_ZN17bucle_libm_rt_tan6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %46, ptr noundef nonnull align 8 dereferenceable(24) %59, ptr noundef nonnull align 8 dereferenceable(24) %59), !noalias !263
  call void @llvm.lifetime.start.p0(ptr nonnull %47) #36, !noalias !263
  call void @llvm.lifetime.start.p0(ptr nonnull %45) #36, !noalias !266
  call void @llvm.lifetime.start.p0(ptr nonnull %44) #36, !noalias !269
  call void @llvm.lifetime.start.p0(ptr nonnull %43) #36, !noalias !272
  call void @llvm.lifetime.start.p0(ptr nonnull %42) #36, !noalias !275
  call void @llvm.lifetime.start.p0(ptr nonnull %41) #36, !noalias !278
  call void @llvm.lifetime.start.p0(ptr nonnull %40) #36, !noalias !281
  call void @llvm.lifetime.start.p0(ptr nonnull %39) #36, !noalias !284
  call void @llvm.lifetime.start.p0(ptr nonnull %37), !noalias !287
  call void @llvm.lifetime.start.p0(ptr nonnull %38), !noalias !287
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %37, ptr noundef nonnull readonly align 8 dereferenceable(24) getelementptr inbounds nuw (i8, ptr @__const._ZN17bucle_libm_rt_tan12_GLOBAL__N_18tan_evalERKNS_6fputil11DyadicFloatILy128EEE.TAN_COEFFS, i64 168), i64 24, i1 false), !tbaa.struct !57, !noalias !290
  call fastcc void @_ZN17bucle_libm_rt_tan6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %38, ptr noundef nonnull align 8 dereferenceable(24) %46, ptr noundef nonnull align 8 dereferenceable(24) getelementptr inbounds nuw (i8, ptr @__const._ZN17bucle_libm_rt_tan12_GLOBAL__N_18tan_evalERKNS_6fputil11DyadicFloatILy128EEE.TAN_COEFFS, i64 192)), !noalias !290
  call fastcc void @_ZN17bucle_libm_rt_tan6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %39, ptr dead_on_return noundef nonnull %37, ptr dead_on_return noundef nonnull %38), !noalias !284
  call void @llvm.lifetime.end.p0(ptr nonnull %37), !noalias !287
  call void @llvm.lifetime.end.p0(ptr nonnull %38), !noalias !287
  call void @llvm.lifetime.start.p0(ptr nonnull %35), !noalias !284
  call void @llvm.lifetime.start.p0(ptr nonnull %36), !noalias !284
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %35, ptr noundef nonnull readonly align 16 dereferenceable(24) getelementptr inbounds nuw (i8, ptr @__const._ZN17bucle_libm_rt_tan12_GLOBAL__N_18tan_evalERKNS_6fputil11DyadicFloatILy128EEE.TAN_COEFFS, i64 144), i64 24, i1 false), !tbaa.struct !57, !noalias !293
  call fastcc void @_ZN17bucle_libm_rt_tan6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %36, ptr noundef nonnull align 8 dereferenceable(24) %46, ptr noundef nonnull align 8 dereferenceable(24) %39), !noalias !293
  call fastcc void @_ZN17bucle_libm_rt_tan6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %40, ptr dead_on_return noundef nonnull %35, ptr dead_on_return noundef nonnull %36), !noalias !281
  call void @llvm.lifetime.end.p0(ptr nonnull %35), !noalias !284
  call void @llvm.lifetime.end.p0(ptr nonnull %36), !noalias !284
  call void @llvm.lifetime.end.p0(ptr nonnull %39) #36, !noalias !284
  call void @llvm.lifetime.start.p0(ptr nonnull %33), !noalias !281
  call void @llvm.lifetime.start.p0(ptr nonnull %34), !noalias !281
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %33, ptr noundef nonnull readonly align 8 dereferenceable(24) getelementptr inbounds nuw (i8, ptr @__const._ZN17bucle_libm_rt_tan12_GLOBAL__N_18tan_evalERKNS_6fputil11DyadicFloatILy128EEE.TAN_COEFFS, i64 120), i64 24, i1 false), !tbaa.struct !57, !noalias !296
  call fastcc void @_ZN17bucle_libm_rt_tan6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %34, ptr noundef nonnull align 8 dereferenceable(24) %46, ptr noundef nonnull align 8 dereferenceable(24) %40), !noalias !296
  call fastcc void @_ZN17bucle_libm_rt_tan6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %41, ptr dead_on_return noundef nonnull %33, ptr dead_on_return noundef nonnull %34), !noalias !278
  call void @llvm.lifetime.end.p0(ptr nonnull %33), !noalias !281
  call void @llvm.lifetime.end.p0(ptr nonnull %34), !noalias !281
  call void @llvm.lifetime.end.p0(ptr nonnull %40) #36, !noalias !281
  call void @llvm.lifetime.start.p0(ptr nonnull %31), !noalias !278
  call void @llvm.lifetime.start.p0(ptr nonnull %32), !noalias !278
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %31, ptr noundef nonnull readonly align 16 dereferenceable(24) getelementptr inbounds nuw (i8, ptr @__const._ZN17bucle_libm_rt_tan12_GLOBAL__N_18tan_evalERKNS_6fputil11DyadicFloatILy128EEE.TAN_COEFFS, i64 96), i64 24, i1 false), !tbaa.struct !57, !noalias !299
  call fastcc void @_ZN17bucle_libm_rt_tan6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %32, ptr noundef nonnull align 8 dereferenceable(24) %46, ptr noundef nonnull align 8 dereferenceable(24) %41), !noalias !299
  call fastcc void @_ZN17bucle_libm_rt_tan6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %42, ptr dead_on_return noundef nonnull %31, ptr dead_on_return noundef nonnull %32), !noalias !275
  call void @llvm.lifetime.end.p0(ptr nonnull %31), !noalias !278
  call void @llvm.lifetime.end.p0(ptr nonnull %32), !noalias !278
  call void @llvm.lifetime.end.p0(ptr nonnull %41) #36, !noalias !278
  call void @llvm.lifetime.start.p0(ptr nonnull %29), !noalias !275
  call void @llvm.lifetime.start.p0(ptr nonnull %30), !noalias !275
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %29, ptr noundef nonnull readonly align 8 dereferenceable(24) getelementptr inbounds nuw (i8, ptr @__const._ZN17bucle_libm_rt_tan12_GLOBAL__N_18tan_evalERKNS_6fputil11DyadicFloatILy128EEE.TAN_COEFFS, i64 72), i64 24, i1 false), !tbaa.struct !57, !noalias !302
  call fastcc void @_ZN17bucle_libm_rt_tan6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %30, ptr noundef nonnull align 8 dereferenceable(24) %46, ptr noundef nonnull align 8 dereferenceable(24) %42), !noalias !302
  call fastcc void @_ZN17bucle_libm_rt_tan6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %43, ptr dead_on_return noundef nonnull %29, ptr dead_on_return noundef nonnull %30), !noalias !272
  call void @llvm.lifetime.end.p0(ptr nonnull %29), !noalias !275
  call void @llvm.lifetime.end.p0(ptr nonnull %30), !noalias !275
  call void @llvm.lifetime.end.p0(ptr nonnull %42) #36, !noalias !275
  call void @llvm.lifetime.start.p0(ptr nonnull %27), !noalias !272
  call void @llvm.lifetime.start.p0(ptr nonnull %28), !noalias !272
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %27, ptr noundef nonnull readonly align 16 dereferenceable(24) getelementptr inbounds nuw (i8, ptr @__const._ZN17bucle_libm_rt_tan12_GLOBAL__N_18tan_evalERKNS_6fputil11DyadicFloatILy128EEE.TAN_COEFFS, i64 48), i64 24, i1 false), !tbaa.struct !57, !noalias !305
  call fastcc void @_ZN17bucle_libm_rt_tan6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %28, ptr noundef nonnull align 8 dereferenceable(24) %46, ptr noundef nonnull align 8 dereferenceable(24) %43), !noalias !305
  call fastcc void @_ZN17bucle_libm_rt_tan6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %44, ptr dead_on_return noundef nonnull %27, ptr dead_on_return noundef nonnull %28), !noalias !269
  call void @llvm.lifetime.end.p0(ptr nonnull %27), !noalias !272
  call void @llvm.lifetime.end.p0(ptr nonnull %28), !noalias !272
  call void @llvm.lifetime.end.p0(ptr nonnull %43) #36, !noalias !272
  call void @llvm.lifetime.start.p0(ptr nonnull %25), !noalias !269
  call void @llvm.lifetime.start.p0(ptr nonnull %26), !noalias !269
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %25, ptr noundef nonnull readonly align 8 dereferenceable(24) getelementptr inbounds nuw (i8, ptr @__const._ZN17bucle_libm_rt_tan12_GLOBAL__N_18tan_evalERKNS_6fputil11DyadicFloatILy128EEE.TAN_COEFFS, i64 24), i64 24, i1 false), !tbaa.struct !57, !noalias !308
  call fastcc void @_ZN17bucle_libm_rt_tan6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %26, ptr noundef nonnull align 8 dereferenceable(24) %46, ptr noundef nonnull align 8 dereferenceable(24) %44), !noalias !308
  call fastcc void @_ZN17bucle_libm_rt_tan6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %45, ptr dead_on_return noundef nonnull %25, ptr dead_on_return noundef nonnull %26), !noalias !266
  call void @llvm.lifetime.end.p0(ptr nonnull %25), !noalias !269
  call void @llvm.lifetime.end.p0(ptr nonnull %26), !noalias !269
  call void @llvm.lifetime.end.p0(ptr nonnull %44) #36, !noalias !269
  call void @llvm.lifetime.start.p0(ptr nonnull %23), !noalias !266
  call void @llvm.lifetime.start.p0(ptr nonnull %24), !noalias !266
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %23, ptr noundef nonnull readonly align 16 dereferenceable(24) @__const._ZN17bucle_libm_rt_tan12_GLOBAL__N_18tan_evalERKNS_6fputil11DyadicFloatILy128EEE.TAN_COEFFS, i64 24, i1 false), !tbaa.struct !57, !noalias !311
  call fastcc void @_ZN17bucle_libm_rt_tan6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %24, ptr noundef nonnull align 8 dereferenceable(24) %46, ptr noundef nonnull align 8 dereferenceable(24) %45), !noalias !311
  call fastcc void @_ZN17bucle_libm_rt_tan6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %47, ptr dead_on_return noundef nonnull %23, ptr dead_on_return noundef nonnull %24), !noalias !263
  call void @llvm.lifetime.end.p0(ptr nonnull %23), !noalias !266
  call void @llvm.lifetime.end.p0(ptr nonnull %24), !noalias !266
  call void @llvm.lifetime.end.p0(ptr nonnull %45) #36, !noalias !266
  call fastcc void @_ZN17bucle_libm_rt_tan6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %60, ptr noundef nonnull align 8 dereferenceable(24) %59, ptr noundef nonnull align 8 dereferenceable(24) %47)
  call void @llvm.lifetime.end.p0(ptr nonnull %47) #36, !noalias !263
  call void @llvm.lifetime.end.p0(ptr nonnull %46) #36, !noalias !263
  %433 = and i32 %150, 64
  %434 = icmp eq i32 %433, 0
  %435 = and i32 %150, 63
  %436 = sub nuw nsw i32 64, %435
  %437 = select i1 %434, i32 %435, i32 %436
  %438 = zext nneg i32 %437 to i64
  %439 = getelementptr inbounds nuw %"struct.bucle_libm_rt::fputil::DyadicFloat", ptr @_ZN17bucle_libm_rt_tan4math31range_reduction_double_internalL22SIN_K_PI_OVER_128_F128E, i64 %438
  %440 = getelementptr inbounds nuw i8, ptr %439, i64 1
  %441 = and i32 %150, 128
  %442 = icmp ne i32 %441, 0
  %443 = zext i1 %442 to i8
  %444 = select i1 %434, i32 %436, i32 %435
  %445 = zext nneg i32 %444 to i64
  %446 = getelementptr inbounds nuw %"struct.bucle_libm_rt::fputil::DyadicFloat", ptr @_ZN17bucle_libm_rt_tan4math31range_reduction_double_internalL22SIN_K_PI_OVER_128_F128E, i64 %445
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %61, ptr noundef nonnull align 8 dereferenceable(24) %446, i64 24, i1 false)
  %447 = and i32 %173, 128
  %448 = icmp eq i32 %447, 0
  br i1 %448, label %450, label %449

449:                                              ; preds = %432
  store i8 1, ptr %61, align 8
  br label %450

450:                                              ; preds = %449, %432
  call void @llvm.lifetime.start.p0(ptr nonnull %62) #36
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %62, ptr noundef nonnull align 8 dereferenceable(24) %439, i64 24, i1 false), !tbaa.struct !57
  %451 = icmp eq i32 %441, 0
  br i1 %451, label %452, label %453

452:                                              ; preds = %450
  store i8 1, ptr %62, align 8, !tbaa !55, !alias.scope !314
  br label %453

453:                                              ; preds = %452, %450
  call void @llvm.lifetime.start.p0(ptr nonnull %63) #36
  store i8 %443, ptr %64, align 8, !tbaa !55
  %454 = getelementptr inbounds nuw i8, ptr %64, i64 1
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(23) %454, ptr noundef nonnull align 1 dereferenceable(23) %440, i64 23, i1 false)
  call fastcc void @_ZN17bucle_libm_rt_tan6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %65, ptr noundef nonnull align 8 dereferenceable(24) %61, ptr noundef nonnull align 8 dereferenceable(24) %60)
  call fastcc void @_ZN17bucle_libm_rt_tan6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %63, ptr dead_on_return noundef nonnull %64, ptr dead_on_return noundef nonnull %65)
  call fastcc void @_ZN17bucle_libm_rt_tan6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %66, ptr noundef nonnull align 8 dereferenceable(24) %62, ptr noundef nonnull align 8 dereferenceable(24) %60)
  call fastcc void @_ZN17bucle_libm_rt_tan6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %68, ptr dead_on_return noundef nonnull %61, ptr dead_on_return noundef nonnull %66)
  call void @llvm.lifetime.start.p0(ptr nonnull %67) #36
  call void @llvm.lifetime.start.p0(ptr nonnull %17)
  call void @llvm.lifetime.start.p0(ptr nonnull %18)
  call void @llvm.lifetime.start.p0(ptr nonnull %21)
  call void @llvm.lifetime.start.p0(ptr nonnull %22)
  call void @llvm.lifetime.start.p0(ptr nonnull %14) #36, !noalias !317
  %455 = getelementptr inbounds nuw i8, ptr %14, i64 4
  %456 = bitcast double %207 to i64
  %457 = lshr i64 %456, 63
  %458 = trunc nuw nsw i64 %457 to i8
  store i8 %458, ptr %14, align 8, !tbaa !55, !noalias !317
  %459 = lshr i64 %456, 52
  %460 = trunc nuw nsw i64 %459 to i32
  %461 = and i32 %460, 2047
  %462 = fcmp oeq double %207, 0.000000e+00
  %463 = icmp eq i32 %461, 0
  %464 = add nsw i32 %461, -1075
  %465 = select i1 %463, i32 -1074, i32 %464
  %466 = select i1 %462, i32 -52, i32 %465
  store i32 %466, ptr %455, align 4, !tbaa !255, !noalias !317
  %467 = and i64 %456, 9218868437227405312
  %468 = icmp eq i64 %467, 0
  %469 = and i64 %456, 4503599627370495
  %470 = or disjoint i64 %469, 4503599627370496
  %471 = select i1 %468, i64 %469, i64 %470
  %472 = icmp eq i64 %471, 0
  br i1 %472, label %478, label %473

473:                                              ; preds = %453
  %474 = tail call range(i64 0, 65) i64 @llvm.ctlz.i64(i64 %471, i1 true)
  %475 = trunc nuw nsw i64 %474 to i32
  %reass.sub10 = sub nsw i32 %466, %475
  %476 = add nsw i32 %reass.sub10, -64
  store i32 %476, ptr %455, align 4, !tbaa !255, !noalias !317
  %477 = shl i64 %471, %474
  br label %478

478:                                              ; preds = %473, %453
  %479 = phi i64 [ %477, %473 ], [ 0, %453 ]
  %480 = getelementptr inbounds nuw i8, ptr %14, i64 16
  %481 = getelementptr inbounds nuw i8, ptr %14, i64 8
  store i64 0, ptr %481, align 8, !noalias !317
  store i64 %479, ptr %480, align 8, !tbaa !58, !noalias !317
  %482 = load i8, ptr %68, align 8, !tbaa !55, !noalias !317
  %483 = and i8 %482, 1
  %484 = xor i8 %483, 1
  store i8 %484, ptr %68, align 8, !tbaa !55, !noalias !317
  call void @llvm.lifetime.start.p0(ptr nonnull %15) #36, !noalias !317
  call void @llvm.lifetime.start.p0(ptr nonnull %16) #36, !noalias !317
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %17, ptr noundef nonnull align 8 dereferenceable(24) @__const._ZN17bucle_libm_rt_tan12_GLOBAL__N_118newton_raphson_divERKNS_6fputil11DyadicFloatILy128EEES3_d.TWO, i64 24, i1 false), !tbaa.struct !57, !noalias !317
  call fastcc void @_ZN17bucle_libm_rt_tan6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %18, ptr noundef nonnull align 8 dereferenceable(24) %68, ptr noundef nonnull align 8 dereferenceable(24) %14), !noalias !317
  call fastcc void @_ZN17bucle_libm_rt_tan6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %16, ptr dead_on_return noundef nonnull %17, ptr dead_on_return noundef nonnull %18), !noalias !317
  call fastcc void @_ZN17bucle_libm_rt_tan6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %15, ptr noundef nonnull align 8 dereferenceable(24) %14, ptr noundef nonnull align 8 dereferenceable(24) %16), !noalias !317
  call void @llvm.lifetime.end.p0(ptr nonnull %16) #36, !noalias !317
  call void @llvm.lifetime.start.p0(ptr nonnull %19) #36, !noalias !317
  call void @llvm.lifetime.start.p0(ptr nonnull %20) #36, !noalias !317
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %21, ptr noundef nonnull align 8 dereferenceable(24) @__const._ZN17bucle_libm_rt_tan12_GLOBAL__N_118newton_raphson_divERKNS_6fputil11DyadicFloatILy128EEES3_d.TWO, i64 24, i1 false), !tbaa.struct !57, !noalias !317
  call fastcc void @_ZN17bucle_libm_rt_tan6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %22, ptr noundef nonnull align 8 dereferenceable(24) %68, ptr noundef nonnull align 8 dereferenceable(24) %15), !noalias !317
  call fastcc void @_ZN17bucle_libm_rt_tan6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %20, ptr dead_on_return noundef nonnull %21, ptr dead_on_return noundef nonnull %22), !noalias !317
  call fastcc void @_ZN17bucle_libm_rt_tan6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %19, ptr noundef nonnull align 8 dereferenceable(24) %15, ptr noundef nonnull align 8 dereferenceable(24) %20), !noalias !317
  call void @llvm.lifetime.end.p0(ptr nonnull %20) #36, !noalias !317
  call fastcc void @_ZN17bucle_libm_rt_tan6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %67, ptr noundef nonnull align 8 dereferenceable(24) %63, ptr noundef nonnull align 8 dereferenceable(24) %19)
  call void @llvm.lifetime.end.p0(ptr nonnull %19) #36, !noalias !317
  call void @llvm.lifetime.end.p0(ptr nonnull %15) #36, !noalias !317
  call void @llvm.lifetime.end.p0(ptr nonnull %14) #36, !noalias !317
  call void @llvm.lifetime.end.p0(ptr nonnull %17)
  call void @llvm.lifetime.end.p0(ptr nonnull %18)
  call void @llvm.lifetime.end.p0(ptr nonnull %21)
  call void @llvm.lifetime.end.p0(ptr nonnull %22)
  %485 = getelementptr inbounds nuw i8, ptr %67, i64 8
  %486 = load i64, ptr %485, align 8, !tbaa !72
  %487 = icmp eq i64 %486, 0
  %488 = getelementptr inbounds nuw i8, ptr %67, i64 16
  %489 = load i64, ptr %488, align 8
  %490 = icmp eq i64 %489, 0
  %491 = select i1 %487, i1 %490, i1 false
  br i1 %491, label %492, label %497

492:                                              ; preds = %478
  %493 = load i8, ptr %67, align 8, !tbaa !55
  %494 = zext i8 %493 to i64
  %495 = shl i64 %494, 63
  %496 = bitcast i64 %495 to double
  br label %_ZNK17bucle_libm_rt_tan6fputil11DyadicFloatILy128EE7fast_asIdLb0EvEET_v.exit.i

497:                                              ; preds = %478
  %498 = getelementptr inbounds nuw i8, ptr %67, i64 4
  %499 = load i32, ptr %498, align 4, !tbaa !255
  %500 = add i32 %499, 1150
  %501 = icmp sgt i32 %500, 2046
  br i1 %501, label %502, label %507

502:                                              ; preds = %497
  %503 = load i8, ptr %67, align 8, !tbaa !55
  %504 = trunc nuw i8 %503 to i1
  %505 = select i1 %504, double 0xFFE0000000000000, double 0x7FE0000000000000
  call void @llvm.lifetime.start.p0(ptr nonnull %4)
  store volatile double 2.000000e+00, ptr %4, align 8, !tbaa !52
  %.0..0..0..0..0..0..0..0..i.i = load volatile double, ptr %4, align 8, !tbaa !52
  %506 = fmul double %505, %.0..0..0..0..0..0..0..0..i.i
  call void @llvm.lifetime.end.p0(ptr nonnull %4)
  br label %_ZNK17bucle_libm_rt_tan6fputil11DyadicFloatILy128EE7fast_asIdLb0EvEET_v.exit.i

507:                                              ; preds = %497
  %508 = icmp slt i32 %500, 1
  %509 = sub i32 -1074, %499
  %510 = select i1 %508, i32 %509, i32 75
  %511 = select i1 %508, i32 1023, i32 %500
  %512 = add i32 %511, -54
  %513 = icmp ugt i32 %510, 127
  br i1 %513, label %534, label %514

514:                                              ; preds = %507
  call void @llvm.lifetime.start.p0(ptr nonnull %3)
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %3, ptr noundef nonnull readonly align 8 dereferenceable(16) %485, i64 16, i1 false), !tbaa.struct !107, !noalias !320
  %515 = icmp eq i32 %510, 0
  br i1 %515, label %516, label %518

516:                                              ; preds = %514
  %517 = load i64, ptr %3, align 8, !noalias !320
  br label %531

518:                                              ; preds = %514
  %519 = zext nneg i32 %510 to i64
  %520 = lshr i64 %519, 6
  %521 = and i64 %519, 63
  %522 = icmp eq i64 %521, 0
  %523 = getelementptr inbounds nuw i64, ptr %3, i64 %520
  %524 = load i64, ptr %523, align 8, !tbaa !72, !noalias !323
  %525 = icmp eq i64 %520, 0
  %526 = getelementptr inbounds nuw i8, ptr %3, i64 8
  %527 = load i64, ptr %526, align 8, !noalias !320
  %528 = select i1 %525, i64 %527, i64 0
  %529 = tail call i64 @llvm.fshr.i64(i64 %528, i64 %524, i64 %519)
  %530 = select i1 %522, i64 %524, i64 %529
  br label %531

531:                                              ; preds = %518, %516
  %532 = phi i64 [ %517, %516 ], [ %530, %518 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %3)
  %533 = and i64 %532, 4503599627370495
  br label %534

534:                                              ; preds = %531, %507
  %535 = phi i64 [ %533, %531 ], [ 0, %507 ]
  %536 = load i8, ptr %67, align 8, !tbaa !55
  %537 = zext i32 %511 to i64
  %538 = trunc nuw i8 %536 to i1
  %539 = shl i64 %537, 52
  %540 = or disjoint i64 %539, %535
  %541 = or i64 %540, -9223372036854775808
  %542 = and i64 %539, 9218868437227405312
  %543 = or disjoint i64 %535, %542
  %544 = select i1 %538, i64 %541, i64 %543
  %545 = bitcast i64 %544 to double
  %546 = add i32 %510, -1
  %547 = icmp ugt i32 %546, 127
  br i1 %547, label %572, label %548

548:                                              ; preds = %534
  %549 = zext nneg i32 %546 to i64
  call void @llvm.lifetime.start.p0(ptr nonnull %2)
  store i64 1, ptr %2, align 8, !noalias !326
  %550 = getelementptr inbounds nuw i8, ptr %2, i64 8
  store i64 0, ptr %550, align 8, !tbaa !58, !noalias !326
  %551 = icmp eq i32 %546, 0
  br i1 %551, label %569, label %552

552:                                              ; preds = %548
  %553 = lshr i64 %549, 6
  %554 = and i64 %549, 63
  %555 = xor i64 %553, 1
  %556 = getelementptr inbounds nuw i64, ptr %2, i64 %555
  %557 = load i64, ptr %556, align 8, !tbaa !72, !noalias !329
  %558 = icmp eq i64 %553, 0
  br i1 %558, label %561, label %559

559:                                              ; preds = %552
  %560 = shl i64 %557, %554
  br label %565

561:                                              ; preds = %552
  %562 = icmp eq i64 %554, 0
  %563 = tail call i64 @llvm.fshl.i64(i64 %557, i64 1, i64 %549)
  %564 = select i1 %562, i64 %557, i64 %563
  br label %565

565:                                              ; preds = %561, %559
  %566 = phi i64 [ %564, %561 ], [ %560, %559 ]
  %567 = phi i64 [ 1, %561 ], [ 0, %559 ]
  %568 = shl nuw i64 %567, %554
  br label %569

569:                                              ; preds = %565, %548
  %570 = phi i64 [ %566, %565 ], [ 0, %548 ]
  %571 = phi i64 [ %568, %565 ], [ 1, %548 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %2)
  br label %572

572:                                              ; preds = %569, %534
  %573 = phi i64 [ %570, %569 ], [ 0, %534 ]
  %574 = phi i64 [ %571, %569 ], [ 0, %534 ]
  %575 = tail call { i64, i1 } @llvm.usub.with.overflow.i64(i64 %574, i64 1)
  %576 = extractvalue { i64, i1 } %575, 1
  %577 = extractvalue { i64, i1 } %575, 0
  %578 = sext i1 %576 to i64
  %579 = add i64 %573, %578
  %580 = and i64 %574, %486
  %581 = and i64 %573, %489
  %582 = icmp eq i64 %580, 0
  %583 = icmp eq i64 %581, 0
  %584 = select i1 %582, i1 %583, i1 false
  %585 = and i64 %577, %486
  %586 = and i64 %579, %489
  %587 = icmp ne i64 %585, 0
  %588 = icmp ne i64 %586, 0
  %589 = select i1 %587, i1 true, i1 %588
  %590 = select i1 %584, i32 0, i32 2
  %591 = zext i1 %589 to i32
  %592 = or disjoint i32 %590, %591
  %593 = icmp slt i32 %512, 1
  br i1 %593, label %594, label %610

594:                                              ; preds = %572
  %595 = sub i32 1078, %511
  %596 = zext i32 %595 to i64
  %597 = shl i64 %596, 52
  %598 = and i64 %597, 9218868437227405312
  %599 = bitcast i64 %598 to double
  %600 = add nsw i32 %511, 968
  %601 = zext i32 %600 to i64
  %602 = shl i64 %601, 52
  %603 = and i64 %602, 9218868437227405312
  %604 = bitcast i64 %603 to double
  %605 = select i1 %538, double 0x8010000000000000, double 0x10000000000000
  %606 = uitofp nneg i32 %592 to double
  %607 = fmul double %599, %545
  %608 = tail call noundef double @llvm.fma.f64(double %605, double %606, double %607)
  %609 = fmul double %608, %604
  br label %_ZNK17bucle_libm_rt_tan6fputil11DyadicFloatILy128EE7fast_asIdLb0EvEET_v.exit.i

610:                                              ; preds = %572
  %611 = zext nneg i32 %512 to i64
  %612 = shl i64 %611, 52
  %613 = or i64 %612, -9223372036854775808
  %614 = and i64 %612, 9218868437227405312
  %615 = select i1 %538, i64 %613, i64 %614
  %616 = bitcast i64 %615 to double
  %617 = uitofp nneg i32 %592 to double
  %618 = tail call noundef double @llvm.fma.f64(double %616, double %617, double %545)
  br i1 %508, label %619, label %_ZNK17bucle_libm_rt_tan6fputil11DyadicFloatILy128EE7fast_asIdLb0EvEET_v.exit.i

619:                                              ; preds = %610
  %620 = bitcast double %618 to i64
  %621 = sub i64 %620, %539
  %622 = bitcast i64 %621 to double
  br label %_ZNK17bucle_libm_rt_tan6fputil11DyadicFloatILy128EE7fast_asIdLb0EvEET_v.exit.i

_ZNK17bucle_libm_rt_tan6fputil11DyadicFloatILy128EE7fast_asIdLb0EvEET_v.exit.i: ; preds = %619, %610, %594, %502, %492
  %623 = phi double [ %496, %492 ], [ %506, %502 ], [ %609, %594 ], [ %622, %619 ], [ %618, %610 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %67) #36
  call void @llvm.lifetime.end.p0(ptr nonnull %63) #36
  call void @llvm.lifetime.end.p0(ptr nonnull %62) #36
  call void @llvm.lifetime.end.p0(ptr nonnull %60) #36
  call void @llvm.lifetime.end.p0(ptr nonnull %59) #36
  br label %_ZN17bucle_libm_rt_tan3tanEd.exit

_ZN17bucle_libm_rt_tan3tanEd.exit:                ; preds = %80, %82, %94, %147, %_ZNK17bucle_libm_rt_tan6fputil11DyadicFloatILy128EE7fast_asIdLb0EvEET_v.exit.i
  %624 = phi double [ %81, %80 ], [ %83, %82 ], [ %223, %147 ], [ %623, %_ZNK17bucle_libm_rt_tan6fputil11DyadicFloatILy128EE7fast_asIdLb0EvEET_v.exit.i ], [ 0x7FF8000000000000, %94 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %61)
  call void @llvm.lifetime.end.p0(ptr nonnull %64)
  call void @llvm.lifetime.end.p0(ptr nonnull %65)
  call void @llvm.lifetime.end.p0(ptr nonnull %66)
  call void @llvm.lifetime.end.p0(ptr nonnull %68)
  ret double %624
}

; Function Attrs: inlinehint mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define internal fastcc void @_ZN17bucle_libm_rt_tan6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind noalias nonnull writable writeonly sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 captures(none) initializes((0, 1), (4, 24)) %0, ptr noundef nonnull readonly align 8 captures(none) dereferenceable(24) %1, ptr noundef nonnull readonly align 8 captures(none) dereferenceable(24) %2) unnamed_addr #19 {
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 4
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %6 = load i8, ptr %1, align 8, !tbaa !55
  %7 = load i8, ptr %2, align 8, !tbaa !55
  %8 = xor i8 %7, %6
  %9 = and i8 %8, 1
  store i8 %9, ptr %0, align 8, !tbaa !55
  %10 = getelementptr inbounds nuw i8, ptr %1, i64 4
  %11 = load i32, ptr %10, align 4, !tbaa !255
  %12 = getelementptr inbounds nuw i8, ptr %2, i64 4
  %13 = load i32, ptr %12, align 4, !tbaa !255
  %14 = add i32 %13, %11
  %15 = add i32 %14, 128
  store i32 %15, ptr %4, align 4, !tbaa !255
  %16 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %17 = load i64, ptr %16, align 8, !tbaa !72
  %18 = icmp eq i64 %17, 0
  %19 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %20 = load i64, ptr %19, align 8
  %21 = icmp eq i64 %20, 0
  %22 = select i1 %18, i1 %21, i1 false
  br i1 %22, label %123, label %23

23:                                               ; preds = %3
  %24 = getelementptr inbounds nuw i8, ptr %2, i64 8
  %25 = load i64, ptr %24, align 8, !tbaa !72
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
  store i64 %116, ptr %117, align 8, !tbaa !58
  %118 = icmp sgt i64 %116, -1
  br i1 %118, label %119, label %124

119:                                              ; preds = %31
  %120 = add i32 %14, 127
  store i32 %120, ptr %4, align 4, !tbaa !255
  %121 = tail call i64 @llvm.fshl.i64(i64 %116, i64 %113, i64 1)
  %122 = shl i64 %113, 1
  store i64 %122, ptr %5, align 8
  store i64 %121, ptr %117, align 8, !tbaa !58
  br label %124

123:                                              ; preds = %23, %3
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %5, i8 0, i64 16, i1 false)
  br label %124

124:                                              ; preds = %31, %119, %123
  ret void
}

; Function Attrs: inlinehint mustprogress nofree norecurse nosync nounwind willreturn memory(read, argmem: readwrite, inaccessiblemem: write, target_mem0: none, target_mem1: none) uwtable
define internal fastcc void @_ZN17bucle_libm_rt_tan6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind noalias nonnull writable writeonly sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 captures(none) initializes((0, 1), (4, 24)) %0, ptr dead_on_return noundef nonnull captures(none) %1, ptr dead_on_return noundef nonnull captures(none) %2) unnamed_addr #18 {
  %4 = alloca %"struct.bucle_libm_rt::cpp::array", align 8
  %5 = alloca %"struct.bucle_libm_rt::cpp::array", align 8
  %6 = alloca %"struct.bucle_libm_rt::cpp::array", align 8
  %7 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %8 = load i64, ptr %7, align 8, !tbaa !72
  %9 = icmp eq i64 %8, 0
  %10 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %11 = load i64, ptr %10, align 8
  %12 = icmp eq i64 %11, 0
  %13 = select i1 %9, i1 %12, i1 false
  br i1 %13, label %14, label %15

14:                                               ; preds = %3
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %0, ptr noundef nonnull align 8 dereferenceable(24) %2, i64 24, i1 false), !tbaa.struct !57
  br label %179

15:                                               ; preds = %3
  %16 = getelementptr inbounds nuw i8, ptr %2, i64 8
  %17 = load i64, ptr %16, align 8, !tbaa !72
  %18 = icmp eq i64 %17, 0
  %19 = getelementptr inbounds nuw i8, ptr %2, i64 16
  %20 = load i64, ptr %19, align 8
  %21 = icmp eq i64 %20, 0
  %22 = select i1 %18, i1 %21, i1 false
  br i1 %22, label %23, label %24

23:                                               ; preds = %15
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %0, ptr noundef nonnull align 8 dereferenceable(24) %1, i64 24, i1 false), !tbaa.struct !57
  br label %179

24:                                               ; preds = %15
  %25 = getelementptr inbounds nuw i8, ptr %1, i64 4
  %26 = load i32, ptr %25, align 4, !tbaa !255
  %27 = getelementptr inbounds nuw i8, ptr %2, i64 4
  %28 = load i32, ptr %27, align 4, !tbaa !255
  %29 = icmp sgt i32 %26, %28
  br i1 %29, label %30, label %49

30:                                               ; preds = %24
  %31 = sub i32 %26, %28
  %32 = icmp ult i32 %31, 128
  br i1 %32, label %33, label %48

33:                                               ; preds = %30
  store i32 %26, ptr %27, align 4, !tbaa !255
  call void @llvm.lifetime.start.p0(ptr nonnull %6)
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %6, ptr noundef nonnull align 8 dereferenceable(16) %16, i64 16, i1 false), !tbaa.struct !107
  %34 = zext nneg i32 %31 to i64
  %35 = lshr i64 %34, 6
  %36 = and i64 %34, 63
  %37 = icmp eq i64 %36, 0
  %38 = getelementptr inbounds nuw i64, ptr %6, i64 %35
  %39 = load i64, ptr %38, align 8, !tbaa !72, !noalias !332
  %40 = icmp eq i64 %35, 0
  %41 = getelementptr inbounds nuw i8, ptr %6, i64 8
  %42 = load i64, ptr %41, align 8
  %43 = select i1 %40, i64 %42, i64 0
  %44 = tail call i64 @llvm.fshr.i64(i64 %43, i64 %39, i64 %34)
  %45 = select i1 %37, i64 %39, i64 %44
  %46 = tail call i64 @llvm.fshr.i64(i64 0, i64 %43, i64 %34)
  %47 = select i1 %37, i64 %43, i64 %46
  store i64 %45, ptr %16, align 8
  store i64 %47, ptr %19, align 8, !tbaa !58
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
  store i32 %28, ptr %25, align 4, !tbaa !255
  call void @llvm.lifetime.start.p0(ptr nonnull %5)
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %5, ptr noundef nonnull align 8 dereferenceable(16) %7, i64 16, i1 false), !tbaa.struct !107
  %55 = zext nneg i32 %52 to i64
  %56 = lshr i64 %55, 6
  %57 = and i64 %55, 63
  %58 = icmp eq i64 %57, 0
  %59 = getelementptr inbounds nuw i64, ptr %5, i64 %56
  %60 = load i64, ptr %59, align 8, !tbaa !72, !noalias !335
  %61 = icmp eq i64 %56, 0
  %62 = getelementptr inbounds nuw i8, ptr %5, i64 8
  %63 = load i64, ptr %62, align 8
  %64 = select i1 %61, i64 %63, i64 0
  %65 = tail call i64 @llvm.fshr.i64(i64 %64, i64 %60, i64 %55)
  %66 = select i1 %58, i64 %60, i64 %65
  %67 = tail call i64 @llvm.fshr.i64(i64 0, i64 %64, i64 %55)
  %68 = select i1 %58, i64 %64, i64 %67
  store i64 %66, ptr %7, align 8
  store i64 %68, ptr %10, align 8, !tbaa !58
  call void @llvm.lifetime.end.p0(ptr nonnull %5)
  br label %70

69:                                               ; preds = %51
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 4 dereferenceable(20) %25, i8 0, i64 20, i1 false)
  br label %70

70:                                               ; preds = %69, %54, %48, %33, %49
  %71 = load i8, ptr %1, align 8, !tbaa !55
  %72 = load i8, ptr %2, align 8, !tbaa !55
  %73 = xor i8 %72, %71
  %74 = and i8 %73, 1
  %75 = icmp eq i8 %74, 0
  br i1 %75, label %76, label %105

76:                                               ; preds = %70
  %77 = load i32, ptr %25, align 4, !tbaa !255
  %78 = load i64, ptr %7, align 8
  %79 = load i64, ptr %10, align 8, !tbaa !58
  %80 = load i64, ptr %16, align 8, !tbaa !72
  %81 = tail call { i64, i1 } @llvm.uadd.with.overflow.i64(i64 %78, i64 %80)
  %82 = extractvalue { i64, i1 } %81, 1
  %83 = extractvalue { i64, i1 } %81, 0
  %84 = zext i1 %82 to i64
  %85 = load i64, ptr %19, align 8, !tbaa !72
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
  store i8 %71, ptr %0, align 8, !tbaa !55
  %102 = getelementptr inbounds nuw i8, ptr %0, i64 4
  store i32 %101, ptr %102, align 4, !tbaa !29
  %103 = getelementptr inbounds nuw i8, ptr %0, i64 8
  store i64 %100, ptr %103, align 8
  %104 = getelementptr inbounds nuw i8, ptr %0, i64 16
  store i64 %99, ptr %104, align 8, !tbaa !58
  br label %179

105:                                              ; preds = %70
  %106 = load i64, ptr %10, align 8, !tbaa !72
  %107 = load i64, ptr %19, align 8, !tbaa !72
  %108 = icmp eq i64 %106, %107
  %109 = load i64, ptr %7, align 8
  %110 = load i64, ptr %16, align 8, !tbaa !72, !noalias !338
  br i1 %108, label %111, label %113, !llvm.loop !341

111:                                              ; preds = %105
  %112 = icmp eq i64 %109, %110
  br i1 %112, label %117, label %113, !llvm.loop !341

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
  %135 = load i32, ptr %134, align 4, !tbaa !255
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
  store i64 %132, ptr %149, align 8, !tbaa !58
  %150 = icmp eq i32 %146, 0
  br i1 %150, label %169, label %151

151:                                              ; preds = %140
  %152 = lshr i64 %148, 6
  %153 = and i64 %148, 63
  %154 = icmp samesign ult i32 %146, 128
  tail call void @llvm.assume(i1 %154)
  %155 = xor i64 %152, 1
  %156 = getelementptr inbounds nuw i64, ptr %4, i64 %155
  %157 = load i64, ptr %156, align 8, !tbaa !72, !noalias !342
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
  store i8 %131, ptr %0, align 8, !tbaa !55
  %176 = getelementptr inbounds nuw i8, ptr %0, i64 4
  store i32 %175, ptr %176, align 4, !tbaa !29
  %177 = getelementptr inbounds nuw i8, ptr %0, i64 8
  store i64 %174, ptr %177, align 8
  %178 = getelementptr inbounds nuw i8, ptr %0, i64 16
  store i64 %173, ptr %178, align 8, !tbaa !58
  br label %179

179:                                              ; preds = %98, %172, %23, %14
  ret void
}

; Function Attrs: mustprogress nofree noinline norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef double @bucle_libm_pow(double noundef %0, double noundef %1) local_unnamed_addr #23 {
  %3 = bitcast double %0 to i64
  %4 = bitcast double %1 to i64
  %5 = icmp sgt i64 %3, -1
  %6 = icmp slt i64 %4, 0
  %7 = tail call double @llvm.fabs.f64(double %0)
  %8 = bitcast double %7 to i64
  %9 = tail call double @llvm.fabs.f64(double %1)
  %10 = bitcast double %9 to i64
  %11 = and i64 %3, 4503599627370495
  %12 = and i64 %4, 4503599627370495
  %13 = lshr i64 %3, 52
  %14 = trunc nuw nsw i64 %13 to i32
  %15 = and i32 %14, 2047
  %16 = add nsw i32 %15, -1023
  %17 = sitofp i32 %16 to double
  %18 = icmp samesign ugt i64 %8, 9218868437227405312
  %19 = and i64 %8, 9221120237041090560
  %20 = icmp ne i64 %19, 9221120237041090560
  %21 = and i1 %18, %20
  br i1 %21, label %_ZN17bucle_libm_rt_pow3powEdd.exit, label %22

22:                                               ; preds = %2
  %23 = icmp samesign ugt i64 %10, 9218868437227405312
  %24 = and i64 %10, 9221120237041090560
  %25 = icmp ne i64 %24, 9221120237041090560
  %26 = and i1 %23, %25
  br i1 %26, label %_ZN17bucle_libm_rt_pow3powEdd.exit, label %27

27:                                               ; preds = %22
  %28 = icmp eq i64 %12, 0
  %29 = icmp samesign ugt i64 %10, 4888456257178775634
  %30 = icmp eq i64 %3, 4607182418800017408
  %31 = icmp ugt i64 %3, 9218868437227405311
  %32 = or i1 %30, %31
  %33 = or i1 %32, %29
  %34 = or i1 %28, %33
  %35 = icmp samesign ult i64 %3, 4503599627370496
  %36 = select i1 %34, i1 true, i1 %35
  br i1 %36, label %37, label %140

37:                                               ; preds = %27
  %38 = fcmp oeq double %1, 0.000000e+00
  br i1 %38, label %_ZN17bucle_libm_rt_pow3powEdd.exit, label %39

39:                                               ; preds = %37
  switch i64 %10, label %59 [
    i64 4602678819172646912, label %40
    i64 4607182418800017408, label %52
    i64 4611686018427387904, label %55
  ]

40:                                               ; preds = %39
  %41 = fcmp oeq double %0, 0.000000e+00
  %42 = icmp eq i64 %3, -4503599627370496
  %43 = or i1 %41, %42
  br i1 %43, label %44, label %48

44:                                               ; preds = %40
  %45 = fmul double %0, %0
  %46 = fdiv double 1.000000e+00, %45
  %47 = select i1 %6, double %46, double %45
  br label %_ZN17bucle_libm_rt_pow3powEdd.exit

48:                                               ; preds = %40
  %49 = tail call noundef double @llvm.sqrt.f64(double %0)
  %50 = fdiv double 1.000000e+00, %49
  %51 = select i1 %6, double %50, double %49
  br label %_ZN17bucle_libm_rt_pow3powEdd.exit

52:                                               ; preds = %39
  %53 = fdiv double 1.000000e+00, %0
  %54 = select i1 %6, double %53, double %0
  br label %_ZN17bucle_libm_rt_pow3powEdd.exit

55:                                               ; preds = %39
  %56 = fmul double %0, %0
  %57 = fdiv double 1.000000e+00, %56
  %58 = select i1 %6, double %57, double %56
  br label %_ZN17bucle_libm_rt_pow3powEdd.exit

59:                                               ; preds = %39
  br i1 %29, label %60, label %77

60:                                               ; preds = %59
  %61 = icmp samesign ugt i64 %10, 9218868437227405311
  br i1 %61, label %62, label %75

62:                                               ; preds = %60
  br i1 %28, label %65, label %63

63:                                               ; preds = %62
  %64 = select i1 %30, double 1.000000e+00, double %1
  br label %_ZN17bucle_libm_rt_pow3powEdd.exit

65:                                               ; preds = %62
  br i1 %18, label %_ZN17bucle_libm_rt_pow3powEdd.exit, label %66

66:                                               ; preds = %65
  %67 = icmp eq i64 %8, 4607182418800017408
  br i1 %67, label %_ZN17bucle_libm_rt_pow3powEdd.exit, label %68

68:                                               ; preds = %66
  %69 = fcmp oeq double %0, 0.000000e+00
  %70 = and i1 %69, %6
  br i1 %70, label %_ZN17bucle_libm_rt_pow3powEdd.exit, label %71

71:                                               ; preds = %68
  %72 = icmp samesign ugt i64 %8, 4607182418800017407
  %73 = xor i1 %72, %6
  %74 = select i1 %73, double 0x7FF0000000000000, double 0.000000e+00
  br label %_ZN17bucle_libm_rt_pow3powEdd.exit

75:                                               ; preds = %60
  %76 = select i1 %6, double 0xC630000000000000, double 0x4630000000000000
  br label %77

77:                                               ; preds = %75, %59
  %78 = phi double [ %76, %75 ], [ %1, %59 ]
  br i1 %30, label %_ZN17bucle_libm_rt_pow3powEdd.exit, label %79

79:                                               ; preds = %77
  %80 = fcmp oeq double %0, 0.000000e+00
  br i1 %80, label %81, label %98

81:                                               ; preds = %79
  br i1 %5, label %92, label %82

82:                                               ; preds = %81
  %83 = bitcast double %78 to i64
  %84 = lshr i64 %83, 52
  %85 = trunc nuw nsw i64 %84 to i32
  %86 = and i32 %85, 2047
  %87 = or i64 %83, 9218868437227405312
  %88 = tail call range(i64 0, 65) i64 @llvm.cttz.i64(i64 %87, i1 true)
  %89 = trunc nuw nsw i64 %88 to i32
  %90 = add nuw nsw i32 %86, %89
  %91 = icmp eq i32 %90, 1075
  br label %92

92:                                               ; preds = %82, %81
  %93 = phi i1 [ false, %81 ], [ %91, %82 ]
  br i1 %6, label %94, label %96

94:                                               ; preds = %92
  %95 = select i1 %93, double 0xFFF0000000000000, double 0x7FF0000000000000
  br label %_ZN17bucle_libm_rt_pow3powEdd.exit

96:                                               ; preds = %92
  %97 = select i1 %93, double -0.000000e+00, double 0.000000e+00
  br label %_ZN17bucle_libm_rt_pow3powEdd.exit

98:                                               ; preds = %79
  %99 = icmp eq i64 %8, 9218868437227405312
  br i1 %99, label %100, label %117

100:                                              ; preds = %98
  br i1 %5, label %111, label %101

101:                                              ; preds = %100
  %102 = bitcast double %78 to i64
  %103 = lshr i64 %102, 52
  %104 = trunc nuw nsw i64 %103 to i32
  %105 = and i32 %104, 2047
  %106 = or i64 %102, 9218868437227405312
  %107 = tail call range(i64 0, 65) i64 @llvm.cttz.i64(i64 %106, i1 true)
  %108 = trunc nuw nsw i64 %107 to i32
  %109 = add nuw nsw i32 %105, %108
  %110 = icmp eq i32 %109, 1075
  br label %111

111:                                              ; preds = %101, %100
  %112 = phi i1 [ false, %100 ], [ %110, %101 ]
  br i1 %6, label %113, label %115

113:                                              ; preds = %111
  %114 = select i1 %112, double -0.000000e+00, double 0.000000e+00
  br label %_ZN17bucle_libm_rt_pow3powEdd.exit

115:                                              ; preds = %111
  %116 = select i1 %112, double 0xFFF0000000000000, double 0x7FF0000000000000
  br label %_ZN17bucle_libm_rt_pow3powEdd.exit

117:                                              ; preds = %98
  br i1 %18, label %_ZN17bucle_libm_rt_pow3powEdd.exit, label %118

118:                                              ; preds = %117
  %119 = icmp samesign ult i64 %8, 4503599627370496
  %120 = add nsw i32 %15, -1087
  %121 = sitofp i32 %120 to double
  %122 = fmul double %0, 0x43F0000000000000
  %123 = bitcast double %122 to i64
  %124 = and i64 %123, 4503599627370495
  %125 = select i1 %119, double %121, double %17
  %126 = select i1 %119, i64 %124, i64 %11
  br i1 %5, label %140, label %127

127:                                              ; preds = %118
  %128 = bitcast double %78 to i64
  %129 = lshr i64 %128, 52
  %130 = trunc nuw nsw i64 %129 to i32
  %131 = and i32 %130, 2047
  %132 = or i64 %128, 9218868437227405312
  %133 = tail call range(i64 0, 65) i64 @llvm.cttz.i64(i64 %132, i1 true)
  %134 = trunc nuw nsw i64 %133 to i32
  %135 = add nuw nsw i32 %131, %134
  %136 = icmp samesign ugt i32 %135, 1074
  br i1 %136, label %137, label %_ZN17bucle_libm_rt_pow3powEdd.exit

137:                                              ; preds = %127
  %138 = icmp eq i32 %135, 1075
  %139 = select i1 %138, i64 -9223372036854775808, i64 0
  br label %140

140:                                              ; preds = %137, %118, %27
  %141 = phi i64 [ 0, %27 ], [ %139, %137 ], [ 0, %118 ]
  %142 = phi double [ %17, %27 ], [ %125, %137 ], [ %125, %118 ]
  %143 = phi i64 [ %11, %27 ], [ %126, %137 ], [ %126, %118 ]
  %144 = phi double [ %1, %27 ], [ %78, %137 ], [ %78, %118 ]
  %145 = lshr i64 %143, 45
  %146 = or i64 %143, 4607182418800017408
  %147 = getelementptr inbounds nuw double, ptr @_ZN17bucle_libm_rt_pow25common_constants_internalL2RDE, i64 %145
  %148 = load double, ptr %147, align 8, !tbaa !52
  %149 = bitcast i64 %146 to double
  %150 = tail call noundef double @llvm.fma.f64(double %148, double %149, double -1.000000e+00)
  %151 = fmul double %150, 0x3FF71547652B82FE
  %152 = fneg double %151
  %153 = tail call noundef double @llvm.fma.f64(double %150, double 0x3FF71547652B82FE, double %152)
  %154 = fmul double %150, %150
  %155 = tail call noundef double @llvm.fma.f64(double %150, double 0x3FDEC709DC3B1FD5, double 0xBFE71547652B82E7)
  %156 = tail call noundef double @llvm.fma.f64(double %150, double 0x3FD2776BD90259D8, double 0xBFD7154766124215)
  %157 = tail call noundef double @llvm.fma.f64(double %150, double 0x3FC9C4775ECCF524, double 0xBFCEC586C6F3D311)
  %158 = tail call noundef double @llvm.fma.f64(double %154, double %157, double %156)
  %159 = tail call noundef double @llvm.fma.f64(double %154, double %158, double %155)
  %160 = getelementptr inbounds nuw %"struct.bucle_libm_rt::NumberPair", ptr @_ZN17bucle_libm_rt_pow12_GLOBAL__N_19LOG2_R_DDE, i64 %145
  %161 = getelementptr inbounds nuw i8, ptr %160, i64 8
  %162 = load double, ptr %161, align 8, !tbaa !345
  %163 = fadd double %142, %162
  %164 = fadd double %163, %151
  %165 = fsub double %164, %163
  %166 = fsub double %151, %165
  %167 = load double, ptr %160, align 16, !tbaa !347
  %168 = fadd double %167, %153
  %169 = tail call noundef double @llvm.fma.f64(double %154, double %159, double %168)
  %170 = fadd double %164, %169
  %171 = fsub double %170, %164
  %172 = fsub double %169, %171
  %173 = fadd double %166, %172
  %174 = fmul double %144, 6.400000e+01
  %175 = fmul double %174, %170
  %176 = fneg double %175
  %177 = tail call noundef double @llvm.fma.f64(double %174, double %170, double %176)
  %178 = tail call noundef double @llvm.fma.f64(double %174, double %173, double %177)
  %179 = tail call double @llvm.fabs.f64(double %175)
  %180 = fcmp ult double %179, 3.276800e+04
  br i1 %180, label %192, label %181

181:                                              ; preds = %140
  %182 = bitcast double %175 to i64
  %183 = icmp sgt i64 %182, -1
  br i1 %183, label %184, label %188

184:                                              ; preds = %181
  %185 = fadd double %175, -3.276800e+04
  %186 = fcmp ogt double %185, 3.283200e+04
  br i1 %186, label %187, label %192

187:                                              ; preds = %184
  br label %192

188:                                              ; preds = %181
  %189 = fadd double %175, 3.276800e+04
  %190 = fcmp olt double %189, -3.609600e+04
  br i1 %190, label %191, label %192

191:                                              ; preds = %188
  br label %192

192:                                              ; preds = %191, %188, %187, %184, %140
  %193 = phi double [ 3.283200e+04, %187 ], [ %185, %184 ], [ -3.609600e+04, %191 ], [ %189, %188 ], [ %175, %140 ]
  %194 = phi double [ 0x5FF0000000000000, %187 ], [ 0x5FF0000000000000, %184 ], [ 0x1FF0000000000000, %191 ], [ 0x1FF0000000000000, %188 ], [ 1.000000e+00, %140 ]
  %195 = tail call noundef double @llvm.roundeven.f64(double %193)
  %196 = fsub double %193, %195
  %197 = fadd double %178, %196
  %198 = fptosi double %195 to i32
  %199 = and i32 %198, 63
  %200 = lshr i32 %198, 6
  %201 = zext nneg i32 %200 to i64
  %202 = shl i64 %201, 52
  %203 = zext nneg i32 %199 to i64
  %204 = getelementptr inbounds nuw %"struct.bucle_libm_rt::fputil::TripleDouble", ptr @_ZN17bucle_libm_rt_powL9EXP2_MID1E, i64 %203
  %205 = getelementptr inbounds nuw i8, ptr %204, i64 16
  %206 = load i64, ptr %205, align 8, !tbaa !348
  %207 = getelementptr inbounds nuw i8, ptr %204, i64 8
  %208 = load i64, ptr %207, align 8, !tbaa !350
  %209 = add i64 %206, %141
  %210 = add i64 %209, %202
  %211 = icmp eq i32 %199, 0
  %212 = add i64 %202, %208
  %213 = select i1 %211, i64 0, i64 %212
  %214 = add i64 %213, %141
  %215 = bitcast i64 %210 to double
  %216 = bitcast i64 %214 to double
  %217 = fmul double %197, %197
  %218 = tail call noundef double @llvm.fma.f64(double %197, double 0x3F0EBFBDFF82A23A, double 0x3F862E42FEFA39EF)
  %219 = tail call noundef double @llvm.fma.f64(double %197, double 0x3E03B2AD33F8B48B, double 0x3E8C6B08D7076268)
  %220 = tail call noundef double @llvm.fma.f64(double %217, double 0x3D75D870C4D84445, double %219)
  %221 = tail call noundef double @llvm.fma.f64(double %217, double %220, double %218)
  %222 = fmul double %197, %215
  %223 = tail call noundef double @llvm.fma.f64(double %222, double %221, double %216)
  %224 = fadd double %223, %215
  %225 = fmul double %194, %224
  br label %_ZN17bucle_libm_rt_pow3powEdd.exit

_ZN17bucle_libm_rt_pow3powEdd.exit:               ; preds = %2, %22, %37, %44, %48, %52, %55, %63, %65, %66, %68, %71, %77, %94, %96, %113, %115, %117, %127, %192
  %226 = phi double [ %0, %117 ], [ %58, %55 ], [ %64, %63 ], [ 0x7FF8000000000000, %127 ], [ %0, %65 ], [ 0x7FF8000000000000, %2 ], [ %74, %71 ], [ 1.000000e+00, %66 ], [ 1.000000e+00, %77 ], [ %97, %96 ], [ %116, %115 ], [ %225, %192 ], [ 0x7FF0000000000000, %68 ], [ %47, %44 ], [ 1.000000e+00, %37 ], [ %54, %52 ], [ %51, %48 ], [ %95, %94 ], [ %114, %113 ], [ 0x7FF8000000000000, %22 ]
  ret double %226
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.cttz.i64(i64, i1 immarg) #21

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_out_of_memory(ptr noundef %0) local_unnamed_addr #27 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.82, ptr noundef nonnull @.str.67) #36
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.82, ptr noundef %0) #36
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str)
  tail call void @exit(i32 noundef 1) #39
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_extent_error(ptr noundef %0, i64 noundef %1) local_unnamed_addr #27 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.82, ptr noundef nonnull @.str.2.80) #36
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.82, ptr noundef %0) #36
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.82, ptr noundef nonnull @.str.3.70) #36
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.73, i64 noundef %1) #36
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.91)
  tail call void @exit(i32 noundef 1) #39
  unreachable
}

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local noalias ptr @bucle_pool_malloc(i64 noundef %0) local_unnamed_addr #28 {
  %2 = icmp ult i64 %0, 257
  br i1 %2, label %3, label %87

3:                                                ; preds = %1
  %4 = add nuw nsw i64 %0, 15
  %5 = lshr i64 %4, 4
  %6 = tail call range(i64 0, 17) i64 @llvm.umax.i64(i64 %5, i64 1)
  %7 = shl nuw nsw i64 %6, 4
  %8 = add nuw nsw i64 %7, 16
  %9 = getelementptr inbounds nuw ptr, ptr @pool_current_page, i64 %6
  %10 = load ptr, ptr %9, align 8, !tbaa !351
  %11 = icmp eq ptr %10, null
  br i1 %11, label %25, label %12

12:                                               ; preds = %3
  %13 = getelementptr inbounds nuw i8, ptr %10, i64 16
  %14 = load ptr, ptr %13, align 8, !tbaa !353
  %15 = icmp eq ptr %14, null
  br i1 %15, label %16, label %71

16:                                               ; preds = %12
  %17 = getelementptr inbounds nuw i8, ptr %10, i64 32
  %18 = load ptr, ptr %17, align 8, !tbaa !356
  %19 = getelementptr inbounds nuw i8, ptr %10, i64 24
  %20 = load ptr, ptr %19, align 8, !tbaa !357
  %21 = ptrtoint ptr %18 to i64
  %22 = ptrtoint ptr %20 to i64
  %23 = sub i64 %21, %22
  %24 = icmp ult i64 %23, %8
  br i1 %24, label %25, label %76

25:                                               ; preds = %16, %3
  %26 = getelementptr inbounds nuw ptr, ptr @pool_partial_pages, i64 %6
  %27 = load ptr, ptr %26, align 8, !tbaa !351
  %28 = icmp eq ptr %27, null
  br i1 %28, label %44, label %29

29:                                               ; preds = %25
  %30 = getelementptr inbounds nuw i8, ptr %27, i64 8
  %31 = load ptr, ptr %30, align 8, !tbaa !358
  %32 = icmp eq ptr %31, null
  %33 = load ptr, ptr %27, align 8, !tbaa !359
  br i1 %32, label %35, label %34

34:                                               ; preds = %29
  store ptr %33, ptr %31, align 8, !tbaa !359
  br label %40

35:                                               ; preds = %29
  %36 = getelementptr inbounds nuw i8, ptr %27, i64 44
  %37 = load i32, ptr %36, align 4, !tbaa !360
  %38 = zext i32 %37 to i64
  %39 = getelementptr inbounds nuw ptr, ptr @pool_partial_pages, i64 %38
  store ptr %33, ptr %39, align 8, !tbaa !351
  br label %40

40:                                               ; preds = %35, %34
  %41 = icmp eq ptr %33, null
  br i1 %41, label %66, label %42

42:                                               ; preds = %40
  %43 = getelementptr inbounds nuw i8, ptr %33, i64 8
  store ptr %31, ptr %43, align 8, !tbaa !358
  br label %66

44:                                               ; preds = %25
  %45 = load ptr, ptr @pool_empty_pages, align 8, !tbaa !351
  %46 = icmp eq ptr %45, null
  br i1 %46, label %51, label %47

47:                                               ; preds = %44
  %48 = load ptr, ptr %45, align 8, !tbaa !359
  store ptr %48, ptr @pool_empty_pages, align 8, !tbaa !351
  %49 = load i32, ptr @pool_empty_count, align 4, !tbaa !25
  %50 = add i32 %49, -1
  store i32 %50, ptr @pool_empty_count, align 4, !tbaa !25
  br label %57

51:                                               ; preds = %44
  %52 = tail call dereferenceable_or_null(65536) ptr @malloc(i64 noundef 65536) #38
  %53 = icmp eq ptr %52, null
  br i1 %53, label %98, label %54

54:                                               ; preds = %51
  %55 = getelementptr inbounds nuw i8, ptr %52, i64 65536
  %56 = getelementptr inbounds nuw i8, ptr %52, i64 32
  store ptr %55, ptr %56, align 8, !tbaa !356
  br label %57

57:                                               ; preds = %47, %54
  %58 = phi ptr [ %45, %47 ], [ %52, %54 ]
  %59 = getelementptr inbounds nuw i8, ptr %58, i64 48
  store i32 0, ptr %59, align 8, !tbaa !361
  %60 = trunc nuw nsw i64 %6 to i32
  %61 = getelementptr inbounds nuw i8, ptr %58, i64 44
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %58, i8 0, i64 16, i1 false)
  store i32 %60, ptr %61, align 4, !tbaa !360
  %62 = getelementptr inbounds nuw i8, ptr %58, i64 16
  store ptr null, ptr %62, align 8, !tbaa !353
  %63 = getelementptr inbounds nuw i8, ptr %58, i64 64
  %64 = getelementptr inbounds nuw i8, ptr %58, i64 24
  store ptr %63, ptr %64, align 8, !tbaa !357
  %65 = getelementptr inbounds nuw i8, ptr %58, i64 40
  store i32 0, ptr %65, align 8, !tbaa !362
  store ptr %58, ptr %9, align 8, !tbaa !351
  br label %76

66:                                               ; preds = %42, %40
  %67 = getelementptr inbounds nuw i8, ptr %27, i64 48
  store i32 0, ptr %67, align 8, !tbaa !361
  %68 = getelementptr inbounds nuw i8, ptr %27, i64 16
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %27, i8 0, i64 16, i1 false)
  %69 = load ptr, ptr %68, align 8, !tbaa !353
  store ptr %27, ptr %9, align 8, !tbaa !351
  %70 = icmp eq ptr %69, null
  br i1 %70, label %._crit_edge, label %71

._crit_edge:                                      ; preds = %66
  %.phi.trans.insert = getelementptr inbounds nuw i8, ptr %27, i64 24
  %.pre = load ptr, ptr %.phi.trans.insert, align 8, !tbaa !357
  br label %76

71:                                               ; preds = %12, %66
  %72 = phi ptr [ %27, %66 ], [ %10, %12 ]
  %73 = phi ptr [ %69, %66 ], [ %14, %12 ]
  %74 = getelementptr inbounds nuw i8, ptr %72, i64 16
  %75 = load ptr, ptr %73, align 8, !tbaa !363
  store ptr %75, ptr %74, align 8, !tbaa !353
  br label %81

76:                                               ; preds = %._crit_edge, %16, %57
  %77 = phi ptr [ %63, %57 ], [ %.pre, %._crit_edge ], [ %20, %16 ]
  %78 = phi ptr [ %58, %57 ], [ %27, %._crit_edge ], [ %10, %16 ]
  %79 = getelementptr inbounds nuw i8, ptr %78, i64 24
  %80 = getelementptr inbounds nuw i8, ptr %77, i64 %8
  store ptr %80, ptr %79, align 8, !tbaa !357
  br label %81

81:                                               ; preds = %76, %71
  %82 = phi ptr [ %72, %71 ], [ %78, %76 ]
  %83 = phi ptr [ %73, %71 ], [ %77, %76 ]
  %84 = getelementptr inbounds nuw i8, ptr %82, i64 40
  %85 = load i32, ptr %84, align 8, !tbaa !362
  %86 = add i32 %85, 1
  store i32 %86, ptr %84, align 8, !tbaa !362
  store ptr %82, ptr %83, align 8, !tbaa !365
  br label %94

87:                                               ; preds = %1
  %88 = icmp ugt i64 %0, -17
  br i1 %88, label %98, label %89

89:                                               ; preds = %87
  %90 = add nuw i64 %0, 16
  %91 = tail call ptr @malloc(i64 noundef range(i64 273, 0) %90) #38
  %92 = icmp eq ptr %91, null
  br i1 %92, label %98, label %93

93:                                               ; preds = %89
  store ptr null, ptr %91, align 8, !tbaa !365
  br label %94

94:                                               ; preds = %81, %93
  %95 = phi ptr [ %91, %93 ], [ %83, %81 ]
  %96 = getelementptr inbounds nuw i8, ptr %95, i64 8
  store i64 5498700876338124098, ptr %96, align 8, !tbaa !367
  %97 = getelementptr inbounds nuw i8, ptr %95, i64 16
  br label %98

98:                                               ; preds = %94, %51, %89, %87
  %99 = phi ptr [ null, %87 ], [ null, %89 ], [ null, %51 ], [ %97, %94 ]
  ret ptr %99
}

; Function Attrs: nounwind allockind("free") uwtable
define dso_local void @bucle_pool_free(ptr allocptr noundef %0) local_unnamed_addr #29 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %64, label %3

3:                                                ; preds = %1
  %4 = getelementptr inbounds i8, ptr %0, i64 -8
  %5 = load i64, ptr %4, align 8, !tbaa !367
  %6 = icmp eq i64 %5, 5498700876338124098
  br i1 %6, label %8, label %7, !prof !368

7:                                                ; preds = %3
  tail call fastcc void @pool_foreign_block(ptr noundef nonnull @.str.78) #40
  unreachable

8:                                                ; preds = %3
  %9 = getelementptr inbounds i8, ptr %0, i64 -16
  %10 = load ptr, ptr %9, align 8, !tbaa !365
  %11 = icmp eq ptr %10, null
  br i1 %11, label %12, label %13

12:                                               ; preds = %8
  tail call void @free(ptr noundef nonnull %9)
  br label %64

13:                                               ; preds = %8
  %14 = getelementptr inbounds nuw i8, ptr %10, i64 16
  %15 = load ptr, ptr %14, align 8, !tbaa !353
  store ptr %15, ptr %9, align 8, !tbaa !363
  store ptr %9, ptr %14, align 8, !tbaa !353
  %16 = getelementptr inbounds nuw i8, ptr %10, i64 40
  %17 = load i32, ptr %16, align 8, !tbaa !362
  %18 = add i32 %17, -1
  store i32 %18, ptr %16, align 8, !tbaa !362
  %19 = getelementptr inbounds nuw i8, ptr %10, i64 44
  %20 = load i32, ptr %19, align 4, !tbaa !360
  %21 = zext i32 %20 to i64
  %22 = getelementptr inbounds nuw ptr, ptr @pool_current_page, i64 %21
  %23 = load ptr, ptr %22, align 8, !tbaa !351
  %24 = icmp eq ptr %10, %23
  %25 = icmp eq i32 %18, 0
  br i1 %24, label %26, label %30

26:                                               ; preds = %13
  br i1 %25, label %27, label %64

27:                                               ; preds = %26
  store ptr null, ptr %14, align 8, !tbaa !353
  %28 = getelementptr inbounds nuw i8, ptr %10, i64 64
  %29 = getelementptr inbounds nuw i8, ptr %10, i64 24
  store ptr %28, ptr %29, align 8, !tbaa !357
  store i32 0, ptr %16, align 8, !tbaa !362
  br label %64

30:                                               ; preds = %13
  %31 = getelementptr inbounds nuw i8, ptr %10, i64 48
  %32 = load i32, ptr %31, align 8, !tbaa !361
  %33 = icmp eq i32 %32, 0
  br i1 %25, label %34, label %55

34:                                               ; preds = %30
  br i1 %33, label %48, label %35

35:                                               ; preds = %34
  %36 = getelementptr inbounds nuw i8, ptr %10, i64 8
  %37 = load ptr, ptr %36, align 8, !tbaa !358
  %38 = icmp eq ptr %37, null
  %39 = load ptr, ptr %10, align 8, !tbaa !359
  br i1 %38, label %41, label %40

40:                                               ; preds = %35
  store ptr %39, ptr %37, align 8, !tbaa !359
  br label %43

41:                                               ; preds = %35
  %42 = getelementptr inbounds nuw ptr, ptr @pool_partial_pages, i64 %21
  store ptr %39, ptr %42, align 8, !tbaa !351
  br label %43

43:                                               ; preds = %41, %40
  %44 = icmp eq ptr %39, null
  br i1 %44, label %47, label %45

45:                                               ; preds = %43
  %46 = getelementptr inbounds nuw i8, ptr %39, i64 8
  store ptr %37, ptr %46, align 8, !tbaa !358
  br label %47

47:                                               ; preds = %43, %45
  store i32 0, ptr %31, align 8, !tbaa !361
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %10, i8 0, i64 16, i1 false)
  br label %48

48:                                               ; preds = %47, %34
  %49 = load i32, ptr @pool_empty_count, align 4, !tbaa !25
  %50 = icmp ugt i32 %49, 15
  br i1 %50, label %51, label %52

51:                                               ; preds = %48
  tail call void @free(ptr noundef nonnull %10)
  br label %64

52:                                               ; preds = %48
  %53 = load ptr, ptr @pool_empty_pages, align 8, !tbaa !351
  store ptr %53, ptr %10, align 8, !tbaa !359
  store ptr %10, ptr @pool_empty_pages, align 8, !tbaa !351
  %54 = add nuw nsw i32 %49, 1
  store i32 %54, ptr @pool_empty_count, align 4, !tbaa !25
  br label %64

55:                                               ; preds = %30
  br i1 %33, label %56, label %64

56:                                               ; preds = %55
  %57 = getelementptr inbounds nuw ptr, ptr @pool_partial_pages, i64 %21
  %58 = load ptr, ptr %57, align 8, !tbaa !351
  %59 = getelementptr inbounds nuw i8, ptr %10, i64 8
  store ptr null, ptr %59, align 8, !tbaa !358
  store ptr %58, ptr %10, align 8, !tbaa !359
  %60 = icmp eq ptr %58, null
  br i1 %60, label %63, label %61

61:                                               ; preds = %56
  %62 = getelementptr inbounds nuw i8, ptr %58, i64 8
  store ptr %10, ptr %62, align 8, !tbaa !358
  br label %63

63:                                               ; preds = %56, %61
  store ptr %10, ptr %57, align 8, !tbaa !351
  store i32 1, ptr %31, align 8, !tbaa !361
  br label %64

64:                                               ; preds = %12, %55, %63, %26, %27, %52, %51, %1
  ret void
}

; Function Attrs: cold nofree noinline noreturn nounwind optsize uwtable
define internal fastcc void @pool_foreign_block(ptr noundef %0) unnamed_addr #30 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.82, ptr noundef nonnull @.str.2.80) #36
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.82, ptr noundef %0) #36
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.92)
  tail call void @exit(i32 noundef 1) #39
  unreachable
}

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local noalias ptr @bucle_pool_calloc(i64 noundef %0, i64 noundef %1) local_unnamed_addr #31 {
  %3 = icmp eq i64 %1, 0
  br i1 %3, label %7, label %4

4:                                                ; preds = %2
  %5 = tail call { i64, i1 } @llvm.umul.with.overflow.i64(i64 %1, i64 %0)
  %6 = extractvalue { i64, i1 } %5, 1
  br i1 %6, label %23, label %7

7:                                                ; preds = %4, %2
  %8 = mul i64 %1, %0
  %9 = icmp ult i64 %8, 257
  br i1 %9, label %10, label %14

10:                                               ; preds = %7
  %11 = tail call ptr @bucle_pool_malloc(i64 noundef %8)
  %12 = icmp eq ptr %11, null
  br i1 %12, label %23, label %13

13:                                               ; preds = %10
  tail call void @llvm.memset.p0.i64(ptr nonnull align 1 %11, i8 0, i64 range(i64 0, 257) %8, i1 false)
  br label %23

14:                                               ; preds = %7
  %15 = icmp ugt i64 %8, -17
  br i1 %15, label %23, label %16

16:                                               ; preds = %14
  %17 = add nuw i64 %8, 16
  %18 = tail call ptr @calloc(i64 noundef 1, i64 noundef range(i64 273, 0) %17) #41
  %19 = icmp eq ptr %18, null
  br i1 %19, label %23, label %20

20:                                               ; preds = %16
  %21 = getelementptr inbounds nuw i8, ptr %18, i64 8
  store i64 5498700876338124098, ptr %21, align 8, !tbaa !367
  %22 = getelementptr inbounds nuw i8, ptr %18, i64 16
  br label %23

23:                                               ; preds = %13, %10, %14, %16, %20, %4
  %24 = phi ptr [ null, %4 ], [ null, %14 ], [ null, %10 ], [ %11, %13 ], [ %22, %20 ], [ null, %16 ]
  ret ptr %24
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare { i64, i1 } @llvm.umul.with.overflow.i64(i64, i64) #12

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @calloc(i64 noundef, i64 noundef) local_unnamed_addr #32

; Function Attrs: nounwind allockind("realloc") allocsize(1) uwtable
define dso_local noalias ptr @bucle_pool_realloc(ptr allocptr noundef %0, i64 noundef %1) local_unnamed_addr #33 {
  %3 = icmp eq ptr %0, null
  br i1 %3, label %4, label %6

4:                                                ; preds = %2
  %5 = tail call ptr @bucle_pool_malloc(i64 noundef %1)
  br label %36

6:                                                ; preds = %2
  %7 = getelementptr inbounds i8, ptr %0, i64 -8
  %8 = load i64, ptr %7, align 8, !tbaa !367
  %9 = icmp eq i64 %8, 5498700876338124098
  br i1 %9, label %11, label %10, !prof !368

10:                                               ; preds = %6
  tail call fastcc void @pool_foreign_block(ptr noundef nonnull @.str.1.79) #40
  unreachable

11:                                               ; preds = %6
  %12 = getelementptr inbounds i8, ptr %0, i64 -16
  %13 = icmp eq i64 %1, 0
  br i1 %13, label %14, label %15

14:                                               ; preds = %11
  tail call void @bucle_pool_free(ptr noundef nonnull %0)
  br label %36

15:                                               ; preds = %11
  %16 = load ptr, ptr %12, align 8, !tbaa !365
  %17 = icmp eq ptr %16, null
  br i1 %17, label %18, label %26

18:                                               ; preds = %15
  %19 = icmp ugt i64 %1, -17
  br i1 %19, label %36, label %20

20:                                               ; preds = %18
  %21 = add nuw i64 %1, 16
  %22 = tail call ptr @realloc(ptr noundef nonnull %12, i64 noundef range(i64 17, 0) %21) #42
  %23 = icmp eq ptr %22, null
  %24 = getelementptr inbounds nuw i8, ptr %22, i64 16
  %25 = select i1 %23, ptr null, ptr %24
  br label %36

26:                                               ; preds = %15
  %27 = getelementptr inbounds nuw i8, ptr %16, i64 44
  %28 = load i32, ptr %27, align 4, !tbaa !360
  %29 = zext i32 %28 to i64
  %30 = shl nuw nsw i64 %29, 4
  %31 = icmp ugt i64 %1, %30
  br i1 %31, label %32, label %36

32:                                               ; preds = %26
  %33 = tail call ptr @bucle_pool_malloc(i64 noundef %1)
  %34 = icmp eq ptr %33, null
  br i1 %34, label %36, label %35

35:                                               ; preds = %32
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %33, ptr nonnull align 1 %0, i64 range(i64 0, 68719476721) %30, i1 false)
  tail call void @bucle_pool_free(ptr noundef nonnull %0)
  br label %36

36:                                               ; preds = %14, %26, %32, %35, %18, %20, %4
  %37 = phi ptr [ %5, %4 ], [ null, %14 ], [ null, %18 ], [ %25, %20 ], [ %0, %26 ], [ %33, %35 ], [ null, %32 ]
  ret ptr %37
}

; Function Attrs: mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @realloc(ptr allocptr noundef captures(none), i64 noundef) local_unnamed_addr #34

; Function Attrs: nofree nounwind
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #35

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr noundef readonly captures(none)) local_unnamed_addr #35

attributes #0 = { nounwind uwtable }
attributes #1 = { nofree nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #2 = { nofree nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #3 = { mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #4 = { nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #5 = { "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #6 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #7 = { nofree noreturn "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #8 = { mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #9 = { mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #10 = { nofree nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #11 = { mustprogress nofree nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #12 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #13 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #14 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #15 = { mustprogress nofree noinline norecurse nounwind memory(read, inaccessiblemem: readwrite, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="128" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #16 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #17 = { inlinehint mustprogress nofree norecurse nosync nounwind willreturn memory(read, argmem: readwrite, inaccessiblemem: write, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="128" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #18 = { inlinehint mustprogress nofree norecurse nosync nounwind willreturn memory(read, argmem: readwrite, inaccessiblemem: write, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #19 = { inlinehint mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #20 = { inlinehint mustprogress nofree norecurse nounwind memory(argmem: readwrite, inaccessiblemem: readwrite) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #21 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #22 = { mustprogress nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write) }
attributes #23 = { mustprogress nofree noinline norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="128" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #24 = { mustprogress nofree noinline norecurse nounwind memory(readwrite, argmem: read, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #25 = { mustprogress nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: readwrite) }
attributes #26 = { mustprogress nofree noinline norecurse nounwind memory(read, inaccessiblemem: readwrite, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #27 = { cold nofree noreturn nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #28 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(readwrite, target_mem0: none, target_mem1: none) uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #29 = { nounwind allockind("free") uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #30 = { cold nofree noinline noreturn nounwind optsize uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #31 = { mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(readwrite, target_mem0: none, target_mem1: none) uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #32 = { mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #33 = { nounwind allockind("realloc") allocsize(1) uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #34 = { mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #35 = { nofree nounwind }
attributes #36 = { nounwind }
attributes #37 = { nounwind willreturn memory(none) }
attributes #38 = { allocsize(0) }
attributes #39 = { cold noreturn nounwind }
attributes #40 = { cold noreturn }
attributes #41 = { allocsize(0,1) }
attributes #42 = { allocsize(1) }

!llvm.dbg.cu = !{!0, !2, !4, !6, !8, !10, !12, !14, !16, !18, !20, !22}
!llvm.ident = !{!24}
!llvm.errno.tbaa = !{!25, !29}
!llvm.module.flags = !{!33, !34, !35, !36, !37}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "languages/bubas/runtime\\bubas_rt.c", directory: ".")
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "languages/bubas/runtime\\bubas_string_rt.c", directory: ".")
!4 = distinct !DICompileUnit(language: DW_LANG_C11, file: !5, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!5 = !DIFile(filename: "src/compiler/backend/runtime/fragments\\bucle_math_rt.c", directory: ".")
!6 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !7, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!7 = !DIFile(filename: "src/compiler/backend/runtime/fragments\\bucle_libm_rt.cpp", directory: ".")
!8 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !9, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!9 = !DIFile(filename: "third_party/llvm-libc/src/math/generic\\hypot.cpp", directory: ".")
!10 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !11, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!11 = !DIFile(filename: "third_party/llvm-libc/src/math/generic\\log10.cpp", directory: ".")
!12 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !13, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!13 = !DIFile(filename: "third_party/llvm-libc/src/math/generic\\log1p.cpp", directory: ".")
!14 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !15, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!15 = !DIFile(filename: "third_party/llvm-libc/src/math/generic\\log2.cpp", directory: ".")
!16 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !17, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!17 = !DIFile(filename: "third_party/llvm-libc/src/math/generic\\pow.cpp", directory: ".")
!18 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !19, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!19 = !DIFile(filename: "third_party/llvm-libc/src/math/generic\\tan.cpp", directory: ".")
!20 = distinct !DICompileUnit(language: DW_LANG_C11, file: !21, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!21 = !DIFile(filename: "src/compiler/backend/runtime/fragments\\bucle_oom_rt.c", directory: ".")
!22 = distinct !DICompileUnit(language: DW_LANG_C11, file: !23, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!23 = !DIFile(filename: "src/compiler/backend/runtime/fragments\\bucle_pool_rt.c", directory: ".")
!24 = !{!"clang version 22.1.8"}
!25 = !{!26, !26, i64 0}
!26 = !{!"int", !27, i64 0}
!27 = !{!"omnipotent char", !28, i64 0}
!28 = !{!"Simple C/C++ TBAA"}
!29 = !{!30, !30, i64 0}
!30 = !{!"int", !31, i64 0}
!31 = !{!"omnipotent char", !32, i64 0}
!32 = !{!"Simple C++ TBAA"}
!33 = !{i32 2, !"Debug Info Version", i32 3}
!34 = !{i32 1, !"wchar_size", i32 2}
!35 = !{i32 8, !"PIC Level", i32 2}
!36 = !{i32 7, !"uwtable", i32 2}
!37 = !{i32 1, !"MaxTLSAlign", i32 65536}
!38 = !{!39, !39, i64 0}
!39 = !{!"double", !27, i64 0}
!40 = !{!41, !43, i64 8}
!41 = !{!"BubasString", !42, i64 0, !43, i64 8}
!42 = !{!"long long", !27, i64 0}
!43 = !{!"p1 omnipotent char", !44, i64 0}
!44 = !{!"any pointer", !27, i64 0}
!45 = !{!27, !27, i64 0}
!46 = !{!41, !42, i64 0}
!47 = !{!48, !30, i64 0}
!48 = !{!"_ZTSN13bucle_libm_rt4math31range_reduction_double_internal19LargeRangeReductionE", !30, i64 0, !49, i64 8, !49, i64 16, !49, i64 24, !50, i64 32}
!49 = !{!"double", !31, i64 0}
!50 = !{!"_ZTSN13bucle_libm_rt10NumberPairIdEE", !49, i64 0, !49, i64 8}
!51 = !{!48, !49, i64 8}
!52 = !{!49, !49, i64 0}
!53 = !{!48, !49, i64 16}
!54 = !{!48, !49, i64 24}
!55 = !{!56, !56, i64 0}
!56 = !{!"bool", !31, i64 0}
!57 = !{i64 0, i64 1, !55, i64 4, i64 4, !29, i64 8, i64 16, !58}
!58 = !{!31, !31, i64 0}
!59 = !{!60}
!60 = distinct !{!60, !61, !"_ZZN13bucle_libm_rt4mathL3sinEdENKUljE_clEj: argument 0"}
!61 = distinct !{!61, !"_ZZN13bucle_libm_rt4mathL3sinEdENKUljE_clEj"}
!62 = !{!63}
!63 = distinct !{!63, !64, !"_ZZN13bucle_libm_rt4mathL3sinEdENKUljE_clEj: argument 0"}
!64 = distinct !{!64, !"_ZZN13bucle_libm_rt4mathL3sinEdENKUljE_clEj"}
!65 = !{!66, !30, i64 4}
!66 = !{!"_ZTSN13bucle_libm_rt6fputil11DyadicFloatILy128EEE", !67, i64 0, !30, i64 4, !68, i64 8}
!67 = !{!"_ZTSN13bucle_libm_rt4SignE", !56, i64 0}
!68 = !{!"_ZTSN13bucle_libm_rt6BigIntILy128ELb0EyEE", !69, i64 0}
!69 = !{!"_ZTSN13bucle_libm_rt3cpp5arrayIyLy2EEE", !31, i64 0}
!70 = !{!48, !49, i64 32}
!71 = !{!48, !49, i64 40}
!72 = !{!73, !73, i64 0}
!73 = !{!"long long", !31, i64 0}
!74 = !{!75}
!75 = distinct !{!75, !76, !"_ZN13bucle_libm_rt6fputilL8polyevalINS0_11DyadicFloatILy128EEEJS3_S3_S3_S3_S3_EEENS_3cpp9enable_ifIXgtstT_Ly8EES6_E4typeERKS6_SA_DpRKT0_: argument 0"}
!76 = distinct !{!76, !"_ZN13bucle_libm_rt6fputilL8polyevalINS0_11DyadicFloatILy128EEEJS3_S3_S3_S3_S3_EEENS_3cpp9enable_ifIXgtstT_Ly8EES6_E4typeERKS6_SA_DpRKT0_"}
!77 = !{!78, !75}
!78 = distinct !{!78, !79, !"_ZN13bucle_libm_rt6fputilL8polyevalINS0_11DyadicFloatILy128EEEJS3_S3_S3_S3_EEENS_3cpp9enable_ifIXgtstT_Ly8EES6_E4typeERKS6_SA_DpRKT0_: argument 0"}
!79 = distinct !{!79, !"_ZN13bucle_libm_rt6fputilL8polyevalINS0_11DyadicFloatILy128EEEJS3_S3_S3_S3_EEENS_3cpp9enable_ifIXgtstT_Ly8EES6_E4typeERKS6_SA_DpRKT0_"}
!80 = !{!81, !78, !75}
!81 = distinct !{!81, !82, !"_ZN13bucle_libm_rt6fputilL8polyevalINS0_11DyadicFloatILy128EEEJS3_S3_S3_EEENS_3cpp9enable_ifIXgtstT_Ly8EES6_E4typeERKS6_SA_DpRKT0_: argument 0"}
!82 = distinct !{!82, !"_ZN13bucle_libm_rt6fputilL8polyevalINS0_11DyadicFloatILy128EEEJS3_S3_S3_EEENS_3cpp9enable_ifIXgtstT_Ly8EES6_E4typeERKS6_SA_DpRKT0_"}
!83 = !{!84, !81, !78, !75}
!84 = distinct !{!84, !85, !"_ZN13bucle_libm_rt6fputilL8polyevalINS0_11DyadicFloatILy128EEEJS3_S3_EEENS_3cpp9enable_ifIXgtstT_Ly8EES6_E4typeERKS6_SA_DpRKT0_: argument 0"}
!85 = distinct !{!85, !"_ZN13bucle_libm_rt6fputilL8polyevalINS0_11DyadicFloatILy128EEEJS3_S3_EEENS_3cpp9enable_ifIXgtstT_Ly8EES6_E4typeERKS6_SA_DpRKT0_"}
!86 = !{!87, !84, !81, !78, !75}
!87 = distinct !{!87, !88, !"_ZN13bucle_libm_rt6fputilL8polyevalINS0_11DyadicFloatILy128EEEJS3_EEENS_3cpp9enable_ifIXgtstT_Ly8EES6_E4typeERKS6_SA_DpRKT0_: argument 0"}
!88 = distinct !{!88, !"_ZN13bucle_libm_rt6fputilL8polyevalINS0_11DyadicFloatILy128EEEJS3_EEENS_3cpp9enable_ifIXgtstT_Ly8EES6_E4typeERKS6_SA_DpRKT0_"}
!89 = !{!90, !87, !84, !81, !78, !75}
!90 = distinct !{!90, !91, !"_ZN13bucle_libm_rt6fputil12multiply_addILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_S5_: argument 0"}
!91 = distinct !{!91, !"_ZN13bucle_libm_rt6fputil12multiply_addILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_S5_"}
!92 = !{!93, !84, !81, !78, !75}
!93 = distinct !{!93, !94, !"_ZN13bucle_libm_rt6fputil12multiply_addILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_S5_: argument 0"}
!94 = distinct !{!94, !"_ZN13bucle_libm_rt6fputil12multiply_addILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_S5_"}
!95 = !{!96, !81, !78, !75}
!96 = distinct !{!96, !97, !"_ZN13bucle_libm_rt6fputil12multiply_addILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_S5_: argument 0"}
!97 = distinct !{!97, !"_ZN13bucle_libm_rt6fputil12multiply_addILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_S5_"}
!98 = !{!99, !78, !75}
!99 = distinct !{!99, !100, !"_ZN13bucle_libm_rt6fputil12multiply_addILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_S5_: argument 0"}
!100 = distinct !{!100, !"_ZN13bucle_libm_rt6fputil12multiply_addILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_S5_"}
!101 = !{!102, !75}
!102 = distinct !{!102, !103, !"_ZN13bucle_libm_rt6fputil12multiply_addILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_S5_: argument 0"}
!103 = distinct !{!103, !"_ZN13bucle_libm_rt6fputil12multiply_addILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_S5_"}
!104 = !{!105}
!105 = distinct !{!105, !106, !"_ZN13bucle_libm_rt6fputil12multiply_addILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_S5_: argument 0"}
!106 = distinct !{!106, !"_ZN13bucle_libm_rt6fputil12multiply_addILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_S5_"}
!107 = !{i64 0, i64 16, !58}
!108 = !{!109}
!109 = distinct !{!109, !110, !"_ZN13bucle_libm_rt9multiword5shiftILNS0_9DirectionE1ELb0EyLy2EEENS_3cpp5arrayIT1_XT2_EEES6_y: argument 0"}
!110 = distinct !{!110, !"_ZN13bucle_libm_rt9multiword5shiftILNS0_9DirectionE1ELb0EyLy2EEENS_3cpp5arrayIT1_XT2_EEES6_y"}
!111 = !{!112}
!112 = distinct !{!112, !113, !"_ZN13bucle_libm_rt9multiword5shiftILNS0_9DirectionE1ELb0EyLy2EEENS_3cpp5arrayIT1_XT2_EEES6_y: argument 0"}
!113 = distinct !{!113, !"_ZN13bucle_libm_rt9multiword5shiftILNS0_9DirectionE1ELb0EyLy2EEENS_3cpp5arrayIT1_XT2_EEES6_y"}
!114 = !{!115}
!115 = distinct !{!115, !116, !"_ZNK13bucle_libm_rt6BigIntILy128ELb0EyEmiERKS1_: argument 0"}
!116 = distinct !{!116, !"_ZNK13bucle_libm_rt6BigIntILy128ELb0EyEmiERKS1_"}
!117 = distinct !{!117, !118}
!118 = !{!"llvm.loop.mustprogress"}
!119 = !{!120}
!120 = distinct !{!120, !121, !"_ZN13bucle_libm_rt9multiword5shiftILNS0_9DirectionE0ELb0EyLy2EEENS_3cpp5arrayIT1_XT2_EEES6_y: argument 0"}
!121 = distinct !{!121, !"_ZN13bucle_libm_rt9multiword5shiftILNS0_9DirectionE0ELb0EyLy2EEENS_3cpp5arrayIT1_XT2_EEES6_y"}
!122 = !{!123}
!123 = distinct !{!123, !124, !"_ZNK13bucle_libm_rt6BigIntILy128ELb0EyErsEy: argument 0"}
!124 = distinct !{!124, !"_ZNK13bucle_libm_rt6BigIntILy128ELb0EyErsEy"}
!125 = !{!126, !123}
!126 = distinct !{!126, !127, !"_ZN13bucle_libm_rt9multiword5shiftILNS0_9DirectionE1ELb0EyLy2EEENS_3cpp5arrayIT1_XT2_EEES6_y: argument 0"}
!127 = distinct !{!127, !"_ZN13bucle_libm_rt9multiword5shiftILNS0_9DirectionE1ELb0EyLy2EEENS_3cpp5arrayIT1_XT2_EEES6_y"}
!128 = !{!129}
!129 = distinct !{!129, !130, !"_ZNK13bucle_libm_rt6BigIntILy128ELb0EyElsEy: argument 0"}
!130 = distinct !{!130, !"_ZNK13bucle_libm_rt6BigIntILy128ELb0EyElsEy"}
!131 = !{!132, !129}
!132 = distinct !{!132, !133, !"_ZN13bucle_libm_rt9multiword5shiftILNS0_9DirectionE0ELb0EyLy2EEENS_3cpp5arrayIT1_XT2_EEES6_y: argument 0"}
!133 = distinct !{!133, !"_ZN13bucle_libm_rt9multiword5shiftILNS0_9DirectionE0ELb0EyLy2EEENS_3cpp5arrayIT1_XT2_EEES6_y"}
!134 = !{!135}
!135 = distinct !{!135, !136, !"_ZZN13bucle_libm_rt4mathL3cosEdENKUljE_clEj: argument 0"}
!136 = distinct !{!136, !"_ZZN13bucle_libm_rt4mathL3cosEdENKUljE_clEj"}
!137 = !{!138}
!138 = distinct !{!138, !139, !"_ZZN13bucle_libm_rt4mathL3cosEdENKUljE_clEj: argument 0"}
!139 = distinct !{!139, !"_ZZN13bucle_libm_rt4mathL3cosEdENKUljE_clEj"}
!140 = !{!141}
!141 = distinct !{!141, !142, !"_ZN13bucle_libm_rt13asin_internalL9asin_evalERKNS_10NumberPairIdEERjRd: argument 0"}
!142 = distinct !{!142, !"_ZN13bucle_libm_rt13asin_internalL9asin_evalERKNS_10NumberPairIdEERjRd"}
!143 = !{!144}
!144 = distinct !{!144, !145, !"_ZN13bucle_libm_rt13asin_internalL9asin_evalERKNS_10NumberPairIdEERjRd: argument 0"}
!145 = distinct !{!145, !"_ZN13bucle_libm_rt13asin_internalL9asin_evalERKNS_10NumberPairIdEERjRd"}
!146 = !{!147}
!147 = distinct !{!147, !148, !"_ZN13bucle_libm_rt6fputilL8polyevalINS0_11DyadicFloatILy128EEEJS3_S3_S3_S3_S3_S3_S3_S3_S3_S3_S3_S3_S3_S3_S3_EEENS_3cpp9enable_ifIXgtstT_Ly8EES6_E4typeERKS6_SA_DpRKT0_: argument 0"}
!148 = distinct !{!148, !"_ZN13bucle_libm_rt6fputilL8polyevalINS0_11DyadicFloatILy128EEEJS3_S3_S3_S3_S3_S3_S3_S3_S3_S3_S3_S3_S3_S3_S3_EEENS_3cpp9enable_ifIXgtstT_Ly8EES6_E4typeERKS6_SA_DpRKT0_"}
!149 = !{!150, !147}
!150 = distinct !{!150, !151, !"_ZN13bucle_libm_rt6fputilL8polyevalINS0_11DyadicFloatILy128EEEJS3_S3_S3_S3_S3_S3_S3_S3_S3_S3_S3_S3_S3_S3_EEENS_3cpp9enable_ifIXgtstT_Ly8EES6_E4typeERKS6_SA_DpRKT0_: argument 0"}
!151 = distinct !{!151, !"_ZN13bucle_libm_rt6fputilL8polyevalINS0_11DyadicFloatILy128EEEJS3_S3_S3_S3_S3_S3_S3_S3_S3_S3_S3_S3_S3_S3_EEENS_3cpp9enable_ifIXgtstT_Ly8EES6_E4typeERKS6_SA_DpRKT0_"}
!152 = !{!153, !150, !147}
!153 = distinct !{!153, !154, !"_ZN13bucle_libm_rt6fputilL8polyevalINS0_11DyadicFloatILy128EEEJS3_S3_S3_S3_S3_S3_S3_S3_S3_S3_S3_S3_S3_EEENS_3cpp9enable_ifIXgtstT_Ly8EES6_E4typeERKS6_SA_DpRKT0_: argument 0"}
!154 = distinct !{!154, !"_ZN13bucle_libm_rt6fputilL8polyevalINS0_11DyadicFloatILy128EEEJS3_S3_S3_S3_S3_S3_S3_S3_S3_S3_S3_S3_S3_EEENS_3cpp9enable_ifIXgtstT_Ly8EES6_E4typeERKS6_SA_DpRKT0_"}
!155 = !{!156, !153, !150, !147}
!156 = distinct !{!156, !157, !"_ZN13bucle_libm_rt6fputilL8polyevalINS0_11DyadicFloatILy128EEEJS3_S3_S3_S3_S3_S3_S3_S3_S3_S3_S3_S3_EEENS_3cpp9enable_ifIXgtstT_Ly8EES6_E4typeERKS6_SA_DpRKT0_: argument 0"}
!157 = distinct !{!157, !"_ZN13bucle_libm_rt6fputilL8polyevalINS0_11DyadicFloatILy128EEEJS3_S3_S3_S3_S3_S3_S3_S3_S3_S3_S3_S3_EEENS_3cpp9enable_ifIXgtstT_Ly8EES6_E4typeERKS6_SA_DpRKT0_"}
!158 = !{!159, !156, !153, !150, !147}
!159 = distinct !{!159, !160, !"_ZN13bucle_libm_rt6fputilL8polyevalINS0_11DyadicFloatILy128EEEJS3_S3_S3_S3_S3_S3_S3_S3_S3_S3_S3_EEENS_3cpp9enable_ifIXgtstT_Ly8EES6_E4typeERKS6_SA_DpRKT0_: argument 0"}
!160 = distinct !{!160, !"_ZN13bucle_libm_rt6fputilL8polyevalINS0_11DyadicFloatILy128EEEJS3_S3_S3_S3_S3_S3_S3_S3_S3_S3_S3_EEENS_3cpp9enable_ifIXgtstT_Ly8EES6_E4typeERKS6_SA_DpRKT0_"}
!161 = !{!162, !159, !156, !153, !150, !147}
!162 = distinct !{!162, !163, !"_ZN13bucle_libm_rt6fputilL8polyevalINS0_11DyadicFloatILy128EEEJS3_S3_S3_S3_S3_S3_S3_S3_S3_S3_EEENS_3cpp9enable_ifIXgtstT_Ly8EES6_E4typeERKS6_SA_DpRKT0_: argument 0"}
!163 = distinct !{!163, !"_ZN13bucle_libm_rt6fputilL8polyevalINS0_11DyadicFloatILy128EEEJS3_S3_S3_S3_S3_S3_S3_S3_S3_S3_EEENS_3cpp9enable_ifIXgtstT_Ly8EES6_E4typeERKS6_SA_DpRKT0_"}
!164 = !{!165, !162, !159, !156, !153, !150, !147}
!165 = distinct !{!165, !166, !"_ZN13bucle_libm_rt6fputilL8polyevalINS0_11DyadicFloatILy128EEEJS3_S3_S3_S3_S3_S3_S3_S3_S3_EEENS_3cpp9enable_ifIXgtstT_Ly8EES6_E4typeERKS6_SA_DpRKT0_: argument 0"}
!166 = distinct !{!166, !"_ZN13bucle_libm_rt6fputilL8polyevalINS0_11DyadicFloatILy128EEEJS3_S3_S3_S3_S3_S3_S3_S3_S3_EEENS_3cpp9enable_ifIXgtstT_Ly8EES6_E4typeERKS6_SA_DpRKT0_"}
!167 = !{!168, !165, !162, !159, !156, !153, !150, !147}
!168 = distinct !{!168, !169, !"_ZN13bucle_libm_rt6fputilL8polyevalINS0_11DyadicFloatILy128EEEJS3_S3_S3_S3_S3_S3_S3_S3_EEENS_3cpp9enable_ifIXgtstT_Ly8EES6_E4typeERKS6_SA_DpRKT0_: argument 0"}
!169 = distinct !{!169, !"_ZN13bucle_libm_rt6fputilL8polyevalINS0_11DyadicFloatILy128EEEJS3_S3_S3_S3_S3_S3_S3_S3_EEENS_3cpp9enable_ifIXgtstT_Ly8EES6_E4typeERKS6_SA_DpRKT0_"}
!170 = !{!171, !168, !165, !162, !159, !156, !153, !150, !147}
!171 = distinct !{!171, !172, !"_ZN13bucle_libm_rt6fputilL8polyevalINS0_11DyadicFloatILy128EEEJS3_S3_S3_S3_S3_S3_S3_EEENS_3cpp9enable_ifIXgtstT_Ly8EES6_E4typeERKS6_SA_DpRKT0_: argument 0"}
!172 = distinct !{!172, !"_ZN13bucle_libm_rt6fputilL8polyevalINS0_11DyadicFloatILy128EEEJS3_S3_S3_S3_S3_S3_S3_EEENS_3cpp9enable_ifIXgtstT_Ly8EES6_E4typeERKS6_SA_DpRKT0_"}
!173 = !{!174, !171, !168, !165, !162, !159, !156, !153, !150, !147}
!174 = distinct !{!174, !175, !"_ZN13bucle_libm_rt6fputil12multiply_addILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_S5_: argument 0"}
!175 = distinct !{!175, !"_ZN13bucle_libm_rt6fputil12multiply_addILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_S5_"}
!176 = !{!177, !168, !165, !162, !159, !156, !153, !150, !147}
!177 = distinct !{!177, !178, !"_ZN13bucle_libm_rt6fputil12multiply_addILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_S5_: argument 0"}
!178 = distinct !{!178, !"_ZN13bucle_libm_rt6fputil12multiply_addILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_S5_"}
!179 = !{!180, !165, !162, !159, !156, !153, !150, !147}
!180 = distinct !{!180, !181, !"_ZN13bucle_libm_rt6fputil12multiply_addILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_S5_: argument 0"}
!181 = distinct !{!181, !"_ZN13bucle_libm_rt6fputil12multiply_addILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_S5_"}
!182 = !{!183, !162, !159, !156, !153, !150, !147}
!183 = distinct !{!183, !184, !"_ZN13bucle_libm_rt6fputil12multiply_addILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_S5_: argument 0"}
!184 = distinct !{!184, !"_ZN13bucle_libm_rt6fputil12multiply_addILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_S5_"}
!185 = !{!186, !159, !156, !153, !150, !147}
!186 = distinct !{!186, !187, !"_ZN13bucle_libm_rt6fputil12multiply_addILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_S5_: argument 0"}
!187 = distinct !{!187, !"_ZN13bucle_libm_rt6fputil12multiply_addILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_S5_"}
!188 = !{!189, !156, !153, !150, !147}
!189 = distinct !{!189, !190, !"_ZN13bucle_libm_rt6fputil12multiply_addILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_S5_: argument 0"}
!190 = distinct !{!190, !"_ZN13bucle_libm_rt6fputil12multiply_addILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_S5_"}
!191 = !{!192, !153, !150, !147}
!192 = distinct !{!192, !193, !"_ZN13bucle_libm_rt6fputil12multiply_addILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_S5_: argument 0"}
!193 = distinct !{!193, !"_ZN13bucle_libm_rt6fputil12multiply_addILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_S5_"}
!194 = !{!195, !150, !147}
!195 = distinct !{!195, !196, !"_ZN13bucle_libm_rt6fputil12multiply_addILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_S5_: argument 0"}
!196 = distinct !{!196, !"_ZN13bucle_libm_rt6fputil12multiply_addILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_S5_"}
!197 = !{!198, !147}
!198 = distinct !{!198, !199, !"_ZN13bucle_libm_rt6fputil12multiply_addILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_S5_: argument 0"}
!199 = distinct !{!199, !"_ZN13bucle_libm_rt6fputil12multiply_addILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_S5_"}
!200 = !{!201}
!201 = distinct !{!201, !202, !"_ZN13bucle_libm_rt13asin_internalL9asin_evalERKNS_10NumberPairIdEERjRd: argument 0"}
!202 = distinct !{!202, !"_ZN13bucle_libm_rt13asin_internalL9asin_evalERKNS_10NumberPairIdEERjRd"}
!203 = !{!204}
!204 = distinct !{!204, !205, !"_ZN13bucle_libm_rt13asin_internalL9asin_evalERKNS_10NumberPairIdEERjRd: argument 0"}
!205 = distinct !{!205, !"_ZN13bucle_libm_rt13asin_internalL9asin_evalERKNS_10NumberPairIdEERjRd"}
!206 = !{!50, !49, i64 8}
!207 = !{!50, !49, i64 0}
!208 = !{!209, !209, i64 0}
!209 = !{!"float", !31, i64 0}
!210 = !{!211}
!211 = distinct !{!211, !212, !"_ZN13bucle_libm_rt12_GLOBAL__N_18exp_f128Eddii: argument 0"}
!212 = distinct !{!212, !"_ZN13bucle_libm_rt12_GLOBAL__N_18exp_f128Eddii"}
!213 = !{!214, !49, i64 0}
!214 = !{!"_ZTSN13bucle_libm_rt6fputil12TripleDoubleE", !49, i64 0, !49, i64 8, !49, i64 16}
!215 = !{!216, !218, !211}
!216 = distinct !{!216, !217, !"_ZN13bucle_libm_rt6fputilL8polyevalINS0_11DyadicFloatILy128EEEJS3_S3_S3_S3_S3_S3_S3_EEENS_3cpp9enable_ifIXgtstT_Ly8EES6_E4typeERKS6_SA_DpRKT0_: argument 0"}
!217 = distinct !{!217, !"_ZN13bucle_libm_rt6fputilL8polyevalINS0_11DyadicFloatILy128EEEJS3_S3_S3_S3_S3_S3_S3_EEENS_3cpp9enable_ifIXgtstT_Ly8EES6_E4typeERKS6_SA_DpRKT0_"}
!218 = distinct !{!218, !219, !"_ZN13bucle_libm_rt12_GLOBAL__N_116poly_approx_f128ERKNS_6fputil11DyadicFloatILy128EEE: argument 0"}
!219 = distinct !{!219, !"_ZN13bucle_libm_rt12_GLOBAL__N_116poly_approx_f128ERKNS_6fputil11DyadicFloatILy128EEE"}
!220 = !{!221, !216, !218, !211}
!221 = distinct !{!221, !222, !"_ZN13bucle_libm_rt6fputil12multiply_addILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_S5_: argument 0"}
!222 = distinct !{!222, !"_ZN13bucle_libm_rt6fputil12multiply_addILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_S5_"}
!223 = !{!224}
!224 = distinct !{!224, !225, !"_ZN13bucle_libm_rt4math28log_range_reduction_internal19log_range_reductionEdRKNS1_5LogRRERNS_6fputil11DyadicFloatILy128EEE: argument 0"}
!225 = distinct !{!225, !"_ZN13bucle_libm_rt4math28log_range_reduction_internal19log_range_reductionEdRKNS1_5LogRRERNS_6fputil11DyadicFloatILy128EEE"}
!226 = !{!227, !229, !224}
!227 = distinct !{!227, !228, !"_ZNK13bucle_libm_rt6BigIntILy128ELb1EyE7ful_mulILy128EEEDaRKNS0_IXT_ELb1EyEE: argument 0"}
!228 = distinct !{!228, !"_ZNK13bucle_libm_rt6BigIntILy128ELb1EyE7ful_mulILy128EEEDaRKNS0_IXT_ELb1EyEE"}
!229 = distinct !{!229, !230, !"_ZNK13bucle_libm_rt6BigIntILy128ELb1EyEmlERKS1_: argument 0"}
!230 = distinct !{!230, !"_ZNK13bucle_libm_rt6BigIntILy128ELb1EyEmlERKS1_"}
!231 = distinct !{!231, !118, !232, !233, !234}
!232 = !{!"llvm.loop.vectorize.width", i32 1}
!233 = !{!"llvm.loop.interleave.count", i32 1}
!234 = !{!"llvm.loop.unroll.runtime.disable"}
!235 = !{!229, !224}
!236 = !{!237}
!237 = distinct !{!237, !238, !"_ZNK13bucle_libm_rt6BigIntILy128ELb1EyEplERKS1_: argument 0"}
!238 = distinct !{!238, !"_ZNK13bucle_libm_rt6BigIntILy128ELb1EyEplERKS1_"}
!239 = !{!240, !242, !224}
!240 = distinct !{!240, !241, !"_ZNK13bucle_libm_rt6BigIntILy128ELb1EyE7ful_mulILy128EEEDaRKNS0_IXT_ELb1EyEE: argument 0"}
!241 = distinct !{!241, !"_ZNK13bucle_libm_rt6BigIntILy128ELb1EyE7ful_mulILy128EEEDaRKNS0_IXT_ELb1EyEE"}
!242 = distinct !{!242, !243, !"_ZNK13bucle_libm_rt6BigIntILy128ELb1EyEmlERKS1_: argument 0"}
!243 = distinct !{!243, !"_ZNK13bucle_libm_rt6BigIntILy128ELb1EyEmlERKS1_"}
!244 = distinct !{!244, !118, !232, !233, !234}
!245 = !{!242, !224}
!246 = !{!247, !224}
!247 = distinct !{!247, !248, !"_ZN13bucle_libm_rt9multiword5shiftILNS0_9DirectionE0ELb0EyLy2EEENS_3cpp5arrayIT1_XT2_EEES6_y: argument 0"}
!248 = distinct !{!248, !"_ZN13bucle_libm_rt9multiword5shiftILNS0_9DirectionE0ELb0EyLy2EEENS_3cpp5arrayIT1_XT2_EEES6_y"}
!249 = !{!250, !224}
!250 = distinct !{!250, !251, !"_ZN13bucle_libm_rt9multiword5shiftILNS0_9DirectionE0ELb0EyLy2EEENS_3cpp5arrayIT1_XT2_EEES6_y: argument 0"}
!251 = distinct !{!251, !"_ZN13bucle_libm_rt9multiword5shiftILNS0_9DirectionE0ELb0EyLy2EEENS_3cpp5arrayIT1_XT2_EEES6_y"}
!252 = !{!253}
!253 = distinct !{!253, !254, !"_ZN17bucle_libm_rt_tan4math31range_reduction_double_internalL26range_reduction_small_f128Ed: argument 0"}
!254 = distinct !{!254, !"_ZN17bucle_libm_rt_tan4math31range_reduction_double_internalL26range_reduction_small_f128Ed"}
!255 = !{!256, !30, i64 4}
!256 = !{!"_ZTSN17bucle_libm_rt_tan6fputil11DyadicFloatILy128EEE", !257, i64 0, !30, i64 4, !258, i64 8}
!257 = !{!"_ZTSN17bucle_libm_rt_tan4SignE", !56, i64 0}
!258 = !{!"_ZTSN17bucle_libm_rt_tan6BigIntILy128ELb0EyEE", !259, i64 0}
!259 = !{!"_ZTSN17bucle_libm_rt_tan3cpp5arrayIyLy2EEE", !31, i64 0}
!260 = !{!261}
!261 = distinct !{!261, !262, !"_ZNK17bucle_libm_rt_tan4math31range_reduction_double_internal19LargeRangeReduction8accurateEv: argument 0"}
!262 = distinct !{!262, !"_ZNK17bucle_libm_rt_tan4math31range_reduction_double_internal19LargeRangeReduction8accurateEv"}
!263 = !{!264}
!264 = distinct !{!264, !265, !"_ZN17bucle_libm_rt_tan12_GLOBAL__N_18tan_evalERKNS_6fputil11DyadicFloatILy128EEE: argument 0"}
!265 = distinct !{!265, !"_ZN17bucle_libm_rt_tan12_GLOBAL__N_18tan_evalERKNS_6fputil11DyadicFloatILy128EEE"}
!266 = !{!267, !264}
!267 = distinct !{!267, !268, !"_ZN17bucle_libm_rt_tan6fputilL8polyevalINS0_11DyadicFloatILy128EEEJS3_S3_S3_S3_S3_S3_S3_S3_EEENS_3cpp9enable_ifIXgtstT_Ly8EES6_E4typeERKS6_SA_DpRKT0_: argument 0"}
!268 = distinct !{!268, !"_ZN17bucle_libm_rt_tan6fputilL8polyevalINS0_11DyadicFloatILy128EEEJS3_S3_S3_S3_S3_S3_S3_S3_EEENS_3cpp9enable_ifIXgtstT_Ly8EES6_E4typeERKS6_SA_DpRKT0_"}
!269 = !{!270, !267, !264}
!270 = distinct !{!270, !271, !"_ZN17bucle_libm_rt_tan6fputilL8polyevalINS0_11DyadicFloatILy128EEEJS3_S3_S3_S3_S3_S3_S3_EEENS_3cpp9enable_ifIXgtstT_Ly8EES6_E4typeERKS6_SA_DpRKT0_: argument 0"}
!271 = distinct !{!271, !"_ZN17bucle_libm_rt_tan6fputilL8polyevalINS0_11DyadicFloatILy128EEEJS3_S3_S3_S3_S3_S3_S3_EEENS_3cpp9enable_ifIXgtstT_Ly8EES6_E4typeERKS6_SA_DpRKT0_"}
!272 = !{!273, !270, !267, !264}
!273 = distinct !{!273, !274, !"_ZN17bucle_libm_rt_tan6fputilL8polyevalINS0_11DyadicFloatILy128EEEJS3_S3_S3_S3_S3_S3_EEENS_3cpp9enable_ifIXgtstT_Ly8EES6_E4typeERKS6_SA_DpRKT0_: argument 0"}
!274 = distinct !{!274, !"_ZN17bucle_libm_rt_tan6fputilL8polyevalINS0_11DyadicFloatILy128EEEJS3_S3_S3_S3_S3_S3_EEENS_3cpp9enable_ifIXgtstT_Ly8EES6_E4typeERKS6_SA_DpRKT0_"}
!275 = !{!276, !273, !270, !267, !264}
!276 = distinct !{!276, !277, !"_ZN17bucle_libm_rt_tan6fputilL8polyevalINS0_11DyadicFloatILy128EEEJS3_S3_S3_S3_S3_EEENS_3cpp9enable_ifIXgtstT_Ly8EES6_E4typeERKS6_SA_DpRKT0_: argument 0"}
!277 = distinct !{!277, !"_ZN17bucle_libm_rt_tan6fputilL8polyevalINS0_11DyadicFloatILy128EEEJS3_S3_S3_S3_S3_EEENS_3cpp9enable_ifIXgtstT_Ly8EES6_E4typeERKS6_SA_DpRKT0_"}
!278 = !{!279, !276, !273, !270, !267, !264}
!279 = distinct !{!279, !280, !"_ZN17bucle_libm_rt_tan6fputilL8polyevalINS0_11DyadicFloatILy128EEEJS3_S3_S3_S3_EEENS_3cpp9enable_ifIXgtstT_Ly8EES6_E4typeERKS6_SA_DpRKT0_: argument 0"}
!280 = distinct !{!280, !"_ZN17bucle_libm_rt_tan6fputilL8polyevalINS0_11DyadicFloatILy128EEEJS3_S3_S3_S3_EEENS_3cpp9enable_ifIXgtstT_Ly8EES6_E4typeERKS6_SA_DpRKT0_"}
!281 = !{!282, !279, !276, !273, !270, !267, !264}
!282 = distinct !{!282, !283, !"_ZN17bucle_libm_rt_tan6fputilL8polyevalINS0_11DyadicFloatILy128EEEJS3_S3_S3_EEENS_3cpp9enable_ifIXgtstT_Ly8EES6_E4typeERKS6_SA_DpRKT0_: argument 0"}
!283 = distinct !{!283, !"_ZN17bucle_libm_rt_tan6fputilL8polyevalINS0_11DyadicFloatILy128EEEJS3_S3_S3_EEENS_3cpp9enable_ifIXgtstT_Ly8EES6_E4typeERKS6_SA_DpRKT0_"}
!284 = !{!285, !282, !279, !276, !273, !270, !267, !264}
!285 = distinct !{!285, !286, !"_ZN17bucle_libm_rt_tan6fputilL8polyevalINS0_11DyadicFloatILy128EEEJS3_S3_EEENS_3cpp9enable_ifIXgtstT_Ly8EES6_E4typeERKS6_SA_DpRKT0_: argument 0"}
!286 = distinct !{!286, !"_ZN17bucle_libm_rt_tan6fputilL8polyevalINS0_11DyadicFloatILy128EEEJS3_S3_EEENS_3cpp9enable_ifIXgtstT_Ly8EES6_E4typeERKS6_SA_DpRKT0_"}
!287 = !{!288, !285, !282, !279, !276, !273, !270, !267, !264}
!288 = distinct !{!288, !289, !"_ZN17bucle_libm_rt_tan6fputilL8polyevalINS0_11DyadicFloatILy128EEEJS3_EEENS_3cpp9enable_ifIXgtstT_Ly8EES6_E4typeERKS6_SA_DpRKT0_: argument 0"}
!289 = distinct !{!289, !"_ZN17bucle_libm_rt_tan6fputilL8polyevalINS0_11DyadicFloatILy128EEEJS3_EEENS_3cpp9enable_ifIXgtstT_Ly8EES6_E4typeERKS6_SA_DpRKT0_"}
!290 = !{!291, !288, !285, !282, !279, !276, !273, !270, !267, !264}
!291 = distinct !{!291, !292, !"_ZN17bucle_libm_rt_tan6fputil12multiply_addILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_S5_: argument 0"}
!292 = distinct !{!292, !"_ZN17bucle_libm_rt_tan6fputil12multiply_addILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_S5_"}
!293 = !{!294, !285, !282, !279, !276, !273, !270, !267, !264}
!294 = distinct !{!294, !295, !"_ZN17bucle_libm_rt_tan6fputil12multiply_addILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_S5_: argument 0"}
!295 = distinct !{!295, !"_ZN17bucle_libm_rt_tan6fputil12multiply_addILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_S5_"}
!296 = !{!297, !282, !279, !276, !273, !270, !267, !264}
!297 = distinct !{!297, !298, !"_ZN17bucle_libm_rt_tan6fputil12multiply_addILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_S5_: argument 0"}
!298 = distinct !{!298, !"_ZN17bucle_libm_rt_tan6fputil12multiply_addILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_S5_"}
!299 = !{!300, !279, !276, !273, !270, !267, !264}
!300 = distinct !{!300, !301, !"_ZN17bucle_libm_rt_tan6fputil12multiply_addILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_S5_: argument 0"}
!301 = distinct !{!301, !"_ZN17bucle_libm_rt_tan6fputil12multiply_addILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_S5_"}
!302 = !{!303, !276, !273, !270, !267, !264}
!303 = distinct !{!303, !304, !"_ZN17bucle_libm_rt_tan6fputil12multiply_addILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_S5_: argument 0"}
!304 = distinct !{!304, !"_ZN17bucle_libm_rt_tan6fputil12multiply_addILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_S5_"}
!305 = !{!306, !273, !270, !267, !264}
!306 = distinct !{!306, !307, !"_ZN17bucle_libm_rt_tan6fputil12multiply_addILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_S5_: argument 0"}
!307 = distinct !{!307, !"_ZN17bucle_libm_rt_tan6fputil12multiply_addILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_S5_"}
!308 = !{!309, !270, !267, !264}
!309 = distinct !{!309, !310, !"_ZN17bucle_libm_rt_tan6fputil12multiply_addILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_S5_: argument 0"}
!310 = distinct !{!310, !"_ZN17bucle_libm_rt_tan6fputil12multiply_addILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_S5_"}
!311 = !{!312, !267, !264}
!312 = distinct !{!312, !313, !"_ZN17bucle_libm_rt_tan6fputil12multiply_addILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_S5_: argument 0"}
!313 = distinct !{!313, !"_ZN17bucle_libm_rt_tan6fputil12multiply_addILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_S5_"}
!314 = !{!315}
!315 = distinct !{!315, !316, !"_ZZN17bucle_libm_rt_tan3tanEdENK3$_0clEj: argument 0"}
!316 = distinct !{!316, !"_ZZN17bucle_libm_rt_tan3tanEdENK3$_0clEj"}
!317 = !{!318}
!318 = distinct !{!318, !319, !"_ZN17bucle_libm_rt_tan12_GLOBAL__N_118newton_raphson_divERKNS_6fputil11DyadicFloatILy128EEES3_d: argument 0"}
!319 = distinct !{!319, !"_ZN17bucle_libm_rt_tan12_GLOBAL__N_118newton_raphson_divERKNS_6fputil11DyadicFloatILy128EEES3_d"}
!320 = !{!321}
!321 = distinct !{!321, !322, !"_ZNK17bucle_libm_rt_tan6BigIntILy128ELb0EyErsEy: argument 0"}
!322 = distinct !{!322, !"_ZNK17bucle_libm_rt_tan6BigIntILy128ELb0EyErsEy"}
!323 = !{!324, !321}
!324 = distinct !{!324, !325, !"_ZN17bucle_libm_rt_tan9multiword5shiftILNS0_9DirectionE1ELb0EyLy2EEENS_3cpp5arrayIT1_XT2_EEES6_y: argument 0"}
!325 = distinct !{!325, !"_ZN17bucle_libm_rt_tan9multiword5shiftILNS0_9DirectionE1ELb0EyLy2EEENS_3cpp5arrayIT1_XT2_EEES6_y"}
!326 = !{!327}
!327 = distinct !{!327, !328, !"_ZNK17bucle_libm_rt_tan6BigIntILy128ELb0EyElsEy: argument 0"}
!328 = distinct !{!328, !"_ZNK17bucle_libm_rt_tan6BigIntILy128ELb0EyElsEy"}
!329 = !{!330, !327}
!330 = distinct !{!330, !331, !"_ZN17bucle_libm_rt_tan9multiword5shiftILNS0_9DirectionE0ELb0EyLy2EEENS_3cpp5arrayIT1_XT2_EEES6_y: argument 0"}
!331 = distinct !{!331, !"_ZN17bucle_libm_rt_tan9multiword5shiftILNS0_9DirectionE0ELb0EyLy2EEENS_3cpp5arrayIT1_XT2_EEES6_y"}
!332 = !{!333}
!333 = distinct !{!333, !334, !"_ZN17bucle_libm_rt_tan9multiword5shiftILNS0_9DirectionE1ELb0EyLy2EEENS_3cpp5arrayIT1_XT2_EEES6_y: argument 0"}
!334 = distinct !{!334, !"_ZN17bucle_libm_rt_tan9multiword5shiftILNS0_9DirectionE1ELb0EyLy2EEENS_3cpp5arrayIT1_XT2_EEES6_y"}
!335 = !{!336}
!336 = distinct !{!336, !337, !"_ZN17bucle_libm_rt_tan9multiword5shiftILNS0_9DirectionE1ELb0EyLy2EEENS_3cpp5arrayIT1_XT2_EEES6_y: argument 0"}
!337 = distinct !{!337, !"_ZN17bucle_libm_rt_tan9multiword5shiftILNS0_9DirectionE1ELb0EyLy2EEENS_3cpp5arrayIT1_XT2_EEES6_y"}
!338 = !{!339}
!339 = distinct !{!339, !340, !"_ZNK17bucle_libm_rt_tan6BigIntILy128ELb0EyEmiERKS1_: argument 0"}
!340 = distinct !{!340, !"_ZNK17bucle_libm_rt_tan6BigIntILy128ELb0EyEmiERKS1_"}
!341 = distinct !{!341, !118}
!342 = !{!343}
!343 = distinct !{!343, !344, !"_ZN17bucle_libm_rt_tan9multiword5shiftILNS0_9DirectionE0ELb0EyLy2EEENS_3cpp5arrayIT1_XT2_EEES6_y: argument 0"}
!344 = distinct !{!344, !"_ZN17bucle_libm_rt_tan9multiword5shiftILNS0_9DirectionE0ELb0EyLy2EEENS_3cpp5arrayIT1_XT2_EEES6_y"}
!345 = !{!346, !49, i64 8}
!346 = !{!"_ZTSN17bucle_libm_rt_pow10NumberPairIdEE", !49, i64 0, !49, i64 8}
!347 = !{!346, !49, i64 0}
!348 = !{!349, !49, i64 16}
!349 = !{!"_ZTSN17bucle_libm_rt_pow6fputil12TripleDoubleE", !49, i64 0, !49, i64 8, !49, i64 16}
!350 = !{!349, !49, i64 8}
!351 = !{!352, !352, i64 0}
!352 = !{!"p1 _ZTS8PoolPage", !44, i64 0}
!353 = !{!354, !355, i64 16}
!354 = !{!"PoolPage", !352, i64 0, !352, i64 8, !355, i64 16, !43, i64 24, !43, i64 32, !26, i64 40, !26, i64 44, !26, i64 48}
!355 = !{!"p1 _ZTS8PoolFree", !44, i64 0}
!356 = !{!354, !43, i64 32}
!357 = !{!354, !43, i64 24}
!358 = !{!354, !352, i64 8}
!359 = !{!354, !352, i64 0}
!360 = !{!354, !26, i64 44}
!361 = !{!354, !26, i64 48}
!362 = !{!354, !26, i64 40}
!363 = !{!364, !355, i64 0}
!364 = !{!"PoolFree", !355, i64 0}
!365 = !{!366, !352, i64 0}
!366 = !{!"PoolHeader", !352, i64 0, !42, i64 8}
!367 = !{!366, !42, i64 8}
!368 = !{!"branch_weights", !"expected", i32 2000, i32 1}
