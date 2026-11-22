; ModuleID = 'bucle-module'
source_filename = "bucle-module"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.BucleArcTypeDesc = type { ptr, i64, ptr, ptr, ptr, ptr }
%"struct.bucle_libm_rt::NumberPair" = type { double, double }
%"struct.bucle_libm_rt::fputil::TripleDouble" = type { double, double, double }

$bucle_arc_registry = comdat any

$bucle_arc_count = comdat any

@.str.3 = private unnamed_addr constant [3 x i8] c"%g\00", align 1
@kBubasStringTypeId = internal unnamed_addr global i32 0, align 4
@kBubasStringDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str.2.9, i64 16, ptr @bubas_string_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str.10 = private unnamed_addr constant [7 x i8] c"string\00", align 1
@.str.2.9 = private unnamed_addr constant [13 x i8] c"bubas_string\00", align 1
@_ZN17bucle_libm_rt_pow25common_constants_internalL2RDE = internal unnamed_addr constant [128 x double] [double 1.000000e+00, double 0x3FEFC00000000000, double 9.843750e-01, double 0x3FEF400000000000, double 9.687500e-01, double 0x3FEEC00000000000, double 9.531250e-01, double 0x3FEE400000000000, double 9.375000e-01, double 0x3FEDE00000000000, double 0x3FEDA00000000000, double 0x3FED600000000000, double 0x3FED400000000000, double 9.062500e-01, double 0x3FECC00000000000, double 0x3FECA00000000000, double 0x3FEC600000000000, double 0x3FEC400000000000, double 8.750000e-01, double 0x3FEBE00000000000, double 0x3FEBA00000000000, double 8.593750e-01, double 0x3FEB400000000000, double 0x3FEB200000000000, double 0x3FEAE00000000000, double 0x3FEAC00000000000, double 8.281250e-01, double 0x3FEA600000000000, double 0x3FEA400000000000, double 8.125000e-01, double 0x3FE9E00000000000, double 0x3FE9C00000000000, double 7.968750e-01, double 0x3FE9600000000000, double 0x3FE9400000000000, double 0x3FE9200000000000, double 7.812500e-01, double 0x3FE8C00000000000, double 0x3FE8A00000000000, double 7.656250e-01, double 0x3FE8600000000000, double 0x3FE8400000000000, double 7.500000e-01, double 0x3FE7E00000000000, double 0x3FE7C00000000000, double 0x3FE7A00000000000, double 7.343750e-01, double 0x3FE7600000000000, double 0x3FE7400000000000, double 0x3FE7200000000000, double 7.187500e-01, double 0x3FE6E00000000000, double 0x3FE6C00000000000, double 0x3FE6A00000000000, double 7.031250e-01, double 0x3FE6600000000000, double 0x3FE6400000000000, double 0x3FE6200000000000, double 6.875000e-01, double 0x3FE5E00000000000, double 0x3FE5C00000000000, double 0x3FE5A00000000000, double 6.718750e-01, double 0x3FE5600000000000, double 0x3FE5400000000000, double 0x3FE5400000000000, double 0x3FE5200000000000, double 6.562500e-01, double 0x3FE4E00000000000, double 0x3FE4C00000000000, double 0x3FE4A00000000000, double 0x3FE4A00000000000, double 6.406250e-01, double 0x3FE4600000000000, double 0x3FE4400000000000, double 0x3FE4200000000000, double 6.250000e-01, double 6.250000e-01, double 0x3FE3E00000000000, double 0x3FE3C00000000000, double 0x3FE3A00000000000, double 0x3FE3A00000000000, double 6.093750e-01, double 0x3FE3600000000000, double 0x3FE3400000000000, double 0x3FE3400000000000, double 0x3FE3200000000000, double 5.937500e-01, double 5.937500e-01, double 0x3FE2E00000000000, double 0x3FE2C00000000000, double 0x3FE2C00000000000, double 0x3FE2A00000000000, double 5.781250e-01, double 5.781250e-01, double 0x3FE2600000000000, double 0x3FE2400000000000, double 0x3FE2400000000000, double 0x3FE2200000000000, double 5.625000e-01, double 5.625000e-01, double 0x3FE1E00000000000, double 0x3FE1C00000000000, double 0x3FE1C00000000000, double 0x3FE1A00000000000, double 0x3FE1A00000000000, double 5.468750e-01, double 0x3FE1600000000000, double 0x3FE1600000000000, double 0x3FE1400000000000, double 0x3FE1400000000000, double 0x3FE1200000000000, double 5.312500e-01, double 5.312500e-01, double 0x3FE0E00000000000, double 0x3FE0E00000000000, double 0x3FE0C00000000000, double 0x3FE0C00000000000, double 0x3FE0A00000000000, double 0x3FE0A00000000000, double 5.156250e-01, double 5.156250e-01, double 0x3FE0600000000000, double 0x3FE0600000000000, double 0x3FE0400000000000, double 0x3FE0400000000000, double 0x3FE0200000000000, double 5.000000e-01], align 16
@_ZN17bucle_libm_rt_pow12_GLOBAL__N_19LOG2_R_DDE = internal unnamed_addr constant [128 x %"struct.bucle_libm_rt::NumberPair"] [%"struct.bucle_libm_rt::NumberPair" zeroinitializer, %"struct.bucle_libm_rt::NumberPair" { double 0xBD319B14945CF6BA, double 0x3F872C7BA2100000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD495539356F93DC, double 0x3F9743EE86200000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D4ABE0A48F83604, double 0x3FA184B8E4C50000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D4635577970E040, double 0x3FA77394C9D90000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD2401FBAAA67E3C, double 0x3FAD6EBD1F200000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD45B1799CEAEB51, double 0x3FB1BB32A6008000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D47C407050799BF, double 0x3FB4C560FE688000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D4DA6339DA288FC, double 0x3FB7D60496CF8000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D4BE4F6F22DBBAD, double 0x3FB960CAF9AB8000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD2C760BC9B188C4, double 0x3FBC7B528B710000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D3164E932B2D51C, double 0x3FBF9C95DC1D0000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D2924AE921F7ECA, double 0x3FC097E38CE60000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD36D25A5B8A19B2, double 0x3FC22DADC2AB4000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D4E50A1644AC794, double 0x3FC3C6FB650CC000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D4F34BAA74A7942, double 0x3FC494F863B8C000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD18F7AAC147FDC1, double 0x3FC633A8BF438000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D4F84BE19CB9578, double 0x3FC7046031C78000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD166CCCAB240E90, double 0x3FC8A8980ABFC000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD03F7A55CD2AF4C, double 0x3FC97C1CB13C8000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D43458CDE69308C, double 0x3FCB2602497D4000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD3667F21FA8423F, double 0x3FCBFC67A8000000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D0D2FE4574E09B9, double 0x3FCDAC22D3E44000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D4367BDE40C5E6D, double 0x3FCE857D3D360000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D1D45DA26510033, double 0x3FD01D9BBCFA6000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD37204F55BBF90D, double 0x3FD08BCE0D960000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD4D4F1B95E0FF45, double 0x3FD169C053640000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D3C20D74C0211BF, double 0x3FD1D982C9D52000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D4AD89A083E072A, double 0x3FD249CD2B13C000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D4CD0CB4492F1BC, double 0x3FD32BFEE370E000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD02101A9685C779, double 0x3FD39DE8E155A000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D49451CD394FE8D, double 0x3FD4106017C3E000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D3661E393A16B95, double 0x3FD4F6FBB2CEC000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD3C6D8D86531D56, double 0x3FD56B22E6B58000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D4C1C885ADB21D3, double 0x3FD5DFDCF1EEA000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D23BB5921006679, double 0x3FD6552B49986000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D41D406DB502403, double 0x3FD6CB0F6865C000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D455A63E278BAD5, double 0x3FD7B89F02CF2000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBCE66AE2A7ADA553, double 0x3FD8304D90C12000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD266CCCAB240E90, double 0x3FD8A8980ABFC000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD262404772A151D, double 0x3FD921800924E000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D3AC9BCA36FD02E, double 0x3FD99B072A96C000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D44BC302FFA76FB, double 0x3FDA8FF971810000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D401FEA1EC47C71, double 0x3FDB0B67F4F46000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD4F20203B3186A6, double 0x3FDB877C57B1C000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD22642415D47384, double 0x3FDC043859E30000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBCDBC76A2753B99B, double 0x3FDC819DC2D46000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD4DA93AE3A5F451, double 0x3FDCFFAE611AE000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD450E785694A8C6, double 0x3FDD7E6C0ABC4000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D4C56138C894641, double 0x3FDDFDD89D586000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D45669DF6A2B592, double 0x3FDE7DF5FE538000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBCFEA92D9E0E8AC2, double 0x3FDEFEC61B012000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D4A0331AF2E6FEA, double 0x3FDF804AE8D0C000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3CF9518CE032F41D, double 0x3FE0014332BE0000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD3B3B3864C60011, double 0x3FE042BD4B9A8000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD2103E8F00D41C8, double 0x3FE08494C66B9000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D465BE75CC3DA17, double 0x3FE0C6CAAF0C5000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D43676289CD3DD4, double 0x3FE1096015DEE000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD441DFC7D7C3321, double 0x3FE14C560FE69000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D3E0CDA8BD74461, double 0x3FE18FADB6E2D000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D32A606046AD444, double 0x3FE1D368296B5000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D4F9EA977A639C0, double 0x3FE217868B0C3000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD250520A377C7EC, double 0x3FE25C0A0463C000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D06E3CB71B554E7, double 0x3FE2A0F3C3407000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBCF4275F1035E5E8, double 0x3FE2E644FAC05000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBCF4275F1035E5E8, double 0x3FE2E644FAC05000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD2979A5DB68721D, double 0x3FE32BFEE370F000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D41EE969A95F529, double 0x3FE37222BB707000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D4BB4B69336B66E, double 0x3FE3B8B1C68FA000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D2D5E6A8A4FB059, double 0x3FE3FFAD4E74F000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D33106E404CABB7, double 0x3FE44716A2C08000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D33106E404CABB7, double 0x3FE44716A2C08000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD49BCAF1AA4168A, double 0x3FE48EEF19318000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D31646B761C48DE, double 0x3FE4D7380DCC4000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D42F0C0BFE9DBEC, double 0x3FE51FF2E3021000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D429904613E33C0, double 0x3FE5692101D9B000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D31D406DB502403, double 0x3FE5B2C3DA197000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D31D406DB502403, double 0x3FE5B2C3DA197000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD3125D6CBCD1095, double 0x3FE5FCDCE2728000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD4BD9B32266D92C, double 0x3FE6476D98ADA000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D354243B21709CE, double 0x3FE6927781D93000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D354243B21709CE, double 0x3FE6927781D93000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD3CE60916E52E91, double 0x3FE6DDFC2A790000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D4F1F5AE718F241, double 0x3FE729FD26B70000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD46EB9612E0B4F3, double 0x3FE7767C12968000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD46EB9612E0B4F3, double 0x3FE7767C12968000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D4FED21F9CB2CC5, double 0x3FE7C37A9227E000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D47F5DC57266758, double 0x3FE810FA51BF6000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D47F5DC57266758, double 0x3FE810FA51BF6000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D45B338360C2AE2, double 0x3FE85EFD062C6000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD496FC8F4B56502, double 0x3FE8AD846CF37000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD496FC8F4B56502, double 0x3FE8AD846CF37000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD3BDC81C4DB3134, double 0x3FE8FC924C89B000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D436C101EE13440, double 0x3FE94C287492C000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D436C101EE13440, double 0x3FE94C287492C000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D3E41FA0A62E6AE, double 0x3FE99C48BE206000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD1D97EE9124773B, double 0x3FE9ECF50BF44000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD1D97EE9124773B, double 0x3FE9ECF50BF44000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD13F94E00E7D6BC, double 0x3FEA3E2F4AC44000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD46879FA00B120A, double 0x3FEA8FF971811000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD46879FA00B120A, double 0x3FEA8FF971811000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D31659D8E2D7D38, double 0x3FEAE255819F0000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D41E5E0AE0D3F8A, double 0x3FEB35458761D000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D41E5E0AE0D3F8A, double 0x3FEB35458761D000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D4484A15BABCF88, double 0x3FEB88CB9A2AB000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D4484A15BABCF88, double 0x3FEB88CB9A2AB000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D2871A7610E40BD, double 0x3FEBDCE9DCC96000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD42D90E5EDAECEE, double 0x3FEC31A27DD01000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD42D90E5EDAECEE, double 0x3FEC31A27DD01000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD45DD31D962D373, double 0x3FEC86F7B7EA5000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD45DD31D962D373, double 0x3FEC86F7B7EA5000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD49AD57391924A7, double 0x3FECDCEBD2374000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD33167CCC538261, double 0x3FED338120A6E000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD33167CCC538261, double 0x3FED338120A6E000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D2C7A4FF65DDBC9, double 0x3FED8ABA045B0000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D2C7A4FF65DDBC9, double 0x3FED8ABA045B0000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD3F9AB3CF74BABA, double 0x3FEDE298EC0BB000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD3F9AB3CF74BABA, double 0x3FEDE298EC0BB000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D452842C1C1E586, double 0x3FEE3B20546F5000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D452842C1C1E586, double 0x3FEE3B20546F5000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3CF3C6764FC87B4A, double 0x3FEE9452C8A71000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3CF3C6764FC87B4A, double 0x3FEE9452C8A71000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD3A0976C0A2827D, double 0x3FEEEE32E2AED000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD3A0976C0A2827D, double 0x3FEEEE32E2AED000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD4A45314DC4FC42, double 0x3FEF48C34BD1F000 }, %"struct.bucle_libm_rt::NumberPair" { double 0xBD4A45314DC4FC42, double 0x3FEF48C34BD1F000 }, %"struct.bucle_libm_rt::NumberPair" { double 0x3D3EF5D00E390A00, double 0x3FEFA406BD244000 }, %"struct.bucle_libm_rt::NumberPair" { double 0.000000e+00, double 1.000000e+00 }], align 16
@_ZN17bucle_libm_rt_powL9EXP2_MID1E = internal unnamed_addr constant [64 x %"struct.bucle_libm_rt::fputil::TripleDouble"] [%"struct.bucle_libm_rt::fputil::TripleDouble" { double 0.000000e+00, double 0.000000e+00, double 1.000000e+00 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0xB919085B0A3D74D5, double 0xBC719083535B085D, double 0x3FF02C9A3E778061 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x39105FF94F8D257E, double 0x3C8D73E2A475B465, double 0x3FF059B0D3158574 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x39015820D96B414F, double 0x3C6186BE4BB284FF, double 0x3FF0874518759BC8 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0xB9367C9BD6EBF74C, double 0x3C98A62E4ADC610B, double 0x3FF0B5586CF9890F }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0xB8E5AA76994E9DDB, double 0x3C403A1727C57B53, double 0x3FF0E3EC32D3D1A2 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x3929D58B988F562D, double 0xBC96C51039449B3A, double 0x3FF11301D0125B51 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0xB932FE7BB4C76416, double 0xBC932FBF9AF1369E, double 0x3FF1429AAEA92DE0 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x3924F2406AA13FF0, double 0xBC819041B9D78A76, double 0x3FF172B83C7D517B }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x390AD36183926AE8, double 0x3C8E5B4C7B4968E4, double 0x3FF1A35BEB6FCB75 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x391EA62D0881B918, double 0x3C9E016E00A2643C, double 0x3FF1D4873168B9AA }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0xB90781DBC16F1EA4, double 0x3C8DC775814A8495, double 0x3FF2063B88628CD6 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0xB924D89F9AF532E0, double 0x3C99B07EB6C70573, double 0x3FF2387A6E756238 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x391277393A461B77, double 0x3C82BD339940E9D9, double 0x3FF26B4565E27CDD }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x390DE54485604690, double 0x3C8612E8AFAD1255, double 0x3FF29E9DF51FDEE1 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0xB91EE9D8F8CB9307, double 0x3C90024754DB41D5, double 0x3FF2D285A6E4030B }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x3917B7B2F09CD0D9, double 0x3C86F46AD23182E4, double 0x3FF306FE0A31B715 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0xB93406A2EA6CFC6B, double 0x3C932721843659A6, double 0x3FF33C08B26416FF }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x39387E3E12516BFA, double 0xBC963AEABF42EAE2, double 0x3FF371A7373AA9CB }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x3909B0B1FF17C296, double 0xBC75E436D661F5E3, double 0x3FF3A7DB34E59FF7 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0xB92808BA68FA8FB7, double 0x3C8ADA0911F09EBC, double 0x3FF3DEA64C123422 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0xB8D32B43EAFC6518, double 0xBC5EF3691C309278, double 0x3FF4160A21F72E2A }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0xB8D0AC312DE3D922, double 0x3C489B7A04EF80D0, double 0x3FF44E086061892D }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x390E1EEBAE743AC0, double 0x3C73C1A3B69062F0, double 0x3FF486A2B5C13CD0 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x38EC06C7745C2B39, double 0x3C7D4397AFEC42E2, double 0x3FF4BFDAD5362A27 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0xB8F1AA1FD7B685CD, double 0xBC94B309D25957E3, double 0x3FF4F9B2769D2CA7 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x390FA733951F214C, double 0xBC807ABE1DB13CAD, double 0x3FF5342B569D4F82 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0xB90FF86852A613FF, double 0x3C99BB2C011D93AD, double 0x3FF56F4736B527DA }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0xB92744EE506FDAFE, double 0x3C96324C054647AD, double 0x3FF5AB07DD485429 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0xB9395F9AB75FA7D6, double 0x3C9BA6F93080E65E, double 0x3FF5E76F15AD2148 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x3905D8E757CFB991, double 0xBC9383C17E40B497, double 0x3FF6247EB03A5585 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x3934A337F4DC0A3B, double 0xBC9BB60987591C34, double 0x3FF6623882552225 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x39357D3E3ADEC175, double 0xBC9BDD3413B26456, double 0x3FF6A09E667F3BCD }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x38CA59F88ABBE778, double 0xBC6BBE3A683C88AB, double 0x3FF6DFB23C651A2F }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0xB92269796953A4C3, double 0xBC816E4786887A99, double 0x3FF71F75E8EC5F74 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0xB938F8E7FA19E5E8, double 0xBC90245957316DD3, double 0x3FF75FEB564267C9 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0xB8E4217A932D10D4, double 0xBC841577EE04992F, double 0x3FF7A11473EB0187 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x38F70A1427F8FCDF, double 0x3C705D02BA15797E, double 0x3FF7E2F336CF4E62 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x38F0F6AD65CBBAC1, double 0xBC9D4C1DD41532D8, double 0x3FF82589994CCE13 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0xB92F16F65181D921, double 0xBC9FC6F89BD4F6BA, double 0x3FF868D99B4492ED }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0xB9130644A7836333, double 0x3C96E9F156864B27, double 0x3FF8ACE5422AA0DB }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x38D3BF26D2B85163, double 0x3C85CC13A2E3976C, double 0x3FF8F1AE99157736 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x390697E257AC0DB2, double 0xBC675FC781B57EBC, double 0x3FF93737B0CDC5E5 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x3937EDB9D7144B6F, double 0xBC9D185B7C1B85D1, double 0x3FF97D829FDE4E50 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x3916376B7943085C, double 0x3C7C7C46B071F2BE, double 0x3FF9C49182A3F090 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x392354084551B4FB, double 0xBC9359495D1CD533, double 0x3FFA0C667B5DE565 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0xB90BFD7ADFD63F48, double 0xBC9D2F6EDB8D41E1, double 0x3FFA5503B23E255D }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x3928B16AE39E8CB9, double 0x3C90FAC90EF7FD31, double 0x3FFA9E6B5579FDBF }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x393A7FBC3AE675EA, double 0x3C97A1CD345DCC81, double 0x3FFAE89F995AD3AD }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x3902BABC0EDDA4D9, double 0xBC62805E3084D708, double 0x3FFB33A2B84F15FB }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x390AA64481E1AB72, double 0xBC75584F7E54AC3B, double 0x3FFB7F76F2FB5E47 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x3929A164050E1258, double 0x3C823DD07A2D9E84, double 0x3FFBCC1E904BC1D2 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x39199E51125928DA, double 0x3C811065895048DD, double 0x3FFC199BDD85529C }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0xB92FC44C329D5CB2, double 0x3C92884DFF483CAD, double 0x3FFC67F12E57D14B }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x391D8765566B032E, double 0x3C7503CBD1E949DB, double 0x3FFCB720DCEF9069 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0xB93E7044039DA0F6, double 0xBC9CBC3743797A9C, double 0x3FFD072D4A07897C }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0xB90AB053B05531FC, double 0x3C82ED02D75B3707, double 0x3FFD5818DCFBA487 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x3937F6246F0EC615, double 0x3C9C2300696DB532, double 0x3FFDA9E603DB3285 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x393B7225A944EFD6, double 0xBC91A5CD4F184B5C, double 0x3FFDFC97337B9B5F }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x3921E92CB3C2D278, double 0x3C839E8980A9CC8F, double 0x3FFE502EE78B3FF6 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0xB92FC0F242BBF3DE, double 0xBC9E9C23179C2893, double 0x3FFEA4AFA2A490DA }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x393F6DD5D229FF69, double 0x3C9DC7F486A4B6B0, double 0x3FFEFA1BEE615A27 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0xB914019BFFC80EF3, double 0x3C99D3E12DD8A18B, double 0x3FFF50765B6E4540 }, %"struct.bucle_libm_rt::fputil::TripleDouble" { double 0x38FDC060C36F7651, double 0x3C874853F3A5931E, double 0x3FFFA7C1819E90D8 }], align 16
@.str.23 = private unnamed_addr constant [34 x i8] c"runtime error: out of memory in '\00", align 1
@.str.3.26 = private unnamed_addr constant [15 x i8] c"' cannot hold \00", align 1
@.str.6.29 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@.str.1.35 = private unnamed_addr constant [9 x i8] c"argument\00", align 1
@bucle_arc_registry = linkonce_odr local_unnamed_addr global [64 x ptr] zeroinitializer, comdat
@bucle_arc_count = linkonce_odr local_unnamed_addr global i32 1, comdat
@.bucle_arc_site = private unnamed_addr constant [18 x i8] c"ARC type registry\00", align 1
@pool_current_page = internal unnamed_addr global [17 x ptr] zeroinitializer, align 16
@.str.41 = private unnamed_addr constant [5 x i8] c"free\00", align 1
@pool_empty_count = internal unnamed_addr global i32 0, align 4
@pool_empty_pages = internal unnamed_addr global ptr null, align 8
@.str.1.42 = private unnamed_addr constant [8 x i8] c"realloc\00", align 1
@pool_partial_pages = internal unnamed_addr global [17 x ptr] zeroinitializer, align 16
@.str.2.43 = private unnamed_addr constant [17 x i8] c"runtime error: '\00", align 1
@.str.4.45 = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@str = private unnamed_addr constant [2 x i8] c"'\00", align 1
@str.54 = private unnamed_addr constant [10 x i8] c" elements\00", align 1
@str.55 = private unnamed_addr constant [52 x i8] c"' of a block the program allocator did not allocate\00", align 1

