; ModuleID = 'bucle-module'
source_filename = "bucle-module"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.BucleArcTypeDesc = type { ptr, i64, ptr, ptr, ptr, ptr }

$bucle_arc_registry = comdat any

$bucle_arc_count = comdat any

@build = local_unnamed_addr global ptr null
@build_copy = local_unnamed_addr global ptr null
@matrix_value = local_unnamed_addr global ptr null
@copied = local_unnamed_addr global ptr null
@replacements = local_unnamed_addr global ptr null
@integers = local_unnamed_addr global ptr null
@from_integers = local_unnamed_addr global ptr null
@reals = local_unnamed_addr global ptr null
@from_reals = local_unnamed_addr global ptr null
@.str.17 = private unnamed_addr constant [3 x i8] c"' \00", align 1
@.str.18 = private unnamed_addr constant [9 x i8] c" length \00", align 1
@.str.19 = private unnamed_addr constant [37 x i8] c" does not match the required length \00", align 1
@.str.30 = private unnamed_addr constant [21 x i8] c"sparsematrix index [\00", align 1
@.str.31 = private unnamed_addr constant [3 x i8] c", \00", align 1
@.str.33 = private unnamed_addr constant [26 x i8] c"sparsematrix .update at [\00", align 1
@.str.1.41 = private unnamed_addr constant [3 x i8] c"%g\00", align 1
@.str.2.42 = private unnamed_addr constant [4 x i8] c"%+g\00", align 1
@kBucharDynArrayTypeId = internal unnamed_addr global i32 0, align 4
@kBucharDynArrayDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str.46, i64 48, ptr @buchar_dynarray_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str.46 = private unnamed_addr constant [9 x i8] c"dynarray\00", align 1
@kBucharSparseArrayTypeId = internal unnamed_addr global i32 0, align 4
@kBucharSparseArrayDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str.82, i64 56, ptr @buchar_sparsearray_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str.82 = private unnamed_addr constant [12 x i8] c"sparsearray\00", align 1
@.str.1.83 = private unnamed_addr constant [16 x i8] c"sparsearray.add\00", align 1
@kBucharSparseMatrixTypeId = internal unnamed_addr global i32 0, align 4
@kBucharSparseMatrixDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str.2.84, i64 56, ptr @buchar_sparsematrix_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str.2.84 = private unnamed_addr constant [13 x i8] c"sparsematrix\00", align 1
@.str.5.87 = private unnamed_addr constant [15 x i8] c"replace_values\00", align 1
@.str.6.88 = private unnamed_addr constant [7 x i8] c"values\00", align 1
@.str.7.89 = private unnamed_addr constant [7 x i8] c"sparse\00", align 1
@.str.114 = private unnamed_addr constant [34 x i8] c"runtime error: out of memory in '\00", align 1
@.str.2.116 = private unnamed_addr constant [17 x i8] c"runtime error: '\00", align 1
@.str.3.117 = private unnamed_addr constant [15 x i8] c"' cannot hold \00", align 1
@.str.6.120 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@kBucharStringTypeId = internal unnamed_addr global i32 0, align 4
@kBucharStringDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str.125, i64 24, ptr @buchar_string_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str.125 = private unnamed_addr constant [7 x i8] c"string\00", align 1
@.str.6.131 = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@bucle_arc_registry = linkonce_odr local_unnamed_addr global [64 x ptr] zeroinitializer, comdat
@bucle_arc_count = linkonce_odr local_unnamed_addr global i32 1, comdat
@.bucle_arc_site = private unnamed_addr constant [18 x i8] c"ARC type registry\00", align 1
@str = private unnamed_addr constant [15 x i8] c"] out of range\00", align 1
@str.149 = private unnamed_addr constant [61 x i8] c"]: no stored entry there; a finalised matrix cannot gain one\00", align 1
@str.150 = private unnamed_addr constant [52 x i8] c"sparse coordinate outside the declared matrix shape\00", align 1
@str.151 = private unnamed_addr constant [2 x i8] c"'\00", align 1
@str.152 = private unnamed_addr constant [10 x i8] c" elements\00", align 1

define noundef i64 @main() local_unnamed_addr {
entry:
  store ptr null, ptr @build, align 8
  %0 = alloca [2 x i64], align 8
  %1 = alloca { double, double }, align 8
  %2 = alloca [2 x i64], align 8
  %3 = alloca { double, double }, align 8
  %4 = alloca [2 x i64], align 8
  %5 = alloca { double, double }, align 8
  %6 = alloca [2 x i64], align 8
  %7 = alloca { double, double }, align 8
  %8 = alloca [2 x i64], align 8
  %9 = alloca { double, double }, align 8
  store ptr null, ptr @build_copy, align 8
  %10 = alloca [2 x i64], align 8
  %11 = alloca { double, double }, align 8
  store ptr null, ptr @matrix_value, align 8
  %12 = alloca { double, double }, align 8
  %13 = alloca { double, double }, align 8
  %14 = alloca { double, double }, align 8
  %15 = alloca { double, double }, align 8
  %16 = alloca { double, double }, align 8
  store ptr null, ptr @copied, align 8
  %17 = alloca { double, double }, align 8
  %18 = alloca { double, double }, align 8
  %19 = alloca { double, double }, align 8
  store ptr null, ptr @replacements, align 8
  %20 = alloca { double, double }, align 8
  store ptr null, ptr @integers, align 8
  %21 = alloca [2 x i64], align 8
  %22 = alloca i64, align 8
  %23 = alloca [2 x i64], align 8
  %24 = alloca i64, align 8
  store ptr null, ptr @from_integers, align 8
  %25 = alloca { double, double }, align 8
  store ptr null, ptr @reals, align 8
  %26 = alloca [2 x i64], align 8
  %27 = alloca double, align 8
  store ptr null, ptr @from_reals, align 8
  %28 = alloca { double, double }, align 8
  %29 = tail call ptr @buchar_sparsearray_new(i64 2, i64 16)
  %30 = getelementptr inbounds nuw i8, ptr %29, i64 16
  %31 = load ptr, ptr %30, align 8, !tbaa !24
  store i64 3, ptr %31, align 8, !tbaa !29
  %32 = getelementptr inbounds nuw i8, ptr %31, i64 8
  store i64 3, ptr %32, align 8, !tbaa !29
  store ptr %29, ptr @build, align 8
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %0, i8 0, i64 16, i1 false)
  store double 1.000000e+00, ptr %1, align 8
  %.fca.1.insert56.fca.1.gep = getelementptr inbounds nuw i8, ptr %1, i64 8
  store double 0.000000e+00, ptr %.fca.1.insert56.fca.1.gep, align 8
  call void @buchar_sparsearray_add(ptr nonnull %29, ptr nonnull %0, ptr nonnull %1)
  %33 = load ptr, ptr @build, align 8
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %2, i8 0, i64 16, i1 false)
  store double 2.000000e+00, ptr %3, align 8
  %.fca.1.insert52.fca.1.gep = getelementptr inbounds nuw i8, ptr %3, i64 8
  store double 3.000000e+00, ptr %.fca.1.insert52.fca.1.gep, align 8
  call void @buchar_sparsearray_add(ptr %33, ptr nonnull %2, ptr nonnull %3)
  %34 = load ptr, ptr @build, align 8
  store i64 1, ptr %4, align 8
  %35 = getelementptr inbounds nuw i8, ptr %4, i64 8
  store i64 2, ptr %35, align 8
  store double 4.000000e+00, ptr %5, align 8
  %.fca.1.insert48.fca.1.gep = getelementptr inbounds nuw i8, ptr %5, i64 8
  store double 0.000000e+00, ptr %.fca.1.insert48.fca.1.gep, align 8
  call void @buchar_sparsearray_add(ptr %34, ptr nonnull %4, ptr nonnull %5)
  %36 = load ptr, ptr @build, align 8
  store i64 2, ptr %6, align 8
  %37 = getelementptr inbounds nuw i8, ptr %6, i64 8
  store i64 1, ptr %37, align 8
  store double 5.000000e+00, ptr %7, align 8
  %.fca.1.insert44.fca.1.gep = getelementptr inbounds nuw i8, ptr %7, i64 8
  store double -2.000000e+00, ptr %.fca.1.insert44.fca.1.gep, align 8
  call void @buchar_sparsearray_add(ptr %36, ptr nonnull %6, ptr nonnull %7)
  %38 = load ptr, ptr @build, align 8
  store i64 2, ptr %8, align 8
  %39 = getelementptr inbounds nuw i8, ptr %8, i64 8
  store i64 1, ptr %39, align 8
  store double -5.000000e+00, ptr %9, align 8
  %.fca.1.insert40.fca.1.gep = getelementptr inbounds nuw i8, ptr %9, i64 8
  store double 2.000000e+00, ptr %.fca.1.insert40.fca.1.gep, align 8
  call void @buchar_sparsearray_add(ptr %38, ptr nonnull %8, ptr nonnull %9)
  %40 = load ptr, ptr @build, align 8
  %41 = tail call ptr @buchar_sparsearray_clone(ptr %40)
  store ptr %41, ptr @build_copy, align 8
  store i64 2, ptr %10, align 8
  %42 = getelementptr inbounds nuw i8, ptr %10, i64 8
  store i64 2, ptr %42, align 8
  store double 6.000000e+00, ptr %11, align 8
  %.fca.1.insert36.fca.1.gep = getelementptr inbounds nuw i8, ptr %11, i64 8
  store double 7.000000e+00, ptr %.fca.1.insert36.fca.1.gep, align 8
  call void @buchar_sparsearray_add(ptr nonnull %41, ptr nonnull %10, ptr nonnull %11)
  %43 = load ptr, ptr @build, align 8
  %44 = getelementptr inbounds nuw i8, ptr %43, i64 32
  %45 = load i64, ptr %44, align 8, !tbaa !30
  %46 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.120, i64 noundef %45) #25
  %putchar.i = tail call i32 @putchar(i32 10)
  %47 = load ptr, ptr @build_copy, align 8
  %48 = getelementptr inbounds nuw i8, ptr %47, i64 32
  %49 = load i64, ptr %48, align 8, !tbaa !30
  %50 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.120, i64 noundef %49) #25
  %putchar.i119 = tail call i32 @putchar(i32 10)
  %51 = load ptr, ptr @build, align 8
  %52 = tail call ptr @buchar_sparsematrix_finalize(ptr %51, i64 3, i64 3, i64 2, i64 2)
  store ptr %52, ptr @matrix_value, align 8
  %53 = getelementptr inbounds nuw i8, ptr %52, i64 40
  %54 = load i64, ptr %53, align 8, !tbaa !31
  %55 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.120, i64 noundef %54) #25
  %putchar.i120 = tail call i32 @putchar(i32 10)
  %56 = load ptr, ptr @matrix_value, align 8
  %57 = getelementptr inbounds nuw i8, ptr %56, i64 48
  %58 = load i64, ptr %57, align 8, !tbaa !33
  %59 = getelementptr inbounds nuw i8, ptr %56, i64 24
  %60 = load i64, ptr %59, align 8, !tbaa !34
  %61 = icmp slt i64 %60, 1
  br i1 %61, label %66, label %62

62:                                               ; preds = %entry
  %63 = getelementptr inbounds nuw i8, ptr %56, i64 32
  %64 = load i64, ptr %63, align 8, !tbaa !35
  %65 = icmp sgt i64 %64, 0
  br i1 %65, label %67, label %66

66:                                               ; preds = %62, %entry
  tail call void @buchar_sparse_index_error(i64 noundef 0, i64 noundef 0) #25
  unreachable

67:                                               ; preds = %62
  %68 = load ptr, ptr %56, align 8, !tbaa !36
  %69 = load i64, ptr %68, align 8, !tbaa !29
  %70 = getelementptr i8, ptr %68, i64 8
  %71 = load i64, ptr %70, align 8, !tbaa !29
  %72 = getelementptr inbounds nuw i8, ptr %56, i64 8
  br label %73

73:                                               ; preds = %77, %67
  %74 = phi i64 [ %71, %67 ], [ %87, %77 ]
  %75 = phi i64 [ %69, %67 ], [ %88, %77 ]
  %76 = icmp slt i64 %75, %74
  br i1 %76, label %77, label %.loopexit.i

77:                                               ; preds = %73
  %78 = sub i64 %74, %75
  %79 = sdiv i64 %78, 2
  %80 = add i64 %79, %75
  %81 = load ptr, ptr %72, align 8, !tbaa !37
  %82 = getelementptr inbounds i64, ptr %81, i64 %80
  %83 = load i64, ptr %82, align 8, !tbaa !29
  %84 = icmp eq i64 %83, 0
  %85 = icmp slt i64 %83, 0
  %86 = add i64 %80, 1
  %87 = select i1 %85, i64 %74, i64 %80
  %88 = select i1 %85, i64 %86, i64 %75
  br i1 %84, label %89, label %73, !llvm.loop !38

89:                                               ; preds = %77
  %90 = icmp sgt i64 %80, -1
  br i1 %90, label %91, label %.loopexit.i

91:                                               ; preds = %89
  %92 = getelementptr inbounds nuw i8, ptr %56, i64 16
  %93 = load ptr, ptr %92, align 8, !tbaa !40
  %94 = mul i64 %80, %58
  %95 = getelementptr inbounds i8, ptr %93, i64 %94
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %12, ptr align 1 %95, i64 %58, i1 false)
  br label %buchar_sparsematrix_get.exit

.loopexit.i:                                      ; preds = %73, %89
  call void @llvm.memset.p0.i64(ptr nonnull align 8 %12, i8 0, i64 %58, i1 false)
  br label %buchar_sparsematrix_get.exit

buchar_sparsematrix_get.exit:                     ; preds = %91, %.loopexit.i
  %.0..0..0..fca.0.load106 = load double, ptr %12, align 8
  %.8..8..8..fca.1.gep108.sroa_idx = getelementptr inbounds nuw i8, ptr %12, i64 8
  %.8..8..8..fca.1.load109 = load double, ptr %.8..8..8..fca.1.gep108.sroa_idx, align 8
  %96 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.0..0..0..fca.0.load106) #25
  %97 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.8..8..8..fca.1.load109) #25
  %putchar.i121 = tail call i32 @putchar(i32 105)
  %putchar.i122 = tail call i32 @putchar(i32 10)
  %98 = load ptr, ptr @matrix_value, align 8
  %99 = getelementptr inbounds nuw i8, ptr %98, i64 48
  %100 = load i64, ptr %99, align 8, !tbaa !33
  %101 = getelementptr inbounds nuw i8, ptr %98, i64 24
  %102 = load i64, ptr %101, align 8, !tbaa !34
  %103 = icmp slt i64 %102, 2
  br i1 %103, label %108, label %104

104:                                              ; preds = %buchar_sparsematrix_get.exit
  %105 = getelementptr inbounds nuw i8, ptr %98, i64 32
  %106 = load i64, ptr %105, align 8, !tbaa !35
  %107 = icmp sgt i64 %106, 2
  br i1 %107, label %109, label %108

108:                                              ; preds = %104, %buchar_sparsematrix_get.exit
  tail call void @buchar_sparse_index_error(i64 noundef 1, i64 noundef 2) #25
  unreachable

109:                                              ; preds = %104
  %110 = load ptr, ptr %98, align 8, !tbaa !36
  %111 = getelementptr inbounds nuw i8, ptr %110, i64 8
  %112 = load i64, ptr %111, align 8, !tbaa !29
  %113 = getelementptr i8, ptr %110, i64 16
  %114 = load i64, ptr %113, align 8, !tbaa !29
  %115 = getelementptr inbounds nuw i8, ptr %98, i64 8
  br label %116

116:                                              ; preds = %120, %109
  %117 = phi i64 [ %114, %109 ], [ %130, %120 ]
  %118 = phi i64 [ %112, %109 ], [ %131, %120 ]
  %119 = icmp slt i64 %118, %117
  br i1 %119, label %120, label %.loopexit.i123

120:                                              ; preds = %116
  %121 = sub i64 %117, %118
  %122 = sdiv i64 %121, 2
  %123 = add i64 %122, %118
  %124 = load ptr, ptr %115, align 8, !tbaa !37
  %125 = getelementptr inbounds i64, ptr %124, i64 %123
  %126 = load i64, ptr %125, align 8, !tbaa !29
  %127 = icmp eq i64 %126, 2
  %128 = icmp slt i64 %126, 2
  %129 = add i64 %123, 1
  %130 = select i1 %128, i64 %117, i64 %123
  %131 = select i1 %128, i64 %129, i64 %118
  br i1 %127, label %132, label %116, !llvm.loop !38

132:                                              ; preds = %120
  %133 = icmp sgt i64 %123, -1
  br i1 %133, label %134, label %.loopexit.i123

134:                                              ; preds = %132
  %135 = getelementptr inbounds nuw i8, ptr %98, i64 16
  %136 = load ptr, ptr %135, align 8, !tbaa !40
  %137 = mul i64 %123, %100
  %138 = getelementptr inbounds i8, ptr %136, i64 %137
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %13, ptr align 1 %138, i64 %100, i1 false)
  br label %buchar_sparsematrix_get.exit124

.loopexit.i123:                                   ; preds = %116, %132
  call void @llvm.memset.p0.i64(ptr nonnull align 8 %13, i8 0, i64 %100, i1 false)
  br label %buchar_sparsematrix_get.exit124

buchar_sparsematrix_get.exit124:                  ; preds = %134, %.loopexit.i123
  %.0..0..0..fca.0.load100 = load double, ptr %13, align 8
  %.8..8..8..fca.1.gep102.sroa_idx = getelementptr inbounds nuw i8, ptr %13, i64 8
  %.8..8..8..fca.1.load103 = load double, ptr %.8..8..8..fca.1.gep102.sroa_idx, align 8
  %139 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.0..0..0..fca.0.load100) #25
  %140 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.8..8..8..fca.1.load103) #25
  %putchar.i125 = tail call i32 @putchar(i32 105)
  %putchar.i126 = tail call i32 @putchar(i32 10)
  %141 = load ptr, ptr @matrix_value, align 8
  %142 = getelementptr inbounds nuw i8, ptr %141, i64 48
  %143 = load i64, ptr %142, align 8, !tbaa !33
  %144 = getelementptr inbounds nuw i8, ptr %141, i64 24
  %145 = load i64, ptr %144, align 8, !tbaa !34
  %146 = icmp slt i64 %145, 3
  br i1 %146, label %151, label %147

147:                                              ; preds = %buchar_sparsematrix_get.exit124
  %148 = getelementptr inbounds nuw i8, ptr %141, i64 32
  %149 = load i64, ptr %148, align 8, !tbaa !35
  %150 = icmp sgt i64 %149, 1
  br i1 %150, label %152, label %151

151:                                              ; preds = %147, %buchar_sparsematrix_get.exit124
  tail call void @buchar_sparse_index_error(i64 noundef 2, i64 noundef 1) #25
  unreachable

152:                                              ; preds = %147
  %153 = load ptr, ptr %141, align 8, !tbaa !36
  %154 = getelementptr inbounds nuw i8, ptr %153, i64 16
  %155 = load i64, ptr %154, align 8, !tbaa !29
  %156 = getelementptr i8, ptr %153, i64 24
  %157 = load i64, ptr %156, align 8, !tbaa !29
  %158 = getelementptr inbounds nuw i8, ptr %141, i64 8
  br label %159

159:                                              ; preds = %163, %152
  %160 = phi i64 [ %157, %152 ], [ %173, %163 ]
  %161 = phi i64 [ %155, %152 ], [ %174, %163 ]
  %162 = icmp slt i64 %161, %160
  br i1 %162, label %163, label %.loopexit.i127

163:                                              ; preds = %159
  %164 = sub i64 %160, %161
  %165 = sdiv i64 %164, 2
  %166 = add i64 %165, %161
  %167 = load ptr, ptr %158, align 8, !tbaa !37
  %168 = getelementptr inbounds i64, ptr %167, i64 %166
  %169 = load i64, ptr %168, align 8, !tbaa !29
  %170 = icmp eq i64 %169, 1
  %171 = icmp slt i64 %169, 1
  %172 = add i64 %166, 1
  %173 = select i1 %171, i64 %160, i64 %166
  %174 = select i1 %171, i64 %172, i64 %161
  br i1 %170, label %175, label %159, !llvm.loop !38

175:                                              ; preds = %163
  %176 = icmp sgt i64 %166, -1
  br i1 %176, label %177, label %.loopexit.i127

