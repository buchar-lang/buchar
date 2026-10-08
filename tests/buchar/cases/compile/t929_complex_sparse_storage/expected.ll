; ModuleID = 'bucle-module'
source_filename = "bucle-module"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.BucleArcTypeDesc = type { ptr, i64, ptr, ptr, ptr, ptr }

$bucle_arc_registry = comdat any

$bucle_arc_count = comdat any

@__bucle.src.5.build = local_unnamed_addr global ptr null
@__bucle.src.10.build_copy = local_unnamed_addr global ptr null
@__bucle.src.12.matrix_value = local_unnamed_addr global ptr null
@__bucle.src.6.copied = local_unnamed_addr global ptr null
@__bucle.src.12.replacements = local_unnamed_addr global ptr null
@__bucle.src.8.integers = local_unnamed_addr global ptr null
@__bucle.src.13.from_integers = local_unnamed_addr global ptr null
@__bucle.src.5.reals = local_unnamed_addr global ptr null
@__bucle.src.10.from_reals = local_unnamed_addr global ptr null
@.str.17 = private unnamed_addr constant [3 x i8] c"' \00", align 1
@.str.18 = private unnamed_addr constant [9 x i8] c" length \00", align 1
@.str.19 = private unnamed_addr constant [37 x i8] c" does not match the required length \00", align 1
@.str.30 = private unnamed_addr constant [21 x i8] c"sparsematrix index [\00", align 1
@.str.31 = private unnamed_addr constant [3 x i8] c", \00", align 1
@.str.33 = private unnamed_addr constant [26 x i8] c"sparsematrix .update at [\00", align 1
@.str.1.41 = private unnamed_addr constant [3 x i8] c"%g\00", align 1
@.str.2.42 = private unnamed_addr constant [4 x i8] c"%+g\00", align 1
@kBucharDynArrayTypeId = internal unnamed_addr global i32 0, align 4
@kBucharDynArrayDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str.46, i64 40, ptr @buchar_dynarray_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str.46 = private unnamed_addr constant [9 x i8] c"dynarray\00", align 1
@kBucharSparseArrayTypeId = internal unnamed_addr global i32 0, align 4
@kBucharSparseArrayDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str.78, i64 56, ptr @buchar_sparsearray_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str.78 = private unnamed_addr constant [12 x i8] c"sparsearray\00", align 1
@.str.1.79 = private unnamed_addr constant [16 x i8] c"sparsearray.add\00", align 1
@kBucharSparseMatrixTypeId = internal unnamed_addr global i32 0, align 4
@kBucharSparseMatrixDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str.2.80, i64 56, ptr @buchar_sparsematrix_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str.2.80 = private unnamed_addr constant [13 x i8] c"sparsematrix\00", align 1
@.str.5.83 = private unnamed_addr constant [15 x i8] c"replace_values\00", align 1
@.str.6.84 = private unnamed_addr constant [7 x i8] c"values\00", align 1
@.str.7.85 = private unnamed_addr constant [7 x i8] c"sparse\00", align 1
@.str.110 = private unnamed_addr constant [34 x i8] c"runtime error: out of memory in '\00", align 1
@.str.2.112 = private unnamed_addr constant [17 x i8] c"runtime error: '\00", align 1
@.str.3.113 = private unnamed_addr constant [15 x i8] c"' cannot hold \00", align 1
@.str.6.116 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@kBucharStringTypeId = internal unnamed_addr global i32 0, align 4
@kBucharStringDesc = internal constant %struct.BucleArcTypeDesc { ptr @.str.121, i64 24, ptr @buchar_string_arc_destructor, ptr null, ptr null, ptr null }, align 8
@.str.121 = private unnamed_addr constant [7 x i8] c"string\00", align 1
@.str.13.134 = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@bucle_arc_registry = linkonce_odr local_unnamed_addr global [64 x ptr] zeroinitializer, comdat
@bucle_arc_count = linkonce_odr local_unnamed_addr global i32 1, comdat
@.bucle_arc_site = private unnamed_addr constant [18 x i8] c"ARC type registry\00", align 1
@str = private unnamed_addr constant [15 x i8] c"] out of range\00", align 1
@str.155 = private unnamed_addr constant [61 x i8] c"]: no stored entry there; a finalised matrix cannot gain one\00", align 1
@str.156 = private unnamed_addr constant [52 x i8] c"sparse coordinate outside the declared matrix shape\00", align 1
@str.157 = private unnamed_addr constant [2 x i8] c"'\00", align 1
@str.158 = private unnamed_addr constant [10 x i8] c" elements\00", align 1

; Function Attrs: uwtable
define noundef i64 @main() local_unnamed_addr #0 {
entry:
  store ptr null, ptr @__bucle.src.5.build, align 8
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
  store ptr null, ptr @__bucle.src.10.build_copy, align 8
  %10 = alloca [2 x i64], align 8
  %11 = alloca { double, double }, align 8
  store ptr null, ptr @__bucle.src.12.matrix_value, align 8
  %12 = alloca { double, double }, align 8
  %13 = alloca { double, double }, align 8
  %14 = alloca { double, double }, align 8
  %15 = alloca { double, double }, align 8
  %16 = alloca { double, double }, align 8
  store ptr null, ptr @__bucle.src.6.copied, align 8
  %17 = alloca { double, double }, align 8
  %18 = alloca { double, double }, align 8
  %19 = alloca { double, double }, align 8
  store ptr null, ptr @__bucle.src.12.replacements, align 8
  %20 = alloca i64, align 8
  %21 = alloca { double, double }, align 8
  store ptr null, ptr @__bucle.src.8.integers, align 8
  %22 = alloca [2 x i64], align 8
  %23 = alloca i64, align 8
  %24 = alloca [2 x i64], align 8
  %25 = alloca i64, align 8
  store ptr null, ptr @__bucle.src.13.from_integers, align 8
  %26 = alloca { double, double }, align 8
  store ptr null, ptr @__bucle.src.5.reals, align 8
  %27 = alloca [2 x i64], align 8
  %28 = alloca double, align 8
  store ptr null, ptr @__bucle.src.10.from_reals, align 8
  %29 = alloca { double, double }, align 8
  %30 = tail call ptr @buchar_sparsearray_new(i64 2, i64 16)
  %31 = getelementptr inbounds nuw i8, ptr %30, i64 16
  %32 = load ptr, ptr %31, align 8, !tbaa !24
  store i64 3, ptr %32, align 8, !tbaa !29
  %33 = getelementptr inbounds nuw i8, ptr %32, i64 8
  store i64 3, ptr %33, align 8, !tbaa !29
  store ptr %30, ptr @__bucle.src.5.build, align 8
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %0, i8 0, i64 16, i1 false)
  store double 1.000000e+00, ptr %1, align 8
  %.fca.1.insert56.fca.1.gep = getelementptr inbounds nuw i8, ptr %1, i64 8
  store double 0.000000e+00, ptr %.fca.1.insert56.fca.1.gep, align 8
  call void @buchar_sparsearray_add(ptr nonnull %30, ptr nonnull %0, ptr nonnull %1)
  %34 = load ptr, ptr @__bucle.src.5.build, align 8
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %2, i8 0, i64 16, i1 false)
  store double 2.000000e+00, ptr %3, align 8
  %.fca.1.insert52.fca.1.gep = getelementptr inbounds nuw i8, ptr %3, i64 8
  store double 3.000000e+00, ptr %.fca.1.insert52.fca.1.gep, align 8
  call void @buchar_sparsearray_add(ptr %34, ptr nonnull %2, ptr nonnull %3)
  %35 = load ptr, ptr @__bucle.src.5.build, align 8
  store i64 1, ptr %4, align 8
  %36 = getelementptr inbounds nuw i8, ptr %4, i64 8
  store i64 2, ptr %36, align 8
  store double 4.000000e+00, ptr %5, align 8
  %.fca.1.insert48.fca.1.gep = getelementptr inbounds nuw i8, ptr %5, i64 8
  store double 0.000000e+00, ptr %.fca.1.insert48.fca.1.gep, align 8
  call void @buchar_sparsearray_add(ptr %35, ptr nonnull %4, ptr nonnull %5)
  %37 = load ptr, ptr @__bucle.src.5.build, align 8
  store i64 2, ptr %6, align 8
  %38 = getelementptr inbounds nuw i8, ptr %6, i64 8
  store i64 1, ptr %38, align 8
  store double 5.000000e+00, ptr %7, align 8
  %.fca.1.insert44.fca.1.gep = getelementptr inbounds nuw i8, ptr %7, i64 8
  store double -2.000000e+00, ptr %.fca.1.insert44.fca.1.gep, align 8
  call void @buchar_sparsearray_add(ptr %37, ptr nonnull %6, ptr nonnull %7)
  %39 = load ptr, ptr @__bucle.src.5.build, align 8
  store i64 2, ptr %8, align 8
  %40 = getelementptr inbounds nuw i8, ptr %8, i64 8
  store i64 1, ptr %40, align 8
  store double -5.000000e+00, ptr %9, align 8
  %.fca.1.insert40.fca.1.gep = getelementptr inbounds nuw i8, ptr %9, i64 8
  store double 2.000000e+00, ptr %.fca.1.insert40.fca.1.gep, align 8
  call void @buchar_sparsearray_add(ptr %39, ptr nonnull %8, ptr nonnull %9)
  %41 = load ptr, ptr @__bucle.src.5.build, align 8
  %42 = tail call ptr @buchar_sparsearray_clone(ptr %41)
  store ptr %42, ptr @__bucle.src.10.build_copy, align 8
  store i64 2, ptr %10, align 8
  %43 = getelementptr inbounds nuw i8, ptr %10, i64 8
  store i64 2, ptr %43, align 8
  store double 6.000000e+00, ptr %11, align 8
  %.fca.1.insert36.fca.1.gep = getelementptr inbounds nuw i8, ptr %11, i64 8
  store double 7.000000e+00, ptr %.fca.1.insert36.fca.1.gep, align 8
  call void @buchar_sparsearray_add(ptr nonnull %42, ptr nonnull %10, ptr nonnull %11)
  %44 = load ptr, ptr @__bucle.src.5.build, align 8
  %45 = getelementptr inbounds nuw i8, ptr %44, i64 32
  %46 = load i64, ptr %45, align 8, !tbaa !30
  %47 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.116, i64 noundef %46) #27
  %putchar.i = tail call i32 @putchar(i32 10)
  %48 = load ptr, ptr @__bucle.src.10.build_copy, align 8
  %49 = getelementptr inbounds nuw i8, ptr %48, i64 32
  %50 = load i64, ptr %49, align 8, !tbaa !30
  %51 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.116, i64 noundef %50) #27
  %putchar.i119 = tail call i32 @putchar(i32 10)
  %52 = load ptr, ptr @__bucle.src.5.build, align 8
  %53 = getelementptr inbounds nuw i8, ptr %52, i64 32
  %54 = load i64, ptr %53, align 8, !tbaa !30
  %55 = tail call fastcc ptr @buchar_sparsematrix_new(i64 noundef 3, i64 noundef 3, i64 noundef 16)
  %56 = icmp eq i64 %54, 0
  br i1 %56, label %entry.buchar_sparsematrix_finalize.specialized.1.exit_crit_edge, label %57

entry.buchar_sparsematrix_finalize.specialized.1.exit_crit_edge: ; preds = %entry
  %.phi.trans.insert = getelementptr inbounds nuw i8, ptr %55, i64 40
  %.pre = load i64, ptr %.phi.trans.insert, align 8, !tbaa !31
  br label %buchar_sparsematrix_finalize.specialized.1.exit

57:                                               ; preds = %entry
  %58 = load ptr, ptr %52, align 8, !tbaa !33
  %59 = load ptr, ptr %55, align 8, !tbaa !34
  %60 = icmp sgt i64 %54, 0
  br i1 %60, label %.preheader6.i, label %.loopexit7.i

.preheader6.i:                                    ; preds = %57, %73
  %61 = phi i64 [ %78, %73 ], [ 0, %57 ]
  %62 = shl i64 %61, 4
  %63 = getelementptr inbounds i8, ptr %58, i64 %62
  %64 = load i64, ptr %63, align 8, !tbaa !29
  %65 = icmp slt i64 %64, 0
  br i1 %65, label %72, label %66

66:                                               ; preds = %.preheader6.i
  %67 = getelementptr i8, ptr %63, i64 8
  %68 = load i64, ptr %67, align 8, !tbaa !29
  %69 = icmp samesign ult i64 %64, 3
  %70 = icmp ult i64 %68, 3
  %71 = select i1 %69, i1 %70, i1 false
  br i1 %71, label %73, label %72

72:                                               ; preds = %66, %.preheader6.i
  tail call void @buchar_sparse_coord_error() #27
  unreachable

73:                                               ; preds = %66
  %74 = getelementptr i64, ptr %59, i64 %64
  %75 = getelementptr i8, ptr %74, i64 8
  %76 = load i64, ptr %75, align 8, !tbaa !29
  %77 = add i64 %76, 1
  store i64 %77, ptr %75, align 8, !tbaa !29
  %78 = add nuw nsw i64 %61, 1
  %79 = icmp eq i64 %78, %54
  br i1 %79, label %.loopexit7.i, label %.preheader6.i, !llvm.loop !35

.loopexit7.i:                                     ; preds = %73, %57
  %80 = load i64, ptr %59, align 8, !tbaa !29
  br label %81

81:                                               ; preds = %81, %.loopexit7.i
  %82 = phi i64 [ %87, %81 ], [ %80, %.loopexit7.i ]
  %83 = phi i64 [ %84, %81 ], [ 0, %.loopexit7.i ]
  %84 = add nuw nsw i64 %83, 1
  %85 = getelementptr inbounds nuw i64, ptr %59, i64 %84
  %86 = load i64, ptr %85, align 8, !tbaa !29
  %87 = add i64 %86, %82
  store i64 %87, ptr %85, align 8, !tbaa !29
  %88 = icmp eq i64 %84, 3
  br i1 %88, label %89, label %81, !llvm.loop !37

89:                                               ; preds = %81
  %90 = icmp slt i64 %54, 0
  br i1 %90, label %91, label %92

91:                                               ; preds = %89
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.80, i64 noundef %54) #27
  unreachable

92:                                               ; preds = %89
  %93 = icmp samesign ugt i64 %54, 2305843009213693951
  br i1 %93, label %94, label %95

94:                                               ; preds = %92
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.80, i64 noundef %54) #27
  unreachable

95:                                               ; preds = %92
  %96 = tail call ptr @calloc(i64 noundef %54, i64 noundef 8) #28
  %97 = icmp eq ptr %96, null
  br i1 %97, label %98, label %99

98:                                               ; preds = %95
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.80) #27
  unreachable

99:                                               ; preds = %95
  %100 = icmp samesign ugt i64 %54, 1152921504606846975
  br i1 %100, label %101, label %102

101:                                              ; preds = %99
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.80, i64 noundef %54) #27
  unreachable

102:                                              ; preds = %99
  %103 = tail call ptr @calloc(i64 noundef %54, i64 noundef 16) #28
  %104 = icmp eq ptr %103, null
  br i1 %104, label %105, label %106

105:                                              ; preds = %102
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.80) #27
  unreachable

106:                                              ; preds = %102
  %107 = tail call dereferenceable_or_null(32) ptr @calloc(i64 noundef 4, i64 noundef 8) #28
  %108 = icmp eq ptr %107, null
  br i1 %108, label %109, label %110

109:                                              ; preds = %106
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.80) #27
  unreachable

110:                                              ; preds = %106
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(32) %107, ptr noundef nonnull align 1 dereferenceable(32) %59, i64 32, i1 false)
  %111 = getelementptr inbounds nuw i8, ptr %52, i64 8
  %112 = load ptr, ptr %111, align 8, !tbaa !39
  br label %117

113:                                              ; preds = %117
  %114 = tail call dereferenceable_or_null(32) ptr @calloc(i64 noundef 4, i64 noundef 8) #28
  %115 = icmp eq ptr %114, null
  br i1 %115, label %116, label %.preheader5.i

116:                                              ; preds = %113
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.80) #27
  unreachable

117:                                              ; preds = %117, %110
  %118 = phi i64 [ 0, %110 ], [ %135, %117 ]
  %119 = shl i64 %118, 4
  %120 = getelementptr inbounds i8, ptr %58, i64 %119
  %121 = load i64, ptr %120, align 8, !tbaa !29
  %122 = getelementptr inbounds i64, ptr %107, i64 %121
  %123 = load i64, ptr %122, align 8, !tbaa !29
  %124 = add i64 %123, 1
  store i64 %124, ptr %122, align 8, !tbaa !29
  %125 = getelementptr i8, ptr %120, i64 8
  %126 = load i64, ptr %125, align 8, !tbaa !29
  %127 = getelementptr inbounds i64, ptr %96, i64 %123
  store i64 %126, ptr %127, align 8, !tbaa !29
  %128 = getelementptr inbounds i8, ptr %112, i64 %119
  %129 = load double, ptr %128, align 1, !noalias !40
  %130 = getelementptr inbounds nuw i8, ptr %128, i64 8
  %131 = load double, ptr %130, align 1, !noalias !40
  %132 = shl i64 %123, 4
  %133 = getelementptr inbounds i8, ptr %103, i64 %132
  store double %129, ptr %133, align 1
  %134 = getelementptr inbounds nuw i8, ptr %133, i64 8
  store double %131, ptr %134, align 1
  %135 = add nuw nsw i64 %118, 1
  %136 = icmp eq i64 %135, %54
  br i1 %136, label %113, label %117, !llvm.loop !43

.loopexit1.i:                                     ; preds = %233, %.loopexit3.i
  %137 = phi i64 [ %146, %.loopexit3.i ], [ %234, %233 ]
  %138 = icmp eq i64 %147, 3
  br i1 %138, label %139, label %.preheader5.i, !llvm.loop !44

139:                                              ; preds = %.loopexit1.i
  %140 = getelementptr inbounds nuw i8, ptr %114, i64 24
  store i64 %137, ptr %140, align 8, !tbaa !29
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(32) %59, ptr noundef nonnull align 1 dereferenceable(32) %114, i64 32, i1 false)
  tail call void @free(ptr noundef %114)
  tail call void @free(ptr noundef %107)
  %141 = getelementptr inbounds nuw i8, ptr %55, i64 8
  store ptr %96, ptr %141, align 8, !tbaa !45
  %142 = getelementptr inbounds nuw i8, ptr %55, i64 16
  store ptr %103, ptr %142, align 8, !tbaa !46
  %143 = getelementptr inbounds nuw i8, ptr %55, i64 40
  store i64 %137, ptr %143, align 8, !tbaa !31
  br label %buchar_sparsematrix_finalize.specialized.1.exit

.preheader5.i:                                    ; preds = %113, %.loopexit1.i
  %144 = phi i64 [ %149, %.loopexit1.i ], [ %80, %113 ]
  %145 = phi i64 [ %147, %.loopexit1.i ], [ 0, %113 ]
  %146 = phi i64 [ %137, %.loopexit1.i ], [ 0, %113 ]
  %147 = add nuw nsw i64 %145, 1
  %148 = getelementptr inbounds nuw i64, ptr %59, i64 %147
  %149 = load i64, ptr %148, align 8, !tbaa !29
  %150 = getelementptr inbounds nuw i64, ptr %114, i64 %145
  store i64 %146, ptr %150, align 8, !tbaa !29
  %151 = icmp slt i64 %144, %149
  br i1 %151, label %.preheader4.i, label %.loopexit3.i

.preheader4.i:                                    ; preds = %.preheader5.i, %.loopexit.i
  %152 = phi i64 [ %175, %.loopexit.i ], [ %144, %.preheader5.i ]
  %153 = icmp sgt i64 %152, %144
  br i1 %153, label %154, label %.loopexit.i

154:                                              ; preds = %.preheader4.i
  %155 = getelementptr inbounds i64, ptr %96, i64 %152
  %156 = load i64, ptr %155, align 8, !tbaa !29
  br label %157

157:                                              ; preds = %163, %154
  %158 = phi i64 [ %159, %163 ], [ %152, %154 ]
  %159 = add nsw i64 %158, -1
  %160 = getelementptr inbounds i64, ptr %96, i64 %159
  %161 = load i64, ptr %160, align 8, !tbaa !29
  %162 = icmp slt i64 %156, %161
  br i1 %162, label %163, label %.loopexit.i

163:                                              ; preds = %157
  %164 = getelementptr inbounds i64, ptr %96, i64 %158
  store i64 %161, ptr %164, align 8, !tbaa !29
  store i64 %156, ptr %160, align 8, !tbaa !29
  %165 = shl i64 %158, 4
  %166 = getelementptr inbounds i8, ptr %103, i64 %165
  %167 = load i64, ptr %166, align 1, !noalias !47
  %168 = getelementptr inbounds nuw i8, ptr %166, i64 8
  %169 = load i64, ptr %168, align 1, !noalias !47
  %170 = shl i64 %159, 4
  %171 = getelementptr inbounds i8, ptr %103, i64 %170
  %172 = getelementptr inbounds nuw i8, ptr %171, i64 8
  %173 = load <2 x i64>, ptr %171, align 1, !noalias !50
  store <2 x i64> %173, ptr %166, align 1
  store i64 %167, ptr %171, align 1
  store i64 %169, ptr %172, align 1
  %174 = icmp sgt i64 %159, %144
  br i1 %174, label %157, label %.loopexit.i, !llvm.loop !51

.loopexit.i:                                      ; preds = %163, %157, %.preheader4.i
  %175 = add nsw i64 %152, 1
  %176 = icmp eq i64 %175, %149
  br i1 %176, label %.preheader2.i, label %.preheader4.i, !llvm.loop !52

.loopexit3.i:                                     ; preds = %211, %.preheader5.i
  %177 = phi i64 [ %146, %.preheader5.i ], [ %212, %211 ]
  %178 = icmp slt i64 %146, %177
  br i1 %178, label %.preheader.i, label %.loopexit1.i

.preheader2.i:                                    ; preds = %.loopexit.i, %211
  %179 = phi i64 [ %213, %211 ], [ %144, %.loopexit.i ]
  %180 = phi i64 [ %212, %211 ], [ %146, %.loopexit.i ]
  %181 = getelementptr inbounds i64, ptr %96, i64 %179
  %182 = load i64, ptr %181, align 8, !tbaa !29
  %183 = shl i64 %179, 4
  %184 = getelementptr inbounds i8, ptr %103, i64 %183
  %185 = load double, ptr %184, align 1, !noalias !53
  %186 = getelementptr inbounds nuw i8, ptr %184, i64 8
  %187 = load double, ptr %186, align 1, !noalias !53
  %188 = icmp sgt i64 %180, %146
  br i1 %188, label %189, label %205

189:                                              ; preds = %.preheader2.i
  %190 = add nsw i64 %180, -1
  %191 = getelementptr inbounds i64, ptr %96, i64 %190
  %192 = load i64, ptr %191, align 8, !tbaa !29
  %193 = icmp eq i64 %192, %182
  br i1 %193, label %194, label %205

194:                                              ; preds = %189
  %195 = shl i64 %190, 4
  %196 = getelementptr inbounds i8, ptr %103, i64 %195
  %197 = load double, ptr %196, align 1, !noalias !56
  %198 = getelementptr inbounds nuw i8, ptr %196, i64 8
  %199 = load double, ptr %198, align 1, !noalias !56
  %200 = insertelement <2 x double> poison, double %185, i64 0
  %201 = insertelement <2 x double> %200, double %187, i64 1
  %202 = insertelement <2 x double> poison, double %197, i64 0
  %203 = insertelement <2 x double> %202, double %199, i64 1
  %204 = fadd <2 x double> %201, %203
  store <2 x double> %204, ptr %196, align 1
  br label %211

205:                                              ; preds = %189, %.preheader2.i
  %206 = getelementptr inbounds i64, ptr %96, i64 %180
  store i64 %182, ptr %206, align 8, !tbaa !29
  %207 = shl i64 %180, 4
  %208 = getelementptr inbounds i8, ptr %103, i64 %207
  store double %185, ptr %208, align 1
  %209 = getelementptr inbounds nuw i8, ptr %208, i64 8
  store double %187, ptr %209, align 1
  %210 = add i64 %180, 1
  br label %211

211:                                              ; preds = %205, %194
  %212 = phi i64 [ %210, %205 ], [ %180, %194 ]
  %213 = add nsw i64 %179, 1
  %214 = icmp eq i64 %213, %149
  br i1 %214, label %.loopexit3.i, label %.preheader2.i, !llvm.loop !59

.preheader.i:                                     ; preds = %.loopexit3.i, %233
  %215 = phi i64 [ %235, %233 ], [ %146, %.loopexit3.i ]
  %216 = phi i64 [ %234, %233 ], [ %146, %.loopexit3.i ]
  %217 = shl i64 %215, 4
  %218 = getelementptr inbounds i8, ptr %103, i64 %217
  %219 = load double, ptr %218, align 1, !noalias !60
  %220 = getelementptr inbounds nuw i8, ptr %218, i64 8
  %221 = load double, ptr %220, align 1, !noalias !60
  %222 = fcmp oeq double %219, 0.000000e+00
  %223 = fcmp oeq double %221, 0.000000e+00
  %224 = select i1 %222, i1 %223, i1 false
  br i1 %224, label %233, label %225

225:                                              ; preds = %.preheader.i
  %226 = getelementptr inbounds i64, ptr %96, i64 %215
  %227 = load i64, ptr %226, align 8, !tbaa !29
  %228 = getelementptr inbounds i64, ptr %96, i64 %216
  store i64 %227, ptr %228, align 8, !tbaa !29
  %229 = shl i64 %216, 4
  %230 = getelementptr inbounds i8, ptr %103, i64 %229
  store double %219, ptr %230, align 1
  %231 = getelementptr inbounds nuw i8, ptr %230, i64 8
  store double %221, ptr %231, align 1
  %232 = add i64 %216, 1
  br label %233

233:                                              ; preds = %225, %.preheader.i
  %234 = phi i64 [ %232, %225 ], [ %216, %.preheader.i ]
  %235 = add nsw i64 %215, 1
  %236 = icmp eq i64 %235, %177
  br i1 %236, label %.loopexit1.i, label %.preheader.i, !llvm.loop !63

buchar_sparsematrix_finalize.specialized.1.exit:  ; preds = %entry.buchar_sparsematrix_finalize.specialized.1.exit_crit_edge, %139
  %237 = phi i64 [ %.pre, %entry.buchar_sparsematrix_finalize.specialized.1.exit_crit_edge ], [ %137, %139 ]
  store ptr %55, ptr @__bucle.src.12.matrix_value, align 8
  %238 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.116, i64 noundef %237) #27
  %putchar.i120 = tail call i32 @putchar(i32 10)
  %239 = load ptr, ptr @__bucle.src.12.matrix_value, align 8
  %240 = getelementptr inbounds nuw i8, ptr %239, i64 48
  %241 = load i64, ptr %240, align 8, !tbaa !64
  %242 = getelementptr inbounds nuw i8, ptr %239, i64 24
  %243 = load i64, ptr %242, align 8, !tbaa !65
  %244 = icmp slt i64 %243, 1
  br i1 %244, label %249, label %245

245:                                              ; preds = %buchar_sparsematrix_finalize.specialized.1.exit
  %246 = getelementptr inbounds nuw i8, ptr %239, i64 32
  %247 = load i64, ptr %246, align 8, !tbaa !66
  %248 = icmp sgt i64 %247, 0
  br i1 %248, label %250, label %249