; Function Attrs: uwtable
define noundef i32 @main() local_unnamed_addr #0 {
entry:
  %0 = alloca i64, align 8
  tail call void @srand(i32 noundef 42) #29
  br label %sm_dispatch

sm_dispatch:                                      ; preds = %sm_dispatch.backedge, %entry
  %1 = phi i1 [ true, %entry ], [ false, %sm_dispatch.backedge ]
  %2 = phi i1 [ false, %entry ], [ %1, %sm_dispatch.backedge ]
  %3 = phi i1 [ false, %entry ], [ %.be27, %sm_dispatch.backedge ]
  %4 = phi i1 [ false, %entry ], [ %.be28, %sm_dispatch.backedge ]
  %5 = phi i1 [ false, %entry ], [ %.be29, %sm_dispatch.backedge ]
  %6 = phi i1 [ false, %entry ], [ %.be30, %sm_dispatch.backedge ]
  %7 = phi i1 [ false, %entry ], [ %.be31, %sm_dispatch.backedge ]
  %8 = phi i1 [ false, %entry ], [ %.be32, %sm_dispatch.backedge ]
  %9 = phi i1 [ false, %entry ], [ %.be33, %sm_dispatch.backedge ]
  %.011 = phi ptr [ null, %entry ], [ %.011.be, %sm_dispatch.backedge ]
  br i1 %1, label %sm_line10, label %sm_check20