177:                                              ; preds = %175
  %178 = getelementptr inbounds nuw i8, ptr %141, i64 16
  %179 = load ptr, ptr %178, align 8, !tbaa !40
  %180 = mul i64 %166, %143
  %181 = getelementptr inbounds i8, ptr %179, i64 %180
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %14, ptr align 1 %181, i64 %143, i1 false)
  br label %buchar_sparsematrix_get.exit128

.loopexit.i127:                                   ; preds = %159, %175
  call void @llvm.memset.p0.i64(ptr nonnull align 8 %14, i8 0, i64 %143, i1 false)
  br label %buchar_sparsematrix_get.exit128

buchar_sparsematrix_get.exit128:                  ; preds = %177, %.loopexit.i127
  %.0..0..0..fca.0.load94 = load double, ptr %14, align 8
  %.8..8..8..fca.1.gep96.sroa_idx = getelementptr inbounds nuw i8, ptr %14, i64 8
  %.8..8..8..fca.1.load97 = load double, ptr %.8..8..8..fca.1.gep96.sroa_idx, align 8
  %182 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.0..0..0..fca.0.load94) #25
  %183 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.8..8..8..fca.1.load97) #25
  %putchar.i129 = tail call i32 @putchar(i32 105)
  %putchar.i130 = tail call i32 @putchar(i32 10)
  %184 = load ptr, ptr @matrix_value, align 8
  store double 6.000000e+00, ptr %15, align 8
  %.8..8..8..fca.1.insert20.fca.1.gep.sroa_idx = getelementptr inbounds nuw i8, ptr %15, i64 8
  store double 0.000000e+00, ptr %.8..8..8..fca.1.insert20.fca.1.gep.sroa_idx, align 8
  %185 = getelementptr inbounds nuw i8, ptr %184, i64 48
  %186 = load i64, ptr %185, align 8, !tbaa !33
  %187 = getelementptr inbounds nuw i8, ptr %184, i64 24
  %188 = load i64, ptr %187, align 8, !tbaa !34
  %189 = icmp slt i64 %188, 2
  br i1 %189, label %194, label %190

190:                                              ; preds = %buchar_sparsematrix_get.exit128
  %191 = getelementptr inbounds nuw i8, ptr %184, i64 32
  %192 = load i64, ptr %191, align 8, !tbaa !35
  %193 = icmp sgt i64 %192, 2
  br i1 %193, label %195, label %194

194:                                              ; preds = %190, %buchar_sparsematrix_get.exit128
  tail call void @buchar_sparse_index_error(i64 noundef 1, i64 noundef 2) #25
  unreachable

195:                                              ; preds = %190
  %196 = load ptr, ptr %184, align 8, !tbaa !36
  %197 = getelementptr inbounds nuw i8, ptr %196, i64 8
  %198 = load i64, ptr %197, align 8, !tbaa !29
  %199 = getelementptr i8, ptr %196, i64 16
  %200 = load i64, ptr %199, align 8, !tbaa !29
  %201 = getelementptr inbounds nuw i8, ptr %184, i64 8
  br label %202

202:                                              ; preds = %206, %195
  %203 = phi i64 [ %200, %195 ], [ %216, %206 ]
  %204 = phi i64 [ %198, %195 ], [ %217, %206 ]
  %205 = icmp slt i64 %204, %203
  br i1 %205, label %206, label %.loopexit.i131

206:                                              ; preds = %202
  %207 = sub i64 %203, %204
  %208 = sdiv i64 %207, 2
  %209 = add i64 %208, %204
  %210 = load ptr, ptr %201, align 8, !tbaa !37
  %211 = getelementptr inbounds i64, ptr %210, i64 %209
  %212 = load i64, ptr %211, align 8, !tbaa !29
  %213 = icmp eq i64 %212, 2
  %214 = icmp slt i64 %212, 2
  %215 = add i64 %209, 1
  %216 = select i1 %214, i64 %203, i64 %209
  %217 = select i1 %214, i64 %215, i64 %204
  br i1 %213, label %218, label %202, !llvm.loop !38

218:                                              ; preds = %206
  %219 = icmp slt i64 %209, 0
  br i1 %219, label %.loopexit.i131, label %buchar_sparsematrix_update.exit

.loopexit.i131:                                   ; preds = %202, %218
  tail call void @buchar_sparse_absent_error(i64 noundef 1, i64 noundef 2) #25
  unreachable

buchar_sparsematrix_update.exit:                  ; preds = %218
  %220 = getelementptr inbounds nuw i8, ptr %184, i64 16
  %221 = load ptr, ptr %220, align 8, !tbaa !40
  %222 = mul i64 %209, %186
  %223 = getelementptr inbounds i8, ptr %221, i64 %222
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %223, ptr nonnull readonly align 8 %15, i64 %186, i1 false)
  %224 = load ptr, ptr @matrix_value, align 8
  %225 = getelementptr inbounds nuw i8, ptr %224, i64 48
  %226 = load i64, ptr %225, align 8, !tbaa !33
  %227 = getelementptr inbounds nuw i8, ptr %224, i64 24
  %228 = load i64, ptr %227, align 8, !tbaa !34
  %229 = icmp slt i64 %228, 2
  br i1 %229, label %234, label %230

230:                                              ; preds = %buchar_sparsematrix_update.exit
  %231 = getelementptr inbounds nuw i8, ptr %224, i64 32
  %232 = load i64, ptr %231, align 8, !tbaa !35
  %233 = icmp sgt i64 %232, 2
  br i1 %233, label %235, label %234

234:                                              ; preds = %230, %buchar_sparsematrix_update.exit
  tail call void @buchar_sparse_index_error(i64 noundef 1, i64 noundef 2) #25
  unreachable

235:                                              ; preds = %230
  %236 = load ptr, ptr %224, align 8, !tbaa !36
  %237 = getelementptr inbounds nuw i8, ptr %236, i64 8
  %238 = load i64, ptr %237, align 8, !tbaa !29
  %239 = getelementptr i8, ptr %236, i64 16
  %240 = load i64, ptr %239, align 8, !tbaa !29
  %241 = getelementptr inbounds nuw i8, ptr %224, i64 8
  br label %242

242:                                              ; preds = %246, %235
  %243 = phi i64 [ %240, %235 ], [ %256, %246 ]
  %244 = phi i64 [ %238, %235 ], [ %257, %246 ]
  %245 = icmp slt i64 %244, %243
  br i1 %245, label %246, label %.loopexit.i132

246:                                              ; preds = %242
  %247 = sub i64 %243, %244
  %248 = sdiv i64 %247, 2
  %249 = add i64 %248, %244
  %250 = load ptr, ptr %241, align 8, !tbaa !37
  %251 = getelementptr inbounds i64, ptr %250, i64 %249
  %252 = load i64, ptr %251, align 8, !tbaa !29
  %253 = icmp eq i64 %252, 2
  %254 = icmp slt i64 %252, 2
  %255 = add i64 %249, 1
  %256 = select i1 %254, i64 %243, i64 %249
  %257 = select i1 %254, i64 %255, i64 %244
  br i1 %253, label %258, label %242, !llvm.loop !38

258:                                              ; preds = %246
  %259 = icmp sgt i64 %249, -1
  br i1 %259, label %260, label %.loopexit.i132

260:                                              ; preds = %258
  %261 = getelementptr inbounds nuw i8, ptr %224, i64 16
  %262 = load ptr, ptr %261, align 8, !tbaa !40
  %263 = mul i64 %249, %226
  %264 = getelementptr inbounds i8, ptr %262, i64 %263
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %16, ptr align 1 %264, i64 %226, i1 false)
  br label %buchar_sparsematrix_get.exit133

.loopexit.i132:                                   ; preds = %242, %258
  call void @llvm.memset.p0.i64(ptr nonnull align 8 %16, i8 0, i64 %226, i1 false)
  br label %buchar_sparsematrix_get.exit133

buchar_sparsematrix_get.exit133:                  ; preds = %260, %.loopexit.i132
  %.0..0..0..fca.0.load88 = load double, ptr %16, align 8
  %.8..8..8..fca.1.gep90.sroa_idx = getelementptr inbounds nuw i8, ptr %16, i64 8
  %.8..8..8..fca.1.load91 = load double, ptr %.8..8..8..fca.1.gep90.sroa_idx, align 8
  %265 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.0..0..0..fca.0.load88) #25
  %266 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.8..8..8..fca.1.load91) #25
  %putchar.i134 = tail call i32 @putchar(i32 105)
  %putchar.i135 = tail call i32 @putchar(i32 10)
  %267 = load ptr, ptr @matrix_value, align 8
  %268 = tail call ptr @buchar_sparsematrix_clone(ptr %267)
  store ptr %268, ptr @copied, align 8
  store double 7.000000e+00, ptr %17, align 8
  %.8..8..8..fca.1.insert12.fca.1.gep.sroa_idx = getelementptr inbounds nuw i8, ptr %17, i64 8
  store double 8.000000e+00, ptr %.8..8..8..fca.1.insert12.fca.1.gep.sroa_idx, align 8
  %269 = getelementptr inbounds nuw i8, ptr %268, i64 48
  %270 = load i64, ptr %269, align 8, !tbaa !33
  %271 = getelementptr inbounds nuw i8, ptr %268, i64 24
  %272 = load i64, ptr %271, align 8, !tbaa !34
  %273 = icmp slt i64 %272, 1
  br i1 %273, label %278, label %274

274:                                              ; preds = %buchar_sparsematrix_get.exit133
  %275 = getelementptr inbounds nuw i8, ptr %268, i64 32
  %276 = load i64, ptr %275, align 8, !tbaa !35
  %277 = icmp sgt i64 %276, 0
  br i1 %277, label %279, label %278

278:                                              ; preds = %274, %buchar_sparsematrix_get.exit133
  tail call void @buchar_sparse_index_error(i64 noundef 0, i64 noundef 0) #25
  unreachable

279:                                              ; preds = %274
  %280 = load ptr, ptr %268, align 8, !tbaa !36
  %281 = load i64, ptr %280, align 8, !tbaa !29
  %282 = getelementptr i8, ptr %280, i64 8
  %283 = load i64, ptr %282, align 8, !tbaa !29
  %284 = getelementptr inbounds nuw i8, ptr %268, i64 8
  br label %285

285:                                              ; preds = %289, %279
  %286 = phi i64 [ %283, %279 ], [ %299, %289 ]
  %287 = phi i64 [ %281, %279 ], [ %300, %289 ]
  %288 = icmp slt i64 %287, %286
  br i1 %288, label %289, label %.loopexit.i136

289:                                              ; preds = %285
  %290 = sub i64 %286, %287
  %291 = sdiv i64 %290, 2
  %292 = add i64 %291, %287
  %293 = load ptr, ptr %284, align 8, !tbaa !37
  %294 = getelementptr inbounds i64, ptr %293, i64 %292
  %295 = load i64, ptr %294, align 8, !tbaa !29
  %296 = icmp eq i64 %295, 0
  %297 = icmp slt i64 %295, 0
  %298 = add i64 %292, 1
  %299 = select i1 %297, i64 %286, i64 %292
  %300 = select i1 %297, i64 %298, i64 %287
  br i1 %296, label %301, label %285, !llvm.loop !38

301:                                              ; preds = %289
  %302 = icmp slt i64 %292, 0
  br i1 %302, label %.loopexit.i136, label %buchar_sparsematrix_update.exit137

.loopexit.i136:                                   ; preds = %285, %301
  tail call void @buchar_sparse_absent_error(i64 noundef 0, i64 noundef 0) #25
  unreachable

buchar_sparsematrix_update.exit137:               ; preds = %301
  %303 = getelementptr inbounds nuw i8, ptr %268, i64 16
  %304 = load ptr, ptr %303, align 8, !tbaa !40
  %305 = mul i64 %292, %270
  %306 = getelementptr inbounds i8, ptr %304, i64 %305
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %306, ptr nonnull readonly align 8 %17, i64 %270, i1 false)
  %307 = load ptr, ptr @matrix_value, align 8
  %308 = getelementptr inbounds nuw i8, ptr %307, i64 48
  %309 = load i64, ptr %308, align 8, !tbaa !33
  %310 = getelementptr inbounds nuw i8, ptr %307, i64 24
  %311 = load i64, ptr %310, align 8, !tbaa !34
  %312 = icmp slt i64 %311, 1
  br i1 %312, label %317, label %313

313:                                              ; preds = %buchar_sparsematrix_update.exit137
  %314 = getelementptr inbounds nuw i8, ptr %307, i64 32
  %315 = load i64, ptr %314, align 8, !tbaa !35
  %316 = icmp sgt i64 %315, 0
  br i1 %316, label %318, label %317

317:                                              ; preds = %313, %buchar_sparsematrix_update.exit137
  tail call void @buchar_sparse_index_error(i64 noundef 0, i64 noundef 0) #25
  unreachable

318:                                              ; preds = %313
  %319 = load ptr, ptr %307, align 8, !tbaa !36
  %320 = load i64, ptr %319, align 8, !tbaa !29
  %321 = getelementptr i8, ptr %319, i64 8
  %322 = load i64, ptr %321, align 8, !tbaa !29
  %323 = getelementptr inbounds nuw i8, ptr %307, i64 8
  br label %324

324:                                              ; preds = %328, %318
  %325 = phi i64 [ %322, %318 ], [ %338, %328 ]
  %326 = phi i64 [ %320, %318 ], [ %339, %328 ]
  %327 = icmp slt i64 %326, %325
  br i1 %327, label %328, label %.loopexit.i138

328:                                              ; preds = %324
  %329 = sub i64 %325, %326
  %330 = sdiv i64 %329, 2
  %331 = add i64 %330, %326
  %332 = load ptr, ptr %323, align 8, !tbaa !37
  %333 = getelementptr inbounds i64, ptr %332, i64 %331
  %334 = load i64, ptr %333, align 8, !tbaa !29
  %335 = icmp eq i64 %334, 0
  %336 = icmp slt i64 %334, 0
  %337 = add i64 %331, 1
  %338 = select i1 %336, i64 %325, i64 %331
  %339 = select i1 %336, i64 %337, i64 %326
  br i1 %335, label %340, label %324, !llvm.loop !38

340:                                              ; preds = %328
  %341 = icmp sgt i64 %331, -1
  br i1 %341, label %342, label %.loopexit.i138

342:                                              ; preds = %340
  %343 = getelementptr inbounds nuw i8, ptr %307, i64 16
  %344 = load ptr, ptr %343, align 8, !tbaa !40
  %345 = mul i64 %331, %309
  %346 = getelementptr inbounds i8, ptr %344, i64 %345
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %18, ptr align 1 %346, i64 %309, i1 false)
  br label %buchar_sparsematrix_get.exit139

.loopexit.i138:                                   ; preds = %324, %340
  call void @llvm.memset.p0.i64(ptr nonnull align 8 %18, i8 0, i64 %309, i1 false)
  br label %buchar_sparsematrix_get.exit139

buchar_sparsematrix_get.exit139:                  ; preds = %342, %.loopexit.i138
  %.0..0..0..fca.0.load82 = load double, ptr %18, align 8
  %.8..8..8..fca.1.gep84.sroa_idx = getelementptr inbounds nuw i8, ptr %18, i64 8
  %.8..8..8..fca.1.load85 = load double, ptr %.8..8..8..fca.1.gep84.sroa_idx, align 8
  %347 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.0..0..0..fca.0.load82) #25
  %348 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.8..8..8..fca.1.load85) #25
  %putchar.i140 = tail call i32 @putchar(i32 105)
  %putchar.i141 = tail call i32 @putchar(i32 10)
  %349 = load ptr, ptr @copied, align 8
  %350 = getelementptr inbounds nuw i8, ptr %349, i64 48
  %351 = load i64, ptr %350, align 8, !tbaa !33
  %352 = getelementptr inbounds nuw i8, ptr %349, i64 24
  %353 = load i64, ptr %352, align 8, !tbaa !34
  %354 = icmp slt i64 %353, 1
  br i1 %354, label %359, label %355

355:                                              ; preds = %buchar_sparsematrix_get.exit139
  %356 = getelementptr inbounds nuw i8, ptr %349, i64 32
  %357 = load i64, ptr %356, align 8, !tbaa !35
  %358 = icmp sgt i64 %357, 0
  br i1 %358, label %360, label %359

359:                                              ; preds = %355, %buchar_sparsematrix_get.exit139
  tail call void @buchar_sparse_index_error(i64 noundef 0, i64 noundef 0) #25
  unreachable

360:                                              ; preds = %355
  %361 = load ptr, ptr %349, align 8, !tbaa !36
  %362 = load i64, ptr %361, align 8, !tbaa !29
  %363 = getelementptr i8, ptr %361, i64 8
  %364 = load i64, ptr %363, align 8, !tbaa !29
  %365 = getelementptr inbounds nuw i8, ptr %349, i64 8
  br label %366

366:                                              ; preds = %370, %360
  %367 = phi i64 [ %364, %360 ], [ %380, %370 ]
  %368 = phi i64 [ %362, %360 ], [ %381, %370 ]
  %369 = icmp slt i64 %368, %367
  br i1 %369, label %370, label %.loopexit.i142

370:                                              ; preds = %366
  %371 = sub i64 %367, %368
  %372 = sdiv i64 %371, 2
  %373 = add i64 %372, %368
  %374 = load ptr, ptr %365, align 8, !tbaa !37
  %375 = getelementptr inbounds i64, ptr %374, i64 %373
  %376 = load i64, ptr %375, align 8, !tbaa !29
  %377 = icmp eq i64 %376, 0
  %378 = icmp slt i64 %376, 0
  %379 = add i64 %373, 1
  %380 = select i1 %378, i64 %367, i64 %373
  %381 = select i1 %378, i64 %379, i64 %368
  br i1 %377, label %382, label %366, !llvm.loop !38

382:                                              ; preds = %370
  %383 = icmp sgt i64 %373, -1
  br i1 %383, label %384, label %.loopexit.i142

384:                                              ; preds = %382
  %385 = getelementptr inbounds nuw i8, ptr %349, i64 16
  %386 = load ptr, ptr %385, align 8, !tbaa !40
  %387 = mul i64 %373, %351
  %388 = getelementptr inbounds i8, ptr %386, i64 %387
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %19, ptr align 1 %388, i64 %351, i1 false)
  br label %buchar_sparsematrix_get.exit143

.loopexit.i142:                                   ; preds = %366, %382
  call void @llvm.memset.p0.i64(ptr nonnull align 8 %19, i8 0, i64 %351, i1 false)
  br label %buchar_sparsematrix_get.exit143

buchar_sparsematrix_get.exit143:                  ; preds = %384, %.loopexit.i142
  %.0..0..0..fca.0.load76 = load double, ptr %19, align 8
  %.8..8..8..fca.1.gep78.sroa_idx = getelementptr inbounds nuw i8, ptr %19, i64 8
  %.8..8..8..fca.1.load79 = load double, ptr %.8..8..8..fca.1.gep78.sroa_idx, align 8
  %389 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.0..0..0..fca.0.load76) #25
  %390 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.8..8..8..fca.1.load79) #25
  %putchar.i144 = tail call i32 @putchar(i32 105)
  %putchar.i145 = tail call i32 @putchar(i32 10)
  %391 = tail call ptr @buchar_dynarray_new(i64 1, i64 16)
  %392 = getelementptr inbounds nuw i8, ptr %391, i64 8
  %393 = load ptr, ptr %392, align 8, !tbaa !41
  store i64 2, ptr %393, align 8, !tbaa !29
  tail call void @buchar_dynarray_commit(ptr nonnull %391)
  %394 = load ptr, ptr %391, align 8, !tbaa !43
  %395 = getelementptr inbounds nuw i8, ptr %391, i64 32
  store double 9.000000e+00, ptr %394, align 8
  %.repack111 = getelementptr inbounds nuw i8, ptr %394, i64 8
  store double 1.000000e+01, ptr %.repack111, align 8
  %396 = load ptr, ptr %391, align 8, !tbaa !43
  %397 = load i64, ptr %395, align 8, !tbaa !44
  %398 = getelementptr inbounds i8, ptr %396, i64 %397
  store double 1.100000e+01, ptr %398, align 8
  %.repack112 = getelementptr inbounds nuw i8, ptr %398, i64 8
  store double 0.000000e+00, ptr %.repack112, align 8
  store ptr %391, ptr @replacements, align 8
  %399 = load ptr, ptr @copied, align 8
  %400 = load ptr, ptr %391, align 8, !tbaa !43
  %401 = load ptr, ptr %392, align 8, !tbaa !41
  %402 = load i64, ptr %401, align 8, !tbaa !29
  %403 = getelementptr inbounds nuw i8, ptr %399, i64 40
  %404 = load i64, ptr %403, align 8, !tbaa !31
  %405 = icmp eq i64 %402, %404
  br i1 %405, label %407, label %406