249:                                              ; preds = %245, %buchar_sparsematrix_finalize.specialized.1.exit
  tail call void @buchar_sparse_index_error(i64 noundef 0, i64 noundef 0) #27
  unreachable

250:                                              ; preds = %245
  %251 = load ptr, ptr %239, align 8, !tbaa !34
  %252 = load i64, ptr %251, align 8, !tbaa !29
  %253 = getelementptr i8, ptr %251, i64 8
  %254 = load i64, ptr %253, align 8, !tbaa !29
  %255 = getelementptr inbounds nuw i8, ptr %239, i64 8
  br label %256

256:                                              ; preds = %260, %250
  %257 = phi i64 [ %254, %250 ], [ %270, %260 ]
  %258 = phi i64 [ %252, %250 ], [ %271, %260 ]
  %259 = icmp slt i64 %258, %257
  br i1 %259, label %260, label %.loopexit.i121

260:                                              ; preds = %256
  %261 = sub i64 %257, %258
  %262 = sdiv i64 %261, 2
  %263 = add i64 %262, %258
  %264 = load ptr, ptr %255, align 8, !tbaa !45
  %265 = getelementptr inbounds i64, ptr %264, i64 %263
  %266 = load i64, ptr %265, align 8, !tbaa !29
  %267 = icmp eq i64 %266, 0
  %268 = icmp slt i64 %266, 0
  %269 = add i64 %263, 1
  %270 = select i1 %268, i64 %257, i64 %263
  %271 = select i1 %268, i64 %269, i64 %258
  br i1 %267, label %272, label %256, !llvm.loop !67

272:                                              ; preds = %260
  %273 = icmp sgt i64 %263, -1
  br i1 %273, label %274, label %.loopexit.i121

274:                                              ; preds = %272
  %275 = getelementptr inbounds nuw i8, ptr %239, i64 16
  %276 = load ptr, ptr %275, align 8, !tbaa !46
  %277 = mul i64 %263, %241
  %278 = getelementptr inbounds i8, ptr %276, i64 %277
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %12, ptr align 1 %278, i64 %241, i1 false)
  br label %buchar_sparsematrix_get.exit

.loopexit.i121:                                   ; preds = %256, %272
  call void @llvm.memset.p0.i64(ptr nonnull align 8 %12, i8 0, i64 %241, i1 false)
  br label %buchar_sparsematrix_get.exit

buchar_sparsematrix_get.exit:                     ; preds = %274, %.loopexit.i121
  %.0..0..0..fca.0.load106 = load double, ptr %12, align 8
  %.8..8..8..fca.1.gep108.sroa_idx = getelementptr inbounds nuw i8, ptr %12, i64 8
  %.8..8..8..fca.1.load109 = load double, ptr %.8..8..8..fca.1.gep108.sroa_idx, align 8
  %279 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.0..0..0..fca.0.load106) #27
  %280 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.8..8..8..fca.1.load109) #27
  %putchar.i122 = tail call i32 @putchar(i32 105)
  %putchar.i123 = tail call i32 @putchar(i32 10)
  %281 = load ptr, ptr @__bucle.src.12.matrix_value, align 8
  %282 = getelementptr inbounds nuw i8, ptr %281, i64 48
  %283 = load i64, ptr %282, align 8, !tbaa !64
  %284 = getelementptr inbounds nuw i8, ptr %281, i64 24
  %285 = load i64, ptr %284, align 8, !tbaa !65
  %286 = icmp slt i64 %285, 2
  br i1 %286, label %291, label %287

287:                                              ; preds = %buchar_sparsematrix_get.exit
  %288 = getelementptr inbounds nuw i8, ptr %281, i64 32
  %289 = load i64, ptr %288, align 8, !tbaa !66
  %290 = icmp sgt i64 %289, 2
  br i1 %290, label %292, label %291

291:                                              ; preds = %287, %buchar_sparsematrix_get.exit
  tail call void @buchar_sparse_index_error(i64 noundef 1, i64 noundef 2) #27
  unreachable

292:                                              ; preds = %287
  %293 = load ptr, ptr %281, align 8, !tbaa !34
  %294 = getelementptr inbounds nuw i8, ptr %293, i64 8
  %295 = load i64, ptr %294, align 8, !tbaa !29
  %296 = getelementptr i8, ptr %293, i64 16
  %297 = load i64, ptr %296, align 8, !tbaa !29
  %298 = getelementptr inbounds nuw i8, ptr %281, i64 8
  br label %299

299:                                              ; preds = %303, %292
  %300 = phi i64 [ %297, %292 ], [ %313, %303 ]
  %301 = phi i64 [ %295, %292 ], [ %314, %303 ]
  %302 = icmp slt i64 %301, %300
  br i1 %302, label %303, label %.loopexit.i124

303:                                              ; preds = %299
  %304 = sub i64 %300, %301
  %305 = sdiv i64 %304, 2
  %306 = add i64 %305, %301
  %307 = load ptr, ptr %298, align 8, !tbaa !45
  %308 = getelementptr inbounds i64, ptr %307, i64 %306
  %309 = load i64, ptr %308, align 8, !tbaa !29
  %310 = icmp eq i64 %309, 2
  %311 = icmp slt i64 %309, 2
  %312 = add i64 %306, 1
  %313 = select i1 %311, i64 %300, i64 %306
  %314 = select i1 %311, i64 %312, i64 %301
  br i1 %310, label %315, label %299, !llvm.loop !67

315:                                              ; preds = %303
  %316 = icmp sgt i64 %306, -1
  br i1 %316, label %317, label %.loopexit.i124

317:                                              ; preds = %315
  %318 = getelementptr inbounds nuw i8, ptr %281, i64 16
  %319 = load ptr, ptr %318, align 8, !tbaa !46
  %320 = mul i64 %306, %283
  %321 = getelementptr inbounds i8, ptr %319, i64 %320
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %13, ptr align 1 %321, i64 %283, i1 false)
  br label %buchar_sparsematrix_get.exit125

.loopexit.i124:                                   ; preds = %299, %315
  call void @llvm.memset.p0.i64(ptr nonnull align 8 %13, i8 0, i64 %283, i1 false)
  br label %buchar_sparsematrix_get.exit125

buchar_sparsematrix_get.exit125:                  ; preds = %317, %.loopexit.i124
  %.0..0..0..fca.0.load100 = load double, ptr %13, align 8
  %.8..8..8..fca.1.gep102.sroa_idx = getelementptr inbounds nuw i8, ptr %13, i64 8
  %.8..8..8..fca.1.load103 = load double, ptr %.8..8..8..fca.1.gep102.sroa_idx, align 8
  %322 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.0..0..0..fca.0.load100) #27
  %323 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.8..8..8..fca.1.load103) #27
  %putchar.i126 = tail call i32 @putchar(i32 105)
  %putchar.i127 = tail call i32 @putchar(i32 10)
  %324 = load ptr, ptr @__bucle.src.12.matrix_value, align 8
  %325 = getelementptr inbounds nuw i8, ptr %324, i64 48
  %326 = load i64, ptr %325, align 8, !tbaa !64
  %327 = getelementptr inbounds nuw i8, ptr %324, i64 24
  %328 = load i64, ptr %327, align 8, !tbaa !65
  %329 = icmp slt i64 %328, 3
  br i1 %329, label %334, label %330

330:                                              ; preds = %buchar_sparsematrix_get.exit125
  %331 = getelementptr inbounds nuw i8, ptr %324, i64 32
  %332 = load i64, ptr %331, align 8, !tbaa !66
  %333 = icmp sgt i64 %332, 1
  br i1 %333, label %335, label %334

334:                                              ; preds = %330, %buchar_sparsematrix_get.exit125
  tail call void @buchar_sparse_index_error(i64 noundef 2, i64 noundef 1) #27
  unreachable

335:                                              ; preds = %330
  %336 = load ptr, ptr %324, align 8, !tbaa !34
  %337 = getelementptr inbounds nuw i8, ptr %336, i64 16
  %338 = load i64, ptr %337, align 8, !tbaa !29
  %339 = getelementptr i8, ptr %336, i64 24
  %340 = load i64, ptr %339, align 8, !tbaa !29
  %341 = getelementptr inbounds nuw i8, ptr %324, i64 8
  br label %342

342:                                              ; preds = %346, %335
  %343 = phi i64 [ %340, %335 ], [ %356, %346 ]
  %344 = phi i64 [ %338, %335 ], [ %357, %346 ]
  %345 = icmp slt i64 %344, %343
  br i1 %345, label %346, label %.loopexit.i128

346:                                              ; preds = %342
  %347 = sub i64 %343, %344
  %348 = sdiv i64 %347, 2
  %349 = add i64 %348, %344
  %350 = load ptr, ptr %341, align 8, !tbaa !45
  %351 = getelementptr inbounds i64, ptr %350, i64 %349
  %352 = load i64, ptr %351, align 8, !tbaa !29
  %353 = icmp eq i64 %352, 1
  %354 = icmp slt i64 %352, 1
  %355 = add i64 %349, 1
  %356 = select i1 %354, i64 %343, i64 %349
  %357 = select i1 %354, i64 %355, i64 %344
  br i1 %353, label %358, label %342, !llvm.loop !67

358:                                              ; preds = %346
  %359 = icmp sgt i64 %349, -1
  br i1 %359, label %360, label %.loopexit.i128

360:                                              ; preds = %358
  %361 = getelementptr inbounds nuw i8, ptr %324, i64 16
  %362 = load ptr, ptr %361, align 8, !tbaa !46
  %363 = mul i64 %349, %326
  %364 = getelementptr inbounds i8, ptr %362, i64 %363
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %14, ptr align 1 %364, i64 %326, i1 false)
  br label %buchar_sparsematrix_get.exit129

.loopexit.i128:                                   ; preds = %342, %358
  call void @llvm.memset.p0.i64(ptr nonnull align 8 %14, i8 0, i64 %326, i1 false)
  br label %buchar_sparsematrix_get.exit129

buchar_sparsematrix_get.exit129:                  ; preds = %360, %.loopexit.i128
  %.0..0..0..fca.0.load94 = load double, ptr %14, align 8
  %.8..8..8..fca.1.gep96.sroa_idx = getelementptr inbounds nuw i8, ptr %14, i64 8
  %.8..8..8..fca.1.load97 = load double, ptr %.8..8..8..fca.1.gep96.sroa_idx, align 8
  %365 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.0..0..0..fca.0.load94) #27
  %366 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.8..8..8..fca.1.load97) #27
  %putchar.i130 = tail call i32 @putchar(i32 105)
  %putchar.i131 = tail call i32 @putchar(i32 10)
  %367 = load ptr, ptr @__bucle.src.12.matrix_value, align 8
  store double 6.000000e+00, ptr %15, align 8
  %.8..8..8..fca.1.insert20.fca.1.gep.sroa_idx = getelementptr inbounds nuw i8, ptr %15, i64 8
  store double 0.000000e+00, ptr %.8..8..8..fca.1.insert20.fca.1.gep.sroa_idx, align 8
  %368 = getelementptr inbounds nuw i8, ptr %367, i64 48
  %369 = load i64, ptr %368, align 8, !tbaa !64
  %370 = getelementptr inbounds nuw i8, ptr %367, i64 24
  %371 = load i64, ptr %370, align 8, !tbaa !65
  %372 = icmp slt i64 %371, 2
  br i1 %372, label %377, label %373

373:                                              ; preds = %buchar_sparsematrix_get.exit129
  %374 = getelementptr inbounds nuw i8, ptr %367, i64 32
  %375 = load i64, ptr %374, align 8, !tbaa !66
  %376 = icmp sgt i64 %375, 2
  br i1 %376, label %378, label %377

377:                                              ; preds = %373, %buchar_sparsematrix_get.exit129
  tail call void @buchar_sparse_index_error(i64 noundef 1, i64 noundef 2) #27
  unreachable

378:                                              ; preds = %373
  %379 = load ptr, ptr %367, align 8, !tbaa !34
  %380 = getelementptr inbounds nuw i8, ptr %379, i64 8
  %381 = load i64, ptr %380, align 8, !tbaa !29
  %382 = getelementptr i8, ptr %379, i64 16
  %383 = load i64, ptr %382, align 8, !tbaa !29
  %384 = getelementptr inbounds nuw i8, ptr %367, i64 8
  br label %385

385:                                              ; preds = %389, %378
  %386 = phi i64 [ %383, %378 ], [ %399, %389 ]
  %387 = phi i64 [ %381, %378 ], [ %400, %389 ]
  %388 = icmp slt i64 %387, %386
  br i1 %388, label %389, label %.loopexit.i132

389:                                              ; preds = %385
  %390 = sub i64 %386, %387
  %391 = sdiv i64 %390, 2
  %392 = add i64 %391, %387
  %393 = load ptr, ptr %384, align 8, !tbaa !45
  %394 = getelementptr inbounds i64, ptr %393, i64 %392
  %395 = load i64, ptr %394, align 8, !tbaa !29
  %396 = icmp eq i64 %395, 2
  %397 = icmp slt i64 %395, 2
  %398 = add i64 %392, 1
  %399 = select i1 %397, i64 %386, i64 %392
  %400 = select i1 %397, i64 %398, i64 %387
  br i1 %396, label %401, label %385, !llvm.loop !67

401:                                              ; preds = %389
  %402 = icmp slt i64 %392, 0
  br i1 %402, label %.loopexit.i132, label %buchar_sparsematrix_update.exit

.loopexit.i132:                                   ; preds = %385, %401
  tail call void @buchar_sparse_absent_error(i64 noundef 1, i64 noundef 2) #27
  unreachable

buchar_sparsematrix_update.exit:                  ; preds = %401
  %403 = getelementptr inbounds nuw i8, ptr %367, i64 16
  %404 = load ptr, ptr %403, align 8, !tbaa !46
  %405 = mul i64 %392, %369
  %406 = getelementptr inbounds i8, ptr %404, i64 %405
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %406, ptr nonnull readonly align 8 %15, i64 %369, i1 false)
  %407 = load ptr, ptr @__bucle.src.12.matrix_value, align 8
  %408 = getelementptr inbounds nuw i8, ptr %407, i64 48
  %409 = load i64, ptr %408, align 8, !tbaa !64
  %410 = getelementptr inbounds nuw i8, ptr %407, i64 24
  %411 = load i64, ptr %410, align 8, !tbaa !65
  %412 = icmp slt i64 %411, 2
  br i1 %412, label %417, label %413

413:                                              ; preds = %buchar_sparsematrix_update.exit
  %414 = getelementptr inbounds nuw i8, ptr %407, i64 32
  %415 = load i64, ptr %414, align 8, !tbaa !66
  %416 = icmp sgt i64 %415, 2
  br i1 %416, label %418, label %417

417:                                              ; preds = %413, %buchar_sparsematrix_update.exit
  tail call void @buchar_sparse_index_error(i64 noundef 1, i64 noundef 2) #27
  unreachable

418:                                              ; preds = %413
  %419 = load ptr, ptr %407, align 8, !tbaa !34
  %420 = getelementptr inbounds nuw i8, ptr %419, i64 8
  %421 = load i64, ptr %420, align 8, !tbaa !29
  %422 = getelementptr i8, ptr %419, i64 16
  %423 = load i64, ptr %422, align 8, !tbaa !29
  %424 = getelementptr inbounds nuw i8, ptr %407, i64 8
  br label %425

425:                                              ; preds = %429, %418
  %426 = phi i64 [ %423, %418 ], [ %439, %429 ]
  %427 = phi i64 [ %421, %418 ], [ %440, %429 ]
  %428 = icmp slt i64 %427, %426
  br i1 %428, label %429, label %.loopexit.i133

429:                                              ; preds = %425
  %430 = sub i64 %426, %427
  %431 = sdiv i64 %430, 2
  %432 = add i64 %431, %427
  %433 = load ptr, ptr %424, align 8, !tbaa !45
  %434 = getelementptr inbounds i64, ptr %433, i64 %432
  %435 = load i64, ptr %434, align 8, !tbaa !29
  %436 = icmp eq i64 %435, 2
  %437 = icmp slt i64 %435, 2
  %438 = add i64 %432, 1
  %439 = select i1 %437, i64 %426, i64 %432
  %440 = select i1 %437, i64 %438, i64 %427
  br i1 %436, label %441, label %425, !llvm.loop !67

441:                                              ; preds = %429
  %442 = icmp sgt i64 %432, -1
  br i1 %442, label %443, label %.loopexit.i133

443:                                              ; preds = %441
  %444 = getelementptr inbounds nuw i8, ptr %407, i64 16
  %445 = load ptr, ptr %444, align 8, !tbaa !46
  %446 = mul i64 %432, %409
  %447 = getelementptr inbounds i8, ptr %445, i64 %446
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %16, ptr align 1 %447, i64 %409, i1 false)
  br label %buchar_sparsematrix_get.exit134

.loopexit.i133:                                   ; preds = %425, %441
  call void @llvm.memset.p0.i64(ptr nonnull align 8 %16, i8 0, i64 %409, i1 false)
  br label %buchar_sparsematrix_get.exit134

buchar_sparsematrix_get.exit134:                  ; preds = %443, %.loopexit.i133
  %.0..0..0..fca.0.load88 = load double, ptr %16, align 8
  %.8..8..8..fca.1.gep90.sroa_idx = getelementptr inbounds nuw i8, ptr %16, i64 8
  %.8..8..8..fca.1.load91 = load double, ptr %.8..8..8..fca.1.gep90.sroa_idx, align 8
  %448 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.0..0..0..fca.0.load88) #27
  %449 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.8..8..8..fca.1.load91) #27
  %putchar.i135 = tail call i32 @putchar(i32 105)
  %putchar.i136 = tail call i32 @putchar(i32 10)
  %450 = load ptr, ptr @__bucle.src.12.matrix_value, align 8
  %451 = tail call ptr @buchar_sparsematrix_clone(ptr %450)
  store ptr %451, ptr @__bucle.src.6.copied, align 8
  store double 7.000000e+00, ptr %17, align 8
  %.8..8..8..fca.1.insert12.fca.1.gep.sroa_idx = getelementptr inbounds nuw i8, ptr %17, i64 8
  store double 8.000000e+00, ptr %.8..8..8..fca.1.insert12.fca.1.gep.sroa_idx, align 8
  %452 = getelementptr inbounds nuw i8, ptr %451, i64 48
  %453 = load i64, ptr %452, align 8, !tbaa !64
  %454 = getelementptr inbounds nuw i8, ptr %451, i64 24
  %455 = load i64, ptr %454, align 8, !tbaa !65
  %456 = icmp slt i64 %455, 1
  br i1 %456, label %461, label %457

457:                                              ; preds = %buchar_sparsematrix_get.exit134
  %458 = getelementptr inbounds nuw i8, ptr %451, i64 32
  %459 = load i64, ptr %458, align 8, !tbaa !66
  %460 = icmp sgt i64 %459, 0
  br i1 %460, label %462, label %461

461:                                              ; preds = %457, %buchar_sparsematrix_get.exit134
  tail call void @buchar_sparse_index_error(i64 noundef 0, i64 noundef 0) #27
  unreachable

462:                                              ; preds = %457
  %463 = load ptr, ptr %451, align 8, !tbaa !34
  %464 = load i64, ptr %463, align 8, !tbaa !29
  %465 = getelementptr i8, ptr %463, i64 8
  %466 = load i64, ptr %465, align 8, !tbaa !29
  %467 = getelementptr inbounds nuw i8, ptr %451, i64 8
  br label %468

468:                                              ; preds = %472, %462
  %469 = phi i64 [ %466, %462 ], [ %482, %472 ]
  %470 = phi i64 [ %464, %462 ], [ %483, %472 ]
  %471 = icmp slt i64 %470, %469
  br i1 %471, label %472, label %.loopexit.i137

472:                                              ; preds = %468
  %473 = sub i64 %469, %470
  %474 = sdiv i64 %473, 2
  %475 = add i64 %474, %470
  %476 = load ptr, ptr %467, align 8, !tbaa !45
  %477 = getelementptr inbounds i64, ptr %476, i64 %475
  %478 = load i64, ptr %477, align 8, !tbaa !29
  %479 = icmp eq i64 %478, 0
  %480 = icmp slt i64 %478, 0
  %481 = add i64 %475, 1
  %482 = select i1 %480, i64 %469, i64 %475
  %483 = select i1 %480, i64 %481, i64 %470
  br i1 %479, label %484, label %468, !llvm.loop !67

484:                                              ; preds = %472
  %485 = icmp slt i64 %475, 0
  br i1 %485, label %.loopexit.i137, label %buchar_sparsematrix_update.exit138

.loopexit.i137:                                   ; preds = %468, %484
  tail call void @buchar_sparse_absent_error(i64 noundef 0, i64 noundef 0) #27
  unreachable

buchar_sparsematrix_update.exit138:               ; preds = %484
  %486 = getelementptr inbounds nuw i8, ptr %451, i64 16
  %487 = load ptr, ptr %486, align 8, !tbaa !46
  %488 = mul i64 %475, %453
  %489 = getelementptr inbounds i8, ptr %487, i64 %488
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %489, ptr nonnull readonly align 8 %17, i64 %453, i1 false)
  %490 = load ptr, ptr @__bucle.src.12.matrix_value, align 8
  %491 = getelementptr inbounds nuw i8, ptr %490, i64 48
  %492 = load i64, ptr %491, align 8, !tbaa !64
  %493 = getelementptr inbounds nuw i8, ptr %490, i64 24
  %494 = load i64, ptr %493, align 8, !tbaa !65
  %495 = icmp slt i64 %494, 1
  br i1 %495, label %500, label %496

496:                                              ; preds = %buchar_sparsematrix_update.exit138
  %497 = getelementptr inbounds nuw i8, ptr %490, i64 32
  %498 = load i64, ptr %497, align 8, !tbaa !66
  %499 = icmp sgt i64 %498, 0
  br i1 %499, label %501, label %500

500:                                              ; preds = %496, %buchar_sparsematrix_update.exit138
  tail call void @buchar_sparse_index_error(i64 noundef 0, i64 noundef 0) #27
  unreachable

501:                                              ; preds = %496
  %502 = load ptr, ptr %490, align 8, !tbaa !34
  %503 = load i64, ptr %502, align 8, !tbaa !29
  %504 = getelementptr i8, ptr %502, i64 8
  %505 = load i64, ptr %504, align 8, !tbaa !29
  %506 = getelementptr inbounds nuw i8, ptr %490, i64 8
  br label %507

507:                                              ; preds = %511, %501
  %508 = phi i64 [ %505, %501 ], [ %521, %511 ]
  %509 = phi i64 [ %503, %501 ], [ %522, %511 ]
  %510 = icmp slt i64 %509, %508
  br i1 %510, label %511, label %.loopexit.i139

511:                                              ; preds = %507
  %512 = sub i64 %508, %509
  %513 = sdiv i64 %512, 2
  %514 = add i64 %513, %509
  %515 = load ptr, ptr %506, align 8, !tbaa !45
  %516 = getelementptr inbounds i64, ptr %515, i64 %514
  %517 = load i64, ptr %516, align 8, !tbaa !29
  %518 = icmp eq i64 %517, 0
  %519 = icmp slt i64 %517, 0
  %520 = add i64 %514, 1
  %521 = select i1 %519, i64 %508, i64 %514
  %522 = select i1 %519, i64 %520, i64 %509
  br i1 %518, label %523, label %507, !llvm.loop !67

523:                                              ; preds = %511
  %524 = icmp sgt i64 %514, -1
  br i1 %524, label %525, label %.loopexit.i139

525:                                              ; preds = %523
  %526 = getelementptr inbounds nuw i8, ptr %490, i64 16
  %527 = load ptr, ptr %526, align 8, !tbaa !46
  %528 = mul i64 %514, %492
  %529 = getelementptr inbounds i8, ptr %527, i64 %528
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %18, ptr align 1 %529, i64 %492, i1 false)
  br label %buchar_sparsematrix_get.exit140

.loopexit.i139:                                   ; preds = %507, %523
  call void @llvm.memset.p0.i64(ptr nonnull align 8 %18, i8 0, i64 %492, i1 false)
  br label %buchar_sparsematrix_get.exit140

buchar_sparsematrix_get.exit140:                  ; preds = %525, %.loopexit.i139
  %.0..0..0..fca.0.load82 = load double, ptr %18, align 8
  %.8..8..8..fca.1.gep84.sroa_idx = getelementptr inbounds nuw i8, ptr %18, i64 8
  %.8..8..8..fca.1.load85 = load double, ptr %.8..8..8..fca.1.gep84.sroa_idx, align 8
  %530 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.0..0..0..fca.0.load82) #27
  %531 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.8..8..8..fca.1.load85) #27
  %putchar.i141 = tail call i32 @putchar(i32 105)
  %putchar.i142 = tail call i32 @putchar(i32 10)
  %532 = load ptr, ptr @__bucle.src.6.copied, align 8
  %533 = getelementptr inbounds nuw i8, ptr %532, i64 48
  %534 = load i64, ptr %533, align 8, !tbaa !64
  %535 = getelementptr inbounds nuw i8, ptr %532, i64 24
  %536 = load i64, ptr %535, align 8, !tbaa !65
  %537 = icmp slt i64 %536, 1
  br i1 %537, label %542, label %538

538:                                              ; preds = %buchar_sparsematrix_get.exit140
  %539 = getelementptr inbounds nuw i8, ptr %532, i64 32
  %540 = load i64, ptr %539, align 8, !tbaa !66
  %541 = icmp sgt i64 %540, 0
  br i1 %541, label %543, label %542

542:                                              ; preds = %538, %buchar_sparsematrix_get.exit140
  tail call void @buchar_sparse_index_error(i64 noundef 0, i64 noundef 0) #27
  unreachable

543:                                              ; preds = %538
  %544 = load ptr, ptr %532, align 8, !tbaa !34
  %545 = load i64, ptr %544, align 8, !tbaa !29
  %546 = getelementptr i8, ptr %544, i64 8
  %547 = load i64, ptr %546, align 8, !tbaa !29
  %548 = getelementptr inbounds nuw i8, ptr %532, i64 8
  br label %549

549:                                              ; preds = %553, %543
  %550 = phi i64 [ %547, %543 ], [ %563, %553 ]
  %551 = phi i64 [ %545, %543 ], [ %564, %553 ]
  %552 = icmp slt i64 %551, %550
  br i1 %552, label %553, label %.loopexit.i143

553:                                              ; preds = %549
  %554 = sub i64 %550, %551
  %555 = sdiv i64 %554, 2
  %556 = add i64 %555, %551
  %557 = load ptr, ptr %548, align 8, !tbaa !45
  %558 = getelementptr inbounds i64, ptr %557, i64 %556
  %559 = load i64, ptr %558, align 8, !tbaa !29
  %560 = icmp eq i64 %559, 0
  %561 = icmp slt i64 %559, 0
  %562 = add i64 %556, 1
  %563 = select i1 %561, i64 %550, i64 %556
  %564 = select i1 %561, i64 %562, i64 %551
  br i1 %560, label %565, label %549, !llvm.loop !67

565:                                              ; preds = %553
  %566 = icmp sgt i64 %556, -1
  br i1 %566, label %567, label %.loopexit.i143

567:                                              ; preds = %565
  %568 = getelementptr inbounds nuw i8, ptr %532, i64 16
  %569 = load ptr, ptr %568, align 8, !tbaa !46
  %570 = mul i64 %556, %534
  %571 = getelementptr inbounds i8, ptr %569, i64 %570
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %19, ptr align 1 %571, i64 %534, i1 false)
  br label %buchar_sparsematrix_get.exit144