sm_check20:                                       ; preds = %sm_dispatch
  br i1 %2, label %sm_line20, label %sm_check30

sm_check30:                                       ; preds = %sm_check20
  br i1 %3, label %sm_line30, label %sm_check40

sm_check40:                                       ; preds = %sm_check30
  br i1 %4, label %sm_line40, label %sm_check50

sm_check50:                                       ; preds = %sm_check40
  br i1 %5, label %sm_line50, label %sm_check60

sm_check60:                                       ; preds = %sm_check50
  br i1 %6, label %sm_line60, label %sm_check70

sm_check70:                                       ; preds = %sm_check60
  br i1 %7, label %sm_line70, label %sm_check80

sm_check80:                                       ; preds = %sm_check70
  br i1 %8, label %sm_line80, label %sm_check90

sm_check90:                                       ; preds = %sm_check80
  br i1 %9, label %sm_line90, label %common.ret

common.ret:                                       ; preds = %sm_check90
  ret i32 0

sm_line10:                                        ; preds = %sm_dispatch
  call void @llvm.lifetime.start.p0(ptr nonnull %0) #29
  %10 = tail call ptr @GetCommandLineW() #29
  %11 = call fastcc i64 @scan_command_line(ptr noundef %10, i64 noundef -1, ptr noundef null, ptr noundef %0)
  %12 = add i64 %11, -1
  call void @llvm.lifetime.end.p0(ptr nonnull %0) #29
  %13 = sitofp i64 %12 to double
  %14 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.3, double noundef %13) #29
  %putchar.i = tail call i32 @putchar(i32 10)
  br label %sm_dispatch.backedge

sm_line20:                                        ; preds = %sm_check20
  %15 = tail call ptr @bucle_args_get(i64 1)
  %16 = getelementptr inbounds nuw i8, ptr %15, i64 8
  %17 = load ptr, ptr %16, align 8, !tbaa !38
  %18 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.45, ptr noundef %17) #29
  %putchar.i13 = tail call i32 @putchar(i32 10)
  br label %sm_dispatch.backedge

sm_line30:                                        ; preds = %sm_check30
  %19 = tail call ptr @bucle_args_get(i64 2)
  %20 = getelementptr inbounds nuw i8, ptr %19, i64 8
  %21 = load ptr, ptr %20, align 8, !tbaa !38
  %22 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.45, ptr noundef %21) #29
  %putchar.i14 = tail call i32 @putchar(i32 10)
  br label %sm_dispatch.backedge

sm_line40:                                        ; preds = %sm_check40
  %23 = tail call ptr @bucle_args_get(i64 4)
  %24 = icmp eq ptr %.011, null
  br i1 %24, label %sm_dispatch.backedge, label %do_release.i

do_release.i:                                     ; preds = %sm_line40
  %hdr.i = getelementptr i8, ptr %.011, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 4
  %rc1.i = add i64 %rc.i, -1
  store i64 %rc1.i, ptr %hdr.i, align 4
  %25 = icmp eq i64 %rc1.i, 0
  br i1 %25, label %do_free.i, label %sm_dispatch.backedge

do_free.i:                                        ; preds = %do_release.i
  %tidp.i = getelementptr i8, ptr %.011, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 4
  %26 = add i32 %tid.i, -1
  %27 = icmp ult i32 %26, 63
  br i1 %27, label %lookup_desc.i, label %skip_dtor.i

lookup_desc.i:                                    ; preds = %do_free.i
  %idx.i = zext nneg i32 %tid.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %28 = icmp eq ptr %desc.i, null
  br i1 %28, label %skip_dtor.i, label %read_dtor.i

read_dtor.i:                                      ; preds = %lookup_desc.i
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %29 = icmp eq ptr %dtor.i, null
  br i1 %29, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %read_dtor.i
  tail call void %dtor.i(ptr nonnull %.011)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @bucle_pool_free(ptr %hdr.i)
  br label %sm_dispatch.backedge

sm_dispatch.backedge:                             ; preds = %skip_dtor.i, %do_release.i, %sm_line40, %sm_line10, %sm_line20, %sm_line30, %sm_line50, %sm_line60, %sm_line70, %sm_line90, %sm_line80
  %.be27 = phi i1 [ false, %skip_dtor.i ], [ false, %do_release.i ], [ false, %sm_line40 ], [ false, %sm_line10 ], [ true, %sm_line20 ], [ false, %sm_line30 ], [ false, %sm_line50 ], [ false, %sm_line60 ], [ false, %sm_line70 ], [ false, %sm_line90 ], [ false, %sm_line80 ]
  %.be28 = phi i1 [ false, %skip_dtor.i ], [ false, %do_release.i ], [ false, %sm_line40 ], [ false, %sm_line10 ], [ false, %sm_line20 ], [ true, %sm_line30 ], [ false, %sm_line50 ], [ false, %sm_line60 ], [ false, %sm_line70 ], [ false, %sm_line90 ], [ false, %sm_line80 ]
  %.be29 = phi i1 [ true, %skip_dtor.i ], [ true, %do_release.i ], [ true, %sm_line40 ], [ false, %sm_line10 ], [ false, %sm_line20 ], [ false, %sm_line30 ], [ false, %sm_line50 ], [ false, %sm_line60 ], [ false, %sm_line70 ], [ false, %sm_line90 ], [ false, %sm_line80 ]
  %.be30 = phi i1 [ false, %skip_dtor.i ], [ false, %do_release.i ], [ false, %sm_line40 ], [ false, %sm_line10 ], [ false, %sm_line20 ], [ false, %sm_line30 ], [ true, %sm_line50 ], [ false, %sm_line60 ], [ false, %sm_line70 ], [ false, %sm_line90 ], [ false, %sm_line80 ]
  %.be31 = phi i1 [ false, %skip_dtor.i ], [ false, %do_release.i ], [ false, %sm_line40 ], [ false, %sm_line10 ], [ false, %sm_line20 ], [ false, %sm_line30 ], [ false, %sm_line50 ], [ true, %sm_line60 ], [ false, %sm_line70 ], [ false, %sm_line90 ], [ false, %sm_line80 ]
  %.be32 = phi i1 [ false, %skip_dtor.i ], [ false, %do_release.i ], [ false, %sm_line40 ], [ false, %sm_line10 ], [ false, %sm_line20 ], [ false, %sm_line30 ], [ false, %sm_line50 ], [ false, %sm_line60 ], [ true, %sm_line70 ], [ false, %sm_line90 ], [ false, %sm_line80 ]
  %.be33 = phi i1 [ false, %skip_dtor.i ], [ false, %do_release.i ], [ false, %sm_line40 ], [ false, %sm_line10 ], [ false, %sm_line20 ], [ false, %sm_line30 ], [ false, %sm_line50 ], [ false, %sm_line60 ], [ false, %sm_line70 ], [ false, %sm_line90 ], [ true, %sm_line80 ]
  %.011.be = phi ptr [ %23, %skip_dtor.i ], [ %23, %do_release.i ], [ %23, %sm_line40 ], [ %.011, %sm_line10 ], [ %.011, %sm_line20 ], [ %.011, %sm_line30 ], [ %.011, %sm_line50 ], [ %.011, %sm_line60 ], [ %.011, %sm_line70 ], [ %.011, %sm_line90 ], [ %.011, %sm_line80 ]
  br label %sm_dispatch