406:                                              ; preds = %buchar_sparsematrix_get.exit143
  tail call void @buchar_linalg_extent_error(ptr noundef nonnull @.str.5.87, ptr noundef nonnull @.str.6.88, i64 noundef %404, i64 noundef %402) #25
  unreachable

407:                                              ; preds = %buchar_sparsematrix_get.exit143
  %408 = getelementptr inbounds nuw i8, ptr %399, i64 48
  %409 = load i64, ptr %408, align 8, !tbaa !33
  %410 = icmp sgt i64 %402, 0
  br i1 %410, label %411, label %buchar_sparsematrix_replace_values.exit

411:                                              ; preds = %407
  %412 = getelementptr inbounds nuw i8, ptr %399, i64 16
  %413 = and i64 %402, 1
  %414 = icmp eq i64 %402, 1
  br i1 %414, label %419, label %415

415:                                              ; preds = %411
  %416 = and i64 %402, 9223372036854775806
  br label %425

417:                                              ; preds = %425
  %418 = icmp eq i64 %413, 0
  br i1 %418, label %buchar_sparsematrix_replace_values.exit, label %419

419:                                              ; preds = %417, %411
  %420 = phi i64 [ 0, %411 ], [ %416, %417 ]
  %421 = load ptr, ptr %412, align 8, !tbaa !40
  %422 = mul i64 %420, %409
  %423 = getelementptr inbounds i8, ptr %421, i64 %422
  %424 = getelementptr inbounds i8, ptr %400, i64 %422
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %423, ptr readonly align 1 %424, i64 %409, i1 false)
  br label %buchar_sparsematrix_replace_values.exit

425:                                              ; preds = %425, %415
  %426 = phi i64 [ 0, %415 ], [ %436, %425 ]
  %427 = load ptr, ptr %412, align 8, !tbaa !40
  %428 = mul i64 %426, %409
  %429 = getelementptr inbounds i8, ptr %427, i64 %428
  %430 = getelementptr inbounds i8, ptr %400, i64 %428
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %429, ptr readonly align 1 %430, i64 %409, i1 false)
  %431 = or disjoint i64 %426, 1
  %432 = load ptr, ptr %412, align 8, !tbaa !40
  %433 = mul i64 %431, %409
  %434 = getelementptr inbounds i8, ptr %432, i64 %433
  %435 = getelementptr inbounds i8, ptr %400, i64 %433
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %434, ptr readonly align 1 %435, i64 %409, i1 false)
  %436 = add nuw i64 %426, 2
  %437 = icmp eq i64 %436, %416
  br i1 %437, label %417, label %425, !llvm.loop !45

buchar_sparsematrix_replace_values.exit:          ; preds = %407, %417, %419
  %438 = load ptr, ptr @copied, align 8
  %439 = getelementptr inbounds nuw i8, ptr %438, i64 40
  %440 = load i64, ptr %439, align 8, !tbaa !31
  %441 = icmp sgt i64 %440, 0
  br i1 %441, label %foreach.element2.lr.ph, label %foreach.exit5

foreach.element2.lr.ph:                           ; preds = %buchar_sparsematrix_replace_values.exit
  %442 = getelementptr inbounds nuw i8, ptr %438, i64 24
  %443 = getelementptr inbounds nuw i8, ptr %438, i64 16
  %444 = getelementptr inbounds nuw i8, ptr %438, i64 48
  %445 = getelementptr inbounds nuw i8, ptr %438, i64 8
  %.8..8..8..fca.1.gep70.sroa_idx = getelementptr inbounds nuw i8, ptr %20, i64 8
  br label %foreach.element2

foreach.element2:                                 ; preds = %foreach.element2.lr.ph, %buchar_sparsematrix_entry_at.exit
  %.0305 = phi i64 [ 0, %foreach.element2.lr.ph ], [ %475, %buchar_sparsematrix_entry_at.exit ]
  %446 = load i64, ptr %442, align 8, !tbaa !34
  %447 = icmp sgt i64 %446, 0
  br i1 %447, label %448, label %buchar_sparsematrix_entry_at.exit

448:                                              ; preds = %foreach.element2
  %449 = load ptr, ptr %438, align 8, !tbaa !36
  br label %450

450:                                              ; preds = %450, %448
  %451 = phi i64 [ 0, %448 ], [ %461, %450 ]
  %452 = phi i64 [ %446, %448 ], [ %460, %450 ]
  %453 = sub i64 %452, %451
  %454 = sdiv i64 %453, 2
  %455 = add i64 %454, %451
  %456 = add i64 %455, 1
  %457 = getelementptr inbounds i64, ptr %449, i64 %456
  %458 = load i64, ptr %457, align 8, !tbaa !29
  %459 = icmp sgt i64 %458, %.0305
  %460 = select i1 %459, i64 %455, i64 %452
  %461 = select i1 %459, i64 %451, i64 %456
  %462 = icmp slt i64 %461, %460
  br i1 %462, label %450, label %buchar_sparsematrix_entry_at.exit, !llvm.loop !46

buchar_sparsematrix_entry_at.exit:                ; preds = %450, %foreach.element2
  %463 = phi i64 [ 0, %foreach.element2 ], [ %461, %450 ]
  %464 = load ptr, ptr %443, align 8, !tbaa !40
  %465 = load i64, ptr %444, align 8, !tbaa !33
  %466 = mul i64 %465, %.0305
  %467 = getelementptr inbounds i8, ptr %464, i64 %466
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %20, ptr align 1 %467, i64 %465, i1 false)
  %468 = load ptr, ptr %445, align 8, !tbaa !37
  %469 = getelementptr inbounds nuw i64, ptr %468, i64 %.0305
  %470 = load i64, ptr %469, align 8, !tbaa !29
  %471 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.120, i64 noundef %463) #25
  %putchar.i147 = tail call i32 @putchar(i32 10)
  %472 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.120, i64 noundef %470) #25
  %putchar.i148 = tail call i32 @putchar(i32 10)
  %.0..0..0..fca.0.load68 = load double, ptr %20, align 8
  %.8..8..8..fca.1.load71 = load double, ptr %.8..8..8..fca.1.gep70.sroa_idx, align 8
  %473 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.0..0..0..fca.0.load68) #25
  %474 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.8..8..8..fca.1.load71) #25
  %putchar.i149 = tail call i32 @putchar(i32 105)
  %putchar.i150 = tail call i32 @putchar(i32 10)
  %475 = add nuw nsw i64 %.0305, 1
  %exitcond.not = icmp eq i64 %475, %440
  br i1 %exitcond.not, label %foreach.exit5, label %foreach.element2

foreach.exit5:                                    ; preds = %buchar_sparsematrix_entry_at.exit, %buchar_sparsematrix_replace_values.exit
  %476 = tail call ptr @buchar_sparsearray_new(i64 2, i64 8)
  %477 = getelementptr inbounds nuw i8, ptr %476, i64 16
  %478 = load ptr, ptr %477, align 8, !tbaa !24
  store i64 2, ptr %478, align 8, !tbaa !29
  %479 = getelementptr inbounds nuw i8, ptr %478, i64 8
  store i64 2, ptr %479, align 8, !tbaa !29
  store ptr %476, ptr @integers, align 8
  store i64 0, ptr %21, align 8
  %480 = getelementptr inbounds nuw i8, ptr %21, i64 8
  store i64 1, ptr %480, align 8
  store i64 12, ptr %22, align 8
  call void @buchar_sparsearray_add(ptr nonnull %476, ptr nonnull %21, ptr nonnull %22)
  %481 = load ptr, ptr @integers, align 8
  store i64 0, ptr %23, align 8
  %482 = getelementptr inbounds nuw i8, ptr %23, i64 8
  store i64 1, ptr %482, align 8
  store i64 13, ptr %24, align 8
  call void @buchar_sparsearray_add(ptr %481, ptr nonnull %23, ptr nonnull %24)
  %483 = load ptr, ptr @integers, align 8
  %484 = tail call ptr @buchar_sparsematrix_finalize(ptr %483, i64 2, i64 2, i64 0, i64 2)
  store ptr %484, ptr @from_integers, align 8
  %485 = getelementptr inbounds nuw i8, ptr %484, i64 48
  %486 = load i64, ptr %485, align 8, !tbaa !33
  %487 = getelementptr inbounds nuw i8, ptr %484, i64 24
  %488 = load i64, ptr %487, align 8, !tbaa !34
  %489 = icmp slt i64 %488, 1
  br i1 %489, label %494, label %490

490:                                              ; preds = %foreach.exit5
  %491 = getelementptr inbounds nuw i8, ptr %484, i64 32
  %492 = load i64, ptr %491, align 8, !tbaa !35
  %493 = icmp sgt i64 %492, 1
  br i1 %493, label %495, label %494

494:                                              ; preds = %490, %foreach.exit5
  tail call void @buchar_sparse_index_error(i64 noundef 0, i64 noundef 1) #25
  unreachable

495:                                              ; preds = %490
  %496 = load ptr, ptr %484, align 8, !tbaa !36
  %497 = load i64, ptr %496, align 8, !tbaa !29
  %498 = getelementptr i8, ptr %496, i64 8
  %499 = load i64, ptr %498, align 8, !tbaa !29
  %500 = getelementptr inbounds nuw i8, ptr %484, i64 8
  br label %501

501:                                              ; preds = %505, %495
  %502 = phi i64 [ %499, %495 ], [ %515, %505 ]
  %503 = phi i64 [ %497, %495 ], [ %516, %505 ]
  %504 = icmp slt i64 %503, %502
  br i1 %504, label %505, label %.loopexit.i151

505:                                              ; preds = %501
  %506 = sub i64 %502, %503
  %507 = sdiv i64 %506, 2
  %508 = add i64 %507, %503
  %509 = load ptr, ptr %500, align 8, !tbaa !37
  %510 = getelementptr inbounds i64, ptr %509, i64 %508
  %511 = load i64, ptr %510, align 8, !tbaa !29
  %512 = icmp eq i64 %511, 1
  %513 = icmp slt i64 %511, 1
  %514 = add i64 %508, 1
  %515 = select i1 %513, i64 %502, i64 %508
  %516 = select i1 %513, i64 %514, i64 %503
  br i1 %512, label %517, label %501, !llvm.loop !38

517:                                              ; preds = %505
  %518 = icmp sgt i64 %508, -1
  br i1 %518, label %519, label %.loopexit.i151

519:                                              ; preds = %517
  %520 = getelementptr inbounds nuw i8, ptr %484, i64 16
  %521 = load ptr, ptr %520, align 8, !tbaa !40
  %522 = mul i64 %508, %486
  %523 = getelementptr inbounds i8, ptr %521, i64 %522
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %25, ptr align 1 %523, i64 %486, i1 false)
  br label %buchar_sparsematrix_get.exit152

.loopexit.i151:                                   ; preds = %501, %517
  call void @llvm.memset.p0.i64(ptr nonnull align 8 %25, i8 0, i64 %486, i1 false)
  br label %buchar_sparsematrix_get.exit152

buchar_sparsematrix_get.exit152:                  ; preds = %519, %.loopexit.i151
  %.0..0..0..fca.0.load62 = load double, ptr %25, align 8
  %.8..8..8..fca.1.gep64.sroa_idx = getelementptr inbounds nuw i8, ptr %25, i64 8
  %.8..8..8..fca.1.load65 = load double, ptr %.8..8..8..fca.1.gep64.sroa_idx, align 8
  %524 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.0..0..0..fca.0.load62) #25
  %525 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.8..8..8..fca.1.load65) #25
  %putchar.i153 = tail call i32 @putchar(i32 105)
  %putchar.i154 = tail call i32 @putchar(i32 10)
  %526 = tail call ptr @buchar_sparsearray_new(i64 2, i64 8)
  %527 = getelementptr inbounds nuw i8, ptr %526, i64 16
  %528 = load ptr, ptr %527, align 8, !tbaa !24
  store i64 2, ptr %528, align 8, !tbaa !29
  %529 = getelementptr inbounds nuw i8, ptr %528, i64 8
  store i64 2, ptr %529, align 8, !tbaa !29
  store ptr %526, ptr @reals, align 8
  store i64 1, ptr %26, align 8
  %530 = getelementptr inbounds nuw i8, ptr %26, i64 8
  store i64 0, ptr %530, align 8
  store double 1.450000e+01, ptr %27, align 8
  call void @buchar_sparsearray_add(ptr nonnull %526, ptr nonnull %26, ptr nonnull %27)
  %531 = load ptr, ptr @reals, align 8
  %532 = tail call ptr @buchar_sparsematrix_finalize(ptr %531, i64 2, i64 2, i64 1, i64 2)
  store ptr %532, ptr @from_reals, align 8
  %533 = getelementptr inbounds nuw i8, ptr %532, i64 48
  %534 = load i64, ptr %533, align 8, !tbaa !33
  %535 = getelementptr inbounds nuw i8, ptr %532, i64 24
  %536 = load i64, ptr %535, align 8, !tbaa !34
  %537 = icmp slt i64 %536, 2
  br i1 %537, label %542, label %538

538:                                              ; preds = %buchar_sparsematrix_get.exit152
  %539 = getelementptr inbounds nuw i8, ptr %532, i64 32
  %540 = load i64, ptr %539, align 8, !tbaa !35
  %541 = icmp sgt i64 %540, 0
  br i1 %541, label %543, label %542

542:                                              ; preds = %538, %buchar_sparsematrix_get.exit152
  tail call void @buchar_sparse_index_error(i64 noundef 1, i64 noundef 0) #25
  unreachable

543:                                              ; preds = %538
  %544 = load ptr, ptr %532, align 8, !tbaa !36
  %545 = getelementptr inbounds nuw i8, ptr %544, i64 8
  %546 = load i64, ptr %545, align 8, !tbaa !29
  %547 = getelementptr i8, ptr %544, i64 16
  %548 = load i64, ptr %547, align 8, !tbaa !29
  %549 = getelementptr inbounds nuw i8, ptr %532, i64 8
  br label %550

550:                                              ; preds = %554, %543
  %551 = phi i64 [ %548, %543 ], [ %564, %554 ]
  %552 = phi i64 [ %546, %543 ], [ %565, %554 ]
  %553 = icmp slt i64 %552, %551
  br i1 %553, label %554, label %.loopexit.i155

554:                                              ; preds = %550
  %555 = sub i64 %551, %552
  %556 = sdiv i64 %555, 2
  %557 = add i64 %556, %552
  %558 = load ptr, ptr %549, align 8, !tbaa !37
  %559 = getelementptr inbounds i64, ptr %558, i64 %557
  %560 = load i64, ptr %559, align 8, !tbaa !29
  %561 = icmp eq i64 %560, 0
  %562 = icmp slt i64 %560, 0
  %563 = add i64 %557, 1
  %564 = select i1 %562, i64 %551, i64 %557
  %565 = select i1 %562, i64 %563, i64 %552
  br i1 %561, label %566, label %550, !llvm.loop !38

566:                                              ; preds = %554
  %567 = icmp sgt i64 %557, -1
  br i1 %567, label %568, label %.loopexit.i155

568:                                              ; preds = %566
  %569 = getelementptr inbounds nuw i8, ptr %532, i64 16
  %570 = load ptr, ptr %569, align 8, !tbaa !40
  %571 = mul i64 %557, %534
  %572 = getelementptr inbounds i8, ptr %570, i64 %571
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %28, ptr align 1 %572, i64 %534, i1 false)
  br label %buchar_sparsematrix_get.exit156

.loopexit.i155:                                   ; preds = %550, %566
  call void @llvm.memset.p0.i64(ptr nonnull align 8 %28, i8 0, i64 %534, i1 false)
  br label %buchar_sparsematrix_get.exit156

buchar_sparsematrix_get.exit156:                  ; preds = %568, %.loopexit.i155
  %.0..0..0..fca.0.load = load double, ptr %28, align 8
  %.8..8..8..fca.1.gep.sroa_idx = getelementptr inbounds nuw i8, ptr %28, i64 8
  %.8..8..8..fca.1.load = load double, ptr %.8..8..8..fca.1.gep.sroa_idx, align 8
  %573 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.0..0..0..fca.0.load) #25
  %574 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.8..8..8..fca.1.load) #25
  %putchar.i157 = tail call i32 @putchar(i32 105)
  %putchar.i158 = tail call i32 @putchar(i32 10)
  %575 = load ptr, ptr @build, align 8
  %576 = icmp eq ptr %575, null
  br i1 %576, label %bucle_arc_release.exit, label %do_release.i

do_release.i:                                     ; preds = %buchar_sparsematrix_get.exit156
  %hdr.i = getelementptr i8, ptr %575, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 4
  %rc1.i = add i64 %rc.i, -1
  store i64 %rc1.i, ptr %hdr.i, align 4
  %577 = icmp eq i64 %rc1.i, 0
  br i1 %577, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %do_release.i
  %tidp.i = getelementptr i8, ptr %575, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 4
  %578 = add i32 %tid.i, -1
  %579 = icmp ult i32 %578, 63
  br i1 %579, label %lookup_desc.i, label %skip_dtor.i

lookup_desc.i:                                    ; preds = %do_free.i
  %idx.i = zext nneg i32 %tid.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %580 = icmp eq ptr %desc.i, null
  br i1 %580, label %skip_dtor.i, label %read_dtor.i

read_dtor.i:                                      ; preds = %lookup_desc.i
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %581 = icmp eq ptr %dtor.i, null
  br i1 %581, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %read_dtor.i
  tail call void %dtor.i(ptr nonnull %575)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @free(ptr %hdr.i)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %buchar_sparsematrix_get.exit156, %do_release.i, %skip_dtor.i
  %582 = load ptr, ptr @build_copy, align 8
  %583 = icmp eq ptr %582, null
  br i1 %583, label %bucle_arc_release.exit175, label %do_release.i159

do_release.i159:                                  ; preds = %bucle_arc_release.exit
  %hdr.i160 = getelementptr i8, ptr %582, i64 -16
  %rc.i161 = load i64, ptr %hdr.i160, align 4
  %rc1.i162 = add i64 %rc.i161, -1
  store i64 %rc1.i162, ptr %hdr.i160, align 4
  %584 = icmp eq i64 %rc1.i162, 0
  br i1 %584, label %do_free.i163, label %bucle_arc_release.exit175

do_free.i163:                                     ; preds = %do_release.i159
  %tidp.i164 = getelementptr i8, ptr %582, i64 -8
  %tid.i165 = load i32, ptr %tidp.i164, align 4
  %585 = add i32 %tid.i165, -1
  %586 = icmp ult i32 %585, 63
  br i1 %586, label %lookup_desc.i167, label %skip_dtor.i166

lookup_desc.i167:                                 ; preds = %do_free.i163
  %idx.i168 = zext nneg i32 %tid.i165 to i64
  %slot.i169 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i168
  %desc.i170 = load ptr, ptr %slot.i169, align 8
  %587 = icmp eq ptr %desc.i170, null
  br i1 %587, label %skip_dtor.i166, label %read_dtor.i171

read_dtor.i171:                                   ; preds = %lookup_desc.i167
  %dtorp.i172 = getelementptr inbounds nuw i8, ptr %desc.i170, i64 16
  %dtor.i173 = load ptr, ptr %dtorp.i172, align 8
  %588 = icmp eq ptr %dtor.i173, null
  br i1 %588, label %skip_dtor.i166, label %call_dtor.i174

call_dtor.i174:                                   ; preds = %read_dtor.i171
  tail call void %dtor.i173(ptr nonnull %582)
  br label %skip_dtor.i166

skip_dtor.i166:                                   ; preds = %call_dtor.i174, %read_dtor.i171, %lookup_desc.i167, %do_free.i163
  tail call void @free(ptr %hdr.i160)
  br label %bucle_arc_release.exit175

bucle_arc_release.exit175:                        ; preds = %bucle_arc_release.exit, %do_release.i159, %skip_dtor.i166
  %589 = load ptr, ptr @matrix_value, align 8
  %590 = icmp eq ptr %589, null
  br i1 %590, label %bucle_arc_release.exit192, label %do_release.i176