.loopexit.i143:                                   ; preds = %549, %565
  call void @llvm.memset.p0.i64(ptr nonnull align 8 %19, i8 0, i64 %534, i1 false)
  br label %buchar_sparsematrix_get.exit144

buchar_sparsematrix_get.exit144:                  ; preds = %567, %.loopexit.i143
  %.0..0..0..fca.0.load76 = load double, ptr %19, align 8
  %.8..8..8..fca.1.gep78.sroa_idx = getelementptr inbounds nuw i8, ptr %19, i64 8
  %.8..8..8..fca.1.load79 = load double, ptr %.8..8..8..fca.1.gep78.sroa_idx, align 8
  %572 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.0..0..0..fca.0.load76) #27
  %573 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.8..8..8..fca.1.load79) #27
  %putchar.i145 = tail call i32 @putchar(i32 105)
  %putchar.i146 = tail call i32 @putchar(i32 10)
  store i64 2, ptr %20, align 8
  %574 = call ptr @buchar_dynarray_new_shaped(i64 1, i64 16, ptr nonnull %20)
  %575 = load ptr, ptr %574, align 8, !tbaa !68
  %576 = getelementptr inbounds nuw i8, ptr %574, i64 24
  store double 9.000000e+00, ptr %575, align 8
  %.repack111 = getelementptr inbounds nuw i8, ptr %575, i64 8
  store double 1.000000e+01, ptr %.repack111, align 8
  %577 = load ptr, ptr %574, align 8, !tbaa !68
  %578 = load i64, ptr %576, align 8, !tbaa !29
  %579 = getelementptr inbounds i8, ptr %577, i64 %578
  store double 1.100000e+01, ptr %579, align 8
  %.repack112 = getelementptr inbounds nuw i8, ptr %579, i64 8
  store double 0.000000e+00, ptr %.repack112, align 8
  store ptr %574, ptr @__bucle.src.12.replacements, align 8
  %580 = load ptr, ptr @__bucle.src.6.copied, align 8
  %581 = load ptr, ptr %574, align 8, !tbaa !68
  %582 = getelementptr inbounds nuw i8, ptr %574, i64 40
  %583 = load i64, ptr %582, align 8, !tbaa !29
  %584 = getelementptr inbounds nuw i8, ptr %580, i64 40
  %585 = load i64, ptr %584, align 8, !tbaa !31
  %586 = icmp eq i64 %583, %585
  br i1 %586, label %588, label %587

587:                                              ; preds = %buchar_sparsematrix_get.exit144
  tail call void @buchar_linalg_extent_error(ptr noundef nonnull @.str.5.83, ptr noundef nonnull @.str.6.84, i64 noundef %585, i64 noundef %583) #27
  unreachable

588:                                              ; preds = %buchar_sparsematrix_get.exit144
  %589 = getelementptr inbounds nuw i8, ptr %580, i64 48
  %590 = load i64, ptr %589, align 8, !tbaa !64
  %591 = icmp sgt i64 %583, 0
  br i1 %591, label %592, label %buchar_sparsematrix_replace_values.exit

592:                                              ; preds = %588
  %593 = getelementptr inbounds nuw i8, ptr %580, i64 16
  %594 = and i64 %583, 1
  %595 = icmp eq i64 %583, 1
  br i1 %595, label %600, label %596

596:                                              ; preds = %592
  %597 = and i64 %583, 9223372036854775806
  br label %606

598:                                              ; preds = %606
  %599 = icmp eq i64 %594, 0
  br i1 %599, label %buchar_sparsematrix_replace_values.exit, label %600

600:                                              ; preds = %598, %592
  %601 = phi i64 [ 0, %592 ], [ %597, %598 ]
  %602 = load ptr, ptr %593, align 8, !tbaa !46
  %603 = mul i64 %601, %590
  %604 = getelementptr inbounds i8, ptr %602, i64 %603
  %605 = getelementptr inbounds i8, ptr %581, i64 %603
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %604, ptr readonly align 1 %605, i64 %590, i1 false)
  br label %buchar_sparsematrix_replace_values.exit

606:                                              ; preds = %606, %596
  %607 = phi i64 [ 0, %596 ], [ %617, %606 ]
  %608 = load ptr, ptr %593, align 8, !tbaa !46
  %609 = mul i64 %607, %590
  %610 = getelementptr inbounds i8, ptr %608, i64 %609
  %611 = getelementptr inbounds i8, ptr %581, i64 %609
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %610, ptr readonly align 1 %611, i64 %590, i1 false)
  %612 = or disjoint i64 %607, 1
  %613 = load ptr, ptr %593, align 8, !tbaa !46
  %614 = mul i64 %612, %590
  %615 = getelementptr inbounds i8, ptr %613, i64 %614
  %616 = getelementptr inbounds i8, ptr %581, i64 %614
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %615, ptr readonly align 1 %616, i64 %590, i1 false)
  %617 = add nuw i64 %607, 2
  %618 = icmp eq i64 %617, %597
  br i1 %618, label %598, label %606, !llvm.loop !69

buchar_sparsematrix_replace_values.exit:          ; preds = %588, %598, %600
  %619 = load ptr, ptr @__bucle.src.6.copied, align 8
  %620 = getelementptr inbounds nuw i8, ptr %619, i64 40
  %621 = load i64, ptr %620, align 8, !tbaa !31
  %622 = icmp sgt i64 %621, 0
  br i1 %622, label %foreach.element2.lr.ph, label %foreach.exit5

foreach.element2.lr.ph:                           ; preds = %buchar_sparsematrix_replace_values.exit
  %623 = getelementptr inbounds nuw i8, ptr %619, i64 24
  %624 = getelementptr inbounds nuw i8, ptr %619, i64 16
  %625 = getelementptr inbounds nuw i8, ptr %619, i64 48
  %626 = getelementptr inbounds nuw i8, ptr %619, i64 8
  %.8..8..8..fca.1.gep70.sroa_idx = getelementptr inbounds nuw i8, ptr %21, i64 8
  br label %foreach.element2

foreach.element2:                                 ; preds = %foreach.element2.lr.ph, %buchar_sparsematrix_entry_at.exit
  %.0333 = phi i64 [ 0, %foreach.element2.lr.ph ], [ %656, %buchar_sparsematrix_entry_at.exit ]
  %627 = load i64, ptr %623, align 8, !tbaa !65
  %628 = icmp sgt i64 %627, 0
  br i1 %628, label %629, label %buchar_sparsematrix_entry_at.exit

629:                                              ; preds = %foreach.element2
  %630 = load ptr, ptr %619, align 8, !tbaa !34
  br label %631

631:                                              ; preds = %631, %629
  %632 = phi i64 [ 0, %629 ], [ %642, %631 ]
  %633 = phi i64 [ %627, %629 ], [ %641, %631 ]
  %634 = sub i64 %633, %632
  %635 = sdiv i64 %634, 2
  %636 = add i64 %635, %632
  %637 = add i64 %636, 1
  %638 = getelementptr inbounds i64, ptr %630, i64 %637
  %639 = load i64, ptr %638, align 8, !tbaa !29
  %640 = icmp sgt i64 %639, %.0333
  %641 = select i1 %640, i64 %636, i64 %633
  %642 = select i1 %640, i64 %632, i64 %637
  %643 = icmp slt i64 %642, %641
  br i1 %643, label %631, label %buchar_sparsematrix_entry_at.exit, !llvm.loop !70

buchar_sparsematrix_entry_at.exit:                ; preds = %631, %foreach.element2
  %644 = phi i64 [ 0, %foreach.element2 ], [ %642, %631 ]
  %645 = load ptr, ptr %624, align 8, !tbaa !46
  %646 = load i64, ptr %625, align 8, !tbaa !64
  %647 = mul i64 %646, %.0333
  %648 = getelementptr inbounds i8, ptr %645, i64 %647
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %21, ptr align 1 %648, i64 %646, i1 false)
  %649 = load ptr, ptr %626, align 8, !tbaa !45
  %650 = getelementptr inbounds nuw i64, ptr %649, i64 %.0333
  %651 = load i64, ptr %650, align 8, !tbaa !29
  %652 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.116, i64 noundef %644) #27
  %putchar.i148 = tail call i32 @putchar(i32 10)
  %653 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.116, i64 noundef %651) #27
  %putchar.i149 = tail call i32 @putchar(i32 10)
  %.0..0..0..fca.0.load68 = load double, ptr %21, align 8
  %.8..8..8..fca.1.load71 = load double, ptr %.8..8..8..fca.1.gep70.sroa_idx, align 8
  %654 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.0..0..0..fca.0.load68) #27
  %655 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.8..8..8..fca.1.load71) #27
  %putchar.i150 = tail call i32 @putchar(i32 105)
  %putchar.i151 = tail call i32 @putchar(i32 10)
  %656 = add nuw nsw i64 %.0333, 1
  %exitcond.not = icmp eq i64 %656, %621
  br i1 %exitcond.not, label %foreach.exit5, label %foreach.element2

foreach.exit5:                                    ; preds = %buchar_sparsematrix_entry_at.exit, %buchar_sparsematrix_replace_values.exit
  %657 = tail call ptr @buchar_sparsearray_new(i64 2, i64 8)
  %658 = getelementptr inbounds nuw i8, ptr %657, i64 16
  %659 = load ptr, ptr %658, align 8, !tbaa !24
  store i64 2, ptr %659, align 8, !tbaa !29
  %660 = getelementptr inbounds nuw i8, ptr %659, i64 8
  store i64 2, ptr %660, align 8, !tbaa !29
  store ptr %657, ptr @__bucle.src.8.integers, align 8
  store i64 0, ptr %22, align 8
  %661 = getelementptr inbounds nuw i8, ptr %22, i64 8
  store i64 1, ptr %661, align 8
  store i64 12, ptr %23, align 8
  call void @buchar_sparsearray_add(ptr nonnull %657, ptr nonnull %22, ptr nonnull %23)
  %662 = load ptr, ptr @__bucle.src.8.integers, align 8
  store i64 0, ptr %24, align 8
  %663 = getelementptr inbounds nuw i8, ptr %24, i64 8
  store i64 1, ptr %663, align 8
  store i64 13, ptr %25, align 8
  call void @buchar_sparsearray_add(ptr %662, ptr nonnull %24, ptr nonnull %25)
  %664 = load ptr, ptr @__bucle.src.8.integers, align 8
  %665 = getelementptr inbounds nuw i8, ptr %664, i64 32
  %666 = load i64, ptr %665, align 8, !tbaa !30
  %667 = tail call fastcc ptr @buchar_sparsematrix_new(i64 noundef 2, i64 noundef 2, i64 noundef 16)
  %668 = icmp eq i64 %666, 0
  br i1 %668, label %buchar_sparsematrix_finalize.specialized.2.exit, label %669

669:                                              ; preds = %foreach.exit5
  %670 = load ptr, ptr %664, align 8, !tbaa !33
  %671 = load ptr, ptr %667, align 8, !tbaa !34
  %672 = icmp sgt i64 %666, 0
  br i1 %672, label %.preheader6.i160, label %.loopexit7.i152

.preheader6.i160:                                 ; preds = %669, %685
  %673 = phi i64 [ %690, %685 ], [ 0, %669 ]
  %674 = shl i64 %673, 4
  %675 = getelementptr inbounds i8, ptr %670, i64 %674
  %676 = load i64, ptr %675, align 8, !tbaa !29
  %677 = icmp slt i64 %676, 0
  br i1 %677, label %684, label %678

678:                                              ; preds = %.preheader6.i160
  %679 = getelementptr i8, ptr %675, i64 8
  %680 = load i64, ptr %679, align 8, !tbaa !29
  %681 = icmp samesign ult i64 %676, 2
  %682 = icmp ult i64 %680, 2
  %683 = select i1 %681, i1 %682, i1 false
  br i1 %683, label %685, label %684

684:                                              ; preds = %678, %.preheader6.i160
  tail call void @buchar_sparse_coord_error() #27
  unreachable

685:                                              ; preds = %678
  %686 = getelementptr i64, ptr %671, i64 %676
  %687 = getelementptr i8, ptr %686, i64 8
  %688 = load i64, ptr %687, align 8, !tbaa !29
  %689 = add i64 %688, 1
  store i64 %689, ptr %687, align 8, !tbaa !29
  %690 = add nuw nsw i64 %673, 1
  %691 = icmp eq i64 %690, %666
  br i1 %691, label %.loopexit7.i152, label %.preheader6.i160, !llvm.loop !71

.loopexit7.i152:                                  ; preds = %685, %669
  %692 = load i64, ptr %671, align 8, !tbaa !29
  br label %693

693:                                              ; preds = %693, %.loopexit7.i152
  %694 = phi i64 [ %699, %693 ], [ %692, %.loopexit7.i152 ]
  %695 = phi i64 [ %696, %693 ], [ 0, %.loopexit7.i152 ]
  %696 = add nuw nsw i64 %695, 1
  %697 = getelementptr inbounds nuw i64, ptr %671, i64 %696
  %698 = load i64, ptr %697, align 8, !tbaa !29
  %699 = add i64 %698, %694
  store i64 %699, ptr %697, align 8, !tbaa !29
  %700 = icmp eq i64 %696, 2
  br i1 %700, label %701, label %693, !llvm.loop !72

701:                                              ; preds = %693
  %702 = icmp slt i64 %666, 0
  br i1 %702, label %703, label %704

703:                                              ; preds = %701
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.80, i64 noundef %666) #27
  unreachable

704:                                              ; preds = %701
  %705 = icmp samesign ugt i64 %666, 2305843009213693951
  br i1 %705, label %706, label %707

706:                                              ; preds = %704
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.80, i64 noundef %666) #27
  unreachable

707:                                              ; preds = %704
  %708 = tail call ptr @calloc(i64 noundef %666, i64 noundef 8) #28
  %709 = icmp eq ptr %708, null
  br i1 %709, label %710, label %711

710:                                              ; preds = %707
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.80) #27
  unreachable

711:                                              ; preds = %707
  %712 = icmp samesign ugt i64 %666, 1152921504606846975
  br i1 %712, label %713, label %714

713:                                              ; preds = %711
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.80, i64 noundef %666) #27
  unreachable

714:                                              ; preds = %711
  %715 = tail call ptr @calloc(i64 noundef %666, i64 noundef 16) #28
  %716 = icmp eq ptr %715, null
  br i1 %716, label %717, label %718

717:                                              ; preds = %714
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.80) #27
  unreachable

718:                                              ; preds = %714
  %719 = tail call dereferenceable_or_null(24) ptr @calloc(i64 noundef 3, i64 noundef 8) #28
  %720 = icmp eq ptr %719, null
  br i1 %720, label %721, label %722

721:                                              ; preds = %718
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.80) #27
  unreachable

722:                                              ; preds = %718
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(24) %719, ptr noundef nonnull align 1 dereferenceable(24) %671, i64 24, i1 false)
  %723 = getelementptr inbounds nuw i8, ptr %664, i64 8
  %724 = load ptr, ptr %723, align 8, !tbaa !39
  br label %729

725:                                              ; preds = %729
  %726 = tail call dereferenceable_or_null(24) ptr @calloc(i64 noundef 3, i64 noundef 8) #28
  %727 = icmp eq ptr %726, null
  br i1 %727, label %728, label %.preheader5.i153

728:                                              ; preds = %725
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.80) #27
  unreachable

729:                                              ; preds = %729, %722
  %730 = phi i64 [ 0, %722 ], [ %747, %729 ]
  %731 = shl i64 %730, 4
  %732 = getelementptr inbounds i8, ptr %670, i64 %731
  %733 = load i64, ptr %732, align 8, !tbaa !29
  %734 = getelementptr inbounds i64, ptr %719, i64 %733
  %735 = load i64, ptr %734, align 8, !tbaa !29
  %736 = add i64 %735, 1
  store i64 %736, ptr %734, align 8, !tbaa !29
  %737 = getelementptr i8, ptr %732, i64 8
  %738 = load i64, ptr %737, align 8, !tbaa !29
  %739 = getelementptr inbounds i64, ptr %708, i64 %735
  store i64 %738, ptr %739, align 8, !tbaa !29
  %740 = shl i64 %730, 3
  %741 = getelementptr inbounds i8, ptr %724, i64 %740
  %742 = load i64, ptr %741, align 1, !noalias !73
  %743 = sitofp i64 %742 to double
  %744 = shl i64 %735, 4
  %745 = getelementptr inbounds i8, ptr %715, i64 %744
  store double %743, ptr %745, align 1
  %746 = getelementptr inbounds nuw i8, ptr %745, i64 8
  store double 0.000000e+00, ptr %746, align 1
  %747 = add nuw nsw i64 %730, 1
  %748 = icmp eq i64 %747, %666
  br i1 %748, label %725, label %729, !llvm.loop !76

.loopexit1.i155:                                  ; preds = %845, %.loopexit3.i154
  %749 = phi i64 [ %758, %.loopexit3.i154 ], [ %846, %845 ]
  %750 = icmp eq i64 %759, 2
  br i1 %750, label %751, label %.preheader5.i153, !llvm.loop !77

751:                                              ; preds = %.loopexit1.i155
  %752 = getelementptr inbounds nuw i8, ptr %726, i64 16
  store i64 %749, ptr %752, align 8, !tbaa !29
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(24) %671, ptr noundef nonnull align 1 dereferenceable(24) %726, i64 24, i1 false)
  tail call void @free(ptr noundef %726)
  tail call void @free(ptr noundef %719)
  %753 = getelementptr inbounds nuw i8, ptr %667, i64 8
  store ptr %708, ptr %753, align 8, !tbaa !45
  %754 = getelementptr inbounds nuw i8, ptr %667, i64 16
  store ptr %715, ptr %754, align 8, !tbaa !46
  %755 = getelementptr inbounds nuw i8, ptr %667, i64 40
  store i64 %749, ptr %755, align 8, !tbaa !31
  br label %buchar_sparsematrix_finalize.specialized.2.exit

.preheader5.i153:                                 ; preds = %725, %.loopexit1.i155
  %756 = phi i64 [ %761, %.loopexit1.i155 ], [ %692, %725 ]
  %757 = phi i64 [ 1, %.loopexit1.i155 ], [ 0, %725 ]
  %758 = phi i64 [ %749, %.loopexit1.i155 ], [ 0, %725 ]
  %759 = add nuw nsw i64 %757, 1
  %760 = getelementptr inbounds nuw i64, ptr %671, i64 %759
  %761 = load i64, ptr %760, align 8, !tbaa !29
  %762 = getelementptr inbounds nuw i64, ptr %726, i64 %757
  store i64 %758, ptr %762, align 8, !tbaa !29
  %763 = icmp slt i64 %756, %761
  br i1 %763, label %.preheader4.i157, label %.loopexit3.i154

.preheader4.i157:                                 ; preds = %.preheader5.i153, %.loopexit.i158
  %764 = phi i64 [ %787, %.loopexit.i158 ], [ %756, %.preheader5.i153 ]
  %765 = icmp sgt i64 %764, %756
  br i1 %765, label %766, label %.loopexit.i158

766:                                              ; preds = %.preheader4.i157
  %767 = getelementptr inbounds i64, ptr %708, i64 %764
  %768 = load i64, ptr %767, align 8, !tbaa !29
  br label %769

769:                                              ; preds = %775, %766
  %770 = phi i64 [ %771, %775 ], [ %764, %766 ]
  %771 = add nsw i64 %770, -1
  %772 = getelementptr inbounds i64, ptr %708, i64 %771
  %773 = load i64, ptr %772, align 8, !tbaa !29
  %774 = icmp slt i64 %768, %773
  br i1 %774, label %775, label %.loopexit.i158

775:                                              ; preds = %769
  %776 = getelementptr inbounds i64, ptr %708, i64 %770
  store i64 %773, ptr %776, align 8, !tbaa !29
  store i64 %768, ptr %772, align 8, !tbaa !29
  %777 = shl i64 %770, 4
  %778 = getelementptr inbounds i8, ptr %715, i64 %777
  %779 = load i64, ptr %778, align 1, !noalias !78
  %780 = getelementptr inbounds nuw i8, ptr %778, i64 8
  %781 = load i64, ptr %780, align 1, !noalias !78
  %782 = shl i64 %771, 4
  %783 = getelementptr inbounds i8, ptr %715, i64 %782
  %784 = getelementptr inbounds nuw i8, ptr %783, i64 8
  %785 = load <2 x i64>, ptr %783, align 1, !noalias !50
  store <2 x i64> %785, ptr %778, align 1
  store i64 %779, ptr %783, align 1
  store i64 %781, ptr %784, align 1
  %786 = icmp sgt i64 %771, %756
  br i1 %786, label %769, label %.loopexit.i158, !llvm.loop !81

.loopexit.i158:                                   ; preds = %775, %769, %.preheader4.i157
  %787 = add nsw i64 %764, 1
  %788 = icmp eq i64 %787, %761
  br i1 %788, label %.preheader2.i159, label %.preheader4.i157, !llvm.loop !82

.loopexit3.i154:                                  ; preds = %823, %.preheader5.i153
  %789 = phi i64 [ %758, %.preheader5.i153 ], [ %824, %823 ]
  %790 = icmp slt i64 %758, %789
  br i1 %790, label %.preheader.i156, label %.loopexit1.i155

.preheader2.i159:                                 ; preds = %.loopexit.i158, %823
  %791 = phi i64 [ %825, %823 ], [ %756, %.loopexit.i158 ]
  %792 = phi i64 [ %824, %823 ], [ %758, %.loopexit.i158 ]
  %793 = getelementptr inbounds i64, ptr %708, i64 %791
  %794 = load i64, ptr %793, align 8, !tbaa !29
  %795 = shl i64 %791, 4
  %796 = getelementptr inbounds i8, ptr %715, i64 %795
  %797 = load double, ptr %796, align 1, !noalias !83
  %798 = getelementptr inbounds nuw i8, ptr %796, i64 8
  %799 = load double, ptr %798, align 1, !noalias !83
  %800 = icmp sgt i64 %792, %758
  br i1 %800, label %801, label %817

801:                                              ; preds = %.preheader2.i159
  %802 = add nsw i64 %792, -1
  %803 = getelementptr inbounds i64, ptr %708, i64 %802
  %804 = load i64, ptr %803, align 8, !tbaa !29
  %805 = icmp eq i64 %804, %794
  br i1 %805, label %806, label %817

806:                                              ; preds = %801
  %807 = shl i64 %802, 4
  %808 = getelementptr inbounds i8, ptr %715, i64 %807
  %809 = load double, ptr %808, align 1, !noalias !86
  %810 = getelementptr inbounds nuw i8, ptr %808, i64 8
  %811 = load double, ptr %810, align 1, !noalias !86
  %812 = insertelement <2 x double> poison, double %797, i64 0
  %813 = insertelement <2 x double> %812, double %799, i64 1
  %814 = insertelement <2 x double> poison, double %809, i64 0
  %815 = insertelement <2 x double> %814, double %811, i64 1
  %816 = fadd <2 x double> %813, %815
  store <2 x double> %816, ptr %808, align 1
  br label %823

817:                                              ; preds = %801, %.preheader2.i159
  %818 = getelementptr inbounds i64, ptr %708, i64 %792
  store i64 %794, ptr %818, align 8, !tbaa !29
  %819 = shl i64 %792, 4
  %820 = getelementptr inbounds i8, ptr %715, i64 %819
  store double %797, ptr %820, align 1
  %821 = getelementptr inbounds nuw i8, ptr %820, i64 8
  store double %799, ptr %821, align 1
  %822 = add i64 %792, 1
  br label %823

823:                                              ; preds = %817, %806
  %824 = phi i64 [ %822, %817 ], [ %792, %806 ]
  %825 = add nsw i64 %791, 1
  %826 = icmp eq i64 %825, %761
  br i1 %826, label %.loopexit3.i154, label %.preheader2.i159, !llvm.loop !89

.preheader.i156:                                  ; preds = %.loopexit3.i154, %845
  %827 = phi i64 [ %847, %845 ], [ %758, %.loopexit3.i154 ]
  %828 = phi i64 [ %846, %845 ], [ %758, %.loopexit3.i154 ]
  %829 = shl i64 %827, 4
  %830 = getelementptr inbounds i8, ptr %715, i64 %829
  %831 = load double, ptr %830, align 1, !noalias !90
  %832 = getelementptr inbounds nuw i8, ptr %830, i64 8
  %833 = load double, ptr %832, align 1, !noalias !90
  %834 = fcmp oeq double %831, 0.000000e+00
  %835 = fcmp oeq double %833, 0.000000e+00
  %836 = select i1 %834, i1 %835, i1 false
  br i1 %836, label %845, label %837

837:                                              ; preds = %.preheader.i156
  %838 = getelementptr inbounds i64, ptr %708, i64 %827
  %839 = load i64, ptr %838, align 8, !tbaa !29
  %840 = getelementptr inbounds i64, ptr %708, i64 %828
  store i64 %839, ptr %840, align 8, !tbaa !29
  %841 = shl i64 %828, 4
  %842 = getelementptr inbounds i8, ptr %715, i64 %841
  store double %831, ptr %842, align 1
  %843 = getelementptr inbounds nuw i8, ptr %842, i64 8
  store double %833, ptr %843, align 1
  %844 = add i64 %828, 1
  br label %845

845:                                              ; preds = %837, %.preheader.i156
  %846 = phi i64 [ %844, %837 ], [ %828, %.preheader.i156 ]
  %847 = add nsw i64 %827, 1
  %848 = icmp eq i64 %847, %789
  br i1 %848, label %.loopexit1.i155, label %.preheader.i156, !llvm.loop !93

buchar_sparsematrix_finalize.specialized.2.exit:  ; preds = %foreach.exit5, %751
  store ptr %667, ptr @__bucle.src.13.from_integers, align 8
  %849 = getelementptr inbounds nuw i8, ptr %667, i64 48
  %850 = load i64, ptr %849, align 8, !tbaa !64
  %851 = getelementptr inbounds nuw i8, ptr %667, i64 24
  %852 = load i64, ptr %851, align 8, !tbaa !65
  %853 = icmp slt i64 %852, 1
  br i1 %853, label %858, label %854

854:                                              ; preds = %buchar_sparsematrix_finalize.specialized.2.exit
  %855 = getelementptr inbounds nuw i8, ptr %667, i64 32
  %856 = load i64, ptr %855, align 8, !tbaa !66
  %857 = icmp sgt i64 %856, 1
  br i1 %857, label %859, label %858

858:                                              ; preds = %854, %buchar_sparsematrix_finalize.specialized.2.exit
  tail call void @buchar_sparse_index_error(i64 noundef 0, i64 noundef 1) #27
  unreachable

859:                                              ; preds = %854
  %860 = load ptr, ptr %667, align 8, !tbaa !34
  %861 = load i64, ptr %860, align 8, !tbaa !29
  %862 = getelementptr i8, ptr %860, i64 8
  %863 = load i64, ptr %862, align 8, !tbaa !29
  %864 = getelementptr inbounds nuw i8, ptr %667, i64 8
  br label %865

865:                                              ; preds = %869, %859
  %866 = phi i64 [ %863, %859 ], [ %879, %869 ]
  %867 = phi i64 [ %861, %859 ], [ %880, %869 ]
  %868 = icmp slt i64 %867, %866
  br i1 %868, label %869, label %.loopexit.i161