sm_line50:                                        ; preds = %sm_check50
  %30 = getelementptr inbounds nuw i8, ptr %.011, i64 8
  %31 = load ptr, ptr %30, align 8, !tbaa !38
  %32 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.45, ptr noundef %31) #29
  %putchar.i15 = tail call i32 @putchar(i32 10)
  br label %sm_dispatch.backedge

sm_line60:                                        ; preds = %sm_check60
  %33 = tail call ptr @bucle_args_get(i64 5)
  %34 = getelementptr inbounds nuw i8, ptr %33, i64 8
  %35 = load ptr, ptr %34, align 8, !tbaa !38
  %36 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.45, ptr noundef %35) #29
  %putchar.i16 = tail call i32 @putchar(i32 10)
  br label %sm_dispatch.backedge

sm_line70:                                        ; preds = %sm_check70
  %37 = tail call ptr @bucle_args_get(i64 7)
  %38 = getelementptr inbounds nuw i8, ptr %37, i64 8
  %39 = load ptr, ptr %38, align 8, !tbaa !38
  %40 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.45, ptr noundef %39) #29
  %putchar.i17 = tail call i32 @putchar(i32 10)
  br label %sm_dispatch.backedge

sm_line80:                                        ; preds = %sm_check80
  %41 = tail call ptr @bucle_args_get(i64 8)
  %42 = tail call fastcc ptr @bubas_string_alloc(i64 noundef 0)
  %43 = getelementptr inbounds nuw i8, ptr %42, i64 8
  %44 = load ptr, ptr %43, align 8, !tbaa !38
  store i8 0, ptr %44, align 1, !tbaa !43
  store i64 0, ptr %42, align 8, !tbaa !44
  %45 = tail call ptr @bucle_args_get(i64 8)
  %46 = tail call fastcc ptr @bubas_string_alloc(i64 noundef 0)
  %47 = getelementptr inbounds nuw i8, ptr %46, i64 8
  %48 = load ptr, ptr %47, align 8, !tbaa !38
  store i8 0, ptr %48, align 1, !tbaa !43
  store i64 0, ptr %46, align 8, !tbaa !44
  %49 = getelementptr inbounds nuw i8, ptr %45, i64 8
  %50 = load ptr, ptr %49, align 8, !tbaa !38
  %51 = load ptr, ptr %47, align 8, !tbaa !38
  %52 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %50, ptr noundef nonnull dereferenceable(1) %51) #29
  %53 = icmp eq i32 %52, 0
  %.0 = select i1 %53, double 1.000000e+00, double 0.000000e+00
  %54 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.3, double noundef %.0) #29
  %putchar.i18 = tail call i32 @putchar(i32 10)
  br label %sm_dispatch.backedge

sm_line90:                                        ; preds = %sm_check90
  %55 = tail call ptr @bucle_args_get(i64 1)
  %56 = getelementptr inbounds nuw i8, ptr %55, i64 8
  %57 = load ptr, ptr %56, align 8, !tbaa !38
  %58 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.45, ptr noundef %57) #29
  %putchar.i19 = tail call i32 @putchar(i32 10)
  br label %sm_dispatch.backedge
}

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

; Function Attrs: nofree nounwind uwtable
define dso_local void @bubas_print_number(double noundef %0) local_unnamed_addr #1 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.3, double noundef %0) #29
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

; Function Attrs: nounwind uwtable
define dso_local void @bubas_rng_init() local_unnamed_addr #3 {
  tail call void @srand(i32 noundef 42) #29
  ret void
}

declare dso_local void @srand(i32 noundef) local_unnamed_addr #4

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #5

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #5

; Function Attrs: nofree noreturn
declare dso_local void @exit(i32 noundef) local_unnamed_addr #6

; Function Attrs: mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define internal void @bubas_string_arc_destructor(ptr noundef readonly captures(none) %0) #7 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %3 = load ptr, ptr %2, align 8, !tbaa !38
  tail call void @bucle_pool_free(ptr noundef %3)
  ret void
}

; Function Attrs: mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite)
declare dso_local void @free(ptr allocptr noundef captures(none)) local_unnamed_addr #8

; Function Attrs: nofree nounwind uwtable
define dso_local range(i32 0, 64) i32 @bucle_arc_register_type(ptr noundef %0) local_unnamed_addr #9 {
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

; Function Attrs: nofree nounwind uwtable
define internal fastcc nonnull ptr @bubas_string_alloc(i64 noundef %0) unnamed_addr #9 {
  %2 = load i32, ptr @kBubasStringTypeId, align 4, !tbaa !25
  %3 = icmp eq i32 %2, 0
  %count.i4.pre = load i32, ptr @bucle_arc_count, align 4
  br i1 %3, label %4, label %8

4:                                                ; preds = %1
  %5 = icmp ugt i32 %count.i4.pre, 63
  br i1 %5, label %registry_full.i, label %bucle_arc_register_type.exit

registry_full.i:                                  ; preds = %4
  %6 = sext i32 %count.i4.pre to i64
  tail call void @bucle_rt_extent_error(ptr nonnull @.bucle_arc_site, i64 %6)
  unreachable

bucle_arc_register_type.exit:                     ; preds = %4
  %idx.i = zext nneg i32 %count.i4.pre to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  store ptr @kBubasStringDesc, ptr %slot.i, align 8
  %7 = add nuw nsw i32 %count.i4.pre, 1
  store i32 %7, ptr @bucle_arc_count, align 4
  store i32 %count.i4.pre, ptr @kBubasStringTypeId, align 4, !tbaa !25
  br label %8

8:                                                ; preds = %1, %bucle_arc_register_type.exit
  %count.i4 = phi i32 [ %count.i4.pre, %1 ], [ %7, %bucle_arc_register_type.exit ]
  %9 = phi i32 [ %2, %1 ], [ %count.i4.pre, %bucle_arc_register_type.exit ]
  %10 = icmp eq i32 %9, 0
  %11 = icmp uge i32 %9, %count.i4
  %12 = or i1 %10, %11
  br i1 %12, label %bucle_arc_alloc.exit.thread, label %lookup.i

lookup.i:                                         ; preds = %8
  %idx.i5 = sext i32 %9 to i64
  %slot.i6 = getelementptr inbounds ptr, ptr @bucle_arc_registry, i64 %idx.i5
  %desc.i = load ptr, ptr %slot.i6, align 8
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.10) #29
  unreachable

18:                                               ; preds = %bucle_arc_alloc.exit
  store i64 0, ptr %payload.i, align 8, !tbaa !44
  %19 = add i64 %0, 1
  %20 = icmp slt i64 %19, 0
  br i1 %20, label %21, label %22

21:                                               ; preds = %18
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.10, i64 noundef %19) #29
  unreachable

22:                                               ; preds = %18
  %23 = tail call i64 @llvm.umax.i64(i64 %19, i64 1)
  %24 = tail call ptr @bucle_pool_malloc(i64 noundef %23) #30
  %25 = icmp eq ptr %24, null
  br i1 %25, label %26, label %27

26:                                               ; preds = %22
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.10) #29
  unreachable

27:                                               ; preds = %22
  %28 = getelementptr i8, ptr %hdr.i, i64 24
  store ptr %24, ptr %28, align 8, !tbaa !38
  store i8 0, ptr %24, align 1, !tbaa !43
  ret ptr %payload.i
}

; Function Attrs: mustprogress nofree nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local noalias ptr @bucle_arc_alloc(i32 noundef %0) local_unnamed_addr #10 {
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
declare i64 @llvm.umax.i64(i64, i64) #11

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @malloc(i64 noundef) local_unnamed_addr #12

; Function Attrs: nofree nounwind uwtable
define dso_local noundef nonnull ptr @bubas_string_from_cstr(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #1 {
  %3 = tail call fastcc ptr @bubas_string_alloc(i64 noundef %1)
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 8
  %5 = load ptr, ptr %4, align 8, !tbaa !38
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %5, ptr align 1 %0, i64 %1, i1 false)
  %6 = load ptr, ptr %4, align 8, !tbaa !38
  %7 = getelementptr inbounds i8, ptr %6, i64 %1
  store i8 0, ptr %7, align 1, !tbaa !43
  store i64 %1, ptr %3, align 8, !tbaa !44
  ret ptr %3
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #13