do_release.i176:                                  ; preds = %bucle_arc_release.exit175
  %hdr.i177 = getelementptr i8, ptr %589, i64 -16
  %rc.i178 = load i64, ptr %hdr.i177, align 4
  %rc1.i179 = add i64 %rc.i178, -1
  store i64 %rc1.i179, ptr %hdr.i177, align 4
  %591 = icmp eq i64 %rc1.i179, 0
  br i1 %591, label %do_free.i180, label %bucle_arc_release.exit192

do_free.i180:                                     ; preds = %do_release.i176
  %tidp.i181 = getelementptr i8, ptr %589, i64 -8
  %tid.i182 = load i32, ptr %tidp.i181, align 4
  %592 = add i32 %tid.i182, -1
  %593 = icmp ult i32 %592, 63
  br i1 %593, label %lookup_desc.i184, label %skip_dtor.i183

lookup_desc.i184:                                 ; preds = %do_free.i180
  %idx.i185 = zext nneg i32 %tid.i182 to i64
  %slot.i186 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i185
  %desc.i187 = load ptr, ptr %slot.i186, align 8
  %594 = icmp eq ptr %desc.i187, null
  br i1 %594, label %skip_dtor.i183, label %read_dtor.i188

read_dtor.i188:                                   ; preds = %lookup_desc.i184
  %dtorp.i189 = getelementptr inbounds nuw i8, ptr %desc.i187, i64 16
  %dtor.i190 = load ptr, ptr %dtorp.i189, align 8
  %595 = icmp eq ptr %dtor.i190, null
  br i1 %595, label %skip_dtor.i183, label %call_dtor.i191

call_dtor.i191:                                   ; preds = %read_dtor.i188
  tail call void %dtor.i190(ptr nonnull %589)
  br label %skip_dtor.i183

skip_dtor.i183:                                   ; preds = %call_dtor.i191, %read_dtor.i188, %lookup_desc.i184, %do_free.i180
  tail call void @free(ptr %hdr.i177)
  br label %bucle_arc_release.exit192

bucle_arc_release.exit192:                        ; preds = %bucle_arc_release.exit175, %do_release.i176, %skip_dtor.i183
  %596 = load ptr, ptr @copied, align 8
  %597 = icmp eq ptr %596, null
  br i1 %597, label %bucle_arc_release.exit209, label %do_release.i193

do_release.i193:                                  ; preds = %bucle_arc_release.exit192
  %hdr.i194 = getelementptr i8, ptr %596, i64 -16
  %rc.i195 = load i64, ptr %hdr.i194, align 4
  %rc1.i196 = add i64 %rc.i195, -1
  store i64 %rc1.i196, ptr %hdr.i194, align 4
  %598 = icmp eq i64 %rc1.i196, 0
  br i1 %598, label %do_free.i197, label %bucle_arc_release.exit209

do_free.i197:                                     ; preds = %do_release.i193
  %tidp.i198 = getelementptr i8, ptr %596, i64 -8
  %tid.i199 = load i32, ptr %tidp.i198, align 4
  %599 = add i32 %tid.i199, -1
  %600 = icmp ult i32 %599, 63
  br i1 %600, label %lookup_desc.i201, label %skip_dtor.i200

lookup_desc.i201:                                 ; preds = %do_free.i197
  %idx.i202 = zext nneg i32 %tid.i199 to i64
  %slot.i203 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i202
  %desc.i204 = load ptr, ptr %slot.i203, align 8
  %601 = icmp eq ptr %desc.i204, null
  br i1 %601, label %skip_dtor.i200, label %read_dtor.i205

read_dtor.i205:                                   ; preds = %lookup_desc.i201
  %dtorp.i206 = getelementptr inbounds nuw i8, ptr %desc.i204, i64 16
  %dtor.i207 = load ptr, ptr %dtorp.i206, align 8
  %602 = icmp eq ptr %dtor.i207, null
  br i1 %602, label %skip_dtor.i200, label %call_dtor.i208

call_dtor.i208:                                   ; preds = %read_dtor.i205
  tail call void %dtor.i207(ptr nonnull %596)
  br label %skip_dtor.i200

skip_dtor.i200:                                   ; preds = %call_dtor.i208, %read_dtor.i205, %lookup_desc.i201, %do_free.i197
  tail call void @free(ptr %hdr.i194)
  br label %bucle_arc_release.exit209

bucle_arc_release.exit209:                        ; preds = %bucle_arc_release.exit192, %do_release.i193, %skip_dtor.i200
  %603 = load ptr, ptr @replacements, align 8
  %604 = icmp eq ptr %603, null
  br i1 %604, label %bucle_arc_release.exit226, label %do_release.i210

do_release.i210:                                  ; preds = %bucle_arc_release.exit209
  %hdr.i211 = getelementptr i8, ptr %603, i64 -16
  %rc.i212 = load i64, ptr %hdr.i211, align 4
  %rc1.i213 = add i64 %rc.i212, -1
  store i64 %rc1.i213, ptr %hdr.i211, align 4
  %605 = icmp eq i64 %rc1.i213, 0
  br i1 %605, label %do_free.i214, label %bucle_arc_release.exit226

do_free.i214:                                     ; preds = %do_release.i210
  %tidp.i215 = getelementptr i8, ptr %603, i64 -8
  %tid.i216 = load i32, ptr %tidp.i215, align 4
  %606 = add i32 %tid.i216, -1
  %607 = icmp ult i32 %606, 63
  br i1 %607, label %lookup_desc.i218, label %skip_dtor.i217

lookup_desc.i218:                                 ; preds = %do_free.i214
  %idx.i219 = zext nneg i32 %tid.i216 to i64
  %slot.i220 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i219
  %desc.i221 = load ptr, ptr %slot.i220, align 8
  %608 = icmp eq ptr %desc.i221, null
  br i1 %608, label %skip_dtor.i217, label %read_dtor.i222

read_dtor.i222:                                   ; preds = %lookup_desc.i218
  %dtorp.i223 = getelementptr inbounds nuw i8, ptr %desc.i221, i64 16
  %dtor.i224 = load ptr, ptr %dtorp.i223, align 8
  %609 = icmp eq ptr %dtor.i224, null
  br i1 %609, label %skip_dtor.i217, label %call_dtor.i225

call_dtor.i225:                                   ; preds = %read_dtor.i222
  tail call void %dtor.i224(ptr nonnull %603)
  br label %skip_dtor.i217

skip_dtor.i217:                                   ; preds = %call_dtor.i225, %read_dtor.i222, %lookup_desc.i218, %do_free.i214
  tail call void @free(ptr %hdr.i211)
  br label %bucle_arc_release.exit226

bucle_arc_release.exit226:                        ; preds = %bucle_arc_release.exit209, %do_release.i210, %skip_dtor.i217
  %610 = load ptr, ptr @integers, align 8
  %611 = icmp eq ptr %610, null
  br i1 %611, label %bucle_arc_release.exit243, label %do_release.i227

do_release.i227:                                  ; preds = %bucle_arc_release.exit226
  %hdr.i228 = getelementptr i8, ptr %610, i64 -16
  %rc.i229 = load i64, ptr %hdr.i228, align 4
  %rc1.i230 = add i64 %rc.i229, -1
  store i64 %rc1.i230, ptr %hdr.i228, align 4
  %612 = icmp eq i64 %rc1.i230, 0
  br i1 %612, label %do_free.i231, label %bucle_arc_release.exit243

do_free.i231:                                     ; preds = %do_release.i227
  %tidp.i232 = getelementptr i8, ptr %610, i64 -8
  %tid.i233 = load i32, ptr %tidp.i232, align 4
  %613 = add i32 %tid.i233, -1
  %614 = icmp ult i32 %613, 63
  br i1 %614, label %lookup_desc.i235, label %skip_dtor.i234

lookup_desc.i235:                                 ; preds = %do_free.i231
  %idx.i236 = zext nneg i32 %tid.i233 to i64
  %slot.i237 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i236
  %desc.i238 = load ptr, ptr %slot.i237, align 8
  %615 = icmp eq ptr %desc.i238, null
  br i1 %615, label %skip_dtor.i234, label %read_dtor.i239

read_dtor.i239:                                   ; preds = %lookup_desc.i235
  %dtorp.i240 = getelementptr inbounds nuw i8, ptr %desc.i238, i64 16
  %dtor.i241 = load ptr, ptr %dtorp.i240, align 8
  %616 = icmp eq ptr %dtor.i241, null
  br i1 %616, label %skip_dtor.i234, label %call_dtor.i242

call_dtor.i242:                                   ; preds = %read_dtor.i239
  tail call void %dtor.i241(ptr nonnull %610)
  br label %skip_dtor.i234

skip_dtor.i234:                                   ; preds = %call_dtor.i242, %read_dtor.i239, %lookup_desc.i235, %do_free.i231
  tail call void @free(ptr %hdr.i228)
  br label %bucle_arc_release.exit243

bucle_arc_release.exit243:                        ; preds = %bucle_arc_release.exit226, %do_release.i227, %skip_dtor.i234
  %617 = load ptr, ptr @from_integers, align 8
  %618 = icmp eq ptr %617, null
  br i1 %618, label %bucle_arc_release.exit260, label %do_release.i244

do_release.i244:                                  ; preds = %bucle_arc_release.exit243
  %hdr.i245 = getelementptr i8, ptr %617, i64 -16
  %rc.i246 = load i64, ptr %hdr.i245, align 4
  %rc1.i247 = add i64 %rc.i246, -1
  store i64 %rc1.i247, ptr %hdr.i245, align 4
  %619 = icmp eq i64 %rc1.i247, 0
  br i1 %619, label %do_free.i248, label %bucle_arc_release.exit260

do_free.i248:                                     ; preds = %do_release.i244
  %tidp.i249 = getelementptr i8, ptr %617, i64 -8
  %tid.i250 = load i32, ptr %tidp.i249, align 4
  %620 = add i32 %tid.i250, -1
  %621 = icmp ult i32 %620, 63
  br i1 %621, label %lookup_desc.i252, label %skip_dtor.i251

lookup_desc.i252:                                 ; preds = %do_free.i248
  %idx.i253 = zext nneg i32 %tid.i250 to i64
  %slot.i254 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i253
  %desc.i255 = load ptr, ptr %slot.i254, align 8
  %622 = icmp eq ptr %desc.i255, null
  br i1 %622, label %skip_dtor.i251, label %read_dtor.i256

read_dtor.i256:                                   ; preds = %lookup_desc.i252
  %dtorp.i257 = getelementptr inbounds nuw i8, ptr %desc.i255, i64 16
  %dtor.i258 = load ptr, ptr %dtorp.i257, align 8
  %623 = icmp eq ptr %dtor.i258, null
  br i1 %623, label %skip_dtor.i251, label %call_dtor.i259

call_dtor.i259:                                   ; preds = %read_dtor.i256
  tail call void %dtor.i258(ptr nonnull %617)
  br label %skip_dtor.i251

skip_dtor.i251:                                   ; preds = %call_dtor.i259, %read_dtor.i256, %lookup_desc.i252, %do_free.i248
  tail call void @free(ptr %hdr.i245)
  br label %bucle_arc_release.exit260

bucle_arc_release.exit260:                        ; preds = %bucle_arc_release.exit243, %do_release.i244, %skip_dtor.i251
  %624 = load ptr, ptr @reals, align 8
  %625 = icmp eq ptr %624, null
  br i1 %625, label %bucle_arc_release.exit277, label %do_release.i261

do_release.i261:                                  ; preds = %bucle_arc_release.exit260
  %hdr.i262 = getelementptr i8, ptr %624, i64 -16
  %rc.i263 = load i64, ptr %hdr.i262, align 4
  %rc1.i264 = add i64 %rc.i263, -1
  store i64 %rc1.i264, ptr %hdr.i262, align 4
  %626 = icmp eq i64 %rc1.i264, 0
  br i1 %626, label %do_free.i265, label %bucle_arc_release.exit277

do_free.i265:                                     ; preds = %do_release.i261
  %tidp.i266 = getelementptr i8, ptr %624, i64 -8
  %tid.i267 = load i32, ptr %tidp.i266, align 4
  %627 = add i32 %tid.i267, -1
  %628 = icmp ult i32 %627, 63
  br i1 %628, label %lookup_desc.i269, label %skip_dtor.i268

lookup_desc.i269:                                 ; preds = %do_free.i265
  %idx.i270 = zext nneg i32 %tid.i267 to i64
  %slot.i271 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i270
  %desc.i272 = load ptr, ptr %slot.i271, align 8
  %629 = icmp eq ptr %desc.i272, null
  br i1 %629, label %skip_dtor.i268, label %read_dtor.i273

read_dtor.i273:                                   ; preds = %lookup_desc.i269
  %dtorp.i274 = getelementptr inbounds nuw i8, ptr %desc.i272, i64 16
  %dtor.i275 = load ptr, ptr %dtorp.i274, align 8
  %630 = icmp eq ptr %dtor.i275, null
  br i1 %630, label %skip_dtor.i268, label %call_dtor.i276

call_dtor.i276:                                   ; preds = %read_dtor.i273
  tail call void %dtor.i275(ptr nonnull %624)
  br label %skip_dtor.i268

skip_dtor.i268:                                   ; preds = %call_dtor.i276, %read_dtor.i273, %lookup_desc.i269, %do_free.i265
  tail call void @free(ptr %hdr.i262)
  br label %bucle_arc_release.exit277

bucle_arc_release.exit277:                        ; preds = %bucle_arc_release.exit260, %do_release.i261, %skip_dtor.i268
  %631 = load ptr, ptr @from_reals, align 8
  %632 = icmp eq ptr %631, null
  br i1 %632, label %bucle_arc_release.exit294, label %do_release.i278

do_release.i278:                                  ; preds = %bucle_arc_release.exit277
  %hdr.i279 = getelementptr i8, ptr %631, i64 -16
  %rc.i280 = load i64, ptr %hdr.i279, align 4
  %rc1.i281 = add i64 %rc.i280, -1
  store i64 %rc1.i281, ptr %hdr.i279, align 4
  %633 = icmp eq i64 %rc1.i281, 0
  br i1 %633, label %do_free.i282, label %bucle_arc_release.exit294

do_free.i282:                                     ; preds = %do_release.i278
  %tidp.i283 = getelementptr i8, ptr %631, i64 -8
  %tid.i284 = load i32, ptr %tidp.i283, align 4
  %634 = add i32 %tid.i284, -1
  %635 = icmp ult i32 %634, 63
  br i1 %635, label %lookup_desc.i286, label %skip_dtor.i285

lookup_desc.i286:                                 ; preds = %do_free.i282
  %idx.i287 = zext nneg i32 %tid.i284 to i64
  %slot.i288 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i287
  %desc.i289 = load ptr, ptr %slot.i288, align 8
  %636 = icmp eq ptr %desc.i289, null
  br i1 %636, label %skip_dtor.i285, label %read_dtor.i290

read_dtor.i290:                                   ; preds = %lookup_desc.i286
  %dtorp.i291 = getelementptr inbounds nuw i8, ptr %desc.i289, i64 16
  %dtor.i292 = load ptr, ptr %dtorp.i291, align 8
  %637 = icmp eq ptr %dtor.i292, null
  br i1 %637, label %skip_dtor.i285, label %call_dtor.i293

call_dtor.i293:                                   ; preds = %read_dtor.i290
  tail call void %dtor.i292(ptr nonnull %631)
  br label %skip_dtor.i285

skip_dtor.i285:                                   ; preds = %call_dtor.i293, %read_dtor.i290, %lookup_desc.i286, %do_free.i282
  tail call void @free(ptr %hdr.i279)
  br label %bucle_arc_release.exit294

bucle_arc_release.exit294:                        ; preds = %bucle_arc_release.exit277, %do_release.i278, %skip_dtor.i285
  ret i64 0
}

; Function Attrs: nofree nounwind
define void @write_newline() local_unnamed_addr #0 {
entry:
  %putchar = tail call i32 @putchar(i32 10)
  ret void
}

define void @bucle_arc_release(ptr %0) local_unnamed_addr {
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
  tail call void @free(ptr %hdr)
  br label %exit

exit:                                             ; preds = %skip_dtor, %do_release, %entry
  ret void
}

; Function Attrs: nofree nounwind
declare dso_local noundef i32 @printf(ptr noundef readonly captures(none), ...) local_unnamed_addr #1

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_i64_noeol(i64 noundef %0) local_unnamed_addr #2 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.120, i64 noundef %0) #25
  ret void
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_f64_noeol(double noundef %0) local_unnamed_addr #2 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %0) #25
  ret void
}

; Function Attrs: nofree noreturn
declare dso_local void @exit(i32 noundef) local_unnamed_addr #3

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @buchar_linalg_extent_error(ptr noundef %0, ptr noundef %1, i64 noundef %2, i64 noundef %3) local_unnamed_addr #4 {
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.131, ptr noundef nonnull @.str.2.116) #25
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.131, ptr noundef %0) #25
  %7 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.131, ptr noundef nonnull @.str.17) #25
  %8 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.131, ptr noundef %1) #25
  %9 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.131, ptr noundef nonnull @.str.18) #25
  %10 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.120, i64 noundef %3) #25
  %11 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.131, ptr noundef nonnull @.str.19) #25
  %12 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.120, i64 noundef %2) #25
  %putchar = tail call i32 @putchar(i32 10)
  tail call void @exit(i32 noundef 1) #26
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @buchar_sparse_index_error(i64 noundef %0, i64 noundef %1) local_unnamed_addr #4 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.131, ptr noundef nonnull @.str.30) #25
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.120, i64 noundef %0) #25
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.131, ptr noundef nonnull @.str.31) #25
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.120, i64 noundef %1) #25
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str)
  tail call void @exit(i32 noundef 1) #26
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @buchar_sparse_absent_error(i64 noundef %0, i64 noundef %1) local_unnamed_addr #4 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.131, ptr noundef nonnull @.str.33) #25
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.120, i64 noundef %0) #25
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.131, ptr noundef nonnull @.str.31) #25
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.120, i64 noundef %1) #25
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.149)
  tail call void @exit(i32 noundef 1) #26
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @buchar_sparse_coord_error() local_unnamed_addr #4 {
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.150)
  tail call void @exit(i32 noundef 1) #26
  unreachable
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_complex_noeol(double noundef %0, double noundef %1) local_unnamed_addr #2 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %0) #25
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %1) #25
  %putchar = tail call i32 @putchar(i32 105)
  ret void
}

; Function Attrs: nounwind uwtable
define internal void @buchar_dynarray_arc_destructor(ptr noundef readonly captures(none) %0) #5 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %3 = load ptr, ptr %2, align 8, !tbaa !47
  %4 = load ptr, ptr %0, align 8, !tbaa !43
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %6 = load i64, ptr %5, align 8, !tbaa !48
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %8 = load i64, ptr %7, align 8, !tbaa !44
  %.not.i = icmp ne ptr %3, null
  %9 = icmp sgt i64 %6, 0
  %or.cond.i = and i1 %.not.i, %9
  br i1 %or.cond.i, label %body.i, label %buchar_arc_elems_release_n.exit

body.i:                                           ; preds = %1, %body.i
  %j1.i = phi i64 [ %11, %body.i ], [ 0, %1 ]
  %10 = mul i64 %j1.i, %8
  %slot.i = getelementptr i8, ptr %4, i64 %10
  tail call void %3(i64 2, ptr %slot.i) #25
  %11 = add nuw nsw i64 %j1.i, 1
  %exitcond.not.i = icmp eq i64 %11, %6
  br i1 %exitcond.not.i, label %buchar_arc_elems_release_n.exit.loopexit, label %body.i

buchar_arc_elems_release_n.exit.loopexit:         ; preds = %body.i
  %.pre = load ptr, ptr %0, align 8, !tbaa !43
  br label %buchar_arc_elems_release_n.exit

buchar_arc_elems_release_n.exit:                  ; preds = %buchar_arc_elems_release_n.exit.loopexit, %1
  %12 = phi ptr [ %.pre, %buchar_arc_elems_release_n.exit.loopexit ], [ %4, %1 ]
  tail call void @free(ptr noundef %12)
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %14 = load ptr, ptr %13, align 8, !tbaa !41
  tail call void @free(ptr noundef %14)
  ret void
}

; Function Attrs: mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite)
declare dso_local void @free(ptr allocptr noundef captures(none)) local_unnamed_addr #6