869:                                              ; preds = %865
  %870 = sub i64 %866, %867
  %871 = sdiv i64 %870, 2
  %872 = add i64 %871, %867
  %873 = load ptr, ptr %864, align 8, !tbaa !45
  %874 = getelementptr inbounds i64, ptr %873, i64 %872
  %875 = load i64, ptr %874, align 8, !tbaa !29
  %876 = icmp eq i64 %875, 1
  %877 = icmp slt i64 %875, 1
  %878 = add i64 %872, 1
  %879 = select i1 %877, i64 %866, i64 %872
  %880 = select i1 %877, i64 %878, i64 %867
  br i1 %876, label %881, label %865, !llvm.loop !67

881:                                              ; preds = %869
  %882 = icmp sgt i64 %872, -1
  br i1 %882, label %883, label %.loopexit.i161

883:                                              ; preds = %881
  %884 = getelementptr inbounds nuw i8, ptr %667, i64 16
  %885 = load ptr, ptr %884, align 8, !tbaa !46
  %886 = mul i64 %872, %850
  %887 = getelementptr inbounds i8, ptr %885, i64 %886
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %26, ptr align 1 %887, i64 %850, i1 false)
  br label %buchar_sparsematrix_get.exit162

.loopexit.i161:                                   ; preds = %865, %881
  call void @llvm.memset.p0.i64(ptr nonnull align 8 %26, i8 0, i64 %850, i1 false)
  br label %buchar_sparsematrix_get.exit162

buchar_sparsematrix_get.exit162:                  ; preds = %883, %.loopexit.i161
  %.0..0..0..fca.0.load62 = load double, ptr %26, align 8
  %.8..8..8..fca.1.gep64.sroa_idx = getelementptr inbounds nuw i8, ptr %26, i64 8
  %.8..8..8..fca.1.load65 = load double, ptr %.8..8..8..fca.1.gep64.sroa_idx, align 8
  %888 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.0..0..0..fca.0.load62) #27
  %889 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.8..8..8..fca.1.load65) #27
  %putchar.i163 = tail call i32 @putchar(i32 105)
  %putchar.i164 = tail call i32 @putchar(i32 10)
  %890 = tail call ptr @buchar_sparsearray_new(i64 2, i64 8)
  %891 = getelementptr inbounds nuw i8, ptr %890, i64 16
  %892 = load ptr, ptr %891, align 8, !tbaa !24
  store i64 2, ptr %892, align 8, !tbaa !29
  %893 = getelementptr inbounds nuw i8, ptr %892, i64 8
  store i64 2, ptr %893, align 8, !tbaa !29
  store ptr %890, ptr @__bucle.src.5.reals, align 8
  store i64 1, ptr %27, align 8
  %894 = getelementptr inbounds nuw i8, ptr %27, i64 8
  store i64 0, ptr %894, align 8
  store double 1.450000e+01, ptr %28, align 8
  call void @buchar_sparsearray_add(ptr nonnull %890, ptr nonnull %27, ptr nonnull %28)
  %895 = load ptr, ptr @__bucle.src.5.reals, align 8
  %896 = getelementptr inbounds nuw i8, ptr %895, i64 32
  %897 = load i64, ptr %896, align 8, !tbaa !30
  %898 = tail call fastcc ptr @buchar_sparsematrix_new(i64 noundef 2, i64 noundef 2, i64 noundef 16)
  %899 = icmp eq i64 %897, 0
  br i1 %899, label %buchar_sparsematrix_finalize.specialized.3.exit, label %900

900:                                              ; preds = %buchar_sparsematrix_get.exit162
  %901 = load ptr, ptr %895, align 8, !tbaa !33
  %902 = load ptr, ptr %898, align 8, !tbaa !34
  %903 = icmp sgt i64 %897, 0
  br i1 %903, label %.preheader6.i173, label %.loopexit7.i165

.preheader6.i173:                                 ; preds = %900, %916
  %904 = phi i64 [ %921, %916 ], [ 0, %900 ]
  %905 = shl i64 %904, 4
  %906 = getelementptr inbounds i8, ptr %901, i64 %905
  %907 = load i64, ptr %906, align 8, !tbaa !29
  %908 = icmp slt i64 %907, 0
  br i1 %908, label %915, label %909

909:                                              ; preds = %.preheader6.i173
  %910 = getelementptr i8, ptr %906, i64 8
  %911 = load i64, ptr %910, align 8, !tbaa !29
  %912 = icmp samesign ult i64 %907, 2
  %913 = icmp ult i64 %911, 2
  %914 = select i1 %912, i1 %913, i1 false
  br i1 %914, label %916, label %915

915:                                              ; preds = %909, %.preheader6.i173
  tail call void @buchar_sparse_coord_error() #27
  unreachable

916:                                              ; preds = %909
  %917 = getelementptr i64, ptr %902, i64 %907
  %918 = getelementptr i8, ptr %917, i64 8
  %919 = load i64, ptr %918, align 8, !tbaa !29
  %920 = add i64 %919, 1
  store i64 %920, ptr %918, align 8, !tbaa !29
  %921 = add nuw nsw i64 %904, 1
  %922 = icmp eq i64 %921, %897
  br i1 %922, label %.loopexit7.i165, label %.preheader6.i173, !llvm.loop !94

.loopexit7.i165:                                  ; preds = %916, %900
  %923 = load i64, ptr %902, align 8, !tbaa !29
  br label %924

924:                                              ; preds = %924, %.loopexit7.i165
  %925 = phi i64 [ %930, %924 ], [ %923, %.loopexit7.i165 ]
  %926 = phi i64 [ %927, %924 ], [ 0, %.loopexit7.i165 ]
  %927 = add nuw nsw i64 %926, 1
  %928 = getelementptr inbounds nuw i64, ptr %902, i64 %927
  %929 = load i64, ptr %928, align 8, !tbaa !29
  %930 = add i64 %929, %925
  store i64 %930, ptr %928, align 8, !tbaa !29
  %931 = icmp eq i64 %927, 2
  br i1 %931, label %932, label %924, !llvm.loop !95

932:                                              ; preds = %924
  %933 = icmp slt i64 %897, 0
  br i1 %933, label %934, label %935

934:                                              ; preds = %932
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.80, i64 noundef %897) #27
  unreachable

935:                                              ; preds = %932
  %936 = icmp samesign ugt i64 %897, 2305843009213693951
  br i1 %936, label %937, label %938

937:                                              ; preds = %935
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.80, i64 noundef %897) #27
  unreachable

938:                                              ; preds = %935
  %939 = tail call ptr @calloc(i64 noundef %897, i64 noundef 8) #28
  %940 = icmp eq ptr %939, null
  br i1 %940, label %941, label %942

941:                                              ; preds = %938
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.80) #27
  unreachable

942:                                              ; preds = %938
  %943 = icmp samesign ugt i64 %897, 1152921504606846975
  br i1 %943, label %944, label %945

944:                                              ; preds = %942
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.80, i64 noundef %897) #27
  unreachable

945:                                              ; preds = %942
  %946 = tail call ptr @calloc(i64 noundef %897, i64 noundef 16) #28
  %947 = icmp eq ptr %946, null
  br i1 %947, label %948, label %949

948:                                              ; preds = %945
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.80) #27
  unreachable

949:                                              ; preds = %945
  %950 = tail call dereferenceable_or_null(24) ptr @calloc(i64 noundef 3, i64 noundef 8) #28
  %951 = icmp eq ptr %950, null
  br i1 %951, label %952, label %953

952:                                              ; preds = %949
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.80) #27
  unreachable

953:                                              ; preds = %949
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(24) %950, ptr noundef nonnull align 1 dereferenceable(24) %902, i64 24, i1 false)
  %954 = getelementptr inbounds nuw i8, ptr %895, i64 8
  %955 = load ptr, ptr %954, align 8, !tbaa !39
  br label %960

956:                                              ; preds = %960
  %957 = tail call dereferenceable_or_null(24) ptr @calloc(i64 noundef 3, i64 noundef 8) #28
  %958 = icmp eq ptr %957, null
  br i1 %958, label %959, label %.preheader5.i166

959:                                              ; preds = %956
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.80) #27
  unreachable

960:                                              ; preds = %960, %953
  %961 = phi i64 [ 0, %953 ], [ %977, %960 ]
  %962 = shl i64 %961, 4
  %963 = getelementptr inbounds i8, ptr %901, i64 %962
  %964 = load i64, ptr %963, align 8, !tbaa !29
  %965 = getelementptr inbounds i64, ptr %950, i64 %964
  %966 = load i64, ptr %965, align 8, !tbaa !29
  %967 = add i64 %966, 1
  store i64 %967, ptr %965, align 8, !tbaa !29
  %968 = getelementptr i8, ptr %963, i64 8
  %969 = load i64, ptr %968, align 8, !tbaa !29
  %970 = getelementptr inbounds i64, ptr %939, i64 %966
  store i64 %969, ptr %970, align 8, !tbaa !29
  %971 = shl i64 %961, 3
  %972 = getelementptr inbounds i8, ptr %955, i64 %971
  %973 = load double, ptr %972, align 1, !noalias !96
  %974 = shl i64 %966, 4
  %975 = getelementptr inbounds i8, ptr %946, i64 %974
  store double %973, ptr %975, align 1
  %976 = getelementptr inbounds nuw i8, ptr %975, i64 8
  store double 0.000000e+00, ptr %976, align 1
  %977 = add nuw nsw i64 %961, 1
  %978 = icmp eq i64 %977, %897
  br i1 %978, label %956, label %960, !llvm.loop !99

.loopexit1.i168:                                  ; preds = %1075, %.loopexit3.i167
  %979 = phi i64 [ %988, %.loopexit3.i167 ], [ %1076, %1075 ]
  %980 = icmp eq i64 %989, 2
  br i1 %980, label %981, label %.preheader5.i166, !llvm.loop !100

981:                                              ; preds = %.loopexit1.i168
  %982 = getelementptr inbounds nuw i8, ptr %957, i64 16
  store i64 %979, ptr %982, align 8, !tbaa !29
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(24) %902, ptr noundef nonnull align 1 dereferenceable(24) %957, i64 24, i1 false)
  tail call void @free(ptr noundef %957)
  tail call void @free(ptr noundef %950)
  %983 = getelementptr inbounds nuw i8, ptr %898, i64 8
  store ptr %939, ptr %983, align 8, !tbaa !45
  %984 = getelementptr inbounds nuw i8, ptr %898, i64 16
  store ptr %946, ptr %984, align 8, !tbaa !46
  %985 = getelementptr inbounds nuw i8, ptr %898, i64 40
  store i64 %979, ptr %985, align 8, !tbaa !31
  br label %buchar_sparsematrix_finalize.specialized.3.exit

.preheader5.i166:                                 ; preds = %956, %.loopexit1.i168
  %986 = phi i64 [ %991, %.loopexit1.i168 ], [ %923, %956 ]
  %987 = phi i64 [ 1, %.loopexit1.i168 ], [ 0, %956 ]
  %988 = phi i64 [ %979, %.loopexit1.i168 ], [ 0, %956 ]
  %989 = add nuw nsw i64 %987, 1
  %990 = getelementptr inbounds nuw i64, ptr %902, i64 %989
  %991 = load i64, ptr %990, align 8, !tbaa !29
  %992 = getelementptr inbounds nuw i64, ptr %957, i64 %987
  store i64 %988, ptr %992, align 8, !tbaa !29
  %993 = icmp slt i64 %986, %991
  br i1 %993, label %.preheader4.i170, label %.loopexit3.i167

.preheader4.i170:                                 ; preds = %.preheader5.i166, %.loopexit.i171
  %994 = phi i64 [ %1017, %.loopexit.i171 ], [ %986, %.preheader5.i166 ]
  %995 = icmp sgt i64 %994, %986
  br i1 %995, label %996, label %.loopexit.i171

996:                                              ; preds = %.preheader4.i170
  %997 = getelementptr inbounds i64, ptr %939, i64 %994
  %998 = load i64, ptr %997, align 8, !tbaa !29
  br label %999

999:                                              ; preds = %1005, %996
  %1000 = phi i64 [ %1001, %1005 ], [ %994, %996 ]
  %1001 = add nsw i64 %1000, -1
  %1002 = getelementptr inbounds i64, ptr %939, i64 %1001
  %1003 = load i64, ptr %1002, align 8, !tbaa !29
  %1004 = icmp slt i64 %998, %1003
  br i1 %1004, label %1005, label %.loopexit.i171

1005:                                             ; preds = %999
  %1006 = getelementptr inbounds i64, ptr %939, i64 %1000
  store i64 %1003, ptr %1006, align 8, !tbaa !29
  store i64 %998, ptr %1002, align 8, !tbaa !29
  %1007 = shl i64 %1000, 4
  %1008 = getelementptr inbounds i8, ptr %946, i64 %1007
  %1009 = load i64, ptr %1008, align 1, !noalias !101
  %1010 = getelementptr inbounds nuw i8, ptr %1008, i64 8
  %1011 = load i64, ptr %1010, align 1, !noalias !101
  %1012 = shl i64 %1001, 4
  %1013 = getelementptr inbounds i8, ptr %946, i64 %1012
  %1014 = getelementptr inbounds nuw i8, ptr %1013, i64 8
  %1015 = load <2 x i64>, ptr %1013, align 1, !noalias !50
  store <2 x i64> %1015, ptr %1008, align 1
  store i64 %1009, ptr %1013, align 1
  store i64 %1011, ptr %1014, align 1
  %1016 = icmp sgt i64 %1001, %986
  br i1 %1016, label %999, label %.loopexit.i171, !llvm.loop !104

.loopexit.i171:                                   ; preds = %1005, %999, %.preheader4.i170
  %1017 = add nsw i64 %994, 1
  %1018 = icmp eq i64 %1017, %991
  br i1 %1018, label %.preheader2.i172, label %.preheader4.i170, !llvm.loop !105

.loopexit3.i167:                                  ; preds = %1053, %.preheader5.i166
  %1019 = phi i64 [ %988, %.preheader5.i166 ], [ %1054, %1053 ]
  %1020 = icmp slt i64 %988, %1019
  br i1 %1020, label %.preheader.i169, label %.loopexit1.i168

.preheader2.i172:                                 ; preds = %.loopexit.i171, %1053
  %1021 = phi i64 [ %1055, %1053 ], [ %986, %.loopexit.i171 ]
  %1022 = phi i64 [ %1054, %1053 ], [ %988, %.loopexit.i171 ]
  %1023 = getelementptr inbounds i64, ptr %939, i64 %1021
  %1024 = load i64, ptr %1023, align 8, !tbaa !29
  %1025 = shl i64 %1021, 4
  %1026 = getelementptr inbounds i8, ptr %946, i64 %1025
  %1027 = load double, ptr %1026, align 1, !noalias !106
  %1028 = getelementptr inbounds nuw i8, ptr %1026, i64 8
  %1029 = load double, ptr %1028, align 1, !noalias !106
  %1030 = icmp sgt i64 %1022, %988
  br i1 %1030, label %1031, label %1047

1031:                                             ; preds = %.preheader2.i172
  %1032 = add nsw i64 %1022, -1
  %1033 = getelementptr inbounds i64, ptr %939, i64 %1032
  %1034 = load i64, ptr %1033, align 8, !tbaa !29
  %1035 = icmp eq i64 %1034, %1024
  br i1 %1035, label %1036, label %1047

1036:                                             ; preds = %1031
  %1037 = shl i64 %1032, 4
  %1038 = getelementptr inbounds i8, ptr %946, i64 %1037
  %1039 = load double, ptr %1038, align 1, !noalias !109
  %1040 = getelementptr inbounds nuw i8, ptr %1038, i64 8
  %1041 = load double, ptr %1040, align 1, !noalias !109
  %1042 = insertelement <2 x double> poison, double %1027, i64 0
  %1043 = insertelement <2 x double> %1042, double %1029, i64 1
  %1044 = insertelement <2 x double> poison, double %1039, i64 0
  %1045 = insertelement <2 x double> %1044, double %1041, i64 1
  %1046 = fadd <2 x double> %1043, %1045
  store <2 x double> %1046, ptr %1038, align 1
  br label %1053

1047:                                             ; preds = %1031, %.preheader2.i172
  %1048 = getelementptr inbounds i64, ptr %939, i64 %1022
  store i64 %1024, ptr %1048, align 8, !tbaa !29
  %1049 = shl i64 %1022, 4
  %1050 = getelementptr inbounds i8, ptr %946, i64 %1049
  store double %1027, ptr %1050, align 1
  %1051 = getelementptr inbounds nuw i8, ptr %1050, i64 8
  store double %1029, ptr %1051, align 1
  %1052 = add i64 %1022, 1
  br label %1053

1053:                                             ; preds = %1047, %1036
  %1054 = phi i64 [ %1052, %1047 ], [ %1022, %1036 ]
  %1055 = add nsw i64 %1021, 1
  %1056 = icmp eq i64 %1055, %991
  br i1 %1056, label %.loopexit3.i167, label %.preheader2.i172, !llvm.loop !112

.preheader.i169:                                  ; preds = %.loopexit3.i167, %1075
  %1057 = phi i64 [ %1077, %1075 ], [ %988, %.loopexit3.i167 ]
  %1058 = phi i64 [ %1076, %1075 ], [ %988, %.loopexit3.i167 ]
  %1059 = shl i64 %1057, 4
  %1060 = getelementptr inbounds i8, ptr %946, i64 %1059
  %1061 = load double, ptr %1060, align 1, !noalias !113
  %1062 = getelementptr inbounds nuw i8, ptr %1060, i64 8
  %1063 = load double, ptr %1062, align 1, !noalias !113
  %1064 = fcmp oeq double %1061, 0.000000e+00
  %1065 = fcmp oeq double %1063, 0.000000e+00
  %1066 = select i1 %1064, i1 %1065, i1 false
  br i1 %1066, label %1075, label %1067

1067:                                             ; preds = %.preheader.i169
  %1068 = getelementptr inbounds i64, ptr %939, i64 %1057
  %1069 = load i64, ptr %1068, align 8, !tbaa !29
  %1070 = getelementptr inbounds i64, ptr %939, i64 %1058
  store i64 %1069, ptr %1070, align 8, !tbaa !29
  %1071 = shl i64 %1058, 4
  %1072 = getelementptr inbounds i8, ptr %946, i64 %1071
  store double %1061, ptr %1072, align 1
  %1073 = getelementptr inbounds nuw i8, ptr %1072, i64 8
  store double %1063, ptr %1073, align 1
  %1074 = add i64 %1058, 1
  br label %1075

1075:                                             ; preds = %1067, %.preheader.i169
  %1076 = phi i64 [ %1074, %1067 ], [ %1058, %.preheader.i169 ]
  %1077 = add nsw i64 %1057, 1
  %1078 = icmp eq i64 %1077, %1019
  br i1 %1078, label %.loopexit1.i168, label %.preheader.i169, !llvm.loop !116

buchar_sparsematrix_finalize.specialized.3.exit:  ; preds = %buchar_sparsematrix_get.exit162, %981
  store ptr %898, ptr @__bucle.src.10.from_reals, align 8
  %1079 = getelementptr inbounds nuw i8, ptr %898, i64 48
  %1080 = load i64, ptr %1079, align 8, !tbaa !64
  %1081 = getelementptr inbounds nuw i8, ptr %898, i64 24
  %1082 = load i64, ptr %1081, align 8, !tbaa !65
  %1083 = icmp slt i64 %1082, 2
  br i1 %1083, label %1088, label %1084

1084:                                             ; preds = %buchar_sparsematrix_finalize.specialized.3.exit
  %1085 = getelementptr inbounds nuw i8, ptr %898, i64 32
  %1086 = load i64, ptr %1085, align 8, !tbaa !66
  %1087 = icmp sgt i64 %1086, 0
  br i1 %1087, label %1089, label %1088

1088:                                             ; preds = %1084, %buchar_sparsematrix_finalize.specialized.3.exit
  tail call void @buchar_sparse_index_error(i64 noundef 1, i64 noundef 0) #27
  unreachable

1089:                                             ; preds = %1084
  %1090 = load ptr, ptr %898, align 8, !tbaa !34
  %1091 = getelementptr inbounds nuw i8, ptr %1090, i64 8
  %1092 = load i64, ptr %1091, align 8, !tbaa !29
  %1093 = getelementptr i8, ptr %1090, i64 16
  %1094 = load i64, ptr %1093, align 8, !tbaa !29
  %1095 = getelementptr inbounds nuw i8, ptr %898, i64 8
  br label %1096

1096:                                             ; preds = %1100, %1089
  %1097 = phi i64 [ %1094, %1089 ], [ %1110, %1100 ]
  %1098 = phi i64 [ %1092, %1089 ], [ %1111, %1100 ]
  %1099 = icmp slt i64 %1098, %1097
  br i1 %1099, label %1100, label %.loopexit.i174

1100:                                             ; preds = %1096
  %1101 = sub i64 %1097, %1098
  %1102 = sdiv i64 %1101, 2
  %1103 = add i64 %1102, %1098
  %1104 = load ptr, ptr %1095, align 8, !tbaa !45
  %1105 = getelementptr inbounds i64, ptr %1104, i64 %1103
  %1106 = load i64, ptr %1105, align 8, !tbaa !29
  %1107 = icmp eq i64 %1106, 0
  %1108 = icmp slt i64 %1106, 0
  %1109 = add i64 %1103, 1
  %1110 = select i1 %1108, i64 %1097, i64 %1103
  %1111 = select i1 %1108, i64 %1109, i64 %1098
  br i1 %1107, label %1112, label %1096, !llvm.loop !67

1112:                                             ; preds = %1100
  %1113 = icmp sgt i64 %1103, -1
  br i1 %1113, label %1114, label %.loopexit.i174

1114:                                             ; preds = %1112
  %1115 = getelementptr inbounds nuw i8, ptr %898, i64 16
  %1116 = load ptr, ptr %1115, align 8, !tbaa !46
  %1117 = mul i64 %1103, %1080
  %1118 = getelementptr inbounds i8, ptr %1116, i64 %1117
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %29, ptr align 1 %1118, i64 %1080, i1 false)
  br label %buchar_sparsematrix_get.exit175

.loopexit.i174:                                   ; preds = %1096, %1112
  call void @llvm.memset.p0.i64(ptr nonnull align 8 %29, i8 0, i64 %1080, i1 false)
  br label %buchar_sparsematrix_get.exit175

buchar_sparsematrix_get.exit175:                  ; preds = %1114, %.loopexit.i174
  %.0..0..0..fca.0.load = load double, ptr %29, align 8
  %.8..8..8..fca.1.gep.sroa_idx = getelementptr inbounds nuw i8, ptr %29, i64 8
  %.8..8..8..fca.1.load = load double, ptr %.8..8..8..fca.1.gep.sroa_idx, align 8
  %1119 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %.0..0..0..fca.0.load) #27
  %1120 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %.8..8..8..fca.1.load) #27
  %putchar.i176 = tail call i32 @putchar(i32 105)
  %putchar.i177 = tail call i32 @putchar(i32 10)
  %1121 = load ptr, ptr @__bucle.src.5.build, align 8
  %1122 = icmp eq ptr %1121, null
  br i1 %1122, label %bucle_arc_release.exit, label %do_release.i

do_release.i:                                     ; preds = %buchar_sparsematrix_get.exit175
  %hdr.i = getelementptr i8, ptr %1121, i64 -16
  %rc.i = load i64, ptr %hdr.i, align 4
  %rc1.i = add i64 %rc.i, -1
  store i64 %rc1.i, ptr %hdr.i, align 4
  %1123 = icmp eq i64 %rc1.i, 0
  br i1 %1123, label %do_free.i, label %bucle_arc_release.exit

do_free.i:                                        ; preds = %do_release.i
  %tidp.i = getelementptr i8, ptr %1121, i64 -8
  %tid.i = load i32, ptr %tidp.i, align 4
  %1124 = add i32 %tid.i, -1
  %1125 = icmp ult i32 %1124, 63
  br i1 %1125, label %lookup_desc.i, label %skip_dtor.i

lookup_desc.i:                                    ; preds = %do_free.i
  %idx.i = zext nneg i32 %tid.i to i64
  %slot.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i
  %desc.i = load ptr, ptr %slot.i, align 8
  %1126 = icmp eq ptr %desc.i, null
  br i1 %1126, label %skip_dtor.i, label %read_dtor.i

read_dtor.i:                                      ; preds = %lookup_desc.i
  %dtorp.i = getelementptr inbounds nuw i8, ptr %desc.i, i64 16
  %dtor.i = load ptr, ptr %dtorp.i, align 8
  %1127 = icmp eq ptr %dtor.i, null
  br i1 %1127, label %skip_dtor.i, label %call_dtor.i

call_dtor.i:                                      ; preds = %read_dtor.i
  tail call void %dtor.i(ptr nonnull %1121)
  br label %skip_dtor.i

skip_dtor.i:                                      ; preds = %call_dtor.i, %read_dtor.i, %lookup_desc.i, %do_free.i
  tail call void @free(ptr %hdr.i)
  br label %bucle_arc_release.exit

bucle_arc_release.exit:                           ; preds = %buchar_sparsematrix_get.exit175, %do_release.i, %skip_dtor.i
  %1128 = load ptr, ptr @__bucle.src.10.build_copy, align 8
  %1129 = icmp eq ptr %1128, null
  br i1 %1129, label %bucle_arc_release.exit194, label %do_release.i178

do_release.i178:                                  ; preds = %bucle_arc_release.exit
  %hdr.i179 = getelementptr i8, ptr %1128, i64 -16
  %rc.i180 = load i64, ptr %hdr.i179, align 4
  %rc1.i181 = add i64 %rc.i180, -1
  store i64 %rc1.i181, ptr %hdr.i179, align 4
  %1130 = icmp eq i64 %rc1.i181, 0
  br i1 %1130, label %do_free.i182, label %bucle_arc_release.exit194

do_free.i182:                                     ; preds = %do_release.i178
  %tidp.i183 = getelementptr i8, ptr %1128, i64 -8
  %tid.i184 = load i32, ptr %tidp.i183, align 4
  %1131 = add i32 %tid.i184, -1
  %1132 = icmp ult i32 %1131, 63
  br i1 %1132, label %lookup_desc.i186, label %skip_dtor.i185

lookup_desc.i186:                                 ; preds = %do_free.i182
  %idx.i187 = zext nneg i32 %tid.i184 to i64
  %slot.i188 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i187
  %desc.i189 = load ptr, ptr %slot.i188, align 8
  %1133 = icmp eq ptr %desc.i189, null
  br i1 %1133, label %skip_dtor.i185, label %read_dtor.i190

read_dtor.i190:                                   ; preds = %lookup_desc.i186
  %dtorp.i191 = getelementptr inbounds nuw i8, ptr %desc.i189, i64 16
  %dtor.i192 = load ptr, ptr %dtorp.i191, align 8
  %1134 = icmp eq ptr %dtor.i192, null
  br i1 %1134, label %skip_dtor.i185, label %call_dtor.i193

call_dtor.i193:                                   ; preds = %read_dtor.i190
  tail call void %dtor.i192(ptr nonnull %1128)
  br label %skip_dtor.i185

skip_dtor.i185:                                   ; preds = %call_dtor.i193, %read_dtor.i190, %lookup_desc.i186, %do_free.i182
  tail call void @free(ptr %hdr.i179)
  br label %bucle_arc_release.exit194

bucle_arc_release.exit194:                        ; preds = %bucle_arc_release.exit, %do_release.i178, %skip_dtor.i185
  %1135 = load ptr, ptr @__bucle.src.12.matrix_value, align 8
  %1136 = icmp eq ptr %1135, null
  br i1 %1136, label %bucle_arc_release.exit211, label %do_release.i195