; Function Attrs: nofree nounwind uwtable
define dso_local noundef nonnull ptr @bucle_string_arc_from_bytes(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #1 {
  %3 = tail call fastcc ptr @bubas_string_alloc(i64 noundef %1)
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 8
  %5 = load ptr, ptr %4, align 8, !tbaa !38
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %5, ptr readonly align 1 %0, i64 %1, i1 false)
  %6 = load ptr, ptr %4, align 8, !tbaa !38
  %7 = getelementptr inbounds i8, ptr %6, i64 %1
  store i8 0, ptr %7, align 1, !tbaa !43
  store i64 %1, ptr %3, align 8, !tbaa !44
  ret ptr %3
}

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local double @bubas_string_cmp(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #14 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %4 = load ptr, ptr %3, align 8, !tbaa !38
  %5 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %6 = load ptr, ptr %5, align 8, !tbaa !38
  %7 = tail call i32 @strcmp(ptr noundef nonnull dereferenceable(1) %4, ptr noundef nonnull dereferenceable(1) %6) #29
  %8 = sitofp i32 %7 to double
  ret double %8
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare dso_local i32 @strcmp(ptr noundef captures(none), ptr noundef captures(none)) local_unnamed_addr #15

; Function Attrs: nofree nounwind uwtable
define dso_local void @bubas_print_string(ptr noundef readonly captures(none) %0) local_unnamed_addr #1 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %3 = load ptr, ptr %2, align 8, !tbaa !38
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.45, ptr noundef %3) #29
  ret void
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr writeonly captures(none), i8, i64, i1 immarg) #16

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.fma.f64(double, double, double) #11

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.roundeven.f64(double) #11

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.fabs.f64(double) #11

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.sqrt.f64(double) #11

; Function Attrs: mustprogress nofree noinline norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef double @bucle_libm_pow(double noundef %0, double noundef %1) local_unnamed_addr #17 {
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
  %148 = load double, ptr %147, align 8, !tbaa !45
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
  %162 = load double, ptr %161, align 8, !tbaa !47
  %163 = fadd double %142, %162
  %164 = fadd double %163, %151
  %165 = fsub double %164, %163
  %166 = fsub double %151, %165
  %167 = load double, ptr %160, align 16, !tbaa !49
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
  %206 = load i64, ptr %205, align 8, !tbaa !50
  %207 = getelementptr inbounds nuw i8, ptr %204, i64 8
  %208 = load i64, ptr %207, align 8, !tbaa !52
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
declare i64 @llvm.cttz.i64(i64, i1 immarg) #18

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_out_of_memory(ptr noundef %0) local_unnamed_addr #19 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.45, ptr noundef nonnull @.str.23) #29
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.45, ptr noundef %0) #29
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str)
  tail call void @exit(i32 noundef 1) #31
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_extent_error(ptr noundef %0, i64 noundef %1) local_unnamed_addr #19 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.45, ptr noundef nonnull @.str.2.43) #29
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.45, ptr noundef %0) #29
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.45, ptr noundef nonnull @.str.3.26) #29
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.29, i64 noundef %1) #29
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.54)
  tail call void @exit(i32 noundef 1) #31
  unreachable
}

; Function Attrs: nounwind uwtable
define dso_local i64 @bucle_args_count() local_unnamed_addr #3 {
  %1 = alloca i64, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #29
  %2 = tail call ptr @GetCommandLineW() #29
  %3 = call fastcc i64 @scan_command_line(ptr noundef %2, i64 noundef -1, ptr noundef null, ptr noundef %1)
  %4 = add i64 %3, -1
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #29
  ret i64 %4
}

declare dso_local ptr @GetCommandLineW() local_unnamed_addr #4

; Function Attrs: nofree norecurse nosync nounwind memory(read, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal fastcc i64 @scan_command_line(ptr noundef readonly captures(none) %0, i64 noundef %1, ptr noundef writeonly captures(address_is_null) %2, ptr noundef nonnull writeonly captures(none) initializes((0, 8)) %3) unnamed_addr #20 {
  store i64 0, ptr %3, align 8, !tbaa !53
  %5 = icmp eq i64 %1, 0
  %6 = icmp eq ptr %2, null
  br label %7

7:                                                ; preds = %24, %4
  %8 = phi i64 [ 0, %4 ], [ %25, %24 ]
  %9 = phi i32 [ 0, %4 ], [ %26, %24 ]
  %10 = phi ptr [ %0, %4 ], [ %27, %24 ]
  %11 = load i16, ptr %10, align 2, !tbaa !54
  switch i16 %11, label %15 [
    i16 0, label %.preheader109
    i16 34, label %12
  ]

12:                                               ; preds = %7
  %13 = icmp eq i32 %9, 0
  %14 = zext i1 %13 to i32
  br label %24

15:                                               ; preds = %7
  %16 = icmp eq i32 %9, 0
  br i1 %16, label %17, label %18

17:                                               ; preds = %15
  switch i16 %11, label %18 [
    i16 32, label %.preheader109
    i16 9, label %.preheader109
  ]

.preheader109:                                    ; preds = %7, %17, %17
  br label %28

18:                                               ; preds = %17, %15
  br i1 %5, label %19, label %24

19:                                               ; preds = %18
  br i1 %6, label %22, label %20

20:                                               ; preds = %19
  %21 = getelementptr inbounds i16, ptr %2, i64 %8
  store i16 %11, ptr %21, align 2, !tbaa !54
  br label %22

22:                                               ; preds = %19, %20
  %23 = add i64 %8, 1
  store i64 %23, ptr %3, align 8, !tbaa !53
  br label %24

24:                                               ; preds = %18, %22, %12
  %25 = phi i64 [ %8, %12 ], [ %23, %22 ], [ %8, %18 ]
  %26 = phi i32 [ %14, %12 ], [ %9, %22 ], [ %9, %18 ]
  %27 = getelementptr inbounds nuw i8, ptr %10, i64 2
  br label %7, !llvm.loop !56

.loopexit107:                                     ; preds = %109, %109, %.loopexit
  %.ph = phi i16 [ 0, %.loopexit ], [ %106, %109 ], [ %106, %109 ]
  %.ph108 = phi i32 [ %69, %.loopexit ], [ 0, %109 ], [ 0, %109 ]
  br label %28

28:                                               ; preds = %.preheader109, %.loopexit107
  %29 = phi i16 [ %.ph, %.loopexit107 ], [ %11, %.preheader109 ]
  %30 = phi i64 [ %105, %.loopexit107 ], [ %8, %.preheader109 ]
  %31 = phi i32 [ %.ph108, %.loopexit107 ], [ 0, %.preheader109 ]
  %32 = phi i64 [ %40, %.loopexit107 ], [ 0, %.preheader109 ]
  %33 = phi ptr [ %70, %.loopexit107 ], [ %10, %.preheader109 ]
  br label %34

34:                                               ; preds = %37, %28
  %35 = phi i16 [ %29, %28 ], [ %.pre, %37 ]
  %36 = phi ptr [ %33, %28 ], [ %38, %37 ]
  switch i16 %35, label %39 [
    i16 32, label %37
    i16 9, label %37
    i16 0, label %119
  ]

37:                                               ; preds = %34, %34
  %38 = getelementptr inbounds nuw i8, ptr %36, i64 2
  %.pre = load i16, ptr %38, align 2, !tbaa !54
  br label %34, !llvm.loop !60

39:                                               ; preds = %34
  %40 = add i64 %32, 1
  %41 = icmp eq i64 %40, %1
  br label %42

42:                                               ; preds = %116, %39
  %43 = phi i64 [ %30, %39 ], [ %117, %116 ]
  %44 = phi i32 [ %31, %39 ], [ %69, %116 ]
  %45 = phi ptr [ %36, %39 ], [ %118, %116 ]
  br label %46

46:                                               ; preds = %50, %42
  %47 = phi ptr [ %45, %42 ], [ %51, %50 ]
  %48 = phi i64 [ 0, %42 ], [ %52, %50 ]
  %49 = load i16, ptr %47, align 2, !tbaa !54
  switch i16 %49, label %.loopexit4 [
    i16 92, label %50
    i16 34, label %53
  ]

50:                                               ; preds = %46
  %51 = getelementptr inbounds nuw i8, ptr %47, i64 2
  %52 = add i64 %48, 1
  br label %46, !llvm.loop !62

53:                                               ; preds = %46
  %54 = and i64 %48, 1
  %55 = icmp eq i64 %54, 0
  br i1 %55, label %56, label %64

56:                                               ; preds = %53
  %57 = icmp eq i32 %44, 0
  br i1 %57, label %62, label %58

58:                                               ; preds = %56
  %59 = getelementptr inbounds nuw i8, ptr %47, i64 2
  %60 = load i16, ptr %59, align 2, !tbaa !54
  %61 = icmp eq i16 %60, 34
  br i1 %61, label %64, label %62

62:                                               ; preds = %58, %56
  %63 = zext i1 %57 to i32
  br label %64

64:                                               ; preds = %58, %62, %53
  %65 = phi i32 [ %44, %53 ], [ %63, %62 ], [ 1, %58 ]
  %66 = phi ptr [ %47, %53 ], [ %47, %62 ], [ %59, %58 ]
  %67 = phi i1 [ %41, %53 ], [ false, %62 ], [ %41, %58 ]
  %68 = sdiv i64 %48, 2
  br label %.loopexit4

.loopexit4:                                       ; preds = %46, %64
  %69 = phi i32 [ %65, %64 ], [ %44, %46 ]
  %70 = phi ptr [ %66, %64 ], [ %47, %46 ]
  %71 = phi i1 [ %67, %64 ], [ %41, %46 ]
  %72 = phi i64 [ %68, %64 ], [ %48, %46 ]
  %73 = icmp sgt i64 %72, 0
  br i1 %73, label %74, label %.loopexit

74:                                               ; preds = %.loopexit4
  %75 = and i64 %72, 1
  %76 = icmp eq i64 %75, 0
  br i1 %76, label %86, label %77

77:                                               ; preds = %74
  br i1 %41, label %78, label %83

78:                                               ; preds = %77
  br i1 %6, label %81, label %79

79:                                               ; preds = %78
  %80 = getelementptr inbounds i16, ptr %2, i64 %43
  store i16 92, ptr %80, align 2, !tbaa !54
  br label %81

81:                                               ; preds = %79, %78
  %82 = add i64 %43, 1
  store i64 %82, ptr %3, align 8, !tbaa !53
  br label %83

83:                                               ; preds = %81, %77
  %84 = phi i64 [ %43, %77 ], [ %82, %81 ]
  %85 = add nsw i64 %72, -1
  br label %86

86:                                               ; preds = %83, %74
  %87 = phi i64 [ %43, %74 ], [ %84, %83 ]
  %88 = phi i64 [ %72, %74 ], [ %85, %83 ]
  %89 = phi i64 [ poison, %74 ], [ %84, %83 ]
  %90 = icmp eq i64 %72, 1
  br i1 %90, label %.loopexit, label %.preheader

.preheader:                                       ; preds = %86, %101
  %91 = phi i64 [ %102, %101 ], [ %87, %86 ]
  %92 = phi i64 [ %103, %101 ], [ %88, %86 ]
  br i1 %41, label %93, label %101

93:                                               ; preds = %.preheader
  br i1 %6, label %.thread3, label %95

.thread3:                                         ; preds = %93
  %94 = add i64 %91, 1
  br label %99

95:                                               ; preds = %93
  %96 = getelementptr inbounds i16, ptr %2, i64 %91
  store i16 92, ptr %96, align 2, !tbaa !54
  %97 = add i64 %91, 1
  %98 = getelementptr inbounds i16, ptr %2, i64 %97
  store i16 92, ptr %98, align 2, !tbaa !54
  br label %99

99:                                               ; preds = %.thread3, %95
  %.sink = phi i64 [ %94, %.thread3 ], [ %97, %95 ]
  %100 = add i64 %.sink, 1
  store i64 %100, ptr %3, align 8, !tbaa !53
  br label %101

101:                                              ; preds = %.preheader, %99
  %102 = phi i64 [ %100, %99 ], [ %91, %.preheader ]
  %103 = add nsw i64 %92, -2
  %104 = icmp sgt i64 %92, 2
  br i1 %104, label %.preheader, label %.loopexit, !llvm.loop !63

.loopexit:                                        ; preds = %101, %86, %.loopexit4
  %105 = phi i64 [ %43, %.loopexit4 ], [ %89, %86 ], [ %102, %101 ]
  %106 = load i16, ptr %70, align 2, !tbaa !54
  %.not.not.not = icmp eq i16 %106, 0
  br i1 %.not.not.not, label %.loopexit107, label %107, !llvm.loop !64

107:                                              ; preds = %.loopexit
  %108 = icmp eq i32 %69, 0
  br i1 %108, label %109, label %110

109:                                              ; preds = %107
  switch i16 %106, label %110 [
    i16 32, label %.loopexit107
    i16 9, label %.loopexit107
  ], !llvm.loop !64

110:                                              ; preds = %109, %107
  br i1 %71, label %111, label %116

111:                                              ; preds = %110
  br i1 %6, label %114, label %112

112:                                              ; preds = %111
  %113 = getelementptr inbounds i16, ptr %2, i64 %105
  store i16 %106, ptr %113, align 2, !tbaa !54
  br label %114

114:                                              ; preds = %111, %112
  %115 = add i64 %105, 1
  store i64 %115, ptr %3, align 8, !tbaa !53
  br label %116

116:                                              ; preds = %110, %114
  %117 = phi i64 [ %115, %114 ], [ %105, %110 ]
  %118 = getelementptr inbounds nuw i8, ptr %70, i64 2
  br label %42, !llvm.loop !65

119:                                              ; preds = %34
  %120 = add i64 %32, 1
  ret i64 %120
}