; Function Attrs: nofree nounwind
define dso_local range(i32 0, 64) i32 @bucle_arc_register_type(ptr noundef %0) local_unnamed_addr #1 {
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
define dso_local nonnull ptr @buchar_dynarray_new(i64 noundef %0, i64 noundef %1) local_unnamed_addr #7 {
  %3 = load i32, ptr @kBucharDynArrayTypeId, align 4, !tbaa !15
  %4 = icmp eq i32 %3, 0
  %count.i4.pre = load i32, ptr @bucle_arc_count, align 4
  br i1 %4, label %5, label %9

5:                                                ; preds = %2
  %6 = icmp ugt i32 %count.i4.pre, 63
  br i1 %6, label %registry_full.i, label %bucle_arc_register_type.exit

registry_full.i:                                  ; preds = %5
  %7 = sext i32 %count.i4.pre to i64
  tail call void @bucle_rt_extent_error(ptr nonnull @.bucle_arc_site, i64 %7)
  unreachable

bucle_arc_register_type.exit:                     ; preds = %5
  %idx.i = zext nneg i32 %count.i4.pre to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  store ptr @kBucharDynArrayDesc, ptr %slot.i, align 8
  %8 = add nuw nsw i32 %count.i4.pre, 1
  store i32 %8, ptr @bucle_arc_count, align 4
  store i32 %count.i4.pre, ptr @kBucharDynArrayTypeId, align 4, !tbaa !15
  br label %9

9:                                                ; preds = %2, %bucle_arc_register_type.exit
  %count.i4 = phi i32 [ %count.i4.pre, %2 ], [ %8, %bucle_arc_register_type.exit ]
  %10 = phi i32 [ %3, %2 ], [ %count.i4.pre, %bucle_arc_register_type.exit ]
  %11 = icmp eq i32 %10, 0
  %12 = icmp uge i32 %10, %count.i4
  %13 = or i1 %11, %12
  br i1 %13, label %bucle_arc_alloc.exit.thread, label %lookup.i

lookup.i:                                         ; preds = %9
  %idx.i5 = sext i32 %10 to i64
  %slot.i6 = getelementptr inbounds ptr, ptr @bucle_arc_registry, i64 %idx.i5
  %desc.i = load ptr, ptr %slot.i6, align 8
  %14 = icmp eq ptr %desc.i, null
  br i1 %14, label %bucle_arc_alloc.exit.thread, label %alloc.i

alloc.i:                                          ; preds = %lookup.i
  %szp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 8
  %psize.i = load i64, ptr %szp.i, align 4
  %total.i = add i64 %psize.i, 16
  %hdr.i = tail call ptr @malloc(i64 %total.i)
  %15 = icmp eq ptr %hdr.i, null
  br i1 %15, label %bucle_arc_alloc.exit.thread, label %bucle_arc_alloc.exit

bucle_arc_alloc.exit:                             ; preds = %alloc.i
  store i64 1, ptr %hdr.i, align 4
  %16 = getelementptr inbounds nuw i8, ptr %hdr.i, i64 8
  store i32 %10, ptr %16, align 4
  %17 = getelementptr inbounds nuw i8, ptr %hdr.i, i64 12
  store i32 0, ptr %17, align 4
  %payload.i = getelementptr i8, ptr %hdr.i, i64 16
  %18 = icmp eq ptr %payload.i, null
  br i1 %18, label %bucle_arc_alloc.exit.thread, label %19

bucle_arc_alloc.exit.thread:                      ; preds = %9, %lookup.i, %alloc.i, %bucle_arc_alloc.exit
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.46) #25
  unreachable

19:                                               ; preds = %bucle_arc_alloc.exit
  store ptr null, ptr %payload.i, align 8, !tbaa !43
  %20 = icmp slt i64 %0, 0
  br i1 %20, label %21, label %22

21:                                               ; preds = %19
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.46, i64 noundef %0) #25
  unreachable

22:                                               ; preds = %19
  %23 = icmp samesign ugt i64 %0, 2305843009213693951
  br i1 %23, label %24, label %25

24:                                               ; preds = %22
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.46, i64 noundef %0) #25
  unreachable

25:                                               ; preds = %22
  %26 = tail call i64 @llvm.umax.i64(i64 %0, i64 1)
  %27 = tail call ptr @calloc(i64 noundef %26, i64 noundef 8) #27
  %28 = icmp eq ptr %27, null
  br i1 %28, label %29, label %30

29:                                               ; preds = %25
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.46) #25
  unreachable

30:                                               ; preds = %25
  %31 = getelementptr i8, ptr %hdr.i, i64 24
  store ptr %27, ptr %31, align 8, !tbaa !41
  %32 = getelementptr i8, ptr %hdr.i, i64 32
  store i64 %0, ptr %32, align 8, !tbaa !49
  %33 = getelementptr i8, ptr %hdr.i, i64 40
  store i64 0, ptr %33, align 8, !tbaa !48
  %34 = getelementptr i8, ptr %hdr.i, i64 48
  store i64 %1, ptr %34, align 8, !tbaa !44
  %35 = getelementptr i8, ptr %hdr.i, i64 56
  store ptr null, ptr %35, align 8, !tbaa !47
  ret ptr %payload.i
}

; Function Attrs: mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, target_mem0: none, target_mem1: none)
define dso_local noalias noundef ptr @bucle_arc_alloc(i32 noundef %0) local_unnamed_addr #8 {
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
  %hdr = tail call ptr @malloc(i64 %total)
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
declare i64 @llvm.umax.i64(i64, i64) #9

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @calloc(i64 noundef, i64 noundef) local_unnamed_addr #10

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(write, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @buchar_dynarray_set_extent(ptr noundef readonly captures(none) %0, i64 noundef %1, i64 noundef %2) local_unnamed_addr #11 {
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %5 = load ptr, ptr %4, align 8, !tbaa !41
  %6 = getelementptr inbounds i64, ptr %5, i64 %1
  store i64 %2, ptr %6, align 8, !tbaa !29
  ret void
}

; Function Attrs: nounwind uwtable
define dso_local void @buchar_dynarray_commit(ptr noundef captures(none) %0) local_unnamed_addr #12 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load i64, ptr %2, align 8, !tbaa !49
  %4 = icmp sgt i64 %3, 0
  br i1 %4, label %5, label %.loopexit

5:                                                ; preds = %1
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %7 = load ptr, ptr %6, align 8, !tbaa !41
  %8 = and i64 %3, 7
  %9 = icmp samesign ult i64 %3, 8
  br i1 %9, label %43, label %10

10:                                               ; preds = %5
  %11 = and i64 %3, 9223372036854775800
  br label %12

12:                                               ; preds = %12, %10
  %13 = phi i64 [ 0, %10 ], [ %39, %12 ]
  %14 = phi i64 [ 1, %10 ], [ %38, %12 ]
  %15 = getelementptr inbounds nuw i64, ptr %7, i64 %13
  %16 = load i64, ptr %15, align 8, !tbaa !29
  %17 = mul i64 %16, %14
  %18 = getelementptr inbounds nuw i8, ptr %15, i64 8
  %19 = load i64, ptr %18, align 8, !tbaa !29
  %20 = mul i64 %17, %19
  %21 = getelementptr inbounds nuw i8, ptr %15, i64 16
  %22 = load i64, ptr %21, align 8, !tbaa !29
  %23 = mul i64 %20, %22
  %24 = getelementptr inbounds nuw i8, ptr %15, i64 24
  %25 = load i64, ptr %24, align 8, !tbaa !29
  %26 = mul i64 %23, %25
  %27 = getelementptr inbounds nuw i8, ptr %15, i64 32
  %28 = load i64, ptr %27, align 8, !tbaa !29
  %29 = mul i64 %26, %28
  %30 = getelementptr inbounds nuw i8, ptr %15, i64 40
  %31 = load i64, ptr %30, align 8, !tbaa !29
  %32 = mul i64 %29, %31
  %33 = getelementptr inbounds nuw i8, ptr %15, i64 48
  %34 = load i64, ptr %33, align 8, !tbaa !29
  %35 = mul i64 %32, %34
  %36 = getelementptr inbounds nuw i8, ptr %15, i64 56
  %37 = load i64, ptr %36, align 8, !tbaa !29
  %38 = mul i64 %35, %37
  %39 = add nuw nsw i64 %13, 8
  %40 = icmp eq i64 %39, %11
  br i1 %40, label %41, label %12, !llvm.loop !50

41:                                               ; preds = %12
  %42 = icmp eq i64 %8, 0
  br i1 %42, label %.loopexit, label %43

43:                                               ; preds = %41, %5
  %44 = phi i64 [ 0, %5 ], [ %11, %41 ]
  %45 = phi i64 [ 1, %5 ], [ %38, %41 ]
  %46 = icmp ne i64 %8, 0
  tail call void @llvm.assume(i1 %46)
  br label %47

47:                                               ; preds = %47, %43
  %48 = phi i64 [ %44, %43 ], [ %54, %47 ]
  %49 = phi i64 [ %45, %43 ], [ %53, %47 ]
  %50 = phi i64 [ 0, %43 ], [ %55, %47 ]
  %51 = getelementptr inbounds nuw i64, ptr %7, i64 %48
  %52 = load i64, ptr %51, align 8, !tbaa !29
  %53 = mul i64 %52, %49
  %54 = add nuw nsw i64 %48, 1
  %55 = add nuw nsw i64 %50, 1
  %56 = icmp eq i64 %55, %8
  br i1 %56, label %.loopexit, label %47, !llvm.loop !51

.loopexit:                                        ; preds = %47, %41, %1
  %57 = phi i64 [ 1, %1 ], [ %38, %41 ], [ %53, %47 ]
  %58 = load ptr, ptr %0, align 8, !tbaa !43
  tail call void @free(ptr noundef %58)
  %59 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %60 = load i64, ptr %59, align 8, !tbaa !44
  %61 = icmp slt i64 %57, 0
  br i1 %61, label %62, label %63

62:                                               ; preds = %.loopexit
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.46, i64 noundef %57) #25
  unreachable

63:                                               ; preds = %.loopexit
  %64 = icmp eq i64 %60, 0
  br i1 %64, label %69, label %65

65:                                               ; preds = %63
  %66 = tail call { i64, i1 } @llvm.umul.with.overflow.i64(i64 %60, i64 %57)
  %67 = extractvalue { i64, i1 } %66, 1
  br i1 %67, label %68, label %69

68:                                               ; preds = %65
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.46, i64 noundef %57) #25
  unreachable

69:                                               ; preds = %65, %63
  %70 = tail call i64 @llvm.umax.i64(i64 %57, i64 1)
  %71 = tail call i64 @llvm.umax.i64(i64 %60, i64 1)
  %72 = tail call ptr @calloc(i64 noundef %70, i64 noundef %71) #27
  %73 = icmp eq ptr %72, null
  br i1 %73, label %74, label %75

74:                                               ; preds = %69
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.46) #25
  unreachable

75:                                               ; preds = %69
  store ptr %72, ptr %0, align 8, !tbaa !43
  %76 = getelementptr inbounds nuw i8, ptr %0, i64 24
  store i64 %57, ptr %76, align 8, !tbaa !48
  ret void
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write)
declare void @llvm.assume(i1 noundef) #13

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare { i64, i1 } @llvm.umul.with.overflow.i64(i64, i64) #9

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local i64 @buchar_dynarray_dimension(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #14 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %4 = load ptr, ptr %3, align 8, !tbaa !41
  %5 = getelementptr inbounds i64, ptr %4, i64 %1
  %6 = load i64, ptr %5, align 8, !tbaa !29
  ret i64 %6
}

; Function Attrs: mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @realloc(ptr allocptr noundef captures(none), i64 noundef) local_unnamed_addr #15

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #16

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr writeonly captures(none), i8, i64, i1 immarg) #17

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local ptr @buchar_dynarray_flat_addr(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #18 {
  %3 = load ptr, ptr %0, align 8, !tbaa !43
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %5 = load i64, ptr %4, align 8, !tbaa !44
  %6 = mul i64 %5, %1
  %7 = getelementptr inbounds i8, ptr %3, i64 %6
  ret ptr %7
}

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @malloc(i64 noundef) local_unnamed_addr #19

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare dso_local i32 @memcmp(ptr noundef captures(none), ptr noundef captures(none), i64 noundef) local_unnamed_addr #20

; Function Attrs: mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define internal void @buchar_sparsearray_arc_destructor(ptr noundef readonly captures(none) %0) #21 {
  %2 = load ptr, ptr %0, align 8, !tbaa !53
  tail call void @free(ptr noundef %2)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %4 = load ptr, ptr %3, align 8, !tbaa !54
  tail call void @free(ptr noundef %4)
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %6 = load ptr, ptr %5, align 8, !tbaa !24
  tail call void @free(ptr noundef %6)
  ret void
}

; Function Attrs: mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define internal void @buchar_sparsematrix_arc_destructor(ptr noundef readonly captures(none) %0) #21 {
  %2 = load ptr, ptr %0, align 8, !tbaa !36
  tail call void @free(ptr noundef %2)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %4 = load ptr, ptr %3, align 8, !tbaa !37
  tail call void @free(ptr noundef %4)
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %6 = load ptr, ptr %5, align 8, !tbaa !40
  tail call void @free(ptr noundef %6)
  ret void
}

; Function Attrs: nofree nounwind uwtable
define dso_local nonnull ptr @buchar_sparsearray_new(i64 noundef %0, i64 noundef %1) local_unnamed_addr #7 {
  %3 = load i32, ptr @kBucharSparseArrayTypeId, align 4, !tbaa !15
  %4 = icmp eq i32 %3, 0
  %count.i4.pre = load i32, ptr @bucle_arc_count, align 4
  br i1 %4, label %5, label %9

5:                                                ; preds = %2
  %6 = icmp ugt i32 %count.i4.pre, 63
  br i1 %6, label %registry_full.i, label %bucle_arc_register_type.exit

registry_full.i:                                  ; preds = %5
  %7 = sext i32 %count.i4.pre to i64
  tail call void @bucle_rt_extent_error(ptr nonnull @.bucle_arc_site, i64 %7)
  unreachable

bucle_arc_register_type.exit:                     ; preds = %5
  %idx.i = zext nneg i32 %count.i4.pre to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  store ptr @kBucharSparseArrayDesc, ptr %slot.i, align 8
  %8 = add nuw nsw i32 %count.i4.pre, 1
  store i32 %8, ptr @bucle_arc_count, align 4
  store i32 %count.i4.pre, ptr @kBucharSparseArrayTypeId, align 4, !tbaa !15
  br label %9

9:                                                ; preds = %2, %bucle_arc_register_type.exit
  %count.i4 = phi i32 [ %count.i4.pre, %2 ], [ %8, %bucle_arc_register_type.exit ]
  %10 = phi i32 [ %3, %2 ], [ %count.i4.pre, %bucle_arc_register_type.exit ]
  %11 = icmp eq i32 %10, 0
  %12 = icmp uge i32 %10, %count.i4
  %13 = or i1 %11, %12
  br i1 %13, label %bucle_arc_alloc.exit.thread, label %lookup.i

lookup.i:                                         ; preds = %9
  %idx.i5 = sext i32 %10 to i64
  %slot.i6 = getelementptr inbounds ptr, ptr @bucle_arc_registry, i64 %idx.i5
  %desc.i = load ptr, ptr %slot.i6, align 8
  %14 = icmp eq ptr %desc.i, null
  br i1 %14, label %bucle_arc_alloc.exit.thread, label %alloc.i

alloc.i:                                          ; preds = %lookup.i
  %szp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 8
  %psize.i = load i64, ptr %szp.i, align 4
  %total.i = add i64 %psize.i, 16
  %hdr.i = tail call ptr @malloc(i64 %total.i)
  %15 = icmp eq ptr %hdr.i, null
  br i1 %15, label %bucle_arc_alloc.exit.thread, label %bucle_arc_alloc.exit

bucle_arc_alloc.exit:                             ; preds = %alloc.i
  store i64 1, ptr %hdr.i, align 4
  %16 = getelementptr inbounds nuw i8, ptr %hdr.i, i64 8
  store i32 %10, ptr %16, align 4
  %17 = getelementptr inbounds nuw i8, ptr %hdr.i, i64 12
  store i32 0, ptr %17, align 4
  %payload.i = getelementptr i8, ptr %hdr.i, i64 16
  %18 = icmp eq ptr %payload.i, null
  br i1 %18, label %bucle_arc_alloc.exit.thread, label %19

bucle_arc_alloc.exit.thread:                      ; preds = %9, %lookup.i, %alloc.i, %bucle_arc_alloc.exit
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.82) #25
  unreachable

19:                                               ; preds = %bucle_arc_alloc.exit
  %20 = icmp slt i64 %0, 0
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %payload.i, i8 0, i64 16, i1 false)
  br i1 %20, label %21, label %22

21:                                               ; preds = %19
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.82, i64 noundef %0) #25
  unreachable

22:                                               ; preds = %19
  %23 = icmp samesign ugt i64 %0, 2305843009213693951
  br i1 %23, label %24, label %25

24:                                               ; preds = %22
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.82, i64 noundef %0) #25
  unreachable

25:                                               ; preds = %22
  %26 = tail call i64 @llvm.umax.i64(i64 %0, i64 1)
  %27 = tail call ptr @calloc(i64 noundef %26, i64 noundef 8) #27
  %28 = icmp eq ptr %27, null
  br i1 %28, label %29, label %30

29:                                               ; preds = %25
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.82) #25
  unreachable

30:                                               ; preds = %25
  %31 = getelementptr i8, ptr %hdr.i, i64 32
  store ptr %27, ptr %31, align 8, !tbaa !24
  %32 = getelementptr i8, ptr %hdr.i, i64 40
  store i64 %0, ptr %32, align 8, !tbaa !55
  %33 = getelementptr i8, ptr %hdr.i, i64 48
  %34 = getelementptr i8, ptr %hdr.i, i64 64
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %33, i8 0, i64 16, i1 false)
  store i64 %1, ptr %34, align 8, !tbaa !56
  ret ptr %payload.i
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(write, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @buchar_sparsearray_set_extent(ptr noundef readonly captures(none) %0, i64 noundef %1, i64 noundef %2) local_unnamed_addr #11 {
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %5 = load ptr, ptr %4, align 8, !tbaa !24
  %6 = getelementptr inbounds i64, ptr %5, i64 %1
  store i64 %2, ptr %6, align 8, !tbaa !29
  ret void
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i64 @buchar_sparsearray_nnz(ptr noundef readonly captures(none) %0) local_unnamed_addr #18 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %3 = load i64, ptr %2, align 8, !tbaa !30
  ret i64 %3
}

; Function Attrs: nounwind uwtable
define dso_local void @buchar_sparsearray_add(ptr noundef captures(none) %0, ptr noundef readonly captures(none) %1, ptr noundef readonly captures(none) %2) local_unnamed_addr #12 {
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %5 = load i64, ptr %4, align 8, !tbaa !55
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %7 = load i64, ptr %6, align 8, !tbaa !30
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %9 = load i64, ptr %8, align 8, !tbaa !56
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %11 = load i64, ptr %10, align 8, !tbaa !57
  %12 = icmp ult i64 %7, %11
  br i1 %12, label %48, label %13

13:                                               ; preds = %3
  %14 = icmp eq i64 %11, 0
  %15 = shl i64 %11, 1
  %16 = select i1 %14, i64 8, i64 %15
  %17 = load ptr, ptr %0, align 8, !tbaa !53
  %18 = mul i64 %16, %5
  %19 = icmp slt i64 %18, 0
  br i1 %19, label %20, label %21

20:                                               ; preds = %13
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.1.83, i64 noundef %18) #25
  unreachable

21:                                               ; preds = %13
  %22 = icmp samesign ugt i64 %18, 2305843009213693951
  br i1 %22, label %23, label %24

23:                                               ; preds = %21
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.1.83, i64 noundef %18) #25
  unreachable

24:                                               ; preds = %21
  %25 = shl nuw i64 %18, 3
  %26 = tail call i64 @llvm.umax.i64(i64 %25, i64 1)
  %27 = tail call ptr @realloc(ptr noundef %17, i64 noundef %26) #28
  %28 = icmp eq ptr %27, null
  br i1 %28, label %29, label %30

29:                                               ; preds = %24
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.1.83) #25
  unreachable