do_release.i195:                                  ; preds = %bucle_arc_release.exit194
  %hdr.i196 = getelementptr i8, ptr %1135, i64 -16
  %rc.i197 = load i64, ptr %hdr.i196, align 4
  %rc1.i198 = add i64 %rc.i197, -1
  store i64 %rc1.i198, ptr %hdr.i196, align 4
  %1137 = icmp eq i64 %rc1.i198, 0
  br i1 %1137, label %do_free.i199, label %bucle_arc_release.exit211

do_free.i199:                                     ; preds = %do_release.i195
  %tidp.i200 = getelementptr i8, ptr %1135, i64 -8
  %tid.i201 = load i32, ptr %tidp.i200, align 4
  %1138 = add i32 %tid.i201, -1
  %1139 = icmp ult i32 %1138, 63
  br i1 %1139, label %lookup_desc.i203, label %skip_dtor.i202

lookup_desc.i203:                                 ; preds = %do_free.i199
  %idx.i204 = zext nneg i32 %tid.i201 to i64
  %slot.i205 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i204
  %desc.i206 = load ptr, ptr %slot.i205, align 8
  %1140 = icmp eq ptr %desc.i206, null
  br i1 %1140, label %skip_dtor.i202, label %read_dtor.i207

read_dtor.i207:                                   ; preds = %lookup_desc.i203
  %dtorp.i208 = getelementptr inbounds nuw i8, ptr %desc.i206, i64 16
  %dtor.i209 = load ptr, ptr %dtorp.i208, align 8
  %1141 = icmp eq ptr %dtor.i209, null
  br i1 %1141, label %skip_dtor.i202, label %call_dtor.i210

call_dtor.i210:                                   ; preds = %read_dtor.i207
  tail call void %dtor.i209(ptr nonnull %1135)
  br label %skip_dtor.i202

skip_dtor.i202:                                   ; preds = %call_dtor.i210, %read_dtor.i207, %lookup_desc.i203, %do_free.i199
  tail call void @free(ptr %hdr.i196)
  br label %bucle_arc_release.exit211

bucle_arc_release.exit211:                        ; preds = %bucle_arc_release.exit194, %do_release.i195, %skip_dtor.i202
  %1142 = load ptr, ptr @__bucle.src.6.copied, align 8
  %1143 = icmp eq ptr %1142, null
  br i1 %1143, label %bucle_arc_release.exit228, label %do_release.i212

do_release.i212:                                  ; preds = %bucle_arc_release.exit211
  %hdr.i213 = getelementptr i8, ptr %1142, i64 -16
  %rc.i214 = load i64, ptr %hdr.i213, align 4
  %rc1.i215 = add i64 %rc.i214, -1
  store i64 %rc1.i215, ptr %hdr.i213, align 4
  %1144 = icmp eq i64 %rc1.i215, 0
  br i1 %1144, label %do_free.i216, label %bucle_arc_release.exit228

do_free.i216:                                     ; preds = %do_release.i212
  %tidp.i217 = getelementptr i8, ptr %1142, i64 -8
  %tid.i218 = load i32, ptr %tidp.i217, align 4
  %1145 = add i32 %tid.i218, -1
  %1146 = icmp ult i32 %1145, 63
  br i1 %1146, label %lookup_desc.i220, label %skip_dtor.i219

lookup_desc.i220:                                 ; preds = %do_free.i216
  %idx.i221 = zext nneg i32 %tid.i218 to i64
  %slot.i222 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i221
  %desc.i223 = load ptr, ptr %slot.i222, align 8
  %1147 = icmp eq ptr %desc.i223, null
  br i1 %1147, label %skip_dtor.i219, label %read_dtor.i224

read_dtor.i224:                                   ; preds = %lookup_desc.i220
  %dtorp.i225 = getelementptr inbounds nuw i8, ptr %desc.i223, i64 16
  %dtor.i226 = load ptr, ptr %dtorp.i225, align 8
  %1148 = icmp eq ptr %dtor.i226, null
  br i1 %1148, label %skip_dtor.i219, label %call_dtor.i227

call_dtor.i227:                                   ; preds = %read_dtor.i224
  tail call void %dtor.i226(ptr nonnull %1142)
  br label %skip_dtor.i219

skip_dtor.i219:                                   ; preds = %call_dtor.i227, %read_dtor.i224, %lookup_desc.i220, %do_free.i216
  tail call void @free(ptr %hdr.i213)
  br label %bucle_arc_release.exit228

bucle_arc_release.exit228:                        ; preds = %bucle_arc_release.exit211, %do_release.i212, %skip_dtor.i219
  %1149 = load ptr, ptr @__bucle.src.12.replacements, align 8
  %1150 = icmp eq ptr %1149, null
  br i1 %1150, label %bucle_arc_release.exit245, label %do_release.i229

do_release.i229:                                  ; preds = %bucle_arc_release.exit228
  %hdr.i230 = getelementptr i8, ptr %1149, i64 -16
  %rc.i231 = load i64, ptr %hdr.i230, align 4
  %rc1.i232 = add i64 %rc.i231, -1
  store i64 %rc1.i232, ptr %hdr.i230, align 4
  %1151 = icmp eq i64 %rc1.i232, 0
  br i1 %1151, label %do_free.i233, label %bucle_arc_release.exit245

do_free.i233:                                     ; preds = %do_release.i229
  %tidp.i234 = getelementptr i8, ptr %1149, i64 -8
  %tid.i235 = load i32, ptr %tidp.i234, align 4
  %1152 = add i32 %tid.i235, -1
  %1153 = icmp ult i32 %1152, 63
  br i1 %1153, label %lookup_desc.i237, label %skip_dtor.i236

lookup_desc.i237:                                 ; preds = %do_free.i233
  %idx.i238 = zext nneg i32 %tid.i235 to i64
  %slot.i239 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i238
  %desc.i240 = load ptr, ptr %slot.i239, align 8
  %1154 = icmp eq ptr %desc.i240, null
  br i1 %1154, label %skip_dtor.i236, label %read_dtor.i241

read_dtor.i241:                                   ; preds = %lookup_desc.i237
  %dtorp.i242 = getelementptr inbounds nuw i8, ptr %desc.i240, i64 16
  %dtor.i243 = load ptr, ptr %dtorp.i242, align 8
  %1155 = icmp eq ptr %dtor.i243, null
  br i1 %1155, label %skip_dtor.i236, label %call_dtor.i244

call_dtor.i244:                                   ; preds = %read_dtor.i241
  tail call void %dtor.i243(ptr nonnull %1149)
  br label %skip_dtor.i236

skip_dtor.i236:                                   ; preds = %call_dtor.i244, %read_dtor.i241, %lookup_desc.i237, %do_free.i233
  tail call void @free(ptr %hdr.i230)
  br label %bucle_arc_release.exit245

bucle_arc_release.exit245:                        ; preds = %bucle_arc_release.exit228, %do_release.i229, %skip_dtor.i236
  %1156 = load ptr, ptr @__bucle.src.8.integers, align 8
  %1157 = icmp eq ptr %1156, null
  br i1 %1157, label %bucle_arc_release.exit262, label %do_release.i246

do_release.i246:                                  ; preds = %bucle_arc_release.exit245
  %hdr.i247 = getelementptr i8, ptr %1156, i64 -16
  %rc.i248 = load i64, ptr %hdr.i247, align 4
  %rc1.i249 = add i64 %rc.i248, -1
  store i64 %rc1.i249, ptr %hdr.i247, align 4
  %1158 = icmp eq i64 %rc1.i249, 0
  br i1 %1158, label %do_free.i250, label %bucle_arc_release.exit262

do_free.i250:                                     ; preds = %do_release.i246
  %tidp.i251 = getelementptr i8, ptr %1156, i64 -8
  %tid.i252 = load i32, ptr %tidp.i251, align 4
  %1159 = add i32 %tid.i252, -1
  %1160 = icmp ult i32 %1159, 63
  br i1 %1160, label %lookup_desc.i254, label %skip_dtor.i253

lookup_desc.i254:                                 ; preds = %do_free.i250
  %idx.i255 = zext nneg i32 %tid.i252 to i64
  %slot.i256 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i255
  %desc.i257 = load ptr, ptr %slot.i256, align 8
  %1161 = icmp eq ptr %desc.i257, null
  br i1 %1161, label %skip_dtor.i253, label %read_dtor.i258

read_dtor.i258:                                   ; preds = %lookup_desc.i254
  %dtorp.i259 = getelementptr inbounds nuw i8, ptr %desc.i257, i64 16
  %dtor.i260 = load ptr, ptr %dtorp.i259, align 8
  %1162 = icmp eq ptr %dtor.i260, null
  br i1 %1162, label %skip_dtor.i253, label %call_dtor.i261

call_dtor.i261:                                   ; preds = %read_dtor.i258
  tail call void %dtor.i260(ptr nonnull %1156)
  br label %skip_dtor.i253

skip_dtor.i253:                                   ; preds = %call_dtor.i261, %read_dtor.i258, %lookup_desc.i254, %do_free.i250
  tail call void @free(ptr %hdr.i247)
  br label %bucle_arc_release.exit262

bucle_arc_release.exit262:                        ; preds = %bucle_arc_release.exit245, %do_release.i246, %skip_dtor.i253
  %1163 = load ptr, ptr @__bucle.src.13.from_integers, align 8
  %1164 = icmp eq ptr %1163, null
  br i1 %1164, label %bucle_arc_release.exit279, label %do_release.i263

do_release.i263:                                  ; preds = %bucle_arc_release.exit262
  %hdr.i264 = getelementptr i8, ptr %1163, i64 -16
  %rc.i265 = load i64, ptr %hdr.i264, align 4
  %rc1.i266 = add i64 %rc.i265, -1
  store i64 %rc1.i266, ptr %hdr.i264, align 4
  %1165 = icmp eq i64 %rc1.i266, 0
  br i1 %1165, label %do_free.i267, label %bucle_arc_release.exit279

do_free.i267:                                     ; preds = %do_release.i263
  %tidp.i268 = getelementptr i8, ptr %1163, i64 -8
  %tid.i269 = load i32, ptr %tidp.i268, align 4
  %1166 = add i32 %tid.i269, -1
  %1167 = icmp ult i32 %1166, 63
  br i1 %1167, label %lookup_desc.i271, label %skip_dtor.i270

lookup_desc.i271:                                 ; preds = %do_free.i267
  %idx.i272 = zext nneg i32 %tid.i269 to i64
  %slot.i273 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i272
  %desc.i274 = load ptr, ptr %slot.i273, align 8
  %1168 = icmp eq ptr %desc.i274, null
  br i1 %1168, label %skip_dtor.i270, label %read_dtor.i275

read_dtor.i275:                                   ; preds = %lookup_desc.i271
  %dtorp.i276 = getelementptr inbounds nuw i8, ptr %desc.i274, i64 16
  %dtor.i277 = load ptr, ptr %dtorp.i276, align 8
  %1169 = icmp eq ptr %dtor.i277, null
  br i1 %1169, label %skip_dtor.i270, label %call_dtor.i278

call_dtor.i278:                                   ; preds = %read_dtor.i275
  tail call void %dtor.i277(ptr nonnull %1163)
  br label %skip_dtor.i270

skip_dtor.i270:                                   ; preds = %call_dtor.i278, %read_dtor.i275, %lookup_desc.i271, %do_free.i267
  tail call void @free(ptr %hdr.i264)
  br label %bucle_arc_release.exit279

bucle_arc_release.exit279:                        ; preds = %bucle_arc_release.exit262, %do_release.i263, %skip_dtor.i270
  %1170 = load ptr, ptr @__bucle.src.5.reals, align 8
  %1171 = icmp eq ptr %1170, null
  br i1 %1171, label %bucle_arc_release.exit296, label %do_release.i280

do_release.i280:                                  ; preds = %bucle_arc_release.exit279
  %hdr.i281 = getelementptr i8, ptr %1170, i64 -16
  %rc.i282 = load i64, ptr %hdr.i281, align 4
  %rc1.i283 = add i64 %rc.i282, -1
  store i64 %rc1.i283, ptr %hdr.i281, align 4
  %1172 = icmp eq i64 %rc1.i283, 0
  br i1 %1172, label %do_free.i284, label %bucle_arc_release.exit296

do_free.i284:                                     ; preds = %do_release.i280
  %tidp.i285 = getelementptr i8, ptr %1170, i64 -8
  %tid.i286 = load i32, ptr %tidp.i285, align 4
  %1173 = add i32 %tid.i286, -1
  %1174 = icmp ult i32 %1173, 63
  br i1 %1174, label %lookup_desc.i288, label %skip_dtor.i287

lookup_desc.i288:                                 ; preds = %do_free.i284
  %idx.i289 = zext nneg i32 %tid.i286 to i64
  %slot.i290 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i289
  %desc.i291 = load ptr, ptr %slot.i290, align 8
  %1175 = icmp eq ptr %desc.i291, null
  br i1 %1175, label %skip_dtor.i287, label %read_dtor.i292

read_dtor.i292:                                   ; preds = %lookup_desc.i288
  %dtorp.i293 = getelementptr inbounds nuw i8, ptr %desc.i291, i64 16
  %dtor.i294 = load ptr, ptr %dtorp.i293, align 8
  %1176 = icmp eq ptr %dtor.i294, null
  br i1 %1176, label %skip_dtor.i287, label %call_dtor.i295

call_dtor.i295:                                   ; preds = %read_dtor.i292
  tail call void %dtor.i294(ptr nonnull %1170)
  br label %skip_dtor.i287

skip_dtor.i287:                                   ; preds = %call_dtor.i295, %read_dtor.i292, %lookup_desc.i288, %do_free.i284
  tail call void @free(ptr %hdr.i281)
  br label %bucle_arc_release.exit296

bucle_arc_release.exit296:                        ; preds = %bucle_arc_release.exit279, %do_release.i280, %skip_dtor.i287
  %1177 = load ptr, ptr @__bucle.src.10.from_reals, align 8
  %1178 = icmp eq ptr %1177, null
  br i1 %1178, label %bucle_arc_release.exit313, label %do_release.i297

do_release.i297:                                  ; preds = %bucle_arc_release.exit296
  %hdr.i298 = getelementptr i8, ptr %1177, i64 -16
  %rc.i299 = load i64, ptr %hdr.i298, align 4
  %rc1.i300 = add i64 %rc.i299, -1
  store i64 %rc1.i300, ptr %hdr.i298, align 4
  %1179 = icmp eq i64 %rc1.i300, 0
  br i1 %1179, label %do_free.i301, label %bucle_arc_release.exit313

do_free.i301:                                     ; preds = %do_release.i297
  %tidp.i302 = getelementptr i8, ptr %1177, i64 -8
  %tid.i303 = load i32, ptr %tidp.i302, align 4
  %1180 = add i32 %tid.i303, -1
  %1181 = icmp ult i32 %1180, 63
  br i1 %1181, label %lookup_desc.i305, label %skip_dtor.i304

lookup_desc.i305:                                 ; preds = %do_free.i301
  %idx.i306 = zext nneg i32 %tid.i303 to i64
  %slot.i307 = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i306
  %desc.i308 = load ptr, ptr %slot.i307, align 8
  %1182 = icmp eq ptr %desc.i308, null
  br i1 %1182, label %skip_dtor.i304, label %read_dtor.i309

read_dtor.i309:                                   ; preds = %lookup_desc.i305
  %dtorp.i310 = getelementptr inbounds nuw i8, ptr %desc.i308, i64 16
  %dtor.i311 = load ptr, ptr %dtorp.i310, align 8
  %1183 = icmp eq ptr %dtor.i311, null
  br i1 %1183, label %skip_dtor.i304, label %call_dtor.i312

call_dtor.i312:                                   ; preds = %read_dtor.i309
  tail call void %dtor.i311(ptr nonnull %1177)
  br label %skip_dtor.i304

skip_dtor.i304:                                   ; preds = %call_dtor.i312, %read_dtor.i309, %lookup_desc.i305, %do_free.i301
  tail call void @free(ptr %hdr.i298)
  br label %bucle_arc_release.exit313

bucle_arc_release.exit313:                        ; preds = %bucle_arc_release.exit296, %do_release.i297, %skip_dtor.i304
  ret i64 0
}

; Function Attrs: nofree nounwind uwtable
define void @write_newline() local_unnamed_addr #1 {
entry:
  %putchar = tail call i32 @putchar(i32 10)
  ret void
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
  tail call void @free(ptr %hdr)
  br label %exit

exit:                                             ; preds = %skip_dtor, %do_release, %entry
  ret void
}

; Function Attrs: nofree nounwind
declare dso_local noundef i32 @printf(ptr noundef readonly captures(none), ...) local_unnamed_addr #2

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_i64_noeol(i64 noundef %0) local_unnamed_addr #3 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.116, i64 noundef %0) #27
  ret void
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_f64_noeol(double noundef %0) local_unnamed_addr #3 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %0) #27
  ret void
}

; Function Attrs: nofree noreturn
declare dso_local void @exit(i32 noundef) local_unnamed_addr #4

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @buchar_linalg_extent_error(ptr noundef %0, ptr noundef %1, i64 noundef %2, i64 noundef %3) local_unnamed_addr #5 {
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.134, ptr noundef nonnull @.str.2.112) #27
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.134, ptr noundef %0) #27
  %7 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.134, ptr noundef nonnull @.str.17) #27
  %8 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.134, ptr noundef %1) #27
  %9 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.134, ptr noundef nonnull @.str.18) #27
  %10 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.116, i64 noundef %3) #27
  %11 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.134, ptr noundef nonnull @.str.19) #27
  %12 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.116, i64 noundef %2) #27
  %putchar = tail call i32 @putchar(i32 10)
  tail call void @exit(i32 noundef 1) #29
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @buchar_sparse_index_error(i64 noundef %0, i64 noundef %1) local_unnamed_addr #5 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.134, ptr noundef nonnull @.str.30) #27
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.116, i64 noundef %0) #27
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.134, ptr noundef nonnull @.str.31) #27
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.116, i64 noundef %1) #27
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str)
  tail call void @exit(i32 noundef 1) #29
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @buchar_sparse_absent_error(i64 noundef %0, i64 noundef %1) local_unnamed_addr #5 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.134, ptr noundef nonnull @.str.33) #27
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.116, i64 noundef %0) #27
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.134, ptr noundef nonnull @.str.31) #27
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.116, i64 noundef %1) #27
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.155)
  tail call void @exit(i32 noundef 1) #29
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @buchar_sparse_coord_error() local_unnamed_addr #5 {
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.156)
  tail call void @exit(i32 noundef 1) #29
  unreachable
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_complex_noeol(double noundef %0, double noundef %1) local_unnamed_addr #3 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.1.41, double noundef %0) #27
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2.42, double noundef %1) #27
  %putchar = tail call i32 @putchar(i32 105)
  ret void
}

; Function Attrs: nounwind uwtable
define internal void @buchar_dynarray_arc_destructor(ptr noundef readonly captures(address) %0) #6 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %3 = load ptr, ptr %2, align 8, !tbaa !68
  %4 = load ptr, ptr %0, align 8, !tbaa !68
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %6 = load i64, ptr %5, align 8, !tbaa !29
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %8 = load i64, ptr %7, align 8, !tbaa !29
  %.not.i = icmp ne ptr %3, null
  %9 = icmp sgt i64 %6, 0
  %or.cond.i = and i1 %.not.i, %9
  br i1 %or.cond.i, label %body.i, label %buchar_arc_elems_release_n.exit

body.i:                                           ; preds = %1, %body.i
  %j1.i = phi i64 [ %11, %body.i ], [ 0, %1 ]
  %10 = mul i64 %j1.i, %8
  %slot.i = getelementptr i8, ptr %4, i64 %10
  tail call void %3(i64 2, ptr %slot.i) #27
  %11 = add nuw nsw i64 %j1.i, 1
  %exitcond.not.i = icmp eq i64 %11, %6
  br i1 %exitcond.not.i, label %buchar_arc_elems_release_n.exit.loopexit, label %body.i

buchar_arc_elems_release_n.exit.loopexit:         ; preds = %body.i
  %.pre = load ptr, ptr %0, align 8, !tbaa !68
  br label %buchar_arc_elems_release_n.exit

buchar_arc_elems_release_n.exit:                  ; preds = %buchar_arc_elems_release_n.exit.loopexit, %1
  %12 = phi ptr [ %.pre, %buchar_arc_elems_release_n.exit.loopexit ], [ %4, %1 ]
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %14 = load i64, ptr %13, align 8, !tbaa !29
  %15 = shl i64 %14, 3
  %16 = add i64 %15, 55
  %17 = and i64 %16, -16
  %18 = getelementptr inbounds i8, ptr %0, i64 %17
  %19 = icmp eq ptr %12, %18
  br i1 %19, label %21, label %20

20:                                               ; preds = %buchar_arc_elems_release_n.exit
  tail call void @free(ptr noundef %12)
  br label %21

21:                                               ; preds = %buchar_arc_elems_release_n.exit, %20
  ret void
}

; Function Attrs: mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite)
declare dso_local void @free(ptr allocptr noundef captures(none)) local_unnamed_addr #7

; Function Attrs: nofree nounwind uwtable
define dso_local range(i32 0, 64) i32 @bucle_arc_register_type(ptr noundef %0) local_unnamed_addr #8 {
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

; Function Attrs: mustprogress nofree nounwind willreturn memory(readwrite, argmem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local noalias noundef ptr @bucle_arc_alloc_zeroed(i32 noundef %0, i64 noundef %1) local_unnamed_addr #9 {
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
  %hdr = tail call ptr @calloc(i64 1, i64 %total)
  %8 = icmp eq ptr %hdr, null
  br i1 %8, label %common.ret, label %init

common.ret:                                       ; preds = %entry, %lookup, %alloc, %init
  %common.ret.op = phi ptr [ %payload, %init ], [ null, %alloc ], [ null, %lookup ], [ null, %entry ]
  ret ptr %common.ret.op

init:                                             ; preds = %alloc
  store i64 1, ptr %hdr, align 4
  %9 = getelementptr inbounds nuw i8, ptr %hdr, i64 8
  store i32 %0, ptr %9, align 4
  %payload = getelementptr i8, ptr %hdr, i64 16
  br label %common.ret
}

; Function Attrs: nofree nounwind uwtable
define dso_local nonnull ptr @buchar_dynarray_new_shaped(i64 noundef %0, i64 noundef %1, ptr noundef readonly captures(none) %2) local_unnamed_addr #8 {
  %4 = ptrtoint ptr %2 to i64
  %5 = icmp sgt i64 %0, 0
  br i1 %5, label %6, label %30

6:                                                ; preds = %3
  %7 = and i64 %0, 7
  %8 = icmp samesign ult i64 %0, 8
  br i1 %8, label %13, label %9

9:                                                ; preds = %6
  %10 = and i64 %0, 9223372036854775800
  br label %102

11:                                               ; preds = %102
  %12 = icmp eq i64 %7, 0
  br i1 %12, label %.loopexit6, label %13

13:                                               ; preds = %11, %6
  %14 = phi i64 [ 1, %6 ], [ %128, %11 ]
  %15 = phi i64 [ 0, %6 ], [ %10, %11 ]
  %16 = icmp ne i64 %7, 0
  tail call void @llvm.assume(i1 %16)
  br label %17

17:                                               ; preds = %17, %13
  %18 = phi i64 [ %23, %17 ], [ %14, %13 ]
  %19 = phi i64 [ %24, %17 ], [ %15, %13 ]
  %20 = phi i64 [ %25, %17 ], [ 0, %13 ]
  %21 = getelementptr inbounds nuw i64, ptr %2, i64 %19
  %22 = load i64, ptr %21, align 8, !tbaa !29
  %23 = mul i64 %22, %18
  %24 = add nuw nsw i64 %19, 1
  %25 = add nuw nsw i64 %20, 1
  %26 = icmp eq i64 %25, %7
  br i1 %26, label %.loopexit6, label %17, !llvm.loop !117

.loopexit6:                                       ; preds = %17, %11
  %27 = phi i64 [ %128, %11 ], [ %23, %17 ]
  %28 = icmp slt i64 %27, 0
  br i1 %28, label %29, label %30

29:                                               ; preds = %.loopexit6
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.46, i64 noundef %27) #27
  unreachable

30:                                               ; preds = %3, %.loopexit6
  %31 = phi i64 [ %27, %.loopexit6 ], [ 1, %3 ]
  %32 = icmp eq i64 %1, 0
  br i1 %32, label %37, label %33

33:                                               ; preds = %30
  %34 = tail call { i64, i1 } @llvm.umul.with.overflow.i64(i64 %1, i64 %31)
  %35 = extractvalue { i64, i1 } %34, 1
  br i1 %35, label %36, label %37

36:                                               ; preds = %33
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.46, i64 noundef %31) #27
  unreachable

37:                                               ; preds = %30, %33
  %38 = mul i64 %31, %1
  %39 = tail call i64 @llvm.umax.i64(i64 %38, i64 1)
  %40 = load i32, ptr @kBucharDynArrayTypeId, align 4, !tbaa !15
  %41 = icmp eq i32 %40, 0
  br i1 %41, label %42, label %46

42:                                               ; preds = %37
  %count.i.i = load i32, ptr @bucle_arc_count, align 4
  %43 = icmp ugt i32 %count.i.i, 63
  br i1 %43, label %registry_full.i.i, label %bucle_arc_register_type.exit.i

registry_full.i.i:                                ; preds = %42
  %44 = sext i32 %count.i.i to i64
  tail call void @bucle_rt_extent_error(ptr nonnull @.bucle_arc_site, i64 %44)
  unreachable

bucle_arc_register_type.exit.i:                   ; preds = %42
  %idx.i.i = zext nneg i32 %count.i.i to i64
  %slot.i.i = getelementptr inbounds nuw ptr, ptr @bucle_arc_registry, i64 %idx.i.i
  store ptr @kBucharDynArrayDesc, ptr %slot.i.i, align 8
  %45 = add nuw nsw i32 %count.i.i, 1
  store i32 %45, ptr @bucle_arc_count, align 4
  store i32 %count.i.i, ptr @kBucharDynArrayTypeId, align 4, !tbaa !15
  br label %46

46:                                               ; preds = %bucle_arc_register_type.exit.i, %37
  %47 = phi i32 [ %40, %37 ], [ %count.i.i, %bucle_arc_register_type.exit.i ]
  %48 = shl i64 %0, 3
  %49 = add i64 %48, 55
  %50 = and i64 %49, -16
  %51 = sub i64 9223372036854775807, %50
  %52 = icmp sgt i64 %39, %51
  br i1 %52, label %53, label %54

53:                                               ; preds = %46
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.46, i64 noundef range(i64 1, 0) %39) #27
  unreachable

54:                                               ; preds = %46
  %55 = add i64 %39, %50
  %56 = icmp slt i64 %55, 0
  br i1 %56, label %57, label %58

57:                                               ; preds = %54
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.46, i64 noundef %55) #27
  unreachable

58:                                               ; preds = %54
  %count.i5.i = load i32, ptr @bucle_arc_count, align 4
  %59 = icmp eq i32 %47, 0
  %60 = icmp uge i32 %47, %count.i5.i
  %61 = or i1 %59, %60
  %62 = icmp samesign ugt i64 %55, 9223372036854775791
  %63 = or i1 %62, %61
  br i1 %63, label %bucle_arc_alloc_zeroed.exit.thread.i, label %lookup.i.i

