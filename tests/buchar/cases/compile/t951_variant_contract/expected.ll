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
@__const._ZN13bucle_libm_rt4math20sincos_eval_internal11sincos_evalERKNS_6fputil11DyadicFloatILy128EEERS4_S7_.SIN_COEFFS = private unnamed_addr constant [7 x %"struct.bucle_libm_rt::fputil::DyadicFloat"] [%"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -127, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 0, i64 -9223372036854775808] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -130, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6148914691236517205, i64 -6148914691236517206] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -134, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -8608480567731124087, i64 -8608480567731124088] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -140, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 58561092297490640, i64 -3455104445551947763] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -146, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6200968995500953330, i64 -5120842182013903747] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -153, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 4197114891794091792, i64 -2940240054281888641] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -160, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 2024806264520058526, i64 -5723458724435571739] } } }], align 16
@__const._ZN13bucle_libm_rt4math20sincos_eval_internal11sincos_evalERKNS_6fputil11DyadicFloatILy128EEERS4_S7_.COS_COEFFS = private unnamed_addr constant [7 x %"struct.bucle_libm_rt::fputil::DyadicFloat"] [%"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -127, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 0, i64 -9223372036854775808] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 0, i64 -9223372036854775808] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -132, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6148914691236517205, i64 -6148914691236517206] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -137, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6968769983401386166, i64 -5329059399071648245] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -143, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 58561092297490640, i64 -3455104445551947763] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" { i8 1 }, i32 -149, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 8650124011142672987, i64 -7786022560353033321] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -156, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 2798076594529394528, i64 -8109074727424442966] } } }], align 16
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
@_ZN17bucle_libm_rt_tan4math31range_reduction_double_internal17SIN_K_PI_OVER_128E = internal unnamed_addr constant [256 x { double, double }] [{ double, double } zeroinitializer, { double, double } { double 0xBBFB1D63091A0130, double 0x3F992155F7A3667E }, { double, double } { double 0xBC2912BD0D569A90, double 0x3FA91F65F10DD814 }, { double, double } { double 0xBC49A088A8BF6B2C, double 0x3FB2D52092CE19F6 }, { double, double } { double 0xBC3E2718D26ED688, double 0x3FB917A6BC29B42C }, { double, double } { double 0x3C4A2704729AE56D, double 0x3FBF564E56A9730E }, { double, double } { double 0x3C513000A89A11E0, double 0x3FC2C8106E8E613A }, { double, double } { double 0x3C6531FF779DDAC6, double 0x3FC5E214448B3FC6 }, { double, double } { double 0xBC626D19B9FF8D82, double 0x3FC8F8B83C69A60B }, { double, double } { double 0xBC1AF1439E521935, double 0x3FCC0B826A7E4F63 }, { double, double } { double 0xBC642DEEF11DA2C4, double 0x3FCF19F97B215F1B }, { double, double } { double 0x3C7824C20AB7AA9A, double 0x3FD111D262B1F677 }, { double, double } { double 0xBC75D28DA2C4612D, double 0x3FD294062ED59F06 }, { double, double } { double 0x3C70C97C4AFA2518, double 0x3FD4135C94176601 }, { double, double } { double 0xBC1EFDC0D58CF620, double 0x3FD58F9A75AB1FDD }, { double, double } { double 0xBC744B19E0864C5D, double 0x3FD7088530FA459F }, { double, double } { double 0xBC672CEDD3D5A610, double 0x3FD87DE2A6AEA963 }, { double, double } { double 0x3C66DA81290BDBAB, double 0x3FD9EF7943A8ED8A }, { double, double } { double 0x3C65B362CB974183, double 0x3FDB5D1009E15CC0 }, { double, double } { double 0x3C56850E59C37F8F, double 0x3FDCC66E9931C45E }, { double, double } { double 0x3C5E0D891D3C6841, double 0x3FDE2B5D3806F63B }, { double, double } { double 0xBC32EC1FC1B776B8, double 0x3FDF8BA4DBF89ABA }, { double, double } { double 0xBC8A5A014347406C, double 0x3FE073879922FFEE }, { double, double } { double 0xBC8EF23B69ABE4F1, double 0x3FE11EB3541B4B23 }, { double, double } { double 0x3C8B25DD267F6600, double 0x3FE1C73B39AE68C8 }, { double, double } { double 0xBC85DA743EF3770C, double 0x3FE26D054CDD12DF }, { double, double } { double 0xBC6EFCC626F74A6F, double 0x3FE30FF7FCE17035 }, { double, double } { double 0x3C7E3E25E3954964, double 0x3FE3AFFA292050B9 }, { double, double } { double 0x3C68076A2CFDC6B3, double 0x3FE44CF325091DD6 }, { double, double } { double 0x3C63C293EDCEB327, double 0x3FE4E6CABBE3E5E9 }, { double, double } { double 0xBC875720992BFBB2, double 0x3FE57D69348CECA0 }, { double, double } { double 0xBC7251B352FF2A37, double 0x3FE610B7551D2CDF }, { double, double } { double 0xBC8BDD3413B26456, double 0x3FE6A09E667F3BCD }, { double, double } { double 0x3C80D4EF0F1D915C, double 0x3FE72D0837EFFF96 }, { double, double } { double 0xBC70F537ACDF0AD7, double 0x3FE7B5DF226AAFAF }, { double, double } { double 0xBC76F420F8EA3475, double 0x3FE83B0E0BFF976E }, { double, double } { double 0xBC82C5E12ED1336D, double 0x3FE8BC806B151741 }, { double, double } { double 0x3C83D419A920DF0B, double 0x3FE93A22499263FB }, { double, double } { double 0xBC830EE286712474, double 0x3FE9B3E047F38741 }, { double, double } { double 0xBC7128BB015DF175, double 0x3FEA29A7A0462782 }, { double, double } { double 0x3C39F630E8B6DAC8, double 0x3FEA9B66290EA1A3 }, { double, double } { double 0xBC8926DA300FFCCE, double 0x3FEB090A58150200 }, { double, double } { double 0xBC8BC69F324E6D61, double 0x3FEB728345196E3E }, { double, double } { double 0xBC8825A732AC700A, double 0x3FEBD7C0AC6F952A }, { double, double } { double 0xBC76E0B1757C8D07, double 0x3FEC38B2F180BDB1 }, { double, double } { double 0xBC52FB761E946603, double 0x3FEC954B213411F5 }, { double, double } { double 0xBC5E7B6BB5AB58AE, double 0x3FECED7AF43CC773 }, { double, double } { double 0xBC84EF5295D25AF2, double 0x3FED4134D14DC93A }, { double, double } { double 0x3C7457E610231AC2, double 0x3FED906BCF328D46 }, { double, double } { double 0x3C883C37C6107DB3, double 0x3FEDDB13B6CCC23C }, { double, double } { double 0xBC8014C76C126527, double 0x3FEE212104F686E5 }, { double, double } { double 0xBC616B56F2847754, double 0x3FEE6288EC48E112 }, { double, double } { double 0x3C8760B1E2E3F81E, double 0x3FEE9F4156C62DDA }, { double, double } { double 0x3C7E82C791F59CC2, double 0x3FEED740E7684963 }, { double, double } { double 0x3C752C7ADC6B4989, double 0x3FEF0A7EFB9230D7 }, { double, double } { double 0xBC7D7BAFB51F72E6, double 0x3FEF38F3AC64E589 }, { double, double } { double 0x3C7562172A361FD3, double 0x3FEF6297CFF75CB0 }, { double, double } { double 0x3C7AB256778FFCB6, double 0x3FEF8764FA714BA9 }, { double, double } { double 0xBC87A0A8CA13571F, double 0x3FEFA7557F08A517 }, { double, double } { double 0x3C81EC8668ECACEE, double 0x3FEFC26470E19FD3 }, { double, double } { double 0xBC887DF6378811C7, double 0x3FEFD88DA3D12526 }, { double, double } { double 0x3C6521ECD0C67E35, double 0x3FEFE9CDAD01883A }, { double, double } { double 0xBC6C57BC2E24AA15, double 0x3FEFF621E3796D7E }, { double, double } { double 0xBC81354D4556E4CB, double 0x3FEFFD886084CD0D }, { double, double } { double 0.000000e+00, double 1.000000e+00 }, { double, double } { double 0xBC81354D4556E4CB, double 0x3FEFFD886084CD0D }, { double, double } { double 0xBC6C57BC2E24AA15, double 0x3FEFF621E3796D7E }, { double, double } { double 0x3C6521ECD0C67E35, double 0x3FEFE9CDAD01883A }, { double, double } { double 0xBC887DF6378811C7, double 0x3FEFD88DA3D12526 }, { double, double } { double 0x3C81EC8668ECACEE, double 0x3FEFC26470E19FD3 }, { double, double } { double 0xBC87A0A8CA13571F, double 0x3FEFA7557F08A517 }, { double, double } { double 0x3C7AB256778FFCB6, double 0x3FEF8764FA714BA9 }, { double, double } { double 0x3C7562172A361FD3, double 0x3FEF6297CFF75CB0 }, { double, double } { double 0xBC7D7BAFB51F72E6, double 0x3FEF38F3AC64E589 }, { double, double } { double 0x3C752C7ADC6B4989, double 0x3FEF0A7EFB9230D7 }, { double, double } { double 0x3C7E82C791F59CC2, double 0x3FEED740E7684963 }, { double, double } { double 0x3C8760B1E2E3F81E, double 0x3FEE9F4156C62DDA }, { double, double } { double 0xBC616B56F2847754, double 0x3FEE6288EC48E112 }, { double, double } { double 0xBC8014C76C126527, double 0x3FEE212104F686E5 }, { double, double } { double 0x3C883C37C6107DB3, double 0x3FEDDB13B6CCC23C }, { double, double } { double 0x3C7457E610231AC2, double 0x3FED906BCF328D46 }, { double, double } { double 0xBC84EF5295D25AF2, double 0x3FED4134D14DC93A }, { double, double } { double 0xBC5E7B6BB5AB58AE, double 0x3FECED7AF43CC773 }, { double, double } { double 0xBC52FB761E946603, double 0x3FEC954B213411F5 }, { double, double } { double 0xBC76E0B1757C8D07, double 0x3FEC38B2F180BDB1 }, { double, double } { double 0xBC8825A732AC700A, double 0x3FEBD7C0AC6F952A }, { double, double } { double 0xBC8BC69F324E6D61, double 0x3FEB728345196E3E }, { double, double } { double 0xBC8926DA300FFCCE, double 0x3FEB090A58150200 }, { double, double } { double 0x3C39F630E8B6DAC8, double 0x3FEA9B66290EA1A3 }, { double, double } { double 0xBC7128BB015DF175, double 0x3FEA29A7A0462782 }, { double, double } { double 0xBC830EE286712474, double 0x3FE9B3E047F38741 }, { double, double } { double 0x3C83D419A920DF0B, double 0x3FE93A22499263FB }, { double, double } { double 0xBC82C5E12ED1336D, double 0x3FE8BC806B151741 }, { double, double } { double 0xBC76F420F8EA3475, double 0x3FE83B0E0BFF976E }, { double, double } { double 0xBC70F537ACDF0AD7, double 0x3FE7B5DF226AAFAF }, { double, double } { double 0x3C80D4EF0F1D915C, double 0x3FE72D0837EFFF96 }, { double, double } { double 0xBC8BDD3413B26456, double 0x3FE6A09E667F3BCD }, { double, double } { double 0xBC7251B352FF2A37, double 0x3FE610B7551D2CDF }, { double, double } { double 0xBC875720992BFBB2, double 0x3FE57D69348CECA0 }, { double, double } { double 0x3C63C293EDCEB327, double 0x3FE4E6CABBE3E5E9 }, { double, double } { double 0x3C68076A2CFDC6B3, double 0x3FE44CF325091DD6 }, { double, double } { double 0x3C7E3E25E3954964, double 0x3FE3AFFA292050B9 }, { double, double } { double 0xBC6EFCC626F74A6F, double 0x3FE30FF7FCE17035 }, { double, double } { double 0xBC85DA743EF3770C, double 0x3FE26D054CDD12DF }, { double, double } { double 0x3C8B25DD267F6600, double 0x3FE1C73B39AE68C8 }, { double, double } { double 0xBC8EF23B69ABE4F1, double 0x3FE11EB3541B4B23 }, { double, double } { double 0xBC8A5A014347406C, double 0x3FE073879922FFEE }, { double, double } { double 0xBC32EC1FC1B776B8, double 0x3FDF8BA4DBF89ABA }, { double, double } { double 0x3C5E0D891D3C6841, double 0x3FDE2B5D3806F63B }, { double, double } { double 0x3C56850E59C37F8F, double 0x3FDCC66E9931C45E }, { double, double } { double 0x3C65B362CB974183, double 0x3FDB5D1009E15CC0 }, { double, double } { double 0x3C66DA81290BDBAB, double 0x3FD9EF7943A8ED8A }, { double, double } { double 0xBC672CEDD3D5A610, double 0x3FD87DE2A6AEA963 }, { double, double } { double 0xBC744B19E0864C5D, double 0x3FD7088530FA459F }, { double, double } { double 0xBC1EFDC0D58CF620, double 0x3FD58F9A75AB1FDD }, { double, double } { double 0x3C70C97C4AFA2518, double 0x3FD4135C94176601 }, { double, double } { double 0xBC75D28DA2C4612D, double 0x3FD294062ED59F06 }, { double, double } { double 0x3C7824C20AB7AA9A, double 0x3FD111D262B1F677 }, { double, double } { double 0xBC642DEEF11DA2C4, double 0x3FCF19F97B215F1B }, { double, double } { double 0xBC1AF1439E521935, double 0x3FCC0B826A7E4F63 }, { double, double } { double 0xBC626D19B9FF8D82, double 0x3FC8F8B83C69A60B }, { double, double } { double 0x3C6531FF779DDAC6, double 0x3FC5E214448B3FC6 }, { double, double } { double 0x3C513000A89A11E0, double 0x3FC2C8106E8E613A }, { double, double } { double 0x3C4A2704729AE56D, double 0x3FBF564E56A9730E }, { double, double } { double 0xBC3E2718D26ED688, double 0x3FB917A6BC29B42C }, { double, double } { double 0xBC49A088A8BF6B2C, double 0x3FB2D52092CE19F6 }, { double, double } { double 0xBC2912BD0D569A90, double 0x3FA91F65F10DD814 }, { double, double } { double 0xBBFB1D63091A0130, double 0x3F992155F7A3667E }, { double, double } zeroinitializer, { double, double } { double 0x3BFB1D63091A0130, double 0xBF992155F7A3667E }, { double, double } { double 0x3C2912BD0D569A90, double 0xBFA91F65F10DD814 }, { double, double } { double 0x3C49A088A8BF6B2C, double 0xBFB2D52092CE19F6 }, { double, double } { double 0x3C3E2718D26ED688, double 0xBFB917A6BC29B42C }, { double, double } { double 0xBC4A2704729AE56D, double 0xBFBF564E56A9730E }, { double, double } { double 0xBC513000A89A11E0, double 0xBFC2C8106E8E613A }, { double, double } { double 0xBC6531FF779DDAC6, double 0xBFC5E214448B3FC6 }, { double, double } { double 0x3C626D19B9FF8D82, double 0xBFC8F8B83C69A60B }, { double, double } { double 0x3C1AF1439E521935, double 0xBFCC0B826A7E4F63 }, { double, double } { double 0x3C642DEEF11DA2C4, double 0xBFCF19F97B215F1B }, { double, double } { double 0xBC7824C20AB7AA9A, double 0xBFD111D262B1F677 }, { double, double } { double 0x3C75D28DA2C4612D, double 0xBFD294062ED59F06 }, { double, double } { double 0xBC70C97C4AFA2518, double 0xBFD4135C94176601 }, { double, double } { double 0x3C1EFDC0D58CF620, double 0xBFD58F9A75AB1FDD }, { double, double } { double 0x3C744B19E0864C5D, double 0xBFD7088530FA459F }, { double, double } { double 0x3C672CEDD3D5A610, double 0xBFD87DE2A6AEA963 }, { double, double } { double 0xBC66DA81290BDBAB, double 0xBFD9EF7943A8ED8A }, { double, double } { double 0xBC65B362CB974183, double 0xBFDB5D1009E15CC0 }, { double, double } { double 0xBC56850E59C37F8F, double 0xBFDCC66E9931C45E }, { double, double } { double 0xBC5E0D891D3C6841, double 0xBFDE2B5D3806F63B }, { double, double } { double 0x3C32EC1FC1B776B8, double 0xBFDF8BA4DBF89ABA }, { double, double } { double 0x3C8A5A014347406C, double 0xBFE073879922FFEE }, { double, double } { double 0x3C8EF23B69ABE4F1, double 0xBFE11EB3541B4B23 }, { double, double } { double 0xBC8B25DD267F6600, double 0xBFE1C73B39AE68C8 }, { double, double } { double 0x3C85DA743EF3770C, double 0xBFE26D054CDD12DF }, { double, double } { double 0x3C6EFCC626F74A6F, double 0xBFE30FF7FCE17035 }, { double, double } { double 0xBC7E3E25E3954964, double 0xBFE3AFFA292050B9 }, { double, double } { double 0xBC68076A2CFDC6B3, double 0xBFE44CF325091DD6 }, { double, double } { double 0xBC63C293EDCEB327, double 0xBFE4E6CABBE3E5E9 }, { double, double } { double 0x3C875720992BFBB2, double 0xBFE57D69348CECA0 }, { double, double } { double 0x3C7251B352FF2A37, double 0xBFE610B7551D2CDF }, { double, double } { double 0x3C8BDD3413B26456, double 0xBFE6A09E667F3BCD }, { double, double } { double 0xBC80D4EF0F1D915C, double 0xBFE72D0837EFFF96 }, { double, double } { double 0x3C70F537ACDF0AD7, double 0xBFE7B5DF226AAFAF }, { double, double } { double 0x3C76F420F8EA3475, double 0xBFE83B0E0BFF976E }, { double, double } { double 0x3C82C5E12ED1336D, double 0xBFE8BC806B151741 }, { double, double } { double 0xBC83D419A920DF0B, double 0xBFE93A22499263FB }, { double, double } { double 0x3C830EE286712474, double 0xBFE9B3E047F38741 }, { double, double } { double 0x3C7128BB015DF175, double 0xBFEA29A7A0462782 }, { double, double } { double 0xBC39F630E8B6DAC8, double 0xBFEA9B66290EA1A3 }, { double, double } { double 0x3C8926DA300FFCCE, double 0xBFEB090A58150200 }, { double, double } { double 0x3C8BC69F324E6D61, double 0xBFEB728345196E3E }, { double, double } { double 0x3C8825A732AC700A, double 0xBFEBD7C0AC6F952A }, { double, double } { double 0x3C76E0B1757C8D07, double 0xBFEC38B2F180BDB1 }, { double, double } { double 0x3C52FB761E946603, double 0xBFEC954B213411F5 }, { double, double } { double 0x3C5E7B6BB5AB58AE, double 0xBFECED7AF43CC773 }, { double, double } { double 0x3C84EF5295D25AF2, double 0xBFED4134D14DC93A }, { double, double } { double 0xBC7457E610231AC2, double 0xBFED906BCF328D46 }, { double, double } { double 0xBC883C37C6107DB3, double 0xBFEDDB13B6CCC23C }, { double, double } { double 0x3C8014C76C126527, double 0xBFEE212104F686E5 }, { double, double } { double 0x3C616B56F2847754, double 0xBFEE6288EC48E112 }, { double, double } { double 0xBC8760B1E2E3F81E, double 0xBFEE9F4156C62DDA }, { double, double } { double 0xBC7E82C791F59CC2, double 0xBFEED740E7684963 }, { double, double } { double 0xBC752C7ADC6B4989, double 0xBFEF0A7EFB9230D7 }, { double, double } { double 0x3C7D7BAFB51F72E6, double 0xBFEF38F3AC64E589 }, { double, double } { double 0xBC7562172A361FD3, double 0xBFEF6297CFF75CB0 }, { double, double } { double 0xBC7AB256778FFCB6, double 0xBFEF8764FA714BA9 }, { double, double } { double 0x3C87A0A8CA13571F, double 0xBFEFA7557F08A517 }, { double, double } { double 0xBC81EC8668ECACEE, double 0xBFEFC26470E19FD3 }, { double, double } { double 0x3C887DF6378811C7, double 0xBFEFD88DA3D12526 }, { double, double } { double 0xBC6521ECD0C67E35, double 0xBFEFE9CDAD01883A }, { double, double } { double 0x3C6C57BC2E24AA15, double 0xBFEFF621E3796D7E }, { double, double } { double 0x3C81354D4556E4CB, double 0xBFEFFD886084CD0D }, { double, double } { double 0.000000e+00, double -1.000000e+00 }, { double, double } { double 0x3C81354D4556E4CB, double 0xBFEFFD886084CD0D }, { double, double } { double 0x3C6C57BC2E24AA15, double 0xBFEFF621E3796D7E }, { double, double } { double 0xBC6521ECD0C67E35, double 0xBFEFE9CDAD01883A }, { double, double } { double 0x3C887DF6378811C7, double 0xBFEFD88DA3D12526 }, { double, double } { double 0xBC81EC8668ECACEE, double 0xBFEFC26470E19FD3 }, { double, double } { double 0x3C87A0A8CA13571F, double 0xBFEFA7557F08A517 }, { double, double } { double 0xBC7AB256778FFCB6, double 0xBFEF8764FA714BA9 }, { double, double } { double 0xBC7562172A361FD3, double 0xBFEF6297CFF75CB0 }, { double, double } { double 0x3C7D7BAFB51F72E6, double 0xBFEF38F3AC64E589 }, { double, double } { double 0xBC752C7ADC6B4989, double 0xBFEF0A7EFB9230D7 }, { double, double } { double 0xBC7E82C791F59CC2, double 0xBFEED740E7684963 }, { double, double } { double 0xBC8760B1E2E3F81E, double 0xBFEE9F4156C62DDA }, { double, double } { double 0x3C616B56F2847754, double 0xBFEE6288EC48E112 }, { double, double } { double 0x3C8014C76C126527, double 0xBFEE212104F686E5 }, { double, double } { double 0xBC883C37C6107DB3, double 0xBFEDDB13B6CCC23C }, { double, double } { double 0xBC7457E610231AC2, double 0xBFED906BCF328D46 }, { double, double } { double 0x3C84EF5295D25AF2, double 0xBFED4134D14DC93A }, { double, double } { double 0x3C5E7B6BB5AB58AE, double 0xBFECED7AF43CC773 }, { double, double } { double 0x3C52FB761E946603, double 0xBFEC954B213411F5 }, { double, double } { double 0x3C76E0B1757C8D07, double 0xBFEC38B2F180BDB1 }, { double, double } { double 0x3C8825A732AC700A, double 0xBFEBD7C0AC6F952A }, { double, double } { double 0x3C8BC69F324E6D61, double 0xBFEB728345196E3E }, { double, double } { double 0x3C8926DA300FFCCE, double 0xBFEB090A58150200 }, { double, double } { double 0xBC39F630E8B6DAC8, double 0xBFEA9B66290EA1A3 }, { double, double } { double 0x3C7128BB015DF175, double 0xBFEA29A7A0462782 }, { double, double } { double 0x3C830EE286712474, double 0xBFE9B3E047F38741 }, { double, double } { double 0xBC83D419A920DF0B, double 0xBFE93A22499263FB }, { double, double } { double 0x3C82C5E12ED1336D, double 0xBFE8BC806B151741 }, { double, double } { double 0x3C76F420F8EA3475, double 0xBFE83B0E0BFF976E }, { double, double } { double 0x3C70F537ACDF0AD7, double 0xBFE7B5DF226AAFAF }, { double, double } { double 0xBC80D4EF0F1D915C, double 0xBFE72D0837EFFF96 }, { double, double } { double 0x3C8BDD3413B26456, double 0xBFE6A09E667F3BCD }, { double, double } { double 0x3C7251B352FF2A37, double 0xBFE610B7551D2CDF }, { double, double } { double 0x3C875720992BFBB2, double 0xBFE57D69348CECA0 }, { double, double } { double 0xBC63C293EDCEB327, double 0xBFE4E6CABBE3E5E9 }, { double, double } { double 0xBC68076A2CFDC6B3, double 0xBFE44CF325091DD6 }, { double, double } { double 0xBC7E3E25E3954964, double 0xBFE3AFFA292050B9 }, { double, double } { double 0x3C6EFCC626F74A6F, double 0xBFE30FF7FCE17035 }, { double, double } { double 0x3C85DA743EF3770C, double 0xBFE26D054CDD12DF }, { double, double } { double 0xBC8B25DD267F6600, double 0xBFE1C73B39AE68C8 }, { double, double } { double 0x3C8EF23B69ABE4F1, double 0xBFE11EB3541B4B23 }, { double, double } { double 0x3C8A5A014347406C, double 0xBFE073879922FFEE }, { double, double } { double 0x3C32EC1FC1B776B8, double 0xBFDF8BA4DBF89ABA }, { double, double } { double 0xBC5E0D891D3C6841, double 0xBFDE2B5D3806F63B }, { double, double } { double 0xBC56850E59C37F8F, double 0xBFDCC66E9931C45E }, { double, double } { double 0xBC65B362CB974183, double 0xBFDB5D1009E15CC0 }, { double, double } { double 0xBC66DA81290BDBAB, double 0xBFD9EF7943A8ED8A }, { double, double } { double 0x3C672CEDD3D5A610, double 0xBFD87DE2A6AEA963 }, { double, double } { double 0x3C744B19E0864C5D, double 0xBFD7088530FA459F }, { double, double } { double 0x3C1EFDC0D58CF620, double 0xBFD58F9A75AB1FDD }, { double, double } { double 0xBC70C97C4AFA2518, double 0xBFD4135C94176601 }, { double, double } { double 0x3C75D28DA2C4612D, double 0xBFD294062ED59F06 }, { double, double } { double 0xBC7824C20AB7AA9A, double 0xBFD111D262B1F677 }, { double, double } { double 0x3C642DEEF11DA2C4, double 0xBFCF19F97B215F1B }, { double, double } { double 0x3C1AF1439E521935, double 0xBFCC0B826A7E4F63 }, { double, double } { double 0x3C626D19B9FF8D82, double 0xBFC8F8B83C69A60B }, { double, double } { double 0xBC6531FF779DDAC6, double 0xBFC5E214448B3FC6 }, { double, double } { double 0xBC513000A89A11E0, double 0xBFC2C8106E8E613A }, { double, double } { double 0xBC4A2704729AE56D, double 0xBFBF564E56A9730E }, { double, double } { double 0x3C3E2718D26ED688, double 0xBFB917A6BC29B42C }, { double, double } { double 0x3C49A088A8BF6B2C, double 0xBFB2D52092CE19F6 }, { double, double } { double 0x3C2912BD0D569A90, double 0xBFA91F65F10DD814 }, { double, double } { double 0x3BFB1D63091A0130, double 0xBF992155F7A3667E }], align 16
@_ZN17bucle_libm_rt_tan4math31range_reduction_double_internalL24ONE_TWENTY_EIGHT_OVER_PIE = internal unnamed_addr constant [64 x [4 x double]] [[4 x double] [double 0x4040000000000014, double 0x3CE7CC1B727220A8, double 0x39A4FE13ABE8FA9C, double 0xB66911F924EB5336], [4 x double] [double 0x4040000000145F30, double 0x3CEB727220A94FE0, double 0x39A3ABE8FA9A6EE0, double 0x364B6C52B3278872], [4 x double] [double 0x404000145F306DC8, double 0x3D0C882A53F84EB0, double 0xB9A70565911F9250, double 0x3664ACC9E21C8210], [4 x double] [double 0x40445F306DC9C884, double 0xBD05AC07B1505C14, double 0xB9C96447E493AD4C, double 0xB67B0EF1BEF806BA], [4 x double] [double 0xC03F246C6EFAB580, double 0xBCEEC54170565910, double 0xB9AF924EB53361E0, double 0x366C820FF28B1D5F], [4 x double] [double 0x403391054A7F09D4, double 0x3CFF47D4D377036C, double 0x39B8A5664F10E410, double 0x365FE5163ABDEBBC], [4 x double] [double 0x401529FC2757D1F4, double 0x3CD34DDC0DB62958, double 0x39993C439041FE50, double 0x36563ABDEBBC561B], [4 x double] [double 0xBFEEC54170565910, double 0xBCAF924EB53361E0, double 0x396C820FF28B1D60, double 0xB620A21D4F246DC9], [4 x double] [double 0xC04505C1596447E4, double 0xBCF275A99B0EF1C0, double 0x39B07F9458EAF7B0, double 0xB670EA79236E4717], [4 x double] [double 0xC00596447E493AD4, double 0xBCB9B0EF1BEF806C, double 0x39563ABDEBBC561C, double 0xB601B7238B7B645A], [4 x double] [double 0x404BB81B6C52B328, double 0xBCEDE37DF00D74E4, double 0x39A5EF5DE2B0DB94, double 0xB66C8E2DED916900], [4 x double] [double 0x404B6C52B3278874, double 0xBD0F7C035D38A844, double 0x39C778AC36E48DC8, double 0xB676F6C8B47FE6DB], [4 x double] [double 0x4042B32788720840, double 0xBCDAE9C5421443A8, double 0xB99E48DB91C5BDB4, double 0x365D2E006492EEA1], [4 x double] [double 0xC048778DF7C035D4, double 0x3CED5EF5DE2B0DB8, double 0x39A2371D2126E970, double 0x35F924BBA8274648], [4 x double] [double 0xC03BEF806BA71508, double 0xBCD443A9E48DB91C, double 0xB976F6C8B47FE6DC, double 0x36277504E8C90E7F], [4 x double] [double 0xBFDAE9C5421443A8, double 0xBC9E48DB91C5BDB4, double 0x395D2E006492EEA0, double 0x3603A32439FC3BD6], [4 x double] [double 0xC0438A84288753C8, double 0xBD01B7238B7B645C, double 0x39CC00C925DD413C, double 0xB68CDBC603C429C7], [4 x double] [double 0xC020A21D4F246DC8, double 0xBCDC5BDB22D1FF9C, double 0x39825DD413A32438, double 0x364FC3BD63962535], [4 x double] [double 0xC02D4F246DC8E2E0, double 0x3CE26E9700324978, double 0xB995F62E6DE301E4, double 0x365EB1CB129A73EF], [4 x double] [double 0xC03236E4716F6C8C, double 0x3CE7003249775050, double 0xB9A736F180F10A70, double 0xB66A76B2C608BBEE], [4 x double] [double 0x403B8E909374B800, double 0x3CF924BBA8274648, double 0x399CFE1DEB1CB128, double 0x365A73EE88235F53], [4 x double] [double 0x40309374B801924C, double 0xBCD15F62E6DE3020, double 0x399DEB1CB129A740, double 0xB65177DCA0AD144C], [4 x double] [double 0xC0268FFCDB688AFC, double 0x3CDD1921CFE1DEB0, double 0x399CB129A73EE884, double 0xB65CA0AD144BB7B1], [4 x double] [double 0x3FF924BBA8274648, double 0x3C9CFE1DEB1CB128, double 0x395A73EE88235F54, double 0xB61144BB7B166390], [4 x double] [double 0xC04A22BEC5CDBC60, double 0xBCDE214E34ED658C, double 0xB95177DCA0AD144C, double 0x35F213A671C09AD1], [4 x double] [double 0x4003A32439FC3BD8, double 0xBCCC69DACB1822F0, double 0x3961AFA975DA2428, double 0xB616638FD94BA082], [4 x double] [double 0xC03B78C0788538D4, double 0x3CD29A73EE882360, double 0xB985A28976F62CC8, double 0x363C09AD17DF904E], [4 x double] [double 0x404FC3BD63962534, double 0x3CFCFBA208D7D4BC, double 0xB9B12EDEC598E3F8, double 0x367AD17DF904E647], [4 x double] [double 0xC014E34ED658C118, double 0x3CC046BEA5D76890, double 0x3973A671C09AD17C, double 0x363F904E64758E61], [4 x double] [double 0x40462534E7DD1048, double 0xBD0415A28976F62C, double 0xB9B8E3F652E82070, double 0x3653991D63983534], [4 x double] [double 0xC0363045DF7282B4, double 0xBCD44BB7B16638FC, double 0xB9994BA081BEC670, double 0x365D639835339F4A], [4 x double] [double 0x404D1046BEA5D768, double 0x3CF213A671C09AD0, double 0x39B7DF904E647590, double 0xB679F2B3182D8DEF], [4 x double] [double 0x402AFA975DA24274, double 0x3CD9C7026B45F7E4, double 0x3953991D63983534, double 0xB5F82D8DEE81D108], [4 x double] [double 0xC04A28976F62CC70, double 0xBD0FB29741037D8C, double 0xB9BB8A719F2B3184, double 0x367272117E2EF7E5], [4 x double] [double 0xC0476F62CC71FB28, double 0xBD0741037D8CDC54, double 0x39ACC1A99CFA4E44, double 0xB66D03A21036BE27], [4 x double] [double 0x404D338E04D68BF0, double 0xBCDBEC66E29C67CC, double 0x399339F49C845F8C, double 0xB63081B5F13801DA], [4 x double] [double 0x403C09AD17DF9050, double 0xBCF9B8A719F2B318, double 0xB986C6F740E8840C, double 0xB64AF89C00ED0004], [4 x double] [double 0x40468BEFC827323C, double 0xBD038CF9598C16C8, double 0x39C08BF177BF2508, double 0xB673801DA00087EA], [4 x double] [double 0xC04037D8CDC538D0, double 0x3CEA99CFA4E422FC, double 0x39877BF250763FF0, double 0x3642FFFBC0B301FE], [4 x double] [double 0xC048CDC538CF9598, double 0xBCF82D8DEE81D108, double 0xB97B5F13801DA000, double 0xB620FD33F8086877], [4 x double] [double 0xC024E33E566305B0, double 0xBCEBDD03A21036C0, double 0x39AD8FFC4BFFEF04, double 0xB6633F80868773A5], [4 x double] [double 0xC03F2B3182D8DEE8, double 0xBCBD1081B5F13800, double 0xB97DA00087E99FC0, double 0xB610D0EE74A5F593], [4 x double] [double 0xC048C16C6F740E88, double 0xBCE036BE27003B40, double 0xB920FD33F8086878, double 0x35D8B5A0A6D1F6D3], [4 x double] [double 0x4043908BF177BF24, double 0x3D00763FF12FFFBC, double 0x3976603FBCBC462C, double 0x3636829B47DB4DA0], [4 x double] [double 0x4037E2EF7E4A0EC8, double 0xBC7DA00087E99FC0, double 0xB910D0EE74A5F594, double 0x35D1F6D367ECF27D], [4 x double] [double 0xC03081B5F13801DC, double 0x3CFFFF7816603FBC, double 0x39A788C5AD053690, double 0xB6425930261B069F], [4 x double] [double 0xC04AF89C00ED0004, double 0xBCDFA67F010D0EE8, double 0x3986B414DA3EDA6C, double 0x363FB3C9F2C26DD4], [4 x double] [double 0xC04C00ED00043F4C, double 0xBCFFC04343B9D298, double 0x3984DA3EDA6CFDA0, double 0xB64B069EC9161738], [4 x double] [double 0x4042FFFBC0B301FC, double 0x3D0E5E2316B414DC, double 0xB9CC125930261B08, double 0x3686136E9E8C7ECD], [4 x double] [double 0xC020FD33F8086878, double 0x3CD8B5A0A6D1F6D4, double 0xB9830261B069EC90, double 0xB6461738132C3403], [4 x double] [double 0xC039FC04343B9D28, double 0xBCF7D64B824B2604, double 0xB9A86C1A7B24585C, double 0xB65C09961A015D29], [4 x double] [double 0xC010D0EE74A5F594, double 0x3CD1F6D367ECF27C, double 0x3986136E9E8C7ECC, double 0x3643CBFD45AEA4F7], [4 x double] [double 0xC04DCE94BEB25C14, double 0x3D0A6CFD9E4F9614, double 0xB9B22C2E70265868, double 0xB615D28AD8453814], [4 x double] [double 0xC044BEB25C125930, double 0xBCD30D834F648B0C, double 0x3978FD9A797FA8B4, double 0x363D49EEB1FAF97C], [4 x double] [double 0x403B47DB4D9FB3C8, double 0x3CFF2C26DD3D18FC, double 0x39B9A797FA8B5D48, double 0x367EEB1FAF97C5ED], [4 x double] [double 0xC0425930261B06A0, double 0x3D036E9E8C7ECD3C, double 0x39B7FA8B5D49EEB0, double 0x367FAF97C5ECF41D], [4 x double] [double 0x403FB3C9F2C26DD4, double 0xBCC738132C3402BC, double 0x398AEA4F758FD7CC, double 0xB60D0985F18C10EB], [4 x double] [double 0xC04B069EC9161738, double 0xBCC32C3402BA515C, double 0x397EEB1FAF97C5EC, double 0x362E839CFBC52949], [4 x double] [double 0xC04EC9161738132C, double 0xBCDA015D28AD8454, double 0x397FAF97C5ECF41C, double 0x362CFBC529497536], [4 x double] [double 0xC0461738132C3404, double 0x3D045AEA4F758FD8, double 0xB99A0E84C2F8C608, double 0xB63D6B5B45650128], [4 x double] [double 0x402FB34F2FF516BC, double 0xBCE6C229C0A0D074, double 0xB9730BE31821D6B4, double 0xB63B4565012813B8], [4 x double] [double 0x4043CBFD45AEA4F8, double 0xBCF4E050683A130C, double 0x397CE7DE294A4BA8, double 0x363AFED7EC47E357], [4 x double] [double 0xC015D28AD8453814, double 0xBC9A0E84C2F8C608, double 0xB93D6B5B45650128, double 0xB5B3B81CA8BDEA7F], [4 x double] [double 0xC0415B08A7028340, double 0xBD0D0985F18C10EC, double 0x39B4A4BA9AFED7EC, double 0x3651F8D5D0856033]], align 16
@__const._ZNK17bucle_libm_rt_tan4math31range_reduction_double_internal19LargeRangeReduction8accurateEv.PI_OVER_128_F128 = private unnamed_addr constant %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -133, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -4267615245585081135, i64 -3958705157555305932] } } }, align 8
@__const._ZN17bucle_libm_rt_tan12_GLOBAL__N_18tan_evalERKNS_6fputil11DyadicFloatILy128EEE.TAN_COEFFS = private unnamed_addr constant [9 x %"struct.bucle_libm_rt::fputil::DyadicFloat"] [%"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -127, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 0, i64 -9223372036854775808] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -129, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6148914691236517205, i64 -6148914691236517206] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -130, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -8608480567731124087, i64 -8608480567731124088] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -132, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -3396543353254457123, i64 -2518126968792097523] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -133, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 7736570971301819002, i64 -5537276616129392743] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -134, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -2698187539452260662, i64 -7982882474662173574] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -136, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -1871576714909950020, i64 -1483399031623320145] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -137, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 1065575500461742449, i64 -4696777045669112395] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -138, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 1957596769649065226, i64 -7301440829330414959] } } }], align 16
@_ZN17bucle_libm_rt_tan4math31range_reduction_double_internalL22SIN_K_PI_OVER_128_F128E = internal unnamed_addr constant [65 x %"struct.bucle_libm_rt::fputil::DyadicFloat"] [%"struct.bucle_libm_rt::fputil::DyadicFloat" zeroinitializer, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -133, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -4235092514175922388, i64 -3960159695578861623] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -132, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 7644743042569359729, i64 -3964522783949414601] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -131, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -615458190766885436, i64 -7590530652771996059] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -131, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -4091119449552227447, i64 -3981967253739315442] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -131, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 8090481084352399927, i64 -382116895390142046] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -130, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 2966074853671422, i64 -7619946033341411053] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -130, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 4606887454819086605, i64 -5831983240432438618] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -130, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6685804814532401232, i64 -4051619107753142862] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -130, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 1061831011681862605, i64 -2279926060084946971] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -130, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 4765332098224642445, i64 -517971299071896198] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -129, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -7475598294795402490, i64 -8606780117043922172] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -129, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -5887427971829205164, i64 -7737129774044664507] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -129, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 3425373739989322763, i64 -6873930502241252839] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -129, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -9142424644262823874, i64 -6017702260597921808] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -129, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -7150608766173584456, i64 -5168960808991001226] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -129, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 3540606273659460663, i64 -4328217397534452083] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -129, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6335842581201722652, i64 -3495978458621914771] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -129, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 3903698885296402480, i64 -2672745301870771877] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -129, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 2914618528457478605, i64 -1859013812151979852] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -129, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 7802743516694253342, i64 -1055274150887565072] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -129, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 2864426325531211985, i64 -262010460795711526] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -4623060363363480897, i64 -8963222323985421132] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -5146828758499932084, i64 -8577779899608525791] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -4925583476696725401, i64 -8198282170225769628] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -5658736024626282130, i64 -7824957731078998716] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 1859643897723463110, i64 -7458031458850855160] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -2135206137866703256, i64 -7097724376207472157] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 4274311794150482766, i64 -6744253518662684480] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 1486027853416130723, i64 -6397831803843950434] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 2012223379129608524, i64 -6058667903238734571] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -1960525931960025902, i64 -5726966116498606374] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6448461645324402335, i64 -5402926248376769404] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -7070119585620691749, i64 -5086743488373149158] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6015346685892530851, i64 -4778608293159536912] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -4760180163081008169, i64 -4478706271855612272] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 4889261961858462315, i64 -4187218074224949849] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -8992241378810842587, i64 -3904319281858356614] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 2571328730823238826, i64 -3630180302410087010] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 8381174858623217554, i64 -3364966266950643987] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -706809269444919703, i64 -3108836930497996775] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 2646425533725111460, i64 -2861946575787131685] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 3177771339358028796, i64 -2624443920335901561] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 5411543833844625005, i64 -2396472026863153925] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -799203978883868656, i64 -2178168217113098607] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 1308161200889352541, i64 -1969663989137823820] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 1319881600599107887, i64 -1771084938087786618] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 1561981287876913187, i64 -1582550680557990558] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 9106562333884113281, i64 -1404174782535421627] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -8721007305662615525, i64 -1236064690991144185] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 7427136944769364758, i64 -1078321669158263299] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -6536856265327552862, i64 -931040735534739596] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 1602257268029987013, i64 -794310606647799060] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 3204627080388017187, i64 -668213643614414360] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -4058369210235448901, i64 -552825802530047662] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 4973291241423448448, i64 -448216588715538904] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 2410168391851209263, i64 -354449014849699498] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 2695255942028334953, i64 -271579563012830805] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -1520319376071480386, i64 -199658150664030965] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 -8012715633588931345, i64 -138728100572784067] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 4699804169268554223, i64 -88826114722943760] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 1109721915849409930, i64 -49982252204830551] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 4764402525700441406, i64 -22219911108759779] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -128, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 6221535020768958258, i64 -5555814430906919] } } }, %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -127, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 0, i64 -9223372036854775808] } } }], align 16
@__const._ZN17bucle_libm_rt_tan12_GLOBAL__N_118newton_raphson_divERKNS_6fputil11DyadicFloatILy128EEES3_d.TWO = private unnamed_addr constant %"struct.bucle_libm_rt::fputil::DyadicFloat" { %"struct.bucle_libm_rt::Sign" zeroinitializer, i32 -126, %"struct.bucle_libm_rt::BigInt" { %"struct.bucle_libm_rt::cpp::array" { [2 x i64] [i64 0, i64 -9223372036854775808] } } }, align 8
@.str.6.157 = private unnamed_addr constant [13 x i8] c"array index \00", align 1
@.str.7.158 = private unnamed_addr constant [16 x i8] c" out of range [\00", align 1
@.str.8.159 = private unnamed_addr constant [3 x i8] c", \00", align 1
@.str.166 = private unnamed_addr constant [34 x i8] c"runtime error: out of memory in '\00", align 1
@.str.3.169 = private unnamed_addr constant [15 x i8] c"' cannot hold \00", align 1
@.str.6.172 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@bucle_arc_registry = linkonce_odr local_unnamed_addr global [64 x ptr] zeroinitializer, comdat
@bucle_arc_count = linkonce_odr local_unnamed_addr global i32 1, comdat
@.bucle_arc_site = private unnamed_addr constant [18 x i8] c"ARC type registry\00", align 1
@pool_current_page = internal unnamed_addr global [17 x ptr] zeroinitializer, align 16
@.str.177 = private unnamed_addr constant [5 x i8] c"free\00", align 1
@pool_empty_count = internal unnamed_addr global i32 0, align 4
@pool_empty_pages = internal unnamed_addr global ptr null, align 8
@.str.1.178 = private unnamed_addr constant [8 x i8] c"realloc\00", align 1
@pool_partial_pages = internal unnamed_addr global [17 x ptr] zeroinitializer, align 16
@.str.2.179 = private unnamed_addr constant [17 x i8] c"runtime error: '\00", align 1
@.str.4.181 = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@str.191 = private unnamed_addr constant [2 x i8] c")\00", align 1
@str.192 = private unnamed_addr constant [2 x i8] c"'\00", align 1
@str.193 = private unnamed_addr constant [10 x i8] c" elements\00", align 1
@str.194 = private unnamed_addr constant [52 x i8] c"' of a block the program allocator did not allocate\00", align 1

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
  %6 = tail call noundef nonnull ptr @buchar_string_from_literal(ptr noundef nonnull @.str.3.74, i64 noundef 3) #46
  %7 = load i64, ptr @__bucle.src.13.default_value, align 16
  %8 = icmp eq i64 %7, 0
  tail call void @buchar_variant_print_noeol(ptr nonnull @__bucle.src.13.default_value)
  %putchar.i = tail call i32 @putchar(i32 32)
  %9 = getelementptr inbounds nuw i8, ptr %6, i64 16
  %10 = load ptr, ptr %9, align 8, !tbaa !44
  %11 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.181, ptr noundef %10) #46
  %putchar.i68 = tail call i32 @putchar(i32 32)
  %12 = select i1 %8, ptr @.str.3, ptr @.str.4
  %13 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.181, ptr noundef nonnull %12) #46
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
  %19 = tail call noundef nonnull ptr @buchar_string_from_literal(ptr noundef nonnull @.str.3.74, i64 noundef 3) #46
  %20 = load i64, ptr @__bucle.src.5.value, align 16
  %21 = icmp eq i64 %20, 0
  %22 = icmp eq i64 %20, 1
  tail call void @buchar_variant_print_noeol(ptr nonnull @__bucle.src.5.value)
  %putchar.i71 = tail call i32 @putchar(i32 32)
  %23 = getelementptr inbounds nuw i8, ptr %19, i64 16
  %24 = load ptr, ptr %23, align 8, !tbaa !44
  %25 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.181, ptr noundef %24) #46
  %putchar.i72 = tail call i32 @putchar(i32 32)
  %26 = select i1 %21, ptr @.str.3, ptr @.str.4
  %27 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.181, ptr noundef nonnull %26) #46
  %putchar.i73 = tail call i32 @putchar(i32 32)
  %28 = select i1 %22, ptr @.str.3, ptr @.str.4
  %29 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.181, ptr noundef nonnull %28) #46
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
  tail call void %dtor.i.i.i(ptr nonnull %49) #46
  br label %skip_dtor.i.i.i

skip_dtor.i.i.i:                                  ; preds = %call_dtor.i.i.i, %read_dtor.i.i.i, %lookup_desc.i.i.i, %do_free.i.i.i
  tail call void @bucle_pool_free(ptr %hdr.i.i4.i)
  br label %buchar_variant_typename.exit92

buchar_variant_typename.exit92:                   ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit, %47, %do_release.i.i.i, %skip_dtor.i.i.i
  store i64 0, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.5.value, i64 16), align 16
  store i64 1, ptr @__bucle.src.5.value, align 16
  store double 2.500000e+00, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.5.value, i64 8), align 8
  %56 = tail call noundef nonnull ptr @buchar_string_from_literal(ptr noundef nonnull @.str.4.75, i64 noundef 5) #46
  %57 = load i64, ptr @__bucle.src.5.value, align 16
  %58 = icmp eq i64 %57, 1
  br i1 %58, label %variant_as_ok_13, label %variant_as_fail_14

variant_as_ok_11:                                 ; preds = %bucle_arc_release.exit90
  %59 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.5.value, i64 8), align 8
  %60 = add i64 %59, 1
  %61 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.172, i64 noundef %60) #46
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
  %65 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.181, ptr noundef %64) #46
  %putchar.i95 = tail call i32 @putchar(i32 32)
  %66 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %62) #46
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
  tail call void %dtor.i.i.i127(ptr nonnull %76) #46
  br label %skip_dtor.i.i.i120

skip_dtor.i.i.i120:                               ; preds = %call_dtor.i.i.i128, %read_dtor.i.i.i125, %lookup_desc.i.i.i121, %do_free.i.i.i117
  tail call void @bucle_pool_free(ptr %hdr.i.i4.i114)
  br label %buchar_variant_typename.exit130

buchar_variant_typename.exit130:                  ; preds = %bucle_arc_release.exit112, %74, %do_release.i.i.i113, %skip_dtor.i.i.i120
  store i64 2, ptr @__bucle.src.5.value, align 16
  store <2 x double> <double 3.000000e+00, double -4.000000e+00>, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.5.value, i64 8), align 8
  %83 = tail call noundef nonnull ptr @buchar_string_from_literal(ptr noundef nonnull @.str.5.76, i64 noundef 7) #46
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
  %88 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.181, ptr noundef %87) #46
  %putchar.i132 = tail call i32 @putchar(i32 32)
  %89 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.unpack) #46
  %90 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.unpack61) #46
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
  tail call void %dtor.i.i.i165(ptr nonnull %101) #46
  br label %skip_dtor.i.i.i158

skip_dtor.i.i.i158:                               ; preds = %call_dtor.i.i.i166, %read_dtor.i.i.i163, %lookup_desc.i.i.i159, %do_free.i.i.i155
  tail call void @bucle_pool_free(ptr %hdr.i.i4.i152)
  br label %buchar_variant_typename.exit168

buchar_variant_typename.exit168:                  ; preds = %bucle_arc_release.exit150, %99, %do_release.i.i.i151, %skip_dtor.i.i.i158
  store i64 0, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.5.value, i64 16), align 16
  store i64 3, ptr @__bucle.src.5.value, align 16
  store ptr %96, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.5.value, i64 8), align 8
  %108 = tail call noundef nonnull ptr @buchar_string_from_literal(ptr noundef nonnull @.str.6.77, i64 noundef 6) #46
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
  %116 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.181, ptr noundef %115) #46
  %putchar.i172 = tail call i32 @putchar(i32 32)
  %117 = getelementptr inbounds nuw i8, ptr %111, i64 16
  %118 = load ptr, ptr %117, align 8, !tbaa !44
  %119 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.181, ptr noundef %118) #46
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
  %133 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.4.copy, i64 8), align 8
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
  br i1 %139, label %140, label %buchar_variant_eq.exit218.thread

140:                                              ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit210
  switch i64 %137, label %buchar_variant_eq.exit.thread [
    i64 0, label %buchar_variant_eq.exit.thread.thread1035
    i64 1, label %buchar_variant_eq.exit.thread.thread1038
    i64 2, label %149
    i64 3, label %158
  ]

buchar_variant_eq.exit.thread.thread1035:         ; preds = %140
  %141 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.4.copy, i64 8), align 8, !tbaa !51
  %142 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.5.value, i64 8), align 8, !tbaa !51
  %143 = icmp eq i64 %141, %142
  %144 = icmp ne i64 %141, %142
  %cond.fr10231045 = freeze i1 %143
  br i1 %cond.fr10231045, label %229, label %buchar_variant_eq.exit218.thread

buchar_variant_eq.exit.thread.thread1038:         ; preds = %140
  %145 = load double, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.4.copy, i64 8), align 8
  %146 = load double, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.5.value, i64 8), align 8
  %147 = fcmp oeq double %145, %146
  %148 = fcmp une double %145, %146
  %cond.fr10251047 = freeze i1 %147
  br i1 %cond.fr10251047, label %229, label %buchar_variant_eq.exit218.thread

149:                                              ; preds = %140
  %150 = load double, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.4.copy, i64 8), align 8
  %151 = load double, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.5.value, i64 8), align 8
  %152 = fcmp oeq double %150, %151
  br i1 %152, label %153, label %buchar_variant_eq.exit218.thread

153:                                              ; preds = %149
  %154 = load double, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.4.copy, i64 16), align 16
  %155 = load double, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.5.value, i64 16), align 16
  %156 = fcmp oeq double %154, %155
  %157 = freeze i1 %156
  br label %buchar_variant_eq.exit.thread.thread

158:                                              ; preds = %140
  %159 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.4.copy, i64 8), align 8
  %160 = inttoptr i64 %159 to ptr
  %161 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.5.value, i64 8), align 8
  %162 = inttoptr i64 %161 to ptr
  %163 = load i64, ptr %160, align 8, !tbaa !52
  %164 = load i64, ptr %162, align 8, !tbaa !52
  %165 = icmp eq i64 %163, %164
  br i1 %165, label %166, label %buchar_variant_eq.exit218.thread

166:                                              ; preds = %158
  %167 = getelementptr inbounds nuw i8, ptr %160, i64 16
  %168 = load ptr, ptr %167, align 8, !tbaa !44
  %169 = getelementptr inbounds nuw i8, ptr %162, i64 16
  %170 = load ptr, ptr %169, align 8, !tbaa !44
  br label %171

171:                                              ; preds = %176, %166
  %172 = phi i64 [ 0, %166 ], [ %173, %176 ]
  %173 = add i64 %172, 8
  %.not.not.i.not.not.not.i.not.not.not.not = icmp sgt i64 %173, %163
  br i1 %.not.not.i.not.not.not.i.not.not.not.not, label %174, label %176

174:                                              ; preds = %171
  %175 = icmp slt i64 %172, %163
  br i1 %175, label %.preheader.i.i, label %buchar_variant_eq.exit.thread

176:                                              ; preds = %171
  %177 = getelementptr inbounds i8, ptr %168, i64 %172
  %178 = load i64, ptr %177, align 1
  %179 = getelementptr inbounds i8, ptr %170, i64 %172
  %180 = load i64, ptr %179, align 1
  %181 = icmp eq i64 %178, %180
  br i1 %181, label %171, label %buchar_variant_eq.exit.thread, !llvm.loop !53

.preheader.i.i:                                   ; preds = %174, %.preheader.i.i
  %182 = phi i64 [ %188, %.preheader.i.i ], [ %172, %174 ]
  %183 = getelementptr inbounds i8, ptr %168, i64 %182
  %184 = load i8, ptr %183, align 1, !tbaa !58
  %185 = getelementptr inbounds i8, ptr %170, i64 %182
  %186 = load i8, ptr %185, align 1, !tbaa !58
  %187 = icmp eq i8 %184, %186
  %188 = add i64 %182, 1
  %189 = icmp ne i64 %188, %163
  %or.cond.not = and i1 %189, %187
  br i1 %or.cond.not, label %.preheader.i.i, label %buchar_variant_eq.exit.thread, !llvm.loop !59

buchar_variant_eq.exit.thread:                    ; preds = %176, %.preheader.i.i, %174, %140
  %.shrunk.i1011 = phi i1 [ false, %140 ], [ true, %174 ], [ %187, %.preheader.i.i ], [ false, %176 ]
  switch i64 %137, label %buchar_variant_eq.exit218 [
    i64 0, label %190
    i64 1, label %194
    i64 2, label %buchar_variant_eq.exit.thread.buchar_variant_eq.exit.thread.thread_crit_edge
    i64 3, label %buchar_variant_eq.exit.thread.thread1041
  ]

buchar_variant_eq.exit.thread.buchar_variant_eq.exit.thread.thread_crit_edge: ; preds = %buchar_variant_eq.exit.thread
  %.pre1081 = load double, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.4.copy, i64 8), align 8
  %.pre1082 = load double, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.5.value, i64 8), align 8
  br label %buchar_variant_eq.exit.thread.thread

190:                                              ; preds = %buchar_variant_eq.exit.thread
  %191 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.4.copy, i64 8), align 8, !tbaa !51
  %192 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.5.value, i64 8), align 8, !tbaa !51
  %193 = icmp ne i64 %191, %192
  br i1 %.shrunk.i1011, label %229, label %buchar_variant_eq.exit218.thread

194:                                              ; preds = %buchar_variant_eq.exit.thread
  %195 = load double, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.4.copy, i64 8), align 8
  %196 = load double, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.5.value, i64 8), align 8
  %197 = fcmp une double %195, %196
  br i1 %.shrunk.i1011, label %229, label %buchar_variant_eq.exit218.thread

buchar_variant_eq.exit.thread.thread:             ; preds = %buchar_variant_eq.exit.thread.buchar_variant_eq.exit.thread.thread_crit_edge, %153
  %198 = phi double [ %.pre1082, %buchar_variant_eq.exit.thread.buchar_variant_eq.exit.thread.thread_crit_edge ], [ %151, %153 ]
  %199 = phi double [ %.pre1081, %buchar_variant_eq.exit.thread.buchar_variant_eq.exit.thread.thread_crit_edge ], [ %150, %153 ]
  %.shrunk.i10111034 = phi i1 [ %.shrunk.i1011, %buchar_variant_eq.exit.thread.buchar_variant_eq.exit.thread.thread_crit_edge ], [ %157, %153 ]
  %200 = fcmp oeq double %199, %198
  br i1 %200, label %201, label %buchar_variant_eq.exit218

201:                                              ; preds = %buchar_variant_eq.exit.thread.thread
  %202 = load double, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.4.copy, i64 16), align 16
  %203 = load double, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.5.value, i64 16), align 16
  %204 = fcmp une double %202, %203
  br i1 %.shrunk.i10111034, label %229, label %buchar_variant_eq.exit218.thread

buchar_variant_eq.exit.thread.thread1041:         ; preds = %buchar_variant_eq.exit.thread
  %.pre = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.4.copy, i64 8), align 8, !tbaa !51
  %.pre1077 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.5.value, i64 8), align 8, !tbaa !51
  %.phi.trans.insert = inttoptr i64 %.pre to ptr
  %.pre1078 = load i64, ptr %.phi.trans.insert, align 8, !tbaa !52
  %.phi.trans.insert1079 = inttoptr i64 %.pre1077 to ptr
  %.pre1080 = load i64, ptr %.phi.trans.insert1079, align 8, !tbaa !52
  %205 = icmp eq i64 %.pre1078, %.pre1080
  br i1 %205, label %206, label %buchar_variant_eq.exit218

206:                                              ; preds = %buchar_variant_eq.exit.thread.thread1041
  %207 = getelementptr inbounds nuw i8, ptr %.phi.trans.insert, i64 16
  %208 = load ptr, ptr %207, align 8, !tbaa !44
  %209 = getelementptr inbounds nuw i8, ptr %.phi.trans.insert1079, i64 16
  %210 = load ptr, ptr %209, align 8, !tbaa !44
  br label %211

211:                                              ; preds = %216, %206
  %212 = phi i64 [ 0, %206 ], [ %213, %216 ]
  %213 = add i64 %212, 8
  %.not.not.i.not.not.not.i212.not.not.not.not = icmp sgt i64 %213, %.pre1080
  br i1 %.not.not.i.not.not.not.i212.not.not.not.not, label %214, label %216

214:                                              ; preds = %211
  %215 = icmp slt i64 %212, %.pre1080
  br i1 %215, label %.preheader.i.i214, label %buchar_variant_eq.exit218

216:                                              ; preds = %211
  %217 = getelementptr inbounds i8, ptr %208, i64 %212
  %218 = load i64, ptr %217, align 1
  %219 = getelementptr inbounds i8, ptr %210, i64 %212
  %220 = load i64, ptr %219, align 1
  %221 = icmp eq i64 %218, %220
  br i1 %221, label %211, label %buchar_variant_eq.exit218, !llvm.loop !53

.preheader.i.i214:                                ; preds = %214, %.preheader.i.i214
  %222 = phi i64 [ %227, %.preheader.i.i214 ], [ %212, %214 ]
  %223 = getelementptr inbounds i8, ptr %208, i64 %222
  %224 = load i8, ptr %223, align 1, !tbaa !58
  %225 = getelementptr inbounds i8, ptr %210, i64 %222
  %226 = load i8, ptr %225, align 1, !tbaa !58
  %.not1141 = icmp ne i8 %224, %226
  %227 = add i64 %222, 1
  %228 = icmp eq i64 %227, %.pre1080
  %or.cond1153 = or i1 %.not1141, %228
  br i1 %or.cond1153, label %buchar_variant_eq.exit218, label %.preheader.i.i214, !llvm.loop !59

buchar_variant_eq.exit218:                        ; preds = %216, %.preheader.i.i214, %buchar_variant_eq.exit.thread, %buchar_variant_eq.exit.thread.thread, %buchar_variant_eq.exit.thread.thread1041, %214
  %.shrunk.i1010 = phi i1 [ %.shrunk.i1011, %buchar_variant_eq.exit.thread ], [ %.shrunk.i1011, %buchar_variant_eq.exit.thread.thread1041 ], [ %.shrunk.i1011, %214 ], [ %.shrunk.i10111034, %buchar_variant_eq.exit.thread.thread ], [ %.shrunk.i1011, %.preheader.i.i214 ], [ %.shrunk.i1011, %216 ]
  %.not = phi i1 [ true, %buchar_variant_eq.exit.thread ], [ true, %buchar_variant_eq.exit.thread.thread1041 ], [ false, %214 ], [ true, %buchar_variant_eq.exit.thread.thread ], [ %.not1141, %.preheader.i.i214 ], [ true, %216 ]
  br i1 %.shrunk.i1010, label %229, label %buchar_variant_eq.exit218.thread

229:                                              ; preds = %buchar_variant_eq.exit.thread.thread1038, %buchar_variant_eq.exit.thread.thread1035, %194, %190, %201, %buchar_variant_eq.exit218
  %.not1021 = phi i1 [ %204, %201 ], [ %.not, %buchar_variant_eq.exit218 ], [ %193, %190 ], [ %197, %194 ], [ %144, %buchar_variant_eq.exit.thread.thread1035 ], [ %148, %buchar_variant_eq.exit.thread.thread1038 ]
  br label %buchar_variant_eq.exit218.thread

buchar_variant_eq.exit218.thread:                 ; preds = %149, %158, %buchar_variant_eq.exit.thread.thread1038, %buchar_variant_eq.exit.thread.thread1035, %__arc_elem_witness_tagged_union_int_float_complex_string.exit210, %194, %190, %201, %buchar_variant_eq.exit218, %229
  %.not1018 = phi i1 [ %.not1021, %229 ], [ %.not, %buchar_variant_eq.exit218 ], [ %197, %194 ], [ %204, %201 ], [ %193, %190 ], [ true, %__arc_elem_witness_tagged_union_int_float_complex_string.exit210 ], [ %144, %buchar_variant_eq.exit.thread.thread1035 ], [ %148, %buchar_variant_eq.exit.thread.thread1038 ], [ true, %158 ], [ true, %149 ]
  %230 = phi ptr [ @.str.3, %229 ], [ @.str.4, %buchar_variant_eq.exit218 ], [ @.str.4, %194 ], [ @.str.4, %201 ], [ @.str.4, %190 ], [ @.str.4, %__arc_elem_witness_tagged_union_int_float_complex_string.exit210 ], [ @.str.4, %buchar_variant_eq.exit.thread.thread1035 ], [ @.str.4, %buchar_variant_eq.exit.thread.thread1038 ], [ @.str.4, %158 ], [ @.str.4, %149 ]
  %231 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.181, ptr noundef nonnull %230) #46
  %putchar.i219 = tail call i32 @putchar(i32 32)
  %cond.fr1026 = freeze i1 %.not1018
  %spec.select = select i1 %cond.fr1026, ptr @.str.3, ptr @.str.4
  %232 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.181, ptr noundef nonnull %spec.select) #46
  %putchar.i220 = tail call i32 @putchar(i32 10)
  %233 = load i64, ptr @__bucle.src.5.value, align 16, !tbaa !49
  %234 = icmp eq i64 %233, 3
  br i1 %234, label %235, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit237

235:                                              ; preds = %buchar_variant_eq.exit218.thread
  %236 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.5.value, i64 8), align 8, !tbaa !51
  %237 = inttoptr i64 %236 to ptr
  %238 = icmp eq i64 %236, 0
  br i1 %238, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit237, label %do_release.i.i.i221

do_release.i.i.i221:                              ; preds = %235
  %hdr.i.i4.i222 = getelementptr i8, ptr %237, i64 -16
  %rc.i.i5.i223 = load i64, ptr %hdr.i.i4.i222, align 4
  %rc1.i.i.i224 = add i64 %rc.i.i5.i223, -1
  store i64 %rc1.i.i.i224, ptr %hdr.i.i4.i222, align 4
  %239 = icmp eq i64 %rc1.i.i.i224, 0
  br i1 %239, label %do_free.i.i.i225, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit237

do_free.i.i.i225:                                 ; preds = %do_release.i.i.i221
  %tidp.i.i.i226 = getelementptr i8, ptr %237, i64 -8
  %tid.i.i.i227 = load i32, ptr %tidp.i.i.i226, align 4
  %240 = add i32 %tid.i.i.i227, -1
  %241 = icmp ult i32 %240, 63
  br i1 %241, label %lookup_desc.i.i.i229, label %skip_dtor.i.i.i228

lookup_desc.i.i.i229:                             ; preds = %do_free.i.i.i225
  %idx.i.i.i230 = zext nneg i32 %tid.i.i.i227 to i64
  %slot.i.i.i231 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i230
  %desc.i.i.i232 = load ptr, ptr %slot.i.i.i231, align 8
  %242 = icmp eq ptr %desc.i.i.i232, null
  br i1 %242, label %skip_dtor.i.i.i228, label %read_dtor.i.i.i233

read_dtor.i.i.i233:                               ; preds = %lookup_desc.i.i.i229
  %dtorp.i.i.i234 = getelementptr inbounds nuw i8, ptr %desc.i.i.i232, i64 16
  %dtor.i.i.i235 = load ptr, ptr %dtorp.i.i.i234, align 8
  %243 = icmp eq ptr %dtor.i.i.i235, null
  br i1 %243, label %skip_dtor.i.i.i228, label %call_dtor.i.i.i236

call_dtor.i.i.i236:                               ; preds = %read_dtor.i.i.i233
  tail call void %dtor.i.i.i235(ptr nonnull %237) #46
  br label %skip_dtor.i.i.i228

skip_dtor.i.i.i228:                               ; preds = %call_dtor.i.i.i236, %read_dtor.i.i.i233, %lookup_desc.i.i.i229, %do_free.i.i.i225
  tail call void @bucle_pool_free(ptr %hdr.i.i4.i222)
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit237

__arc_elem_witness_tagged_union_int_float_complex_string.exit237: ; preds = %buchar_variant_eq.exit218.thread, %235, %do_release.i.i.i221, %skip_dtor.i.i.i228
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(24) @__bucle.src.5.value, i8 0, i64 24, i1 false)
  store i64 7, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.5.value, i64 8), align 8
  %244 = load i64, ptr @__bucle.src.4.copy, align 16, !tbaa !49
  %245 = icmp eq i64 %244, 0
  %246 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.4.copy, i64 8), align 8
  %.fr = freeze i64 %246
  %247 = icmp eq i64 %.fr, 7
  %248 = and i1 %245, %247
  %249 = select i1 %248, ptr @.str.3, ptr @.str.4
  %250 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.181, ptr noundef nonnull %249) #46
  %putchar.i246 = tail call i32 @putchar(i32 32)
  tail call void @buchar_variant_print_noeol(ptr nonnull @__bucle.src.4.copy)
  %putchar.i247 = tail call i32 @putchar(i32 10)
  %251 = tail call ptr @buchar_string_from_literal(ptr nonnull @.str.lit.277, i64 5)
  %252 = load i64, ptr @__bucle.src.4.copy, align 16, !tbaa !49
  %253 = icmp eq i64 %252, 3
  br i1 %253, label %254, label %do_release.i.i.i265

254:                                              ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit237
  %255 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.4.copy, i64 8), align 8, !tbaa !51
  %256 = inttoptr i64 %255 to ptr
  %257 = icmp eq i64 %255, 0
  br i1 %257, label %do_release.i.i.i265, label %do_release.i.i.i248

do_release.i.i.i248:                              ; preds = %254
  %hdr.i.i4.i249 = getelementptr i8, ptr %256, i64 -16
  %rc.i.i5.i250 = load i64, ptr %hdr.i.i4.i249, align 4
  %rc1.i.i.i251 = add i64 %rc.i.i5.i250, -1
  store i64 %rc1.i.i.i251, ptr %hdr.i.i4.i249, align 4
  %258 = icmp eq i64 %rc1.i.i.i251, 0
  br i1 %258, label %do_free.i.i.i252, label %do_release.i.i.i265

do_free.i.i.i252:                                 ; preds = %do_release.i.i.i248
  %tidp.i.i.i253 = getelementptr i8, ptr %256, i64 -8
  %tid.i.i.i254 = load i32, ptr %tidp.i.i.i253, align 4
  %259 = add i32 %tid.i.i.i254, -1
  %260 = icmp ult i32 %259, 63
  br i1 %260, label %lookup_desc.i.i.i256, label %skip_dtor.i.i.i255

lookup_desc.i.i.i256:                             ; preds = %do_free.i.i.i252
  %idx.i.i.i257 = zext nneg i32 %tid.i.i.i254 to i64
  %slot.i.i.i258 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i257
  %desc.i.i.i259 = load ptr, ptr %slot.i.i.i258, align 8
  %261 = icmp eq ptr %desc.i.i.i259, null
  br i1 %261, label %skip_dtor.i.i.i255, label %read_dtor.i.i.i260

read_dtor.i.i.i260:                               ; preds = %lookup_desc.i.i.i256
  %dtorp.i.i.i261 = getelementptr inbounds nuw i8, ptr %desc.i.i.i259, i64 16
  %dtor.i.i.i262 = load ptr, ptr %dtorp.i.i.i261, align 8
  %262 = icmp eq ptr %dtor.i.i.i262, null
  br i1 %262, label %skip_dtor.i.i.i255, label %call_dtor.i.i.i263

call_dtor.i.i.i263:                               ; preds = %read_dtor.i.i.i260
  tail call void %dtor.i.i.i262(ptr nonnull %256) #46
  br label %skip_dtor.i.i.i255

skip_dtor.i.i.i255:                               ; preds = %call_dtor.i.i.i263, %read_dtor.i.i.i260, %lookup_desc.i.i.i256, %do_free.i.i.i252
  tail call void @bucle_pool_free(ptr %hdr.i.i4.i249)
  br label %do_release.i.i.i265

do_release.i.i.i265:                              ; preds = %skip_dtor.i.i.i255, %do_release.i.i.i248, %254, %__arc_elem_witness_tagged_union_int_float_complex_string.exit237
  store i64 0, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.4.copy, i64 16), align 16
  store i64 3, ptr @__bucle.src.4.copy, align 16
  store ptr %251, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.4.copy, i64 8), align 8
  %hdr.i.i4.i266 = getelementptr i8, ptr %251, i64 -16
  %rc.i.i5.i267 = load i64, ptr %hdr.i.i4.i266, align 4
  %rc1.i.i.i268 = add i64 %rc.i.i5.i267, -1
  store i64 %rc1.i.i.i268, ptr %hdr.i.i4.i266, align 4
  %263 = icmp eq i64 %rc1.i.i.i268, 0
  br i1 %263, label %do_free.i.i.i269, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit281

do_free.i.i.i269:                                 ; preds = %do_release.i.i.i265
  %tidp.i.i.i270 = getelementptr i8, ptr %251, i64 -8
  %tid.i.i.i271 = load i32, ptr %tidp.i.i.i270, align 4
  %264 = add i32 %tid.i.i.i271, -1
  %265 = icmp ult i32 %264, 63
  br i1 %265, label %lookup_desc.i.i.i273, label %skip_dtor.i.i.i272

lookup_desc.i.i.i273:                             ; preds = %do_free.i.i.i269
  %idx.i.i.i274 = zext nneg i32 %tid.i.i.i271 to i64
  %slot.i.i.i275 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i274
  %desc.i.i.i276 = load ptr, ptr %slot.i.i.i275, align 8
  %266 = icmp eq ptr %desc.i.i.i276, null
  br i1 %266, label %skip_dtor.i.i.i272, label %read_dtor.i.i.i277

read_dtor.i.i.i277:                               ; preds = %lookup_desc.i.i.i273
  %dtorp.i.i.i278 = getelementptr inbounds nuw i8, ptr %desc.i.i.i276, i64 16
  %dtor.i.i.i279 = load ptr, ptr %dtorp.i.i.i278, align 8
  %267 = icmp eq ptr %dtor.i.i.i279, null
  br i1 %267, label %skip_dtor.i.i.i272, label %call_dtor.i.i.i280

call_dtor.i.i.i280:                               ; preds = %read_dtor.i.i.i277
  tail call void %dtor.i.i.i279(ptr nonnull %251) #46
  br label %skip_dtor.i.i.i272

skip_dtor.i.i.i272:                               ; preds = %call_dtor.i.i.i280, %read_dtor.i.i.i277, %lookup_desc.i.i.i273, %do_free.i.i.i269
  tail call void @bucle_pool_free(ptr %hdr.i.i4.i266)
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit281

__arc_elem_witness_tagged_union_int_float_complex_string.exit281: ; preds = %do_release.i.i.i265, %skip_dtor.i.i.i272
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(24) @__bucle.src.4.copy, i8 0, i64 24, i1 false)
  store i64 9, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.4.copy, i64 8), align 8
  %268 = tail call ptr @buchar_string_from_literal(ptr nonnull @.str.lit.293, i64 4)
  %269 = load i64, ptr @__bucle.src.4.copy, align 16, !tbaa !49
  %270 = icmp eq i64 %269, 3
  br i1 %270, label %271, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit367

271:                                              ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit281
  %272 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.4.copy, i64 8), align 8, !tbaa !51
  %273 = inttoptr i64 %272 to ptr
  %274 = icmp eq i64 %272, 0
  br i1 %274, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit367, label %do_release.i.i.i282

do_release.i.i.i282:                              ; preds = %271
  %hdr.i.i4.i283 = getelementptr i8, ptr %273, i64 -16
  %rc.i.i5.i284 = load i64, ptr %hdr.i.i4.i283, align 4
  %rc1.i.i.i285 = add i64 %rc.i.i5.i284, -1
  store i64 %rc1.i.i.i285, ptr %hdr.i.i4.i283, align 4
  %275 = icmp eq i64 %rc1.i.i.i285, 0
  br i1 %275, label %do_free.i.i.i286, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit367

do_free.i.i.i286:                                 ; preds = %do_release.i.i.i282
  %tidp.i.i.i287 = getelementptr i8, ptr %273, i64 -8
  %tid.i.i.i288 = load i32, ptr %tidp.i.i.i287, align 4
  %276 = add i32 %tid.i.i.i288, -1
  %277 = icmp ult i32 %276, 63
  br i1 %277, label %lookup_desc.i.i.i290, label %skip_dtor.i.i.i289

lookup_desc.i.i.i290:                             ; preds = %do_free.i.i.i286
  %idx.i.i.i291 = zext nneg i32 %tid.i.i.i288 to i64
  %slot.i.i.i292 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i291
  %desc.i.i.i293 = load ptr, ptr %slot.i.i.i292, align 8
  %278 = icmp eq ptr %desc.i.i.i293, null
  br i1 %278, label %skip_dtor.i.i.i289, label %read_dtor.i.i.i294

read_dtor.i.i.i294:                               ; preds = %lookup_desc.i.i.i290
  %dtorp.i.i.i295 = getelementptr inbounds nuw i8, ptr %desc.i.i.i293, i64 16
  %dtor.i.i.i296 = load ptr, ptr %dtorp.i.i.i295, align 8
  %279 = icmp eq ptr %dtor.i.i.i296, null
  br i1 %279, label %skip_dtor.i.i.i289, label %call_dtor.i.i.i297

call_dtor.i.i.i297:                               ; preds = %read_dtor.i.i.i294
  tail call void %dtor.i.i.i296(ptr nonnull %273) #46
  br label %skip_dtor.i.i.i289

skip_dtor.i.i.i289:                               ; preds = %call_dtor.i.i.i297, %read_dtor.i.i.i294, %lookup_desc.i.i.i290, %do_free.i.i.i286
  tail call void @bucle_pool_free(ptr %hdr.i.i4.i283)
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit367

__arc_elem_witness_tagged_union_int_float_complex_string.exit367: ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit281, %271, %do_release.i.i.i282, %skip_dtor.i.i.i289
  store i64 0, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.4.copy, i64 16), align 16
  store i64 3, ptr @__bucle.src.4.copy, align 16
  store ptr %268, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.4.copy, i64 8), align 8
  tail call void @buchar_variant_print_noeol(ptr nonnull @__bucle.src.4.copy)
  %putchar.i299 = tail call i32 @putchar(i32 10)
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(24) @__bucle.src.11.transitions, i8 0, i64 24, i1 false)
  store i64 6, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.11.transitions, i64 8), align 8
  %280 = tail call ptr @buchar_string_from_literal(ptr nonnull @.str.lit.345, i64 5)
  %281 = load i64, ptr @__bucle.src.11.transitions, align 16, !tbaa !49
  %282 = icmp eq i64 %281, 3
  br i1 %282, label %283, label %do_release.i.i.i385

283:                                              ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit367
  %284 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.11.transitions, i64 8), align 8, !tbaa !51
  %285 = inttoptr i64 %284 to ptr
  %286 = icmp eq i64 %284, 0
  br i1 %286, label %do_release.i.i.i385, label %do_release.i.i.i368

do_release.i.i.i368:                              ; preds = %283
  %hdr.i.i4.i369 = getelementptr i8, ptr %285, i64 -16
  %rc.i.i5.i370 = load i64, ptr %hdr.i.i4.i369, align 4
  %rc1.i.i.i371 = add i64 %rc.i.i5.i370, -1
  store i64 %rc1.i.i.i371, ptr %hdr.i.i4.i369, align 4
  %287 = icmp eq i64 %rc1.i.i.i371, 0
  br i1 %287, label %do_free.i.i.i372, label %do_release.i.i.i385

do_free.i.i.i372:                                 ; preds = %do_release.i.i.i368
  %tidp.i.i.i373 = getelementptr i8, ptr %285, i64 -8
  %tid.i.i.i374 = load i32, ptr %tidp.i.i.i373, align 4
  %288 = add i32 %tid.i.i.i374, -1
  %289 = icmp ult i32 %288, 63
  br i1 %289, label %lookup_desc.i.i.i376, label %skip_dtor.i.i.i375

lookup_desc.i.i.i376:                             ; preds = %do_free.i.i.i372
  %idx.i.i.i377 = zext nneg i32 %tid.i.i.i374 to i64
  %slot.i.i.i378 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i377
  %desc.i.i.i379 = load ptr, ptr %slot.i.i.i378, align 8
  %290 = icmp eq ptr %desc.i.i.i379, null
  br i1 %290, label %skip_dtor.i.i.i375, label %read_dtor.i.i.i380

read_dtor.i.i.i380:                               ; preds = %lookup_desc.i.i.i376
  %dtorp.i.i.i381 = getelementptr inbounds nuw i8, ptr %desc.i.i.i379, i64 16
  %dtor.i.i.i382 = load ptr, ptr %dtorp.i.i.i381, align 8
  %291 = icmp eq ptr %dtor.i.i.i382, null
  br i1 %291, label %skip_dtor.i.i.i375, label %call_dtor.i.i.i383

call_dtor.i.i.i383:                               ; preds = %read_dtor.i.i.i380
  tail call void %dtor.i.i.i382(ptr nonnull %285) #46
  br label %skip_dtor.i.i.i375

skip_dtor.i.i.i375:                               ; preds = %call_dtor.i.i.i383, %read_dtor.i.i.i380, %lookup_desc.i.i.i376, %do_free.i.i.i372
  tail call void @bucle_pool_free(ptr %hdr.i.i4.i369)
  br label %do_release.i.i.i385

do_release.i.i.i385:                              ; preds = %skip_dtor.i.i.i375, %do_release.i.i.i368, %283, %__arc_elem_witness_tagged_union_int_float_complex_string.exit367
  store i64 0, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.11.transitions, i64 16), align 16
  store i64 3, ptr @__bucle.src.11.transitions, align 16
  store ptr %280, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.11.transitions, i64 8), align 8
  %hdr.i.i4.i386 = getelementptr i8, ptr %280, i64 -16
  %rc.i.i5.i387 = load i64, ptr %hdr.i.i4.i386, align 4
  %rc1.i.i.i388 = add i64 %rc.i.i5.i387, -1
  store i64 %rc1.i.i.i388, ptr %hdr.i.i4.i386, align 4
  %292 = icmp eq i64 %rc1.i.i.i388, 0
  br i1 %292, label %do_free.i.i.i389, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit435

do_free.i.i.i389:                                 ; preds = %do_release.i.i.i385
  %tidp.i.i.i390 = getelementptr i8, ptr %280, i64 -8
  %tid.i.i.i391 = load i32, ptr %tidp.i.i.i390, align 4
  %293 = add i32 %tid.i.i.i391, -1
  %294 = icmp ult i32 %293, 63
  br i1 %294, label %lookup_desc.i.i.i393, label %skip_dtor.i.i.i392

lookup_desc.i.i.i393:                             ; preds = %do_free.i.i.i389
  %idx.i.i.i394 = zext nneg i32 %tid.i.i.i391 to i64
  %slot.i.i.i395 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i394
  %desc.i.i.i396 = load ptr, ptr %slot.i.i.i395, align 8
  %295 = icmp eq ptr %desc.i.i.i396, null
  br i1 %295, label %skip_dtor.i.i.i392, label %read_dtor.i.i.i397

read_dtor.i.i.i397:                               ; preds = %lookup_desc.i.i.i393
  %dtorp.i.i.i398 = getelementptr inbounds nuw i8, ptr %desc.i.i.i396, i64 16
  %dtor.i.i.i399 = load ptr, ptr %dtorp.i.i.i398, align 8
  %296 = icmp eq ptr %dtor.i.i.i399, null
  br i1 %296, label %skip_dtor.i.i.i392, label %call_dtor.i.i.i400

call_dtor.i.i.i400:                               ; preds = %read_dtor.i.i.i397
  tail call void %dtor.i.i.i399(ptr nonnull %280) #46
  br label %skip_dtor.i.i.i392

skip_dtor.i.i.i392:                               ; preds = %call_dtor.i.i.i400, %read_dtor.i.i.i397, %lookup_desc.i.i.i393, %do_free.i.i.i389
  tail call void @bucle_pool_free(ptr %hdr.i.i4.i386)
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit435

__arc_elem_witness_tagged_union_int_float_complex_string.exit435: ; preds = %do_release.i.i.i385, %skip_dtor.i.i.i392
  store i64 0, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.11.transitions, i64 16), align 16
  store i64 1, ptr @__bucle.src.11.transitions, align 16
  store double 1.100000e+01, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.11.transitions, i64 8), align 8
  %297 = tail call ptr @buchar_string_from_literal(ptr nonnull @.str.lit.380, i64 6)
  %298 = load i64, ptr @__bucle.src.11.transitions, align 16, !tbaa !49
  %299 = icmp eq i64 %298, 3
  br i1 %299, label %300, label %do_release.i.i.i453

300:                                              ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit435
  %301 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.11.transitions, i64 8), align 8, !tbaa !51
  %302 = inttoptr i64 %301 to ptr
  %303 = icmp eq i64 %301, 0
  br i1 %303, label %do_release.i.i.i453, label %do_release.i.i.i436

do_release.i.i.i436:                              ; preds = %300
  %hdr.i.i4.i437 = getelementptr i8, ptr %302, i64 -16
  %rc.i.i5.i438 = load i64, ptr %hdr.i.i4.i437, align 4
  %rc1.i.i.i439 = add i64 %rc.i.i5.i438, -1
  store i64 %rc1.i.i.i439, ptr %hdr.i.i4.i437, align 4
  %304 = icmp eq i64 %rc1.i.i.i439, 0
  br i1 %304, label %do_free.i.i.i440, label %do_release.i.i.i453

do_free.i.i.i440:                                 ; preds = %do_release.i.i.i436
  %tidp.i.i.i441 = getelementptr i8, ptr %302, i64 -8
  %tid.i.i.i442 = load i32, ptr %tidp.i.i.i441, align 4
  %305 = add i32 %tid.i.i.i442, -1
  %306 = icmp ult i32 %305, 63
  br i1 %306, label %lookup_desc.i.i.i444, label %skip_dtor.i.i.i443

lookup_desc.i.i.i444:                             ; preds = %do_free.i.i.i440
  %idx.i.i.i445 = zext nneg i32 %tid.i.i.i442 to i64
  %slot.i.i.i446 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i445
  %desc.i.i.i447 = load ptr, ptr %slot.i.i.i446, align 8
  %307 = icmp eq ptr %desc.i.i.i447, null
  br i1 %307, label %skip_dtor.i.i.i443, label %read_dtor.i.i.i448

read_dtor.i.i.i448:                               ; preds = %lookup_desc.i.i.i444
  %dtorp.i.i.i449 = getelementptr inbounds nuw i8, ptr %desc.i.i.i447, i64 16
  %dtor.i.i.i450 = load ptr, ptr %dtorp.i.i.i449, align 8
  %308 = icmp eq ptr %dtor.i.i.i450, null
  br i1 %308, label %skip_dtor.i.i.i443, label %call_dtor.i.i.i451

call_dtor.i.i.i451:                               ; preds = %read_dtor.i.i.i448
  tail call void %dtor.i.i.i450(ptr nonnull %302) #46
  br label %skip_dtor.i.i.i443

skip_dtor.i.i.i443:                               ; preds = %call_dtor.i.i.i451, %read_dtor.i.i.i448, %lookup_desc.i.i.i444, %do_free.i.i.i440
  tail call void @bucle_pool_free(ptr %hdr.i.i4.i437)
  br label %do_release.i.i.i453

do_release.i.i.i453:                              ; preds = %skip_dtor.i.i.i443, %do_release.i.i.i436, %300, %__arc_elem_witness_tagged_union_int_float_complex_string.exit435
  store i64 0, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.11.transitions, i64 16), align 16
  store i64 3, ptr @__bucle.src.11.transitions, align 16
  store ptr %297, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.11.transitions, i64 8), align 8
  %hdr.i.i4.i454 = getelementptr i8, ptr %297, i64 -16
  %rc.i.i5.i455 = load i64, ptr %hdr.i.i4.i454, align 4
  %rc1.i.i.i456 = add i64 %rc.i.i5.i455, -1
  store i64 %rc1.i.i.i456, ptr %hdr.i.i4.i454, align 4
  %309 = icmp eq i64 %rc1.i.i.i456, 0
  br i1 %309, label %do_free.i.i.i457, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit469

do_free.i.i.i457:                                 ; preds = %do_release.i.i.i453
  %tidp.i.i.i458 = getelementptr i8, ptr %297, i64 -8
  %tid.i.i.i459 = load i32, ptr %tidp.i.i.i458, align 4
  %310 = add i32 %tid.i.i.i459, -1
  %311 = icmp ult i32 %310, 63
  br i1 %311, label %lookup_desc.i.i.i461, label %skip_dtor.i.i.i460

lookup_desc.i.i.i461:                             ; preds = %do_free.i.i.i457
  %idx.i.i.i462 = zext nneg i32 %tid.i.i.i459 to i64
  %slot.i.i.i463 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i462
  %desc.i.i.i464 = load ptr, ptr %slot.i.i.i463, align 8
  %312 = icmp eq ptr %desc.i.i.i464, null
  br i1 %312, label %skip_dtor.i.i.i460, label %read_dtor.i.i.i465

read_dtor.i.i.i465:                               ; preds = %lookup_desc.i.i.i461
  %dtorp.i.i.i466 = getelementptr inbounds nuw i8, ptr %desc.i.i.i464, i64 16
  %dtor.i.i.i467 = load ptr, ptr %dtorp.i.i.i466, align 8
  %313 = icmp eq ptr %dtor.i.i.i467, null
  br i1 %313, label %skip_dtor.i.i.i460, label %call_dtor.i.i.i468

call_dtor.i.i.i468:                               ; preds = %read_dtor.i.i.i465
  tail call void %dtor.i.i.i467(ptr nonnull %297) #46
  br label %skip_dtor.i.i.i460

skip_dtor.i.i.i460:                               ; preds = %call_dtor.i.i.i468, %read_dtor.i.i.i465, %lookup_desc.i.i.i461, %do_free.i.i.i457
  tail call void @bucle_pool_free(ptr %hdr.i.i4.i454)
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit469

__arc_elem_witness_tagged_union_int_float_complex_string.exit469: ; preds = %do_release.i.i.i453, %skip_dtor.i.i.i460
  store i64 2, ptr @__bucle.src.11.transitions, align 16
  store <2 x double> <double 1.300000e+01, double 1.400000e+01>, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.11.transitions, i64 8), align 8
  %314 = tail call ptr @buchar_string_from_literal(ptr nonnull @.str.lit.401, i64 7)
  %315 = load i64, ptr @__bucle.src.11.transitions, align 16, !tbaa !49
  %316 = icmp eq i64 %315, 3
  br i1 %316, label %317, label %do_release.i.i.i487

317:                                              ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit469
  %318 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.11.transitions, i64 8), align 8, !tbaa !51
  %319 = inttoptr i64 %318 to ptr
  %320 = icmp eq i64 %318, 0
  br i1 %320, label %do_release.i.i.i487, label %do_release.i.i.i470

do_release.i.i.i470:                              ; preds = %317
  %hdr.i.i4.i471 = getelementptr i8, ptr %319, i64 -16
  %rc.i.i5.i472 = load i64, ptr %hdr.i.i4.i471, align 4
  %rc1.i.i.i473 = add i64 %rc.i.i5.i472, -1
  store i64 %rc1.i.i.i473, ptr %hdr.i.i4.i471, align 4
  %321 = icmp eq i64 %rc1.i.i.i473, 0
  br i1 %321, label %do_free.i.i.i474, label %do_release.i.i.i487

do_free.i.i.i474:                                 ; preds = %do_release.i.i.i470
  %tidp.i.i.i475 = getelementptr i8, ptr %319, i64 -8
  %tid.i.i.i476 = load i32, ptr %tidp.i.i.i475, align 4
  %322 = add i32 %tid.i.i.i476, -1
  %323 = icmp ult i32 %322, 63
  br i1 %323, label %lookup_desc.i.i.i478, label %skip_dtor.i.i.i477

lookup_desc.i.i.i478:                             ; preds = %do_free.i.i.i474
  %idx.i.i.i479 = zext nneg i32 %tid.i.i.i476 to i64
  %slot.i.i.i480 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i479
  %desc.i.i.i481 = load ptr, ptr %slot.i.i.i480, align 8
  %324 = icmp eq ptr %desc.i.i.i481, null
  br i1 %324, label %skip_dtor.i.i.i477, label %read_dtor.i.i.i482

read_dtor.i.i.i482:                               ; preds = %lookup_desc.i.i.i478
  %dtorp.i.i.i483 = getelementptr inbounds nuw i8, ptr %desc.i.i.i481, i64 16
  %dtor.i.i.i484 = load ptr, ptr %dtorp.i.i.i483, align 8
  %325 = icmp eq ptr %dtor.i.i.i484, null
  br i1 %325, label %skip_dtor.i.i.i477, label %call_dtor.i.i.i485

call_dtor.i.i.i485:                               ; preds = %read_dtor.i.i.i482
  tail call void %dtor.i.i.i484(ptr nonnull %319) #46
  br label %skip_dtor.i.i.i477

skip_dtor.i.i.i477:                               ; preds = %call_dtor.i.i.i485, %read_dtor.i.i.i482, %lookup_desc.i.i.i478, %do_free.i.i.i474
  tail call void @bucle_pool_free(ptr %hdr.i.i4.i471)
  br label %do_release.i.i.i487

do_release.i.i.i487:                              ; preds = %skip_dtor.i.i.i477, %do_release.i.i.i470, %317, %__arc_elem_witness_tagged_union_int_float_complex_string.exit469
  store i64 0, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.11.transitions, i64 16), align 16
  store i64 3, ptr @__bucle.src.11.transitions, align 16
  store ptr %314, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.11.transitions, i64 8), align 8
  %hdr.i.i4.i488 = getelementptr i8, ptr %314, i64 -16
  %rc.i.i5.i489 = load i64, ptr %hdr.i.i4.i488, align 4
  %rc1.i.i.i490 = add i64 %rc.i.i5.i489, -1
  store i64 %rc1.i.i.i490, ptr %hdr.i.i4.i488, align 4
  %326 = icmp eq i64 %rc1.i.i.i490, 0
  br i1 %326, label %do_free.i.i.i491, label %buchar_variant_typename.exit504

do_free.i.i.i491:                                 ; preds = %do_release.i.i.i487
  %tidp.i.i.i492 = getelementptr i8, ptr %314, i64 -8
  %tid.i.i.i493 = load i32, ptr %tidp.i.i.i492, align 4
  %327 = add i32 %tid.i.i.i493, -1
  %328 = icmp ult i32 %327, 63
  br i1 %328, label %lookup_desc.i.i.i495, label %skip_dtor.i.i.i494

lookup_desc.i.i.i495:                             ; preds = %do_free.i.i.i491
  %idx.i.i.i496 = zext nneg i32 %tid.i.i.i493 to i64
  %slot.i.i.i497 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i496
  %desc.i.i.i498 = load ptr, ptr %slot.i.i.i497, align 8
  %329 = icmp eq ptr %desc.i.i.i498, null
  br i1 %329, label %skip_dtor.i.i.i494, label %read_dtor.i.i.i499

read_dtor.i.i.i499:                               ; preds = %lookup_desc.i.i.i495
  %dtorp.i.i.i500 = getelementptr inbounds nuw i8, ptr %desc.i.i.i498, i64 16
  %dtor.i.i.i501 = load ptr, ptr %dtorp.i.i.i500, align 8
  %330 = icmp eq ptr %dtor.i.i.i501, null
  br i1 %330, label %skip_dtor.i.i.i494, label %call_dtor.i.i.i502

call_dtor.i.i.i502:                               ; preds = %read_dtor.i.i.i499
  tail call void %dtor.i.i.i501(ptr nonnull %314) #46
  br label %skip_dtor.i.i.i494

skip_dtor.i.i.i494:                               ; preds = %call_dtor.i.i.i502, %read_dtor.i.i.i499, %lookup_desc.i.i.i495, %do_free.i.i.i491
  tail call void @bucle_pool_free(ptr %hdr.i.i4.i488)
  br label %buchar_variant_typename.exit504

buchar_variant_typename.exit504:                  ; preds = %do_release.i.i.i487, %skip_dtor.i.i.i494
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(24) @__bucle.src.11.transitions, i8 0, i64 24, i1 false)
  store i64 16, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.11.transitions, i64 8), align 8
  %331 = tail call noundef nonnull ptr @buchar_string_from_literal(ptr noundef nonnull @.str.3.74, i64 noundef 3) #46
  tail call void @buchar_variant_print_noeol(ptr nonnull @__bucle.src.11.transitions)
  %putchar.i505 = tail call i32 @putchar(i32 32)
  %332 = getelementptr inbounds nuw i8, ptr %331, i64 16
  %333 = load ptr, ptr %332, align 8, !tbaa !44
  %334 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.181, ptr noundef %333) #46
  %putchar.i506 = tail call i32 @putchar(i32 10)
  %hdr.i508 = getelementptr i8, ptr %331, i64 -16
  %rc.i509 = load i64, ptr %hdr.i508, align 8
  %rc1.i510 = add i64 %rc.i509, -1
  store i64 %rc1.i510, ptr %hdr.i508, align 8
  %335 = icmp eq i64 %rc1.i510, 0
  br i1 %335, label %do_free.i511, label %bucle_arc_release.exit523

do_free.i511:                                     ; preds = %buchar_variant_typename.exit504
  %tidp.i512 = getelementptr i8, ptr %331, i64 -8
  %tid.i513 = load i32, ptr %tidp.i512, align 4
  %336 = add i32 %tid.i513, -1
  %337 = icmp ult i32 %336, 63
  br i1 %337, label %lookup_desc.i515, label %skip_dtor.i514

lookup_desc.i515:                                 ; preds = %do_free.i511
  %idx.i516 = zext nneg i32 %tid.i513 to i64
  %slot.i517 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i516
  %desc.i518 = load ptr, ptr %slot.i517, align 8
  %338 = icmp eq ptr %desc.i518, null
  br i1 %338, label %skip_dtor.i514, label %read_dtor.i519

read_dtor.i519:                                   ; preds = %lookup_desc.i515
  %dtorp.i520 = getelementptr inbounds nuw i8, ptr %desc.i518, i64 16
  %dtor.i521 = load ptr, ptr %dtorp.i520, align 8
  %339 = icmp eq ptr %dtor.i521, null
  br i1 %339, label %skip_dtor.i514, label %call_dtor.i522

call_dtor.i522:                                   ; preds = %read_dtor.i519
  tail call void %dtor.i521(ptr nonnull %331)
  br label %skip_dtor.i514

skip_dtor.i514:                                   ; preds = %call_dtor.i522, %read_dtor.i519, %lookup_desc.i515, %do_free.i511
  tail call void @bucle_pool_free(ptr %hdr.i508)
  br label %bucle_arc_release.exit523

bucle_arc_release.exit523:                        ; preds = %buchar_variant_typename.exit504, %skip_dtor.i514
  %.sroa.0.0.copyload.i = load i64, ptr @__bucle.src.12.string_value, align 16
  %.sroa.4.0.copyload.i = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.12.string_value, i64 8), align 8
  %.sroa.6.0.copyload.i = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.12.string_value, i64 16), align 16
  %340 = icmp eq i64 %.sroa.0.0.copyload.i, 3
  br i1 %340, label %341, label %__bucle.src.4.echo.exit

341:                                              ; preds = %bucle_arc_release.exit523
  %342 = icmp eq i64 %.sroa.4.0.copyload.i, 0
  br i1 %342, label %__bucle.src.4.echo.exit.thread, label %do_release.i.i.i.i

do_release.i.i.i.i:                               ; preds = %341
  %343 = inttoptr i64 %.sroa.4.0.copyload.i to ptr
  %hdr.i.i2.i.i = getelementptr i8, ptr %343, i64 -16
  %rc.i.i3.i.i = load i64, ptr %hdr.i.i2.i.i, align 4
  %344 = add i64 %rc.i.i3.i.i, 1
  store i64 %344, ptr %hdr.i.i2.i.i, align 4
  %345 = icmp eq i64 %344, 0
  br i1 %345, label %do_free.i.i.i.i, label %__bucle.src.4.echo.exit.thread

do_free.i.i.i.i:                                  ; preds = %do_release.i.i.i.i
  %tidp.i.i.i.i = getelementptr i8, ptr %343, i64 -8
  %tid.i.i.i.i = load i32, ptr %tidp.i.i.i.i, align 4
  %346 = add i32 %tid.i.i.i.i, -1
  %347 = icmp ult i32 %346, 63
  br i1 %347, label %lookup_desc.i.i.i.i, label %skip_dtor.i.i.i.i

lookup_desc.i.i.i.i:                              ; preds = %do_free.i.i.i.i
  %idx.i.i.i.i = zext nneg i32 %tid.i.i.i.i to i64
  %slot.i.i.i.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i.i
  %desc.i.i.i.i = load ptr, ptr %slot.i.i.i.i, align 8
  %348 = icmp eq ptr %desc.i.i.i.i, null
  br i1 %348, label %skip_dtor.i.i.i.i, label %read_dtor.i.i.i.i

read_dtor.i.i.i.i:                                ; preds = %lookup_desc.i.i.i.i
  %dtorp.i.i.i.i = getelementptr inbounds nuw i8, ptr %desc.i.i.i.i, i64 16
  %dtor.i.i.i.i = load ptr, ptr %dtorp.i.i.i.i, align 8
  %349 = icmp eq ptr %dtor.i.i.i.i, null
  br i1 %349, label %skip_dtor.i.i.i.i, label %call_dtor.i.i.i.i

call_dtor.i.i.i.i:                                ; preds = %read_dtor.i.i.i.i
  tail call void %dtor.i.i.i.i(ptr nonnull %343) #46
  br label %skip_dtor.i.i.i.i

skip_dtor.i.i.i.i:                                ; preds = %call_dtor.i.i.i.i, %read_dtor.i.i.i.i, %lookup_desc.i.i.i.i, %do_free.i.i.i.i
  tail call void @bucle_pool_free(ptr %hdr.i.i2.i.i)
  br label %__bucle.src.4.echo.exit.thread

__bucle.src.4.echo.exit.thread:                   ; preds = %341, %skip_dtor.i.i.i.i, %do_release.i.i.i.i
  store i64 3, ptr @__bucle.src.8.returned, align 16
  store i64 %.sroa.4.0.copyload.i, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.8.returned, i64 8), align 8
  store i64 %.sroa.6.0.copyload.i, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.8.returned, i64 16), align 16
  br label %351

__bucle.src.4.echo.exit:                          ; preds = %bucle_arc_release.exit523
  store i64 %.sroa.0.0.copyload.i, ptr @__bucle.src.8.returned, align 16
  store i64 %.sroa.4.0.copyload.i, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.8.returned, i64 8), align 8
  store i64 %.sroa.6.0.copyload.i, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.8.returned, i64 16), align 16
  %350 = icmp ult i64 %.sroa.0.0.copyload.i, 4
  br i1 %350, label %351, label %buchar_variant_typename.exit524

351:                                              ; preds = %__bucle.src.4.echo.exit.thread, %__bucle.src.4.echo.exit
  %352 = getelementptr inbounds nuw ptr, ptr @switch.table.variant_type_name, i64 %.sroa.0.0.copyload.i
  %353 = load ptr, ptr %352, align 8
  br label %buchar_variant_typename.exit524

buchar_variant_typename.exit524:                  ; preds = %__bucle.src.4.echo.exit, %351
  %354 = phi ptr [ %353, %351 ], [ @.str.7.78, %__bucle.src.4.echo.exit ]
  %355 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %354)
  %356 = tail call noundef nonnull ptr @buchar_string_from_literal(ptr noundef nonnull %354, i64 noundef %355) #46
  tail call void @buchar_variant_print_noeol(ptr nonnull @__bucle.src.8.returned)
  %putchar.i525 = tail call i32 @putchar(i32 32)
  %357 = getelementptr inbounds nuw i8, ptr %356, i64 16
  %358 = load ptr, ptr %357, align 8, !tbaa !44
  %359 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.181, ptr noundef %358) #46
  %putchar.i526 = tail call i32 @putchar(i32 10)
  %hdr.i528 = getelementptr i8, ptr %356, i64 -16
  %rc.i529 = load i64, ptr %hdr.i528, align 8
  %rc1.i530 = add i64 %rc.i529, -1
  store i64 %rc1.i530, ptr %hdr.i528, align 8
  %360 = icmp eq i64 %rc1.i530, 0
  br i1 %360, label %do_free.i531, label %bucle_arc_release.exit543

do_free.i531:                                     ; preds = %buchar_variant_typename.exit524
  %tidp.i532 = getelementptr i8, ptr %356, i64 -8
  %tid.i533 = load i32, ptr %tidp.i532, align 4
  %361 = add i32 %tid.i533, -1
  %362 = icmp ult i32 %361, 63
  br i1 %362, label %lookup_desc.i535, label %skip_dtor.i534

lookup_desc.i535:                                 ; preds = %do_free.i531
  %idx.i536 = zext nneg i32 %tid.i533 to i64
  %slot.i537 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i536
  %desc.i538 = load ptr, ptr %slot.i537, align 8
  %363 = icmp eq ptr %desc.i538, null
  br i1 %363, label %skip_dtor.i534, label %read_dtor.i539

read_dtor.i539:                                   ; preds = %lookup_desc.i535
  %dtorp.i540 = getelementptr inbounds nuw i8, ptr %desc.i538, i64 16
  %dtor.i541 = load ptr, ptr %dtorp.i540, align 8
  %364 = icmp eq ptr %dtor.i541, null
  br i1 %364, label %skip_dtor.i534, label %call_dtor.i542

call_dtor.i542:                                   ; preds = %read_dtor.i539
  tail call void %dtor.i541(ptr nonnull %356)
  br label %skip_dtor.i534

skip_dtor.i534:                                   ; preds = %call_dtor.i542, %read_dtor.i539, %lookup_desc.i535, %do_free.i531
  tail call void @bucle_pool_free(ptr %hdr.i528)
  br label %bucle_arc_release.exit543

bucle_arc_release.exit543:                        ; preds = %buchar_variant_typename.exit524, %skip_dtor.i534
  %365 = load i64, ptr @__bucle.src.8.returned, align 16
  %366 = icmp eq i64 %365, 0
  br i1 %366, label %variant.match.body.22, label %variant.match.otherwise.20

__arc_elem_witness_tagged_union_int_float_complex_string.exit565.sink.split: ; preds = %do_free.i974, %lookup_desc.i978, %read_dtor.i982, %call_dtor.i985, %do_free.i955, %lookup_desc.i959, %read_dtor.i963, %call_dtor.i966
  %hdr.i971.sink = phi ptr [ %hdr.i952, %do_free.i955 ], [ %hdr.i952, %call_dtor.i966 ], [ %hdr.i952, %read_dtor.i963 ], [ %hdr.i952, %lookup_desc.i959 ], [ %hdr.i971, %call_dtor.i985 ], [ %hdr.i971, %read_dtor.i982 ], [ %hdr.i971, %lookup_desc.i978 ], [ %hdr.i971, %do_free.i974 ]
  tail call void @bucle_pool_free(ptr %hdr.i971.sink)
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit565

__arc_elem_witness_tagged_union_int_float_complex_string.exit565: ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit565.sink.split, %variant.match.body.22, %variant.match.otherwise.20
  %367 = tail call ptr @buchar_string_from_literal(ptr nonnull @.str.lit.456, i64 6)
  store i64 3, ptr @__bucle.src.12.record_value, align 16
  store ptr %367, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.12.record_value, i64 8), align 8
  store i64 0, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.12.record_value, i64 16), align 16
  tail call void @buchar_variant_print_noeol(ptr nonnull @__bucle.src.12.record_value)
  %putchar.i544 = tail call i32 @putchar(i32 10)
  %368 = tail call ptr @buchar_string_from_literal(ptr nonnull @.str.lit.486, i64 5)
  %369 = ptrtoint ptr %368 to i64
  store i64 3, ptr @__bucle.src.11.tuple_value, align 16
  store i64 %369, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.11.tuple_value, i64 8), align 8
  store i64 0, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.11.tuple_value, i64 16), align 16
  store i64 9, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.11.tuple_value, i64 24), align 8
  store i64 0, ptr @__bucle.src.12.tuple_number, align 8
  store i64 3, ptr @__bucle.src.13.tuple_payload, align 16
  store i64 %369, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.13.tuple_payload, i64 8), align 8
  store i64 0, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.13.tuple_payload, i64 16), align 16
  %hdr.i.i.i563 = getelementptr i8, ptr %368, i64 -16
  %rc.i.i.i564 = load i64, ptr %hdr.i.i.i563, align 4
  %370 = add i64 %rc.i.i.i564, 1
  store i64 %370, ptr %hdr.i.i.i563, align 4
  store i64 9, ptr @__bucle.src.12.tuple_number, align 8
  tail call void @buchar_variant_print_noeol(ptr nonnull @__bucle.src.13.tuple_payload)
  %putchar.i566 = tail call i32 @putchar(i32 32)
  %371 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.172, i64 noundef 9) #46
  %putchar.i567 = tail call i32 @putchar(i32 10)
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(96) @__bucle.src.6.values, i8 0, i64 96, i1 false)
  store i64 1, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.6.values, i64 8), align 8
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) getelementptr inbounds nuw (i8, ptr @__bucle.src.6.values, i64 32), i8 0, i64 16, i1 false)
  store i64 1, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.6.values, i64 24), align 8
  store double 2.500000e+00, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.6.values, i64 32), align 16
  store i64 2, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.6.values, i64 48), align 16
  store <2 x double> <double 3.000000e+00, double 4.000000e+00>, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.6.values, i64 56), align 8
  %372 = tail call ptr @buchar_string_from_literal(ptr nonnull @.str.lit.581, i64 5)
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) getelementptr inbounds nuw (i8, ptr @__bucle.src.6.values, i64 80), i8 0, i64 16, i1 false)
  store i64 3, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.6.values, i64 72), align 8
  store ptr %372, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.6.values, i64 80), align 16
  tail call void @buchar_variant_print_noeol(ptr nonnull @__bucle.src.6.values)
  %putchar.i568 = tail call i32 @putchar(i32 32)
  tail call void @buchar_variant_print_noeol(ptr nonnull getelementptr inbounds nuw (i8, ptr @__bucle.src.6.values, i64 24))
  %putchar.i569 = tail call i32 @putchar(i32 32)
  tail call void @buchar_variant_print_noeol(ptr nonnull getelementptr inbounds nuw (i8, ptr @__bucle.src.6.values, i64 48))
  %putchar.i570 = tail call i32 @putchar(i32 32)
  tail call void @buchar_variant_print_noeol(ptr nonnull getelementptr inbounds nuw (i8, ptr @__bucle.src.6.values, i64 72))
  %putchar.i571 = tail call i32 @putchar(i32 10)
  %373 = tail call ptr @buchar_string_from_literal(ptr nonnull @.str.7.101, i64 4)
  %374 = tail call ptr @buchar_list_new(i64 24)
  %375 = getelementptr inbounds nuw i8, ptr %374, i64 32
  store ptr @__arc_elem_witness_tagged_union_int_float_complex_string, ptr %375, align 8, !tbaa !60
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %0, i8 0, i64 24, i1 false)
  %.8..8..8..sroa_idx1166 = getelementptr inbounds nuw i8, ptr %0, i64 8
  store i64 1, ptr %.8..8..8..sroa_idx1166, align 8
  %376 = getelementptr inbounds nuw i8, ptr %374, i64 8
  %377 = load i64, ptr %376, align 8, !tbaa !63
  %378 = add i64 %377, 1
  %379 = getelementptr inbounds nuw i8, ptr %374, i64 16
  %380 = load i64, ptr %379, align 8, !tbaa !64
  %381 = icmp slt i64 %380, %378
  br i1 %381, label %382, label %383

382:                                              ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit565
  tail call fastcc void @list_grow(ptr noundef nonnull %374, i64 noundef %378) #47
  br label %383

383:                                              ; preds = %382, %__arc_elem_witness_tagged_union_int_float_complex_string.exit565
  %384 = load ptr, ptr %374, align 8, !tbaa !65
  %385 = getelementptr inbounds nuw i8, ptr %374, i64 24
  %386 = load i64, ptr %385, align 8, !tbaa !66
  %387 = mul i64 %386, %377
  %388 = getelementptr inbounds i8, ptr %384, i64 %387
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %388, ptr nonnull readonly align 8 %0, i64 %386, i1 false)
  %389 = load ptr, ptr %375, align 8, !tbaa !60
  %.not.i.i = icmp eq ptr %389, null
  br i1 %.not.i.i, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit588, label %do.i.i

do.i.i:                                           ; preds = %383
  tail call void %389(i64 0, ptr %388) #46
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit588

__arc_elem_witness_tagged_union_int_float_complex_string.exit588: ; preds = %do.i.i, %383
  store i64 %378, ptr %376, align 8, !tbaa !63
  %.16..sroa_idx1165 = getelementptr inbounds nuw i8, ptr %1, i64 16
  store i64 0, ptr %.16..sroa_idx1165, align 8
  store i64 1, ptr %1, align 8
  %.8..8..8..sroa_idx1164 = getelementptr inbounds nuw i8, ptr %1, i64 8
  store double 2.500000e+00, ptr %.8..8..8..sroa_idx1164, align 8
  %390 = add i64 %377, 2
  %391 = load i64, ptr %379, align 8, !tbaa !64
  %392 = icmp slt i64 %391, %390
  br i1 %392, label %393, label %394

393:                                              ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit588
  tail call fastcc void @list_grow(ptr noundef nonnull %374, i64 noundef %390) #47
  br label %394

394:                                              ; preds = %393, %__arc_elem_witness_tagged_union_int_float_complex_string.exit588
  %395 = load ptr, ptr %374, align 8, !tbaa !65
  %396 = load i64, ptr %385, align 8, !tbaa !66
  %397 = mul i64 %396, %378
  %398 = getelementptr inbounds i8, ptr %395, i64 %397
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %398, ptr nonnull readonly align 8 %1, i64 %396, i1 false)
  %399 = load ptr, ptr %375, align 8, !tbaa !60
  %.not.i.i589 = icmp eq ptr %399, null
  br i1 %.not.i.i589, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit608, label %do.i.i590

do.i.i590:                                        ; preds = %394
  tail call void %399(i64 0, ptr %398) #46
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit608

__arc_elem_witness_tagged_union_int_float_complex_string.exit608: ; preds = %do.i.i590, %394
  store i64 %390, ptr %376, align 8, !tbaa !63
  store i64 2, ptr %2, align 8
  %.8..8..8..sroa_idx1163 = getelementptr inbounds nuw i8, ptr %2, i64 8
  store <2 x double> <double 3.000000e+00, double 4.000000e+00>, ptr %.8..8..8..sroa_idx1163, align 8
  %400 = add i64 %377, 3
  %401 = load i64, ptr %379, align 8, !tbaa !64
  %402 = icmp slt i64 %401, %400
  br i1 %402, label %403, label %404

403:                                              ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit608
  tail call fastcc void @list_grow(ptr noundef nonnull %374, i64 noundef %400) #47
  br label %404

404:                                              ; preds = %403, %__arc_elem_witness_tagged_union_int_float_complex_string.exit608
  %405 = load ptr, ptr %374, align 8, !tbaa !65
  %406 = load i64, ptr %385, align 8, !tbaa !66
  %407 = mul i64 %406, %390
  %408 = getelementptr inbounds i8, ptr %405, i64 %407
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %408, ptr nonnull readonly align 8 %2, i64 %406, i1 false)
  %409 = load ptr, ptr %375, align 8, !tbaa !60
  %.not.i.i609 = icmp eq ptr %409, null
  br i1 %.not.i.i609, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit628, label %do.i.i610

do.i.i610:                                        ; preds = %404
  tail call void %409(i64 0, ptr %408) #46
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit628

__arc_elem_witness_tagged_union_int_float_complex_string.exit628: ; preds = %do.i.i610, %404
  store i64 %400, ptr %376, align 8, !tbaa !63
  %.16..sroa_idx1162 = getelementptr inbounds nuw i8, ptr %3, i64 16
  store i64 0, ptr %.16..sroa_idx1162, align 8
  store i64 3, ptr %3, align 8
  %.8..8..8..sroa_idx1161 = getelementptr inbounds nuw i8, ptr %3, i64 8
  store ptr %373, ptr %.8..8..8..sroa_idx1161, align 8
  %410 = add i64 %377, 4
  %411 = load i64, ptr %379, align 8, !tbaa !64
  %412 = icmp slt i64 %411, %410
  br i1 %412, label %413, label %414

413:                                              ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit628
  tail call fastcc void @list_grow(ptr noundef nonnull %374, i64 noundef %410) #47
  br label %414

414:                                              ; preds = %413, %__arc_elem_witness_tagged_union_int_float_complex_string.exit628
  %415 = load ptr, ptr %374, align 8, !tbaa !65
  %416 = load i64, ptr %385, align 8, !tbaa !66
  %417 = mul i64 %416, %400
  %418 = getelementptr inbounds i8, ptr %415, i64 %417
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %418, ptr nonnull readonly align 8 %3, i64 %416, i1 false)
  %419 = load ptr, ptr %375, align 8, !tbaa !60
  %.not.i.i629 = icmp eq ptr %419, null
  br i1 %.not.i.i629, label %do_release.i.i.i632, label %do.i.i630

do.i.i630:                                        ; preds = %414
  tail call void %419(i64 0, ptr %418) #46
  br label %do_release.i.i.i632

do_release.i.i.i632:                              ; preds = %414, %do.i.i630
  store i64 %410, ptr %376, align 8, !tbaa !63
  %hdr.i.i4.i633 = getelementptr i8, ptr %373, i64 -16
  %rc.i.i5.i634 = load i64, ptr %hdr.i.i4.i633, align 4
  %rc1.i.i.i635 = add i64 %rc.i.i5.i634, -1
  store i64 %rc1.i.i.i635, ptr %hdr.i.i4.i633, align 4
  %420 = icmp eq i64 %rc1.i.i.i635, 0
  br i1 %420, label %do_free.i.i.i636, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit648

do_free.i.i.i636:                                 ; preds = %do_release.i.i.i632
  %tidp.i.i.i637 = getelementptr i8, ptr %373, i64 -8
  %tid.i.i.i638 = load i32, ptr %tidp.i.i.i637, align 4
  %421 = add i32 %tid.i.i.i638, -1
  %422 = icmp ult i32 %421, 63
  br i1 %422, label %lookup_desc.i.i.i640, label %skip_dtor.i.i.i639

lookup_desc.i.i.i640:                             ; preds = %do_free.i.i.i636
  %idx.i.i.i641 = zext nneg i32 %tid.i.i.i638 to i64
  %slot.i.i.i642 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i641
  %desc.i.i.i643 = load ptr, ptr %slot.i.i.i642, align 8
  %423 = icmp eq ptr %desc.i.i.i643, null
  br i1 %423, label %skip_dtor.i.i.i639, label %read_dtor.i.i.i644

read_dtor.i.i.i644:                               ; preds = %lookup_desc.i.i.i640
  %dtorp.i.i.i645 = getelementptr inbounds nuw i8, ptr %desc.i.i.i643, i64 16
  %dtor.i.i.i646 = load ptr, ptr %dtorp.i.i.i645, align 8
  %424 = icmp eq ptr %dtor.i.i.i646, null
  br i1 %424, label %skip_dtor.i.i.i639, label %call_dtor.i.i.i647

call_dtor.i.i.i647:                               ; preds = %read_dtor.i.i.i644
  tail call void %dtor.i.i.i646(ptr nonnull %373) #46
  br label %skip_dtor.i.i.i639

skip_dtor.i.i.i639:                               ; preds = %call_dtor.i.i.i647, %read_dtor.i.i.i644, %lookup_desc.i.i.i640, %do_free.i.i.i636
  tail call void @bucle_pool_free(ptr %hdr.i.i4.i633)
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit648

__arc_elem_witness_tagged_union_int_float_complex_string.exit648: ; preds = %do_release.i.i.i632, %skip_dtor.i.i.i639
  store ptr %374, ptr @__bucle.src.5.items, align 8
  %425 = tail call ptr @buchar_string_from_literal(ptr nonnull @.str.7.101, i64 4)
  store i64 0, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.6.target, i64 16), align 16
  store i64 3, ptr @__bucle.src.6.target, align 16
  store ptr %425, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.6.target, i64 8), align 8
  %426 = load ptr, ptr @__bucle.src.5.items, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %4, ptr noundef nonnull align 16 dereferenceable(24) @__bucle.src.6.target, i64 24, i1 false)
  %427 = load i64, ptr %4, align 8, !tbaa !49
  %428 = icmp eq i64 %427, 3
  br i1 %428, label %429, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit652

429:                                              ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit648
  %430 = getelementptr inbounds nuw i8, ptr %4, i64 8
  %431 = load i64, ptr %430, align 8, !tbaa !51
  %432 = icmp eq i64 %431, 0
  br i1 %432, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit669.critedge, label %do_retain.i.i.i649

do_retain.i.i.i649:                               ; preds = %429
  %433 = inttoptr i64 %431 to ptr
  %hdr.i.i.i650 = getelementptr i8, ptr %433, i64 -16
  %rc.i.i.i651 = load i64, ptr %hdr.i.i.i650, align 4
  %434 = add i64 %rc.i.i.i651, 1
  store i64 %434, ptr %hdr.i.i.i650, align 4
  call void @buchar_list_remove_variant(ptr %426, ptr nonnull %4)
  %rc.i.i5.i655 = load i64, ptr %hdr.i.i.i650, align 4
  %rc1.i.i.i656 = add i64 %rc.i.i5.i655, -1
  store i64 %rc1.i.i.i656, ptr %hdr.i.i.i650, align 4
  %435 = icmp eq i64 %rc1.i.i.i656, 0
  br i1 %435, label %do_free.i.i.i657, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit669

__arc_elem_witness_tagged_union_int_float_complex_string.exit652: ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit648
  call void @buchar_list_remove_variant(ptr %426, ptr nonnull %4)
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit669

do_free.i.i.i657:                                 ; preds = %do_retain.i.i.i649
  %tidp.i.i.i658 = getelementptr i8, ptr %433, i64 -8
  %tid.i.i.i659 = load i32, ptr %tidp.i.i.i658, align 4
  %436 = add i32 %tid.i.i.i659, -1
  %437 = icmp ult i32 %436, 63
  br i1 %437, label %lookup_desc.i.i.i661, label %skip_dtor.i.i.i660

lookup_desc.i.i.i661:                             ; preds = %do_free.i.i.i657
  %idx.i.i.i662 = zext nneg i32 %tid.i.i.i659 to i64
  %slot.i.i.i663 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i662
  %desc.i.i.i664 = load ptr, ptr %slot.i.i.i663, align 8
  %438 = icmp eq ptr %desc.i.i.i664, null
  br i1 %438, label %skip_dtor.i.i.i660, label %read_dtor.i.i.i665

read_dtor.i.i.i665:                               ; preds = %lookup_desc.i.i.i661
  %dtorp.i.i.i666 = getelementptr inbounds nuw i8, ptr %desc.i.i.i664, i64 16
  %dtor.i.i.i667 = load ptr, ptr %dtorp.i.i.i666, align 8
  %439 = icmp eq ptr %dtor.i.i.i667, null
  br i1 %439, label %skip_dtor.i.i.i660, label %call_dtor.i.i.i668

call_dtor.i.i.i668:                               ; preds = %read_dtor.i.i.i665
  tail call void %dtor.i.i.i667(ptr nonnull %433) #46
  br label %skip_dtor.i.i.i660

skip_dtor.i.i.i660:                               ; preds = %call_dtor.i.i.i668, %read_dtor.i.i.i665, %lookup_desc.i.i.i661, %do_free.i.i.i657
  tail call void @bucle_pool_free(ptr %hdr.i.i.i650)
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit669

__arc_elem_witness_tagged_union_int_float_complex_string.exit669.critedge: ; preds = %429
  call void @buchar_list_remove_variant(ptr %426, ptr nonnull %4)
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit669

__arc_elem_witness_tagged_union_int_float_complex_string.exit669: ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit669.critedge, %__arc_elem_witness_tagged_union_int_float_complex_string.exit652, %do_retain.i.i.i649, %skip_dtor.i.i.i660
  %440 = tail call ptr @buchar_string_from_literal(ptr nonnull @.str.lit.672, i64 4)
  %441 = load ptr, ptr @__bucle.src.5.items, align 8
  %.16..sroa_idx = getelementptr inbounds nuw i8, ptr %5, i64 16
  store i64 0, ptr %.16..sroa_idx, align 8
  store i64 3, ptr %5, align 8
  %.8..8..8..sroa_idx = getelementptr inbounds nuw i8, ptr %5, i64 8
  store ptr %440, ptr %.8..8..8..sroa_idx, align 8
  %442 = getelementptr inbounds nuw i8, ptr %441, i64 8
  %443 = load i64, ptr %442, align 8, !tbaa !63
  %444 = add i64 %443, 1
  %445 = getelementptr inbounds nuw i8, ptr %441, i64 16
  %446 = load i64, ptr %445, align 8, !tbaa !64
  %447 = icmp slt i64 %446, %444
  br i1 %447, label %448, label %449

448:                                              ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit669
  tail call fastcc void @list_grow(ptr noundef nonnull %441, i64 noundef %444) #47
  br label %449

449:                                              ; preds = %448, %__arc_elem_witness_tagged_union_int_float_complex_string.exit669
  %450 = load ptr, ptr %441, align 8, !tbaa !65
  %451 = getelementptr inbounds nuw i8, ptr %441, i64 24
  %452 = load i64, ptr %451, align 8, !tbaa !66
  %453 = mul i64 %452, %443
  %454 = getelementptr inbounds i8, ptr %450, i64 %453
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %454, ptr nonnull readonly align 8 %5, i64 %452, i1 false)
  %455 = getelementptr inbounds nuw i8, ptr %441, i64 32
  %456 = load ptr, ptr %455, align 8, !tbaa !60
  %.not.i.i670 = icmp eq ptr %456, null
  br i1 %.not.i.i670, label %do_release.i.i.i673, label %do.i.i671

do.i.i671:                                        ; preds = %449
  tail call void %456(i64 0, ptr %454) #46
  br label %do_release.i.i.i673

do_release.i.i.i673:                              ; preds = %449, %do.i.i671
  store i64 %444, ptr %442, align 8, !tbaa !63
  %hdr.i.i4.i674 = getelementptr i8, ptr %440, i64 -16
  %rc.i.i5.i675 = load i64, ptr %hdr.i.i4.i674, align 4
  %rc1.i.i.i676 = add i64 %rc.i.i5.i675, -1
  store i64 %rc1.i.i.i676, ptr %hdr.i.i4.i674, align 4
  %457 = icmp eq i64 %rc1.i.i.i676, 0
  br i1 %457, label %do_free.i.i.i677, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit689

do_free.i.i.i677:                                 ; preds = %do_release.i.i.i673
  %tidp.i.i.i678 = getelementptr i8, ptr %440, i64 -8
  %tid.i.i.i679 = load i32, ptr %tidp.i.i.i678, align 4
  %458 = add i32 %tid.i.i.i679, -1
  %459 = icmp ult i32 %458, 63
  br i1 %459, label %lookup_desc.i.i.i681, label %skip_dtor.i.i.i680

lookup_desc.i.i.i681:                             ; preds = %do_free.i.i.i677
  %idx.i.i.i682 = zext nneg i32 %tid.i.i.i679 to i64
  %slot.i.i.i683 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i682
  %desc.i.i.i684 = load ptr, ptr %slot.i.i.i683, align 8
  %460 = icmp eq ptr %desc.i.i.i684, null
  br i1 %460, label %skip_dtor.i.i.i680, label %read_dtor.i.i.i685

read_dtor.i.i.i685:                               ; preds = %lookup_desc.i.i.i681
  %dtorp.i.i.i686 = getelementptr inbounds nuw i8, ptr %desc.i.i.i684, i64 16
  %dtor.i.i.i687 = load ptr, ptr %dtorp.i.i.i686, align 8
  %461 = icmp eq ptr %dtor.i.i.i687, null
  br i1 %461, label %skip_dtor.i.i.i680, label %call_dtor.i.i.i688

call_dtor.i.i.i688:                               ; preds = %read_dtor.i.i.i685
  tail call void %dtor.i.i.i687(ptr nonnull %440) #46
  br label %skip_dtor.i.i.i680

skip_dtor.i.i.i680:                               ; preds = %call_dtor.i.i.i688, %read_dtor.i.i.i685, %lookup_desc.i.i.i681, %do_free.i.i.i677
  tail call void @bucle_pool_free(ptr %hdr.i.i4.i674)
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit689

__arc_elem_witness_tagged_union_int_float_complex_string.exit689: ; preds = %do_release.i.i.i673, %skip_dtor.i.i.i680
  %462 = load ptr, ptr @__bucle.src.5.items, align 8
  %463 = getelementptr inbounds nuw i8, ptr %462, i64 8
  %464 = load i64, ptr %463, align 8, !tbaa !63
  %465 = icmp sgt i64 %464, 0
  br i1 %465, label %buchar_list_addr.exit, label %466

466:                                              ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit689
  tail call fastcc void @buchar_list_oob(i64 noundef 0, i64 noundef %464)
  unreachable

buchar_list_addr.exit:                            ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit689
  %467 = load ptr, ptr %462, align 8, !tbaa !65
  %.not1049 = icmp eq i64 %464, 1
  br i1 %.not1049, label %468, label %buchar_list_addr.exit690

468:                                              ; preds = %buchar_list_addr.exit
  tail call fastcc void @buchar_list_oob(i64 noundef 1, i64 noundef 1)
  unreachable

buchar_list_addr.exit690:                         ; preds = %buchar_list_addr.exit
  %469 = getelementptr inbounds nuw i8, ptr %462, i64 24
  %470 = load i64, ptr %469, align 8, !tbaa !66
  %471 = getelementptr inbounds i8, ptr %467, i64 %470
  %472 = icmp samesign ugt i64 %464, 2
  br i1 %472, label %buchar_list_addr.exit691, label %473

473:                                              ; preds = %buchar_list_addr.exit690
  tail call fastcc void @buchar_list_oob(i64 noundef 2, i64 noundef 2)
  unreachable

buchar_list_addr.exit691:                         ; preds = %buchar_list_addr.exit690
  %.not1050 = icmp eq i64 %464, 3
  br i1 %.not1050, label %474, label %buchar_list_addr.exit692

474:                                              ; preds = %buchar_list_addr.exit691
  tail call fastcc void @buchar_list_oob(i64 noundef 3, i64 noundef 3)
  unreachable

buchar_list_addr.exit692:                         ; preds = %buchar_list_addr.exit691
  %475 = shl i64 %470, 1
  %476 = getelementptr inbounds i8, ptr %467, i64 %475
  %477 = mul i64 %470, 3
  %478 = getelementptr inbounds i8, ptr %467, i64 %477
  %479 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.172, i64 noundef %464) #46
  %putchar.i693 = tail call i32 @putchar(i32 32)
  tail call void @buchar_variant_print_noeol(ptr %467)
  %putchar.i694 = tail call i32 @putchar(i32 32)
  tail call void @buchar_variant_print_noeol(ptr %471)
  %putchar.i695 = tail call i32 @putchar(i32 32)
  tail call void @buchar_variant_print_noeol(ptr %476)
  %putchar.i696 = tail call i32 @putchar(i32 32)
  tail call void @buchar_variant_print_noeol(ptr %478)
  %putchar.i697 = tail call i32 @putchar(i32 10)
  %480 = load i64, ptr @__bucle.src.13.default_value, align 16, !tbaa !49
  %481 = icmp eq i64 %480, 3
  br i1 %481, label %482, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit714

482:                                              ; preds = %buchar_list_addr.exit692
  %483 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.13.default_value, i64 8), align 8, !tbaa !51
  %484 = inttoptr i64 %483 to ptr
  %485 = icmp eq i64 %483, 0
  br i1 %485, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit714, label %do_release.i.i.i698

do_release.i.i.i698:                              ; preds = %482
  %hdr.i.i4.i699 = getelementptr i8, ptr %484, i64 -16
  %rc.i.i5.i700 = load i64, ptr %hdr.i.i4.i699, align 4
  %rc1.i.i.i701 = add i64 %rc.i.i5.i700, -1
  store i64 %rc1.i.i.i701, ptr %hdr.i.i4.i699, align 4
  %486 = icmp eq i64 %rc1.i.i.i701, 0
  br i1 %486, label %do_free.i.i.i702, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit714

do_free.i.i.i702:                                 ; preds = %do_release.i.i.i698
  %tidp.i.i.i703 = getelementptr i8, ptr %484, i64 -8
  %tid.i.i.i704 = load i32, ptr %tidp.i.i.i703, align 4
  %487 = add i32 %tid.i.i.i704, -1
  %488 = icmp ult i32 %487, 63
  br i1 %488, label %lookup_desc.i.i.i706, label %skip_dtor.i.i.i705

lookup_desc.i.i.i706:                             ; preds = %do_free.i.i.i702
  %idx.i.i.i707 = zext nneg i32 %tid.i.i.i704 to i64
  %slot.i.i.i708 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i707
  %desc.i.i.i709 = load ptr, ptr %slot.i.i.i708, align 8
  %489 = icmp eq ptr %desc.i.i.i709, null
  br i1 %489, label %skip_dtor.i.i.i705, label %read_dtor.i.i.i710

read_dtor.i.i.i710:                               ; preds = %lookup_desc.i.i.i706
  %dtorp.i.i.i711 = getelementptr inbounds nuw i8, ptr %desc.i.i.i709, i64 16
  %dtor.i.i.i712 = load ptr, ptr %dtorp.i.i.i711, align 8
  %490 = icmp eq ptr %dtor.i.i.i712, null
  br i1 %490, label %skip_dtor.i.i.i705, label %call_dtor.i.i.i713

call_dtor.i.i.i713:                               ; preds = %read_dtor.i.i.i710
  tail call void %dtor.i.i.i712(ptr nonnull %484) #46
  br label %skip_dtor.i.i.i705

skip_dtor.i.i.i705:                               ; preds = %call_dtor.i.i.i713, %read_dtor.i.i.i710, %lookup_desc.i.i.i706, %do_free.i.i.i702
  tail call void @bucle_pool_free(ptr %hdr.i.i4.i699)
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit714

__arc_elem_witness_tagged_union_int_float_complex_string.exit714: ; preds = %buchar_list_addr.exit692, %482, %do_release.i.i.i698, %skip_dtor.i.i.i705
  %491 = load i64, ptr @__bucle.src.5.value, align 16, !tbaa !49
  %492 = icmp eq i64 %491, 3
  br i1 %492, label %493, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit731

493:                                              ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit714
  %494 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.5.value, i64 8), align 8, !tbaa !51
  %495 = inttoptr i64 %494 to ptr
  %496 = icmp eq i64 %494, 0
  br i1 %496, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit731, label %do_release.i.i.i715

do_release.i.i.i715:                              ; preds = %493
  %hdr.i.i4.i716 = getelementptr i8, ptr %495, i64 -16
  %rc.i.i5.i717 = load i64, ptr %hdr.i.i4.i716, align 4
  %rc1.i.i.i718 = add i64 %rc.i.i5.i717, -1
  store i64 %rc1.i.i.i718, ptr %hdr.i.i4.i716, align 4
  %497 = icmp eq i64 %rc1.i.i.i718, 0
  br i1 %497, label %do_free.i.i.i719, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit731

do_free.i.i.i719:                                 ; preds = %do_release.i.i.i715
  %tidp.i.i.i720 = getelementptr i8, ptr %495, i64 -8
  %tid.i.i.i721 = load i32, ptr %tidp.i.i.i720, align 4
  %498 = add i32 %tid.i.i.i721, -1
  %499 = icmp ult i32 %498, 63
  br i1 %499, label %lookup_desc.i.i.i723, label %skip_dtor.i.i.i722

lookup_desc.i.i.i723:                             ; preds = %do_free.i.i.i719
  %idx.i.i.i724 = zext nneg i32 %tid.i.i.i721 to i64
  %slot.i.i.i725 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i724
  %desc.i.i.i726 = load ptr, ptr %slot.i.i.i725, align 8
  %500 = icmp eq ptr %desc.i.i.i726, null
  br i1 %500, label %skip_dtor.i.i.i722, label %read_dtor.i.i.i727

read_dtor.i.i.i727:                               ; preds = %lookup_desc.i.i.i723
  %dtorp.i.i.i728 = getelementptr inbounds nuw i8, ptr %desc.i.i.i726, i64 16
  %dtor.i.i.i729 = load ptr, ptr %dtorp.i.i.i728, align 8
  %501 = icmp eq ptr %dtor.i.i.i729, null
  br i1 %501, label %skip_dtor.i.i.i722, label %call_dtor.i.i.i730

call_dtor.i.i.i730:                               ; preds = %read_dtor.i.i.i727
  tail call void %dtor.i.i.i729(ptr nonnull %495) #46
  br label %skip_dtor.i.i.i722

skip_dtor.i.i.i722:                               ; preds = %call_dtor.i.i.i730, %read_dtor.i.i.i727, %lookup_desc.i.i.i723, %do_free.i.i.i719
  tail call void @bucle_pool_free(ptr %hdr.i.i4.i716)
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit731

__arc_elem_witness_tagged_union_int_float_complex_string.exit731: ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit714, %493, %do_release.i.i.i715, %skip_dtor.i.i.i722
  %502 = load i64, ptr @__bucle.src.9.int_value, align 16, !tbaa !49
  %503 = icmp eq i64 %502, 3
  br i1 %503, label %504, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit748

504:                                              ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit731
  %505 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.9.int_value, i64 8), align 8, !tbaa !51
  %506 = inttoptr i64 %505 to ptr
  %507 = icmp eq i64 %505, 0
  br i1 %507, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit748, label %do_release.i.i.i732

do_release.i.i.i732:                              ; preds = %504
  %hdr.i.i4.i733 = getelementptr i8, ptr %506, i64 -16
  %rc.i.i5.i734 = load i64, ptr %hdr.i.i4.i733, align 4
  %rc1.i.i.i735 = add i64 %rc.i.i5.i734, -1
  store i64 %rc1.i.i.i735, ptr %hdr.i.i4.i733, align 4
  %508 = icmp eq i64 %rc1.i.i.i735, 0
  br i1 %508, label %do_free.i.i.i736, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit748

do_free.i.i.i736:                                 ; preds = %do_release.i.i.i732
  %tidp.i.i.i737 = getelementptr i8, ptr %506, i64 -8
  %tid.i.i.i738 = load i32, ptr %tidp.i.i.i737, align 4
  %509 = add i32 %tid.i.i.i738, -1
  %510 = icmp ult i32 %509, 63
  br i1 %510, label %lookup_desc.i.i.i740, label %skip_dtor.i.i.i739

lookup_desc.i.i.i740:                             ; preds = %do_free.i.i.i736
  %idx.i.i.i741 = zext nneg i32 %tid.i.i.i738 to i64
  %slot.i.i.i742 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i741
  %desc.i.i.i743 = load ptr, ptr %slot.i.i.i742, align 8
  %511 = icmp eq ptr %desc.i.i.i743, null
  br i1 %511, label %skip_dtor.i.i.i739, label %read_dtor.i.i.i744

read_dtor.i.i.i744:                               ; preds = %lookup_desc.i.i.i740
  %dtorp.i.i.i745 = getelementptr inbounds nuw i8, ptr %desc.i.i.i743, i64 16
  %dtor.i.i.i746 = load ptr, ptr %dtorp.i.i.i745, align 8
  %512 = icmp eq ptr %dtor.i.i.i746, null
  br i1 %512, label %skip_dtor.i.i.i739, label %call_dtor.i.i.i747

call_dtor.i.i.i747:                               ; preds = %read_dtor.i.i.i744
  tail call void %dtor.i.i.i746(ptr nonnull %506) #46
  br label %skip_dtor.i.i.i739

skip_dtor.i.i.i739:                               ; preds = %call_dtor.i.i.i747, %read_dtor.i.i.i744, %lookup_desc.i.i.i740, %do_free.i.i.i736
  tail call void @bucle_pool_free(ptr %hdr.i.i4.i733)
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit748

__arc_elem_witness_tagged_union_int_float_complex_string.exit748: ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit731, %504, %do_release.i.i.i732, %skip_dtor.i.i.i739
  %513 = load i64, ptr @__bucle.src.11.float_value, align 16, !tbaa !49
  %514 = icmp eq i64 %513, 3
  br i1 %514, label %515, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit765

515:                                              ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit748
  %516 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.11.float_value, i64 8), align 8, !tbaa !51
  %517 = inttoptr i64 %516 to ptr
  %518 = icmp eq i64 %516, 0
  br i1 %518, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit765, label %do_release.i.i.i749

do_release.i.i.i749:                              ; preds = %515
  %hdr.i.i4.i750 = getelementptr i8, ptr %517, i64 -16
  %rc.i.i5.i751 = load i64, ptr %hdr.i.i4.i750, align 4
  %rc1.i.i.i752 = add i64 %rc.i.i5.i751, -1
  store i64 %rc1.i.i.i752, ptr %hdr.i.i4.i750, align 4
  %519 = icmp eq i64 %rc1.i.i.i752, 0
  br i1 %519, label %do_free.i.i.i753, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit765

do_free.i.i.i753:                                 ; preds = %do_release.i.i.i749
  %tidp.i.i.i754 = getelementptr i8, ptr %517, i64 -8
  %tid.i.i.i755 = load i32, ptr %tidp.i.i.i754, align 4
  %520 = add i32 %tid.i.i.i755, -1
  %521 = icmp ult i32 %520, 63
  br i1 %521, label %lookup_desc.i.i.i757, label %skip_dtor.i.i.i756

lookup_desc.i.i.i757:                             ; preds = %do_free.i.i.i753
  %idx.i.i.i758 = zext nneg i32 %tid.i.i.i755 to i64
  %slot.i.i.i759 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i758
  %desc.i.i.i760 = load ptr, ptr %slot.i.i.i759, align 8
  %522 = icmp eq ptr %desc.i.i.i760, null
  br i1 %522, label %skip_dtor.i.i.i756, label %read_dtor.i.i.i761

read_dtor.i.i.i761:                               ; preds = %lookup_desc.i.i.i757
  %dtorp.i.i.i762 = getelementptr inbounds nuw i8, ptr %desc.i.i.i760, i64 16
  %dtor.i.i.i763 = load ptr, ptr %dtorp.i.i.i762, align 8
  %523 = icmp eq ptr %dtor.i.i.i763, null
  br i1 %523, label %skip_dtor.i.i.i756, label %call_dtor.i.i.i764

call_dtor.i.i.i764:                               ; preds = %read_dtor.i.i.i761
  tail call void %dtor.i.i.i763(ptr nonnull %517) #46
  br label %skip_dtor.i.i.i756

skip_dtor.i.i.i756:                               ; preds = %call_dtor.i.i.i764, %read_dtor.i.i.i761, %lookup_desc.i.i.i757, %do_free.i.i.i753
  tail call void @bucle_pool_free(ptr %hdr.i.i4.i750)
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit765

__arc_elem_witness_tagged_union_int_float_complex_string.exit765: ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit748, %515, %do_release.i.i.i749, %skip_dtor.i.i.i756
  %524 = load i64, ptr @__bucle.src.13.complex_value, align 16, !tbaa !49
  %525 = icmp eq i64 %524, 3
  br i1 %525, label %526, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit782

526:                                              ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit765
  %527 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.13.complex_value, i64 8), align 8, !tbaa !51
  %528 = inttoptr i64 %527 to ptr
  %529 = icmp eq i64 %527, 0
  br i1 %529, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit782, label %do_release.i.i.i766

do_release.i.i.i766:                              ; preds = %526
  %hdr.i.i4.i767 = getelementptr i8, ptr %528, i64 -16
  %rc.i.i5.i768 = load i64, ptr %hdr.i.i4.i767, align 4
  %rc1.i.i.i769 = add i64 %rc.i.i5.i768, -1
  store i64 %rc1.i.i.i769, ptr %hdr.i.i4.i767, align 4
  %530 = icmp eq i64 %rc1.i.i.i769, 0
  br i1 %530, label %do_free.i.i.i770, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit782

do_free.i.i.i770:                                 ; preds = %do_release.i.i.i766
  %tidp.i.i.i771 = getelementptr i8, ptr %528, i64 -8
  %tid.i.i.i772 = load i32, ptr %tidp.i.i.i771, align 4
  %531 = add i32 %tid.i.i.i772, -1
  %532 = icmp ult i32 %531, 63
  br i1 %532, label %lookup_desc.i.i.i774, label %skip_dtor.i.i.i773

lookup_desc.i.i.i774:                             ; preds = %do_free.i.i.i770
  %idx.i.i.i775 = zext nneg i32 %tid.i.i.i772 to i64
  %slot.i.i.i776 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i775
  %desc.i.i.i777 = load ptr, ptr %slot.i.i.i776, align 8
  %533 = icmp eq ptr %desc.i.i.i777, null
  br i1 %533, label %skip_dtor.i.i.i773, label %read_dtor.i.i.i778

read_dtor.i.i.i778:                               ; preds = %lookup_desc.i.i.i774
  %dtorp.i.i.i779 = getelementptr inbounds nuw i8, ptr %desc.i.i.i777, i64 16
  %dtor.i.i.i780 = load ptr, ptr %dtorp.i.i.i779, align 8
  %534 = icmp eq ptr %dtor.i.i.i780, null
  br i1 %534, label %skip_dtor.i.i.i773, label %call_dtor.i.i.i781

call_dtor.i.i.i781:                               ; preds = %read_dtor.i.i.i778
  tail call void %dtor.i.i.i780(ptr nonnull %528) #46
  br label %skip_dtor.i.i.i773

skip_dtor.i.i.i773:                               ; preds = %call_dtor.i.i.i781, %read_dtor.i.i.i778, %lookup_desc.i.i.i774, %do_free.i.i.i770
  tail call void @bucle_pool_free(ptr %hdr.i.i4.i767)
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit782

__arc_elem_witness_tagged_union_int_float_complex_string.exit782: ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit765, %526, %do_release.i.i.i766, %skip_dtor.i.i.i773
  %535 = load i64, ptr @__bucle.src.12.string_value, align 16, !tbaa !49
  %536 = icmp eq i64 %535, 3
  br i1 %536, label %537, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit799

537:                                              ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit782
  %538 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.12.string_value, i64 8), align 8, !tbaa !51
  %539 = inttoptr i64 %538 to ptr
  %540 = icmp eq i64 %538, 0
  br i1 %540, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit799, label %do_release.i.i.i783

do_release.i.i.i783:                              ; preds = %537
  %hdr.i.i4.i784 = getelementptr i8, ptr %539, i64 -16
  %rc.i.i5.i785 = load i64, ptr %hdr.i.i4.i784, align 4
  %rc1.i.i.i786 = add i64 %rc.i.i5.i785, -1
  store i64 %rc1.i.i.i786, ptr %hdr.i.i4.i784, align 4
  %541 = icmp eq i64 %rc1.i.i.i786, 0
  br i1 %541, label %do_free.i.i.i787, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit799

do_free.i.i.i787:                                 ; preds = %do_release.i.i.i783
  %tidp.i.i.i788 = getelementptr i8, ptr %539, i64 -8
  %tid.i.i.i789 = load i32, ptr %tidp.i.i.i788, align 4
  %542 = add i32 %tid.i.i.i789, -1
  %543 = icmp ult i32 %542, 63
  br i1 %543, label %lookup_desc.i.i.i791, label %skip_dtor.i.i.i790

lookup_desc.i.i.i791:                             ; preds = %do_free.i.i.i787
  %idx.i.i.i792 = zext nneg i32 %tid.i.i.i789 to i64
  %slot.i.i.i793 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i792
  %desc.i.i.i794 = load ptr, ptr %slot.i.i.i793, align 8
  %544 = icmp eq ptr %desc.i.i.i794, null
  br i1 %544, label %skip_dtor.i.i.i790, label %read_dtor.i.i.i795

read_dtor.i.i.i795:                               ; preds = %lookup_desc.i.i.i791
  %dtorp.i.i.i796 = getelementptr inbounds nuw i8, ptr %desc.i.i.i794, i64 16
  %dtor.i.i.i797 = load ptr, ptr %dtorp.i.i.i796, align 8
  %545 = icmp eq ptr %dtor.i.i.i797, null
  br i1 %545, label %skip_dtor.i.i.i790, label %call_dtor.i.i.i798

call_dtor.i.i.i798:                               ; preds = %read_dtor.i.i.i795
  tail call void %dtor.i.i.i797(ptr nonnull %539) #46
  br label %skip_dtor.i.i.i790

skip_dtor.i.i.i790:                               ; preds = %call_dtor.i.i.i798, %read_dtor.i.i.i795, %lookup_desc.i.i.i791, %do_free.i.i.i787
  tail call void @bucle_pool_free(ptr %hdr.i.i4.i784)
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit799

__arc_elem_witness_tagged_union_int_float_complex_string.exit799: ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit782, %537, %do_release.i.i.i783, %skip_dtor.i.i.i790
  %546 = load i64, ptr @__bucle.src.4.copy, align 16, !tbaa !49
  %547 = icmp eq i64 %546, 3
  br i1 %547, label %548, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit816

548:                                              ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit799
  %549 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.4.copy, i64 8), align 8, !tbaa !51
  %550 = inttoptr i64 %549 to ptr
  %551 = icmp eq i64 %549, 0
  br i1 %551, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit816, label %do_release.i.i.i800

do_release.i.i.i800:                              ; preds = %548
  %hdr.i.i4.i801 = getelementptr i8, ptr %550, i64 -16
  %rc.i.i5.i802 = load i64, ptr %hdr.i.i4.i801, align 4
  %rc1.i.i.i803 = add i64 %rc.i.i5.i802, -1
  store i64 %rc1.i.i.i803, ptr %hdr.i.i4.i801, align 4
  %552 = icmp eq i64 %rc1.i.i.i803, 0
  br i1 %552, label %do_free.i.i.i804, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit816

do_free.i.i.i804:                                 ; preds = %do_release.i.i.i800
  %tidp.i.i.i805 = getelementptr i8, ptr %550, i64 -8
  %tid.i.i.i806 = load i32, ptr %tidp.i.i.i805, align 4
  %553 = add i32 %tid.i.i.i806, -1
  %554 = icmp ult i32 %553, 63
  br i1 %554, label %lookup_desc.i.i.i808, label %skip_dtor.i.i.i807

lookup_desc.i.i.i808:                             ; preds = %do_free.i.i.i804
  %idx.i.i.i809 = zext nneg i32 %tid.i.i.i806 to i64
  %slot.i.i.i810 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i809
  %desc.i.i.i811 = load ptr, ptr %slot.i.i.i810, align 8
  %555 = icmp eq ptr %desc.i.i.i811, null
  br i1 %555, label %skip_dtor.i.i.i807, label %read_dtor.i.i.i812

read_dtor.i.i.i812:                               ; preds = %lookup_desc.i.i.i808
  %dtorp.i.i.i813 = getelementptr inbounds nuw i8, ptr %desc.i.i.i811, i64 16
  %dtor.i.i.i814 = load ptr, ptr %dtorp.i.i.i813, align 8
  %556 = icmp eq ptr %dtor.i.i.i814, null
  br i1 %556, label %skip_dtor.i.i.i807, label %call_dtor.i.i.i815

call_dtor.i.i.i815:                               ; preds = %read_dtor.i.i.i812
  tail call void %dtor.i.i.i814(ptr nonnull %550) #46
  br label %skip_dtor.i.i.i807

skip_dtor.i.i.i807:                               ; preds = %call_dtor.i.i.i815, %read_dtor.i.i.i812, %lookup_desc.i.i.i808, %do_free.i.i.i804
  tail call void @bucle_pool_free(ptr %hdr.i.i4.i801)
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit816

__arc_elem_witness_tagged_union_int_float_complex_string.exit816: ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit799, %548, %do_release.i.i.i800, %skip_dtor.i.i.i807
  %557 = load i64, ptr @__bucle.src.11.transitions, align 16, !tbaa !49
  %558 = icmp eq i64 %557, 3
  br i1 %558, label %559, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit833

559:                                              ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit816
  %560 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.11.transitions, i64 8), align 8, !tbaa !51
  %561 = inttoptr i64 %560 to ptr
  %562 = icmp eq i64 %560, 0
  br i1 %562, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit833, label %do_release.i.i.i817

do_release.i.i.i817:                              ; preds = %559
  %hdr.i.i4.i818 = getelementptr i8, ptr %561, i64 -16
  %rc.i.i5.i819 = load i64, ptr %hdr.i.i4.i818, align 4
  %rc1.i.i.i820 = add i64 %rc.i.i5.i819, -1
  store i64 %rc1.i.i.i820, ptr %hdr.i.i4.i818, align 4
  %563 = icmp eq i64 %rc1.i.i.i820, 0
  br i1 %563, label %do_free.i.i.i821, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit833

do_free.i.i.i821:                                 ; preds = %do_release.i.i.i817
  %tidp.i.i.i822 = getelementptr i8, ptr %561, i64 -8
  %tid.i.i.i823 = load i32, ptr %tidp.i.i.i822, align 4
  %564 = add i32 %tid.i.i.i823, -1
  %565 = icmp ult i32 %564, 63
  br i1 %565, label %lookup_desc.i.i.i825, label %skip_dtor.i.i.i824

lookup_desc.i.i.i825:                             ; preds = %do_free.i.i.i821
  %idx.i.i.i826 = zext nneg i32 %tid.i.i.i823 to i64
  %slot.i.i.i827 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i826
  %desc.i.i.i828 = load ptr, ptr %slot.i.i.i827, align 8
  %566 = icmp eq ptr %desc.i.i.i828, null
  br i1 %566, label %skip_dtor.i.i.i824, label %read_dtor.i.i.i829

read_dtor.i.i.i829:                               ; preds = %lookup_desc.i.i.i825
  %dtorp.i.i.i830 = getelementptr inbounds nuw i8, ptr %desc.i.i.i828, i64 16
  %dtor.i.i.i831 = load ptr, ptr %dtorp.i.i.i830, align 8
  %567 = icmp eq ptr %dtor.i.i.i831, null
  br i1 %567, label %skip_dtor.i.i.i824, label %call_dtor.i.i.i832

call_dtor.i.i.i832:                               ; preds = %read_dtor.i.i.i829
  tail call void %dtor.i.i.i831(ptr nonnull %561) #46
  br label %skip_dtor.i.i.i824

skip_dtor.i.i.i824:                               ; preds = %call_dtor.i.i.i832, %read_dtor.i.i.i829, %lookup_desc.i.i.i825, %do_free.i.i.i821
  tail call void @bucle_pool_free(ptr %hdr.i.i4.i818)
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit833

__arc_elem_witness_tagged_union_int_float_complex_string.exit833: ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit816, %559, %do_release.i.i.i817, %skip_dtor.i.i.i824
  %568 = load i64, ptr @__bucle.src.8.returned, align 16, !tbaa !49
  %569 = icmp eq i64 %568, 3
  br i1 %569, label %570, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit850

570:                                              ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit833
  %571 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.8.returned, i64 8), align 8, !tbaa !51
  %572 = inttoptr i64 %571 to ptr
  %573 = icmp eq i64 %571, 0
  br i1 %573, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit850, label %do_release.i.i.i834

do_release.i.i.i834:                              ; preds = %570
  %hdr.i.i4.i835 = getelementptr i8, ptr %572, i64 -16
  %rc.i.i5.i836 = load i64, ptr %hdr.i.i4.i835, align 4
  %rc1.i.i.i837 = add i64 %rc.i.i5.i836, -1
  store i64 %rc1.i.i.i837, ptr %hdr.i.i4.i835, align 4
  %574 = icmp eq i64 %rc1.i.i.i837, 0
  br i1 %574, label %do_free.i.i.i838, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit850

do_free.i.i.i838:                                 ; preds = %do_release.i.i.i834
  %tidp.i.i.i839 = getelementptr i8, ptr %572, i64 -8
  %tid.i.i.i840 = load i32, ptr %tidp.i.i.i839, align 4
  %575 = add i32 %tid.i.i.i840, -1
  %576 = icmp ult i32 %575, 63
  br i1 %576, label %lookup_desc.i.i.i842, label %skip_dtor.i.i.i841

lookup_desc.i.i.i842:                             ; preds = %do_free.i.i.i838
  %idx.i.i.i843 = zext nneg i32 %tid.i.i.i840 to i64
  %slot.i.i.i844 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i843
  %desc.i.i.i845 = load ptr, ptr %slot.i.i.i844, align 8
  %577 = icmp eq ptr %desc.i.i.i845, null
  br i1 %577, label %skip_dtor.i.i.i841, label %read_dtor.i.i.i846

read_dtor.i.i.i846:                               ; preds = %lookup_desc.i.i.i842
  %dtorp.i.i.i847 = getelementptr inbounds nuw i8, ptr %desc.i.i.i845, i64 16
  %dtor.i.i.i848 = load ptr, ptr %dtorp.i.i.i847, align 8
  %578 = icmp eq ptr %dtor.i.i.i848, null
  br i1 %578, label %skip_dtor.i.i.i841, label %call_dtor.i.i.i849

call_dtor.i.i.i849:                               ; preds = %read_dtor.i.i.i846
  tail call void %dtor.i.i.i848(ptr nonnull %572) #46
  br label %skip_dtor.i.i.i841

skip_dtor.i.i.i841:                               ; preds = %call_dtor.i.i.i849, %read_dtor.i.i.i846, %lookup_desc.i.i.i842, %do_free.i.i.i838
  tail call void @bucle_pool_free(ptr %hdr.i.i4.i835)
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit850

__arc_elem_witness_tagged_union_int_float_complex_string.exit850: ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit833, %570, %do_release.i.i.i834, %skip_dtor.i.i.i841
  %579 = load i64, ptr @__bucle.src.12.record_value, align 16, !tbaa !49
  %580 = icmp eq i64 %579, 3
  br i1 %580, label %581, label %__arc_elem_witness_holder.exit

581:                                              ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit850
  %582 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.12.record_value, i64 8), align 8, !tbaa !51
  %583 = inttoptr i64 %582 to ptr
  %584 = icmp eq i64 %582, 0
  br i1 %584, label %__arc_elem_witness_holder.exit, label %do_release.i.i.i851

do_release.i.i.i851:                              ; preds = %581
  %hdr.i.i.i852 = getelementptr i8, ptr %583, i64 -16
  %rc.i.i.i853 = load i64, ptr %hdr.i.i.i852, align 4
  %rc1.i.i.i854 = add i64 %rc.i.i.i853, -1
  store i64 %rc1.i.i.i854, ptr %hdr.i.i.i852, align 4
  %585 = icmp eq i64 %rc1.i.i.i854, 0
  br i1 %585, label %do_free.i.i.i855, label %__arc_elem_witness_holder.exit

do_free.i.i.i855:                                 ; preds = %do_release.i.i.i851
  %tidp.i.i.i856 = getelementptr i8, ptr %583, i64 -8
  %tid.i.i.i857 = load i32, ptr %tidp.i.i.i856, align 4
  %586 = add i32 %tid.i.i.i857, -1
  %587 = icmp ult i32 %586, 63
  br i1 %587, label %lookup_desc.i.i.i859, label %skip_dtor.i.i.i858

lookup_desc.i.i.i859:                             ; preds = %do_free.i.i.i855
  %idx.i.i.i860 = zext nneg i32 %tid.i.i.i857 to i64
  %slot.i.i.i861 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i860
  %desc.i.i.i862 = load ptr, ptr %slot.i.i.i861, align 8
  %588 = icmp eq ptr %desc.i.i.i862, null
  br i1 %588, label %skip_dtor.i.i.i858, label %read_dtor.i.i.i863

read_dtor.i.i.i863:                               ; preds = %lookup_desc.i.i.i859
  %dtorp.i.i.i864 = getelementptr inbounds nuw i8, ptr %desc.i.i.i862, i64 16
  %dtor.i.i.i865 = load ptr, ptr %dtorp.i.i.i864, align 8
  %589 = icmp eq ptr %dtor.i.i.i865, null
  br i1 %589, label %skip_dtor.i.i.i858, label %call_dtor.i.i.i866

call_dtor.i.i.i866:                               ; preds = %read_dtor.i.i.i863
  tail call void %dtor.i.i.i865(ptr nonnull %583) #46
  br label %skip_dtor.i.i.i858

skip_dtor.i.i.i858:                               ; preds = %call_dtor.i.i.i866, %read_dtor.i.i.i863, %lookup_desc.i.i.i859, %do_free.i.i.i855
  tail call void @bucle_pool_free(ptr %hdr.i.i.i852)
  br label %__arc_elem_witness_holder.exit

__arc_elem_witness_holder.exit:                   ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit850, %581, %do_release.i.i.i851, %skip_dtor.i.i.i858
  %590 = load i64, ptr @__bucle.src.11.tuple_value, align 16, !tbaa !49
  %591 = icmp eq i64 %590, 3
  br i1 %591, label %592, label %__arc_elem_witness_tuple_tagged_union_int_float_complex_string_int.exit

592:                                              ; preds = %__arc_elem_witness_holder.exit
  %593 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.11.tuple_value, i64 8), align 8, !tbaa !51
  %594 = inttoptr i64 %593 to ptr
  %595 = icmp eq i64 %593, 0
  br i1 %595, label %__arc_elem_witness_tuple_tagged_union_int_float_complex_string_int.exit, label %do_release.i.i.i867

do_release.i.i.i867:                              ; preds = %592
  %hdr.i.i.i868 = getelementptr i8, ptr %594, i64 -16
  %rc.i.i.i869 = load i64, ptr %hdr.i.i.i868, align 4
  %rc1.i.i.i870 = add i64 %rc.i.i.i869, -1
  store i64 %rc1.i.i.i870, ptr %hdr.i.i.i868, align 4
  %596 = icmp eq i64 %rc1.i.i.i870, 0
  br i1 %596, label %do_free.i.i.i871, label %__arc_elem_witness_tuple_tagged_union_int_float_complex_string_int.exit

do_free.i.i.i871:                                 ; preds = %do_release.i.i.i867
  %tidp.i.i.i872 = getelementptr i8, ptr %594, i64 -8
  %tid.i.i.i873 = load i32, ptr %tidp.i.i.i872, align 4
  %597 = add i32 %tid.i.i.i873, -1
  %598 = icmp ult i32 %597, 63
  br i1 %598, label %lookup_desc.i.i.i875, label %skip_dtor.i.i.i874

lookup_desc.i.i.i875:                             ; preds = %do_free.i.i.i871
  %idx.i.i.i876 = zext nneg i32 %tid.i.i.i873 to i64
  %slot.i.i.i877 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i876
  %desc.i.i.i878 = load ptr, ptr %slot.i.i.i877, align 8
  %599 = icmp eq ptr %desc.i.i.i878, null
  br i1 %599, label %skip_dtor.i.i.i874, label %read_dtor.i.i.i879

read_dtor.i.i.i879:                               ; preds = %lookup_desc.i.i.i875
  %dtorp.i.i.i880 = getelementptr inbounds nuw i8, ptr %desc.i.i.i878, i64 16
  %dtor.i.i.i881 = load ptr, ptr %dtorp.i.i.i880, align 8
  %600 = icmp eq ptr %dtor.i.i.i881, null
  br i1 %600, label %skip_dtor.i.i.i874, label %call_dtor.i.i.i882

call_dtor.i.i.i882:                               ; preds = %read_dtor.i.i.i879
  tail call void %dtor.i.i.i881(ptr nonnull %594) #46
  br label %skip_dtor.i.i.i874

skip_dtor.i.i.i874:                               ; preds = %call_dtor.i.i.i882, %read_dtor.i.i.i879, %lookup_desc.i.i.i875, %do_free.i.i.i871
  tail call void @bucle_pool_free(ptr %hdr.i.i.i868)
  br label %__arc_elem_witness_tuple_tagged_union_int_float_complex_string_int.exit

__arc_elem_witness_tuple_tagged_union_int_float_complex_string_int.exit: ; preds = %__arc_elem_witness_holder.exit, %592, %do_release.i.i.i867, %skip_dtor.i.i.i874
  %601 = load i64, ptr @__bucle.src.13.tuple_payload, align 16, !tbaa !49
  %602 = icmp eq i64 %601, 3
  br i1 %602, label %603, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit899

603:                                              ; preds = %__arc_elem_witness_tuple_tagged_union_int_float_complex_string_int.exit
  %604 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.13.tuple_payload, i64 8), align 8, !tbaa !51
  %605 = inttoptr i64 %604 to ptr
  %606 = icmp eq i64 %604, 0
  br i1 %606, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit899, label %do_release.i.i.i883

do_release.i.i.i883:                              ; preds = %603
  %hdr.i.i4.i884 = getelementptr i8, ptr %605, i64 -16
  %rc.i.i5.i885 = load i64, ptr %hdr.i.i4.i884, align 4
  %rc1.i.i.i886 = add i64 %rc.i.i5.i885, -1
  store i64 %rc1.i.i.i886, ptr %hdr.i.i4.i884, align 4
  %607 = icmp eq i64 %rc1.i.i.i886, 0
  br i1 %607, label %do_free.i.i.i887, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit899

do_free.i.i.i887:                                 ; preds = %do_release.i.i.i883
  %tidp.i.i.i888 = getelementptr i8, ptr %605, i64 -8
  %tid.i.i.i889 = load i32, ptr %tidp.i.i.i888, align 4
  %608 = add i32 %tid.i.i.i889, -1
  %609 = icmp ult i32 %608, 63
  br i1 %609, label %lookup_desc.i.i.i891, label %skip_dtor.i.i.i890

lookup_desc.i.i.i891:                             ; preds = %do_free.i.i.i887
  %idx.i.i.i892 = zext nneg i32 %tid.i.i.i889 to i64
  %slot.i.i.i893 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i892
  %desc.i.i.i894 = load ptr, ptr %slot.i.i.i893, align 8
  %610 = icmp eq ptr %desc.i.i.i894, null
  br i1 %610, label %skip_dtor.i.i.i890, label %read_dtor.i.i.i895

read_dtor.i.i.i895:                               ; preds = %lookup_desc.i.i.i891
  %dtorp.i.i.i896 = getelementptr inbounds nuw i8, ptr %desc.i.i.i894, i64 16
  %dtor.i.i.i897 = load ptr, ptr %dtorp.i.i.i896, align 8
  %611 = icmp eq ptr %dtor.i.i.i897, null
  br i1 %611, label %skip_dtor.i.i.i890, label %call_dtor.i.i.i898

call_dtor.i.i.i898:                               ; preds = %read_dtor.i.i.i895
  tail call void %dtor.i.i.i897(ptr nonnull %605) #46
  br label %skip_dtor.i.i.i890

skip_dtor.i.i.i890:                               ; preds = %call_dtor.i.i.i898, %read_dtor.i.i.i895, %lookup_desc.i.i.i891, %do_free.i.i.i887
  tail call void @bucle_pool_free(ptr %hdr.i.i4.i884)
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit899

__arc_elem_witness_tagged_union_int_float_complex_string.exit899: ; preds = %__arc_elem_witness_tuple_tagged_union_int_float_complex_string_int.exit, %603, %do_release.i.i.i883, %skip_dtor.i.i.i890
  %612 = load i64, ptr @__bucle.src.6.values, align 16, !tbaa !49
  %613 = icmp eq i64 %612, 3
  br i1 %613, label %614, label %buchar_variant_destroy.exit.i

614:                                              ; preds = %__arc_elem_witness_tagged_union_int_float_complex_string.exit899
  %615 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.6.values, i64 8), align 8, !tbaa !51
  %616 = inttoptr i64 %615 to ptr
  %617 = icmp eq i64 %615, 0
  br i1 %617, label %buchar_variant_destroy.exit.i, label %do_release.i.i.i900

do_release.i.i.i900:                              ; preds = %614
  %hdr.i.i.i901 = getelementptr i8, ptr %616, i64 -16
  %rc.i.i.i902 = load i64, ptr %hdr.i.i.i901, align 4
  %rc1.i.i.i903 = add i64 %rc.i.i.i902, -1
  store i64 %rc1.i.i.i903, ptr %hdr.i.i.i901, align 4
  %618 = icmp eq i64 %rc1.i.i.i903, 0
  br i1 %618, label %do_free.i.i.i904, label %buchar_variant_destroy.exit.i

do_free.i.i.i904:                                 ; preds = %do_release.i.i.i900
  %tidp.i.i.i905 = getelementptr i8, ptr %616, i64 -8
  %tid.i.i.i906 = load i32, ptr %tidp.i.i.i905, align 4
  %619 = add i32 %tid.i.i.i906, -1
  %620 = icmp ult i32 %619, 63
  br i1 %620, label %lookup_desc.i.i.i908, label %skip_dtor.i.i.i907

lookup_desc.i.i.i908:                             ; preds = %do_free.i.i.i904
  %idx.i.i.i909 = zext nneg i32 %tid.i.i.i906 to i64
  %slot.i.i.i910 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i909
  %desc.i.i.i911 = load ptr, ptr %slot.i.i.i910, align 8
  %621 = icmp eq ptr %desc.i.i.i911, null
  br i1 %621, label %skip_dtor.i.i.i907, label %read_dtor.i.i.i912

read_dtor.i.i.i912:                               ; preds = %lookup_desc.i.i.i908
  %dtorp.i.i.i913 = getelementptr inbounds nuw i8, ptr %desc.i.i.i911, i64 16
  %dtor.i.i.i914 = load ptr, ptr %dtorp.i.i.i913, align 8
  %622 = icmp eq ptr %dtor.i.i.i914, null
  br i1 %622, label %skip_dtor.i.i.i907, label %call_dtor.i.i.i915

call_dtor.i.i.i915:                               ; preds = %read_dtor.i.i.i912
  tail call void %dtor.i.i.i914(ptr nonnull %616) #46
  br label %skip_dtor.i.i.i907

skip_dtor.i.i.i907:                               ; preds = %call_dtor.i.i.i915, %read_dtor.i.i.i912, %lookup_desc.i.i.i908, %do_free.i.i.i904
  tail call void @bucle_pool_free(ptr %hdr.i.i.i901)
  br label %buchar_variant_destroy.exit.i

buchar_variant_destroy.exit.i:                    ; preds = %skip_dtor.i.i.i907, %do_release.i.i.i900, %614, %__arc_elem_witness_tagged_union_int_float_complex_string.exit899
  %623 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.6.values, i64 24), align 8, !tbaa !49
  %624 = icmp eq i64 %623, 3
  br i1 %624, label %625, label %buchar_variant_destroy.exit17.i

625:                                              ; preds = %buchar_variant_destroy.exit.i
  %626 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.6.values, i64 32), align 16, !tbaa !51
  %627 = inttoptr i64 %626 to ptr
  %628 = icmp eq i64 %626, 0
  br i1 %628, label %buchar_variant_destroy.exit17.i, label %do_release.i.i1.i

do_release.i.i1.i:                                ; preds = %625
  %hdr.i.i2.i = getelementptr i8, ptr %627, i64 -16
  %rc.i.i3.i = load i64, ptr %hdr.i.i2.i, align 4
  %rc1.i.i4.i = add i64 %rc.i.i3.i, -1
  store i64 %rc1.i.i4.i, ptr %hdr.i.i2.i, align 4
  %629 = icmp eq i64 %rc1.i.i4.i, 0
  br i1 %629, label %do_free.i.i5.i, label %buchar_variant_destroy.exit17.i

do_free.i.i5.i:                                   ; preds = %do_release.i.i1.i
  %tidp.i.i6.i = getelementptr i8, ptr %627, i64 -8
  %tid.i.i7.i = load i32, ptr %tidp.i.i6.i, align 4
  %630 = add i32 %tid.i.i7.i, -1
  %631 = icmp ult i32 %630, 63
  br i1 %631, label %lookup_desc.i.i9.i, label %skip_dtor.i.i8.i

lookup_desc.i.i9.i:                               ; preds = %do_free.i.i5.i
  %idx.i.i10.i = zext nneg i32 %tid.i.i7.i to i64
  %slot.i.i11.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i10.i
  %desc.i.i12.i = load ptr, ptr %slot.i.i11.i, align 8
  %632 = icmp eq ptr %desc.i.i12.i, null
  br i1 %632, label %skip_dtor.i.i8.i, label %read_dtor.i.i13.i

read_dtor.i.i13.i:                                ; preds = %lookup_desc.i.i9.i
  %dtorp.i.i14.i = getelementptr inbounds nuw i8, ptr %desc.i.i12.i, i64 16
  %dtor.i.i15.i = load ptr, ptr %dtorp.i.i14.i, align 8
  %633 = icmp eq ptr %dtor.i.i15.i, null
  br i1 %633, label %skip_dtor.i.i8.i, label %call_dtor.i.i16.i

call_dtor.i.i16.i:                                ; preds = %read_dtor.i.i13.i
  tail call void %dtor.i.i15.i(ptr nonnull %627) #46
  br label %skip_dtor.i.i8.i

skip_dtor.i.i8.i:                                 ; preds = %call_dtor.i.i16.i, %read_dtor.i.i13.i, %lookup_desc.i.i9.i, %do_free.i.i5.i
  tail call void @bucle_pool_free(ptr %hdr.i.i2.i)
  br label %buchar_variant_destroy.exit17.i

buchar_variant_destroy.exit17.i:                  ; preds = %skip_dtor.i.i8.i, %do_release.i.i1.i, %625, %buchar_variant_destroy.exit.i
  %634 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.6.values, i64 48), align 16, !tbaa !49
  %635 = icmp eq i64 %634, 3
  br i1 %635, label %636, label %buchar_variant_destroy.exit34.i

636:                                              ; preds = %buchar_variant_destroy.exit17.i
  %637 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.6.values, i64 56), align 8, !tbaa !51
  %638 = inttoptr i64 %637 to ptr
  %639 = icmp eq i64 %637, 0
  br i1 %639, label %buchar_variant_destroy.exit34.i, label %do_release.i.i18.i

do_release.i.i18.i:                               ; preds = %636
  %hdr.i.i19.i = getelementptr i8, ptr %638, i64 -16
  %rc.i.i20.i = load i64, ptr %hdr.i.i19.i, align 4
  %rc1.i.i21.i = add i64 %rc.i.i20.i, -1
  store i64 %rc1.i.i21.i, ptr %hdr.i.i19.i, align 4
  %640 = icmp eq i64 %rc1.i.i21.i, 0
  br i1 %640, label %do_free.i.i22.i, label %buchar_variant_destroy.exit34.i

do_free.i.i22.i:                                  ; preds = %do_release.i.i18.i
  %tidp.i.i23.i = getelementptr i8, ptr %638, i64 -8
  %tid.i.i24.i = load i32, ptr %tidp.i.i23.i, align 4
  %641 = add i32 %tid.i.i24.i, -1
  %642 = icmp ult i32 %641, 63
  br i1 %642, label %lookup_desc.i.i26.i, label %skip_dtor.i.i25.i

lookup_desc.i.i26.i:                              ; preds = %do_free.i.i22.i
  %idx.i.i27.i = zext nneg i32 %tid.i.i24.i to i64
  %slot.i.i28.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i27.i
  %desc.i.i29.i = load ptr, ptr %slot.i.i28.i, align 8
  %643 = icmp eq ptr %desc.i.i29.i, null
  br i1 %643, label %skip_dtor.i.i25.i, label %read_dtor.i.i30.i

read_dtor.i.i30.i:                                ; preds = %lookup_desc.i.i26.i
  %dtorp.i.i31.i = getelementptr inbounds nuw i8, ptr %desc.i.i29.i, i64 16
  %dtor.i.i32.i = load ptr, ptr %dtorp.i.i31.i, align 8
  %644 = icmp eq ptr %dtor.i.i32.i, null
  br i1 %644, label %skip_dtor.i.i25.i, label %call_dtor.i.i33.i

call_dtor.i.i33.i:                                ; preds = %read_dtor.i.i30.i
  tail call void %dtor.i.i32.i(ptr nonnull %638) #46
  br label %skip_dtor.i.i25.i

skip_dtor.i.i25.i:                                ; preds = %call_dtor.i.i33.i, %read_dtor.i.i30.i, %lookup_desc.i.i26.i, %do_free.i.i22.i
  tail call void @bucle_pool_free(ptr %hdr.i.i19.i)
  br label %buchar_variant_destroy.exit34.i

buchar_variant_destroy.exit34.i:                  ; preds = %skip_dtor.i.i25.i, %do_release.i.i18.i, %636, %buchar_variant_destroy.exit17.i
  %645 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.6.values, i64 72), align 8, !tbaa !49
  %646 = icmp eq i64 %645, 3
  br i1 %646, label %647, label %__arc_elem_witness_array_tagged_union_int_float_complex_string_4.exit

647:                                              ; preds = %buchar_variant_destroy.exit34.i
  %648 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.6.values, i64 80), align 16, !tbaa !51
  %649 = inttoptr i64 %648 to ptr
  %650 = icmp eq i64 %648, 0
  br i1 %650, label %__arc_elem_witness_array_tagged_union_int_float_complex_string_4.exit, label %do_release.i.i35.i

do_release.i.i35.i:                               ; preds = %647
  %hdr.i.i36.i = getelementptr i8, ptr %649, i64 -16
  %rc.i.i37.i = load i64, ptr %hdr.i.i36.i, align 4
  %rc1.i.i38.i = add i64 %rc.i.i37.i, -1
  store i64 %rc1.i.i38.i, ptr %hdr.i.i36.i, align 4
  %651 = icmp eq i64 %rc1.i.i38.i, 0
  br i1 %651, label %do_free.i.i39.i, label %__arc_elem_witness_array_tagged_union_int_float_complex_string_4.exit

do_free.i.i39.i:                                  ; preds = %do_release.i.i35.i
  %tidp.i.i40.i = getelementptr i8, ptr %649, i64 -8
  %tid.i.i41.i = load i32, ptr %tidp.i.i40.i, align 4
  %652 = add i32 %tid.i.i41.i, -1
  %653 = icmp ult i32 %652, 63
  br i1 %653, label %lookup_desc.i.i43.i, label %skip_dtor.i.i42.i

lookup_desc.i.i43.i:                              ; preds = %do_free.i.i39.i
  %idx.i.i44.i = zext nneg i32 %tid.i.i41.i to i64
  %slot.i.i45.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i44.i
  %desc.i.i46.i = load ptr, ptr %slot.i.i45.i, align 8
  %654 = icmp eq ptr %desc.i.i46.i, null
  br i1 %654, label %skip_dtor.i.i42.i, label %read_dtor.i.i47.i

read_dtor.i.i47.i:                                ; preds = %lookup_desc.i.i43.i
  %dtorp.i.i48.i = getelementptr inbounds nuw i8, ptr %desc.i.i46.i, i64 16
  %dtor.i.i49.i = load ptr, ptr %dtorp.i.i48.i, align 8
  %655 = icmp eq ptr %dtor.i.i49.i, null
  br i1 %655, label %skip_dtor.i.i42.i, label %call_dtor.i.i50.i

call_dtor.i.i50.i:                                ; preds = %read_dtor.i.i47.i
  tail call void %dtor.i.i49.i(ptr nonnull %649) #46
  br label %skip_dtor.i.i42.i

skip_dtor.i.i42.i:                                ; preds = %call_dtor.i.i50.i, %read_dtor.i.i47.i, %lookup_desc.i.i43.i, %do_free.i.i39.i
  tail call void @bucle_pool_free(ptr %hdr.i.i36.i)
  br label %__arc_elem_witness_array_tagged_union_int_float_complex_string_4.exit

__arc_elem_witness_array_tagged_union_int_float_complex_string_4.exit: ; preds = %buchar_variant_destroy.exit34.i, %647, %do_release.i.i35.i, %skip_dtor.i.i42.i
  %656 = load ptr, ptr @__bucle.src.5.items, align 8
  %657 = icmp eq ptr %656, null
  br i1 %657, label %bucle_arc_release.exit932, label %do_release.i916

do_release.i916:                                  ; preds = %__arc_elem_witness_array_tagged_union_int_float_complex_string_4.exit
  %hdr.i917 = getelementptr i8, ptr %656, i64 -16
  %rc.i918 = load i64, ptr %hdr.i917, align 4
  %rc1.i919 = add i64 %rc.i918, -1
  store i64 %rc1.i919, ptr %hdr.i917, align 4
  %658 = icmp eq i64 %rc1.i919, 0
  br i1 %658, label %do_free.i920, label %bucle_arc_release.exit932

do_free.i920:                                     ; preds = %do_release.i916
  %tidp.i921 = getelementptr i8, ptr %656, i64 -8
  %tid.i922 = load i32, ptr %tidp.i921, align 4
  %659 = add i32 %tid.i922, -1
  %660 = icmp ult i32 %659, 63
  br i1 %660, label %lookup_desc.i924, label %skip_dtor.i923

lookup_desc.i924:                                 ; preds = %do_free.i920
  %idx.i925 = zext nneg i32 %tid.i922 to i64
  %slot.i926 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i925
  %desc.i927 = load ptr, ptr %slot.i926, align 8
  %661 = icmp eq ptr %desc.i927, null
  br i1 %661, label %skip_dtor.i923, label %read_dtor.i928

read_dtor.i928:                                   ; preds = %lookup_desc.i924
  %dtorp.i929 = getelementptr inbounds nuw i8, ptr %desc.i927, i64 16
  %dtor.i930 = load ptr, ptr %dtorp.i929, align 8
  %662 = icmp eq ptr %dtor.i930, null
  br i1 %662, label %skip_dtor.i923, label %call_dtor.i931

call_dtor.i931:                                   ; preds = %read_dtor.i928
  tail call void %dtor.i930(ptr nonnull %656)
  br label %skip_dtor.i923

skip_dtor.i923:                                   ; preds = %call_dtor.i931, %read_dtor.i928, %lookup_desc.i924, %do_free.i920
  tail call void @bucle_pool_free(ptr %hdr.i917)
  br label %bucle_arc_release.exit932

bucle_arc_release.exit932:                        ; preds = %__arc_elem_witness_array_tagged_union_int_float_complex_string_4.exit, %do_release.i916, %skip_dtor.i923
  %663 = load i64, ptr @__bucle.src.6.target, align 16, !tbaa !49
  %664 = icmp eq i64 %663, 3
  br i1 %664, label %665, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit949

665:                                              ; preds = %bucle_arc_release.exit932
  %666 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.6.target, i64 8), align 8, !tbaa !51
  %667 = inttoptr i64 %666 to ptr
  %668 = icmp eq i64 %666, 0
  br i1 %668, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit949, label %do_release.i.i.i933

do_release.i.i.i933:                              ; preds = %665
  %hdr.i.i4.i934 = getelementptr i8, ptr %667, i64 -16
  %rc.i.i5.i935 = load i64, ptr %hdr.i.i4.i934, align 4
  %rc1.i.i.i936 = add i64 %rc.i.i5.i935, -1
  store i64 %rc1.i.i.i936, ptr %hdr.i.i4.i934, align 4
  %669 = icmp eq i64 %rc1.i.i.i936, 0
  br i1 %669, label %do_free.i.i.i937, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit949

do_free.i.i.i937:                                 ; preds = %do_release.i.i.i933
  %tidp.i.i.i938 = getelementptr i8, ptr %667, i64 -8
  %tid.i.i.i939 = load i32, ptr %tidp.i.i.i938, align 4
  %670 = add i32 %tid.i.i.i939, -1
  %671 = icmp ult i32 %670, 63
  br i1 %671, label %lookup_desc.i.i.i941, label %skip_dtor.i.i.i940

lookup_desc.i.i.i941:                             ; preds = %do_free.i.i.i937
  %idx.i.i.i942 = zext nneg i32 %tid.i.i.i939 to i64
  %slot.i.i.i943 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i.i942
  %desc.i.i.i944 = load ptr, ptr %slot.i.i.i943, align 8
  %672 = icmp eq ptr %desc.i.i.i944, null
  br i1 %672, label %skip_dtor.i.i.i940, label %read_dtor.i.i.i945

read_dtor.i.i.i945:                               ; preds = %lookup_desc.i.i.i941
  %dtorp.i.i.i946 = getelementptr inbounds nuw i8, ptr %desc.i.i.i944, i64 16
  %dtor.i.i.i947 = load ptr, ptr %dtorp.i.i.i946, align 8
  %673 = icmp eq ptr %dtor.i.i.i947, null
  br i1 %673, label %skip_dtor.i.i.i940, label %call_dtor.i.i.i948

call_dtor.i.i.i948:                               ; preds = %read_dtor.i.i.i945
  tail call void %dtor.i.i.i947(ptr nonnull %667) #46
  br label %skip_dtor.i.i.i940

skip_dtor.i.i.i940:                               ; preds = %call_dtor.i.i.i948, %read_dtor.i.i.i945, %lookup_desc.i.i.i941, %do_free.i.i.i937
  tail call void @bucle_pool_free(ptr %hdr.i.i4.i934)
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit949

__arc_elem_witness_tagged_union_int_float_complex_string.exit949: ; preds = %bucle_arc_release.exit932, %665, %do_release.i.i.i933, %skip_dtor.i.i.i940
  ret i64 0

variant.match.otherwise.20:                       ; preds = %bucle_arc_release.exit543
  %674 = tail call ptr @buchar_string_from_literal(ptr nonnull @.str.lit.441, i64 8)
  %675 = getelementptr inbounds nuw i8, ptr %674, i64 16
  %676 = load ptr, ptr %675, align 8, !tbaa !44
  %677 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.181, ptr noundef %676) #46
  %putchar.i950 = tail call i32 @putchar(i32 10)
  %hdr.i952 = getelementptr i8, ptr %674, i64 -16
  %rc.i953 = load i64, ptr %hdr.i952, align 8
  %rc1.i954 = add i64 %rc.i953, -1
  store i64 %rc1.i954, ptr %hdr.i952, align 8
  %678 = icmp eq i64 %rc1.i954, 0
  br i1 %678, label %do_free.i955, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit565

do_free.i955:                                     ; preds = %variant.match.otherwise.20
  %tidp.i956 = getelementptr i8, ptr %674, i64 -8
  %tid.i957 = load i32, ptr %tidp.i956, align 4
  %679 = add i32 %tid.i957, -1
  %680 = icmp ult i32 %679, 63
  br i1 %680, label %lookup_desc.i959, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit565.sink.split

lookup_desc.i959:                                 ; preds = %do_free.i955
  %idx.i960 = zext nneg i32 %tid.i957 to i64
  %slot.i961 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i960
  %desc.i962 = load ptr, ptr %slot.i961, align 8
  %681 = icmp eq ptr %desc.i962, null
  br i1 %681, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit565.sink.split, label %read_dtor.i963

read_dtor.i963:                                   ; preds = %lookup_desc.i959
  %dtorp.i964 = getelementptr inbounds nuw i8, ptr %desc.i962, i64 16
  %dtor.i965 = load ptr, ptr %dtorp.i964, align 8
  %682 = icmp eq ptr %dtor.i965, null
  br i1 %682, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit565.sink.split, label %call_dtor.i966

call_dtor.i966:                                   ; preds = %read_dtor.i963
  tail call void %dtor.i965(ptr nonnull %674)
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit565.sink.split

variant.match.body.22:                            ; preds = %bucle_arc_release.exit543
  %683 = load i64, ptr getelementptr inbounds nuw (i8, ptr @__bucle.src.8.returned, i64 8), align 8
  %684 = tail call ptr @buchar_string_from_literal(ptr nonnull @.str.lit.437, i64 10)
  %685 = getelementptr inbounds nuw i8, ptr %684, i64 16
  %686 = load ptr, ptr %685, align 8, !tbaa !44
  %687 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.181, ptr noundef %686) #46
  %putchar.i968 = tail call i32 @putchar(i32 32)
  %688 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.172, i64 noundef %683) #46
  %putchar.i969 = tail call i32 @putchar(i32 10)
  %hdr.i971 = getelementptr i8, ptr %684, i64 -16
  %rc.i972 = load i64, ptr %hdr.i971, align 8
  %rc1.i973 = add i64 %rc.i972, -1
  store i64 %rc1.i973, ptr %hdr.i971, align 8
  %689 = icmp eq i64 %rc1.i973, 0
  br i1 %689, label %do_free.i974, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit565

do_free.i974:                                     ; preds = %variant.match.body.22
  %tidp.i975 = getelementptr i8, ptr %684, i64 -8
  %tid.i976 = load i32, ptr %tidp.i975, align 4
  %690 = add i32 %tid.i976, -1
  %691 = icmp ult i32 %690, 63
  br i1 %691, label %lookup_desc.i978, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit565.sink.split

lookup_desc.i978:                                 ; preds = %do_free.i974
  %idx.i979 = zext nneg i32 %tid.i976 to i64
  %slot.i980 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i979
  %desc.i981 = load ptr, ptr %slot.i980, align 8
  %692 = icmp eq ptr %desc.i981, null
  br i1 %692, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit565.sink.split, label %read_dtor.i982

read_dtor.i982:                                   ; preds = %lookup_desc.i978
  %dtorp.i983 = getelementptr inbounds nuw i8, ptr %desc.i981, i64 16
  %dtor.i984 = load ptr, ptr %dtorp.i983, align 8
  %693 = icmp eq ptr %dtor.i984, null
  br i1 %693, label %__arc_elem_witness_tagged_union_int_float_complex_string.exit565.sink.split, label %call_dtor.i985

call_dtor.i985:                                   ; preds = %read_dtor.i982
  tail call void %dtor.i984(ptr nonnull %684)
  br label %__arc_elem_witness_tagged_union_int_float_complex_string.exit565.sink.split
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
  tail call void %dtor.i.i.i(ptr nonnull %5) #46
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
  %14 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.181, ptr noundef %13) #46
  %putchar.i = tail call i32 @putchar(i32 32)
  %15 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.172, i64 noundef %.sroa.4.0.copyload) #46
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
  %25 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.181, ptr noundef %24) #46
  %putchar.i15 = tail call i32 @putchar(i32 32)
  %26 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %21) #46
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
  %36 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.181, ptr noundef %35) #46
  %putchar.i33 = tail call i32 @putchar(i32 32)
  %37 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %32) #46
  %38 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.sroa.10.0.copyload) #46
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
  %48 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.181, ptr noundef %47) #46
  %putchar.i54 = tail call i32 @putchar(i32 32)
  %49 = getelementptr inbounds nuw i8, ptr %44, i64 16
  %50 = load ptr, ptr %49, align 8, !tbaa !44
  %51 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.181, ptr noundef %50) #46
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
  tail call void %dtor.i.i(ptr nonnull %19) #46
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
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.172, i64 noundef %0) #46
  ret void
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_f64_noeol(double noundef %0) local_unnamed_addr #7 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %0) #46
  ret void
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_bool_noeol(i1 noundef zeroext %0) local_unnamed_addr #7 {
  %2 = select i1 %0, ptr @.str.3, ptr @.str.4
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.181, ptr noundef nonnull %2) #46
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
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %0) #46
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %1) #46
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
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.6.77, i64 noundef %1) #46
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.6.77) #46
  unreachable

buchar_string_alloc.exit:                         ; preds = %bucle_arc_alloc_sized.exit.i
  %24 = add nsw i64 %15, -41
  %25 = getelementptr i8, ptr %hdr.i.i, i64 24
  store i64 %24, ptr %25, align 8, !tbaa !67
  %26 = getelementptr i8, ptr %hdr.i.i, i64 40
  %27 = getelementptr i8, ptr %hdr.i.i, i64 32
  store ptr %26, ptr %27, align 8, !tbaa !44
  store i8 0, ptr %26, align 8, !tbaa !58
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %26, ptr align 1 %0, i64 %1, i1 false)
  %28 = getelementptr inbounds nuw i8, ptr %26, i64 %1
  store i8 0, ptr %28, align 1, !tbaa !58
  store i64 %1, ptr %payload.i.i, align 8, !tbaa !52
  ret ptr %payload.i.i
}

; Function Attrs: nofree norecurse nosync nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i64 0, 2) i64 @buchar_string_eq(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #14 {
  %3 = load i64, ptr %0, align 8, !tbaa !52
  %4 = load i64, ptr %1, align 8, !tbaa !52
  %5 = icmp eq i64 %3, %4
  br i1 %5, label %6, label %.loopexit

6:                                                ; preds = %2
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %8 = load ptr, ptr %7, align 8, !tbaa !44
  %9 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %10 = load ptr, ptr %9, align 8, !tbaa !44
  br label %11

11:                                               ; preds = %16, %6
  %12 = phi i64 [ 0, %6 ], [ %13, %16 ]
  %13 = add i64 %12, 8
  %.not.not.not = icmp sgt i64 %13, %3
  br i1 %.not.not.not, label %14, label %16

14:                                               ; preds = %11
  %15 = icmp slt i64 %12, %3
  br i1 %15, label %.preheader, label %.loopexit

16:                                               ; preds = %11
  %17 = getelementptr inbounds i8, ptr %8, i64 %12
  %18 = load i64, ptr %17, align 1
  %19 = getelementptr inbounds i8, ptr %10, i64 %12
  %20 = load i64, ptr %19, align 1
  %21 = icmp eq i64 %18, %20
  br i1 %21, label %11, label %.loopexit, !llvm.loop !53

22:                                               ; preds = %.preheader
  %23 = add i64 %25, 1
  %24 = icmp eq i64 %23, %3
  br i1 %24, label %.loopexit, label %.preheader, !llvm.loop !59

.preheader:                                       ; preds = %14, %22
  %25 = phi i64 [ %23, %22 ], [ %12, %14 ]
  %26 = getelementptr inbounds i8, ptr %8, i64 %25
  %27 = load i8, ptr %26, align 1, !tbaa !58
  %28 = getelementptr inbounds i8, ptr %10, i64 %25
  %29 = load i8, ptr %28, align 1, !tbaa !58
  %30 = icmp eq i8 %27, %29
  br i1 %30, label %22, label %.loopexit

.loopexit:                                        ; preds = %16, %.preheader, %22, %14, %2
  %31 = phi i64 [ 0, %2 ], [ 1, %14 ], [ 1, %22 ], [ 0, %.preheader ], [ 0, %16 ]
  ret i64 %31
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write)
declare void @llvm.assume(i1 noundef) #15

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umax.i64(i64, i64) #8

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @malloc(i64 noundef) local_unnamed_addr #16

; Function Attrs: mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @realloc(ptr allocptr noundef captures(none), i64 noundef) local_unnamed_addr #17

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umin.i64(i64, i64) #8

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memmove.p0.p0.i64(ptr writeonly captures(none), ptr readonly captures(none), i64, i1 immarg) #4

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_string_noeol(ptr noundef readonly captures(none) %0) local_unnamed_addr #7 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load ptr, ptr %2, align 8, !tbaa !44
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.181, ptr noundef %3) #46
  ret void
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #18

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #18

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare dso_local i64 @strlen(ptr noundef captures(none)) local_unnamed_addr #19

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
  tail call void %dtor.i(ptr nonnull %7) #46
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @bucle_pool_free(ptr %hdr.i)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %skip_dtor.i, %do_release.i, %4, %1
  ret void
}

; Function Attrs: nofree norecurse nosync nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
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
  br label %46

46:                                               ; preds = %51, %41
  %47 = phi i64 [ 0, %41 ], [ %48, %51 ]
  %48 = add i64 %47, 8
  %.not.not.i.not.not.not.not = icmp sgt i64 %48, %38
  br i1 %.not.not.i.not.not.not.not, label %49, label %51

49:                                               ; preds = %46
  %50 = icmp slt i64 %47, %38
  br i1 %50, label %.preheader.i, label %buchar_string_eq.exit

51:                                               ; preds = %46
  %52 = getelementptr inbounds i8, ptr %43, i64 %47
  %53 = load i64, ptr %52, align 1
  %54 = getelementptr inbounds i8, ptr %45, i64 %47
  %55 = load i64, ptr %54, align 1
  %56 = icmp eq i64 %53, %55
  br i1 %56, label %46, label %buchar_string_eq.exit, !llvm.loop !53

.preheader.i:                                     ; preds = %49, %.preheader.i
  %57 = phi i64 [ %63, %.preheader.i ], [ %47, %49 ]
  %58 = getelementptr inbounds i8, ptr %43, i64 %57
  %59 = load i8, ptr %58, align 1, !tbaa !58
  %60 = getelementptr inbounds i8, ptr %45, i64 %57
  %61 = load i8, ptr %60, align 1, !tbaa !58
  %62 = icmp eq i8 %59, %61
  %63 = add i64 %57, 1
  %64 = icmp ne i64 %63, %38
  %or.cond.not = and i1 %64, %62
  br i1 %or.cond.not, label %.preheader.i, label %buchar_string_eq.exit, !llvm.loop !59

buchar_string_eq.exit:                            ; preds = %51, %.preheader.i, %49, %31, %6, %19, %25, %2, %13, %7
  %.shrunk = phi i1 [ false, %6 ], [ %30, %25 ], [ %12, %7 ], [ %18, %13 ], [ false, %2 ], [ false, %19 ], [ false, %31 ], [ true, %49 ], [ %62, %.preheader.i ], [ false, %51 ]
  %65 = zext i1 %.shrunk to i64
  ret i64 %65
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
  %10 = tail call ptr @buchar_string_from_literal(ptr noundef nonnull %8, i64 noundef %9) #46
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
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.172, i64 noundef %5) #46
  br label %26

7:                                                ; preds = %1
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %9 = load double, ptr %8, align 1
  %10 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %9) #46
  br label %26

11:                                               ; preds = %1
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %13 = load double, ptr %12, align 1
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %15 = load double, ptr %14, align 1
  %16 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %13) #46
  %17 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %15) #46
  %putchar.i = tail call i32 @putchar(i32 105)
  br label %26

18:                                               ; preds = %1
  %19 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %20 = load i64, ptr %19, align 8, !tbaa !51
  %21 = inttoptr i64 %20 to ptr
  %22 = getelementptr inbounds nuw i8, ptr %21, i64 16
  %23 = load ptr, ptr %22, align 8, !tbaa !44
  %24 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.181, ptr noundef %23) #46
  br label %26

25:                                               ; preds = %1
  tail call void @buchar_variant_type_error(i64 noundef %2, i64 noundef -1)
  unreachable

26:                                               ; preds = %18, %11, %7, %3
  ret void
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @buchar_variant_type_error(i64 noundef %0, i64 noundef %1) local_unnamed_addr #22 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.181, ptr noundef nonnull @.str.71) #46
  %4 = icmp ult i64 %0, 4
  br i1 %4, label %5, label %variant_type_name.exit

5:                                                ; preds = %2
  %6 = getelementptr inbounds nuw ptr, ptr @switch.table.variant_type_name, i64 %0
  %7 = load ptr, ptr %6, align 8
  br label %variant_type_name.exit

variant_type_name.exit:                           ; preds = %2, %5
  %8 = phi ptr [ %7, %5 ], [ @.str.7.78, %2 ]
  %9 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.181, ptr noundef nonnull %8) #46
  %10 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.181, ptr noundef nonnull @.str.1.72) #46
  %11 = icmp ult i64 %1, 4
  br i1 %11, label %12, label %variant_type_name.exit1

12:                                               ; preds = %variant_type_name.exit
  %13 = getelementptr inbounds nuw ptr, ptr @switch.table.variant_type_name, i64 %1
  %14 = load ptr, ptr %13, align 8
  br label %variant_type_name.exit1

variant_type_name.exit1:                          ; preds = %variant_type_name.exit, %12
  %15 = phi ptr [ %14, %12 ], [ @.str.7.78, %variant_type_name.exit ]
  %16 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.181, ptr noundef nonnull %15) #46
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.192)
  tail call void @exit(i32 noundef 1) #48
  unreachable
}

; Function Attrs: nounwind uwtable
define internal void @buchar_list_arc_destructor(ptr noundef readonly captures(none) %0) #21 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %3 = load ptr, ptr %2, align 8, !tbaa !60
  %4 = load ptr, ptr %0, align 8, !tbaa !65
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %6 = load i64, ptr %5, align 8, !tbaa !63
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %8 = load i64, ptr %7, align 8, !tbaa !66
  %.not.i = icmp ne ptr %3, null
  %9 = icmp sgt i64 %6, 0
  %or.cond.i = and i1 %.not.i, %9
  br i1 %or.cond.i, label %body.i, label %buchar_arc_elems_release_n.exit

body.i:                                           ; preds = %1, %body.i
  %j1.i = phi i64 [ %11, %body.i ], [ 0, %1 ]
  %10 = mul i64 %j1.i, %8
  %slot.i = getelementptr i8, ptr %4, i64 %10
  tail call void %3(i64 2, ptr %slot.i) #46
  %11 = add nuw nsw i64 %j1.i, 1
  %exitcond.not.i = icmp eq i64 %11, %6
  br i1 %exitcond.not.i, label %buchar_arc_elems_release_n.exit.loopexit, label %body.i

buchar_arc_elems_release_n.exit.loopexit:         ; preds = %body.i
  %.pre = load ptr, ptr %0, align 8, !tbaa !65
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
  %15 = tail call ptr @calloc(i64 noundef 1, i64 noundef range(i64 273, 0) %14) #49
  %16 = icmp eq ptr %15, null
  br i1 %16, label %common.ret, label %17

17:                                               ; preds = %13
  %18 = getelementptr inbounds nuw i8, ptr %15, i64 8
  store i64 5498700876338124098, ptr %18, align 8, !tbaa !68
  %19 = getelementptr inbounds nuw i8, ptr %15, i64 16
  br label %init

common.ret:                                       ; preds = %9, %13, %entry, %lookup, %init
  %common.ret.op = phi ptr [ %payload, %init ], [ null, %entry ], [ null, %lookup ], [ null, %13 ], [ null, %9 ]
  ret ptr %common.ret.op

init:                                             ; preds = %17, %12
  %20 = phi ptr [ %10, %12 ], [ %19, %17 ]
  store i64 1, ptr %20, align 4
  %21 = getelementptr inbounds nuw i8, ptr %20, i64 8
  store i32 %0, ptr %21, align 4
  %payload = getelementptr i8, ptr %20, i64 16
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.7.101) #46
  unreachable

18:                                               ; preds = %bucle_arc_alloc.exit
  %19 = getelementptr i8, ptr %hdr.i, i64 40
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %payload.i, i8 0, i64 24, i1 false)
  store i64 %0, ptr %19, align 8, !tbaa !66
  %20 = getelementptr i8, ptr %hdr.i, i64 48
  store ptr null, ptr %20, align 8, !tbaa !60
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
  %3 = load i64, ptr %2, align 8, !tbaa !63
  ret i64 %3
}

; Function Attrs: cold noinline nounwind optsize uwtable
define internal fastcc void @list_grow(ptr noundef captures(none) %0, i64 noundef %1) unnamed_addr #26 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %4 = load i64, ptr %3, align 8, !tbaa !64
  %5 = tail call i64 @llvm.smax.i64(i64 %4, i64 4)
  br label %6

6:                                                ; preds = %6, %2
  %7 = phi i64 [ %5, %2 ], [ %9, %6 ]
  %8 = icmp slt i64 %7, %1
  %9 = shl i64 %7, 1
  br i1 %8, label %6, label %10, !llvm.loop !71

10:                                               ; preds = %6
  %11 = load ptr, ptr %0, align 8, !tbaa !65
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %13 = load i64, ptr %12, align 8, !tbaa !66
  %14 = icmp slt i64 %7, 0
  br i1 %14, label %15, label %16

15:                                               ; preds = %10
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.23.117, i64 noundef %7) #46
  unreachable

16:                                               ; preds = %10
  %17 = icmp eq i64 %13, 0
  br i1 %17, label %22, label %18

18:                                               ; preds = %16
  %19 = tail call { i64, i1 } @llvm.umul.with.overflow.i64(i64 %13, i64 %7)
  %20 = extractvalue { i64, i1 } %19, 1
  br i1 %20, label %21, label %22

21:                                               ; preds = %18
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.23.117, i64 noundef %7) #46
  unreachable

22:                                               ; preds = %18, %16
  %23 = mul i64 %13, %7
  %24 = tail call i64 @llvm.umax.i64(i64 %23, i64 1)
  %25 = tail call ptr @bucle_pool_realloc(ptr noundef %11, i64 noundef %24) #50
  %26 = icmp eq ptr %25, null
  br i1 %26, label %27, label %28

27:                                               ; preds = %22
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.23.117) #46
  unreachable

28:                                               ; preds = %22
  store ptr %25, ptr %0, align 8, !tbaa !65
  store i64 %7, ptr %3, align 8, !tbaa !64
  ret void
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define internal fastcc void @buchar_list_oob(i64 noundef %0, i64 noundef %1) unnamed_addr #22 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.181, ptr noundef nonnull @.str.8.102) #46
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.172, i64 noundef %0) #46
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.181, ptr noundef nonnull @.str.3.97) #46
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.172, i64 noundef %1) #46
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.191)
  tail call void @exit(i32 noundef 1) #48
  unreachable
}

; Function Attrs: nofree nounwind uwtable
define dso_local ptr @buchar_list_addr(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #7 {
  %3 = icmp sgt i64 %1, -1
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %5 = load i64, ptr %4, align 8, !tbaa !63
  %6 = icmp slt i64 %1, %5
  %7 = select i1 %3, i1 %6, i1 false
  br i1 %7, label %9, label %8

8:                                                ; preds = %2
  tail call fastcc void @buchar_list_oob(i64 noundef %1, i64 noundef %5)
  unreachable

9:                                                ; preds = %2
  %10 = load ptr, ptr %0, align 8, !tbaa !65
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %12 = load i64, ptr %11, align 8, !tbaa !66
  %13 = mul i64 %12, %1
  %14 = getelementptr inbounds i8, ptr %10, i64 %13
  ret ptr %14
}

; Function Attrs: nounwind uwtable
define dso_local void @buchar_list_append(ptr noundef captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #21 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %4 = load i64, ptr %3, align 8, !tbaa !63
  %5 = add i64 %4, 1
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %7 = load i64, ptr %6, align 8, !tbaa !64
  %8 = icmp slt i64 %7, %5
  br i1 %8, label %9, label %10

9:                                                ; preds = %2
  tail call fastcc void @list_grow(ptr noundef nonnull %0, i64 noundef %5) #47
  br label %10

10:                                               ; preds = %2, %9
  %11 = load ptr, ptr %0, align 8, !tbaa !65
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %13 = load i64, ptr %12, align 8, !tbaa !66
  %14 = mul i64 %13, %4
  %15 = getelementptr inbounds i8, ptr %11, i64 %14
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %15, ptr align 1 %1, i64 %13, i1 false)
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %17 = load ptr, ptr %16, align 8, !tbaa !60
  %.not.i = icmp eq ptr %17, null
  br i1 %.not.i, label %buchar_arc_elem_copyin.exit, label %do.i

do.i:                                             ; preds = %10
  tail call void %17(i64 0, ptr %15) #46
  br label %buchar_arc_elem_copyin.exit

buchar_arc_elem_copyin.exit:                      ; preds = %10, %do.i
  store i64 %5, ptr %3, align 8, !tbaa !63
  ret void
}

; Function Attrs: nounwind uwtable
define dso_local void @buchar_list_remove_variant(ptr noundef captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #21 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %4 = load i64, ptr %3, align 8, !tbaa !63
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %6 = load i64, ptr %5, align 8, !tbaa !66
  %7 = load ptr, ptr %0, align 8, !tbaa !65
  %8 = icmp sgt i64 %4, 0
  br i1 %8, label %.preheader, label %.loopexit

.preheader:                                       ; preds = %2
  %9 = load i64, ptr %1, align 8, !tbaa !49
  %10 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %11 = getelementptr inbounds nuw i8, ptr %1, i64 16
  br label %12

12:                                               ; preds = %.preheader, %buchar_variant_eq.exit.thread
  %13 = phi i64 [ %79, %buchar_variant_eq.exit.thread ], [ 0, %.preheader ]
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
  br label %53

53:                                               ; preds = %58, %48
  %54 = phi i64 [ 0, %48 ], [ %55, %58 ]
  %55 = add i64 %54, 8
  %.not.not.i.not.not.not.i.not.not.not.not = icmp sgt i64 %55, %45
  br i1 %.not.not.i.not.not.not.i.not.not.not.not, label %56, label %58

56:                                               ; preds = %53
  %57 = icmp slt i64 %54, %45
  br i1 %57, label %.preheader.i.i, label %buchar_variant_eq.exit.thread3

58:                                               ; preds = %53
  %59 = getelementptr inbounds i8, ptr %50, i64 %54
  %60 = load i64, ptr %59, align 1
  %61 = getelementptr inbounds i8, ptr %52, i64 %54
  %62 = load i64, ptr %61, align 1
  %63 = icmp eq i64 %60, %62
  br i1 %63, label %53, label %buchar_variant_eq.exit.thread, !llvm.loop !53

64:                                               ; preds = %.preheader.i.i
  %65 = add i64 %66, 1
  %.not.not.not = icmp eq i64 %65, %45
  br i1 %.not.not.not, label %buchar_variant_eq.exit.thread3, label %.preheader.i.i, !llvm.loop !59

.preheader.i.i:                                   ; preds = %56, %64
  %66 = phi i64 [ %65, %64 ], [ %54, %56 ]
  %67 = getelementptr inbounds i8, ptr %50, i64 %66
  %68 = load i8, ptr %67, align 1, !tbaa !58
  %69 = getelementptr inbounds i8, ptr %52, i64 %66
  %70 = load i8, ptr %69, align 1, !tbaa !58
  %71 = icmp eq i8 %68, %70
  br i1 %71, label %64, label %buchar_variant_eq.exit.thread

buchar_variant_eq.exit:                           ; preds = %19, %24, %34
  %.shrunk.i = phi i1 [ %28, %24 ], [ %38, %34 ], [ %23, %19 ]
  br i1 %.shrunk.i, label %buchar_variant_eq.exit.thread3, label %buchar_variant_eq.exit.thread

buchar_variant_eq.exit.thread3:                   ; preds = %56, %buchar_variant_eq.exit, %64
  %72 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %73 = load ptr, ptr %72, align 8, !tbaa !60
  %.not.i = icmp eq ptr %73, null
  br i1 %.not.i, label %buchar_arc_elem_release.exit, label %do.i

do.i:                                             ; preds = %buchar_variant_eq.exit.thread3
  tail call void %73(i64 2, ptr nonnull %15) #46
  br label %buchar_arc_elem_release.exit

buchar_arc_elem_release.exit:                     ; preds = %buchar_variant_eq.exit.thread3, %do.i
  %74 = getelementptr inbounds i8, ptr %15, i64 %6
  %75 = xor i64 %13, -1
  %76 = add nsw i64 %4, %75
  %77 = mul i64 %76, %6
  tail call void @llvm.memmove.p0.p0.i64(ptr nonnull align 1 %15, ptr nonnull align 1 %74, i64 %77, i1 false)
  %78 = add nsw i64 %4, -1
  store i64 %78, ptr %3, align 8, !tbaa !63
  br label %.loopexit

buchar_variant_eq.exit.thread:                    ; preds = %58, %.preheader.i.i, %39, %29, %12, %18, %buchar_variant_eq.exit
  %79 = add nuw nsw i64 %13, 1
  %80 = icmp eq i64 %79, %4
  br i1 %80, label %.loopexit, label %12, !llvm.loop !72

.loopexit:                                        ; preds = %buchar_variant_eq.exit.thread, %2, %buchar_arc_elem_release.exit
  ret void
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: write) uwtable
define dso_local void @buchar_list_mark_witness(ptr noundef writeonly captures(none) initializes((32, 40)) %0, ptr noundef %1) local_unnamed_addr #27 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 32
  store ptr %1, ptr %3, align 8, !tbaa !60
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
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #46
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
  store i32 %46, ptr %4, align 8, !tbaa !73
  %47 = and i32 %44, 15
  %48 = add nuw nsw i32 %47, 1085
  %49 = zext nneg i32 %48 to i64
  %50 = shl nuw nsw i64 %49, 52
  %51 = and i64 %13, -9218868437227405313
  %52 = or disjoint i64 %50, %51
  %53 = bitcast i64 %52 to double
  store i64 %52, ptr %17, align 8, !tbaa !77
  %54 = zext i32 %46 to i64
  %55 = getelementptr inbounds nuw [4 x double], ptr @_ZN17bucle_libm_rt_tan4math31range_reduction_double_internalL24ONE_TWENTY_EIGHT_OVER_PIE, i64 %54
  %56 = load double, ptr %55, align 16, !tbaa !78
  %57 = fneg double %53
  %58 = fmul double %56, %57
  %59 = tail call noundef double @llvm.fma.f64(double %53, double %56, double %58)
  %60 = getelementptr inbounds nuw i8, ptr %55, i64 8
  %61 = load double, ptr %60, align 8, !tbaa !78
  %62 = fmul double %61, %53
  %63 = fneg double %62
  %64 = tail call noundef double @llvm.fma.f64(double %53, double %61, double %63)
  %65 = getelementptr inbounds nuw i8, ptr %55, i64 16
  %66 = load double, ptr %65, align 16, !tbaa !78
  %67 = fmul double %66, %53
  %68 = fneg double %67
  %69 = tail call noundef double @llvm.fma.f64(double %53, double %66, double %68)
  %70 = fadd double %59, %62
  %71 = tail call noundef double @llvm.roundeven.f64(double %70)
  %72 = fsub double %59, %71
  %73 = fadd double %62, %72
  %74 = getelementptr inbounds nuw i8, ptr %4, i64 16
  store double %73, ptr %74, align 8, !tbaa !79
  %75 = fadd double %64, %67
  %76 = fsub double %75, %64
  %77 = fsub double %67, %76
  %78 = getelementptr inbounds nuw i8, ptr %4, i64 32
  store double %77, ptr %78, align 8, !tbaa !78
  %79 = getelementptr inbounds nuw i8, ptr %4, i64 40
  store double %75, ptr %79, align 8, !tbaa !78
  %80 = getelementptr inbounds nuw i8, ptr %4, i64 24
  store double %69, ptr %80, align 8, !tbaa !80
  %81 = getelementptr inbounds nuw i8, ptr %55, i64 24
  %82 = load double, ptr %81, align 8, !tbaa !78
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
  %113 = getelementptr inbounds nuw { double, double }, ptr @_ZN17bucle_libm_rt_tan4math31range_reduction_double_internal17SIN_K_PI_OVER_128E, i64 %112
  %114 = add i32 %99, 64
  %115 = and i32 %114, 255
  %116 = zext nneg i32 %115 to i64
  %117 = getelementptr inbounds nuw { double, double }, ptr @_ZN17bucle_libm_rt_tan4math31range_reduction_double_internal17SIN_K_PI_OVER_128E, i64 %116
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
  %134 = load <2 x double>, ptr %113, align 16, !tbaa !78
  %135 = load <2 x double>, ptr %117, align 16, !tbaa !78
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
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #46
  store i8 0, ptr %5, align 8, !tbaa !81
  %161 = getelementptr inbounds nuw i8, ptr %5, i64 4
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 4 dereferenceable(20) %161, i8 0, i64 20, i1 false)
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #46
  %162 = getelementptr inbounds nuw i8, ptr %6, i64 4
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 4 dereferenceable(20) %162, i8 0, i64 20, i1 false)
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #46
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
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #46
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %2, ptr noundef nonnull align 8 dereferenceable(24) %5, ptr noundef nonnull align 8 dereferenceable(24) %5)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #46
  call fastcc void @_ZN13bucle_libm_rt6fputilL8polyevalINS0_11DyadicFloatILy128EEEJS3_S3_S3_S3_S3_S3_EEENS_3cpp9enable_ifIXgtstT_Ly8EES6_E4typeERKS6_SA_DpRKT0_(ptr dead_on_unwind writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %3, ptr noundef nonnull align 8 dereferenceable(24) %2, ptr noundef nonnull align 8 dereferenceable(24) @__const._ZN13bucle_libm_rt4math20sincos_eval_internal11sincos_evalERKNS_6fputil11DyadicFloatILy128EEERS4_S7_.SIN_COEFFS, ptr noundef nonnull align 8 dereferenceable(24) getelementptr inbounds nuw (i8, ptr @__const._ZN13bucle_libm_rt4math20sincos_eval_internal11sincos_evalERKNS_6fputil11DyadicFloatILy128EEERS4_S7_.SIN_COEFFS, i64 24), ptr noundef nonnull align 8 dereferenceable(24) getelementptr inbounds nuw (i8, ptr @__const._ZN13bucle_libm_rt4math20sincos_eval_internal11sincos_evalERKNS_6fputil11DyadicFloatILy128EEERS4_S7_.SIN_COEFFS, i64 48), ptr noundef nonnull align 8 dereferenceable(24) getelementptr inbounds nuw (i8, ptr @__const._ZN13bucle_libm_rt4math20sincos_eval_internal11sincos_evalERKNS_6fputil11DyadicFloatILy128EEERS4_S7_.SIN_COEFFS, i64 72), ptr noundef nonnull align 8 dereferenceable(24) getelementptr inbounds nuw (i8, ptr @__const._ZN13bucle_libm_rt4math20sincos_eval_internal11sincos_evalERKNS_6fputil11DyadicFloatILy128EEERS4_S7_.SIN_COEFFS, i64 96), ptr noundef nonnull align 8 dereferenceable(24) getelementptr inbounds nuw (i8, ptr @__const._ZN13bucle_libm_rt4math20sincos_eval_internal11sincos_evalERKNS_6fputil11DyadicFloatILy128EEERS4_S7_.SIN_COEFFS, i64 120), ptr noundef nonnull align 8 dereferenceable(24) getelementptr inbounds nuw (i8, ptr @__const._ZN13bucle_libm_rt4math20sincos_eval_internal11sincos_evalERKNS_6fputil11DyadicFloatILy128EEERS4_S7_.SIN_COEFFS, i64 144))
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %6, ptr noundef nonnull align 8 dereferenceable(24) %5, ptr noundef nonnull align 8 dereferenceable(24) %3)
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #46
  call fastcc void @_ZN13bucle_libm_rt6fputilL8polyevalINS0_11DyadicFloatILy128EEEJS3_S3_S3_S3_S3_S3_EEENS_3cpp9enable_ifIXgtstT_Ly8EES6_E4typeERKS6_SA_DpRKT0_(ptr dead_on_unwind writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %7, ptr noundef nonnull align 8 dereferenceable(24) %2, ptr noundef nonnull align 8 dereferenceable(24) @__const._ZN13bucle_libm_rt4math20sincos_eval_internal11sincos_evalERKNS_6fputil11DyadicFloatILy128EEERS4_S7_.COS_COEFFS, ptr noundef nonnull align 8 dereferenceable(24) getelementptr inbounds nuw (i8, ptr @__const._ZN13bucle_libm_rt4math20sincos_eval_internal11sincos_evalERKNS_6fputil11DyadicFloatILy128EEERS4_S7_.COS_COEFFS, i64 24), ptr noundef nonnull align 8 dereferenceable(24) getelementptr inbounds nuw (i8, ptr @__const._ZN13bucle_libm_rt4math20sincos_eval_internal11sincos_evalERKNS_6fputil11DyadicFloatILy128EEERS4_S7_.COS_COEFFS, i64 48), ptr noundef nonnull align 8 dereferenceable(24) getelementptr inbounds nuw (i8, ptr @__const._ZN13bucle_libm_rt4math20sincos_eval_internal11sincos_evalERKNS_6fputil11DyadicFloatILy128EEERS4_S7_.COS_COEFFS, i64 72), ptr noundef nonnull align 8 dereferenceable(24) getelementptr inbounds nuw (i8, ptr @__const._ZN13bucle_libm_rt4math20sincos_eval_internal11sincos_evalERKNS_6fputil11DyadicFloatILy128EEERS4_S7_.COS_COEFFS, i64 96), ptr noundef nonnull align 8 dereferenceable(24) getelementptr inbounds nuw (i8, ptr @__const._ZN13bucle_libm_rt4math20sincos_eval_internal11sincos_evalERKNS_6fputil11DyadicFloatILy128EEERS4_S7_.COS_COEFFS, i64 120), ptr noundef nonnull align 8 dereferenceable(24) getelementptr inbounds nuw (i8, ptr @__const._ZN13bucle_libm_rt4math20sincos_eval_internal11sincos_evalERKNS_6fputil11DyadicFloatILy128EEERS4_S7_.COS_COEFFS, i64 144))
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #46
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #46
  %167 = and i32 %99, 64
  %168 = icmp eq i32 %167, 0
  %169 = and i32 %99, 63
  %170 = sub nuw nsw i32 64, %169
  %171 = select i1 %168, i32 %169, i32 %170
  %172 = zext nneg i32 %171 to i64
  %173 = getelementptr inbounds nuw %"struct.bucle_libm_rt::fputil::DyadicFloat", ptr @_ZN17bucle_libm_rt_tan4math31range_reduction_double_internalL22SIN_K_PI_OVER_128_F128E, i64 %172
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %8, ptr noundef nonnull align 8 dereferenceable(24) %173, i64 24, i1 false), !tbaa.struct !83
  %174 = and i32 %99, 128
  %175 = icmp eq i32 %174, 0
  br i1 %175, label %177, label %176

176:                                              ; preds = %166
  store i8 1, ptr %8, align 8, !tbaa !81, !alias.scope !85
  br label %177

177:                                              ; preds = %176, %166
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #46
  %178 = select i1 %168, i32 %170, i32 %169
  %179 = zext nneg i32 %178 to i64
  %180 = getelementptr inbounds nuw %"struct.bucle_libm_rt::fputil::DyadicFloat", ptr @_ZN17bucle_libm_rt_tan4math31range_reduction_double_internalL22SIN_K_PI_OVER_128_F128E, i64 %179
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %9, ptr noundef nonnull align 8 dereferenceable(24) %180, i64 24, i1 false), !tbaa.struct !83
  %181 = and i32 %114, 128
  %182 = icmp eq i32 %181, 0
  br i1 %182, label %184, label %183

183:                                              ; preds = %177
  store i8 1, ptr %9, align 8, !tbaa !81, !alias.scope !88
  br label %184

184:                                              ; preds = %183, %177
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #46
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %11, ptr noundef nonnull align 8 dereferenceable(24) %8, ptr noundef nonnull align 8 dereferenceable(24) %7)
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %12, ptr noundef nonnull align 8 dereferenceable(24) %9, ptr noundef nonnull align 8 dereferenceable(24) %6)
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %10, ptr dead_on_return noundef nonnull %11, ptr dead_on_return noundef nonnull %12)
  %185 = call fastcc noundef double @_ZNK13bucle_libm_rt6fputil11DyadicFloatILy128EE7fast_asIdLb0EvEET_v(ptr noundef nonnull align 8 dereferenceable(24) %10)
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #46
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #46
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #46
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #46
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #46
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #46
  br label %186

186:                                              ; preds = %25, %27, %39, %96, %184
  %187 = phi double [ %26, %25 ], [ %28, %27 ], [ %157, %96 ], [ %185, %184 ], [ 0x7FF8000000000000, %39 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #46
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
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #46
  %14 = getelementptr inbounds nuw i8, ptr %3, i64 4
  %15 = bitcast double %1 to i64
  %16 = lshr i64 %15, 63
  %17 = trunc nuw nsw i64 %16 to i8
  store i8 %17, ptr %3, align 8, !tbaa !81
  %18 = lshr i64 %15, 52
  %19 = trunc nuw nsw i64 %18 to i32
  %20 = and i32 %19, 2047
  %21 = fcmp oeq double %1, 0.000000e+00
  %22 = icmp eq i32 %20, 0
  %23 = add nsw i32 %20, -1075
  %24 = select i1 %22, i32 -1074, i32 %23
  %25 = select i1 %21, i32 -52, i32 %24
  store i32 %25, ptr %14, align 4, !tbaa !91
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
  store i32 %35, ptr %14, align 4, !tbaa !91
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
  store i64 %38, ptr %66, align 8, !tbaa !84
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #46
  %68 = getelementptr inbounds nuw i8, ptr %4, i64 4
  store i8 0, ptr %4, align 8, !tbaa !81
  store i32 -122, ptr %68, align 4, !tbaa !91
  %69 = getelementptr inbounds nuw i8, ptr %4, i64 16
  %70 = getelementptr inbounds nuw i8, ptr %4, i64 8
  store i64 0, ptr %70, align 8
  store i64 -6703182060581543936, ptr %69, align 8, !tbaa !84
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %7, ptr noundef nonnull align 8 dereferenceable(24) %3, ptr noundef nonnull align 8 dereferenceable(24) %4)
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #46
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #46
  %71 = getelementptr inbounds nuw i8, ptr %5, i64 4
  store i8 1, ptr %5, align 8, !tbaa !81
  store i32 -174, ptr %71, align 4, !tbaa !91
  %72 = getelementptr inbounds nuw i8, ptr %5, i64 16
  %73 = getelementptr inbounds nuw i8, ptr %5, i64 8
  store i64 0, ptr %73, align 8
  store i64 -5953691042273255424, ptr %72, align 8, !tbaa !84
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %9, ptr noundef nonnull align 8 dereferenceable(24) %3, ptr noundef nonnull align 8 dereferenceable(24) %5)
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #46
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #46
  %74 = getelementptr inbounds nuw i8, ptr %6, i64 4
  store i8 1, ptr %6, align 8, !tbaa !81
  store i32 -226, ptr %74, align 4, !tbaa !91
  %75 = getelementptr inbounds nuw i8, ptr %6, i64 16
  %76 = getelementptr inbounds nuw i8, ptr %6, i64 8
  store i64 0, ptr %76, align 8
  store i64 -3809412908309651456, ptr %75, align 8, !tbaa !84
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %10, ptr noundef nonnull align 8 dereferenceable(24) %3, ptr noundef nonnull align 8 dereferenceable(24) %6)
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #46
  store i8 %65, ptr %8, align 8, !tbaa !81
  %77 = getelementptr inbounds nuw i8, ptr %8, i64 4
  store i32 %63, ptr %77, align 4, !tbaa !35
  %78 = getelementptr inbounds nuw i8, ptr %8, i64 8
  store i64 0, ptr %78, align 8
  %79 = getelementptr inbounds nuw i8, ptr %8, i64 16
  store i64 %51, ptr %79, align 8, !tbaa !84
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %12, ptr dead_on_return noundef nonnull %7, ptr dead_on_return noundef nonnull %8)
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %13, ptr dead_on_return noundef nonnull %9, ptr dead_on_return noundef nonnull %10)
  call void @llvm.lifetime.start.p0(ptr nonnull %11) #46
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %11, ptr dead_on_return noundef nonnull %12, ptr dead_on_return noundef nonnull %13)
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %0, ptr noundef nonnull align 8 dereferenceable(24) %11, ptr noundef nonnull align 8 dereferenceable(24) @__const._ZNK17bucle_libm_rt_tan4math31range_reduction_double_internal19LargeRangeReduction8accurateEv.PI_OVER_128_F128)
  call void @llvm.lifetime.end.p0(ptr nonnull %11) #46
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #46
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
  %13 = load double, ptr %12, align 8, !tbaa !77
  %14 = load i32, ptr %1, align 8, !tbaa !73
  %15 = zext i32 %14 to i64
  %16 = getelementptr inbounds nuw [4 x double], ptr @_ZN17bucle_libm_rt_tan4math31range_reduction_double_internalL24ONE_TWENTY_EIGHT_OVER_PIE, i64 %15
  %17 = getelementptr inbounds nuw i8, ptr %16, i64 24
  %18 = load double, ptr %17, align 8, !tbaa !78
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
  %45 = load double, ptr %44, align 8, !tbaa !80
  %46 = getelementptr inbounds nuw i8, ptr %4, i64 4
  %47 = bitcast double %45 to i64
  %48 = lshr i64 %47, 63
  %49 = trunc nuw nsw i64 %48 to i8
  store i8 %49, ptr %4, align 8, !tbaa !81
  %50 = lshr i64 %47, 52
  %51 = trunc nuw nsw i64 %50 to i32
  %52 = and i32 %51, 2047
  %53 = fcmp oeq double %45, 0.000000e+00
  %54 = icmp eq i32 %52, 0
  %55 = add nsw i32 %52, -1075
  %56 = select i1 %54, i32 -1074, i32 %55
  %57 = select i1 %53, i32 -52, i32 %56
  store i32 %57, ptr %46, align 4, !tbaa !91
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
  store i32 %67, ptr %46, align 4, !tbaa !91
  %68 = shl i64 %62, %65
  br label %69

69:                                               ; preds = %2, %64
  %70 = phi i64 [ %68, %64 ], [ 0, %2 ]
  %71 = getelementptr inbounds nuw i8, ptr %4, i64 16
  %72 = getelementptr inbounds nuw i8, ptr %4, i64 8
  store i64 0, ptr %72, align 8
  store i64 %70, ptr %71, align 8, !tbaa !84
  store i8 %22, ptr %5, align 8, !tbaa !81
  %73 = getelementptr inbounds nuw i8, ptr %5, i64 4
  store i32 %42, ptr %73, align 4, !tbaa !35
  %74 = getelementptr inbounds nuw i8, ptr %5, i64 8
  store i64 0, ptr %74, align 8
  %75 = getelementptr inbounds nuw i8, ptr %5, i64 16
  store i64 %43, ptr %75, align 8, !tbaa !84
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %3, ptr dead_on_return noundef nonnull %4, ptr dead_on_return noundef nonnull %5)
  %76 = getelementptr inbounds nuw i8, ptr %1, i64 32
  %77 = load double, ptr %76, align 8, !tbaa !96
  %78 = getelementptr inbounds nuw i8, ptr %7, i64 4
  %79 = bitcast double %77 to i64
  %80 = lshr i64 %79, 63
  %81 = trunc nuw nsw i64 %80 to i8
  store i8 %81, ptr %7, align 8, !tbaa !81
  %82 = lshr i64 %79, 52
  %83 = trunc nuw nsw i64 %82 to i32
  %84 = and i32 %83, 2047
  %85 = fcmp oeq double %77, 0.000000e+00
  %86 = icmp eq i32 %84, 0
  %87 = add nsw i32 %84, -1075
  %88 = select i1 %86, i32 -1074, i32 %87
  %89 = select i1 %85, i32 -52, i32 %88
  store i32 %89, ptr %78, align 4, !tbaa !91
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
  store i32 %99, ptr %78, align 4, !tbaa !91
  %100 = shl i64 %94, %97
  br label %101

101:                                              ; preds = %69, %96
  %102 = phi i64 [ %100, %96 ], [ 0, %69 ]
  %103 = getelementptr inbounds nuw i8, ptr %7, i64 16
  %104 = getelementptr inbounds nuw i8, ptr %7, i64 8
  store i64 0, ptr %104, align 8
  store i64 %102, ptr %103, align 8, !tbaa !84
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %6, ptr dead_on_return noundef nonnull %7, ptr dead_on_return noundef nonnull %3)
  %105 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %106 = load double, ptr %105, align 8, !tbaa !79
  %107 = getelementptr inbounds nuw i8, ptr %8, i64 4
  %108 = bitcast double %106 to i64
  %109 = lshr i64 %108, 63
  %110 = trunc nuw nsw i64 %109 to i8
  store i8 %110, ptr %8, align 8, !tbaa !81
  %111 = lshr i64 %108, 52
  %112 = trunc nuw nsw i64 %111 to i32
  %113 = and i32 %112, 2047
  %114 = fcmp oeq double %106, 0.000000e+00
  %115 = icmp eq i32 %113, 0
  %116 = add nsw i32 %113, -1075
  %117 = select i1 %115, i32 -1074, i32 %116
  %118 = select i1 %114, i32 -52, i32 %117
  store i32 %118, ptr %107, align 4, !tbaa !91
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
  store i32 %128, ptr %107, align 4, !tbaa !91
  %129 = shl i64 %123, %126
  br label %130

130:                                              ; preds = %101, %125
  %131 = phi i64 [ %129, %125 ], [ 0, %101 ]
  %132 = getelementptr inbounds nuw i8, ptr %8, i64 16
  %133 = getelementptr inbounds nuw i8, ptr %8, i64 8
  store i64 0, ptr %133, align 8
  store i64 %131, ptr %132, align 8, !tbaa !84
  %134 = getelementptr inbounds nuw i8, ptr %1, i64 40
  %135 = load double, ptr %134, align 8, !tbaa !97
  %136 = getelementptr inbounds nuw i8, ptr %9, i64 4
  %137 = bitcast double %135 to i64
  %138 = lshr i64 %137, 63
  %139 = trunc nuw nsw i64 %138 to i8
  store i8 %139, ptr %9, align 8, !tbaa !81
  %140 = lshr i64 %137, 52
  %141 = trunc nuw nsw i64 %140 to i32
  %142 = and i32 %141, 2047
  %143 = fcmp oeq double %135, 0.000000e+00
  %144 = icmp eq i32 %142, 0
  %145 = add nsw i32 %142, -1075
  %146 = select i1 %144, i32 -1074, i32 %145
  %147 = select i1 %143, i32 -52, i32 %146
  store i32 %147, ptr %136, align 4, !tbaa !91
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
  store i32 %157, ptr %136, align 4, !tbaa !91
  %158 = shl i64 %152, %155
  br label %159

159:                                              ; preds = %130, %154
  %160 = phi i64 [ %158, %154 ], [ 0, %130 ]
  %161 = getelementptr inbounds nuw i8, ptr %9, i64 16
  %162 = getelementptr inbounds nuw i8, ptr %9, i64 8
  store i64 0, ptr %162, align 8
  store i64 %160, ptr %161, align 8, !tbaa !84
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %11, ptr dead_on_return noundef nonnull %8, ptr dead_on_return noundef nonnull %9)
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #46
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %10, ptr dead_on_return noundef nonnull %11, ptr dead_on_return noundef nonnull %6)
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %0, ptr noundef nonnull align 8 dereferenceable(24) %10, ptr noundef nonnull align 8 dereferenceable(24) @__const._ZNK17bucle_libm_rt_tan4math31range_reduction_double_internal19LargeRangeReduction8accurateEv.PI_OVER_128_F128)
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #46
  ret void
}

; Function Attrs: inlinehint mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define internal fastcc void @_ZN13bucle_libm_rt6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind noalias nonnull writable writeonly sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 captures(none) initializes((0, 1), (4, 24)) %0, ptr noundef nonnull readonly align 8 captures(none) dereferenceable(24) %1, ptr noundef nonnull readonly align 8 captures(none) dereferenceable(24) %2) unnamed_addr #31 {
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 4
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %6 = load i8, ptr %1, align 8, !tbaa !81
  %7 = load i8, ptr %2, align 8, !tbaa !81
  %8 = xor i8 %7, %6
  %9 = and i8 %8, 1
  store i8 %9, ptr %0, align 8, !tbaa !81
  %10 = getelementptr inbounds nuw i8, ptr %1, i64 4
  %11 = load i32, ptr %10, align 4, !tbaa !91
  %12 = getelementptr inbounds nuw i8, ptr %2, i64 4
  %13 = load i32, ptr %12, align 4, !tbaa !91
  %14 = add i32 %13, %11
  %15 = add i32 %14, 128
  store i32 %15, ptr %4, align 4, !tbaa !91
  %16 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %17 = load i64, ptr %16, align 8, !tbaa !98
  %18 = icmp eq i64 %17, 0
  %19 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %20 = load i64, ptr %19, align 8
  %21 = icmp eq i64 %20, 0
  %22 = select i1 %18, i1 %21, i1 false
  br i1 %22, label %123, label %23

23:                                               ; preds = %3
  %24 = getelementptr inbounds nuw i8, ptr %2, i64 8
  %25 = load i64, ptr %24, align 8, !tbaa !98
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
  store i64 %116, ptr %117, align 8, !tbaa !84
  %118 = icmp sgt i64 %116, -1
  br i1 %118, label %119, label %124

119:                                              ; preds = %31
  %120 = add i32 %14, 127
  store i32 %120, ptr %4, align 4, !tbaa !91
  %121 = tail call i64 @llvm.fshl.i64(i64 %116, i64 %113, i64 1)
  %122 = shl i64 %113, 1
  store i64 %122, ptr %5, align 8
  store i64 %121, ptr %117, align 8, !tbaa !84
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
  call void @llvm.lifetime.start.p0(ptr nonnull %26) #46
  call void @llvm.lifetime.start.p0(ptr nonnull %25) #46, !noalias !100
  call void @llvm.lifetime.start.p0(ptr nonnull %24) #46, !noalias !103
  call void @llvm.lifetime.start.p0(ptr nonnull %23) #46, !noalias !106
  call void @llvm.lifetime.start.p0(ptr nonnull %22) #46, !noalias !109
  call void @llvm.lifetime.start.p0(ptr nonnull %20), !noalias !112
  call void @llvm.lifetime.start.p0(ptr nonnull %21), !noalias !112
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %20, ptr noundef nonnull readonly align 8 dereferenceable(24) %7, i64 24, i1 false), !tbaa.struct !83, !noalias !115
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %21, ptr noundef nonnull align 8 dereferenceable(24) %1, ptr noundef nonnull align 8 dereferenceable(24) %8), !noalias !112
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %22, ptr dead_on_return noundef nonnull %20, ptr dead_on_return noundef nonnull %21), !noalias !109
  call void @llvm.lifetime.end.p0(ptr nonnull %20), !noalias !112
  call void @llvm.lifetime.end.p0(ptr nonnull %21), !noalias !112
  call void @llvm.lifetime.start.p0(ptr nonnull %18), !noalias !109
  call void @llvm.lifetime.start.p0(ptr nonnull %19), !noalias !109
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %18, ptr noundef nonnull readonly align 8 dereferenceable(24) %6, i64 24, i1 false), !tbaa.struct !83, !noalias !118
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %19, ptr noundef nonnull align 8 dereferenceable(24) %1, ptr noundef nonnull align 8 dereferenceable(24) %22), !noalias !118
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %23, ptr dead_on_return noundef nonnull %18, ptr dead_on_return noundef nonnull %19), !noalias !106
  call void @llvm.lifetime.end.p0(ptr nonnull %18), !noalias !109
  call void @llvm.lifetime.end.p0(ptr nonnull %19), !noalias !109
  call void @llvm.lifetime.end.p0(ptr nonnull %22) #46, !noalias !109
  call void @llvm.lifetime.start.p0(ptr nonnull %16), !noalias !106
  call void @llvm.lifetime.start.p0(ptr nonnull %17), !noalias !106
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %16, ptr noundef nonnull readonly align 8 dereferenceable(24) %5, i64 24, i1 false), !tbaa.struct !83, !noalias !121
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %17, ptr noundef nonnull align 8 dereferenceable(24) %1, ptr noundef nonnull align 8 dereferenceable(24) %23), !noalias !121
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %24, ptr dead_on_return noundef nonnull %16, ptr dead_on_return noundef nonnull %17), !noalias !103
  call void @llvm.lifetime.end.p0(ptr nonnull %16), !noalias !106
  call void @llvm.lifetime.end.p0(ptr nonnull %17), !noalias !106
  call void @llvm.lifetime.end.p0(ptr nonnull %23) #46, !noalias !106
  call void @llvm.lifetime.start.p0(ptr nonnull %14), !noalias !103
  call void @llvm.lifetime.start.p0(ptr nonnull %15), !noalias !103
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %14, ptr noundef nonnull readonly align 8 dereferenceable(24) %4, i64 24, i1 false), !tbaa.struct !83, !noalias !124
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %15, ptr noundef nonnull align 8 dereferenceable(24) %1, ptr noundef nonnull align 8 dereferenceable(24) %24), !noalias !124
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %25, ptr dead_on_return noundef nonnull %14, ptr dead_on_return noundef nonnull %15), !noalias !100
  call void @llvm.lifetime.end.p0(ptr nonnull %14), !noalias !103
  call void @llvm.lifetime.end.p0(ptr nonnull %15), !noalias !103
  call void @llvm.lifetime.end.p0(ptr nonnull %24) #46, !noalias !103
  call void @llvm.lifetime.start.p0(ptr nonnull %12), !noalias !100
  call void @llvm.lifetime.start.p0(ptr nonnull %13), !noalias !100
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %12, ptr noundef nonnull readonly align 8 dereferenceable(24) %3, i64 24, i1 false), !tbaa.struct !83, !noalias !127
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %13, ptr noundef nonnull align 8 dereferenceable(24) %1, ptr noundef nonnull align 8 dereferenceable(24) %25), !noalias !127
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %26, ptr dead_on_return noundef nonnull %12, ptr dead_on_return noundef nonnull %13)
  call void @llvm.lifetime.end.p0(ptr nonnull %12), !noalias !100
  call void @llvm.lifetime.end.p0(ptr nonnull %13), !noalias !100
  call void @llvm.lifetime.end.p0(ptr nonnull %25) #46, !noalias !100
  call void @llvm.lifetime.start.p0(ptr nonnull %10)
  call void @llvm.lifetime.start.p0(ptr nonnull %11)
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %10, ptr noundef nonnull align 8 dereferenceable(24) %2, i64 24, i1 false), !tbaa.struct !83, !noalias !130
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %11, ptr noundef nonnull align 8 dereferenceable(24) %1, ptr noundef nonnull align 8 dereferenceable(24) %26), !noalias !130
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %0, ptr dead_on_return noundef nonnull %10, ptr dead_on_return noundef nonnull %11)
  call void @llvm.lifetime.end.p0(ptr nonnull %10)
  call void @llvm.lifetime.end.p0(ptr nonnull %11)
  call void @llvm.lifetime.end.p0(ptr nonnull %26) #46
  ret void
}

; Function Attrs: inlinehint mustprogress nofree norecurse nosync nounwind willreturn memory(read, argmem: readwrite, inaccessiblemem: write, target_mem0: none, target_mem1: none) uwtable
define internal fastcc void @_ZN13bucle_libm_rt6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind noalias nonnull writable writeonly sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 captures(none) initializes((0, 1), (4, 24)) %0, ptr dead_on_return noundef nonnull captures(none) %1, ptr dead_on_return noundef nonnull captures(none) %2) unnamed_addr #30 {
  %4 = alloca %"struct.bucle_libm_rt::cpp::array", align 8
  %5 = alloca %"struct.bucle_libm_rt::cpp::array", align 8
  %6 = alloca %"struct.bucle_libm_rt::cpp::array", align 8
  %7 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %8 = load i64, ptr %7, align 8, !tbaa !98
  %9 = icmp eq i64 %8, 0
  %10 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %11 = load i64, ptr %10, align 8
  %12 = icmp eq i64 %11, 0
  %13 = select i1 %9, i1 %12, i1 false
  br i1 %13, label %14, label %15

14:                                               ; preds = %3
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %0, ptr noundef nonnull align 8 dereferenceable(24) %2, i64 24, i1 false), !tbaa.struct !83
  br label %179

15:                                               ; preds = %3
  %16 = getelementptr inbounds nuw i8, ptr %2, i64 8
  %17 = load i64, ptr %16, align 8, !tbaa !98
  %18 = icmp eq i64 %17, 0
  %19 = getelementptr inbounds nuw i8, ptr %2, i64 16
  %20 = load i64, ptr %19, align 8
  %21 = icmp eq i64 %20, 0
  %22 = select i1 %18, i1 %21, i1 false
  br i1 %22, label %23, label %24

23:                                               ; preds = %15
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %0, ptr noundef nonnull align 8 dereferenceable(24) %1, i64 24, i1 false), !tbaa.struct !83
  br label %179

24:                                               ; preds = %15
  %25 = getelementptr inbounds nuw i8, ptr %1, i64 4
  %26 = load i32, ptr %25, align 4, !tbaa !91
  %27 = getelementptr inbounds nuw i8, ptr %2, i64 4
  %28 = load i32, ptr %27, align 4, !tbaa !91
  %29 = icmp sgt i32 %26, %28
  br i1 %29, label %30, label %49

30:                                               ; preds = %24
  %31 = sub i32 %26, %28
  %32 = icmp ult i32 %31, 128
  br i1 %32, label %33, label %48

33:                                               ; preds = %30
  store i32 %26, ptr %27, align 4, !tbaa !91
  call void @llvm.lifetime.start.p0(ptr nonnull %6)
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %6, ptr noundef nonnull align 8 dereferenceable(16) %16, i64 16, i1 false), !tbaa.struct !133
  %34 = zext nneg i32 %31 to i64
  %35 = lshr i64 %34, 6
  %36 = and i64 %34, 63
  %37 = icmp eq i64 %36, 0
  %38 = getelementptr inbounds nuw i64, ptr %6, i64 %35
  %39 = load i64, ptr %38, align 8, !tbaa !98, !noalias !134
  %40 = icmp eq i64 %35, 0
  %41 = getelementptr inbounds nuw i8, ptr %6, i64 8
  %42 = load i64, ptr %41, align 8
  %43 = select i1 %40, i64 %42, i64 0
  %44 = tail call i64 @llvm.fshr.i64(i64 %43, i64 %39, i64 %34)
  %45 = select i1 %37, i64 %39, i64 %44
  %46 = tail call i64 @llvm.fshr.i64(i64 0, i64 %43, i64 %34)
  %47 = select i1 %37, i64 %43, i64 %46
  store i64 %45, ptr %16, align 8
  store i64 %47, ptr %19, align 8, !tbaa !84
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
  store i32 %28, ptr %25, align 4, !tbaa !91
  call void @llvm.lifetime.start.p0(ptr nonnull %5)
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %5, ptr noundef nonnull align 8 dereferenceable(16) %7, i64 16, i1 false), !tbaa.struct !133
  %55 = zext nneg i32 %52 to i64
  %56 = lshr i64 %55, 6
  %57 = and i64 %55, 63
  %58 = icmp eq i64 %57, 0
  %59 = getelementptr inbounds nuw i64, ptr %5, i64 %56
  %60 = load i64, ptr %59, align 8, !tbaa !98, !noalias !137
  %61 = icmp eq i64 %56, 0
  %62 = getelementptr inbounds nuw i8, ptr %5, i64 8
  %63 = load i64, ptr %62, align 8
  %64 = select i1 %61, i64 %63, i64 0
  %65 = tail call i64 @llvm.fshr.i64(i64 %64, i64 %60, i64 %55)
  %66 = select i1 %58, i64 %60, i64 %65
  %67 = tail call i64 @llvm.fshr.i64(i64 0, i64 %64, i64 %55)
  %68 = select i1 %58, i64 %64, i64 %67
  store i64 %66, ptr %7, align 8
  store i64 %68, ptr %10, align 8, !tbaa !84
  call void @llvm.lifetime.end.p0(ptr nonnull %5)
  br label %70

69:                                               ; preds = %51
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 4 dereferenceable(20) %25, i8 0, i64 20, i1 false)
  br label %70

70:                                               ; preds = %69, %54, %48, %33, %49
  %71 = load i8, ptr %1, align 8, !tbaa !81
  %72 = load i8, ptr %2, align 8, !tbaa !81
  %73 = xor i8 %72, %71
  %74 = and i8 %73, 1
  %75 = icmp eq i8 %74, 0
  br i1 %75, label %76, label %105

76:                                               ; preds = %70
  %77 = load i32, ptr %25, align 4, !tbaa !91
  %78 = load i64, ptr %7, align 8
  %79 = load i64, ptr %10, align 8, !tbaa !84
  %80 = load i64, ptr %16, align 8, !tbaa !98
  %81 = tail call { i64, i1 } @llvm.uadd.with.overflow.i64(i64 %78, i64 %80)
  %82 = extractvalue { i64, i1 } %81, 1
  %83 = extractvalue { i64, i1 } %81, 0
  %84 = zext i1 %82 to i64
  %85 = load i64, ptr %19, align 8, !tbaa !98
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
  store i8 %71, ptr %0, align 8, !tbaa !81
  %102 = getelementptr inbounds nuw i8, ptr %0, i64 4
  store i32 %101, ptr %102, align 4, !tbaa !35
  %103 = getelementptr inbounds nuw i8, ptr %0, i64 8
  store i64 %100, ptr %103, align 8
  %104 = getelementptr inbounds nuw i8, ptr %0, i64 16
  store i64 %99, ptr %104, align 8, !tbaa !84
  br label %179

105:                                              ; preds = %70
  %106 = load i64, ptr %10, align 8, !tbaa !98
  %107 = load i64, ptr %19, align 8, !tbaa !98
  %108 = icmp eq i64 %106, %107
  %109 = load i64, ptr %7, align 8
  %110 = load i64, ptr %16, align 8, !tbaa !98, !noalias !140
  br i1 %108, label %111, label %113, !llvm.loop !143

111:                                              ; preds = %105
  %112 = icmp eq i64 %109, %110
  br i1 %112, label %117, label %113, !llvm.loop !143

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
  %135 = load i32, ptr %134, align 4, !tbaa !91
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
  store i64 %132, ptr %149, align 8, !tbaa !84
  %150 = icmp eq i32 %146, 0
  br i1 %150, label %169, label %151

151:                                              ; preds = %140
  %152 = lshr i64 %148, 6
  %153 = and i64 %148, 63
  %154 = icmp samesign ult i32 %146, 128
  tail call void @llvm.assume(i1 %154)
  %155 = xor i64 %152, 1
  %156 = getelementptr inbounds nuw i64, ptr %4, i64 %155
  %157 = load i64, ptr %156, align 8, !tbaa !98, !noalias !144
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
  store i8 %131, ptr %0, align 8, !tbaa !81
  %176 = getelementptr inbounds nuw i8, ptr %0, i64 4
  store i32 %175, ptr %176, align 4, !tbaa !35
  %177 = getelementptr inbounds nuw i8, ptr %0, i64 8
  store i64 %174, ptr %177, align 8
  %178 = getelementptr inbounds nuw i8, ptr %0, i64 16
  store i64 %173, ptr %178, align 8, !tbaa !84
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
  %6 = load i64, ptr %5, align 8, !tbaa !98
  %7 = icmp eq i64 %6, 0
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %9 = load i64, ptr %8, align 8
  %10 = icmp eq i64 %9, 0
  %11 = select i1 %7, i1 %10, i1 false
  br i1 %11, label %12, label %17

12:                                               ; preds = %1
  %13 = load i8, ptr %0, align 8, !tbaa !81
  %14 = zext i8 %13 to i64
  %15 = shl i64 %14, 63
  %16 = bitcast i64 %15 to double
  br label %143

17:                                               ; preds = %1
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 4
  %19 = load i32, ptr %18, align 4, !tbaa !91
  %20 = add i32 %19, 1150
  %21 = icmp sgt i32 %20, 2046
  br i1 %21, label %22, label %27

22:                                               ; preds = %17
  %23 = load i8, ptr %0, align 8, !tbaa !81
  %24 = trunc nuw i8 %23 to i1
  %25 = select i1 %24, double 0xFFE0000000000000, double 0x7FE0000000000000
  call void @llvm.lifetime.start.p0(ptr nonnull %4)
  store volatile double 2.000000e+00, ptr %4, align 8, !tbaa !78
  %.0..0..0..0. = load volatile double, ptr %4, align 8, !tbaa !78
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
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %3, ptr noundef nonnull align 8 dereferenceable(16) %5, i64 16, i1 false), !tbaa.struct !133, !noalias !147
  %35 = icmp eq i32 %30, 0
  br i1 %35, label %36, label %38

36:                                               ; preds = %34
  %37 = load i64, ptr %3, align 8, !noalias !147
  br label %51

38:                                               ; preds = %34
  %39 = zext nneg i32 %30 to i64
  %40 = lshr i64 %39, 6
  %41 = and i64 %39, 63
  %42 = icmp eq i64 %41, 0
  %43 = getelementptr inbounds nuw i64, ptr %3, i64 %40
  %44 = load i64, ptr %43, align 8, !tbaa !98, !noalias !150
  %45 = icmp eq i64 %40, 0
  %46 = getelementptr inbounds nuw i8, ptr %3, i64 8
  %47 = load i64, ptr %46, align 8, !noalias !147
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
  %56 = load i8, ptr %0, align 8, !tbaa !81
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
  store i64 1, ptr %2, align 8, !noalias !153
  %70 = getelementptr inbounds nuw i8, ptr %2, i64 8
  store i64 0, ptr %70, align 8, !tbaa !84, !noalias !153
  %71 = icmp eq i32 %66, 0
  br i1 %71, label %89, label %72

72:                                               ; preds = %68
  %73 = lshr i64 %69, 6
  %74 = and i64 %69, 63
  %75 = xor i64 %73, 1
  %76 = getelementptr inbounds nuw i64, ptr %2, i64 %75
  %77 = load i64, ptr %76, align 8, !tbaa !98, !noalias !156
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
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #46
  store i32 0, ptr %5, align 8, !tbaa !73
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
  store volatile double 1.000000e+00, ptr %4, align 8, !tbaa !78
  %.0..0..0..0. = load volatile double, ptr %4, align 8, !tbaa !78
  %27 = fadd double %.0..0..0..0., 0x8010000000000000
  store volatile double %27, ptr %4, align 8, !tbaa !78
  %.0..0..0..0.1 = load volatile double, ptr %4, align 8, !tbaa !78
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
  store i32 %45, ptr %5, align 8, !tbaa !73
  %46 = and i32 %43, 15
  %47 = add nuw nsw i32 %46, 1085
  %48 = zext nneg i32 %47 to i64
  %49 = shl nuw nsw i64 %48, 52
  %50 = and i64 %14, -9218868437227405313
  %51 = or disjoint i64 %49, %50
  %52 = bitcast i64 %51 to double
  store i64 %51, ptr %18, align 8, !tbaa !77
  %53 = zext i32 %45 to i64
  %54 = getelementptr inbounds nuw [4 x double], ptr @_ZN17bucle_libm_rt_tan4math31range_reduction_double_internalL24ONE_TWENTY_EIGHT_OVER_PIE, i64 %53
  %55 = load double, ptr %54, align 16, !tbaa !78
  %56 = fneg double %52
  %57 = fmul double %55, %56
  %58 = tail call noundef double @llvm.fma.f64(double %52, double %55, double %57)
  %59 = getelementptr inbounds nuw i8, ptr %54, i64 8
  %60 = load double, ptr %59, align 8, !tbaa !78
  %61 = fmul double %60, %52
  %62 = fneg double %61
  %63 = tail call noundef double @llvm.fma.f64(double %52, double %60, double %62)
  %64 = getelementptr inbounds nuw i8, ptr %54, i64 16
  %65 = load double, ptr %64, align 16, !tbaa !78
  %66 = fmul double %65, %52
  %67 = fneg double %66
  %68 = tail call noundef double @llvm.fma.f64(double %52, double %65, double %67)
  %69 = fadd double %58, %61
  %70 = tail call noundef double @llvm.roundeven.f64(double %69)
  %71 = fsub double %58, %70
  %72 = fadd double %61, %71
  %73 = getelementptr inbounds nuw i8, ptr %5, i64 16
  store double %72, ptr %73, align 8, !tbaa !79
  %74 = fadd double %63, %66
  %75 = fsub double %74, %63
  %76 = fsub double %66, %75
  %77 = getelementptr inbounds nuw i8, ptr %5, i64 32
  store double %76, ptr %77, align 8, !tbaa !78
  %78 = getelementptr inbounds nuw i8, ptr %5, i64 40
  store double %74, ptr %78, align 8, !tbaa !78
  %79 = getelementptr inbounds nuw i8, ptr %5, i64 24
  store double %68, ptr %79, align 8, !tbaa !80
  %80 = getelementptr inbounds nuw i8, ptr %54, i64 24
  %81 = load double, ptr %80, align 8, !tbaa !78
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
  %113 = getelementptr inbounds nuw { double, double }, ptr @_ZN17bucle_libm_rt_tan4math31range_reduction_double_internal17SIN_K_PI_OVER_128E, i64 %112
  %114 = add i32 %98, 64
  %115 = and i32 %114, 255
  %116 = zext nneg i32 %115 to i64
  %117 = getelementptr inbounds nuw { double, double }, ptr @_ZN17bucle_libm_rt_tan4math31range_reduction_double_internal17SIN_K_PI_OVER_128E, i64 %116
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
  %134 = load <2 x double>, ptr %113, align 16, !tbaa !78
  %135 = load <2 x double>, ptr %117, align 16, !tbaa !78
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
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #46
  store i8 0, ptr %6, align 8, !tbaa !81
  %161 = getelementptr inbounds nuw i8, ptr %6, i64 4
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 4 dereferenceable(20) %161, i8 0, i64 20, i1 false)
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #46
  %162 = getelementptr inbounds nuw i8, ptr %7, i64 4
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 4 dereferenceable(20) %162, i8 0, i64 20, i1 false)
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #46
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
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #46
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %2, ptr noundef nonnull align 8 dereferenceable(24) %6, ptr noundef nonnull align 8 dereferenceable(24) %6)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #46
  call fastcc void @_ZN13bucle_libm_rt6fputilL8polyevalINS0_11DyadicFloatILy128EEEJS3_S3_S3_S3_S3_S3_EEENS_3cpp9enable_ifIXgtstT_Ly8EES6_E4typeERKS6_SA_DpRKT0_(ptr dead_on_unwind writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %3, ptr noundef nonnull align 8 dereferenceable(24) %2, ptr noundef nonnull align 8 dereferenceable(24) @__const._ZN13bucle_libm_rt4math20sincos_eval_internal11sincos_evalERKNS_6fputil11DyadicFloatILy128EEERS4_S7_.SIN_COEFFS, ptr noundef nonnull align 8 dereferenceable(24) getelementptr inbounds nuw (i8, ptr @__const._ZN13bucle_libm_rt4math20sincos_eval_internal11sincos_evalERKNS_6fputil11DyadicFloatILy128EEERS4_S7_.SIN_COEFFS, i64 24), ptr noundef nonnull align 8 dereferenceable(24) getelementptr inbounds nuw (i8, ptr @__const._ZN13bucle_libm_rt4math20sincos_eval_internal11sincos_evalERKNS_6fputil11DyadicFloatILy128EEERS4_S7_.SIN_COEFFS, i64 48), ptr noundef nonnull align 8 dereferenceable(24) getelementptr inbounds nuw (i8, ptr @__const._ZN13bucle_libm_rt4math20sincos_eval_internal11sincos_evalERKNS_6fputil11DyadicFloatILy128EEERS4_S7_.SIN_COEFFS, i64 72), ptr noundef nonnull align 8 dereferenceable(24) getelementptr inbounds nuw (i8, ptr @__const._ZN13bucle_libm_rt4math20sincos_eval_internal11sincos_evalERKNS_6fputil11DyadicFloatILy128EEERS4_S7_.SIN_COEFFS, i64 96), ptr noundef nonnull align 8 dereferenceable(24) getelementptr inbounds nuw (i8, ptr @__const._ZN13bucle_libm_rt4math20sincos_eval_internal11sincos_evalERKNS_6fputil11DyadicFloatILy128EEERS4_S7_.SIN_COEFFS, i64 120), ptr noundef nonnull align 8 dereferenceable(24) getelementptr inbounds nuw (i8, ptr @__const._ZN13bucle_libm_rt4math20sincos_eval_internal11sincos_evalERKNS_6fputil11DyadicFloatILy128EEERS4_S7_.SIN_COEFFS, i64 144))
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %7, ptr noundef nonnull align 8 dereferenceable(24) %6, ptr noundef nonnull align 8 dereferenceable(24) %3)
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #46
  call fastcc void @_ZN13bucle_libm_rt6fputilL8polyevalINS0_11DyadicFloatILy128EEEJS3_S3_S3_S3_S3_S3_EEENS_3cpp9enable_ifIXgtstT_Ly8EES6_E4typeERKS6_SA_DpRKT0_(ptr dead_on_unwind writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %8, ptr noundef nonnull align 8 dereferenceable(24) %2, ptr noundef nonnull align 8 dereferenceable(24) @__const._ZN13bucle_libm_rt4math20sincos_eval_internal11sincos_evalERKNS_6fputil11DyadicFloatILy128EEERS4_S7_.COS_COEFFS, ptr noundef nonnull align 8 dereferenceable(24) getelementptr inbounds nuw (i8, ptr @__const._ZN13bucle_libm_rt4math20sincos_eval_internal11sincos_evalERKNS_6fputil11DyadicFloatILy128EEERS4_S7_.COS_COEFFS, i64 24), ptr noundef nonnull align 8 dereferenceable(24) getelementptr inbounds nuw (i8, ptr @__const._ZN13bucle_libm_rt4math20sincos_eval_internal11sincos_evalERKNS_6fputil11DyadicFloatILy128EEERS4_S7_.COS_COEFFS, i64 48), ptr noundef nonnull align 8 dereferenceable(24) getelementptr inbounds nuw (i8, ptr @__const._ZN13bucle_libm_rt4math20sincos_eval_internal11sincos_evalERKNS_6fputil11DyadicFloatILy128EEERS4_S7_.COS_COEFFS, i64 72), ptr noundef nonnull align 8 dereferenceable(24) getelementptr inbounds nuw (i8, ptr @__const._ZN13bucle_libm_rt4math20sincos_eval_internal11sincos_evalERKNS_6fputil11DyadicFloatILy128EEERS4_S7_.COS_COEFFS, i64 96), ptr noundef nonnull align 8 dereferenceable(24) getelementptr inbounds nuw (i8, ptr @__const._ZN13bucle_libm_rt4math20sincos_eval_internal11sincos_evalERKNS_6fputil11DyadicFloatILy128EEERS4_S7_.COS_COEFFS, i64 120), ptr noundef nonnull align 8 dereferenceable(24) getelementptr inbounds nuw (i8, ptr @__const._ZN13bucle_libm_rt4math20sincos_eval_internal11sincos_evalERKNS_6fputil11DyadicFloatILy128EEERS4_S7_.COS_COEFFS, i64 144))
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #46
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #46
  %167 = and i32 %98, 64
  %168 = icmp eq i32 %167, 0
  %169 = and i32 %98, 63
  %170 = sub nuw nsw i32 64, %169
  %171 = select i1 %168, i32 %169, i32 %170
  %172 = zext nneg i32 %171 to i64
  %173 = getelementptr inbounds nuw %"struct.bucle_libm_rt::fputil::DyadicFloat", ptr @_ZN17bucle_libm_rt_tan4math31range_reduction_double_internalL22SIN_K_PI_OVER_128_F128E, i64 %172
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %9, ptr noundef nonnull align 8 dereferenceable(24) %173, i64 24, i1 false), !tbaa.struct !83
  %174 = and i32 %98, 128
  %175 = icmp eq i32 %174, 0
  br i1 %175, label %176, label %177

176:                                              ; preds = %166
  store i8 1, ptr %9, align 8, !tbaa !81, !alias.scope !159
  br label %177

177:                                              ; preds = %176, %166
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #46
  %178 = select i1 %168, i32 %170, i32 %169
  %179 = zext nneg i32 %178 to i64
  %180 = getelementptr inbounds nuw %"struct.bucle_libm_rt::fputil::DyadicFloat", ptr @_ZN17bucle_libm_rt_tan4math31range_reduction_double_internalL22SIN_K_PI_OVER_128_F128E, i64 %179
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %10, ptr noundef nonnull align 8 dereferenceable(24) %180, i64 24, i1 false), !tbaa.struct !83
  %181 = and i32 %114, 128
  %182 = icmp eq i32 %181, 0
  br i1 %182, label %184, label %183

183:                                              ; preds = %177
  store i8 1, ptr %10, align 8, !tbaa !81, !alias.scope !162
  br label %184

184:                                              ; preds = %183, %177
  call void @llvm.lifetime.start.p0(ptr nonnull %11) #46
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %12, ptr noundef nonnull align 8 dereferenceable(24) %10, ptr noundef nonnull align 8 dereferenceable(24) %8)
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %13, ptr noundef nonnull align 8 dereferenceable(24) %9, ptr noundef nonnull align 8 dereferenceable(24) %7)
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %11, ptr dead_on_return noundef nonnull %12, ptr dead_on_return noundef nonnull %13)
  %185 = call fastcc noundef double @_ZNK13bucle_libm_rt6fputil11DyadicFloatILy128EE7fast_asIdLb0EvEET_v(ptr noundef nonnull align 8 dereferenceable(24) %11)
  call void @llvm.lifetime.end.p0(ptr nonnull %11) #46
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #46
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #46
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #46
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #46
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #46
  br label %186

186:                                              ; preds = %24, %26, %38, %95, %184
  %187 = phi double [ %185, %184 ], [ %.0..0..0..0.1, %26 ], [ %157, %95 ], [ 1.000000e+00, %24 ], [ 0x7FF8000000000000, %38 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #46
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
  %57 = load double, ptr %56, align 16, !tbaa !78
  %58 = select i1 %5, i64 24, i64 8
  %59 = getelementptr inbounds nuw i8, ptr %54, i64 %58
  %60 = load double, ptr %59, align 8, !tbaa !78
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
  %81 = load double, ptr %80, align 16, !tbaa !78
  %82 = getelementptr inbounds nuw i8, ptr %80, i64 8
  %83 = load double, ptr %82, align 8, !tbaa !78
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
  %131 = load double, ptr %130, align 8, !tbaa !165, !noalias !166
  %132 = fadd double %113, %131
  %133 = fsub double %132, %131
  %134 = fsub double %113, %133
  %135 = load double, ptr %129, align 16, !tbaa !169, !noalias !166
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
  %42 = load volatile float, ptr @_ZZN13bucle_libm_rt6fputil7generic15quick_get_roundEvE1x, align 4, !tbaa !170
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
  %56 = load volatile float, ptr @_ZZN13bucle_libm_rt6fputil7generic15quick_get_roundEvE1x, align 4, !tbaa !170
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
  call void @llvm.lifetime.start.p0(ptr nonnull %22) #46
  tail call void @llvm.experimental.noalias.scope.decl(metadata !172)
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
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #46, !noalias !172
  %282 = getelementptr inbounds nuw i8, ptr %6, i64 4
  %283 = bitcast double %93 to i64
  %284 = lshr i64 %283, 63
  %285 = trunc nuw nsw i64 %284 to i8
  store i8 %285, ptr %6, align 8, !tbaa !81, !noalias !172
  %286 = lshr i64 %283, 52
  %287 = trunc nuw nsw i64 %286 to i32
  %288 = and i32 %287, 2047
  %289 = fcmp oeq double %93, 0.000000e+00
  %290 = icmp eq i32 %288, 0
  %291 = add nsw i32 %288, -1075
  %292 = select i1 %290, i32 -1074, i32 %291
  %293 = select i1 %289, i32 -52, i32 %292
  store i32 %293, ptr %282, align 4, !tbaa !91, !noalias !172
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
  store i32 %303, ptr %282, align 4, !tbaa !91, !noalias !172
  %304 = shl i64 %298, %301
  br label %305

305:                                              ; preds = %300, %281
  %306 = phi i64 [ %304, %300 ], [ 0, %281 ]
  %307 = getelementptr inbounds nuw i8, ptr %6, i64 16
  %308 = getelementptr inbounds nuw i8, ptr %6, i64 8
  store i64 0, ptr %308, align 8, !noalias !172
  store i64 %306, ptr %307, align 8, !tbaa !84, !noalias !172
  %309 = getelementptr inbounds nuw i8, ptr %8, i64 4
  %310 = bitcast double %149 to i64
  %311 = lshr i64 %310, 63
  %312 = trunc nuw nsw i64 %311 to i8
  store i8 %312, ptr %8, align 8, !tbaa !81, !noalias !172
  %313 = lshr i64 %310, 52
  %314 = trunc nuw nsw i64 %313 to i32
  %315 = and i32 %314, 2047
  %316 = fcmp oeq double %149, 0.000000e+00
  %317 = icmp eq i32 %315, 0
  %318 = add nsw i32 %315, -1075
  %319 = select i1 %317, i32 -1074, i32 %318
  %320 = select i1 %316, i32 -52, i32 %319
  store i32 %320, ptr %309, align 4, !tbaa !91, !noalias !172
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
  store i32 %330, ptr %309, align 4, !tbaa !91, !noalias !172
  %331 = shl i64 %325, %328
  br label %332

332:                                              ; preds = %327, %305
  %333 = phi i64 [ %331, %327 ], [ 0, %305 ]
  %334 = getelementptr inbounds nuw i8, ptr %8, i64 16
  %335 = getelementptr inbounds nuw i8, ptr %8, i64 8
  store i64 0, ptr %335, align 8, !noalias !172
  store i64 %333, ptr %334, align 8, !tbaa !84, !noalias !172
  %336 = getelementptr inbounds nuw i8, ptr %9, i64 4
  %337 = bitcast double %150 to i64
  %338 = lshr i64 %337, 63
  %339 = trunc nuw nsw i64 %338 to i8
  store i8 %339, ptr %9, align 8, !tbaa !81, !noalias !172
  %340 = lshr i64 %337, 52
  %341 = trunc nuw nsw i64 %340 to i32
  %342 = and i32 %341, 2047
  %343 = fcmp oeq double %150, 0.000000e+00
  %344 = icmp eq i32 %342, 0
  %345 = add nsw i32 %342, -1075
  %346 = select i1 %344, i32 -1074, i32 %345
  %347 = select i1 %343, i32 -52, i32 %346
  store i32 %347, ptr %336, align 4, !tbaa !91, !noalias !172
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
  store i32 %357, ptr %336, align 4, !tbaa !91, !noalias !172
  %358 = shl i64 %352, %355
  br label %359

359:                                              ; preds = %354, %332
  %360 = phi i64 [ %358, %354 ], [ 0, %332 ]
  %361 = getelementptr inbounds nuw i8, ptr %9, i64 16
  %362 = getelementptr inbounds nuw i8, ptr %9, i64 8
  store i64 0, ptr %362, align 8, !noalias !172
  store i64 %360, ptr %361, align 8, !tbaa !84, !noalias !172
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %7, ptr dead_on_return noundef nonnull %8, ptr dead_on_return noundef nonnull %9), !noalias !172
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %5, ptr dead_on_return noundef nonnull %6, ptr dead_on_return noundef nonnull %7), !noalias !172
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #46, !noalias !172
  %363 = getelementptr inbounds nuw i8, ptr %11, i64 4
  %364 = lshr i64 %101, 63
  %365 = trunc nuw nsw i64 %364 to i8
  store i8 %365, ptr %11, align 8, !tbaa !81, !noalias !172
  %366 = lshr i64 %101, 52
  %367 = trunc nuw nsw i64 %366 to i32
  %368 = and i32 %367, 2047
  %369 = icmp eq i32 %368, 0
  %370 = add nsw i32 %368, -1150
  %371 = select i1 %369, i32 -1149, i32 %370
  store i32 %371, ptr %363, align 4, !tbaa !91, !noalias !172
  %372 = shl i64 %101, 11
  %373 = or i64 %372, -9223372036854775808
  %374 = getelementptr inbounds nuw i8, ptr %11, i64 16
  %375 = getelementptr inbounds nuw i8, ptr %11, i64 8
  store i64 0, ptr %375, align 8, !noalias !172
  store i64 %373, ptr %374, align 8, !tbaa !84, !noalias !172
  %376 = getelementptr inbounds nuw i8, ptr %13, i64 4
  %377 = lshr i64 %102, 63
  %378 = trunc nuw nsw i64 %377 to i8
  store i8 %378, ptr %13, align 8, !tbaa !81, !noalias !172
  %379 = lshr i64 %102, 52
  %380 = trunc nuw nsw i64 %379 to i32
  %381 = and i32 %380, 2047
  %382 = icmp eq i32 %72, 0
  %383 = icmp eq i32 %381, 0
  %384 = add nsw i32 %381, -1075
  %385 = select i1 %383, i32 -1074, i32 %384
  %386 = select i1 %382, i32 -52, i32 %385
  store i32 %386, ptr %376, align 4, !tbaa !91, !noalias !172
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
  store i32 %394, ptr %376, align 4, !tbaa !91, !noalias !172
  %395 = shl i64 %389, %392
  br label %396

396:                                              ; preds = %391, %359
  %397 = phi i64 [ %395, %391 ], [ 0, %359 ]
  %398 = getelementptr inbounds nuw i8, ptr %13, i64 16
  %399 = getelementptr inbounds nuw i8, ptr %13, i64 8
  store i64 0, ptr %399, align 8, !noalias !172
  store i64 %397, ptr %398, align 8, !tbaa !84, !noalias !172
  %400 = load i64, ptr %77, align 8, !tbaa !175, !noalias !172
  %401 = getelementptr inbounds nuw i8, ptr %14, i64 4
  %402 = lshr i64 %400, 63
  %403 = trunc nuw nsw i64 %402 to i8
  store i8 %403, ptr %14, align 8, !tbaa !81, !noalias !172
  %404 = lshr i64 %400, 52
  %405 = trunc nuw nsw i64 %404 to i32
  %406 = and i32 %405, 2047
  %407 = icmp eq i32 %406, 0
  %408 = add nsw i32 %406, -1075
  %409 = select i1 %407, i32 -1074, i32 %408
  %410 = select i1 %382, i32 -52, i32 %409
  store i32 %410, ptr %401, align 4, !tbaa !91, !noalias !172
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
  store i32 %418, ptr %401, align 4, !tbaa !91, !noalias !172
  %419 = shl i64 %413, %416
  br label %420

420:                                              ; preds = %415, %396
  %421 = phi i64 [ %419, %415 ], [ 0, %396 ]
  %422 = getelementptr inbounds nuw i8, ptr %14, i64 16
  %423 = getelementptr inbounds nuw i8, ptr %14, i64 8
  store i64 0, ptr %423, align 8, !noalias !172
  store i64 %421, ptr %422, align 8, !tbaa !84, !noalias !172
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %12, ptr dead_on_return noundef nonnull %13, ptr dead_on_return noundef nonnull %14), !noalias !172
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %10, ptr dead_on_return noundef nonnull %11, ptr dead_on_return noundef nonnull %12), !noalias !172
  call void @llvm.lifetime.start.p0(ptr nonnull %15) #46, !noalias !172
  %424 = getelementptr inbounds nuw i8, ptr %16, i64 4
  %425 = lshr i64 %103, 63
  %426 = trunc nuw nsw i64 %425 to i8
  store i8 %426, ptr %16, align 8, !tbaa !81, !noalias !172
  %427 = lshr i64 %103, 52
  %428 = trunc nuw nsw i64 %427 to i32
  %429 = and i32 %428, 2047
  %430 = icmp eq i32 %429, 0
  %431 = add nsw i32 %429, -1150
  %432 = select i1 %430, i32 -1149, i32 %431
  store i32 %432, ptr %424, align 4, !tbaa !91, !noalias !172
  %433 = shl i64 %103, 11
  %434 = or i64 %433, -9223372036854775808
  %435 = getelementptr inbounds nuw i8, ptr %16, i64 16
  %436 = getelementptr inbounds nuw i8, ptr %16, i64 8
  store i64 0, ptr %436, align 8, !noalias !172
  store i64 %434, ptr %435, align 8, !tbaa !84, !noalias !172
  %437 = getelementptr inbounds nuw i8, ptr %18, i64 4
  %438 = lshr i64 %104, 63
  %439 = trunc nuw nsw i64 %438 to i8
  store i8 %439, ptr %18, align 8, !tbaa !81, !noalias !172
  %440 = lshr i64 %104, 52
  %441 = trunc nuw nsw i64 %440 to i32
  %442 = and i32 %441, 2047
  %443 = icmp eq i32 %73, 0
  %444 = icmp eq i32 %442, 0
  %445 = add nsw i32 %442, -1075
  %446 = select i1 %444, i32 -1074, i32 %445
  %447 = select i1 %443, i32 -52, i32 %446
  store i32 %447, ptr %437, align 4, !tbaa !91, !noalias !172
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
  store i32 %455, ptr %437, align 4, !tbaa !91, !noalias !172
  %456 = shl i64 %450, %453
  br label %457

457:                                              ; preds = %452, %420
  %458 = phi i64 [ %456, %452 ], [ 0, %420 ]
  %459 = getelementptr inbounds nuw i8, ptr %18, i64 16
  %460 = getelementptr inbounds nuw i8, ptr %18, i64 8
  store i64 0, ptr %460, align 8, !noalias !172
  store i64 %458, ptr %459, align 8, !tbaa !84, !noalias !172
  %461 = load i64, ptr %83, align 8, !tbaa !175, !noalias !172
  %462 = getelementptr inbounds nuw i8, ptr %19, i64 4
  %463 = lshr i64 %461, 63
  %464 = trunc nuw nsw i64 %463 to i8
  store i8 %464, ptr %19, align 8, !tbaa !81, !noalias !172
  %465 = lshr i64 %461, 52
  %466 = trunc nuw nsw i64 %465 to i32
  %467 = and i32 %466, 2047
  %468 = icmp eq i32 %467, 0
  %469 = add nsw i32 %467, -1075
  %470 = select i1 %468, i32 -1074, i32 %469
  %471 = select i1 %443, i32 -52, i32 %470
  store i32 %471, ptr %462, align 4, !tbaa !91, !noalias !172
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
  store i32 %479, ptr %462, align 4, !tbaa !91, !noalias !172
  %480 = shl i64 %474, %477
  br label %481

481:                                              ; preds = %457, %476
  %482 = phi i64 [ %480, %476 ], [ 0, %457 ]
  %483 = getelementptr inbounds nuw i8, ptr %19, i64 16
  %484 = getelementptr inbounds nuw i8, ptr %19, i64 8
  store i64 0, ptr %484, align 8, !noalias !172
  store i64 %482, ptr %483, align 8, !tbaa !84, !noalias !172
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %17, ptr dead_on_return noundef nonnull %18, ptr dead_on_return noundef nonnull %19), !noalias !172
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %15, ptr dead_on_return noundef nonnull %16, ptr dead_on_return noundef nonnull %17), !noalias !172
  call void @llvm.lifetime.start.p0(ptr nonnull %20) #46, !noalias !172
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %20, ptr noundef nonnull align 8 dereferenceable(24) %10, ptr noundef nonnull align 8 dereferenceable(24) %15), !noalias !172
  call void @llvm.lifetime.start.p0(ptr nonnull %21) #46, !noalias !172
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #46, !noalias !177
  call fastcc void @_ZN13bucle_libm_rt6fputilL8polyevalINS0_11DyadicFloatILy128EEEJS3_S3_S3_S3_S3_S3_EEENS_3cpp9enable_ifIXgtstT_Ly8EES6_E4typeERKS6_SA_DpRKT0_(ptr dead_on_unwind writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %4, ptr noundef nonnull align 8 dereferenceable(24) %5, ptr noundef nonnull readonly align 8 dereferenceable(24) getelementptr inbounds nuw (i8, ptr @__const._ZN13bucle_libm_rt12_GLOBAL__N_116poly_approx_f128ERKNS_6fputil11DyadicFloatILy128EEE.COEFFS_128, i64 24), ptr noundef nonnull readonly align 8 dereferenceable(24) getelementptr inbounds nuw (i8, ptr @__const._ZN13bucle_libm_rt12_GLOBAL__N_116poly_approx_f128ERKNS_6fputil11DyadicFloatILy128EEE.COEFFS_128, i64 48), ptr noundef nonnull readonly align 8 dereferenceable(24) getelementptr inbounds nuw (i8, ptr @__const._ZN13bucle_libm_rt12_GLOBAL__N_116poly_approx_f128ERKNS_6fputil11DyadicFloatILy128EEE.COEFFS_128, i64 72), ptr noundef nonnull readonly align 8 dereferenceable(24) getelementptr inbounds nuw (i8, ptr @__const._ZN13bucle_libm_rt12_GLOBAL__N_116poly_approx_f128ERKNS_6fputil11DyadicFloatILy128EEE.COEFFS_128, i64 96), ptr noundef nonnull readonly align 8 dereferenceable(24) getelementptr inbounds nuw (i8, ptr @__const._ZN13bucle_libm_rt12_GLOBAL__N_116poly_approx_f128ERKNS_6fputil11DyadicFloatILy128EEE.COEFFS_128, i64 120), ptr noundef nonnull readonly align 8 dereferenceable(24) getelementptr inbounds nuw (i8, ptr @__const._ZN13bucle_libm_rt12_GLOBAL__N_116poly_approx_f128ERKNS_6fputil11DyadicFloatILy128EEE.COEFFS_128, i64 144), ptr noundef nonnull readonly align 8 dereferenceable(24) getelementptr inbounds nuw (i8, ptr @__const._ZN13bucle_libm_rt12_GLOBAL__N_116poly_approx_f128ERKNS_6fputil11DyadicFloatILy128EEE.COEFFS_128, i64 168)), !noalias !177
  call void @llvm.lifetime.start.p0(ptr nonnull %2), !noalias !177
  call void @llvm.lifetime.start.p0(ptr nonnull %3), !noalias !177
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %2, ptr noundef nonnull readonly align 16 dereferenceable(24) @__const._ZN13bucle_libm_rt12_GLOBAL__N_116poly_approx_f128ERKNS_6fputil11DyadicFloatILy128EEE.COEFFS_128, i64 24, i1 false), !tbaa.struct !83, !noalias !182
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %3, ptr noundef nonnull align 8 dereferenceable(24) %5, ptr noundef nonnull align 8 dereferenceable(24) %4), !noalias !182
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %21, ptr dead_on_return noundef nonnull %2, ptr dead_on_return noundef nonnull %3), !noalias !172
  call void @llvm.lifetime.end.p0(ptr nonnull %2), !noalias !177
  call void @llvm.lifetime.end.p0(ptr nonnull %3), !noalias !177
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #46, !noalias !177
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %22, ptr noundef nonnull align 8 dereferenceable(24) %20, ptr noundef nonnull align 8 dereferenceable(24) %21)
  %485 = getelementptr inbounds nuw i8, ptr %22, i64 4
  %486 = load i32, ptr %485, align 4, !tbaa !91, !alias.scope !172
  %487 = add i32 %486, %74
  store i32 %487, ptr %485, align 4, !tbaa !91, !alias.scope !172
  call void @llvm.lifetime.end.p0(ptr nonnull %21) #46, !noalias !172
  call void @llvm.lifetime.end.p0(ptr nonnull %20) #46, !noalias !172
  call void @llvm.lifetime.end.p0(ptr nonnull %15) #46, !noalias !172
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #46, !noalias !172
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #46, !noalias !172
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
  call void @llvm.lifetime.end.p0(ptr nonnull %22) #46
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
  store volatile double %0, ptr %27, align 8, !tbaa !78
  %.0..0..0..0. = load volatile double, ptr %27, align 8, !tbaa !78
  %48 = fadd double %.0..0..0..0., 0x10000000000000
  store volatile double %48, ptr %27, align 8, !tbaa !78
  %.0..0..0..0.1 = load volatile double, ptr %27, align 8, !tbaa !78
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
  store volatile double -1.000000e+00, ptr %26, align 8, !tbaa !78
  %.0..0..0..0.2 = load volatile double, ptr %26, align 8, !tbaa !78
  %55 = fadd double %.0..0..0..0.2, 0x10000000000000
  store volatile double %55, ptr %26, align 8, !tbaa !78
  %.0..0..0..0.3 = load volatile double, ptr %26, align 8, !tbaa !78
  call void @llvm.lifetime.end.p0(ptr nonnull %26)
  br label %713

56:                                               ; preds = %49
  %57 = icmp ult i64 %29, 9218868437227405312
  br i1 %57, label %58, label %66

58:                                               ; preds = %56
  %59 = load volatile float, ptr @_ZZN13bucle_libm_rt6fputil7generic15quick_get_roundEvE1x, align 4, !tbaa !170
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
  %82 = load double, ptr %81, align 8, !tbaa !185
  %83 = getelementptr inbounds nuw i8, ptr %80, i64 16
  %84 = load double, ptr %83, align 8, !tbaa !186
  %85 = and i64 %72, 63
  %86 = getelementptr inbounds nuw %"struct.bucle_libm_rt::fputil::TripleDouble", ptr @_ZN13bucle_libm_rtL9EXP2_MID2E, i64 %85
  %87 = getelementptr inbounds nuw i8, ptr %86, i64 8
  %88 = load double, ptr %87, align 8, !tbaa !185
  %89 = getelementptr inbounds nuw i8, ptr %86, i64 16
  %90 = load double, ptr %89, align 8, !tbaa !186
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
  call void @llvm.lifetime.start.p0(ptr nonnull %28) #46
  tail call void @llvm.experimental.noalias.scope.decl(metadata !187)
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
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #46, !noalias !187
  %249 = getelementptr inbounds nuw i8, ptr %7, i64 4
  %250 = bitcast double %107 to i64
  %251 = lshr i64 %250, 63
  %252 = trunc nuw nsw i64 %251 to i8
  store i8 %252, ptr %7, align 8, !tbaa !81, !noalias !187
  %253 = lshr i64 %250, 52
  %254 = trunc nuw nsw i64 %253 to i32
  %255 = and i32 %254, 2047
  %256 = fcmp oeq double %107, 0.000000e+00
  %257 = icmp eq i32 %255, 0
  %258 = add nsw i32 %255, -1075
  %259 = select i1 %257, i32 -1074, i32 %258
  %260 = select i1 %256, i32 -52, i32 %259
  store i32 %260, ptr %249, align 4, !tbaa !91, !noalias !187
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
  store i32 %270, ptr %249, align 4, !tbaa !91, !noalias !187
  %271 = shl i64 %265, %268
  br label %272

272:                                              ; preds = %267, %248
  %273 = phi i64 [ %271, %267 ], [ 0, %248 ]
  %274 = getelementptr inbounds nuw i8, ptr %7, i64 16
  %275 = getelementptr inbounds nuw i8, ptr %7, i64 8
  store i64 0, ptr %275, align 8, !noalias !187
  store i64 %273, ptr %274, align 8, !tbaa !84, !noalias !187
  %276 = getelementptr inbounds nuw i8, ptr %9, i64 4
  %277 = bitcast double %133 to i64
  %278 = lshr i64 %277, 63
  %279 = trunc nuw nsw i64 %278 to i8
  store i8 %279, ptr %9, align 8, !tbaa !81, !noalias !187
  %280 = lshr i64 %277, 52
  %281 = trunc nuw nsw i64 %280 to i32
  %282 = and i32 %281, 2047
  %283 = fcmp oeq double %133, 0.000000e+00
  %284 = icmp eq i32 %282, 0
  %285 = add nsw i32 %282, -1075
  %286 = select i1 %284, i32 -1074, i32 %285
  %287 = select i1 %283, i32 -52, i32 %286
  store i32 %287, ptr %276, align 4, !tbaa !91, !noalias !187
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
  store i32 %297, ptr %276, align 4, !tbaa !91, !noalias !187
  %298 = shl i64 %292, %295
  br label %299

299:                                              ; preds = %294, %272
  %300 = phi i64 [ %298, %294 ], [ 0, %272 ]
  %301 = getelementptr inbounds nuw i8, ptr %9, i64 16
  %302 = getelementptr inbounds nuw i8, ptr %9, i64 8
  store i64 0, ptr %302, align 8, !noalias !187
  store i64 %300, ptr %301, align 8, !tbaa !84, !noalias !187
  %303 = getelementptr inbounds nuw i8, ptr %10, i64 4
  %304 = bitcast double %134 to i64
  %305 = lshr i64 %304, 63
  %306 = trunc nuw nsw i64 %305 to i8
  store i8 %306, ptr %10, align 8, !tbaa !81, !noalias !187
  %307 = lshr i64 %304, 52
  %308 = trunc nuw nsw i64 %307 to i32
  %309 = and i32 %308, 2047
  %310 = fcmp oeq double %134, 0.000000e+00
  %311 = icmp eq i32 %309, 0
  %312 = add nsw i32 %309, -1075
  %313 = select i1 %311, i32 -1074, i32 %312
  %314 = select i1 %310, i32 -52, i32 %313
  store i32 %314, ptr %303, align 4, !tbaa !91, !noalias !187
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
  store i32 %324, ptr %303, align 4, !tbaa !91, !noalias !187
  %325 = shl i64 %319, %322
  br label %326

326:                                              ; preds = %321, %299
  %327 = phi i64 [ %325, %321 ], [ 0, %299 ]
  %328 = getelementptr inbounds nuw i8, ptr %10, i64 16
  %329 = getelementptr inbounds nuw i8, ptr %10, i64 8
  store i64 0, ptr %329, align 8, !noalias !187
  store i64 %327, ptr %328, align 8, !tbaa !84, !noalias !187
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %8, ptr dead_on_return noundef nonnull %9, ptr dead_on_return noundef nonnull %10), !noalias !187
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %6, ptr dead_on_return noundef nonnull %7, ptr dead_on_return noundef nonnull %8), !noalias !187
  call void @llvm.lifetime.start.p0(ptr nonnull %11) #46, !noalias !187
  %330 = load i64, ptr %83, align 8, !tbaa !186, !noalias !187
  %331 = getelementptr inbounds nuw i8, ptr %12, i64 4
  %332 = lshr i64 %330, 63
  %333 = trunc nuw nsw i64 %332 to i8
  store i8 %333, ptr %12, align 8, !tbaa !81, !noalias !187
  %334 = lshr i64 %330, 52
  %335 = trunc nuw nsw i64 %334 to i32
  %336 = and i32 %335, 2047
  %337 = icmp eq i32 %336, 0
  %338 = add nsw i32 %336, -1150
  %339 = select i1 %337, i32 -1149, i32 %338
  store i32 %339, ptr %331, align 4, !tbaa !91, !noalias !187
  %340 = shl i64 %330, 11
  %341 = or i64 %340, -9223372036854775808
  %342 = getelementptr inbounds nuw i8, ptr %12, i64 16
  %343 = getelementptr inbounds nuw i8, ptr %12, i64 8
  store i64 0, ptr %343, align 8, !noalias !187
  store i64 %341, ptr %342, align 8, !tbaa !84, !noalias !187
  %344 = load i64, ptr %81, align 8, !tbaa !185, !noalias !187
  %345 = getelementptr inbounds nuw i8, ptr %14, i64 4
  %346 = lshr i64 %344, 63
  %347 = trunc nuw nsw i64 %346 to i8
  store i8 %347, ptr %14, align 8, !tbaa !81, !noalias !187
  %348 = lshr i64 %344, 52
  %349 = trunc nuw nsw i64 %348 to i32
  %350 = and i32 %349, 2047
  %351 = icmp eq i32 %76, 0
  %352 = icmp eq i32 %350, 0
  %353 = add nsw i32 %350, -1075
  %354 = select i1 %352, i32 -1074, i32 %353
  %355 = select i1 %351, i32 -52, i32 %354
  store i32 %355, ptr %345, align 4, !tbaa !91, !noalias !187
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
  store i32 %363, ptr %345, align 4, !tbaa !91, !noalias !187
  %364 = shl i64 %358, %361
  br label %365

365:                                              ; preds = %360, %326
  %366 = phi i64 [ %364, %360 ], [ 0, %326 ]
  %367 = getelementptr inbounds nuw i8, ptr %14, i64 16
  %368 = getelementptr inbounds nuw i8, ptr %14, i64 8
  store i64 0, ptr %368, align 8, !noalias !187
  store i64 %366, ptr %367, align 8, !tbaa !84, !noalias !187
  %369 = load i64, ptr %80, align 8, !tbaa !175, !noalias !187
  %370 = getelementptr inbounds nuw i8, ptr %15, i64 4
  %371 = lshr i64 %369, 63
  %372 = trunc nuw nsw i64 %371 to i8
  store i8 %372, ptr %15, align 8, !tbaa !81, !noalias !187
  %373 = lshr i64 %369, 52
  %374 = trunc nuw nsw i64 %373 to i32
  %375 = and i32 %374, 2047
  %376 = icmp eq i32 %375, 0
  %377 = add nsw i32 %375, -1075
  %378 = select i1 %376, i32 -1074, i32 %377
  %379 = select i1 %351, i32 -52, i32 %378
  store i32 %379, ptr %370, align 4, !tbaa !91, !noalias !187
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
  store i32 %387, ptr %370, align 4, !tbaa !91, !noalias !187
  %388 = shl i64 %382, %385
  br label %389

389:                                              ; preds = %384, %365
  %390 = phi i64 [ %388, %384 ], [ 0, %365 ]
  %391 = getelementptr inbounds nuw i8, ptr %15, i64 16
  %392 = getelementptr inbounds nuw i8, ptr %15, i64 8
  store i64 0, ptr %392, align 8, !noalias !187
  store i64 %390, ptr %391, align 8, !tbaa !84, !noalias !187
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %13, ptr dead_on_return noundef nonnull %14, ptr dead_on_return noundef nonnull %15), !noalias !187
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %11, ptr dead_on_return noundef nonnull %12, ptr dead_on_return noundef nonnull %13), !noalias !187
  call void @llvm.lifetime.start.p0(ptr nonnull %16) #46, !noalias !187
  %393 = load i64, ptr %89, align 8, !tbaa !186, !noalias !187
  %394 = getelementptr inbounds nuw i8, ptr %17, i64 4
  %395 = lshr i64 %393, 63
  %396 = trunc nuw nsw i64 %395 to i8
  store i8 %396, ptr %17, align 8, !tbaa !81, !noalias !187
  %397 = lshr i64 %393, 52
  %398 = trunc nuw nsw i64 %397 to i32
  %399 = and i32 %398, 2047
  %400 = icmp eq i32 %399, 0
  %401 = add nsw i32 %399, -1150
  %402 = select i1 %400, i32 -1149, i32 %401
  store i32 %402, ptr %394, align 4, !tbaa !91, !noalias !187
  %403 = shl i64 %393, 11
  %404 = or i64 %403, -9223372036854775808
  %405 = getelementptr inbounds nuw i8, ptr %17, i64 16
  %406 = getelementptr inbounds nuw i8, ptr %17, i64 8
  store i64 0, ptr %406, align 8, !noalias !187
  store i64 %404, ptr %405, align 8, !tbaa !84, !noalias !187
  %407 = load i64, ptr %87, align 8, !tbaa !185, !noalias !187
  %408 = getelementptr inbounds nuw i8, ptr %19, i64 4
  %409 = lshr i64 %407, 63
  %410 = trunc nuw nsw i64 %409 to i8
  store i8 %410, ptr %19, align 8, !tbaa !81, !noalias !187
  %411 = lshr i64 %407, 52
  %412 = trunc nuw nsw i64 %411 to i32
  %413 = and i32 %412, 2047
  %414 = icmp eq i32 %77, 0
  %415 = icmp eq i32 %413, 0
  %416 = add nsw i32 %413, -1075
  %417 = select i1 %415, i32 -1074, i32 %416
  %418 = select i1 %414, i32 -52, i32 %417
  store i32 %418, ptr %408, align 4, !tbaa !91, !noalias !187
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
  store i32 %426, ptr %408, align 4, !tbaa !91, !noalias !187
  %427 = shl i64 %421, %424
  br label %428

428:                                              ; preds = %423, %389
  %429 = phi i64 [ %427, %423 ], [ 0, %389 ]
  %430 = getelementptr inbounds nuw i8, ptr %19, i64 16
  %431 = getelementptr inbounds nuw i8, ptr %19, i64 8
  store i64 0, ptr %431, align 8, !noalias !187
  store i64 %429, ptr %430, align 8, !tbaa !84, !noalias !187
  %432 = load i64, ptr %86, align 8, !tbaa !175, !noalias !187
  %433 = getelementptr inbounds nuw i8, ptr %20, i64 4
  %434 = lshr i64 %432, 63
  %435 = trunc nuw nsw i64 %434 to i8
  store i8 %435, ptr %20, align 8, !tbaa !81, !noalias !187
  %436 = lshr i64 %432, 52
  %437 = trunc nuw nsw i64 %436 to i32
  %438 = and i32 %437, 2047
  %439 = icmp eq i32 %438, 0
  %440 = add nsw i32 %438, -1075
  %441 = select i1 %439, i32 -1074, i32 %440
  %442 = select i1 %414, i32 -52, i32 %441
  store i32 %442, ptr %433, align 4, !tbaa !91, !noalias !187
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
  store i32 %450, ptr %433, align 4, !tbaa !91, !noalias !187
  %451 = shl i64 %445, %448
  br label %452

452:                                              ; preds = %447, %428
  %453 = phi i64 [ %451, %447 ], [ 0, %428 ]
  %454 = getelementptr inbounds nuw i8, ptr %20, i64 16
  %455 = getelementptr inbounds nuw i8, ptr %20, i64 8
  store i64 0, ptr %455, align 8, !noalias !187
  store i64 %453, ptr %454, align 8, !tbaa !84, !noalias !187
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %18, ptr dead_on_return noundef nonnull %19, ptr dead_on_return noundef nonnull %20), !noalias !187
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %16, ptr dead_on_return noundef nonnull %17, ptr dead_on_return noundef nonnull %18), !noalias !187
  call void @llvm.lifetime.start.p0(ptr nonnull %21) #46, !noalias !187
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %21, ptr noundef nonnull align 8 dereferenceable(24) %11, ptr noundef nonnull align 8 dereferenceable(24) %16), !noalias !187
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #46, !noalias !190
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(40) %2, i8 0, i64 32, i1 false), !noalias !190
  br label %456

456:                                              ; preds = %474, %452
  %457 = phi i64 [ 0, %452 ], [ %475, %474 ]
  %458 = phi i64 [ 0, %452 ], [ %476, %474 ]
  %459 = phi ptr [ getelementptr inbounds nuw (i8, ptr @.str.132, i64 2), %452 ], [ %477, %474 ]
  %460 = load i8, ptr %459, align 1, !tbaa !84, !noalias !190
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
  %467 = load i32, ptr %466, align 4, !noalias !195
  br label %_ZN13bucle_libm_rt8internalL15b36_char_to_intEc.exit.i

_ZN13bucle_libm_rt8internalL15b36_char_to_intEc.exit.i: ; preds = %464, %461
  %468 = phi i32 [ %467, %464 ], [ 0, %461 ]
  %469 = icmp samesign ult i32 %468, 16
  %470 = trunc nuw nsw i32 %468 to i8
  tail call void @llvm.assume(i1 %469), !noalias !187
  %471 = icmp ult i64 %458, 32
  tail call void @llvm.assume(i1 %471), !noalias !187
  %472 = getelementptr inbounds nuw i8, ptr %2, i64 %458
  store i8 %470, ptr %472, align 1, !tbaa !84, !noalias !190
  %473 = add nuw nsw i64 %458, 1
  br label %474

474:                                              ; preds = %_ZN13bucle_libm_rt8internalL15b36_char_to_intEc.exit.i, %456
  %475 = phi i64 [ %457, %456 ], [ %473, %_ZN13bucle_libm_rt8internalL15b36_char_to_intEc.exit.i ]
  %476 = phi i64 [ %458, %456 ], [ %473, %_ZN13bucle_libm_rt8internalL15b36_char_to_intEc.exit.i ]
  %477 = getelementptr inbounds nuw i8, ptr %459, i64 1
  br label %456, !llvm.loop !196

478:                                              ; preds = %456
  %479 = sub nsw i32 -127, %78
  %480 = getelementptr inbounds nuw i8, ptr %2, i64 32
  store i64 %457, ptr %480, align 8, !noalias !190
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
  %492 = load i8, ptr %484, align 1, !tbaa !84, !noalias !190
  %493 = zext i8 %492 to i64
  %494 = getelementptr inbounds nuw i8, ptr %484, i64 1
  %495 = load i8, ptr %494, align 1, !tbaa !84, !noalias !190
  %496 = zext i8 %495 to i64
  %497 = getelementptr inbounds nuw i8, ptr %484, i64 2
  %498 = load i8, ptr %497, align 1, !tbaa !84, !noalias !190
  %499 = zext i8 %498 to i64
  %500 = getelementptr inbounds nuw i8, ptr %484, i64 3
  %501 = load i8, ptr %500, align 1, !tbaa !84, !noalias !190
  %502 = zext i8 %501 to i64
  %503 = getelementptr inbounds nuw i8, ptr %484, i64 4
  %504 = load i8, ptr %503, align 1, !tbaa !84, !noalias !190
  %505 = zext i8 %504 to i64
  %506 = getelementptr inbounds nuw i8, ptr %484, i64 5
  %507 = shl nuw nsw i64 %493, 20
  %508 = shl nuw nsw i64 %496, 16
  %509 = add nuw nsw i64 %507, %508
  %510 = shl nuw nsw i64 %499, 12
  %511 = shl nuw nsw i64 %502, 8
  %512 = add nuw nsw i64 %511, %510
  %513 = add nuw nsw i64 %512, %509
  %514 = load i8, ptr %506, align 1, !tbaa !84, !noalias !190
  %515 = zext i8 %514 to i64
  %516 = or disjoint i64 %513, %515
  %517 = getelementptr inbounds nuw i8, ptr %484, i64 6
  %518 = load i8, ptr %517, align 1, !tbaa !84, !noalias !190
  %519 = zext i8 %518 to i64
  %520 = getelementptr inbounds nuw i8, ptr %484, i64 7
  %521 = shl nuw nsw i64 %505, 12
  %522 = shl nuw nsw i64 %516, 8
  %523 = add nuw nsw i64 %521, %522
  %524 = shl nuw nsw i64 %519, 4
  %525 = load i8, ptr %520, align 1, !tbaa !84, !noalias !190
  %526 = zext i8 %525 to i64
  %527 = add nuw nsw i64 %524, %526
  %528 = add nuw i64 %527, %523
  %529 = icmp eq i64 %491, 8
  br i1 %529, label %571, label %530, !llvm.loop !197

530:                                              ; preds = %490
  %531 = getelementptr inbounds nuw i8, ptr %484, i64 8
  %532 = load i8, ptr %531, align 1, !tbaa !84, !noalias !190
  %533 = zext i8 %532 to i64
  %534 = getelementptr inbounds nuw i8, ptr %484, i64 9
  %535 = shl i64 %528, 8
  %536 = shl nuw nsw i64 %533, 4
  %537 = add i64 %536, %535
  %538 = load i8, ptr %534, align 1, !tbaa !84, !noalias !190
  %539 = zext i8 %538 to i64
  %540 = add i64 %537, %539
  %541 = getelementptr inbounds nuw i8, ptr %484, i64 10
  %542 = load i8, ptr %541, align 1, !tbaa !84, !noalias !190
  %543 = zext i8 %542 to i64
  %544 = getelementptr inbounds nuw i8, ptr %484, i64 11
  %545 = load i8, ptr %544, align 1, !tbaa !84, !noalias !190
  %546 = zext i8 %545 to i64
  %547 = getelementptr inbounds nuw i8, ptr %484, i64 12
  %548 = load i8, ptr %547, align 1, !tbaa !84, !noalias !190
  %549 = zext i8 %548 to i64
  %550 = getelementptr inbounds nuw i8, ptr %484, i64 13
  %551 = shl i64 %540, 16
  %552 = shl nuw nsw i64 %543, 12
  %553 = shl nuw nsw i64 %546, 8
  %554 = add nuw nsw i64 %553, %552
  %555 = add i64 %554, %551
  %556 = load i8, ptr %550, align 1, !tbaa !84, !noalias !190
  %557 = zext i8 %556 to i64
  %558 = or disjoint i64 %555, %557
  %559 = getelementptr inbounds nuw i8, ptr %484, i64 14
  %560 = load i8, ptr %559, align 1, !tbaa !84, !noalias !190
  %561 = zext i8 %560 to i64
  %562 = getelementptr inbounds nuw i8, ptr %484, i64 15
  %563 = shl nuw nsw i64 %549, 12
  %564 = shl i64 %558, 8
  %565 = add i64 %563, %564
  %566 = shl nuw nsw i64 %561, 4
  %567 = load i8, ptr %562, align 1, !tbaa !84, !noalias !190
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
  tail call void @llvm.assume(i1 %577), !noalias !187
  br label %578

578:                                              ; preds = %578, %574
  %579 = phi i64 [ %585, %578 ], [ %575, %574 ]
  %580 = phi ptr [ %586, %578 ], [ %576, %574 ]
  %581 = phi i64 [ %587, %578 ], [ 0, %574 ]
  %582 = shl i64 %579, 4
  %583 = load i8, ptr %580, align 1, !tbaa !84, !noalias !190
  %584 = zext i8 %583 to i64
  %585 = add i64 %582, %584
  %586 = getelementptr inbounds nuw i8, ptr %580, i64 1
  %587 = add nuw nsw i64 %581, 1
  %588 = icmp eq i64 %587, %488
  br i1 %588, label %.loopexit4.i, label %578, !llvm.loop !198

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
  %603 = load i8, ptr %601, align 1, !tbaa !84, !noalias !190
  %604 = zext i8 %603 to i64
  %605 = getelementptr inbounds nuw i8, ptr %601, i64 1
  %606 = shl i64 %600, 8
  %607 = shl nuw nsw i64 %604, 4
  %608 = add i64 %607, %606
  %609 = load i8, ptr %605, align 1, !tbaa !84, !noalias !190
  %610 = zext i8 %609 to i64
  %611 = add i64 %608, %610
  %612 = getelementptr inbounds nuw i8, ptr %601, i64 2
  %613 = load i8, ptr %612, align 1, !tbaa !84, !noalias !190
  %614 = zext i8 %613 to i64
  %615 = getelementptr inbounds nuw i8, ptr %601, i64 3
  %616 = load i8, ptr %615, align 1, !tbaa !84, !noalias !190
  %617 = zext i8 %616 to i64
  %618 = getelementptr inbounds nuw i8, ptr %601, i64 4
  %619 = load i8, ptr %618, align 1, !tbaa !84, !noalias !190
  %620 = zext i8 %619 to i64
  %621 = getelementptr inbounds nuw i8, ptr %601, i64 5
  %622 = shl i64 %611, 16
  %623 = shl nuw nsw i64 %614, 12
  %624 = shl nuw nsw i64 %617, 8
  %625 = add nuw nsw i64 %624, %623
  %626 = add i64 %625, %622
  %627 = load i8, ptr %621, align 1, !tbaa !84, !noalias !190
  %628 = zext i8 %627 to i64
  %629 = or disjoint i64 %626, %628
  %630 = getelementptr inbounds nuw i8, ptr %601, i64 6
  %631 = load i8, ptr %630, align 1, !tbaa !84, !noalias !190
  %632 = zext i8 %631 to i64
  %633 = getelementptr inbounds nuw i8, ptr %601, i64 7
  %634 = shl nuw nsw i64 %620, 12
  %635 = shl i64 %629, 8
  %636 = add i64 %634, %635
  %637 = shl nuw nsw i64 %632, 4
  %638 = load i8, ptr %633, align 1, !tbaa !84, !noalias !190
  %639 = zext i8 %638 to i64
  %640 = add nuw nsw i64 %637, %639
  %641 = add i64 %640, %636
  %642 = getelementptr inbounds nuw i8, ptr %601, i64 8
  %643 = add i64 %602, 8
  %644 = icmp eq i64 %643, %598
  br i1 %644, label %645, label %599, !llvm.loop !200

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
  tail call void @llvm.assume(i1 %653), !noalias !187
  br label %654

654:                                              ; preds = %654, %650
  %655 = phi i64 [ %661, %654 ], [ %651, %650 ]
  %656 = phi ptr [ %662, %654 ], [ %652, %650 ]
  %657 = phi i64 [ %663, %654 ], [ 0, %650 ]
  %658 = shl i64 %655, 4
  %659 = load i8, ptr %656, align 1, !tbaa !84, !noalias !190
  %660 = zext i8 %659 to i64
  %661 = add i64 %658, %660
  %662 = getelementptr inbounds nuw i8, ptr %656, i64 1
  %663 = add nuw nsw i64 %657, 1
  %664 = icmp eq i64 %663, %595
  br i1 %664, label %_ZN13bucle_libm_rt8internal17parse_with_prefixINS_6BigIntILy128ELb0EyEEEET_PKc.exit, label %654, !llvm.loop !201

_ZN13bucle_libm_rt8internal17parse_with_prefixINS_6BigIntILy128ELb0EyEEEET_PKc.exit: ; preds = %654, %478, %.loopexit4.i, %645
  %665 = phi i64 [ %589, %.loopexit4.i ], [ 0, %478 ], [ %589, %645 ], [ %589, %654 ]
  %666 = phi i64 [ 0, %.loopexit4.i ], [ 0, %478 ], [ %641, %645 ], [ %661, %654 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #46, !noalias !190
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
  call void @llvm.lifetime.start.p0(ptr nonnull %5), !noalias !187
  store i64 %665, ptr %5, align 8, !noalias !187
  %679 = getelementptr inbounds nuw i8, ptr %5, i64 8
  store i64 %666, ptr %679, align 8, !tbaa !84, !noalias !187
  %680 = icmp eq i32 %676, 0
  br i1 %680, label %699, label %681

681:                                              ; preds = %670
  %682 = lshr i64 %678, 6
  %683 = and i64 %678, 63
  %684 = icmp samesign ult i32 %676, 128
  tail call void @llvm.assume(i1 %684)
  %685 = xor i64 %682, 1
  %686 = getelementptr inbounds nuw i64, ptr %5, i64 %685
  %687 = load i64, ptr %686, align 8, !tbaa !98, !noalias !202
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
  call void @llvm.lifetime.end.p0(ptr nonnull %5), !noalias !187
  br label %702

702:                                              ; preds = %_ZN13bucle_libm_rt8internal17parse_with_prefixINS_6BigIntILy128ELb0EyEEEET_PKc.exit, %699
  %703 = phi i64 [ 0, %_ZN13bucle_libm_rt8internal17parse_with_prefixINS_6BigIntILy128ELb0EyEEEET_PKc.exit ], [ %701, %699 ]
  %704 = phi i32 [ %479, %_ZN13bucle_libm_rt8internal17parse_with_prefixINS_6BigIntILy128ELb0EyEEEET_PKc.exit ], [ %677, %699 ]
  %705 = phi i64 [ 0, %_ZN13bucle_libm_rt8internal17parse_with_prefixINS_6BigIntILy128ELb0EyEEEET_PKc.exit ], [ %700, %699 ]
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %22, ptr noundef nonnull align 8 dereferenceable(24) %21, i64 24, i1 false), !tbaa.struct !83, !noalias !187
  store i8 1, ptr %23, align 8, !tbaa !81, !noalias !187
  %706 = getelementptr inbounds nuw i8, ptr %23, i64 4
  store i32 %704, ptr %706, align 4, !tbaa !35, !noalias !187
  %707 = getelementptr inbounds nuw i8, ptr %23, i64 8
  store i64 %703, ptr %707, align 8, !noalias !187
  %708 = getelementptr inbounds nuw i8, ptr %23, i64 16
  store i64 %705, ptr %708, align 8, !tbaa !84, !noalias !187
  call void @llvm.lifetime.start.p0(ptr nonnull %3), !noalias !187
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %3, ptr dead_on_return noundef nonnull %22, ptr dead_on_return noundef nonnull %23), !noalias !187
  call void @llvm.lifetime.start.p0(ptr nonnull %24) #46, !noalias !187
  call fastcc void @_ZN13bucle_libm_rt6fputilL8polyevalINS0_11DyadicFloatILy128EEEJS3_S3_S3_S3_S3_S3_EEENS_3cpp9enable_ifIXgtstT_Ly8EES6_E4typeERKS6_SA_DpRKT0_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %24, ptr noundef nonnull align 8 dereferenceable(24) %6, ptr noundef nonnull align 8 dereferenceable(24) @__const._ZN13bucle_libm_rt4math14expm1_internalL16poly_approx_f128ERKNS_6fputil11DyadicFloatILy128EEE.COEFFS_128, ptr noundef nonnull align 8 dereferenceable(24) getelementptr inbounds nuw (i8, ptr @__const._ZN13bucle_libm_rt4math14expm1_internalL16poly_approx_f128ERKNS_6fputil11DyadicFloatILy128EEE.COEFFS_128, i64 24), ptr noundef nonnull align 8 dereferenceable(24) getelementptr inbounds nuw (i8, ptr @__const._ZN13bucle_libm_rt4math14expm1_internalL16poly_approx_f128ERKNS_6fputil11DyadicFloatILy128EEE.COEFFS_128, i64 48), ptr noundef nonnull align 8 dereferenceable(24) getelementptr inbounds nuw (i8, ptr @__const._ZN13bucle_libm_rt4math14expm1_internalL16poly_approx_f128ERKNS_6fputil11DyadicFloatILy128EEE.COEFFS_128, i64 72), ptr noundef nonnull align 8 dereferenceable(24) getelementptr inbounds nuw (i8, ptr @__const._ZN13bucle_libm_rt4math14expm1_internalL16poly_approx_f128ERKNS_6fputil11DyadicFloatILy128EEE.COEFFS_128, i64 96), ptr noundef nonnull align 8 dereferenceable(24) getelementptr inbounds nuw (i8, ptr @__const._ZN13bucle_libm_rt4math14expm1_internalL16poly_approx_f128ERKNS_6fputil11DyadicFloatILy128EEE.COEFFS_128, i64 120), ptr noundef nonnull align 8 dereferenceable(24) getelementptr inbounds nuw (i8, ptr @__const._ZN13bucle_libm_rt4math14expm1_internalL16poly_approx_f128ERKNS_6fputil11DyadicFloatILy128EEE.COEFFS_128, i64 144)), !noalias !187
  call void @llvm.lifetime.start.p0(ptr nonnull %25) #46, !noalias !187
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %25, ptr noundef nonnull align 8 dereferenceable(24) %21, ptr noundef nonnull align 8 dereferenceable(24) %6), !noalias !187
  call void @llvm.lifetime.start.p0(ptr nonnull %4), !noalias !187
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %4, ptr noundef nonnull align 8 dereferenceable(24) %25, ptr noundef nonnull align 8 dereferenceable(24) %24), !noalias !205
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %28, ptr dead_on_return noundef nonnull %3, ptr dead_on_return noundef nonnull %4)
  call void @llvm.lifetime.end.p0(ptr nonnull %3), !noalias !187
  call void @llvm.lifetime.end.p0(ptr nonnull %4), !noalias !187
  call void @llvm.lifetime.end.p0(ptr nonnull %25) #46, !noalias !187
  %709 = getelementptr inbounds nuw i8, ptr %28, i64 4
  %710 = load i32, ptr %709, align 4, !tbaa !91, !alias.scope !187
  %711 = add i32 %710, %78
  store i32 %711, ptr %709, align 4, !tbaa !91, !alias.scope !187
  call void @llvm.lifetime.end.p0(ptr nonnull %24) #46, !noalias !187
  call void @llvm.lifetime.end.p0(ptr nonnull %21) #46, !noalias !187
  call void @llvm.lifetime.end.p0(ptr nonnull %16) #46, !noalias !187
  call void @llvm.lifetime.end.p0(ptr nonnull %11) #46, !noalias !187
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #46, !noalias !187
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
  call void @llvm.lifetime.end.p0(ptr nonnull %28) #46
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
  %57 = load double, ptr %56, align 8, !tbaa !78
  %58 = add i64 %53, 35184372088832
  %59 = lshr i64 %58, 52
  %60 = trunc nuw nsw i64 %59 to i32
  %61 = add nsw i32 %52, %60
  %62 = sitofp i32 %61 to double
  %63 = getelementptr inbounds nuw { double, double }, ptr @_ZN13bucle_libm_rt25common_constants_internalL8LOG_R_DDE, i64 %55
  %64 = getelementptr inbounds nuw i8, ptr %63, i64 8
  %65 = load double, ptr %64, align 8, !tbaa !165
  %66 = tail call noundef double @llvm.fma.f64(double %62, double 0x3FE62E42FEFA3800, double %65)
  %67 = load double, ptr %63, align 16, !tbaa !169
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
  call void @llvm.lifetime.start.p0(ptr nonnull %16) #46
  %91 = sitofp i32 %61 to float
  %92 = getelementptr inbounds nuw i8, ptr %16, i64 4
  %93 = bitcast float %91 to i32
  %94 = lshr i32 %93, 31
  %95 = trunc nuw nsw i32 %94 to i8
  store i8 %95, ptr %16, align 8, !tbaa !81
  %96 = lshr i32 %93, 23
  %97 = and i32 %96, 255
  %98 = icmp eq i32 %61, 0
  %99 = icmp eq i32 %97, 0
  %100 = add nsw i32 %97, -150
  %101 = select i1 %99, i32 -149, i32 %100
  %102 = select i1 %98, i32 -23, i32 %101
  store i32 %102, ptr %92, align 4, !tbaa !91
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
  store i32 %113, ptr %92, align 4, !tbaa !91
  %114 = and i32 %112, 63
  %115 = zext nneg i32 %114 to i64
  %116 = shl i64 %110, %115
  br label %117

117:                                              ; preds = %109, %90
  %118 = phi i64 [ %116, %109 ], [ 0, %90 ]
  %119 = getelementptr inbounds nuw i8, ptr %16, i64 16
  %120 = getelementptr inbounds nuw i8, ptr %16, i64 8
  store i64 0, ptr %120, align 8
  store i64 %118, ptr %119, align 8, !tbaa !84
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %17, ptr noundef nonnull align 8 dereferenceable(24) @_ZN13bucle_libm_rt4math12log_internal5LOG_2E, ptr noundef nonnull align 8 dereferenceable(24) %16)
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %18, ptr noundef nonnull align 8 dereferenceable(24) %17, i64 24, i1 false)
  %121 = getelementptr inbounds nuw %"struct.bucle_libm_rt::fputil::DyadicFloat", ptr @_ZN13bucle_libm_rt4math12log_internal9LOG_TABLEE, i64 %55
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %19, ptr noundef nonnull align 8 dereferenceable(24) %121, i64 24, i1 false), !tbaa.struct !83
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %17, ptr dead_on_return noundef nonnull %18, ptr dead_on_return noundef nonnull %19)
  call void @llvm.lifetime.start.p0(ptr nonnull %20) #46
  tail call void @llvm.experimental.noalias.scope.decl(metadata !208)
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
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %7, ptr noundef nonnull align 8 dereferenceable(24) %126, i64 24, i1 false), !tbaa.struct !83, !noalias !208
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %17, ptr dead_on_return noundef nonnull %6, ptr dead_on_return noundef nonnull %7)
  %127 = getelementptr inbounds nuw i32, ptr @_ZN13bucle_libm_rt25common_constants_internalL2S2E, i64 %125
  %128 = load i32, ptr %127, align 4, !tbaa !35, !noalias !208
  %129 = sext i32 %128 to i64
  %130 = shl i64 %123, 16
  %131 = add i64 %123, 1152921504606846976
  %132 = mul i64 %131, %129
  %133 = add i64 %132, %130
  %134 = add i64 %133, 2900318160026599424
  %135 = ashr i64 %134, 55
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %8, ptr noundef nonnull align 8 dereferenceable(24) %17, i64 24, i1 false)
  %136 = getelementptr inbounds nuw %"struct.bucle_libm_rt::fputil::DyadicFloat", ptr getelementptr inbounds nuw (i8, ptr @_ZN13bucle_libm_rt4math12log_internal9LOG_TABLEE, i64 7704), i64 %135
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %9, ptr noundef nonnull align 8 dereferenceable(24) %136, i64 24, i1 false), !tbaa.struct !83, !noalias !208
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %17, ptr dead_on_return noundef nonnull %8, ptr dead_on_return noundef nonnull %9)
  %137 = getelementptr inbounds nuw i32, ptr @_ZN13bucle_libm_rt25common_constants_internalL2S3E, i64 %135
  %138 = load i32, ptr %137, align 4, !tbaa !35, !noalias !208
  %139 = sext i32 %138 to i64
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #46, !noalias !208
  %140 = icmp eq i64 %135, 80
  store i64 %139, ptr %10, align 8, !tbaa !98, !noalias !208
  %141 = ashr i64 %139, 63
  %142 = select i1 %140, i64 0, i64 %141
  %143 = getelementptr inbounds nuw i8, ptr %10, i64 8
  store i64 %142, ptr %143, align 8, !tbaa !98, !noalias !208
  call void @llvm.lifetime.start.p0(ptr nonnull %11) #46, !noalias !208
  store i64 %133, ptr %11, align 8, !tbaa !98, !noalias !208
  %144 = ashr i64 %133, 63
  %145 = getelementptr inbounds nuw i8, ptr %11, i64 8
  store i64 %144, ptr %145, align 8, !tbaa !98, !noalias !208
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #46, !noalias !211
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(32) %5, i8 0, i64 32, i1 false), !noalias !211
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
  %158 = load i64, ptr %157, align 8, !tbaa !98, !noalias !211
  %159 = sub nsw i64 %149, %152
  %160 = getelementptr inbounds nuw i64, ptr %11, i64 %159
  %161 = load i64, ptr %160, align 8, !tbaa !98, !noalias !211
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
  %202 = load i64, ptr %201, align 8, !tbaa !98, !noalias !211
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
  store i64 %239, ptr %242, align 8, !tbaa !98, !noalias !211
  %243 = add nuw nsw i64 %149, 1
  %244 = icmp eq i64 %243, 4
  br i1 %244, label %245, label %148, !llvm.loop !216

245:                                              ; preds = %238
  %246 = shl i64 %139, 55
  %247 = add i64 %246, %133
  %248 = load i64, ptr %5, align 8, !noalias !217
  %249 = getelementptr inbounds nuw i8, ptr %5, i64 8
  %250 = load i64, ptr %249, align 8, !noalias !217
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #46, !noalias !211
  call void @llvm.lifetime.end.p0(ptr nonnull %11) #46, !noalias !208
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #46, !noalias !208
  call void @llvm.lifetime.start.p0(ptr nonnull %12) #46, !noalias !208
  %251 = ashr i64 %247, 63
  %252 = tail call i64 @llvm.fshl.i64(i64 %251, i64 %247, i64 21)
  %253 = shl i64 %133, 21
  %254 = getelementptr inbounds nuw i8, ptr %12, i64 8
  %255 = tail call { i64, i1 } @llvm.uadd.with.overflow.i64(i64 %253, i64 %248)
  %256 = extractvalue { i64, i1 } %255, 1
  %257 = extractvalue { i64, i1 } %255, 0
  %258 = zext i1 %256 to i64
  store i64 %257, ptr %12, align 8, !tbaa !98, !alias.scope !218, !noalias !208
  %259 = add i64 %250, %252
  %260 = add i64 %259, %258
  store i64 %260, ptr %254, align 8, !tbaa !98, !alias.scope !218, !noalias !208
  %261 = lshr i64 %260, 4
  %262 = trunc i64 %261 to i32
  %263 = add i32 %262, 131
  %264 = ashr i32 %263, 1
  %265 = sext i32 %264 to i64
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %13, ptr noundef nonnull align 8 dereferenceable(24) %17, i64 24, i1 false)
  %266 = getelementptr inbounds nuw %"struct.bucle_libm_rt::fputil::DyadicFloat", ptr getelementptr inbounds nuw (i8, ptr @_ZN13bucle_libm_rt4math12log_internal9LOG_TABLEE, i64 11568), i64 %265
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %14, ptr noundef nonnull align 8 dereferenceable(24) %266, i64 24, i1 false), !tbaa.struct !83, !noalias !208
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %17, ptr dead_on_return noundef nonnull %13, ptr dead_on_return noundef nonnull %14)
  call void @llvm.lifetime.start.p0(ptr nonnull %15) #46, !noalias !208
  %267 = getelementptr inbounds nuw i32, ptr @_ZN13bucle_libm_rt25common_constants_internalL2S4E, i64 %265
  %268 = load i32, ptr %267, align 4, !tbaa !35, !noalias !208
  %269 = icmp eq i32 %264, 65
  %270 = zext nneg i32 %268 to i64
  %271 = sext i32 %268 to i64
  %272 = ashr i32 %268, 31
  %273 = sext i32 %272 to i64
  %274 = select i1 %269, i64 %270, i64 %271
  %275 = select i1 %269, i64 %270, i64 %273
  store i64 %274, ptr %15, align 8, !tbaa !98, !noalias !208
  %276 = getelementptr inbounds nuw i8, ptr %15, i64 8
  store i64 %275, ptr %276, align 8, !tbaa !98, !noalias !208
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #46, !noalias !221
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(32) %4, i8 0, i64 32, i1 false), !noalias !221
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
  %289 = load i64, ptr %288, align 8, !tbaa !98, !noalias !221
  %290 = sub nsw i64 %280, %283
  %291 = getelementptr inbounds nuw i64, ptr %12, i64 %290
  %292 = load i64, ptr %291, align 8, !tbaa !98, !noalias !221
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
  %333 = load i64, ptr %332, align 8, !tbaa !98, !noalias !221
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
  store i64 %370, ptr %373, align 8, !tbaa !98, !noalias !221
  %374 = add nuw nsw i64 %280, 1
  %375 = icmp eq i64 %374, 4
  br i1 %375, label %376, label %279, !llvm.loop !226

376:                                              ; preds = %369
  %377 = shl nsw i64 %274, 5
  %378 = add i64 %377, %260
  %379 = load i64, ptr %4, align 8, !noalias !227
  %380 = getelementptr inbounds nuw i8, ptr %4, i64 8
  %381 = load i64, ptr %380, align 8, !noalias !227
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #46, !noalias !221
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
  store i8 0, ptr %20, align 8, !tbaa !81, !alias.scope !208
  %392 = getelementptr inbounds nuw i8, ptr %20, i64 4
  store i32 -125, ptr %392, align 4, !tbaa !91, !alias.scope !208
  %393 = getelementptr inbounds nuw i8, ptr %20, i64 8
  store i64 %386, ptr %393, align 8, !alias.scope !208
  %394 = getelementptr inbounds nuw i8, ptr %20, i64 16
  store i64 %389, ptr %394, align 8, !tbaa !84, !alias.scope !208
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
  store i8 1, ptr %20, align 8, !tbaa !81, !alias.scope !208
  %405 = getelementptr inbounds nuw i8, ptr %20, i64 4
  store i32 -125, ptr %405, align 4, !tbaa !91, !alias.scope !208
  %406 = getelementptr inbounds nuw i8, ptr %20, i64 8
  store i64 %402, ptr %406, align 8, !alias.scope !208
  %407 = getelementptr inbounds nuw i8, ptr %20, i64 16
  store i64 %404, ptr %407, align 8, !tbaa !84, !alias.scope !208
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
  store i32 %417, ptr %405, align 4, !tbaa !91, !alias.scope !208
  %418 = zext nneg i32 %416 to i64
  call void @llvm.lifetime.start.p0(ptr nonnull %3), !noalias !208
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %3, ptr noundef nonnull align 8 dereferenceable(16) %406, i64 16, i1 false), !tbaa.struct !133
  %419 = icmp eq i32 %416, 0
  br i1 %419, label %420, label %424

420:                                              ; preds = %410
  %421 = load i64, ptr %3, align 8, !noalias !208
  %422 = getelementptr inbounds nuw i8, ptr %3, i64 8
  %423 = load i64, ptr %422, align 8, !tbaa !84, !noalias !208
  br label %443

424:                                              ; preds = %410
  %425 = lshr i64 %418, 6
  %426 = and i64 %418, 63
  %427 = icmp samesign ult i32 %416, 128
  tail call void @llvm.assume(i1 %427)
  %428 = xor i64 %425, 1
  %429 = getelementptr inbounds nuw i64, ptr %3, i64 %428
  %430 = load i64, ptr %429, align 8, !tbaa !98, !noalias !228
  %431 = icmp eq i64 %425, 0
  br i1 %431, label %434, label %432

432:                                              ; preds = %424
  %433 = shl i64 %430, %426
  br label %439

434:                                              ; preds = %424
  %435 = icmp eq i64 %426, 0
  %436 = load i64, ptr %3, align 8, !tbaa !98, !noalias !228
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
  store i64 %445, ptr %406, align 8, !alias.scope !208
  store i64 %444, ptr %407, align 8, !tbaa !84, !alias.scope !208
  call void @llvm.lifetime.end.p0(ptr nonnull %3), !noalias !208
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
  store i32 %454, ptr %392, align 4, !tbaa !91, !alias.scope !208
  %455 = zext nneg i32 %453 to i64
  call void @llvm.lifetime.start.p0(ptr nonnull %2), !noalias !208
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %2, ptr noundef nonnull align 8 dereferenceable(16) %393, i64 16, i1 false), !tbaa.struct !133
  %456 = lshr i64 %455, 6
  %457 = and i64 %455, 63
  %458 = icmp samesign ult i32 %453, 128
  tail call void @llvm.assume(i1 %458)
  %459 = xor i64 %456, 1
  %460 = getelementptr inbounds nuw i64, ptr %2, i64 %459
  %461 = load i64, ptr %460, align 8, !tbaa !98, !noalias !231
  %462 = icmp eq i64 %456, 0
  br i1 %462, label %465, label %463

463:                                              ; preds = %446
  %464 = shl i64 %461, %457
  br label %470

465:                                              ; preds = %446
  %466 = icmp eq i64 %457, 0
  %467 = load i64, ptr %2, align 8, !tbaa !98, !noalias !231
  %468 = tail call i64 @llvm.fshl.i64(i64 %461, i64 %467, i64 %455)
  %469 = select i1 %466, i64 %461, i64 %468
  br label %470

470:                                              ; preds = %465, %463
  %471 = phi i64 [ %469, %465 ], [ %464, %463 ]
  %472 = phi i64 [ %467, %465 ], [ 0, %463 ]
  %473 = shl i64 %472, %457
  store i64 %473, ptr %393, align 8, !alias.scope !208
  store i64 %471, ptr %394, align 8, !tbaa !84, !alias.scope !208
  call void @llvm.lifetime.end.p0(ptr nonnull %2), !noalias !208
  br label %_ZN13bucle_libm_rt4math28log_range_reduction_internal19log_range_reductionEdRKNS1_5LogRRERNS_6fputil11DyadicFloatILy128EEE.exit

_ZN13bucle_libm_rt4math28log_range_reduction_internal19log_range_reductionEdRKNS1_5LogRRERNS_6fputil11DyadicFloatILy128EEE.exit: ; preds = %391, %397, %443, %470
  call void @llvm.lifetime.end.p0(ptr nonnull %15) #46, !noalias !208
  call void @llvm.lifetime.end.p0(ptr nonnull %12) #46, !noalias !208
  call void @llvm.lifetime.end.p0(ptr nonnull %6)
  call void @llvm.lifetime.end.p0(ptr nonnull %7)
  call void @llvm.lifetime.end.p0(ptr nonnull %8)
  call void @llvm.lifetime.end.p0(ptr nonnull %9)
  call void @llvm.lifetime.end.p0(ptr nonnull %13)
  call void @llvm.lifetime.end.p0(ptr nonnull %14)
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %21, ptr noundef nonnull align 8 dereferenceable(24) %17, i64 24, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %22, ptr noundef nonnull align 8 dereferenceable(24) %20, i64 24, i1 false), !tbaa.struct !83
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %17, ptr dead_on_return noundef nonnull %21, ptr dead_on_return noundef nonnull %22)
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %23, ptr noundef nonnull align 8 dereferenceable(24) %20, ptr noundef nonnull align 8 dereferenceable(24) @_ZN13bucle_libm_rt4math12log_internal10BIG_COEFFSE)
  call void @llvm.lifetime.start.p0(ptr nonnull %24) #46
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %25, ptr noundef nonnull align 8 dereferenceable(24) %23, i64 24, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %26, ptr noundef nonnull align 8 dereferenceable(24) getelementptr inbounds nuw (i8, ptr @_ZN13bucle_libm_rt4math12log_internal10BIG_COEFFSE, i64 24), i64 24, i1 false), !tbaa.struct !83
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %24, ptr dead_on_return noundef nonnull %25, ptr dead_on_return noundef nonnull %26)
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %23, ptr noundef nonnull align 8 dereferenceable(24) %20, ptr noundef nonnull align 8 dereferenceable(24) %24)
  call void @llvm.lifetime.end.p0(ptr nonnull %24) #46
  call void @llvm.lifetime.start.p0(ptr nonnull %27) #46
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %28, ptr noundef nonnull align 8 dereferenceable(24) %23, i64 24, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %29, ptr noundef nonnull align 16 dereferenceable(24) getelementptr inbounds nuw (i8, ptr @_ZN13bucle_libm_rt4math12log_internal10BIG_COEFFSE, i64 48), i64 24, i1 false), !tbaa.struct !83
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %27, ptr dead_on_return noundef nonnull %28, ptr dead_on_return noundef nonnull %29)
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %23, ptr noundef nonnull align 8 dereferenceable(24) %20, ptr noundef nonnull align 8 dereferenceable(24) %27)
  call void @llvm.lifetime.end.p0(ptr nonnull %27) #46
  call void @llvm.lifetime.start.p0(ptr nonnull %30) #46
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %30, ptr noundef nonnull align 8 dereferenceable(24) %20, ptr noundef nonnull align 8 dereferenceable(24) %23)
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %23, ptr noundef nonnull align 8 dereferenceable(24) %30, i64 24, i1 false)
  call void @llvm.lifetime.end.p0(ptr nonnull %30) #46
  call void @llvm.lifetime.start.p0(ptr nonnull %31) #46
  call fastcc void @_ZN13bucle_libm_rt6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %31, ptr dead_on_return noundef nonnull %17, ptr dead_on_return noundef nonnull %23)
  %474 = call fastcc noundef double @_ZNK13bucle_libm_rt6fputil11DyadicFloatILy128EE7fast_asIdLb0EvEET_v(ptr noundef nonnull align 8 dereferenceable(24) %31)
  call void @llvm.lifetime.end.p0(ptr nonnull %31) #46
  call void @llvm.lifetime.end.p0(ptr nonnull %20) #46
  call void @llvm.lifetime.end.p0(ptr nonnull %16) #46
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

; Function Attrs: mustprogress nofree noinline norecurse nounwind memory(read, inaccessiblemem: readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local noundef double @bucle_libm_tan(double noundef %0) local_unnamed_addr #28 {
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
  %111 = load double, ptr %110, align 16, !tbaa !78
  %112 = fneg double %108
  %113 = fmul double %111, %112
  %114 = tail call noundef double @llvm.fma.f64(double %108, double %111, double %113)
  %115 = getelementptr inbounds nuw i8, ptr %110, i64 8
  %116 = load double, ptr %115, align 8, !tbaa !78
  %117 = fmul double %116, %108
  %118 = fneg double %117
  %119 = tail call noundef double @llvm.fma.f64(double %108, double %116, double %118)
  %120 = getelementptr inbounds nuw i8, ptr %110, i64 16
  %121 = load double, ptr %120, align 16, !tbaa !78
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
  %133 = load double, ptr %132, align 8, !tbaa !78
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
  %169 = getelementptr inbounds nuw { double, double }, ptr @_ZN17bucle_libm_rt_tan4math31range_reduction_double_internal17SIN_K_PI_OVER_128E, i64 %168
  %170 = load double, ptr %169, align 16, !tbaa !78
  %171 = getelementptr inbounds nuw i8, ptr %169, i64 8
  %172 = load double, ptr %171, align 8, !tbaa !78
  %173 = add i32 %150, 64
  %174 = and i32 %173, 255
  %175 = zext nneg i32 %174 to i64
  %176 = getelementptr inbounds nuw { double, double }, ptr @_ZN17bucle_libm_rt_tan4math31range_reduction_double_internal17SIN_K_PI_OVER_128E, i64 %175
  %177 = load double, ptr %176, align 16, !tbaa !78
  %178 = getelementptr inbounds nuw i8, ptr %176, i64 8
  %179 = load double, ptr %178, align 8, !tbaa !78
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
  call void @llvm.lifetime.start.p0(ptr nonnull %59) #46
  store i8 0, ptr %59, align 8, !tbaa !81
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
  call void @llvm.lifetime.start.p0(ptr nonnull %48) #46, !noalias !234
  %229 = getelementptr inbounds nuw i8, ptr %48, i64 4
  %230 = lshr i64 %69, 63
  %231 = trunc nuw nsw i64 %230 to i8
  store i8 %231, ptr %48, align 8, !tbaa !81, !noalias !234
  %232 = trunc nuw nsw i64 %70 to i32
  %233 = and i32 %232, 2047
  %234 = fcmp oeq double %0, 0.000000e+00
  %235 = icmp eq i32 %233, 0
  %236 = add nsw i32 %233, -1075
  %237 = select i1 %235, i32 -1074, i32 %236
  %238 = select i1 %234, i32 -52, i32 %237
  store i32 %238, ptr %229, align 4, !tbaa !237, !noalias !234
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
  store i32 %248, ptr %229, align 4, !tbaa !237, !noalias !234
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
  store i64 0, ptr %280, align 8, !noalias !234
  store i64 %251, ptr %279, align 8, !tbaa !84, !noalias !234
  call void @llvm.lifetime.start.p0(ptr nonnull %49) #46, !noalias !234
  %281 = getelementptr inbounds nuw i8, ptr %49, i64 4
  store i8 0, ptr %49, align 8, !tbaa !81, !noalias !234
  store i32 -122, ptr %281, align 4, !tbaa !237, !noalias !234
  %282 = getelementptr inbounds nuw i8, ptr %49, i64 16
  %283 = getelementptr inbounds nuw i8, ptr %49, i64 8
  store i64 0, ptr %283, align 8, !noalias !234
  store i64 -6703182060581543936, ptr %282, align 8, !tbaa !84, !noalias !234
  call fastcc void @_ZN17bucle_libm_rt_tan6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %52, ptr noundef nonnull align 8 dereferenceable(24) %48, ptr noundef nonnull align 8 dereferenceable(24) %49), !noalias !234
  call void @llvm.lifetime.end.p0(ptr nonnull %49) #46, !noalias !234
  call void @llvm.lifetime.start.p0(ptr nonnull %50) #46, !noalias !234
  %284 = getelementptr inbounds nuw i8, ptr %50, i64 4
  store i8 1, ptr %50, align 8, !tbaa !81, !noalias !234
  store i32 -174, ptr %284, align 4, !tbaa !237, !noalias !234
  %285 = getelementptr inbounds nuw i8, ptr %50, i64 16
  %286 = getelementptr inbounds nuw i8, ptr %50, i64 8
  store i64 0, ptr %286, align 8, !noalias !234
  store i64 -5953691042273255424, ptr %285, align 8, !tbaa !84, !noalias !234
  call fastcc void @_ZN17bucle_libm_rt_tan6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %54, ptr noundef nonnull align 8 dereferenceable(24) %48, ptr noundef nonnull align 8 dereferenceable(24) %50), !noalias !234
  call void @llvm.lifetime.end.p0(ptr nonnull %50) #46, !noalias !234
  call void @llvm.lifetime.start.p0(ptr nonnull %51) #46, !noalias !234
  %287 = getelementptr inbounds nuw i8, ptr %51, i64 4
  store i8 1, ptr %51, align 8, !tbaa !81, !noalias !234
  store i32 -226, ptr %287, align 4, !tbaa !237, !noalias !234
  %288 = getelementptr inbounds nuw i8, ptr %51, i64 16
  %289 = getelementptr inbounds nuw i8, ptr %51, i64 8
  store i64 0, ptr %289, align 8, !noalias !234
  store i64 -3809412908309651456, ptr %288, align 8, !tbaa !84, !noalias !234
  call fastcc void @_ZN17bucle_libm_rt_tan6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %55, ptr noundef nonnull align 8 dereferenceable(24) %48, ptr noundef nonnull align 8 dereferenceable(24) %51), !noalias !234
  call void @llvm.lifetime.end.p0(ptr nonnull %51) #46, !noalias !234
  store i8 %278, ptr %53, align 8, !tbaa !81, !noalias !234
  %290 = getelementptr inbounds nuw i8, ptr %53, i64 4
  store i32 %276, ptr %290, align 4, !tbaa !35, !noalias !234
  %291 = getelementptr inbounds nuw i8, ptr %53, i64 8
  store i64 0, ptr %291, align 8, !noalias !234
  %292 = getelementptr inbounds nuw i8, ptr %53, i64 16
  store i64 %264, ptr %292, align 8, !tbaa !84, !noalias !234
  call fastcc void @_ZN17bucle_libm_rt_tan6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %57, ptr dead_on_return noundef nonnull %52, ptr dead_on_return noundef nonnull %53), !noalias !234
  call fastcc void @_ZN17bucle_libm_rt_tan6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %58, ptr dead_on_return noundef nonnull %54, ptr dead_on_return noundef nonnull %55), !noalias !234
  call void @llvm.lifetime.start.p0(ptr nonnull %56) #46, !noalias !234
  call fastcc void @_ZN17bucle_libm_rt_tan6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %56, ptr dead_on_return noundef nonnull %57, ptr dead_on_return noundef nonnull %58), !noalias !234
  call fastcc void @_ZN17bucle_libm_rt_tan6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %59, ptr noundef nonnull align 8 dereferenceable(24) %56, ptr noundef nonnull align 8 dereferenceable(24) @__const._ZNK17bucle_libm_rt_tan4math31range_reduction_double_internal19LargeRangeReduction8accurateEv.PI_OVER_128_F128)
  call void @llvm.lifetime.end.p0(ptr nonnull %56) #46, !noalias !234
  call void @llvm.lifetime.end.p0(ptr nonnull %48) #46, !noalias !234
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
  %296 = load double, ptr %295, align 8, !tbaa !78, !noalias !242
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
  store i8 %325, ptr %6, align 8, !tbaa !81, !noalias !242
  %326 = lshr i64 %323, 52
  %327 = trunc nuw nsw i64 %326 to i32
  %328 = and i32 %327, 2047
  %329 = fcmp oeq double %.sroa.9.0.i, 0.000000e+00
  %330 = icmp eq i32 %328, 0
  %331 = add nsw i32 %328, -1075
  %332 = select i1 %330, i32 -1074, i32 %331
  %333 = select i1 %329, i32 -52, i32 %332
  store i32 %333, ptr %322, align 4, !tbaa !237, !noalias !242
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
  store i32 %343, ptr %322, align 4, !tbaa !237, !noalias !242
  %344 = shl i64 %338, %341
  br label %345

345:                                              ; preds = %340, %293
  %346 = phi i64 [ %344, %340 ], [ 0, %293 ]
  %347 = getelementptr inbounds nuw i8, ptr %6, i64 16
  %348 = getelementptr inbounds nuw i8, ptr %6, i64 8
  store i64 0, ptr %348, align 8, !noalias !242
  store i64 %346, ptr %347, align 8, !tbaa !84, !noalias !242
  store i8 %300, ptr %7, align 8, !tbaa !81, !noalias !242
  %349 = getelementptr inbounds nuw i8, ptr %7, i64 4
  store i32 %320, ptr %349, align 4, !tbaa !35, !noalias !242
  %350 = getelementptr inbounds nuw i8, ptr %7, i64 8
  store i64 0, ptr %350, align 8, !noalias !242
  %351 = getelementptr inbounds nuw i8, ptr %7, i64 16
  store i64 %321, ptr %351, align 8, !tbaa !84, !noalias !242
  call fastcc void @_ZN17bucle_libm_rt_tan6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %5, ptr dead_on_return noundef nonnull %6, ptr dead_on_return noundef nonnull %7), !noalias !242
  %352 = getelementptr inbounds nuw i8, ptr %9, i64 4
  %353 = bitcast double %.sroa.11.0.i to i64
  %354 = lshr i64 %353, 63
  %355 = trunc nuw nsw i64 %354 to i8
  store i8 %355, ptr %9, align 8, !tbaa !81, !noalias !242
  %356 = lshr i64 %353, 52
  %357 = trunc nuw nsw i64 %356 to i32
  %358 = and i32 %357, 2047
  %359 = fcmp oeq double %.sroa.11.0.i, 0.000000e+00
  %360 = icmp eq i32 %358, 0
  %361 = add nsw i32 %358, -1075
  %362 = select i1 %360, i32 -1074, i32 %361
  %363 = select i1 %359, i32 -52, i32 %362
  store i32 %363, ptr %352, align 4, !tbaa !237, !noalias !242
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
  store i32 %373, ptr %352, align 4, !tbaa !237, !noalias !242
  %374 = shl i64 %368, %371
  br label %375

375:                                              ; preds = %370, %345
  %376 = phi i64 [ %374, %370 ], [ 0, %345 ]
  %377 = getelementptr inbounds nuw i8, ptr %9, i64 16
  %378 = getelementptr inbounds nuw i8, ptr %9, i64 8
  store i64 0, ptr %378, align 8, !noalias !242
  store i64 %376, ptr %377, align 8, !tbaa !84, !noalias !242
  call fastcc void @_ZN17bucle_libm_rt_tan6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %8, ptr dead_on_return noundef nonnull %9, ptr dead_on_return noundef nonnull %5), !noalias !242
  %379 = getelementptr inbounds nuw i8, ptr %10, i64 4
  %380 = bitcast double %.sroa.7.0.i to i64
  %381 = lshr i64 %380, 63
  %382 = trunc nuw nsw i64 %381 to i8
  store i8 %382, ptr %10, align 8, !tbaa !81, !noalias !242
  %383 = lshr i64 %380, 52
  %384 = trunc nuw nsw i64 %383 to i32
  %385 = and i32 %384, 2047
  %386 = fcmp oeq double %.sroa.7.0.i, 0.000000e+00
  %387 = icmp eq i32 %385, 0
  %388 = add nsw i32 %385, -1075
  %389 = select i1 %387, i32 -1074, i32 %388
  %390 = select i1 %386, i32 -52, i32 %389
  store i32 %390, ptr %379, align 4, !tbaa !237, !noalias !242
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
  store i32 %400, ptr %379, align 4, !tbaa !237, !noalias !242
  %401 = shl i64 %395, %398
  br label %402

402:                                              ; preds = %397, %375
  %403 = phi i64 [ %401, %397 ], [ 0, %375 ]
  %404 = getelementptr inbounds nuw i8, ptr %10, i64 16
  %405 = getelementptr inbounds nuw i8, ptr %10, i64 8
  store i64 0, ptr %405, align 8, !noalias !242
  store i64 %403, ptr %404, align 8, !tbaa !84, !noalias !242
  %406 = getelementptr inbounds nuw i8, ptr %11, i64 4
  %407 = bitcast double %.sroa.13.0.i to i64
  %408 = lshr i64 %407, 63
  %409 = trunc nuw nsw i64 %408 to i8
  store i8 %409, ptr %11, align 8, !tbaa !81, !noalias !242
  %410 = lshr i64 %407, 52
  %411 = trunc nuw nsw i64 %410 to i32
  %412 = and i32 %411, 2047
  %413 = fcmp oeq double %.sroa.13.0.i, 0.000000e+00
  %414 = icmp eq i32 %412, 0
  %415 = add nsw i32 %412, -1075
  %416 = select i1 %414, i32 -1074, i32 %415
  %417 = select i1 %413, i32 -52, i32 %416
  store i32 %417, ptr %406, align 4, !tbaa !237, !noalias !242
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
  store i32 %427, ptr %406, align 4, !tbaa !237, !noalias !242
  %428 = shl i64 %422, %425
  br label %_ZNK17bucle_libm_rt_tan4math31range_reduction_double_internal19LargeRangeReduction8accurateEv.exit.i

_ZNK17bucle_libm_rt_tan4math31range_reduction_double_internal19LargeRangeReduction8accurateEv.exit.i: ; preds = %424, %402
  %429 = phi i64 [ %428, %424 ], [ 0, %402 ]
  %430 = getelementptr inbounds nuw i8, ptr %11, i64 16
  %431 = getelementptr inbounds nuw i8, ptr %11, i64 8
  store i64 0, ptr %431, align 8, !noalias !242
  store i64 %429, ptr %430, align 8, !tbaa !84, !noalias !242
  call fastcc void @_ZN17bucle_libm_rt_tan6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %13, ptr dead_on_return noundef nonnull %10, ptr dead_on_return noundef nonnull %11), !noalias !242
  call void @llvm.lifetime.start.p0(ptr nonnull %12) #46, !noalias !242
  call fastcc void @_ZN17bucle_libm_rt_tan6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %12, ptr dead_on_return noundef nonnull %13, ptr dead_on_return noundef nonnull %8), !noalias !242
  call fastcc void @_ZN17bucle_libm_rt_tan6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %59, ptr noundef nonnull align 8 dereferenceable(24) %12, ptr noundef nonnull align 8 dereferenceable(24) @__const._ZNK17bucle_libm_rt_tan4math31range_reduction_double_internal19LargeRangeReduction8accurateEv.PI_OVER_128_F128)
  call void @llvm.lifetime.end.p0(ptr nonnull %12) #46, !noalias !242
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
  call void @llvm.lifetime.start.p0(ptr nonnull %60) #46
  call void @llvm.lifetime.start.p0(ptr nonnull %46) #46, !noalias !245
  call fastcc void @_ZN17bucle_libm_rt_tan6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %46, ptr noundef nonnull align 8 dereferenceable(24) %59, ptr noundef nonnull align 8 dereferenceable(24) %59), !noalias !245
  call void @llvm.lifetime.start.p0(ptr nonnull %47) #46, !noalias !245
  call void @llvm.lifetime.start.p0(ptr nonnull %45) #46, !noalias !248
  call void @llvm.lifetime.start.p0(ptr nonnull %44) #46, !noalias !251
  call void @llvm.lifetime.start.p0(ptr nonnull %43) #46, !noalias !254
  call void @llvm.lifetime.start.p0(ptr nonnull %42) #46, !noalias !257
  call void @llvm.lifetime.start.p0(ptr nonnull %41) #46, !noalias !260
  call void @llvm.lifetime.start.p0(ptr nonnull %40) #46, !noalias !263
  call void @llvm.lifetime.start.p0(ptr nonnull %39) #46, !noalias !266
  call void @llvm.lifetime.start.p0(ptr nonnull %37), !noalias !269
  call void @llvm.lifetime.start.p0(ptr nonnull %38), !noalias !269
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %37, ptr noundef nonnull readonly align 8 dereferenceable(24) getelementptr inbounds nuw (i8, ptr @__const._ZN17bucle_libm_rt_tan12_GLOBAL__N_18tan_evalERKNS_6fputil11DyadicFloatILy128EEE.TAN_COEFFS, i64 168), i64 24, i1 false), !tbaa.struct !83, !noalias !272
  call fastcc void @_ZN17bucle_libm_rt_tan6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %38, ptr noundef nonnull align 8 dereferenceable(24) %46, ptr noundef nonnull align 8 dereferenceable(24) getelementptr inbounds nuw (i8, ptr @__const._ZN17bucle_libm_rt_tan12_GLOBAL__N_18tan_evalERKNS_6fputil11DyadicFloatILy128EEE.TAN_COEFFS, i64 192)), !noalias !272
  call fastcc void @_ZN17bucle_libm_rt_tan6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %39, ptr dead_on_return noundef nonnull %37, ptr dead_on_return noundef nonnull %38), !noalias !266
  call void @llvm.lifetime.end.p0(ptr nonnull %37), !noalias !269
  call void @llvm.lifetime.end.p0(ptr nonnull %38), !noalias !269
  call void @llvm.lifetime.start.p0(ptr nonnull %35), !noalias !266
  call void @llvm.lifetime.start.p0(ptr nonnull %36), !noalias !266
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %35, ptr noundef nonnull readonly align 16 dereferenceable(24) getelementptr inbounds nuw (i8, ptr @__const._ZN17bucle_libm_rt_tan12_GLOBAL__N_18tan_evalERKNS_6fputil11DyadicFloatILy128EEE.TAN_COEFFS, i64 144), i64 24, i1 false), !tbaa.struct !83, !noalias !275
  call fastcc void @_ZN17bucle_libm_rt_tan6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %36, ptr noundef nonnull align 8 dereferenceable(24) %46, ptr noundef nonnull align 8 dereferenceable(24) %39), !noalias !275
  call fastcc void @_ZN17bucle_libm_rt_tan6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %40, ptr dead_on_return noundef nonnull %35, ptr dead_on_return noundef nonnull %36), !noalias !263
  call void @llvm.lifetime.end.p0(ptr nonnull %35), !noalias !266
  call void @llvm.lifetime.end.p0(ptr nonnull %36), !noalias !266
  call void @llvm.lifetime.end.p0(ptr nonnull %39) #46, !noalias !266
  call void @llvm.lifetime.start.p0(ptr nonnull %33), !noalias !263
  call void @llvm.lifetime.start.p0(ptr nonnull %34), !noalias !263
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %33, ptr noundef nonnull readonly align 8 dereferenceable(24) getelementptr inbounds nuw (i8, ptr @__const._ZN17bucle_libm_rt_tan12_GLOBAL__N_18tan_evalERKNS_6fputil11DyadicFloatILy128EEE.TAN_COEFFS, i64 120), i64 24, i1 false), !tbaa.struct !83, !noalias !278
  call fastcc void @_ZN17bucle_libm_rt_tan6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %34, ptr noundef nonnull align 8 dereferenceable(24) %46, ptr noundef nonnull align 8 dereferenceable(24) %40), !noalias !278
  call fastcc void @_ZN17bucle_libm_rt_tan6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %41, ptr dead_on_return noundef nonnull %33, ptr dead_on_return noundef nonnull %34), !noalias !260
  call void @llvm.lifetime.end.p0(ptr nonnull %33), !noalias !263
  call void @llvm.lifetime.end.p0(ptr nonnull %34), !noalias !263
  call void @llvm.lifetime.end.p0(ptr nonnull %40) #46, !noalias !263
  call void @llvm.lifetime.start.p0(ptr nonnull %31), !noalias !260
  call void @llvm.lifetime.start.p0(ptr nonnull %32), !noalias !260
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %31, ptr noundef nonnull readonly align 16 dereferenceable(24) getelementptr inbounds nuw (i8, ptr @__const._ZN17bucle_libm_rt_tan12_GLOBAL__N_18tan_evalERKNS_6fputil11DyadicFloatILy128EEE.TAN_COEFFS, i64 96), i64 24, i1 false), !tbaa.struct !83, !noalias !281
  call fastcc void @_ZN17bucle_libm_rt_tan6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %32, ptr noundef nonnull align 8 dereferenceable(24) %46, ptr noundef nonnull align 8 dereferenceable(24) %41), !noalias !281
  call fastcc void @_ZN17bucle_libm_rt_tan6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %42, ptr dead_on_return noundef nonnull %31, ptr dead_on_return noundef nonnull %32), !noalias !257
  call void @llvm.lifetime.end.p0(ptr nonnull %31), !noalias !260
  call void @llvm.lifetime.end.p0(ptr nonnull %32), !noalias !260
  call void @llvm.lifetime.end.p0(ptr nonnull %41) #46, !noalias !260
  call void @llvm.lifetime.start.p0(ptr nonnull %29), !noalias !257
  call void @llvm.lifetime.start.p0(ptr nonnull %30), !noalias !257
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %29, ptr noundef nonnull readonly align 8 dereferenceable(24) getelementptr inbounds nuw (i8, ptr @__const._ZN17bucle_libm_rt_tan12_GLOBAL__N_18tan_evalERKNS_6fputil11DyadicFloatILy128EEE.TAN_COEFFS, i64 72), i64 24, i1 false), !tbaa.struct !83, !noalias !284
  call fastcc void @_ZN17bucle_libm_rt_tan6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %30, ptr noundef nonnull align 8 dereferenceable(24) %46, ptr noundef nonnull align 8 dereferenceable(24) %42), !noalias !284
  call fastcc void @_ZN17bucle_libm_rt_tan6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %43, ptr dead_on_return noundef nonnull %29, ptr dead_on_return noundef nonnull %30), !noalias !254
  call void @llvm.lifetime.end.p0(ptr nonnull %29), !noalias !257
  call void @llvm.lifetime.end.p0(ptr nonnull %30), !noalias !257
  call void @llvm.lifetime.end.p0(ptr nonnull %42) #46, !noalias !257
  call void @llvm.lifetime.start.p0(ptr nonnull %27), !noalias !254
  call void @llvm.lifetime.start.p0(ptr nonnull %28), !noalias !254
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %27, ptr noundef nonnull readonly align 16 dereferenceable(24) getelementptr inbounds nuw (i8, ptr @__const._ZN17bucle_libm_rt_tan12_GLOBAL__N_18tan_evalERKNS_6fputil11DyadicFloatILy128EEE.TAN_COEFFS, i64 48), i64 24, i1 false), !tbaa.struct !83, !noalias !287
  call fastcc void @_ZN17bucle_libm_rt_tan6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %28, ptr noundef nonnull align 8 dereferenceable(24) %46, ptr noundef nonnull align 8 dereferenceable(24) %43), !noalias !287
  call fastcc void @_ZN17bucle_libm_rt_tan6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %44, ptr dead_on_return noundef nonnull %27, ptr dead_on_return noundef nonnull %28), !noalias !251
  call void @llvm.lifetime.end.p0(ptr nonnull %27), !noalias !254
  call void @llvm.lifetime.end.p0(ptr nonnull %28), !noalias !254
  call void @llvm.lifetime.end.p0(ptr nonnull %43) #46, !noalias !254
  call void @llvm.lifetime.start.p0(ptr nonnull %25), !noalias !251
  call void @llvm.lifetime.start.p0(ptr nonnull %26), !noalias !251
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %25, ptr noundef nonnull readonly align 8 dereferenceable(24) getelementptr inbounds nuw (i8, ptr @__const._ZN17bucle_libm_rt_tan12_GLOBAL__N_18tan_evalERKNS_6fputil11DyadicFloatILy128EEE.TAN_COEFFS, i64 24), i64 24, i1 false), !tbaa.struct !83, !noalias !290
  call fastcc void @_ZN17bucle_libm_rt_tan6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %26, ptr noundef nonnull align 8 dereferenceable(24) %46, ptr noundef nonnull align 8 dereferenceable(24) %44), !noalias !290
  call fastcc void @_ZN17bucle_libm_rt_tan6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %45, ptr dead_on_return noundef nonnull %25, ptr dead_on_return noundef nonnull %26), !noalias !248
  call void @llvm.lifetime.end.p0(ptr nonnull %25), !noalias !251
  call void @llvm.lifetime.end.p0(ptr nonnull %26), !noalias !251
  call void @llvm.lifetime.end.p0(ptr nonnull %44) #46, !noalias !251
  call void @llvm.lifetime.start.p0(ptr nonnull %23), !noalias !248
  call void @llvm.lifetime.start.p0(ptr nonnull %24), !noalias !248
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %23, ptr noundef nonnull readonly align 16 dereferenceable(24) @__const._ZN17bucle_libm_rt_tan12_GLOBAL__N_18tan_evalERKNS_6fputil11DyadicFloatILy128EEE.TAN_COEFFS, i64 24, i1 false), !tbaa.struct !83, !noalias !293
  call fastcc void @_ZN17bucle_libm_rt_tan6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %24, ptr noundef nonnull align 8 dereferenceable(24) %46, ptr noundef nonnull align 8 dereferenceable(24) %45), !noalias !293
  call fastcc void @_ZN17bucle_libm_rt_tan6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %47, ptr dead_on_return noundef nonnull %23, ptr dead_on_return noundef nonnull %24), !noalias !245
  call void @llvm.lifetime.end.p0(ptr nonnull %23), !noalias !248
  call void @llvm.lifetime.end.p0(ptr nonnull %24), !noalias !248
  call void @llvm.lifetime.end.p0(ptr nonnull %45) #46, !noalias !248
  call fastcc void @_ZN17bucle_libm_rt_tan6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %60, ptr noundef nonnull align 8 dereferenceable(24) %59, ptr noundef nonnull align 8 dereferenceable(24) %47)
  call void @llvm.lifetime.end.p0(ptr nonnull %47) #46, !noalias !245
  call void @llvm.lifetime.end.p0(ptr nonnull %46) #46, !noalias !245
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
  call void @llvm.lifetime.start.p0(ptr nonnull %62) #46
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %62, ptr noundef nonnull align 8 dereferenceable(24) %439, i64 24, i1 false), !tbaa.struct !83
  %451 = icmp eq i32 %441, 0
  br i1 %451, label %452, label %453

452:                                              ; preds = %450
  store i8 1, ptr %62, align 8, !tbaa !81, !alias.scope !296
  br label %453

453:                                              ; preds = %452, %450
  call void @llvm.lifetime.start.p0(ptr nonnull %63) #46
  store i8 %443, ptr %64, align 8, !tbaa !81
  %454 = getelementptr inbounds nuw i8, ptr %64, i64 1
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(23) %454, ptr noundef nonnull align 1 dereferenceable(23) %440, i64 23, i1 false)
  call fastcc void @_ZN17bucle_libm_rt_tan6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %65, ptr noundef nonnull align 8 dereferenceable(24) %61, ptr noundef nonnull align 8 dereferenceable(24) %60)
  call fastcc void @_ZN17bucle_libm_rt_tan6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %63, ptr dead_on_return noundef nonnull %64, ptr dead_on_return noundef nonnull %65)
  call fastcc void @_ZN17bucle_libm_rt_tan6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %66, ptr noundef nonnull align 8 dereferenceable(24) %62, ptr noundef nonnull align 8 dereferenceable(24) %60)
  call fastcc void @_ZN17bucle_libm_rt_tan6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %68, ptr dead_on_return noundef nonnull %61, ptr dead_on_return noundef nonnull %66)
  call void @llvm.lifetime.start.p0(ptr nonnull %67) #46
  call void @llvm.lifetime.start.p0(ptr nonnull %17)
  call void @llvm.lifetime.start.p0(ptr nonnull %18)
  call void @llvm.lifetime.start.p0(ptr nonnull %21)
  call void @llvm.lifetime.start.p0(ptr nonnull %22)
  call void @llvm.lifetime.start.p0(ptr nonnull %14) #46, !noalias !299
  %455 = getelementptr inbounds nuw i8, ptr %14, i64 4
  %456 = bitcast double %207 to i64
  %457 = lshr i64 %456, 63
  %458 = trunc nuw nsw i64 %457 to i8
  store i8 %458, ptr %14, align 8, !tbaa !81, !noalias !299
  %459 = lshr i64 %456, 52
  %460 = trunc nuw nsw i64 %459 to i32
  %461 = and i32 %460, 2047
  %462 = fcmp oeq double %207, 0.000000e+00
  %463 = icmp eq i32 %461, 0
  %464 = add nsw i32 %461, -1075
  %465 = select i1 %463, i32 -1074, i32 %464
  %466 = select i1 %462, i32 -52, i32 %465
  store i32 %466, ptr %455, align 4, !tbaa !237, !noalias !299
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
  store i32 %476, ptr %455, align 4, !tbaa !237, !noalias !299
  %477 = shl i64 %471, %474
  br label %478

478:                                              ; preds = %473, %453
  %479 = phi i64 [ %477, %473 ], [ 0, %453 ]
  %480 = getelementptr inbounds nuw i8, ptr %14, i64 16
  %481 = getelementptr inbounds nuw i8, ptr %14, i64 8
  store i64 0, ptr %481, align 8, !noalias !299
  store i64 %479, ptr %480, align 8, !tbaa !84, !noalias !299
  %482 = load i8, ptr %68, align 8, !tbaa !81, !noalias !299
  %483 = and i8 %482, 1
  %484 = xor i8 %483, 1
  store i8 %484, ptr %68, align 8, !tbaa !81, !noalias !299
  call void @llvm.lifetime.start.p0(ptr nonnull %15) #46, !noalias !299
  call void @llvm.lifetime.start.p0(ptr nonnull %16) #46, !noalias !299
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %17, ptr noundef nonnull align 8 dereferenceable(24) @__const._ZN17bucle_libm_rt_tan12_GLOBAL__N_118newton_raphson_divERKNS_6fputil11DyadicFloatILy128EEES3_d.TWO, i64 24, i1 false), !tbaa.struct !83, !noalias !299
  call fastcc void @_ZN17bucle_libm_rt_tan6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %18, ptr noundef nonnull align 8 dereferenceable(24) %68, ptr noundef nonnull align 8 dereferenceable(24) %14), !noalias !299
  call fastcc void @_ZN17bucle_libm_rt_tan6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %16, ptr dead_on_return noundef nonnull %17, ptr dead_on_return noundef nonnull %18), !noalias !299
  call fastcc void @_ZN17bucle_libm_rt_tan6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %15, ptr noundef nonnull align 8 dereferenceable(24) %14, ptr noundef nonnull align 8 dereferenceable(24) %16), !noalias !299
  call void @llvm.lifetime.end.p0(ptr nonnull %16) #46, !noalias !299
  call void @llvm.lifetime.start.p0(ptr nonnull %19) #46, !noalias !299
  call void @llvm.lifetime.start.p0(ptr nonnull %20) #46, !noalias !299
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %21, ptr noundef nonnull align 8 dereferenceable(24) @__const._ZN17bucle_libm_rt_tan12_GLOBAL__N_118newton_raphson_divERKNS_6fputil11DyadicFloatILy128EEES3_d.TWO, i64 24, i1 false), !tbaa.struct !83, !noalias !299
  call fastcc void @_ZN17bucle_libm_rt_tan6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %22, ptr noundef nonnull align 8 dereferenceable(24) %68, ptr noundef nonnull align 8 dereferenceable(24) %15), !noalias !299
  call fastcc void @_ZN17bucle_libm_rt_tan6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %20, ptr dead_on_return noundef nonnull %21, ptr dead_on_return noundef nonnull %22), !noalias !299
  call fastcc void @_ZN17bucle_libm_rt_tan6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %19, ptr noundef nonnull align 8 dereferenceable(24) %15, ptr noundef nonnull align 8 dereferenceable(24) %20), !noalias !299
  call void @llvm.lifetime.end.p0(ptr nonnull %20) #46, !noalias !299
  call fastcc void @_ZN17bucle_libm_rt_tan6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind nonnull writable sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 %67, ptr noundef nonnull align 8 dereferenceable(24) %63, ptr noundef nonnull align 8 dereferenceable(24) %19)
  call void @llvm.lifetime.end.p0(ptr nonnull %19) #46, !noalias !299
  call void @llvm.lifetime.end.p0(ptr nonnull %15) #46, !noalias !299
  call void @llvm.lifetime.end.p0(ptr nonnull %14) #46, !noalias !299
  call void @llvm.lifetime.end.p0(ptr nonnull %17)
  call void @llvm.lifetime.end.p0(ptr nonnull %18)
  call void @llvm.lifetime.end.p0(ptr nonnull %21)
  call void @llvm.lifetime.end.p0(ptr nonnull %22)
  %485 = getelementptr inbounds nuw i8, ptr %67, i64 8
  %486 = load i64, ptr %485, align 8, !tbaa !98
  %487 = icmp eq i64 %486, 0
  %488 = getelementptr inbounds nuw i8, ptr %67, i64 16
  %489 = load i64, ptr %488, align 8
  %490 = icmp eq i64 %489, 0
  %491 = select i1 %487, i1 %490, i1 false
  br i1 %491, label %492, label %497

492:                                              ; preds = %478
  %493 = load i8, ptr %67, align 8, !tbaa !81
  %494 = zext i8 %493 to i64
  %495 = shl i64 %494, 63
  %496 = bitcast i64 %495 to double
  br label %_ZNK17bucle_libm_rt_tan6fputil11DyadicFloatILy128EE7fast_asIdLb0EvEET_v.exit.i

497:                                              ; preds = %478
  %498 = getelementptr inbounds nuw i8, ptr %67, i64 4
  %499 = load i32, ptr %498, align 4, !tbaa !237
  %500 = add i32 %499, 1150
  %501 = icmp sgt i32 %500, 2046
  br i1 %501, label %502, label %507

502:                                              ; preds = %497
  %503 = load i8, ptr %67, align 8, !tbaa !81
  %504 = trunc nuw i8 %503 to i1
  %505 = select i1 %504, double 0xFFE0000000000000, double 0x7FE0000000000000
  call void @llvm.lifetime.start.p0(ptr nonnull %4)
  store volatile double 2.000000e+00, ptr %4, align 8, !tbaa !78
  %.0..0..0..0..0..0..0..0..i.i = load volatile double, ptr %4, align 8, !tbaa !78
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
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %3, ptr noundef nonnull readonly align 8 dereferenceable(16) %485, i64 16, i1 false), !tbaa.struct !133, !noalias !302
  %515 = icmp eq i32 %510, 0
  br i1 %515, label %516, label %518

516:                                              ; preds = %514
  %517 = load i64, ptr %3, align 8, !noalias !302
  br label %531

518:                                              ; preds = %514
  %519 = zext nneg i32 %510 to i64
  %520 = lshr i64 %519, 6
  %521 = and i64 %519, 63
  %522 = icmp eq i64 %521, 0
  %523 = getelementptr inbounds nuw i64, ptr %3, i64 %520
  %524 = load i64, ptr %523, align 8, !tbaa !98, !noalias !305
  %525 = icmp eq i64 %520, 0
  %526 = getelementptr inbounds nuw i8, ptr %3, i64 8
  %527 = load i64, ptr %526, align 8, !noalias !302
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
  %536 = load i8, ptr %67, align 8, !tbaa !81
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
  store i64 1, ptr %2, align 8, !noalias !308
  %550 = getelementptr inbounds nuw i8, ptr %2, i64 8
  store i64 0, ptr %550, align 8, !tbaa !84, !noalias !308
  %551 = icmp eq i32 %546, 0
  br i1 %551, label %569, label %552

552:                                              ; preds = %548
  %553 = lshr i64 %549, 6
  %554 = and i64 %549, 63
  %555 = xor i64 %553, 1
  %556 = getelementptr inbounds nuw i64, ptr %2, i64 %555
  %557 = load i64, ptr %556, align 8, !tbaa !98, !noalias !311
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
  call void @llvm.lifetime.end.p0(ptr nonnull %67) #46
  call void @llvm.lifetime.end.p0(ptr nonnull %63) #46
  call void @llvm.lifetime.end.p0(ptr nonnull %62) #46
  call void @llvm.lifetime.end.p0(ptr nonnull %60) #46
  call void @llvm.lifetime.end.p0(ptr nonnull %59) #46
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
define internal fastcc void @_ZN17bucle_libm_rt_tan6fputil9quick_mulILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_(ptr dead_on_unwind noalias nonnull writable writeonly sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 captures(none) initializes((0, 1), (4, 24)) %0, ptr noundef nonnull readonly align 8 captures(none) dereferenceable(24) %1, ptr noundef nonnull readonly align 8 captures(none) dereferenceable(24) %2) unnamed_addr #31 {
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 4
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %6 = load i8, ptr %1, align 8, !tbaa !81
  %7 = load i8, ptr %2, align 8, !tbaa !81
  %8 = xor i8 %7, %6
  %9 = and i8 %8, 1
  store i8 %9, ptr %0, align 8, !tbaa !81
  %10 = getelementptr inbounds nuw i8, ptr %1, i64 4
  %11 = load i32, ptr %10, align 4, !tbaa !237
  %12 = getelementptr inbounds nuw i8, ptr %2, i64 4
  %13 = load i32, ptr %12, align 4, !tbaa !237
  %14 = add i32 %13, %11
  %15 = add i32 %14, 128
  store i32 %15, ptr %4, align 4, !tbaa !237
  %16 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %17 = load i64, ptr %16, align 8, !tbaa !98
  %18 = icmp eq i64 %17, 0
  %19 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %20 = load i64, ptr %19, align 8
  %21 = icmp eq i64 %20, 0
  %22 = select i1 %18, i1 %21, i1 false
  br i1 %22, label %123, label %23

23:                                               ; preds = %3
  %24 = getelementptr inbounds nuw i8, ptr %2, i64 8
  %25 = load i64, ptr %24, align 8, !tbaa !98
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
  store i64 %116, ptr %117, align 8, !tbaa !84
  %118 = icmp sgt i64 %116, -1
  br i1 %118, label %119, label %124

119:                                              ; preds = %31
  %120 = add i32 %14, 127
  store i32 %120, ptr %4, align 4, !tbaa !237
  %121 = tail call i64 @llvm.fshl.i64(i64 %116, i64 %113, i64 1)
  %122 = shl i64 %113, 1
  store i64 %122, ptr %5, align 8
  store i64 %121, ptr %117, align 8, !tbaa !84
  br label %124

123:                                              ; preds = %23, %3
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %5, i8 0, i64 16, i1 false)
  br label %124

124:                                              ; preds = %31, %119, %123
  ret void
}

; Function Attrs: inlinehint mustprogress nofree norecurse nosync nounwind willreturn memory(read, argmem: readwrite, inaccessiblemem: write, target_mem0: none, target_mem1: none) uwtable
define internal fastcc void @_ZN17bucle_libm_rt_tan6fputil9quick_addILy128EEENS0_11DyadicFloatIXT_EEES3_S3_(ptr dead_on_unwind noalias nonnull writable writeonly sret(%"struct.bucle_libm_rt::fputil::DyadicFloat") align 8 captures(none) initializes((0, 1), (4, 24)) %0, ptr dead_on_return noundef nonnull captures(none) %1, ptr dead_on_return noundef nonnull captures(none) %2) unnamed_addr #30 {
  %4 = alloca %"struct.bucle_libm_rt::cpp::array", align 8
  %5 = alloca %"struct.bucle_libm_rt::cpp::array", align 8
  %6 = alloca %"struct.bucle_libm_rt::cpp::array", align 8
  %7 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %8 = load i64, ptr %7, align 8, !tbaa !98
  %9 = icmp eq i64 %8, 0
  %10 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %11 = load i64, ptr %10, align 8
  %12 = icmp eq i64 %11, 0
  %13 = select i1 %9, i1 %12, i1 false
  br i1 %13, label %14, label %15

14:                                               ; preds = %3
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %0, ptr noundef nonnull align 8 dereferenceable(24) %2, i64 24, i1 false), !tbaa.struct !83
  br label %179

15:                                               ; preds = %3
  %16 = getelementptr inbounds nuw i8, ptr %2, i64 8
  %17 = load i64, ptr %16, align 8, !tbaa !98
  %18 = icmp eq i64 %17, 0
  %19 = getelementptr inbounds nuw i8, ptr %2, i64 16
  %20 = load i64, ptr %19, align 8
  %21 = icmp eq i64 %20, 0
  %22 = select i1 %18, i1 %21, i1 false
  br i1 %22, label %23, label %24

23:                                               ; preds = %15
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %0, ptr noundef nonnull align 8 dereferenceable(24) %1, i64 24, i1 false), !tbaa.struct !83
  br label %179

24:                                               ; preds = %15
  %25 = getelementptr inbounds nuw i8, ptr %1, i64 4
  %26 = load i32, ptr %25, align 4, !tbaa !237
  %27 = getelementptr inbounds nuw i8, ptr %2, i64 4
  %28 = load i32, ptr %27, align 4, !tbaa !237
  %29 = icmp sgt i32 %26, %28
  br i1 %29, label %30, label %49

30:                                               ; preds = %24
  %31 = sub i32 %26, %28
  %32 = icmp ult i32 %31, 128
  br i1 %32, label %33, label %48

33:                                               ; preds = %30
  store i32 %26, ptr %27, align 4, !tbaa !237
  call void @llvm.lifetime.start.p0(ptr nonnull %6)
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %6, ptr noundef nonnull align 8 dereferenceable(16) %16, i64 16, i1 false), !tbaa.struct !133
  %34 = zext nneg i32 %31 to i64
  %35 = lshr i64 %34, 6
  %36 = and i64 %34, 63
  %37 = icmp eq i64 %36, 0
  %38 = getelementptr inbounds nuw i64, ptr %6, i64 %35
  %39 = load i64, ptr %38, align 8, !tbaa !98, !noalias !314
  %40 = icmp eq i64 %35, 0
  %41 = getelementptr inbounds nuw i8, ptr %6, i64 8
  %42 = load i64, ptr %41, align 8
  %43 = select i1 %40, i64 %42, i64 0
  %44 = tail call i64 @llvm.fshr.i64(i64 %43, i64 %39, i64 %34)
  %45 = select i1 %37, i64 %39, i64 %44
  %46 = tail call i64 @llvm.fshr.i64(i64 0, i64 %43, i64 %34)
  %47 = select i1 %37, i64 %43, i64 %46
  store i64 %45, ptr %16, align 8
  store i64 %47, ptr %19, align 8, !tbaa !84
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
  store i32 %28, ptr %25, align 4, !tbaa !237
  call void @llvm.lifetime.start.p0(ptr nonnull %5)
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %5, ptr noundef nonnull align 8 dereferenceable(16) %7, i64 16, i1 false), !tbaa.struct !133
  %55 = zext nneg i32 %52 to i64
  %56 = lshr i64 %55, 6
  %57 = and i64 %55, 63
  %58 = icmp eq i64 %57, 0
  %59 = getelementptr inbounds nuw i64, ptr %5, i64 %56
  %60 = load i64, ptr %59, align 8, !tbaa !98, !noalias !317
  %61 = icmp eq i64 %56, 0
  %62 = getelementptr inbounds nuw i8, ptr %5, i64 8
  %63 = load i64, ptr %62, align 8
  %64 = select i1 %61, i64 %63, i64 0
  %65 = tail call i64 @llvm.fshr.i64(i64 %64, i64 %60, i64 %55)
  %66 = select i1 %58, i64 %60, i64 %65
  %67 = tail call i64 @llvm.fshr.i64(i64 0, i64 %64, i64 %55)
  %68 = select i1 %58, i64 %64, i64 %67
  store i64 %66, ptr %7, align 8
  store i64 %68, ptr %10, align 8, !tbaa !84
  call void @llvm.lifetime.end.p0(ptr nonnull %5)
  br label %70

69:                                               ; preds = %51
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 4 dereferenceable(20) %25, i8 0, i64 20, i1 false)
  br label %70

70:                                               ; preds = %69, %54, %48, %33, %49
  %71 = load i8, ptr %1, align 8, !tbaa !81
  %72 = load i8, ptr %2, align 8, !tbaa !81
  %73 = xor i8 %72, %71
  %74 = and i8 %73, 1
  %75 = icmp eq i8 %74, 0
  br i1 %75, label %76, label %105

76:                                               ; preds = %70
  %77 = load i32, ptr %25, align 4, !tbaa !237
  %78 = load i64, ptr %7, align 8
  %79 = load i64, ptr %10, align 8, !tbaa !84
  %80 = load i64, ptr %16, align 8, !tbaa !98
  %81 = tail call { i64, i1 } @llvm.uadd.with.overflow.i64(i64 %78, i64 %80)
  %82 = extractvalue { i64, i1 } %81, 1
  %83 = extractvalue { i64, i1 } %81, 0
  %84 = zext i1 %82 to i64
  %85 = load i64, ptr %19, align 8, !tbaa !98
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
  store i8 %71, ptr %0, align 8, !tbaa !81
  %102 = getelementptr inbounds nuw i8, ptr %0, i64 4
  store i32 %101, ptr %102, align 4, !tbaa !35
  %103 = getelementptr inbounds nuw i8, ptr %0, i64 8
  store i64 %100, ptr %103, align 8
  %104 = getelementptr inbounds nuw i8, ptr %0, i64 16
  store i64 %99, ptr %104, align 8, !tbaa !84
  br label %179

105:                                              ; preds = %70
  %106 = load i64, ptr %10, align 8, !tbaa !98
  %107 = load i64, ptr %19, align 8, !tbaa !98
  %108 = icmp eq i64 %106, %107
  %109 = load i64, ptr %7, align 8
  %110 = load i64, ptr %16, align 8, !tbaa !98, !noalias !320
  br i1 %108, label %111, label %113, !llvm.loop !323

111:                                              ; preds = %105
  %112 = icmp eq i64 %109, %110
  br i1 %112, label %117, label %113, !llvm.loop !323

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
  %135 = load i32, ptr %134, align 4, !tbaa !237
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
  store i64 %132, ptr %149, align 8, !tbaa !84
  %150 = icmp eq i32 %146, 0
  br i1 %150, label %169, label %151

151:                                              ; preds = %140
  %152 = lshr i64 %148, 6
  %153 = and i64 %148, 63
  %154 = icmp samesign ult i32 %146, 128
  tail call void @llvm.assume(i1 %154)
  %155 = xor i64 %152, 1
  %156 = getelementptr inbounds nuw i64, ptr %4, i64 %155
  %157 = load i64, ptr %156, align 8, !tbaa !98, !noalias !324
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
  store i8 %131, ptr %0, align 8, !tbaa !81
  %176 = getelementptr inbounds nuw i8, ptr %0, i64 4
  store i32 %175, ptr %176, align 4, !tbaa !35
  %177 = getelementptr inbounds nuw i8, ptr %0, i64 8
  store i64 %174, ptr %177, align 8
  %178 = getelementptr inbounds nuw i8, ptr %0, i64 16
  store i64 %173, ptr %178, align 8, !tbaa !84
  br label %179

179:                                              ; preds = %98, %172, %23, %14
  ret void
}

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
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #46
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
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #46
  br i1 %64, label %83, label %74

74:                                               ; preds = %63, %57
  %75 = phi i16 [ %62, %57 ], [ %73, %63 ]
  %76 = phi i64 [ %61, %57 ], [ %72, %63 ]
  %77 = phi i16 [ %38, %57 ], [ 1, %63 ]
  %78 = phi i64 [ %58, %57 ], [ %53, %63 ]
  %79 = phi i64 [ 9007199254740992, %57 ], [ %69, %63 ]
  %80 = phi i32 [ 53, %57 ], [ %67, %63 ]
  store i64 %78, ptr %8, align 8, !tbaa !98
  %81 = getelementptr inbounds nuw i8, ptr %8, i64 8
  store i64 0, ptr %81, align 8, !tbaa !98
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #46
  store i64 %78, ptr %9, align 8, !tbaa !98
  %82 = getelementptr inbounds nuw i8, ptr %9, i64 8
  store i64 0, ptr %82, align 8, !tbaa !98
  br label %84

83:                                               ; preds = %63
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %8, i8 0, i64 16, i1 false)
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #46
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %9, i8 0, i64 16, i1 false)
  br label %84

84:                                               ; preds = %83, %74
  %85 = phi i32 [ %80, %74 ], [ 0, %83 ]
  %86 = phi i64 [ %79, %74 ], [ 1, %83 ]
  %87 = phi i16 [ %77, %74 ], [ 1, %83 ]
  %88 = phi i64 [ %76, %74 ], [ %72, %83 ]
  %89 = phi i16 [ %75, %74 ], [ %73, %83 ]
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #46, !noalias !327
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(32) %7, i8 0, i64 32, i1 false), !noalias !327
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
  %100 = load i64, ptr %99, align 8, !tbaa !98, !noalias !327
  %101 = sub nsw i64 %91, %94
  %102 = getelementptr inbounds nuw i64, ptr %9, i64 %101
  %103 = load i64, ptr %102, align 8, !tbaa !98, !noalias !327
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
  store i64 %141, ptr %144, align 8, !tbaa !98, !noalias !327
  %145 = add nuw nsw i64 %91, 1
  %146 = icmp eq i64 %145, 4
  br i1 %146, label %147, label %90, !llvm.loop !332

147:                                              ; preds = %140
  %148 = load i64, ptr %7, align 8, !noalias !333
  %149 = getelementptr inbounds nuw i8, ptr %7, i64 8
  %150 = load i64, ptr %149, align 8, !noalias !333
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #46, !noalias !327
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #46
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #46
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #46
  %151 = icmp eq i64 %88, 0
  br i1 %151, label %155, label %152

152:                                              ; preds = %147
  store i64 %88, ptr %10, align 8, !tbaa !98
  %153 = getelementptr inbounds nuw i8, ptr %10, i64 8
  store i64 0, ptr %153, align 8, !tbaa !98
  call void @llvm.lifetime.start.p0(ptr nonnull %11) #46
  store i64 %88, ptr %11, align 8, !tbaa !98
  %154 = getelementptr inbounds nuw i8, ptr %11, i64 8
  store i64 0, ptr %154, align 8, !tbaa !98
  br label %156

155:                                              ; preds = %147
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %10, i8 0, i64 16, i1 false)
  call void @llvm.lifetime.start.p0(ptr nonnull %11) #46
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %11, i8 0, i64 16, i1 false)
  br label %156

156:                                              ; preds = %155, %152
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #46, !noalias !334
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(32) %6, i8 0, i64 32, i1 false), !noalias !334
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
  %167 = load i64, ptr %166, align 8, !tbaa !98, !noalias !334
  %168 = sub nsw i64 %158, %161
  %169 = getelementptr inbounds nuw i64, ptr %11, i64 %168
  %170 = load i64, ptr %169, align 8, !tbaa !98, !noalias !334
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
  store i64 %208, ptr %211, align 8, !tbaa !98, !noalias !334
  %212 = add nuw nsw i64 %158, 1
  %213 = icmp eq i64 %212, 4
  br i1 %213, label %214, label %157, !llvm.loop !339

214:                                              ; preds = %207
  %215 = load i64, ptr %6, align 8, !noalias !340
  %216 = getelementptr inbounds nuw i8, ptr %6, i64 8
  %217 = load i64, ptr %216, align 8, !noalias !340
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #46, !noalias !334
  call void @llvm.lifetime.end.p0(ptr nonnull %11) #46
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #46
  %218 = sub nsw i16 %87, %89
  %219 = shl nsw i16 %218, 1
  %220 = zext i16 %219 to i64
  call void @llvm.lifetime.start.p0(ptr nonnull %5)
  store i64 1, ptr %5, align 8, !noalias !341
  %221 = getelementptr inbounds nuw i8, ptr %5, i64 8
  store i64 0, ptr %221, align 8, !tbaa !84, !noalias !341
  %222 = icmp eq i16 %87, %89
  br i1 %222, label %242, label %223

223:                                              ; preds = %214
  %224 = lshr i64 %220, 6
  %225 = and i64 %220, 62
  %226 = icmp ult i16 %219, 128
  tail call void @llvm.assume(i1 %226)
  %227 = xor i64 %224, 1
  %228 = getelementptr inbounds nuw i64, ptr %5, i64 %227
  %229 = load i64, ptr %228, align 8, !tbaa !98, !noalias !344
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
  store i64 %217, ptr %254, align 8, !tbaa !84
  br i1 %222, label %267, label %255

255:                                              ; preds = %242
  %256 = lshr i64 %220, 6
  %257 = and i64 %220, 62
  %258 = icmp eq i64 %257, 0
  %259 = getelementptr inbounds nuw i64, ptr %4, i64 %256
  %260 = load i64, ptr %259, align 8, !tbaa !98, !noalias !347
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
  store i64 1, ptr %3, align 8, !noalias !350
  %279 = getelementptr inbounds nuw i8, ptr %3, i64 8
  store i64 0, ptr %279, align 8, !tbaa !84, !noalias !350
  %280 = lshr i64 %278, 6
  %281 = and i64 %278, 62
  %282 = xor i64 %280, 1
  %283 = getelementptr inbounds nuw i64, ptr %3, i64 %282
  %284 = load i64, ptr %283, align 8, !tbaa !98, !noalias !353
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
  br i1 %296, label %297, label %300, !llvm.loop !356

297:                                              ; preds = %293
  %298 = shl nuw nsw i64 %295, %281
  %299 = icmp eq i64 %272, %298
  br i1 %299, label %304, label %300, !llvm.loop !356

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
  %315 = load volatile float, ptr @_ZZN19bucle_libm_rt_hypot6fputil7generic15quick_get_roundEvE1x, align 4, !tbaa !170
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
  %364 = load volatile float, ptr @_ZZN19bucle_libm_rt_hypot6fputil7generic15quick_get_roundEvE1x, align 4, !tbaa !170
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
  br i1 %387, label %.loopexit.i.i, label %.preheader.i.i, !llvm.loop !357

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
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.181, ptr noundef nonnull @.str.6.157) #46
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.172, i64 noundef %0) #46
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.181, ptr noundef nonnull @.str.7.158) #46
  %7 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.172, i64 noundef %1) #46
  %8 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.181, ptr noundef nonnull @.str.8.159) #46
  %9 = add i64 %2, %1
  %10 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.172, i64 noundef %9) #46
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.191)
  tail call void @exit(i32 noundef 1) #48
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_out_of_memory(ptr noundef %0) local_unnamed_addr #22 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.181, ptr noundef nonnull @.str.166) #46
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.181, ptr noundef %0) #46
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.192)
  tail call void @exit(i32 noundef 1) #48
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_extent_error(ptr noundef %0, i64 noundef %1) local_unnamed_addr #22 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.181, ptr noundef nonnull @.str.2.179) #46
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.181, ptr noundef %0) #46
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.181, ptr noundef nonnull @.str.3.169) #46
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.172, i64 noundef %1) #46
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.193)
  tail call void @exit(i32 noundef 1) #48
  unreachable
}

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local noalias ptr @bucle_pool_malloc(i64 noundef %0) local_unnamed_addr #40 {
  %2 = icmp ult i64 %0, 257
  br i1 %2, label %3, label %87

3:                                                ; preds = %1
  %4 = add nuw nsw i64 %0, 15
  %5 = lshr i64 %4, 4
  %6 = tail call range(i64 0, 17) i64 @llvm.umax.i64(i64 %5, i64 1)
  %7 = shl nuw nsw i64 %6, 4
  %8 = add nuw nsw i64 %7, 16
  %9 = getelementptr inbounds nuw ptr, ptr @pool_current_page, i64 %6
  %10 = load ptr, ptr %9, align 8, !tbaa !358
  %11 = icmp eq ptr %10, null
  br i1 %11, label %25, label %12

12:                                               ; preds = %3
  %13 = getelementptr inbounds nuw i8, ptr %10, i64 16
  %14 = load ptr, ptr %13, align 8, !tbaa !359
  %15 = icmp eq ptr %14, null
  br i1 %15, label %16, label %71

16:                                               ; preds = %12
  %17 = getelementptr inbounds nuw i8, ptr %10, i64 32
  %18 = load ptr, ptr %17, align 8, !tbaa !362
  %19 = getelementptr inbounds nuw i8, ptr %10, i64 24
  %20 = load ptr, ptr %19, align 8, !tbaa !363
  %21 = ptrtoint ptr %18 to i64
  %22 = ptrtoint ptr %20 to i64
  %23 = sub i64 %21, %22
  %24 = icmp ult i64 %23, %8
  br i1 %24, label %25, label %76

25:                                               ; preds = %16, %3
  %26 = getelementptr inbounds nuw ptr, ptr @pool_partial_pages, i64 %6
  %27 = load ptr, ptr %26, align 8, !tbaa !358
  %28 = icmp eq ptr %27, null
  br i1 %28, label %44, label %29

29:                                               ; preds = %25
  %30 = getelementptr inbounds nuw i8, ptr %27, i64 8
  %31 = load ptr, ptr %30, align 8, !tbaa !364
  %32 = icmp eq ptr %31, null
  %33 = load ptr, ptr %27, align 8, !tbaa !365
  br i1 %32, label %35, label %34

34:                                               ; preds = %29
  store ptr %33, ptr %31, align 8, !tbaa !365
  br label %40

35:                                               ; preds = %29
  %36 = getelementptr inbounds nuw i8, ptr %27, i64 44
  %37 = load i32, ptr %36, align 4, !tbaa !366
  %38 = zext i32 %37 to i64
  %39 = getelementptr inbounds nuw ptr, ptr @pool_partial_pages, i64 %38
  store ptr %33, ptr %39, align 8, !tbaa !358
  br label %40

40:                                               ; preds = %35, %34
  %41 = icmp eq ptr %33, null
  br i1 %41, label %66, label %42

42:                                               ; preds = %40
  %43 = getelementptr inbounds nuw i8, ptr %33, i64 8
  store ptr %31, ptr %43, align 8, !tbaa !364
  br label %66

44:                                               ; preds = %25
  %45 = load ptr, ptr @pool_empty_pages, align 8, !tbaa !358
  %46 = icmp eq ptr %45, null
  br i1 %46, label %51, label %47

47:                                               ; preds = %44
  %48 = load ptr, ptr %45, align 8, !tbaa !365
  store ptr %48, ptr @pool_empty_pages, align 8, !tbaa !358
  %49 = load i32, ptr @pool_empty_count, align 4, !tbaa !31
  %50 = add i32 %49, -1
  store i32 %50, ptr @pool_empty_count, align 4, !tbaa !31
  br label %57

51:                                               ; preds = %44
  %52 = tail call dereferenceable_or_null(65536) ptr @malloc(i64 noundef 65536) #51
  %53 = icmp eq ptr %52, null
  br i1 %53, label %98, label %54

54:                                               ; preds = %51
  %55 = getelementptr inbounds nuw i8, ptr %52, i64 65536
  %56 = getelementptr inbounds nuw i8, ptr %52, i64 32
  store ptr %55, ptr %56, align 8, !tbaa !362
  br label %57

57:                                               ; preds = %47, %54
  %58 = phi ptr [ %45, %47 ], [ %52, %54 ]
  %59 = getelementptr inbounds nuw i8, ptr %58, i64 48
  store i32 0, ptr %59, align 8, !tbaa !367
  %60 = trunc nuw nsw i64 %6 to i32
  %61 = getelementptr inbounds nuw i8, ptr %58, i64 44
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %58, i8 0, i64 16, i1 false)
  store i32 %60, ptr %61, align 4, !tbaa !366
  %62 = getelementptr inbounds nuw i8, ptr %58, i64 16
  store ptr null, ptr %62, align 8, !tbaa !359
  %63 = getelementptr inbounds nuw i8, ptr %58, i64 64
  %64 = getelementptr inbounds nuw i8, ptr %58, i64 24
  store ptr %63, ptr %64, align 8, !tbaa !363
  %65 = getelementptr inbounds nuw i8, ptr %58, i64 40
  store i32 0, ptr %65, align 8, !tbaa !368
  store ptr %58, ptr %9, align 8, !tbaa !358
  br label %76

66:                                               ; preds = %42, %40
  %67 = getelementptr inbounds nuw i8, ptr %27, i64 48
  store i32 0, ptr %67, align 8, !tbaa !367
  %68 = getelementptr inbounds nuw i8, ptr %27, i64 16
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %27, i8 0, i64 16, i1 false)
  %69 = load ptr, ptr %68, align 8, !tbaa !359
  store ptr %27, ptr %9, align 8, !tbaa !358
  %70 = icmp eq ptr %69, null
  br i1 %70, label %._crit_edge, label %71

._crit_edge:                                      ; preds = %66
  %.phi.trans.insert = getelementptr inbounds nuw i8, ptr %27, i64 24
  %.pre = load ptr, ptr %.phi.trans.insert, align 8, !tbaa !363
  br label %76

71:                                               ; preds = %12, %66
  %72 = phi ptr [ %27, %66 ], [ %10, %12 ]
  %73 = phi ptr [ %69, %66 ], [ %14, %12 ]
  %74 = getelementptr inbounds nuw i8, ptr %72, i64 16
  %75 = load ptr, ptr %73, align 8, !tbaa !369
  store ptr %75, ptr %74, align 8, !tbaa !359
  br label %81

76:                                               ; preds = %._crit_edge, %16, %57
  %77 = phi ptr [ %63, %57 ], [ %.pre, %._crit_edge ], [ %20, %16 ]
  %78 = phi ptr [ %58, %57 ], [ %27, %._crit_edge ], [ %10, %16 ]
  %79 = getelementptr inbounds nuw i8, ptr %78, i64 24
  %80 = getelementptr inbounds nuw i8, ptr %77, i64 %8
  store ptr %80, ptr %79, align 8, !tbaa !363
  br label %81

81:                                               ; preds = %76, %71
  %82 = phi ptr [ %72, %71 ], [ %78, %76 ]
  %83 = phi ptr [ %73, %71 ], [ %77, %76 ]
  %84 = getelementptr inbounds nuw i8, ptr %82, i64 40
  %85 = load i32, ptr %84, align 8, !tbaa !368
  %86 = add i32 %85, 1
  store i32 %86, ptr %84, align 8, !tbaa !368
  store ptr %82, ptr %83, align 8, !tbaa !371
  br label %94

87:                                               ; preds = %1
  %88 = icmp ugt i64 %0, -17
  br i1 %88, label %98, label %89

89:                                               ; preds = %87
  %90 = add nuw i64 %0, 16
  %91 = tail call ptr @malloc(i64 noundef range(i64 273, 0) %90) #51
  %92 = icmp eq ptr %91, null
  br i1 %92, label %98, label %93

93:                                               ; preds = %89
  store ptr null, ptr %91, align 8, !tbaa !371
  br label %94

94:                                               ; preds = %81, %93
  %95 = phi ptr [ %91, %93 ], [ %83, %81 ]
  %96 = getelementptr inbounds nuw i8, ptr %95, i64 8
  store i64 5498700876338124098, ptr %96, align 8, !tbaa !68
  %97 = getelementptr inbounds nuw i8, ptr %95, i64 16
  br label %98

98:                                               ; preds = %94, %51, %89, %87
  %99 = phi ptr [ null, %87 ], [ null, %89 ], [ null, %51 ], [ %97, %94 ]
  ret ptr %99
}

; Function Attrs: nounwind allockind("free") uwtable
define dso_local void @bucle_pool_free(ptr allocptr noundef %0) local_unnamed_addr #41 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %64, label %3

3:                                                ; preds = %1
  %4 = getelementptr inbounds i8, ptr %0, i64 -8
  %5 = load i64, ptr %4, align 8, !tbaa !68
  %6 = icmp eq i64 %5, 5498700876338124098
  br i1 %6, label %8, label %7, !prof !372

7:                                                ; preds = %3
  tail call fastcc void @pool_foreign_block(ptr noundef nonnull @.str.177) #52
  unreachable

8:                                                ; preds = %3
  %9 = getelementptr inbounds i8, ptr %0, i64 -16
  %10 = load ptr, ptr %9, align 8, !tbaa !371
  %11 = icmp eq ptr %10, null
  br i1 %11, label %12, label %13

12:                                               ; preds = %8
  tail call void @free(ptr noundef nonnull %9)
  br label %64

13:                                               ; preds = %8
  %14 = getelementptr inbounds nuw i8, ptr %10, i64 16
  %15 = load ptr, ptr %14, align 8, !tbaa !359
  store ptr %15, ptr %9, align 8, !tbaa !369
  store ptr %9, ptr %14, align 8, !tbaa !359
  %16 = getelementptr inbounds nuw i8, ptr %10, i64 40
  %17 = load i32, ptr %16, align 8, !tbaa !368
  %18 = add i32 %17, -1
  store i32 %18, ptr %16, align 8, !tbaa !368
  %19 = getelementptr inbounds nuw i8, ptr %10, i64 44
  %20 = load i32, ptr %19, align 4, !tbaa !366
  %21 = zext i32 %20 to i64
  %22 = getelementptr inbounds nuw ptr, ptr @pool_current_page, i64 %21
  %23 = load ptr, ptr %22, align 8, !tbaa !358
  %24 = icmp eq ptr %10, %23
  %25 = icmp eq i32 %18, 0
  br i1 %24, label %26, label %30

26:                                               ; preds = %13
  br i1 %25, label %27, label %64

27:                                               ; preds = %26
  store ptr null, ptr %14, align 8, !tbaa !359
  %28 = getelementptr inbounds nuw i8, ptr %10, i64 64
  %29 = getelementptr inbounds nuw i8, ptr %10, i64 24
  store ptr %28, ptr %29, align 8, !tbaa !363
  store i32 0, ptr %16, align 8, !tbaa !368
  br label %64

30:                                               ; preds = %13
  %31 = getelementptr inbounds nuw i8, ptr %10, i64 48
  %32 = load i32, ptr %31, align 8, !tbaa !367
  %33 = icmp eq i32 %32, 0
  br i1 %25, label %34, label %55

34:                                               ; preds = %30
  br i1 %33, label %48, label %35

35:                                               ; preds = %34
  %36 = getelementptr inbounds nuw i8, ptr %10, i64 8
  %37 = load ptr, ptr %36, align 8, !tbaa !364
  %38 = icmp eq ptr %37, null
  %39 = load ptr, ptr %10, align 8, !tbaa !365
  br i1 %38, label %41, label %40

40:                                               ; preds = %35
  store ptr %39, ptr %37, align 8, !tbaa !365
  br label %43

41:                                               ; preds = %35
  %42 = getelementptr inbounds nuw ptr, ptr @pool_partial_pages, i64 %21
  store ptr %39, ptr %42, align 8, !tbaa !358
  br label %43

43:                                               ; preds = %41, %40
  %44 = icmp eq ptr %39, null
  br i1 %44, label %47, label %45

45:                                               ; preds = %43
  %46 = getelementptr inbounds nuw i8, ptr %39, i64 8
  store ptr %37, ptr %46, align 8, !tbaa !364
  br label %47

47:                                               ; preds = %43, %45
  store i32 0, ptr %31, align 8, !tbaa !367
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %10, i8 0, i64 16, i1 false)
  br label %48

48:                                               ; preds = %47, %34
  %49 = load i32, ptr @pool_empty_count, align 4, !tbaa !31
  %50 = icmp ugt i32 %49, 15
  br i1 %50, label %51, label %52

51:                                               ; preds = %48
  tail call void @free(ptr noundef nonnull %10)
  br label %64

52:                                               ; preds = %48
  %53 = load ptr, ptr @pool_empty_pages, align 8, !tbaa !358
  store ptr %53, ptr %10, align 8, !tbaa !365
  store ptr %10, ptr @pool_empty_pages, align 8, !tbaa !358
  %54 = add nuw nsw i32 %49, 1
  store i32 %54, ptr @pool_empty_count, align 4, !tbaa !31
  br label %64

55:                                               ; preds = %30
  br i1 %33, label %56, label %64

56:                                               ; preds = %55
  %57 = getelementptr inbounds nuw ptr, ptr @pool_partial_pages, i64 %21
  %58 = load ptr, ptr %57, align 8, !tbaa !358
  %59 = getelementptr inbounds nuw i8, ptr %10, i64 8
  store ptr null, ptr %59, align 8, !tbaa !364
  store ptr %58, ptr %10, align 8, !tbaa !365
  %60 = icmp eq ptr %58, null
  br i1 %60, label %63, label %61

61:                                               ; preds = %56
  %62 = getelementptr inbounds nuw i8, ptr %58, i64 8
  store ptr %10, ptr %62, align 8, !tbaa !364
  br label %63

63:                                               ; preds = %56, %61
  store ptr %10, ptr %57, align 8, !tbaa !358
  store i32 1, ptr %31, align 8, !tbaa !367
  br label %64

64:                                               ; preds = %12, %55, %63, %26, %27, %52, %51, %1
  ret void
}

; Function Attrs: cold nofree noinline noreturn nounwind optsize uwtable
define internal fastcc void @pool_foreign_block(ptr noundef %0) unnamed_addr #42 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.181, ptr noundef nonnull @.str.2.179) #46
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.181, ptr noundef %0) #46
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.194)
  tail call void @exit(i32 noundef 1) #48
  unreachable
}

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local noalias ptr @bucle_pool_calloc(i64 noundef %0, i64 noundef %1) local_unnamed_addr #43 {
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
  %18 = tail call ptr @calloc(i64 noundef 1, i64 noundef range(i64 273, 0) %17) #49
  %19 = icmp eq ptr %18, null
  br i1 %19, label %23, label %20

20:                                               ; preds = %16
  %21 = getelementptr inbounds nuw i8, ptr %18, i64 8
  store i64 5498700876338124098, ptr %21, align 8, !tbaa !68
  %22 = getelementptr inbounds nuw i8, ptr %18, i64 16
  br label %23

23:                                               ; preds = %13, %10, %14, %16, %20, %4
  %24 = phi ptr [ null, %4 ], [ null, %14 ], [ null, %10 ], [ %11, %13 ], [ %22, %20 ], [ null, %16 ]
  ret ptr %24
}

; Function Attrs: nounwind allockind("realloc") allocsize(1) uwtable
define dso_local noalias ptr @bucle_pool_realloc(ptr allocptr noundef %0, i64 noundef %1) local_unnamed_addr #44 {
  %3 = icmp eq ptr %0, null
  br i1 %3, label %4, label %6

4:                                                ; preds = %2
  %5 = tail call ptr @bucle_pool_malloc(i64 noundef %1)
  br label %36

6:                                                ; preds = %2
  %7 = getelementptr inbounds i8, ptr %0, i64 -8
  %8 = load i64, ptr %7, align 8, !tbaa !68
  %9 = icmp eq i64 %8, 5498700876338124098
  br i1 %9, label %11, label %10, !prof !372

10:                                               ; preds = %6
  tail call fastcc void @pool_foreign_block(ptr noundef nonnull @.str.1.178) #52
  unreachable

11:                                               ; preds = %6
  %12 = getelementptr inbounds i8, ptr %0, i64 -16
  %13 = icmp eq i64 %1, 0
  br i1 %13, label %14, label %15

14:                                               ; preds = %11
  tail call void @bucle_pool_free(ptr noundef nonnull %0)
  br label %36

15:                                               ; preds = %11
  %16 = load ptr, ptr %12, align 8, !tbaa !371
  %17 = icmp eq ptr %16, null
  br i1 %17, label %18, label %26

18:                                               ; preds = %15
  %19 = icmp ugt i64 %1, -17
  br i1 %19, label %36, label %20

20:                                               ; preds = %18
  %21 = add nuw i64 %1, 16
  %22 = tail call ptr @realloc(ptr noundef nonnull %12, i64 noundef range(i64 17, 0) %21) #50
  %23 = icmp eq ptr %22, null
  %24 = getelementptr inbounds nuw i8, ptr %22, i64 16
  %25 = select i1 %23, ptr null, ptr %24
  br label %36

26:                                               ; preds = %15
  %27 = getelementptr inbounds nuw i8, ptr %16, i64 44
  %28 = load i32, ptr %27, align 4, !tbaa !366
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

; Function Attrs: nofree nounwind
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #45

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr noundef readonly captures(none)) local_unnamed_addr #45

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
attributes #14 = { nofree norecurse nosync nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #15 = { mustprogress nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write) }
attributes #16 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #17 = { mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #18 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #19 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: read) "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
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
attributes #41 = { nounwind allockind("free") uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #42 = { cold nofree noinline noreturn nounwind optsize uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #43 = { mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(readwrite, target_mem0: none, target_mem1: none) uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #44 = { nounwind allockind("realloc") allocsize(1) uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #45 = { nofree nounwind }
attributes #46 = { nounwind }
attributes #47 = { cold }
attributes #48 = { cold noreturn nounwind }
attributes #49 = { allocsize(0,1) }
attributes #50 = { allocsize(1) }
attributes #51 = { allocsize(0) }
attributes #52 = { cold noreturn }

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
!53 = distinct !{!53, !54, !55, !56, !57}
!54 = !{!"llvm.loop.mustprogress"}
!55 = !{!"llvm.loop.vectorize.width", i32 1}
!56 = !{!"llvm.loop.interleave.count", i32 1}
!57 = !{!"llvm.loop.unroll.runtime.disable"}
!58 = !{!33, !33, i64 0}
!59 = distinct !{!59, !54, !55, !56, !57}
!60 = !{!61, !48, i64 32}
!61 = !{!"BucharList", !48, i64 0, !62, i64 8, !62, i64 16, !62, i64 24, !48, i64 32}
!62 = !{!"_BitInt(64)", !33, i64 0}
!63 = !{!61, !62, i64 8}
!64 = !{!61, !62, i64 16}
!65 = !{!61, !48, i64 0}
!66 = !{!61, !62, i64 24}
!67 = !{!45, !46, i64 8}
!68 = !{!69, !46, i64 8}
!69 = !{!"PoolHeader", !70, i64 0, !46, i64 8}
!70 = !{!"p1 _ZTS8PoolPage", !48, i64 0}
!71 = distinct !{!71, !54, !55, !56, !57}
!72 = distinct !{!72, !54, !55, !56, !57}
!73 = !{!74, !36, i64 0}
!74 = !{!"_ZTSN13bucle_libm_rt4math31range_reduction_double_internal19LargeRangeReductionE", !36, i64 0, !75, i64 8, !75, i64 16, !75, i64 24, !76, i64 32}
!75 = !{!"double", !37, i64 0}
!76 = !{!"_ZTSN13bucle_libm_rt10NumberPairIdEE", !75, i64 0, !75, i64 8}
!77 = !{!74, !75, i64 8}
!78 = !{!75, !75, i64 0}
!79 = !{!74, !75, i64 16}
!80 = !{!74, !75, i64 24}
!81 = !{!82, !82, i64 0}
!82 = !{!"bool", !37, i64 0}
!83 = !{i64 0, i64 1, !81, i64 4, i64 4, !35, i64 8, i64 16, !84}
!84 = !{!37, !37, i64 0}
!85 = !{!86}
!86 = distinct !{!86, !87, !"_ZZN13bucle_libm_rt4mathL3sinEdENKUljE_clEj: argument 0"}
!87 = distinct !{!87, !"_ZZN13bucle_libm_rt4mathL3sinEdENKUljE_clEj"}
!88 = !{!89}
!89 = distinct !{!89, !90, !"_ZZN13bucle_libm_rt4mathL3sinEdENKUljE_clEj: argument 0"}
!90 = distinct !{!90, !"_ZZN13bucle_libm_rt4mathL3sinEdENKUljE_clEj"}
!91 = !{!92, !36, i64 4}
!92 = !{!"_ZTSN13bucle_libm_rt6fputil11DyadicFloatILy128EEE", !93, i64 0, !36, i64 4, !94, i64 8}
!93 = !{!"_ZTSN13bucle_libm_rt4SignE", !82, i64 0}
!94 = !{!"_ZTSN13bucle_libm_rt6BigIntILy128ELb0EyEE", !95, i64 0}
!95 = !{!"_ZTSN13bucle_libm_rt3cpp5arrayIyLy2EEE", !37, i64 0}
!96 = !{!74, !75, i64 32}
!97 = !{!74, !75, i64 40}
!98 = !{!99, !99, i64 0}
!99 = !{!"long long", !37, i64 0}
!100 = !{!101}
!101 = distinct !{!101, !102, !"_ZN13bucle_libm_rt6fputilL8polyevalINS0_11DyadicFloatILy128EEEJS3_S3_S3_S3_S3_EEENS_3cpp9enable_ifIXgtstT_Ly8EES6_E4typeERKS6_SA_DpRKT0_: argument 0"}
!102 = distinct !{!102, !"_ZN13bucle_libm_rt6fputilL8polyevalINS0_11DyadicFloatILy128EEEJS3_S3_S3_S3_S3_EEENS_3cpp9enable_ifIXgtstT_Ly8EES6_E4typeERKS6_SA_DpRKT0_"}
!103 = !{!104, !101}
!104 = distinct !{!104, !105, !"_ZN13bucle_libm_rt6fputilL8polyevalINS0_11DyadicFloatILy128EEEJS3_S3_S3_S3_EEENS_3cpp9enable_ifIXgtstT_Ly8EES6_E4typeERKS6_SA_DpRKT0_: argument 0"}
!105 = distinct !{!105, !"_ZN13bucle_libm_rt6fputilL8polyevalINS0_11DyadicFloatILy128EEEJS3_S3_S3_S3_EEENS_3cpp9enable_ifIXgtstT_Ly8EES6_E4typeERKS6_SA_DpRKT0_"}
!106 = !{!107, !104, !101}
!107 = distinct !{!107, !108, !"_ZN13bucle_libm_rt6fputilL8polyevalINS0_11DyadicFloatILy128EEEJS3_S3_S3_EEENS_3cpp9enable_ifIXgtstT_Ly8EES6_E4typeERKS6_SA_DpRKT0_: argument 0"}
!108 = distinct !{!108, !"_ZN13bucle_libm_rt6fputilL8polyevalINS0_11DyadicFloatILy128EEEJS3_S3_S3_EEENS_3cpp9enable_ifIXgtstT_Ly8EES6_E4typeERKS6_SA_DpRKT0_"}
!109 = !{!110, !107, !104, !101}
!110 = distinct !{!110, !111, !"_ZN13bucle_libm_rt6fputilL8polyevalINS0_11DyadicFloatILy128EEEJS3_S3_EEENS_3cpp9enable_ifIXgtstT_Ly8EES6_E4typeERKS6_SA_DpRKT0_: argument 0"}
!111 = distinct !{!111, !"_ZN13bucle_libm_rt6fputilL8polyevalINS0_11DyadicFloatILy128EEEJS3_S3_EEENS_3cpp9enable_ifIXgtstT_Ly8EES6_E4typeERKS6_SA_DpRKT0_"}
!112 = !{!113, !110, !107, !104, !101}
!113 = distinct !{!113, !114, !"_ZN13bucle_libm_rt6fputilL8polyevalINS0_11DyadicFloatILy128EEEJS3_EEENS_3cpp9enable_ifIXgtstT_Ly8EES6_E4typeERKS6_SA_DpRKT0_: argument 0"}
!114 = distinct !{!114, !"_ZN13bucle_libm_rt6fputilL8polyevalINS0_11DyadicFloatILy128EEEJS3_EEENS_3cpp9enable_ifIXgtstT_Ly8EES6_E4typeERKS6_SA_DpRKT0_"}
!115 = !{!116, !113, !110, !107, !104, !101}
!116 = distinct !{!116, !117, !"_ZN13bucle_libm_rt6fputil12multiply_addILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_S5_: argument 0"}
!117 = distinct !{!117, !"_ZN13bucle_libm_rt6fputil12multiply_addILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_S5_"}
!118 = !{!119, !110, !107, !104, !101}
!119 = distinct !{!119, !120, !"_ZN13bucle_libm_rt6fputil12multiply_addILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_S5_: argument 0"}
!120 = distinct !{!120, !"_ZN13bucle_libm_rt6fputil12multiply_addILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_S5_"}
!121 = !{!122, !107, !104, !101}
!122 = distinct !{!122, !123, !"_ZN13bucle_libm_rt6fputil12multiply_addILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_S5_: argument 0"}
!123 = distinct !{!123, !"_ZN13bucle_libm_rt6fputil12multiply_addILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_S5_"}
!124 = !{!125, !104, !101}
!125 = distinct !{!125, !126, !"_ZN13bucle_libm_rt6fputil12multiply_addILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_S5_: argument 0"}
!126 = distinct !{!126, !"_ZN13bucle_libm_rt6fputil12multiply_addILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_S5_"}
!127 = !{!128, !101}
!128 = distinct !{!128, !129, !"_ZN13bucle_libm_rt6fputil12multiply_addILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_S5_: argument 0"}
!129 = distinct !{!129, !"_ZN13bucle_libm_rt6fputil12multiply_addILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_S5_"}
!130 = !{!131}
!131 = distinct !{!131, !132, !"_ZN13bucle_libm_rt6fputil12multiply_addILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_S5_: argument 0"}
!132 = distinct !{!132, !"_ZN13bucle_libm_rt6fputil12multiply_addILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_S5_"}
!133 = !{i64 0, i64 16, !84}
!134 = !{!135}
!135 = distinct !{!135, !136, !"_ZN13bucle_libm_rt9multiword5shiftILNS0_9DirectionE1ELb0EyLy2EEENS_3cpp5arrayIT1_XT2_EEES6_y: argument 0"}
!136 = distinct !{!136, !"_ZN13bucle_libm_rt9multiword5shiftILNS0_9DirectionE1ELb0EyLy2EEENS_3cpp5arrayIT1_XT2_EEES6_y"}
!137 = !{!138}
!138 = distinct !{!138, !139, !"_ZN13bucle_libm_rt9multiword5shiftILNS0_9DirectionE1ELb0EyLy2EEENS_3cpp5arrayIT1_XT2_EEES6_y: argument 0"}
!139 = distinct !{!139, !"_ZN13bucle_libm_rt9multiword5shiftILNS0_9DirectionE1ELb0EyLy2EEENS_3cpp5arrayIT1_XT2_EEES6_y"}
!140 = !{!141}
!141 = distinct !{!141, !142, !"_ZNK13bucle_libm_rt6BigIntILy128ELb0EyEmiERKS1_: argument 0"}
!142 = distinct !{!142, !"_ZNK13bucle_libm_rt6BigIntILy128ELb0EyEmiERKS1_"}
!143 = distinct !{!143, !54}
!144 = !{!145}
!145 = distinct !{!145, !146, !"_ZN13bucle_libm_rt9multiword5shiftILNS0_9DirectionE0ELb0EyLy2EEENS_3cpp5arrayIT1_XT2_EEES6_y: argument 0"}
!146 = distinct !{!146, !"_ZN13bucle_libm_rt9multiword5shiftILNS0_9DirectionE0ELb0EyLy2EEENS_3cpp5arrayIT1_XT2_EEES6_y"}
!147 = !{!148}
!148 = distinct !{!148, !149, !"_ZNK13bucle_libm_rt6BigIntILy128ELb0EyErsEy: argument 0"}
!149 = distinct !{!149, !"_ZNK13bucle_libm_rt6BigIntILy128ELb0EyErsEy"}
!150 = !{!151, !148}
!151 = distinct !{!151, !152, !"_ZN13bucle_libm_rt9multiword5shiftILNS0_9DirectionE1ELb0EyLy2EEENS_3cpp5arrayIT1_XT2_EEES6_y: argument 0"}
!152 = distinct !{!152, !"_ZN13bucle_libm_rt9multiword5shiftILNS0_9DirectionE1ELb0EyLy2EEENS_3cpp5arrayIT1_XT2_EEES6_y"}
!153 = !{!154}
!154 = distinct !{!154, !155, !"_ZNK13bucle_libm_rt6BigIntILy128ELb0EyElsEy: argument 0"}
!155 = distinct !{!155, !"_ZNK13bucle_libm_rt6BigIntILy128ELb0EyElsEy"}
!156 = !{!157, !154}
!157 = distinct !{!157, !158, !"_ZN13bucle_libm_rt9multiword5shiftILNS0_9DirectionE0ELb0EyLy2EEENS_3cpp5arrayIT1_XT2_EEES6_y: argument 0"}
!158 = distinct !{!158, !"_ZN13bucle_libm_rt9multiword5shiftILNS0_9DirectionE0ELb0EyLy2EEENS_3cpp5arrayIT1_XT2_EEES6_y"}
!159 = !{!160}
!160 = distinct !{!160, !161, !"_ZZN13bucle_libm_rt4mathL3cosEdENKUljE_clEj: argument 0"}
!161 = distinct !{!161, !"_ZZN13bucle_libm_rt4mathL3cosEdENKUljE_clEj"}
!162 = !{!163}
!163 = distinct !{!163, !164, !"_ZZN13bucle_libm_rt4mathL3cosEdENKUljE_clEj: argument 0"}
!164 = distinct !{!164, !"_ZZN13bucle_libm_rt4mathL3cosEdENKUljE_clEj"}
!165 = !{!76, !75, i64 8}
!166 = !{!167}
!167 = distinct !{!167, !168, !"_ZN13bucle_libm_rt6fputil3addIdEENS_10NumberPairIT_EERKS4_S6_: argument 0"}
!168 = distinct !{!168, !"_ZN13bucle_libm_rt6fputil3addIdEENS_10NumberPairIT_EERKS4_S6_"}
!169 = !{!76, !75, i64 0}
!170 = !{!171, !171, i64 0}
!171 = !{!"float", !37, i64 0}
!172 = !{!173}
!173 = distinct !{!173, !174, !"_ZN13bucle_libm_rt12_GLOBAL__N_18exp_f128Eddii: argument 0"}
!174 = distinct !{!174, !"_ZN13bucle_libm_rt12_GLOBAL__N_18exp_f128Eddii"}
!175 = !{!176, !75, i64 0}
!176 = !{!"_ZTSN13bucle_libm_rt6fputil12TripleDoubleE", !75, i64 0, !75, i64 8, !75, i64 16}
!177 = !{!178, !180, !173}
!178 = distinct !{!178, !179, !"_ZN13bucle_libm_rt6fputilL8polyevalINS0_11DyadicFloatILy128EEEJS3_S3_S3_S3_S3_S3_S3_EEENS_3cpp9enable_ifIXgtstT_Ly8EES6_E4typeERKS6_SA_DpRKT0_: argument 0"}
!179 = distinct !{!179, !"_ZN13bucle_libm_rt6fputilL8polyevalINS0_11DyadicFloatILy128EEEJS3_S3_S3_S3_S3_S3_S3_EEENS_3cpp9enable_ifIXgtstT_Ly8EES6_E4typeERKS6_SA_DpRKT0_"}
!180 = distinct !{!180, !181, !"_ZN13bucle_libm_rt12_GLOBAL__N_116poly_approx_f128ERKNS_6fputil11DyadicFloatILy128EEE: argument 0"}
!181 = distinct !{!181, !"_ZN13bucle_libm_rt12_GLOBAL__N_116poly_approx_f128ERKNS_6fputil11DyadicFloatILy128EEE"}
!182 = !{!183, !178, !180, !173}
!183 = distinct !{!183, !184, !"_ZN13bucle_libm_rt6fputil12multiply_addILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_S5_: argument 0"}
!184 = distinct !{!184, !"_ZN13bucle_libm_rt6fputil12multiply_addILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_S5_"}
!185 = !{!176, !75, i64 8}
!186 = !{!176, !75, i64 16}
!187 = !{!188}
!188 = distinct !{!188, !189, !"_ZN13bucle_libm_rt4math14expm1_internalL10expm1_f128Eddii: argument 0"}
!189 = distinct !{!189, !"_ZN13bucle_libm_rt4math14expm1_internalL10expm1_f128Eddii"}
!190 = !{!191, !193, !188}
!191 = distinct !{!191, !192, !"_ZN13bucle_libm_rt8internal6ParserINS_6BigIntILy128ELb0EyEEE5parseILi16EEES3_PKc: argument 0"}
!192 = distinct !{!192, !"_ZN13bucle_libm_rt8internal6ParserINS_6BigIntILy128ELb0EyEEE5parseILi16EEES3_PKc"}
!193 = distinct !{!193, !194, !"_ZN13bucle_libm_rt8internal17parse_with_prefixINS_6BigIntILy128ELb0EyEEEET_PKc: argument 0"}
!194 = distinct !{!194, !"_ZN13bucle_libm_rt8internal17parse_with_prefixINS_6BigIntILy128ELb0EyEEEET_PKc"}
!195 = !{!193, !188}
!196 = distinct !{!196, !54, !55, !56, !57}
!197 = distinct !{!197, !54, !55, !56, !57}
!198 = distinct !{!198, !199, !55, !56}
!199 = !{!"llvm.loop.unroll.disable"}
!200 = distinct !{!200, !54, !55, !56, !57}
!201 = distinct !{!201, !199, !55, !56}
!202 = !{!203, !188}
!203 = distinct !{!203, !204, !"_ZN13bucle_libm_rt9multiword5shiftILNS0_9DirectionE0ELb0EyLy2EEENS_3cpp5arrayIT1_XT2_EEES6_y: argument 0"}
!204 = distinct !{!204, !"_ZN13bucle_libm_rt9multiword5shiftILNS0_9DirectionE0ELb0EyLy2EEENS_3cpp5arrayIT1_XT2_EEES6_y"}
!205 = !{!206, !188}
!206 = distinct !{!206, !207, !"_ZN13bucle_libm_rt6fputil12multiply_addILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_S5_: argument 0"}
!207 = distinct !{!207, !"_ZN13bucle_libm_rt6fputil12multiply_addILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_S5_"}
!208 = !{!209}
!209 = distinct !{!209, !210, !"_ZN13bucle_libm_rt4math28log_range_reduction_internal19log_range_reductionEdRKNS1_5LogRRERNS_6fputil11DyadicFloatILy128EEE: argument 0"}
!210 = distinct !{!210, !"_ZN13bucle_libm_rt4math28log_range_reduction_internal19log_range_reductionEdRKNS1_5LogRRERNS_6fputil11DyadicFloatILy128EEE"}
!211 = !{!212, !214, !209}
!212 = distinct !{!212, !213, !"_ZNK13bucle_libm_rt6BigIntILy128ELb1EyE7ful_mulILy128EEEDaRKNS0_IXT_ELb1EyEE: argument 0"}
!213 = distinct !{!213, !"_ZNK13bucle_libm_rt6BigIntILy128ELb1EyE7ful_mulILy128EEEDaRKNS0_IXT_ELb1EyEE"}
!214 = distinct !{!214, !215, !"_ZNK13bucle_libm_rt6BigIntILy128ELb1EyEmlERKS1_: argument 0"}
!215 = distinct !{!215, !"_ZNK13bucle_libm_rt6BigIntILy128ELb1EyEmlERKS1_"}
!216 = distinct !{!216, !54, !55, !56, !57}
!217 = !{!214, !209}
!218 = !{!219}
!219 = distinct !{!219, !220, !"_ZNK13bucle_libm_rt6BigIntILy128ELb1EyEplERKS1_: argument 0"}
!220 = distinct !{!220, !"_ZNK13bucle_libm_rt6BigIntILy128ELb1EyEplERKS1_"}
!221 = !{!222, !224, !209}
!222 = distinct !{!222, !223, !"_ZNK13bucle_libm_rt6BigIntILy128ELb1EyE7ful_mulILy128EEEDaRKNS0_IXT_ELb1EyEE: argument 0"}
!223 = distinct !{!223, !"_ZNK13bucle_libm_rt6BigIntILy128ELb1EyE7ful_mulILy128EEEDaRKNS0_IXT_ELb1EyEE"}
!224 = distinct !{!224, !225, !"_ZNK13bucle_libm_rt6BigIntILy128ELb1EyEmlERKS1_: argument 0"}
!225 = distinct !{!225, !"_ZNK13bucle_libm_rt6BigIntILy128ELb1EyEmlERKS1_"}
!226 = distinct !{!226, !54, !55, !56, !57}
!227 = !{!224, !209}
!228 = !{!229, !209}
!229 = distinct !{!229, !230, !"_ZN13bucle_libm_rt9multiword5shiftILNS0_9DirectionE0ELb0EyLy2EEENS_3cpp5arrayIT1_XT2_EEES6_y: argument 0"}
!230 = distinct !{!230, !"_ZN13bucle_libm_rt9multiword5shiftILNS0_9DirectionE0ELb0EyLy2EEENS_3cpp5arrayIT1_XT2_EEES6_y"}
!231 = !{!232, !209}
!232 = distinct !{!232, !233, !"_ZN13bucle_libm_rt9multiword5shiftILNS0_9DirectionE0ELb0EyLy2EEENS_3cpp5arrayIT1_XT2_EEES6_y: argument 0"}
!233 = distinct !{!233, !"_ZN13bucle_libm_rt9multiword5shiftILNS0_9DirectionE0ELb0EyLy2EEENS_3cpp5arrayIT1_XT2_EEES6_y"}
!234 = !{!235}
!235 = distinct !{!235, !236, !"_ZN17bucle_libm_rt_tan4math31range_reduction_double_internalL26range_reduction_small_f128Ed: argument 0"}
!236 = distinct !{!236, !"_ZN17bucle_libm_rt_tan4math31range_reduction_double_internalL26range_reduction_small_f128Ed"}
!237 = !{!238, !36, i64 4}
!238 = !{!"_ZTSN17bucle_libm_rt_tan6fputil11DyadicFloatILy128EEE", !239, i64 0, !36, i64 4, !240, i64 8}
!239 = !{!"_ZTSN17bucle_libm_rt_tan4SignE", !82, i64 0}
!240 = !{!"_ZTSN17bucle_libm_rt_tan6BigIntILy128ELb0EyEE", !241, i64 0}
!241 = !{!"_ZTSN17bucle_libm_rt_tan3cpp5arrayIyLy2EEE", !37, i64 0}
!242 = !{!243}
!243 = distinct !{!243, !244, !"_ZNK17bucle_libm_rt_tan4math31range_reduction_double_internal19LargeRangeReduction8accurateEv: argument 0"}
!244 = distinct !{!244, !"_ZNK17bucle_libm_rt_tan4math31range_reduction_double_internal19LargeRangeReduction8accurateEv"}
!245 = !{!246}
!246 = distinct !{!246, !247, !"_ZN17bucle_libm_rt_tan12_GLOBAL__N_18tan_evalERKNS_6fputil11DyadicFloatILy128EEE: argument 0"}
!247 = distinct !{!247, !"_ZN17bucle_libm_rt_tan12_GLOBAL__N_18tan_evalERKNS_6fputil11DyadicFloatILy128EEE"}
!248 = !{!249, !246}
!249 = distinct !{!249, !250, !"_ZN17bucle_libm_rt_tan6fputilL8polyevalINS0_11DyadicFloatILy128EEEJS3_S3_S3_S3_S3_S3_S3_S3_EEENS_3cpp9enable_ifIXgtstT_Ly8EES6_E4typeERKS6_SA_DpRKT0_: argument 0"}
!250 = distinct !{!250, !"_ZN17bucle_libm_rt_tan6fputilL8polyevalINS0_11DyadicFloatILy128EEEJS3_S3_S3_S3_S3_S3_S3_S3_EEENS_3cpp9enable_ifIXgtstT_Ly8EES6_E4typeERKS6_SA_DpRKT0_"}
!251 = !{!252, !249, !246}
!252 = distinct !{!252, !253, !"_ZN17bucle_libm_rt_tan6fputilL8polyevalINS0_11DyadicFloatILy128EEEJS3_S3_S3_S3_S3_S3_S3_EEENS_3cpp9enable_ifIXgtstT_Ly8EES6_E4typeERKS6_SA_DpRKT0_: argument 0"}
!253 = distinct !{!253, !"_ZN17bucle_libm_rt_tan6fputilL8polyevalINS0_11DyadicFloatILy128EEEJS3_S3_S3_S3_S3_S3_S3_EEENS_3cpp9enable_ifIXgtstT_Ly8EES6_E4typeERKS6_SA_DpRKT0_"}
!254 = !{!255, !252, !249, !246}
!255 = distinct !{!255, !256, !"_ZN17bucle_libm_rt_tan6fputilL8polyevalINS0_11DyadicFloatILy128EEEJS3_S3_S3_S3_S3_S3_EEENS_3cpp9enable_ifIXgtstT_Ly8EES6_E4typeERKS6_SA_DpRKT0_: argument 0"}
!256 = distinct !{!256, !"_ZN17bucle_libm_rt_tan6fputilL8polyevalINS0_11DyadicFloatILy128EEEJS3_S3_S3_S3_S3_S3_EEENS_3cpp9enable_ifIXgtstT_Ly8EES6_E4typeERKS6_SA_DpRKT0_"}
!257 = !{!258, !255, !252, !249, !246}
!258 = distinct !{!258, !259, !"_ZN17bucle_libm_rt_tan6fputilL8polyevalINS0_11DyadicFloatILy128EEEJS3_S3_S3_S3_S3_EEENS_3cpp9enable_ifIXgtstT_Ly8EES6_E4typeERKS6_SA_DpRKT0_: argument 0"}
!259 = distinct !{!259, !"_ZN17bucle_libm_rt_tan6fputilL8polyevalINS0_11DyadicFloatILy128EEEJS3_S3_S3_S3_S3_EEENS_3cpp9enable_ifIXgtstT_Ly8EES6_E4typeERKS6_SA_DpRKT0_"}
!260 = !{!261, !258, !255, !252, !249, !246}
!261 = distinct !{!261, !262, !"_ZN17bucle_libm_rt_tan6fputilL8polyevalINS0_11DyadicFloatILy128EEEJS3_S3_S3_S3_EEENS_3cpp9enable_ifIXgtstT_Ly8EES6_E4typeERKS6_SA_DpRKT0_: argument 0"}
!262 = distinct !{!262, !"_ZN17bucle_libm_rt_tan6fputilL8polyevalINS0_11DyadicFloatILy128EEEJS3_S3_S3_S3_EEENS_3cpp9enable_ifIXgtstT_Ly8EES6_E4typeERKS6_SA_DpRKT0_"}
!263 = !{!264, !261, !258, !255, !252, !249, !246}
!264 = distinct !{!264, !265, !"_ZN17bucle_libm_rt_tan6fputilL8polyevalINS0_11DyadicFloatILy128EEEJS3_S3_S3_EEENS_3cpp9enable_ifIXgtstT_Ly8EES6_E4typeERKS6_SA_DpRKT0_: argument 0"}
!265 = distinct !{!265, !"_ZN17bucle_libm_rt_tan6fputilL8polyevalINS0_11DyadicFloatILy128EEEJS3_S3_S3_EEENS_3cpp9enable_ifIXgtstT_Ly8EES6_E4typeERKS6_SA_DpRKT0_"}
!266 = !{!267, !264, !261, !258, !255, !252, !249, !246}
!267 = distinct !{!267, !268, !"_ZN17bucle_libm_rt_tan6fputilL8polyevalINS0_11DyadicFloatILy128EEEJS3_S3_EEENS_3cpp9enable_ifIXgtstT_Ly8EES6_E4typeERKS6_SA_DpRKT0_: argument 0"}
!268 = distinct !{!268, !"_ZN17bucle_libm_rt_tan6fputilL8polyevalINS0_11DyadicFloatILy128EEEJS3_S3_EEENS_3cpp9enable_ifIXgtstT_Ly8EES6_E4typeERKS6_SA_DpRKT0_"}
!269 = !{!270, !267, !264, !261, !258, !255, !252, !249, !246}
!270 = distinct !{!270, !271, !"_ZN17bucle_libm_rt_tan6fputilL8polyevalINS0_11DyadicFloatILy128EEEJS3_EEENS_3cpp9enable_ifIXgtstT_Ly8EES6_E4typeERKS6_SA_DpRKT0_: argument 0"}
!271 = distinct !{!271, !"_ZN17bucle_libm_rt_tan6fputilL8polyevalINS0_11DyadicFloatILy128EEEJS3_EEENS_3cpp9enable_ifIXgtstT_Ly8EES6_E4typeERKS6_SA_DpRKT0_"}
!272 = !{!273, !270, !267, !264, !261, !258, !255, !252, !249, !246}
!273 = distinct !{!273, !274, !"_ZN17bucle_libm_rt_tan6fputil12multiply_addILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_S5_: argument 0"}
!274 = distinct !{!274, !"_ZN17bucle_libm_rt_tan6fputil12multiply_addILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_S5_"}
!275 = !{!276, !267, !264, !261, !258, !255, !252, !249, !246}
!276 = distinct !{!276, !277, !"_ZN17bucle_libm_rt_tan6fputil12multiply_addILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_S5_: argument 0"}
!277 = distinct !{!277, !"_ZN17bucle_libm_rt_tan6fputil12multiply_addILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_S5_"}
!278 = !{!279, !264, !261, !258, !255, !252, !249, !246}
!279 = distinct !{!279, !280, !"_ZN17bucle_libm_rt_tan6fputil12multiply_addILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_S5_: argument 0"}
!280 = distinct !{!280, !"_ZN17bucle_libm_rt_tan6fputil12multiply_addILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_S5_"}
!281 = !{!282, !261, !258, !255, !252, !249, !246}
!282 = distinct !{!282, !283, !"_ZN17bucle_libm_rt_tan6fputil12multiply_addILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_S5_: argument 0"}
!283 = distinct !{!283, !"_ZN17bucle_libm_rt_tan6fputil12multiply_addILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_S5_"}
!284 = !{!285, !258, !255, !252, !249, !246}
!285 = distinct !{!285, !286, !"_ZN17bucle_libm_rt_tan6fputil12multiply_addILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_S5_: argument 0"}
!286 = distinct !{!286, !"_ZN17bucle_libm_rt_tan6fputil12multiply_addILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_S5_"}
!287 = !{!288, !255, !252, !249, !246}
!288 = distinct !{!288, !289, !"_ZN17bucle_libm_rt_tan6fputil12multiply_addILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_S5_: argument 0"}
!289 = distinct !{!289, !"_ZN17bucle_libm_rt_tan6fputil12multiply_addILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_S5_"}
!290 = !{!291, !252, !249, !246}
!291 = distinct !{!291, !292, !"_ZN17bucle_libm_rt_tan6fputil12multiply_addILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_S5_: argument 0"}
!292 = distinct !{!292, !"_ZN17bucle_libm_rt_tan6fputil12multiply_addILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_S5_"}
!293 = !{!294, !249, !246}
!294 = distinct !{!294, !295, !"_ZN17bucle_libm_rt_tan6fputil12multiply_addILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_S5_: argument 0"}
!295 = distinct !{!295, !"_ZN17bucle_libm_rt_tan6fputil12multiply_addILy128EEENS0_11DyadicFloatIXT_EEERKS3_S5_S5_"}
!296 = !{!297}
!297 = distinct !{!297, !298, !"_ZZN17bucle_libm_rt_tan3tanEdENK3$_0clEj: argument 0"}
!298 = distinct !{!298, !"_ZZN17bucle_libm_rt_tan3tanEdENK3$_0clEj"}
!299 = !{!300}
!300 = distinct !{!300, !301, !"_ZN17bucle_libm_rt_tan12_GLOBAL__N_118newton_raphson_divERKNS_6fputil11DyadicFloatILy128EEES3_d: argument 0"}
!301 = distinct !{!301, !"_ZN17bucle_libm_rt_tan12_GLOBAL__N_118newton_raphson_divERKNS_6fputil11DyadicFloatILy128EEES3_d"}
!302 = !{!303}
!303 = distinct !{!303, !304, !"_ZNK17bucle_libm_rt_tan6BigIntILy128ELb0EyErsEy: argument 0"}
!304 = distinct !{!304, !"_ZNK17bucle_libm_rt_tan6BigIntILy128ELb0EyErsEy"}
!305 = !{!306, !303}
!306 = distinct !{!306, !307, !"_ZN17bucle_libm_rt_tan9multiword5shiftILNS0_9DirectionE1ELb0EyLy2EEENS_3cpp5arrayIT1_XT2_EEES6_y: argument 0"}
!307 = distinct !{!307, !"_ZN17bucle_libm_rt_tan9multiword5shiftILNS0_9DirectionE1ELb0EyLy2EEENS_3cpp5arrayIT1_XT2_EEES6_y"}
!308 = !{!309}
!309 = distinct !{!309, !310, !"_ZNK17bucle_libm_rt_tan6BigIntILy128ELb0EyElsEy: argument 0"}
!310 = distinct !{!310, !"_ZNK17bucle_libm_rt_tan6BigIntILy128ELb0EyElsEy"}
!311 = !{!312, !309}
!312 = distinct !{!312, !313, !"_ZN17bucle_libm_rt_tan9multiword5shiftILNS0_9DirectionE0ELb0EyLy2EEENS_3cpp5arrayIT1_XT2_EEES6_y: argument 0"}
!313 = distinct !{!313, !"_ZN17bucle_libm_rt_tan9multiword5shiftILNS0_9DirectionE0ELb0EyLy2EEENS_3cpp5arrayIT1_XT2_EEES6_y"}
!314 = !{!315}
!315 = distinct !{!315, !316, !"_ZN17bucle_libm_rt_tan9multiword5shiftILNS0_9DirectionE1ELb0EyLy2EEENS_3cpp5arrayIT1_XT2_EEES6_y: argument 0"}
!316 = distinct !{!316, !"_ZN17bucle_libm_rt_tan9multiword5shiftILNS0_9DirectionE1ELb0EyLy2EEENS_3cpp5arrayIT1_XT2_EEES6_y"}
!317 = !{!318}
!318 = distinct !{!318, !319, !"_ZN17bucle_libm_rt_tan9multiword5shiftILNS0_9DirectionE1ELb0EyLy2EEENS_3cpp5arrayIT1_XT2_EEES6_y: argument 0"}
!319 = distinct !{!319, !"_ZN17bucle_libm_rt_tan9multiword5shiftILNS0_9DirectionE1ELb0EyLy2EEENS_3cpp5arrayIT1_XT2_EEES6_y"}
!320 = !{!321}
!321 = distinct !{!321, !322, !"_ZNK17bucle_libm_rt_tan6BigIntILy128ELb0EyEmiERKS1_: argument 0"}
!322 = distinct !{!322, !"_ZNK17bucle_libm_rt_tan6BigIntILy128ELb0EyEmiERKS1_"}
!323 = distinct !{!323, !54}
!324 = !{!325}
!325 = distinct !{!325, !326, !"_ZN17bucle_libm_rt_tan9multiword5shiftILNS0_9DirectionE0ELb0EyLy2EEENS_3cpp5arrayIT1_XT2_EEES6_y: argument 0"}
!326 = distinct !{!326, !"_ZN17bucle_libm_rt_tan9multiword5shiftILNS0_9DirectionE0ELb0EyLy2EEENS_3cpp5arrayIT1_XT2_EEES6_y"}
!327 = !{!328, !330}
!328 = distinct !{!328, !329, !"_ZNK19bucle_libm_rt_hypot6BigIntILy128ELb0EyE7ful_mulILy128EEEDaRKNS0_IXT_ELb0EyEE: argument 0"}
!329 = distinct !{!329, !"_ZNK19bucle_libm_rt_hypot6BigIntILy128ELb0EyE7ful_mulILy128EEEDaRKNS0_IXT_ELb0EyEE"}
!330 = distinct !{!330, !331, !"_ZNK19bucle_libm_rt_hypot6BigIntILy128ELb0EyEmlERKS1_: argument 0"}
!331 = distinct !{!331, !"_ZNK19bucle_libm_rt_hypot6BigIntILy128ELb0EyEmlERKS1_"}
!332 = distinct !{!332, !54, !55, !56, !57}
!333 = !{!330}
!334 = !{!335, !337}
!335 = distinct !{!335, !336, !"_ZNK19bucle_libm_rt_hypot6BigIntILy128ELb0EyE7ful_mulILy128EEEDaRKNS0_IXT_ELb0EyEE: argument 0"}
!336 = distinct !{!336, !"_ZNK19bucle_libm_rt_hypot6BigIntILy128ELb0EyE7ful_mulILy128EEEDaRKNS0_IXT_ELb0EyEE"}
!337 = distinct !{!337, !338, !"_ZNK19bucle_libm_rt_hypot6BigIntILy128ELb0EyEmlERKS1_: argument 0"}
!338 = distinct !{!338, !"_ZNK19bucle_libm_rt_hypot6BigIntILy128ELb0EyEmlERKS1_"}
!339 = distinct !{!339, !54, !55, !56, !57}
!340 = !{!337}
!341 = !{!342}
!342 = distinct !{!342, !343, !"_ZNK19bucle_libm_rt_hypot6BigIntILy128ELb0EyElsEy: argument 0"}
!343 = distinct !{!343, !"_ZNK19bucle_libm_rt_hypot6BigIntILy128ELb0EyElsEy"}
!344 = !{!345, !342}
!345 = distinct !{!345, !346, !"_ZN19bucle_libm_rt_hypot9multiword5shiftILNS0_9DirectionE0ELb0EyLy2EEENS_3cpp5arrayIT1_XT2_EEES6_y: argument 0"}
!346 = distinct !{!346, !"_ZN19bucle_libm_rt_hypot9multiword5shiftILNS0_9DirectionE0ELb0EyLy2EEENS_3cpp5arrayIT1_XT2_EEES6_y"}
!347 = !{!348}
!348 = distinct !{!348, !349, !"_ZN19bucle_libm_rt_hypot9multiword5shiftILNS0_9DirectionE1ELb0EyLy2EEENS_3cpp5arrayIT1_XT2_EEES6_y: argument 0"}
!349 = distinct !{!349, !"_ZN19bucle_libm_rt_hypot9multiword5shiftILNS0_9DirectionE1ELb0EyLy2EEENS_3cpp5arrayIT1_XT2_EEES6_y"}
!350 = !{!351}
!351 = distinct !{!351, !352, !"_ZNK19bucle_libm_rt_hypot6BigIntILy128ELb0EyElsEy: argument 0"}
!352 = distinct !{!352, !"_ZNK19bucle_libm_rt_hypot6BigIntILy128ELb0EyElsEy"}
!353 = !{!354, !351}
!354 = distinct !{!354, !355, !"_ZN19bucle_libm_rt_hypot9multiword5shiftILNS0_9DirectionE0ELb0EyLy2EEENS_3cpp5arrayIT1_XT2_EEES6_y: argument 0"}
!355 = distinct !{!355, !"_ZN19bucle_libm_rt_hypot9multiword5shiftILNS0_9DirectionE0ELb0EyLy2EEENS_3cpp5arrayIT1_XT2_EEES6_y"}
!356 = distinct !{!356, !54}
!357 = distinct !{!357, !54, !55, !56, !57}
!358 = !{!70, !70, i64 0}
!359 = !{!360, !361, i64 16}
!360 = !{!"PoolPage", !70, i64 0, !70, i64 8, !361, i64 16, !47, i64 24, !47, i64 32, !32, i64 40, !32, i64 44, !32, i64 48}
!361 = !{!"p1 _ZTS8PoolFree", !48, i64 0}
!362 = !{!360, !47, i64 32}
!363 = !{!360, !47, i64 24}
!364 = !{!360, !70, i64 8}
!365 = !{!360, !70, i64 0}
!366 = !{!360, !32, i64 44}
!367 = !{!360, !32, i64 48}
!368 = !{!360, !32, i64 40}
!369 = !{!370, !361, i64 0}
!370 = !{!"PoolFree", !361, i64 0}
!371 = !{!69, !70, i64 0}
!372 = !{!"branch_weights", !"expected", i32 2000, i32 1}