30:                                               ; preds = %24
  store ptr %27, ptr %0, align 8, !tbaa !53
  %31 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %32 = load ptr, ptr %31, align 8, !tbaa !54
  %33 = icmp slt i64 %16, 0
  br i1 %33, label %34, label %35

34:                                               ; preds = %30
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.1.83, i64 noundef %16) #25
  unreachable

35:                                               ; preds = %30
  %36 = icmp eq i64 %9, 0
  br i1 %36, label %41, label %37

37:                                               ; preds = %35
  %38 = tail call { i64, i1 } @llvm.umul.with.overflow.i64(i64 %9, i64 %16)
  %39 = extractvalue { i64, i1 } %38, 1
  br i1 %39, label %40, label %41

40:                                               ; preds = %37
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.1.83, i64 noundef %16) #25
  unreachable

41:                                               ; preds = %35, %37
  %42 = mul i64 %16, %9
  %43 = tail call i64 @llvm.umax.i64(i64 %42, i64 1)
  %44 = tail call ptr @realloc(ptr noundef %32, i64 noundef %43) #28
  %45 = icmp eq ptr %44, null
  br i1 %45, label %46, label %47

46:                                               ; preds = %41
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.1.83) #25
  unreachable

47:                                               ; preds = %41
  store ptr %44, ptr %31, align 8, !tbaa !54
  store i64 %16, ptr %10, align 8, !tbaa !57
  br label %48

48:                                               ; preds = %47, %3
  %49 = load ptr, ptr %0, align 8, !tbaa !53
  %50 = mul i64 %7, %5
  %51 = getelementptr inbounds i64, ptr %49, i64 %50
  %52 = shl i64 %5, 3
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %51, ptr align 1 %1, i64 %52, i1 false)
  %53 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %54 = load ptr, ptr %53, align 8, !tbaa !54
  %55 = mul i64 %9, %7
  %56 = getelementptr inbounds i8, ptr %54, i64 %55
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %56, ptr align 1 %2, i64 %9, i1 false)
  %57 = add i64 %7, 1
  store i64 %57, ptr %6, align 8, !tbaa !30
  ret void
}

; Function Attrs: nofree nounwind uwtable
define dso_local nonnull ptr @buchar_sparsearray_clone(ptr noundef readonly captures(none) %0) local_unnamed_addr #2 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %3 = load i64, ptr %2, align 8, !tbaa !55
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %5 = load i64, ptr %4, align 8, !tbaa !30
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %7 = load i64, ptr %6, align 8, !tbaa !56
  %8 = tail call ptr @buchar_sparsearray_new(i64 noundef %3, i64 noundef %7)
  %9 = getelementptr inbounds nuw i8, ptr %8, i64 16
  %10 = load ptr, ptr %9, align 8, !tbaa !24
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %12 = load ptr, ptr %11, align 8, !tbaa !24
  %13 = shl i64 %3, 3
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %10, ptr align 1 %12, i64 %13, i1 false)
  %14 = load ptr, ptr %0, align 8, !tbaa !53
  %15 = mul i64 %13, %5
  %16 = icmp eq i64 %15, 0
  br i1 %16, label %25, label %17

17:                                               ; preds = %1
  %18 = icmp slt i64 %15, 0
  br i1 %18, label %19, label %20

19:                                               ; preds = %17
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.7.89, i64 noundef range(i64 1, 0) %15) #25
  unreachable

20:                                               ; preds = %17
  %21 = tail call ptr @malloc(i64 noundef range(i64 1, 0) %15) #29
  %22 = icmp eq ptr %21, null
  br i1 %22, label %23, label %24

23:                                               ; preds = %20
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.7.89) #25
  unreachable

24:                                               ; preds = %20
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %21, ptr readonly align 1 %14, i64 %15, i1 false)
  br label %25

25:                                               ; preds = %1, %24
  %26 = phi ptr [ %21, %24 ], [ null, %1 ]
  store ptr %26, ptr %8, align 8, !tbaa !53
  %27 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %28 = load ptr, ptr %27, align 8, !tbaa !54
  %29 = mul i64 %7, %5
  %30 = icmp eq i64 %29, 0
  br i1 %30, label %39, label %31

31:                                               ; preds = %25
  %32 = icmp slt i64 %29, 0
  br i1 %32, label %33, label %34

33:                                               ; preds = %31
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.7.89, i64 noundef range(i64 1, 0) %29) #25
  unreachable

34:                                               ; preds = %31
  %35 = tail call ptr @malloc(i64 noundef range(i64 1, 0) %29) #29
  %36 = icmp eq ptr %35, null
  br i1 %36, label %37, label %38

37:                                               ; preds = %34
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.7.89) #25
  unreachable

38:                                               ; preds = %34
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %35, ptr readonly align 1 %28, i64 %29, i1 false)
  br label %39

39:                                               ; preds = %25, %38
  %40 = phi ptr [ %35, %38 ], [ null, %25 ]
  %41 = getelementptr inbounds nuw i8, ptr %8, i64 8
  store ptr %40, ptr %41, align 8, !tbaa !54
  %42 = getelementptr inbounds nuw i8, ptr %8, i64 32
  store i64 %5, ptr %42, align 8, !tbaa !30
  %43 = getelementptr inbounds nuw i8, ptr %8, i64 40
  store i64 %5, ptr %43, align 8, !tbaa !57
  ret ptr %8
}

; Function Attrs: nofree nounwind uwtable
define internal fastcc nonnull ptr @buchar_sparsematrix_new(i64 noundef %0, i64 noundef %1, i64 noundef %2) unnamed_addr #7 {
  %4 = load i32, ptr @kBucharSparseMatrixTypeId, align 4, !tbaa !15
  %5 = icmp eq i32 %4, 0
  %count.i4.pre = load i32, ptr @bucle_arc_count, align 4
  br i1 %5, label %6, label %10

6:                                                ; preds = %3
  %7 = icmp ugt i32 %count.i4.pre, 63
  br i1 %7, label %registry_full.i, label %bucle_arc_register_type.exit

registry_full.i:                                  ; preds = %6
  %8 = sext i32 %count.i4.pre to i64
  tail call void @bucle_rt_extent_error(ptr nonnull @.bucle_arc_site, i64 %8)
  unreachable

bucle_arc_register_type.exit:                     ; preds = %6
  %idx.i = zext nneg i32 %count.i4.pre to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  store ptr @kBucharSparseMatrixDesc, ptr %slot.i, align 8
  %9 = add nuw nsw i32 %count.i4.pre, 1
  store i32 %9, ptr @bucle_arc_count, align 4
  store i32 %count.i4.pre, ptr @kBucharSparseMatrixTypeId, align 4, !tbaa !15
  br label %10

10:                                               ; preds = %3, %bucle_arc_register_type.exit
  %count.i4 = phi i32 [ %count.i4.pre, %3 ], [ %9, %bucle_arc_register_type.exit ]
  %11 = phi i32 [ %4, %3 ], [ %count.i4.pre, %bucle_arc_register_type.exit ]
  %12 = icmp eq i32 %11, 0
  %13 = icmp uge i32 %11, %count.i4
  %14 = or i1 %12, %13
  br i1 %14, label %bucle_arc_alloc.exit.thread, label %lookup.i

lookup.i:                                         ; preds = %10
  %idx.i5 = sext i32 %11 to i64
  %slot.i6 = getelementptr inbounds ptr, ptr @bucle_arc_registry, i64 %idx.i5
  %desc.i = load ptr, ptr %slot.i6, align 8
  %15 = icmp eq ptr %desc.i, null
  br i1 %15, label %bucle_arc_alloc.exit.thread, label %alloc.i

alloc.i:                                          ; preds = %lookup.i
  %szp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 8
  %psize.i = load i64, ptr %szp.i, align 4
  %total.i = add i64 %psize.i, 16
  %hdr.i = tail call ptr @malloc(i64 %total.i)
  %16 = icmp eq ptr %hdr.i, null
  br i1 %16, label %bucle_arc_alloc.exit.thread, label %bucle_arc_alloc.exit

bucle_arc_alloc.exit:                             ; preds = %alloc.i
  store i64 1, ptr %hdr.i, align 4
  %17 = getelementptr inbounds nuw i8, ptr %hdr.i, i64 8
  store i32 %11, ptr %17, align 4
  %18 = getelementptr inbounds nuw i8, ptr %hdr.i, i64 12
  store i32 0, ptr %18, align 4
  %payload.i = getelementptr i8, ptr %hdr.i, i64 16
  %19 = icmp eq ptr %payload.i, null
  br i1 %19, label %bucle_arc_alloc.exit.thread, label %20

bucle_arc_alloc.exit.thread:                      ; preds = %10, %lookup.i, %alloc.i, %bucle_arc_alloc.exit
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.84) #25
  unreachable

20:                                               ; preds = %bucle_arc_alloc.exit
  %21 = add i64 %0, 1
  %22 = icmp slt i64 %21, 0
  br i1 %22, label %23, label %24

23:                                               ; preds = %20
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.84, i64 noundef %21) #25
  unreachable

24:                                               ; preds = %20
  %25 = icmp samesign ugt i64 %21, 2305843009213693951
  br i1 %25, label %26, label %27

26:                                               ; preds = %24
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.84, i64 noundef %21) #25
  unreachable

27:                                               ; preds = %24
  %28 = tail call i64 @llvm.umax.i64(i64 %21, i64 1)
  %29 = tail call ptr @calloc(i64 noundef %28, i64 noundef 8) #27
  %30 = icmp eq ptr %29, null
  br i1 %30, label %31, label %32

31:                                               ; preds = %27
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.84) #25
  unreachable

32:                                               ; preds = %27
  store ptr %29, ptr %payload.i, align 8, !tbaa !36
  %33 = getelementptr i8, ptr %hdr.i, i64 24
  %34 = getelementptr i8, ptr %hdr.i, i64 40
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %33, i8 0, i64 16, i1 false)
  store i64 %0, ptr %34, align 8, !tbaa !34
  %35 = getelementptr i8, ptr %hdr.i, i64 48
  store i64 %1, ptr %35, align 8, !tbaa !35
  %36 = getelementptr i8, ptr %hdr.i, i64 56
  store i64 0, ptr %36, align 8, !tbaa !31
  %37 = getelementptr i8, ptr %hdr.i, i64 64
  store i64 %2, ptr %37, align 8, !tbaa !33
  ret ptr %payload.i
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i64 @buchar_sparsematrix_nnz(ptr noundef readonly captures(none) %0) local_unnamed_addr #18 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %3 = load i64, ptr %2, align 8, !tbaa !31
  ret i64 %3
}

; Function Attrs: nofree nounwind uwtable
define dso_local noundef nonnull ptr @buchar_sparsematrix_clone(ptr noundef readonly captures(none) %0) local_unnamed_addr #2 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %3 = load i64, ptr %2, align 8, !tbaa !34
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %5 = load i64, ptr %4, align 8, !tbaa !31
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %7 = load i64, ptr %6, align 8, !tbaa !33
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %9 = load i64, ptr %8, align 8, !tbaa !35
  %10 = tail call fastcc ptr @buchar_sparsematrix_new(i64 noundef %3, i64 noundef %9, i64 noundef %7)
  %11 = load ptr, ptr %10, align 8, !tbaa !36
  %12 = load ptr, ptr %0, align 8, !tbaa !36
  %13 = shl i64 %3, 3
  %14 = add i64 %13, 8
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %11, ptr align 1 %12, i64 %14, i1 false)
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %16 = load ptr, ptr %15, align 8, !tbaa !37
  %17 = shl i64 %5, 3
  %18 = icmp eq i64 %17, 0
  br i1 %18, label %27, label %19

19:                                               ; preds = %1
  %20 = icmp slt i64 %17, 0
  br i1 %20, label %21, label %22

21:                                               ; preds = %19
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.7.89, i64 noundef range(i64 1, 0) %17) #25
  unreachable

22:                                               ; preds = %19
  %23 = tail call ptr @malloc(i64 noundef range(i64 1, 0) %17) #29
  %24 = icmp eq ptr %23, null
  br i1 %24, label %25, label %26

25:                                               ; preds = %22
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.7.89) #25
  unreachable

26:                                               ; preds = %22
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %23, ptr readonly align 1 %16, i64 %17, i1 false)
  br label %27

27:                                               ; preds = %1, %26
  %28 = phi ptr [ %23, %26 ], [ null, %1 ]
  %29 = getelementptr inbounds nuw i8, ptr %10, i64 8
  store ptr %28, ptr %29, align 8, !tbaa !37
  %30 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %31 = load ptr, ptr %30, align 8, !tbaa !40
  %32 = mul i64 %7, %5
  %33 = icmp eq i64 %32, 0
  br i1 %33, label %42, label %34

34:                                               ; preds = %27
  %35 = icmp slt i64 %32, 0
  br i1 %35, label %36, label %37

36:                                               ; preds = %34
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.7.89, i64 noundef range(i64 1, 0) %32) #25
  unreachable

37:                                               ; preds = %34
  %38 = tail call ptr @malloc(i64 noundef range(i64 1, 0) %32) #29
  %39 = icmp eq ptr %38, null
  br i1 %39, label %40, label %41

40:                                               ; preds = %37
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.7.89) #25
  unreachable

41:                                               ; preds = %37
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %38, ptr readonly align 1 %31, i64 %32, i1 false)
  br label %42

42:                                               ; preds = %27, %41
  %43 = phi ptr [ %38, %41 ], [ null, %27 ]
  %44 = getelementptr inbounds nuw i8, ptr %10, i64 16
  store ptr %43, ptr %44, align 8, !tbaa !40
  %45 = getelementptr inbounds nuw i8, ptr %10, i64 40
  store i64 %5, ptr %45, align 8, !tbaa !31
  ret ptr %10
}

; Function Attrs: nounwind uwtable
define dso_local nonnull ptr @buchar_sparsematrix_finalize(ptr noundef readonly captures(none) %0, i64 noundef %1, i64 noundef %2, i64 noundef %3, i64 noundef %4) local_unnamed_addr #12 {
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %7 = load i64, ptr %6, align 8, !tbaa !56
  %8 = icmp eq i64 %4, 2
  %9 = select i1 %8, i64 16, i64 8
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %11 = load i64, ptr %10, align 8, !tbaa !30
  %12 = tail call fastcc ptr @buchar_sparsematrix_new(i64 noundef %1, i64 noundef %2, i64 noundef %9)
  %13 = icmp eq i64 %11, 0
  br i1 %13, label %324, label %14

14:                                               ; preds = %5
  %15 = load ptr, ptr %0, align 8, !tbaa !53
  %16 = load ptr, ptr %12, align 8, !tbaa !36
  %17 = icmp sgt i64 %11, 0
  br i1 %17, label %.preheader31, label %18

18:                                               ; preds = %14
  %19 = icmp sgt i64 %1, 0
  br i1 %19, label %.thread, label %.thread25

.thread:                                          ; preds = %39, %18
  %20 = load i64, ptr %16, align 8, !tbaa !29
  %21 = and i64 %1, 3
  %22 = icmp samesign ult i64 %1, 4
  br i1 %22, label %48, label %23

23:                                               ; preds = %.thread
  %24 = and i64 %1, 9223372036854775804
  br label %99

.preheader31:                                     ; preds = %14, %39
  %25 = phi i64 [ %44, %39 ], [ 0, %14 ]
  %26 = shl i64 %25, 4
  %27 = getelementptr inbounds i8, ptr %15, i64 %26
  %28 = load i64, ptr %27, align 8, !tbaa !29
  %29 = icmp slt i64 %28, 0
  br i1 %29, label %38, label %30

30:                                               ; preds = %.preheader31
  %31 = getelementptr i8, ptr %27, i64 8
  %32 = load i64, ptr %31, align 8, !tbaa !29
  %33 = icmp slt i64 %28, %1
  %34 = icmp sgt i64 %32, -1
  %35 = icmp slt i64 %32, %2
  %36 = and i1 %34, %35
  %37 = select i1 %33, i1 %36, i1 false
  br i1 %37, label %39, label %38

38:                                               ; preds = %30, %.preheader31
  tail call void @buchar_sparse_coord_error() #25
  unreachable

39:                                               ; preds = %30
  %40 = getelementptr i64, ptr %16, i64 %28
  %41 = getelementptr i8, ptr %40, i64 8
  %42 = load i64, ptr %41, align 8, !tbaa !29
  %43 = add i64 %42, 1
  store i64 %43, ptr %41, align 8, !tbaa !29
  %44 = add nuw nsw i64 %25, 1
  %45 = icmp eq i64 %44, %11
  br i1 %45, label %.thread, label %.preheader31, !llvm.loop !58

46:                                               ; preds = %99
  %47 = icmp eq i64 %21, 0
  br i1 %47, label %.loopexit30, label %48

48:                                               ; preds = %46, %.thread
  %49 = phi i64 [ %20, %.thread ], [ %115, %46 ]
  %50 = phi i64 [ 0, %.thread ], [ %24, %46 ]
  %51 = icmp ne i64 %21, 0
  tail call void @llvm.assume(i1 %51)
  br label %52

52:                                               ; preds = %52, %48
  %53 = phi i64 [ %59, %52 ], [ %49, %48 ]
  %54 = phi i64 [ %56, %52 ], [ %50, %48 ]
  %55 = phi i64 [ %60, %52 ], [ 0, %48 ]
  %56 = add nuw nsw i64 %54, 1
  %57 = getelementptr inbounds nuw i64, ptr %16, i64 %56
  %58 = load i64, ptr %57, align 8, !tbaa !29
  %59 = add i64 %58, %53
  store i64 %59, ptr %57, align 8, !tbaa !29
  %60 = add nuw nsw i64 %55, 1
  %61 = icmp eq i64 %60, %21
  br i1 %61, label %.loopexit30, label %52, !llvm.loop !59

.loopexit30:                                      ; preds = %52, %46
  %62 = icmp slt i64 %11, 0
  br i1 %62, label %.thread25, label %63

.thread25:                                        ; preds = %18, %.loopexit30
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.84, i64 noundef %11) #25
  unreachable

63:                                               ; preds = %.loopexit30
  %64 = icmp samesign ugt i64 %11, 2305843009213693951
  br i1 %64, label %65, label %66

65:                                               ; preds = %63
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.84, i64 noundef %11) #25
  unreachable

66:                                               ; preds = %63
  %67 = tail call ptr @calloc(i64 noundef %11, i64 noundef 8) #27
  %68 = icmp eq ptr %67, null
  br i1 %68, label %69, label %70

69:                                               ; preds = %66
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.84) #25
  unreachable

70:                                               ; preds = %66
  %71 = tail call { i64, i1 } @llvm.umul.with.overflow.i64(i64 range(i64 8, 17) %9, i64 %11)
  %72 = extractvalue { i64, i1 } %71, 1
  br i1 %72, label %73, label %74

73:                                               ; preds = %70
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.84, i64 noundef %11) #25
  unreachable

74:                                               ; preds = %70
  %75 = tail call ptr @calloc(i64 noundef %11, i64 noundef range(i64 8, 17) %9) #27
  %76 = icmp eq ptr %75, null
  br i1 %76, label %77, label %78

77:                                               ; preds = %74
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.84) #25
  unreachable

78:                                               ; preds = %74
  %79 = add nuw i64 %1, 1
  %80 = icmp slt i64 %79, 0
  br i1 %80, label %81, label %82

81:                                               ; preds = %78
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.84, i64 noundef %79) #25
  unreachable

82:                                               ; preds = %78
  %83 = icmp samesign ugt i64 %1, 2305843009213693950
  br i1 %83, label %84, label %85

84:                                               ; preds = %82
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.84, i64 noundef %79) #25
  unreachable

85:                                               ; preds = %82
  %86 = tail call ptr @calloc(i64 noundef %79, i64 noundef 8) #27
  %87 = icmp eq ptr %86, null
  br i1 %87, label %88, label %89

88:                                               ; preds = %85
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.84) #25
  unreachable

89:                                               ; preds = %85
  %90 = shl nuw i64 %79, 3
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(1) %86, ptr noundef nonnull align 1 dereferenceable(1) %16, i64 %90, i1 false)
  %91 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %92 = load ptr, ptr %91, align 8, !tbaa !54
  %93 = icmp eq i64 %3, 0
  %94 = icmp eq i64 %3, 2
  %95 = icmp eq i64 %4, 0
  %96 = icmp ne i64 %3, 2
  %97 = and i1 %96, %8
  %98 = select i1 %8, i64 4, i64 3
  br label %121