lookup.i.i:                                       ; preds = %58
  %idx.i6.i = sext i32 %47 to i64
  %slot.i7.i = getelementptr inbounds ptr, ptr @bucle_arc_registry, i64 %idx.i6.i
  %desc.i.i = load ptr, ptr %slot.i7.i, align 8
  %64 = icmp eq ptr %desc.i.i, null
  br i1 %64, label %bucle_arc_alloc_zeroed.exit.thread.i, label %alloc.i.i

alloc.i.i:                                        ; preds = %lookup.i.i
  %total.i.i = add nuw nsw i64 %55, 16
  %hdr.i.i = tail call ptr @calloc(i64 1, i64 %total.i.i)
  %65 = icmp eq ptr %hdr.i.i, null
  br i1 %65, label %bucle_arc_alloc_zeroed.exit.thread.i, label %bucle_arc_alloc_zeroed.exit.i

bucle_arc_alloc_zeroed.exit.i:                    ; preds = %alloc.i.i
  store i64 1, ptr %hdr.i.i, align 4
  %66 = getelementptr inbounds nuw i8, ptr %hdr.i.i, i64 8
  store i32 %47, ptr %66, align 4
  %payload.i.i = getelementptr i8, ptr %hdr.i.i, i64 16
  %67 = icmp eq ptr %payload.i.i, null
  br i1 %67, label %bucle_arc_alloc_zeroed.exit.thread.i, label %dynarray_alloc.exit

bucle_arc_alloc_zeroed.exit.thread.i:             ; preds = %bucle_arc_alloc_zeroed.exit.i, %alloc.i.i, %lookup.i.i, %58
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.46) #27
  unreachable

dynarray_alloc.exit:                              ; preds = %bucle_arc_alloc_zeroed.exit.i
  %68 = getelementptr i8, ptr %hdr.i.i, i64 24
  store i64 %0, ptr %68, align 8, !tbaa !29
  %69 = getelementptr i8, ptr %hdr.i.i, i64 40
  store i64 %1, ptr %69, align 8, !tbaa !29
  %70 = ptrtoint ptr %payload.i.i to i64
  br i1 %5, label %71, label %.loopexit

71:                                               ; preds = %dynarray_alloc.exit
  %72 = getelementptr i8, ptr %hdr.i.i, i64 56
  %73 = icmp samesign ult i64 %0, 8
  br i1 %73, label %91, label %74

74:                                               ; preds = %71
  %reass.sub = sub i64 %70, %4
  %75 = add i64 %reass.sub, 40
  %76 = icmp ult i64 %75, 32
  br i1 %76, label %91, label %77

77:                                               ; preds = %74
  %78 = and i64 %0, 9223372036854775804
  br label %79

79:                                               ; preds = %79, %77
  %80 = phi i64 [ 0, %77 ], [ %87, %79 ]
  %81 = getelementptr inbounds nuw i64, ptr %2, i64 %80
  %82 = getelementptr inbounds nuw i8, ptr %81, i64 16
  %83 = load <2 x i64>, ptr %81, align 8, !tbaa !29
  %84 = load <2 x i64>, ptr %82, align 8, !tbaa !29
  %85 = getelementptr inbounds nuw i64, ptr %72, i64 %80
  %86 = getelementptr inbounds nuw i8, ptr %85, i64 16
  store <2 x i64> %83, ptr %85, align 8, !tbaa !29
  store <2 x i64> %84, ptr %86, align 8, !tbaa !29
  %87 = add nuw nsw i64 %80, 4
  %88 = icmp eq i64 %87, %78
  br i1 %88, label %89, label %79, !llvm.loop !118

89:                                               ; preds = %79
  %90 = icmp eq i64 %0, %78
  br i1 %90, label %.loopexit, label %91

91:                                               ; preds = %74, %71, %89
  %92 = phi i64 [ 0, %74 ], [ 0, %71 ], [ %78, %89 ]
  %93 = and i64 %0, 3
  %94 = icmp eq i64 %93, 0
  br i1 %94, label %.loopexit5, label %.preheader4.preheader

.preheader4.preheader:                            ; preds = %91
  %95 = shl i64 %92, 3
  %96 = getelementptr i8, ptr %hdr.i.i, i64 %95
  %scevgep = getelementptr i8, ptr %96, i64 56
  %scevgep13 = getelementptr i8, ptr %2, i64 %95
  %97 = shl nuw nsw i64 %93, 3
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 8 %scevgep, ptr align 8 %scevgep13, i64 %97, i1 false), !tbaa !29
  %98 = or disjoint i64 %92, %93
  br label %.loopexit5

.loopexit5:                                       ; preds = %.preheader4.preheader, %91
  %99 = phi i64 [ %92, %91 ], [ %98, %.preheader4.preheader ]
  %100 = sub nsw i64 %92, %0
  %101 = icmp ugt i64 %100, -4
  br i1 %101, label %.loopexit, label %.preheader

102:                                              ; preds = %102, %9
  %103 = phi i64 [ 1, %9 ], [ %128, %102 ]
  %104 = phi i64 [ 0, %9 ], [ %129, %102 ]
  %105 = getelementptr inbounds nuw i64, ptr %2, i64 %104
  %106 = load i64, ptr %105, align 8, !tbaa !29
  %107 = mul i64 %106, %103
  %108 = getelementptr inbounds nuw i8, ptr %105, i64 8
  %109 = load i64, ptr %108, align 8, !tbaa !29
  %110 = mul i64 %107, %109
  %111 = getelementptr inbounds nuw i8, ptr %105, i64 16
  %112 = load i64, ptr %111, align 8, !tbaa !29
  %113 = mul i64 %110, %112
  %114 = getelementptr inbounds nuw i8, ptr %105, i64 24
  %115 = load i64, ptr %114, align 8, !tbaa !29
  %116 = mul i64 %113, %115
  %117 = getelementptr inbounds nuw i8, ptr %105, i64 32
  %118 = load i64, ptr %117, align 8, !tbaa !29
  %119 = mul i64 %116, %118
  %120 = getelementptr inbounds nuw i8, ptr %105, i64 40
  %121 = load i64, ptr %120, align 8, !tbaa !29
  %122 = mul i64 %119, %121
  %123 = getelementptr inbounds nuw i8, ptr %105, i64 48
  %124 = load i64, ptr %123, align 8, !tbaa !29
  %125 = mul i64 %122, %124
  %126 = getelementptr inbounds nuw i8, ptr %105, i64 56
  %127 = load i64, ptr %126, align 8, !tbaa !29
  %128 = mul i64 %125, %127
  %129 = add nuw nsw i64 %104, 8
  %130 = icmp eq i64 %129, %10
  br i1 %130, label %11, label %102, !llvm.loop !121

.loopexit:                                        ; preds = %.preheader, %.loopexit5, %89, %dynarray_alloc.exit
  %131 = load i64, ptr %68, align 8, !tbaa !29
  %132 = shl i64 %131, 3
  %133 = add i64 %132, 55
  %134 = and i64 %133, -16
  %135 = getelementptr inbounds i8, ptr %payload.i.i, i64 %134
  store ptr %135, ptr %payload.i.i, align 8, !tbaa !68
  %136 = getelementptr i8, ptr %hdr.i.i, i64 32
  store i64 %31, ptr %136, align 8, !tbaa !29
  ret ptr %payload.i.i

.preheader:                                       ; preds = %.loopexit5, %.preheader
  %137 = phi i64 [ %153, %.preheader ], [ %99, %.loopexit5 ]
  %138 = getelementptr inbounds nuw i64, ptr %2, i64 %137
  %139 = load i64, ptr %138, align 8, !tbaa !29
  %140 = getelementptr inbounds nuw i64, ptr %72, i64 %137
  store i64 %139, ptr %140, align 8, !tbaa !29
  %141 = add nuw nsw i64 %137, 1
  %142 = getelementptr inbounds nuw i64, ptr %2, i64 %141
  %143 = load i64, ptr %142, align 8, !tbaa !29
  %144 = getelementptr inbounds nuw i64, ptr %72, i64 %141
  store i64 %143, ptr %144, align 8, !tbaa !29
  %145 = add nuw nsw i64 %137, 2
  %146 = getelementptr inbounds nuw i64, ptr %2, i64 %145
  %147 = load i64, ptr %146, align 8, !tbaa !29
  %148 = getelementptr inbounds nuw i64, ptr %72, i64 %145
  store i64 %147, ptr %148, align 8, !tbaa !29
  %149 = add nuw nsw i64 %137, 3
  %150 = getelementptr inbounds nuw i64, ptr %2, i64 %149
  %151 = load i64, ptr %150, align 8, !tbaa !29
  %152 = getelementptr inbounds nuw i64, ptr %72, i64 %149
  store i64 %151, ptr %152, align 8, !tbaa !29
  %153 = add nuw nsw i64 %137, 4
  %154 = icmp eq i64 %153, %0
  br i1 %154, label %.loopexit, label %.preheader, !llvm.loop !122
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write)
declare void @llvm.assume(i1 noundef) #10

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare { i64, i1 } @llvm.umul.with.overflow.i64(i64, i64) #11

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umax.i64(i64, i64) #11

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i64 @buchar_dynarray_dimension(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #12 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %4 = getelementptr inbounds i64, ptr %3, i64 %1
  %5 = load i64, ptr %4, align 8, !tbaa !29
  ret i64 %5
}

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @malloc(i64 noundef) local_unnamed_addr #13

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #14

; Function Attrs: mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @realloc(ptr allocptr noundef captures(none), i64 noundef) local_unnamed_addr #15

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr writeonly captures(none), i8, i64, i1 immarg) #16

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(inaccessiblemem: readwrite)
declare dso_local noalias noundef ptr @calloc(i64 noundef, i64 noundef) local_unnamed_addr #17

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local ptr @buchar_dynarray_flat_addr(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #12 {
  %3 = load ptr, ptr %0, align 8, !tbaa !68
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %5 = load i64, ptr %4, align 8, !tbaa !29
  %6 = mul i64 %5, %1
  %7 = getelementptr inbounds i8, ptr %3, i64 %6
  ret ptr %7
}

; Function Attrs: mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, target_mem0: none, target_mem1: none) uwtable
define dso_local noalias noundef ptr @bucle_arc_alloc(i32 noundef %0) local_unnamed_addr #18 {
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

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)
declare dso_local i32 @memcmp(ptr noundef captures(none), ptr noundef captures(none), i64 noundef) local_unnamed_addr #19

; Function Attrs: mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define internal void @buchar_sparsearray_arc_destructor(ptr noundef readonly captures(none) %0) #20 {
  %2 = load ptr, ptr %0, align 8, !tbaa !33
  tail call void @free(ptr noundef %2)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %4 = load ptr, ptr %3, align 8, !tbaa !39
  tail call void @free(ptr noundef %4)
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %6 = load ptr, ptr %5, align 8, !tbaa !24
  tail call void @free(ptr noundef %6)
  ret void
}

; Function Attrs: mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable
define internal void @buchar_sparsematrix_arc_destructor(ptr noundef readonly captures(none) %0) #20 {
  %2 = load ptr, ptr %0, align 8, !tbaa !34
  tail call void @free(ptr noundef %2)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %4 = load ptr, ptr %3, align 8, !tbaa !45
  tail call void @free(ptr noundef %4)
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %6 = load ptr, ptr %5, align 8, !tbaa !46
  tail call void @free(ptr noundef %6)
  ret void
}

; Function Attrs: nofree nounwind uwtable
define dso_local nonnull ptr @buchar_sparsearray_new(i64 noundef %0, i64 noundef %1) local_unnamed_addr #8 {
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.78) #27
  unreachable

19:                                               ; preds = %bucle_arc_alloc.exit
  %20 = icmp slt i64 %0, 0
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %payload.i, i8 0, i64 16, i1 false)
  br i1 %20, label %21, label %22

21:                                               ; preds = %19
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.78, i64 noundef %0) #27
  unreachable

22:                                               ; preds = %19
  %23 = icmp samesign ugt i64 %0, 2305843009213693951
  br i1 %23, label %24, label %25

24:                                               ; preds = %22
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.78, i64 noundef %0) #27
  unreachable

25:                                               ; preds = %22
  %26 = tail call i64 @llvm.umax.i64(i64 %0, i64 1)
  %27 = tail call ptr @calloc(i64 noundef %26, i64 noundef 8) #28
  %28 = icmp eq ptr %27, null
  br i1 %28, label %29, label %30

29:                                               ; preds = %25
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.78) #27
  unreachable

30:                                               ; preds = %25
  %31 = getelementptr i8, ptr %hdr.i, i64 32
  store ptr %27, ptr %31, align 8, !tbaa !24
  %32 = getelementptr i8, ptr %hdr.i, i64 40
  store i64 %0, ptr %32, align 8, !tbaa !123
  %33 = getelementptr i8, ptr %hdr.i, i64 48
  %34 = getelementptr i8, ptr %hdr.i, i64 64
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %33, i8 0, i64 16, i1 false)
  store i64 %1, ptr %34, align 8, !tbaa !124
  ret ptr %payload.i
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(write, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @buchar_sparsearray_set_extent(ptr noundef readonly captures(none) %0, i64 noundef %1, i64 noundef %2) local_unnamed_addr #21 {
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %5 = load ptr, ptr %4, align 8, !tbaa !24
  %6 = getelementptr inbounds i64, ptr %5, i64 %1
  store i64 %2, ptr %6, align 8, !tbaa !29
  ret void
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i64 @buchar_sparsearray_nnz(ptr noundef readonly captures(none) %0) local_unnamed_addr #12 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %3 = load i64, ptr %2, align 8, !tbaa !30
  ret i64 %3
}

; Function Attrs: nounwind uwtable
define dso_local void @buchar_sparsearray_add(ptr noundef captures(none) %0, ptr noundef readonly captures(none) %1, ptr noundef readonly captures(none) %2) local_unnamed_addr #22 {
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %5 = load i64, ptr %4, align 8, !tbaa !123
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %7 = load i64, ptr %6, align 8, !tbaa !30
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %9 = load i64, ptr %8, align 8, !tbaa !124
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %11 = load i64, ptr %10, align 8, !tbaa !125
  %12 = icmp ult i64 %7, %11
  br i1 %12, label %48, label %13

13:                                               ; preds = %3
  %14 = icmp eq i64 %11, 0
  %15 = shl i64 %11, 1
  %16 = select i1 %14, i64 8, i64 %15
  %17 = load ptr, ptr %0, align 8, !tbaa !33
  %18 = mul i64 %16, %5
  %19 = icmp slt i64 %18, 0
  br i1 %19, label %20, label %21

20:                                               ; preds = %13
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.1.79, i64 noundef %18) #27
  unreachable

21:                                               ; preds = %13
  %22 = icmp samesign ugt i64 %18, 2305843009213693951
  br i1 %22, label %23, label %24

23:                                               ; preds = %21
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.1.79, i64 noundef %18) #27
  unreachable

24:                                               ; preds = %21
  %25 = shl nuw i64 %18, 3
  %26 = tail call i64 @llvm.umax.i64(i64 %25, i64 1)
  %27 = tail call ptr @realloc(ptr noundef %17, i64 noundef %26) #30
  %28 = icmp eq ptr %27, null
  br i1 %28, label %29, label %30

29:                                               ; preds = %24
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.1.79) #27
  unreachable

30:                                               ; preds = %24
  store ptr %27, ptr %0, align 8, !tbaa !33
  %31 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %32 = load ptr, ptr %31, align 8, !tbaa !39
  %33 = icmp slt i64 %16, 0
  br i1 %33, label %34, label %35

34:                                               ; preds = %30
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.1.79, i64 noundef %16) #27
  unreachable

35:                                               ; preds = %30
  %36 = icmp eq i64 %9, 0
  br i1 %36, label %41, label %37

37:                                               ; preds = %35
  %38 = tail call { i64, i1 } @llvm.umul.with.overflow.i64(i64 %9, i64 %16)
  %39 = extractvalue { i64, i1 } %38, 1
  br i1 %39, label %40, label %41

40:                                               ; preds = %37
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.1.79, i64 noundef %16) #27
  unreachable

41:                                               ; preds = %35, %37
  %42 = mul i64 %16, %9
  %43 = tail call i64 @llvm.umax.i64(i64 %42, i64 1)
  %44 = tail call ptr @realloc(ptr noundef %32, i64 noundef %43) #30
  %45 = icmp eq ptr %44, null
  br i1 %45, label %46, label %47

46:                                               ; preds = %41
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.1.79) #27
  unreachable

47:                                               ; preds = %41
  store ptr %44, ptr %31, align 8, !tbaa !39
  store i64 %16, ptr %10, align 8, !tbaa !125
  br label %48

48:                                               ; preds = %47, %3
  %49 = load ptr, ptr %0, align 8, !tbaa !33
  %50 = mul i64 %7, %5
  %51 = getelementptr inbounds i64, ptr %49, i64 %50
  %52 = shl i64 %5, 3
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %51, ptr align 1 %1, i64 %52, i1 false)
  %53 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %54 = load ptr, ptr %53, align 8, !tbaa !39
  %55 = mul i64 %9, %7
  %56 = getelementptr inbounds i8, ptr %54, i64 %55
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %56, ptr align 1 %2, i64 %9, i1 false)
  %57 = add i64 %7, 1
  store i64 %57, ptr %6, align 8, !tbaa !30
  ret void
}

; Function Attrs: nofree nounwind uwtable
define dso_local nonnull ptr @buchar_sparsearray_clone(ptr noundef readonly captures(none) %0) local_unnamed_addr #3 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %3 = load i64, ptr %2, align 8, !tbaa !123
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %5 = load i64, ptr %4, align 8, !tbaa !30
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %7 = load i64, ptr %6, align 8, !tbaa !124
  %8 = tail call ptr @buchar_sparsearray_new(i64 noundef %3, i64 noundef %7)
  %9 = getelementptr inbounds nuw i8, ptr %8, i64 16
  %10 = load ptr, ptr %9, align 8, !tbaa !24
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %12 = load ptr, ptr %11, align 8, !tbaa !24
  %13 = shl i64 %3, 3
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %10, ptr align 1 %12, i64 %13, i1 false)
  %14 = load ptr, ptr %0, align 8, !tbaa !33
  %15 = mul i64 %13, %5
  %16 = icmp eq i64 %15, 0
  br i1 %16, label %25, label %17

17:                                               ; preds = %1
  %18 = icmp slt i64 %15, 0
  br i1 %18, label %19, label %20

19:                                               ; preds = %17
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.7.85, i64 noundef range(i64 1, 0) %15) #27
  unreachable

20:                                               ; preds = %17
  %21 = tail call ptr @malloc(i64 noundef range(i64 1, 0) %15) #31
  %22 = icmp eq ptr %21, null
  br i1 %22, label %23, label %24

23:                                               ; preds = %20
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.7.85) #27
  unreachable

24:                                               ; preds = %20
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %21, ptr readonly align 1 %14, i64 %15, i1 false)
  br label %25

25:                                               ; preds = %1, %24
  %26 = phi ptr [ %21, %24 ], [ null, %1 ]
  store ptr %26, ptr %8, align 8, !tbaa !33
  %27 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %28 = load ptr, ptr %27, align 8, !tbaa !39
  %29 = mul i64 %7, %5
  %30 = icmp eq i64 %29, 0
  br i1 %30, label %39, label %31

31:                                               ; preds = %25
  %32 = icmp slt i64 %29, 0
  br i1 %32, label %33, label %34

33:                                               ; preds = %31
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.7.85, i64 noundef range(i64 1, 0) %29) #27
  unreachable

34:                                               ; preds = %31
  %35 = tail call ptr @malloc(i64 noundef range(i64 1, 0) %29) #31
  %36 = icmp eq ptr %35, null
  br i1 %36, label %37, label %38

37:                                               ; preds = %34
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.7.85) #27
  unreachable

38:                                               ; preds = %34
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %35, ptr readonly align 1 %28, i64 %29, i1 false)
  br label %39

39:                                               ; preds = %25, %38
  %40 = phi ptr [ %35, %38 ], [ null, %25 ]
  %41 = getelementptr inbounds nuw i8, ptr %8, i64 8
  store ptr %40, ptr %41, align 8, !tbaa !39
  %42 = getelementptr inbounds nuw i8, ptr %8, i64 32
  store i64 %5, ptr %42, align 8, !tbaa !30
  %43 = getelementptr inbounds nuw i8, ptr %8, i64 40
  store i64 %5, ptr %43, align 8, !tbaa !125
  ret ptr %8
}

; Function Attrs: nofree nounwind uwtable
define internal fastcc nonnull ptr @buchar_sparsematrix_new(i64 noundef %0, i64 noundef %1, i64 noundef %2) unnamed_addr #8 {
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.80) #27
  unreachable

20:                                               ; preds = %bucle_arc_alloc.exit
  %21 = add i64 %0, 1
  %22 = icmp slt i64 %21, 0
  br i1 %22, label %23, label %24

23:                                               ; preds = %20
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.80, i64 noundef %21) #27
  unreachable

24:                                               ; preds = %20
  %25 = icmp samesign ugt i64 %21, 2305843009213693951
  br i1 %25, label %26, label %27

26:                                               ; preds = %24
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.80, i64 noundef %21) #27
  unreachable

27:                                               ; preds = %24
  %28 = tail call i64 @llvm.umax.i64(i64 %21, i64 1)
  %29 = tail call ptr @calloc(i64 noundef %28, i64 noundef 8) #28
  %30 = icmp eq ptr %29, null
  br i1 %30, label %31, label %32

31:                                               ; preds = %27
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.80) #27
  unreachable

32:                                               ; preds = %27
  store ptr %29, ptr %payload.i, align 8, !tbaa !34
  %33 = getelementptr i8, ptr %hdr.i, i64 24
  %34 = getelementptr i8, ptr %hdr.i, i64 40
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %33, i8 0, i64 16, i1 false)
  store i64 %0, ptr %34, align 8, !tbaa !65
  %35 = getelementptr i8, ptr %hdr.i, i64 48
  store i64 %1, ptr %35, align 8, !tbaa !66
  %36 = getelementptr i8, ptr %hdr.i, i64 56
  store i64 0, ptr %36, align 8, !tbaa !31
  %37 = getelementptr i8, ptr %hdr.i, i64 64
  store i64 %2, ptr %37, align 8, !tbaa !64
  ret ptr %payload.i
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i64 @buchar_sparsematrix_nnz(ptr noundef readonly captures(none) %0) local_unnamed_addr #12 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %3 = load i64, ptr %2, align 8, !tbaa !31
  ret i64 %3
}

; Function Attrs: nofree nounwind uwtable
define dso_local noundef nonnull ptr @buchar_sparsematrix_clone(ptr noundef readonly captures(none) %0) local_unnamed_addr #3 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %3 = load i64, ptr %2, align 8, !tbaa !65
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %5 = load i64, ptr %4, align 8, !tbaa !31
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %7 = load i64, ptr %6, align 8, !tbaa !64
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %9 = load i64, ptr %8, align 8, !tbaa !66
  %10 = tail call fastcc ptr @buchar_sparsematrix_new(i64 noundef %3, i64 noundef %9, i64 noundef %7)
  %11 = load ptr, ptr %10, align 8, !tbaa !34
  %12 = load ptr, ptr %0, align 8, !tbaa !34
  %13 = shl i64 %3, 3
  %14 = add i64 %13, 8
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %11, ptr align 1 %12, i64 %14, i1 false)
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %16 = load ptr, ptr %15, align 8, !tbaa !45
  %17 = shl i64 %5, 3
  %18 = icmp eq i64 %17, 0
  br i1 %18, label %27, label %19

19:                                               ; preds = %1
  %20 = icmp slt i64 %17, 0
  br i1 %20, label %21, label %22

21:                                               ; preds = %19
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.7.85, i64 noundef range(i64 1, 0) %17) #27
  unreachable

22:                                               ; preds = %19
  %23 = tail call ptr @malloc(i64 noundef range(i64 1, 0) %17) #31
  %24 = icmp eq ptr %23, null
  br i1 %24, label %25, label %26

25:                                               ; preds = %22
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.7.85) #27
  unreachable

26:                                               ; preds = %22
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %23, ptr readonly align 1 %16, i64 %17, i1 false)
  br label %27

27:                                               ; preds = %1, %26
  %28 = phi ptr [ %23, %26 ], [ null, %1 ]
  %29 = getelementptr inbounds nuw i8, ptr %10, i64 8
  store ptr %28, ptr %29, align 8, !tbaa !45
  %30 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %31 = load ptr, ptr %30, align 8, !tbaa !46
  %32 = mul i64 %7, %5
  %33 = icmp eq i64 %32, 0
  br i1 %33, label %42, label %34

34:                                               ; preds = %27
  %35 = icmp slt i64 %32, 0
  br i1 %35, label %36, label %37

36:                                               ; preds = %34
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.7.85, i64 noundef range(i64 1, 0) %32) #27
  unreachable

37:                                               ; preds = %34
  %38 = tail call ptr @malloc(i64 noundef range(i64 1, 0) %32) #31
  %39 = icmp eq ptr %38, null
  br i1 %39, label %40, label %41

40:                                               ; preds = %37
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.7.85) #27
  unreachable

41:                                               ; preds = %37
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %38, ptr readonly align 1 %31, i64 %32, i1 false)
  br label %42

42:                                               ; preds = %27, %41
  %43 = phi ptr [ %38, %41 ], [ null, %27 ]
  %44 = getelementptr inbounds nuw i8, ptr %10, i64 16
  store ptr %43, ptr %44, align 8, !tbaa !46
  %45 = getelementptr inbounds nuw i8, ptr %10, i64 40
  store i64 %5, ptr %45, align 8, !tbaa !31
  ret ptr %10
}

; Function Attrs: nounwind uwtable
define dso_local nonnull ptr @buchar_sparsematrix_finalize(ptr noundef readonly captures(none) %0, i64 noundef %1, i64 noundef %2, i64 noundef %3, i64 noundef %4) local_unnamed_addr #22 {
  %6 = and i64 %3, 255
  %7 = lshr i64 %3, 8
  %8 = and i64 %7, 255
  %9 = and i64 %4, 255
  %10 = lshr i64 %4, 8
  %11 = and i64 %10, 255
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %13 = load i64, ptr %12, align 8, !tbaa !30
  %14 = tail call fastcc ptr @buchar_sparsematrix_new(i64 noundef %1, i64 noundef %2, i64 noundef %11)
  %15 = icmp eq i64 %13, 0
  br i1 %15, label %498, label %16

16:                                               ; preds = %5
  %17 = load ptr, ptr %0, align 8, !tbaa !33
  %18 = load ptr, ptr %14, align 8, !tbaa !34
  %19 = icmp sgt i64 %13, 0
  br i1 %19, label %.preheader32, label %20

20:                                               ; preds = %16
  %21 = icmp sgt i64 %1, 0
  br i1 %21, label %.thread, label %.thread26

.thread:                                          ; preds = %41, %20
  %22 = load i64, ptr %18, align 8, !tbaa !29
  %23 = and i64 %1, 3
  %24 = icmp samesign ult i64 %1, 4
  br i1 %24, label %50, label %25

25:                                               ; preds = %.thread
  %26 = and i64 %1, 9223372036854775804
  br label %106

.preheader32:                                     ; preds = %16, %41
  %27 = phi i64 [ %46, %41 ], [ 0, %16 ]
  %28 = shl i64 %27, 4
  %29 = getelementptr inbounds i8, ptr %17, i64 %28
  %30 = load i64, ptr %29, align 8, !tbaa !29
  %31 = icmp slt i64 %30, 0
  br i1 %31, label %40, label %32