; Function Attrs: nounwind uwtable
define dso_local noundef nonnull ptr @bucle_args_get(i64 noundef %0) local_unnamed_addr #3 {
  %2 = alloca i64, align 8
  %3 = tail call ptr @GetCommandLineW() #29
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #29
  %4 = call fastcc i64 @scan_command_line(ptr noundef %3, i64 noundef %0, ptr noundef null, ptr noundef %2)
  %5 = icmp slt i64 %0, 0
  br i1 %5, label %11, label %6

6:                                                ; preds = %1
  %7 = icmp sge i64 %0, %4
  %8 = load i64, ptr %2, align 8
  %9 = icmp eq i64 %8, 0
  %10 = select i1 %7, i1 true, i1 %9
  br i1 %10, label %11, label %15

11:                                               ; preds = %6, %1
  %12 = tail call fastcc ptr @bubas_string_alloc(i64 noundef 0)
  %13 = getelementptr inbounds nuw i8, ptr %12, i64 8
  %14 = load ptr, ptr %13, align 8, !tbaa !38
  store i8 0, ptr %14, align 1, !tbaa !43
  store i64 0, ptr %12, align 8, !tbaa !44
  br label %49

15:                                               ; preds = %6
  %16 = icmp slt i64 %8, 0
  br i1 %16, label %17, label %18

17:                                               ; preds = %15
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.1.35, i64 noundef range(i64 1, 0) %8) #29
  unreachable

18:                                               ; preds = %15
  %19 = shl nuw i64 %8, 1
  %20 = tail call ptr @bucle_pool_malloc(i64 noundef %19) #30
  %21 = icmp eq ptr %20, null
  br i1 %21, label %22, label %23

22:                                               ; preds = %18
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.1.35) #29
  unreachable

23:                                               ; preds = %18
  %24 = call fastcc i64 @scan_command_line(ptr noundef %3, i64 noundef %0, ptr noundef nonnull %20, ptr noundef %2)
  %25 = load i64, ptr %2, align 8, !tbaa !53
  %26 = trunc i64 %25 to i32
  %27 = icmp slt i32 %26, 1
  br i1 %27, label %33, label %28

28:                                               ; preds = %23
  %29 = tail call i32 @WideCharToMultiByte(i32 noundef 65001, i32 noundef 0, ptr noundef nonnull %20, i32 noundef %26, ptr noundef null, i32 noundef 0, ptr noundef null, ptr noundef null) #29
  %30 = sext i32 %29 to i64
  %31 = icmp slt i32 %29, 0
  br i1 %31, label %32, label %33

32:                                               ; preds = %28
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.1.35, i64 noundef range(i64 -2147483648, 2147483648) %30) #29
  unreachable

33:                                               ; preds = %23, %28
  %34 = phi i64 [ %30, %28 ], [ 0, %23 ]
  %35 = phi i32 [ %29, %28 ], [ 0, %23 ]
  %36 = tail call i64 @llvm.umax.i64(i64 range(i64 -2147483648, 2147483648) %34, i64 1)
  %37 = tail call ptr @bucle_pool_malloc(i64 noundef %36) #30
  %38 = icmp eq ptr %37, null
  br i1 %38, label %39, label %40

39:                                               ; preds = %33
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.1.35) #29
  unreachable

40:                                               ; preds = %33
  br i1 %27, label %43, label %41

41:                                               ; preds = %40
  %42 = tail call i32 @WideCharToMultiByte(i32 noundef 65001, i32 noundef 0, ptr noundef nonnull %20, i32 noundef %26, ptr noundef nonnull %37, i32 noundef %35, ptr noundef null, ptr noundef null) #29
  br label %43

43:                                               ; preds = %40, %41
  %44 = tail call fastcc ptr @bubas_string_alloc(i64 noundef %34)
  %45 = getelementptr inbounds nuw i8, ptr %44, i64 8
  %46 = load ptr, ptr %45, align 8, !tbaa !38
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %46, ptr nonnull readonly align 1 %37, i64 %34, i1 false)
  %47 = load ptr, ptr %45, align 8, !tbaa !38
  %48 = getelementptr inbounds i8, ptr %47, i64 %34
  store i8 0, ptr %48, align 1, !tbaa !43
  store i64 %34, ptr %44, align 8, !tbaa !44
  tail call void @bucle_pool_free(ptr noundef nonnull %37)
  tail call void @bucle_pool_free(ptr noundef nonnull %20)
  br label %49

49:                                               ; preds = %43, %11
  %50 = phi ptr [ %12, %11 ], [ %44, %43 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #29
  ret ptr %50
}

declare dso_local i32 @WideCharToMultiByte(i32 noundef, i32 noundef, ptr noundef, i32 noundef, ptr noundef, i32 noundef, ptr noundef, ptr noundef) local_unnamed_addr #4

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local noalias ptr @bucle_pool_malloc(i64 noundef %0) local_unnamed_addr #21 {
  %2 = icmp ult i64 %0, 257
  br i1 %2, label %3, label %87

3:                                                ; preds = %1
  %4 = add nuw nsw i64 %0, 15
  %5 = lshr i64 %4, 4
  %6 = tail call range(i64 0, 17) i64 @llvm.umax.i64(i64 %5, i64 1)
  %7 = shl nuw nsw i64 %6, 4
  %8 = add nuw nsw i64 %7, 16
  %9 = getelementptr inbounds nuw ptr, ptr @pool_current_page, i64 %6
  %10 = load ptr, ptr %9, align 8, !tbaa !66
  %11 = icmp eq ptr %10, null
  br i1 %11, label %25, label %12

12:                                               ; preds = %3
  %13 = getelementptr inbounds nuw i8, ptr %10, i64 16
  %14 = load ptr, ptr %13, align 8, !tbaa !68
  %15 = icmp eq ptr %14, null
  br i1 %15, label %16, label %71

16:                                               ; preds = %12
  %17 = getelementptr inbounds nuw i8, ptr %10, i64 32
  %18 = load ptr, ptr %17, align 8, !tbaa !71
  %19 = getelementptr inbounds nuw i8, ptr %10, i64 24
  %20 = load ptr, ptr %19, align 8, !tbaa !72
  %21 = ptrtoint ptr %18 to i64
  %22 = ptrtoint ptr %20 to i64
  %23 = sub i64 %21, %22
  %24 = icmp ult i64 %23, %8
  br i1 %24, label %25, label %76

25:                                               ; preds = %16, %3
  %26 = getelementptr inbounds nuw ptr, ptr @pool_partial_pages, i64 %6
  %27 = load ptr, ptr %26, align 8, !tbaa !66
  %28 = icmp eq ptr %27, null
  br i1 %28, label %44, label %29

29:                                               ; preds = %25
  %30 = getelementptr inbounds nuw i8, ptr %27, i64 8
  %31 = load ptr, ptr %30, align 8, !tbaa !73
  %32 = icmp eq ptr %31, null
  %33 = load ptr, ptr %27, align 8, !tbaa !74
  br i1 %32, label %35, label %34

34:                                               ; preds = %29
  store ptr %33, ptr %31, align 8, !tbaa !74
  br label %40

35:                                               ; preds = %29
  %36 = getelementptr inbounds nuw i8, ptr %27, i64 44
  %37 = load i32, ptr %36, align 4, !tbaa !75
  %38 = zext i32 %37 to i64
  %39 = getelementptr inbounds nuw ptr, ptr @pool_partial_pages, i64 %38
  store ptr %33, ptr %39, align 8, !tbaa !66
  br label %40