99:                                               ; preds = %99, %23
  %100 = phi i64 [ %20, %23 ], [ %115, %99 ]
  %101 = phi i64 [ 0, %23 ], [ %112, %99 ]
  %102 = getelementptr inbounds nuw i64, ptr %16, i64 %101
  %103 = getelementptr inbounds nuw i8, ptr %102, i64 8
  %104 = load i64, ptr %103, align 8, !tbaa !29
  %105 = add i64 %104, %100
  store i64 %105, ptr %103, align 8, !tbaa !29
  %106 = getelementptr inbounds nuw i8, ptr %102, i64 16
  %107 = load i64, ptr %106, align 8, !tbaa !29
  %108 = add i64 %107, %105
  store i64 %108, ptr %106, align 8, !tbaa !29
  %109 = getelementptr inbounds nuw i8, ptr %102, i64 24
  %110 = load i64, ptr %109, align 8, !tbaa !29
  %111 = add i64 %110, %108
  store i64 %111, ptr %109, align 8, !tbaa !29
  %112 = add nuw nsw i64 %101, 4
  %113 = getelementptr inbounds nuw i64, ptr %16, i64 %112
  %114 = load i64, ptr %113, align 8, !tbaa !29
  %115 = add i64 %114, %111
  store i64 %115, ptr %113, align 8, !tbaa !29
  %116 = icmp eq i64 %112, %24
  br i1 %116, label %46, label %99, !llvm.loop !60

117:                                              ; preds = %171
  %118 = tail call ptr @calloc(i64 noundef %79, i64 noundef 8) #27
  %119 = icmp eq ptr %118, null
  br i1 %119, label %120, label %.preheader69

120:                                              ; preds = %117
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.84) #25
  unreachable

121:                                              ; preds = %89, %171
  %122 = phi i64 [ 0, %89 ], [ %172, %171 ]
  %123 = shl i64 %122, 4
  %124 = getelementptr inbounds i8, ptr %15, i64 %123
  %125 = load i64, ptr %124, align 8, !tbaa !29
  %126 = getelementptr inbounds i64, ptr %86, i64 %125
  %127 = load i64, ptr %126, align 8, !tbaa !29
  %128 = add i64 %127, 1
  store i64 %128, ptr %126, align 8, !tbaa !29
  %129 = getelementptr i8, ptr %124, i64 8
  %130 = load i64, ptr %129, align 8, !tbaa !29
  %131 = getelementptr inbounds i64, ptr %67, i64 %127
  store i64 %130, ptr %131, align 8, !tbaa !29
  %132 = mul i64 %122, %7
  %133 = getelementptr inbounds i8, ptr %92, i64 %132
  br i1 %93, label %139, label %134

134:                                              ; preds = %121
  %135 = load double, ptr %133, align 1, !noalias !61
  br i1 %94, label %136, label %141

136:                                              ; preds = %134
  %137 = getelementptr inbounds nuw i8, ptr %133, i64 8
  %138 = load double, ptr %137, align 1, !noalias !61
  br label %141

139:                                              ; preds = %121
  %140 = load i64, ptr %133, align 1, !noalias !61
  br i1 %95, label %143, label %146

141:                                              ; preds = %136, %134
  %142 = phi double [ %138, %136 ], [ 0.000000e+00, %134 ]
  br i1 %97, label %151, label %155

143:                                              ; preds = %139
  %144 = shl i64 %127, 3
  %145 = getelementptr inbounds i8, ptr %75, i64 %144
  br label %158

146:                                              ; preds = %139
  %147 = sitofp i64 %140 to double
  br i1 %97, label %151, label %148

148:                                              ; preds = %146
  %149 = shl i64 %127, %98
  %150 = getelementptr inbounds i8, ptr %75, i64 %149
  br label %161

151:                                              ; preds = %146, %141
  %152 = phi double [ %147, %146 ], [ %135, %141 ]
  %153 = shl i64 %127, 4
  %154 = getelementptr inbounds i8, ptr %75, i64 %153
  store double %152, ptr %154, align 1
  br label %166

155:                                              ; preds = %141
  %156 = shl i64 %127, %98
  %157 = getelementptr inbounds i8, ptr %75, i64 %156
  br i1 %95, label %158, label %161

158:                                              ; preds = %143, %155
  %159 = phi ptr [ %145, %143 ], [ %157, %155 ]
  %160 = phi i64 [ %140, %143 ], [ 0, %155 ]
  store i64 %160, ptr %159, align 1
  br label %171

161:                                              ; preds = %148, %155
  %162 = phi ptr [ %150, %148 ], [ %157, %155 ]
  %163 = phi i64 [ %149, %148 ], [ %156, %155 ]
  %164 = phi double [ 0.000000e+00, %148 ], [ %142, %155 ]
  %165 = phi double [ %147, %148 ], [ %135, %155 ]
  store double %165, ptr %162, align 1
  br i1 %8, label %166, label %171

166:                                              ; preds = %151, %161
  %167 = phi double [ 0.000000e+00, %151 ], [ %164, %161 ]
  %168 = phi i64 [ %153, %151 ], [ %163, %161 ]
  %169 = getelementptr inbounds i8, ptr %75, i64 %168
  %170 = getelementptr inbounds nuw i8, ptr %169, i64 8
  store double %167, ptr %170, align 1
  br label %171

171:                                              ; preds = %158, %161, %166
  %172 = add nuw nsw i64 %122, 1
  %173 = icmp eq i64 %172, %11
  br i1 %173, label %117, label %121, !llvm.loop !64

.loopexit26:                                      ; preds = %320, %.loopexit28
  %174 = phi i64 [ %183, %.loopexit28 ], [ %321, %320 ]
  %175 = icmp eq i64 %184, %1
  br i1 %175, label %176, label %.preheader69, !llvm.loop !65

176:                                              ; preds = %.loopexit26
  %177 = getelementptr inbounds nuw i64, ptr %118, i64 %1
  store i64 %174, ptr %177, align 8, !tbaa !29
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(1) %16, ptr noundef nonnull align 1 dereferenceable(1) %118, i64 %90, i1 false)
  tail call void @free(ptr noundef %118)
  tail call void @free(ptr noundef %86)
  %178 = getelementptr inbounds nuw i8, ptr %12, i64 8
  store ptr %67, ptr %178, align 8, !tbaa !37
  %179 = getelementptr inbounds nuw i8, ptr %12, i64 16
  store ptr %75, ptr %179, align 8, !tbaa !40
  %180 = getelementptr inbounds nuw i8, ptr %12, i64 40
  store i64 %174, ptr %180, align 8, !tbaa !31
  br label %324

.preheader69:                                     ; preds = %117, %.loopexit26
  %181 = phi i64 [ %186, %.loopexit26 ], [ %20, %117 ]
  %182 = phi i64 [ %184, %.loopexit26 ], [ 0, %117 ]
  %183 = phi i64 [ %174, %.loopexit26 ], [ 0, %117 ]
  %184 = add nuw nsw i64 %182, 1
  %185 = getelementptr inbounds nuw i64, ptr %16, i64 %184
  %186 = load i64, ptr %185, align 8, !tbaa !29
  %187 = getelementptr inbounds nuw i64, ptr %118, i64 %182
  store i64 %183, ptr %187, align 8, !tbaa !29
  %188 = icmp slt i64 %181, %186
  br i1 %188, label %.preheader29, label %.loopexit28

.preheader29:                                     ; preds = %.preheader69, %.loopexit
  %189 = phi i64 [ %223, %.loopexit ], [ %181, %.preheader69 ]
  %190 = icmp sgt i64 %189, %181
  br i1 %190, label %191, label %.loopexit

191:                                              ; preds = %.preheader29
  %192 = getelementptr inbounds i64, ptr %67, i64 %189
  %193 = load i64, ptr %192, align 8, !tbaa !29
  br label %194

194:                                              ; preds = %191, %221
  %195 = phi i64 [ %196, %221 ], [ %189, %191 ]
  %196 = add nsw i64 %195, -1
  %197 = getelementptr inbounds i64, ptr %67, i64 %196
  %198 = load i64, ptr %197, align 8, !tbaa !29
  %199 = icmp slt i64 %193, %198
  br i1 %199, label %200, label %.loopexit

200:                                              ; preds = %194
  %201 = getelementptr inbounds i64, ptr %67, i64 %195
  store i64 %198, ptr %201, align 8, !tbaa !29
  store i64 %193, ptr %197, align 8, !tbaa !29
  %202 = shl i64 %195, %98
  %203 = getelementptr inbounds i8, ptr %75, i64 %202
  %204 = load i64, ptr %203, align 1, !noalias !66
  br i1 %95, label %206, label %205

205:                                              ; preds = %200
  br i1 %8, label %214, label %210

206:                                              ; preds = %200
  %207 = shl i64 %196, 3
  %208 = getelementptr inbounds i8, ptr %75, i64 %207
  %209 = load i64, ptr %208, align 1, !noalias !69
  store i64 %209, ptr %203, align 1
  store i64 %204, ptr %208, align 1
  br label %221

210:                                              ; preds = %205
  %211 = shl i64 %196, 3
  %212 = getelementptr inbounds i8, ptr %75, i64 %211
  %213 = load i64, ptr %212, align 1, !noalias !69
  store i64 %213, ptr %203, align 1
  store i64 %204, ptr %212, align 1
  br label %221

214:                                              ; preds = %205
  %215 = getelementptr inbounds nuw i8, ptr %203, i64 8
  %216 = load i64, ptr %215, align 1, !noalias !66
  %217 = shl i64 %196, 4
  %218 = getelementptr inbounds i8, ptr %75, i64 %217
  %219 = getelementptr inbounds nuw i8, ptr %218, i64 8
  %220 = load <2 x i64>, ptr %218, align 1, !noalias !69
  store <2 x i64> %220, ptr %203, align 1
  store i64 %204, ptr %218, align 1
  store i64 %216, ptr %219, align 1
  br label %221

221:                                              ; preds = %210, %206, %214
  %222 = icmp sgt i64 %196, %181
  br i1 %222, label %194, label %.loopexit, !llvm.loop !72

.loopexit:                                        ; preds = %194, %221, %.preheader29
  %223 = add nsw i64 %189, 1
  %224 = icmp eq i64 %223, %186
  br i1 %224, label %.preheader27, label %.preheader29, !llvm.loop !73

.loopexit28:                                      ; preds = %278, %.preheader69
  %225 = phi i64 [ %183, %.preheader69 ], [ %279, %278 ]
  %226 = icmp slt i64 %183, %225
  br i1 %226, label %.preheader, label %.loopexit26

.preheader27:                                     ; preds = %.loopexit, %278
  %227 = phi i64 [ %280, %278 ], [ %181, %.loopexit ]
  %228 = phi i64 [ %279, %278 ], [ %183, %.loopexit ]
  %229 = getelementptr inbounds i64, ptr %67, i64 %227
  %230 = load i64, ptr %229, align 8, !tbaa !29
  %231 = shl i64 %227, %98
  %232 = getelementptr inbounds i8, ptr %75, i64 %231
  br i1 %95, label %233, label %235

233:                                              ; preds = %.preheader27
  %234 = load i64, ptr %232, align 1, !noalias !74
  br label %240

235:                                              ; preds = %.preheader27
  %236 = load double, ptr %232, align 1, !noalias !74
  br i1 %8, label %237, label %240

237:                                              ; preds = %235
  %238 = getelementptr inbounds nuw i8, ptr %232, i64 8
  %239 = load double, ptr %238, align 1, !noalias !74
  br label %240

240:                                              ; preds = %233, %235, %237
  %241 = phi double [ 0.000000e+00, %233 ], [ %239, %237 ], [ 0.000000e+00, %235 ]
  %242 = phi double [ 0.000000e+00, %233 ], [ %236, %237 ], [ %236, %235 ]
  %243 = phi i64 [ %234, %233 ], [ 0, %237 ], [ 0, %235 ]
  %244 = icmp sgt i64 %228, %183
  br i1 %244, label %245, label %268

245:                                              ; preds = %240
  %246 = add nsw i64 %228, -1
  %247 = getelementptr inbounds i64, ptr %67, i64 %246
  %248 = load i64, ptr %247, align 8, !tbaa !29
  %249 = icmp eq i64 %248, %230
  br i1 %249, label %250, label %268

250:                                              ; preds = %245
  %251 = shl i64 %246, %98
  %252 = getelementptr inbounds i8, ptr %75, i64 %251
  br i1 %95, label %255, label %253

253:                                              ; preds = %250
  %254 = load double, ptr %252, align 1, !noalias !77
  br i1 %8, label %260, label %258

255:                                              ; preds = %250
  %256 = load i64, ptr %252, align 1, !noalias !77
  %257 = add i64 %256, %243
  store i64 %257, ptr %252, align 1
  br label %278

258:                                              ; preds = %253
  %259 = fadd double %242, %254
  store double %259, ptr %252, align 1
  br label %278

260:                                              ; preds = %253
  %261 = getelementptr inbounds nuw i8, ptr %252, i64 8
  %262 = load double, ptr %261, align 1, !noalias !77
  %263 = insertelement <2 x double> poison, double %242, i64 0
  %264 = insertelement <2 x double> %263, double %241, i64 1
  %265 = insertelement <2 x double> poison, double %254, i64 0
  %266 = insertelement <2 x double> %265, double %262, i64 1
  %267 = fadd <2 x double> %264, %266
  store <2 x double> %267, ptr %252, align 1
  br label %278

268:                                              ; preds = %245, %240
  %269 = getelementptr inbounds i64, ptr %67, i64 %228
  store i64 %230, ptr %269, align 8, !tbaa !29
  %270 = shl i64 %228, %98
  %271 = getelementptr inbounds i8, ptr %75, i64 %270
  br i1 %95, label %272, label %273

272:                                              ; preds = %268
  store i64 %243, ptr %271, align 1
  br label %276

273:                                              ; preds = %268
  store double %242, ptr %271, align 1
  br i1 %8, label %274, label %276

274:                                              ; preds = %273
  %275 = getelementptr inbounds nuw i8, ptr %271, i64 8
  store double %241, ptr %275, align 1
  br label %276

276:                                              ; preds = %272, %273, %274
  %277 = add i64 %228, 1
  br label %278

278:                                              ; preds = %260, %255, %258, %276
  %279 = phi i64 [ %277, %276 ], [ %228, %258 ], [ %228, %255 ], [ %228, %260 ]
  %280 = add nsw i64 %227, 1
  %281 = icmp eq i64 %280, %186
  br i1 %281, label %.loopexit28, label %.preheader27, !llvm.loop !80

.preheader:                                       ; preds = %.loopexit28, %320
  %282 = phi i64 [ %322, %320 ], [ %183, %.loopexit28 ]
  %283 = phi i64 [ %321, %320 ], [ %183, %.loopexit28 ]
  %284 = shl i64 %282, %98
  %285 = getelementptr inbounds i8, ptr %75, i64 %284
  br i1 %95, label %286, label %289

286:                                              ; preds = %.preheader
  %287 = load i64, ptr %285, align 1, !noalias !81
  %288 = icmp eq i64 %287, 0
  br i1 %288, label %320, label %299

289:                                              ; preds = %.preheader
  %290 = load double, ptr %285, align 1, !noalias !81
  br i1 %8, label %291, label %297

291:                                              ; preds = %289
  %292 = getelementptr inbounds nuw i8, ptr %285, i64 8
  %293 = load double, ptr %292, align 1, !noalias !81
  %294 = fcmp oeq double %290, 0.000000e+00
  %295 = fcmp oeq double %293, 0.000000e+00
  %296 = select i1 %294, i1 %295, i1 false
  br i1 %296, label %320, label %311

297:                                              ; preds = %289
  %298 = fcmp oeq double %290, 0.000000e+00
  br i1 %298, label %320, label %305

299:                                              ; preds = %286
  %300 = getelementptr inbounds i64, ptr %67, i64 %282
  %301 = load i64, ptr %300, align 8, !tbaa !29
  %302 = getelementptr inbounds i64, ptr %67, i64 %283
  store i64 %301, ptr %302, align 8, !tbaa !29
  %303 = shl i64 %283, 3
  %304 = getelementptr inbounds i8, ptr %75, i64 %303
  store i64 %287, ptr %304, align 1
  br label %318

305:                                              ; preds = %297
  %306 = getelementptr inbounds i64, ptr %67, i64 %282
  %307 = load i64, ptr %306, align 8, !tbaa !29
  %308 = getelementptr inbounds i64, ptr %67, i64 %283
  store i64 %307, ptr %308, align 8, !tbaa !29
  %309 = shl i64 %283, 3
  %310 = getelementptr inbounds i8, ptr %75, i64 %309
  store double %290, ptr %310, align 1
  br label %318

311:                                              ; preds = %291
  %312 = getelementptr inbounds i64, ptr %67, i64 %282
  %313 = load i64, ptr %312, align 8, !tbaa !29
  %314 = getelementptr inbounds i64, ptr %67, i64 %283
  store i64 %313, ptr %314, align 8, !tbaa !29
  %315 = shl i64 %283, 4
  %316 = getelementptr inbounds i8, ptr %75, i64 %315
  store double %290, ptr %316, align 1
  %317 = getelementptr inbounds nuw i8, ptr %316, i64 8
  store double %293, ptr %317, align 1
  br label %318

318:                                              ; preds = %305, %299, %311
  %319 = add i64 %283, 1
  br label %320

320:                                              ; preds = %291, %286, %297, %318
  %321 = phi i64 [ %319, %318 ], [ %283, %297 ], [ %283, %286 ], [ %283, %291 ]
  %322 = add nsw i64 %282, 1
  %323 = icmp eq i64 %322, %225
  br i1 %323, label %.loopexit26, label %.preheader, !llvm.loop !84

324:                                              ; preds = %5, %176
  ret ptr %12
}

; Function Attrs: nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local i64 @buchar_sparsematrix_entry_at(ptr noundef readonly captures(none) %0, i64 noundef %1, ptr noundef writeonly captures(none) %2, ptr noundef writeonly captures(none) %3) local_unnamed_addr #22 {
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %6 = load i64, ptr %5, align 8, !tbaa !34
  %7 = icmp sgt i64 %6, 0
  br i1 %7, label %8, label %.loopexit

8:                                                ; preds = %4
  %9 = load ptr, ptr %0, align 8, !tbaa !36
  br label %10

10:                                               ; preds = %8, %10
  %11 = phi i64 [ 0, %8 ], [ %21, %10 ]
  %12 = phi i64 [ %6, %8 ], [ %20, %10 ]
  %13 = sub i64 %12, %11
  %14 = sdiv i64 %13, 2
  %15 = add i64 %14, %11
  %16 = add i64 %15, 1
  %17 = getelementptr inbounds i64, ptr %9, i64 %16
  %18 = load i64, ptr %17, align 8, !tbaa !29
  %19 = icmp sgt i64 %18, %1
  %20 = select i1 %19, i64 %15, i64 %12
  %21 = select i1 %19, i64 %11, i64 %16
  %22 = icmp slt i64 %21, %20
  br i1 %22, label %10, label %.loopexit, !llvm.loop !46

.loopexit:                                        ; preds = %10, %4
  %23 = phi i64 [ 0, %4 ], [ %21, %10 ]
  store i64 %23, ptr %3, align 8, !tbaa !29
  %24 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %25 = load ptr, ptr %24, align 8, !tbaa !40
  %26 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %27 = load i64, ptr %26, align 8, !tbaa !33
  %28 = mul i64 %27, %1
  %29 = getelementptr inbounds i8, ptr %25, i64 %28
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %2, ptr align 1 %29, i64 %27, i1 false)
  %30 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %31 = load ptr, ptr %30, align 8, !tbaa !37
  %32 = getelementptr inbounds i64, ptr %31, i64 %1
  %33 = load i64, ptr %32, align 8, !tbaa !29
  ret i64 %33
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_sparsematrix_get(ptr noundef readonly captures(none) %0, i64 noundef %1, i64 noundef %2, ptr noundef writeonly captures(none) %3) local_unnamed_addr #2 {
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %6 = load i64, ptr %5, align 8, !tbaa !33
  %7 = icmp slt i64 %1, 0
  br i1 %7, label %18, label %8

8:                                                ; preds = %4
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %10 = load i64, ptr %9, align 8, !tbaa !34
  %11 = icmp sge i64 %1, %10
  %12 = icmp slt i64 %2, 0
  %13 = or i1 %12, %11
  br i1 %13, label %18, label %14