32:                                               ; preds = %.preheader32
  %33 = getelementptr i8, ptr %29, i64 8
  %34 = load i64, ptr %33, align 8, !tbaa !29
  %35 = icmp slt i64 %30, %1
  %36 = icmp sgt i64 %34, -1
  %37 = icmp slt i64 %34, %2
  %38 = and i1 %36, %37
  %39 = select i1 %35, i1 %38, i1 false
  br i1 %39, label %41, label %40

40:                                               ; preds = %32, %.preheader32
  tail call void @buchar_sparse_coord_error() #27
  unreachable

41:                                               ; preds = %32
  %42 = getelementptr i64, ptr %18, i64 %30
  %43 = getelementptr i8, ptr %42, i64 8
  %44 = load i64, ptr %43, align 8, !tbaa !29
  %45 = add i64 %44, 1
  store i64 %45, ptr %43, align 8, !tbaa !29
  %46 = add nuw nsw i64 %27, 1
  %47 = icmp eq i64 %46, %13
  br i1 %47, label %.thread, label %.preheader32, !llvm.loop !126

48:                                               ; preds = %106
  %49 = icmp eq i64 %23, 0
  br i1 %49, label %.loopexit31, label %50

50:                                               ; preds = %48, %.thread
  %51 = phi i64 [ %22, %.thread ], [ %122, %48 ]
  %52 = phi i64 [ 0, %.thread ], [ %26, %48 ]
  %53 = icmp ne i64 %23, 0
  tail call void @llvm.assume(i1 %53)
  br label %54

54:                                               ; preds = %54, %50
  %55 = phi i64 [ %61, %54 ], [ %51, %50 ]
  %56 = phi i64 [ %58, %54 ], [ %52, %50 ]
  %57 = phi i64 [ %62, %54 ], [ 0, %50 ]
  %58 = add nuw nsw i64 %56, 1
  %59 = getelementptr inbounds nuw i64, ptr %18, i64 %58
  %60 = load i64, ptr %59, align 8, !tbaa !29
  %61 = add i64 %60, %55
  store i64 %61, ptr %59, align 8, !tbaa !29
  %62 = add nuw nsw i64 %57, 1
  %63 = icmp eq i64 %62, %23
  br i1 %63, label %.loopexit31, label %54, !llvm.loop !127

.loopexit31:                                      ; preds = %54, %48
  %64 = icmp slt i64 %13, 0
  br i1 %64, label %.thread26, label %65

.thread26:                                        ; preds = %20, %.loopexit31
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.80, i64 noundef %13) #27
  unreachable

65:                                               ; preds = %.loopexit31
  %66 = icmp samesign ugt i64 %13, 2305843009213693951
  br i1 %66, label %67, label %68

67:                                               ; preds = %65
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.80, i64 noundef %13) #27
  unreachable

68:                                               ; preds = %65
  %69 = tail call ptr @calloc(i64 noundef %13, i64 noundef 8) #28
  %70 = icmp eq ptr %69, null
  br i1 %70, label %71, label %72

71:                                               ; preds = %68
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.80) #27
  unreachable

72:                                               ; preds = %68
  %73 = icmp eq i64 %11, 0
  br i1 %73, label %78, label %74

74:                                               ; preds = %72
  %75 = tail call { i64, i1 } @llvm.umul.with.overflow.i64(i64 %11, i64 %13)
  %76 = extractvalue { i64, i1 } %75, 1
  br i1 %76, label %77, label %78

77:                                               ; preds = %74
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.80, i64 noundef %13) #27
  unreachable

78:                                               ; preds = %74, %72
  %79 = tail call i64 @llvm.umax.i64(i64 %11, i64 1)
  %80 = tail call ptr @calloc(i64 noundef %13, i64 noundef %79) #28
  %81 = icmp eq ptr %80, null
  br i1 %81, label %82, label %83

82:                                               ; preds = %78
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.80) #27
  unreachable

83:                                               ; preds = %78
  %84 = add nuw i64 %1, 1
  %85 = icmp slt i64 %84, 0
  br i1 %85, label %86, label %87

86:                                               ; preds = %83
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.80, i64 noundef %84) #27
  unreachable

87:                                               ; preds = %83
  %88 = icmp samesign ugt i64 %1, 2305843009213693950
  br i1 %88, label %89, label %90

89:                                               ; preds = %87
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.2.80, i64 noundef %84) #27
  unreachable

90:                                               ; preds = %87
  %91 = tail call ptr @calloc(i64 noundef %84, i64 noundef 8) #28
  %92 = icmp eq ptr %91, null
  br i1 %92, label %93, label %94

93:                                               ; preds = %90
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.80) #27
  unreachable

94:                                               ; preds = %90
  %95 = shl nuw i64 %84, 3
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(1) %91, ptr noundef nonnull align 1 dereferenceable(1) %18, i64 %95, i1 false)
  %96 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %97 = load ptr, ptr %96, align 8, !tbaa !39
  %98 = icmp eq i64 %6, 0
  %99 = icmp eq i64 %6, 2
  %100 = icmp eq i64 %9, 2
  %101 = icmp eq i64 %9, 0
  %102 = trunc i64 %7 to i8
  %103 = and i64 %3, 65536
  %104 = icmp eq i64 %103, 0
  %105 = trunc i64 %10 to i8
  br label %131

106:                                              ; preds = %106, %25
  %107 = phi i64 [ %22, %25 ], [ %122, %106 ]
  %108 = phi i64 [ 0, %25 ], [ %119, %106 ]
  %109 = getelementptr inbounds nuw i64, ptr %18, i64 %108
  %110 = getelementptr inbounds nuw i8, ptr %109, i64 8
  %111 = load i64, ptr %110, align 8, !tbaa !29
  %112 = add i64 %111, %107
  store i64 %112, ptr %110, align 8, !tbaa !29
  %113 = getelementptr inbounds nuw i8, ptr %109, i64 16
  %114 = load i64, ptr %113, align 8, !tbaa !29
  %115 = add i64 %114, %112
  store i64 %115, ptr %113, align 8, !tbaa !29
  %116 = getelementptr inbounds nuw i8, ptr %109, i64 24
  %117 = load i64, ptr %116, align 8, !tbaa !29
  %118 = add i64 %117, %115
  store i64 %118, ptr %116, align 8, !tbaa !29
  %119 = add nuw nsw i64 %108, 4
  %120 = getelementptr inbounds nuw i64, ptr %18, i64 %119
  %121 = load i64, ptr %120, align 8, !tbaa !29
  %122 = add i64 %121, %118
  store i64 %122, ptr %120, align 8, !tbaa !29
  %123 = icmp eq i64 %119, %26
  br i1 %123, label %48, label %106, !llvm.loop !128

124:                                              ; preds = %203
  %125 = tail call ptr @calloc(i64 noundef %84, i64 noundef 8) #28
  %126 = icmp eq ptr %125, null
  br i1 %126, label %127, label %128

127:                                              ; preds = %124
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.2.80) #27
  unreachable

128:                                              ; preds = %124
  %129 = and i64 %4, 65536
  %130 = icmp eq i64 %129, 0
  br label %213

131:                                              ; preds = %94, %203
  %132 = phi i64 [ 0, %94 ], [ %204, %203 ]
  %133 = shl i64 %132, 4
  %134 = getelementptr inbounds i8, ptr %17, i64 %133
  %135 = load i64, ptr %134, align 8, !tbaa !29
  %136 = getelementptr inbounds i64, ptr %91, i64 %135
  %137 = load i64, ptr %136, align 8, !tbaa !29
  %138 = add i64 %137, 1
  store i64 %138, ptr %136, align 8, !tbaa !29
  %139 = getelementptr i8, ptr %134, i64 8
  %140 = load i64, ptr %139, align 8, !tbaa !29
  %141 = getelementptr inbounds i64, ptr %69, i64 %137
  store i64 %140, ptr %141, align 8, !tbaa !29
  %142 = mul i64 %132, %8
  %143 = getelementptr inbounds i8, ptr %97, i64 %142
  br i1 %98, label %144, label %164

144:                                              ; preds = %131
  switch i8 %102, label %154 [
    i8 1, label %145
    i8 2, label %148
    i8 4, label %151
  ]

145:                                              ; preds = %144
  %146 = load i8, ptr %143, align 1, !noalias !129
  %147 = zext i8 %146 to i64
  br label %156

148:                                              ; preds = %144
  %149 = load i16, ptr %143, align 1, !noalias !129
  %150 = zext i16 %149 to i64
  br label %156

151:                                              ; preds = %144
  %152 = load i32, ptr %143, align 1, !noalias !129
  %153 = zext i32 %152 to i64
  br label %156

154:                                              ; preds = %144
  %155 = load i64, ptr %143, align 1, !noalias !129
  br label %169

156:                                              ; preds = %151, %148, %145
  %157 = phi i64 [ %153, %151 ], [ %147, %145 ], [ %150, %148 ]
  %158 = phi i64 [ 4294967295, %151 ], [ 255, %145 ], [ 65535, %148 ]
  %159 = phi i64 [ 32, %151 ], [ 56, %145 ], [ 48, %148 ]
  %160 = and i64 %158, %157
  %161 = shl i64 %157, %159
  %162 = ashr exact i64 %161, %159
  %163 = select i1 %104, i64 %162, i64 %160
  br label %169

164:                                              ; preds = %131
  %165 = load double, ptr %143, align 1, !noalias !129
  br i1 %99, label %166, label %178

166:                                              ; preds = %164
  %167 = getelementptr inbounds nuw i8, ptr %143, i64 8
  %168 = load double, ptr %167, align 1, !noalias !129
  br label %183

169:                                              ; preds = %154, %156
  %170 = phi i64 [ %163, %156 ], [ %155, %154 ]
  br i1 %101, label %171, label %174

171:                                              ; preds = %169
  %172 = mul i64 %137, %11
  %173 = getelementptr inbounds i8, ptr %80, i64 %172
  br label %187

174:                                              ; preds = %169
  %175 = uitofp i64 %170 to double
  %176 = sitofp i64 %170 to double
  %177 = select i1 %104, double %176, double %175
  br label %179

178:                                              ; preds = %164
  br i1 %100, label %179, label %183

179:                                              ; preds = %174, %178
  %180 = phi double [ %165, %178 ], [ %177, %174 ]
  %181 = mul i64 %137, %11
  %182 = getelementptr inbounds i8, ptr %80, i64 %181
  br label %197

183:                                              ; preds = %166, %178
  %184 = phi double [ %168, %166 ], [ 0.000000e+00, %178 ]
  %185 = mul i64 %137, %11
  %186 = getelementptr inbounds i8, ptr %80, i64 %185
  br i1 %101, label %187, label %197

187:                                              ; preds = %171, %183
  %188 = phi ptr [ %173, %171 ], [ %186, %183 ]
  %189 = phi i64 [ %170, %171 ], [ 0, %183 ]
  switch i8 %105, label %196 [
    i8 1, label %190
    i8 2, label %192
    i8 4, label %194
  ]

190:                                              ; preds = %187
  %191 = trunc i64 %189 to i8
  store i8 %191, ptr %188, align 1
  br label %203

192:                                              ; preds = %187
  %193 = trunc i64 %189 to i16
  store i16 %193, ptr %188, align 1
  br label %203

194:                                              ; preds = %187
  %195 = trunc i64 %189 to i32
  store i32 %195, ptr %188, align 1
  br label %203

196:                                              ; preds = %187
  store i64 %189, ptr %188, align 1
  br label %203

197:                                              ; preds = %179, %183
  %198 = phi ptr [ %182, %179 ], [ %186, %183 ]
  %199 = phi double [ 0.000000e+00, %179 ], [ %184, %183 ]
  %200 = phi double [ %180, %179 ], [ %165, %183 ]
  store double %200, ptr %198, align 1
  br i1 %100, label %201, label %203

201:                                              ; preds = %197
  %202 = getelementptr inbounds nuw i8, ptr %198, i64 8
  store double %199, ptr %202, align 1
  br label %203

203:                                              ; preds = %190, %192, %194, %196, %197, %201
  %204 = add nuw nsw i64 %132, 1
  %205 = icmp eq i64 %204, %13
  br i1 %205, label %124, label %131, !llvm.loop !132

.loopexit27:                                      ; preds = %494, %.loopexit29
  %206 = phi i64 [ %216, %.loopexit29 ], [ %495, %494 ]
  %207 = icmp eq i64 %217, %1
  br i1 %207, label %208, label %213, !llvm.loop !133

208:                                              ; preds = %.loopexit27
  %209 = getelementptr inbounds nuw i64, ptr %125, i64 %1
  store i64 %206, ptr %209, align 8, !tbaa !29
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(1) %18, ptr noundef nonnull align 1 dereferenceable(1) %125, i64 %95, i1 false)
  tail call void @free(ptr noundef %125)
  tail call void @free(ptr noundef %91)
  %210 = getelementptr inbounds nuw i8, ptr %14, i64 8
  store ptr %69, ptr %210, align 8, !tbaa !45
  %211 = getelementptr inbounds nuw i8, ptr %14, i64 16
  store ptr %80, ptr %211, align 8, !tbaa !46
  %212 = getelementptr inbounds nuw i8, ptr %14, i64 40
  store i64 %206, ptr %212, align 8, !tbaa !31
  br label %498

213:                                              ; preds = %128, %.loopexit27
  %214 = phi i64 [ %22, %128 ], [ %219, %.loopexit27 ]
  %215 = phi i64 [ 0, %128 ], [ %217, %.loopexit27 ]
  %216 = phi i64 [ 0, %128 ], [ %206, %.loopexit27 ]
  %217 = add nuw nsw i64 %215, 1
  %218 = getelementptr inbounds nuw i64, ptr %18, i64 %217
  %219 = load i64, ptr %218, align 8, !tbaa !29
  %220 = getelementptr inbounds nuw i64, ptr %125, i64 %215
  store i64 %216, ptr %220, align 8, !tbaa !29
  %221 = icmp slt i64 %214, %219
  br i1 %221, label %.preheader30, label %.loopexit29

.preheader30:                                     ; preds = %213, %.loopexit
  %222 = phi i64 [ %307, %.loopexit ], [ %214, %213 ]
  %223 = icmp sgt i64 %222, %214
  br i1 %223, label %224, label %.loopexit

224:                                              ; preds = %.preheader30
  %225 = getelementptr inbounds i64, ptr %69, i64 %222
  %226 = load i64, ptr %225, align 8, !tbaa !29
  br label %227

227:                                              ; preds = %224, %305
  %228 = phi i64 [ %229, %305 ], [ %222, %224 ]
  %229 = add nsw i64 %228, -1
  %230 = getelementptr inbounds i64, ptr %69, i64 %229
  %231 = load i64, ptr %230, align 8, !tbaa !29
  %232 = icmp slt i64 %226, %231
  br i1 %232, label %233, label %.loopexit

233:                                              ; preds = %227
  %234 = getelementptr inbounds i64, ptr %69, i64 %228
  store i64 %231, ptr %234, align 8, !tbaa !29
  store i64 %226, ptr %230, align 8, !tbaa !29
  %235 = mul i64 %228, %11
  %236 = getelementptr inbounds i8, ptr %80, i64 %235
  br i1 %101, label %237, label %257

237:                                              ; preds = %233
  switch i8 %105, label %247 [
    i8 1, label %238
    i8 2, label %241
    i8 4, label %244
  ]

238:                                              ; preds = %237
  %239 = load i8, ptr %236, align 1, !noalias !134
  %240 = zext i8 %239 to i64
  br label %249

241:                                              ; preds = %237
  %242 = load i16, ptr %236, align 1, !noalias !134
  %243 = zext i16 %242 to i64
  br label %249

244:                                              ; preds = %237
  %245 = load i32, ptr %236, align 1, !noalias !134
  %246 = zext i32 %245 to i64
  br label %249

247:                                              ; preds = %237
  %248 = load i64, ptr %236, align 1, !noalias !134
  br label %259

249:                                              ; preds = %244, %241, %238
  %250 = phi i64 [ %246, %244 ], [ %240, %238 ], [ %243, %241 ]
  %251 = phi i64 [ 4294967295, %244 ], [ 255, %238 ], [ 65535, %241 ]
  %252 = phi i64 [ 32, %244 ], [ 56, %238 ], [ 48, %241 ]
  %253 = and i64 %251, %250
  %254 = shl i64 %250, %252
  %255 = ashr exact i64 %254, %252
  %256 = select i1 %130, i64 %255, i64 %253
  br label %259

257:                                              ; preds = %233
  %258 = load i64, ptr %236, align 1, !noalias !134
  br i1 %100, label %298, label %294

259:                                              ; preds = %247, %249
  %260 = phi i64 [ %256, %249 ], [ %248, %247 ]
  %261 = mul i64 %229, %11
  %262 = getelementptr inbounds i8, ptr %80, i64 %261
  switch i8 %105, label %272 [
    i8 1, label %263
    i8 2, label %266
    i8 4, label %269
  ]

263:                                              ; preds = %259
  %264 = load i8, ptr %262, align 1, !noalias !137
  %265 = zext i8 %264 to i64
  br label %274

266:                                              ; preds = %259
  %267 = load i16, ptr %262, align 1, !noalias !137
  %268 = zext i16 %267 to i64
  br label %274

269:                                              ; preds = %259
  %270 = load i32, ptr %262, align 1, !noalias !137
  %271 = zext i32 %270 to i64
  br label %274

272:                                              ; preds = %259
  %273 = load i64, ptr %262, align 1, !noalias !137
  br label %282

274:                                              ; preds = %269, %266, %263
  %275 = phi i64 [ %271, %269 ], [ %265, %263 ], [ %268, %266 ]
  %276 = phi i64 [ 4294967295, %269 ], [ 255, %263 ], [ 65535, %266 ]
  %277 = phi i64 [ 32, %269 ], [ 56, %263 ], [ 48, %266 ]
  %278 = and i64 %276, %275
  %279 = shl i64 %275, %277
  %280 = ashr exact i64 %279, %277
  %281 = select i1 %130, i64 %280, i64 %278
  br label %282

282:                                              ; preds = %272, %274
  %283 = phi i64 [ %281, %274 ], [ %273, %272 ]
  switch i8 %105, label %293 [
    i8 1, label %284
    i8 2, label %287
    i8 4, label %290
  ]

284:                                              ; preds = %282
  %285 = trunc i64 %283 to i8
  store i8 %285, ptr %236, align 1
  %286 = trunc i64 %260 to i8
  store i8 %286, ptr %262, align 1
  br label %305

287:                                              ; preds = %282
  %288 = trunc i64 %283 to i16
  store i16 %288, ptr %236, align 1
  %289 = trunc i64 %260 to i16
  store i16 %289, ptr %262, align 1
  br label %305

290:                                              ; preds = %282
  %291 = trunc i64 %283 to i32
  store i32 %291, ptr %236, align 1
  %292 = trunc i64 %260 to i32
  store i32 %292, ptr %262, align 1
  br label %305

293:                                              ; preds = %282
  store i64 %283, ptr %236, align 1
  store i64 %260, ptr %262, align 1
  br label %305

294:                                              ; preds = %257
  %295 = mul i64 %229, %11
  %296 = getelementptr inbounds i8, ptr %80, i64 %295
  %297 = load i64, ptr %296, align 1, !noalias !137
  store i64 %297, ptr %236, align 1
  store i64 %258, ptr %296, align 1
  br label %305

298:                                              ; preds = %257
  %299 = getelementptr inbounds nuw i8, ptr %236, i64 8
  %300 = load i64, ptr %299, align 1, !noalias !134
  %301 = mul i64 %229, %11
  %302 = getelementptr inbounds i8, ptr %80, i64 %301
  %303 = getelementptr inbounds nuw i8, ptr %302, i64 8
  %304 = load <2 x i64>, ptr %302, align 1, !noalias !50
  store <2 x i64> %304, ptr %236, align 1
  store i64 %258, ptr %302, align 1
  store i64 %300, ptr %303, align 1
  br label %305

305:                                              ; preds = %294, %284, %287, %290, %293, %298
  %306 = icmp sgt i64 %229, %214
  br i1 %306, label %227, label %.loopexit, !llvm.loop !140

.loopexit:                                        ; preds = %227, %305, %.preheader30
  %307 = add nsw i64 %222, 1
  %308 = icmp eq i64 %307, %219
  br i1 %308, label %.preheader28, label %.preheader30, !llvm.loop !141

.loopexit29:                                      ; preds = %425, %213
  %309 = phi i64 [ %216, %213 ], [ %426, %425 ]
  %310 = icmp slt i64 %216, %309
  br i1 %310, label %.preheader, label %.loopexit27

.preheader28:                                     ; preds = %.loopexit, %425
  %311 = phi i64 [ %427, %425 ], [ %214, %.loopexit ]
  %312 = phi i64 [ %426, %425 ], [ %216, %.loopexit ]
  %313 = getelementptr inbounds i64, ptr %69, i64 %311
  %314 = load i64, ptr %313, align 8, !tbaa !29
  %315 = mul i64 %311, %11
  %316 = getelementptr inbounds i8, ptr %80, i64 %315
  br i1 %101, label %317, label %337

317:                                              ; preds = %.preheader28
  switch i8 %105, label %327 [
    i8 1, label %318
    i8 2, label %321
    i8 4, label %324
  ]

318:                                              ; preds = %317
  %319 = load i8, ptr %316, align 1, !noalias !142
  %320 = zext i8 %319 to i64
  br label %329

321:                                              ; preds = %317
  %322 = load i16, ptr %316, align 1, !noalias !142
  %323 = zext i16 %322 to i64
  br label %329

324:                                              ; preds = %317
  %325 = load i32, ptr %316, align 1, !noalias !142
  %326 = zext i32 %325 to i64
  br label %329

327:                                              ; preds = %317
  %328 = load i64, ptr %316, align 1, !noalias !142
  br label %342

329:                                              ; preds = %324, %321, %318
  %330 = phi i64 [ %326, %324 ], [ %320, %318 ], [ %323, %321 ]
  %331 = phi i64 [ 4294967295, %324 ], [ 255, %318 ], [ 65535, %321 ]
  %332 = phi i64 [ 32, %324 ], [ 56, %318 ], [ 48, %321 ]
  %333 = and i64 %331, %330
  %334 = shl i64 %330, %332
  %335 = ashr exact i64 %334, %332
  %336 = select i1 %130, i64 %335, i64 %333
  br label %342

337:                                              ; preds = %.preheader28
  %338 = load double, ptr %316, align 1, !noalias !142
  br i1 %100, label %339, label %342

339:                                              ; preds = %337
  %340 = getelementptr inbounds nuw i8, ptr %316, i64 8
  %341 = load double, ptr %340, align 1, !noalias !142
  br label %342

342:                                              ; preds = %327, %329, %337, %339
  %343 = phi double [ 0.000000e+00, %337 ], [ %341, %339 ], [ 0.000000e+00, %329 ], [ 0.000000e+00, %327 ]
  %344 = phi double [ %338, %337 ], [ %338, %339 ], [ 0.000000e+00, %329 ], [ 0.000000e+00, %327 ]
  %345 = phi i64 [ 0, %337 ], [ 0, %339 ], [ %336, %329 ], [ %328, %327 ]
  %346 = icmp sgt i64 %312, %216
  br i1 %346, label %347, label %408

347:                                              ; preds = %342
  %348 = add nsw i64 %312, -1
  %349 = getelementptr inbounds i64, ptr %69, i64 %348
  %350 = load i64, ptr %349, align 8, !tbaa !29
  %351 = icmp eq i64 %350, %314
  br i1 %351, label %352, label %408

352:                                              ; preds = %347
  %353 = mul i64 %348, %11
  %354 = getelementptr inbounds i8, ptr %80, i64 %353
  br i1 %101, label %355, label %375

355:                                              ; preds = %352
  switch i8 %105, label %365 [
    i8 1, label %356
    i8 2, label %359
    i8 4, label %362
  ]

356:                                              ; preds = %355
  %357 = load i8, ptr %354, align 1, !noalias !145
  %358 = zext i8 %357 to i64
  br label %367

359:                                              ; preds = %355
  %360 = load i16, ptr %354, align 1, !noalias !145
  %361 = zext i16 %360 to i64
  br label %367

362:                                              ; preds = %355
  %363 = load i32, ptr %354, align 1, !noalias !145
  %364 = zext i32 %363 to i64
  br label %367

365:                                              ; preds = %355
  %366 = load i64, ptr %354, align 1, !noalias !145
  br label %377

367:                                              ; preds = %362, %359, %356
  %368 = phi i64 [ %364, %362 ], [ %358, %356 ], [ %361, %359 ]
  %369 = phi i64 [ 4294967295, %362 ], [ 255, %356 ], [ 65535, %359 ]
  %370 = phi i64 [ 32, %362 ], [ 56, %356 ], [ 48, %359 ]
  %371 = and i64 %369, %368
  %372 = shl i64 %368, %370
  %373 = ashr exact i64 %372, %370
  %374 = select i1 %130, i64 %373, i64 %371
  br label %377

375:                                              ; preds = %352
  %376 = load double, ptr %354, align 1, !noalias !145
  br i1 %100, label %400, label %398

377:                                              ; preds = %365, %367
  %378 = phi i64 [ %374, %367 ], [ %366, %365 ]
  %379 = add i64 %378, %345
  switch i8 %105, label %389 [
    i8 1, label %382
    i8 2, label %380
    i8 4, label %381
  ]

380:                                              ; preds = %377
  br label %382

381:                                              ; preds = %377
  br label %382

382:                                              ; preds = %381, %380, %377
  %383 = phi i64 [ 4294967295, %381 ], [ 65535, %380 ], [ 255, %377 ]
  %384 = phi i64 [ 32, %381 ], [ 48, %380 ], [ 56, %377 ]
  %385 = and i64 %383, %379
  %386 = shl i64 %379, %384
  %387 = ashr exact i64 %386, %384
  %388 = select i1 %130, i64 %387, i64 %385
  br label %389

389:                                              ; preds = %377, %382
  %390 = phi i64 [ %388, %382 ], [ %379, %377 ]
  switch i8 %105, label %397 [
    i8 1, label %391
    i8 2, label %393
    i8 4, label %395
  ]

391:                                              ; preds = %389
  %392 = trunc i64 %390 to i8
  store i8 %392, ptr %354, align 1
  br label %425

393:                                              ; preds = %389
  %394 = trunc i64 %390 to i16
  store i16 %394, ptr %354, align 1
  br label %425

395:                                              ; preds = %389
  %396 = trunc i64 %390 to i32
  store i32 %396, ptr %354, align 1
  br label %425

397:                                              ; preds = %389
  store i64 %390, ptr %354, align 1
  br label %425

398:                                              ; preds = %375
  %399 = fadd double %344, %376
  store double %399, ptr %354, align 1
  br label %425

400:                                              ; preds = %375
  %401 = getelementptr inbounds nuw i8, ptr %354, i64 8
  %402 = load double, ptr %401, align 1, !noalias !145
  %403 = insertelement <2 x double> poison, double %344, i64 0
  %404 = insertelement <2 x double> %403, double %343, i64 1
  %405 = insertelement <2 x double> poison, double %376, i64 0
  %406 = insertelement <2 x double> %405, double %402, i64 1
  %407 = fadd <2 x double> %404, %406
  store <2 x double> %407, ptr %354, align 1
  br label %425

408:                                              ; preds = %347, %342
  %409 = getelementptr inbounds i64, ptr %69, i64 %312
  store i64 %314, ptr %409, align 8, !tbaa !29
  %410 = mul i64 %312, %11
  %411 = getelementptr inbounds i8, ptr %80, i64 %410
  br i1 %101, label %412, label %420