40:                                               ; preds = %35, %34
  %41 = icmp eq ptr %33, null
  br i1 %41, label %66, label %42

42:                                               ; preds = %40
  %43 = getelementptr inbounds nuw i8, ptr %33, i64 8
  store ptr %31, ptr %43, align 8, !tbaa !73
  br label %66

44:                                               ; preds = %25
  %45 = load ptr, ptr @pool_empty_pages, align 8, !tbaa !66
  %46 = icmp eq ptr %45, null
  br i1 %46, label %51, label %47

47:                                               ; preds = %44
  %48 = load ptr, ptr %45, align 8, !tbaa !74
  store ptr %48, ptr @pool_empty_pages, align 8, !tbaa !66
  %49 = load i32, ptr @pool_empty_count, align 4, !tbaa !25
  %50 = add i32 %49, -1
  store i32 %50, ptr @pool_empty_count, align 4, !tbaa !25
  br label %57

51:                                               ; preds = %44
  %52 = tail call dereferenceable_or_null(65536) ptr @malloc(i64 noundef 65536) #30
  %53 = icmp eq ptr %52, null
  br i1 %53, label %98, label %54

54:                                               ; preds = %51
  %55 = getelementptr inbounds nuw i8, ptr %52, i64 65536
  %56 = getelementptr inbounds nuw i8, ptr %52, i64 32
  store ptr %55, ptr %56, align 8, !tbaa !71
  br label %57

57:                                               ; preds = %47, %54
  %58 = phi ptr [ %45, %47 ], [ %52, %54 ]
  %59 = getelementptr inbounds nuw i8, ptr %58, i64 48
  store i32 0, ptr %59, align 8, !tbaa !76
  %60 = trunc nuw nsw i64 %6 to i32
  %61 = getelementptr inbounds nuw i8, ptr %58, i64 44
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %58, i8 0, i64 16, i1 false)
  store i32 %60, ptr %61, align 4, !tbaa !75
  %62 = getelementptr inbounds nuw i8, ptr %58, i64 16
  store ptr null, ptr %62, align 8, !tbaa !68
  %63 = getelementptr inbounds nuw i8, ptr %58, i64 64
  %64 = getelementptr inbounds nuw i8, ptr %58, i64 24
  store ptr %63, ptr %64, align 8, !tbaa !72
  %65 = getelementptr inbounds nuw i8, ptr %58, i64 40
  store i32 0, ptr %65, align 8, !tbaa !77
  store ptr %58, ptr %9, align 8, !tbaa !66
  br label %76

66:                                               ; preds = %42, %40
  %67 = getelementptr inbounds nuw i8, ptr %27, i64 48
  store i32 0, ptr %67, align 8, !tbaa !76
  %68 = getelementptr inbounds nuw i8, ptr %27, i64 16
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %27, i8 0, i64 16, i1 false)
  %69 = load ptr, ptr %68, align 8, !tbaa !68
  store ptr %27, ptr %9, align 8, !tbaa !66
  %70 = icmp eq ptr %69, null
  br i1 %70, label %._crit_edge, label %71

._crit_edge:                                      ; preds = %66
  %.phi.trans.insert = getelementptr inbounds nuw i8, ptr %27, i64 24
  %.pre = load ptr, ptr %.phi.trans.insert, align 8, !tbaa !72
  br label %76

71:                                               ; preds = %12, %66
  %72 = phi ptr [ %27, %66 ], [ %10, %12 ]
  %73 = phi ptr [ %69, %66 ], [ %14, %12 ]
  %74 = getelementptr inbounds nuw i8, ptr %72, i64 16
  %75 = load ptr, ptr %73, align 8, !tbaa !78
  store ptr %75, ptr %74, align 8, !tbaa !68
  br label %81

76:                                               ; preds = %._crit_edge, %16, %57
  %77 = phi ptr [ %63, %57 ], [ %.pre, %._crit_edge ], [ %20, %16 ]
  %78 = phi ptr [ %58, %57 ], [ %27, %._crit_edge ], [ %10, %16 ]
  %79 = getelementptr inbounds nuw i8, ptr %78, i64 24
  %80 = getelementptr inbounds nuw i8, ptr %77, i64 %8
  store ptr %80, ptr %79, align 8, !tbaa !72
  br label %81

81:                                               ; preds = %76, %71
  %82 = phi ptr [ %72, %71 ], [ %78, %76 ]
  %83 = phi ptr [ %73, %71 ], [ %77, %76 ]
  %84 = getelementptr inbounds nuw i8, ptr %82, i64 40
  %85 = load i32, ptr %84, align 8, !tbaa !77
  %86 = add i32 %85, 1
  store i32 %86, ptr %84, align 8, !tbaa !77
  store ptr %82, ptr %83, align 8, !tbaa !80
  br label %94

87:                                               ; preds = %1
  %88 = icmp ugt i64 %0, -17
  br i1 %88, label %98, label %89

89:                                               ; preds = %87
  %90 = add nuw i64 %0, 16
  %91 = tail call ptr @malloc(i64 noundef range(i64 273, 0) %90) #30
  %92 = icmp eq ptr %91, null
  br i1 %92, label %98, label %93

93:                                               ; preds = %89
  store ptr null, ptr %91, align 8, !tbaa !80
  br label %94

94:                                               ; preds = %81, %93
  %95 = phi ptr [ %91, %93 ], [ %83, %81 ]
  %96 = getelementptr inbounds nuw i8, ptr %95, i64 8
  store i64 5498700876338124098, ptr %96, align 8, !tbaa !82
  %97 = getelementptr inbounds nuw i8, ptr %95, i64 16
  br label %98

98:                                               ; preds = %94, %51, %89, %87
  %99 = phi ptr [ null, %87 ], [ null, %89 ], [ null, %51 ], [ %97, %94 ]
  ret ptr %99
}

; Function Attrs: nounwind allockind("free") uwtable
define dso_local void @bucle_pool_free(ptr allocptr noundef %0) local_unnamed_addr #22 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %64, label %3

3:                                                ; preds = %1
  %4 = getelementptr inbounds i8, ptr %0, i64 -8
  %5 = load i64, ptr %4, align 8, !tbaa !82
  %6 = icmp eq i64 %5, 5498700876338124098
  br i1 %6, label %8, label %7, !prof !83

7:                                                ; preds = %3
  tail call fastcc void @pool_foreign_block(ptr noundef nonnull @.str.41) #32
  unreachable

8:                                                ; preds = %3
  %9 = getelementptr inbounds i8, ptr %0, i64 -16
  %10 = load ptr, ptr %9, align 8, !tbaa !80
  %11 = icmp eq ptr %10, null
  br i1 %11, label %12, label %13

12:                                               ; preds = %8
  tail call void @free(ptr noundef nonnull %9)
  br label %64

13:                                               ; preds = %8
  %14 = getelementptr inbounds nuw i8, ptr %10, i64 16
  %15 = load ptr, ptr %14, align 8, !tbaa !68
  store ptr %15, ptr %9, align 8, !tbaa !78
  store ptr %9, ptr %14, align 8, !tbaa !68
  %16 = getelementptr inbounds nuw i8, ptr %10, i64 40
  %17 = load i32, ptr %16, align 8, !tbaa !77
  %18 = add i32 %17, -1
  store i32 %18, ptr %16, align 8, !tbaa !77
  %19 = getelementptr inbounds nuw i8, ptr %10, i64 44
  %20 = load i32, ptr %19, align 4, !tbaa !75
  %21 = zext i32 %20 to i64
  %22 = getelementptr inbounds nuw ptr, ptr @pool_current_page, i64 %21
  %23 = load ptr, ptr %22, align 8, !tbaa !66
  %24 = icmp eq ptr %10, %23
  %25 = icmp eq i32 %18, 0
  br i1 %24, label %26, label %30

26:                                               ; preds = %13
  br i1 %25, label %27, label %64

27:                                               ; preds = %26
  store ptr null, ptr %14, align 8, !tbaa !68
  %28 = getelementptr inbounds nuw i8, ptr %10, i64 64
  %29 = getelementptr inbounds nuw i8, ptr %10, i64 24
  store ptr %28, ptr %29, align 8, !tbaa !72
  store i32 0, ptr %16, align 8, !tbaa !77
  br label %64

30:                                               ; preds = %13
  %31 = getelementptr inbounds nuw i8, ptr %10, i64 48
  %32 = load i32, ptr %31, align 8, !tbaa !76
  %33 = icmp eq i32 %32, 0
  br i1 %25, label %34, label %55

34:                                               ; preds = %30
  br i1 %33, label %48, label %35

35:                                               ; preds = %34
  %36 = getelementptr inbounds nuw i8, ptr %10, i64 8
  %37 = load ptr, ptr %36, align 8, !tbaa !73
  %38 = icmp eq ptr %37, null
  %39 = load ptr, ptr %10, align 8, !tbaa !74
  br i1 %38, label %41, label %40

40:                                               ; preds = %35
  store ptr %39, ptr %37, align 8, !tbaa !74
  br label %43

41:                                               ; preds = %35
  %42 = getelementptr inbounds nuw ptr, ptr @pool_partial_pages, i64 %21
  store ptr %39, ptr %42, align 8, !tbaa !66
  br label %43

43:                                               ; preds = %41, %40
  %44 = icmp eq ptr %39, null
  br i1 %44, label %47, label %45

45:                                               ; preds = %43
  %46 = getelementptr inbounds nuw i8, ptr %39, i64 8
  store ptr %37, ptr %46, align 8, !tbaa !73
  br label %47

47:                                               ; preds = %43, %45
  store i32 0, ptr %31, align 8, !tbaa !76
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
  %53 = load ptr, ptr @pool_empty_pages, align 8, !tbaa !66
  store ptr %53, ptr %10, align 8, !tbaa !74
  store ptr %10, ptr @pool_empty_pages, align 8, !tbaa !66
  %54 = add nuw nsw i32 %49, 1
  store i32 %54, ptr @pool_empty_count, align 4, !tbaa !25
  br label %64

55:                                               ; preds = %30
  br i1 %33, label %56, label %64