14:                                               ; preds = %8
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %16 = load i64, ptr %15, align 8, !tbaa !35
  %17 = icmp slt i64 %2, %16
  br i1 %17, label %19, label %18

18:                                               ; preds = %14, %8, %4
  tail call void @buchar_sparse_index_error(i64 noundef %1, i64 noundef %2) #25
  unreachable

19:                                               ; preds = %14
  %20 = load ptr, ptr %0, align 8, !tbaa !36
  %21 = getelementptr inbounds nuw i64, ptr %20, i64 %1
  %22 = load i64, ptr %21, align 8, !tbaa !29
  %23 = getelementptr i8, ptr %21, i64 8
  %24 = load i64, ptr %23, align 8, !tbaa !29
  %25 = getelementptr inbounds nuw i8, ptr %0, i64 8
  br label %26

26:                                               ; preds = %30, %19
  %27 = phi i64 [ %24, %19 ], [ %40, %30 ]
  %28 = phi i64 [ %22, %19 ], [ %41, %30 ]
  %29 = icmp slt i64 %28, %27
  br i1 %29, label %30, label %.loopexit

30:                                               ; preds = %26
  %31 = sub i64 %27, %28
  %32 = sdiv i64 %31, 2
  %33 = add i64 %32, %28
  %34 = load ptr, ptr %25, align 8, !tbaa !37
  %35 = getelementptr inbounds i64, ptr %34, i64 %33
  %36 = load i64, ptr %35, align 8, !tbaa !29
  %37 = icmp eq i64 %36, %2
  %38 = icmp slt i64 %36, %2
  %39 = add i64 %33, 1
  %40 = select i1 %38, i64 %27, i64 %33
  %41 = select i1 %38, i64 %39, i64 %28
  br i1 %37, label %42, label %26, !llvm.loop !38

42:                                               ; preds = %30
  %43 = icmp sgt i64 %33, -1
  br i1 %43, label %44, label %.loopexit

44:                                               ; preds = %42
  %45 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %46 = load ptr, ptr %45, align 8, !tbaa !40
  %47 = mul i64 %33, %6
  %48 = getelementptr inbounds i8, ptr %46, i64 %47
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %3, ptr align 1 %48, i64 %6, i1 false)
  br label %49

.loopexit:                                        ; preds = %26, %42
  tail call void @llvm.memset.p0.i64(ptr align 1 %3, i8 0, i64 %6, i1 false)
  br label %49

49:                                               ; preds = %.loopexit, %44
  ret void
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_sparsematrix_update(ptr noundef readonly captures(none) %0, i64 noundef %1, i64 noundef %2, ptr noundef readonly captures(none) %3) local_unnamed_addr #2 {
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %6 = load i64, ptr %5, align 8, !tbaa !33
  %7 = icmp slt i64 %1, 0
  br i1 %7, label %18, label %8

8:                                                ; preds = %4
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %10 = load i64, ptr %9, align 8, !tbaa !34
  %11 = icmp sge i64 %1, %10
  %12 = icmp slt i64 %2, 0
  %13 = or i1 %12, %11
  br i1 %13, label %18, label %14

14:                                               ; preds = %8
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %16 = load i64, ptr %15, align 8, !tbaa !35
  %17 = icmp slt i64 %2, %16
  br i1 %17, label %19, label %18

18:                                               ; preds = %14, %8, %4
  tail call void @buchar_sparse_index_error(i64 noundef %1, i64 noundef %2) #25
  unreachable

19:                                               ; preds = %14
  %20 = load ptr, ptr %0, align 8, !tbaa !36
  %21 = getelementptr inbounds nuw i64, ptr %20, i64 %1
  %22 = load i64, ptr %21, align 8, !tbaa !29
  %23 = getelementptr i8, ptr %21, i64 8
  %24 = load i64, ptr %23, align 8, !tbaa !29
  %25 = getelementptr inbounds nuw i8, ptr %0, i64 8
  br label %26

26:                                               ; preds = %30, %19
  %27 = phi i64 [ %24, %19 ], [ %40, %30 ]
  %28 = phi i64 [ %22, %19 ], [ %41, %30 ]
  %29 = icmp slt i64 %28, %27
  br i1 %29, label %30, label %.loopexit

30:                                               ; preds = %26
  %31 = sub i64 %27, %28
  %32 = sdiv i64 %31, 2
  %33 = add i64 %32, %28
  %34 = load ptr, ptr %25, align 8, !tbaa !37
  %35 = getelementptr inbounds i64, ptr %34, i64 %33
  %36 = load i64, ptr %35, align 8, !tbaa !29
  %37 = icmp eq i64 %36, %2
  %38 = icmp slt i64 %36, %2
  %39 = add i64 %33, 1
  %40 = select i1 %38, i64 %27, i64 %33
  %41 = select i1 %38, i64 %39, i64 %28
  br i1 %37, label %42, label %26, !llvm.loop !38

42:                                               ; preds = %30
  %43 = icmp slt i64 %33, 0
  br i1 %43, label %.loopexit, label %44

.loopexit:                                        ; preds = %26, %42
  tail call void @buchar_sparse_absent_error(i64 noundef %1, i64 noundef %2) #25
  unreachable

44:                                               ; preds = %42
  %45 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %46 = load ptr, ptr %45, align 8, !tbaa !40
  %47 = mul i64 %33, %6
  %48 = getelementptr inbounds i8, ptr %46, i64 %47
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %48, ptr align 1 %3, i64 %6, i1 false)
  ret void
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_sparsematrix_replace_values(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, i64 noundef %2, i64 noundef %3) local_unnamed_addr #2 {
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %6 = load i64, ptr %5, align 8, !tbaa !31
  %7 = icmp eq i64 %3, %6
  br i1 %7, label %9, label %8

8:                                                ; preds = %4
  tail call void @buchar_linalg_extent_error(ptr noundef nonnull @.str.5.87, ptr noundef nonnull @.str.6.88, i64 noundef %6, i64 noundef %3) #25
  unreachable

9:                                                ; preds = %4
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %11 = load i64, ptr %10, align 8, !tbaa !33
  %12 = icmp sgt i64 %3, 0
  br i1 %12, label %13, label %29

13:                                               ; preds = %9
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %15 = mul i64 %11, %2
  %16 = and i64 %3, 1
  %17 = icmp eq i64 %3, 1
  br i1 %17, label %22, label %18

18:                                               ; preds = %13
  %19 = and i64 %3, 9223372036854775806
  br label %30

20:                                               ; preds = %30
  %21 = icmp eq i64 %16, 0
  br i1 %21, label %29, label %22

22:                                               ; preds = %20, %13
  %23 = phi i64 [ 0, %13 ], [ %19, %20 ]
  %24 = load ptr, ptr %14, align 8, !tbaa !40
  %25 = mul i64 %23, %11
  %26 = getelementptr inbounds i8, ptr %24, i64 %25
  %27 = mul i64 %23, %15
  %28 = getelementptr inbounds i8, ptr %1, i64 %27
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %26, ptr align 1 %28, i64 %11, i1 false)
  br label %29

29:                                               ; preds = %22, %20, %9
  ret void

30:                                               ; preds = %30, %18
  %31 = phi i64 [ 0, %18 ], [ %43, %30 ]
  %32 = load ptr, ptr %14, align 8, !tbaa !40
  %33 = mul i64 %31, %11
  %34 = getelementptr inbounds i8, ptr %32, i64 %33
  %35 = mul i64 %31, %15
  %36 = getelementptr inbounds i8, ptr %1, i64 %35
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %34, ptr align 1 %36, i64 %11, i1 false)
  %37 = or disjoint i64 %31, 1
  %38 = load ptr, ptr %14, align 8, !tbaa !40
  %39 = mul i64 %37, %11
  %40 = getelementptr inbounds i8, ptr %38, i64 %39
  %41 = mul i64 %37, %15
  %42 = getelementptr inbounds i8, ptr %1, i64 %41
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %40, ptr align 1 %42, i64 %11, i1 false)
  %43 = add nuw i64 %31, 2
  %44 = icmp eq i64 %43, %19
  br i1 %44, label %20, label %30, !llvm.loop !45
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_out_of_memory(ptr noundef %0) local_unnamed_addr #4 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.131, ptr noundef nonnull @.str.114) #25
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.131, ptr noundef %0) #25
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.151)
  tail call void @exit(i32 noundef 1) #26
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_extent_error(ptr noundef %0, i64 noundef %1) local_unnamed_addr #4 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.131, ptr noundef nonnull @.str.2.116) #25
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.131, ptr noundef %0) #25
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.131, ptr noundef nonnull @.str.3.117) #25
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.120, i64 noundef %1) #25
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.152)
  tail call void @exit(i32 noundef 1) #26
  unreachable
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define ptr @bucle_arc_retain(ptr returned captures(address_is_null, ret: address, provenance) %0) local_unnamed_addr #23 {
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

; Function Attrs: mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define internal void @buchar_string_arc_destructor(ptr noundef readonly captures(none) %0) #21 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load ptr, ptr %2, align 8, !tbaa !85
  tail call void @free(ptr noundef %3)
  ret void
}

; Function Attrs: nofree nounwind uwtable
define dso_local noundef nonnull ptr @buchar_string_from_literal(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #7 {
  %3 = load i32, ptr @kBucharStringTypeId, align 4, !tbaa !15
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
  store ptr @kBucharStringDesc, ptr %slot.i.i, align 8
  %8 = add nuw nsw i32 %count.i4.pre.i, 1
  store i32 %8, ptr @bucle_arc_count, align 4
  store i32 %count.i4.pre.i, ptr @kBucharStringTypeId, align 4, !tbaa !15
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
  %hdr.i.i = tail call ptr @malloc(i64 %total.i.i)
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.125) #25
  unreachable

19:                                               ; preds = %bucle_arc_alloc.exit.i
  %20 = getelementptr i8, ptr %hdr.i.i, i64 24
  store i64 %1, ptr %20, align 8, !tbaa !88
  %21 = add i64 %1, 1
  %22 = icmp slt i64 %21, 0
  br i1 %22, label %23, label %24

23:                                               ; preds = %19
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.125, i64 noundef %21) #25
  unreachable

24:                                               ; preds = %19
  %25 = tail call i64 @llvm.umax.i64(i64 %21, i64 1)
  %26 = tail call ptr @malloc(i64 noundef %25) #29
  %27 = icmp eq ptr %26, null
  br i1 %27, label %28, label %buchar_string_alloc.exit

28:                                               ; preds = %24
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.125) #25
  unreachable

buchar_string_alloc.exit:                         ; preds = %24
  %29 = getelementptr i8, ptr %hdr.i.i, i64 32
  store ptr %26, ptr %29, align 8, !tbaa !85
  store i8 0, ptr %26, align 1, !tbaa !89
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %26, ptr align 1 %0, i64 %1, i1 false)
  %30 = getelementptr inbounds i8, ptr %26, i64 %1
  store i8 0, ptr %30, align 1, !tbaa !89
  store i64 %1, ptr %payload.i.i, align 8, !tbaa !90
  ret ptr %payload.i.i
}

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i64 0, 2) i64 @buchar_string_eq(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #24 {
  %3 = load i64, ptr %0, align 8, !tbaa !90
  %4 = load i64, ptr %1, align 8, !tbaa !90
  %5 = icmp eq i64 %3, %4
  br i1 %5, label %6, label %14

6:                                                ; preds = %2
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %8 = load ptr, ptr %7, align 8, !tbaa !85
  %9 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %10 = load ptr, ptr %9, align 8, !tbaa !85
  %11 = tail call i32 @memcmp(ptr noundef %8, ptr noundef %10, i64 noundef %3)
  %12 = icmp eq i32 %11, 0
  %13 = zext i1 %12 to i64
  br label %14

14:                                               ; preds = %2, %6
  %15 = phi i64 [ %13, %6 ], [ 0, %2 ]
  ret i64 %15
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_string_noeol(ptr noundef readonly captures(none) %0) local_unnamed_addr #2 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load ptr, ptr %2, align 8, !tbaa !85
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.131, ptr noundef %3) #25
  ret void
}

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i64 0, 2) i64 @buchar_variant_eq(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #24 {
  %3 = load i64, ptr %0, align 8, !tbaa !91
  %4 = load i64, ptr %1, align 8, !tbaa !91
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
  %9 = load i64, ptr %8, align 8, !tbaa !29
  %10 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %11 = load i64, ptr %10, align 8, !tbaa !29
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
  %33 = load i64, ptr %32, align 8, !tbaa !29
  %34 = inttoptr i64 %33 to ptr
  %35 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %36 = load i64, ptr %35, align 8, !tbaa !29
  %37 = inttoptr i64 %36 to ptr
  %38 = load i64, ptr %34, align 8, !tbaa !90
  %39 = load i64, ptr %37, align 8, !tbaa !90
  %40 = icmp eq i64 %38, %39
  br i1 %40, label %41, label %buchar_string_eq.exit

41:                                               ; preds = %31
  %42 = getelementptr inbounds nuw i8, ptr %34, i64 16
  %43 = load ptr, ptr %42, align 8, !tbaa !85
  %44 = getelementptr inbounds nuw i8, ptr %37, i64 16
  %45 = load ptr, ptr %44, align 8, !tbaa !85
  %46 = tail call i32 @memcmp(ptr noundef %43, ptr noundef %45, i64 noundef %38)
  %47 = icmp eq i32 %46, 0
  br label %buchar_string_eq.exit

buchar_string_eq.exit:                            ; preds = %41, %31, %6, %19, %25, %2, %13, %7
  %.shrunk = phi i1 [ false, %6 ], [ %30, %25 ], [ %12, %7 ], [ %18, %13 ], [ false, %2 ], [ false, %19 ], [ %47, %41 ], [ false, %31 ]
  %48 = zext i1 %.shrunk to i64
  ret i64 %48
}

; Function Attrs: nofree nounwind
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #0

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr noundef readonly captures(none)) local_unnamed_addr #0

attributes #0 = { nofree nounwind }
attributes #1 = { nofree nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #2 = { nofree nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #3 = { nofree noreturn "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #4 = { cold nofree noreturn nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #5 = { nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #6 = { mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #7 = { nofree nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #8 = { mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, target_mem0: none, target_mem1: none) "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #9 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #10 = { mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #11 = { mustprogress nofree norecurse nosync nounwind willreturn memory(write, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #12 = { nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #13 = { mustprogress nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write) }
attributes #14 = { mustprogress nofree norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #15 = { mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #16 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #17 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #18 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #19 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #20 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: read) "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #21 = { mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #22 = { nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #23 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) }
attributes #24 = { mustprogress nofree norecurse nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #25 = { nounwind }
attributes #26 = { cold noreturn nounwind }
attributes #27 = { allocsize(0,1) }
attributes #28 = { allocsize(1) }
attributes #29 = { allocsize(0) }

!llvm.dbg.cu = !{!0, !2, !4, !6, !8, !10, !12}
!llvm.ident = !{!14}
!llvm.errno.tbaa = !{!15}
!llvm.module.flags = !{!19, !20, !21, !22, !23}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "<repo>/languages/buchar/runtime/buchar_rt.c", directory: "<build>")
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "<repo>/languages/buchar/runtime/buchar_complex_rt.c", directory: "<build>")
!4 = distinct !DICompileUnit(language: DW_LANG_C11, file: !5, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!5 = !DIFile(filename: "<repo>/languages/buchar/runtime/buchar_collections_rt.c", directory: "<build>")
!6 = distinct !DICompileUnit(language: DW_LANG_C11, file: !7, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!7 = !DIFile(filename: "<repo>/languages/buchar/runtime/buchar_sparse_rt.c", directory: "<build>")
!8 = distinct !DICompileUnit(language: DW_LANG_C11, file: !9, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!9 = !DIFile(filename: "<repo>/src/compiler/backend/runtime/fragments/bucle_oom_rt.c", directory: "<build>")
!10 = distinct !DICompileUnit(language: DW_LANG_C11, file: !11, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!11 = !DIFile(filename: "<repo>/languages/buchar/runtime/buchar_string_rt.c", directory: "<build>")
!12 = distinct !DICompileUnit(language: DW_LANG_C11, file: !13, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!13 = !DIFile(filename: "<repo>/languages/buchar/runtime/buchar_variant_rt.c", directory: "<build>")
!14 = !{!"clang version 22.1.8"}
!15 = !{!16, !16, i64 0}
!16 = !{!"int", !17, i64 0}
!17 = !{!"omnipotent char", !18, i64 0}
!18 = !{!"Simple C/C++ TBAA"}
!19 = !{i32 2, !"Debug Info Version", i32 3}
!20 = !{i32 1, !"wchar_size", i32 2}
!21 = !{i32 8, !"PIC Level", i32 2}
!22 = !{i32 7, !"uwtable", i32 2}
!23 = !{i32 1, !"MaxTLSAlign", i32 65536}
!24 = !{!25, !26, i64 16}
!25 = !{!"BucharSparseArray", !26, i64 0, !27, i64 8, !26, i64 16, !28, i64 24, !28, i64 32, !28, i64 40, !28, i64 48}
!26 = !{!"p1 long long", !27, i64 0}
!27 = !{!"any pointer", !17, i64 0}
!28 = !{!"long long", !17, i64 0}
!29 = !{!28, !28, i64 0}
!30 = !{!25, !28, i64 32}
!31 = !{!32, !28, i64 40}
!32 = !{!"BucharSparseMatrix", !26, i64 0, !26, i64 8, !27, i64 16, !28, i64 24, !28, i64 32, !28, i64 40, !28, i64 48}
!33 = !{!32, !28, i64 48}
!34 = !{!32, !28, i64 24}
!35 = !{!32, !28, i64 32}
!36 = !{!32, !26, i64 0}
!37 = !{!32, !26, i64 8}
!38 = distinct !{!38, !39}
!39 = !{!"llvm.loop.mustprogress"}
!40 = !{!32, !27, i64 16}
!41 = !{!42, !26, i64 8}
!42 = !{!"BucharDynArray", !27, i64 0, !26, i64 8, !28, i64 16, !28, i64 24, !28, i64 32, !27, i64 40}
!43 = !{!42, !27, i64 0}
!44 = !{!42, !28, i64 32}
!45 = distinct !{!45, !39}
!46 = distinct !{!46, !39}
!47 = !{!42, !27, i64 40}
!48 = !{!42, !28, i64 24}
!49 = !{!42, !28, i64 16}
!50 = distinct !{!50, !39}
!51 = distinct !{!51, !52}
!52 = !{!"llvm.loop.unroll.disable"}
!53 = !{!25, !26, i64 0}
!54 = !{!25, !27, i64 8}
!55 = !{!25, !28, i64 24}
!56 = !{!25, !28, i64 48}
!57 = !{!25, !28, i64 40}
!58 = distinct !{!58, !39}
!59 = distinct !{!59, !52}
!60 = distinct !{!60, !39}
!61 = !{!62}
!62 = distinct !{!62, !63, !"value_at: argument 0"}
!63 = distinct !{!63, !"value_at"}
!64 = distinct !{!64, !39}
!65 = distinct !{!65, !39}
!66 = !{!67}
!67 = distinct !{!67, !68, !"value_at: argument 0"}
!68 = distinct !{!68, !"value_at"}
!69 = !{!70}
!70 = distinct !{!70, !71, !"value_at: argument 0"}
!71 = distinct !{!71, !"value_at"}
!72 = distinct !{!72, !39}
!73 = distinct !{!73, !39}
!74 = !{!75}
!75 = distinct !{!75, !76, !"value_at: argument 0"}
!76 = distinct !{!76, !"value_at"}
!77 = !{!78}
!78 = distinct !{!78, !79, !"value_at: argument 0"}
!79 = distinct !{!79, !"value_at"}
!80 = distinct !{!80, !39}
!81 = !{!82}
!82 = distinct !{!82, !83, !"value_at: argument 0"}
!83 = distinct !{!83, !"value_at"}
!84 = distinct !{!84, !39}
!85 = !{!86, !87, i64 16}
!86 = !{!"BucleString", !28, i64 0, !28, i64 8, !87, i64 16}
!87 = !{!"p1 omnipotent char", !27, i64 0}
!88 = !{!86, !28, i64 8}
!89 = !{!17, !17, i64 0}
!90 = !{!86, !28, i64 0}
!91 = !{!92, !28, i64 0}
!92 = !{!"BucharVariant", !28, i64 0, !17, i64 8}