412:                                              ; preds = %408
  switch i8 %105, label %419 [
    i8 1, label %413
    i8 2, label %415
    i8 4, label %417
  ]

413:                                              ; preds = %412
  %414 = trunc i64 %345 to i8
  store i8 %414, ptr %411, align 1
  br label %423

415:                                              ; preds = %412
  %416 = trunc i64 %345 to i16
  store i16 %416, ptr %411, align 1
  br label %423

417:                                              ; preds = %412
  %418 = trunc i64 %345 to i32
  store i32 %418, ptr %411, align 1
  br label %423

419:                                              ; preds = %412
  store i64 %345, ptr %411, align 1
  br label %423

420:                                              ; preds = %408
  store double %344, ptr %411, align 1
  br i1 %100, label %421, label %423

421:                                              ; preds = %420
  %422 = getelementptr inbounds nuw i8, ptr %411, i64 8
  store double %343, ptr %422, align 1
  br label %423

423:                                              ; preds = %413, %415, %417, %419, %420, %421
  %424 = add i64 %312, 1
  br label %425

425:                                              ; preds = %400, %397, %395, %393, %391, %398, %423
  %426 = phi i64 [ %424, %423 ], [ %312, %398 ], [ %312, %391 ], [ %312, %393 ], [ %312, %395 ], [ %312, %397 ], [ %312, %400 ]
  %427 = add nsw i64 %311, 1
  %428 = icmp eq i64 %427, %219
  br i1 %428, label %.loopexit29, label %.preheader28, !llvm.loop !148

.preheader:                                       ; preds = %.loopexit29, %494
  %429 = phi i64 [ %496, %494 ], [ %216, %.loopexit29 ]
  %430 = phi i64 [ %495, %494 ], [ %216, %.loopexit29 ]
  %431 = mul i64 %429, %11
  %432 = getelementptr inbounds i8, ptr %80, i64 %431
  br i1 %101, label %433, label %453

433:                                              ; preds = %.preheader
  switch i8 %105, label %443 [
    i8 1, label %434
    i8 2, label %437
    i8 4, label %440
  ]

434:                                              ; preds = %433
  %435 = load i8, ptr %432, align 1, !noalias !149
  %436 = zext i8 %435 to i64
  br label %445

437:                                              ; preds = %433
  %438 = load i16, ptr %432, align 1, !noalias !149
  %439 = zext i16 %438 to i64
  br label %445

440:                                              ; preds = %433
  %441 = load i32, ptr %432, align 1, !noalias !149
  %442 = zext i32 %441 to i64
  br label %445

443:                                              ; preds = %433
  %444 = load i64, ptr %432, align 1, !noalias !149
  br label %461

445:                                              ; preds = %440, %437, %434
  %446 = phi i64 [ %442, %440 ], [ %436, %434 ], [ %439, %437 ]
  %447 = phi i64 [ 4294967295, %440 ], [ 255, %434 ], [ 65535, %437 ]
  %448 = phi i64 [ 32, %440 ], [ 56, %434 ], [ 48, %437 ]
  %449 = and i64 %447, %446
  %450 = shl i64 %446, %448
  %451 = ashr exact i64 %450, %448
  %452 = select i1 %130, i64 %451, i64 %449
  br label %461

453:                                              ; preds = %.preheader
  %454 = load double, ptr %432, align 1, !noalias !149
  br i1 %100, label %455, label %464

455:                                              ; preds = %453
  %456 = getelementptr inbounds nuw i8, ptr %432, i64 8
  %457 = load double, ptr %456, align 1, !noalias !149
  %458 = fcmp oeq double %454, 0.000000e+00
  %459 = fcmp oeq double %457, 0.000000e+00
  %460 = select i1 %458, i1 %459, i1 false
  br i1 %460, label %494, label %485

461:                                              ; preds = %445, %443
  %462 = phi i64 [ %444, %443 ], [ %452, %445 ]
  %463 = icmp eq i64 %462, 0
  br i1 %463, label %494, label %466

464:                                              ; preds = %453
  %465 = fcmp oeq double %454, 0.000000e+00
  br i1 %465, label %494, label %479

466:                                              ; preds = %461
  %467 = getelementptr inbounds i64, ptr %69, i64 %429
  %468 = load i64, ptr %467, align 8, !tbaa !29
  %469 = getelementptr inbounds i64, ptr %69, i64 %430
  store i64 %468, ptr %469, align 8, !tbaa !29
  %470 = mul i64 %430, %11
  %471 = getelementptr inbounds i8, ptr %80, i64 %470
  switch i8 %105, label %478 [
    i8 1, label %472
    i8 2, label %474
    i8 4, label %476
  ]

472:                                              ; preds = %466
  %473 = trunc i64 %462 to i8
  store i8 %473, ptr %471, align 1
  br label %492

474:                                              ; preds = %466
  %475 = trunc i64 %462 to i16
  store i16 %475, ptr %471, align 1
  br label %492

476:                                              ; preds = %466
  %477 = trunc i64 %462 to i32
  store i32 %477, ptr %471, align 1
  br label %492

478:                                              ; preds = %466
  store i64 %462, ptr %471, align 1
  br label %492

479:                                              ; preds = %464
  %480 = getelementptr inbounds i64, ptr %69, i64 %429
  %481 = load i64, ptr %480, align 8, !tbaa !29
  %482 = getelementptr inbounds i64, ptr %69, i64 %430
  store i64 %481, ptr %482, align 8, !tbaa !29
  %483 = mul i64 %430, %11
  %484 = getelementptr inbounds i8, ptr %80, i64 %483
  store double %454, ptr %484, align 1
  br label %492

485:                                              ; preds = %455
  %486 = getelementptr inbounds i64, ptr %69, i64 %429
  %487 = load i64, ptr %486, align 8, !tbaa !29
  %488 = getelementptr inbounds i64, ptr %69, i64 %430
  store i64 %487, ptr %488, align 8, !tbaa !29
  %489 = mul i64 %430, %11
  %490 = getelementptr inbounds i8, ptr %80, i64 %489
  store double %454, ptr %490, align 1
  %491 = getelementptr inbounds nuw i8, ptr %490, i64 8
  store double %457, ptr %491, align 1
  br label %492

492:                                              ; preds = %479, %472, %474, %476, %478, %485
  %493 = add i64 %430, 1
  br label %494

494:                                              ; preds = %455, %461, %464, %492
  %495 = phi i64 [ %493, %492 ], [ %430, %464 ], [ %430, %461 ], [ %430, %455 ]
  %496 = add nsw i64 %429, 1
  %497 = icmp eq i64 %496, %309
  br i1 %497, label %.loopexit27, label %.preheader, !llvm.loop !152

498:                                              ; preds = %5, %208
  ret ptr %14
}

; Function Attrs: nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local i64 @buchar_sparsematrix_entry_at(ptr noundef readonly captures(none) %0, i64 noundef %1, ptr noundef writeonly captures(none) %2, ptr noundef writeonly captures(none) %3) local_unnamed_addr #23 {
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %6 = load i64, ptr %5, align 8, !tbaa !65
  %7 = icmp sgt i64 %6, 0
  br i1 %7, label %8, label %.loopexit

8:                                                ; preds = %4
  %9 = load ptr, ptr %0, align 8, !tbaa !34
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
  br i1 %22, label %10, label %.loopexit, !llvm.loop !70

.loopexit:                                        ; preds = %10, %4
  %23 = phi i64 [ 0, %4 ], [ %21, %10 ]
  store i64 %23, ptr %3, align 8, !tbaa !29
  %24 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %25 = load ptr, ptr %24, align 8, !tbaa !46
  %26 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %27 = load i64, ptr %26, align 8, !tbaa !64
  %28 = mul i64 %27, %1
  %29 = getelementptr inbounds i8, ptr %25, i64 %28
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %2, ptr align 1 %29, i64 %27, i1 false)
  %30 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %31 = load ptr, ptr %30, align 8, !tbaa !45
  %32 = getelementptr inbounds i64, ptr %31, i64 %1
  %33 = load i64, ptr %32, align 8, !tbaa !29
  ret i64 %33
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_sparsematrix_get(ptr noundef readonly captures(none) %0, i64 noundef %1, i64 noundef %2, ptr noundef writeonly captures(none) %3) local_unnamed_addr #3 {
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %6 = load i64, ptr %5, align 8, !tbaa !64
  %7 = icmp slt i64 %1, 0
  br i1 %7, label %18, label %8

8:                                                ; preds = %4
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %10 = load i64, ptr %9, align 8, !tbaa !65
  %11 = icmp sge i64 %1, %10
  %12 = icmp slt i64 %2, 0
  %13 = or i1 %12, %11
  br i1 %13, label %18, label %14

14:                                               ; preds = %8
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %16 = load i64, ptr %15, align 8, !tbaa !66
  %17 = icmp slt i64 %2, %16
  br i1 %17, label %19, label %18

18:                                               ; preds = %14, %8, %4
  tail call void @buchar_sparse_index_error(i64 noundef %1, i64 noundef %2) #27
  unreachable

19:                                               ; preds = %14
  %20 = load ptr, ptr %0, align 8, !tbaa !34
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
  %34 = load ptr, ptr %25, align 8, !tbaa !45
  %35 = getelementptr inbounds i64, ptr %34, i64 %33
  %36 = load i64, ptr %35, align 8, !tbaa !29
  %37 = icmp eq i64 %36, %2
  %38 = icmp slt i64 %36, %2
  %39 = add i64 %33, 1
  %40 = select i1 %38, i64 %27, i64 %33
  %41 = select i1 %38, i64 %39, i64 %28
  br i1 %37, label %42, label %26, !llvm.loop !67

42:                                               ; preds = %30
  %43 = icmp sgt i64 %33, -1
  br i1 %43, label %44, label %.loopexit

44:                                               ; preds = %42
  %45 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %46 = load ptr, ptr %45, align 8, !tbaa !46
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
define dso_local void @buchar_sparsematrix_update(ptr noundef readonly captures(none) %0, i64 noundef %1, i64 noundef %2, ptr noundef readonly captures(none) %3) local_unnamed_addr #3 {
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %6 = load i64, ptr %5, align 8, !tbaa !64
  %7 = icmp slt i64 %1, 0
  br i1 %7, label %18, label %8

8:                                                ; preds = %4
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %10 = load i64, ptr %9, align 8, !tbaa !65
  %11 = icmp sge i64 %1, %10
  %12 = icmp slt i64 %2, 0
  %13 = or i1 %12, %11
  br i1 %13, label %18, label %14

14:                                               ; preds = %8
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %16 = load i64, ptr %15, align 8, !tbaa !66
  %17 = icmp slt i64 %2, %16
  br i1 %17, label %19, label %18

18:                                               ; preds = %14, %8, %4
  tail call void @buchar_sparse_index_error(i64 noundef %1, i64 noundef %2) #27
  unreachable

19:                                               ; preds = %14
  %20 = load ptr, ptr %0, align 8, !tbaa !34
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
  %34 = load ptr, ptr %25, align 8, !tbaa !45
  %35 = getelementptr inbounds i64, ptr %34, i64 %33
  %36 = load i64, ptr %35, align 8, !tbaa !29
  %37 = icmp eq i64 %36, %2
  %38 = icmp slt i64 %36, %2
  %39 = add i64 %33, 1
  %40 = select i1 %38, i64 %27, i64 %33
  %41 = select i1 %38, i64 %39, i64 %28
  br i1 %37, label %42, label %26, !llvm.loop !67

42:                                               ; preds = %30
  %43 = icmp slt i64 %33, 0
  br i1 %43, label %.loopexit, label %44

.loopexit:                                        ; preds = %26, %42
  tail call void @buchar_sparse_absent_error(i64 noundef %1, i64 noundef %2) #27
  unreachable

44:                                               ; preds = %42
  %45 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %46 = load ptr, ptr %45, align 8, !tbaa !46
  %47 = mul i64 %33, %6
  %48 = getelementptr inbounds i8, ptr %46, i64 %47
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %48, ptr align 1 %3, i64 %6, i1 false)
  ret void
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_sparsematrix_replace_values(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, i64 noundef %2, i64 noundef %3) local_unnamed_addr #3 {
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %6 = load i64, ptr %5, align 8, !tbaa !31
  %7 = icmp eq i64 %3, %6
  br i1 %7, label %9, label %8

8:                                                ; preds = %4
  tail call void @buchar_linalg_extent_error(ptr noundef nonnull @.str.5.83, ptr noundef nonnull @.str.6.84, i64 noundef %6, i64 noundef %3) #27
  unreachable

9:                                                ; preds = %4
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %11 = load i64, ptr %10, align 8, !tbaa !64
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
  %24 = load ptr, ptr %14, align 8, !tbaa !46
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
  %32 = load ptr, ptr %14, align 8, !tbaa !46
  %33 = mul i64 %31, %11
  %34 = getelementptr inbounds i8, ptr %32, i64 %33
  %35 = mul i64 %31, %15
  %36 = getelementptr inbounds i8, ptr %1, i64 %35
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %34, ptr align 1 %36, i64 %11, i1 false)
  %37 = or disjoint i64 %31, 1
  %38 = load ptr, ptr %14, align 8, !tbaa !46
  %39 = mul i64 %37, %11
  %40 = getelementptr inbounds i8, ptr %38, i64 %39
  %41 = mul i64 %37, %15
  %42 = getelementptr inbounds i8, ptr %1, i64 %41
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 1 %40, ptr align 1 %42, i64 %11, i1 false)
  %43 = add nuw i64 %31, 2
  %44 = icmp eq i64 %43, %19
  br i1 %44, label %20, label %30, !llvm.loop !69
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_out_of_memory(ptr noundef %0) local_unnamed_addr #5 {
  %2 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.134, ptr noundef nonnull @.str.110) #27
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.134, ptr noundef %0) #27
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.157)
  tail call void @exit(i32 noundef 1) #29
  unreachable
}

; Function Attrs: cold nofree noreturn nounwind uwtable
define dso_local void @bucle_rt_extent_error(ptr noundef %0, i64 noundef %1) local_unnamed_addr #5 {
  %3 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.134, ptr noundef nonnull @.str.2.112) #27
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.134, ptr noundef %0) #27
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.134, ptr noundef nonnull @.str.3.113) #27
  %6 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.6.116, i64 noundef %1) #27
  %puts = tail call i32 @puts(ptr nonnull dereferenceable(1) @str.158)
  tail call void @exit(i32 noundef 1) #29
  unreachable
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define ptr @bucle_arc_retain(ptr returned captures(address_is_null, ret: address, provenance) %0) local_unnamed_addr #24 {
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
define internal void @buchar_string_arc_destructor(ptr noundef readonly captures(none) %0) #20 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load ptr, ptr %2, align 8, !tbaa !153
  tail call void @free(ptr noundef %3)
  ret void
}

; Function Attrs: nofree nounwind uwtable
define dso_local noundef nonnull ptr @buchar_string_from_literal(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #8 {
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
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.121) #27
  unreachable

19:                                               ; preds = %bucle_arc_alloc.exit.i
  %20 = getelementptr i8, ptr %hdr.i.i, i64 24
  store i64 %1, ptr %20, align 8, !tbaa !156
  %21 = add i64 %1, 1
  %22 = icmp slt i64 %21, 0
  br i1 %22, label %23, label %24

23:                                               ; preds = %19
  tail call void @bucle_rt_extent_error(ptr noundef nonnull @.str.121, i64 noundef %21) #27
  unreachable

24:                                               ; preds = %19
  %25 = tail call i64 @llvm.umax.i64(i64 %21, i64 1)
  %26 = tail call ptr @malloc(i64 noundef %25) #31
  %27 = icmp eq ptr %26, null
  br i1 %27, label %28, label %buchar_string_alloc.exit

28:                                               ; preds = %24
  tail call void @bucle_rt_out_of_memory(ptr noundef nonnull @.str.121) #27
  unreachable

buchar_string_alloc.exit:                         ; preds = %24
  %29 = getelementptr i8, ptr %hdr.i.i, i64 32
  store ptr %26, ptr %29, align 8, !tbaa !153
  store i8 0, ptr %26, align 1, !tbaa !157
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %26, ptr align 1 %0, i64 %1, i1 false)
  %30 = getelementptr inbounds i8, ptr %26, i64 %1
  store i8 0, ptr %30, align 1, !tbaa !157
  store i64 %1, ptr %payload.i.i, align 8, !tbaa !158
  ret ptr %payload.i.i
}

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i64 0, 2) i64 @buchar_string_eq(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #25 {
  %3 = load i64, ptr %0, align 8, !tbaa !158
  %4 = load i64, ptr %1, align 8, !tbaa !158
  %5 = icmp eq i64 %3, %4
  br i1 %5, label %6, label %14

6:                                                ; preds = %2
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %8 = load ptr, ptr %7, align 8, !tbaa !153
  %9 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %10 = load ptr, ptr %9, align 8, !tbaa !153
  %11 = tail call i32 @memcmp(ptr noundef %8, ptr noundef %10, i64 noundef %3)
  %12 = icmp eq i32 %11, 0
  %13 = zext i1 %12 to i64
  br label %14

14:                                               ; preds = %2, %6
  %15 = phi i64 [ %13, %6 ], [ 0, %2 ]
  ret i64 %15
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @buchar_print_string_noeol(ptr noundef readonly captures(none) %0) local_unnamed_addr #3 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load ptr, ptr %2, align 8, !tbaa !153
  %4 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.13.134, ptr noundef %3) #27
  ret void
}

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i64 0, 2) i64 @buchar_variant_eq(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #25 {
  %3 = load i64, ptr %0, align 8, !tbaa !159
  %4 = load i64, ptr %1, align 8, !tbaa !159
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
  %38 = load i64, ptr %34, align 8, !tbaa !158
  %39 = load i64, ptr %37, align 8, !tbaa !158
  %40 = icmp eq i64 %38, %39
  br i1 %40, label %41, label %buchar_string_eq.exit

41:                                               ; preds = %31
  %42 = getelementptr inbounds nuw i8, ptr %34, i64 16
  %43 = load ptr, ptr %42, align 8, !tbaa !153
  %44 = getelementptr inbounds nuw i8, ptr %37, i64 16
  %45 = load ptr, ptr %44, align 8, !tbaa !153
  %46 = tail call i32 @memcmp(ptr noundef %43, ptr noundef %45, i64 noundef %38)
  %47 = icmp eq i32 %46, 0
  br label %buchar_string_eq.exit

buchar_string_eq.exit:                            ; preds = %41, %31, %6, %19, %25, %2, %13, %7
  %.shrunk = phi i1 [ false, %6 ], [ %30, %25 ], [ %12, %7 ], [ %18, %13 ], [ false, %2 ], [ false, %19 ], [ %47, %41 ], [ false, %31 ]
  %48 = zext i1 %.shrunk to i64
  ret i64 %48
}

; Function Attrs: nofree nounwind
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #26

; Function Attrs: nofree nounwind
declare noundef i32 @puts(ptr noundef readonly captures(none)) local_unnamed_addr #26

attributes #0 = { uwtable }
attributes #1 = { nofree nounwind uwtable }
attributes #2 = { nofree nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #3 = { nofree nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #4 = { nofree noreturn "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #5 = { cold nofree noreturn nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #6 = { nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #7 = { mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #8 = { nofree nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #9 = { mustprogress nofree nounwind willreturn memory(readwrite, argmem: none, target_mem0: none, target_mem1: none) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #10 = { mustprogress nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write) }
attributes #11 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #12 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #13 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #14 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #15 = { mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #16 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #17 = { mustprogress nofree nounwind willreturn allockind("alloc,zeroed") allocsize(0,1) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #18 = { mustprogress nofree nounwind willreturn memory(readwrite, argmem: read, target_mem0: none, target_mem1: none) uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #19 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: read) "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #20 = { mustprogress nounwind willreturn memory(readwrite, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #21 = { mustprogress nofree norecurse nosync nounwind willreturn memory(write, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #22 = { nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #23 = { nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #24 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable }
attributes #25 = { mustprogress nofree norecurse nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #26 = { nofree nounwind }
attributes #27 = { nounwind }
attributes #28 = { allocsize(0,1) }
attributes #29 = { cold noreturn nounwind }
attributes #30 = { allocsize(1) }
attributes #31 = { allocsize(0) }

!llvm.dbg.cu = !{!0, !2, !4, !6, !8, !10, !12}
!llvm.ident = !{!14}
!llvm.errno.tbaa = !{!15}
!llvm.module.flags = !{!19, !20, !21, !22, !23}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "languages/buchar/runtime\\buchar_rt.c", directory: ".")
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "languages/buchar/runtime\\buchar_complex_rt.c", directory: ".")
!4 = distinct !DICompileUnit(language: DW_LANG_C11, file: !5, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!5 = !DIFile(filename: "languages/buchar/runtime\\buchar_collections_rt.c", directory: ".")
!6 = distinct !DICompileUnit(language: DW_LANG_C11, file: !7, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!7 = !DIFile(filename: "languages/buchar/runtime\\buchar_sparse_rt.c", directory: ".")
!8 = distinct !DICompileUnit(language: DW_LANG_C11, file: !9, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!9 = !DIFile(filename: "src/compiler/backend/runtime/fragments\\bucle_oom_rt.c", directory: ".")
!10 = distinct !DICompileUnit(language: DW_LANG_C11, file: !11, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!11 = !DIFile(filename: "languages/buchar/runtime\\buchar_string_rt.c", directory: ".")
!12 = distinct !DICompileUnit(language: DW_LANG_C11, file: !13, producer: "clang version 22.1.8", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!13 = !DIFile(filename: "languages/buchar/runtime\\buchar_variant_rt.c", directory: ".")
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
!33 = !{!25, !26, i64 0}
!34 = !{!32, !26, i64 0}
!35 = distinct !{!35, !36}
!36 = !{!"llvm.loop.mustprogress"}
!37 = distinct !{!37, !38}
!38 = !{!"llvm.loop.unroll.disable"}
!39 = !{!25, !27, i64 8}
!40 = !{!41}
!41 = distinct !{!41, !42, !"value_at: argument 0"}
!42 = distinct !{!42, !"value_at"}
!43 = distinct !{!43, !36}
!44 = distinct !{!44, !36}
!45 = !{!32, !26, i64 8}
!46 = !{!32, !27, i64 16}
!47 = !{!48}
!48 = distinct !{!48, !49, !"value_at: argument 0"}
!49 = distinct !{!49, !"value_at"}
!50 = !{}
!51 = distinct !{!51, !36}
!52 = distinct !{!52, !36}
!53 = !{!54}
!54 = distinct !{!54, !55, !"value_at: argument 0"}
!55 = distinct !{!55, !"value_at"}
!56 = !{!57}
!57 = distinct !{!57, !58, !"value_at: argument 0"}
!58 = distinct !{!58, !"value_at"}
!59 = distinct !{!59, !36}
!60 = !{!61}
!61 = distinct !{!61, !62, !"value_at: argument 0"}
!62 = distinct !{!62, !"value_at"}
!63 = distinct !{!63, !36}
!64 = !{!32, !28, i64 48}
!65 = !{!32, !28, i64 24}
!66 = !{!32, !28, i64 32}
!67 = distinct !{!67, !36}
!68 = !{!27, !27, i64 0}
!69 = distinct !{!69, !36}
!70 = distinct !{!70, !36}
!71 = distinct !{!71, !36}
!72 = distinct !{!72, !38}
!73 = !{!74}
!74 = distinct !{!74, !75, !"value_at: argument 0"}
!75 = distinct !{!75, !"value_at"}
!76 = distinct !{!76, !36}
!77 = distinct !{!77, !36}
!78 = !{!79}
!79 = distinct !{!79, !80, !"value_at: argument 0"}
!80 = distinct !{!80, !"value_at"}
!81 = distinct !{!81, !36}
!82 = distinct !{!82, !36}
!83 = !{!84}
!84 = distinct !{!84, !85, !"value_at: argument 0"}
!85 = distinct !{!85, !"value_at"}
!86 = !{!87}
!87 = distinct !{!87, !88, !"value_at: argument 0"}
!88 = distinct !{!88, !"value_at"}
!89 = distinct !{!89, !36}
!90 = !{!91}
!91 = distinct !{!91, !92, !"value_at: argument 0"}
!92 = distinct !{!92, !"value_at"}
!93 = distinct !{!93, !36}
!94 = distinct !{!94, !36}
!95 = distinct !{!95, !38}
!96 = !{!97}
!97 = distinct !{!97, !98, !"value_at: argument 0"}
!98 = distinct !{!98, !"value_at"}
!99 = distinct !{!99, !36}
!100 = distinct !{!100, !36}
!101 = !{!102}
!102 = distinct !{!102, !103, !"value_at: argument 0"}
!103 = distinct !{!103, !"value_at"}
!104 = distinct !{!104, !36}
!105 = distinct !{!105, !36}
!106 = !{!107}
!107 = distinct !{!107, !108, !"value_at: argument 0"}
!108 = distinct !{!108, !"value_at"}
!109 = !{!110}
!110 = distinct !{!110, !111, !"value_at: argument 0"}
!111 = distinct !{!111, !"value_at"}
!112 = distinct !{!112, !36}
!113 = !{!114}
!114 = distinct !{!114, !115, !"value_at: argument 0"}
!115 = distinct !{!115, !"value_at"}
!116 = distinct !{!116, !36}
!117 = distinct !{!117, !38}
!118 = distinct !{!118, !36, !119, !120}
!119 = !{!"llvm.loop.isvectorized", i32 1}
!120 = !{!"llvm.loop.unroll.runtime.disable"}
!121 = distinct !{!121, !36}
!122 = distinct !{!122, !36, !119}
!123 = !{!25, !28, i64 24}
!124 = !{!25, !28, i64 48}
!125 = !{!25, !28, i64 40}
!126 = distinct !{!126, !36}
!127 = distinct !{!127, !38}
!128 = distinct !{!128, !36}
!129 = !{!130}
!130 = distinct !{!130, !131, !"value_at: argument 0"}
!131 = distinct !{!131, !"value_at"}
!132 = distinct !{!132, !36}
!133 = distinct !{!133, !36}
!134 = !{!135}
!135 = distinct !{!135, !136, !"value_at: argument 0"}
!136 = distinct !{!136, !"value_at"}
!137 = !{!138}
!138 = distinct !{!138, !139, !"value_at: argument 0"}
!139 = distinct !{!139, !"value_at"}
!140 = distinct !{!140, !36}
!141 = distinct !{!141, !36}
!142 = !{!143}
!143 = distinct !{!143, !144, !"value_at: argument 0"}
!144 = distinct !{!144, !"value_at"}
!145 = !{!146}
!146 = distinct !{!146, !147, !"value_at: argument 0"}
!147 = distinct !{!147, !"value_at"}
!148 = distinct !{!148, !36}
!149 = !{!150}
!150 = distinct !{!150, !151, !"value_at: argument 0"}
!151 = distinct !{!151, !"value_at"}
!152 = distinct !{!152, !36}
!153 = !{!154, !155, i64 16}
!154 = !{!"BucleString", !28, i64 0, !28, i64 8, !155, i64 16}
!155 = !{!"p1 omnipotent char", !27, i64 0}
!156 = !{!154, !28, i64 8}
!157 = !{!17, !17, i64 0}
!158 = !{!154, !28, i64 0}
!159 = !{!160, !28, i64 0}
!160 = !{!"BucharVariant", !28, i64 0, !17, i64 8}