56:                                               ; preds = %55
  %57 = getelementptr inbounds nuw ptr, ptr @pool_partial_pages, i64 %21
  %58 = load ptr, ptr %57, align 8, !tbaa !66
  %59 = getelementptr inbounds nuw i8, ptr %10, i64 8
  store ptr null, ptr %59, align 8, !tbaa !73
  store ptr %58, ptr %10, align 8, !tbaa !74
  %60 = icmp eq ptr %58, null
  br i1 %60, label %63, label %61

61:                                               ; preds = %56
  %62 = getelementptr inbounds nuw i8, ptr %58, i64 8
  store ptr %10, ptr %62, align 8, !tbaa !73
  br label %63

63:                                               ; preds = %56, %61
  store ptr %10, ptr %57, align 8, !tbaa !66
  store i32 1, ptr %31, align 8, !tbaa !76
  br label %64

64:                                               ; preds = %12, %55, %63, %26, %27, %52, %51, %1
  ret void
}

; Function Attrs: cold nofree noinline noreturn nounwind optsize uwtable
define internal fastcc void @pool_foreign_block(ptr noundef %0) unnamed_addr #23 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.45, ptr noundef nonnull @.str.2.43) #29
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.4.45, ptr noundef %0) #29
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.55)
  tail call void @exit(i32 noundef 1) #31
  unreachable
}

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define dso_local noalias ptr @bucle_pool_calloc(i64 noundef %0, i64 noundef %1) local_unnamed_addr #24 {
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
  %18 = tail call ptr @calloc(i64 noundef 1, i64 noundef range(i64 273, 0) %17) #33
  %19 = icmp eq ptr %18, null
  br i1 %19, label %23, label %20

20:                                               ; preds = %16
  %21 = getelementptr inbounds nuw i8, ptr %18, i64 8
  store i64 5498700876338124098, ptr %21, align 8, !tbaa !82
  %22 = getelementptr inbounds nuw i8, ptr %18, i64 16
  br label %23

23:                                               ; preds = %13, %10, %14, %16, %20, %4
  %24 = phi ptr [ null, %4 ], [ null, %14 ], [ null, %10 ], [ %11, %13 ], [ %22, %20 ], [ null, %16 ]
  ret ptr %24
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare { i64, i1 } @llvm.umul.with.overflow.i64(i64, i64) #11

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @calloc(i64 noundef, i64 noundef) local_unnamed_addr #25

; Function Attrs: nounwind allockind("realloc") allocsize(1) uwtable
define dso_local noalias ptr @bucle_pool_realloc(ptr allocptr noundef %0, i64 noundef %1) local_unnamed_addr #26 {
  %3 = icmp eq ptr %0, null
  br i1 %3, label %4, label %6

4:                                                ; preds = %2
  %5 = tail call ptr @bucle_pool_malloc(i64 noundef %1)
  br label %36

6:                                                ; preds = %2
  %7 = getelementptr inbounds i8, ptr %0, i64 -8
  %8 = load i64, ptr %7, align 8, !tbaa !82
  %9 = icmp eq i64 %8, 5498700876338124098
  br i1 %9, label %11, label %10, !prof !83

10:                                               ; preds = %6
  tail call fastcc void @pool_foreign_block(ptr noundef nonnull @.str.1.42) #32
  unreachable

11:                                               ; preds = %6
  %12 = getelementptr inbounds i8, ptr %0, i64 -16
  %13 = icmp eq i64 %1, 0
  br i1 %13, label %14, label %15

14:                                               ; preds = %11
  tail call void @bucle_pool_free(ptr noundef nonnull %0)
  br label %36

15:                                               ; preds = %11
  %16 = load ptr, ptr %12, align 8, !tbaa !80
  %17 = icmp eq ptr %16, null
  br i1 %17, label %18, label %26

18:                                               ; preds = %15
  %19 = icmp ugt i64 %1, -17
  br i1 %19, label %36, label %20

20:                                               ; preds = %18
  %21 = add nuw i64 %1, 16
  %22 = tail call ptr @realloc(ptr noundef nonnull %12, i64 noundef range(i64 17, 0) %21) #34
  %23 = icmp eq ptr %22, null
  %24 = getelementptr inbounds nuw i8, ptr %22, i64 16
  %25 = select i1 %23, ptr null, ptr %24
  br label %36

26:                                               ; preds = %15
  %27 = getelementptr inbounds nuw i8, ptr %16, i64 44
  %28 = load i32, ptr %27, align 4, !tbaa !75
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
declare dso_local noalias noundef ptr @realloc(ptr allocptr noundef captures(none), i64 noundef) local_unnamed_addr #27

; Function Attrs: nofree nounwind
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #28

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr noundef readonly captures(none)) local_unnamed_addr #28

attributes #0 = { uwtable }
attributes #1 = { nofree nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #2 = { nofree nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #3 = { nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #4 = { "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #5 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #6 = { nofree noreturn "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #7 = { mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #8 = { mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #9 = { nofree nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #10 = { mustprogress nofree nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #11 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #12 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #13 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #14 = { mustprogress nofree norecurse nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #15 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: read) "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #16 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #17 = { mustprogress nofree noinline norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="128" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #18 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #19 = { cold nofree noreturn nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #20 = { nofree norecurse nosync nounwind memory(read, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #21 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(readwrite, target_mem0: none, target_mem1: none) uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #22 = { nounwind allockind("free") uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #23 = { cold nofree noinline noreturn nounwind optsize uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #24 = { mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(readwrite, target_mem0: none, target_mem1: none) uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #25 = { mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #26 = { nounwind allockind("realloc") allocsize(1) uwtable "alloc-family"="bucle_pool" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #27 = { mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #28 = { nofree nounwind }
attributes #29 = { nounwind }
attributes #30 = { allocsize(0) }
attributes #31 = { cold noreturn nounwind }
attributes #32 = { cold noreturn }
attributes #33 = { allocsize(0,1) }
attributes #34 = { allocsize(1) }

!llvm.dbg.cu = !{!0, !2, !4, !6, !8, !10, !12, !14, !16, !18, !20, !22}
!llvm.ident = !{!24}
!llvm.errno.tbaa = !{!25, !29}
!llvm.module.flags = !{!33, !34, !35, !36, !37}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "languages/bubas/runtime\\bubas_rt.c", directory: ".")
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "languages/bubas/runtime\\bubas_string_rt.c", directory: ".")
!4 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !5, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!5 = !DIFile(filename: "src/compiler/backend/runtime/fragments\\bucle_libm_rt.cpp", directory: ".")
!6 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !7, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!7 = !DIFile(filename: "third_party/llvm-libc/src/math/generic\\hypot.cpp", directory: ".")
!8 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !9, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!9 = !DIFile(filename: "third_party/llvm-libc/src/math/generic\\log10.cpp", directory: ".")
!10 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !11, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!11 = !DIFile(filename: "third_party/llvm-libc/src/math/generic\\log1p.cpp", directory: ".")
!12 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !13, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!13 = !DIFile(filename: "third_party/llvm-libc/src/math/generic\\log2.cpp", directory: ".")
!14 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !15, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!15 = !DIFile(filename: "third_party/llvm-libc/src/math/generic\\pow.cpp", directory: ".")
!16 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !17, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!17 = !DIFile(filename: "third_party/llvm-libc/src/math/generic\\tan.cpp", directory: ".")
!18 = distinct !DICompileUnit(language: DW_LANG_C11, file: !19, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!19 = !DIFile(filename: "src/compiler/backend/runtime/fragments\\bucle_oom_rt.c", directory: ".")
!20 = distinct !DICompileUnit(language: DW_LANG_C11, file: !21, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!21 = !DIFile(filename: "src/compiler/backend/runtime/fragments\\bucle_args_rt.c", directory: ".")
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
!38 = !{!39, !41, i64 8}
!39 = !{!"BubasString", !40, i64 0, !41, i64 8}
!40 = !{!"long long", !27, i64 0}
!41 = !{!"p1 omnipotent char", !42, i64 0}
!42 = !{!"any pointer", !27, i64 0}
!43 = !{!27, !27, i64 0}
!44 = !{!39, !40, i64 0}
!45 = !{!46, !46, i64 0}
!46 = !{!"double", !31, i64 0}
!47 = !{!48, !46, i64 8}
!48 = !{!"_ZTSN17bucle_libm_rt_pow10NumberPairIdEE", !46, i64 0, !46, i64 8}
!49 = !{!48, !46, i64 0}
!50 = !{!51, !46, i64 16}
!51 = !{!"_ZTSN17bucle_libm_rt_pow6fputil12TripleDoubleE", !46, i64 0, !46, i64 8, !46, i64 16}
!52 = !{!51, !46, i64 8}
!53 = !{!40, !40, i64 0}
!54 = !{!55, !55, i64 0}
!55 = !{!"short", !27, i64 0}
!56 = distinct !{!56, !57, !58, !59}
!57 = !{!"llvm.loop.vectorize.width", i32 1}
!58 = !{!"llvm.loop.interleave.count", i32 1}
!59 = !{!"llvm.loop.unroll.runtime.disable"}
!60 = distinct !{!60, !61, !57, !58, !59}
!61 = !{!"llvm.loop.mustprogress"}
!62 = distinct !{!62, !61, !57, !58, !59}
!63 = distinct !{!63, !61, !57, !58, !59}
!64 = distinct !{!64, !57, !58, !59}
!65 = distinct !{!65, !57, !58, !59}
!66 = !{!67, !67, i64 0}
!67 = !{!"p1 _ZTS8PoolPage", !42, i64 0}
!68 = !{!69, !70, i64 16}
!69 = !{!"PoolPage", !67, i64 0, !67, i64 8, !70, i64 16, !41, i64 24, !41, i64 32, !26, i64 40, !26, i64 44, !26, i64 48}
!70 = !{!"p1 _ZTS8PoolFree", !42, i64 0}
!71 = !{!69, !41, i64 32}
!72 = !{!69, !41, i64 24}
!73 = !{!69, !67, i64 8}
!74 = !{!69, !67, i64 0}
!75 = !{!69, !26, i64 44}
!76 = !{!69, !26, i64 48}
!77 = !{!69, !26, i64 40}
!78 = !{!79, !70, i64 0}
!79 = !{!"PoolFree", !70, i64 0}
!80 = !{!81, !67, i64 0}
!81 = !{!"PoolHeader", !67, i64 0, !40, i64 8}
!82 = !{!81, !40, i64 8}
!83 = !{!"branch_weights", !"expected", i32 2000, i32 1}
